// Rešitve enačb na intervalih. Meje določimo iz zapisa funkcije, saj končno mnogo
// številskih vzorcev ne more izključiti luknje ali določiti obnašanja v neskončnosti.
import { exactPolyIn } from "./cas.js";
import { Q, exactRoots } from "../scan/algebra.js";
import { walk } from "./math.js";

const ZERO = { k: "num", v: 0 };
const unwrap = (n) => n.k === "grp" ? unwrap(n.a) : n;
const interval = (lo, hi) => ({ lo, loIn: Number.isFinite(lo), hi, hiIn: Number.isFinite(hi) });

// Oba operanda deljenja morata biti točno predstavljiva kot Number. Različni
// ulomki se ne smejo zliti v isto število; sicer te točne poti ne uporabimo.
function rationalEndpoint(q, byNum) {
  if (!Number.isSafeInteger(Number(q.n)) || !Number.isSafeInteger(Number(q.d))) throw new RangeError();
  const x = q.num();
  const prev = byNum.get(x);
  if (prev && !prev.eq(q)) throw new RangeError();
  byNum.set(x, q);
  return x;
}

function absolutePieces(terms, v, scope) {
  const signs = new Map();
  const ends = new Set();
  const byNum = new Map();
  for (const term of terms) walk(term, (node) => {
    if (node.k !== "call" || node.f !== "abs") return;
    if (signs.size >= 12) throw new RangeError();
    const cs = exactPolyIn(node.args[0], ZERO, scope, v);
    if (cs?.length !== 2) throw new RangeError();
    const [slope, intercept] = cs.map((c) => new Q(c.n, c.d));
    const at = rationalEndpoint(intercept.neg().div(slope), byNum);
    signs.set(node, { at, sign: slope.sign });
    ends.add(at);
  });
  if (!signs.size) return null;
  const branch = (n, lo) => {
    if (signs.has(n)) {
      const { at, sign } = signs.get(n);
      return (lo >= at ? sign : -sign) > 0 ? n.args[0] : { k: "neg", a: n.args[0] };
    }
    if (n.k === "grp" || n.k === "neg") return { ...n, a: branch(n.a, lo) };
    if (["+", "-", "*", "/", "^"].includes(n.k)) return { ...n, a: branch(n.a, lo), b: branch(n.b, lo) };
    return n;
  };
  const boundaries = [-Infinity, ...[...ends].sort((a, b) => a - b), Infinity];
  const solutions = [];
  for (let i = 1; i < boundaries.length; i++) {
    const [lo, hi] = [boundaries[i - 1], boundaries[i]];
    const [l, r] = terms.map((n) => branch(n, lo));
    const cs = exactPolyIn(l, r, scope, v);
    if (!cs) return null;
    if (cs.length === 1 && cs[0].n === 0n) solutions.push(interval(lo, hi));
    else {
      const roots = exactRoots(cs.map((c) => new Q(c.n, c.d)).reverse());
      if (!roots) return null;
      for (const root of roots) {
        const x = root.rational ? rationalEndpoint(root.u, byNum) : null;
        if (x === null) return null;
        if (lo <= x && x <= hi) solutions.push(interval(x, x));
      }
    }
  }
  const joined = [];
  for (const piece of solutions) {
    const prev = joined.at(-1);
    if (prev && prev.hi === piece.lo) Object.assign(prev, { hi: piece.hi, hiIn: piece.hiIn });
    else joined.push(piece);
  }
  // Nizi ohranijo točen ulomek tudi v JSON. Number je le številska koordinata.
  const exact = (x) => {
    const q = byNum.get(x);
    return q && !q.int ? { p: String(q.n), q: String(q.d) } : null;
  };
  if (joined.every((p) => p.lo === p.hi)) {
    const xf = joined.map((p) => exact(p.lo));
    return { kind: "solve", v, roots: joined.map((p) => p.lo), rex: joined.map(() => true), complex: [], ...(xf.some(Boolean) ? { xf } : {}) };
  }
  const intervals = joined.map((p) => {
    const loQ = exact(p.lo), hiQ = exact(p.hi);
    return { ...p, ...(loQ ? { loQ } : {}), ...(hiQ ? { hiQ } : {}) };
  });
  return { kind: "ineq", v, exactEndpoints: true, intervals };
}

// točno krajišče { p, q } (nizi) kot ulomek: -\frac{1}{3}
export const ulomekTex = (q) => `${q.p.startsWith("-") ? "-" : ""}\\frac{${q.p.replace(/^-/, "")}}{${q.q}}`;

export function exactPiecewiseEquation(terms, v, scope) {
  try {
    for (const [left, right] of [terms, [terms[1], terms[0]]]) {
      const a = unwrap(left);
      const b = unwrap(right);
      if (a.k !== "call" || a.args.length !== 1 || b.k !== "num") continue;
      const arg = unwrap(a.args[0]);
      const literal = !b.raw || String(b.v) === b.raw;
      if (!literal) continue;
      if (a.f === "exp" && b.v <= 0) return { kind: "solve", v, none: true, roots: [], complex: [] };
      if (a.f === "floor" && arg.k === "var" && arg.name === v && Number.isSafeInteger(b.v) && Number.isSafeInteger(b.v + 1)) {
        return { kind: "ineq", v, exactEndpoints: true, intervals: [{ lo: b.v, loIn: true, hi: b.v + 1, hiIn: false }] };
      }
    }
    return absolutePieces(terms, v, scope);
  } catch {
    return null;
  }
}

// rešitev tik ob luknji ali polu z dovolj mesti, da se ne izpiše kot točka, kjer F ni definirana (do 16: 2,0000000000000004)
export function minDecOf(F, roots) {
  let minDec = 0;
  for (const x of roots) {
    let k = 6;
    while (k < 17 && Math.abs(x) >= 1e-3 && !Number.isFinite(F(Number(x.toFixed(k))))) k++;
    if (k > 6) minDec = Math.max(minDec, k);
  }
  return minDec;
}
