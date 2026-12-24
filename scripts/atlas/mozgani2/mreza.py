"""Možgani 2, korak 6: mreža. Zaprta ploskev telesa (0,4 mm) → poenostavljena z utežjo vidnosti (dna brazd in desna medialna
ploskev redkejša) → razpolovljena po srednji ploskvi x = m(y, z) → rezna ploskev (tkivo »rez«) → deli in tkiva.
Koordinate do konca v mm MNI; v GLB: X = −x, Y = z, Z = y (podatki.py). Raba: python mreza.py <mapa> <racunalnik|telefon>"""
import sys, os, time, pickle, importlib.util, numpy as np, fast_simplification as fs
from scipy.ndimage import gaussian_filter as gf, map_coordinates
from skimage.measure import marching_cubes
from orodja import *
from cisti import strni, napni, odprti, odpleti, porocilo
from deli import oznake_oglisc, polja_delov, deli_ploskve, deli_reza, otocki, reza_iz_ploskve, zgladi, pretin, TKIVO, VDOLB

TU = os.path.dirname(os.path.abspath(__file__))
sys.path.append(os.path.join(TU, "..", "srce56"))
import zapri, baza


def nalozi(ime, pot):
    """Modul druge mape (enaka imena datotek kot tukaj): njegove sosede (telo, mere) poišče v njegovi mapi."""
    d = os.path.dirname(pot); nase = {k: sys.modules.pop(k) for k in ("telo", "mreza", "tekstura", "podatki") if k in sys.modules}; sys.path.insert(0, d)
    try: s = importlib.util.spec_from_file_location(ime, pot); q = importlib.util.module_from_spec(s); s.loader.exec_module(q)
    finally:
        sys.path.remove(d)
        for k in ("telo", "mreza", "tekstura", "podatki"): sys.modules.pop(k, None)
        sys.modules.update(nase)
    return q


OK = nalozi("oko2_mreza", os.path.join(TU, "..", "oko2", "mreza.py"))  # razrezi, normale, komponente_ploskev, zanke, vstavi_izpuscene, brez_ploscatih, vsili_robove
CILJ = {"racunalnik": dict(telo=156000, rez=1.8, jedro=3000, baza=2.2), "telefon": dict(telo=41500, rez=3.2, jedro=700, baza=3.0)}


class Srednja:
    """m(y, z) in odvoda."""

    def __init__(self, m):
        s = np.load(f"{m}/sredina.npz"); self.o = s["o"]; self.h = float(s["h"]); self.W = s["W"]; n = s["M"].shape; zz, yy = np.meshgrid(self.o[1] + self.h * np.arange(n[0]), self.o[0] + self.h * np.arange(n[1]), indexing="ij")
        self.M = s["M"] - VDOLB * pretin(np.c_[yy.ravel(), zz.ravel()]).reshape(n)  # prozorni pretin je na rezu ugreznjen

    def __call__(self, Y, Z): return map_coordinates(self.M, [(np.asarray(Z) - self.o[1]) / self.h, (np.asarray(Y) - self.o[0]) / self.h], order=1, mode="nearest").astype(float)


def telo_s_polom(m, d=20):
    """Telo 0,2 mm z dodanim pasom d vokslov zadaj: raster delov se konča pri y = −108 mm, levi zatilni pol pa sega ≈ 1 mm čez
    (v tem pasu je na posnetku samo tkivo pola in tekočina, zato zadošča prag). Vrne (T, izhodišče)."""
    from scipy.ndimage import binary_dilation
    p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200b.npy", mmap_mode="r"); V = np.load(f"{m}/v200.npy", mmap_mode="r"); A = np.load(f"{m}/v200-A.npy"); k = np.round((o - A[:, 3]) / h).astype(int); nz, ny, nx = T.shape; z0 = max(-k[2], 0); nz1 = min(nz, V.shape[0] - k[2])
    S = np.zeros((nz, d, nx), np.uint8); S[z0:nz1] = V[k[2] + z0 : k[2] + nz1, k[1] - d : k[1], k[0] : k[0] + nx]; meja = np.asarray(T[:, 0]); prag = 0.5 * (np.median(np.asarray(V[k[2] + z0 : k[2] + nz1, k[1], k[0] : k[0] + nx])[meja[z0:nz1]]) + 45) if meja.any() else 255
    D = np.repeat(binary_dilation(meja, iterations=4)[:, None], d, 1) & (gf(S.astype(np.float32), 0.7) > prag)
    for y in range(d - 2, -1, -1): D[:, y] &= binary_dilation(D[:, y + 1], iterations=1)  # samo nadaljevanje pola
    print("zatilni pol", int(meja.sum()), "vokslov na robu, dodanih", int(D.sum()), "prag", prag); return np.concatenate([D, T, np.zeros((nz, 4, nx), bool)], 1), o - [0, d * h, 0]


def polje(m):
    """Glajena zasedenost na 0,4 mm iz telesa 0,2 mm: (Raster, zasedenost obeh, zasedenost samo leve)."""
    p = np.load(f"{m}/polja-a.npz"); h = float(p["h"]); T, o = telo_s_polom(m); n = [q // 2 * 2 for q in T.shape]; U = np.zeros([q // 2 for q in n], np.float32)
    for a in (0, 1):
        for b in (0, 1):
            for c in (0, 1): U += T[a : n[0] : 2, b : n[1] : 2, c : n[2] : 2]
    return Raster(gf(U / 8, 0.85), o + h / 2, 2 * h)


def poenostavi(V, F, w, cilj):
    import pymeshlab as pm
    V, F = fs.simplify(V.astype(np.float32), F.astype(np.uint32), target_count=min(len(F), 1300000), agg=4); V = V.astype(float); ms = pm.MeshSet(); ms.add_mesh(pm.Mesh(V, F.astype(np.int32), v_scalar_array=w(V)))
    ms.apply_filter("meshing_decimation_quadric_edge_collapse", targetfacenum=int(cilj), qualitythr=0.35, preserveboundary=True, preservenormal=True, preservetopology=True, optimalplacement=True, planarquadric=True, planarweight=0.0008, qualityweight=True, autoclean=True)
    q = ms.current_mesh(); return q.vertex_matrix(), q.face_matrix().astype(np.int64)


def pokrov(V, rob, korak, sr, crte):
    """Rezna ploskev: Delaunay v (y, z) iz oglišč roba reza, točk na mejah delov (crte) in notranje mreže; obod ostane natanko rob telesa."""
    from scipy.spatial import Delaunay, cKDTree
    from skimage.draw import polygon as pr
    u, inv = np.unique(rob, return_inverse=True); seg = inv.reshape(-1, 2); P2 = V[u][:, 1:]; nb = len(P2); h = 0.1; lo = P2.min(0) - 1; n = np.ceil((P2.max(0) + 1 - lo) / h).astype(int); notri = np.zeros(n, bool)
    for L in OK.zanke(seg): r, c = pr((P2[L, 0] - lo[0]) / h, (P2[L, 1] - lo[1]) / h, notri.shape); notri[r, c] ^= True
    g = np.meshgrid(np.arange(lo[0], lo[0] + n[0] * h - h, korak), np.arange(lo[1], lo[1] + n[1] * h - h, korak), indexing="ij"); G = np.c_[g[0].ravel(), g[1].ravel()]; G[:, 0] += (np.arange(len(G)) % g[0].shape[1] % 2) * korak / 2
    C = crte; v = lambda Q: notri[tuple(np.clip(((Q - lo) / h).round().astype(int), 0, n - 1).T)]; G = G[v(G)]; C = C[v(C)] if len(C) else C
    if len(C): G = G[cKDTree(C).query(G)[0] > korak * 0.5]
    Q = np.vstack([C, G]); A, B = P2[seg[:, 0]], P2[seg[:, 1]]; M = (A + B) / 2; Rl = np.linalg.norm(B - A, axis=1) / 2; d, j = cKDTree(M).query(Q, k=4); Q = Q[(d > Rl[j] * 1.25 + 0.03).all(1) & (d[:, 0] > 0.12)]

    def notri_t(C):
        izh = np.zeros(len(C), bool)
        for s in range(0, len(C), 3000):
            c = C[s : s + 3000, None, :]; y0, y1 = A[None, :, 1], B[None, :, 1]; kr = (y0 > c[..., 1]) != (y1 > c[..., 1]); x = A[None, :, 0] + (c[..., 1] - y0) * (B[None, :, 0] - A[None, :, 0]) / np.where(y1 == y0, 1e-12, y1 - y0); izh[s : s + 3000] = ((kr & (x > c[..., 0])).sum(1) % 2) == 1
        return izh
    rk = np.unique(np.minimum(seg[:, 0], seg[:, 1]) * 10**7 + np.maximum(seg[:, 0], seg[:, 1])); ek = lambda F: (lambda E: np.unique(E[:, 0] * 10**7 + E[:, 1]))(np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1))
    for it in range(10):
        X = np.vstack([P2, Q]); F = Delaunay(X).simplices.astype(np.int64); F0 = F; F = F[notri_t(X[F].mean(1))]; manj = np.setdiff1d(rk, ek(F))
        if not len(manj) or it == 9: break
        i0, i1 = manj // 10**7, manj % 10**7; d, j = cKDTree((P2[i0] + P2[i1]) / 2).query(Q); q = d > np.linalg.norm(P2[i0] - P2[i1], axis=1)[j] + 0.05
        if q.all(): break
        Q = Q[q]
    if len(manj): F = OK.vsili_robove(X, F0, [(k // 10**7, k % 10**7) for k in manj.tolist()]); F = F[notri_t(X[F].mean(1))]; manj = np.setdiff1d(rk, ek(F))
    F = OK.vstavi_izpuscene(F, seg, nb); print("  rez", len(F), "trikotnikov, manjka robov", len(manj), flush=True)
    X3 = np.c_[np.zeros(len(X)), X]; F = OK.brez_ploscatih(X3 * 0.1, F); k = np.cross(X3[F[:, 1]] - X3[F[:, 0]], X3[F[:, 2]] - X3[F[:, 0]])[:, 0]; F = np.where((k < 0)[:, None], F[:, ::-1], F)
    X3[:, 0] = sr(X[:, 0], X[:, 1]); X3[:nb] = V[u]; k, i = np.unique(F, return_inverse=True); return X3[k], i.reshape(-1, 3), np.sort(u[np.stack([manj // 10**7, manj % 10**7], 1)], 1) if len(manj) else np.zeros((0, 2), int)


def usmeri(Vr, Fr, V, F):
    """Kos rezne ploskve, ki teče v isti smeri kot rob telesa (drobna guba ob robu), se obrne, da je telo povsod zaprto navzven."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    R = odprti(F); k = lambda A, B: [(*p, *q) for p, q in zip(np.round(A, 5).tolist(), np.round(B, 5).tolist())]; rob = set(k(V[R[:, 0]], V[R[:, 1]])); E = np.vstack([Fr[:, [0, 1]], Fr[:, [1, 2]], Fr[:, [2, 0]]]); isti = np.array([q in rob for q in k(Vr[E[:, 0]], Vr[E[:, 1]])]); nas = np.array([q in rob for q in k(Vr[E[:, 1]], Vr[E[:, 0]])]); t = np.tile(np.arange(len(Fr)), 3)
    q = np.sort(E, 1); q = q[:, 0] * 10**8 + q[:, 1]; j = np.argsort(q, kind="stable"); q, tj = q[j], t[j]; p = q[1:] == q[:-1]; l = connected_components(coo_matrix((np.ones(p.sum()), (tj[:-1][p], tj[1:][p])), (len(Fr),) * 2), directed=False)[1]; obrni = np.bincount(l, np.bincount(t, isti)) > np.bincount(l, np.bincount(t, nas)); print("  obrnjenih kosov reza", int(obrni.sum()), flush=True); return np.where(obrni[l][:, None], Fr[:, ::-1], Fr)


def strni_oznacene(X, F, st, jeR):
    """strni() z oznako strani: trikotniki ohranijo stran, ker se po strnjenju ujemajo po vrstnem redu."""
    ix = np.arange(len(F)); G = np.c_[F, ix]; Fs, n = strni(X, G[:, :3], jeR, sledi=True); return Fs[:, :3], st[Fs[:, 3]], n


def jedro(m, U, sr, cilj):
    """Bela snov v notranjosti vsake poloble: zaprto telo, ki leži ves čas ≥ 2,4 mm pod površino in je zato vidno samo, kadar so
    prikazani le režnji (skupina »Režnji« v prerezu). Brez njega se je skozi odprtino žuljevega telesa in debla videlo v votlo
    lupino, v kateri so plavale stene stranske brazde. Vrne (V, F, oznake, stran) za levo in desno."""
    from scipy.ndimage import distance_transform_edt as edt, label
    from scipy.spatial import cKDTree
    from deli import _razdalja, _lobi, ZULJ, SVOD, TALAM, HIPO, REZNJI4
    k = 2; D = U.D[: U.D.shape[0] // k * k, : U.D.shape[1] // k * k, : U.D.shape[2] // k * k]; D = sum(D[a::k, b::k, c::k] for a in (0, 1) for b in (0, 1) for c in (0, 1)) / 8; h = U.h * k; o = U.o + U.h / 2; X = [o[c] + h * np.arange(D.shape[2 - c]) for c in range(3)]; zz, yy = np.meshgrid(X[2], X[1], indexing="ij"); fi = X[0][None, None] - sr(yy, zz)[..., None]
    L = np.load(f"{m}/deli04.npy", mmap_mode="r"); lo = np.load(f"{m}/polja-a.npz")["o"]; i = [np.clip(((X[c] - lo[c]) / 0.4).round().astype(int), 0, L.shape[2 - c] - 1) for c in range(3)]; L = np.asarray(L[np.ix_(i[2], i[1], i[0])]); globoko = edt(D > 0.5, sampling=h).astype(np.float32); proc = edt((L != 7) & (L != 8), sampling=h) > 2.5
    yz = np.c_[yy.ravel(), zz.ravel()]; r = np.max([_razdalja(q, yz) for q in (ZULJ, SVOD, TALAM, HIPO)], 0).reshape(yy.shape)[..., None]; r = np.maximum(r, np.where((yy > -34) & (yy < 7) & (zz > -22) & (zz < 14), 2.0, -9)[..., None]); f = np.abs(fi); S = (globoko > 2.9) & proc & (f > 2.9) & (f > 2.9 + 11 * gl(-4.0, 1.0, r)); izh = []
    for s in (-1, 1):
        A = S & (s * fi > 0); A = edt(A, sampling=h) > 3.6; l, _ = label(A); n = np.bincount(l.ravel()); n[0] = 0; A = l == n.argmax(); A = edt(edt(~A, sampling=h) <= 3.0, sampling=h) > 3.0; G = gf((edt(~A, sampling=h) <= 3.4).astype(np.float32), 1.8); V, F, _, _ = marching_cubes(G, 0.5, method="lewiner"); V = V[:, ::-1] * h + o; F = F[:, ::-1].astype(np.int64); V, F = poenostavi(V, F, lambda q: 0.5 + 0.5 * (np.arange(len(q)) % 2), cilj)  # enaka utež povsod bi dala deljenje z 0
        st = zapri.zvari(V, 0.02); F = zapri.popravi(V, st[F]); u, i = np.unique(F, return_inverse=True); V, F = V[u], i.reshape(-1, 3); X_, _, _ = napni(np.c_[V, V], F); V = X_[:, :3]; c = V[F].mean(1); q = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]])
        if (q * c).sum() < 0: F = F[:, ::-1]
        w = np.argwhere(np.isin(L, REZNJI4)); w = w[:: max(len(w) // 400000, 1)]; d = np.array(["celni", "temenski", "senceni", "zatilni"], object)[L[tuple(w[cKDTree(w[:, ::-1] * h + o).query(c)[1]].T)].astype(int) - 1]; d = otocki(V, F, zgladi(d, V, F, 10), 200.0)
        print("  jedro bele snovi", s, len(F), "trikotnikov, najmanjša globina", round(float(Raster(globoko, o, h)(V).min()), 2), {x: int((d == x).sum()) for x in np.unique(d.astype(str))}, flush=True); izh.append((V, F, d))
    return izh


def main(m, naprava):
    t = time.time(); c = CILJ[naprava]; sr = Srednja(m); U = polje(m); X = U.os(); zz, yy = np.meshgrid(X[2], X[1], indexing="ij"); fi = X[0][None, None] - sr(yy, zz)[..., None]
    B2 = Raster(gf(U.D, 7).astype(np.float32), U.o, U.h); BL = Raster(gf(U.D * (fi < 0), 7).astype(np.float32), U.o, U.h)  # odprtost ploskve (σ 2,8 mm): celo telo in samo leva stran (prerez)
    VO = baza.nalozi_vohalne(m); B3 = Raster(gf(U.D, 4).astype(np.float32), U.o, U.h)
    V, F, _, _ = marching_cubes(U.D, 0.5, method="lewiner"); V = V[:, ::-1] * U.h + U.o; F = F[:, ::-1].astype(np.int64); print("polna", len(F), round(time.time() - t), "s", flush=True)

    def w(P):
        L = P[:, 0] - sr(P[:, 1], P[:, 2]) < 0.3; b = np.where(L, np.minimum(BL(P), B2(P)), B2(P)); u = 1 - 0.94 * gl(0.50, 0.80, b); u *= np.where((P[:, 2] < 2) & (P[:, 1] < -38), 1.8, 1.0); u = np.where((np.abs(P[:, 0]) < 6) & (P[:, 1] > -47) & (P[:, 1] < 12) & (P[:, 2] > -45) & (P[:, 2] < 17), np.maximum(u, 1.0), u); q = np.abs(P[:, 0]) < 24; q[q] = baza.blizina(P[q], VO) < 1.0; u = np.where(q, np.maximum(u, c["baza"]), u); return u ** 2 + 0.003
    V, F = poenostavi(V, F, w, c["telo"]); st = zapri.zvari(V, 0.006); F = zapri.popravi(V, st[F]); k, i = np.unique(F, return_inverse=True); V, F = V[k], i.reshape(-1, 3)
    l = OK.komponente_ploskev(F); n = np.bincount(l); F = F[n[l] >= 200]; k, i = np.unique(F, return_inverse=True); V, F = V[k], i.reshape(-1, 3)
    nn = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); q = V[F].mean(1); g = U.grad(q)
    if np.median((nn * g).sum(1)) > 0: F = F[:, ::-1]
    print("poenostavljena", len(F), "komponent", (n >= 200).sum(), round(time.time() - t), "s", flush=True); N = OK.normale(V, F)
    # meje delov so čiste črte: trikotniki se razdelijo po ničlah polj (režnji: glajene oznake oglišč, sredina: obrisi v ravnini)
    L = oznake_oglisc(m, V, F, B3(V)); nl = L.shape[1]; X_ = np.c_[V, N, L * 1e-6]
    for k in range(nl): q = X_[:, 6:]; X_, Fa, Fb, *_ = OK.razrezi(X_, F, (q[:, k] - np.delete(q, k, 1).max(1)) * 1e6); F = np.vstack([Fa, Fb])
    for k in range(len(polja_delov(V[:1], sr))): X_, Fa, Fb, *_ = OK.razrezi(X_, F, polja_delov(X_[:, :3], sr)[k]); F = np.vstack([Fa, Fb])
    phi = X_[:, 0] - sr(X_[:, 1], X_[:, 2]); X_, Fp, Fn, ip, im, rob = OK.razrezi(X_, F, phi)
    # čiščenje: strana se ločita po trikotnikih (rob reza je skupen), zato se čisti cela mreža naenkrat
    st = np.r_[np.zeros(len(Fn), bool), np.ones(len(Fp), bool)]; F = np.vstack([Fn, Fp]); jeR = np.zeros(len(X_), bool); jeR[rob] = True; F, st, n1 = strni_oznacene(X_, F, st, jeR); X_, n2, ost = napni(X_, F); Fn, Fp = F[~st], F[st]; print("razdeljena", len(F), "strnjenih", n1, "napetih", n2, "ploščatih ostane", ost, flush=True)
    crte = deli_reza(None, meje=True); crte = crte if naprava == "racunalnik" else crte[::2]
    for krog in range(8):  # rob telesa, ki ga triangulacija ne zajame, se razpolovi (tudi v telesu)
        rob = odprti(Fn)[:, ::-1]; X_, k0, k1 = odpleti(X_, rob, sr); print("  križanj roba", k0, "→", k1, flush=True); Vr, Fr, manj = pokrov(X_[:, :3], rob, c["rez"], sr, crte)
        if not len(manj) or krog == 7: break
        X2, Fn = OK.razpolovi(X_, Fn, manj[:, 0] * len(X_) + manj[:, 1]); _, Fp = OK.razpolovi(X_, Fp, manj[:, 0] * len(X_) + manj[:, 1]); X_ = X2
    Vn, Nn, L = X_[:, :3], e(X_[:, 3:6]), X_[:, 6:]
    e1 = 0.4; Nr = e(np.c_[np.ones(len(Vr)), -(sr(Vr[:, 1] + e1, Vr[:, 2]) - sr(Vr[:, 1] - e1, Vr[:, 2])) / (2 * e1), -(sr(Vr[:, 1], Vr[:, 2] + e1) - sr(Vr[:, 1], Vr[:, 2] - e1)) / (2 * e1)])
    K = []
    for Fk, prip in ((Fn, ""), (Fp, "-p")):
        d = otocki(Vn, Fk, deli_ploskve(Vn[Fk].mean(1), L[Fk].mean(1), sr)); tk = [TKIVO.get(x, "skorja") for x in d]; K.append(dict(V=Vn, N=Nn, F=Fk, del_=d, tk=np.array([x + prip for x in tk], object)))
    Fr = usmeri(Vr, Fr, Vn, Fn)
    dr = reza_iz_ploskve(Vr, Fr, otocki(Vr, Fr, zgladi(deli_reza(Vr[Fr].mean(1)), Vr, Fr, 2), 12.0, False), Vn, Fn, K[0]["del_"]); K.append(dict(V=Vr, N=Nr, F=Fr, del_=dr, tk=np.full(len(Fr), "rez", object)))
    J = jedro(m, U, sr, c["jedro"]); oj = len(Vn)  # jedri: oglišča za skupnimi oglišči obeh strani
    Vj = np.vstack([Vn, J[0][0], J[1][0]]); Nj = np.vstack([Nn, OK.normale(*J[0][:2]), OK.normale(*J[1][:2])])
    for k, (V_, F_, d_), prip in zip(K, J, ("", "-p")): k.update(V=Vj, N=Nj, F=np.vstack([k["F"], F_ + oj]), del_=np.r_[k["del_"], d_].astype(object), tk=np.r_[k["tk"], np.full(len(F_), "bela" + prip, object)]); oj += len(V_)
    vsi = np.vstack([k["V"] for k in K]); sre = (vsi.max(0) + vsi.min(0)) / 2; porocilo([dict(k, V=k["V"] - sre) for k in K], float(np.abs(vsi - sre).max()) * 1.0001)
    pickle.dump(dict(kosi=K), open(f"{m}/mreza-{naprava}.pkl", "wb")); print("trikotnikov", sum(len(k["F"]) for k in K), round(time.time() - t), "s")
    for k in K:
        for x in np.unique(k["del_"].astype(str)): print("  ", x, (k["del_"] == x).sum(), sorted(set(k["tk"][k["del_"] == x])))


if __name__ == "__main__": main(sys.argv[1], sys.argv[2])
