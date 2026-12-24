// Dodatne oblike nalog za kemijo v 8. razredu in splošno kemijo 1. letnika (kisline in baze, enačbe, reakcija, atom, periodni
// sistem): generatorji »…-druge« ob obstoječih v kem.js in dodatne-os-fiz-kem.js. Snovi in vezi: oblike-kem-snovi.js.
import { tx } from "./mat.js";
import { EQUATIONS, atomCount } from "./kem.js";
import { qty, dat } from "./oblike-pomocniki.js";
import { f, ff, ion, kol, rez, ulomek, vpr, st, trditve, gen, EL20, el, IONI, naboj, nabojOzn, lupine, protone, nevtrone, elektrone, predlogSZ } from "./oblike-kem-pomocniki.js";

const MOLEKUL = ["molekula", "molekuli", "molekule", "molekul"];
const vMolekulah = (n) => (n === 1 ? "v $1$ molekuli" : `v $${n}$ molekulah`);

// ------------------------------------------------------------ pH in kisline ter baze
const PH_T = [
  "nižji pH pomeni bolj kislo raztopino",
  "raztopina s pH 7 je nevtralna",
  "raztopina s pH 9 je bazična",
  "če kisli raztopini dolivamo vodo, se njen pH približuje 7",
  "pH-meter izmeri pH natančneje kot indikatorski papirček",
  "zelo kisle in zelo bazične raztopine so jedke",
];
const PH_F = [
  ["višji pH pomeni bolj kislo raztopino", "Višji pH pomeni manj kislo oziroma bolj bazično raztopino."],
  ["raztopina s pH 5 je bazična", "Raztopina s pH pod 7 je kisla."],
  ["raztopina s pH 8 je kisla", "Raztopina s pH nad 7 je bazična."],
  ["jedke so samo kisle raztopine, bazične pa ne", "Tudi zelo bazične raztopine so jedke, npr. čistilo za odtoke."],
  ["če kisli raztopini dolivamo vodo, postane bazična", "Z vodo se pH kisle raztopine približuje 7, čez 7 pa ne gre."],
  ["raztopina s pH 3 je manj kisla kot raztopina s pH 6", "Nižji pH pomeni bolj kislo raztopino, zato je bolj kisla tista s pH 3."],
];
const phOzn = (x) => `raztopina s pH $${tx(x)}$`;
// Znane tekočine s približnim celim pH (vrednost je podana v besedilu).
const TEKOCINE = [["limonin sok", 2], ["kis", 3], ["paradižnikov sok", 4], ["črna kava", 5], ["deževnica", 6], ["morska voda", 8], ["milnica", 10]];
const PARI_TEKOCIN = TEKOCINE.flatMap((x) => TEKOCINE.map((y) => [x, y])).filter(([x, y]) => y[1] > x[1] && y[1] - x[1] <= 5);

const PH = {
  1: [
    (r) => trditve(r, "o pH-lestvici", PH_T, PH_F, "pH pod 7 je kislo, 7 nevtralno, nad 7 bazično. Vsak korak pomeni desetkratno spremembo."),
    (r) => {
      const kisla = r.next() < 0.5;
      // vsaj ena raztopina je res kisla oziroma bazična: med samimi kislimi ne sprašujemo po »najbolj bazični«
      const v = new Set([(kisla ? r.int(1, 13) : r.int(15, 27)) / 2]);
      while (v.size < 4) v.add(r.int(1, 27) / 2);
      const pH = r.shuffle([...v]);
      const ok = kisla ? Math.min(...pH) : Math.max(...pH);
      const seznam = pH.map((x) => `$${tx(x)}$`).join("; ");
      return vpr(
        r,
        `Štirim raztopinam smo izmerili pH: ${seznam}. Katera je najbolj ${kisla ? "kisla" : "bazična"}?`,
        phOzn(ok),
        pH.filter((x) => x !== ok).map((x) => [phOzn(x), kisla ? `Bolj kisla je raztopina z nižjim pH; med izmerjenimi je najnižji ${tx(ok).replace("{,}", ",")}.` : `Bolj bazična je raztopina z višjim pH; med izmerjenimi je najvišji ${tx(ok).replace("{,}", ",")}.`]),
        "Nižji pH pomeni bolj kislo, višji pH bolj bazično raztopino.",
        `${kisla ? "Najbolj kisla je raztopina z najnižjim pH" : "Najbolj bazična je raztopina z najvišjim pH"}: $\\mathrm{pH} = ${tx(ok)}$.`,
      );
    },
    (r) => {
      const vrsta = r.pick(["kisla", "nevtralna", "bazična"]);
      const pH = vrsta === "kisla" ? r.int(1, 4) : vrsta === "nevtralna" ? 7 : r.int(10, 12);
      if (r.next() < 0.6) {
        const barva = { kisla: "rdeče", nevtralna: "vijolično", bazična: "modro" };
        return vpr(
          r,
          `V raztopino s pH $${pH}$ kanemo raztopino lakmusa. Kako se obarva?`,
          barva[vrsta],
          [...Object.entries(barva).filter(([k]) => k !== vrsta).map(([k, b]) => [b, `${b[0].toUpperCase()}${b.slice(1)} se lakmus obarva, če je raztopina ${k}; ta je ${vrsta}.`]), ["ostane brezbarvno", "Lakmus ima v vsaki raztopini barvo; brezbarven v kislem in nevtralnem je fenolftalein."]],
          "Lakmus je v kislem rdeč, v nevtralnem vijoličen, v bazičnem moder.",
          `Raztopina s pH $${pH}$ je ${vrsta}, zato se lakmus obarva ${barva[vrsta]}.`,
        );
      }
      const roza = vrsta === "bazična";
      return vpr(
        r,
        `V raztopino s pH $${pH}$ kanemo fenolftalein. Kaj opazimo?`,
        roza ? "raztopina se obarva rožnato" : "raztopina ostane brezbarvna",
        [
          roza ? ["raztopina ostane brezbarvna", "Brezbarven je fenolftalein v kislem in nevtralnem; ta raztopina je bazična."] : ["raztopina se obarva rožnato", `Rožnat je fenolftalein samo v bazičnem; ta raztopina je ${vrsta}.`],
          ["raztopina se obarva modro", "Modro se v bazičnem obarva lakmus, ne fenolftalein."],
          ["raztopina se obarva rdeče kot lakmus v kislini", "To velja za lakmus; fenolftalein je v kislem brezbarven."],
        ],
        "Fenolftalein je obarvan samo v bazičnih raztopinah.",
        `Raztopina s pH $${pH}$ je ${vrsta}. Fenolftalein je rožnat samo v bazičnem, zato ${roza ? "se raztopina obarva rožnato" : "raztopina ostane brezbarvna"}.`,
      );
    },
  ],
  2: [
    (r) => {
      const v = new Set();
      while (v.size < 6) v.add(r.int(1, 27) / 2);
      const pH = [...v];
      const kisle = r.next() < 0.5;
      const izb = pH.filter((x) => (kisle ? x < 7 : x > 7));
      const druge = pH.filter((x) => (kisle ? x > 7 : x < 7));
      return st({
        text: `Učenci so šestim raztopinam izmerili pH: ${pH.map((x) => `$${tx(x)}$`).join("; ")}. Koliko od teh raztopin je ${kisle ? "kislih" : "bazičnih"}?`,
        value: izb.length,
        mistakes: [
          [druge.length, kisle ? "To je število bazičnih raztopin; kisle imajo pH pod 7." : "To je število kislih raztopin; bazične imajo pH nad 7."],
          [6 - druge.length, "Raztopina s pH 7 je nevtralna, zato je ne štejemo."],
        ],
        hint: `${kisle ? "Kisle" : "Bazične"} so raztopine s pH ${kisle ? "pod" : "nad"} 7.`,
        given: pH.map((x, i) => `\\mathrm{pH}_{${i + 1}} = ${tx(x)}`),
        find: [`N(\\text{${kisle ? "kisle" : "bazične"}})`],
        formula: kisle ? "\\mathrm{pH} < 7: \\text{kisla}" : "\\mathrm{pH} > 7: \\text{bazična}",
        solution: `${izb.length ? `${kisle ? "Pod" : "Nad"} 7 so: ${izb.map((x) => `$${tx(x)}$`).join("; ")}.` : `Nobena vrednost ni ${kisle ? "pod" : "nad"} 7.`}\n$N = ${izb.length}$`,
      });
    },
    (r) => {
      const kisla = r.next() < 0.5;
      const pH = (kisla ? r.int(2, 13) : r.int(15, 26)) / 2;
      const d = Math.abs(7 - pH);
      return st({
        text: `Raztopini s pH $${tx(pH)}$ po kapljicah dodajamo ${kisla ? "raztopino baze" : "kislino"}, dokler ni raztopina nevtralna. Za koliko enot se pH ${kisla ? "zviša" : "zniža"}?`,
        value: d,
        mistakes: [
          [7, "To je končni pH; iščemo razliko med začetnim in končnim pH."],
          [pH, "To je začetni pH; iščemo, za koliko se spremeni do 7."],
          [14 - pH, "Nevtralna raztopina ima pH 7, ne 14."],
        ],
        hint: "Nevtralna raztopina ima pH 7. Izračunaj razliko do začetnega pH.",
        given: [`\\mathrm{pH}_z = ${tx(pH)}`],
        find: ["\\Delta \\mathrm{pH}"],
        formula: kisla ? "\\Delta \\mathrm{pH} = 7 - \\mathrm{pH}_z" : "\\Delta \\mathrm{pH} = \\mathrm{pH}_z - 7",
        solution: kisla ? `$\\Delta \\mathrm{pH} = 7 - ${tx(pH)} = ${tx(d)}$` : `$\\Delta \\mathrm{pH} = ${tx(pH)} - 7 = ${tx(d)}$`,
      });
    },
    (r) => {
      const kisla = r.next() < 0.5;
      const pH = kisla ? r.int(1, 5) : r.int(9, 13);
      const ok = kisla ? "pH se zviša, vendar ne preseže 7" : "pH se zniža, vendar ne pade pod 7";
      return vpr(
        r,
        `Raztopini s pH $${pH}$ dolivamo destilirano vodo. Kaj se dogaja s pH raztopine?`,
        ok,
        [
          [kisla ? "pH se zviša in po dolgem dolivanju preseže 7" : "pH se zniža in po dolgem dolivanju pade pod 7", "Voda je nevtralna, zato se pH le približuje 7."],
          [kisla ? "pH se zniža" : "pH se zviša", `Z dolivanjem vode je raztopina vedno manj ${kisla ? "kisla" : "bazična"}, zato se pH približuje 7.`],
          ["pH ostane enak", `Raztopina je vse bolj razredčena, zato je manj ${kisla ? "kisla" : "bazična"}.`],
        ],
        "Destilirana voda ima pH približno 7. Razredčenje pH približa tej vrednosti.",
        `Raztopina s pH $${pH}$ je ${kisla ? "kisla" : "bazična"}. Z vodo jo razredčimo, zato je vse manj ${kisla ? "kisla" : "bazična"}: ${ok}.`,
      );
    },
  ],
  3: [
    (r) => {
      const d = r.int(1, 4);
      const a = r.int(1, 7 - d + 2);
      const b = a + d;
      return st({
        text: `Raztopina A ima pH $${a}$, raztopina B pa pH $${b}$. Kolikokrat več oksonijevih ionov $\\mathrm{H_3O^+}$ je v raztopini A kot v enaki prostornini raztopine B?`,
        value: 10 ** d,
        mistakes: [
          [d, "Vsaka enota pH pomeni desetkratno spremembo, zato razlike ne beremo neposredno."],
          [10 * d, "Vsak korak množi z 10: pri več korakih deset pomnožimo s seboj, ne s številom korakov."],
          [b / a, "pH-jev ne delimo; šteje razlika med njima."],
        ],
        hint: "Ko se pH zniža za 1, je oksonijevih ionov desetkrat več. Preštej korake med obema vrednostma.",
        given: [`\\mathrm{pH}_A = ${a}`, `\\mathrm{pH}_B = ${b}`],
        find: ["k"],
        formula: "k = 10^{\\mathrm{pH}_B - \\mathrm{pH}_A}",
        solution: `$\\mathrm{pH}_B - \\mathrm{pH}_A = ${b} - ${a} = ${d}$\n$k = 10^{${d}} = ${tx(10 ** d)}$`,
      });
    },
    (r) => {
      const d = r.int(1, 3);
      const vec = r.next() < 0.5;
      const z = vec ? r.int(d + 2, 8) : r.int(2, 9 - d);
      const k = vec ? z - d : z + d;
      const kaj = r.pick(["V raztopini v čaši", "V raztopini v bučki", "V raztopini v epruveti"]);
      return st({
        text: `${kaj} izmerimo pH $${z}$. Pozneje je v enaki prostornini $${tx(10 ** d)}$-krat ${vec ? "več" : "manj"} oksonijevih ionov $\\mathrm{H_3O^+}$. Kolikšen je takrat pH?`,
        value: k,
        mistakes: [
          [vec ? z + d : z - d >= 0 ? z - d : NaN, `${vec ? "Več" : "Manj"} oksonijevih ionov pomeni ${vec ? "nižji" : "višji"} pH.`],
          [z, "Število oksonijevih ionov se je spremenilo, zato se spremeni tudi pH."],
        ],
        hint: "Desetkratna sprememba števila oksonijevih ionov je ena enota pH; $n$ je število takih sprememb. Več ionov pomeni nižji pH.",
        given: [`\\mathrm{pH}_1 = ${z}`, `k = ${tx(10 ** d)}`],
        find: ["\\mathrm{pH}_2"],
        formula: vec ? "\\mathrm{pH}_2 = \\mathrm{pH}_1 - n" : "\\mathrm{pH}_2 = \\mathrm{pH}_1 + n",
        solution: `$${tx(10 ** d)} = 10^{${d}}$, zato se pH ${vec ? "zniža" : "zviša"} za $${d}$.\n$\\mathrm{pH}_2 = ${z} ${vec ? "-" : "+"} ${d} = ${k}$`,
      });
    },
    (r) => {
      const [x, y] = r.pick(PARI_TEKOCIN);
      const d = y[1] - x[1];
      return st({
        text: `Izmerimo približne vrednosti pH: ${x[0]} $${x[1]}$, ${y[0]} $${y[1]}$. Kolikokrat manj oksonijevih ionov $\\mathrm{H_3O^+}$ je v enaki prostornini tekočine z višjim pH?`,
        value: 10 ** d,
        mistakes: [
          [d, "Vsaka enota pH pomeni desetkratno spremembo, zato razlike ne beremo neposredno."],
          [10 * d, "Vsak korak množi z 10: pri več korakih deset pomnožimo s seboj, ne s številom korakov."],
        ],
        hint: "Ko se pH zviša za 1, je oksonijevih ionov desetkrat manj.",
        given: [`\\mathrm{pH}_1 = ${x[1]}`, `\\mathrm{pH}_2 = ${y[1]}`],
        find: ["k"],
        formula: "k = 10^{\\mathrm{pH}_2 - \\mathrm{pH}_1}",
        solution: `$\\mathrm{pH}_2 - \\mathrm{pH}_1 = ${y[1]} - ${x[1]} = ${d}$\n$k = 10^{${d}} = ${tx(10 ** d)}$`,
      });
    },
  ],
};

// Kisline in baze: [formula, ime, rodilnik, število H+ oz. OH-]
const KISLINE = [
  ["HCl", "klorovodikova kislina", "klorovodikove kisline", 1],
  ["HNO3", "dušikova(V) kislina", "dušikove(V) kisline", 1],
  ["H2SO4", "žveplova(VI) kislina", "žveplove(VI) kisline", 2],
  ["H3PO4", "fosforjeva(V) kislina", "fosforjeve(V) kisline", 3],
  ["CH3COOH", "etanojska (ocetna) kislina", "etanojske (ocetne) kisline", 1],
];
const BAZE = [
  ["NaOH", "natrijev hidroksid", "natrijevega hidroksida", 1],
  ["KOH", "kalijev hidroksid", "kalijevega hidroksida", 1],
  ["LiOH", "litijev hidroksid", "litijevega hidroksida", 1],
  ["Ca(OH)2", "kalcijev hidroksid", "kalcijevega hidroksida", 2],
  ["Mg(OH)2", "magnezijev hidroksid", "magnezijevega hidroksida", 2],
  ["Ba(OH)2", "barijev hidroksid", "barijevega hidroksida", 2],
];
const SOLI = [["NaCl", "natrijev klorid"], ["KNO3", "kalijev nitrat"], ["CaCl2", "kalcijev klorid"], ["Na2SO4", "natrijev sulfat"], ["MgSO4", "magnezijev sulfat"], ["KCl", "kalijev klorid"]];
const DRUGE_SNOVI = [["CH4", "metan"], ["O2", "kisik"], ["C2H5OH", "etanol"], ["C6H12O6", "glukoza"], ["N2", "dušik"]];

const KB_T = [
  "raztopine kislin in baz prevajajo električni tok",
  "raztopine hidroksidov so na otip spolzke",
  "neznanih raztopin nikoli ne okušamo",
  "kislina z apnencem reagira, nastaja ogljikov dioksid",
  "hidroksidi, kot je natrijev hidroksid, dajo z vodo bazično raztopino",
  "žveplova(VI) kislina je jedka",
];
const KB_F = [
  ["vsaka kislina je nevarna in je ni v živilih", "Šibke kisline so tudi v živilih, npr. etanojska kislina v kisu in citronska kislina v limoni."],
  ["raztopina baze obarva lakmus rdeče", "V bazični raztopini je lakmus moder, rdeč je v kisli."],
  ["raztopine baz ne prevajajo električnega toka", "Tudi raztopine baz vsebujejo ione, zato tok prevajajo."],
  ["cink v klorovodikovi kislini odda kisik", "Pri reakciji kovine s kislino nastaja vodik."],
  ["raztopina kisline ima pH nad 7", "Raztopina kisline ima pH pod 7."],
  ["neznano kislino najvarneje prepoznamo po okusu", "Neznanih snovi nikoli ne okušamo; uporabimo indikator."],
];

const KISLINE_BAZE = {
  1: [
    (r) => trditve(r, "o kislinah in bazah", KB_T, KB_F, "Pomisli na barvo indikatorja, pH in reakcije s kovinami ter apnencem."),
    (r) => {
      const isciKislino = r.next() < 0.5;
      const [ok] = r.pick(isciKislino ? KISLINE : BAZE);
      const druga = r.pick(isciKislino ? BAZE : KISLINE)[0];
      const sol = r.pick(SOLI)[0];
      const tretja = r.pick(DRUGE_SNOVI)[0];
      return vpr(
        r,
        `Med snovmi ${r.shuffle([ok, druga, sol, tretja]).map(ff).join(", ")} poišči ${isciKislino ? "kislino" : "bazo"}. Katera je?`,
        ff(ok),
        [
          [ff(druga), isciKislino ? "To je hidroksid, torej baza." : "To je kislina: v vodi odda vodikove ione."],
          [ff(sol), "To je sol, sestavljena iz ionov kovine in kislinskega ostanka."],
          [ff(tretja), tretja === "C2H5OH" ? (isciKislino ? "Etanol je alkohol; njegova raztopina v vodi ni kisla." : "Etanol je alkohol; skupina OH je vezana kovalentno, zato raztopina ni bazična.") : "Ta snov ni ne kislina ne baza."],
        ],
        isciKislino ? "Kislina v vodi odda vodikove ione; formula se navadno začne s H, pri etanojski kislini je kisli vodik v skupini COOH." : "Baze so hidroksidi kovin: v formuli imajo kovino in skupino OH.",
        `${ff(ok)} je ${isciKislino ? KISLINE.find((k) => k[0] === ok)[1] : BAZE.find((k) => k[0] === ok)[1]}.`,
      );
    },
    (r) => {
      const vse = [...KISLINE, ...BAZE];
      const [form, ime] = r.pick(vse);
      const wrong = r.shuffle([...vse, ...SOLI].filter((x) => x[0] !== form)).slice(0, 3);
      return vpr(
        r,
        `Kako imenujemo spojino s formulo ${ff(form)}?`,
        ime,
        wrong.map(([g, i]) => [i, `Ta spojina ima formulo ${ff(g)}.`]),
        "Poglej, ali je v formuli kovina s skupino OH (hidroksid) ali vodik s kislinskim ostankom (kislina).",
        `${ff(form)} je ${ime}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [kaj, plin] = r.pick([["košček magnezija", "vodik"], ["košček cinka", "vodik"], ["košček apnenca", "ogljikov dioksid"], ["jajčno lupino, ki je pretežno iz kalcijevega karbonata,", "ogljikov dioksid"], ["košček marmorja", "ogljikov dioksid"], ["magnezijev trak", "vodik"]]);
      const kis = r.pick(["klorovodikovo kislino", "etanojsko (ocetno) kislino"]);
      const razlaga = plin === "vodik" ? "Pri reakciji neplemenite kovine s kislino nastaja vodik." : "Pri reakciji karbonata s kislino nastaja ogljikov dioksid.";
      return vpr(
        r,
        `V razredčeno ${kis} damo ${kaj} in opazimo mehurčke plina. Kateri plin nastaja?`,
        plin,
        [["kisik", razlaga], [plin === "vodik" ? "ogljikov dioksid" : "vodik", razlaga], ["dušik", "Dušika v nobenem od reaktantov ni."]],
        "Kovina s kislino da vodik, apnenec (karbonat) s kislino pa ogljikov dioksid.",
        razlaga,
      );
    },
    (r) => {
      const baza = r.pick(BAZE);
      const n = r.int(5, 30);
      return st({
        text: `V vodi se ${kol(n, ["raztopi", "raztopita", "raztopijo", "raztopi"])} $${n}$ ${kol(n, ["formulska enota", "formulski enoti", "formulske enote", "formulskih enot"])} ${baza[2]} ${ff(baza[0])} in popolnoma ${kol(n, ["razpade", "razpadeta", "razpadejo", "razpade"])} na ione. Koliko ionov $\\mathrm{OH^-}$ nastane?`,
        value: n * baza[3],
        mistakes: [
          [baza[3] === 2 ? n : NaN, "V formuli sta dve skupini OH, zato nastaneta iz vsake enote dva iona."],
          [n * (baza[3] + 1), "To je število vseh ionov; vprašanje je samo o hidroksidnih."],
          [baza[3] === 1 ? 2 * n : NaN, "V formuli je ena skupina OH, zato nastane iz vsake enote en ion."],
        ],
        hint: "Iz formule preberi, koliko skupin OH je v eni formulski enoti, in pomnoži s številom enot.",
        given: [`N(\\text{enote}) = ${n}`],
        find: ["N(\\mathrm{OH^-})"],
        formula: `N(\\mathrm{OH^-}) = ${baza[3]} \\cdot N(\\text{enote})`,
        solution: `Ena enota ${ff(baza[0])} da $${baza[3]}$ ${baza[3] === 1 ? "ion" : "iona"} $\\mathrm{OH^-}$.\n$N(\\mathrm{OH^-}) = ${baza[3]} \\cdot ${n} = ${n * baza[3]}$`,
      });
    },
  ],
  3: [
    (r) => {
      const baza = r.next() < 0.5;
      const kisk = r.pick(KISLINE.slice(0, 3));
      const hid = r.pick(BAZE.filter((b) => b[3] !== kisk[3]));
      const m = r.int(1, 20);
      // št. molekul kisline je večkratnik, da je število enot baze celo
      const nK = m * hid[3];
      const nB = m * kisk[3];
      const [dano, isk, nd, ni] = baza ? [kisk, hid, nK, nB] : [hid, kisk, nB, nK];
      const enote = kol(nd, dano === kisk ? ["molekulo", "molekuli", "molekule", "molekul"] : ["formulsko enoto", "formulski enoti", "formulske enote", "formulskih enot"]);
      return st({
        text: `V vodi raztopimo $${nd}$ ${enote} ${dano[2]} ${ff(dano[0])}. Najmanj koliko ${isk === kisk ? "molekul" : "formulskih enot"} ${isk[2]} ${ff(isk[0])} potrebujemo, da raztopino popolnoma nevtraliziramo?`,
        value: ni,
        mistakes: [
          [nd, `Ena molekula kisline odda ${kisk[3]} ${kisk[3] === 1 ? "ion H⁺" : "iona H⁺"}, ena enota baze pa da ${hid[3]} ${hid[3] === 1 ? "ion OH⁻" : "iona OH⁻"}, zato razmerje ni 1 : 1.`],
          [(nd * nd) / ni, "Razmerje je obrnjeno: ionov H⁺ in OH⁻ mora biti enako."],
        ],
        hint: "Število ionov H⁺ iz kisline mora biti enako številu ionov OH⁻ iz baze.",
        given: [`N(${f(dano[0])}) = ${nd}`],
        find: [`N(${f(isk[0])})`],
        formula: "N(\\mathrm{H^+}) = N(\\mathrm{OH^-})",
        solution: `$N(\\mathrm{${baza ? "H^+" : "OH^-"}}) = ${dano[3]} \\cdot ${nd} = ${dano[3] * nd}$\n$N(${f(isk[0])}) = ${isk[3] === 1 ? "" : `\\dfrac{${dano[3] * nd}}{${isk[3]}} = `}${ni}$`,
      });
    },
    (r) => {
      const vrsta = r.pick(["kislina", "baza", "sol"]);
      const opis = {
        kislina: ["lakmus obarva rdeče, z apnencem pa nastaja plin", "raztopina klorovodikove kisline"],
        baza: ["lakmus obarva modro, fenolftalein pa rožnato", "raztopina natrijevega hidroksida"],
        sol: ["lakmus obarva vijolično, dobro prevaja električni tok in z apnencem ne reagira", "raztopina natrijevega klorida"],
      };
      const oznaka = r.pick(["A", "B", "C", "X", "Y"]);
      const kdo = r.pick(["Učenci preiskujejo", "Laborantka preiskuje", "Pri pouku preiskujemo", "Kemik preiskuje"]);
      const razlaga = { kislina: "Kislina bi lakmus obarvala rdeče in reagirala z apnencem.", baza: "Baza bi lakmus obarvala modro.", sol: "Raztopina te soli je nevtralna, lakmus je v njej vijoličen." };
      return vpr(
        r,
        `${kdo} neznano raztopino ${oznaka}: ${opis[vrsta][0]}. Katera raztopina je to?`,
        opis[vrsta][1],
        [...Object.keys(opis).filter((k) => k !== vrsta).map((k) => [opis[k][1], razlaga[k]]), ["destilirana voda", "Destilirana voda je nevtralna in električni tok zelo slabo prevaja."]],
        "Najprej iz barve indikatorja določi, ali je raztopina kisla, nevtralna ali bazična.",
        `Raztopina ${opis[vrsta][0]}. To je ${opis[vrsta][1]}.`,
      );
    },
  ],
};

// ------------------------------------------------------------ enačbe
const coef = (k) => (k === 1 ? "" : `${k}\\,`);
const stran = (arr, c) => arr.map((x, i) => `${coef(c[i])}${f(x)}`).join(" + ");
const enacba = (e, c = e.c) => `${stran(e.l, c)} \\rightarrow ${stran(e.r, c.slice(e.l.length))}`;
const surova = (e) => `${e.l.map(f).join(" + ")} \\rightarrow ${e.r.map(f).join(" + ")}`;
const vsi = (e) => [...e.l, ...e.r];
const elementi = (e) => [...new Set(vsi(e).flatMap((x) => Object.keys(atomCount(x))))];
const stevec = (arr, c, x) => arr.reduce((s, g, i) => s + c[i] * (atomCount(g)[x] || 0), 0);
const urejena = (e, c) => elementi(e).every((x) => stevec(e.l, c, x) === stevec(e.r, c.slice(e.l.length), x));
const EL_ROD = { H: "vodika", C: "ogljika", N: "dušika", O: "kisika", Na: "natrija", Mg: "magnezija", Al: "aluminija", S: "žvepla", Cl: "klora", K: "kalija", Ca: "kalcija", Fe: "železa", P: "fosforja" };
const ZAPISI = ["H2O", "CO2", "NH3", "CH4", "H2SO4", "CaCO3", "Al2O3", "Fe2O3", "C2H6", "HNO3", "MgCl2", "H3PO4", "Na2SO4", "C3H8", "SO3"];
const ZAPISI_OKLEPAJ = ["Ca(OH)2", "Mg(OH)2", "Al(OH)3", "Al2(SO4)3", "Ca3(PO4)2", "Ca(NO3)2", "Mg(NO3)2", "Fe(OH)3", "Al(NO3)3"];

function stejAtome(r, zapisi) {
  const g = r.pick(zapisi);
  const at = Object.entries(atomCount(g));
  const [x, n] = r.pick(at.filter(([, k]) => k > 1).length ? at.filter(([, k]) => k > 1) : at);
  const k = r.int(2, 8);
  const oklepaj = g.includes("(");
  return st({
    text: `Koliko atomov ${EL_ROD[x]} je v zapisu $${k}\\,${f(g)}$?`,
    value: k * n,
    mistakes: [
      [n, "Upoštevaj še koeficient pred formulo: pove, koliko formulskih enot imamo."],
      [k + n, "Koeficient in število atomov v formuli zmnožiš, ne sešteješ."],
      [k, "Upoštevaj še indeks: v eni formulski enoti je več atomov tega elementa."],
    ],
    hint: oklepaj ? "Indeks za oklepajem pomnoži vse atome v oklepaju. Nato pomnoži še s koeficientom." : "Število atomov je koeficient krat indeks ob simbolu elementa.",
    given: [`k = ${k}`],
    find: [`N(\\mathrm{${x}})`],
    formula: "N = k \\cdot i",
    solution: `V eni enoti ${ff(g)} je atomov ${EL_ROD[x]}: $i = ${n}$.\n$N(\\mathrm{${x}}) = ${k} \\cdot ${n} = ${k * n}$`,
  });
}

function pravilnaEnacba(r, raven) {
  const e = r.pick(EQUATIONS.filter((q) => q.level === raven && vsi(q).length <= 4 && q.c.some((k) => k > 1)));
  const napacne = [];
  const poskusi = [e.c.map(() => 1), ...e.c.flatMap((_, i) => [1, -1].map((d) => e.c.map((k, j) => (i === j ? k + d : k))))];
  for (const c of poskusi) {
    if (c.some((k) => k < 1) || urejena(e, c) || napacne.some(([z]) => z === `$${enacba(e, c)}$`)) continue;
    const x = elementi(e).find((q) => stevec(e.l, c, q) !== stevec(e.r, c.slice(e.l.length), q));
    napacne.push([`$${enacba(e, c)}$`, `Pri elementu ${x} se števili atomov ne ujemata: levo ${stevec(e.l, c, x)}, desno ${stevec(e.r, c.slice(e.l.length), x)}.`]);
  }
  return vpr(
    r,
    `Katera enačba za reakcijo $${surova(e)}$ je pravilno urejena?`,
    `$${enacba(e)}$`,
    napacne,
    "Za vsak element preštej atome na levi in desni strani.",
    `$$${enacba(e)}$$\n${elementi(e).map((x) => `$\\mathrm{${x}}$: levo $${stevec(e.l, e.c, x)}$, desno $${stevec(e.r, e.c.slice(e.l.length), x)}$`).join("\n")}`,
  );
}

function manjkaKoeficient(r, ravni) {
  const e = r.pick(EQUATIONS.filter((q) => ravni.includes(q.level) && q.c.some((k) => k > 1)));
  const i = r.pick(e.c.map((k, j) => (k > 1 ? j : -1)).filter((j) => j >= 0));
  const g = vsi(e)[i];
  const levo = i < e.l.length;
  const clen = (x, j) => (j === i ? `\\square\\,${f(x)}` : `${coef(e.c[j])}${f(x)}`);
  const zapis = `${e.l.map(clen).join(" + ")} \\rightarrow ${e.r.map((x, j) => clen(x, j + e.l.length)).join(" + ")}`;
  // Element, iz katerega koeficient določimo: v iskani snovi in čim manj drugih snoveh iste strani.
  const x = Object.keys(atomCount(g)).sort((p, q) => vsi(e).filter((s) => atomCount(s)[p]).length - vsi(e).filter((s) => atomCount(s)[q]).length)[0];
  const lev = stevec(e.l, e.c, x);
  const nx = atomCount(g)[x];
  const drugi = lev - e.c[i] * nx;
  return st({
    text: `V enačbi manjka en koeficient. Katero število sodi v kvadratek?\n\n$$${zapis}$$`,
    value: e.c[i],
    mistakes: [
      [1, "Brez koeficienta se števili atomov na levi in desni ne ujemata."],
      [nx > 1 ? e.c[i] * nx : NaN, `To je število atomov ${EL_ROD[x] ?? `elementa ${x}`}; deliti ga moraš še z indeksom v formuli.`],
      [e.c[i] + 1, "Znova preštej atome na obeh straneh."],
    ],
    hint: `Preštej atome $\\mathrm{${x}}$ na strani, kjer so vsi koeficienti znani.`,
    find: undefined,
    given: undefined,
    formula: false,
    solution: `Atomov $\\mathrm{${x}}$ mora biti na obeh straneh $${lev}$${drugi ? `; druge snovi na ${levo ? "levi" : "desni"} jih prispevajo $${drugi}$` : ""}.\nV eni enoti ${ff(g)} jih je $${nx}$.\n$\\square = ${drugi ? `\\dfrac{${lev} - ${drugi}}{${nx}}` : nx === 1 ? `${lev}` : `\\dfrac{${lev}}{${nx}}`}${drugi || nx > 1 ? ` = ${e.c[i]}` : ""}$`,
  });
}

const MOLEKULSKE = { H2: "vodika", O2: "kisika", N2: "dušika", Cl2: "klora", H2O: "vode", NH3: "amonijaka", CO2: "ogljikovega dioksida", CO: "ogljikovega oksida", CH4: "metana", C2H6: "etana", C3H8: "propana", C4H10: "butana", HCl: "vodikovega klorida", SO2: "žveplovega dioksida", SO3: "žveplovega trioksida", NO: "dušikovega oksida", NO2: "dušikovega dioksida", H2O2: "vodikovega peroksida", C2H5OH: "etanola" };
function razmerjeMolekul(r, ravni) {
  const e = r.pick(EQUATIONS.filter((q) => ravni.includes(q.level) && vsi(q).filter((x) => MOLEKULSKE[x]).length === vsi(q).length));
  const [i, j] = r.pick(e.c.flatMap((a, p) => e.c.map((b, q) => [p, q])).filter(([p, q]) => p < e.l.length && p !== q && e.c[p] !== e.c[q]));
  const [A, B] = [vsi(e)[i], vsi(e)[j]];
  const m = r.int(2, 12);
  const nA = m * e.c[i];
  const nB = m * e.c[j];
  const produkt = j >= e.l.length;
  return st({
    text: `Reakcija poteka po enačbi $${enacba(e)}$. Koliko molekul ${MOLEKULSKE[B]} ${produkt ? "nastane pri popolni reakciji" : "potrebujemo za popolno reakcijo"} $${nA}$ molekul ${MOLEKULSKE[A]}?`,
    value: nB,
    mistakes: [
      [nA, "Razmerje molekul preberi iz koeficientov; tu ni 1 : 1."],
      [(nA * e.c[i]) / e.c[j], "Razmerje koeficientov si obrnil."],
      [nA * e.c[j], "Število molekul najprej deli s koeficientom pred snovjo, ki jo poznaš."],
    ],
    hint: "Koeficienti povedo razmerje med številom molekul.",
    given: [`N(${f(A)}) = ${nA}`],
    find: [`N(${f(B)})`],
    formula: `N(${f(B)}) = ${ulomek(e.c[j], e.c[i])} \\cdot N(${f(A)})`,
    solution: `$N(${f(B)}) = ${ulomek(e.c[j], e.c[i])} \\cdot N(${f(A)})$\n$N(${f(B)}) = ${ulomek(e.c[j], e.c[i])} \\cdot ${nA} = ${nB}$`,
  });
}

const ENACBE = {
  1: [(r) => stejAtome(r, ZAPISI), (r) => pravilnaEnacba(r, 1), (r) => stejAtome(r, ZAPISI)],
  2: [(r) => stejAtome(r, ZAPISI_OKLEPAJ), (r) => pravilnaEnacba(r, 2), (r) => manjkaKoeficient(r, [1, 2])],
  3: [(r) => manjkaKoeficient(r, [3]), (r) => razmerjeMolekul(r, [1, 2, 3]), (r) => razmerjeMolekul(r, [2, 3])],
};

// ------------------------------------------------------------ kemijska reakcija
const REAKCIJE = [
  ["Pri gorenju magnezija se magnezij spoji s kisikom v magnezijev oksid.", ["magnezij", "kisik"], ["magnezijev oksid"]],
  ["Pri segrevanju se železo in žveplo spojita v železov sulfid.", ["železo", "žveplo"], ["železov sulfid"]],
  ["Pri gorenju metana metan reagira s kisikom, nastaneta ogljikov dioksid in voda.", ["metan", "kisik"], ["ogljikov dioksid", "voda"]],
  ["Natrij reagira s klorom, nastane natrijev klorid.", ["natrij", "klor"], ["natrijev klorid"]],
  ["Vodik zgori v kisiku, nastane voda.", ["vodik", "kisik"], ["voda"]],
  ["Pri močnem segrevanju kalcijev karbonat razpade na kalcijev oksid in ogljikov dioksid.", ["kalcijev karbonat"], ["kalcijev oksid", "ogljikov dioksid"]],
  ["Pri elektrolizi voda razpade na vodik in kisik.", ["voda"], ["vodik", "kisik"]],
  ["Cink reagira s klorovodikovo kislino, nastaneta cinkov klorid in vodik.", ["cink", "klorovodikova kislina"], ["cinkov klorid", "vodik"]],
  ["Pri fotosintezi iz ogljikovega dioksida in vode nastaneta glukoza in kisik.", ["ogljikov dioksid", "voda"], ["glukoza", "kisik"]],
];
const KEMIJSKE = ["gorenje sveče", "rjavenje železa", "kisanje mleka", "pečenje kruha", "gnitje jabolka", "fotosinteza v listih", "gorenje lesa"];
const FIZIKALNE = ["taljenje ledu", "raztapljanje sladkorja v vodi", "izhlapevanje vode iz luže", "razbitje kozarca", "drobljenje krede", "zvijanje žice", "rosenje oken", "ločevanje železnih opilkov z magnetom"];
const KR_T = [
  "pri kemijski reakciji nastanejo nove snovi",
  "masa reaktantov je enaka masi produktov",
  "reaktante zapišemo levo, produkte desno od puščice",
  "atomi se pri reakciji le prerazporedijo",
  "število atomov vsakega elementa ostane enako",
  "tudi plin, ki pri reakciji nastane, ima maso",
];
const KR_F = [
  ["pri kemijski reakciji atomi izginejo", "Atomi se ohranijo, spremeni se le, kako so povezani."],
  ["masa produktov je vedno večja od mase reaktantov", "Skupna masa se pri kemijski reakciji ohrani."],
  ["vsaka sprememba barve dokazuje kemijsko reakcijo", "Sprememba barve je le znak; barva se spremeni tudi pri redčenju ali mešanju."],
  ["taljenje ledu je kemijska reakcija", "Led in voda sta ista snov, zato je to fizikalna sprememba."],
  ["pri gorenju snov izgine brez sledu", "Nastanejo produkti, pogosto plini, ki imajo maso."],
  ["snovi, ki pri reakciji nastanejo, imenujemo reaktanti", "Snovi, ki nastanejo, so produkti; reaktanti se porabijo."],
];
// Masna razmerja (zaokrožena na cela števila): snovi A + B → C
const MASNA = [
  ["magnezij", "magnezija", "kisik", "kisika", "magnezijevega oksida", 3, 2],
  ["ogljik", "ogljika", "kisik", "kisika", "ogljikovega dioksida", 3, 8],
  ["vodik", "vodika", "kisik", "kisika", "vode", 1, 8],
  ["kalcij", "kalcija", "kisik", "kisika", "kalcijevega oksida", 5, 2],
  ["železo", "železa", "žveplo", "žvepla", "železovega(II) sulfida", 7, 4],
  ["baker", "bakra", "kisik", "kisika", "bakrovega(II) oksida", 4, 1],
];
const REAKCIJA = {
  1: [
    (r) => trditve(r, "o kemijski reakciji", KR_T, KR_F, "Pri reakciji nastanejo nove snovi, atomi in skupna masa pa se ohranijo."),
    (r) => {
      const [opis, reakt, prod] = r.pick(REAKCIJE);
      const isci = r.next() < 0.5 ? "reaktant" : "produkt";
      const [da, ne] = isci === "reaktant" ? [reakt, prod] : [prod, reakt];
      const druge = r.shuffle(["helij", "srebro", "amonijak", "argon"]).map((s) => [s, "Ta snov v opisani reakciji ne sodeluje."]);
      const ok = r.pick(da);
      return vpr(
        r,
        `${opis} Katera od naštetih snovi je ${isci}?`,
        ok,
        [...ne.map((s) => [s, isci === "reaktant" ? "Ta snov pri reakciji nastane, zato je produkt." : "Ta snov se pri reakciji porabi, zato je reaktant."]), ...druge].slice(0, 3),
        "Reaktanti se porabijo, produkti nastanejo.",
        `${reakt.length > 1 ? "Reaktanta sta" : "Reaktant je"} ${reakt.join(" in ")}, ${prod.length > 1 ? "produkta" : "produkt"} pa ${prod.join(" in ")}.`,
      );
    },
    (r) => {
      const kem = r.next() < 0.5;
      const [da, ne] = kem ? [KEMIJSKE, FIZIKALNE] : [FIZIKALNE, KEMIJSKE];
      const ok = r.pick(da);
      const wrong = r.shuffle(ne).slice(0, 3);
      return vpr(
        r,
        `Med spremembami ${r.shuffle([ok, ...wrong]).join(", ")} je le ena ${kem ? "kemijska" : "fizikalna"}. Katera?`,
        ok,
        wrong.map((x) => [x, kem ? "Snov ostane ista, zato je to fizikalna sprememba." : "Nastanejo nove snovi, zato je to kemijska sprememba."]),
        "Vprašaj se, ali nastane nova snov.",
        kem ? `Pri tej spremembi nastanejo nove snovi: ${ok}.` : `Pri tej spremembi snov ostane ista: ${ok}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [, Arod, , Brod, Crod, a, b] = r.pick(MASNA);
      const k = r.int(2, 24) / 2;
      const [mA, mB] = [a * k, b * k];
      const mC = mA + mB;
      const isciC = r.next() < 0.4;
      return st(
        isciC
          ? {
              text: `$${tx(mA)}\\ \\mathrm{g}$ ${Arod} popolnoma zreagira ${predlogSZ(mB)} $${tx(mB)}\\ \\mathrm{g}$ ${Brod}. Koliko gramov ${Crod} nastane?`,
              value: mC,
              unit: "g",
              mistakes: [
                [Math.abs(mA - mB), "Masi reaktantov sešteješ: vsa snov preide v produkt."],
                [mA * mB, "Masi reaktantov sešteješ, ne zmnožiš."],
              ],
              hint: "Masa produkta je enaka vsoti mas reaktantov.",
              given: [dat("m_1", tx(mA), "g"), dat("m_2", tx(mB), "g")],
              find: ["m"],
              formula: "m = m_1 + m_2",
              solution: `$m = m_1 + m_2$\n$m = ${qty(tx(mA), "g")} + ${qty(tx(mB), "g")} = ${qty(tx(mC), "g")}$`,
            }
          : {
              text: `Iz $${tx(mA)}\\ \\mathrm{g}$ ${Arod} in dovolj ${Brod} nastane $${tx(mC)}\\ \\mathrm{g}$ ${Crod}. Koliko gramov ${Brod} se je porabilo?`,
              value: mB,
              unit: "g",
              mistakes: [
                [mA + mC, "Masa produkta že vsebuje oba reaktanta, zato maso prvega odšteješ."],
                [mC, "To je masa produkta; odštej maso prvega reaktanta."],
              ],
              hint: "Masa reaktantov skupaj je enaka masi produkta.",
              given: [dat("m_1", tx(mA), "g"), dat("m", tx(mC), "g")],
              find: ["m_2"],
              formula: "m_2 = m - m_1",
              solution: `$m_2 = m - m_1$\n$m_2 = ${qty(tx(mC), "g")} - ${qty(tx(mA), "g")} = ${qty(tx(mB), "g")}$`,
            },
      );
    },
    (r) => {
      const k = r.int(2, 40);
      const [mz, mk] = [2.5 * k, 1.4 * k];
      return st({
        text: `V odprti posodi močno segrevamo $${tx(mz)}\\ \\mathrm{g}$ kalcijevega karbonata, dokler ves ne razpade na kalcijev oksid in ogljikov dioksid. Ostane $${tx(mk)}\\ \\mathrm{g}$ trdnega kalcijevega oksida. Koliko gramov ogljikovega dioksida je ušlo v zrak?`,
        value: mz - mk,
        unit: "g",
        mistakes: [
          [mz + mk, "Plin je del začetne mase, zato masi odšteješ."],
          [mz, "Del snovi ostane kot trdni kalcijev oksid."],
        ],
        hint: "Masa plina je razlika med začetno maso in maso trdne snovi, ki ostane.",
        given: [dat("m_1", tx(mz), "g"), dat("m_2", tx(mk), "g")],
        find: ["m(\\mathrm{CO_2})"],
        formula: "m(\\mathrm{CO_2}) = m_1 - m_2",
        solution: `$m(\\mathrm{CO_2}) = m_1 - m_2$\n$m(\\mathrm{CO_2}) = ${qty(tx(mz), "g")} - ${qty(tx(mk), "g")} = ${qty(tx(Math.round((mz - mk) * 10) / 10), "g")}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [Aime, Arod, Bime, Brod, Crod, a, b] = r.pick(MASNA);
      const mA = r.int(12, 60);
      const mC = (mA * (a + b)) / a;
      return st({
        text: `${Aime[0].toUpperCase()}${Aime.slice(1)} in ${Bime} reagirata v masnem razmerju približno $${a} : ${b}$. Koliko gramov ${Crod} nastane iz $${mA}\\ \\mathrm{g}$ ${Arod}, če je ${Brod} dovolj? Zaokroži na eno decimalko.`,
        value: mC,
        unit: "g",
        decimals: 1,
        mistakes: [
          [(mA * b) / a, `To je masa ${Brod}; masa produkta je vsota mas obeh reaktantov.`],
          [(mA * a) / b, "Razmerje si obrnil."],
          [mA + b, "Drugi reaktant moraš najprej izračunati iz razmerja."],
        ],
        hint: `Iz razmerja izračunaj maso ${Brod}, nato masi seštej.`,
        given: [dat("m_1", mA, "g"), `m_1 : m_2 = ${a} : ${b}`],
        find: ["m"],
        formula: [`m_2 = ${ulomek(b, a)} \\cdot m_1`, "m = m_1 + m_2"],
        solution: `$m_2 = ${ulomek(b, a)} \\cdot ${qty(mA, "g")} ${rez((mA * b) / a, 2, "g")}$\n$m = m_1 + m_2 = ${ulomek(a + b, a)} \\cdot ${qty(mA, "g")} ${rez(mC, 1, "g")}$`,
      });
    },
    (r) => {
      const [Aime, Arod, Bime, Brod, , a, b] = r.pick(MASNA);
      const k = r.int(2, 9);
      const vec = r.int(1, 9);
      const [mA, mB] = [a * k, b * k + vec];
      return st({
        text: `${Aime[0].toUpperCase()}${Aime.slice(1)} in ${Bime} reagirata v masnem razmerju približno $${a} : ${b}$. V zaprti posodi je $${mA}\\ \\mathrm{g}$ ${Arod} in $${mB}\\ \\mathrm{g}$ ${Brod}. ${Aime[0].toUpperCase()}${Aime.slice(1)} popolnoma zreagira. Koliko gramov ${Brod} ostane?`,
        value: vec,
        unit: "g",
        mistakes: [
          [b * k, `To je masa ${Brod}, ki se porabi, ne tista, ki ostane.`],
          [Math.abs(mB - mA), "Snovi ne reagirata v enakih masah; upoštevaj razmerje."],
          [0, "Snov, ki je je več, kot je potrebno, deloma ostane."],
        ],
        hint: `Iz razmerja izračunaj, koliko ${Brod} se porabi, in odštej od začetne mase.`,
        given: [dat("m_1", mA, "g"), dat("m_2", mB, "g"), `m_1 : m_2' = ${a} : ${b}`],
        find: ["m_o"],
        formula: [`m_2' = ${ulomek(b, a)} \\cdot m_1`, "m_o = m_2 - m_2'"],
        solution: `$m_2' = ${ulomek(b, a)} \\cdot ${qty(mA, "g")} = ${qty(b * k, "g")}$\n$m_o = ${qty(mB, "g")} - ${qty(b * k, "g")} = ${qty(vec, "g")}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ zgradba atoma
const ZA_T = [
  "v jedru so protoni in nevtroni",
  "vrstno število pove število protonov",
  "nevtralen atom ima enako število protonov in elektronov",
  "izotopi istega elementa imajo različno število nevtronov",
  "masno število je vsota števila protonov in nevtronov",
  "elektroni so v elektronski ovojnici, zunaj jedra",
];
const ZA_F = [
  ["v jedru so protoni in elektroni", "V jedru so protoni in nevtroni; elektroni so v ovojnici."],
  ["nevtron ima negativen naboj", "Nevtron nima naboja, negativen naboj ima elektron."],
  ["izotopi istega elementa imajo različno število protonov", "Izotopi imajo enako število protonov, razlikujejo se po številu nevtronov."],
  ["masno število je vsota števila protonov in elektronov", "Masno število šteje protone in nevtrone."],
  ["skoraj vsa masa atoma je v elektronih", "Elektroni so zelo lahki; skoraj vsa masa je v jedru."],
  ["atom, ki odda elektron, postane negativen ion", "Ko atom odda elektron, ima več protonov kot elektronov, zato je ion pozitiven."],
];
// Naravni izotopi: [ime v rodilniku, simbol, A1, delež v %, A2]
// brez parov, pri katerih je navadno povprečje obeh masnih števil kar zaokrožen pravi rezultat (Cu, Ga, Br, Ag, In):
// napaka »64« bi dobila odgovor »izračun je pravilen, popravi zaokroževanje«
const IZOTOPI = [["klora", "Cl", 35, 75.8, 37], ["bora", "B", 10, 19.9, 11], ["litija", "Li", 6, 7.6, 7], ["kalija", "K", 39, 93.3, 41]];
const jedro = (e, A = e.A) => `\\mathrm{^{${A}}_{${e.Z}}${e.s}}`;

const atomIzDelcev = (r) => {
  const e = r.pick(EL20.slice(1));
  const N = e.A - e.Z + r.pick([0, 0, 1, 2]);
  return st({
    text: `Atom ima v jedru ${protone(e.Z)} in ${nevtrone(N)}. Kolikšno je masno število tega atoma?`,
    value: e.Z + N,
    mistakes: [
      [e.Z, "To je vrstno število; prištej še nevtrone."],
      [N, "To je število nevtronov; prištej še protone."],
      [2 * e.Z + N, "Elektronov v masno število ne štejemo."],
    ],
    hint: "Masno število je vsota števila protonov in nevtronov.",
    given: [`Z = ${e.Z}`, `N = ${N}`],
    find: ["A"],
    formula: "A = Z + N",
    solution: `$A = Z + N = ${e.Z} + ${N} = ${e.Z + N}$`,
  });
};
const nabojIona = (r) => {
  const [s, q] = r.pick(IONI);
  const e = el(s);
  const nev = e.A - e.Z;
  const p = Math.abs(q);
  const druga = p === 1 ? 2 : p - 1;
  // izbira, ne vpis: kemijski zapis naboja je »1−«, vpisano število pa ima predznak spredaj
  return vpr(
    r,
    `Delec ima ${protone(e.Z)}, ${nevtrone(nev)} in ${elektrone(e.Z - q)}. Kolikšen je njegov naboj?`,
    nabojOzn(q),
    [
      [nabojOzn(-q), `Naboj je število protonov minus število elektronov: več ${q > 0 ? "protonov pomeni pozitiven" : "elektronov pomeni negativen"} naboj.`],
      ["0", "Števili protonov in elektronov nista enaki, zato delec ni nevtralen."],
      [nabojOzn(q > 0 ? druga : -druga), `Znova odštej: razlika med številoma protonov in elektronov je ${p}.`],
    ],
    "Proton ima naboj +1, elektron −1, nevtron je brez naboja.",
    `$q = N(p^+) - N(e^-) = ${e.Z} - ${e.Z - q} = ${naboj(q)}$, zato je naboj ${nabojOzn(q)}.`,
  );
};
const kateriElement = (r) => {
  const e = r.pick(EL20.slice(2));
  const nev = e.A - e.Z;
  const wrong = [e.Z - 1, e.Z + 1, nev, e.Z + 2, e.Z - 2].filter((z, i, a) => z !== e.Z && z >= 1 && z <= 20 && a.indexOf(z) === i).slice(0, 3);
  const vse = [e.Z, ...wrong].sort((a, b) => a - b);
  return vpr(
    r,
    `Atom ima v jedru ${protone(e.Z)} in ${nevtrone(nev)}. Izbiraš med elementi: ${vse.map((z) => `${EL20[z - 1].ime} ($Z = ${z}$)`).join(", ")}. Kateri element je to?`,
    e.ime,
    wrong.map((z) => [EL20[z - 1].ime, z === nev ? "Element določa število protonov, ne nevtronov." : `Ta element ima ${z} ${kol(z, ["proton", "protona", "protone", "protonov"])}.`]),
    "Element določa število protonov, to je vrstno število.",
    `Atom ima ${protone(e.Z)}, torej je $Z = ${e.Z}$. To je ${e.ime}.`,
  );
};
const vsiDelci = (r) => {
  const [s, q] = r.pick(IONI);
  const e = el(s);
  const nev = e.A - e.Z;
  const skupaj = e.A + e.Z - q;
  return st({
    text: `Koliko protonov, nevtronov in elektronov skupaj ima ion $\\mathrm{^{${e.A}}_{${e.Z}}${s}^{${Math.abs(q) === 1 ? "" : Math.abs(q)}${q > 0 ? "+" : "-"}}}$?`,
    value: skupaj,
    mistakes: [
      [e.A + e.Z, "To velja za nevtralen atom; ion ima drugačno število elektronov."],
      [e.A + e.Z + q, q > 0 ? "Pozitiven ion ima manj elektronov kot protonov." : "Negativen ion ima več elektronov kot protonov."],
      [e.A, "Masno število šteje le protone in nevtrone; prištej elektrone."],
    ],
    hint: "Protonov in nevtronov skupaj je toliko kot masno število. Elektrone izračunaj iz naboja iona $q$.",
    given: [`A = ${e.A}`, `Z = ${e.Z}`],
    find: ["N_{\\text{vseh}}"],
    formula: ["N(e^-) = Z - q", "N_{\\text{vseh}} = A + N(e^-)"],
    solution: `$N(p^+) = ${e.Z}$, $N(n^0) = ${e.A} - ${e.Z} = ${nev}$\n$N(e^-) = ${e.Z} - (${naboj(q)}) = ${e.Z - q}$\n$N_{\\text{vseh}} = ${e.Z} + ${nev} + ${e.Z - q} = ${skupaj}$`,
  });
};
const NUKLIDI = [[9, 19], [11, 23], [13, 27], [14, 29], [14, 30], [15, 31], [16, 34], [17, 35], [17, 37], [18, 40], [19, 39], [19, 41], [20, 44], [22, 48], [23, 51], [24, 52], [25, 55], [26, 56], [27, 59], [28, 58], [28, 60], [29, 63], [29, 65], [30, 64], [30, 66], [31, 69], [31, 71], [33, 75], [35, 79], [35, 81], [36, 84], [38, 88], [39, 89], [40, 90], [41, 93], [47, 107], [47, 109], [48, 114], [50, 120], [53, 127], [54, 132], [55, 133], [56, 138], [74, 184], [78, 195], [79, 197], [80, 202], [82, 208]];
const izAinRazlike = (r) => {
  const [Z, A] = r.pick(NUKLIDI);
  const k = A - 2 * Z;
  return st({
    text: `Atom ima masno število $${A}$, v jedru pa ima ${nevtrone(k)} več kot protonov. Kolikšno je njegovo vrstno število?`,
    value: Z,
    mistakes: [
      [Z + k, "To je število nevtronov; vrstno število je število protonov."],
      [A - k, "To je dvakratnik števila protonov; deli še z 2."],
      [A / 2, "Protonov in nevtronov ni enako; razliko najprej odštej."],
    ],
    hint: `Če od masnega števila odšteješ razliko, dobiš dvakratnik števila protonov.`,
    given: [`A = ${A}`, `N - Z = ${k}`],
    find: ["Z"],
    formula: ["A = Z + N", "N = Z + k"],
    solution: `$A = Z + (Z + ${k}) = ${A}$\n$2 \\cdot Z = ${A} - ${k} = ${A - k}$\n$Z = ${Z}$`,
  });
};
const izotopaRazlika = (r) => {
  const e = r.pick([el("C"), el("O"), el("N"), el("Ne"), el("Mg"), el("S"), el("Cl"), el("K"), el("Ca"), el("Ar")]);
  const d = r.int(1, 2);
  const A2 = e.A + d;
  const p = r.next() < 0.5;
  return st({
    text: p ? `Koliko nevtronov ima izotop ${e.rod} $${jedro(e, A2)}$?` : `Dana sta izotopa ${e.rod} $${jedro(e)}$ in $${jedro(e, A2)}$. Koliko nevtronov imata jedri obeh atomov skupaj?`,
    value: p ? A2 - e.Z : e.A + A2 - 2 * e.Z,
    mistakes: p
      ? [
          [e.Z, "To je število protonov; nevtronov je masno število minus vrstno število."],
          [A2, "Masno število šteje protone in nevtrone skupaj."],
        ]
      : [
          [e.A + A2, "To je vsota masnih števil; odštej še protone obeh jeder."],
          [e.A + A2 - e.Z, "Protone moraš odšteti pri obeh jedrih."],
        ],
    hint: "Število nevtronov je masno število minus vrstno število.",
    given: p ? [`A = ${A2}`, `Z = ${e.Z}`] : [`A_1 = ${e.A}`, `A_2 = ${A2}`, `Z = ${e.Z}`],
    find: ["N"],
    formula: "N = A - Z",
    solution: p ? `$N = A - Z = ${A2} - ${e.Z} = ${A2 - e.Z}$` : `$N_1 = ${e.A} - ${e.Z} = ${e.A - e.Z}$\n$N_2 = ${A2} - ${e.Z} = ${A2 - e.Z}$\n$N = ${e.A - e.Z} + ${A2 - e.Z} = ${e.A + A2 - 2 * e.Z}$`,
  });
};
const povprecnaMasa = (r) => {
  const [rod, s, A1, w1, A2] = r.pick(IZOTOPI);
  const w2 = Math.round((100 - w1) * 10) / 10;
  const obratno = r.next() < 0.5;
  const v = (A1 * w1 + A2 * w2) / 100;
  const [Ap, wp, Ad, wd] = obratno ? [A2, w2, A1, w1] : [A1, w1, A2, w2];
  return st({
    text: `Naravna zmes ${rod} vsebuje $${tx(wp)}\\ \\%$ izotopa $\\mathrm{^{${Ap}}${s}}$ in $${tx(wd)}\\ \\%$ izotopa $\\mathrm{^{${Ad}}${s}}$. Izračunaj povprečno relativno atomsko maso ${rod}; za maso izotopa vzemi masno število. Zaokroži na dve decimalki.`,
    value: v,
    decimals: 2,
    mistakes: [
      [(A1 + A2) / 2, "Izotopa nista zastopana enako: maso vsakega pomnoži z njegovim deležem."],
      [(A1 * w2 + A2 * w1) / 100, "Deleža si zamenjal."],
      [v * 100, "Deleže v odstotkih pretvori v decimalna števila."],
    ],
    hint: "Povprečje je uteženo: vsako masno število pomnoži z deležem izotopa in seštej.",
    given: [`w_1 = ${tx(wp)}\\ \\%`, `w_2 = ${tx(wd)}\\ \\%`, `A_1 = ${Ap}`, `A_2 = ${Ad}`],
    find: ["A_r"],
    formula: "A_r = w_1 \\cdot A_1 + w_2 \\cdot A_2",
    solution: `$A_r = ${tx(wp / 100)} \\cdot ${Ap} + ${tx(wd / 100)} \\cdot ${Ad}$\n$A_r ${rez(v, 2)}$`,
  });
};
const ZGRADBA = {
  1: [(r) => trditve(r, "o zgradbi atoma", ZA_T, ZA_F, "Protoni in nevtroni so v jedru, elektroni v ovojnici."), atomIzDelcev, kateriElement],
  2: [nabojIona, izotopaRazlika, vsiDelci],
  3: [vsiDelci, izAinRazlike, izAinRazlike],
};

// ------------------------------------------------------------ periodni sistem
const PS_T = [
  "elementi so razvrščeni po naraščajočem vrstnem številu",
  "elementi v isti skupini imajo podobne lastnosti",
  "številka periode pove število lupin z elektroni",
  "halogeni so v 17. skupini",
  "žlahtni plini so v 18. skupini",
  "kovine so na levi in v sredini periodnega sistema",
];
const PS_F = [
  ["elementi v isti periodi imajo enako število zunanjih elektronov", "Enako število zunanjih elektronov imajo elementi glavnih skupin v isti skupini; v periodi je enako število lupin."],
  ["elementi so razvrščeni po abecedi", "Razvrščeni so po naraščajočem vrstnem številu."],
  ["alkalijske kovine so v 17. skupini", "V 17. skupini so halogeni, alkalijske kovine so v 1. skupini."],
  ["perioda je navpični stolpec", "Navpični stolpec je skupina, perioda je vodoravna vrstica."],
  ["žlahtni plini so najbolj reaktivni elementi", "Žlahtni plini imajo zapolnjeno zunanjo lupino in skoraj ne reagirajo."],
  ["večina elementov je nekovin", "Večina elementov je kovin."],
];
const razpTex = (Z) => lupine(Z).join(", ");
const TRENDI_VRSTE = [["Li", "Be", "B", "C", "N", "O", "F"], ["Na", "Mg", "Al", "Si", "P", "S", "Cl"]];
const TRENDI_STOLPCI = [["Li", "Na", "K", "Cs"], ["Be", "Mg", "Ca", "Sr", "Ba"], ["F", "Cl", "Br", "I"], ["O", "S", "Se", "Te"]];
const PERIODNI = {
  1: [
    (r) => trditve(r, "o periodnem sistemu", PS_T, PS_F, "Skupine so stolpci, periode vrstice. Elementi v isti skupini imajo podobne lastnosti."),
    (r) => {
      const e = r.pick(EL20.slice(2));
      const sh = lupine(e.Z);
      const per = r.next() < 0.5;
      return st({
        text: per ? `Atom elementa ima elektrone v lupinah razporejene ${sh.map((x) => `$${x}$`).join(", ")}. V kateri periodi je ta element?` : `Atom elementa ima elektrone v lupinah razporejene ${sh.map((x) => `$${x}$`).join(", ")}. Kolikšno je njegovo vrstno število?`,
        value: per ? sh.length : e.Z,
        mistakes: per
          ? [
              [sh.at(-1), "To je število zunanjih elektronov; perioda je število lupin."],
              [e.Z, "To je število vseh elektronov; perioda je število lupin."],
            ]
          : [
              [sh.at(-1), "To so le zunanji elektroni; seštej elektrone v vseh lupinah."],
              [sh.length, "To je število lupin; seštej elektrone v vseh lupinah."],
            ],
        hint: per ? "Številka periode je enaka številu lupin z elektroni." : "V nevtralnem atomu je elektronov toliko kot protonov, torej toliko, kot pove vrstno število.",
        given: undefined,
        find: undefined,
        formula: per ? "\\text{perioda} = \\text{število lupin}" : "Z = N(e^-)",
        solution: per ? `Zasedenih lupin je $${sh.length}$, zato je element v $${sh.length}$. periodi (${e.ime}).` : `$Z = ${sh.join(" + ")} = ${e.Z}$ (${e.ime})`,
      });
    },
  ],
  2: [
    (r) => {
      const e = r.pick(EL20.slice(2));
      const sh = lupine(e.Z);
      const v = sh.at(-1);
      return st({
        text: `Atom elementa ima elektrone v lupinah razporejene ${sh.map((x) => `$${x}$`).join(", ")}. V kateri skupini periodnega sistema je (skupine od 1 do 18)?`,
        value: e.sk,
        mistakes: [
          [v > 2 ? v : NaN, "Pri treh ali več zunanjih elektronih k njihovemu številu prišteješ 10."],
          [sh.length, "To je perioda (število lupin), ne skupina."],
          [v <= 2 ? v + 10 : NaN, "Pri enem ali dveh zunanjih elektronih je številka skupine kar enaka njihovemu številu."],
        ],
        hint: "Preberi število elektronov v zunanji lupini. Pri 1 ali 2 je to številka skupine, pri 3 do 8 prišteješ 10.",
        given: undefined,
        find: undefined,
        formula: v <= 2 ? "\\text{skupina} = N(\\text{zunanjih } e^-)" : "\\text{skupina} = N(\\text{zunanjih } e^-) + 10",
        solution: v <= 2 ? `V zunanji lupini ima $${v}$ ${v === 1 ? "elektron" : "elektrona"}, zato je v $${e.sk}$. skupini (${e.ime}).` : `V zunanji lupini ima $${v}$ ${kol(v, ["elektron", "elektrona", "elektrone", "elektronov"])}.\n$\\text{skupina} = ${v} + 10 = ${e.sk}$ (${e.ime})`,
      });
    },
    (r) => {
      const pari = EL20.filter((e) => e.Z > 2).flatMap((a) => EL20.filter((b) => b.Z > 2 && b.sk === a.sk && b.s !== a.s).map((b) => [a, b]));
      const [a, b] = r.pick(pari);
      const wrong = r.shuffle(EL20.filter((e) => e.Z > 2 && e.sk !== a.sk)).slice(0, 3);
      return vpr(
        r,
        `Izbiraš med elementi ${r.shuffle([b, ...wrong]).map((e) => `${e.ime} (${e.sk}. skupina)`).join(", ")}. Kateri ima najbolj podobne kemijske lastnosti kot ${a.ime} (${a.sk}. skupina)?`,
        b.ime,
        wrong.map((e) => [e.ime, `Ta element je v ${e.sk}. skupini, ${a.ime} pa v ${a.sk}.`]),
        "Podobne lastnosti imajo elementi z enakim številom zunanjih elektronov, torej v isti skupini.",
        `${a.ime[0].toUpperCase()}${a.ime.slice(1)} in ${b.ime} sta oba v ${a.sk}. skupini, zato imata enako število zunanjih elektronov in podobne lastnosti.`,
      );
    },
  ],
  3: [
    (r) => {
      const e = r.pick(EL20.filter((x) => x.per >= 2));
      const sh = lupine(e.Z);
      return st({
        text: `Element glavne skupine je v $${e.per}$. periodi in $${e.sk}$. skupini periodnega sistema. Kolikšno je njegovo vrstno število? (Notranje lupine zapolniš z $2$ in $8$ elektroni.)`,
        value: e.Z,
        mistakes: [
          [sh.at(-1), "To so le zunanji elektroni; prištej elektrone v notranjih lupinah."],
          [e.sk > 2 ? e.Z + 10 : NaN, "Pri skupinah od 13 do 18 od številke skupine odšteješ 10."],
          [e.per + e.sk, "Periode in skupine ne sešteješ; iz njiju določi razporeditev elektronov."],
        ],
        hint: "Perioda pove število lupin, skupina število zunanjih elektronov. Notranje lupine so polne (2, 8, 8).",
        given: [`\\text{perioda} = ${e.per}`, `\\text{skupina} = ${e.sk}`],
        find: ["Z"],
        formula: "Z = \\text{vsota elektronov v lupinah}",
        solution: `Razporeditev elektronov po lupinah: $${razpTex(e.Z)}$.\n$Z = ${sh.join(" + ")} = ${e.Z}$ (${e.ime})`,
      });
    },
    (r) => {
      const e = r.pick(EL20.filter((x) => x.per >= 2 && x.sk !== 18));
      const v = lupine(e.Z).at(-1);
      const wrong = r.shuffle(EL20.filter((x) => x.per >= 2 && x.s !== e.s && (x.per === e.per || x.sk === e.sk))).slice(0, 3);
      return vpr(
        r,
        `Atom elementa ima $${e.per}$ zasedene lupine in v zunanji lupini $${v}$ ${kol(v, ["elektron", "elektrona", "elektrone", "elektronov"])}. Izbiraš med elementi ${r.shuffle([e, ...wrong]).map((x) => `${x.ime} ($Z = ${x.Z}$)`).join(", ")}. Kateri element je to?`.replace("$2$ zasedene lupine", "$2$ zasedeni lupini"),
        e.ime,
        wrong.map((x) => [x.ime, `Ta element ima razporeditev elektronov ${razpTex(x.Z)}.`]),
        "Elektrone razporedi po lupinah: prva sprejme 2, druga 8, tretja pri teh elementih 8.",
        `Element z razporeditvijo $${razpTex(e.Z)}$ ima $Z = ${e.Z}$. To je ${e.ime}.`,
      );
    },
  ],
};
// Gimnazija: periodični trendi (polmer, elektronegativnost) v isti vrsti ali stolpcu, kjer trend velja brez izjem.
const trend = (r) => {
  const vrsta = r.next() < 0.5;
  const niz = r.pick(vrsta ? TRENDI_VRSTE : TRENDI_STOLPCI);
  const idx = r.shuffle(niz.map((_, i) => i)).slice(0, 4).sort((a, b) => a - b);
  const lastnost = r.pick(["največji atomski polmer", "najmanjši atomski polmer", "največjo elektronegativnost", "najmanjšo elektronegativnost"]);
  // polmer pada po periodi in raste po skupini; elektronegativnost obratno
  const zacetek = (lastnost.includes("polmer") === vrsta) === lastnost.startsWith("največ");
  const ok = niz[zacetek ? idx[0] : idx.at(-1)];
  const pol = lastnost.includes("polmer");
  const pravilo = vrsta ? (pol ? "Po periodi proti desni se atomski polmer manjša." : "Po periodi proti desni elektronegativnost narašča.") : pol ? "Po skupini navzdol se atomski polmer veča." : "Po skupini navzdol se elektronegativnost manjša.";
  return vpr(
    r,
    `Elementi ${r.shuffle(idx.map((i) => niz[i])).map((s) => `$\\mathrm{${s}}$`).join(", ")} so v isti ${vrsta ? "periodi" : "skupini"}. Kateri ima ${lastnost}?`,
    `$\\mathrm{${ok}}$`,
    idx.map((i) => niz[i]).filter((s) => s !== ok).map((s) => [`$\\mathrm{${s}}$`, pravilo]),
    vrsta ? "Po periodi proti desni se veča naboj jedra, število lupin pa ostane enako." : "Po skupini navzdol se veča število lupin.",
    `${pravilo} Vrstni red v periodnem sistemu: ${idx.map((i) => `$\\mathrm{${niz[i]}}$`).join(", ")}. Odgovor je $\\mathrm{${ok}}$.`,
  );
};

export const OBLIKE_KEM_OS8 = [
  gen("ph-druge", ["KEM-OS-8/ph-lestvica", "KEM-OS-8/kisline-in-baze"], PH),
  gen("kisline-baze-druge", ["KEM-OS-8/kisline-in-baze"], KISLINE_BAZE),
  gen("enacbe-druge", ["KEM-OS-8/urejanje-kemijskih-enacb", "KEM-SS-1/urejanje-enacb"], ENACBE),
  gen("kemijska-reakcija-druge", ["KEM-OS-8/kemijska-reakcija"], REAKCIJA),
  gen("zgradba-atoma-druge", ["KEM-OS-8/zgradba-atoma", "KEM-SS-1/zgradba-atoma"], (l, t) => (l === 3 && t?.startsWith("KEM-SS") ? [izAinRazlike, povprecnaMasa] : ZGRADBA[l])),
  gen("periodni-sistem-druge", ["KEM-OS-8/periodni-sistem", "KEM-SS-1/periodni-sistem"], (l, t) => (t?.startsWith("KEM-SS") && l > 1 ? [...PERIODNI[l], trend, trend] : PERIODNI[l])),
];
