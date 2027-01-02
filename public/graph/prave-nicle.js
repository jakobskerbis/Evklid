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
// najmanjši |F| na [x − h, x + h] (tričlensko iskanje; ustavi se pri točni 0)
function dnoOkoli(f, x, h, y = f(x)) {
  let [lo, hi, dno] = [x - h, x + h, Math.abs(y)];
  for (let k = 0; k < 100 && dno > 0; k++) {
    const [p, q] = [lo + (hi - lo) / 3, hi - (hi - lo) / 3].map((t) =>
      Math.abs(f(t)),
    );
    dno = Math.min(dno, fin(p) ? p : Infinity, fin(q) ? q : Infinity);
    if (!(p >= q)) hi = hi - (hi - lo) / 3;
    else lo = lo + (hi - lo) / 3;
  }
  return dno;
}

// menjava predznaka je ničla le, če je F tam zvezna: |F| se proti x na obeh straneh manjša (10⁶-krat bliže vsaj za
// polovico). Pri skoku ne: floor(x) · x = 2 pri 1,9999999999999998 ima desno F ≈ 2 na vseh razdaljah (pregled 23. 12.)
const zvezna = (f, x, d) =>
  [1, -1].every(
    (s) => !(Math.abs(f(x + s * d * 1e-6)) > 0.5 * Math.abs(f(x + s * d))),
  );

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
  const rob = [NaN, NaN];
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
    rob[i] = fin(y) && y !== 0 ? Math.abs(f(t)) : NaN; // |F| tik za robom: pri skoku (ceil x = 0) velik, pri dotiku droben
    if (!fin(y) || y === 0) continue;
    // predznak tik ob ravnem delu, a ne iz podkoračitve: pri e^(5 − x) − x·e^(−x) je F med 745 in 750 drobno pozitivna le,
    // ker x·e^(−x) podkorači prej; dlje (pod 10⁻²⁹⁰ ne štejemo) je negativna
    let w = f(z + s * 1e-3 * Math.max(1, Math.abs(z)));
    for (let k = 1; k <= 40 && fin(w) && w !== 0 && Math.abs(w) < 1e-290; k++)
      w = f(z + s * 1e-3 * Math.max(1, Math.abs(z)) * 2 ** k);
    if (!fin(w)) continue;
    if (Math.abs(w) > 1e-12 * S) sum = false;
    else if (sum === null) [sum, znak] = [true, Math.sign(w) || Math.sign(y)];
  }
  const [lo, hi] = [Math.min(...meje), Math.max(...meje)];
  // omejen ravni del, iz katerega |F| na obeh straneh raste (od sredine: 2, 20 in 200 polširin): zelo ploski dotik
  // ((1 − cos(x/10⁶))(1 + x⁴) = 0 pri 0, kjer je F = 0 do ±0,0105), ne šum
  const c = (lo + hi) / 2;
  const L = Math.max((hi - lo) / 2, 1e-3 * m);
  const raste = (s, i) => {
    const [p, q, r] = [2, 20, 200].map((k) => Math.abs(f(c + s * k * L)));
    return (
      p > 0 && q >= 10 * p && r >= 10 * q && rob[i] <= 1e-12 * Math.max(1, r)
    );
  };
  // ves ravni del je F = 0 ((e^x − e)(e^x − e^1,001) je 0 le v 1 in 1,001, vmes ne), na obeh straneh je omejen
  // (NaN ≤ … je false) in brez skoka na robu: |F| tik za robom je šum (x · floor x = 0 na [0, 1) je cel interval, ne dotik)
  const ploski =
    Array.from({ length: 15 }, (_, k) =>
      f(lo + ((k + 1) * (hi - lo)) / 16),
    ).every((v) => v === 0) &&
    raste(-1, 0) &&
    raste(1, 1);
  const e = {
    lo,
    hi,
    rep: sum === true && !ploski,
    dotik: ploski ? c : null,
    znak,
  };
  znani.push(e);
  ravni.set(f, znani);
  return e;
}

/** Sredina ploskega dotika, na katerem leži x (F = 0 na ±0,0105 okoli 0 pri (1 − cos(x/10⁶))(1 + x⁴)), sicer x. */
export const sredinaDotika = (f, x) =>
  f(x) === 0 &&
  f(x + 1e-3 * Math.max(1, Math.abs(x))) *
    f(x - 1e-3 * Math.max(1, Math.abs(x))) ===
    0
    ? (rep(f, x).dotik ?? x)
    : x;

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
  // globoka podkoračitev: sosednji vrednosti pod 10⁻³¹⁸ imata le nekaj bitov (e^(5 − x) − x·e^(−x) pri 745) in ne povesta
  // ničesar o ničli; eˣ = 10⁻³¹⁰ (sosednji 10⁻³¹³) pa ima pravo rešitev
  if (y !== 0 && Math.max(Math.abs(a), Math.abs(b)) < 1e-318) return false;
  // menjava predznaka ali rob definicijskega območja
  if (fin(a) && fin(b) && Math.sign(a) * Math.sign(b) < 0 && zvezna(f, x, 1e-3))
    return true;
  // rob območja (√x = 0 pri 0, acos x = 0,00001 pri 0,99999999995, √(x² − 2) = 0 pri √2): F na robu in na drugi strani x
  // imata različna predznaka ali se |F| proti robu manjša; F(x) = 2·10⁻⁸ ob robu, kjer je F večji, ni ničla
  if (fin(a) !== fin(b)) {
    let [u, v] = fin(a) ? [x, x - 1e-3] : [x, x + 1e-3];
    for (let k = 0; k < 80; k++) {
      const c = (u + v) / 2;
      if (c === u || c === v) break;
      if (fin(f(c))) u = c;
      else v = c;
    }
    // F na robu je le šum zaokrožitve, kadar je primerljiv s spremembo F v 4 ulp proti notranjosti (√(x² − 2) pri √2:
    // 2·10⁻⁸ ob spremembi 3·10⁻⁸). √x = −10⁻⁸ ima na robu 10⁻⁸ ob spremembi 10⁻¹⁶², √(1 − x²) = −10⁻¹² pri točnem robu 1
    // pa 10⁻¹² ob spremembi 4·10⁻⁸: ni rešitve (AUDIT-324)
    // Spodnja meja velja le, kadar F ob robu raste kot koren (eksponent p < 1: sprememba v 16 ulp manj kot 4-krat večja od tiste v 4 ulp); pri strmejših
    // potencah ((x² − 2)^(5/2) = 0) je F(rob) lahko poljubno manjši od spremembe, pomik pa je tedaj že večji od nje
    const fu = f(u);
    const ulp = (fin(a) ? 1 : -1) * (u === 0 ? Number.MIN_VALUE : 2 ** (Math.floor(Math.log2(Math.abs(u))) - 52));
    const [d4, d16] = [Math.abs(f(u + 4 * ulp) - fu), Math.abs(f(u + 16 * ulp) - fu)];
    return (
      y === 0 ||
      Math.sign(fu) * Math.sign(fin(a) ? a : b) < 0 ||
      (Math.abs(fu) <= Math.abs(y) && (fu === 0 || (d4 >= Math.abs(fu) && (Math.abs(fu) >= 0.01 * d4 || d16 >= 4 * d4))))
    );
  }
  if (!fin(a) || !fin(b)) return true;
  // menjava predznaka bliže ali dlje (relativno) od 0,001: par ničel ob polu (e^(6 − 4x) = 1/|3x + 6| pri −2 ± 3·10⁻⁷),
  // e^x − 1 − x = 10⁻⁷ (±0,000447), ničla pri 1,4·10⁸; x mora biti bliže 0 kot obe točki
  for (const e of [1e-9, 1e-7, 1e-5, 1e-3]) {
    const d = e * Math.max(1, Math.abs(x));
    const [c, g] = [f(x + d), f(x - d)];
    if (
      fin(c) &&
      fin(g) &&
      Math.sign(c) * Math.sign(g) < 0 &&
      Math.abs(y) <= Math.min(Math.abs(c), Math.abs(g)) &&
      zvezna(f, x, d)
    )
      return true;
  }
  // ničla ob skoku ali v osamljeni točki (floor x = x pri 2, floor(sin x) = sin x pri π/2, ceil(cos x) = cos x pri π/2):
  // točna ničla z merljivima sosednjima vrednostma (nad 10⁻¹² merila okolice) ali F na eni strani raste z razdaljo
  // (vsaj ×10 na ×100 dlje), |F(x)| pa je pod najbližjo; šum (x/√(x² + 1) = 1 pri 7·10⁷: 0, −2·10⁻¹⁶, 0 …) in funkcija, ki
  // se osi le približa, ne
  if (
    y === 0 &&
    a !== 0 &&
    b !== 0 &&
    Math.min(Math.abs(a), Math.abs(b)) > 1e-12 * merilo(f, x)
  )
    return true;
  if (a !== 0 && b !== 0)
    for (const s of [1, -1]) {
      const [p, q, r] = [1e-7, 1e-5, 1e-3].map((d) => Math.abs(f(x + s * d)));
      const o = Math.abs(f(x - s * 1e-7)); // druga stran skoči (×1000); pri dotiku (x/√(x² + 9) · sin x = 1 pri 10⁸) ne
      if (
        p > 0 &&
        Math.abs(y) <= p / 10 &&
        q >= 10 * p &&
        r >= 10 * q &&
        !(o < 1000 * p)
      )
        return true;
    }
  // zelo ploski dotik daleč od 0 (1 − cos((x − 10⁷)/10⁷) = 0 pri −1,78·10⁸): F(x) je šum zaokrožitve (nekaj ε od |F| dlje;
  // cos x − 1/|2x − 3| = 1 pri 8,7·10¹¹ zgreši za 5,8·10⁻¹³ in ni rešitev),
  // dlje od x pa |F| na obeh straneh raste (×10 na ×10 dlje); na repu (tanh x = 1) na eni strani ne raste
  if (a !== 0 && b !== 0) {
    const M = 1e-3 * Math.max(1, Math.abs(x));
    const raste = (s) => {
      const [p, q, r] = [M, 10 * M, 100 * M].map((d) => Math.abs(f(x + s * d)));
      return (
        p > Math.abs(y) &&
        q >= 10 * p &&
        r >= 10 * q &&
        Math.abs(y) <= 2e-15 * r
      );
    };
    // F tik ob x doseže točno 0 (x/√(x² + 9) · sin x = 1 pri 10⁸ je povsod vsaj 4,4·10⁻¹⁶ pod 1: ni rešitev)
    if (raste(1) && raste(-1) && dnoOkoli(f, x, M / 10, y) === 0) return true;
  }
  // točna ničla na ravnem delu (tanh x = 1 od x ≈ 19,06 naprej)
  if (a === 0 || b === 0) return y === 0 && !rep(f, x).rep;
  // brez menjave predznaka: izrazit minimum |F| (dotik, e^x = x + 1 pri 0), ne šum na ravnem repu in ne le približanje
  // osi. V bližini (±10⁻⁵) |F| pade na 10⁻¹⁰ |F(x ± 0,001)| ali manj (x/√(x² + 9) · sin x = 1 ima tam −4,5/x²), na obeh
  // straneh pa raste (x ± 0,0005, 0,001, 0,002); šum (x/√(x² + 1) = 1 pri 7·10⁷: 0, −2·10⁻¹⁶, 0 …) ne raste enakomerno
  const dno = dnoOkoli(f, x, 1e-5 * Math.max(1, Math.abs(x)), y);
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
 * (√x · ln x pri 0), ostane zaokrožen: tam bi bila »rešitev« le meja, h kateri se F bliža. Prav tako, kadar sta oba
 * nekaj ulp narazen: x − floor x = 1 pri −7·10⁻²⁴, floor(x) · x = 2 pri 1,9999999999999998 (F → 0 le proti skoku v 2,
 * F(2) = 2; pregled 23. 12.).
 */
// x je nekaj ulp od c, kjer F skoči (|F(c)| je reda velikosti F pri x ± 0,001): F → 0 le proti skoku (floor(x) · x = 2
// pri 1,9999999999999998, F(2) = 2), ne prava ničla; asin x = π/2 − 10⁻⁷ pri 1 − 5·10⁻¹⁵ je zvezna (F(1) = 10⁻⁷)
function obSkoku(f, x, c) {
  if (x === c || !(Math.abs(x - c) <= 1e-13 * Math.max(1, Math.abs(c))))
    return false;
  const s = Math.max(...[f(x + 1e-3), f(x - 1e-3)].filter(fin).map(Math.abs));
  return Math.abs(f(c)) >= 1e-3 * s;
}

export const blizjiKandidat = (f, x, c) =>
  c === x || !fin(f(c)) || obSkoku(f, x, c) || jeNicla(f, c) || !jeNicla(f, x)
    ? c
    : x;

/**
 * Bližnja prava ničla, kadar kandidat x ni ničla, a F tik ob njem zamenja predznak: x − floor x = cos x / e^x ima rešitev
 * 11,000000074, kandidat 11 pa je skok (F(11) = −7·10⁻⁸, levo F ≈ 1). Bisekcija; vrne null, če ničle ni (le skok).
 */
export function blizjaNicla(f, x) {
  const y = f(x);
  if (!fin(y) || y === 0) return null;
  for (const e of [1e-9, 1e-7, 1e-5]) {
    for (const s of [1, -1]) {
      let [u, v] = [x, x + s * e * Math.max(1, Math.abs(x))];
      const fv = f(v);
      if (!fin(fv) || Math.sign(fv) * Math.sign(y) >= 0) continue;
      for (let k = 0; k < 200; k++) {
        const c = (u + v) / 2;
        if (c === u || c === v) break;
        const fc = f(c);
        if (!fin(fc)) break;
        if (Math.sign(fc) === Math.sign(y)) u = c;
        else v = c;
      }
      const r = Math.abs(f(u)) <= Math.abs(f(v)) ? u : v;
      if (!obSkoku(f, r, x) && jeNicla(f, r)) return r; // x je točka skoka (floor(2x) · x = 3 pri 1,5)
    }
  }
  return null;
}
