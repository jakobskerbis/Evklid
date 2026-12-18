"""Independent bounded offline input and mathematical wire consistency checks.

Not a general CAS. Fractions, quadratic radicals, affine sets and polynomials
only; no floating point comparisons and no production evidence.
"""
import re
from fractions import Fraction as F

def keys(o,*k):
    return type(o) is dict and set(o)==set(k)

def rat(s,n=18):
    return type(s) is str and re.fullmatch(r"-?[0-9]{1,"+str(n)+r"}(?:/[1-9][0-9]{0,"+str(n-1)+r"})?",s) is not None

def arr(a,p,n):
    return type(a) is list and len(a)<=n and all(p(x) for x in a)

def name(s):
    return type(s) is str and re.fullmatch(r"[a-z][a-z0-9_]{0,15}",s) is not None

REL=("eq","ne","lt","le","gt","ge")
ARITY={"add":2,"sub":2,"mul":2,"div":2,"pow":2,"log":2,"neg":1,"abs":1,"sqrt":1,"ln":1,"exp":1,"sin":1,"cos":1,"tan":1}

def ast(t,variables=(),relation=False,depth=0,budget=None,ops=None):
    if budget is None: budget=[128]
    budget[0]-=1
    if depth>10 or budget[0]<0 or type(t) is not dict:
        return False
    o=t.get("op")
    if relation:
        return keys(t,"op","args") and o in REL and type(t["args"]) is list and len(t["args"])==2 and all(ast(a,variables,False,depth+1,budget,ops) for a in t["args"])
    if o=="rat": return keys(t,"op","vrednost") and rat(t["vrednost"])
    if o=="var": return keys(t,"op","ime") and type(t["ime"]) is str and t["ime"] in variables
    return type(o) is str and o in ARITY and (ops is None or o in ops) and keys(t,"op","args") and type(t["args"]) is list and len(t["args"])==ARITY[o] and all(ast(a,variables,False,depth+1,budget,ops) for a in t["args"])

def sign(x):
    return (x>0)-(x<0)

def radical(t,n=80):
    if not keys(t,"p","q","d") or not all(rat(t[k],n) for k in ("p","q","d")):
        raise ValueError("radical")
    p,q,d=(F(t[k]) for k in ("p","q","d"))
    if d<0: raise ValueError("negative radicand")
    return p,q,d

def sgn(p,q,d):
    a,b=sign(p),sign(q)*sign(d)
    if not b:return a
    if not a or a==b:return b
    return a*sign(p*p-q*q*d)

def compare(a,b):
    # A=u+v sqrt(d), B=w sqrt(e). Only square opposite signs.
    u,v,d,w,e=a[0]-b[0],a[1],a[2],-b[1],b[2]
    x,y=sgn(u,v,d),sign(w)*sign(e)
    if not x:return y
    if not y or x==y:return x
    return x*sgn(u*u+v*v*d-w*w*e,2*u*v,d)

def cell(t,n=80,atomic=False):
    if not keys(t,"levo","desno","zaprtoLevo","zaprtoDesno") or type(t["zaprtoLevo"]) is not bool or type(t["zaprtoDesno"]) is not bool:
        raise ValueError("cell")
    l=None if t["levo"] is None else radical(t["levo"],n)
    h=None if t["desno"] is None else radical(t["desno"],n)
    lc,hc=t["zaprtoLevo"],t["zaprtoDesno"]
    if l is None and lc or h is None and hc:raise ValueError("closed infinity")
    order=compare(l,h) if l is not None and h is not None else -1
    if order>0 or order==0 and not(lc and hc):raise ValueError("empty/reversed")
    if atomic and order!=0 and (lc or hc):raise ValueError("not partition cell")
    return l,h,lc,hc

def same_cell(a,b):
    return a[2:]==b[2:] and all((x is None and y is None) or (x is not None and y is not None and compare(x,y)==0) for x,y in zip(a[:2],b[:2]))

def intersects(a,b):
    # A ends before B starts, including open boundary.
    def before(x,y):
        if x[1] is None or y[0] is None:return False
        c=compare(x[1],y[0])
        return c<0 or c==0 and not(x[3] and y[2])
    return not(before(a,b) or before(b,a))

def contains_cell(outer,inner):
    l,h,lc,hc=outer
    a,b,ac,bc=inner
    left=l is None or a is not None and (compare(l,a)<0 or compare(l,a)==0 and (lc or not ac))
    right=h is None or b is not None and (compare(h,b)>0 or compare(h,b)==0 and (hc or not bc))
    return left and right

def interval_evidence(p,req):
    missing=[cell(t,atomic=True) for t in p["manjka"]]
    extra=[cell(t,atomic=True) for t in p["dodatne"]]
    forbidden=[cell(t,atomic=True) for t in p.get("nedovoljene",[])]
    proposed=[cell(t,18) for t in req["intervali"]]
    all_cells=missing+extra
    if len(all_cells)>p["celic"] or any(intersects(a,b) for i,a in enumerate(all_cells) for b in all_cells[i+1:]):return False
    if any(not any(same_cell(a,b) for b in extra) for a in forbidden):return False
    if any(same_cell(a,b) for i,a in enumerate(forbidden) for b in forbidden[i+1:]):return False
    # The engine partitions at every proposed endpoint. A reported extra
    # cell must lie in a proposed interval; missing cells cannot meet one.
    if any(not any(contains_cell(b,a) for b in proposed) for a in extra):return False
    if any(intersects(a,b) for a in missing for b in proposed):return False
    holes=[radical(t) for t in p.get("izpeljaneIzlocitve",[])]
    if any(compare(a,b)==0 for i,a in enumerate(holes) for b in holes[i+1:]):return False
    # Any explicitly excluded point present in the proposal must be reported
    # as a forbidden singleton, never as a missing solution.
    for h in holes:
        singleton=(h,h,True,True)
        if any(intersects(singleton,c) for c in missing):return False
        if any(contains_cell(c,singleton) for c in proposed) and not any(same_cell(singleton,c) for c in forbidden):return False
    return True

def domain(v):
    if v=="R":return True
    return keys(v,"levo","desno") and all(x is None or rat(x) for x in v.values()) and (v["levo"] is None or v["desno"] is None or F(v["levo"])<F(v["desno"]))

def valid_core(req):
    try:
        if not keys(req,"verzija","vrsta","vhod") or type(req["verzija"]) is not int or req["verzija"]!=1:return False
        r,x=req["vrsta"],req["vhod"]
        if r=="racun":return ast(x,relation=True,budget=[64],ops={"add","sub","mul","div","pow","log","neg","abs","sqrt"}) and x["op"]=="eq"
        if r=="kvadratne_resitve":
            return keys(x,"a","b","c","obmocje","resitve") and x["obmocje"]=="R" and all(rat(x[k]) for k in ("a","b","c")) and keys(x["resitve"],"tip","kandidati") and x["resitve"]["tip"] in ("vse","koncna") and arr(x["resitve"]["kandidati"],lambda t:radical(t,18) is not None,16) and (x["resitve"]["tip"]!="vse" or not x["resitve"]["kandidati"])
        if r in ("trig_periodicno","trig_interval"):
            common=("funkcija","a","b","vrednost","enota","obmocje")
            if not keys(x,*common,"veje" if r=="trig_periodicno" else "resitve"):return False
            if x["funkcija"] not in ("sin","cos","tan") or x["enota"] not in ("pi","stopinje") or not all(rat(x[k],12) for k in ("a","b")) or not F(x["a"]):return False
            special=("-sqrt2/2","sqrt2/2","-sqrt3/2","sqrt3/2") if x["funkcija"]!="tan" else ("sqrt3","-sqrt3","sqrt3/3","-sqrt3/3")
            if not (rat(x["vrednost"],12) or x["vrednost"] in special):return False
            if r=="trig_periodicno":return x["obmocje"]=="R" and arr(x["veje"],lambda v:keys(v,"zacetek","perioda") and rat(v["zacetek"],12) and rat(v["perioda"],12) and F(v["perioda"])>0,16)
            o=x["obmocje"]
            # The existing finite-trig contract allows an empty open equal-endpoint domain.
            return keys(o,"levo","desno","zaprtoLevo","zaprtoDesno") and all(rat(o[k],12) for k in ("levo","desno")) and F(o["levo"])<=F(o["desno"]) and type(o["zaprtoLevo"]) is bool and type(o["zaprtoDesno"]) is bool and arr(x["resitve"],lambda v:rat(v,12),256)
        if type(x) is not dict or not name(x.get("neznanka")):return False
        v=x["neznanka"]
        if r=="afini_korak":
            return keys(x,"prej","potem","neznanka","obmocje") and x["obmocje"]=="R" and all(ast(x[k],(v,),True,ops={"add","sub","mul","div","neg"}) for k in ("prej","potem"))
        if r=="intervali":
            return keys(x,"trditev","neznanka","obmocje","intervali") and x["obmocje"]=="R" and ast(x["trditev"],(v,),True) and arr(x["intervali"],lambda t:cell(t,18) is not None,16)
        if r=="identiteta":
            return keys(x,"izraz","odgovor","neznanka","obmocje") and x["obmocje"]=="R" and all(ast(x[k],(v,)) for k in ("izraz","odgovor"))
        if r=="analiza":
            kind=x.get("vrsta")
            if kind not in ("odvod","primitivna","doloceni","druzina"):return False
            common=("vrsta","izraz","odgovor","neznanka","obmocje")
            extra=("meji",) if kind=="doloceni" else ("parameter",) if kind=="druzina" else ()
            if not keys(x,*common,*extra) or not domain(x["obmocje"]) or not ast(x["izraz"],(v,)):return False
            variables=(v,)
            if kind=="doloceni":
                if x["obmocje"]!="R" or not keys(x["meji"],"spodnja","zgornja") or not all(rat(b) for b in x["meji"].values()):return False
            if kind=="druzina":
                p=x["parameter"]
                if not keys(p,"ime","obmocje") or p["obmocje"]!="R" or type(p["ime"]) is not str or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]{0,15}",p["ime"]) or p["ime"]==v:return False
                variables+=(p["ime"],)
            return ast(x["odgovor"],variables)
        return False
    except (ValueError,TypeError,KeyError,OverflowError,RecursionError):return False

def bounded(q):
    # Same 80-character rational operand bound as the JS analytic engine.
    if len(str(q))>80:raise ValueError("rational budget")
    return q

def polynomial(t,x,degree=16,budget=None):
    if budget is None:budget=[128]
    budget[0]-=1
    if budget[0]<0:raise ValueError("nodes")
    def trim(p):
        while len(p)>1 and not p[-1]:p.pop()
        return p
    def add(a,b,sg=1):return trim([bounded((a[i] if i<len(a) else F(0))+sg*(b[i] if i<len(b) else F(0))) for i in range(max(len(a),len(b)))])
    def mul(a,b):
        if len(a)+len(b)-2>degree:raise ValueError("degree")
        p=[F(0)]*(len(a)+len(b)-1)
        for i,u in enumerate(a):
            for j,v in enumerate(b):p[i+j]=bounded(p[i+j]+bounded(u*v))
        return trim(p)
    o=t["op"]
    if o=="rat":return [F(t["vrednost"])]
    if o=="var" and t["ime"]==x:return [F(0),F(1)]
    a=polynomial(t["args"][0],x,degree,budget)
    if o=="neg":return [-u for u in a]
    if o=="pow":
        e=t["args"][1]
        if e.get("op")!="rat" or not re.fullmatch(r"(?:[0-9]|1[0-6])",e["vrednost"]):raise ValueError("power")
        n=int(e["vrednost"])
        if n==0 and (len(a)!=1 or not a[0]):raise ValueError("domain")
        p=[F(1)]
        for _ in range(n):p=mul(p,a)
        return p
    if o not in ("add","sub","mul","div"):raise ValueError("polynomial")
    b=polynomial(t["args"][1],x,degree,budget)
    if o=="add":return add(a,b)
    if o=="sub":return add(a,b,-1)
    if o=="mul":return mul(a,b)
    if len(b)!=1 or not b[0]:raise ValueError("division")
    return [bounded(u/b[0]) for u in a]

def integral_evidence(p,req,d):
    f=polynomial(req["izraz"],req["neznanka"])
    g=polynomial(req["odgovor"],req["neznanka"])
    if len(g)!=1:return False
    lo,hi=F(req["meji"]["spodnja"]),F(req["meji"]["zgornja"])
    primitive=[F(0)]+[bounded(c/(i+1)) for i,c in enumerate(f)]
    def val(x):
        y=F(0)
        for c in reversed(primitive):y=bounded(bounded(y*x)+c)
        return y
    actual=bounded(val(hi)-val(lo))
    delta=actual-g[0]
    return F(p["vrednost"])==actual and F(p["razlikaKoeficientov"][0])==delta and d==("drzi" if not delta else "ne_drzi")

def family_shape(t,param):
    """Match exactly the supported JS family grammar, not mere occurrence."""
    def variable(a):
        return keys(a,"op","ime") and a["op"]=="var" and a["ime"]==param
    def contains(a):
        return variable(a) or any(contains(b) for b in a.get("args",[]))
    if variable(t):return {"op":"rat","vrednost":"0"},True
    if t["op"] in ("add","sub"):
        a,b=t["args"]
        if variable(b) and not contains(a):return a,True
        if variable(a) and not contains(b):
            return ({"op":"neg","args":[b]} if t["op"]=="sub" else b),True
    if contains(t):raise ValueError("unsupported family shape")
    return t,False

def polynomial_analysis_evidence(req,answer,kind):
    # Independent bounded replay for the already supported polynomial class.
    # None means the replay is outside its domain/budget, not a false claim.
    try:
        f=polynomial(req["izraz"],req["neznanka"])
        g=polynomial(answer,req["neznanka"])
        def deriv(p):
            return [bounded(i*v) for i,v in enumerate(p) if i] or [F(0)]
        a,b=(deriv(f),g) if kind=="odvod" else (f,deriv(g))
        while len(a)>1 and not a[-1]:a.pop()
        while len(b)>1 and not b[-1]:b.pop()
        return a==b
    except (ValueError,TypeError,KeyError,IndexError,OverflowError,ZeroDivisionError,RecursionError):
        return None

def polynomial_identity_evidence(terms,req):
    """Only replay the existing exact polynomial sub-class of identities."""
    try:
        f=polynomial(req["izraz"],req["neznanka"])
        g=polynomial(req["odgovor"],req["neznanka"])
        delta={i:v for i in range(max(len(f),len(g))) if (v:=bounded((f[i] if i<len(f) else F(0))-(g[i] if i<len(g) else F(0))))}
    except (ValueError,TypeError,KeyError,IndexError,OverflowError,ZeroDivisionError,RecursionError):
        # The trusted exponential-trig engine can support non-polynomial forms.
        return True
    if any(F(t["a"]) or F(t["b"]) or F(t["v"]) for t in terms):return False
    return {t["n"]:F(t["u"]) for t in terms}==delta

def family_evidence(p,req,d):
    base,free=family_shape(req["odgovor"],req["parameter"]["ime"])
    valid=p["primitivnaPravilna"]
    replay=polynomial_analysis_evidence(req,base,"primitivna")
    if replay is not None and replay!=valid:return False
    if replay is None and "polinomski" in p["motorji"]:return False
    full=valid and free
    reason="napacna_primitivna" if not valid else "manjka_poljubna_konstanta" if not free else "poljubna_realna_konstanta"
    return p["popolnostDruzine"]==("vse" if full else "nepopolna") and p["razlog"]==reason and d==("drzi" if full else "ne_drzi")

def affine_normal(t,x):
    a=polynomial(t["args"][0],x,1)
    b=polynomial(t["args"][1],x,1)
    A=(a[1] if len(a)>1 else F(0))-(b[1] if len(b)>1 else F(0))
    B=a[0]-b[0];o=t["op"]
    if not A:return {"tip":"vse" if holds(o,B,0) else "prazna"}
    if A<0:o={"lt":"gt","le":"ge","gt":"lt","ge":"le","eq":"eq","ne":"ne"}[o]
    return {"tip":o,"meja":str(bounded(-B/A))}

def holds(op,x,y):
    return {"eq":x==y,"ne":x!=y,"lt":x<y,"le":x<=y,"gt":x>y,"ge":x>=y}[op]

def member(r,x):
    return r["tip"]=="vse" or r["tip"]!="prazna" and holds(r["tip"],x,F(r["meja"]))

def same_rel(a,b):
    return a["tip"]==b["tip"] and ("meja" not in a and "meja" not in b or "meja" in a and "meja" in b and F(a["meja"])==F(b["meja"]))

def affine_evidence(p,req,d):
    a,b=p["prej"],p["potem"]
    if not same_rel(a,affine_normal(req["prej"],req["neznanka"])) or not same_rel(b,affine_normal(req["potem"],req["neznanka"])):return False
    limits=sorted({F(r["meja"]) for r in (a,b) if "meja" in r})
    reps=[F(0)] if not limits else [limits[0]-1,*limits,limits[-1]+1]+[(x+y)/2 for x,y in zip(limits,limits[1:])]
    lost=any(member(a,x) and not member(b,x) for x in reps)
    added=any(member(b,x) and not member(a,x) for x in reps)
    u,v=p["izgubljena"],p["dodatna"]
    if lost!=(u is not None) or added!=(v is not None):return False
    if lost and not(member(a,F(u)) and not member(b,F(u))):return False
    if added and not(member(b,F(v)) and not member(a,F(v))):return False
    return p["razmerje"]==("neprimerljivi" if lost and added else "zozitev" if lost else "razsiritev" if added else "enaki") and d==("drzi" if not(lost or added) else "ne_drzi")

def valid_pv(t):
    required={"id","besedilo","zapis","vrsta","predpostavke","obmocje","enote","prejsnji","pravilo","dokazi","dokaz"}
    if type(t) is not dict or not required<=set(t) or set(t)-required-{"izid"}:return False
    if not all(type(t[k]) is str for k in ("id","besedilo","zapis","vrsta","obmocje","enote","pravilo")) or not all(t[k].strip() for k in ("id","besedilo","zapis")):return False
    if t["vrsta"] not in ("racun","vrednost","identiteta","enacba","neenacba","korak","odvod","integral"):return False
    if t["predpostavke"]!=[] or t["obmocje"]!="" or t["enote"]!="" or t["prejsnji"] is not None or type(t["dokazi"]) is not list:return False
    return True

_PHASES={"sin":{"0":["0","1"],"1":["1/2"],"-1":["3/2"],"1/2":["1/6","5/6"],"-1/2":["7/6","11/6"],"sqrt2/2":["1/4","3/4"],"-sqrt2/2":["5/4","7/4"],"sqrt3/2":["1/3","2/3"],"-sqrt3/2":["4/3","5/3"]},"cos":{"0":["1/2","3/2"],"1":["0"],"-1":["1"],"1/2":["1/3","5/3"],"-1/2":["2/3","4/3"],"sqrt2/2":["1/4","7/4"],"-sqrt2/2":["3/4","5/4"],"sqrt3/2":["1/6","11/6"],"-sqrt3/2":["5/6","7/6"]},"tan":{"0":["0"],"1":["1/4"],"-1":["3/4"],"sqrt3":["1/3"],"-sqrt3":["2/3"],"sqrt3/3":["1/6"],"-sqrt3/3":["5/6"]}}
def trig_evidence(route,p,req):
    f=req["funkcija"];v=req["vrednost"]
    if rat(v,12):v=str(F(v))
    phases=_PHASES[f].get(v)
    if phases is None:
        if f!="tan" and rat(v,12) and abs(F(v))>1:phases=[]
        else:return False
    unit=F(1 if req["enota"]=="pi" else 180)
    a,b=F(req["a"]),F(req["b"])
    period=F(1 if f=="tan" else 2)*unit
    def expected(x):return any(((a*x+b-F(z)*unit)/period).denominator==1 for z in phases)
    if route=="trig_periodicno":
        def proposed(x):return any(((x-F(t["zacetek"]))/F(t["perioda"])).denominator==1 for t in req["veje"])
        # No early success on an empty lattice: the zero-count case has
        # neither missing nor extra witnesses. Nonempty proposals for an
        # impossible equation must still be checked on the actual grid.
        if not 0<=p["ostanki"]<=8192:return False
        if not phases and not req["veje"]:
            return p["ostanki"]==0 and p["manjka"] is None and p["dodatna"] is None
        if p["ostanki"]==0:return False
        from math import lcm
        want=[((F(z)*unit-b)/a/unit,period/abs(a)/unit) for z in phases]
        got=[(F(t["zacetek"])/unit,F(t["perioda"])/unit) for t in req["veje"]]
        scale=1
        for s,q in want+got:
            scale=lcm(scale,s.denominator,q.denominator)
            if scale>10**12:return False
        w=[(int(s*scale),int(q*scale)) for s,q in want]
        g=[(int(s*scale),int(q*scale)) for s,q in got]
        length=1
        for s,q in w+g:
            length=lcm(length,q)
            if length>10**15:return False
        count=sum(length//q for s,q in w+g)
        if count>8192 or p["ostanki"]!=count:return False
        def union(items):return {i for s,q in items for i in range(s%q,length,q)}
        ws,gs=union(w),union(g)
        if (p["manjka"] is None)!=(not(ws-gs)) or (p["dodatna"] is None)!=(not(gs-ws)):return False
        m,e=p["manjka"],p["dodatna"]
        return (m is None or expected(F(m)) and not proposed(F(m))) and (e is None or proposed(F(e)) and not expected(F(e)))
    o=req["obmocje"];l,h=F(o["levo"]),F(o["desno"])
    def inside(x):return (x>l or x==l and o["zaprtoLevo"]) and (x<h or x==h and o["zaprtoDesno"])
    proposed={F(t) for t in req["resitve"]}
    m,e,z=([F(t) for t in p[k]] for k in ("manjka","dodatne","zunajObmocja"))
    if any(len(set(xs))!=len(xs) for xs in (m,e,z)):return False
    if any(not expected(x) or not inside(x) or x in proposed for x in m):return False
    if set(e)!={x for x in proposed if not inside(x) or not expected(x)} or set(z)!={x for x in proposed if not inside(x)}:return False
    # Count exact points using integer lattice bounds; no enumeration.
    step=period/abs(a)
    from math import floor,ceil
    total=0
    for z0 in phases:
        origin=(F(z0)*unit-b)/a
        low,high=(l-origin)/step,(h-origin)/step
        first=ceil(low) if o["zaprtoLevo"] else floor(low)+1
        last=floor(high) if o["zaprtoDesno"] else ceil(high)-1
        total+=max(0,last-first+1)
    # The producer abstains when the exact finite set exceeds 4096.
    return total<=4096 and p["steviloResitev"]==total and len(m)==total-(len(proposed)-len(e))

def arithmetic_value(t):
    from math import isqrt
    o=t["op"]
    if o=="rat":return F(t["vrednost"])
    a=arithmetic_value(t["args"][0])
    if o=="neg":return -a
    if o=="abs":return abs(a)
    if o=="sqrt":
        n,d=isqrt(a.numerator),isqrt(a.denominator)
        if n*n!=a.numerator or d*d!=a.denominator:raise ValueError("nonrational root")
        return F(n,d)
    b=arithmetic_value(t["args"][1])
    if o=="eq":return a==b
    if o=="add":q=a+b
    elif o=="sub":q=a-b
    elif o=="mul":q=a*b
    elif o=="div":q=a/b
    elif o=="pow":
        if b.denominator!=1 or abs(b)>64 or not a and b<=0:raise ValueError("power")
        # A maximum of 5121 digits per primitive; do not extend prior work limits.
        if max(a.numerator.bit_length(),a.denominator.bit_length())*abs(b.numerator)>17000:raise ValueError("power budget")
        q=a**b.numerator
    elif o=="log":
        if a<=0 or a==1 or b<=0:raise ValueError("log")
        for i in range(-12,13):
            if a**i==b:return F(i)
        raise ValueError("log")
    else:raise ValueError("operation")
    if max(q.numerator.bit_length(),q.denominator.bit_length())>17000:raise ValueError("result budget")
    return q

def quadratic_evidence(p,req):
    a,b,c=(F(req[k]) for k in ("a","b","c"))
    disc=b*b-4*a*c
    expected=("vse" if not c else "prazna") if not a and not b else "ena" if not a else "dve" if disc>0 else "ena" if disc==0 else "prazna"
    if p["pricakovano"]!=expected:return False
    r=req["resitve"]
    if r["tip"]=="vse":
        return not(p["manjka"] or p["dodatne"] or p["podvojene"]) and p["trditev_vse_napacna"]==(expected!="vse")
    if p["trditev_vse_napacna"]:return False
    extra=[];dup=[];seen=set()
    for i,t in enumerate(r["kandidati"]):
        u,v,w=radical(t,18)
        if sgn(a*(u*u+v*v*w)+b*u+c,v*(2*a*u+b),w):
            extra.append(i);continue
        if expected=="vse":continue
        side=1 if expected=="ena" else sgn(u+b/(2*a),v,w)
        if side in seen:dup.append(i)
        seen.add(side)
    missing=["vse_realne"] if expected=="vse" else ["edina"] if expected=="ena" and 1 not in seen else [label for side,label in ((-1,"levo_od_temena"),(1,"desno_od_temena")) if side not in seen] if expected=="dve" else []
    return p["manjka"]==missing and p["dodatne"]==extra and p["podvojene"]==dup

def sturm_evidence(p,req):
    t=req["trditev"]
    if t["op"]!="eq":return False
    x=req["neznanka"];a=polynomial(t["args"][0],x);b=polynomial(t["args"][1],x)
    f=[(a[i] if i<len(a) else F(0))-(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b)))]
    while len(f)>1 and f[-1]==0:f.pop()
    if not 4<=len(f)<=17 or p["steviloRazlicnihRealnihNicel"]>len(f)-1:return False
    points=set()
    for i in req["intervali"]:
        l,h,lc,hc=cell(i,18)
        if l is None or h is None or not(lc and hc) or compare(l,h) or l[1] or l[2] or h[1] or h[2]:return False
        points.add(l[0])
    def ev(x):
        y=F(0)
        for q in reversed(f):y=bounded(bounded(y*x)+q)
        return y
    actual_extra={q for q in points if ev(q)!=0}
    reported=[F(q) for q in p["dodatne"]]
    return p["steviloPredlaganih"]==len(points) and len(reported)==len(set(reported)) and set(reported)==actual_extra and p["steviloRazlicnihRealnihNicel"]>=len(points)-len(actual_extra)
