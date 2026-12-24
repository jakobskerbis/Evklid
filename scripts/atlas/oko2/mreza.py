"""Oko 2, korak 3: zaprte mreže (telo, leča, steklovina), poenostavljene, prerezane z vodoravno ravnino skozi papilo,
rezne ploskve (trikotniki znotraj zank reza), razdelitev na dele in tkiva, zonularna vlakna.
Raba: python mreza.py <mapa> <racunalnik|telefon>  (bere polja.npz, misice.pkl; piše mreza-<naprava>.pkl)"""
import sys, pickle, numpy as np, fast_simplification as fs
from skimage.measure import marching_cubes
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from mere import *
from telo import deli_telesa, sestavi
import os; sys.path.append(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "srce56")); import zapri  # popravi: pravilno usmerjena zaprta ploskev

CILJ = {"racunalnik": dict(telo=164000, leca=5000, stekl=7000, rez=0.6, rob=0.10, pod=2.4, vlakna=5, rv=0.02, obod=0.35, ora=0.28), "telefon": dict(telo=39000, leca=1600, stekl=2200, rez=1.4, rob=0.17, pod=3.5, vlakna=3, rv=0.032, obod=0.6, ora=0.42)}


def vz(F, lo, k, P):
    """Trilinearno vzorčenje mreže F (izhodišče lo, korak k) v točkah P."""
    q = (np.asarray(P, float).reshape(-1, 3) - lo) / k; n = np.array(F.shape) - 1.001; q = np.clip(q, 0, n); i = q.astype(int); t = q - i; o = 0
    for a in (0, 1):
        for b in (0, 1):
            for c in (0, 1): o = o + F[i[:, 0] + a, i[:, 1] + b, i[:, 2] + c] * np.abs(1 - a - t[:, 0]) * np.abs(1 - b - t[:, 1]) * np.abs(1 - c - t[:, 2])
    return o


def gvz(F, lo, k, P, h=0.08):
    P = np.asarray(P, float).reshape(-1, 3); g = np.zeros_like(P)
    for c in range(3): d = np.zeros(3); d[c] = h; g[:, c] = vz(F, lo, k, P + d) - vz(F, lo, k, P - d)
    return e(g)


def komponente_ploskev(T):
    """Povezane skupine trikotnikov prek skupnih robov (stično oglišče jih ne poveže)."""
    E = np.sort(np.r_[T[:, [0, 1]], T[:, [1, 2]], T[:, [2, 0]]], 1); f = np.tile(np.arange(len(T)), 3); _, inv = np.unique(E, axis=0, return_inverse=True); inv = inv.ravel()
    o = np.argsort(inv, kind="stable"); a, b = f[o][:-1], f[o][1:]; isti = inv[o][:-1] == inv[o][1:]
    return connected_components(coo_matrix((np.ones(isti.sum(), np.int8), (a[isti], b[isti])), (len(T),) * 2), directed=False)[1]


def zaprta(F, lo, k, cilj):
    V, T, _, _ = marching_cubes(F, 0.0, method="lewiner"); V = V * k + lo
    E = np.r_[T[:, :2], T[:, 1:]]; _, l = connected_components(coo_matrix((np.ones(len(E), np.int8), (E[:, 0], E[:, 1])), (len(V),) * 2), directed=False); st = np.bincount(l); T = T[st[l[T[:, 0]]] > 300]
    print("  polna", len(T), end=" ")
    V2, T2 = fs.simplify(V.astype(np.float32), T.astype(np.uint32), target_count=cilj, agg=6)
    for _ in range(10):
        if len(T2) <= cilj * 1.02: break
        V2, T2 = fs.simplify(V2, T2.astype(np.uint32), target_count=cilj, agg=8)
    V2 = V2.astype(float); T2 = zapri.popravi(V2, zapri.zvari(V2, 0.006)[T2.astype(np.int64)]); u, i = np.unique(T2, return_inverse=True); V2, T2 = V2[u], i.reshape(-1, 3)
    lf = komponente_ploskev(T2); st = np.bincount(lf)
    if (st[lf] < 50).any():  # drobci po poenostavitvi (npr. četverec brez prostornine na stičnem oglišču) niso del telesa
        T2 = T2[st[lf] >= 50]; u, i = np.unique(T2, return_inverse=True); V2, T2 = V2[u], i.reshape(-1, 3)
    n = np.cross(V2[T2[:, 1]] - V2[T2[:, 0]], V2[T2[:, 2]] - V2[T2[:, 0]]); g = gvz(F, lo, k, V2[T2].mean(1))
    if np.median((n * g).sum(1)) < 0: T2 = T2[:, ::-1]
    print("→", len(T2)); return V2, T2


def normale(V, F):
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); O = np.zeros_like(V)
    for c in range(3): np.add.at(O, F[:, c], n)
    return e(O)


def razrezi(V, F, phi):
    """Razdeli mrežo po ničli phi (oglišča): V, F(+), F(−), izvor (+), izvor (−), robovi reza na strani (−) [a, b]."""
    phi = np.where(np.abs(phi) < 1e-5, 1e-5, phi); p = phi[F] > 0; vs = p.sum(1); mes = (vs > 0) & (vs < 3); Fm = F[mes]; pm = p[mes]
    sam = np.where(pm.sum(1) == 1, pm.argmax(1), (~pm).argmax(1)); ix = np.arange(len(Fm)); a, b, c = Fm[ix, sam], Fm[ix, (sam + 1) % 3], Fm[ix, (sam + 2) % 3]
    R = np.sort(np.r_[np.c_[a, b], np.c_[a, c]], 1); u, inv = np.unique(R, axis=0, return_inverse=True); inv = inv.ravel(); dol = np.clip(0.012 / np.maximum(np.linalg.norm(V[u[:, 0]] - V[u[:, 1]], axis=1), 1e-6), 0.002, 0.45); t = np.clip(phi[u[:, 0]] / (phi[u[:, 0]] - phi[u[:, 1]]), dol, 1 - dol)  # nov rob ni krajši od zrna GLB
    Vn = np.r_[V, V[u[:, 0]] * (1 - t)[:, None] + V[u[:, 1]] * t[:, None]]; n = len(Fm); ab, ac = len(V) + inv[:n], len(V) + inv[n:]
    ena = np.c_[a, ab, ac]; dve = np.r_[np.c_[ab, b, c], np.c_[ab, c, ac]]; ap = phi[a] > 0; d2 = np.r_[ap, ap]; st = np.flatnonzero(mes)
    ip = np.r_[np.flatnonzero(vs == 3), st[ap], np.r_[st, st][~d2]]; im = np.r_[np.flatnonzero(vs == 0), st[~ap], np.r_[st, st][d2]]
    Fp = np.vstack([F[vs == 3], ena[ap], dve[~d2]]); Fn = np.vstack([F[vs == 0], ena[~ap], dve[d2]]); rob = np.where(ap[:, None], np.c_[ab, ac], np.c_[ac, ab])
    return Vn, Fp, Fn, ip, im, rob


def baza():
    a = e(np.cross(N_REZ, [0, 0, 1.0])); b = np.cross(N_REZ, a); return a, b


def zanke(seg):
    """Usmerjeni robovi (vsako oglišče ima stopnjo 2) → zaprte zanke."""
    nas = {}
    for a, b in seg.tolist(): nas.setdefault(a, []).append(b)
    izh = []
    for z in list(nas):
        while nas.get(z):
            pot = [z]
            while True:
                b = nas[pot[-1]].pop()
                if b == pot[0]: break
                pot.append(b)
            izh.append(np.array(pot))
    return [L for L in izh if len(L) > 2]


def v_mnogokotniku(C, P):
    x, y = P[:, 0], P[:, 1]; x2, y2 = np.roll(x, -1), np.roll(y, -1); izh = np.zeros(len(C), bool)
    for s in range(0, len(C), 4000):
        c = C[s : s + 4000, None, :]; kr = (y[None] > c[..., 1]) != (y2[None] > c[..., 1]); xx = x[None] + (c[..., 1] - y[None]) * (x2 - x)[None] / np.where(y2 == y, 1e-12, y2 - y)[None]
        izh[s : s + 4000] = ((kr & (xx > c[..., 0])).sum(1) % 2) == 1
    return izh


def notri_pol(p, P):
    x, y = P[:, 0], P[:, 1]; x2, y2 = np.roll(x, -1), np.roll(y, -1); kr = (y > p[1]) != (y2 > p[1]); xx = x + (p[1] - y) * (x2 - x) / np.where(y2 == y, 1e-12, y2 - y); return int((kr & (xx > p[0])).sum() % 2)


def razpolovi(V, F, izb_robovi):
    """Razpolovi izbrane robove (ključi a*n+b, a<b); trikotniki se razdelijo skladno s sosedi."""
    E = np.sort(np.stack([F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), 2); kl = E[..., 0].astype(np.int64) * len(V) + E[..., 1]; izb = np.unique(izb_robovi)
    if not len(izb): return V, F
    je = np.isin(kl, izb); idx = np.where(je, len(V) + np.searchsorted(izb, np.where(je, kl, izb[0])), -1); V2 = np.vstack([V, (V[izb // len(V)] + V[izb % len(V)]) / 2]); O = []; vz_ = je @ np.array([1, 2, 4])
    for s in range(8):
        k = vz_ == s; (a, b, c), (x, y, z) = F[k].T, idx[k].T
        L = {0: [(a, b, c)], 1: [(a, x, c), (x, b, c)], 2: [(a, b, y), (a, y, c)], 4: [(a, b, z), (z, b, c)], 3: [(x, b, y), (a, x, y), (a, y, c)], 6: [(y, c, z), (a, b, y), (a, y, z)], 5: [(a, x, z), (x, b, c), (x, c, z)], 7: [(a, x, z), (x, b, y), (z, y, c), (x, y, z)]}[s]; O += [np.stack(t, 1) for t in L]
    return V2, np.vstack(O)


def pokrov(V, rob, korak, oznaka=None, drobno=0.12):
    """Rezna ploskev: Delaunay iz oglišč roba reza, notranje mreže točk (korak) in točk na mejah plasti (drobno, iz rastra
    oznak 0,04 mm). Točke, ki bi pokvarile robove oboda, odpadejo; obod so natanko robovi telesa (brez T-stikov)."""
    from scipy.spatial import Delaunay, cKDTree
    from skimage.measure import find_contours
    from skimage.draw import polygon as poly_ras
    a, b = baza(); u, inv = np.unique(rob, return_inverse=True); seg = inv.reshape(-1, 2); P2 = np.c_[V[u] @ a, V[u] @ b]; nb = len(P2)
    h = 0.04; lo = P2.min(0) - 0.2; n = np.ceil((P2.max(0) + 0.2 - lo) / h).astype(int) + 1; notri = np.zeros(n, bool)
    for L in zanke(seg): rr, cc = poly_ras((P2[L, 0] - lo[0]) / h, (P2[L, 1] - lo[1]) / h, notri.shape); notri[rr, cc] ^= True
    gx, gy = np.meshgrid(lo[0] + h * np.arange(n[0]), lo[1] + h * np.arange(n[1]), indexing="ij"); X3 = lambda Q: np.outer(Q[:, 0], a) + np.outer(Q[:, 1], b) + N_REZ * D_REZ
    T = []
    if oznaka is not None:
        idx = np.argwhere(notri); L = np.full(n, "", object); L[notri] = oznaka(X3(np.c_[gx[notri], gy[notri]])); im, Li = np.unique(L, return_inverse=True); Li = Li.reshape(n)
        for k, ime in enumerate(im):
            if ime == "": continue
            for c in find_contours((Li == k).astype(float), 0.5):
                if len(c) < 3: continue
                s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(c, axis=0), axis=1))] * h; t = np.arange(0, s[-1], drobno); T.append(np.c_[np.interp(t, s, c[:, 0]), np.interp(t, s, c[:, 1])] * h + lo)
    G = np.c_[gx[notri], gy[notri]][:: max(1, int((korak / h) ** 2) // 1)] if korak < 50 else np.zeros((0, 2))
    if korak < 50: G = np.c_[gx, gy].reshape(-1, 2)[:0]; gg = np.meshgrid(np.arange(lo[0], lo[0] + n[0] * h, korak), np.arange(lo[1], lo[1] + n[1] * h, korak), indexing="ij"); G = np.c_[gg[0].ravel(), gg[1].ravel()]; G = G[notri[tuple(np.clip(((G - lo) / h).round().astype(int), 0, n - 1).T)]]
    C = np.vstack(T) if T else np.zeros((0, 2))
    if len(C) and len(G): G = G[cKDTree(C).query(G)[0] > korak * 0.45]
    Q = np.vstack([C, G]) if len(C) + len(G) else np.zeros((0, 2))
    A, B = P2[seg[:, 0]], P2[seg[:, 1]]; M = (A + B) / 2; Rl = np.linalg.norm(B - A, axis=1) / 2
    if len(Q): d, j = cKDTree(M).query(Q, k=4); Q = Q[(d > Rl[j] * 1.25 + 0.02).all(1) & (d[:, 0] > 0.05)]
    def notri_t(C):  # sodo-liho pravilo z vsemi robovi reza
        izh = np.zeros(len(C), bool)
        for s0 in range(0, len(C), 3000):
            c = C[s0 : s0 + 3000, None, :]; y0, y1 = A[None, :, 1], B[None, :, 1]; kr = (y0 > c[..., 1]) != (y1 > c[..., 1])
            x = A[None, :, 0] + (c[..., 1] - y0) * (B[None, :, 0] - A[None, :, 0]) / np.where(y1 == y0, 1e-12, y1 - y0); izh[s0 : s0 + 3000] = ((kr & (x > c[..., 0])).sum(1) % 2) == 1
        return izh
    rob_k = set((np.minimum(seg[:, 0], seg[:, 1]) * 10**7 + np.maximum(seg[:, 0], seg[:, 1])).tolist())
    for it in range(8):
        X = np.vstack([P2, Q]); D = Delaunay(X); F = D.simplices.astype(np.int64); F = F[notri_t(X[F].mean(1))]
        E = np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1); ek = set((E[:, 0] * 10**7 + E[:, 1]).tolist()); manj = [k for k in rob_k if k not in ek]
        if not manj or not len(Q): break
        mk = np.array(manj); i0, i1 = mk // 10**7, mk % 10**7; Mm = (P2[i0] + P2[i1]) / 2; Rm = np.linalg.norm(P2[i0] - P2[i1], axis=1) / 2
        d, j = cKDTree(Mm).query(Q); Q = Q[d > Rm[j] * 2.0 + 0.05]
    if 0 < len(manj) <= 60 and len(Q):  # posamezni robovi oboda, ki jih ne pokvarijo notranje točke: obračanje diagonal
        F = vsili_robove(X, D.simplices.astype(np.int64), [(k // 10**7, k % 10**7) for k in manj]); F = F[notri_t(X[F].mean(1))]
        E = np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1); ek = set((E[:, 0] * 10**7 + E[:, 1]).tolist()); manj = [k for k in rob_k if k not in ek]
    if manj:  # redko: obod brez notranjih točk ne da vseh robov → earcut (vedno ohrani robove oboda)
        import mapbox_earcut as me
        Z = zanke(seg); gl = [sum(notri_pol(P2[L[0]], P2[M]) for M in Z if M is not L) for L in Z]; F = []
        for i, L in enumerate(Z):
            if gl[i] % 2: continue
            luk = [M for j, M in enumerate(Z) if gl[j] == gl[i] + 1 and notri_pol(P2[M[0]], P2[L])]; idx = np.concatenate([L] + luk)
            F.append(idx[me.triangulate_float64(P2[idx], np.cumsum([len(L)] + [len(M) for M in luk]).astype(np.uint32)).reshape(-1, 3)])
        F = np.vstack(F); X = P2; manj = []
    F = vstavi_izpuscene(F, seg, nb)
    print("  rez", len(F), "trikotnikov, manjka robov", len(manj))
    X3d = X3(X); X3d[:nb] = V[u]; nrm = np.cross(X3d[F[:, 1]] - X3d[F[:, 0]], X3d[F[:, 2]] - X3d[F[:, 0]]); F = np.where(((nrm @ N_REZ) < 0)[:, None], F[:, ::-1], F)
    F = brez_ploscatih(X3d, F); k, i = np.unique(F, return_inverse=True); return X3d[k], i.reshape(-1, 3)


def vsili_robove(X, F, robovi):
    """V triangulacijo ravnine vstavi manjkajoče robove (a, b) z obračanjem diagonal, ki jih sekajo."""
    F = [list(t) for t in F]; kr = lambda p, q, r: (X[q][0] - X[p][0]) * (X[r][1] - X[p][1]) - (X[q][1] - X[p][1]) * (X[r][0] - X[p][0])
    F = [t if kr(*t) > 0 else t[::-1] for t in F]; R = {(t[j], t[(j + 1) % 3]): i for i, t in enumerate(F) for j in range(3)}
    for a, b in robovi:
        for _ in range(200):
            if (a, b) in R or (b, a) in R: break
            sek = [(p, q) for (p, q) in R if p < q and (q, p) in R and not {p, q} & {a, b} and kr(a, b, p) * kr(a, b, q) < 0 and kr(p, q, a) * kr(p, q, b) < 0]; ob = False
            for p, q in sek:
                i, j = R[(p, q)], R[(q, p)]; c = next(v for v in F[i] if v not in (p, q)); d = next(v for v in F[j] if v not in (p, q))
                if kr(c, d, p) * kr(c, d, q) >= 0 or (len(sek) > 1 and kr(a, b, c) * kr(a, b, d) < 0 and np.random.random() < 0.5): continue  # nekonveksen štirikotnik
                for k in (i, j):
                    for m in range(3): R.pop((F[k][m], F[k][(m + 1) % 3]), None)
                F[i], F[j] = [c, p, d], [d, q, c]
                for k in (i, j):
                    if kr(*F[k]) < 0: F[k] = F[k][::-1]
                    for m in range(3): R[(F[k][m], F[k][(m + 1) % 3])] = k
                ob = True; break
            if not ob: break
    return np.array(F, np.int64)


def brez_ploscatih(X, F):
    """Trikotnik brez ploščine (tri kolinearna oglišča oboda) se ne zavrže, ker bi s sabo vzel srednje oglišče in pustil
    T-stik z robom telesa: sosednji trikotnik čez najdaljši rob se razdeli v srednjem oglišču (zamenjava roba)."""
    F = [list(t) for t in np.asarray(F, np.int64)]
    for _ in range(20):
        P = X[np.array(F)]; A = np.linalg.norm(np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0]), axis=1); ploski = np.flatnonzero(A <= 1e-6)
        if not len(ploski): break
        rob = {}
        for i, t in enumerate(F):
            for j in range(3): rob[(t[j], t[(j + 1) % 3])] = i
        zbrisi = set()
        for i in ploski:
            if i in zbrisi: continue
            t = F[i]; L = [np.linalg.norm(X[t[(j + 1) % 3]] - X[t[j]]) for j in range(3)]; j = int(np.argmax(L)); a, c, b = t[j], t[(j + 1) % 3], t[(j + 2) % 3]
            o, p, q = rob.get((c, a)), c, a  # usmerjenost ploščatega trikotnika je naključna: sosed določi smer
            if o is None or o == i: o, p, q = rob.get((a, c)), a, c
            if o is None or o == i or o in zbrisi: zbrisi.add(i); continue  # na obodu: le ploščat trikotnik brez soseda
            u = F[o]
            if p not in u or q not in u: continue  # sosed se je v tem krogu že spremenil: naslednji krog
            k = u.index(p); x = u[(k + 2) % 3]; F[o] = [p, b, x]; F[i] = [b, q, x]
            for q in (i, o):
                for j2 in range(3): rob[(F[q][j2], F[q][(j2 + 1) % 3])] = q
        F = [t for i, t in enumerate(F) if i not in zbrisi]
    P = X[np.array(F)]; A = np.linalg.norm(np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0]), axis=1)
    return np.array(F, np.int64)[A > 1e-6]


def vstavi_izpuscene(F, seg, nb):
    """Oglišča oboda, ki jih triangulacija izpusti (skoraj sovpadajoča: qhull in earcut jih združita), se vstavijo nazaj:
    trikotnik z robom a–c se razdeli v pahljačo a–m1–…–c, da je obod natanko rob telesa (brez T-stikov)."""
    F = np.asarray(F, np.int64); upor = np.zeros(nb, bool); upor[F[F < nb]] = True
    if upor.all(): return F
    nasl = dict(zip(seg[:, 0].tolist(), seg[:, 1].tolist())); F = F.tolist(); robovi = {}
    for i, t in enumerate(F):
        for j in range(3): robovi[(t[j], t[(j + 1) % 3])] = i
    for a in range(nb):
        if not upor[a] or a not in nasl or upor[nasl[a]]: continue
        ver = [a]; c = nasl[a]
        while not upor[c]: ver.append(c); c = nasl[c]
        ver.append(c)
        for p, q in ((a, c), (c, a)):
            i = robovi.get((p, q))
            if i is None: continue
            t = F[i]; j = t.index(p); r = t[(j + 2) % 3]; v = ver if p == a else ver[::-1]
            F[i] = [v[0], v[1], r]; F += [[v[k], v[k + 1], r] for k in range(1, len(v) - 1)]
            for n_ in [i] + list(range(len(F) - len(v) + 2, len(F))):
                for j2 in range(3): robovi[(F[n_][j2], F[n_][(j2 + 1) % 3])] = n_
            break
    return np.array(F, np.int64)


V_ROB = 0.02  # mm: kar je v bližini mišice ali živca toliko nad gladko beločnico, je že mišica oziroma živec


def polje_misic(d, X, M):
    """< 0 na mišicah, kitah, obroču in škripcu. Meja z beločnico leži tik nad gladko ploskvijo zrkla (zaliv zlitja pripada mišici),
    zato je beločnica pod skritimi mišicami gladka in brez dvignjenih odtisov."""
    mi = np.minimum.reduce([d[q] for q in list(M) + ["obroc", "troh"]]); zi = d["zivec"]
    return np.minimum(mi - np.minimum(d["stena"], zi), np.maximum.reduce([V_ROB - zunaj(X), mi - 0.6, mi - zi]))


def polje_zivca(d, X):
    """< 0 na vidnem živcu; razširjeni začetek ovojnice ob izstopu pripada živcu, meja z beločnico je gladek krog na zrklu."""
    return np.minimum(d["zivec"] - d["stena"], np.maximum(V_ROB - zunaj(X), d["zivec"] - 1.0))


def oznaka_stene(X, M, d=None):
    """Del na rezu ali površini telesa: po polju, v katerem je točka najgloblje (in po plasti stene)."""
    d = d or deli_telesa(X, M); kl = ["stena", "sarenica", "zivec", "obroc"] + list(M) + ["troh"]; A = np.stack([d[k] for k in kl]); j = A.argmin(0); ime = np.array(kl, object)[j]
    out = np.full(len(X), "misice", object); out[ime == "sarenica"] = "sarenica"; out[ime == "zivec"] = "vidni-zivec"
    nad = zunaj(X) > 0; out[(ime == "stena") & nad & (polje_misic(d, X, M) < 0)] = "misice"; ob_ziv = (ime == "stena") & nad & (out != "misice") & (polje_zivca(d, X) < 0); out[ob_ziv] = "vidni-zivec"
    st = (ime == "stena") & ~ob_ziv & ~(nad & (polje_misic(d, X, M) < 0)); Xs = X[st]; O = zunaj(Xs); ts, tu, tr_, T, th, ph, ap, af = plasti(Xs); g = -O
    s, rho, _, _ = zivec_koord(Xs); _, jed, _ = r_zivca(s); kan = (np.abs(s + 1.3) < 1.5) & (rho < np.where(g > ts * 0.35, jed, jed + 0.25))  # papila in kanal beločnice: živec
    lab = np.where(th < meja_roz(g / T), "rozenica", np.where(g < ts, "belocnica", np.where((g < ts + tu + 0.02) | (th < ora(ph)), "zilnica", "mreznica"))).astype(object); lab[kan & (g > ts * 0.2)] = "vidni-zivec"; out[st] = lab
    return out


TH_KOR = 35.6  # od TH_ZAK (mere.py: Schwalbejeva črta) do korena šarenice (TH_KOR) je notranja stena sprednjega prekata zakotje s trabekli


def razdeli_telo(Vc, Nc, M):
    """Del in tkivo za trikotnike telesa (težišča Vc, normale Nc)."""
    d = deli_telesa(Vc, M); kl = ["stena", "sarenica", "zivec", "obroc"] + list(M) + ["troh"]; A = np.stack([d[k] for k in kl]); ime = np.array(kl, object)[A.argmin(0)]
    del_ = np.full(len(Vc), "misice", object); tk = np.full(len(Vc), "mišica", object)
    O = zunaj(Vc); ts, tu, tr_, T, th, ph, ap, af = plasti(Vc); zun = O > -T / 2; st = ime == "stena"
    for m, dl, t in ((st & zun & (th < TH_LIM + 0.4), "rozenica", "roženica"), (st & zun & (th >= TH_LIM + 0.4), "belocnica", "beločnica"), (st & ~zun & (th < TH_ZAK), "rozenica", "roženica-n"), (st & ~zun & (th >= TH_ZAK) & (th < TH_KOR), "belocnica", "zakotje"),
                     (st & ~zun & (th >= TH_KOR) & (th < ora(ph)), "zilnica", "ciliarnik"), (st & ~zun & (th >= ora(ph)), "mreznica", "mrežnica"), (st & ~zun & (ap < R_PAP + 0.05), "vidni-zivec", "papila"),
                     (ime == "sarenica", "sarenica", "šarenica"), (ime == "zivec", "vidni-zivec", "živec")):
        del_[m] = dl; tk[m] = t
    m = (ime == "stena") & (O > 0) & (polje_zivca(d, Vc) < 0); del_[m] = "vidni-zivec"; tk[m] = "živec"
    m = np.isin(ime, ["stena", "zivec"]) & (O > 0) & (polje_misic(d, Vc, M) < 0); del_[m] = "misice"; tk[m] = "mišica"
    konec = (np.abs(d["vrh"]) < 0.05) & (Nc @ -OS_ORB > 0.85); del_[konec & (ime == "zivec")] = "vidni-zivec"; tk[konec] = "konec"
    c, t = M["obliquus-superior"].troh; _, kx = troh_sdf(Vc, (c, t)); w = e(e(c) - t * (e(c) @ t)); w = e(w + np.array([-0.3, 0.2, 0])); tk[(np.abs(kx) < 0.05) & (Nc @ w > 0.85) & (ime == "troh")] = "konec"
    for k in ("obliquus-inferior",):  # zgornja poševna se začne na kitnem obroču: brez odreza
        x = M[k]; D, s, *_ = x.sdf(Vc, vse=True); tk[(np.abs(s) < 0.06) & (Nc @ -x.T[0] > 0.85) & (D < 0.1)] = "konec"
    return del_, tk


def zgosti_rez(V, F, phi, naj, na_ploskev):
    """Trikotnikom zrkla ob ravnini reza razpolovi robove, daljše od naj (mm): gost obod reza, da tanka žilnica na rezu ni črtkana."""
    for _ in range(3):
        f = phi(V) > 0; m = f[F].any(1) & ~f[F].all(1) & (np.linalg.norm(V[F[:, 0]], axis=1) < 12.6); E = np.sort(np.r_[F[m][:, [0, 1]], F[m][:, [1, 2]], F[m][:, [2, 0]]], 1); E = E[np.linalg.norm(V[E[:, 0]] - V[E[:, 1]], axis=1) > naj]
        if not len(E): break
        n = len(V); V, F = razpolovi(V, F, E[:, 0].astype(np.int64) * n + E[:, 1]); V[n:] = na_ploskev(V[n:])
    return V, F


def zgosti_oro(V, F, naj, na_ploskev):
    """Pas ob ori serrati: robove, daljše od naj (mm), razpolovi, da so zalivi gladki tudi na redki mreži telefona."""
    for _ in range(3):
        th, ph = koti(V); b = (np.abs(th - 62.0) < 2.4) & (zunaj(V) < -0.25); m = b[F].any(1); E = np.sort(np.r_[F[m][:, [0, 1]], F[m][:, [1, 2]], F[m][:, [2, 0]]], 1); E = E[np.linalg.norm(V[E[:, 0]] - V[E[:, 1]], axis=1) > naj]
        if not len(E): break
        n = len(V); V, F = razpolovi(V, F, E[:, 0].astype(np.int64) * n + E[:, 1]); V[n:] = na_ploskev(V[n:])
    return V, F


def _na_zrklo(d):
    """Točke zunanje ploskve zrkla v smereh d (Newton po polju)."""
    t = np.full(len(d), 11.8)
    for _ in range(25): t = t - zunaj(d * t[:, None]) * 0.9
    return d * t[:, None]


def _karta_zrkla(P): d = e(P); th = np.arccos(np.clip(d[:, 2], -1, 1)); return e(P[:, :2]) * (11.8 * th)[:, None]


def _iz_karte_zrkla(Q): r = np.hypot(*Q.T); th = r / 11.8; u = Q / (r[:, None] + 1e-12); return _na_zrklo(np.c_[u * np.sin(th)[:, None], np.cos(th)])


def _karta_zivca(P):
    s, _, T, i = zivec_koord(P); q = P - ZIVEC[i]; w = np.cross(T, N_REZ); ps = np.arctan2(q @ N_REZ, dot(q, w)); return np.c_[ps * 2.2, s]


def _iz_karte_zivca(Q):
    i = np.clip(np.searchsorted(S_ZIVEC, Q[:, 1] + S_IZSTOP), 1, len(ZIVEC) - 2); T = e(ZIVEC[i + 1] - ZIVEC[i - 1]); w = e(np.cross(T, N_REZ)); n = np.cross(w, T); n *= np.sign(n @ N_REZ)[:, None]
    ps = Q[:, 0] / 2.2; return ZIVEC[i] + (np.cos(ps)[:, None] * w + np.sin(ps)[:, None] * n) * r_zivca(Q[:, 1])[0][:, None]


_IZ_T = e(D_IZSTOP); _IZ_A = e(np.cross([0, 1.0, 0], _IZ_T)); _IZ_B = np.cross(_IZ_T, _IZ_A)  # ravnina ob izstopu živca


def _karta_izstopa(P): return np.c_[P @ _IZ_A, P @ _IZ_B]


def _iz_karte_izstopa(Q):
    """Zapora za izstopom živca: nadaljevanje beločnice, proti sredini plitvo ugreznjena sitasta plošča (lamina cribrosa)."""
    z = np.sqrt(np.maximum(np.linalg.norm(D_IZSTOP) ** 2 - (Q**2).sum(1), 1)); S = _na_zrklo(e(Q[:, :1] * _IZ_A + Q[:, 1:] * _IZ_B + z[:, None] * _IZ_T)); c = _karta_izstopa(D_IZSTOP[None])[0]
    t = np.clip((1.75 - np.linalg.norm(Q - c, axis=1)) / 0.9, 0, 1); return S - e(S) * (0.32 * t * t * (3 - 2 * t))[:, None]


def _neto(R):
    """Usmerjeni robovi (a, b) brez parov, ki se izničijo (a→b in b→a)."""
    from collections import Counter
    c = Counter(map(tuple, R.tolist())); return Counter({(x, y): k - c.get((y, x), 0) for (x, y), k in c.items() if k > c.get((y, x), 0)})


def _dopolni(ost, obr, F, P, g, X):
    F, P, g = F.tolist(), list(P), list(g)
    def ix(a):
        a = int(a)
        if a not in obr: obr[a] = len(P); P.append(X[a]); g.append(a)
        return obr[a]
    for L in zanke(np.array(ost, np.int64)): L = [ix(a) for a in L]; F += [[L[0], L[q], L[q + 1]] for q in range(1, len(L) - 1)]
    return np.array(F, np.int64), np.array(P), np.array(g)


def _trak(seg, Y):
    """Zanka (robova loka in kratka konca na rezu) → trak trikotnikov med lokoma; rob traku so natanko robovi seg."""
    L = max(zanke(seg), key=len); O = zunaj(Y[L]); ph = np.unwrap(np.arctan2(Y[L, 1], Y[L, 0])); n = len(L); sr = np.abs(O + 0.36) + 1e-6 * np.arange(n); konca = []
    x = Y[L, 0]
    for m in (x < 0, x > 0): konca.append(int(np.flatnonzero(m)[np.argmin(sr[m])]))
    i, j = sorted(konca); A = list(L[i : j + 1]); B = [*L[j:], *L[: i + 1]][::-1]; kot_ = lambda v: np.arctan2(np.abs(Y[v] @ N_REZ - D_REZ), Y[v][0]); smer = 1 if kot_(A[-1]) > kot_(A[0]) else -1; F = []; a = b = 0
    while a < len(A) - 1 or b < len(B) - 1:
        if b == len(B) - 1 or (a < len(A) - 1 and smer * kot_(A[a + 1]) <= smer * kot_(B[b + 1])): F.append([A[a], A[a + 1], B[b]]); a += 1
        else: F.append([A[a], B[b + 1], B[b]]); b += 1
    return np.array([t for t in F if len(set(t)) == 3], np.int64)


def podloge(telo, rez, korak):
    """Ploskve, ki jih pokrije drug del, da je vsak del cel tudi sam (skupina »Ovojnice zrkla« skrije mišice): beločnica pod
    narastišči in živec pod kitnim obročem (»podloga«) ter stik roženice z beločnico (»stik«, neprozoren rob za prozorno
    roženico). Rob vsake ploskve so natanko robovi med deloma na mreži, za spodnjo polovico in pokrov posebej."""
    V, Ft, lid = telo["V"], telo["F"], np.char.endswith(telo["tk"].astype(str), "-p"); izh = []
    for h in (False, True, None):  # None: vse telo brez reza (zapora za izstopom živca, vidna le v celoti)
        F = Ft if h is None else np.vstack([Ft[lid == h], (rez["F"][:, ::-1] if h else rez["F"]) + len(V)]); X = np.vstack([V, rez["V"]]); dl = (telo["del_"] if h is None else np.r_[telo["del_"][lid == h], rez["del_"]]).astype(str)
        _, i0, inv = np.unique(np.round(X, 6), axis=0, return_index=True, return_inverse=True); inv = inv.ravel(); X = X[i0]; F = inv[F]; n = len(X)
        R = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; kl = R[:, 0] * n + R[:, 1]; ob = R[:, 1] * n + R[:, 0]; tf = np.tile(np.arange(len(F)), 3); o = np.argsort(kl); j = np.clip(np.searchsorted(kl[o], ob), 0, len(o) - 1); ok = kl[o][j] == ob; sos = np.where(ok, dl[tf[o][j]], "")
        moj = dl[tf]; predznak = 1 if h else -1
        for ime, m, naprej, nazaj, kor in (("belocnica", (moj == "misice") & (sos == "belocnica"), _karta_zrkla, _iz_karte_zrkla, korak), ("vidni-zivec", (moj == "misice") & (sos == "vidni-zivec"), _karta_zivca, _iz_karte_zivca, korak), ("stik", (moj == "rozenica") & (sos == "belocnica"), None, None, 99)) if h is not None else (("izstop", (moj == "vidni-zivec") & (sos == "belocnica"), _karta_izstopa, _iz_karte_izstopa, korak * 0.25),):
            E = R[m]
            if not len(E): print("  podloga", ime, "prazna"); continue
            u, i = np.unique(E, return_inverse=True); i = i.reshape(-1, 2); st = np.bincount(i[:, 0], minlength=len(u)) - np.bincount(i[:, 1], minlength=len(u)); print("  podloga", ime, "pokrov" if h else "spodaj", len(E), "nesklenjeno", int(np.abs(st).sum()), end="")
            Y = X[u]; ovij = (lambda Q: np.c_[np.where(Q[:, 0] / 2.2 * predznak < -0.5, Q[:, 0] + predznak * 2.2 * 2 * np.pi, Q[:, 0]), Q[:, 1]]) if ime == "vidni-zivec" else (lambda Q: Q); naprej2 = lambda Z, f=naprej, o_=ovij: o_(f(Z))
            if ime == "stik":  # trak med zunanjim in notranjim robom roženice, oglišča obeh robov po vrsti (kot okoli osi)
                Fp = _trak(i, Y); P = Y; t = "stik-p" if h else "stik"; print("   trak", len(Fp), "robov brez para", len(_neto(np.r_[Fp[:, [0, 1]], Fp[:, [1, 2]], Fp[:, [2, 0]]]) - _neto(i)))
                izh.append(dict(vrsta="podloga", V=P, F=Fp, N=normale(P, Fp), del_=np.full(len(Fp), "belocnica", object), tk=np.full(len(Fp), t, object))); continue
            Q2 = naprej2(Y)
            a, b = baza(); Y2 = np.outer(Q2[:, 0], a) + np.outer(Q2[:, 1], b) + N_REZ * D_REZ; Vp, Fp = pokrov(Y2, i, kor); q = np.c_[Vp @ a, Vp @ b]
            from scipy.spatial import cKDTree
            dd, jj = cKDTree(Q2).query(q); na = dd < 1e-9; P = np.empty((len(q), 3)); P[na] = Y[jj[na]]
            if (~na).any(): P[~na] = nazaj(q[~na])
            g = np.where(na, u[jj], n + np.arange(len(q))); usm = lambda F: _neto(g[np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]]); S = _neto(E); B = usm(Fp)  # g: ključ oglišča (telo) ali svoj
            if sum((B & S).values()) < sum(1 for x, y in B if (y, x) in S): Fp = Fp[:, ::-1]; B = usm(Fp)
            ost = _neto(np.array(list(S.elements()) + [(y, x) for x, y in B.elements()], np.int64).reshape(-1, 2))  # oglišča oboda, ki v karti sovpadejo, je triangulacija izpustila: manjkajoči drobci kot pahljače
            if ost: obr = {int(a_): q_ for q_, a_ in enumerate(g)}; Fp, P, g = _dopolni(list(ost.elements()), obr, Fp, P, g, X)
            print("   dopolnjeno", len(ost), "robov brez para", len(usm(Fp) - S) + len(S - usm(Fp)))
            for _ in range(5 if ime != "izstop" else 0):  # notranji robovi, daljši od koraka, se razpolovijo in potegnejo na ploskev
                R2 = np.sort(np.r_[Fp[:, [0, 1]], Fp[:, [1, 2]], Fp[:, [2, 0]]], 1); r_, st_ = np.unique(R2, axis=0, return_counts=True); r_ = r_[(st_ == 2) & (np.linalg.norm(P[r_[:, 0]] - P[r_[:, 1]], axis=1) > korak)]
                if nazaj is None or not len(r_): break
                m0 = len(P); P, Fp = razpolovi(P, Fp, r_[:, 0].astype(np.int64) * m0 + r_[:, 1]); P[m0:] = nazaj(naprej2(P[m0:]))
            t = "podloga" + ("-p" if h else ""); Nn = normale(P, Fp)
            if ime == "belocnica": Nn = grad(zunaj, P)
            if ime == "izstop": ime, t = "belocnica", "stik"
            izh.append(dict(vrsta="podloga", V=P, F=Fp, N=Nn, del_=np.full(len(Fp), ime, object), tk=np.full(len(Fp), t, object)))
    return izh


def vlakna(na_odr, rng):
    """Zonularna vlakna: vsako izhaja iz grebena ciliarnega odrastka (72) in se v pahljači pripne na kapsulo leče spredaj,
    ob ekvatorju in zadaj; nobeno se ne konča prosto nad pars plana. na_odr: vlaken na odrastek."""
    P = []; DR = [(38.6, 62, 0.0), (39.6, -58, 0.35), (39.2, 8, -0.3), (38.0, 78, 0.45), (40.4, -74, -0.4)][:na_odr]  # (kot sidra na grebenu, kot na zaobljenem ekvatorju, odmik smeri)
    for i in range(72):
        for th0, psi, od in DR:
            ph = 2 * np.pi * (i + 0.05 * rng.normal()) / 72; t = np.radians(th0 + rng.normal() * 0.35); d = e(np.array([np.sin(t) * np.cos(ph), np.sin(t) * np.sin(ph), np.cos(t) * SZ]))
            q = np.linspace(5, 12, 2801); w, O, T = stena(np.outer(q, d)); A = d * (q[np.argmax(w < 0)] + 0.10)
            f2 = ph + (od + rng.normal() * 0.12) * 2 * np.pi / 72; ps = np.radians(psi + rng.normal() * 5); rr = R_EKV - 0.05
            B = np.array([(LECA_H + rr * np.cos(ps)) * np.cos(f2), (LECA_H + rr * np.cos(ps)) * np.sin(f2), LECA_ZE + rr * np.sin(ps)]); P.append((A, B))
    return P


def cevke(P, r=0.02):
    """Vlakna kot tristrane zaprte cevke."""
    V, F = [], []
    for A, B in P:
        t = e(B - A); u = e(np.cross(t, [0.3, 0.2, 0.9])); w = np.cross(t, u); k = len(V)
        for c in (A, B):
            for j in range(3): a = j * 2 * np.pi / 3; V.append(c + r * (np.cos(a) * u + np.sin(a) * w))
        for j in range(3): j1 = (j + 1) % 3; F += [[k + j, k + j1, k + 3 + j1], [k + j, k + 3 + j1, k + 3 + j]]
        F += [[k, k + 2, k + 1], [k + 3, k + 4, k + 5]]
    return np.array(V), np.array(F)


def main(m, naprava):
    c = CILJ[naprava]; z = np.load(f"{m}/polja.npz"); M = pickle.load(open(f"{m}/misice.pkl", "rb")); k = float(z["K"]); kosi = []; phiF = lambda V: V @ N_REZ - D_REZ
    def telo_kos(Fd, lo, cilj, imena):
        V, F = zaprta(Fd, lo, k, cilj); Nv = normale(V, F); gg = gvz(Fd, lo, k, V); w = np.clip((Nv * gg).sum(1), 0, 1)[:, None] ** 2; Nv = e(Nv * (1 - 0.5 * w) + gg * 0.5 * w)
        def meja_misic(X):  # rob mišic in kit na beločnici: razlika polj, da je meja delov gladka (učne barve)
            return np.clip(polje_misic(deli_telesa(X, M), X, M), -1, 1)
        def meja_zivca(X):  # izstop živca na zunanji ploskvi
            _, O, T = stena(X); return np.clip(np.maximum.reduce([polje_zivca(deli_telesa(X, M), X), -3 * (O + T / 2), np.linalg.norm(X - D_IZSTOP, axis=1) - 6]), -1, 1)
        def meja_papile(X):
            _, O, T = stena(X); return np.clip(np.maximum(kot_do(X, D_PAP) * 0.1955 - R_PAP - 0.05, 3 * (O + T / 2)), -1, 1)
        na_telo = lambda X: X - gvz(Fd, lo, k, X) * np.clip(vz(Fd, lo, k, X), -0.06, 0.06)[:, None]
        if imena == "telo": V, F = zgosti_oro(V, F, c["ora"], na_telo)
        kt = lambda g: lambda X: g(*koti(X))
        def notri(kot_m):  # meja samo na notranji steni prekata (ne reže šarenice in zunanje ploskve)
            def g(X): w, O, T = stena(X); return np.maximum.reduce([koti(X)[0] - kot_m, 3 * (O + T / 2), 3 * (w - np.where(np.hypot(X[:, 0], X[:, 1]) < 6.6, sarenica(X), 9.0))])
            return g
        for meja in (kt(lambda th, ph: th - (TH_LIM + 0.4)), kt(lambda th, ph: th - ora(ph)), notri(TH_ZAK), notri(TH_KOR), meja_misic, meja_zivca, meja_papile) if imena == "telo" else ():  # gladke meje delov: limbus (stožec), ora serrata, zakotje, mišice
            th = meja(V); th = np.where(np.abs(th) < 0.01, 0.01, th); V, Fa, Fb, *_ = razrezi(V, F, th); F = np.vstack([Fa, Fb]); u_, i_ = np.unique(F, return_inverse=True); V, F = V[u_], i_.reshape(-1, 3)
            Nv = normale(V, F); gg = gvz(Fd, lo, k, V); w = np.clip((Nv * gg).sum(1), 0, 1)[:, None] ** 2; Nv = e(Nv * (1 - 0.5 * w) + gg * 0.5 * w)
        V, F = zgosti_rez(V, F, phiF, c["obod"], na_telo); Nv = normale(V, F); gg = gvz(Fd, lo, k, V); w = np.clip((Nv * gg).sum(1), 0, 1)[:, None] ** 2; Nv = e(Nv * (1 - 0.5 * w) + gg * 0.5 * w)
        f = phiF(V); m = np.abs(f) < 0.004; V[m] += np.outer(np.where(f[m] >= 0, 0.004, -0.004) - f[m], N_REZ)  # nobeno oglišče ne leži na ravnini
        Vn, Fp, Fn, ip, im, rob = razrezi(V, F, phiF(V))
        Nn = normale(Vn, np.vstack([Fp, Fn])); Nn[: len(Nv)] = Nv; return Vn, Fp, Fn, ip, im, rob, Nn, F
    print("telo", end=""); V, Fp, Fn, ip, im, rob, Nv, F0 = telo_kos(z["U"], z["lo"], c["telo"], "telo")
    Ft = np.vstack([Fp, Fn]); Vc = V[Ft].mean(1); Nc = e(np.cross(V[Ft[:, 1]] - V[Ft[:, 0]], V[Ft[:, 2]] - V[Ft[:, 0]])); del_, tk = razdeli_telo(Vc, Nc, M); lid = np.r_[np.ones(len(Fp), bool), np.zeros(len(Fn), bool)]
    tk = np.where(lid & (tk != "konec"), tk + "-p", tk); tk = np.where(lid & (tk == "konec"), "konec-p", tk)
    kosi.append(dict(vrsta="telo", V=V, F=Ft, N=Nv, del_=del_, tk=tk))
    Vr, Fr = pokrov(V, rob, c["rez"], lambda X: oznaka_stene(X, M), c["rob"]); dr = oznaka_stene(Vr[Fr].mean(1), M); kosi.append(dict(vrsta="rez", V=Vr, F=Fr, N=np.tile(N_REZ, (len(Vr), 1)), del_=dr, tk=np.where(dr == "rozenica", "rez-prozorno", "rez").astype(object)))
    kosi += podloge(kosi[0], kosi[1], c["pod"])
    for ime, Fd, lo, cilj, dl, t, trez in (("leca", z["L"], z["loL"], c["leca"], "leca", "leča", "rez-prozorno"), ("stekl", z["S"], z["loS"], c["stekl"], "steklovina", "steklovina", "rez-steklovina")):
        print(ime, end=""); V, Fp, Fn, ip, im, rob, Nv, _ = telo_kos(Fd, lo, cilj, None); Ft = np.vstack([Fp, Fn]); lid = np.r_[np.ones(len(Fp), bool), np.zeros(len(Fn), bool)]
        kosi.append(dict(vrsta="telo", V=V, F=Ft, N=Nv, del_=np.full(len(Ft), dl, object), tk=np.where(lid, t + "-p", t).astype(object)))
        Vr, Fr = pokrov(V, rob, c["rez"] * 1.6); kosi.append(dict(vrsta="rez", V=Vr, F=Fr, N=np.tile(N_REZ, (len(Vr), 1)), del_=np.full(len(Fr), dl, object), tk=np.full(len(Fr), trez, object)))
    P = vlakna(c["vlakna"], np.random.default_rng(3)); Q = []; lidv = []
    for A, B in P:  # vlakno, ki seka ravnino, se konča na njej
        a, b = phiF(A), phiF(B)
        if a * b < 0: X = A + (B - A) * a / (a - b); Q += [(A, X - (B - A) * 0.002 * np.sign(a)), (X + (B - A) * 0.002 * np.sign(a), B)]; lidv += [a > 0, b > 0]
        else: Q.append((A, B)); lidv.append(a > 0)
    for s in (True, False):
        Vv, Fv = cevke([q for q, l in zip(Q, lidv) if l == s], c["rv"]); kosi.append(dict(vrsta="telo", V=Vv, F=Fv, N=normale(Vv, Fv), del_=np.full(len(Fv), "leca", object), tk=np.full(len(Fv), "vlakna-p" if s else "vlakna", object)))
    from sum import ocisti, UTEZI
    vsi = np.vstack([x["V"][np.unique(x["F"])] for x in kosi]); sr = (vsi.max(0) + vsi.min(0)) / 2; r = float(np.abs(vsi - sr).max()) * 1.0001
    for x in kosi:  # podloge: isti celi položaji kot v zapisi (sum.py), dokler si trikotniki še delijo oglišča (pred UV)
        if x["vrsta"] != "podloga": continue
        nova = []; F = ocisti(np.round((x["V"] - sr) / r * 32767).astype(np.int64), x["F"], nova); del_, tk_ = x["del_"][0], x["tk"][0]
        for q in nova: x.update(V=np.vstack([x["V"], UTEZI @ x["V"][q]]), N=np.vstack([x["N"], e(x["N"][q].sum(0))]))
        print("podloga", del_, tk_, "dodanih oglišč", len(nova)); x.update(F=F, del_=np.full(len(F), del_, object), tk=np.full(len(F), tk_, object))
    for x in kosi: print(x["vrsta"], len(x["F"]), dict(zip(*np.unique(x["tk"], return_counts=True))))
    pickle.dump(dict(kosi=kosi), open(f"{m}/mreza-{naprava}.pkl", "wb"))


if __name__ == "__main__": main(*sys.argv[1:3])
