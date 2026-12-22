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

e = lambda v: np.asarray(v, float) / (np.linalg.norm(v) + 1e-12)
REZ_N = e([0.033, -0.4478, -0.8935]); REZ_ODMIK = 22.0  # ravnina prereza: ohranjena stran n·x + d > 0 (mm)
CILJ = {"racunalnik": dict(telo=168000, tol=0.08, strani=9, tetive=5, rmin=0.40, rez=0.55, gm=1.6), "telefon": dict(telo=50000, tol=0.14, strani=5, tetive=3, rmin=0.62, rez=1.1, gm=3.0)}


def polja_telesa(m):
    pot = os.path.join(m, "skupno.npz"); a = pickle.load(open(f"{m}/an.pkl", "rb")); zz = pickle.load(open(f"{m}/zz.pkl", "rb"))
    if os.path.exists(pot): return dict(np.load(pot)), a, pickle.load(open(f"{m}/zz2.pkl", "rb"))
    z = np.load(f"{m}/an.npz"); S0, zap, Oz, B = (z[k] for k in ("S0", "zap", "Oz", "B")); rng = np.random.default_rng(4)
    S1 = smin(np.minimum(S0, zap), Oz, 1.5); mb = zap.copy()
    cs = next(x for x in zz["zile"] if x["ime"] == "vencni-sinus"); p0 = cs["P"][0]; RAc = np.array([-38, 8, 2.0]); u = e(RAc - p0); ust = [p0 + u * 3.5, p0 + u * 11]
    cev(B, ust, 3.4, 1.5); P = cs["P"]; s_ = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]; i0 = int(np.argmax(np.linalg.norm(P - p0, axis=1) > 9)); G = P[i0::5]; P2, r2 = krivulja(np.vstack([p0 + u * 6, p0 + u * 2.5, G]), np.r_[3.3, 3.8, cs["r"][i0::5]], 1.0); k = 9; P2[k:] = na_nivo(S1, P2[k:], -0.35 * r2[k:]); P2[k:] = g1(P2[k:], 1.5, axis=0, mode="nearest"); cs["P"], cs["r"] = P2, r2; a["cs"] = (p0, u)
    for x in zz["zile"]:  # maščobne blazinice ob glavnih vejah
        r = x["r"]; k = np.flatnonzero(r > 0.8)
        if len(k) < 6: continue
        P = x["P"][k]; n = grad(S0, P, 1.5); q = g1(rng.normal(size=len(k)), 4.0) * 2.6; w = np.clip((r[k] - 0.8) * 1.6, 0, 1); cev(mb, P - n * (1.2 + 2.0 * w)[:, None], r[k] + 0.5 + 2.9 * w + q * 0.55, 4.0)
    mb = np.maximum(mb, S0 - 7.0)
    S = smin(np.minimum(S0, mb), Oz, 1.5); cev(S, [p0 + u * 0.5, p0 + u * 8], 5.2, 3.0)
    for x in zz["zile"]: P = x["P"]; w = vz(S1, P); x["P"] = np.where((w < 1.0)[:, None], na_nivo(S, P, np.minimum(w, 0.0), 8), P)
    # arterijska vez
    A = np.array([24, 78.5, -12.0]); vA = na_nivo(Oz, [(23, 82, -15)], 0)[0]; o = a["osi"]; pa = o["pljucno-deblo"]; ao = o["aorta"]; d = np.linalg.norm(pa[:, None, :3] - ao[None, :, :3], axis=2); d[:, : int(len(ao) * 0.72)] = 99; d[: int(len(pa) * 0.62)] = 99; i, j = np.unravel_index(d.argmin(), d.shape); a["vez"] = (pa[i, :3], ao[j, :3]); vez = prazno(); cev(vez, [pa[i, :3], ao[j, :3]], 2.6); S = smin(S, vez, 1.5)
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
    q["zila"] = o.argmin(0); q["zd"] = o.min(0); return q


def razdeli(P, q, a):
    """Del (id) za vsako točko telesa in tkivo."""
    n = len(P); znotraj = (q["B"] < 0.45) & (q["B"] < -q["S"] + 0.25); ch = np.stack([q["cLV"], q["cRV"], np.minimum(q["cLA"], q["uhl"]), np.minimum(q["cRA"], q["uhd"])])
    kri = ch.argmin(0); vch = np.stack([q["fLV"], q["fRV"], np.minimum(q["fLA"], q["uhl"] - 1.5), np.minimum(q["fRA"], q["uhd"] - 1.7)]); zun = vch.argmin(0)
    IM = np.array(["levi-prekat", "desni-prekat", "levi-preddvor", "desni-preddvor"], object); del_ = np.where(znotraj, IM[kri], IM[zun]).astype(object)
    zil = np.where(znotraj, (ch.min(0) > 1.2) & (q["zd"] < 3), (q["Oz"] < q["S0"] - 0.0) & (q["Oz"] < 0.9) & (q["S0"] > 0.0)); zi = np.array([IMENA_ZIL[k] for k in ZILE_RED], object)
    uhl = (np.where(znotraj, q["uhl"] < q["cLA"], q["uhl"] - 1.5 < q["fLA"])) & (del_ == "levi-preddvor"); uhd = (np.where(znotraj, q["uhd"] < q["cRA"], q["uhd"] - 1.7 < q["fRA"])) & (del_ == "desni-preddvor")
    del_[uhl] = "levo-srcno-uho"; del_[uhd] = "desno-srcno-uho"
    blizu = lambda ver: (lambda T, R: (lambda d, j: d - R[j])(*T.query(P)))(cKDTree(np.concatenate([p for p, _ in ver])), np.concatenate([r for _, r in ver]))
    C, nP = a["sin"]["pljucno-deblo"][:2]; con = (del_ == "desni-prekat") & ((P - a["PV"]) @ nP > -19) & (np.linalg.norm(P - a["PV"], axis=1) < 30); del_[con] = "conus-arteriosus"
    pret = znotraj & (np.maximum(q["cLV"], q["cRV"]) < 13.5) & np.isin(del_, ["levi-prekat", "desni-prekat"]) & (q["fLV"] < -1); del_[pret] = "medprekatni-pretin"
    lv, rv = znotraj & (kri == 0), znotraj & (kri == 1); pap = blizu([v for k in a["pap"].values() for v in k["verige"]]); tr = blizu(a["trak"])
    del_[lv & (q["cLV"] < -0.35) & np.isin(del_, ["levi-prekat", "medprekatni-pretin"])] = "trabekule-levega-prekata"; del_[rv & (q["cRV"] < -0.45) & np.isin(del_, ["desni-prekat", "medprekatni-pretin"])] = "trabekule-desnega-prekata"; del_[rv & (tr < 0.9)] = "trabekule-desnega-prekata"
    del_[(lv | rv) & (pap < 1.6)] = "papilarne-misice"
    ra = znotraj & (del_ == "desni-preddvor"); gl = blizu(a["glav"]); gr = blizu(a["greben"]); stA, nF, obr = a["fossa"]; del_[ra & (gl < 1.0)] = "glavnicaste-misice"; del_[ra & (gr < 1.6)] = "mejni-greben"; del_[ra & (cKDTree(np.vstack([obr, [stA], (obr + stA) / 2])).query(P)[0] < 4.0)] = "ovalna-kotanja"
    del_[zil] = zi[q["zila"][zil]]; del_[(q["vez"] < 0.35) & ~znotraj & (q["S0"] > 5)] = "arterijska-vez"
    return del_, znotraj, zil


def rezna(f, zz, korak, gm):
    """Ravninska mreža reza: rob iz polja, notranje točke, Delaunay; koordinate (2D) in 3D."""
    n = REZ_N; o0 = REZ_N * REZ_D; z = -n; x = e(np.cross((0, 1, 0), z)); y = np.cross(z, x); h = 0.25; U0 = np.arange(-86, 86, h); V0 = np.arange(-70, 130, h); X, Y = np.meshgrid(U0, V0, indexing="ij")
    Q = (o0 + X[..., None] * x + Y[..., None] * y).reshape(-1, 3); w = vz(f["U"], Q)
    Pz = np.concatenate([q["P"] for q in zz["zile"]]); Rz = np.concatenate([q["r"] for q in zz["zile"]]); d, j = cKDTree(Pz).query(Q, distance_upper_bound=4.5); w = np.minimum(w, np.where(np.isfinite(d), d - Rz[np.minimum(j, len(Rz) - 1)], 9)); w = w.reshape(X.shape) - 0.08
    w[(np.abs(X) > 85) | (Y < -69) | (Y > 129)] = 9; rob = []
    for c in find_contours(w, 0.0):
        c = c * h + [U0[0], V0[0]]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(c, axis=0), axis=1))]
        if s[-1] < 3: continue
        k = max(8, int(s[-1] / korak)); t = np.linspace(0, s[-1], k, endpoint=False); rob.append(np.c_[np.interp(t, s, c[:, 0]), np.interp(t, s, c[:, 1])])
    rob = np.vstack(rob); iz = lambda P: vz2(w, (P - [U0[0], V0[0]]) / h); g = np.arange(-86, 86, gm); G = np.stack(np.meshgrid(g, np.arange(-70, 130, gm), indexing="ij"), -1).reshape(-1, 2); G = G[iz(G) < -0.9]
    P = np.vstack([rob, G]); T = Delaunay(P).simplices; c = P[T]; sr = c.mean(1); T = T[(iz(sr) < 0.02) & (iz((c[:, 0] + c[:, 1]) / 2) < 0.25) & (iz((c[:, 1] + c[:, 2]) / 2) < 0.25) & (iz((c[:, 0] + c[:, 2]) / 2) < 0.25)]
    p, q = P[T[:, 1]] - P[T[:, 0]], P[T[:, 2]] - P[T[:, 0]]; a2 = p[:, 0] * q[:, 1] - p[:, 1] * q[:, 0]; T = np.where((a2 > 0)[:, None], T, T[:, ::-1]); T = T[np.abs(a2) > 1e-4]; u, i = np.unique(T, return_inverse=True); P = P[u]; return o0 + P[:, :1] * x + P[:, 1:] * y, i.reshape(T.shape)


def vz2(W, Q):
    from scipy.ndimage import map_coordinates
    return map_coordinates(W, np.asarray(Q).T, order=1, mode="nearest")


REZ_D = 0.0  # nastavi main: n·x na ravnini


def ustna_guba(f, cB, sred, os_, polm, kot0, sir, vis):
    """Polmesečasta guba ob ustju (zaklopka spodnje votle vene, venčnega sinusa)."""
    u = e(np.cross(os_, [0.2, 0.3, 1])); v = np.cross(os_, u); X = np.linspace(-1, 1, 17); s = np.linspace(0, 1, 6); M = np.empty((17, 6, 3))
    for i, x in enumerate(X):
        k = kot0 + x * sir; r = np.cos(k) * u + np.sin(k) * v
        for j, y in enumerate(s): M[i, j] = sred + r * (polm + 0.8 - y * vis * (1 - x * x) ** 0.7) + os_ * (y * vis * 0.45 * (1 - x * x))
    return M


def zgladi(F, del_, n, lastna):
    """Večinsko glasovanje po robovih: gladke meje med deli."""
    Ek = np.sort(np.r_[F[:, :2], F[:, 1:], F[:, ::2]], 1); t = np.tile(np.arange(len(F)), 3); o = np.lexsort((Ek[:, 1], Ek[:, 0])); Ek, t = Ek[o], t[o]; p = np.flatnonzero((Ek[1:] == Ek[:-1]).all(1)); A = np.r_[t[p], t[p + 1]]; B = np.r_[t[p + 1], t[p]]; im, L = np.unique(del_.astype(str), return_inverse=True)
    for _ in range(n): G = np.zeros((len(F), len(im)), np.float32); np.add.at(G, (A, L[B]), 1); G[np.arange(len(F)), L] += lastna; L = G.argmax(1)
    return im, L


def main(m, naprava):
    global REZ_D
    c = CILJ[naprava]; f, a, zz = polja_telesa(m); zp = np.load(f"{m}/polja.npz"); zp = {k: zp[k] for k in ("cLA", "cRA", "fLV", "fRV", "fLA", "fRA")}; REZ_D = float(a["MV"] @ REZ_N) - REZ_ODMIK
    V, F, _, _ = marching_cubes(f["U"], 0.0, method="lewiner"); V = V * K + LO
    # odstrani lebdeče delce
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    E = np.r_[F[:, :2], F[:, 1:]]; _, l = connected_components(coo_matrix((np.ones(len(E), np.int8), (E[:, 0], E[:, 1])), (len(V),) * 2), directed=False); st = np.bincount(l); F = F[st[l[F[:, 0]]] > 4000]; print("polna mreža", len(F), "komponent", (st > 4000).sum())
    V2, F2 = fs.simplify(V.astype(np.float32), F.astype(np.uint32), target_count=c["telo"], agg=5)
    for _ in range(12):
        if len(F2) <= c["telo"] * 1.02: break
        V2, F2 = fs.simplify(V2, F2.astype(np.uint32), target_count=c["telo"], agg=8)
    V2 = V2.astype(float)
    fn = np.cross(V2[F2[:, 1]] - V2[F2[:, 0]], V2[F2[:, 2]] - V2[F2[:, 0]]); g = grad(f["U"], V2[F2].mean(1)); ob = (fn * g).sum(1)
    if np.median(ob) < 0: F2 = F2[:, ::-1]; fn = -fn
    nor = np.zeros_like(V2)
    for k in range(3): np.add.at(nor, F2[:, k], fn)
    nor /= np.linalg.norm(nor, axis=1, keepdims=True) + 1e-12; gg = grad(f["U"], V2, 0.7); w = np.clip((nor * gg).sum(1), 0, 1)[:, None] ** 2; nor = nor * (1 - 0.6 * w) + gg * 0.6 * w; nor /= np.linalg.norm(nor, axis=1, keepdims=True) + 1e-12
    sr = V2[F2].mean(1); q = opis(sr, f, a, zp, m); del_, zn, zil = razdeli(sr, q, a)
    im, L = zgladi(F2, del_, 6, 1.4)
    im = np.append(im, "arterijska-vez"); L[(q["vez"] < 0.6) & ~zn & (q["Oz"] > 0.2)] = len(im) - 1
    kosi = []; tk = np.where(zn, "endokard", "epikard").astype(object); zi = np.isin(im[L], list(set(IMENA_ZIL.values()) | {"arterijska-vez"})); tk[zi & ~zn] = "zila"; tk[zi & zn] = "svetlina"
    kosi.append(dict(vrsta="telo", V=V2, F=F2, N=nor, del_=im[L], tk=tk))
    # rez
    Vr, Fr = rezna(f, zz, c["rez"], c["gm"]); qr = opis(Vr[Fr].mean(1), f, a, zp, m); dr, _, _ = razdeli(Vr[Fr].mean(1), dict(qr, B=np.full(len(Fr), 9.0)), a); pr = (np.maximum(qr["cLV"], qr["cRV"]) < 14) & (np.abs(qr["cLV"] - qr["cRV"]) < 12) & (qr["fLV"] < 0.5) & np.isin(dr, ["levi-prekat", "desni-prekat"]); dr[pr] = "medprekatni-pretin"; ir, Lr = zgladi(Fr, dr, 12, 0.9); dr = ir[Lr]; kosi.append(dict(vrsta="rez", V=Vr, F=Fr, N=np.broadcast_to(-REZ_N, Vr.shape).copy(), del_=dr.astype(str), tk=np.full(len(Fr), "rez", object)))
    # lističi
    Z = zz["zakl"][naprava]; IMENA = {}
    def lista(M, deb, dl, ime, tkv): v, f_ = lupina(M, deb); kosi.append(dict(vrsta="list", V=v, F=f_, N=None, del_=np.full(len(f_), dl, object), tk=np.full(len(f_), tkv, object), M=M, ime=ime))
    for k in ("mitralna", "trikuspidalna"):
        for ime, M, deb in Z[k][0]: lista(M, deb, "av-zaklopki", ime, "zaklopka")
    for k, dl in (("aortna", "aortna-zaklopka"), ("pljucna", "pljucna-zaklopka")):
        for M, D in Z[k]: lista(M, D, dl, k, "zaklopka")
    lista(ustna_guba(f, None, np.array([-47, -1.5, -20.5]), e([0.25, 1, 0.3]), 9.0, 1.2, 1.35, 5.0), 0.7, "zaklopki-ustij", "IVC", "zaklopka"); p0, u = a["cs"]; lista(ustna_guba(f, None, p0 + u * 7.0, u, 3.6, 2.6, 1.3, 2.4), 0.6, "zaklopki-ustij", "CS", "zaklopka")
    # tetive in venčne žile
    tet = []
    for k in ("mitralna", "trikuspidalna"):
        for p, r in Z[k][1]: p2, r2 = redci(p, r, c["tol"]); tet.append(cev_mreza(p2, r2 * (1 if naprava == "racunalnik" else 1.15), c["tetive"], (False, False)) + ("av-zaklopki", "tetiva", p2))
    najv = {}
    for x in zz["zile"]: najv[x["ime"]] = max(najv.get(x["ime"], 0), x["r"].max())
    for x in zz["zile"]:
        P, r = x["P"], x["r"]
        if r.max() < c["rmin"] and r.max() < najv[x["ime"]]: continue  # vsako poimenovano žilo predstavlja vsaj najdebelejša veja
        k = r >= min(c["rmin"], r.max()) * 0.8; kon = len(r) - int(np.argmax(k[::-1])); P, r = P[:kon], r[:kon].copy()
        if len(P) < 5: continue
        nk = min(8, len(r) // 2); r[-nk:] *= np.linspace(1, 0.35, nk); p2, r2 = redci(P, r, c["tol"]); tet.append(cev_mreza(p2, r2, c["strani"] if r.max() > 0.7 else max(4, c["strani"] - 3)) + (x["ime"], "arterija" if x["vrsta"] == "art" else "vena", p2))
    # prevodni sistem (shema)
    MV, TV, AV = a["MV"], a["TV"], a["AV"]; SA = na_nivo(zp["cRA"], [(-50, 40, 4)], 1.2)[0]; AVv = (MV * 0.42 + TV * 0.58) + np.array([-2, 4, -4]); sp = lambda P, r: krivulja(P, r, 1.5); aL, aR = a["konLV"], a["konRV"]; sred = (MV + TV) / 2
    hz = AVv + e(aL - MV) * 12; lp = [hz, hz * 0.6 + aL * 0.4 + e(MV - TV) * -2, aL * 0.95 + sred * 0.05]; dp = [hz, hz * 0.55 + aR * 0.45 + np.array([0, 2, -3]), aR * 0.93 + sred * 0.07]
    ps = [sp([SA + (0, 0.1, 0), SA + (0.5, -2.5, 0), SA + (1, -5, 0)], [1.6, 2.2, 1.2]), sp([AVv + (-2.5, 1, 0), AVv, AVv + (2.5, -1, 0)], [1.4, 2.4, 1.2]), sp([AVv, hz], [1.1, 1.0]), sp(lp, [1.0, 0.8, 0.5]), sp(dp, [0.9, 0.8, 0.5]), sp([SA, (SA + AVv) / 2 + (6, 4, 0), AVv], 0.6), sp([aL * 0.95 + sred * 0.05, aL + (6, 8, -4), aL + (4, 30, -18)], [0.6, 0.45, 0.35]), sp([aR * 0.93 + sred * 0.07, aR + (-10, 8, 4), aR + (-24, 24, 4)], [0.6, 0.45, 0.35])]
    for p, r in ps: p2, r2 = redci(p, r, c["tol"]); tet.append(cev_mreza(p2, r2, c["strani"]) + ("prevodni-sistem", "prevodni", p2))
    kosi.append(dict(vrsta="cevi", sez=tet)); n = {k["vrsta"]: 0 for k in kosi}
    for k in kosi: n[k["vrsta"]] += len(k["F"]) if "F" in k else sum(len(t[1]) for t in k["sez"])
    print(naprava, n, "skupaj", sum(n.values())); im, st = np.unique(kosi[0]["del_"], return_counts=True); print(dict(zip(im, st)))
    pickle.dump(dict(kosi=kosi, rezN=REZ_N, rezD=REZ_D), open(f"{m}/mreza-{naprava}.pkl", "wb"))


if __name__ == "__main__": main(sys.argv[1], sys.argv[2])
