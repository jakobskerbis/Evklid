"""Srce 56: zapiranje mreže. Rob rezne ploskve se prilepi na oglišča roba telesa, preostale špranje in odprti konci se zapolnijo
s ploskvami najmanjše ploščine. Tako je vsak odprt rob dela tudi rob sosednjega dela (preverja test/3d/3d-mreze.test.js)."""
import numpy as np, numba as nb
from scipy.spatial import cKDTree

ZRNO = 0.004  # mm: oglišča, ki so bliže, so v GLB ista točka


def zvari(V, zrno=ZRNO):
    """Številka točke za vsako oglišče (ista za oglišča na istem mestu)."""
    par = cKDTree(V).query_pairs(zrno, output_type="ndarray"); st = np.arange(len(V))
    for _ in range(50):
        a = np.minimum(st[par[:, 0]], st[par[:, 1]]) if len(par) else st[:0]; n = st.copy()
        if len(par): np.minimum.at(n, par[:, 0], a); np.minimum.at(n, par[:, 1], a)
        if (n == st).all(): break
        st = n
    return st


def robovi(F):
    """Usmerjeni odprti robovi in nemnogoterni robovi (indeksi oglišč)."""
    R = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; _, k, c = np.unique(np.sort(R, 1), axis=0, return_inverse=True, return_counts=True); c = c[k.ravel()]; return R[c == 1], c.reshape(3, -1).T


def zanke(R):
    """Usmerjene robove sestavi v preproste zanke (ob večkratnem oglišču zanko prereže)."""
    nas = {}
    for a, b in R.tolist(): nas.setdefault(a, []).append(b)
    izh = []
    for z in list(nas):
        while nas.get(z):
            pot = [z]; kje = {z: 0}
            while nas.get(pot[-1]):
                b = nas[pot[-1]].pop()
                if b in kje:
                    i = kje[b]; L = pot[i:]; izh.append(L)
                    for q in L[1:]: del kje[q]
                    pot = pot[: i + 1]
                else: kje[b] = len(pot); pot.append(b)
    return [np.array(L) for L in izh if len(L) > 2]


@nb.njit(cache=True)
def _dp(P):
    n = len(P); W = np.zeros((n, n)); S = np.zeros((n, n), np.int32)
    for d in range(2, n):
        for i in range(n - d):
            k = i + d; W[i, k] = 1e18
            for j in range(i + 1, k):
                a0 = P[j, 0] - P[i, 0]; a1 = P[j, 1] - P[i, 1]; a2 = P[j, 2] - P[i, 2]; b0 = P[k, 0] - P[i, 0]; b1 = P[k, 1] - P[i, 1]; b2 = P[k, 2] - P[i, 2]
                p = np.sqrt((a1 * b2 - a2 * b1) ** 2 + (a2 * b0 - a0 * b2) ** 2 + (a0 * b1 - a1 * b0) ** 2); q = (a0 - b0) ** 2 + (a1 - b1) ** 2 + (a2 - b2) ** 2 + a0 * a0 + a1 * a1 + a2 * a2 + b0 * b0 + b1 * b1 + b2 * b2
                w = W[i, j] + W[j, k] + p + 1e-3 * q + (1.0 if p < 1e-4 * q else 0.0)  # izrojeni trikotniki so dragi
                if w < W[i, k]: W[i, k] = w; S[i, k] = j
    return S


def zapolni(P, L):
    """Trikotniki čez zanko L (nasprotno smeri zanke, da se ujamejo s sosedi)."""
    L = L[::-1]; S = _dp(P[L].astype(float)); izh = []; sk = [(0, len(L) - 1)]
    while sk:
        i, k = sk.pop()
        if k - i < 2: continue
        j = S[i, k]; izh.append((L[i], L[j], L[k])); sk += [(i, j), (j, k)]
    return np.array(izh, np.int64).reshape(-1, 3)


def pokrov(V, F):
    """Zapre vse odprte zanke mreže (prerezan listič)."""
    return V, popravi(V, zvari(V)[F])


def popravi(P, F, T=np.zeros((0, 2), np.int64), krogov=25):
    """Trikotnike F (indeksi zvarjenih točk) popravi v pravilno usmerjeno ploskev, ki se ujame z robom sosednjega telesa T
    (usmerjeni robovi, kot jih prehodi telo): vsak usmerjen rob nastopi enkrat in ima nasprotnega. Napačne trikotnike odstrani in
    luknje zapolni; če napaka ostane, odstrani tudi sosede."""
    m = len(P); kl = lambda E: E[:, 0] * m + E[:, 1]; vr = lambda F: F[(F[:, 0] != F[:, 1]) & (F[:, 1] != F[:, 2]) & (F[:, 0] != F[:, 2])]; F = vr(F); sir = np.zeros(0, np.int64)
    for i in range(krogov):
        E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; k = np.r_[kl(E), kl(T)]; u, inv, c = np.unique(k, return_inverse=True, return_counts=True); inv = inv.ravel(); dvo = c[inv] > 1; n = len(F); a = P[F]
        p = np.linalg.norm(np.cross(a[:, 1] - a[:, 0], a[:, 2] - a[:, 0]), axis=1); slab = dvo[: 3 * n].reshape(3, n).any(0) | ((p < 2e-5) & (i < krogov - 8))
        if slab.any():
            if i > 2: slab |= np.isin(F, np.unique(F[slab])).any(1)  # trdovratno mesto: odstrani še sosede
            F = F[~slab]; E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]
        V_ = np.vstack([E, T]); goli = V_[~np.isin(kl(V_), kl(V_[:, ::-1]))]
        if not len(goli): break
        F = np.vstack([F] + [zapolni(P, L) for L in zanke(goli) if len(L) < 700])
    F = obrni_rezine(P, F); E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; V_ = np.vstack([E, T]); print("popravek mreže: krogov", i + 1, "odprtih", int((~np.isin(kl(V_), kl(V_[:, ::-1]))).sum()), "podvojenih", len(V_) - len(np.unique(kl(V_)))); return F


def obrni_rezine(P, F, prag=1e-3, krogov=6):
    """Skoraj izrojen trikotnik (oglišče na najdaljši stranici) odpravi z zamenjavo te stranice v paru s sosedom."""
    F = F.copy(); pl = lambda t: np.linalg.norm(np.cross(P[t[1]] - P[t[0]], P[t[2]] - P[t[0]]))
    for _ in range(krogov):
        a = P[F]; p = np.linalg.norm(np.cross(a[:, 1] - a[:, 0], a[:, 2] - a[:, 0]), axis=1); slabi = np.flatnonzero(p < prag)
        if not len(slabi): break
        rob = {(int(x), int(y)): (i, k) for k in range(3) for i, (x, y) in enumerate(zip(F[:, k], F[:, (k + 1) % 3]))}; dot = set(); n = 0
        for i in slabi:
            t = F[i]; k = int(np.argmax([np.linalg.norm(P[t[(q + 1) % 3]] - P[t[q]]) for q in range(3)])); x, y, c = (int(t[(k + q) % 3]) for q in range(3)); s = rob.get((y, x))
            if s is None or i in dot or s[0] in dot: continue
            j, q = s; d = int(F[j][(q + 2) % 3]); n1, n2 = (x, d, c), (d, y, c)
            if c == d or (c, d) in rob or (d, c) in rob or min(pl(n1), pl(n2)) <= p[i]: continue
            F[i], F[j] = n1, n2; dot |= {i, j}; n += 1; rob[(c, d)] = rob[(d, c)] = (i, 0)
        if not n: break
    return F


def po_skupinah(P, F, tk):
    """Zamenjava skoraj izrojenih trikotnikov samo znotraj istega tkiva (šiv med tkivi se ne premakne)."""
    F = F.copy(); _, g = np.unique(tk.astype(str), return_inverse=True)
    for i in np.unique(g): m = g == i; F[m] = obrni_rezine(P, F[m], 2e-3)
    return F


def brez_mehurckov(F, T):
    """Odstrani zaključene koščke reza, ki se telesa ne dotikajo."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    m = int(max(F.max(), T.max())) + 1; E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; t = np.tile(np.arange(len(F)), 3); k, n = E[:, 0] * m + E[:, 1], E[:, 1] * m + E[:, 0]; o = np.argsort(k); q = np.minimum(np.searchsorted(k[o], n), len(k) - 1); par = k[o][q] == n
    _, l = connected_components(coo_matrix((np.ones(par.sum()), (t[par], t[o][q][par])), (len(F),) * 2), directed=False); return F[np.isin(l, l[t[np.isin(n, T[:, 0] * m + T[:, 1])]])]


def ocisti(V, F):
    """Zaprto telo: zlepi oglišča, bliža od 0,03 mm, in popravi napačne trikotnike."""
    return popravi(V, zvari(V, 0.03)[F])


def prilepi(V, F, robP, rob, smer, meja=2.0):
    """Rez (V, F) prilepi na rob telesa: robP so oglišča telesa, rob usmerjeni odprti robovi telesa. smer(P) = normala reza."""
    ri, k = np.unique(rob, return_inverse=True); robP = robP[ri]; T = k.reshape(-1, 2); n0 = len(robP); A = np.vstack([robP, V]); F = F + n0
    for _ in range(3):  # zlepljenje lahko odpre nov rob
        w = zvari(A); b = np.unique(robovi(w[F])[0]); b = b[b >= n0]; d, j = cKDTree(robP).query(A[b]); q = d < meja; na = np.arange(len(A)); na[b[q]] = j[q]; F = na[w[F]]
        F = F[(F[:, 0] != F[:, 1]) & (F[:, 1] != F[:, 2]) & (F[:, 0] != F[:, 2])]; n = np.cross(A[F[:, 1]] - A[F[:, 0]], A[F[:, 2]] - A[F[:, 0]]); F = F[(n * smer(A[F].mean(1))).sum(1) > 1e-4]  # preganjeni trikotniki ven, luknje se zapolnijo spodaj
    return A, brez_mehurckov(popravi(A, F, T), T)
