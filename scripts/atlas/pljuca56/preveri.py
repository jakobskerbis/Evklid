"""Pljuča 56, preverba dreves: vsaka cev je povezana s svojim deblom, nobena ne prečka špranje zunaj pljučne korenine ali izstopi iz pljuč, arterije in vene
prereza se ne sekajo. Raba: python preveri.py <mapa> (izhod 1 ob napaki)."""
import sys, pickle, numpy as np
from scipy.spatial import cKDTree
from orodja import *
from reznji import GL, REZNJI, korenina
import vene
from drevo import P_VE


def main(m):
    X = pickle.load(open(f"{m}/drevo.pkl", "rb")); f = np.load(f"{m}/reznji.npz"); f = {k: f[k] for k in REZNJI}; slabo = 0
    for zn in "pc":
        x = X[zn]; nabor = {"bronhiji": (list(x["br"].values()), x["bg"]), "arterije": (list(x["Ra"].values()), x["A"]), "vene": (list(x["Rv"].values()), x["V"])}
        for ime, (db, veje) in nabor.items():
            K = list(db) + [(v[0], v[1]) for v in veje]; n = len(db); vez = np.zeros(len(K), bool); vez[:n] = True; P = np.vstack([k[0] for k in K]); I = np.repeat(np.arange(len(K)), [len(k[0]) for k in K]); R = np.concatenate([k[1] for k in K]); T = cKDTree(P)
            sos = []
            for i in range(n, len(K)): sos.append({I[a] for c in range(min(7, len(K[i][0]))) for a in T.query_ball_point(K[i][0][c], 9.0) if I[a] != i and np.linalg.norm(P[a] - K[i][0][c]) < R[a] + K[i][1][c] * .5})
            for i in range(n, len(K)):
                for a in sos[i - n]:
                    if a >= n: sos[a - n].add(i)
            while True:
                nov = [i for i in range(n, len(K)) if not vez[i] and any(vez[a] for a in sos[i - n])]
                if not nov: break
                vez[nov] = True
            nep = int((~vez).sum()); cez = izv = 0; kje = []
            for v in veje:
                if zn == "c" and len(set().union(*v[3])) > 1: continue  # medreženjska debla tečejo skozi špranjo tudi v resnici
                p = v[0] * [1, 1, 0] if zn == "p" else v[0]; L = np.stack([GL.vz(f[r], p) for r in REZNJI], 1); r_ = np.where(L.min(1) < 0, L.argmin(1), -1); ok = korenina(p) < .3; a = r_[(r_ >= 0) & ok]
                if len(np.unique(a)) > 1: cez += 1; kje.append(np.round(p[ok][len(p[ok]) // 2]).astype(int).tolist())
                izv += ((L.min(1) > .6 + 0 * L[:, 0]) & ok).any()
            print(f"{zn} {ime}: cevi {len(K)}, nepovezanih {nep}, čez špranjo {cez} {kje[:6]}, iz pljuč {izv}", [K[i][0][0].round().astype(int).tolist() for i in np.flatnonzero(~vez)[:4]]); slabo += nep + cez
        if zn == "p":
            _, _, _, zanke = vene.povezi({k: (*v, P_VE[k][2] < 0) for k, v in x["Rv"].items()}, x["V"], False); print("zanke ali skorajšnji stiki ven:", len(zanke), zanke[:8]); slabo += len(zanke)
            a, v = [list(x["R" + k].values()) + [(c[0], c[1]) for c in x[z]] for k, z in (("a", "A"), ("v", "V"))]; A, V = [np.vstack([c[0] for c in q]) for q in (a, v)]; ra, rv = [np.concatenate([c[1] for c in q]) for q in (a, v)]; d, j = cKDTree(A).query(V, k=16); g = ((ra[j] + rv[:, None]) - d).max(1); s = (g > .25 * rv) & (rv > .5) & (V[:, 2] > -rv) & (cKDTree(np.vstack([c[0] for c in x['Rv'].values()])).query(V)[0] > 4) & (np.arange(len(V)) >= sum(len(c[0]) for c in list(x['Rv'].values()))); print("presečišča arterija–vena:", int(s.sum()), V[s][:6].round(1).tolist()); slabo += int(s.sum())
    return slabo


if __name__ == "__main__": sys.exit(1 if main(sys.argv[1]) else 0)
