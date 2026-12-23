"""Jetra 56, korak 3: polja žil, izvodil, žolčnika in vezi ter vodotesne mreže. Raba: python mreza.py <mapa> <racunalnik|telefon>"""
import sys, os, pickle, numpy as np, fast_simplification as fs, manifold3d as mf
from skimage.measure import marching_cubes
from scipy.ndimage import gaussian_filter as gf, gaussian_filter1d as gf1
from scipy.spatial import cKDTree
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import connected_components
from orodja import *
from telo import GB, noter, ven, SA, CA, VCI, RVCI, VCI_DNO, ZOLCNIK, RZOL, srp, do_poti, spodnja, na_povrsino, razd

CILJ = {"racunalnik": dict(telo=47000, pc=8000, vc=6000, ac=4400, zc=5400, pp=28000, vp=23000, ap=16500, zp=16500, vci=5000, zol=6000, zolR=9500, srpasta=6000, obla=1800, tex=2560),
        "telefon": dict(telo=11000, pc=2100, vc=1500, ac=1250, zc=1500, pp=7700, vp=5700, ap=4700, zp=4700, vci=1500, zol=1700, zolR=2700, srpasta=1200, obla=600, tex=1280)}
GP = Mreza((-112, -72, -27), (92, 80, 14), 0.30)   # drevesa prereza
GC = Mreza((-112, -72, -48), (108, 80, 52), 0.48)  # drevesa celote
GV = Mreza((-44, -68, -94), (16, 108, 38), 0.5)      # spodnja votla vena
GZ = Mreza((-60, -96, -22), (-8, -6, 22), 0.34)     # žolčnik
GF = Mreza((0, -92, -36), (48, 90, 90), 0.36)      # srpasta in obla vez
PREHOD = 1.4  # tu se ustje jetrne vene loči od votle vene (mm nad njeno steno); ploskev je skupna in gladka
VRAT = 6  # točka na žolčnikovem vodu, kjer se konča žolčnik
STENA = 1.55  # stena žolčnika
OBLA = [(11, 1), (4, 5.5), (-5, 14), (-16, 24.5), (-28, 38), (-37, 49), (-46.5, 60), (-58, 72)]  # (y, z): od leve portalne veje po žlebu in prostem robu srpaste vezi
ROBLA = [1.4, 2.0, 2.4, 2.5, 2.6, 2.6, 2.5, 2.4]
NAGIB_VEZI = .27  # srpasta vez se nagne v bolnikovo levo


def list_x(S, y, z_, s=None):
    """Položaj x lista srpaste vezi nad (y, z): pripoj na ploskvi jeter, zunaj nje nagnjen list. Obla vez leži v istem listu."""
    if s is not None: return srp(y) + NAGIB_VEZI * np.clip(s, 0, 30)
    x = srp(y)
    for _ in range(12): x = .5 * x + .5 * (srp(y) + NAGIB_VEZI * np.clip(GB.vz(S, noter(np.stack([x, y, z_], 1))), 0, 30))
    return x


def pot_oble(S):
    p, r = krivulja(np.c_[np.zeros(len(OBLA)), np.array(OBLA)], ROBLA, 1.0); w = st(8, 40, p[:, 2]); p[:, 0] = list_x(S, p[:, 1], p[:, 2]) * w + (1 - w) * np.interp(p[:, 2], [-4, 8, 24], [15.2, 16.4, 17]); p[:, 0] = gf1(p[:, 0], 3, mode="nearest"); return noter(p), r


# prosti konci: (pot v drevo.pkl/zun, konec, polmer svetline / polmer, globina svetline)
ZUNANJE = {"p": ["PV"], "a": ["AH", "RHA", "ACIST"], "z": ["CBD", "CIST"], "v": []}
KONCI = {"p": ("PV", 0, .80, 17.0), "a": ("AH", 0, .64, 9.0), "z": ("CBD", -1, .70, 11.0)}


def man(V, F): return mf.Manifold(mf.Mesh(V.astype(np.float32), F.astype(np.uint32)))


def mreza(G, F, cilj, ime, najm=300, nivo=0.0, eno=False):
    """Izoploskev → poenostavljena zaprta mreža; ostanejo le kosi z več kot `najm` trikotniki."""
    F = F.copy(); F[0] = F[-1] = 9; F[:, 0] = F[:, -1] = 9; F[:, :, 0] = F[:, :, -1] = 9
    V, T, _, _ = marching_cubes(F, nivo, method="lewiner", allow_degenerate=False); V = V * G.k + G.lo; T = T.astype(np.int64)
    E = np.r_[T[:, :2], T[:, 1:]]; _, l = connected_components(coo_matrix((np.ones(len(E), np.int8), (E[:, 0], E[:, 1])), (len(V),) * 2), directed=False); s = np.bincount(l[T[:, 0]], minlength=l.max() + 1); T = T[s[l[T[:, 0]]] >= (s.max() if eno else najm)]
    u, T = np.unique(T, return_inverse=True); V = V[u]; T = T.reshape(-1, 3); vol = np.einsum("ij,ij->i", V[T[:, 0]], np.cross(V[T[:, 1]], V[T[:, 2]])).sum(); T = T if vol > 0 else T[:, ::-1]; n0 = len(T)
    for agr in (4, 3, 5, 2, 7):
        W, Q = V.astype(np.float32), T.astype(np.uint32)
        for _ in range(14):
            if len(Q) <= cilj * 1.03: break
            W, Q = fs.simplify(W, Q, target_count=int(cilj), agg=agr); Q = Q.astype(np.uint32)
        m = man(W, Q)
        if m.status() == mf.Error.NoError and m.num_tri() > 0: break
        print("  ", ime, "agr", agr, "ni mnogoterna:", m.status())
    else: raise SystemExit(f"{ime}: mreža ni mnogoterna")
    print(f"{ime}: {n0} → {m.num_tri()} trikotnikov, kosov {len(m.decompose())}", flush=True); return m


def tri(m): x = m.to_mesh(); return np.asarray(x.vert_properties, float), np.asarray(x.tri_verts, np.int64)


def ravnina_konca(p, i, od=2.2, nagib=.35):
    """Ravnina prostega konca, rahlo nagnjena h gledalcu (vidita se stena in svetlina): točka in smer v žilo."""
    t = e(p[4] - p[0]) if i == 0 else e(p[-5] - p[-1]); return p[i] + t * od, e(t - np.array([0, 0, nagib]))


def dno_vci(vci): return int(np.abs(ven(vci)[:, 1] - VCI_DNO).argmin())


def konec_vci(vci, v, i):
    """Prosta konca votle vene: v prerezu (»p«) je spodnji nižje kot v celoti."""
    return ravnina_konca(vci[dno_vci(vci) :] if v == "c" and i == 0 else vci, i, 2.0, -.25 if i else .30)


def obrezi(m, q, t): return m.trim_by_plane(tuple(t), float(np.dot(q, t)))  # ostane stran t·(x − q) > 0


def vzorci(G, H, F, zunaj=9.0):
    lo, hi = H.lo, H.lo + H.k * (np.array(H.n) - 1)
    def f(P): v = H.vz(F, P); return np.where(((P >= lo) & (P <= hi)).all(1), v, zunaj)
    return G.po_kosih(f)


def svetlina_cist(r): s = np.arange(len(r)) * .5; return r * .76 * (1 - .34 * np.clip(np.cos((s - 1.6) / 3.3 * 6.283), 0, 1) ** 5 * (s > .6))  # tri tanke spiralne gube v odprtem začetku voda


def polja(m):
    """Polja vseh cevi in teles (delovni okvir); v predpomnilniku polja.npz."""
    X = pickle.load(open(f"{m}/drevo.pkl", "rb")); q = np.load(f"{m}/telo.npz"); f = {"S": q["S"], "dno": q["dno"]}; vci, rv = krivulja(noter(VCI), RVCI, 1.0); f["vciO"] = GV.po_kosih(lambda P: do_poti(P, vci, rv) + (sum3(P, 22, 2) - .5) * .4); zun = X["zun"]; ZUN = ZUNANJE
    for v, G in (("p", GP), ("c", GC)):
        for t in "pvaz":
            O = G.prazno(20.0)
            for i, (p, r, vs, g) in X[v][t].items():
                if v == "c" and r.max() < .75: continue
                if (t == "v" and r.max() > 2.4) or (t == "p" and r.max() > 3.0): Q = G.prazno(20.0); G.cev(Q, p, r, np.minimum(r * .8, 1.6)); O = smin(O, Q, 6.0 if t == 'v' else 5.0).astype(np.float32); continue  # debla se zlijejo z mehkim prehodom
                G.cev(O, p, np.maximum(r, .42 if v == "p" else .5), np.minimum(r * .8, 1.6))
            if t == "v": W = vzorci(G, GV, f["vciO"], 20.0); O = smin(O, W, 9.0).astype(np.float32); O = gf(O, .75) if v == "p" else O; f["vN" + v] = O; f["vciN" + v] = np.where((lambda Q: Q < 19)(vzorci(GV, G, O, 20.0)), vzorci(GV, G, O, 20.0), f["vciO"]).astype(np.float32); O = np.maximum(O + .14 * st(.6, .0, W - PREHOD), PREHOD - W).astype(np.float32); f["vciO" + v] = np.maximum(f["vciN" + v] + .14 * st(.6, .0, PREHOD + 1.1 - f["vciO"]), f["vciO"] - PREHOD - 1.1).astype(np.float32); del W  # ustje: ena sama gladka ploskev, razdeljena na veno in votlo veno
            for z in ZUN[t]:
                if z == "PV": Q = G.prazno(20.0); G.cev(Q, *zun[z], np.minimum(zun[z][1] * .5, 1.2)); O = smin(O, Q, 5.0).astype(np.float32); continue
                p, r = zun["ACIST_P" if z == "ACIST" and v == "p" else z]; p, r = (p[4:], r[4:]) if z == "CIST" and v == "p" else (p, r); r = r * (1 + (.045 * np.sin(np.arange(len(p)) * .5 / 2.4 * 6.283) if z == "CIST" else 0)); G.cev(O, p, r, .35 if z == "CIST" else np.minimum(r * .5, 1.2))
            if t in KONCI: z, i, q, gl = KONCI[t]; p, r = zun[z]; n = int(gl / .8); k = slice(0, n) if i == 0 else slice(-n, None); L = G.prazno(20.0); G.cev(L, p[k], r[k] * q); f[f"{t}L{v}"] = L
            f[f"{t}O{v}"] = gf(O, .75) if v == "p" and t != "v" else O
            if t + v == "zp": f["zpZ"] = f["zOp"].copy()
            if t + v == "zc": pc = zun["CIST"][0]; i0 = [int((a - b) / G.k) for a, b in zip((-24, -14, -4), G.lo)]; i1 = [int((a - b) / G.k) for a, b in zip((-11, -2, 5), G.lo)]; H = Mreza(G.lo + G.k * np.array(i0), G.lo + G.k * (np.array(i1) - 1), G.k); H.n = tuple(b - a for a, b in zip(i0, i1)); P = H.tocke().astype(float); d, j = cKDTree(pc).query(P, workers=4); kos = tuple(slice(a, b) for a, b in zip(i0, i1)); f["zOc"][kos] = np.maximum(f["zOc"][kos], np.where((j < 12) & (d < 4), -(P - pc[VRAT]) @ e(pc[VRAT + 1] - pc[VRAT - 1]), -9).reshape(H.n)).astype(np.float32)  # vod se začne na koncu žolčnika
            if t + v == "zp":  # začetek žolčnikovega voda je odprt kot vrat žolčnika: žleb s spiralno gubo, ki preide v zaprto cev
                p, r = zun["CIST"]; i0 = [int((a - b) / G.k) for a, b in zip((-24, -18, -4), G.lo)]; i1 = [int((a - b) / G.k) for a, b in zip((-11, -2, 5), G.lo)]; kos = tuple(slice(a, b) for a, b in zip(i0, i1)); H = Mreza(G.lo + G.k * np.array(i0), G.lo + G.k * (np.array(i1) - 1), G.k); H.n = tuple(b - a for a, b in zip(i0, i1)); P = H.tocke().astype(float); d, j = cKDTree(p).query(P, workers=4); L = (d - svetlina_cist(r)[j] + 9 * (j > 34)).reshape(H.n); R = np.maximum(d - r[j] - 1.2, .02 + 3.6 * st(13, 26, j) - P[:, 2]).reshape(H.n); f["zpC"] = G.prazno(20.0); f["zpC"][kos] = L; f["zOp"][kos] = np.maximum.reduce([f["zOp"][kos], -L, -R, np.where(j < 12, -(P - p[VRAT]) @ e(p[VRAT + 1] - p[VRAT - 1]), -9).reshape(H.n)])
    f["vciL"] = np.maximum(GV.po_kosih(lambda P: do_poti(P, vci, rv - 1.5)), -GV.po_kosih(lambda P: do_poti(P, vci[dno_vci(vci) + 32 : -52], rv[dno_vci(vci) + 32 : -52] + 8))).astype(np.float32)
    zol, rz = krivulja(ZOLCNIK, RZOL, 1.0); f["zO"] = smin(GZ.po_kosih(lambda P: do_poti(P, zol, rz) + (sum3(P, 15, 2) - .5) * 1.2 + (sum3(P, 5, 2) - .5) * .2), GZ.po_kosih(lambda P: do_poti(P, zun["CIST"][0][:6], zun["CIST"][1][:6])), 2.0).astype(np.float32)
    f["zL"] = np.maximum(GZ.po_kosih(lambda P: do_poti(P, zol, np.maximum(rz - STENA, rz * .58)) + .10 * gube(P)[0] * (1 + 3.4 * gube(P)[2])), f["zO"] + .85).astype(np.float32); f["zL"] = np.minimum(f["zL"], GZ.po_kosih(lambda P: do_poti(P, zun["CIST"][0][:12], svetlina_cist(zun["CIST"][1])[:12]))).astype(np.float32); pc = zun["CIST"][0]; f["zO"] = np.maximum(f["zO"], GZ.po_kosih(lambda P: (P - pc[VRAT]) @ e(pc[VRAT + 1] - pc[VRAT - 1]) - .15)).astype(np.float32)
    # srpasta vez: tanka guba od zareze čez sprednjo ploskev do vrha; v prostem spodnjem robu obla vez
    ob, ro = pot_oble(f["S"]); f["obla"] = GF.po_kosih(lambda P: do_poti(P, ob, ro) + (sum3(P, 4, 2) - .5) * .4); B = ven(ob); o = np.argsort(B[:, 2]); B = B[o]; kon = ven(ob)[-1, 1:]; sm = e(ven(ob)[-1, 1:] - ven(ob)[-9, 1:])
    def guba(C):
        P = ven(C); s = GB.vz(f["S"], C); y, z = P[:, 1], P[:, 2]; v = np.c_[y * 0, y, z]; h = 5.5 + 11.0 * st(60, 0, y) + 13.0 * st(-5, -52, y) + (sum3(v, 22, 2) - .5) * 5 - 5.0 * st(8, -14, z); h = (h + 1.0) * st(5, 34, z + 45 * st(48, 28, y)) ** .8 - 1.0
        x = list_x(None, y, z, s) + (sum3(v + 7, 24, 2) - .5) * .35 * np.clip(s, 0, 20); q = P[:, 1:] - kon; return np.maximum.reduce([np.abs(P[:, 0] - x) * .86 - .55, s - h, -1.0 - s, np.interp(z, B[:, 2], B[:, 1]) - y, 5 - z - 20 * st(20, 55, y), q @ sm - 1.0 + 1.2 * np.sin(q @ [sm[1], -sm[0]] * .5)])
    f["srpasta"] = gf(GF.po_kosih(guba), .9); return f


def gube(P):
    """Sluznica žolčnika: nizke mehke gube v mreži, v vratu poševne (spiralna guba); 0 v jamici, 1 na gubi."""
    W = P + (np.stack([sum3(P, 4, 2, k) for k in (3, 41, 77)], 1) - .5) * 1.6; a = celice(W, 2.3); v = st(-23, -15, P[:, 1]); sp = .5 + .5 * np.sin(6.283 * (P @ np.array([.72, -.70, .30])) / 3.6); g = st(.42, .02, a[:, 1] - a[:, 0]) * (.55 + .6 * sum3(P, 9, 2, 23)); return g * (1 - v) + v * sp ** 4 * .9, a, v


def meje_reznjev(G):
    """Polja levega, kvadratnega in repastega režnja (< 0 znotraj)."""
    fy, fg = spodnja(); vy = np.array([-6, 1, 9, 19, 31, 43, 53, 62, 80]); vx = np.array([16.5, 15, 17.5, 19.5, 19.5, 15, 5, 2, 2])
    def f(C):
        P = ven(C); x, y, z = P.T; w = st(-34, -8, z); xb = np.interp(y, vy, vx) * (1 - w) + srp(y) * w; zg = np.interp(y, [-44, -31, -16, -5, 2, 9, 19, 31, 43], [60, 43, 24, 8, -4, -15, -27, -38, -46]) + 3; xb = xb + 6.0 * np.sin(np.pi * np.clip((z - zg) / np.maximum(46 - zg, 8), 0, 1)) * st(62, 40, y); vij = (sum3(P, 14, 2, 9) - .5) * 1.0 * st(4, -6, z); L = xb + vij + .32 * np.clip(z - np.interp(y, [2, 9, 19, 31, 43], [-4, -15, -27, -38, -46]), 0, 30) * (1 - w) * st(3, 12, y) - x
        gl = y - fy(np.stack([x, z], 1)); Z = ven(ZOLCNIK); zx = np.interp(y, Z[::-1, 1], Z[::-1, 0]); D = 15 - 10.5 * st(18, 46, z); Q = np.maximum.reduce([zx - x, -L, gl / fg(np.stack([x, z], 1)) - D, -6 - z]); K = np.maximum.reduce([-L, -20 + .32 * (z + 47) - 13 * st(13, 3, y) - x, z + 7 + .24 * y + 1.3 * np.clip(-6 - x, 0, 20), y - 57 + .2 * x]); return np.stack([L, Q, K], 1).astype(np.float32)
    o = np.empty((3, *G.n), np.float32)
    for i in range(0, G.n[0], 24): o[:, i : i + 24] = f(G.tocke(i, i + 24)).T.reshape(3, -1, *G.n[1:])
    return o


def main(m, naprava):
    pot = f"{m}/polja.npz"
    if not os.path.exists(pot) or os.path.getmtime(pot) < max(os.path.getmtime(f"{m}/{x}") for x in ("telo.npz", "drevo.pkl")): f = polja(m); np.savez(pot, **f)
    else: z = np.load(pot); f = {k: z[k] for k in z.files}
    X = pickle.load(open(f"{m}/drevo.pkl", "rb")); c = CILJ[naprava]; T = {}; zun = X["zun"]; lit = 9.0
    T["telo"] = (mreza(GB, f["S"], c["telo"], "telo", eno=True), GB, f["S"])
    for v, G in (("p", GP), ("c", GC)):
        for t in "pvaz":
            O = f[f"{t}O{v}"]; w = O
            M = mreza(G, O, c[t + v] * (.92 if t in KONCI else 1), f"{t}{v}", 500, eno=t in "pz" or (t == "a"))
            if t in KONCI:
                L = f[f"{t}L{v}"]; w = np.maximum(O, -L).astype(np.float32); z, i, q, gl = KONCI[t]; M = M - mreza(G, L, c[t + v] * .08, f"{t}{v} svetlina", 40); M = obrezi(M, *ravnina_konca(zun[z][0], i)); M = max(M.decompose(), key=lambda k: k.volume())
            T[t + v] = (M, G, w if t != "v" else f["vN" + v])  # normale ustja iz skupne ploskve, zato šiva ni videti
    vci = krivulja(noter(VCI), RVCI, 1.0)[0]
    for v in "pc":
        M = mreza(GV, f["vciO" + v], c["vci"] * .7, "votla vena", eno=True) - mreza(GV, f["vciL"], c["vci"] * .3, "votla vena svetlina")
        for i in (0, -1): M = obrezi(M, *konec_vci(vci, v, i))
        T["vci" + v] = (max(M.decompose(), key=lambda k: k.volume()), GV, np.maximum(f["vciN" + v], -f["vciL"]))
    T["zol"] = (mreza(GZ, f["zO"], c["zol"], "žolčnik", eno=True), GZ, f["zO"]); O = mreza(GZ, f["zO"], c["zolR"] * .35, "žolčnik (prerez)", eno=True); T["zolR"] = (O - mreza(GZ, f["zL"], c["zolR"] * .65, "svetlina žolčnika"), GZ, np.maximum(f["zO"], -f["zL"]))
    ob = pot_oble(f["S"])[0]; T["obla"] = (obrezi(mreza(GF, f["obla"], c["obla"], "obla vez", eno=True), *ravnina_konca(ob, -1, 2.6, .3)), GF, f["obla"]); T["srpasta"] = (mreza(GF, f["srpasta"], c["srpasta"], "srpasta vez", 400, eno=True), GF, f["srpasta"])
    H = Mreza(GB.lo - 4, GB.lo + GB.k * np.array(GB.n) + 4, 1.6 if naprava == "racunalnik" else 2.2); r = meje_reznjev(H)
    for i, k in enumerate(("levi", "kvadratni", "repasti")): T["meja-" + k] = (mreza(H, r[i], 9000 if naprava == "racunalnik" else 2500, "meja " + k, 50), H, r[i])
    return T, f, X


if __name__ == "__main__":
    T, f, X = main(sys.argv[1], sys.argv[2])
