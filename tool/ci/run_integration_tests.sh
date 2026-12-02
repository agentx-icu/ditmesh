#!/usr/bin/env bash
# Runs the automated apps/ditmesh/integration_test/*_test.dart suite on one
# device with the in-memory backend. Manual hardware probes run separately. Use one
# `flutter test` per file: several integration files in one run fail to attach
# to the second app launch on a desktop device.
#
#   bash tool/ci/run_integration_tests.sh <device-id> [extra flutter test args]
#
# A test file has up to DITMESH_E2E_TIMEOUT_SECONDS seconds (default: 900).
# Every file runs even after a failure or timeout, and any failure makes
# the suite exit nonzero after listing the files that failed.
set -euo pipefail
[[ -n ${1:-} ]] || { echo "Usage: run_integration_tests.sh <device-id> [args...]" >&2; exit 64; }
device="$1"; shift
attempt_timeout="${DITMESH_E2E_TIMEOUT_SECONDS:-900}"
[[ $attempt_timeout =~ ^[1-9][0-9]{0,8}$ ]] || { echo "DITMESH_E2E_TIMEOUT_SECONDS must be a positive integer" >&2; exit 64; }
command -v python3 >/dev/null || { echo "Python 3 is required for the integration test timeout" >&2; exit 127; }
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
flutter_shell="$BASH"
if [[ $OSTYPE == msys* || $OSTYPE == cygwin* ]]; then
  # Native Python must launch this Git Bash, rather than Windows' WSL shim.
  flutter_shell="$(cygpath -w "$flutter_shell")"
fi
# UI-only build: the fake backend never loads libtim2tox_ffi, so the iOS
# Podfile and Android Gradle build must not require it.
export DITMESH_ALLOW_MISSING_FFI=1
cd "$script_dir/../../apps/ditmesh"
shopt -s nullglob
failed=()
ran=0
for f in integration_test/*_test.dart; do
  case "${f##*/}" in
    device_matrix_test.dart|location_device_test.dart|network_device_test.dart) continue ;;
  esac
  ran=$((ran + 1))
  echo "::group::$f on $device"
  start=$SECONDS
  if python3 "$script_dir/run_with_deadline.py" "$attempt_timeout" \
      "$flutter_shell" -c 'exec "$@"' flutter-test flutter test "$f" -d "$device" \
      --dart-define=DITMESH_FAKE_BACKEND=true "$@"; then
    echo "$f: passed in $((SECONDS - start)) s"
  else
    status=$?
    if (( status == 130 || status == 143 )); then
      echo "::endgroup::"
      exit "$status"
    fi
    echo "::error::$f failed on $device (exit $status)"
    failed+=("$f")
  fi
  echo "::endgroup::"
done
if (( ran == 0 )); then
  echo "no automated integration tests found in integration_test/" >&2
  exit 1
fi
if [[ ${#failed[@]} -gt 0 ]]; then
  echo "failed on $device: ${failed[*]}" >&2
  exit 1
fi
echo "all $ran automated integration test files passed on $device"
