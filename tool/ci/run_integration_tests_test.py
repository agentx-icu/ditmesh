#!/usr/bin/env python3
"""Check the fake-backend E2E and test pyramid entry points without a device."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time
import unittest


REPO_ROOT = Path(__file__).resolve().parents[2]
RUNNER = "tool/ci/run_integration_tests.sh"
DEADLINE = "tool/ci/run_with_deadline.py"
PYRAMID = "tool/test_pyramid.sh"


class IntegrationRunnerTests(unittest.TestCase):
    def setUp(self):
        scratch = tempfile.TemporaryDirectory()
        self.addCleanup(scratch.cleanup)
        self.root = Path(scratch.name)
        self.integration = self.root / "apps/ditmesh/integration_test"
        self.integration.mkdir(parents=True)
        for relative in (RUNNER, DEADLINE, PYRAMID):
            destination = self.root / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(REPO_ROOT / relative, destination)

        mock_bin = self.root / "bin"
        mock_bin.mkdir()
        flutter = mock_bin / "flutter"
        flutter.write_text(
            "#!/usr/bin/env python3\n"
            "import json, os, sys, time\n"
            "with open(os.environ['RUNNER_LOG'], 'a') as log:\n"
            "    print(json.dumps([os.getcwd(), sys.argv[1:], "
            "os.environ.get('DITMESH_ALLOW_MISSING_FFI')]), file=log)\n"
            "if sys.argv[2] == os.environ.get('RUNNER_HANG_FILE'):\n"
            "    time.sleep(3)\n"
            "if not os.path.isfile(sys.argv[2]) or sys.argv[2] == "
            "os.environ.get('RUNNER_FAIL_FILE'):\n"
            "    sys.exit(1)\n"
        )
        flutter.chmod(0o755)
        self.log = self.root / "invocations.jsonl"
        self.env = {
            **os.environ,
            "PATH": os.pathsep.join((str(mock_bin), os.environ["PATH"])),
            "RUNNER_LOG": str(self.log),
            "DITMESH_E2E_TIMEOUT_SECONDS": "900",
        }

    def fixtures(self, *files):
        for name in files:
            (self.integration / name).touch()

    def run_script(self, path, *args):
        return subprocess.run(
            ["bash", str(self.root / path), *args],
            cwd=self.root.parent,
            env=self.env,
            capture_output=True,
            text=True,
            check=False,
            timeout=15,
        )

    def invocations(self):
        if not self.log.exists():
            return []
        return [json.loads(line) for line in self.log.read_text().splitlines()]

    def test_failed_attempt_stops_a_child_that_outlives_the_command(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            ready, release, marker = (root / name for name in ("ready", "release", "marker"))
            child = (
                "import sys,time,pathlib\n"
                "ready, release, marker = map(pathlib.Path, sys.argv[1:])\n"
                "ready.touch()\n"
                "deadline = time.monotonic() + 3\n"
                "while not release.exists() and time.monotonic() < deadline: time.sleep(0.01)\n"
                "if release.exists(): marker.touch()\n"
            )
            parent = (
                "import subprocess,sys,time,pathlib\n"
                "subprocess.Popen([sys.executable, '-c', *sys.argv[1:]], "
                "stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)\n"
                "ready = pathlib.Path(sys.argv[2])\n"
                "deadline = time.monotonic() + 2\n"
                "while not ready.exists() and time.monotonic() < deadline: time.sleep(0.01)\n"
                "sys.exit(7 if ready.exists() else 6)\n"
            )
            result = subprocess.run(
                [sys.executable, str(REPO_ROOT / DEADLINE), "5",
                 sys.executable, "-c", parent, child, str(ready), str(release), str(marker)],
                capture_output=True, text=True, timeout=15,
            )
            self.assertEqual(result.returncode, 7, result.stderr)
            release.touch()
            time.sleep(0.25)
            self.assertFalse(marker.exists(), "child continued after a failed attempt")

    def test_automated_files_only_and_argument_boundaries(self):
        self.fixtures(
            "interaction_test.dart",
            "location_device_test.dart",
            "device_matrix_test.dart",
            "network_device_test.dart",
            "app_launch_test.dart",
            "location_probe_app.dart",
        )
        device = "Taylor's phone"
        result = self.run_script(RUNNER, device, "--plain-name", "cold start")
        self.assertEqual(result.returncode, 0, result.stderr)
        expected = [
            [
                str(self.integration.parent.resolve()),
                [
                    "test", f"integration_test/{name}", "-d", device,
                    "--dart-define=DITMESH_FAKE_BACKEND=true",
                    "--plain-name", "cold start",
                ],
                "1",
            ]
            for name in ("app_launch_test.dart", "interaction_test.dart")
        ]
        self.assertEqual(self.invocations(), expected)

    def test_empty_and_manual_only_suites_fail_before_launch(self):
        for manual_fixture in (None, "device_matrix_test.dart"):
            with self.subTest(manual_fixture=manual_fixture):
                if manual_fixture:
                    self.fixtures(manual_fixture)
                result = self.run_script(RUNNER, "macos")
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertIn("no automated integration tests found", result.stderr)
                self.assertEqual(self.invocations(), [])

    def test_failure_does_not_skip_later_files(self):
        self.fixtures("broken_test.dart", "working_test.dart")
        self.env["RUNNER_FAIL_FILE"] = "integration_test/broken_test.dart"
        result = self.run_script(RUNNER, "linux")
        self.assertEqual(result.returncode, 1, result.stdout)
        self.assertIn("failed on linux: integration_test/broken_test.dart", result.stderr)
        self.assertEqual(
            [call[1][1] for call in self.invocations()],
            ["integration_test/broken_test.dart", "integration_test/working_test.dart"],
        )

    def test_timeout_fails_but_does_not_skip_later_files(self):
        self.fixtures("hung_test.dart", "working_test.dart")
        self.env["RUNNER_HANG_FILE"] = "integration_test/hung_test.dart"
        self.env["DITMESH_E2E_TIMEOUT_SECONDS"] = "1"
        result = self.run_script(RUNNER, "linux")
        self.assertEqual(result.returncode, 1, result.stdout)
        self.assertIn("integration test attempt timed out after 1s", result.stderr)
        self.assertIn("failed on linux: integration_test/hung_test.dart", result.stderr)
        self.assertEqual(
            [call[1][1] for call in self.invocations()],
            ["integration_test/hung_test.dart", "integration_test/working_test.dart"],
        )

    def test_pyramid_uses_same_runner_and_preserves_device_id(self):
        self.fixtures("app_launch_test.dart", "network_device_test.dart")
        device = "Taylor's phone"
        result = self.run_script(PYRAMID, "--level=e2e", "--device", device)
        self.assertEqual(result.returncode, 0, result.stderr + result.stdout)
        self.assertEqual(len(self.invocations()), 1)
        self.assertEqual(self.invocations()[0][1][1:4], ["integration_test/app_launch_test.dart", "-d", device])

    def test_device_and_level_need_a_value(self):
        for options in (("--device",), ("--device=",), ("--device", "--level=e2e"), ("--level",)):
            with self.subTest(options=options):
                result = self.run_script(PYRAMID, *options)
                self.assertEqual(result.returncode, 64, result.stderr)
                self.assertIn("requires a value", result.stderr)
        result = self.run_script(RUNNER, "")
        self.assertEqual(result.returncode, 64, result.stderr)
        self.assertEqual(self.invocations(), [])


if __name__ == "__main__":
    unittest.main()
