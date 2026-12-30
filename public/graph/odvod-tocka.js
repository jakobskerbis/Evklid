// Odvod v eni točki, preverjen z levim in desnim odvodom (AUDIT-323, ostanek AUDIT-018): simbolni odvod |x| je sign(x)
// in floor(x) ima odvod 0, zato je tangenta pri 0 bila »y = 0x«, čeprav odvoda tam ni.
// Nov modul, ker calc.js, plot.js in math.js ne smejo rasti (test/skripte/velikost-meje.json).
//
// Ponovni pregled (ChatGPT, #1680): derivCheck iz math.js je s stalnim korakom in toleranco 10⁻³ zgrešil majhen vogal
// (0,0001·|x|, 1000x + |x|) in zavrnil gladko funkcijo z velikim odmikom (10¹¹ + x pri 1: odštevanje velikih števil).
// Zdaj ima vsaka številska ocena svojo mejo napake (razlika do sosednjih ocen + šum zaokrožitve).
// Odvoda ni le, kadar to dokažejo številke: skok ali levi in desni odvod, ki se razlikujeta bolj od svojih napak.
// Kjer številke ne zadoščajo (šum), velja simbolni odvod d.

const EPS = Number.EPSILON;
const fin = Number.isFinite;

/** f′(x) (d je simbolna ali številska vrednost odvoda v x) ali NaN, kjer odvoda ni. */
export function odvodVTocki(f, x, d) {
  const val = (t) => {
    try {
      const y = f(t);
      return typeof y === "number" ? y : NaN;
    } catch {
      return NaN;
    }
  };
  const f0 = val(x);
  if (!fin(f0)) return NaN;
  const m = Math.max(1, Math.abs(x));
  // skok: razlika do sosednje vrednosti se z manjšim korakom ne zmanjša (floor x pri 0), čeprav je nad šumom
  for (const s of [-1, 1]) {
    const j = [1e-4, 1e-8, 1e-12].map((h) => Math.abs(val(x + s * h * m) - f0));
    if (
      j.every(fin) &&
      j[2] > 16 * EPS * Math.max(Math.abs(f0), 1e-300) &&
      j[1] > 0.5 * j[0] &&
      j[2] > 0.5 * j[1]
    )
      return NaN;
  }
  // enostranska odvoda drugega reda pri vedno manjšem h; meja napake ocene je večja razlika do sosednjih ocen
  // (korak ×√10 in ÷√10, ena sama lahko slučajno sovpade) in šum zaokrožitve; najboljša ocena ima najmanjšo mejo
  const strani = [-1, 1].map((s) => {
    const ocene = [];
    for (let k = 0; k <= 24; k++) {
      const h = 1e-2 * m * 10 ** (-k / 2);
      const [a, b] = [val(x + s * h), val(x + 2 * s * h)];
      ocene.push(
        fin(a) && fin(b)
          ? {
              D: (s * (-3 * f0 + 4 * a - b)) / (2 * h),
              sum:
                (8 * EPS * Math.max(Math.abs(f0), Math.abs(a), Math.abs(b))) /
                h,
            }
          : null,
      );
    }
    let naj = null;
    for (let k = 1; k + 1 < ocene.length; k++) {
      const [p, o, n] = [ocene[k - 1], ocene[k], ocene[k + 1]];
      if (!p || !o || !n) continue;
      const napaka = Math.max(Math.abs(o.D - p.D), Math.abs(o.D - n.D)) + o.sum;
      if (!naj || napaka < naj.napaka) naj = { D: o.D, napaka };
    }
    return naj;
  });
  const [L, R] = strani;
  if (!L || !R) return NaN; // na eni strani ni definirana (√x pri 0): ni dvostranskega odvoda
  if (
    Math.abs(L.D - R.D) >
    3 * (L.napaka + R.napaka) + 1e-9 * (Math.abs(L.D) + Math.abs(R.D))
  )
    return NaN; // vogal
  const sred = (L.D + R.D) / 2;
  const meja =
    3 * (L.napaka + R.napaka) + 1e-6 * (Math.abs(sred) + Math.abs(d));
  if (fin(d)) return Math.abs(d - sred) <= meja ? d : NaN;
  return NaN;
}
