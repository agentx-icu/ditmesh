"""Architecture faults in engines/plugins must fail even when the FFI matches."""
from pathlib import Path
import contextlib
import hashlib
import io
import json
import struct
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import zipfile

import native_payload
from native_payload import check_android, check_tree, check_installed_payload, check_windows_crt


def elf(machine=183, align=0x4000, loads=1):
    data = bytearray(120)
    data[:7] = b'\x7fELF\x02\x01\x01'
    struct.pack_into('<HHIQQQIHHHHHH', data, 16,
                     3, machine, 1, 0, 64, 0, 0, 64, 56, loads, 0, 0, 0)
    struct.pack_into('<IIQQQQQQ', data, 64, 1, 5, 0, 0, 0, 120, 120, align)
    return data


def pe(machine=0x8664):
    data = bytearray(96)
    data[:2] = b'MZ'
    struct.pack_into('<I', data, 60, 64)
    data[64:68] = b'PE\0\0'
    struct.pack_into('<H', data, 68, machine)
    return data


def macho(cpu=0x100000c):
    return struct.pack('<IIIIIIII', 0xfeedfacf, cpu, 0, 2, 0, 0, 0, 0)


class WindowsManifestGateTests(unittest.TestCase):
    def test_payload_gate_checks_actual_entry_and_retains_manifest_evidence(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / 'ditmesh.exe').write_bytes(pe())
            args = ['native_payload', str(root), '--format', 'pe', '--arch', 'x86_64',
                    '--entry', 'ditmesh.exe', '--require-windows-manifest']
            report = {'exe_sha256': 'fixture', 'manifests': [{'long_path_aware': True}]}
            with patch.object(sys, 'argv', args), patch.object(native_payload, 'check_executable', return_value=report) as checked, \
                    contextlib.redirect_stdout(io.StringIO()) as stdout:
                native_payload.main()
            checked.assert_called_once_with(root / 'ditmesh.exe')
            self.assertEqual(json.loads(stdout.getvalue())['windows_manifest'], report)

    def test_invalid_embedded_manifest_stops_installed_payload_success(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / 'ditmesh.exe').write_bytes(pe())
            args = ['native_payload', str(root), '--format', 'pe', '--arch', 'x86_64',
                    '--entry', 'ditmesh.exe', '--require-windows-manifest', '--expected-zip', str(root / 'final.zip')]
            with patch.object(sys, 'argv', args), patch.object(native_payload, 'check_executable', side_effect=ValueError('longPathAware')), \
                    patch.object(native_payload, 'check_installed_payload') as installed:
                with self.assertRaisesRegex(ValueError, 'longPathAware'):
                    native_payload.main()
                installed.assert_not_called()


class AndroidBundleDeliveryGateTests(unittest.TestCase):
    def test_bundle_delivery_requires_16k_uncompressed_native_libraries(self):
        tool = Path('bundletool.jar')
        def config(libraries):
            return subprocess.CompletedProcess(
                [], 0, json.dumps({'optimizations': {'uncompressNativeLibraries': libraries}}), '',
            )

        with tempfile.TemporaryDirectory() as folder:
            archive = Path(folder) / 'final.aab'
            archive.write_bytes(b'bundle delivery fixture')
            with patch.object(native_payload, 'check_android', return_value=[{'path': 'fixture'}]), \
                    patch.object(subprocess, 'run') as command, \
                    patch.object(sys, 'argv', [
                        'native_payload', str(archive), '--format', 'android', '--bundletool', str(tool),
                    ]):
                for libraries in ({}, {'enabled': True, 'alignment': 'PAGE_ALIGNMENT_4K'},
                                  {'enabled': False, 'alignment': 'PAGE_ALIGNMENT_16K'}):
                    with self.subTest(libraries=libraries):
                        command.return_value = config(libraries)
                        with self.assertRaisesRegex(ValueError, 'PAGE_ALIGNMENT_16K'):
                            native_payload.main()
                command.return_value = config({'enabled': True, 'alignment': 'PAGE_ALIGNMENT_16K'})
                with contextlib.redirect_stdout(io.StringIO()) as stdout:
                    native_payload.main()
                result = json.loads(stdout.getvalue())
                self.assertEqual(result['bundle_alignment'], 'PAGE_ALIGNMENT_16K')
                self.assertEqual(result['bundle_sha256'], hashlib.sha256(archive.read_bytes()).hexdigest())
                self.assertEqual(
                    command.call_args.args[0],
                    ['java', '-jar', str(tool), 'dump', 'config', f'--bundle={archive}'],
                )

    def test_unavailable_bundletool_does_not_accept_a_bundle(self):
        with patch.object(native_payload, 'check_android', return_value=[]), \
                patch.object(subprocess, 'run',
                             return_value=subprocess.CompletedProcess([], 1, '', 'bad bundle')), \
                patch.object(sys, 'argv', [
                    'native_payload', 'final.aab', '--format', 'android', '--bundletool', 'bundletool.jar',
                ]):
            with self.assertRaisesRegex(ValueError, 'bad bundle'):
                native_payload.main()


class WindowsCrtTests(unittest.TestCase):
    required = ('msvcp140.dll', 'vcruntime140.dll', 'vcruntime140_1.dll')

    def test_runtime_inventory_and_notice_are_required(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in self.required:
                (root / name).write_bytes(pe())
            with self.assertRaisesRegex(ValueError, 'notice'):
                check_windows_crt(root)
            (root / 'licenses').mkdir()
            (root / 'licenses/MSVC-runtime.txt').write_text('Microsoft runtime provenance')
            check_windows_crt(root)
            (root / 'vcruntime140_1.dll').unlink()
            with self.assertRaisesRegex(ValueError, 'vcruntime140_1'):
                check_windows_crt(root)

    def test_debug_crt_is_forbidden_in_release(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in self.required + ('msvcp140d.dll',):
                (root / name).write_bytes(pe())
            (root / 'licenses').mkdir()
            (root / 'licenses/MSVC-runtime.txt').write_text('Microsoft runtime provenance')
            with self.assertRaisesRegex(ValueError, 'Debug'):
                check_windows_crt(root)


class InstalledPayloadTests(unittest.TestCase):
    def fixture(self, directory, extra=None):
        root = Path(directory) / 'installed'
        root.mkdir(exist_ok=True)
        (root / 'data').mkdir(exist_ok=True)
        (root / 'ditmesh.exe').write_bytes(pe())
        (root / 'data/app.so').write_bytes(elf(62))
        (root / 'data/asset.txt').write_text('release asset')
        archive = Path(directory) / 'release.zip'
        with zipfile.ZipFile(archive, 'w') as stream:
            for path in root.rglob('*'):
                if path.is_file():
                    stream.write(path, 'ditmesh/' + path.relative_to(root).as_posix())
            if extra:
                stream.writestr(extra, b'extra')
        return root, archive

    def test_installed_assets_and_binaries_match_final_archive(self):
        with tempfile.TemporaryDirectory() as tmp:
            root, archive = self.fixture(tmp)
            self.assertEqual(len(check_installed_payload(root, archive)), 3)
            (root / 'data/asset.txt').write_text('changed asset')
            with self.assertRaisesRegex(ValueError, 'differs.*asset'):
                check_installed_payload(root, archive)

    def test_unexpected_installed_files_are_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            root, archive = self.fixture(tmp)
            (root / 'unexpected.dll').write_bytes(pe())
            with self.assertRaisesRegex(ValueError, 'Unexpected installed'):
                check_installed_payload(root, archive)

    def test_executable_must_be_a_file_not_only_a_directory_entry(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / 'installed'
            root.mkdir()
            archive = Path(tmp) / 'release.zip'
            with zipfile.ZipFile(archive, 'w') as stream:
                stream.writestr('ditmesh/ditmesh.exe/', b'')
            with self.assertRaisesRegex(ValueError, 'missing ditmesh.exe'):
                check_installed_payload(root, archive)

    def test_missing_installed_file_is_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            root, archive = self.fixture(tmp)
            (root / 'data/app.so').unlink()
            with self.assertRaisesRegex(ValueError, 'Missing.*app.so'):
                check_installed_payload(root, archive)

    def test_zip_paths_and_case_collisions_fail_closed(self):
        for entry in ('other/ditmesh.exe', 'ditmesh/../escape', 'ditmesh//empty',
                      'ditmesh/C:/drive', 'ditmesh\\bad', 'ditmesh/DITMESH.EXE'):
            with self.subTest(entry=entry), tempfile.TemporaryDirectory() as tmp:
                root, archive = self.fixture(tmp, entry)
                with self.assertRaisesRegex(ValueError, 'Unsafe or duplicate'):
                    check_installed_payload(root, archive)

    def test_installed_symlink_cannot_escape_root(self):
        with tempfile.TemporaryDirectory() as tmp:
            root, archive = self.fixture(tmp)
            (root / 'data/asset.txt').unlink()
            outside = Path(tmp) / 'outside.txt'
            outside.write_text('release asset')
            (root / 'data/asset.txt').symlink_to(outside)
            with self.assertRaisesRegex(ValueError, 'Missing installed'):
                check_installed_payload(root, archive)


class NativePayloadTests(unittest.TestCase):
    def test_all_payloads_match_not_only_backend(self):
        for format_name, arch, valid, invalid in (
                ('pe', 'x86_64', pe(), pe(0xaa64)),
                ('elf', 'x86_64', elf(62), elf()),
                ('macho', 'arm64', macho(), macho(0x1000007))):
            with self.subTest(format=format_name), tempfile.TemporaryDirectory() as tmp:
                root = Path(tmp)
                (root / 'app').write_bytes(valid)
                (root / 'engine').write_bytes(valid)
                self.assertEqual(len(check_tree(root, format_name, arch)), 2)
                (root / 'plugin').write_bytes(invalid)
                with self.assertRaisesRegex(ValueError, 'plugin.*architecture'):
                    check_tree(root, format_name, arch)

    def test_empty_truncated_foreign_format_and_escaping_symlink_rejected(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / 'payload'
            root.mkdir()
            with self.assertRaisesRegex(ValueError, 'No native'):
                check_tree(root, 'pe', 'x86_64')
            (root / 'app').write_bytes(b'MZ')
            with self.assertRaises(ValueError):
                check_tree(root, 'pe', 'x86_64')
            (root / 'app').write_bytes(elf(62))
            with self.assertRaisesRegex(ValueError, 'format'):
                check_tree(root, 'pe', 'x86_64')
            (root / 'outside').symlink_to(Path(tmp) / 'outside')
            with self.assertRaisesRegex(ValueError, 'outside'):
                check_tree(root, 'elf', 'x86_64')

    def test_fat_macho_checks_slice_not_only_table(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / 'app'
            table = struct.pack('>II', 0xcafebabe, 1)
            table += struct.pack('>IIIII', 0x100000c, 0, 28, 32, 0)
            path.write_bytes(table + macho())
            self.assertEqual(len(check_tree(tmp, 'macho', 'arm64')), 1)
            path.write_bytes(table + macho(0x1000007))
            with self.assertRaisesRegex(ValueError, 'slice'):
                check_tree(tmp, 'macho', 'arm64')

    def test_truncated_headers_and_invalid_fat_tables(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / 'app'
            for data, kind in ((macho()[:28], 'macho'), (pe()[:80], 'pe')):
                path.write_bytes(data)
                with self.assertRaises(ValueError):
                    check_tree(tmp, kind, 'arm64')
            invalid_pe = pe()
            struct.pack_into('<I', invalid_pe, 60, 4)
            invalid_pe[4:8] = b'PE\0\0'
            path.write_bytes(invalid_pe)
            with self.assertRaises(ValueError):
                check_tree(tmp, 'pe', 'x86_64')
            for duplicate in (False, True):
                cpus = (0x100000c, 0x100000c if duplicate else 0x1000007)
                entries = b''.join(struct.pack('>IIQQII', cpu, 0, 72, 32, 0, 0)
                                   for cpu in cpus)
                path.write_bytes(struct.pack('>II', 0xcafebabf, 2) + entries + macho())
                with self.assertRaisesRegex(ValueError, 'overlapping|Duplicate'):
                    check_tree(tmp, 'macho', 'arm64')

    def test_required_entry_cannot_be_a_non_native_placeholder(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / 'plugin.dll').write_bytes(pe())
            (root / 'app').write_text('not a real runner')
            with self.assertRaisesRegex(ValueError, 'main executable'):
                check_tree(root, 'pe', 'x86_64', entry='app')

    def test_dangling_links_and_corrupt_versioned_libraries_are_not_skipped(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / 'app').write_bytes(elf(62))
            (root / 'libplugin.so.1').write_bytes(b'corrupted')
            with self.assertRaisesRegex(ValueError, 'native format'):
                check_tree(root, 'elf', 'x86_64')
            (root / 'libplugin.so.1').unlink()
            (root / 'missing').symlink_to(root / 'nonexistent')
            with self.assertRaisesRegex(ValueError, 'Dangling'):
                check_tree(root, 'elf', 'x86_64')

    def test_windows_flutter_aot_snapshot_is_elf_but_must_match_target(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / 'app.exe').write_bytes(pe())
            (root / 'data').mkdir()
            snapshot = root / 'data/app.so'
            snapshot.write_bytes(elf(62))
            with self.assertRaisesRegex(ValueError, 'format'):
                check_tree(root, 'pe', 'x86_64')
            self.assertEqual(len(check_tree(root, 'pe', 'x86_64', flutter_windows=True)), 2)
            snapshot.write_bytes(elf())
            with self.assertRaisesRegex(ValueError, 'architecture'):
                check_tree(root, 'pe', 'x86_64', flutter_windows=True)
            snapshot.write_bytes(elf(62))
            (root / 'plugin.dll').write_bytes(elf(62))
            with self.assertRaisesRegex(ValueError, 'plugin.*format'):
                check_tree(root, 'pe', 'x86_64', flutter_windows=True)
            (root / 'plugin.dll').unlink()
            snapshot.write_bytes(pe())
            with self.assertRaisesRegex(ValueError, 'Expected elf'):
                check_tree(root, 'pe', 'x86_64', flutter_windows=True)
            snapshot.unlink()
            with self.assertRaisesRegex(ValueError, 'requires data/app.so'):
                check_tree(root, 'pe', 'x86_64', flutter_windows=True)

    def android(self, root, mutate=None, bundle=False):
        archive = root / ('app.aab' if bundle else 'app.apk')
        prefix = 'base/lib' if bundle else 'lib'
        payloads = {'arm64-v8a': elf(), 'x86_64': elf(62)}
        if mutate:
            mutate(payloads)
        with zipfile.ZipFile(archive, 'w', compression=zipfile.ZIP_DEFLATED) as stream:
            for abi, data in payloads.items():
                for name in ('libapp.so', 'libflutter.so', 'libtim2tox_ffi.so'):
                    stream.writestr(f'{prefix}/{abi}/{name}', data)
        return archive

    def test_android_all_native_libraries_in_apk_and_bundle(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for bundle in (False, True):
                self.assertEqual(len(check_android(self.android(root, bundle=bundle))), 6)
            for invalid in (elf(62), elf(align=4096), elf(loads=0), b'not ELF'):
                with self.subTest(invalid=invalid[:8]):
                    archive = self.android(root, lambda p: p.update({'arm64-v8a': invalid}))
                    with self.assertRaises(ValueError):
                        check_android(archive)

    def test_uncompressed_apk_zip_offset_and_runtime_inventory(self):
        with tempfile.TemporaryDirectory() as tmp:
            archive = Path(tmp) / 'app.apk'
            with zipfile.ZipFile(archive, 'w') as stream:
                for name in ('libapp.so', 'libflutter.so', 'libtim2tox_ffi.so'):
                    stream.writestr(f'lib/arm64-v8a/{name}', elf())
            with self.assertRaisesRegex(ValueError, 'ZIP offset'):
                check_android(archive)
            with zipfile.ZipFile(archive, 'w') as stream:
                for name in ('libapp.so', 'libflutter.so', 'libtim2tox_ffi.so'):
                    entry = zipfile.ZipInfo(f'lib/arm64-v8a/{name}')
                    offset = stream.fp.tell() + 30 + len(entry.filename.encode())
                    padding = (-offset - 4) % 16384
                    entry.extra = struct.pack('<HH', 0xcafe, padding) + bytes(padding)
                    stream.writestr(entry, elf())
            self.assertEqual(len(check_android(archive)), 3)
            with zipfile.ZipFile(archive, 'w', compression=zipfile.ZIP_DEFLATED) as stream:
                stream.writestr('lib/arm64-v8a/libtim2tox_ffi.so', elf())
            with self.assertRaisesRegex(ValueError, 'missing runtime'):
                check_android(archive)


if __name__ == '__main__':
    unittest.main()
