"""Možgani 2: čiščenje mreže po razrezih po ničlah polj (kratki robovi, ploščati trikotniki) in preverba pred slikanjem.
Pragovi so vezani na zrno GLB (≈ 0,0028 mm): kar je tanjše, se ob zapisu zlije v črto in ga preveri-mreze.mjs šteje za izrojeno."""
import numpy as np


def _robovi(F):
    E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; return np.unique(np.sort(E, 1), axis=0)


def strni(X, F, rob, prag=0.10, sledi=False):
    """Strne robove, krajše od praga (mm), če stik ostane ploskev (pogoj skupnih sosedov). rob: maska oglišč na robu reza."""
    F = F.copy(); skupaj = 0; ix = np.arange(len(F))
    for _ in range(4):
        E = _robovi(F); d = np.linalg.norm(X[E[:, 0], :3] - X[E[:, 1], :3], axis=1); K = E[d < prag]
        if not len(K): break
        K = K[np.argsort(d[d < prag])]; nad = {}; sos = {}; aktivna = np.unique(K)
        fi = np.isin(F, aktivna).any(1)
        for f in F[fi]:
            for i in range(3): nad.setdefault(int(f[i]), []).append(tuple(int(v) for v in f))
        zap = set(); mape = {}
        for a, b in K.tolist():
            if a in zap or b in zap: continue
            if rob[a] and not rob[b]: a, b = b, a  # ostane b
            na = {v for f in nad.get(a, ()) for v in f} - {a}; nb_ = {v for f in nad.get(b, ()) for v in f} - {b}
            if rob[a] and rob[b] and len(na & nb_) != 2: continue
            if len(na & nb_) != 2: continue
            # noben trikotnik se ne sme obrniti
            ok = True
            for f in nad[a]:
                if b in f: continue
                P = X[list(f), :3]; n0 = np.cross(P[1] - P[0], P[2] - P[0]); Q = P.copy(); Q[f.index(a)] = X[b, :3]; n1 = np.cross(Q[1] - Q[0], Q[2] - Q[0])
                if n0 @ n1 <= 0.2 * np.linalg.norm(n0) * np.linalg.norm(n1) and np.linalg.norm(n0) > 1e-4: ok = False; break
            if not ok: continue
            mape[a] = b; zap |= na | nb_ | {a, b}
        if not mape: break
        m = np.arange(len(X)); m[list(mape)] = list(mape.values()); F = m[F]; q = (F[:, 0] != F[:, 1]) & (F[:, 1] != F[:, 2]) & (F[:, 0] != F[:, 2]); F, ix = F[q], ix[q]; skupaj += len(mape)
    return (np.c_[F, ix] if sledi else F), skupaj


def napni(X, F, prag=0.025, premik=0.035, krogov=12):
    """Ploščatemu trikotniku (višina pod pragom) odmakne oglišče nasproti najdaljšega roba; oglišče je skupno, zato razpoke ni."""
    X = X.copy(); n = 0
    for k in range(krogov):
        P = X[F, :3]; L = np.stack([np.linalg.norm(P[:, (j + 2) % 3] - P[:, (j + 1) % 3], axis=1) for j in range(3)], 1); A = np.linalg.norm(np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0]), axis=1); i = np.flatnonzero(A / np.maximum(L.max(1), 1e-9) < prag)
        if not len(i): break
        j = L[i].argmax(1); v = F[i, j]; a, b = X[F[i, (j + 1) % 3], :3], X[F[i, (j + 2) % 3], :3]; w = b - a; w /= np.linalg.norm(w, axis=1, keepdims=True) + 1e-12; q = X[v, :3] - a; q -= (q * w).sum(1, keepdims=True) * w; l = np.linalg.norm(q, axis=1, keepdims=True); nak = np.cross(w, np.random.default_rng(k).normal(size=w.shape)); nak /= np.linalg.norm(nak, axis=1, keepdims=True); s = np.where(l > 1e-4, q / np.maximum(l, 1e-9), nak); u, k1 = np.unique(v, return_index=True); X[u, :3] += premik * s[k1]; n += len(u)
    return X, n, len(i)


def odprti(F):
    """Usmerjeni robovi brez para (obod dela)."""
    E = np.r_[F[:, [0, 1]], F[:, [1, 2]], F[:, [2, 0]]]; k = E[:, 0] * 10**8 + E[:, 1]; r = E[:, 1] * 10**8 + E[:, 0]; return E[~np.isin(k, r)]


def porocilo(K, r):
    """Kot preveri-mreze/preveri-sive: izrojeni trikotniki po kvantizaciji in goli robovi v obeh pogledih. K: kosi z V, F, tk; r: polmer kvantizacije (mm)."""
    Q = [np.round(k["V"] / r * 32767).astype(np.int64) for k in K]; u, inv = np.unique(np.vstack(Q), axis=0, return_inverse=True); inv = inv.ravel(); o = np.cumsum([0] + [len(q) for q in Q]); F = [inv[o[i] + k["F"]] for i, k in enumerate(K)]; izr = [int(((lambda P: np.linalg.norm(np.cross(P[:, 1] - P[:, 0], P[:, 2] - P[:, 0]).astype(float), axis=1) < 0.5)(u[f])).sum()) for f in F]; goli = []
    for vid in ((0, 2), (0, 1)):
        E = np.vstack([np.r_[F[i][:, [0, 1]], F[i][:, [1, 2]], F[i][:, [2, 0]]] for i in vid]); E = E[E[:, 0] != E[:, 1]]; _, n = np.unique(np.sort(E, 1), axis=0, return_counts=True); goli.append(int((n == 1).sum()))
    kr = lambda k: np.cross(k["V"][k["F"][:, 1]] - k["V"][k["F"][:, 0]], k["V"][k["F"][:, 2]] - k["V"][k["F"][:, 0]]); print("preverba: izrojeni", izr, "goli robovi (prerez, celota)", goli, "obrnjeni na rezu", int((kr(K[2])[:, 0] < 0).sum()), flush=True)


def _sekanja(P, rob, okoli=None):
    """Pari robov, ki se v ravnini (y, z) sekajo ali se dotikajo; okoli: samo robovi ob teh točkah."""
    from scipy.spatial import cKDTree
    A, B = P[rob[:, 0]], P[rob[:, 1]]; M = (A + B) / 2; r = np.linalg.norm(A - B, axis=1); ix = np.arange(len(rob))
    if okoli is not None: ix = np.flatnonzero(cKDTree(okoli).query(M)[0] < 2.5)
    pr = cKDTree(M[ix]).query_pairs(max(float(r[ix].max()), 0.1), output_type="ndarray") if len(ix) > 1 else np.zeros((0, 2), int); i, j = ix[pr[:, 0]], ix[pr[:, 1]]
    q = ~(rob[i][:, :, None] == rob[j][:, None, :]).any((1, 2)); i, j = i[q], j[q]; kr = lambda p, q, r: (q[:, 0] - p[:, 0]) * (r[:, 1] - p[:, 1]) - (q[:, 1] - p[:, 1]) * (r[:, 0] - p[:, 0])
    s = (kr(A[i], B[i], A[j]) * kr(A[i], B[i], B[j]) <= 0) & (kr(A[j], B[j], A[i]) * kr(A[j], B[j], B[i]) <= 0); return np.c_[i, j][s]


def odpleti(X, rob, sr):
    """Kjer površina telesa skoraj leži v ploskvi reza, se robni krivulji poenostavljene mreže sekata: oglišča ob križanju se
    odmaknejo po ploskvi reza navznoter ali navzven, dokler se rob spet ne sklene brez križanj (največ 0,6 mm)."""
    X = X.copy(); n0 = None
    for _ in range(12):
        P = X[:, 1:3]; S = _sekanja(P, rob); n0 = len(S) if n0 is None else n0
        if not len(S): break
        T = np.zeros((len(X), 2)); d = P[rob[:, 1]] - P[rob[:, 0]]; d /= np.linalg.norm(d, axis=1, keepdims=True) + 1e-9; np.add.at(T, rob[:, 0], d); np.add.at(T, rob[:, 1], d); N = np.c_[-T[:, 1], T[:, 0]]; N /= np.linalg.norm(N, axis=1, keepdims=True) + 1e-9
        for i, j in S:
            v = np.unique(rob[[i, j]]); c = P[v].mean(0, keepdims=True); naj = (len(_sekanja(P, rob, c)), None)
            for k in (0.08, -0.08, 0.16, -0.16, 0.3, -0.3, 0.45, -0.45, 0.6, -0.6):
                for w in (v, rob[i], rob[j]):
                    Q = P.copy(); Q[w] += k * N[w]; m = len(_sekanja(Q, rob, c))
                    if m < naj[0]: naj = (m, Q)
                if naj[0] == 0: break
            if naj[1] is not None: P = naj[1]
        X[:, 1:3] = P; u = np.unique(rob); X[u, 0] = sr(X[u, 1], X[u, 2])
    return X, n0, len(S)
