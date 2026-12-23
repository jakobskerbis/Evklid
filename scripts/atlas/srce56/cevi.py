"""Mreža cevi vzdolž poti (vzporedni prenos okvira, zaobljena konca) za venčne žile in tetive."""
import numpy as np
from scipy.ndimage import gaussian_filter1d as g1


def redci(P, r, tol, najv=6.0):
    """Izloči točke, kjer je pot skoraj ravna (Douglas-Peucker z omejeno dolžino odseka)."""
    P = np.asarray(P); n = len(P); obd = np.zeros(n, bool); obd[[0, -1]] = True; sk = [(0, n - 1)]; s = np.r_[0, np.cumsum(np.linalg.norm(np.diff(P, axis=0), axis=1))]
    while sk:
        a, b = sk.pop()
        if b - a < 2: continue
        d = P[b] - P[a]; L = np.linalg.norm(d) + 1e-9; q = P[a + 1 : b] - P[a]; h = np.linalg.norm(q - np.outer(q @ d / L, d / L), axis=1) + np.abs(np.interp(s[a + 1 : b], [s[a], s[b]], [r[a], r[b]]) - r[a + 1 : b]); i = int(h.argmax())
        if h[i] > tol or s[b] - s[a] > najv: i = i if h[i] > tol else (b - a) // 2 - 1; m = a + 1 + i; obd[m] = True; sk += [(a, m), (m, b)]
    return P[obd], np.asarray(r)[obd]


def cev_mreza(P, r, strani, zapri=(True, True)):
    P = np.asarray(P, float); r = np.asarray(r, float); T = np.gradient(P, axis=0); T /= np.linalg.norm(T, axis=1, keepdims=True) + 1e-9
    u = np.cross(T[0], [0.3, 0.9, 0.2]); u /= np.linalg.norm(u); U = [u]
    for t in T[1:]: u = U[-1] - t * (U[-1] @ t); U.append(u / (np.linalg.norm(u) + 1e-9))
    U = np.array(U); W = np.cross(T, U); f = np.linspace(0, 2 * np.pi, strani, endpoint=False); n = len(P)
    V = (P[:, None] + (np.cos(f)[None, :, None] * U[:, None] + np.sin(f)[None, :, None] * W[:, None]) * r[:, None, None]).reshape(-1, 3)
    i, j = np.meshgrid(np.arange(n - 1), np.arange(strani), indexing="ij"); a = (i * strani + j).ravel(); b = (i * strani + (j + 1) % strani).ravel()
    F = [np.c_[a, b, b + strani], np.c_[a, b + strani, a + strani]]; k = len(V); kon = []; j = np.arange(strani)
    if zapri[0]: kon.append(P[0] - T[0] * r[0] * 0.7); F.append(np.c_[np.full(strani, k), (j + 1) % strani, j]); k += 1
    if zapri[1]: kon.append(P[-1] + T[-1] * r[-1] * 0.7); z = (n - 1) * strani; F.append(np.c_[np.full(strani, k), z + j, z + (j + 1) % strani])
    return np.vstack([V] + ([np.array(kon)] if kon else [])), np.concatenate(F)


def zdruzi(sez):
    V, F, k = [], [], 0
    for v, f in sez: V.append(v); F.append(f + k); k += len(v)
    return np.vstack(V), np.vstack(F)
