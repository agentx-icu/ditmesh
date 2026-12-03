#!/usr/bin/env python3
"""Exercise screenshot import/publish boundaries using disposable gallery copies."""

import hashlib
import os
from pathlib import Path
import shutil
import random
import struct
import zlib
import subprocess
import sys
import tempfile
import unittest

from verify_png import inspect_png

REPO = Path(__file__).resolve().parents[2]
SCRIPT = Path(os.environ.get("DITMESH_CAPTURE_TEST_SCRIPT", REPO / "tool/screenshots/capture.sh"))


def snapshot(root):
    return {
        str(path.relative_to(root)): hashlib.sha256(path.read_bytes()).hexdigest()
        for path in root.rglob("*")
        if path.is_file()
    }


def indexed_fixture(depth, row, *chunks, width=1, color=3):
    def chunk(kind, payload):
        return (struct.pack(">I", len(payload)) + kind + payload
                + struct.pack(">I", zlib.crc32(kind + payload)))

    header = struct.pack(">IIBBBBB", width, 1, depth, color, 0, 0, 0)
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header)
            + b"".join(chunk(kind, payload) for kind, payload in chunks)
            + chunk(b"IDAT", zlib.compress(b"\x00" + row)) + chunk(b"IEND", b""))


class PngPaletteTest(unittest.TestCase):
    def test_out_of_range_index_is_rejected_at_each_depth(self):
        for depth in (1, 2, 4, 8):
            with self.subTest(depth=depth), self.assertRaisesRegex(ValueError, "palette"):
                inspect_png(indexed_fixture(depth, bytes([1 << (8 - depth)]),
                                            (b"PLTE", b"\x00\x00\x00")))

    def test_unused_packed_row_bits_do_not_affect_signature_or_palette(self):
        palette = (b"PLTE", b"\x00\x00\x00")
        self.assertEqual(inspect_png(indexed_fixture(2, b"\x00", palette)),
                         inspect_png(indexed_fixture(2, b"\x3f", palette)))

    def test_transparency_obeys_palette_and_color_type(self):
        palette = (b"PLTE", b"\x00\x00\x00")
        alpha = (b"tRNS", b"\x00")
        inspect_png(indexed_fixture(8, b"\x00", palette, alpha))
        for chunks in ((palette, (b"tRNS", b"\x00\x00")), (alpha, palette),
                       (palette, alpha, alpha)):
            with self.subTest(chunks=chunks), self.assertRaisesRegex(ValueError, "transparency"):
                inspect_png(indexed_fixture(8, b"\x00", *chunks))
        with self.assertRaisesRegex(ValueError, "transparency"):
            inspect_png(indexed_fixture(8, bytes(4), alpha, color=6))

    def test_suggested_rgb_palette_does_not_hide_duplicate_pixels(self):
        row = b"\xff\x00\x00"
        self.assertEqual(inspect_png(indexed_fixture(8, row, color=2)),
                         inspect_png(indexed_fixture(8, row, (b"PLTE", bytes(3)), color=2)))


class CaptureImportTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix="ditmesh_import_test_")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.source = self.root / "source"
        self.output = self.root / "output"
        # Private valid PNG fixtures keep importer tests independent of the
        # capture gallery and the host's ability to run a desktop application.
        scenes = self.scenes = ("welcome", "create_identity", "backup_wizard", "chat_list",
                  "conversation", "contacts", "groups", "group_conversation",
                  "reference", "translator", "listen", "me", "network_bootstrap")
        for locale in ("en", "zh"):
            self.add_locale(locale)

    def add_locale(self, locale):
        folder = self.source / "macos" / locale
        folder.mkdir(parents=True, exist_ok=True)
        for scene in self.scenes:
            rng = random.Random(f"{locale}/{scene}")
            raw = b"".join(b"\x00" + rng.randbytes(96 * 3) for _ in range(96))
            def chunk(kind, data):
                return (struct.pack(">I", len(data)) + kind + data
                        + struct.pack(">I", zlib.crc32(kind + data)))
            png = (b"\x89PNG\r\n\x1a\n"
                   + chunk(b"IHDR", struct.pack(">IIBBBBB", 96, 96, 8, 2, 0, 0, 0))
                   + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b""))
            (folder / f"{scene}.png").write_bytes(png)

    def test_all_ten_canonical_locales_publish_to_explicit_output(self):
        locales = ("en", "zh", "zh_Hant", "ja", "ko", "de", "fr", "es", "pt", "ru")
        for locale in locales[2:]:
            self.add_locale(locale)
        before = snapshot(self.source)
        self.run_import(extra=("--locales", ",".join(locales)))
        self.assertEqual(snapshot(self.output), before)
        self.assertEqual(snapshot(self.source), before)

    def test_each_style_and_brightness_can_publish_to_explicit_output(self):
        before = snapshot(self.source)
        for style in ("white", "classic", "radio", "cartoon"):
            for theme in ("light", "dark", "system"):
                with self.subTest(style=style, theme=theme):
                    output = self.root / f"{style}-{theme}"
                    self.run_import(output=output, extra=("--style", style, "--theme", theme))
                    self.assertEqual(snapshot(output), before)
        self.assertEqual(snapshot(self.source), before)

    def test_all_styles_keep_separate_profile_folders(self):
        matrix = self.root / "matrix"
        for style in ("white", "classic", "radio", "cartoon"):
            shutil.copytree(self.source, matrix / style)
        before = snapshot(matrix)
        self.run_import(source=matrix, extra=("--style", "all"))
        self.assertEqual(snapshot(self.output), before)
        self.assertEqual(snapshot(matrix), before)

    def test_custom_profile_requires_explicit_output(self):
        for args in (("--locales", "en"), ("--style", "radio"),
                     ("--style", "all"), ("--theme", "dark")):
            with self.subTest(args=args):
                result = subprocess.run(["bash", str(SCRIPT), "--from", str(self.source), *args],
                                        cwd=REPO, text=True, capture_output=True, timeout=30)
                self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
                self.assertIn("explicit --out", result.stderr)
        self.assertFalse(self.output.exists())

    def test_custom_profile_cannot_overwrite_canonical_gallery(self):
        result = subprocess.run(["bash", str(SCRIPT), "--from", str(self.source),
                                 "--style", "radio", "--out", str(REPO / "doc/screenshots")],
                                cwd=REPO, text=True, capture_output=True, timeout=30)
        self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertIn("canonical gallery", result.stderr)

    def test_custom_capture_cannot_alias_gallery_through_platform(self):
        sandbox = self.root / "checkout"
        tool = sandbox / "tool/screenshots"
        tool.mkdir(parents=True)
        for name in ("capture.sh", "verify_png.py"):
            source = SCRIPT.with_name(name)
            if source.exists():
                shutil.copyfile(source, tool / name)
        gallery = sandbox / "doc/screenshots/macos"
        gallery.mkdir(parents=True)
        (gallery / "marker").write_text("canonical", encoding="utf-8")
        before = snapshot(gallery)
        self.output.mkdir()
        (self.output / "macos").symlink_to(gallery, target_is_directory=True)
        result = subprocess.run(
            ["bash", str(tool / "capture.sh"), "--from", str(self.source),
             "--out", str(self.output), "--style", "radio"],
            cwd=sandbox, text=True, capture_output=True, timeout=30,
        )
        self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertIn("canonical gallery", result.stderr)
        self.assertEqual(snapshot(gallery), before)

    def test_invalid_locale_style_theme_and_environment_do_not_publish(self):
        for args in (("--locales", "en,en"), ("--locales", "en,"),
                     ("--locales", "unknown"), ("--style", "unknown"),
                     ("--style", ""), ("--theme", "unknown"), ("--theme", "")):
            with self.subTest(args=args):
                self.run_import(extra=args, expected=64)
        for knob in ("DITMESH_SHOT_STYLE", "DITMESH_SHOT_THEME"):
            for value in ("unknown", ""):
                with self.subTest(knob=knob, value=value):
                    result = subprocess.run(["bash", str(SCRIPT), "--from", str(self.source),
                                             "--out", str(self.output)], cwd=REPO,
                                            env={**os.environ, knob: value},
                                            text=True, capture_output=True, timeout=30)
                    self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertFalse(self.output.exists())

    def run_import(self, *, source=None, output=None, extra=(), expected=0):
        result = subprocess.run(
            ["bash", str(SCRIPT), "--platforms", "macos", "--from",
             str(source or self.source), "--out", str(output or self.output), *extra],
            cwd=REPO, text=True, capture_output=True, timeout=30,
        )
        self.assertEqual(result.returncode, expected, result.stdout + result.stderr)
        return result

    def protect_destination(self):
        marker = self.output / "macos/en/previous-gallery.txt"
        marker.parent.mkdir(parents=True)
        marker.write_text("previous complete capture", encoding="utf-8")
        return snapshot(self.output)

    def test_complete_capture_publishes_without_changing_source(self):
        before = snapshot(self.source)
        result = self.run_import()
        self.assertEqual(snapshot(self.output), before)
        self.assertEqual(snapshot(self.source), before)
        self.assertEqual(len(before), 26)
        self.assertIn("from completed CI capture", result.stdout)

    def test_missing_network_settings_keeps_previous_gallery(self):
        before = self.protect_destination()
        (self.source / "macos/en/network_bootstrap.png").unlink()
        self.run_import(expected=1)
        self.assertEqual(snapshot(self.output), before)

    def test_missing_frame_keeps_previous_gallery(self):
        before = self.protect_destination()
        (self.source / "macos/zh/welcome.png").unlink()
        self.run_import(expected=1)
        self.assertEqual(snapshot(self.output), before)

    def test_non_png_payload_cannot_replace_gallery(self):
        before = self.protect_destination()
        frame = self.source / "macos/en/welcome.png"
        frame.write_bytes(b"this is not a screenshot" * 500)
        result = self.run_import(expected=1)
        self.assertIn("invalid PNG", result.stderr)
        self.assertEqual(snapshot(self.output), before)

    def test_live_capture_cannot_reuse_stale_frames(self):
        before = self.protect_destination()
        staged_before = snapshot(self.source)
        bin_dir = self.root / "bin"
        bin_dir.mkdir()
        flutter = bin_dir / "flutter"
        flutter.write_text(
            """#!/bin/sh
if [ "$1" = devices ]; then
    echo '[{"id":"macos","targetPlatform":"darwin-arm64","isSupported":true}]'
elif [ "$1" = drive ]; then
    [ "$DITMESH_ALLOW_MISSING_FFI" = 1 ] || exit 73
    echo "test driver ran without producing frames"
fi
""",
            encoding="utf-8",
        )
        flutter.chmod(0o755)
        result = subprocess.run(
            ["bash", str(SCRIPT), "--platforms", "macos", "--out", str(self.output)],
            env={
                **os.environ,
                "PATH": str(bin_dir) + os.pathsep + os.environ["PATH"],
                "DITMESH_SHOT_STAGING": str(self.source),
            },
            cwd=REPO, text=True, capture_output=True, timeout=30,
        )
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertIn("test driver ran without producing frames", result.stdout)
        self.assertIn("staging kept at", result.stderr)
        self.assertEqual(snapshot(self.output), before)
        self.assertEqual(snapshot(self.source), staged_before)

    def test_indexed_png_without_palette_cannot_replace_gallery(self):
        before = self.protect_destination()
        rng = random.Random("indexed screenshot")
        raw = b"".join(b"\x00" + rng.randbytes(96) for _ in range(96))

        def chunk(kind, payload):
            return (struct.pack(">I", len(payload)) + kind + payload
                    + struct.pack(">I", zlib.crc32(kind + payload)))

        png = (b"\x89PNG\r\n\x1a\n"
               + chunk(b"IHDR", struct.pack(">IIBBBBB", 96, 96, 8, 3, 0, 0, 0))
               + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b""))
        (self.source / "macos" / "en" / f"{self.scenes[0]}.png").write_bytes(png)
        result = self.run_import(expected=1)
        self.assertIn("palette", result.stderr)
        self.assertEqual(snapshot(self.output), before)

    def test_truncated_png_cannot_replace_gallery(self):
        before = self.protect_destination()
        frame = self.source / "macos/en/welcome.png"
        frame.write_bytes(frame.read_bytes()[:-12])
        result = self.run_import(expected=1)
        self.assertIn("invalid PNG", result.stderr)
        self.assertEqual(snapshot(self.output), before)

    def test_failed_rename_restores_previous_gallery(self):
        before = self.protect_destination()
        bin_dir = self.root / "bin"
        bin_dir.mkdir()
        move = bin_dir / "mv"
        move.write_text(
            """#!/bin/sh
case "$1" in
    */.en.new.*|*/.en.publish.*/new) exit 1 ;;
esac
exec /bin/mv "$@"
""",
            encoding="utf-8",
        )
        move.chmod(0o755)
        result = subprocess.run(
            ["bash", str(SCRIPT), "--from", str(self.source), "--out", str(self.output)],
            env={**os.environ, "PATH": str(bin_dir) + os.pathsep + os.environ["PATH"]},
            cwd=REPO, text=True, capture_output=True, timeout=30,
        )
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)
        self.assertIn("could not move", result.stderr)
        self.assertEqual(snapshot(self.output), before)

    def test_duplicate_frames_keep_previous_gallery(self):
        before = self.protect_destination()
        shutil.copyfile(self.source / "macos/en/welcome.png",
                        self.source / "macos/en/create_identity.png")
        self.run_import(expected=1)
        self.assertEqual(snapshot(self.output), before)

    def test_same_pixels_with_different_png_encoding_are_duplicate_frames(self):
        before = self.protect_destination()
        first = self.source / "macos/en/welcome.png"
        second = self.source / "macos/en/create_identity.png"
        def chunk(kind, payload):
            return (struct.pack(">I", len(payload)) + kind + payload
                    + struct.pack(">I", zlib.crc32(kind + payload)))

        data = first.read_bytes()
        length, kind = struct.unpack_from(">I4s", data, 33)
        self.assertEqual(kind, b"IDAT")
        rgb_rows = zlib.decompress(data[41:41 + length])
        # The fixture uses unfiltered RGB rows. Encode the same image with
        # the Sub filter and a different ancillary chunk.
        sub_rows = []
        for start in range(0, len(rgb_rows), 289):
            row = rgb_rows[start + 1:start + 289]
            differences = bytes((value - left) % 256 for value, left in
                                zip(row, b"\x00" * 3 + row))
            sub_rows.append(b"\x01" + differences)
        second.write_bytes(data[:33] + chunk(b"IDAT", zlib.compress(b"".join(sub_rows)))
                           + chunk(b"tEXt", b"Comment\x00different metadata") + data[-12:])
        result = self.run_import(expected=1)
        self.assertIn("identical frames", result.stderr)
        self.assertEqual(snapshot(self.output), before)

    def test_live_capture_staging_must_be_outside_output(self):
        before = self.protect_destination()
        result = subprocess.run(
            ["bash", str(SCRIPT), "--out", str(self.output)],
            env={**os.environ, "DITMESH_SHOT_STAGING": str(self.output)},
            cwd=REPO, text=True, capture_output=True, timeout=30,
        )
        self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertIn("non-overlapping", result.stderr)
        self.assertEqual(snapshot(self.output), before)
        self.assertFalse(list(self.output.glob("run.*")))

    def test_source_and_output_cannot_overlap(self):
        before = snapshot(self.source)
        for output in (self.source, self.source / "nested-output", self.root):
            with self.subTest(output=output):
                self.run_import(output=output, expected=64)
                self.assertEqual(snapshot(self.source), before)

    def test_output_root_symlink_cannot_alias_source(self):
        before = snapshot(self.source)
        self.output.symlink_to(self.source, target_is_directory=True)
        self.run_import(expected=64)
        self.assertEqual(snapshot(self.source), before)

    def test_output_locale_symlink_cannot_alias_source(self):
        before = snapshot(self.source)
        (self.output / "macos").mkdir(parents=True)
        (self.output / "macos/en").symlink_to(self.source / "macos/zh", target_is_directory=True)
        self.run_import(expected=64)
        self.assertEqual(snapshot(self.source), before)

    def test_source_locale_symlink_preserves_both_locales(self):
        # English publication would delete the Chinese source without the guard.
        seed = self.output / "macos/en/zh-seed"
        seed.parent.mkdir(parents=True)
        shutil.move(self.source / "macos/zh", seed)
        (self.source / "macos/zh").symlink_to(seed, target_is_directory=True)
        before = snapshot(self.source), snapshot(self.output)
        self.run_import(expected=64)
        self.assertEqual((snapshot(self.source), snapshot(self.output)), before)
        self.assertEqual(len(list(seed.glob("*.png"))), 13)

    def test_source_platform_symlink_is_rejected(self):
        linked = self.root / "linked-platform"
        shutil.move(self.source / "macos", linked)
        (self.source / "macos").symlink_to(linked, target_is_directory=True)
        before = snapshot(linked)
        self.run_import(expected=64)
        self.assertEqual(snapshot(linked), before)
        self.assertFalse(self.output.exists())

    def test_source_png_symlink_is_rejected(self):
        frame = self.source / "macos/en/welcome.png"
        linked = self.root / "linked-frame.png"
        shutil.move(frame, linked)
        frame.symlink_to(linked)
        before = snapshot(self.source)
        self.run_import(expected=64)
        self.assertEqual(snapshot(self.source), before)
        self.assertFalse(self.output.exists())

    def test_partial_locale_can_publish_only_to_explicit_output(self):
        before = snapshot(self.source)
        self.run_import(extra=("--locales", "en"))
        self.assertEqual(len(list(self.output.rglob("*.png"))), 13)
        self.assertFalse((self.output / "macos/zh").exists())
        self.assertEqual(snapshot(self.source), before)

    def test_invalid_import_arguments_do_not_publish(self):
        commands = (
            ("--from",), ("--from=",), ("--style",), ("--theme",), ("--locales",),
            ("--from", str(self.root / "missing")),
            ("--from", str(self.source), "--device", "macos"),
        )
        for args in commands:
            with self.subTest(args=args):
                result = subprocess.run(["bash", str(SCRIPT), *args], cwd=REPO,
                                        text=True, capture_output=True, timeout=30)
                self.assertEqual(result.returncode, 64, result.stdout + result.stderr)
        self.assertFalse(self.output.exists())

    @unittest.skipUnless(sys.platform == "darwin", "macOS case-alias protection")
    def test_macos_case_alias_cannot_overlap_source(self):
        before = snapshot(self.source)
        self.run_import(output=Path(str(self.source).swapcase()), expected=64)
        self.assertEqual(snapshot(self.source), before)


if __name__ == "__main__":
    unittest.main(verbosity=2)
