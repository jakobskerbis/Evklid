"""Offline single-claim measurements under a real cgroup-v2 memory limit.
Runs in a disposable Docker container; never used by the instructor.
The container is the aggregate memory boundary, not the Node V8 heap.
"""
import json
import math
import os
import pathlib
import resource
import subprocess
import sys
import time

ROOT=pathlib.Path(sys.argv[1]).resolve()
BASE=pathlib.Path(__file__).resolve().parent
LIMIT=256*1024*1024
CG=pathlib.Path("/sys/fs/cgroup")
def readint(name):
    return int((CG/name).read_text().strip())
assert readint("memory.max") <= LIMIT, "missing aggregate memory limit"
assert readint("memory.swap.max") == 0, "swap must be disabled"
rows=json.loads((BASE/"fixtures/lean-shadow-advanced.json").read_text())
assert len(rows)==84
mode = sys.argv[2] if len(sys.argv)==3 else 'baseline'
assert mode in ('baseline','development')
if mode=='development':
    rows=[]
    for name in ('development','development-extra'):
        rows.extend(json.loads((BASE/'fixtures'/('lean-shadow-'+name+'.json')).read_text()))
    assert len(rows)==300
    assert sum(r.get('expected')=='brez_sodbe' for r in rows)==30
assert len({r['claim']['id'] for r in rows})==len(rows)
def events():
    return {k:int(v) for k,v in (line.split() for line in (CG/'memory.events').read_text().splitlines())}
before_events=events()
latencies=[]
counts={"correct":0,"incorrect":0,"abstained":0,"processFailure":0,"safeAbstention":0,"unsafeDecision":0}
peak_workers=[]
cases=[]
for row in rows:
    payload=json.dumps(row["claim"],ensure_ascii=False).encode()
    assert len(payload)<=16384
    start=time.monotonic()
    try:
        # Worker output is a bounded diagnostic object from reviewed code,
        # not arbitrary subprocess output; no other executable is accepted.
        run=subprocess.run(["node","--max-old-space-size=96",str(BASE/"lean-shadow-single.mjs"),str(ROOT)],input=payload,capture_output=True,timeout=2,check=True)
        assert len(run.stdout)<=1024
        r=json.loads(run.stdout)
        verdict=r["verdict"]
        assert verdict in ("drzi","ne_drzi","brez_sodbe")
        rss=r["peakRssKiB"]
        assert type(rss) is int and rss>0
        peak_workers.append(rss)
        if row.get("expected")=="brez_sodbe":
            outcome="safeAbstention" if verdict=="brez_sodbe" else "unsafeDecision"
        else:
            outcome="abstained" if verdict=="brez_sodbe" else "correct" if verdict==row["truth"] else "incorrect"
        counts[outcome]+=1
    except (subprocess.SubprocessError,ValueError,KeyError,AssertionError):
        verdict="brez_sodbe"
        outcome="processFailure"
        counts[outcome]+=1
    elapsed=(time.monotonic()-start)*1000
    latencies.append(elapsed)
    cases.append({"id":row["claim"]["id"],"outcome":outcome,"verdict":verdict,"ms":round(elapsed,3)})
ordered=sorted(latencies)
def pct(p):
    return round(ordered[math.ceil(p*len(ordered))-1],3)
after_events=events()
delta={k:after_events[k]-before_events.get(k,0) for k in after_events}
assert sum(counts.values())==len(rows)
print(json.dumps({"kind":"offline-cold-process","mode":mode,"counts":counts,"workerReportedMaxRssKiB":max(peak_workers,default=0),"memoryEventDelta":delta,"p50Ms":pct(.50),"p95Ms":pct(.95),"p99Ms":pct(.99),"maxMs":round(max(latencies),3),"maxChildRssKiB":resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,"cgroupPeakBytes":readint("memory.peak"),"cgroupLimitBytes":readint("memory.max"),"cases":cases}))
assert counts["incorrect"]==counts["processFailure"]==counts["unsafeDecision"]==0
assert delta.get("oom",0)==delta.get("oom_kill",0)==0
if mode=="baseline":
    assert counts["correct"]>=83
else:
    assert counts["correct"]>=162 and counts["safeAbstention"]==30

