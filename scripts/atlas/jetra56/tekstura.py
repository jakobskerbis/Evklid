"""Jetra 56, korak 5: slikanje tekstur po točkah površine, senca okolice po ogliščih in izvoz GLB (v telesnih koordinatah).
Raba: python tekstura.py <mapa> <racunalnik|telefon> <izhod.glb> [slike]"""
import sys, io, numpy as np
from PIL import Image
from scipy.spatial import cKDTree
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf
from orodja import *
import mreza, slikaj
from telo import GB, noter, ven, VCI, RVCI
from mreza import CILJ, GP, GC, GV, GZ, GF, KONCI, vzorci, ravnina_konca, konec_vci
from raster import *
from sestavi import uv, deli, ravna
from zapis import zapisi

NAST = {"racunalnik": dict(kv=(86, 82, 78), zarki=96, najr=.17, nasprotne=-.2), "telefon": dict(kv=(70, 60, 54), zarki=64, najr=.27, nasprotne=-.9)}
GA = Mreza((-120, -100, -100), (122, 104, 80), 1.1)
TRAK = [("jetra", (.36, .128, .094), .75)]


def main(m, naprava, izhod):
    T, f, X = mreza.main(m, naprava); W = CILJ[naprava]["tex"]; trak = W // 128; S = f["S"]; rez = ravna(lambda P: GB.vz(S, P), lambda P: slikaj.znotraj(GZ, f["zO"], P)); K, R = uv(T, W, trak, rez, f"{m}/uv-{naprava}.pkl"); trakP = {"jetra": (W / 2, W - trak / 2), "pik": float(np.linalg.norm(R["jetra"][0])) / 2.25}
    fid = np.full((W, W), -1, np.int64); bar = np.zeros((W, W, 2)); imena = []; Vs, Ns, Fs, Xs = [], [], [], []; o = z0 = 0
    for ime, s in list(K.items()) + [("rez", dict(V=rez[0], N=np.tile([0, 0, 1.0], (len(rez[0]), 1)), F=rez[1], px=np.c_[rez[0][:, :2], np.ones(len(rez[0]))] @ R["jetra"]))]: Vs.append(s["V"]); Ns.append(s["N"]); Fs.append(s["F"] + o); Xs.append(s["px"]); imena.append((ime, z0, z0 + len(s["F"]))); o += len(s["V"]); z0 += len(s["F"])
    V, Nn, F, px = np.vstack(Vs), np.vstack(Ns), np.vstack(Fs), np.vstack(Xs); rastr(px, F, W, W, fid, bar, 0); obrobi(px, F, W, W, fid, bar); y, x = np.nonzero(fid >= 0); t = fid[y, x]; b1, b2 = bar[y, x].T; b0 = 1 - b1 - b2; ip = lambda A: A[F[t, 0]] * b0[:, None] + A[F[t, 1]] * b1[:, None] + A[F[t, 2]] * b2[:, None]
    Tt, w, du, dv = tangente(V, Nn, F, px); P = ip(V); N = e(ip(Nn)); tan = e(ip(Tt)); bit = np.cross(N, tan) * w[F[t, 0]][:, None]; C = np.zeros((len(P), 3)); h = np.zeros(len(P)); Rh = np.full(len(P), .45); print("zasedenih pik", round(len(P) / W / W, 3), flush=True)
    red = np.argsort(t, kind="stable"); ts = t[red]; zun = X["zun"]; ZUN = mreza.ZUNANJE
    def osi(v, k): L = [(q[0], q[1]) for q in X[v][k].values()] + [zun[z] for z in ZUN[k]]; return np.vstack([p for p, r in L]), np.concatenate([r for p, r in L]), np.vstack([e(np.gradient(p, axis=0)) for p, r in L])
    vci, rv = krivulja(noter(VCI), RVCI, 1.0); izv = slikaj.drobni_prerezi(S, f); zi = slikaj.zilice(f)
    for ime, a, b in imena:
        I = red[np.searchsorted(ts, a) : np.searchsorted(ts, b)]
        if not len(I): continue
        p, n = P[I], N[I]
        if ime == "rez": r = slikaj.rezna(p, S, f, X, izv, NAST[naprava]["najr"])
        elif ime == "telo": r = slikaj.ovojnica(p, n, S, f, naprava)
        elif ime in ("zol", "zolR"): r = slikaj.zolcnik(p, n, f, zi, None if ime == "zol" else (np.abs(GZ.vz(f["zL"], p)) < np.abs(GZ.vz(f["zO"], p))) & (ime == "zolR"))
        elif ime in ("obla", "srpasta"): r = slikaj.vez(p, n, ime == "obla")
        elif ime.startswith("vci"):
            konec = np.full(len(p), 9.0); glob = np.zeros(len(p))
            for i in (0, -1): q, d = konec_vci(vci, ime[-1], i); s = (p - q) @ d; bl = np.linalg.norm(p - q, axis=1) < 45; konec = np.where(bl, np.minimum(konec, np.abs(s)), konec); glob = np.where(bl, np.maximum(glob, s * .9), glob)
            r = slikaj.cev(p, n, GV.vz(f["vciO" + ime[-1]], p), GV.vz(f["vciL"], p), (vci, rv, e(np.gradient(vci, axis=0))), "v", konec, glob)
        else:
            k, v = ime; G = GP if v == "p" else GC; O = G.vz(f[f"{k}O{v}"], p); L = np.full(len(p), 99.0); konec = np.full(len(p), 9.0); glob = np.zeros(len(p))
            if k in KONCI: z, i, *_ = KONCI[k]; q, d = ravnina_konca(zun[z][0], i); s = (p - q) @ d; bl = np.linalg.norm(p - zun[z][0][i], axis=1) < 24; L = np.where(bl, G.vz(f[f"{k}L{v}"], p), 99.0); konec = np.where(bl, np.abs(s), 9.0); glob = np.where(bl, s, 0)
            if k + v == "zp": Lc = G.vz(f["zpC"], p); L = np.minimum(L, np.where(Lc < 2.5, Lc, 99.0))
            if k + v == "zp": O = G.vz(f["zpZ"], p); jc = cKDTree(zun["CIST"][0]).query(p, workers=4)[1]; konec = np.where((Lc < 2.5) & (jc < 17) & (np.abs(p[:, 2] - .02 - 3.6 * st(13, 26, jc)) < .30) & (n[:, 2] > .7), .25, konec)
            r = slikaj.cev(p, n, O, L, osi(v, k), k, konec, glob)
            if k == "z": r = slikaj.prehod_vrata(p, n, r, f, zi, zun["CIST"][0], np.abs(L) < np.abs(O), konec)
        C[I], h[I], Rh[I] = r
    H = np.full((W, W), np.nan); H[y, x] = h; rob = .5 * (np.roll(H, -1, 1) - np.roll(H, 1, 1)), .5 * (np.roll(H, -1, 0) - np.roll(H, 1, 0)); hx, hy = [np.clip(np.nan_to_num(r_[y, x]), -.25, .25) * 1.5 for r_ in rob]
    Px, Py = du[t], dv[t]; J = (np.cross(Px, Py) * N).sum(1); J = np.where(np.abs(J) < 1e-9, 1e9, J); G = (np.cross(Py, N) * hx[:, None] + np.cross(N, Px) * hy[:, None]) / J[:, None]; gl = np.linalg.norm(G, axis=1, keepdims=True); G *= np.minimum(1, .9 / (gl + 1e-9)); nd = e(N - G); nm = e(np.stack([(nd * tan).sum(1), -(nd * bit).sum(1), np.clip((nd * N).sum(1), .15, 1)], 1))
    hs = gf(np.nan_to_num(H), 3)[y, x]; fin = np.clip(1 - np.clip(hs - h, 0, .3) * 1.1, .45, 1); orm = np.stack([fin, np.clip(Rh, .12, 1), np.zeros(len(P))], 1)
    def slika(A, oz): I = np.zeros((W, W, 3), np.float32); I[:] = oz; I[y, x] = A; return I
    I = [slika(np.clip(C, 0, 1), 0), slika(nm * .5 + .5, (.5, .5, 1)), slika(orm, (1, .5, 0))]; ij = edt(fid < 0, return_distances=False, return_indices=True); I = [k[ij[0], ij[1]] for k in I]; I[0][W - trak :] = TRAK[0][1]; I[1][W - trak :] = (.5, .5, 1); I[2][W - trak :] = (1, TRAK[0][2], 0)
    img = [Image.fromarray((np.clip(k, 0, 1) * 255 + .5).astype(np.uint8)) for k in I]
    if len(sys.argv) > 4: [k.save(f"{m}/{naprava}-{i}.png") for k, i in zip(img, ("barva", "normala", "orm"))]
    webp = []
    for k, kv in zip(img, NAST[naprava]["kv"]): b = io.BytesIO(); k.save(b, "WEBP", quality=kv, method=5); webp.append(b.getvalue())
    print("slike", [len(k) // 1024 for k in webp], "kB", flush=True)
    # ---- senca okolice po ogliščih: celota, notranja drevesa brez jeter, prerez
    zc, x_ = GA.xyz()[2], lambda G_, k: vzorci(GA, G_, f[k]); vv = np.maximum(x_(GV, "vciO"), -x_(GV, "vciL")); cc = np.minimum.reduce([x_(GC, k + "Oc") for k in "pvaz"]); lum = lambda G_, v: np.minimum.reduce([x_(G_, k + "L" + v) for k in KONCI]); cc = np.maximum(cc, -lum(GC, "c")); pp = np.maximum(np.minimum.reduce([x_(GP, k + "Op") for k in "pvaz"]), -lum(GP, "p")); So = vzorci(GA, GB, S); zo = x_(GZ, "zO")
    Uc = np.minimum.reduce([So, cc, vv, zo, x_(GF, "obla")]); Ub = np.minimum.reduce([cc, vv, zo]); Up = np.minimum.reduce([np.maximum(So, zc), pp, vv, np.maximum(np.maximum(zo, -x_(GZ, "zL")), zc)]); zar = e(np.random.default_rng(1).normal(size=(NAST[naprava]["zarki"] * 2, 3))); D = []
    for ime, tk, de, pogled, k in deli(T, K, R, trakP):
        if ime.startswith(("Right", "Left", "Caudate", "Quadrate")): st_ = k["px"][:, 1] > trakP["jetra"][1] - 12; k["N"][st_] = GB.grad(S, k["V"][st_], 1.5)  # stene med režnji imajo normalo površja: skozi drobno špranjo na šivu se sicer blešči poševna stena
        P_ = k["V"] + k["N"] * .8; ao = zasencenost(Uc if pogled == "c" else Up, GA.lo, GA.k, P_, k["N"], zar, 34.0, .5)
        if pogled == "c" and tk in ("portalna", "arterija", "zolcevod", "vena"): w = st(-1.0, -3.0, GB.vz(S, k["V"])); ao = ao * (1 - w) + w * zasencenost(Ub, GA.lo, GA.k, P_, k["N"], zar, 34.0, .5)
        ao = np.clip(ao * 1.12, .04, 1); ao = .42 + .58 * ao if ime.startswith("Inferior vena cava cut") else ao; pkV = np.zeros(len(k["V"]), bool); pkV[k["F"][k["pk"]]] = True; ao[pkV] = 1.0
        if ime.startswith(("Right", "Left", "Caudate", "Quadrate")): ao[st_] = 1.0 if pogled == "p" else ao[~st_][cKDTree(k["V"][~st_]).query(k["V"][st_])[1]]; k["N"][st_] = [0, 0, 1.0] if pogled == "p" else k["N"][st_]  # stena šiva je osvetljena kot ploskev ob njej: skozi šiv ni temnih pik
        if tk == "zolcnik-p": x = (GB.vz(S, k["V"]) < .5) & ~pkV; ao[x] = 1.0; k["N"][x] = [0, 0, 1.0]  # stik žolčnika z jetri na rezu
        if tk in ("guba", "vez"): ao = np.maximum(ao, .7)
        D.append((ime, tk, de, ven(k["V"]), ven(k["N"]), k["px"] / W, ao, k["F"]))
    zapisi(D, webp, izhod, NAST[naprava]["nasprotne"])


if __name__ == "__main__": main(*sys.argv[1:4])
