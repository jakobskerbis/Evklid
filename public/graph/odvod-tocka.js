// Odvod v eni točki, preverjen z levim in desnim odvodom (AUDIT-323, ostanek AUDIT-018): simbolni odvod |x| je sign(x)
// in floor(x) ima odvod 0, zato je tangenta pri 0 bila »y = 0x«, čeprav odvoda tam ni.
// Nov modul, ker calc.js, plot.js in math.js ne smejo rasti (test/skripte/velikost-meje.json).
//
// Ponovni pregled (ChatGPT, #1680): derivCheck iz math.js je s stalnim korakom in toleranco 10⁻³ zgrešil majhen vogal
// (0,0001·|x|, 1000x + |x|) in zavrnil gladko funkcijo z velikim odmikom (10¹¹ + x pri 1: odštevanje velikih števil).
// Zdaj ima vsaka številska ocena svojo mejo napake (razlika do sosednjih ocen + šum zaokrožitve).
// Odvoda ni le, kadar to dokažejo številke: skok ali levi in desni odvod, ki se razlikujeta bolj od svojih napak.
// Kjer številke ne zadoščajo (šum, bližina pola), velja simbolni odvod d. Ocena, ki z manjšim korakom še raste
// (√|x| pri 0), pomeni, da odvoda ni (pregled 3, #1680).

const EPS = Number.EPSILON;
const fin = Number.isFinite;

const PREKINJENO = Symbol("prekinjeno");

/**
 * f′(x) (d je simbolna ali, s stevilski = true, številska vrednost odvoda v x) ali NaN, kjer odvoda ni. Pri
 * številskem d vrne ustaljeno povprečje levega in desnega odvoda, ki je natančnejše od sredinske razlike. Pri dragi f (integral, vsota v
 * vrstici) preverjanje traja največ ~40 ms; če ne konča, velja d, kot pred AUDIT-323 (izid ni odvisen od dela pregleda).
 */
export function odvodVTocki(f, x, d, stevilski = false) {
  try {
    return preveri(f, x, d, Date.now() + 40, stevilski);
  } catch (e) {
    if (e !== PREKINJENO) throw e;
    return fin(d) ? d : NaN;
  }
}

/** Kot odvodVTocki, a ob izteku časa vrne undefined (znanstveni kalkulator tedaj uporabi staro preverjanje, ne d). */
export function odvodVTockiAliNic(f, x, d) {
  try {
    return preveri(f, x, d, Date.now() + 40, false);
  } catch (e) {
    if (e !== PREKINJENO) throw e;
    return undefined;
  }
}

function preveri(f, x, d, rok, stevilski) {
  const znane = new Map(); // vsako vrednost f izračunamo enkrat
  let prva = true;
  const val = (t) => {
    if (znane.has(t)) return znane.get(t);
    if (!prva && Date.now() > rok) throw PREKINJENO;
    prva = false;
    let y;
    try {
      y = f(t);
    } catch {
      y = NaN;
    }
    y = typeof y === "number" ? y : NaN;
    znane.set(t, y);
    return y;
  };
  const f0 = val(x);
  if (!fin(f0)) return NaN;
  const m = Math.max(1, Math.abs(x));
  const k0 = fin(d) ? d : 0;
  let sumF = 0; // izmerjen šum f (spodaj): zaokrožitev vmesnih računov (ln(x² + 1) pri 0,01: 1 + x²)
  const ocena = (s, k) => {
    const h = 1e-2 * m * 10 ** (-k / 2);
    const [a, b] = [val(x + s * h), val(x + 2 * s * h)];
    // šum: zaokrožitev vrednosti f in koraka (x + h ni točno x + h: relativno EPS·|x|/h, sin(20x) pri −126,77)
    const sum =
      (8 *
        Math.max(
          EPS * Math.max(Math.abs(f0), Math.abs(a), Math.abs(b)),
          sumF,
        )) /
        h +
      (4 * EPS * Math.abs(x) * Math.abs((-3 * f0 + 4 * a - b) / (2 * h))) / h;
    return fin(a) && fin(b)
      ? { D: (s * (-3 * f0 + 4 * a - b)) / (2 * h), sum }
      : null;
  };
  // hitra pot (gladka funkcija, tangenta se vleče): pri velikem koraku obe strani že ustaljeni (10⁻⁹) in enaki d;
  // vogal, manjši od 10⁻⁹ naklona, je pod natančnostjo izpisa (4 mesta) in ga tu ne iščemo
  if (fin(d)) {
    const hitre = [-1, 1].map((s) =>
      [0, 1, 2, 3, 4, 5, 6].map((k) => ocena(s, k)),
    );
    for (let k = 1; k <= 5; k++) {
      const [L, R] = hitre.map((o) =>
        o[k - 1] && o[k] && o[k + 1]
          ? {
              D: o[k].D,
              napaka:
                Math.max(
                  Math.abs(o[k].D - o[k - 1].D),
                  Math.abs(o[k].D - o[k + 1].D),
                ) + o[k].sum,
            }
          : null,
      );
      if (
        L &&
        R &&
        [L, R].every((o) => o.napaka <= 1e-9 * Math.abs(o.D)) &&
        Math.abs(d - L.D) <= 3 * L.napaka &&
        Math.abs(d - R.D) <= 3 * R.napaka
      )
        return d;
    }
  }
  // skok: ostanek po odštetem naklonu se z manjšim korakom ne zmanjša ({x < 0: x, x + 10⁻⁵}, floor x pri 0); tudi
  // brez odštetega naklona, kadar je d številski (brez simbolnega odvoda): čez skok je nesmiseln (mod(x; 3) pri 3: −49999)
  for (const s of [-1, 1]) {
    // šum: tudi vmesni računi (−3x + x + 2 pri 1: f0 = 0, a zaokrožitev 4·10⁻¹⁶), zato vsaj 10⁻⁹ spremembe f na 0,01
    const sum = Math.max(
      16 * EPS * Math.abs(f0),
      1e-9 * Math.abs(val(x + s * 1e-2 * m) - f0),
      1e-300,
    );
    for (const k of stevilski ? [k0, 0] : [k0]) {
      const j = [1e-4, 1e-8, 1e-12].map((h) =>
        Math.abs(val(x + s * h * m) - f0 - s * h * m * k),
      );
      if (j.every(fin) && j[2] > sum && j[1] > 0.5 * j[0] && j[2] > 0.5 * j[1])
        return NaN;
    }
  }
  // šum f, izmerjen z drugimi diferencami s korakom 10⁻¹⁰ (dovolj za več ulp vmesnih vrednosti, ukrivljenost pa
  // prispeva ~10⁻²⁰·f″), odmaknjeno od x za 10⁻⁶: tam je f gladka tudi ob vogalu ali konici v x, zato so te razlike
  // le zaokrožitev, tudi vmesnih računov
  for (const s of [-1, 1]) {
    const c = x + s * 1e-6 * m;
    const y = [0, 1, 2, 3, 4].map((i) => val(c + s * i * 1e-10 * m));
    for (let i = 1; i < 4; i++) {
      const g = Math.abs(y[i + 1] - 2 * y[i] + y[i - 1]) / 4;
      if (fin(g)) sumF = Math.max(sumF, g);
    }
  }
  // enostranska odvoda drugega reda pri vedno manjšem h; meja napake ocene je večja razlika do sosednjih ocen
  // (korak ×√10 in ÷√10, ena sama lahko slučajno sovpade) in šum zaokrožitve
  const vse = [-1, 1].map((s) => {
    const ocene = Array.from({ length: 25 }, (_, k) => ocena(s, k));
    return ocene.map((o, k) => {
      const [p, n] = [ocene[k - 1], ocene[k + 1]];
      if (!o || !p || !n) return null;
      const napaka = Math.max(Math.abs(o.D - p.D), Math.abs(o.D - n.D)) + o.sum;
      const rel = napaka / Math.max(Math.abs(o.D), 1e-300);
      return {
        ...o,
        napaka,
        k,
        rel,
        raste:
          rel > 1e-2 &&
          Math.abs(n.D) > 1.5 * Math.abs(o.D) &&
          n.sum <= 1e-3 * Math.abs(n.D), // ne zaradi šuma
      }; // z manjšim h še raste
    });
  });
  // merilo naklona iz ustaljenih ocen obeh strani; najboljša ocena ima najmanjšo napako glede na večje od |D| in
  // tisočinke merila: ob polu so ocene z velikim korakom absolutno majhne, a napačne (ln x pri 10⁻¹²), stran z
  // naklonom 0 pa nima majhne relativne napake (x⁵ + 10⁻⁴·max(x; 0) pri 0, levo). Ocene, ki z manjšim korakom še
  // močno rastejo, niso kandidatke.
  const T =
    1e-3 *
    Math.max(
      0,
      ...vse
        .flat()
        .filter((o) => o && o.rel <= 1e-2)
        .map((o) => Math.abs(o.D)),
    );
  // prvi (največji) korak, pri katerem se stran ustali sama po sebi (rel ≤ 10⁻²)
  const prvi = vse.map((ocene) =>
    ocene.findIndex((o) => o && !o.raste && o.rel <= 1e-2),
  );
  const strani = vse.map((ocene, i) => {
    let naj = null;
    const brezRasti = ocene.some((o) => o && !o.raste);
    // ocena, ustaljena sama po sebi, ima prednost pred tisto, ki je majhna le ob merilu T. Te so tudi le pri koraku,
    // ki ni veliko daljši od tistega, kjer se ustali druga stran: pri hitrem nihanju so ocene z velikim korakom vse
    // omejene z razponom f/h in zato blizu 0 (sin(x³) pri 7637)
    const sama = prvi[i] >= 0;
    const od = sama || prvi[1 - i] < 0 ? 0 : prvi[1 - i] - 2;
    for (const o of ocene) {
      if (!o || o.k < od || (o.raste && brezRasti) || (sama && o.rel > 1e-2))
        continue;
      const ocena = o.napaka / Math.max(Math.abs(o.D), T, 1e-300);
      if (!naj || ocena < naj.ocena) naj = { ...o, ocena };
    }
    // ocena, ki z vsakim manjšim korakom zraste (brez šuma), ne konvergira: navpična tangenta ali konica (|x|^p, p > 0,2:
    // ×10^((1 − p)/2) na korak); rast ×√10 na korak je šum ∝ 1/h, ki ga meja šuma iz vrednosti f ne ujame
    // (10¹¹·ln(x² + 1) pri 0)
    const z = ocene
      .filter((o) => o && o.sum <= 1e-6 * Math.abs(o.D))
      .slice(-4)
      .map((o) => Math.abs(o.D));
    // enakomerna rast (konica); rast, ki pojema, je približevanje pravi vrednosti ob bližnjem polu (ln(x − 5) pri
    // 5 + 2·10⁻⁸)
    const q = z.slice(1).map((v, i) => Math.log(v / z[i]));
    if (naj)
      naj.raste =
        naj.rel > 1e-2 && // ustaljena ocena ne raste (sin(x²) pri 37811,8)
        q.length === 3 &&
        q.every((v) => v > Math.log(1.03) && v < Math.log(2.5)) &&
        Math.min(...q) >= 0.6 * Math.max(...q);
    return naj;
  });
  const [L, R] = strani;
  if (!L || !R) return NaN; // na eni strani ni definirana (√x pri 0): ni dvostranskega odvoda
  if (L.raste || R.raste) return NaN;
  // ustaljena stran: majhna relativna napaka ali napaka, zanemarljiva ob naklonu druge strani (x + |x| pri 0: levo 0)
  const S = Math.max(Math.abs(L.D), Math.abs(R.D));
  const ustaljeni = [L, R].every((o) => o.rel <= 1e-2 || o.napaka <= 1e-3 * S); // sicer številke ne zadoščajo (pol blizu, šum): velja d
  if (
    ustaljeni &&
    Math.abs(L.D - R.D) >
      3 * (L.napaka + R.napaka) + 1e-13 * (Math.abs(L.D) + Math.abs(R.D))
  )
    return NaN; // vogal
  if (!fin(d)) return NaN;
  const sred = (L.D + R.D) / 2;
  // številski d (sredinska razlika) je pogosto manj natančen od ustaljenih enostranskih ocen (vsote, max(sin(10x); −2))
  if (stevilski && ustaljeni) return sred;
  return !ustaljeni ||
    Math.abs(d - sred) <=
      3 * (L.napaka + R.napaka) + 1e-6 * (Math.abs(sred) + Math.abs(d)) + 1e-300
    ? d
    : NaN;
}

/** Zadnji izid za isti x (tangenta se riše ob vsakem osvežitvi grafa; integral v vrstici je drag). */
export function zapomni(fn) {
  let zadnji = null;
  return (x) => {
    if (zadnji && Object.is(zadnji.x, x)) return zadnji.y;
    const y = fn(x);
    zadnji = { x, y }; // tudi izid po izteku časa (d): ob premikanju pogleda se ne računa znova
    return y;
  };
}
