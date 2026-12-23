"""Pljuča 56, korak 3: vodotesne mreže (Manifold) iz polj: režnji, drevesi celote (osrednji del in cevi po segmentih) in prereza.
Raba: iz teksture (main(mapa, naprava) vrne {ime: (telo, mreža polja, polje)})."""
import pickle, numpy as np, fast_simplification as fs, manifold3d as mf
from skimage.measure import marching_cubes
from scipy.ndimage import gaussian_filter as gf
from scipy.spatial import cKDTree
from orodja import *
from reznji import GL, REZNJI
from drevo import SEG, P_AR, P_VE

CILJ = {"racunalnik": dict(reznji=13500, sapnik=15000, bronhiji=9000, arterija=7000, vena=6500, seg=(5, 6.5), drobne=(5, 2.7), sapnikP=10000, bronhijiP=25000, arterijaP=11000, venaP=11000, tex=2560),
        "telefon": dict(reznji=2750, sapnik=3000, bronhiji=1900, arterija=1800, vena=1700, seg=(4, 20.0), drobne=(5, 7.5), sapnikP=2400, bronhijiP=4800, arterijaP=3000, venaP=2500, tex=1024)}
GC = Mreza((-60, -40, -40), (78, 176, 74), 0.62)  # osrednja debla celote
GR = Mreza((-124, -146, -18), (122, 148, 14), 0.45)  # plošča ob ravnini prereza
NAJ = .80  # veje prereza s tanjšim začetkom so samo naslikane
VR = {"a": "A", "v": "V"}


def tri(m): x = m.to_mesh(); return np.asarray(x.vert_properties, float)[:, :3], np.asarray(x.tri_verts, np.int64)


def mreza(G, F, cilj, ime, najm=300, eno=False, tiho=False, agrs=(4, 3, 5, 7, 2, 1)):
    """Izoploskev 0 → poenostavljeno zaprto telo; ostanejo le kosi z več kot `najm` trikotniki (eno: samo največji)."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    F = F.copy(); F[0] = F[-1] = 9; F[:, 0] = F[:, -1] = 9; F[:, :, 0] = F[:, :, -1] = 9; V, T, _, _ = marching_cubes(F, 0.0, method="lewiner", allow_degenerate=False); V = V * G.k + G.lo; T = T.astype(np.int64)
    E = np.r_[T[:, :2], T[:, 1:]]; _, l = connected_components(coo_matrix((np.ones(len(E), np.int8), (E[:, 0], E[:, 1])), (len(V),) * 2), directed=False); s = np.bincount(l[T[:, 0]], minlength=l.max() + 1); T = T[s[l[T[:, 0]]] >= (s.max() if eno else najm)]; u, T = np.unique(T, return_inverse=True); V = V[u]; T = T.reshape(-1, 3)
    vol = np.einsum("ij,ij->i", V[T[:, 0]], np.cross(V[T[:, 1]], V[T[:, 2]])).sum(); T = T if vol > 0 else T[:, ::-1]; n0 = len(T)
    m = None
    for agr in agrs:  # poenostavitev se včasih ustavi nad ciljem: obvelja najmanjša mnogoterna mreža
        W, Q = V.astype(np.float32), T.astype(np.uint32)
        for _ in range(14):
            if len(Q) <= cilj * 1.03: break
            W, Q = fs.simplify(W, Q, target_count=int(cilj), agg=agr); Q = Q.astype(np.uint32)
        k = mf.Manifold(mf.Mesh(W.astype(np.float32), Q))
        if k.status() == mf.Error.NoError and k.num_tri() > 0 and (m is None or k.num_tri() < m.num_tri()): m = k
        if m is not None and (m.num_tri() <= cilj * 1.12 or len(agrs) == 3): break  # pri odprtem drevesu prereza velja prva: močnejša poenostavitev med vejicami potegne opne
    if m is None: raise SystemExit(f"{ime}: mreža ni mnogoterna")
    if not tiho: print(f"{ime}: {n0} → {m.num_tri()} trikotnikov, kosov {len(m.decompose())}", flush=True)
    return m


def vzorci(G, H, F, zunaj=9.0):
    lo, hi = H.lo, H.lo + H.k * (np.array(H.n) - 1)
    def f(P): v = H.vz(F, P); return np.where(((P >= lo) & (P <= hi)).all(1), v, zunaj)
    return G.po_kosih(f)


# ---------- hrustanec: obročki v obliki črke C (sapnik), obročki in ploščice (bronhiji)
class Hrustanec:
    def __init__(s, br, bg=()):
        s.kar = True
        A, S, R, K, D, Z_ = [], [], [], [], [], []
        for ime, (p, r) in list(br.items()) + [("g", (x[0], x[1])) for x in bg]:
            
            if ime == "intermedius": continue
            if ime == "desni-glavni": q, u = br["intermedius"]; j = np.linalg.norm(p - q[0], axis=1).argmin(); p, r = np.vstack([p[:j], q]), np.r_[r[:j], u]  # obročki tečejo zvezno do srednjega bronhija
            L = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; A.append(p); S.append(L + 37.0 * len(A)); Z_.append(np.full(len(p), 37.0 * len(A))); R.append(r); K.append(np.full(len(p), 0 if ime == "sapnik" else 1 if ime != "g" else 3)); D.append(e(np.gradient(p, axis=0)))
        s.A, s.S, s.R, s.K, s.D = np.vstack(A), np.concatenate(S), np.concatenate(R), np.concatenate(K), np.vstack(D); s.T = cKDTree(s.A); s.zac = np.concatenate(Z_)

    def __call__(s, P):
        """obroček 0–1, višina (mm), kot od zadnje stene (−1 zadaj … 1 spredaj), polmer, vrsta, smer osi"""
        d, j = s.T.query(P, workers=4); q = P - s.A[j]; D = s.D[j]; t = (q * D).sum(1); q = q - D * t[:, None]; rad = np.linalg.norm(q, axis=1) + 1e-6; k = s.K[j]; zad = np.array([0, 0, 1.0]) - D * D[:, 2:3]; zad = e(zad); c = (q * zad).sum(1) / rad; S = s.S[j] + t; per = np.select([k == 0, k == 1, k == 2], [5.3, 4.7, 4.2], 3.4)
        S = S + (sum3(P, 13, 2, 3) - .5) * np.select([k == 0, k == 1], [3.2, 2.6], 3.2); f = S / per; g = np.abs(f - np.round(f)) * 2; ob = st(.74, .50, g)
        ob = ob * np.where(k == 0, st(61.6, 62.4, P[:, 1]), np.where(k == 1, st(7.0, 8.5, s.S[j] + t - s.zac[j]) if s.kar else 1.0, 1.0)); x = np.abs(P[:, 0] - 2); y = P[:, 1] + (sum3(P, 6, 2, 21) - .5) * 1.0
        kar = np.where((k <= 1) & (y < 62), np.maximum(.9 * st(1.6, -1.2, x - (.3 + 5.5 * np.clip((y - 42) / 16, 0, 1) ** 2.4)) * st(41, 46, y) * st(60.2, 58.4, y), .95 * st(56.2, 57.7, y + .24 * x) * st(60.6, 59.4, y + .10 * x)), 0) if s.kar else 0 * ob; ob = np.maximum(ob, kar)  # zadnji obroček in kobilica razcepišča (carina)
        w = np.where(k <= 1, st(-.82, -.62, c), st(.40, .56, sum3(P, 5.5, 2, 60 + 9)))  # zadaj membranska stena; v lobarnih bronhijih nepravilne ploščice
        return ob * w, np.select([k == 0, k == 1, k == 2], [.85, .62, .38], .16) * np.clip(s.R[j] / 4, .2, 1), c, s.R[j], k, D


def cevi(G, poti, stena=None, zlij=.5, votla=0.0, globoko=0):
    """Zunanje polje (in svetlina) za poti [(p, r)] po padajoči debelini."""
    O = G.prazno(); L = G.prazno() if stena else None
    for p, r in sorted(poti, key=lambda x: -x[1].max()):
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; zl = np.clip(r * (.25 + zlij * np.exp(-s / (1.4 * r[0]))), .05, 2.6); G.cev(O, p, r, zl)
        if stena and r.max() > votla: q = s <= (globoko or 1e9); G.cev(L, p[q], np.maximum(r - stena(r), .10)[q], (zl * .9)[q])
    return O, L


def odcep(p, r, meja=.85):
    """Debla se stanjšajo pod ločljivost mreže: debeli del gre v polje, tanki rep postane cev."""
    i = np.flatnonzero(r < meja)
    if not len(i) or i[0] > len(p) - 5: return (p, r), None
    i = max(i[0], 1); return (p[: i + 3], r[: i + 3]), (p[i - 1 :], r[i - 1 :])


def dolz(p): return np.linalg.norm(np.diff(p, axis=0), axis=1).sum()


def drobne_bronhije(P, O, naprava):
    """Bronhioli prereza: polne cevke na rezni ploskvi od stene starševske veje do konca, kjer se potopijo v tkivo."""
    rp = naprava == "racunalnik"
    for x in P["bg"]:
        p, r = x[0] * [1, 1, 0], x[1]
        if not rp and dolz(p) < 8.5: continue
        n = np.flatnonzero(GR.vz(O, p) < -.30); a = n[-1] if len(n) else 0; p, r = p[a:], np.maximum(r[a:] * 1.12, .33 if rp else .46)
        if len(p) < 6: continue
        s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; k = st(s[-1] - 5, s[-1], s); p[:, 2] = -.1 * r - .75 * r * k; yield p, r * (1 - .35 * k)


SAP_STENA = lambda r: np.clip(.17 * r + .16, .24, 1.55)
SAP_STENA_P = lambda r: np.clip(.19 * r + .20, .28, 2.05)


def dihalno(G, X, veje, prerez=False):
    """Sapnik in bronhiji: zadnja stena sapnika je sploščena, hrustanec se dviga iz stene."""
    O, L = cevi(G, list(X["br"].values()) + veje, SAP_STENA_P if prerez else SAP_STENA, .55); H = Hrustanec(X["br"], [x for x in X["bg"] if x[1].max() >= NAJ])
    I = np.argwhere(np.abs(O) < 2.6); P = G.lo + G.k * I; ob, vis, c, r, k, D = H(P); j = tuple(I.T); O[j] -= (ob * vis * (.12 if prerez else .62) - vis * (.05 if prerez else .22)).astype(np.float32)
    p, r = X["br"]["sapnik"]; x, y, z = G.xyz(); zc = np.interp(y.ravel(), p[::-1, 1], p[::-1, 2])[None, :, None]; m = 3.6 * st(98, 54, y); O = np.where(y > 48, smax(O, -(z - zc) - 7.2 - m, 2.6), O); L = np.where(y > 48, smax(L, -(z - zc) - (5.6 if prerez else 5.9) - m, 2.4), L)  # membranska stena
    I = np.argwhere(np.abs(L) < 2.2); P = G.lo + G.k * I; ob, vis, *_ = H(P); L[tuple(I.T)] += (ob * vis * (.08 if prerez else .20)).astype(np.float32); return O.astype(np.float32), L.astype(np.float32)


def cev_mreza(p, r, n, korak):
    """Zaprta cev z n stranicami vzdolž poti (cevi po segmentih)."""
    s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; t = np.linspace(0, s[-1], max(2, int(round(s[-1] / korak)) + 1)); q = np.stack([np.interp(t, s, p[:, c]) for c in range(3)], 1); R = np.interp(t, s, r); D = e(np.gradient(q, axis=0)); u = e(np.cross(D[0], [.3, .2, 1])); K = []
    for i in range(len(q)): u = e(u - D[i] * (u @ D[i])); w = np.cross(D[i], u); f = np.arange(n) * 2 * np.pi / n; K.append(q[i] + R[i] * (np.cos(f)[:, None] * u + np.sin(f)[:, None] * w))
    m = len(q); V = np.vstack(K + [[q[0] - D[0] * R[0] * .5, q[-1] + D[-1] * R[-1] * .8]]); F = []
    for i in range(m - 1):
        for a in range(n): b = (a + 1) % n; F += [(i * n + a, i * n + b, i * n + n + b), (i * n + a, i * n + n + b, i * n + n + a)]
    for a in range(n): b = (a + 1) % n; F += [(m * n, b, a), (m * n + 1, (m - 1) * n + a, (m - 1) * n + b)]
    M = mf.Manifold(mf.Mesh(V.astype(np.float32), np.array(F, np.uint32))); assert M.status() == mf.Error.NoError and M.volume() > 0, (M.status(), M.volume()); return M


def odreži(M, q, n): n = e(n); return M.trim_by_plane(tuple(-n), -float(np.dot(q, n)))  # ostane stran n·(x − q) < 0


def konec(p, od, nagib):
    """Ravnina prostega konca poti (začetek p[0]), nagnjena h gledalcu."""
    t = e(p[4] - p[0]); return p[0] + t * od, e(-t + np.array([0, 0, nagib]))


def hilus(U, stran):
    """Celota: plitva vdolbina pljučne korenine z mehkim robom poprsnice, levo še plitev žleb aorte (lok nad korenino in ob hrbtenici navzdol)."""
    x, y, z = GL.xyz(); u = x * (-1 if stran == "desni" else 1); E = np.sqrt(((y - 4) / 36) ** 2 + ((z + 20 + .10 * y) / 29) ** 2); d = 6.5 * st(1.0, .30, E) - 1.3 * np.exp(-(((E - 1.14) / .15) ** 2))
    if stran == "levi": A = np.array([(38, 26), (47, 10), (52, -10), (49, -30), (38, -45), (20, -53), (-20, -57), (-62, -57)], float); A = krivulja(np.c_[A, 0 * A[:, 0]], 1.0, 2.0)[0][:, :2]; Y, Z = np.meshgrid(y.ravel(), z.ravel(), indexing="ij"); a = cKDTree(A).query(np.c_[Y.ravel(), Z.ravel()])[0].reshape(1, *Y.shape); d = d + 2.6 * np.exp(-((a / 11) ** 2)) * st(.9, 1.15, E)
    return (U + d * st(78, 58, u)).astype(np.float32)


def main(m, naprava):
    c = CILJ[naprava]; X = pickle.load(open(f"{m}/drevo.pkl", "rb")); f = np.load(f"{m}/reznji.npz"); C, P = X["c"], X["p"]; T = {}; F = {}
    # ---- celota: osrednje dihalne poti in žile
    O, L = dihalno(GC, C, []); M = mreza(GC, O, (c["sapnik"] + c["bronhiji"]) * .66, "dihalne poti", eno=True) - mreza(GC, L, (c["sapnik"] + c["bronhiji"]) * .34, "svetlina", eno=True); vrh = C["br"]["sapnik"][0][0]; M = odreži(M, vrh - [0, 2, 0], (0, 1, .16)); sap, bro = M.split_by_plane((0.0, 1.0, 0.0), 54.0); T["sapnik"] = (sap, GC, np.maximum(O, -L)); T["bronhiji"] = (max(bro.decompose(), key=lambda k: k.volume()), GC, np.maximum(O, -L)); F["bO"], F["bL"] = O, L
    st_z = lambda r: np.clip(.16 * r, .22, 1.7); segm = lambda x: next(iter(x[3][-1])); KON = {"a": [("deblo", 3.0, .45)], "v": [(k, .8, .3) for k in C["Rv"]]}
    for v, ime in (("a", "arterija"), ("v", "vena")):
        R = C["R" + v]; vs = C[VR[v]]; sred = [x for x in vs if len(set().union(*x[3])) > 1]; O, L = cevi(GC, list(R.values()) + [(x[0], x[1]) for x in sred], st_z, .55, 5.0, 30.0 if v == "a" else 11.0); M = mreza(GC, O, c[ime] * .68, ime, eno=False, najm=600) - mreza(GC, L, c[ime] * .32, ime + " (svetlina)", najm=300)
        for k, od, na in KON[v]: q, n = konec(R[k][0], od, na); M = M - mf.Manifold.cube((36.0, 36.0, 40.0) if v == "a" else (21.0, 21.0, 10.0), True).transform(np.c_[e(np.cross(n, [.1, 1, .2])), np.cross(n, e(np.cross(n, [.1, 1, .2]))), n, q + n * (20 if v == "a" else 5)].astype(float))
        T[ime] = (mf.Manifold.batch_boolean(sorted(M.decompose(), key=lambda k: -k.volume())[: 1 if v == "a" else 4], mf.OpType.Add), GC, np.maximum(O, -L)); F[v + "O"], F[v + "L"] = O, L
    # ---- celota: cevi po segmentih (zaprte, polne; v pljučih)
    for s, sg in SEG.items():
        for v, i in (("b", 1), ("a", 2), ("v", 3)):
            vs = [(x[0], x[1]) for x in (C["bg"] if v == "b" else C[VR[v]]) if set().union(*x[3]) == {s}]
            if not vs: print("brez vej:", sg[i]); continue
            T[f"seg|{v}|{s}"] = (mf.Manifold.batch_boolean([cev_mreza(p, np.maximum(r, .85), *c["seg"]) for p, r in vs], mf.OpType.Add), None, None)
    # ---- prerez: dihalno drevo odprto po ravnini, žile ležijo na rezu
    veje = [(x[0][q], x[1][q]) for x in P["bg"] for q in [x[1] >= NAJ * .85] if x[1].max() >= NAJ and q.sum() > 4]; O, L = dihalno(GR, P, veje, True); nt = c["sapnikP"] + c["bronhijiP"]; zun = mreza(GR, O, nt * .62, "dihalne poti (prerez)", eno=True, agrs=(4, 3, 5)); DR = [cev_mreza(*x, *c["drobne"]) for x in drobne_bronhije(P, O, naprava)]; M = zun - mreza(GR, L, nt * .5, "svetlina (prerez)", eno=True, agrs=(4, 3, 5)); M = M.trim_by_plane((0.0, 0.0, -1.0), -.22); M = odreži(M, P["br"]["sapnik"][0][0] - [0, 2, 0], (0, 1, .10)); sap, bro = M.split_by_plane((0.0, 1.0, 0.0), 54.0); T["sapnikP"] = (mf.Manifold.batch_boolean([k for k in sap.decompose() if k.volume() > 20], mf.OpType.Add), GR, np.maximum(O, -L)); T["bronhijiP"] = (mf.Manifold.batch_boolean([k for k in bro.decompose() if k.volume() > .5], mf.OpType.Add), GR, np.maximum(O, -L)); T["izrez"] = (zun, GR, O); F["bOp"], F["bLp"] = O, L
    ST = {v: mreza(GR, cevi(GR, list(P["R" + v].values()), None, .5)[0] + .12, 3000, "izrez debel " + v) for v in "av"}; T["bronhijiP"] = (mf.Manifold.batch_boolean([T["bronhijiP"][0]] + DR, mf.OpType.Add) - ST["a"] - ST["v"], *T["bronhijiP"][1:])  # odprta debla nimajo v svetlini tujih vej
    for v, ime in (("a", "arterijaP"), ("v", "venaP")):
        R = P["R" + v]; vs = [(x[0], x[1]) for x in P[VR[v]] if naprava == "racunalnik" or dolz(x[0]) > 10.0]; TN = 1.0; deb, rep = zip(*[odcep(*x) for x in list(R.values()) + [x for x in vs if x[1].max() > TN]]); O, _ = cevi(GR, list(deb), None, .5); vs = [x for x in vs if x[1].max() <= TN] + [x for x in rep if x]; tanke = [cev_mreza(p, np.maximum(r, (.22 if naprava == "racunalnik" else .30) * np.linspace(1, .75, len(r))), *(c["drobne"] if r.max() < .5 else (7, 1.8) if naprava == "racunalnik" else (5, 5.0))) for p, r in vs if r.max() <= TN]; L = GR.prazno(); svet = []; plasc = []; odp = P_AR if v == "a" else P_VE; prosti = [k for k in R if odp[k][2] < 0]
        for k in prosti:  # prosti konec s svetlino: gladka cev, ki se v globini zapre
            p, r = R[k]; l = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; s1 = -odp[k][2]; q = l < s1; r_ = (r - np.clip(.10 * r + .14, .38, .78))[q] * st(s1 + .1, s1 - 4, l[q]).clip(.2, 1); GR.cev(L, p[q], r_, .2); q0 = l < s1 + 3; r0 = r[q0] + np.interp(l[q0], [s1 - 4, s1 + 2], [.08, -.30]); plasc.append(cev_mreza(np.vstack([p[0] - 4 * e(p[4] - p[0]), p[q0]]), np.r_[r0[0], r0], 36 if naprava == "racunalnik" else 14, 1.6 if naprava == "racunalnik" else 3.5)); svet.append(cev_mreza(np.vstack([p[0] - 4 * e(p[4] - p[0]), p[q]]), np.r_[r_[0], r_], 28 if naprava == "racunalnik" else 12, 1.2 if naprava == "racunalnik" else 3.0))
        M = mreza(GR, O, c[ime] * (.97 if naprava == "racunalnik" else .93), ime, najm=80, agrs=(4, 3, 5)) + mf.Manifold.batch_boolean(plasc, mf.OpType.Add) - mf.Manifold.batch_boolean(svet, mf.OpType.Add) - ST["v" if v == "a" else "a"]; M = mf.Manifold.batch_boolean([M] + tanke, mf.OpType.Add)
        for k in prosti: p, r = R[k]; q, n = konec(p, 1.2, .55); u = e(np.cross(n, [.1, 1, .2])); M = M - mf.Manifold.cube((r[0] * 3.4, r[0] * 3.4, 8.0), True).transform(np.c_[u, np.cross(n, u), n, q + n * 4].astype(float))
        T[ime] = (mf.Manifold.batch_boolean([k for k in M.decompose() if k.volume() > .4], mf.OpType.Add), GR, np.maximum(O, -L)); F[v + "Op"], F[v + "Lp"] = O, L
    # ---- režnji: vtisi osrednjih cevi v hilusu
    cev = np.minimum(np.minimum(vzorci(GL, GC, F["bO"], 30), vzorci(GL, GC, F["aO"], 30)), vzorci(GL, GC, F["vO"], 30))
    T["izrezZ"] = (mreza(GR, np.minimum.reduce([cevi(GR, list(P["R" + v].values()), None, .5)[0] for v in "av"] + [cevi(GR, [(p * [1, 1, a] + [0, 0, b], r)], None, .5)[0] for p, r in [P["Ra"]["leva"]] for a, b in ((0, 1.0), (.3, 0), (.6, 0))]) + .18, 5000 if naprava == "racunalnik" else 2500, "izrez žil"), GR, None)
    G2 = Mreza(GL.lo, GL.lo + GL.k * 2 * ((np.array(GL.n) - 1) // 2), GL.k * 2); ZAR = .035  # režnji: ena mreža pljuč, razrezana z gladkima ploskvama špranj (robovi so ostri in zvezni, režnji poravnani)
    def pol(g, ime): return mreza(G2, g[::2, ::2, ::2][: G2.n[0], : G2.n[1], : G2.n[2]] + ZAR, 3000 if naprava == "racunalnik" else 900, ime, tiho=True)
    for stran, a, b, del_ in (("desni", "f-desni-spodnji", "b-desni", {"desni-zgornji": "ab", "desni-srednji": "aB", "desni-spodnji": "A"}), ("levi", "f-levi-spodnji", None, {"levi-zgornji": "a", "levi-spodnji": "A"})):
        U = f["U-" + stran]; U1 = smax(hilus(U, stran), -cev + .8, 3.2).astype(np.float32); F["U-" + stran] = U1; n = c["reznji"] * len(del_); PO = {"a": pol(-f[a], a), "A": pol(f[a], a)}; PO.update({"b": pol(-f[b], b), "B": pol(f[b], b)} if b else {}); zn_ = {"a": -f[a], "A": f[a]}; zn_.update({"b": -f[b], "B": f[b]} if b else {})
        M1 = mreza(GL, U1, int(n * .72), "pljuča " + stran, eno=True); M2 = mreza(GL, U, int(n * (.27 if naprava == "racunalnik" else .5)), "pljuča (prerez) " + stran, eno=True).trim_by_plane((0.0, 0.0, -1.0), 0.0)
        for r, kos in del_.items():
            K = M1; Q = M2
            for x in kos: K, Q = K ^ PO[x], Q ^ PO[x]
            T["reženj|" + r] = (max(K.decompose(), key=lambda q: q.volume()), GL, [U1] + [zn_[x] for x in kos]); Q = Q - T["izrez"][0] - T["izrezZ"][0]; T["prerez|" + r] = (mf.Manifold.batch_boolean([q for q in Q.decompose() if q.volume() > 40], mf.OpType.Add), GL, [U] + [zn_[x] for x in kos])
    return T, F, X
