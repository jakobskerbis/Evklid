# Naključne enačbe in neenačbe z mnozico rešitev iz SymPy solveset (neodvisno od jedra) za test/fixtures/preverjanje/jedro-resi-sympy.json.
# Uporaba: python3 -I scripts/preverjanje/generiraj-jedro-resi.py <seme> <število nalog> [adv]  (adv = težje družine)
# Pozor: solveset ne upošteva šolskega območja pri odstranljivih luknjah in 2·ln(u) = ln(v). Družini »hole« in »logmix«
# (samo z adv) zato dajeta napačne pričakovane izide: v nabor jih ne dodaj, oziroma jih izloči ročno, kot pri 9. 12. 2026.
import random, json, sys
from sympy import symbols, solveset, S, Interval, FiniteSet, Union, sqrt, log, Abs, Rational, sympify, Eq, Lt, Le, Gt, Ge, EmptySet
from sympy.parsing.sympy_parser import parse_expr, standard_transformations, implicit_multiplication_application, convert_xor
x = symbols('x', real=True)
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
T = standard_transformations + (implicit_multiplication_application, convert_xor)
def P(s):
    s = s.replace('lg(', 'log10(')
    import re
    s = re.sub(r'log_(\d+)\(', r'logb\1(', s)
    loc = {'x': x, 'log10': lambda u: log(u, 10), 'ln': log, 'Abs': Abs, 'sqrt': sqrt}
    for b in range(2, 11): loc['logb%d' % b] = (lambda b: (lambda u: log(u, b)))(b)
    return parse_expr(s, local_dict=loc, transformations=T)
ADV = ['surd','hole','abs2','logmix','ratq','sqrtq']
def ri(a=-5, b=5): return random.randint(a, b)
def lin():
    a = random.choice([1,1,2,3,-1,-2]); b = ri()
    return f"{a}x + {b}".replace("+ -", "- ").replace("1x", "x").replace("-x","-x")
def task():
    k = random.choice(ADV if len(sys.argv) > 3 else ['poly','rat','abs','sqrt','log','exp','poly3'])
    rel = random.choice(['=','=','<','>','<=','>='])
    if k == 'poly':
        r1, r2 = ri(), ri(); a = random.choice([1,-1,2])
        L = f"{a}(x - {r1})(x - {r2})".replace("- -","+ "); R = str(ri(-2,2))
    elif k == 'poly3':
        r = [ri(-3,3) for _ in range(3)]
        L = "(x - %d)(x - %d)(x - %d)" % tuple(r); L = L.replace("- -","+ "); R = "0"
    elif k == 'rat':
        L = f"({lin()})/({lin()})"; R = random.choice(["0", "1", "2", f"({lin()})/({lin()})"])
    elif k == 'abs':
        L = f"Abs({lin()})"; R = random.choice([str(ri(-1,6)), lin()])
    elif k == 'sqrt':
        L = f"sqrt({lin()})"; R = random.choice([str(ri(-1,5)), lin()])
    elif k == 'log':
        b = random.choice(['lg','log_2','log_3'])
        L = f"{b}({lin()})" + random.choice(["", f" + {b}({lin()})", f" - {b}({lin()})"]); R = str(ri(-1,2))
    elif k == 'surd':
        L = f"x^2 + {ri()}x + {ri()}".replace("+ -","- "); R = str(ri(-2,2))
    elif k == 'hole':
        a, b = ri(), ri(); L = f"(x - {a})(x - {b})/(x - {a})".replace("- -","+ "); R = str(ri(-3,3))
    elif k == 'abs2':
        L = f"Abs({lin()}) + Abs({lin()})"; R = str(ri(0,9))
    elif k == 'logmix':
        b = random.choice(['lg','log_2','ln']); L = f"2{b}({lin()})"; R = f"{b}({lin()})"
    elif k == 'ratq':
        L = f"({lin()})({lin()})/({lin()})"; R = lin()
    elif k == 'sqrtq':
        L = f"sqrt(x^2 + {ri()}x + {ri()})".replace("+ -","- "); R = lin()
    else:
        g = random.choice([2,3]); c = random.choice([g, g*g, g**3, 1])
        L = f"{random.choice([g, g*g])}^({lin()})"; R = random.choice([str(c), f"{g}^({lin()})", f"{Rational(1,g)}"])
    return f"{L} {rel} {R}", L, R, rel
def truth(L, R, rel):
    l, r = P(L), P(R)
    rel_ = {'=': Eq, '<': Lt, '>': Gt, '<=': Le, '>=': Ge}[rel]
    s = solveset(rel_(l, r), x, S.Reals)
    # domain: solveset handles domains of log/sqrt; filter rational holes explicitly
    return s
def fmt(v):
    v = sympify(v)
    s = str(v).replace("**", "^")
    return s
def claim_of(s):
    parts = []
    pieces = s.args if isinstance(s, Union) else [s]
    for p in pieces:
        if isinstance(p, FiniteSet):
            for v in p: parts.append(f"x = {fmt(v)}")
        elif isinstance(p, Interval):
            a, b = p.start, p.end
            if a == S.NegativeInfinity and b == S.Infinity: return None
            if a == S.NegativeInfinity: parts.append(f"x {'<' if p.right_open else '<='} {fmt(b)}")
            elif b == S.Infinity: parts.append(f"x {'>' if p.left_open else '>='} {fmt(a)}")
            else: parts.append(f"{fmt(a)} {'<' if p.left_open else '<='} x {'<' if p.right_open else '<='} {fmt(b)}")
        else: return None
    return " ali ".join(parts) if parts else None
def setof(c):
    s = EmptySet
    for part in c.split(" ali "):
        import re
        m = re.match(r"^x = (.+)$", part)
        if m: s = s | FiniteSet(P(m.group(1))); continue
        m = re.match(r"^x (<=|<|>=|>) (.+)$", part)
        if m:
            v = P(m.group(2)); o = m.group(1)
            s = s | {'<': Interval.open(-S.Infinity, v), '<=': Interval(-S.Infinity, v), '>': Interval.open(v, S.Infinity), '>=': Interval(v, S.Infinity)}[o]; continue
        m = re.match(r"^(.+) (<=|<) x (<=|<) (.+)$", part)
        a, b = P(m.group(1)), P(m.group(4))
        s = s | Interval(a, b, m.group(2) == '<', m.group(3) == '<')
    return s
out = []
n = 0
N = int(sys.argv[2]) if len(sys.argv) > 2 else 300
while n < N:
    t, L, R, rel = task()
    try:
        s = truth(L, R, rel)
    except Exception: continue
    if not isinstance(s, (Union, FiniteSet, Interval)) and s != EmptySet: continue
    if s == EmptySet: continue
    c = claim_of(s)
    if not c: continue
    claims = [c]
    ps = c.split(" ali ")
    if len(ps) > 1: claims.append(" ali ".join(ps[:-1]))
    claims.append(c + f" ali x = {ri(-9,9)}")
    claims.append(c.replace("<=", "<") if "<=" in c else c.replace("<", "<=", 1))
    for cl in claims:
        try:
            cs = setof(cl)
            if cs == s: e = "enako"
            elif cs.is_subset(s): e = "manjka"
            elif s.is_subset(cs): e = "odvec"
            else: e = "oboje"
        except Exception: continue
        out.append({"naloga": t, "claim": cl, "e": e})
    n += 1
print(json.dumps(out))
