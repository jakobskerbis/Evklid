"""Jetra 56, preverba dreves: vsaka cev je povezana s svojim deblom, jetrne vene se v prerezu ne zadenejo v portalno triado, drevesa celote ne
izstopijo iz jeter. Raba: python preveri.py <mapa> (izhod 1 ob napaki)."""
import sys, pickle, numpy as np
from scipy.spatial import cKDTree
from orodja import *
from telo import GB, noter, VCI, RVCI
from drevo import KRIZ, KRIZ_S  # tu portalna veja namenoma zdrsne pod desno jetrno veno

ZUN = {"p": ["PV"], "a": ["AH", "RHA", "ACIST", "ACIST_P"], "z": ["CBD", "CIST"], "v": []}


def main(m):
    X = pickle.load(open(f"{m}/drevo.pkl", "rb")); S = np.load(f"{m}/telo.npz")["S"]; slabo = 0; vci = krivulja(noter(VCI), RVCI, 1.0)[0]
    for v in "pc":
        for t in "pvaz":
            K = [X["zun"][z] for z in ZUN[t]] + [(q[0], q[1]) for q in X[v][t].values() if v == "p" or q[1].max() >= .75]; vez = np.array([(i == 0 and t != "v") or (t == "v" and np.linalg.norm(k[0][0] - vci, axis=1).min() < 15) for i, k in enumerate(K)])
            while True:
                P = np.vstack([k[0] for k, b in zip(K, vez) if b]); R = np.concatenate([k[1] for k, b in zip(K, vez) if b]); T = cKDTree(P); nov = []
                for i in np.flatnonzero(~vez):
                    q = np.vstack([K[i][0][:6], K[i][0][-4:]]); d, j = T.query(q)
                    if (d < R[j] + .6).any(): nov.append(i)
                if not nov: break
                vez[nov] = True
            nep = [np.round(K[i][0][0], 1).tolist() for i in np.flatnonzero(~vez)]; izv = 0
            if v == "c": izv = sum(int((GB.vz(S, q[0]) + q[1] > 0)[np.linalg.norm(q[0] - [-4, 2, 0], axis=1) > 30].sum()) for q in X[v][t].values() if q[1].max() >= .75 and t != "v")
            print(f"{v} {t}: cevi {len(K)}, nepovezanih {len(nep)} {nep[:4]}, točk iz jeter {izv}"); slabo += len(nep) + izv
    V = np.vstack([q[0] for q in X["p"]["v"].values()]); r = np.concatenate([q[1] for q in X["p"]["v"].values()]); T = cKDTree(V); n = 0; kje = []
    for t in "paz":
        for q in X["p"][t].values(): d, j = T.query(q[0]); b = (d < (q[1] + r[j]) * .92) & (q[0][:, 2] > -q[1]) & (np.linalg.norm(q[0][:, :2] - KRIZ, axis=1) > 6) & (np.linalg.norm(q[0][:, :2] - KRIZ_S, axis=1) > 12); n += int(b.sum()); kje += [(t, *np.round(x, 1).tolist()) for x in q[0][b]]
    print("dotiki jetrnih ven s triado na rezni ploskvi:", n, kje[:6]); return slabo + n


if __name__ == "__main__": sys.exit(1 if main(sys.argv[1]) else 0)
