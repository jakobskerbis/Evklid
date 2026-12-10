# Naključne eksponentne enačbe z zamenjavo, sistemi in dvojne neenačbe z množico rešitev iz SymPy (neodvisno od jedra)
# za test/fixtures/preverjanje/jedro-sistemi-sympy.json. Uporaba: python3 -I scripts/preverjanje/generiraj-jedro-sistemi.py <seme> <število>
# Nabor 9. 12. 2026: seme 7, 120 nalog.
import random, json, sys
from sympy import symbols, solveset, S, Intersection
from sympy.parsing.sympy_parser import parse_expr, standard_transformations, implicit_multiplication_application, convert_xor
x = symbols('x', real=True)
T = standard_transformations + (implicit_multiplication_application, convert_xor)
random.seed(int(sys.argv[1]))
def P(s): return parse_expr(s, transformations=T, local_dict={'x': x})
out=[]
R=['=','<','>','<=','>=']
def mk(e, r):
    from sympy import Eq, Lt, Gt, Le, Ge
    return {'=':Eq,'<':Lt,'>':Gt,'<=':Le,'>=':Ge}[r](e, 0)
def ss(s):
    # set to claim text
    from sympy import Interval, FiniteSet, Union, EmptySet
    parts=[]
    def b(v): return str(v).replace('**','^').replace('sqrt','sqrt')
    if s is S.EmptySet: return None
    items = s.args if isinstance(s, Union) else [s]
    for it in items:
        if isinstance(it, FiniteSet):
            for v in it: parts.append(f"x = {b(v)}")
        elif isinstance(it, Interval):
            l, r = it.start, it.end
            if l == -S.Infinity and r == S.Infinity: parts.append("x ∈ ℝ"); continue
            if l == -S.Infinity: parts.append(f"x {'<=' if not it.right_open else '<'} {b(r)}")
            elif r == S.Infinity: parts.append(f"x {'>=' if not it.left_open else '>'} {b(l)}")
            else: parts.append(f"{b(l)} {'<=' if not it.left_open else '<'} x {'<=' if not it.right_open else '<'} {b(r)}")
        else: return None
    return " ali ".join(parts)
n=0
while n < int(sys.argv[2]):
    k = random.choice(['exp','sis','dvojna'])
    if k=='exp':
        g = random.choice([2,3,5]); a,b = random.choice([(1,2),(1,3),(2,1),(1,1)]); 
        r1, r2 = random.sample([-2,-1,0,1,2], 2)
        from sympy import Rational; c1, c2 = Rational(g)**r1, Rational(g)**r2
        # t^2 - (c1+c2) t + c1 c2 with t = g^x ; written with g^(2x) or (g^2)^x
        sq = random.choice([f"{g*g}^x", f"{g}^(2x)"])
        rr = random.choice(R)
        L = f"{sq} - ({c1+c2})*{g}^x + ({c1*c2})"
        naloga = f"{L} {rr} 0"
        e = P(L.replace('^','**'))
        sol = solveset(mk(e, rr), x, S.Reals)
    else:
        def lin(): return f"{random.choice([1,2,-1,3])}x + {random.randint(-5,5)}"
        def quad(): 
            p,q = random.randint(-4,4), random.randint(-4,4); return f"(x - ({p}))*(x - ({q}))"
        if k=='sis':
            A = random.choice([lin(), quad()]); B = random.choice([lin(), quad()])
            ra, rb = random.choice(R[1:]), random.choice(R[1:])
            naloga = f"{A} {ra} 0; {B} {rb} 0"
            sol = Intersection(solveset(mk(P(A), ra), x, S.Reals), solveset(mk(P(B), rb), x, S.Reals))
        else:
            A = random.choice([lin(), quad()]); lo = random.randint(-6,0); hi = lo + random.randint(1,8)
            r1, r2 = random.choice(['<','<=']), random.choice(['<','<='])
            naloga = f"{lo} {r1} {A} {r2} {hi}"
            sol = Intersection(solveset(mk(P(A)-lo, '>' if r1=='<' else '>='), x, S.Reals), solveset(mk(P(A)-hi, r2), x, S.Reals))
    c = ss(sol)
    if c is None: continue
    out.append({'naloga': naloga, 'claim': c, 'e':'enako', 'k':k})
    n+=1
print(json.dumps(out, ensure_ascii=False))
