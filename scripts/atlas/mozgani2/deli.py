"""Možgani 2: razdelitev na dele. Režnji, mali možgani in deblo po geodetskih oznakah (telo.py), strukture ob srednji ravnini
po obrisih v ravnini (y, z), narisanih po posnetku 0,1 mm (x = 0)."""
import numpy as np
from matplotlib.path import Path
from orodja import *

REZNJI4 = (1, 2, 3, 4)  # oznake štirih režnjev v deli04.npy (IMENA + 1)
IMENA = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok", "mali", "deblo"]
px = lambda L: np.array(L, float) * [0.1, -0.1] + [-84.0, 57.0]  # piksli posnetka mid0 → (y, z) mm
zx = lambda L: np.array(L, float) * [0.05, -0.05] + [-48.0, 32.0]  # povečan izrez sredine (cc: 20 pik/mm) → (y, z) mm
# zgornji in sprednji rob žuljevega telesa po obrisu na posnetku; spodnji rob teče po temnem razmiku med obokom in stropom 3. prekata
VRH = [(95, 480), (100, 360), (140, 270), (195, 225), (235, 185), (300, 150), (420, 168), (560, 158), (700, 110), (850, 78), (1000, 88), (1150, 138), (1300, 232), (1480, 348), (1600, 460), (1648, 550), (1628, 645), (1560, 705), (1450, 728), (1370, 700), (1270, 662), (1100, 664), (1062, 668), (1040, 745), (1005, 742), (985, 660), (965, 610)]
RAZMIK = [(920, 500), (850, 400), (720, 338), (600, 312), (480, 330), (380, 390), (330, 470)]
ZULJ = zx(VRH + RAZMIK + [(312, 535), (240, 568), (140, 560)])
PRETIN = zx([(1262, 652), (1330, 625), (1400, 580), (1400, 510), (1330, 420), (1230, 330), (1120, 265), (980, 215), (850, 192), (740, 205), (780, 262), (860, 310), (930, 370), (990, 450), (1035, 550), (1058, 652)])  # prozorni pretin med žuljevim telesom in forniksom
def _obli(P, krogov=2):
    for _ in range(krogov): N = np.roll(P, -1, 0); P = np.stack([0.75 * P + 0.25 * N, 0.25 * P + 0.75 * N], 1).reshape(-1, 2)
    return P


PRETIN_G = _obli(PRETIN)  # zaobljen obris
# forniks s prozornim pretinom: zgoraj temna špranja pod žuljevim telesom in zgornji rob pretina, spodaj razmik do stropa 3. prekata
SVOD = zx([(400, 352), (392, 312), (440, 283), (500, 262), (600, 243), (700, 232), (740, 205), (850, 192), (980, 215), (1120, 265), (1230, 330), (1330, 420), (1400, 510), (1400, 580), (1330, 625), (1262, 657), (1100, 664), (1062, 668), (1040, 745), (1005, 742), (985, 660), (965, 610)] + RAZMIK[:-1])
TALAM = np.vstack([zx([(330, 470), (380, 390), (480, 330), (600, 312), (720, 338), (850, 400), (920, 500), (965, 610)]), px([(850, 585), (770, 592), (690, 612), (612, 628), (603, 575), (560, 592), (505, 582), (500, 530)])])
HIPO = px([(850, 585), (866, 632), (892, 636), (905, 700), (912, 745), (850, 745), (840, 850), (960, 850), (960, 950), (800, 950), (800, 770), (775, 748), (738, 742), (734, 685), (718, 656), (670, 619), (612, 628), (690, 612), (770, 592)])
MALI = px([(300, 540), (440, 640), (452, 742), (478, 760), (462, 850), (425, 960), (404, 1060), (372, 1110), (372, 1300), (-200, 1300), (-200, 540)])
RAZR = ["zuljevo", "forniks", "talamus", "hipotalamus", "hipofiza", "cesarika", "krizisce"]
_v = {k: Path(p) for k, p in dict(zuljevo=ZULJ, forniks=SVOD, talamus=TALAM, hipotalamus=HIPO, mali=MALI).items()}
TKIVO = dict(zuljevo="bela", forniks="bela", hipofiza="medmozgani", cesarika="medmozgani", talamus="medmozgani", hipotalamus="medmozgani", krizisce="bela", mali="mali", deblo="deblo")


def _lobi(m, P):
    """Oznaka najbližjega tkiva (0,4 mm) za točke na ploskvi."""
    from scipy.ndimage import distance_transform_edt as edt
    L = np.load(f"{m}/deli04.npy"); o = np.load(f"{m}/polja-a.npz")["o"]; i = np.clip(((P - o) / 0.4).round().astype(int), 0, np.array(L.shape[::-1]) - 1); l = L[i[:, 2], i[:, 1], i[:, 0]]; m0 = l == 0
    if m0.any():
        from scipy.spatial import cKDTree
        B = np.zeros(L.shape, bool); q = L > 0; B[1:-1, 1:-1, 1:-1] = q[1:-1, 1:-1, 1:-1] & ~(q[2:, 1:-1, 1:-1] & q[:-2, 1:-1, 1:-1] & q[1:-1, 2:, 1:-1] & q[1:-1, :-2, 1:-1] & q[1:-1, 1:-1, 2:] & q[1:-1, 1:-1, :-2]); w = np.argwhere(B); _, j = cKDTree(w[:, ::-1] * 0.4 + o).query(P[m0], workers=-1); l[m0] = L[tuple(w[j].T)]
    return np.array(IMENA, object)[l.astype(int) - 1]


def zgladi(l, V, F, krogov=6):
    """Večinsko glajenje oznak trikotnikov po sosedih (mehkejše meje, brez otočkov)."""
    from scipy.sparse import coo_matrix
    im, k = np.unique(l.astype(str), return_inverse=True); n = len(F); A = coo_matrix((np.ones(3 * n), (np.tile(np.arange(n), 3), F.T.ravel())), (n, len(V))).tocsr(); W = np.maximum(np.asarray(A.sum(0)).ravel(), 1)
    for _ in range(krogov): H = np.eye(len(im))[k]; H = A @ ((A.T @ H) / W[:, None]) + 0.3 * H; k = H.argmax(1)
    return im[k].astype(object)


def sosednost(V, F):
    from scipy.sparse import coo_matrix, diags
    E = np.unique(np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), axis=0); n = len(V); A = coo_matrix((np.ones(2 * len(E)), (np.r_[E[:, 0], E[:, 1]], np.r_[E[:, 1], E[:, 0]])), (n, n)).tocsr(); return diags(1 / np.maximum(np.asarray(A.sum(1)).ravel(), 1)) @ A


def po_brazdah(m, V, F, l, odp):
    """Meje režnjev po dneh brazd: od zanesljivih jeder (verjetnost režnja) se oznaka širi po ploskvi, prehod čez brazdo je drag."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import dijkstra
    r = np.load(f"{m}/reznji.npz"); s = np.isin(l, IMENA[:6]); P = np.stack([Raster(r["P"][k].astype(np.float32), r["o"], float(r["h"]))(V) for k in range(6)], 1) / 255.0; j = P.argmax(1); q = np.sort(P, 1); seme = s & (P.max(1) > np.where(j == 5, 0.6, 0.72)) & (q[:, -1] - q[:, -2] > 0.45) & (odp < 0.62)
    E = np.unique(np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1), axis=0); E = E[s[E].all(1)]; d = np.linalg.norm(V[E[:, 0]] - V[E[:, 1]], axis=1); c = d * (1 + 14 * gl(0.50, 0.80, odp[E].max(1)) ** 1.5) + 1e-4; n = len(V); A = coo_matrix((c, (E[:, 0], E[:, 1])), (n, n)).tocsr(); i = np.flatnonzero(seme)
    _, _, iz = dijkstra(A, directed=False, indices=i, min_only=True, return_predecessors=True); o = l.copy(); k = s & (iz >= 0); o[k] = np.array(IMENA, object)[j[iz[k]]]; print("  režnji po brazdah: spremenjenih", round(float((o != l).mean()), 3), flush=True); return o


def oznake_oglisc(m, V, F, odp=None, krogov=20):
    """Glajena pripadnost oglišč režnjem, malim možganom in deblu (N × 8)."""
    l = _lobi(m, V); l = l if odp is None else po_brazdah(m, V, F, l, odp); L = np.stack([l == k for k in IMENA], 1).astype(float); A = sosednost(V, F)
    for _ in range(krogov): L = 0.3 * L + 0.7 * (A @ L)
    # še glajenje po razdalji (σ 2,2 mm), da meja ne sledi robovom redke mreže; nasprotna stena brazde (obrnjena normala) ne šteje
    from scipy.spatial import cKDTree
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); N = np.zeros_like(V); W = np.zeros(len(V))
    for k in range(3): np.add.at(N, F[:, k], n); np.add.at(W, F[:, k], np.linalg.norm(n, axis=1))
    N = e(N); d, j = cKDTree(V).query(V, k=80, distance_upper_bound=6.0, workers=-1); m_ = j < len(V); j = np.where(m_, j, 0); w = np.where(m_, np.exp(-((np.where(m_, d, 0) / 2.2) ** 2) / 2), 0) * W[j] * np.clip((N[j] * N[:, None]).sum(-1), 0, 1)
    for _ in range(3): L = (w[..., None] * L[j]).sum(1) / np.maximum(w.sum(1), 1e-9)[:, None]
    return L


def _razdalja(p, yz):
    """Predznačena razdalja do obrisa (znotraj +)."""
    a, b = p, np.roll(p, -1, 0); d = np.full(len(yz), 1e9)
    for u, v in zip(a, b): w = v - u; t = np.clip(((yz - u) @ w) / (w @ w), 0, 1); d = np.minimum(d, np.linalg.norm(yz - u - t[:, None] * w, axis=1))
    return np.where(Path(p).contains_points(yz), d, -d)


PECELJ_Z = -19.6  # meja med dnom hipotalamusa in hipofiznim pecljem (z, mm)
GLOBINA = dict(zuljevo=9.0, forniks=9.0, talamus=8.0, hipotalamus=7.0)
VDOLB = 0.8  # za toliko (mm) je na rezu ugreznjen prozorni pretin: tanka opna med debelima snopoma žuljevega telesa in forniksa


def pretin(yz): return gl(0.1, 1.1, _razdalja(PRETIN_G, yz))


def polje_krizisca(P):
    """Križišče, vidna živca in trakta: tesno ob gladkem telesu iz baza.py (+ znotraj)."""
    from baza import krizisce
    return 0.42 - krizisce(P)


def polja_zlez(P):
    """Hipofiza s pecljem (pod dnom hipotalamusa) in češerika: ob telesih iz baza.py in popravki.py (+ znotraj)."""
    from baza import hipofiza
    from popravki import ceserika
    return np.minimum(0.55 - hipofiza(P), PECELJ_Z - P[:, 2]), 0.45 - ceserika(P)


def polja_delov(P, sr):
    """Polja struktur ob srednji ravnini (+ znotraj), vrstni red kot RAZR: obris v ravnini in globina od nje; žlezi in križišče po svojih telesih."""
    f = np.abs(P[:, 0] - sr(P[:, 1], P[:, 2])); o = {k: np.minimum(_razdalja(p, P[:, 1:]), GLOBINA[k] - f) for k, p in (("zuljevo", ZULJ), ("forniks", SVOD), ("talamus", TALAM), ("hipotalamus", HIPO))}
    o["hipofiza"], o["cesarika"] = polja_zlez(P); o["krizisce"] = polje_krizisca(P); return [o[k] for k in RAZR]


def deli_ploskve(C, L, sr):
    d = np.array(IMENA, object)[L.argmax(1)]; l = d.copy()
    for k, f in zip(RAZR, polja_delov(C, sr)): d[f > 0] = k
    d[(l == "deblo") & (C[:, 1] < -45.5) & (np.abs(C[:, 0]) < 3) & _v["mali"].contains_points(C[:, 1:])] = "mali"
    s = (d == "deblo") & (C[:, 1] > -3) & (C[:, 2] > -16) & (np.abs(C[:, 0]) < 11); d[s] = np.where(C[s, 2] > -3, "talamus", "hipotalamus")
    return d


def deli_reza(C, meje=False):
    """Del za točke rezne ploskve; meje=True: točke na mejah delov (za triangulacijo)."""
    if meje:
        T = []
        c = PRETIN_G.mean(0); noter = PRETIN_G + 1.2 * e(c - PRETIN_G)  # ob robu ugreznjenega pretina dve vrsti točk
        for p in (ZULJ, SVOD, TALAM, HIPO, MALI, PRETIN_G, noter, np.array([[-3.5, PECELJ_Z], [0.0, PECELJ_Z]])): q = np.vstack([p, p[:1]]); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(q, axis=0), axis=1))]; t = np.arange(0, s[-1], 0.45); T.append(np.c_[np.interp(t, s, q[:, 0]), np.interp(t, s, q[:, 1])])
        return np.vstack(T)
    yz = C[:, 1:]; d = np.full(len(C), "deblo", object); ob = np.where(yz[:, 1] > -9, 6.3, 8.8); d[(yz[:, 1] > 2) | (yz[:, 0] > ob)] = "limbicni"; d[(yz[:, 0] > -2.5) & (yz[:, 0] <= ob) & (yz[:, 1] <= 2)] = "hipotalamus"; d[_v["mali"].contains_points(yz)] = "mali"
    for k in RAZR[:4]: d[_v[k].contains_points(yz)] = k
    for k, f in zip(("hipofiza", "cesarika"), polja_zlez(np.c_[np.zeros(len(yz)), yz])): d[f > 0] = k
    d[polje_krizisca(np.c_[np.zeros(len(yz)), yz]) > 0] = "krizisce"; return d


def otocki(V, F, d, meja=130.0, najblizji=True):
    """Povezani kosi iste oznake (po skupnih robovih), manjši od meje (mm²), dobijo oznako soseda z najdaljšim stikom; največji
    kos vsakega dela vedno ostane. Tako izbrani del ali skupina v prerezu nima plavajočih krp."""
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
    d = d.copy(); A = np.linalg.norm(np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]), axis=1) / 2; E = np.sort(np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]], 1); k = E[:, 0] * 10**8 + E[:, 1]; t = np.tile(np.arange(len(F)), 3); o = np.argsort(k, kind="stable"); k, t, E = k[o], t[o], E[o]; q = k[1:] == k[:-1]; a, b = t[:-1][q], t[1:][q]; dl = np.linalg.norm(V[E[:-1][q, 0]] - V[E[:-1][q, 1]], axis=1); n = 0; opuscene = set()
    for _ in range(400):
        s = d[a] == d[b]; l = connected_components(coo_matrix((np.ones(s.sum()), (a[s], b[s])), (len(F),) * 2), directed=False)[1]; S = np.bincount(l, A); prvi = np.zeros(len(S), int); prvi[l] = np.arange(len(F)); im = d[prvi].astype(str); naj = {x: np.flatnonzero(im == x)[S[im == x].argmax()] for x in np.unique(im)}
        mali = [i for i in np.argsort(S) if S[i] < meja and naj[im[i]] != i and prvi[i] not in opuscene]
        if not mali: break
        zas = set(); m0 = n
        for i in mali:
            r = (l[a] == i) ^ (l[b] == i)
            if not r.any(): opuscene.add(prvi[i]); continue
            so = np.where(l[a[r]] == i, l[b[r]], l[a[r]]); u, j = np.unique(so, return_inverse=True); c = u[np.bincount(j, dl[r]).argmax()]
            if i in zas or c in zas: continue
            d[l == i] = im[c]; zas |= {i, c}; n += 1
        if n == m0 and not opuscene: break
    # kos, ki ga obdaja samo rob reza (soseda po robu nima): oznaka najbližjega trikotnika drugega dela
    from scipy.spatial import cKDTree
    C = V[F].mean(1); osami = np.zeros(len(S), bool); osami[[l[p] for p in opuscene]] = True; osami &= S < meja
    for i in np.flatnonzero(osami) if najblizji else (): r = np.flatnonzero((d.astype(str) != str(d[l == i][0])) & ~osami[l]); d[l == i] = d[r[cKDTree(C[r]).query(C[l == i].mean(0))[1]]]
    print("  otočki oznak: preimenovanih", n, "brez soseda", int(osami.sum()), flush=True); return d


def reza_iz_ploskve(V, F, d, Vn, Fn, dn):
    """Drobne rezne ploskve skorje (polobli se dotikata) dobijo oznako vijuge, ki jo na tem mestu odreže srednja ploskev."""
    from scipy.spatial import cKDTree
    C = V[F].mean(1); j = cKDTree(Vn[Fn].mean(1)).query(C, k=9)[1]; s = np.isin(d.astype(str), IMENA[:6]) | (d == "mali") & (C[:, 1] < -78) & (C[:, 2] > -36); o = d.copy(); L = dn[j].astype(str); ok = np.isin(L, IMENA[:6]); im = np.array(IMENA[:6]); st = np.stack([(ok & (L == x)).sum(1) for x in im], 1); o[s] = np.where(st.max(1) > 0, im[st.argmax(1)], d.astype(str))[s]; return o.astype(object)
