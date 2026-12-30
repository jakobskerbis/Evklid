// AUDIT-318: samostalnik, pridevnik in glagol ob številu so v pravi obliki (1/101, 2/102, 3–4/103–104, 5+).
// Širši pregled: EVKLID_SEMENA=1000 node --test test/practice/audit-318-sklanjatev.test.js
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { nOf, verbOf, vsakih } from "../../server/practice/rng.js";
import { razlicice } from "../pomocniki/razlicice.mjs";
import { besedilaNaloge, napakeSklanjatve, oblikeIzKode } from "../pomocniki/sklanjatev.mjs";

const SEMENA = Number(process.env.EVKLID_SEMENA) || 60;
const OBLIKE = oblikeIzKode();
const prva = (g) => [g.topics[0], g.minYear ?? g.maxYear ?? null];
const napake = (g, level, seme, [tema, razred] = prva(g)) => besedilaNaloge(generateTask(tema, level, seme, "sl", razred, g.id)).flatMap((b) => napakeSklanjatve(b, OBLIKE)).map((x) => `${g.id}, raven ${level}, seme ${seme}: ${x}`);

// Po eno seme za vsak generator in raven z napačno obliko pred popravkom (id, raven, seme), tudi redke 101, 102, 104.
const POPRAVLJENI = `
  bio-dna 3 27; bio-piramida 3 3; bio-populacije 2 1; bio-populacije 3 1; deljivost 1 563; deljivost 3 8; dod-fiz-ss-gravitacija 3 528; dod-fiz-ss-krozenje 3 10; dod-fiz-ss-transformator 1 66
  dod-fiz-ss-valovna-optika 3 7; dod-fiz-ss-zvok-jakost 2 12; dod-kem-ss-4-organska-ponovitev 1 12; dod-kem-ss-4-organska-ponovitev 3 45; dod-kem-ss-4-prehodni-elementi 2 3
  dod-kem-ss-4-splosna-ponovitev 2 13; dod-kem-ss-4-splosna-ponovitev 3 10; dod-kem-ss-galvanski-cleni-in-elektroliza 2 1; dod-kem-ss-galvanski-cleni-in-elektroliza 3 2; dod-kem-ss-hitrost-reakcij 2 2
  dod-kem-ss-ogljikovi-hidrati-lipidi-beljakovine 1 31; dod-kem-ss-ogljikovodiki 1 42; dod-kem-ss-polimeri 3 6; dod-mat-os-aritmeticna-sredina 1 16; dod-mat-os-aritmeticna-sredina 3 4
  dod-mat-os-enacbe-besedilne 2 14; dod-mat-os-enacbe-besedilne 3 54; dod-mat-os-geometrijski-pojmi 3 3; dod-mat-os-kombinatorika 3 4; dod-mat-os-kot 3 3; dod-mat-os-krog-kroznica 3 3
  dod-mat-os-prikazi-podatkov 2 3; dod-mat-os-racunanje-s-koti 3 45; dod-mat-os-razmerje 1 51; dod-mat-os-razmerje 2 3; dod-mat-os-razmerje 3 14; dod-mat-os-tortni-prikaz 3 7
  dod-mat-os-ulomek-del-celote 1 4; dod-mat-os-ulomek-del-celote 2 3; dod-mat-os-ulomek-del-celote 3 7; dod-mat-os-ulomki-besedilne 1 2; dod-mat-os-ulomki-besedilne 2 648
  dod-mat-os-ulomki-besedilne 3 35; dod-mat-os-veckotniki 2 13; dod-mat-os-veckratniki-delitelji 3 22; dod-mat-os-velika-stevila 1 13; dod-mat-os-velika-stevila 2 65; dod-mat-os-vrste-stirikotnikov 3 13
  dod-mat-ss12-deljivost 2 34; dod-mat-ss12-kvadratna-funkcija 3 9; dod-mat-ss12-podatki 3 28; dod-mat-ss12-sistemi 3 93; dod-mat-ss34-aritmeticno-in-geometrijsko-zaporedje 2 1
  dod-mat-ss34-elipsa-hiperbola-parabola 3 408; dod-mat-ss34-kombinatorika 1 4; dod-mat-ss34-kombinatorika 2 4; dod-mat-ss34-kombinatorika 3 7; dod-mat-ss34-mesane-maturitetne-naloge 3 4
  dod-mat-ss34-obrestni-racun 1 1; dod-mat-ss34-obrestni-racun 2 1; dod-os-alkani-alkeni-alkini 2 13; dod-os-elektricni-tok-napetost 2 17; dod-os-formule-spojin 3 2; dod-os-ionska-vez 2 13
  dod-os-ionska-vez 3 14; dod-os-kovalentna-vez 1 3; dod-os-mascobe 3 9; dod-os-nafta-zemeljski-plin 1 4; dod-os-nafta-zemeljski-plin 2 3; dod-os-nafta-zemeljski-plin 3 17; dod-os-nebo-in-osoncje 1 4
  dod-os-polimeri 1 4; gim-kombinatorika-dop 1 2; gim-kombinatorika-dop 2 1; gim-kombinatorika-dop 3 16; koti-trikotnika-druge 2 2; kovalentna-vez-druge 3 37; mat-ss1-matura-dvojiski-sestav 1 5
  mat-ss1-matura-vsota-razlika-potenc 3 6; mat-ss3-matura-telesa 3 1; mat-ss4-matura-pogojna-verjetnost 2 76; nsd-nsv 2 13; odstotki 3 10; odstotki-druge 1 26; tek-bijekcije 3 13; tek-diofant-os 1 16
  tek-dirichlet-os 1 1; tek-dirichlet-os 3 4; tek-fermi 3 9; tek-fiz-elektrika-dom 2 26; tek-fiz-gravitacija 3 651; tek-grafi 1 1; tek-igre-vzigalice 3 3; tek-kem-organske-os 1 2
  tek-kem-redoks 2 133; tek-kongruence 2 2; tek-poti-liki 3 5; tek-prestevanje 1 4; tek-prestevanje 2 3; tek-prestevanje 3 1; tek-razporeditve 1 1; tek-razporeditve 2 9; tek-stevke 3 6; uni-kristal 1 1
  vrz-em-valovanje 2 19; vrz-indukcija 1 13; vrz-mnozice-diagrami 1 8; vrz-proznost 3 8; vrz-zvezde 3 44; zgradba-atoma 1 1; zgradba-atoma 2 7
  dod-fiz-ss-resonanca-pojmi 3 325; dod-kem-ss-3-lipidi 1 91; dod-mat-os-npz-stevila 2 82; dod-mat-os-npz-stevila 3 14; dod-mat-os-npz-stevila 3 64; dod-mat-os-velika-stevila 1 375
  dod-mat-os-velika-stevila 2 163; dod-mat-ss34-mesane-maturitetne-naloge 3 7; dod-os-beljakovine 2 113; dod-os-beljakovine 2 229; dod-os-elektricni-naboj 3 2; dod-os-nebo-in-osoncje 2 4
  dod-os-nebo-in-osoncje 2 21; dod-os-ogljikovi-hidrati 2 32; dod-os-ogljikovi-hidrati 3 4; tek-diofant-os 1 36; tek-diofant-os 1 113; tek-prestevanje 2 290; uni-razpad 1 56; uni-razpad 1 62; uni-razpad 1 100
  uni-razpad 3 1; vrz-osoncje 1 1
`;

test("AUDIT-318: ob številu je beseda v pravi obliki pri vseh slovenskih generatorjih", () => {
  const vse = [];
  for (const g of GENERATORS) if (!g.langs) for (const raz of razlicice(g)) for (const level of [1, 2, 3]) for (let seme = 1; seme <= SEMENA; seme++) vse.push(...napake(g, level, seme, raz));
  assert.deepEqual([...new Set(vse)], []);
});

test("AUDIT-318: primeri, ki so bili napačni pred popravkom", () => {
  const gen = new Map(GENERATORS.map((g) => [g.id, g]));
  const primeri = POPRAVLJENI.trim().split(/\s*[;\n]\s*/).map((x) => x.split(" "));
  assert.ok(primeri.length > 100);
  for (const [id, level, seme] of primeri) assert.deepEqual(napake(gen.get(id), Number(level), Number(seme)), []);
});

test("AUDIT-318: angleška besedila nimajo množine ob številu 1", () => {
  const vse = new Set();
  for (const g of GENERATORS) if (g.langs) for (const level of [1, 2, 3]) for (const seme of [...Array(SEMENA).keys(), 243]) { // 243: »1 d electrons« (exi-kem-coordination 2)
    const t = generateTask(g.topics[0], level, seme, "en", g.minYear ?? g.maxYear ?? null, g.id);
    const m = /(?<![\d.,:{}^−–-] ?)\b1 (?:heads|units|hours|copies|parts of|metres|seconds|minutes|days|years|balls|cards|coins|students|atoms|(?:d )?electrons|moles)\b/.exec([t.text, ...[].concat(t.solution || [])].join("\n"));
    if (m) vse.add(`${g.id}: ${m[0]}`);
  }
  assert.deepEqual([...vse], []);
});

test("AUDIT-318: preverjalnik loči napačne oblike od pravega rodilnika, mestnika in orodnika", () => {
  for (const s of ["Na srečanju se 4 prijateljev rokuje.", "Ana ima $3$ knjig.", "V posodi je 3 kroglice.", "Na polici so 2 knjigi.", "Vlak vozi 102 minut.", "Mineta 2 minut.", "Ima 5 kroglice.",
    "Kolač razreže na 4 enakih delov.", "Skupaj: $2 + 1 = 3$ knjig.", "Potrebujemo 3 neznankov.", "čez $4$ let",
    "aktivnost po $9$ uri?", "Mine $53{,}3$ dni.", "približno $13{,}8$ milijard let", "Posnetek si so ogledali vsi.", "V verigi je $2 - 1 = 1$ vezi.", "Manjka $35 - 33 = 2$ vodikov, torej ena vez.", "Do ščipa so $k = 1$ četrtina.",
    "Bi bilo $2 \\cdot 52 = 104$ noge."]) assert.equal(napakeSklanjatve(s, OBLIKE).length, 1, s);
  for (const s of ["Skupina 4 prijateljev gre v kino.", "Ena od $3$ knjig je rdeča.", "V posodi so 3 kroglice.", "Na polici sta 2 knjigi.", "Vlak vozi 104 minute.", "V $4$ urah prevozi 100 km.",
    "Pred $3$ leti je bil star 7 let.", "Kolač razreže na 4 enake dele.", "Na 4 različnih mestih stoji 5 knjig.", "Ima 101 knjigo.", "S 4 prijatelji igra karte.", "$x = 3$ rešitev enačbe", "Ana ima 21 knjig.",
    "aktivnost po $9$ urah", "Vadi po 2 uri na dan.", "S 5 nalogami konča.", "Mine $53{,}3$ dneva.", "Posnetek sta si ogledala dva.", "Pred približno 450 milijoni let.", "Čez 3 dni.", "Razlika je $3 - 1 = 2$ dela.", "2 vodikov atom"]) assert.deepEqual(napakeSklanjatve(s, OBLIKE), [], s);
});

test("AUDIT-318: nOf, verbOf in vsakih po zadnjih dveh števkah", () => {
  const minut = (n) => vsakih(n, "minuto", "minuti", "minute", "minut");
  assert.deepEqual([1, 2, 4, 5, 21, 101, 102, 104, 111].map(minut), ["vsako 1 minuto", "vsaki 2 minuti", "vsake 4 minute", "vsakih 5 minut", "vsakih 21 minut", "vsako 101 minuto", "vsaki 102 minuti", "vsake 104 minute", "vsakih 111 minut"]);
  assert.equal(`${verbOf(103, "je", "sta", "so")} ${nOf(103, "dijak", "dijaka", "dijaki", "dijakov")}`, "so 103 dijaki");
});
