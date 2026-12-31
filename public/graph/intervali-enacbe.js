// Rešitve enačb na intervalih. Meje določimo iz zapisa funkcije, saj končno mnogo
// številskih vzorcev ne more izključiti luknje ali določiti obnašanja v neskončnosti.
import { exactPolyIn } from "./cas.js";
import { Q, exactRoots } from "../scan/algebra.js";
import { walk } from "./math.js";
import { jeNicla } from "./prave-nicle.js";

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

function absolutePieces(terms, v, scope, op = "=") {
  const signs = new Map();
  const ends = new Set();
  const byNum = new Map();
  for (const term of terms) walk(term, (node) => {
    // max(u; w), min(u; w): prelom, kjer je u − w = 0 (max(x; 0) = 0 velja za vse x ≤ 0; AUDIT-322)
    const mm = (node.f === "max" || node.f === "min") && node.args?.length === 2;
    if (node.k !== "call" || !(node.f === "abs" || mm)) return;
    if (signs.size >= 12) throw new RangeError();
    const cs = exactPolyIn(node.args[0], mm ? node.args[1] : ZERO, scope, v);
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
      const vecji = (lo >= at ? sign : -sign) > 0; // abs: argument ≥ 0; max/min: u ≥ w
      if (n.f === "max") return { k: "grp", a: vecji ? n.args[0] : n.args[1] };
      if (n.f === "min") return { k: "grp", a: vecji ? n.args[1] : n.args[0] };
      return vecji ? n.args[0] : { k: "neg", a: n.args[0] };
    }
    if (n.k === "grp" || n.k === "neg") return { ...n, a: branch(n.a, lo) };
    if (["+", "-", "*", "/", "^"].includes(n.k)) return { ...n, a: branch(n.a, lo), b: branch(n.b, lo) };
    return n;
  };
  const boundaries = [-Infinity, ...[...ends].sort((a, b) => a - b), Infinity];
  const holds = (c) => ({ "=": c === 0, "<": c < 0, "<=": c <= 0, ">": c > 0, ">=": c >= 0 })[op];
  const solutions = [];
  for (let i = 1; i < boundaries.length; i++) {
    const [lo, hi] = [boundaries[i - 1], boundaries[i]];
    const [l, r] = terms.map((n) => branch(n, lo));
    const cs = exactPolyIn(l, r, scope, v);
    if (!cs) return null;
    const p = cs.map((c) => new Q(c.n, c.d));
    const at = (x) => p.reduce((s, c) => s.mul(x).add(c), new Q(0n)).sign; // p padajoče, Horner
    if (p.every((c) => c.n === 0n)) {
      if (holds(0)) solutions.push(interval(lo, hi));
      continue;
    }
    const roots = exactRoots([...p].reverse());
    if (!roots) return null;
    const inside = [];
    for (const root of roots) {
      const x = root.rational ? rationalEndpoint(root.u, byNum) : null;
      if (x === null) return null;
      if (lo <= x && x <= hi) inside.push(x);
    }
    if (op === "=") {
      for (const x of inside) solutions.push(interval(x, x));
      continue;
    }
    // neenačba: predznak p je stalen med zaporednimi ničlami; preizkusimo ga v točni vmesni točki
    const cuts = [lo, ...inside.filter((x) => lo < x && x < hi), hi];
    const qOf = (x) => byNum.get(x) ?? new Q(BigInt(x));
    for (let k = 1; k < cuts.length; k++) {
      const [a, b] = [cuts[k - 1], cuts[k]];
      const mid = a === -Infinity && b === Infinity ? new Q(0n) : a === -Infinity ? qOf(b).sub(new Q(1n)) : b === Infinity ? qOf(a).add(new Q(1n)) : qOf(a).add(qOf(b)).div(new Q(2n));
      if (holds(at(mid))) solutions.push({ lo: a, loIn: false, hi: b, hiIn: false });
      if (b !== hi && holds(at(qOf(b)))) solutions.push(interval(b, b));
    }
    if (Number.isFinite(hi) && holds(at(qOf(hi)))) solutions.push(interval(hi, hi)); // prelom: p je zvezna, vrednost iz tega kosa
  }
  // po levem krajišču, točka pred intervalom z istim začetkom; zlijemo, kar se prekriva ali dotika v vključeni točki
  solutions.sort((x, y) => x.lo - y.lo || (y.lo === y.hi) - (x.lo === x.hi));
  const joined = [];
  for (const piece of solutions) {
    const prev = joined.at(-1);
    if (!prev || piece.lo > prev.hi || (piece.lo === prev.hi && !prev.hiIn && !piece.loIn)) joined.push({ ...piece });
    else if (piece.hi > prev.hi) Object.assign(prev, { hi: piece.hi, hiIn: piece.hiIn });
    else if (piece.hi === prev.hi) prev.hiIn ||= piece.hiIn;
  }
  // Nizi ohranijo točen ulomek tudi v JSON. Number je le številska koordinata.
  const exact = (x) => {
    const q = byNum.get(x);
    return q && !q.int ? { p: String(q.n), q: String(q.d) } : null;
  };
  if (op === "=" && joined.every((p) => p.lo === p.hi)) {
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

export function exactPiecewiseEquation(terms, v, scope, op = "=") {
  try {
    if (op !== "=") return ["<", "<=", ">", ">="].includes(op) ? absolutePieces(terms, v, scope, op) : null; // neenačba z |…| (AUDIT-254); ≠ in drugo: splošna pot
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

// rešitev tik ob luknji ali polu z dovolj mesti, da se ne izpiše kot točka, kjer F ni definirana (do 16: 2,0000000000000004),
// ali kot celo število, ki ni rešitev (acos x = 0,00001: 0,99999999995, ne »≈ 1«; AUDIT-301)
export function minDecOf(F, roots) {
  let minDec = 0;
  const slabo = (x, s) => !Number.isFinite(F(s)) || (Number.isInteger(s) && s !== x && !jeNicla(F, s));
  for (const x of roots) {
    let k = 6;
    let celo = false; // zaokroženo na celo število: še eno mesto, da zadnje ni odrezano (0,99999999995, ne 0,9999999999)
    for (; k < 17 && Math.abs(x) >= 1e-3 && slabo(x, Number(x.toFixed(k))); k++) celo ||= Number.isInteger(Number(x.toFixed(k))) && Number.isFinite(F(Number(x.toFixed(k))));
    if (Math.abs(x) < 1e-3 && x !== 0 && slabo(x, 0)) k = 7; // √x = 0,00001: 10⁻¹⁰, ne »≈ 0«
    if (k > 6) minDec = Math.max(minDec, celo ? Math.min(17, k + 1) : k);
  }
  return minDec;
}

// presek dveh seznamov intervalov { lo, loIn, hi, hiIn, loQ?, hiQ? } (urejenih, disjunktnih)
function presek(A, B) {
  const out = [];
  for (const a of A)
    for (const b of B) {
      const [L, lIn] = a.lo > b.lo ? [a, a.loIn] : b.lo > a.lo ? [b, b.loIn] : [a, a.loIn && b.loIn];
      const [H, hIn] = a.hi < b.hi ? [a, a.hiIn] : b.hi < a.hi ? [b, b.hiIn] : [a, a.hiIn && b.hiIn];
      if (L.lo > H.hi || (L.lo === H.hi && !(lIn && hIn))) continue;
      out.push({ lo: L.lo, loIn: lIn, hi: H.hi, hiIn: hIn, ...(L.loQ ? { loQ: L.loQ } : {}), ...(H.hiQ ? { hiQ: H.hiQ } : {}) });
    }
  return out.sort((x, y) => x.lo - y.lo);
}

// komplement urejenega seznama intervalov na ℝ
function komplement(I) {
  const out = [];
  let lo = -Infinity, loIn = false, loQ = null;
  for (const p of I) {
    if (p.lo > lo || (p.lo === lo && !p.loIn && loIn)) out.push({ lo, loIn, hi: p.lo, hiIn: !p.loIn, ...(loQ ? { loQ } : {}), ...(p.loQ ? { hiQ: p.loQ } : {}) });
    [lo, loIn, loQ] = [p.hi, !p.hiIn, p.hiQ ?? null];
  }
  if (lo < Infinity) out.push({ lo, loIn, hi: Infinity, hiIn: false, ...(loQ ? { loQ } : {}) });
  return out.filter((p) => p.lo < p.hi || (p.loIn && p.hiIn));
}

/**
 * Dvojna neenačba z |…| (a ≤ f ≤ b) kot presek dveh točnih enojnih in f ≠ c kot komplement točne rešitve f = c,
 * kadar je ta interval (ravni del vsote): 0 ≤ |3x−1| + |3x+1| ≤ 2 je [−1/3; 1/3], ne [−0,33; 0,33] (AUDIT-301).
 * Vrne rezultat kot exactPiecewiseEquation ali null (splošna pot).
 */
export function exactCompound(terms, ops, v, scope) {
  if (ops.length === 1 && (ops[0] === "!=" || ops[0] === "≠")) {
    const eq = exactPiecewiseEquation(terms, v, scope);
    return eq?.kind === "ineq" && eq.exactEndpoints ? { kind: "ineq", v, exactEndpoints: true, intervals: komplement(eq.intervals) } : null;
  }
  if (ops.length !== 2) return null;
  const a = exactPiecewiseEquation(terms.slice(0, 2), v, scope, ops[0]);
  const b = a?.kind === "ineq" && exactPiecewiseEquation(terms.slice(1), v, scope, ops[1]);
  return b?.kind === "ineq" ? { kind: "ineq", v, exactEndpoints: true, intervals: presek(a.intervals, b.intervals) } : null;
}
