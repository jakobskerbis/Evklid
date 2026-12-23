"""Pljuča 56: vensko drevo prereza po gradnji: brez zank in skorajšnjih stikov, debelina iz števila končičev (razvejišča brez skokov), lega na rezni ploskvi."""
import numpy as np
from scipy.ndimage import gaussian_filter1d as g1, maximum_filter1d
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import dijkstra
from scipy.spatial import cKDTree
from orodja import st

lok = lambda p: np.r_[0, np.cumsum(np.linalg.norm(np.diff(p[:, :2], axis=0), axis=1))]
RAZMIK, POT = (1.5, 3.0), (14.0, 32.0)  # mm: najmanjši prosti razmik med venama, ki sta po drevesu oddaljeni več kot POT (daleč narazen: večji, sicer se bere kot zanka)


class Graf:
    """Sprejete cevi (tloris) kot graf: razdalja po drevesu od točke priključka."""

    def __init__(s): s.P, s.R, s.I, s.K, s.e, s.n, s.k = [], [], [], [], [], 0, []

    def dodaj(s, k, p, r, stik=None):
        n = len(p); s.P.append(p[:, :2]); s.R.append(np.asarray(r, float)); s.K.append(np.full(n, len(s.k))); s.k.append(k); s.I.append(np.arange(n)); a = s.n + np.arange(n - 1); s.e.append(np.c_[a, a + 1, np.diff(lok(p)) + 1e-6])
        if stik is not None: s.e.append(np.array([[s.n, stik, np.linalg.norm(p[0, :2] - np.vstack(s.P)[stik]) + 1e-6]]))
        s.n += n

    def polja(s): return np.vstack(s.P), np.concatenate(s.R), np.concatenate(s.K), np.concatenate(s.I)

    def od(s, i): E = np.vstack(s.e); return dijkstra(coo_matrix((E[:, 2], (E[:, 0].astype(int), E[:, 1].astype(int))), (s.n, s.n)).tocsr(), directed=False, indices=i)


def gladko(p, zac, zgladi):
    """Zgladi potek veje in jo začne natanko na deblu."""
    n = len(p); q = p.copy(); m = min(9, n - 1)
    if n > 8 and zgladi: v = np.vstack([2 * p[0] - p[1:9][::-1], p, 2 * p[-1] - p[-9:-1][::-1]]) if n > 9 else p; v = g1(v, 2.4, axis=0, mode="nearest"); q = v[8:-8] if n > 9 else v
    q = q.copy(); q[: m + 1, :2] += (zac - q[0, :2]) * (1 - np.linspace(0, 1, m + 1) ** 1.5)[:, None]; return q


def povezi(debla, veje, obrezi=True, zgladi=False):
    """Sprejme debla in veje od debla navzven. Vrne graf, [(ključ, starš, mesto na staršu)], obdržane veje in seznam skorajšnjih stikov."""
    G = Graf(); S = {}; smer = {}; stiki = []; out = []
    for k, (p, r, prosto) in debla.items():
        if prosto: G.dodaj(k, p, r); S[k] = (None, 0); continue
        A, _, K, I = G.polja(); i = int(np.linalg.norm(A - p[0, :2], axis=1).argmin()); G.dodaj(k, p, r, i); S[k] = (G.k[K[i]], I[i])
    cak = list(veje)
    while cak:
        A, R, K, I = G.polja(); T = cKDTree(A); d = np.array([T.query(x[0][0, :2])[0] for x in cak]); o = d.argmin()
        if d[o] > 2.6: break
        x = cak.pop(o); i = int(T.query(x[0][0, :2])[1]); x = (gladko(x[0], A[i], zgladi), *x[1:]) if obrezi else x; p, r = x[0], x[1]; D = G.od(i); s = lok(p); n = len(p)
        for q in range(n):
            j = np.array(T.query_ball_point(p[q, :2], 6.0), int)
            if not len(j): continue
            v = (np.linalg.norm(A[j] - p[q, :2], axis=1) - R[j] - r[q] < np.where(s[q] + D[j] > POT[1], RAZMIK[1], RAZMIK[0]) - (0 if obrezi else .4)) & (s[q] + D[j] > POT[0])
            if v.any(): n = max(q - 4, 0); stiki.append(tuple(np.round(p[q, :2], 1).tolist())); break
        a = G.k[K[i]]; t0 = p[min(6, len(p) - 1), :2] - p[0, :2]; t0 = smer.get(a, t0 / (np.linalg.norm(t0) + 1e-9))
        if obrezi and n > 5:  # vena se ne obrača nazaj: zavoj nad 95° se bere kot zanka
            t = p[4:n, :2] - p[: n - 4, :2]; t = t / (np.linalg.norm(t, axis=1)[:, None] + 1e-9); z = np.flatnonzero(np.minimum(t @ t[:5].mean(0), t @ t0) < -.09); n = min(n, z[0] + 2) if len(z) else n
        if obrezi and n < len(p):
            if n < 5: continue
            x = (p[:n], r[:n], x[2][:n], *x[3:]); p, r = x[0], x[1]
        k = len(out); smer[k] = t0; out.append(x); G.dodaj(k, p, r, i); S[k] = (G.k[K[i]], I[i])
    return G, S, out, stiki


def debeline(debla, veje, S, koren, tanko=.31):
    """r = tanko·√(število končičev), ob korenini odebeljeno do ročne mere: v razvejišču ni skoka, veja ni nikoli debelejša od debla. Vrne nove polmere."""
    V = {**{k: v[0] for k, v in debla.items()}, **{i: x[0] for i, x in enumerate(veje)}}; otr = {k: [] for k in V}
    for k, (a, i) in S.items():
        if a is not None: otr[a].append((i, k))
    W = {}
    def w(k):
        o = np.zeros(len(V[k])); o[-1] = 1
        for i, c in otr[k]: o[i] += w(c)[0]
        W[k] = np.cumsum(o[::-1])[::-1]; return W[k]
    out = {}
    def r(k, W0, r0, naj, pod=0):
        s = lok(V[k]); d = max(s[-1] / (len(s) - 1), .2); f = tanko * np.sqrt(W[k]); f = f * (1 + (r0 / (tanko * np.sqrt(W0)) - 1) * (W[k] / W0) ** .7); f = np.minimum(g1(f, 3.2 / d, mode="nearest"), naj); f = np.minimum.accumulate(f); o = [q for q in otr[k] if s[-1] - s[q[0]] < 6]; g = max(o, key=lambda q: W[q[1]][0])[1] if o else None; f = f if o else f * (1 - .45 * st(s[-1] - 5, s[-1], s))
        if pod: f = np.maximum(f, pod * (1 - st(0, min(16, .85 * s[-1]), s)))  # glavna veja na koncu debla ga zvezno nadaljuje
        out[k] = f
        for i, c in otr[k]: r(c, W0, r0, f[i] * .96, f[i] * .92 if c == g else 0)
    for k, (a, _) in S.items():
        if a is None: w(k); r(k, W[k][0], koren[k], 99)
    return out


def lega(debla, S, br, zile):
    """Višina debel nad rezno ploskvijo: ob hilusu ročna, naprej do polovice v tkivu; čez bronhij in arterijo teče zvezno spredaj."""
    A = np.vstack([p for p, *_ in br]); Ra = np.concatenate([x[1] for x in br]); Tb = cKDTree(A[:, :2]); B = np.vstack([p for p, *_ in zile]); Rb = np.concatenate([x[1] for x in zile]); Tz = cKDTree(B[:, :2]); out = {}
    for k, (p, r, prosto) in debla.items():
        s = lok(p); d, j = Tb.query(p[:, :2], k=24); w = np.clip((Ra[j] + r[:, None] - d) / np.minimum(2 * r[:, None], Ra[j] + r[:, None]), 0, 1).max(1); z = -.15 * r + st(0, .8, w) * (.95 * r + .35); u = st(10, 26, s) if prosto else 1.0; z = p[:, 2] * (1 - u) + z * u; m = np.full(len(p), -99.0); d, j = Tz.query(p[:, :2], k=60); v = Rb[j] + r[:, None] + .25; m = np.where(d < v, B[j, 2] + np.sqrt(np.maximum(v * v - d * d, 0)), -99).max(1); z = np.maximum(z, m)
        z = g1(maximum_filter1d(z, 7), 3.0, mode="nearest"); a, i = S[k]
        if a is not None: h = out[a][0][i, 2]; q = st(0, 7, s); z = h * (1 - q) + z * q; z = np.maximum(z, np.minimum(m, h + 1.5))
        out[k] = (np.c_[p[:, :2], z], r)
    return out


def uredi(Rv, V, P_VE, br, zile):
    """Rv: ročna debla {ime: (pot, polmeri)}, V: veje. Vrne oboje brez zank, z usklajenimi debelinami in lego debel."""
    debla = {k: (p, r, P_VE[k][2] < 0) for k, (p, r) in Rv.items()}; kor = {k: v[1][0] for k, v in debla.items()}; n = len(V)
    for krog in range(6):  # debelina spremeni razmike, zato se drevo pregleda znova
        _, S, V, stiki = povezi(debla, V, True, krog == 0); r = debeline(debla, V, S, kor); debla = {k: (p, r[k], f) for k, (p, _, f) in debla.items()}; V = [(x[0], r[i], *x[2:]) for i, x in enumerate(V)]
        if krog and not stiki: break
    print(f"vene: vej {n} → {len(V)}, krogov {krog + 1}"); return lega(debla, S, br, zile), V
