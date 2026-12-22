"""Ledvica 56, korak 3: UV (xatlas in ravne karte rezne ploskve), razrez na dele celote in prereza (Manifold), zaprte mreže z UV in normalami."""
import numpy as np, numba as nb, manifold3d as mf, xatlas
from scipy.spatial import cKDTree
from orodja import *
from mreza import SL, SPOJ, tri

MAXC, NDW = 10.0, 0.8
GOST = {"ovojnica": 1.25, "skorja": 0.5, "piramida": 0.55, "papila": 0.9, "arterija": 0.8, "vena": 0.7, "meh": 0.85, "secevod": 1.0, "mascoba": 0.6, "mascobaR": 1.0, "nadledvicna": 1.05}
RAVNE = {"ledvica": (-22.5, -56.0, 39.5, 56.0, 2.85), "debla": (-49.0, -11.5, -22.5, 14.5, 1.5), "secevod": (-24.6, -44.0, -22.5, -24.0, 1.5), "nadledvicna": (-37.0, 15.0, 13.0, 71.0, 2.1)}  # x0, y0, x1, y1, gostota


@nb.njit(cache=True)
def ogli(V, F, fn, kos):
    """Gladke skupine: okoli oglišča so ploskve skupaj, če si delijo rob s kotom pod mejo; vsaka skupina ima eno normalo. Vrne normale (F×3×3) in številko skupine."""
    n = len(V); st_ = np.zeros(n + 1, np.int64)
    for f in range(len(F)):
        for k in range(3): st_[F[f, k] + 1] += 1
    st_ = np.cumsum(st_); w = st_[:-1].copy(); sez = np.empty(st_[-1], np.int64)
    for f in range(len(F)):
        for k in range(3): v = F[f, k]; sez[w[v]] = f; w[v] += 1
    O = np.empty((len(F), 3, 3)); Sk = np.zeros((len(F), 3), np.int64); L = np.sqrt((fn**2).sum(1)) + 1e-20
    for v in range(n):
        a, m = st_[v], st_[v + 1] - st_[v]; g = np.arange(m)
        for _ in range(m):
            sprem = False
            for i in range(m):
                for j in range(i):
                    if g[i] == g[j]: continue
                    p, q = sez[a + i], sez[a + j]; skupni = 0
                    for x in F[p]:
                        for y in F[q]: skupni += x == y
                    if skupni >= 2 and (fn[p] * fn[q]).sum() > kos * L[p] * L[q]: g[i] = g[j] = min(g[i], g[j]); sprem = True
            if not sprem: break
        for i in range(m):
            c = np.zeros(3)
            for j in range(m):
                if g[j] == g[i]: c += fn[sez[a + j]]
            f = sez[a + i]
            for k in range(3):
                if F[f, k] == v: O[f, k] = c / (np.sqrt((c * c).sum()) + 1e-20); Sk[f, k] = g[i]
    return O, Sk


def razcepi(V, F, kos=0.4):
    """Oglišča, razcepljena ob ostrih robovih: V, N, F, izvor."""
    fn = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); O, Sk = ogli(V, F, fn, kos); k = F.reshape(-1) * 64 + Sk.reshape(-1); u, i, j = np.unique(k, return_index=True, return_inverse=True)
    return V[u // 64], O.reshape(-1, 3)[i], j.reshape(-1, 3), u // 64


def uv(T, W, trak):
    """Karte xatlas za vse osnovne mreže in ravne pravokotnike reza. Vrne sloje {ime: dict(V, N, F, px, izvor)} in preslikave ravnin."""
    A = xatlas.Atlas(); red = []; pov = 0
    for ime, (m, G, polje) in T.items():
        if ime.split("-")[0] not in GOST or ime.endswith(("zunaj", "cep", "polno")): continue
        V, F = tri(m); g = G.grad(polje, V, G.k * 1.6); V2, N, F2, izv = razcepi(V, F); g = g[izv]; w = st(0.75, 0.95, (g * N).sum(1))[:, None] * 0.7; N = e(N * (1 - w) + g * w); s = GOST[ime.split("-")[0]]
        A.add_mesh((V2 * s).astype(np.float32), F2.astype(np.uint32), N.astype(np.float32)); red.append((ime, V2, N, F2, izv)); pov += s * s * np.linalg.norm(np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]), axis=1).sum() / 2
    for ime, (x0, y0, x1, y1, s) in RAVNE.items(): V = np.array([(x0, y0, 0), (x1, y0, 0), (x1, y1, 0), (x0, y1, 0)], float); A.add_mesh((V * s).astype(np.float32), np.array([[0, 1, 2], [0, 2, 3]], np.uint32), np.tile([0, 0, 1.0], (4, 1)).astype(np.float32)); red.append((ime, V, None, None, None)); pov += s * s * (x1 - x0) * (y1 - y0)
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = MAXC; c.normal_deviation_weight = NDW; p = xatlas.PackOptions(); p.padding = 2; p.bilinear = True; p.create_image = False; p.resolution = 0; p.rotate_charts = True; p.resolution = W - trak; tpu = float(np.sqrt((W - trak) ** 2 * 0.80 / pov))
    while True:  # največja gostota, pri kateri vse karte sedejo na eno stran
        p.texels_per_unit = tpu; A.generate(c, p)
        if A.atlas_count == 1: break
        tpu *= 0.97
    s = 1.0; print("UV", A.width, A.height, "pik/mm (gostota 1):", round(tpu, 2)); assert max(A.width, A.height) <= W - trak
    S = {}; R = {}
    for i, (ime, V, N, F, izv) in enumerate(red):
        m, Q, q = A[i]; q = q * [A.width * s, A.height * s]
        if F is None: B = np.c_[V[m][:, :2], np.ones(len(m))]; R[ime] = np.linalg.lstsq(B, q, rcond=None)[0]  # (x, y, 1) → piksli
        else: S[ime] = dict(V=V[m], N=N[m], F=Q.astype(np.int64), px=q, izv=izv[m])
    return S, R


def vman(V, F, px, N, izv=None):
    """Manifold z lastnostmi (x, y, z, u, v, n); šivi UV in ostri robovi so zvarjeni prek merge vektorjev."""
    P = np.c_[V, px, N].astype(np.float32)
    if izv is None: return mf.Manifold(mf.Mesh(P, F.astype(np.uint32)))
    u, i, j = np.unique(izv, return_index=True, return_inverse=True); k = np.arange(len(izv)); m = i[j] != k; M = mf.Manifold(mf.Mesh(P, F.astype(np.uint32), merge_from_vert=k[m].astype(np.uint32), merge_to_vert=i[j][m].astype(np.uint32))); assert M.status() == mf.Error.NoError, M.status(); return M


def enobarvna(m, px):
    """Pomožno telo brez karte: vsi UV v eni barvni liniji traku."""
    V, F = tri(m); V2, N, F2, izv = razcepi(V, F); return vman(V2, F2, np.tile(px, (len(V2), 1)), N, izv)


def razmik(V, F, x, pol=0.006, za=0.03):
    """Lističa, ki se dotikata v istem položaju, a sta topološko ločena (nemnogoteren rob po zvaru), odmakne vsakega v svojo notranjost."""
    t = np.arange(len(V)); t[np.asarray(x.merge_from_vert, int)] = np.asarray(x.merge_to_vert, int)
    while (t != t[t]).any(): t = t[t]
    T = np.unique(t); d = cKDTree(V[T]).query_pairs(pol, output_type="ndarray")
    if not len(d): return V
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); N = np.zeros_like(V)
    for k in range(3): np.add.at(N, t[F[:, k]], n)
    b = np.unique(T[d]); N = e(N); O = V.copy(); zg = V[b, 2] > V[:, 2].max() - 1e-3; N[b[zg], 2] = 0; O[b] -= za * N[b]; return O[t]


def razstavi(M, z=None, ravnina=None, poen=0.004):
    """Manifold → (V, N, px, F, pokrov po trikotniku); pokrov (raven rez na višini z) dobi karto ravnine."""
    M = M.simplify(poen); x = M.to_mesh(); P = np.asarray(x.vert_properties, float); F = np.asarray(x.tri_verts, np.int64); V = P[:, :3].copy()
    if z is not None: V[np.abs(V[:, 2] - z) < 6e-3, 2] = z  # poenostavitev sme premakniti točko za 0,004 mm: rez ostane raven
    V = razmik(V, F, x); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); pk = np.zeros(len(F), bool)
    if z is not None: pk = (np.abs(V[F][:, :, 2] - z) < 2e-3).all(1) & (n[:, 2] > 0.98 * np.linalg.norm(n, axis=1))
    a, i = np.unique(F[~pk], return_inverse=True); b, j = np.unique(F[pk], return_inverse=True); Vk = [V[a]]; Nk = [e(P[a, 5:8])]; X = [P[a, 3:5]]; Fk = [i.reshape(-1, 3)]
    if len(b): Vk.append(V[b]); Nk.append(np.tile([0, 0, 1.0], (len(b), 1))); X.append(ravnina(V[b])); Fk.append(j.reshape(-1, 3) + len(a))
    V, N, X, F = np.vstack(Vk), np.vstack(Nk), np.vstack(X), np.vstack(Fk); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); w = np.zeros(len(V))
    for k in range(3): np.add.at(w, F[:, k], (n * N[F[:, k]]).sum(1))
    N = np.where(w[:, None] < 0, -N, N); n = e(n); sl = np.flatnonzero(((N[F] * n[:, None]).sum(2) < 0).any(1)); m = len(V)  # odšteta telesa: normale obrni; preostali preobrnjeni ogli dobijo normalo ploskve
    V = np.vstack([V, V[F[sl]].reshape(-1, 3)]); X = np.vstack([X, X[F[sl]].reshape(-1, 2)]); N = np.vstack([N, np.repeat(n[sl], 3, 0)]); F = F.copy(); F[sl] = m + np.arange(3 * len(sl)).reshape(-1, 3)
    return dict(V=V, N=N, px=X, F=F, pk=np.r_[np.zeros((~pk).sum(), bool), np.ones(pk.sum(), bool)])


def deli(T, S, R, trakP):
    """Vozlišča GLB: [(ime, tkivo, del, pogled, mreža)]; pogled: »c« celota, »p« prerez."""
    B = {k: vman(s["V"], s["F"], s["px"], s["N"], s["izv"]) for k, s in S.items()}; izh = []
    def rav(ime): return lambda V: np.c_[V[:, :2], np.ones(len(V))] @ R[ime]
    pol = lambda M, d: M.trim_by_plane((0.0, 0.0, -1.0), -(Z0 + d))
    def c(ime, tk, de, M): izh.append((ime, tk, de, "c", razstavi(M)))
    veliki = lambda M, naj=1.0: mf.Manifold.batch_boolean([k for k in M.decompose() if k.volume() > naj], mf.OpType.Add)
    def p(ime, tk, de, M, d, r, x=False):
        M = veliki(pol(M, d), 0.2)
        if x:  # rez ob meji dveh ravnih kart: skupno oglišče na meji, brez raztegnjenih trikotnikov
            q = razstavi(M, Z0 + d, L); izh.append((ime, tk, de, "p", meja(q, RAVNE["ledvica"][0], Z0 + d, rav("ledvica"), rav(x)))); return
        izh.append((ime, tk, de, "p", razstavi(M, Z0 + d, r)))
    ks = [enobarvna(T[v + "-zunaj"][0], trakP["skorja"]) for v in ("arterija", "vena")]; izrez = ks[0] + ks[1]; L = rav("ledvica")
    c("Kidney capsule L (lastno)", "ovojnica", "ovojnica", B["ovojnica"]); c("Kidney cortex L (lastno)", "skorja", "skorja", B["skorja"]); cr = "abceghikm"
    for k in range(len(cr)): c(f"Renal pyramid {cr[k]} (lastno)", "piramida", "piramide", B[f"piramida-{k}"]); c(f"Renal papilla {cr[k]} (lastno)", "papila", "papile", B[f"papila-{k}"])
    for v, en in (("arterija", "Renal artery (lastno)"), ("vena", "Renal vein (lastno)")): c(en, v, "ledvicna-" + v, B[v] + enobarvna(T[v + "-cep"][0], trakP[v]))
    c("Evklid renal pelvis and calyces (lastno)", "meh", "meh", B["meh"] + enobarvna(T["meh-polno"][0], trakP["meh"])); c("Ureter (lastno)", "secevod", "secevod", B["secevod"]); c("Renal sinus fat (lastno)", "mascoba", "mascoba-sinusa", B["mascoba"]); c("Suprarenal gland (lastno)", "nadledvicna", "nadledvicna", B["nadledvicna"])
    pir = B["piramida-0"]; pap = B["papila-8"]
    for k in range(7): pir = pir + B[f"piramida-{k}"]; pap = pap + B[f"papila-{k}"]
    # rezna ploskev je razdeljena, ne naložena v plasti: v plasti 1,2 mm pod rezom ima vsak del svoj prostor (tap izbere pravega, brez utripanja)
    rezina = lambda M: M.trim_by_plane((0.0, 0.0, 1.0), Z0 - 1.2); pir = rezina(pir)
    p("Kidney capsule L cut (lastno)", "povrsina-p", "ovojnica", veliki(B["ovojnica"] - izrez - rezina(B["skorja"]) - pir - pap), SL["ovojnica"], L); p("Kidney cortex L cut (lastno)", "skorja-p", "skorja", veliki(B["skorja"] - izrez - pir - pap), SL["skorja"], L)
    p("Renal pyramids cut (lastno)", "piramida-p", "piramide", pir - pap, SL["piramide"], L); p("Renal papillae cut (lastno)", "papila-p", "papile", pap, SL["papile"], L)
    for v, en in (("arterija", "Renal artery cut (lastno)"), ("vena", "Renal vein cut (lastno)")): p(en, v + "-p", "ledvicna-" + v, B[v], 0.0, None, "debla")
    p("Evklid renal pelvis and calyces cut (lastno)", "meh-p", "meh", B["meh"], 0.0, L); p("Ureter cut (lastno)", "secevod-p", "secevod", B["secevod"], 0.0, None, "secevod"); izh.append(("Renal sinus fat cut (lastno)", "mascoba-p", "mascoba-sinusa", "p", razstavi(pol(B["mascobaR"] - izrez, SL["mascoba"]), Z0 + SL["mascoba"], L))); p("Suprarenal gland cut (lastno)", "nadledvicna-p", "nadledvicna", B["nadledvicna"], SL["nadledvicna"], rav("nadledvicna")); return izh


def meja(q, x0, z, rL, rD):
    """Trikotniki pokrova, ki sekajo x = x0, razdeli na meji kart (levo karta debel, desno karta ledvice)."""
    V, N, px, F, pk = q["V"], q["N"], q["px"], q["F"], q["pk"]; Fk = F[pk]; F0 = F[~pk]; VV = list(V); nov = {}
    def rez(a, b):
        k = (min(a, b), max(a, b))
        if k not in nov: A, B = np.asarray(VV[k[0]]), np.asarray(VV[k[1]]); t = (x0 - A[0]) / (B[0] - A[0]); nov[k] = len(VV); VV.append(A + t * (B - A))
        return nov[k]
    L, D = [], []
    for f in Fk:
        s = [V[i][0] < x0 for i in f]
        if all(s): D.append(f); continue
        if not any(s): L.append(f); continue
        k = next(i for i in range(3) if s[i] != s[(i + 1) % 3] and s[i] != s[(i + 2) % 3]); a, b, c = f[k], f[(k + 1) % 3], f[(k + 2) % 3]; ab, ac = rez(a, b), rez(a, c); (D if s[k] else L).append((a, ab, ac)); d = L if s[k] else D; d.append((ab, b, c)); d.append((ab, c, ac))
    # sosednji stenski trikotniki ob razdeljenem robu
    kljuc = lambda v: tuple(np.round(v, 5)); poz = {}
    for (a, b), n_ in nov.items(): poz[frozenset((kljuc(V[a]), kljuc(V[b])))] = VV[n_]
    F0 = [tuple(f) for f in F0]; dod = []; VN = list(N); VP = list(px); st_ = []
    for f in F0:
        r = None
        for i in range(3):
            h = frozenset((kljuc(V[f[i]]), kljuc(V[f[(i + 1) % 3]])))
            if h in poz: r = (i, poz[h]); break
        if r is None: st_.append(f); continue
        i, w = r; a, b, c = f[i], f[(i + 1) % 3], f[(i + 2) % 3]; t = np.linalg.norm(w - V[a]) / (np.linalg.norm(V[b] - V[a]) + 1e-12); dod.append((w, N[a] * (1 - t) + N[b] * t, px[a] * (1 - t) + px[b] * t)); st_ += [(a, ("n", len(dod) - 1), c), (("n", len(dod) - 1), b, c)]
    VV = np.array(VV); n0 = len(V); W = np.vstack([V] + ([np.array([d[0] for d in dod])] if dod else [])); NN = np.vstack([N] + ([np.array([d[1] for d in dod])] if dod else [])); PP = np.vstack([px] + ([np.array([d[2] for d in dod])] if dod else [])); F0 = np.array([[n0 + i[1] if isinstance(i, tuple) else i for i in f] for f in st_], np.int64).reshape(-1, 3)
    out = [(W, NN, PP, F0, False)]
    for K, r in ((L, rL), (D, rD)):
        if K: u, i = np.unique(np.array(K), return_inverse=True); out.append((VV[u], np.tile([0, 0, 1.0], (len(u), 1)), r(VV[u]), i.reshape(-1, 3), True))
    k = 0; Fs = []; pp = []
    for o in out: Fs.append(o[3] + k); k += len(o[0]); pp.append(np.full(len(o[3]), o[4]))
    return dict(V=np.vstack([o[0] for o in out]), N=np.vstack([o[1] for o in out]), px=np.vstack([o[2] for o in out]), F=np.vstack(Fs), pk=np.concatenate(pp))
