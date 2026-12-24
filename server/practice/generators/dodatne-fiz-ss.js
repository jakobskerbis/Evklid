// Generatorji za teme, ki prej niso imele nalog (fiz-ss). Merila: docs/kakovost.md §2.
// Gimnazija, 1.–4. letnik. Vsaka naloga: besedilo, odgovor (s tipičnimi napakami), namig, podatki, formula, rešitev po korakih.
import { NAMES, g, makeRng, nOf, verbOf } from "../rng.js";
import { dodatnaMesta, mestaIzpisa, mestaPot, mestaZa, vRacun, zaokPot } from "../mesta.js";
import { roundHalfUp, fmt } from "../check.js";
import { tx } from "./mat.js";
import { sz } from "./tek-util.js";

const GZ = 9.81; // težni pospešek
const G_TEX = "9{,}81";
const E0 = 1.6e-19; // osnovni naboj
const EPS0 = 8.85e-12;
const MU0 = 4 * Math.PI * 1e-7;
const H = 6.63e-34;
const C = 3.0e8;
const ME = 9.11e-31;
const MP = 1.67e-27;
const R_GAS = 8.31;
const GRAV = 6.67e-11;
const MZ = 5.97e24;
const RZ = 6370; // km
const C_ZVOK = 340;

// TeX zapisi konstant (brez $)
const K = {
  g: `g = ${G_TEX}\\ \\mathrm{m/s^2}`,
  e0: "e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}",
  eps0: "\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/Vm}",
  mu0: "\\mu_0 = 4\\pi \\cdot 10^{-7}\\ \\mathrm{Vs/Am}",
  h: "h = 6{,}63 \\cdot 10^{-34}\\ \\mathrm{Js}",
  c: "c = 3{,}00 \\cdot 10^{8}\\ \\mathrm{m/s}",
  me: "m_e = 9{,}11 \\cdot 10^{-31}\\ \\mathrm{kg}",
  mp: "m_p = 1{,}67 \\cdot 10^{-27}\\ \\mathrm{kg}",
  R: "R = 8{,}31\\ \\mathrm{J/(mol\\,K)}",
  G: "G = 6{,}67 \\cdot 10^{-11}\\ \\mathrm{N\\,m^2/kg^2}",
  MZ: "M_Z = 5{,}97 \\cdot 10^{24}\\ \\mathrm{kg}",
  RZ: "R_Z = 6370\\ \\mathrm{km}",
  cz: "c = 340\\ \\mathrm{m/s}",
};

// Količina z enoto (brez $): qty("2{,}5", "kg") → "2{,}5\ \mathrm{kg}"; enota z \ ostane, prazna enota odpade.
const qty = (val, unit) => (!unit ? `${val}` : `${val}\\ ${unit.startsWith("\\") ? unit : `\\mathrm{${unit}}`}`);
const dat = (sym, val, unit) => `${sym} = ${qty(val, unit)}`;
const needsRounding = (x, d) => d != null && Math.abs(x - roundHalfUp(x, d)) > 1e-9;
const res = (x, d, unit) => `${needsRounding(x, d) ? "\\approx" : "="} ${qty(tx(x, d), unit)}`;
const eq = (x, d) => (needsRounding(x, d) ? "\\approx" : "=");
const deg = (x, d = null) => `${tx(x, d)}^\\circ`;
const resd = (x, d) => `${eq(x, d)} ${deg(x, d)}`;
const rad = (a) => (a * Math.PI) / 180;
const todeg = (x) => (x * 180) / Math.PI;
const decOf = (v) => (String(v).split(".")[1] || "").length;
const plain = (x, d) => fmt(x, d); // za izbirne odgovore (navadno besedilo)
// Število v znanstvenem zapisu za TeX: sci(6.67e-11) → "6{,}67 \cdot 10^{-11}"
function sci(x, dm = 2) {
  let e = Math.floor(Math.log10(Math.abs(x)));
  let m = roundHalfUp(x / 10 ** e, dm);
  if (Math.abs(m) >= 10) {
    m /= 10;
    e++;
  }
  return `${tx(m, dm)} \\cdot 10^{${e}}`;
}
// Zapis s predpono 10^n z znakom: toliko decimalk (vsaj od), da pretvorba f na d decimalk da pravi rezultat (AUDIT-312).
const resPot = (x, od, f, d, unit) => { const k = mestaPot(x, od, f, d); return `${Math.abs(zaokPot(x, k) - x) > 1e-9 * Math.abs(x) ? "\\approx" : "="} ${qty(sci(x, k), unit)}`; };

const M = (value, why) => ({ value, why });
// Šolski zapis T = t + 273 K in natančni T = t + 273,15 K: f(K) da nalogo; če se rezultata pri zahtevanem zaokroževanju
// razlikujeta, sprejmemo oba (učenca, ki računa s 273,15 K, preverjanje ne sme zavrniti; meritev K-08).
function obaKelvina(f) {
  const a = f(273);
  const x = a.answer;
  const y = f(273.15).answer;
  const razlicna = (u, v) => (x.decimals == null ? Math.abs(u - v) > 1e-9 * Math.max(1, Math.abs(u)) : roundHalfUp(u, x.decimals) !== roundHalfUp(v, x.decimals));
  if (x?.type === "number" && y?.type === "number" && Number.isFinite(y.value) && razlicna(x.value, y.value)) x.alsoAccept = [...(x.alsoAccept || []), y.value];
  return a;
}
// Številski odgovor; tipične napake, ki bi se zaokrožile v pravilni rezultat ali se ponovijo, izpustimo.
function num(value, unit, decimals, mistakes = [], extra = {}) {
  const same = (a, b) => (decimals == null ? Math.abs(a - b) <= 1e-9 * Math.max(1, Math.abs(b)) : roundHalfUp(a, decimals) === roundHalfUp(b, decimals));
  const kept = [];
  for (const m of mistakes) {
    if (!m || !Number.isFinite(m.value) || same(m.value, value) || kept.some((k) => same(k.value, m.value))) continue;
    kept.push(m);
  }
  const alts = [...(extra.unitAlternatives || [])];
  if (unit.includes("µ")) alts.push(unit.replace("µ", "u"), unit.replace("µ", "μ"));
  if (unit.includes("Ω")) alts.push(unit.replace("Ω", "ohm"));
  const a = { type: "number", value, unit, decimals, ...extra };
  if (alts.length) a.unitAlternatives = alts;
  else delete a.unitAlternatives;
  if (kept.length) a.mistakes = kept.slice(0, 3);
  return a;
}
// Izbirni odgovor: correct je besedilo pravilne možnosti, wrong = [[besedilo, zakaj narobe], …] (vzamemo največ 3).
function choice(r, correct, wrong) {
  const opts = r.shuffle([[correct, null], ...r.shuffle(wrong).slice(0, 3)]);
  return { type: "choice", options: opts.map((o) => o[0]), index: opts.findIndex((o) => o[1] === null), why: opts.map((o) => o[1]) };
}
// Sestavi nalogo; steps so vrstice rešitve.
// Podatek, katerega števila niso v besedilu (npr. g, e0, gostota vode), besedilo navede z »Uporabi …«.
const normT = (x) => String(x).replace(/\{,\}/g, ",").replace(/\\[,;: ]|~/g, " ");
const numsT = (x) => normT(x).match(/-?\d+(?:,\d+)?/g) || [];
const withConsts = (text, given) => {
  const miss = given.filter((g) => g.includes("=") && numsT(g.split("=").slice(1).join("=")).some((x) => !normT(text).includes(x)));
  if (!miss.length) return text;
  const l = miss.map((g) => `$${g}$`);
  const list = l.length === 1 ? l[0] : `${l.slice(0, -1).join(", ")} in ${l.at(-1)}`;
  if (text.includes(" Zaokroži ")) return text.replace(" Zaokroži ", ` Uporabi ${list}${l.length === 1 ? " in" : " ter"} zaokroži `);
  if (text.includes(" Rezultat ")) return text.replace(" Rezultat ", ` Uporabi ${list}. Rezultat `);
  return `${text} Uporabi ${list}.`;
};
const T = (text, answer, hint, given, find, formula, steps) => ({ text: withConsts(text, given), answer, hint, data: { given, find }, formula, solution: steps.join("\n") });
const ime = (r) => r.pick(NAMES);
const dw = (d) => (d === 0 ? "na celo število" : d === 1 ? "na eno decimalko" : d === 2 ? "na dve decimalki" : `na ${d} ${d < 5 ? "decimalke" : "decimalk"}`);

// Jedro v TeX: nuc(14, 7, "N") → {}^{14}_{7}\mathrm{N}; NEU je nevtron.
const nuc = (A, Z, s) => `{}^{${A}}_{${Z}}\\mathrm{${s}}`;
const NEU = nuc(1, 0, "n");
const MEV_J = 1.602e-13; // 1 MeV v J (kot v lekciji o jedrskih reakcijah)
// Hrbti stoječega valovanja: hrbti(3) → "hrbti" (3 hrbti), zHrbti(2) → "z 2 hrbtoma".
const hrbti = (k) => (k === 1 ? "hrbet" : k === 2 ? "hrbta" : k <= 4 ? "hrbti" : "hrbtov");
const zHrbti = (k) => (k === 1 ? "z 1 hrbtom" : k === 2 ? "z 2 hrbtoma" : `s ${k} hrbti`);

export const DODATNE_FIZ_SS = [
  // ---------------- 1. letnik ----------------
  {
    id: "dod-fiz-ss-merske-napake",
    topics: ["FIZ-SS-1/merske-napake"],
    gen(level, r) {
      const n = ime(r);
      const MER = [
        { what: "dolžino mize", s: "l", u: "cm", lo: 60, hi: 180, dxs: [0.1, 0.2, 0.5], tool: "z merilnim trakom" },
        { what: "maso jabolka", s: "m", u: "g", lo: 90, hi: 250, dxs: [0.1, 0.5, 1], tool: "s kuhinjsko tehtnico" },
        { what: "čas teka na 60 m", s: "t", u: "s", lo: 7.5, hi: 11, dxs: [0.1, 0.2, 0.05], tool: "z ročno štoparico" },
        { what: "napetost baterije", s: "U", u: "V", lo: 1.2, hi: 9.5, dxs: [0.01, 0.02, 0.05], tool: "z voltmetrom" },
        { what: "premer žice", s: "d", u: "mm", lo: 0.5, hi: 2.5, dxs: [0.01, 0.02], tool: "z mikrometrskim vijakom" },
        { what: "prostornino vode", s: "V", u: "mL", lo: 20, hi: 95, dxs: [0.5, 1], tool: "z merilnim valjem" },
      ];
      if (level === 1) {
        const c = r.pick(MER);
        const dx = r.pick(c.dxs);
        const dd = decOf(dx);
        const x = r.dec(c.lo, c.hi, dd);
        const xs = tx(x, dd);
        if (r.next() < 0.6) {
          const rel = (dx / x) * 100;
          const d = rel < 0.1 ? 3 : rel < 1 ? 2 : 1;
          const k = mestaZa(dx / x, 5, (y) => y * 100, d);
          return T(
            `${n} je ${c.tool} ${g(n, "izmeril", "izmerila")} ${c.what}: $${c.s} = (${xs} \\pm ${tx(dx)})\\ \\mathrm{${c.u}}$. Kolikšna je relativna napaka meritve v odstotkih? Zaokroži ${dw(d)}.`,
            num(rel, "%", d, [M(dx / x, "Si pozabil količnik pomnožiti s 100 %?"), M(x / dx, "Si delil v obratnem vrstnem redu? Absolutno napako deliš z izmerjeno vrednostjo.")]),
            `Absolutno napako $\\Delta ${c.s}$ deli z izmerjeno vrednostjo $${c.s}$, nato količnik izrazi v odstotkih.`,
            [dat(c.s, xs, c.u), dat(`\\Delta ${c.s}`, tx(dx), c.u)],
            [`\\delta_{${c.s}}`],
            [`\\delta_{${c.s}} = \\dfrac{\\Delta ${c.s}}{${c.s}} \\cdot 100\\ \\%`],
            [`$\\dfrac{\\Delta ${c.s}}{${c.s}} = \\dfrac{${qty(tx(dx), c.u)}}{${qty(xs, c.u)}} \\approx ${tx(dx / x, k)}$`, `$\\delta_{${c.s}} = ${tx(dx / x, k)} \\cdot 100\\ \\% ${res(rel, d, "\\%")}$`],
          );
        }
        const pct = r.pick([0.5, 1, 1.5, 2, 2.5, 4, 5]);
        const dxr = (x * pct) / 100;
        const d = dd + 1;
        return T(
          `Proizvajalec navaja, da ima merilnik relativno napako $${tx(pct)}\\ \\%$. ${n} z njim ${g(n, "izmeri", "izmeri")} ${c.what} in dobi $${c.s} = ${qty(xs, c.u)}$. Kolikšna je absolutna napaka meritve? Zaokroži ${dw(d)}.`,
          num(dxr, c.u, d, [M(x * pct, "Si odstotke pretvoril v decimalno število ($\\delta / 100$)?"), M(x / pct, "Absolutna napaka je zmnožek relativne napake in izmerjene vrednosti, ne količnik.")]),
          `Iz $\\delta = \\dfrac{\\Delta ${c.s}}{${c.s}}$ izrazi $\\Delta ${c.s}$; odstotke najprej pretvori v decimalno število.`,
          [dat(c.s, xs, c.u), dat(`\\delta_{${c.s}}`, tx(pct), "\\%")],
          [`\\Delta ${c.s}`],
          [`\\Delta ${c.s} = \\delta_{${c.s}} \\cdot ${c.s}`],
          [`$\\delta_{${c.s}} = ${tx(pct)}\\ \\% = ${tx(pct / 100)}$`, `$\\Delta ${c.s} = ${tx(pct / 100)} \\cdot ${qty(xs, c.u)} ${res(dxr, d, c.u)}$`],
        );
      }
      if (level === 2) {
        const SER = [
          { what: "čas desetih nihajev nihala", s: "t", u: "s", lo: 8, hi: 16, step: 0.1 },
          { what: "dolžino zvezka", s: "l", u: "cm", lo: 24, hi: 30, step: 0.1 },
          { what: "čas padanja kroglice z mize", s: "t", u: "s", lo: 0.38, hi: 0.46, step: 0.01 },
          { what: "višino skoka", s: "h", u: "cm", lo: 35, hi: 60, step: 1 },
          { what: "maso kovanca", s: "m", u: "g", lo: 3, hi: 8, step: 0.01 },
        ];
        const c = r.pick(SER);
        const kind = r.pick(["serija", "serija", "zapis", "pretvorba"]);
        if (kind === "serija") {
          const sd = decOf(c.step);
          const base = r.dec(c.lo, c.hi, sd);
          let o;
          do o = [0, 1, 2, 3, 4].map(() => r.int(-3, 3));
          while (Math.max(...o) - Math.min(...o) < 2);
          const xs = o.map((k) => base + k * c.step);
          const sum = o.reduce((a, b) => a + b, 0);
          const mean = base + (sum / 5) * c.step;
          const dev = (Math.max(...o.map((k) => Math.abs(5 * k - sum))) / 5) * c.step;
          const range = (Math.max(...o) - Math.min(...o)) * c.step;
          const d = sd + 1;
          const list = xs.map((v) => `$${tx(v, sd)}\\ \\mathrm{${c.u}}$`).join(", ");
          return T(
            `${n} je petkrat ${g(n, "izmeril", "izmerila")} ${c.what}: ${list}. Kolikšna je absolutna napaka, če jo oceniš kot največji odmik meritve od povprečja? Zaokroži ${dw(d)}.`,
            num(dev, c.u, d, [M(range, "To je razpon meritev (največja − najmanjša), ne odmik od povprečja."), M(range / 2, "To je polovica razpona; tu napako oceni kot največji odmik od povprečja."), M(mean, "To je povprečna vrednost; vprašanje sprašuje po absolutni napaki.")]),
            "Najprej izračunaj povprečje vseh petih meritev, nato poišči meritev, ki je od povprečja najbolj oddaljena.",
            [`${c.s}_1, \\dots, ${c.s}_5 = ${xs.map((v) => tx(v, sd)).join(";\\ ")}\\ \\mathrm{${c.u}}`],
            [`\\Delta ${c.s}`],
            [`\\bar{${c.s}} = \\dfrac{${c.s}_1 + \\dots + ${c.s}_5}{5}`, `\\Delta ${c.s} = \\max |${c.s}_i - \\bar{${c.s}}|`],
            [
              `$\\bar{${c.s}} = \\dfrac{${xs.map((v) => tx(v, sd)).join(" + ")}}{5}\\ \\mathrm{${c.u}} = ${qty(tx(mean, sd + 1), c.u)}$`,
              `Odmiki od povprečja: ${xs.map((v) => `$${tx(Math.abs(v - mean), sd + 1)}$`).join(", ")} ${c.u}`,
              `$\\Delta ${c.s} = ${qty(tx(dev, d), c.u)}$ (največji odmik)`,
            ],
          );
        }
        if (kind === "zapis") {
          const sd = 2;
          let mean, err;
          do {
            mean = r.dec(c.lo, c.hi, 2);
            err = r.dec(0.11, 0.84, 2);
          } while (Math.round(mean * 100) % 10 === 0 || Math.round(err * 100) % 10 === 0 || roundHalfUp(mean, 1) === roundHalfUp(mean, 0));
          const m1 = roundHalfUp(mean, 1);
          const e1 = roundHalfUp(err, 1);
          const f = (a, da, b, db) => `(${plain(a, da)} ± ${plain(b, db)}) ${c.u}`;
          return {
            ...T(
              `${n} je večkrat ${g(n, "izmeril", "izmerila")} ${c.what}. Povprečje meritev je $\\bar{${c.s}} = ${qty(tx(mean, sd), c.u)}$, ocenjena absolutna napaka pa $\\Delta ${c.s} = ${qty(tx(err, 2), c.u)}$. Kateri zapis rezultata je pravilen?`,
              choice(r, f(m1, 1, e1, 1), [
                [f(mean, 2, e1, 1), "Vrednost ima več decimalk kot napaka; zadnja zapisana števka vrednosti mora biti na istem mestu kot napaka."],
                [f(m1, 1, err, 2), "Absolutno napako zaokrožimo na eno veljavno mesto."],
                [f(roundHalfUp(mean, 0), 0, e1, 1), "Vrednost je zaokrožena preveč grobo; zaokroži jo na isto decimalno mesto kot napako."],
              ]),
              "Najprej zaokroži napako na eno veljavno mesto, nato vrednost na isto decimalno mesto.",
              [dat(`\\bar{${c.s}}`, tx(mean, sd), c.u), dat(`\\Delta ${c.s}`, tx(err, 2), c.u)],
              ["\\text{zapis } (\\bar{x} \\pm \\Delta x)"],
              ["x = (\\bar{x} \\pm \\Delta x)\\ \\text{enota}"],
              [`Napako zaokrožimo na eno veljavno mesto: $\\Delta ${c.s} \\approx ${qty(tx(e1, 1), c.u)}$.`, `Vrednost zaokrožimo na desetinke: $\\bar{${c.s}} \\approx ${qty(tx(m1, 1), c.u)}$.`, `Zapis: $${c.s} = (${tx(m1, 1)} \\pm ${tx(e1, 1)})\\ \\mathrm{${c.u}}$`],
            ),
          };
        }
        // pretvorba enot
        const P = r.pick([
          { what: "dolžino hodnika", s: "l", u: "m", x: r.dec(8, 40, 2), du: "mm", dx: r.pick([2, 5, 10]), f: 1e-3 },
          { what: "pot kolesarske ture", s: "s", u: "km", x: r.dec(8, 60, 1), du: "m", dx: r.pick([10, 20, 50]), f: 1e-3 },
          { what: "maso vreče cementa", s: "m", u: "kg", x: r.dec(20, 50, 1), du: "g", dx: r.pick([50, 100, 200]), f: 1e-3 },
          { what: "čas vožnje", s: "t", u: "min", x: r.int(12, 90), du: "s", dx: r.pick([1, 2, 5]), f: 1 / 60 },
        ]);
        const dxc = P.dx * P.f;
        const rel = (dxc / P.x) * 100;
        const d = rel < 0.1 ? 3 : rel < 1 ? 2 : 1;
        return T(
          `${n} ${g(n, "izmeri", "izmeri")} ${P.what} $${P.s} = ${qty(tx(P.x), P.u)}$ z absolutno napako $${qty(P.dx, P.du)}$. Kolikšna je relativna napaka v odstotkih? Zaokroži ${dw(d)}.`,
          num(rel, "%", d, [M((P.dx / P.x) * 100, `Si napako pretvoril v ${P.u}? Obe količini morata biti v isti enoti.`), M(dxc / P.x, "Si pozabil količnik pomnožiti s 100 %?")]),
          `Absolutno napako najprej pretvori v $\\mathrm{${P.u}}$, potem jo deli z izmerjeno vrednostjo.`,
          [dat(P.s, tx(P.x), P.u), dat(`\\Delta ${P.s}`, P.dx, P.du)],
          [`\\delta_{${P.s}}`],
          [`\\delta_{${P.s}} = \\dfrac{\\Delta ${P.s}}{${P.s}} \\cdot 100\\ \\%`],
          [`$\\Delta ${P.s} = ${qty(P.dx, P.du)} ${eq(dxc, 5)} ${qty(tx(dxc, 5), P.u)}$`, `$\\delta_{${P.s}} = \\dfrac{${qty(tx(dxc, 5), P.u)}}{${qty(tx(P.x), P.u)}} \\cdot 100\\ \\% ${res(rel, d, "\\%")}$`],
        );
      }
      // level 3: napaka izračunane količine (produkt, količnik)
      const kind = r.pick(["ploscina", "gostota", "hitrost"]);
      if (kind === "ploscina") {
        const a = r.dec(12, 40, 1);
        const b = r.dec(8, 30, 1);
        const da = r.pick([0.1, 0.2]);
        const db = r.pick([0.1, 0.2]);
        const S = a * b;
        const dS = S * (da / a + db / b);
        const obj = r.pick(["pravokotne mize", "lista papirja", "okenskega stekla", "pravokotne plošče"]);
        return T(
          `Stranici ${obj} sta $a = (${tx(a, 1)} \\pm ${tx(da)})\\ \\mathrm{cm}$ in $b = (${tx(b, 1)} \\pm ${tx(db)})\\ \\mathrm{cm}$. Kolikšna je absolutna napaka ploščine? Zaokroži na eno decimalko.`,
          num(dS, "cm²", 1, [M(da + db, "Absolutnih napak stranic ne smeš kar sešteti – pri množenju se seštejejo relativne napake."), M(da * db, "Napaki stranic ne zmnožiš; seštej relativni napaki in ju pomnoži s ploščino."), M(S * Math.abs(da / a - db / b), "Pri množenju se relativni napaki seštejeta, ne odštejeta.")]),
          "Izračunaj relativni napaki obeh stranic; pri zmnožku se relativni napaki seštejeta.",
          [`a = ${tx(a, 1)}\\ \\mathrm{cm},\\ \\Delta a = ${qty(tx(da), "cm")}`, `b = ${tx(b, 1)}\\ \\mathrm{cm},\\ \\Delta b = ${qty(tx(db), "cm")}`],
          ["\\Delta S"],
          ["S = a \\cdot b", "\\delta_S = \\delta_a + \\delta_b", "\\Delta S = \\delta_S \\cdot S"],
          [
            `$S = ${tx(a, 1)} \\cdot ${qty(tx(b, 1), "cm")} = ${qty(tx(S, 2), "cm^2")}$`,
            `$\\delta_a = \\dfrac{${tx(da)}}{${tx(a, 1)}} \\approx ${tx(da / a, 4)},\\quad \\delta_b = \\dfrac{${tx(db)}}{${tx(b, 1)}} \\approx ${tx(db / b, 4)}$`,
            `$\\delta_S = \\delta_a + \\delta_b \\approx ${tx(da / a + db / b, 4)}$`,
            `$\\Delta S = \\delta_S \\cdot S ${res(dS, 1, "cm^2")}$`,
          ],
        );
      }
      if (kind === "gostota") {
        const m = r.dec(40, 300, 1);
        const dm = r.pick([0.1, 0.2, 0.5]);
        const V = r.int(15, 110);
        const dV = r.pick([0.5, 1, 2]);
        const rel = (dm / m + dV / V) * 100;
        const what = r.pick(["kamna", "kovinskega valja", "kosa plastelina", "steklene frnikole"]);
        return T(
          `Za določitev gostote ${what} ${n} ${g(n, "izmeri", "izmeri")} maso $m = (${tx(m, 1)} \\pm ${tx(dm)})\\ \\mathrm{g}$ in prostornino $V = (${V} \\pm ${tx(dV)})\\ \\mathrm{cm^3}$. Kolikšna je relativna napaka izračunane gostote v odstotkih? Zaokroži na eno decimalko.`,
          num(rel, "%", 1, [M(Math.abs(dm / m - dV / V) * 100, "Tudi pri deljenju se relativni napaki seštejeta, ne odštejeta."), M((dm / m) * 100, "Upoštevati moraš tudi napako prostornine."), M((dV / V) * 100, "Upoštevati moraš tudi napako mase.")]),
          "Gostota je količnik mase in prostornine; pri količniku se relativni napaki seštejeta.",
          [`m = ${tx(m, 1)}\\ \\mathrm{g},\\ \\Delta m = ${qty(tx(dm), "g")}`, `V = ${V}\\ \\mathrm{cm^3},\\ \\Delta V = ${qty(tx(dV), "cm^3")}`],
          ["\\delta_\\rho"],
          ["\\rho = \\dfrac{m}{V}", "\\delta_\\rho = \\delta_m + \\delta_V"],
          [
            `$\\delta_m = \\dfrac{${tx(dm)}}{${tx(m, 1)}} \\cdot 100\\ \\% \\approx ${tx((dm / m) * 100, 3)}\\ \\%$`,
            `$\\delta_V = \\dfrac{${tx(dV)}}{${V}} \\cdot 100\\ \\% \\approx ${tx((dV / V) * 100, 3)}\\ \\%$`,
            `$\\delta_\\rho = \\delta_m + \\delta_V ${res(rel, 1, "\\%")}$`,
          ],
        );
      }
      const s = r.pick([50, 60, 100, 200, 400]);
      const ds = r.pick([0.1, 0.2, 0.5]);
      const t = r.dec(s / 9, s / 4, 1);
      const dt = r.pick([0.1, 0.2, 0.3]);
      const v = s / t;
      const dv = v * (ds / s + dt / t);
      return T(
        `${n} ${g(n, "preteče", "preteče")} progo dolžine $s = (${s} \\pm ${tx(ds)})\\ \\mathrm{m}$ v času $t = (${tx(t, 1)} \\pm ${tx(dt)})\\ \\mathrm{s}$. Kolikšna je absolutna napaka povprečne hitrosti? Zaokroži na dve decimalki.`,
        num(dv, "m/s", 2, [M(ds / dt, "Napak ne deliš med sabo; seštej relativni napaki poti in časa."), M(v * Math.abs(ds / s - dt / t), "Pri količniku se relativni napaki seštejeta, ne odštejeta."), M(v * (dt / t), "Upoštevati moraš tudi napako poti.")]),
        "Najprej izračunaj hitrost, nato relativni napaki poti in časa ter ju seštej.",
        [`s = ${s}\\ \\mathrm{m},\\ \\Delta s = ${qty(tx(ds), "m")}`, `t = ${tx(t, 1)}\\ \\mathrm{s},\\ \\Delta t = ${qty(tx(dt), "s")}`],
        ["\\Delta v"],
        ["v = \\dfrac{s}{t}", "\\delta_v = \\delta_s + \\delta_t", "\\Delta v = \\delta_v \\cdot v"],
        [
          `$v = \\dfrac{${qty(s, "m")}}{${qty(tx(t, 1), "s")}} \\approx ${qty(tx(v, 3), "m/s")}$`,
          `$\\delta_v = \\dfrac{${tx(ds)}}{${s}} + \\dfrac{${tx(dt)}}{${tx(t, 1)}} \\approx ${tx(ds / s + dt / t, 4)}$`,
          `$\\Delta v = \\delta_v \\cdot v ${res(dv, 2, "m/s")}$`,
        ],
      );
    },
  },
  {
    id: "dod-fiz-ss-sestavljanje-hitrosti",
    topics: ["FIZ-SS-1/vektorji-v-kinematiki"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const C1 = r.pick([
            { txt: (u, v, z) => `Vlak vozi s hitrostjo $${v}\\ \\mathrm{km/h}$. ${n} hodi po vagonu s hitrostjo $${u}\\ \\mathrm{km/h}$ ${z ? "v smeri vožnje" : "proti smeri vožnje"}. Kolikšna je ${g(n, "njegova", "njena")} hitrost glede na tla?`, v: [60, 160], u: [3, 6], unit: "km/h" },
            { txt: (u, v, z) => `Letalo leti s hitrostjo $${v}\\ \\mathrm{km/h}$ glede na zrak. Veter piha s hitrostjo $${u}\\ \\mathrm{km/h}$ ${z ? "v smeri leta" : "naravnost proti letalu"}. Kolikšna je hitrost letala glede na tla?`, v: [600, 900], u: [40, 150], unit: "km/h" },
            { txt: (u, v, z) => `Tekoče stopnice se gibljejo s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$. ${n} po njih hodi s hitrostjo $${tx(u)}\\ \\mathrm{m/s}$ glede na stopnice, ${z ? "v smeri gibanja stopnic" : "v nasprotni smeri"}. Kolikšna je ${g(n, "njegova", "njena")} hitrost glede na tla?`, v: [0.5, 0.8], u: [1.0, 1.6], unit: "m/s", dec: 1 },
            { txt: (u, v, z) => `Čoln pluje s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$ glede na vodo, reka teče s hitrostjo $${tx(u)}\\ \\mathrm{m/s}$. Čoln pluje ${z ? "s tokom" : "proti toku"}. Kolikšna je njegova hitrost glede na breg?`, v: [3, 6], u: [0.5, 2.5], unit: "m/s", dec: 1 },
          ]);
          const dd = C1.dec || 0;
          const v = dd ? r.dec(C1.v[0], C1.v[1], dd) : r.int(C1.v[0], C1.v[1]);
          let u = dd ? r.dec(C1.u[0], C1.u[1], dd) : r.int(C1.u[0], C1.u[1]);
          const z = r.next() < 0.5;
          const ans = z ? v + u : Math.abs(v - u);
          const un = C1.unit === "km/h" ? "km/h" : "m/s";
          return T(
            C1.txt(dd ? u : u, v, z),
            num(ans, un, null, [M(z ? v - u : v + u, z ? "Hitrosti imata isto smer, zato se seštejeta." : "Hitrosti imata nasprotni smeri, zato ju odštej.")], { tolerance: 1e-9 }),
            "Hitrosti v isti smeri seštejemo, v nasprotnih smereh odštejemo.",
            [dat("v_1", tx(v), un), dat("v_2", tx(u), un)],
            ["v"],
            [z ? "v = v_1 + v_2" : "v = |v_1 - v_2|"],
            [`Hitrosti ${z ? "kažeta v isto smer" : "kažeta v nasprotni smeri"}, zato ${z ? "ju seštejemo" : "ju odštejemo"}.`, `$v = ${qty(tx(z ? v : Math.max(v, u)), un)} ${z ? "+" : "-"} ${qty(tx(z ? u : Math.min(v, u)), un)} = ${qty(tx(ans), un)}$`],
          );
        }
        const vc = r.dec(2, 6, 1);
        const vr = r.dec(0.8, 3, 1);
        const vv = Math.hypot(vc, vr);
        const ctx = r.pick([
          `${n} vesla s čolnom pravokotno na tok reke s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$ glede na vodo. Reka teče s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$.`,
          `Plavalec plava čez reko pravokotno na breg s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$ glede na vodo, voda teče s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$.`,
          `Dron leti proti severu s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$ glede na zrak, veter piha proti vzhodu s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$.`,
        ]);
        return T(
          `${ctx} Kolikšna je velikost hitrosti glede na tla? Zaokroži na dve decimalki.`,
          num(vv, "m/s", 2, [M(vc + vr, "Hitrosti sta pravokotni, zato ju ne smeš kar sešteti; seštej ju kot vektorja."), M(Math.abs(vc - vr), "Hitrosti sta pravokotni – uporabi Pitagorov izrek.")]),
          "Pravokotni hitrosti seštej kot vektorja: rezultanta je hipotenuza pravokotnega trikotnika.",
          [dat("v_1", tx(vc), "m/s"), dat("v_2", tx(vr), "m/s")],
          ["v"],
          ["v = \\sqrt{v_1^2 + v_2^2}"],
          [`$v^2 = (${tx(vc)})^2 + (${tx(vr)})^2\\ \\mathrm{m^2/s^2} = ${tx(vc * vc + vr * vr, 2)}\\ \\mathrm{m^2/s^2}$`, `$v = \\sqrt{${tx(vc * vc + vr * vr, 2)}}\\ \\mathrm{m/s} ${res(vv, 2, "m/s")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.55) {
          const d = r.int(30, 200);
          const vc = r.dec(1.5, 5, 1);
          const vr = r.dec(0.5, 2.5, 1);
          const x = (vr * d) / vc;
          const who = r.pick([`${n} s čolnom`, "Trajekt", `${n} s kajakom`, "Plavalec"]);
          return T(
            `${who} prečka ${d} m široko reko. Glede na vodo se giblje s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$ pravokotno na breg, reka teče s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$. Koliko metrov dolvodno od izhodišča pristane na drugem bregu? Zaokroži na eno decimalko.`,
            num(x, "m", 1, [M((vc * d) / vr, "Si zamenjal hitrosti? Čas prečkanja določa hitrost pravokotno na breg."), M(Math.hypot(d, x), "To je celotna prepotovana pot, ne odmik vzdolž brega.")]),
            "Najprej izračunaj čas prečkanja iz širine reke in hitrosti pravokotno na breg; v tem času tok čoln odnaša.",
            [dat("d", d, "m"), dat("v_c", tx(vc), "m/s"), dat("v_r", tx(vr), "m/s")],
            ["x"],
            ["t = \\dfrac{d}{v_c}", "x = v_r \\cdot t"],
            [`$t = \\dfrac{d}{v_c} = \\dfrac{${qty(d, "m")}}{${qty(tx(vc), "m/s")}} ${res(d / vc, 2, "s")}$`, `$x = v_r \\cdot t = \\dfrac{v_r d}{v_c} = \\dfrac{${tx(vr)} \\cdot ${d}}{${tx(vc)}}\\ \\mathrm{m} ${res(x, 1, "m")}$`],
          );
        }
        const v = r.int(150, 300);
        const u = r.int(30, 90);
        const tmin = r.pick([20, 30, 40, 45, 50, 90]);
        const t = tmin / 60;
        const s = Math.hypot(v * t, u * t);
        const k = dodatnaMesta((e) => roundHalfUp(s / t, 2 + e) * roundHalfUp(t, 4 + e), s, 1);
        return T(
          `Malo letalo leti proti severu s hitrostjo $${v}\\ \\mathrm{km/h}$ glede na zrak. Veter piha proti vzhodu s hitrostjo $${u}\\ \\mathrm{km/h}$. Kako daleč od vzletišča je letalo po $${tmin}\\ \\mathrm{min}$? Zaokroži na eno decimalko.`,
          num(s, "km", 1, [M((v + u) * t, "Hitrosti sta pravokotni; ne seštej ju kot števili."), M(Math.hypot(v, u) * tmin, "Si čas pretvoril v ure?"), M(v * t, "Upoštevati moraš tudi zanašanje zaradi vetra.")]),
          "Določi hitrost letala glede na tla (pravokotni hitrosti), nato pot v danem času; čas pretvori v ure.",
          [dat("v_1", v, "km/h"), dat("v_2", u, "km/h"), dat("t", tmin, "min")],
          ["s"],
          ["v = \\sqrt{v_1^2 + v_2^2}", "s = v \\cdot t"],
          [`$t = ${tmin}\\ \\mathrm{min} ${eq(t, 4 + k)} ${qty(tx(t, 4 + k), "h")}$`, `$v = \\sqrt{${v}^2 + ${u}^2}\\ \\mathrm{km/h} ${res(s / t, 2 + k, "km/h")}$`, `$s = v \\cdot t ${res(s, 1, "km")}$`],
        );
      }
      const kind = r.pick(["cas", "kot", "dez"]);
      if (kind === "dez") {
        const vd = r.dec(4, 9, 1);
        const vk = r.int(30, 90);
        const vms = vk / 3.6;
        const kt = mestaZa(vms / vd, 3, (y) => todeg(Math.atan(y)), 1), kv = mestaZa(vms, 2, (y) => y / vd, kt);
        const phi = todeg(Math.atan(vms / vd));
        return T(
          `Dežne kaplje padajo navpično s hitrostjo $${tx(vd)}\\ \\mathrm{m/s}$. ${n} se vozi v avtu s hitrostjo $${vk}\\ \\mathrm{km/h}$. Pod kolikšnim kotom glede na navpičnico vidi sledi kapelj na stranskem steklu? Zaokroži na eno decimalko.`,
          num(phi, "°", 1, [M(90 - phi, "To je kot glede na vodoravnico, sprašujemo po kotu glede na navpičnico."), M(todeg(Math.atan(vk / vd)), "Si hitrost avta pretvoril v m/s?")]),
          "Glede na avto ima kaplja dve pravokotni komponenti hitrosti: navpično hitrost padanja in vodoravno hitrost, ki je enaka hitrosti avta (v nasprotni smeri).",
          [dat("v_k", tx(vd), "m/s"), dat("v_a", vk, "km/h")],
          ["\\varphi"],
          ["\\tan\\varphi = \\dfrac{v_a}{v_k}"],
          [`$v_a = ${vk}\\ \\mathrm{km/h} ${eq(vms, kv)} ${qty(tx(vms, kv), "m/s")}$`, `$\\tan\\varphi = \\dfrac{${tx(vms, kv)}}{${tx(vd)}} \\approx ${tx(vms / vd, kt)}$`, `$\\varphi ${resd(phi, 1)}$`],
        );
      }
      const d = r.int(40, 150);
      const vc = r.dec(2.5, 5, 1);
      const vr = r.dec(0.6, Math.min(2.2, vc - 0.6), 1);
      const vp = Math.sqrt(vc * vc - vr * vr);
      if (kind === "cas") {
        const t = d / vp;
        const k = mestaZa(vp, 3, (y) => d / y, 1);
        return T(
          `${n} želi s čolnom prečkati ${d} m široko reko tako, da pristane natančno nasproti izhodišča. Glede na vodo vesla s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$, reka teče s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$. Koliko časa traja prečkanje? Zaokroži na eno decimalko.`,
          num(t, "s", 1, [M(d / vc, "Čoln mora biti obrnjen delno proti toku, zato je njegova hitrost pravokotno na breg manjša od hitrosti glede na vodo."), M(d / Math.hypot(vc, vr), "Hitrost glede na breg je tu krajša kateta, ne hipotenuza."), M(d / (vc - vr), "Hitrosti nista vzporedni; uporabi Pitagorov izrek.")]),
          "Hitrost glede na vodo je hipotenuza: ena kateta izniči tok, druga kaže pravokotno čez reko.",
          [dat("d", d, "m"), dat("v_c", tx(vc), "m/s"), dat("v_r", tx(vr), "m/s")],
          ["t"],
          ["v_\\perp = \\sqrt{v_c^2 - v_r^2}", "t = \\dfrac{d}{v_\\perp}"],
          [`$v_\\perp = \\sqrt{(${tx(vc)})^2 - (${tx(vr)})^2}\\ \\mathrm{m/s} ${res(vp, k, "m/s")}$`, `$t = \\dfrac{${qty(d, "m")}}{${qty(tx(vp, k), "m/s")}} ${res(t, 1, "s")}$`],
        );
      }
      const a = todeg(Math.asin(vr / vc));
      return T(
        `Čoln pluje s hitrostjo $${tx(vc)}\\ \\mathrm{m/s}$ glede na vodo, reka teče s hitrostjo $${tx(vr)}\\ \\mathrm{m/s}$. Za kolikšen kot glede na smer, pravokotno na breg, mora krmar obrniti čoln proti toku, da bo plul naravnost čez reko? Zaokroži na eno decimalko.`,
        num(a, "°", 1, [M(todeg(Math.atan(vr / vc)), "Hitrost glede na vodo je hipotenuza, zato uporabi sinus, ne tangensa."), M(90 - a, "To je kot glede na breg; sprašujemo po kotu glede na pravokotnico na breg.")]),
        "Nariši trikotnik hitrosti: hitrost čolna glede na vodo je hipotenuza, hitrost toka je kateta nasproti iskanemu kotu.",
        [dat("v_c", tx(vc), "m/s"), dat("v_r", tx(vr), "m/s")],
        ["\\alpha"],
        ["\\sin\\alpha = \\dfrac{v_r}{v_c}"],
        [`$\\sin\\alpha = \\dfrac{${tx(vr)}}{${tx(vc)}} ${eq(vr / vc, 4)} ${tx(vr / vc, mestaZa(vr / vc, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\alpha ${resd(a, 1)}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-vodoravni-met",
    topics: ["FIZ-SS-1/vektorji-v-kinematiki"],
    gen(level, r) {
      const n = ime(r);
      const W = r.pick([
        { h: [0.7, 1.2], to: "na tla", t: (h, v) => `Kroglica se s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$ odkotali z roba $${tx(h)}\\ \\mathrm{m}$ visoke mize.` },
        { h: [5, 25], to: "v vodo", t: (h, v) => `${n} z mostu, ki je $${tx(h)}\\ \\mathrm{m}$ nad vodo, vrže kamen vodoravno s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$.` },
        { h: [3, 12], to: "na tla", t: (h, v) => `Z balkona v višini $${tx(h)}\\ \\mathrm{m}$ ${n} vrže žogo vodoravno s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$.` },
        { h: [20, 60], to: "v vodo", t: (h, v) => `Iz $${tx(h)}\\ \\mathrm{m}$ visoke pečine skakalec v vodo odskoči vodoravno s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$.` },
        { h: [0.8, 1.6], to: "na tla", t: (h, v) => `Curek vode brizga vodoravno iz cevi v višini $${tx(h)}\\ \\mathrm{m}$ s hitrostjo $${tx(v)}\\ \\mathrm{m/s}$.` },
      ]);
      const h = r.dec(W.h[0], W.h[1], 1);
      const v0 = r.dec(1.5, 12, 1);
      const t = Math.sqrt((2 * h) / GZ);
      const gi = [dat("h", tx(h), "m"), dat("v_0", tx(v0), "m/s"), K.g];
      if (level === 1) {
        if (r.next() < 0.6) {
          return T(
            `${W.t(h, v0)} Koliko časa je v zraku? Zračni upor zanemari. Zaokroži na dve decimalki.`,
            num(t, "s", 2, [M(Math.sqrt(h / GZ), "Si pozabil faktor 2 v enačbi $h = \\frac{g t^2}{2}$?"), M((2 * h) / GZ, "Pozabil si koreniti."), M(h / v0, "Vodoravna hitrost ne vpliva na čas padanja; določa ga le višina.")]),
            "V navpični smeri telo prosto pada (začetna navpična hitrost je 0), vodoravna hitrost na čas padanja ne vpliva.",
            gi,
            ["t"],
            ["h = \\dfrac{g t^2}{2}", "t = \\sqrt{\\dfrac{2h}{g}}"],
            [`$t^2 = \\dfrac{2h}{g} = \\dfrac{2 \\cdot ${qty(tx(h), "m")}}{${qty(G_TEX, "m/s^2")}} \\approx ${tx(t * t, 4)}\\ \\mathrm{s^2}$`, `$t = \\sqrt{${tx(t * t, 4)}\\ \\mathrm{s^2}} ${res(t, 2, "s")}$`],
          );
        }
        const tt = r.dec(0.4, 3, 1);
        const hh = (GZ * tt * tt) / 2;
        return T(
          `${n} vrže kamen vodoravno z vrha stolpa. Kamen pade na tla po $${tx(tt)}\\ \\mathrm{s}$. Kako visok je stolp? Zračni upor zanemari. Zaokroži na eno decimalko.`,
          num(hh, "m", 1, [M(GZ * tt * tt, "Si pozabil deliti z 2?"), M(GZ * tt, "To je navpična hitrost ob padcu, ne višina.")]),
          "Navpično gibanje je prosti pad: $h = \\dfrac{g t^2}{2}$.",
          [dat("t", tx(tt), "s"), K.g],
          ["h"],
          ["h = \\dfrac{g t^2}{2}"],
          [`$t^2 = (${qty(tx(tt), "s")})^2 = ${qty(tx(tt * tt, 2), "s^2")}$`, `$h = \\dfrac{${G_TEX} \\cdot ${tx(tt * tt, 2)}}{2}\\ \\mathrm{m} ${res(hh, 1, "m")}$`],
        );
      }
      const D = v0 * t;
      const k = mestaZa(t, 3, (y) => v0 * y, 2);
      if (level === 2) {
        return T(
          `${W.t(h, v0)} Kako daleč (vodoravno) od mesta meta pade? Zračni upor zanemari. Zaokroži na dve decimalki.`,
          num(D, "m", 2, [M(v0 * Math.sqrt(h / GZ), "Si pozabil faktor 2 pri računanju časa padanja?"), M(v0 * ((2 * h) / GZ), "Čas padanja dobiš s korenjenjem."), M(h, "Domet ni enak višini; izračunaj čas padanja in ga pomnoži z vodoravno hitrostjo.")]),
          "Najprej iz višine izračunaj čas padanja; v tem času se telo vodoravno giblje enakomerno.",
          gi,
          ["D"],
          ["t = \\sqrt{\\dfrac{2h}{g}}", "D = v_0 \\cdot t"],
          [`$t = \\sqrt{\\dfrac{2 \\cdot ${qty(tx(h), "m")}}{${qty(G_TEX, "m/s^2")}}} ${res(t, k, "s")}$`, `$D = v_0 \\cdot t = ${qty(tx(v0), "m/s")} \\cdot ${qty(tx(t, k), "s")} ${res(D, 2, "m")}$`],
        );
      }
      const kind = r.pick(["hitrost", "kot", "obratno"]);
      if (kind === "hitrost") {
        const vy = GZ * t;
        const v = Math.hypot(v0, vy);
        const k = mestaZa(vy, 2, (y) => Math.hypot(v0, y), 1);
        return T(
          `${W.t(h, v0)} S kolikšno hitrostjo prileti ${W.to}? Zračni upor zanemari. Zaokroži na eno decimalko.`,
          num(v, "m/s", 1, [M(v0 + vy, "Komponenti hitrosti sta pravokotni – ne seštej ju kot števili."), M(vy, "Upoštevati moraš tudi vodoravno komponento hitrosti."), M(Math.sqrt(GZ * h + v0 * v0), "Navpična komponenta je $v_y = \\sqrt{2gh}$; si pozabil faktor 2?")]),
          "Vodoravna komponenta hitrosti se ne spreminja, navpično pa telo prosto pada. Komponenti nato sestavi.",
          gi,
          ["v"],
          ["v_y = \\sqrt{2 g h}", "v = \\sqrt{v_0^2 + v_y^2}"],
          [`$v_y = \\sqrt{2 \\cdot ${G_TEX} \\cdot ${tx(h)}}\\ \\mathrm{m/s} ${res(vy, k, "m/s")}$`, `$v = \\sqrt{(${tx(v0)})^2 + (${tx(vy, k)})^2}\\ \\mathrm{m/s} ${res(v, 1, "m/s")}$`],
        );
      }
      if (kind === "kot") {
        const vy = GZ * t;
        const phi = todeg(Math.atan(vy / v0));
        const kt = mestaZa(vy / v0, 3, (y) => todeg(Math.atan(y)), 1), kv = mestaZa(vy, 2, (y) => y / v0, kt);
        return T(
          `${W.t(h, v0)} Pod kolikšnim kotom glede na vodoravnico prileti ${W.to}? Zračni upor zanemari. Zaokroži na eno decimalko.`,
          num(phi, "°", 1, [M(90 - phi, "To je kot glede na navpičnico."), M(todeg(Math.atan(h / D)), "Kot hitrosti ni enak kotu zveznice med točko meta in točko pristanka.")]),
          "Izračunaj navpično komponento hitrosti ob pristanku; kot določa razmerje med navpično in vodoravno komponento.",
          gi,
          ["\\varphi"],
          ["v_y = \\sqrt{2 g h}", "\\tan\\varphi = \\dfrac{v_y}{v_0}"],
          [`$v_y = \\sqrt{2 \\cdot ${G_TEX} \\cdot ${tx(h)}}\\ \\mathrm{m/s} ${res(vy, kv, "m/s")}$`, `$\\tan\\varphi = \\dfrac{${tx(vy, kv)}}{${tx(v0)}} \\approx ${tx(vy / v0, kt)}$`, `$\\varphi ${resd(phi, 1)}$`],
        );
      }
      const hh = r.dec(1.5, 6, 1);
      const DD = r.dec(2, 10, 1);
      const th = Math.sqrt((2 * hh) / GZ);
      const vv = DD / th;
      const mest = mestaZa(th, 3, (y) => DD / y, 2);
      const ctx = r.pick([
        `${n} želi s kamnom, vrženim vodoravno z višine $${tx(hh)}\\ \\mathrm{m}$, zadeti pločevinko, ki je vodoravno oddaljena $${tx(DD)}\\ \\mathrm{m}$.`,
        `Žoga se odbije z vodoravne strehe garaže, ki je visoka $${tx(hh)}\\ \\mathrm{m}$, in pade na tla $${tx(DD)}\\ \\mathrm{m}$ od roba.`,
        `Teniška žogica zapusti lopar vodoravno na višini $${tx(hh)}\\ \\mathrm{m}$ in pade na tla $${tx(DD)}\\ \\mathrm{m}$ daleč.`,
      ]);
      return T(
        `${ctx} Kolikšna je bila vodoravna začetna hitrost? Zračni upor zanemari. Zaokroži na dve decimalki.`,
        num(vv, "m/s", 2, [M(DD / Math.sqrt(hh / GZ), "Si pozabil faktor 2 pri času padanja?"), M(Math.sqrt(2 * GZ * hh), "To je navpična hitrost ob pristanku, ne vodoravna začetna hitrost.")]),
        "Čas leta določa le višina. Ko ga poznaš, iz dometa izračunaš vodoravno hitrost.",
        [dat("h", tx(hh), "m"), dat("D", tx(DD), "m"), K.g],
        ["v_0"],
        ["t = \\sqrt{\\dfrac{2h}{g}}", "v_0 = \\dfrac{D}{t}"],
        [`$t = \\sqrt{\\dfrac{2 \\cdot ${tx(hh)}}{${G_TEX}}}\\ \\mathrm{s} ${res(th, mest, "s")}$`, `$v_0 = \\dfrac{D}{t} = \\dfrac{${qty(tx(DD), "m")}}{${qty(tx(th, mest), "s")}} ${res(vv, 2, "m/s")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-sile",
    topics: ["FIZ-SS-1/sile"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        const kind = r.pick(["pravokotni", "komponenta", "komponenta", "vrste"]);
        if (kind === "vrste") {
          const S = r.pick([
            { body: "Knjiga miruje na mizi.", ok: "sila mize na knjigo (sila podlage)", pair: "sila knjige na mizo", earth: "sila, s katero knjiga privlači Zemljo" },
            { body: "Svetilka visi na vrvici in miruje.", ok: "sila vrvice na svetilko", pair: "sila svetilke na vrvico", earth: "sila, s katero svetilka privlači Zemljo" },
            { body: "Lesena kocka plava na vodi in miruje.", ok: "vzgon (sila vode na kocko)", pair: "sila kocke na vodo", earth: "sila, s katero kocka privlači Zemljo" },
            { body: "Jabolko visi na veji in miruje.", ok: "sila peclja na jabolko", pair: "sila jabolka na pecelj", earth: "sila, s katero jabolko privlači Zemljo" },
          ]);
          return {
            ...T(
              `${S.body} Katera sila uravnovesi težo tega telesa?`,
              choice(r, S.ok, [
                [S.pair, "Ta sila deluje na drugo telo; je par sile podlage po 3. Newtonovem zakonu, zato ne more uravnovesiti teže."],
                [S.earth, "To je par teže po 3. Newtonovem zakonu in deluje na Zemljo, ne na telo."],
                ["nobena, telo miruje, ker nanj ne deluje nobena sila", "Telo miruje, ker je vsota sil nanj enaka nič – teža deluje vedno."],
              ]),
              "Uravnovesita se lahko le sili, ki delujeta na isto telo. Poišči, katero drugo telo se tega telesa dotika.",
              ["\\text{stanje telesa} = \\text{miruje}"],
              ["\\text{sila, ki uravnovesi težo}"],
              ["\\sum \\vec F = 0 \\ \\text{(telo miruje)}"],
              ["Telo miruje, zato je vsota vseh sil nanj nič.", "Na telo delujeta teža (navzdol) in sila telesa, ki se ga dotika (navzgor).", `Težo uravnovesi: ${S.ok}.`],
            ),
          };
        }
        if (kind === "pravokotni") {
          const F1 = r.int(3, 40) * 10;
          const F2 = r.int(3, 40) * 10;
          const R = Math.hypot(F1, F2);
          const ctx = r.pick([`Dva vlačilca vlečeta ladjo s silama $${F1}\\ \\mathrm{N}$ in $${F2}\\ \\mathrm{N}$, ki sta pravokotni.`, `${n} in prijatelj vlečeta sani z vrvema; sili $${F1}\\ \\mathrm{N}$ in $${F2}\\ \\mathrm{N}$ oklepata pravi kot.`, `Na zaboj delujeta vodoravni sili $${F1}\\ \\mathrm{N}$ proti vzhodu in $${F2}\\ \\mathrm{N}$ proti severu.`]);
          return T(
            `${ctx} Kolikšna je velikost rezultante? Zaokroži na celo število.`,
            num(R, "N", 0, [M(F1 + F2, "Sili nista vzporedni – ne seštej ju kot števili."), M(Math.abs(F1 - F2), "Sili sta pravokotni, ne nasprotni; uporabi Pitagorov izrek.")]),
            "Pravokotni sili sta kateti, rezultanta je hipotenuza.",
            [dat("F_1", F1, "N"), dat("F_2", F2, "N")],
            ["F_r"],
            ["F_r = \\sqrt{F_1^2 + F_2^2}"],
            [`$F_r^2 = ${F1}^2 + ${F2}^2\\ \\mathrm{N^2} = ${F1 * F1 + F2 * F2}\\ \\mathrm{N^2}$`, `$F_r = \\sqrt{${F1 * F1 + F2 * F2}}\\ \\mathrm{N} ${res(R, 0, "N")}$`],
          );
        }
        const F = r.int(20, 300);
        const a = r.pick([15, 20, 25, 30, 35, 40, 45, 50, 60]);
        const hor = r.next() < 0.6;
        const val = hor ? F * Math.cos(rad(a)) : F * Math.sin(rad(a));
        const ctx = r.pick([`${n} vleče kovček za ročaj s silo $${F}\\ \\mathrm{N}$, ki z vodoravnico oklepa kot $${a}^\\circ$.`, `${n} vleče sani z vrvjo, ki je nagnjena za $${a}^\\circ$ glede na tla; sila vrvi je $${F}\\ \\mathrm{N}$.`, `Na zaboj deluje poševna sila $${F}\\ \\mathrm{N}$ pod kotom $${a}^\\circ$ nad vodoravnico.`]);
        return T(
          `${ctx} Kolikšna je ${hor ? "vodoravna" : "navpična"} komponenta te sile? Zaokroži na eno decimalko.`,
          num(val, "N", 1, [M(hor ? F * Math.sin(rad(a)) : F * Math.cos(rad(a)), hor ? "Vodoravna komponenta leži ob kotu z vodoravnico, zato uporabi kosinus." : "Navpična komponenta leži nasproti kota z vodoravnico, zato uporabi sinus."), M(F, "Sila je poševna, zato je komponenta manjša od sile.")]),
          "Silo razstavi na komponenti: komponenta ob kotu je $F\\cos\\alpha$, nasproti kota pa $F\\sin\\alpha$.",
          [dat("F", F, "N"), `\\alpha = ${a}^\\circ`],
          [hor ? "F_x" : "F_y"],
          [hor ? "F_x = F \\cos\\alpha" : "F_y = F \\sin\\alpha"],
          [`$${hor ? "F_x = F \\cos\\alpha" : "F_y = F \\sin\\alpha"} = ${qty(F, "N")} \\cdot ${hor ? "\\cos" : "\\sin"} ${a}^\\circ$`, `$${hor ? "F_x" : "F_y"} = ${F} \\cdot ${tx(val / F, mestaZa(val / F, 4, (y) => F * y, 1))}\\ \\mathrm{N} ${res(val, 1, "N")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const F1 = r.int(2, 30) * 5;
          const F2 = r.int(2, 30) * 5;
          const phi = r.pick([30, 45, 60, 120, 135, 150]);
          const R = Math.sqrt(F1 * F1 + F2 * F2 + 2 * F1 * F2 * Math.cos(rad(phi)));
          return T(
            `Na kavelj delujeta sili $F_1 = ${F1}\\ \\mathrm{N}$ in $F_2 = ${F2}\\ \\mathrm{N}$, ki oklepata kot $${phi}^\\circ$. Kolikšna je velikost rezultante? Zaokroži na eno decimalko.`,
            num(R, "N", 1, [M(F1 + F2, "Rezultanta je enaka vsoti velikosti le, če sili kažeta v isto smer."), M(Math.hypot(F1, F2), "Sili nista pravokotni, zato Pitagorov izrek ne zadošča."), M(Math.sqrt(F1 * F1 + F2 * F2 - 2 * F1 * F2 * Math.cos(rad(phi))), "Kot med silama ni kot v trikotniku sil; v kosinusnem izreku je tu predznak +.")]),
            "Sili sestavi s paralelogramom; velikost diagonale dobiš s kosinusnim izrekom.",
            [dat("F_1", F1, "N"), dat("F_2", F2, "N"), `\\varphi = ${phi}^\\circ`],
            ["F_r"],
            ["F_r = \\sqrt{F_1^2 + F_2^2 + 2F_1F_2\\cos\\varphi}"],
            [`$\\cos ${phi}^\\circ ${eq(Math.cos(rad(phi)), 4)} ${tx(Math.cos(rad(phi)), 4)}$`, `$F_r^2 = ${F1}^2 + ${F2}^2 + 2 \\cdot ${F1} \\cdot ${F2} \\cdot ${tx(Math.cos(rad(phi)), 4)}\\ \\mathrm{N^2} \\approx ${tx(R * R, 1)}\\ \\mathrm{N^2}$`, `$F_r ${res(R, 1, "N")}$`],
          );
        }
        const m = r.dec(5, 40, 1);
        const F = r.int(20, 120);
        const a = r.pick([20, 25, 30, 35, 40, 45]);
        const acc = (F * Math.cos(rad(a))) / m;
        const k = mestaZa(acc * m, 2, (y) => y / m, 2);
        return T(
          `${n} na ledu vleče sani z maso $${tx(m)}\\ \\mathrm{kg}$ z vrvjo, ki z vodoravnico oklepa kot $${a}^\\circ$. Sila vrvi je $${F}\\ \\mathrm{N}$. Kolikšen je pospešek sani? Trenje zanemari. Zaokroži na dve decimalki.`,
          num(acc, "m/s²", 2, [M(F / m, "Sani pospešuje le vodoravna komponenta sile vrvi."), M((F * Math.sin(rad(a))) / m, "Vodoravna komponenta je ob kotu z vodoravnico – uporabi kosinus.")]),
          "Silo vrvi razstavi; sani pospešuje le njena vodoravna komponenta.",
          [dat("m", tx(m), "kg"), dat("F", F, "N"), `\\alpha = ${a}^\\circ`],
          ["a"],
          ["F_x = F\\cos\\alpha", "a = \\dfrac{F_x}{m}"],
          [`$F_x = ${F} \\cdot \\cos ${a}^\\circ\\ \\mathrm{N} ${res(acc * m, k, "N")}$`, `$a = \\dfrac{${qty(tx(acc * m, k), "N")}}{${qty(tx(m), "kg")}} ${res(acc, 2, "m/s^2")}$`],
        );
      }
      if (r.next() < 0.5) {
        const m = r.dec(1, 12, 1);
        const a = r.pick([5, 8, 10, 12, 15, 20, 25, 30]);
        const Tn = (m * GZ) / (2 * Math.sin(rad(a)));
        const e = dodatnaMesta((i) => roundHalfUp(m * GZ, 2 + i) / (2 * roundHalfUp(Math.sin(rad(a)), 4 + i)), Tn, 0);
        const ctx = r.pick([`Svetilka z maso $${tx(m)}\\ \\mathrm{kg}$ visi na sredi žice, napete med dvema drogovoma.`, `Na sredi vrvi za perilo visi moker plašč z maso $${tx(m)}\\ \\mathrm{kg}$.`, `Prometni znak z maso $${tx(m)}\\ \\mathrm{kg}$ visi na sredi jeklenice med dvema stavbama.`]);
        return T(
          `${ctx} Vsaka polovica je nagnjena za $${a}^\\circ$ glede na vodoravnico. Kolikšna je sila v vsaki polovici? Zaokroži na celo število.`,
          num(Tn, "N", 0, [M((m * GZ) / 2, "Vsaka polovica je poševna; navpično težo nosita le navpični komponenti."), M((m * GZ) / (2 * Math.cos(rad(a))), "Kot je merjen od vodoravnice, zato je navpična komponenta $F\\sin\\alpha$."), M(m * GZ, "Težo si delita dve polovici.")]),
          "Telo miruje: navpični komponenti obeh sil skupaj uravnovesita težo. Nariši trikotnik sil.",
          [dat("m", tx(m), "kg"), `\\alpha = ${a}^\\circ`, K.g],
          ["F"],
          ["F_g = m g", "2F\\sin\\alpha = F_g"],
          [`$F_g = ${tx(m)} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(m * GZ, mestaIzpisa(m * GZ, 2, 2 + e), "N")}$`, `$F = \\dfrac{F_g}{2\\sin\\alpha} = \\dfrac{${qty(tx(m * GZ, mestaIzpisa(m * GZ, 2, 2 + e)), "N")}}{2 \\cdot ${tx(Math.sin(rad(a)), 4 + e)}} ${res(Tn, 0, "N")}$`],
        );
      }
      const m = r.dec(20, 120, 0);
      const Fmax = r.int(Math.ceil(m * GZ * 0.2), Math.floor(m * GZ * 0.8));
      const alpha = todeg(Math.asin(Fmax / (m * GZ)));
      const ks = mestaZa(Fmax / (m * GZ), 4, (y) => todeg(Math.asin(y)), 1), kg = mestaZa(m * GZ, 1, (y) => Fmax / y, ks);
      const ctx = r.pick([`Voziček z maso $${m}\\ \\mathrm{kg}$ stoji na gladkem klancu, privezan z vrvjo, vzporedno s klancem.`, `Zaboj z maso $${m}\\ \\mathrm{kg}$ na gladki rampi drži vrv, napeta vzporedno z rampo.`]);
      return T(
        `${ctx} Vrv zdrži največ $${Fmax}\\ \\mathrm{N}$. Kolikšen je največji naklon klanca, pri katerem vrv še ne poči? Trenje zanemari. Zaokroži na eno decimalko.`,
        num(alpha, "°", 1, [M(todeg(Math.acos(Fmax / (m * GZ))), "Komponenta teže vzdolž klanca je $mg\\sin\\alpha$, ne $mg\\cos\\alpha$."), M(todeg(Math.atan(Fmax / (m * GZ))), "Uporabi sinus, ker je sila vrvi enaka komponenti teže vzdolž klanca $mg\\sin\\alpha$.")]),
        "Teža se na klancu razstavi na komponento vzdolž klanca in pravokotno nanj. Vrv drži komponento vzdolž klanca.",
        [dat("m", m, "kg"), dat("F_{max}", Fmax, "N"), K.g],
        ["\\alpha"],
        ["F_\\parallel = m g \\sin\\alpha", "\\sin\\alpha = \\dfrac{F_{max}}{m g}"],
        [`$m g = ${m} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(m * GZ, kg, "N")}$`, `$\\sin\\alpha = \\dfrac{${Fmax}}{${tx(m * GZ, kg)}} \\approx ${tx(Fmax / (m * GZ), ks)}$`, `$\\alpha ${resd(alpha, 1)}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-trenje",
    topics: ["FIZ-SS-1/trenje"],
    gen(level, r) {
      const n = ime(r);
      const PAR = [
        { what: "lesen zaboj", acc: "lesen zaboj", on: "lesenih tleh", kl: 0.5, kt: 0.3 },
        { what: "kovinska omara", acc: "kovinsko omaro", on: "betonskih tleh", kl: 0.6, kt: 0.45, z: true },
        { what: "kartonska škatla", acc: "kartonsko škatlo", on: "linoleju", kl: 0.4, kt: 0.3, z: true },
        { what: "zaboj s knjigami", acc: "zaboj s knjigami", on: "parketu", kl: 0.45, kt: 0.35 },
        { what: "pralni stroj", acc: "pralni stroj", on: "keramičnih ploščicah", kl: 0.55, kt: 0.4 },
      ];
      const P = r.pick(PAR);
      const m = r.int(10, 80);
      const Fg = m * GZ;
      if (level === 1) {
        if (r.next() < 0.5) {
          const F = P.kt * Fg;
          const k = mestaZa(Fg, 1, (y) => P.kt * y, 0);
          return T(
            `${P.acc[0].toUpperCase() + P.acc.slice(1)} z maso $${m}\\ \\mathrm{kg}$ potiskamo po ${P.on} s stalno hitrostjo. Koeficient trenja je $${tx(P.kt)}$. S kolikšno vodoravno silo ${P.z ? "jo" : "ga"} potiskamo? Zaokroži na celo število.`,
            num(F, "N", 0, [M(P.kt * m, "Sila trenja je sorazmerna sili podlage (teži), ne masi; pomnoži še z $g$."), M(Fg, "Pri stalni hitrosti je potisna sila enaka sili trenja, ne teži.")]),
            "Pri stalni hitrosti je vsota sil nič, zato je potisna sila enaka sili trenja.",
            [dat("m", m, "kg"), `k_{tr} = ${tx(P.kt)}`, K.g],
            ["F"],
            ["F = F_{tr} = k_{tr} \\cdot F_N = k_{tr}\\, m g"],
            [`$F_N = m g = ${m} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(Fg, k, "N")}$`, `$F = k_{tr} F_N = ${tx(P.kt)} \\cdot ${qty(tx(Fg, k), "N")} ${res(F, 0, "N")}$`],
          );
        }
        const k = r.dec(0.15, 0.7, 2);
        const F = roundHalfUp(k * Fg, 0);
        const kk = F / Fg;
        return T(
          `${n} z vzmetno tehtnico enakomerno vleče ${P.acc} z maso $${m}\\ \\mathrm{kg}$ po vodoravnih tleh. Tehtnica kaže $${F}\\ \\mathrm{N}$. Kolikšen je koeficient trenja? Zaokroži na dve decimalki.`,
          num(kk, "", 2, [M(F / m, "Silo trenja deli s silo podlage (težo), ne z maso."), M(Fg / F, "Si delil v obratnem vrstnem redu?")]),
          "Pri enakomernem gibanju je sila tehtnice enaka sili trenja. Koeficient je razmerje med silo trenja in silo podlage.",
          [dat("m", m, "kg"), dat("F_{tr}", F, "N"), K.g],
          ["k_{tr}"],
          ["k_{tr} = \\dfrac{F_{tr}}{F_N},\\ F_N = m g"],
          [`$F_N = ${m} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(Fg, 1, "N")}$`, `$k_{tr} = \\dfrac{${F}}{${tx(Fg, 1)}} ${eq(kk, 2)} ${tx(kk, 2)}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["lepenje", "pospesek", "zavora"]);
        if (kind === "lepenje") {
          const Fmax = P.kl * Fg;
          const F = r.int(Math.ceil(0.25 * Fmax), Math.floor(0.9 * Fmax));
          return T(
            `${n} z vodoravno silo $${F}\\ \\mathrm{N}$ potiska ${P.acc} z maso $${m}\\ \\mathrm{kg}$ po ${P.on}, a se ta ne premakne. Koeficient lepenja je $${tx(P.kl)}$. Kolikšna je sila lepenja na predmet?`,
            num(F, "N", null, [M(Fmax, "To je največja možna sila lepenja; dejanska je le tolikšna, da uravnovesi potisno silo."), M(P.kt * Fg, "Telo miruje, zato ne gre za trenje pri drsenju.")], { tolerance: 1e-9 }),
            "Najprej izračunaj največjo možno silo lepenja in jo primerjaj s potisno silo. Ker predmet miruje, je vsota sil nič.",
            [dat("F", F, "N"), dat("m", m, "kg"), `k_l = ${tx(P.kl)}`, K.g],
            ["F_l"],
            ["F_{l,max} = k_l\\, m g", "F_l = F \\ \\text{(če } F < F_{l,max})"],
            [`$F_{l,max} = ${tx(P.kl)} \\cdot ${m} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(Fmax, 1, "N")}$`, `$F = ${qty(F, "N")} < F_{l,max}$, zato predmet miruje.`, `Vsota sil je nič: $F_l = F = ${qty(F, "N")}$`],
          );
        }
        if (kind === "pospesek") {
          const Ft = P.kt * Fg;
          const F = r.int(Math.ceil(Ft * 1.15), Math.floor(Ft * 2));
          const a = (F - Ft) / m;
          const kf = mestaZa(F - Ft, 1, (y) => y / m, 2);
          return T(
            `${n} vleče ${P.acc} z maso $${m}\\ \\mathrm{kg}$ po ${P.on} z vodoravno silo $${F}\\ \\mathrm{N}$. Koeficient trenja je $${tx(P.kt)}$. Kolikšen je pospešek? Zaokroži na dve decimalki.`,
            num(a, "m/s²", 2, [M(F / m, "Pozabil si odšteti silo trenja."), M((F + Ft) / m, "Sila trenja nasprotuje gibanju, zato jo odštej.")]),
            "Izračunaj silo trenja, nato rezultanto sil in iz nje pospešek.",
            [dat("m", m, "kg"), dat("F", F, "N"), `k_{tr} = ${tx(P.kt)}`, K.g],
            ["a"],
            ["F_{tr} = k_{tr}\\, m g", "a = \\dfrac{F - F_{tr}}{m}"],
            [`$F_{tr} = ${tx(P.kt)} \\cdot ${m} \\cdot ${G_TEX}\\ \\mathrm{N} ${res(Ft, kf, "N")}$`, `$F_r = ${F} - ${tx(Ft, kf)}\\ \\mathrm{N} ${res(F - Ft, kf, "N")}$`, `$a = \\dfrac{F_r}{m} ${res(a, 2, "m/s^2")}$`],
          );
        }
        const k = r.pick([0.7, 0.5, 0.3, 0.1]);
        const podl = { 0.7: "suhem asfaltu", 0.5: "mokrem asfaltu", 0.3: "snegu", 0.1: "poledeneli cesti" }[k];
        const vk = r.int(30, 110);
        const v = vk / 3.6;
        const s = (v * v) / (2 * k * GZ);
        const dv = mestaZa(v, 2, (y) => (y * y) / (2 * k * GZ), 1);
        return T(
          `Avto vozi po ${podl} s hitrostjo $${vk}\\ \\mathrm{km/h}$ in zavira z blokiranimi kolesi. Koeficient trenja med gumami in podlago je $${tx(k)}$. Kolikšna je zavorna pot? Zaokroži na eno decimalko.`,
          num(s, "m", 1, [M((vk * vk) / (2 * k * GZ), "Si hitrost pretvoril v m/s?"), M((v * v) / (k * GZ), "Si pozabil deliti z 2?")]),
          "Pojemek pri zaviranju povzroča sila trenja: $a = k g$. Nato uporabi zvezo med hitrostjo in potjo.",
          [dat("v", vk, "km/h"), `k_{tr} = ${tx(k)}`, K.g],
          ["s"],
          ["a = k_{tr}\\, g", "s = \\dfrac{v^2}{2a}"],
          [`$v = ${vk}\\ \\mathrm{km/h} ${eq(v, dv)} ${qty(tx(v, dv), "m/s")}$`, `$a = ${tx(k)} \\cdot ${G_TEX}\\ \\mathrm{m/s^2} ${res(k * GZ, 3, "m/s^2")}$`, `$s = \\dfrac{v^2}{2a} ${res(s, 1, "m")}$`],
        );
      }
      const kind = r.pick(["dol", "gor", "kot"]);
      const k = r.dec(0.1, 0.4, 2);
      if (kind === "kot") {
        const a = r.int(12, 38);
        const kl = Math.tan(rad(a));
        const what = r.pick(["Kovanec na knjigi", "Radirka na ravnilu", "Lesena kocka na deski", "Telefon na nagnjeni mizi"]);
        return T(
          `${what}: ${n} počasi povečuje naklon podlage. Pri naklonu $${a}^\\circ$ predmet ravno začne drseti. Kolikšen je koeficient lepenja? Zaokroži na dve decimalki.`,
          num(kl, "", 2, [M(Math.sin(rad(a)), "Koeficient je razmerje dinamične in statične komponente teže: $\\tan\\alpha$, ne $\\sin\\alpha$."), M(Math.cos(rad(a)), "Koeficient je $\\tan\\alpha$, ne $\\cos\\alpha$."), M(1 / Math.tan(rad(a)), "Si obrnil razmerje komponent?")]),
          "Tik preden zdrsne, je komponenta teže vzdolž podlage enaka največji sili lepenja.",
          [`\\alpha = ${a}^\\circ`],
          ["k_l"],
          ["mg\\sin\\alpha = k_l\\, mg\\cos\\alpha", "k_l = \\tan\\alpha"],
          [`$mg\\sin\\alpha = k_l\\, mg\\cos\\alpha \\Rightarrow k_l = \\tan\\alpha$`, `$k_l = \\tan ${a}^\\circ ${eq(kl, 2)} ${tx(kl, 2)}$`],
        );
      }
      const a = r.int(Math.ceil(todeg(Math.atan(k)) + 5), 40);
      const s = Math.sin(rad(a));
      const c = Math.cos(rad(a));
      if (kind === "dol") {
        const acc = GZ * (s - k * c);
        const d = 4 + dodatnaMesta((e) => GZ * (roundHalfUp(s, 4 + e) - k * roundHalfUp(c, 4 + e)), acc, 2);
        const ctx = r.pick([`Sani drsijo po bregu z naklonom $${a}^\\circ$`, `Paket drsi po nagnjeni rampi (naklon $${a}^\\circ$)`, `Smučar se brez odrivanja spušča po strmini z naklonom $${a}^\\circ$`]);
        return T(
          `${ctx}; koeficient trenja je $${tx(k)}$. Kolikšen je pospešek? Zaokroži na dve decimalki.`,
          num(acc, "m/s²", 2, [M(GZ * s, "Pozabil si na trenje."), M(GZ * (s - k), "Sila podlage na klancu je $mg\\cos\\alpha$, ne $mg$."), M(GZ * (s + k * c), "Trenje deluje proti gibanju, torej navzgor po klancu.")]),
          "Teža se razstavi na komponento vzdolž klanca ($mg\\sin\\alpha$) in pravokotno nanj ($mg\\cos\\alpha$). Trenje je sorazmerno pravokotni komponenti.",
          [`\\alpha = ${a}^\\circ`, `k_{tr} = ${tx(k)}`, K.g],
          ["a"],
          ["F_\\parallel = mg\\sin\\alpha,\\ F_N = mg\\cos\\alpha", "a = g(\\sin\\alpha - k_{tr}\\cos\\alpha)"],
          [`$\\sin ${a}^\\circ \\approx ${tx(s, d)},\\ \\cos ${a}^\\circ \\approx ${tx(c, d)}$`, `$m a = mg\\sin\\alpha - k_{tr}\\, mg\\cos\\alpha$`, `$a = ${G_TEX} \\cdot (${tx(s, d)} - ${tx(k)} \\cdot ${tx(c, d)})\\ \\mathrm{m/s^2} ${res(acc, 2, "m/s^2")}$`],
        );
      }
      const mm = r.int(15, 90);
      const F = mm * GZ * (s + k * c);
      const [Fd, Ft] = [mm * GZ * s, mm * GZ * k * c];
        const d = 1 + dodatnaMesta((e) => roundHalfUp(Fd, 1 + e) + roundHalfUp(Ft, 1 + e), F, 0);
      return T(
        `Delavec potiska zaboj z maso $${mm}\\ \\mathrm{kg}$ s stalno hitrostjo navzgor po klancu z naklonom $${a}^\\circ$. Sila je vzporedna s klancem, koeficient trenja je $${tx(k)}$. S kolikšno silo potiska? Zaokroži na celo število.`,
        num(F, "N", 0, [M(mm * GZ * (s - k * c), "Pri gibanju navzgor trenje deluje navzdol po klancu – prišteje se."), M(mm * GZ * s, "Pozabil si na trenje."), M(mm * GZ * (s + k), "Sila podlage na klancu je $mg\\cos\\alpha$.")]),
        "Pri stalni hitrosti je vsota sil nič. Potisna sila mora premagati komponento teže vzdolž klanca in trenje.",
        [dat("m", mm, "kg"), `\\alpha = ${a}^\\circ`, `k_{tr} = ${tx(k)}`, K.g],
        ["F"],
        ["F = mg\\sin\\alpha + k_{tr}\\, mg\\cos\\alpha"],
        [`$mg\\sin\\alpha = ${mm} \\cdot ${G_TEX} \\cdot ${tx(s, 4)}\\ \\mathrm{N} ${res(Fd, d, "N")}$`, `$F_{tr} = ${tx(k)} \\cdot ${mm} \\cdot ${G_TEX} \\cdot ${tx(c, 4)}\\ \\mathrm{N} ${res(Ft, d, "N")}$`, `$F = ${tx(Fd, d)} + ${tx(Ft, d)}\\ \\mathrm{N} ${res(F, 0, "N")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-gibalna-kolicina",
    topics: ["FIZ-SS-1/gibalna-kolicina"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        if (r.next() < 0.55) {
          const B = r.pick([
            { what: "teniška žogica", m: [0.056, 0.059], v: [20, 50], md: 3 },
            { what: "nogometna žoga", m: [0.41, 0.45], v: [8, 30], md: 2 },
            { what: "kegljaška krogla", m: [5, 7.5], v: [3, 8], md: 1 },
            { what: "tekač", m: [55, 85], v: [4, 9], md: 0 },
            { what: "kolesar s kolesom", m: [70, 100], v: [5, 12], md: 0 },
          ]);
          const m = r.dec(B.m[0], B.m[1], B.md);
          const v = r.dec(B.v[0], B.v[1], 1);
          const G = m * v;
          const d = G < 10 ? 2 : 1;
          return T(
            `${B.what[0].toUpperCase() + B.what.slice(1)} z maso $${qty(tx(m), "kg")}$ se giblje s hitrostjo $${qty(tx(v), "m/s")}$. Kolikšna je gibalna količina? Zaokroži ${dw(d)}.`,
            num(G, "kg m/s", d, [M((m * v * v) / 2, "To je kinetična energija; gibalna količina je $G = m v$."), M(m / v, "Maso in hitrost zmnoži, ne deli.")], { unitAlternatives: ["Ns", "N s"] }),
            "Gibalna količina je zmnožek mase in hitrosti.",
            [dat("m", tx(m), "kg"), dat("v", tx(v), "m/s")],
            ["G"],
            ["G = m v"],
            [`$G = m v = ${qty(tx(m), "kg")} \\cdot ${qty(tx(v), "m/s")}$`, `$G ${res(G, d, "kg\\,m/s")}$`],
          );
        }
        const F = r.int(5, 60) * 10;
        const t = r.dec(0.1, 2, 1);
        return T(
          `${n} je s stalno silo $${F}\\ \\mathrm{N}$ ${g(n, "potiskal", "potiskala")} avto z ugasnjenim motorjem $${tx(t)}\\ \\mathrm{s}$. Kolikšen sunek sile je prejel avto?`,
          num(F * t, "N s", null, [M(F / t, "Sunek sile je zmnožek sile in časa, ne količnik.")], { tolerance: 1e-9, unitAlternatives: ["Ns", "kg m/s", "kgm/s"] }),
          "Sunek sile je zmnožek sile in časa njenega delovanja.",
          [dat("F", F, "N"), dat("\\Delta t", tx(t), "s")],
          ["F \\Delta t"],
          ["\\text{sunek} = F \\Delta t = \\Delta G"],
          [`$F \\Delta t = ${qty(F, "N")} \\cdot ${qty(tx(t), "s")}$`, `$F \\Delta t = ${qty(tx(F * t), "N\\,s")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["odboj", "zaviranje", "brca"]);
        if (kind === "odboj") {
          const [what, m, nanjo = "nanjo"] = r.pick([
            ["Košarkarska žoga", r.dec(0.58, 0.62, 2)],
            ["Teniška žogica", r.dec(0.056, 0.059, 3)],
            ["Gumijasta žoga", r.dec(0.1, 0.3, 2)],
            ["Hokejski plošček", r.dec(0.16, 0.17, 3), "nanj"],
            ["Odbojkarska žoga", r.dec(0.26, 0.28, 2)],
          ]);
          const v = r.int(5, 25);
          const tms = r.int(5, 40);
          const F = (2 * m * v) / (tms / 1000);
          return T(
            `${what} z maso $${qty(tx(m), "kg")}$ prileti pravokotno na steno s hitrostjo $${v}\\ \\mathrm{m/s}$ in se odbije z enako veliko hitrostjo. Stik traja $${tms}\\ \\mathrm{ms}$. S kolikšno povprečno silo deluje stena ${nanjo}? Zaokroži na celo število.`,
            num(F, "N", 0, [M((m * v) / (tms / 1000), "Hitrost se obrne, zato je sprememba gibalne količine $2mv$, ne $mv$."), M(0, "Velikost hitrosti je enaka, a smer se obrne – sprememba gibalne količine ni nič.")]),
            "Izrek o gibalni količini: $F \\Delta t = \\Delta G$. Pazi: hitrost spremeni smer.",
            [dat("m", tx(m), "kg"), dat("v", v, "m/s"), dat("\\Delta t", tms, "ms")],
            ["F"],
            ["F \\Delta t = \\Delta G", "\\Delta G = m v - (-m v) = 2 m v"],
            [`$\\Delta G = 2 m v = 2 \\cdot ${tx(m)} \\cdot ${v}\\ \\mathrm{kg\\,m/s} = ${qty(tx(2 * m * v), "kg\\,m/s")}$`, `$\\Delta t = ${tms}\\ \\mathrm{ms} = ${qty(tx(tms / 1000), "s")}$`, `$F = \\dfrac{\\Delta G}{\\Delta t} ${res(F, 0, "N")}$`],
          );
        }
        if (kind === "zaviranje") {
          const m = r.int(8, 20) * 100;
          const vk = r.int(30, 120);
          const t = r.dec(2, 12, 1);
          const F = (m * (vk / 3.6)) / t;
          return T(
            `Avto z maso $${m}\\ \\mathrm{kg}$ vozi s hitrostjo $${vk}\\ \\mathrm{km/h}$ in se v $${tx(t)}\\ \\mathrm{s}$ enakomerno ustavi. Kolikšna je povprečna zavorna sila? Zaokroži na celo število.`,
            num(F, "N", 0, [M((m * vk) / t, "Si hitrost pretvoril v m/s?"), M(m * (vk / 3.6) * t, "Spremembo gibalne količine deli s časom, ne množi.")]),
            "Sprememba gibalne količine je enaka sunku zavorne sile.",
            [dat("m", m, "kg"), dat("v", vk, "km/h"), dat("\\Delta t", tx(t), "s")],
            ["F"],
            ["F \\Delta t = \\Delta G = m v"],
            [`$v = ${vk}\\ \\mathrm{km/h} ${eq(vk / 3.6, 2)} ${qty(tx(vk / 3.6, 2), "m/s")}$`, `$\\Delta G = m v = ${m} \\cdot \\dfrac{${vk}}{3{,}6}\\ \\mathrm{kg\\,m/s} ${res(m * (vk / 3.6), mestaZa(m * (vk / 3.6), 0, (y) => y / t, 0), "kg\\,m/s")}$`, `$F = \\dfrac{\\Delta G}{\\Delta t} ${res(F, 0, "N")}$`],
          );
        }
        const m = r.dec(0.41, 0.45, 2);
        const F = r.int(2, 12) * 100;
        const tms = r.int(5, 15);
        const v = (F * tms) / 1000 / m;
        return T(
          `${n} brcne mirujočo nogometno žogo z maso $${qty(tx(m), "kg")}$. Povprečna sila noge je $${F}\\ \\mathrm{N}$, stik traja $${tms}\\ \\mathrm{ms}$. S kolikšno hitrostjo odleti žoga? Zaokroži na eno decimalko.`,
          num(v, "m/s", 1, [M((F * tms) / m, "Si čas pretvoril v sekunde?"), M(F / m, "To je pospešek, ne hitrost; upoštevaj še čas.")]),
          "Sunek sile je enak spremembi gibalne količine žoge, ki je na začetku mirovala.",
          [dat("m", tx(m), "kg"), dat("F", F, "N"), dat("\\Delta t", tms, "ms")],
          ["v"],
          ["F \\Delta t = m v"],
          [`$F \\Delta t = ${F} \\cdot ${tx(tms / 1000)}\\ \\mathrm{N\\,s} = ${qty(tx((F * tms) / 1000), "N\\,s")}$`, `$v = \\dfrac{F \\Delta t}{m} = \\dfrac{${tx((F * tms) / 1000)}}{${tx(m)}}\\ \\mathrm{m/s} ${res(v, 1, "m/s")}$`],
        );
      }
      const kind = r.pick(["neprozni", "energija", "odriv"]);
      if (kind === "odriv") {
        const n2 = r.pick(NAMES.filter((x) => x !== n));
        const m1 = r.int(40, 80);
        const m2 = r.int(40, 80);
        const v1 = r.dec(0.5, 3, 1);
        const v2 = (m1 * v1) / m2;
        const t = r.int(2, 6);
        const d = (v1 + v2) * t;
        return T(
          `${n} ($${m1}\\ \\mathrm{kg}$) in ${n2} ($${m2}\\ \\mathrm{kg}$) mirujeta na drsališču in se odrineta ${g(n, "", "f") && g(n2, "", "f") ? "druga od druge" : "drug od drugega"}. ${n} odpelje s hitrostjo $${tx(v1)}\\ \\mathrm{m/s}$. Kako daleč narazen sta po $${t}\\ \\mathrm{s}$? Trenje zanemari. Zaokroži na eno decimalko.`,
          num(d, "m", 1, [M(v1 * t, "Upoštevati moraš, da se odpelje tudi drugi drsalec."), M(Math.abs(v1 - v2) * t, "Drsalca se gibljeta v nasprotnih smereh, zato se razdalji seštejeta."), M((v1 + (m2 * v1) / m1) * t, "Si zamenjal masi? Težji drsalec ima manjšo hitrost.")]),
          "Skupna gibalna količina je pred odrivom nič, zato imata drsalca po odrivu nasprotno enaki gibalni količini.",
          [dat("m_1", m1, "kg"), dat("m_2", m2, "kg"), dat("v_1", tx(v1), "m/s"), dat("t", t, "s")],
          ["d"],
          ["m_1 v_1 = m_2 v_2", "d = (v_1 + v_2)\\, t"],
          [`$v_2 = \\dfrac{m_1 v_1}{m_2} = \\dfrac{${m1} \\cdot ${tx(v1)}}{${m2}}\\ \\mathrm{m/s} ${res(v2, 3, "m/s")}$`, `$d = (v_1 + v_2)\\, t = \\left(${tx(v1)} + \\dfrac{${m1} \\cdot ${tx(v1)}}{${m2}}\\right) \\cdot ${t}\\ \\mathrm{m} ${res(d, 1, "m")}$`],
        );
      }
      const V = r.pick([
        { a: "Vagon", b: "mirujoči vagon", m: [10, 30], u: "t", f: 1000 },
        { a: "Avto", b: "mirujoči avto", m: [8, 20], u: "", f: 100 },
        { a: "Krogla", b: "mirujoči lesen klado na ledu", m: [1, 9], u: "g", f: 0.001 },
      ]);
      let m1, m2, mt1, mt2;
      if (V.a === "Krogla") {
        mt1 = r.int(5, 20);
        mt2 = r.dec(0.5, 3, 1);
        m1 = mt1 / 1000;
        m2 = mt2;
      } else {
        mt1 = r.int(V.m[0], V.m[1]);
        mt2 = r.int(V.m[0], V.m[1]);
        m1 = mt1 * V.f;
        m2 = mt2 * V.f;
      }
      const v1 = V.a === "Krogla" ? r.int(200, 500) : r.dec(1, 8, 1);
      const v = (m1 * v1) / (m1 + m2);
      const u1 = V.a === "Krogla" ? "g" : V.a === "Vagon" ? "t" : "kg";
      const s1 = V.a === "Krogla" ? `$${mt1}\\ \\mathrm{g}$` : V.a === "Vagon" ? `$${mt1}\\ \\mathrm{t}$` : `$${m1}\\ \\mathrm{kg}$`;
      const s2 = V.a === "Krogla" ? `$${qty(tx(mt2), "kg")}$` : V.a === "Vagon" ? `$${mt2}\\ \\mathrm{t}$` : `$${m2}\\ \\mathrm{kg}$`;
      const intro = V.a === "Krogla" ? `Krogla z maso ${s1} prileti s hitrostjo $${v1}\\ \\mathrm{m/s}$ v mirujočo leseno klado z maso ${s2} na ledu in v njej obtiči.` : V.a === "Vagon" ? `Vagon z maso ${s1} s hitrostjo $${tx(v1)}\\ \\mathrm{m/s}$ trči v mirujoči vagon z maso ${s2}; vagona se speta.` : `Avto z maso ${s1} s hitrostjo $${tx(v1)}\\ \\mathrm{m/s}$ trči v mirujoči avto z maso ${s2}; avtomobila se zagozdita.`;
      const gi = [dat("m_1", V.a === "Krogla" ? mt1 : V.a === "Vagon" ? mt1 : m1, u1), dat("m_2", V.a === "Krogla" ? tx(mt2) : V.a === "Vagon" ? mt2 : m2, V.a === "Krogla" ? "kg" : u1), dat("v_1", tx(v1), "m/s")];
      const conv = V.a === "Krogla" ? `$m_1 = ${mt1}\\ \\mathrm{g} = ${qty(tx(m1), "kg")}$` : V.a === "Vagon" ? `$m_1 = ${qty(m1, "kg")},\\ m_2 = ${qty(m2, "kg")}$` : "Masi sta že v kilogramih.";
      if (kind === "neprozni") {
        const d = v < 1 ? 3 : 2;
        return T(
          `${intro} S kolikšno hitrostjo se gibljeta skupaj takoj po trku? Zaokroži ${dw(d)}.`,
          num(v, "m/s", d, [M(v1 / 2, "Hitrost se ne razpolovi; upoštevati moraš masi obeh teles."), M((m2 * v1) / (m1 + m2), "Pred trkom ima gibalno količino le prvo telo."), M(Math.sqrt((m1 * v1 * v1) / (m1 + m2)), "Pri neprožnem trku se kinetična energija ne ohrani – uporabi ohranitev gibalne količine.")]),
          "Pri trku se ohrani skupna gibalna količina; po neprožnem trku se telesi gibljeta skupaj.",
          gi,
          ["v"],
          ["m_1 v_1 = (m_1 + m_2)\\, v"],
          [conv, `$G = m_1 v_1 = ${qty(tx(roundHalfUp(m1 * v1, 3)), "kg\\,m/s")}$`, `$v = \\dfrac{m_1 v_1}{m_1 + m_2} = \\dfrac{${tx(m1)} \\cdot ${tx(v1)}}{${tx(m1)} + ${tx(m2)}}\\ \\mathrm{m/s} ${res(v, d, "m/s")}$`],
        );
      }
      const W1 = (m1 * v1 * v1) / 2;
      const W2 = ((m1 + m2) * v * v) / 2;
      const dW = W1 - W2;
      const e1 = 1 + dodatnaMesta((e) => roundHalfUp(W1, 1 + e) - roundHalfUp(W2, 1 + e), dW, 0);
      return T(
        `${intro} Koliko kinetične energije se pri trku pretvori v druge oblike (notranjo energijo, deformacijo)? Zaokroži na celo število.`,
        num(dW, "J", 0, [M(W2, "To je kinetična energija po trku; vprašanje sprašuje po razliki."), M(W1, "To je začetna kinetična energija; od nje odštej energijo po trku."), M(0, "Pri neprožnem trku se kinetična energija ne ohrani.")]),
        "Najprej z ohranitvijo gibalne količine izračunaj skupno hitrost po trku, nato primerjaj kinetični energiji.",
        gi,
        ["\\Delta W_k"],
        ["m_1 v_1 = (m_1 + m_2)\\, v", "W_k = \\dfrac{m v^2}{2}", "\\Delta W_k = W_{k1} - W_{k2}"],
        [conv, `$v = \\dfrac{m_1 v_1}{m_1 + m_2} ${res(v, 4, "m/s")}$`, `$W_{k1} = \\dfrac{m_1 v_1^2}{2} ${res(W1, mestaIzpisa(W1, 0, e1), "J")},\\quad W_{k2} = \\dfrac{(m_1 + m_2) v^2}{2} = \\dfrac{(m_1 v_1)^2}{2(m_1 + m_2)} ${res(W2, e1, "J")}$`, `$\\Delta W_k = W_{k1} - W_{k2} ${res(dW, 0, "J")}$`],
      );
    },
  },
  // ---------------- 2. letnik ----------------
  {
    id: "dod-fiz-ss-krozenje",
    topics: ["FIZ-SS-2/enakomerno-krozenje"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const O = r.pick([
            { what: "Sedež na vrtiljaku", r: [3, 8], t: [6, 15], rd: 1 },
            { what: "Kabina panoramskega kolesa", r: [15, 60], t: [300, 900], rd: 0 },
            { what: "Konica minutnega kazalca na stenski uri", r: [0.1, 0.3], t: [3600, 3600], rd: 2 },
            { what: "Ventil na kolesu vrtljive mize", r: [0.2, 0.5], t: [0.4, 2], rd: 2, td: 1 },
          ]);
          const rr = r.dec(O.r[0], O.r[1], O.rd);
          const t0 = O.td ? r.dec(O.t[0], O.t[1], O.td) : r.int(O.t[0], O.t[1]);
          const mm = (2 * Math.PI * rr) / t0 < 0.01; // počasno kroženje: rezultat v mm/s
          const f = mm ? 1000 : 1;
          const un = mm ? "mm/s" : "m/s";
          const v = ((2 * Math.PI * rr) / t0) * f;
          const d = mm ? 2 : v < 1 ? 3 : 2;
          const ko = mestaZa(2 * Math.PI * rr, 3, (y) => (y / t0) * f, d);
          return T(
            `${O.what} kroži po krožnici s polmerom $${qty(tx(rr), "m")}$ in naredi en obhod v $${qty(t0, "s")}$. Kolikšna je obodna hitrost${mm ? " v mm/s" : ""}? Zaokroži ${dw(d)}.`,
            num(v, un, d, [M(v / 2, "Obseg krožnice je $2\\pi r$, ne $\\pi r$."), M((rr / t0) * f, "V enem obhodu telo prepotuje obseg krožnice, ne polmera."), M(((2 * Math.PI * t0) / rr) * f, "Si delil v obratnem vrstnem redu?")]),
            "V enem obhodnem času telo prepotuje obseg krožnice.",
            [dat("r", tx(rr), "m"), dat("t_0", t0, "s")],
            ["v"],
            ["v = \\dfrac{2\\pi r}{t_0}"],
            [`$o = 2\\pi r = 2\\pi \\cdot ${qty(tx(rr), "m")} ${res(2 * Math.PI * rr, ko, "m")}$`, `$v = \\dfrac{o}{t_0}${mm ? ` ${resPot(v / 1000, 3, (y) => y * 1000, d, "m/s")}` : ""} ${res(v, d, un)}$`],
          );
        }
        const v = r.dec(5, 25, 1);
        const rr = r.int(20, 200);
        const a = (v * v) / rr;
        return T(
          `Avto pelje skozi ovinek s polmerom $${rr}\\ \\mathrm{m}$ s stalno hitrostjo $${qty(tx(v), "m/s")}$. Kolikšen je njegov radialni (centripetalni) pospešek? Zaokroži na dve decimalki.`,
          num(a, "m/s²", 2, [M(v / rr, "Hitrost je treba kvadrirati."), M((v * v) / (2 * rr), "Formula nima faktorja ½; to ni kinetična energija.")]),
          "Pri enakomernem kroženju je pospešek usmerjen proti središču in je odvisen od kvadrata hitrosti.",
          [dat("v", tx(v), "m/s"), dat("r", rr, "m")],
          ["a_r"],
          ["a_r = \\dfrac{v^2}{r}"],
          [`$v^2 = (${tx(v)})^2\\ \\mathrm{m^2/s^2} = ${qty(tx(v * v, 2), "m^2/s^2")}$`, `$a_r = \\dfrac{${tx(v * v, 2)}}{${rr}}\\ \\mathrm{m/s^2} ${res(a, 2, "m/s^2")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["obrati", "ovinek", "obhodni"]);
        if (kind === "obrati") {
          const O = r.pick([
            { what: "Boben pralnega stroja", r: [0.22, 0.28], n: [800, 1400] },
            { what: "Kolo avtomobila", r: [0.28, 0.34], n: [300, 900] },
            { what: "Rezilo kotnega brusilnika", r: [0.05, 0.12], n: [6000, 11000] },
            { what: "Krilo ventilatorja", r: [0.15, 0.3], n: [600, 1500] },
          ]);
          const rr = r.dec(O.r[0], O.r[1], 2);
          const nn = r.int(O.n[0] / 50, O.n[1] / 50) * 50;
          const v = (2 * Math.PI * rr * nn) / 60;
          const k = mestaZa(nn / 60, 3, (y) => 2 * Math.PI * rr * y, 1);
          return T(
            `${O.what} ima polmer $${qty(tx(rr), "m")}$ in se zavrti $${nn}$-krat na minuto. Kolikšna je obodna hitrost točke na obodu? Zaokroži na eno decimalko.`,
            num(v, "m/s", 1, [M(2 * Math.PI * rr * nn, "Si frekvenco pretvoril iz obratov na minuto v obrate na sekundo?"), M(Math.PI * rr * (nn / 60), "Obseg je $2\\pi r$."), M(rr * (nn / 60), "Pozabil si na $2\\pi$: v enem obratu točka prepotuje obseg $2\\pi r$.")]),
            "Frekvenco pretvori v $\\mathrm{s^{-1}}$ (deli s 60), nato uporabi $v = 2\\pi r \\nu$.",
            [dat("r", tx(rr), "m"), dat("\\nu", nn, "obr/min")],
            ["v"],
            ["v = 2\\pi r \\nu"],
            [`$\\nu = \\dfrac{${nn}}{60\\ \\mathrm{s}} ${res(nn / 60, k, "s^{-1}")}$`, `$v = 2\\pi \\cdot ${tx(rr)}\\ \\mathrm{m} \\cdot ${tx(nn / 60, k)}\\ \\mathrm{s^{-1}} ${res(v, 1, "m/s")}$`],
          );
        }
        if (kind === "ovinek") {
          const vk = r.int(30, 130);
          const rr = r.int(4, 40) * 10;
          const v = vk / 3.6;
          const a = (v * v) / rr;
          const k = mestaZa(v, 3, (y) => (y * y) / rr, 2);
          const who = r.pick(["Avtobus", "Motorist", "Vlak", "Avto"]);
          return T(
            `${who} pelje skozi ovinek s polmerom $${rr}\\ \\mathrm{m}$ s hitrostjo $${vk}\\ \\mathrm{km/h}$. Kolikšen je radialni pospešek? Zaokroži na dve decimalki.`,
            num(a, "m/s²", 2, [M((vk * vk) / rr, "Si hitrost pretvoril v m/s?"), M(v / rr, "Hitrost je treba kvadrirati.")]),
            "Hitrost najprej pretvori v m/s (deli s 3,6).",
            [dat("v", vk, "km/h"), dat("r", rr, "m")],
            ["a_r"],
            ["a_r = \\dfrac{v^2}{r}"],
            [`$v = ${vk}\\ \\mathrm{km/h} ${eq(v, k)} ${qty(tx(v, k), "m/s")}$`, `$a_r = \\dfrac{v^2}{r} = \\dfrac{(${tx(v, k)})^2}{${rr}}\\ \\mathrm{m/s^2} ${res(a, 2, "m/s^2")}$`],
          );
        }
        const rr = r.dec(0.3, 2, 1);
        const t0 = r.dec(0.4, 3, 1);
        const a = (4 * Math.PI * Math.PI * rr) / (t0 * t0);
        return T(
          `${n} vrti kamen, privezan na vrvico dolžine $${qty(tx(rr), "m")}$, po vodoravni krožnici. En obhod traja $${qty(tx(t0), "s")}$. Kolikšen je radialni pospešek kamna? Zaokroži na eno decimalko.`,
          num(a, "m/s²", 1, [M((2 * Math.PI * rr) / t0, "To je obodna hitrost; pospešek je $v^2/r$."), M((2 * Math.PI * rr) / (t0 * t0), "Najprej izračunaj obodno hitrost, nato jo kvadriraj in deli s polmerom.")]),
          "Najprej izračunaj obodno hitrost iz obhodnega časa, nato radialni pospešek.",
          [dat("r", tx(rr), "m"), dat("t_0", tx(t0), "s")],
          ["a_r"],
          ["v = \\dfrac{2\\pi r}{t_0}", "a_r = \\dfrac{v^2}{r}"],
          [`$v = \\dfrac{2\\pi \\cdot ${tx(rr)}}{${tx(t0)}}\\ \\mathrm{m/s} ${res((2 * Math.PI * rr) / t0, mestaZa((2 * Math.PI * rr) / t0, 3, (y) => (y * y) / rr, 1), "m/s")}$`, `$a_r = \\dfrac{v^2}{r} ${res(a, 1, "m/s^2")}$`],
        );
      }
      const kind = r.pick(["trenje", "centrifuga", "vrvica"]);
      if (kind === "trenje") {
        const k = r.pick([0.8, 0.7, 0.5, 0.3, 0.15]);
        const rr = r.int(3, 30) * 10;
        const v = Math.sqrt(k * GZ * rr);
        const d = mestaZa(v, 2, (y) => y * 3.6, 0);
        return T(
          `S kolikšno največjo hitrostjo lahko avto pelje skozi vodoraven ovinek s polmerom $${rr}\\ \\mathrm{m}$, da ga ne zanese? Koeficient lepenja med gumami in cesto je $${tx(k)}$. Rezultat zapiši v km/h in zaokroži na celo število.`,
          num(v * 3.6, "km/h", 0, [M(v, "Rezultat moraš pretvoriti v km/h."), M(k * GZ * rr * 3.6, "Pozabil si koreniti."), M(Math.sqrt(GZ * rr) * 3.6, "Upoštevaj koeficient lepenja.")]),
          "Centripetalno silo zagotavlja sila lepenja; največja je $k\\, m g$.",
          [dat("r", rr, "m"), `k_l = ${tx(k)}`, K.g],
          ["v_{max}"],
          ["\\dfrac{m v^2}{r} = k_l\\, m g", "v = \\sqrt{k_l\\, g\\, r}"],
          [`$\\dfrac{m v^2}{r} = k_l m g \\Rightarrow v = \\sqrt{k_l g r}$`, `$v = \\sqrt{${tx(k)} \\cdot ${G_TEX} \\cdot ${rr}}\\ \\mathrm{m/s} ${res(v, d, "m/s")}$`, `$v = ${tx(v, d)} \\cdot 3{,}6\\ \\mathrm{km/h} ${res(v * 3.6, 0, "km/h")}$`],
        );
      }
      if (kind === "centrifuga") {
        const rr = r.dec(0.05, 0.25, 2);
        const N = r.pick([100, 200, 500, 1000, 2000, 3000]);
        const a = N * GZ;
        const nu = Math.sqrt(a / rr) / (2 * Math.PI);
        const [w, dn] = [Math.sqrt(a / rr), mestaZa(nu, 2, (y) => y * 60, 0)];
        const what = r.pick(["Laboratorijska centrifuga", "Centrifuga za ločevanje krvi", "Centrifuga za sok"]);
        return T(
          `${what} ima epruvete na razdalji $${qty(tx(rr), "m")}$ od osi. Koliko obratov na minuto mora narediti, da je radialni pospešek ${N}-krat večji od $g$? Zaokroži na celo število.`,
          num(nu * 60, "min⁻¹", 0, [M(nu, "To je frekvenca v obratih na sekundo; pretvori v obrate na minuto."), M(Math.sqrt(a / rr) * 60, "Kotna hitrost $\\omega$ ni frekvenca – deli še z $2\\pi$.")], { unitAlternatives: ["/min", "obr/min", "obratov na minuto", "1/min", "min-1", "min^-1"] }),
          "Iz pospeška izrazi kotno hitrost ($a_r = \\omega^2 r$), nato frekvenco $\\nu = \\omega / 2\\pi$ in jo pretvori v obrate na minuto.",
          [dat("r", tx(rr), "m"), `a_r = ${N}\\, g`, K.g],
          ["\\nu"],
          ["a_r = \\omega^2 r", "\\omega = 2\\pi\\nu"],
          [`$a_r = ${N} \\cdot ${G_TEX}\\ \\mathrm{m/s^2} ${res(a, 0, "m/s^2")}$`, `$\\omega = \\sqrt{\\dfrac{a_r}{r}} ${res(w, mestaZa(w, 1, (y) => y / (2 * Math.PI), dn), "s^{-1}")}$`, `$\\nu = \\dfrac{\\omega}{2\\pi} ${res(nu, dn, "s^{-1}")}$`, `$\\nu = ${tx(nu, dn)} \\cdot 60\\ \\mathrm{min^{-1}} ${res(nu * 60, 0, "min^{-1}")}$`],
        );
      }
      const m = r.dec(0.1, 1.5, 1);
      const rr = r.dec(0.4, 1.5, 1);
      const nn = r.int(40, 180);
      const F = m * 4 * Math.PI * Math.PI * rr * (nn / 60) ** 2;
      const v = (2 * Math.PI * rr * nn) / 60;
      return T(
        `Kroglo z maso $${qty(tx(m), "kg")}$ vrtimo na vrvici dolžine $${qty(tx(rr), "m")}$ po vodoravni krožnici na gladki mizi; naredi $${nn}$ ${verbOf(nn, "obrat", "obrata", "obrate", "obratov")} na minuto. S kolikšno silo je napeta vrvica? Zaokroži na eno decimalko.`,
        num(F, "N", 1, [M(m * 4 * Math.PI * Math.PI * rr * nn * nn, "Si frekvenco pretvoril v obrate na sekundo?"), M(m * 2 * Math.PI * rr * (nn / 60), "To je gibalna količina, ne sila; uporabi $F = m v^2 / r$.")]),
        "Sila vrvice je centripetalna sila. Najprej izračunaj obodno hitrost.",
        [dat("m", tx(m), "kg"), dat("r", tx(rr), "m"), dat("\\nu", nn, "obr/min")],
        ["F"],
        ["v = 2\\pi r \\nu", "F = \\dfrac{m v^2}{r}"],
        [`$\\nu = \\dfrac{${nn}}{60\\ \\mathrm{s}} ${res(nn / 60, 3, "s^{-1}")}$`, `$v = 2\\pi r\\nu = 2\\pi \\cdot ${tx(rr)} \\cdot \\dfrac{${nn}}{60}\\ \\mathrm{m/s} ${res(v, mestaZa(v, 3, (y) => (m * y * y) / rr, 1), "m/s")}$`, `$F = \\dfrac{m v^2}{r} ${res(F, 1, "N")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-gravitacija",
    topics: ["FIZ-SS-2/gravitacijski-zakon", "FIZ-SS-4/mesane-maturitetne-naloge"],
    gen(level, r) {
      const n = ime(r);
      const BOD = [
        { name: "Luna", gen: "Lune", M: 7.35e22, R: 1740 },
        { name: "Mars", gen: "Marsa", M: 6.42e23, R: 3390 },
        { name: "Merkur", gen: "Merkurja", M: 3.3e23, R: 2440 },
        { name: "Venera", gen: "Venere", M: 4.87e24, R: 6050 },
        { name: "Titan", gen: "Titana (Saturnove lune)", M: 1.35e23, R: 2575 },
      ];
      if (level === 1) {
        const B = r.pick(BOD);
        const gg = (GRAV * B.M) / (B.R * 1e3) ** 2;
        const Mt = sci(B.M);
        if (r.next() < 0.55) {
          const Rt = sci(B.R * 1e3, mestaPot(B.R * 1e3, 2, (y) => (GRAV * B.M) / (y * y), 2));
          return T(
            `Kolikšen je težni pospešek na površju ${B.gen}? Masa je $${Mt}\\ \\mathrm{kg}$, polmer $${B.R}\\ \\mathrm{km}$, $G = 6{,}67 \\cdot 10^{-11}\\ \\mathrm{N\\,m^2/kg^2}$. Zaokroži na dve decimalki.`,
            num(gg, "m/s²", 2, [M((GRAV * B.M) / (B.R * 1e3) / 1e6, "Polmer je treba kvadrirati."), M((GRAV * B.M) / (B.R * 1e3), "Polmer je treba kvadrirati.")]),
            "Teža telesa je gravitacijska sila planeta: $mg = G\\dfrac{mM}{R^2}$. Polmer pretvori v metre.",
            [dat("M", Mt, "kg"), dat("R", B.R, "km"), K.G],
            ["g"],
            ["g = \\dfrac{G M}{R^2}"],
            [`$R = ${B.R}\\ \\mathrm{km} = ${qty(Rt, "m")}$`, `$g = \\dfrac{6{,}67 \\cdot 10^{-11} \\cdot ${Mt}}{(${Rt})^2}\\ \\mathrm{m/s^2} ${res(gg, 2, "m/s^2")}$`],
          );
        }
        const m = r.int(55, 140);
        const F = m * gg;
        const Rt = sci(B.R * 1e3, mestaPot(B.R * 1e3, 2, (y) => (GRAV * m * B.M) / (y * y), 0));
        return T(
          `Astronavt z opremo ima maso $${m}\\ \\mathrm{kg}$. S kolikšno silo ga privlači ${B.name} (masa $${Mt}\\ \\mathrm{kg}$, polmer $${B.R}\\ \\mathrm{km}$), ko stoji na površju? $G = 6{,}67 \\cdot 10^{-11}\\ \\mathrm{N\\,m^2/kg^2}$. Zaokroži na celo število.`,
          num(F, "N", 0, [M(m * GZ, "To je teža na Zemlji; uporabi maso in polmer drugega nebesnega telesa."), M((GRAV * B.M * m) / (B.R * 1e3), "Razdaljo je treba kvadrirati.")]),
          "Uporabi gravitacijski zakon; razdalja med središčema je polmer telesa (v metrih).",
          [dat("m", m, "kg"), dat("M", Mt, "kg"), dat("R", B.R, "km"), K.G],
          ["F_g"],
          ["F_g = G\\dfrac{m M}{R^2}"],
          [`$R = ${qty(Rt, "m")}$`, `$F_g = 6{,}67 \\cdot 10^{-11} \\cdot \\dfrac{${m} \\cdot ${Mt}}{(${Rt})^2}\\ \\mathrm{N} ${res(F, 0, "N")}$`],
        );
      }
      const consts = `($G = 6{,}67 \\cdot 10^{-11}\\ \\mathrm{N\\,m^2/kg^2}$, $M_Z = 5{,}97 \\cdot 10^{24}\\ \\mathrm{kg}$, $R_Z = 6370\\ \\mathrm{km}$)`;
      const gi = (h) => [dat("h", h, "km"), K.G, K.MZ, K.RZ];
      if (level === 2) {
        const h = r.int(2, 40) * 50;
        const rr = (RZ + h) * 1e3;
        if (r.next() < 0.5) {
          const gh = (GRAV * MZ) / (rr * rr);
          const sat = r.pick(["Vesoljska postaja kroži", "Vremenski satelit kroži", "Teleskop kroži", "Satelit za opazovanje Zemlje kroži"]);
          return T(
            `${sat} na višini $${h}\\ \\mathrm{km}$ nad površjem Zemlje. Kolikšen je težni pospešek na tej višini? ${consts} Zaokroži na dve decimalki.`,
            num(gh, "m/s²", 2, [M((GRAV * MZ) / (h * 1e3) ** 2, "Razdalja se meri od središča Zemlje: $r = R_Z + h$."), M((GRAV * MZ) / (RZ * 1e3) ** 2, "To je pospešek na površju; upoštevaj še višino.")]),
            "Razdalja do središča Zemlje je vsota polmera Zemlje in višine.",
            gi(h),
            ["g(h)"],
            ["g(h) = \\dfrac{G M_Z}{(R_Z + h)^2}"],
            [`$r = R_Z + h = ${RZ + h}\\ \\mathrm{km} = ${qty(sci(rr, 3), "m")}$`, `$g = \\dfrac{G M_Z}{r^2} ${res(gh, 2, "m/s^2")}$`],
          );
        }
        const v = Math.sqrt((GRAV * MZ) / rr) / 1000;
        return T(
          `S kolikšno hitrostjo kroži satelit po krožnici na višini $${h}\\ \\mathrm{km}$ nad površjem Zemlje? ${consts} Rezultat zapiši v km/s in zaokroži na dve decimalki.`,
          num(v, "km/s", 2, [M(Math.sqrt((GRAV * MZ) / (h * 1e3)) / 1000, "Polmer tira je $R_Z + h$, ne le $h$."), M(Math.sqrt((GRAV * MZ) / (RZ * 1e3)) / 1000, "Upoštevaj višino satelita nad površjem."), M((GRAV * MZ) / rr / 1e6, "Pozabil si koreniti.")]),
          "Gravitacijska sila je centripetalna sila: $G\\dfrac{mM}{r^2} = \\dfrac{m v^2}{r}$.",
          gi(h),
          ["v"],
          ["v = \\sqrt{\\dfrac{G M_Z}{R_Z + h}}"],
          [`$r = R_Z + h = ${RZ + h}\\ \\mathrm{km} = ${qty(sci(rr, 3), "m")}$`, `$v = \\sqrt{\\dfrac{G M_Z}{r}} ${res(v * 1000, mestaZa(v * 1000, 0, (y) => y / 1000, 2), "m/s")}$`, `$v ${res(v, 2, "km/s")}$`],
        );
      }
      const kind = r.pick(["visina", "perioda", "kepler"]);
      if (kind === "visina") {
        const Th = r.pick([24, 12, 8, 6, 4, 3]);
        const Ts = Th * 3600;
        const rr = Math.cbrt((GRAV * MZ * Ts * Ts) / (4 * Math.PI * Math.PI));
        const h = rr / 1000 - RZ;
        return T(
          `Na kolikšni višini nad površjem Zemlje mora krožiti satelit, da je njegov obhodni čas $${Th}\\ \\mathrm{h}$? ${consts} Rezultat zapiši v km in zaokroži na celo število.`,
          num(h, "km", 0, [M(rr / 1000, "To je polmer tira (razdalja od središča Zemlje); odštej še polmer Zemlje."), M(Math.cbrt((GRAV * MZ * Th * Th) / (4 * Math.PI * Math.PI)) / 1000 - RZ, "Si čas pretvoril v sekunde?")]),
          "Gravitacijska sila je centripetalna sila; zapiši $v = 2\\pi r / t_0$ in izrazi $r$. Na koncu odštej polmer Zemlje.",
          [dat("t_0", Th, "h"), K.G, K.MZ, K.RZ],
          ["h"],
          ["G\\dfrac{M_Z}{r^2} = \\dfrac{4\\pi^2 r}{t_0^2}", "r = \\sqrt[3]{\\dfrac{G M_Z t_0^2}{4\\pi^2}}", "h = r - R_Z"],
          [`$t_0 = ${Th}\\ \\mathrm{h} = ${Ts}\\ \\mathrm{s}$`, `$r = \\sqrt[3]{\\dfrac{G M_Z t_0^2}{4\\pi^2}} \\approx ${qty(tx(rr / 1000, 0), "km")}$`, `$h = r - R_Z ${res(h, 0, "km")}$`],
        );
      }
      if (kind === "perioda") {
        const h = r.int(3, 40) * 50;
        const rr = (RZ + h) * 1e3;
        const v = Math.sqrt((GRAV * MZ) / rr);
        const t0 = (2 * Math.PI * rr) / v / 60;
        const dt = mestaZa(t0 * 60, 0, (y) => y / 60, 1);
        const dv = mestaZa(v, 0, (y) => (2 * Math.PI * rr) / y / 60, 1);
        return T(
          `Koliko minut traja en obhod satelita, ki kroži na višini $${h}\\ \\mathrm{km}$ nad površjem Zemlje? ${consts} Zaokroži na eno decimalko.`,
          num(t0, "min", 1, [M(t0 * 60, "Rezultat pretvori iz sekund v minute."), M((2 * Math.PI * h * 1e3) / Math.sqrt((GRAV * MZ) / (h * 1e3)) / 60, "Polmer tira je $R_Z + h$.")]),
          "Najprej izračunaj hitrost kroženja (gravitacijska sila je centripetalna), nato čas za en obseg tira.",
          [dat("h", h, "km"), K.G, K.MZ, K.RZ],
          ["t_0"],
          ["v = \\sqrt{\\dfrac{G M_Z}{r}}", "t_0 = \\dfrac{2\\pi r}{v}"],
          [`$r = ${RZ + h}\\ \\mathrm{km}$`, `$v = \\sqrt{\\dfrac{G M_Z}{r}} ${res(v, dv, "m/s")}$`, `$t_0 = \\dfrac{2\\pi r}{v} ${res(t0 * 60, dt, "s")} ${res(t0, 1, "min")}$`],
        );
      }
      const P = r.pick([
        { name: "Mars", a: 1.52 },
        { name: "Jupiter", a: 5.2 },
        { name: "Saturn", a: 9.58 },
        { name: "Venera", a: 0.723 },
        { name: "asteroid Ceres", a: 2.77 },
        { name: "Merkur", a: 0.387 },
      ]);
      if (r.next() < 0.5) {
        const T2 = P.a ** 1.5;
        return T(
          `${P.name[0].toUpperCase() + P.name.slice(1)} kroži okoli Sonca na povprečni razdalji $${tx(P.a)}$ astronomske enote (Zemlja: $1\\ \\mathrm{a.\\,e.}$, $1\\ \\text{leto}$). Kolikšen je njegov obhodni čas v letih? Zaokroži na dve decimalki.`,
          num(T2, "let", 2, [M(P.a, "Obhodni čas ni sorazmeren z razdaljo; velja $t_0^2 \\propto r^3$."), M(P.a ** 2, "Velja $t_0^2 \\propto r^3$, zato $t_0 \\propto r^{3/2}$."), M(P.a ** (2 / 3), "Si obrnil eksponent? $t_0 \\propto r^{3/2}$.")], { unitAlternatives: ["leta", "leti", "leto", "l"] }),
          "Uporabi 3. Keplerjev zakon in primerjaj z Zemljo: $\\dfrac{t_1^2}{r_1^3} = \\dfrac{t_2^2}{r_2^3}$.",
          [`r = ${tx(P.a)}\\ \\mathrm{a.\\,e.}`, "r_Z = 1\\ \\mathrm{a.\\,e.},\\ t_Z = 1\\ \\text{leto}"],
          ["t_0"],
          ["\\dfrac{t_0^2}{r^3} = \\dfrac{t_Z^2}{r_Z^3}", "t_0 = t_Z \\left(\\dfrac{r}{r_Z}\\right)^{3/2}"],
          [`$t_0^2 = ${tx(P.a)}^3\\ \\text{let}^2 \\approx ${tx(P.a ** 3, 3)}\\ \\text{let}^2$`, `$t_0 = \\sqrt{${tx(P.a ** 3, 3)}}\\ \\text{let} ${eq(T2, 2)} ${tx(T2, 2)}\\ \\text{let}$`],
        );
      }
      const Tl = r.dec(1.5, 30, 1);
      const a = Tl ** (2 / 3);
      return T(
        `Komet kroži okoli Sonca z obhodnim časom $${tx(Tl)}$ ${Number.isInteger(Tl) ? verbOf(Tl, "leto", "leti", "leta", "let") : "leta"} (Zemlja: $1\\ \\mathrm{a.\\,e.}$, $1$ leto). Kolikšna je velika polos njegovega tira v astronomskih enotah? Zaokroži na dve decimalki.`,
        num(a, "a. e.", 2, [M(Tl ** 1.5, "Si obrnil eksponent? Iz $t_0^2 \\propto r^3$ sledi $r \\propto t_0^{2/3}$."), M(Math.sqrt(Tl), "Velja $r^3 \\propto t_0^2$, zato koreniš s tretjim korenom.")], { unitAlternatives: ["ae", "a.e.", "AU", "au"] }),
        "Uporabi 3. Keplerjev zakon: razmerje $r^3/t_0^2$ je za vse planete in komete enako kot za Zemljo.",
        [`t_0 = ${tx(Tl)}\\ \\text{let}`, "r_Z = 1\\ \\mathrm{a.\\,e.},\\ t_Z = 1\\ \\text{leto}"],
        ["r"],
        ["\\dfrac{r^3}{t_0^2} = \\dfrac{r_Z^3}{t_Z^2}"],
        [`$r^3 = ${tx(Tl)}^2\\ \\mathrm{(a.\\,e.)^3} ${eq(Tl * Tl, 2)} ${tx(Tl * Tl, 2)}\\ \\mathrm{(a.\\,e.)^3}$`, `$r = \\sqrt[3]{${tx(Tl * Tl, 2)}}\\ \\mathrm{a.\\,e.} ${eq(a, 2)} ${tx(a, 2)}\\ \\mathrm{a.\\,e.}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-raztezanje",
    topics: ["FIZ-SS-2/temperatura-in-raztezanje"],
    gen(level, r) {
      const n = ime(r);
      const SOL = [
        { what: "jeklena tirnica", gen: "jekla", a: 1.2e-5, at: "1{,}2", l: [15, 30] },
        { what: "aluminijasta palica", gen: "aluminija", a: 2.4e-5, at: "2{,}4", l: [1, 5] },
        { what: "bakrena cev", gen: "bakra", a: 1.7e-5, at: "1{,}7", l: [2, 12] },
        { what: "jeklen most", gen: "jekla", a: 1.2e-5, at: "1{,}2", l: [80, 400] },
        { what: "betonska plošča", gen: "betona", a: 1.2e-5, at: "1{,}2", l: [5, 20] },
        { what: "steklena palica", gen: "stekla", a: 0.9e-5, at: "0{,}9", l: [0.5, 2] },
      ];
      const S = r.pick(SOL);
      const at = `\\alpha = ${S.at} \\cdot 10^{-5}\\ \\mathrm{K^{-1}}`;
      if (level === 1) {
        const l = S.l[1] > 50 ? r.int(S.l[0], S.l[1]) : r.dec(S.l[0], S.l[1], 1);
        const dT = r.int(10, 60);
        const dl = S.a * l * dT * 1000;
        const d = dl < 1 ? 3 : dl < 10 ? 2 : 1;
        return T(
          `${S.what[0].toUpperCase() + S.what.slice(1)} je dolga $${qty(tx(l), "m")}$. Za koliko milimetrov se podaljša, če se segreje za $${dT}\\ \\mathrm{K}$? ($${at}$) Zaokroži ${dw(d)}.`,
          num(dl, "mm", d, [M(S.a * l * 1000, "Pomnoži še s spremembo temperature."), M(S.a * dT * 1000, "Raztezek je sorazmeren tudi z dolžino.")]),
          "Raztezek je sorazmeren z začetno dolžino in s spremembo temperature. Rezultat pretvori v milimetre.",
          [dat("l", tx(l), "m"), dat("\\Delta T", dT, "K"), at],
          ["\\Delta l"],
          ["\\Delta l = \\alpha\\, l\\, \\Delta T"],
          [`$\\Delta l = ${S.at} \\cdot 10^{-5}\\ \\mathrm{K^{-1}} \\cdot ${qty(tx(l), "m")} \\cdot ${qty(dT, "K")} ${res(dl / 1000, mestaZa(dl / 1000, 6, (y) => y * 1000, d), "m")}$`, `$\\Delta l ${res(dl, d, "mm")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["zima", "tekocina", "prostornina"]);
        if (kind === "zima") {
          const l = S.l[1] > 50 ? r.int(S.l[0], S.l[1]) : r.dec(S.l[0], S.l[1], 1);
          const t1 = -r.int(5, 25);
          const t2 = r.int(20, 45);
          const dT = t2 - t1;
          const dl = S.a * l * dT * 1000;
          const d = dl < 10 ? 2 : 1;
          return T(
            `${S.what[0].toUpperCase() + S.what.slice(1)} ima pri $${t1}\\ ^\\circ\\mathrm{C}$ dolžino $${qty(tx(l), "m")}$. Za koliko milimetrov je daljša poleti pri $${t2}\\ ^\\circ\\mathrm{C}$? ($${at}$) Zaokroži ${dw(d)}.`,
            num(dl, "mm", d, [M(S.a * l * (t2 + t1) * 1000, "Začetna temperatura je negativna: $\\Delta T = t_2 - t_1$."), M(S.a * l * t2 * 1000, "Sprememba temperature je razlika med končno in začetno temperaturo.")]),
            "Najprej določi spremembo temperature (pazi na negativno začetno temperaturo), nato raztezek.",
            [dat("l", tx(l), "m"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`, at],
            ["\\Delta l"],
            ["\\Delta T = t_2 - t_1", "\\Delta l = \\alpha\\, l\\, \\Delta T"],
            [`$\\Delta T = ${t2} - (${t1}) = ${dT}\\ \\mathrm{K}$`, `$\\Delta l = ${S.at} \\cdot 10^{-5} \\cdot ${tx(l)} \\cdot ${dT}\\ \\mathrm{m} ${res(dl / 1000, mestaZa(dl / 1000, 6, (y) => y * 1000, d), "m")}$`, `$\\Delta l ${res(dl, d, "mm")}$`],
          );
        }
        if (kind === "tekocina") {
          const L = r.pick([
            { what: "bencina", b: 9.5e-4, bt: "9{,}5 \\cdot 10^{-4}", where: "rezervoar avtomobila" },
            { what: "etanola", b: 1.1e-3, bt: "1{,}1 \\cdot 10^{-3}", where: "sod" },
            { what: "kurilnega olja", b: 9.0e-4, bt: "9{,}0 \\cdot 10^{-4}", where: "cisterno" },
            { what: "vode", b: 2.1e-4, bt: "2{,}1 \\cdot 10^{-4}", where: "bojler" },
          ]);
          const V = r.int(4, 16) * 5;
          const t1 = r.int(5, 15);
          const t2 = r.int(25, 40);
          const dV = L.b * V * (t2 - t1);
          return T(
            `V ${L.where} natočimo $${V}\\ \\mathrm{L}$ ${L.what} s temperaturo $${t1}\\ ^\\circ\\mathrm{C}$. Za koliko litrov se poveča prostornina, ko se segreje na $${t2}\\ ^\\circ\\mathrm{C}$? ($\\beta = ${L.bt}\\ \\mathrm{K^{-1}}$) Zaokroži na dve decimalki.`,
            num(dV, "L", 2, [M(L.b * V * t2, "Sprememba temperature je $t_2 - t_1$."), M(3 * L.b * V * (t2 - t1), "Za tekočino je podan že prostorninski koeficient $\\beta$ – ne množi ga s 3.")]),
            "Prostorninski raztezek je sorazmeren z začetno prostornino in spremembo temperature.",
            [dat("V", V, "L"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`, `\\beta = ${L.bt}\\ \\mathrm{K^{-1}}`],
            ["\\Delta V"],
            ["\\Delta V = \\beta\\, V\\, \\Delta T"],
            [`$\\Delta T = ${t2} - ${t1} = ${t2 - t1}\\ \\mathrm{K}$`, `$\\Delta V = ${L.bt} \\cdot ${V} \\cdot ${t2 - t1}\\ \\mathrm{L} ${res(dV, 2, "L")}$`],
          );
        }
        const a = r.int(5, 20);
        const V = a ** 3;
        const dT = r.int(50, 300);
        const dV = 3 * S.a * V * dT;
        const what = r.pick([`kocka iz ${S.gen} z robom $${a}\\ \\mathrm{cm}$`, `kovinska kocka iz ${S.gen} z robom $${a}\\ \\mathrm{cm}$`]);
        return T(
          `Za koliko kubičnih centimetrov se poveča prostornina, ko se ${what} segreje za $${dT}\\ \\mathrm{K}$? ($${at}$) Zaokroži na dve decimalki.`,
          num(dV, "cm³", 2, [M(S.a * V * dT, "Za prostornino trdnine uporabi $\\beta = 3\\alpha$."), M(3 * S.a * a * dT, "Uporabi prostornino kocke, ne dolžine roba.")]),
          "Prostorninski razteznostni koeficient trdnine je trikrat večji od linearnega.",
          [dat("a", a, "cm"), dat("\\Delta T", dT, "K"), at],
          ["\\Delta V"],
          ["\\beta = 3\\alpha", "\\Delta V = \\beta\\, V\\, \\Delta T"],
          [`$V = a^3 = ${V}\\ \\mathrm{cm^3}$`, `$\\beta = 3\\alpha = ${tx(3 * S.a * 1e5, 1)} \\cdot 10^{-5}\\ \\mathrm{K^{-1}}$`, `$\\Delta V = \\beta V \\Delta T ${res(dV, 2, "cm^3")}$`],
        );
      }
      if (r.next() < 0.5) {
        const L = r.pick([
          { what: "etanolom", b: 1.1e-3, bt: "1{,}1 \\cdot 10^{-3}" },
          { what: "glicerinom", b: 5.0e-4, bt: "5{,}0 \\cdot 10^{-4}" },
          { what: "živim srebrom", b: 1.8e-4, bt: "1{,}8 \\cdot 10^{-4}" },
          { what: "oljčnim oljem", b: 7.0e-4, bt: "7{,}0 \\cdot 10^{-4}" },
        ]);
        const V = r.int(2, 20) * 50;
        const dT = r.int(20, 70);
        const as = 0.9e-5;
        const over = (L.b - 3 * as) * V * dT;
        const k = 3 + dodatnaMesta((e) => roundHalfUp(L.b * V * dT, 3 + e) - roundHalfUp(3 * as * V * dT, 3 + e), over, 2);
        return T(
          `Steklena posoda je pri sobni temperaturi do roba napolnjena z ${L.what} ($${V}\\ \\mathrm{mL}$). Posodo s tekočino segrejemo za $${dT}\\ \\mathrm{K}$. Koliko mililitrov tekočine izteče? ($\\beta = ${L.bt}\\ \\mathrm{K^{-1}}$, za steklo $\\alpha = 0{,}9 \\cdot 10^{-5}\\ \\mathrm{K^{-1}}$) Zaokroži na dve decimalki.`,
          num(over, "mL", 2, [M(L.b * V * dT, "Razteza se tudi posoda – njena prostornina se poveča za $3\\alpha V \\Delta T$."), M((L.b - as) * V * dT, "Za prostornino posode uporabi $3\\alpha$, ne $\\alpha$.")]),
          "Izteče razlika med povečanjem prostornine tekočine in povečanjem prostornine posode.",
          [dat("V", V, "mL"), dat("\\Delta T", dT, "K"), `\\beta_{tek} = ${L.bt}\\ \\mathrm{K^{-1}}`, "\\alpha_{st} = 0{,}9 \\cdot 10^{-5}\\ \\mathrm{K^{-1}}"],
          ["\\Delta V_{izt}"],
          ["\\Delta V = \\beta\\, V\\, \\Delta T", "\\beta_{st} = 3\\alpha_{st}", "\\Delta V_{izt} = (\\beta_{tek} - 3\\alpha_{st})\\, V\\, \\Delta T"],
          [`$\\Delta V_{tek} = ${L.bt} \\cdot ${V} \\cdot ${dT}\\ \\mathrm{mL} ${res(L.b * V * dT, k, "mL")}$`, `$\\Delta V_{pos} = 3 \\cdot 0{,}9 \\cdot 10^{-5} \\cdot ${V} \\cdot ${dT}\\ \\mathrm{mL} ${res(3 * as * V * dT, k, "mL")}$`, `$\\Delta V_{izt} = \\Delta V_{tek} - \\Delta V_{pos} ${res(over, 2, "mL")}$`],
        );
      }
      const M2 = r.pick([
        { gen: "jekla", a: 1.2e-5, at: "1{,}2" },
        { gen: "medenine", a: 1.9e-5, at: "1{,}9" },
        { gen: "aluminija", a: 2.4e-5, at: "2{,}4" },
      ]);
      const d0 = r.int(30, 120);
      const dd = r.int(4, 12) * 0.01;
      const t0 = 20;
      const dT = dd / (M2.a * d0);
      const t = t0 + dT;
      const k = mestaZa(dT, 1, (y) => t0 + y, 0);
      return T(
        `Obroč iz ${M2.gen} ima pri $${t0}\\ ^\\circ\\mathrm{C}$ notranji premer $${d0}\\ \\mathrm{mm}$. Natakniti ga želimo na os s premerom $${qty(tx(d0 + dd, 2), "mm")}$. Na kolikšno temperaturo moramo obroč najmanj segreti? ($\\alpha = ${M2.at} \\cdot 10^{-5}\\ \\mathrm{K^{-1}}$) Zaokroži na celo število.`,
        num(t, "°C", 0, [M(dT, "To je potrebna sprememba temperature; prištej še začetno temperaturo."), M(t0 + (2 * dd) / (M2.a * d0), "Razlika premerov je že celotno povečanje premera – ne uporabljaj polmera.")], { unitAlternatives: ["C", "stopinj"] }),
        "Premer obroča se mora povečati za razliko premerov. Iz $\\Delta d = \\alpha\\, d\\, \\Delta T$ izrazi $\\Delta T$.",
        [dat("d_0", d0, "mm"), dat("d_{os}", tx(d0 + dd, 2), "mm"), `t_0 = ${t0}\\ ^\\circ\\mathrm{C}`, `\\alpha = ${M2.at} \\cdot 10^{-5}\\ \\mathrm{K^{-1}}`],
        ["t"],
        ["\\Delta d = \\alpha\\, d_0\\, \\Delta T", "t = t_0 + \\Delta T"],
        [`$\\Delta d = ${tx(d0 + dd, 2)} - ${d0}\\ \\mathrm{mm} = ${qty(tx(dd, 2), "mm")}$`, `$\\Delta T = \\dfrac{\\Delta d}{\\alpha d_0} = \\dfrac{${tx(dd, 2)}}{${M2.at} \\cdot 10^{-5} \\cdot ${d0}}\\ \\mathrm{K} ${res(dT, k, "K")}$`, `$t = ${t0}\\ ^\\circ\\mathrm{C} + ${tx(dT, k)}\\ \\mathrm{K} ${eq(t, 0)} ${tx(t, 0)}\\ ^\\circ\\mathrm{C}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-plinska-enacba",
    topics: ["FIZ-SS-2/plinska-enacba"],
    gen(level, r0) {
      // T = t + 273 K ali t + 273,15 K: obe računanji sta pravilni (meritev K-08).
      const seme = r0.int(0, 2147483646);
      return obaKelvina((KEL) => {
      const r = makeRng(seme);
      const n = ime(r);
      const KT = (t) => t + KEL;
      if (level === 1) {
        if (r.next() < 0.55) {
          const p1 = r.int(10, 30) * 10;
          const V1 = r.int(4, 30) * 10;
          const V2 = r.int(2, V1 / 10 - 1) * 10;
          const p2 = (p1 * V1) / V2;
          const ctx = r.pick([`${n} zapre izhod brizgalke, v kateri je $${V1}\\ \\mathrm{cm^3}$ zraka pri tlaku $${p1}\\ \\mathrm{kPa}$, in bat počasi potisne, da se prostornina zmanjša na $${V2}\\ \\mathrm{cm^3}$.`, `V valju tlačilke za kolo je $${V1}\\ \\mathrm{cm^3}$ zraka s tlakom $${p1}\\ \\mathrm{kPa}$. Bat počasi stisne zrak na $${V2}\\ \\mathrm{cm^3}$.`]);
          return T(
            `${ctx} Kolikšen je nov tlak, če se temperatura ne spremeni? Zaokroži na celo število.`,
            num(p2, "kPa", 0, [M((p1 * V2) / V1, "Pri stiskanju se tlak poveča – tlak je obratno sorazmeren s prostornino."), M(p1 + (V1 - V2), "Tlak in prostornina nista povezana z razliko, temveč z zmnožkom $pV = \\text{konst.}$")]),
            "Pri stalni temperaturi je zmnožek tlaka in prostornine stalen (Boylov zakon).",
            [dat("p_1", p1, "kPa"), dat("V_1", V1, "cm^3"), dat("V_2", V2, "cm^3")],
            ["p_2"],
            ["p_1 V_1 = p_2 V_2"],
            [`$p_2 = \\dfrac{p_1 V_1}{V_2} = \\dfrac{${p1} \\cdot ${V1}}{${V2}}\\ \\mathrm{kPa}$`, `$p_2 ${res(p2, 0, "kPa")}$`],
          );
        }
        const T1 = r.int(27, 33) * 10;
        const T2 = r.int(32, 40) * 10;
        const V1 = r.dec(1, 5, 1);
        const V2 = (V1 * T2) / T1;
        return T(
          `Plin v valju s prostim batom (stalen tlak) ima pri temperaturi $${T1}\\ \\mathrm{K}$ prostornino $${qty(tx(V1), "L")}$. Kolikšna je njegova prostornina pri $${T2}\\ \\mathrm{K}$? Zaokroži na dve decimalki.`,
          num(V2, "L", 2, [M((V1 * T1) / T2, "Pri segrevanju se prostornina pri stalnem tlaku poveča: $V \\propto T$."), M(V1 + (T2 - T1) / 100, "Prostornina je sorazmerna s temperaturo, ne raste za razliko.")]),
          "Pri stalnem tlaku je prostornina sorazmerna z absolutno temperaturo.",
          [dat("V_1", tx(V1), "L"), dat("T_1", T1, "K"), dat("T_2", T2, "K")],
          ["V_2"],
          ["\\dfrac{V_1}{T_1} = \\dfrac{V_2}{T_2}"],
          [`$V_2 = V_1 \\cdot \\dfrac{T_2}{T_1} = ${tx(V1)} \\cdot \\dfrac{${T2}}{${T1}}\\ \\mathrm{L}$`, `$V_2 ${res(V2, 2, "L")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const t1 = r.int(-5, 15);
          const t2 = r.int(30, 60);
          const p0 = r.dec(1.8, 3.2, 1);
          const kje = r.pick(["guma", "jeklenka", "kozarec"]);
          // Verjeten absolutni tlak: v gumi 2,8–3,7 bar (1 bar več, kot kaže merilnik), v kozarcu 1,0–1,2 bar.
          const p1 = kje === "guma" ? (p0 < 2.8 ? roundHalfUp(p0 + 1, 1) : p0) : kje === "kozarec" ? roundHalfUp(1 + (p0 - 1.8) / 7, 1) : p0;
          const p2 = (p1 * KT(t2)) / KT(t1);
          const ctx = { guma: `Absolutni tlak v pnevmatiki je pri $${t1}\\ ^\\circ\\mathrm{C}$ enak $${qty(tx(p1), "bar")}$. Po vožnji se zrak v njej segreje na $${t2}\\ ^\\circ\\mathrm{C}$.`, jeklenka: `Jeklenka z dušikom ima pri $${t1}\\ ^\\circ\\mathrm{C}$ absolutni tlak $${qty(tx(p1), "bar")}$. Na soncu se segreje na $${t2}\\ ^\\circ\\mathrm{C}$.`, kozarec: `Zaprt kozarec za vlaganje ima pri $${t1}\\ ^\\circ\\mathrm{C}$ v sebi zrak z absolutnim tlakom $${qty(tx(p1), "bar")}$; segrejemo ga na $${t2}\\ ^\\circ\\mathrm{C}$.` }[kje];
          return T(
            `${ctx} Kolikšen je nov tlak, če se prostornina ne spremeni? Zaokroži na dve decimalki.`,
            num(p2, "bar", 2, [M(t1 !== 0 ? (p1 * t2) / t1 : NaN, "Temperaturo moraš pretvoriti v kelvine."), M((p1 * KT(t1)) / KT(t2), "Pri segrevanju se tlak poveča: $p \\propto T$.")]),
            "Pri stalni prostornini je tlak sorazmeren z absolutno temperaturo. Temperaturi najprej pretvori v kelvine.",
            [dat("p_1", tx(p1), "bar"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`],
            ["p_2"],
            ["\\dfrac{p_1}{T_1} = \\dfrac{p_2}{T_2}", "T = t + 273\\ \\mathrm{K}"],
            [`$T_1 = ${KT(t1)}\\ \\mathrm{K},\\ T_2 = ${KT(t2)}\\ \\mathrm{K}$`, `$p_2 = p_1 \\cdot \\dfrac{T_2}{T_1} = ${tx(p1)} \\cdot \\dfrac{${KT(t2)}}{${KT(t1)}}\\ \\mathrm{bar} ${res(p2, 2, "bar")}$`],
          );
        }
        const p = r.int(10, 200);
        const V = r.int(2, 50);
        const t = r.int(-10, 40);
        const nn = (p * 1e5 * V * 1e-3) / (R_GAS * KT(t));
        const what = r.pick(["jeklenki", "posodi", "potapljaški jeklenki", "zaprti posodi"]); // »v njej«: samo ženski spol
        return T(
          `V ${what} s prostornino $${V}\\ \\mathrm{L}$ je plin pri absolutnem tlaku $${p}\\ \\mathrm{bar}$ in temperaturi $${t}\\ ^\\circ\\mathrm{C}$. Koliko molov plina je v njej? ($R = 8{,}31\\ \\mathrm{J/(mol\\,K)}$, $1\\ \\mathrm{bar} = 10^5\\ \\mathrm{Pa}$) Zaokroži na eno decimalko.`,
          num(nn, "mol", 1, [M(t !== 0 ? (p * 1e5 * V * 1e-3) / (R_GAS * t) : NaN, "Temperaturo pretvori v kelvine."), M((p * V) / (R_GAS * KT(t)), "Tlak pretvori v pascale in prostornino v kubične metre.")]),
          "Uporabi plinsko enačbo; vse količine pretvori v osnovne enote (Pa, m³, K).",
          [dat("V", V, "L"), dat("p", p, "bar"), `t = ${t}\\ ^\\circ\\mathrm{C}`, K.R],
          ["n"],
          ["p V = n R T"],
          [`$p = ${qty(sci(p * 1e5, 2), "Pa")},\\ V = ${qty(sci(V * 1e-3, 1), "m^3")},\\ T = ${KT(t)}\\ \\mathrm{K}$`, `$n = \\dfrac{pV}{RT} = \\dfrac{${sci(p * 1e5, 2)} \\cdot ${sci(V * 1e-3, 1)}}{8{,}31 \\cdot ${KT(t)}}\\ \\mathrm{mol} ${res(nn, 1, "mol")}$`],
        );
      }
      const kind = r.pick(["masa", "mehurcek", "gostota"]);
      if (kind === "masa") {
        const G = r.pick([
          { name: "kisik", f: "O_2", M: 32 },
          { name: "dušik", f: "N_2", M: 28 },
          { name: "helij", f: "He", M: 4 },
          { name: "ogljikov dioksid", f: "CO_2", M: 44 },
          { name: "argon", f: "Ar", M: 40 },
        ]);
        const p = r.int(20, 200);
        const V = r.int(2, 50);
        const t = r.int(5, 35);
        const m = (p * 1e5 * V * 1e-3 * G.M * 1e-3) / (R_GAS * KT(t));
        const nn = (p * 1e5 * V * 1e-3) / (R_GAS * KT(t));
        return T(
          `Jeklenka s prostornino $${V}\\ \\mathrm{L}$ vsebuje ${G.name} ($\\mathrm{${G.f}}$, $M = ${G.M}\\ \\mathrm{g/mol}$) pri absolutnem tlaku $${p}\\ \\mathrm{bar}$ in temperaturi $${t}\\ ^\\circ\\mathrm{C}$. Kolikšna je masa plina? ($R = 8{,}31\\ \\mathrm{J/(mol\\,K)}$) Zaokroži na dve decimalki.`,
          num(m, "kg", 2, [M((p * 1e5 * V * 1e-3 * G.M * 1e-3) / (R_GAS * t), "Temperaturo pretvori v kelvine."), M((p * 1e5 * V * 1e-3) / (R_GAS * KT(t)), "To je množina snovi v molih; pomnoži jo še z molsko maso.")]),
          "Iz plinske enačbe izračunaj množino snovi, nato maso. Pazi na enote: Pa, m³, K, kg/mol.",
          [dat("V", V, "L"), dat("p", p, "bar"), `t = ${t}\\ ^\\circ\\mathrm{C}`, dat("M", G.M, "g/mol"), K.R],
          ["m"],
          ["p V = \\dfrac{m}{M} R T", "m = \\dfrac{p V M}{R T}"],
          [`$p = ${qty(sci(p * 1e5, 2), "Pa")},\\ V = ${qty(sci(V * 1e-3, 1), "m^3")},\\ T = ${KT(t)}\\ \\mathrm{K},\\ M = ${qty(tx(G.M / 1000), "kg/mol")}$`, `$n = \\dfrac{pV}{RT} ${res(nn, mestaZa(nn, 1, (y) => (y * G.M) / 1000, 2), "mol")}$`, `$m = n M ${res(m, 2, "kg")}$`],
        );
      }
      if (kind === "mehurcek") {
        const h = r.int(5, 40);
        const t1 = r.int(4, 10);
        const t2 = r.int(15, 28);
        const V1 = r.dec(0.5, 4, 1);
        const p0 = 1.0e5;
        const p1 = p0 + 1000 * GZ * h;
        const V2 = (V1 * p1 * KT(t2)) / (p0 * KT(t1));
        return T(
          `Potapljač v jezeru na globini $${h}\\ \\mathrm{m}$ (voda $${t1}\\ ^\\circ\\mathrm{C}$) izpusti mehurček s prostornino $${qty(tx(V1), "cm^3")}$. Kolikšna je prostornina mehurčka tik pod gladino, kjer je voda $${t2}\\ ^\\circ\\mathrm{C}$? Zračni tlak je $${qty("1{,}0 \\cdot 10^5", "Pa")}$. Zaokroži na dve decimalki.`,
          num(V2, "cm³", 2, [M((V1 * p1) / p0, "Upoštevaj tudi spremembo temperature."), M((V1 * (1000 * GZ * h)) / p0 * (KT(t2) / KT(t1)), "Tlak v globini je vsota zračnega in hidrostatičnega tlaka."), M((V1 * KT(t2)) / KT(t1), "Upoštevaj, da je tlak v globini večji od tlaka pri gladini.")]),
          "Tlak na globini je zračni tlak plus hidrostatični tlak. Nato uporabi splošno plinsko enačbo za stalno množino plina.",
          [dat("h", h, "m"), dat("V_1", tx(V1), "cm^3"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`, dat("p_0", "1{,}0 \\cdot 10^5", "Pa"), "\\rho_v = 1000\\ \\mathrm{kg/m^3}", K.g],
          ["V_2"],
          ["p_1 = p_0 + \\rho g h", "\\dfrac{p_1 V_1}{T_1} = \\dfrac{p_2 V_2}{T_2}"],
          [`$p_1 = 1{,}0 \\cdot 10^5\\ \\mathrm{Pa} + 1000 \\cdot ${G_TEX} \\cdot ${h}\\ \\mathrm{Pa} ${res(p1, 0, "Pa")}$`, `$T_1 = ${KT(t1)}\\ \\mathrm{K},\\ T_2 = ${KT(t2)}\\ \\mathrm{K}$`, `$V_2 = V_1 \\cdot \\dfrac{p_1}{p_0} \\cdot \\dfrac{T_2}{T_1} ${res(V2, 2, "cm^3")}$`],
        );
      }
      const p = r.int(85, 105);
      const t = r.int(-15, 35);
      const rho = (p * 1e3 * 0.029) / (R_GAS * KT(t));
      const where = r.pick(["na vrhu hriba", "ob morju", "v planinski koči", "v mestu"]);
      return T(
        `${where[0].toUpperCase() + where.slice(1)} je zračni tlak $${p}\\ \\mathrm{kPa}$, temperatura pa $${t}\\ ^\\circ\\mathrm{C}$. Kolikšna je gostota zraka ($M = 29\\ \\mathrm{g/mol}$)? ($R = 8{,}31\\ \\mathrm{J/(mol\\,K)}$) Zaokroži na tri decimalke.`,
        num(rho, "kg/m³", 3, [M(t !== 0 ? (p * 1e3 * 0.029) / (R_GAS * t) : NaN, "Temperaturo pretvori v kelvine."), M((p * 1e3 * 29) / (R_GAS * KT(t)), "Molsko maso pretvori v kg/mol.")]),
        "V plinski enačbi zapiši množino kot $m/M$ in deli s prostornino: $\\rho = m/V$.",
        [dat("p", p, "kPa"), `t = ${t}\\ ^\\circ\\mathrm{C}`, dat("M", 29, "g/mol"), K.R],
        ["\\rho"],
        ["pV = \\dfrac{m}{M} RT", "\\rho = \\dfrac{p M}{R T}"],
        [`$p = ${p * 1000}\\ \\mathrm{Pa},\\ T = ${KT(t)}\\ \\mathrm{K},\\ M = 0{,}029\\ \\mathrm{kg/mol}$`, `$\\rho = \\dfrac{p M}{R T} = \\dfrac{${p * 1000} \\cdot 0{,}029}{8{,}31 \\cdot ${KT(t)}}\\ \\mathrm{kg/m^3} ${res(rho, 3, "kg/m^3")}$`],
      );
      });
    },
  },
  {
    id: "dod-fiz-ss-prvi-zakon",
    topics: ["FIZ-SS-2/termodinamika"],
    gen(level, r) {
      const n = ime(r);
      const law = "A + Q = \\Delta W_n";
      if (level === 1) {
        if (r.next() < 0.5) {
          const Q = r.int(5, 60) * 10;
          const Ap = r.int(1, Q / 10 - 1) * 10;
          const dW = Q - Ap;
          return T(
            `Plin v valju prejme $${Q}\\ \\mathrm{J}$ toplote in pri tem z razpenjanjem opravi $${Ap}\\ \\mathrm{J}$ dela. Za koliko se spremeni njegova notranja energija?`,
            num(dW, "J", null, [M(Q + Ap, "Delo, ki ga plin opravi, mu energijo odvzame: $A = -A'$."), M(-dW, "Plin prejme več toplote, kot odda z delom, zato se notranja energija poveča.")], { tolerance: 1e-9 }),
            "Prvi zakon termodinamike $A + Q = \\Delta W_n$: $A$ je delo, ki ga plin prejme od okolice. Ko plin opravi delo, je $A$ negativen.",
            [dat("Q", Q, "J"), dat("A'", Ap, "J")],
            ["\\Delta W_n"],
            [law, "A = -A'"],
            [`Plin opravi delo, zato je delo, ki ga plin prejme, $A = -${Ap}\\ \\mathrm{J}$.`, `$\\Delta W_n = A + Q = -${Ap}\\ \\mathrm{J} + ${Q}\\ \\mathrm{J} = ${qty(dW, "J")}$`],
          );
        }
        const A = r.int(5, 50) * 10;
        const Qo = r.int(1, 60) * 10;
        const dW = A - Qo;
        const ctx = r.pick(["Ko stisnemo plin v tlačilki", "Ko bat stisne zrak v valju motorja", "Ko kompresor stisne plin"]);
        return T(
          `${ctx}, opravimo na plinu $${A}\\ \\mathrm{J}$ dela, plin pa odda okolici $${Qo}\\ \\mathrm{J}$ toplote. Za koliko se spremeni notranja energija plina? (Zmanjšanje zapiši z negativnim predznakom.)`,
          num(dW, "J", null, [M(A + Qo, "Oddana toplota zmanjša notranjo energijo: $Q$ je negativen."), M(Qo - A, "Delo, ki ga opravimo na plinu, notranjo energijo poveča.")], { tolerance: 1e-9 }),
          "Delo, ki ga plin prejme od okolice, je pozitivno, oddana toplota je negativna.",
          [dat("A", A, "J"), dat("Q_{odd}", Qo, "J")],
          ["\\Delta W_n"],
          [law],
          [`$Q = -${Qo}\\ \\mathrm{J}$ (plin toploto odda), $A = +${A}\\ \\mathrm{J}$`, `$\\Delta W_n = A + Q = ${A}\\ \\mathrm{J} - ${Qo}\\ \\mathrm{J} = ${qty(dW, "J")}$`],
        );
      }
      if (level === 2) {
        const p = r.int(10, 40) * 10;
        const V1 = r.dec(1, 5, 1);
        const dV = r.dec(0.5, 4, 1);
        const Ap = p * dV;
        const Q = roundHalfUp(Ap * r.dec(1.6, 3.5, 2), -1);
        const dW = Q - Ap;
        return T(
          `Plin v valju z bremenjenim batom se pri stalnem tlaku $${p}\\ \\mathrm{kPa}$ razširi s $${qty(tx(V1), "L")}$ na $${qty(tx(V1 + dV), "L")}$. Pri tem prejme $${Q}\\ \\mathrm{J}$ toplote. Za koliko se poveča njegova notranja energija?`,
          num(dW, "J", 0, [M(Q + Ap, "Plin pri razpenjanju delo oddaja, zato je delo, ki ga prejme, negativno: $A = -p\\,\\Delta V$."), M(Q - p * (V1 + dV), "Velikost dela pri stalnem tlaku je $p \\Delta V$, kjer je $\\Delta V$ sprememba prostornine.")]),
          "Najprej izračunaj delo, ki ga plin prejme pri stalnem tlaku: $A = -p\\,\\Delta V$ (tlak v Pa, prostornina v m³).",
          [dat("p", p, "kPa"), dat("V_1", tx(V1), "L"), dat("V_2", tx(V1 + dV), "L"), dat("Q", Q, "J")],
          ["\\Delta W_n"],
          ["A = -p\\,\\Delta V", law],
          [`$\\Delta V = ${qty(tx(dV), "L")} = ${qty(sci(dV * 1e-3, 1), "m^3")}$`, `$A = -p \\Delta V = -${p * 1000}\\ \\mathrm{Pa} \\cdot ${sci(dV * 1e-3, 1)}\\ \\mathrm{m^3} = ${qty(tx(-Ap), "J")}$`, `$\\Delta W_n = A + Q = ${tx(-Ap)} + ${Q}\\ \\mathrm{J} ${res(dW, 0, "J")}$`],
        );
      }
      const nn = r.dec(0.2, 3, 1);
      const dT = r.int(10, 80);
      const gas = r.pick(["helij", "argon", "neon"]);
      if (r.next() < 0.6) {
        const Q = 2.5 * nn * R_GAS * dT;
        const [dWn, A] = [1.5 * nn * R_GAS * dT, -nn * R_GAS * dT];
        const k = 1 + dodatnaMesta((e) => roundHalfUp(dWn, 1 + e) - roundHalfUp(A, 1 + e), Q, 0);
        return T(
          `Koliko toplote moramo dovesti $${tx(nn)}\\ \\mathrm{mol}$ enoatomnega plina (${gas}), da se pri stalnem tlaku segreje za $${dT}\\ \\mathrm{K}$? Notranja energija enoatomnega plina je $W_n = \\tfrac{3}{2} n R T$. ($R = 8{,}31\\ \\mathrm{J/(mol\\,K)}$) Zaokroži na celo število.`,
          num(Q, "J", 0, [M(1.5 * nn * R_GAS * dT, "To je le sprememba notranje energije; plin pri stalnem tlaku opravi še delo $p\\Delta V = nR\\Delta T$."), M(nn * R_GAS * dT, "To je le delo plina; dodaj še spremembo notranje energije.")]),
          "Toplota gre v povečanje notranje energije in v delo, ki ga plin opravi pri razpenjanju ($p\\Delta V = nR\\Delta T$).",
          [dat("n", tx(nn), "mol"), dat("\\Delta T", dT, "K"), K.R],
          ["Q"],
          ["\\Delta W_n = \\tfrac{3}{2} n R \\Delta T", "A = -p\\Delta V = -n R \\Delta T", "Q = \\Delta W_n - A"],
          [`$\\Delta W_n = \\tfrac{3}{2} \\cdot ${tx(nn)} \\cdot 8{,}31 \\cdot ${dT}\\ \\mathrm{J} ${res(dWn, k, "J")}$`, `$A = -${tx(nn)} \\cdot 8{,}31 \\cdot ${dT}\\ \\mathrm{J} ${res(A, k, "J")}$`, `$Q = \\Delta W_n - A ${res(Q, 0, "J")}$`],
        );
      }
      const Q = r.int(20, 200) * 10;
      const dWn = 1.5 * nn * R_GAS * dT;
      if (dWn >= Q) return null;
      const Ap = Q - dWn;
      const k = mestaZa(dWn, 1, (y) => Q - y, 0);
      return T(
        `Vzorec ${gas === "helij" ? "helija" : gas === "argon" ? "argona" : "neona"} z množino $${tx(nn)}\\ \\mathrm{mol}$ prejme $${Q}\\ \\mathrm{J}$ toplote in se pri tem segreje za $${dT}\\ \\mathrm{K}$. Koliko dela opravi plin? Notranja energija enoatomnega plina je $W_n = \\tfrac{3}{2} n R T$, $R = 8{,}31\\ \\mathrm{J/(mol\\,K)}$. Zaokroži na celo število.`,
        num(Ap, "J", 0, [M(dWn, "To je sprememba notranje energije; delo je razlika med toploto in to spremembo."), M(Q + dWn, "Prejeta toplota se razdeli na notranjo energijo in delo – odštej."), M(nn * R_GAS * dT, "Delo $nR\\Delta T$ velja le pri stalnem tlaku; tu uporabi prvi zakon.")]),
        "Izračunaj spremembo notranje energije, iz prvega zakona $A + Q = \\Delta W_n$ delo $A$, ki ga plin prejme; plin opravi delo $A' = -A$.",
        [dat("n", tx(nn), "mol"), dat("Q", Q, "J"), dat("\\Delta T", dT, "K"), K.R],
        ["A'"],
        ["\\Delta W_n = \\tfrac{3}{2} n R \\Delta T", "A = \\Delta W_n - Q", "A' = -A"],
        [`$\\Delta W_n = \\tfrac{3}{2} \\cdot ${tx(nn)} \\cdot 8{,}31 \\cdot ${dT}\\ \\mathrm{J} ${res(dWn, k, "J")}$`, `$A = \\Delta W_n - Q = ${tx(dWn, k)} - ${Q}\\ \\mathrm{J} ${res(-Ap, 0, "J")}$`, `Plin opravi delo $A' = -A ${res(Ap, 0, "J")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-toplotni-stroji",
    topics: ["FIZ-SS-2/termodinamika"],
    gen(level, r0) {
      // T = t + 273 K ali t + 273,15 K: obe računanji sta pravilni (meritev K-08).
      const seme = r0.int(0, 2147483646);
      return obaKelvina((KEL) => {
      const r = makeRng(seme);
      const n = ime(r);
      if (level === 1) {
        const S = r.pick(["Bencinski motor", "Parni stroj", "Dizelski motor", "Stirlingov motor", "Turbina v termoelektrarni"]);
        if (r.next() < 0.6) {
          const Q1 = r.int(10, 90) * 100;
          const A = r.int(Math.ceil(Q1 * 0.12 / 10), Math.floor(Q1 * 0.45 / 10)) * 10;
          const eta = (A / Q1) * 100;
          const k = mestaZa(A / Q1, 4, (y) => y * 100, 1);
          return T(
            `${S} v enem ciklu prejme $${Q1}\\ \\mathrm{J}$ toplote in opravi $${A}\\ \\mathrm{J}$ dela. Kolikšen je izkoristek v odstotkih? Zaokroži na eno decimalko.`,
            num(eta, "%", 1, [M((Q1 / A) * 100, "Izkoristek je delo, deljeno s prejeto toploto – ne obratno."), M(((Q1 - A) / Q1) * 100, "To je delež oddane toplote; izkoristek je delež toplote, ki se pretvori v delo.")]),
            "Izkoristek pove, kolikšen del prejete toplote stroj pretvori v delo.",
            [dat("Q_1", Q1, "J"), dat("A", A, "J")],
            ["\\eta"],
            ["\\eta = \\dfrac{A}{Q_1}"],
            [`$\\eta = \\dfrac{${A}}{${Q1}} ${res(A / Q1, k)}$`, `$\\eta ${res(eta, 1, "\\%")}$`],
          );
        }
        const Q1 = r.int(5, 60) * 100;
        const eta = r.int(15, 45);
        const A = (Q1 * eta) / 100;
        return T(
          `${S} ima izkoristek $${eta}\\ \\%$. Koliko dela opravi, ko prejme $${Q1}\\ \\mathrm{kJ}$ toplote?`,
          num(A, "kJ", null, [M(Q1 * eta, "Odstotke pretvori v decimalno število."), M(Q1 - A, "To je toplota, ki jo stroj odda; delo je $\\eta Q_1$.")], { tolerance: 1e-9 }),
          "Delo je izkoristek, pomnožen s prejeto toploto.",
          [dat("\\eta", eta, "\\%"), dat("Q_1", Q1, "kJ")],
          ["A"],
          ["A = \\eta\\, Q_1"],
          [`$\\eta = ${eta}\\ \\% = ${tx(eta / 100)}$`, `$A = ${tx(eta / 100)} \\cdot ${qty(Q1, "kJ")} = ${qty(tx(A), "kJ")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const Q1 = r.int(20, 90) * 100;
          const Q2 = r.int(Math.ceil(Q1 * 0.55 / 100), Math.floor(Q1 * 0.85 / 100)) * 100;
          const eta = ((Q1 - Q2) / Q1) * 100;
          return T(
            `Toplotni stroj v vsakem ciklu prejme $${Q1}\\ \\mathrm{J}$ toplote iz toplega rezervoarja in odda $${Q2}\\ \\mathrm{J}$ toplote hladnemu rezervoarju. Kolikšen je izkoristek v odstotkih? Zaokroži na eno decimalko.`,
            num(eta, "%", 1, [M((Q2 / Q1) * 100, "To je delež oddane toplote; delo je razlika $Q_1 - Q_2$."), M(((Q1 - Q2) / Q2) * 100, "Delo deli s prejeto toploto $Q_1$, ne z oddano.")]),
            "Delo stroja je razlika med prejeto in oddano toploto.",
            [dat("Q_1", Q1, "J"), dat("Q_2", Q2, "J")],
            ["\\eta"],
            ["A = Q_1 - Q_2", "\\eta = \\dfrac{A}{Q_1}"],
            [`$A = ${Q1} - ${Q2}\\ \\mathrm{J} = ${Q1 - Q2}\\ \\mathrm{J}$`, `$\\eta = \\dfrac{${Q1 - Q2}}{${Q1}} \\cdot 100\\ \\% ${res(eta, 1, "\\%")}$`],
          );
        }
        const t1 = r.int(15, 60) * 10;
        const t2 = r.int(1, 8) * 5;
        const eta = (1 - (t2 + KEL) / (t1 + KEL)) * 100;
        const S = r.pick(["Parna turbina", "Plinska turbina", "Toplotni stroj", "Motor"]);
        return T(
          `${S} deluje med toplim rezervoarjem s temperaturo $${t1}\\ ^\\circ\\mathrm{C}$ in hladnim s temperaturo $${t2}\\ ^\\circ\\mathrm{C}$. Kolikšen je največji mogoči (Carnotov) izkoristek? Zaokroži na eno decimalko.`,
          num(eta, "%", 1, [M((1 - t2 / t1) * 100, "Temperaturi pretvori v kelvine."), M(((t2 + KEL) / (t1 + KEL)) * 100, "Izkoristek je $1 - T_2/T_1$.")]),
          "Največji izkoristek je odvisen le od absolutnih temperatur obeh rezervoarjev.",
          [`t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`],
          ["\\eta_C"],
          ["\\eta_C = 1 - \\dfrac{T_2}{T_1}"],
          [`$T_1 = ${t1 + KEL}\\ \\mathrm{K},\\ T_2 = ${t2 + KEL}\\ \\mathrm{K}$`, `$\\eta_C = 1 - \\dfrac{${t2 + KEL}}{${t1 + KEL}} \\approx ${tx(eta / 100, mestaZa(eta / 100, 4, (y) => y * 100, 1))}$`, `$\\eta_C ${res(eta, 1, "\\%")}$`],
        );
      }
      if (r.next() < 0.5) {
        const P = r.int(2, 12) * 50;
        const eta = r.int(30, 42);
        const F = r.pick([
          { name: "premoga", q: 29 },
          { name: "lignita", q: 11 },
          { name: "zemeljskega plina", q: 50 },
          { name: "kurilnega olja", q: 42 },
        ]);
        const Q1 = (P * 1e6 * 3600) / (eta / 100);
        const m = Q1 / (F.q * 1e6) / 1000;
        return T(
          `Termoelektrarna z električno močjo $${P}\\ \\mathrm{MW}$ ima izkoristek $${eta}\\ \\%$. Koliko ton ${F.name} (kurilna vrednost $${F.q}\\ \\mathrm{MJ/kg}$) porabi v $1\\ \\mathrm{h}$? Zaokroži na eno decimalko.`,
          num(m, "t", 1, [M((P * 1e6 * 3600) / (F.q * 1e6) / 1000, "Upoštevaj izkoristek: elektrarna mora prejeti več toplote, kot odda električne energije."), M((P * 1e6 * 3600 * (eta / 100)) / (F.q * 1e6) / 1000, "Električno energijo deli z izkoristkom, ne množi.")]),
          "Najprej izračunaj električno energijo v eni uri, nato potrebno toploto ($Q_1 = A/\\eta$) in maso goriva.",
          [dat("P", P, "MW"), dat("\\eta", eta, "\\%"), dat("t", 1, "h"), dat("q", F.q, "MJ/kg")],
          ["m"],
          ["A = P t", "Q_1 = \\dfrac{A}{\\eta}", "m = \\dfrac{Q_1}{q}"],
          [`$A = P t = ${P} \\cdot 10^6\\ \\mathrm{W} \\cdot 3600\\ \\mathrm{s} = ${qty(sci(P * 1e6 * 3600, 2), "J")}$`, `$Q_1 = \\dfrac{A}{\\eta} \\approx ${qty(sci(Q1, 3), "J")}$`, `$m = \\dfrac{Q_1}{q} ${res(m * 1000, mestaZa(m * 1000, 0, (y) => y / 1000, 1), "kg")} ${res(m, 1, "t")}$`],
        );
      }
      const t2 = r.int(1, 6) * 5;
      const eta = r.int(30, 65);
      const T1 = (t2 + KEL) / (1 - eta / 100);
      return T(
        `Hladni rezervoar toplotnega stroja ima temperaturo $${t2}\\ ^\\circ\\mathrm{C}$. Najmanj kolikšna mora biti temperatura toplega rezervoarja, da bi bil Carnotov izkoristek $${eta}\\ \\%$? Rezultat zapiši v $^\\circ\\mathrm{C}$ in zaokroži na celo število.`,
        num(T1 - KEL, "°C", 0, [M(T1, "To je temperatura v kelvinih; pretvori jo v stopinje Celzija."), M(t2 / (1 - eta / 100), "Računaj z absolutnimi temperaturami (v kelvinih)."), M((t2 + KEL) * (1 + eta / 100) - 273, "Iz $\\eta = 1 - T_2/T_1$ izrazi $T_1 = T_2/(1-\\eta)$.")], { unitAlternatives: ["C", "stopinj"] }),
        "Iz $\\eta = 1 - \\dfrac{T_2}{T_1}$ izrazi $T_1$. Ne pozabi pretvoriti v kelvine in nazaj.",
        [`t_2 = ${t2}\\ ^\\circ\\mathrm{C}`, dat("\\eta_C", eta, "\\%")],
        ["t_1"],
        ["\\eta_C = 1 - \\dfrac{T_2}{T_1}", "T_1 = \\dfrac{T_2}{1 - \\eta_C}"],
        [`$T_2 = ${t2 + KEL}\\ \\mathrm{K}$`, `$T_1 = \\dfrac{${t2 + KEL}}{1 - ${tx(eta / 100)}}\\ \\mathrm{K} ${res(T1, 1, "K")}$`, `$t_1 = T_1 - 273 ${eq(T1 - KEL, 0)} ${tx(T1 - KEL, 0)}\\ ^\\circ\\mathrm{C}$`],
      );
      });
    },
  },
  {
    id: "dod-fiz-ss-coulomb",
    topics: ["FIZ-SS-2/elektricni-naboj-in-coulombov-zakon"],
    gen(level, r) {
      const n = ime(r);
      const k = 1 / (4 * Math.PI * EPS0);
      const cst = "($\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/Vm}$)";
      const coul = "F = \\dfrac{e_1 e_2}{4\\pi\\varepsilon_0 r^2}";
      if (level === 1) {
        if (r.next() < 0.45) {
          const mant = r.dec(1.1, 9.9, 1);
          const ex = r.int(12, 14);
          const N = mant * 10 ** ex;
          const q = N * E0 * 1e6;
          const what = r.pick(["Glavnik se pri česanju naelektri", "Balon se z drgnjenjem ob pulover naelektri", "Plastična palica se z drgnjenjem naelektri"]);
          return T(
            `${what} tako, da ima $${tx(mant)} \\cdot 10^{${ex}}$ odvečnih elektronov. Kolikšna je velikost naboja v mikrocoulombih? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$) Zaokroži na dve decimalki.`,
            num(q, "µC", 2, [M(N / E0 / 1e30, "Število elektronov pomnoži z osnovnim nabojem, ne deli."), M(q * 1e6, "Naboj pretvori v mikrocoulombe: $1\\ \\mathrm{\\mu C} = 10^{-6}\\ \\mathrm{C}$.")], { unitAlternatives: ["µAs", "uAs"] }),
            "Naboj je število elektronov, pomnoženo z osnovnim nabojem.",
            [`N = ${tx(mant)} \\cdot 10^{${ex}}`, K.e0],
            ["e"],
            ["e = N e_0"],
            [`$e = ${tx(mant)} \\cdot 10^{${ex}} \\cdot 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As} \\approx ${qty(sci(q * 1e-6, 3), "C")}$`, `$e ${res(q, 2, "\\mathrm{\\mu C}")}$`],
          );
        }
        const q1 = r.int(1, 9);
        const q2 = r.int(1, 9);
        const rr = r.dec(0.1, 1.5, 1);
        const F = (k * q1 * 1e-6 * q2 * 1e-6) / (rr * rr);
        return T(
          `Točkasta naboja $${q1}\\ \\mathrm{\\mu C}$ in $${q2}\\ \\mathrm{\\mu C}$ sta $${qty(tx(rr), "m")}$ narazen. S kolikšno silo se odbijata? ${cst} Zaokroži na dve decimalki.`,
          num(F, "N", 2, [M((k * q1 * q2 * 1e-12) / rr, "Razdaljo je treba kvadrirati."), M((q1 * q2 * 1e-12) / (EPS0 * rr * rr), "V imenovalcu je $4\\pi\\varepsilon_0$, ne le $\\varepsilon_0$.")]),
          "Uporabi Coulombov zakon; naboja pretvori v coulombe ($1\\ \\mathrm{\\mu C} = 10^{-6}\\ \\mathrm{C}$).",
          [dat("e_1", q1, "\\mathrm{\\mu C}"), dat("e_2", q2, "\\mathrm{\\mu C}"), dat("r", tx(rr), "m"), K.eps0],
          ["F"],
          [coul],
          [`$e_1 e_2 = ${q1} \\cdot 10^{-6} \\cdot ${q2} \\cdot 10^{-6}\\ \\mathrm{A^2s^2} = ${q1 * q2} \\cdot 10^{-12}\\ \\mathrm{A^2s^2}$`, `$F = \\dfrac{${q1 * q2} \\cdot 10^{-12}}{4\\pi \\cdot 8{,}85 \\cdot 10^{-12} \\cdot (${tx(rr)})^2}\\ \\mathrm{N} ${res(F, 2, "N")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const q1 = r.int(5, 90);
          const q2 = r.int(5, 90);
          const rcm = r.int(2, 30);
          const F = (k * q1 * 1e-9 * q2 * 1e-9) / (rcm / 100) ** 2;
          const ctx = r.pick([`Kroglici z nabojema $${q1}\\ \\mathrm{nC}$ in $-${q2}\\ \\mathrm{nC}$ sta $${rcm}\\ \\mathrm{cm}$ narazen.`, `Dva lahka balončka z nabojema $${q1}\\ \\mathrm{nC}$ in $${q2}\\ \\mathrm{nC}$ visita $${rcm}\\ \\mathrm{cm}$ narazen.`]);
          return T(
            `${ctx} Kolikšna je velikost sile med njima v milinewtonih? ${cst} Zaokroži na tri decimalke.`,
            num(F * 1000, "mN", 3, [M((k * q1 * q2 * 1e-18) / (rcm / 100) * 1000, "Razdaljo je treba kvadrirati."), M(((k * q1 * q2 * 1e-18) / (rcm * rcm)) * 1000, "Razdaljo pretvori v metre.")]),
            "Naboja pretvori v coulombe ($1\\ \\mathrm{nC} = 10^{-9}\\ \\mathrm{C}$), razdaljo v metre, nato uporabi Coulombov zakon.",
            [dat("e_1", q1, "nC"), dat("e_2", q2, "nC"), dat("r", rcm, "cm"), K.eps0],
            ["F"],
            [coul],
            [`$e_1 e_2 = ${q1 * q2} \\cdot 10^{-18}\\ \\mathrm{A^2s^2},\\ r = ${qty(tx(rcm / 100), "m")}$`, `$F = \\dfrac{e_1 e_2}{4\\pi\\varepsilon_0 r^2} ${resPot(F, 3, (y) => y * 1000, 3, "N")}$`, `$F ${res(F * 1000, 3, "mN")}$`],
          );
        }
        const F1 = r.dec(0.5, 20, 1);
        const kr = r.pick([2, 3, 0.5]);
        const kq = r.pick([2, 3, 1]);
        const F2 = (F1 * kq) / (kr * kr);
        const kk = mestaZa(kq / (kr * kr), 4, (y) => F1 * y, 2);
        const rtxt = kr === 0.5 ? "razdaljo med njima zmanjšamo na polovico" : `razdaljo med njima povečamo na ${kr === 2 ? "dvakratno" : "trikratno"} vrednost`;
        const qtxt = kq === 1 ? "" : ` in hkrati en naboj povečamo na ${kq === 2 ? "dvakratno" : "trikratno"} vrednost`;
        return T(
          `Točkasta naboja se privlačita s silo $${qty(tx(F1), "N")}$. Kolikšna je sila, če ${rtxt}${qtxt}? Zaokroži na dve decimalki.`,
          num(F2, "N", 2, [M((F1 * kq) / kr, "Sila je obratno sorazmerna s kvadratom razdalje, ne z razdaljo."), M(F1 * kq * kr * kr, "Ko se razdalja poveča, se sila zmanjša."), M(F1 / (kr * kr), "Upoštevaj tudi spremembo naboja.")]),
          "Sila je sorazmerna z zmnožkom nabojev in obratno sorazmerna s kvadratom razdalje.",
          [dat("F_1", tx(F1), "N")],
          ["F_2"],
          ["F \\propto \\dfrac{e_1 e_2}{r^2}", "F_2 = F_1 \\cdot \\dfrac{e_2'}{e_2} \\cdot \\left(\\dfrac{r_1}{r_2}\\right)^2"],
          [`$\\dfrac{F_2}{F_1} = ${kq} \\cdot \\left(\\dfrac{1}{${tx(kr)}}\\right)^2 ${res(kq / (kr * kr), kk)}$`, `$F_2 = ${tx(F1)}\\ \\mathrm{N} \\cdot ${tx(kq / (kr * kr), kk)} ${res(F2, 2, "N")}$`],
        );
      }
      const kind = r.pick(["dotik", "tri", "razdalja"]);
      if (kind === "dotik") {
        const q1 = r.int(1, 12);
        const q2 = -r.int(1, 12);
        if (q1 + q2 === 0) return null;
        const qq = (q1 + q2) / 2;
        const rcm = r.int(5, 40);
        const F = (k * (qq * 1e-6) ** 2) / (rcm / 100) ** 2;
        return T(
          `Enaki kovinski kroglici imata naboja $${q1}\\ \\mathrm{\\mu C}$ in $${q2}\\ \\mathrm{\\mu C}$. ${n} ju za hip stakne, nato ju razmakne na razdaljo $${rcm}\\ \\mathrm{cm}$. Kolikšna je sila med njima? ${cst} Zaokroži na dve decimalki.`,
          num(F, "N", 2, [M((k * Math.abs(q1 * q2) * 1e-12) / (rcm / 100) ** 2, "Ob stiku se naboj prerazporedi: vsaka kroglica dobi polovico skupnega naboja."), M((k * ((q1 - q2) / 2) ** 2 * 1e-12) / (rcm / 100) ** 2, "Naboja imata nasprotna predznaka – skupni naboj je njuna vsota s predznakoma.")]),
          "Ob stiku enakih kroglic se skupni naboj razdeli na pol. Šele potem uporabi Coulombov zakon.",
          [dat("e_1", q1, "\\mathrm{\\mu C}"), dat("e_2", q2, "\\mathrm{\\mu C}"), dat("r", rcm, "cm"), K.eps0],
          ["F"],
          ["e' = \\dfrac{e_1 + e_2}{2}", "F = \\dfrac{e'^2}{4\\pi\\varepsilon_0 r^2}"],
          [`$e' = \\dfrac{${q1} + (${q2})}{2}\\ \\mathrm{\\mu C} = ${qty(tx(qq), "\\mathrm{\\mu C}")}$`, `$r = ${qty(tx(rcm / 100), "m")}$`, `$F = \\dfrac{(${tx(qq)} \\cdot 10^{-6})^2}{4\\pi\\varepsilon_0 \\cdot (${tx(rcm / 100)})^2}\\ \\mathrm{N} ${res(F, 2, "N")}$`],
        );
      }
      if (kind === "tri") {
        const q1 = r.int(1, 9);
        const q2 = r.int(1, 9);
        const q3 = r.int(1, 5);
        const d = r.int(10, 40);
        const x = r.int(2, d - 2);
        const F13 = (k * q1 * q3 * 1e-12) / (x / 100) ** 2;
        const F23 = (k * q2 * q3 * 1e-12) / ((d - x) / 100) ** 2;
        const F = Math.abs(F13 - F23);
        if (F < 0.01) return null;
        const kk = 3 + dodatnaMesta((e) => Math.abs(roundHalfUp(F13, 3 + e) - roundHalfUp(F23, 3 + e)), F, 2);
        return T(
          `Pozitivna točkasta naboja $${q1}\\ \\mathrm{\\mu C}$ in $${q2}\\ \\mathrm{\\mu C}$ sta $${d}\\ \\mathrm{cm}$ narazen. Na zveznico, $${x}\\ \\mathrm{cm}$ od prvega naboja, postavimo naboj $${q3}\\ \\mathrm{\\mu C}$. Kolikšna je velikost rezultante sil nanj? ${cst} Zaokroži na dve decimalki.`,
          num(F, "N", 2, [M(F13 + F23, "Sili kažeta v nasprotni smeri (oba naboja ga odbijata), zato ju odštej."), M(F13, "Upoštevaj obe sili.")]),
          "Izračunaj obe sili posebej. Ker oba naboja tretjega odbijata, kažeta sili v nasprotni smeri.",
          [dat("e_1", q1, "\\mathrm{\\mu C}"), dat("e_2", q2, "\\mathrm{\\mu C}"), dat("e_3", q3, "\\mathrm{\\mu C}"), dat("d", d, "cm"), dat("x", x, "cm"), K.eps0],
          ["F"],
          [coul, "F = |F_{13} - F_{23}|"],
          [`$F_{13} = \\dfrac{${q1} \\cdot ${q3} \\cdot 10^{-12}}{4\\pi\\varepsilon_0 \\cdot (${tx(x / 100)})^2}\\ \\mathrm{N} ${res(F13, kk, "N")}$`, `$F_{23} = \\dfrac{${q2} \\cdot ${q3} \\cdot 10^{-12}}{4\\pi\\varepsilon_0 \\cdot (${tx((d - x) / 100)})^2}\\ \\mathrm{N} ${res(F23, kk, "N")}$`, `$F = |F_{13} - F_{23}| ${res(F, 2, "N")}$`],
        );
      }
      const q1 = r.int(1, 9);
      const q2 = r.int(1, 9);
      const F = r.dec(0.5, 30, 1);
      const rr = Math.sqrt((k * q1 * q2 * 1e-12) / F) * 100;
      return T(
        `Na kolikšni razdalji se naboja $${q1}\\ \\mathrm{\\mu C}$ in $${q2}\\ \\mathrm{\\mu C}$ odbijata s silo $${qty(tx(F), "N")}$? ${cst} Rezultat zapiši v cm in zaokroži na eno decimalko.`,
        num(rr, "cm", 1, [M(((k * q1 * q2 * 1e-12) / F) * 100, "Na koncu moraš koreniti."), M(rr / 100, "Rezultat pretvori v centimetre.")]),
        "Iz Coulombovega zakona izrazi $r^2$, nato koreni.",
        [dat("e_1", q1, "\\mathrm{\\mu C}"), dat("e_2", q2, "\\mathrm{\\mu C}"), dat("F", tx(F), "N"), K.eps0],
        ["r"],
        ["r = \\sqrt{\\dfrac{e_1 e_2}{4\\pi\\varepsilon_0 F}}"],
        [`$r^2 = \\dfrac{${q1 * q2} \\cdot 10^{-12}}{4\\pi \\cdot 8{,}85 \\cdot 10^{-12} \\cdot ${tx(F)}}\\ \\mathrm{m^2} \\approx ${qty(sci(rr * rr / 1e4, 3), "m^2")}$`, `$r ${res(rr / 100, mestaZa(rr / 100, 4, (y) => y * 100, 1), "m")} ${res(rr, 1, "cm")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-elektricno-polje",
    topics: ["FIZ-SS-2/elektricno-polje"],
    gen(level, r) {
      const n = ime(r);
      const k = 1 / (4 * Math.PI * EPS0);
      if (level === 1) {
        const kind = r.pick(["plosci", "sila", "tocka"]);
        if (kind === "plosci") {
          const U = r.int(2, 60) * 10;
          const dcm = r.dec(0.5, 8, 1);
          const E = U / (dcm / 100);
          return T(
            `Med vzporednima ploščama, ki sta $${qty(tx(dcm), "cm")}$ narazen, je napetost $${U}\\ \\mathrm{V}$. Kolikšna je jakost homogenega električnega polja med njima? Rezultat zapiši v V/m in zaokroži na celo število.`,
            num(E, "V/m", 0, [M(U / dcm, "Razdaljo pretvori v metre."), M(U * (dcm / 100), "Napetost deli z razdaljo, ne množi.")], { unitAlternatives: ["N/C", "N/As"] }),
            "V homogenem polju je jakost enaka napetosti, deljeni z razdaljo med ploščama.",
            [dat("U", U, "V"), dat("d", tx(dcm), "cm")],
            ["E"],
            ["E = \\dfrac{U}{d}"],
            [`$d = ${qty(tx(dcm), "cm")} = ${qty(tx(dcm / 100), "m")}$`, `$E = \\dfrac{${U}}{${tx(dcm / 100)}}\\ \\mathrm{V/m} ${res(E, 0, "V/m")}$`],
          );
        }
        if (kind === "sila") {
          const q = r.int(2, 20);
          const E = r.int(2, 50);
          const F = q * E;
          return T(
            `Na majhno kroglico z nabojem $${q}\\ \\mathrm{\\mu C}$ deluje v električnem polju z jakostjo $${E}\\ \\mathrm{kN/C}$ električna sila. Kolikšna je ta sila v milinewtonih?`,
            num(F, "mN", null, [M(E / q, "Sila je zmnožek naboja in jakosti polja."), M(F * 1000, "Pazi na predpone: $\\mathrm{\\mu C \\cdot kN/C} = \\mathrm{mN}$.")], { tolerance: 1e-9 }),
            "Jakost polja je sila na enoto naboja: $E = F/e$.",
            [dat("e", q, "\\mathrm{\\mu C}"), dat("E", E, "kN/C")],
            ["F"],
            ["F = e E"],
            [`$F = e E = ${q} \\cdot 10^{-6}\\ \\mathrm{C} \\cdot ${E} \\cdot 10^{3}\\ \\mathrm{N/C} = ${qty(sci(F * 1e-3, Math.max(1, String(F).replace(/0+$/, "").length - 1)), "N")}$`, `$F = ${qty(F, "mN")}$`],
          );
        }
        const q = r.int(1, 9);
        const rr = r.dec(0.2, 2, 1);
        const E = (k * q * 1e-6) / (rr * rr) / 1000;
        return T(
          `Kolikšna je jakost električnega polja na razdalji $${qty(tx(rr), "m")}$ od točkastega naboja $${q}\\ \\mathrm{\\mu C}$? ($\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/Vm}$) Rezultat zapiši v kN/C in zaokroži na eno decimalko.`,
          num(E, "kN/C", 1, [M((k * q * 1e-6) / rr / 1000, "Razdaljo je treba kvadrirati."), M((q * 1e-6) / (EPS0 * rr * rr) / 1000, "V imenovalcu je $4\\pi\\varepsilon_0$.")], { unitAlternatives: ["kV/m"] }),
          "Polje točkastega naboja pada s kvadratom razdalje.",
          [dat("e", q, "\\mathrm{\\mu C}"), dat("r", tx(rr), "m"), K.eps0],
          ["E"],
          ["E = \\dfrac{e}{4\\pi\\varepsilon_0 r^2}"],
          [`$E = \\dfrac{${q} \\cdot 10^{-6}}{4\\pi \\cdot 8{,}85 \\cdot 10^{-12} \\cdot (${tx(rr)})^2}\\ \\mathrm{N/C} ${res(E * 1000, mestaZa(E * 1000, 0, (y) => y / 1000, 1), "N/C")}$`, `$E ${res(E, 1, "kN/C")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["elektron", "tocka", "plosci"]);
        if (kind === "elektron") {
          const U = r.pick([20, 50, 100, 150, 200, 500, 1000, 2000]);
          const v = Math.sqrt((2 * E0 * U) / ME) / 1000;
          const ctx = r.pick(["v elektronski cevi", "v katodni cevi", "med elektrodama v vakuumu"]);
          return T(
            `Elektron, ki sprva miruje, ${ctx} pospešimo z napetostjo $${U}\\ \\mathrm{V}$. Kolikšno hitrost doseže? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$, $m_e = 9{,}11 \\cdot 10^{-31}\\ \\mathrm{kg}$) Rezultat zapiši v km/s in zaokroži na celo število.`,
            num(v, "km/s", 0, [M(Math.sqrt((E0 * U) / ME) / 1000, "Kinetična energija je $\\frac{m v^2}{2}$ – si pozabil faktor 2?"), M(v * 1000, "Rezultat pretvori v km/s.")]),
            "Delo električnega polja $e_0 U$ se pretvori v kinetično energijo elektrona.",
            [dat("U", U, "V"), K.e0, K.me],
            ["v"],
            ["e_0 U = \\dfrac{m_e v^2}{2}", "v = \\sqrt{\\dfrac{2 e_0 U}{m_e}}"],
            [`$W_k = e_0 U = 1{,}60 \\cdot 10^{-19} \\cdot ${U}\\ \\mathrm{J} = ${qty(sci(E0 * U, 2), "J")}$`, `$v = \\sqrt{\\dfrac{2 W_k}{m_e}} ${resPot(v * 1000, 3, (y) => y / 1000, 0, "m/s")}$`, `$v ${res(v, 0, "km/s")}$`],
          );
        }
        if (kind === "tocka") {
          const q = r.int(2, 90);
          const rcm = r.int(2, 30);
          const E = (k * q * 1e-9) / (rcm / 100) ** 2;
          return T(
            `Majhna kovinska krogla ima naboj $${q}\\ \\mathrm{nC}$. Kolikšna je jakost električnega polja $${rcm}\\ \\mathrm{cm}$ od njenega središča? ($\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/Vm}$) Rezultat zapiši v kN/C in zaokroži na dve decimalki.`,
            num(E / 1000, "kN/C", 2, [M((k * q * 1e-9) / (rcm / 100) / 1000, "Razdaljo je treba kvadrirati."), M((k * q * 1e-9) / (rcm * rcm) / 1000, "Razdaljo pretvori v metre.")], { unitAlternatives: ["kV/m"] }),
            "Naboj pretvori v coulombe, razdaljo v metre; zunaj krogle je polje enako kot polje točkastega naboja.",
            [dat("e", q, "nC"), dat("r", rcm, "cm"), K.eps0],
            ["E"],
            ["E = \\dfrac{e}{4\\pi\\varepsilon_0 r^2}"],
            [`$e = ${qty(sci(q * 1e-9, 1), "C")},\\ r = ${qty(tx(rcm / 100), "m")}$`, `$E = \\dfrac{e}{4\\pi\\varepsilon_0 r^2} ${res(E, mestaZa(E, 0, (y) => y / 1000, 2), "N/C")}$`, `$E ${res(E / 1000, 2, "kN/C")}$`],
          );
        }
        const U = r.int(5, 50) * 100;
        const dmm = r.int(2, 20);
        const q = r.dec(0.5, 5, 1);
        const E = U / (dmm / 1000);
        const F = q * 1e-9 * E * 1000;
        const kE = mestaZa(E, 0, (y) => q * 1e-6 * y, 3);
        const eTex = Math.abs(roundHalfUp(q * 1e-6 * roundHalfUp(E, kE), 3) - roundHalfUp(F, 3)) < 1e-9 ? tx(E, kE) : `\\dfrac{${U}}{${tx(dmm / 1000)}}`; // na meji: nezaokroženo
        return T(
          `Med ploščama kondenzatorja, ki sta $${dmm}\\ \\mathrm{mm}$ narazen, je napetost $${U}\\ \\mathrm{V}$. S kolikšno silo polje deluje na prašni delec z nabojem $${qty(tx(q), "nC")}$? Rezultat zapiši v mN in zaokroži na tri decimalke.`,
          num(F, "mN", 3, [M(q * 1e-9 * (U / dmm) * 1000, "Razdaljo pretvori v metre."), M(q * 1e-9 * U * 1000, "Najprej izračunaj jakost polja $E = U/d$.")]),
          "Najprej izračunaj jakost homogenega polja med ploščama, nato silo na naboj.",
          [dat("U", U, "V"), dat("d", dmm, "mm"), dat("e", tx(q), "nC")],
          ["F"],
          ["E = \\dfrac{U}{d}", "F = e E"],
          [`$E = \\dfrac{${U}\\ \\mathrm{V}}{${tx(dmm / 1000)}\\ \\mathrm{m}} ${res(E, kE, "V/m")}$`, `$F = e E = ${sci(q * 1e-9, 1)}\\ \\mathrm{C} \\cdot ${eTex}\\ \\mathrm{V/m} ${resPot(F / 1000, 3, (y) => y * 1000, 3, "N")}$`, `$F ${res(F, 3, "mN")}$`],
        );
      }
      if (r.next() < 0.5) {
        const N = r.int(2, 12);
        const dmm = r.int(4, 15);
        const U = r.int(10, 60) * 10;
        const mExact = (N * E0 * U) / (dmm / 1000) / GZ;
        const mm = roundHalfUp(mExact * 1e15, 2);
        const Nc = (mm * 1e-15 * GZ * (dmm / 1000)) / (U * E0);
        return T(
          `Pri Millikanovem poskusu kapljica olja z maso $${tx(mm, 2)} \\cdot 10^{-15}\\ \\mathrm{kg}$ lebdi med vodoravnima ploščama, ki sta $${dmm}\\ \\mathrm{mm}$ narazen in med katerima je napetost $${U}\\ \\mathrm{V}$. Koliko odvečnih elektronov ima kapljica? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$) Zaokroži na celo število.`,
          num(Nc, "", 0, [M((mm * 1e-15 * GZ) / ((U / (dmm / 1000)) * E0) / 1000, "Razdaljo med ploščama pretvori v metre."), M((mm * 1e-15 * (dmm / 1000)) / (U * E0), "Električna sila uravnovesi težo $mg$, ne mase.")]),
          "Kapljica lebdi, zato je električna sila enaka teži. Iz tega izračunaj naboj, nato število elektronov.",
          [`m = ${tx(mm, 2)} \\cdot 10^{-15}\\ \\mathrm{kg}`, dat("d", dmm, "mm"), dat("U", U, "V"), K.e0, K.g],
          ["N"],
          ["e\\dfrac{U}{d} = m g", "N = \\dfrac{e}{e_0}"],
          [`$E = \\dfrac{U}{d} = \\dfrac{${U}}{${tx(dmm / 1000)}}\\ \\mathrm{V/m} ${res(U / (dmm / 1000), 0, "V/m")}$`, `$e = \\dfrac{m g}{E} \\approx ${qty(sci(Nc * E0, 3), "C")}$`, `$N = \\dfrac{e}{e_0} \\approx ${tx(Nc, 2)} \\approx ${tx(Nc, 0)}$`],
        );
      }
      const q1 = r.int(1, 9);
      let q2 = r.int(1, 9);
      if (q2 === q1) q2 = q1 === 9 ? 4 : q1 + 1;
      const d = r.int(10, 60);
      const x = d / (1 + Math.sqrt(q2 / q1));
      const kq = mestaZa(Math.sqrt(q2 / q1), 4, (y) => d / (1 + y), 1);
      return T(
        `Pozitivna točkasta naboja $${q1}\\ \\mathrm{nC}$ in $${q2}\\ \\mathrm{nC}$ sta $${d}\\ \\mathrm{cm}$ narazen. Kako daleč od prvega naboja je na zveznici točka, v kateri je jakost električnega polja enaka nič? Zaokroži na eno decimalko.`,
        num(x, "cm", 1, [M((d * q1) / (q1 + q2), "Polje pada s kvadratom razdalje, zato razdalje niso v razmerju nabojev."), M(d / 2, "Naboja nista enaka, zato točka ni na sredini."), M(d - x, "Točka je bliže manjšemu naboju.")]),
        "V iskani točki sta polji obeh nabojev enako veliki in nasprotno usmerjeni. Zapiši enakost in koreni.",
        [dat("e_1", q1, "nC"), dat("e_2", q2, "nC"), dat("d", d, "cm")],
        ["x"],
        ["\\dfrac{e_1}{4\\pi\\varepsilon_0 x^2} = \\dfrac{e_2}{4\\pi\\varepsilon_0 (d-x)^2}", "\\dfrac{d - x}{x} = \\sqrt{\\dfrac{e_2}{e_1}}"],
        [`$\\dfrac{e_1}{x^2} = \\dfrac{e_2}{(d-x)^2} \\Rightarrow \\dfrac{d-x}{x} = \\sqrt{\\dfrac{${q2}}{${q1}}} ${res(Math.sqrt(q2 / q1), kq)}$`, `$x = \\dfrac{d}{1 + \\sqrt{e_2/e_1}} = \\dfrac{${d}}{1 + ${tx(Math.sqrt(q2 / q1), kq)}}\\ \\mathrm{cm} ${res(x, 1, "cm")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-kondenzator",
    topics: ["FIZ-SS-2/elektricno-polje", "FIZ-SS-4/mesane-maturitetne-naloge"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        const kind = r.pick(["naboj", "kapaciteta", "energija"]);
        const C1 = r.pick([1, 2, 4.7, 10, 22, 47, 100, 220, 470]);
        const U = r.pick([1.5, 3, 4.5, 6, 9, 12, 24, 50]);
        if (kind === "naboj") {
          return T(
            `Kondenzator s kapaciteto $${qty(tx(C1), "\\mathrm{\\mu F}")}$ priključimo na napetost $${qty(tx(U), "V")}$. Koliko naboja se nabere na njem? Rezultat zapiši v µC.`,
            num(C1 * U, "µC", null, [M(C1 / U, "Naboj je zmnožek kapacitete in napetosti."), M(U / C1, "Naboj je zmnožek kapacitete in napetosti.")], { tolerance: 1e-9, unitAlternatives: ["µAs", "uAs"] }),
            "Kapaciteta pove, koliko naboja se nabere na enoto napetosti.",
            [dat("C", tx(C1), "\\mathrm{\\mu F}"), dat("U", tx(U), "V")],
            ["e"],
            ["e = C U"],
            [`$e = C U = ${tx(C1)}\\ \\mathrm{\\mu F} \\cdot ${qty(tx(U), "V")}$`, `$e = ${qty(tx(C1 * U), "\\mathrm{\\mu C}")}$`],
          );
        }
        if (kind === "kapaciteta") {
          const q = roundHalfUp(C1 * U, 1);
          const Cc = q / U;
          return T(
            `Ko kondenzator priključimo na napetost $${qty(tx(U), "V")}$, se na njem nabere naboj $${qty(tx(q), "\\mathrm{\\mu C}")}$. Kolikšna je njegova kapaciteta? Rezultat zapiši v µF in zaokroži na dve decimalki.`,
            num(Cc, "µF", 2, [M(q * U, "Kapaciteta je količnik naboja in napetosti."), M(U / q, "Si delil v obratnem vrstnem redu?")]),
            "Iz $e = C U$ izrazi kapaciteto.",
            [dat("U", tx(U), "V"), dat("e", tx(q), "\\mathrm{\\mu C}")],
            ["C"],
            ["C = \\dfrac{e}{U}"],
            [`$C = \\dfrac{e}{U} = \\dfrac{${qty(tx(q), "\\mathrm{\\mu C}")}}{${qty(tx(U), "V")}}$`, `$C ${res(Cc, 2, "\\mathrm{\\mu F}")}$`],
          );
        }
        const W = (C1 * U * U) / 2 / 1000;
        return T(
          `Koliko energije je shranjene v kondenzatorju s kapaciteto $${qty(tx(C1), "\\mathrm{\\mu F}")}$, nabitem na napetost $${qty(tx(U), "V")}$? Rezultat zapiši v mJ in zaokroži na tri decimalke.`,
          num(W, "mJ", 3, [M(C1 * U * U / 1000, "Energija kondenzatorja je $\\frac{C U^2}{2}$ – si pozabil deliti z 2?"), M((C1 * U) / 2 / 1000, "Napetost je treba kvadrirati.")]),
          "Energija nabitega kondenzatorja je sorazmerna s kvadratom napetosti.",
          [dat("C", tx(C1), "\\mathrm{\\mu F}"), dat("U", tx(U), "V")],
          ["W_e"],
          ["W_e = \\dfrac{C U^2}{2}"],
          [`$W_e = \\dfrac{${tx(C1)} \\cdot 10^{-6}\\ \\mathrm{F} \\cdot (${qty(tx(U), "V")})^2}{2} ${resPot(W / 1000, 3, (y) => y * 1000, 3, "J")}$`, `$W_e ${res(W, 3, "mJ")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["ploscati", "blisk", "vezava"]);
        if (kind === "ploscati") {
          const S = r.int(4, 40) * 10;
          const dmm = r.dec(0.2, 3, 1);
          const C = (EPS0 * S * 1e-4) / (dmm / 1000) * 1e12;
          return T(
            `Ploščati kondenzator ima plošči s ploščino $${S}\\ \\mathrm{cm^2}$, ki sta $${qty(tx(dmm), "mm")}$ narazen; vmes je zrak. Kolikšna je njegova kapaciteta? ($\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/Vm}$) Rezultat zapiši v pF in zaokroži na eno decimalko.`,
            num(C, "pF", 1, [M(((EPS0 * S) / dmm) * 1e12, "Ploščino pretvori v m², razdaljo v m."), M(((EPS0 * (dmm / 1000)) / (S * 1e-4)) * 1e12, "Kapaciteta je sorazmerna s ploščino in obratno sorazmerna z razdaljo.")]),
            "Ploščino pretvori v m² ($1\\ \\mathrm{cm^2} = 10^{-4}\\ \\mathrm{m^2}$), razdaljo v m.",
            [dat("S", S, "cm^2"), dat("d", tx(dmm), "mm"), K.eps0],
            ["C"],
            ["C = \\dfrac{\\varepsilon_0 S}{d}"],
            [`$S = ${qty(sci(S * 1e-4, 1), "m^2")},\\ d = ${qty(sci(dmm / 1000, 1), "m")}$`, `$C = \\dfrac{8{,}85 \\cdot 10^{-12} \\cdot ${sci(S * 1e-4, 1)}}{${sci(dmm / 1000, 1)}}\\ \\mathrm{F} ${resPot(C * 1e-12, 3, (y) => y * 1e12, 1, "F")}$`, `$C ${res(C, 1, "pF")}$`],
          );
        }
        if (kind === "blisk") {
          const C = r.int(10, 50) * 10;
          const U = r.int(15, 35) * 10;
          const W = (C * 1e-6 * U * U) / 2;
          return T(
            `Kondenzator v bliskavici fotoaparata ima kapaciteto $${C}\\ \\mathrm{\\mu F}$ in je nabit na $${U}\\ \\mathrm{V}$. Koliko energije se sprosti v enem blisku, če se kondenzator popolnoma izprazni? Zaokroži na dve decimalki.`,
            num(W, "J", 2, [M(W * 2, "Energija kondenzatorja je $\\frac{C U^2}{2}$."), M((C * 1e-6 * U) / 2, "Napetost je treba kvadrirati."), M(W * 1e6, "Kapaciteto pretvori v farade.")]),
            "Kapaciteto pretvori v farade, nato izračunaj energijo nabitega kondenzatorja.",
            [dat("C", C, "\\mathrm{\\mu F}"), dat("U", U, "V")],
            ["W_e"],
            ["W_e = \\dfrac{C U^2}{2}"],
            [`$C = ${C}\\ \\mathrm{\\mu F} = ${qty(sci(C * 1e-6, 1), "F")}$`, `$W_e = \\dfrac{${sci(C * 1e-6, 1)} \\cdot ${U}^2}{2}\\ \\mathrm{J} ${res(W, 2, "J")}$`],
          );
        }
        const a = r.pick([2, 3, 4, 5, 6, 10, 12, 15, 22]);
        const b = r.pick([1, 2, 3, 4, 6, 8, 10, 33]);
        const ser = r.next() < 0.5;
        const Ce = ser ? (a * b) / (a + b) : a + b;
        return T(
          `Kondenzatorja s kapacitetama $${a}\\ \\mathrm{\\mu F}$ in $${b}\\ \\mathrm{\\mu F}$ vežemo ${ser ? "zaporedno" : "vzporedno"}. Kolikšna je nadomestna kapaciteta? Zaokroži na dve decimalki.`,
          num(Ce, "µF", 2, [M(ser ? a + b : (a * b) / (a + b), ser ? "Pri zaporedni vezavi seštevamo obratne vrednosti kapacitet." : "Pri vzporedni vezavi se kapacitete seštejejo."), M(ser ? 1 / a + 1 / b : (a + b) / 2, ser ? "Na koncu vzemi še obratno vrednost." : "Kapacitet ne povprečiš – seštej jih.")]),
          ser ? "Pri zaporedni vezavi je naboj na obeh enak, napetosti se seštejeta: $\\frac{1}{C} = \\frac{1}{C_1} + \\frac{1}{C_2}$." : "Pri vzporedni vezavi je napetost enaka, naboja se seštejeta.",
          [dat("C_1", a, "\\mathrm{\\mu F}"), dat("C_2", b, "\\mathrm{\\mu F}")],
          ["C"],
          [ser ? "\\dfrac{1}{C} = \\dfrac{1}{C_1} + \\dfrac{1}{C_2}" : "C = C_1 + C_2"],
          ser ? [`$\\dfrac{1}{C} = \\dfrac{1}{${a}} + \\dfrac{1}{${b}} = \\dfrac{${a + b}}{${a * b}}\\ \\mathrm{\\mu F^{-1}}$`, `$C = \\dfrac{${a * b}}{${a + b}}\\ \\mathrm{\\mu F} ${res(Ce, 2, "\\mathrm{\\mu F}")}$`] : [`Vzporedno: kapaciteti se seštejeta.`, `$C = ${a} + ${b}\\ \\mathrm{\\mu F} = ${qty(Ce, "\\mathrm{\\mu F}")}$`],
        );
      }
      if (r.next() < 0.5) {
        const U0 = r.int(2, 30) * 10;
        const d1 = r.dec(0.5, 3, 1);
        const kf = r.pick([1.5, 2, 2.5, 3, 4]);
        const d2 = roundHalfUp(d1 * kf, 2);
        const U2 = (U0 * d2) / d1;
        return T(
          `Ploščati kondenzator nabijemo na napetost $${U0}\\ \\mathrm{V}$ in ga odklopimo od vira. Nato razdaljo med ploščama povečamo s $${qty(tx(d1), "mm")}$ na $${qty(tx(d2), "mm")}$. Kolikšna je nova napetost? Zaokroži na celo število.`,
          num(U2, "V", 0, [M((U0 * d1) / d2, "Kondenzator je odklopljen, zato se ohrani naboj; kapaciteta se zmanjša, napetost pa poveča."), M(U0, "Ker je kondenzator odklopljen, se ne ohrani napetost, temveč naboj.")]),
          "Odklopljen kondenzator ohrani naboj. Ugotovi, kako se spremeni kapaciteta, nato napetost $U = e/C$.",
          [dat("U_0", U0, "V"), dat("d_1", tx(d1), "mm"), dat("d_2", tx(d2), "mm")],
          ["U_2"],
          ["C = \\dfrac{\\varepsilon_0 S}{d}", "e = C U = \\text{konst.}"],
          [`$\\dfrac{C_2}{C_1} = \\dfrac{d_1}{d_2} = \\dfrac{${tx(d1)}}{${tx(d2)}}$`, `$e = C_1 U_0 = C_2 U_2 \\Rightarrow U_2 = U_0 \\dfrac{d_2}{d_1}$`, `$U_2 = ${U0} \\cdot \\dfrac{${tx(d2)}}{${tx(d1)}}\\ \\mathrm{V} ${res(U2, 0, "V")}$`],
        );
      }
      const C1 = r.int(1, 20) * 5;
      const C2 = r.int(1, 20) * 5;
      const U0 = r.int(3, 30) * 10;
      const U = (C1 * U0) / (C1 + C2);
      return T(
        `Kondenzator s kapaciteto $${C1}\\ \\mathrm{\\mu F}$ nabijemo na $${U0}\\ \\mathrm{V}$ in odklopimo. Nato ${n} vzporedno nanj priključi prazen kondenzator s kapaciteto $${C2}\\ \\mathrm{\\mu F}$. Kolikšna napetost se ustali na obeh? Zaokroži na eno decimalko.`,
        num(U, "V", 1, [M(U0 / 2, "Naboj se ne razdeli na pol, temveč tako, da je napetost na obeh enaka."), M((C2 * U0) / (C1 + C2), "Si zamenjal kapaciteti? Naboj je bil prvotno na prvem kondenzatorju."), M(U0, "Naboj se prerazporedi tudi na drugi kondenzator, zato napetost pade.")]),
        "Skupni naboj se ohrani in se razporedi tako, da je napetost na obeh kondenzatorjih enaka.",
        [dat("C_1", C1, "\\mathrm{\\mu F}"), dat("C_2", C2, "\\mathrm{\\mu F}"), dat("U_0", U0, "V")],
        ["U"],
        ["e = C_1 U_0", "U = \\dfrac{e}{C_1 + C_2}"],
        [`$e = C_1 U_0 = ${C1} \\cdot ${U0}\\ \\mathrm{\\mu C} = ${qty(C1 * U0, "\\mathrm{\\mu C}")}$`, `$U = \\dfrac{e}{C_1 + C_2} = \\dfrac{${C1 * U0}}{${C1 + C2}}\\ \\mathrm{V} ${res(U, 1, "V")}$`],
      );
    },
  },
  // ---------------- 3. letnik ----------------
  {
    id: "dod-fiz-ss-magnetno-polje",
    topics: ["FIZ-SS-3/magnetno-polje"],
    gen(level, r) {
      const n = ime(r);
      const mu = "($\\mu_0 = 4\\pi \\cdot 10^{-7}\\ \\mathrm{Vs/Am}$)";
      if (level === 1) {
        if (r.next() < 0.5) {
          const I = r.int(2, 40);
          const rr = r.dec(0.05, 0.5, 2);
          const B = (MU0 * I) / (2 * Math.PI * rr) * 1e6;
          return T(
            `Po dolgem ravnem vodniku teče tok $${I}\\ \\mathrm{A}$. Kolikšna je gostota magnetnega polja $${qty(tx(rr), "m")}$ od vodnika? ${mu} Rezultat zapiši v µT in zaokroži na eno decimalko.`,
            num(B, "µT", 1, [M((MU0 * I) / rr * 1e6, "V imenovalcu je obseg krožnice $2\\pi r$."), M(B / 1e6, "Rezultat pretvori v mikrotesle: $1\\ \\mathrm{T} = 10^6\\ \\mathrm{\\mu T}$.")]),
            "Silnice okoli ravnega vodnika so krožnice; gostota polja pada obratno sorazmerno z razdaljo.",
            [dat("I", I, "A"), dat("r", tx(rr), "m"), K.mu0],
            ["B"],
            ["B = \\dfrac{\\mu_0 I}{2\\pi r}"],
            [`$B = \\dfrac{4\\pi \\cdot 10^{-7} \\cdot ${I}}{2\\pi \\cdot ${tx(rr)}}\\ \\mathrm{T} ${resPot(B / 1e6, 3, (y) => y * 1e6, 1, "T")}$`, `$B ${res(B, 1, "\\mathrm{\\mu T}")}$`],
          );
        }
        const N = r.int(2, 20) * 50;
        const l = r.dec(0.1, 0.5, 2);
        const I = r.dec(0.2, 5, 1);
        const B = (MU0 * N * I) / l * 1000;
        return T(
          `Dolga tuljava z $${N}$ ovoji ima dolžino $${qty(tx(l), "m")}$; po njej teče tok $${qty(tx(I), "A")}$. Kolikšna je gostota magnetnega polja v njeni notranjosti? ${mu} Rezultat zapiši v mT in zaokroži na dve decimalki.`,
          num(B, "mT", 2, [M((MU0 * I) / l * 1000, "Upoštevaj število ovojev."), M((MU0 * N * I) / (2 * Math.PI * l) * 1000, "To je formula za ravni vodnik; v tuljavi je $B = \\mu_0 N I / l$.")]),
          "V dolgi tuljavi je polje homogeno; odvisno je od števila ovojev na enoto dolžine in od toka.",
          [`N = ${N}`, dat("l", tx(l), "m"), dat("I", tx(I), "A"), K.mu0],
          ["B"],
          ["B = \\dfrac{\\mu_0 N I}{l}"],
          [`$B = \\dfrac{4\\pi \\cdot 10^{-7} \\cdot ${N} \\cdot ${tx(I)}}{${tx(l)}}\\ \\mathrm{T} ${res(B / 1000, mestaZa(B / 1000, 6, (y) => y * 1000, 2), "T")}$`, `$B ${res(B, 2, "mT")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["vodnik", "tok", "ovoji"]);
        if (kind === "vodnik") {
          const I = r.int(5, 200);
          const rcm = r.int(2, 50);
          const B = ((MU0 * I) / (2 * Math.PI * (rcm / 100))) * 1e6;
          const ctx = r.pick([`Po kablu za varjenje teče tok $${I}\\ \\mathrm{A}$.`, `Po ravnem vodniku v laboratoriju teče tok $${I}\\ \\mathrm{A}$.`, `Po dovodnem kablu električne peči teče tok $${I}\\ \\mathrm{A}$.`]);
          return T(
            `${ctx} Kolikšna je gostota magnetnega polja $${rcm}\\ \\mathrm{cm}$ od kabla? ${mu} Rezultat zapiši v µT in zaokroži na eno decimalko.`,
            num(B, "µT", 1, [M(((MU0 * I) / (2 * Math.PI * rcm)) * 1e6, "Razdaljo pretvori v metre."), M(((MU0 * I) / (rcm / 100)) * 1e6, "V imenovalcu je $2\\pi r$.")]),
            "Razdaljo pretvori v metre in uporabi formulo za polje ravnega vodnika.",
            [dat("I", I, "A"), dat("r", rcm, "cm"), K.mu0],
            ["B"],
            ["B = \\dfrac{\\mu_0 I}{2\\pi r}"],
            [`$r = ${qty(tx(rcm / 100), "m")}$`, `$B = \\dfrac{2 \\cdot 10^{-7} \\cdot ${I}}{${tx(rcm / 100)}}\\ \\mathrm{T} ${res(B, 1, "\\mathrm{\\mu T}")}$`],
          );
        }
        const N = r.int(2, 20) * 100;
        const lcm = r.int(10, 60);
        const BmT = r.dec(1, 20, 1);
        if (kind === "tok") {
          const I = (BmT / 1000) * (lcm / 100) / (MU0 * N);
          return T(
            `Tuljava ima $${N}$ ${verbOf(N, "ovoj", "ovoja", "ovoje", "ovojev")} in dolžino $${lcm}\\ \\mathrm{cm}$. Kolikšen tok mora teči po njej, da bo v njej magnetno polje z gostoto $${qty(tx(BmT), "mT")}$? ${mu} Zaokroži na dve decimalki.`,
            num(I, "A", 2, [M((BmT * lcm) / (MU0 * N), "Gostoto pretvori v tesle in dolžino v metre."), M(((BmT / 1000) * (lcm / 100)) / MU0, "Upoštevaj število ovojev.")]),
            "Iz $B = \\mu_0 N I / l$ izrazi tok. Enote pretvori v T in m.",
            [`N = ${N}`, dat("l", lcm, "cm"), dat("B", tx(BmT), "mT"), K.mu0],
            ["I"],
            ["I = \\dfrac{B l}{\\mu_0 N}"],
            [`$B = ${qty(sci(BmT / 1000, 2), "T")},\\ l = ${qty(tx(lcm / 100), "m")}$`, `$I = \\dfrac{B l}{\\mu_0 N} = \\dfrac{${sci(BmT / 1000, 2)} \\cdot ${tx(lcm / 100)}}{4\\pi \\cdot 10^{-7} \\cdot ${N}}\\ \\mathrm{A} ${res(I, 2, "A")}$`],
          );
        }
        const I = r.dec(0.5, 4, 1);
        const Nn = ((BmT / 1000) * (lcm / 100)) / (MU0 * I);
        return T(
          `${n} navija tuljavo dolžine $${lcm}\\ \\mathrm{cm}$, po kateri bo tekel tok $${qty(tx(I), "A")}$. Koliko ovojev potrebuje, da bo gostota polja v tuljavi $${qty(tx(BmT), "mT")}$? ${mu} Zaokroži na celo število.`,
          num(Nn, "", 0, [M((BmT * lcm) / (MU0 * I), "Gostoto pretvori v tesle in dolžino v metre."), M((MU0 * I) / ((BmT / 1000) * (lcm / 100)), "Si obrnil ulomek? Izrazi $N = Bl/(\\mu_0 I)$.")]),
          "Iz $B = \\mu_0 N I / l$ izrazi število ovojev.",
          [dat("l", lcm, "cm"), dat("I", tx(I), "A"), dat("B", tx(BmT), "mT"), K.mu0],
          ["N"],
          ["N = \\dfrac{B l}{\\mu_0 I}"],
          [`$B = ${qty(sci(BmT / 1000, 2), "T")},\\ l = ${qty(tx(lcm / 100), "m")}$`, `$N = \\dfrac{${sci(BmT / 1000, 2)} \\cdot ${tx(lcm / 100)}}{4\\pi \\cdot 10^{-7} \\cdot ${tx(I)}} \\approx ${tx(Nn, mestaZa(Nn, 1, (y) => y, 0))} \\approx ${tx(Nn, 0)}$`],
        );
      }
      const kind = r.pick(["dva", "kompas", "razdalja"]);
      if (kind === "dva") {
        const I1 = r.int(2, 30);
        let I2 = r.int(2, 30);
        if (I2 === I1) I2 += 3;
        const dcm = r.int(4, 40);
        const same = r.next() < 0.5;
        const B1 = ((MU0 * I1) / (2 * Math.PI * (dcm / 200))) * 1e6;
        const B2 = ((MU0 * I2) / (2 * Math.PI * (dcm / 200))) * 1e6;
        const B = same ? Math.abs(B1 - B2) : B1 + B2;
        const k = 2 + dodatnaMesta((e) => Math.abs(roundHalfUp(B1, 2 + e) + (same ? -1 : 1) * roundHalfUp(B2, 2 + e)), B, 1);
        return T(
          `Vzporedna dolga vodnika sta $${dcm}\\ \\mathrm{cm}$ narazen. Po prvem teče tok $${I1}\\ \\mathrm{A}$, po drugem $${I2}\\ \\mathrm{A}$, in sicer ${same ? "v isti smeri" : "v nasprotni smeri"}. Kolikšna je gostota magnetnega polja na sredini med njima? ${mu} Rezultat zapiši v µT in zaokroži na eno decimalko.`,
          num(B, "µT", 1, [M(same ? B1 + B2 : Math.abs(B1 - B2), same ? "Pri toku v isti smeri sta polji na sredini nasprotno usmerjeni – odštej." : "Pri nasprotnih tokovih kažeta polji na sredini v isto smer – seštej."), M(((MU0 * Math.abs(same ? I1 - I2 : I1 + I2)) / (2 * Math.PI * (dcm / 100))) * 1e6, "Razdalja od vsakega vodnika do sredine je polovica razmika.")]),
          "Izračunaj polje vsakega vodnika posebej (razdalja je polovica razmika) in s pravilom desne roke določi smeri.",
          [dat("I_1", I1, "A"), dat("I_2", I2, "A"), dat("d", dcm, "cm"), K.mu0],
          ["B"],
          ["B = \\dfrac{\\mu_0 I}{2\\pi r},\\ r = \\dfrac{d}{2}", same ? "B = |B_1 - B_2|" : "B = B_1 + B_2"],
          [`$r = ${qty(tx(dcm / 200), "m")}$`, `$B_1 ${res(B1, k, "\\mathrm{\\mu T}")},\\quad B_2 ${res(B2, k, "\\mathrm{\\mu T}")}$`, same ? `Tokova v isti smeri: polji na sredini sta nasprotni, $B = |B_1 - B_2| ${res(B, 1, "\\mathrm{\\mu T}")}$` : `Nasprotna tokova: polji na sredini kažeta v isto smer, $B = B_1 + B_2 ${res(B, 1, "\\mathrm{\\mu T}")}$`],
        );
      }
      const BZ = r.pick([18, 20, 22]);
      if (kind === "kompas") {
        const I = r.dec(0.5, 10, 1);
        const rcm = r.int(2, 15);
        const Bw = ((MU0 * I) / (2 * Math.PI * (rcm / 100))) * 1e6;
        const phi = todeg(Math.atan(Bw / BZ));
        const kt = mestaZa(Bw / BZ, 4, (y) => todeg(Math.atan(y)), 1), kB = mestaZa(Bw, 2, (y) => y / BZ, kt);
        return T(
          `Nad kompasom, $${rcm}\\ \\mathrm{cm}$ nad igličko, je vodoravno v smeri sever–jug napeljan dolg vodnik. Vodoravna komponenta zemeljskega polja je $${BZ}\\ \\mathrm{\\mu T}$. Za kolikšen kot se iglica odkloni, ko po vodniku steče tok $${qty(tx(I), "A")}$? ${mu} Zaokroži na eno decimalko.`,
          num(phi, "°", 1, [M(90 - phi, "Kot merimo od prvotne smeri iglice (sever), ne od smeri vodnikovega polja."), M(todeg(Math.atan(BZ / Bw)), "Si obrnil razmerje? $\\tan\\varphi = B_v / B_Z$.")]),
          "Polje vodnika pod njim kaže vodoravno, pravokotno na zemeljsko polje. Iglica se postavi v smer vsote obeh polj.",
          [dat("r", rcm, "cm"), dat("B_Z", BZ, "\\mathrm{\\mu T}"), dat("I", tx(I), "A"), K.mu0],
          ["\\varphi"],
          ["B_v = \\dfrac{\\mu_0 I}{2\\pi r}", "\\tan\\varphi = \\dfrac{B_v}{B_Z}"],
          [`$B_v = \\dfrac{2 \\cdot 10^{-7} \\cdot ${tx(I)}}{${tx(rcm / 100)}}\\ \\mathrm{T} ${res(Bw, kB, "\\mathrm{\\mu T}")}$`, `$\\tan\\varphi = \\dfrac{${tx(Bw, kB)}}{${BZ}} \\approx ${tx(Bw / BZ, kt)}$`, `$\\varphi ${resd(phi, 1)}$`],
        );
      }
      const I = r.int(2, 60);
      const B0 = r.pick([20, 30, 40, 50]);
      const rr = ((MU0 * I) / (2 * Math.PI * B0 * 1e-6)) * 100;
      return T(
        `Na kolikšni razdalji od ravnega vodnika, po katerem teče tok $${I}\\ \\mathrm{A}$, je gostota njegovega magnetnega polja enaka $${B0}\\ \\mathrm{\\mu T}$ (približno toliko kot zemeljsko polje)? ${mu} Rezultat zapiši v cm in zaokroži na eno decimalko.`,
        num(rr, "cm", 1, [M(rr / 100, "Rezultat pretvori v centimetre."), M(((MU0 * I) / (B0 * 1e-6)) * 100, "V imenovalcu je $2\\pi r$.")]),
        "Iz formule za polje ravnega vodnika izrazi razdaljo $r$.",
        [dat("I", I, "A"), dat("B", B0, "\\mathrm{\\mu T}"), K.mu0],
        ["r"],
        ["B = \\dfrac{\\mu_0 I}{2\\pi r}", "r = \\dfrac{\\mu_0 I}{2\\pi B}"],
        [`$r = \\dfrac{4\\pi \\cdot 10^{-7} \\cdot ${I}}{2\\pi \\cdot ${B0} \\cdot 10^{-6}}\\ \\mathrm{m} ${res(rr / 100, mestaZa(rr / 100, 4, (y) => y * 100, 1), "m")}$`, `$r ${res(rr, 1, "cm")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-magnetna-sila",
    topics: ["FIZ-SS-3/magnetna-sila"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        const I = r.dec(0.5, 10, 1);
        const l = r.dec(0.1, 1, 2);
        const B = r.dec(0.05, 0.8, 2);
        const F = I * l * B;
        return T(
          `Raven vodnik dolžine $${qty(tx(l), "m")}$ leži pravokotno na silnice homogenega magnetnega polja z gostoto $${qty(tx(B), "T")}$. Po njem teče tok $${qty(tx(I), "A")}$. Kolikšna magnetna sila deluje nanj? Zaokroži na tri decimalke.`,
          num(F, "N", 3, [M((I * B) / l, "Sila je zmnožek toka, dolžine in gostote polja."), M((I * l) / B, "Sila je zmnožek toka, dolžine in gostote polja.")]),
          "Ko je vodnik pravokoten na silnice, je sila največja: $F = I l B$.",
          [dat("I", tx(I), "A"), dat("l", tx(l), "m"), dat("B", tx(B), "T")],
          ["F"],
          ["F = I l B"],
          [`$F = I l B = ${tx(I)}\\ \\mathrm{A} \\cdot ${tx(l)}\\ \\mathrm{m} \\cdot ${tx(B)}\\ \\mathrm{T}$`, `$F ${res(F, 3, "N")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const I = r.dec(1, 15, 1);
          const lcm = r.int(5, 60);
          const BmT = r.int(20, 500);
          const a = r.pick([20, 30, 40, 45, 50, 60, 70]);
          const F = I * (lcm / 100) * (BmT / 1000) * Math.sin(rad(a)) * 1000;
          return T(
            `Vodnik dolžine $${lcm}\\ \\mathrm{cm}$, po katerem teče tok $${qty(tx(I), "A")}$, oklepa s silnicami magnetnega polja ($${BmT}\\ \\mathrm{mT}$) kot $${a}^\\circ$. Kolikšna magnetna sila deluje nanj? Rezultat zapiši v mN in zaokroži na eno decimalko.`,
            num(F, "mN", 1, [M(F / Math.sin(rad(a)), "Vodnik ni pravokoten na silnice – pomnoži s $\\sin\\alpha$."), M((F / Math.sin(rad(a))) * Math.cos(rad(a)), "Pri sili na vodnik nastopa $\\sin\\alpha$ kota med vodnikom in silnicami.")]),
            "K sili prispeva le komponenta polja, pravokotna na vodnik. Dolžino pretvori v m in gostoto v T.",
            [dat("I", tx(I), "A"), dat("l", lcm, "cm"), dat("B", BmT, "mT"), `\\alpha = ${a}^\\circ`],
            ["F"],
            ["F = I l B \\sin\\alpha"],
            [`$l = ${qty(tx(lcm / 100), "m")},\\ B = ${qty(tx(BmT / 1000), "T")}$`, `$F = ${tx(I)} \\cdot ${tx(lcm / 100)} \\cdot ${tx(BmT / 1000)} \\cdot \\sin ${a}^\\circ\\ \\mathrm{N} ${res(F / 1000, mestaZa(F / 1000, 5, (y) => y * 1000, 1), "N")}$`, `$F ${res(F, 1, "mN")}$`],
          );
        }
        const P = r.pick([
          { name: "Proton", m: MP, mt: K.mp, unit: "cm", f: 100, v: [100, 2000] },
          { name: "Elektron", m: ME, mt: K.me, unit: "mm", f: 1000, v: [1000, 20000] },
        ]);
        const vk = r.int(P.v[0] / 10, P.v[1] / 10) * 10;
        const BmT = r.int(5, 200);
        const rr = ((P.m * vk * 1000) / (E0 * BmT * 1e-3)) * P.f;
        return T(
          `${P.name} prileti s hitrostjo $${vk}\\ \\mathrm{km/s}$ pravokotno na silnice homogenega magnetnega polja z gostoto $${BmT}\\ \\mathrm{mT}$. Kolikšen je polmer krožnice, po kateri se giblje? Rezultat zapiši v ${P.unit} in zaokroži na dve decimalki.`,
          num(rr, P.unit, 2, [M(((P.m * vk) / (E0 * BmT * 1e-3)) * P.f, "Hitrost pretvori v m/s."), M(((P.m * vk * 1000) / (E0 * BmT)) * P.f, "Gostoto polja pretvori v tesle.")]),
          "Magnetna sila je centripetalna sila: $e_0 v B = \\dfrac{m v^2}{r}$.",
          [dat("v", vk, "km/s"), dat("B", BmT, "mT"), K.e0, P.mt],
          ["r"],
          ["e_0 v B = \\dfrac{m v^2}{r}", "r = \\dfrac{m v}{e_0 B}"],
          [`$v = ${qty(sci(vk * 1000, 2), "m/s")},\\ B = ${qty(tx(BmT / 1000), "T")}$`, `$r = \\dfrac{m v}{e_0 B} ${resPot(rr / P.f, 3, (y) => y * P.f, 2, "m")}$`, `$r ${res(rr, 2, P.unit)}$`],
        );
      }
      const kind = r.pick(["spektrometer", "lebdenje", "frekvenca"]);
      if (kind === "spektrometer") {
        const U = r.int(1, 30) * 100;
        const BmT = r.int(20, 300);
        const v = Math.sqrt((2 * E0 * U) / MP);
        const rr = ((MP * v) / (E0 * BmT * 1e-3)) * 100;
        return T(
          `Proton, ki sprva miruje, pospešimo z napetostjo $${U}\\ \\mathrm{V}$, nato prileti pravokotno v magnetno polje z gostoto $${BmT}\\ \\mathrm{mT}$. Kolikšen je polmer njegove krožnice? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$, $m_p = 1{,}67 \\cdot 10^{-27}\\ \\mathrm{kg}$) Rezultat zapiši v cm in zaokroži na eno decimalko.`,
          num(rr, "cm", 1, [M(((MP * Math.sqrt((E0 * U) / MP)) / (E0 * BmT * 1e-3)) * 100, "Pri hitrosti iz $e_0 U = \\frac{m v^2}{2}$ si pozabil faktor 2."), M(rr / 100, "Rezultat pretvori v centimetre.")]),
          "Najprej z energijskim zakonom določi hitrost protona, nato iz ravnovesja magnetne in centripetalne sile polmer.",
          [dat("U", U, "V"), dat("B", BmT, "mT"), K.e0, K.mp],
          ["r"],
          ["e_0 U = \\dfrac{m v^2}{2}", "r = \\dfrac{m v}{e_0 B}"],
          [`$v = \\sqrt{\\dfrac{2 e_0 U}{m_p}} \\approx ${qty(sci(v, mestaPot(v, 3, (y) => ((MP * y) / (E0 * BmT * 1e-3)) * 100, 1)), "m/s")}$`, `$r = \\dfrac{m_p v}{e_0 B} ${res(rr / 100, mestaZa(rr / 100, 4, (y) => y * 100, 1), "m")}$`, `$r ${res(rr, 1, "cm")}$`],
        );
      }
      if (kind === "lebdenje") {
        const m = r.int(2, 30);
        const lcm = r.int(10, 50);
        const BmT = r.int(50, 500);
        const I = (m / 1000 * GZ) / ((lcm / 100) * (BmT / 1000));
        const k = mestaZa((m / 1000) * GZ, 4, (y) => y / ((lcm / 100) * (BmT / 1000)), 2);
        return T(
          `Vodoravna bakrena palica z maso $${m}\\ \\mathrm{g}$ in dolžino $${lcm}\\ \\mathrm{cm}$ visi na dveh lahkih prožnih vodnikih v vodoravnem magnetnem polju z gostoto $${BmT}\\ \\mathrm{mT}$, pravokotnem na palico. Kolikšen tok mora teči po palici, da vodnika nista napeta? Zaokroži na dve decimalki.`,
          num(I, "A", 2, [M((m / 1000) / ((lcm / 100) * (BmT / 1000)), "Magnetna sila mora uravnovesiti težo $mg$, ne mase."), M((m * GZ) / (lcm * BmT), "Pretvori maso v kg, dolžino v m in gostoto v T.")]),
          "Vodnika nista napeta, ko magnetna sila na palico uravnovesi njeno težo.",
          [dat("m", m, "g"), dat("l", lcm, "cm"), dat("B", BmT, "mT"), K.g],
          ["I"],
          ["I l B = m g", "I = \\dfrac{m g}{l B}"],
          [`$F_g = m g = ${tx(m / 1000)} \\cdot ${G_TEX}\\ \\mathrm{N} ${res((m / 1000) * GZ, k, "N")}$`, `$I = \\dfrac{m g}{l B} = \\dfrac{${tx((m / 1000) * GZ, k)}}{${tx(lcm / 100)} \\cdot ${tx(BmT / 1000)}}\\ \\mathrm{A} ${res(I, 2, "A")}$`],
        );
      }
      const B = r.dec(0.1, 2, 2);
      const f = (E0 * B) / (2 * Math.PI * ME) / 1e9;
      return T(
        `Elektron kroži v homogenem magnetnem polju z gostoto $${qty(tx(B), "T")}$ (pravokotno na silnice). Kolikokrat na sekundo obkroži krožnico? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$, $m_e = 9{,}11 \\cdot 10^{-31}\\ \\mathrm{kg}$) Rezultat zapiši v GHz in zaokroži na dve decimalki.`,
        num(f, "GHz", 2, [M((E0 * B) / ME / 1e9, "To je kotna hitrost $\\omega$; frekvenca je $\\omega / 2\\pi$."), M(((2 * Math.PI * ME) / (E0 * B)) * 1e9, "To je obhodni čas, ne frekvenca.")]),
        "Iz $r = \\dfrac{m v}{e_0 B}$ in $t_0 = \\dfrac{2\\pi r}{v}$ dobiš obhodni čas, ki ni odvisen od hitrosti.",
        [dat("B", tx(B), "T"), K.e0, K.me],
        ["\\nu"],
        ["t_0 = \\dfrac{2\\pi m}{e_0 B}", "\\nu = \\dfrac{1}{t_0} = \\dfrac{e_0 B}{2\\pi m}"],
        [`$t_0 = \\dfrac{2\\pi m_e}{e_0 B} ${resPot(1 / (f * 1e9), 3, (y) => 1e-9 / y, 2, "s")}$`, `$\\nu = \\dfrac{1}{t_0} ${resPot(f * 1e9, 3, (y) => y / 1e9, 2, "Hz")}$`, `$\\nu ${res(f, 2, "GHz")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-indukcija",
    topics: ["FIZ-SS-3/indukcija"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        const B = r.dec(0.05, 1, 2);
        const l = r.dec(0.1, 1, 2);
        const v = r.dec(0.5, 10, 1);
        const U = B * l * v;
        const ctx = r.pick([`Kovinska palica dolžine $${qty(tx(l), "m")}$ drsi po vodoravnih tirnicah s hitrostjo $${qty(tx(v), "m/s")}$`, `${n} premika raven vodnik dolžine $${qty(tx(l), "m")}$ s hitrostjo $${qty(tx(v), "m/s")}$`]);
        return T(
          `${ctx} pravokotno na silnice magnetnega polja z gostoto $${qty(tx(B), "T")}$. Kolikšna napetost se inducira med njegovima koncema? Zaokroži na tri decimalke.`,
          num(U, "V", 3, [M((B * v) / l, "Inducirana napetost je zmnožek $B$, $l$ in $v$."), M((B * l) / v, "Inducirana napetost je zmnožek $B$, $l$ in $v$.")]),
          "Pri gibanju vodnika skozi magnetno polje se inducira napetost, sorazmerna z gostoto polja, dolžino in hitrostjo.",
          [dat("l", tx(l), "m"), dat("v", tx(v), "m/s"), dat("B", tx(B), "T")],
          ["U_i"],
          ["U_i = B l v"],
          [`$U_i = B l v = ${tx(B)}\\ \\mathrm{T} \\cdot ${tx(l)}\\ \\mathrm{m} \\cdot ${tx(v)}\\ \\mathrm{m/s}$`, `$U_i ${res(U, 3, "V")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["tuljava", "tuljava", "letalo", "lenz"]);
        if (kind === "lenz") {
          const S = r.pick([
            { mv: "se približuje", act: "S severnim polom magneta se približujemo aluminijastemu obroču, ki visi na nitki.", ok: "Obroč se odmakne od magneta (odbija ga).", opp: "Obroč se približa magnetu (privlači ga)." },
            { mv: "se oddaljuje", act: "Magnet, ki je bil s severnim polom tik ob aluminijastem obroču na nitki, hitro odmaknemo.", ok: "Obroč se premakne za magnetom (privlači ga).", opp: "Obroč se odmakne od magneta (odbija ga)." },
            { mv: "se približuje", act: "Z južnim polom magneta se hitro približujemo bakrenemu obroču, ki visi na nitki.", ok: "Obroč se odmakne od magneta (odbija ga).", opp: "Obroč se približa magnetu (privlači ga)." },
          ]);
          return {
            ...T(
              `${S.act} Kaj se zgodi z obročem?`,
              choice(r, S.ok, [
                [S.opp, "Inducirani tok po Lenzovem pravilu nasprotuje spremembi magnetnega pretoka, ki ga je povzročila – zato nasprotuje gibanju magneta."],
                ["Nič, ker aluminij oz. baker ni feromagneten.", "Obroč ni magnet, a je prevodnik: sprememba pretoka v njem inducira tok, ta pa ustvari magnetno polje."],
                ["Nič, dokler se magnet ne ustavi ob obroču.", "Tok se inducira med spreminjanjem pretoka, torej prav med gibanjem magneta."],
              ]),
              "Lenzovo pravilo: inducirani tok teče tako, da njegovo magnetno polje nasprotuje spremembi pretoka (in s tem gibanju, ki jo povzroča).",
              [`\\text{magnet} = \\text{${S.mv}}`],
              ["\\text{gibanje obroča}"],
              ["\\text{Lenzovo pravilo: inducirani tok nasprotuje spremembi } \\Phi_m"],
              ["Pretok skozi obroč se spreminja, zato se v obroču inducira tok.", "Po Lenzovem pravilu inducirani tok nasprotuje spremembi pretoka – obroč se »upira« gibanju magneta.", S.ok],
            ),
          };
        }
        if (kind === "letalo") {
          const l = r.int(20, 65);
          const vk = r.int(30, 95) * 10;
          const Bz = r.int(30, 50);
          const U = Bz * 1e-6 * l * (vk / 3.6) * 1000;
          return T(
            `Letalo z razponom kril $${l}\\ \\mathrm{m}$ leti vodoravno s hitrostjo $${vk}\\ \\mathrm{km/h}$. Navpična komponenta zemeljskega magnetnega polja je $${Bz}\\ \\mathrm{\\mu T}$. Kolikšna napetost se inducira med koncema kril? Rezultat zapiši v mV in zaokroži na celo število.`,
            num(U, "mV", 0, [M(Bz * 1e-6 * l * vk * 1000, "Hitrost pretvori v m/s."), M(U / 1000, "Rezultat pretvori v milivolte.")]),
            "Krila so vodnik, ki se giblje pravokotno na navpično komponento polja. Hitrost pretvori v m/s, gostoto v T.",
            [dat("l", l, "m"), dat("v", vk, "km/h"), dat("B_z", Bz, "\\mathrm{\\mu T}")],
            ["U_i"],
            ["U_i = B_z l v"],
            [`$v = ${vk}\\ \\mathrm{km/h} ${eq(vk / 3.6, 2)} ${qty(tx(vk / 3.6, 2), "m/s")}$`, `$U_i = ${Bz} \\cdot 10^{-6} \\cdot ${l} \\cdot \\dfrac{${vk}}{3{,}6}\\ \\mathrm{V} ${res(U / 1000, mestaZa(U / 1000, 4, (y) => y * 1000, 0), "V")}$`, `$U_i ${res(U, 0, "mV")}$`],
          );
        }
        const N = r.int(1, 20) * 50;
        const S = r.int(5, 60);
        const B1 = r.int(0, 10) * 10;
        const B2 = B1 + r.int(5, 40) * 10;
        const tms = r.int(2, 50) * 10;
        const U = (N * S * 1e-4 * (B2 - B1) * 1e-3) / (tms / 1000);
        return T(
          `Tuljava z $${N}$ ovoji in presekom $${S}\\ \\mathrm{cm^2}$ je v magnetnem polju, vzporednem z njeno osjo. Gostota polja enakomerno naraste z $${B1}\\ \\mathrm{mT}$ na $${B2}\\ \\mathrm{mT}$ v $${tms}\\ \\mathrm{ms}$. Kolikšna napetost se inducira v tuljavi? Zaokroži na dve decimalki.`,
          num(U, "V", 2, [M(U / N, "Upoštevaj število ovojev."), M((N * S * 1e-4 * B2 * 1e-3) / (tms / 1000), "Inducirana napetost je odvisna od spremembe gostote polja, ne od končne vrednosti.")]),
          "Inducirana napetost je sorazmerna s hitrostjo spreminjanja magnetnega pretoka in s številom ovojev.",
          [`N = ${N}`, dat("S", S, "cm^2"), dat("B_1", B1, "mT"), dat("B_2", B2, "mT"), dat("\\Delta t", tms, "ms")],
          ["U_i"],
          ["\\Phi_m = B S", "U_i = N \\dfrac{\\Delta \\Phi_m}{\\Delta t}"],
          [`$\\Delta \\Phi_m = S \\Delta B = ${sci(S * 1e-4, 1)}\\ \\mathrm{m^2} \\cdot ${tx((B2 - B1) / 1000)}\\ \\mathrm{T} ${res(S * 1e-4 * (B2 - B1) * 1e-3, 7, "Vs")}$`, `$U_i = N \\dfrac{\\Delta \\Phi_m}{\\Delta t} = ${N} \\cdot \\dfrac{${tx(S * 1e-4 * (B2 - B1) * 1e-3, 7)}}{${tx(tms / 1000)}}\\ \\mathrm{V} ${res(U, 2, "V")}$`],
        );
      }
      if (r.next() < 0.5) {
        const B = r.dec(0.1, 1, 2);
        const lcm = r.int(10, 60);
        const v = r.dec(1, 8, 1);
        const R = r.dec(0.5, 10, 1);
        const U = B * (lcm / 100) * v;
        const I = U / R;
        const F = I * (lcm / 100) * B * 1000;
        const kI = mestaZa(I, 4, (y) => y * (lcm / 100) * B * 1000, 2);
        return T(
          `Palica dolžine $${lcm}\\ \\mathrm{cm}$ drsi s stalno hitrostjo $${qty(tx(v), "m/s")}$ po tirnicah, ki sta na koncu povezani z uporom $${qty(tx(R), "\\Omega")}$. Polje z gostoto $${qty(tx(B), "T")}$ je pravokotno na ravnino tirnic. S kolikšno silo moramo vleči palico? Upor palice in tirnic ter trenje zanemari. Rezultat zapiši v mN in zaokroži na dve decimalki.`,
          num(F, "mN", 2, [M(I * 1000, "To je tok v amperih ×1000; sila je $F = I l B$."), M(U * 1000, "Inducirana napetost ni sila – izračunaj še tok in magnetno silo nanj.")]),
          "Inducirana napetost požene tok; na palico s tokom deluje magnetna sila, ki zavira gibanje. Pri stalni hitrosti jo mora uravnovesiti vlečna sila.",
          [dat("l", lcm, "cm"), dat("v", tx(v), "m/s"), dat("R", tx(R), "\\Omega"), dat("B", tx(B), "T")],
          ["F"],
          ["U_i = B l v", "I = \\dfrac{U_i}{R}", "F = I l B"],
          [`$U_i = ${tx(B)} \\cdot ${tx(lcm / 100)} \\cdot ${tx(v)}\\ \\mathrm{V} ${res(U, mestaZa(U, 4, (y) => y / R, kI), "V")}$`, `$I = \\dfrac{U_i}{R} ${res(I, kI, "A")}$`, `$F = I l B ${res(F / 1000, mestaZa(F / 1000, 5, (y) => y * 1000, 2), "N")} ${res(F, 2, "mN")}$`],
        );
      }
      const N = r.int(1, 20) * 10;
      const S = r.int(20, 400);
      const B = r.dec(0.05, 0.5, 2);
      const nn = r.int(5, 60) * 50;
      const w = (2 * Math.PI * nn) / 60;
      const U0 = N * B * S * 1e-4 * w;
      const k = mestaZa(w, 2, (y) => N * B * S * 1e-4 * y, 2);
      return T(
        `Generator ima tuljavo z $${N}$ ovoji in ploščino ovoja $${S}\\ \\mathrm{cm^2}$, ki se vrti v homogenem magnetnem polju $${qty(tx(B), "T")}$ s $${nn}$ obrati na minuto. Kolikšna je amplituda inducirane napetosti? Zaokroži na dve decimalki.`,
        num(U0, "V", 2, [M(N * B * S * 1e-4 * nn, "Kotno hitrost izračunaj iz frekvence: $\\omega = 2\\pi\\nu$, obrate pa pretvori na sekundo."), M(N * B * S * 1e-4 * (nn / 60), "Kotna hitrost je $2\\pi\\nu$, ne $\\nu$."), M(B * S * 1e-4 * w, "Upoštevaj število ovojev.")]),
        "Pri vrtenju se pretok spreminja sinusno; amplituda napetosti je $U_0 = N B S \\omega$. Obrate na minuto pretvori v kotno hitrost.",
        [`N = ${N}`, dat("S", S, "cm^2"), dat("B", tx(B), "T"), dat("\\nu", nn, "obr/min")],
        ["U_0"],
        ["\\omega = 2\\pi\\nu", "U_0 = N B S \\omega"],
        [`$\\nu = \\dfrac{${nn}}{60}\\ \\mathrm{s^{-1}} ${res(nn / 60, mestaIzpisa(nn / 60, 0, mestaZa(nn / 60, k + 1, (y) => 2 * Math.PI * y, k)), "s^{-1}")},\\ \\omega = 2\\pi\\nu ${res(w, k, "s^{-1}")}$`, `$S = ${qty(sci(S * 1e-4, 2), "m^2")}$`, `$U_0 = ${N} \\cdot ${tx(B)} \\cdot ${sci(S * 1e-4, 2)} \\cdot ${tx(w, k)}\\ \\mathrm{V} ${res(U0, 2, "V")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-transformator",
    topics: ["FIZ-SS-3/indukcija"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        const D = r.pick([
          { what: "polnilnik za telefon", N1: [1500, 3000], U2r: [5, 12] },
          { what: "transformator za zvonec", N1: [800, 2000], U2r: [6, 12] },
          { what: "transformator za halogensko svetilko", N1: [600, 1200], U2r: [12, 24] },
          { what: "varilni transformator", N1: [200, 500], U2r: [30, 60] },
        ]);
        const N1 = r.int(D.N1[0] / 10, D.N1[1] / 10) * 10;
        const N2 = Math.max(5, Math.round((N1 * r.int(D.U2r[0], D.U2r[1])) / 230));
        const U2 = (230 * N2) / N1;
        return T(
          `Idealni ${D.what} ima na primarni strani $${N1}$ ${verbOf(N1, "ovoj", "ovoja", "ovoje", "ovojev")}, na sekundarni pa $${N2}$ ${verbOf(N2, "ovoj", "ovoja", "ovoje", "ovojev")}. Priključen je na omrežno napetost $230\\ \\mathrm{V}$. Kolikšna je napetost na sekundarni strani? Zaokroži na eno decimalko.`,
          num(U2, "V", 1, [M((230 * N1) / N2, "Razmerje si obrnil: napetost na sekundarni strani je sorazmerna s številom njenih ovojev."), M((230 * N2) / N1 / 2, "Napetost na sekundarni strani je $U_1 N_2 / N_1$ – preveri račun.")]),
          "Pri idealnem transformatorju sta napetosti v enakem razmerju kot števili ovojev.",
          [dat("U_1", 230, "V"), `N_1 = ${N1}`, `N_2 = ${N2}`],
          ["U_2"],
          ["\\dfrac{U_2}{U_1} = \\dfrac{N_2}{N_1}"],
          [`$U_2 = U_1 \\cdot \\dfrac{N_2}{N_1} = 230\\ \\mathrm{V} \\cdot \\dfrac{${N2}}{${N1}}$`, `$U_2 ${res(U2, 1, "V")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const U2 = r.pick([6, 9, 12, 24, 48]);
          const P = r.int(2, 30) * 5;
          const I1 = P / 230;
          const I2 = P / U2;
          return T(
            `Idealni transformator zniža omrežno napetost $230\\ \\mathrm{V}$ na $${U2}\\ \\mathrm{V}$. Na sekundarno stran je priključen porabnik z močjo $${P}\\ \\mathrm{W}$. Kolikšen tok teče na primarni strani? Zaokroži na tri decimalke.`,
            num(I1, "A", 3, [M(I2, "To je tok na sekundarni strani; na primarni strani je tok manjši."), M((I2 * 230) / U2, "Toka sta v obratnem razmerju napetosti: $I_1 = I_2 U_2 / U_1$.")]),
            "Pri idealnem transformatorju je moč na primarni strani enaka moči na sekundarni strani.",
            [dat("U_1", 230, "V"), dat("U_2", U2, "V"), dat("P", P, "W")],
            ["I_1"],
            ["P_1 = P_2", "I_1 = \\dfrac{P}{U_1}"],
            [`$P_1 = P_2 = ${qty(P, "W")}$`, `$I_1 = \\dfrac{P}{U_1} = \\dfrac{${P}}{230}\\ \\mathrm{A} ${res(I1, 3, "A")}$`],
          );
        }
        const U1 = r.pick([230, 400, 110]);
        const U2 = r.pick([3, 5, 6, 9, 12, 18, 24, 36]);
        const k = r.int(2, 8);
        const N1 = U1 * k;
        const N2 = U2 * k;
        return T(
          `${n} navija transformator, ki naj napetost $${U1}\\ \\mathrm{V}$ zniža na $${U2}\\ \\mathrm{V}$. Primarna tuljava ima $${N1}$ ${verbOf(N1, "ovoj", "ovoja", "ovoje", "ovojev")}. Koliko ovojev mora imeti sekundarna tuljava?`,
          num(N2, "", 0, [M((N1 * U1) / U2, "Za nižjo napetost potrebuješ manj ovojev – razmerje si obrnil.")]),
          "Napetosti sta v razmerju števil ovojev.",
          [dat("U_1", U1, "V"), dat("U_2", U2, "V"), `N_1 = ${N1}`],
          ["N_2"],
          ["\\dfrac{N_2}{N_1} = \\dfrac{U_2}{U_1}"],
          [`$N_2 = N_1 \\cdot \\dfrac{U_2}{U_1} = ${N1} \\cdot \\dfrac{${U2}}{${U1}}$`, `$N_2 = ${N2}$`],
        );
      }
      if (r.next() < 0.55) {
        const P = r.int(1, 20) * 100; // kW
        const R = r.dec(0.5, 8, 1);
        const U = r.pick([10, 20, 35, 110]); // kV
        const I = (P * 1e3) / (U * 1e3);
        const Pl = (I * I * R) / 1000;
        const kI = Math.max(mestaZa(I, 2, (y) => (y * y * R) / 1000, 2), mestaZa(I, 2, (y) => y * y * R, 1));
        return T(
          `Elektrarna po daljnovodu z uporom $${qty(tx(R), "\\Omega")}$ prenaša moč $${P}\\ \\mathrm{kW}$ pri napetosti $${U}\\ \\mathrm{kV}$. Kolikšna moč se izgubi kot toplota v vodnikih? Rezultat zapiši v kW in zaokroži na dve decimalki.`,
          num(Pl, "kW", 2, [M((U * 1e3) ** 2 / R / 1000, "Napetost daljnovoda ni napetost na vodnikih – izračunaj tok $I = P/U$ in izgube $I^2 R$."), M((I * R) / 1000, "Izgubna moč je $I^2 R$, ne $I R$.")]),
          "Najprej izračunaj tok po daljnovodu, nato toplotne izgube v njegovem uporu.",
          [dat("P", P, "kW"), dat("U", U, "kV"), dat("R", tx(R), "\\Omega")],
          ["P_{izg}"],
          ["I = \\dfrac{P}{U}", "P_{izg} = I^2 R"],
          [`$I = \\dfrac{P}{U} = \\dfrac{${P * 1000}\\ \\mathrm{W}}{${U * 1000}\\ \\mathrm{V}} ${res(I, kI, "A")}$`, `$P_{izg} = I^2 R = (${tx(I, kI)})^2 \\cdot ${tx(R)}\\ \\mathrm{W} ${res(Pl * 1000, mestaZa(Pl * 1000, 1, (y) => y / 1000, 2), "W")}$`, `$P_{izg} ${res(Pl, 2, "kW")}$`],
        );
      }
      const U2 = r.pick([12, 24, 48]);
      const I2 = r.dec(0.5, 8, 1);
      const eta = r.int(85, 97);
      const P2 = U2 * I2;
      const I1 = P2 / (eta / 100) / 230;
      return T(
        `Transformator z izkoristkom $${eta}\\ \\%$ je priključen na $230\\ \\mathrm{V}$. Na sekundarni strani daje napetost $${U2}\\ \\mathrm{V}$ in tok $${qty(tx(I2), "A")}$. Kolikšen tok teče na primarni strani? Zaokroži na tri decimalke.`,
        num(I1, "A", 3, [M(P2 / 230, "Upoštevaj izkoristek: na primarni strani transformator prejme več moči, kot je odda."), M((P2 * (eta / 100)) / 230, "Moč na sekundarni strani deli z izkoristkom, ne množi.")]),
        "Izračunaj moč na sekundarni strani, nato z izkoristkom moč na primarni strani in iz nje tok.",
        [dat("\\eta", eta, "\\%"), dat("U_1", 230, "V"), dat("U_2", U2, "V"), dat("I_2", tx(I2), "A")],
        ["I_1"],
        ["P_2 = U_2 I_2", "P_1 = \\dfrac{P_2}{\\eta}", "I_1 = \\dfrac{P_1}{U_1}"],
        [`$P_2 = ${U2} \\cdot ${tx(I2)}\\ \\mathrm{W} = ${qty(tx(P2), "W")}$`, `$P_1 = \\dfrac{${tx(P2)}}{${tx(eta / 100)}}\\ \\mathrm{W} ${res(P2 / (eta / 100), 2, "W")}$`, `$I_1 = \\dfrac{P_1}{U_1} ${res(I1, 3, "A")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-nihanje",
    topics: ["FIZ-SS-3/nihanje"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const l = r.dec(0.2, 3, 2);
          const T0 = 2 * Math.PI * Math.sqrt(l / GZ);
          const k = mestaZa(l / GZ, 4, (y) => 2 * Math.PI * Math.sqrt(y), 2);
          const ctx = r.pick([`Utež na vrvici dolžine $${qty(tx(l), "m")}$`, `Gugalnica z vrvmi dolžine $${qty(tx(l), "m")}$`, `Nihalo stenske ure z dolžino $${qty(tx(l), "m")}$`]);
          return T(
            `${ctx} niha z majhnim odmikom. Kolikšen je nihajni čas? Zaokroži na dve decimalki.`,
            num(T0, "s", 2, [M(2 * Math.PI * Math.sqrt(GZ / l), "Pod korenom je $l/g$, ne $g/l$."), M(Math.sqrt(l / GZ), "Pozabil si na faktor $2\\pi$."), M(2 * Math.PI * (l / GZ), "Pozabil si koreniti.")]),
            "Nihajni čas matematičnega nihala je odvisen le od dolžine in težnega pospeška.",
            [dat("l", tx(l), "m"), K.g],
            ["t_0"],
            ["t_0 = 2\\pi\\sqrt{\\dfrac{l}{g}}"],
            [`$\\dfrac{l}{g} = \\dfrac{${tx(l)}}{${G_TEX}}\\ \\mathrm{s^2} \\approx ${tx(l / GZ, k)}\\ \\mathrm{s^2}$`, `$t_0 = 2\\pi\\sqrt{${tx(l / GZ, k)}}\\ \\mathrm{s} ${res(T0, 2, "s")}$`],
          );
        }
        const m = r.dec(0.1, 3, 1);
        const k = r.int(5, 200);
        const T0 = 2 * Math.PI * Math.sqrt(m / k);
        const d = mestaZa(m / k, 5, (y) => 2 * Math.PI * Math.sqrt(y), 2);
        return T(
          `Utež z maso $${qty(tx(m), "kg")}$ niha na vzmeti s koeficientom $${k}\\ \\mathrm{N/m}$. Kolikšen je nihajni čas? Zaokroži na dve decimalki.`,
          num(T0, "s", 2, [M(2 * Math.PI * Math.sqrt(k / m), "Pod korenom je $m/k$, ne $k/m$."), M(Math.sqrt(m / k), "Pozabil si na faktor $2\\pi$.")]),
          "Nihajni čas nihala na vzmeti je odvisen od mase in koeficienta vzmeti.",
          [dat("m", tx(m), "kg"), dat("k", k, "N/m")],
          ["t_0"],
          ["t_0 = 2\\pi\\sqrt{\\dfrac{m}{k}}"],
          [`$\\dfrac{m}{k} = \\dfrac{${tx(m)}}{${k}}\\ \\mathrm{s^2} \\approx ${tx(m / k, d)}\\ \\mathrm{s^2}$`, `$t_0 = 2\\pi\\sqrt{${tx(m / k, d)}}\\ \\mathrm{s} ${res(T0, 2, "s")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["dolzina", "raztezek", "luna"]);
        if (kind === "dolzina") {
          const T0 = r.dec(0.8, 4, 1);
          const l = (GZ * T0 * T0) / (4 * Math.PI * Math.PI) * 100;
          return T(
            `Kako dolgo mora biti matematično nihalo, da je njegov nihajni čas pri majhnih odmikih $${qty(tx(T0), "s")}$? Rezultat zapiši v cm in zaokroži na eno decimalko.`,
            num(l, "cm", 1, [M((GZ * T0) / (4 * Math.PI * Math.PI) * 100, "Nihajni čas je treba kvadrirati."), M((GZ * T0 * T0) / (2 * Math.PI) * 100, "Ko kvadriraš $2\\pi$, dobiš $4\\pi^2$."), M(l / 100, "Rezultat pretvori v centimetre.")]),
            "Enačbo za nihajni čas kvadriraj in izrazi dolžino.",
            [dat("t_0", tx(T0), "s"), K.g],
            ["l"],
            ["t_0 = 2\\pi\\sqrt{\\dfrac{l}{g}}", "l = \\dfrac{g\\, t_0^2}{4\\pi^2}"],
            [`$l = \\dfrac{${G_TEX} \\cdot (${tx(T0)})^2}{4\\pi^2}\\ \\mathrm{m} ${res(l / 100, mestaZa(l / 100, 4, (y) => y * 100, 1), "m")}$`, `$l ${res(l, 1, "cm")}$`],
          );
        }
        if (kind === "raztezek") {
          const m = r.int(50, 800);
          const x = r.dec(1, 15, 1);
          const k = (m / 1000) * GZ / (x / 100);
          const T0 = 2 * Math.PI * Math.sqrt(m / 1000 / k);
          const dk = mestaZa(k, 2, (y) => 2 * Math.PI * Math.sqrt(m / 1000 / y), 3);
          return T(
            `Ko na vzmet obesimo utež z maso $${m}\\ \\mathrm{g}$, se vzmet raztegne za $${qty(tx(x), "cm")}$. Utež nato malo povlečemo navzdol in spustimo. Kolikšen je nihajni čas? Zaokroži na tri decimalke.`,
            num(T0, "s", 3, [M(2 * Math.PI * Math.sqrt(x / GZ), "Raztezek pretvori v metre."), M(2 * Math.PI * Math.sqrt(m / k), "Maso pretvori v kilograme.")]),
            "Iz ravnovesja teže in sile vzmeti najprej izračunaj koeficient vzmeti.",
            [dat("m", m, "g"), dat("x", tx(x), "cm"), K.g],
            ["t_0"],
            ["k x = m g", "t_0 = 2\\pi\\sqrt{\\dfrac{m}{k}}"],
            [`$k = \\dfrac{m g}{x} = \\dfrac{${tx(m / 1000)} \\cdot ${G_TEX}}{${tx(x / 100)}}\\ \\mathrm{N/m} ${res(k, dk, "N/m")}$`, `$t_0 = 2\\pi\\sqrt{\\dfrac{${tx(m / 1000)}}{${tx(k, dk)}}}\\ \\mathrm{s} ${res(T0, 3, "s")}$`],
          );
        }
        const lcm = r.int(20, 200);
        const P = r.pick([
          { name: "na Luni", g: 1.62, gt: "1{,}62" },
          { name: "na Marsu", g: 3.71, gt: "3{,}71" },
          { name: "na Jupitru", g: 24.8, gt: "24{,}8" },
        ]);
        const T0 = 2 * Math.PI * Math.sqrt(lcm / 100 / P.g);
        return T(
          `Kolikšen bi bil pri majhnih odmikih nihajni čas nihala z dolžino $${lcm}\\ \\mathrm{cm}$ ${P.name}, kjer je težni pospešek $${P.gt}\\ \\mathrm{m/s^2}$? Zaokroži na dve decimalki.`,
          num(T0, "s", 2, [M(2 * Math.PI * Math.sqrt(lcm / 100 / GZ), "Uporabi težni pospešek na drugem nebesnem telesu, ne na Zemlji."), M(2 * Math.PI * Math.sqrt(lcm / P.g), "Dolžino pretvori v metre.")]),
          "Dolžino pretvori v metre in uporabi formulo za matematično nihalo s pravim težnim pospeškom.",
          [dat("l", lcm, "cm"), dat("g", P.gt, "m/s^2")],
          ["t_0"],
          ["t_0 = 2\\pi\\sqrt{\\dfrac{l}{g}}"],
          [`$l = ${qty(tx(lcm / 100), "m")}$`, `$t_0 = 2\\pi\\sqrt{\\dfrac{${tx(lcm / 100)}}{${P.gt}}}\\ \\mathrm{s} ${res(T0, 2, "s")}$`],
        );
      }
      const kind = r.pick(["vzmet", "nihalo", "k"]);
      if (kind === "vzmet") {
        const k = r.int(10, 400);
        const m = r.dec(0.1, 2, 1);
        const x0 = r.int(2, 15);
        const v0 = (x0 / 100) * Math.sqrt(k / m);
        const Wp = (k * (x0 / 100) ** 2) / 2;
        return T(
          `Utež z maso $${qty(tx(m), "kg")}$ niha na vzmeti s koeficientom $${k}\\ \\mathrm{N/m}$ z amplitudo $${x0}\\ \\mathrm{cm}$. Kolikšna je njena največja hitrost? Zaokroži na dve decimalki.`,
          num(v0, "m/s", 2, [M(x0 * Math.sqrt(k / m), "Amplitudo pretvori v metre."), M((x0 / 100) * Math.sqrt(m / k), "Pod korenom je $k/m$."), M((x0 / 100) * (k / m), "Pozabil si koreniti.")]),
          "V ravnovesni legi je vsa prožnostna energija pretvorjena v kinetično: $\\frac{k x_0^2}{2} = \\frac{m v_0^2}{2}$.",
          [dat("m", tx(m), "kg"), dat("k", k, "N/m"), dat("x_0", x0, "cm")],
          ["v_0"],
          ["\\dfrac{k x_0^2}{2} = \\dfrac{m v_0^2}{2}", "v_0 = x_0\\sqrt{\\dfrac{k}{m}}"],
          [`$W_{pr} = \\dfrac{k x_0^2}{2} = \\dfrac{${k} \\cdot (${tx(x0 / 100)})^2}{2}\\ \\mathrm{J} ${res(Wp, mestaZa(Wp, 4, (y) => Math.sqrt((2 * y) / m), 2), "J")}$`, `$v_0 = \\sqrt{\\dfrac{2 W_{pr}}{m}} ${res(v0, 2, "m/s")}$`],
        );
      }
      if (kind === "nihalo") {
        const l = r.dec(0.5, 3, 1);
        const a = r.pick([10, 15, 20, 25, 30, 40]);
        const h = l * (1 - Math.cos(rad(a)));
        const v = Math.sqrt(2 * GZ * h);
        const k = mestaZa(h, 4, (y) => Math.sqrt(2 * GZ * y), 2);
        const ctx = r.pick([`${n} odmakne nihalo z dolžino $${qty(tx(l), "m")}$`, `Otrok na gugalnici z vrvmi dolžine $${qty(tx(l), "m")}$ se odmakne`, `Utež na vrvici dolžine $${qty(tx(l), "m")}$ odmaknemo`]);
        return T(
          `${ctx} za kot $${a}^\\circ$ od navpičnice in spusti. Kolikšna je hitrost v najnižji točki? Zračni upor zanemari. Zaokroži na dve decimalki.`,
          num(v, "m/s", 2, [M(Math.sqrt(2 * GZ * l), "Telo se ne spusti za celo dolžino vrvice, ampak le za $h = l(1 - \\cos\\alpha)$."), M(Math.sqrt(2 * GZ * l * Math.cos(rad(a))), "Višinska razlika je $l(1 - \\cos\\alpha)$, ne $l\\cos\\alpha$."), M(Math.sqrt(GZ * h), "Iz $mgh = \\frac{mv^2}{2}$ sledi $v = \\sqrt{2gh}$.")]),
          "Najprej določi, za koliko se telo spusti (geometrija vrvice), nato uporabi ohranitev energije.",
          [dat("l", tx(l), "m"), `\\alpha = ${a}^\\circ`, K.g],
          ["v"],
          ["h = l(1 - \\cos\\alpha)", "m g h = \\dfrac{m v^2}{2}"],
          [`$h = ${tx(l)} \\cdot (1 - \\cos ${a}^\\circ)\\ \\mathrm{m} ${res(h, k, "m")}$`, `$v = \\sqrt{2 g h} = \\sqrt{2 \\cdot ${G_TEX} \\cdot ${tx(h, k)}}\\ \\mathrm{m/s} ${res(v, 2, "m/s")}$`],
        );
      }
      const m = r.int(100, 1500);
      const N = r.pick([10, 20, 25, 30, 50]);
      const tt = r.dec(N * 0.3, N * 1.5, 1);
      const T0 = tt / N;
      const k = (4 * Math.PI * Math.PI * (m / 1000)) / (T0 * T0);
      const d = mestaZa(T0, 4, (y) => (4 * Math.PI * Math.PI * (m / 1000)) / (y * y), 1);
      return T(
        `${n} na vzmet obesi utež z maso $${m}\\ \\mathrm{g}$ in s štoparico izmeri, da utež naredi $${N}$ nihajev v $${qty(tx(tt), "s")}$. Kolikšen je koeficient vzmeti? Zaokroži na eno decimalko.`,
        num(k, "N/m", 1, [M((4 * Math.PI * Math.PI * (m / 1000)) / (tt * tt), "Izmerjeni čas deli s številom nihajev, da dobiš nihajni čas."), M((4 * Math.PI * Math.PI * m) / (T0 * T0), "Maso pretvori v kilograme."), M((2 * Math.PI * (m / 1000)) / (T0 * T0), "Ko kvadriraš $2\\pi$, dobiš $4\\pi^2$.")]),
        "Najprej izračunaj nihajni čas enega nihaja, nato iz $t_0 = 2\\pi\\sqrt{m/k}$ izrazi $k$.",
        [dat("m", m, "g"), `N = ${N}`, dat("t", tx(tt), "s")],
        ["k"],
        ["t_0 = \\dfrac{t}{N}", "k = \\dfrac{4\\pi^2 m}{t_0^2}"],
        [`$t_0 = \\dfrac{${tx(tt)}\\ \\mathrm{s}}{${N}} ${res(T0, d, "s")}$`, `$k = \\dfrac{4\\pi^2 \\cdot ${tx(m / 1000)}}{(${tx(T0, d)})^2}\\ \\mathrm{N/m} ${res(k, 1, "N/m")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-valovanje",
    topics: ["FIZ-SS-3/valovanje"],
    gen(level, r) {
      const n = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const W = r.pick([
            { what: "Valovi na jezeru imajo", l: [0.5, 4], nu: [0.3, 2] },
            { what: "Valovanje na napeti vrvi ima", l: [0.2, 2], nu: [2, 20] },
            { what: "Valovi v valovni kadi imajo", l: [0.01, 0.05], nu: [5, 30], ld: 3 },
          ]);
          const l = r.dec(W.l[0], W.l[1], W.ld || 2);
          const nu = r.dec(W.nu[0], W.nu[1], 1);
          const c = l * nu;
          return T(
            `${W.what} valovno dolžino $${qty(tx(l), "m")}$ in frekvenco $${qty(tx(nu), "Hz")}$. Kolikšna je hitrost valovanja? Zaokroži na tri decimalke.`,
            num(c, "m/s", 3, [M(l / nu, "Hitrost je zmnožek valovne dolžine in frekvence."), M(nu / l, "Hitrost je zmnožek valovne dolžine in frekvence.")]),
            "V enem nihajnem času se valovanje premakne za eno valovno dolžino.",
            [dat("\\lambda", tx(l), "m"), dat("\\nu", tx(nu), "Hz")],
            ["c"],
            ["c = \\lambda \\nu"],
            [`$c = \\lambda\\nu = ${qty(tx(l), "m")} \\cdot ${qty(tx(nu), "Hz")}$`, `$c ${res(c, 3, "m/s")}$`],
          );
        }
        const f = r.dec(87.5, 108, 1);
        const l = C / (f * 1e6);
        const st = r.pick(["Radijska postaja oddaja", "Lokalni radio oddaja", "Radio Študent oddaja", "Vala 202 oddaja"]);
        return T(
          `${st} na frekvenci $${qty(tx(f), "MHz")}$. Kolikšna je valovna dolžina radijskih valov? ($c = 3{,}00 \\cdot 10^8\\ \\mathrm{m/s}$) Zaokroži na tri decimalke.`,
          num(l, "m", 3, [M(C / f, "Frekvenco pretvori v hertze ($1\\ \\mathrm{MHz} = 10^6\\ \\mathrm{Hz}$)."), M((f * 1e6) / C, "Valovna dolžina je $c/\\nu$, ne $\\nu/c$.")]),
          "Iz $c = \\lambda\\nu$ izrazi valovno dolžino; frekvenco pretvori v Hz.",
          [dat("\\nu", tx(f), "MHz"), K.c],
          ["\\lambda"],
          ["\\lambda = \\dfrac{c}{\\nu}"],
          [`$\\nu = ${qty(tx(f), "MHz")} = ${qty(sci(f * 1e6, 3), "Hz")}$`, `$\\lambda = \\dfrac{3{,}00 \\cdot 10^8}{${sci(f * 1e6, 3)}}\\ \\mathrm{m} ${res(l, 3, "m")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const d = r.dec(0.3, 3, 1);
          const N = r.int(4, 15);
          const t = r.int(10, 60);
          const crest = r.next() < 0.5;
          const l = crest ? d : 2 * d;
          const c = (l * N) / t;
          return T(
            `${n} na pomolu opazuje valove: razdalja med ${crest ? "sosednjima grebenoma" : "grebenom in sosednjo dolino"} je $${qty(tx(d), "m")}$, mimo stebra pa v $${t}\\ \\mathrm{s}$ ${N === 4 ? "gredo" : "gre"} $${N}$ ${N === 4 ? "celi valovi" : "celih valov"}. Kolikšna je hitrost valov? Zaokroži na dve decimalki.`,
            num(c, "m/s", 2, crest ? [M((d * t) / N, "Frekvenca je število valov na časovno enoto: $\\nu = N/t$."), M((d / 2) * (N / t), "Razdalja med sosednjima grebenoma je cela valovna dolžina.")] : [M((d * N) / t, "Razdalja med grebenom in dolino je polovica valovne dolžine."), M((2 * d * t) / N, "Frekvenca je $\\nu = N/t$.")]),
            "Iz opisa najprej določi valovno dolžino in frekvenco, nato hitrost.",
            [dat(crest ? "d_{greben-greben}" : "d_{greben-dolina}", tx(d), "m"), `N = ${N}`, dat("t", t, "s")],
            ["c"],
            [crest ? "\\lambda = d" : "\\lambda = 2d", "\\nu = \\dfrac{N}{t}", "c = \\lambda\\nu"],
            [`$\\lambda = ${crest ? "" : "2 \\cdot "}${qty(tx(d), "m")}${crest ? "" : ` = ${qty(tx(l), "m")}`}$`, `$\\nu = \\dfrac{${N}}{${t}\\ \\mathrm{s}} ${res(N / t, 3, "Hz")}$`, `$c = \\dfrac{\\lambda N}{t} = \\dfrac{${tx(l)} \\cdot ${N}}{${t}}\\ \\mathrm{m/s} ${res(c, 2, "m/s")}$`],
          );
        }
        const L = r.dec(0.3, 1.5, 2);
        const k = r.int(1, 5);
        const c = r.int(50, 400);
        const l = (2 * L) / k;
        const nu = c / l;
        return T(
          `Struna dolžine $${qty(tx(L), "m")}$ je vpeta na obeh koncih. Na njej nastane stoječe valovanje ${sz(k)} $${k}$ ${k === 1 ? "hrbtom" : k === 2 ? "hrbtoma" : "hrbti"}. Hitrost valovanja na struni je $${c}\\ \\mathrm{m/s}$. Kolikšna je frekvenca nihanja? Zaokroži na eno decimalko.`,
          num(nu, "Hz", 1, [M((c * k) / L, "Med sosednjima vozloma je polovica valovne dolžine, zato je $\\lambda = 2L/k$."), M((c * k) / (4 * L), "Na struni, vpeti na obeh koncih, je $L = k\\lambda/2$.")]),
          "Med sosednjima vozloma je pol valovne dolžine. Najprej izrazi $\\lambda$ z dolžino strune.",
          [dat("L", tx(L), "m"), `k = ${k}`, dat("c", c, "m/s")],
          ["\\nu"],
          ["L = k\\dfrac{\\lambda}{2}", "\\nu = \\dfrac{c}{\\lambda}"],
          [`$\\lambda = \\dfrac{2L}{k} = \\dfrac{2 \\cdot ${tx(L)}}{${k}}\\ \\mathrm{m} ${res(l, mestaZa(l, 4, (y) => c / y, 1), "m")}$`, `$\\nu = \\dfrac{c}{\\lambda} = \\dfrac{k c}{2L} = \\dfrac{${k} \\cdot ${c}}{2 \\cdot ${tx(L)}}\\ \\mathrm{Hz} ${res(nu, 1, "Hz")}$`],
        );
      }
      const kind = r.pick(["interferenca", "harmoniki", "minimum"]);
      if (kind === "interferenca") {
        const nu = r.pick([170, 340, 425, 680, 850]);
        const l = C_ZVOK / nu;
        const k = r.int(1, 6);
        const ds = (k * l) / 2;
        const s1 = r.dec(2, 6, 1);
        const s2 = s1 + ds;
        const max = k % 2 === 0;
        return {
          ...T(
            `Zvočnika, ki nihata v fazi s frekvenco $${nu}\\ \\mathrm{Hz}$, sta od poslušalca oddaljena $${qty(tx(s1), "m")}$ in $${qty(tx(s2), "m")}$. Hitrost zvoka je $340\\ \\mathrm{m/s}$. Kaj sliši poslušalec na tem mestu?`,
            choice(r, max ? "Glasen zvok – valovanji se ojačita." : "Tih zvok – valovanji se oslabita (izničita).", [
              [max ? "Tih zvok – valovanji se oslabita (izničita)." : "Glasen zvok – valovanji se ojačita.", max ? "Razlika poti je celo število valovnih dolžin, zato valovanji prideta v fazi." : "Razlika poti je liho število polovic valovne dolžine, zato valovanji prideta v protifazi."],
              ["Vedno glasen zvok, ker zvočnika nihata v fazi.", "Fazna razlika na mestu poslušalca je odvisna tudi od razlike poti."],
              ["Ni mogoče določiti brez razdalje med zvočnikoma.", "Za ojačitev ali oslabitev zadošča razlika poti v primerjavi z valovno dolžino."],
            ]),
            "Izračunaj valovno dolžino in jo primerjaj z razliko poti.",
            [dat("\\nu", nu, "Hz"), dat("s_1", tx(s1), "m"), dat("s_2", tx(s2), "m"), dat("c", 340, "m/s")],
            ["\\Delta s / \\lambda"],
            ["\\lambda = \\dfrac{c}{\\nu}", "\\Delta s = N\\lambda \\Rightarrow \\text{ojačitev},\\ \\Delta s = (N + \\tfrac12)\\lambda \\Rightarrow \\text{oslabitev}"],
            [`$\\lambda = \\dfrac{340}{${nu}}\\ \\mathrm{m} = ${qty(tx(l), "m")}$`, `$\\Delta s = ${tx(s2)} - ${tx(s1)}\\ \\mathrm{m} = ${qty(tx(ds), "m")} = ${tx(k / 2)}\\,\\lambda$`, max ? "Razlika poti je celo število valovnih dolžin: ojačitev." : "Razlika poti je liho število polovic valovne dolžine: oslabitev."],
          ),
        };
      }
      if (kind === "harmoniki") {
        const L = r.dec(0.4, 1.2, 2);
        const f1 = r.int(60, 400);
        const k = r.int(2, 6);
        const fa = k * f1;
        const fb = (k + 1) * f1;
        const c = 2 * L * f1;
        return T(
          `Na struni dolžine $${qty(tx(L), "m")}$, vpeti na obeh koncih, ${n} ${g(n, "opazi", "opazi")} stoječe valovanje pri frekvencah $${fa}\\ \\mathrm{Hz}$ in $${fb}\\ \\mathrm{Hz}$, vmes pa nobenega. Kolikšna je hitrost valovanja na struni? Zaokroži na eno decimalko.`,
          num(c, "m/s", 1, [M(2 * L * fa, "Frekvenca $" + fa + "\\ \\mathrm{Hz}$ ni osnovna; osnovna frekvenca je razlika sosednjih lastnih frekvenc."), M(L * f1, "Pri osnovni frekvenci je dolžina strune pol valovne dolžine: $\\lambda_1 = 2L$.")]),
          "Lastne frekvence strune so večkratniki osnovne frekvence. Razlika sosednjih je enaka osnovni frekvenci.",
          [dat("L", tx(L), "m"), dat("\\nu_k", fa, "Hz"), dat("\\nu_{k+1}", fb, "Hz")],
          ["c"],
          ["\\nu_k = k\\nu_1", "\\lambda_1 = 2L", "c = \\lambda_1 \\nu_1"],
          [`$\\nu_1 = \\nu_{k+1} - \\nu_k = ${fb} - ${fa}\\ \\mathrm{Hz} = ${qty(f1, "Hz")}$`, `$\\lambda_1 = 2L = ${qty(tx(2 * L), "m")}$`, `$c = \\lambda_1 \\nu_1 ${res(c, 1, "m/s")}$`],
        );
      }
      const ds = r.dec(0.2, 2, 2);
      const nu = C_ZVOK / (2 * ds);
      return T(
        `Zvočnika nihata v fazi z enako frekvenco. Mikrofon je od enega oddaljen $${qty(tx(ds), "m")}$ več kot od drugega. Pri kateri najnižji frekvenci mikrofon zazna oslabitev (minimum)? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Zaokroži na celo število.`,
        num(nu, "Hz", 0, [M(C_ZVOK / ds, "Pri tej frekvenci je razlika poti cela valovna dolžina – to je ojačitev."), M(C_ZVOK / (4 * ds), "Za prvi minimum mora biti razlika poti pol valovne dolžine: $\\lambda = 2\\Delta s$.")]),
        "Prvi minimum nastane, ko je razlika poti enaka polovici valovne dolžine.",
        [dat("\\Delta s", tx(ds), "m"), dat("c", 340, "m/s")],
        ["\\nu_{min}"],
        ["\\Delta s = \\dfrac{\\lambda}{2}", "\\nu = \\dfrac{c}{\\lambda}"],
        [`$\\lambda = 2\\Delta s = ${qty(tx(2 * ds), "m")}$`, `$\\nu = \\dfrac{c}{\\lambda} = \\dfrac{340}{${tx(2 * ds)}}\\ \\mathrm{Hz} ${res(nu, 0, "Hz")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-zvok-jakost",
    topics: ["FIZ-SS-3/zvok"],
    gen(level, r) {
      const n = ime(r);
      const j0 = "j_0 = 10^{-12}\\ \\mathrm{W/m^2}";
      if (level === 1) {
        if (r.next() < 0.5) {
          const P = r.pick([0.01, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2]);
          const rr = r.dec(1, 10, 1);
          const j = (P / (4 * Math.PI * rr * rr)) * 1000;
          const src = r.pick(["Zvočnik", "Sirena", "Glasbena skrinjica", "Budilka"]);
          return T(
            `${src} enakomerno v vse smeri oddaja zvočno moč $${qty(tx(P), "W")}$. Kolikšna je jakost zvoka na razdalji $${qty(tx(rr), "m")}$? Rezultat zapiši v mW/m² in zaokroži na tri decimalke.`,
            num(j, "mW/m²", 3, [M((P / (4 * Math.PI * rr)) * 1000, "Ploščina krogle je $4\\pi r^2$ – razdaljo kvadriraj."), M((P / (Math.PI * rr * rr)) * 1000, "Zvok se razširja po površini krogle $4\\pi r^2$, ne kroga.")]),
            "Moč se enakomerno porazdeli po površini krogle s polmerom $r$.",
            [dat("P", tx(P), "W"), dat("r", tx(rr), "m")],
            ["j"],
            ["j = \\dfrac{P}{4\\pi r^2}"],
            [`$S = 4\\pi r^2 = 4\\pi \\cdot (${tx(rr)})^2\\ \\mathrm{m^2} ${res(4 * Math.PI * rr * rr, 2, "m^2")}$`, `$j = \\dfrac{P}{S} ${res(j / 1000, 6, "W/m^2")} ${res(j, 3, "mW/m^2")}$`],
          );
        }
        const mant = r.dec(1.1, 9.9, 1);
        const e = r.int(-10, -3);
        const j = mant * 10 ** e;
        const L = 10 * Math.log10(j / 1e-12);
        const what = r.pick(["Šepet", "Pogovor", "Promet na cesti", "Sesalnik", "Šolski zvonec", "Koncert"]);
        return T(
          `${what}: jakost zvoka je $${tx(mant)} \\cdot 10^{${e}}\\ \\mathrm{W/m^2}$. Kolikšna je raven jakosti zvoka v decibelih? ($${j0}$) Zaokroži na eno decimalko.`,
          num(L, "dB", 1, [M(Math.log10(j / 1e-12), "Raven v decibelih je desetkratnik logaritma: $L = 10 \\log(j/j_0)$."), M(10 * Math.log10(j), "Jakost deli s pragom slišnosti $j_0$.")]),
          "Raven jakosti je desetkratnik desetiškega logaritma razmerja $j/j_0$.",
          [`j = ${tx(mant)} \\cdot 10^{${e}}\\ \\mathrm{W/m^2}`, j0],
          ["L"],
          ["L = 10 \\log\\dfrac{j}{j_0}\\ \\mathrm{dB}"],
          [`$\\dfrac{j}{j_0} = ${tx(mant)} \\cdot 10^{${e + 12}}$`, `$L = 10 \\log(${tx(mant)} \\cdot 10^{${e + 12}})\\ \\mathrm{dB} ${res(L, 1, "dB")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["moc", "vec", "razdalja"]);
        if (kind === "moc") {
          const P = r.pick([0.001, 0.005, 0.01, 0.05, 0.1, 0.5, 1]);
          const rr = r.int(2, 50);
          const j = P / (4 * Math.PI * rr * rr);
          const L = 10 * Math.log10(j / 1e-12);
          return T(
            `Zvočnik oddaja enakomerno v vse smeri zvočno moč $${qty(tx(P), "W")}$. Kolikšna je raven jakosti zvoka $${rr}\\ \\mathrm{m}$ od njega? ($${j0}$) Zaokroži na eno decimalko.`,
            num(L, "dB", 1, [M(10 * Math.log10(P / (4 * Math.PI * rr) / 1e-12), "Razdaljo je treba kvadrirati."), M(10 * Math.log10(P / 1e-12), "Najprej izračunaj jakost na dani razdalji.")]),
            "Najprej izračunaj jakost zvoka na tej razdalji, nato raven v decibelih.",
            [dat("P", tx(P), "W"), dat("r", rr, "m"), j0],
            ["L"],
            ["j = \\dfrac{P}{4\\pi r^2}", "L = 10 \\log\\dfrac{j}{j_0}\\ \\mathrm{dB}"],
            [`$j = \\dfrac{${tx(P)}}{4\\pi \\cdot ${rr}^2}\\ \\mathrm{W/m^2} \\approx ${qty(sci(j, 3), "W/m^2")}$`, `$L = 10 \\log\\dfrac{${sci(j, 3)}}{10^{-12}}\\ \\mathrm{dB} ${res(L, 1, "dB")}$`],
          );
        }
        if (kind === "vec") {
          const L1 = r.int(40, 80);
          const N = r.pick([2, 3, 4, 5, 8, 10, 20]);
          const what = r.pick(["sesalnik", "kosilnica", "ventilator", "fen", "mešalnik"]);
          const L = L1 + 10 * Math.log10(N);
          return T(
            `En ${what} povzroči na nekem mestu raven jakosti zvoka $${L1}\\ \\mathrm{dB}$. Kolikšna je raven, ko hkrati ${verbOf(N, "deluje", "delujeta", "delujejo")} $${N}$ ${verbOf(N, "enaka naprava", "enaki napravi", "enake naprave", "enakih naprav")} (vse na enaki razdalji)? Zaokroži na eno decimalko.`,
            num(L, "dB", 1, [M(N * L1, "Ravni v decibelih se ne seštevajo; seštevajo se jakosti."), M(L1 + 20 * Math.log10(N), "Jakosti se seštejejo, zato se raven poveča za $10 \\log N$, ne $20 \\log N$.")]),
            "Seštejejo se jakosti (v W/m²), ne ravni v dB. Pri $N$-kratni jakosti se raven poveča za $10\\log N$.",
            [dat("L_1", L1, "dB"), `N = ${N}`],
            ["L"],
            ["j = N j_1", "L = L_1 + 10\\log N\\ \\mathrm{dB}"],
            [`$j = ${N}\\, j_1$`, `$L = L_1 + 10 \\log ${N}\\ \\mathrm{dB} = ${L1} + ${tx(10 * Math.log10(N), 2)}\\ \\mathrm{dB} ${res(L, 1, "dB")}$`],
          );
        }
        const L1 = r.int(60, 110);
        const r1 = r.int(1, 10);
        const r2 = r1 * r.pick([2, 3, 4, 5, 10]) + r.int(0, 3);
        const L2 = L1 - 20 * Math.log10(r2 / r1);
        return T(
          `Na razdalji $${r1}\\ \\mathrm{m}$ od točkastega izvora ${n} izmeri raven jakosti zvoka $${L1}\\ \\mathrm{dB}$. Kolikšna je raven na razdalji $${r2}\\ \\mathrm{m}$? Zaokroži na eno decimalko.`,
          num(L2, "dB", 1, [M(L1 - 10 * Math.log10(r2 / r1), "Jakost pada s kvadratom razdalje, zato je sprememba $20\\log(r_2/r_1)$."), M((L1 * r1) / r2, "Raven v dB ni obratno sorazmerna z razdaljo.")]),
          "Jakost je obratno sorazmerna s kvadratom razdalje. Zapiši razmerje jakosti in ga pretvori v razliko ravni.",
          [dat("r_1", r1, "m"), dat("L_1", L1, "dB"), dat("r_2", r2, "m")],
          ["L_2"],
          ["\\dfrac{j_2}{j_1} = \\left(\\dfrac{r_1}{r_2}\\right)^2", "L_2 = L_1 - 20 \\log\\dfrac{r_2}{r_1}\\ \\mathrm{dB}"],
          [`$\\dfrac{j_2}{j_1} = \\left(\\dfrac{${r1}}{${r2}}\\right)^2 \\approx ${tx((r1 / r2) ** 2, 4)}$`, `$L_2 = ${L1} - 20 \\log\\dfrac{${r2}}{${r1}}\\ \\mathrm{dB} ${res(L2, 1, "dB")}$`],
        );
      }
      if (r.next() < 0.5) {
        const P = r.pick([0.01, 0.05, 0.1, 0.5, 1, 2, 5]);
        const L = r.int(50, 90);
        const j = 1e-12 * 10 ** (L / 10);
        const rr = Math.sqrt(P / (4 * Math.PI * j));
        const jt = sci(j, mestaPot(j, 3, (y) => Math.sqrt(P / (4 * Math.PI * y)), 1));
        return T(
          `Sirena oddaja enakomerno v vse smeri zvočno moč $${qty(tx(P), "W")}$. Najmanj kako daleč od nje mora stati ${n}, da raven jakosti zvoka ne preseže $${L}\\ \\mathrm{dB}$? ($${j0}$) Zaokroži na eno decimalko.`,
          num(rr, "m", 1, [M(P / (4 * Math.PI * j), "Iz $j = P/(4\\pi r^2)$ moraš na koncu koreniti.")]),
          "Iz ravni v dB najprej izračunaj jakost, nato iz $j = P/(4\\pi r^2)$ razdaljo.",
          [dat("P", tx(P), "W"), dat("L", L, "dB"), j0],
          ["r"],
          ["j = j_0 \\cdot 10^{L/10}", "r = \\sqrt{\\dfrac{P}{4\\pi j}}"],
          [`$j = 10^{-12} \\cdot 10^{${tx(L / 10)}}\\ \\mathrm{W/m^2} \\approx ${qty(jt, "W/m^2")}$`, `$r = \\sqrt{\\dfrac{${tx(P)}}{4\\pi \\cdot ${jt}}}\\ \\mathrm{m} ${res(rr, 1, "m")}$`],
        );
      }
      const L1 = r.int(50, 90);
      let L2 = r.int(50, 90);
      if (L2 === L1) L2 += 3;
      const L = 10 * Math.log10(10 ** (L1 / 10) + 10 ** (L2 / 10));
      const a = r.pick(["kosilnica", "motorno kolo", "radio"]);
      const b = r.pick(["pes, ki laja", "sosedov kompresor", "glasba iz avta"]);
      return T(
        `Ko deluje le ${a}, je raven jakosti zvoka $${L1}\\ \\mathrm{dB}$, ko je slišen le ${b}, pa $${L2}\\ \\mathrm{dB}$. Kolikšna je raven, ko sta slišna oba hkrati? Zaokroži na eno decimalko.`,
        num(L, "dB", 1, [M(L1 + L2, "Ravni v decibelih se ne seštevajo; seštej jakosti."), M((L1 + L2) / 2, "Ravni se ne povprečijo – seštej jakosti."), M(Math.max(L1, L2) + 3, "Pribitek 3 dB velja le za enako glasna izvora.")]),
        "Pretvori obe ravni v jakosti, ju seštej in vsoto pretvori nazaj v decibele.",
        [dat("L_1", L1, "dB"), dat("L_2", L2, "dB")],
        ["L"],
        ["\\dfrac{j}{j_0} = 10^{L/10}", "L = 10\\log\\dfrac{j_1 + j_2}{j_0}\\ \\mathrm{dB}"],
        [`$\\dfrac{j_1}{j_0} = 10^{${tx(L1 / 10)}},\\quad \\dfrac{j_2}{j_0} = 10^{${tx(L2 / 10)}}$`, `$\\dfrac{j_1 + j_2}{j_0} \\approx ${sci(10 ** (L1 / 10) + 10 ** (L2 / 10), 3)}$`, `$L = 10 \\log(${sci(10 ** (L1 / 10) + 10 ** (L2 / 10), 3)})\\ \\mathrm{dB} ${res(L, 1, "dB")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-doppler",
    topics: ["FIZ-SS-3/zvok"],
    gen(level, r) {
      const n = ime(r);
      const S = r.pick([
        { what: "Reševalno vozilo", sound: "sirena" },
        { what: "Policijski avto", sound: "sirena" },
        { what: "Vlak", sound: "piščal" },
        { what: "Gasilsko vozilo", sound: "sirena" },
        { what: "Motorist", sound: "hupa" },
      ]);
      const nu = r.int(30, 120) * 10;
      const cz = K.cz;
      if (level === 1) {
        const v = r.int(10, 40);
        const toward = r.next() < 0.5;
        const nup = toward ? nu / (1 - v / C_ZVOK) : nu / (1 + v / C_ZVOK);
        const k = mestaZa(v / C_ZVOK, 4, (y) => nu / (1 + (toward ? -y : y)), 0);
        return T(
          `${S.what} se s hitrostjo $${v}\\ \\mathrm{m/s}$ ${toward ? "približuje opazovalcu" : "oddaljuje od opazovalca"}, ki stoji ob ${S.what === "Vlak" ? "progi" : "cesti"}. Njegova ${S.sound} oddaja zvok s frekvenco $${nu}\\ \\mathrm{Hz}$. Kolikšno frekvenco sliši opazovalec? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Zaokroži na celo število.`,
          num(nup, "Hz", 0, [M(toward ? nu / (1 + v / C_ZVOK) : nu / (1 - v / C_ZVOK), toward ? "Ko se izvor približuje, sliši opazovalec višjo frekvenco." : "Ko se izvor oddaljuje, sliši opazovalec nižjo frekvenco."), M(toward ? nu * (1 + v / C_ZVOK) : nu * (1 - v / C_ZVOK), "To je formula za gibajočega se opazovalca; tu se giblje izvor.")]),
          "Giblje se izvor, opazovalec miruje. Pri približevanju se valovne dolžine skrajšajo, frekvenca naraste.",
          [dat("\\nu", nu, "Hz"), dat("v", v, "m/s"), cz],
          ["\\nu'"],
          [toward ? "\\nu' = \\dfrac{\\nu}{1 - v/c}" : "\\nu' = \\dfrac{\\nu}{1 + v/c}"],
          [`$\\dfrac{v}{c} = \\dfrac{${v}}{340} \\approx ${tx(v / C_ZVOK, k)}$`, `$\\nu' = \\dfrac{${nu}}{1 ${toward ? "-" : "+"} ${tx(v / C_ZVOK, k)}}\\ \\mathrm{Hz} ${res(nup, 0, "Hz")}$`],
        );
      }
      if (level === 2) {
        const vk = r.int(36, 150);
        const v = vk / 3.6;
        if (r.next() < 0.5) {
          const toward = r.next() < 0.5;
          const nup = toward ? nu / (1 - v / C_ZVOK) : nu / (1 + v / C_ZVOK);
          const k = mestaZa(v, 2, (y) => nu / (1 + (toward ? -y : y) / C_ZVOK), 0);
          return T(
            `${S.what} vozi s hitrostjo $${vk}\\ \\mathrm{km/h}$ in ${toward ? "se približuje križišču" : "se že oddaljuje od križišča"}, kjer stoji ${n}. ${S.sound[0].toUpperCase() + S.sound.slice(1)} oddaja $${nu}\\ \\mathrm{Hz}$. Kolikšno frekvenco sliši ${n}? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Zaokroži na celo število.`,
            num(nup, "Hz", 0, [M(toward ? nu / (1 - vk / C_ZVOK) : nu / (1 + vk / C_ZVOK), "Hitrost pretvori v m/s."), M(toward ? nu / (1 + v / C_ZVOK) : nu / (1 - v / C_ZVOK), "Preveri predznak: pri približevanju je frekvenca višja, pri oddaljevanju nižja.")]),
            "Hitrost izvora pretvori v m/s, nato uporabi Dopplerjevo formulo za gibajoči se izvor.",
            [dat("v", vk, "km/h"), dat("\\nu", nu, "Hz"), cz],
            ["\\nu'"],
            [toward ? "\\nu' = \\dfrac{\\nu}{1 - v/c}" : "\\nu' = \\dfrac{\\nu}{1 + v/c}"],
            [`$v = ${vk}\\ \\mathrm{km/h} ${eq(v, k)} ${qty(tx(v, k), "m/s")}$`, `$\\nu' = \\dfrac{${nu}}{1 ${toward ? "-" : "+"} ${tx(v, k)}/340}\\ \\mathrm{Hz} ${res(nup, 0, "Hz")}$`],
          );
        }
        const toward = r.next() < 0.5;
        const nup = nu * (1 + ((toward ? 1 : -1) * v) / C_ZVOK);
        return T(
          `${n} se pelje z avtom s hitrostjo $${vk}\\ \\mathrm{km/h}$ ${toward ? "proti mirujočemu zvoniku" : "stran od mirujočega zvonika"}, katerega zvon zveni s frekvenco $${nu}\\ \\mathrm{Hz}$. Kolikšno frekvenco sliši ${n}? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Zaokroži na celo število.`,
          num(nup, "Hz", 0, [M(toward ? nu / (1 - v / C_ZVOK) : nu / (1 + v / C_ZVOK), "To je formula za gibajoči se izvor; tu se giblje opazovalec."), M(nu * (1 + ((toward ? 1 : -1) * vk) / C_ZVOK), "Hitrost pretvori v m/s.")]),
          "Giblje se opazovalec, izvor miruje. Opazovalec v sekundi sreča več (ali manj) valov.",
          [dat("v", vk, "km/h"), dat("\\nu", nu, "Hz"), cz],
          ["\\nu'"],
          [toward ? "\\nu' = \\nu\\left(1 + \\dfrac{v}{c}\\right)" : "\\nu' = \\nu\\left(1 - \\dfrac{v}{c}\\right)"],
          [`$v = ${vk}\\ \\mathrm{km/h} ${eq(v, 2)} ${qty(tx(v, 2), "m/s")}$`, `$\\nu' = ${nu} \\cdot \\left(1 ${toward ? "+" : "-"} \\dfrac{${vk}}{3{,}6 \\cdot 340}\\right)\\ \\mathrm{Hz} ${res(nup, 0, "Hz")}$`],
        );
      }
      const kind = r.pick(["hitrost", "razlika", "odboj"]);
      if (kind === "hitrost") {
        const v = r.int(8, 40);
        const n1 = Math.round(nu / (1 - v / C_ZVOK));
        const n2 = Math.round(nu / (1 + v / C_ZVOK));
        const vv = (C_ZVOK * (n1 - n2)) / (n1 + n2);
        return T(
          `Ko se ${S.what.toLowerCase()} približuje, ${n} sliši frekvenco $${n1}\\ \\mathrm{Hz}$, ko se oddaljuje, pa $${n2}\\ \\mathrm{Hz}$. S kolikšno hitrostjo vozi? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Rezultat zapiši v km/h in zaokroži na celo število.`,
          num(vv * 3.6, "km/h", 0, [M(vv, "Rezultat pretvori v km/h."), M(((C_ZVOK * (n1 - n2)) / n1) * 3.6, "Zapiši obe Dopplerjevi enačbi in ju deli – oddane frekvence ne poznaš.")]),
          "Zapiši Dopplerjevo enačbo za približevanje in za oddaljevanje ter ju deli; oddana frekvenca se pokrajša.",
          [dat("\\nu_1", n1, "Hz"), dat("\\nu_2", n2, "Hz"), cz],
          ["v"],
          ["\\nu_1 = \\dfrac{\\nu}{1 - v/c},\\ \\nu_2 = \\dfrac{\\nu}{1 + v/c}", "v = c\\,\\dfrac{\\nu_1 - \\nu_2}{\\nu_1 + \\nu_2}"],
          [`$\\dfrac{\\nu_1}{\\nu_2} = \\dfrac{c + v}{c - v} \\Rightarrow v = c\\,\\dfrac{\\nu_1 - \\nu_2}{\\nu_1 + \\nu_2}$`, `$v = 340 \\cdot \\dfrac{${n1 - n2}}{${n1 + n2}}\\ \\mathrm{m/s} ${res(vv, mestaZa(vv, 2, (y) => y * 3.6, 0), "m/s")}$`, `$v ${res(vv * 3.6, 0, "km/h")}$`],
        );
      }
      if (kind === "razlika") {
        const vk = r.int(50, 150);
        const v = vk / 3.6;
        const dn = nu / (1 - v / C_ZVOK) - nu / (1 + v / C_ZVOK);
        const [n1, n2] = [nu / (1 - v / C_ZVOK), nu / (1 + v / C_ZVOK)];
        const k = 1 + dodatnaMesta((e) => roundHalfUp(n1, 1 + e) - roundHalfUp(n2, 1 + e), dn, 0);
        return T(
          `${S.what} pelje s hitrostjo $${vk}\\ \\mathrm{km/h}$ mimo mirujočega opazovalca; ${S.sound} oddaja $${nu}\\ \\mathrm{Hz}$. Za koliko hertzov se zniža slišana frekvenca, ko vozilo pripelje mimo (iz približevanja v oddaljevanje)? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Zaokroži na celo število.`,
          num(dn, "Hz", 0, [M(nu / (1 - v / C_ZVOK) - nu, "Primerjaj frekvenco pri približevanju s frekvenco pri oddaljevanju, ne z oddano."), M(nu / (1 - vk / C_ZVOK) - nu / (1 + vk / C_ZVOK), "Hitrost pretvori v m/s.")]),
          "Izračunaj slišano frekvenco pri približevanju in pri oddaljevanju ter ju odštej.",
          [dat("v", vk, "km/h"), dat("\\nu", nu, "Hz"), cz],
          ["\\Delta\\nu"],
          ["\\nu_1 = \\dfrac{\\nu}{1 - v/c}", "\\nu_2 = \\dfrac{\\nu}{1 + v/c}"],
          [`$v ${res(v, 2, "m/s")}$`, `$\\nu_1 ${res(n1, k, "Hz")},\\quad \\nu_2 ${res(n2, k, "Hz")}$`, `$\\Delta\\nu = \\nu_1 - \\nu_2 ${res(dn, 0, "Hz")}$`],
        );
      }
      const v = r.dec(2, 15, 1);
      const nb = r.int(20, 80) * 1000;
      const nr = (nb * (C_ZVOK + v)) / (C_ZVOK - v);
      const n1 = nb / (1 - v / C_ZVOK);
      const who = r.pick(["Netopir leti", "Dron z ultrazvočnim senzorjem leti", "Avto s parkirnim senzorjem pelje"]);
      return T(
        `${who} s hitrostjo $${qty(tx(v), "m/s")}$ proti steni in oddaja ultrazvok s frekvenco $${nb / 1000}\\ \\mathrm{kHz}$. Kolikšno frekvenco ima odbiti zvok, ki ga zazna sam? Hitrost zvoka je $340\\ \\mathrm{m/s}$. Rezultat zapiši v Hz in zaokroži na celo število.`,
        num(nr, "Hz", 0, [M(nb / (1 - v / C_ZVOK), "Upoštevaj dva Dopplerjeva pojava: stena »sliši« premaknjeno frekvenco, oddajnik pa se ji kot opazovalec odbitega zvoka še približuje."), M(nb * (1 + v / C_ZVOK), "Upoštevaj oba pojava – najprej se giblje izvor, nato opazovalec.")]),
        "Stena kot mirujoči opazovalec prejme frekvenco gibajočega izvora; odbiti zvok nato prestreže gibajoči se opazovalec.",
        [dat("v", tx(v), "m/s"), dat("\\nu", nb / 1000, "kHz"), cz],
        ["\\nu''"],
        ["\\nu' = \\dfrac{\\nu}{1 - v/c}", "\\nu'' = \\nu'\\left(1 + \\dfrac{v}{c}\\right) = \\nu\\,\\dfrac{c + v}{c - v}"],
        [`$\\nu' = \\dfrac{${nb}}{1 - ${tx(v)}/340}\\ \\mathrm{Hz} ${res(n1, mestaZa(n1, 0, (y) => y * (1 + v / C_ZVOK), 0), "Hz")}$`, `$\\nu'' = \\nu' \\left(1 + \\dfrac{${tx(v)}}{340}\\right) ${res(nr, 0, "Hz")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-lom-svetlobe",
    topics: ["FIZ-SS-3/geometrijska-optika"],
    gen(level, r) {
      const n = ime(r);
      const MED = [
        { name: "voda", gen: "vode", loc: "vodi", acc: "vodo", n: 1.33 },
        { name: "steklo", gen: "stekla", loc: "steklu", acc: "steklo", n: 1.5 },
        { name: "diamant", gen: "diamanta", loc: "diamantu", acc: "diamant", n: 2.42 },
        { name: "led", gen: "ledu", loc: "ledu", acc: "led", n: 1.31 },
        { name: "etanol", gen: "etanola", loc: "etanolu", acc: "etanol", n: 1.36 },
        { name: "akrilno steklo", gen: "akrilnega stekla", loc: "akrilnem steklu", acc: "akrilno steklo", n: 1.49 },
      ];
      const Md = r.pick(MED);
      const nt = tx(Md.n);
      if (level === 1) {
        const kind = r.pick(["hitrost", "lom", "odboj"]);
        if (kind === "hitrost") {
          const v = C / Md.n / 1000;
          return T(
            `Kolikšna je hitrost svetlobe v ${Md.loc}, ki ima lomni količnik $${nt}$? ($c = 3{,}00 \\cdot 10^8\\ \\mathrm{m/s}$) Rezultat zapiši v km/s in zaokroži na celo število.`,
            num(v, "km/s", 0, [M((C * Md.n) / 1000, "Lomni količnik je $n = c/v$, zato je $v = c/n$ – deli, ne množi."), M(v * 1000, "Rezultat pretvori v km/s.")]),
            "Lomni količnik pove, kolikokrat je hitrost svetlobe v snovi manjša kot v vakuumu.",
            [`n = ${nt}`, K.c],
            ["v"],
            ["n = \\dfrac{c}{v}", "v = \\dfrac{c}{n}"],
            [`$v = \\dfrac{3{,}00 \\cdot 10^8}{${nt}}\\ \\mathrm{m/s} ${resPot(v * 1000, 4, (y) => y / 1000, 0, "m/s")}$`, `$v ${res(v, 0, "km/s")}$`],
          );
        }
        if (kind === "odboj") {
          const th = r.int(10, 80);
          const ang = 180 - 2 * th;
          return T(
            `Svetlobni žarek pada na ravno zrcalo tako, da s ploskvijo zrcala oklepa kot $${th}^\\circ$. Kolikšen kot oklepata vpadni in odbiti žarek?`,
            num(ang, "°", null, [M(2 * th, "Vpadni kot se meri od vpadne pravokotnice, ne od ploskve zrcala."), M(90 - th, "To je vpadni kot; kot med žarkoma je dvakratni vpadni kot.")], { tolerance: 1e-9 }),
            "Najprej izračunaj vpadni kot (merjen od vpadne pravokotnice). Odbojni kot je enak vpadnemu.",
            [`\\theta = ${th}^\\circ\\ \\text{(od ploskve)}`],
            ["\\varphi"],
            ["\\alpha = 90^\\circ - \\theta", "\\alpha' = \\alpha", "\\varphi = 2\\alpha"],
            [`$\\alpha = 90^\\circ - ${th}^\\circ = ${90 - th}^\\circ$`, `$\\varphi = \\alpha + \\alpha' = 2 \\cdot ${90 - th}^\\circ = ${ang}^\\circ$`],
          );
        }
        const a = r.int(15, 75);
        const b = todeg(Math.asin(Math.sin(rad(a)) / Md.n));
        return T(
          `Žarek svetlobe prehaja iz zraka v ${Md.acc} ($n = ${nt}$) pod vpadnim kotom $${a}^\\circ$. Kolikšen je lomni kot? Zaokroži na eno decimalko.`,
          num(b, "°", 1, [M(a / Md.n, "Lomni zakon velja za sinuse kotov, ne za kote same."), M(a, "Ob prehodu v optično gostejšo snov se žarek lomi proti vpadni pravokotnici.")]),
          "Uporabi lomni zakon; za zrak vzemi $n = 1$.",
          [`n_1 = 1`, `n_2 = ${nt}`, `\\alpha = ${a}^\\circ`],
          ["\\beta"],
          ["n_1 \\sin\\alpha = n_2 \\sin\\beta"],
          [`$\\sin\\beta = \\dfrac{\\sin ${a}^\\circ}{${nt}} \\approx ${tx(Math.sin(rad(a)) / Md.n, mestaZa(Math.sin(rad(a)) / Md.n, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\beta ${resd(b, 1)}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const pairs = [
            [MED[0], MED[1]],
            [MED[0], MED[2]],
            [MED[4], MED[1]],
            [MED[3], MED[5]],
          ];
          const [A, B] = r.pick(pairs);
          const a = r.int(15, 70);
          const b = todeg(Math.asin((A.n * Math.sin(rad(a))) / B.n));
          const sb = (A.n * Math.sin(rad(a))) / B.n;
          return T(
            `Žarek prehaja iz ${A.gen} ($n_1 = ${tx(A.n)}$) v ${B.acc} ($n_2 = ${tx(B.n)}$). Vpadni kot je $${a}^\\circ$. Kolikšen je lomni kot? Zaokroži na eno decimalko.`,
            num(b, "°", 1, [M(todeg(Math.asin(Math.sin(rad(a)) / B.n)), "Prva snov ni zrak – upoštevaj njen lomni količnik."), M((a * A.n) / B.n, "Lomni zakon velja za sinuse kotov.")]),
            "Uporabi lomni zakon z lomnima količnikoma obeh snovi.",
            [`n_1 = ${tx(A.n)}`, `n_2 = ${tx(B.n)}`, `\\alpha = ${a}^\\circ`],
            ["\\beta"],
            ["n_1 \\sin\\alpha = n_2 \\sin\\beta"],
            [`$\\sin\\beta = \\dfrac{n_1 \\sin\\alpha}{n_2} = \\dfrac{${tx(A.n)} \\cdot \\sin ${a}^\\circ}{${tx(B.n)}} \\approx ${tx(sb, mestaZa(sb, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\beta ${resd(b, 1)}$`],
          );
        }
        const toWater = r.next() < 0.3 && Md.n > 1.4;
        const n2 = toWater ? 1.33 : 1;
        const am = todeg(Math.asin(n2 / Md.n));
        const ctx = r.pick([`Svetloba v ${Md.loc} ($n = ${nt}$) pada na mejo`, `Svetlobni žarek v ${Md.loc} ($n = ${nt}$) pada na mejo`]);
        return T(
          `${ctx} ${toWater ? "z vodo ($n = 1{,}33$)" : "z zrakom"}. Pri kolikšnem najmanjšem vpadnem kotu pride do popolnega odboja? Zaokroži na eno decimalko.`,
          num(am, "°", 1, [M(todeg(Math.acos(n2 / Md.n)), "Pri mejnem kotu je lomni kot $90^\\circ$: $n_1 \\sin\\alpha_m = n_2$ – uporabi sinus."), M(90 - am, "Kot se meri od vpadne pravokotnice.")]),
          "Pri mejnem kotu je lomni kot $90^\\circ$. Popolni odboj je mogoč le pri prehodu v optično redkejšo snov.",
          [`n_1 = ${nt}`, `n_2 = ${toWater ? "1{,}33" : "1"}`],
          ["\\alpha_m"],
          ["n_1 \\sin\\alpha_m = n_2 \\sin 90^\\circ", "\\sin\\alpha_m = \\dfrac{n_2}{n_1}"],
          [`$\\sin\\alpha_m = \\dfrac{${toWater ? "1{,}33" : "1"}}{${nt}} \\approx ${tx(n2 / Md.n, mestaZa(n2 / Md.n, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\alpha_m ${resd(am, 1)}$`],
        );
      }
      if (r.next() < 0.5) {
        const a = r.int(30, 70);
        const nn = r.dec(1.3, 1.9, 2);
        const b = roundHalfUp(todeg(Math.asin(Math.sin(rad(a)) / nn)), 1);
        const nx = Math.sin(rad(a)) / Math.sin(rad(b));
        const am = todeg(Math.asin(1 / nx));
        const ks = mestaZa(1 / nx, 4, (y) => todeg(Math.asin(y)), 1), kn = mestaZa(nx, 4, (y) => 1 / y, ks);
        return T(
          `${n} pri vaji posveti z laserjem iz zraka na ploščico neznane prozorne snovi. Pri vpadnem kotu $${a}^\\circ$ izmeri lomni kot $${deg(b, 1)}$. Kolikšen je mejni kot za popolni odboj na meji te snovi z zrakom? Zaokroži na eno decimalko.`,
          num(am, "°", 1, [M(b, "Mejni kot ni enak izmerjenemu lomnemu kotu; najprej izračunaj lomni količnik."), M(todeg(Math.acos(1 / nx)), "Pri mejnem kotu velja $\\sin\\alpha_m = 1/n$ – uporabi sinus, ne kosinusa.")]),
          "Iz izmerjenih kotov izračunaj lomni količnik snovi, nato mejni kot.",
          [`\\alpha = ${a}^\\circ`, `\\beta = ${deg(b, 1)}`],
          ["\\alpha_m"],
          ["n = \\dfrac{\\sin\\alpha}{\\sin\\beta}", "\\sin\\alpha_m = \\dfrac{1}{n}"],
          [`$n = \\dfrac{\\sin ${a}^\\circ}{\\sin ${deg(b, 1)}} \\approx ${tx(nx, kn)}$`, `$\\sin\\alpha_m = \\dfrac{1}{${tx(nx, kn)}} \\approx ${tx(1 / nx, ks)}$`, `$\\alpha_m ${resd(am, 1)}$`],
        );
      }
      const h = r.dec(0.5, 4, 1);
      const am = Math.asin(1 / 1.33);
      const R = h * Math.tan(am);
      const k = mestaZa(todeg(am), 2, (y) => h * Math.tan(rad(y)), 2);
      const what = r.pick(["Na dnu bazena", "Na dnu ribnika", "Na dnu akvarija"]);
      return T(
        `${what}, $${qty(tx(h), "m")}$ pod gladino, je majhna svetilka. Kolikšen je polmer svetlega kroga na gladini, skozi katerega svetloba izstopa v zrak? Lomni količnik vode je $1{,}33$. Zaokroži na dve decimalki.`,
        num(R, "m", 2, [M(h * Math.sin(am), "Polmer kroga je $h \\tan\\alpha_m$, ne $h \\sin\\alpha_m$."), M(h / Math.tan(am), "Polmer kroga je nasprotna kateta mejnemu kotu: $r = h\\tan\\alpha_m$."), M(h, "Žarki izstopajo le do mejnega kota; izračunaj ga.")]),
        "Na robu svetlega kroga žarki padajo na gladino pod mejnim kotom. Nariši trikotnik z globino in polmerom kroga.",
        [dat("h", tx(h), "m"), "n = 1{,}33"],
        ["r"],
        ["\\sin\\alpha_m = \\dfrac{1}{n}", "r = h \\tan\\alpha_m"],
        [`$\\sin\\alpha_m = \\dfrac{1}{1{,}33} \\Rightarrow \\alpha_m ${resd(todeg(am), k)}$`, `$r = h\\tan\\alpha_m = ${tx(h)} \\cdot \\tan ${deg(todeg(am), k)}\\ \\mathrm{m} ${res(R, 2, "m")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-lece",
    topics: ["FIZ-SS-3/geometrijska-optika"],
    gen(level, r) {
      const n = ime(r);
      const lens = "\\dfrac{1}{f} = \\dfrac{1}{a} + \\dfrac{1}{b}";
      if (level === 1) {
        if (r.next() < 0.65) {
          const f = r.int(5, 30);
          const a = r.int(f + 2, 4 * f);
          const b = (a * f) / (a - f);
          return T(
            `Predmet stoji $${a}\\ \\mathrm{cm}$ pred zbiralno lečo z goriščno razdaljo $${f}\\ \\mathrm{cm}$. Kako daleč za lečo nastane slika? Zaokroži na eno decimalko.`,
            num(b, "cm", 1, [M((a * f) / (a + f), "Iz enačbe leče: $\\frac{1}{b} = \\frac{1}{f} - \\frac{1}{a}$ – odštej, ne seštej."), M(a - f, "Razdalje se ne odštevajo; odštevajo se njihove obratne vrednosti.")]),
            "Uporabi enačbo leče in izrazi $\\dfrac{1}{b}$.",
            [dat("a", a, "cm"), dat("f", f, "cm")],
            ["b"],
            [lens],
            [`$\\dfrac{1}{b} = \\dfrac{1}{${f}} - \\dfrac{1}{${a}} = \\dfrac{${a - f}}{${a * f}}\\ \\mathrm{cm^{-1}}$`, `$b = \\dfrac{${a * f}}{${a - f}}\\ \\mathrm{cm} ${res(b, 1, "cm")}$`],
          );
        }
        const fcm = r.pick([10, 12.5, 20, 25, 40, 50, 80, 100, 200]);
        const conv = r.next() < 0.6;
        const D = (conv ? 1 : -1) * (100 / fcm);
        return T(
          `Leča očal je ${conv ? "zbiralna" : "razpršilna"} z goriščno razdaljo $${tx(fcm)}\\ \\mathrm{cm}$. Kolikšna je njena lomnost v dioptrijah? (Razpršilna leča ima negativno lomnost.)`,
          num(D, "dpt", null, [M((conv ? 1 : -1) / fcm, "Goriščno razdaljo pretvori v metre."), M(-D, "Zbiralna leča ima pozitivno, razpršilna negativno lomnost.")], { tolerance: 1e-9, unitAlternatives: ["D", "1/m", "m-1", "dioptrij"] }),
          "Lomnost je obratna vrednost goriščne razdalje v metrih.",
          [`|f| = ${qty(tx(fcm), "cm")}`, `\\text{leča} = \\text{${conv ? "zbiralna" : "razpršilna"}}`],
          ["\\omega"],
          ["\\omega = \\dfrac{1}{f}\\ (f\\ \\text{v m})"],
          [`$f = ${conv ? "" : "-"}${qty(tx(fcm / 100), "m")}$`, `$\\omega = \\dfrac{1}{f} = ${qty(tx(D), "dpt")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.55) {
          const f = r.int(5, 25);
          const a = r.int(f + 2, 3 * f);
          const y = r.dec(1, 10, 1);
          const b = (a * f) / (a - f);
          const Y = (y * b) / a;
          const obj = r.pick(["Sveča", "Puščica", "Figurica", "Napis na škatli"]);
          return T(
            `${obj} z višino $${qty(tx(y), "cm")}$ je $${a}\\ \\mathrm{cm}$ pred zbiralno lečo z goriščno razdaljo $${f}\\ \\mathrm{cm}$. Kako velika je slika na zaslonu? Zaokroži na eno decimalko.`,
            num(Y, "cm", 1, [M((y * a) / b, "Povečava je $b/a$, ne $a/b$."), M(y, "Povečava ni 1 – najprej izračunaj, kje nastane slika.")]),
            "Najprej z enačbo leče izračunaj oddaljenost slike, nato povečavo.",
            [dat("y", tx(y), "cm"), dat("a", a, "cm"), dat("f", f, "cm")],
            ["y'"],
            [lens, "\\dfrac{y'}{y} = \\dfrac{b}{a}"],
            [`$b = \\dfrac{a f}{a - f} = \\dfrac{${a} \\cdot ${f}}{${a - f}}\\ \\mathrm{cm} ${res(b, 2, "cm")}$`, `$y' = y \\cdot \\dfrac{b}{a} = y \\cdot \\dfrac{f}{a - f} = ${tx(y)} \\cdot \\dfrac{${f}}{${a - f}}\\ \\mathrm{cm} ${res(Y, 1, "cm")}$`],
          );
        }
        const f = r.int(5, 40);
        const a = r.int(3, 80);
        const b = (a * f) / (a + f);
        return T(
          `Predmet je $${a}\\ \\mathrm{cm}$ pred razpršilno lečo z goriščno razdaljo $${f}\\ \\mathrm{cm}$ (v enačbi leče $f = -${f}\\ \\mathrm{cm}$). Kako daleč od leče nastane navidezna slika? Zapiši razdaljo (pozitivno število) in zaokroži na eno decimalko.`,
          num(b, "cm", 1, [M(a > f ? (a * f) / (a - f) : NaN, "Razpršilna leča ima negativno goriščno razdaljo."), M(Math.abs(a - f), "Odštevajo se obratne vrednosti razdalj, ne razdalje.")]),
          "Vstavi $f$ z negativnim predznakom; dobljeni $b$ je negativen, kar pomeni navidezno sliko na strani predmeta.",
          [dat("a", a, "cm"), dat("f", `-${f}`, "cm")],
          ["|b|"],
          [lens],
          [`$\\dfrac{1}{b} = \\dfrac{1}{f} - \\dfrac{1}{a} = -\\dfrac{1}{${f}} - \\dfrac{1}{${a}} = -\\dfrac{${a + f}}{${a * f}}\\ \\mathrm{cm^{-1}}$`, `$b = -\\dfrac{${a * f}}{${a + f}}\\ \\mathrm{cm} ${eq(-b, 1)} ${qty(tx(-b, 1), "cm")}$`, `Slika je navidezna, $${tx(b, 1)}\\ \\mathrm{cm}$ pred lečo.`],
        );
      }
      if (r.next() < 0.5) {
        const bm = r.dec(2, 8, 1);
        const y = r.int(2, 4) * 12;
        const Y = r.int(8, 30) * 10;
        const m = (Y * 10) / y;
        const a = (bm * 100) / m;
        const f = (a * bm * 100) / (a + bm * 100);
        const B = bm * 100, ka = mestaZa(a, 3, (y) => (y * B) / (y + B), 2), km = mestaZa(m, 3, (y) => B / y, ka);
        const dev = r.pick(["Diaprojektor", "Projektor za prosojnice", "Šolski projektor"]);
        return T(
          `${dev} naj sliko diapozitiva z višino $${y}\\ \\mathrm{mm}$ preslika na platno $${qty(tx(bm), "m")}$ od objektiva, tako da je slika visoka $${Y}\\ \\mathrm{cm}$. Kolikšna mora biti goriščna razdalja objektiva? Zaokroži na dve decimalki.`,
          num(f, "cm", 2, [M(a, "To je oddaljenost diapozitiva od leče; goriščno razdaljo izračunaj z enačbo leče."), M((Y * 10 * bm * 100) / (Y * 10 + y), "Povečava je razmerje velikosti slike in predmeta: $b/a = y'/y$.")]),
          "Iz povečave izračunaj oddaljenost diapozitiva od leče, nato z enačbo leče goriščno razdaljo. Vse dolžine zapiši v cm.",
          [dat("y", y, "mm"), dat("y'", Y, "cm"), dat("b", tx(bm), "m")],
          ["f"],
          ["\\dfrac{y'}{y} = \\dfrac{b}{a}", lens],
          [`$\\dfrac{y'}{y} = \\dfrac{${Y * 10}\\ \\mathrm{mm}}{${y}\\ \\mathrm{mm}} ${res(m, km)}$`, `$a = \\dfrac{b}{${tx(m, km)}} = \\dfrac{${tx(B)}\\ \\mathrm{cm}}{${tx(m, km)}} ${res(a, ka, "cm")}$`, `$f = \\dfrac{a b}{a + b} = \\dfrac{${tx(a, ka)} \\cdot ${tx(B)}}{${tx(a, ka)} + ${tx(B)}}\\ \\mathrm{cm} ${res(f, 2, "cm")}$`],
        );
      }
      const f = r.int(5, 30);
      const Mg = r.int(2, 6);
      const a = (f * (Mg + 1)) / Mg;
      return T(
        `Kam pred zbiralno lečo z goriščno razdaljo $${f}\\ \\mathrm{cm}$ moramo postaviti predmet, da na zaslonu dobimo ${Mg}-krat povečano realno sliko? Zaokroži na dve decimalki.`,
        num(a, "cm", 2, [M(f * (Mg + 1), "To je oddaljenost slike $b$; vprašanje sprašuje po oddaljenosti predmeta."), M(f * Mg, "Iz $b = M a$ in enačbe leče dobiš $a = f(M + 1)/M$.")]),
        `Zapiši $b = ${Mg}a$ in to vstavi v enačbo leče.`,
        [dat("f", f, "cm"), `M = \\dfrac{b}{a} = ${Mg}`],
        ["a"],
        [lens, "b = M a"],
        [`$\\dfrac{1}{f} = \\dfrac{1}{a} + \\dfrac{1}{${Mg}a} = \\dfrac{${Mg + 1}}{${Mg}a}$`, `$a = \\dfrac{${Mg + 1}}{${Mg}} f = \\dfrac{${Mg + 1}}{${Mg}} \\cdot ${qty(f, "cm")} ${res(a, 2, "cm")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-valovna-optika",
    topics: ["FIZ-SS-3/valovna-optika"],
    gen(level, r) {
      const n = ime(r);
      const LAS = [
        { name: "rdeči laser", l: 650 },
        { name: "rdeči He-Ne laser", l: 633 },
        { name: "zeleni laser", l: 532 },
        { name: "modri laser", l: 450 },
        { name: "vijolični laser", l: 405 },
      ];
      const L = r.pick(LAS);
      const grat = "d \\sin\\alpha_N = N\\lambda";
      if (level === 1) {
        if (r.next() < 0.6) {
          const d = r.dec(1, 5, 1);
          const a = todeg(Math.asin((L.l * 1e-3) / d));
          return T(
            `Svetloba, ki jo oddaja ${L.name} ($\\lambda = ${L.l}\\ \\mathrm{nm}$), pada pravokotno na uklonsko mrežico z mrežično konstanto $${qty(tx(d), "\\mathrm{\\mu m}")}$. Pod kolikšnim kotom opazimo ojačitev prvega reda ($N = 1$)? Zaokroži na eno decimalko.`,
            num(a, "°", 1, [M(todeg((L.l * 1e-3) / d), "Kot ni enak razmerju $\\lambda/d$; to je njegov sinus."), M(todeg(Math.atan((L.l * 1e-3) / d)), "Pri uklonski mrežici velja $\\sin\\alpha = \\lambda/d$, ne $\\tan\\alpha$.")]),
            "Za ojačitev prvega reda velja $d\\sin\\alpha = \\lambda$. Obe dolžini zapiši v isti enoti.",
            [dat("\\lambda", L.l, "nm"), dat("d", tx(d), "\\mathrm{\\mu m}"), "N = 1"],
            ["\\alpha_1"],
            [grat],
            [`$\\sin\\alpha_1 = \\dfrac{\\lambda}{d} = \\dfrac{${tx(L.l / 1000, 3)}\\ \\mathrm{\\mu m}}{${tx(d)}\\ \\mathrm{\\mu m}} \\approx ${tx((L.l * 1e-3) / d, mestaZa((L.l * 1e-3) / d, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\alpha_1 ${resd(a, 1)}$`],
          );
        }
        const j0 = r.int(10, 200);
        const phi = r.pick([20, 30, 40, 45, 50, 60, 70]);
        const j = j0 * Math.cos(rad(phi)) ** 2;
        const k = mestaZa(j / j0, 4, (y) => j0 * y, 1);
        return T(
          `Linearno polarizirana svetloba z gostoto svetlobnega toka $${j0}\\ \\mathrm{W/m^2}$ pade na polarizator, katerega prepustna smer oklepa s smerjo polarizacije kot $${phi}^\\circ$. Kolikšna je gostota toka prepuščene svetlobe? Zaokroži na eno decimalko.`,
          num(j, "W/m²", 1, [M(j0 * Math.cos(rad(phi)), "Skozi polarizator gre komponenta amplitude $E\\cos\\varphi$; gostota toka je sorazmerna s kvadratom: $\\cos^2\\varphi$."), M(j0 * Math.sin(rad(phi)) ** 2, "Kot se meri od prepustne smeri, zato uporabi $\\cos^2\\varphi$.")]),
          "Polarizator prepusti komponento električnega polja v prepustni smeri; gostota toka je sorazmerna s kvadratom amplitude (Malusov zakon).",
          [dat("j_0", j0, "W/m^2"), `\\varphi = ${phi}^\\circ`],
          ["j"],
          ["j = j_0 \\cos^2\\varphi"],
          [`$\\cos^2 ${phi}^\\circ \\approx ${tx(j / j0, k)}$`, `$j = ${j0} \\cdot ${tx(j / j0, k)}\\ \\mathrm{W/m^2} ${res(j, 1, "W/m^2")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["crte", "reze", "dva"]);
        if (kind === "crte") {
          const lines = r.pick([100, 200, 300, 500, 600, 800]);
          const d = 1e6 / lines; // nm
          const Nmax = Math.floor(d / L.l);
          const N = r.int(1, Math.min(3, Nmax));
          const a = todeg(Math.asin((N * L.l) / d));
          const ks = mestaZa((N * L.l) / d, 4, (y) => todeg(Math.asin(y)), 1), kd = mestaZa(d, 0, (y) => (N * L.l) / y, ks);
          return T(
            `Uklonska mrežica ima $${lines}$ rež na milimeter. Nanjo pravokotno posvetimo z laserjem z valovno dolžino $${L.l}\\ \\mathrm{nm}$. Pod kolikšnim kotom opazimo ojačitev ${N}. reda? Zaokroži na eno decimalko.`,
            num(a, "°", 1, [M(N > 1 ? todeg(Math.asin(L.l / d)) : NaN, `To je kot prvega reda; za ${N}. red pomnoži valovno dolžino z ${N}.`), M(todeg(Math.atan((N * L.l) / d)), "Pri mrežici velja $\\sin\\alpha_N = N\\lambda/d$.")]),
            "Mrežična konstanta je razdalja med sosednjima režama: $d = 1\\ \\mathrm{mm}/\\text{število rež}$.",
            [`\\text{gostota rež} = ${lines}\\ \\text{rež/mm}`, dat("\\lambda", L.l, "nm"), `N = ${N}`],
            ["\\alpha_N"],
            ["d = \\dfrac{1\\ \\mathrm{mm}}{" + lines + "}", grat],
            [`$d = \\dfrac{1\\ \\mathrm{mm}}{${lines}} ${res(d / 1000, 3 + kd, "\\mathrm{\\mu m}")} = ${qty(tx(d, kd), "nm")}$`, `$\\sin\\alpha_${N} = \\dfrac{${N} \\cdot ${L.l}}{${tx(d, kd)}} \\approx ${tx((N * L.l) / d, ks)}$`, `$\\alpha_${N} ${resd(a, 1)}$`],
          );
        }
        if (kind === "reze") {
          const dmm = r.pick([0.1, 0.15, 0.2, 0.25, 0.3, 0.5]);
          const Lz = r.dec(1, 5, 1);
          const dx = ((L.l * 1e-9 * Lz) / (dmm * 1e-3)) * 1000;
          return T(
            `Pri Youngovem poskusu je razdalja med režama $${qty(tx(dmm), "mm")}$, zaslon je $${qty(tx(Lz), "m")}$ daleč. Uporabimo ${L.name} z valovno dolžino $${L.l}\\ \\mathrm{nm}$. Kolikšna je razdalja med sosednjima svetlima progama na zaslonu? Zaokroži na dve decimalki.`,
            num(dx, "mm", 2, [M((L.l * 1e-9 * dmm * 1e-3) / Lz * 1000, "Razdalja med progama je $\\lambda L / d$."), M(dx / 1000, "Rezultat zapiši v milimetrih.")]),
            "Pri majhnih kotih je razdalja med sosednjima progama $\\Delta x = \\lambda L / d$. Vse dolžine pretvori v metre.",
            [dat("d", tx(dmm), "mm"), dat("L", tx(Lz), "m"), dat("\\lambda", L.l, "nm")],
            ["\\Delta x"],
            ["\\Delta x = \\dfrac{\\lambda L}{d}"],
            [`$\\Delta x = \\dfrac{${L.l} \\cdot 10^{-9} \\cdot ${tx(Lz)}}{${tx(dmm)} \\cdot 10^{-3}}\\ \\mathrm{m} ${res(dx / 1000, mestaZa(dx / 1000, 6, (y) => y * 1000, 2), "m")}$`, `$\\Delta x ${res(dx, 2, "mm")}$`],
          );
        }
        const j0 = r.int(20, 400);
        const phi = r.pick([20, 30, 40, 45, 50, 60, 70]);
        const j = (j0 / 2) * Math.cos(rad(phi)) ** 2;
        return T(
          `Nepolarizirana svetloba z gostoto svetlobnega toka $${j0}\\ \\mathrm{W/m^2}$ gre skozi dva polarizatorja, katerih prepustni smeri oklepata kot $${phi}^\\circ$. Kolikšna je gostota toka za drugim polarizatorjem? Zaokroži na eno decimalko.`,
          num(j, "W/m²", 1, [M(j0 * Math.cos(rad(phi)) ** 2, "Prvi polarizator prepusti le polovico nepolarizirane svetlobe."), M((j0 / 2) * Math.cos(rad(phi)), "Za drugi polarizator velja $j = j_1\\cos^2\\varphi$ – kosinus kvadriraj.")]),
          "Prvi polarizator nepolarizirano svetlobo polarizira in prepusti polovico. Za drugi uporabi Malusov zakon.",
          [dat("j_0", j0, "W/m^2"), `\\varphi = ${phi}^\\circ`],
          ["j_2"],
          ["j_1 = \\dfrac{j_0}{2}", "j_2 = j_1 \\cos^2\\varphi"],
          [`$j_1 = \\dfrac{${j0}}{2}\\ \\mathrm{W/m^2} = ${qty(tx(j0 / 2), "W/m^2")}$`, `$j_2 = ${tx(j0 / 2)} \\cdot \\cos^2 ${phi}^\\circ\\ \\mathrm{W/m^2} ${res(j, 1, "W/m^2")}$`],
        );
      }
      const kind = r.pick(["nmax", "lambda", "proge"]);
      if (kind === "nmax") {
        const lines = r.pick([100, 150, 200, 250, 300, 400, 500, 600]);
        const d = 1e6 / lines;
        const Nm = Math.floor(d / L.l);
        return T(
          `Uklonska mrežica ima $${lines}$ rež na milimeter, nanjo pravokotno pada svetloba z valovno dolžino $${L.l}\\ \\mathrm{nm}$. Koliko je največji red ojačitve, ki ga še lahko opazimo na eni strani?`,
          num(Nm, "", null, [M(Math.round(d / L.l) !== Nm ? Math.round(d / L.l) : NaN, "Red mora biti celo število, za katerega je $\\sin\\alpha \\le 1$ – zaokroži navzdol."), M(2 * Nm + 1, "To je skupno število vseh vidnih ojačitev na obeh straneh (z ničtim redom); sprašujemo po največjem redu.")], { tolerance: 1e-9 }),
          "Kot ojačitve ne more preseči $90^\\circ$, torej $\\sin\\alpha_N \\le 1$.",
          [`\\text{gostota rež} = ${lines}\\ \\text{rež/mm}`, dat("\\lambda", L.l, "nm")],
          ["N_{max}"],
          [grat, "\\sin\\alpha_N \\le 1 \\Rightarrow N \\le \\dfrac{d}{\\lambda}"],
          [`$d = \\dfrac{1\\ \\mathrm{mm}}{${lines}} ${res(d, 0, "nm")}$`, `$\\dfrac{d}{\\lambda} = \\dfrac{${tx(d, 0)}}{${L.l}} \\approx ${tx(d / L.l, 2)}$`, `Največji celoštevilski red: $N_{max} = ${Nm}$`],
        );
      }
      if (kind === "lambda") {
        const lines = r.pick([300, 400, 500, 600]);
        const d = 1e6 / lines;
        const lam = r.int(420, 680);
        const Lz = r.dec(0.5, 2, 2);
        const a = Math.asin(lam / d);
        const x = roundHalfUp(Lz * Math.tan(a) * 100, 1);
        const lr = d * Math.sin(Math.atan(x / 100 / Lz));
        const kot = todeg(Math.atan(x / 100 / Lz)), k = dodatnaMesta((e) => [d, roundHalfUp(d, e)].map((y) => y * Math.sin(rad(roundHalfUp(kot, 2 + e)))), lr, 0);
        return T(
          `${n} posveti z laserjem na mrežico s $${lines}$ režami na milimeter. Na zaslonu $${qty(tx(Lz), "m")}$ za mrežico je svetla pega prvega reda $${qty(tx(x, 1), "cm")}$ od osrednje pege. Kolikšna je valovna dolžina svetlobe? Zaokroži na celo število.`,
          num(lr, "nm", 0, [M((d * (x / 100)) / Lz, "Kot je velik, zato $\\sin\\alpha \\ne \\tan\\alpha$: kot najprej izračunaj iz $\\tan\\alpha = x/L$."), M(d * Math.sin(Math.atan(x / Lz)), "Odmik in razdaljo do zaslona zapiši v isti enoti.")]),
          "Iz odmika pege in razdalje do zaslona izračunaj kot, nato iz enačbe mrežice valovno dolžino.",
          [`\\text{gostota rež} = ${lines}\\ \\text{rež/mm}`, dat("L", tx(Lz), "m"), dat("x", tx(x, 1), "cm")],
          ["\\lambda"],
          ["\\tan\\alpha = \\dfrac{x}{L}", "\\lambda = d \\sin\\alpha"],
          [`$d = \\dfrac{1\\ \\mathrm{mm}}{${lines}} ${res(d, k, "nm")}$`, `$\\tan\\alpha = \\dfrac{${tx(x / 100, 3)}}{${tx(Lz)}} \\Rightarrow \\alpha ${resd(kot, 2 + k)}$`, `$\\lambda = d\\sin\\alpha = ${tx(d, k)} \\cdot \\sin ${deg(kot, 2 + k)}\\ \\mathrm{nm} ${res(lr, 0, "nm")}$`],
        );
      }
      const dmm = r.pick([0.2, 0.25, 0.3, 0.4, 0.5]);
      const Lz = r.dec(1, 4, 1);
      const k = r.int(3, 8);
      const lam = r.int(420, 680);
      const X = roundHalfUp(((k - 1) * lam * 1e-9 * Lz) / (dmm * 1e-3) * 1000, 1);
      const lr = ((X / 1000) * (dmm * 1e-3)) / ((k - 1) * Lz) * 1e9;
      const dX = X / (k - 1);
      const izX = (y) => (dmm * y * 1000) / Lz, dd = mestaZa(dX, 3, izX, 0);
      const dxTex = vRacun(dX, dd, izX, 0, tx(dX, dd), `\\frac{${tx(X, 1)}}{${k - 1}}`);
      return T(
        `Pri Youngovem poskusu (razdalja med režama $${qty(tx(dmm), "mm")}$, zaslon $${qty(tx(Lz), "m")}$ daleč) ${n} izmeri, da je razdalja med 1. in ${k}. svetlo progo $${qty(tx(X, 1), "mm")}$. Kolikšna je valovna dolžina svetlobe? Zaokroži na celo število.`,
        num(lr, "nm", 0, [M(((X / 1000) * (dmm * 1e-3)) / (k * Lz) * 1e9, `Med 1. in ${k}. progo ${verbOf(k - 1, "je", "sta", "so")} ${nOf(k - 1, "razmik", "razmika", "razmiki", "razmikov")}, ne ${k}.`), M(((X / 1000) * (dmm * 1e-3)) / Lz * 1e9, "Izmerjeno razdaljo najprej deli s številom razmikov med progami.")]),
        `Med 1. in ${k}. progo ${verbOf(k - 1, "je", "sta", "so")} ${nOf(k - 1, "enak razmik", "enaka razmika", "enaki razmiki", "enakih razmikov")}. Najprej izračunaj en razmik.`,
        [dat("d", tx(dmm), "mm"), dat("L", tx(Lz), "m"), dat("x", tx(X, 1), "mm"), `k = ${k}`],
        ["\\lambda"],
        ["\\Delta x = \\dfrac{x}{k - 1}", "\\lambda = \\dfrac{d\\,\\Delta x}{L}"],
        [`$\\Delta x = \\dfrac{${tx(X, 1)}}{${k - 1}}\\ \\mathrm{mm} ${res(dX, dd, "mm")}$`, `$\\lambda = \\dfrac{d\\,\\Delta x}{L} = \\dfrac{${tx(dmm)} \\cdot 10^{-3} \\cdot ${dxTex} \\cdot 10^{-3}}{${tx(Lz)}}\\ \\mathrm{m} ${res(lr, 0, "nm")}$`],
      );
    },
  },
  // ---------------- 4. letnik ----------------
  {
    id: "dod-fiz-ss-fotoefekt",
    topics: ["FIZ-SS-4/fotoefekt-in-foton", "FIZ-SS-4/mesane-maturitetne-naloge"],
    gen(level, r) {
      const n = ime(r);
      const cs = "($h = 6{,}63 \\cdot 10^{-34}\\ \\mathrm{Js}$, $c = 3{,}00 \\cdot 10^8\\ \\mathrm{m/s}$, $e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$)";
      const gi = [K.h, K.c, K.e0];
      const Ef = (lnm) => (H * C) / (lnm * 1e-9) / E0; // eV
      const MET = [
        { name: "cezija", A: 2.14 },
        { name: "kalija", A: 2.3 },
        { name: "natrija", A: 2.28 },
        { name: "litija", A: 2.9 },
        { name: "kalcija", A: 2.87 },
        { name: "cinka", A: 4.33 },
        { name: "barija", A: 2.52 },
      ];
      if (level === 1) {
        if (r.next() < 0.6) {
          const l = r.int(200, 750);
          const E = Ef(l);
          const Ej = sci(E * E0, mestaPot(E * E0, 3, (y) => y / E0, 2));
          const what = l < 400 ? "ultravijolične svetlobe" : l < 450 ? "vijolične svetlobe" : l < 500 ? "modre svetlobe" : l < 570 ? "zelene svetlobe" : l < 600 ? "rumene svetlobe" : l < 700 ? "rdeče svetlobe" : "temno rdeče svetlobe";
          return T(
            `Kolikšna je energija fotona ${what} z valovno dolžino $${l}\\ \\mathrm{nm}$? ${cs} Rezultat zapiši v eV in zaokroži na dve decimalki.`,
            num(E, "eV", 2, [M((H * C) / (l * 1e-9) * 1e19, "Energijo v joulih pretvori v eV tako, da deliš z $e_0$."), M((H * l * 1e-9) / C / E0, "Energija fotona je $hc/\\lambda$.")]),
            "Energija fotona je $W_f = h\\nu = \\dfrac{hc}{\\lambda}$; $1\\ \\mathrm{eV} = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{J}$.",
            [dat("\\lambda", l, "nm"), ...gi],
            ["W_f"],
            ["W_f = \\dfrac{h c}{\\lambda}"],
            [`$W_f = \\dfrac{6{,}63 \\cdot 10^{-34} \\cdot 3{,}00 \\cdot 10^8}{${l} \\cdot 10^{-9}}\\ \\mathrm{J} \\approx ${qty(Ej, "J")}$`, `$W_f = \\dfrac{${Ej}}{1{,}60 \\cdot 10^{-19}}\\ \\mathrm{eV} ${res(E, 2, "eV")}$`],
          );
        }
        const nu = r.dec(4, 15, 1);
        const E = (H * nu * 1e14) / E0;
        return T(
          `Kolikšna je energija fotona s frekvenco $${tx(nu)} \\cdot 10^{14}\\ \\mathrm{Hz}$? ($h = 6{,}63 \\cdot 10^{-34}\\ \\mathrm{Js}$, $e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$) Rezultat zapiši v eV in zaokroži na dve decimalki.`,
          num(E, "eV", 2, [M((H * nu * 1e14) * 1e19, "Joule pretvori v eV z deljenjem z $e_0$.")]),
          "Energija fotona je zmnožek Planckove konstante in frekvence.",
          [`\\nu = ${tx(nu)} \\cdot 10^{14}\\ \\mathrm{Hz}`, K.h, K.e0],
          ["W_f"],
          ["W_f = h\\nu"],
          [`$W_f = 6{,}63 \\cdot 10^{-34} \\cdot ${tx(nu)} \\cdot 10^{14}\\ \\mathrm{J} \\approx ${qty(sci(E * E0, mestaPot(E * E0, 3, (y) => y / E0, 2)), "J")}$`, `$W_f ${res(E, 2, "eV")}$`],
        );
      }
      const Mt = r.pick(MET);
      if (level === 2) {
        const kind = r.pick(["wk", "meja", "zaporna"]);
        if (kind === "meja") {
          const l0 = (H * C) / (Mt.A * E0) * 1e9;
          return T(
            `Izstopno delo ${Mt.name} je $${tx(Mt.A)}\\ \\mathrm{eV}$. Kolikšna je največja valovna dolžina svetlobe, ki še izbija elektrone iz njegove površine? ${cs} Zaokroži na celo število.`,
            num(l0, "nm", 0, [M((H * C) / Mt.A * 1e9, "Izstopno delo pretvori v joule ($1\\ \\mathrm{eV} = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{J}$)."), M(((Mt.A * E0) / (H * C)) * 1e-9, "Iz $A_i = hc/\\lambda_0$ izrazi $\\lambda_0 = hc/A_i$.")]),
            "Na meji ima foton ravno toliko energije, kot je izstopno delo.",
            [dat("A_i", tx(Mt.A), "eV"), ...gi],
            ["\\lambda_0"],
            ["\\dfrac{hc}{\\lambda_0} = A_i"],
            [`$A_i = ${tx(Mt.A)} \\cdot 1{,}60 \\cdot 10^{-19}\\ \\mathrm{J} ${res(Mt.A * E0 * 1e19, 3, "")} \\cdot 10^{-19}\\ \\mathrm{J}$`, `$\\lambda_0 = \\dfrac{hc}{A_i} \\approx ${qty(sci(l0 * 1e-9, mestaPot(l0 * 1e-9, 3, (y) => y * 1e9, 0)), "m")} ${res(l0, 0, "nm")}$`],
          );
        }
        const lmax = (H * C) / (Mt.A * E0) * 1e9;
        const l = r.int(150, Math.floor(lmax) - 20);
        const Wk = Ef(l) - Mt.A;
        const k = mestaZa(Ef(l), 3, (y) => y - Mt.A, 2);
        if (kind === "zaporna") {
          return T(
            `Fotocelico s katodo iz ${Mt.name} (izstopno delo $${tx(Mt.A)}\\ \\mathrm{eV}$) osvetlimo s svetlobo z valovno dolžino $${l}\\ \\mathrm{nm}$. Kolikšna je zaporna napetost, pri kateri fototok preneha? ${cs} Zaokroži na dve decimalki.`,
            num(Wk, "V", 2, [M(Ef(l), "Od energije fotona odštej izstopno delo."), M(Ef(l) + Mt.A, "Izstopno delo odštej, ne prištej.")]),
            "Zaporna napetost ustavi najhitrejše elektrone: $e_0 U_z = W_{k,max}$.",
            [dat("\\lambda", l, "nm"), dat("A_i", tx(Mt.A), "eV"), ...gi],
            ["U_z"],
            ["W_{k,max} = \\dfrac{hc}{\\lambda} - A_i", "e_0 U_z = W_{k,max}"],
            [`$W_f = \\dfrac{hc}{\\lambda} ${res(Ef(l), k, "eV")}$`, `$W_{k,max} = ${tx(Ef(l), k)} - ${tx(Mt.A)}\\ \\mathrm{eV} ${res(Wk, k, "eV")}$`, `$U_z = \\dfrac{W_{k,max}}{e_0} ${res(Wk, 2, "V")}$`],
          );
        }
        return T(
          `Na površino ${Mt.name} (izstopno delo $${tx(Mt.A)}\\ \\mathrm{eV}$) pada svetloba z valovno dolžino $${l}\\ \\mathrm{nm}$. Kolikšna je največja kinetična energija izbitih elektronov? ${cs} Rezultat zapiši v eV in zaokroži na dve decimalki.`,
          num(Wk, "eV", 2, [M(Ef(l), "To je energija fotona; odštej še izstopno delo."), M(Ef(l) + Mt.A, "Izstopno delo odštej, ne prištej.")]),
          "Energija fotona se porabi za izstopno delo, preostanek je kinetična energija elektrona.",
          [dat("\\lambda", l, "nm"), dat("A_i", tx(Mt.A), "eV"), ...gi],
          ["W_{k,max}"],
          ["W_{k,max} = \\dfrac{hc}{\\lambda} - A_i"],
          [`$W_f = \\dfrac{hc}{\\lambda} ${res(Ef(l), k, "eV")}$`, `$W_{k,max} = ${tx(Ef(l), k)} - ${tx(Mt.A)}\\ \\mathrm{eV} ${res(Wk, 2, "eV")}$`],
        );
      }
      const kind = r.pick(["hitrost", "fotoni", "izstopno"]);
      if (kind === "hitrost") {
        const lmax = (H * C) / (Mt.A * E0) * 1e9;
        const l = r.int(150, Math.floor(lmax) - 20);
        const Wk = Ef(l) - Mt.A;
        const v = Math.sqrt((2 * Wk * E0) / ME) / 1000;
        const ev = Math.floor(Math.log10(v * 1000)), kv = mestaPot(v * 1000, 3, (y) => y / 1000, 0); // izpisani računi se morajo iziti po vrsti: eV → J → m/s → km/s
        const kJ = Math.max(...[[ev, kv], [3, 0]].map(([n, d]) => mestaPot(Wk * E0, 3, (y) => Math.sqrt((2 * y) / ME) / 10 ** n, d))), kW = mestaZa(Wk, 3, (y) => (y * E0) / 10 ** Math.floor(Math.log10(Wk * E0)), kJ);
        return T(
          `Iz ${Mt.name} (izstopno delo $${tx(Mt.A)}\\ \\mathrm{eV}$) svetloba z valovno dolžino $${l}\\ \\mathrm{nm}$ izbija elektrone. Kolikšna je največja hitrost izbitih elektronov? ${cs.slice(0, -1)}, $m_e = 9{,}11 \\cdot 10^{-31}\\ \\mathrm{kg}$) Rezultat zapiši v km/s in zaokroži na celo število.`,
          num(v, "km/s", 0, [M(Math.sqrt((2 * Ef(l) * E0) / ME) / 1000, "Najprej od energije fotona odštej izstopno delo."), M(Math.sqrt((Wk * E0) / ME) / 1000, "Iz $W_k = \\frac{m v^2}{2}$ sledi $v = \\sqrt{2W_k/m}$."), M(v * 1000, "Rezultat pretvori v km/s.")]),
          "Izračunaj največjo kinetično energijo elektronov (v J), nato hitrost.",
          [dat("\\lambda", l, "nm"), dat("A_i", tx(Mt.A), "eV"), ...gi, K.me],
          ["v_{max}"],
          ["W_{k,max} = \\dfrac{hc}{\\lambda} - A_i", "v = \\sqrt{\\dfrac{2W_{k,max}}{m_e}}"],
          [`$W_{k,max} = ${tx(Ef(l), kW)} - ${tx(Mt.A)}\\ \\mathrm{eV} ${res(Wk, kW, "eV")} \\approx ${qty(sci(Wk * E0, kJ), "J")}$`, `$v = \\sqrt{\\dfrac{2 \\cdot ${sci(Wk * E0, kJ)}}{9{,}11 \\cdot 10^{-31}}}\\ \\mathrm{m/s} \\approx ${qty(sci(v * 1000, kv), "m/s")}$`, `$v ${res(v, 0, "km/s")}$`],
        );
      }
      if (kind === "fotoni") {
        const P = r.pick([0.5, 1, 1.5, 2, 3, 5]);
        const L = r.pick([405, 450, 532, 633, 650]);
        const N = (P * 1e-3 * L * 1e-9) / (H * C);
        const ex = Math.floor(Math.log10(N));
        const Wt = sci((H * C) / (L * 1e-9), mestaPot((H * C) / (L * 1e-9), 3, (y) => (P * 1e-3) / y / 10 ** ex, 2));
        const x = N / 10 ** ex;
        return T(
          `Laserski kazalnik z močjo $${qty(tx(P), "mW")}$ oddaja svetlobo z valovno dolžino $${L}\\ \\mathrm{nm}$. Koliko fotonov odda v eni sekundi? Rezultat zapiši kot $x \\cdot 10^{${ex}}$ in vpiši $x$, zaokrožen na dve decimalki. ($h = 6{,}63 \\cdot 10^{-34}\\ \\mathrm{Js}$, $c = 3{,}00 \\cdot 10^8\\ \\mathrm{m/s}$)`,
          num(x, "", 2, [M(((P * L * 1e-9) / (H * C)) / 10 ** ex, "Moč pretvori v vate ($1\\ \\mathrm{mW} = 10^{-3}\\ \\mathrm{W}$)."), M((P * 1e-3 * L) / (H * C) / 10 ** ex, "Valovno dolžino pretvori v metre ($1\\ \\mathrm{nm} = 10^{-9}\\ \\mathrm{m}$).")]),
          "Izračunaj energijo enega fotona; število fotonov na sekundo je moč, deljena s to energijo.",
          [dat("P", tx(P), "mW"), dat("\\lambda", L, "nm"), K.h, K.c],
          ["N"],
          ["W_f = \\dfrac{hc}{\\lambda}", "N = \\dfrac{P t}{W_f}"],
          [`$W_f = \\dfrac{hc}{\\lambda} \\approx ${qty(Wt, "J")}$`, `$N = \\dfrac{${tx(P)} \\cdot 10^{-3}\\ \\mathrm{J}}{${Wt}\\ \\mathrm{J}} \\approx ${sci(N, mestaPot(N, 3, (y) => y / 10 ** ex, 2))}$`, `$x ${eq(x, 2)} ${tx(x, 2)}$`],
        );
      }
      const A = r.dec(1.9, 4.5, 2);
      const l = r.int(180, Math.floor((H * C) / (A * E0) * 1e9) - 30);
      const U = roundHalfUp(Ef(l) - A, 2);
      const Ax = Ef(l) - U;
      return T(
        `${n} osvetli fotocelico s svetlobo z valovno dolžino $${l}\\ \\mathrm{nm}$ in izmeri zaporno napetost $${qty(tx(U, 2), "V")}$. Kolikšno je izstopno delo kovine na katodi? ${cs} Rezultat zapiši v eV in zaokroži na dve decimalki.`,
        num(Ax, "eV", 2, [M(Ef(l) + U, "Kinetično energijo elektronov od energije fotona odštej, ne prištej."), M(U, "Zaporna napetost določa kinetično energijo elektronov, ne izstopnega dela.")]),
        "Iz zaporne napetosti dobiš največjo kinetično energijo elektronov ($e_0 U_z$), iz valovne dolžine energijo fotona.",
        [dat("\\lambda", l, "nm"), dat("U_z", tx(U, 2), "V"), ...gi],
        ["A_i"],
        ["\\dfrac{hc}{\\lambda} = A_i + e_0 U_z"],
        [`$W_f = \\dfrac{hc}{\\lambda} ${res(Ef(l), mestaZa(Ef(l), 3, (y) => y - U, 2), "eV")}$`, `$W_{k,max} = e_0 U_z = ${qty(tx(U, 2), "eV")}$`, `$A_i = W_f - W_{k,max} ${res(Ax, 2, "eV")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-atom",
    topics: ["FIZ-SS-4/atom"],
    gen(level, r) {
      const n = ime(r);
      const En = (k) => -13.6 / (k * k);
      const hc = (H * C) / E0 * 1e9; // eV·nm
      const cs = "($h = 6{,}63 \\cdot 10^{-34}\\ \\mathrm{Js}$, $c = 3{,}00 \\cdot 10^8\\ \\mathrm{m/s}$, $e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$)";
      const gi = [K.h, K.c, K.e0];
      if (level === 1) {
        if (r.next() < 0.5) {
          const k = r.int(2, 7);
          return T(
            `Energija elektrona v vodikovem atomu je $E_n = E_1/n^2$, kjer je $E_1 = -13{,}6\\ \\mathrm{eV}$. Kolikšna je energija v stanju z $n = ${k}$? Zaokroži na dve decimalki.`,
            num(En(k), "eV", 2, [M(-13.6 / k, "Kvantno število je v imenovalcu kvadrirano."), M(-En(k), "Energija vezanega elektrona je negativna.")]),
            "Vstavi kvantno število v formulo; pazi na kvadrat in predznak.",
            [`n = ${k}`, "E_1 = -13{,}6\\ \\mathrm{eV}"],
            ["E_n"],
            ["E_n = -\\dfrac{13{,}6\\ \\mathrm{eV}}{n^2}"],
            [`$n^2 = ${k * k}$`, `$E_${k} = -\\dfrac{13{,}6}{${k * k}}\\ \\mathrm{eV} ${res(En(k), 2, "eV")}$`],
          );
        }
        const A = r.pick([
          { name: "natrijevem", lv: [-5.14, -3.03, -1.95, -1.52] },
          { name: "živosrebrovem", lv: [-10.44, -5.54, -3.74, -2.72] },
          { name: "neonovem", lv: [-21.56, -4.94, -3.0, -1.84] },
          { name: "helijevem", lv: [-24.59, -4.77, -3.62, -1.6] },
        ]);
        const i = r.int(1, 3);
        const j = r.int(0, i - 1);
        const E = A.lv[i] - A.lv[j];
        return T(
          `V ${A.name} atomu preide elektron iz nivoja z energijo $${qty(tx(A.lv[i]), "eV")}$ na nivo z energijo $${qty(tx(A.lv[j]), "eV")}$. Kolikšno energijo ima izsevani foton? Zaokroži na dve decimalki.`,
          num(E, "eV", 2, [M(A.lv[i] + A.lv[j], "Energija fotona je razlika energij nivojev, ne vsota."), M(-E, "Energija fotona je pozitivna – odštej nižjo energijo od višje.")]),
          "Foton odnese razliko energij med začetnim in končnim nivojem.",
          [dat("E_z", tx(A.lv[i]), "eV"), dat("E_k", tx(A.lv[j]), "eV")],
          ["W_f"],
          ["W_f = E_z - E_k"],
          [`$W_f = E_z - E_k = ${tx(A.lv[i])} - (${tx(A.lv[j])})\\ \\mathrm{eV}$`, `$W_f ${res(E, 2, "eV")}$`],
        );
      }
      if (level === 2) {
        const nf = r.pick([1, 2, 2, 3]);
        const ni = r.int(nf + 1, nf + 4);
        const E = En(ni) - En(nf);
        const l = hc / E, kE = mestaZa(E, 3, (y) => hc / y, 0), WJ = sci(E * E0, mestaPot(E * E0, 3, (y) => ((H * C) / y) * 1e9, 0));
        const ser = { 1: "Lymanova", 2: "Balmerjeva", 3: "Paschenova" }[nf];
        return T(
          `Elektron v vodikovem atomu preide iz stanja $n = ${ni}$ v stanje $n = ${nf}$ (${ser} serija). Kolikšna je valovna dolžina izsevane svetlobe? $E_n = -13{,}6\\ \\mathrm{eV}/n^2$, ${cs}. Zaokroži na celo število.`,
          num(l, "nm", 0, [M(hc / (13.6 * (1 / nf - 1 / ni)), "V formuli za energijo nastopa $n^2$."), M(hc / Math.abs(En(ni)), "Energija fotona je razlika energij obeh stanj.")]),
          "Izračunaj energiji obeh stanj, nato energijo fotona in iz nje valovno dolžino.",
          [`n_z = ${ni}`, `n_k = ${nf}`, ...gi],
          ["\\lambda"],
          ["E_n = -\\dfrac{13{,}6\\ \\mathrm{eV}}{n^2}", "W_f = E_z - E_k = \\dfrac{hc}{\\lambda}"],
          [`$E_${ni} ${res(En(ni), kE, "eV")},\\quad E_${nf} ${res(En(nf), kE, "eV")}$`, `$W_f = E_${ni} - E_${nf} ${res(E, kE, "eV")} \\approx ${qty(WJ, "J")}$`, `$\\lambda = \\dfrac{hc}{W_f} = \\dfrac{6{,}63 \\cdot 10^{-34} \\cdot 3{,}00 \\cdot 10^8}{${WJ}}\\ \\mathrm{m} ${res(l, 0, "nm")}$`],
        );
      }
      const kind = r.pick(["absorpcija", "ionizacija", "crte"]);
      if (kind === "absorpcija") {
        const n0 = r.pick([1, 2]);
        const nk = r.int(n0 + 1, n0 + 4);
        const l = roundHalfUp(hc / (En(nk) - En(n0)), 1);
        const Ex = hc / l;
        const nr = Math.sqrt(-13.6 / (En(n0) + Ex));
        return T(
          `Vodikov atom v stanju $n = ${n0}$ absorbira foton z valovno dolžino $${qty(tx(l, 1), "nm")}$. V katero stanje (kvantno število $n$) preide elektron? $E_n = -13{,}6\\ \\mathrm{eV}/n^2$, ${cs}.`,
          num(Math.round(nr), "", null, [M(n0 > 1 && Math.abs(Math.sqrt(-13.6 / (-13.6 + Ex)) - Math.round(Math.sqrt(-13.6 / (-13.6 + Ex)))) < 0.1 ? Math.round(Math.sqrt(-13.6 / (-13.6 + Ex))) : NaN, `Elektron je na začetku v stanju $n = ${n0}$, ne v osnovnem.`), M(Math.round(nr) - n0, "Iščemo kvantno število končnega stanja, ne števila preskočenih nivojev.")], { tolerance: 1e-9 }),
          "Energijo fotona prištej energiji začetnega stanja in poišči, kateremu $n$ ustreza vsota.",
          [`n_z = ${n0}`, dat("\\lambda", tx(l, 1), "nm"), ...gi],
          ["n_k"],
          ["W_f = \\dfrac{hc}{\\lambda}", "E_{n_k} = E_{n_z} + W_f", "n_k = \\sqrt{\\dfrac{-13{,}6\\ \\mathrm{eV}}{E_{n_k}}}"],
          [`$W_f = \\dfrac{hc}{\\lambda} ${res(Ex, 3, "eV")}$`, `$E_{n_k} = ${tx(En(n0), 2)} + ${tx(Ex, 3)}\\ \\mathrm{eV} ${res(En(n0) + Ex, 3, "eV")}$`, `$n_k = \\sqrt{\\dfrac{13{,}6}{${tx(-(En(n0) + Ex), 3)}}} \\approx ${tx(nr, 2)} \\Rightarrow n_k = ${Math.round(nr)}$`],
        );
      }
      if (kind === "ionizacija") {
        const k = r.int(1, 4);
        const l = hc / (13.6 / (k * k));
        return T(
          `Kolikšna je največja valovna dolžina svetlobe, ki še lahko ionizira vodikov atom v stanju $n = ${k}$? $E_n = -13{,}6\\ \\mathrm{eV}/n^2$, ${cs}. Zaokroži na celo število.`,
          num(l, "nm", 0, [M(k > 1 ? hc / 13.6 : NaN, "Atom ni v osnovnem stanju – ionizacijska energija je $|E_n|$ za dano stanje."), M(hc / (13.6 / k), "Pri energiji stanja je $n$ kvadriran.")]),
          "Za ionizacijo mora foton elektronu dati vsaj toliko energije, da doseže $E = 0$.",
          [`n = ${k}`, ...gi],
          ["\\lambda_{max}"],
          ["W_{ion} = |E_n| = \\dfrac{13{,}6\\ \\mathrm{eV}}{n^2}", "\\lambda_{max} = \\dfrac{hc}{W_{ion}}"],
          [`$W_{ion} = \\dfrac{13{,}6}{${k * k}}\\ \\mathrm{eV} ${res(13.6 / (k * k), 3, "eV")}$`, `$\\lambda_{max} = \\dfrac{hc}{W_{ion}} ${res(l, 0, "nm")}$`],
        );
      }
      const k = r.int(3, 7);
      const lines = (k * (k - 1)) / 2;
      return T(
        `Plin vodikovih atomov vzbudimo tako, da so elektroni v stanju $n = ${k}$. Koliko različnih spektralnih črt lahko opazimo, ko se atomi (lahko tudi v več korakih) vračajo v osnovno stanje?`,
        num(lines, "", null, [M(k - 1, "Elektron lahko preskoči tudi več nivojev hkrati ali se vrača po korakih – štej vse pare nivojev."), M(k * (k - 1), "Vsak par nivojev da eno črto; vsakega para ne štej dvakrat.")], { tolerance: 1e-9 }),
        "Vsak prehod med dvema različnima nivojema (od 1 do $n$) da svojo črto. Preštej vse pare.",
        [`n = ${k}`],
        ["N"],
        ["N = \\dfrac{n(n-1)}{2}"],
        [`Prehodi so možni med vsemi pari nivojev $1, 2, \\dots, ${k}$.`, `$N = \\dfrac{${k} \\cdot ${k - 1}}{2} = ${lines}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-razpolovni-cas",
    topics: ["FIZ-SS-4/jedro-in-radioaktivnost"],
    gen(level, r) {
      const n = ime(r);
      const ISO = [
        { name: "jod-131", gen: "joda-131", t: 8.0, u: "dni", tu: "dan" },
        { name: "radon-222", gen: "radona-222", t: 3.8, u: "dni", tu: "dan" },
        { name: "fosfor-32", gen: "fosforja-32", t: 14.3, u: "dni", tu: "dan" },
        { name: "cezij-137", gen: "cezija-137", t: 30, u: "let", tu: "leto" },
        { name: "kobalt-60", gen: "kobalta-60", t: 5.3, u: "let", tu: "leto" },
        { name: "stroncij-90", gen: "stroncija-90", t: 28.8, u: "let", tu: "leto" },
        { name: "tehnecij-99m", gen: "tehnecija-99m", t: 6.0, u: "h", tu: "h" },
      ];
      const I = r.pick(ISO);
      const ut = I.u === "h" ? "\\mathrm{h}" : `\\text{${I.u}}`;
      if (level === 1) {
        const k = r.int(1, 5);
        const m0 = r.int(2, 40) * 10;
        const tt = k * I.t;
        const m = m0 / 2 ** k;
        return T(
          `Vzorec vsebuje $${m0}\\ \\mathrm{mg}$ radioaktivnega izotopa ${I.gen} z razpolovnim časom $${tx(I.t)}\\ ${ut}$. Koliko tega izotopa ostane po $${tx(tt)}\\ ${ut}$? Zaokroži na dve decimalki.`,
          num(m, "mg", 2, [M(m0 / (2 * k), "V vsakem razpolovnem času se količina razpolovi – to ni deljenje z $2k$, ampak z $2^k$."), M(m0 - m, "To je razpadla količina; vprašanje sprašuje, koliko ostane."), M(m0 * (1 - k / (k + 1)), "Razpad ni linearen – po vsakem razpolovnem času ostane polovica prejšnje količine.")]),
          "Najprej izračunaj, koliko razpolovnih časov je minilo.",
          [dat("m_0", m0, "mg"), `t_{1/2} = ${tx(I.t)}\\ ${ut}`, `t = ${tx(tt)}\\ ${ut}`],
          ["m"],
          ["m = m_0 \\cdot 2^{-t/t_{1/2}}"],
          [`$\\dfrac{t}{t_{1/2}} = \\dfrac{${tx(tt)}}{${tx(I.t)}} = ${k}$`, `$m = ${m0}\\ \\mathrm{mg} \\cdot 2^{-${k}} = \\dfrac{${m0}}{${2 ** k}}\\ \\mathrm{mg} ${res(m, 2, "mg")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const m0 = r.int(2, 50) * 10;
          const tt = r.dec(I.t * 0.3, I.t * 4, 1);
          const m = m0 * 2 ** (-tt / I.t);
          const k = mestaZa(tt / I.t, 4, (y) => m0 * 2 ** -y, 1);
          return T(
            `${n} ima vzorec z $${m0}\\ \\mathrm{mg}$ izotopa ${I.gen} ($t_{1/2} = ${tx(I.t)}\\ ${ut}$). Koliko ga ostane po $${tx(tt)}\\ ${ut}$? Zaokroži na eno decimalko.`,
            num(m, "mg", 1, [M(m0 * (1 - tt / (2 * I.t)), "Razpad ni linearen; uporabi eksponentni zakon."), M(m0 * 2 ** (-I.t / tt), "V eksponentu je $t/t_{1/2}$, ne obratno.")]),
            "Uporabi zakon razpada; eksponent $t/t_{1/2}$ ni nujno celo število.",
            [dat("m_0", m0, "mg"), `t_{1/2} = ${tx(I.t)}\\ ${ut}`, `t = ${tx(tt)}\\ ${ut}`],
            ["m"],
            ["m = m_0 \\cdot 2^{-t/t_{1/2}}"],
            [`$\\dfrac{t}{t_{1/2}} = \\dfrac{${tx(tt)}}{${tx(I.t)}} \\approx ${tx(tt / I.t, k)}$`, `$m = ${m0} \\cdot 2^{-${tx(tt / I.t, k)}}\\ \\mathrm{mg} ${res(m, 1, "mg")}$`],
          );
        }
        const A0 = r.int(2, 80) * 10;
        const tday = r.dec(0.5, 2, 1);
        const th = 6.0;
        const A = A0 * 2 ** (-(tday * 24) / th);
        return T(
          `Bolnik prejme zdravilo s tehnecijem-99m ($t_{1/2} = 6{,}0\\ \\mathrm{h}$) z aktivnostjo $${A0}\\ \\mathrm{MBq}$. Kolikšna je aktivnost po $${tx(tday)}$ ${tday === 1 ? "dnevu" : tday === 2 ? "dneh" : "dneva"}? Zaokroži na dve decimalki.`,
          num(A, "MBq", 2, [M(A0 * 2 ** (-tday / th), "Čas in razpolovni čas morata biti v isti enoti – dneve pretvori v ure."), M(A0 * (1 - (tday * 24) / (2 * th)), "Aktivnost pada eksponentno, ne linearno.")]),
          "Čas pretvori v ure, nato uporabi zakon razpada za aktivnost.",
          [dat("A_0", A0, "MBq"), dat("t_{1/2}", "6{,}0", "h"), `t = ${tx(tday)}\\ \\text{dneva}`],
          ["A"],
          ["A = A_0 \\cdot 2^{-t/t_{1/2}}"],
          [`$t = ${tx(tday)} \\cdot 24\\ \\mathrm{h} = ${qty(tx(tday * 24), "h")}$`, `$\\dfrac{t}{t_{1/2}} = \\dfrac{${tx(tday * 24)}}{6} = ${tx((tday * 24) / 6, 2)}$`, `$A = ${A0} \\cdot 2^{-${tx((tday * 24) / 6, 2)}}\\ \\mathrm{MBq} ${res(A, 2, "MBq")}$`],
        );
      }
      if (r.next() < 0.5) {
        const p = r.int(5, 90);
        const tt = 5730 * Math.log2(100 / p);
        const k = mestaZa(100 / p, 4, (y) => 5730 * Math.log2(y), 0);
        const what = r.pick(["kos lesa iz kolišča", "kost iz jame", "oglje iz ognjišča", "platno iz grobnice"]);
        return T(
          `${what[0].toUpperCase() + what.slice(1)} vsebuje še $${p}\\ \\%$ prvotne količine ogljika-14 ($t_{1/2} = 5730$ let). Koliko je star? Zaokroži na celo število let.`,
          num(tt, "let", 0, [M(5730 * ((100 - p) / 50), "Razpad ni linearen – uporabi logaritem."), M(5730 * Math.log2(p / 100) * -1 * (p / 100), "Iz $\\frac{N}{N_0} = 2^{-t/t_{1/2}}$ izrazi $t = t_{1/2}\\log_2\\frac{N_0}{N}$."), M(5730 * Math.log10(100 / p), "Uporabi dvojiški logaritem ($\\log_2$) ali $\\ln$ v razmerju z $\\ln 2$.")], { unitAlternatives: ["leta", "leto", "l"] }),
          "Zapiši zakon razpada za delež preostalih jeder in ga logaritmiraj.",
          [`\\dfrac{N}{N_0} = ${p}\\ \\%`, "t_{1/2} = 5730\\ \\text{let}"],
          ["t"],
          ["\\dfrac{N}{N_0} = 2^{-t/t_{1/2}}", "t = t_{1/2} \\cdot \\dfrac{\\ln(N_0/N)}{\\ln 2}"],
          [`$\\dfrac{N_0}{N} = \\dfrac{1}{${tx(p / 100)}} \\approx ${tx(100 / p, k)}$`, `$t = 5730 \\cdot \\dfrac{\\ln ${tx(100 / p, k)}}{\\ln 2}\\ \\text{let} ${eq(tt, 0)} ${tx(tt, 0)}\\ \\text{let}$`],
        );
      }
      const A0 = r.int(20, 900);
      const th = r.dec(1, 20, 1);
      const tt = r.dec(th * 0.5, th * 3, 1);
      const A = roundHalfUp(A0 * 2 ** (-tt / th), 0);
      if (A < 2 || A >= A0) return null;
      const thx = (tt * Math.LN2) / Math.log(A0 / A);
      return T(
        `${n} z Geiger-Müllerjevim števcem izmeri aktivnost vzorca $${A0}\\ \\mathrm{Bq}$, po $${tx(tt)}\\ \\mathrm{h}$ pa le še $${A}\\ \\mathrm{Bq}$. Kolikšen je razpolovni čas izotopa? Zaokroži na eno decimalko.`,
        num(thx, "h", 1, [M((tt * A) / A0, "Razpad ni linearen – uporabi logaritem."), M((tt * Math.log(A0 / A)) / Math.LN2, "Si obrnil ulomek? $t_{1/2} = t \\ln 2 / \\ln(A_0/A)$.")], { unitAlternatives: ["ur", "ure"] }),
        "Zapiši $\\dfrac{A}{A_0} = 2^{-t/t_{1/2}}$, logaritmiraj in izrazi $t_{1/2}$.",
        [dat("A_0", A0, "Bq"), dat("A", A, "Bq"), dat("t", tx(tt), "h")],
        ["t_{1/2}"],
        ["\\dfrac{A}{A_0} = 2^{-t/t_{1/2}}", "t_{1/2} = \\dfrac{t \\ln 2}{\\ln(A_0/A)}"],
        [`$\\dfrac{A_0}{A} = \\dfrac{${A0}}{${A}} \\approx ${tx(A0 / A, 4)}$`, `$t_{1/2} = \\dfrac{${tx(tt)} \\cdot \\ln 2}{\\ln ${tx(A0 / A, 4)}}\\ \\mathrm{h} ${res(thx, 1, "h")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-jedrske-reakcije",
    topics: ["FIZ-SS-4/jedro-in-radioaktivnost"],
    gen(level, r) {
      const n = ime(r);
      const U_MEV = 931.5;
      if (level === 1) {
        const P = r.pick([
          { s: "U", A: 238, Z: 92 },
          { s: "Ra", A: 226, Z: 88 },
          { s: "Po", A: 210, Z: 84 },
          { s: "Th", A: 232, Z: 90 },
          { s: "Rn", A: 222, Z: 86 },
          { s: "Am", A: 241, Z: 95 },
          { s: "C", A: 14, Z: 6, b: true },
          { s: "Co", A: 60, Z: 27, b: true },
          { s: "Sr", A: 90, Z: 38, b: true },
          { s: "I", A: 131, Z: 53, b: true },
          { s: "Cs", A: 137, Z: 55, b: true },
        ]);
        const alpha = !P.b;
        const askA = r.next() < 0.5;
        const ans = alpha ? (askA ? P.A - 4 : P.Z - 2) : askA ? P.A : P.Z + 1;
        const mist = alpha ? (askA ? [M(P.A - 2, "Delec alfa je helijevo jedro z masnim številom 4."), M(P.A, "Pri razpadu alfa jedro izgubi 4 nukleone.")] : [M(P.Z - 4, "Delec alfa ima vrstno število 2 (dva protona)."), M(P.Z, "Pri razpadu alfa jedro izgubi dva protona.")]) : askA ? [M(P.A - 1, "Pri razpadu beta minus se nevtron spremeni v proton – število nukleonov ostane enako."), M(P.A + 1, "Število nukleonov se pri razpadu beta ne spremeni.")] : [M(P.Z - 1, "Pri razpadu beta minus nastane elektron in jedro dobi proton – vrstno število se poveča."), M(P.Z, "Nevtron se spremeni v proton, zato se vrstno število spremeni.")];
        return T(
          `Jedro $^{${P.A}}_{${P.Z}}\\mathrm{${P.s}}$ razpade z razpadom ${alpha ? "alfa" : "beta minus"}. Kolikšno je ${askA ? "masno število" : "vrstno (protonsko) število"} nastalega jedra?`,
          num(ans, "", null, mist, { tolerance: 1e-9 }),
          alpha ? "Delec alfa je jedro $^4_2\\mathrm{He}$. Masno in vrstno število se pri jedrskih reakcijah ohranjata." : "Pri razpadu beta minus se v jedru nevtron spremeni v proton in elektron ($^{\\ 0}_{-1}\\mathrm{e}$).",
          [`\\text{jedro} = {}^{${P.A}}_{${P.Z}}\\mathrm{${P.s}}`],
          [askA ? "A'" : "Z'"],
          [alpha ? "^{A}_{Z}\\mathrm{X} \\to {}^{A-4}_{Z-2}\\mathrm{Y} + {}^4_2\\mathrm{He}" : "^{A}_{Z}\\mathrm{X} \\to {}^{A}_{Z+1}\\mathrm{Y} + {}^{\\ 0}_{-1}\\mathrm{e} + \\bar\\nu"],
          [alpha ? `$^{${P.A}}_{${P.Z}}\\mathrm{${P.s}} \\to {}^{${P.A - 4}}_{${P.Z - 2}}\\mathrm{Y} + {}^4_2\\mathrm{He}$` : `$^{${P.A}}_{${P.Z}}\\mathrm{${P.s}} \\to {}^{${P.A}}_{${P.Z + 1}}\\mathrm{Y} + {}^{\\ 0}_{-1}\\mathrm{e} + \\bar\\nu$`, `${askA ? "Masno" : "Vrstno"} število nastalega jedra: $${ans}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const R = r.pick([
            { eq: "^2_1\\mathrm{H} + {}^3_1\\mathrm{H} \\to {}^4_2\\mathrm{He} + {}^1_0\\mathrm{n}", L: [2.014102, 3.016049], Rr: [4.002603, 1.008665], name: "zlitju devterija in tritija" },
            { eq: "^{226}_{88}\\mathrm{Ra} \\to {}^{222}_{86}\\mathrm{Rn} + {}^4_2\\mathrm{He}", L: [226.02541], Rr: [222.017578, 4.002603], name: "razpadu radija-226" },
            { eq: "^{210}_{84}\\mathrm{Po} \\to {}^{206}_{82}\\mathrm{Pb} + {}^4_2\\mathrm{He}", L: [209.982874], Rr: [205.974465, 4.002603], name: "razpadu polonija-210" },
            { eq: "^{238}_{92}\\mathrm{U} \\to {}^{234}_{90}\\mathrm{Th} + {}^4_2\\mathrm{He}", L: [238.050788], Rr: [234.043601, 4.002603], name: "razpadu urana-238" },
            { eq: "^2_1\\mathrm{H} + {}^2_1\\mathrm{H} \\to {}^3_2\\mathrm{He} + {}^1_0\\mathrm{n}", L: [2.014102, 2.014102], Rr: [3.016029, 1.008665], name: "zlitju dveh devteronov" },
            { eq: "^{6}_{3}\\mathrm{Li} + {}^1_0\\mathrm{n} \\to {}^{4}_{2}\\mathrm{He} + {}^3_1\\mathrm{H}", L: [6.015123, 1.008665], Rr: [4.002603, 3.016049], name: "reakciji litija-6 z nevtronom" },
          ]);
          const dm = R.L.reduce((a, b) => a + b, 0) - R.Rr.reduce((a, b) => a + b, 0);
          const E = dm * U_MEV;
          const fm = (x) => tx(x, 6);
          return T(
            `Koliko energije se sprosti pri ${R.name}: $${R.eq}$? Mase: ${R.L.map(fm).concat(R.Rr.map(fm)).map((x) => `$${x}\\ \\mathrm{u}$`).join(", ")} (v vrstnem redu v enačbi). $1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$. Zaokroži na dve decimalki.`,
            num(E, "MeV", 2, [M(-E, "Masa produktov je manjša od mase reaktantov – sproščena energija je pozitivna."), M(dm, "Masni primanjkljaj pretvori v energijo ($1\\ \\mathrm{u} \\to 931{,}5\\ \\mathrm{MeV}$).")]),
            "Izračunaj, za koliko je masa produktov manjša od mase reaktantov (masni primanjkljaj), in ga pretvori v energijo.",
            [`m_{pred} = ${R.L.map(fm).join(" + ")}\\ \\mathrm{u}`, `m_{po} = ${R.Rr.map(fm).join(" + ")}\\ \\mathrm{u}`, "1\\ \\mathrm{u} \\cdot c^2 = 931{,}5\\ \\mathrm{MeV}"],
            ["W"],
            ["\\Delta m = m_{pred} - m_{po}", "W = \\Delta m\\, c^2"],
            [`$m_{pred} = ${fm(R.L.reduce((a, b) => a + b, 0))}\\ \\mathrm{u},\\ m_{po} = ${fm(R.Rr.reduce((a, b) => a + b, 0))}\\ \\mathrm{u}$`, `$\\Delta m = ${fm(dm)}\\ \\mathrm{u}$`, `$W = ${fm(dm)} \\cdot 931{,}5\\ \\mathrm{MeV} ${res(E, 2, "MeV")}$`],
          );
        }
        const N = r.pick([
          { s: "He", A: 4, Z: 2, m: 4.002603, name: "helija-4" },
          { s: "Li", A: 7, Z: 3, m: 7.016003, name: "litija-7" },
          { s: "C", A: 12, Z: 6, m: 12.0, name: "ogljika-12" },
          { s: "O", A: 16, Z: 8, m: 15.994915, name: "kisika-16" },
          { s: "Fe", A: 56, Z: 26, m: 55.934937, name: "železa-56" },
          { s: "N", A: 14, Z: 7, m: 14.003074, name: "dušika-14" },
        ]);
        const perN = r.next() < 0.5;
        const dm = N.Z * 1.007825 + (N.A - N.Z) * 1.008665 - N.m;
        const E = dm * U_MEV;
        const ans = perN ? E / N.A : E;
        const k = perN ? mestaZa(E, 2, (y) => y / N.A, 2) : 2;
        return T(
          `Kolikšna je vezavna energija ${perN ? "na nukleon " : ""}jedra ${N.name} ($^{${N.A}}_{${N.Z}}\\mathrm{${N.s}}$)? Masa atoma je $${tx(N.m, 6)}\\ \\mathrm{u}$, masa vodikovega atoma $1{,}007825\\ \\mathrm{u}$, nevtrona $1{,}008665\\ \\mathrm{u}$; $1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$. Zaokroži na dve decimalki.`,
          num(ans, "MeV", 2, perN ? [M(E, "To je celotna vezavna energija; deli jo še s številom nukleonov."), M(E / N.Z, "Deli s številom vseh nukleonov $A$, ne le protonov.")] : [M(E / N.A, "To je vezavna energija na nukleon; vprašanje sprašuje po celotni."), M((N.A * 1.008665 - N.m) * U_MEV, "Jedro ima $Z$ protonov in $A - Z$ nevtronov – ne štej vseh nukleonov kot nevtrone.")]),
          "Seštej mase prostih protonov (vodikovih atomov) in nevtronov ter odštej maso atoma; razlika je masni primanjkljaj.",
          [`A = ${N.A},\\ Z = ${N.Z}`, `m_{at} = ${tx(N.m, 6)}\\ \\mathrm{u}`, "m_H = 1{,}007825\\ \\mathrm{u}", "m_n = 1{,}008665\\ \\mathrm{u}"],
          [perN ? "W_v / A" : "W_v"],
          ["\\Delta m = Z m_H + (A - Z) m_n - m_{at}", "W_v = \\Delta m\\, c^2"],
          [`$\\Delta m = ${N.Z} \\cdot 1{,}007825 + ${N.A - N.Z} \\cdot 1{,}008665 - ${tx(N.m, 6)}\\ \\mathrm{u} = ${qty(tx(dm, 6), "u")}$`, `$W_v = ${tx(dm, 6)} \\cdot 931{,}5\\ \\mathrm{MeV} ${res(E, k, "MeV")}$`, ...(perN ? [`$\\dfrac{W_v}{A} = \\dfrac{${tx(E, k)}}{${N.A}}\\ \\mathrm{MeV} ${res(ans, 2, "MeV")}$`] : [])],
        );
      }
      if (r.next() < 0.5) {
        const Ch = r.pick([
          { a: "^{238}_{92}\\mathrm{U}", b: "^{206}_{82}\\mathrm{Pb}", A1: 238, Z1: 92, A2: 206, Z2: 82 },
          { a: "^{232}_{90}\\mathrm{Th}", b: "^{208}_{82}\\mathrm{Pb}", A1: 232, Z1: 90, A2: 208, Z2: 82 },
          { a: "^{235}_{92}\\mathrm{U}", b: "^{207}_{82}\\mathrm{Pb}", A1: 235, Z1: 92, A2: 207, Z2: 82 },
          { a: "^{226}_{88}\\mathrm{Ra}", b: "^{206}_{82}\\mathrm{Pb}", A1: 226, Z1: 88, A2: 206, Z2: 82 },
          { a: "^{237}_{93}\\mathrm{Np}", b: "^{209}_{83}\\mathrm{Bi}", A1: 237, Z1: 93, A2: 209, Z2: 83 },
          { a: "^{222}_{86}\\mathrm{Rn}", b: "^{210}_{82}\\mathrm{Pb}", A1: 222, Z1: 86, A2: 210, Z2: 82 },
        ]);
        const na = (Ch.A1 - Ch.A2) / 4;
        const nb = Ch.Z2 - (Ch.Z1 - 2 * na);
        const askB = r.next() < 0.6;
        return T(
          `Razpadna vrsta se začne z jedrom $${Ch.a}$ in konča s stabilnim $${Ch.b}$; vmes so le razpadi alfa in beta minus. Koliko razpadov ${askB ? "beta minus" : "alfa"} je v tej vrsti?`,
          num(askB ? nb : na, "", null, askB ? [M(Ch.Z1 - Ch.Z2, "Upoštevaj, da vsak razpad alfa zmanjša vrstno število za 2 – najprej preštej razpade alfa."), M(na, "To je število razpadov alfa.")] : [M(Ch.A1 - Ch.A2, "Vsak razpad alfa zmanjša masno število za 4, ne za 1."), M((Ch.A1 - Ch.A2) / 2, "Masno število se pri razpadu alfa zmanjša za 4.")], { tolerance: 1e-9 }),
          "Masno število spreminjajo le razpadi alfa (za 4). Ko poznaš število razpadov alfa, iz vrstnega števila izračunaj število razpadov beta.",
          [`\\text{začetno jedro} = {}${Ch.a}`, `\\text{končno jedro} = {}${Ch.b}`],
          [askB ? "N_\\beta" : "N_\\alpha"],
          ["A_1 - 4N_\\alpha = A_2", "Z_1 - 2N_\\alpha + N_\\beta = Z_2"],
          [`$N_\\alpha = \\dfrac{${Ch.A1} - ${Ch.A2}}{4} = ${na}$`, `$Z = ${Ch.Z1} - 2 \\cdot ${na} = ${Ch.Z1 - 2 * na}$`, `$N_\\beta = ${Ch.Z2} - ${Ch.Z1 - 2 * na} = ${nb}$`],
        );
      }
      const P = r.int(5, 40) * 100;
      const Ef = 200;
      const E = P * 1e6 * 86400;
      const Nn = E / (Ef * 1e6 * E0);
      const m = (Nn / 6.02e23) * 235;
      return T(
        `Jedrski reaktor ima toplotno moč $${P}\\ \\mathrm{MW}$. Pri vsaki cepitvi jedra urana-235 se sprosti približno $200\\ \\mathrm{MeV}$. Koliko gramov urana-235 se razcepi v enem dnevu? ($e_0 = 1{,}60 \\cdot 10^{-19}\\ \\mathrm{As}$, $N_A = 6{,}02 \\cdot 10^{23}\\ \\mathrm{mol^{-1}}$, $M = 235\\ \\mathrm{g/mol}$) Zaokroži na celo število.`,
        num(m, "g", 0, [M((P * 1e6 * 3600) / (Ef * 1e6 * E0) / 6.02e23 * 235, "En dan ima $86\\,400\\ \\mathrm{s}$, ne $3600\\ \\mathrm{s}$."), M(m * 1e6, "Energijo cepitve pretvori iz MeV v J.")]),
        "Izračunaj energijo, ki jo reaktor odda v enem dnevu, nato število cepitev in iz njega maso urana.",
        [dat("P", P, "MW"), dat("W_1", 200, "MeV"), dat("t", 1, "dan"), K.e0, "N_A = 6{,}02 \\cdot 10^{23}\\ \\mathrm{mol^{-1}}", dat("M", 235, "g/mol")],
        ["m"],
        ["W = P t", "N = \\dfrac{W}{W_1}", "m = \\dfrac{N}{N_A} M"],
        [`$W = P t = ${P} \\cdot 10^6\\ \\mathrm{W} \\cdot 86\\,400\\ \\mathrm{s} \\approx ${qty(sci(E, 3), "J")}$`, `$W_1 = 200 \\cdot 10^6 \\cdot 1{,}60 \\cdot 10^{-19}\\ \\mathrm{J} = 3{,}20 \\cdot 10^{-11}\\ \\mathrm{J}$`, `$N = \\dfrac{W}{W_1} \\approx ${sci(Nn, 3)}$`, `$m = \\dfrac{N}{N_A} M ${res(m, 0, "g")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-matura-mesane",
    topics: ["FIZ-SS-4/mesane-maturitetne-naloge"],
    gen(level, r) {
      const n = ime(r);
      const cw = 4200;
      if (level === 1) {
        const kind = r.pick(["wp", "ohm", "kwh", "valovna"]);
        if (kind === "wp") {
          const m = r.int(2, 20);
          const h = r.dec(1, 30, 1);
          const W = m * GZ * h;
          return T(
            `${n} dvigne nahrbtnik z maso $${m}\\ \\mathrm{kg}$ za $${qty(tx(h), "m")}$ višje. Za koliko se poveča potencialna energija nahrbtnika? Zaokroži na celo število.`,
            num(W, "J", 0, [M(m * h, "Pomnoži še s težnim pospeškom $g$."), M((m * GZ * h) / 2, "Potencialna energija nima faktorja ½.")]),
            "Sprememba potencialne energije je zmnožek teže in višinske razlike.",
            [dat("m", m, "kg"), dat("h", tx(h), "m"), K.g],
            ["\\Delta W_p"],
            ["\\Delta W_p = m g h"],
            [`$\\Delta W_p = ${m} \\cdot ${G_TEX} \\cdot ${tx(h)}\\ \\mathrm{J}$`, `$\\Delta W_p ${res(W, 0, "J")}$`],
          );
        }
        if (kind === "ohm") {
          const U = r.pick([1.5, 4.5, 9, 12, 24, 230]);
          const R = r.int(2, 200) * (U > 100 ? 10 : 1);
          const I = U / R;
          return T(
            `Upornik z uporom $${qty(R, "\\Omega")}$ priključimo na napetost $${qty(tx(U), "V")}$. Kolikšen tok teče skozenj? Zaokroži na tri decimalke.`,
            num(I, "A", 3, [M(U * R, "Tok je napetost, deljena z uporom."), M(R / U, "Tok je napetost, deljena z uporom.")]),
            "Uporabi Ohmov zakon.",
            [dat("R", R, "\\Omega"), dat("U", tx(U), "V")],
            ["I"],
            ["I = \\dfrac{U}{R}"],
            [`$I = \\dfrac{U}{R} = \\dfrac{${tx(U)}\\ \\mathrm{V}}{${qty(R, "\\Omega")}}$`, `$I ${res(I, 3, "A")}$`],
          );
        }
        if (kind === "kwh") {
          const P = r.pick([60, 100, 800, 1200, 2000, 2200]);
          const t = r.dec(0.5, 6, 1);
          const W = (P * t) / 1000;
          const dev = { 60: "žarnica", 100: "prenosnik", 800: "mikrovalovna pečica", 1200: "sesalnik", 2000: "grelnik vode", 2200: "likalnik" }[P];
          return T(
            `${dev[0].toUpperCase() + dev.slice(1)} z močjo $${P}\\ \\mathrm{W}$ deluje $${qty(tx(t), "h")}$. Koliko električne energije porabi? Rezultat zapiši v kWh in zaokroži na dve decimalki.`,
            num(W, "kWh", 2, [M(P * t, "Moč pretvori v kilovate."), M((P * t * 3600) / 1000, "Ure ni treba pretvarjati v sekunde, ko računaš v kWh.")]),
            "Energija je moč krat čas; moč zapiši v kW, čas v urah.",
            [dat("P", P, "W"), dat("t", tx(t), "h")],
            ["W"],
            ["W = P t"],
            [`$P = ${qty(tx(P / 1000), "kW")}$`, `$W = ${tx(P / 1000)}\\ \\mathrm{kW} \\cdot ${qty(tx(t), "h")} ${res(W, 2, "kWh")}$`],
          );
        }
        const nu = r.int(20, 200) * 10;
        const l = C_ZVOK / nu;
        return T(
          `Glasbene vilice nihajo s frekvenco $${nu}\\ \\mathrm{Hz}$. Kolikšna je valovna dolžina zvoka v zraku, kjer je hitrost zvoka $340\\ \\mathrm{m/s}$? Rezultat zapiši v cm in zaokroži na eno decimalko.`,
          num(l * 100, "cm", 1, [M(l, "Rezultat pretvori v centimetre."), M((nu / C_ZVOK) * 100, "Valovna dolžina je $c/\\nu$, ne $\\nu/c$.")]),
          "Iz $c = \\lambda\\nu$ izrazi valovno dolžino.",
          [dat("\\nu", nu, "Hz"), dat("c", 340, "m/s")],
          ["\\lambda"],
          ["\\lambda = \\dfrac{c}{\\nu}"],
          [`$\\lambda = \\dfrac{340}{${nu}}\\ \\mathrm{m} ${res(l, mestaZa(l, 4, (y) => y * 100, 1), "m")}$`, `$\\lambda ${res(l * 100, 1, "cm")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["grelnik", "tobogan", "zaporedno", "kondenzator"]);
        if (kind === "grelnik") {
          const V = r.dec(0.5, 2, 1);
          const t1 = r.int(10, 25);
          const t2 = 100;
          const P = r.pick([1500, 1800, 2000, 2200, 2400]);
          const tt = (V * cw * (t2 - t1)) / P;
          return T(
            `Električni grelnik vode z močjo $${P}\\ \\mathrm{W}$ segreje $${qty(tx(V), "L")}$ vode z $${t1}\\ ^\\circ\\mathrm{C}$ do vrelišča. Koliko časa potrebuje, če gre vsa energija v vodo? ($c_v = 4200\\ \\mathrm{J/(kg\\,K)}$) Zaokroži na celo število sekund.`,
            num(tt, "s", 0, [M((V * cw * t2) / P, "Sprememba temperature je $100\\ ^\\circ\\mathrm{C} - t_1$."), M((V * cw * (t2 - t1)) / P / 60, "Rezultat zapiši v sekundah.")]),
            "Potrebna toplota je $Q = m c \\Delta T$; grelnik jo dovaja z močjo $P$.",
            [dat("P", P, "W"), dat("V", tx(V), "L"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, "c_v = 4200\\ \\mathrm{J/(kg\\,K)}"],
            ["t"],
            ["Q = m c \\Delta T", "t = \\dfrac{Q}{P}"],
            [`$m = ${qty(tx(V), "kg")},\\ \\Delta T = ${t2 - t1}\\ \\mathrm{K}$`, `$Q = ${tx(V)} \\cdot 4200 \\cdot ${t2 - t1}\\ \\mathrm{J} = ${qty(tx(V * cw * (t2 - t1), 0), "J")}$`, `$t = \\dfrac{Q}{P} ${res(tt, 0, "s")}$`],
          );
        }
        if (kind === "tobogan") {
          const h = r.dec(1.5, 12, 1);
          const v = Math.sqrt(2 * GZ * h);
          const what = r.pick(["Otrok se spusti po toboganu", "Smučar se brez odrivanja spusti po strmini", "Voziček na progi vlakca smrti se spusti"]);
          return T(
            `${what} z višinsko razliko $${qty(tx(h), "m")}$; na vrhu miruje. S kolikšno hitrostjo pride na dno, če trenje in zračni upor zanemarimo? Zaokroži na dve decimalki.`,
            num(v, "m/s", 2, [M(Math.sqrt(GZ * h), "Iz $mgh = \\frac{mv^2}{2}$ sledi $v = \\sqrt{2gh}$."), M(2 * GZ * h, "Pozabil si koreniti.")]),
            "Potencialna energija se pretvori v kinetično; masa se pokrajša.",
            [dat("h", tx(h), "m"), K.g],
            ["v"],
            ["m g h = \\dfrac{m v^2}{2}", "v = \\sqrt{2 g h}"],
            [`$v^2 = 2 g h = 2 \\cdot ${G_TEX} \\cdot ${tx(h)}\\ \\mathrm{m^2/s^2} ${res(2 * GZ * h, mestaZa(2 * GZ * h, 2, Math.sqrt, 2), "m^2/s^2")}$`, `$v ${res(v, 2, "m/s")}$`],
          );
        }
        if (kind === "zaporedno") {
          const U = r.pick([4.5, 6, 9, 12, 24]);
          const R1 = r.int(2, 100);
          const R2 = r.int(2, 100);
          const I = U / (R1 + R2);
          const U2 = I * R2;
          return T(
            `Upornika $${qty(R1, "\\Omega")}$ in $${qty(R2, "\\Omega")}$ sta vezana zaporedno na baterijo z napetostjo $${qty(tx(U), "V")}$. Kolikšna je napetost na drugem uporniku? Zaokroži na dve decimalki.`,
            num(U2, "V", 2, [M(U, "Napetost baterije se razdeli med oba upornika."), M(U / 2, "Napetost se ne razdeli na pol, temveč v razmerju uporov."), M((U * R1) / (R1 + R2), "To je napetost na prvem uporniku.")]),
            "Pri zaporedni vezavi se upora seštejeta; tok je skozi oba enak.",
            [dat("R_1", R1, "\\Omega"), dat("R_2", R2, "\\Omega"), dat("U", tx(U), "V")],
            ["U_2"],
            ["R = R_1 + R_2", "I = \\dfrac{U}{R}", "U_2 = I R_2"],
            [`$R = ${R1} + ${R2}\\ \\Omega = ${qty(R1 + R2, "\\Omega")}$`, `$I = \\dfrac{${tx(U)}}{${R1 + R2}}\\ \\mathrm{A} ${res(I, mestaZa(I, 4, (y) => y * R2, 2), "A")}$`, `$U_2 = I R_2 ${res(U2, 2, "V")}$`],
          );
        }
        const C1 = r.int(1, 50) * 10;
        const U = r.int(5, 40) * 10;
        const m = r.int(1, 20) * 10;
        const W = (C1 * 1e-6 * U * U) / 2;
        const v = Math.sqrt((2 * W) / (m / 1000));
        const k = mestaZa(W, 2, (y) => Math.sqrt((2 * y) / (m / 1000)), 1);
        return T(
          `Kondenzator s kapaciteto $${C1}\\ \\mathrm{\\mu F}$, nabit na $${U}\\ \\mathrm{V}$, se izprazni skozi elektromagnetni izstreljevalnik. Kolikšno hitrost bi dobil izstrelek z maso $${m}\\ \\mathrm{g}$, če bi se vsa energija kondenzatorja pretvorila v njegovo kinetično energijo? Zaokroži na eno decimalko.`,
          num(v, "m/s", 1, [M(Math.sqrt(W / (m / 1000)), "Iz $W_k = \\frac{m v^2}{2}$ sledi $v = \\sqrt{2W/m}$."), M(Math.sqrt((2 * W) / m), "Maso pretvori v kilograme.")]),
          "Izračunaj energijo nabitega kondenzatorja in jo izenači s kinetično energijo izstrelka.",
          [dat("C", C1, "\\mathrm{\\mu F}"), dat("U", U, "V"), dat("m", m, "g")],
          ["v"],
          ["W_e = \\dfrac{C U^2}{2}", "W_e = \\dfrac{m v^2}{2}"],
          [`$W_e = \\dfrac{${C1} \\cdot 10^{-6} \\cdot ${U}^2}{2}\\ \\mathrm{J} ${res(W, k, "J")}$`, `$v = \\sqrt{\\dfrac{2 W_e}{m}} = \\sqrt{\\dfrac{2 \\cdot ${tx(W, k)}}{${tx(m / 1000)}}}\\ \\mathrm{m/s} ${res(v, 1, "m/s")}$`],
        );
      }
      const kind = r.pick(["balisticno", "grelnik", "klanec", "zavore"]);
      if (kind === "balisticno") {
        const m = r.int(5, 30);
        const Mb = r.dec(1, 5, 1);
        const hcm = r.dec(3, 30, 1);
        const V = Math.sqrt(2 * GZ * (hcm / 100));
        const v = ((m / 1000 + Mb) / (m / 1000)) * V;
        const k = mestaZa(V, 3, (y) => ((m / 1000 + Mb) / (m / 1000)) * y, 0);
        return T(
          `Krogla z maso $${m}\\ \\mathrm{g}$ prileti vodoravno v leseno klado z maso $${qty(tx(Mb), "kg")}$, ki visi na vrvicah, in v njej obtiči. Klada s kroglo se zaniha in dvigne za $${qty(tx(hcm), "cm")}$. Kolikšna je bila hitrost krogle? Zaokroži na celo število.`,
          num(v, "m/s", 0, [M(Math.sqrt(2 * GZ * (hcm / 100) * ((m / 1000 + Mb) / (m / 1000))), "Kinetična energija se pri trku ne ohrani – za trk uporabi ohranitev gibalne količine."), M(V, "To je hitrost klade s kroglo po trku; iz nje izračunaj še hitrost krogle."), M((Mb / (m / 1000)) * V, "Po trku se giblje skupna masa $m + M$.")]),
          "Razdeli na dva dela: neprožni trk (ohrani se gibalna količina), nato nihanje (ohrani se energija).",
          [dat("m", m, "g"), dat("M", tx(Mb), "kg"), dat("h", tx(hcm), "cm"), K.g],
          ["v"],
          ["\\dfrac{(m + M) V^2}{2} = (m + M) g h", "m v = (m + M) V"],
          [`$V = \\sqrt{2 g h} = \\sqrt{2 \\cdot ${G_TEX} \\cdot ${tx(hcm / 100)}}\\ \\mathrm{m/s} ${res(V, k, "m/s")}$`, `$v = \\dfrac{m + M}{m} V = \\dfrac{${tx(m / 1000 + Mb)}}{${tx(m / 1000)}} \\cdot ${tx(V, k)}\\ \\mathrm{m/s} ${res(v, 0, "m/s")}$`],
        );
      }
      if (kind === "grelnik") {
        const U = 230;
        const R = r.int(20, 60);
        const eta = r.int(75, 95);
        const V = r.dec(0.5, 2, 1);
        const t1 = r.int(8, 25);
        const P = (U * U) / R;
        const tt = (V * cw * (100 - t1)) / ((eta / 100) * P) / 60;
        const ds = mestaZa(tt * 60, 0, (y) => y / 60, 1);
        return T(
          `Grelna žica v kuhalniku vode ima upor $${qty(R, "\\Omega")}$ in je priključena na $230\\ \\mathrm{V}$. Izkoristek kuhalnika je $${eta}\\ \\%$. Koliko minut traja, da $${qty(tx(V), "L")}$ vode z $${t1}\\ ^\\circ\\mathrm{C}$ zavre? ($c_v = 4200\\ \\mathrm{J/(kg\\,K)}$) Zaokroži na eno decimalko.`,
          num(tt, "min", 1, [M((V * cw * (100 - t1)) / P / 60, "Upoštevaj izkoristek: v vodo gre le del električne moči."), M((V * cw * (100 - t1) * (eta / 100)) / P / 60, "Toploto deli z $\\eta P$ – ne množi z izkoristkom."), M(tt * 60, "Rezultat pretvori v minute.")]),
          "Izračunaj električno moč grelca, nato koristno moč ($\\eta P$) in čas za potrebno toploto.",
          [dat("R", R, "\\Omega"), dat("U", 230, "V"), dat("\\eta", eta, "\\%"), dat("V", tx(V), "L"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, "c_v = 4200\\ \\mathrm{J/(kg\\,K)}"],
          ["t"],
          ["P = \\dfrac{U^2}{R}", "Q = m c \\Delta T", "t = \\dfrac{Q}{\\eta P}"],
          [`$P = \\dfrac{230^2}{${R}}\\ \\mathrm{W} ${res(P, mestaZa(P, 1, (y) => (tt * 60 * P) / y, ds), "W")}$`, `$Q = ${tx(V)} \\cdot 4200 \\cdot ${100 - t1}\\ \\mathrm{J} = ${qty(tx(V * cw * (100 - t1), 0), "J")}$`, `$t = \\dfrac{Q}{\\eta P} ${res(tt * 60, ds, "s")} ${res(tt, 1, "min")}$`],
        );
      }
      if (kind === "klanec") {
        const a = r.int(15, 40);
        const k = r.dec(0.05, Math.min(0.4, Math.tan(rad(a)) - 0.08), 2);
        const L = r.dec(2, 20, 1);
        const v = Math.sqrt(2 * GZ * L * (Math.sin(rad(a)) - k * Math.cos(rad(a))));
        return T(
          `Zaboj zdrsne iz mirovanja po $${qty(tx(L), "m")}$ dolgem klancu z naklonom $${a}^\\circ$. Koeficient trenja je $${tx(k)}$. S kolikšno hitrostjo pride na dno? Zaokroži na dve decimalki.`,
          num(v, "m/s", 2, [M(Math.sqrt(2 * GZ * L * Math.sin(rad(a))), "Upoštevaj delo sile trenja."), M(Math.sqrt(2 * GZ * L * (Math.sin(rad(a)) - k)), "Sila podlage na klancu je $mg\\cos\\alpha$."), M(Math.sqrt(2 * GZ * L), "Višinska razlika je $L\\sin\\alpha$, ne $L$.")]),
          "Uporabi energijski zakon: sprememba kinetične energije je enaka delu teže minus delu trenja (ali izračunaj pospešek).",
          [dat("L", tx(L), "m"), `\\alpha = ${a}^\\circ`, `k_{tr} = ${tx(k)}`, K.g],
          ["v"],
          ["h = L\\sin\\alpha", "A_{tr} = k_{tr}\\, m g \\cos\\alpha \\cdot L", "\\dfrac{m v^2}{2} = m g h - A_{tr}"],
          [`$h = L\\sin\\alpha ${res(L * Math.sin(rad(a)), 3, "m")}$`, `$\\dfrac{v^2}{2} = g L(\\sin\\alpha - k_{tr}\\cos\\alpha) ${res(GZ * L * (Math.sin(rad(a)) - k * Math.cos(rad(a))), mestaZa((v * v) / 2, 2, (y) => Math.sqrt(2 * y), 2), "m^2/s^2")}$`, `$v ${res(v, 2, "m/s")}$`],
        );
      }
      const m = r.int(9, 20) * 100;
      const vk = r.int(50, 130);
      const md = r.int(5, 12);
      const c = 460;
      const W = (m * (vk / 3.6) ** 2) / 2;
      const dT = W / (4 * md * c);
      const k = mestaZa(vk / 3.6, 2, (y) => (m * y * y) / 2 / (4 * md * c), 1);
      return T(
        `Avto z maso $${m}\\ \\mathrm{kg}$ zavira s $${vk}\\ \\mathrm{km/h}$ do ustavitve. Vsa kinetična energija se pretvori v notranjo energijo štirih jeklenih zavornih diskov z maso po $${md}\\ \\mathrm{kg}$ ($c = 460\\ \\mathrm{J/(kg\\,K)}$). Za koliko se segrejejo diski? Zaokroži na eno decimalko.`,
        num(dT, "K", 1, [M(W / (md * c), "Energija se porazdeli na štiri diske."), M((m * vk * vk) / 2 / (4 * md * c), "Hitrost pretvori v m/s."), M((m * (vk / 3.6)) / (4 * md * c), "Kinetična energija je $\\frac{m v^2}{2}$.")], { unitAlternatives: ["°C"] }),
        "Izračunaj kinetično energijo avta in jo izenači s toploto, ki jo prejmejo vsi štirje diski.",
        [dat("m", m, "kg"), dat("v", vk, "km/h"), `m_d = 4 \\cdot ${md}\\ \\mathrm{kg}`, "c = 460\\ \\mathrm{J/(kg\\,K)}"],
        ["\\Delta T"],
        ["W_k = \\dfrac{m v^2}{2}", "W_k = m_d c \\Delta T"],
        [`$v = ${vk}\\ \\mathrm{km/h} ${eq(vk / 3.6, k)} ${qty(tx(vk / 3.6, k), "m/s")}$`, `$W_k = \\dfrac{${m} \\cdot (${tx(vk / 3.6, k)})^2}{2}\\ \\mathrm{J} ${res(W, 0, "J")}$`, `$\\Delta T = \\dfrac{W_k}{4 m_d c} ${res(dT, 1, "K")}$`],
      );
    },
  },
  // ---------------- 3. letnik: dušeno in vsiljeno nihanje ----------------
  {
    id: "dod-fiz-ss-duseno-amplituda",
    topics: ["FIZ-SS-3/duseno-in-vsiljeno-nihanje"],
    gen(level, r) {
      const nm = ime(r);
      const S = r.pick([
        { what: "konec letve, vpete v primež,", u: "mm", x: [8, 30], xd: 0, th: [0.2, 0.8], thd: 2, t0: [0.02, 0.1], t0d: 3 },
        { what: "utež na vzmeti", u: "cm", x: [3, 12], xd: 0, th: [2, 8], thd: 1, t0: [0.3, 1.2], t0d: 2 },
        { what: "gugalnica, ki je nihče ne potiska,", u: "cm", x: [40, 120], xd: 0, th: [5, 15], thd: 1, t0: [2, 3.5], t0d: 1 },
        { what: "struna kitare", u: "mm", x: [1, 4], xd: 1, th: [0.5, 2], thd: 1, t0: [0.003, 0.01], t0d: 4 },
        { what: "nihalo stenske ure brez navijanja", u: "cm", x: [4, 10], xd: 0, th: [20, 90], thd: 0, t0: [1, 2], t0d: 1 },
        { what: "karoserija avta z obrabljenimi blažilniki", u: "cm", x: [3, 8], xd: 0, th: [0.5, 1.5], thd: 2, t0: [0.6, 1], t0d: 2 },
      ]);
      const Cap = S.what[0].toUpperCase() + S.what.slice(1);
      const x0 = r.dec(S.x[0], S.x[1], S.xd);
      const th = r.dec(S.th[0], S.th[1], S.thd);
      const ths = qty(tx(th), "s");
      if (level === 1) {
        if (r.next() < 0.5) {
          const k = r.int(1, 4);
          const t = roundHalfUp(k * th, 3);
          const x = x0 / 2 ** k;
          return T(
            `${Cap} niha z začetno amplitudo $${qty(tx(x0), S.u)}$. Zaradi dušenja se amplituda razpolovi vsakih $${ths}$. Kolikšna je amplituda po $${qty(tx(t), "s")}$? Zaokroži na dve decimalki.`,
            num(x, S.u, 2, [M(x0 / (2 * k), "Amplituda se v vsakem razpolovnem času razpolovi: deliš z $2^k$, ne z $2k$."), M(x0 - x, "To je, za koliko se je amplituda zmanjšala; vprašanje sprašuje, kolikšna je še."), M(x0 / 4 ** k, "Razpolavlja se amplituda, ne energija; amplitude ne kvadriraj.")]),
            "Najprej izračunaj, koliko razpolovnih časov je minilo.",
            [dat("x_0(0)", tx(x0), S.u), dat("t_{1/2}", tx(th), "s"), dat("t", tx(t), "s")],
            ["x_0(t)"],
            ["x_0(t) = x_0(0) \\cdot \\left(\\dfrac{1}{2}\\right)^{t/t_{1/2}}"],
            [`$\\dfrac{t}{t_{1/2}} = \\dfrac{${tx(t)}}{${tx(th)}} = ${k}$`, `$x_0(t) = \\dfrac{${tx(x0)}}{2^{${k}}}\\ \\mathrm{${S.u}} = \\dfrac{${tx(x0)}}{${2 ** k}}\\ \\mathrm{${S.u}} ${res(x, 2, S.u)}$`],
          );
        }
        const x1 = roundHalfUp(x0 * r.dec(0.25, 0.8, 2), S.xd + 1);
        const p = (x1 / x0) ** 2 * 100;
        return T(
          `${Cap} niha z amplitudo $${qty(tx(x0), S.u)}$. Čez nekaj časa je zaradi dušenja amplituda le še $${qty(tx(x1), S.u)}$. Koliko odstotkov začetne energije ima nihanje še? Zaokroži na eno decimalko.`,
          num(p, "%", 1, [M((x1 / x0) * 100, "Energija je sorazmerna s kvadratom amplitude, zato razmerje amplitud kvadriraj."), M(100 - p, "To je delež energije, ki se je spremenil v toploto; vprašanje sprašuje, koliko je ostane."), M((x1 / x0) ** 2, "Razmerje pretvori v odstotke (pomnoži s 100 %).")]),
          "Koeficient vzmeti (ali nihala) se ne spremeni, zato energiji primerjaš kar prek amplitud.",
          [dat("x_0", tx(x0), S.u), dat("x_0'", tx(x1), S.u)],
          ["W'/W"],
          ["W = \\dfrac{1}{2} k x_0^2", "\\dfrac{W'}{W} = \\left(\\dfrac{x_0'}{x_0}\\right)^2"],
          [`$\\dfrac{x_0'}{x_0} = \\dfrac{${tx(x1)}}{${tx(x0)}} \\approx ${tx(x1 / x0, 4)}$`, `$\\dfrac{W'}{W} = \\left(\\dfrac{${tx(x1)}}{${tx(x0)}}\\right)^2 \\cdot 100\\ \\% ${res(p, 1, "\\%")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["neceli", "tau", "blazilnik"]);
        if (kind === "neceli") {
          let t;
          do t = r.dec(th * 0.4, th * 3.5, S.thd);
          while (Math.abs(t / th - Math.round(t / th)) < 0.05);
          const e = t / th;
          const p = 0.25 ** e * 100;
          const k = 4 + dodatnaMesta((i) => [0.25 ** roundHalfUp(e, 4 + i) * 100, roundHalfUp(0.5 ** e, 4 + i) ** 2 * 100], p, 1);
          return T(
            `${Cap} niha dušeno: amplituda se razpolovi vsakih $${ths}$. Koliko odstotkov začetne energije ima nihanje še po $${qty(tx(t), "s")}$? Zaokroži na eno decimalko.`,
            num(p, "%", 1, [M(0.5 ** e * 100, "To je delež amplitude; energija je sorazmerna s kvadratom amplitude."), 100 - 50 * e > 1 ? M(100 - 50 * e, "Amplituda ne pojema linearno, ampak v enakih časih za enak faktor.") : null, M(100 - p, "To je delež energije, ki se je spremenil v toploto.")]),
            "Najprej izračunaj, na kolikšen del začetne vrednosti pade amplituda (eksponent ni celo število), nato ta del kvadriraj.",
            [dat("t_{1/2}", tx(th), "s"), dat("t", tx(t), "s")],
            ["W'/W"],
            ["\\dfrac{x_0(t)}{x_0(0)} = \\left(\\dfrac{1}{2}\\right)^{t/t_{1/2}}", "\\dfrac{W'}{W} = \\left(\\dfrac{x_0(t)}{x_0(0)}\\right)^2"],
            [`$\\dfrac{t}{t_{1/2}} = \\dfrac{${tx(t)}}{${tx(th)}} \\approx ${tx(e, k)}$`, `$\\dfrac{x_0(t)}{x_0(0)} = 0{,}5^{${tx(e, k)}} \\approx ${tx(0.5 ** e, k)}$`, `$\\dfrac{W'}{W} = (${tx(0.5 ** e, k)})^2 \\cdot 100\\ \\% ${res(p, 1, "\\%")}$`],
          );
        }
        if (kind === "tau") {
          const x1 = roundHalfUp(x0 * r.dec(0.1, 0.7, 2), S.xd + 1);
          const tau = th;
          const t = tau * Math.log(x0 / x1);
          const k = mestaZa(x0 / x1, 4, (y) => tau * Math.log(y), 2);
          return T(
            `${Cap} niha z začetno amplitudo $${qty(tx(x0), S.u)}$. Amplituda pojema po zakonu $x_0(t) = x_0(0)\\, e^{-t/\\tau}$ s karakterističnim časom $\\tau = ${ths}$. Čez koliko časa je amplituda le še $${qty(tx(x1), S.u)}$? Zaokroži na dve decimalki.`,
            num(t, "s", 2, [M(tau * Math.log10(x0 / x1), "Osnova je $e$, zato uporabi naravni logaritem $\\ln$."), M(tau * Math.log2(x0 / x1), "$\\tau$ ni razpolovni čas; v zakonu z osnovo $e$ uporabi $\\ln$."), M(tau * (x1 / x0), "Logaritmiraj obe strani enačbe in izrazi $t$.")]),
            "Enačbo deli z $x_0(0)$ in logaritmiraj z naravnim logaritmom.",
            [dat("x_0(0)", tx(x0), S.u), dat("x_0(t)", tx(x1), S.u), dat("\\tau", tx(tau), "s")],
            ["t"],
            ["x_0(t) = x_0(0)\\, e^{-t/\\tau}", "t = \\tau \\ln\\dfrac{x_0(0)}{x_0(t)}"],
            [`$\\dfrac{x_0(0)}{x_0(t)} = \\dfrac{${tx(x0)}}{${tx(x1)}} \\approx ${tx(x0 / x1, k)}$`, `$t = ${tx(tau)}\\ \\mathrm{s} \\cdot \\ln ${tx(x0 / x1, k)} ${res(t, 2, "s")}$`],
          );
        }
        const k = r.int(15, 40);
        const a0 = r.dec(3, 6, 1);
        const a1 = r.dec(0.5, a0 * 0.8, 1);
        const W0 = 0.5 * k * 1000 * (a0 / 100) ** 2;
        const W1 = 0.5 * k * 1000 * (a1 / 100) ** 2;
        const Q = W0 - W1;
        const d = 3 + dodatnaMesta((e) => roundHalfUp(W0, 3 + e) - roundHalfUp(W1, 3 + e), Q, 2);
        return T(
          `${nm} zapelje čez grbino. Vzmet ob kolesu ima koeficient $${k}\\ \\mathrm{kN/m}$, karoserija ob njej zaniha z amplitudo $${qty(tx(a0), "cm")}$, po enem nihaju pa je amplituda zaradi blažilnika le še $${qty(tx(a1), "cm")}$. Koliko energije se je v tem nihaju spremenilo v toploto? Zaokroži na dve decimalki.`,
          num(Q, "J", 2, [M(0.5 * k * 1000 * ((a0 - a1) / 100) ** 2, "Odšteti moraš energiji, ne amplitudi: $W = \\frac{1}{2} k x_0^2$ za vsako amplitudo posebej."), M(Q * 1e4, "Amplitudi pretvori v metre."), M(Q / 1000, "Koeficient pretvori v N/m ($1\\ \\mathrm{kN/m} = 1000\\ \\mathrm{N/m}$).")]),
          "Izračunaj energijo nihanja pred nihajem in po njem; razlika se je spremenila v toploto.",
          [dat("k", k, "kN/m"), dat("x_0", tx(a0), "cm"), dat("x_0'", tx(a1), "cm")],
          ["Q"],
          ["W = \\dfrac{1}{2} k x_0^2", "Q = W - W'"],
          [`$k = ${k}\\,000\\ \\mathrm{N/m}$`, `$W = \\dfrac{1}{2} \\cdot ${k}\\,000 \\cdot (${tx(a0 / 100)})^2\\ \\mathrm{J} ${res(W0, d, "J")}$`, `$W' = \\dfrac{1}{2} \\cdot ${k}\\,000 \\cdot (${tx(a1 / 100)})^2\\ \\mathrm{J} ${res(W1, d, "J")}$`, `$Q = W - W' ${res(Q, 2, "J")}$`],
        );
      }
      if (r.next() < 0.5) {
        const t = r.dec(th * 0.8, th * 3, S.thd);
        const x1 = roundHalfUp(x0 * 0.5 ** (t / th), S.xd + 1);
        if (x1 <= 0 || x1 >= x0) return null;
        const thx = (t * Math.LN2) / Math.log(x0 / x1);
        const k = mestaZa(x0 / x1, 4, (y) => (t * Math.LN2) / Math.log(y), 2);
        return T(
          `${nm} s kamero posname dušeno nihanje: ${S.what} ima na začetku amplitudo $${qty(tx(x0), S.u)}$, po $${qty(tx(t), "s")}$ pa le še $${qty(tx(x1), S.u)}$. Kolikšen je razpolovni čas amplitude? Zaokroži na dve decimalki.`,
          num(thx, "s", 2, [M((t * x0) / (2 * (x0 - x1)), "Amplituda ne pojema linearno; uporabi eksponentni zakon in logaritem."), M((t * Math.log(x0 / x1)) / Math.LN2, "Si obrnil ulomek? $t_{1/2} = t \\ln 2 / \\ln(x_0(0)/x_0(t))$."), M(t / Math.log(x0 / x1), "To je karakteristični čas $\\tau$; razpolovni čas je $\\tau \\ln 2$.")]),
          "Zapiši $\\dfrac{x_0(t)}{x_0(0)} = \\left(\\dfrac{1}{2}\\right)^{t/t_{1/2}}$, logaritmiraj in izrazi $t_{1/2}$.",
          [dat("x_0(0)", tx(x0), S.u), dat("x_0(t)", tx(x1), S.u), dat("t", tx(t), "s")],
          ["t_{1/2}"],
          ["\\dfrac{x_0(t)}{x_0(0)} = \\left(\\dfrac{1}{2}\\right)^{t/t_{1/2}}", "t_{1/2} = \\dfrac{t \\ln 2}{\\ln\\big(x_0(0)/x_0(t)\\big)}"],
          [`$\\dfrac{x_0(0)}{x_0(t)} = \\dfrac{${tx(x0)}}{${tx(x1)}} \\approx ${tx(x0 / x1, k)}$`, `$t_{1/2} = \\dfrac{${tx(t)} \\cdot \\ln 2}{\\ln ${tx(x0 / x1, k)}}\\ \\mathrm{s} ${res(thx, 2, "s")}$`],
        );
      }
      const t0 = r.dec(S.t0[0], S.t0[1], S.t0d);
      const lost = (1 - 0.25 ** (t0 / th)) * 100;
      const e = t0 / th;
      const k = 4 + dodatnaMesta((i) => [roundHalfUp(0.25 ** e, 4 + i), roundHalfUp(0.5 ** e, 4 + i) ** 2, 0.25 ** roundHalfUp(e, 4 + i)].map((y) => (1 - y) * 100), lost, 1);
      return T(
        `${Cap} niha z nihajnim časom $${qty(tx(t0), "s")}$, amplituda pa se zaradi dušenja razpolovi v $${ths}$. Koliko odstotkov energije, ki jo nihanje še ima, se v enem nihaju spremeni v toploto? Zaokroži na eno decimalko.`,
        num(lost, "%", 1, [M((1 - 0.5 ** (t0 / th)) * 100, "To je, za koliko odstotkov pade amplituda; energija je sorazmerna s kvadratom amplitude."), M(0.25 ** (t0 / th) * 100, "To je delež energije, ki ostane; vprašanje sprašuje po izgubljenem delu."), M(Math.min(100, (100 * t0) / th), "Pojemanje ni linearno; amplituda se v vsakem nihaju zmanjša za enak faktor.")]),
        "Izračunaj, koliko nihajev je v enem razpolovnem času, in iz tega faktor, s katerim se amplituda pomnoži v enem nihaju.",
        [dat("t_0", tx(t0), "s"), dat("t_{1/2}", tx(th), "s")],
        ["\\Delta W / W"],
        ["\\dfrac{x_0'}{x_0} = \\left(\\dfrac{1}{2}\\right)^{t_0/t_{1/2}}", "\\dfrac{W'}{W} = \\left(\\dfrac{x_0'}{x_0}\\right)^2", "\\dfrac{\\Delta W}{W} = 1 - \\dfrac{W'}{W}"],
        [
          `$\\dfrac{t_0}{t_{1/2}} = \\dfrac{${tx(t0)}}{${tx(th)}} \\approx ${tx(e, k)}$`,
          `$\\dfrac{x_0'}{x_0} = 0{,}5^{${tx(e, k)}} \\approx ${tx(0.5 ** e, k)}$`,
          `$\\dfrac{W'}{W} = (${tx(0.5 ** e, k)})^2 \\approx ${tx(0.25 ** e, k)}$`,
          `$\\dfrac{\\Delta W}{W} = (1 - ${tx(0.25 ** e, k)}) \\cdot 100\\ \\% ${res(lost, 1, "\\%")}$`,
        ],
      );
    },
  },
  {
    id: "dod-fiz-ss-lastna-frekvenca",
    topics: ["FIZ-SS-3/duseno-in-vsiljeno-nihanje"],
    gen(level, r) {
      const nm = ime(r);
      const w = Math.PI * 2;
      if (level === 1) {
        if (r.next() < 0.65) {
          const S = r.pick([
            { txt: (m, k) => `Utež z maso $${qty(tx(m), "kg")}$ visi na vzmeti s koeficientom $${k}\\ \\mathrm{N/m}$.`, m: () => r.dec(0.1, 2, 2), k: () => r.int(10, 400), ku: "N/m", kf: 1 },
            { txt: (m, k) => `Na eno kolo avtomobila odpade masa $${m}\\ \\mathrm{kg}$, vzmet ob tem kolesu pa ima koeficient $${k}\\ \\mathrm{kN/m}$.`, m: () => r.int(25, 45) * 10, k: () => r.int(15, 40), ku: "kN/m", kf: 1000 },
            { txt: (m, k) => `Pralni stroj z maso $${m}\\ \\mathrm{kg}$ stoji na gumijastih nogicah, ki skupaj delujejo kot vzmet s koeficientom $${k}\\ \\mathrm{kN/m}$.`, m: () => r.int(55, 90), k: () => r.int(20, 120), ku: "kN/m", kf: 1000 },
          ]);
          const m = S.m();
          const k = S.k();
          const nu = Math.sqrt((k * S.kf) / m) / w;
          return T(
            `${S.txt(m, k)} Kolikšna je lastna frekvenca tega nihala? Zaokroži na dve decimalki.`,
            num(nu, "Hz", 2, [M(Math.sqrt((k * S.kf) / m), "To je kotna frekvenca $\\omega_0$; deli jo še z $2\\pi$."), M(w * Math.sqrt((k * S.kf) / m), "Lastna frekvenca je $\\frac{1}{2\\pi}\\sqrt{k/m}$, faktor $2\\pi$ je v imenovalcu."), S.kf > 1 ? M(Math.sqrt(k / m) / w, "Koeficient pretvori v N/m.") : M(Math.sqrt(m / k) / w, "Pod korenom je $k/m$, ne $m/k$.")]),
            "Lastno frekvenco nihala na vzmeti določata le masa in koeficient vzmeti.",
            [dat("m", tx(m), "kg"), dat("k", k, S.ku)],
            ["\\nu_0"],
            ["\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m}}"],
            [S.kf > 1 ? `$k = ${k}\\,000\\ \\mathrm{N/m}$` : `$\\dfrac{k}{m} = \\dfrac{${k}}{${tx(m)}}\\ \\mathrm{s^{-2}} ${res(k / m, mestaZa(k / m, 2, (y) => Math.sqrt(y) / w, 2), "s^{-2}")}$`, `$\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${S.kf > 1 ? `${k}\\,000` : k}}{${tx(m)}}}\\ \\mathrm{Hz} ${res(nu, 2, "Hz")}$`],
          );
        }
        const S = r.pick([
          { obj: "gugalnico", pr: "jo", N: [3, 8], t0: [2, 3.5] },
          { obj: "leseno brv", pr: "jo", N: [10, 30], t0: [0.3, 0.7] },
          { obj: "konec ravnila, vpetega na rob mize,", pr: "ga", N: [20, 50], t0: [0.04, 0.1] },
          { obj: "utež na vzmeti", pr: "jo", N: [10, 20], t0: [0.4, 1.2] },
        ]);
        const N = r.int(S.N[0], S.N[1]);
        const t = roundHalfUp(N * r.dec(S.t0[0], S.t0[1], 3), 1);
        const nu = N / t;
        return T(
          `${nm} sune ${S.obj} in ${S.pr} pusti prosto nihati. S štoparico izmeri, da naredi $${N}$ ${N <= 4 ? "nihaje" : "nihajev"} v $${qty(tx(t), "s")}$. Kolikšna je lastna frekvenca? Zaokroži na dve decimalki.`,
          num(nu, "Hz", 2, [M(t / N, "To je nihajni čas; frekvenca je njegova obratna vrednost."), M(N * t, "Frekvenca je število nihajev, deljeno s časom.")]),
          "Prosto nihalo niha s svojo lastno frekvenco. Frekvenca pove, koliko nihajev naredi v eni sekundi.",
          [`N = ${N}`, dat("t", tx(t), "s")],
          ["\\nu_0"],
          ["\\nu_0 = \\dfrac{N}{t}"],
          [`Telo niha prosto, zato je izmerjena frekvenca lastna frekvenca.`, `$\\nu_0 = \\dfrac{${N}}{${qty(tx(t), "s")}} ${res(nu, 2, "Hz")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["brv", "obrati", "lc"]);
        if (kind === "brv") {
          const F = r.dec(0.5, 3, 1);
          const x = r.dec(1, 6, 1);
          const m = r.int(10, 60) * 100;
          const k = (F * 1000) / (x / 1000);
          const nu = Math.sqrt(k / m) / w;
          const kk = mestaZa(k, 0, (y) => Math.sqrt(y / m) / w, 2);
          return T(
            `Ko na sredino brvi položijo breme s težo $${qty(tx(F), "kN")}$, se brv povesi za $${qty(tx(x), "mm")}$. Nihajoči del brvi ima maso $${m}\\ \\mathrm{kg}$. Kolikšna je lastna frekvenca brvi? Zaokroži na dve decimalki.`,
            num(nu, "Hz", 2, [M(nu / Math.sqrt(1000), "Silo pretvori v N in poves v m, preden izračunaš koeficient."), M(Math.sqrt(k / m), "To je kotna frekvenca; deli jo še z $2\\pi$."), M(w * Math.sqrt(m / k), "To je nihajni čas $t_0$; frekvenca je njegova obratna vrednost.")]),
            "Brv se upogiba kot vzmet: iz sile in povesa najprej izračunaj njen koeficient.",
            [dat("F", tx(F), "kN"), dat("x", tx(x), "mm"), dat("m", m, "kg")],
            ["\\nu_0"],
            ["k = \\dfrac{F}{x}", "\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m}}"],
            [`$k = \\dfrac{${tx(F * 1000)}\\ \\mathrm{N}}{${tx(x / 1000)}\\ \\mathrm{m}} ${res(k, kk, "N/m")}$`, `$\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${tx(k, kk)}}{${m}}}\\ \\mathrm{Hz} ${res(nu, 2, "Hz")}$`],
          );
        }
        if (kind === "obrati") {
          const m = r.int(55, 90);
          const k = r.int(20, 120);
          const nu = Math.sqrt((k * 1000) / m) / w;
          const rpm = nu * 60;
          const d = mestaZa(nu, 3, (y) => y * 60, 0);
          return T(
            `Pralni stroj z maso $${m}\\ \\mathrm{kg}$ stoji na nogicah, ki delujejo kot vzmet s koeficientom $${k}\\ \\mathrm{kN/m}$. Neenakomerno razporejeno perilo stroj trese s frekvenco vrtenja bobna. Pri koliko obratih na minuto se stroj najbolj strese? Zaokroži na celo število.`,
            num(rpm, "min⁻¹", 0, [M(nu, "To je frekvenca v obratih na sekundo; pretvori v obrate na minuto."), M(Math.sqrt((k * 1000) / m) * 60, "To je kotna frekvenca; deli jo še z $2\\pi$."), M(Math.sqrt(k / m) / w * 60, "Koeficient pretvori v N/m.")], { unitAlternatives: ["/min", "obr/min", "obratov na minuto", "1/min", "min-1", "min^-1"] }),
            "Stroj se najbolj strese v resonanci, ko je frekvenca vrtenja enaka lastni frekvenci stroja na nogicah.",
            [dat("m", m, "kg"), dat("k", k, "kN/m")],
            ["n"],
            ["\\nu = \\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m}}", "n = 60\\ \\mathrm{s/min} \\cdot \\nu"],
            [`$\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${k}\\,000}{${m}}}\\ \\mathrm{Hz} ${res(nu, d, "Hz")}$`, `Resonanca: $\\nu = \\nu_0$.`, `$n = 60 \\cdot ${tx(nu, d)}\\ \\mathrm{min^{-1}} ${res(rpm, 0, "min^{-1}")}$`],
          );
        }
        const L = r.dec(0.5, 10, 1);
        const Cn = r.int(2, 100);
        const nu = 1 / (w * Math.sqrt(L * 1e-3 * Cn * 1e-9)) / 1000;
        return T(
          `Nihajni krog v ${r.pick(["starem radiu za dolge valove", "kovinskem detektorju", "induktivnem polnilniku", "šolskem poskusu"])} ima tuljavo z induktivnostjo $${qty(tx(L), "mH")}$ in kondenzator s kapaciteto $${Cn}\\ \\mathrm{nF}$. Pri kateri frekvenci vzbujanja zaniha v resonanci? Rezultat zapiši v kHz in zaokroži na eno decimalko.`,
          num(nu, "kHz", 1, [M(1 / Math.sqrt(L * 1e-3 * Cn * 1e-9) / 1000, "To je kotna frekvenca; deli jo še z $2\\pi$."), M(nu * 1000, "Rezultat pretvori v kHz."), M(1 / (w * L * 1e-3 * Cn * 1e-9) / 1000, "Pod korenom je zmnožek $LC$.")]),
          "Resonanca nastopi, ko je frekvenca vzbujanja enaka lastni frekvenci kroga. Enote pretvori v H in F.",
          [dat("L", tx(L), "mH"), dat("C", Cn, "nF")],
          ["\\nu_0"],
          ["\\nu_0 = \\dfrac{1}{2\\pi\\sqrt{LC}}"],
          [`$LC = ${sci(L * 1e-3, 2)}\\ \\mathrm{H} \\cdot ${sci(Cn * 1e-9, 2)}\\ \\mathrm{F} ${resPot(L * 1e-3 * Cn * 1e-9, 3, (y) => 1 / (w * Math.sqrt(y)) / 1000, 1, "s^2")}$`, `$\\nu_0 = \\dfrac{1}{2\\pi\\sqrt{LC}} ${res(nu * 1000, mestaZa(nu * 1000, 0, (y) => y / 1000, 1), "Hz")} ${eq(nu, 1)} ${qty(tx(nu, 1), "kHz")}$`],
        );
      }
      const kind = r.pick(["trsa", "potniki", "postaja"]);
      if (kind === "trsa") {
        const m = r.int(10, 50) * 100;
        const nu0 = r.dec(1.6, 2.4, 2);
        const k = roundHalfUp((m * (w * nu0) ** 2) / 1000, 0);
        const nuR = Math.sqrt((k * 1000) / m) / w;
        const nuT = r.pick([3, 3.5, 4]);
        const f = (nuT / nuR) ** 2;
        const d = mestaZa(nuR, 3, (y) => (nuT / y) ** 2, 2);
        return T(
          `Brv z maso $${m}\\ \\mathrm{kg}$ se upogiba kot vzmet s koeficientom $${k}\\ \\mathrm{kN/m}$. Da je pešci ne bi poganjali v resonanci, mora biti njena lastna frekvenca vsaj $${qty(tx(nuT), "Hz")}$. Kolikokrat večji mora postati koeficient brvi? Zaokroži na dve decimalki.`,
          num(f, "", 2, [M(nuT / nuR, "Frekvenca je sorazmerna s $\\sqrt{k}$, zato razmerje frekvenc kvadriraj."), M(Math.sqrt(nuT / nuR), "Iz $\\nu_0 \\propto \\sqrt{k}$ sledi $k \\propto \\nu_0^2$, ne $\\sqrt{\\nu_0}$.")]),
          "Najprej izračunaj sedanjo lastno frekvenco. Ker je $\\nu_0 \\propto \\sqrt{k}$, je $k \\propto \\nu_0^2$.",
          [dat("m", m, "kg"), dat("k", k, "kN/m"), dat("\\nu_0'", tx(nuT), "Hz")],
          ["k'/k"],
          ["\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m}}", "\\dfrac{k'}{k} = \\left(\\dfrac{\\nu_0'}{\\nu_0}\\right)^2"],
          [`$\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${k}\\,000}{${m}}}\\ \\mathrm{Hz} \\approx ${qty(tx(nuR, d), "Hz")}$`, `$\\dfrac{k'}{k} = \\left(\\dfrac{${tx(nuT)}}{${tx(nuR, d)}}\\right)^2 ${eq(f, 2)} ${tx(f, 2)}$`],
        );
      }
      if (kind === "potniki") {
        const m = r.int(25, 45) * 10;
        const k = r.int(15, 40);
        const dm = r.int(4, 16) * 10;
        const nu1 = Math.sqrt((k * 1000) / (m + dm)) / w;
        return T(
          `Na eno kolo praznega avtomobila odpade masa $${m}\\ \\mathrm{kg}$, vzmet ob kolesu ima koeficient $${k}\\ \\mathrm{kN/m}$. ${nm} naloži v avto prtljago in potnike, tako da se masa na to kolo poveča za $${dm}\\ \\mathrm{kg}$. Kolikšna je zdaj lastna frekvenca nihanja ob tem kolesu? Zaokroži na dve decimalki.`,
          num(nu1, "Hz", 2, [M(Math.sqrt((k * 1000) / m) / w, "Upoštevaj, da se je masa povečala."), M(Math.sqrt((k * 1000) / dm) / w, "Niha vsa masa: prazen avto skupaj s tovorom."), M(Math.sqrt((k * 1000) / (m + dm)), "To je kotna frekvenca; deli jo še z $2\\pi$.")]),
          "Vzmet ostane ista, niha pa večja masa: sešteješ maso praznega avta in tovora.",
          [dat("m", m, "kg"), dat("\\Delta m", dm, "kg"), dat("k", k, "kN/m")],
          ["\\nu_0'"],
          ["m' = m + \\Delta m", "\\nu_0' = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m'}}"],
          [`$m' = ${m} + ${dm}\\ \\mathrm{kg} = ${m + dm}\\ \\mathrm{kg}$`, `$\\nu_0' = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${k}\\,000}{${m + dm}}}\\ \\mathrm{Hz} ${res(nu1, 2, "Hz")}$`],
        );
      }
      const FM = r.next() < 0.5;
      const f = FM ? r.dec(88, 108, 1) : r.int(55, 160) * 10;
      const L = FM ? r.dec(0.1, 1, 2) : r.int(10, 50) * 10;
      const fHz = FM ? f * 1e6 : f * 1e3;
      const LH = L * 1e-6;
      const Cp = 1 / (w * w * fHz * fHz * LH) * 1e12;
      return T(
        `${nm} nastavlja nihajni krog radijskega sprejemnika na postajo, ki oddaja s frekvenco $${qty(tx(f), FM ? "MHz" : "kHz")}$. Tuljava ima induktivnost $${qty(tx(L), "\\mathrm{\\mu H}")}$. Kolikšna mora biti kapaciteta kondenzatorja? Rezultat zapiši v pF in zaokroži na eno decimalko.`,
        num(Cp, "pF", 1, [M(1 / (w * fHz * fHz * LH) * 1e12, "Ko kvadriraš $2\\pi$, dobiš $4\\pi^2$."), M(1 / (fHz * fHz * LH) * 1e12, "Pozabil si na faktor $4\\pi^2$."), M(1 / (w * w * fHz * LH) * 1e12, "Frekvenco je treba kvadrirati.")]),
        "Krog sprejme postajo, ko je njegova lastna frekvenca enaka frekvenci postaje. Enačbo kvadriraj in izrazi $C$.",
        [dat("\\nu", tx(f), FM ? "MHz" : "kHz"), dat("L", tx(L), "\\mathrm{\\mu H}")],
        ["C"],
        ["\\nu_0 = \\dfrac{1}{2\\pi\\sqrt{LC}}", "C = \\dfrac{1}{4\\pi^2 \\nu^2 L}"],
        [`Resonanca: $\\nu_0 = \\nu = ${qty(sci(fHz, 3), "Hz")}$`, `$C = \\dfrac{1}{4\\pi^2 \\cdot (${sci(fHz, 3)})^2 \\cdot ${sci(LH, 2)}}\\ \\mathrm{F} ${resPot(Cp * 1e-12, 3, (y) => y * 1e12, 1, "F")}$`, `$C ${res(Cp, 1, "pF")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-resonanca-pojmi",
    topics: ["FIZ-SS-3/duseno-in-vsiljeno-nihanje"],
    gen(level, r) {
      const nm = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const S = r.pick([
            { a: "Brv ima lastno frekvenco", q: "Čez njo gre skupina pohodnikov v enakem ritmu. Pri kateri frekvenci korakov se brv najbolj zaziblje?", lo: 1.5, hi: 2.5, d: 1 },
            { a: "Gugalnica ima lastno frekvenco", q: `${nm} jo potiska v enakomernem ritmu. Pri kateri frekvenci potiskanja bo amplituda največja?`, lo: 0.3, hi: 0.6, d: 2 },
            { a: "Pralni stroj na nogicah ima lastno frekvenco", q: "Pri kateri frekvenci vrtenja bobna se stroj najbolj strese?", lo: 4, hi: 12, d: 1 },
            { a: "Vzvratno ogledalo v avtu ima lastno frekvenco", q: "Pri kateri frekvenci tresljajev motorja se ogledalo najbolj trese?", lo: 15, hi: 40, d: 0 },
            { a: "Utež na vzmeti ima lastno frekvenco", q: `${nm} vzmet zgoraj periodično vleče gor in dol. Pri kateri frekvenci bo amplituda uteži največja?`, lo: 0.8, hi: 3, d: 1 },
          ]);
          const nu0 = r.dec(S.lo, S.hi, S.d);
          const o = (x) => `${plain(x, S.d)} Hz`;
          return T(
            `${S.a} $${qty(tx(nu0, S.d), "Hz")}$. ${S.q}`,
            choice(r, o(nu0), [
              [o(nu0 * 0.6), "Daleč pod lastno frekvenco nihalo sledi sili z majhno amplitudo."],
              [o(nu0 * 1.5), "Višja frekvenca vzbujevalnika ne pomeni večje amplitude; nad lastno frekvenco nihalo ne dohaja sile."],
              ["Pri vseh frekvencah enako", "Amplituda vsiljenega nihanja je odvisna od tega, kako blizu je frekvenca vzbujevalnika lastni frekvenci."],
            ]),
            "Pomisli, kdaj vzbujevalnik potiska vedno v smeri gibanja in nihalu v vsakem nihaju doda energijo.",
            [dat("\\nu_0", tx(nu0, S.d), "Hz")],
            ["\\nu"],
            ["\\nu = \\nu_0 \\Rightarrow \\text{resonanca}"],
            ["Amplituda vsiljenega nihanja je največja, ko je frekvenca vzbujevalnika enaka lastni frekvenci (resonanca).", `$\\nu = \\nu_0 = ${qty(tx(nu0, S.d), "Hz")}$`],
          );
        }
        const nu0 = r.dec(0.5, 5, 1);
        let nu;
        do nu = r.dec(0.3, 8, 1);
        while (Math.abs(nu - nu0) < 0.4);
        const [S, pr] = r.pick([["utež na vzmeti", "jo"], ["nitno nihalo", "ga"], ["kovinsko ploščico na vzmeti", "jo"]]);
        return T(
          `${nm} pritrdi ${S} z lastno frekvenco $${qty(tx(nu0), "Hz")}$ na motorček, ki ${pr} poganja s frekvenco $${qty(tx(nu), "Hz")}$. S kolikšno frekvenco niha nihalo, ko se nihanje ustali? Zaokroži na eno decimalko.`,
          num(nu, "Hz", 1, [M(nu0, "Lastna frekvenca velja le za prosto nihalo; vsiljeno nihalo sledi vzbujevalniku."), M((nu + nu0) / 2, "Frekvenci se ne povprečita; ustaljeno nihanje ima frekvenco vzbujevalnika."), M(Math.abs(nu - nu0), "Razlika frekvenc vpliva le na amplitudo, ne na frekvenco nihanja.")]),
          "Razlikuj prosto in vsiljeno nihanje: kaj določa frekvenco, ko motorček ves čas poganja nihalo?",
          [dat("\\nu_0", tx(nu0), "Hz"), dat("\\nu_{vz}", tx(nu), "Hz")],
          ["\\nu"],
          ["\\text{vsiljeno nihanje: } \\nu = \\nu_{vz}"],
          ["Po prehodnem času vsiljeno nihalo niha s frekvenco vzbujevalnika, ne s svojo lastno.", `$\\nu = \\nu_{vz} = ${qty(tx(nu), "Hz")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["gugalnica", "cas", "energija"]);
        if (kind === "gugalnica") {
          const l = r.dec(1.5, 3, 1);
          const t0 = 2 * Math.PI * Math.sqrt(l / GZ);
          return T(
            `${nm} potiska prijatelja na gugalnici z vrvmi dolžine $${qty(tx(l), "m")}$. Na koliko sekund mora potiskati, da gugalnico poganja v resonanci z enim potiskom na nihaj? Gugalnico obravnavaj kot matematično nihalo z majhnimi odmiki. Zaokroži na dve decimalki.`,
            num(t0, "s", 2, [M(t0 / 2, "En nihaj je gibanje tja in nazaj; potiskaš enkrat na cel nihaj."), M(1 / t0, "To je frekvenca; vprašanje sprašuje po času med potiski."), M(2 * Math.PI * Math.sqrt(GZ / l), "Pod korenom je $l/g$, ne $g/l$.")]),
            "V resonanci je frekvenca potiskanja enaka lastni frekvenci gugalnice, torej je čas med potiski enak njenemu nihajnemu času.",
            [dat("l", tx(l), "m"), K.g],
            ["t_0"],
            ["t_0 = 2\\pi\\sqrt{\\dfrac{l}{g}}", "\\nu = \\nu_0"],
            ["Resonanca: čas med potiski je enak nihajnemu času gugalnice.", `$t_0 = 2\\pi\\sqrt{\\dfrac{${tx(l)}}{${G_TEX}}}\\ \\mathrm{s} ${res(t0, 2, "s")}$`],
          );
        }
        if (kind === "cas") {
          const t0 = r.dec(0.5, 3, 1);
          const a0 = r.int(4, 12) * 2;
          const o = (x) => `${plain(x, 2)} s`;
          return T(
            `${nm} meri nihajni čas šibko dušenega nihala. Ko je amplituda $${a0}\\ \\mathrm{cm}$, je nihajni čas $${qty(tx(t0), "s")}$. Kolikšen je nihajni čas, ko amplituda zaradi dušenja pade na $${a0 / 2}\\ \\mathrm{cm}$?`,
            choice(r, `Približno ${o(t0)}`, [
              [`Približno ${o(t0 / 2)}`, "Nihajni čas harmoničnega nihala ni odvisen od amplitude; dušeno nihalo niha z manjšim odmikom, a skoraj v istem ritmu."],
              [`Približno ${o(t0 * 2)}`, "Ko amplituda pada, se nihanje ne upočasni; nihajni čas ostane skoraj enak."],
              [`Približno ${o(t0 / Math.SQRT2)}`, "Nihajni čas ni odvisen od amplitude, zato se ne spremeni s korenom amplitude."],
            ]),
            "Spomni se, od česa je odvisen nihajni čas nihala na vzmeti ali matematičnega nihala.",
            [dat("x_0", a0, "cm"), dat("x_0'", a0 / 2, "cm"), dat("t_0", tx(t0), "s")],
            ["t_0'"],
            ["t_0 = 2\\pi\\sqrt{\\dfrac{m}{k}}"],
            ["V formuli za nihajni čas ni amplitude.", `Pri šibkem dušenju ostane $t_0' \\approx t_0 = ${qty(tx(t0), "s")}$.`],
          );
        }
        const W = r.dec(0.5, 20, 1);
        const f = r.pick([2, 3, 4]);
        const o = (x) => `${plain(x, 2)} J`;
        return T(
          `Dušeno nihalo ima energijo $${qty(tx(W), "J")}$. Čez nekaj časa amplituda pade na ${f === 2 ? "polovico" : f === 3 ? "tretjino" : "četrtino"} začetne. Koliko energije ima nihalo takrat?`,
          choice(r, o(W / f ** 2), [
            [o(W / f), "Energija je sorazmerna s kvadratom amplitude, ne z amplitudo."],
            [o(W - W / f ** 2), "To je energija, ki se je spremenila v toploto; vprašanje sprašuje, koliko je ostane."],
            [o(W / f ** 3), "Energija nihala je $\\frac{1}{2} k x_0^2$: amplituda je na kvadrat, ne na tretjo potenco."],
          ]),
          "Zapiši energijo nihala z amplitudo in pomisli, kaj se zgodi, ko amplitudo deliš " + sz(f) + " $" + f + "$.",
          [dat("W", tx(W), "J"), `x_0' = x_0 / ${f}`],
          ["W'"],
          ["W = \\dfrac{1}{2} k x_0^2", "\\dfrac{W'}{W} = \\left(\\dfrac{x_0'}{x_0}\\right)^2"],
          [`$\\dfrac{W'}{W} = \\left(\\dfrac{1}{${f}}\\right)^2 = \\dfrac{1}{${f * f}}$`, `$W' = \\dfrac{${tx(W)}\\ \\mathrm{J}}{${f * f}} ${res(W / f ** 2, 2, "J")}$`],
        );
      }
      if (r.next() < 0.5) {
        const m = r.int(15, 60) * 100;
        const nuT = r.dec(1.6, 2.4, 2);
        const k = roundHalfUp((m * (2 * Math.PI * nuT) ** 2) / 1000, 0);
        const nu0 = Math.sqrt((k * 1000) / m) / (2 * Math.PI);
        const s = r.dec(0.6, 0.8, 2);
        const d = mestaZa(nu0, 3, (y) => y * s, 2);
        const v = nu0 * s;
        return T(
          `Brv z maso $${m}\\ \\mathrm{kg}$ se upogiba kot vzmet s koeficientom $${k}\\ \\mathrm{kN/m}$. ${nm} hodi čeznjo s koraki, dolgimi $${qty(tx(s), "m")}$, in vsak korak brv malo potisne. Pri kolikšni hitrosti hoje koraki poganjajo brv v resonanci? Zaokroži na dve decimalki.`,
          num(v, "m/s", 2, [M(s / nu0, "Frekvenca korakov je število korakov na sekundo: $v = \\nu \\cdot s$."), M(s * Math.sqrt((k * 1000) / m), "Kotna frekvenca ni frekvenca; deli jo še z $2\\pi$."), M(nu0 * s * 3.6, "Rezultat zapiši v m/s.")]),
          "Najprej izračunaj lastno frekvenco brvi. V resonanci je frekvenca korakov enaka lastni frekvenci.",
          [dat("m", m, "kg"), dat("k", k, "kN/m"), dat("s", tx(s), "m")],
          ["v"],
          ["\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{k}{m}}", "v = \\nu_0\\, s"],
          [`$\\nu_0 = \\dfrac{1}{2\\pi}\\sqrt{\\dfrac{${k}\\,000}{${m}}}\\ \\mathrm{Hz} \\approx ${qty(tx(nu0, d), "Hz")}$`, `Resonanca: ${nm} naredi $${tx(nu0, d)}$ koraka na sekundo.`, `$v = ${tx(nu0, d)}\\ \\mathrm{s^{-1}} \\cdot ${qty(tx(s), "m")} ${res(v, 2, "m/s")}$`],
        );
      }
      const Q = r.pick([
        {
          q: `${nm} je pri avtu zamenjal${g(nm, "", "a")} obrabljene blažilnike z novimi, ki bolj dušijo. Kako se spremeni resonančni vrh nihanja karoserije na valoviti cesti?`,
          ok: "Vrh je nižji in širši.",
          wrong: [
            ["Vrh je višji in ožji.", "Visok in ozek vrh ima šibko dušenje; novi blažilniki dušijo močneje."],
            ["Vrh se premakne k dvakrat višji frekvenci.", "Dušenje lastno frekvenco le malo zniža, ne podvoji je."],
            ["Vrh ostane enak, nihanje se le hitreje umiri.", "Dušenje določa tudi višino in širino resonančnega vrha."],
          ],
          d: "\\text{dušenje} = \\text{močnejše kot prej}",
          f: "\\text{oblika resonančnega vrha}",
          s: ["Močnejše dušenje v vsakem nihaju odvzame več energije.", "Zato je amplituda v resonanci manjša, vrh pa širši."],
        },
        {
          q: `Pralni stroj pri pospeševanju centrifuge pri nekem številu obratov močno zaropota, pri največjih obratih pa teče mirno. Kako to razloži ${nm}?`,
          ok: "Pri največjih obratih je frekvenca vrtenja daleč nad lastno frekvenco stroja, zato je amplituda majhna.",
          wrong: [
            ["Pri velikih obratih vzbujevalnik ne dovaja več energije.", "Neuravnoteženo perilo stroj trese ves čas; amplituda je majhna, ker stroj ne dohaja hitre sile."],
            ["Z obrati se poveča lastna frekvenca stroja.", "Lastno frekvenco določata masa stroja in nogice, ne obrati bobna."],
            ["Resonanca nastopi le pri nizkih frekvencah.", "Resonanca nastopi pri frekvenci, ki je enaka lastni, ne glede na to, ali je nizka ali visoka."],
          ],
          d: "\\text{frekvenca vrtenja} = \\text{narašča do največje}",
          f: "\\text{razlaga}",
          s: ["Med pospeševanjem gre frekvenca vrtenja skozi lastno frekvenco stroja: resonanca.", "Pri največjih obratih je $\\nu \\gg \\nu_0$, zato stroj komaj niha."],
        },
        {
          q: `${nm} bere, da vojaki most prečkajo ne v koraku. Zakaj?`,
          ok: "Da mosta ne bi poganjali z eno frekvenco, ki bi bila lahko enaka njegovi lastni.",
          wrong: [
            ["Ker je teža vojakov v koraku večja.", "Teža je enaka ne glede na korak; pomembno je, ali je sila periodična."],
            ["Da bi most prečkali hitreje.", "Hitrost ni razlog; korak v ritmu bi most lahko poganjal v resonanci."],
            ["Ker koraki v ritmu povečajo dušenje mostu.", "Dušenje je lastnost mostu; ritem korakov ga ne spremeni."],
          ],
          d: "\\text{sila korakov} = \\text{periodična}",
          f: "\\text{razlog}",
          s: ["Koraki v ritmu so periodična sila z eno frekvenco.", "Če je ta enaka lastni frekvenci mostu, nastopi resonanca."],
        },
        {
          q: `${nm} vrti gumb za izbiro postaje na starem radiu. Kaj se pri tem dogaja v sprejemniku?`,
          ok: "Spreminja lastno frekvenco nihajnega kroga; močno zaniha le pri postaji z enako frekvenco.",
          wrong: [
            ["Antena sprejme le eno frekvenco, druge odbije.", "Antena sprejme valove vseh postaj; izbira jih nihajni krog."],
            ["Nihajni krog vedno zaniha s svojo lastno frekvenco, ne glede na postajo.", "Vsiljeno nihanje sledi vzbujevalniku; močno je le pri frekvenci blizu lastne."],
            ["Sprejemnik izbere najmočnejšo postajo.", "Izbira je odvisna od nastavljene lastne frekvence, ne od moči oddajnika."],
          ],
          d: "\\nu_0 = \\dfrac{1}{2\\pi\\sqrt{LC}}",
          f: "\\text{izbira postaje}",
          s: ["Gumb spreminja kapaciteto $C$ in s tem lastno frekvenco kroga.", "Resonanca nastopi pri postaji, katere frekvenca je enaka lastni."],
        },
      ]);
      return T(Q.q, choice(r, Q.ok, Q.wrong), "Primerjaj frekvenco vzbujevalnika z lastno frekvenco nihala in pomisli, kaj določa dušenje.", [Q.d], [Q.f], ["\\nu \\approx \\nu_0 \\Rightarrow \\text{resonanca}"], Q.s);
    },
  },
  // ---------------- 3. letnik: stoječe valovanje ----------------
  {
    id: "dod-fiz-ss-stojece-struna",
    topics: ["FIZ-SS-3/stojece-valovanje"],
    gen(level, r) {
      const nm = ime(r);
      if (level === 1) {
        if (r.next() < 0.6) {
          const S = r.pick([
            { what: "Struna kitare", L: [0.6, 0.66], Ld: 2, c: [120, 450] },
            { what: "Struna violine", L: [0.31, 0.33], Ld: 2, c: [130, 430] },
            { what: "Žica pašne ograje med drogovoma", L: [3, 8], Ld: 1, c: [40, 120] },
            { what: "Napeta vrv v telovadnici", L: [4, 10], Ld: 1, c: [10, 40] },
            { what: "Jeklenica vremenskega stolpa", L: [10, 30], Ld: 0, c: [60, 150] },
          ]);
          const L = r.dec(S.L[0], S.L[1], S.Ld);
          const c = r.int(S.c[0], S.c[1]);
          const k = r.int(1, 4);
          const nu = (k * c) / (2 * L);
          const which = k === 1 ? "osnovnega lastnega nihanja (en hrbet)" : `${k}. lastnega nihanja (${k} ${hrbti(k)})`;
          return T(
            `${S.what} je dolga $${qty(tx(L), "m")}$ in vpeta na obeh koncih. Hitrost valovanja na njej je $${c}\\ \\mathrm{m/s}$. Kolikšna je frekvenca ${which}? Zaokroži na eno decimalko.`,
            num(nu, "Hz", 1, [M(c / (2 * L), "To je osnovna frekvenca; pomnoži jo še z $n$."), M((k * c) / L, "Na dolžino strune pride $n$ polovic valovne dolžine: $\\lambda = 2L/n$."), M((k * c) / (4 * L), "Med sosednjima vozloma je pol valovne dolžine, ne četrtina.")]),
            "Na obeh vpetih koncih sta vozla, zato je na dolžino strune celo število polovic valovne dolžine.",
            [dat("L", tx(L), "m"), dat("c", c, "m/s"), `n = ${k}`],
            [`\\nu_{${k}}`],
            ["L = n\\dfrac{\\lambda}{2}", "\\nu_n = \\dfrac{n\\,c}{2L}"],
            [`$\\lambda_{${k}} = \\dfrac{2L}{n} = \\dfrac{2 \\cdot ${tx(L)}}{${k}}\\ \\mathrm{m} ${res((2 * L) / k, 4, "m")}$`, `$\\nu_{${k}} = \\dfrac{${k} \\cdot ${c}}{2 \\cdot ${tx(L)}}\\ \\mathrm{Hz} ${res(nu, 1, "Hz")}$`],
          );
        }
        const c = r.int(10, 40);
        const nu = r.dec(2, 12, 1);
        const d = (c / (2 * nu)) * 100;
        const k = 4 + dodatnaMesta((e) => [roundHalfUp(c / nu, 4 + e) * 50, roundHalfUp(c / (2 * nu), 4 + e) * 100], d, 1);
        const what = r.pick(["napeti vrvi", "dolgi vzmeti na tleh", "gumijasti cevi", "vrvi za skakanje"]);
        return T(
          `${nm} na ${what} vzbudi stoječe valovanje s frekvenco $${qty(tx(nu), "Hz")}$. Hitrost valovanja je $${c}\\ \\mathrm{m/s}$. Kako daleč sta sosednja vozla? Rezultat zapiši v cm in zaokroži na eno decimalko.`,
          num(d, "cm", 1, [M((c / nu) * 100, "To je valovna dolžina; sosednja vozla sta narazen pol valovne dolžine."), M((c / (4 * nu)) * 100, "To je razdalja med vozlom in sosednjim hrbtom."), M(c / (2 * nu), "Rezultat pretvori v centimetre.")]),
          "Najprej izračunaj valovno dolžino.",
          [dat("\\nu", tx(nu), "Hz"), dat("c", c, "m/s")],
          ["d"],
          ["\\lambda = \\dfrac{c}{\\nu}", "d = \\dfrac{\\lambda}{2}"],
          [`$\\lambda = \\dfrac{${c}}{${tx(nu)}}\\ \\mathrm{m} ${res(c / nu, k, "m")}$`, `$d = \\dfrac{\\lambda}{2} ${res(c / (2 * nu), k, "m")} ${eq(d, 1)} ${qty(tx(d, 1), "cm")}$`],
        );
      }
      if (level === 2) {
        const F = r.int(40, 150);
        const mg = r.dec(0.3, 6, 2);
        const lcm = r.int(50, 200);
        const L = r.dec(0.6, 0.66, 2);
        const k = r.int(1, 3);
        const c = Math.sqrt((F * (lcm / 100)) / (mg / 1000));
        const nu = (k * c) / (2 * L);
        const d = mestaZa(c, 1, (y) => (k * y) / (2 * L), 1);
        const which = k === 1 ? "osnovnega lastnega nihanja" : `${k}. lastnega nihanja`;
        return T(
          `${nm} ima kos strune z dolžino $${lcm}\\ \\mathrm{cm}$ in maso $${qty(tx(mg), "g")}$. Enako struno napne s silo $${F}\\ \\mathrm{N}$ med pritrdiščema, ki sta $${qty(tx(L), "m")}$ narazen. Kolikšna je frekvenca ${which}? Zaokroži na eno decimalko.`,
          num(nu, "Hz", 1, [M(nu * Math.sqrt(1000), "Maso pretvori v kilograme."), M(nu * 10, "Dolžino kosa strune pretvori v metre."), M((k * c) / L, "Pri $n$-tem lastnem nihanju je $L = n\\lambda/2$.")]),
          "Najprej iz sile ter mase in dolžine kosa strune izračunaj hitrost valovanja.",
          [dat("l", lcm, "cm"), dat("m", tx(mg), "g"), dat("F", F, "N"), dat("L", tx(L), "m"), `n = ${k}`],
          [`\\nu_{${k}}`],
          ["c = \\sqrt{\\dfrac{F\\,l}{m}}", "\\nu_n = \\dfrac{n\\,c}{2L}"],
          [`$c = \\sqrt{\\dfrac{${F} \\cdot ${tx(lcm / 100)}}{${sci(mg / 1000, 2)}}}\\ \\mathrm{m/s} ${res(c, d, "m/s")}$`, `$\\nu_{${k}} = \\dfrac{${k} \\cdot ${tx(c, d)}}{2 \\cdot ${tx(L)}}\\ \\mathrm{Hz} ${res(nu, 1, "Hz")}$`],
        );
      }
      if (r.next() < 0.5) {
        const L = r.int(10, 40);
        const mu = r.dec(0.3, 2, 1);
        const k = r.int(1, 4);
        const c0 = r.int(20, 150);
        const nu = roundHalfUp((k * c0) / (2 * L), 2);
        const c = (2 * L * nu) / k;
        const F = (mu * c * c) / 1000;
        const dF = mestaZa(F * 1000, 0, (y) => y / 1000, 2);
        const d = Math.max(mestaZa(c, 2, (y) => mu * y * y, dF), mestaZa(c, 2, (y) => (mu * y * y) / 1000, 2));
        const what = r.pick(["Žica daljnovoda", "Jeklenica žičnice", "Žica med drogovoma", "Vrv mostu za pešce"]);
        return T(
          `${what} je dolga $${L}\\ \\mathrm{m}$ in ima maso $${qty(tx(mu), "kg")}$ na meter. V vetru na njej nastane stoječe valovanje ${zHrbti(k)}, ki niha s frekvenco $${qty(tx(nu), "Hz")}$. S kolikšno silo je napeta? Rezultat zapiši v kN in zaokroži na dve decimalki.`,
          num(F, "kN", 2, [M((mu * c) / 1000, "Iz $c = \\sqrt{F/\\mu}$ sledi $F = \\mu c^2$: hitrost kvadriraj."), M(F / 4, "Med sosednjima vozloma je pol valovne dolžine: $\\lambda = 2L/n$."), M(F * 1000, "Rezultat pretvori v kN.")]),
          "Iz števila hrbtov določi valovno dolžino, nato hitrost valovanja; silo izrazi iz enačbe za hitrost na struni.",
          [dat("L", L, "m"), dat("\\mu", tx(mu), "kg/m"), `n = ${k}`, dat("\\nu", tx(nu), "Hz")],
          ["F"],
          ["L = n\\dfrac{\\lambda}{2}", "c = \\lambda\\nu", "c = \\sqrt{\\dfrac{F}{\\mu}}"],
          [`$\\lambda = \\dfrac{2L}{n} = \\dfrac{2 \\cdot ${L}}{${k}}\\ \\mathrm{m} ${res((2 * L) / k, mestaIzpisa((2 * L) / k, 0, d + 1), "m")}$`, `$c = \\lambda\\nu ${res(c, d, "m/s")}$`, `$F = \\mu c^2 = ${tx(mu)} \\cdot (${tx(c, d)})^2\\ \\mathrm{N} ${res(F * 1000, dF, "N")} ${eq(F, 2)} ${qty(tx(F, 2), "kN")}$`],
        );
      }
      const nu = r.int(100, 400);
      const nu2 = roundHalfUp(nu * r.dec(1.02, 1.12, 3), 0);
      const p = ((nu2 / nu) ** 2 - 1) * 100;
      const k = mestaZa((nu2 / nu) ** 2, 4, (y) => (y - 1) * 100, 1);
      return T(
        `${nm} uglašuje kitaro. Struna niha s frekvenco $${nu}\\ \\mathrm{Hz}$, pravi ton pa ima $${nu2}\\ \\mathrm{Hz}$. Za koliko odstotkov mora povečati silo, s katero je struna napeta? Dolžina in masa strune se ne spremenita. Zaokroži na eno decimalko.`,
        num(p, "%", 1, [M((nu2 / nu - 1) * 100, "Frekvenca je sorazmerna s $\\sqrt{F}$, zato razmerje frekvenc kvadriraj."), M((Math.sqrt(nu2 / nu) - 1) * 100, "Iz $\\nu \\propto \\sqrt{F}$ sledi $F \\propto \\nu^2$, ne $\\sqrt{\\nu}$."), M((nu2 / nu) ** 2 * 100, "To je nova sila v odstotkih stare; vprašanje sprašuje po povečanju.")]),
        "Pri isti dolžini je frekvenca sorazmerna s hitrostjo valovanja, ta pa s korenom sile.",
        [dat("\\nu", nu, "Hz"), dat("\\nu'", nu2, "Hz")],
        ["\\Delta F / F"],
        ["\\nu_1 = \\dfrac{c}{2L}", "c = \\sqrt{\\dfrac{F}{\\mu}}", "\\dfrac{F'}{F} = \\left(\\dfrac{\\nu'}{\\nu}\\right)^2"],
        [`$\\dfrac{F'}{F} = \\left(\\dfrac{${nu2}}{${nu}}\\right)^2 \\approx ${tx((nu2 / nu) ** 2, k)}$`, `Sila se poveča za $(${tx((nu2 / nu) ** 2, k)} - 1) \\cdot 100\\ \\% ${res(p, 1, "\\%")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-stojece-vozli",
    topics: ["FIZ-SS-3/stojece-valovanje"],
    gen(level, r) {
      const nm = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const L = r.dec(2, 10, 1);
          const N = r.int(3, 7);
          const lam = (2 * L) / (N - 1);
          const what = r.pick(["napeti vrvi", "dolgi vzmeti", "gumijasti vrvi", "žici ograje"]);
          return T(
            `${nm} na ${what} dolžine $${qty(tx(L), "m")}$, vpeti na obeh koncih, opazi stoječe valovanje s $${N}$ vozli (krajišči sta šteti zraven). Kolikšna je valovna dolžina? Zaokroži na dve decimalki.`,
            num(lam, "m", 2, [M((2 * L) / N, "Krajišči sta tudi vozla; med $N$ vozli je $N - 1$ odsekov."), M(L / (N - 1), "Med sosednjima vozloma je pol valovne dolžine, ne cela."), M((4 * L) / (N - 1), "Odsek med vozloma je $\\lambda/2$, zato je $\\lambda$ dvakratnik odseka.")]),
            "Preštej, koliko odsekov med sosednjimi vozli je na vrvi.",
            [dat("L", tx(L), "m"), `N_{vozlov} = ${N}`],
            ["\\lambda"],
            ["n = N_{vozlov} - 1", "L = n\\dfrac{\\lambda}{2}"],
            [`Odsekov (hrbtov) je $n = ${N} - 1 = ${N - 1}$.`, `$\\lambda = \\dfrac{2L}{n} = \\dfrac{2 \\cdot ${tx(L)}}{${N - 1}}\\ \\mathrm{m} ${res(lam, 2, "m")}$`],
          );
        }
        const k = r.int(1, 6);
        const d = r.dec(0.1, 1.5, 2);
        const L = roundHalfUp(k * d, 2);
        const lam = 2 * d;
        return T(
          `Napeta vrv dolžine $${qty(tx(L), "m")}$ je vpeta na obeh koncih. Na njej je stoječe valovanje z valovno dolžino $${qty(tx(lam), "m")}$. Koliko hrbtov ima?`,
          num(k, "", null, [M(L / lam, "Na en hrbet pride pol valovne dolžine, ne cela."), M(k + 1, "To je število vozlov (s krajiščema); hrbtov je eden manj.")], { tolerance: 1e-9 }),
          "Pomisli, kolikšen del valovne dolžine je med sosednjima vozloma.",
          [dat("L", tx(L), "m"), dat("\\lambda", tx(lam), "m")],
          ["n"],
          ["L = n\\dfrac{\\lambda}{2}"],
          [`$\\dfrac{\\lambda}{2} = ${qty(tx(d), "m")}$`, `$n = \\dfrac{L}{\\lambda/2} = \\dfrac{${tx(L)}}{${tx(d)}} = ${k}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const a = r.int(1, 5);
          let b;
          do b = r.int(1, 6);
          while (b === a);
          const nuA = r.dec(3, 40, 1);
          const nuB = (nuA * b) / a;
          return T(
            `${nm} na napeti vrvi opazi stoječe valovanje ${zHrbti(a)} pri frekvenci $${qty(tx(nuA), "Hz")}$. Pri kateri frekvenci nastane stoječe valovanje ${zHrbti(b)}? Sila v vrvi se ne spremeni. Zaokroži na eno decimalko.`,
            num(nuB, "Hz", 1, [M((nuA * a) / b, "Več hrbtov pomeni krajšo valovno dolžino in višjo frekvenco: $\\nu_n = n\\nu_1$."), M(nuA * b, "Dana frekvenca ni osnovna; najprej jo deli s številom hrbtov."), M(nuA + (b - a), "Frekvence niso razmaknjene za 1 Hz, ampak so večkratniki osnovne.")]),
            "Lastne frekvence so večkratniki osnovne frekvence. Iz dane frekvence najprej izračunaj osnovno.",
            [`n_1 = ${a}`, dat(`\\nu_{${a}}`, tx(nuA), "Hz"), `n_2 = ${b}`],
            [`\\nu_{${b}}`],
            ["\\nu_n = n\\,\\nu_1"],
            [`$\\nu_1 = \\dfrac{${tx(nuA)}\\ \\mathrm{Hz}}{${a}} ${res(nuA / a, mestaZa(nuA / a, 3, (y) => b * y, 1), "Hz")}$`, `$\\nu_{${b}} = ${b} \\cdot \\nu_1 ${res(nuB, 1, "Hz")}$`],
          );
        }
        const L = r.dec(0.3, 1.2, 2);
        const c = r.int(80, 400);
        const k = r.int(1, 4);
        const nu = (k * c) / (2 * L);
        const t = 1000 / (4 * nu);
        const dt = mestaZa(1000 / nu, 3, (y) => y / 4, 3);
        const dn = mestaZa(nu, 2, (y) => 1000 / y, dt);
        return T(
          `Struna dolžine $${qty(tx(L), "m")}$, vpeta na obeh koncih, niha v ${k === 1 ? "osnovnem lastnem nihanju" : `${k}. lastnem nihanju`}. Hitrost valovanja na njej je $${c}\\ \\mathrm{m/s}$. V kolikšnem času gre struna iz največjega odklona v ravno lego? Rezultat zapiši v ms in zaokroži na tri decimalke.`,
          num(t, "ms", 3, [M(1000 / nu, "To je cel nihajni čas; iz skrajne lege v ravno gre struna v četrtini."), M(1000 / (2 * nu), "V polovici nihajnega časa gre struna v obrnjeno obliko; ravna je že v četrtini."), M(1 / (4 * nu), "Rezultat pretvori v milisekunde.")]),
          "Najprej izračunaj frekvenco nihanja, nato nihajni čas.",
          [dat("L", tx(L), "m"), dat("c", c, "m/s"), `n = ${k}`],
          ["t"],
          ["\\nu_n = \\dfrac{n\\,c}{2L}", "t_0 = \\dfrac{1}{\\nu_n}", "t = \\dfrac{t_0}{4}"],
          [`$\\nu_{${k}} = \\dfrac{${k} \\cdot ${c}}{2 \\cdot ${tx(L)}}\\ \\mathrm{Hz} ${res(nu, dn, "Hz")}$`, `$t_0 = \\dfrac{1}{\\nu_{${k}}} ${res(1000 / nu, dt, "ms")}$`, `$t = \\dfrac{t_0}{4} ${res(t, 3, "ms")}$`],
        );
      }
      if (r.next() < 0.5) {
        const L = r.dec(2, 8, 1);
        const c = r.int(5, 30);
        const second = r.next() < 0.4;
        const nu = ((second ? 3 : 1) * c) / (4 * L);
        return T(
          `${nm} priveže en konec vrvi na steno, drugega pa na lahek obroček, ki brez trenja drsi po navpični palici. Vrv je dolga $${qty(tx(L), "m")}$, hitrost valovanja na njej je $${c}\\ \\mathrm{m/s}$. Kolikšna je ${second ? "druga najnižja" : "najnižja"} frekvenca stoječega valovanja na tej vrvi? Zaokroži na dve decimalki.`,
          num(nu, "Hz", 2, second ? [M(c / L, "Pri vrvi, vpeti na obeh koncih, bi bila to druga lastna frekvenca; ob obročku je hrbet."), M(c / (2 * L), "Ob prostem krajišču je hrbet, ne vozel."), M(c / (4 * L), "To je najnižja frekvenca; naslednja ima na vrvi tri četrtine valovne dolžine.")] : [M(c / (2 * L), "Ob prostem krajišču (obroček) je hrbet, ne vozel."), M(c / L, "Med vozlom in hrbtom je četrtina valovne dolžine.")]),
          "Na vpetem krajišču je vozel, na prostem pa hrbet. Nariši najpreprostejše oblike, ki to izpolnijo.",
          [dat("L", tx(L), "m"), dat("c", c, "m/s"), "\\text{krajišči} = \\text{vpeto (stena) in prosto (obroček)}"],
          ["\\nu"],
          ["L = (2n - 1)\\dfrac{\\lambda}{4}", "\\nu = \\dfrac{c}{\\lambda}"],
          [
            "Ob steni (vpeto krajišče) je vozel, ob obročku (prosto krajišče) hrbet.",
            second ? `Druga oblika ima vozel, hrbet, vozel in hrbet: $L = \\dfrac{3\\lambda}{4}$, torej $\\lambda = \\dfrac{4L}{3} ${res((4 * L) / 3, mestaZa((4 * L) / 3, 3, (y) => c / y, 2), "m")}$` : `Najpreprostejša oblika je četrtina vala: $L = \\dfrac{\\lambda}{4}$, torej $\\lambda = 4L = ${qty(tx(4 * L), "m")}$`,
            `$\\nu = \\dfrac{c}{\\lambda} = ${second ? `\\dfrac{3 \\cdot ${c}}{4 \\cdot ${tx(L)}}` : `\\dfrac{${c}}{${tx(4 * L)}}`}\\ \\mathrm{Hz} ${res(nu, 2, "Hz")}$`,
          ],
        );
      }
      const L = r.dec(0.62, 0.66, 2);
      const nu1 = r.int(80, 330);
      const s = r.int(1, 7);
      const nu2 = roundHalfUp(nu1 * 2 ** (s / 12), 1);
      const L2 = ((L * nu1) / nu2) * 100;
      return T(
        `Prazna struna kitare z nihajočo dolžino $${qty(tx(L), "m")}$ zveni s frekvenco $${nu1}\\ \\mathrm{Hz}$. ${nm} jo pritisne ob prečko, tako da se nihajoči del skrajša in struna zazveni s frekvenco $${qty(tx(nu2), "Hz")}$. Kako dolg je zdaj nihajoči del strune? Sila v struni se ne spremeni. Rezultat zapiši v cm in zaokroži na eno decimalko.`,
        num(L2, "cm", 1, [M(((L * nu2) / nu1) * 100, "Višji ton pomeni krajšo struno: frekvenca je obratno sorazmerna z dolžino."), M((L - (L * nu1) / nu2) * 100, "To je del strune med prečko in koncem, ki ne niha."), M((L * nu1) / nu2, "Rezultat pretvori v centimetre.")]),
        "Hitrost valovanja se ne spremeni, zato je frekvenca obratno sorazmerna z dolžino nihajočega dela.",
        [dat("L", tx(L), "m"), dat("\\nu_1", nu1, "Hz"), dat("\\nu_1'", tx(nu2), "Hz")],
        ["L'"],
        ["\\nu_1 = \\dfrac{c}{2L}", "\\dfrac{L'}{L} = \\dfrac{\\nu_1}{\\nu_1'}"],
        [`$c = 2L\\nu_1 = 2 \\cdot ${tx(L)} \\cdot ${nu1}\\ \\mathrm{m/s} = ${qty(tx(2 * L * nu1), "m/s")}$`, `$L' = \\dfrac{c}{2\\nu_1'} = \\dfrac{${tx(2 * L * nu1)}}{2 \\cdot ${tx(nu2)}}\\ \\mathrm{m} ${res(L2 / 100, mestaZa(L2 / 100, 4, (y) => y * 100, 1), "m")} ${eq(L2, 1)} ${qty(tx(L2, 1), "cm")}$`],
      );
    },
  },
  {
    id: "dod-fiz-ss-stojece-pojmi",
    topics: ["FIZ-SS-3/stojece-valovanje", "FIZ-SS-3/valovanje"],
    gen(level, r, topic) {
      // Naloga mora biti na temi (meritev K-08): pojmi potujočega valovanja (gibanje delca, lom) gredo k temi Valovanje.
      const stojece = /stojece-valovanje/.test(topic || "");
      const valovanje = /\/valovanje$/.test(topic || "");
      const nm = ime(r);
      if (level === 1) {
        // Odboj na krajišču je osnova stoječega valovanja; nihajni čas potujočega vala sodi k valovanju.
        if (stojece || (!valovanje && r.next() < 0.5)) {
          const E = r.pick([
            { ctx: "Vrv je na drugem koncu privezana na kljuko zaprtih vrat.", fixed: true },
            { ctx: "Vrv se na drugem koncu konča z lahkim obročkom, ki brez trenja drsi po navpični palici.", fixed: false },
            { ctx: "Drugi konec vrvi je privezan na kovinski obroč v steni.", fixed: true },
            { ctx: "Drugi konec vrvi je privezan na lahko nit, ki visi s stropa, tako da se lahko prosto premika gor in dol.", fixed: false },
            { ctx: "Drugi konec vrvi je trdno privezan na drevo.", fixed: true },
          ]);
          const inv = "Vrne se kot dolina (faza se obrne).";
          const same = "Vrne se kot hrib (brez obrata faze).";
          return T(
            `${nm} pošlje po vodoravni vrvi en sam hrib. ${E.ctx} Kako se hrib odbije od tega konca?`,
            choice(r, E.fixed ? inv : same, [
              E.fixed ? [same, "Tako se odbije ob prostem krajišču; vpeto krajišče potegne vrv v nasprotno smer."] : [inv, "Tako se odbije ob vpetem krajišču; prosti konec se dvigne in hrib vrne brez obrata."],
              ["Na koncu se ne odbije, ampak izgine.", "Valovanje se na koncu vrvi odbije; energija ne izgine."],
              ["Vrne se kot hrib z dvakratno amplitudo.", "Odbiti sunek ima (brez izgub) enako amplitudo kot vpadni."],
            ]),
            "Ugotovi, ali se konec vrvi lahko premika ali ne.",
            [E.fixed ? "\\text{krajišče} = \\text{vpeto}" : "\\text{krajišče} = \\text{prosto}"],
            ["\\text{oblika odbitega sunka}"],
            ["\\text{vpeto: obrat faze},\\ \\text{prosto: brez obrata}"],
            [E.fixed ? "Konec se ne more premakniti: to je vpeto krajišče." : "Konec se lahko prosto premika gor in dol: to je prosto krajišče.", E.fixed ? "Vrv vleče konec navzgor, ta pa vrv navzdol (3. Newtonov zakon), zato se hrib vrne kot dolina." : "Prosti konec se dvigne še više in pošlje nazaj hrib, brez obrata faze."],
          );
        }
        const S = r.pick([
          { what: "valov na jezeru", obj: "račka na gladini", l: [1, 6], c: [1, 4] },
          { what: "valov na napeti vrvi", obj: "pentlja, privezana na vrv", l: [0.5, 3], c: [2, 10] },
          { what: "valov v valovni kadi", obj: "plovec na gladini", l: [0.02, 0.06], c: [0.2, 0.4], ld: 3 },
        ]);
        const lam = r.dec(S.l[0], S.l[1], S.ld || 1);
        const c = r.dec(S.c[0], S.c[1], S.ld ? 2 : 1);
        const t0 = lam / c;
        const td = S.ld ? 3 : 2;
        return T(
          `${nm} na posnetku ${S.what} odčita valovno dolžino $${qty(tx(lam), "m")}$. Valovi potujejo s hitrostjo $${qty(tx(c), "m/s")}$. S kolikšnim nihajnim časom niha ${S.obj}? Zaokroži ${dw(td)}.`,
          num(t0, "s", td, [M(c / lam, "To je frekvenca; nihajni čas je njena obratna vrednost."), M(lam * c, "V enem nihajnem času val prepotuje eno valovno dolžino: $t_0 = \\lambda/c$.")]),
          "V enem nihajnem času se oblika vala premakne za eno valovno dolžino.",
          [dat("\\lambda", tx(lam), "m"), dat("c", tx(c), "m/s")],
          ["t_0"],
          ["t_0 = \\dfrac{\\lambda}{c}"],
          [`V času $t_0$ se oblika premakne za $\\lambda$: $c = \\dfrac{\\lambda}{t_0}$.`, `$t_0 = \\dfrac{${tx(lam)}}{${tx(c)}}\\ \\mathrm{s} ${res(t0, td, "s")}$`],
        );
      }
      if (level === 2 && !stojece) {
        if (r.next() < 0.55) {
          const dir = r.pick(["desno", "levo"]);
          const side = r.pick(["desno", "levo", "vrh"]);
          const obj = r.pick(["Rdeča pentlja", "Ščipalka", "Barvna pika", "Košček traku"]);
          const where = side === "vrh" ? "ravno na vrhu vala" : `malo ${side} od najbližjega vrha, na pobočju vala`;
          const front = side === dir;
          const up = "Dviga se.";
          const down = "Spušča se.";
          const rest = "Ta hip miruje.";
          const ok = side === "vrh" ? rest : front ? up : down;
          const why = {
            [up]: "Dviga se delec pred vrhom, na strani, kamor val potuje; ta delec je za vrhom.",
            [down]: side === "vrh" ? "Na vrhu je delec v skrajni legi in ta hip miruje." : "Spušča se delec za vrhom; ta delec je pred vrhom, ki se mu bliža.",
            [rest]: "Miruje le delec na vrhu ali v dolini; ta je na pobočju.",
          };
          if (side === "vrh") why[up] = "Na vrhu je delec v skrajni legi in ta hip miruje.";
          const wrong = [up, down, rest].filter((x) => x !== ok).map((x) => [x, why[x]]);
          wrong.push([`Premika se v ${dir} skupaj z valom.`, "Pri prečnem valovanju delci vrvi nihajo gor in dol; v smeri širjenja se premika oblika vala, ne vrv."]);
          return T(
            `Po dolgi napeti vrvi potuje prečno valovanje v ${dir}. ${obj} na vrvi je ta trenutek ${where}. Kako se ${obj.toLowerCase()} ta trenutek giblje?`,
            choice(r, ok, wrong),
            "Premakni obliko vala za malo v smeri širjenja in poglej, ali je vrv na istem mestu zdaj višje ali nižje.",
            [`\\text{smer širjenja} = \\text{v ${dir}}`, side === "vrh" ? "\\text{lega} = \\text{na vrhu}" : `\\text{lega} = \\text{${side} od vrha}`],
            ["\\text{smer gibanja}"],
            ["\\Delta x = c\\,\\Delta t"],
            [
              side === "vrh" ? "Delec na vrhu je v skrajni legi." : front ? "Delec je pred vrhom (na strani, kamor val potuje)." : "Delec je za vrhom (vrh je že šel mimo njega).",
              side === "vrh" ? "Ta hip miruje, nato se začne spuščati." : front ? "Vrh se mu bliža, zato se dviga." : "Vrh se od njega oddaljuje, zato se spušča.",
            ],
          );
        }
        const lam = r.dec(1, 8, 1);
        const c = r.dec(0.8, 4, 1);
        const t = lam / (2 * c);
        const obj = r.pick(["Boja", "Račka", "Plovec"]);
        return T(
          `Valovi na morju imajo valovno dolžino $${qty(tx(lam), "m")}$ in potujejo s hitrostjo $${qty(tx(c), "m/s")}$. ${obj} je ta trenutek na vrhu vala. Čez koliko časa bo prvič v dolini? Zaokroži na dve decimalki.`,
          num(t, "s", 2, [M(lam / c, "V celem nihajnem času se boja vrne na vrh; v dolino pride v polovici."), M(lam / (4 * c), "V četrtini nihajnega časa je boja šele v ravnovesni legi."), M(c / (2 * lam), "Nihajni čas je $\\lambda/c$, ne $c/\\lambda$.")]),
          "Izračunaj nihajni čas in pomisli, kolikšen del nihaja mine od vrha do doline.",
          [dat("\\lambda", tx(lam), "m"), dat("c", tx(c), "m/s")],
          ["t"],
          ["t_0 = \\dfrac{\\lambda}{c}", "t = \\dfrac{t_0}{2}"],
          [`$t_0 = \\dfrac{${tx(lam)}}{${tx(c)}}\\ \\mathrm{s} ${res(lam / c, mestaZa(lam / c, 3, (x) => x / 2, 2), "s")}$`, `Od vrha do doline mine pol nihaja: $t = \\dfrac{t_0}{2} ${res(t, 2, "s")}$`],
        );
      }
      // Pri stoječem valovanju samo struna (lastno nihanje), pri valovanju samo lom valov.
      if (valovanje || (!stojece && r.next() < 0.5)) {
        const c1 = r.dec(3, 6, 1);
        const c2 = r.dec(1, c1 - 0.8, 1);
        const a = r.int(20, 70);
        const b = todeg(Math.asin((Math.sin(rad(a)) * c2) / c1));
        const sb = (Math.sin(rad(a)) * c2) / c1;
        return T(
          `Morski valovi potujejo po globoki vodi s hitrostjo $${qty(tx(c1), "m/s")}$ in pod kotom $${a}^\\circ$ glede na vpadno pravokotnico zadenejo mejo s plitvino. V plitvini je njihova hitrost $${qty(tx(c2), "m/s")}$. Pod kolikšnim kotom glede na pravokotnico potujejo v plitvini? Zaokroži na eno decimalko.`,
          num(b, "°", 1, [M(todeg(Math.asin((Math.sin(rad(a)) * c1) / c2)), "V počasnejši vodi se val zasuče proti pravokotnici: lomni kot je manjši od vpadnega."), M((a * c2) / c1, "Razmerje hitrosti je enako razmerju sinusov kotov, ne kotov samih."), M(a, "Ko se hitrost spremeni, se spremeni tudi smer valovanja.")]),
          "Zapiši lomni zakon za valovanje in izrazi sinus lomnega kota.",
          [dat("c_1", tx(c1), "m/s"), dat("c_2", tx(c2), "m/s"), `\\alpha = ${a}^\\circ`],
          ["\\beta"],
          ["\\dfrac{\\sin\\alpha}{\\sin\\beta} = \\dfrac{c_1}{c_2}"],
          [`$\\sin\\beta = \\sin ${a}^\\circ \\cdot \\dfrac{${tx(c2)}}{${tx(c1)}} \\approx ${tx(sb, mestaZa(sb, 4, (y) => todeg(Math.asin(y)), 1))}$`, `$\\beta ${resd(b, 1)}$`],
        );
      }
      const [f, sf] = r.pick([[1.21, 1.1], [1.44, 1.2], [2.25, 1.5], [4, 2], [9, 3], [0.81, 0.9], [0.64, 0.8], [0.25, 0.5]]);
      const nu = r.int(80, 440);
      const o = (x) => `${plain(x, 1)} Hz`;
      const how = f > 1 ? `poveča za faktor $${tx(f)}$` : `zmanjša na $${tx(f * 100)}\\ \\%$ prejšnje vrednosti`;
      return T(
        `Struna ${r.pick(["kitare", "violine", "violončela", "harfe"])} niha v osnovnem lastnem nihanju s frekvenco $${nu}\\ \\mathrm{Hz}$. ${nm} silo, s katero je struna napeta, ${how}. S kolikšno frekvenco zdaj niha osnovno lastno nihanje?`,
        choice(r, o(nu * sf), [
          [o(nu * f), "Frekvenca je sorazmerna s hitrostjo valovanja, ta pa s korenom sile, ne s silo."],
          [o(nu), "Sila spremeni hitrost valovanja na struni in s tem frekvenco."],
          [o(nu * f * f), "Frekvenca narašča s korenom sile, ne s kvadratom."],
        ]),
        "Poveži frekvenco s hitrostjo valovanja in hitrost s silo v struni.",
        [dat("\\nu_1", nu, "Hz"), `F' = ${tx(f)}\\,F`],
        ["\\nu_1'"],
        ["\\nu_1 = \\dfrac{c}{2L}", "c = \\sqrt{\\dfrac{F}{\\mu}}"],
        [`$\\nu_1 \\propto c \\propto \\sqrt{F}$, zato $\\dfrac{\\nu_1'}{\\nu_1} = \\sqrt{${tx(f)}} = ${tx(sf)}$`, `$\\nu_1' = ${tx(sf)} \\cdot ${nu}\\ \\mathrm{Hz} = ${qty(tx(nu * sf, 1), "Hz")}$`],
      );
    },
  },
  // ---------------- 4. letnik: jedrske reakcije in reaktor ----------------
  {
    id: "dod-fiz-ss-jedrska-ohranitev",
    topics: ["FIZ-SS-4/jedrske-reakcije-in-reaktor"],
    gen(level, r) {
      const nm = ime(r);
      const P = (A, Z, s, k = 1) => ({ A, Z, s, k });
      const tex = (p) => `${p.k > 1 ? `${p.k}\\,` : ""}${nuc(p.A, p.Z, p.s)}`;
      const RX = [
        { L: [P(14, 7, "N"), P(4, 2, "He")], R: [P(17, 8, "O"), P(1, 1, "H")], x: 1 },
        { L: [P(9, 4, "Be"), P(4, 2, "He")], R: [P(12, 6, "C"), P(1, 0, "n")], x: 1 },
        { L: [P(10, 5, "B"), P(1, 0, "n")], R: [P(7, 3, "Li"), P(4, 2, "He")], x: 1 },
        { L: [P(6, 3, "Li"), P(1, 0, "n")], R: [P(3, 1, "H"), P(4, 2, "He")], x: 0 },
        { L: [P(27, 13, "Al"), P(4, 2, "He")], R: [P(30, 15, "P"), P(1, 0, "n")], x: 1 },
        { L: [P(2, 1, "H"), P(3, 1, "H")], R: [P(4, 2, "He"), P(1, 0, "n")], x: 1 },
        { L: [P(14, 7, "N"), P(1, 0, "n")], R: [P(14, 6, "C"), P(1, 1, "H")], x: 1 },
        { L: [P(7, 3, "Li"), P(1, 1, "H")], R: [P(4, 2, "He"), P(4, 2, "He")], x: 1 },
        { L: [P(2, 1, "H"), P(2, 1, "H")], R: [P(3, 2, "He"), P(1, 0, "n")], x: 1 },
        { L: [P(235, 92, "U"), P(1, 0, "n")], R: [P(141, 56, "Ba"), P(92, 36, "Kr"), P(1, 0, "n", 3)], x: 1 },
        { L: [P(235, 92, "U"), P(1, 0, "n")], R: [P(140, 54, "Xe"), P(94, 38, "Sr"), P(1, 0, "n", 2)], x: 1 },
        { L: [P(235, 92, "U"), P(1, 0, "n")], R: [P(137, 55, "Cs"), P(96, 37, "Rb"), P(1, 0, "n", 3)], x: 1 },
      ];
      const side = (arr, xi) => arr.map((p, i) => (i === xi ? "\\mathrm{X}" : tex(p))).join(" + ");
      const eqX = (R) => `${side(R.L, -1)} \\rightarrow ${side(R.R, R.x)}`;
      const terms = (arr, xi, key, sym) => arr.map((p, i) => (i === xi ? sym : p.k > 1 ? `${p.k} \\cdot ${p[key]}` : `${p[key]}`)).join(" + ");
      const sum = (arr, key) => arr.reduce((s, p) => s + p[key] * p.k, 0);
      if (level === 1) {
        const R = r.pick(RX);
        const X = R.R[R.x];
        const askA = r.next() < 0.5;
        const key = askA ? "A" : "Z";
        const ans = X[key];
        const proj = R.L[1];
        const multi = R.R.find((p) => p.k > 1);
        const mist = askA
          ? [M(ans - proj.A, "Na levi strani upoštevaj tudi vpadni delec."), multi ? M(ans + multi.k - 1, `${multi.k === 2 ? "Nastaneta 2 nevtrona" : `Nastanejo ${multi.k} nevtroni`}; vsak ima masno število 1.`) : null]
          : [M(ans - proj.Z, "Na levi strani upoštevaj tudi naboj vpadnega delca."), M(X.A, "Vprašanje sprašuje po vrstnem (protonskem) številu, ne po masnem.")];
        return T(
          `${nm} v zapisu jedrske reakcije $${eqX(R)}$ ne prepozna delca $\\mathrm{X}$. Kolikšno je ${askA ? "masno število $A$" : "vrstno število $Z$"} delca $\\mathrm{X}$?`,
          num(ans, "", null, mist, { tolerance: 1e-9 }),
          askA ? "Število nukleonov se ohrani: vsota masnih števil levo je enaka vsoti desno." : "Naboj se ohrani: vsota vrstnih števil levo je enaka vsoti desno.",
          [`\\text{levo} = ${side(R.L, -1)}`, `\\text{desno} = ${side(R.R, R.x)}`],
          [askA ? "A_X" : "Z_X"],
          [askA ? "\\sum A_{levo} = \\sum A_{desno}" : "\\sum Z_{levo} = \\sum Z_{desno}"],
          [`$${terms(R.L, -1, key)} = ${terms(R.R, R.x, key, `${key}_X`)}$`, `$${key}_X = ${sum(R.L, key)} - ${sum(R.R, key) - ans} = ${ans}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.55) {
          const NAME = { "1,1": "proton", "1,0": "nevtron", "4,2": "delec alfa (jedro helija-4)", "3,1": "jedro tritija (vodika-3)", "2,1": "devteron (jedro vodika-2)", "3,2": "jedro helija-3", "0,-1": "elektron" };
          const R = r.pick(RX.filter((x) => x.R[x.x].A <= 4));
          const X = R.R[R.x];
          const keyX = `${X.A},${X.Z}`;
          const wrong = Object.entries(NAME)
            .filter(([k2]) => k2 !== keyX)
            .map(([k2, name]) => {
              const [a, z] = k2.split(",");
              return [name[0].toUpperCase() + name.slice(1), `Ta delec ima $A = ${a}$ in $Z = ${z}$; vsoti masnih ali vrstnih števil se potem ne ujemata.`];
            });
          return T(
            `${nm} s table prepiše jedrsko reakcijo $${eqX(R)}$. Kateri delec je $\\mathrm{X}$?`,
            choice(r, NAME[keyX][0].toUpperCase() + NAME[keyX].slice(1), wrong),
            "Iz ohranitve števila nukleonov in naboja izračunaj $A$ in $Z$ delca X, nato ga poimenuj.",
            [`\\text{levo} = ${side(R.L, -1)}`, `\\text{desno} = ${side(R.R, R.x)}`],
            ["\\mathrm{X}"],
            ["\\sum A_{levo} = \\sum A_{desno}", "\\sum Z_{levo} = \\sum Z_{desno}"],
            [`Masna števila: $A_X = ${sum(R.L, "A")} - ${sum(R.R, "A") - X.A} = ${X.A}$`, `Vrstna števila: $Z_X = ${sum(R.L, "Z")} - ${sum(R.R, "Z") - X.Z} = ${X.Z}$`, `Delec z $A = ${X.A}$ in $Z = ${X.Z}$: ${NAME[keyX]}.`],
          );
        }
        const F = r.pick([
          [141, 56, "Ba", 92, 36, "Kr"],
          [144, 56, "Ba", 89, 36, "Kr"],
          [139, 56, "Ba", 94, 36, "Kr"],
          [140, 54, "Xe", 94, 38, "Sr"],
          [134, 52, "Te", 100, 40, "Zr"],
          [131, 50, "Sn", 103, 42, "Mo"],
          [137, 55, "Cs", 96, 37, "Rb"],
          [137, 52, "Te", 97, 40, "Zr"],
        ]);
        const k = 236 - F[0] - F[3];
        return T(
          `Pri cepitvi urana-235 s počasnim nevtronom nastaneta jedri $${nuc(F[0], F[1], F[2])}$ in $${nuc(F[3], F[4], F[5])}$ ter nekaj prostih nevtronov: $${nuc(235, 92, "U")} + ${NEU} \\rightarrow ${nuc(F[0], F[1], F[2])} + ${nuc(F[3], F[4], F[5])} + k\\,${NEU}$. Koliko nevtronov nastane pri tej cepitvi?`,
          num(k, "", null, [M(k - 1, "Na levi strani je poleg urana še vpadni nevtron.")], { tolerance: 1e-9 }),
          "Vrstna števila se že ujemajo; preštej masna števila na obeh straneh.",
          [`\\text{levo} = ${nuc(235, 92, "U")} + ${NEU}`, `\\text{desno} = ${nuc(F[0], F[1], F[2])} + ${nuc(F[3], F[4], F[5])} + k\\,${NEU}`],
          ["k"],
          ["\\sum A_{levo} = \\sum A_{desno}"],
          [`Naboj: $92 + 0 = ${F[1]} + ${F[4]}$ ✓`, `Nukleoni: $235 + 1 = ${F[0]} + ${F[3]} + k$`, `$k = 236 - ${F[0] + F[3]} = ${k}$`],
        );
      }
      if (r.next() < 0.5) {
        const k = r.pick([1.01, 1.02, 1.05, 1.1, 0.99, 0.98, 0.95, 0.9]);
        const N1 = r.int(1, 9) * 1000;
        const gn = r.int(5, 40);
        const N = N1 * k ** gn;
        return T(
          `V reaktorju je faktor množenja $k = ${tx(k)}$. V neki generaciji se razcepi $${N1}$ jeder urana-235. Koliko cepitev je v generaciji, ki pride $${gn}$ generacij pozneje? Zaokroži na celo število.`,
          num(N, "", 0, [M(N1 * (1 + gn * (k - 1)), "Število cepitev se v vsaki generaciji pomnoži s $k$, ne spremeni za enako število."), M(N1 * k * gn, "Faktor $k$ se množi $g$-krat: $k^g$, ne $k \\cdot g$."), M(N1 * k ** (gn - 1), "Po $g$ generacijah je $k$ uporabljen $g$-krat.")]),
          "Faktor množenja pove, kolikokrat več cepitev je v naslednji generaciji kot v prejšnji.",
          [`k = ${tx(k)}`, `N_1 = ${N1}`, `g = ${gn}`],
          ["N"],
          ["k = \\dfrac{N_2}{N_1}", "N = N_1 \\cdot k^g"],
          [`V vsaki generaciji se število cepitev pomnoži s $k$.`, `$N = ${N1} \\cdot ${tx(k)}^{${gn}} ${eq(N, 0)} ${tx(N, 0)}$`],
        );
      }
      const up = r.next() < 0.5;
      const N1 = r.int(20, 90) * 100;
      const k = up ? r.dec(1.01, 1.1, 2) : r.dec(0.9, 0.99, 2);
      const N2 = Math.round(N1 * k);
      const ks = tx(N2 / N1, 3);
      const pushIn = "Potisniti kontrolne palice globlje v sredico.";
      const pullOut = "Kontrolne palice delno izvleči iz sredice.";
      return T(
        `${nm} v simulaciji reaktorja prešteje: v eni generaciji je $${N1}$ cepitev, v naslednji pa $${N2}$. Kaj mora storiti operater, da bo moč reaktorja stalna?`,
        choice(r, up ? pushIn : pullOut, [
          up ? [pullOut, "Palice vpijajo nevtrone; če jih izvlečeš, $k$ še naraste in moč raste hitreje."] : [pushIn, "Palice vpijajo nevtrone; če jih potisneš globlje, $k$ še pade in reakcija ugaša."],
          ["Nič, reaktor že deluje s stalno močjo.", `Faktor množenja je $k \\approx ${ks}$, ne 1; število cepitev se spreminja.`],
          up ? ["Gorivu dodati več urana-235.", "Z več urana-235 bi bil $k$ še večji."] : ["Vodi dodati več borove kisline.", "Bor-10 vpija nevtrone, zato bi $k$ še padel."],
        ]),
        "Izračunaj faktor množenja in pomisli, ali je treba nevtrone dodatno vpijati ali jih manj vpijati.",
        [`N_1 = ${N1}`, `N_2 = ${N2}`],
        ["\\text{ukrep}"],
        ["k = \\dfrac{N_2}{N_1}", "k = 1 \\Rightarrow \\text{stalna moč}"],
        [`$k = \\dfrac{${N2}}{${N1}} \\approx ${ks}$`, up ? "$k > 1$: moč narašča. Palice je treba potisniti globlje, da vpijejo več nevtronov in je $k = 1$." : "$k < 1$: moč pada. Palice je treba delno izvleči, da vpijejo manj nevtronov in je $k = 1$."],
      );
    },
  },
  {
    id: "dod-fiz-ss-reakcijska-energija",
    topics: ["FIZ-SS-4/jedrske-reakcije-in-reaktor"],
    gen(level, r) {
      const nm = ime(r);
      const U = 931.5;
      const fm = (x) => tx(x, 6);
      const UMEV = "1\\ \\mathrm{u} \\cdot c^2 = 931{,}5\\ \\mathrm{MeV}";
      if (level === 1) {
        if (r.next() < 0.5) {
          const [ctx, lo, hi] = r.pick([["Pri neki jedrski reakciji z obstreljevanjem", 0.0005, 0.01], ["Pri zlitju dveh lahkih jeder", 0.003, 0.02], ["Pri razpadu alfa", 0.0045, 0.009], ["Pri reakciji, ki jo sproži počasen nevtron", 0.0025, 0.007]]);
          const dm = r.dec(lo, hi, 6);
          const W = dm * U;
          return T(
            `${ctx} je skupna masa produktov za $${qty(fm(dm), "u")}$ manjša od mase začetnih delcev. Koliko energije se sprosti? ($1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$.) Zaokroži na dve decimalki.`,
            num(W, "MeV", 2, [M(dm, "Masni primanjkljaj pretvori v energijo: pomnoži ga z $931{,}5\\ \\mathrm{MeV/u}$."), M(-W, "Produkti so lažji, zato se energija sprosti: rezultat je pozitiven.")]),
            "Masni primanjkljaj v enotah u pretvoriš v energijo z enim množenjem.",
            [dat("\\Delta m", fm(dm), "u"), UMEV],
            ["W_r"],
            ["W_r = \\Delta m \\cdot 931{,}5\\ \\mathrm{MeV/u}"],
            [`$\\Delta m = m_{pred} - m_{po} = ${qty(fm(dm), "u")} > 0$, zato se energija sprosti.`, `$W_r = ${fm(dm)} \\cdot 931{,}5\\ \\mathrm{MeV} ${res(W, 2, "MeV")}$`],
          );
        }
        const B = r.pick([
          { p: [14, 6, "C"], d: [14, 7, "N"], mp: 14.003242, md: 14.003074, name: "ogljika-14" },
          { p: [60, 27, "Co"], d: [60, 28, "Ni"], mp: 59.933817, md: 59.930786, name: "kobalta-60" },
          { p: [3, 1, "H"], d: [3, 2, "He"], mp: 3.016049, md: 3.016029, name: "tritija" },
          { p: [90, 38, "Sr"], d: [90, 39, "Y"], mp: 89.907738, md: 89.907152, name: "stroncija-90" },
          { p: [137, 55, "Cs"], d: [137, 56, "Ba"], mp: 136.907089, md: 136.905827, name: "cezija-137" },
        ]);
        const dm = B.mp - B.md;
        const W = dm * U;
        const eqs = `${nuc(...B.p)} \\rightarrow ${nuc(...B.d)} + {}^{\\ 0}_{-1}\\mathrm{e} + \\bar{\\nu}`;
        return T(
          `Jedro ${B.name} razpade z razpadom $\\beta^-$: $${eqs}$. Atomski masi sta $M(\\mathrm{${B.p[2]}}) = ${qty(fm(B.mp), "u")}$ in $M(\\mathrm{${B.d[2]}}) = ${qty(fm(B.md), "u")}$; $1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$. Koliko energije se sprosti pri enem razpadu? Zaokroži na tri decimalke.`,
          num(W, "MeV", 3, [M((dm - 0.000549) * U, "Mase so atomske: elektron je v razliki že upoštevan, ne odštej ga še enkrat."), M(dm, "Razliko mas pretvori v energijo ($931{,}5\\ \\mathrm{MeV/u}$)."), M(-W, "Masa pred razpadom je večja, zato se energija sprosti: rezultat je pozitiven.")]),
          "Novi atom ima en elektron več; izsevani elektron je ravno ta. Zato vzameš kar razliko atomskih mas.",
          [`M(\\mathrm{${B.p[2]}}) = ${qty(fm(B.mp), "u")}`, `M(\\mathrm{${B.d[2]}}) = ${qty(fm(B.md), "u")}`, UMEV],
          ["W_r"],
          ["\\Delta m = M(\\mathrm{X}) - M(\\mathrm{Y})", "W_r = \\Delta m \\cdot 931{,}5\\ \\mathrm{MeV/u}"],
          [`$\\Delta m = ${fm(B.mp)} - ${fm(B.md)}\\ \\mathrm{u} = ${qty(fm(dm), "u")}$`, `$W_r = ${fm(dm)} \\cdot 931{,}5\\ \\mathrm{MeV} ${res(W, 3, "MeV")}$`],
        );
      }
      const NM = (A, s) => `M({}^{${A}}\\mathrm{${s}})`;
      if (level === 2) {
        const RX = [
          { eq: `${nuc(10, 5, "B")} + ${NEU} \\rightarrow ${nuc(7, 3, "Li")} + ${nuc(4, 2, "He")}`, L: [[NM(10, "B"), 10.012937], ["m_n", 1.008665]], R: [[NM(7, "Li"), 7.016003], [NM(4, "He"), 4.002603]] },
          { eq: `${nuc(14, 7, "N")} + ${nuc(4, 2, "He")} \\rightarrow ${nuc(17, 8, "O")} + ${nuc(1, 1, "H")}`, L: [[NM(14, "N"), 14.003074], [NM(4, "He"), 4.002603]], R: [[NM(17, "O"), 16.999132], [NM(1, "H"), 1.007825]] },
          { eq: `${nuc(9, 4, "Be")} + ${nuc(4, 2, "He")} \\rightarrow ${nuc(12, 6, "C")} + ${NEU}`, L: [[NM(9, "Be"), 9.012182], [NM(4, "He"), 4.002603]], R: [[NM(12, "C"), 12.0], ["m_n", 1.008665]] },
          { eq: `${nuc(7, 3, "Li")} + ${nuc(1, 1, "H")} \\rightarrow 2\\,${nuc(4, 2, "He")}`, L: [[NM(7, "Li"), 7.016003], [NM(1, "H"), 1.007825]], R: [[NM(4, "He"), 4.002603, 2]] },
          { eq: `${nuc(6, 3, "Li")} + ${NEU} \\rightarrow ${nuc(4, 2, "He")} + ${nuc(3, 1, "H")}`, L: [[NM(6, "Li"), 6.015123], ["m_n", 1.008665]], R: [[NM(4, "He"), 4.002603], [NM(3, "H"), 3.016049]] },
          { eq: `${nuc(14, 7, "N")} + ${NEU} \\rightarrow ${nuc(14, 6, "C")} + ${nuc(1, 1, "H")}`, L: [[NM(14, "N"), 14.003074], ["m_n", 1.008665]], R: [[NM(14, "C"), 14.003242], [NM(1, "H"), 1.007825]] },
          { eq: `${nuc(27, 13, "Al")} + ${nuc(4, 2, "He")} \\rightarrow ${nuc(30, 15, "P")} + ${NEU}`, L: [[NM(27, "Al"), 26.981538], [NM(4, "He"), 4.002603]], R: [[NM(30, "P"), 29.978314], ["m_n", 1.008665]] },
          { eq: `${nuc(235, 92, "U")} + ${NEU} \\rightarrow ${nuc(141, 56, "Ba")} + ${nuc(92, 36, "Kr")} + 3\\,${NEU}`, L: [[NM(235, "U"), 235.04393], ["m_n", 1.008665]], R: [[NM(141, "Ba"), 140.914403], [NM(92, "Kr"), 91.926173], ["m_n", 1.008665, 3]] },
        ];
        const R = r.pick(RX);
        const ms = (arr) => arr.reduce((s, x) => s + x[1] * (x[2] || 1), 0);
        const mL = ms(R.L);
        const mR = ms(R.R);
        const dm = mL - mR;
        const W = dm * U;
        const all = [...R.L, ...R.R].filter((x, i, a) => a.findIndex((y) => y[0] === x[0]) === i);
        const list = all.map((x) => `$${x[0]} = ${qty(fm(x[1]), "u")}$`).join(", ");
        const multi = R.R.find((x) => x[2] > 1);
        const ex = (x) => (x[2] > 1 ? `${x[2]} \\cdot ${fm(x[1])}` : fm(x[1]));
        return T(
          `${nm} v tabeli poišče atomske mase za reakcijo $${R.eq}$: ${list}. Kolikšna je reakcijska energija? ($1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$; če reakcija energijo porabi, je rezultat negativen.) Zaokroži na dve decimalki.`,
          num(W, "MeV", 2, [M(-W, "Masni primanjkljaj je $m_{pred} - m_{po}$; pazi na vrstni red odštevanja."), M(dm, "Masni primanjkljaj pretvori v energijo ($931{,}5\\ \\mathrm{MeV/u}$)."), multi ? M((dm + (multi[2] - 1) * multi[1]) * U, `Na desni je ${multi[2]}-krat isti delec; vsakega upoštevaj.`) : null]),
          "Seštej mase pred reakcijo in po njej ter ju odštej; razliko pretvori v energijo.",
          all.map((x) => `${x[0]} = ${qty(fm(x[1]), "u")}`).concat(UMEV),
          ["W_r"],
          ["\\Delta m = m_{pred} - m_{po}", "W_r = \\Delta m \\cdot 931{,}5\\ \\mathrm{MeV/u}"],
          [
            `$m_{pred} = ${R.L.map(ex).join(" + ")}\\ \\mathrm{u} = ${qty(fm(mL), "u")}$`,
            `$m_{po} = ${R.R.map(ex).join(" + ")}\\ \\mathrm{u} = ${qty(fm(mR), "u")}$`,
            `$\\Delta m = ${qty(fm(dm), "u")}$${dm < 0 ? " (negativen: reakcija energijo porabi)" : ""}`,
            `$W_r = ${fm(dm)} \\cdot 931{,}5\\ \\mathrm{MeV} ${res(W, 2, "MeV")}$`,
          ],
        );
      }
      if (r.next() < 0.55) {
        const A = r.pick([
          { p: [241, 95, "Am"], d: [237, 93, "Np"], mp: 241.056829, md: 237.048173, name: "americija-241" },
          { p: [226, 88, "Ra"], d: [222, 86, "Rn"], mp: 226.02541, md: 222.017578, name: "radija-226" },
          { p: [210, 84, "Po"], d: [206, 82, "Pb"], mp: 209.982874, md: 205.974465, name: "polonija-210" },
          { p: [238, 92, "U"], d: [234, 90, "Th"], mp: 238.050788, md: 234.043601, name: "urana-238" },
          { p: [222, 86, "Rn"], d: [218, 84, "Po"], mp: 222.017578, md: 218.008973, name: "radona-222" },
        ]);
        const dm = A.mp - A.md - 4.002603;
        const W = dm * U;
        const askA = r.next() < 0.6;
        const Wa = (W * A.d[0]) / A.p[0];
        const Wy = (W * 4) / A.p[0];
        const ans = askA ? Wa : Wy;
        const d = askA ? 2 : 3;
        const k = mestaZa(W, 3, (y) => (y * ans) / W, d);
        return T(
          `Mirujoče jedro ${A.name} razpade z razpadom alfa: $${nuc(...A.p)} \\rightarrow ${nuc(...A.d)} + ${nuc(4, 2, "He")}$. Atomske mase: $M(\\mathrm{${A.p[2]}}) = ${qty(fm(A.mp), "u")}$, $M(\\mathrm{${A.d[2]}}) = ${qty(fm(A.md), "u")}$, $M(\\mathrm{He}) = ${qty("4{,}002603", "u")}$; $1\\ \\mathrm{u}$ ustreza $931{,}5\\ \\mathrm{MeV}$. Kolikšno kinetično energijo dobi ${askA ? "delec alfa" : "odrinjeno jedro"}? Zaokroži ${dw(d)}.`,
          num(ans, "MeV", d, askA ? [M(W, "Del sproščene energije dobi tudi odrinjeno jedro."), M(Wy, "To je energija jedra; lažji delec alfa dobi večji del.")] : [M(Wa, "To je energija delca alfa; težko jedro dobi le majhen del."), M(W, "Večino energije odnese lažji delec alfa."), M((W * 4) / A.d[0], "Deli z vsoto mas obeh produktov, ne le z maso jedra.")]),
          "Najprej izračunaj reakcijsko energijo. Gibalni količini produktov sta enako veliki, zato lažji delec dobi več kinetične energije.",
          [`M(\\mathrm{${A.p[2]}}) = ${qty(fm(A.mp), "u")}`, `M(\\mathrm{${A.d[2]}}) = ${qty(fm(A.md), "u")}`, "M(\\mathrm{He}) = 4{,}002603\\ \\mathrm{u}", UMEV],
          [askA ? "W_\\alpha" : `W_{\\mathrm{${A.d[2]}}}`],
          ["W_r = \\Delta m \\cdot 931{,}5\\ \\mathrm{MeV/u}", "p_\\alpha = p_{jedra},\\ W = \\dfrac{p^2}{2m}", askA ? `W_\\alpha = W_r \\cdot \\dfrac{m_{jedra}}{m_{jedra} + m_\\alpha}` : `W_{jedra} = W_r \\cdot \\dfrac{m_\\alpha}{m_{jedra} + m_\\alpha}`],
          [
            `$\\Delta m = ${fm(A.mp)} - ${fm(A.md)} - 4{,}002603\\ \\mathrm{u} = ${qty(fm(dm), "u")}$`,
            `$W_r = ${fm(dm)} \\cdot 931{,}5\\ \\mathrm{MeV} \\approx ${qty(tx(W, k), "MeV")}$`,
            askA ? `$W_\\alpha = ${tx(W, k)}\\ \\mathrm{MeV} \\cdot \\dfrac{${A.d[0]}}{${A.p[0]}} ${res(Wa, 2, "MeV")}$` : `$W_{jedra} = ${tx(W, k)}\\ \\mathrm{MeV} \\cdot \\dfrac{4}{${A.p[0]}} ${res(Wy, 3, "MeV")}$`,
          ],
        );
      }
      const mv = r.dec(0.5, 5, 1);
      const dT = r.int(20, 80);
      const W1 = r.int(170, 200);
      const Q = mv * 4200 * dT;
      const N = Q / (W1 * MEV_J);
      const mug = N * 3.9e-25 * 1e9;
      const k = 3 + dodatnaMesta((e) => [zaokPot(N, 3 + e) * 3.9e-16, (Q / zaokPot(W1 * MEV_J, 3 + e)) * 3.9e-16, zaokPot(mug * 1e-9, 3 + e) * 1e9], mug, 2);
      return T(
        `${nm} si zamisli, da bi $${qty(tx(mv), "kg")}$ vode segrel${g(nm, "", "a")} za $${dT}\\ \\mathrm{K}$ z energijo cepitve urana-235. Pri vsaki cepitvi se sprosti $${W1}\\ \\mathrm{MeV}$. Koliko urana-235 bi bilo treba razcepiti? ($c_v = 4200\\ \\mathrm{J/(kg\\,K)}$, $1\\ \\mathrm{MeV} = 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}$, masa jedra urana-235 je $3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg}$) Rezultat zapiši v µg in zaokroži na dve decimalki.`,
        num(mug, "µg", 2, [M(mug * MEV_J, "Energijo cepitve pretvori v J: $1\\ \\mathrm{MeV} = 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}$."), M(mug / 1000, "$1\\ \\mathrm{kg} = 10^9\\ \\mathrm{\\mu g}$.")]),
        "Izračunaj toploto za vodo, nato število potrebnih cepitev in iz njega maso urana.",
        [dat("m_v", tx(mv), "kg"), dat("\\Delta T", dT, "K"), dat("W_1", W1, "MeV"), "c_v = 4200\\ \\mathrm{J/(kg\\,K)}", "1\\ \\mathrm{MeV} = 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}", "m_1 = 3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg}"],
        ["m_U"],
        ["Q = m_v c_v \\Delta T", "N = \\dfrac{Q}{W_1}", "m_U = N\\, m_1"],
        [
          `$Q = ${tx(mv)} \\cdot 4200 \\cdot ${dT}\\ \\mathrm{J} = ${qty(tx(Q), "J")}$`,
          `$W_1 = ${W1} \\cdot 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J} \\approx ${qty(sci(W1 * MEV_J, k), "J")}$`,
          `$N = \\dfrac{Q}{W_1} \\approx ${sci(N, k)}$`,
          `$m_U = N \\cdot 3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg} \\approx ${qty(sci(mug * 1e-9, k), "kg")} ${eq(mug, 2)} ${qty(tx(mug, 2), "\\mathrm{\\mu g}")}$`,
        ],
      );
    },
  },
  {
    id: "dod-fiz-ss-reaktor",
    topics: ["FIZ-SS-4/jedrske-reakcije-in-reaktor"],
    gen(level, r) {
      const nm = ime(r);
      const MEVT = "1\\ \\mathrm{MeV} = 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}";
      if (level === 1) {
        if (r.next() < 0.5) {
          const R = r.dec(1, 9, 2);
          const P = (R * 1e19 * 200 * MEV_J) / 1e6;
          return T(
            `V sredici reaktorja se vsako sekundo razcepi $${tx(R)} \\cdot 10^{19}$ jeder urana-235. Pri vsaki cepitvi se sprosti približno $200\\ \\mathrm{MeV}$. Kolikšna je toplotna moč reaktorja? ($${MEVT}$) Rezultat zapiši v MW in zaokroži na celo število.`,
            num(P, "MW", 0, [M(P * 1e6, "Rezultat pretvori v megavate ($1\\ \\mathrm{MW} = 10^6\\ \\mathrm{W}$)."), M(P / 200, "Število cepitev na sekundo pomnoži še z energijo ene cepitve."), M(P * 1e-6, "MeV pretvori v J z $1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}$, ne z $1{,}602 \\cdot 10^{-19}\\ \\mathrm{J}$.")]),
            "Moč je energija na sekundo: pomnoži število cepitev v sekundi z energijo ene cepitve v joulih.",
            [`\\dfrac{N}{t} = ${tx(R)} \\cdot 10^{19}\\ \\mathrm{s^{-1}}`, dat("W_1", 200, "MeV"), MEVT],
            ["P"],
            ["P = \\dfrac{N}{t} \\cdot W_1"],
            [`$W_1 = 200 \\cdot 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J} = 3{,}204 \\cdot 10^{-11}\\ \\mathrm{J}$`, `$P = ${tx(R)} \\cdot 10^{19}\\ \\mathrm{s^{-1}} \\cdot 3{,}204 \\cdot 10^{-11}\\ \\mathrm{J} \\approx ${qty(sci(P * 1e6, mestaPot(P * 1e6, 3, (y) => y / 1e6, 0)), "W")} ${eq(P, 0)} ${qty(tx(P, 0), "MW")}$`],
          );
        }
        const Q = r.pick([
          {
            q: "Kaj je naloga moderatorja (vode) v reaktorju v Krškem?",
            h: "Pomisli, kako hitri so nevtroni, ki nastanejo pri cepitvi, in kakšni nevtroni najlažje razcepijo uran-235.",
            ok: "Upočasni hitre nevtrone, da lažje razcepijo uran-235.",
            wrong: [
              ["Vpija nevtrone in tako uravnava verižno reakcijo.", "Nevtrone vpijajo kontrolne palice in bor; moderator jih upočasnjuje."],
              ["Pospeši nevtrone, da imajo dovolj energije za cepitev.", "Uran-235 veliko lažje razcepijo počasni nevtroni."],
              ["Razcepi jedra urana.", "Jedra razcepijo nevtroni; voda jih le upočasni."],
            ],
          },
          {
            q: "Kaj delajo kontrolne palice iz srebra, indija in kadmija?",
            h: "Pomisli, kako palice, potisnjene globlje v sredico, zmanjšajo število cepitev v naslednji generaciji.",
            ok: "Vpijajo nevtrone.",
            wrong: [
              ["Upočasnjujejo nevtrone.", "To dela moderator (voda); palice nevtrone vpijajo."],
              ["Oddajajo nevtrone, ki sprožijo verižno reakcijo.", "Palice nevtrone vpijajo, ne oddajajo."],
              ["Hladijo sredico reaktorja.", "Sredico hladi voda v primarnem krogu."],
            ],
          },
          {
            q: "Reaktor deluje s stalno močjo. Kolikšen je faktor množenja $k$?",
            h: "Faktor množenja pove, kolikokrat več cepitev je v naslednji generaciji kot v prejšnji.",
            ok: "k = 1",
            wrong: [
              ["k > 1", "Pri $k > 1$ število cepitev narašča in moč raste."],
              ["k < 1", "Pri $k < 1$ verižna reakcija ugaša."],
              ["k = 0", "Pri $k = 0$ se verižna reakcija takoj ustavi."],
            ],
          },
          {
            q: "Zakaj voda v primarnem krogu pri okoli 300 °C ne zavre?",
            h: "Pomisli, od česa je odvisno vrelišče vode.",
            ok: "Ker je pod visokim tlakom, okoli 155 bar.",
            wrong: [
              ["Ker je v njej raztopljena borova kislina.", "Bor vpija nevtrone; vrelišča skoraj ne spremeni."],
              ["Ker jo sproti hladi voda iz Save.", "Sava hladi kondenzator sekundarnega kroga; v primarnem krogu je voda vroča."],
              ["Ker voda pri 300 °C nikoli ne zavre.", "Pri normalnem tlaku voda zavre pri 100 °C; vrelišče dvigne visok tlak."],
            ],
          },
          {
            q: "Zakaj gorivo za reaktor obogatijo?",
            h: "Pomisli, kateri izotop urana počasni nevtroni cepijo in koliko ga je v naravnem uranu.",
            ok: "Da vsebuje več urana-235 (okoli 4 % namesto 0,7 %), ki ga počasni nevtroni cepijo.",
            wrong: [
              ["Da vsebuje več urana-238, ki se lažje cepi.", "Počasni nevtroni cepijo uran-235, ne uran-238."],
              ["Da gorivo gori z višjo temperaturo.", "Uran ne gori; energija nastane pri cepitvi jeder."],
              ["Da izseva manj sevanja.", "Obogatitev poveča delež cepljivega urana-235; s sevanjem ni povezana."],
            ],
          },
        ]);
        return T(`${nm} se pripravlja na maturo. ${Q.q}`, choice(r, Q.ok, Q.wrong), Q.h, ["\\text{reaktor} = \\text{tlačnovodni}"], ["\\text{vloga dela}"], ["k = \\dfrac{N_2}{N_1}"], [`Pravilno: ${Q.ok}`, "Moderator upočasnjuje nevtrone, kontrolne palice in bor jih vpijajo, pri $k = 1$ je moč stalna."]);
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const up = r.next() < 0.5;
          const N1 = r.int(20, 90) * 100;
          const k = up ? r.dec(1.01, 1.1, 2) : r.dec(0.9, 0.99, 2);
          const N2 = Math.round(N1 * k);
          const kk = N2 / N1;
          const o = (x, t) => `k ≈ ${plain(x, 3)}; moč ${t}`;
          return T(
            `${nm} opazuje števec cepitev: v eni generaciji je $${N1}$ cepitev, v naslednji pa $${N2}$. Kolikšen je faktor množenja in kaj se dogaja z močjo reaktorja?`,
            choice(r, o(kk, up ? "narašča" : "pada"), [
              [o(kk, up ? "pada" : "narašča"), up ? "Pri $k > 1$ je v vsaki generaciji več cepitev, zato moč narašča." : "Pri $k < 1$ je v vsaki generaciji manj cepitev, zato moč pada."],
              [o(N1 / N2, up ? "pada" : "narašča"), "Faktor množenja je $N_2/N_1$ (nova generacija deljena s prejšnjo), ne obratno."],
              [o(kk, "je stalna"), "Stalna moč pomeni $k = 1$, torej enako število cepitev v vsaki generaciji."],
            ]),
            "Faktor množenja je število cepitev v novi generaciji, deljeno s številom v prejšnji.",
            [`N_1 = ${N1}`, `N_2 = ${N2}`],
            ["k"],
            ["k = \\dfrac{N_2}{N_1}"],
            [`$k = \\dfrac{${N2}}{${N1}} \\approx ${tx(kk, 3)}$`, up ? "$k > 1$: število cepitev in moč naraščata." : "$k < 1$: število cepitev in moč padata."],
          );
        }
        const Pt = r.int(15, 35) * 100;
        const eta = r.dec(0.3, 0.36, 2);
        const Pel = eta * Pt;
        const Po = Pt - Pel;
        return T(
          `Jedrska elektrarna ima toplotno moč $${Pt}\\ \\mathrm{MW}$ in izkoristek $${tx(eta * 100)}\\ \\%$. Kolikšen toplotni tok odnaša hladilna voda v reko? Zaokroži na celo število.`,
          num(Po, "MW", 0, [M(Pel, "To je električna moč; v reko gre preostanek toplote."), M(Pt, "Del toplotne moči se spremeni v električno."), M(Pt * (1 + eta), "Električno moč odštej od toplotne, ne prištej.")]),
          "Izkoristek pove, kolikšen del toplotne moči postane električna; preostanek odnese hladilna voda.",
          [dat("P_t", Pt, "MW"), `\\eta = ${tx(eta * 100)}\\ \\%`],
          ["P_{odv}"],
          ["P_{el} = \\eta\\, P_t", "P_{odv} = P_t - P_{el}"],
          [`$P_{el} = ${tx(eta)} \\cdot ${Pt}\\ \\mathrm{MW} = ${qty(tx(Pel), "MW")}$`, `$P_{odv} = ${Pt} - ${tx(Pel)}\\ \\mathrm{MW} ${res(Po, 0, "MW")}$`],
        );
      }
      if (r.next() < 0.5) {
        const Pel = r.int(60, 110) * 10;
        const eta = r.dec(0.31, 0.35, 2);
        const Pt = Pel / eta;
        const N = (Pt * 1e6 * 86400) / (200 * MEV_J);
        const m = N * 3.9e-25;
        return T(
          `Elektrarna z električno močjo $${Pel}\\ \\mathrm{MW}$ in izkoristkom $${tx(eta * 100)}\\ \\%$ obratuje ves dan. Koliko urana-235 se v tem času razcepi, če se pri vsaki cepitvi sprosti $200\\ \\mathrm{MeV}$? ($${MEVT}$, masa jedra urana-235 je $3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg}$) Zaokroži na dve decimalki.`,
          num(m, "kg", 2, [M(m * eta, "Uran sprošča toploto; električna moč je le njen del. Najprej izračunaj toplotno moč."), M(m / 24, "En dan ima $86\\,400\\ \\mathrm{s}$, ne $3600\\ \\mathrm{s}$."), M(m * eta * eta, "Toplotna moč je $P_{el}/\\eta$, ne $\\eta P_{el}$.")]),
          "Iz električne moči in izkoristka najprej izračunaj toplotno moč, nato energijo v enem dnevu in število cepitev.",
          [dat("P_{el}", Pel, "MW"), `\\eta = ${tx(eta * 100)}\\ \\%`, dat("t", "86\\,400", "s"), dat("W_1", 200, "MeV"), MEVT, "m_1 = 3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg}"],
          ["m"],
          ["P_t = \\dfrac{P_{el}}{\\eta}", "N = \\dfrac{P_t\\, t}{W_1}", "m = N\\, m_1"],
          [
            `$P_t = \\dfrac{${Pel}}{${tx(eta)}}\\ \\mathrm{MW} \\approx ${qty(tx(Pt, 1), "MW")}$`,
            `$W = P_t t \\approx ${tx(Pt, 1)} \\cdot 10^6\\ \\mathrm{W} \\cdot 86\\,400\\ \\mathrm{s} \\approx ${qty(sci(Pt * 1e6 * 86400, 3), "J")}$`,
            `$N = \\dfrac{W}{200 \\cdot 1{,}602 \\cdot 10^{-13}\\ \\mathrm{J}} \\approx ${sci(N, mestaPot(N, 3, (y) => y * 3.9e-25, 2))}$`,
            `$m = N \\cdot 3{,}90 \\cdot 10^{-25}\\ \\mathrm{kg} ${res(m, 2, "kg")}$`,
          ],
        );
      }
      const Pt = r.int(15, 35) * 100;
      const eta = r.dec(0.3, 0.36, 2);
      const dT = r.dec(6, 12, 1);
      const Po = Pt * (1 - eta);
      const q = (Po * 1e6) / (4200 * dT) / 1000;
      return T(
        `Elektrarna ima toplotno moč $${Pt}\\ \\mathrm{MW}$ in izkoristek $${tx(eta * 100)}\\ \\%$. Toploto, ki ne postane električna energija, odnaša rečna voda, ki se pri tem segreje za $${qty(tx(dT), "K")}$. Koliko kubičnih metrov vode mora vsako sekundo teči skozi kondenzator? ($c_v = 4200\\ \\mathrm{J/(kg\\,K)}$, $\\rho = 1000\\ \\mathrm{kg/m^3}$) Zaokroži na eno decimalko.`,
        num(q, "m³/s", 1, [M((Pt * 1e6) / (4200 * dT) / 1000, "V vodo gre le toplota, ki ne postane električna energija."), M((Pt * eta * 1e6) / (4200 * dT) / 1000, "To je električna moč; reka odnaša preostanek toplote."), M((Po * 1e6) / (4200 * dT), "Masni tok v kg/s pretvori v prostorninski tok v m³/s.")], { unitAlternatives: ["m3/s", "m^3/s"] }),
        "Izračunaj toplotni tok, ki gre v reko, nato z enačbo za toploto maso vode, ki jo vsako sekundo segreje.",
        [dat("P_t", Pt, "MW"), `\\eta = ${tx(eta * 100)}\\ \\%`, dat("\\Delta T", tx(dT), "K"), "c_v = 4200\\ \\mathrm{J/(kg\\,K)}", "\\rho = 1000\\ \\mathrm{kg/m^3}"],
        ["\\Phi_V"],
        ["P_{odv} = (1 - \\eta) P_t", "P_{odv} = \\dfrac{m}{t} c_v \\Delta T", "\\Phi_V = \\dfrac{m/t}{\\rho}"],
        [`$P_{odv} = (1 - ${tx(eta)}) \\cdot ${Pt}\\ \\mathrm{MW} = ${qty(tx(Po), "MW")}$`, `$\\dfrac{m}{t} = \\dfrac{${tx(Po)} \\cdot 10^6}{4200 \\cdot ${tx(dT)}}\\ \\mathrm{kg/s} ${res(q * 1000, mestaZa(q * 1000, 0, (y) => y / 1000, 1), "kg/s")}$`, `$\\Phi_V = \\dfrac{m/t}{\\rho} ${res(q, 1, "m^3/s")}$`],
      );
    },
  },
  // ---------------- 4. letnik: meritve, grafi in poročilo ----------------
  {
    id: "dod-fiz-ss-meritve-napake",
    topics: ["FIZ-SS-4/meritve-grafi-in-porocilo"],
    gen(level, r) {
      const nm = ime(r);
      const pm = (x, dx, u, d = 1) => `(${tx(x, d)} \\pm ${tx(dx)})\\ \\mathrm{${u}}`;
      if (level === 1) {
        if (r.next() < 0.5) {
          const da = r.pick([0.1, 0.2, 0.5]);
          const db = r.pick([0.1, 0.2, 0.5]);
          const S = r.pick([
            { a: [170, 200], b: [60, 140], u: "cm", t: (A, B) => `${nm} izmeri višino kavlja, na katerem visi nihalo, $h_1 = ${A}$, in višino središča kroglice $h_2 = ${B}$. Dolžina nihala je $l = h_1 - h_2$.`, s: ["h_1", "h_2", "l"], op: "-" },
            { a: [145, 175], b: [2, 8], u: "cm", t: (A, B) => `Septembra je bil${g(nm, "", "a")} ${nm} visok${g(nm, "", "a")} $h_1 = ${A}$, junija pa $h_2 = ${B}$. Rast je $r = h_2 - h_1$.`, s: ["h_1", "h_2", "r"], op: "rast" },
            { a: [80, 150], b: [100, 250], u: "g", t: (A, B) => `Prazna čaša ima maso $m_1 = ${A}$, čaša z vodo pa $m_2 = ${B}$. Masa vode je $m = m_2 - m_1$.`, s: ["m_1", "m_2", "m"], op: "voda" },
            { a: [20, 60], b: [20, 60], u: "cm", t: (A, B) => `${nm} položi skupaj dve palici z dolžinama $a = ${A}$ in $b = ${B}$. Skupna dolžina je $l = a + b$.`, s: ["a", "b", "l"], op: "+" },
          ]);
          let A = r.dec(S.a[0], S.a[1], 1);
          let B = r.dec(S.b[0], S.b[1], 1);
          if (S.op === "rast") B = roundHalfUp(A + B, 1);
          if (S.op === "voda") B = roundHalfUp(A + B, 1);
          const D = da + db;
          const val = S.op === "+" ? A + B : S.op === "-" ? A - B : B - A;
          return T(
            `${S.t(pm(A, da, S.u), pm(B, db, S.u))} Kolikšna je absolutna napaka $\\Delta ${S.s[2]}$? Zaokroži na eno decimalko.`,
            num(D, S.u, 1, [M(Math.abs(da - db), "Tudi pri razliki se absolutni napaki seštejeta, ne odštejeta."), M(Math.max(da, db), "Upoštevati moraš napaki obeh meritev."), M(val, `To je vrednost $${S.s[2]}$, ne njena napaka.`)]),
            "Pomisli na najslabši primer: kdaj je rezultat največji in kdaj najmanjši?",
            [dat(`\\Delta ${S.s[0]}`, tx(da), S.u), dat(`\\Delta ${S.s[1]}`, tx(db), S.u)],
            [`\\Delta ${S.s[2]}`],
            ["\\Delta x = \\Delta a + \\Delta b \\quad (x = a \\pm b)"],
            [`$${S.s[2]} = ${qty(tx(val, 1), S.u)}$`, `Pri vsoti in razliki se absolutni napaki seštejeta: $\\Delta ${S.s[2]} = ${tx(da)} + ${qty(tx(db), S.u)} = ${qty(tx(D, 1), S.u)}$`],
          );
        }
        const S = r.pick([
          { what: "Rob kovinske kocke", s: "a", q: "prostornine kocke", n: 3, lo: 2, hi: 6, xd: 2, dxs: [0.01, 0.02, 0.05], f: "V = a^3" },
          { what: "Premer jeklene kroglice", s: "d", q: "prostornine kroglice", n: 3, lo: 0.5, hi: 2.5, xd: 2, dxs: [0.01, 0.02], f: "V = \\dfrac{\\pi d^3}{6}" },
          { what: "Stranica kvadratne ploščice", s: "a", q: "ploščine ploščice", n: 2, lo: 5, hi: 30, xd: 1, dxs: [0.1, 0.2], f: "S = a^2" },
          { what: "Polmer okrogle mize", s: "r", q: "ploščine mize", n: 2, lo: 40, hi: 80, xd: 1, dxs: [0.2, 0.5], f: "S = \\pi r^2" },
        ]);
        const x = r.dec(S.lo, S.hi, S.xd);
        const dx = r.pick(S.dxs);
        const rel = ((S.n * dx) / x) * 100;
        const d = rel < 0.1 ? 3 : rel < 1 ? 2 : 1;
        const k = mestaZa(rel / S.n, 3, (y) => S.n * y, d);
        return T(
          `${S.what} meri $${S.s} = ${pm(x, dx, "cm", S.xd)}$. Kolikšna je relativna napaka ${S.q}? Odgovor zapiši v odstotkih in zaokroži ${dw(d)}.`,
          num(rel, "%", d, [M(rel / S.n, "Pri potenci se relativna napaka pomnoži z eksponentom."), M((S.n * dx) / x, "Količnik pretvori v odstotke (pomnoži s 100 %).")]),
          `Količina je sorazmerna z $${S.s}^${S.n}$; ugotovi, kolikokrat se pri tem pomnoži relativna napaka.`,
          [dat(S.s, tx(x, S.xd), "cm"), dat(`\\Delta ${S.s}`, tx(dx), "cm")],
          [`\\delta_{${S.f[0]}}`],
          [S.f, `\\delta_{x} = n\\,\\delta_{${S.s}} \\quad (x \\propto ${S.s}^n)`],
          [`$\\delta_{${S.s}} = \\dfrac{${tx(dx)}}{${tx(x, S.xd)}} \\cdot 100\\ \\% \\approx ${tx(rel / S.n, k)}\\ \\%$`, `$\\delta = ${S.n} \\cdot \\dfrac{${tx(dx)}}{${tx(x, S.xd)}} \\cdot 100\\ \\% ${res(rel, d, "\\%")}$${S.f.includes("pi") ? " (število $\\pi$ je natančno)" : ""}`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          const m = r.dec(45, 95, 1);
          const dm = r.pick([0.1, 0.5]);
          const h = r.dec(1.5, 1.95, 2);
          const dh = 0.01;
          const itm = m / (h * h);
          const dl = dm / m + (2 * dh) / h;
          const D = itm * dl;
          const k = dodatnaMesta((e) => [dl, roundHalfUp(dm / m, 4 + e) + 2 * roundHalfUp(dh / h, 4 + e)].map((y) => roundHalfUp(y, 4 + e) * roundHalfUp(itm, 2 + e)), D, 1);
          return T(
            `${nm} izmeri svojo maso $m = ${pm(m, dm, "kg")}$ in višino $h = ${pm(h, dh, "m", 2)}$. Indeks telesne mase je $\\mathrm{ITM} = m/h^2$. Kolikšna je absolutna napaka ITM? Zaokroži na eno decimalko.`,
            num(D, "kg/m²", 1, [M(itm * (dm / m + dh / h), "Višina je v formuli na kvadrat, zato njeno relativno napako podvoji."), M(itm * Math.abs(dm / m - (2 * dh) / h), "Tudi pri deljenju se relativni napaki seštejeta."), M(dm + 2 * dh, "Seštej relativni napaki, ne absolutnih; nato pomnoži z ITM.")], { unitAlternatives: ["kg/m^2", "kg/m2"] }),
            "Izračunaj ITM, nato relativni napaki mase in višine. Pri kvadratu se relativna napaka podvoji.",
            [dat("m", tx(m), "kg"), dat("\\Delta m", tx(dm), "kg"), dat("h", tx(h, 2), "m"), dat("\\Delta h", tx(dh), "m")],
            ["\\Delta\\mathrm{ITM}"],
            ["\\mathrm{ITM} = \\dfrac{m}{h^2}", "\\delta_{\\mathrm{ITM}} = \\delta_m + 2\\,\\delta_h", "\\Delta\\mathrm{ITM} = \\delta_{\\mathrm{ITM}} \\cdot \\mathrm{ITM}"],
            [
              `$\\mathrm{ITM} = \\dfrac{${tx(m)}}{${tx(h, 2)}^2}\\ \\mathrm{kg/m^2} \\approx ${qty(tx(itm, 2 + k), "kg/m^2")}$`,
              `$\\delta_m = \\dfrac{${tx(dm)}}{${tx(m)}} \\approx ${tx(dm / m, 4 + k)},\\quad \\delta_h = \\dfrac{${tx(dh)}}{${tx(h, 2)}} \\approx ${tx(dh / h, 4 + k)}$`,
              `$\\delta_{\\mathrm{ITM}} = ${tx(dm / m, 4 + k)} + 2 \\cdot ${tx(dh / h, 4 + k)} \\approx ${tx(dl, 4 + k)}$`,
              `$\\Delta\\mathrm{ITM} = ${tx(dl, 4 + k)} \\cdot ${tx(itm, 2 + k)}\\ \\mathrm{kg/m^2} ${res(D, 1, "kg/m^2")}$`,
            ],
          );
        }
        const m = r.dec(0.2, 1.5, 2);
        const dm = 0.01;
        const v = r.dec(0.4, 2.5, 2);
        const dv = r.pick([0.02, 0.05]);
        const W = (m * v * v) / 2;
        const dl = dm / m + (2 * dv) / v;
        const D = W * dl;
        const k = 4 + dodatnaMesta((e) => roundHalfUp(W, 4 + e) * roundHalfUp(dl, 4 + e), D, 3);
        const what = r.pick(["Voziček na zračni progi", "Igrača na kolesih", "Voziček po klancu", "Drsnik na vodoravni progi"]);
        return T(
          `${what} ima maso $m = ${pm(m, dm, "kg", 2)}$, ${nm} pa s svetlobnimi vrati izmeri hitrost $v = ${pm(v, dv, "m/s", 2)}$. Kolikšna je absolutna napaka kinetične energije? Zaokroži na tri decimalke.`,
          num(D, "J", 3, [M(W * (dm / m + dv / v), "Hitrost je v formuli na kvadrat, zato njeno relativno napako podvoji."), M(2 * D, "Kinetična energija je $\\frac{1}{2} m v^2$; ne pozabi na $\\frac{1}{2}$."), M(W * dl * 100, "Relativno napako uporabi kot decimalno število, ne v odstotkih.")]),
          "Napaka $W_k$ sledi iz relativnih napak; $v$ nastopa na kvadrat.",
          [dat("m", tx(m, 2), "kg"), dat("\\Delta m", tx(dm), "kg"), dat("v", tx(v, 2), "m/s"), dat("\\Delta v", tx(dv), "m/s")],
          ["\\Delta W_k"],
          ["W_k = \\dfrac{1}{2} m v^2", "\\delta_W = \\delta_m + 2\\,\\delta_v", "\\Delta W_k = \\delta_W \\cdot W_k"],
          [
            `$W_k = \\dfrac{1}{2} \\cdot ${tx(m, 2)} \\cdot ${tx(v, 2)}^2\\ \\mathrm{J} ${res(W, k, "J")}$`,
            `$\\delta_W = \\dfrac{${tx(dm)}}{${tx(m, 2)}} + 2 \\cdot \\dfrac{${tx(dv)}}{${tx(v, 2)}} \\approx ${tx(dl, k)}$`,
            `$\\Delta W_k = ${tx(dl, k)} \\cdot ${tx(W, k)}\\ \\mathrm{J} ${res(D, 3, "J")}$`,
          ],
        );
      }
      if (r.next() < 0.55) {
        const l = r.dec(0.4, 1.2, 3);
        const dl = r.pick([0.002, 0.003, 0.005]);
        const N = r.pick([10, 20]);
        const dt = r.pick([0.1, 0.2, 0.3]);
        const gt = r.dec(9.75, 9.86, 3);
        const t = roundHalfUp(N * 2 * Math.PI * Math.sqrt(l / gt), 1);
        const Tp = t / N;
        const dT = dt / N;
        const gg = (4 * Math.PI * Math.PI * l) / (Tp * Tp);
        const rel = dl / l + (2 * dT) / Tp;
        const D = gg * rel;
        const k = dodatnaMesta((e) => roundHalfUp(gg, 3 + e) * roundHalfUp(rel, 4 + e), D, 2);
        return T(
          `${nm} meri težni pospešek z nitnim nihalom dolžine $l = ${pm(l, dl, "m", 3)}$. Čas $${N}$ nihajev je $t = ${pm(t, dt, "s")}$. Kolikšna je absolutna napaka izmerjenega $g$? Zaokroži na dve decimalki.`,
          num(D, "m/s²", 2, [M(gg * (dl / l + dT / Tp), "Nihajni čas je v formuli na kvadrat, zato njegovo relativno napako podvoji."), M(gg * (dl / l + (2 * dt) / Tp), `Napako časa deli s številom nihajev: $\\Delta T = \\Delta t / ${N}$.`), M(gg * (dl / l), "Upoštevaj tudi napako nihajnega časa.")], { unitAlternatives: ["m/s^2", "m/s2"] }),
          "Najprej izračunaj nihajni čas in njegovo napako (obe deliš s številom nihajev), nato $g$ in njegovo relativno napako.",
          [dat("l", tx(l, 3), "m"), dat("\\Delta l", tx(dl), "m"), `N = ${N}`, dat("t", tx(t, 1), "s"), dat("\\Delta t", tx(dt), "s")],
          ["\\Delta g"],
          ["T = \\dfrac{t}{N},\\ \\Delta T = \\dfrac{\\Delta t}{N}", "g = \\dfrac{4\\pi^2 l}{T^2}", "\\delta_g = \\delta_l + 2\\,\\delta_T"],
          [
            `$T = \\dfrac{${tx(t, 1)}}{${N}}\\ \\mathrm{s} = ${qty(tx(Tp), "s")},\\quad \\Delta T = \\dfrac{${tx(dt)}}{${N}}\\ \\mathrm{s} = ${qty(tx(dT), "s")}$`,
            `$g = \\dfrac{4\\pi^2 \\cdot ${tx(l, 3)}}{${tx(Tp)}^2}\\ \\mathrm{m/s^2} \\approx ${qty(tx(gg, 3 + k), "m/s^2")}$`,
            `$\\delta_g = \\dfrac{${tx(dl)}}{${tx(l, 3)}} + 2 \\cdot \\dfrac{${tx(dT)}}{${tx(Tp)}} \\approx ${tx(rel, 4 + k)}$`,
            `$\\Delta g = ${tx(rel, 4 + k)} \\cdot ${tx(gg, 3 + k)}\\ \\mathrm{m/s^2} ${res(D, 2, "m/s^2")}$`,
          ],
        );
      }
      let dl, dT;
      do {
        dl = r.dec(0.2, 2, 1);
        dT = r.dec(0.3, 1.5, 1);
      } while (Math.abs(dT - dl / 2) < 0.15);
      const meter = "Boljši meter, ki prepolovi napako dolžine.";
      const time = "Merjenje 20 namesto 10 nihajev, ki prepolovi napako nihajnega časa.";
      const tBetter = dT > dl / 2;
      const gainL = dl / 2;
      const gainT = dT;
      const pc = (x) => `${tx(x)}\\ \\%`;
      return T(
        `${nm} meri $g$ z nihalom. Relativna napaka dolžine je $\\delta_l = ${pc(dl)}$, nihajnega časa pa $\\delta_T = ${pc(dT)}$. Kaj bolj zmanjša relativno napako $g$?`,
        choice(r, tBetter ? time : meter, [
          tBetter ? [meter, `Boljši meter zmanjša $\\delta_g$ le za $${pc(gainL)}$, daljše merjenje časa pa za $${pc(gainT)}$, ker je $T$ v formuli na kvadrat.`] : [time, `Daljše merjenje časa zmanjša $\\delta_g$ za $${pc(gainT)}$, boljši meter pa za $${pc(gainL)}$.`],
          ["Oboje enako, saj se obe napaki prepolovita.", "Napaka $T$ šteje dvakrat ($\\delta_g = \\delta_l + 2\\delta_T$), zato prepolovitev ne prinese enakega zmanjšanja."],
          ["Nobeno: napaka $g$ je odvisna le od tega, kako natančen je $\\pi$.", "Število $4\\pi^2$ je natančno; $\\delta_g$ je odvisna od napak $l$ in $T$."],
        ]),
        "Zapiši $\\delta_g$ z $\\delta_l$ in $\\delta_T$ ter izračunaj, za koliko se zmanjša v vsakem primeru.",
        [`\\delta_l = ${pc(dl)}`, `\\delta_T = ${pc(dT)}`],
        ["\\text{večje zmanjšanje } \\delta_g"],
        ["g = \\dfrac{4\\pi^2 l}{T^2}", "\\delta_g = \\delta_l + 2\\,\\delta_T"],
        [
          `Zdaj: $\\delta_g = ${tx(dl)} + 2 \\cdot ${tx(dT)} = ${pc(dl + 2 * dT)}$`,
          `Boljši meter: $\\delta_g = ${tx(dl / 2)} + 2 \\cdot ${tx(dT)} = ${pc(dl / 2 + 2 * dT)}$; več nihajev: $\\delta_g = ${tx(dl)} + 2 \\cdot ${tx(dT / 2)} = ${pc(dl + dT)}$`,
          tBetter ? "Bolj pomaga merjenje več nihajev." : "Bolj pomaga boljši meter.",
        ],
      );
    },
  },
  {
    id: "dod-fiz-ss-meritve-graf",
    topics: ["FIZ-SS-4/meritve-grafi-in-porocilo"],
    gen(level, r) {
      const nm = ime(r);
      const pt = (name, x, xu, y, yu, dx = 2, dy = 2) => `${name}(${qty(tx(x, dx), xu)};\\ ${qty(tx(y, dy), yu)})`;
      const nihalo = () => {
        const kt = (4 * Math.PI * Math.PI) / r.dec(9.6, 10, 2);
        const xA = r.dec(0.1, 0.3, 2);
        const xB = r.dec(0.8, 1.2, 2);
        const yA = roundHalfUp(kt * xA, 2);
        const yB = roundHalfUp(kt * xB, 2);
        return { xA, xB, yA, yB, k: (yB - yA) / (xB - xA) };
      };
      if (level === 1) {
        if (r.next() < 0.5) {
          const P = nihalo();
          return T(
            `${nm} nariše graf $T^2$ v odvisnosti od dolžine nihala $l$ in skozi merske točke potegne premico. Na premici izbere točki $${pt("A", P.xA, "m", P.yA, "s^2")}$ in $${pt("B", P.xB, "m", P.yB, "s^2")}$. Kolikšen je naklon premice? Zaokroži na dve decimalki.`,
            num(P.k, "s²/m", 2, [M(1 / P.k, "Naklon je $\\Delta y / \\Delta x$: spremembo na navpični osi deli s spremembo na vodoravni."), M((4 * Math.PI * Math.PI) / P.k, "To je že težni pospešek; vprašanje sprašuje po naklonu.")], { unitAlternatives: ["s^2/m", "s2/m"] }),
            "Naklon je sprememba količine na navpični osi, deljena s spremembo na vodoravni osi.",
            [dat("l_A", tx(P.xA, 2), "m"), dat("T_A^2", tx(P.yA, 2), "s^2"), dat("l_B", tx(P.xB, 2), "m"), dat("T_B^2", tx(P.yB, 2), "s^2")],
            ["k"],
            ["k = \\dfrac{T_B^2 - T_A^2}{l_B - l_A}"],
            [`$\\Delta(T^2) = ${tx(P.yB, 2)} - ${qty(tx(P.yA, 2), "s^2")} = ${qty(tx(P.yB - P.yA, 2), "s^2")},\\quad \\Delta l = ${tx(P.xB, 2)} - ${qty(tx(P.xA, 2), "m")} = ${qty(tx(P.xB - P.xA, 2), "m")}$`, `$k = \\dfrac{${tx(P.yB - P.yA, 2)}}{${tx(P.xB - P.xA, 2)}}\\ \\mathrm{s^2/m} ${res(P.k, 2, "s^2/m")}$`],
          );
        }
        const k = r.dec(3.95, 4.15, 2);
        const Tp = r.dec(0.8, 2.2, 2);
        const l = (Tp * Tp) / k;
        return T(
          `Na ${r.pick(["Nikinem", "Lukovem", "Zalinem", "Timovem"])} grafu $T^2$ v odvisnosti od dolžine nihala $l$ gre premica skozi izhodišče in ima naklon $k = ${qty(tx(k), "s^2/m")}$. Pri kateri dolžini nihala je nihajni čas $T = ${qty(tx(Tp), "s")}$? Zaokroži na dve decimalki.`,
          num(l, "m", 2, [M(Tp / k, "Na navpični osi je $T^2$, ne $T$: nihajni čas najprej kvadriraj."), M(Tp * Tp * k, "Iz $T^2 = k\\,l$ izrazi $l$: deliš s $k$.")]),
          "Zapiši enačbo premice skozi izhodišče in vanjo vstavi kvadrat nihajnega časa.",
          [dat("k", tx(k), "s^2/m"), dat("T", tx(Tp), "s")],
          ["l"],
          ["T^2 = k\\, l"],
          [`$T^2 = ${tx(Tp)}^2\\ \\mathrm{s^2} = ${qty(tx(Tp * Tp, 4), "s^2")}$`, `$l = \\dfrac{T^2}{k} = \\dfrac{${tx(Tp * Tp, 4)}}{${tx(k)}}\\ \\mathrm{m} ${res(l, 2, "m")}$`],
        );
      }
      if (level === 2) {
        const kind = r.pick(["g", "vzmet", "pad"]);
        if (kind === "g") {
          const P = nihalo();
          const gg = (4 * Math.PI * Math.PI) / P.k;
          const mest = mestaZa(P.k, 4, (x) => (4 * Math.PI * Math.PI) / x, 2);
          return T(
            `Na grafu $T^2$ v odvisnosti od $l$ ${nm} na premici najboljšega prileganja izbere točki $${pt("A", P.xA, "m", P.yA, "s^2")}$ in $${pt("B", P.xB, "m", P.yB, "s^2")}$. Kolikšen težni pospešek dobi iz naklona? Zaokroži na dve decimalki.`,
            num(gg, "m/s²", 2, [M(4 * Math.PI * Math.PI * P.k, "Iz $k = 4\\pi^2/g$ sledi $g = 4\\pi^2/k$: s $k$ deliš."), M((Math.PI * Math.PI) / P.k, "Kvadrat od $2\\pi$ je $4\\pi^2$."), M(1 / P.k, "Naklon ni neposredno $g$; uporabi $g = 4\\pi^2/k$.")], { unitAlternatives: ["m/s^2", "m/s2"] }),
            "Iz enačbe nihala zapiši $T^2$ kot linearno funkcijo $l$ in poveži naklon z $g$.",
            [dat("l_A", tx(P.xA, 2), "m"), dat("T_A^2", tx(P.yA, 2), "s^2"), dat("l_B", tx(P.xB, 2), "m"), dat("T_B^2", tx(P.yB, 2), "s^2")],
            ["g"],
            ["T^2 = \\dfrac{4\\pi^2}{g}\\, l", "k = \\dfrac{\\Delta(T^2)}{\\Delta l}", "g = \\dfrac{4\\pi^2}{k}"],
            [`$k = \\dfrac{${tx(P.yB, 2)} - ${tx(P.yA, 2)}}{${tx(P.xB, 2)} - ${tx(P.xA, 2)}}\\ \\mathrm{s^2/m} \\approx ${qty(tx(P.k, mest), "s^2/m")}$`, `$g = \\dfrac{4\\pi^2}{${tx(P.k, mest)}}\\ \\mathrm{m/s^2} ${res(gg, 2, "m/s^2")}$`],
          );
        }
        if (kind === "vzmet") {
          const kv = r.int(10, 80);
          const K = (4 * Math.PI * Math.PI) / kv;
          const xA = r.dec(0.05, 0.2, 2);
          const xB = r.dec(0.4, 0.8, 2);
          const yA = roundHalfUp(K * xA, 3);
          const yB = roundHalfUp(K * xB, 3);
          const kk = (yB - yA) / (xB - xA);
          const kx = (4 * Math.PI * Math.PI) / kk;
          const k = mestaZa(kk, 4, (y) => (4 * Math.PI * Math.PI) / y, 1);
          return T(
            `${nm} na vzmet obeša različne uteži in meri nihajni čas. Na grafu $T^2$ v odvisnosti od mase $m$ izbere na premici točki $${pt("A", xA, "kg", yA, "s^2", 2, 3)}$ in $${pt("B", xB, "kg", yB, "s^2", 2, 3)}$. Kolikšen je koeficient vzmeti? Zaokroži na eno decimalko.`,
            num(kx, "N/m", 1, [M(kk, "To je naklon grafa; koeficient vzmeti je $4\\pi^2$ deljeno z naklonom."), M(1 / kk, "Uporabi $k = 4\\pi^2/\\text{naklon}$; manjka faktor $4\\pi^2$."), M(4 * Math.PI * Math.PI * kk, "Iz naklona $4\\pi^2/k$ izrazi $k$: deli $4\\pi^2$ z naklonom.")]),
            "Kvadriraj enačbo za nihajni čas nihala na vzmeti: kaj je naklon premice $T^2(m)$?",
            [dat("m_A", tx(xA, 2), "kg"), dat("T_A^2", tx(yA, 3), "s^2"), dat("m_B", tx(xB, 2), "kg"), dat("T_B^2", tx(yB, 3), "s^2")],
            ["k"],
            ["T^2 = \\dfrac{4\\pi^2}{k}\\, m", "\\text{naklon} = \\dfrac{\\Delta(T^2)}{\\Delta m} = \\dfrac{4\\pi^2}{k}"],
            [`$\\text{naklon} = \\dfrac{${tx(yB, 3)} - ${tx(yA, 3)}}{${tx(xB, 2)} - ${tx(xA, 2)}}\\ \\mathrm{s^2/kg} \\approx ${qty(tx(kk, k), "s^2/kg")}$`, `$k = \\dfrac{4\\pi^2}{${tx(kk, k)}}\\ \\mathrm{N/m} ${res(kx, 1, "N/m")}$`],
          );
        }
        const gt = r.dec(9.6, 10, 2);
        const xA = r.dec(0.03, 0.08, 3);
        const xB = r.dec(0.2, 0.4, 3);
        const yA = roundHalfUp((gt / 2) * xA, 3);
        const yB = roundHalfUp((gt / 2) * xB, 3);
        const kk = (yB - yA) / (xB - xA);
        const gg = 2 * kk;
        const k = mestaZa(kk, 4, (y) => 2 * y, 2);
        return T(
          `${nm} spušča kroglico z različnih višin $s$ in meri čas padanja $t$. Na graf $s$ v odvisnosti od $t^2$ nariše premico in na njej izbere točki $${pt("A", xA, "s^2", yA, "m", 3, 3)}$ in $${pt("B", xB, "s^2", yB, "m", 3, 3)}$. Kolikšen je težni pospešek? Zaokroži na dve decimalki.`,
          num(gg, "m/s²", 2, [M(kk, "Iz $s = \\frac{g}{2} t^2$ je naklon $g/2$; pomnoži ga z 2."), M(2 / kk, "Naklon je $\\Delta s / \\Delta(t^2)$, ne obratno."), M(kk / 2, "Naklon je $g/2$, zato je $g$ dvakratnik naklona.")], { unitAlternatives: ["m/s^2", "m/s2"] }),
          "Zapiši pot prostega pada in ugotovi, kaj je naklon premice $s(t^2)$.",
          [dat("t_A^2", tx(xA, 3), "s^2"), dat("s_A", tx(yA, 3), "m"), dat("t_B^2", tx(xB, 3), "s^2"), dat("s_B", tx(yB, 3), "m")],
          ["g"],
          ["s = \\dfrac{g}{2}\\, t^2", "\\text{naklon} = \\dfrac{\\Delta s}{\\Delta(t^2)} = \\dfrac{g}{2}"],
          [`$\\text{naklon} = \\dfrac{${tx(yB, 3)} - ${tx(yA, 3)}}{${tx(xB, 3)} - ${tx(xA, 3)}}\\ \\mathrm{m/s^2} \\approx ${qty(tx(kk, k), "m/s^2")}$`, `$g = 2 \\cdot ${tx(kk, k)}\\ \\mathrm{m/s^2} ${res(gg, 2, "m/s^2")}$`],
        );
      }
      if (r.next() < 0.5) {
        const kt = (4 * Math.PI * Math.PI) / r.dec(9.7, 9.9, 2);
        const rr = r.dec(1, 3, 1) / 100;
        const xA = r.dec(0.2, 0.4, 2);
        const xB = r.dec(0.9, 1.2, 2);
        const yA = roundHalfUp(kt * (xA + rr), 3);
        const yB = roundHalfUp(kt * (xB + rr), 3);
        const kk = (yB - yA) / (xB - xA);
        const b = yA - kk * xA;
        const rc = (b / kk) * 100;
        if (rc <= 0.2) return null;
        return T(
          `${nm} je dolžino nihala meril${g(nm, "", "a")} od kavlja do vrha kroglice, ne do njenega središča. Premica na grafu $T^2(l)$ zato ne gre skozi izhodišče; na njej ležita točki $${pt("A", xA, "m", yA, "s^2", 2, 3)}$ in $${pt("B", xB, "m", yB, "s^2", 2, 3)}$. Kolikšen je polmer kroglice? Rezultat zapiši v cm in zaokroži na eno decimalko.`,
          num(rc, "cm", 1, [M(b * 100, "Presečišče z navpično osjo je $k\\,r$; deli ga še z naklonom."), M(b / kk, "Rezultat pretvori v centimetre."), M(2 * rc, "Premica je premaknjena za polmer kroglice, ne za premer.")]),
          "Prava zveza je $T^2 = k(l + r)$. Iz točk izračunaj naklon in presečišče z navpično osjo.",
          [dat("l_A", tx(xA, 2), "m"), dat("T_A^2", tx(yA, 3), "s^2"), dat("l_B", tx(xB, 2), "m"), dat("T_B^2", tx(yB, 3), "s^2")],
          ["r"],
          ["T^2 = k\\,(l + r) = k\\,l + k\\,r", "k = \\dfrac{\\Delta(T^2)}{\\Delta l}", "r = \\dfrac{n}{k}\\ (n:\\ \\text{presečišče})"],
          [
            `$k = \\dfrac{${tx(yB, 3)} - ${tx(yA, 3)}}{${tx(xB, 2)} - ${tx(xA, 2)}}\\ \\mathrm{s^2/m} \\approx ${qty(tx(kk, 4), "s^2/m")}$`,
            `$n = T_A^2 - k\\,l_A = ${tx(yA, 3)} - ${tx(kk, 4)} \\cdot ${tx(xA, 2)}\\ \\mathrm{s^2} \\approx ${qty(tx(b, 4), "s^2")}$`,
            `$r = \\dfrac{n}{k} = \\dfrac{${tx(b, 4)}}{${tx(kk, 4)}}\\ \\mathrm{m} ${res(b / kk, 4, "m")} ${eq(rc, 1)} ${qty(tx(rc, 1), "cm")}$`,
          ],
        );
      }
      const Q = r.pick([
        { ctx: `${nm} pri brizgi z zaprto konico meri tlak $p$ pri različnih prostorninah $V$ (temperatura je stalna, $pV$ je stalen).`, ok: "p v odvisnosti od 1/V", wrong: [["p v odvisnosti od V", "Pri $p \\propto 1/V$ so točke na hiperboli, ne na premici."], ["p v odvisnosti od V²", "Tlak ni sorazmeren s kvadratom prostornine."], ["p² v odvisnosti od V", "Kvadriranje tlaka iz obratnega sorazmerja ne naredi premice."]], law: "p = \\dfrac{C}{V}" },
        { ctx: `${nm} meri nihajni čas $T$ nitnega nihala pri različnih dolžinah $l$.`, ok: "T² v odvisnosti od l", wrong: [["T v odvisnosti od l", "Ker je $T \\propto \\sqrt{l}$, točke ležijo na krivulji."], ["T v odvisnosti od l²", "Nihajni čas ni sorazmeren s kvadratom dolžine."], ["1/T v odvisnosti od l", "$1/T$ pada s korenom dolžine; graf ni premica."]], law: "T^2 = \\dfrac{4\\pi^2}{g}\\, l" },
        { ctx: `${nm} spušča voziček iz mirovanja po klancu in meri pot $s$ v odvisnosti od časa $t$.`, ok: "s v odvisnosti od t²", wrong: [["s v odvisnosti od t", "Pri enakomerno pospešenem gibanju je $s \\propto t^2$; graf $s(t)$ je parabola."], ["s v odvisnosti od √t", "Pot ni sorazmerna s korenom časa."], ["s v odvisnosti od 1/t", "Pot s časom narašča, ne pada."]], law: "s = \\dfrac{a}{2} t^2" },
        { ctx: `${nm} meri silo $F$ med nabitima kroglicama pri različnih razdaljah $r$.`, ok: "F v odvisnosti od 1/r²", wrong: [["F v odvisnosti od 1/r", "Sila pada s kvadratom razdalje, ne z razdaljo."], ["F v odvisnosti od r²", "Sila z razdaljo pada, ne narašča."], ["F v odvisnosti od r", "Točke $F(r)$ ležijo na krivulji, ki pada."]], law: "F = \\dfrac{C}{r^2}" },
        { ctx: `${nm} meri kinetično energijo $W_k$ vozička pri različnih hitrostih $v$.`, ok: "W_k v odvisnosti od v²", wrong: [["W_k v odvisnosti od v", "Ker je $W_k \\propto v^2$, je graf $W_k(v)$ parabola."], ["W_k v odvisnosti od √v", "Energija narašča s kvadratom hitrosti, ne s korenom."], ["W_k v odvisnosti od 1/v", "Energija s hitrostjo narašča."]], law: "W_k = \\dfrac{m}{2} v^2" },
        { ctx: `${nm} meri nihajni čas $T$ uteži na vzmeti pri različnih masah $m$.`, ok: "T² v odvisnosti od m", wrong: [["T v odvisnosti od m", "Ker je $T \\propto \\sqrt{m}$, točke ležijo na krivulji."], ["T v odvisnosti od m²", "Nihajni čas ni sorazmeren s kvadratom mase."], ["T v odvisnosti od 1/m", "Nihajni čas z maso narašča."]], law: "T^2 = \\dfrac{4\\pi^2}{k}\\, m" },
      ]);
      return T(
        `${Q.ctx} Kateri graf naj nariše, da bodo točke ležale na premici skozi izhodišče?`,
        choice(r, Q.ok, Q.wrong),
        "Zapiši zakon, ki povezuje obe količini, in ga preoblikuj v obliko $y = k\\,x$.",
        [`\\text{merjeni količini} = ${Q.ctx.match(/\$[^$]+\$/g).slice(0, 2).map((x) => x.slice(1, -1)).join(",\\ ")}`],
        ["\\text{osi grafa}"],
        ["y = k\\, x \\Rightarrow \\text{premica skozi izhodišče}"],
        [`Zakon: $${Q.law}$`, `Desna stran je premo sorazmerna s količino ${Q.ok.split(" od ")[1]}, zato je graf »${Q.ok}« premica skozi izhodišče.`],
      );
    },
  },
  {
    id: "dod-fiz-ss-meritve-porocilo",
    topics: ["FIZ-SS-4/meritve-grafi-in-porocilo"],
    gen(level, r) {
      const nm = ime(r);
      if (level === 1) {
        if (r.next() < 0.5) {
          const N = r.pick([10, 20, 25, 50]);
          const dt = r.pick([0.1, 0.2, 0.3]);
          const t = r.dec(N * 0.8, N * 2.2, 1);
          const dT = dt / N;
          return T(
            `${nm} z ročno štoparico izmeri čas $${N}$ nihajev nihala: $t = (${tx(t, 1)} \\pm ${tx(dt)})\\ \\mathrm{s}$. Kolikšna je absolutna napaka nihajnega časa $T = t/${N}$? Zaokroži na tri decimalke.`,
            num(dT, "s", 3, [M(dt, `Napaka se razdeli na vse nihaje: deli jo ${sz(N)} ${N}.`), M(dt * N, "Napako deliš s številom nihajev, ne množiš."), M(t / N, "To je nihajni čas, ne njegova napaka.")]),
            "Število nihajev je natančno; z njim deliš čas in tudi njegovo napako.",
            [dat("t", tx(t, 1), "s"), dat("\\Delta t", tx(dt), "s"), `N = ${N}`],
            ["\\Delta T"],
            ["T = \\dfrac{t}{N}", "\\Delta T = \\dfrac{\\Delta t}{N}"],
            [`$T = \\dfrac{${tx(t, 1)}}{${N}}\\ \\mathrm{s} ${res(t / N, 3, "s")}$`, `$\\Delta T = \\dfrac{${tx(dt)}}{${N}}\\ \\mathrm{s} ${res(dT, 3, "s")}$`],
          );
        }
        const base = roundHalfUp(10 * r.dec(0.9, 2.2, 2), 1);
        const ts = [0, 1, 2, 3, 4].map(() => roundHalfUp(base + r.int(-3, 3) / 10, 1));
        const sum = ts.reduce((a, b) => a + b, 0);
        const mean = sum / 5;
        const Tp = mean / 10;
        return T(
          `${nm} petkrat izmeri čas desetih nihajev nihala: ${ts.map((x) => `$${qty(tx(x, 1), "s")}$`).join(", ")}. Kolikšen je povprečni nihajni čas? Zaokroži na tri decimalke.`,
          num(Tp, "s", 3, [M(mean, "To je povprečni čas desetih nihajev; deli ga še z 10."), M(sum / 10, "Najprej izračunaj povprečje petih meritev (deli s 5)."), M(ts[0] / 10, "Uporabi vseh pet meritev, ne le prve.")]),
          "Najprej izračunaj povprečje petih meritev, nato ga deli s številom nihajev.",
          [`t_{10} = ${ts.map((x) => tx(x, 1)).join(";\\ ")}\\ \\mathrm{s}`],
          ["T"],
          ["\\bar{t}_{10} = \\dfrac{t_1 + \\dots + t_5}{5}", "T = \\dfrac{\\bar{t}_{10}}{10}"],
          [`$\\bar{t}_{10} = \\dfrac{${ts.map((x) => tx(x, 1)).join(" + ")}}{5}\\ \\mathrm{s} = ${qty(tx(mean, 2), "s")}$`, `$T = \\dfrac{${tx(mean, 2)}}{10}\\ \\mathrm{s} ${res(Tp, 3, "s")}$`],
        );
      }
      if (level === 2) {
        if (r.next() < 0.5) {
          let gv, err;
          do {
            gv = r.dec(9.4, 10.2, 3);
            err = r.dec(0.11, 0.84, 2);
          } while (Math.round(err * 100) % 10 === 0 || roundHalfUp(gv, 1) === roundHalfUp(gv, 2));
          const g1 = roundHalfUp(gv, 1);
          const e1 = roundHalfUp(err, 1);
          const f = (a, da, b, db) => `(${plain(a, da)} ± ${plain(b, db)}) m/s²`;
          return T(
            `${nm} v poročilu iz naklona grafa izračuna $g = ${qty(tx(gv, 3), "m/s^2")}$ in napako $\\Delta g = ${qty(tx(err, 2), "m/s^2")}$. Kako zapiše rezultat v poročilu?`,
            choice(r, f(g1, 1, e1, 1), [
              [f(gv, 3, err, 2), "Napako zaokrožimo na eno veljavno mesto, vrednost pa na isto decimalno mesto kot napako."],
              [f(roundHalfUp(gv, 2), 2, e1, 1), "Vrednost ima več decimalk kot napaka; zadnja števka vrednosti mora biti na istem mestu kot napaka."],
              [f(g1, 1, err, 2), "Absolutno napako zaokrožimo na eno veljavno mesto."],
            ]),
            "Najprej zaokroži napako na eno veljavno mesto, nato vrednost na isto decimalno mesto.",
            [dat("g", tx(gv, 3), "m/s^2"), dat("\\Delta g", tx(err, 2), "m/s^2")],
            ["\\text{zapis } (g \\pm \\Delta g)"],
            ["x = (\\bar{x} \\pm \\Delta x)\\ \\text{enota}"],
            [`Napaka na eno veljavno mesto: $\\Delta g \\approx ${qty(tx(e1, 1), "m/s^2")}$`, `Vrednost na desetinke: $g \\approx ${qty(tx(g1, 1), "m/s^2")}$`, `Zapis: $g = (${tx(g1, 1)} \\pm ${tx(e1, 1)})\\ \\mathrm{m/s^2}$`],
          );
        }
        const N = r.pick([10, 20, 25]);
        const dt = r.pick([0.1, 0.2, 0.3]);
        const t = r.dec(N * 0.8, N * 2.2, 1);
        const rel = (dt / t) * 100;
        return T(
          `${nm} izmeri čas $${N}$ nihajev $t = (${tx(t, 1)} \\pm ${tx(dt)})\\ \\mathrm{s}$ in iz njega izračuna nihajni čas $T = t/${N}$. Kolikšna je relativna napaka nihajnega časa v odstotkih? Zaokroži na dve decimalki.`,
          num(rel, "%", 2, [M((dt / N / t) * 100, `Napako $\\Delta T = \\Delta t/${N}$ deli z nihajnim časom $T$, ne s celim časom $t$.`), M((dt / (t / N)) * 100, `Pri $\\Delta T$ deli tudi napako ${sz(N)} ${N}.`), M(dt / t, "Količnik pretvori v odstotke.")]),
          "Izračunaj $T$ in $\\Delta T$; obe deliš z istim natančnim številom nihajev.",
          [dat("t", tx(t, 1), "s"), dat("\\Delta t", tx(dt), "s"), `N = ${N}`],
          ["\\delta_T"],
          ["T = \\dfrac{t}{N},\\ \\Delta T = \\dfrac{\\Delta t}{N}", "\\delta_T = \\dfrac{\\Delta T}{T}"],
          [`$T = ${qty(tx(t / N, 3), "s")},\\ \\Delta T = ${qty(tx(dt / N, 3), "s")}$`, `$\\delta_T = \\dfrac{\\Delta T}{T} = \\dfrac{\\Delta t}{t} = \\dfrac{${tx(dt)}}{${tx(t, 1)}} \\cdot 100\\ \\% ${res(rel, 2, "\\%")}$`, "Deljenje z natančnim številom $N$ relativne napake ne spremeni."],
        );
      }
      if (r.next() < 0.5) {
        const Tp = r.dec(0.8, 2.5, 2);
        const dt = r.pick([0.1, 0.2, 0.3]);
        const p = r.pick([0.2, 0.25, 0.5, 1]);
        const x = dt / ((p / 100) * Tp);
        const N = Math.ceil(x - 1e-9);
        if (N < 2) return null;
        return T(
          `${nm} meri nihajni čas nihala, ki je približno $${qty(tx(Tp), "s")}$. Štoparico sproži in ustavi z napako $${qty(tx(dt), "s")}$. Najmanj koliko zaporednih nihajev mora meriti skupaj, da bo relativna napaka nihajnega časa največ $${tx(p)}\\ \\%$?`,
          num(N, "", null, [M(N - 1, "Pri tem številu nihajev je napaka še prevelika; zaokroži navzgor.")], { tolerance: 1e-9 }),
          "Zapiši relativno napako nihajnega časa pri $N$ nihajih in postavi pogoj, da je največ dovoljena.",
          [dat("T", tx(Tp), "s"), dat("\\Delta t", tx(dt), "s"), `\\delta_{max} = ${tx(p)}\\ \\%`],
          ["N"],
          ["\\delta_T = \\dfrac{\\Delta t / N}{T} = \\dfrac{\\Delta t}{N\\,T}", "N \\ge \\dfrac{\\Delta t}{\\delta_{max}\\, T}"],
          [`$N \\ge \\dfrac{${tx(dt)}}{${tx(p / 100)} \\cdot ${tx(Tp)}} \\approx ${tx(x, 2)}$`, `Najmanjše celo število: $N = ${N}$`],
        );
      }
      const Q = r.pick([
        {
          q: "V katerem delu poročila zapiše stavek »Dobljeni $g$ se v okviru napake ujema z $9{,}81\\ \\mathrm{m/s^2}$; največji vir napake je merjenje časa.«?",
          ok: "Sklep",
          wrong: [["Namen", "Namen pove le, kaj meriš, ne pa rezultata."], ["Potek dela", "Potek dela opisuje korake merjenja, ne primerjave rezultata."], ["Pripomočki", "Tu našteješ merilne naprave z natančnostjo."]],
        },
        {
          q: "Zakaj meri čas desetih nihajev in ne enega?",
          ok: "Napaka štoparice se razdeli na deset nihajev, zato je napaka nihajnega časa desetkrat manjša.",
          wrong: [["Ker se nihalo po desetih nihajih ustavi.", "Število nihajev izbereš ti; nihalo niha še dolgo."], ["Ker je nihajni čas pri več nihajih daljši.", "Nihajni čas je za vsak nihaj enak."], ["Da je relativna napaka dolžine manjša.", "Število nihajev ne vpliva na meritev dolžine."]],
        },
        {
          q: `Dolžino nihala je ${g(nm, "meril", "merila")} do vrha kroglice, ne do središča. Kako bo videti premica na grafu $T^2(l)$?`,
          ok: "Sekala bo navpično os nad izhodiščem; naklon in s tem $g$ ostaneta pravilna.",
          wrong: [["Šla bo skozi izhodišče, a bo imela večji naklon.", "Vse dolžine so prekratke za isti polmer: premica se premakne, naklon se ne spremeni."], ["Točke ne bodo več ležale na premici.", "Zveza $T^2 = k(l + r)$ je še vedno linearna."], ["Izračunani $g$ bo dvakrat prevelik.", "Naklon ostane $4\\pi^2/g$; sistematična napaka premakne le presečišče."]],
        },
        {
          q: "Kako izbere točki za izračun naklona premice?",
          ok: "Dve točki na narisani premici, čim bolj narazen.",
          wrong: [["Prvo in zadnjo mersko točko.", "Merske točke ne ležijo nujno na premici; vzameš točki s premice."], ["Dve sosednji merski točki.", "Bližnji točki dasta naklon z veliko napako; vzemi točki na premici, daleč narazen."], ["Točko na premici in izhodišče, tudi če premica ne gre skozenj.", "Če premica ne gre skozi izhodišče, ta točka ni na njej."]],
        },
        {
          q: "Katero količino nariše na vodoravno os grafa $T^2(l)$?",
          ok: "Dolžino nihala l, ki jo spreminja.",
          wrong: [["Kvadrat nihajnega časa T², ki ga meri.", "Količina, ki jo meriš, gre na navpično os."], ["Čas desetih nihajev.", "Na osi so količine iz linearizirane zveze, $l$ in $T^2$."], ["Zaporedno številko meritve.", "Iz takega grafa ne dobiš naklona, povezanega z $g$."]],
        },
      ]);
      return T(`${nm} piše poročilo o merjenju $g$ z nihalom. ${Q.q}`, choice(r, Q.ok, Q.wrong), "Spomni se pravil za graf in sedmih delov poročila: namen, pripomočki, potek, tabela, graf, izračun z napako, sklep.", ["\\text{meritev} = g \\text{ z nitnim nihalom}"], ["\\text{pravilen odgovor}"], ["T^2 = \\dfrac{4\\pi^2}{g}\\, l"], [`Pravilno: ${Q.ok}`, "Graf: spreminjana količina vodoravno, merjena navpično; naklon iz dveh točk na premici; sklep primerja rezultat s pričakovanim."]);
    },
  },
  {
    // Kinetična teorija plinov (lekcija FIZ-SS-2/kineticna-teorija-plinov): kilomoli, N_A = 6,02·10²⁶ kmol⁻¹,
    // R = 8,31·10³ J/(kmol K), k = 1,38·10⁻²³ J/K, A + Q = ΔW_n z A = −pΔV. Točke 3–6 lekcije so višja raven (2. in 3. stopnja).
    id: "dod-fiz-ss-kineticna-teorija",
    topics: ["FIZ-SS-2/kineticna-teorija-plinov"],
    gen(level, r0) {
      // T = t + 273 K ali t + 273,15 K: obe računanji sta pravilni (meritev K-08).
      const seme = r0.int(0, 2147483646);
      return obaKelvina((KEL) => {
        const r = makeRng(seme);
        const NA = 6.02e26;
        const RK = 8.31e3;
        const KB = 1.38e-23;
        const cNA = "N_A = 6{,}02 \\cdot 10^{26}\\ \\mathrm{kmol^{-1}}";
        const cR = "R = 8{,}31 \\cdot 10^3\\ \\mathrm{J/(kmol\\,K)}";
        const cK = "k = 1{,}38 \\cdot 10^{-23}\\ \\mathrm{J/K}";
        const KT = (t) => t + KEL;
        // decimalke za s veljavnih mest; eksponent za x · 10^ex (1 ≤ x < 10 po zaokrožitvi na d decimalk)
        const sigd = (x, s = 3) => Math.max(0, s - 1 - Math.floor(Math.log10(Math.abs(x))));
        const mant = (x, d = 2) => {
          let ex = Math.floor(Math.log10(Math.abs(x)));
          if (Math.abs(roundHalfUp(x / 10 ** ex, d)) >= 10) ex++;
          return ex;
        };
        const vpisi = (ex, unit = "") => `Rezultat zapiši kot $x \\cdot 10^{${ex}}${unit ? `\\ \\mathrm{${unit}}` : ""}$ in vpiši $x$, zaokrožen na dve decimalki.`;
        // 19300 → 19\,300 (kot v lekciji); enako v besedilu in podatkih
        const big4 = (s) => s.replace(/^(\d{2,})(\d{3})(?=$|\{)/, "$1\\,$2"); // 14543 → 14\,543 (TeX niz)
        const big = (v) => (Math.abs(v) >= 10000 ? String(v).replace(/(\d)(?=(\d{3})+$)/, "$1\\,") : `${v}`);
        const par = (v) => (v < 0 ? `(${tx(v)})` : tx(v));
        const fDel = (at) => (at === 1 ? 3 : 5);
        const PLINI = [
          { ime: "helij", rod: "helija", f: "He", M: 4, at: 1 },
          { ime: "neon", rod: "neona", f: "Ne", M: 20, at: 1 },
          { ime: "argon", rod: "argona", f: "Ar", M: 40, at: 1 },
          { ime: "dušik", rod: "dušika", f: "N_2", M: 28, at: 2 },
          { ime: "kisik", rod: "kisika", f: "O_2", M: 32, at: 2 },
          { ime: "vodik", rod: "vodika", f: "H_2", M: 2, at: 2 },
          { ime: "zrak", rod: "zraka", f: null, M: 29, at: 2 },
        ];
        const opis = (G) => `${G.rod} (${G.f ? `$\\mathrm{${G.f}}$, ` : ""}$M = ${G.M}\\ \\mathrm{kg/kmol}$, ${G.at === 1 ? "enoatomni" : "dvoatomni"} plin)`;
        const SNOVI = [
          { rod: "železa", pred: "Železen žebelj", M: 56, rho: 7870, m: [2, 15, 1] },
          { rod: "aluminija", pred: "Aluminijasta pločevinka", M: 27, rho: 2700, m: [10, 20, 1] },
          { rod: "bakra", pred: "Kos bakrene žice", M: 64, rho: 8960, m: [5, 50, 0] },
          { rod: "zlata", pred: "Zlat prstan", M: 197, rho: 19300, m: [2, 12, 1] },
          { rod: "srebra", pred: "Srebrna verižica", M: 108, rho: 10500, m: [3, 25, 1] },
          { rod: "svinca", pred: "Svinčena utež za ribiško vrvico", M: 207, rho: 11300, m: [5, 60, 0] },
          { rod: "titana", pred: "Titanov vijak", M: 48, rho: 4510, m: [1, 10, 1] },
          { rod: "živega srebra", pred: "Kapljica živega srebra", M: 201, rho: 13600, m: [0.5, 5, 1] },
          { rod: "vode", pred: "Voda v kozarcu", M: 18, rho: 1000, m: [150, 250, 0], mol: true },
          { rod: "silicija", pred: "Silicijeva rezina", M: 28, rho: 2330, m: [5, 40, 1] },
        ];
        // Temperatura v besedilu: v kelvinih ali v °C (T = t + 273 K).
        const temp = (lo, hi) => {
          if (r.next() < 0.5) {
            const T0 = r.int(lo, hi);
            return { T: T0, tex: `${T0}\\ \\mathrm{K}`, g: dat("T", T0, "K"), t: null, korak: [], form: [] };
          }
          const t = r.int(lo - 273, hi - 273);
          return { T: KT(t), tex: `${t}\\ ^\\circ\\mathrm{C}`, g: `t = ${t}\\ ^\\circ\\mathrm{C}`, t, korak: [`$T = t + 273\\ \\mathrm{K} = ${KT(t)}\\ \\mathrm{K}$`], form: ["T = t + 273\\ \\mathrm{K}"] };
        };
        const ZA_KMOL = "Z molsko maso v kg/kmol vzemi R = 8,31·10³ J/(kmol K), na kilomol in ne na mol.";

        if (level === 1) {
          const kind = r.pick(["stevilo", "stevilo", "masa", "velikost", "velikost"]);
          if (kind === "stevilo") {
            let S;
            if (r.next() < 0.3) {
              const G = r.pick(PLINI.filter((p) => p.f));
              const m = r.dec(0.5, 20, 1);
              S = { M: G.M, m, delec: G.at === 1 ? "atomov" : "molekul", uvod: `V ${G.ime === "helij" ? "balonu za zabavo" : "majhni jeklenki"} je $${qty(tx(m), "g")}$ ${G.rod} ($\\mathrm{${G.f}}$, $M = ${G.M}\\ \\mathrm{kg/kmol}$).` };
            } else {
              const s = r.pick(SNOVI);
              const m = r.dec(s.m[0], s.m[1], s.m[2]);
              S = { M: s.M, m, delec: s.mol ? "molekul" : "atomov", uvod: `${s.pred} ima maso $${qty(tx(m), "g")}$. Molska masa ${s.rod} je $${s.M}\\ \\mathrm{kg/kmol}$.` };
            }
            const mkg = S.m / 1000;
            const N = (mkg * NA) / S.M;
            const ex = mant(N);
            const x = N / 10 ** ex;
            return T(
              `${S.uvod} Koliko ${S.delec} vsebuje? ${vpisi(ex)}`,
              num(x, "", 2, [M(x * 1000, "Maso pretvori v kilograme, ker je molska masa v kg/kmol."), M(x / 1000, "Z molsko maso v kg/kmol uporabi Avogadrovo konstanto na kilomol, 6,02·10²⁶ kmol⁻¹.")]),
              "Najprej izračunaj, koliko kilomolov snovi je v telesu ($n = m/M$), nato to pomnoži z Avogadrovo konstanto. Maso zapiši v kilogramih.",
              [dat("m", tx(S.m), "g"), dat("M", S.M, "kg/kmol"), cNA],
              ["N"],
              ["N = \\frac{m N_A}{M}"],
              [`$m = ${qty(tx(S.m), "g")} = ${qty(tx(mkg), "kg")}$`, `$N = \\frac{m N_A}{M} = \\frac{${tx(mkg)} \\cdot 6{,}02 \\cdot 10^{26}}{${S.M}} \\approx ${sci(N, 2)}$`, `$x ${eq(x, 2)} ${tx(x, 2)}$`],
            );
          }
          if (kind === "masa") {
            const plin = r.next() < 0.5;
            const G = plin ? r.pick(PLINI.filter((p) => p.f)) : r.pick(SNOVI);
            const delec = plin ? (G.at === 1 ? "atomov" : "molekul") : G.mol ? "molekul" : "atomov";
            const xn = r.dec(1.01, 9.99, 2);
            const e = r.int(22, 24);
            const N = xn * 10 ** e;
            const mg = ((N * G.M) / NA) * 1000;
            const d = sigd(mg);
            const nk = N / NA;
            return T(
              `Vzorec ${G.rod} vsebuje $${tx(xn, 2)} \\cdot 10^{${e}}$ ${delec}. Molska masa ${G.rod} je $${G.M}\\ \\mathrm{kg/kmol}$. Kolikšna je masa vzorca? Rezultat zapiši v gramih in zaokroži ${dw(d)}.`,
              num(mg, "g", d, [M(mg / 1000, "To je masa v kilogramih; pretvori jo v grame."), M(mg * 1000, "Z molsko maso v kg/kmol uporabi Avogadrovo konstanto na kilomol, 6,02·10²⁶ kmol⁻¹."), M((nk / G.M) * 1000, "Množino snovi pomnoži z molsko maso, ne deli z njo: m = n M.")]),
              "Iz števila delcev izračunaj množino snovi v kilomolih ($n = N/N_A$), nato maso $m = nM$.",
              [`N = ${tx(xn, 2)} \\cdot 10^{${e}}`, dat("M", G.M, "kg/kmol"), cNA],
              ["m"],
              ["n = \\frac{N}{N_A}", "m = n M"],
              [`$n = \\frac{N}{N_A} = \\frac{${tx(xn, 2)} \\cdot 10^{${e}}}{6{,}02 \\cdot 10^{26}}\\ \\mathrm{kmol} ${resPot(nk, 2, (y) => y * G.M * 1000, d, "kmol")}$`, `$m = n M \\approx ${qty(mg >= 10 ? tx(mg / 1000, mestaZa(mg / 1000, sigd(mg / 1000), (y) => y * 1000, d)) : sci(mg / 1000, mestaPot(mg / 1000, 2, (y) => y * 1000, d)), "kg")}$`, `$m ${res(mg, d, "g")}$`],
            );
          }
          const s = r.pick(SNOVI);
          const V0 = s.M / (s.rho * NA);
          const uvod = `Gostota ${s.rod} je $${big(s.rho)}\\ \\mathrm{kg/m^3}$, molska masa pa $${s.M}\\ \\mathrm{kg/kmol}$.`;
          const gi = [dat("\\rho", big(s.rho), "kg/m^3"), dat("M", s.M, "kg/kmol"), cNA];
          const korakV = `$V_0 = \\frac{M}{\\rho N_A} = \\frac{${s.M}}{${big(s.rho)} \\cdot 6{,}02 \\cdot 10^{26}}\\ \\mathrm{m^3} \\approx ${qty(sci(V0, 2), "m^3")}$`;
          if (r.next() < 0.4) {
            const ex = mant(V0);
            const x = V0 / 10 ** ex;
            return T(
              `${uvod} Kolikšna prostornina pride na ${s.mol ? "eno molekulo" : "en atom"}? ${vpisi(ex, "m^3")}`,
              num(x, "", 2, [M(x / 1000, "Prostornina je tisočkrat premajhna: molsko maso pusti v kg/kmol, ker je Avogadrova konstanta na kilomol."), M(x * 1000, "Prostornina je tisočkrat prevelika: z molsko maso v kg/kmol vzemi Avogadrovo konstanto na kilomol, 6,02·10²⁶ kmol⁻¹.")]),
              "En kilomol ima maso $M$ in zavzame prostornino $M/\\rho$. Razdeli jo na $N_A$ delcev.",
              gi,
              ["V_0"],
              ["V_0 = \\frac{M}{\\rho N_A}"],
              [korakV, `$x ${eq(x, 2)} ${tx(x, 2)}$`],
            );
          }
          const d = Math.cbrt(V0);
          const ex = mant(d);
          const x = d / 10 ** ex;
          return T(
            `${uvod} Oceni premer ${s.mol ? "molekule" : "atoma"} ${s.rod}: vsak delec si predstavljaj v kocki, ki jo zapolni. ${vpisi(ex, "m")}`,
            num(x, "", 2, [M(x / 10, "Prostornina na delec je tisočkrat premajhna, ker si molsko maso vzel v kg/mol, Avogadrovo konstanto pa na kilomol."), M(x * 10, "Prostornina na delec je tisočkrat prevelika: Avogadrovo konstanto vzemi na kilomol in gostoto v kg/m³.")]),
            "Najprej izračunaj prostornino, ki pride na en delec, nato stranico kocke s to prostornino (tretji koren).",
            gi,
            ["d"],
            ["V_0 = \\frac{M}{\\rho N_A}", "d \\approx \\sqrt[3]{V_0}"],
            [korakV, `$d \\approx \\sqrt[3]{V_0} \\approx ${qty(sci(d, 2), "m")}$`, `$x ${eq(x, 2)} ${tx(x, 2)}$`, `Delci snovi so veliki okoli $10^{-10}\\ \\mathrm{m}$.`],
          );
        }

        if (level === 2) {
          const kind = r.pick(["wk", "wk", "temperatura", "wn", "dwn", "pojmi"]);
          if (kind === "wk") {
            const C = r.pick([
              { c: "Zrak v učilnici", lo: 288, hi: 298 },
              { c: "Ogljikov dioksid v ozračju Marsa", lo: 150, hi: 270 },
              { c: "Dušikova para nad tekočim dušikom", lo: 77, hi: 90 },
              { c: "Zrak v vroči pečici", lo: 420, hi: 473 },
              { c: "Zrak v zamrzovalniku", lo: 250, hi: 258 },
              { c: "Helij v balonu na vrtu", lo: 278, hi: 305, del: "enega atoma helija" },
              { c: "Plin v zaprti posodi", lo: 60, hi: 473 },
            ]);
            const Tm = temp(C.lo, C.hi);
            const Wk = 1.5 * KB * Tm.T;
            const x = Wk / 1e-21;
            return T(
              `${C.c} ima temperaturo $${Tm.tex}$. Kolikšna je povprečna kinetična energija premega gibanja ${C.del || "ene molekule"}? ${vpisi(-21, "J")}`,
              num(x, "", 2, [M(Tm.t ? (1.5 * KB * Tm.t) / 1e-21 : NaN, "V enačbo vstavi absolutno temperaturo v kelvinih, ne v stopinjah Celzija."), M((KB * Tm.T) / 1e-21, "Povprečna kinetična energija premega gibanja je 1,5-krat kT, ne samo kT."), M((3 * KB * Tm.T) / 1e-21, "Zmnožek 3kT deli še z 2.")]),
              "Povprečna kinetična energija premega gibanja molekule je odvisna le od absolutne temperature: $\\overline{W}_k = \\frac{3}{2} k T$.",
              [Tm.g, cK],
              ["\\overline{W}_k"],
              ["\\overline{W}_k = \\frac{3}{2} k T", ...Tm.form],
              [...Tm.korak, `$\\overline{W}_k = \\frac{3}{2} k T = 1{,}5 \\cdot 1{,}38 \\cdot 10^{-23} \\cdot ${Tm.T}\\ \\mathrm{J} \\approx ${qty(sci(Wk, 2), "J")}$`, `$x ${eq(x, 2)} ${tx(x, 2)}$`],
            );
          }
          if (kind === "temperatura") {
            const [kaj, lo, hi] = r.pick([["molekul plina v zaprti posodi", 100, 470], ["atomov helija v balonu", 250, 310], ["molekul dušika v jeklenki", 250, 320], ["atomov argona v žarnici", 300, 470]]);
            const T0i = r.int(lo, hi);
            const T0 = Math.abs(T0i - 273) <= 1 ? T0i + 5 : T0i; // brez 0 °C (odgovor se ne sme zaokrožiti na 0)
            const xw = roundHalfUp((1.5 * KB * T0) / 1e-21, 2);
            const Wk = xw * 1e-21;
            const Tx = (2 * Wk) / (3 * KB);
            const vC = r.next() < 0.4;
            return T(
              `Povprečna kinetična energija premega gibanja ${kaj} je $${tx(xw, 2)} \\cdot 10^{-21}\\ \\mathrm{J}$. Kolikšna je temperatura plina${vC ? " v stopinjah Celzija" : ""}? Zaokroži na celo število.`,
              vC
                ? num(Tx - KEL, "°C", 0, [M(Tx, "To je absolutna temperatura v kelvinih; vprašanje sprašuje po temperaturi v stopinjah Celzija."), M(Wk / KB - KEL, "Povprečna kinetična energija premega gibanja je 1,5-krat kT: deli z 1,5-krat k, ne samo s k."), M((3 * Wk) / (2 * KB) - KEL, "Pri obračanju enačbe energijo pomnoži z 2 in deli s 3k.")])
                : num(Tx, "K", 0, [M(Wk / KB, "Povprečna kinetična energija premega gibanja je 1,5-krat kT: deli z 1,5-krat k, ne samo s k."), M((3 * Wk) / (2 * KB), "Pri obračanju enačbe energijo pomnoži z 2 in deli s 3k."), M(Tx - KEL, "To je temperatura v stopinjah Celzija; vprašanje sprašuje po absolutni temperaturi.")]),
              "Iz $\\overline{W}_k = \\frac{3}{2} k T$ izrazi absolutno temperaturo.",
              [`\\overline{W}_k = ${tx(xw, 2)} \\cdot 10^{-21}\\ \\mathrm{J}`, cK],
              [vC ? "t" : "T"],
              ["T = \\frac{2 \\overline{W}_k}{3 k}", ...(vC ? ["t = T - 273\\ \\mathrm{K}"] : [])],
              [`$T = \\frac{2 \\overline{W}_k}{3 k} = \\frac{2 \\cdot ${tx(xw, 2)} \\cdot 10^{-21}}{3 \\cdot 1{,}38 \\cdot 10^{-23}}\\ \\mathrm{K} ${res(Tx, vC ? 1 : 0, "K")}$`, ...(vC ? [`$t = T - 273\\ \\mathrm{K} ${eq(Tx - KEL, 0)} ${tx(Tx - KEL, 0)}\\ ^\\circ\\mathrm{C}$`] : [])],
            );
          }
          if (kind === "wn") {
            const G = r.pick(PLINI);
            const f = fDel(G.at);
            const m = r.dec(0.2, 3, 1);
            const Tm = temp(250, 400);
            const nk = m / G.M;
            const W = (f / 2) * nk * RK * Tm.T;
            const Wk = W / 1000;
            const d = sigd(Wk);
            const posoda = r.pick(["V jeklenki", "V zaprti posodi", "V togem rezervoarju"]);
            return T(
              `${posoda} je $${qty(tx(m), "kg")}$ ${opis(G)} pri temperaturi $${Tm.tex}$. Kolikšna je notranja energija plina? Plin obravnavaj kot idealni plin. Rezultat zapiši v kJ in zaokroži ${dw(d)}.`,
              num(Wk, "kJ", d, [M(Tm.t ? ((f / 2) * nk * RK * Tm.t) / 1000 : NaN, "V enačbo vstavi absolutno temperaturo v kelvinih."), M(((8 - f) / 2) * nk * RK * Tm.T / 1000, G.at === 1 ? "Faktor 2,5 velja za dvoatomne pline; ta plin je enoatomen, zato vzemi 1,5." : "Faktor 1,5 velja za enoatomne pline; dvoatomne molekule se še vrtijo, zato vzemi 2,5."), M((nk * RK * Tm.T) / 1000, `To je n R T; notranja energija ${G.at === 1 ? "enoatomnega" : "dvoatomnega"} plina je še ${G.at === 1 ? "1,5" : "2,5"}-krat večja.`), M(Wk / 1000, ZA_KMOL)]),
              `Notranja energija idealnega plina je odvisna le od temperature in količine plina. ${G.at === 1 ? "Enoatomni" : "Dvoatomni"} plin: $W_n = \\frac{${f}}{2}\\,\\frac{m}{M}\\,R T$.`,
              [dat("m", tx(m), "kg"), dat("M", G.M, "kg/kmol"), Tm.g, cR],
              ["W_n"],
              [`W_n = \\frac{${f}}{2}\\,\\frac{m}{M}\\,R T`, ...Tm.form],
              [...Tm.korak, `$n = \\frac{m}{M} = \\frac{${tx(m)}}{${G.M}}\\ \\mathrm{kmol} ${res(nk, sigd(nk), "kmol")}$`, `$W_n = \\frac{${f}}{2} \\cdot \\frac{${tx(m)}}{${G.M}} \\cdot 8{,}31 \\cdot 10^3 \\cdot ${Tm.T}\\ \\mathrm{J} ${resPot(W, 3, (y) => y / 1000, d, "J")}$`, `$W_n ${res(Wk, d, "kJ")}$`],
            );
          }
          if (kind === "dwn") {
            const G = r.pick(PLINI);
            const f = fDel(G.at);
            const m = r.dec(0.2, 3, 1);
            const t1 = r.int(-10, 40);
            const dT = r.int(2, 12) * 10 * (r.next() < 0.7 ? 1 : -1);
            const t2 = t1 + dT;
            const stP = r.next() < 0.65;
            const nk = m / G.M;
            const W = (f / 2) * nk * RK * dT;
            const kJ = Math.abs(W) >= 10000;
            const u = kJ ? "kJ" : "J";
            const v = kJ ? W / 1000 : W;
            const d = sigd(v);
            const ctx = stP
              ? `V valju z bremenjenim batom je $${qty(tx(m), "kg")}$ ${opis(G)}. Pri stalnem tlaku ga ${dT > 0 ? "segrejemo" : "ohladimo"} od $${t1}\\ ^\\circ\\mathrm{C}$ do $${t2}\\ ^\\circ\\mathrm{C}$.`
              : `V zaprti jeklenki je $${qty(tx(m), "kg")}$ ${opis(G)}. Plin ${dT > 0 ? "segrejemo" : "ohladimo"} od $${t1}\\ ^\\circ\\mathrm{C}$ do $${t2}\\ ^\\circ\\mathrm{C}$.`;
            const k = kJ ? 1000 : 1;
            return T(
              `${ctx} Za koliko se spremeni notranja energija plina? Zmanjšanje zapiši z negativnim predznakom. Rezultat zapiši v ${u} in zaokroži ${dw(d)}.`,
              num(v, u, d, [M(((f + 2) / 2) * nk * RK * dT / k, stP ? "To je toplota pri stalnem tlaku. Notranja energija se pri vsaki spremembi spremeni za m krat specifična toplota pri stalni prostornini krat ΔT; razliko odnese delo." : "Specifična toplota pri stalnem tlaku tu ne velja: notranja energija se spremeni za m krat specifična toplota pri stalni prostornini krat ΔT."), dT < 0 ? M(-v, "Plin se ohladi, zato se notranja energija zmanjša; zapiši negativen predznak.") : null, M(((8 - f) / 2) * nk * RK * dT / k, G.at === 1 ? "Faktor 2,5 velja za dvoatomne pline; ta plin je enoatomen, zato vzemi 1,5." : "Faktor 1,5 velja za enoatomne pline; dvoatomne molekule se še vrtijo, zato vzemi 2,5."), M(v / 1000, ZA_KMOL)]),
              "Notranja energija idealnega plina je odvisna le od temperature, zato se pri vsaki spremembi spremeni za $\\Delta W_n = m c_v \\Delta T$, tudi pri stalnem tlaku.",
              [dat("m", tx(m), "kg"), dat("M", G.M, "kg/kmol"), `t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`, cR],
              ["\\Delta W_n"],
              [`\\Delta W_n = m c_v \\Delta T = \\frac{${f}}{2}\\,\\frac{m}{M}\\,R\\,\\Delta T`],
              [`$\\Delta T = t_2 - t_1 = ${dT}\\ \\mathrm{K}$`, `$\\Delta W_n = \\frac{${f}}{2} \\cdot \\frac{${tx(m)}}{${G.M}} \\cdot 8{,}31 \\cdot 10^3 \\cdot ${par(dT)}\\ \\mathrm{J} ${resPot(W, 3, (y) => y / k, d, "J")}$`, ...(kJ ? [`$\\Delta W_n ${res(v, d, "kJ")}$`] : [`$\\Delta W_n ${res(v, d, "J")}$`]), stP ? "Pri stalnem tlaku plin še izmenja delo, a to ne spremeni zveze $\\Delta W_n = m c_v \\Delta T$." : "V zaprti jeklenki plin ne izmenja dela, vsa toplota gre v notranjo energijo."],
            );
          }
          // pojmi: pomen temperature, enaka povprečna energija, razmerja
          const Q = r.pick(["pomen", "mesanica", "razmerje", "hitrost", "odvisnost"]);
          const giP = ["\\text{model} = \\text{idealni plin}"];
          const fP = ["\\overline{W}_k = \\frac{3}{2} k T"];
          if (Q === "razmerje") {
            const [T1, c] = r.pick([[300, 2], [300, 1.5], [350, 2], [400, 2], [400, 1.5], [500, 2], [300, 3], [350, 3]]);
            const t1 = T1 - 273;
            const t2 = T1 * c - 273;
            const o = (x) => `${fmt(x)}-krat`;
            const wrongs = [[`približno ${o(roundHalfUp(t2 / t1, 1))}`, "Razmerje temperatur v stopinjah Celzija nima pomena; vzemi absolutni temperaturi."], [`približno ${o(roundHalfUp(Math.sqrt(c), 2))}`,"Tolikokrat se poveča značilna hitrost; energija je sorazmerna s kvadratom hitrosti."], ["Ostane enaka.", "Povprečna kinetična energija je sorazmerna z absolutno temperaturo."]];
            return T(
              `Plin segrejemo od $${t1}\\ ^\\circ\\mathrm{C}$ do $${t2}\\ ^\\circ\\mathrm{C}$. Kolikokrat se poveča povprečna kinetična energija premega gibanja njegovih molekul?`,
              choice(r, o(c), wrongs.filter((w) => w[0] !== o(c))),
              "Povprečna kinetična energija je sorazmerna z absolutno temperaturo. Obe temperaturi pretvori v kelvine.",
              [`t_1 = ${t1}\\ ^\\circ\\mathrm{C}`, `t_2 = ${t2}\\ ^\\circ\\mathrm{C}`],
              ["\\frac{\\overline{W}_{k2}}{\\overline{W}_{k1}}"],
              fP,
              [`$T_1 = ${T1}\\ \\mathrm{K}$, $T_2 = ${T1 * c}\\ \\mathrm{K}$`, `$\\frac{\\overline{W}_{k2}}{\\overline{W}_{k1}} = \\frac{T_2}{T_1} = ${tx(c)}$`],
            );
          }
          if (Q === "hitrost") {
            const c = r.pick([4, 9, 16]);
            const s = Math.sqrt(c);
            return T(
              `Absolutna temperatura plina se poveča ${c}-krat. Kolikokrat se poveča značilna hitrost njegovih molekul?`,
              choice(r, `${s}-krat`, [[`${c}-krat`, "Tolikokrat se poveča povprečna kinetična energija; ta je sorazmerna s kvadratom hitrosti."], [`${c * c}-krat`, "Hitrost raste počasneje od temperature, ne hitreje."], ["Ostane enaka.", "Pri višji temperaturi se molekule v povprečju gibljejo hitreje."]]),
              "Povprečna kinetična energija $\\frac{1}{2} m_0 v^2$ je sorazmerna z absolutno temperaturo.",
              [`\\frac{T_2}{T_1} = ${c}`],
              ["\\frac{v_2}{v_1}"],
              ["\\frac{1}{2} m_0 v^2 = \\frac{3}{2} k T"],
              [`$v^2 \\propto T$, zato $\\frac{v_2}{v_1} = \\sqrt{\\frac{T_2}{T_1}} = \\sqrt{${c}} = ${s}$`],
            );
          }
          const P = {
            pomen: {
              q: "Kaj pove absolutna temperatura plina o njegovih molekulah?",
              ok: "Sorazmerna je s povprečno kinetično energijo premega gibanja molekul.",
              w: [["Pove, kako hitro se giblje vsaka posamezna molekula.", "Molekule imajo različne hitrosti; temperatura je povezana s povprečno kinetično energijo."], ["Pove, koliko molekul je v posodi.", "Število molekul je odvisno od količine plina, ne od temperature."], ["Sorazmerna je z maso ene molekule.", "Pri isti temperaturi imajo lahke in težke molekule enako povprečno kinetično energijo."], ["Sorazmerna je s potencialno energijo med molekulami.", "V idealnem plinu molekule med seboj ne delujejo; temperatura je povezana s kinetično energijo."]],
              s: "Povprečna kinetična energija premega gibanja molekule je $\\overline{W}_k = \\frac{3}{2} k T$: temperatura je mera za to energijo.",
            },
            mesanica: {
              q: "V posodi sta pomešana helij in dušik pri isti temperaturi. Kaj velja za povprečni kinetični energiji premega gibanja njunih molekul?",
              ok: "Enaki sta; helijevi atomi so zato hitrejši.",
              w: [["Dušikove molekule imajo večjo, ker so težje.", "Večja masa pri isti energiji pomeni manjšo hitrost; energijo določa le temperatura."], ["Helijevi atomi imajo večjo, ker so hitrejši.", "Helij je res hitrejši, a njegovi atomi so lažji; pri isti temperaturi je povprečna kinetična energija enaka."], ["Enaki sta; zato so dušikove molekule hitrejše.", "Pri enaki energiji je hitrejša lažja molekula, to je helij."]],
              s: "$\\overline{W}_k = \\frac{3}{2} k T$ je odvisna le od temperature. Lažji helijev atom ima pri enaki energiji večjo hitrost.",
            },
            odvisnost: {
              q: "Od česa je odvisna notranja energija dane količine idealnega plina?",
              ok: "Samo od temperature.",
              w: [["Samo od tlaka.", "Pri izotermni spremembi se tlak spremeni, notranja energija pa ne."], ["Samo od prostornine.", "Molekule idealnega plina med seboj ne delujejo, zato razdalje med njimi ne vplivajo na energijo."], ["Od oblike posode.", "Notranja energija je vsota kinetičnih energij molekul; oblika posode nanjo ne vpliva."]],
              s: "Molekule idealnega plina med seboj ne delujejo, zato je notranja energija vsota njihovih kinetičnih energij in je odvisna samo od temperature: $W_n = \\frac{3}{2} N k T$ za enoatomni plin.",
            },
          }[Q];
          return T(P.q, choice(r, P.ok, P.w), "Spomni se, kaj določa povprečno kinetično energijo premega gibanja molekule.", giP, ["\\text{pravilna trditev}"], Q === "odvisnost" ? ["W_n = \\frac{3}{2} N k T"] : fP, [`Pravilno: ${P.ok}`, P.s]);
        }

        // level 3 (višja raven): izotermna sprememba, specifični toploti, toplota pri stalnem V in p, hitrost molekul
        const kind = r.pick(["izoterma", "izoterma", "cv", "toplota", "hitrost", "pojmi"]);
        if (kind === "izoterma") {
          const p1 = r.int(8, 30) * 10;
          const V1 = r.dec(1, 6, 1);
          const stisk = r.next() < 0.5;
          const V2 = stisk ? Math.max(0.2, r.dec(0.3 * V1, 0.8 * V1, 1)) : r.dec(1.3 * V1, 3 * V1, 1);
          const Tt = r.int(280, 310);
          const Aabs = roundHalfUp(Math.abs(p1 * V1 * Math.log(V1 / V2)), 0); // kPa · L = J
          const ask = r.pick(["Q", "Q", "p2", "A"]);
          const zac = stisk
            ? `V valju je $${qty(tx(V1), "L")}$ zraka pri tlaku $${p1}\\ \\mathrm{kPa}$ in temperaturi $${Tt}\\ \\mathrm{K}$. Bat počasi potisnemo, da ima zrak le še $${qty(tx(V2), "L")}$, temperatura pa ostane enaka.`
            : `V valju s prostim batom je $${qty(tx(V1), "L")}$ plina pri tlaku $${p1}\\ \\mathrm{kPa}$ in temperaturi $${Tt}\\ \\mathrm{K}$. Plin se počasi razširi na $${qty(tx(V2), "L")}$, njegova temperatura pa ostane enaka.`;
          const gi = [dat("V_1", tx(V1), "L"), dat("p_1", p1, "kPa"), dat("V_2", tx(V2), "L"), dat("T", Tt, "K")];
          const kdo = stisk ? "Zrak" : "Plin";
          if (ask === "p2") {
            const p2 = (p1 * V1) / V2;
            const d = sigd(p2);
            return T(
              `${zac} Kolikšen je tlak na koncu? Zaokroži ${dw(d)}.`,
              num(p2, "kPa", d, [M((p1 * V2) / V1, `Pri stalni temperaturi je zmnožek tlaka in prostornine stalen: ${stisk ? "manjša prostornina, večji tlak" : "večja prostornina, manjši tlak"}.`), M(p1, "Tlak se spremeni: pri izotermni spremembi je stalen zmnožek tlaka in prostornine.")]),
              "Pri izotermni spremembi je zmnožek tlaka in prostornine stalen.",
              gi,
              ["p_2"],
              ["p_1 V_1 = p_2 V_2"],
              [`$p_2 = \\frac{p_1 V_1}{V_2} = \\frac{${p1} \\cdot ${tx(V1)}}{${tx(V2)}}\\ \\mathrm{kPa} ${res(p2, d, "kPa")}$`],
            );
          }
          const A = stisk ? Aabs : -Aabs;
          const Qv = -A;
          if (ask === "Q") {
            return T(
              `${zac} Pri tem ${stisk ? `zrak prejme $${Aabs}\\ \\mathrm{J}$ dela` : `plin opravi $${Aabs}\\ \\mathrm{J}$ dela`}. Koliko toplote ${stisk ? "zrak" : "plin"} prejme od okolice? Če toploto odda, jo zapiši z negativnim predznakom.`,
              num(Qv, "J", null, [M(A, "Pri izotermni spremembi ima toplota nasprotni predznak kot delo, ki ga plin prejme: Q = −A."), M(0, "Izotermno ne pomeni brez toplote. Brez toplote je adiabatna sprememba; pri izotermni se ne spremeni notranja energija.")], { tolerance: 1e-9 }),
              "Temperatura idealnega plina se ne spremeni, zato se ne spremeni niti notranja energija. Uporabi prvi zakon $A + Q = \\Delta W_n$.",
              [...gi, stisk ? dat("A", Aabs, "J") : dat("A'", Aabs, "J")],
              ["Q"],
              ["A + Q = \\Delta W_n", "\\Delta W_n = 0", "Q = -A"],
              ["Temperatura je stalna, zato je $\\Delta W_n = 0$.", stisk ? `${kdo} prejme delo: $A = ${qty(Aabs, "J")}$.` : `Plin delo opravi, zato je delo, ki ga prejme, negativno: $A = -A' = ${qty(-Aabs, "J")}$.`, `$Q = -A = ${qty(tx(Qv), "J")}$`, stisk ? `Zrak odda okolici $${Aabs}\\ \\mathrm{J}$ toplote, prav toliko, kot je prejel dela; zato se ne segreje.` : `Plin prejme iz okolice $${Aabs}\\ \\mathrm{J}$ toplote, prav toliko, kot odda dela; zato se ne ohladi.`],
            );
          }
          return T(
            `${zac} Pri tem ${stisk ? `zrak odda okolici $${Aabs}\\ \\mathrm{J}$ toplote` : `plin prejme iz okolice $${Aabs}\\ \\mathrm{J}$ toplote`}. Koliko dela $A$ prejme ${stisk ? "zrak" : "plin"}? Če ${stisk ? "zrak" : "plin"} delo opravi, zapiši $A$ z negativnim predznakom.`,
            num(A, "J", null, [M(-A, "Pri izotermni spremembi ima delo nasprotni predznak kot toplota: A = −Q."), M(0, "Temperatura je stalna, zato se ne spremeni notranja energija; vsa izmenjana toplota je enaka delu z nasprotnim predznakom.")], { tolerance: 1e-9 }),
            "Temperatura idealnega plina se ne spremeni, zato se ne spremeni niti notranja energija. Uporabi prvi zakon $A + Q = \\Delta W_n$.",
            [...gi, stisk ? dat("Q_{odd}", Aabs, "J") : dat("Q", Aabs, "J")],
            ["A"],
            ["A + Q = \\Delta W_n", "\\Delta W_n = 0", "A = -Q"],
            ["Temperatura je stalna, zato je $\\Delta W_n = 0$.", `$Q = ${qty(tx(Qv), "J")}$ (${stisk ? "zrak toploto odda" : "plin toploto prejme"})`, `$A = -Q = ${qty(tx(A), "J")}$`, stisk ? "Zrak prejme delo, ker ga stisnemo." : "Plin delo opravi, ker se razširi."],
          );
        }
        if (kind === "cv") {
          const G = r.pick(PLINI);
          const f = fDel(G.at);
          const cv = ((f / 2) * RK) / G.M;
          const cp = (((f + 2) / 2) * RK) / G.M;
          const UA = { unitAlternatives: ["J/kgK", "J/(kg°C)"] };
          const sw = G.at === 1 ? "Faktor 2,5 velja za dvoatomne pline; ta plin je enoatomen, zato vzemi 1,5." : "Faktor 1,5 velja za enoatomne pline; dvoatomne molekule se še vrtijo, zato vzemi 2,5.";
          const sub = r.pick(["cv", "cp", "M"]);
          if (sub === "M") {
            // 4 veljavna mesta: razlika da M plina tudi na eno decimalko (argon 519,4 − 311,6 → 40,0, ne 40,1)
            const cvR = roundHalfUp(cv, sigd(cv, 4));
            const cpR = roundHalfUp(cp, sigd(cp, 4));
            const cTx = (v) => big4(tx(v, sigd(v, 4)));
            const Mx = RK / (cpR - cvR);
            return T(
              `Za neki ${G.at === 1 ? "enoatomni" : "dvoatomni"} plin izmerimo specifični toploti $c_p = ${cTx(cpR)}\\ \\mathrm{J/(kg\\,K)}$ in $c_v = ${cTx(cvR)}\\ \\mathrm{J/(kg\\,K)}$. Kolikšna je njegova molska masa? Zaokroži na eno decimalko.`,
              num(Mx, "kg/kmol", 1, [M(RK / cpR, "Molsko maso da razlika specifičnih toplot: M = R/(cp − cv), ne R/cp."), M(RK / cvR, "Uporabi razliko obeh specifičnih toplot, ne samo specifične toplote pri stalni prostornini."), M(8.31 / (cpR - cvR), ZA_KMOL)], { unitAlternatives: ["g/mol"] }),
              "Razlika specifičnih toplot plina je $c_p - c_v = \\frac{R}{M}$.",
              [dat("c_p", cTx(cpR), "J/(kg\\,K)"), dat("c_v", cTx(cvR), "J/(kg\\,K)"), cR],
              ["M"],
              ["c_p - c_v = \\frac{R}{M}", "M = \\frac{R}{c_p - c_v}"],
              [`$c_p - c_v = ${qty(big4(tx(roundHalfUp(cpR - cvR, 1))), "J/(kg\\,K)")}$`, `$M = \\frac{8{,}31 \\cdot 10^3}{${big4(tx(roundHalfUp(cpR - cvR, 1)))}}\\ \\mathrm{kg/kmol} ${res(Mx, 1, "kg/kmol")}$`, `To se ujema z molsko maso ${G.rod} (${G.M} kg/kmol).`],
            );
          }
          const isV = sub === "cv";
          const val = isV ? cv : cp;
          const fx = isV ? f : f + 2;
          return T(
            `Kolikšna je specifična toplota ${opis(G)} pri ${isV ? "stalni prostornini" : "stalnem tlaku"}? Zaokroži na celo število.`,
            num(val, "J/(kg K)", 0, [isV ? M(cp, "To je specifična toplota pri stalnem tlaku; pri stalni prostornini plin ne opravi dela, zato je manjša.") : M(cv, "To je specifična toplota pri stalni prostornini; pri stalnem tlaku toplota pokrije še delo, zato prištej R/M."), M(val / 1000, ZA_KMOL), M(isV ? (((8 - f) / 2) * RK) / G.M : ((((8 - f) + 2) / 2) * RK) / G.M, isV ? sw : G.at === 1 ? "Faktor 3,5 velja za dvoatomne pline; za enoatomni plin je specifična toplota pri stalnem tlaku 2,5 R/M." : "Faktor 2,5 velja za enoatomne pline; dvoatomne molekule se še vrtijo, zato je pri stalnem tlaku faktor 3,5.")], UA),
            isV ? "Pri stalni prostornini gre vsa toplota v notranjo energijo." : "Pri stalnem tlaku je specifična toplota za $R/M$ večja kot pri stalni prostornini.",
            [dat("M", G.M, "kg/kmol"), cR],
            [isV ? "c_v" : "c_p"],
            isV ? [`c_v = \\frac{${f}R}{2M}`] : [`c_v = \\frac{${f}R}{2M}`, "c_p = c_v + \\frac{R}{M}"],
            [...(isV ? [] : [`$c_v = \\frac{${f} \\cdot 8{,}31 \\cdot 10^3}{2 \\cdot ${G.M}}\\ \\mathrm{J/(kg\\,K)} ${res(cv, 1, "J/(kg\\,K)")}$`]), `$${isV ? "c_v" : "c_p"} = \\frac{${fx} \\cdot 8{,}31 \\cdot 10^3}{2 \\cdot ${G.M}}\\ \\mathrm{J/(kg\\,K)} ${res(val, 0, "J/(kg\\,K)")}$`],
          );
        }
        if (kind === "toplota") {
          const G = r.pick(PLINI);
          const f = fDel(G.at);
          const m = r.dec(0.2, 2, 1);
          const dT = r.int(1, 8) * 10;
          const nk = m / G.M;
          const Qv = (f / 2) * nk * RK * dT;
          const Qp = ((f + 2) / 2) * nk * RK * dT;
          const Ad = nk * RK * dT;
          const sub = r.pick(["Qp", "Qv", "razlika"]);
          const val = sub === "Qp" ? Qp : sub === "Qv" ? Qv : Ad;
          const kJ = Math.abs(val) >= 10000;
          const u = kJ ? "kJ" : "J";
          const k = kJ ? 1000 : 1;
          const v = val / k;
          const d = sigd(v);
          const uvod = {
            Qp: `V balonu je $${qty(tx(m), "kg")}$ ${opis(G)}. Pri stalnem tlaku ga segrejemo za $${dT}\\ \\mathrm{K}$. Koliko toplote za to potrebujemo?`,
            Qv: `V togi jeklenki je $${qty(tx(m), "kg")}$ ${opis(G)}. Koliko toplote potrebujemo, da ga segrejemo za $${dT}\\ \\mathrm{K}$?`,
            razlika: `$${qty(tx(m), "kg")}$ ${opis(G)} segrejemo za $${dT}\\ \\mathrm{K}$ enkrat v togi posodi, drugič v valju z bremenjenim batom pri stalnem tlaku. Koliko več toplote potrebujemo pri stalnem tlaku?`,
          }[sub];
          const mist = {
            Qp: [M(Qv / k, "To je toplota pri stalni prostornini; pri stalnem tlaku mora toplota pokriti še delo pri razpenjanju."), M(Ad / k, "To je le delo pri razpenjanju; dodaj še spremembo notranje energije."), M(v / 1000, ZA_KMOL)],
            Qv: [M(Qp / k, "Pri stalni prostornini plin ne opravi dela, zato potrebuje manj toplote kot pri stalnem tlaku."), M(((8 - f) / 2) * nk * RK * dT / k, G.at === 1 ? "Faktor 2,5 velja za dvoatomne pline; ta plin je enoatomen, zato vzemi 1,5." : "Faktor 1,5 velja za enoatomne pline; dvoatomne molekule se še vrtijo, zato vzemi 2,5."), M(v / 1000, ZA_KMOL)],
            razlika: [M(Qp / k, "To je vsa toplota pri stalnem tlaku; vprašanje sprašuje po razliki med obema toplotama."), M(Qv / k, "To je toplota pri stalni prostornini; razlika med toplotama je delo, ki ga plin odda pri razpenjanju."), M(v / 1000, ZA_KMOL)],
          }[sub];
          const fs = { Qp: [`c_p = \\frac{${f + 2}R}{2M}`, "Q = m c_p \\Delta T"], Qv: [`c_v = \\frac{${f}R}{2M}`, "Q = m c_v \\Delta T"], razlika: ["c_p - c_v = \\frac{R}{M}", "Q_p - Q_v = m (c_p - c_v) \\Delta T"] }[sub];
          const korak = {
            Qp: `$Q = m c_p \\Delta T = \\frac{${f + 2}}{2} \\cdot \\frac{${tx(m)}}{${G.M}} \\cdot 8{,}31 \\cdot 10^3 \\cdot ${dT}\\ \\mathrm{J} ${res(v, d, u)}$`,
            Qv: `$Q = m c_v \\Delta T = \\frac{${f}}{2} \\cdot \\frac{${tx(m)}}{${G.M}} \\cdot 8{,}31 \\cdot 10^3 \\cdot ${dT}\\ \\mathrm{J} ${res(v, d, u)}$`,
            razlika: `$Q_p - Q_v = \\frac{m}{M} R \\Delta T = \\frac{${tx(m)}}{${G.M}} \\cdot 8{,}31 \\cdot 10^3 \\cdot ${dT}\\ \\mathrm{J} ${res(v, d, u)}$`,
          }[sub];
          return T(
            `${uvod[0].toUpperCase()}${uvod.slice(1)} Rezultat zapiši v ${u} in zaokroži ${dw(d)}.`,
            num(v, u, d, mist),
            sub === "razlika" ? "Pri stalnem tlaku toplota pokrije še delo pri razpenjanju: $c_p - c_v = \\frac{R}{M}$." : "Specifična toplota plina je odvisna od tega, ali se plin pri segrevanju razpenja.",
            [dat("m", tx(m), "kg"), dat("M", G.M, "kg/kmol"), dat("\\Delta T", dT, "K"), cR],
            [sub === "razlika" ? "Q_p - Q_v" : "Q"],
            fs,
            [korak, sub === "Qv" ? "Plin ne opravi dela, vsa toplota gre v notranjo energijo." : `Delo, ki ga plin odda pri razpenjanju, je $\\frac{m}{M} R \\Delta T$; ${sub === "Qp" ? "toplota ga pokrije poleg spremembe notranje energije" : "za toliko več toplote potrebujemo"}.`],
          );
        }
        if (kind === "hitrost") {
          const G = r.pick(PLINI.filter((p) => p.f));
          const Tm = temp(150, 600);
          const Wk = 1.5 * KB * Tm.T;
          const m0 = G.M / NA;
          const delec = /^(He|Ne|Ar|Kr|Xe)$/.test(G.f) ? "atoma" : "molekule";
          const v = Math.sqrt((2 * Wk) / m0);
          // drugi pravilni poti: s 3RT/M ali z vmesnima rezultatoma na tri mesta (kot v lekciji)
          const W3 = Number(Wk.toPrecision(3));
          const m3 = Number(m0.toPrecision(3));
          const alt = [Math.sqrt((3 * RK * Tm.T) / G.M), Math.sqrt((2 * W3) / m3)].filter((a) => roundHalfUp(a, 0) !== roundHalfUp(v, 0));
          return T(
            `Kolikšna je značilna hitrost ${delec} ${G.rod} ($\\mathrm{${G.f}}$, $M = ${G.M}\\ \\mathrm{kg/kmol}$) pri temperaturi $${Tm.tex}$? Izračunaj jo iz povprečne kinetične energije premega gibanja ${delec}. Zaokroži na celo število.`,
            num(v, "m/s", 0, [M(Tm.t && Tm.t > 0 ? Math.sqrt((3 * KB * Tm.t) / m0) : NaN, "V enačbo vstavi absolutno temperaturo v kelvinih."), M(Math.sqrt((2 * KB * Tm.T) / m0), "Povprečna kinetična energija premega gibanja je 1,5-krat kT, ne samo kT."), M(Math.sqrt((2 * Wk) / (G.M / 6.02e23)), "Masa ene molekule je molska masa, deljena z Avogadrovo konstanto na kilomol (6,02·10²⁶ kmol⁻¹), ker je molska masa v kg/kmol.")], alt.length ? { alsoAccept: [...new Set(alt.map((a) => roundHalfUp(a, 0)))] } : {}),
            "Izračunaj povprečno kinetično energijo molekule in maso ene molekule $m_0 = M/N_A$, nato iz $\\overline{W}_k = \\frac{1}{2} m_0 v^2$ hitrost.",
            [dat("M", G.M, "kg/kmol"), Tm.g, cK, cNA],
            ["v"],
            ["\\overline{W}_k = \\frac{3}{2} k T", "m_0 = \\frac{M}{N_A}", "v = \\sqrt{\\frac{2 \\overline{W}_k}{m_0}}", ...Tm.form],
            [...Tm.korak, `$\\overline{W}_k = 1{,}5 \\cdot 1{,}38 \\cdot 10^{-23} \\cdot ${Tm.T}\\ \\mathrm{J} \\approx ${qty(sci(Wk, 2), "J")}$`, `$m_0 = \\frac{${G.M}\\ \\mathrm{kg}}{6{,}02 \\cdot 10^{26}} \\approx ${qty(sci(m0, 2), "kg")}$`, `$v = \\sqrt{\\frac{2 \\overline{W}_k}{m_0}} ${res(v, 0, "m/s")}$`],
          );
        }
        // pojmi višje ravni: c_p > c_v, izotermna sprememba, delež dela, vrtenje dvoatomnih molekul
        const Q = r.pick(["cpcv", "izoterm", "delez", "dvoatomni", "katera"]);
        const giP = ["\\text{model} = \\text{idealni plin}"];
        if (Q === "delez") {
          const G = r.pick(PLINI.filter((p) => p.f));
          const mono = G.at === 1;
          const ok = mono ? "40 %" : "približno 29 %";
          const w = mono
            ? [["60 %", "To je delež, ki ostane v notranji energiji: razmerje 3 proti 5."], ["0 %", "Pri stalnem tlaku se plin razširi in opravi delo."], ["100 %", "Vsa toplota gre v delo le pri izotermni spremembi; tu se plin segreva."]]
            : [["približno 71 %", "To je delež, ki ostane v notranji energiji: razmerje 5 proti 7."], ["40 %", "Ta delež velja za enoatomni plin; dvoatomni plin ima večjo specifično toploto."], ["0 %", "Pri stalnem tlaku se plin razširi in opravi delo."]];
          return T(
            `${G.ime[0].toUpperCase()}${G.ime.slice(1)} ($\\mathrm{${G.f}}$, ${mono ? "enoatomni" : "dvoatomni"} plin) segrevamo pri stalnem tlaku. Kolikšen del dovedene toplote odda plin kot delo pri razpenjanju?`,
            choice(r, ok, w),
            "Primerjaj delo pri razpenjanju $\\frac{m}{M} R \\Delta T$ z vso toploto $m c_p \\Delta T$.",
            giP,
            ["\\frac{A'}{Q}"],
            ["A' = \\frac{m}{M} R \\Delta T", `Q = m c_p \\Delta T = \\frac{${mono ? 5 : 7}}{2}\\,\\frac{m}{M} R \\Delta T`],
            [`$\\frac{A'}{Q} = \\frac{2}{${mono ? 5 : 7}} ${mono ? "= 0{,}40" : "\\approx 0{,}29"}$`, `Ostanek, $\\frac{${mono ? 3 : 5}}{${mono ? 5 : 7}}$ toplote, poveča notranjo energijo.`],
          );
        }
        const P = {
          cpcv: {
            q: "Zakaj je specifična toplota plina pri stalnem tlaku večja kot pri stalni prostornini?",
            ok: "Pri stalnem tlaku se plin razširi in opravi delo, zato potrebuje za isto segrevanje več toplote.",
            w: [["Pri stalnem tlaku se molekule ob istem segrevanju gibljejo hitreje.", "Pri isti spremembi temperature se notranja energija spremeni enako; razlika je delo."], ["Pri stalni prostornini plin odda del toplote skozi stene.", "Pri stalni prostornini gre vsa toplota v notranjo energijo."], ["Pri stalni prostornini plin opravi več dela.", "Pri stalni prostornini plin dela sploh ne opravi."]],
            s: "Pri stalni prostornini je $A = 0$ in gre vsa toplota v notranjo energijo. Pri stalnem tlaku plin odda še delo $\\frac{m}{M} R \\Delta T$, zato je $c_p - c_v = \\frac{R}{M}$.",
            f: ["c_p - c_v = \\frac{R}{M}"],
          },
          izoterm: {
            q: "Plin v valju počasi stisnemo, da njegova temperatura ostane enaka. Kaj velja?",
            ok: "Notranja energija se ne spremeni; plin odda toliko toplote, kolikor dela prejme.",
            w: [["Notranja energija se poveča za prejeto delo.", "Notranja energija idealnega plina je odvisna le od temperature, ta pa je stalna."], ["Plin ne izmenja toplote z okolico.", "To bi bila adiabatna sprememba; pri izotermni toplota teče, Q = −A."], ["Plin prejme toploto iz okolice.", "Plin pri stiskanju prejme delo, zato mora toploto oddati."]],
            s: "Pri stalni temperaturi je $\\Delta W_n = 0$, zato iz $A + Q = \\Delta W_n$ sledi $Q = -A$: pri stiskanju je $A > 0$ in $Q < 0$.",
            f: ["A + Q = \\Delta W_n", "Q = -A"],
          },
          dvoatomni: {
            q: "Zakaj ima dvoatomni plin pri isti temperaturi in enaki količini več notranje energije kot enoatomni plin?",
            ok: "Ker se dvoatomne molekule poleg premega gibanja še vrtijo.",
            w: [["Ker so dvoatomne molekule težje.", "Povprečna kinetična energija premega gibanja je pri isti temperaturi enaka ne glede na maso."], ["Ker se dvoatomne molekule med seboj privlačijo.", "V idealnem plinu molekule med seboj ne delujejo."], ["Ker imajo dvoatomne molekule pri isti temperaturi večjo hitrost.", "Pri isti temperaturi imajo težje molekule manjšo hitrost premega gibanja."]],
            s: "Premo gibanje da vsaki molekuli $\\frac{3}{2} k T$, vrtenje okoli dveh osi še $k T$. Zato je za dvoatomni plin $W_n = \\frac{5}{2}\\,\\frac{m}{M}\\,R T$.",
            f: ["W_n = \\frac{5}{2}\\,\\frac{m}{M}\\,R T"],
          },
          katera: {
            q: "Pri kateri spremembi idealnega plina se notranja energija ne spremeni, plin pa vseeno izmenja toploto z okolico?",
            ok: "Pri izotermni spremembi.",
            w: [["Pri izobarni spremembi.", "Pri stalnem tlaku se temperatura spremeni, zato tudi notranja energija."], ["Pri izohorni spremembi.", "Pri stalni prostornini gre vsa toplota v notranjo energijo, ta se spremeni."], ["Pri adiabatni spremembi.", "Pri adiabatni spremembi plin toplote ne izmenja, notranja energija pa se spremeni za delo."]],
            s: "Notranja energija idealnega plina je odvisna le od temperature. Pri izotermni spremembi je $\\Delta W_n = 0$ in $Q = -A$.",
            f: ["\\Delta W_n = 0", "Q = -A"],
          },
        }[Q];
        return T(P.q, choice(r, P.ok, P.w), "Uporabi prvi zakon termodinamike $A + Q = \\Delta W_n$ in dejstvo, da je notranja energija idealnega plina odvisna le od temperature.", giP, ["\\text{pravilna trditev}"], P.f, [`Pravilno: ${P.ok}`, P.s]);
      });
    },
  },
  {
    // Zrcala in oko (lekcija FIZ-SS-3/zrcala-in-oko): f = r/2 pri vbočenem (zbiralnem), f = −r/2 pri izbočenem (razpršilnem)
    // zrcalu, razpršilna leča f < 0; 1/f = 1/a + 1/b, b < 0 pri navidezni sliki, S/P = |b|/a; lomnost D = 1/f (f v metrih).
    id: "dod-fiz-ss-zrcala-oko",
    topics: ["FIZ-SS-3/zrcala-in-oko"],
    gen(level, r) {
      const n = ime(r);
      const sigd = (x, s = 3) => Math.max(0, s - 1 - Math.floor(Math.log10(Math.abs(x))));
      const dec = (x) => Math.min(2, sigd(x)); // 2–3 veljavna mesta, največ dve decimalki
      const bOf = (f, a) => 1 / (1 / f - 1 / a);
      const ul = (x, u) => `\\frac{1}{${qty(tx(x), u)}}`; // 1/x z enoto
      const ulS = (x, u) => (x < 0 ? `-${ul(-x, u)}` : ul(x, u)); // predznak pred ulomkom
      const ENACBA = "\\frac{1}{f} = \\frac{1}{a} + \\frac{1}{b}";
      const POV = "\\frac{S}{P} = \\frac{|b|}{a}";
      const UA = { unitAlternatives: ["D", "1/m", "m-1", "m^-1", "dioptrij"] };
      const kind = r.pick(["zbiralno", "zbiralno", "izboceno", "leca", "oko", "oko"]);

      if (kind === "oko") {
        const sub = r.pick(level === 1 ? ["kratko", "recept"] : level === 2 ? ["kratko", "daljno", "recept"] : ["daljno", "daljno", "bliznja"]);
        const FO = [ENACBA, "D = \\frac{1}{f}"];
        const BERE = ["knjigo", "časopis", "zemljevid", "recept za kosilo"];
        if (sub === "kratko") {
          const d = r.int(4, 40) * 5; // daljna točka v cm (20 … 200)
          const dm = d / 100;
          const D = -1 / dm;
          return T(
            `${n} ima kratkovidne oči: brez očal ostro vidi le predmete, ki so od oči oddaljeni največ $${d}\\ \\mathrm{cm}$ (daljna točka). Kolikšno lomnost morajo imeti očala, s katerimi bodo ostri tudi zelo oddaljeni predmeti? Razdaljo med očali in očesom zanemari. Zaokroži na dve decimalki.`,
            num(D, "dpt", 2, [M(-D, "Kratkovidno oko lomi premočno, zato potrebuje razpršilno lečo z negativno lomnostjo."), M(-1 / d, "Razdaljo pretvori v metre, ker je dioptrija enaka 1/m."), M(-dm, "Lomnost je obratna vrednost goriščne razdalje: D = 1/f.")], UA),
            "Očala morajo zelo oddaljen predmet preslikati v navidezno sliko v daljni točki, na strani predmeta. Razdalje zapiši v metrih.",
            [`\\text{daljna točka} = ${d}\\ \\mathrm{cm}`],
            ["D"],
            FO,
            [
              "Očala morajo zelo oddaljen predmet preslikati v daljno točko, na isto stran, kjer je predmet; ta slika je navidezna.",
              `$\\frac{1}{a} \\approx 0$, $b = ${qty(tx(-dm), "m")}$`,
              `$D = \\frac{1}{f} = \\frac{1}{a} + \\frac{1}{b} = 0 - ${ul(dm, "m")} ${res(D, 2, "dpt")}$`,
              "Lomnost je negativna: očala so razpršilna leča.",
            ],
          );
        }
        if (sub === "recept") {
          const Dv = -r.int(2, 16) / 4; // −0,5 … −4 dpt
          const fm = 1 / Dv;
          const far = -100 / Dv; // cm
          const alt = roundHalfUp(roundHalfUp(-fm, 2) * 100, 0);
          return T(
            `Očala, ki jih nosi ${n}, imajo lomnost $${tx(Dv)}\\ \\mathrm{dpt}$ in so ravno prava za gledanje v daljavo. Kako daleč je daljna točka očesa, torej do katere razdalje so predmeti brez očal še ostri? Razdaljo med očali in očesom zanemari. Rezultat zapiši v cm in zaokroži na celo število.`,
            num(far, "cm", 0, [M(far / 100, "Rezultat pretvori v centimetre."), M(-far, "Razdalja do daljne točke je pozitivna; negativen je le b navidezne slike."), M(-Dv * 100, "Goriščna razdalja je obratna vrednost lomnosti: f = 1/D, ne D.")], alt !== roundHalfUp(far, 0) ? { alsoAccept: [alt] } : {}),
            "Očala oddaljen predmet preslikajo v navidezno sliko v daljni točki. Iz lomnosti izračunaj goriščno razdaljo.",
            [dat("D", tx(Dv), "dpt")],
            ["\\text{daljna točka}"],
            FO,
            [
              `$f = \\frac{1}{D} = \\frac{1}{${qty(tx(Dv), "m^{-1}")}} ${res(fm, 2, "m")}$`,
              "Oddaljen predmet ima $\\frac{1}{a} \\approx 0$, zato je $b = f$: navidezna slika na strani predmeta.",
              `Daljna točka je $|b| ${res(far, 0, "cm")}$ od očesa.`,
            ],
          );
        }
        if (sub === "daljno") {
          const dB = r.int(5, 30) * 10; // bližnja točka v cm (50 … 300)
          let aR = r.pick([25, 25, 25, 30, 35, 40]);
          if (aR > dB - 20) aR = 25;
          const D = 100 / aR - 100 / dB;
          const alt = roundHalfUp(100 / aR, 2) - roundHalfUp(100 / dB, 2);
          const kaj = r.pick(BERE);
          const uvod = r.next() < 0.5 ? `${n} ima daljnovidne oči: brez očal ostro vidi le predmete, ki so od oči oddaljeni vsaj $${dB}\\ \\mathrm{cm}$ (bližnja točka).` : `Babica z leti ne vidi več ostro od blizu: njena bližnja točka je $${dB}\\ \\mathrm{cm}$ od oči.`;
          return T(
            `${uvod} ${kaj[0].toUpperCase()}${kaj.slice(1)} želi brati na razdalji $${aR}\\ \\mathrm{cm}$. Kolikšno lomnost morajo imeti očala za branje? Razdaljo med očali in očesom zanemari. Zaokroži na dve decimalki.`,
            num(D, "dpt", 2, [M(100 / aR + 100 / dB, "Slika v bližnji točki je navidezna, zato je b negativen: 1/b odštej."), M(100 / aR, "Očala ne preslikajo besedila v neskončnost, ampak v bližnjo točko."), M(-D, "Daljnovidno oko lomi prešibko, zato potrebuje zbiralno lečo s pozitivno lomnostjo.")], { ...UA, ...(roundHalfUp(alt, 2) !== roundHalfUp(D, 2) ? { alsoAccept: [roundHalfUp(alt, 2)] } : {}) }),
            "Očala morajo besedilo preslikati v navidezno sliko v bližnji točki, na strani besedila. Razdalje zapiši v metrih.",
            [`\\text{bližnja točka} = ${dB}\\ \\mathrm{cm}`, dat("a", aR, "cm")],
            ["D"],
            FO,
            [
              "Očala morajo besedilo preslikati v bližnjo točko, na isto stran, kjer je besedilo; slika je navidezna.",
              `$a = ${qty(tx(aR / 100), "m")}$, $b = ${qty(tx(-dB / 100), "m")}$`,
              `$D = \\frac{1}{a} + \\frac{1}{b} = ${ul(aR / 100, "m")} - ${ul(dB / 100, "m")} ${res(D, 2, "dpt")}$`,
              "Lomnost je pozitivna: očala so zbiralna leča.",
            ],
          );
        }
        // bliznja: iz lomnosti očal za branje in razdalje branja izračunaj bližnjo točko
        const aR = r.pick([25, 25, 30, 40]);
        const Dv = r.int(Math.ceil((100 / aR - 2) * 4), Math.floor((100 / aR - 0.5) * 4)) / 4;
        const inv = Dv - 100 / aR; // 1/b v m^-1 (< 0)
        const bm = 1 / inv;
        const dB = -100 * bm;
        const alt = roundHalfUp(-100 / roundHalfUp(inv, 2), 0);
        const kaj = r.pick(BERE);
        return T(
          `${n} nosi očala za branje z lomnostjo $${tx(Dv)}\\ \\mathrm{dpt}$. Z njimi ostro bere ${kaj} na razdalji $${aR}\\ \\mathrm{cm}$: očala ${kaj === "knjigo" ? "jo" : "ga"} preslikajo ravno v bližnjo točko očesa. Kako daleč od očesa je bližnja točka brez očal? Razdaljo med očali in očesom zanemari. Rezultat zapiši v cm in zaokroži na celo število.`,
          num(dB, "cm", 0, [M(100 / (Dv + 100 / aR), "Iz 1/f = 1/a + 1/b sledi 1/b = D - 1/a: 1/a odštej od lomnosti."), M(100 / Dv, "Bližnja točka ni goriščna razdalja očal; uporabi enačbo leče z navidezno sliko."), M(dB / 100, "Rezultat pretvori v centimetre.")], alt !== roundHalfUp(dB, 0) ? { alsoAccept: [alt] } : {}),
          "Očala preslikajo besedilo v navidezno sliko v bližnji točki. Iz enačbe leče izrazi $\\frac{1}{b}$; razdalje zapiši v metrih.",
          [dat("D", tx(Dv), "dpt"), dat("a", aR, "cm")],
          ["\\text{bližnja točka}"],
          [...FO, "\\frac{1}{b} = D - \\frac{1}{a}"],
          [
            `$\\frac{1}{b} = D - \\frac{1}{a} = ${qty(tx(Dv), "m^{-1}")} - ${ul(aR / 100, "m")} ${res(inv, 2, "m^{-1}")}$`,
            `$b ${res(bm, 2, "m")}$: slika je navidezna, na strani besedila.`,
            `Bližnja točka je $|b| ${res(dB, 0, "cm")}$ od očesa.`,
          ],
        );
      }

      // Zrcala in razpršilna leča: razdalja slike b, višina slike S ali vrsta slike
      const VZOR = {
        zbiralno: [
          { f: [8, 30], real: true, virt: true, P: [2, 8, 0], t: (z, a, P) => `Pri vaji iz optike postavimo svečo${P ? `, visoko $${P}$,` : ""} $${a}$ pred vbočeno (zbiralno) zrcalo ${z}.` },
          { f: [15, 40], real: false, virt: true, P: [2, 3, 1], t: (z, a, P) => `Kozmetično zrcalo je vbočeno (zbiralno) zrcalo ${z}. ${n} si v njem ogleduje oko${P ? `, visoko $${P}$` : ""}, ki je $${a}$ pred zrcalom.` },
          { f: [2, 5], real: true, virt: false, aR: [12, 35], P: [18, 24, 0], t: (z, a, P) => `Notranja stran žlice je vbočeno (zbiralno) zrcalo ${z}. Obraz${P ? `, visok $${P}$,` : ""} je $${a}$ pred žlico.` },
          { f: [20, 60], real: true, virt: false, aR: [150, 400], P: [10, 40, 0], t: (z, a, P) => `Na mizi stoji vbočeno (zbiralno) zrcalo ${z}. Vaza z rožo na drugem koncu sobe${P ? `, visoka $${P}$,` : ""} je $${a}$ pred zrcalom.` },
        ],
        izboceno: [
          { u: "m", R: [1.5, 3, 1], a: [5, 25, 0], P: [1.4, 1.6, 1], t: (z, a, P) => `Na nepreglednem ovinku stoji izbočeno (razpršilno) prometno zrcalo ${z}. Avto${P ? `, visok $${P}$,` : ""} je $${a}$ pred zrcalom.` },
          { u: "cm", R: [3, 5, 0], a: [20, 100, 0], P: [20, 24, 0], t: (z, a, P) => `Zrcalna novoletna kroglica je izbočeno (razpršilno) zrcalo ${z}. Obraz${P ? `, visok $${P}$,` : ""} je $${a}$ pred kroglico.` },
          { u: "m", R: [0.8, 2, 1], a: [3, 12, 0], P: [1.6, 1.9, 2], t: (z, a, P) => `V trgovini visi varnostno izbočeno (razpršilno) zrcalo ${z}. Kupec${P ? `, visok $${P}$,` : ""} stoji $${a}$ pred zrcalom.` },
          { u: "m", R: [1.2, 2.5, 1], a: [8, 40, 0], P: [1.4, 1.6, 1], t: (z, a, P) => `Bočno ogledalo avtomobila je izbočeno (razpršilno) zrcalo ${z}. Avto za nami${P ? `, visok $${P}$,` : ""} je $${a}$ od ogledala.` },
        ],
        leca: [
          { f: () => -r.int(8, 30), a: [5, 60, 0], P: [2, 8, 0], t: (z, a, P) => `Pri vaji iz optike postavimo puščico${P ? `, visoko $${P}$,` : ""} $${a}$ pred razpršilno lečo ${z}.` },
          { f: () => -r.int(5, 20) * 5, a: [20, 150, 0], P: [2, 6, 0], t: (z, a, P) => `Leča kratkovidnih očal je razpršilna, ${z}. ${n} skozi lečo gleda napis${P ? `, visok $${P}$` : ""}, ki je $${a}$ pred lečo.` },
          { f: () => -r.dec(1, 3, 1), a: [80, 250, 0], P: [160, 190, 0], t: (z, a, P) => `V preprostem modelu je kukalo na vratih ena sama razpršilna leča ${z}. Obiskovalec${P ? `, visok $${P}$,` : ""} stoji $${a}$ pred kukalom.` },
        ],
      }[kind];
      const V = r.pick(VZOR);
      let ask = r.pick(
        kind === "zbiralno"
          ? level === 1 ? ["b", "b", "vrsta"] : level === 2 ? ["b", "S", "vrsta"] : ["S", "S", "vrsta"]
          : level === 1 ? ["b"] : level === 2 ? ["b", "S"] : ["S"],
      );
      const u = V.u || "cm";
      const zrcalo = kind !== "leca";
      let f, R, a, z, gF, fKorak, fForm, fAlt, fHint;
      if (kind === "zbiralno") {
        f = r.int(V.f[0], V.f[1]);
        const zR = r.next() < (level === 1 ? 0.5 : level === 2 ? 0.7 : 1);
        R = 2 * f;
        const real = V.real && (!V.virt || r.next() < 0.65);
        for (let i = 0; i < 30; i++) {
          a = real ? (V.aR ? r.int(V.aR[0], V.aR[1]) : r.int(Math.ceil(1.3 * f), Math.max(Math.ceil(1.3 * f) + 2, Math.round(5 * f)))) : r.int(Math.max(2, Math.ceil(0.3 * f)), Math.floor(0.75 * f));
          if (Math.abs(a - 2 * f) >= 0.2 * f) break; // brez slike, enako velike kot predmet (vrsta slike)
        }
        z = zR ? `s polmerom ukrivljenosti $${qty(tx(R), u)}$` : `z goriščno razdaljo $${qty(tx(f), u)}$`;
        gF = [zR ? dat("r", tx(R), u) : dat("f", tx(f), u)];
        fKorak = zR ? [`$f = \\frac{r}{2} = \\frac{${tx(R)}}{2}\\ \\mathrm{${u}} = ${qty(tx(f), u)}$`] : [];
        fForm = zR ? ["f = \\frac{r}{2}"] : [];
        fAlt = zR ? [{ f: R, why: "Goriščna razdalja zrcala je polovica polmera ukrivljenosti: f = r/2." }] : [];
        fHint = zR ? "Najprej izračunaj goriščno razdaljo zrcala iz polmera ukrivljenosti. " : "";
      } else if (kind === "izboceno") {
        R = r.dec(V.R[0], V.R[1], V.R[2]);
        f = -R / 2;
        a = r.int(V.a[0], V.a[1]);
        z = `s polmerom ukrivljenosti $${qty(tx(R), u)}$`;
        gF = [dat("r", tx(R), u)];
        fKorak = [`Zrcalo je izbočeno (razpršilno), zato je goriščna razdalja negativna: $f = -\\frac{r}{2} = -\\frac{${tx(R)}}{2}\\ \\mathrm{${u}} = ${qty(tx(f), u)}$`];
        fForm = ["f = -\\frac{r}{2}"];
        fAlt = [{ f: R / 2, why: "Izbočeno zrcalo je razpršilno, zato ima negativno goriščno razdaljo: f = -r/2." }, { f: -R, why: "Goriščna razdalja je polovica polmera ukrivljenosti: f = -r/2, ne -r." }];
        fHint = "Najprej izračunaj goriščno razdaljo; izbočeno zrcalo je razpršilno, zato je $f < 0$. ";
      } else {
        f = V.f();
        for (let i = 0; i < 30; i++) {
          a = r.int(V.a[0], V.a[1]);
          if (Math.abs(a + f) >= 0.15 * -f) break; // a ni blizu |f| (smiselna tipična napaka s pozitivnim f)
        }
        z = `z goriščno razdaljo $${qty(tx(f), u)}$`;
        gF = [dat("f", tx(f), u)];
        fKorak = [];
        fForm = [];
        fAlt = [{ f: -f, why: "Razpršilna leča ima negativno goriščno razdaljo; vstavi f z negativnim predznakom." }];
        fHint = "Razpršilna leča ima negativno goriščno razdaljo. ";
      }
      const b = bOf(f, a);
      const db = dec(b);
      const bR = roundHalfUp(b, db);
      const m = Math.abs(b) / a;
      const real = b > 0;
      if (ask === "vrsta" && Math.abs(m - 1) < 0.05) ask = "b"; // skoraj enako velika slika: brez vprašanja o velikosti
      const vel = Math.abs(m - 1) < 1e-9 ? "enako velika" : m > 1 ? "povečana" : "pomanjšana";
      const opis = `${real ? "realna, obrnjena" : "navidezna, pokončna"}, ${vel}`;
      const lega = real ? "pred zrcalom" : zrcalo ? "za zrcalom" : "pred lečo, na strani predmeta";
      const kje = zrcalo ? "zrcala" : "leče";
      const korakB = [
        ...fKorak,
        `$\\frac{1}{b} = \\frac{1}{f} - \\frac{1}{a} = ${ulS(f, u)} - ${ul(a, u)}$`,
        `$b ${res(b, db, u)}$`,
        `$b ${real ? ">" : "<"} 0$: slika je ${real ? "realna" : "navidezna"}, ${lega}.`,
      ];
      const znakWhy =
        kind === "zbiralno"
          ? real
            ? "Realna slika zrcala nastane pred zrcalom, zato je b pozitiven."
            : "Predmet je bližje od gorišča, zato je slika navidezna, za zrcalom, in b je negativen."
          : kind === "izboceno"
            ? "Izbočeno zrcalo da navidezno sliko za zrcalom, zato je b negativen."
            : "Razpršilna leča da navidezno sliko na strani predmeta, zato je b negativen.";
      const plusWhy = "Iz 1/f = 1/a + 1/b sledi 1/b = 1/f - 1/a: 1/a odštej, ne prištej.";
      const bPlus = 1 / (1 / f + 1 / a);
      const zac = (P) => V.t(z, qty(tx(a), u), P);
      const baseHint = `${fHint}Iz enačbe ${kje} izrazi $\\frac{1}{b}$`;

      if (ask === "b") {
        return T(
          `${zac("")} Kje nastane slika? Izračunaj razdaljo slike $b$ od ${zrcalo ? "temena zrcala" : "leče"}; pri navidezni sliki zapiši $b$ z negativnim predznakom. Rezultat zapiši v ${u} in zaokroži ${dw(db)}.`,
          num(b, u, db, [...fAlt.map((x) => M(bOf(x.f, a), x.why)), M(-b, znakWhy), M(bPlus, plusWhy)]),
          `${baseHint}. Pazi na predznake: $f < 0$ pri razpršilni napravi, $b < 0$ pri navidezni sliki.`,
          [...gF, dat("a", tx(a), u)],
          ["b"],
          [...fForm, ENACBA],
          [...korakB, `Slika je ${opis}.`],
        );
      }
      if (ask === "vrsta") {
        const OPC = ["realna, obrnjena, pomanjšana", "realna, obrnjena, povečana", "navidezna, pokončna, povečana", "navidezna, pokončna, pomanjšana"];
        const ok = `${opis[0].toUpperCase()}${opis.slice(1)}`;
        const zakaj = (o) => {
          if (o.startsWith("navidezna") && real) return "Predmet je dlje od gorišča, zato se odbiti žarki sekajo pred zrcalom: slika je realna in obrnjena.";
          if (o.startsWith("realna") && !real) return "Predmet je bližje od gorišča, zato se odbiti žarki razhajajo; sekajo se le njihovi podaljški za zrcalom: slika je navidezna in pokončna.";
          if (!real) return "Navidezno pomanjšano sliko da izbočeno zrcalo; navidezna slika vbočenega zrcala je povečana.";
          return m < 1 ? "Predmet je dlje od središča ukrivljenosti (a > r), zato je slika bližje zrcalu in manjša od predmeta." : "Predmet je med goriščem in središčem ukrivljenosti, zato je slika dlje od zrcala kot predmet in večja od njega.";
        };
        const wrong = OPC.filter((o) => o !== opis).map((o) => [`${o[0].toUpperCase()}${o.slice(1)}`, zakaj(o)]);
        return T(
          `${zac("")} Kakšna je slika?`,
          choice(r, ok, wrong),
          `${baseHint}, nato primerjaj $|b|$ z $a$.`,
          [...gF, dat("a", tx(a), u)],
          ["\\text{vrsta slike}"],
          [...fForm, ENACBA, POV],
          [...korakB, `$\\frac{S}{P} = \\frac{|b|}{a} ${res(m, 2)}$`, `Slika je ${opis}.`],
        );
      }
      // ask === "S": višina slike (v cm)
      const P = V.P[2] ? r.dec(V.P[0], V.P[1], V.P[2]) : r.int(V.P[0], V.P[1]);
      const k = u === "m" ? 100 : 1;
      const SofB = (bb) => ((P * Math.abs(bb)) / a) * k;
      const S = SofB(b);
      const dS = dec(S);
      const S2 = SofB(bR);
      const extra = roundHalfUp(S2, dS) !== roundHalfUp(S, dS) ? { alsoAccept: [roundHalfUp(S2, dS)] } : {};
      return T(
        `${zac(qty(tx(P), u))} Kolikšna je višina slike? Rezultat zapiši v cm in zaokroži ${dw(dS)}.`,
        num(S, "cm", dS, [M(((P * a) / Math.abs(b)) * k, "Razmerje velikosti je obrnjeno: S/P = |b|/a, ne a/|b|."), ...fAlt.map((x) => M(SofB(bOf(x.f, a)), x.why)), M(SofB(bPlus), plusWhy)], extra),
        `${baseHint}, nato višino slike iz povečave.`,
        [...gF, dat("a", tx(a), u), dat("P", tx(P), u)],
        ["S"],
        [...fForm, ENACBA, POV],
        [
          ...korakB,
          `$S = P \\cdot \\frac{|b|}{a} = ${tx(P)} \\cdot \\frac{${tx(Math.abs(bR), db)}}{${tx(a)}}\\ \\mathrm{${u}} ${u === "m" ? `${res(S / 100, dS + 2, "m")} = ${qty(tx(roundHalfUp(S, dS), dS), "cm")}` : res(S, dS, "cm")}$`,
          `Slika je ${opis}.`,
        ],
      );
    },
  },
  {
    // Električno polje in prevodniki (lekcija FIZ-SS-2/elektricno-polje-in-prevodniki): naboj e, 1/(4πε₀) = 9,0·10⁹ V m/As,
    // ε₀ = 8,85·10⁻¹² As/(V m), E v N/As = V/m. Točkasti naboj E = e/(4πε₀r²), vsota po komponentah; ena velika plošča
    // E = e/(2ε₀S), dve nasprotno nabiti plošči e/(ε₀S) vmes in 0 zunaj, U = E d; prevodniki, elektroskop, ekvipotencialne ploskve.
    id: "dod-fiz-ss-polje-prevodniki",
    topics: ["FIZ-SS-2/elektricno-polje-in-prevodniki"],
    gen(level, r) {
      const KC = 9.0e9;
      const cK = "\\frac{1}{4\\pi\\varepsilon_0} = 9{,}0 \\cdot 10^9\\ \\mathrm{V\\,m/As}";
      const cE = "\\varepsilon_0 = 8{,}85 \\cdot 10^{-12}\\ \\mathrm{As/(V\\,m)}";
      const sigd = (x, s = 3) => Math.max(0, s - 1 - Math.floor(Math.log10(Math.abs(x))));
      const dec = (x) => Math.min(2, sigd(x)); // 3 veljavna mesta, največ dve decimalki
      // zaokrožitev na s veljavnih mest (vmesni rezultat, kot ga zapiše učenec): 56483 → 56500
      const rsig = (x, s = 3) => {
        const p = 10 ** (Math.floor(Math.log10(Math.abs(x))) - s + 1);
        return roundHalfUp(x / p, 0) * p;
      };
      const nab = (q) => (q > 0 ? `+${tx(q)}` : tx(q));
      const zn = (q) => (q > 0 ? "pozitiven" : "negativen");
      const par = (v, d = null) => (v < 0 ? `(${tx(v, d)})` : tx(v, d));
      const nAs = (v) => qty(nab(v), "nAs");
      const UE_K = { unitAlternatives: ["kV/m", "kN/C"] };
      const UE_V = { unitAlternatives: ["N/As", "N/C"] };
      const UE_kV = { unitAlternatives: ["kN/As", "kN/C"] };
      const UQ = { unitAlternatives: ["nC"] };
      const FE = "E_i = \\frac{e_i}{4\\pi\\varepsilon_0 r_i^2}";
      const KVAD = "Razdaljo v formuli kvadriraj: polje točkastega naboja pada s kvadratom razdalje.";
      const CM2 = "Ploščino pretvori v kvadratne metre: 1 cm² = 0,0001 m².";
      const MM = "Razmik pretvori v metre: 1 mm = 0,001 m.";
      // alsoAccept, če učenec vmesna rezultata zaokroži na 3 veljavna mesta in dobi drugo zaokroženo vrednost
      const alt = (exact, approx, d) => (Number.isFinite(approx) && roundHalfUp(approx, d) !== roundHalfUp(exact, d) ? { alsoAccept: [roundHalfUp(approx, d)] } : {});
      // tipična napaka, ki se zaokroži v vrednost iz alsoAccept, bi bila sprejeta: izpustimo jo
      const numX = (value, unit, d, mistakes, extra = {}) => num(value, unit, d, mistakes.filter((m) => !m || !(extra.alsoAccept || []).includes(roundHalfUp(m.value, d))), extra);
      const vpis = (u, d) => `Rezultat zapiši v ${u} in zaokroži ${dw(d)}.`;
      // decimalke vmesnih vrednosti v rešitvi: vsaj dec(x), a toliko, da račun z zapisanimi vmesnimi vrednostmi da zapisani rezultat
      const prikaz = (parts, f, total, dT) => {
        for (let k = 0; k < 6; k++) {
          const ds = parts.map((c) => dec(c) + k);
          if (Math.abs(roundHalfUp(f(parts.map((c, i) => roundHalfUp(c, ds[i]))), dT) - roundHalfUp(total, dT)) < 1e-9) return ds;
        }
        return parts.map((c) => dec(c) + 6);
      };
      const pick = level === 1 ? ["os", "os", "plosca", "plosca", "pojmi"] : level === 2 ? ["os", "os", "pravi", "plosca", "dve", "dve", "pojmi"] : ["os", "trikotnik", "trikotnik", "pravi", "plosca", "dve", "dve", "pojmi"];
      const kind = r.pick(pick);

      // (1) dva naboja na premici, točka P na zveznici (med nabojema ali zunaj)
      if (kind === "os") {
        const lega = level === 1 ? "med" : r.pick(level === 2 ? ["med", "zunaj"] : ["med", "zunaj", "zunaj"]);
        let s = null;
        for (let i = 0; i < 200 && !s; i++) {
          const d = r.int(3, 10) * 2;
          const q1 = r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
          const q2 = r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
          let xp;
          let opisP;
          if (lega === "med") {
            const sredina = r.next() < 0.5;
            xp = sredina ? d / 2 : r.int(2, d - 2);
            opisP = sredina ? "na sredini daljice AB" : `na daljici AB, $${xp}\\ \\mathrm{cm}$ desno od A`;
            if (!sredina && xp === d / 2) opisP = "na sredini daljice AB";
          } else {
            const b = r.int(2, 10);
            const desno = r.next() < 0.5;
            xp = desno ? d + b : -b;
            opisP = desno ? `na podaljšku zveznice, $${b}\\ \\mathrm{cm}$ desno od B` : `na podaljšku zveznice, $${b}\\ \\mathrm{cm}$ levo od A`;
          }
          const r1 = Math.abs(xp);
          const r2 = Math.abs(xp - d);
          // prispevka v kN/As s predznakom (os x v desno)
          const c1 = (KC * q1 * 1e-9 * Math.sign(xp)) / (r1 / 100) ** 2 / 1000;
          const c2 = (KC * q2 * 1e-9 * Math.sign(xp - d)) / (r2 / 100) ** 2 / 1000;
          const Ex = c1 + c2;
          const [lo, hi] = [Math.min(Math.abs(c1), Math.abs(c2)), Math.max(Math.abs(c1), Math.abs(c2))];
          if (Math.abs(Ex) < 1 || Math.abs(Ex) < 0.2 * hi || lo < 0.1 * hi) continue; // oba prispevka štejeta, vsota ni skoraj nič
          s = { d, q1, q2, xp, opisP, r1, r2, c1, c2, Ex };
        }
        if (!s) s = { d: 10, q1: 4, q2: -4, xp: 5, opisP: "na sredini daljice AB", r1: 5, r2: 5, c1: 14.4, c2: 14.4, Ex: 28.8 };
        const { d, q1, q2, xp, opisP, r1, r2, c1, c2, Ex } = s;
        const E = Math.abs(Ex);
        const dE = dec(E);
        const smer = (c) => (c > 0 ? "v desno" : "v levo");
        const istaSmer = Math.sign(c1) === Math.sign(c2);
        const given = [dat("e_1", nab(q1), "nAs"), dat("e_2", nab(q2), "nAs"), dat("\\overline{AB}", d, "cm"), ...(lega === "med" && xp !== d / 2 ? [dat("\\overline{AP}", xp, "cm")] : []), ...(lega === "zunaj" ? [dat(xp > d ? "\\overline{BP}" : "\\overline{AP}", xp > d ? xp - d : -xp, "cm")] : []), cK];
        const uvod = `Naboj $e_1 = ${nAs(q1)}$ je v točki A, naboj $e_2 = ${nAs(q2)}$ pa v točki B, $${d}\\ \\mathrm{cm}$ desno od A. Točka P leži ${opisP}.`;
        const E1 = Math.abs(c1);
        const E2 = Math.abs(c2);
        const [d1, d2] = prikaz([c1, c2], ([a, b]) => Math.abs(a + b), E, dE);
        const korakE = (i, q, rr, Ei, c, di) => `$E_${i} = 9{,}0 \\cdot 10^9 \\cdot \\frac{${tx(Math.abs(q))} \\cdot 10^{-9}}{${tx(rr / 100)}^2}\\ \\mathrm{N/As} ${res(Ei, di, "kN/As")}$; naboj $e_${i}$ je ${zn(q)}, zato $E_${i}$ kaže ${q > 0 ? "stran od njega" : "proti njemu"}, ${smer(c)}.`;
        const koraki = [
          `Razdalji do P: $r_1 = ${qty(tx(r1 / 100), "m")}$, $r_2 = ${qty(tx(r2 / 100), "m")}$.`,
          korakE(1, q1, r1, E1, c1, d1),
          korakE(2, q2, r2, E2, c2, d2),
          `Os $x$ v desno, prispevka seštejemo s predznakoma: $E_x = ${tx(c1, d1)} + ${par(c2, d2)} ${res(Ex, dE, "kN/As")}$.`,
        ];
        const smerTxt = Ex > 0 ? "V desno (v smeri od A proti B)." : "V levo (v smeri od B proti A).";
        if (level >= 2 && r.next() < 0.35) {
          const nasprotna = Ex > 0 ? "V levo (v smeri od B proti A)." : "V desno (v smeri od A proti B).";
          const [dom, oth, Ed, Eo] = E1 > E2 ? [1, 2, E1, E2] : [2, 1, E2, E1];
          const zakajNasp = istaSmer
            ? `Oba prispevka v P kažeta ${smer(Ex)}: polje pozitivnega naboja kaže stran od njega, polje negativnega proti njemu.`
            : `Prispevka sta nasprotna in prevlada večji, E${dom === 1 ? "₁" : "₂"} ≈ ${plain(Ed, dec(Ed))} kN/As proti E${oth === 1 ? "₁" : "₂"} ≈ ${plain(Eo, dec(Eo))} kN/As; ta kaže ${smer(Ex)}.`;
          return T(
            `${uvod} Kam kaže jakost električnega polja v P?`,
            choice(r, smerTxt, [
              [nasprotna, zakajNasp],
              ["Polje v P je nič.", istaSmer ? "Prispevka se ne izničita, ker kažeta v isto smer." : "Prispevka sta nasprotna, a nista enako velika, zato se ne izničita."],
              ["Pravokotno na zveznico AB.", "Točka P leži na zveznici, zato oba prispevka ležita na tej premici; tudi njuna vsota je vzdolž zveznice."],
            ]),
            "Za vsak naboj posebej določi smer njegovega polja v P (stran od pozitivnega, proti negativnemu naboju) in primerjaj velikosti prispevkov.",
            given,
            ["\\text{smer } \\vec{E}"],
            [FE, "E_x = E_{1x} + E_{2x}"],
            [...koraki, `Pravilno: ${smerTxt}`],
          );
        }
        const narobeVsota = istaSmer ? M(Math.abs(E1 - E2), "Prispevka v P kažeta v isto smer, zato ju seštej. Smer vsakega določi s skico (stran od pozitivnega, proti negativnemu naboju), ne s predznakom naboja v formuli.") : M(E1 + E2, "Prispevka v P kažeta v nasprotni smeri, zato ju odštej, ne seštej.");
        const nek = (rr) => (KC * 1e-9) / (rr / 100) / 1000;
        const bk = (a, b) => Math.abs(Math.sign(c1) * a + Math.sign(c2) * b);
        const napake = [narobeVsota, M(bk(nek(r1) * Math.abs(q1), nek(r2) * Math.abs(q2)), KVAD)];
        if (lega === "zunaj") {
          const blizu = Math.min(r1, r2);
          const dalec = (rr) => (rr === blizu ? rr : d); // do oddaljenega naboja vzame le AB
          napake.push(M(bk((KC * Math.abs(q1) * 1e-9) / (dalec(r1) / 100) ** 2 / 1000, (KC * Math.abs(q2) * 1e-9) / (dalec(r2) / 100) ** 2 / 1000), "Do bolj oddaljenega naboja je razdalja vsota razdalje AB in razdalje od bližjega naboja do P, ne samo AB."));
        } else if (r1 !== r2) {
          napake.push(M(bk((KC * Math.abs(q1) * 1e-9) / (r1 / 100) ** 2 / 1000, (KC * Math.abs(q2) * 1e-9) / (r1 / 100) ** 2 / 1000), "Naboja sta od P različno oddaljena: do A je razdalja AP, do B pa AB − AP."));
        }
        return T(
          `${uvod} Kolikšna je jakost električnega polja v P? ${vpis("kN/As", dE)}`,
          numX(E, "kN/As", dE, napake.filter((m) => m.value > 1e-9), { ...UE_K, ...alt(E, Math.abs(Math.sign(c1) * rsig(E1) + Math.sign(c2) * rsig(E2)), dE) }),
          "Izračunaj prispevek vsakega naboja posebej, nato na skici določi, kam v P kaže vsak od njiju, in ju seštej s predznakoma.",
          given,
          ["E"],
          [FE, "E_x = E_{1x} + E_{2x}"],
          [...koraki, `Jakost polja v P je $E ${res(E, dE, "kN/As")}$, ${smer(Ex)}${istaSmer ? "" : `, v smeri večjega prispevka`}.`],
        );
      }

      // (2a) pravokotni trikotnik: naboja v A in B, točka C pri pravem kotu
      if (kind === "pravi") {
        let s = null;
        for (let i = 0; i < 200 && !s; i++) {
          const a = r.int(2, 12);
          const b = r.int(2, 12);
          if (a === b) continue;
          const q1 = r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
          const q2 = r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
          const E1 = (KC * Math.abs(q1) * 1e-9) / (a / 100) ** 2 / 1000;
          const E2 = (KC * Math.abs(q2) * 1e-9) / (b / 100) ** 2 / 1000;
          if (Math.hypot(E1, E2) < 1 || Math.min(E1, E2) < 0.15 * Math.max(E1, E2)) continue;
          s = { a, b, q1, q2, E1, E2 };
        }
        if (!s) s = { a: 4, b: 6, q1: 4, q2: -6, E1: 22.5, E2: 15 };
        const { a, b, q1, q2, E1, E2 } = s;
        const E = Math.hypot(E1, E2);
        const dE = dec(E);
        const [d1, d2] = prikaz([E1, E2], ([x, y]) => Math.hypot(x, y), E, dE);
        return T(
          `V oglišču A pravokotnega trikotnika ABC s pravim kotom pri C je naboj $e_1 = ${nAs(q1)}$, v oglišču B pa naboj $e_2 = ${nAs(q2)}$. Kateti merita $\\overline{AC} = ${a}\\ \\mathrm{cm}$ in $\\overline{BC} = ${b}\\ \\mathrm{cm}$. Kolikšna je jakost električnega polja v oglišču C? ${vpis("kN/As", dE)}`,
          numX(E, "kN/As", dE, [M(E1 + E2, "Prispevka sta pravokotna drug na drugega, zato velikosti vsote ne dobiš z navadnim seštevanjem, ampak po Pitagorovem izreku."), M(Math.abs(E1 - E2), "Odštevanje velja le za nasprotna prispevka na isti premici; ta prispevka sta pravokotna."), M(Math.hypot((KC * Math.abs(q1) * 1e-9) / (a / 100) / 1000, (KC * Math.abs(q2) * 1e-9) / (b / 100) / 1000), KVAD)], { ...UE_K, ...alt(E, Math.hypot(rsig(E1), rsig(E2)), dE) }),
          "Izračunaj prispevek vsakega naboja v C. Premisli, kakšen kot oklepata, preden ju sešteješ.",
          [dat("e_1", nab(q1), "nAs"), dat("e_2", nab(q2), "nAs"), dat("\\overline{AC}", a, "cm"), dat("\\overline{BC}", b, "cm"), cK],
          ["E"],
          [FE, "E = \\sqrt{E_x^2 + E_y^2}"],
          [
            `$E_1 = 9{,}0 \\cdot 10^9 \\cdot \\frac{${tx(Math.abs(q1))} \\cdot 10^{-9}}{${tx(a / 100)}^2}\\ \\mathrm{N/As} ${res(E1, d1, "kN/As")}$, vzdolž CA ${q1 > 0 ? "stran od A" : "proti A"}.`,
            `$E_2 = 9{,}0 \\cdot 10^9 \\cdot \\frac{${tx(Math.abs(q2))} \\cdot 10^{-9}}{${tx(b / 100)}^2}\\ \\mathrm{N/As} ${res(E2, d2, "kN/As")}$, vzdolž CB ${q2 > 0 ? "stran od B" : "proti B"}.`,
            "Kateti sta pravokotni, zato sta prispevka komponenti vsote v smereh CA in CB.",
            `$E = \\sqrt{E_1^2 + E_2^2} = \\sqrt{${tx(E1, d1)}^2 + ${tx(E2, d2)}^2}\\ \\mathrm{kN/As} ${res(E, dE, "kN/As")}$`,
          ],
        );
      }

      // (2b) točka P nad sredino daljice AB, geometrija 3-4-5
      if (kind === "trikotnik") {
        const k = r.pick([1, 1.5, 2, 2.5, 3]);
        const [p, h0] = r.pick([[3, 4], [4, 3]]);
        const a = p * k; // pol razdalje AB v cm
        const h = h0 * k;
        const rr = 5 * k;
        const enaka = r.next() < 0.45;
        const q1 = r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
        const q2 = enaka ? Math.abs(q1) * (r.next() < 0.5 ? 1 : -1) : r.int(1, 12) * (r.next() < 0.5 ? 1 : -1);
        const E1 = (KC * Math.abs(q1) * 1e-9) / (rr / 100) ** 2 / 1000;
        const E2 = (KC * Math.abs(q2) * 1e-9) / (rr / 100) ** 2 / 1000;
        const cx = a / rr;
        const cy = h / rr;
        // A(−a, 0), B(a, 0), P(0, h): vektor od A do P (a, h), od B do P (−a, h)
        const E1x = Math.sign(q1) * E1 * cx;
        const E1y = Math.sign(q1) * E1 * cy;
        const E2x = -Math.sign(q2) * E2 * cx;
        const E2y = Math.sign(q2) * E2 * cy;
        const Ex = E1x + E2x;
        const Ey = E1y + E2y;
        const E = Math.hypot(Ex, Ey);
        const dE = dec(E);
        const AB = 2 * a;
        const given = [dat("e_1", nab(q1), "nAs"), dat("e_2", nab(q2), "nAs"), dat("\\overline{AB}", tx(AB), "cm"), dat("h", tx(h), "cm"), cK];
        const uvod = `Naboj $e_1 = ${nAs(q1)}$ je v točki A, naboj $e_2 = ${nAs(q2)}$ v točki B, $${qty(tx(AB), "cm")}$ desno od A. Točka P leži $${qty(tx(h), "cm")}$ nad sredino daljice AB.`;
        const f2 = (x) => tx(x, 2);
        const e = dodatnaMesta((i) => [[Ex, Ey], [E1x + E2x, E1y + E2y]].map((_, j) => { const z = (x) => roundHalfUp(x, dec(x) + i); return j ? Math.hypot(z(E1x) + z(E2x), z(E1y) + z(E2y)) : Math.hypot(z(Ex), z(Ey)); }), E, dE); // da držita še seštevanje in zadnji koren
        const koraki = [
          `Izhodišče v sredini AB, os $x$ v desno, $y$ navzgor: A $(${tx(-a)}; 0)$, B $(${tx(a)}; 0)$, P $(0; ${tx(h)})$, v centimetrih.`,
          `$r = \\sqrt{${tx(a)}^2 + ${tx(h)}^2}\\ \\mathrm{cm} = ${qty(tx(rr), "cm")}$`,
          `$E_1 = 9{,}0 \\cdot 10^9 \\cdot \\frac{${tx(Math.abs(q1))} \\cdot 10^{-9}}{${tx(rr / 100)}^2}\\ \\mathrm{N/As} ${res(E1, dec(E1), "kN/As")}$, $E_2 ${res(E2, dec(E2), "kN/As")}$`,
          `Deleža smeri sta $${tx(a)}/${tx(rr)} = ${f2(cx)}$ vodoravno in $${tx(h)}/${tx(rr)} = ${f2(cy)}$ navpično. $E_1$ kaže ${q1 > 0 ? "stran od A" : "proti A"}: $E_{1x} ${res(E1x, dec(E1x) + e, "kN/As")}$, $E_{1y} ${res(E1y, dec(E1y) + e, "kN/As")}$.`,
          `$E_2$ kaže ${q2 > 0 ? "stran od B" : "proti B"}: $E_{2x} ${res(E2x, dec(E2x) + e, "kN/As")}$, $E_{2y} ${res(E2y, dec(E2y) + e, "kN/As")}$.`,
          `$E_x = E_{1x} + E_{2x} ${Math.abs(Ex) < 1e-9 ? "= 0" : res(Ex, dec(Ex) + e, "kN/As")}$, $E_y = E_{1y} + E_{2y} ${Math.abs(Ey) < 1e-9 ? "= 0" : res(Ey, dec(Ey) + e, "kN/As")}$`,
        ];
        const H_AB = "Vzporedno z AB, v smeri od A proti B.";
        const H_BA = "Vzporedno z AB, v smeri od B proti A.";
        const V_OUT = "Pravokotno na AB, stran od daljice AB.";
        const V_IN = "Pravokotno na AB, proti daljici AB.";
        if (enaka && r.next() < 0.4) {
          let ok;
          let wrong;
          if (q1 * q2 < 0) {
            const [pos, neg] = q1 > 0 ? ["A", "B"] : ["B", "A"];
            ok = q1 > 0 ? H_AB : H_BA;
            const navp = "Naboja sta nasprotna, zato ena navpična komponenta kaže stran od AB, druga proti AB; enako veliki sta, zato se izničita.";
            wrong = [[q1 > 0 ? H_BA : H_AB, `Polje kaže stran od pozitivnega naboja in proti negativnemu, zato vodoravni komponenti obeh prispevkov kažeta od ${pos} proti ${neg}.`], [V_OUT, navp], [V_IN, navp]];
          } else {
            ok = q1 > 0 ? V_OUT : V_IN;
            const vod = "Vodoravni komponenti prispevkov sta enako veliki in nasprotni, zato se izničita.";
            wrong = [[H_AB, vod], [H_BA, vod], [q1 > 0 ? V_IN : V_OUT, q1 > 0 ? "Polje pozitivnih nabojev kaže stran od njiju, zato navpični komponenti kažeta stran od AB." : "Polje negativnih nabojev kaže proti njima, zato navpični komponenti kažeta proti AB."]];
          }
          return T(
            `${uvod} Kam kaže jakost električnega polja v P?`,
            choice(r, ok, wrong),
            "Nariši oba prispevka v P (stran od pozitivnega, proti negativnemu naboju) in ju razstavi na vodoravno in navpično komponento.",
            given,
            ["\\text{smer } \\vec{E}"],
            [FE, "E = \\sqrt{E_x^2 + E_y^2}"],
            [...koraki, `Pravilno: ${ok}`],
          );
        }
        const ra = a / 100;
        const Ea = (q) => (KC * Math.abs(q) * 1e-9) / ra ** 2 / 1000;
        const Exa = Math.sign(q1) * Ea(q1) * cx - Math.sign(q2) * Ea(q2) * cx;
        const Eya = Math.sign(q1) * Ea(q1) * cy + Math.sign(q2) * Ea(q2) * cy;
        const smerOpis = Math.abs(Ey) < 1e-9 ? `, vzporedno z AB, ${Ex > 0 ? "od A proti B" : "od B proti A"}` : Math.abs(Ex) < 1e-9 ? `, pravokotno na AB, ${Ey > 0 ? "stran od daljice AB" : "proti daljici AB"}` : "";
        const altE = Math.hypot(Math.sign(q1) * rsig(E1) * cx - Math.sign(q2) * rsig(E2) * cx, Math.sign(q1) * rsig(E1) * cy + Math.sign(q2) * rsig(E2) * cy);
        return T(
          `${uvod} Kolikšna je jakost električnega polja v P? ${vpis("kN/As", dE)}`,
          numX(E, "kN/As", dE, [M(E1 + E2, "Prispevka nista vzporedna: razstavi ju na komponenti x in y, ju posebej seštej in šele nato izračunaj velikost."), M(Math.hypot(Exa, Eya), "Razdalja od naboja do P je hipotenuza pravokotnega trikotnika s katetama AB/2 in h, ne polovica AB."), Math.abs(Ex) > 1e-9 && Math.abs(Ey) > 1e-9 ? M(Math.abs(Ex), "Upoštevaj obe komponenti vsote: velikost je koren vsote kvadratov komponent x in y.") : null], { ...UE_K, ...alt(E, altE, dE) }),
          "Postavi koordinatni sistem s središčem v sredini AB. Za vsak naboj izračunaj razdaljo do P in velikost prispevka, nato prispevka razstavi na komponenti.",
          given,
          ["E"],
          ["r = \\sqrt{(\\overline{AB}/2)^2 + h^2}", FE, "E = \\sqrt{E_x^2 + E_y^2}"],
          [...koraki, `$E = \\sqrt{E_x^2 + E_y^2} ${res(E, dE, "kN/As")}$${smerOpis}.`],
        );
      }

      // (3) ena velika enakomerno nabita plošča
      if (kind === "plosca") {
        // AUDIT-230: račun velja za neskončno ploščo, zato besedilo približek pove (pri končni foliji in točki x pred njo je točna vrednost nekaj odstotkov nižja)
        const prib = "Uporabi približek neskončne enakomerno nabite plošče; zanemari robne učinke.";
        const folija = r.next() < 0.4;
        let S; // m²
        let uvodS;
        let gS;
        let korS = [];
        let stranMin; // m, krajša stranica (pri plošči stranica kvadrata z isto ploščino)
        if (folija) {
          const fa = r.dec(0.5, 2.5, 1);
          const fb = r.dec(0.5, 2.0, 1);
          S = fa * fb;
          stranMin = Math.min(fa, fb);
          uvodS = r.pick([`Plast plastične folije velikosti $${qty(tx(fa, 1), "m")} \\times ${qty(tx(fb, 1), "m")}$`, `Velik list folije za prekrivanje pohištva velikosti $${qty(tx(fa, 1), "m")} \\times ${qty(tx(fb, 1), "m")}$`]);
          gS = [dat("a", tx(fa, 1), "m"), dat("b", tx(fb, 1), "m")];
          korS = [`$S = ${tx(fa, 1)} \\cdot ${tx(fb, 1)}\\ \\mathrm{m^2} = ${qty(tx(S), "m^2")}$`];
        } else {
          const Scm = r.int(8, 50) * 50; // od 20 cm × 20 cm naprej
          S = Scm / 1e4;
          stranMin = Math.sqrt(S);
          uvodS = r.pick([`Tanka kovinska plošča s ploščino $${Scm}\\ \\mathrm{cm^2}$`, `Velika ravna plošča s ploščino $${Scm}\\ \\mathrm{cm^2}$`]);
          gS = [dat("S", Scm, "cm^2")];
          korS = [`$S = ${Scm}\\ \\mathrm{cm^2} = ${qty(tx(S), "m^2")}$`];
        }
        const ScmV = S * 1e4; // za napako »ploščina v cm²«
        if (level >= 2 && r.next() < 0.4) {
          // naboj iz izmerjene jakosti
          const Ev = r.int(5, 90) * 100;
          const q = 2 * EPS0 * S * Ev * 1e9; // nAs
          const dq = dec(q);
          return T(
            `${uvodS} ima enakomerno razporejen naboj. Blizu sredine ${folija ? "folije" : "plošče"} izmerimo jakost električnega polja $${Ev}\\ \\mathrm{V/m}$. ${prib} Kolikšen je naboj ${folija ? "folije" : "plošče"}? ${vpis("nAs", dq)}`,
            numX(q, "nAs", dq, [M(q / 2, "Ena plošča pošilja silnice na obe strani, zato je naboj e = 2 ε₀ S E, ne ε₀ S E."), folija ? null : M(q * 1e4, CM2), M(q / 4, "Pri izražanju naboja faktor 2 iz imenovalca preide v števec: e = 2 ε₀ S E, ne ε₀ S E/2.")], UQ),
            "Iz formule za jakost polja ene razsežne plošče izrazi naboj. Ploščino zapiši v m².",
            [...gS, dat("E", Ev, "V/m"), cE],
            ["e"],
            ["E = \\frac{e}{2\\varepsilon_0 S}"],
            [...korS, `$e = 2 \\varepsilon_0 S E = 2 \\cdot 8{,}85 \\cdot 10^{-12} \\cdot ${tx(S)} \\cdot ${Ev}\\ \\mathrm{As} ${res(q, dq, "nAs")}$`],
          );
        }
        const qn = folija ? r.dec(0.1, 1.5, 2) * 1000 : r.int(2, 40); // nAs
        const qGiven = folija ? qty(tx(qn / 1000, 2), "\\mathrm{\\mu As}") : qty(qn, "nAs");
        const gQ = folija ? dat("e", tx(qn / 1000, 2), "\\mathrm{\\mu As}") : dat("e", qn, "nAs");
        const Ev = (qn * 1e-9) / (2 * EPS0 * S);
        const kV = Ev >= 1e4;
        const u = kV ? "kV/m" : "V/m";
        const v = kV ? Ev / 1000 : Ev;
        const dv = dec(v);
        // razdalja v mm, največ 2,5 % krajše stranice: tam se polje končne plošče od e/(2ε₀S) razlikuje le za nekaj odstotkov;
        // ker ocenjevalnik sprejme le e/(2ε₀S), besedilo zahteva približek neskončne plošče (AUDIT-230)
        const x = r.next() < 0.5 ? r.int(2, Math.max(3, Math.floor(25 * stranMin))) : null;
        const tocka = x ? `v točki $${x}\\ \\mathrm{mm}$ pred sredino ${folija ? "folije" : "plošče"}` : `blizu sredine ${folija ? "folije" : "plošče"}`;
        const fk = kV ? 1000 : 1;
        return T(
          `${uvodS} ima enakomerno razporejen naboj $${qGiven}$. ${prib} Kolikšna je jakost električnega polja ${tocka}? ${vpis(u, dv)}`,
          numX(v, u, dv, [M(2 * v, "To je polje med ploščama kondenzatorja. Ena plošča pošilja silnice na obe strani, zato deli še z 2."), folija ? null : M((qn * 1e-9) / (2 * EPS0 * ScmV) / fk, CM2), x ? M((KC * qn * 1e-9) / (x / 1000) ** 2 / fk, "V približku neskončne plošče polje ni odvisno od razdalje, ker so silnice vzporedne; formula za točkasti naboj tu ne velja.") : null], kV ? UE_kV : UE_V),
          "V približku neskončne plošče je polje homogeno; ena plošča pošilja silnice na obe strani. Naboj zapiši v As, ploščino v m².",
          [...gS, gQ, ...(x ? [dat("x", x, "mm")] : []), cE],
          ["E"],
          ["E = \\frac{e}{2\\varepsilon_0 S}"],
          [
            ...korS,
            `$E = \\frac{e}{2 \\varepsilon_0 S} = \\frac{${sci(qn * 1e-9, 2)}}{2 \\cdot 8{,}85 \\cdot 10^{-12} \\cdot ${tx(S)}}\\ \\mathrm{V/m} ${res(v, dv, u)}$`,
            ...(x ? ["V približku neskončne plošče razdalja v formuli ne nastopa: blizu sredine velike plošče je polje skoraj homogeno."] : []),
          ],
        );
      }

      // (4) dve nasprotno nabiti vzporedni plošči
      if (kind === "dve") {
        const Scm = r.int(10, 90) * 10;
        const S = Scm / 1e4;
        const dmm = r.int(2, 15);
        const ask = r.pick(level === 2 ? ["E", "U", "U", "zunaj"] : ["U", "e", "e", "zunaj"]);
        const uvod = (z) => `Vzporedni kovinski plošči s ploščino $${Scm}\\ \\mathrm{cm^2}$${z}`;
        const prib = "Uporabi približek dveh neskončnih enakomerno nabitih plošč; zanemari robne učinke."; // AUDIT-230
        if (ask === "e") {
          const U = r.int(5, 200) * 10;
          const q = (EPS0 * S * U) / (dmm / 1000) * 1e9;
          const dq = dec(q);
          const Eu = U / (dmm / 1000);
          const [dEu] = prikaz([Eu], ([x]) => EPS0 * S * x * 1e9, q, dq);
          return T(
            `${uvod(` sta $${dmm}\\ \\mathrm{mm}$ narazen, med njima je zrak.`)} Napetost med njima je $${U}\\ \\mathrm{V}$. ${prib} Kolikšen naboj je na pozitivni plošči? ${vpis("nAs", dq)}`,
            numX(q, "nAs", dq, [M(2 * q, "Formula z 2 v imenovalcu velja za eno samo ploščo. Med ploščama se polji obeh plošč seštejeta: E = e/(ε₀S)."), M(q / 1000, MM), M(q * 1e4, CM2)], { ...UQ, ...alt(q, EPS0 * S * rsig(U / (dmm / 1000)) * 1e9, dq) }),
            "Polje med ploščama je v približku neskončnih plošč homogeno. Iz napetosti in razmika izračunaj njegovo jakost, nato naboj.",
            [dat("S", Scm, "cm^2"), dat("d", dmm, "mm"), dat("U", U, "V"), cE],
            ["e"],
            ["U = E d", "E = \\frac{e}{\\varepsilon_0 S}"],
            [`$E = \\frac{U}{d} = \\frac{${U}}{${tx(dmm / 1000)}}\\ \\mathrm{V/m} ${res(Eu, dEu, "V/m")}$`, `$e = \\varepsilon_0 S E = 8{,}85 \\cdot 10^{-12} \\cdot ${tx(S)} \\cdot ${tx(Eu, dEu)}\\ \\mathrm{As} ${res(q, dq, "nAs")}$`],
          );
        }
        const qn = r.int(2, 30);
        const Ev = (qn * 1e-9) / (EPS0 * S);
        const Ek = Ev / 1000;
        const gi = [dat("S", Scm, "cm^2"), dat("e", qn, "nAs")];
        const naboja = `$+${qn}\\ \\mathrm{nAs}$ in $-${qn}\\ \\mathrm{nAs}$`;
        const korE = (dd = dec(Ek)) => `$E = \\frac{e}{\\varepsilon_0 S} = \\frac{${qn} \\cdot 10^{-9}}{8{,}85 \\cdot 10^{-12} \\cdot ${tx(S)}}\\ \\mathrm{V/m} ${res(Ek, dd, "kV/m")}$`;
        if (ask === "zunaj") {
          const E1 = Ek / 2;
          return T(
            `${uvod(` imata naboja ${naboja} in sta postavljeni blizu skupaj.`)} ${prib} Kolikšna je jakost električnega polja zunaj plošč, blizu sredine ene od njiju?`,
            choice(r, "Nič.", [
              [`Približno ${plain(E1, dec(E1))} kV/m, kot ob eni sami plošči.`, "Ena plošča res da tolikšno polje, a zunaj kaže polje druge plošče v nasprotno smer in ga izniči."],
              [`Približno ${plain(Ek, dec(Ek))} kV/m, enako kot med ploščama.`, "Prispevka plošč kažeta v isto smer le med ploščama; zunaj sta nasprotna in se izničita."],
              ["Ni nič, ampak pada s kvadratom razdalje od plošč.", "V približku neskončnih plošč je polje vsake plošče homogeno in z razdaljo ne slabi, zato se zunaj prispevka izničita na vsaki razdalji."],
            ]),
            "Nariši polje vsake plošče posebej: pozitivna ga pošilja stran od sebe na obe strani, negativna proti sebi z obeh strani.",
            [...gi, cE],
            ["E_{\\text{zunaj}}"],
            ["E_1 = \\frac{e}{2\\varepsilon_0 S}"],
            [`Ena plošča da $E_1 = \\frac{e}{2\\varepsilon_0 S} ${res(E1, dec(E1), "kV/m")}$ na obeh straneh.`, "Med ploščama kažeta prispevka v isto smer in se seštejeta, zunaj sta nasprotna in se izničita.", "Pravilno: Nič."],
          );
        }
        if (ask === "E") {
          const dE = dec(Ek);
          return T(
            `${uvod(` sta blizu skupaj in imata naboja ${naboja}.`)} ${prib} Kolikšna je jakost električnega polja med ploščama? ${vpis("kV/m", dE)}`,
            numX(Ek, "kV/m", dE, [M(Ek / 2, "To je polje ene same plošče. Med ploščama kažeta polji obeh plošč v isto smer, zato se seštejeta."), M(Ek * 1e-4, CM2), M(2 * Ek, "Vsaka plošča ima naboj e; ne seštevaj nabojev obeh plošč, ampak polji.")], UE_kV),
            "Med ploščama se polji obeh plošč seštejeta. Ploščino zapiši v m², naboj v As.",
            [...gi, cE],
            ["E"],
            ["E = \\frac{e}{\\varepsilon_0 S}"],
            [`$S = ${Scm}\\ \\mathrm{cm^2} = ${qty(tx(S), "m^2")}$`, korE()],
          );
        }
        const U = Ev * (dmm / 1000);
        const dU = dec(U);
        const [dEk] = prikaz([Ek], ([x]) => x * dmm, U, dU); // E v kV/m, d v mm: U = E d v V
        return T(
          `${uvod(` sta $${dmm}\\ \\mathrm{mm}$ narazen in imata naboja ${naboja}.`)} ${prib} Kolikšna je napetost med ploščama? ${vpis("V", dU)}`,
          numX(U, "V", dU, [M(U / 2, "Med ploščama je jakost e/(ε₀S), ne polje ene same plošče; polje druge plošče kaže v isto smer."), M(U * 1000, MM), M(U * 1e-4, CM2)], alt(U, rsig(Ev) * (dmm / 1000), dU)),
          "Polje med ploščama je v približku neskončnih plošč homogeno. Najprej izračunaj njegovo jakost, nato napetost.",
          [...gi, dat("d", dmm, "mm"), cE],
          ["U"],
          ["E = \\frac{e}{\\varepsilon_0 S}", "U = E d"],
          [`$S = ${qty(tx(S), "m^2")}$, $d = ${qty(tx(dmm / 1000), "m")}$`, korE(dEk), `$U = E d = ${tx(roundHalfUp(Ek, dEk) * 1000, Math.max(0, dEk - 3))} \\cdot ${tx(dmm / 1000)}\\ \\mathrm{V} ${res(U, dU, "V")}$`],
        );
      }

      // (5) pojmi: prevodnik v ravnovesju, odvečni naboj, kletka, elektroskop, ekvipotencialne ploskve
      const Q = r.pick(level === 1 ? ["notranjost", "povrsina", "kletka", "influenca"] : level === 2 ? ["notranjost", "povrsina", "influenca", "ozemljitev", "silnice", "ekvi"] : ["ozemljitev", "ozemljitev", "ekvi", "silnice", "notranjost"]);
      const FS = ["\\vec{F} = e\\,\\vec{E}"];
      if (Q === "ekvi") {
        const U1 = r.int(2, 24) * 5;
        const q = r.int(2, 30);
        const sp = r.int(2, 15);
        return T(
          `Drobno kroglico z nabojem $${q}\\ \\mathrm{nAs}$ počasi premakneš po ekvipotencialni ploskvi, ki ima proti zemlji napetost $${U1}\\ \\mathrm{V}$, za $${sp}\\ \\mathrm{cm}$. Koliko dela pri tem opravi električno polje?`,
          choice(r, "Nič.", [
            [`${plain(q * U1)} nJ`, "Zmnožek naboja in napetosti proti zemlji bi bil delo pri premiku do zemlje; med dvema točkama iste ekvipotencialne ploskve je napetost nič."],
            [`${plain((q * U1 * sp) / 100)} nJ`, "Delo polja je naboj krat napetost med začetno in končno točko, ne krat dolžina poti; na ekvipotencialni ploskvi je ta napetost nič."],
            ["Brez jakosti polja ga ni mogoče izračunati.", "Jakost ni potrebna: med točkama iste ekvipotencialne ploskve je napetost nič, zato je delo nič."],
          ]),
          "Delo polja je odvisno le od napetosti med začetno in končno točko premika.",
          [dat("e", q, "nAs"), dat("U_1", U1, "V"), dat("s", sp, "cm")],
          ["A_e"],
          ["A_e = e U_{AB}"],
          ["Začetna in končna točka sta na isti ekvipotencialni ploskvi, zato je napetost med njima $U_{AB} = 0$.", "$A_e = e U_{AB} = 0$; sila polja je pravokotna na ploskev in na vsak premik po njej.", "Pravilno: Nič."],
        );
      }
      if (Q === "ozemljitev" || Q === "influenca") {
        const poz = r.next() < 0.5;
        const palica = poz ? "pozitivno" : "negativno";
        if (Q === "influenca") {
          const ok = "Ob palici se razmakneta, ker imata naboj istega predznaka kot palica; ko palico odmakneš, se sesedeta.";
          return T(
            `Gumbu nevtralnega elektroskopa približaš ${palica} nabito palico, ne da bi se ga dotaknila, nato palico spet odmakneš. Kaj se dogaja z lističema?`,
            choice(r, ok, [
              ["Ob palici se razmakneta in ostaneta razmaknjena tudi, ko palico odmakneš.", "S palice ne preide noben naboj; ko jo odmakneš, se elektroni vrnejo in elektroskop je spet nevtralen."],
              ["Ves čas ostaneta skupaj, ker se palica gumba ne dotakne.", "Palica s svojim poljem premakne proste elektrone v kovini (influenca), zato lističa dobita naboj istega predznaka in se odbijata."],
              ["Ob palici se razmakneta, ker imata naboj nasprotnega predznaka kot palica; ko palico odmakneš, se sesedeta.", poz ? "Pozitivna palica pritegne elektrone v gumb, zato lističema elektroni manjkajo in sta pozitivna kot palica." : "Negativna palica odrine elektrone iz gumba v lističa, zato sta negativna kot palica."],
            ]),
            "Palica s poljem premakne proste elektrone v kovini elektroskopa. Kam se premaknejo in ali kaj naboja preide nanj?",
            [`\\text{palica} = \\text{${poz ? "pozitivna" : "negativna"}}`],
            ["\\text{lističa}"],
            FS,
            [poz ? "Pozitivna palica pritegne proste elektrone v gumb, lističa ostaneta pozitivna in se odbijata." : "Negativna palica odrine proste elektrone iz gumba v lističa, ta sta negativna in se odbijata.", "Naboj ne preide, zato se po odmiku palice elektroni vrnejo in lističa se sesedeta.", `Pravilno: ${ok}`],
          );
        }
        const ok = poz ? "Negativen." : "Pozitiven.";
        return T(
          `Elektroskop nabiješ z influenco: gumbu približaš ${palica} nabito palico, s prstom se za hip dotakneš gumba, umakneš prst in šele nato odmakneš palico. Kakšen naboj ima elektroskop na koncu?`,
          choice(r, ok, [
            [poz ? "Pozitiven." : "Negativen.", `Naboj istega predznaka kot palica dobi elektroskop z dotikom palice. Pri ozemljitvi ob palici ${poz ? "iz tal pritečejo elektroni, ki jih palica privlači" : "v tla odtečejo elektroni, ki jih palica odbija"}, zato je naboj nasproten.`],
            ["Nevtralen, ker se ga palica ni dotaknila.", poz ? "Prek prsta so v elektroskop pritekli elektroni; ker prst umakneš pred palico, ostanejo na njem." : "Prek prsta so elektroni odtekli v tla; ker prst umakneš pred palico, se ne morejo vrniti."],
            ["Gumb ima naboj nasprotnega predznaka kot lističa.", "Ko palico odmakneš, se naboj razporedi po vsej kovini, zato imajo gumb in lističa naboj istega predznaka."],
          ]),
          "Premisli, v katero smer tečejo elektroni skozi prst, ko je palica ob gumbu, in zakaj je pomembno, da prst umakneš pred palico.",
          [`\\text{palica} = \\text{${poz ? "pozitivna" : "negativna"}}`],
          ["\\text{naboj elektroskopa}"],
          FS,
          [poz ? "Pozitivna palica privlači elektrone: ob dotiku s prstom pritečejo iz tal v elektroskop." : "Negativna palica odbija elektrone: ob dotiku s prstom odtečejo iz elektroskopa v tla.", "Prst umakneš pred palico, zato se naboj ne more več izravnati; po odmiku palice se razporedi tudi po lističih.", `Pravilno: ${ok} Elektroskop je nabit nasprotno od palice.`],
        );
      }
      const P = {
        notranjost: {
          q: r.pick(["Nevtralno kovinsko kroglo postaviš med plošči nabitega kondenzatorja in počakaš, da se naboji umirijo.", "Kovinski kvader na izolirnem stojalu približaš nabiti palici in počakaš, da se naboji umirijo.", "Kovinsko kroglo na izolirnem stojalu naelektriš in počakaš, da se naboj umiri."]) + " Kolikšna je jakost električnega polja v notranjosti kovine?",
          ok: "Nič.",
          w: [["Enaka kot zunaj kovine, ker kovina polja ne ovira.", "Prosti elektroni se v kovini premikajo, dokler nanje deluje sila; ustavijo se šele, ko je polje v kovini nič."], ["Manjša kot zunaj kovine, a ne nič, kot v izolatorju.", "Oslabitev, a ne na nič, velja za polariziran izolator; v prevodniku elektroni tečejo, dokler polje ni nič."], ["Največja je v sredini kovine.", "Če bi bilo v kovini kjerkoli polje, bi prosti elektroni še tekli; v ravnovesju je polje povsod v kovini nič."]],
          s: "Prosti elektroni se premikajo, dokler nanje deluje sila. V ravnovesju zato v notranjosti prevodnika velja $E = 0$.",
          g: "\\text{prevodnik} = \\text{v ravnovesju}",
          h: "Na proste elektrone v kovini deluje sila, dokler je v kovini polje.",
        },
        povrsina: {
          q: r.pick(["Kovinsko kroglo na izolirnem stojalu naelektriš z odvečnim nabojem.", "Votlo kovinsko kroglo na izolirnem stojalu naelektriš z odvečnim nabojem."]) + " Kje je odvečni naboj, ko se umiri?",
          ok: "Na zunanji površini krogle.",
          w: [["Enakomerno po vsej prostornini kovine.", "Istoimenski naboji se odbijajo in se razmaknejo, kolikor se le da; v prevodniku je to površina."], ["Zbran v središču krogle.", "Odbojne sile naboje razženejo narazen, ne skupaj; zberejo se na površini."], ["Ostane na mestu, kjer se je krogle dotaknila nabita palica.", "Tako se obnaša izolator; v kovini se naboj prosto premika in razporedi po površini."]],
          s: "Odvečni naboj se v prevodniku odbija sam s seboj in se razmakne, kolikor se le more: zbere se na površini, v kovini je polje nič.",
          g: "\\text{telo} = \\text{prevodnik}",
          h: "Istoimenski naboji se odbijajo, v kovini pa se lahko prosto premikajo.",
        },
        kletka: {
          q: "Med nevihto sediš v avtomobilu s kovinsko karoserijo. Zakaj te ta ščiti pred zunanjim električnim poljem?",
          ok: "Prosti elektroni v kovini se prerazporedijo tako, da je polje v notranjosti nič.",
          w: [["Gume avto izolirajo od tal.", "Ščiti kovinska lupina: v zaprti kovinski lupini je polje nič ne glede na to, ali se dotika tal."], ["Kovina ne prepušča električnih nabojev.", "Kovina je prevodnik in naboje dobro prevaja; ščiti prav zato, ker se elektroni v njej prosto premikajo."], ["Steklo oken polje popolnoma ustavi.", "Steklo je izolator; v njem se polje zaradi polarizacije le oslabi, ne izniči."]],
          s: "Kovinska karoserija deluje kot Faradayeva kletka: inducirani naboji na njej izničijo zunanje polje v notranjosti.",
          g: "\\text{lupina} = \\text{kovinska}",
          h: "Spomni se, kaj se zgodi s prostimi elektroni v kovini, ko je ta v zunanjem polju.",
        },
        silnice: {
          q: r.pick(["Kako so silnice električnega polja usmerjene glede na ekvipotencialne ploskve?", "Kako so silnice ob površini nabitega prevodnika v ravnovesju usmerjene glede na površino?"]),
          ok: "Povsod so pravokotne nanje.",
          w: [["Vzporedne so z njimi.", "Potem bi polje pri premiku naboja po ploskvi opravljalo delo, med točkami ekvipotencialne ploskve pa ni napetosti."], ["Z njimi oklepajo kot 45 stopinj.", "Vsaka komponenta polja vzdolž ploskve bi pri premiku po njej opravila delo; ker ga ne, take komponente ni."], ["Odvisno od predznaka naboja, ki ustvarja polje.", "Predznak obrne smer silnic, kot med silnico in ploskvijo pa ostane pravi."]],
          s: "Med točkami ekvipotencialne ploskve (tudi površine prevodnika v ravnovesju) ni napetosti, zato polje pri premiku po njej ne opravi dela; sila mora biti pravokotna na vsak tak premik.",
          g: "\\text{ploskev} = \\text{ekvipotencialna}",
          h: "Koliko dela opravi polje pri premiku naboja po ekvipotencialni ploskvi?",
        },
      }[Q];
      return T(P.q, choice(r, P.ok, P.w), P.h, [P.g], ["\\text{pravilna trditev}"], Q === "silnice" ? ["A_e = e U_{AB}"] : FS, [`Pravilno: ${P.ok}`, P.s]);
    },
  },
  {
    id: "dod-fiz-ss-prozni-trki",
    topics: ["FIZ-SS-1/prozni-trki-in-trki-v-ravnini"],
    gen(level, r) {
      const sigd = (x, s = 3) => (x === 0 ? 2 : Math.max(0, s - 1 - Math.floor(Math.log10(Math.abs(x)))));
      const dec = (x) => Math.min(2, sigd(x)); // 3 veljavna mesta, največ dve decimalki
      const sig3 = (x) => sigd(x); // vmesne gibalne količine: 3 veljavna mesta (0,036 ostane 0,036)
      const d2 = () => 2; // hitrosti na premici: dve decimalki
      // zaokrožitev na s veljavnih mest (vmesni rezultat, kot ga zapiše učenec): 0,1846 → 0,185
      const rsig = (x, s = 3) => {
        if (!x) return 0;
        const p = 10 ** (Math.floor(Math.log10(Math.abs(x))) - s + 1);
        return roundHalfUp(x / p, 0) * p;
      };
      const par = (v, d = null) => (v < 0 ? `(${tx(v, d)})` : tx(v, d));
      const UP = { unitAlternatives: ["kg m/s", "Ns", "kgm/s"] };
      // alsoAccept: vrednosti, ki jih učenec dobi, če vmesne rezultate zaokroži (3 veljavna mesta), a se zaokrožijo drugače
      const alt = (exact, approx, d) => {
        const ok = roundHalfUp(exact, d);
        const v = [...new Set([].concat(approx).filter(Number.isFinite).map((a) => roundHalfUp(a, d)))].filter((a) => Math.abs(a - ok) > 1e-9);
        return v.length ? { alsoAccept: v } : {};
      };
      // tipična napaka, ki se zaokroži v vrednost iz alsoAccept, bi bila sprejeta: izpustimo jo
      const numX = (value, unit, d, mistakes, extra = {}) => num(value, unit, d, mistakes.filter((m) => m && !(extra.alsoAccept || []).some((a) => Math.abs(roundHalfUp(m.value, d) - a) < 1e-9)), extra);
      const vpis = (u, d) => `Rezultat zapiši v ${u} in zaokroži ${dw(d)}.`;
      // decimalke vmesnih vrednosti v rešitvi: vsaj base(x), a toliko, da račun z zapisanimi vmesnimi vrednostmi da zapisani rezultat
      const prikaz = (parts, f, total, dT, base = dec) => {
        for (let k = 0; k < 6; k++) {
          const ds = parts.map((c) => base(c) + k);
          if (Math.abs(roundHalfUp(f(parts.map((c, i) => roundHalfUp(c, ds[i]))), dT) - roundHalfUp(total, dT)) < 1e-9) return ds;
        }
        return parts.map((c) => base(c) + 6);
      };
      // izbirni odgovor brez podvojenih možnosti
      const choiceU = (ok, wrong) => choice(r, ok, wrong.filter((w, i, arr) => w[0] !== ok && arr.findIndex((x) => x[0] === w[0]) === i));
      const IZREK = "\\vec F\\,\\Delta t = \\Delta\\vec p";
      const OHR = "m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'";
      const REL = "v_1 - v_2 = v_2' - v_1'";
      const pick = level === 1 ? ["odboj", "odboj", "prozni", "prozni", "ravnina", "pojmi"] : level === 2 ? ["odboj", "odboj", "prozni", "prozni", "ravnina", "ravnina", "pojmi"] : ["odboj", "prozni", "oba", "oba", "ravnina", "ravnina", "pojmi"];
      const kind = r.pick(pick);

      // (1) poševni odboj od stene ali tal: |Δp| = 2 m v⊥ pravokotno od podlage, povprečna sila F = Δp/Δt
      if (kind === "odboj") {
        const POD = {
          stena: { v: "v steno", na: "steno", z: "steno", rod: "stene", norm: "pravokotnico na steno", normRod: "pravokotnice na steno", od: "pravokotno od stene", proti: "pravokotno proti steni", vzp: "vzporedno s steno" },
          tla: { v: "na tla", na: "tla", z: "tlemi", rod: "tal", norm: "navpičnico", normRod: "navpičnice", od: "navpično navzgor, od tal", proti: "navpično navzdol, proti tlom", vzp: "vodoravno, vzporedno s tlemi" },
          ograda: { v: "v ogrado drsališča", na: "ogrado", z: "ogrado", rod: "ograde", norm: "pravokotnico na ogrado", normRod: "pravokotnice na ogrado", od: "pravokotno od ograde", proti: "pravokotno proti ogradi", vzp: "vzporedno z ogrado" },
          tabla: { v: "v tablo koša", na: "tablo", z: "tablo", rod: "table", norm: "pravokotnico na tablo", normRod: "pravokotnice na tablo", od: "pravokotno od table", proti: "pravokotno proti tabli", vzp: "vzporedno s tablo" },
          rob: { v: "v rob biljardne mize", na: "rob mize", z: "robom mize", rod: "roba mize", norm: "pravokotnico na rob mize", normRod: "pravokotnice na rob mize", od: "pravokotno od roba mize", proti: "pravokotno proti robu mize", vzp: "vzporedno z robom mize" },
        };
        const TEL = [
          { opis: "Teniška žogica", rod: "žogice", z: "žogico", g: 57, v: [15, 32], dt: [3, 6], pod: ["stena", "tla"] },
          { opis: "Žogica za squash", rod: "žogice", z: "žogico", g: 24, v: [12, 30], dt: [3, 5], pod: ["stena"] },
          { opis: "Nogometna žoga", rod: "žoge", z: "žogo", kg: 0.43, v: [8, 25], dt: [8, 12], pod: ["stena", "tla"] },
          { opis: "Košarkarska žoga", rod: "žoge", z: "žogo", kg: 0.62, v: [4, 10], dt: [10, 16], pod: ["tla", "tabla"] },
          { opis: "Odbojkarska žoga", rod: "žoge", z: "žogo", kg: 0.27, v: [8, 20], dt: [6, 12], pod: ["tla", "stena"] },
          { opis: "Hokejski plošček", rod: "ploščka", z: "ploščkom", g: 165, v: [10, 30], dt: [4, 9], pod: ["ograda"] },
          { opis: "Biljardna krogla", rod: "krogle", z: "kroglo", g: 170, v: [1, 4], dt: [3, 8], pod: ["rob"] },
        ];
        const B = r.pick(TEL);
        const pk = r.pick(B.pod);
        const P = POD[pk];
        const norm = level >= 2 && r.next() < 0.45; // kot glede na pravokotnico (navpičnico) namesto glede na podlago
        const a = norm ? r.pick([15, 20, 25, 30, 35, 40, 50, 55, 60]) : r.pick([20, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70]);
        const v = r.int(B.v[0], B.v[1]);
        const m = B.g ? B.g / 1000 : B.kg;
        const mTxt = B.g ? qty(B.g, "g") : qty(tx(B.kg), "kg");
        const trig = norm ? Math.cos(rad(a)) : Math.sin(rad(a));
        const trigN = norm ? Math.sin(rad(a)) : Math.cos(rad(a));
        const trigT = norm ? "\\cos" : "\\sin";
        const vp = v * trig;
        const dp = 2 * m * vp;
        const ask = r.pick(level === 1 ? ["dp", "dp", "F"] : level === 2 ? ["dp", "F", "F", "smer"] : ["F", "F", "dp", "smer"]);
        const uvod = `${B.opis} z maso $${mTxt}$ prileti ${P.v} s hitrostjo $${v}\\ \\mathrm{m/s}$ pod kotom $${deg(a)}$ glede na ${norm ? P.norm : P.na} in se odbije z enako veliko hitrostjo pod enakim kotom. Trenje zanemari${pk === "tla" ? ", prav tako težo med kratkim stikom" : ""}.`;
        const given = [B.g ? dat("m", B.g, "g") : dat("m", tx(B.kg), "kg"), dat("v", v, "m/s"), dat("\\alpha", deg(a))];
        const korM = B.g ? [`$m = ${qty(B.g, "g")} = ${qty(tx(m), "kg")}$`] : [];
        const korKomp = `Vzporedna komponenta hitrosti se ne spremeni, pravokotna se obrne. Kot je merjen od ${norm ? P.normRod : P.rod}, zato je pravokotna komponenta`;
        // Δp iz zapisane v⊥; če bi skladen račun zahteval predolgo v⊥, Δp računamo kar iz v in kota
        const korDp = (dv, ddp) => {
          const kratka = dv <= dec(vp) + 1;
          const dvz = kratka ? dv : dec(vp);
          const vstavi = kratka ? `2 \\cdot ${tx(m)} \\cdot ${tx(vp, dv)}` : `2 m v ${trigT}\\alpha = 2 \\cdot ${tx(m)} \\cdot ${v} \\cdot ${trigT} ${deg(a)}`;
          return [`${korKomp} $v_\\perp = v ${trigT}\\alpha = ${v} \\cdot ${trigT} ${deg(a)}\\ \\mathrm{m/s} ${res(vp, dvz, "m/s")}$.`, `$\\Delta p = 2 m v_\\perp = ${vstavi}\\ \\mathrm{N\\,s} ${res(dp, ddp, "N\\,s")}$, ${P.od}.`];
        };
        const FORM_DP = ["\\Delta\\vec p = m\\,\\vec v' - m\\,\\vec v", "\\Delta p = 2 m v_\\perp"];
        const zakajTrig = `Kot je merjen od ${norm ? P.normRod : P.rod}, zato je pravokotna komponenta v ${norm ? "cos α, ne v sin α" : "sin α, ne v cos α"}.`;
        if (ask === "smer") {
          const ddp = dec(dp);
          const [dv] = prikaz([vp], ([x]) => 2 * m * x, dp, ddp);
          const val = plain(dp, ddp);
          const ok = `${val} N s, ${P.od}.`;
          const wrong = [
            [`${val} N s, v smeri gibanja ${B.rod} pred odbojem.`, `Sprememba gibalne količine ima smer sunka sile, ne smer gibanja. Podlaga deluje le pravokotno nanjo, zato Δp kaže ${P.od}.`],
            [`${val} N s, ${P.proti}.`, "Proti podlagi je kazala pravokotna komponenta gibalne količine pred odbojem. Sprememba gre od p do p′, zato kaže stran od podlage."],
            [`${val} N s, ${P.vzp}.`, "Vzporedna komponenta hitrosti se pri odboju ne spremeni, zato v tej smeri ni spremembe gibalne količine."],
            ["0 N s, ker se velikost hitrosti ne spremeni.", "Velikost hitrosti ostane enaka, smer pa se spremeni; razlika vektorjev p′ − p zato ni nič."],
            [`${plain(2 * m * v, dec(2 * m * v))} N s, ${P.od}.`, "Obrne se le pravokotna komponenta hitrosti, vzporedna ostane enaka. V račun zato vstavi v⊥, ne cele hitrosti."],
          ]
          return T(
            `${uvod} Kolikšna je sprememba gibalne količine ${B.rod} in kam kaže?`,
            choiceU(ok, wrong),
            "Hitrost razstavi na komponento vzporedno s podlago in komponento pravokotno nanjo. Katera se pri odboju spremeni?",
            given,
            ["\\Delta\\vec p"],
            [IZREK, ...FORM_DP],
            [...korM, ...korDp(dv, ddp), `Pravilno: ${ok}`],
          );
        }
        const dt = r.int(B.dt[0], B.dt[1]);
        const napTrig = M(2 * m * v * trigN, zakajTrig);
        if (ask === "dp") {
          const ddp = dec(dp);
          const [dv] = prikaz([vp], ([x]) => 2 * m * x, dp, ddp);
          const napake = [
            M(m * vp, "Pravokotna komponenta gibalne količine se obrne: iz m v⊥ proti podlagi v m v⊥ od nje. Sprememba je zato 2 m v⊥."),
            M(2 * m * v, "Obrne se le pravokotna komponenta hitrosti, vzporedna ostane enaka. V račun zato vstavi v⊥, ne cele hitrosti."),
            napTrig,
            M(0, "Velikost hitrosti ostane enaka, smer pa se spremeni; razlika vektorjev p′ − p zato ni nič."),
            B.g ? M(dp * 1000, "Maso pretvori v kilograme: 1 g = 0,001 kg.") : null,
          ];
          return T(
            `${uvod} Kolikšna je sprememba gibalne količine ${B.rod}? ${vpis("N s", ddp)}`,
            numX(dp, "N s", ddp, napake, { ...UP, ...alt(dp, [2 * m * rsig(vp), 2 * m * v * rsig(trig)], ddp) }),
            "Hitrost razstavi na komponento vzporedno s podlago in komponento pravokotno nanjo. Premisli, katera se pri odboju obrne.",
            given,
            ["\\Delta p"],
            FORM_DP,
            [...korM, ...korDp(dv, ddp)],
          );
        }
        const tq = dt / 1000;
        const F = dp / tq;
        // nad 1000 N v kN: tri veljavna mesta kot pri podatkih (v N bi bila štiri in vmesno zaokroževanje bi dalo raztresene vrednosti)
        const kN = F >= 1000;
        const fu = kN ? 1e-3 : 1;
        const uF = kN ? "kN" : "N";
        const Fu = F * fu;
        const dF = dec(Fu);
        const [ddp] = prikaz([dp], ([x]) => (x / tq) * fu, Fu, dF);
        const [dv] = prikaz([vp], ([x]) => 2 * m * x, dp, ddp);
        const napake = [
          M(Fu / 2, "Pravokotna komponenta gibalne količine se obrne, zato je sprememba 2 m v⊥, ne m v⊥."),
          M(((2 * m * v) / tq) * fu, "Obrne se le pravokotna komponenta hitrosti, vzporedna ostane enaka. V račun zato vstavi v⊥, ne cele hitrosti."),
          M(((2 * m * v * trigN) / tq) * fu, zakajTrig),
          kN ? null : M(F / 1000, "Čas pretvori v sekunde: 1 ms = 0,001 s."), // N s / ms = kN: deljenje z ms da pravilen rezultat v kN
        ];
        const Fkor = kN ? `\\ \\mathrm{N} ${res(F, mestaZa(F, 0, (x) => x / 1000, dF), "N")} ${res(Fu, dF, "kN")}` : `\\ \\mathrm{N} ${res(F, dF, "N")}`;
        return T(
          `${uvod} Stik traja $${dt}\\ \\mathrm{ms}$. Kolikšna je povprečna sila med ${B.z} in ${P.z}? ${vpis(uF, dF)}`,
          numX(Fu, uF, dF, napake, alt(Fu, [(2 * m * rsig(vp) * fu) / tq, (rsig(dp) * fu) / tq, (rsig(2 * m * rsig(vp)) * fu) / tq], dF)),
          "Najprej izračunaj spremembo gibalne količine: pri odboju se spremeni le komponenta pravokotno na podlago. Čas zapiši v sekundah.",
          [...given, dat("\\Delta t", dt, "ms")],
          ["F"],
          [...FORM_DP, "F = \\frac{\\Delta p}{\\Delta t}"],
          [...korM, ...korDp(dv, ddp), `$F = \\frac{\\Delta p}{\\Delta t} = \\frac{${tx(dp, ddp)}}{${tx(tq)}}${Fkor}$, prav tako ${P.od}.`],
        );
      }

      // (2) prožni trk na premici, drugo telo miruje (in preizkus z energijo)
      if (kind === "prozni") {
        const SC = [
          { t: "drsnik", t2: "drsnik", mir: "mirujoči drsnik", prvi: "prvi drsnik", rod: "drsnika", uvod: "Na vodoravni zračni drči", g: true, m: () => r.int(2, 12) * 50, v: () => r.int(20, 120) / 100 },
          { t: "voziček", t2: "voziček", mir: "mirujoči voziček", prvi: "prvi voziček", rod: "vozička", uvod: "Na vodoravni tirnici", g: false, m: () => r.int(5, 40) / 10, v: () => r.int(3, 25) / 10 },
          { t: "jeklena kroglica", t2: "kroglica", mir: "mirujočo kroglico", prvi: "prva kroglica", rod: "kroglice", uvod: "V vodoravnem žlebu", g: true, m: () => r.int(1, 10) * 10, v: () => r.int(5, 30) / 10 },
        ];
        const S = r.pick(SC);
        const ask = r.pick(level === 1 ? ["v2", "v1", "smer"] : level === 2 ? ["v1", "v2", "W", "smer", "energija"] : ["v1", "W", "energija", "v2"]);
        const kg = (x) => (S.g ? x / 1000 : x);
        const mq = (x) => (S.g ? qty(x, "g") : qty(tx(x), "kg"));
        const mD = (sym, x) => (S.g ? dat(sym, x, "g") : dat(sym, tx(x), "kg"));
        const smerB = (x) => (x > 0 ? "v desno" : "v levo");
        if (ask === "energija") {
          // izmerjeni hitrosti po trku (prožen trk ali delno prožen s koeficientom e); vrednosti so točne na dve decimalki
          const drsS = SC[0];
          const ex = (x) => Math.abs(x * 100 - Math.round(x * 100)) < 1e-9;
          const prozenT = r.next() < 0.5;
          let s = null;
          for (let i = 0; i < 3000 && !s; i++) {
            const m1 = r.int(2, 10) * 50;
            const m2 = r.int(2, 10) * 50;
            const v1 = r.int(20, 120) / 100;
            const e = prozenT ? 1 : r.pick([0.4, 0.5, 0.6, 0.7, 0.8]); // e: razmerje hitrosti razmikanja in približevanja
            if (m1 === m2 && r.next() < 0.8) continue; // enaki masi (izmenjava hitrosti) le redko
            const w1 = ((m1 - e * m2) * v1) / (m1 + m2);
            const w2 = ((1 + e) * m1 * v1) / (m1 + m2);
            if (!ex(w1) || !ex(w2) || w2 < 0.05) continue;
            const W0 = (m1 * v1 * v1) / 2; // mJ (masa v g)
            const W1 = (m1 * w1 * w1 + m2 * w2 * w2) / 2;
            if (e < 1 && plain(W0, dec(W0)) === plain(W1, dec(W1))) continue;
            s = { m1, m2, v1, e, w1: Math.round(w1 * 100) / 100, w2: Math.round(w2 * 100) / 100, W0, W1 };
          }
          if (!s) s = { m1: 200, m2: 600, v1: 0.6, e: 1, w1: -0.3, w2: 0.3, W0: 36, W1: 36 };
          const { m1, m2, v1, e, w1, w2, W0, W1 } = s;
          const prozen = e === 1;
          const fW = (x) => plain(x, dec(x));
          const opis1 = w1 === 0 ? "prvi drsnik obmiruje ($v_1' = 0$)" : `prvi drsnik se giblje ${smerB(w1)} s hitrostjo $${qty(tx(Math.abs(w1)), "m/s")}$`;
          const p0 = (m1 / 1000) * v1;
          const ok = prozen ? `Da: kinetična energija je pred trkom in po njem ${fW(W0)} mJ.` : `Ne: pred trkom je kinetična energija ${fW(W0)} mJ, po trku le ${fW(W1)} mJ.`;
          const wrong = prozen
            ? [
                ["Ne: po trku je kinetične energije manj kot pred trkom.", `Vsota m v²/2 obeh drsnikov po trku je ${fW(W1)} mJ, prav toliko kot pred trkom.`],
                ["Ne, ker se je prvi drsnik po trku upočasnil ali obrnil.", "Hitrosti teles se spremenita pri vsakem trku, tudi pri prožnem. O prožnosti odloča primerjava kinetičnih energij."],
                ["Tega ni mogoče ugotoviti, ker se gibalna količina ohrani pri vsakem trku.", "Ohranitev gibalne količine res ne loči prožnega trka od neprožnega, zato primerjaj kinetično energijo pred trkom in po njem."],
              ]
            : [
                ["Da, ker se gibalna količina ohrani.", "Gibalna količina se ohrani pri vsakem trku. Prožen je trk, pri katerem se ohrani tudi kinetična energija, ta pa se je zmanjšala."],
                ["Da, ker se drsnika po trku gibljeta z različnima hitrostma.", `Drsnika se razideta tudi pri delno prožnem trku. Odloči primerjava kinetičnih energij: ${fW(W0)} mJ pred trkom in ${fW(W1)} mJ po njem.`],
                ["Ne, ker se gibalna količina ni ohranila.", `Gibalna količina se je ohranila: pred trkom in po njem je ${plain(p0)} kg m/s. Zmanjšala se je kinetična energija.`],
              ];
          return T(
            `${drsS.uvod} drsnik z maso $${qty(m1, "g")}$ s hitrostjo $${qty(tx(v1), "m/s")}$ v desno zadene mirujoči drsnik z maso $${qty(m2, "g")}$. Po trku izmerijo: ${opis1}, drugi pa se giblje v desno s hitrostjo $${qty(tx(w2), "m/s")}$. Je bil trk prožen?`,
            choiceU(ok, wrong),
            "Prožen je trk, pri katerem se ohrani kinetična energija. Izračunaj vsoto kinetičnih energij obeh drsnikov pred trkom in po njem.",
            [dat("m_1", m1, "g"), dat("m_2", m2, "g"), dat("v_1", tx(v1), "m/s"), ...(w1 === 0 ? ["v_1' = 0"] : [`${dat("v_1'", tx(Math.abs(w1)), "m/s")}\\ \\text{${smerB(w1)}}`]), dat("v_2'", tx(w2), "m/s")],
            ["\\text{ali je trk prožen}"],
            ["W_k = \\frac{m v^2}{2}"],
            [
              "Maso v gramih in hitrost v m/s dasta kinetično energijo v mJ.",
              `Pred trkom: $W_k = \\frac{${m1} \\cdot ${tx(v1)}^2}{2}\\ \\mathrm{mJ} ${res(W0, dec(W0), "mJ")}$`,
              `Po trku: $W_k' = \\frac{${m1} \\cdot ${tx(Math.abs(w1))}^2}{2} + \\frac{${m2} \\cdot ${tx(w2)}^2}{2}\\ \\mathrm{mJ} ${res(W1, dec(W1), "mJ")}$`,
              prozen ? "Kinetična energija se ohrani, zato je trk prožen." : `Manjka${needsRounding(W0, dec(W0)) || needsRounding(W1, dec(W1)) ? " približno" : ""} $${qty(tx(roundHalfUp(roundHalfUp(W0, dec(W0)) - roundHalfUp(W1, dec(W1)), 6)), "mJ")}$: ta del se je pretvoril v notranjo energijo, zato trk ni prožen.`,
              `Pravilno: ${ok}`,
            ],
          );
        }
        let s = null;
        for (let i = 0; i < 200 && !s; i++) {
          const m1 = S.m();
          const m2 = S.m();
          const v1 = S.v();
          if (m1 === m2) continue;
          const w1 = ((m1 - m2) / (m1 + m2)) * v1;
          const w2 = ((2 * m1) / (m1 + m2)) * v1;
          if (Math.abs(w1) < Math.max(0.05, 0.1 * v1) || Math.abs(roundHalfUp(Math.abs(w1), 2) - roundHalfUp(w2, 2)) < 1e-9) continue;
          s = { m1, m2, v1, w1, w2 };
        }
        if (!s) s = S.g ? { m1: 300, m2: 500, v1: 0.8, w1: -0.2, w2: 0.6 } : { m1: 1.5, m2: 0.5, v1: 1.2, w1: 0.6, w2: 1.8 };
        const { m1, m2, v1, w1, w2 } = s;
        const lazje = m1 < m2;
        const uvod = `${S.uvod} ${S.t} z maso $${mq(m1)}$ s hitrostjo $${qty(tx(v1), "m/s")}$ prožno in čelno zadene ${S.mir} z maso $${mq(m2)}$. Gibanje je na premici, smer v desno (smer gibanja prvega telesa pred trkom) je pozitivna.`;
        const given = [mD("m_1", m1), mD("m_2", m2), dat("v_1", tx(v1), "m/s")];
        const enMas = S.g ? "Masi lahko vstavimo kar v gramih, ker se enota v ulomku krajša." : null;
        const kor1 = (dd = 2) => `$v_1' = \\frac{m_1 - m_2}{m_1 + m_2}\\,v_1 = \\frac{${tx(m1)} - ${tx(m2)}}{${tx(m1)} + ${tx(m2)}} \\cdot ${tx(v1)}\\ \\mathrm{m/s} ${res(w1, dd, "m/s")}$`;
        const kor2 = (dd = 2) => `$v_2' = \\frac{2 m_1}{m_1 + m_2}\\,v_1 = \\frac{2 \\cdot ${tx(m1)}}{${tx(m1)} + ${tx(m2)}} \\cdot ${tx(v1)}\\ \\mathrm{m/s} ${res(w2, dd, "m/s")}$`;
        const besede1 = lazje ? `Predznak je negativen: prvo telo se odbije nazaj, v levo, s hitrostjo $${qty(tx(Math.abs(w1), 2), "m/s")}$.` : `Predznak je pozitiven: prvo telo nadaljuje v desno, počasneje kot pred trkom.`;
        const FORM = ["v_1' = \\frac{m_1 - m_2}{m_1 + m_2}\\,v_1", "v_2' = \\frac{2 m_1}{m_1 + m_2}\\,v_1"];
        const zakajZnak = lazje ? "Prvo telo je lažje od drugega, zato se odbije nazaj: hitrost po trku je negativna." : "Prvo telo je težje od drugega, zato po trku nadaljuje v isto smer: hitrost po trku je pozitivna.";
        const lepi = (m1 * v1) / (m1 + m2);
        if (ask === "smer") {
          const val = plain(Math.abs(w1), 2);
          const ok = lazje ? `V levo (nazaj) s hitrostjo ${val} m/s.` : `V desno (naprej) s hitrostjo ${val} m/s.`;
          const wrong = [
            [lazje ? `V desno (naprej) s hitrostjo ${val} m/s.` : `V levo (nazaj) s hitrostjo ${val} m/s.`, zakajZnak],
            ["Obmiruje.", "Prvo telo obmiruje le, če sta masi enaki. Tu sta različni."],
            [`V desno s hitrostjo ${plain(lepi, 2)} m/s, skupaj z drugim telesom.`, "Skupaj se telesi gibljeta le, če se sprimeta. Pri prožnem trku se razideta."],
            lazje
              ? [`V levo (nazaj) s hitrostjo ${plain(v1, 2)} m/s, kot od stene.`, "S polno hitrostjo se telo odbije le od zelo težkega telesa. Tu drugo telo ni dosti težje in odnese del energije."]
              : [`V desno (naprej) s hitrostjo ${plain(v1, 2)} m/s, kot da trka ne bi bilo.`, "Drugo telo dobi del gibalne količine, zato se prvo telo pri trku upočasni."],
          ]
          return T(
            `${uvod} Kam in s kolikšno hitrostjo se giblje ${S.prvi} po trku?`,
            choiceU(ok, wrong),
            "Uporabi izraz za hitrost prvega telesa po prožnem trku z mirujočim telesom in premisli, kaj pomeni predznak.",
            given,
            ["v_1'"],
            [FORM[0]],
            [...(enMas ? [enMas] : []), kor1(), besede1, `Pravilno: ${ok}`],
          );
        }
        if (ask === "v1") {
          return T(
            `${uvod} Kolikšna je hitrost prvega telesa po trku? Rezultat zapiši s predznakom v m/s in zaokroži na dve decimalki.`,
            numX(w1, "m/s", 2, [M(-w1, zakajZnak), M(0, "Prvo telo se ustavi le, če sta masi enaki. Tu sta različni."), M(lepi, "To je skupna hitrost po neprožnem trku, ko se telesi sprimeta. Pri prožnem trku se razideta."), lazje ? M(-v1, "S polno hitrostjo nazaj se telo odbije le od zelo težkega telesa. Tu drugo telo odnese del energije.") : null], alt(w1, ((m1 - m2) / (m1 + m2)) * v1, 2)),
            "Pri prožnem trku se ohranita gibalna količina in kinetična energija. Za mirujoče drugo telo uporabi izraz za hitrost prvega telesa po trku in pazi na predznak.",
            given,
            ["v_1'"],
            [OHR, REL],
            [...(enMas ? [enMas] : []), kor1(), besede1],
          );
        }
        if (ask === "v2") {
          return T(
            `${uvod} Kolikšna je hitrost drugega telesa po trku? Rezultat zapiši v m/s in zaokroži na dve decimalki.`,
            numX(w2, "m/s", 2, [M(v1, "Telesi si izmenjata hitrosti le, če sta masi enaki. Tu sta različni."), M(lepi, "To je skupna hitrost po neprožnem trku, ko se telesi sprimeta. Pri prožnem trku se razideta."), M((m1 * v1) / m2, "Prvo telo se po trku ne ustavi, ker masi nista enaki. Poleg ohranitve gibalne količine uporabi še pravilo relativne hitrosti."), M(Math.abs(w1), "To je velikost hitrosti prvega telesa po trku, ne drugega.")], {}),
            "Pri prožnem trku se ohranita gibalna količina in kinetična energija. Za mirujoče drugo telo uporabi izraz za hitrost drugega telesa po trku.",
            given,
            ["v_2'"],
            [OHR, REL],
            [...(enMas ? [enMas] : []), kor2(), `Drugo telo se giblje v desno, v smeri prvega pred trkom. Preizkus: hitrost razmikanja $v_2' - v_1'$ je enaka hitrosti približevanja $${qty(tx(v1), "m/s")}$.`],
          );
        }
        // ask === "W": kinetična energija drugega telesa po trku
        const m2k = kg(m2);
        const W = (m2k * w2 * w2) / 2; // J
        const mJ = W < 1;
        const Wu = mJ ? W * 1000 : W;
        const u = mJ ? "mJ" : "J";
        const fk = mJ ? 1000 : 1;
        const dW = dec(Wu);
        const [dv2] = prikaz([w2], ([x]) => (m2k * x * x * fk) / 2, Wu, dW, d2);
        const W0 = (kg(m1) * v1 * v1 * fk) / 2;
        return T(
          `${uvod} Kolikšna je kinetična energija drugega telesa po trku? ${vpis(u, dW)}`,
          numX(Wu, u, dW, [M(W0, "Vso kinetično energijo prejme drugo telo le, če sta masi enaki. Tu prvo telo obdrži del energije."), M((m2k * v1 * v1 * fk) / 2, "Drugo telo po trku nima hitrosti v₁. Najprej izračunaj njegovo hitrost po trku."), M((m2k * w2 * fk) / 2, "Hitrost v izrazu za kinetično energijo kvadriraj.")], alt(Wu, (m2k * rsig(w2) ** 2 * fk) / 2, dW)),
          "Najprej izračunaj hitrost drugega telesa po prožnem trku, nato njegovo kinetično energijo. Maso zapiši v kilogramih.",
          given,
          ["W_{k2}'"],
          [FORM[1], "W_k = \\frac{m v^2}{2}"],
          [...(enMas ? [enMas] : []), kor2(dv2), `$W_{k2}' = \\frac{m_2 v_2'^2}{2} = \\frac{${tx(m2k)} \\cdot ${tx(w2, dv2)}^2}{2}\\ \\mathrm{J} ${mJ ? `${res(W, dW + 3, "J")} = ${qty(tx(roundHalfUp(Wu, dW), dW), "mJ")}` : res(Wu, dW, u)}$`],
        );
      }

      // (3) prožni trk na premici, gibljeta se obe telesi (gibalna količina + pravilo relativne hitrosti)
      if (kind === "oba") {
        const vozicka = r.next() < 0.6;
        const naproti = r.next() < 0.6;
        let s = null;
        for (let i = 0; i < 300 && !s; i++) {
          const m1 = vozicka ? r.int(5, 30) / 10 : r.int(2, 12) * 50;
          const m2 = vozicka ? r.int(5, 30) / 10 : r.int(2, 12) * 50;
          const a1 = r.int(3, 15) / 10;
          const a2 = r.int(1, 12) / 10;
          if (m1 === m2 || (!naproti && a2 >= a1 - 0.1)) continue;
          const v1 = a1;
          const v2 = naproti ? -a2 : a2;
          const M1 = vozicka ? m1 : m1 / 1000;
          const M2 = vozicka ? m2 : m2 / 1000;
          const p = roundHalfUp(M1 * v1 + M2 * v2, 8);
          const u = roundHalfUp(v1 - v2, 8);
          const w1 = (p - M2 * u) / (M1 + M2);
          const w2 = w1 + u;
          if (Math.abs(w1) < 0.05 || Math.abs(w2) < 0.05) continue;
          s = { m1, m2, M1, M2, v1, v2, a2, p, u, w1, w2 };
        }
        if (!s) s = { m1: 0.3, m2: 0.2, M1: 0.3, M2: 0.2, v1: 0.5, v2: -0.3, a2: 0.3, p: 0.09, u: 0.8, w1: -0.14, w2: 0.66 };
        const { m1, m2, M1, M2, v1, v2, a2, p, u, w1, w2 } = s;
        const t = vozicka ? "voziček" : "drsnik";
        const rod = vozicka ? "vozička" : "drsnika";
        const mq = (x) => (vozicka ? qty(tx(x), "kg") : qty(x, "g"));
        const drugo = naproti ? `Naproti mu prihaja ${t} z maso $${mq(m2)}$ s hitrostjo $${qty(tx(a2), "m/s")}$ v levo.` : `Pred njim se v isto smer giblje ${t} z maso $${mq(m2)}$ s hitrostjo $${qty(tx(a2), "m/s")}$; prvi ga dohiti.`;
        const kje = vozicka ? "Na vodoravni tirnici se" : "Na vodoravni zračni drči se";
        const askV1 = r.next() < 0.5;
        const uvod = `${kje} ${t} z maso $${mq(m1)}$ giblje v desno s hitrostjo $${qty(tx(v1), "m/s")}$. ${drugo} Odbijača sta prožna, zato je trk prožen. Smer v desno je pozitivna.`;
        const given = [vozicka ? dat("m_1", tx(m1), "kg") : dat("m_1", m1, "g"), vozicka ? dat("m_2", tx(m2), "kg") : dat("m_2", m2, "g"), dat("v_1", tx(v1), "m/s"), `${dat("v_2", tx(a2), "m/s")}\\ \\text{${naproti ? "v levo" : "v desno"}}`];
        const [dw1] = prikaz([w1], ([x]) => x + u, w2, 2, d2);
        const mm = M1 + M2;
        const desna = roundHalfUp(p - M2 * u, 8);
        const smerB = (x) => (x > 0 ? "v desno" : "v levo");
        const koraki = [
          ...(vozicka ? [] : [`Masi v kilogramih: $m_1 = ${qty(tx(M1), "kg")}$, $m_2 = ${qty(tx(M2), "kg")}$.`]),
          `Hitrosti s predznakom: $v_1 = ${qty(tx(v1), "m/s")}$, $v_2 = ${qty(tx(v2), "m/s")}$.`,
          `Gibalna količina pred trkom: $p = m_1 v_1 + m_2 v_2 = ${tx(M1)} \\cdot ${tx(v1)} + ${tx(M2)} \\cdot ${par(v2)}\\ \\mathrm{kg\\,m/s} = ${qty(tx(p), "kg\\,m/s")}$`,
          `Hitrost približevanja: $v_1 - v_2 = ${tx(v1)} - ${par(v2)}\\ \\mathrm{m/s} = ${qty(tx(u), "m/s")}$, zato je po trku $v_2' = v_1' + ${qty(tx(u), "m/s")}$.`,
          `Vstavimo v ohranitev gibalne količine: $${tx(M1)}\\,v_1' + ${tx(M2)}\\,(v_1' + ${tx(u)}) = ${tx(p)}$, torej $${tx(mm)}\\,v_1' = ${tx(desna)}$.`,
          `$v_1' = \\frac{${tx(desna)}}{${tx(mm)}}\\ \\mathrm{m/s} ${res(w1, askV1 ? 2 : dw1, "m/s")}$`,
          ...(askV1 ? [] : [`$v_2' = v_1' + ${tx(u)}\\ \\mathrm{m/s} = ${par(w1, dw1)} + ${tx(u)}\\ \\mathrm{m/s} ${res(w2, 2, "m/s")}$`]),
          askV1 ? `Prvi ${t} se po trku giblje ${smerB(w1)}.` : `Drugi ${t} se po trku giblje ${smerB(w2)}.`,
        ];
        // napačni predznak druge hitrosti: v2 → −v2
        const z = (vv2) => {
          const pp = M1 * v1 + M2 * vv2;
          const uu = v1 - vv2;
          const x1 = (pp - M2 * uu) / mm;
          return [x1, x1 + uu];
        };
        const [z1, z2] = z(-v2);
        const zakajZ = naproti ? `Drugi ${t} se giblje v levo, zato je njegova hitrost negativna: v₂ = −${plain(a2)} m/s.` : `Oba ${rod} se gibljeta v desno, zato sta obe hitrosti pozitivni.`;
        const lepi = p / mm;
        const r1 = (p + M2 * u) / mm; // obrnjeno pravilo relativne hitrosti
        const napake = askV1
          ? [M(z1, zakajZ), M(v2, "Telesi si izmenjata hitrosti le, če sta masi enaki. Tu sta različni."), M(lepi, "To je skupna hitrost po neprožnem trku, ko se telesi sprimeta. Pri prožnem trku se razideta."), M(r1, "Po prožnem trku se telesi razmikata: v₂′ − v₁′ = v₁ − v₂, zato je v₂′ = v₁′ + (v₁ − v₂), ne v₁′ − (v₁ − v₂).")]
          : [M(z2, zakajZ), M(v1, "Telesi si izmenjata hitrosti le, če sta masi enaki. Tu sta različni."), M(lepi, "To je skupna hitrost po neprožnem trku, ko se telesi sprimeta. Pri prožnem trku se razideta."), M(r1 - u, "Po prožnem trku se telesi razmikata: v₂′ − v₁′ = v₁ − v₂, zato je v₂′ = v₁′ + (v₁ − v₂), ne v₁′ − (v₁ − v₂).")];
        const ans = askV1 ? w1 : w2;
        return T(
          `${uvod} Kolikšna je hitrost ${askV1 ? "prvega" : "drugega"} ${rod} po trku? Rezultat zapiši s predznakom v m/s in zaokroži na dve decimalki.`,
          numX(ans, "m/s", 2, napake, askV1 ? {} : alt(w2, [roundHalfUp(w1, 2) + u, rsig(w1) + u], 2)),
          "Zapiši ohranitev gibalne količine s predznaki hitrosti in pravilo, da je hitrost razmikanja po trku enaka hitrosti približevanja pred njim. Iz teh dveh enačb izračunaj neznani hitrosti.",
          given,
          [askV1 ? "v_1'" : "v_2'"],
          [OHR, REL],
          koraki,
        );
      }

      // (4) popolnoma neprožen trk v ravnini pod pravim kotom (telesi se sprimeta)
      if (kind === "ravnina") {
        const ask = r.pick(level === 1 ? ["v", "v"] : level === 2 ? ["v", "kot", "obratno"] : ["obratno", "obratno", "kot", "v"]);
        if (ask === "obratno") {
          // iz sledi razbitine (hitrost in smer tik po trku) nazaj do hitrosti enega vozila pred trkom
          const vozilo = r.next() < 0.5 ? "A" : "B";
          let s = null;
          for (let i = 0; i < 300 && !s; i++) {
            const mA = r.int(18, 30) * 50;
            const mB = r.int(30, 50) * 50;
            const vp = r.int(40, 150) / 10;
            const al = r.int(20, 70);
            const pp = (mA + mB) * vp;
            const vA = (pp * Math.cos(rad(al))) / mA;
            const vB = (pp * Math.sin(rad(al))) / mB;
            if (vA * 3.6 < 25 || vA * 3.6 > 110 || vB * 3.6 < 20 || vB * 3.6 > 90) continue;
            s = { mA, mB, vp, al, pp, vA, vB };
          }
          if (!s) s = { mA: 1100, mB: 2000, vp: 8, al: 50, pp: 24800, vA: (24800 * Math.cos(rad(50))) / 1100, vB: (24800 * Math.sin(rad(50))) / 2000 };
          const { mA, mB, vp, al, pp } = s;
          const jeA = vozilo === "A";
          const mi = jeA ? mA : mB;
          const fT = jeA ? Math.cos(rad(al)) : Math.sin(rad(al));
          const fN = jeA ? Math.sin(rad(al)) : Math.cos(rad(al));
          const pk = pp * fT;
          const vms = pk / mi;
          const vkmh = vms * 3.6;
          const [dvms] = prikaz([vms], ([x]) => x * 3.6, vkmh, 0, d2);
          const [dpk] = prikaz([pk], ([x]) => x / mi, vms, dvms, () => 0);
          const imeV = jeA ? "osebnega avta" : "kombija";
          const smerK = jeA ? "proti vzhodu" : "proti severu";
          return T(
            `Na križišču osebni avto z maso $${mA}\\ \\mathrm{kg}$, ki vozi proti vzhodu, trči v kombi z maso $${mB}\\ \\mathrm{kg}$, ki vozi proti severu. Vozili se zagozdita. Iz sledi na cesti izračunajo, da se je razbitina tik po trku gibala s hitrostjo $${qty(tx(vp), "m/s")}$ pod kotom $${deg(al)}$ severno od vzhoda. Zunanje sile med kratkim trkom zanemari. Kolikšna je bila hitrost ${imeV} pred trkom? Rezultat zapiši v km/h in zaokroži na celo število.`,
            numX(vkmh, "km/h", 0, [M((pp * fN * 3.6) / mi, `Kot je merjen od vzhoda, zato je komponenta ${smerK} p′ ${jeA ? "cos α" : "sin α"}, ne p′ ${jeA ? "sin α" : "cos α"}.`), M(vp * fT * 3.6, `Pred trkom je imel gibalno količino ${smerK} le ${jeA ? "avto" : "kombi"}, zato deli z njegovo maso, ne z vsoto mas.`), M(vms, "Rezultat pretvori v km/h: 1 m/s = 3,6 km/h."), M(vp * 3.6 * ((mA + mB) / mi), `Gibalno količino razbitine razstavi na komponenti; ${jeA ? "avtu" : "kombiju"} pripada le komponenta ${smerK}.`)], alt(vkmh, [(rsig(pk) / mi) * 3.6, rsig(vms) * 3.6, roundHalfUp(vms, 2) * 3.6, (pp * rsig(fT) * 3.6) / mi], 0)),
            `Gibalna količina se ohrani po komponentah. Pred trkom je imel komponento ${smerK} le ${jeA ? "avto" : "kombi"}.`,
            [dat("m_A", mA, "kg"), dat("m_B", mB, "kg"), dat("v'", tx(vp), "m/s"), dat("\\alpha", deg(al))],
            [jeA ? "v_A" : "v_B"],
            [jeA ? "m_A v_A = (m_A + m_B)\\,v'\\cos\\alpha" : "m_B v_B = (m_A + m_B)\\,v'\\sin\\alpha"],
            [
              `Gibalna količina razbitine: $p' = (m_A + m_B)\\,v' = ${mA + mB} \\cdot ${tx(vp)}\\ \\mathrm{N\\,s} = ${qty(tx(pp), "N\\,s")}$`,
              `Komponenta ${smerK}: $p' ${jeA ? "\\cos" : "\\sin"}\\alpha = ${tx(pp)} \\cdot ${jeA ? "\\cos" : "\\sin"} ${deg(al)}\\ \\mathrm{N\\,s} ${res(pk, dpk, "N\\,s")}$. Pred trkom jo je imel le ${jeA ? "avto" : "kombi"}.`,
              `$v_${vozilo} = \\frac{${tx(pk, dpk)}}{${mi}}\\ \\mathrm{m/s} ${res(vms, dvms, "m/s")}$`,
              `$v_${vozilo} ${eq(vms, dvms)} ${tx(vms, dvms)} \\cdot 3{,}6\\ \\mathrm{km/h} ${res(vkmh, 0, "km/h")}$`,
            ],
          );
        }
        const avta = r.next() < 0.55;
        let mA, mB, vA, vB, uv, uvod, osA, osB, kotTxt;
        if (avta) {
          mA = r.int(18, 30) * 50;
          mB = r.int(30, 50) * 50;
          vA = r.int(20, 70);
          vB = r.int(20, 70);
          uv = "km/h";
          uvod = `Na križišču osebni avto z maso $${mA}\\ \\mathrm{kg}$, ki vozi proti vzhodu s hitrostjo $${vA}\\ \\mathrm{km/h}$, trči v kombi z maso $${mB}\\ \\mathrm{kg}$, ki vozi proti severu s hitrostjo $${vB}\\ \\mathrm{km/h}$. Vozili se zagozdita in po trku drsita skupaj. Zunanje sile med kratkim trkom zanemari.`;
          osA = "proti vzhodu";
          osB = "proti severu";
          kotTxt = "severno od vzhoda";
        } else {
          mA = r.int(4, 18) * 5;
          mB = r.int(4, 18) * 5;
          vA = r.int(3, 15) / 10;
          vB = r.int(3, 15) / 10;
          uv = "m/s";
          uvod = `Na zračni mizi drsi kepa plastelina z maso $${mA}\\ \\mathrm{g}$ v smeri osi $x$ s hitrostjo $${qty(tx(vA), "m/s")}$. Zadene kepo plastelina z maso $${mB}\\ \\mathrm{g}$, ki drsi v smeri osi $y$ s hitrostjo $${qty(tx(vB), "m/s")}$. Kepi se sprimeta.`;
          osA = "v smeri osi x";
          osB = "v smeri osi y";
          kotTxt = "glede na os $x$, proti osi $y$";
        }
        const MA = avta ? mA : mA / 1000;
        const MB = avta ? mB : mB / 1000;
        // računamo v SI: pri avtih hitrosti delimo s 3,6 (gibalne količine v kg m/s), rezultat pa spet v km/h
        const fk = avta ? 3.6 : 1;
        const pA = avta ? (MA * vA) / fk : roundHalfUp(MA * vA, 8);
        const pB = avta ? (MB * vB) / fk : roundHalfUp(MB * vB, 8);
        const pp = Math.hypot(pA, pB);
        const Mt = MA + MB;
        const vms = pp / Mt; // m/s
        const v = vms * fk; // v enoti odgovora
        const beta = todeg(Math.atan2(pB, pA));
        const up = "kg\\,m/s";
        const given = [avta ? dat("m_A", mA, "kg") : dat("m_A", mA, "g"), avta ? dat("m_B", mB, "kg") : dat("m_B", mB, "g"), dat("v_A", tx(vA), uv), dat("v_B", tx(vB), uv)];
        const tanb = pB / pA;
        const [tA, tB, tel, telR, telS] = avta ? ["le avto", "le kombi", "vozili", "razbitine", "vozili"] : ["le prva kepa", "le druga kepa", "kepi", "sprijetih kep", "kepi"];
        // zapis vmesnih gibalnih količin: avta na cele kg m/s (ali več, če je treba za skladen račun); pri kepah sta točni
        const pBase = avta ? () => 0 : sig3;
        const vIn = (x) => (avta ? `\\frac{${x}}{3{,}6}` : tx(x));
        const korP = (dA, dB) => [
          avta ? "Hitrosti pretvorimo v m/s (delimo s 3,6), da dobimo gibalne količine v kg m/s." : `Masi v kilogramih: $m_A = ${qty(tx(MA), "kg")}$, $m_B = ${qty(tx(MB), "kg")}$.`,
          `Komponenta ${osA} (ima jo ${tA}): $p_A = m_A v_A = ${tx(MA)} \\cdot ${vIn(vA)}\\ \\mathrm{${up}} ${res(pA, dA, up)}$`,
          `Komponenta ${osB} (ima jo ${tB}): $p_B = m_B v_B = ${tx(MB)} \\cdot ${vIn(vB)}\\ \\mathrm{${up}} ${res(pB, dB, up)}$`,
        ];
        const [dtan] = prikaz([tanb], ([x]) => todeg(Math.atan(x)), beta, 0, sig3);
        if (ask === "kot") {
          const [dA, dB] = avta ? prikaz([pA, pB], ([a, b]) => b / a, tanb, dtan, pBase) : [null, null];
          return T(
            `${uvod} V kateri smeri se ${tel} gibljeta tik po trku? Izračunaj kot $\\beta$ ${kotTxt} v stopinjah in ga zaokroži na celo število.`,
            numX(beta, "°", 0, [M(90 - beta, `Kot je merjen od smeri ${avta ? "vzhoda" : "osi x"}, zato je tangens kota komponenta ${osB} deljena s komponento ${osA}, ne obratno.`), M(todeg(Math.atan2(vB, vA)), `V tangens vstavi komponenti gibalne količine, ne hitrosti: masi ${avta ? "vozil" : "kep"} sta različni.`)], { unitAlternatives: ["stopinj", "stopinje"], ...alt(beta, [todeg(Math.atan(rsig(tanb))), todeg(Math.atan(roundHalfUp(tanb, 2)))], 0) }),
            "Gibalna količina se ohrani po komponentah. Pred trkom je imelo vsako telo le eno komponento. Smer skupne gibalne količine določi s tangensom.",
            given,
            ["\\beta"],
            ["p_A = m_A v_A", "\\tan\\beta = \\frac{p_B}{p_A}"],
            [...korP(dA, dB), `Smer: $\\tan\\beta = \\frac{p_B}{p_A} = \\frac{${tx(pB, dB)}}{${tx(pA, dA)}} ${res(tanb, dtan)}$, torej $\\beta ${resd(beta, 0)}$ ${kotTxt}.`],
          );
        }
        const dv = avta ? 0 : dec(v); // hitrosti avtov so podane na cele km/h
        const [dvms] = avta ? prikaz([vms], ([x]) => x * 3.6, v, dv, d2) : [dv];
        const [dpp] = prikaz([pp], ([x]) => x / Mt, vms, dvms, pBase);
        const [dA, dB] = avta ? prikaz([pA, pB], ([a, b]) => Math.hypot(a, b), pp, dpp, pBase) : [null, null];
        const r2 = (x) => roundHalfUp(x, 2);
        const varA = avta ? [Math.hypot(MA * r2(vA / 3.6), MB * r2(vB / 3.6)) / Mt, Math.hypot(MA * rsig(vA / 3.6), MB * rsig(vB / 3.6)) / Mt, rsig(vms), r2(vms)] : [];
        const napV = [
          M(((pA + pB) / Mt) * fk, "Gibalni količini sta pravokotni, zato ju sestaviš s Pitagorovim izrekom, ne seštevaš kot števili."),
          M(Math.hypot(vA, vB), "Sestaviti moraš gibalni količini, ne hitrosti, in nato deliti s skupno maso."),
          M((pp / Math.max(MA, MB)) * fk, "Po trku se giblje skupna masa obeh teles, zato deli z vsoto mas."),
          avta ? M(vms, "To je hitrost v m/s. Rezultat pretvori v km/h: 1 m/s = 3,6 km/h.") : null,
        ];
        return T(
          `${uvod} Kolikšna je hitrost ${telR} tik po trku? ${vpis(uv, dv)}`,
          numX(v, uv, dv, napV, alt(v, [rsig(pp) / Mt, Math.hypot(rsig(pA), rsig(pB)) / Mt, ...varA].map((x) => x * fk), dv)),
          `Gibalna količina se ohrani po komponentah. Pred trkom je imelo vsako telo le eno komponento; po trku se ${telS} gibljeta skupaj.`,
          given,
          ["v'"],
          ["p_A = m_A v_A", "p' = \\sqrt{p_A^2 + p_B^2}", "v' = \\frac{p'}{m_A + m_B}"],
          [
            ...korP(dA, dB),
            `Velikost skupne gibalne količine: $p' = \\sqrt{p_A^2 + p_B^2} = \\sqrt{${tx(pA, dA)}^2 + ${tx(pB, dB)}^2}\\ \\mathrm{${up}} ${res(pp, dpp, up)}$`,
            `$v' = \\frac{p'}{m_A + m_B} = \\frac{${tx(pp, dpp)}}{${tx(Mt)}}\\ \\mathrm{m/s} ${res(vms, dvms, "m/s")}$`,
            ...(avta ? [`$v' ${eq(vms, dvms)} ${tx(vms, dvms)} \\cdot 3{,}6\\ \\mathrm{km/h} ${res(v, dv, "km/h")}$`] : []),
          ],
        );
      }

      // (5) pojmi: izmenjava hitrosti, lahko telo od težkega, ohranjene količine, smer Δp, pravi kot pri enakih masah, relativna hitrost
      const Q = r.pick(level === 1 ? ["izmenjava", "ohranjene", "smerdp", "stena"] : level === 2 ? ["izmenjava", "ohranjene", "smerdp", "stena", "kot90", "relativna"] : ["kot90", "kot90", "relativna", "stena", "ohranjene", "smerdp"]);
      if (Q === "izmenjava") {
        const krogla = r.next() < 0.5;
        const v = krogla ? r.int(5, 30) / 10 : r.int(2, 9) / 10;
        const tel = krogla ? "Biljardna krogla" : "Kovanec za 1 evro";
        // oblike: [prvi, drugi, oba] za kroglo (ženski spol) in kovanec (moški spol)
        const [P1, D2, OB, pr] = krogla ? ["Prva krogla", "druga", "Obe krogli", "prve"] : ["Prvi kovanec", "drugi", "Oba kovanca", "prvega"];
        const ok = `${P1} obmiruje, ${D2} se giblje s hitrostjo ${plain(v)} m/s v smeri ${pr}.`;
        return T(
          `${tel} s hitrostjo $${qty(tx(v), "m/s")}$ čelno in prožno zadene ${krogla ? "mirujočo enako kroglo" : "mirujoč enak kovanec"}. Kaj se zgodi tik po trku?`,
          choiceU(ok, [
            [`${OB} se gibljeta skupaj s hitrostjo ${plain(v / 2)} m/s.`, "Tako bi bilo, če bi se telesi sprimeli. Gibalna količina bi se ohranila, polovica kinetične energije pa bi se izgubila, zato tak trk ni prožen."],
            [`${P1} se odbije nazaj s hitrostjo ${plain(v)} m/s, ${D2} ostane na mestu.`, "Tako se lahko telo odbije od zelo težkega. Pri enakih masah bi se gibalna količina obrnila, torej se ne bi ohranila."],
            [`${OB} se gibljeta naprej, ${krogla ? "prva" : "prvi"} počasneje od ${krogla ? "druge" : "drugega"}.`, "To velja, ko je prvo telo težje od drugega. Pri enakih masah iz ohranitve gibalne količine in kinetične energije sledi, da se prvo telo ustavi."],
            [`${P1} obmiruje, ${D2} se giblje s hitrostjo ${plain(2 * v)} m/s.`, "Potem bi imelo drugo telo dvakrat večjo gibalno količino, kot jo je imelo prvo pred trkom; gibalna količina se ne bi ohranila."],
          ]),
          "Zapiši ohranitev gibalne količine in pravilo relativne hitrosti za enaki masi, ko drugo telo miruje.",
          [dat("v_1", tx(v), "m/s"), "\\text{masi} = \\text{enaki}"],
          ["v_1'", "v_2'"],
          [OHR, REL],
          ["Ohranitev gibalne količine pri enakih masah: $v_1 = v_1' + v_2'$.", "Pravilo relativne hitrosti: $v_1 = v_2' - v_1'$.", "Seštejemo: $v_2' = v_1$, zato je $v_1' = 0$. Telesi si izmenjata hitrosti.", `Pravilno: ${ok}`],
        );
      }
      if (Q === "stena") {
        const v = r.int(3, 12);
        const mk = r.pick([5, 6, 7]);
        const ok = `Odbije se nazaj s skoraj enako veliko hitrostjo, približno ${plain(v)} m/s; krogla se skoraj ne premakne.`;
        const w1 = ((0.0027 - mk) / (0.0027 + mk)) * v;
        return T(
          `Žogica za namizni tenis z maso $2{,}7\\ \\mathrm{g}$ s hitrostjo $${v}\\ \\mathrm{m/s}$ čelno in prožno zadene mirujočo kroglo za kegljanje z maso $${mk}\\ \\mathrm{kg}$. Kaj se zgodi z žogico?`,
          choiceU(ok, [
            [`Obmiruje, krogla pa se začne gibati s hitrostjo ${plain(v)} m/s.`, "Telesi si izmenjata hitrosti le pri enakih masah. Krogla s tako hitrostjo bi imela več tisočkrat večjo gibalno količino, kot jo je imela žogica."],
            ["Nadaljuje naprej s skoraj enako hitrostjo, krogla pa odleti s skoraj dvojno hitrostjo žogice.", "To se zgodi, ko težko telo zadene lahko. Tu je obratno: lahka žogica zadene težko kroglo."],
            ["Žogica in krogla se gibljeta naprej skupaj z zelo majhno hitrostjo.", "Skupaj se telesi gibljeta le, če se sprimeta. Pri prožnem trku se razideta in žogica se odbije."],
            ["Odbije se nazaj s polovično hitrostjo, ker polovico kinetične energije prejme krogla.", "Zelo težka krogla dobi le majhno hitrost in zato skoraj nič kinetične energije. Žogica obdrži skoraj vso energijo."],
          ]),
          "Uporabi izraz za hitrost prvega telesa po prožnem trku z mirujočim telesom in premisli, kaj se zgodi, ko je drugo telo veliko težje.",
          [dat("m_1", "2{,}7", "g"), dat("m_2", mk, "kg"), dat("v_1", v, "m/s")],
          ["v_1'"],
          ["v_1' = \\frac{m_1 - m_2}{m_1 + m_2}\\,v_1"],
          [`$v_1' = \\frac{0{,}0027 - ${mk}}{0{,}0027 + ${mk}} \\cdot ${v}\\ \\mathrm{m/s} ${res(w1, 2, "m/s")}$`, "Žogica se odbije skoraj kot od stene; krogla dobi zelo majhno hitrost.", `Pravilno: ${ok}`],
        );
      }
      if (Q === "ohranjene") {
        const vag = r.next() < 0.5;
        if (vag) {
          const ok = "Gibalna količina se ohrani, del kinetične energije pa se pretvori v notranjo energijo.";
          return T(
            "Vagon zapelje v mirujoč vagon na vodoravnem tiru, sklopki se zaskočita in vagona nadaljujeta skupaj. Kaj velja za ta trk? Trenje med kratkim trkom zanemari.",
            choiceU(ok, [
              ["Ohranita se gibalna količina in kinetična energija.", "Kinetična energija se ohrani le pri prožnem trku. Ko se vagona speta, se del energije porabi za deformacijo in segrevanje."],
              ["Ohrani se kinetična energija, gibalna količina pa ne.", "Obratno: gibalna količina se ohrani pri vsakem trku, kinetična energija pri sprijetju ne."],
              ["Ne ohrani se nobena, ker se vagona po trku gibljeta skupaj.", "Med trkom delujejo le notranje sile med vagonoma, zato se gibalna količina ohrani tudi pri sprijetju."],
            ]),
            "Katera količina se ohrani pri vsakem trku in katera le pri prožnem?",
            ["\\text{trk} = \\text{vagona se speta}"],
            ["\\text{ohranjene količine}"],
            [OHR, "W_k = \\frac{m v^2}{2}"],
            ["Med trkom delujeta le nasprotno enaki notranji sili, zato se gibalna količina ohrani.", "Trk, pri katerem se telesi sprimeta, je neprožen: del kinetične energije se pretvori v notranjo.", `Pravilno: ${ok}`],
          );
        }
        const ok = "Gibalna količina se ohrani pri vsakem trku, kinetična energija pa le pri prožnem.";
        return T(
          "Dve telesi trčita, zunanje sile med kratkim trkom lahko zanemarimo. Katera trditev je pravilna?",
          choiceU(ok, [
            ["Kinetična energija se ohrani pri vsakem trku, gibalna količina pa le pri prožnem.", "Obratno: sili med telesoma sta nasprotno enaki, zato se gibalna količina ohrani vedno; kinetična energija se pri neprožnem trku delno pretvori v notranjo."],
            ["Pri prožnem trku se ohrani hitrost vsakega telesa posebej.", "Hitrosti teles se pri trku spremenita. Ohranita se vsota gibalnih količin in vsota kinetičnih energij."],
            ["Pri neprožnem trku se ne ohrani nobena od obeh količin.", "Gibalna količina se ohrani pri vsakem trku, ker med trkom delujejo le notranje sile med telesoma."],
            ["Pri prožnem trku se ohrani le kinetična energija, gibalna količina pa ne.", "Gibalna količina se ohrani pri vsakem trku, tudi pri prožnem; prožni trk ohrani še kinetično energijo."],
          ]),
          "Premisli, kakšni sta sili, s katerima telesi delujeta drugo na drugo, in kam gre energija pri deformaciji.",
          ["\\text{zunanje sile} = \\text{zanemarljive}"],
          ["\\text{ohranjene količine}"],
          [OHR, "W_k = \\frac{m v^2}{2}"],
          ["Sili med telesoma sta po 3. Newtonovem zakonu nasprotno enaki, zato se gibalna količina ohrani pri vsakem trku.", "Kinetična energija se ohrani le pri prožnem trku; pri neprožnem se del pretvori v notranjo energijo.", `Pravilno: ${ok}`],
        );
      }
      if (Q === "smerdp") {
        const tla = r.next() < 0.5;
        const a = r.pick([25, 30, 35, 40, 50, 55, 60]);
        const ok = tla ? "Navpično navzgor, pravokotno od tal." : "Pravokotno od stene.";
        return T(
          tla
            ? `Žoga prileti na tla pod kotom $${deg(a)}$ glede na tla in se prožno odbije z enako veliko hitrostjo pod enakim kotom. Trenje zanemari. Kam kaže sprememba gibalne količine žoge?`
            : `Žoga prileti v steno pod kotom $${deg(a)}$ glede na steno in se prožno odbije z enako veliko hitrostjo pod enakim kotom. Trenje zanemari. Kam kaže sprememba gibalne količine žoge?`,
          choiceU(ok, [
            ["V smeri gibanja žoge pred odbojem.", "Sprememba gibalne količine ima smer sunka sile, ne smer gibanja. Podlaga deluje na žogo le pravokotno nanjo."],
            ["V smeri gibanja žoge po odboju.", "To je smer p′, ne razlike p′ − p."],
            [tla ? "Navpično navzdol, proti tlom." : "Pravokotno proti steni.", "Proti podlagi je kazala pravokotna komponenta pred odbojem. Sprememba gre od p do p′, torej stran od podlage."],
            [tla ? "Vodoravno, vzporedno s tlemi." : "Vzporedno s steno.", "Vzporedna komponenta hitrosti se pri odboju ne spremeni, zato v tej smeri ni spremembe gibalne količine."],
            ["Nikamor, ker je sprememba nič.", "Velikost hitrosti ostane enaka, smer pa se spremeni; razlika vektorjev p′ − p zato ni nič."],
          ]),
          "Nariši p in p′ iz iste točke. Sprememba gre od konice p do konice p′.",
          [dat("\\alpha", deg(a)), "\\text{odboj} = \\text{prožen}"],
          ["\\text{smer } \\Delta\\vec p"],
          [IZREK, "\\Delta\\vec p = m\\,\\vec v' - m\\,\\vec v"],
          ["Vzporedna komponenta hitrosti se ne spremeni, pravokotna se obrne.", `Zato $\\Delta\\vec p$ kaže pravokotno na podlago, stran od nje; v to smer deluje tudi sila ${tla ? "tal" : "stene"}.`, `Pravilno: ${ok}`],
        );
      }
      if (Q === "kot90") {
        if (level === 3) {
          const th = r.pick([20, 25, 30, 35, 40, 50, 55, 60, 65, 70]);
          const ok = `Pod kotom ${90 - th}° na drugo stran prvotne smeri.`;
          return T(
            `Biljardna krogla poševno (ne čelno) in prožno zadene mirujočo enako kroglo. Prva krogla po trku nadaljuje pod kotom $${deg(th)}$ glede na prvotno smer. Pod kolikšnim kotom glede na prvotno smer odleti druga krogla? Vrtenje krogel zanemari.`,
            choiceU(ok, [
              [`Pod kotom ${90 - th}° na isto stran prvotne smeri kot prva krogla.`, "Pravokotno na prvotno smer je bila gibalna količina pred trkom nič, zato imata krogli po trku nasprotni pravokotni komponenti in odletita na nasprotni strani."],
              [`Pod kotom ${th}° na drugo stran prvotne smeri.`, `Enaka odklona bi dala med potema kot ${2 * th}°. Pri prožnem trku enakih mas poti oklepata pravi kot, zato je odklon druge krogle 90° − ${th}°.`],
              [`Pod kotom ${180 - th}° na drugo stran prvotne smeri.`, "Pri tem kotu bi druga krogla letela nazaj, med potema pa bi bil kot 180°. Poti oklepata pravi kot, zato krogla odleti naprej."],
            ]),
            "Pri prožnem trku enakih mas, ko druga krogla miruje, poti po trku oklepata poseben kot. Pomisli tudi, na kateri strani prvotne smeri mora biti druga krogla.",
            [dat("\\alpha_1", deg(th)), "\\text{masi} = \\text{enaki}"],
            ["\\alpha_2"],
            ["\\vec v_1 = \\vec v_1' + \\vec v_2'", "v_1^2 = v_1'^2 + v_2'^2"],
            ["Pri enakih masah velja vektorsko $\\vec v_1 = \\vec v_1' + \\vec v_2'$, iz ohranitve energije pa $v_1^2 = v_1'^2 + v_2'^2$.", "Trikotnik hitrosti izpolnjuje Pitagorov izrek, zato sta $\\vec v_1'$ in $\\vec v_2'$ pravokotna.", `Druga krogla odleti pod kotom $90^\\circ - ${deg(th)} = ${deg(90 - th)}$ na drugo stran prvotne smeri, da se pravokotni komponenti gibalne količine izničita.`, `Pravilno: ${ok}`],
          );
        }
        const v = r.int(5, 25) / 10;
        const ok = "90°";
        const PIT = "Pri enakih masah iz ohranitve gibalne količine in kinetične energije sledi v₁² = v₁′² + v₂′². To je Pitagorov izrek, zato sta hitrosti po trku pravokotni.";
        return T(
          `Biljardna krogla s hitrostjo $${qty(tx(v), "m/s")}$ poševno (ne čelno) in prožno zadene mirujočo enako kroglo. Kolikšen kot oklepata poti krogel tik po trku? Vrtenje krogel zanemari.`,
          choiceU(ok, [
            ["0°, krogli se gibljeta skupaj.", "Skupaj se krogli gibljeta le, če se sprimeta; tak trk ni prožen."],
            ["45°", PIT],
            ["180°, krogli odletita v nasprotnih smereh.", PIT],
            ["Odvisno od hitrosti prve krogle.", "Pravi kot sledi iz enakih mas, prožnosti in mirovanja druge krogle, ne glede na hitrost."],
          ]),
          "Zapiši ohranitev gibalne količine kot vektorsko vsoto hitrosti (masi sta enaki) in ohranitev kinetične energije. Kateri izrek iz geometrije opisuje tak trikotnik?",
          [dat("v_1", tx(v), "m/s"), "\\text{masi} = \\text{enaki}"],
          ["\\text{kot med potema}"],
          ["\\vec v_1 = \\vec v_1' + \\vec v_2'", "v_1^2 = v_1'^2 + v_2'^2"],
          ["Masi sta enaki, zato se pri gibalni količini krajšata: $\\vec v_1 = \\vec v_1' + \\vec v_2'$.", "Iz kinetične energije: $v_1^2 = v_1'^2 + v_2'^2$.", "Trikotnik hitrosti izpolnjuje Pitagorov izrek, zato je kot med $\\vec v_1'$ in $\\vec v_2'$ pravi.", `Pravilno: ${ok}`],
        );
      }
      // relativna hitrost: hitrost razmikanja po prožnem trku je enaka hitrosti približevanja
      const a1 = r.int(2, 9) / 10;
      let a2 = r.int(1, 8) / 10;
      if (a1 === a2) a2 = a2 + 0.1 > 0.9 ? a2 - 0.1 : a2 + 0.1;
      a2 = roundHalfUp(a2, 1);
      const vs = roundHalfUp(a1 + a2, 1);
      const ok = `${plain(vs)} m/s`;
      return T(
        `Na zračni drči se drsnik A giblje v desno s hitrostjo $${qty(tx(a1), "m/s")}$, naproti mu prihaja drsnik B s hitrostjo $${qty(tx(a2), "m/s")}$. Drsnika trčita prožno. S kolikšno hitrostjo se razmikata po trku? Mas drsnikov ne poznaš.`,
        choiceU(ok, [
          [`${plain(roundHalfUp(Math.abs(a1 - a2), 1))} m/s`, "Drsnika se gibljeta drug proti drugemu, zato se hitrosti pri približevanju seštejeta: hitrost drsnika B je negativna, zato je v₁ − v₂ vsota obeh velikosti."],
          ["0 m/s, ker se po trku gibljeta skupaj.", "Skupaj se telesi gibljeta le po neprožnem trku, ko se sprimeta. Pri prožnem trku se razmikata."],
          ["Brez mas drsnikov tega ni mogoče izračunati.", "Pravilo relativne hitrosti velja za vsak prožni trk na premici, ne glede na masi: hitrost razmikanja je enaka hitrosti približevanja."],
          [`${plain(roundHalfUp(vs / 2, 2))} m/s`, "Hitrost razmikanja ni polovica hitrosti približevanja. Pri prožnem trku sta enaki."],
        ]),
        "Pri prožnem trku na premici velja preprosto pravilo, ki povezuje hitrost približevanja pred trkom in hitrost razmikanja po njem.",
        [`${dat("v_A", tx(a1), "m/s")}\\ \\text{v desno}`, `${dat("v_B", tx(a2), "m/s")}\\ \\text{v levo}`],
        ["v_2' - v_1'"],
        [REL],
        [`Desno je pozitivno; drsnik A je telo 1, drsnik B telo 2: $v_1 = ${qty(tx(a1), "m/s")}$, $v_2 = ${qty(tx(-a2), "m/s")}$.`, `Hitrost približevanja: $v_1 - v_2 = ${tx(a1)} - (${tx(-a2)})\\ \\mathrm{m/s} = ${qty(tx(vs), "m/s")}$`, "Pri prožnem trku je hitrost razmikanja enaka hitrosti približevanja.", `Pravilno: ${ok}`],
      );
    },
  },
];
