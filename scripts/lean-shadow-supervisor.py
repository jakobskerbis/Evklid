"""Offline Linux process supervisor; no runtime imports or user traffic."""
import asyncio
import json
import os
import resource
import signal
import time

MAX_INPUT = 16384
MAX_OUTPUT = 65536
MAX_ADDRESS_SPACE = 192 * 1024 * 1024
MAX_WALL = 2.0

def _limits():
    resource.setrlimit(resource.RLIMIT_AS, (MAX_ADDRESS_SPACE, MAX_ADDRESS_SPACE))
    resource.setrlimit(resource.RLIMIT_CPU, (1, 2))
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))

class Supervisor:
    def __init__(self):
        self.busy = False

    async def evaluate(self, argv, payload):
        if self.busy:
            return {"status": "abstain", "reason": "busy"}
        if not isinstance(payload, bytes) or len(payload) > MAX_INPUT:
            return {"status": "abstain", "reason": "input_limit"}
        self.busy = True
        start = time.monotonic()
        proc = None
        try:
            proc = await asyncio.create_subprocess_exec(
                *argv, stdin=asyncio.subprocess.PIPE,
                stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.DEVNULL,
                start_new_session=True, preexec_fn=_limits, limit=MAX_OUTPUT)
            async def exchange():
                proc.stdin.write(payload)
                await proc.stdin.drain()
                proc.stdin.close()
                data = bytearray()
                while True:
                    chunk = await proc.stdout.read(4096)
                    if not chunk:
                        break
                    data.extend(chunk)
                    if len(data) > MAX_OUTPUT:
                        raise ValueError("output_limit")
                await proc.wait()
                return data
            data = await asyncio.wait_for(exchange(), MAX_WALL)
            if proc.returncode != 0:
                return {"status": "abstain", "reason": "worker_failure"}
            return {"status": "ok", "output": data.decode("utf8"), "latency_ms": (time.monotonic()-start)*1000}
        except asyncio.TimeoutError:
            return {"status": "abstain", "reason": "timeout"}
        except (OSError, ValueError, UnicodeError):
            return {"status": "abstain", "reason": "worker_failure"}
        finally:
            if proc is not None and proc.returncode is None:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                await proc.wait()
            self.busy = False
