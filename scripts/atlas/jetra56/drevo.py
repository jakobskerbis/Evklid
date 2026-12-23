"""Jetra 56, korak 2: žilna drevesa in žolčna izvodila v delovnem okviru (ravnina prereza z = 0). Dve različici: »p« (prerez: veje ležijo na rezni
ploskvi) in »c« (celota: prostorska). Glavne veje so vpisane po anatomiji (portalne po segmentih, tri jetrne vene med njimi), drobne rastejo hkrati
iz obeh dreves in tekmujejo za tkivo (kolonizacija prostora): portalne in jetrne veje se zato prepletajo in se nikoli ne križajo. Arterija in
izvodilo spremljata portalno vejo (triada). Raba: python drevo.py <mapa> → drevo.pkl, drevo.png; preverba: preveri.py"""
import sys, pickle, numpy as np
from scipy.ndimage import gaussian_filter1d as g1, maximum_filter1d
from scipy.spatial import cKDTree
from orodja import *
from telo import GB, noter, ZOLCNIK, RZOL

# ---- zunaj jeter (skupno obema različicama): točke, polmeri
PV = ([(6, -64, -22), (4, -46, -16), (1, -26, -9), (-2, -10, -4), (-4, 1, -1.2)], [6.6, 6.6, 6.7, 6.9, 6.2])
CBD = ([(-6, 13, 4.0), (-7, 7, 7.6), (-9, -4, 9.0), (-10.5, -16, 5.2), (-10.5, -29, -1.2), (-9.5, -46, -11), (-7.5, -64, -20)], [1.8, 2.2, 2.5, 2.6, 2.8, 3.1, 3.0])
CIST = ([(-19.6, -10.6, -.2), (-18.6, -7.2, -.2), (-16.4, -6.2, -.1), (-15.0, -9.2, .2), (-15.8, -16, .6), (-15.2, -23, -.2), (-13.6, -29, -1.8), (-10.4, -35, -4.4)], [2.4, 1.95, 1.75, 1.7, 1.7, 1.7, 1.7, 1.8])
AH = ([(14, -64, -21), (12.6, -46, -12), (10.2, -28, -4), (7.4, -16, 2.2)], [2.5, 2.45, 2.4, 2.3])
RHA = ([(8.8, -21, .6), (5.2, -14.5, 4.4), (-1, -9.5, 5.6), (-8, -5, 4.6), (-14, -.5, 2.0)], [1.95, 1.9, 1.9, 1.9, 1.88])  # desna jetrna arterija: pred portalno veno, za skupnim jetrnim vodom
ACIST_P = ([(-12.6, -1.4, 2.8), (-17, -2.7, 2.8), (-21.6, -5.8, 1.6), (-24.2, -10.8, .1), (-26.8, -16, -1.2)], [.95, .9, .85, .8, .6])  # prerez: ob robu stene žolčnika
ACIST = ([(-12.6, -1.4, 2.8), (-16.6, -2.6, 1.0), (-20.4, -4.6, -2.2), (-22.0, -9.5, -4.2), (-22.6, -15, -5.2)], [.95, .9, .85, .8, .7])  # za vratom žolčnika na prosto (spodnjo) stran
# ---- prerez: glavne veje v ravnini (ime: starš, točke x y, polmeri)
P_PV = {"D": (None, [(-4, 1), (-14, 8), (-27, 12)], [5.2, 4.5, 3.9]), "L": (None, [(-4, 1), (3.5, 8.5), (11, 17), (17.5, 22.5), (22.5, 21)], [5.0, 4.2, 3.7, 3.3, 2.6]), "L3": ("L", [(22.5, 21), (25.8, 16), (27.3, 10.5), (27, 5.5)], [2.2, 1.6, 1.0, .6]),
        "D8": ("D", [(-27, 12), (-35, 21), (-41, 33), (-43, 47), (-41, 60)], [3.2, 2.7, 1.9, 1.0, .62]), "D8b": ("D8", [(-37, 25), (-46, 29), (-53, 38), (-55, 46)], [1.7, 1.2, .85, .62]), "D5": ("D", [(-23, 11), (-33, 6), (-42, -5), (-49, -20), (-56, -37), (-61, -54)], [2.9, 2.6, 2.2, 1.75, 1.0, .62]), "D5b": ("D5", [(-46, -14), (-54, -20), (-62, -31)], [1.5, 1.0, .62]),
        "D7": ("D", [(-27, 12), (-44, 12.5), (-61, 14.5), (-78, 18), (-91, 27), (-98, 39)], [3.1, 2.9, 2.6, 2.1, 1.05, .62]), "D7b": ("D7", [(-84, 21.5), (-86, 31), (-84, 43)], [1.5, .95, .62]), "D6": ("D7", [(-79, 18.4), (-87, 8), (-91, -9), (-92, -29), (-86, -50)], [2.2, 1.9, 1.5, .95, .62]), "D6b": ("D6", [(-91, -9), (-99, -16), (-104, -28)], [1.3, .9, .62]),
        "L2": ("L", [(17.5, 22.5), (25, 29), (36, 36.5), (49, 42), (64, 47)], [2.8, 2.6, 2.1, 1.3, .62]), "L4": ("L", [(11, 17), (11.5, 31), (8, 44), (9, 55)], [2.3, 1.9, 1.05, .62]), "L4b": ("L4", [(12, 34), (20, 42), (23, 52)], [1.3, .9, .62])}
P_HV = {"RHV": (None, [(-21, 69), (-27, 67), (-38, 63), (-54, 54), (-64, 39), (-69, 21), (-69, 3), (-67, -16), (-71, -37), (-72, -58)], [5.6, 4.9, 4.2, 3.5, 3.0, 2.6, 2.2, 1.7, 1.0, .62]), "RHVb": ("RHV", [(-49, 57.5), (-62, 61), (-77, 56), (-89, 46)], [1.9, 1.6, .95, .62]), "RHVc": ("RHV", [(-68, -6), (-76, -17), (-79, -32)], [1.4, 1.0, .62]), "RHVd": ("RHV", [(-60, 46), (-69, 46), (-76, 36)], [1.4, 1.0, .62]),
        "TR": (None, [(-10, 71), (-7.5, 64), (-8.5, 58)], [6.2, 5.6, 4.6]), "MHV": ("TR", [(-9.5, 59), (-12.5, 50), (-15.5, 41), (-18, 31), (-19.8, 21), (-21.3, 11), (-23.8, 3), (-27.8, -4), (-33.5, -11.5), (-38.5, -21), (-44.5, -34), (-50.5, -47)], [4.2, 3.7, 3.2, 2.8, 2.45, 2.15, 1.95, 1.75, 1.5, 1.2, .85, .62]), "MHVb": ("MHV", [(-17, 35.5), (-23, 34), (-29, 28.5)], [1.5, .95, .62]), "MHVc": ("MHV", [(-15.5, 41), (-9.5, 33), (-7, 23)], [1.7, 1.0, .62]),
        "LHV": ("TR", [(-7.5, 63.5), (4, 64.5), (22, 61), (42, 56.5), (60, 53.5), (78, 50.5)], [4.6, 3.8, 3.0, 2.1, 1.0, .62]), "LHVb": ("LHV", [(18, 62), (31, 53), (36, 44)], [1.6, 1.0, .62])}
# ---- celota: prostorske glavne veje (delovni okvir)
C_PV = {"D": (None, [(-4, 1, -1), (-14, 6.5, -2), (-27, 11, -1)], [5.4, 4.9, 4.4]), "L": (None, [(-4, 1, -1), (4, 5.5, -2.5), (12, 9.5, -1), (16.5, 14, 6), (21, 24, 15)], [5.2, 4.6, 4.3, 4.0, 3.6]),
        "D8": ("D", [(-27, 12, 0), (-36, 20, 12), (-44, 33, 23), (-48, 48, 26)], [3.6, 3.2, 2.6, 1.6]), "D5": ("D8", [(-32, 16, 7), (-43, 2, 21), (-51, -16, 29), (-56, -36, 25), (-60, -52, 14)], [3.0, 2.7, 2.3, 1.8, 1.0]),
        "D7": ("D", [(-27, 12, 0), (-44, 13, -14), (-62, 20, -23), (-80, 32, -24)], [3.6, 3.2, 2.6, 1.6]), "D6": ("D7", [(-50, 14, -17), (-66, 2, -27), (-76, -16, -30), (-82, -34, -24)], [2.8, 2.5, 2.0, 1.2]),
        "L2": ("L", [(17, 15, 8), (33, 34, 2), (54, 45, -2), (74, 48, -2)], [2.8, 2.4, 1.8, 1.0]), "L3": ("L", [(21, 26, 15), (38, 27, 24), (58, 37, 17), (78, 44, 9)], [2.8, 2.4, 1.8, 1.0]), "L4": ("L", [(21, 26, 15), (12, 34, 28), (6, 46, 32)], [2.5, 2.1, 1.2]), "L4b": ("L", [(21, 26, 15), (13, 12, 30), (3, -4, 38), (-6, -16, 40)], [2.5, 2.2, 1.7, .9])}
C_HV = {"RHV": (None, [(-20, 63, -10), (-40, 57, -5), (-60, 44, -2), (-72, 24, -1), (-75, 0, 0), (-73, -26, 3), (-72, -48, 5)], [5.2, 4.6, 4.0, 3.4, 2.8, 2.0, 1.0]), "MHV": (None, [(-12, 63, -7), (-14, 50, 12), (-20, 34, 25), (-28, 13, 36), (-36, -10, 42), (-42, -30, 38)], [4.7, 4.1, 3.5, 2.9, 2.1, 1.1]),
        "LHV": (None, [(-10, 64, -7), (8, 63, 3), (26, 59, 9), (46, 54, 8), (64, 51, 5), (80, 48, 2)], [4.6, 4.1, 3.5, 2.7, 1.8, .9])}
KRIZ_S = (-21.3, 9.5)  # srednja jetrna vena gre spredaj čez desni portalni pecelj proti jami žolčnika
KRIZ = (-68.4, 14.5)  # tu gre zadnja portalna veja pod desno jetrno veno


class Drevo:
    def __init__(s): s.P, s.s, s.r0, s.g = [], [], [], []

    def dodaj(s, p, st_, r=0.0, g=""): s.P.append(np.asarray(p, float)); s.s.append(st_); s.r0.append(r); s.g.append(g); return len(s.P) - 1


def zasnuj(M, d3, korak):
    D = Drevo(); kje = {}
    for ime, (od, T, R) in M.items():
        T = np.array(T, float); T = T if d3 else np.c_[T, np.zeros(len(T))]; p, r = krivulja(T, R, korak); L = np.arange(len(p)) * korak; hh = sum(ord(c) * 7 for c in ime); vij = np.stack([sum3(np.c_[L, 0 * L + hh, 0 * L + 31 * c], 13, 2) - .5 for c in range(3)], 1) * 4.0 * (st(0, 8, L) * st(L[-1] + .1, L[-1] - 6, L))[:, None]; p = p + (vij if d3 else vij * [1, 1, 0]); j = -1; idx = []
        if od: i = min(kje[od], key=lambda k: np.linalg.norm(D.P[k] - p[0])); j = i; p, r = p[1:], r[1:]
        for q, a in zip(p, r): j = D.dodaj(q, j, a, ime); idx.append(j)
        kje[ime] = idx
    return D


def rasti(D, H, A, korak, vpliv, ubij, razmik, razvej, vztr=.85, krogi=200, rs=np.random.default_rng(4)):
    """Hkratna rast obeh dreves proti prostim točkam A; novo vozlišče mora biti `razmik` od drugega drevesa."""
    T = [D, H]; sm0 = [{}, {}]; raz = [[np.full(3, 1e3)], [np.full(3, 1e3)]]; im = [np.bincount([p for p in t.s if p >= 0], minlength=99999) for t in T]
    for _ in range(krogi):
        P = np.vstack([np.array(t.P) for t in T]); k0 = len(T[0].P); d, i = cKDTree(P).query(A); A = A[d > ubij]; d, i = cKDTree(P).query(A)
        if not len(A): break
        ok = d < vpliv; smer = np.zeros_like(P); np.add.at(smer, i[ok], e(A[ok] - P[i[ok]])); st_ = np.flatnonzero(np.linalg.norm(smer, axis=1) > 1e-6); novi = 0; dr = [cKDTree(P[k0:]), cKDTree(P[:k0])]; R = [np.array(T[1].r0), np.array(T[0].r0)]; lastni = [cKDTree(P[:k0]), cKDTree(P[k0:])]
        for n in st_:
            w = 0 if n < k0 else 1; t = T[w]; m = n - (0 if w == 0 else k0); u = e(smer[n]); p0 = t.P[m]
            if t.s[m] >= 0:
                g = e(p0 - t.P[t.s[m]]); c = u @ g
                if c < .10: continue
                u = e(u + vztr * g)
            d0 = sm0[w].get(m) if not im[w][m] else None
            if vztr > 1 and d0 is not None and u @ d0 < .45: continue  # drobna veja se ne zavije nazaj v krog
            if im[w][m] and np.linalg.norm(np.array(raz[w]) - p0, axis=1).min() < razvej[1 if t.r0[m] > 0 else 0]: continue  # stranske veje imajo med seboj razmik (brez glavnika)
            q = p0 + korak * u + rs.normal(0, .09 * korak, 3) * (1 if abs(A[:, 2]).max() > 1 else np.array([1, 1, 0])); x, j = dr[w].query(q)
            if x < razmik + R[w][j] * 1.0 + t.r0[m] * 0 or lastni[w].query(q)[0] < .62 * korak: continue
            if im[w][m]: raz[w].append(p0)
            t.dodaj(q, m, 0.0, t.g[m]); sm0[w][len(t.P) - 1] = u if d0 is None else d0; im[w][m] += 1; novi += 1
        if not novi: break
    return D, H


def verige(D, rk, eksp, korak, sig, konec=.5):
    """Drevo → gladke poti (glavni otrok nadaljuje); vrne [(pot, polmeri, starš verige, ime)]."""
    n = len(D.P); P = np.array(D.P); o = [[] for _ in range(n)]; w = np.zeros(n); r0 = np.array(D.r0)
    for i, p in enumerate(D.s):
        if p >= 0: o[p].append(i)
    for i in range(n - 1, -1, -1): w[i] = max(1, sum(w[j] for j in o[i]))
    r = np.where(r0 > 0, r0, rk * w ** (1 / eksp))
    for i in range(n):
        if D.s[i] >= 0 and r0[i] == 0: r[i] = min(r[i], r[D.s[i]] * .92)
    out = []; mesto = {}; sk = [(i, None, -1) for i in range(n) if D.s[i] < 0][::-1]
    while sk:
        i, od, vs = sk.pop(); v = [i]
        while o[v[-1]]:
            c = sorted(o[v[-1]], key=lambda j: -(1e3 * (r0[j] > 0) * (1 + (D.g[j] == D.g[v[-1]])) + w[j])); ime = len(out); sk += [(j, v[-1], ime) for j in c[1:]]; v.append(c[0])
        q, a = P[v], r[v]
        if od is not None: q = np.vstack([mesto[od], q]); a = np.r_[min(a[0], r[od] * .95), a]
        L = np.r_[0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1))]; m = max(4, int(L[-1] / korak)); t = np.linspace(0, L[-1], m); p = np.stack([np.interp(t, L, q[:, c]) for c in range(3)], 1); a0 = p[0].copy(); si = min(sig / korak, m / 5)
        if m > 9: p = np.stack([g1(np.r_[2 * p[0, c] - p[1:9][::-1, c], p[:, c], 2 * p[-1, c] - p[-9:-1][::-1, c]], si)[8:-8] for c in range(3)], 1); p[0] = a0
        R = g1(np.interp(t, L, a), si, mode="nearest"); R = R * (1 - (1 - konec) * st(.7, 1.0, t / max(L[-1], 1e-6))); idx = v if od is None else [None] + v
        for k, x in enumerate(idx):
            if x is not None: mesto[x] = p[min(m - 1, int(round(L[k] / max(L[-1], 1e-6) * (m - 1))))]
        out.append((p, R, vs, D.g[v[min(2, len(v) - 1)]]))
    return out


def spremljevalki(V, znak, ravno, koren, fa=.44, fd=.42, najm=.95):
    """Arterija in izvodilo ob portalnih vejah: vzporedno zamaknjeni poti; začetek veje je na spremljevalki starša (pri veji na drugi strani gre čez portalno)."""
    izh = {"a": {}, "z": {}}
    for k, (p, r, vs, g) in enumerate(V):
        if r.max() < najm or (vs >= 0 and vs not in izh["a"] and V[vs][1].max() >= najm and vs >= 0 and k > 0 and vs not in izh["a"]) or g == "deblo": continue
        n_ = np.flatnonzero(r >= .42); m = (n_[-1] + 1) if len(n_) else 0
        if m < 6: continue
        q, a = p[:m], r[:m]; t = e(np.gradient(q, axis=0)); zn = 1 if g.startswith("D") else -1
        n = np.c_[t[:, 1], -t[:, 0], 0 * t[:, 0]] * zn if ravno else e(np.cross(t, np.array([.15 * zn, .2, 1.0])) * zn); n = np.stack([g1(n[:, c], 2.0, mode="nearest") for c in range(3)], 1); n = e(n)
        for z, f, s in (("z", fd, 1), ("a", fa, -1)):
            b = np.maximum(a * f, .30); c = q + s * n * (a + b + (.55 if ravno else .5))[:, None]
            if vs in izh[z]: o, ob = izh[z][vs][0], izh[z][vs][1]; j = np.linalg.norm(o - q[0], axis=1).argmin(); j = max(0, j - int((V[vs][1].max() + 1.5) / .8)); z0 = o[j]; b = np.minimum(b, ob[j] * .92)
            else: z0 = koren[z]["D" if g.startswith("D") else "L"]; b = np.minimum(b, 1.9 if z == "a" else 2.0); j0 = min(np.linalg.norm(c - z0, axis=1).argmin(), len(c) - 6); c, b = c[j0:], b[j0:]  # deblo nadaljuje naprej, ne nazaj
            mm = len(c); l = min(mm - 1, max(4, int((np.linalg.norm(c[0] - z0) * 1.5 + 2.0) / .8))); u = np.linspace(0, 1, l + 1)[:, None]; w = u * u * (3 - 2 * u); c = c.copy(); c[: l + 1] = z0 * (1 - w) + c[: l + 1] * w; c = np.stack([g1(c[:, x], 1.6, mode="nearest") for x in range(3)], 1); c[0] = z0
            b = b * (1 - .45 * st(.75, 1, np.linspace(0, 1, mm))); izh[z][k] = (c, b, vs, g)
    return izh["a"], izh["z"]


def visine(red, dvig0):
    """Prerez: cev leži na rezni ploskvi (do 40 % pogreznjena); čez prej položeno cev druge vrste gre zvezno spredaj. red: [(ime, {k: veja})]."""
    P = {}; polozene = []
    for ime, V in red:
        nove = []
        for k, (p, r, vs, g) in V.items():
            sr = ime == 'v' and g == 'MHV' and len(polozene) > 0 and r.max() > 1.8; z = -dvig0[ime] * r; p = p.copy(); most = st(17, 5.5, np.abs(p[:, 1] - KRIZ[1])) * (np.abs(p[:, 0] - KRIZ[0]) < 9) if ime == 'v' and g == 'RHV' else 0 * r; z = z + 5.0 * most
            kr = st(12, 5, np.abs(p[:, 0] - KRIZ[0])) * (np.abs(p[:, 1] - KRIZ[1]) < 11) if ime != "v" else 0 * r; z = z - kr * (.6 if ime == 'p' else .15)  # pod desno jetrno veno
            for A, R, vr in polozene:
                if sr and vr == 'v': continue
                d, j = cKDTree(A[:, :2]).query(p[:, :2], k=1); v = R[j] + r + .12; z = np.where((d < v) & ~((vr == "v") & (kr > 0)), np.maximum(z, A[j, 2] + np.sqrt(np.maximum(v * v - d * d, 0))), z)
            if len(z) > 6: z = g1(maximum_filter1d(z, 9 if sr else 3), 4.0 if sr else 1.6, mode="nearest")
            if vs in P.get(ime, {}): o = P[ime][vs][0]; j = np.linalg.norm(o[:, :2] - p[0, :2], axis=1).argmin(); u = st(0, 5, np.arange(len(p)) * .8); z = o[j, 2] * (1 - u) + z * u
            else: u = st(0, 8, np.arange(len(p)) * .8); z = p[0, 2] * (1 - u) + z * u if ime in ("a", "z") else z
            if ime != "v" or vs >= 0: u = st(len(p) - 9, len(p) - 1, np.arange(len(p))) * (r < 1.1); z = z * (1 - u) - (r + 1.6) * u  # stanjšan konec se potopi v tkivo in preide v naslikane venule
            p[:, 2] = z; P.setdefault(ime, {})[k] = (p, r, vs, g); nove.append((p, r, ime))
        polozene += nove
    return P


def zunanje(): return {"PV": krivulja(*PV, .8), "CBD": krivulja(*CBD, .8), "CIST": krivulja(CIST[0], CIST[1], .5), "AH": krivulja(*AH, .8), "RHA": krivulja(*RHA, .8), "ACIST": krivulja(*ACIST, .6), "ACIST_P": krivulja(*ACIST_P, .6)}


def notri(S, V):
    """Cevi celote ostanejo pod površjem jeter (razen debel ob vratih in ob votli veni)."""
    p = np.vstack([v[0] for v in V]); r = np.concatenate([v[1] for v in V]); w = st(27, 36, np.linalg.norm(p - [-4, 2, 0], axis=1)) * st(17, 26, np.linalg.norm(p - [-14.5, 67, -10], axis=1)); out = []; o = 0
    for _ in range(5): p = p - GB.grad(S, p, 2.0) * (np.maximum(GB.vz(S, p) + r * 2.2 + 2.0, 0) * w)[:, None] * .8
    for v in V:
        q = p[o : o + len(v[0])]; o += len(v[0])
        if len(q) > 9: q[1:] = np.stack([g1(q[:, c], 2.0, mode="nearest") for c in range(3)], 1)[1:]
        out.append((q, *v[1:]))
    return out


def main(m):
    S = np.load(f"{m}/telo.npz")["S"]; r = np.random.default_rng(3); X = {}
    kor = {"p": {"z": {"D": np.array([-6, 13, 4.4]), "L": np.array([-6, 13, 4.4])}, "a": {"D": np.array([-14, -.5, 2.0]), "L": np.array([7.4, -16, 2.2])}}}; kor["c"] = kor["p"]
    for v in "pc":
        ravno = v == "p"; D = zasnuj(P_PV if ravno else C_PV, not ravno, 1.2 if ravno else 3.0); H = zasnuj(P_HV if ravno else C_HV, not ravno, 1.2 if ravno else 3.0)
        if ravno: Q = np.stack(np.meshgrid(np.arange(-116, 106, 1.5), np.arange(-90, 82, 1.5), [0.0], indexing="ij"), -1).reshape(-1, 3); Q[:, :2] += r.uniform(-.8, .8, (len(Q), 2)); s = GB.vz(S, Q); A = Q[s < -2.6]
        else: Q = np.stack(np.meshgrid(np.arange(-116, 118, 6.0), np.arange(-92, 84, 6.0), np.arange(-66, 72, 6.0), indexing="ij"), -1).reshape(-1, 3) + 0.0; Q += r.uniform(-2.5, 2.5, Q.shape); s = GB.vz(S, Q); A = Q[s < -6.5]
        D, H = rasti(D, H, A, 1.2 if ravno else 3.0, 26 if ravno else 45, 2.4 if ravno else 9.5, 1.5 if ravno else 4.0, (2.4, 3.6) if ravno else (6.0, 9.0), 1.2 if ravno else .85); print(v, "vozlišč", len(D.P), len(H.P), flush=True)
        Vp = verige(D, .29 if ravno else .50, 2.35, .8, 2.6 if ravno else 3.0, .75 if ravno else .5); Vh = verige(H, .33 if ravno else .55, 2.3, .8, 2.6 if ravno else 3.0, .75 if ravno else .5); Vp, Vh = (Vp, Vh) if ravno else (notri(S, Vp), notri(S, Vh)); a, z = spremljevalki(Vp, None, ravno, kor[v]); T = dict(p=dict(enumerate(Vp)), v=dict(enumerate(Vh)), a=a, z=z)
        # drobne veje (pod mejo) so v prerezu naslikane na ploskev, v celoti opuščene
        if ravno:
            meja = .40; vel = {k: {i: x for i, x in q.items() if x[1].max() >= meja or k in "az"} for k, q in T.items()}; mali = {k: [x for i, x in q.items() if i not in vel[k]] for k, q in T.items()}
            for k in "pv":  # tanek konec glavne veje je naslikan, cev se konča, ko se stanjša
                for i, (p, q, vs, g) in vel[k].items():
                    n = np.flatnonzero(q > .36)[-1] + 1
                    j = max(0, n - 14); mali[k].append((p[j:], q[j:], vs, g)); vel[k][i] = (p[:n], q[:n], vs, g)  # naslikana veja se začne že pod koncem cevi
            sred = {i: x for i, x in vel["v"].items() if x[3].startswith("MHV")}; T = visine([("v", {i: x for i, x in vel["v"].items() if i not in sred}), ("p", vel["p"]), ("a", vel["a"]), ("z", vel["z"]), ("v", sred)], dict(v=.62, p=.62, a=.45, z=.45))
            for k in "pv":  # vejica, ki se začne za skrajšanim koncem starša, je le naslikana
                while True:
                    x = [i for i, (p, q, vs, g) in T[k].items() if vs >= 0 and (len(p) < 8 or vs not in T[k] or (cKDTree(T[k][vs][0]).query(p[:4])[0] > T[k][vs][1].max() * .6 + .5).all())]
                    if not x: break
                    for i in x: mali[k].append(T[k].pop(i))
            X["mali"] = mali
        X[v] = T; print({k: len(q) for k, q in T.items()})
    X["zun"] = zunanje(); pickle.dump(X, open(f"{m}/drevo.pkl", "wb")); slika(m, S, X)


def slika(m, S, X):
    from PIL import Image, ImageDraw
    k = 7; x = np.arange(-120, 124, 1 / k); y = np.arange(94, -96, -1 / k); a, b = np.meshgrid(x, y); v = GB.vz(S, np.stack([a, b, 0 * a], -1).reshape(-1, 3)).reshape(a.shape); I = np.full(a.shape + (3,), 18, np.uint8); I[v < 0] = (140, 72, 56); im = Image.fromarray(I); d = ImageDraw.Draw(im); B = dict(p=(120, 90, 170), v=(70, 100, 190), a=(200, 50, 40), z=(110, 160, 60)); L = []
    for t, q in X["mali"].items():
        for p, r, *_ in q: L += [(-9 + p[i, 2], p[i], max(r[i], .12), B[t]) for i in range(len(p))]
    for t, q in X["p"].items():
        for p, r, *_ in q.values(): L += [(p[i, 2] + r[i], p[i], r[i], B[t]) for i in range(len(p))]
    for n, t in (("PV", "p"), ("CBD", "z"), ("CIST", "z"), ("AH", "a"), ("RHA", "a"), ("ACIST", "a")): p, r = X["zun"][n]; L += [(p[i, 2] + r[i], p[i], r[i], B[t]) for i in range(len(p))]
    for h, p, r, c in sorted(L, key=lambda x: x[0]): u, w = (p[0] + 120) * k, (94 - p[1]) * k; q = max(.7, r * k); d.ellipse((u - q, w - q, u + q, w + q), fill=tuple(int(np.clip(c_ * (1 + .02 * h), 0, 255)) for c_ in c))
    im.save(f"{m}/drevo.png")


if __name__ == "__main__": main(sys.argv[1])
