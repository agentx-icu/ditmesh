[简体中文](./README.zh-CN.md)

# Product screenshots and visual matrix

The default command drives the real ditmesh application and preserves the canonical English/Simplified Chinese, Minimal White, light-theme gallery. Six targets are supported: macos, linux, windows, ios (iPhone), ipad and android. Desktop captures use the host OS; mobile captures use a device/emulator. iPhone/iPad captures validate App Store dimensions and opaque RGB PNGs.

```bash
tool/screenshots/capture.sh --platforms macos
tool/screenshots/capture.sh --platforms android --device emulator-5554
tool/screenshots/capture.sh --locales zh_Hant,ja,ko --style classic --theme dark --out build/visual-brass
tool/screenshots/capture.sh --locales en,zh,zh_Hant,ja,ko,de,fr,es,pt,ru --style all --out build/visual-all
```

Canonical language tags are `en,zh,zh_Hant,ja,ko,de,fr,es,pt,ru`. Styles are `white,classic,radio,cartoon`; `--style all` captures all four into `<out>/<style>/<platform>/<locale>/<scene>.png`. A single style uses `<out>/<platform>/<locale>/<scene>.png`. Theme accepts `light,dark,system`. `DITMESH_SHOT_STYLE` and `DITMESH_SHOT_THEME` provide environment defaults; explicit flags override them. The harness applies the requested style and parses Traditional Chinese as the Hant script.

Every custom locale set, style or theme requires an explicit `--out` outside `doc/screenshots`, including aliases and descendant paths. The default canonical gallery is preserved. For completed captures from another host, use `--from /path/to/screenshots` with the same locale/style/theme arguments and a separate output. For `--style all`, the source contains one folder per style. Selected source directories/PNGs cannot be symlinks. Failures in completeness, PNG integrity, size or distinct-frame checks preserve that profile's prior gallery; different platform/style profiles are published independently.

`--keep` retains staging. `DITMESH_SHOT_STAGING` sets the parent directory for fresh staging. Failed captures print the exact staging path. All-style runs use a separate parent per style. `DITMESH_SHOT_WINDOW` sets desktop logical size (default 1280x800), and `DITMESH_SHOT_PIXEL_RATIO` overrides capture scale. The application is wrapped in a RepaintBoundary; PNGs travel through integration-test report data to the host driver. Navigation uses localized labels and stable keys, and every scene is asserted before capture. Demo participant names/messages can fall back to English in languages without translated seed copy.

The opt-in **Visual matrix** workflow runs on manual dispatch or the PR `ci:e2e` or `ci:full` label. It loads real Noto CJK, mono and serif fonts and renders **34 profiles / 68 PNGs**: ten languages on phone and desktop using Minimal White/light, plus four styles in light/dark on phone and desktop using English (shared profiles are deduplicated). Representative scenes are `conversation / group_conversation`. This checks each axis without multiplying every language, style, brightness and platform. The artifact includes `manifest.json`; the existing E2E workflow still captures all product scenes on three real desktop hosts.

Parser/apply regressions run as ordinary Flutter tests in `test/screenshots/shot_config_test.dart`. Import/publication regressions use private PNG fixtures: `python3 tool/screenshots/capture_import_test.py`. The actual matrix renderer is opt-in (`DITMESH_RENDER_MATRIX=true`, `DITMESH_MATRIX_DIR`, `DITMESH_MATRIX_FONT`, optional mono/serif font paths), so normal application tests do not export visual assets.

Each platform capture must contain 13 scenes in both English and Simplified Chinese, for a total of 26 frames. The network scene opens the bootstrap settings from Me and shows a configured automatic node. Import checks every scene in both languages before replacing the existing gallery. Platform sources and the separate phone layout renders are recorded in the [gallery](../../doc/screenshots/README.md).
