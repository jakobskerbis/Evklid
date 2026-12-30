// Dodatne oblike nalog za fiziko v OŠ (in 1. letniku gimnazije, kjer imajo teme isti generator). Generatorji teza,
// hitrost, pospesek, newton2 in energija v fiz.js so imeli na kaki ravni samo eno obliko naloge; tu dobijo poleg njih
// še »…-oblike« z drugačnimi nalogami iste teme in ravni. Račun izvede koda; rešitev ga prikaže, preverita pa ga
// lesson-math in SymPy (status generatorjev).
import { verbOf } from "../rng.js";
import { stevilo, izberi, tx, eqs, qty, dat, res, G, G_TEX } from "./oblike-pomocniki.js";

const lvl = (l) => Math.min(3, Math.max(1, l || 1));
const gData = dat("g", G_TEX, "N/kg");

// ------------------------------------------------------------ teža in sila
const TEZA = {
  1: [
    (r) => {
      const m1 = r.int(1, 30);
      const m2 = r.int(1, 30);
      const W = (m1 + m2) * G;
      return stevilo({
        text: `Na vzmetno tehtnico obesimo telo z maso $${m1}\\ \\mathrm{kg}$ in še telo z maso $${m2}\\ \\mathrm{kg}$. Kolikšno težo kaže tehtnica? Uporabi $g = ${G_TEX}\\ \\mathrm{N/kg}$ in zaokroži na eno decimalko.`,
        value: W,
        unit: "N",
        decimals: 1,
        mistakes: [
          [m1 + m2, "To je skupna masa; težo dobiš, ko jo pomnožiš z g."],
          [(m1 + m2) / G, "Težo dobiš z množenjem mase z g, ne z deljenjem."],
        ],
        hint: "Mase se seštejejo; težo dobiš iz skupne mase: $F_g = m \\cdot g$.",
        given: [dat("m_1", m1, "kg"), dat("m_2", m2, "kg"), gData],
        find: ["F_g"],
        formula: ["m = m_1 + m_2", "F_g = m \\cdot g"],
        solution: `$m = ${qty(m1, "kg")} + ${qty(m2, "kg")} = ${qty(m1 + m2, "kg")}$\n${eqs("F_g", "m \\cdot g", `${qty(m1 + m2, "kg")} \\cdot ${qty(G_TEX, "N/kg")}`, res(W, 1, "N"))}`,
      });
    },
    (r) => {
      const m = r.int(50, 110);
      const gl = 1.62;
      const W = m * gl;
      return stevilo({
        text: `Astronavt ima maso $${m}\\ \\mathrm{kg}$. Kolikšna je njegova teža na Luni, kjer je težnostni pospešek $g_L = 1{,}62\\ \\mathrm{N/kg}$? Zaokroži na eno decimalko.`,
        value: W,
        unit: "N",
        decimals: 1,
        mistakes: [
          [m * G, "To je teža na Zemlji; na Luni je težnostni pospešek manjši."],
          [m, "Masa ni teža: pomnoži jo še z $g_L$."],
          [m / gl, "Težo dobiš z množenjem mase z g, ne z deljenjem."],
        ],
        hint: "$F_g = m \\cdot g_L$. Masa je povsod enaka, teža pa je odvisna od težnostnega pospeška kraja.",
        given: [dat("m", m, "kg"), dat("g_L", "1{,}62", "N/kg")],
        find: ["F_g"],
        formula: "F_g = m \\cdot g_L",
        solution: eqs("F_g", "m \\cdot g_L", `${qty(m, "kg")} \\cdot ${qty("1{,}62", "N/kg")}`, res(W, 1, "N")),
      });
    },
  ],
  2: [
    (r) => {
      const m = r.int(10, 90) * 10;
      const gm = 3.71;
      const W = m * gm;
      return stevilo({
        text: `Raziskovalno vozilo ima maso $${m}\\ \\mathrm{kg}$. Kolikšna je njegova teža na Marsu, kjer je težnostni pospešek $g_M = 3{,}71\\ \\mathrm{N/kg}$? Zaokroži na eno decimalko.`,
        value: W,
        unit: "N",
        decimals: 1,
        mistakes: [
          [m * G, "To je teža na Zemlji; na Marsu je težnostni pospešek manjši."],
          [m / gm, "Težo dobiš z množenjem mase z g, ne z deljenjem."],
        ],
        hint: "$F_g = m \\cdot g_M$.",
        given: [dat("m", m, "kg"), dat("g_M", "3{,}71", "N/kg")],
        find: ["F_g"],
        formula: "F_g = m \\cdot g_M",
        solution: eqs("F_g", "m \\cdot g_M", `${qty(m, "kg")} \\cdot ${qty("3{,}71", "N/kg")}`, res(W, 1, "N")),
      });
    },
    (r) => {
      const F1 = r.int(1, 5);
      const x1 = r.int(2, 8);
      const F2 = r.int(F1 + 1, 12);
      const x2 = (x1 * F2) / F1;
      return stevilo({
        text: `Vzmet se pod težo $${F1}\\ \\mathrm{N}$ raztegne za $${x1}\\ \\mathrm{cm}$. Za koliko se raztegne pod težo $${F2}\\ \\mathrm{N}$? Zaokroži na eno decimalko.`,
        value: x2,
        unit: "cm",
        decimals: 1,
        mistakes: [
          [x1 + (F2 - F1), "Raztezek je sorazmeren s silo: $\\dfrac{x_2}{x_1} = \\dfrac{F_2}{F_1}$, ne razlika."],
          [(x1 * F1) / F2, "Večja sila raztegne vzmet bolj, zato razmerje obrni."],
        ],
        hint: "Raztezek vzmeti je sorazmeren s silo: $\\dfrac{x_2}{x_1} = \\dfrac{F_2}{F_1}$.",
        given: [dat("F_1", F1, "N"), dat("x_1", x1, "cm"), dat("F_2", F2, "N")],
        find: ["x_2"],
        formula: "x_2 = x_1 \\cdot \\dfrac{F_2}{F_1}",
        solution: eqs("x_2", "x_1 \\cdot \\dfrac{F_2}{F_1}", `${qty(x1, "cm")} \\cdot \\dfrac{${F2}}{${F1}}`, res(x2, 1, "cm")),
      });
    },
  ],
  3: [
    (r) => {
      const W = r.int(20, 900);
      const gl = 1.62;
      const WL = (W / G) * gl;
      return stevilo({
        text: `Telo ima na Zemlji težo $${W}\\ \\mathrm{N}$. Kolikšna je njegova teža na Luni, kjer je $g_L = 1{,}62\\ \\mathrm{N/kg}$? Uporabi $g = ${G_TEX}\\ \\mathrm{N/kg}$ in zaokroži na eno decimalko.`,
        value: WL,
        unit: "N",
        decimals: 1,
        mistakes: [
          [W - (G - gl), "Teža se ne zmanjša za razliko težnostnih pospeškov: najprej izračunaj maso."],
          [W * G / gl, "Maso dobiš tako, da težo deliš z g, nato jo pomnožiš z $g_L$."],
          [W / G, "To je masa v kilogramih; pomnoži jo še z $g_L$."],
        ],
        hint: "Najprej izračunaj maso (ta je povsod enaka): $m = \\dfrac{F_g}{g}$, nato težo na Luni $F_L = m \\cdot g_L$.",
        given: [dat("F_g", W, "N"), gData, dat("g_L", "1{,}62", "N/kg")],
        find: ["F_L"],
        formula: ["m = \\dfrac{F_g}{g}", "F_L = m \\cdot g_L"],
        solution: `$m = \\dfrac{${qty(W, "N")}}{${qty(G_TEX, "N/kg")}} = ${qty(tx(W / G, 4), "kg")}$\n${eqs("F_L", "m \\cdot g_L", `${qty(tx(W / G, 4), "kg")} \\cdot ${qty("1{,}62", "N/kg")}`, res(WL, 1, "N"))}`,
      });
    },
    (r) => {
      const W = r.int(50, 900);
      const gm = 3.71;
      const m = W / gm;
      return stevilo({
        text: `Na Marsu ($g_M = 3{,}71\\ \\mathrm{N/kg}$) ima telo težo $${W}\\ \\mathrm{N}$. Kolikšna je njegova masa? Zaokroži na eno decimalko.`,
        value: m,
        unit: "kg",
        decimals: 1,
        mistakes: [
          [W / G, "Na Marsu je težnostni pospešek $g_M$, ne $g$ za Zemljo."],
          [W * gm, "Maso dobiš tako, da težo deliš s težnostnim pospeškom."],
        ],
        hint: "$F_g = m \\cdot g_M$, zato $m = \\dfrac{F_g}{g_M}$.",
        given: [dat("F_g", W, "N"), dat("g_M", "3{,}71", "N/kg")],
        find: ["m"],
        formula: "m = \\dfrac{F_g}{g_M}",
        solution: eqs("m", "\\dfrac{F_g}{g_M}", `\\dfrac{${qty(W, "N")}}{${qty("3{,}71", "N/kg")}}`, res(m, 1, "kg")),
      });
    },
  ],
};

// ------------------------------------------------------------ hitrost
const HITROST = {
  1: [
    (r) => {
      const v = r.pick([40, 60, 80, 90, 120]);
      const t = r.int(2, 6);
      return stevilo({
        text: `Avto vozi enakomerno s hitrostjo $${v}\\ \\mathrm{km/h}$. Koliko časa potrebuje za pot $${v * t}\\ \\mathrm{km}$?`,
        value: t,
        unit: "h",
        mistakes: [
          [v * t * v, "Čas dobiš tako, da pot deliš s hitrostjo."],
          [v / (v * t), "Čas je pot, deljena s hitrostjo, ne obratno."],
          [v * t - v, "Čas dobiš z deljenjem, ne z odštevanjem."],
        ],
        hint: "$t = \\dfrac{s}{v}$",
        given: [dat("v", v, "km/h"), dat("s", v * t, "km")],
        find: ["t"],
        formula: "t = \\dfrac{s}{v}",
        solution: eqs("t", "\\dfrac{s}{v}", `\\dfrac{${qty(v * t, "km")}}{${qty(v, "km/h")}}`, res(t, 0, "h")),
      });
    },
    (r) => {
      const v = r.pick([12, 16, 20, 24, 30]);
      const tmin = r.pick([15, 30, 45]);
      const s = (v * tmin) / 60;
      return stevilo({
        text: `Kolesar vozi enakomerno s hitrostjo $${v}\\ \\mathrm{km/h}$. Koliko kilometrov prevozi v $${tmin}$ minutah?`,
        value: s,
        unit: "km",
        decimals: 2,
        mistakes: [
          [v * tmin, "Minute moraš pretvoriti v ure: $\\dfrac{" + tmin + "}{60}\\ \\mathrm{h}$."],
          [v / tmin, "Pot dobiš z množenjem hitrosti in časa, ne z deljenjem."],
        ],
        hint: "Čas v minutah pretvori v ure, nato $s = v \\cdot t$.",
        given: [dat("v", v, "km/h"), dat("t", tmin, "min")],
        find: ["s"],
        formula: ["t = \\dfrac{t_{\\text{min}}}{60}", "s = v \\cdot t"],
        solution: `$t = \\dfrac{${tmin}}{60}\\ \\mathrm{h} = ${qty(tx(tmin / 60, 4), "h")}$\n${eqs("s", "v \\cdot t", `${qty(v, "km/h")} \\cdot ${qty(tx(tmin / 60, 4), "h")}`, res(s, 2, "km"))}`,
      });
    },
  ],
  2: [
    (r) => {
      const v1 = r.pick([10, 15, 20, 25, 30]);
      const v2 = r.pick([10, 15, 20, 25, 30]);
      const t = r.int(1, 4);
      const d = (v1 + v2) * t;
      return stevilo({
        text: `Dva kolesarja se peljeta drug proti drugemu z razdalje $${d}\\ \\mathrm{km}$. Prvi vozi s hitrostjo $${v1}\\ \\mathrm{km/h}$, drugi s $${v2}\\ \\mathrm{km/h}$. Čez koliko ur se srečata?`,
        value: t,
        unit: "h",
        mistakes: [
          [d / v1, "Kolesarja se bližata drug drugemu: razdalja se zmanjšuje z vsoto hitrosti."],
          ...(v1 !== v2 ? [[d / Math.abs(v1 - v2), "Ko se peljeta drug proti drugemu, hitrosti seštej, ne odštej."]] : []),
        ],
        hint: "Razdalja med njima se zmanjšuje z vsoto hitrosti: $t = \\dfrac{d}{v_1 + v_2}$.",
        given: [dat("d", d, "km"), dat("v_1", v1, "km/h"), dat("v_2", v2, "km/h")],
        find: ["t"],
        formula: "t = \\dfrac{d}{v_1 + v_2}",
        solution: eqs("t", "\\dfrac{d}{v_1 + v_2}", `\\dfrac{${qty(d, "km")}}{${qty(v1, "km/h")} + ${qty(v2, "km/h")}}`, `\\dfrac{${qty(d, "km")}}{${qty(v1 + v2, "km/h")}}`, res(t, 0, "h")),
      });
    },
    (r) => {
      const v = r.int(2, 40);
      const kmh = v * 3.6;
      return stevilo({
        text: `Gepard teče s hitrostjo $${v}\\ \\mathrm{m/s}$. Koliko je to v $\\mathrm{km/h}$? Zaokroži na eno decimalko.`,
        value: kmh,
        unit: "km/h",
        decimals: 1,
        mistakes: [
          [v / 3.6, "Pri pretvorbi iz m/s v km/h pomnožiš s 3,6, ne deliš."],
          [v * 60, "To bi bilo, če bi bil čas v minutah; 1 m/s = 3,6 km/h."],
        ],
        hint: "$1\\ \\mathrm{m/s} = 3{,}6\\ \\mathrm{km/h}$.",
        given: [dat("v", v, "m/s")],
        find: ["v"],
        formula: "1\\ \\mathrm{m/s} = 3{,}6\\ \\mathrm{km/h}",
        solution: eqs("v", `${qty(v, "m/s")} \\cdot 3{,}6`, res(kmh, 1, "km/h")),
      });
    },
  ],
  3: [
    (r) => {
      const [v1, v2] = r.pick([[40, 60], [30, 60], [20, 30], [60, 90], [10, 15], [30, 45], [40, 80]]);
      const s = r.pick([60, 120, 180, 240]);
      return stevilo({
        text: `Avto prevozi pot $${s}\\ \\mathrm{km}$. Prvo polovico poti vozi s hitrostjo $${v1}\\ \\mathrm{km/h}$, drugo polovico pa s hitrostjo $${v2}\\ \\mathrm{km/h}$. Kolikšna je povprečna hitrost na celotni poti? Zaokroži na eno decimalko.`,
        value: (2 * v1 * v2) / (v1 + v2),
        unit: "km/h",
        decimals: 1,
        mistakes: [
          [(v1 + v2) / 2, "Povprečna hitrost ni aritmetična sredina hitrosti: z manjšo hitrostjo avto vozi dlje časa. Računaj skupno pot in skupni čas."],
          [v1 + v2, "Hitrosti ne seštevaš: povprečna hitrost je skupna pot, deljena s skupnim časom."],
        ],
        hint: "Povprečna hitrost je skupna pot, deljena s skupnim časom. Izračunaj čas za vsako polovico poti.",
        given: [dat("s", s, "km"), dat("v_1", v1, "km/h"), dat("v_2", v2, "km/h")],
        find: ["v_p"],
        formula: ["t_1 = \\dfrac{s/2}{v_1}", "t_2 = \\dfrac{s/2}{v_2}", "v_p = \\dfrac{s}{t_1 + t_2}"],
        solution: `$t_1 = \\dfrac{${s / 2}}{${v1}}\\ \\mathrm{h} = ${qty(tx(s / 2 / v1, 4), "h")}$\n$t_2 = \\dfrac{${s / 2}}{${v2}}\\ \\mathrm{h} = ${qty(tx(s / 2 / v2, 4), "h")}$\n${eqs("v_p", "\\dfrac{s}{t_1 + t_2}", `\\dfrac{${qty(s, "km")}}{${qty(tx(s / 2 / v1 + s / 2 / v2, 4), "h")}}`, res((2 * v1 * v2) / (v1 + v2), 1, "km/h"))}`,
      });
    },
    (r) => {
      const dv = r.pick([5, 10, 15, 20]);
      const v2 = r.pick([40, 50, 60, 70]);
      const t = r.int(1, 4);
      const d = dv * t;
      return stevilo({
        text: `Tovornjak vozi s hitrostjo $${v2}\\ \\mathrm{km/h}$. Za njim, $${d}\\ \\mathrm{km}$ zadaj, vozi avto, ki vozi s hitrostjo $${v2 + dv}\\ \\mathrm{km/h}$. Čez koliko ur avto dohiti tovornjak?`,
        value: t,
        unit: "h",
        mistakes: [
          [d / (2 * v2 + dv), "Pri dohitevanju se razdalja zmanjšuje z razliko hitrosti, ne z vsoto."],
          [d / v2, "Razdalja se zmanjšuje z razliko hitrosti, ne s hitrostjo tovornjaka."],
        ],
        hint: "Razdalja med njima se zmanjšuje z razliko hitrosti: $t = \\dfrac{d}{v_1 - v_2}$.",
        given: [dat("d", d, "km"), dat("v_1", v2 + dv, "km/h"), dat("v_2", v2, "km/h")],
        find: ["t"],
        formula: "t = \\dfrac{d}{v_1 - v_2}",
        solution: eqs("t", "\\dfrac{d}{v_1 - v_2}", `\\dfrac{${qty(d, "km")}}{${qty(v2 + dv, "km/h")} - ${qty(v2, "km/h")}}`, `\\dfrac{${qty(d, "km")}}{${qty(dv, "km/h")}}`, res(t, 0, "h")),
      });
    },
  ],
};

// ------------------------------------------------------------ pospešek
const POSPESEK = {
  1: [
    (r) => {
      const a = r.int(1, 4);
      const t = r.int(2, 8);
      return stevilo({
        text: `Avto spelje iz mirovanja in v $${t}\\ \\mathrm{s}$ doseže hitrost $${a * t}\\ \\mathrm{m/s}$. Kolikšen je njegov pospešek?`,
        value: a,
        unit: "m/s²",
        mistakes: [
          [a * t * t, "Pospešek dobiš z deljenjem spremembe hitrosti s časom, ne z množenjem."],
          [a * t - t, "Pospešek je količnik $\\dfrac{\\Delta v}{t}$."],
        ],
        hint: "$a = \\dfrac{\\Delta v}{t}$",
        given: [dat("v", a * t, "m/s"), dat("t", t, "s")],
        find: ["a"],
        formula: "a = \\dfrac{\\Delta v}{t}",
        solution: eqs("a", "\\dfrac{\\Delta v}{t}", `\\dfrac{${qty(a * t, "m/s")}}{${qty(t, "s")}}`, res(a, 0, "m/s^2")),
      });
    },
    (r) => {
      const a = r.int(1, 5);
      const t = r.int(3, 12);
      return stevilo({
        text: `Motor spelje iz mirovanja s pospeškom $${a}\\ \\mathrm{m/s^2}$. Po koliko sekundah doseže hitrost $${a * t}\\ \\mathrm{m/s}$?`,
        value: t,
        unit: "s",
        mistakes: [
          [a * a * t, "Čas dobiš tako, da hitrost deliš s pospeškom."],
          [a * t, "To je hitrost; čas dobiš tako, da hitrost deliš s pospeškom."],
        ],
        hint: "Iz $v = a \\cdot t$ izrazi čas: $t = \\dfrac{v}{a}$.",
        given: [dat("a", a, "m/s^2"), dat("v", a * t, "m/s")],
        find: ["t"],
        formula: "t = \\dfrac{v}{a}",
        solution: eqs("t", "\\dfrac{v}{a}", `\\dfrac{${qty(a * t, "m/s")}}{${qty(a, "m/s^2")}}`, res(t, 0, "s")),
      });
    },
  ],
  2: [
    (r) => {
      const a = r.int(2, 8);
      const t = r.int(2, 8);
      return stevilo({
        text: `Avto vozi s hitrostjo $${a * t}\\ \\mathrm{m/s}$ in enakomerno zavira z zaviranjem $${a}\\ \\mathrm{m/s^2}$. Čez koliko sekund se ustavi?`,
        value: t,
        unit: "s",
        mistakes: [
          [a * t * a, "Čas dobiš tako, da začetno hitrost deliš z zaviranjem."],
          [a / (a * t), "Količnik je obrnjen: začetno hitrost deliš z zaviranjem, ne obratno."],
        ],
        hint: "Hitrost pade na 0: $t = \\dfrac{v_0}{a}$.",
        given: [dat("v_0", a * t, "m/s"), dat("a", a, "m/s^2")],
        find: ["t"],
        formula: "t = \\dfrac{v_0}{a}",
        solution: eqs("t", "\\dfrac{v_0}{a}", `\\dfrac{${qty(a * t, "m/s")}}{${qty(a, "m/s^2")}}`, res(t, 0, "s")),
      });
    },
    (r) => {
      const kmh = r.pick([36, 54, 72, 90, 108]);
      const t = r.pick([20, 25, 30, 40, 50, 60]);
      const a = kmh / 3.6 / t;
      return stevilo({
        text: `Vlak spelje iz mirovanja in v $${t}\\ \\mathrm{s}$ doseže hitrost $${kmh}\\ \\mathrm{km/h}$. Kolikšen je njegov povprečni pospešek? Zaokroži na dve decimalki.`,
        value: a,
        unit: "m/s²",
        decimals: 2,
        mistakes: [
          [kmh / t, "Hitrost moraš najprej pretvoriti v m/s: $v = \\dfrac{" + kmh + "}{3{,}6}\\ \\mathrm{m/s}$."],
          [(kmh / 3.6) * t, "Pospešek je količnik $\\dfrac{v}{t}$, ne zmnožek."],
        ],
        hint: "Hitrost pretvori v m/s (deli s 3,6), nato $a = \\dfrac{v}{t}$.",
        given: [dat("v", kmh, "km/h"), dat("t", t, "s")],
        find: ["a"],
        formula: ["v\\ [\\mathrm{m/s}] = \\dfrac{v\\ [\\mathrm{km/h}]}{3{,}6}", "a = \\dfrac{v}{t}"],
        solution: `$v = \\dfrac{${kmh}}{3{,}6}\\ \\mathrm{m/s} = ${qty(tx(kmh / 3.6), "m/s")}$\n${eqs("a", "\\dfrac{v}{t}", `\\dfrac{${qty(tx(kmh / 3.6), "m/s")}}{${qty(t, "s")}}`, res(a, 2, "m/s^2"))}`,
      });
    },
  ],
  3: [
    (r) => {
      const v0 = r.int(8, 30);
      const a = r.int(2, 8);
      const s = (v0 * v0) / (2 * a);
      return stevilo({
        text: `Avto vozi s hitrostjo $${v0}\\ \\mathrm{m/s}$ in enakomerno zavira z zaviranjem $${a}\\ \\mathrm{m/s^2}$ do ustavitve. Kolikšna je zavorna pot? Zaokroži na eno decimalko.`,
        value: s,
        unit: "m",
        decimals: 1,
        mistakes: [
          [(v0 * v0) / a, "Pozabil si faktor 2 v imenovalcu: $s = \\dfrac{v_0^2}{2a}$."],
          [v0 / a, "To je čas zaviranja, ne pot."],
          [v0 * a, "Pot dobiš iz $s = \\dfrac{v_0^2}{2a}$."],
        ],
        hint: "Pri enakomernem zaviranju do ustavitve je $v_0^2 = 2 a s$.",
        given: [dat("v_0", v0, "m/s"), dat("a", a, "m/s^2")],
        find: ["s"],
        formula: "s = \\dfrac{v_0^2}{2 \\cdot a}",
        solution: eqs("s", "\\dfrac{v_0^2}{2 \\cdot a}", `\\dfrac{(${qty(v0, "m/s")})^2}{2 \\cdot ${qty(a, "m/s^2")}}`, res(s, 1, "m")),
      });
    },
    (r) => {
      const a = r.pick([2, 4, 5, 8, 10]);
      const s = r.int(10, 200);
      const v = Math.sqrt(2 * a * s);
      return stevilo({
        text: `Telo spelje iz mirovanja s stalnim pospeškom $${a}\\ \\mathrm{m/s^2}$. S kolikšno hitrostjo se giblje, ko opravi pot $${s}\\ \\mathrm{m}$? Zaokroži na eno decimalko.`,
        value: v,
        unit: "m/s",
        decimals: 1,
        mistakes: [
          [2 * a * s, "To je $v^2$; izračunati moraš še koren."],
          [Math.sqrt(a * s), "Pozabil si faktor 2: $v^2 = 2 a s$."],
          [a * s, "Hitrost ni zmnožek pospeška in poti: $v = \\sqrt{2 a s}$."],
        ],
        hint: "Iz mirovanja velja $v^2 = 2 a s$.",
        given: [dat("a", a, "m/s^2"), dat("s", s, "m")],
        find: ["v"],
        formula: "v = \\sqrt{2 \\cdot a \\cdot s}",
        solution: eqs("v", "\\sqrt{2 \\cdot a \\cdot s}", `\\sqrt{2 \\cdot ${qty(a, "m/s^2")} \\cdot ${qty(s, "m")}}`, res(v, 1, "m/s")),
      });
    },
  ],
};

// ------------------------------------------------------------ drugi Newtonov zakon
const NEWTON2 = {
  1: [
    (r) => {
      const m = r.int(2, 40);
      const F = r.int(5, 200);
      const a = F / m;
      return stevilo({
        text: `Na telo z maso $${m}\\ \\mathrm{kg}$ deluje rezultanta sil $${F}\\ \\mathrm{N}$. Kolikšen je pospešek telesa? Zaokroži na dve decimalki.`,
        value: a,
        unit: "m/s²",
        decimals: 2,
        mistakes: [
          [F * m, "Pospešek dobiš z deljenjem sile z maso, ne z množenjem."],
          [m / F, "Pospešek je sila, deljena z maso, ne obratno."],
        ],
        hint: "$F = m \\cdot a$, zato $a = \\dfrac{F}{m}$.",
        given: [dat("F", F, "N"), dat("m", m, "kg")],
        find: ["a"],
        formula: "a = \\dfrac{F}{m}",
        solution: eqs("a", "\\dfrac{F}{m}", `\\dfrac{${qty(F, "N")}}{${qty(m, "kg")}}`, res(a, 2, "m/s^2")),
      });
    },
    (r) => {
      const a = r.int(2, 8);
      const F = a * r.int(3, 40);
      return stevilo({
        text: `Telo pospešuje s pospeškom $${a}\\ \\mathrm{m/s^2}$ zaradi rezultante sil $${F}\\ \\mathrm{N}$. Kolikšna je masa telesa?`,
        value: F / a,
        unit: "kg",
        mistakes: [
          [F * a, "Maso dobiš z deljenjem sile s pospeškom, ne z množenjem."],
          [a / F, "Masa je sila, deljena s pospeškom."],
        ],
        hint: "$F = m \\cdot a$, zato $m = \\dfrac{F}{a}$.",
        given: [dat("F", F, "N"), dat("a", a, "m/s^2")],
        find: ["m"],
        formula: "m = \\dfrac{F}{a}",
        solution: eqs("m", "\\dfrac{F}{a}", `\\dfrac{${qty(F, "N")}}{${qty(a, "m/s^2")}}`, res(F / a, 0, "kg")),
      });
    },
  ],
  2: [
    (r) => {
      const [x, y, z] = r.pick([[3, 4, 5], [6, 8, 10], [5, 12, 13], [9, 12, 15], [8, 15, 17]]);
      return stevilo({
        text: `Na telo delujeta dve med seboj pravokotni sili: $${x}\\ \\mathrm{N}$ in $${y}\\ \\mathrm{N}$. Kolikšna je velikost rezultante?`,
        value: z,
        unit: "N",
        mistakes: [
          [x + y, "Sili sta pravokotni, zato velikosti ne seštevaš: uporabi Pitagorov izrek."],
          [Math.abs(y - x), "Rezultanta pravokotnih sil je hipotenuza pravokotnega trikotnika, ne razlika."],
        ],
        hint: "Pravokotni sili sta kateti, rezultanta je hipotenuza: $F = \\sqrt{F_1^2 + F_2^2}$.",
        given: [dat("F_1", x, "N"), dat("F_2", y, "N")],
        find: ["F"],
        formula: "F = \\sqrt{F_1^2 + F_2^2}",
        solution: eqs("F", "\\sqrt{F_1^2 + F_2^2}", `\\sqrt{(${qty(x, "N")})^2 + (${qty(y, "N")})^2}`, `\\sqrt{${x * x + y * y}\\ \\mathrm{N^2}}`, res(z, 0, "N")),
      });
    },
    (r) => {
      const m = r.int(2, 30);
      const F = r.int(5, 120);
      const t = r.int(2, 10);
      const v = (F * t) / m;
      return stevilo({
        text: `Na telo z maso $${m}\\ \\mathrm{kg}$, ki miruje, začne delovati stalna rezultanta sil $${F}\\ \\mathrm{N}$. Kolikšno hitrost ima telo po $${t}\\ \\mathrm{s}$? Zaokroži na eno decimalko.`,
        value: v,
        unit: "m/s",
        decimals: 1,
        mistakes: [
          [F / m, "To je pospešek; hitrost dobiš, ko ga pomnožiš s časom."],
          [(F * m) / t, "Najprej izračunaj pospešek $a = \\dfrac{F}{m}$, nato hitrost $v = a \\cdot t$."],
        ],
        hint: "Najprej pospešek $a = \\dfrac{F}{m}$, nato hitrost iz mirovanja $v = a \\cdot t$.",
        given: [dat("m", m, "kg"), dat("F", F, "N"), dat("t", t, "s")],
        find: ["v"],
        formula: ["a = \\dfrac{F}{m}", "v = a \\cdot t"],
        solution: `$a = \\dfrac{${qty(F, "N")}}{${qty(m, "kg")}} = ${qty(tx(F / m, 4), "m/s^2")}$\n${eqs("v", "a \\cdot t", `\\dfrac{${qty(F, "N")}}{${qty(m, "kg")}} \\cdot ${qty(t, "s")}`, res(v, 1, "m/s"))}`,
      });
    },
  ],
  3: [
    (r) => {
      const m = r.int(500, 2000);
      const v = r.int(8, 30);
      const t = r.int(2, 8);
      const F = (m * v) / t;
      return stevilo({
        text: `Avto z maso $${m}\\ \\mathrm{kg}$ se v $${t}\\ \\mathrm{s}$ enakomerno ustavi iz hitrosti $${v}\\ \\mathrm{m/s}$. Kolikšna je velikost zavorne sile? Zaokroži na celo število.`,
        value: F,
        unit: "N",
        decimals: 0,
        mistakes: [
          [v / t, "To je zaviranje (pospešek); zavorno silo dobiš, ko ga pomnožiš z maso."],
          [(m * v) / (t * t), "Pospešek je $\\dfrac{v}{t}$ (en čas): $F = m \\cdot \\dfrac{v}{t}$."],
        ],
        hint: "Zaviranje $a = \\dfrac{v}{t}$, zavorna sila $F = m \\cdot a$.",
        given: [dat("m", m, "kg"), dat("v", v, "m/s"), dat("t", t, "s")],
        find: ["F"],
        formula: ["a = \\dfrac{v}{t}", "F = m \\cdot a"],
        solution: `$a = \\dfrac{${qty(v, "m/s")}}{${qty(t, "s")}} = ${qty(tx(v / t, 4), "m/s^2")}$\n${eqs("F", "m \\cdot a", `${qty(m, "kg")} \\cdot \\dfrac{${qty(v, "m/s")}}{${qty(t, "s")}}`, res(F, 0, "N"))}`,
      });
    },
    (r) => {
      const m = r.int(40, 400);
      const a = r.pick([0.5, 1, 1.5, 2, 2.5]);
      const T = m * (G + a);
      return stevilo({
        text: `Dvigalo z maso $${m}\\ \\mathrm{kg}$ pospešuje navzgor s pospeškom $${tx(a)}\\ \\mathrm{m/s^2}$. Kolikšna je sila vrvi, ki ga vleče? Uporabi $g = ${G_TEX}\\ \\mathrm{m/s^2}$ in zaokroži na celo število.`,
        value: T,
        unit: "N",
        decimals: 0,
        mistakes: [
          [m * G, "To je teža dvigala; vrv mora dodati še silo za pospeševanje."],
          [m * a, "To je le sila za pospeševanje; vrv drži tudi težo dvigala."],
          [m * (G - a), "Dvigalo pospešuje navzgor, zato se sili seštejeta, ne odštejeta."],
        ],
        hint: "Rezultanta navzgor je $F - m g = m a$, zato $F = m (g + a)$.",
        given: [dat("m", m, "kg"), dat("a", tx(a), "m/s^2"), dat("g", G_TEX, "m/s^2")],
        find: ["F"],
        formula: "F = m \\cdot (g + a)",
        solution: eqs("F", "m \\cdot (g + a)", `${qty(m, "kg")} \\cdot (${qty(G_TEX, "m/s^2")} + ${qty(tx(a), "m/s^2")})`, res(T, 0, "N")),
      });
    },
  ],
};

// ------------------------------------------------------------ delo, energija, moč
const DELO = {
  1: [
    (r) => {
      const m = r.int(2, 40);
      const h = r.int(2, 20);
      const A = m * G * h;
      return stevilo({
        text: `Breme z maso $${m}\\ \\mathrm{kg}$ dvignemo enakomerno za $${h}\\ \\mathrm{m}$. Koliko dela opravimo? Uporabi $g = ${G_TEX}\\ \\mathrm{m/s^2}$ in zaokroži na celo število.`,
        value: A,
        unit: "J",
        decimals: 0,
        mistakes: [
          [m * h, "To je zmnožek mase in višine; sila, ki breme dviga, je njegova teža $m \\cdot g$."],
          [(m * G) / h, "Delo je sila krat pot, ne sila, deljena s potjo."],
        ],
        hint: "Sila je teža bremena $F = m \\cdot g$, delo $A = F \\cdot s$.",
        given: [dat("m", m, "kg"), dat("h", h, "m"), dat("g", G_TEX, "m/s^2")],
        find: ["A"],
        formula: ["F = m \\cdot g", "A = F \\cdot h"],
        solution: `$F = ${qty(m, "kg")} \\cdot ${qty(G_TEX, "m/s^2")} = ${qty(tx(m * G, 2), "N")}$\n${eqs("A", "F \\cdot h", `${qty(tx(m * G, 2), "N")} \\cdot ${qty(h, "m")}`, res(A, 0, "J"))}`,
      });
    },
  ],
  2: [
    (r) => {
      const s = r.int(2, 20);
      const F = r.int(5, 120);
      const A = F * s;
      return stevilo({
        text: `Pri vlečenju sani na poti $${s}\\ \\mathrm{m}$ opravimo $${A}\\ \\mathrm{J}$ dela. Kolikšna je sila, s katero vlečemo?`,
        value: F,
        unit: "N",
        mistakes: [
          [A * s, "Silo dobiš z deljenjem dela s potjo, ne z množenjem."],
          [s / A, "Sila je delo, deljeno s potjo."],
        ],
        hint: "$A = F \\cdot s$, zato $F = \\dfrac{A}{s}$.",
        given: [dat("A", A, "J"), dat("s", s, "m")],
        find: ["F"],
        formula: "F = \\dfrac{A}{s}",
        solution: eqs("F", "\\dfrac{A}{s}", `\\dfrac{${qty(A, "J")}}{${qty(s, "m")}}`, res(F, 0, "N")),
      });
    },
  ],
  3: [
    (r) => {
      const F = r.pick([100, 150, 200, 250, 300, 400, 500]);
      const s = r.int(2, 20);
      const Ak = (F * s) / 1000;
      return stevilo({
        text: `Stalna sila $${F}\\ \\mathrm{N}$ v smeri gibanja opravi delo $${tx(Ak)}\\ \\mathrm{kJ}$. Koliko metrov je pot?`,
        value: s,
        unit: "m",
        mistakes: [
          [Ak / F, "Delo moraš najprej pretvoriti v džule: $1\\ \\mathrm{kJ} = 1000\\ \\mathrm{J}$."],
          [F / Ak, "Pot je delo, deljeno s silo."],
        ],
        hint: "Delo pretvori v džule ($1\\ \\mathrm{kJ} = 1000\\ \\mathrm{J}$), nato $s = \\dfrac{A}{F}$.",
        given: [dat("A", tx(Ak), "kJ"), dat("F", F, "N")],
        find: ["s"],
        formula: ["A\\ [\\mathrm{J}] = A\\ [\\mathrm{kJ}] \\cdot 1000", "s = \\dfrac{A}{F}"],
        solution: `$A = ${qty(tx(Ak), "kJ")} = ${qty(tx(Ak * 1000), "J")}$\n${eqs("s", "\\dfrac{A}{F}", `\\dfrac{${qty(tx(Ak * 1000), "J")}}{${qty(F, "N")}}`, res(s, 0, "m"))}`,
      });
    },
  ],
};

const KIN = {
  1: [
    (r) => {
      const m = r.int(1, 30);
      const h = r.int(2, 25);
      const E = m * G * h;
      return stevilo({
        text: `Telo z maso $${m}\\ \\mathrm{kg}$ je na višini $${h}\\ \\mathrm{m}$ nad tlemi. Kolikšna je njegova potencialna energija glede na tla? Uporabi $g = ${G_TEX}\\ \\mathrm{m/s^2}$ in zaokroži na celo število.`,
        value: E,
        unit: "J",
        decimals: 0,
        mistakes: [
          [m * h, "Potencialna energija je $m \\cdot g \\cdot h$: pozabil si na težnostni pospešek."],
          [(m * G) / h, "Energija je zmnožek, ne količnik."],
        ],
        hint: "$E_p = m \\cdot g \\cdot h$",
        given: [dat("m", m, "kg"), dat("h", h, "m"), dat("g", G_TEX, "m/s^2")],
        find: ["E_p"],
        formula: "E_p = m \\cdot g \\cdot h",
        solution: eqs("E_p", "m \\cdot g \\cdot h", `${qty(m, "kg")} \\cdot ${qty(G_TEX, "m/s^2")} \\cdot ${qty(h, "m")}`, res(E, 0, "J")),
      });
    },
  ],
  2: [
    (r) => {
      const k = r.pick([2, 3, 4]);
      return stevilo({
        text: `Hitrost telesa se poveča na $${k}$-kratnik začetne hitrosti, masa ostane enaka. Kolikokrat se poveča kinetična energija?`,
        value: k * k,
        mistakes: [
          [k, "Kinetična energija je sorazmerna s kvadratom hitrosti, ne s hitrostjo."],
          [2 * k, "Kinetična energija je sorazmerna z $v^2$: faktor je $k^2$."],
        ],
        hint: "$E_k = \\dfrac{m v^2}{2}$: hitrost nastopa v kvadratu.",
        given: [dat("k", k, "")],
        find: ["\\dfrac{E_k'}{E_k}"],
        formula: "\\dfrac{E_k'}{E_k} = \\dfrac{(k v)^2}{v^2} = k^2",
        solution: `$\\dfrac{E_k'}{E_k} = \\dfrac{m (${k} v)^2 / 2}{m v^2 / 2} = ${k}^2 = ${k * k}$`,
      });
    },
    (r) => {
      const k = r.pick([2, 3, 4]);
      const E = r.int(5, 60) * 10;
      return stevilo({
        text: `Telo ima pri dani hitrosti kinetično energijo $${E}\\ \\mathrm{J}$. Kolikšno kinetično energijo ima, ko se hitrost poveča na $${k}$-kratnik, masa pa ostane enaka?`,
        value: E * k * k,
        unit: "J",
        mistakes: [
          [E * k, "Kinetična energija je sorazmerna s kvadratom hitrosti, ne s hitrostjo."],
          [E * 2 * k, "Kinetična energija je sorazmerna z $v^2$: energijo pomnožiš s $k^2$."],
        ],
        hint: "$E_k = \\dfrac{m v^2}{2}$: če hitrost pomnožiš s $k$, energijo pomnožiš s $k^2$.",
        given: [dat("E_k", E, "J"), dat("k", k, "")],
        find: ["E_k'"],
        formula: "E_k' = k^2 \\cdot E_k",
        solution: eqs("E_k'", "k^2 \\cdot E_k", `${k}^2 \\cdot ${qty(E, "J")}`, res(E * k * k, 0, "J")),
      });
    },
    (r) => {
      const k = r.pick([2, 3]);
      const j = r.pick([2, 3, 4]);
      return stevilo({
        text: `Masa telesa se poveča na $${j}$-kratnik, hitrost pa na $${k}$-kratnik začetne vrednosti. Kolikokrat se poveča kinetična energija?`,
        value: j * k * k,
        mistakes: [
          [j * k, "Hitrost nastopa v kvadratu: njen faktor je $k^2$, ne $k$."],
          [(j * k) ** 2, "Masa nastopa samo enkrat; kvadrat velja le za hitrost."],
        ],
        hint: "$E_k = \\dfrac{m v^2}{2}$: masa nastopa enkrat, hitrost v kvadratu.",
        given: [dat("j", j, ""), dat("k", k, "")],
        find: ["\\dfrac{E_k'}{E_k}"],
        formula: "\\dfrac{E_k'}{E_k} = \\dfrac{(j m)(k v)^2}{m v^2} = j \\cdot k^2",
        solution: `$\\dfrac{E_k'}{E_k} = \\dfrac{(${j} m)(${k} v)^2 / 2}{m v^2 / 2} = ${j} \\cdot ${k}^2 = ${j * k * k}$`,
      });
    },
  ],
  3: [
    (r) => {
      const m = r.int(2, 40);
      const Ek = r.int(100, 5000);
      const v = Math.sqrt((2 * Ek) / m);
      return stevilo({
        text: `Telo z maso $${m}\\ \\mathrm{kg}$ ima kinetično energijo $${Ek}\\ \\mathrm{J}$. S kolikšno hitrostjo se giblje? Zaokroži na eno decimalko.`,
        value: v,
        unit: "m/s",
        decimals: 1,
        mistakes: [
          [(2 * Ek) / m, "To je $v^2$; izračunati moraš še koren."],
          [Math.sqrt(Ek / m), "Pozabil si faktor 2: $v = \\sqrt{\\dfrac{2 E_k}{m}}$."],
        ],
        hint: "Iz $E_k = \\dfrac{m v^2}{2}$ izrazi hitrost.",
        given: [dat("m", m, "kg"), dat("E_k", Ek, "J")],
        find: ["v"],
        formula: "v = \\sqrt{\\dfrac{2 E_k}{m}}",
        solution: eqs("v", "\\sqrt{\\dfrac{2 E_k}{m}}", `\\sqrt{\\dfrac{2 \\cdot ${qty(Ek, "J")}}{${qty(m, "kg")}}}`, res(v, 1, "m/s")),
      });
    },
    (r) => {
      const m = r.int(2, 40);
      const Ep = r.int(100, 4000);
      const h = Ep / (m * G);
      return stevilo({
        text: `Telo z maso $${m}\\ \\mathrm{kg}$ ima potencialno energijo $${Ep}\\ \\mathrm{J}$. Na kolikšni višini nad tlemi je? Uporabi $g = ${G_TEX}\\ \\mathrm{m/s^2}$ in zaokroži na eno decimalko.`,
        value: h,
        unit: "m",
        decimals: 1,
        mistakes: [
          [Ep / m, "Deliti moraš še z g: $h = \\dfrac{E_p}{m g}$."],
          [Ep * m * G, "Višino dobiš z deljenjem, ne z množenjem."],
        ],
        hint: "Iz $E_p = m g h$ izrazi višino.",
        given: [dat("m", m, "kg"), dat("E_p", Ep, "J"), dat("g", G_TEX, "m/s^2")],
        find: ["h"],
        formula: "h = \\dfrac{E_p}{m \\cdot g}",
        solution: eqs("h", "\\dfrac{E_p}{m \\cdot g}", `\\dfrac{${qty(Ep, "J")}}{${qty(m, "kg")} \\cdot ${qty(G_TEX, "m/s^2")}}`, res(h, 1, "m")),
      });
    },
  ],
};

const MOC = {
  1: [
    (r) => {
      const P = r.pick([20, 40, 60, 100, 200, 500]);
      const t = r.int(2, 30);
      return stevilo({
        text: `Motor ima moč $${P}\\ \\mathrm{W}$ in deluje $${t}\\ \\mathrm{s}$. Koliko dela opravi?`,
        value: P * t,
        unit: "J",
        mistakes: [
          [P / t, "Delo je moč krat čas, ne moč, deljena s časom."],
          [P + t, "Moč in čas zmnožiš, ne seštevaš."],
        ],
        hint: "$A = P \\cdot t$",
        given: [dat("P", P, "W"), dat("t", t, "s")],
        find: ["A"],
        formula: "A = P \\cdot t",
        solution: eqs("A", "P \\cdot t", `${qty(P, "W")} \\cdot ${qty(t, "s")}`, res(P * t, 0, "J")),
      });
    },
  ],
  2: [
    (r) => {
      const eta = r.pick([20, 25, 40, 50, 60, 75, 80]);
      const Av = r.pick([200, 400, 500, 800, 1000, 2000]);
      const Ak = (Av * eta) / 100;
      return stevilo({
        text: `Stroj prejme $${Av}\\ \\mathrm{J}$ energije in opravi $${tx(Ak)}\\ \\mathrm{J}$ koristnega dela. Kolikšen je izkoristek stroja v odstotkih?`,
        value: eta,
        unit: "%",
        mistakes: [
          [Av / Ak * 100, "Izkoristek je koristno delo, deljeno z vloženo energijo, ne obratno."],
          [100 - eta, "To je delež energije, ki se izgubi; vprašanje je po izkoristku."],
        ],
        hint: "$\\eta = \\dfrac{A_{\\text{koristno}}}{A_{\\text{vloženo}}} \\cdot 100\\ \\%$",
        given: [dat("A_{\\text{vl}}", Av, "J"), dat("A_{\\text{kor}}", tx(Ak), "J")],
        find: ["\\eta"],
        formula: "\\eta = \\dfrac{A_{\\text{kor}}}{A_{\\text{vl}}} \\cdot 100\\ \\%",
        solution: eqs("\\eta", "\\dfrac{A_{\\text{kor}}}{A_{\\text{vl}}} \\cdot 100\\ \\%", `\\dfrac{${qty(tx(Ak), "J")}}{${qty(Av, "J")}} \\cdot 100\\ \\%`, res(eta, 0, "\\%")),
      });
    },
  ],
  3: [
    (r) => {
      const P = r.pick([100, 200, 500, 800, 1000, 1500, 2000]);
      const t = r.pick([2, 3, 4, 5, 8, 10]);
      const E = (P * t) / 1000;
      return stevilo({
        text: `Električni grelnik z močjo $${P}\\ \\mathrm{W}$ deluje $${t}$ ${verbOf(t, "uro", "uri", "ure", "ur")}. Koliko kilovatnih ur ($\\mathrm{kWh}$) električne energije porabi?`,
        value: E,
        unit: "kWh",
        decimals: 2,
        mistakes: [
          [P * t, "Moč moraš pretvoriti v kilovate: $1\\ \\mathrm{kW} = 1000\\ \\mathrm{W}$."],
          [P / t / 1000, "Energija je moč krat čas, ne moč, deljena s časom."],
        ],
        hint: "Moč pretvori v kilovate (deli s 1000), nato $E = P \\cdot t$.",
        given: [dat("P", P, "W"), dat("t", t, "h")],
        find: ["E"],
        formula: ["P\\ [\\mathrm{kW}] = \\dfrac{P\\ [\\mathrm{W}]}{1000}", "E = P \\cdot t"],
        solution: `$P = \\dfrac{${P}}{1000}\\ \\mathrm{kW} = ${qty(tx(P / 1000), "kW")}$\n${eqs("E", "P \\cdot t", `${qty(tx(P / 1000), "kW")} \\cdot ${qty(t, "h")}`, res(E, 2, "kWh"))}`,
      });
    },
  ],
};

const gen = (id, topics, pick) => ({
  id,
  topics,
  gen(level, r, topicId = "") {
    return izberi(r, pick(lvl(level), topicId));
  },
});

// Delo, kinetična/potencialna energija in moč imajo vsaka svoje teme: naloga mora ustrezati temi.
const energijaVarianta = (l, topic) => {
  if (topic.endsWith("/delo")) return DELO[l];
  if (topic.endsWith("moc-in-izkoristek")) return MOC[l];
  if (topic.endsWith("delo-in-moc")) return [...DELO[l], ...MOC[l]];
  return KIN[l]; // kineticna-in-potencialna-energija, FIZ-SS-1/energija
};

export const OBLIKE_FIZ_OS = [
  gen("teza-druge", ["FIZ-OS-8/teza-in-masa", "FIZ-OS-8/sila-in-merjenje-sile"], (l) => TEZA[l]),
  gen("hitrost-druge", ["FIZ-OS-8/enakomerno-gibanje", "FIZ-SS-1/premo-enakomerno-gibanje"], (l) => HITROST[l]),
  gen("pospesek-druge", ["FIZ-OS-8/pospeseno-gibanje", "FIZ-SS-1/enakomerno-pospeseno-gibanje"], (l) => POSPESEK[l]),
  gen("newton2-druge", ["FIZ-OS-9/newtonovi-zakoni", "FIZ-SS-1/newtonovi-zakoni"], (l) => NEWTON2[l]),
  gen("energija-druge", ["FIZ-OS-9/kineticna-in-potencialna-energija", "FIZ-OS-9/delo", "FIZ-OS-9/moc-in-izkoristek", "FIZ-SS-1/energija", "FIZ-SS-1/delo-in-moc"], energijaVarianta),
];
