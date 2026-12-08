"""Linux-only offline single-request supervisor; never imported by the app.

RLIMIT_AS bounds total virtual address space (and thus private process resident
memory), NOT a cgroup aggregate RSS limit. The child is trusted code, spawns
no descendants, and receives only bounded JSON. No shell is used.
"""
import json
import os
from pathlib import Path
import resource
import signal
import subprocess
import sys
import tempfile
import time

MAX_INPUT = 32768
MAX_OUTPUT = 32768
AS_BYTES = 1024 * 1024 * 1024
WALL_SECONDS = 2.0
CPU_SECONDS = 2
HEAP_MIB = 96
WORKER = Path(__file__).with_name("jedro-matura-vr-izoliran-worker.mjs")
FORBIDDEN = {"holds", "how", "complete", "izid", "dokaz", "lean_izrek",
             "statusTrditve", "odobreno_za_runtime"}

def unknown(reason):
    return {"diagnostika": "brez_sodbe", "razlog": reason, "dokazi": []}

def _limits(as_bytes):
    resource.setrlimit(resource.RLIMIT_AS, (as_bytes, as_bytes))
    resource.setrlimit(resource.RLIMIT_CPU, (CPU_SECONDS, CPU_SECONDS))
    resource.setrlimit(resource.RLIMIT_FSIZE, (65536, 65536))
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))

def _safe(v, depth=0):
    if depth > 24:
        return False
    if isinstance(v, dict):
        return all(k not in FORBIDDEN and (k != "dokazi" or x == [])
                   and _safe(x, depth + 1) for k, x in v.items())
    if isinstance(v, list):
        return all(_safe(x, depth + 1) for x in v)
    return True

def _unique(pairs):
    d = {}
    for key, value in pairs:
        if key in d:
            raise ValueError("duplicate key")
        d[key] = value
    return d

def _bad_constant(value):
    raise ValueError("nonfinite JSON constant")

def _run_process(command, raw, *, wall=WALL_SECONDS, as_bytes=AS_BYTES):
    """Private test seam: the public entry point fixes the command and limits."""
    if sys.platform != "linux" or not isinstance(raw, bytes) or len(raw) > MAX_INPUT:
        return unknown("neveljaven_izoliran_vhod")
    started = time.monotonic()
    env = {k: v for k, v in os.environ.items() if k not in ("NODE_OPTIONS", "NODE_PATH")}
    try:
        # Files, not PIPEs: RLIMIT_FSIZE enforces a physical output bound.
        # Popen is used from this single-threaded supervisor only.
        with tempfile.TemporaryFile() as stdout, tempfile.TemporaryFile() as stderr:
            with subprocess.Popen(command, stdin=subprocess.PIPE, stdout=stdout, stderr=stderr,
                                  env=env, start_new_session=True,
                                  preexec_fn=lambda: _limits(as_bytes)) as child:
                try:
                    child.communicate(raw, timeout=max(0.001, wall-(time.monotonic()-started)))
                except subprocess.TimeoutExpired:
                    try:
                        os.killpg(child.pid, signal.SIGKILL)
                    except ProcessLookupError:
                        pass
                    child.wait()
                    return unknown("casovna_omejitev")
                if child.returncode != 0:
                    return unknown("omejitev_ali_napaka_procesa")
                if time.monotonic()-started > wall:
                    return unknown("casovna_omejitev")
            stdout.seek(0)
            output = stdout.read(MAX_OUTPUT + 1)
            if len(output) > MAX_OUTPUT:
                return unknown("prevelik_izid")
            result = json.loads(output, object_pairs_hook=_unique, parse_constant=_bad_constant)
            if not isinstance(result, dict) or result.get("diagnostika") not in ("drzi","ne_drzi","brez_sodbe") or result.get("dokazi") != [] or not _safe(result):
                return unknown("neveljaven_izid")
            return result
    except (OSError, ValueError, RecursionError, subprocess.SubprocessError):
        return unknown("izoliran_izvajalec_napaka")

def preveri_izolirano(raw, mode="jedro"):
    if mode not in ("jedro", "pv"):
        return unknown("nepodprt_nacin")
    if not isinstance(raw, bytes) or len(raw)>MAX_INPUT:
        return unknown("neveljaven_izoliran_vhod")
    try:
        # PV accepts a structured object, so duplicate raw JSON keys must be
        # rejected here too, before Node JSON.parse can overwrite them.
        parsed=json.loads(raw.decode("utf-8"), object_pairs_hook=_unique, parse_constant=_bad_constant)
        if not isinstance(parsed, dict):
            return unknown("neveljaven_izoliran_vhod")
    except (ValueError, RecursionError):
        return unknown("neveljaven_izoliran_vhod")
    return _run_process(["node", "--max-old-space-size="+str(HEAP_MIB), str(WORKER), mode], raw)

if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) == 2 else "jedro"
    print(json.dumps(preveri_izolirano(sys.stdin.buffer.read(MAX_INPUT+1), mode)))
