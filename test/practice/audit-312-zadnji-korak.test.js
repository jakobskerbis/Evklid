// AUDIT-312: učenec, ki v kalkulator vtipka zadnji prikazani račun rešitve in ga zaokroži, kot zahteva naloga, mora dobiti
// sprejet odgovor. Preveri vse generatorje na vseh ravneh; izraz bere iz izpisane rešitve, sodi pa pravi checkAnswer.
// Širši pregled: EVKLID_SEMENA=1000 node --test test/practice/audit-312-zadnji-korak.test.js
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { dodatnaMesta, mestaIzpisa, mestaPot, mestaVerige, mestaZa, vRacun, zaokPot } from "../../server/practice/mesta.js";
import { roundHalfUp } from "../../server/practice/check.js";
import { razlicice } from "../pomocniki/razlicice.mjs";
import { vrednost, zadnjiKorak } from "../pomocniki/zadnji-korak.mjs";

const SEMENA = Number(process.env.EVKLID_SEMENA) || 30;
const gen = new Map(GENERATORS.map((g) => [g.id, g]));
const naloga = (g, level, seme, [tema, razred] = [g.topics[0], g.minYear ?? g.maxYear ?? null]) => generateTask(tema, level, seme, g.langs ? "en" : "sl", razred, g.id);

// Po eno seme za vsak generator in raven, kjer je zadnji korak pred popravkom dal nesprejet odgovor (id, raven, seme).
const POPRAVLJENI = `
  bio-populacije 3 32; dod-fiz-ss-coulomb 3 86; dod-fiz-ss-doppler 1 8; dod-fiz-ss-doppler 2 175; dod-fiz-ss-doppler 3 2; dod-fiz-ss-duseno-amplituda 2 110; dod-fiz-ss-duseno-amplituda 3 17
  dod-fiz-ss-fotoefekt 1 19; dod-fiz-ss-fotoefekt 2 2; dod-fiz-ss-gibalna-kolicina 3 45; dod-fiz-ss-gravitacija 1 61; dod-fiz-ss-gravitacija 3 100; dod-fiz-ss-indukcija 3 10
  dod-fiz-ss-jedrske-reakcije 2 17; dod-fiz-ss-krozenje 2 298; dod-fiz-ss-krozenje 3 1; dod-fiz-ss-lastna-frekvenca 2 39; dod-fiz-ss-lastna-frekvenca 3 22; dod-fiz-ss-lece 2 234
  dod-fiz-ss-lom-svetlobe 3 66; dod-fiz-ss-magnetna-sila 3 71; dod-fiz-ss-magnetno-polje 2 86; dod-fiz-ss-magnetno-polje 3 360; dod-fiz-ss-matura-mesane 2 92; dod-fiz-ss-matura-mesane 3 32
  dod-fiz-ss-meritve-graf 2 102; dod-fiz-ss-meritve-napake 1 93; dod-fiz-ss-meritve-napake 2 86; dod-fiz-ss-meritve-napake 3 52; dod-fiz-ss-merske-napake 1 26; dod-fiz-ss-nihanje 1 4
  dod-fiz-ss-nihanje 2 41; dod-fiz-ss-nihanje 3 163; dod-fiz-ss-polje-prevodniki 3 2; dod-fiz-ss-razpolovni-cas 2 274; dod-fiz-ss-razpolovni-cas 3 15; dod-fiz-ss-raztezanje 3 60
  dod-fiz-ss-reakcijska-energija 3 15; dod-fiz-ss-reaktor 1 98; dod-fiz-ss-resonanca-pojmi 3 98; dod-fiz-ss-sestavljanje-hitrosti 2 4; dod-fiz-ss-sestavljanje-hitrosti 3 118; dod-fiz-ss-sile 1 85
  dod-fiz-ss-sile 2 236; dod-fiz-ss-sile 3 5; dod-fiz-ss-stojece-struna 1 49; dod-fiz-ss-stojece-struna 2 2; dod-fiz-ss-stojece-struna 3 1; dod-fiz-ss-stojece-vozli 2 1; dod-fiz-ss-stojece-vozli 3 33
  dod-fiz-ss-toplotni-stroji 3 151; dod-fiz-ss-trenje 1 68; dod-fiz-ss-trenje 2 3; dod-fiz-ss-trenje 3 25; dod-fiz-ss-valovanje 2 52; dod-fiz-ss-valovna-optika 1 234; dod-fiz-ss-valovna-optika 3 195
  dod-fiz-ss-vodoravni-met 2 2; dod-fiz-ss-vodoravni-met 3 21; dod-fiz-ss-zvok-jakost 3 5; dod-kem-ss-1-topnost-raztopin 3 261; dod-kem-ss-2-elektroliti-ionske-reakcije 3 35; dod-kem-ss-3-lipidi 3 180
  dod-kem-ss-4-anorganske-industrija 2 89; dod-kem-ss-4-anorganske-industrija 3 1; dod-kem-ss-4-kemijsko-racunanje 3 25; dod-kem-ss-4-organska-ponovitev 2 28; dod-kem-ss-4-organska-ponovitev 3 93
  dod-kem-ss-4-prehodni-elementi 3 26; dod-kem-ss-4-splosna-ponovitev 2 627; dod-kem-ss-4-splosna-ponovitev 3 86; dod-kem-ss-energija-pri-reakcijah 2 16; dod-kem-ss-energija-pri-reakcijah 3 179
  dod-kem-ss-galvanski-cleni-in-elektroliza 3 4; dod-kem-ss-halogenoalkani-in-alkoholi 2 252; dod-kem-ss-halogenoalkani-in-alkoholi 3 33; dod-kem-ss-karboksilne-kisline-in-derivati 2 53
  dod-kem-ss-karboksilne-kisline-in-derivati 3 26; dod-kem-ss-karbonilne-spojine 3 7; dod-kem-ss-kemijsko-ravnotezje 3 548; dod-kem-ss-kisline-in-baze 3 264
  dod-kem-ss-ogljikovi-hidrati-lipidi-beljakovine 2 329; dod-kem-ss-ogljikovi-hidrati-lipidi-beljakovine 3 251; dod-kem-ss-ogljikovodiki 3 49; dod-kem-ss-organske-reakcije 2 6
  dod-kem-ss-organske-reakcije 3 6; dod-kem-ss-plini 2 80; dod-kem-ss-plini 3 24; dod-kem-ss-titracija 3 61; dod-mat-ss12-kotne-funkcije 3 11; dod-mat-ss12-logaritem 3 499
  dod-mat-ss12-stirikotniki 3 19; dod-mat-ss34-geometrijska-vrsta 3 102; dod-mat-ss34-mesane-maturitetne-naloge 3 98; dod-mat-ss34-obrestni-racun 2 4; dod-mat-ss34-sinusni-in-kosinusni-izrek 1 215
  dod-mat-ss34-sinusni-in-kosinusni-izrek 3 49; dod-os-karboksilne-kisline-estri 3 132; dod-os-nafta-zemeljski-plin 3 44; ex-probability 3 28; exf-energy 3 16; exf-modern 2 64; exf-modern 3 10
  exf-optics 2 228; exf-shm 1 56; exf-shm 2 18; exf-shm 3 155; exg-fiz-density-pressure 3 4; exg-fiz-elasticity 3 7; exg-fiz-wave-optics 3 117; exg-kem-environmental 2 71; exg-kem-polymers 3 2
  exg-mat-correlation 2 75; exg-mat-correlation 3 458; exi-fiz-alternating-current 1 7; exi-fiz-machines 3 23; exi-fiz-moments 2 1; exi-kem-colligative 2 42; exi-kem-colligative 3 532
  exi-kem-identification 3 136; exk-electro 2 10; exk-gases 3 111; exk-kinetics 2 184; exk-kinetics 3 1; exk-mole 3 47; exk-ph 3 8; exk-solutions 1 7; exk-stoich 2 30; exk-stoich 3 11
  gim-eksponentne-enacbe-dop 1 1; gim-energija-dop 3 45; gim-krozenje-dop 2 101; gim-krozenje-dop 3 22; gim-newton-dop 2 91; gim-newton-dop 3 189; gim-nihanje-dop 2 27; gim-nihanje-dop 3 54
  gim-ph-dop 3 12; gim-plinska-dop 2 5; gim-pospeseno-dop 2 5; gim-pospeseno-dop 3 53; gim-premo-enakomerno-dop 2 26; gim-premo-enakomerno-dop 3 318; gim-sin-kos-izrek-dop 2 138
  gim-stehiometrija-dop 3 190; gim-vezja-dop 2 308; gim-vezja-dop 3 40; mat-ss1-matura-heronova-formula 3 12; mat-ss4-matura-anuitete 2 139; newton2-druge 2 163; newton2-druge 3 591
  tek-fiz-dimenzije 3 125; tek-fiz-elektrika-dom 2 62; tek-fiz-elektrika-dom 3 2; tek-fiz-elektrostatika 2 15; tek-fiz-energija-izkoristek 1 53; tek-fiz-energija-izkoristek 3 71
  tek-fiz-gravitacija 1 98; tek-fiz-gravitacija 2 4; tek-fiz-kirchhoff 1 79; tek-fiz-kirchhoff 3 9; tek-fiz-klanec 2 8; tek-fiz-lorentz 2 47; tek-fiz-met 1 1; tek-fiz-met 3 9; tek-fiz-navor 2 220
  tek-fiz-nihanje 3 56; tek-fiz-optika-ss 1 100; tek-fiz-optika-ss 2 331; tek-fiz-optika-ss 3 16; tek-fiz-plin 2 41; tek-fiz-povprecna-hitrost 1 222; tek-fiz-povprecna-hitrost 2 1
  tek-fiz-povprecna-hitrost 3 77; tek-fiz-tlak-vzgon 1 26; tek-fiz-trki 2 147; tek-fiz-trki 3 7; tek-fiz-vezja 1 51; tek-fiz-vezja 2 37; tek-fiz-vezja 3 26; tek-fiz-vzvod 3 22; tek-fiz-zrcala-lece 3 135
  tek-kem-enacbe-mol 2 12; tek-kem-formule 2 19; tek-kem-kisline-os 2 6; tek-kem-kisline-os 3 21; tek-kem-mase-enacbe 1 5; tek-kem-mase-enacbe 2 3; tek-kem-mase-enacbe 3 22; tek-kem-omejitveni 2 16
  tek-kem-organske-os 2 14; tek-kem-ph 3 23; tek-kem-plini 1 24; tek-kem-plini 3 1; tek-kem-poskusi 2 9; tek-kem-ravnotezje 3 98; tek-kem-raztopine 2 20; tek-kem-termokemija 1 9; tek-potenca 3 2
  tek-znacilne-tocke 3 7; uni-boltzmann 3 11; uni-napetost 3 1; uni-ph 3 2; vrz-alkalijske 2 54; vrz-alkalijske 3 4; vrz-biogeni 2 46; vrz-dusikove 2 14; vrz-em-valovanje 2 6; vrz-izmenicni 2 45
  vrz-naprave 3 189; vrz-osoncje 1 69; vrz-osoncje 2 21; vrz-prevajanje 2 2; vrz-prevajanje 3 1; vrz-zvezde 2 27; vrz-zvezde 3 14
  dod-fiz-ss-coulomb 2 106; dod-fiz-ss-doppler 3 163; dod-fiz-ss-elektricno-polje 1 11; dod-fiz-ss-elektricno-polje 2 8; dod-fiz-ss-elektricno-polje 3 1948; dod-fiz-ss-fotoefekt 3 13
  dod-fiz-ss-gibalna-kolicina 2 1; dod-fiz-ss-gibalna-kolicina 3 4; dod-fiz-ss-indukcija 2 43; dod-fiz-ss-kineticna-teorija 1 10; dod-fiz-ss-kineticna-teorija 2 17
  dod-fiz-ss-kondenzator 1 84; dod-fiz-ss-kondenzator 2 486; dod-fiz-ss-krozenje 1 52; dod-fiz-ss-krozenje 2 115; dod-fiz-ss-krozenje 3 10; dod-fiz-ss-lastna-frekvenca 3 102
  dod-fiz-ss-lece 3 30; dod-fiz-ss-lom-svetlobe 1 3; dod-fiz-ss-lom-svetlobe 2 51; dod-fiz-ss-lom-svetlobe 3 22; dod-fiz-ss-magnetna-sila 2 8; dod-fiz-ss-magnetna-sila 3 2
  dod-fiz-ss-magnetno-polje 1 7; dod-fiz-ss-magnetno-polje 3 113; dod-fiz-ss-matura-mesane 1 121; dod-fiz-ss-matura-mesane 2 77; dod-fiz-ss-nihanje 2 13; dod-fiz-ss-nihanje 3 4
  dod-fiz-ss-plinska-enacba 3 6; dod-fiz-ss-prvi-zakon 3 3; dod-fiz-ss-raztezanje 1 87; dod-fiz-ss-raztezanje 2 31; dod-fiz-ss-raztezanje 3 21; dod-fiz-ss-sestavljanje-hitrosti 3 136
  dod-fiz-ss-sile 3 91; dod-fiz-ss-stojece-vozli 3 622; dod-fiz-ss-toplotni-stroji 1 47; dod-fiz-ss-toplotni-stroji 2 23; dod-fiz-ss-transformator 3 4; dod-fiz-ss-trenje 2 56
  dod-fiz-ss-valovanje 2 33; dod-fiz-ss-valovna-optika 1 158; dod-fiz-ss-valovna-optika 2 448; dod-fiz-ss-valovna-optika 3 2; dod-fiz-ss-vodoravni-met 3 44
  dod-kem-ss-1-topnost-raztopin 1 111; dod-kem-ss-4-anorganske-industrija 3 407; dod-kem-ss-4-splosna-ponovitev 2 179; dod-kem-ss-galvanski-cleni-in-elektroliza 2 52
  dod-kem-ss-sibke-kisline-in-baze 2 76; dod-mat-ss12-kotne-funkcije 2 66; dod-mat-ss34-sinusni-in-kosinusni-izrek 3 91; dod-mat-ss34-skalarni-produkt 2 8; dod-os-prenos-toplote 3 1133
  exf-optics 1 228; exg-mat-correlation 2 1817; exi-fiz-alternating-current 3 2; exi-fiz-rotational-motion 2 485; exi-fiz-spherical-mirrors 2 116; exi-mat-3d-lines 2 1
  gim-energija-dop 3 32; gim-mnozina-dop 2 513; gim-nihanje-dop 2 81; gim-sin-kos-izrek-dop 2 793; gim-sin-kos-izrek-dop 3 25; gim-stehiometrija-dop 2 2; gim-stehiometrija-dop 3 47
  mat-ss4-matura-anuitete 2 324; odstotki 2 212; tek-fiz-plin 2 33; tek-fiz-povprecna-hitrost 2 1847; tek-kem-termokemija 3 37; uni-vektorji 2 2; vrz-periodne-lastnosti 3 10
  vrz-prevajanje 3 164; vrz-proznost 1 119; vrz-proznost 3 71; vrz-zvezde 1 14; dod-fiz-ss-lastna-frekvenca 2 5218; dod-kem-ss-4-anorganske-industrija 2 5109; gim-krozenje-dop 2 5436
  dod-kem-ss-4-splosna-ponovitev 2 5510; dod-mat-ss12-kotne-funkcije 3 37; dod-mat-ss12-kotne-funkcije 3 52; dod-mat-ss12-kotne-funkcije 3 132
  dod-fiz-ss-elektricno-polje 2 20764; dod-fiz-ss-prozni-trki 2 20775; dod-kem-ss-kemijsko-ravnotezje 3 20475; exg-mat-correlation 3 4681; gim-krozenje-dop 3 20710; gim-newton-dop 3 21375
  gim-nihanje-dop 3 20712; gim-stehiometrija-dop 2 1251; tek-fiz-zrcala-lece 3 20215; vrz-prevajanje 1 30001; vrz-zvezde 3 30022; dod-fiz-ss-atom 2 30008
  tek-fiz-povprecna-hitrost 1 30173; tek-fiz-kirchhoff 1 30833; vrz-proznost 3 30842; dod-fiz-ss-valovna-optika 3 30421; mat-ss1-matura-priblizki-napake 3 30724; mat-ss1-matura-priblizki-napake 3 30192
`;

test("AUDIT-312: zadnji prikazani račun da sprejet odgovor pri vseh generatorjih", () => {
  const napake = [];
  let stevilskih = 0, preverjenih = 0;
  for (const g of GENERATORS) for (const raz of razlicice(g)) for (const level of [1, 2, 3]) for (let seme = 1; seme <= SEMENA; seme++) {
    const t = naloga(g, level, seme, raz);
    if (t.answer.type !== "number") continue;
    stevilskih += 1;
    const r = zadnjiKorak(t);
    if (r.verige) preverjenih += 1;
    if (r.napake.length) napake.push(`${g.id} (${raz}), raven ${level}, seme ${seme}: ${r.napake[0]}`);
  }
  assert.deepEqual(napake, []);
  assert.ok(preverjenih > 0.6 * stevilskih, `prebranih je le ${preverjenih} od ${stevilskih} rešitev`);
});

test("AUDIT-312: primeri, ki so bili napačni pred popravkom", () => {
  const primeri = POPRAVLJENI.trim().split(/\s*[;\n]\s*/).map((x) => x.split(" "));
  assert.ok(primeri.length > 200);
  for (const [id, level, seme] of primeri) {
    const t = naloga(gen.get(id), Number(level), Number(seme));
    assert.deepEqual(zadnjiKorak(t).napake, [], `${id} ${level} ${seme}: ${t.text}`);
  }
});

test("AUDIT-312: rešitve z vstavljenimi števili res pokažejo račun (prej ga ni bilo kaj preveriti)", () => {
  for (const [id, level, seme, najmanj] of [["vrz-prevajanje", 1, 30001, 2], ["vrz-zvezde", 3, 30022, 1], ["dod-fiz-ss-atom", 2, 30008, 1], ["mat-ss1-matura-priblizki-napake", 3, 30192, 1]]) {
    const { verige } = zadnjiKorak(naloga(gen.get(id), level, seme));
    assert.ok(verige >= najmanj, `${id} ${level} ${seme}: prebranih računov ${verige}`);
  }
});

test("AUDIT-312: preverjalnik ujame premalo mest in sprejme dovolj mest ali nezaokrožen izraz", () => {
  const t = (solution) => ({ text: "Zaokroži na eno decimalko.", answer: { type: "number", value: 49.0835, unit: "s", decimals: 1 }, solution });
  // 137 / 2,7911 = 49,08…, z 2,787 pa 49,16 → 49,2
  assert.equal(zadnjiKorak(t([String.raw`$t = \dfrac{137\ \mathrm{m}}{2{,}787\ \mathrm{m/s}} \approx 49{,}1\ \mathrm{s}$`])).napake.length, 1);
  assert.deepEqual(zadnjiKorak(t([String.raw`$t = \dfrac{137\ \mathrm{m}}{2{,}7911\ \mathrm{m/s}} \approx 49{,}1\ \mathrm{s}$`])), { verige: 1, napake: [], neznano: [] });
  // račun po oznakah: v zadnji vrstici je t = s / v, v pa je izpisan prej
  assert.equal(zadnjiKorak(t([String.raw`$v \approx 2{,}787\ \mathrm{m/s}$`, String.raw`$t = \dfrac{137}{v} \approx 49{,}1\ \mathrm{s}$`])).napake.length, 1);
  // zadnja vrstica samo pretvori enoto ali poišče kot: učenec nadaljuje z izpisano vrednostjo
  const pretvorba = (v) => ({ ...t([`$v = \\dfrac{c}{n} \\approx ${v}\\ \\mathrm{m/s}$`, "$v \\approx 49{,}1\\ \\mathrm{km/s}$"]), answer: { type: "number", value: 49.0835, unit: "km/s", decimals: 1 } });
  assert.equal(zadnjiKorak(pretvorba("49\\,170")).napake.length, 1);
  assert.deepEqual(zadnjiKorak(pretvorba("49\\,084")).napake, []);
  const kot = (sin) => ({ ...t([`$\\sin\\beta = \\dfrac{\\sin\\alpha}{n} \\approx ${sin}$`, "$\\beta \\approx 21{,}6^\\circ$"]), answer: { type: "number", value: 21.6014, unit: "°", decimals: 1 } });
  assert.equal(zadnjiKorak(kot("0{,}37")).napake.length, 1);
  assert.deepEqual(zadnjiKorak(kot("0{,}3682")).napake, []);
  // račun se nadaljuje v novi vrstici: »$a \cdot b$« in nato »$\approx c$«
  const nova = (sin) => ({ text: "", answer: { type: "number", value: 6.25, unit: "%", decimals: 1 }, solution: `$\\delta \\approx 3 \\cdot ${sin}$\n$\\approx 6{,}3\\ \\%$` });
  assert.equal(zadnjiKorak(nova("0{,}02083")).napake.length, 1);
  assert.deepEqual(zadnjiKorak(nova("\\frac{0{,}2}{9{,}6}")), { verige: 1, napake: [], neznano: [] });
  const blizu = (tex, v) => assert.ok(Math.abs(vrednost(tex) - v) < 1e-9, `${tex}: ${vrednost(tex)}`);
  blizu(String.raw`3{,}74 + \log\dfrac{0{,}44}{0{,}29}`, 3.74 + Math.log10(0.44 / 0.29));
  blizu(String.raw`2 \cdot 10^{-3}\ \mathrm{m} \cdot \sin 30^\circ`, 1e-3);
  blizu(String.raw`\sqrt[3]{27} + 2^{-1}`, 3.5);
  assert.equal(vrednost(String.raw`\dfrac{x}{2}`), null);
});

test("AUDIT-312: dodatna mesta pokaže rešitev samo, kadar jih zadnji račun potrebuje", () => {
  assert.equal(mestaZa(1 / 3, 3, (x) => x * 3, 2), 3); // 0,333 · 3 = 0,999 → 1,00
  assert.equal(mestaZa(2.7911, 3, (x) => 137 / x, 1), 3);
  assert.equal(mestaZa(1.2345678, 2, (x) => 1000 * x, 1), 4); // 1,235 · 1000 = 1235,0, šele 1,2346 da 1234,6
  assert.equal(dodatnaMesta((e) => roundHalfUp(0.125, 2 + e) * 100, 12.5, 1), 1);
  assert.equal(dodatnaMesta(() => 1, 2, 0), 0); // nobeno število mest ne pomaga
  assert.ok(Math.abs(zaokPot(1.23456e-7, 2) - 1.23e-7) < 1e-20);
  assert.equal(mestaPot(1.23456e-7, 2, (x) => x * 1e7, 1), 2);
  assert.ok(mestaVerige(0.012345, 2, 4, (n) => n * 98.08, 2) > 4);
  assert.deepEqual([mestaIzpisa(27.5, 0, 4), mestaIzpisa(12, 2, 5), mestaIzpisa(1 / 3, 2, 5), mestaIzpisa(0.99996, 1, 4)], [1, 2, 5, 1]); // 1,0000 → 1,0
});

test("AUDIT-312: na meji zaokroževanja rešitev pokaže nezaokrožen izraz, sicer zaokroženo število", () => {
  const f = (x) => 92 / x; // 92 / (54/81 + 38/95) = 86,25 → 86,3, z 1,0667 pa 86,2
  assert.equal(vRacun(54 / 81 + 38 / 95, 4, f, 1, "število", "izraz"), "izraz");
  assert.equal(vRacun(1.0667, 4, f, 1, "število", "izraz"), "število");
  const zadnja = (id, raven, seme) => [].concat(naloga(gen.get(id), raven, seme).solution).join("\n").split("\n").at(-1);
  assert.match(zadnja("tek-fiz-povprecna-hitrost", 1, 30173), /\\dfrac\{92\}\{\\frac\{54\}\{81\} \+ \\frac\{38\}\{95\}\} \\approx 86\{,\}3/);
  assert.match(zadnja("tek-fiz-kirchhoff", 1, 30833), /\\dfrac\{15\{,\}6\}\{27 \+ 1\{,\}8\} \\cdot 1\{,\}8 \\approx 14\{,\}63/);
  assert.match(zadnja("dod-fiz-ss-valovna-optika", 3, 30421), /\\frac\{49\{,\}4\}\{6\}.*\\approx 618/);
});

test("AUDIT-312: exf-energy piše »=« pri točni vrednosti in »≈« pri zaokroženi", () => {
  let tocnih = 0, zaokrozenih = 0;
  for (const level of [1, 2, 3]) for (let seme = 1; seme <= 200; seme++) {
    const t = naloga(gen.get("exf-energy"), level, seme);
    for (const [, enacba] of [].concat(t.solution).join("\n").matchAll(/\$([^$]+)\$/g)) {
      const deli = enacba.split(/ (=|\\approx) /);
      for (let i = 1; i < deli.length; i += 2) {
        const [racun, znak, izid] = deli.slice(i - 1, i + 2);
        const a = vrednost(racun), b = vrednost(izid);
        if (a === null || b === null || /\\cos|\\sqrt|MJ/.test(racun + izid)) continue;
        const tocno = Math.abs(a - b) < 1e-9 * Math.max(1, Math.abs(a));
        assert.equal(znak, tocno ? "=" : "\\approx", `${level}/${seme}: ${racun} ${znak} ${izid}`);
        if (tocno) tocnih += 1;
        else zaokrozenih += 1;
      }
    }
  }
  assert.ok(tocnih > 200 && zaokrozenih > 20, `${tocnih} ${zaokrozenih}`);
});
