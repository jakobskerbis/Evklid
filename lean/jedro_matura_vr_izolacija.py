"""Linux-only offline single-request supervisor; never imported by the app.

RLIMIT_AS bounds total virtual address space (and thus private process resident
memory), NOT a cgroup aggregate RSS limit. The child is trusted code, spawns
no descendants, and receives only bounded JSON. No shell is used.
"""
import json
import hashlib
import math
import re
from fractions import Fraction
import os
from pathlib import Path
import resource
import signal
import subprocess
import sys
import tempfile
import time
from jedro_matura_vr_pogodba import (valid_core, valid_pv, cell, trig_evidence, interval_evidence, integral_evidence, affine_evidence, radical, compare, polynomial, holds, arithmetic_value, quadratic_evidence, sturm_evidence, family_evidence, polynomial_analysis_evidence, polynomial_identity_evidence)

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
    return not isinstance(v, float) or math.isfinite(v)

def _unique(pairs):
    d = {}
    for key, value in pairs:
        if key in d:
            raise ValueError("duplicate key")
        d[key] = value
    return d

def _bad_constant(value):
    raise ValueError("nonfinite JSON constant")


# The supervisor validates the wire contract independently of the JS worker.
# No permissive success envelope, no arbitrary metadata.
def _keys(o, *k):
    return type(o) is dict and set(o) == set(k)

def _rat(v):
    return type(v) is str and len(v) <= 8192 and re.fullmatch(r"-?\d+(?:/[1-9]\d*)?", v) is not None

def _reason(v):
    return type(v) is str and 0 < len(v) <= 128 and re.fullmatch(r"[a-zA-Z0-9_]+", v) is not None

def _count(v):
    return type(v) is int and 0 <= v <= 10000000

def _arr(v, pred, limit=256):
    return type(v) is list and len(v) <= limit and all(pred(x) for x in v)

def _bound(v):
    return v is None or (_keys(v,"p","q","d") and all(_rat(x) for x in v.values()))

def _cell(v):
    try:
        return cell(v,atomic=True) is not None
    except (ValueError,TypeError,KeyError):
        return False

def _domain(v):
    if v == "R":
        return True
    if not _keys(v,"levo","desno") or not all(x is None or _rat(x) and len(x)<=37 for x in v.values()):
        return False
    return v["levo"] is None or v["desno"] is None or Fraction(v["levo"]) < Fraction(v["desno"])

def _relation(v):
    return (_keys(v,"tip") and v["tip"] in ("vse","prazna")) or (_keys(v,"tip","meja") and v["tip"] in ("eq","ne","lt","le","gt","ge") and _rat(v["meja"]))

def _same_verdict(d, truth):
    return d == ("drzi" if truth else "ne_drzi")


def _complex_terms(terms):
    if not _arr(terms,lambda t:_keys(t,"a","b","n","u","v") and all(_rat(t[k]) for k in ("a","b","u","v")) and type(t["n"]) is int and 0<=t["n"]<=16,128):
        return False
    m={}
    for t in terms:
        a,b,u,v=(Fraction(t[k]) for k in ("a","b","u","v"))
        if any(str(q)!=t[k] for q,k in zip((a,b,u,v),("a","b","u","v"))) or not(u or v) or (a,b,t["n"]) in m:
            return False
        m[(a,b,t["n"])]=(u,v)
    return all(m.get((a,-b,n))==(u,-v) for (a,b,n),(u,v) in m.items())

def _details(route, d, p, req):
    if d == "brez_sodbe":
        return _keys(p,"razlog") and _reason(p["razlog"])
    if route == "racun":
        return _keys(p,"pravilo","veja") and all(type(v) is str and 0<len(v)<=256 for v in p.values()) and _same_verdict(d,arithmetic_value(req))
    if route == "afini_korak":
        if not _keys(p,"obseg","prej","potem","razmerje","izgubljena","dodatna") or p["obseg"]!="enakost_mnozic_resitev_R" or not _relation(p["prej"]) or not _relation(p["potem"]):
            return False
        a,b=p["izgubljena"],p["dodatna"]
        return (a is None or _rat(a)) and (b is None or _rat(b)) and affine_evidence(p,req,d)
    if route == "kvadratne_resitve":
        return _keys(p,"pricakovano","manjka","dodatne","podvojene","trditev_vse_napacna") and p["pricakovano"] in ("vse","prazna","ena","dve") and _arr(p["manjka"],lambda x:x in ("vse_realne","levo_od_temena","desno_od_temena","edina")) and _arr(p["dodatne"],_count) and _arr(p["podvojene"],_count) and type(p["trditev_vse_napacna"]) is bool and _same_verdict(d,not (p["manjka"] or p["dodatne"] or p["trditev_vse_napacna"])) and quadratic_evidence(p,req)
    if route == "intervali":
        if _keys(p,"obseg","steviloRazlicnihRealnihNicel","steviloPredlaganih","dodatne"):
            return p["obseg"]=="polinomske_resitve_R" and _count(p["steviloRazlicnihRealnihNicel"]) and _count(p["steviloPredlaganih"]) and _arr(p["dodatne"],_rat) and _same_verdict(d,not p["dodatne"] and p["steviloRazlicnihRealnihNicel"]==p["steviloPredlaganih"]) and sturm_evidence(p,req)
        basic={"obseg","manjka","dodatne","celic"}
        if not basic <= set(p) or set(p)-basic-{"nedovoljene","izpeljaneIzlocitve"}:
            return False
        return p["obseg"] in ("popolnost_intervalov_R","popolnost_racionalnih_intervalov_R","popolnost_korenskih_intervalov_R","popolnost_logaritemskih_intervalov_R","popolnost_eksponentnih_intervalov_R") and _count(p["celic"]) and p["celic"]%2==1 and all(_arr(p[k],_cell) for k in ("manjka","dodatne","nedovoljene") if k in p) and ("izpeljaneIzlocitve" not in p or _arr(p["izpeljaneIzlocitve"],lambda v:v is not None and _bound(v),16)) and _same_verdict(d,not(p["manjka"] or p["dodatne"])) and interval_evidence(p,req)
    if route == "trig_periodicno":
        if _keys(p,"manjka","dodatna","ostanki"):
            return d=="drzi" and p["manjka"] is None and p["dodatna"] is None and type(p["ostanki"]) is int and p["ostanki"]==0 and trig_evidence(route,p,req)
        return _keys(p,"manjka","dodatna","ostanki","enota") and _count(p["ostanki"]) and p["enota"]==req.get("enota") and all(p[k] is None or _rat(p[k]) for k in ("manjka","dodatna")) and _same_verdict(d,p["manjka"] is None and p["dodatna"] is None) and trig_evidence(route,p,req)
    if route == "trig_interval":
        return _keys(p,"obseg","manjka","dodatne","zunajObmocja","steviloResitev","enota") and p["obseg"]=="koncni_trig_interval" and p["enota"]==req.get("enota") and _count(p["steviloResitev"]) and all(_arr(p[k],_rat,4096 if k=="manjka" else 256) for k in ("manjka","dodatne","zunajObmocja")) and set(p["zunajObmocja"])<=set(p["dodatne"]) and _same_verdict(d,not(p["manjka"] or p["dodatne"])) and trig_evidence(route,p,req)
    if route == "identiteta":
        return _keys(p,"obseg","razlikaClenov") and p["obseg"]=="univerzalna_enakost_R" and _complex_terms(p["razlikaClenov"]) and _same_verdict(d,not p["razlikaClenov"]) and polynomial_identity_evidence(p["razlikaClenov"],req)
    if route == "analiza":
        kind=req.get("vrsta")
        common={"motorji","obseg","obmocje"}
        motors=p.get("motorji")
        allowed=("polinomski","eksponentno_trig","racionalno_log","verizni")
        if not _arr(motors,lambda x:type(x) is str and x in allowed) or not motors or len(set(motors))!=len(motors) or ("verizni" in motors and len(motors)!=1) or not _domain(p.get("obmocje")) or p["obmocje"]!=req.get("obmocje"):
            return False
        if kind in ("odvod","primitivna"):
            replay=polynomial_analysis_evidence(req,req["odgovor"],kind)
            if replay is not None and not _same_verdict(d,replay) or replay is None and "polinomski" in motors:
                return False
            if kind=="odvod":
                return set(p)==common and p["obseg"]=="enakost_odvoda_na_obmocju"
            return set(p)==common|{"popolnostDruzine"} and p["obseg"]=="posamezna_primitivna_na_obmocju" and p["popolnostDruzine"]=="ni_presojana"
        if kind=="doloceni":
            return set(p)==common|{"vrednost","razlikaKoeficientov"} and p["obseg"]=="usmerjeni_doloceni_integral_R" and motors==["polinomski"] and p["obmocje"]=="R" and _rat(p["vrednost"]) and _arr(p["razlikaKoeficientov"],_rat,1) and len(p["razlikaKoeficientov"])==1 and integral_evidence(p,req,d)
        if kind=="druzina":
            if set(p)!=common|{"primitivnaPravilna","popolnostDruzine","razlog"} or p["obseg"]!="druzina_primitivnih_na_povezanem_obmocju" or type(p["primitivnaPravilna"]) is not bool:
                return False
            return family_evidence(p,req,d)
    return False

def _valid_output(result, mode, request, pv_context=None):
    try:
        return _valid_output_checked(result,mode,request,pv_context)
    except (ValueError,TypeError,KeyError,OverflowError,RecursionError,ZeroDivisionError):
        return False

def _valid_output_checked(result, mode, request, pv_context):
    if type(result) is not dict or result.get("diagnostika") not in ("drzi","ne_drzi","brez_sodbe") or result.get("dokazi") != [] or not _safe(result):
        return False
    d=result["diagnostika"]
    # Worker-level abstention has no mathematical payload.
    if d=="brez_sodbe" and _keys(result,"diagnostika","razlog","dokazi"):
        return _reason(result["razlog"])
    if mode=="pv":
        expected={"diagnostika","obstojeciStatus","primerjava","dokazi"}|({"razlog"} if d=="brez_sodbe" else {"zahteva","jedro"})
        if set(result)!=expected or result["obstojeciStatus"] not in (None,"dokazano","izracunano","numericno","delno","v_teku","napaka","nepreverjeno"):
            return False
        comparison=result["primerjava"]
        if d=="brez_sodbe":
            return comparison=="ni_primerljivo" and _reason(result["razlog"]) and pv_context is not None and result["obstojeciStatus"]==pv_context.get("obstojeciStatus")
        if not valid_pv(request) or not pv_context or not _keys(pv_context,"obstojeciStatus","zahteva","pv_vhod") or pv_context["pv_vhod"]!=request or not valid_core(pv_context["zahteva"]):
            return False
        status=pv_context["obstojeciStatus"]
        normalized=pv_context["zahteva"]
        if result["obstojeciStatus"]!=status or result["zahteva"]!=normalized or not _valid_output(result["jedro"],"jedro",normalized) or result["jedro"]["diagnostika"]!=d:
            return False
        old="drzi" if status in ("dokazano","izracunano") else "ne_drzi" if status=="napaka" else None
        if normalized["vrsta"]=="afini_korak" or normalized["vrsta"]=="analiza" and normalized["vhod"]["vrsta"]=="druzina":old=None
        return comparison==("ni_primerljivo" if old is None else "ujemanje" if old==d else "neskladje")
    if mode=="jedro":
        return valid_core(request) and _keys(result,"diagnostika","vrsta","verzija","podrobnosti","dokazi") and type(result["verzija"]) is int and result["verzija"]==1 and result["vrsta"]==request["vrsta"] and type(result["podrobnosti"]) is dict and _details(result["vrsta"],d,result["podrobnosti"],request["vhod"])
    return False

def _finite(v, depth=0):
    if depth>32:
        return False
    if isinstance(v,dict):
        return all(_finite(x,depth+1) for x in v.values())
    if isinstance(v,list):
        return all(_finite(x,depth+1) for x in v)
    return not isinstance(v,float) or math.isfinite(v)


def _run_process(command, raw, *, wall=WALL_SECONDS, as_bytes=AS_BYTES, mode="jedro", pv_context=None):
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
            wire = json.loads(output, object_pairs_hook=_unique, parse_constant=_bad_constant)
            if not _keys(wire,"nacin","vhod_sha256","izhod") or wire["nacin"]!=mode or wire["vhod_sha256"]!=hashlib.sha256(raw).hexdigest():
                return unknown("neveljaven_izid")
            result=wire["izhod"]
            request = json.loads(raw, object_pairs_hook=_unique, parse_constant=_bad_constant)
            if mode=="pv-vhod":
                if _keys(result,"napaka") and type(result["napaka"]) is dict and result["napaka"].get("diagnostika")=="brez_sodbe" and _safe(result):
                    return result
                if _keys(result,"obstojeciStatus","zahteva") and result["obstojeciStatus"] in ("dokazano","izracunano","numericno","delno","napaka","nepreverjeno") and valid_core(result["zahteva"]) and _safe(result):
                    return result
                return unknown("neveljaven_pv_vhod")
            if not _valid_output(result, mode, request, pv_context):
                return unknown("neveljaven_izid")
            if time.monotonic()-started>wall:
                return unknown("casovna_omejitev")
            if mode=="pv" and "zahteva" in result:
                return {k:v for k,v in result.items() if k not in ("zahteva","jedro")}
            return result
    except (OSError, ValueError, TypeError, KeyError, OverflowError, RecursionError, subprocess.SubprocessError):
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
        if not isinstance(parsed, dict) or not _finite(parsed):
            return unknown("neveljaven_izoliran_vhod")
    except (ValueError, RecursionError):
        return unknown("neveljaven_izoliran_vhod")
    if mode=="jedro" and not valid_core(parsed):
        return unknown("neveljaven_izoliran_vhod")
    command=["node","--max-old-space-size="+str(HEAP_MIB),str(WORKER)]
    started=time.monotonic()
    context=None
    if mode=="pv":
        context=_run_process(command+["pv-vhod"],raw,mode="pv-vhod")
        if "napaka" in context:
            return context["napaka"]
        if not _keys(context,"obstojeciStatus","zahteva"):
            return unknown("neveljaven_pv_vhod")
        context={**context,"pv_vhod":parsed}
    remaining=WALL_SECONDS-(time.monotonic()-started)
    if remaining<=0:return unknown("casovna_omejitev")
    return _run_process(command+[mode],raw,mode=mode,pv_context=context,wall=remaining)

if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) == 2 else "jedro"
    print(json.dumps(preveri_izolirano(sys.stdin.buffer.read(MAX_INPUT+1), mode)))
