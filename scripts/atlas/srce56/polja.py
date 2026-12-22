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
    np.savez(izhod, pokrovi=np.array([pok[l] for l in range(7, 18)]), lab=lab, **polja)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
