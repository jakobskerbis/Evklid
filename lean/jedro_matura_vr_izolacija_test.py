"""Development-only actual per-request Linux process benchmark and hard-limit tests."""
import json
import math
from pathlib import Path
import resource
import sys
import time
from jedro_matura_vr_izolacija import (preveri_izolirano, _run_process,
    AS_BYTES, WALL_SECONDS, CPU_SECONDS, HEAP_MIB, MAX_INPUT, _valid_output)

root = Path(sys.argv[1])
fixtures = root / "scripts" / "fixtures"
rows = []
for name in ("lean-shadow-development.json", "lean-shadow-development-extra.json",
             "lean-shadow-advanced.json"):
    rows += json.loads((fixtures / name).read_text())
assert len(rows) == 384
times = []
counts = {"dev_correct":0,"dev_safe":0,"dev_abstain":0,"advanced_correct":0,"advanced_abstain":0}
by_topic = {}
def check(claim, mode):
    start = time.monotonic()
    raw = json.dumps(claim, ensure_ascii=False, separators=(",",":")).encode()
    got = preveri_izolirano(raw, mode)
    elapsed = (time.monotonic()-start)*1000
    times.append(elapsed)
    assert got["dokazi"] == [], got
    return got, elapsed
for row in rows:
    claim = row["claim"]
    got, elapsed = check(claim, "pv")
    actual = got["diagnostika"]
    group = by_topic.setdefault(row.get("topic","advanced"),[])
    group.append(elapsed)
    advanced = claim["id"].startswith("advanced-")
    if row.get("expected") == "brez_sodbe":
        assert actual == "brez_sodbe", (claim["id"],got)
        counts["dev_safe"] += 1
    elif actual == row["truth"]:
        counts["advanced_correct" if advanced else "dev_correct"] += 1
    elif actual == "brez_sodbe":
        # Pin the exact expected abstentions, not merely aggregate counts.
        assert (advanced and claim["id"] == "advanced-78") or (not advanced and 251 <= int(claim["id"].split("-")[1]) <= 270), (claim["id"],got)
        counts["advanced_abstain" if advanced else "dev_abstain"] += 1
    else:
        raise AssertionError((claim["id"],got,row["truth"]))
assert counts == {"dev_correct":250,"dev_safe":30,"dev_abstain":20,"advanced_correct":83,"advanced_abstain":1}, counts

# Stress every new mathematical route, with independent elementary oracles.
N=lambda v: {"op":"rat","vrednost":str(v)}
X={"op":"var","ime":"x"}
O=lambda op,*args: {"op":op,"args":list(args)}
K=lambda p: {"p":str(p),"q":"0","d":"0"}
I=lambda l,h,cl=False,ch=False: {"levo":l,"desno":h,"zaprtoLevo":cl,"zaprtoDesno":ch}
point=lambda v:I(K(v),K(v),True,True)
def req(route,v,truth,topic):
    got,elapsed=check({"verzija":1,"vrsta":route,"vhod":v},"jedro")
    by_topic.setdefault(topic,[]).append(elapsed)
    assert got["diagnostika"]==truth,(topic,v,got,truth)
def rel(t,intervals,truth,topic):
    req("intervali",{"trditev":t,"neznanka":"x","obmocje":"R","intervali":intervals},truth,topic)
def ana(f,g,truth,topic,domain="R"):
    req("analiza",{"vrsta":"odvod","izraz":f,"odgovor":g,"neznanka":"x","obmocje":domain},truth,topic)
for n in (3,5,7,9,11,13,15):
    rel(O("eq",O("pow",O("sub",X,N(2)),N(n)),N(0)),[point(2)],"drzi","stress_sturm")
    rel(O("eq",O("pow",O("sub",X,N(2)),N(n)),N(0)),[point(1)],"ne_drzi","stress_sturm")
    rel(O("lt",O("pow",X,N(n)),N(1)),[I(None,K(1))],"drzi","stress_odd")
    rel(O("lt",O("pow",X,{"op":"rat","vrednost":[n]}),N(1)),[I(None,K(1))],"brez_sodbe","stress_odd")
for n in (2,3,5,7,11,13,17,19):
    req("trig_periodicno",{"funkcija":"sin","a":str(n),"b":"0","vrednost":"0","enota":"pi","obmocje":"R","veje":[{"zacetek":"0","perioda":f"1/{n}"}]},"drzi","stress_periodic")
    req("trig_periodicno",{"funkcija":"sin","a":str(n),"b":"0","vrednost":"0","enota":"pi","obmocje":"R","veje":[{"zacetek":"0","perioda":f"2/{n}"}]},"ne_drzi","stress_periodic")
for a in (1,2,3,4):
    rel(O("lt",O("abs",X),N(a)),[I(K(-a),K(a))],"drzi","stress_abs")
    rel(O("eq",O("exp",O("ln",X)),X),[I(K(0),None)],"drzi","stress_inverse")
    rel(O("eq",O("ln",O("exp",X)),X),[I(None,None)],"drzi","stress_inverse")
    rel(O("eq",O("div",O("mul",X,N(a)),X),N(a)),[I(None,K(0)),I(K(0),None)],"drzi","stress_holes")
    u=O("mul",N(a),O("pow",X,N(2)))
    f=O("sin",u); d=O("mul",O("mul",N(2*a),X),O("cos",u))
    ana(f,d,"drzi","stress_chain")
    ana(f,O("add",d,N(1)),"ne_drzi","stress_chain")
    ana(O("ln",O("add",O("pow",X,N(2)),N(a))),O("div",O("mul",N(2),X),O("add",O("pow",X,N(2)),N(a))),"drzi","stress_rational_log")
    ana(O("sin",O("mul",N(a),X)),O("mul",N(a),O("cos",O("mul",N(a),X))),"drzi","stress_exp_trig")
    ana(O("pow",X,N(a)),O("mul",N(a),O("pow",X,N(a-1))) if a>1 else N(1),"drzi","stress_poly")
    req("identiteta",{"izraz":O("add",X,N(a)),"odgovor":O("add",N(a),X),"neznanka":"x","obmocje":"R"},"drzi","stress_identity")
# Budget exhaustion: large coprime period grid, wide finite interval and huge powers.
req("trig_periodicno",{"funkcija":"sin","a":"1","b":"0","vrednost":"0","enota":"pi","obmocje":"R","veje":[{"zacetek":"0","perioda":"1/999999999989"},{"zacetek":"0","perioda":"1/999999999937"}]},"brez_sodbe","stress_budget")
req("trig_interval",{"funkcija":"sin","a":"1","b":"0","vrednost":"0","enota":"pi","obmocje":{"levo":"0","desno":"1000000","zaprtoLevo":True,"zaprtoDesno":True},"resitve":[]},"brez_sodbe","stress_budget")
huge=N("999999999999999999")
for _ in range(8): huge=O("pow",huge,N(16))
ana(huge,N(0),"brez_sodbe","stress_bigint")
# Parent fail-closed tests use synthetic trusted children, never a public test opcode.
def guard(command, reason=None, **kw):
    got=_run_process(command,b"{}",**kw)
    assert got["diagnostika"]=="brez_sodbe" and got["dokazi"]==[],got
    if reason: assert got["razlog"]==reason,got
    return got["razlog"]
node=["node","--max-old-space-size=96","-e"]
guards={}
guards["wall"]=guard(node+["for(;;){}"],"casovna_omejitev",wall=0.15)
guards["address_space"]=guard(node+["Buffer.alloc(1536*1024*1024); console.log(JSON.stringify({diagnostika:'drzi',dokazi:[]}))"],"omejitev_ali_napaka_procesa")
guards["output"]=guard(node+["process.stdout.write('x'.repeat(1000000))"])
assert guards["output"] in ("omejitev_ali_napaka_procesa","prevelik_izid"),guards
guards["forged_proof"]=guard(node+["console.log(JSON.stringify({diagnostika:'drzi',dokazi:[{}]}))"],"neveljaven_izid")
# Real child processes: malformed final envelope and overflowed JSON number.
guards["bare_success"]=guard(node+["console.log('{\"diagnostika\":\"drzi\",\"dokazi\":[]}')"],"neveljaven_izid")
guards["overflow_float"]=guard(node+["console.log('{\"diagnostika\":\"drzi\",\"dokazi\":[],\"value\":1e999}')"],"neveljaven_izid")
assert preveri_izolirano(b'{"verzija":1,"vrsta":"racun","vhod":{"value":1e999}}')["diagnostika"]=="brez_sodbe"
assert preveri_izolirano(b"x"*(MAX_INPUT+1))["diagnostika"]=="brez_sodbe"
assert preveri_izolirano(b'{"vrsta":"enacba","vrsta":"racun"}', "pv")["diagnostika"]=="brez_sodbe"
def stats(a):
    s=sorted(a)
    q=lambda p:round(s[max(0,math.ceil(p*len(s))-1)],3)
    return {"n":len(s),"p50_ms":q(.50),"p95_ms":q(.95),"p99_ms":q(.99),"max_ms":round(s[-1],3)}
print(json.dumps({"kind":"offline-isolation-development-not-holdout","limits":{"address_space_bytes":AS_BYTES,"heap_mib":HEAP_MIB,"wall_s":WALL_SECONDS,"cpu_s":CPU_SECONDS},"counts":counts,"all":stats(times),"by_topic":{k:stats(v) for k,v in by_topic.items()},"max_child_rss_kib":resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss,"forced_guards":guards},sort_keys=True))

# Direct schema mutation coverage (not additional mathematical benchmark calls).
mutations=0
pv_req={"id":"pv-control","besedilo":"2+2=4","zapis":"2+2=4","vrsta":"racun","predpostavke":[],"obmocje":"","enote":"","prejsnji":None,"pravilo":"","dokazi":[{"motor":"aritmetika","holds":True,"how":"exact","complete":"na"}],"dokaz":None}
pv_core={"verzija":1,"vrsta":"racun","vhod":O("eq",O("add",N(2),N(2)),N(4))}
pv_context={"obstojeciStatus":"izracunano","zahteva":pv_core,"pv_vhod":pv_req}
pv={"diagnostika":"drzi","obstojeciStatus":"izracunano","primerjava":"ujemanje","dokazi":[],"zahteva":pv_core,"jedro":{"diagnostika":"drzi","vrsta":"racun","verzija":1,"podrobnosti":{"pravilo":"test","veja":"glavna"},"dokazi":[]}}
assert _valid_output(pv,"pv",pv_req,pv_context)
for key in pv:
    assert not _valid_output({k:v for k,v in pv.items() if k!=key},"pv",pv_req,pv_context); mutations+=1
for value in (float("inf"),float("-inf"),float("nan"),None,False,1,{},[],"invalid"):
    for key in ("diagnostika","primerjava"):
        assert not _valid_output({**pv,key:value},"pv",pv_req,pv_context); mutations+=1
    assert not _valid_output({**pv,"extra":value},"pv",pv_req,pv_context); mutations+=1
request={"verzija":1,"vrsta":"analiza","vhod":{"vrsta":"odvod","izraz":X,"odgovor":N(1),"neznanka":"x","obmocje":"R"}}
valid={"diagnostika":"drzi","vrsta":"analiza","verzija":1,"podrobnosti":{"motorji":["polinomski"],"obseg":"enakost_odvoda_na_obmocju","obmocje":"R"},"dokazi":[]}
assert _valid_output(valid,"jedro",request)
for key in valid:
    assert not _valid_output({k:v for k,v in valid.items() if k!=key},"jedro",request); mutations+=1
for key in valid["podrobnosti"]:
    assert not _valid_output({**valid,"podrobnosti":{k:v for k,v in valid["podrobnosti"].items() if k!=key}},"jedro",request); mutations+=1
for value in ([],["unknown"],["polinomski","polinomski"],["verizni","polinomski"]):
    assert not _valid_output({**valid,"podrobnosti":{**valid["podrobnosti"],"motorji":value}},"jedro",request); mutations+=1
print(json.dumps({"kind":"COV-REV-003-wire-schema-mutations","mutations":mutations}))
