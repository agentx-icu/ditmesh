#!/usr/bin/env python3
"""Verify a complete platform capture before publishing any of its frames."""

import hashlib
from pathlib import Path
import struct
import sys
import zlib


def paeth(left, above, diagonal):
    estimate = left + above - diagonal
    distances = abs(estimate - left), abs(estimate - above), abs(estimate - diagonal)
    if distances[0] <= min(distances[1:]):
        return left
    return above if distances[1] <= distances[2] else diagonal


def raster_hash(pixels, rows, channels, depth, palette_entries):
    """Undo PNG row filters so metadata and compression cannot hide duplicates."""
    digest = hashlib.sha256()
    offset = 0
    bytes_per_pixel = (channels * depth + 7) // 8
    sample_mask = (1 << depth) - 1
    for stride, count, width in rows:
        previous = bytes(stride - 1)
        padding = -(width * channels * depth) % 8
        for _ in range(count):
            kind = pixels[offset]
            row = bytearray(pixels[offset + 1:offset + stride])
            offset += stride
            if kind == 1:
                for i in range(bytes_per_pixel, len(row)):
                    row[i] = (row[i] + row[i - bytes_per_pixel]) & 255
            elif kind == 2:
                row = bytes((value + above) & 255 for value, above in zip(row, previous))
            elif kind in (3, 4):
                for i, above in enumerate(previous):
                    left = row[i - bytes_per_pixel] if i >= bytes_per_pixel else 0
                    diagonal = previous[i - bytes_per_pixel] if i >= bytes_per_pixel else 0
                    prediction = (left + above) // 2 if kind == 3 else paeth(left, above, diagonal)
                    row[i] = (row[i] + prediction) & 255
            elif kind != 0:
                raise ValueError("invalid scanline filter")
            if palette_entries is not None and palette_entries < 1 << depth:
                if depth == 8:
                    invalid_index = max(row) >= palette_entries
                else:
                    invalid_index = any(
                        ((row[bit // 8] >> (8 - depth - bit % 8)) & sample_mask)
                        >= palette_entries for bit in range(0, width * depth, depth)
                    )
                if invalid_index:
                    raise ValueError("pixel index exceeds PNG palette")
            if padding:
                digest.update(row[:-1])
                digest.update(bytes([(row[-1] >> padding) << padding]))
            else:
                digest.update(row)
            previous = row
    return digest.digest()


def inspect_png(data):
    if not data.startswith(b"\x89PNG\r\n\x1a\n"):
        raise ValueError("missing PNG signature")

    offset = 8
    header = None
    image_chunks = []
    color_mapping = {}
    while offset + 12 <= len(data):
        size, kind = struct.unpack_from(">I4s", data, offset)
        end = offset + 8 + size
        if end + 4 > len(data):
            raise ValueError("truncated chunk")
        payload = data[offset + 8:end]
        checksum, = struct.unpack_from(">I", data, end)
        if zlib.crc32(payload, zlib.crc32(kind)) != checksum:
            raise ValueError("bad chunk checksum")
        offset = end + 4
        if header is None:
            if kind != b"IHDR" or size != 13:
                raise ValueError("missing image header")
            header = struct.unpack(">IIBBBBB", payload)
        elif kind == b"PLTE":
            depth, color = header[2:4]
            entries, remainder = divmod(size, 3)
            if (kind in color_mapping or b"tRNS" in color_mapping or image_chunks or color in (0, 4)
                    or remainder or not 1 <= entries <= 256
                    or (color == 3 and entries > (1 << depth))):
                raise ValueError("invalid PNG palette")
            color_mapping[kind] = payload
        elif kind == b"tRNS":
            depth, color = header[2:4]
            if kind in color_mapping or image_chunks:
                raise ValueError("invalid PNG transparency order")
            if color == 3:
                palette_entries = len(color_mapping.get(b"PLTE", b"")) // 3
                valid = size <= palette_entries and b"PLTE" in color_mapping
            else:
                samples = {0: 1, 2: 3}.get(color)
                valid = samples is not None and size == samples * 2
                if valid and depth < 16:
                    mask = (1 << depth) - 1
                    payload = b"".join(
                        struct.pack(">H", value & mask)
                        for value, in struct.iter_unpack(">H", payload)
                    )
            if not valid:
                raise ValueError("invalid PNG transparency")
            color_mapping[kind] = payload
        elif kind == b"IDAT":
            if header[3] == 3 and b"PLTE" not in color_mapping:
                raise ValueError("indexed PNG is missing its palette")
            image_chunks.append(payload)
        elif kind == b"IEND":
            if not size and offset == len(data) and image_chunks:
                break
            raise ValueError("invalid image end")
    else:
        raise ValueError("missing image end")

    width, height, depth, color, compression, filtering, interlace = header
    channels, depths = {
        0: (1, (1, 2, 4, 8, 16)), 2: (3, (8, 16)), 3: (1, (1, 2, 4, 8)),
        4: (2, (8, 16)), 6: (4, (8, 16)),
    }.get(color, (0, ()))
    if (not width or not height or depth not in depths or compression or
            filtering or interlace not in (0, 1)):
        raise ValueError("invalid image header")

    passes = ((0, 0, 1, 1),)
    if interlace:
        passes = ((0, 0, 8, 8), (4, 0, 8, 8), (0, 4, 4, 8), (2, 0, 4, 4),
                  (0, 2, 2, 4), (1, 0, 2, 2), (0, 1, 1, 2))
    rows = []
    for x, y, dx, dy in passes:
        pass_width = (width - x + dx - 1) // dx
        pass_height = (height - y + dy - 1) // dy
        if pass_width > 0 and pass_height > 0:
            row_size = 1 + (pass_width * channels * depth + 7) // 8
            rows.append((row_size, pass_height, pass_width))
    expected = sum(stride * count for stride, count, _ in rows)
    if expected > 128 * 1024 * 1024:
        raise ValueError("image exceeds the 128 MiB decoded size limit")
    stream = zlib.decompressobj()
    pixels = stream.decompress(b"".join(image_chunks), expected + 1)
    if len(pixels) != expected or not stream.eof or stream.unused_data:
        raise ValueError("invalid image data length")
    palette = color_mapping.get(b"PLTE", b"") if color == 3 else b""
    transparency = color_mapping.get(b"tRNS", b"")
    if color == 3:
        transparency = transparency.rstrip(b"\xff")
    signature = width, height, depth, color, interlace, palette, transparency
    entries = len(palette) // 3 if color == 3 else None
    return signature, raster_hash(pixels, rows, channels, depth, entries)


def verify(root, sizes, min_bytes, locales, scenes):
    seen = {}
    errors = []
    for locale in locales.split(","):
        for scene in scenes:
            relative = f"{locale}/{scene}.png"
            try:
                data = (root / relative).read_bytes()
                try:
                    signature, digest = inspect_png(data)
                    width, height, _, color, *_ = signature
                except (ValueError, zlib.error) as error:
                    raise ValueError(f"invalid PNG ({error})") from error
                dimensions = f"{width}x{height}"
                if sizes and dimensions not in sizes.split():
                    raise ValueError(f"is {dimensions}, not an App Store size ({sizes})")
                if sizes and color != 2:
                    raise ValueError("App Store screenshots must be RGB (color type 2)")
                if len(data) < min_bytes:
                    raise ValueError(f"is only {len(data)} bytes")
                image = signature, digest
                if image in seen:
                    raise ValueError(f"identical frames: {seen[image]} == {relative}")
                seen[image] = relative
            except (ValueError, OSError) as error:
                errors.append(f"{root.name}/{relative}: {error}")
    for error in errors:
        print(error, file=sys.stderr)
    return not errors


if __name__ == "__main__":
    directory, sizes, min_bytes, locales, *scenes = sys.argv[1:]
    sys.exit(not verify(Path(directory), sizes, int(min_bytes), locales, scenes))
