import asyncio
import importlib.util
import pathlib
import sys
import unittest

spec=importlib.util.spec_from_file_location("supervisor",pathlib.Path(__file__).with_name("lean-shadow-supervisor.py"))
m=importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

class Tests(unittest.IsolatedAsyncioTestCase):
    async def run_code(self, code, payload=b""):
        return await asyncio.wait_for(self.s.evaluate([sys.executable,"-c",code],payload),5)

    async def asyncSetUp(self):
        self.s=m.Supervisor()

    async def test_echo(self):
        result=await self.run_code("import sys; print(sys.stdin.read())",b"hello")
        self.assertEqual(result["status"],"ok")
        self.assertEqual(result["output"],"hello\n")

    async def test_input_limit(self):
        self.assertEqual((await self.run_code("pass",b"x"*(m.MAX_INPUT+1)))["reason"],"input_limit")

    async def test_output_limit_and_recovery(self):
        self.assertEqual((await self.run_code("print('x'*2000000)"))["reason"],"output_limit")
        self.assertEqual((await self.run_code("print('ok')"))["status"],"ok")

    async def test_wall_timeout(self):
        self.assertEqual((await self.run_code("import time; time.sleep(10)"))["reason"],"timeout")

    async def test_memory_limit(self):
        self.assertEqual((await self.run_code("x=bytearray(300*1024*1024)"))["reason"],"worker_failure")

    async def test_busy(self):
        task=asyncio.create_task(self.run_code("import time; time.sleep(.2)"))
        await asyncio.sleep(.05)
        self.assertEqual((await self.run_code("pass"))["reason"],"busy")
        self.assertEqual((await task)["status"],"ok")

    async def test_exit_error(self):
        self.assertEqual((await self.run_code("raise RuntimeError()"))["reason"],"worker_failure")

if __name__=="__main__":
    unittest.main()
