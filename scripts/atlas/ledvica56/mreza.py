"""Ledvica 56, korak 2: vodotesne mreže delov (celota in zadnja polovica za prerez) z UV.
Raba: python mreza.py <mapa> <racunalnik|telefon>  (bere osnova.npz, zile.npz, zile.pkl; piše mreza-<naprava>.pkl)"""
import sys, pickle, numpy as np, fast_simplification as fs, manifold3d as mf, xatlas
from skimage.measure import marching_cubes
from scipy.ndimage import gaussian_filter as gf
from scipy.spatial import cKDTree
from orodja import *
from anatomija import GB, GS, GM, GN, PC, PU, DNO, SKORJA, piramide

CILJ = {"racunalnik": dict(telo=32000, skorja=6000, piramida=1200, papila=600, arterija=13000, vena=13000, arterijaP=17000, venaP=19000, meh=17000, secevod=5000, mascoba=10000, mascobaR=21000, nad=13000, tex=2048, rob=0.0),
        "telefon": dict(telo=6800, skorja=1000, piramida=240, papila=170, arterija=2900, vena=2900, arterijaP=5200, venaP=5800, meh=4200, secevod=1200, mascoba=1900, mascobaR=4000, nad=2700, tex=1536, rob=0.0)}
GP = Mreza((-22, -52, -15), (34, 52, 19), 0.35)
KONEC = -57.0  # spodnji rez sečevoda
SPOJ = (np.array([-19.3, -23.2, .5]), e([-0.25, -0.97, 0.0]))  # prehod meha v sečevod
SL = {"ovojnica": -.018, "skorja": -.018, "piramide": -.018, "papile": 0.0, "nadledvicna": -.03}  # papila za 0,018 mm (manj v globinski sliki migota) prekriva ploščo piramide (0,5 mm preklopa): na njunem stiku ni reže. Višina rezne ploskve dela pod Z0; deli ledvice si ravnino delijo brez stopnice (stena stopnice je na stiku črtkana)
PLAST = .15  # debelina plošče sredice na skorji: pod stikom dveh delov je enako naslikano dno, zato stik ni črtkana črta


def man(V, F):
    m = mf.Manifold(mf.Mesh(V.astype(np.float32), F.astype(np.uint32))); return m


def mreza(G, F, cilj, ime, najm=300, nivo=0.0, eno=False):
    """Izoploskev → poenostavljena zaprta mreža; ostanejo le kosi z več kot `najm` trikotniki."""
    F = F.copy(); F[0] = F[-1] = 9; F[:, 0] = F[:, -1] = 9; F[:, :, 0] = F[:, :, -1] = 9
    V, T, _, _ = marching_cubes(F, nivo, method="lewiner", allow_degenerate=False); V = V * G.k + G.lo; T = T.astype(np.int64)
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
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
    print(f"{ime}: {n0} → {m.num_tri()} trikotnikov, kosov {len(m.decompose())}"); return m


def tri(m): x = m.to_mesh(); return np.asarray(x.vert_properties, float), np.asarray(x.tri_verts, np.int64)


def ravno(p, n): n = e(np.asarray(n, float)); return n, float(np.dot(p, n))


def obrezi(m, p, n): n, d = ravno(p, n); return m.trim_by_plane(tuple(-n), -d)  # ostane stran n·(x − p) < 0


def odvod(G, F, V, N, k=0.75):
    """Normale oglišč: utežene ploskve, zglajene z odvodom polja, kjer se ujemata."""
    g = G.grad(F, V, G.k * 1.6); w = st(0.55, 0.9, (g * N).sum(1))[:, None] * k; return e(N * (1 - w) + g * w)


def normale(V, F):
    n = np.cross(V[F[:, 1]] - V[F[:, 0]], V[F[:, 2]] - V[F[:, 0]]); O = np.zeros_like(V)
    for k in range(3): np.add.at(O, F[:, k], n)
    return e(O)


KONCI = {"a": [("deblo", 0, (4.2, 1.15))], "v": [("deblo", 0, (4.6, .25)), ("gonadna", -1, (1.6, .62))]}  # prosti konci žil: (veja, konec, (odmik reza, nagib h gledalcu))


def rez_konca(p, i, od):
    """Ravnina prostega konca: rahlo nagnjena h gledalcu, da se vidita stena in svetlina. Vrne točko in smer v žilo."""
    t = e(p[4] - p[0]) if i == 0 else e(p[-5] - p[-1]); return p[i] + t * od[0], e(t - np.array([0, 0, od[1]]))


def polja_mrez(m):
    o = np.load(f"{m}/osnova.npz"); z = np.load(f"{m}/zile.npz"); o = {k: o[k] for k in o.files}; o.update({k: z[k] for k in z.files}); return o


def vzorci(G, H, F, zunaj=9.0):
    """Polje F z mreže H na mreži G (zunaj H: `zunaj`)."""
    lo, hi = H.lo, H.lo + H.k * (np.array(H.n) - 1)
    def f(P): v = H.vz(F, P); return np.where(((P >= lo) & (P <= hi)).all(1), v, zunaj)
    return G.po_kosih(f)


def main(m, naprava):
    c = CILJ[naprava]; f = polja_mrez(m); zp = pickle.load(open(f"{m}/zile.pkl", "rb")); T = {}
    ax = lambda vr, ime: next(p for (p, r, _), i in zip(zp["zil"][vr], zp["imena"][vr]) if i == ime)
    # ---- ledvica
    sinB = vzorci(GB, GS, np.minimum(f["sin"] + .16, f["Os"] - .02))  # tkivo sega do sten čašic (brez temne reže)
    gl = st(5.0, 2.0, np.abs(sinB)); ov = smax(f["S"], -sinB + 0.10, 3.3); ov = (ov * (1 - gl) + gf(ov, 1.5) * gl).astype(np.float32); sk = np.maximum(np.maximum(f["S"] + 0.42, -sinB), ov + .03)  # zavihan rob hilusa
    T["ovojnica"] = (mreza(GB, ov, c["telo"], "ovojnica", eno=True), GB, ov); T["skorja"] = (mreza(GB, sk, c["skorja"], "skorja", eno=True), GB, sk); T["skorja-polno"] = (mreza(GB, f["S"] + 2.6, 2500, "jedro ledvice", eno=True), GB, f["S"])
    SP = vzorci(GP, GB, f["S"]); n = len(PC); X = np.empty((n, *GP.n), np.float32); Y = np.empty_like(X)
    for i in range(0, GP.n[0], 24):
        P = GP.tocke(i, i + 24); a, t, _ = piramide(P, SP[i : i + 24].ravel()); X[:, i : i + 24] = a.T.reshape(n, -1, *GP.n[1:]); Y[:, i : i + 24] = t.T.reshape(n, -1, *GP.n[1:])
    for k in range(n):
        T[f"piramida-{k}"] = (mreza(GP, smax(X[k], DNO - 0.5 - Y[k], 0.4), c["piramida"], f"piramida {k}"), GP, X[k]); T[f"papila-{k}"] = (mreza(GP, smax(X[k], Y[k] - DNO, 0.4), c["papila"], f"papila {k}", 100), GP, X[k])
    del X, Y
    # ---- žile: stena z odprto svetlino, ravno odrezani prosti konci
    GSt = GS.xyz()
    for vr, ime, zn in (("a", "arterija", ""), ("v", "vena", ""), ("a", "arterijaP", "p"), ("v", "venaP", "p")):  # P: drevo v prerezu (brez vej pred mehom), cele žile v reliefu na rezni ploskvi
        O, L = f[vr + "O" + zn], f[vr + "L" + zn]; w = np.maximum(O, -L).astype(np.float32); dl = 0.70 if zn else 0.60; M = mreza(GS, O, int(c[ime] * dl), ime, 120) - mreza(GS, L, int(c[ime] * (1 - dl)), ime + " (svetlina)", 60); rez = [rez_konca(ax(vr, veja), i, od) + (7.0, 14.0) for veja, i, od in KONCI[vr]]
        for q, t, sir, glob in rez: kocka = mf.Manifold.cube((sir * 2, sir * 2, glob), True); u = e(np.cross(t, [0.1, 0.2, 1])); v = np.cross(t, u); M = M - kocka.transform(np.c_[u, v, t, q - t * glob / 2].astype(float))
        rob = []; dr = .34 if vr == "a" else .24  # obroč stene na odprtem koncu: svoja barva brez teksture, zato oster rob
        for q, t, sir, glob in rez: u = e(np.cross(t, [0.1, 0.2, 1])); v = np.cross(t, u); ob = lambda g: mf.Manifold.cube((sir * 2, sir * 2, g + .5), True).transform(np.c_[u, v, t, q + t * (g - .5) / 2].astype(float)); rob.append(M ^ ob(dr)); M = M - ob(dr - .02)
        T[ime + "-rob"] = (mf.Manifold.batch_boolean(rob, mf.OpType.Add), GS, w); T[ime] = (mf.Manifold.batch_boolean([k for k in M.decompose() if k.volume() > (.3 if zn else 20)], mf.OpType.Add), GS, w)
        if zn: continue
        p = ax(vr, "deblo"); s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(p, axis=0), axis=1))]; j = int(np.argmax(s > 14)); q, t = p[j], e(e(p[j + 1] - p[j - 1]) - np.array([0, 0, .7])); x, y, zz = GSt; d = (x - q[0]) * t[0] + (y - q[1]) * t[1] + (zz - q[2]) * t[2]; rr = np.sqrt(np.maximum((x - q[0]) ** 2 + (y - q[1]) ** 2 + (zz - q[2]) ** 2 - d * d, 0)); bl = np.maximum(np.maximum(rr - (4.0 if vr == "a" else 7.5), L + 0.80), np.abs(d) - 0.35)  # čep globoko v deblu: skozi odprt konec se ne vidi čez; nagnjen, ker ploskev točno z roba zaradi zaokroževanja globine preseva skozi steno
        T[ime + "-cep"] = (mreza(GS, bl.astype(np.float32), 400, ime + " (čep)", 20), GS, bl)
    # ---- votli sistem in sečevod
    w = np.maximum(f["Om"], -f["Lm"]).astype(np.float32); nt = c["meh"] + c["secevod"]; M = mreza(GM, f["Om"], nt * 0.55, "votli sistem") - mreza(GM, f["Lm"], nt * 0.45, "votli sistem (svetlina)"); M = max(M.decompose(), key=lambda k: k.num_tri()); M = obrezi(M, (0, KONEC, 0), (0.05, -1, 0.06)); n = SPOJ[1]; u = np.array([-n[1], n[0], 0.0]); u = np.array([n[1], -n[0], 0]) if u[0] < 0 else u; skatla = mf.Manifold.cube((24.0, 50.0, 24.0), True).transform(np.c_[u, n, np.cross(u, n), SPOJ[0] + n * 25].astype(float)); sec, meh = M.split(skatla); T["meh"] = (meh, GM, w); T["secevod"] = (sec, GM, w)
    pol = mreza(GM, f["Lm"] - 0.16, c["meh"] // 2, "svetlina"); pol = obrezi(pol, *SPOJ); T["meh-polno"] = (pol, GM, f["Lm"]); pap = np.minimum(f["Om"], 9)
    # ---- maščoba sinusa: celota (režnjasta blazina v hilusu) in v prerezu (pod ravnino, z žlebovi okoli žil)
    x, y, z = GS.xyz(); def_ = GS.po_kosih(lambda P: (lambda W: (lambda a, b: 0.80 * a[:, 0] ** 2 + 0.22 * b[:, 0] ** 2)(celice(W, 2.5), celice(W + 9, 1.35)))(P + (np.stack([sum3(P, 4, 2, 5 * k) for k in range(3)], 1) - 0.5) * 2.0)); SS = vzorci(GS, GB, f["S"]); ovire = np.minimum(np.minimum(f["aO"], f["vO"]), f["Ts"])
    sm = sum3(GS.tocke(), 5, 2).reshape(GS.n) - 0.5; hil = (SS + 2.3 + sm * 4).astype(np.float32); hc = SS + .5 + 4.9 * st(-2.0, 6.5, z) + sm * 2.4  # spredaj je maščoba globlje: veje tečejo vidno po njej do pod rob hilusa
    fm = smax(np.maximum(f["sin"] - 0.15, hc - 1.3 * np.exp(-((np.clip(ovire, 0, 9) / 1.6) ** 2))), -ovire + 0.05, 0.3) + 0.95 * (def_ - 0.34); ov_ = np.minimum(f["aO"], f["vO"]); sp = np.minimum.accumulate(np.where(z > 2, ov_, 9), axis=2); za = .75 + np.minimum.accumulate(np.where(z < -1.5, ov_, 9)[:, :, ::-1], axis=2)[:, :, ::-1]; fm = smax(np.maximum(fm, f["sin"] - 0.25), np.maximum(-sp - .15, -za), .9);  # pred žilami (spredaj in zadaj) ni maščobe: vstopajo pod rob hilusa
    T["mascoba"] = (mreza(GS, gf(fm, 0.9), c["mascoba"], "maščoba", 6000), GS, fm)
    zd = np.minimum(f["aOp"], f["vOp"]); zl = np.minimum.accumulate(np.where(z > Z0 - 2.4, zd, 9), axis=2); g = np.minimum(zd, zl + 0.10)  # nad žilo do ravnine prosto
    vrh = z - Z0 - 0.10 - 1.25 * np.exp(-((np.clip(zd, 0, 9) / 1.1) ** 2)) * st(.2, 1.2, f["Ts"]) + 1.35 * def_ - 0.45 * st(-0.6, -3.0, f["sin"]); fr = np.maximum(np.maximum(f["sin"] - 0.05, hil - 1.6), vrh); fr = smax(fr, -g + 0.02, 0.35); fr = np.maximum(fr, -f["Ts"] + 0.02 - 0.12); T["mascobaR"] = (mreza(GS, gf(fr.astype(np.float32), 0.6), c["mascobaR"], "maščoba (prerez)", 900), GS, fr)
    del def_, zl, g
    T["nadledvicna"] = (mreza(GN, f["N"], c["nad"], "nadledvičnica"), GN, f["N"])
    pickle.dump({k: (tri(a), None) for k, (a, _, _) in T.items()}, open(f"{m}/telesa-{naprava}.pkl", "wb")); return T


if __name__ == "__main__": main(sys.argv[1], sys.argv[2])
