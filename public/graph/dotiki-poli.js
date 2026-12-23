// Kritične točke, v katerih f ne spremeni predznaka (scisolve.js criticalPoints): dotikališče (dvojna ničla,
// (x − 1)² ≥ 0 pri 1) in sodi pol (AUDIT-271). Pri 1/x² > 4 je bil pol 0 neviden: predznak se tam ne spremeni, zato ga
// mreža ni našla, preizkusna točka sredi (−1/2; 1/2) pa je padla točno nanj in rezultat je bil »ni rešitve«.
// Enako 1/(x − 1)² > 0 (»vsa števila«, 1 pa ni v definicijskem območju), tg² x > 1, ln x² < 0.

/**
 * Dotikališče ob vzorcu x0 (sosednja vzorca x0 − h in x1, vrednosti ym, y0, y1 istega predznaka, |y0| najmanjša):
 * x, kjer |f| pade na 0, ali null. Nespremenjeno iz scisolve.js (enačbe in neenačbe).
 */
export function dotik(val, x0, x1, h, ym, y0, y1) {
  if (!(Number.isFinite(ym) && Number.isFinite(y0) && Number.isFinite(y1))) return null;
  if (!(Math.abs(y0) < Math.abs(ym) && Math.abs(y0) <= Math.abs(y1) && Math.sign(ym) === Math.sign(y0) && Math.sign(y0) === Math.sign(y1))) return null;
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

/** Največja vrednost g na [lo, hi] z zlatim rezom (en izračun na korak). */
function vrh(g, lo, hi) {
  const R = (Math.sqrt(5) - 1) / 2;
  let c = hi - R * (hi - lo);
  let d = lo + R * (hi - lo);
  let gc = g(c);
  let gd = g(d);
  for (let k = 0; k < 90; k++) {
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
 * Ali |f| v r raste čez vse meje (pol 1/x², ln|x|) in ne le doseže gladkega vrha (cos x + 2, 1/(1 + x²)).
 * Razdalje so delež koraka mreže h (ne |r|: pri |r| = 100 bi 10⁻³·|r| preskočilo več nihajev cos 65x).
 * Pri polu vrednost od h/10 do h·10⁻⁴ in od h·10⁻⁴ do h·10⁻⁷ naraste vsaj podobno (ln: enako, potenca: mnogo bolj),
 * pri gladkem vrhu pa je drugi prirastek okoli milijonkrat manjši od prvega.
 */
function jePol(g, r, h) {
  const at = (d) => Math.min(g(r - d * h), g(r + d * h));
  const gc = at(1e-1);
  const ga = at(1e-4);
  const gb = at(1e-7);
  if (Number.isNaN(gc) || Number.isNaN(ga) || Number.isNaN(gb)) return false;
  if (gb === Infinity) return true;
  return ga > gc && gb - ga > 0.5 * (ga - gc);
}

/**
 * Sodi pol ob vzorcu x0 (sosednja vzorca x0 − h in x1; y0 je skrajna vrednost v smeri svojega predznaka): x ali null.
 * Predznak sosedov je lahko drugačen (1/x² > 10⁴: ničli ±0,01 sta en korak od pola), zato gledamo s·f (s je predznak y0),
 * ne |f|: pri 1/(x − √2)² − 4·10⁴ je |f| daleč od pola večja kot ob njem. Pol je na vsaki strani konveksen, zato vrh,
 * kjer prirastki proti x0 na obeh straneh pojemajo (cos x + 2), ni pol in ga ne iščemo (hitrost).
 */
export function sodiPol(val, x0, x1, h, ym, y0, y1) {
  const s = Math.sign(y0);
  if (!s || !(s * y0 > s * ym && s * y0 >= s * y1)) return null; // tudi NaN
  if (!Number.isFinite(y0)) return x0; // vzorec je padel točno na pol
  const g = (x) => s * val(x);
  const [am, a0, a1] = [s * ym, s * y0, s * y1];
  const l2 = g(x0 - 2 * h);
  const r2 = g(x0 + 2 * h);
  if (Number.isFinite(l2) && Number.isFinite(r2) && a0 - am < am - l2 && a0 - a1 < a1 - r2) return null;
  const r = vrh(g, x0 - h, x1);
  return jePol(g, r, h) ? r : null;
}

// Deleži odseka za preizkusne točke: sredina in dva nesimetrična deleža (1/π, 1/√2), da vse tri ne padejo hkrati na
// posebno točko (sredina med poloma π in 2π pri 1/tg² x je ničla 3π/2, sredina (−1/2; 1/2) pri 1/x² je pol 0).
const DELEZI = [0.5, 1 / Math.PI, Math.SQRT1_2];

/**
 * Ali neenačba velja na odseku (a, b) med zaporednima kritičnima točkama (AUDIT-271). Na takem odseku je resničnost
 * stalna, razen v točkah, ki jih mreža ni našla; zato odloči večina treh preizkusnih točk, ne ena sama sredina.
 */
export function veljaNaOdseku(test, a, b) {
  const pts = DELEZI.map((t) =>
    a === -Infinity ? (b === Infinity ? (t - 0.5) * 4 : b - (t + 0.5) * Math.max(1, Math.abs(b))) : b === Infinity ? a + (t + 0.5) * Math.max(1, Math.abs(a)) : a + t * (b - a),
  );
  return pts.filter((x) => test(x, false)).length >= 2;
}
