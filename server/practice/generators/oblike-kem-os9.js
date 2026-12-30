// Dodatne oblike nalog za organsko kemijo v 9. razredu in redoks reakcije (2. letnik): generatorji »…-druge« ob obstoječih
// v dodatne-os-fiz-kem.js in dodatne-kem-ss.js. Vsaka raven ima več oblik: trditve, prepoznavanje iz podatkov in račun.
import { tx } from "./mat.js";
import { atomCount } from "./kem.js";
import { qty, dat } from "./oblike-pomocniki.js";
import { f, ff, kol, rez, ulomek, vpr, st, trditve, gen, molska, molskaTex, arPodatki } from "./oblike-kem-pomocniki.js";

const velika = (s) => s[0].toUpperCase() + s.slice(1);
const arBesedilo = (s) => arPodatki(s).map((x) => `$${x}$`).join(", ");
const MOLEKUL = ["molekula", "molekuli", "molekule", "molekul"];

/** Molska masa spojine iz danih atomskih mas. */
function molskaNaloga(r, seznam) {
  const [form, rod] = r.pick(seznam);
  const M = molska(form);
  const at = atomCount(form);
  const brez = arPodatki(form).reduce((s, x) => s + Number(x.split("= ")[1]), 0);
  return st({
    text: `Izračunaj molsko maso ${rod} ${ff(form)}. Podatki: ${arBesedilo(form)}.`,
    value: M,
    unit: "g/mol",
    mistakes: [
      [brez, "Upoštevaj indekse: vsak atom v formuli šteje posebej."],
      [Object.values(at).reduce((a, b) => a + b, 0), "To je število atomov; pomnoži jih z relativnimi atomskimi masami."],
      [M - (at.H ?? 0) + 1, "Preštej vse vodikove atome v formuli."],
    ],
    hint: "Preštej atome vsakega elementa, pomnoži z njegovo relativno atomsko maso in seštej.",
    given: arPodatki(form),
    find: [`M(${f(form)})`],
    formula: "M = \\text{vsota } (\\text{število atomov} \\cdot A_r)",
    solution: `$M(${f(form)}) = ${molskaTex(form)}$\n$M(${f(form)}) = ${M}\\ \\mathrm{g/mol}$`,
  });
}

/** Masni delež elementa v spojini iz danih atomskih mas. */
function masniDelez(r, seznam, elementi) {
  const [form, rod] = r.pick(seznam.filter(([g]) => Object.keys(atomCount(g)).some((e) => elementi[e])));
  const at = atomCount(form);
  const e = r.pick(Object.keys(at).filter((x) => elementi[x]));
  const M = molska(form);
  const mE = molska(`${e}${at[e]}`);
  const vsi = Object.values(at).reduce((a, b) => a + b, 0);
  return st({
    text: `Kolikšen je masni delež ${elementi[e]} v spojini ${ff(form)} (${rod})? Podatki: ${arBesedilo(form)}. Rezultat v odstotkih zaokroži na eno decimalko.`,
    value: (100 * mE) / M,
    unit: "%",
    decimals: 1,
    mistakes: [
      [(100 * at[e]) / vsi, "Masni delež računaš z masami, ne s številom atomov."],
      [mE / M, "Delež pomnoži s 100, da dobiš odstotke."],
      [at[e] > 1 ? (100 * mE) / at[e] / M : NaN, "Upoštevaj vse atome tega elementa v formuli."],
    ],
    hint: "Maso vseh atomov elementa deli z molsko maso spojine.",
    given: arPodatki(form),
    find: [`w(\\mathrm{${e}})`],
    formula: `w(\\mathrm{${e}}) = \\dfrac{N(\\mathrm{${e}}) \\cdot A_r(\\mathrm{${e}})}{M} \\cdot 100\\ \\%`,
    solution: `$M(${f(form)}) = ${molskaTex(form)} = ${M}$\n$w(\\mathrm{${e}}) = \\dfrac{${mE}}{${M}} \\cdot 100\\ \\% ${rez((100 * mE) / M, 1)}\\ \\%$`,
  });
}

// ------------------------------------------------------------ ogljik in organske spojine
const OG_T = [
  "atom ogljika v organskih spojinah tvori štiri kovalentne vezi",
  "ogljikovodiki vsebujejo samo ogljik in vodik",
  "med atomoma ogljika je lahko enojna, dvojna ali trojna vez",
  "atomi ogljika se povezujejo v verige in obroče",
  "različni spojini imata lahko enako molekulsko formulo",
  "ogljikov dioksid in karbonate prištevamo k anorganskim spojinam",
];
const OG_F = [
  ["vsaka spojina, ki vsebuje ogljik, je organska", "Ogljikov dioksid, ogljikov oksid in karbonati so anorganske spojine."],
  ["dvojna vez med atomoma ogljika je en elektronski par", "Dvojna vez sta dva skupna elektronska para."],
  ["atom vodika v organskih spojinah tvori dve vezi", "Vodik tvori samo eno vez."],
  ["organske spojine nastajajo samo v živih bitjih", "Veliko organskih spojin izdelajo tudi v tovarnah in laboratorijih."],
  ["ogljikovodiki vsebujejo ogljik, vodik in kisik", "Ogljikovodiki vsebujejo samo ogljik in vodik."],
  ["molekulska formula pokaže, kako so atomi med seboj povezani", "Molekulska formula pove samo število atomov; povezanost pokaže strukturna formula."],
];
// [racionalna formula (TeX), molekulska, ime, rodilnik]
const ORG = [
  ["CH_3{-}CH_3", "C2H6", "etan", "etana"],
  ["CH_3{-}CH_2{-}CH_3", "C3H8", "propan", "propana"],
  ["CH_3{-}CH_2{-}CH_2{-}CH_3", "C4H10", "butan", "butana"],
  ["CH_3{-}CH(CH_3){-}CH_3", "C4H10", "2-metilpropan", "2-metilpropana"],
  ["CH_3{-}CH_2{-}CH_2{-}CH_2{-}CH_3", "C5H12", "pentan", "pentana"],
  ["CH_3{-}CH(CH_3){-}CH_2{-}CH_3", "C5H12", "2-metilbutan", "2-metilbutana"],
  ["CH_2{=}CH_2", "C2H4", "eten", "etena"],
  ["CH_2{=}CH{-}CH_3", "C3H6", "propen", "propena"],
  ["CH_2{=}CH{-}CH_2{-}CH_3", "C4H8", "but-1-en", "but-1-ena"],
  ["CH_3{-}CH{=}CH{-}CH_3", "C4H8", "but-2-en", "but-2-ena"],
  ["CH_3{-}CH_2{-}OH", "C2H6O", "etanol", "etanola"],
  ["CH_3{-}O{-}CH_3", "C2H6O", "dimetil eter", "dimetil etra"],
  ["CH_3{-}CH_2{-}CH_2{-}OH", "C3H8O", "propan-1-ol", "propan-1-ola"],
  ["CH_3{-}CH(OH){-}CH_3", "C3H8O", "propan-2-ol", "propan-2-ola"],
  ["CH_3{-}COOH", "C2H4O2", "etanojska kislina", "etanojske kisline"],
  ["CH_3{-}CH_2{-}NH_2", "C2H7N", "etilamin", "etilamina"],
];
const rac = (x) => `$\\mathrm{${x[0]}}$`;
const zapisMol = (at) => Object.entries(at).filter(([, n]) => n > 0).map(([e, n]) => `${e}${n > 1 ? n : ""}`).join("");
const OGLJIKOVODIKI = ["CH4", "C2H6", "C3H8", "C4H10", "C2H4", "C3H6", "C2H2", "C6H6", "C8H18"];
const NI_OGLJIKOVODIK = [["C2H5OH", "Spojina vsebuje tudi kisik: to je alkohol."], ["CO2", "Ogljikov dioksid nima vodika."], ["CH3COOH", "Spojina vsebuje tudi kisik: to je karboksilna kislina."], ["CH3NH2", "Spojina vsebuje tudi dušik: to je amin."], ["C6H12O6", "Spojina vsebuje tudi kisik: to je ogljikov hidrat."], ["NH3", "Amonijak nima ogljika."], ["CaCO3", "To je karbonat, anorganska spojina brez vodika."], ["CH3Cl", "Spojina vsebuje tudi klor."]];
const ORG_M = [["C2H6", "etana"], ["C3H8", "propana"], ["C4H10", "butana"], ["C5H12", "pentana"], ["C2H4", "etena"], ["C3H6", "propena"], ["C6H6", "benzena"], ["C2H6O", "etanola"], ["C2H4O2", "etanojske kisline"], ["C3H8O", "propan-1-ola"], ["C3H6O", "propanona"], ["C6H12O6", "glukoze"], ["C8H18", "oktana"], ["C2H2", "etina"]];
const ORG_W = ORG_M.map(([g, rod]) => [g, { C2H6: "etan", C3H8: "propan", C4H10: "butan", C5H12: "pentan", C2H4: "eten", C3H6: "propen", C6H6: "benzen", C2H6O: "etanol", C2H4O2: "etanojska kislina", C3H8O: "propan-1-ol", C3H6O: "propanon", C6H12O6: "glukoza", C8H18: "oktan", C2H2: "etin" }[g], rod]);
const OGLJIK = {
  1: [
    (r) => trditve(r, "o organskih spojinah", OG_T, OG_F, "Pomisli, koliko vezi tvori ogljik in katere elemente vsebujejo ogljikovodiki."),
    (r) => {
      const ok = r.pick(OGLJIKOVODIKI);
      const wrong = r.shuffle(NI_OGLJIKOVODIK).slice(0, 3);
      return vpr(
        r,
        `Med spojinami ${r.shuffle([ok, ...wrong.map((w) => w[0])]).map(ff).join(", ")} poišči ogljikovodik.`,
        ff(ok),
        wrong.map(([g, w]) => [ff(g), w]),
        "Ogljikovodik vsebuje samo ogljik in vodik.",
        `V formuli ${ff(ok)} sta samo ogljik in vodik, zato je to ogljikovodik.`,
      );
    },
  ],
  2: [
    (r) => {
      const x = r.pick(ORG);
      const at = atomCount(x[1]);
      const v = [{ ...at, H: at.H + 2 }, { ...at, H: at.H - 2 }, { ...at, C: at.C + 1 }, { ...at, C: at.C - 1 }, { ...at, H: at.H + 1 }].map(zapisMol);
      const wrong = [...new Set(v)].filter((g) => g !== x[1]);
      const opis = (g) => {
        const a = atomCount(g);
        return `Preštej atome: v racionalni formuli je ogljikovih atomov ${at.C}, vodikovih pa ${at.H}, ne ${a.C ?? 0} in ${a.H ?? 0}.`;
      };
      return vpr(
        r,
        `Racionalna formula spojine ${x[2]} je ${rac(x)}. Kakšna je njena molekulska formula?`,
        ff(x[1]),
        wrong.map((g) => [ff(g), opis(g)]),
        "Preštej vse atome vsakega elementa v racionalni formuli, tudi tiste v oklepaju.",
        `${Object.entries(at).map(([e, n]) => `$N(\\mathrm{${e}}) = ${n}$`).join(", ")}, zato je molekulska formula ${ff(x[1])}.`,
      );
    },
    (r) => molskaNaloga(r, ORG_M),
  ],
  3: [
    (r) => masniDelez(r, ORG_W, { C: "ogljika", H: "vodika" }),
    (r) => {
      const pari = ORG.flatMap((a, i) => ORG.slice(i + 1).filter((b) => b[1] === a[1]).map((b) => [a, b]));
      const [a, b] = r.pick(pari);
      const wrong = r.shuffle(ORG.filter((x) => x[1] !== a[1])).filter((x, i, arr) => arr.findIndex((y) => y[1] === x[1]) === i).slice(0, 3);
      return vpr(
        r,
        `Katera spojina ima enako molekulsko formulo kot ${a[2]} ${rac(a)}?`,
        `${b[2]} ${rac(b)}`,
        wrong.map((x) => [`${x[2]} ${rac(x)}`, `Ta spojina ima molekulsko formulo ${ff(x[1])}, ${a[2]} pa ${ff(a[1])}.`]),
        "Za vsako spojino preštej ogljikove, vodikove in druge atome.",
        `Spojini ${a[2]} in ${b[2]} imata obe molekulsko formulo ${ff(a[1])}, atomi pa so različno povezani.`,
      );
    },
  ],
};

// ------------------------------------------------------------ amini in aminokisline
const AM_T = [
  "amini imajo amino skupino",
  "aminokislina ima amino in karboksilno skupino",
  "najpreprostejša aminokislina je glicin",
  "raztopina metilamina v vodi je bazična",
  "pri nastanku peptidne vezi se izloči molekula vode",
  "beljakovine v telesu gradi 20 različnih aminokislin",
];
const AM_F = [
  ["raztopina amina obarva lakmus rdeče", "Amini so baze, zato je lakmus v njihovi raztopini moder."],
  ["aminokisline ne vsebujejo dušika", "Dušik je v amino skupini vsake aminokisline."],
  ["esencialne aminokisline telo izdela samo", "Esencialnih aminokislin telo ne izdela dovolj, zato jih moramo dobiti s hrano."],
  ["amini imajo namesto amino skupine hidroksilno", "Hidroksilno skupino imajo alkoholi, amini imajo amino skupino."],
  ["pri nastanku peptidne vezi se veže molekula vode", "Pri nastanku peptidne vezi se voda izloči; veže se pri hidrolizi."],
  ["aminokisline se v beljakovinah povezujejo z ionskimi vezmi v verigo", "V verigo jih povezujejo peptidne vezi, ki so kovalentne."],
];
// [formula, ime, rodilnik]
const AMK = [["C2H5NO2", "glicin", "glicina"], ["C3H7NO2", "alanin", "alanina"], ["C3H7NO3", "serin", "serina"], ["C5H11NO2", "valin", "valina"], ["C6H13NO2", "levcin", "levcina"], ["C4H7NO4", "asparaginska kislina", "asparaginske kisline"], ["C9H11NO2", "fenilalanin", "fenilalanina"], ["C3H7NO2S", "cistein", "cisteina"]];
const AMINI_M = [["CH5N", "metilamina"], ["C2H7N", "etilamina"], ["C3H9N", "propilamina"], ["C4H11N", "butilamina"], ["C5H13N", "pentilamina"]];
const SKUPINE = {
  amin: ["CH3NH2", "C2H5NH2", "C3H7NH2", "C4H9NH2"],
  alkohol: ["CH3OH", "C2H5OH", "C3H7OH", "C4H9OH"],
  "karboksilna kislina": ["HCOOH", "CH3COOH", "C2H5COOH", "C3H7COOH"],
  aminokislina: ["H2NCH2COOH", "H2NCH(CH3)COOH"],
  alkan: ["CH4", "C2H6", "C3H8", "C4H10"],
};
const SK_OPIS = { amin: "amino skupino", alkohol: "hidroksilno skupino", "karboksilna kislina": "karboksilno skupino", aminokislina: "amino in karboksilno skupino", alkan: "samo ogljik in vodik z enojnimi vezmi" };
const poisciVrsto = (r, vrsta) => {
  const ok = r.pick(SKUPINE[vrsta]);
  // aminokislina ima tudi amino skupino, zato pri vprašanju po aminu ni med možnostmi
  const druge = r.shuffle(Object.keys(SKUPINE).filter((k) => k !== vrsta && !(vrsta === "amin" && k === "aminokislina"))).slice(0, 3).map((k) => [r.pick(SKUPINE[k]), k]);
  return vpr(
    r,
    `Med spojinami ${r.shuffle([ok, ...druge.map((d) => d[0])]).map(ff).join(", ")} poišči ${vrsta === "alkohol" ? "alkohol" : vrsta === "amin" ? "amin" : "aminokislino"}.`,
    ff(ok),
    druge.map(([g, k]) => [ff(g), `Ta spojina ima ${SK_OPIS[k]}: to je ${k}.`]),
    `${velika(vrsta)} ima ${SK_OPIS[vrsta]}.`,
    `Spojina ${ff(ok)} ima ${SK_OPIS[vrsta]}, zato je to ${vrsta}.`,
  );
};
const peptid = (r, n) => {
  const a = Array.from({ length: n }, () => r.pick(AMK));
  const vsota = {};
  for (const x of a) for (const [e, k] of Object.entries(atomCount(x[0]))) vsota[e] = (vsota[e] || 0) + k;
  return { a, vsota };
};
const AMINI = {
  1: [
    (r) => trditve(r, "o aminih in aminokislinah", AM_T, AM_F, "Amini in aminokisline imajo amino skupino, ki vsebuje dušik."),
    (r) => poisciVrsto(r, r.next() < 0.5 ? "amin" : "aminokislina"),
  ],
  2: [
    (r) => molskaNaloga(r, [...AMK.map((x) => [x[0], x[2]]), ...AMINI_M]),
    (r) => masniDelez(r, [...AMK.map((x) => [x[0], x[1]]), ["CH5N", "metilamin"], ["C2H7N", "etilamin"]], { N: "dušika" }),
  ],
  3: [
    (r) => {
      const { a, vsota } = peptid(r, 3);
      const e = r.pick(["H", "O"]);
      const izl = e === "H" ? 4 : 2;
      const v = vsota[e] - izl;
      return st({
        text: `Tripeptid nastane iz molekul: ${a.map((x) => `${x[1]} ${ff(x[0])}`).join(", ")}. Pri vsaki peptidni vezi se izloči molekula vode. Koliko ${e === "H" ? "vodikovih" : "kisikovih"} atomov ima molekula tripeptida?`,
        value: v,
        mistakes: [
          [vsota[e], "Upoštevaj, da se pri nastanku vezi izločita dve molekuli vode."],
          [vsota[e] - izl / 2, "Med tremi aminokislinami nastaneta dve vezi, zato se izločita dve molekuli vode."],
          [vsota[e] - (3 * izl) / 2, "Med tremi aminokislinami nastaneta dve vezi, ne tri."],
        ],
        hint: "Seštej atome vseh treh aminokislin in odštej atome dveh molekul vode.",
        given: a.map((x, i) => `\\text{${i + 1}. aminokislina} = ${f(x[0])}`),
        find: [`N(\\mathrm{${e}})`],
        formula: `N(\\mathrm{${e}}) = N_1 + N_2 + N_3 - ${izl}`,
        solution: `$N(\\mathrm{${e}}) = ${a.map((x) => atomCount(x[0])[e]).join(" + ")} - 2 \\cdot ${izl / 2} = ${v}$`,
      });
    },
    (r) => {
      const { a } = peptid(r, r.int(2, 3));
      const M = a.map((x) => molska(x[0]));
      const v = M.reduce((s, x) => s + x, 0) - 18 * (a.length - 1);
      const vezi = a.length - 1;
      return st({
        text: `${a.length === 2 ? "Dipeptid" : "Tripeptid"} nastane iz aminokislin z molskimi masami: ${a.map((x, i) => `${x[1]} $${M[i]}\\ \\mathrm{g/mol}$`).join(", ")}. Pri vsaki peptidni vezi se izloči voda ($18\\ \\mathrm{g/mol}$). Kolikšna je molska masa nastalega peptida?`,
        value: v,
        unit: "g/mol",
        mistakes: [
          [v + 18 * vezi, "Pri nastanku vezi se izloči voda, zato njeno maso odštej."],
          [v - 18, vezi === 1 ? "Med dvema aminokislinama nastane ena vez, zato odšteješ eno molekulo vode." : "Med tremi aminokislinami nastaneta dve vezi, ne tri."],
          [vezi === 2 ? v + 18 : NaN, "Nastaneta dve vezi, zato odšteješ dve molekuli vode."],
        ],
        hint: "Seštej molske mase aminokislin in za vsako vez odštej 18 g/mol. Vezi je ena manj kot aminokislin.",
        given: [...a.map((_, i) => `M_{${i + 1}} = ${qty(M[i], "g/mol")}`), `M(\\mathrm{H_2O}) = ${qty(18, "g/mol")}`],
        find: ["M"],
        formula: `M = ${a.map((_, i) => `M_{${i + 1}}`).join(" + ")} - ${vezi === 1 ? "" : `${vezi} \\cdot `}M(\\mathrm{H_2O})`,
        solution: `$M = ${M.join(" + ")} - ${vezi === 1 ? "18" : `${vezi} \\cdot 18`}$\n$M = ${v}\\ \\mathrm{g/mol}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ nafta in zemeljski plin
const NA_T = [
  "nafta je zmes ogljikovodikov",
  "glavna sestavina zemeljskega plina je metan",
  "nafta in zemeljski plin sta neobnovljiva vira energije",
  "frakcije nafte ločimo s frakcionirno destilacijo",
  "pri nepopolnem gorenju lahko nastane strupen ogljikov oksid",
  "nafta je nastala iz ostankov davnih morskih organizmov",
];
const NA_F = [
  ["nafta je čista snov z enim samim vreliščem", "Nafta je zmes, zato njene sestavine vrejo pri različnih temperaturah."],
  ["ogljikov oksid prepoznamo po močnem vonju", "Ogljikov oksid nima vonja, zato je posebno nevaren."],
  ["zemeljski plin je obnovljiv vir energije", "Nastaja milijone let, zato je neobnovljiv."],
  ["pri popolnem gorenju metana nastajajo saje", "Pri popolnem gorenju nastaneta ogljikov dioksid in voda; saje so znak nepopolnega gorenja."],
  ["pri destilaciji nafte se na vrhu kolone zbira bitumen", "Bitumen ima najvišje vrelišče in ostane spodaj, na vrhu se zbirajo plini."],
  ["pri gorenju bencina ne nastaja ogljikov dioksid", "Bencin vsebuje ogljikovodike, zato pri gorenju nastaja ogljikov dioksid."],
];
// [ime, rodilnik, formula, približno vrelišče v °C] (navadni tlak; talila so pod −50 °C)
const ALKANI = [["metan", "metana", "CH4", -162], ["etan", "etana", "C2H6", -89], ["propan", "propana", "C3H8", -42], ["butan", "butana", "C4H10", -1], ["pentan", "pentana", "C5H12", 36], ["heksan", "heksana", "C6H14", 69], ["heptan", "heptana", "C7H16", 98], ["oktan", "oktana", "C8H18", 126]];
/** Sestavine tekoče zmesi za destilacijo (pri sobni temperaturi so vse tekoče). */
const DESTILAT = [["pentan", 36], ["heksan", 69], ["heptan", 98], ["toluen", 111], ["oktan", 126], ["nonan", 151], ["dekan", 174]];
const T_TEX = (t) => `$${t}\\ \\mathrm{^\\circ C}$`;
const KURILNOST = [["zemeljskega plina", 50], ["bencina", 43], ["dizelskega goriva", 42], ["črnega premoga", 28], ["suhega lesa", 15]];
const NAFTA = {
  1: [
    (r) => trditve(r, "o nafti in zemeljskem plinu", NA_T, NA_F, "Nafta je zmes, zemeljski plin je večinoma metan; oba sta fosilni gorivi."),
    (r) => {
      const [ime, , , Tv] = r.pick(ALKANI);
      let T = r.int(-6, 22) * 5;
      if (Math.abs(T - Tv) < 5) T += 10;
      const plin = T > Tv;
      return vpr(
        r,
        `Vrelišče alkana ${ime} je približno ${T_TEX(Tv)}, tališče pa pod ${T_TEX(-50)}. V kakšnem agregatnem stanju je pri ${T_TEX(T)} in običajnem tlaku?`,
        plin ? "plin" : "tekočina",
        [
          [plin ? "tekočina" : "plin", plin ? "Temperatura je nad vreliščem, zato je snov v plinastem stanju." : "Temperatura je pod vreliščem, zato snov ni plin."],
          ["trdna snov", "Temperatura je nad tališčem, zato snov ni trdna."],
        ],
        "Pod tališčem je snov trdna, med tališčem in vreliščem tekoča, nad vreliščem plinasta.",
        `$${T}\\ \\mathrm{^\\circ C} ${plin ? ">" : "<"} ${Tv}\\ \\mathrm{^\\circ C}$, zato je ${ime} ${plin ? "plin" : "tekočina"}.`,
      );
    },
  ],
  2: [
    (r) => {
      const V = r.int(4, 40) * 50;
      const ro = r.pick([1.9, 2]);
      return st({
        text: `Gospodinjstvo za ogrevanje porabi $${V}\\ \\mathrm{m^3}$ zemeljskega plina. Pri gorenju $1\\ \\mathrm{m^3}$ plina nastane približno $${tx(ro)}\\ \\mathrm{kg}$ ogljikovega dioksida. Koliko kilogramov ogljikovega dioksida nastane?`,
        value: V * ro,
        unit: "kg",
        mistakes: [
          [V / ro, "Maso dobiš z množenjem prostornine z maso na kubični meter."],
          [V + ro, "Količini zmnožiš, ne sešteješ."],
        ],
        hint: "Prostornino pomnoži z maso ogljikovega dioksida, ki nastane iz enega kubičnega metra.",
        given: [dat("V", V, "m³"), `m_1 = ${qty(tx(ro), "kg/m³")}`],
        find: ["m(\\mathrm{CO_2})"],
        formula: "m(\\mathrm{CO_2}) = m_1 \\cdot V",
        solution: `$m(\\mathrm{CO_2}) = ${qty(tx(ro), "kg/m³")} \\cdot ${qty(V, "m³")} = ${qty(tx(Math.round(V * ro * 10) / 10), "kg")}$`,
      });
    },
    (r) => {
      const izb = r.shuffle(DESTILAT).slice(0, 4);
      const prvi = r.next() < 0.5;
      const po = [...izb].sort((a, b) => a[1] - b[1]);
      const ok = prvi ? po[0] : po.at(-1);
      return vpr(
        r,
        `Tekočo zmes ogljikovodikov ločujemo z destilacijo. Vrelišča: ${izb.map((x) => `${x[0]} ${T_TEX(x[1])}`).join(", ")}. Kateri ogljikovodik oddestilira ${prvi ? "prvi" : "zadnji"}?`,
        ok[0],
        izb.filter((x) => x !== ok).map((x) => [x[0], `Vrelišče te snovi je ${x[1]} °C, kar ni ${prvi ? "najnižje" : "najvišje"} med naštetimi.`]),
        `${prvi ? "Prva" : "Zadnja"} oddestilira snov z ${prvi ? "najnižjim" : "najvišjim"} vreliščem.`,
        `Po naraščajočem vrelišču: ${po.map((x) => x[0]).join(", ")}. ${prvi ? "Prvi" : "Zadnji"} oddestilira ${ok[0]}.`,
      );
    },
  ],
  3: [
    (r) => {
      const [, rod, form] = r.pick(ALKANI);
      const nC = atomCount(form).C;
      const M = molska(form);
      const m = r.int(5, 80);
      const v = (m * 44 * nC) / M;
      return st({
        text: `Pri popolnem gorenju iz $${M}\\ \\mathrm{g}$ ${rod} ${ff(form)} nastane $${44 * nC}\\ \\mathrm{g}$ ogljikovega dioksida. Koliko gramov ogljikovega dioksida nastane iz $${m}\\ \\mathrm{g}$ ${rod}? Zaokroži na eno decimalko.`,
        value: v,
        unit: "g",
        decimals: 1,
        mistakes: [
          [(m * M) / (44 * nC), "Razmerje si obrnil: ogljikovega dioksida nastane več, kot je goriva, ker se veže kisik iz zraka."],
          [m, "Masa ogljikovega dioksida ni enaka masi goriva, ker pri gorenju sodeluje tudi kisik."],
          [44 * nC - M + m, "Masi sta sorazmerni; razlike ne prištevamo."],
        ],
        hint: "Razmerje mas ogljikovega dioksida in goriva je vedno enako.",
        given: [dat("m_1", M, "g"), dat("m_2", 44 * nC, "g"), dat("m_1'", m, "g")],
        find: ["m_2'"],
        formula: "m_2' = \\dfrac{m_2}{m_1} \\cdot m_1'",
        solution: `$m_2' = \\dfrac{${qty(44 * nC, "g")}}{${qty(M, "g")}} \\cdot ${qty(m, "g")} ${rez(v, 1, "g")}$`,
      });
    },
    (r) => {
      const a = r.pick(KURILNOST);
      const b = r.pick(KURILNOST.filter((x) => Math.abs(x[1] - a[1]) > 5)); // bencin in dizel sta si preblizu
      const m = r.int(2, 60);
      const v = (m * a[1]) / b[1];
      return st({
        text: `Pri popolnem gorenju $1\\ \\mathrm{kg}$ ${a[0]} se sprosti približno $${a[1]}\\ \\mathrm{MJ}$ toplote, pri $1\\ \\mathrm{kg}$ ${b[0]} pa $${b[1]}\\ \\mathrm{MJ}$. Koliko kilogramov ${b[0]} da toliko toplote kot $${m}\\ \\mathrm{kg}$ ${a[0]}? Zaokroži na eno decimalko.`,
        value: v,
        unit: "kg",
        decimals: 1,
        mistakes: [
          [(m * b[1]) / a[1], "Razmerje si obrnil: goriva, ki da na kilogram manj toplote, potrebujemo več."],
          [m * a[1], "To je toplota v megajoulih; deli jo še s toploto na kilogram drugega goriva."],
          [m, "Gorivi na kilogram ne dasta enako toplote."],
        ],
        hint: "Najprej izračunaj toploto, ki jo da prvo gorivo, nato jo deli s toploto na kilogram drugega goriva.",
        given: [`H_1 = ${qty(a[1], "MJ/kg")}`, `H_2 = ${qty(b[1], "MJ/kg")}`, dat("m_1", m, "kg")],
        find: ["m_2"],
        formula: ["Q = H_1 \\cdot m_1", "m_2 = \\dfrac{Q}{H_2}"],
        solution: `$Q = ${qty(a[1], "MJ/kg")} \\cdot ${qty(m, "kg")} = ${qty(a[1] * m, "MJ")}$\n$m_2 = \\dfrac{${qty(a[1] * m, "MJ")}}{${qty(b[1], "MJ/kg")}} ${rez(v, 1, "kg")}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ alkoholi
const AL_T = [
  "alkoholi imajo hidroksilno skupino",
  "metanol je zelo strupen",
  "etanol nastaja z alkoholnim vrenjem glukoze",
  "etanol se z vodo meša v vsakem razmerju",
  "pri popolnem gorenju etanola nastaneta ogljikov dioksid in voda",
  "etanol ima višje vrelišče kot etan",
];
const AL_F = [
  ["raztopina etanola v vodi je bazična, ker ima etanol skupino OH", "Skupina OH je v alkoholu vezana kovalentno, zato je raztopina nevtralna."],
  ["metanol lahko pijemo v majhnih količinah", "Metanol je že v majhnih količinah zelo strupen in povzroči slepoto ali smrt."],
  ["etanol ne gori", "Etanol je vnetljiv in dobro gori."],
  ["alkoholno vrenje poteka brez kvasovk ali drugih mikroorganizmov", "Alkoholno vrenje povzročajo kvasovke s svojimi encimi."],
  ["alkohol v telesu razgrajujejo predvsem pljuča", "Večino alkohola razgradijo jetra."],
  ["pri alkoholnem vrenju nastaja kisik", "Pri alkoholnem vrenju poleg etanola nastaja ogljikov dioksid."],
];
const ALK = [["CH3OH", "metanola", 1], ["C2H5OH", "etanola", 2], ["C3H7OH", "propanola", 3], ["C4H9OH", "butanola", 4], ["C5H11OH", "pentanola", 5]];
const PIJACE = [["piva", 500, 5], ["piva", 330, 5], ["vina", 100, 12], ["vina", 200, 12], ["jabolčnika", 300, 6], ["penine", 100, 11], ["likerja", 40, 25], ["žganja", 30, 40]];
const ALKOHOLI = {
  1: [
    (r) => trditve(r, "o alkoholih", AL_T, AL_F, "Alkoholi imajo skupino OH, vezano na ogljik; raztopina etanola je nevtralna."),
    (r) => poisciVrsto(r, "alkohol"),
  ],
  2: [
    (r) => molskaNaloga(r, [["CH4O", "metanola"], ["C2H6O", "etanola"], ["C3H8O", "propan-1-ola"], ["C4H10O", "butan-1-ola"], ["C5H12O", "pentan-1-ola"]]),
    (r) => {
      const [a, b] = r.shuffle(PIJACE).slice(0, 2);
      const [va, vb] = [(a[1] * a[2]) / 100, (b[1] * b[2]) / 100];
      return st({
        text: `Koliko mililitrov etanola je skupaj v $${a[1]}\\ \\mathrm{mL}$ ${a[0]} ($${a[2]}\\ \\%$) in $${b[1]}\\ \\mathrm{mL}$ ${b[0]} ($${b[2]}\\ \\%$)? V oklepaju je prostorninski delež etanola.`,
        value: va + vb,
        unit: "mL",
        mistakes: [
          [((a[1] + b[1]) * (a[2] + b[2])) / 100, "Za vsako pijačo računaj posebej, šele nato seštej."],
          [va, "To je etanol samo iz prve pijače; prištej še drugo."],
          [Math.abs(va - vb), "Količini etanola seštej, ne odštej."],
        ],
        hint: "Za vsako pijačo pomnoži prostornino z deležem etanola, nato seštej.",
        given: [dat("V_1", a[1], "mL"), `\\varphi_1 = ${a[2]}\\ \\%`, dat("V_2", b[1], "mL"), `\\varphi_2 = ${b[2]}\\ \\%`],
        find: ["V_e"],
        formula: "V_e = \\varphi_1 \\cdot V_1 + \\varphi_2 \\cdot V_2",
        solution: `$V_e = ${tx(a[2] / 100)} \\cdot ${qty(a[1], "mL")} + ${tx(b[2] / 100)} \\cdot ${qty(b[1], "mL")}$\n$V_e = ${qty(tx(va), "mL")} + ${qty(tx(vb), "mL")} = ${qty(tx(Math.round((va + vb) * 100) / 100), "mL")}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [form, rod, n] = r.pick(ALK);
      const m = r.int(2, 20);
      const co2 = r.next() < 0.5;
      const v = co2 ? n * m : (n + 1) * m;
      return st({
        text: `Popolnoma ${kol(m, ["zgori", "zgorita", "zgorijo", "zgori"])} $${m}$ ${kol(m, MOLEKUL)} ${rod} ${ff(form)}. Koliko molekul ${co2 ? "ogljikovega dioksida" : "vode"} nastane?`,
        value: v,
        mistakes: [
          [co2 ? (n + 1) * m : n * m, co2 ? "To je število molekul vode; ogljikovega dioksida je toliko kot atomov ogljika." : "To je število molekul ogljikovega dioksida."],
          [co2 ? n : n + 1, "To velja za eno molekulo; pomnoži s številom molekul."],
          [co2 ? NaN : (2 * n + 2) * m, "To je število vodikovih atomov; v vsaki molekuli vode sta dva."],
        ],
        hint: co2 ? "Vsak ogljikov atom da eno molekulo ogljikovega dioksida." : "Preštej vse vodikove atome, tudi tistega v skupini OH. V vsaki molekuli vode sta dva.",
        given: [`N(${f(form)}) = ${m}`],
        find: [co2 ? "N(\\mathrm{CO_2})" : "N(\\mathrm{H_2O})"],
        formula: co2 ? "N(\\mathrm{CO_2}) = N(\\mathrm{C})" : "N(\\mathrm{H_2O}) = \\dfrac{N(\\mathrm{H})}{2}",
        solution: co2 ? `V eni molekuli je atomov ogljika: $${n}$.\n$N(\\mathrm{CO_2}) = ${m} \\cdot ${n} = ${v}$` : `V eni molekuli je atomov vodika: $${2 * n + 2}$.\n$N(\\mathrm{H_2O}) = \\dfrac{${m} \\cdot ${2 * n + 2}}{2} = ${v}$`,
      });
    },
    (r) => {
      const V1 = r.int(2, 20) * 50;
      const [p1, p2] = r.pick([[96, 70], [96, 60], [90, 70], [80, 60], [96, 80], [90, 75]]);
      const v = (V1 * p1) / p2;
      return st({
        text: `V lekarni imajo $${V1}\\ \\mathrm{mL}$ etanola s prostorninskim deležem $${p1}\\ \\%$. Z dodajanjem vode pripravijo razkužilo s prostorninskim deležem etanola $${p2}\\ \\%$. Koliko mililitrov razkužila dobijo? Zaokroži na celo število.`,
        value: v,
        unit: "mL",
        decimals: 0,
        mistakes: [
          [(V1 * p2) / p1, "Razmerje si obrnil: z dodajanjem vode je prostornina večja."],
          [(V1 * p1) / 100, "To je prostornina čistega etanola; deli jo še z deležem v razkužilu."],
          [V1 + p1 - p2, "Odstotkov ne prištevamo k prostornini; računaj s količino etanola."],
        ],
        hint: "Količina etanola se pri redčenju ne spremeni.",
        given: [dat("V_1", V1, "mL"), `\\varphi_1 = ${p1}\\ \\%`, `\\varphi_2 = ${p2}\\ \\%`],
        find: ["V_2"],
        formula: "\\varphi_1 \\cdot V_1 = \\varphi_2 \\cdot V_2",
        solution: `$V_2 = \\dfrac{\\varphi_1 \\cdot V_1}{\\varphi_2} = \\dfrac{${tx(p1 / 100)} \\cdot ${qty(V1, "mL")}}{${tx(p2 / 100)}} ${rez(v, 0, "mL")}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ ogljikovi hidrati
const OH_T = [
  "glukoza je monosaharid",
  "škrob dokažemo z jodovico, ki se obarva temno modro",
  "celuloza gradi celične stene rastlin",
  "saharoza je sestavljena iz glukoze in fruktoze",
  "pri prebavi se škrob razgradi do glukoze",
  "glikogen je zaloga glukoze v jetrih in mišicah",
];
const OH_F = [
  ["celuloza je za človeka glavni vir energije", "Človek celuloze ne prebavi; je prehranska vlaknina."],
  ["škrob je monosaharid", "Škrob je polisaharid iz številnih glukoznih enot."],
  ["glukozo dokažemo z jodovico", "Z jodovico dokažemo škrob, glukozo s Fehlingovim reagentom."],
  ["ogljikovi hidrati vsebujejo ogljik, vodik in dušik", "Vsebujejo ogljik, vodik in kisik."],
  ["fruktoza je disaharid", "Fruktoza je monosaharid."],
  ["pri povezovanju glukoznih enot v verigo se voda veže", "Pri povezovanju se voda izloča; veže se pri hidrolizi."],
];
const SAH = { monosaharid: ["glukoza", "fruktoza", "galaktoza", "riboza"], disaharid: ["saharoza", "laktoza", "maltoza"], polisaharid: ["škrob", "celuloza", "glikogen"] };
// živilo (rodilnik), g ogljikovih hidratov na 100 g
const ZIV_OH = [["kruha", 49], ["kuhanega riža", 28], ["kuhanega krompirja", 17], ["jabolka", 14], ["banane", 23], ["ovsenih kosmičev", 60], ["mlečne čokolade", 57]];
const HIDRATI = {
  1: [
    (r) => trditve(r, "o ogljikovih hidratih", OH_T, OH_F, "Pomisli na razliko med monosaharidi, disaharidi in polisaharidi."),
    (r) => {
      const vrsta = r.pick(Object.keys(SAH));
      const ok = r.pick(SAH[vrsta]);
      const druge = Object.keys(SAH).filter((k) => k !== vrsta);
      const kandidati = r.shuffle(druge.flatMap((k) => SAH[k].map((x) => [x, k])));
      const wrong = [kandidati.find((x) => x[1] === druge[0]), kandidati.find((x) => x[1] === druge[1])];
      wrong.push(kandidati.find((x) => !wrong.includes(x)));
      return vpr(
        r,
        `Med ogljikovimi hidrati ${r.shuffle([ok, ...wrong.map((w) => w[0])]).join(", ")} poišči ${vrsta}.`,
        ok,
        wrong.map(([x, k]) => [x, `To je ${k}.`]),
        "Monosaharid je ena enota, disaharid dve povezani enoti, polisaharid dolga veriga.",
        `${velika(ok)} je ${vrsta}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [ziv, d] = r.pick(ZIV_OH);
      const m = r.int(3, 40) * 10;
      const mOH = (m * d) / 100;
      return st({
        text: `V $100\\ \\mathrm{g}$ ${ziv} je približno $${d}\\ \\mathrm{g}$ ogljikovih hidratov. Iz $1\\ \\mathrm{g}$ ogljikovih hidratov telo dobi približno $17\\ \\mathrm{kJ}$ energije. Koliko kilojoulov dobimo iz ogljikovih hidratov v $${m}\\ \\mathrm{g}$ ${ziv}? Zaokroži na celo število.`,
        value: mOH * 17,
        unit: "kJ",
        decimals: 0,
        mistakes: [
          [m * 17, "Živilo niso le ogljikovi hidrati: najprej izračunaj njihovo maso."],
          [mOH, "To je masa ogljikovih hidratov v gramih; pomnoži jo še s 17."],
          [m * d * 17, "Podatek velja za 100 g živila, zato deli s 100."],
        ],
        hint: "Najprej izračunaj maso ogljikovih hidratov v porciji, nato jo pomnoži s 17 kJ/g.",
        given: [dat("m", m, "g"), `w = ${qty(d, "g")} \\text{ na } 100\\ \\mathrm{g}`, `E_1 = ${qty(17, "kJ/g")}`],
        find: ["E"],
        formula: ["m_1 = \\dfrac{m \\cdot " + d + "}{100}", "E = E_1 \\cdot m_1"],
        solution: `$m_1 = \\dfrac{${m} \\cdot ${d}}{100}\\ \\mathrm{g} = ${qty(tx(Math.round(mOH * 100) / 100), "g")}$\n$E = 17\\ \\mathrm{kJ/g} \\cdot ${qty(tx(Math.round(mOH * 100) / 100), "g")} ${rez(mOH * 17, 0, "kJ")}$`,
      });
    },
    (r) => {
      const n = r.int(200, 3000);
      const veriga = r.pick(["škroba", "celuloze", "glikogena"]);
      return st({
        text: `Pri popolni hidrolizi se molekula ${veriga} iz $${n}$ ${kol(n, ["glukozne enote", "glukoznih enot", "glukoznih enot", "glukoznih enot"])} razgradi na posamezne molekule glukoze. Za prekinitev vsake vezi med enotama se porabi ena molekula vode. Koliko molekul vode se porabi?`,
        value: n - 1,
        mistakes: [
          [n, "Med enotami je ena vez manj, kot je enot."],
          [n + 1, "Vezi je ena manj kot enot, ne ena več."],
          [2 * n, "Za vsako vez se porabi ena molekula vode."],
        ],
        hint: "Nariši verigo iz treh ali štirih enot in preštej vezi med njimi.",
        given: [`N(\\text{enote}) = ${n}`],
        find: ["N(\\mathrm{H_2O})"],
        formula: "N(\\mathrm{H_2O}) = N(\\text{enote}) - 1",
        solution: `$N(\\mathrm{H_2O}) = ${n} - 1 = ${n - 1}$`,
      });
    },
  ],
  3: [
    (r) => {
      const n = r.int(3, 60);
      const e = r.pick(["C", "H", "O"]);
      const na = { C: 6, H: 12, O: 6 }[e];
      const izl = { C: 0, H: 2, O: 1 }[e];
      const v = na * n - izl * (n - 1);
      const ime = { C: "ogljikovih", H: "vodikovih", O: "kisikovih" }[e];
      return st({
        text: `$${n}$ ${kol(n, MOLEKUL)} glukoze ${ff("C6H12O6")} se ${kol(n, ["poveže", "povežeta", "povežejo", "poveže"])} v nerazvejano verigo. Pri vsaki vezi se izloči molekula vode. Koliko ${ime} atomov ima nastala molekula?`,
        value: v,
        mistakes: [
          [e === "C" ? 6 * (n - 1) : na * n, e === "C" ? "Pri nastanku vezi se izloči voda, ogljikovi atomi vsi ostanejo." : "Upoštevaj, da se pri vsaki vezi izloči molekula vode."],
          [e === "C" ? NaN : na * n - izl * n, "Vezi je ena manj kot molekul glukoze."],
          [na, "To velja za eno molekulo glukoze."],
        ],
        hint: "Seštej atome vseh molekul glukoze in odštej atome izločenih molekul vode. Vezi je ena manj kot enot.",
        given: [`n = ${n}`],
        find: [`N(\\mathrm{${e}})`],
        formula: izl ? `N(\\mathrm{${e}}) = ${na} \\cdot n - ${izl === 1 ? "" : `${izl} \\cdot `}(n - 1)` : `N(\\mathrm{C}) = 6 \\cdot n`,
        solution: izl ? `Izločenih molekul vode je $${n} - 1 = ${n - 1}$.\n$N(\\mathrm{${e}}) = ${na} \\cdot ${n} - ${izl === 1 ? "" : `${izl} \\cdot `}${n - 1} = ${v}$` : `Voda ne vsebuje ogljika, zato ostanejo vsi ogljikovi atomi.\n$N(\\mathrm{C}) = 6 \\cdot ${n} = ${v}$`,
      });
    },
    (r) => {
      const n = r.int(20, 400);
      const v = 162 * n + 18;
      return st({
        text: `Molekula polisaharida je nastala iz $${n}$ ${kol(n, ["glukozne enote", "glukoznih enot", "glukoznih enot", "glukoznih enot"])}. Molska masa glukoze je $180\\ \\mathrm{g/mol}$, vode $18\\ \\mathrm{g/mol}$; pri vsaki vezi se izloči molekula vode. Kolikšna je molska masa te molekule?`,
        value: v,
        unit: "g/mol",
        mistakes: [
          [180 * n, "Upoštevaj, da se pri vsaki vezi izloči voda."],
          [162 * n, "Vezi je ena manj kot enot, zato odšteješ eno vodo manj."],
          [180 * n - 18, "Voda se izloči pri vsaki vezi, ne le enkrat."],
        ],
        hint: "Od vsote mas glukoznih enot odštej 18 g/mol za vsako vez; vezi je ena manj kot enot.",
        given: [`n = ${n}`, `M_g = ${qty(180, "g/mol")}`, `M_v = ${qty(18, "g/mol")}`],
        find: ["M"],
        formula: "M = n \\cdot M_g - (n - 1) \\cdot M_v",
        solution: `$M = ${n} \\cdot 180 - ${n - 1} \\cdot 18$\n$M = ${tx(v)}\\ \\mathrm{g/mol}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ beljakovine
const BE_T = [
  "beljakovine so zgrajene iz aminokislin",
  "encimi so večinoma beljakovine",
  "pri denaturaciji se spremeni prostorska oblika beljakovine",
  "hemoglobin je beljakovina, ki prenaša kisik",
  "beljakovine vsebujejo dušik",
  "aminokisline v beljakovini povezujejo peptidne vezi",
];
const BE_F = [
  ["beljakovine so zgrajene iz glukoznih enot", "Iz glukoznih enot sta škrob in celuloza; beljakovine so iz aminokislin."],
  ["pri kuhanju jajca se beljakovine razgradijo na aminokisline", "Pri kuhanju beljakovine denaturirajo: spremeni se oblika, peptidne vezi pa ostanejo."],
  ["beljakovine dokažemo z jodovico", "Z jodovico dokažemo škrob, beljakovine z biuretnim reagentom."],
  ["beljakovine so samo v mesu", "Veliko jih je tudi v stročnicah, mleku, jajcih in oreščkih."],
  ["vse beljakovine imajo enako zaporedje aminokislin", "Vsaka beljakovina ima svoje zaporedje aminokislin."],
  ["lasje so zgrajeni pretežno iz škroba", "Lasje so pretežno iz beljakovine keratin."],
];
const BELJ_VLOGE = [["hemoglobin", "prenos kisika po krvi"], ["kolagen", "trdnost kože, kosti in kit"], ["keratin", "gradnja las in nohtov"], ["inzulin", "uravnavanje krvnega sladkorja"], ["protitelesa", "obramba pred okužbami"], ["amilaza", "razgradnja škroba pri prebavi"], ["aktin in miozin", "krčenje mišic"]];
const BELJAKOVINE = {
  1: [
    (r) => trditve(r, "o beljakovinah", BE_T, BE_F, "Beljakovine so verige aminokislin; pri segrevanju se spremeni njihova oblika."),
    (r) => {
      const [ime, vloga] = r.pick(BELJ_VLOGE);
      const wrong = r.shuffle(BELJ_VLOGE.filter((x) => x[0] !== ime)).slice(0, 3);
      const mn = ime === "protitelesa" || ime === "aktin in miozin";
      return vpr(
        r,
        `Katera je glavna naloga ${ime === "protitelesa" ? "protiteles" : `${mn ? "beljakovin" : "beljakovine"} ${ime}`} v telesu?`,
        vloga,
        wrong.map(([i, v]) => [v, `To je naloga ${i === "aktin in miozin" || i === "protitelesa" ? "drugih beljakovin" : "druge beljakovine"}: ${i}.`]),
        "Spomni se, v katerem delu telesa to beljakovino najdemo.",
        `${velika(ime)}: ${vloga}.`,
      );
    },
  ],
  2: [
    (r) => {
      const k = r.int(2, 6);
      const n = r.int(8, 150);
      const v = k * n - k;
      return st({
        text: `Beljakovina je sestavljena iz $${k}$ enako dolgih nerazvejanih verig, vsaka ima $${n}$ ${kol(n, ["aminokislino", "aminokislini", "aminokisline", "aminokislin"])}. Koliko peptidnih vezi je v vseh verigah skupaj?`,
        value: v,
        mistakes: [
          [k * n - 1, "Verige med seboj niso povezane s peptidno vezjo: v vsaki je ena vez manj kot aminokislin."],
          [k * n, "V vsaki verigi je peptidnih vezi ena manj kot aminokislin."],
          [n - 1, "To velja za eno verigo; pomnoži s številom verig."],
        ],
        hint: "V eni verigi je peptidnih vezi ena manj kot aminokislin.",
        given: [`k = ${k}`, `n = ${n}`],
        find: ["N(\\text{vezi})"],
        formula: "N(\\text{vezi}) = k \\cdot (n - 1)",
        solution: `V eni verigi: $${n} - 1 = ${n - 1}$\n$N(\\text{vezi}) = ${k} \\cdot ${n - 1} = ${v}$`,
      });
    },
    (r) => {
      const [m, b] = [r.int(4, 40) * 10, r.int(6, 28)];
      const v = (m * b * 17) / 100;
      return st({
        text: `Porcija z maso $${m}\\ \\mathrm{g}$ ima masni delež beljakovin $${b}\\ \\%$. Iz $1\\ \\mathrm{g}$ beljakovin telo dobi približno $17\\ \\mathrm{kJ}$ energije. Koliko kilojoulov dobi iz beljakovin v porciji? Zaokroži na celo število.`,
        value: v,
        unit: "kJ",
        decimals: 0,
        mistakes: [
          [m * 17, "Porcija niso same beljakovine: najprej izračunaj njihovo maso."],
          [(m * b) / 100, "To je masa beljakovin v gramih; pomnoži jo še s 17."],
          [m * b * 17, "Odstotke pretvori v decimalno število: deli s 100."],
        ],
        hint: "Najprej izračunaj maso beljakovin, nato jo pomnoži s 17 kJ/g.",
        given: [dat("m", m, "g"), `w = ${b}\\ \\%`, `E_1 = ${qty(17, "kJ/g")}`],
        find: ["E"],
        formula: ["m_b = w \\cdot m", "E = E_1 \\cdot m_b"],
        solution: `$m_b = ${tx(b / 100)} \\cdot ${qty(m, "g")} = ${qty(tx(Math.round((m * b) / 10) / 10), "g")}$\n$E = 17\\ \\mathrm{kJ/g} \\cdot ${qty(tx(Math.round((m * b) / 10) / 10), "g")} ${rez(v, 0, "kJ")}$`,
      });
    },
  ],
  3: [
    (r) => {
      const mN = r.int(4, 80) / 10;
      const v = mN / 0.16;
      return st({
        text: `Beljakovine vsebujejo približno $16\\ \\%$ dušika. V vzorcu hrane laboratorij izmeri $${tx(mN)}\\ \\mathrm{g}$ dušika, ki je ves iz beljakovin. Koliko gramov beljakovin je v vzorcu? Zaokroži na eno decimalko.`,
        value: v,
        unit: "g",
        decimals: 1,
        mistakes: [
          [mN * 0.16, "Dušik je del beljakovin, zato je beljakovin več: maso dušika deliš z deležem."],
          [mN / 16, "Odstotke pretvori v decimalno število: 16 % = 0,16."],
          [mN / 0.84, "Delež dušika je 16 %, ne 84 %."],
        ],
        hint: "Masa dušika je 16 % mase beljakovin.",
        given: [dat("m(\\mathrm{N})", tx(mN), "g"), "w(\\mathrm{N}) = 16\\ \\%"],
        find: ["m_b"],
        formula: "m_b = \\dfrac{m(\\mathrm{N})}{w(\\mathrm{N})}",
        solution: `$m_b = \\dfrac{${qty(tx(mN), "g")}}{0{,}16} ${rez(v, 1, "g")}$`,
      });
    },
    (r) => {
      const n = r.int(40, 900);
      const obr = r.next() < 0.5;
      const M = 110 * n;
      return st(
        obr
          ? {
              text: `Beljakovina ima molsko maso približno $${tx(M)}\\ \\mathrm{g/mol}$. Povprečna aminokislinska enota v verigi prispeva približno $110\\ \\mathrm{g/mol}$. Približno koliko aminokislinskih enot ima beljakovina?`,
              value: n,
              mistakes: [
                [M * 110, "Molsko maso beljakovine deliš z maso ene enote."],
                [n * 10, "Preveri deljenje: enota prispeva 110 g/mol."],
              ],
              hint: "Molsko maso beljakovine deli z maso ene enote.",
              given: [`M = ${qty(tx(M), "g/mol")}`, `M_1 = ${qty(110, "g/mol")}`],
              find: ["n"],
              formula: "n = \\dfrac{M}{M_1}",
              solution: `$n = \\dfrac{${tx(M)}\\ \\mathrm{g/mol}}{110\\ \\mathrm{g/mol}} = ${n}$`,
            }
          : {
              text: `Beljakovina ima $${n}$ ${kol(n, ["aminokislinsko enoto", "aminokislinski enoti", "aminokislinske enote", "aminokislinskih enot"])}. Povprečna enota v verigi prispeva približno $110\\ \\mathrm{g/mol}$. Kolikšna je približna molska masa beljakovine?`,
              value: M,
              unit: "g/mol",
              mistakes: [
                [n / 110, "Število enot pomnožiš z maso ene enote, ne deliš."],
                [n + 110, "Število enot pomnožiš z maso ene enote, ne prišteješ."],
              ],
              hint: "Število enot pomnoži z maso ene enote.",
              given: [`n = ${n}`, `M_1 = ${qty(110, "g/mol")}`],
              find: ["M"],
              formula: "M = n \\cdot M_1",
              solution: `$M = ${n} \\cdot 110\\ \\mathrm{g/mol} = ${tx(M)}\\ \\mathrm{g/mol}$`,
            },
      );
    },
  ],
};

// ------------------------------------------------------------ redoks reakcije (SŠ)
const RE_T = [
  "oksidacija je oddajanje elektronov",
  "reducent se pri reakciji oksidira",
  "oksidacija in redukcija potekata hkrati",
  "število oddanih in sprejetih elektronov je enako",
  "pri redukciji se oksidacijsko število zmanjša",
  "oksidacijsko število elementa v elementarnem stanju je 0",
];
const RE_F = [
  ["oksidant elektrone odda", "Oksidant elektrone sprejme in se reducira."],
  ["oksidacija je mogoča samo s kisikom", "Oksidacija je oddajanje elektronov; oksidant je lahko tudi klor, kovinski ion in drugo."],
  ["pri oksidaciji se oksidacijsko število zmanjša", "Pri oksidaciji se oksidacijsko število poveča."],
  ["reducent se pri reakciji reducira", "Reducent reducira drugo snov, sam se oksidira."],
  ["v urejeni skupni enačbi ostanejo elektroni", "Oddani in sprejeti elektroni se okrajšajo, zato jih v skupni enačbi ni."],
  ["naboj na levi in desni strani urejene ionske enačbe je lahko različen", "V urejeni enačbi se ujemajo atomi in tudi skupni naboj."],
];
/**
 * Redoks reakcije: TeX enačba, reducent in oksidant (TeX vrste), produkta, elektroni v zapisani enačbi,
 * koeficienta reducenta in oksidanta, spremembi oksidacijskih števil [element, prej, potem].
 */
const RX = [
  ["Zn + Cu^{2+} \\rightarrow Zn^{2+} + Cu", "Zn", "Cu^{2+}", ["Zn^{2+}", "Cu"], 2, 1, 1, ["Zn", 0, 2], ["Cu", 2, 0]],
  ["Cu + 2\\,Ag^{+} \\rightarrow Cu^{2+} + 2\\,Ag", "Cu", "Ag^{+}", ["Cu^{2+}", "Ag"], 2, 1, 2, ["Cu", 0, 2], ["Ag", 1, 0]],
  ["Fe + Cu^{2+} \\rightarrow Fe^{2+} + Cu", "Fe", "Cu^{2+}", ["Fe^{2+}", "Cu"], 2, 1, 1, ["Fe", 0, 2], ["Cu", 2, 0]],
  ["Mg + 2\\,H^{+} \\rightarrow Mg^{2+} + H_2", "Mg", "H^{+}", ["Mg^{2+}", "H_2"], 2, 1, 2, ["Mg", 0, 2], ["H", 1, 0]],
  ["2\\,Al + 3\\,Cu^{2+} \\rightarrow 2\\,Al^{3+} + 3\\,Cu", "Al", "Cu^{2+}", ["Al^{3+}", "Cu"], 6, 2, 3, ["Al", 0, 3], ["Cu", 2, 0]],
  ["2\\,Al + 6\\,H^{+} \\rightarrow 2\\,Al^{3+} + 3\\,H_2", "Al", "H^{+}", ["Al^{3+}", "H_2"], 6, 2, 6, ["Al", 0, 3], ["H", 1, 0]],
  ["Cl_2 + 2\\,Br^{-} \\rightarrow 2\\,Cl^{-} + Br_2", "Br^{-}", "Cl_2", ["Br_2", "Cl^{-}"], 2, 2, 1, ["Br", -1, 0], ["Cl", 0, -1]],
  ["Cl_2 + 2\\,I^{-} \\rightarrow 2\\,Cl^{-} + I_2", "I^{-}", "Cl_2", ["I_2", "Cl^{-}"], 2, 2, 1, ["I", -1, 0], ["Cl", 0, -1]],
  ["Br_2 + 2\\,I^{-} \\rightarrow 2\\,Br^{-} + I_2", "I^{-}", "Br_2", ["I_2", "Br^{-}"], 2, 2, 1, ["I", -1, 0], ["Br", 0, -1]],
  ["2\\,Fe^{3+} + 2\\,I^{-} \\rightarrow 2\\,Fe^{2+} + I_2", "I^{-}", "Fe^{3+}", ["I_2", "Fe^{2+}"], 2, 2, 2, ["I", -1, 0], ["Fe", 3, 2]],
  ["2\\,Na + Cl_2 \\rightarrow 2\\,NaCl", "Na", "Cl_2", ["NaCl"], 2, 2, 1, ["Na", 0, 1], ["Cl", 0, -1]],
  ["2\\,Mg + O_2 \\rightarrow 2\\,MgO", "Mg", "O_2", ["MgO"], 4, 2, 1, ["Mg", 0, 2], ["O", 0, -2]],
  ["4\\,Al + 3\\,O_2 \\rightarrow 2\\,Al_2O_3", "Al", "O_2", ["Al_2O_3"], 12, 4, 3, ["Al", 0, 3], ["O", 0, -2]],
  ["2\\,Fe + 3\\,Cl_2 \\rightarrow 2\\,FeCl_3", "Fe", "Cl_2", ["FeCl_3"], 6, 2, 3, ["Fe", 0, 3], ["Cl", 0, -1]],
  ["Fe_2O_3 + 3\\,CO \\rightarrow 2\\,Fe + 3\\,CO_2", "CO", "Fe_2O_3", ["CO_2", "Fe"], 6, 3, 1, ["C", 2, 4], ["Fe", 3, 0]],
  ["CuO + H_2 \\rightarrow Cu + H_2O", "H_2", "CuO", ["H_2O", "Cu"], 2, 1, 1, ["H", 0, 1], ["Cu", 2, 0]],
];
const m$ = (x) => `$\\mathrm{${x}}$`;
const os = (x) => (x > 0 ? `+${x}` : `${x}`);
const osB = (x) => os(x).replace("-", "−");
// Titracije: [oksidant, reducent, ime reducenta v rodilniku, koef. oksidanta, koef. reducenta, enačba]
const TITR = [
  ["MnO_4^-", "Fe^{2+}", "železovih(II) ionov", 1, 5, "MnO_4^- + 5\\,Fe^{2+} + 8\\,H^+ \\rightarrow Mn^{2+} + 5\\,Fe^{3+} + 4\\,H_2O"],
  ["Cr_2O_7^{2-}", "Fe^{2+}", "železovih(II) ionov", 1, 6, "Cr_2O_7^{2-} + 6\\,Fe^{2+} + 14\\,H^+ \\rightarrow 2\\,Cr^{3+} + 6\\,Fe^{3+} + 7\\,H_2O"],
  ["MnO_4^-", "C_2O_4^{2-}", "oksalatnih ionov", 2, 5, "2\\,MnO_4^- + 5\\,C_2O_4^{2-} + 16\\,H^+ \\rightarrow 2\\,Mn^{2+} + 10\\,CO_2 + 8\\,H_2O"],
  ["MnO_4^-", "H_2O_2", "vodikovega peroksida", 2, 5, "2\\,MnO_4^- + 5\\,H_2O_2 + 6\\,H^+ \\rightarrow 2\\,Mn^{2+} + 5\\,O_2 + 8\\,H_2O"],
];
const REDOKS = {
  1: [
    (r) => trditve(r, "o redoks reakcijah", RE_T, RE_F, "Oksidacija je oddajanje elektronov, redukcija sprejemanje. Reducent elektrone odda, oksidant jih sprejme."),
    (r) => {
      const [en, red, ox, prod, , , , dR, dO] = r.pick(RX);
      const isciRed = r.next() < 0.5;
      const ok = isciRed ? red : ox;
      const [E, a, b] = isciRed ? dR : dO;
      return vpr(
        r,
        `V reakciji $\\mathrm{${en}}$ poišči ${isciRed ? "reducent" : "oksidant"}.`,
        m$(ok),
        [[m$(isciRed ? ox : red), isciRed ? "Ta snov elektrone sprejme, zato je oksidant." : "Ta snov elektrone odda, zato je reducent."], ...prod.map((p) => [m$(p), "To je produkt; reducent in oksidant sta reaktanta."])],
        isciRed ? "Reducent elektrone odda: njegovemu elementu se oksidacijsko število poveča." : "Oksidant elektrone sprejme: njegovemu elementu se oksidacijsko število zmanjša.",
        `Oksidacijsko število elementa $\\mathrm{${E}}$ se spremeni ${a > 0 ? "s" : "z"} $${os(a)}$ na $${os(b)}$, zato ${m$(ok)} elektrone ${isciRed ? "odda in je reducent" : "sprejme in je oksidant"}.`,
      );
    },
    (r) => {
      const [en, , , , , , , dR, dO] = r.pick(RX);
      const [E, a, b] = r.next() < 0.5 ? dR : dO;
      const kandidati = [[b, a], [a, a + 2 * (b - a)], [-a, -b], [a + 1, b + 1]].filter(([x, y]) => (x !== a || y !== b) && x !== y);
      const zapis = ([x, y]) => `${x > 0 ? "s" : "z"} ${osB(x)} na ${osB(y)}`;
      const razlicni = [...new Map(kandidati.map((k) => [zapis(k), k])).keys()].filter((z) => z !== zapis([a, b])).slice(0, 3);
      return vpr(
        r,
        `Kako se v reakciji $\\mathrm{${en}}$ spremeni oksidacijsko število elementa $\\mathrm{${E}}$?`,
        zapis([a, b]),
        razlicni.map((z) => [z, `V reaktantu ima oksidacijsko število ${osB(a)}, v produktu ${osB(b)}.`]),
        "Element v elementarnem stanju ima oksidacijsko število 0, enoatomni ion pa toliko, kot je njegov naboj. V spojinah ima kisik navadno −2, vodik +1; vsota v nevtralni spojini je 0.",
        `Oksidacijsko število $\\mathrm{${E}}$: prej $${os(a)}$, potem $${os(b)}$. Element se ${b > a ? "oksidira" : "reducira"}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [en, red, ox, , e, kR, kO] = r.pick(RX);
      const izRed = r.next() < 0.5;
      const [x, k] = izRed ? [red, kR] : [ox, kO];
      const n = Math.round(k * r.int(1, 20)) / 10;
      const v = (n * e) / k;
      return st({
        text: `V reakciji $\\mathrm{${en}}$ zreagira $${tx(n)}\\ \\mathrm{mol}$ ${m$(x)}. Koliko molov elektronov preide z reducenta na oksidant?`,
        value: v,
        unit: "mol",
        mistakes: [
          [k !== 1 ? n * e : NaN, `V enačbi je koeficient pred to snovjo ${k}; množino najprej deli z njim.`],
          [n, "Upoštevaj, koliko elektronov odda oziroma sprejme en delec te snovi."],
          [(n * k) / e, "Razmerje si obrnil."],
        ],
        hint: "Zapiši polreakcijo in preberi, koliko elektronov preide, ko reakcija poteče tako, kot je zapisana.",
        given: [`n(\\mathrm{${x}}) = ${qty(tx(n), "mol")}`],
        find: ["n(e^-)"],
        formula: `n(e^-) = ${ulomek(e, k)} \\cdot n(\\mathrm{${x}})`,
        solution: `Število prenesenih elektronov po enačbi je $${e}$, koeficient pred ${m$(x)} pa $${k}$.\n$n(e^-) = ${ulomek(e, k)} \\cdot ${qty(tx(n), "mol")} = ${qty(tx(Math.round(v * 100) / 100), "mol")}$`,
      });
    },
    (r) => {
      const [en, red, ox, , , kR, kO] = r.pick(RX.filter((x) => x[5] !== x[6]));
      const obr = r.next() < 0.5;
      const [A, B, a, b] = obr ? [red, ox, kR, kO] : [ox, red, kO, kR];
      const n = r.int(2, 60) / 20;
      const v = (n * b) / a;
      return st({
        text: `Po enačbi $\\mathrm{${en}}$ popolnoma zreagira $${tx(n)}\\ \\mathrm{mol}$ ${m$(A)}. Koliko molov ${m$(B)} se pri tem porabi? Zaokroži na tri decimalke.`,
        value: v,
        unit: "mol",
        decimals: 3,
        mistakes: [
          [(n * a) / b, "Razmerje koeficientov si obrnil."],
          [n, "Snovi ne reagirata v razmerju 1 : 1; upoštevaj koeficiente."],
          [a !== 1 ? n * b : NaN, "Množino deli še s koeficientom pred znano snovjo."],
        ],
        hint: "Razmerje množin je enako razmerju koeficientov v urejeni enačbi.",
        given: [`n(\\mathrm{${A}}) = ${qty(tx(n), "mol")}`],
        find: [`n(\\mathrm{${B}})`],
        formula: `n(\\mathrm{${B}}) = ${ulomek(b, a)} \\cdot n(\\mathrm{${A}})`,
        solution: `$n(\\mathrm{${B}}) = ${ulomek(b, a)} \\cdot ${qty(tx(n), "mol")} ${rez(v, 3, "mol")}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [ox, red, rod, kO, kR, en] = r.pick(TITR);
      const c = r.pick([0.01, 0.02, 0.025, 0.04, 0.05]);
      const V = r.int(80, 300) / 10;
      const Vv = r.pick([10, 20, 25]);
      const nO = (c * V) / 1000;
      const nR = (nO * kR) / kO;
      const v = nR / (Vv / 1000);
      return st({
        text: `Pri titraciji $${Vv}\\ \\mathrm{mL}$ raztopine ${rod} porabimo $${tx(V)}\\ \\mathrm{mL}$ raztopine ${m$(ox)} s koncentracijo $${tx(c)}\\ \\mathrm{mol/L}$. Reakcija: $\\mathrm{${en}}$. Kolikšna je koncentracija ${rod} v vzorcu? Rezultat v $\\mathrm{mol/L}$ zaokroži na tri decimalke.`,
        value: v,
        unit: "mol/L",
        decimals: 3,
        mistakes: [
          [nO / (Vv / 1000), "Oksidant in reducent ne reagirata v razmerju 1 : 1; upoštevaj koeficiente."],
          [(nO * kO) / kR / (Vv / 1000), "Razmerje koeficientov si obrnil."],
          [nR / (V / 1000), "Deliti moraš s prostornino vzorca, ne s porabljeno prostornino oksidanta."],
        ],
        hint: "Izračunaj množino oksidanta, iz razmerja koeficientov množino reducenta, nato deli s prostornino vzorca.",
        given: [`V_1 = ${qty(tx(V), "mL")}`, `c_1 = ${qty(tx(c), "mol/L")}`, `V_2 = ${qty(Vv, "mL")}`],
        find: ["c_2"],
        formula: ["n_1 = c_1 \\cdot V_1", `n_2 = ${ulomek(kR, kO)} \\cdot n_1`, "c_2 = \\dfrac{n_2}{V_2}"],
        solution: `$n_1 = ${tx(c)}\\ \\mathrm{mol/L} \\cdot ${tx(V)}\\ \\mathrm{mL} = ${tx(Math.round(c * V * 1e6) / 1e6)}\\ \\mathrm{mmol}$\n$n_2 = ${ulomek(kR, kO)} \\cdot n_1 = ${tx(Math.round(((c * V * kR) / kO) * 1e6) / 1e6)}\\ \\mathrm{mmol}$\n$c_2 = \\dfrac{${tx(Math.round(((c * V * kR) / kO) * 1e6) / 1e6)}\\ \\mathrm{mmol}}{${Vv}\\ \\mathrm{mL}} ${rez(v, 3, "mol/L")}$`,
      });
    },
    (r) => {
      const [ox, red, rod, kO, kR, en] = r.pick(TITR);
      const n = r.int(5, 60) / 10; // mmol reducenta
      const V1 = (k) => (n * kO) / kR / k; // prostornina naj gre v bireto (8–50 mL)
      const c = r.pick([0.01, 0.02, 0.025, 0.04, 0.05, 0.1, 0.2].filter((k) => V1(k) >= 8 && V1(k) <= 50));
      const v = (n * kO) / kR / c;
      return st({
        text: `Vzorec vsebuje $${tx(n)}\\ \\mathrm{mmol}$ ${rod} ${m$(red)}. Koliko mililitrov raztopine ${m$(ox)} s koncentracijo $${tx(c)}\\ \\mathrm{mol/L}$ porabimo pri titraciji? Reakcija: $\\mathrm{${en}}$. Zaokroži na eno decimalko.`,
        value: v,
        unit: "mL",
        decimals: 1,
        mistakes: [
          [n / c, "Oksidant in reducent ne reagirata v razmerju 1 : 1; upoštevaj koeficiente."],
          [(n * kR) / kO / c, "Razmerje koeficientov si obrnil."],
          [((n * kO) / kR) * c, "Prostornina je množina, deljena s koncentracijo."],
        ],
        hint: "Iz koeficientov izračunaj množino oksidanta, nato prostornino: $V = \\dfrac{n}{c}$.",
        given: [`n_2 = ${qty(tx(n), "mmol")}`, `c_1 = ${qty(tx(c), "mol/L")}`],
        find: ["V_1"],
        formula: [`n_1 = \\dfrac{${kO}}{${kR}} \\cdot n_2`, "V_1 = \\dfrac{n_1}{c_1}"],
        solution: `$n_1 = \\dfrac{${kO}}{${kR}} \\cdot ${qty(tx(n), "mmol")} ${rez((n * kO) / kR, 4, "mmol")}$\n$V_1 = \\dfrac{n_1}{c_1} ${rez(v, 1, "mL")}$`,
      });
    },
  ],
};

export const OBLIKE_KEM_OS9 = [
  gen("ogljik-organske-druge", ["KEM-OS-9/ogljik-in-organske-spojine"], OGLJIK),
  gen("amini-aminokisline-druge", ["KEM-OS-9/amini-in-aminokisline"], AMINI),
  gen("nafta-plin-druge", ["KEM-OS-9/nafta-in-zemeljski-plin"], NAFTA),
  gen("alkoholi-druge", ["KEM-OS-9/alkoholi"], ALKOHOLI),
  gen("ogljikovi-hidrati-druge", ["KEM-OS-9/ogljikovi-hidrati"], HIDRATI),
  gen("beljakovine-druge", ["KEM-OS-9/beljakovine"], BELJAKOVINE),
  gen("redoks-druge", ["KEM-SS-2/redoks-reakcije"], REDOKS),
];
