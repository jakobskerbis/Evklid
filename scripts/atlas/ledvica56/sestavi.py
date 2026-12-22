"""Ledvica 56, korak 3: UV (xatlas in ravne karte rezne ploskve), razrez na dele celote in prereza (Manifold), zaprte mreže z UV in normalami."""
import numpy as np, numba as nb, manifold3d as mf, xatlas
from scipy.spatial import cKDTree
from orodja import *
from mreza import SL, PLAST, tri

MAXC, NDW = 10.0, 0.8
GOST = {"ovojnica": 1.25, "skorja": 0.5, "piramida": 0.55, "papila": 0.9, "arterija": 0.7, "vena": 0.6, "arterijaP": 0.95, "venaP": 0.85, "meh": 0.85, "secevod": 1.0, "mascoba": 0.6, "mascobaR": 1.0, "mascobaN": 0.7, "nadledvicna": 1.05}
RAVNE = {"ledvica": (-22.5, -56.0, 39.5, 56.0, 2.85), "nadledvicna": (-37.0, 15.0, 13.0, 71.0, 2.1)}  # x0, y0, x1, y1, gostota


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
    c = xatlas.ChartOptions(); c.max_iterations = 2; c.max_cost = MAXC; c.normal_deviation_weight = NDW; p = xatlas.PackOptions(); p.padding = 4; p.bilinear = True; p.create_image = False; p.resolution = 0; p.rotate_charts = True; p.resolution = W - trak; tpu = float(np.sqrt((W - trak) ** 2 * 0.80 / pov))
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


def razstavi(M, z=None, ravnina=None, poen=0.004, prosta=None):
    """Manifold → (V, N, px, F, pokrov po trikotniku); pokrov (raven rez na višini z) dobi karto ravnine.
    prosta(V) = oglišča na vidni površini pod rezom; druge ploskve (stiki sosednjih delov) so naslikane kot rez, zato stik ni temna črta."""
    M = M.simplify(poen); x = M.to_mesh(); P = np.asarray(x.vert_properties, float); F = np.asarray(x.tri_verts, np.int64); V = P[:, :3].copy()
    ravni = [] if z is None else [z, Z0 - PLAST]
    for z_ in ravni: V[np.abs(V[:, 2] - z_) < 6e-3, 2] = z_  # poenostavitev sme premakniti točko za 0,004 mm: rez ostane raven
    V = razmik(V, F, x); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); pk = np.zeros(len(F), bool)
    for z_ in ravni: pk |= (np.abs(V[F][:, :, 2] - z_) < 2e-3).all(1) & (n[:, 2] > 0.98 * np.linalg.norm(n, axis=1))
    if prosta is not None: pk |= ~prosta(V)[F].all(1)
    a, i = np.unique(F[~pk], return_inverse=True); b, j = np.unique(F[pk], return_inverse=True); Vk = [V[a]]; Nk = [e(P[a, 5:8])]; X = [P[a, 3:5]]; Fk = [i.reshape(-1, 3)]
    if len(b): Vk.append(V[b]); Nk.append(np.tile([0, 0, 1.0], (len(b), 1))); X.append(ravnina(V[b])); Fk.append(j.reshape(-1, 3) + len(a))
    V, N, X, F = np.vstack(Vk), np.vstack(Nk), np.vstack(X), np.vstack(Fk); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); w = np.zeros(len(V))
    for k in range(3): np.add.at(w, F[:, k], (n * N[F[:, k]]).sum(1))
    pkV = np.r_[np.zeros(len(a), bool), np.ones(len(V) - len(a), bool)]; N = np.where((w[:, None] < 0) & ~pkV[:, None], -N, N); visina = np.linalg.norm(n, axis=1) / np.stack([np.linalg.norm(V[F[:, k]] - V[F[:, k - 1]], axis=1) for k in range(3)]).max(0); n = e(n); sl = np.flatnonzero(((N[F] * n[:, None]).sum(2) < 0).any(1) & ~pkV[F[:, 0]] & (visina > .05)); m = len(V)  # odšteta telesa: normale obrni; preostali preobrnjeni ogli dobijo normalo ploskve (razen iglastih trikotnikov: njihova normala je naključna in da belo piko)
    V = np.vstack([V, V[F[sl]].reshape(-1, 3)]); X = np.vstack([X, X[F[sl]].reshape(-1, 2)]); N = np.vstack([N, np.repeat(n[sl], 3, 0)]); F = F.copy(); F[sl] = m + np.arange(3 * len(sl)).reshape(-1, 3)
    return dict(V=V, N=N, px=X, F=F, pk=np.r_[np.zeros((~pk).sum(), bool), np.ones(pk.sum(), bool)])


def deli(T, S, R, trakP):
    """Vozlišča GLB: [(ime, tkivo, del, pogled, mreža)]; pogled: »c« celota, »p« prerez."""
    B = {k: vman(s["V"], s["F"], s["px"], s["N"], s["izv"]) for k, s in S.items()}; izh = []
    def rav(ime): return lambda V: np.c_[V[:, :2], np.ones(len(V))] @ R[ime]
    pol = lambda M, d: M.trim_by_plane((0.0, 0.0, -1.0), -(Z0 + d))
    def c(ime, tk, de, M): izh.append((ime, tk, de, "c", razstavi(M)))
    veliki = lambda M, naj=1.0: mf.Manifold.batch_boolean([k for k in M.decompose() if k.volume() > naj], mf.OpType.Add)
    def p(ime, tk, de, M, d, r, prosta=None): izh.append((ime, tk, de, "p", razstavi(veliki(pol(M, d), 0.02), Z0 + d, r, prosta=prosta)))
    def cel(ime, tk, de, M): izh.append((ime, tk, de, "p", razstavi(M)))
    ks = [enobarvna(T[v + "-zunaj"][0], trakP["skorja"]) for v in ("arterijaP", "venaP")]; izrez = ks[0] + ks[1]; L = rav("ledvica")
    c("Kidney capsule L (lastno)", "ovojnica", "ovojnica", B["ovojnica"]); c("Kidney cortex L (lastno)", "skorja", "skorja", B["skorja"]); cr = "abceghikm"
    for k in range(len(cr)): c(f"Renal pyramid {cr[k]} (lastno)", "piramida", "piramide", B[f"piramida-{k}"]); c(f"Renal papilla {cr[k]} (lastno)", "papila", "papile", B[f"papila-{k}"])
    for v, en in (("arterija", "Renal artery (lastno)"), ("vena", "Renal vein (lastno)")): c(en, v, "ledvicna-" + v, B[v] + enobarvna(T[v + "-cep"][0], trakP[v]))
    masc = B["mascoba"] + B["mascobaN"]
    c("Evklid renal pelvis and calyces (lastno)", "meh", "meh", B["meh"] + enobarvna(T["meh-polno"][0], trakP["meh"])); c("Ureter (lastno)", "secevod", "secevod", B["secevod"]); c("Renal sinus fat (lastno)", "mascoba", "mascoba-sinusa", masc); c("Suprarenal gland (lastno)", "nadledvicna", "nadledvicna", B["nadledvicna"])
    pir = B["piramida-0"]; pap = B["papila-8"]
    for k in range(7): pir = pir + B[f"piramida-{k}"]; pap = pap + B[f"papila-{k}"]
    # rezna ploskev je razdeljena, ne naložena v plasti: sredica leži v plošči debeline PLAST, dno pod njo ima isto sliko (tap izbere pravega, brez utripanja in brez rež na stikih)
    rezina = lambda M: M.trim_by_plane((0.0, 0.0, 1.0), Z0 - PLAST); pir = rezina(pir); casa = lambda V: np.abs(T["meh"][1].vz(T["meh"][2], V)) < .3
    p("Kidney capsule L cut (lastno)", "povrsina-p", "ovojnica", veliki(B["ovojnica"] - izrez - rezina(B["skorja"]) - pir - pap), SL["ovojnica"], L); p("Kidney cortex L cut (lastno)", "skorja-p", "skorja", veliki(B["skorja"] - izrez - pir - pap), SL["skorja"], L)
    p("Renal pyramids cut (lastno)", "piramida-p", "piramide", pir - pap, SL["piramide"], L, lambda V: np.zeros(len(V), bool)); p("Renal papillae cut (lastno)", "papila-p", "papile", pap, SL["papile"], L, casa)
    for v, en in (("arterija", "Renal artery cut (lastno)"), ("vena", "Renal vein cut (lastno)")): cel(en, v + "-p", "ledvicna-" + v, B[v + "P"] + enobarvna(T[v + "-cep"][0], trakP[v]))
    p("Evklid renal pelvis and calyces cut (lastno)", "meh-p", "meh", B["meh"], 0.0, L); cel("Ureter cut (lastno)", "secevod-p", "secevod", B["secevod"]); mr = razstavi(pol(B["mascobaR"] - izrez, SL["mascoba"]), Z0 + SL["mascoba"], L); mn = razstavi(pol(B["mascobaN"], SL["mascoba"]), Z0 + SL["mascoba"], rav("nadledvicna")); izh.append(("Renal sinus fat cut (lastno)", "mascoba-p", "mascoba-sinusa", "p", zdruzi(mr, mn))); p("Suprarenal gland cut (lastno)", "nadledvicna-p", "nadledvicna", B["nadledvicna"], SL["nadledvicna"], rav("nadledvicna")); return izh


def zdruzi(a, b): r = {k: np.concatenate([a[k], b[k]]) for k in ("V", "N", "px", "pk")}; r["F"] = np.vstack([a["F"], b["F"] + len(a["V"])]); return r

