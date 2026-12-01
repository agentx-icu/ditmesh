#!/usr/bin/env python3
"""Check actual executable headers, independently of runner/filename labels.

PE: learn.microsoft.com/windows/win32/debug/pe-format
ELF: refspecs.linuxfoundation.org/elf/gabi4+/ch4.eheader.html
Mach-O: github.com/apple-oss-distributions/xnu/tree/main/EXTERNAL_HEADERS/mach-o
"""
import argparse
import hashlib
import json
import mmap
import plistlib
from pathlib import Path, PurePosixPath
import re
import struct
import subprocess
import sys
import zipfile

from macos_runtime import MACHO_MAGICS
from windows_manifest import check_executable

CPUS = {'pe': {0x8664: 'x86_64', 0xaa64: 'arm64', 0x14c: 'x86'},
        'elf': {62: 'x86_64', 183: 'arm64', 40: 'arm', 3: 'x86'},
        'macho': {0x1000007: 'x86_64', 0x100000c: 'arm64', 12: 'arm', 7: 'x86'}}
ANDROID_ABIS = {'arm64-v8a': 'arm64', 'armeabi-v7a': 'arm', 'x86_64': 'x86_64'}


def native_format(data):
    data = bytes(data[:4])
    if data[:2] == b'MZ':
        return 'pe'
    if data[:4] == b'\x7fELF':
        return 'elf'
    if data[:4] in MACHO_MAGICS:
        return 'macho'
    return None


def architectures(data, format_name):
    if format_name == 'pe':
        offset = struct.unpack_from('<I', data, 60)[0]
        if offset < 64 or offset + 24 > len(data):
            raise ValueError('Invalid PE/COFF header bounds')
        if data[offset:offset + 4] != b'PE\0\0':
            raise ValueError('Invalid PE signature')
        machine = struct.unpack_from('<H', data, offset + 4)[0]
    elif format_name == 'elf':
        if data[4] not in (1, 2) or data[5] not in (1, 2):
            raise ValueError('Invalid ELF class/endianness')
        machine = struct.unpack_from('<H' if data[5] == 1 else '>H', data, 18)[0]
        expected_class = 2 if machine in (62, 183) else 1
        if data[4] != expected_class or len(data) < (64 if data[4] == 2 else 52):
            raise ValueError('ELF class/header contradicts CPU')
    else:
        magic = bytes(data[:4])
        endian = '<' if magic in (bytes.fromhex('cefaedfe'), bytes.fromhex('cffaedfe'),
                                  bytes.fromhex('bebafeca'), bytes.fromhex('bfbafeca')) else '>'
        if magic in {bytes.fromhex(v) for v in ('cafebabe', 'bebafeca', 'cafebabf', 'bfbafeca')}:
            count = struct.unpack_from(endian + 'I', data, 4)[0]
            wide = magic in {bytes.fromhex('cafebabf'), bytes.fromhex('bfbafeca')}
            if not 0 < count <= 32:
                raise ValueError('Invalid Mach-O slice count')
            result = set()
            ranges = []
            for index in range(count):
                entry = struct.unpack_from(endian + ('IIQQII' if wide else 'IIIII'),
                                           data, 8 + index * (32 if wide else 20))
                cpu, _, offset, size = entry[:4]
                if offset < 8 + count * (32 if wide else 20) or size < 28 or offset + size > len(data):
                    raise ValueError('Invalid Mach-O slice bounds')
                if CPUS['macho'].get(cpu) in result or any(
                        offset < end and offset + size > start for start, end in ranges):
                    raise ValueError('Duplicate/overlapping Mach-O slices')
                ranges.append((offset, offset + size))
                sliced = memoryview(data)[offset:offset + size]
                try:
                    if bytes(sliced[:4]) not in {bytes.fromhex(v) for v in (
                            'feedface', 'cefaedfe', 'feedfacf', 'cffaedfe')}:
                        raise ValueError('Invalid Mach-O slice format')
                    actual = architectures(sliced, 'macho')
                finally:
                    sliced.release()
                if actual != {CPUS['macho'].get(cpu)}:
                    raise ValueError('Mach-O slice contradicts architecture table')
                result.update(actual)
            return result
        if len(data) < (32 if magic in {bytes.fromhex('feedfacf'), bytes.fromhex('cffaedfe')} else 28):
            raise ValueError('Truncated Mach-O header')
        machine = struct.unpack_from(endian + 'I', data, 4)[0]
    if machine not in CPUS[format_name]:
        raise ValueError(f'Unknown {format_name} CPU {machine:#x}')
    return {CPUS[format_name][machine]}


def ios_minimum(app):
    """The final device app, rather than build flags, owns its supported OS."""
    info = plistlib.loads((Path(app) / 'Info.plist').read_bytes())
    if not isinstance(info, dict):
        raise ValueError('Invalid iOS Info.plist dictionary')
    value = info.get('MinimumOSVersion')
    if not isinstance(value, str) or not re.fullmatch(r'[0-9]+(?:\.[0-9]+){0,2}', value):
        raise ValueError('Invalid or missing iOS MinimumOSVersion')
    parts = tuple(map(int, value.split('.')))
    minimum = parts + (0,) * (3 - len(parts))
    if minimum[0] < 1:
        raise ValueError('Invalid iOS MinimumOSVersion')
    return minimum


def ios_binary_minima(data):
    """Read the device platform and minimum OS from every validated Mach-O slice."""
    magic = bytes(data[:4])
    endian = '<' if magic in {bytes.fromhex(v) for v in (
        'cffaedfe', 'bebafeca', 'bfbafeca')} else '>'
    if magic in {bytes.fromhex(v) for v in ('cafebabe', 'bebafeca', 'cafebabf', 'bfbafeca')}:
        count = struct.unpack_from(endian + 'I', data, 4)[0]
        wide = magic in {bytes.fromhex('cafebabf'), bytes.fromhex('bfbafeca')}
        minima = []
        for index in range(count):
            entry = struct.unpack_from(endian + ('IIQQII' if wide else 'IIIII'),
                                       data, 8 + index * (32 if wide else 20))
            _, _, offset, size = entry[:4]
            sliced = memoryview(data)[offset:offset + size]
            try:
                minima.extend(ios_binary_minima(sliced))
            finally:
                sliced.release()
        return minima
    if magic not in {bytes.fromhex('feedfacf'), bytes.fromhex('cffaedfe')}:
        raise ValueError('Expected an arm64 iOS device Mach-O')
    count, size = struct.unpack_from(endian + 'II', data, 16)
    end, position = 32 + size, 32
    if end > len(data) or count > size // 8:
        raise ValueError('Truncated iOS Mach-O load commands')
    minima = []
    for _ in range(count):
        if position + 8 > end:
            raise ValueError('Truncated iOS Mach-O load command')
        command, length = struct.unpack_from(endian + 'II', data, position)
        if length < 8 or length % 4 or position + length > end:
            raise ValueError('Invalid iOS Mach-O load command bounds')
        if command == 0x32:  # LC_BUILD_VERSION
            if length < 24:
                raise ValueError('Truncated iOS build-version load command')
            platform, minimum, _, tools = struct.unpack_from(endian + 'IIII', data, position + 8)
            if platform != 2:
                raise ValueError('Mach-O is not an iOS device binary')
            if 24 + tools * 8 > length:
                raise ValueError('Truncated iOS build-version tools')
        elif command == 0x25:  # LC_VERSION_MIN_IPHONEOS (arm64 legacy device)
            if length < 16:
                raise ValueError('Truncated iOS minimum-version load command')
            minimum = struct.unpack_from(endian + 'I', data, position + 8)[0]
        elif command in (0x24, 0x2f, 0x30):  # macOS, tvOS, watchOS legacy
            raise ValueError('Mach-O is not an iOS device binary')
        else:
            position += length
            continue
        minima.append((minimum >> 16, (minimum >> 8) & 255, minimum & 255))
        position += length
    if position != end:
        raise ValueError('Invalid iOS Mach-O load command size')
    if len(minima) != 1 or minima[0][0] < 1:
        raise ValueError('Expected exactly one iOS minimum-OS declaration per slice')
    return minima


def verify(data, format_name, arch, label, *, minimum_ios=None):
    try:
        if native_format(data) != format_name:
            raise ValueError(f'Expected {format_name} format')
        actual = architectures(data, format_name)
        if arch not in actual:
            raise ValueError(f'architecture {sorted(actual)} cannot run as {arch}')
        if minimum_ios is not None:
            if format_name != 'macho' or arch != 'arm64' or actual != {'arm64'}:
                raise ValueError('Expected only arm64 iOS device slices')
            required = max(ios_binary_minima(data))
            if required > minimum_ios:
                required_text = '.'.join(map(str, required))
                declared_text = '.'.join(map(str, minimum_ios))
                raise ValueError(f'Mach-O requires iOS {required_text}, app declares {declared_text}')
        return {'path': label, 'format': format_name, 'architectures': sorted(actual)}
    except (ValueError, IndexError, struct.error) as error:
        raise ValueError(f'{label}: {error}') from error


def check_tree(directory, format_name, arch, entry=None, flutter_windows=False, *, ios_app=False):
    root = Path(directory).resolve()
    # An iOS bundle has Info.plist at its root. Detect it even when a local
    # caller omits --ios-app; macOS keeps its plist under Contents instead.
    ios_app = ios_app or (format_name == 'macho' and (root / 'Info.plist').is_file())
    if ios_app and (format_name != 'macho' or arch != 'arm64'):
        raise ValueError('iOS app checking requires Mach-O arm64')
    minimum_ios = ios_minimum(root) if ios_app else None
    if flutter_windows and (format_name != 'pe' or not (root / 'data/app.so').is_file()):
        raise ValueError('Flutter Windows release requires data/app.so AOT snapshot')
    if entry:
        executable = root / entry
        if not executable.is_file() or not executable.resolve().is_relative_to(root):
            raise ValueError(f'Main executable missing or outside root: {entry}')
        with executable.open('rb') as stream:
            if native_format(stream.read(4)) != format_name:
                raise ValueError(f'{entry}: main executable has no {format_name} header')
    result, seen = [], set()
    for path in sorted(root.rglob('*')):
        resolved = path.resolve()
        if not resolved.is_relative_to(root):
            raise ValueError(f'Payload path resolves outside root: {path}')
        if path.is_symlink() and not path.exists():
            raise ValueError(f'Dangling payload symlink: {path}')
        if not path.is_file() or resolved in seen:
            continue
        seen.add(resolved)
        with resolved.open('rb') as stream:
            if not native_format(stream.read(4)):
                if path.suffix.lower() in ('.dll', '.exe', '.so', '.dylib') or re.search(
                        r'\.so(?:\.|$)', path.name):
                    raise ValueError(f'{path}: missing native format header')
                continue
            with mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
                relative = path.relative_to(root).as_posix()
                # Flutter gen_snapshot emits app-aot-elf on Windows too. This
                # canonical snapshot is CPU-specific data consumed by Dart,
                # not a PE plugin. Never exempt arbitrary foreign libraries.
                # flutter/flutter 3.41.9: base/build.dart; targets/windows.dart.
                expected_format = 'elf' if flutter_windows and relative == 'data/app.so' else format_name
                result.append(verify(data, expected_format, arch, relative, minimum_ios=minimum_ios))
    if not result:
        raise ValueError('No native runtime binaries found')
    return result


def check_elf_pages(data, label):
    """Every 64-bit Android PT_LOAD, including Flutter/plugin prebuilts."""
    if data[4] != 2:
        return
    endian = '<' if data[5] == 1 else '>'
    offset = struct.unpack_from(endian + 'Q', data, 32)[0]
    size, count = struct.unpack_from(endian + 'HH', data, 54)
    if size != 56 or count == 0 or offset + size * count > len(data):
        raise ValueError(f'{label}: invalid ELF program headers')
    loads = 0
    for index in range(count):
        kind, _, file_offset, address, _, _, _, align = struct.unpack_from(
            endian + 'IIQQQQQQ', data, offset + size * index)
        if kind == 1:
            loads += 1
            if align < 16384 or align & (align - 1) or (address - file_offset) % align:
                raise ValueError(f'{label}: PT_LOAD is not 16 KB aligned')
    if not loads:
        raise ValueError(f'{label}: no ELF PT_LOAD segments')


def check_android(archive):
    result, inventory = [], {}
    with zipfile.ZipFile(archive) as stream, Path(archive).open('rb') as source:
        names = stream.namelist()
        if len(names) != len(set(names)):
            raise ValueError(f'{archive}: duplicate ZIP entries')
        for name in names:
            if not name.endswith('.so'):
                continue
            parts = name.split('/')
            # AAB feature modules and base, or the APK root lib directory.
            if 'lib' not in parts:
                raise ValueError(f'{name}: unclassified native library')
            pos = parts.index('lib')
            abi = parts[pos + 1] if pos + 1 < len(parts) else ''
            if abi not in ANDROID_ABIS:
                raise ValueError(f'{name}: unsupported Android ABI')
            if pos not in (0, 1) or len(parts) != pos + 3:
                raise ValueError(f'{name}: invalid Android library layout')
            data = stream.read(name)
            result.append(verify(data, 'elf', ANDROID_ABIS[abi], name))
            check_elf_pages(data, name)
            if pos == 0 or parts[0] == 'base':
                inventory.setdefault(abi, set()).add(parts[-1])
            info = stream.getinfo(name)
            if pos == 0 and info.compress_type == zipfile.ZIP_STORED:
                source.seek(info.header_offset)
                local = source.read(30)
                if len(local) != 30 or local[:4] != b'PK\x03\x04':
                    raise ValueError(f'{name}: invalid ZIP local header')
                name_size, extra_size = struct.unpack_from('<HH', local, 26)
                offset = info.header_offset + 30 + name_size + extra_size
                alignment = 16384 if data[4] == 2 else 4096
                if offset % alignment:
                    raise ValueError(f'{name}: uncompressed APK ZIP offset is not {alignment}-byte aligned')
    if not result:
        raise ValueError(f'{archive}: no native libraries')
    for abi, libraries in inventory.items():
        missing = {'libapp.so', 'libflutter.so', 'libtim2tox_ffi.so'} - libraries
        if missing:
            raise ValueError(f'{abi}: missing runtime libraries: {sorted(missing)}')
    if not inventory:
        raise ValueError(f'{archive}: no base native runtime')
    return result


def check_bundle_delivery(archive, bundletool):
    result = subprocess.run(
        ['java', '-jar', str(bundletool), 'dump', 'config', f'--bundle={archive}'],
        capture_output=True, text=True, timeout=120, check=False,
    )
    if result.returncode:
        raise ValueError(f'Cannot inspect AAB delivery configuration: {result.stderr.strip()}')
    try:
        config = json.loads(result.stdout)
        libraries = config['optimizations']['uncompressNativeLibraries']
        aligned = libraries['enabled'] is True and libraries['alignment'] == 'PAGE_ALIGNMENT_16K'
    except (ValueError, KeyError, TypeError):
        aligned = False
    if not aligned:
        raise ValueError('AAB must request uncompressed native libraries with PAGE_ALIGNMENT_16K')
    with archive.open('rb') as stream:
        digest = hashlib.file_digest(stream, 'sha256').hexdigest()
    return {'bundle_alignment': 'PAGE_ALIGNMENT_16K', 'bundle_sha256': digest}


def check_windows_crt(root):
    """App-local release CRT inventory; PE CPU checks run through check_tree."""
    root = Path(root)
    required = ('msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll')
    for name in required:
        if not (root / name).is_file():
            raise ValueError(f'Windows release runtime missing: {name}')
    if not (root / 'licenses/MSVC-runtime.txt').is_file():
        raise ValueError('Windows release runtime provenance/license notice missing')
    for path in root.glob('*.dll'):
        if re.fullmatch(r'(?:msvcp|vcruntime|concrt)140.*d\.dll', path.name, re.I):
            raise ValueError(f'Debug runtime is forbidden in release: {path.name}')


def check_installed_payload(root, archive_path):
    """Compare every final ZIP file with its installed counterpart, including assets."""
    root = Path(root).resolve()
    records, entries, seen = [], [], set()
    with zipfile.ZipFile(archive_path) as archive:
        for entry in archive.infolist():
            parts = entry.filename.rstrip('/').split('/')
            name = entry.filename.rstrip('/').casefold()
            if ('\\' in entry.filename or ':' in entry.filename or
                    any(part in ('', '.', '..') for part in parts) or
                    parts[0] != 'ditmesh' or name in seen):
                raise ValueError(f'Unsafe or duplicate ZIP entry: {entry.filename}')
            seen.add(name)
            if not entry.is_dir():
                entries.append((entry, PurePosixPath(*parts[1:])))
        expected_files = {relative.as_posix().casefold() for _, relative in entries}
        if 'ditmesh.exe' not in expected_files:
            raise ValueError('Final ZIP is missing ditmesh.exe')
        for entry, relative in entries:
            installed = root.joinpath(*relative.parts)
            if not installed.is_file() or not installed.resolve().is_relative_to(root):
                raise ValueError(f'Missing installed file: {relative}')
            with archive.open(entry) as stream:
                expected = hashlib.file_digest(stream, 'sha256').hexdigest()
            with installed.open('rb') as stream:
                actual = hashlib.file_digest(stream, 'sha256').hexdigest()
            if actual != expected:
                raise ValueError(f'Installed file differs from final ZIP: {relative}')
            records.append({'path': str(relative), 'sha256': expected})
    installed_files = set()
    for installed in root.rglob('*'):
        relative = installed.relative_to(root).as_posix().casefold()
        if installed.is_symlink() or not installed.resolve().is_relative_to(root):
            raise ValueError(f'Unexpected installed symlink or path: {relative}')
        if installed.is_file():
            if relative in installed_files:
                raise ValueError(f'Unexpected installed case collision: {relative}')
            installed_files.add(relative)
    extra = installed_files - expected_files
    if extra:
        raise ValueError(f'Unexpected installed files: {sorted(extra)}')
    return records


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('path', type=Path)
    parser.add_argument('--format', choices=('elf', 'pe', 'macho', 'android'), required=True)
    parser.add_argument('--entry', help='required main executable relative to payload root')
    parser.add_argument('--flutter-windows-aot', action='store_true')
    parser.add_argument('--ios-app', action='store_true', help='Validate device platform and app minimum OS')
    parser.add_argument('--arch', choices=('x86_64', 'arm64', 'arm', 'x86'))
    parser.add_argument('--require-windows-crt', action='store_true')
    parser.add_argument('--require-windows-manifest', action='store_true')
    parser.add_argument('--expected-zip', type=Path, help='Compare installed Windows files against the final ZIP')
    parser.add_argument('--bundletool', type=Path, help='Verify the AAB native-library delivery alignment')
    args = parser.parse_args()
    if args.ios_app and args.format != 'macho':
        parser.error('--ios-app requires --format macho')
    if args.flutter_windows_aot and args.format != 'pe':
        parser.error('--flutter-windows-aot requires --format pe')
    if args.format != 'android' and not args.arch:
        parser.error('--arch is required for a native directory')
    if args.bundletool and (args.format != 'android' or args.path.suffix != '.aab'):
        parser.error('--bundletool requires an Android App Bundle')
    result = check_android(args.path) if args.format == 'android' else check_tree(
        args.path, args.format, args.arch, args.entry, args.flutter_windows_aot, ios_app=args.ios_app)
    if args.bundletool:
        result = {'native_payload': result, **check_bundle_delivery(args.path, args.bundletool)}
    if args.require_windows_crt:
        if args.format != 'pe':
            parser.error('--require-windows-crt requires --format pe')
        check_windows_crt(args.path)
    manifest = None
    if args.require_windows_manifest:
        if args.format != 'pe' or not args.entry:
            parser.error('--require-windows-manifest requires --format pe and --entry')
        manifest = check_executable(args.path / args.entry)
    if args.expected_zip:
        if args.format != 'pe':
            parser.error('--expected-zip requires --format pe')
        result = {'native_payload': result,
                  'installed_files': check_installed_payload(args.path, args.expected_zip)}
    if manifest:
        if isinstance(result, list):
            result = {'native_payload': result}
        result['windows_manifest'] = manifest
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, struct.error, zipfile.BadZipFile, subprocess.TimeoutExpired) as error:
        print(f'Native payload: {error}', file=sys.stderr)
        sys.exit(1)
