// PV-02 in N-01 (docs/preverjanje.md, »Meritev«): referenčni nabor v2 (1020 trditev) in meritev preverjanja. Glavna metrika je 0 napačno
// potrjenih trditev v vsem, kar vidi učenec. Znane izjeme spodaj so izmerjeno izhodišče (26. 11. 2026, nabor v2 po PV-03) in
// čakajo na popravek; test pade ob vsaki NOVI napačni potrditvi, novem lažnem alarmu ali izjemi, in kadar motor ujame ali
// potrdi manj kot ob izhodišču (pokvarjen preverjevalnik se ne sme skriti med »nepreverjeno«).
import { test, after } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { naloziNabor, izmeri, razvrsti } from "../../scripts/meritve/meri-preverjanje.mjs";
import { casAvailable, casStop } from "../../server/cas.js";

const nabor = naloziNabor();
const HAVE = await casAvailable();
after(() => casStop());

// Pragovi (ujete, potrjena) so točno izmerjeni: ob počasnem SymPy (rok 9 s, zdaj ~100 ms na trditev) bi test padel,
// kar je namerno. Lažnih alarmov ni več: log(u, a) z osnovo, binomial, C/V in factorial prep v solvecore prepiše v
// zapis kalkulatorja, neznana funkcija da »Nepreverjeno« (poseg 1 pregleda pilota, 26. 11.; prej 40 lokalnih alarmov).
// Lažne alarme skenerja (factor v factorial, meje integrala, zaokrožene decimalke, vrzel, odvod cos(x^n)) je popravil
// PR po N-01 (test/skener/scan-lazni-alarmi.test.js).
const LOKALNO_ALARMI = [];
const IZHODISCE = {
  "skener-lokalno": {
    potrjene: [],
    previsoki: [],
    // Nepopolne periodične rešitve (manjkajoča veja, predolga perioda) so od revizije 26. 11. ujete napake, ne »delno«.
    sibke: [],
    alarmi: LOKALNO_ALARMI,
    ujete: 466,
    potrjena: 170,
  },
  // Surov SymPy z načinom (PV-03): simbolni dokaz → izracunano, številski ali vzorčeni »drži« → numericno.
  sympy: {
    potrjene: [],
    previsoki: [],
    // skoraj-026 (1.2193263111263526*10^17, napaka za 9 pri polovici enote 5): od AUDIT-212 trditev beremo kot ulomek
    // svojega zapisa, ne kot okrnjen Float, zato je ujeta napaka
    sibke: ["skoraj-002", "skoraj-006", "skoraj-008", "skoraj-010"],
    alarmi: [],
    ujete: 505,
    potrjena: 484,
  },
  // Ob počasnem SymPy (rok 9 s) skener uporabi lokalno preverjanje; lokalnih alarmov ni več (LOKALNO_ALARMI je prazen).
  skener: {
    potrjene: [],
    previsoki: [],
    sibke: [],
    alarmi: LOKALNO_ALARMI,
    ujete: 467,
    potrjena: 417,
  },
};

test("nabor: dovolj trditev, vsaka skupina ima pravilne in napačne", () => {
  assert.ok(nabor.length >= 1000, `premalo trditev: ${nabor.length}`);
  assert.ok(nabor.filter((p) => !p.pravilno).length >= 250, "premalo napačnih trditev");
  assert.equal(new Set(nabor.map((p) => p.id)).size, nabor.length, "id ni enoličen");
  const skupine = new Map();
  for (const p of nabor) {
    assert.equal(typeof p.pravilno, "boolean", p.id);
    assert.ok(p.sol || p.racun, `${p.id}: ni ne rešitve ne ukaza`);
    const s = skupine.get(p.skupina) || { da: 0, ne: 0 };
    s[p.pravilno ? "da" : "ne"]++;
    skupine.set(p.skupina, s);
  }
  for (const [k, s] of skupine) assert.ok(s.da && s.ne, `skupina ${k}: ${JSON.stringify(s)}`);
  const naloge = nabor.map((p) => JSON.stringify([p.naloga, p.sol, p.racun]));
  assert.equal(new Set(naloge).size, naloge.length, "podvojena trditev");
});

test("nabor v1 je nespremenjen začetek nabora v2", () => {
  const v1 = JSON.parse(readFileSync(new URL("../fixtures/preverjanje/nabor-v1.json", import.meta.url), "utf8")).primeri;
  assert.deepEqual(nabor.slice(0, v1.length), v1);
});

test("razvrsti: vsak izid ima svoj razred", () => {
  assert.equal(razvrsti({ pravilno: false }, "izracunano"), "napacno_potrjena");
  assert.equal(razvrsti({ pravilno: false }, "dokazano"), "napacno_potrjena");
  assert.equal(razvrsti({ pravilno: false }, "numericno"), "napacna_sibko");
  assert.equal(razvrsti({ pravilno: false }, "delno"), "napacna_sibko");
  assert.equal(razvrsti({ pravilno: false }, "nepreverjeno"), "nepreverjena");
  assert.equal(razvrsti({ pravilno: true }, "napaka"), "lazni_alarm");
  assert.equal(razvrsti({ pravilno: true, najvec: "numericno" }, "izracunano"), "previsok_status");
  assert.equal(razvrsti({ pravilno: true }, "numericno"), "sibkejsi_status");
  assert.throws(() => razvrsti({ pravilno: true }, "preverjeno"));
});

for (const motor of ["skener-lokalno", "skener", "sympy"]) {
  test(`meritev ${motor}: nič novih napačnih potrditev, alarmov ali izjem; ne slabše od izhodišča`, { skip: motor !== "skener-lokalno" && !HAVE && "SymPy ni na voljo" }, async () => {
    const r = (await izmeri(nabor, { motorji: [motor] }))[motor];
    const z = IZHODISCE[motor];
    const id = (razred) => r.primeri.filter((v) => v.razred === razred).map((v) => v.id);
    const novi = (razred, znani) => id(razred).filter((x) => !znani.includes(x));
    assert.deepEqual(id("izjema"), []);
    // Nova napačno potrjena, previsoka ali napačna s šibkim statusom vedno pade. Lokalni motor (brez SymPy, vedno
    // enak izid) pripnemo točno, da mora popravljena trditev s seznama in se ne vrne neopažena; pri skenerju le kot
    // podmnožico, ker ob počasnem SymPy (rok 9 s) preide na lokalno preverjanje in izid posamezne trditve se lahko
    // spremeni.
    for (const [razred, znani] of [["napacno_potrjena", z.potrjene], ["previsok_status", z.previsoki], ["napacna_sibko", z.sibke]]) {
      if (motor !== "skener") assert.deepEqual(id(razred), znani, `${razred} se ne ujema z izhodiščem`);
      else assert.deepEqual(novi(razred, motor === "skener" && razred === "napacna_sibko" ? IZHODISCE["skener-lokalno"].sibke : znani), [], `nova: ${razred}`);
    }
    assert.deepEqual(novi("lazni_alarm", z.alarmi), [], "nov lažni alarm");
    assert.ok((r.stevci.ujeta_napaka || 0) >= z.ujete, `ujetih napak ${r.stevci.ujeta_napaka} < ${z.ujete}`);
    assert.ok((r.stevci.potrjena || 0) >= z.potrjena, `potrjenih ${r.stevci.potrjena} < ${z.potrjena}`);
  });
}
