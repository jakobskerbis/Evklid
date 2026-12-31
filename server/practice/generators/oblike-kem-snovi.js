// Dodatne oblike nalog za kemijo v 8. razredu: kovine, nekovine, nevtralizacija, ionska in kovalentna vez (generatorji »…-druge«).
// Prvi del 8. razreda je v oblike-kem-os8.js.
import { tx } from "./mat.js";
import { qty, dat } from "./oblike-pomocniki.js";
import { f, ff, ion, kol, rez, ulomek, vpr, st, trditve, gen, el, IONI, naboj, nabojOzn, protone, elektrone, predlogSZ } from "./oblike-kem-pomocniki.js";

const vMolekulah = (n) => (n === 1 ? "v $1$ molekuli" : `v $${n}$ molekulah`);

// ------------------------------------------------------------ kovine
const KO_T = [
  "kovine dobro prevajajo električni tok",
  "alkalijske kovine burno reagirajo z vodo",
  "atomi kovin pri reakcijah oddajajo elektrone",
  "živo srebro je pri sobni temperaturi tekoče",
  "reaktivnost alkalijskih kovin narašča navzdol po skupini",
  "kovine so kovne in raztegljive",
];
const KO_F = [
  ["vse kovine so pri sobni temperaturi trdne", "Živo srebro je pri sobni temperaturi tekoče."],
  ["atomi kovin pri reakcijah sprejemajo elektrone", "Kovine elektrone oddajo in tvorijo pozitivne ione."],
  ["natrij hranimo v vodi, da ne reagira", "Natrij z vodo burno reagira; hranimo ga v petroleju ali parafinskem olju."],
  ["zemeljskoalkalijske kovine tvorijo ione z nabojem 1+", "Imajo dva zunanja elektrona, zato tvorijo ione z nabojem 2+."],
  ["kovine so krhke in slabo prevajajo toploto", "Kovine so kovne in toploto dobro prevajajo."],
  ["litij je bolj reaktiven kot kalij", "Reaktivnost alkalijskih kovin narašča navzdol po skupini, zato je kalij bolj reaktiven."],
];
// [ime, rodilnik, gostota v g/cm³]
const GOSTOTE = [["magnezij", "magnezija", 1.7], ["aluminij", "aluminija", 2.7], ["titan", "titana", 4.5], ["cink", "cinka", 7.1], ["železo", "železa", 7.9], ["baker", "bakra", 8.9], ["srebro", "srebra", 10.5], ["svinec", "svinca", 11.3], ["zlato", "zlata", 19.3]];
const KOV_SKUPINE = {
  "alkalijska kovina": ["litij", "natrij", "kalij", "rubidij", "cezij"],
  "zemeljskoalkalijska kovina": ["berilij", "magnezij", "kalcij", "stroncij", "barij"],
  "prehodna kovina": ["železo", "baker", "nikelj", "krom", "titan", "srebro", "zlato"],
};
const HIDROKSIDI = [["litij", "Li", "litijev hidroksid", 1], ["natrij", "Na", "natrijev hidroksid", 1], ["kalij", "K", "kalijev hidroksid", 1], ["kalcij", "Ca", "kalcijev hidroksid", 2]];
const KOVINE = {
  1: [
    (r) => trditve(r, "o kovinah", KO_T, KO_F, "Kovine elektrone oddajajo, dobro prevajajo tok in toploto in so kovne."),
    (r) => {
      const vrsta = r.pick(Object.keys(KOV_SKUPINE));
      const ok = r.pick(KOV_SKUPINE[vrsta]);
      const druge = Object.entries(KOV_SKUPINE).filter(([k]) => k !== vrsta).map(([k, v]) => [r.pick(v), `To je ${k}.`]);
      const nek = r.pick(["klor", "žveplo", "dušik", "argon", "jod"]);
      return vpr(
        r,
        `Med elementi ${r.shuffle([ok, ...druge.map((d) => d[0]), nek]).join(", ")} poišči element, ki je ${vrsta}.`,
        ok,
        [...druge, [nek, "To je nekovina."]],
        "Alkalijske kovine so v 1. skupini, zemeljskoalkalijske v 2., prehodne kovine od 3. do 12.",
        `${ok[0].toUpperCase()}${ok.slice(1)} je ${vrsta}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [, rod, ro] = r.pick(GOSTOTE);
      const V = r.int(2, 60);
      return st({
        text: `Košček ${rod} ima prostornino $${V}\\ \\mathrm{cm^3}$. Gostota ${rod} je $${tx(ro)}\\ \\mathrm{g/cm^3}$. Kolikšna je masa koščka?`,
        value: ro * V,
        unit: "g",
        mistakes: [
          [V / ro, "Maso dobiš z množenjem gostote in prostornine, ne z deljenjem."],
          [V + ro, "Gostoto in prostornino zmnožiš, ne sešteješ."],
        ],
        hint: "$m = \\rho \\cdot V$",
        given: [dat("V", V, "cm³"), dat("\\rho", tx(ro), "g/cm³")],
        find: ["m"],
        formula: "m = \\rho \\cdot V",
        solution: `$m = \\rho \\cdot V$\n$m = ${qty(tx(ro), "g/cm³")} \\cdot ${qty(V, "cm³")} = ${qty(tx(Math.round(ro * V * 10) / 10), "g")}$`,
      });
    },
    (r) => {
      const [ime, simbol, hidr, q] = r.pick(HIDROKSIDI);
      const drug = r.pick(HIDROKSIDI.filter((x) => x[0] !== ime));
      const kol2 = r.pick(["Majhen košček", "Zrno", "Tanko rezino"]);
      return vpr(
        r,
        `${kol2} ${el(simbol).rod} damo v vodo. ${kol2 === "Zrno" ? "Začne" : "Kovina začne"} reagirati in izhaja vodik. Katera spojina še nastane?`,
        hidr,
        [
          [hidr.replace("hidroksid", "klorid"), "Klora v reaktantih ni."],
          [hidr.replace("hidroksid", "hidrid"), "Vodik se pri tej reakciji sprosti kot plin, kovina pa se poveže s skupino OH."],
          [drug[2], `Reagira ${ime}, ne ${drug[0]}.`],
        ],
        "Kovine 1. skupine in kalcij z vodo dajo bazično raztopino hidroksida in vodik.",
        `$$${q === 1 ? `2\\,${f(simbol)} + 2\\,${f("H2O")} \\rightarrow 2\\,${f(`${simbol}OH`)} + ${f("H2")}` : `${f(simbol)} + 2\\,${f("H2O")} \\rightarrow ${f(`${simbol}(OH)2`)} + ${f("H2")}`}$$\nNastaneta ${hidr} in vodik (${ime} je kovina ${q}. skupine).`,
      );
    },
    (r) => {
      const [s, q] = r.pick(IONI.filter((x) => x[1] > 0));
      const e = el(s);
      const n = r.int(3, 40);
      return st({
        text: `Pri reakciji $${n}$ atomov ${e.rod} (${e.sk}. skupina) odda vsak atom vse zunanje elektrone. Koliko elektronov oddajo skupaj?`,
        value: n * q,
        mistakes: [
          [q === 1 ? NaN : n, `Atom ${e.rod} ima več kot en zunanji elektron.`],
          [n * e.Z, "Oddajo le zunanje elektrone, ne vseh."],
          [e.sk > 2 ? n * e.sk : NaN, "Pri 13. skupini od številke skupine odšteješ 10."],
        ],
        hint: "Iz skupine preberi število zunanjih elektronov in ga pomnoži s številom atomov.",
        given: [`N = ${n}`, `\\text{skupina} = ${e.sk}`],
        find: ["N(e^-)"],
        formula: "N(e^-) = N \\cdot N(\\text{zunanjih } e^-)",
        solution: `Atom ${e.rod} ima $${q}$ ${kol(q, ["zunanji elektron", "zunanja elektrona", "zunanje elektrone", "zunanjih elektronov"])}.\n$N(e^-) = ${n} \\cdot ${q} = ${n * q}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [ime, , ro] = r.pick(GOSTOTE);
      const V = r.int(3, 40);
      const m = Math.round(ro * V * 10) / 10;
      const wrong = r.shuffle(GOSTOTE.filter((x) => x[0] !== ime)).slice(0, 3);
      const vsa = r.shuffle([[ime, , ro], ...wrong]);
      return vpr(
        r,
        `Neznana kovina ima maso $${tx(m)}\\ \\mathrm{g}$ in prostornino $${V}\\ \\mathrm{cm^3}$. Gostote kovin v $\\mathrm{g/cm^3}$: ${vsa.map((x) => `${x[0]} $${tx(x[2])}$`).join(", ")}. Katera kovina je to?`,
        ime,
        wrong.map((x) => [x[0], `Gostota te kovine je ${tx(x[2]).replace("{,}", ",")} g/cm³, izračunana pa ${tx(ro).replace("{,}", ",")} g/cm³.`]),
        "Gostoto izračunaj iz mase in prostornine: $\\rho = \\dfrac{m}{V}$.",
        `$\\rho = \\dfrac{m}{V} = \\dfrac{${qty(tx(m), "g")}}{${qty(V, "cm³")}} = ${qty(tx(ro), "g/cm³")}$\nTo je ${ime}.`,
      );
    },
    (r) => {
      const [, rod, ro] = r.pick(GOSTOTE);
      const m = r.int(5, 90) * 10;
      const V = m / ro;
      return st({
        text: `Predmet iz ${rod} ima maso $${m}\\ \\mathrm{g}$. Gostota ${rod} je $${tx(ro)}\\ \\mathrm{g/cm^3}$. Koliko vode izpodrine, ko ga popolnoma potopimo? Rezultat v $\\mathrm{cm^3}$ zaokroži na eno decimalko.`,
        value: V,
        unit: "cm³",
        decimals: 1,
        extra: { unitAlternatives: ["mL", "ml"] },
        mistakes: [
          [m * ro, "Prostornino dobiš z deljenjem mase z gostoto."],
          [ro / m, "Ulomek si obrnil: maso deliš z gostoto."],
          [m, "Toliko bi izpodrinila snov z gostoto vode; upoštevaj gostoto kovine."],
        ],
        hint: "Prostornina izpodrinjene vode je enaka prostornini predmeta: $V = \\dfrac{m}{\\rho}$.",
        given: [dat("m", m, "g"), dat("\\rho", tx(ro), "g/cm³")],
        find: ["V"],
        formula: "V = \\dfrac{m}{\\rho}",
        solution: `$V = \\dfrac{m}{\\rho} = \\dfrac{${qty(m, "g")}}{${qty(tx(ro), "g/cm³")}} ${rez(V, 1, "cm³")}$`,
      });
    },
    (r) => {
      const [sk, vrsta] = r.pick([[["litij", "natrij", "kalij", "rubidij", "cezij"], "alkalijske kovine"], [["magnezij", "kalcij", "stroncij", "barij"], "zemeljskoalkalijske kovine"]]);
      const idx = r.shuffle(sk.map((_, i) => i)).slice(0, 3 + (sk.length > 4 && r.next() < 0.5 ? 1 : 0)).sort((a, b) => a - b);
      const naj = r.next() < 0.5;
      const ok = sk[naj ? idx.at(-1) : idx[0]];
      return vpr(
        r,
        `Primerjamo ${vrsta} ${r.shuffle(idx.map((i) => sk[i])).join(", ")}. Katera je ${naj ? "najbolj" : "najmanj"} reaktivna?`,
        ok,
        idx.map((i) => sk[i]).filter((s) => s !== ok).map((s) => [s, `Reaktivnost v tej skupini narašča navzdol; od naštetih je ${naj ? "najnižje" : "najvišje"} v skupini ${ok}.`]),
        "Reaktivnost kovin v 1. in 2. skupini narašča navzdol po skupini, ker je zunanji elektron vse dlje od jedra.",
        `Vrstni red navzdol po skupini: ${idx.map((i) => sk[i]).join(", ")}. Reaktivnost narašča navzdol, zato je ${naj ? "najbolj" : "najmanj"} reaktivna kovina ${ok}.`,
      );
    },
  ],
};

// ------------------------------------------------------------ nekovine
const NE_T = [
  "halogeni imajo sedem zunanjih elektronov",
  "žlahtni plini skoraj ne reagirajo z drugimi snovmi",
  "grafit je nekovina, ki prevaja električni tok",
  "brom je pri sobni temperaturi tekoč",
  "helij uporabljamo za polnjenje balonov",
  "reaktivnost halogenov navzdol po skupini pada",
];
const NE_F = [
  ["vse nekovine so plini", "Žveplo, jod in ogljik so pri sobni temperaturi trdni, brom je tekoč."],
  ["halogeni so v naravi pogosto kot elementi", "Halogeni so zelo reaktivni, zato so v naravi le v spojinah."],
  ["jod je bolj reaktiven kot fluor", "Reaktivnost halogenov navzdol po skupini pada, najbolj reaktiven je fluor."],
  ["neon tvori dvoatomne molekule", "Žlahtni plini so enoatomni."],
  ["atomi halogenov pri reakciji s kovinami elektrone oddajo", "Halogeni od kovin sprejmejo po en elektron in tvorijo ione z nabojem 1−."],
  ["največ v zraku je kisika", "Največ je dušika, približno 78 %; kisika je približno 21 %."],
];
const HALOGENI = [["fluor", "F", "plin"], ["klor", "Cl", "plin"], ["brom", "Br", "tekočina"], ["jod", "I", "trdna snov"]];
const NEK_SKUPINE = { halogen: ["fluor", "klor", "brom", "jod"], "žlahtni plin": ["helij", "neon", "argon", "kripton", "ksenon"] };
const DELEZI = [["dušika", 78, "\\mathrm{N_2}"], ["kisika", 21, "\\mathrm{O_2}"]];
const NEKOVINE = {
  1: [
    (r) => trditve(r, "o nekovinah", NE_T, NE_F, "Pomisli na halogene (17. skupina) in žlahtne pline (18. skupina)."),
    (r) => {
      const vrsta = r.pick(Object.keys(NEK_SKUPINE));
      const druga = Object.keys(NEK_SKUPINE).find((k) => k !== vrsta);
      const ok = r.pick(NEK_SKUPINE[vrsta]);
      const wrong = [[r.pick(NEK_SKUPINE[druga]), `To je ${druga}.`], [r.pick(["žveplo", "fosfor", "dušik", "ogljik"]), `Ta nekovina ni v ${vrsta === "halogen" ? 17 : 18}. skupini.`], [r.pick(["natrij", "železo", "kalcij", "baker"]), "To je kovina."]];
      return vpr(
        r,
        `Med elementi ${r.shuffle([ok, ...wrong.map((w) => w[0])]).join(", ")} poišči ${vrsta}.`,
        ok,
        wrong,
        "Halogeni so v 17. skupini, žlahtni plini v 18.",
        `${ok[0].toUpperCase()}${ok.slice(1)} je ${vrsta} (${vrsta === "halogen" ? 17 : 18}. skupina).`,
      );
    },
  ],
  2: [
    (r) => {
      const [rod, w, s] = r.pick(DELEZI);
      const V = r.int(4, 80) * 5;
      const kje = r.pick(["V velikem balonu je", "V zaprti omari je", "V praznem hladilniku je"]);
      return st({
        text: `${kje} $${V}\\ \\mathrm{L}$ zraka. Prostorninski delež ${rod} v zraku je približno $${w}\\ \\%$. Koliko litrov ${rod} je v tem zraku? Zaokroži na eno decimalko.`,
        value: (V * w) / 100,
        unit: "L",
        decimals: 1,
        mistakes: [
          [V * w, "Odstotke pretvori v decimalno število: deli s 100."],
          [V - (V * w) / 100, `To je prostornina vseh drugih plinov, ne ${rod}.`],
          [(V / w) * 100, "Prostornino zraka pomnožiš z deležem, ne deliš."],
        ],
        hint: "Prostornino zraka pomnoži z deležem plina.",
        given: [dat("V", V, "L"), `\\varphi = ${w}\\ \\%`],
        find: [`V(${s})`],
        formula: `V(${s}) = \\varphi \\cdot V`,
        solution: `$V(${s}) = ${tx(w / 100)} \\cdot ${qty(V, "L")} ${rez((V * w) / 100, 1, "L")}$`,
      });
    },
    (r) => {
      const [s, q] = r.pick(IONI.filter((x) => x[1] < 0));
      const e = el(s);
      const n = r.int(2, 40);
      return st({
        text: `Vsak od $${n}$ atomov ${e.rod} (${e.sk}. skupina) pri reakciji s kovino sprejme toliko elektronov, da ima v zunanji lupini $8$ elektronov. Koliko elektronov sprejmejo skupaj?`,
        value: -q * n,
        mistakes: [
          [(8 + q) * n, "To je število zunanjih elektronov, ki jih atomi že imajo; sprejmejo jih do osem."],
          [8 * n, "Atom do osmih elektronov sprejme le manjkajoče."],
          [q === -1 ? NaN : n, `Atomu ${e.rod} do osmih manjka več kot en elektron.`],
        ],
        hint: "Število zunanjih elektronov je številka skupine minus 10. Do osmih manjka še 8 minus to število.",
        given: [`N = ${n}`, `\\text{skupina} = ${e.sk}`],
        find: ["N(e^-)"],
        formula: "N(e^-) = N \\cdot (8 - N(\\text{zunanjih } e^-))",
        solution: `Atom ${e.rod} ima $${e.sk} - 10 = ${8 + q}$ ${kol(8 + q, ["zunanji elektron", "zunanja elektrona", "zunanje elektrone", "zunanjih elektronov"])}, zato mu jih manjka $8 - ${8 + q} = ${-q}$.\n$N(e^-) = ${n} \\cdot ${-q} = ${-q * n}$`,
      });
    },
    (r) => {
      const [ime, s, stanje] = r.pick(HALOGENI);
      const T = r.int(18, 25);
      return vpr(
        r,
        `V kakšnem agregatnem stanju je ${ime} ($\\mathrm{${s}_2}$) v prostoru s temperaturo $${T}\\ \\mathrm{^\\circ C}$ in običajnim tlakom?`,
        stanje,
        ["plin", "tekočina", "trdna snov"].filter((x) => x !== stanje).map((x) => [x, "Fluor in klor sta plina, brom je tekočina, jod trdna snov."]),
        "Navzdol po skupini halogenov vrelišče in tališče naraščata.",
        `Fluor in klor sta pri sobni temperaturi plina, brom je tekočina, jod trdna snov. Element ${ime} je torej ${stanje}.`,
      );
    },
  ],
  3: [
    (r) => {
      const [rod, w, s] = r.pick(DELEZI);
      const [a, b, c] = [r.int(4, 12), r.int(3, 9), r.pick([2.4, 2.5, 2.6, 2.8, 3])];
      const V = a * b * c;
      return st({
        text: `Učilnica je dolga $${a}\\ \\mathrm{m}$, široka $${b}\\ \\mathrm{m}$ in visoka $${tx(c)}\\ \\mathrm{m}$. Prostorninski delež ${rod} v zraku je približno $${w}\\ \\%$. Koliko kubičnih metrov ${rod} je v njej? Zaokroži na eno decimalko.`,
        value: (V * w) / 100,
        unit: "m³",
        decimals: 1,
        mistakes: [
          [V, `To je prostornina vsega zraka; ${rod} je le ${w} %.`],
          [V * (1 - w / 100), `To je prostornina vseh drugih plinov, ne ${rod}.`],
          [(a * b * w) / 100, "Upoštevaj tudi višino prostora."],
        ],
        hint: "Najprej izračunaj prostornino učilnice, nato jo pomnoži z deležem.",
        given: [dat("a", a, "m"), dat("b", b, "m"), dat("c", tx(c), "m"), `\\varphi = ${w}\\ \\%`],
        find: [`V(${s})`],
        formula: ["V = a \\cdot b \\cdot c", `V(${s}) = \\varphi \\cdot V`],
        solution: `$V = ${a} \\cdot ${b} \\cdot ${tx(c)}\\ \\mathrm{m^3} = ${qty(tx(Math.round(V * 100) / 100), "m³")}$\n$V(${s}) = ${tx(w / 100)} \\cdot ${qty(tx(Math.round(V * 100) / 100), "m³")} ${rez((V * w) / 100, 1, "m³")}$`,
      });
    },
    (r) => {
      const idx = r.shuffle([0, 1, 2, 3]).slice(0, 3).sort((a, b) => a - b);
      const naj = r.next() < 0.5;
      const ok = HALOGENI[naj ? idx[0] : idx.at(-1)][0];
      return vpr(
        r,
        `Primerjamo halogene ${r.shuffle(idx.map((i) => HALOGENI[i][0])).join(", ")}. Kateri je ${naj ? "najbolj" : "najmanj"} reaktiven?`,
        ok,
        idx.map((i) => HALOGENI[i][0]).filter((x) => x !== ok).map((x) => [x, `Reaktivnost halogenov navzdol po skupini pada; od naštetih je ${naj ? "najvišje" : "najnižje"} v skupini ${ok}.`]),
        "Halogeni sprejmejo elektron. Navzdol po skupini je zunanja lupina vse dlje od jedra, zato je privlak manjši.",
        `Vrstni red navzdol po skupini: ${idx.map((i) => HALOGENI[i][0]).join(", ")}. Reaktivnost pada, zato je ${naj ? "najbolj" : "najmanj"} reaktiven ${ok}.`,
      );
    },
    (r) => {
      const n = r.int(3, 49) * 2;
      const [ime, s] = r.pick(HALOGENI);
      const [k, q] = r.pick([["Na", 1], ["K", 1], ["Mg", 2], ["Ca", 2]]);
      const mol = (n * q) / 2;
      return st({
        text: `$${n}$ ${kol(n, ["atom", "atoma", "atomi", "atomov"])} ${el(k).rod} popolnoma ${kol(n, ["zreagira", "zreagirata", "zreagirajo", "zreagira"])} ${/^[fk]/.test(ime) ? "s" : "z"} ${ime}om v spojino ${ff(`${k}${s}${q === 2 ? "2" : ""}`)}. Koliko dvoatomnih molekul $\\mathrm{${s}_2}$ se porabi?`,
        value: mol,
        mistakes: [
          [n * q, "To je število atomov halogena; v vsaki molekuli sta dva."],
          [q === 1 ? n : n / 2, q === 1 ? "V molekuli halogena sta dva atoma, zato zadošča polovica molekul." : "Na vsak atom te kovine prideta dva atoma halogena."],
        ],
        hint: "Najprej iz formule določi število atomov halogena, nato upoštevaj, da sta v molekuli dva.",
        given: [`N(\\mathrm{${k}}) = ${n}`],
        find: [`N(\\mathrm{${s}_2})`],
        formula: `N(\\mathrm{${s}_2}) = \\dfrac{${q === 1 ? "" : `${q} \\cdot `}N(\\mathrm{${k}})}{2}`,
        solution: `Potrebnih atomov halogena: $${q} \\cdot ${n} = ${n * q}$\n$N(\\mathrm{${s}_2}) = \\dfrac{${n * q}}{2} = ${mol}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ nevtralizacija
const NV_T = [
  "pri nevtralizaciji nastaneta sol in voda",
  "pri nevtralizaciji se sprošča toplota",
  "natrijev klorid nastane iz klorovodikove kisline in natrijevega hidroksida",
  "vodikov ion iz kisline se združi s hidroksidnim ionom iz baze v vodo",
  "sol je ionska spojina iz kationa baze in aniona kisline",
  "ob točno ujemajočih se količinah močne kisline in močne baze je pH raztopine 7",
];
const NV_F = [
  ["pri nevtralizaciji nastaneta sol in vodik", "Nastaneta sol in voda; vodik nastaja pri reakciji kisline s kovino."],
  ["nevtralizacija porablja toploto, zato se raztopina ohladi", "Nevtralizacija je eksotermna: raztopina se segreje."],
  ["vse soli so strupene", "Soli so različne; natrijev klorid je kuhinjska sol."],
  ["kation soli pride iz kisline", "Kation soli pride iz baze, anion pa iz kisline."],
  ["pri nevtralizaciji nastane močnejša kislina", "Kisline in baze se pri nevtralizaciji porabita, nastaneta sol in voda."],
  ["sol dušikove(V) kisline imenujemo klorid", "Sol dušikove(V) kisline je nitrat; kloridi so soli klorovodikove kisline."],
];
const SOL_KATION = [["natrijev", "natrijevega hidroksida", "NaOH", 1], ["kalijev", "kalijevega hidroksida", "KOH", 1], ["litijev", "litijevega hidroksida", "LiOH", 1], ["kalcijev", "kalcijevega hidroksida", "Ca(OH)2", 2], ["magnezijev", "magnezijevega hidroksida", "Mg(OH)2", 2]];
const SOL_ANION = [["klorid", "klorovodikove kisline", "HCl", 1], ["nitrat", "dušikove(V) kisline", "HNO3", 1], ["sulfat", "žveplove(VI) kisline", "H2SO4", 2]];
// Masna razmerja pri nevtralizaciji: kislina, baza, masi (g) po urejeni enačbi
const NV_MASE = [["klorovodikove kisline", "natrijevega hidroksida", "HCl + NaOH \\rightarrow NaCl + H_2O", 36.5, 40], ["klorovodikove kisline", "kalijevega hidroksida", "HCl + KOH \\rightarrow KCl + H_2O", 36.5, 56], ["dušikove(V) kisline", "natrijevega hidroksida", "HNO_3 + NaOH \\rightarrow NaNO_3 + H_2O", 63, 40], ["dušikove(V) kisline", "kalijevega hidroksida", "HNO_3 + KOH \\rightarrow KNO_3 + H_2O", 63, 56], ["žveplove(VI) kisline", "natrijevega hidroksida", "H_2SO_4 + 2\\,NaOH \\rightarrow Na_2SO_4 + 2\\,H_2O", 98, 80], ["žveplove(VI) kisline", "kalcijevega hidroksida", "H_2SO_4 + Ca(OH)_2 \\rightarrow CaSO_4 + 2\\,H_2O", 98, 74]];
const NEVTRALIZACIJA = {
  1: [
    (r) => trditve(r, "o nevtralizaciji", NV_T, NV_F, "Kislina in baza dasta sol in vodo, pri tem se sprosti toplota."),
    (r) => {
      const [k, kRod] = r.pick(SOL_KATION);
      const [a, aRod] = r.pick(SOL_ANION);
      const k2 = r.pick(SOL_KATION.filter((x) => x[0] !== k));
      const a2 = r.pick(SOL_ANION.filter((x) => x[0] !== a));
      const par = (x, y) => `iz ${x} in ${y}`;
      return vpr(
        r,
        `Iz katere kisline in katere baze pri nevtralizaciji nastane ${k} ${a}?`,
        par(aRod, kRod),
        [
          [par(a2[1], kRod), `Iz te kisline nastane ${k} ${a2[0]}.`],
          [par(aRod, k2[1]), `Iz te baze nastane ${k2[0]} ${a}.`],
          [par(a2[1], k2[1]), `Iz teh snovi nastane ${k2[0]} ${a2[0]}.`],
        ],
        "Prvi del imena soli pove kovino iz baze, drugi del ostanek kisline: klorid, nitrat, sulfat.",
        `${k[0].toUpperCase()}${k.slice(1)} ${a} nastane ${par(aRod, kRod)}: kation prispeva baza, anion kislina.`,
      );
    },
  ],
  2: [
    (r) => {
      const [, bRod, bF, b] = r.pick(SOL_KATION);
      const [, aRod, aF, a] = r.pick([...SOL_ANION, SOL_ANION[2]]);
      const m = r.int(1, 15);
      const nA = a === b ? m + 1 : m * b;
      const nB = (nA * a) / b;
      return st({
        text: `Koliko formulskih enot ${bRod} ${ff(bF)} popolnoma nevtralizira $${nA}$ ${kol(nA, ["molekulo", "molekuli", "molekule", "molekul"])} ${aRod} ${ff(aF)}?`,
        value: nB,
        mistakes: [
          [a !== b ? nA : NaN, "Primerjaj število vodikovih ionov iz kisline s številom hidroksidnih ionov iz baze."],
          [a !== b ? (nA * b) / a : 2 * nA, a !== b ? "Razmerje si obrnil." : "Kislina in baza tu reagirata v razmerju 1 : 1."],
        ],
        hint: "Število ionov H⁺ iz kisline mora biti enako številu ionov OH⁻ iz baze.",
        given: [`N(${f(aF)}) = ${nA}`],
        find: [`N(${f(bF)})`],
        formula: "N(\\mathrm{H^+}) = N(\\mathrm{OH^-})",
        solution: `$N(\\mathrm{H^+}) = ${a} \\cdot ${nA} = ${a * nA}$\n$N(${f(bF)}) = ${b === 1 ? "" : `\\dfrac{${a * nA}}{${b}} = `}${nB}$`,
      });
    },
    (r) => {
      const V1 = r.pick([10, 20, 25, 40, 50]);
      const V2 = r.int(6, 60);
      const k = r.pick([2, 3, 4, 5]);
      const [kis] = r.pick([["klorovodikove kisline"], ["dušikove(V) kisline"], ["žveplove(VI) kisline"]]);
      return st({
        text: `Za nevtralizacijo $${V1}\\ \\mathrm{mL}$ raztopine ${kis} porabimo $${V2}\\ \\mathrm{mL}$ raztopine natrijevega hidroksida. Koliko mililitrov iste raztopine natrijevega hidroksida porabimo za $${V1 * k}\\ \\mathrm{mL}$ iste kisline?`,
        value: V2 * k,
        unit: "mL",
        mistakes: [
          [V2, "Kisline je več, zato je potrebne tudi več baze."],
          [V2 + V1 * k - V1, "Količini sta premo sorazmerni: množiš z istim faktorjem, ne prištevaš razlike."],
          [V2 / k, "Kisline je več, zato bazo množiš, ne deliš."],
        ],
        hint: "Porabljena količina baze je premo sorazmerna s količino iste kisline.",
        given: [dat("V_1", V1, "mL"), dat("V_b", V2, "mL"), dat("V_2", V1 * k, "mL")],
        find: ["V_b'"],
        formula: "V_b' = \\dfrac{V_2}{V_1} \\cdot V_b",
        solution: `$V_b' = \\dfrac{${qty(V1 * k, "mL")}}{${qty(V1, "mL")}} \\cdot ${qty(V2, "mL")} = ${k} \\cdot ${qty(V2, "mL")} = ${qty(V2 * k, "mL")}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [aRod, bRod, en, mA0, mB0] = r.pick(NV_MASE);
      const mA = r.int(2, 60);
      const v = (mA * mB0) / mA0;
      return st({
        text: `Pri nevtralizaciji po enačbi $\\mathrm{${en}}$ zreagira $${tx(mA0)}\\ \\mathrm{g}$ ${aRod} ${predlogSZ(mB0)} $${mB0}\\ \\mathrm{g}$ ${bRod}. Koliko gramov ${bRod} potrebujemo za $${mA}\\ \\mathrm{g}$ te kisline? Zaokroži na eno decimalko.`,
        value: v,
        unit: "g",
        decimals: 1,
        mistakes: [
          [(mA * mA0) / mB0, "Razmerje si obrnil: maso baze deli z maso kisline iz enačbe."],
          [mB0 - mA0 + mA > 0 ? mB0 - mA0 + mA : NaN, "Masi sta sorazmerni; razlike med njima ne prištevamo."],
          [mA, "Kislina in baza ne reagirata v enakih masah."],
        ],
        hint: "Razmerje mas baze in kisline je vedno enako. Izračunaj ga iz podatkov ob enačbi.",
        given: [`m_1 = ${qty(tx(mA0), "g")}`, `m_2 = ${qty(mB0, "g")}`, `m_1' = ${qty(mA, "g")}`],
        find: ["m_2'"],
        formula: "m_2' = \\dfrac{m_2}{m_1} \\cdot m_1'",
        solution: `$m_2' = \\dfrac{${qty(mB0, "g")}}{${qty(tx(mA0), "g")}} \\cdot ${qty(mA, "g")} ${rez(v, 1, "g")}$`,
      });
    },
    (r) => {
      const [aRod, bRod, en, mA0, mB0] = r.pick(NV_MASE);
      const voda = en.includes("2\\,H_2O") ? 36 : 18;
      const k = r.int(2, 20) / 10;
      const [a, b, w] = [mA0 * k, mB0 * k, voda * k].map((x) => Math.round(x * 100) / 100);
      return st({
        text: `Pri reakciji $\\mathrm{${en}}$ popolnoma zreagira $${tx(a)}\\ \\mathrm{g}$ ${aRod} ${predlogSZ(b)} $${tx(b)}\\ \\mathrm{g}$ ${bRod}. Nastane $${tx(w)}\\ \\mathrm{g}$ vode. Koliko gramov soli nastane?`,
        value: Math.round((a + b - w) * 100) / 100,
        unit: "g",
        mistakes: [
          [a + b, "Poleg soli nastane tudi voda; njeno maso odštej."],
          [a + b + w, "Voda je produkt, zato njeno maso od reaktantov odšteješ."],
          [Math.abs(a - w), "Upoštevaj maso obeh reaktantov."],
        ],
        hint: "Masa reaktantov je enaka masi produktov (soli in vode).",
        given: [`m_1 = ${qty(tx(a), "g")}`, `m_2 = ${qty(tx(b), "g")}`, `m_v = ${qty(tx(w), "g")}`],
        find: ["m_s"],
        formula: "m_s = m_1 + m_2 - m_v",
        solution: `$m_s = ${qty(tx(a), "g")} + ${qty(tx(b), "g")} - ${qty(tx(w), "g")} = ${qty(tx(Math.round((a + b - w) * 100) / 100), "g")}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ ionska vez
const IV_T = [
  "ionska vez je privlak med pozitivnimi in negativnimi ioni",
  "ionska spojina navadno nastane med kovino in nekovino",
  "vsota nabojev ionov v formuli ionske spojine je nič",
  "ionske spojine imajo visoko tališče",
  "kation je pozitiven ion",
  "raztopljena ali staljena ionska spojina prevaja električni tok",
];
const IV_F = [
  ["ionska vez je skupni elektronski par", "Skupni elektronski par je kovalentna vez; ionska vez je privlak med ioni."],
  ["trdna kuhinjska sol dobro prevaja električni tok", "V trdni snovi ioni niso gibljivi; tok prevaja šele raztopljena ali staljena."],
  ["natrijev klorid je zgrajen iz molekul NaCl", "Kristal je zgrajen iz ionov v mreži, molekul v njem ni."],
  ["anion nastane, ko atom odda elektrone", "Anion je negativen: nastane, ko atom elektrone sprejme."],
  ["pri nastanku iona se spremeni število protonov", "Spremeni se le število elektronov, protonov ostane enako."],
  ["kovine pri nastanku ionske vezi sprejmejo elektrone", "Kovine elektrone oddajo, sprejmejo jih nekovine."],
];
const KATIONI = [["Li", 1], ["Na", 1], ["K", 1], ["Mg", 2], ["Ca", 2], ["Al", 3]];
const ANIONI = [["F", -1], ["Cl", -1], ["O", -2], ["S", -2]];
// AlCl3 in Al2S3 nista izrazito ionski spojini, zato je aluminij samo s fluorom in kisikom.
const ionskiPar = (k, a) => [k, k[0] === "Al" ? ANIONI.find((x) => x[1] === a[1]) : a];
const deliteljD = (a, b) => (b ? deliteljD(b, a % b) : a);
const spojina = (k, a) => {
  const g = deliteljD(k[1], -a[1]);
  const [nk, na] = [-a[1] / g, k[1] / g];
  return { nk, na, form: `${k[0]}${nk > 1 ? nk : ""}${a[0]}${na > 1 ? na : ""}` };
};
const IONSKA = {
  1: [
    (r) => trditve(r, "o ionski vezi", IV_T, IV_F, "Kovine elektrone oddajo, nekovine jih sprejmejo; nasprotno nabiti ioni se privlačijo."),
    (r) => {
      const [s, q0] = r.pick(IONI);
      const e = el(s);
      const q = r.next() < 0.2 ? 0 : q0;
      const vrsta = q > 0 ? "kation" : q < 0 ? "anion" : "nevtralen atom";
      const zakaj = { kation: "Kation ima več protonov kot elektronov.", anion: "Anion ima več elektronov kot protonov.", "nevtralen atom": "Nevtralen atom ima enako število protonov in elektronov." };
      return vpr(
        r,
        `Delec z enim samim jedrom ima ${protone(e.Z)} in ${elektrone(e.Z - q)}. Kaj je ta delec?`,
        vrsta,
        [...Object.keys(zakaj).filter((k) => k !== vrsta).map((k) => [k, zakaj[k]]), ["molekula", "Molekula ima vsaj dve jedri, ta delec pa eno samo."]],
        "Primerjaj število protonov in elektronov.",
        `$${e.Z} - ${e.Z - q} = ${naboj(q)}$. ${zakaj[vrsta]} Delec je ${vrsta}.`,
      );
    },
  ],
  2: [
    (r) => {
      const [k, a] = ionskiPar(r.pick(KATIONI), r.pick(ANIONI));
      const { nk, na, form } = spojina(k, a);
      const zapis = (x, y) => `${k[0]}${x > 1 ? x : ""}${a[0]}${y > 1 ? y : ""}`;
      const wrong = [[na, nk], [1, 1], [nk + 1, na], [nk, na + 1], [2, 2]].map(([x, y]) => [x, y]).filter(([x, y]) => x !== nk || y !== na);
      const razlicne = [...new Map(wrong.map(([x, y]) => [zapis(x, y), [x, y]])).entries()].slice(0, 3);
      return vpr(
        r,
        `Katera je pravilna formula ionske spojine iz ionov $${ion(k[0], k[1])}$ in $${ion(a[0], a[1])}$?`,
        ff(form),
        razlicne.map(([z, [x, y]]) => [ff(z), x * k[1] + y * a[1] === 0 ? "Naboj je sicer uravnotežen, vendar indeksa okrajšamo na najmanjši celi števili." : `Vsota nabojev bi bila ${naboj(x * k[1] + y * a[1]).replace("-", "−")}, mora pa biti 0.`]),
        "Vsota nabojev v formuli mora biti 0. Uporabi najmanjša cela števila ionov.",
        `$${nk} \\cdot (${naboj(k[1])}) + ${na} \\cdot (${naboj(a[1])}) = 0$, zato je formula ${ff(form)}.`,
      );
    },
    (r) => {
      const [k, a] = ionskiPar(...r.pick(KATIONI.flatMap((x) => ANIONI.map((y) => [x, y])).filter(([x, y]) => x[1] !== -y[1])));
      const { nk, na, form } = spojina(k, a);
      const m = r.int(5, 25);
      const isciAnion = r.next() < 0.5;
      const [dano, isk, nd, ni] = isciAnion ? [k, a, nk, na] : [a, k, na, nk];
      return st({
        text: `V drobnem kristalu spojine ${ff(form)} ${kol(nd * m, ["je", "sta", "so", "je"])} $${nd * m}$ ${kol(nd * m, ["ion", "iona", "ioni", "ionov"])} $${ion(dano[0], dano[1])}$. Koliko ionov $${ion(isk[0], isk[1])}$ je v njem?`,
        value: ni * m,
        mistakes: [
          [nd * m, "Razmerje ionov preberi iz indeksov v formuli; tu ni 1 : 1."],
          [(nd * nd * m) / ni, "Razmerje si obrnil."],
          [(nd + ni) * m, "To je število vseh ionov skupaj."],
        ],
        hint: "Indeksa v formuli povesta razmerje med številom kationov in anionov.",
        given: [`N(${ion(dano[0], dano[1])}) = ${nd * m}`],
        find: [`N(${ion(isk[0], isk[1])})`],
        formula: `N(${ion(isk[0], isk[1])}) = ${ulomek(ni, nd)} \\cdot N(${ion(dano[0], dano[1])})`,
        solution: `$N(${ion(isk[0], isk[1])}) = ${ulomek(ni, nd)} \\cdot ${nd * m} = ${ni * m}$`,
      });
    },
  ],
  3: [
    (r) => {
      const a = r.pick(ANIONI);
      const q = r.int(a[1] === -1 ? 2 : 1, 3); // 1 : 1 z nabojem 1 bi bilo za to raven prelahko
      const { nk, na } = spojina(["X", q], a);
      const form = `X${nk > 1 ? nk : ""}${a[0]}${na > 1 ? na : ""}`;
      const kovina = r.next() < 0.5;
      const oznaka = r.pick(["X", "M", "E", "R"]);
      const f2 = f(form).replace("{X", `{${oznaka}`);
      const uvod = `Kovina $\\mathrm{${oznaka}}$ tvori ionsko spojino $${f2}$, v kateri je ion $${ion(a[0], a[1])}$.`;
      const namig = "Vsota vseh nabojev v formuli je 0. Izračunaj skupni negativni naboj in ga razdeli med atome kovine.";
      const racun = `$${nk === 1 ? "" : `${nk} \\cdot `}q = ${na === 1 ? "" : `${na} \\cdot `}${-a[1]}${na === 1 ? "" : ` = ${-a[1] * na}`}$`;
      if (!kovina) {
        const vsota = (x) => naboj(nk * x + na * a[1]).replace("-", "−");
        return vpr(
          r,
          `${uvod} Kolikšen je naboj iona kovine $\\mathrm{${oznaka}}$?`,
          nabojOzn(q),
          [[nabojOzn(-q), "Kovine tvorijo pozitivne ione."], ...[1, 2, 3, 4].filter((x) => x !== q).map((x) => [nabojOzn(x), `Vsota nabojev v formuli bi bila ${vsota(x)}, mora pa biti 0.`]).slice(0, 2)],
          namig,
          `${racun}\n$q = +${q}$, zato je naboj iona ${nabojOzn(q)}.`,
        );
      }
      return st({
        text: `${uvod} Koliko elektronov odda vsak atom kovine $\\mathrm{${oznaka}}$?`,
        value: q,
        mistakes: [
          [-a[1] !== q ? -a[1] : NaN, "To je velikost naboja aniona; upoštevaj še indeksa v formuli."],
          [nk !== q ? nk : NaN, "To je indeks kovine; naboj dobiš iz vsote nabojev 0."],
        ],
        hint: namig,
        formula: `${nk === 1 ? "" : `${nk} \\cdot `}q + ${na === 1 ? "" : `${na} \\cdot `}(${a[1]}) = 0`,
        solution: `${racun}\n$q = ${q}$, vsak atom odda $${q}$ ${kol(q, ["elektron", "elektrona", "elektrone", "elektronov"])}.`,
      });
    },
    (r) => {
      const [k, a] = ionskiPar(r.pick(KATIONI), r.pick(ANIONI));
      const { nk, na, form } = spojina(k, a);
      const n = r.int(5, 30);
      return st({
        text: `Koliko elektronov skupaj preide z atomov ${el(k[0]).rod} na atome ${el(a[0]).rod}, ko nastane $${n}$ formulskih enot ${ff(form)}?`,
        value: n * nk * k[1],
        mistakes: [
          [nk * k[1] !== 1 ? n : NaN, "Pri nastanku ene formulske enote preide več kot en elektron."],
          [nk > 1 ? n * k[1] : NaN, "V formuli je več atomov kovine; upoštevaj indeks."],
          [2 * n * nk * k[1], "Oddani in sprejeti elektroni so isti, zato jih ne štejemo dvakrat."],
        ],
        hint: "Izračunaj, koliko elektronov odda kovina v eni formulski enoti, in pomnoži s številom enot.",
        given: [`N(\\text{enote}) = ${n}`],
        find: ["N(e^-)"],
        formula: `N(e^-) = N(\\text{enote}) \\cdot ${nk} \\cdot ${k[1]}`,
        solution: `V eni enoti ${ff(form)} ${nk === 1 ? "je $1$ atom" : nk === 2 ? "sta $2$ atoma" : `so $${nk}$ atomi`} ${el(k[0]).rod}, vsak odda $${k[1]}$ ${kol(k[1], ["elektron", "elektrona", "elektrone", "elektronov"])}.\n$N(e^-) = ${n} \\cdot ${nk} \\cdot ${k[1]} = ${n * nk * k[1]}$`,
      });
    },
  ],
};

// ------------------------------------------------------------ kovalentna vez
const KV_T = [
  "kovalentna vez je skupni elektronski par",
  "kovalentna vez navadno nastane med nekovinami",
  "v molekuli dušika je trojna vez",
  "atom ogljika navadno tvori štiri kovalentne vezi",
  "v molekuli vode sta dve enojni vezi",
  "snovi iz majhnih molekul imajo pogosto nizko vrelišče",
];
const KV_F = [
  ["kovalentna vez nastane, ko kovina odda elektron nekovini", "Tako nastane ionska vez; pri kovalentni vezi si atoma elektrone delita."],
  ["v molekuli kisika je enojna vez", "V molekuli kisika je dvojna vez, ker vsak atom potrebuje še dva elektrona."],
  ["vodik lahko tvori štiri kovalentne vezi", "Vodik ima en elektron in tvori eno vez."],
  ["dvojna vez pomeni dva skupna elektrona", "Dvojna vez sta dva skupna elektronska para, to so štirje elektroni."],
  ["natrijev klorid je zgrajen iz molekul s kovalentno vezjo", "Natrijev klorid je ionska spojina iz ionov."],
  ["nevezni elektronski par povezuje dva atoma", "Nevezni par pripada samo enemu atomu; atoma povezuje vezni par."],
];
// [formula, rodilnik, vezni pari, nevezni pari]
const MOLEKULE = [
  ["H2", "vodika", 1, 0], ["N2", "dušika", 3, 2], ["O2", "kisika", 2, 4], ["Cl2", "klora", 1, 6], ["F2", "fluora", 1, 6],
  ["HCl", "vodikovega klorida", 1, 3], ["HF", "vodikovega fluorida", 1, 3], ["H2O", "vode", 2, 2], ["H2S", "vodikovega sulfida", 2, 2],
  ["NH3", "amonijaka", 3, 1], ["PH3", "fosfina", 3, 1], ["CH4", "metana", 4, 0], ["CCl4", "tetraklorometana", 4, 12], ["CO2", "ogljikovega dioksida", 4, 4],
];
const VEZ_NEK = [["C", 4], ["N", 3], ["P", 3], ["O", 2], ["S", 2], ["F", 1], ["Cl", 1]];
const KOVALENTNA = {
  1: [
    (r) => trditve(r, "o kovalentni vezi", KV_T, KV_F, "Pri kovalentni vezi si atoma nekovin delita elektronske pare."),
    (r) => {
      const [K, N] = [["natrij", "magnezij", "kalij", "kalcij", "litij"], ["kisik", "klor", "žveplo", "fluor", "brom"]];
      const kov = r.next() < 0.5;
      const [a, b] = r.shuffle(N).slice(0, 2);
      const ok = kov ? `${a} in ${b}` : `${r.pick(K)} in ${a}`;
      const nek = N.filter((x) => x !== a && x !== b);
      const m = r.shuffle(K);
      const wrong = kov
        ? [
            [`${m[0]} in ${nek[0]}`, "To sta kovina in nekovina, zato nastane ionska vez."],
            [`${m[1]} in ${nek[1]}`, "To sta kovina in nekovina, zato nastane ionska vez."],
            [`${m[2]} in ${nek[2]}`, "To sta kovina in nekovina, zato nastane ionska vez."],
          ]
        : [
            [`${b} in vodik`, "To sta nekovini, zato nastane kovalentna vez."],
            [`${nek[0]} in ogljik`, "To sta nekovini, zato nastane kovalentna vez."],
            [`${nek[1]} in vodik`, "To sta nekovini, zato nastane kovalentna vez."],
          ];
      return vpr(
        r,
        `Med pari ${r.shuffle([ok, ...wrong.map((w) => w[0])]).join("; ")} poišči par elementov, ki se poveže s ${kov ? "kovalentno" : "ionsko"} vezjo.`.replace("s ionsko", "z ionsko"),
        ok,
        wrong,
        "Nekovini se povežeta s kovalentno vezjo, kovina in nekovina z ionsko.",
        kov ? `${ok[0].toUpperCase()}${ok.slice(1)} sta nekovini, zato si delita elektronske pare (kovalentna vez).` : `${ok[0].toUpperCase()}${ok.slice(1)} sta kovina in nekovina, zato nastane ionska vez.`,
      );
    },
  ],
  2: [
    (r) => {
      const [g, rod, vez] = r.pick(MOLEKULE);
      const n = r.int(2, 20);
      return st({
        text: `Koliko veznih (skupnih) elektronskih parov je ${vMolekulah(n)} ${rod} ${ff(g)}?`,
        value: n * vez,
        mistakes: [
          [vez, "To velja za eno molekulo; pomnoži s številom molekul."],
          [2 * n * vez, "To je število elektronov v vezeh; v vsakem paru sta dva."],
          [n, vez > 1 ? "V eni molekuli je več veznih parov." : ""],
        ],
        hint: "Nariši Lewisovo formulo ene molekule, preštej vezne pare in pomnoži s številom molekul.",
        given: [`N = ${n}`],
        find: ["N(\\text{vezni pari})"],
        formula: "N(\\text{vezni pari}) = N \\cdot N_1",
        solution: `V eni molekuli ${ff(g)} ${vez === 1 ? "je $1$ vezni par" : vez === 2 ? "sta $2$ vezna para" : `so $${vez}$ vezni pari`}.\n$N(\\text{vezni pari}) = ${n} \\cdot ${vez} = ${n * vez}$`,
      });
    },
    (r) => {
      const [s, v] = r.pick(VEZ_NEK);
      const e = el(s);
      const n = r.int(2, 15);
      return st({
        text: `Atom ${e.rod} je v ${e.sk}. skupini. Koliko atomov vodika se veže na $${n}$ ${kol(n, ["atom", "atoma", "atome", "atomov"])} ${e.rod}, če se vsak atom ${e.rod} veže samo z vodikom in z enojnimi vezmi doseže osem zunanjih elektronov?`,
        value: n * v,
        mistakes: [
          [n * (8 - v), "To je število zunanjih elektronov, ki jih atomi že imajo; vezi je toliko, kolikor elektronov manjka do osem."],
          [v, "To velja za en atom; pomnoži s številom atomov."],
          [v > 1 ? n : NaN, "Vsak atom tvori več kot eno vez."],
        ],
        hint: "Število vezi atoma $v$ je 8 minus število zunanjih elektronov $z$. Vsak vodik tvori eno vez.",
        given: [`N = ${n}`, `\\text{skupina} = ${e.sk}`],
        find: ["N(\\mathrm{H})"],
        formula: ["v = 8 - z", "N(\\mathrm{H}) = N \\cdot v"],
        solution: `$z = ${e.sk} - 10 = ${8 - v}$, $v = 8 - ${8 - v} = ${v}$\n$N(\\mathrm{H}) = ${n} \\cdot ${v} = ${n * v}$`,
      });
    },
  ],
  3: [
    (r) => {
      const [g, rod, vez, nev] = r.pick(MOLEKULE.filter((m) => m[3] > 0));
      const n = r.int(2, 15);
      return st({
        text: `Koliko neveznih (prostih) elektronskih parov je skupaj ${vMolekulah(n)} ${rod} ${ff(g)}?`,
        value: n * nev,
        mistakes: [
          [n * vez, "To so vezni pari; nevezni pripadajo samo enemu atomu."],
          [2 * n * nev, "To je število elektronov; v vsakem paru sta dva."],
          [nev, "To velja za eno molekulo; pomnoži s številom molekul."],
        ],
        hint: "Nariši Lewisovo formulo. Vsak atom razen vodika ima skupaj štiri pare (vezne in nevezne).",
        given: [`N = ${n}`],
        find: ["N(\\text{nevezni pari})"],
        formula: "N(\\text{nevezni pari}) = N \\cdot N_1",
        solution: `V eni molekuli ${ff(g)} je veznih parov $${vez}$, neveznih pa $${nev}$.\n$N(\\text{nevezni pari}) = ${n} \\cdot ${nev} = ${n * nev}$`,
      });
    },
    (r) => {
      const [g, rod, vez, nev] = r.pick(MOLEKULE);
      const n = r.int(2, 12);
      return st({
        text: `Koliko zunanjih (valenčnih) elektronov imajo skupaj vsi atomi ${vMolekulah(n)} ${rod} ${ff(g)}?`,
        value: 2 * n * (vez + nev),
        mistakes: [
          [n * (vez + nev), "To je število elektronskih parov; v vsakem sta dva elektrona."],
          [2 * n * vez, "To so le elektroni v vezeh; prištej še nevezne."],
          [2 * (vez + nev), "To velja za eno molekulo; pomnoži s številom molekul."],
        ],
        hint: "Seštej zunanje elektrone vseh atomov ene molekule in pomnoži s številom molekul.",
        given: [`N = ${n}`],
        find: ["N(e^-)"],
        formula: "N(e^-) = N \\cdot N_1(e^-)",
        solution: `Atomi ene molekule ${ff(g)} imajo skupaj $${2 * (vez + nev)}$ ${kol(2 * (vez + nev), ["zunanji elektron", "zunanja elektrona", "zunanje elektrone", "zunanjih elektronov"])}.\n$N(e^-) = ${n} \\cdot ${2 * (vez + nev)} = ${2 * n * (vez + nev)}$`,
      });
    },
  ],
};

export const OBLIKE_KEM_SNOVI = [
  gen("kovine-druge", ["KEM-OS-8/kovine"], KOVINE),
  gen("nekovine-druge", ["KEM-OS-8/nekovine"], NEKOVINE),
  gen("nevtralizacija-druge", ["KEM-OS-8/nevtralizacija-in-soli"], NEVTRALIZACIJA),
  gen("ionska-vez-druge", ["KEM-OS-8/ionska-vez"], IONSKA),
  gen("kovalentna-vez-druge", ["KEM-OS-8/kovalentna-vez"], KOVALENTNA),
];
