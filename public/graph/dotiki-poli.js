// Kritične točke, v katerih f ne spremeni predznaka (scisolve.js criticalPoints): dotikališče (dvojna ničla,
// (x − 1)² ≥ 0 pri 1) in sodi pol (AUDIT-271). Pri 1/x² > 4 je bil pol 0 neviden: predznak se tam ne spremeni, zato
// ga mreža ni našla, preizkusna točka sredi (−1/2; 1/2) pa je padla točno nanj in rezultat je bil »ni rešitve«.
// Enako 1/(x − 1)² > 0 (»vsa števila«, 1 pa ni v definicijskem območju), tg² x > 1, ln x² < 0, e^(1/x²) > 2.

/** Najmanjša (max = false) ali največja vrednost g na [lo, hi] s tretjinjenjem intervala. */
function skrajna(g, lo, hi, max) {
  for (let k = 0; k < 120; k++) {
    const m1 = lo + (hi - lo) / 3;
    const m2 = hi - (hi - lo) / 3;
    if (max ? g(m1) > g(m2) : g(m1) < g(m2)) hi = m2;
    else lo = m1;
  }
  return (lo + hi) / 2;
}

/**
 * Ali |f| v r raste čez vse meje (pol 1/x², ln|x|, e^(1/x²)) in ne le doseže gladkega vrha (1/(1 + x²)).
 * Pri polu vrednost od razdalje 10⁻³ do 10⁻⁶ in od 10⁻⁶ do 10⁻⁹ naraste vsaj podobno (ln: enako, potenca: mnogo bolj),
 * pri gladkem vrhu pa je drugi prirastek okoli milijonkrat manjši od prvega.
 */
function jePol(g, r) {
  const s = Math.max(1, Math.abs(r));
  const at = (d) => Math.min(g(r - d * s), g(r + d * s));
  const gc = at(1e-3);
  const ga = at(1e-6);
  const gb = at(1e-9);
  if (Number.isNaN(gc) || Number.isNaN(ga) || Number.isNaN(gb)) return false;
  if (gb === Infinity) return true;
  return ga > gc && gb - ga > 0.5 * (ga - gc);
}

/**
 * Točka brez menjave predznaka ob vzorcu x0 (sosednja vzorca x0 − h in x1, vrednosti ym, y0, y1 istega predznaka):
 * dotikališče, kjer |f| pade na 0, ali sodi pol, kjer |f| zraste čez vse meje. Pole iščemo le, kadar klicatelj to želi
 * (neenačbe); enačbe ostanejo, kot so bile. Vrne { x, pol } ali null.
 */
export function brezMenjave(val, x0, x1, h, ym, y0, y1, poles = false) {
  if (!Number.isFinite(ym) || !Number.isFinite(y1) || Number.isNaN(y0)) return null;
  if (Math.sign(ym) !== Math.sign(y0) || Math.sign(y0) !== Math.sign(y1)) return null;
  const g = (x) => Math.abs(val(x));
  if (!Number.isFinite(y0)) return poles ? { x: x0, pol: true } : null; // vzorec je padel točno na pol
  if (Math.abs(y0) < Math.abs(ym) && Math.abs(y0) <= Math.abs(y1)) {
    // morda dotikališče (dvojna ničla)
    const r = skrajna(g, x0 - h, x1, false);
    return g(r) < 1e-10 ? { x: r, pol: false } : null;
  }
  if (poles && Math.abs(y0) > Math.abs(ym) && Math.abs(y0) >= Math.abs(y1)) {
    const r = skrajna(g, x0 - h, x1, true);
    return jePol(g, r) ? { x: r, pol: true } : null;
  }
  return null;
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
