"""Možgani 2, korak 5b: foliji malih možganov. V posodi so lističi stisnjeni, zato med njimi na površini posnetka ni špranje;
vidni pa so beli listi v sredini vsakega lističa. Vzorec belih listov 1,4 mm pod površino se prenese po normali do površine,
žleb je srednja os med sosednjima listoma. Potek žlebov je torej posnet na tem cerebelumu, njihova globina (0,7 mm) je privzeta.
Raba: python foliji.py <mapa>"""
import sys, time, numpy as np
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, maximum_filter, map_coordinates, label
from orodja import *

D, GLOB = 1.4, 0.7


def main(m):
    t = time.time(); p = np.load(f"{m}/polja-a.npz"); o = p["o"]; h = float(p["h"]); T = np.load(f"{m}/telo200p.npy"); I = np.load(f"{m}/i200.npy", mmap_mode="r"); L = np.load(f"{m}/deli04.npy", mmap_mode="r"); ura = lambda s: print(s, round(time.time() - t), "s", flush=True)
    a = [int((v - o[c]) / h) // 2 * 2 for c, v in ((2, -68), (1, -106), (0, -62))]; b = [int((v - o[c]) / h) // 2 * 2 for c, v in ((2, 6), (1, -12), (0, 62))]; ix = tuple(slice(u, v) for u, v in zip(a, b)); T0 = T[ix]
    M = L[tuple(slice(u // 2, v // 2) for u, v in zip(a, b))] == 7; M = np.repeat(np.repeat(np.repeat(M, 2, 0), 2, 1), 2, 2); M = maximum_filter(M, 5) & T0
    g = edt(gf(M.astype(np.float32), 5) > 0.5, sampling=h).astype(np.float32); J = gf(I[ix].astype(np.float32), 0.7); W = gf((g > 0.5).astype(np.float32), 7) + 1e-3; H = J - gf(np.where(g > 0.5, J, 0), 7) / W; sd = np.sqrt(gf(np.where(g > 0.7, np.minimum(H * H, 900), 0), 9) / (gf((g > 0.7).astype(np.float32), 9) + 1e-3)); H /= np.maximum(sd, 1.5); del J, W, sd; ura("listi")
    gs = gf(g, 1.5); G = [q.astype(np.float32) for q in np.gradient(gs, h)]; pas = (g < D + 0.4) & maximum_filter(M, 3); z = np.argwhere(pas); n = np.stack([q[pas] for q in G], 1); n /= np.linalg.norm(n, axis=1, keepdims=True) + 1e-6; del G, gs
    k = (D - g[pas])[:, None] / h; V = sum(map_coordinates(H, (z + n * (k + dk)).T, order=1, mode="nearest") for dk in (-0.8, 0, 0.8)) / 3; E = np.zeros(M.shape, np.float32); E[pas] = -V; del V, z, n; E = gf(E, 0.7); ura("prenos")
    bela = (E > 0.30) & pas; l, _ = label(bela, np.ones((3, 3, 3))); st = np.bincount(l.ravel()); st[0] = 0; bela = st[l] > 250; del l; ura("beli listi")
    d = gf(edt(~bela, sampling=h).astype(np.float32), 0.7); s = np.sqrt(sum(np.gradient(d, h, axis=c) ** 2 for c in range(3))); os_ = (gf(s, 0.5) < 0.72) & (d > 0.28) & pas; l, _ = label(os_, np.ones((3, 3, 3))); st = np.bincount(l.ravel()); st[0] = 0; os_ = st[l] > 60; del l, s; ura("osi")
    # presek lističa: zaobljena krona, oster žleb (razdalja do osi žleba proti razdalji do belega lista)
    dz = gf(edt(~os_, sampling=h).astype(np.float32), 0.5); r = np.clip(d / (d + dz + 0.05), 0, 1); f = np.where(pas | (g <= 0), np.maximum(gl(0.35, 1.0, r) ** 1.3, 0), 0) * gl(3.0, 1.2, dz); f = np.where(pas, f, 0).astype(np.float32); del dz, r, d
    T0 = T0 & ~(M & (edt(T0, sampling=h) < GLOB * gf(f, 0.5)) & (f > 0.35)); T[ix] = T0; np.save(f"{m}/telo200f.npy", T); np.savez(f"{m}/foliji.npz", f=(f * 255).astype(np.uint8), o=o + h * np.array(a[::-1]), h=h); ura("vrezano")
    from PIL import Image; vr = []
    for Y in (E * 60 + 128, f * 255):
        k = np.argmax(g > 0.45, 1); q = (g > 0.45).any(1); zz, xx = np.indices(k.shape); vr.append(np.flipud(np.where(q, np.clip(Y[zz, k, xx], 0, 255), 0)))
    Image.fromarray(np.concatenate(vr, 1).astype(np.uint8)).save(f"{m}/foliji.png")
    G = gf(T0.astype(np.float32), 1.0); Image.fromarray((np.concatenate([ogled(G, h, 0, -1), ogled(G, h, 1, -1)], 1) * 255).astype(np.uint8)).save(f"{m}/foliji-3d.png")


if __name__ == "__main__": main(sys.argv[1])
