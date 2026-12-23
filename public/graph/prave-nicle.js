// Ali je kandidat res ničla enačbe F(x) = 0 (številsko iskanje v scisolve.js).
//
// AUDIT-272: 2^(1/x) = 2 je imela »rešitev« x ≈ 0. Tam F skoči z −2 na 2^1000 ≈ 10³⁰¹; merilo okolice je bila večja od
// sosednjih vrednosti, zato je bil vsak |F| »majhen«. Zdaj je merilo manjša od sosednjih vrednosti.
// AUDIT-273: tanh x = 1 je imela 12 »rešitev« okoli 16. F je tam šum zaokrožitve (−4·10⁻¹⁵) brez menjave predznaka in
// brez izrazitega minimuma |F|; od x ≈ 19,06 naprej pa je tanh x v računalniku točno 1 (F = 0 na celem poltraku).
// Ničla brez menjave predznaka mora biti izrazit minimum (dotik); točne ničle na ravnem delu, do katerega F pride le
// s šumom (asimptota), niso rešitve.

const fin = (y) => typeof y === "number" && Number.isFinite(y);

// največji |F| v okolici x (do 1000-kratne razdalje) in okoli 0: merilo, s katerim se primerja šum zaokrožitve
// (1 − 1/x² = 1 je pri 10⁸ točno 0, F je velik le blizu 0)
function merilo(f, x) {
  const m = Math.max(1, Math.abs(x));
  let S = 0;
  for (let k = -12; k <= 12; k++)
    for (const s of [-1, 1])
      for (const t of [x + s * m * 10 ** (k / 4), s * 10 ** (k / 4)]) {
        const y = f(t);
        if (fin(y)) S = Math.max(S, Math.abs(y));
      }
  return S;
}

/**
 * Leži x na ravnem delu, kjer je F točno 0 le zaradi zaokrožitve (rep asimptote: tanh x = 1 od 19,06 naprej, posamezne
 * ničle v šumu x/√(x² + 1) = 1)? Na vsaki strani poišče rob ravnega dela in pogleda F malo čez rob: pri asimptoti je
 * tam šum (|F| ≤ 10⁻¹² največjega |F| v okolici), pri pravem intervalu rešitev (max(x, 0) = 0) pa merljiva vrednost.
 * Strani brez roba (F = 0 do ±10¹²) ne odločajo. Vrne { rep, znak }: znak F tik ob repu (za neenačbe).
 */
const ravni = new WeakMap(); // F → [{ lo, hi, rep, znak }] že presojeni ravni deli
function rep(f, x) {
  const znani = ravni.get(f) || [];
  const z0 = znani.find((p) => x >= p.lo && x <= p.hi);
  if (z0) return z0;
  const m = Math.max(1, Math.abs(x));
  const S = merilo(f, x);
  let sum = null; // strani z robom: le šum (true) ali merljiva vrednost (false)
  let znak = 0;
  const meje = [x, x];
  for (const [i, s] of [
    [0, -1],
    [1, 1],
  ]) {
    let z = x;
    let t = x;
    let y = 0;
    for (let k = 0; k <= 50 && y === 0; k++) {
      z = t;
      t = x + s * m * 1e-3 * 2 ** k;
      y = f(t);
    }
    if (y !== 0) {
      // rob ravnega dela med z (F = 0) in t (F ≠ 0)
      for (let k = 0; k < 80; k++) {
        const c = (z + t) / 2;
        if (c === z || c === t) break;
        if (f(c) === 0) z = c;
        else t = c;
      }
    }
    meje[i] = z;
    if (!fin(y) || y === 0) continue;
    const w = f(z + s * 1e-3 * Math.max(1, Math.abs(z)));
    if (!fin(w)) continue;
    if (Math.abs(w) > 1e-12 * S) sum = false;
    else if (sum === null) [sum, znak] = [true, Math.sign(w) || Math.sign(y)];
  }
  const e = {
    lo: Math.min(...meje),
    hi: Math.max(...meje),
    rep: sum === true,
    znak,
  };
  znani.push(e);
  ravni.set(f, znani);
  return e;
}

/** Znak F tik ob repu asimptote, kjer je F(x) = 0 le zaradi zaokrožitve (x/√(x² + 1) ≥ 1 pri 10⁸), sicer 0. */
export const znakRepa = (f, x) => {
  const e = f(x) === 0 ? rep(f, x) : null;
  return e?.rep ? e.znak : 0;
};

/** Ali je x ničla F (merilo: vrednosti F v x ± 0,001). */
export function jeNicla(f, x) {
  const y = f(x);
  if (!fin(y)) return false;
  const a = f(x + 1e-3);
  const b = f(x - 1e-3);
  // AUDIT-081: sosed zunaj definicijskega območja (√x pri x = 0) je NaN in ne šteje
  // merilo je manjša od sosednjih vrednosti (ob skoku je večja 2^1000), na več razdaljah (sosed pri ± 0,001 je lahko druga
  // ničla: 10¹⁴ (sin x − 0,5)(sin x − sin(π/6 + 0,001)) = 0)
  let s = 1;
  for (const d of [1e-5, 1e-4, 1e-3]) {
    const nb = [f(x + d), f(x - d)].filter(fin).map(Math.abs);
    if (nb.length) s = Math.max(s, Math.min(...nb));
  }
  if (!(Math.abs(y) < 1e-7 * s)) return false;
  // menjava predznaka ali rob definicijskega območja
  if (!fin(a) || !fin(b) || Math.sign(a) * Math.sign(b) < 0) return true;
  // menjava predznaka bliže ali dlje (relativno) od 0,001: par ničel ob polu (e^(6 − 4x) = 1/|3x + 6| pri −2 ± 3·10⁻⁷),
  // e^x − 1 − x = 10⁻⁷ (±0,000447), ničla pri 1,4·10⁸; x mora biti bliže 0 kot obe točki
  for (const e of [1e-9, 1e-7, 1e-5, 1e-3]) {
    const d = e * Math.max(1, Math.abs(x));
    const [c, g] = [f(x + d), f(x - d)];
    if (
      fin(c) &&
      fin(g) &&
      Math.sign(c) * Math.sign(g) < 0 &&
      Math.abs(y) <= Math.min(Math.abs(c), Math.abs(g))
    )
      return true;
  }
  // točna ničla ob skoku ali v osamljeni točki (floor x = x pri 2, floor(sin x) = sin x pri π/2): sosednji vrednosti sta
  // merljivi (nad 10⁻¹² merila okolice) ali F na eni strani raste z razdaljo (vsaj ×10 na ×100 dlje); šum (x/√(x² + 1) = 1
  // pri 7·10⁷: 0, −2·10⁻¹⁶, 0 …) ne
  if (
    y === 0 &&
    a !== 0 &&
    b !== 0 &&
    Math.min(Math.abs(a), Math.abs(b)) > 1e-12 * merilo(f, x)
  )
    return true;
  if (y === 0 && a !== 0 && b !== 0)
    for (const s of [1, -1]) {
      const [p, q, r] = [1e-7, 1e-5, 1e-3].map((d) =>
        Math.abs(f(x + s * d * Math.max(1, Math.abs(x)))),
      );
      if (p > 0 && q >= 10 * p && r >= 10 * q) return true;
    }
  // točna ničla na ravnem delu (tanh x = 1 od x ≈ 19,06 naprej)
  if (a === 0 || b === 0) return y === 0 && !rep(f, x).rep;
  // brez menjave predznaka: izrazit minimum |F| (dotik, e^x = x + 1 pri 0), ne šum na ravnem repu in ne le približanje
  // osi. V bližini (±10⁻⁵) |F| pade na 10⁻¹⁰ |F(x ± 0,001)| ali manj (x/√(x² + 9) · sin x = 1 ima tam −4,5/x²), na obeh
  // straneh pa raste (x ± 0,0005, 0,001, 0,002); šum (x/√(x² + 1) = 1 pri 7·10⁷: 0, −2·10⁻¹⁶, 0 …) ne raste enakomerno
  const m = 1e-5 * Math.max(1, Math.abs(x));
  let [lo, hi, dno] = [x - m, x + m, Math.abs(y)];
  for (let k = 0; k < 100 && dno > 0; k++) {
    const [p, q] = [lo + (hi - lo) / 3, hi - (hi - lo) / 3].map((t) =>
      Math.abs(f(t)),
    );
    dno = Math.min(dno, fin(p) ? p : Infinity, fin(q) ? q : Infinity);
    if (!(p >= q)) hi = hi - (hi - lo) / 3;
    else lo = lo + (hi - lo) / 3;
  }
  if (
    !(Math.abs(y) < 0.1 * Math.min(Math.abs(a), Math.abs(b))) ||
    !(dno <= 1e-10 * Math.min(Math.abs(a), Math.abs(b)))
  )
    return false;
  return [1, -1].every((s) => {
    const [p, q, r] = [5e-4, 1e-3, 2e-3].map((d) => Math.abs(f(x + s * d)));
    return p > Math.abs(y) && q > p && r > q;
  });
}

/**
 * Zaokrožen kandidat (1,00000000005 → 1) le, če je tudi on ničla ali če nezaokrožen ni; sicer nezaokrožen.
 * acos x = 0,00001 ima rešitev 0,99999999995, pri x = 1 pa je F = −0,00001 (AUDIT-301). Kjer zaokroženi ni definiran
 * (√x · ln x pri 0), ostane zaokrožen: tam bi bila »rešitev« le meja, h kateri se F bliža.
 */
export const blizjiKandidat = (f, x, c) =>
  c === x || !fin(f(c)) || jeNicla(f, c) || !jeNicla(f, x) ? c : x;
