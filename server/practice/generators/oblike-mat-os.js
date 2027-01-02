// Dodatne oblike nalog za matematiko v OŠ. Teme, ki so imele na kaki ravni samo eno obliko naloge (generatorji
// odstotki, koti-trikotnika, potence, kvadratni-koren, telesa, podobnost v mat.js), dobijo poleg obstoječega
// generatorja še »…-oblike« z drugačnimi nalogami iste teme in ravni: učenec pri vaji ne vidi vedno iste vrste naloge.
// Račun izvede koda; vsaka rešitev prikaže račun, ki ga preverita lesson-math in SymPy (status generatorjev).
import { NAMES, g, verbOf } from "../rng.js";
import { stevilo, izbira, izberi, tx, eqs, qty, dat, res, deg, EUR } from "./oblike-pomocniki.js";

const PCT = "\\%";
const lvl = (l) => Math.min(3, Math.max(1, l || 1));
const PI_NOTE = "Zaokroži na dve decimalki. Uporabi tipko $\\pi$ ali $\\pi \\approx 3{,}14$.";

// ------------------------------------------------------------ odstotki
const ODSTOTKI = {
  1: [
    (r) => {
      const c = r.int(4, 40) * 10;
      const p = r.pick([10, 20, 25, 50]);
      const d = (c * p) / 100;
      return stevilo({
        text: `Kolo stane $${c}$ €. Cena se poviša za $${p}\\ \\%$. Kolikšna je nova cena?`,
        value: c + d,
        unit: "€",
        decimals: 2,
        mistakes: [
          [d, "To je povišanje; novo ceno dobiš, ko ga prišteješ prvotni ceni."],
          [c - d, "Cena se poviša, zato povišanje prištej, ne odštej."],
          [c + p, "Odstotkov ne prišteješ kot evre: najprej izračunaj, koliko evrov je povišanje."],
        ],
        hint: "Najprej izračunaj povišanje $d = \\dfrac{p}{100} \\cdot c$, nato ga prištej prvotni ceni.",
        given: [dat("c", `${c}`, EUR), dat("p", `${p}`, PCT)],
        find: ["c_{\\text{nova}}"],
        formula: ["d = \\dfrac{p}{100} \\cdot c", "c_{\\text{nova}} = c + d"],
        solution: `$d = \\dfrac{${p}}{100} \\cdot ${qty(c, EUR)} = ${qty(tx(d), EUR)}$\n${eqs("c_{\\text{nova}}", "c + d", `${qty(c, EUR)} + ${qty(tx(d), EUR)}`, res(c + d, 2, EUR))}`,
      });
    },
    (r) => {
      const n = r.pick([20, 25, 40, 50, 100]);
      const p = r.pick([10, 20, 25, 40, 50, 60, 75].filter((x) => (n * x) % 100 === 0));
      const m = (n * p) / 100;
      return stevilo({
        text: `V razredu ${verbOf(n, "je", "sta", "so")} $${n}$ ${verbOf(n, "učenec", "učenca", "učenci", "učencev")}. Telovadbo ${verbOf(m, "je izpustil", "sta izpustila", "so izpustili", "je izpustilo")} $${m}$ ${verbOf(m, "učenec", "učenca", "učenci", "učencev")}. Koliko odstotkov razreda je to?`,
        value: p,
        unit: "%",
        mistakes: [
          [m, "Število učencev še pretvori v delež razreda in pomnoži s 100 %."],
          [100 - p, "To je odstotek učencev, ki so telovadili; vprašanje je po tistih, ki so jo izpustili."],
          [(n / m) * 100, "Delež je del : celota, torej učenci, ki so izpustili, deljeni z vsemi učenci."],
        ],
        hint: "Delež = del : celota. Delež pomnoži s $100\\ \\%$.",
        given: [dat("c", `${n}`, "\\text{učencev}"), dat("d", `${m}`, "\\text{učencev}")],
        find: ["p"],
        formula: "p = \\dfrac{d}{c} \\cdot 100\\ \\%",
        solution: eqs("p", "\\dfrac{d}{c} \\cdot 100\\ \\%", `\\dfrac{${m}}{${n}} \\cdot 100\\ \\%`, `${tx(m / n)} \\cdot 100\\ \\%`, res(p, 0, PCT)),
      });
    },
  ],
  2: [
    (r) => {
      const c = r.dec(8, 250, 1);
      const p = r.pick([5, 12, 15, 20, 25, 30, 35, 40]);
      const d = (c * p) / 100;
      const nova = c * (1 + p / 100);
      const name = r.pick(NAMES);
      return stevilo({
        text: `${name} ${g(name, "je kupil", "je kupila")} v trgovini izdelek za $${tx(c)}$ €. Prodajalec ceno izdelka poviša za $${p}\\ \\%$. Koliko stane izdelek po povišanju? Rezultat zaokroži na cente.`,
        value: nova,
        unit: "€",
        decimals: 2,
        mistakes: [
          [d, "To je povišanje; novo ceno dobiš, ko ga prišteješ prvotni ceni."],
          [c - d, "Cena se poviša, zato povišanje prištej, ne odštej."],
          [c + p, "Odstotkov ne prišteješ kot evre: najprej izračunaj, koliko evrov je povišanje."],
        ],
        hint: "Nova cena je $(100 + p)\\ \\%$ prvotne cene.",
        given: [dat("c", tx(c), EUR), dat("p", `${p}`, PCT)],
        find: ["c_{\\text{nova}}"],
        formula: ["d = \\dfrac{p}{100} \\cdot c", "c_{\\text{nova}} = c + d"],
        solution: `$d = \\dfrac{${p}}{100} \\cdot ${qty(tx(c), EUR)} ${res(d, 2, EUR).startsWith("\\approx") ? "\\approx" : "="} ${qty(tx(d, 2), EUR)}$\n$c_{\\text{nova}} = c + d = ${qty(tx(c), EUR)} + ${qty(tx(d, 2), EUR)} ${res(nova, 2, EUR)}$`,
      });
    },
    (r) => {
      const c = r.int(10, 400);
      const nova = c * 1.22;
      const d = c * 0.22;
      return stevilo({
        text: `Cena izdelka brez DDV je $${c}$ €. DDV je $22\\ \\%$. Koliko stane izdelek z DDV? Rezultat zaokroži na cente.`,
        value: nova,
        unit: "€",
        decimals: 2,
        mistakes: [
          [d, "To je znesek DDV; ceno z DDV dobiš, ko ga prišteješ ceni brez DDV."],
          [c + 22, "Odstotka ne prišteješ kot evre: najprej izračunaj znesek DDV."],
          [c * 0.78, "DDV ceno poviša, zato ga prištej, ne odštej."],
        ],
        hint: "Cena z DDV je $122\\ \\%$ cene brez DDV.",
        given: [dat("c", `${c}`, EUR), dat("p", "22", PCT)],
        find: ["c_{\\text{z DDV}}"],
        formula: ["d = \\dfrac{p}{100} \\cdot c", "c_{\\text{z DDV}} = c + d"],
        solution: `$d = \\dfrac{22}{100} \\cdot ${qty(c, EUR)} = ${qty(tx(d, 2), EUR)}$\n$c_{\\text{z DDV}} = c + d = ${qty(c, EUR)} + ${qty(tx(d, 2), EUR)} ${res(nova, 2, EUR)}$`,
      });
    },
  ],
  3: [
    (r) => {
      const c = r.pick([100, 200, 300, 400, 500]);
      const p1 = r.pick([10, 20, 25, 50]);
      const p2 = r.pick([10, 20, 25, 50]);
      const c1 = c * (1 + p1 / 100);
      const c2 = c1 * (1 - p2 / 100);
      return stevilo({
        text: `Cena izdelka je $${c}$ €. Najprej se poviša za $${p1}\\ \\%$, nato se nova cena zniža za $${p2}\\ \\%$. Kolikšna je končna cena?`,
        value: c2,
        unit: "€",
        decimals: 2,
        mistakes: [
          [c * (1 + (p1 - p2) / 100), "Drugi odstotek se računa od nove (povišane) cene, ne od prvotne: odstotkov ne odštevaš."],
          [c1, "To je cena po povišanju; upoštevati moraš še znižanje."],
          [c * (1 - p2 / 100), "Znižanje se nanaša na ceno po povišanju, ne na prvotno."],
        ],
        hint: "Povišanje in znižanje računaj po vrsti: drugi odstotek računaj od cene po prvi spremembi.",
        given: [dat("c", `${c}`, EUR), dat("p_1", `${p1}`, PCT), dat("p_2", `${p2}`, PCT)],
        find: ["c_2"],
        formula: ["c_1 = c \\cdot \\left(1 + \\dfrac{p_1}{100}\\right)", "c_2 = c_1 \\cdot \\left(1 - \\dfrac{p_2}{100}\\right)"],
        solution: `$c_1 = ${c} \\cdot ${tx(1 + p1 / 100)} = ${qty(tx(c1), EUR)}$\n${eqs("c_2", `${tx(c1)} \\cdot ${tx(1 - p2 / 100)}`, res(c2, 2, EUR))}`,
      });
    },
    (r) => {
      const c0 = r.pick([40, 60, 80, 120, 160, 200, 240, 400]);
      const p = r.pick([10, 20, 25, 50]);
      const x = c0 * (1 - p / 100);
      return stevilo({
        text: `Majica po $${p}\\ \\%$ popustu stane $${tx(x)}$ €. Kolikšna je bila njena prvotna cena?`,
        value: c0,
        unit: "€",
        decimals: 2,
        mistakes: [
          [x * (1 + p / 100), "Popust je bil izračunan od prvotne cene, ne od cene po popustu: ceno po popustu delimo s $(100 - p)\\ \\%$."],
          [x + p, "Odstotkov ne prišteješ kot evre."],
          [(x * p) / 100, "To je popust v evrih, če bi popust računal od cene po popustu; prvotna cena je celota, ki ustreza $100\\ \\%$."],
        ],
        hint: "Cena po popustu je $(100 - p)\\ \\%$ prvotne cene. Najprej izračunaj, koliko je $1\\ \\%$.",
        given: [dat("c", tx(x), EUR), dat("p", `${p}`, PCT)],
        find: ["c_0"],
        formula: "c_0 = \\dfrac{c}{1 - \\frac{p}{100}}",
        solution: `Cena po popustu je $${100 - p}\\ \\%$ prvotne cene.\n${eqs("c_0", "\\dfrac{c}{1 - \\frac{p}{100}}", `\\dfrac{${qty(tx(x), EUR)}}{${tx(1 - p / 100)}}`, res(c0, 2, EUR))}`,
      });
    },
  ],
};

// ------------------------------------------------------------ koti v trikotniku
const KOTI = {
  1: [
    (r) => {
      const a = r.int(15, 75);
      return stevilo({
        text: `Trikotnik ima pravi kot $\\gamma = 90^\\circ$ in ostri kot $\\alpha = ${a}^\\circ$. Koliko meri drugi ostri kot $\\beta$?`,
        value: 90 - a,
        unit: "°",
        mistakes: [
          [180 - a, "Pravi kot je že en kot trikotnika: preostala dva kota imata skupaj $90^\\circ$, ne $180^\\circ$."],
          [360 - a, "Vsota notranjih kotov trikotnika je 180°, ne 360°."],
          [a, "Ostri kot ni enak danemu; preostala dva kota imata skupaj $90^\\circ$."],
        ],
        hint: "Pravi kot meri $90^\\circ$, vsota vseh treh kotov pa $180^\\circ$.",
        given: [`\\alpha = ${deg(a)}`, `\\gamma = ${deg(90)}`],
        find: ["\\beta"],
        formula: ["\\alpha + \\beta + \\gamma = 180^\\circ", "\\beta = 90^\\circ - \\alpha"],
        solution: eqs("\\beta", "180^\\circ - \\gamma - \\alpha", `180^\\circ - ${deg(90)} - ${deg(a)}`, `${deg(90)} - ${deg(a)}`, deg(90 - a)),
      });
    },
    (r) => {
      const a = r.int(20, 160);
      return stevilo({
        text: `Kot $\\alpha$ meri $${a}^\\circ$. Koliko meri njegov sokot $\\alpha'$?`,
        value: 180 - a,
        unit: "°",
        mistakes: [
          [90 - a, "Sokota skupaj merita $180^\\circ$, ne $90^\\circ$ (to velja za komplementarna kota)."],
          [360 - a, "Sokota skupaj merita $180^\\circ$, ne $360^\\circ$."],
          [a, "Sokot ni enak danemu kotu: skupaj merita $180^\\circ$."],
        ],
        hint: "Kota, ki skupaj tvorita iztegnjeni kot, se imenujeta sokota: $\\alpha + \\alpha' = 180^\\circ$.",
        given: [`\\alpha = ${deg(a)}`],
        find: ["\\alpha'"],
        formula: ["\\alpha + \\alpha' = 180^\\circ", "\\alpha' = 180^\\circ - \\alpha"],
        solution: eqs("\\alpha'", "180^\\circ - \\alpha", `180^\\circ - ${deg(a)}`, deg(180 - a)),
      });
    },
  ],
  2: [
    (r) => {
      const [x, y, z] = r.pick([[1, 2, 3], [2, 3, 4], [1, 1, 2], [3, 4, 5], [1, 3, 5], [2, 3, 7], [1, 4, 5], [2, 2, 5]]);
      const s = x + y + z;
      const part = 180 / s;
      const big = z * part;
      return stevilo({
        text: `Notranji koti trikotnika so v razmerju $${x} : ${y} : ${z}$. Koliko meri največji kot? Zaokroži na eno decimalko.`,
        value: big,
        decimals: 1,
        unit: "°",
        mistakes: [
          [part, "To je en del razmerja; največji kot obsega več delov."],
          [(z / s) * 360, "Vsota notranjih kotov trikotnika je 180°, ne 360°."],
          [(z / s) * 100, "To je odstotek vsote, ne kot v stopinjah."],
        ],
        hint: `Razmerje ima skupaj $${s}$ ${verbOf(s, "del", "dela", "dele", "delov")}, kar je $180^\\circ$. Najprej izračunaj, koliko stopinj je en del.`,
        given: [`\\text{razmerje} = ${x} : ${y} : ${z}`],
        find: ["\\gamma"],
        formula: ["\\alpha + \\beta + \\gamma = 180^\\circ", "1\\ \\text{del} = \\dfrac{180^\\circ}{\\text{vsota delov}}"],
        solution: `Vsota delov: $${x} + ${y} + ${z} = ${s}$\n$1\\ \\text{del} = \\dfrac{180^\\circ}{${s}} = ${deg(tx(part))}$\n$\\gamma = ${z} \\cdot ${deg(tx(part))} = ${deg(tx(big))}$`,
      });
    },
    (r) => {
      const base = r.int(25, 80);
      return stevilo({
        text: `Enakokraki trikotnik ima kota ob osnovnici $\\alpha = \\beta = ${base}^\\circ$. Koliko meri kot ob vrhu $\\gamma$?`,
        value: 180 - 2 * base,
        unit: "°",
        mistakes: [
          [180 - base, "Od 180° moraš odšteti oba kota ob osnovnici."],
          [(180 - base) / 2, "Kota ob osnovnici sta dva: odšteti moraš oba."],
          [base, "Kot ob vrhu ni enak kotoma ob osnovnici."],
        ],
        hint: "Kota ob osnovnici sta enaka. Vsota vseh treh kotov je $180^\\circ$.",
        given: [`\\alpha = \\beta = ${deg(base)}`],
        find: ["\\gamma"],
        formula: ["\\alpha + \\beta + \\gamma = 180^\\circ", "\\gamma = 180^\\circ - 2 \\cdot \\alpha"],
        solution: eqs("\\gamma", "180^\\circ - 2 \\cdot \\alpha", `180^\\circ - 2 \\cdot ${deg(base)}`, `180^\\circ - ${deg(2 * base)}`, deg(180 - 2 * base)),
      });
    },
  ],
  3: [
    (r) => {
      const a = r.int(30, 80);
      const ext = r.int(a + 25, 160);
      return stevilo({
        text: `V trikotniku meri notranji kot $\\alpha = ${a}^\\circ$, zunanji kot ob oglišču $C$ pa $\\gamma' = ${ext}^\\circ$. Koliko meri notranji kot $\\beta$?`,
        value: ext - a,
        unit: "°",
        mistakes: [
          [180 - a - ext, "Zunanjega kota ne odštevaš od 180°: zunanji kot je vsota nepriležnih notranjih kotov."],
          [180 - ext, "To je notranji kot $\\gamma$; iščeš kot $\\beta$."],
          [ext + a, "Zunanji kot je vsota obeh nepriležnih notranjih kotov, zato $\\beta$ dobiš z odštevanjem."],
        ],
        hint: "Zunanji kot ob $C$ je enak vsoti notranjih kotov ob $A$ in $B$: $\\gamma' = \\alpha + \\beta$.",
        given: [`\\alpha = ${deg(a)}`, `\\gamma' = ${deg(ext)}`],
        find: ["\\beta"],
        formula: ["\\gamma' = \\alpha + \\beta", "\\beta = \\gamma' - \\alpha"],
        solution: eqs("\\beta", "\\gamma' - \\alpha", `${deg(ext)} - ${deg(a)}`, deg(ext - a)),
      });
    },
    (r) => {
      const a = r.int(20, 40);
      const k = 180 - 4 * a;
      return stevilo({
        text: `V trikotniku velja $\\beta = 2 \\cdot \\alpha$ (kot $\\beta$ je dvakrat večji od kota $\\alpha$) in $\\gamma = \\alpha + ${k}^\\circ$. Koliko meri kot $\\beta$?`,
        value: 2 * a,
        unit: "°",
        mistakes: [
          [a, "To je kot $\\alpha$; kot $\\beta$ je dvakrat večji."],
          [k, "To je razlika med $\\gamma$ in $\\alpha$, ne kot $\\beta$."],
          [180 - k, "To je vsota $4\\alpha$; kot $\\beta$ je $2\\alpha$, torej polovica te vsote."],
        ],
        hint: "Vse kote zapiši z $\\alpha$: $\\alpha + 2\\alpha + (\\alpha + k) = 180^\\circ$.",
        given: [`\\beta = 2 \\cdot \\alpha`, `\\gamma = \\alpha + ${deg(k)}`],
        find: ["\\beta"],
        formula: ["\\alpha + \\beta + \\gamma = 180^\\circ"],
        solution: `$\\alpha + 2\\alpha + (\\alpha + ${deg(k)}) = 180^\\circ$\n$4\\alpha = 180^\\circ - ${deg(k)} = ${deg(4 * a)}$\n$\\alpha = ${deg(a)}$\n$\\beta = 2 \\cdot ${deg(a)} = ${deg(2 * a)}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ potence
const POTENCE = {
  1: [
    (r) => {
      const b = r.int(2, 5);
      const e = r.pick([2, 3, 4]);
      const v = (-b) ** e;
      return stevilo({
        text: `Izračunaj: $(-${b})^${e}$`,
        value: v,
        mistakes: [
          [-(b ** e), "Osnova je v oklepaju, zato se predznak potencira skupaj z njo."],
          [-b * e, "Potenca pomeni ponavljano množenje, ne množenja z eksponentom."],
          [Math.abs(v) * (e % 2 ? 1 : -1), "Sodi eksponent da pozitiven rezultat, lihi negativnega."],
        ],
        hint: "Sodi eksponent da pozitiven rezultat, lihi negativnega.",
        given: [`\\text{osnova} = -${b}`, `\\text{eksponent} = ${e}`],
        find: ["\\text{potenca}"],
        formula: "a^n = a \\cdot a \\cdot \\ldots \\cdot a",
        solution: `$(-${b})^${e} = ${Array(e).fill(`(-${b})`).join(" \\cdot ")} = ${v}$`,
      });
    },
    (r) => {
      const a = r.int(2, 9);
      const b = r.int(2, 4);
      const v = a * a + b ** 3;
      return stevilo({
        text: `Izračunaj: $${a}^2 + ${b}^3$`,
        value: v,
        mistakes: [
          [(a + b) ** 2, "Potenci imata različni eksponent in osnovi: vsako izračunaj posebej, nato seštej."],
          [a * 2 + b * 3, "Potenca ni množenje z eksponentom: $a^2 = a \\cdot a$."],
          [a ** 3 + b ** 2, "Ne zamenjaj eksponentov: prvi člen je kvadrat, drugi kub."],
        ],
        hint: "Vsako potenco izračunaj posebej, nato jih seštej.",
        given: [`a = ${a}`, `b = ${b}`],
        find: ["a^2 + b^3"],
        formula: "a^2 + b^3",
        solution: `$${a}^2 = ${a * a}$\n$${b}^3 = ${b ** 3}$\n$${a}^2 + ${b}^3 = ${a * a} + ${b ** 3} = ${v}$`,
      });
    },
  ],
  2: [
    (r) => {
      const b = r.pick(["x", "a", "y"]);
      const m = r.int(2, 5);
      const n = r.int(2, 5);
      return stevilo({
        text: `Poenostavi: $(${b}^{${m}})^{${n}} = ${b}^{k}$. Koliko je $k$?`,
        value: m * n,
        mistakes: [
          [m + n, "Pri potenci potence eksponenta množiš, ne seštevaš."],
          [m ** n, "Eksponenta se pomnožita: $(a^m)^n = a^{m \\cdot n}$."],
        ],
        hint: "$(a^m)^n = a^{m \\cdot n}$.",
        given: [`m = ${m}`, `n = ${n}`],
        find: ["k"],
        formula: "(a^m)^n = a^{m \\cdot n}",
        solution: `$(${b}^{${m}})^{${n}} = ${b}^{${m} \\cdot ${n}} = ${b}^{${m * n}}$\n$k = ${m} \\cdot ${n} = ${m * n}$`,
      });
    },
    (r) => {
      const n = r.int(2, 4);
      const v = 10 ** n;
      return stevilo({
        text: `Izračunaj: $2^{${n}} \\cdot 5^{${n}}$`,
        value: v,
        mistakes: [
          [10 * n, "Potenca pomeni ponavljano množenje: $10^n$ ni $10 \\cdot n$."],
          [(2 * 5) ** (2 * n), "Eksponent ostane enak: $a^n \\cdot b^n = (a \\cdot b)^n$."],
          [7 ** n, "Osnov ne seštevaš: pri množenju potenc z enakim eksponentom osnovi pomnožiš."],
        ],
        hint: "Potenci z enakim eksponentom: $a^n \\cdot b^n = (a \\cdot b)^n$.",
        given: [`n = ${n}`],
        find: ["2^n \\cdot 5^n"],
        formula: "a^n \\cdot b^n = (a \\cdot b)^n",
        solution: `$2^{${n}} \\cdot 5^{${n}} = (2 \\cdot 5)^{${n}} = 10^{${n}} = ${v}$`,
      });
    },
  ],
  3: [
    (r) => {
      const a = r.pick([1.5, 2.5, 3.2, 4.8, 6.1, 7.3]);
      const n = r.int(2, 5);
      const v = Math.round(a * 10 ** n * 1e6) / 1e6;
      return stevilo({
        text: `Zapiši kot navadno število: $${tx(a)} \\cdot 10^{${n}}$`,
        value: v,
        mistakes: [
          [a * n, "Potenca števila 10 ni množenje z eksponentom: $10^n$ ima $n$ ničel."],
          [a / 10 ** n, "Pozitivni eksponent premakne decimalno vejico v desno, ne v levo."],
        ],
        hint: "Množenje z $10^n$ premakne decimalno vejico za $n$ mest v desno.",
        given: [`a = ${tx(a)}`, `n = ${n}`],
        find: ["a \\cdot 10^n"],
        formula: "a \\cdot 10^n",
        solution: `$${tx(a)} \\cdot 10^{${n}} = ${tx(a)} \\cdot ${10 ** n} = ${tx(v)}$`,
      });
    },
    (r) => {
      const a1 = r.int(1, 3);
      const a2 = r.int(1, 3);
      const n1 = r.int(2, 6);
      const n2 = r.int(2, 6);
      const p = a1 * a2;
      return stevilo({
        text: `Izračunaj zmnožek $(${a1} \\cdot 10^{${n1}}) \\cdot (${a2} \\cdot 10^{${n2}})$ in ga zapiši v obliki $a \\cdot 10^n$, kjer je $1 \\le a < 10$. Koliko je $n$?`,
        value: n1 + n2,
        mistakes: [
          [n1 * n2, "Pri množenju potenc z enako osnovo eksponente seštevaš."],
          [n1 + n2 + 1, "Zmnožek števil pred potencami je manjši od 10, zato eksponenta ne povečaš."],
        ],
        hint: "Množi posebej števila pred potencami in posebej potenci števila 10 (eksponenta seštej).",
        given: [`a_1 = ${a1}`, `a_2 = ${a2}`],
        find: ["n"],
        formula: "10^{n_1} \\cdot 10^{n_2} = 10^{n_1 + n_2}",
        solution: `$${a1} \\cdot ${a2} = ${p}$\n$10^{${n1}} \\cdot 10^{${n2}} = 10^{${n1} + ${n2}} = 10^{${n1 + n2}}$\n$${p} \\cdot 10^{${n1 + n2}}$, torej $n = ${n1 + n2}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ kvadratni koren
const KOREN = {
  1: [
    (r) => {
      const n = r.int(3, 15);
      return stevilo({
        text: `Kvadrat ima ploščino $${n * n}\\ \\mathrm{cm^2}$. Koliko meri njegova stranica?`,
        value: n,
        unit: "cm",
        mistakes: [
          [(n * n) / 2, "Stranica ni polovica ploščine: ploščina kvadrata je $a^2$, zato iščeš koren."],
          [(n * n) / 4, "Pri kvadratu je $S = a^2$, ne $S = 4a$; iščeš koren ploščine."],
        ],
        hint: "Ploščina kvadrata je $S = a^2$, zato je $a = \\sqrt{S}$.",
        given: [dat("S", `${n * n}`, "cm^2")],
        find: ["a"],
        formula: ["S = a^2", "a = \\sqrt{S}"],
        solution: eqs("a", "\\sqrt{S}", `\\sqrt{${qty(n * n, "cm^2")}}`, res(n, 0, "cm")),
      });
    },
    (r) => {
      const a = r.int(2, 10);
      const b = r.int(2, 10);
      return stevilo({
        text: `Izračunaj: $\\sqrt{${a * a}} + \\sqrt{${b * b}}$`,
        value: a + b,
        mistakes: [
          [Math.sqrt(a * a + b * b), "Korena vsote ni vsota korenov: vsak koren izračunaj posebej."],
          [a * a + b * b, "Vsak koren izračunaj posebej, nato seštej."],
        ],
        hint: "Vsak koren izračunaj posebej, nato jih seštej.",
        given: [`\\text{prvo število} = ${a * a}`, `\\text{drugo število} = ${b * b}`],
        find: ["\\sqrt{a} + \\sqrt{b}"],
        formula: "\\sqrt{a^2} = a",
        solution: `$\\sqrt{${a * a}} = ${a}$\n$\\sqrt{${b * b}} = ${b}$\n$\\sqrt{${a * a}} + \\sqrt{${b * b}} = ${a} + ${b} = ${a + b}$`,
      });
    },
  ],
  2: [
    (r) => {
      const n = r.pick([2, 3, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 44, 45]);
      const v = Math.sqrt(n);
      return stevilo({
        text: `Izračunaj $\\sqrt{${n}}$ na dve decimalki natančno.`,
        value: v,
        decimals: 2,
        mistakes: [
          [n / 2, "Koren ni polovica števila: iščeš število, ki pomnoženo samo s seboj da $" + n + "$."],
          [Math.floor(v), "To je celi del; izračunati moraš še decimalki."],
        ],
        hint: "Uporabi tipko $\\sqrt{\\ }$ na računalu ali oceni: koren leži med dvema zaporednima naravnima številoma.",
        given: [`a = ${n}`],
        find: ["\\sqrt{a}"],
        formula: "\\sqrt{a}",
        solution: `$\\sqrt{${n}} ${v === Math.round(v * 100) / 100 ? "=" : "\\approx"} ${tx(v, 2)}$`,
      });
    },
    (r) => {
      const n = r.int(3, 11);
      const m = r.pick(Array.from({ length: 2 * n + 1 }, (_, i) => n * n - n + i).filter((x) => x !== n * n));
      const korenVecji = Math.sqrt(m) > n;
      const options = [`\\sqrt{${m}}`, `${n}`];
      return izbira({
        text: `Katero število je večje: $\\sqrt{${m}}$ ali $${n}$?`,
        options: options.map((o) => `$${o}$`),
        index: korenVecji ? 0 : 1,
        why: korenVecji
          ? [null, `$${n}^2 = ${n * n}$ je manjše od $${m}$, zato je $\\sqrt{${m}}$ večji od $${n}$.`]
          : [`$${n}^2 = ${n * n}$ je večje od $${m}$, zato je $\\sqrt{${m}}$ manjši od $${n}$.`, null],
        hint: "Obe števili primerjaj tako, da ju kvadriraš: večje število ima večji kvadrat.",
        given: [`a = ${m}`, `b = ${n}`],
        find: ["\\sqrt{a}\\ \\text{ali}\\ b"],
        formula: ["\\sqrt{a}^2 = a", "b^2"],
        solution: `$\\sqrt{${m}}^2 = ${m}$\n$${n}^2 = ${n * n}$\n${korenVecji ? `$${m} > ${n * n}$, zato je $\\sqrt{${m}} > ${n}$.` : `$${m} < ${n * n}$, zato je $\\sqrt{${m}} < ${n}$.`}`,
      });
    },
  ],
  3: [
    (r) => {
      const k = r.pick([2, 3, 5]);
      const s = r.int(1, 4);
      const t = r.int(1, 4);
      const a = k * s * s;
      const b = k * t * t;
      return stevilo({
        text: `Izračunaj: $\\sqrt{${a}} \\cdot \\sqrt{${b}}$`,
        value: k * s * t,
        mistakes: [
          [Math.sqrt(a) + Math.sqrt(b), "Koreni se množijo: $\\sqrt{a} \\cdot \\sqrt{b} = \\sqrt{a \\cdot b}$, ne seštevajo."],
          [a * b, "Pozabil si izračunati koren zmnožka."],
        ],
        hint: "$\\sqrt{a} \\cdot \\sqrt{b} = \\sqrt{a \\cdot b}$. Zmnožek je popoln kvadrat.",
        given: [`a = ${a}`, `b = ${b}`],
        find: ["\\sqrt{a} \\cdot \\sqrt{b}"],
        formula: "\\sqrt{a} \\cdot \\sqrt{b} = \\sqrt{a \\cdot b}",
        solution: `$\\sqrt{${a}} \\cdot \\sqrt{${b}} = \\sqrt{${a} \\cdot ${b}} = \\sqrt{${a * b}} = ${k * s * t}$`,
      });
    },
    (r) => {
      const [c, d, e] = r.pick([[5, 3, 4], [13, 5, 12], [10, 6, 8], [17, 8, 15], [25, 7, 24], [15, 9, 12], [20, 12, 16]]);
      return stevilo({
        text: `Izračunaj: $\\sqrt{${c * c} - ${d * d}}$`,
        value: e,
        mistakes: [
          [c - d, "Koren razlike ni razlika korenov: najprej izračunaj razliko pod korenom."],
          [Math.sqrt(c * c + d * d), "Pod korenom je razlika, ne vsota."],
        ],
        hint: "Najprej izračunaj, kaj je pod korenom, nato izračunaj koren.",
        given: [`a = ${c * c}`, `b = ${d * d}`],
        find: ["\\sqrt{a - b}"],
        formula: "\\sqrt{a - b}",
        solution: `$${c * c} - ${d * d} = ${e * e}$\n$\\sqrt{${e * e}} = ${e}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ telesa
const PI = Math.PI;
const U = (r) => r.pick(["cm", "dm", "m"]);

function telo(level, r, topicId = "") {
  const which = ["valj", "piramida", "stozec", "krogla", "prizma"].find((k) => topicId.includes(k)) || r.pick(["valj", "piramida", "stozec", "krogla", "prizma"]);
  const u = U(r);
  const u2 = `${u}²`;
  const V = (o) => stevilo({ decimals: 2, ...o, extra: { alsoAccept: o.v314 != null ? [o.v314] : [] } });
  if (which === "valj") {
    const rad = level === 1 ? r.int(2, 9) : r.dec(1.5, 9, 1);
    const h = level === 1 ? r.int(2, 12) : r.dec(2, 12, 1);
    const Rr = qty(tx(rad), u);
    const H = qty(tx(h), u);
    if (level === 1) {
      const S = 2 * PI * rad * h;
      return V({
        text: `Valj ima polmer osnovne ploskve $r = ${tx(rad)}\\ \\mathrm{${u}}$ in višino $v = ${tx(h)}\\ \\mathrm{${u}}$. Izračunaj ploščino plašča. ${PI_NOTE}`,
        value: S,
        v314: 2 * 3.14 * rad * h,
        unit: u2,
        mistakes: [
          [PI * rad * rad * h, "To je prostornina valja; vprašanje je po plašču."],
          [2 * PI * rad, "To je obseg osnovne ploskve; plašč je pravokotnik z višino $v$."],
          [PI * rad * h, "Plašč je $2 \\pi r v$: obseg osnovne ploskve ($2 \\pi r$) krat višina."],
        ],
        hint: "Plašč valja je pravokotnik: ena stranica je obseg osnovne ploskve, druga višina valja.",
        given: [dat("r", tx(rad), u), dat("v", tx(h), u)],
        find: ["S_{\\text{pl}}"],
        formula: "S_{\\text{pl}} = 2 \\pi r v",
        solution: eqs("S_{\\text{pl}}", "2 \\pi r v", `2 \\cdot \\pi \\cdot ${Rr} \\cdot ${H}`, res(S, 2, u2)),
      });
    }
    if (level === 2) {
      const S = 2 * PI * rad * (rad + h);
      return V({
        text: `Konzerva ima obliko valja s polmerom dna $${tx(rad)}\\ \\mathrm{${u}}$ in višino $${tx(h)}\\ \\mathrm{${u}}$. Kolikšna je površina pločevine, če štejemo dno in pokrov (celotna površina)? ${PI_NOTE}`,
        value: S,
        v314: 2 * 3.14 * rad * (rad + h),
        unit: u2,
        mistakes: [
          [2 * PI * rad * h, "To je samo plašč; prištej še dve osnovni ploskvi (dno in pokrov)."],
          [2 * PI * rad * h + PI * rad * rad, "Valj ima dve osnovni ploskvi (dno in pokrov), ne le ene."],
          [PI * rad * rad * h, "To je prostornina; vprašanje je po površini."],
        ],
        hint: "Celotna površina valja = dve osnovni ploskvi + plašč.",
        given: [dat("r", tx(rad), u), dat("v", tx(h), u)],
        find: ["P"],
        formula: ["P = 2 \\pi r^2 + 2 \\pi r v", "P = 2 \\pi r (r + v)"],
        solution: `$P = 2 \\pi r (r + v) = 2 \\cdot \\pi \\cdot ${Rr} \\cdot (${Rr} + ${H})$\n$P ${res(S, 2, u2)}$`,
      });
    }
    // 3: višina iz prostornine
    const Vv = Math.round(PI * rad * rad * h * 100) / 100; // prostornina, kot je zapisana v besedilu
    const hh = Vv / (PI * rad * rad);
    return V({
      text: `Valj s polmerom osnovne ploskve $r = ${tx(rad)}\\ \\mathrm{${u}}$ ima prostornino $V = ${tx(Vv, 2)}\\ \\mathrm{${u}^3}$. Koliko meri njegova višina? Zaokroži na eno decimalko. Uporabi tipko $\\pi$.`,
      value: hh,
      unit: u,
      decimals: 1,
      mistakes: [
        [Vv / (2 * PI * rad), "V formuli prostornine je $r^2$, ne $2r$: deli s $\\pi r^2$."],
        [Vv / PI, "Deliti moraš še z $r^2$."],
      ],
      hint: "Iz $V = \\pi r^2 v$ izrazi višino: $v = \\dfrac{V}{\\pi r^2}$.",
      given: [dat("r", tx(rad), u), dat("V", tx(Vv, 2), `${u}^3`)],
      find: ["v"],
      formula: "v = \\dfrac{V}{\\pi r^2}",
      solution: eqs("v", "\\dfrac{V}{\\pi r^2}", `\\dfrac{${qty(tx(Vv, 2), `${u}^3`)}}{\\pi \\cdot (${Rr})^2}`, res(hh, 1, u)),
    });
  }
  if (which === "krogla") {
    const rad = level === 1 ? r.int(2, 12) : r.dec(1.5, 12, 1);
    const Rr = qty(tx(rad), u);
    if (level === 1) {
      const S = 4 * PI * rad * rad;
      return V({
        text: `Krogla ima polmer $r = ${tx(rad)}\\ \\mathrm{${u}}$. Izračunaj njeno površino. ${PI_NOTE}`,
        value: S,
        v314: 4 * 3.14 * rad * rad,
        unit: u2,
        mistakes: [
          [(4 / 3) * PI * rad ** 3, "To je prostornina krogle; vprašanje je po površini."],
          [PI * rad * rad, "To je ploščina kroga; površina krogle je štirikrat večja."],
          [4 * PI * rad, "Polmer moraš kvadrirati: $P = 4 \\pi r^2$."],
        ],
        hint: "Površina krogle je štirikratnik ploščine velikega kroga.",
        given: [dat("r", tx(rad), u)],
        find: ["P"],
        formula: "P = 4 \\pi r^2",
        solution: eqs("P", "4 \\pi r^2", `4 \\cdot \\pi \\cdot (${Rr})^2`, res(S, 2, u2)),
      });
    }
    if (level === 2) {
      const d = r.int(4, 24);
      const rr = d / 2;
      const S = 4 * PI * rr * rr;
      return V({
        text: `Žoga ima premer $${d}\\ \\mathrm{cm}$. Kolikšna je njena površina? ${PI_NOTE}`,
        value: S,
        v314: 4 * 3.14 * rr * rr,
        unit: "cm²",
        mistakes: [
          [4 * PI * d * d, "V formulo vstavi polmer, ne premera: $r = d : 2$."],
        ],
        hint: "Najprej izračunaj polmer: $r = d : 2$, nato $P = 4 \\pi r^2$.",
        given: [dat("d", `${d}`, "cm")],
        find: ["P"],
        formula: ["r = \\dfrac{d}{2}", "P = 4 \\pi r^2"],
        solution: `$r = \\dfrac{d}{2} = \\dfrac{${qty(d, "cm")}}{2} = ${qty(tx(rr), "cm")}$\n${eqs("P", "4 \\pi r^2", `4 \\cdot \\pi \\cdot (${qty(tx(rr), "cm")})^2`, res(S, 2, "cm²"))}`,
      });
    }
    const S = Math.round(4 * PI * rad * rad * 100) / 100; // površina, kot je zapisana v besedilu
    return V({
      text: `Površina krogle je $${tx(S, 2)}\\ \\mathrm{${u2.replace("²", "^2")}}$. Koliko meri njen polmer? Zaokroži na eno decimalko. Uporabi tipko $\\pi$.`,
      value: Math.sqrt(S / (4 * PI)),
      unit: u,
      decimals: 1,
      mistakes: [
        [S / (4 * PI), "To je $r^2$; izračunati moraš še koren."],
        [S / (2 * PI), "Površina krogle je $4 \\pi r^2$: deli s $4 \\pi$, nato koreni."],
      ],
      hint: "Iz $P = 4 \\pi r^2$ izrazi $r^2$, nato izračunaj koren.",
      given: [dat("P", tx(S, 2), u2)],
      find: ["r"],
      formula: "r = \\sqrt{\\dfrac{P}{4 \\pi}}",
      solution: eqs("r", "\\sqrt{\\dfrac{P}{4 \\pi}}", `\\sqrt{\\dfrac{${qty(tx(S, 2), u2)}}{4 \\pi}}`, res(Math.sqrt(S / (4 * PI)), 1, u)),
    });
  }
  if (which === "stozec") {
    const [rad, h, s] = r.pick([[3, 4, 5], [6, 8, 10], [5, 12, 13], [8, 15, 17], [9, 12, 15], [12, 16, 20]]);
    if (level === 1) {
      return stevilo({
        text: `Stožec ima polmer osnovne ploskve $r = ${rad}\\ \\mathrm{${u}}$ in višino $v = ${h}\\ \\mathrm{${u}}$. Koliko meri stranica stožca $s$?`,
        value: s,
        unit: u,
        mistakes: [
          [rad + h, "Stranica stožca je hipotenuza pravokotnega trikotnika s katetama $r$ in $v$: uporabi Pitagorov izrek."],
          [Math.sqrt(h * h - rad * rad), "Hipotenuza je $s$: $s^2 = r^2 + v^2$, ne razlika."],
        ],
        hint: "Polmer, višina in stranica stožca tvorijo pravokotni trikotnik: $s^2 = r^2 + v^2$.",
        given: [dat("r", `${rad}`, u), dat("v", `${h}`, u)],
        find: ["s"],
        formula: "s = \\sqrt{r^2 + v^2}",
        solution: eqs("s", "\\sqrt{r^2 + v^2}", `\\sqrt{(${qty(rad, u)})^2 + (${qty(h, u)})^2}`, `\\sqrt{${rad * rad + h * h}\\ \\mathrm{${u2.replace("²", "^2")}}}`, res(s, 0, u)),
      });
    }
    if (level === 2) {
      const S = PI * rad * s;
      return V({
        text: `Stožec ima polmer osnovne ploskve $r = ${rad}\\ \\mathrm{${u}}$ in stranico $s = ${s}\\ \\mathrm{${u}}$. Izračunaj ploščino plašča. ${PI_NOTE}`,
        value: S,
        v314: 3.14 * rad * s,
        unit: u2,
        mistakes: [
          [PI * rad * rad, "To je ploščina osnovne ploskve; plašč je $\\pi r s$."],
          [2 * PI * rad * s, "Plašč stožca je polovica: $\\pi r s$, ne $2 \\pi r s$."],
        ],
        hint: "Plašč stožca je krožni izsek: $S_{\\text{pl}} = \\pi r s$.",
        given: [dat("r", `${rad}`, u), dat("s", `${s}`, u)],
        find: ["S_{\\text{pl}}"],
        formula: "S_{\\text{pl}} = \\pi r s",
        solution: eqs("S_{\\text{pl}}", "\\pi r s", `\\pi \\cdot ${qty(rad, u)} \\cdot ${qty(s, u)}`, res(S, 2, u2)),
      });
    }
    const P = PI * rad * (rad + s);
    return V({
      text: `Stožec ima polmer osnovne ploskve $r = ${rad}\\ \\mathrm{${u}}$ in višino $v = ${h}\\ \\mathrm{${u}}$. Kolikšna je njegova celotna površina? ${PI_NOTE}`,
      value: P,
      v314: 3.14 * rad * (rad + s),
      unit: u2,
      mistakes: [
        [PI * rad * s, "To je samo plašč; prištej še osnovno ploskev $\\pi r^2$."],
        [PI * rad * (rad + h), "V formulo vstavi stranico $s$, ne višine $v$: $P = \\pi r (r + s)$."],
      ],
      hint: "Najprej izračunaj stranico $s = \\sqrt{r^2 + v^2}$, nato $P = \\pi r^2 + \\pi r s$.",
      given: [dat("r", `${rad}`, u), dat("v", `${h}`, u)],
      find: ["P"],
      formula: ["s = \\sqrt{r^2 + v^2}", "P = \\pi r (r + s)"],
      solution: `$s = \\sqrt{(${qty(rad, u)})^2 + (${qty(h, u)})^2} = ${qty(s, u)}$\n${eqs("P", "\\pi r (r + s)", `\\pi \\cdot ${qty(rad, u)} \\cdot (${qty(rad, u)} + ${qty(s, u)})`, res(P, 2, u2))}`,
    });
  }
  if (which === "piramida") {
    const [a, h, vs] = r.pick([[6, 4, 5], [10, 12, 13], [16, 15, 17], [8, 3, 5], [12, 8, 10], [20, 24, 26]]); // vs² = v² + (a/2)² (AUDIT-320)
    const P0 = a * a;
    if (level === 1) {
      return stevilo({
        text: `Pravilna štiristrana piramida ima osnovni rob $a = ${a}\\ \\mathrm{${u}}$. Kolikšna je ploščina njene osnovne ploskve?`,
        value: P0,
        unit: u2,
        mistakes: [
          [4 * a, "To je obseg osnovne ploskve; ploščina kvadrata je $a^2$."],
          [2 * a, "Ploščina kvadrata je $a^2$, ne $2a$."],
        ],
        hint: "Osnovna ploskev pravilne štiristrane piramide je kvadrat.",
        given: [dat("a", `${a}`, u)],
        find: ["O"],
        formula: "O = a^2",
        solution: eqs("O", "a^2", `(${qty(a, u)})^2`, res(P0, 0, u2)),
      });
    }
    if (level === 2) {
      return stevilo({
        text: `Pravilna štiristrana piramida ima osnovni rob $a = ${a}\\ \\mathrm{${u}}$ in višino $v = ${h}\\ \\mathrm{${u}}$. Koliko meri višina stranske ploskve $v_s$?`,
        value: vs,
        unit: u,
        mistakes: [
          // enaki ali si preblizu, da bi diagnoza ločila razlago: ostane samo vsota
          ...(Math.abs(Math.sqrt(h * h + a * a) - (h + a / 2)) / (h + a / 2) > 0.1 ? [[Math.sqrt(h * h + a * a), "V pravokotnem trikotniku je ena kateta $v$, druga polovica osnovnega roba $\\dfrac{a}{2}$."]] : []),
          [h + a / 2, "Višina stranske ploskve je hipotenuza: uporabi Pitagorov izrek."],
        ],
        hint: "Višina piramide, polovica osnovnega roba in višina stranske ploskve tvorijo pravokotni trikotnik.",
        given: [dat("a", `${a}`, u), dat("v", `${h}`, u)],
        find: ["v_s"],
        formula: "v_s = \\sqrt{v^2 + \\left(\\dfrac{a}{2}\\right)^2}",
        solution: eqs("v_s", "\\sqrt{v^2 + \\left(\\dfrac{a}{2}\\right)^2}", `\\sqrt{(${qty(h, u)})^2 + (${qty(a / 2, u)})^2}`, res(vs, 0, u)),
      });
    }
    const P = a * a + 2 * a * vs;
    return stevilo({
      text: `Pravilna štiristrana piramida ima osnovni rob $a = ${a}\\ \\mathrm{${u}}$ in višino stranske ploskve $v_s = ${vs}\\ \\mathrm{${u}}$. Kolikšna je njena celotna površina?`,
      value: P,
      unit: u2,
      mistakes: [
        [2 * a * vs, "To je samo plašč; prištej še osnovno ploskev $a^2$."],
        [a * a + a * vs, "Plašč sestavljajo štiri trikotniki s ploščino $\\dfrac{a \\cdot v_s}{2}$: skupaj $2 a v_s$."],
        [a * a * vs, "Plašč je $2 a v_s$, ne $a^2 \\cdot v_s$."],
      ],
      hint: "Površina = osnovna ploskev + plašč iz štirih enakih trikotnikov.",
      given: [dat("a", `${a}`, u), dat("v_s", `${vs}`, u)],
      find: ["P"],
      formula: ["P = a^2 + 4 \\cdot \\dfrac{a \\cdot v_s}{2}", "P = a^2 + 2 a v_s"],
      solution: `$P = a^2 + 2 a v_s = (${qty(a, u)})^2 + 2 \\cdot ${qty(a, u)} \\cdot ${qty(vs, u)}$\n$P ${res(P, 0, u2)}$`,
    });
  }
  // prizma (kvader/kocka)
  const a = r.int(2, 10);
  const b = r.int(2, 10);
  const c = r.int(2, 10);
  if (level === 1) {
    const P = 2 * (a * b + a * c + b * c);
    return stevilo({
      text: `Kvader ima robove $a = ${a}\\ \\mathrm{${u}}$, $b = ${b}\\ \\mathrm{${u}}$ in $c = ${c}\\ \\mathrm{${u}}$. Kolikšna je njegova površina?`,
      value: P,
      unit: u2,
      mistakes: [
        [a * b * c, "To je prostornina; vprašanje je po površini."],
        [a * b + a * c + b * c, "Kvader ima po dve enaki ploskvi vsake vrste: vsoto pomnoži z 2."],
        [4 * (a + b + c), "To je vsota vseh robov; površina je vsota ploščin ploskev."],
      ],
      hint: "Kvader ima tri pare enakih ploskev: $ab$, $ac$ in $bc$.",
      given: [dat("a", `${a}`, u), dat("b", `${b}`, u), dat("c", `${c}`, u)],
      find: ["P"],
      formula: "P = 2(ab + ac + bc)",
      solution: eqs("P", "2(ab + ac + bc)", `2 \\cdot (${a} \\cdot ${b} + ${a} \\cdot ${c} + ${b} \\cdot ${c})\\ \\mathrm{${u2.replace("²", "^2")}}`, res(P, 0, u2)),
    });
  }
  if (level === 2) {
    const e = r.int(2, 12);
    return stevilo({
      text: `Kocka ima rob $a = ${e}\\ \\mathrm{${u}}$. Kolikšna je njena površina?`,
      value: 6 * e * e,
      unit: u2,
      mistakes: [
        [e ** 3, "To je prostornina kocke; vprašanje je po površini."],
        [4 * e * e, "Kocka ima šest ploskev, ne štirih."],
        [6 * e, "Ploščina ene ploskve je $a^2$, ne $a$."],
      ],
      hint: "Kocka ima šest skladnih kvadratnih ploskev.",
      given: [dat("a", `${e}`, u)],
      find: ["P"],
      formula: "P = 6 a^2",
      solution: eqs("P", "6 a^2", `6 \\cdot (${qty(e, u)})^2`, res(6 * e * e, 0, u2)),
    });
  }
  const e = r.int(2, 9);
  const Vk = e ** 3;
  return stevilo({
    text: `Kocka ima prostornino $${Vk}\\ \\mathrm{${u}^3}$. Kolikšna je njena površina?`,
    value: 6 * e * e,
    unit: u2,
    mistakes: [
      [Vk * 6, "Najprej izračunaj rob kocke: $a = \\sqrt[3]{V}$."],
      [e * e, "To je ploščina ene ploskve; kocka ima šest ploskev."],
    ],
    hint: "Iz prostornine izračunaj rob kocke: $a = \\sqrt[3]{V}$, nato $P = 6a^2$.",
    given: [dat("V", `${Vk}`, `${u}^3`)],
    find: ["P"],
    formula: ["a = \\sqrt[3]{V}", "P = 6 a^2"],
    solution: `$a = \\sqrt[3]{${Vk}} = ${qty(e, u)}$\n${eqs("P", "6 a^2", `6 \\cdot (${qty(e, u)})^2`, res(6 * e * e, 0, u2))}`,
  });
}

// ------------------------------------------------------------ podobnost
const PODOBNOST = {
  1: [
    (r) => {
      const k = r.int(2, 5);
      const a = r.int(2, 9);
      return stevilo({
        text: `Trikotnika sta podobna. Stranica manjšega trikotnika meri $${a}\\ \\mathrm{cm}$, istoležna stranica večjega pa $${a * k}\\ \\mathrm{cm}$. Koliko je razmerje podobnosti $k$ (večji : manjši)?`,
        value: k,
        mistakes: [
          [1 / k, "Razmerje podobnosti je pri večjem trikotniku večje od 1: deli večjo stranico z manjšo."],
          [a * k - a, "Razmerje je kvocient stranic, ne razlika."],
        ],
        hint: "Razmerje podobnosti je kvocient istoležnih stranic: $k = \\dfrac{a'}{a}$.",
        given: [dat("a", `${a}`, "cm"), dat("a'", `${a * k}`, "cm")],
        find: ["k"],
        formula: "k = \\dfrac{a'}{a}",
        solution: eqs("k", "\\dfrac{a'}{a}", `\\dfrac{${qty(a * k, "cm")}}{${qty(a, "cm")}}`, `${k}`),
      });
    },
    (r) => {
      const k = r.int(2, 4);
      const o = r.int(6, 30);
      return stevilo({
        text: `Trikotnika sta podobna z razmerjem podobnosti $k = ${k}$. Manjši trikotnik ima obseg $${o}\\ \\mathrm{cm}$. Kolikšen je obseg večjega trikotnika?`,
        value: o * k,
        unit: "cm",
        mistakes: [
          [o * k * k, "Obseg se poveča za $k$, kvadrat razmerja velja za ploščino."],
          [o + k, "Obseg večjega trikotnika je $k$-krat večji, ne za $k$ večji."],
        ],
        hint: "Vse dolžine, tudi obseg, se pri podobnosti povečajo za razmerje $k$.",
        given: [dat("k", `${k}`, ""), dat("o", `${o}`, "cm")],
        find: ["o'"],
        formula: "o' = k \\cdot o",
        solution: eqs("o'", "k \\cdot o", `${k} \\cdot ${qty(o, "cm")}`, res(o * k, 0, "cm")),
      });
    },
  ],
  2: [
    (r) => {
      const k = r.pick([2, 3, 4, 1.5, 2.5]);
      const P = r.int(4, 30);
      return stevilo({
        text: `Trikotnika sta podobna z razmerjem podobnosti $k = ${tx(k)}$. Manjši trikotnik ima ploščino $${P}\\ \\mathrm{cm^2}$. Kolikšna je ploščina večjega trikotnika?`,
        value: P * k * k,
        unit: "cm²",
        decimals: 2,
        mistakes: [
          [P * k, "Ploščina se poveča za kvadrat razmerja podobnosti, ne za $k$."],
          [P + k * k, "Ploščina večjega je $k^2$-krat večja, ne za $k^2$ večja."],
        ],
        hint: "Pri podobnosti se ploščine razmerajo kot kvadrat razmerja podobnosti: $P' = k^2 \\cdot P$.",
        given: [dat("k", tx(k), ""), dat("P", `${P}`, "cm^2")],
        find: ["P'"],
        formula: "P' = k^2 \\cdot P",
        solution: eqs("P'", "k^2 \\cdot P", `${tx(k)}^2 \\cdot ${qty(P, "cm^2")}`, `${tx(k * k)} \\cdot ${qty(P, "cm^2")}`, res(P * k * k, 2, "cm²".replace("²", "^2"))),
      });
    },
    (r) => {
      const a = r.int(2, 6);
      const b = r.int(2, 6);
      const c = r.int(2, 6);
      const x = (c * b) / a;
      return stevilo({
        text: `Premica, vzporedna stranici $BC$, seka stranici $AB$ in $AC$ trikotnika $ABC$ v točkah $D$ in $E$. Velja $|AD| = ${a}\\ \\mathrm{cm}$, $|DB| = ${b}\\ \\mathrm{cm}$ in $|AE| = ${c}\\ \\mathrm{cm}$. Koliko meri $|EC|$? Zaokroži na dve decimalki.`,
        value: x,
        unit: "cm",
        decimals: 2,
        mistakes: [
          [(a * c) / b, "Razmerji sta $|AD| : |DB| = |AE| : |EC|$; razmerje obrni pravilno."],
          [a + b + c, "Dolžin ne seštevaš: uporabi enakost razmerij (Talesov izrek)."],
        ],
        hint: "Talesov izrek: $\\dfrac{|AD|}{|DB|} = \\dfrac{|AE|}{|EC|}$.",
        given: [dat("|AD|", `${a}`, "cm"), dat("|DB|", `${b}`, "cm"), dat("|AE|", `${c}`, "cm")],
        find: ["|EC|"],
        formula: "\\dfrac{|AD|}{|DB|} = \\dfrac{|AE|}{|EC|}",
        solution: `$\\dfrac{${a}}{${b}} = \\dfrac{${c}}{|EC|}$\n${eqs("|EC|", "\\dfrac{|DB| \\cdot |AE|}{|AD|}", `\\dfrac{${b} \\cdot ${c}}{${a}}\\ \\mathrm{cm}`, res(x, 2, "cm"))}`,
      });
    },
  ],
  3: [
    (r) => {
      const k = r.pick([2, 3, 4, 5]);
      const P = r.int(2, 12);
      return stevilo({
        text: `Podobna trikotnika imata ploščini $${P}\\ \\mathrm{cm^2}$ in $${P * k * k}\\ \\mathrm{cm^2}$. Koliko je razmerje podobnosti $k$ (večji : manjši)?`,
        value: k,
        mistakes: [
          [k * k, "To je razmerje ploščin; razmerje podobnosti je njegov koren."],
          [1 / k, "Razmerje podobnosti je pri večjem trikotniku večje od 1."],
        ],
        hint: "Razmerje ploščin je $k^2$, zato je $k = \\sqrt{\\dfrac{P'}{P}}$.",
        given: [dat("P", `${P}`, "cm^2"), dat("P'", `${P * k * k}`, "cm^2")],
        find: ["k"],
        formula: "k = \\sqrt{\\dfrac{P'}{P}}",
        solution: eqs("k", "\\sqrt{\\dfrac{P'}{P}}", `\\sqrt{\\dfrac{${P * k * k}}{${P}}}`, `\\sqrt{${k * k}}`, `${k}`),
      });
    },
    (r) => {
      const a = r.int(3, 9);
      const b = r.int(4, 12);
      const a2 = r.int(a + 1, a * 3);
      const b2 = (b * a2) / a;
      const koncna = (10000 * a2) % a === 0; // 8/3 ostane ulomek, ne 2,6667 z enačajem
      const k = koncna ? tx(a2 / a, 4) : `\\dfrac{${a2}}{${a}}`;
      return stevilo({
        text: `Trikotnika sta podobna. Prvi ima stranici $a = ${a}\\ \\mathrm{cm}$ in $b = ${b}\\ \\mathrm{cm}$, drugi pa istoležni stranici $a' = ${a2}\\ \\mathrm{cm}$ in $b'$. Koliko meri $b'$? Zaokroži na dve decimalki.`,
        value: b2,
        unit: "cm",
        decimals: 2,
        mistakes: [
          [b + (a2 - a), "Podobnost ohranja razmerja, ne razlik: $\\dfrac{a'}{a} = \\dfrac{b'}{b}$."],
          [(a * b) / a2, "Razmerje podobnosti je $\\dfrac{a'}{a}$: pomnoži z njim, ne deli."],
        ],
        hint: "Razmerje podobnosti je $k = \\dfrac{a'}{a}$; stranico $b$ pomnoži s $k$.",
        given: [dat("a", `${a}`, "cm"), dat("b", `${b}`, "cm"), dat("a'", `${a2}`, "cm")],
        find: ["b'"],
        formula: ["k = \\dfrac{a'}{a}", "b' = k \\cdot b"],
        solution: `$k = \\dfrac{${a2}}{${a}}${koncna ? ` = ${k}` : ""}$\n${eqs("b'", "k \\cdot b", `${k} \\cdot ${qty(b, "cm")}`, res(b2, 2, "cm"))}`,
      });
    },
  ],
};

const gen = (id, topics, table) => ({
  id,
  topics,
  gen(level, r) {
    return izberi(r, table[lvl(level)]);
  },
});

export const OBLIKE_MAT_OS = [
  gen("odstotki-druge", ["MAT-OS-7/odstotni-racun"], ODSTOTKI),
  gen("koti-trikotnika-druge", ["MAT-OS-7/vrste-trikotnikov-in-notranji-koti", "MAT-OS-7/vrste-kotov-in-pari-kotov"], KOTI),
  gen("potence-druge", ["MAT-OS-8/potence-z-naravnimi-eksponenti", "MAT-OS-8/zapis-z-desetiskimi-potencami"], POTENCE),
  gen("kvadratni-koren-druge", ["MAT-OS-8/kvadratni-koren", "MAT-OS-8/kvadrat-stevila", "MAT-OS-8/realna-stevila"], KOREN),
  {
    id: "telesa-druge",
    topics: ["MAT-OS-9/prizma", "MAT-OS-9/valj", "MAT-OS-9/piramida", "MAT-OS-9/stozec", "MAT-OS-9/krogla"],
    gen: (level, r, topicId) => telo(lvl(level), r, topicId),
  },
  gen("podobnost-druge", ["MAT-OS-9/podobni-trikotniki", "MAT-OS-9/talesov-izrek"], PODOBNOST),
];
