"""Jetra 56, korak 4 (po ledvica56): UV (xatlas in ravne karte rezne ploskve), razrez na dele celote in prereza (Manifold), zaprte mreže z UV in normalami."""
import os, time, pickle, hashlib, numpy as np, numba as nb, manifold3d as mf, xatlas
from scipy.cluster.vq import kmeans2
from scipy.ndimage import label
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from scipy.spatial import cKDTree
from orodja import *
from mreza import tri
from telo import ven

MAXC, NDW = 40.0, 0.6
GOST = {"telo": .95, "pp": 1.35, "vp": 1.3, "ap": 1.45, "zp": 1.45, "pc": .6, "vc": .45, "ac": .65, "zc": .7, "vcip": .75, "vcic": .6, "zol": 1.3, "zolR": 1.3, "obla": 1.3, "srpasta": .8}
PIK, TRAK_Y = 3.4, 1e9  # pik na mm pri gostoti 1; začetek enobarvnega traku (nastavi deli)
GREZ = 2.25  # gostota rezne ploskve


def ravna(S, zolc, k=4.0):
    """Karta rezne ploskve: polja kvadratne mreže, ki pokrijejo presek jeter in žolčnika z robom."""
    x, y = np.arange(-120, 104, k), np.arange(-100, 92, k); f = np.arange(0, k + .1, 1.0); X, Y, a, b = np.meshgrid(x, y, f, f, indexing="ij"); P = np.stack([X + a, Y + b, 0 * X], -1).reshape(-1, 3); m = (np.minimum(S(P), zolc(P)).reshape(X.shape) < 1.0).any((2, 3)); V = []; F = []; ix = {}
    while label(m)[1] > 1:  # otoki reza (npr. konica kvadratnega režnja) se s trakom polj povežejo v eno karto, sicer preslikava ravnine ni ena sama
        l, _ = label(m); a = np.argwhere(l == np.bincount(l.ravel())[1:].argmax() + 1); b = np.argwhere((l > 0) & (l != l[tuple(a[0])])); d, q = cKDTree(a).query(b); u, w = a[q[d.argmin()]], b[d.argmin()]; m[min(u[0], w[0]) : max(u[0], w[0]) + 1, u[1]] = True; m[w[0], min(u[1], w[1]) : max(u[1], w[1]) + 1] = True
    i, j = np.nonzero(m)
    def v(a, b):
        if (a, b) not in ix: ix[(a, b)] = len(V); V.append((x[0] + a * k, y[0] + b * k, 0.0))
        return ix[(a, b)]
    for a, b in zip(i, j): q = [v(a, b), v(a + 1, b), v(a + 1, b + 1), v(a, b + 1)]; F += [[q[0], q[1], q[2]], [q[0], q[2], q[3]]]
    return np.array(V), np.array(F)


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


def razrezi(V, F, k=40, wp=.7, najm=60, krogi=12):
    """Velika gladka mreža → skupine ploskev s podobno normalo (xatlas na celem telesu teče več kot 8 minut, na kosih nekaj sekund)."""
    n = e(np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]])); cf = V[F].mean(1); _, l = kmeans2(np.c_[n * 60, cf * wp], k, seed=1, minit="++"); m_ = len(F)
    E = np.sort(np.vstack([F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]), 1); f = np.tile(np.arange(m_), 3); o = np.lexsort(E.T[::-1]); E, f = E[o], f[o]; m = (E[1:] == E[:-1]).all(1); a, b = f[:-1][m], f[1:][m]
    for _ in range(krogi): W = np.zeros((m_, k), np.float32); np.add.at(W, (a, l[b]), 1); np.add.at(W, (b, l[a]), 1); W[np.arange(m_), l] += 1.1; l = W.argmax(1)
    for _ in range(12):
        s = l[a] == l[b]; q, c = connected_components(coo_matrix((np.ones(s.sum()), (a[s], b[s])), (m_, m_)), directed=False); v = np.bincount(c)
        if v.min() >= najm or q < 2: break
        x = v[c] < najm; W = {}; naj = {}
        for i, j in ((a, b), (b, a)):
            z = ~s & x[i] & (v[c[j]] > v[c[i]])
            for p, t in zip(c[i][z], l[j][z]): W[(p, t)] = W.get((p, t), 0) + 1
        for (p, t), w in W.items():
            if w > naj.get(p, (0, 0))[0]: naj[p] = (w, t)
        if not naj: break
        for p, (w, t) in naj.items(): l[c == p] = t
    return c


def uv(T, W, trak, rezna, pred=None):
    """Kot uv_ (karte xatlas trajajo nekaj minut); `pred`: datoteka s kartami, ki veljajo, dokler se mreže in gostote ne spremenijo."""
    h = hashlib.sha1(repr((W, trak, sorted(GOST.items()), GREZ, MAXC, NDW)).encode())
    for k in T: V, F = tri(T[k][0]); h.update(V.tobytes()); h.update(F.tobytes())
    h.update(rezna[0].tobytes())
    if pred and os.path.exists(pred):
        z = pickle.load(open(pred, "rb"))
        if z[0] == h.hexdigest(): return z[1:]
    S, R = uv_(T, W, trak, rezna)
    if pred: pickle.dump((h.hexdigest(), S, R), open(pred, "wb"))
    return S, R


def uv_(T, W, trak, rezna):
    """Karte xatlas za vse osnovne mreže in ravne pravokotnike reza. Vrne sloje {ime: dict(V, N, F, px, izvor)} in preslikave ravnin."""
    A = xatlas.Atlas(); red = []; pov = 0
    for ime, (m, G, polje) in T.items():
        if ime not in GOST: continue
        V, F = tri(m); g = G.grad(polje, V, G.k * (3.0 if ime == "telo" else 1.6)); V2, N, F2, izv = razcepi(V, F); g = g[izv]; w = st(0.75, 0.95, (g * N).sum(1))[:, None] * 0.7; N = e(N * (1 - w) + g * w); s = GOST[ime]
        c = razrezi(V, F) if ime == "telo" else np.zeros(len(F), int)
        for i in range(c.max() + 1): u, q = np.unique(F2[c == i], return_inverse=True); q = q.reshape(-1, 3); A.add_mesh((V2[u] * s).astype(np.float32), q.astype(np.uint32), N[u].astype(np.float32)); red.append((ime, V2[u], N[u], q, izv[u]))
        pov += s * s * np.linalg.norm(np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]), axis=1).sum() / 2
    V, F = rezna; s = GREZ; A.add_mesh((V * s).astype(np.float32), F.astype(np.uint32), np.tile([0, 0, 1.0], (len(V), 1)).astype(np.float32)); red.append(("jetra", V, None, None, None)); pov += s * s * np.linalg.norm(np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]), axis=1).sum() / 2
    c = xatlas.ChartOptions(); c.max_iterations = 1; c.max_cost = MAXC; c.normal_deviation_weight = NDW; p = xatlas.PackOptions(); p.padding = 3; p.bilinear = True; p.create_image = False; p.resolution = 0; p.rotate_charts = True; p.resolution = W - trak; tpu = float(np.sqrt((W - trak) ** 2 * 0.50 / pov))
    while True:  # največja gostota, pri kateri vse karte sedejo na eno stran
        t0 = time.time(); p.texels_per_unit = tpu; A.generate(c, p); print("  karte", A.chart_count, "strani", A.atlas_count, "pik/mm", round(tpu, 2), "s", round(time.time() - t0), flush=True)
        if A.atlas_count == 1: break
        tpu *= 0.97
    s = 1.0; print("UV", A.width, A.height, "pik/mm (gostota 1):", round(tpu, 2)); assert max(A.width, A.height) <= W - trak
    S = {}; R = {}
    for i, (ime, V, N, F, izv) in enumerate(red):
        m, Q, q = A[i]; q = q * [A.width * s, A.height * s]
        if F is None: B = np.c_[V[m][:, :2], np.ones(len(m))]; R[ime] = np.linalg.lstsq(B, q, rcond=None)[0]; assert np.abs(B @ R[ime] - q).max() < .6, "rezna ploskev ni ena karta"  # (x, y, 1) → piksli
        elif ime not in S: S[ime] = dict(V=V[m], N=N[m], F=Q.astype(np.int64), px=q, izv=izv[m])
        else: z = S[ime]; o = len(z["V"]); S[ime] = dict(V=np.vstack([z["V"], V[m]]), N=np.vstack([z["N"], N[m]]), F=np.vstack([z["F"], Q.astype(np.int64) + o]), px=np.vstack([z["px"], q]), izv=np.r_[z["izv"], izv[m]])
    return S, R


def vman(V, F, px, N, izv=None):
    """Manifold z lastnostmi (x, y, z, u, v, n); šivi UV in ostri robovi so zvarjeni prek merge vektorjev."""
    P = np.c_[V, px, N].astype(np.float32)
    if izv is None: return mf.Manifold(mf.Mesh(P, F.astype(np.uint32)))
    u, i, j = np.unique(izv, return_index=True, return_inverse=True); k = np.arange(len(izv)); m = i[j] != k; M = mf.Manifold(mf.Mesh(P, F.astype(np.uint32), merge_from_vert=k[m].astype(np.uint32), merge_to_vert=i[j][m].astype(np.uint32))); assert M.status() == mf.Error.NoError, M.status(); return M


def enobarvna(m, px):
    """Pomožno telo brez karte: vsi UV v eni barvni liniji traku."""
    V, F = tri(m); V2, N, F2, izv = razcepi(V, F); k = px[0] / 215; q = np.c_[px[0] + (V2 @ [.80, .33, .50]) * k, px[1] + .3 * k * np.sin(V2 @ [-.9, 2.1, 1.3])]; return vman(V2, F2, q, N, izv)  # UV v traku niso izrojeni: iz izrojenih three naredi tangento 0 in belo piko (NaN)


def napihni(m, za=.04):
    """Meja režnja, premaknjena za `za` mm navzven (oglišča po normalah)."""
    V, F = tri(m); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); N = np.zeros_like(V); [np.add.at(N, F[:, k], n) for k in range(3)]; M = mf.Manifold(mf.Mesh((V + za * e(N)).astype(np.float32), F.astype(np.uint32))); assert M.status() == mf.Error.NoError; return M


def razmik(V, F, x, pol=0.006, za=0.03):
    """Lističa, ki se dotikata v istem položaju, a sta topološko ločena (nemnogoteren rob po zvaru), odmakne vsakega v svojo notranjost."""
    t = np.arange(len(V)); t[np.asarray(x.merge_from_vert, int)] = np.asarray(x.merge_to_vert, int)
    while (t != t[t]).any(): t = t[t]
    T = np.unique(t); d = cKDTree(V[T]).query_pairs(pol, output_type="ndarray")
    if not len(d): return V
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); N = np.zeros_like(V)
    for k in range(3): np.add.at(N, t[F[:, k]], n)
    b = np.unique(T[d]); N = e(N); O = V.copy(); zg = V[b, 2] > V[:, 2].max() - 1e-3; N[b[zg], 2] = 0; O[b] -= za * N[b]; return O[t]


def nemnogoterni(V, F):
    """Robovi z več kot dvema ploskvama po enakem zvaru po položaju kot v preveri-mreze.mjs (kratek rob ob ozkem jezičku se sicer sesede)."""
    Q = ven(V); Q = Q - Q.min(0); u, w = np.unique(np.round(Q / (np.linalg.norm(Q.max(0)) * 1e-5)).astype(np.int64), axis=0, return_inverse=True); G = w.reshape(-1)[F]
    G = G[(G[:, 0] != G[:, 1]) & (G[:, 1] != G[:, 2]) & (G[:, 0] != G[:, 2])]; r = np.sort(np.vstack([G[:, [0, 1]], G[:, [1, 2]], G[:, [2, 0]]]), axis=1); return int((np.unique(r, axis=0, return_counts=True)[1] > 2).sum())


def razstavi(M, z=None, ravnina=None, poen=0.004, prosta=None):
    """Manifold → (V, N, px, F, pokrov po trikotniku); pokrov (raven rez na višini z) dobi karto ravnine.
    prosta(V) = oglišča na vidni površini pod rezom; druge ploskve (stiki sosednjih delov) so naslikane kot rez, zato stik ni temna črta."""
    ravni = [] if z is None else [z]; M0 = M
    for kr in (1, 1.6, 2.4, 3.5, 5):  # najmanjša poenostavitev, po kateri zvar nima nemnogoternih robov
        M = M0.simplify(poen * kr); x = M.to_mesh(); P = np.asarray(x.vert_properties, float); F = np.asarray(x.tri_verts, np.int64); V = P[:, :3].copy()
        for z_ in ravni: V[np.abs(V[:, 2] - z_) < 6e-3, 2] = z_  # poenostavitev sme premakniti točko za 0,004 mm: rez ostane raven
        V = razmik(V, F, x); nm = nemnogoterni(V, F)
        if not nm: break
        print("  nemnogoterni robovi", nm, "pri poenostavitvi", poen * kr)
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); pk = np.zeros(len(F), bool)
    for z_ in ravni: pk |= (np.abs(V[F][:, :, 2] - z_) < 2e-3).all(1) & ((n[:, 2] > 0.98 * np.linalg.norm(n, axis=1)) | (np.linalg.norm(n, axis=1) < .06 * np.linalg.norm(V[F] - V[F[:, [1, 2, 0]]], axis=2).max(1)))  # tudi igle v ravnini reza dobijo karto reza
    if prosta is not None: pk |= ~prosta(V)[F].all(1)
    a, i = np.unique(F[~pk], return_inverse=True); b, j = np.unique(F[pk], return_inverse=True); Vk = [V[a]]; Nk = [e(P[a, 5:8])]; X = [P[a, 3:5]]; Fk = [i.reshape(-1, 3)]
    if len(b): Vk.append(V[b]); Nk.append(np.tile([0, 0, 1.0], (len(b), 1))); X.append(ravnina(V[b])); Fk.append(j.reshape(-1, 3) + len(a))
    V, N, X, F = np.vstack(Vk), np.vstack(Nk), np.vstack(X), np.vstack(Fk); n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); visina = np.linalg.norm(n, axis=1) / np.stack([np.linalg.norm(V[F[:, k]] - V[F[:, k - 1]], axis=1) for k in range(3)]).max(0); w = np.zeros(len(V)); dob = visina > .05
    for k in range(3): np.add.at(w, F[dob, k], (n[dob] * N[F[dob, k]]).sum(1))
    neg = np.flatnonzero(w == 0); zn = np.flatnonzero(w != 0); q = zn[cKDTree(V[zn]).query(V[neg])[1]]; w[neg] = (N[neg] * N[q] * np.sign(w[q])[:, None]).sum(1); trd = neg[np.abs(w[neg]) < .5]; N[trd] = (N[q] * np.sign(w[q])[:, None])[np.abs(w[neg]) < .5]; w[trd] = 1.0  # oglišča samih iglastih trikotnikov: predznak najbližjega soseda (sicer bela pika)
    pkV = np.r_[np.zeros(len(a), bool), np.ones(len(V) - len(a), bool)]; N = np.where((w[:, None] < 0) & ~pkV[:, None], -N, N); N[pkV] = [0, 0, 1.0]; n = e(n); sl = np.flatnonzero(((N[F] * n[:, None]).sum(2) < 0).any(1) & ~pkV[F[:, 0]] & (visina > .05)); m = len(V)  # odšteta telesa: normale obrni; preostali preobrnjeni ogli dobijo normalo ploskve (razen iglastih trikotnikov: njihova normala je naključna in da belo piko)
    # trikotnik ob šivu kart ima lahko oglišče na oddaljeni karti in bi vzel barvo od koderkoli (bela pika, madež) → tretje oglišče dobi točko na robu drugih dveh; če je vsako na svoji karti, vsa eno
    t3 = X[F]; du = np.stack([np.linalg.norm(t3[:, (k + 1) % 3] - t3[:, k], axis=1) for k in range(3)]); d3 = np.stack([np.linalg.norm(V[F[:, (k + 1) % 3]] - V[F[:, k]], axis=1) for k in range(3)]) + 1e-6; tuj = du > 6 + 5 * PIK * d3; sk = np.flatnonzero(tuj.any(0) & ~pkV[F[:, 0]] & ~(t3[:, :, 1] > TRAK_Y).all(1)); sk = np.setdiff1d(sk, sl); nX, nN = X[F[sk]].copy(), N[F[sk]].copy()
    for i_, f in enumerate(sk):
        k = int(np.argmin(du[:, f] / d3[:, f] + 1e6 * tuj[:, f])); a_, b_, c_ = k, (k + 1) % 3, (k + 2) % 3
        if tuj[k, f] or X[F[f, a_], 1] > TRAK_Y: o_ = int(((nN[i_] @ nN[i_].T).sum(1) - 9 * (nX[i_][:, 1] > TRAK_Y)).argmax()); nX[i_][:] = nX[i_][o_] + np.array([[0, 0], [.4, 0], [0, -.4]]); nN[i_][:] = nN[i_][o_].copy(); continue
        p0, p1, p2 = V[F[f, a_]], V[F[f, b_]], V[F[f, c_]]; t_ = np.clip((p2 - p0) @ (p1 - p0) / d3[k, f] ** 2, 0, 1); r_ = nX[i_][b_] - nX[i_][a_]; nX[i_][c_] = nX[i_][a_] + r_ * t_ + np.array([-r_[1], r_[0]]) * .12 + [.05, .05]
    V = np.vstack([V, V[F[sk]].reshape(-1, 3)]); X = np.vstack([X, nX.reshape(-1, 2)]); N = np.vstack([N, nN.reshape(-1, 3)]); F = F.copy(); F[sk] = m + np.arange(3 * len(sk)).reshape(-1, 3); m = len(V); pkV = np.r_[pkV, np.zeros(3 * len(sk), bool)]
    V = np.vstack([V, V[F[sl]].reshape(-1, 3)]); X = np.vstack([X, X[F[sl]].reshape(-1, 2)]); N = np.vstack([N, np.repeat(n[sl], 3, 0)]); F = F.copy(); F[sl] = m + np.arange(3 * len(sl)).reshape(-1, 3)
    return dict(V=V, N=N, px=X, F=F, pk=np.r_[np.zeros((~pk).sum(), bool), np.ones(pk.sum(), bool)])


def deli(T, S, R, trakP):
    """Vozlišča GLB: [(ime, tkivo, del, pogled, mreža)]; pogled: »c« celota, »p« prerez."""
    global TRAK_Y, PIK; TRAK_Y = trakP["jetra"][1] - 12; PIK = trakP["pik"]; B = {k: vman(s["V"], s["F"], s["px"], s["N"], s["izv"]) for k, s in S.items()}; izh = []; rav = lambda V: np.c_[V[:, :2], np.ones(len(V))] @ R["jetra"]; pol = lambda M: M.trim_by_plane((0.0, 0.0, -1.0), 0.0); meje = [(enobarvna(m, trakP["jetra"]), enobarvna(napihni(m), trakP["jetra"])) for m in (T["meja-" + k][0] for k in ("levi", "repasti", "kvadratni"))]
    def reznji(M):
        """Štirje režnji: delitev istega telesa; sosednja režnja se prekrivata za 0,04 mm, da na šivu ni pikčaste črte ozadja. Drobci gredo k desnemu režnju."""
        ost = M; out = []
        for r, r2 in meje:
            k = sorted((ost ^ r).decompose(), key=lambda q: -q.volume()); out.append(max((ost ^ r2).decompose(), key=lambda q: q.volume())); ost = ost - k[0]
        k = sorted(ost.decompose(), key=lambda q: -q.volume()); print("ostanki desnega režnja", [round(q.volume(), 2) for q in k[1:8]])
        for q in k[1:]:  # odrezan kos dobi sosednji reženj, s katerim se zlije v eno telo
            if q.volume() < .5: continue
            for i in range(3):
                if len((out[i] + q).decompose()) == 1: out[i] = out[i] + q; break
            else: print("  kos brez soseda", round(q.volume(), 1), q.bounding_box())
        return k[0], *out
    I = [("Right lobe of liver", "desni-rezenj"), ("Left lobe of liver", "levi-rezenj"), ("Caudate lobe of liver", "repasti-rezenj"), ("Quadrate lobe of liver", "kvadratni-rezenj")]
    for (ime, de), M in zip(I, reznji(B["telo"])): izh.append((ime + " (lastno)", "jetra", de, "c", razstavi(M, poen=.001)))
    for (ime, de), M in zip(I, reznji(pol(B["telo"]) - enobarvna(napihni(T["zolR"][0], -.05), trakP["jetra"]))): izh.append((ime + " cut (lastno)", "jetra-p", de, "p", razstavi(M, 0.0, rav, poen=.001)))
    for t, ime, tk, de in (("p", "Hepatic portal vein and branches", "portalna", "portalna-vena"), ("a", "Hepatic artery and branches", "arterija", "jetrna-arterija"), ("z", "Bile ducts", "zolcevod", "zolcevod"), ("v", "Hepatic veins", "vena", "jetrne-vene")):
        izh.append((ime + " (lastno)", tk, de, "c", razstavi(B[t + "c"]))); izh.append((ime + " cut (lastno)", tk + "-p", de, "p", razstavi(B[t + "p"])))
    izh.append(("Inferior vena cava (lastno)", "vena", "spodnja-votla-vena", "c", razstavi(B["vcic"]))); izh.append(("Inferior vena cava cut (lastno)", "vena-p", "spodnja-votla-vena", "p", razstavi(B["vcip"])))
    izh.append(("Gallbladder", "zolcnik", "zolcnik", "c", razstavi(B["zol"]))); izh.append(("Gallbladder cut (lastno)", "zolcnik-p", "zolcnik", "p", razstavi(pol(B["zolR"]), 0.0, rav, poen=.0015)))
    izh.append(("Falciform ligament (lastno)", "guba", "srpasta-vez", "c", razstavi(B["srpasta"]))); izh.append(("Round ligament of liver (lastno)", "vez", "obla-vez", "c", razstavi(B["obla"]))); return izh
