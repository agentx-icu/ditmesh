"""Bound a Flutter test attempt and clean up its process tree on failure."""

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
    except PermissionError:
        # macOS can reject a signal while the group's remaining members are
        # already zombies. Treat the group as gone only if no live member remains.
        listing = subprocess.check_output(
            ["ps", "-A", "-o", "pgid=", "-o", "stat="], text=True, timeout=2,
        )
        if any(group == str(process.pid) and not status.startswith("Z")
               for group, status in (line.split() for line in listing.splitlines())):
            raise


def stop_attempt(process):
    signal_group(process, signal.SIGTERM)
    try:
        process.wait(timeout=5)
    except subprocess.TimeoutExpired:
        pass
    # Descendants can outlive the command that started them.
    signal_group(process, signal.SIGKILL)
    process.wait()


_WINDOWS_CHILD = "--windows-job-child"


def start_windows_attempt(command):
    import ctypes
    from ctypes import wintypes

    kernel = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel.CreateJobObjectW.argtypes = (ctypes.c_void_p, wintypes.LPCWSTR)
    kernel.CreateJobObjectW.restype = wintypes.HANDLE
    kernel.OpenProcess.argtypes = (wintypes.DWORD, wintypes.BOOL, wintypes.DWORD)
    kernel.OpenProcess.restype = wintypes.HANDLE
    kernel.AssignProcessToJobObject.argtypes = (wintypes.HANDLE, wintypes.HANDLE)
    kernel.AssignProcessToJobObject.restype = wintypes.BOOL
    kernel.TerminateJobObject.argtypes = (wintypes.HANDLE, wintypes.UINT)
    kernel.TerminateJobObject.restype = wintypes.BOOL
    kernel.CloseHandle.argtypes = (wintypes.HANDLE,)
    kernel.CloseHandle.restype = wintypes.BOOL

    job = kernel.CreateJobObjectW(None, None)
    if not job:
        raise ctypes.WinError(ctypes.get_last_error())
    process = None
    assigned = False
    try:
        # Wait to start Flutter until the helper belongs to the job. The job
        # continues to own descendants even after the command has exited.
        process = subprocess.Popen(
            [sys.executable, os.path.abspath(__file__), _WINDOWS_CHILD, *command],
            stdin=subprocess.PIPE,
        )
        with process.stdin:
            access = 0x0100 | 0x0001  # PROCESS_SET_QUOTA | PROCESS_TERMINATE
            child = kernel.OpenProcess(access, False, process.pid)
            if not child:
                raise ctypes.WinError(ctypes.get_last_error())
            try:
                assigned = bool(kernel.AssignProcessToJobObject(job, child))
                if not assigned:
                    raise ctypes.WinError(ctypes.get_last_error())
            finally:
                kernel.CloseHandle(child)
            process.stdin.write(b"\n")
    except BaseException:
        try:
            if assigned:
                kernel.TerminateJobObject(job, 1)
            elif process is not None and process.poll() is None:
                process.kill()
            if process is not None:
                process.wait()
        finally:
            kernel.CloseHandle(job)
        raise

    def stop():
        if not kernel.TerminateJobObject(job, 1):
            raise ctypes.WinError(ctypes.get_last_error())
        process.wait()

    return process, stop, lambda: kernel.CloseHandle(job)


def terminate(signum, _frame):
    raise SystemExit(128 + signum)


def main():
    if os.name == "nt" and sys.argv[1:2] == [_WINDOWS_CHILD]:
        if sys.stdin.buffer.read(1) != b"\n":
            return 125
        try:
            return subprocess.call(sys.argv[2:])
        except OSError as error:
            print(f"could not start {sys.argv[2]}: {error}", file=sys.stderr)
            return 127

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("seconds", type=int)
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    if args.seconds <= 0 or not args.command:
        parser.error("provide a positive duration and a command")

    close = None
    try:
        if os.name == "nt":
            process, stop, close = start_windows_attempt(args.command)
        else:
            process = subprocess.Popen(args.command, start_new_session=True)

            def stop():
                stop_attempt(process)
    except OSError as error:
        print(f"could not start {args.command[0]}: {error}", file=sys.stderr)
        return 127
    try:
        signal.signal(signal.SIGTERM, terminate)
        try:
            status = process.wait(timeout=args.seconds)
        except subprocess.TimeoutExpired:
            print(f"integration test attempt timed out after {args.seconds}s", file=sys.stderr)
            stop()
            return 124
        except KeyboardInterrupt:
            stop()
            return 130
        except SystemExit:
            stop()
            raise
        if status:
            stop()
        return status if status >= 0 else 128 - status
    finally:
        if close is not None:
            close()


if __name__ == "__main__":
    sys.exit(main())
