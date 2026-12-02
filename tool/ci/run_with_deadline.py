"""Bound a Flutter test attempt and stop its process tree after a timeout."""

import argparse
import os
import signal
import subprocess
import sys


def signal_group(process, sig):
    try:
        os.killpg(process.pid, sig)
    except ProcessLookupError:
        pass


def stop_attempt(process):
    if os.name == "nt":
        # Flutter starts Dart and native build processes under the command shell.
        try:
            subprocess.run(
                ["taskkill.exe", "/PID", str(process.pid), "/T", "/F"],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=10,
                check=False,
            )
        except (OSError, subprocess.TimeoutExpired):
            pass
        if process.poll() is None:
            process.kill()
    else:
        signal_group(process, signal.SIGTERM)
        try:
            process.wait(timeout=5)
        except subprocess.TimeoutExpired:
            pass
        # Descendants can outlive the command that started them.
        signal_group(process, signal.SIGKILL)
    process.wait()


def terminate(signum, _frame):
    raise SystemExit(128 + signum)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("seconds", type=int)
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    if args.seconds <= 0 or not args.command:
        parser.error("provide a positive duration and a command")

    try:
        process = subprocess.Popen(args.command, start_new_session=os.name != "nt")
    except OSError as error:
        print(f"could not start {args.command[0]}: {error}", file=sys.stderr)
        return 127
    signal.signal(signal.SIGTERM, terminate)
    try:
        status = process.wait(timeout=args.seconds)
    except subprocess.TimeoutExpired:
        print(f"integration test attempt timed out after {args.seconds}s", file=sys.stderr)
        stop_attempt(process)
        return 124
    except KeyboardInterrupt:
        stop_attempt(process)
        return 130
    except SystemExit:
        stop_attempt(process)
        raise
    return status if status >= 0 else 128 - status


if __name__ == "__main__":
    sys.exit(main())
