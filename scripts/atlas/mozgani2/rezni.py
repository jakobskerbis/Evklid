"""Možgani 2, korak 3: verjetnosti režnjev iz 16 oseb (aparc+aseg v prostoru MNI, CC0) → reznji.npz: P[razred, z, y, x], 2 mm.
Razredi: 0 čelni, 1 temenski, 2 senčni, 3 zatilni, 4 limbični, 5 otok, 6 mali možgani, 7 deblo. Raba: python rezni.py <mapa>"""
import gzip, struct, sys, numpy as np
from scipy.ndimage import gaussian_filter as gf

SK = {0: (28, 27, 3, 18, 19, 20, 12, 14, 24, 17, 32), 1: (29, 8, 31, 22, 25), 2: (30, 15, 9, 1, 7, 34, 6, 33), 3: (11, 13, 5, 21), 4: (26, 2, 23, 10, 16), 5: (35,)}
IMENA = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok", "mali", "deblo"]


def beri(p):
    b = gzip.open(p).read(); nx, ny, nz = struct.unpack("<3h", b[42:48]); dt = struct.unpack("<h", b[70:72])[0]; A = np.array(struct.unpack("<12f", b[280:328])).reshape(3, 4); off = int(struct.unpack("<f", b[108:112])[0])
    return np.frombuffer(b[off:], {4: np.int16, 8: np.int32, 16: np.float32, 512: np.uint16}[dt], nx * ny * nz).reshape(nz, ny, nx).astype(int), A


if __name__ == "__main__":
    m = sys.argv[1]; P = None
    for i in range(1, 17):
        L, A = beri(f"{m}/aparc/s{i:02d}.nii.gz")
        if P is None: P = np.zeros((8, *L.shape), np.float32)
        for k, v in SK.items(): P[k] += np.isin(L, [1000 + q for q in v] + [2000 + q for q in v])
        P[6] += np.isin(L, (7, 8, 46, 47)); P[7] += L == 16; P[4] += np.isin(L, (17, 18, 53, 54)) * 0.5
    P /= 16; s = P.sum(0); Q = np.stack([gf(p, 1.0) + 0.05 * gf(p, 2.5) + 1e-3 * gf(p, 6.0) for p in P]); Q /= Q.sum(0) + 1e-9
    print(A, P.shape, P.max()); np.savez_compressed(f"{m}/reznji.npz", P=(Q * 255).astype(np.uint8), o=A[:, 3], h=A[1, 1], A=A)
