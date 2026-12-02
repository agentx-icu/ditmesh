#!/usr/bin/env bash
# Product-screenshot pipeline — one command, every platform this host can drive.
#
#   tool/screenshots/capture.sh [--platforms macos,ios,ipad,android,linux,windows]
#                               [--locales en,zh] [--device <flutter device id>]
#                               [--style white|classic|radio|cartoon|all]
#                               [--theme light|dark|system]
#                               [--out <dir>] [--keep] [--help]
#                               [--from <completed CI screenshot root>]
#
# For each platform it runs apps/ditmesh/integration_test/screenshots_test.dart
# through `flutter drive` on a real device/simulator/desktop window with the
# in-memory backend (--dart-define=DITMESH_FAKE_BACKEND=true), seeded with
# demo data, in every locale. The app captures its own Flutter layer (no OS
# permission, no window grab) and the driver writes the PNGs to a staging
# directory. A platform is published into doc/screenshots/<platform>/<locale>/
# only when every scene of every locale is present, non-trivial and distinct;
# otherwise the committed frames stay untouched and the staging dir is kept.
#
#   --platforms  comma list (default: macos). ios = iPhone simulator,
#                ipad = iPad simulator, android = emulator/device.
#                ios / ipad capture at App Store sizes: without --device the
#                script boots the 6.9" iPhone (iPhone 17/16 Pro Max,
#                1320x2868) or the 13" iPad (iPad Pro 13-inch, 2064x2752)
#                simulator itself, and verify rejects any other frame size
#                and any frame with an alpha channel.
#                Every platform captures the complete DitMesh chat app.
#   --locales    canonical comma list: en,zh,zh_Hant,ja,ko,de,fr,es,pt,ru.
#                Default en,zh; custom language sets require --out.
#   --style      white|classic|radio|cartoon|all (default white).
#                all creates one profile folder per style under --out.
#   --theme      light|dark|system (default light).
#                Custom style/theme requires --out outside the gallery.
#   --device     use this Flutter device id instead of auto-picking one
#                (single platform only; the id must belong to that platform)
#   --out        publish root (default: doc/screenshots)
#   --from       verify and publish an already completed CI capture instead
#                of driving a local device; preserves the source directory
#   --keep       keep the staging directory even on success
#
# Env: DITMESH_SHOT_STAGING (staging dir; default a fresh temp dir, always
#      kept when the run fails), DITMESH_SHOT_WINDOW (desktop window, default
#      1280x800), DITMESH_SHOT_PIXEL_RATIO (capture scale), DITMESH_SHOT_THEME
#      (light|dark|system, default light) — each forwarded as a --dart-define.
#
# Do not steal focus from the desktop window while it runs.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
APP_DIR="$REPO_ROOT/apps/ditmesh"
ALL_LOCALES="en,zh"
PLATFORMS="macos"
LOCALES="$ALL_LOCALES"
STYLE="${DITMESH_SHOT_STYLE-white}"
THEME="${DITMESH_SHOT_THEME-light}"
DEVICE=""
OUT="$REPO_ROOT/doc/screenshots"
OUT_SET=0
KEEP=0
FROM=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --platforms) PLATFORMS="${2:-}"; shift 2 ;;
    --platforms=*) PLATFORMS="${1#*=}"; shift ;;
    --locales) [[ $# -ge 2 ]] || { echo '--locales requires a value' >&2; exit 64; }; LOCALES="${2:-}"; shift 2 ;;
    --locales=*) LOCALES="${1#*=}"; shift ;;
    --style) [[ $# -ge 2 ]] || { echo '--style requires a value' >&2; exit 64; }; STYLE="${2-}"; shift 2 ;;
    --style=*) STYLE="${1#*=}"; shift ;;
    --theme) [[ $# -ge 2 ]] || { echo '--theme requires a value' >&2; exit 64; }; THEME="${2-}"; shift 2 ;;
    --theme=*) THEME="${1#*=}"; shift ;;
    --device) DEVICE="${2:-}"; shift 2 ;;
    --device=*) DEVICE="${1#*=}"; shift ;;
    --out) OUT="${2:-}"; OUT_SET=1; shift 2 ;;
    --out=*) OUT="${1#*=}"; OUT_SET=1; shift ;;
    --keep) KEEP=1; shift ;;
    --from) FROM="${2:-}"; [[ -n "$FROM" ]] || { echo '--from requires a directory' >&2; exit 64; }; shift 2 ;;
    --from=*) FROM="${1#*=}"; [[ -n "$FROM" ]] || { echo '--from requires a directory' >&2; exit 64; }; shift ;;
    --help|-h) sed -n '2,/^set -euo pipefail/{/^set -euo pipefail/d;p;}' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown flag: $1" >&2; exit 64 ;;
  esac
done

GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
info() { echo -e "${GREEN}[capture]${NC} $*"; }
warn() { echo -e "${YELLOW}[capture]${NC} $*"; }
err()  { echo -e "${RED}[capture]${NC} $*" >&2; }
step() { echo -e "${CYAN}==>${NC} $*"; }

# Must match kScenes in apps/ditmesh/integration_test/support/scene_walk.dart.
CHAT_SCENES=(welcome create_identity backup_wizard chat_list conversation contacts
             groups group_conversation reference translator listen me network_bootstrap)
SCENES=("${CHAT_SCENES[@]}")
# DitMesh includes chat on every platform, including iPhone and iPad.
variant_for() { echo chat; }
MIN_BYTES=8192

# ── argument validation (bash 3.2: an empty array is unbound under set -u) ──
declare -a SELECTED=() SELECTED_LOCALES=()
IFS=',' read -r -a SELECTED <<< "${PLATFORMS// /}" || true
IFS=',' read -r -a SELECTED_LOCALES <<< "${LOCALES// /}" || true
[[ ${#SELECTED[@]} -gt 0 && ${#SELECTED_LOCALES[@]} -gt 0 ]] \
  || { err "--platforms and --locales must not be empty"; exit 64; }
for p in "${SELECTED[@]}"; do
  case "$p" in macos|ios|ipad|android|linux|windows) ;;
    *) err "unknown platform: '$p' (macos|ios|ipad|android|linux|windows)"; exit 64 ;; esac
done
LOCALES="${LOCALES// /}"
[[ "$LOCALES" != *, && "$LOCALES" != ,* && "$LOCALES" != *,,* ]] \
  || { err "empty locale in --locales"; exit 64; }
seen=","
for l in "${SELECTED_LOCALES[@]}"; do
  case "$l" in en|zh|zh_Hant|ja|ko|de|fr|es|pt|ru) ;;
    *) err "unknown locale: '$l' (en,zh,zh_Hant,ja,ko,de,fr,es,pt,ru)"; exit 64 ;; esac
  [[ "$seen" != *",$l,"* ]] || { err "duplicate locale: '$l'"; exit 64; }
  seen+="$l,"
done
case "$STYLE" in white|classic|radio|cartoon|all) ;;
  *) err "unknown style: '$STYLE' (white|classic|radio|cartoon|all)"; exit 64 ;; esac
case "$THEME" in light|dark|system) ;;
  *) err "unknown theme: '$THEME' (light|dark|system)"; exit 64 ;; esac
[[ -n "$DEVICE" && ${#SELECTED[@]} -gt 1 ]] && { err "--device applies to a single platform"; exit 64; }
[[ -n "$FROM" && -n "$DEVICE" ]] && { err "--from cannot be combined with --device"; exit 64; }
if [[ "$LOCALES" != "$ALL_LOCALES" || "$STYLE" != white || "$THEME" != light ]]; then
  [[ "$OUT_SET" == 1 ]] || { err "custom locale/style/theme requires explicit --out"; exit 64; }
  profile_out="$OUT"; profile_gallery="$REPO_ROOT/doc/screenshots"
  if command -v cygpath >/dev/null 2>&1; then
    profile_out="$(cygpath -m "$profile_out")"
    profile_gallery="$(cygpath -m "$profile_gallery")"
  fi
  python3 - "$profile_out" "$profile_gallery" "$STYLE" "${SELECTED[@]}" <<'PROFILE' || exit 64
import os, sys

def canonical(path):
    value = os.path.normcase(os.path.realpath(path))
    return value.casefold() if sys.platform == "darwin" else value

output, gallery_path, style, *platforms = sys.argv[1:]
gallery = canonical(gallery_path)
targets = [output]
# With --style all, each child invocation checks the final platform paths.
if style != "all":
    targets.extend(os.path.join(output, platform) for platform in platforms)
for target in targets:
    resolved = canonical(target)
    try:
        protected = os.path.commonpath([resolved, gallery]) == gallery
    except ValueError:  # Different Windows drives cannot be the gallery.
        protected = False
    if protected:
        print("custom captures cannot overwrite the canonical gallery", file=sys.stderr)
        sys.exit(64)
PROFILE
fi
[[ -n "$OUT" ]] || { err "--out must not be empty"; exit 64; }
if [[ "$STYLE" == all ]]; then
  matrix_staging="${DITMESH_SHOT_STAGING:-}"
  for style in white classic radio cartoon; do
    args=(--platforms "$PLATFORMS" --locales "$LOCALES" --style "$style" --theme "$THEME" --out "$OUT/$style")
    [[ -z "$DEVICE" ]] || args+=(--device "$DEVICE")
    [[ -z "$FROM" ]] || args+=(--from "$FROM/$style")
    [[ "$KEEP" != 1 ]] || args+=(--keep)
    env DITMESH_SHOT_STAGING="${matrix_staging:+$matrix_staging/$style}" \
      bash "${BASH_SOURCE[0]}" "${args[@]}"
  done
  exit 0
fi

# ── staging: a fresh temp dir unless DITMESH_SHOT_STAGING names one; kept on
# any unsuccessful exit (Ctrl-C included) so the frames can be inspected ──
if [[ -n "$FROM" ]]; then
  [[ -d "$FROM" ]] || { err "--from directory does not exist: $FROM"; exit 64; }
  STAGING="$FROM"; KEEP=1
elif [[ -n "${DITMESH_SHOT_STAGING:-}" ]]; then
  mkdir -p "$DITMESH_SHOT_STAGING"
  STAGING="$(mktemp -d "$DITMESH_SHOT_STAGING/run.XXXXXX")"
else
  STAGING="$(mktemp -d "${TMPDIR:-/tmp}/ditmesh_shots.XXXXXX")"
fi
# Absolute, because flutter drive runs from $APP_DIR while verify/publish run
# from here; and in native form on Windows (`pwd -W` gives C:/..., which the
# Dart driver understands and Git Bash accepts too).
STAGING="$(cd "$STAGING" && { pwd -W 2>/dev/null || pwd; })"
check_capture_paths() {
  command -v python3 >/dev/null 2>&1 || { err "python3 is required to check capture paths"; exit 64; }
  IMPORT_OUT="$OUT"
  # Python on Windows needs native paths rather than Git Bash /c/... paths.
  if command -v cygpath >/dev/null 2>&1; then IMPORT_OUT="$(cygpath -m "$OUT")"; fi
  python3 - "$STAGING" "$IMPORT_OUT" "$PLATFORMS" "$LOCALES" "${SCENES[@]}" <<'PY'
import os, sys

def canonical(path):
    path = os.path.normcase(os.path.realpath(path))
    # Conservatively reject case aliases on macOS's usual insensitive volumes.
    return path.casefold() if sys.platform == "darwin" else path

source, output = map(canonical, sys.argv[1:3])
platforms = sys.argv[3].replace(" ", "").split(",")
locales = sys.argv[4].replace(" ", "").split(",")
# CI zip captures are regular directories/files. Reject nested source links
# so a destination swap cannot remove a later locale's aliased source.
for platform in platforms:
    paths = [os.path.join(sys.argv[1], platform)]
    for locale in locales:
        folder = os.path.join(sys.argv[1], platform, locale)
        paths.append(folder)
        paths.extend(os.path.join(folder, scene + ".png") for scene in sys.argv[5:])
    if any(os.path.islink(path) for path in paths):
        print("--from selected directories and PNGs must not be symlinks", file=sys.stderr)
        sys.exit(64)
targets = [output]
for platform in platforms:
    for locale in locales:
        targets.append(canonical(os.path.join(sys.argv[2], platform, locale)))
for target in targets:
    try:
        overlap = os.path.commonpath([source, target]) in (source, target)
    except ValueError:  # Different Windows drives cannot overlap.
        overlap = False
    if overlap:
        print("capture staging and --out must be separate, non-overlapping directories", file=sys.stderr)
        sys.exit(64)
PY
}
if ! check_capture_paths; then
  if [[ -z "$FROM" ]]; then rmdir "$STAGING"; fi
  exit 64
fi
on_exit() {
  local rc="$1"
  if [[ "$rc" != "0" || "$KEEP" == "1" ]]; then
    err "staging kept at $STAGING"
  else
    rm -rf "$STAGING"
  fi
}
trap 'on_exit $?' EXIT

# ── device selection ─────────────────────────────────────────────────────────
# Prints the Flutter device id for a platform (auto-pick), or checks that an
# explicit id belongs to that platform. Exit 0 with an id, 1 when nothing
# matches, 2 when the listing itself failed (missing python3, flutter error).
pick_device() {  # <platform> [<explicit id>]
  local platform="$1" want_id="${2:-}" listing
  command -v python3 >/dev/null 2>&1 || { err "python3 is required to read 'flutter devices --machine' (or pass --device)"; return 2; }
  listing="$(cd "$APP_DIR" && flutter devices --machine 2>/dev/null)" || { err "flutter devices failed"; return 2; }
  printf '%s' "$listing" | python3 -c '
import json, sys
want, want_id = sys.argv[1], sys.argv[2]
prefix = {"macos": "darwin", "linux": "linux", "windows": "windows",
          "ios": "ios", "ipad": "ios", "android": "android"}[want]
try:
    rows = json.load(sys.stdin)
except ValueError:
    sys.exit(2)
for d in rows:
    tp, name, dev_id = d.get("targetPlatform", ""), d.get("name", ""), d.get("id", "")
    if not tp.startswith(prefix):
        continue
    if want == "ios" and "iPad" in name:
        continue
    if want == "ipad" and "iPad" not in name:
        continue
    if want_id and dev_id != want_id:
        continue
    print(dev_id); sys.exit(0)
sys.exit(1)
' "$platform" "$want_id"
}

# ── App Store simulators ─────────────────────────────────────────────────────
# Prints the UDID of the simulator whose screen is an App Store screenshot
# size for <platform> (ios: 6.9" iPhone, ipad: 13" iPad), booting it when it
# is shut down. Newest model first; exit 1 when none is installed.
store_simulator() {  # <platform>
  local platform="$1" udid
  command -v xcrun >/dev/null 2>&1 || { err "$platform: xcrun not found (App Store simulators need Xcode)"; return 1; }
  udid="$(xcrun simctl list devices available --json | python3 -c '
import json, sys
names = {
    "ios": ["iPhone 17 Pro Max", "iPhone 16 Pro Max"],
    "ipad": ["iPad Pro 13-inch (M5)", "iPad Pro 13-inch (M4)"],
}[sys.argv[1]]
found = {}
for runtime, rows in json.load(sys.stdin)["devices"].items():
    for d in rows:
        if d.get("isAvailable") and d.get("name") in names:
            found.setdefault(d["name"], d["udid"])
for name in names:
    if name in found:
        print(found[name]); sys.exit(0)
sys.exit(1)
' "$platform")" || { err "$platform: no App Store size simulator installed (see store_simulator in $0)"; return 1; }
  if ! xcrun simctl list devices | grep -q "$udid) (Booted)"; then
    info "$platform: booting simulator $udid" >&2  # stdout is the result
    xcrun simctl boot "$udid" >/dev/null 2>&1 || true
    xcrun simctl bootstatus "$udid" -b >/dev/null || { err "$platform: simulator $udid did not boot"; return 1; }
  fi
  printf '%s\n' "$udid"
}

# Accepted App Store screenshot sizes (portrait WxH) per platform; empty =
# no size rule.
store_sizes() {  # <platform>
  case "$1" in
    ios) echo "1320x2868 1290x2796" ;;   # 6.9" (required), 6.7"
    ipad) echo "2064x2752 2048x2732" ;;  # 13" (required)
    *) echo "" ;;
  esac
}

# Validate the actual PNGs before replacing any locale for this platform.
verify() {
  local platform="$1"
  python3 "$REPO_ROOT/tool/screenshots/verify_png.py" \
    "$STAGING/$platform" "$(store_sizes "$platform")" "$MIN_BYTES" "$LOCALES" "${SCENES[@]}"
}

# Assemble a complete replacement next to the destination. Keep the old
# directory until the rename succeeds so a failed publish can restore it.
publish() {
  local platform="$1" locale work dst scene
  mkdir -p "$OUT/$platform" || return 1
  for locale in "${SELECTED_LOCALES[@]}"; do
    dst="$OUT/$platform/$locale"
    work="$(mktemp -d "$OUT/$platform/.$locale.publish.XXXXXX")" || return 1
    if ! mkdir "$work/new"; then
      rmdir "$work"
      return 1
    fi
    for scene in "${SCENES[@]}"; do
      if ! cp "$STAGING/$platform/$locale/$scene.png" "$work/new/$scene.png"; then
        err "publish: copy of $locale/$scene failed"
        rm -rf "$work"
        return 1
      fi
    done
    if [[ -e "$dst" || -L "$dst" ]]; then
      if ! mv "$dst" "$work/previous"; then
        rm -rf "$work"
        return 1
      fi
    fi
    if ! mv "$work/new" "$dst"; then
      err "publish: could not move $work/new into place"
      if [[ -e "$work/previous" || -L "$work/previous" ]]; then
        if ! mv "$work/previous" "$dst"; then
          err "publish: previous gallery preserved at $work/previous"
          return 1
        fi
      fi
      rm -rf "$work"
      return 1
    fi
    rm -rf "$work" || return 1
  done
  info "published $platform → $OUT/$platform/{${LOCALES}}/"
}

# The screenshot app uses the fake backend on every platform. Native build
# scripts should allow a UI-only bundle when the Tox library is absent.
export DITMESH_ALLOW_MISSING_FFI=1

capture_platform() {  # <platform>
  local platform="$1" device rc=0
  local variant; variant="$(variant_for "$platform")"
  SCENES=("${CHAT_SCENES[@]}")
  if [[ -z "$FROM" ]]; then
    local want="$DEVICE"
    if [[ -z "$want" && ( "$platform" == "ios" || "$platform" == "ipad" ) ]]; then
      want="$(store_simulator "$platform")" || return 1
    fi
    device="$(pick_device "$platform" "$want")" || rc=$?
    if [[ $rc -eq 2 ]]; then return 1; fi
    if [[ $rc -ne 0 || -z "$device" ]]; then
      if [[ -n "$DEVICE" ]]; then err "$platform: device '$DEVICE' is not a $platform device (see: flutter devices)"
      else err "$platform: no matching device (see: flutter devices, or pass --device)"; fi
      return 1
    fi
    step "$platform on device $device"
    (cd "$APP_DIR" && DITMESH_SHOT_OUT="$STAGING" flutter drive \
      --driver=test_driver/integration_test.dart \
      --target=integration_test/screenshots_test.dart \
      -d "$device" \
      --dart-define=DITMESH_FAKE_BACKEND=true \
      --dart-define=DITMESH_SHOT_PLATFORM="$platform" \
      --dart-define=DITMESH_SHOT_VARIANT="$variant" \
      --dart-define=DITMESH_SHOT_LOCALES="$LOCALES" \
      ${DITMESH_SHOT_WINDOW:+--dart-define=DITMESH_SHOT_WINDOW="$DITMESH_SHOT_WINDOW"} \
      ${DITMESH_SHOT_PIXEL_RATIO:+--dart-define=DITMESH_SHOT_PIXEL_RATIO="$DITMESH_SHOT_PIXEL_RATIO"} \
      --dart-define=DITMESH_SHOT_STYLE="$STYLE" \
      --dart-define=DITMESH_SHOT_THEME="$THEME") \
      || { err "$platform: flutter drive failed"; return 1; }
  else
    step "$platform from completed CI capture $STAGING"
  fi
  verify "$platform" || return 1
  publish "$platform"
}

declare -a OK=() FAIL=()
for platform in "${SELECTED[@]}"; do
  echo ""; info "════════ $platform ════════"
  if capture_platform "$platform"; then OK+=("$platform"); else FAIL+=("$platform"); fi
done

echo ""; info "════════ done ════════"
[[ ${#OK[@]} -gt 0 ]] && info "succeeded: ${OK[*]}"
if [[ ${#FAIL[@]} -gt 0 ]]; then
  err "failed: ${FAIL[*]}"
  exit 1
fi
