// Kritične točke, v katerih f ne spremeni predznaka (scisolve.js criticalPoints): dotikališče (dvojna ničla,
// (x − 1)² ≥ 0 pri 1) in sodi pol (AUDIT-271). Pri 1/x² > 4 je bil pol 0 neviden: predznak se tam ne spremeni, zato ga
// mreža ni našla, preizkusna točka sredi (−1/2; 1/2) pa je padla točno nanj in rezultat je bil »ni rešitve«.
// Enako 1/(x − 1)² > 0 (»vsa števila«, 1 pa ni v definicijskem območju), tg² x > 1, ln x² < 0.

/**
 * Dotikališče ob vzorcu x0 (sosednja vzorca x0 − h in x1, vrednosti ym, y0, y1 istega predznaka, |y0| najmanjša):
 * x, kjer |f| pade na 0, ali null. Nespremenjeno iz scisolve.js (enačbe in neenačbe).
 */
export function dotik(val, x0, x1, h, ym, y0, y1) {
  if (!(Number.isFinite(ym) && Number.isFinite(y0) && Number.isFinite(y1)))
    return null;
  if (
    !(
      Math.abs(y0) < Math.abs(ym) &&
      Math.abs(y0) <= Math.abs(y1) &&
      Math.sign(ym) === Math.sign(y0) &&
      Math.sign(y0) === Math.sign(y1)
    )
  )
    return null;
  let lo = x0 - h;
  let hi = x1;
  const g = (x) => Math.abs(val(x));
  for (let k = 0; k < 120; k++) {
    const m1 = lo + (hi - lo) / 3;
    const m2 = hi - (hi - lo) / 3;
    if (g(m1) < g(m2)) hi = m2;
    else lo = m1;
  }
  const r = (lo + hi) / 2;
  return g(r) < 1e-10 ? r : null;
}

/**
 * Največja vrednost g na [lo, hi] z zlatim rezom (en izračun na korak). Po 30 korakih (interval ~10⁻⁶ prvotnega)
 * vpraša naprej(x): gladek vrh tam že odpade, zato ne računamo do konca (hitrost pri cos 314x; drugi pregled #1644).
 */
function vrh(g, lo, hi, naprej) {
  const R = (Math.sqrt(5) - 1) / 2;
  let c = hi - R * (hi - lo);
  let d = lo + R * (hi - lo);
  let gc = g(c);
  let gd = g(d);
  for (let k = 0; k < 90; k++) {
    if (k === 30 && !naprej((lo + hi) / 2)) return null;
    if (gc > gd) {
      hi = d;
      d = c;
      gd = gc;
      c = hi - R * (hi - lo);
      gc = g(c);
    } else {
      lo = c;
      c = d;
      gc = gd;
      d = lo + R * (hi - lo);
      gd = g(d);
    }
  }
  return (lo + hi) / 2;
}

/**
 * Ali g v r raste čez vse meje (pol 1/x², ln|x|) in ne le doseže vrha (cos x + 2, 1/(1 + x²), konica |x|^0,1, skok).
 * Na vsaki strani posebej: vrednosti na razdaljah h·10⁻¹, 10⁻³, 10⁻⁵, 10⁻⁷ (h je korak mreže, ne |r|: pri |r| = 100 bi
 * 10⁻³·|r| preskočilo več nihajev cos 65x). Pri polu prirastek od razdalje do razdalje ne pojema (ln: enak, potenca:
 * stokrat večji), pri gladkem vrhu je okoli 10⁴-krat manjši, pri konici |x|^p za 100^p manjši, pri skoku pa je ena
 * stran ravna.
 */
function jePol(g, r, h, razdalje = [1e-1, 1e-3, 1e-5, 1e-7]) {
  for (const smer of [-1, 1]) {
    const v = razdalje.map((d) => g(r + smer * d * h));
    if (v.some(Number.isNaN)) return false;
    if (v.at(-1) === Infinity) continue;
    for (let i = 1; i + 1 < v.length; i++)
      if (!(v[i] > v[i - 1] && v[i + 1] - v[i] > 0.8 * (v[i] - v[i - 1])))
        return false;
  }
  return true;
}

/**
 * Pol v bližini vrha r ali null (tretji pregled #1644). Logaritemsko rast (ln|x|, prirastki enaki) ima tudi končna
 * funkcija (ln(|x| + 10⁻¹⁰), konica 1 − |x|^0,04), zato velja za pol le: (a) f v bližnjem racionalnem številu z
 * imenovalcem do 12 ni definirana (ln|x| pri 0, ln|x − 1/3| pri 1/3) ali (b) rast je potenčna: pri |x − a|^(−p) je
 * vsak prirastek 100^p-krat večji od prejšnjega, zahtevamo vsaj 1,5-krat (p ≥ 0,09; |x − √2|^(−1/3) da 4,6). Logaritem
 * da 1, ploska konica manj kot 1, 1/(x² + 10⁻¹⁴) se pri 10⁻⁷ izravna. Logaritemski pol pri iracionalnem številu tako
 * ostane neviden kot na main.
 */
function polPri(g, r, h) {
  for (let q = 1; q <= 12; q++) {
    const x = Math.round(r * q) / q;
    if (
      Math.abs(x - r) <= 1e-9 * Math.max(1, Math.abs(r)) &&
      !Number.isFinite(g(x)) &&
      !Number.isNaN(g(x))
    )
      return jePol(g, x, h) ? x : null;
  }
  for (const smer of [-1, 1]) {
    const v = [1e-1, 1e-3, 1e-5, 1e-7].map((d) => g(r + smer * d * h));
    if (v.some(Number.isNaN)) return null;
    if (v.at(-1) === Infinity) continue;
    for (let i = 1; i + 1 < v.length; i++)
      if (!(v[i] > v[i - 1] && v[i + 1] - v[i] > 1.5 * (v[i] - v[i - 1])))
        return null;
  }
  return r;
}

/**
 * Ničli med robom lo oziroma hi in polom p, kadar ima f ob polu drug predznak kot na robu (1/(x − √2)² > 2,5·10⁵:
 * vsi vzorci so negativni, ob polu je f pozitivna, ničli √2 ± 0,002 sta med vzorcema).
 */
function nicleObPolu(val, lo, p, hi, h) {
  const out = [];
  for (const [a, b] of [
    [lo, p - 1e-7 * h],
    [p + 1e-7 * h, hi],
  ]) {
    let fa = val(a);
    const fb = val(b);
    if (
      !Number.isFinite(fa) ||
      !Number.isFinite(fb) ||
      Math.sign(fa) === Math.sign(fb) ||
      !fa ||
      !fb
    )
      continue;
    let [l, r] = [a, b];
    for (let k = 0; k < 80; k++) {
      const m = (l + r) / 2;
      const fm = val(m);
      if (Math.sign(fm) === Math.sign(fa)) [l, fa] = [m, fm];
      else r = m;
    }
    out.push((l + r) / 2);
  }
  return out;
}

/**
 * Ali je vrh g ob x0 na mreži s korakom h/4 (x0 − h … x0 + h) lahko pol: največja vrednost in prirastka na obeh
 * straneh, ki proti vrhu ne pojemata. Vrh na robu te mreže pustimo (ne vemo).
 */
function konveksenNaCetrtini(g, x0, h, [am, a0, a1]) {
  const v = [-4, -3, -2, -1, 0, 1, 2, 3, 4].map((k) =>
    k === -4 ? am : k === 0 ? a0 : k === 4 ? a1 : g(x0 + (k * h) / 4),
  );
  if (v.some((y) => !Number.isFinite(y))) return true;
  let j = 0;
  for (let k = 1; k < v.length; k++) if (v[k] > v[j]) j = k;
  if (j < 2 || j > 6) return true;
  return !(
    v[j] - v[j - 1] < v[j - 1] - v[j - 2] &&
    v[j] - v[j + 1] < v[j + 1] - v[j + 2]
  );
}

/**
 * Sodi pol ob vzorcu x0 (sosednja vzorca x0 − h in x1): { x, nicle } ali null (nicle: ničli med vzorcema in polom). Iščemo vrh s·f za s = predznak y0 in −s:
 * predznak sosedov je lahko drugačen (1/x² > 10⁴: ničli ±0,01 sta en korak od pola), pri 1/(x − √2)² > 2,5·10⁵ pa
 * je ozek pas nad 0 cel med dvema vzorcema in so vsi vzorci okoli pola negativni. Pol je na vsaki strani konveksen,
 * zato vrh, kjer prirastki proti x0 na obeh straneh pojemajo (cos x + 2), ni pol in ga ne iščemo (hitrost).
 */
export function sodiPol(val, x0, x1, h, ym, y0, y1) {
  const s0 = Math.sign(y0) || 1;
  for (const s of [s0, -s0]) {
    if (!(s * y0 > s * ym && s * y0 >= s * y1)) continue; // tudi NaN
    // vzorec je padel točno na pol (soseda končna; e^(1/x²) pri |x| < 0,04 je preliv v ∞, ne pol v vsakem vzorcu)
    if (!Number.isFinite(y0))
      return Number.isFinite(ym) && Number.isFinite(y1)
        ? { x: x0, nicle: [] }
        : null;
    const g = (x) => s * val(x);
    const [am, a0, a1] = [s * ym, s * y0, s * y1];
    const l2 = g(x0 - 2 * h);
    const r2 = g(x0 + 2 * h);
    if (
      Number.isFinite(l2) &&
      Number.isFinite(r2) &&
      a0 - am < am - l2 &&
      a0 - a1 < a1 - r2
    )
      continue;
    // Isti preizkus na četrtini koraka: hitro nihanje (sin 150x pri koraku 0,01) mreža ne razloči in je skoraj vsak
    // vzorec videti kot vrh; na gostejši mreži je gladek vrh konkaven, pol pa ostane konveksen (hitrost, pregled #1644).
    if (!konveksenNaCetrtini(g, x0, h, [am, a0, a1])) continue;
    // predpreizkus na grobih razdaljah, ko je vrh znan na ~10⁻⁶·h
    const r = vrh(g, x0 - h, x1, (x) => jePol(g, x, h, [1e-1, 1e-3, 1e-5]));
    const p = r === null ? null : polPri(g, r, h);
    if (p !== null) return { x: p, nicle: nicleObPolu(val, x0 - h, p, x1, h) };
  }
  return null;
}

/** Ali je f v x definirana (končno število). */
export function definirana(f, x) {
  try {
    const y = f(x);
    return typeof y === "number" && Number.isFinite(y);
  } catch {
    return false;
  }
}

// Deleži odseka za preizkusne točke: sredina in dva nesimetrična deleža (1/π, 1/√2), da vse tri ne padejo hkrati na
// posebno točko (sredina med poloma π in 2π pri 1/tg² x je ničla 3π/2, sredina (−1/2; 1/2) pri 1/x² je pol 0).
const DELEZI = [0.5, 1 / Math.PI, Math.SQRT1_2];

/**
 * Odsek (a, b) med zaporednima kritičnima točkama (AUDIT-271) kot seznam delov za solveIneq: [{ lo, hi, ok }] ali, če
 * strani v sredini nista definirani, odseka pa drugi dve točki potrdita, [(a, m), {m} ni rešitev, (m, b)]. Na odseku je
 * resničnost stalna, razen v točkah, ki jih mreža ni našla; zato odloči večina treh preizkusnih točk, ne ena sama
 * sredina. Nedefinirana sredina je taka točka: pol zunaj ±100 (1/(x − 150)² > 4), tg pri π/2 v 1/tg² x ≠ 9.
 * definirana(x): ali sta strani v x definirani.
 */
export function odseki(test, a, b, definirana = () => true) {
  const pts = DELEZI.map((t) =>
    a === -Infinity
      ? b === Infinity
        ? (t - 0.5) * 4
        : b - (t + 0.5) * Math.max(1, Math.abs(b))
      : b === Infinity
        ? a + (t + 0.5) * Math.max(1, Math.abs(a))
        : a + t * (b - a),
  );
  const [m, p, q] = pts;
  if (definirana(m))
    return [
      { lo: a, hi: b, ok: [m, p, q].filter((x) => test(x, false)).length >= 2 },
    ];
  if (!(test(p, false) && test(q, false))) return [{ lo: a, hi: b, ok: false }];
  return [
    { lo: a, hi: m, ok: true },
    { point: m, ok: false },
    { lo: m, hi: b, ok: true },
  ];
}
