"""Primerjalno srce (Opus 5.6), korak 1: iz povprečnega CT-srca (Rodero 2021, CC BY 4.0) naredi polja razdalj sten in votlin.
Osi kot v glTF, v milimetrih: X = bolnikova leva, Y = gor, Z = naprej. Polje < 0 = znotraj."""
import sys, numpy as np, numba as nb
from scipy.ndimage import distance_transform_edt as edt, gaussian_filter as gf, label
from pathlib import Path

LO = np.array([-76.0, -62.0, -72.0]); K = 0.5; N = (290, 400, 280)  # mreža 0,5 mm


@nb.njit(cache=True)
def _tetra(P, T, L, lo, k, n, out):
    for t in range(len(T)):
        a = P[T[t, 0]]; M = np.empty((3, 3))
        for j in range(3):
            for i in range(3): M[i, j] = P[T[t, j + 1], i] - a[i]
        det = np.linalg.det(M)
        if abs(det) < 1e-9: continue
        Mi = np.linalg.inv(M)
        mn = np.empty(3, np.int64); mx = np.empty(3, np.int64)
        for i in range(3):
            v = (a[i], P[T[t, 1], i], P[T[t, 2], i], P[T[t, 3], i])
            mn[i] = max(0, int(np.ceil((min(v) - lo[i]) / k))); mx[i] = min(n[i] - 1, int(np.floor((max(v) - lo[i]) / k)))
        for x in range(mn[0], mx[0] + 1):
            for y in range(mn[1], mx[1] + 1):
                for z in range(mn[2], mx[2] + 1):
                    q0 = lo[0] + x * k - a[0]; q1 = lo[1] + y * k - a[1]; q2 = lo[2] + z * k - a[2]
                    b0 = Mi[0, 0] * q0 + Mi[0, 1] * q1 + Mi[0, 2] * q2
                    b1 = Mi[1, 0] * q0 + Mi[1, 1] * q1 + Mi[1, 2] * q2
                    b2 = Mi[2, 0] * q0 + Mi[2, 1] * q1 + Mi[2, 2] * q2
                    if b0 >= -1e-4 and b1 >= -1e-4 and b2 >= -1e-4 and b0 + b1 + b2 <= 1.0001: out[x, y, z] = L[t]


def sdf(m, s=1.6):
    return gf(((edt(~m) - edt(m)) * K).astype(np.float32), s)


def zozi(polja, pokrovi, ozina=0.22, podaljsek=0.06):
    """Povprečno CT-srce je v spodnji polovici okroglo: prekata se proti konici postopoma zožita in malo podaljšata. Nad zaklopkama ostane vse enako."""
    from scipy.ndimage import map_coordinates
    b0 = (pokrovi[0, :3] + pokrovi[1, :3]) / 2; m = np.argwhere(polja["fLV"] < 0)[::50] * K + LO; konica = m[np.linalg.norm(m - b0, axis=1).argmax()]; d = konica - b0; D = np.linalg.norm(d); d /= D
    g = [LO[c] + K * np.arange(N[c]) for c in range(3)]; Y, Z = np.meshgrid(g[1], g[2], indexing="ij"); izh = {k: v.copy() for k, v in polja.items()}
    for i, X in enumerate(g[0]):
        q = [X - b0[0], Y - b0[1], Z - b0[2]]; t = (q[0] * d[0] + q[1] * d[1] + q[2] * d[2]) / D; w = np.clip((t - 0.28) / 0.8, 0, 1); w = w * w * (3 - 2 * w); s = 1 - ozina * w; t0 = t - podaljsek * w * np.clip(t, 0, 1.2)
        idx = [((b0[c] + d[c] * t0 * D + (q[c] - d[c] * t * D) / s) - LO[c]) / K for c in range(3)]; je = t > 0.27
        for k, v in polja.items(): izh[k][i][je] = map_coordinates(v, [a[je] for a in idx], order=1, mode="nearest") * s[je]
    return izh


def main(vhod, izhod):
    d = np.load(vhod); P = d["P"].astype(np.float64); P = np.c_[P[:, 0], P[:, 2], -P[:, 1]]
    lab = np.zeros(N, np.uint8)
    _tetra(P, d["T"].astype(np.int64), d["L"].astype(np.uint8), LO, K, np.array(N), lab)
    # votline: komponente praznega prostora, zaprte s pokrovi zaklopk in ustij
    c, n = label(lab == 0); vel = np.bincount(c.ravel()); vel[0] = 0
    red = np.argsort(-vel)[:6]; votl = {}
    cen = d["P"]
    def okoli(i):  # katera stena obdaja votlino
        m = c == i; sosed = np.zeros_like(m); sosed[1:] |= m[:-1]; sosed[:-1] |= m[1:]
        return np.bincount(lab[sosed & (lab > 0)], minlength=25)
    for i in red[1:]:
        if vel[i] < 100000: continue
        o = okoli(i); ime = {1: "LV", 2: "RV", 3: "LA", 4: "RA"}[int(np.argmax(o[:5]))]; votl[ime] = c == i
        print(ime, vel[i] * K**3 / 1000, "ml")
    polja = {}
    for ime, l in [("LV", 1), ("RV", 2), ("LA", 3), ("RA", 4)]:
        polja["c" + ime] = sdf(votl[ime]); polja["f" + ime] = sdf((lab == l) | votl[ime])
    polja["Ao"] = sdf(lab == 5); polja["PA"] = sdf(lab == 6)
    # pokrovi (7 mitralna, 8 trikuspidalna, 9 aortna, 10 pljučna, 11 uho, 12–15 pljučne vene, 16 SVC, 17 IVC): središče, normala, obod
    T = d["T"]; L = d["L"]; pok = {}
    ct = P[T].mean(1)
    for l in range(7, 18):
        q = ct[L == l]; m = q.mean(0); u, s, v = np.linalg.svd(q - m, full_matrices=False)
        r = np.linalg.norm((q - m) @ v[:2].T, axis=1)
        pok[l] = np.r_[m, v[2], np.percentile(r, 97)]; print(l, m.round(1), "n", v[2].round(2), "r", round(float(np.percentile(r, 97)), 1), "deb", s[2] / len(q) ** .5 * 3.4)
        polja[f"P{l}"] = q.astype(np.float32)
    pokrovi = np.array([pok[l] for l in range(7, 18)]); m = ["cLV", "fLV", "cRV", "fRV", "cLA", "fLA", "cRA", "fRA"]; polja.update(zozi({k: polja[k] for k in m}, pokrovi))
    np.savez(izhod, pokrovi=pokrovi, lab=lab, **polja)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
