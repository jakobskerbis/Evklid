// Celi del (floor, ceil, round, Int, frac) konstantnega izraza iz decimalnih števil točno, z ulomki BigInt, ne z
// zaokroženim double: floor(0,3/0,1) je 3 (0,3/0,1 = 2,9999999999999996), floor(3 − 10⁻¹⁶) je 2 (3 − 10⁻¹⁶ = 3 v
// double), ceil(0,1 + 0,2 − 0,3) je 0. Brez splošnega epsilona: izraz s spremenljivko, π, funkcijo ali necelim
// eksponentom vrne null in računa se kot prej (AUDIT-409).
const MEJA_BITOV = 4096;
const abs = (n) => (n < 0n ? -n : n);
const gcd = (a, b) => {
  a = abs(a);
  b = abs(b);
  while (b) [a, b] = [b, a % b];
  return a;
};
function ulomek(n, d) {
  if (d === 0n) return null;
  if (d < 0n) [n, d] = [-n, -d];
  const g = gcd(n, d) || 1n;
  [n, d] = [n / g, d / g];
  return n.toString(2).length + d.toString(2).length > MEJA_BITOV ? null : { n, d };
}
function izNiza(t) {
  const m = /^(\d+)(?:\.(\d*))?(?:e([+-]?\d+))?$/i.exec(String(t).replace(",", "."));
  if (!m) return null;
  const dec = m[2] || "";
  const e = Number(m[3] || 0) - dec.length;
  if (Math.abs(e) > 400) return null;
  const c = BigInt(m[1] + dec);
  return e >= 0 ? ulomek(c * 10n ** BigInt(e), 1n) : ulomek(c, 10n ** BigInt(-e));
}
function potenca(a, e) {
  if (e.d !== 1n || abs(e.n) > 1000n) return null;
  const k = abs(e.n);
  if (a.n === 0n) return e.n < 0n ? null : ulomek(k === 0n ? 1n : 0n, 1n);
  if ((a.n.toString(2).length + a.d.toString(2).length) * Number(k) > MEJA_BITOV) return null;
  return e.n < 0n ? ulomek(a.d ** k, a.n ** k) : ulomek(a.n ** k, a.d ** k);
}
const veljavna = (t) => t.split(/e/i)[0].replace(".", "").replace(/^0+/, "").length;
function vrednost(n) {
  switch (n?.k) {
    case "num":
      // brez vpisanega zapisa le do 15 veljavnih mest: shranjena spremenljivka 1/3 = 0,3333333333333333 ni točna tretjina
      return Number.isFinite(n.v) && n.v >= 0 && (n.raw || veljavna(String(n.v)) <= 15) ? izNiza(n.raw ?? String(n.v)) : null;
    case "grp":
      return vrednost(n.a);
    case "neg": {
      const a = vrednost(n.a);
      return a && { n: -a.n, d: a.d };
    }
    case "+":
    case "-":
    case "*":
    case "/":
    case "^": {
      const a = vrednost(n.a);
      const b = a && vrednost(n.b);
      if (!b) return null;
      if (n.k === "^") return potenca(a, b);
      if (n.k === "*") return ulomek(a.n * b.n, a.d * b.d);
      if (n.k === "/") return ulomek(a.n * b.d, a.d * b.n);
      return ulomek(a.n * b.d + (n.k === "+" ? 1n : -1n) * b.n * a.d, a.d * b.d);
    }
    default:
      return null;
  }
}
const navzdol = (q) => (q.n >= 0n ? q.n / q.d : -((-q.n + q.d - 1n) / q.d));
// ulomek → double: količnik s 64 biti, nato premik (Number(n)/Number(d) bi pri d > 10³⁰⁸ dal 0)
const vStevilo = (q) => {
  if (q.n === 0n) return 0;
  const k = 64 - (abs(q.n).toString(2).length - q.d.toString(2).length);
  const m = Number(k >= 0 ? (q.n << BigInt(k)) / q.d : q.n / (q.d << BigInt(-k)));
  return m * 2 ** -Math.trunc(k / 2) * 2 ** -(k - Math.trunc(k / 2));
};

/** f: floor, ceil, round, Int ali frac; arg: drevo argumenta. Točen rezultat (število) ali null. */
export function tocenCeliDel(f, arg) {
  const q = vrednost(arg);
  if (!q) return null;
  const fl = navzdol(q);
  const ce = -navzdol({ n: -q.n, d: q.d });
  const tr = q.n >= 0n ? fl : ce;
  if (f === "floor") return Number(fl);
  if (f === "ceil") return Number(ce) || 0;
  if (f === "round") return Number(navzdol({ n: 2n * q.n + q.d, d: 2n * q.d })) || 0; // kot Math.round: pol navzgor
  if (f === "Int") return Number(tr) || 0;
  if (f === "frac") {
    // tik pod 1 se zaokroži na 1, ki ni decimalni del: največje število pod 1
    const r = vStevilo({ n: q.n - tr * q.d, d: q.d });
    return Math.abs(r) >= 1 ? Math.sign(r) * (1 - 2 ** -53) : r;
  }
  return null;
}
