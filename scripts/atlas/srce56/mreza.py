"""Primerjalno srce (Opus 5.6), korak 4: ena vodotesna mreža srca, rezna ploskev, zaklopke, cevi in razdelitev na dele.
Raba: python mreza.py <mapa> <racunalnik|telefon>  (bere an.npz, an-zile.npz, an.pkl, zz.pkl, polja.npz; piše mreza-<naprava>.pkl)"""
import sys, os, pickle, numpy as np, fast_simplification as fs
from scipy.ndimage import gaussian_filter as gf, gaussian_filter1d as g1
from scipy.spatial import cKDTree, Delaunay
from skimage.measure import marching_cubes, find_contours
from polja import LO, K, N
from orodja import *
from cevi import *
from zile_zaklopke import lupina
from anatomija import ZILE
import odpri, zapri

e = lambda v: np.asarray(v, float) / (np.linalg.norm(v) + 1e-12)
CILJ = {"racunalnik": dict(telo=167000, tol=0.08, strani=9, tetive=5, rmin=0.40, rez=9000, rob=1.2), "telefon": dict(telo=38500, tol=0.16, strani=5, tetive=3, rmin=0.62, rez=1800, rob=2.9)}


def zvij_okrog_krvi(zile, B, S):
    """Venčne žile ne smejo teči skozi votline: kjer so preblizu krvi, se odmaknejo od nje."""
    for x in zile:
        P, r = x["P"], x["r"]; b = vz(B, P) - r
        if x["vrsta"] != "art" or b.min() > 0.3: continue
        z0 = 0 if x["ime"] == "cirkumfleksna-arterija" else 4
        for _ in range(12):
            b = vz(B, P) - r; o = np.clip(0.4 - b, 0, 1.0); o[:z0] = 0
            if not (o > 0.05).any(): break
            P = P + grad(B, P, 1.0) * g1(o, 1.5)[:, None]; P[z0:-1] = g1(P, 1.0, axis=0, mode="nearest")[z0:-1]
        x["P"], x["r"] = P, r


def polja_telesa(m):
    pot = os.path.join(m, "skupno.npz"); a = pickle.load(open(f"{m}/an.pkl", "rb")); zz = pickle.load(open(f"{m}/zz.pkl", "rb"))
    if os.path.exists(pot): return dict(np.load(pot)), a, pickle.load(open(f"{m}/zz2.pkl", "rb"))
    z = np.load(f"{m}/an.npz"); S0, zap, Oz, B = (z[k] for k in ("S0", "zap", "Oz", "B")); rng = np.random.default_rng(4)
    S1 = smin(np.minimum(S0, zap), Oz, 1.5); mb = zap.copy()
    cs = next(x for x in zz["zile"] if x["ime"] == "vencni-sinus"); p0 = cs["P"][0]; RAc = np.array([-38, 8, 2.0]); u = e(RAc - p0); ust = [p0 + u * 3.5, p0 + u * 11]
    cev(B, ust, 3.4, 1.5); P = cs["P"]; s_ = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]; i0 = int(np.argmax(np.linalg.norm(P - p0, axis=1) > 9)); G = np.vstack([P[i0:-3:5], P[-1:]]); P2, r2 = krivulja(np.vstack([p0 + u * 6, p0 + u * 2.5, G]), np.r_[3.3, 3.8, cs["r"][i0:-3:5], cs["r"][-1]], 1.0); k = 9; P2[k:] = na_nivo(S1, P2[k:], -0.35 * r2[k:]); P2[k:] = g1(P2[k:], 1.5, axis=0, mode="nearest"); cs["P"], cs["r"] = P2, r2; a["cs"] = (p0, u)
    for x in (x for x in zz["zile"] if x["glavna"]):  # maščobne blazinice samo v žlebovih (glavne žile)
        r = x["r"]; k = np.flatnonzero(r > 0.8)
        if len(k) < 6: continue
        P = x["P"][k]; n = grad(S0, P, 1.5); q = g1(rng.normal(size=len(k)), 4.0) * 2.6; w = np.clip((r[k] - 0.8) * 1.6, 0, 1); sr = (a["MV"] + a["TV"]) / 2; os_ = a["konLV"] - sr; kn = np.clip(((P - sr) @ e(os_) - 48) / 34, 0, 1)  # ob konici se blazinica izgubi
        q = q + 1.6 * np.sin(np.arange(len(k)) * 0.21) * w; cev(mb, P - n * (1.2 + 2.0 * w + 3.5 * kn)[:, None], np.maximum(r[k] + 0.4 + 2.5 * w * (1 - kn) + q * 0.6 * (1 - kn), 0.5), 4.0)
    mb = np.maximum(np.maximum(mb, S0 - 7.0), S0 - 0.6 * np.minimum(z["uhl"] - 1.5, z["uhd"] - 1.7))  # srčni ušesi ostaneta brez maščobe
    S = smin(np.minimum(S0, mb), Oz, 1.5); cev(S, [p0 + u * 0.5, p0 + u * 8], 5.2, 3.0)
    for x in zz["zile"]: P = x["P"]; w = vz(S1, P); x["P"] = np.where(((w < 1.0) & (w > -3.0))[:, None], na_nivo(S, P, np.minimum(w, 0.0), 8), P)
    zvij_okrog_krvi(zz["zile"], B, S)
    # arterijska vez
    A = np.array([24, 78.5, -12.0]); vA = na_nivo(Oz, [(23, 82, -15)], 0)[0]; o = a["osi"]; pa = o["pljucno-deblo"]; ao = o["aorta"]; d = np.linalg.norm(pa[:, None, :3] - ao[None, :, :3], axis=2); d[:, : int(len(ao) * 0.72)] = 99; d[: int(len(pa) * 0.62)] = 99; i, j = np.unravel_index(d.argmin(), d.shape); a["vez"] = (pa[i, :3], ao[j, :3]); vez = prazno(); cev(vez, [pa[i, :3], ao[j, :3]], 2.6); S = smin(S, vez, 1.5)
    konci = np.full(N, np.inf, np.float32); mr = [LO[c] + K * np.arange(N[c]) for c in range(3)]
    for A in o.values(): p = A[-1, :3]; konci = np.minimum(konci, np.sqrt((mr[0][:, None, None] - p[0]) ** 2 + (mr[1][None, :, None] - p[1]) ** 2 + (mr[2][None, None, :] - p[2]) ** 2) - A[-1, 3] - 6)
    tanko = (konci > 0) & (B < S + 0.9) & (S < 3); print("stena, tanjša od 0,9 mm (mm³):", round(float((tanko & (S > -0.9) & (B < 0)).sum()) * K**3, 1)); B = np.where(konci > 0, np.maximum(B, S + 0.9), B).astype(np.float32)  # kri nikjer ne predre stene, razen na odprtih koncih žil
    U = smax(S, -B, 0.35).astype(np.float32); out = dict(U=U, S0=S0, S=S.astype(np.float32), Oz=Oz, B=B, vez=vez, uhl=z["uhl"], uhd=z["uhd"], cLV=z["cLV"], cRV=z["cRV"])
    np.savez(pot, **out); pickle.dump(zz, open(f"{m}/zz2.pkl", "wb")); pickle.dump(a, open(f"{m}/an.pkl", "wb")); return out, a, zz


IMENA_ZIL = {"aorta": "aorta", "brahiocefalicno-deblo": "brahiocefalicno-deblo", "leva-skupna-karotida": "leva-skupna-karotida", "leva-podkljucnicna-arterija": "leva-podkljucnicna-arterija", "pljucno-deblo": "pljucno-deblo",
             "pljucne-arterije": "pljucne-arterije", "zgornja-votla-vena": "votli-veni", "spodnja-votla-vena": "votli-veni", "desna-brahiocefalicna-vena": "brahiocefalicni-veni", "leva-brahiocefalicna-vena": "brahiocefalicni-veni",
             "v-azygos": "v-azygos", "pv-lz": "pljucne-vene", "pv-ls": "pljucne-vene", "pv-dz": "pljucne-vene", "pv-ds": "pljucne-vene"}
ZILE_RED = list(IMENA_ZIL)


def opis(P, f, a, zp, m):
    """Vrednosti polj v točkah P: za razdelitev na dele in za slikanje tekstur."""
    q = {k: vz(f[k], P) for k in ("S0", "S", "Oz", "B", "uhl", "uhd", "cLV", "cRV", "vez")}
    for k in ("cLA", "cRA", "fLV", "fRV", "fLA", "fRA"): q[k] = vz(zp[k], P)
    o = np.full((len(ZILE_RED), len(P)), 99.0); t = {}
    for i, k in enumerate(ZILE_RED):  # razdalja do osi − polmer: hitreje kot polna polja žil
        A = a["osi"][k]; d, j = cKDTree(A[:, :3]).query(P); o[i] = d - A[j, 3]; t[k] = j / len(A)
    for k, r in (("aorta", 15.0), ("pljucno-deblo", 14.8)): i = ZILE_RED.index(k); o[i] = np.minimum(o[i], np.linalg.norm(P - a["sin"][k][0], axis=1) - r)  # izbokline ob zaklopkah
    q["zila"] = (o - np.array([ZILE[k][2] for k in ZILE_RED])[:, None]).argmin(0); q["zd"] = o.min(0); return q


def razdeli(P, q, a):
    """Del (id) za vsako točko telesa in tkivo."""
    n = len(P); znotraj = (q["B"] < 0.45) & (q["B"] < -q["S"] + 0.25); ch = np.stack([q["cLV"], q["cRV"], np.minimum(q["cLA"], q["uhl"]), np.minimum(q["cRA"], q["uhd"])])
    kri = ch.argmin(0); vch = np.stack([q["fLV"], q["fRV"], np.minimum(q["fLA"], q["uhl"] - 1.5), np.minimum(q["fRA"], q["uhd"] - 1.7)]); zun = vch.argmin(0)
    IM = np.array(["levi-prekat", "desni-prekat", "levi-preddvor", "desni-preddvor"], object); del_ = np.where(znotraj, IM[kri], IM[zun]).astype(object)
    zil = np.where(znotraj, (ch.min(0) > 1.2) & (q["zd"] < 3), (q["Oz"] < q["S0"] - 0.0) & (q["Oz"] < 0.9) & (q["S0"] > 0.0)); zi = np.array([IMENA_ZIL[k] for k in ZILE_RED], object)
    for C, v in ((a["PV"], a["sin"]["pljucno-deblo"][1]), (a["AV"], a["sin"]["aorta"][1])): zil &= ~(znotraj & ((P - C) @ v < 0) & (np.linalg.norm(P - C, axis=1) < 20))  # pod zaklopko je že prekat
    uhl = (np.where(znotraj, q["uhl"] < q["cLA"], q["uhl"] - 1.5 < q["fLA"])) & (del_ == "levi-preddvor"); uhd = (np.where(znotraj, q["uhd"] < q["cRA"], q["uhd"] - 1.7 < q["fRA"])) & (del_ == "desni-preddvor")
    del_[uhl] = "levo-srcno-uho"; del_[uhd] = "desno-srcno-uho"
    blizu = lambda ver: (lambda T, R: (lambda d, j: d - R[j])(*T.query(P)))(cKDTree(np.concatenate([p for p, _ in ver])), np.concatenate([r for _, r in ver]))
    C, nP = a["sin"]["pljucno-deblo"][:2]; con = (del_ == "desni-prekat") & ((P - a["PV"]) @ nP > -19) & (np.linalg.norm(P - a["PV"], axis=1) < 30); del_[con] = "conus-arteriosus"
    pret = znotraj & (np.maximum(q["cLV"], q["cRV"]) < 16) & np.isin(del_, ["levi-prekat", "desni-prekat"]) & ((q["fLV"] < -1) | (kri == 1)); del_[pret] = "medprekatni-pretin"
    lv, rv = znotraj & (kri == 0), znotraj & (kri == 1); pap = blizu([v for k in a["pap"].values() for v in k["verige"]]); tr = blizu(a["trak"])
    del_[lv & (q["cLV"] < -0.35) & (del_ == "levi-prekat")] = "trabekule-levega-prekata"; del_[rv & (q["cRV"] < -0.45) & (del_ == "desni-prekat")] = "trabekule-desnega-prekata"; del_[rv & (tr < 0.9)] = "trabekule-desnega-prekata"
    del_[(lv | rv) & (pap < 1.6)] = "papilarne-misice"
    ra = znotraj & (del_ == "desni-preddvor"); gl = blizu(a["glav"]); gr = blizu(a["greben"]); stA, nF, obr = a["fossa"]; del_[ra & (gl < 1.0)] = "glavnicaste-misice"; del_[ra & (gr < 1.6)] = "mejni-greben"; del_[ra & (cKDTree(np.vstack([obr, [stA], (obr + stA) / 2])).query(P)[0] < 4.0)] = "ovalna-kotanja"
    del_[zil] = zi[q["zila"][zil]]; del_[(q["vez"] < 0.35) & ~znotraj & (q["S0"] > 5)] = "arterijska-vez"
    return del_, znotraj, zil


def razrezi(V, F, phi, *atr):
    """Razdeli mrežo po ničelni črti polja phi (vrednosti v ogliščih). Vrne V, F(+), F(−), izvorne trikotnike, atribute in robove reza."""
    phi = np.where(np.abs(phi) < 1e-4, 1e-4, phi); p = phi[F] > 0; vs = p.sum(1); mes = (vs > 0) & (vs < 3); Fm = F[mes]; pm = p[mes]
    sam = np.where(pm.sum(1) == 1, pm.argmax(1), (~pm).argmax(1)); ix = np.arange(len(Fm)); a, b, c = Fm[ix, sam], Fm[ix, (sam + 1) % 3], Fm[ix, (sam + 2) % 3]  # a je sam na svoji strani
    R = np.sort(np.r_[np.c_[a, b], np.c_[a, c]], 1); u, inv = np.unique(R, axis=0, return_inverse=True); inv = inv.ravel(); dol = 0.012 / np.maximum(np.linalg.norm(V[u[:, 0]] - V[u[:, 1]], axis=1), 0.03); t = np.clip(phi[u[:, 0]] / (phi[u[:, 0]] - phi[u[:, 1]]), dol, 1 - dol);  # nov rob ni krajši od zrna GLB
    nov = lambda X: np.r_[X, X[u[:, 0]] * (1 - t)[:, None] + X[u[:, 1]] * t[:, None]]
    n = len(Fm); ab, ac = len(V) + inv[:n], len(V) + inv[n:]; ena = np.c_[a, ab, ac]; dve = np.r_[np.c_[ab, b, c], np.c_[ab, c, ac]]; ap = phi[a] > 0; d2 = np.r_[ap, ap]
    st = np.flatnonzero(mes); izvor_p = np.r_[np.flatnonzero(vs == 3), st[ap], np.r_[st, st][~d2]]; izvor_m = np.r_[np.flatnonzero(vs == 0), st[~ap], np.r_[st, st][d2]]
    Fp = np.vstack([F[vs == 3], ena[ap], dve[~d2]]); Fn = np.vstack([F[vs == 0], ena[~ap], dve[d2]]); rob = np.where(ap[:, None], np.c_[ab, ac], np.c_[ac, ab])
    return nov(V), Fp, Fn, izvor_p, izvor_m, [nov(x) for x in atr], rob


def razpolovi(V, F, m):
    """Označenim trikotnikom razpolovi robove (sosedi se ujemajo: razpolovljen je rob, ne trikotnik)."""
    E = np.sort(np.stack([F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), 2); kl = E[..., 0].astype(np.int64) * len(V) + E[..., 1]; izb = np.unique(kl[m])
    if not len(izb): return V, F
    je = np.isin(kl, izb); idx = np.where(je, len(V) + np.searchsorted(izb, np.where(je, kl, izb[0])), -1); V2 = np.vstack([V, (V[izb // len(V)] + V[izb % len(V)]) / 2]); O = []; vzorec = je @ np.array([1, 2, 4])
    for s in range(8):
        k = vzorec == s; (a, b, c), (x, y, z) = F[k].T, idx[k].T
        L = {0: [(a, b, c)], 1: [(a, x, c), (x, b, c)], 2: [(a, b, y), (a, y, c)], 4: [(a, b, z), (z, b, c)], 3: [(x, b, y), (a, x, y), (a, y, c)], 6: [(y, c, z), (a, b, y), (a, y, z)], 5: [(a, x, z), (x, b, c), (x, c, z)], 7: [(a, x, z), (x, b, y), (z, y, c), (x, y, z)]}[s]; O += [np.stack(t, 1) for t in L]
    return V2, np.vstack(O)


def rezna(f, G, cilj, rob, vrv):
    """Rezna ploskev: ničelna ploskev polja G znotraj tkiva (U < 0)."""
    V, F, _, _ = marching_cubes(G, 0.0, step_size=2); V = V * K + LO; w = vz(f["U"], V); F = F[(w[F] < 6).any(1)]; u, i = np.unique(F, return_inverse=True); V, F = V[u], i.reshape(-1, 3)
    for _ in range(8):
        if len(F) > cilj * 1.05: V, F = fs.simplify(V.astype(np.float32), F.astype(np.uint32), target_count=cilj, agg=6)
    V = V.astype(float); F = F.astype(np.int64)
    for _ in range(4):  # gostejša ob robu tkiva, da rob sledi steni
        w = vz(f["U"], V); d = np.linalg.norm(V[F] - V[F[:, [1, 2, 0]]], axis=2).max(1); m = (w[F].min(1) < 0.5 * d) & (w[F].max(1) > -0.3 * d); V, F = razpolovi(V, F, m & (d > rob)); V = na_nivo(G, V, 0.0, 2)
    V, _, Fn, *_ = razrezi(V, F, vz(f["U"], V) - 0.12); u, i = np.unique(Fn, return_inverse=True); V, F = V[u], i.reshape(-1, 3); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); g = -grad(G, V, 1.0)
    if np.median((n * g[F[:, 0]]).sum(1)) < 0: F = F[:, ::-1]
    F = F[np.linalg.norm(n, axis=1) > 1e-6]; E = np.sort(np.r_[F[:, :2], F[:, 1:], F[:, ::2]], 1); e_, c = np.unique(E, axis=0, return_counts=True); rb = np.unique(e_[c == 1]); a, b = vrv[:, 0], vrv[:, 1]  # rob reza se prilepi na rob telesa
    t = np.linspace(0, 1, 5)[:, None, None]; T = (a * (1 - t) + b * t).reshape(-1, 3); d, j = cKDTree(T).query(V[rb]); k = d < 0.8; V[rb[k]] = T[j[k]]; return V, F, g


def ustna_guba(f, cB, sred, os_, polm, kot0, sir, vis):
    """Polmesečasta guba ob ustju (zaklopka spodnje votle vene, venčnega sinusa)."""
    u = e(np.cross(os_, [0.2, 0.3, 1])); v = np.cross(os_, u); X = np.linspace(-1, 1, 17); s = np.linspace(0, 1, 6); M = np.empty((17, 6, 3))
    for i, x in enumerate(X):
        k = kot0 + x * sir; r = np.cos(k) * u + np.sin(k) * v
        for j, y in enumerate(s): M[i, j] = sred + r * (polm + 0.8 - y * vis * max(1 - x * x, 0.05) ** 0.7) + os_ * (y * vis * 0.45 * max(1 - x * x, 0.05))
    return M


def razdvoji(x, G):
    """Venčno žilo prereže rezna ploskev: pravi del, del na pokrovu in ploskvica čez svetlino."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    v, F, dl, tk, pot = x[:5]; phi = vz(G, v); cela = x[5]  # cela pot žile: odločitve so enake na računalniku in telefonu
    d_ = np.r_[0, np.linalg.norm(np.diff(cela, axis=0), axis=1)]; z = vz(G, cela) > 0; kos = np.cumsum(np.r_[0, np.diff(z.astype(int)) != 0]); dol = np.bincount(kos, d_)
    if 0 < z.sum() < len(z): phi = np.where((z & (dol[kos] < 9.0))[cKDTree(cela).query(v)[1]], -1.0, phi)  # kratki ostanki med dvema rezoma gredo s pokrovom
    if (phi > 0).all(): return [x[:5]]
    if (phi < 0).all() or (vz(G, cela) > 0).mean() < 0.2 or (vz(G, cela) > 1).sum() <= 14: return [(v, F, dl, tk + "-p", pot)]  # samo drobec za rezom: žila gre s pokrovom
    v, Fp, Fn, _, _, _, rob = razrezi(v, F, phi); s, inv = np.unique(rob, return_inverse=True); rr = inv.reshape(-1, 2); nk, l = connected_components(coo_matrix((np.ones(len(rr)), (rr[:, 0], rr[:, 1])), (len(s),) * 2), directed=False)
    c = np.array([v[s[l == i]].mean(0) for i in range(nk)]); k = len(v); c = np.vstack([v[s], c]); c[len(s) :] += grad(G, c[len(s) :], 1.0) * 0.12; v = np.vstack([v, c]); pok = np.c_[k + rr, k + len(s) + l[rr[:, 0]]]; n = np.cross(v[pok[:, 1]] - v[pok[:, 0]], v[pok[:, 2]] - v[pok[:, 0]]); obr = (n * grad(G, v[pok[:, 2]], 1.0)).sum(1) > 0; pok[obr] = pok[obr][:, ::-1]; izh = []
    for F_, t in ((np.vstack([Fp, pok]), tk), (Fn, tk + "-p")): u, i = np.unique(F_, return_inverse=True); izh.append((v[u], i.reshape(-1, 3), dl, t, pot))
    return izh


def ob_rezu(x, G, S):
    """Žila, ki teče vzdolž rezne ploskve, se umakne na eno stran: rez jo prečka kratko, zato je prerez okrogel in ne dolga reža."""
    P, r = x["P"], x["r"]
    if len(P) < 8 or x["ime"] == "leva-vencna-arterija" or np.abs(vz(G, P)).min() > r.max() + 0.6: return
    g = vz(G, P); s = np.where(g1(g, 5.0, mode="nearest") > 0, 1.0, -1.0); n = grad(S, P, 1.2)
    for _ in range(6):
        q = np.clip(r + 0.5 - s * vz(G, P), 0, 1.2); d = grad(G, P, 1.0); d -= n * (d * n).sum(1)[:, None]; q[vz(S, P) < -3.5] = 0; q[:3] = 0; P = P + d * g1(q * s, 0.8)[:, None]
    x["P"] = P + grad(S, P, 1.2) * (vz(S, x["P"]) - vz(S, P))[:, None]


def zgladi(F, del_, n, lastna):
    """Večinsko glasovanje po robovih: gladke meje med deli."""
    Ek = np.sort(np.r_[F[:, :2], F[:, 1:], F[:, ::2]], 1); t = np.tile(np.arange(len(F)), 3); o = np.lexsort((Ek[:, 1], Ek[:, 0])); Ek, t = Ek[o], t[o]; p = np.flatnonzero((Ek[1:] == Ek[:-1]).all(1)); A = np.r_[t[p], t[p + 1]]; B = np.r_[t[p + 1], t[p]]; im, L = np.unique(del_.astype(str), return_inverse=True)
    for _ in range(n): G = np.zeros((len(F), len(im)), np.float32); np.add.at(G, (A, L[B]), 1); G[np.arange(len(F)), L] += lastna; L = G.argmax(1)
    return im, L


def main(m, naprava):
    c = CILJ[naprava]; f, a, zz = polja_telesa(m); zp = np.load(f"{m}/polja.npz"); zp = {k: zp[k] for k in ("cLA", "cRA", "fLV", "fRV", "fLA", "fRA")}
    if os.path.exists(f"{m}/G.npy"): G = np.load(f"{m}/G.npy")
    else: G = odpri.polje(f, a, zp); np.save(f"{m}/G.npy", G)
    for x in zz["zile"]: ob_rezu(x, G, f["S"])
    V, F, _, _ = marching_cubes(f["U"], 0.0, method="lewiner"); V = V * K + LO
    # odstrani lebdeče delce
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    E = np.r_[F[:, :2], F[:, 1:]]; _, l = connected_components(coo_matrix((np.ones(len(E), np.int8), (E[:, 0], E[:, 1])), (len(V),) * 2), directed=False); st = np.bincount(l); F = F[st[l[F[:, 0]]] > 4000]; print("polna mreža", len(F), "komponent", (st > 4000).sum())
    V2, F2 = fs.simplify(V.astype(np.float32), F.astype(np.uint32), target_count=c["telo"], agg=5)
    for _ in range(12):
        if len(F2) <= c["telo"] * 1.02: break
        V2, F2 = fs.simplify(V2, F2.astype(np.uint32), target_count=c["telo"], agg=8)
    V2 = V2.astype(float); F2 = zapri.ocisti(V2, F2.astype(np.int64))
    fn = np.cross(V2[F2[:, 1]] - V2[F2[:, 0]], V2[F2[:, 2]] - V2[F2[:, 0]]); g = grad(f["U"], V2[F2].mean(1)); ob = (fn * g).sum(1)
    if np.median(ob) < 0: F2 = F2[:, ::-1]; fn = -fn
    nor = np.zeros_like(V2)
    for k in range(3): np.add.at(nor, F2[:, k], fn)
    nor /= np.linalg.norm(nor, axis=1, keepdims=True) + 1e-12; gg = grad(f["U"], V2, 0.7); w = np.clip((nor * gg).sum(1), 0, 1)[:, None] ** 2; nor = nor * (1 - 0.6 * w) + gg * 0.6 * w; nor /= np.linalg.norm(nor, axis=1, keepdims=True) + 1e-12
    sr = V2[F2].mean(1); q = opis(sr, f, a, zp, m); del_, zn, zil = razdeli(sr, q, a)
    im, L = zgladi(F2, del_, 6, 1.4)
    im = np.append(im, "arterijska-vez"); L[(q["vez"] < 0.6) & ~zn & (q["Oz"] > 0.2)] = len(im) - 1
    kosi = []; tk = np.where(zn, "endokard", "epikard").astype(object); zi = np.isin(im[L], list(set(IMENA_ZIL.values()) | {"arterijska-vez"})); tk[zi & ~zn] = "zila"; tk[zi & zn] = "svetlina"
    V2, Fp, Fn, ip, im_, (nor,), rob_ = razrezi(V2, F2, vz(G, V2), nor); nor = nor / (np.linalg.norm(nor, axis=1, keepdims=True) + 1e-9)
    w = zapri.zvari(V2, 0.008); Fp, Fn = w[Fp], w[Fn]; cel = lambda F: (F[:, 0] != F[:, 1]) & (F[:, 1] != F[:, 2]) & (F[:, 0] != F[:, 2]); Fp, ip, Fn, im_ = Fp[cel(Fp)], ip[cel(Fp)], Fn[cel(Fn)], im_[cel(Fn)]  # prekratki robovi ob rezu se zlepijo na obeh straneh enako
    dv = im[L]; ohrani = tk[im_] != "endokard"  # notranjosti pokrova nikoli ni videti
    kosi.append(dict(vrsta="telo", V=V2, F=np.vstack([Fp, Fn[ohrani]]), N=nor, del_=np.r_[dv[ip], dv[im_][ohrani]], tk=np.r_[tk[ip], np.array([t + "-p" for t in tk[im_][ohrani]], object)])); kosi[-1]["F"] = zapri.po_skupinah(V2, kosi[-1]["F"], kosi[-1]["tk"])
    # rez
    Vr, Fr, Nr = rezna(f, G, c["rez"], c["rob"], V2[rob_]); robP = zapri.robovi(Fp)[0]; Vr, Fr = zapri.prilepi(Vr, Fr, V2, robP, lambda P: -grad(G, P, 1.0)); Nr = -grad(G, Vr, 1.0); qr = opis(Vr[Fr].mean(1), f, a, zp, m); dr, _, _ = razdeli(Vr[Fr].mean(1), dict(qr, B=np.full(len(Fr), 9.0)), a); pr = (np.maximum(qr["cLV"], qr["cRV"]) < 14) & (np.abs(qr["cLV"] - qr["cRV"]) < 12) & (qr["fLV"] < 0.5) & np.isin(dr, ["levi-prekat", "desni-prekat"]); dr[pr] = "medprekatni-pretin"; st = np.array(list(IMENA_ZIL.values()), object)[qr["zila"]]; pz = np.isin(st, ["aorta", "pljucno-deblo"]) & np.isin(dr, ["desno-srcno-uho", "levo-srcno-uho"]) & (qr["zd"] < np.maximum(2.7, np.minimum(qr["uhl"], qr["uhd"]))); dr[pz] = st[pz]; ir, Lr = zgladi(Fr, dr, 12, 0.9); dr = ir[Lr]; kosi.append(dict(vrsta="rez", V=Vr, F=zapri.obrni_rezine(Vr, Fr, 2e-3), N=Nr, del_=dr.astype(str), tk=np.full(len(Fr), "rez", object)))
    # lističi
    Z = zz["zakl"][naprava]; IMENA = {}
    def lista(M, deb, dl, ime, tkv):
        v, f_ = lupina(M, deb); cel = "pljucna" in ime or "aortna" in ime; phi = vz(G, v) + 0.3; phi = phi - 99 if cel and (phi > 0).mean() < 0.35 else phi; v, Fp, Fn, *_ = razrezi(v, f_, phi);
        for F_, t in ((zapri.pokrov(v, Fp)[1] if len(Fp) else Fp, tkv), (zapri.pokrov(v, Fn)[1] if len(Fn) else Fn, tkv + "-p")):
            if len(F_): u, i = np.unique(F_, return_inverse=True); kosi.append(dict(vrsta="list", V=v[u], F=i.reshape(-1, 3), N=None, del_=np.full(len(F_), dl, object), tk=np.full(len(F_), t, object), M=M, ime=ime))
    for k in ("mitralna", "trikuspidalna"):
        for ime, M, deb in Z[k][0]: lista(M, deb, "av-zaklopki", ime, "zaklopka")
    for k, dl in (("aortna", "aortna-zaklopka"), ("pljucna", "pljucna-zaklopka")):
        for M, D in Z[k]: lista(M, D, dl, k, "zaklopka")
    lista(ustna_guba(f, None, np.array([-47, -1.5, -20.5]), e([0.25, 1, 0.3]), 9.0, 1.2, 1.35, 5.0), 0.7, "zaklopki-ustij", "IVC", "zaklopka"); p0, u = a["cs"]; lista(ustna_guba(f, None, p0 + u * 7.0, u, 3.6, 2.6, 1.3, 2.4), 0.6, "zaklopki-ustij", "CS", "zaklopka")
    # tetive in venčne žile
    tet = []; padle = [g for p in a["pap"].values() if (vz(G, p["verige"][0][0]) > 0).mean() < 0.75 for g in p["glave"]]  # papilarne mišice, ki jih rez odstrani
    for k in ("mitralna", "trikuspidalna"):
        T_ = Z[k][1]; ven = [vz(G, q[2][None])[0] < 0.5 or any(np.allclose(q[2], g) for g in padle) for q in T_]
        for p, r, _, deblo in T_:  # tetive, ki jih rez doseže, gredo cele s pokrovom
            p2, r2 = redci(p, r, c["tol"]); pre = ven[deblo] or (vz(G, T_[deblo][0]) < 0).any() or (vz(G, p) < -0.3).any()
            tet.append(cev_mreza(p2, r2 * (1 if naprava == "racunalnik" else 1.15), c["tetive"]) + ("av-zaklopki", "tetiva-p" if pre else "tetiva", p2))
    najv = {}
    najo = {}  # najdebelejša veja, ki ostane tudi v prerezu
    for x in zz["zile"]:
        najv[x["ime"]] = max(najv.get(x["ime"], 0), x["r"].max())
        if (vz(G, x["P"]) > 1).sum() > 14: najo[x["ime"]] = max(najo.get(x["ime"], 0), x["r"].max())
    ost = [x for x in zz["zile"] if x["r"].max() >= c["rmin"]]; gl_ = {x["ime"]: x["r"].max() for x in sorted(ost, key=lambda x: x["r"].max())}
    odpadle = []
    for x in ost:  # tanka veja, katere začetek ni ob nobeni drugi narisani žili, se podaljša do najbližje; če je ta predaleč, odpade
        dr = np.vstack([y["P"][y["r"] >= c["rmin"] * 0.8] for y in ost if y is not x and y["vrsta"] == x["vrsta"]]); d = np.linalg.norm(dr - x["P"][0], axis=1); j = int(d.argmin())
        if x["r"].max() >= 1.0 or x["r"].max() >= gl_[x["ime"]] or d[j] < 2.0: continue
        if d[j] > 12.0: odpadle.append(id(x)); continue
        n = max(3, int(d[j])); t = np.linspace(0, 1, n)[:, None]; P = dr[j] * (1 - t) + x["P"][0] * t; P[1:] = na_nivo(f["S"], P[1:], -0.3 * x["r"][0]); x["P"], x["r"] = np.vstack([P[:-1], x["P"]]), np.r_[np.full(n - 1, x["r"][0]), x["r"]]
    print("veje brez izvora", len(odpadle), "od", len(ost))
    for x in zz["zile"]:
        P, r = x["P"], x["r"]
        if id(x) in odpadle: continue
        if r.max() < c["rmin"] and r.max() < najv[x["ime"]] and not (r.max() >= najo.get(x["ime"], 9) and (vz(G, P) > 1).sum() > 14): continue  # vsako poimenovano žilo predstavlja vsaj najdebelejša veja
        if x["ime"] == "vencni-sinus": j = int(np.argmax((vz(f["U"], P) < 0.3) | (vz(f["S"], P) > -1.5))); P, r = P[max(j - 1, 0) :], r[max(j - 1, 0) :]  # ustje v preddvor ostane odprto
        k = r >= min(c["rmin"], r.max()) * 0.8; kon = len(r) - int(np.argmax(k[::-1])); P, r = P[:kon], r[:kon].copy()
        if len(P) < 5: continue
        nk = 1 if x.get("naprej") else min(8, len(r) // 2); r0 = r.copy(); r[-nk:] *= np.linspace(1, 0.35, nk) if nk > 1 else 1; P = P + grad(f["S"], P, 1.2) * ((r0 - r) * 0.8)[:, None]; p2, r2 = redci(P, r, c["tol"]); tet.append(cev_mreza(p2, r2, c["strani"] if r.max() > 0.7 else max(4, c["strani"] - 3)) + (x["ime"], "arterija" if x["vrsta"] == "art" else "vena", p2, x["P"]))
    tet = [y for x in tet for y in (razdvoji(x, G) if x[3] in ("arterija", "vena") else [x])]
    # prevodni sistem (shema)
    MV, TV, AV = a["MV"], a["TV"], a["AV"]; SA = na_nivo(zp["cRA"], [(-50, 40, 4)], 1.2)[0]; AVv = (MV * 0.42 + TV * 0.58) + np.array([-2, 4, -4]); sp = lambda P, r: krivulja(P, r, 1.5); aL, aR = a["konLV"], a["konRV"]; sred = (MV + TV) / 2
    hz = AVv + e(aL - MV) * 12; lp = [hz, hz * 0.6 + aL * 0.4 + e(MV - TV) * -2, aL * 0.95 + sred * 0.05]; dp = [hz, hz * 0.55 + aR * 0.45 + np.array([0, 2, -3]), aR * 0.93 + sred * 0.07]
    ps = [sp([SA + (0, 0.1, 0), SA + (0.5, -2.5, 0), SA + (1, -5, 0)], [1.6, 2.2, 1.2]), sp([AVv + (-2.5, 1, 0), AVv, AVv + (2.5, -1, 0)], [1.4, 2.4, 1.2]), sp([AVv, hz], [1.1, 1.0]), sp(lp, [1.0, 0.8, 0.5]), sp(dp, [0.9, 0.8, 0.5]), sp([SA, (SA + AVv) / 2 + (6, 4, 0), AVv], 0.6), sp([aL * 0.95 + sred * 0.05, aL + (6, 8, -4), aL + (4, 30, -18)], [0.6, 0.45, 0.35]), sp([aR * 0.93 + sred * 0.07, aR + (-10, 8, 4), aR + (-24, 24, 4)], [0.6, 0.45, 0.35])]
    for p, r in ps: p2, r2 = redci(p, r, c["tol"]); tet.append(cev_mreza(p2, r2, c["strani"]) + ("prevodni-sistem", "prevodni", p2))
    kosi.append(dict(vrsta="cevi", sez=tet)); n = {k["vrsta"]: 0 for k in kosi}
    for k in kosi: n[k["vrsta"]] += len(k["F"]) if "F" in k else sum(len(t[1]) for t in k["sez"])
    print(naprava, n, "skupaj", sum(n.values())); im, st = np.unique(kosi[0]["del_"], return_counts=True); print(dict(zip(im, st)))
    pickle.dump(dict(kosi=kosi), open(f"{m}/mreza-{naprava}.pkl", "wb"))


if __name__ == "__main__": main(sys.argv[1], sys.argv[2])
