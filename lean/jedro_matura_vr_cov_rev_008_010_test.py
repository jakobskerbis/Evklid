"""COV-REV-008–010 development regression oracles; never the REV-03 holdout."""
import copy
import hashlib
import json
import subprocess
import sys
import time
from pathlib import Path
from fractions import Fraction as F
from math import lcm
from jedro_matura_vr_izolacija import _valid_output, _run_process, preveri_izolirano, WORKER, HEAP_MIB
from jedro_matura_vr_pogodba import compare, radical, valid_core

N=lambda v:{"op":"rat","vrednost":str(v)}
X={"op":"var","ime":"x"}
V=lambda n:{"op":"var","ime":n}
O=lambda op,*args:{"op":op,"args":list(args)}
K=lambda p,q=0,d=0:{"p":str(p),"q":str(q),"d":str(d)}
I=lambda l,h,lc=False,hc=False:{"levo":l,"desno":h,"zaprtoLevo":lc,"zaprtoDesno":hc}
R=lambda route,v:{"verzija":1,"vrsta":route,"vhod":v}
Y=lambda req,d,p:{"diagnostika":d,"vrsta":req["vrsta"],"verzija":1,"podrobnosti":p,"dokazi":[]}
raw=lambda t:json.dumps(t,separators=(",",":"),ensure_ascii=False).encode()
counts={"008":0,"009":0,"010":0,"system":0}
cases={k:set() for k in counts}
mutations=0
process={"baseline_groups":0,"baseline_child":0,"candidate_synthetic_child":0,"candidate_natural_requests":0,"candidate_natural_child":0,"candidate_preflight_child":0}
started=time.monotonic()
def check(tag,req,res,expected,mutation=False,mode="jedro",context=None):
    global mutations
    assert _valid_output(res,mode,req,context)==expected,(tag,req,res,expected)
    cases[tag].add(raw(req));counts[tag]+=1
    mutations+=int(mutation)
def pv(text,machine,kind):
    return {"id":"cov008-010","besedilo":text,"zapis":machine,"vrsta":kind,"predpostavke":[],"obmocje":"","enote":"","prejsnji":None,"pravilo":"","dokazi":[],"dokaz":None}
def child(req,res,mode="jedro",ctx=None):
    data=raw(req);wire={"nacin":mode,"vhod_sha256":hashlib.sha256(data).hexdigest(),"izhod":res}
    cmd=["node","--max-old-space-size=96","-e","process.stdout.write("+json.dumps(json.dumps(wire))+")"]
    got=_run_process(cmd,data,mode=mode,pv_context=ctx)
    process["candidate_synthetic_child"]+=1
    assert got=={"diagnostika":"brez_sodbe","razlog":"neveljaven_izid","dokazi":[]},(req,res,got)
def natural(req,truth,mode="jedro",children=None):
    got=preveri_izolirano(raw(req),mode)
    process["candidate_natural_requests"]+=1
    process["candidate_natural_child"]+=children if children is not None else (2 if mode=="pv" else 1)
    assert got["diagnostika"]==truth and got["dokazi"]==[],(req,got,truth)
    return got
def context(t):
    c=_run_process(["node","--max-old-space-size="+str(HEAP_MIB),str(WORKER),"pv-vhod"],raw(t),mode="pv-vhod")
    process["candidate_preflight_child"]+=1
    assert set(c)=={"obstojeciStatus","zahteva"},c
    return {**c,"pv_vhod":t}
def pv_out(c,r):
    return {"diagnostika":r["diagnostika"],"obstojeciStatus":c["obstojeciStatus"],"primerjava":"ni_primerljivo","dokazi":[],"zahteva":c["zahteva"],"jedro":r}

def tr(f,a,b,v,unit,branches):
    return R("trig_periodicno",{"funkcija":f,"a":str(a),"b":str(b),"vrednost":str(v),"enota":unit,"obmocje":"R","veje":[{"zacetek":str(s),"perioda":str(p)} for s,p in branches]})
def tp(req,m,e,n,with_unit=True):
    p={"manjka":None if m is None else str(m),"dodatna":None if e is None else str(e),"ostanki":n}
    if with_unit:p["enota"]=req["vhod"]["enota"]
    return Y(req,"drzi" if m is None and e is None else "ne_drzi",p)

# Impossible sin/cos: independent range bound; no roots for |v|>1.
# Nonempty proposals have extra solutions only; exact branch count can be
# calculated from the proposed congruence classes without a trig evaluator.
for f in ("sin","cos"):
    for unit in ("pi","stopinje"):
        u=1 if unit=="pi" else 180
        for a in (-3,-1,F(1,2),2):
            for b in (-u,F(u,3),0):
                for v in (F(-3,2),-2,F(5,4),2):
                    q=tr(f,a,b,v,unit,[])
                    check("008",q,tp(q,None,None,0,False),True)
                    check("008",q,tp(q,None,None,0),True)
                    for m,e in ((0,None),(None,0),(0,1),(-1,None)):
                        check("008",q,tp(q,m,e,0),False,True)
                    check("008",q,tp(q,None,None,1),False,True)
                    q=tr(f,a,b,v,unit,[(0,u)])
                    check("008",q,tp(q,None,0,1),True)
                    check("008",q,tp(q,None,None,0,False),False,True)
                    check("008",q,tp(q,0,None,1),False,True)
                    check("008",q,tp(q,None,F(u,2),1),False,True)

# Known exact single or two branch solutions; use independently supplied
# principal phase for sin/cos extrema and tan 0/1/-1.
for f,v,z,period in (("sin",1,F(1,2),2),("sin",-1,F(3,2),2),("cos",1,F(0),2),("cos",-1,F(1),2),("tan",0,F(0),1),("tan",1,F(1,4),1),("tan",-1,F(-1,4),1)):
    for u,unit in ((1,"pi"),(180,"stopinje")):
        for a in (-2,1,3):
            for b in (F(0),F(u,2)):
                s=(z*u-b)/a;step=F(period*u,abs(a))
                q=tr(f,a,b,v,unit,[(s,step)])
                check("008",q,tp(q,None,None,2),True)
                check("008",q,tp(q,None,None,0),False,True)
                check("008",q,tp(q,s,None,2),False,True)
                q=tr(f,a,b,v,unit,[])
                check("008",q,tp(q,s,None,1),True)
                check("008",q,tp(q,s+step/2,None,1),False,True)
                check("008",q,tp(q,None,None,0,False),False,True)
                q=tr(f,a,b,v,unit,[(s+step/2,step)])
                check("008",q,tp(q,s,s+step/2,2),True)
                check("008",q,tp(q,None,s+step/2,2),False,True)

# Family: derivative of a*x+b equals a; +/- real unrestricted parameter.
def fam(f,g,domain="R",param="C"):
    return R("analiza",{"vrsta":"druzina","izraz":f,"odgovor":g,"neznanka":"x","obmocje":domain,"parameter":{"ime":param,"obmocje":"R"}})
def fy(req,valid,free,motor="polinomski"):
    full=valid and free
    return Y(req,"drzi" if full else "ne_drzi",{"motorji":[motor],"obseg":"druzina_primitivnih_na_povezanem_obmocju","obmocje":req["vhod"]["obmocje"],"primitivnaPravilna":valid,"popolnostDruzine":"vse" if full else "nepopolna","razlog":"napacna_primitivna" if not valid else "manjka_poljubna_konstanta" if not free else "poljubna_realna_konstanta"})
for a in (-3,-1,0,1,2,4):
    for b in (F(-1,2),0,F(2,3)):
        for domain in ("R",{"levo":"0","desno":"2"},{"levo":None,"desno":"-1"}):
            for param in ("C","K"):
                c=V(param)
                for off in (0,1):
                    g=O("add",O("mul",N(a+off),X),N(b))
                    for ans,free in ((g,False),(O("add",g,c),True),(O("sub",g,c),True),(O("add",c,g),True),(O("sub",c,O("neg",g)),True)):
                        q=fam(N(a),ans,domain,param);valid=off==0
                        check("009",q,fy(q,valid,free),True)
                        # Every distinct wrong flag combination; no redundant payloads.
                        good=fy(q,valid,free)
                        seen={raw(good)}
                        for vv,ff in ((True,True),(True,False),(False,False)):
                            bad=fy(q,vv,ff)
                            if raw(bad) not in seen:
                                check("009",q,bad,False,True);seen.add(raw(bad))
                    for ans in (O("sub",c,c),O("mul",N(0),c),O("add",g,O("add",c,c)),O("add",g,V("Q")),O("pow",c,N(2)),O("add",c,O("sub",g,c))):
                        q=fam(N(a),ans,domain,param)
                        check("009",q,fy(q,True,True),False,True)
                        check("009",q,fy(q,False,False),False,True)
                q=fam(N(0),c,domain,param)
                check("009",q,fy(q,True,True),True)
                check("009",q,fy(q,True,False),False,True)
                q=fam(N(1),c,domain,param)
                check("009",q,fy(q,False,True),True)
                check("009",q,fy(q,True,True),False,True)

# Independent algebraic oracle for q^2*d invariance, rational collapses
# and distinct nearby rational and radical points. Validator must reject
# duplicated exclusions without hiding a distinct point.
def holes_req(t,holes):
    ends=[None,*holes,None]
    return R("intervali",{"trditev":t,"neznanka":"x","obmocje":"R","intervali":[I(a,b) for a,b in zip(ends,ends[1:])]})
def hole_out(q,holes):
    return Y(q,"drzi",{"obseg":"popolnost_racionalnih_intervalov_R","manjka":[],"dodatne":[],"nedovoljene":[],"celic":2*len(holes)+1,"izpeljaneIzlocitve":holes})
for n in (2,3,5,6,7,10,11,13,17,19,23,29,31):
    for scale in (2,3,5,7,11,13,17,19):
        h=[K(0,-1,n),K(0,1,n)]
        alt=[K(0,F(-1,scale),n*scale*scale),K(0,F(1,scale),n*scale*scale)]
        q0=O("sub",O("pow",X,N(2)),N(n))
        t=O("eq",O("pow",q0,N(0)),O("pow",O("mul",N(scale),q0),N(0)))
        q=holes_req(t,h)
        assert all(compare(radical(a),radical(b))==0 for a,b in zip(h,alt))
        check("010",q,hole_out(q,h),True)
        check("010",q,hole_out(q,alt),True)
        check("010",q,hole_out(q,h+alt),False,True)
        for close in (K(F(1,10**12),1,n),K(F(-1,10**12),-1,n)):
            assert all(compare(radical(close),radical(a))!=0 for a in h)
            # If a fabricated exclusion is in the proposal, it cannot be
            # concealed by a 'drzi' payload with no forbidden cell.
            check("010",q,hole_out(q,h+[close]),False,True)

# Related analysis replay: both directions, separately from family semantics.
for a in range(-10,11):
    for off in (0,1,-1):
        for kind in ("odvod","primitivna"):
            f,g=(O("mul",N(a),X),N(a+off)) if kind=="odvod" else (N(a),O("mul",N(a+off),X))
            q=R("analiza",{"vrsta":kind,"izraz":f,"odgovor":g,"neznanka":"x","obmocje":"R"})
            p={"motorji":["polinomski"],"obseg":"enakost_odvoda_na_obmocju" if kind=="odvod" else "posamezna_primitivna_na_obmocju","obmocje":"R"}
            if kind=="primitivna":p["popolnostDruzine"]="ni_presojana"
            check("system",q,Y(q,"drzi" if off==0 else "ne_drzi",p),True)
            check("system",q,Y(q,"ne_drzi" if off==0 else "drzi",p),False,True)

# The same polynomial replay protects the identity route, including coherent
# false flags and fabricated nonzero polynomial/complex coefficients.
for a in range(-10,11):
    for off in (0,1,-1):
        q=R("identiteta",{"izraz":O("add",O("mul",N(a),X),N(1)),"odgovor":O("add",O("mul",N(a+off),X),N(1)),"neznanka":"x","obmocje":"R"})
        term=lambda n,u:{"a":"0","b":"0","n":n,"u":str(u),"v":"0"}
        iy=lambda terms:Y(q,"ne_drzi" if terms else "drzi",{"obseg":"univerzalna_enakost_R","razlikaClenov":terms})
        check("system",q,iy([] if off==0 else [term(1,-off)]),True)
        check("system",q,iy([term(0,1)]),False,True)
        check("system",q,iy([] if off else [term(1,1)]),False,True)
# Finite trig output may not claim a set larger than the producer budget.
# sin(x)=0 on [0,4096] has 4097 roots. A coherent forged 4097-count
# output has 256 proposed and 3841 missing, each individually valid.
qbig=R("trig_interval",{"funkcija":"sin","a":"1","b":"0","vrednost":"0","enota":"pi","obmocje":{"levo":"0","desno":"4096","zaprtoLevo":True,"zaprtoDesno":True},"resitve":[str(i) for i in range(256)]})
obig=Y(qbig,"ne_drzi",{"obseg":"koncni_trig_interval","manjka":[str(i) for i in range(256,4097)],"dodatne":[],"zunajObmocja":[],"steviloResitev":4097,"enota":"pi"})
check("system",qbig,obig,False,True)
# Every supported radical special value, independently supplied exact phases.
for f,v,zs,p0 in (
    ("sin","sqrt2/2",(F(1,4),F(3,4)),2),("sin","-sqrt2/2",(F(5,4),F(7,4)),2),
    ("sin","sqrt3/2",(F(1,3),F(2,3)),2),("sin","-sqrt3/2",(F(4,3),F(5,3)),2),
    ("sin","1/2",(F(1,6),F(5,6)),2),("sin","-1/2",(F(7,6),F(11,6)),2),
    ("cos","sqrt2/2",(F(1,4),F(7,4)),2),("cos","-sqrt2/2",(F(3,4),F(5,4)),2),
    ("cos","sqrt3/2",(F(1,6),F(11,6)),2),("cos","-sqrt3/2",(F(5,6),F(7,6)),2),
    ("cos","1/2",(F(1,3),F(5,3)),2),("cos","-1/2",(F(2,3),F(4,3)),2),
    ("tan","sqrt3",(F(1,3),),1),("tan","-sqrt3",(F(2,3),),1),
    ("tan","sqrt3/3",(F(1,6),),1),("tan","-sqrt3/3",(F(5,6),),1),
    ("sin","0",(F(0),F(1)),2),("cos","0",(F(1,2),F(3,2)),2)):
    for u,unit in ((1,"pi"),(180,"stopinje")):
        for a,b in ((-3,F(u,3)),(2,F(-u,2)),(1,F(0))):
            points=[(z*u-b)/a for z in zs];step=F(p0*u,abs(a))
            q=tr(f,a,b,v,unit,[(z,step) for z in points])
            check("008",q,tp(q,None,None,2*len(points)),True)
            check("008",q,tp(q,None,None,0,False),False,True)
            q=tr(f,a,b,v,unit,[])
            check("008",q,tp(q,points[0],None,len(points)),True)
            check("008",q,tp(q,None,points[0],len(points)),False,True)

# Reproduce all three on the actual frozen source. Import its Python
# supervisor in a fresh interpreter, not under the candidate sys.modules.
frozen=Path(sys.argv[1]).resolve()
q8=tr("sin",1,0,2,"pi",[]);bad8=tp(q8,0,None,0)
q9=fam(N(1),X);bad9=fy(q9,True,True)
p2=O("sub",O("pow",X,N(2)),N(2))
q10=holes_req(O("eq",O("pow",p2,N(0)),O("pow",O("mul",N(2),p2),N(0))),[K(0,-1,2),K(0,1,2)])
baseline_script=r"""
import sys,json,hashlib
sys.path.insert(0,sys.argv[1])
from jedro_matura_vr_izolacija import _run_process,preveri_izolirano
a=json.load(sys.stdin)
def raw(t):return json.dumps(t,separators=(',',':'),ensure_ascii=False).encode()
for req,res in a[:2]:
    data=raw(req);wire={'nacin':'jedro','vhod_sha256':hashlib.sha256(data).hexdigest(),'izhod':res}
    cmd=['node','--max-old-space-size=96','-e','process.stdout.write('+json.dumps(json.dumps(wire))+')']
    got=_run_process(cmd,data)
    assert got==res,(got,res)
got=preveri_izolirano(raw(a[2]))
assert got=={'diagnostika':'brez_sodbe','razlog':'neveljaven_izid','dokazi':[]},got
print(json.dumps({'old_008':'accepted_forgery','old_009':'accepted_forgery','old_010':got}))
"""
old=subprocess.run([sys.executable,"-c",baseline_script,str(frozen/"lean")],input=raw([[q8,bad8],[q9,bad9],q10]),capture_output=True,check=True,timeout=20)
print(old.stdout.decode().strip())
process["baseline_groups"]=3
process["baseline_child"]=3
child(q8,bad8);child(q9,bad9)
natural(q8,"drzi");natural(q9,"ne_drzi")
got=natural(q10,"drzi")
assert len(got["podrobnosti"]["izpeljaneIzlocitve"])==2
for f in ("sin","cos"):
    for unit in ("pi","stopinje"):
        u=1 if unit=="pi" else 180
        for v in (-2,2):
            q=tr(f,-2,F(u,3),v,unit,[])
            natural(q,"drzi")
            child(q,tp(q,0,None,0));child(q,tp(q,None,0,0))
            q=tr(f,-2,F(u,3),v,unit,[(0,u)])
            natural(q,"ne_drzi")
            child(q,tp(q,0,None,1))
for f,v,z,p in (("sin",1,F(1,2),2),("cos",-1,1,2),("tan",1,F(1,4),1)):
    q=tr(f,-2,F(1,3),v,"pi",[((z-F(1,3))/-2,F(p,2))])
    natural(q,"drzi")
    child(q,tp(q,None,None,0))
    q=tr(f,-2,F(1,3),v,"pi",[])
    natural(q,"ne_drzi")
    child(q,tp(q,None,None,0,False))
for a in (-2,0,3):
    g=O("mul",N(a),X);c=V("C")
    for ans,free in ((g,False),(O("add",g,c),True),(O("sub",g,c),True),(O("add",c,g),True),(O("sub",c,O("neg",g)),True)):
        q=fam(N(a),ans,{"levo":"0","desno":"2"})
        natural(q,"drzi" if free else "ne_drzi")
        child(q,fy(q,True,not free))
    q=fam(N(a),O("sub",c,c))
    natural(q,"brez_sodbe");child(q,fy(q,True,True))
for n in (2,3,4,5,9):
    for scale in (-3,2,7):
        poly=O("sub",O("pow",X,N(2)),N(n))
        h=[K(0,-1,n),K(0,1,n)]
        q=holes_req(O("eq",O("pow",poly,N(0)),O("pow",O("mul",N(scale),poly),N(0))),h)
        got=natural(q,"drzi")
        assert len(got["podrobnosti"]["izpeljaneIzlocitve"])==2
        q["vhod"]["intervali"]=[I(None,None)]
        got=natural(q,"ne_drzi")
        assert len(got["podrobnosti"]["nedovoljene"])==2

# Multiple equivalent restrictions within the original AST node budget.
terms=[O("pow",O("mul",N(i),p2),N(0)) for i in range(1,5)]
left=O("mul",O("mul",terms[0],terms[1]),O("mul",terms[2],terms[3]))
q=holes_req(O("eq",left,N(1)),[K(0,-1,2),K(0,1,2)])
assert len(natural(q,"drzi")["podrobnosti"]["izpeljaneIzlocitve"])==2
# Distinct closely spaced rational holes cannot be merged.
a,b=F(1),F(1000000000001,1000000000000)
q=holes_req(O("eq",O("pow",O("sub",X,N(a)),N(0)),O("pow",O("sub",X,N(b)),N(0))),[K(a),K(b)])
assert len(natural(q,"drzi")["podrobnosti"]["izpeljaneIzlocitve"])==2

# Distinct irrational roots arbitrarily close (within supported literal sizes).
n1,n2=F(2),F(2000000000001,1000000000000)
p1=O("sub",O("pow",X,N(2)),N(n1));p2=O("sub",O("pow",X,N(2)),N(n2))
q=holes_req(O("eq",O("pow",p1,N(0)),O("pow",p2,N(0))),[K(0,-1,n2),K(0,-1,n1),K(0,1,n1),K(0,1,n2)])
assert len(natural(q,"drzi")["podrobnosti"]["izpeljaneIzlocitve"])==4
for a in (-2,0,3):
    q0=O("pow",O("sub",X,N(a)),N(2))
    q=holes_req(O("eq",O("pow",q0,N(0)),O("pow",O("mul",N(7),q0),N(0))),[K(a)])
    assert len(natural(q,"drzi")["podrobnosti"]["izpeljaneIzlocitve"])==1
q=R("identiteta",{"izraz":X,"odgovor":X,"neznanka":"x","obmocje":"R"})
natural(q,"drzi")
child(q,Y(q,"ne_drzi",{"obseg":"univerzalna_enakost_R","razlikaClenov":[{"a":"0","b":"0","n":0,"u":"1","v":"0"}]}))
q=R("identiteta",{"izraz":X,"odgovor":N(0),"neznanka":"x","obmocje":"R"})
natural(q,"ne_drzi")
child(q,Y(q,"drzi",{"obseg":"univerzalna_enakost_R","razlikaClenov":[]}))
natural(qbig,"brez_sodbe");child(qbig,obig)
# Actual PV preflight normalizes visible+machine claims. The current PV
# grammar intentionally only supports F+C and zero-phase radian trig.
for f in ("sin","cos"):
    t=pv(f+"(x)=2; x in {}; k in Z","resi: "+f+"(x)=2 | x | none","enacba")
    natural(t,"drzi","pv");c=context(t);q=c["zahteva"]
    child(t,pv_out(c,tp(q,0,None,0)),"pv",c)
    child(t,pv_out(c,tp(q,None,0,0)),"pv",c)
t=pv("int(1,x)=x+C; x in R; C in R","integral: 1 | x | x+C","integral")
natural(t,"drzi","pv");c=context(t);q=c["zahteva"]
child(t,pv_out(c,fy(q,True,False)),"pv",c)
child(t,pv_out(c,fy(q,False,False)),"pv",c)
# Missing parameter with an explicit quantifier is unsupported by PV,
# not a primitive silently reclassified as a complete family.
t=pv("int(1,x)=x; x in R; C in R","integral: 1 | x | x","integral")
natural(t,"brez_sodbe","pv",children=1)
t=pv("(x^2-2)^0=(2*(x^2-2))^0; x in (-oo,-sqrt(2)) U (-sqrt(2),sqrt(2)) U (sqrt(2),oo)","resi: (x^2-2)^0=(2*(x^2-2))^0 | x | (-oo,-sqrt(2)) U (-sqrt(2),sqrt(2)) U (sqrt(2),oo)","enacba")
natural(t,"drzi","pv")

assert sum(counts.values())>=2000,counts
print(json.dumps({"kind":"COV-REV-008-010-development","checks":counts,"distinct_requests":{k:len(v) for k,v in cases.items()},"mutations":mutations,"process":process,"wall_s":round(time.monotonic()-started,3)},sort_keys=True))
