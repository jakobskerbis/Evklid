// MAT-01 (17. 12. 2026): potenca z negativno osnovo v ℝ. Konstanten eksponent (brez spremenljivk) se prebere točno kot
// okrajšan ulomek p/q (BigInt), ne iz plavajoče vejice: (−1)^(1/10¹³) ni definirano (q sod), (−1)^(1/17) = −1,
// (−1)^(333333333333/10¹²) in (−1)^(1/3 + 10⁻¹⁵) nista definirana, (−8)^(1/3) = −2, (−1)^(10²⁰ + 1) = −1.
// Pri spremenljivem ali iracionalnem eksponentu ostane dosedanja pot (pow v math.js).
const MEJA = 2000; // največ števk števca in imenovalca; večji ulomki niso točni (brez sodbe o predznaku)

const abs = (a) => (a < 0n ? -a : a);
function gcd(a, b) {
  a = abs(a);
  b = abs(b);
  while (b) [a, b] = [b, a % b];
  return a;
}
function ulomek(p, q) {
  if (q === 0n) return null;
  if (q < 0n) [p, q] = [-p, -q];
  const g = gcd(p, q) || 1n;
  p /= g;
  q /= g;
  return String(abs(p)).length > MEJA || String(q).length > MEJA ? null : { p, q };
}

// »0.35«, »1e+21«, »166381621938133156« → p/q
function izBesedila(txt) {
  const m = /^([+-]?)(\d*)(?:\.(\d*))?(?:e([+-]?\d+))?$/i.exec(String(txt).trim());
  if (!m || !(m[2] || m[3])) return null;
  const [, z, i = "", f = "", e = "0"] = m;
  const ex = Number(e);
  if (Math.abs(ex) > MEJA) return null;
  let p = BigInt(i + f || "0");
  let q = 10n ** BigInt(f.length);
  if (ex > 0) p *= 10n ** BigInt(ex);
  else q *= 10n ** BigInt(-ex);
  return ulomek(z === "-" ? -p : p, q);
}

const ops = {
  "+": (a, b) => ulomek(a.p * b.q + b.p * a.q, a.q * b.q),
  "-": (a, b) => ulomek(a.p * b.q - b.p * a.q, a.q * b.q),
  "*": (a, b) => ulomek(a.p * b.p, a.q * b.q),
  "/": (a, b) => (b.p === 0n ? null : ulomek(a.p * b.q, a.q * b.p)),
};

// Točna racionalna vrednost konstantnega izraza (števila, + − · /, cel eksponent, %) ali null.
export function tocenUlomek(n) {
  switch (n?.k) {
    case "num":
      // izračunan double (npr. N(b.v − 1) v simplify, vstavljena spremenljivka): več kot 15 števk ni vpisano → stara pot
      if (!n.raw && String(n.v).replace(/e.*$|^-|\./g, "").replace(/^0+/, "").length > 15) return null;
      return Number.isFinite(n.v) ? izBesedila(n.raw ?? String(n.v)) : null;
    case "grp":
      return tocenUlomek(n.a);
    case "neg": {
      const a = tocenUlomek(n.a);
      return a && { p: -a.p, q: a.q };
    }
    case "pct": {
      const a = tocenUlomek(n.a);
      return a && ulomek(a.p, a.q * 100n);
    }
    case "+":
    case "-":
    case "*":
    case "/": {
      const a = tocenUlomek(n.a);
      const b = a && tocenUlomek(n.b);
      return b ? ops[n.k](a, b) : null;
    }
    case "^": {
      const a = tocenUlomek(n.a);
      const e = a && tocenUlomek(n.b);
      if (!e || e.q !== 1n || abs(e.p) > 4000n) return null;
      if (a.p === 0n && e.p < 0n) return null;
      const k = abs(e.p);
      const st = (x) => String(abs(x)).length - 1;
      if (BigInt(Math.max(st(a.p), st(a.q))) * k >= BigInt(MEJA)) return null; // pred potenciranjem: brez ogromnih BigInt
      const r = ulomek(a.p ** k, a.q ** k);
      return r && (e.p < 0n ? ops["/"]({ p: 1n, q: 1n }, r) : r);
    }
    default:
      return null;
  }
}

// Funkcija (x, y) za x^y, ko je eksponent konstanten racionalen izraz; sicer privzeta pow.
export function tocnaPotenca(eksponent, pow) {
  const r = tocenUlomek(eksponent);
  if (!r) return pow;
  const lih = r.q % 2n === 1n;
  const predznak = r.p % 2n === 0n ? 1 : -1;
  return (x, y) => {
    if (!(x < 0) || !Number.isFinite(x)) return pow(x, y);
    if (!lih) return NaN; // sod imenovalec: v ℝ ni definirano
    return predznak * (-x) ** y;
  };
}
