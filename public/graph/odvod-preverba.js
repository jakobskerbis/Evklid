// Odvod v točki v znanstvenem kalkulatorju (d/dx(f; a), f′(a)): ali simbolni odvod d v a res velja (AUDIT-017, 018, 323).
// Nov modul, ker math.js ne sme rasti (test/skripte/velikost-meje.json).
//
// Ostanek AUDIT-323 (ChatGPT, komentar 8209694030 na #539): stari derivCheck je primerjal levi in desni odvod s
// toleranco 10⁻³·(1 + |L| + |R|), zato je sprejel majhen vogal (|x|/2000 pri 0, 0,0001·|x|) in zavrnil gladko
// funkcijo z velikim odmikom (x + 10¹² pri 0, šum zaokrožitve) ali tik ob robu (√x pri 10⁻¹⁰). Polno presojo iz
// grafa (odvodVTocki) za vsak klic ne moremo uporabiti: reševalnik f′(x) = 0 jo kliče v vsakem vzorcu (~110 vrednosti f).
//
// Zato dve stopnji:
// 1. hitra (navadno 9 vrednosti f, staro 5): enostranska odvoda pri korakih h, h/10, …; napaka ocene je sprememba od
//    prejšnjega koraka in šum zaokrožitve. Sprejmemo, ko je ta napaka pod 10⁻⁵ merila naklona okoli a in se L, R in d
//    ujemajo v njej. Vogal z razliko nad ~3·10⁻⁵ merila tu nikoli ne velja (graf: 10⁻⁹).
// 2. sicer polna presoja odvodVTocki; če ta ne konča v ~40 ms (integral, vsota), velja izid starega preverjanja,
//    ne kar d (pregled #1709: sicer bi drag vogal obveljal).
import { odvodVTockiAliNic } from "./odvod-tocka.js";

const EPS = Number.EPSILON;
const fin = Number.isFinite;

/**
 * fx: x ↦ f(x), a: točka, d: simbolni f′(a).
 * Vrne { ok: true } ali { napaka: "noDerivDomain" } ali { napaka: "noDeriv", info? } (info: levi in desni odvod).
 */
export function presodiOdvod(fx, a, d) {
  const val = (x) => {
    let y;
    try {
      y = fx(x);
    } catch {
      y = NaN;
    }
    return typeof y === "number" ? y : NaN;
  };
  const f0 = val(a);
  if (!fin(f0)) return { napaka: "noDerivDomain" };
  const m = Math.max(1, Math.abs(a));
  const floor = 256 * EPS * m;
  // merilo naklona: sprememba f na koraku 0,01·m (kot prvi korak v grafu) in |d|; brez |f0| (x + 10¹² ni strm)
  let mer = null; // izračunamo le, kadar |d|, |L| in |R| ne zadoščajo (stacionarna točka)
  const merilo = () => (mer ??= Math.max(0, ...[-1, 1].map((s) => Math.abs(val(a + s * 1e-2 * m) - f0) / (1e-2 * m)).filter(fin)));
  const ocene = []; // [L, R, šum] pri vsakem koraku
  let sumVelik = false; // ocene je pokril šum zaokrožitve (velik |a| ali odmik f): številke ne zadoščajo
  let staro = false; // stari derivCheck bi d sprejel (velja, če polna presoja ne konča)
  let vogal = false; // pri nekem koraku L in R, ki se ne ujemata: bližnjic ne uporabimo (pregled: |x − 1|/2000 pri 1)
  const tolStaro = (x, y) => Math.abs(x - y) <= 1e-3 * (1 + Math.abs(x) + Math.abs(y));
  for (let k = 0; k < 9; k++) {
    const h = 1e-3 * Math.sqrt(1 + Math.abs(a)) * 10 ** -k;
    if (h < floor) break;
    const [l1, l2, r1, r2] = [val(a - h), val(a - 2 * h), val(a + h), val(a + 2 * h)];
    const L = (3 * f0 - 4 * l1 + l2) / (2 * h);
    const R = (-3 * f0 + 4 * r1 - r2) / (2 * h);
    // šum zaokrožitve vrednosti f (8 ulp največje) in koraka (a + h ni točno a + h)
    const sum = (8 * EPS * Math.max(Math.abs(f0), Math.abs(l1), Math.abs(l2), Math.abs(r1), Math.abs(r2))) / h + (4 * EPS * Math.abs(a) * (Math.abs(L) + Math.abs(R))) / h;
    ocene.push([L, R, sum]);
    // lokalno konstantna (round(x) pri 10⁹: vrednosti točno enake, šum iz velikosti f bi bil prevelik)
    if (!vogal && d === 0 && k > 0 && l1 === f0 && l2 === f0 && r1 === f0 && r2 === f0 && ocene[k - 1][0] === 0 && ocene[k - 1][1] === 0) return { ok: true };
    const ok = fin(d) && fin(L) && fin(R);
    if (ok && tolStaro(L, R) && tolStaro((L + R) / 2, d)) staro = true;
    if (!ok || k === 0) continue;
    const [Lp, Rp] = ocene[k - 1];
    if (!fin(Lp) || !fin(Rp)) continue;
    // napaka ocene pri h: vsaj prvi red konvergence (razlika do koraka 10h / 9) in šum
    const nap = (Math.abs(L - Lp) + Math.abs(R - Rp)) / 9 + sum + 1e-13 * (Math.abs(L) + Math.abs(R));
    // L in R se razlikujeta bolj od napake (tudi kadar je šum prevelik za sprejem: |x| + 10⁶ pri 0): bližnjic ne uporabimo
    if (Math.abs(L - R) > 3 * nap) vogal = true;
    if (nap > 1e-5 * Math.max(Math.abs(d), Math.abs(L), Math.abs(R)) && nap > 1e-5 * merilo()) {
      if (sum > 0.5 * nap) sumVelik = true;
      continue;
    } // še ne dovolj natančno (ali šum prevelik): manjši korak ali polna presoja
    if (Math.abs(L - R) <= 3 * nap && Math.abs(d - (L + R) / 2) <= 3 * nap + 1e-9 * Math.abs(d)) return { ok: true };
    // natančni oceni se ne ujemata: vogal ali pa a leži bliže kinku kot korak (x·|x| pri 10⁻⁹: L = −2a, dokler h > a);
    // manjši korak, nato polna presoja
  }
  // kjer šum zaokrožitve prekrije ocene, tudi polna presoja velja d (»številke ne zadoščajo«): kot staro preverjanje,
  // brez ~100 dodatnih vrednosti f (reševalnik pri |x| ~ 10¹¹)
  if (sumVelik && staro && !vogal) return { ok: true };
  const polna = odvodVTockiAliNic(val, a, d);
  const sprejmi = polna === undefined ? staro && !vogal : fin(polna);
  if (sprejmi) return { ok: true };
  // levi in desni odvod pokažemo le, kadar sta se ustalila (vogal |x|), ne pri navpični tangenti ali skoku
  const [prev, last] = ocene.slice(-2);
  const stable = prev && last && [0, 1].every((i) => fin(last[i]) && Math.abs(last[i]) < 1e6 && tolStaro(last[i], prev[i]));
  if (stable && !tolStaro(last[0], last[1])) {
    const nice = (x) => Number(x.toPrecision(4)) || 0; // enostranska odvoda sta numerična: 4 mesta
    return { napaka: "noDeriv", info: { left: nice(last[0]), right: nice(last[1]) } };
  }
  return { napaka: "noDeriv" };
}
