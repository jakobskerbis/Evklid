"""Primerjalno srce (Opus 5.6), korak 3: venčno žilje (drevo po površini, polmeri po pretoku), zaklopke in tetive."""
import sys, pickle, numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import dijkstra, connected_components
from scipy.spatial import cKDTree
from scipy.ndimage import gaussian_filter1d as g1
from skimage.measure import marching_cubes
from polja import LO, K
from orodja import *
from anatomija import KOT

e = lambda v: np.asarray(v, float) / (np.linalg.norm(v) + 1e-12)
rng = np.random.default_rng(156)


def graf(z, zp):
    S = np.minimum(z["S0"], z["zap"]); S = smin(S, z["Oz"], 1.0)
    V, F, _, _ = marching_cubes(S[::3, ::3, ::3], 0.0); V = V * 3 * K + LO
    n = len(V); _, l = connected_components(coo_matrix((np.ones(2 * len(F)), (np.r_[F[:, 0], F[:, 1]], np.r_[F[:, 1], F[:, 2]])), (n, n)), directed=False); F = F[l[F[:, 0]] == np.bincount(l).argmax()]; u, i = np.unique(F, return_inverse=True); V, F = V[u], i.reshape(-1, 3)  # samo zunanja ploskev, brez zaprtih žepov
    E = np.unique(np.sort(np.r_[F[:, :2], F[:, 1:], F[:, ::2]], 1), axis=0)
    # sosedi drugega reda (diagonale) za bolj gladke poti
    A = coo_matrix((np.ones(len(E)), (E[:, 0], E[:, 1])), (len(V),) * 2); A = (A + A.T).tocsr(); B = (A @ A).tocoo(); m = B.row < B.col; E = np.unique(np.r_[E, np.c_[B.row[m], B.col[m]]], axis=0)
    return S, V, E


class Drevo:
    def __init__(s, V, E, cena): s.V, s.E = V, E; s.L = np.linalg.norm(V[E[:, 0]] - V[E[:, 1]], axis=1); s.cena = cena; s.st = {}; s.d = {}
    def mat(s, c): w = s.L * (c[s.E[:, 0]] + c[s.E[:, 1]]) / 2; n = len(s.V); return coo_matrix((np.r_[w, w], (np.r_[s.E[:, 0], s.E[:, 1]], np.r_[s.E[:, 1], s.E[:, 0]])), (n, n)).tocsr()
    def pot(s, tocke, c=None):
        M = s.mat(s.cena if c is None else c); out = [tocke[0]]
        for a, b in zip(tocke[:-1], tocke[1:]):
            _, p = dijkstra(M, indices=a, return_predecessors=True); q = [b]
            while q[-1] != a: q.append(p[q[-1]])
            out += q[::-1][1:]
        return out
    def dodaj(s, pot):
        for a, b in zip(pot[:-1], pot[1:]):
            if b not in s.st: s.st[b] = a; s.d[b] = s.d.get(a, 0) + np.linalg.norm(s.V[a] - s.V[b])
            s.d.setdefault(a, 0)
    def veja(s, cilj, dovoljeno, c, alfa=0.6):
        k = np.array([i for i in s.d if dovoljeno[i]]); w = np.array([s.d[i] for i in k]) * alfa; w = w - w.min() + 1e-3; n = len(s.V)
        M = s.mat(c); M.resize((n + 1, n + 1)); M = M + coo_matrix((w, (np.full(len(k), n), k)), (n + 1, n + 1)).tocsr()
        _, p = dijkstra(M, indices=n, return_predecessors=True); q = [cilj]
        while p[q[-1]] != n: q.append(p[q[-1]])
        s.dodaj(q[::-1])


def verige_drevesa(st, koren, r_list, eksp, najv, prednost=()):
    """Pretok = število listov; veriga sledi najdebelejšemu otroku."""
    ot = {}
    for b, a in st.items(): ot.setdefault(a, []).append(b)
    red = [koren]
    for x in red: red += ot.get(x, [])
    n = {}
    for x in reversed(red): n[x] = sum(n[c] for c in ot.get(x, [])) or 1
    r = {x: min(najv, r_list * n[x] ** eksp) for x in red}; izh = []; vrsta = [(None, koren)]
    while vrsta:
        a, x = vrsta.pop(); q = ([a] if a is not None else []) + [x]
        while x in ot:
            c = sorted(ot[x], key=lambda i: (i not in prednost, -n[i])); vrsta += [(x, y) for y in c[1:]]; x = c[0]; q.append(x)
        izh.append((q, np.array([r[i] if i != a or k else r[q[1]] if len(q) > 1 else r[i] for k, i in enumerate(q)])))
    return izh


def gladka(S, V, q, r, globina, s=2.2, zac=None):
    P = V[q].copy(); m = max(3, int(np.linalg.norm(np.diff(P, axis=0), axis=1).sum() / 1.0)); t = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]; u = np.linspace(0, t[-1], m)
    P = np.c_[tuple(np.interp(u, t, P[:, c]) for c in range(3))]; r = np.interp(u, t, r)
    k0, k1 = P[0].copy(), P[-1].copy(); P = g1(P, s, axis=0, mode="nearest"); w = np.clip(np.arange(m) / 4, 0, 1)[:, None]; P = P * w + k0 * (1 - w); r = g1(r, 3, mode="nearest")
    vij = g1(rng.normal(size=(m, 3)), 4, axis=0) * 1.6 * w; P = P + vij
    globina = globina + 0.30 * np.clip((1.1 - r) / 0.4, 0, 1); P = na_nivo(S, P, 0.0, 6); P = g1(P, 0.8, axis=0, mode="nearest"); return P - grad(S, P, 1.2) * (globina * r)[:, None], r


def vence(z, a, zp):
    S, V, E = graf(z, zp); f = lambda n: vz(zp["f" + n], V); LVf, RVf, LAf, RAf = (f(n) for n in ("LV", "RV", "LA", "RA"))
    oz = vz(z["Oz"], V); ven = np.minimum(LVf, RVf); at = np.minimum(np.minimum(LAf, RAf), np.minimum(vz(z["uhl"], V), vz(z["uhd"], V)) - 1.5)
    uho = np.minimum(vz(z["uhl"], V), vz(z["uhd"], V)) - 1.5 < np.minimum(ven, np.minimum(LAf, RAf)) + 0.5
    iv = np.exp(-((LVf - RVf) / 3.0) ** 2) * (np.maximum(LVf, RVf) < 9); av = np.exp(-((ven - at) / 3.0) ** 2) * (np.maximum(ven, at) < 11)
    sum_ = np.exp(rng.normal(size=len(V)) * 0.35); osn = 1.0 * sum_ + 6.0 * (oz < 0.8)
    T = cKDTree(V); bl = lambda p: int(T.query(p)[1]); MV, TV, AV, PV = (a[k] for k in ("MV", "TV", "AV", "PV"))
    C, n, u, v = a["sin"]["aorta"]; ust = [e(u * np.cos(i * 2.094 + 0.5) + v * np.sin(i * 2.094 + 0.5)) for i in range(3)]
    des = max(ust, key=lambda q: q @ e([-0.35, 0.1, 1.0])); lev = max([q for q in ust if q is not des], key=lambda q: q @ np.array([1.0, 0, -0.1]))
    oR = C + n * 5 + des * 15.2; oL = C + n * 5 + lev * 15.0; print("ustji RCA", oR.round(1), "LCA", oL.round(1))
    vrhIV = V[np.argmin(np.where((iv > 0.6) & (V[:, 2] > 0), -V[:, 1], 1e9))]; konica = a["konLV"] + a["aLV"] * 12
    zad = np.where(V[:, 2] < 5, 0, 1e6); krx = V[np.argmin(np.abs(LVf - RVf) + np.abs(ven - at) + 0.7 * np.abs(LAf - RAf) + zad + 50 * (oz < 2))]
    print("vrh IV", vrhIV.round(1), "konica", konica.round(1), "križ", krx.round(1))
    levo = V[np.argmax(np.where((av > 0.7) & ~uho, V[:, 0], -1e9))]; desno = V[np.argmin(np.where((av > 0.7) & ~uho & (V[:, 1] < 20), V[:, 0], 1e9))]; desnoZg = V[np.argmin(np.where((av > 0.7) & ~uho, np.linalg.norm(V - (-24, 24, 30), axis=1), 1e9))]
    print("levo", levo.round(), "desno", desno.round(), "desnoZg", desnoZg.round())
    cIV = osn * (1.15 - iv) ** 2 * 3 + 0.05; cAV = osn * (1.15 - av) ** 2 * 3 + 0.05; cW = osn + 8 * (at < ven); cAV = cAV + 9 * uho + 14 * (at < ven - 2.0)  # glavne žile obidejo ušesi po strani prekatov
    kA, kLm = bl(oR), bl(oL); deli = np.minimum(LVf, RVf) < 6
    drevesa = {}
    # leva venčna arterija
    D = Drevo(V, E, osn); lm = D.pot([kLm, bl(vrhIV + (0, 2, 0))]); D.dodaj(lm); r1 = lm[max(1, int(len(lm) * 0.45))]
    lad = D.pot([bl(vrhIV + (0, 2, 0)), bl(konica)], cIV); D.dodaj(lad); zavoj = D.pot([lad[-1], bl(konica + (-8, 2, -16))], cIV); D.dodaj(zavoj)
    cx = D.pot([r1, bl(levo), bl(krx + (15, 5, 1))], cAV); D.dodaj(cx)
    # desna
    R = Drevo(V, E, osn); rca = R.pot([kA, bl(desnoZg), bl(desno), bl(krx)], cAV); R.dodaj(rca); pda = R.pot([bl(krx), bl(konica + (-12, 0, -22))], cIV); R.dodaj(pda)
    def veje(D, maska, n, c, alfa=0.6, rob=5.0):
        i = np.flatnonzero(maska); tr = cKDTree(V[list(D.d)]); d = tr.query(V[i])[0]
        for _ in range(n):
            j = int(np.argmax(d * (1 + 0.15 * rng.random(len(d))))); 
            if d[j] < rob: break
            D.veja(i[j], np.ones(len(V), bool), c, alfa); d = np.minimum(d, cKDTree(V[list(D.d)]).query(V[i])[0])
    vent = (ven + 0.5 < at) & (oz > 2) & (ven < 4)
    tL = cKDTree(V[lad + cx]); tR = cKDTree(V[rca + pda]); jeL = tL.query(V)[0] < tR.query(V)[0] * 1.0; cWL, cWR = cW + 14 * ~jeL, cW + 14 * jeL
    veje(D, vent & jeL & (LVf < RVf + 2), 24, cWL); veje(D, vent & jeL & (RVf < LVf), 2, cWL); veje(R, vent & ~jeL, 22, cWR)
    atr = (at < ven - 1) & (oz > 2.5); veje(R, atr & (RAf < LAf), 9, osn, rob=9); veje(D, atr & (LAf < RAf), 6, osn, rob=9)
    # vene: vzporedno z arterijami, odmaknjene; stekajo se v venčni sinus
    artT = cKDTree(np.r_[V[list(D.d)], V[list(R.d)]]); dA = artT.query(V)[0]; proc = 1 + 8 * np.exp(-((dA) / 2.0) ** 2)
    vus = krx + np.array([-6, 1, 1.0]); cvi = lambda c: c * proc
    gl = lambda q: (lambda d: 0.3 * osn + 45 * (d < 1.5) + 1.5 * np.minimum(np.abs(d - 3.0), 8) + 3 * (dA < 1.4) + 60 * uho + 20 * (at < ven - 2.0))(cKDTree(V[q]).query(V)[0])  # glavni veni tečeta 3 mm ob arteriji
    X = Drevo(V, E, osn); cs = X.pot([bl(vus), bl(krx + (6, 5, -1)), bl(krx + (17, 8, 0)), bl(levo), lad[len(lad) // 3]], gl(lad + cx)); cs = cs[: next(i for i, k in enumerate(cs) if k == cs[-1]) - 3]; X.dodaj(cs); gcv = X.pot([cs[-1], bl(V[lad[int(len(lad) * 0.85)]] + (3, 0, 0))], gl(lad)); X.dodaj(gcv)
    mcv = X.pot([bl(krx + (1, -1, 0)), bl(konica + (-9, 0, -18))], cvi(cIV)); X.dodaj(X.pot([bl(vus), bl(krx + (1, -1, 0))])); X.dodaj(mcv); scv = X.pot([bl(vus), bl(krx + (-10, -3, 3)), bl(desno)], cvi(cAV)); X.dodaj(scv)
    veje(X, vent & (LVf < RVf + 3), 19, cvi(cW), 0.7, 6.0); veje(X, vent & (RVf <= LVf), 9, cvi(cW), 0.7, 7.0)
    # drobne veje (samo naslikane v teksturi)
    glavno = [dict(d.st) for d in (D, R, X)]; veje(D, vent & jeL, 120, cWL, 0.5, 2.5); veje(R, vent & ~jeL, 100, cWR, 0.5, 2.5); veje(D, atr & (LAf < RAf), 22, osn, 0.5, 4); veje(R, atr & (RAf < LAf), 26, osn, 0.5, 4); veje(X, vent, 110, cvi(cW), 0.5, 2.5)
    drobne = [(vr, V[a], V[b]) for d, g, vr in ((D, glavno[0], "art"), (R, glavno[1], "art"), (X, glavno[2], "ven")) for b, a in d.st.items() if b not in g]
    for d, g in zip((D, R, X), glavno): d.st = g
    zil = []
    def ime_art(q, kje):
        s = set(q); f = lambda P: len(s & set(P)) / len(q)
        if kje == "L":
            if q[0] == lm[0]: return "leva"  # deblo → LAD/Cx, razdeljeno spodaj
            return "obrobni-veji" if tL.query(V[q[0]])[1] >= len(lad) else "sprednja-medprekatna-arterija"
        i = tR.query(V[q[0]])[1] - len(rca); return "zadnja-medprekatna-arterija" if 0 < i < 0.75 * len(pda) and tP.query(V[q])[0].max() < 25 and np.median(V[q][:, 2]) < 0 else "desna-vencna-arterija"
    tP = cKDTree(V[pda]); atrij = lambda q: np.median((at - ven)[q]) < 0  # veja po steni preddvora
    for D_, kor, kje, gl in ((D, kLm, "L", set(lm + lad + cx)), (R, kA, "R", set(rca + pda))):
        for q, r in verige_drevesa(D_.st, kor, 0.40, 0.46, 2.0, gl):
            r = np.maximum(r, np.linspace(1.75, 0.95, len(q))) if len(gl & set(q)) > 0.6 * len(q) else np.minimum(r, 0.78)  # glavno deblo je debelejše od vseh stranskih vej
            im = ime_art(q, kje); zil.append(["art", {"L": "cirkumfleksna-arterija", "R": "desna-vencna-arterija"}[kje] if im != "leva" and atrij(q) else im, q, r])
    # obrobni veji: najdaljša veja cirkumfleksne po steni levega prekata in veja desne, ki teče ob ostrem robu navzdol (najbolj spredaj)
    dolz = lambda q: np.linalg.norm(np.diff(V[q], axis=0), axis=1).sum()
    levi = max((x for x in zil if x[1] == "obrobni-veji"), key=lambda x: dolz(x[2])); kand = [x for x in zil if x[1] == "desna-vencna-arterija" and not set(x[2]) & set(rca[len(rca) // 2 :] + pda) - {x[2][0]} and dolz(x[2]) > 45 and tR.query(V[x[2][0]])[1] < len(rca) and np.linalg.norm(V[x[2][0]] - desno) < 25 and not atrij(x[2])]
    desni = max((x for x in kand if V[x[2][-1], 1] < -30), key=lambda x: np.median(V[x[2]][:, 2])); desni[1] = "obrobni-veji"
    for x in (levi, desni): x[3] = np.maximum(x[3], np.linspace(0.85, 0.5, len(x[3])))
    print("obrobni veji: leva", V[levi[2][0]].round(), V[levi[2][-1]].round(), "desna", V[desni[2][0]].round(), V[desni[2][-1]].round())
    for q, r in verige_drevesa(X.st, bl(vus), 0.42, 0.50, 1.7, set(cs + gcv)):
        i = q[0] if len(q) < 2 else q[1]; im = "vencni-sinus" if i in cs[:3] and q[-1] in set(gcv + cs) or len(set(q) & set(cs)) > 20 else "srednja-srcna-vena" if i in set(mcv) or cKDTree(V[mcv]).query(V[i])[0] < 6 else "mala-srcna-vena" if cKDTree(V[scv]).query(V[i])[0] < 6 else "velika-srcna-vena"
        zil.append(["ven", im, q, r])
    GLA, GLV = set(lm + lad + cx + rca + pda), set(cs + gcv + mcv + scv); izh = []; csd = cKDTree(V[cs[: max(4, int(len(cs) * 0.42))]])
    for vr, im, q, r in zil:
        if len(q) < 4: continue
        r = np.asarray(r, float)
        if vr == "art" and im == "sprednja-medprekatna-arterija" and np.mean(RVf[q] < LVf[q]) > 0.6 and not set(q) & set(lad[len(lad) // 2 :]): r = np.minimum(r, 0.5)  # veje na desni prekat so tanke
        if vr == "ven": d = csd.query(V[q])[0]; s_ = np.r_[0, np.cumsum(np.linalg.norm(np.diff(V[q], axis=0), axis=1))]; r = np.maximum(r, np.interp(s_, [0, 22, 45, 80], [3.7, 3.3, 2.0, 1.3])) if im == "vencni-sinus" else r
        P, r = gladka(S, V, q, r, 0.35 if vr == "art" else 0.5)
        if q[0] == kA: P[:6] = krivulja([C + n * 5 + des * 11.0, oR, P[5]], 1, 1)[0][np.linspace(0, len(krivulja([C + n * 5 + des * 11.0, oR, P[5]], 1, 1)[0]) - 1, 6).astype(int)]
        if q[0] == kLm: w_ = krivulja([C + n * 5 + lev * 11.0, oL, P[5]], 1, 1)[0]; P[:6] = w_[np.linspace(0, len(w_) - 1, 6).astype(int)]
        izh.append(dict(vrsta=vr, ime=im, P=P, r=r, glavna=len(set(q) & (GLA if vr == "art" else GLV)) > 0.5 * len(q)))
    # leva: razdeli najdaljšo verigo na deblo in nadaljevanje
    pL = cKDTree(V[lad]); pC = cKDTree(V[cx]); nova = []
    for x in izh:
        if x["ime"] == "leva":
            dl = pL.query(x["P"])[0]; dc = pC.query(x["P"])[0]; nad = "sprednja-medprekatna-arterija" if np.median(dl) < np.median(dc) else "cirkumfleksna-arterija"
            k = int(len(lm) * 0.45 * 1.4) + 2; nova += [dict(x, ime="leva-vencna-arterija", P=x["P"][: k + 1], r=x["r"][: k + 1], naprej=True), dict(x, ime=nad, P=x["P"][k:], r=x["r"][k:])]
        elif x["ime"] == "desna-vencna-arterija" and x["glavna"] and np.linalg.norm(x["P"][0] - oR) < 15 and np.linalg.norm(x["P"] - krx, axis=1).min() < 6 and np.median(tP.query(x["P"][-20:])[0]) < 6:  # za križem srca je to zadnja medprekatna
            k = int(np.linalg.norm(x["P"] - krx, axis=1).argmin()); nova += [dict(x, P=x["P"][: k + 1], r=x["r"][: k + 1], naprej=True), dict(x, ime="zadnja-medprekatna-arterija", P=x["P"][k:], r=x["r"][k:])]
        elif x["ime"] == "obrobni-veji" and np.median(pC.query(x["P"])[0]) < 2.5: nova.append(dict(x, ime="cirkumfleksna-arterija"))
        elif x["vrsta"] == "ven" and x["ime"] == "vencni-sinus":
            k = int(np.argmax(x["r"] < 2.7)) or len(x["r"]) - 1; nova += [dict(x, P=x["P"][: k + 1], r=x["r"][: k + 1]), dict(x, ime="velika-srcna-vena", P=x["P"][k:], r=x["r"][k:])]
        else: nova.append(x)
    return nova, dict(drobne=drobne, krx=krx, vrhIV=vrhIV, konica=konica, des=des, lev=lev)


def obod(ring, C, a, nT=96):
    """Obroč zaklopke iz pokrova: polmer in višina po kotu, zglajena z nekaj harmoniki."""
    u = e(np.cross(a, [0, 0, 1.0])); v = np.cross(a, u); q = ring - C; th = np.arctan2(q @ v, q @ u); r = np.hypot(q @ u, q @ v); h = q @ a; t = np.linspace(-np.pi, np.pi, nT, endpoint=False); R, H = np.zeros(nT), np.zeros(nT)
    for i, x in enumerate(t):
        m = np.abs((th - x + np.pi) % (2 * np.pi) - np.pi) < 0.14; rr = r[m]; k = np.percentile(rr, 96); R[i] = k; H[i] = h[m][rr > k - 2.5].mean()
    F = lambda y, n: np.fft.irfft(np.fft.rfft(y) * (np.arange(nT // 2 + 1) <= n), nT)
    return t, F(R, 4), F(H, 3), u, v


def lupina(M, deb):
    """Zaprta tanka lupina iz mreže točk M[i, j] (i po obodu, j od pritrdišča do prostega roba)."""
    a, b, _ = M.shape; du = np.gradient(M, axis=0); dv = np.gradient(M, axis=1); n = np.cross(du, dv); n /= np.linalg.norm(n, axis=2, keepdims=True) + 1e-9
    d = np.broadcast_to(deb, (a, b))[..., None] / 2; V = np.concatenate([(M + n * d).reshape(-1, 3), (M - n * d).reshape(-1, 3)]); F = []; i = lambda x, y, s: x * b + y + s * a * b
    x, y = np.meshgrid(np.arange(a - 1), np.arange(b - 1), indexing="ij"); x = x.ravel(); y = y.ravel()
    q = lambda s: (i(x, y, s), i(x + 1, y, s), i(x + 1, y + 1, s), i(x, y + 1, s))
    p = q(0); F += [np.c_[p[0], p[1], p[2]], np.c_[p[0], p[2], p[3]]]; p = q(1); F += [np.c_[p[0], p[2], p[1]], np.c_[p[0], p[3], p[2]]]
    r = np.arange(a - 1); c = np.arange(b - 1)
    for y0, o in ((0, 1), (b - 1, 0)):
        A, B, C, D = i(r, y0, 0), i(r + 1, y0, 0), i(r + 1, y0, 1), i(r, y0, 1); F += [np.c_[A, C, B], np.c_[A, D, C]] if o else [np.c_[A, B, C], np.c_[A, C, D]]
    for x0, o in ((0, 0), (a - 1, 1)):
        A, B, C, D = i(x0, c, 0), i(x0, c + 1, 0), i(x0, c + 1, 1), i(x0, c, 1); F += [np.c_[A, C, B], np.c_[A, D, C]] if o else [np.c_[A, B, C], np.c_[A, C, D]]
    return V, np.concatenate(F)


def gl(A, s, os_):
    """Glajenje, ki robov mreže ne vleče navznoter (liho nadaljevanje čez rob)."""
    A = np.moveaxis(A, os_, 0); k = min(len(A) - 1, int(4 * s) + 1); z = 2 * A[:1] - A[k:0:-1]; k_ = 2 * A[-1:] - A[-2 : -k - 2 : -1]
    return np.moveaxis(g1(np.concatenate([z, A, k_]), s, axis=0, mode="nearest")[k : k + len(A)], 0, os_)


def jadrasta(ring, C, a, listi, glave, smerNot, gost, B, trebuh=0.16, ovratnik=2.6, gube=1.0):
    """listi: [(ime, kotSredine, polovičniKot, dolžina, valovi)] (rad); vrne liste in tetive."""
    t, R, H, u, v = obod(ring, C, a); per = lambda y, x: np.interp((x + np.pi) % (2 * np.pi) - np.pi, np.r_[t, np.pi], np.r_[y, y[0]]); out = []; robovi = []
    tocka = lambda x, s, L, kot, zv: (C + (np.cos(x) * u + np.sin(x) * v) * (per(R, x) - L * (np.sin(kot) * s - trebuh * np.sin(np.pi * s)) - zv) + a * (per(H, x) + L * np.cos(kot) * s))
    for ime, x0, w, L, val in listi:
        nT, nS = int(60 * gost * w / 1.0) + 8, int(14 * gost) + 4; X = np.linspace(-1, 1, nT); s = np.linspace(0, 1, nS); M = np.empty((nT, nS, 3))
        for i, x in enumerate(X):
            l = L * (0.50 + 0.50 * (1 - abs(x) ** 2.6)) * (1 - 0.16 * val[1] * abs(np.sin(val[0] * np.pi * (x + 1) / 2 + 0.0)) ** 6 if val[0] else 1.0); l *= 1 + 0.035 * np.sin(x * 17 + x0 * 5) + 0.02 * np.sin(x * 41)
            for j, y in enumerate(s): M[i, j] = (0 if j else (np.cos(x0 + x * w) * u + np.sin(x0 + x * w) * v) * ovratnik - a * 0.4) + tocka(x0 + x * w * (1 - 0.01 * y), y, l, smerNot, (0.55 * np.sin(x * 26 + x0) + 0.35 * np.sin(x * 47 + 1)) * y ** 1.7)
        odmik = 0.9 if L < 15 else 1.2
        for _ in range(9):  # list ne prebode stene prekata; po vsakem odmiku zglajen v obeh smereh, pritrdišče ostane
            Q = M.reshape(-1, 3); D_ = (grad(B, Q, 2.0) * np.clip(vz(B, Q) + odmik, 0, 2.0)[:, None]).reshape(M.shape); Q = M - g1(g1(D_, 2.5, axis=0, mode="nearest"), 1.0, axis=1, mode="nearest"); Q = gl(gl(Q, 1.2, 0), 0.7, 1); w_ = np.clip((s - 0.12) / 0.25, 0, 1)[None, :, None] * (vz(B, M.reshape(-1, 3)).reshape(nT, nS).max(0).max() > -1.0); M = M * (1 - w_) + Q * w_
        for _ in range(3): Q = gl(M, 2.2 * gost / 0.72, 0); w_ = np.clip((s - 0.15) / 0.3, 0, 1)[None, :, None]; M = M * (1 - w_) + Q * w_
        nn = np.cross(np.gradient(M, axis=0), np.gradient(M, axis=1)); nn /= np.linalg.norm(nn, axis=2, keepdims=True) + 1e-9; lok = X * w * R.mean(); am = min(1.0, L / 15) * (1 - np.abs(X) ** 4)
        gub = gube * 1.15 * np.sin(lok * 0.80 + x0 * 3) + gube * 0.65 * np.sin(lok * 1.47 + x0 * 7); M = M + nn * (gub * am)[:, None, None] * (s ** 1.6)[None, :, None]  # gube med pripoji tetiv
        out.append((ime, M, 0.42 + 0.35 * s ** 3)); zun = nn[:, int(nS * 0.62)] * np.sign((nn[:, int(nS * 0.62)] * (M[:, int(nS * 0.62)] - C - a * ((M[:, int(nS * 0.62)] - C) @ a)[:, None])).sum(1))[:, None]; robovi += [(M[i, -1], M[i, int(nS * 0.62)], zun[i]) for i in range(1, nT - 1)]
    # tetive: vsaka papilarna glava oskrbi najbližji del roba; deblo se razveja v 3 veje, nekatere na hrapavi pas
    G = np.concatenate([g for g in glave]); rob = np.array([q[0] for q in robovi]); hr = np.array([q[1] for q in robovi]); zn = np.array([q[2] for q in robovi]); n = int(104 * gost); izb = np.linspace(0, len(rob) - 1, n).astype(int); tet = []
    d = np.linalg.norm(rob[izb, None] - G[None], axis=2); kdo = (d * np.concatenate([np.full(len(g), 1.35 if len(g) == 1 else 1.0) for g in glave])).argmin(1)
    for g in range(len(G)):
        m = izb[kdo == g]
        m = m[d[kdo == g].min(1) < 30]  # brez tetiv čez vso votlino
        skup = np.split(m, np.flatnonzero(np.linalg.norm(np.diff(rob[m], axis=0), axis=1) > 6) + 1) if len(m) else []
        for c in [q[k : k + 4] for q in skup for k in range(0, len(q), 4)]:
            if len(c) < 3: continue  # brez osamljenih niti
            sr = rob[c].mean(0); z0 = G[g] + rng.normal(size=3) * 0.3 - e(sr - G[g]) * 3.0; raz = z0 + (sr - z0) * rng.uniform(0.38, 0.6); p, r = krivulja([z0, (z0 + raz) / 2 + rng.normal(size=3) * 0.6, raz], [1.0, 0.72, 0.64], 2.0); tet.append((p, r, G[g], len(tet)))
            deb_ = len(tet) - 1
            for j, i in enumerate(c):
                cilj = hr[i] if j % 4 == 1 and e(raz - hr[i]) @ zn[i] > 0.3 else rob[i]  # na hrapavi pas samo s prekatne strani
                p, r = krivulja([raz, (raz + cilj) / 2 + rng.normal(size=3) * 0.65, cilj], [0.58, 0.42, 0.50], 2.0); tet.append((p, r, G[g], deb_))
    return out, tet, (C + np.cos(t)[:, None] * u * R[:, None] + np.sin(t)[:, None] * v * R[:, None] + a * H[:, None])


def zepasta(C, n, u, v, zam, R, H, gost, odprta=False):
    out = []
    for k in range(3):
        x0 = k * 2.094 + zam; w = 1.047; nT = int(34 * gost) | 1; nS = int(13 * gost) + 3; X = np.linspace(-1, 1, nT); S = np.linspace(0, 1, nS); M = np.empty((nT, nS, 3)); D = np.empty((nT, nS))
        P = lambda r, x, h: C + (np.cos(x) * u + np.sin(x) * v) * r + n * h
        for i, x in enumerate(X):
            A = P(R, x0 + x * w, H * abs(x) ** 1.9 - H * 0.38); s_ = np.sign(x) if x else 1.0; ax = abs(x); K_ = P(R * ax + 0.25 * (1 - ax), x0 + s_ * w * (0.985 if ax > 0.05 else ax * 19), H * (0.62 - 0.17 * (1 - ax) + 0.0) + H * 0.0)
            K_ = K_ + (np.cos(x0) * u + np.sin(x0) * v) * 0.35 * (1 - ax)
            if odprta: K_ = P(R * (0.62 + 0.42 * ax**2), x0 + x * w * 0.985, H * (0.60 - 0.16 * (1 - ax**2)))  # sproščen žepek: prosti rob stran od stene
            for j, s in enumerate(S):
                b = np.sin(np.pi * min(1, s * 0.96)) * (1 - ax ** 2.2); M[i, j] = A * (1 - s) + K_ * s - n * b * H * (0.16 if odprta else 0.27) + (np.cos(x0) * u + np.sin(x0) * v) * b * R * (-0.16 if odprta else 0.10); D[i, j] = 0.42 + 0.9 * np.exp(-((x / 0.09) ** 2) - ((1 - s) / 0.09) ** 2) + 0.12 * s ** 6
        out.append((M, D))
    return out


def main(an, polja, izhod):
    z = np.load(an); zp = np.load(polja); a = pickle.load(open(an.replace(".npz", ".pkl"), "rb")); zil, lm = vence(z, a, zp); print(len(zil), "žil")
    MV, TV, AV, PV = (a[k] for k in ("MV", "TV", "AV", "PV")); out = dict(zile=zil, lm=lm, zakl={})
    nM = a["pok"][7][3:6]; nM = nM if nM @ a["aLV"] > 0 else -nM; nT = a["pok"][8][3:6]; nT = nT if nT @ a["aRV"] > 0 else -nT; nM = e(nM + a["aLV"]); nT = e(nT + a["aRV"])
    kot = lambda C, n, p: (lambda u, v: np.arctan2((p - C) @ v, (p - C) @ u))(e(np.cross(n, [0, 0, 1.0])), np.cross(n, e(np.cross(n, [0, 0, 1.0]))))
    for ime, g in (("racunalnik", 0.72), ("telefon", 0.45)):
        rng_ = rng.bit_generator.state
        kM = kot(MV, nM, AV); m = jadrasta(a["ringi"][7], MV, nM, [("Anterior leaflet of left atrioventricular valve", kM, 0.98, 21, (2, 0.7)), ("Posterior leaflet of left atrioventricular valve", kM + np.pi, np.pi - 0.95, 13, (3, 1.6))], [a["pap"]["LV-spredaj"]["glave"], a["pap"]["LV-zadaj"]["glave"]], 0.50, g, z["B"])
        kS = kot(TV, nT, MV); t = jadrasta(a["ringi"][8], TV, nT, [("Septal leaflet of right atrioventricular valve", kS, 0.94, 13, (2, 0.9)), ("Anterior leaflet of right atrioventricular valve", kS + (2.15 if (kot(TV, nT, PV) - kS) % 6.2832 < 3.1416 else -2.15), 1.22, 18, (3, 2.2)), ("Inferior leaflet of right atrioventricular valve", kS + (-1.98 if (kot(TV, nT, PV) - kS) % 6.2832 < 3.1416 else 1.98), 1.05, 16, (2, 1.8))], [a["pap"]["RV-spredaj"]["glave"], a["pap"]["RV-zadaj"]["glave"], a["pap"]["RV-septalna"]["glave"]], 0.42, g, z["B"], -0.06, 1.2, 1.5)
        C, n, u, v = a["sin"]["aorta"]; A = zepasta(C - n * 2.0, n, u, v, KOT["aorta"], 12.6, 14.0, g); C, n, u, v = a["sin"]["pljucno-deblo"]; P = zepasta(C - n * 1.5, n, u, v, KOT["pljucno-deblo"], 12.8, 13.5, g, odprta=True)
        out["zakl"][ime] = dict(mitralna=m, trikuspidalna=t, aortna=A, pljucna=P)
    pickle.dump(out, open(izhod, "wb"))


if __name__ == "__main__": main(*sys.argv[1:4])
