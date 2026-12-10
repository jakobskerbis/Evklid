"""COV-REV-004–007: exact development and real child regression tests.
Run with path to frozen pre-fix checkout. No holdout fixture modification.
"""
import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
from fractions import Fraction as F
from jedro_matura_vr_izolacija import _valid_output, _run_process, preveri_izolirano, WORKER, HEAP_MIB
from jedro_matura_vr_pogodba import valid_core, cell, compare, radical, holds

N=lambda v:{"op":"rat","vrednost":str(v)}
X={"op":"var","ime":"x"}
O=lambda op,*args:{"op":op,"args":list(args)}
K=lambda p,q=0,d=0:{"p":str(p),"q":str(q),"d":str(d)}
I=lambda l,h,lc=False,hc=False:{"levo":l,"desno":h,"zaprtoLevo":lc,"zaprtoDesno":hc}
R=lambda route,v:{"verzija":1,"vrsta":route,"vhod":v}
Y=lambda req,d,p:{"diagnostika":d,"vrsta":req["vrsta"],"verzija":1,"podrobnosti":p,"dokazi":[]}
raw=lambda t:json.dumps(t,separators=(",",":"),ensure_ascii=False).encode()
counts={"004":0,"005":0,"006":0,"007":0,"process":0,"baseline":0}
def check(tag,result,request,expected,mode="jedro",context=None):
    got=_valid_output(result,mode,request,context)
    assert got==expected,(tag,result,request,expected,got)
    counts[tag]+=1

def integr(f,g,l,h):
    return R("analiza",{"vrsta":"doloceni","izraz":f,"odgovor":g,"neznanka":"x","obmocje":"R","meji":{"spodnja":str(l),"zgornja":str(h)}})
def ie(req,v,delta):
    return Y(req,"drzi" if not delta else "ne_drzi",{"motorji":["polinomski"],"obseg":"usmerjeni_doloceni_integral_R","obmocje":"R","vrednost":str(v),"razlikaKoeficientov":[str(delta)]})
for a in range(-4,5):
    for l,h in [(F(-3,2),F(2,3)),(F(2,3),F(-3,2)),(F(1,2),F(1,2)),(F(-2),F(-1))]:
        for off in (F(0),F(1,3),F(-2)):
            value=F(a,2)*(h*h-l*l)+2*(h-l)
            answer=value+off
            req=integr(O("add",O("mul",N(a),X),N(2)),N(answer),l,h)
            good=ie(req,value,-off)
            check("004",good,req,True)
            bad=copy.deepcopy(good);bad["podrobnosti"]["vrednost"]=str(value+1)
            check("004",bad,req,False)
            bad=copy.deepcopy(good);bad["podrobnosti"]["razlikaKoeficientov"]=[str(-off+1)]
            check("004",bad,req,False)
            # Even a coherent forged value+delta fails independent signed integral replay.
            check("004",ie(req,value+1,1-off),req,False)

def pv_claim(i,status="nepreverjeno",kind="racun"):
    return {"id":"p"+str(i),"besedilo":f"{i}+2={i+2}","zapis":f"{i}+2={i+2}","vrsta":kind,"predpostavke":[],"obmocje":"","enote":"","prejsnji":None,"pravilo":"","dokazi":[] if status=="nepreverjeno" else [{"motor":"aritmetika","holds":status!="napaka","how":"exact","complete":"na"}],"dokaz":None,"izid":status}
def pv_fixture(i,status="nepreverjeno"):
    t=pv_claim(i,status)
    req=R("racun",O("eq",O("add",N(i),N(2)),N(i+2)))
    ctx={"obstojeciStatus":status,"zahteva":req,"pv_vhod":t}
    result={"diagnostika":"drzi","obstojeciStatus":status,"primerjava":"ni_primerljivo" if status=="nepreverjeno" else "ujemanje" if status=="izracunano" else "neskladje","dokazi":[],"zahteva":req,"jedro":Y(req,"drzi",{"pravilo":"test","veja":"glavna"})}
    return t,ctx,result
for i in range(-12,13):
    for status in ("nepreverjeno","izracunano","napaka"):
        t,ctx,res=pv_fixture(i,status)
        check("005",res,t,True,"pv",ctx)
        check("005",{**res,"obstojeciStatus":"dokazano"},t,False,"pv",ctx)
        check("005",{**res,"primerjava":"ujemanje" if res["primerjava"]!="ujemanje" else "ni_primerljivo"},t,False,"pv",ctx)
        check("005",res,{},False,"pv",ctx)
        other,_,_=pv_fixture(i+1,status)
        check("005",res,other,False,"pv",ctx)
        bad=copy.deepcopy(res);bad["zahteva"]["vhod"]["args"][1]=N(i+3)
        check("005",bad,t,False,"pv",ctx)

def interval_req(proposed):
    return R("intervali",{"trditev":O("lt",X,N(0)),"neznanka":"x","obmocje":"R","intervali":proposed})
def interval_out(req,missing,extra,forbidden=None):
    p={"obseg":"popolnost_racionalnih_intervalov_R","manjka":missing,"dodatne":extra,"nedovoljene":forbidden or [],"celic":17}
    return Y(req,"drzi" if not(missing or extra) else "ne_drzi",p)
# Exact ordering of distinct quadratic extensions: sqrt(n)<sqrt(n+1).
for n in range(2,42):
    a,b=K(0,1,n),K(0,1,n+1)
    proposed=I(a,b)
    req=interval_req([proposed])
    check("006",interval_out(req,[],[proposed]),req,True)
    check("006",interval_out(req,[],[I(b,a)]),req,False)
    check("006",interval_out(req,[I(a,a)],[]),req,False)
    check("006",interval_out(req,[],[],[proposed]),req,False)
    check("006",interval_out(req,[proposed],[]),req,False)
    check("006",interval_out(req,[],[I(b,K(0,1,n+2))]),req,False)
    check("006",interval_out(req,[I(None,a,True,False)],[]),req,False)
    # sqrt(4n)=2sqrt(n) singleton equality, exact not textual.
    same=I(K(0,1,4*n),K(0,2,n),True,True)
    assert compare(radical(same["levo"]),radical(same["desno"]))==0
    counts["006"]+=1

# Every relation on each side of the same or adjacent rational cut.
for left in ("eq","ne","lt","le","gt","ge"):
    for right in ("eq","ne","lt","le","gt","ge"):
        for l,h in [(F(-1,2),F(-1,2)),(F(0),F(1,3))]:
            req=R("afini_korak",{"prej":O(left,X,N(l)),"potem":O(right,X,N(h)),"neznanka":"x","obmocje":"R"})
            cuts=sorted({l,h})
            reps=[cuts[0]-1,*cuts,cuts[-1]+1]+[(a+b)/2 for a,b in zip(cuts,cuts[1:])]
            lost=next((x for x in reps if holds(left,x,l) and not holds(right,x,h)),None)
            added=next((x for x in reps if holds(right,x,h) and not holds(left,x,l)),None)
            p={"obseg":"enakost_mnozic_resitev_R","prej":{"tip":left,"meja":str(l)},"potem":{"tip":right,"meja":str(h)},"razmerje":"neprimerljivi" if lost is not None and added is not None else "zozitev" if lost is not None else "razsiritev" if added is not None else "enaki","izgubljena":None if lost is None else str(lost),"dodatna":None if added is None else str(added)}
            good=Y(req,"drzi" if lost is None and added is None else "ne_drzi",p)
            check("006",good,req,True)
            bad=copy.deepcopy(good);bad["podrobnosti"]["prej"]["meja"]=str(l+10)
            check("006",bad,req,False)
            if lost is not None:
                bad=copy.deepcopy(good);bad["podrobnosti"]["izgubljena"]=None
                check("006",bad,req,False)
            if added is not None:
                bad=copy.deepcopy(good);bad["podrobnosti"]["dodatna"]=None
                check("006",bad,req,False)

for i in range(1,21):
    req=R("analiza",{"vrsta":"odvod","izraz":O("mul",N(i),X),"odgovor":N(i),"neznanka":"x","obmocje":"R"})
    good=Y(req,"drzi",{"motorji":["polinomski"],"obseg":"enakost_odvoda_na_obmocju","obmocje":"R"})
    check("007",good,req,True)
    for version in (0,2,"1",True,None):
        check("007",good,{**req,"verzija":version},False)
    for k in req["vhod"]:
        bad=copy.deepcopy(req);del bad["vhod"][k]
        check("007",good,bad,False)
    for patch in ({"neznanka":"y"},{"izraz":{"op":"rat","vrednost":[i]}},{"izraz":O("add",X)},{"odgovor":{"op":"rat","vrednost":"1/0"}},{"obmocje":{"levo":"2","desno":"1"}},{"parameter":{"ime":"C","obmocje":"R"}}):
        check("007",good,{**req,"vhod":{**req["vhod"],**patch}},False)
# Cover all route shapes with a real, elementary positive control and mutation.
routes=[
 (R("racun",O("eq",N(1),N(1))),"racun"),
 (R("kvadratne_resitve",{"a":"1","b":"0","c":"-1","obmocje":"R","resitve":{"tip":"koncna","kandidati":[K(-1),K(1)]}}),"kvadratne_resitve"),
 (R("trig_periodicno",{"funkcija":"sin","a":"1","b":"0","vrednost":"0","enota":"pi","obmocje":"R","veje":[{"zacetek":"0","perioda":"1"}]}),"trig_periodicno"),
 (R("trig_interval",{"funkcija":"sin","a":"1","b":"0","vrednost":"0","enota":"pi","obmocje":{"levo":"0","desno":"1","zaprtoLevo":True,"zaprtoDesno":True},"resitve":["0","1"]}),"trig_interval"),
 (R("identiteta",{"izraz":X,"odgovor":X,"neznanka":"x","obmocje":"R"}),"identiteta"),
 (interval_req([I(None,K(0))]),"intervali"),
 (R("afini_korak",{"prej":O("eq",X,N(1)),"potem":O("eq",X,N(1)),"neznanka":"x","obmocje":"R"}),"afini_korak")]
for req,route in routes:
    assert valid_core(req),route;counts["007"]+=1
    for k in req["vhod"]:
        bad=copy.deepcopy(req);del bad["vhod"][k]
        assert not valid_core(bad),(route,k);counts["007"]+=1

# Repeat review reproductions against the frozen old full supervisor, then
# against the new actual subprocess boundary. Synthetic child output is
# wrapped correctly to exercise inner validation, not only the SHA guard.
old_file=Path(sys.argv[1])/"lean"/"jedro_matura_vr_izolacija.py"
spec=importlib.util.spec_from_file_location("cov_old",old_file)
old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
node=["node","--max-old-space-size=96","-e"]
def synthetic(payload):
    return node+["process.stdout.write("+json.dumps(json.dumps(payload,separators=(",",":")))+")"]
def child(req,res,mode="jedro",context=None,wrong_digest=False):
    data=raw(req)
    wire={"nacin":mode,"vhod_sha256":"0"*64 if wrong_digest else hashlib.sha256(data).hexdigest(),"izhod":res}
    result=_run_process(synthetic(wire),data,mode=mode,pv_context=context)
    assert result["diagnostika"]=="brez_sodbe",result
    counts["process"]+=1

# Old 005, 006, 007 each reproduced through real old child, not merely predicates.
t,ctx,good=pv_fixture(2)
oldpv={"diagnostika":"drzi","obstojeciStatus":"dokazano","primerjava":"ujemanje","dokazi":[]}
oldempty={"diagnostika":"drzi","obstojeciStatus":"nepreverjeno","primerjava":"ni_primerljivo","dokazi":[]}
rq=interval_req([])
badcell=interval_out(rq,[I(K(3),K(2))],[])
badforbidden=interval_out(rq,[],[],[I(K(1),K(2))])
ar=R("afini_korak",{"prej":O("eq",X,N(1)),"potem":O("eq",X,N(2)),"neznanka":"x","obmocje":"R"})
bada=Y(ar,"drzi",{"obseg":"enakost_mnozic_resitev_R","prej":{"tip":"eq","meja":"1"},"potem":{"tip":"eq","meja":"2"},"razmerje":"enaki","izgubljena":None,"dodatna":None})
ad=R("analiza",{"vrsta":"odvod","izraz":X,"odgovor":N(1),"neznanka":"x","obmocje":"R"})
adout=Y(ad,"drzi",{"motorji":["polinomski"],"obseg":"enakost_odvoda_na_obmocju","obmocje":"R"})
old_cases=[(t,oldpv,"pv"),({},oldempty,"pv"),(rq,badcell,"jedro"),(rq,badforbidden,"jedro"),(ar,bada,"jedro"),({**ad,"verzija":2},adout,"jedro"),(R("analiza",{"vrsta":"odvod","obmocje":"R"}),adout,"jedro")]
for req,result,mode in old_cases:
    assert old._run_process(synthetic(result),raw(req),mode=mode)==result,(req,result)
    counts["baseline"]+=1
    child(req,result,mode,ctx if mode=="pv" else None)
# Genuine trusted preflight controls and wrong status/exception/transfer.
command=["node","--max-old-space-size="+str(HEAP_MIB),str(WORKER),"pv-vhod"]
for status in ("nepreverjeno","izracunano","napaka"):
    t,ctx,res=pv_fixture(2,status)
    got=_run_process(command,raw(t),mode="pv-vhod")
    assert got=={k:v for k,v in ctx.items() if k!="pv_vhod"},got
    counts["process"]+=1
    actual=preveri_izolirano(raw(t),"pv")
    # 2+2 arithmetic may be unsupported by the old registered-rule motor;
    # if a decision exists, historical status and comparison must be exact.
    assert actual["diagnostika"]=="brez_sodbe" or actual["obstojeciStatus"]==status and actual["primerjava"]==res["primerjava"],actual
    counts["process"]+=1
    child(t,{**res,"obstojeciStatus":"dokazano"},"pv",ctx)
    child(t,{**res,"primerjava":"ujemanje" if res["primerjava"]!="ujemanje" else "ni_primerljivo"},"pv",ctx)
    child(t,res,"pv",ctx,wrong_digest=True)
    child(t,{**res,"zahteva":R("racun",O("eq",N(1),N(1)))},"pv",ctx)
    invalid={**t,"izid":"dokazano"}
    assert preveri_izolirano(raw(invalid),"pv")["diagnostika"]=="brez_sodbe"
    counts["process"]+=1
# Exact integral evidence through real worker, then correctly enveloped corruption.
rq=integr(N(1),N(2),0,2);res=ie(rq,F(2),F(0))
assert preveri_izolirano(raw(rq))==res
counts["process"]+=1
child(rq,ie(rq,F(99),F(0)))
child(rq,ie(rq,F(99),F(97)))
child(rq,res,wrong_digest=True)
for data in [b'{"verzija":1,"verzija":2}',b'{"x":1e999}',b'{"x":NaN}',b'{"x":Infinity}']:
    for mode in ("jedro","pv"):
        assert preveri_izolirano(data,mode)["diagnostika"]=="brez_sodbe"
        counts["process"]+=1
assert sum(counts[k] for k in ("004","005","006","007"))>=1000,counts
print(json.dumps({"kind":"COV-REV-004-007-regressions","counts":counts},sort_keys=True))
