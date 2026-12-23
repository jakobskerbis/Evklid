// Napake v nalogah fizike in kemije, najdene ob dokazovanju obrazcev v Leanu (pregled 22. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";
import { predlogSZ } from "../../server/practice/generators/oblike-kem-pomocniki.js";

const naloge = (id, level, n = 400, lang = "sl") => {
  const topic = GENERATORS.find((g) => g.id === id).topics[0];
  return Array.from({ length: n }, (_, i) => generateTask(topic, level, i + 1, lang, null, id)).filter(Boolean);
};
const stevilo = (s) => Number(s.replace("{,}", ".").replace(",", ".").replace("−", "-"));
// Vse, kar učenec vidi: besedilo, namig, možnosti, rešitev in razlage napak.
const vidno = (t) => [t.text, t.hint, ...[].concat(t.solution || []), ...(t.answer.options || []), ...(t.answer.mistakes || []).map((m) => m.why), ...Object.values(t.answer.why || {})].join("\n");
const obrazci = (t) => [].concat(t.formula || []).join(" ");

test("trk: avto dohiti avto pred seboj samo, če je hitrejši", () => {
  let n = 0;
  for (const level of [1, 2]) {
    for (const t of naloge("tek-fiz-trki", level)) {
      if (!t.text.includes("pred njim vozeči")) continue;
      const [v1, v2] = t.data.given.filter((x) => /^v_/.test(x)).map((x) => stevilo(x.split("=")[1].trim().split("\\")[0]));
      assert.ok(v1 > v2, t.text);
      n += 1;
    }
  }
  assert.ok(n > 100);
});

test("slike med zrcaloma: predmet je na simetrali kota", () => {
  const vse = naloge("tek-fiz-zrcala-lece", 1).filter((t) => t.text.includes("Koliko slik"));
  assert.ok(vse.length > 50);
  for (const t of vse) assert.match(t.text, /na simetralo kota/);
});

test("nevezani pari: prikazani obrazec da odgovor tudi pri ionih", () => {
  const ioni = naloge("tek-kem-geometrija", 3, 800).filter((t) => /delcu (NH₄⁺|I₃⁻|NO₂⁻)\?/.test(t.text));
  assert.equal(new Set(ioni.map((t) => t.text)).size, 3);
  for (const t of ioni) {
    assert.match(obrazci(t), /formalni naboj/);
    const [, a, b, c, d] = t.solution.match(/dfrac\{(\d+) - \(?(-?\d+)\)? - (\d+)\}\{2\} = (\d+)/);
    assert.equal((a - b - c) / 2, Number(d));
    assert.equal(Number(d), t.answer.value);
  }
});

test("šibke kisline: iz prikazane koncentracije se da izračunati prikazani pH", () => {
  let n = 0;
  for (const t of naloge("dod-kem-ss-sibke-kisline-in-baze", 2, 600)) {
    const m = t.solution.match(/mathrm\{pH\} = -\\log\(([\d{},]+)(?: \\cdot 10\^\{(-\d+)\})?\)/);
    if (!m) continue;
    const pH = -Math.log10(stevilo(m[1]) * 10 ** Number(m[2] || 0));
    assert.ok(Math.abs(pH - t.answer.value) < 0.006, `${t.text}\n${t.solution}`);
    n += 1;
  }
  assert.ok(n > 200);
});

test("elektroni po lupinah: obrazec za 2. periodo nima druge notranje lupine", () => {
  const vse = naloge("dod-os-razporeditev-elektronov", 3).filter((t) => /je v \d\. periodi/.test(t.text));
  assert.ok(vse.length > 50);
  for (const t of vse) assert.equal(obrazci(t).includes("2 + 8"), !t.text.includes("v 2. periodi"), t.text);
});

test("diodi: pri zaporni diodi ni obrazca za prevodno smer", () => {
  const vse = naloge("exi-fiz-semiconductors", 3, 400, "en").filter((t) => t.text.startsWith("Two identical"));
  const zapora = vse.filter((t) => t.text.includes("second reverse biased"));
  assert.ok(zapora.length > 20 && zapora.length < vse.length);
  for (const t of zapora) assert.ok(!obrazci(t).includes("V_D"), t.text);
});

test("ionska vez: aluminij samo s fluorom in kisikom", () => {
  for (const level of [2, 3]) for (const t of naloge("ionska-vez-druge", level)) assert.doesNotMatch(JSON.stringify(t), /Al(_\{?\d\}?)?(Cl|S)(?!i)/);
});

test("besedila: skloni in spol", () => {
  // [generator, raven, besedilo mora nastopiti, tega ob njem ne sme biti]
  const primeri = [
    ["dod-fiz-ss-doppler", 2, /mirujočemu zvoniku/, /mirujočemu zvonika|približuje križišča/],
    ["dod-fiz-ss-doppler", 1, /Vlak [^\n]*ob progi/, /oddaljuje od opazovalcu|Vlak [^\n]*ob cesti/],
    ["dod-fiz-ss-doppler", 3, /oddajnik pa se ji/, /netopir pa se ji/],
    ["dod-fiz-ss-trenje", 1, /^K(ov|ar)[^\n]*silo jo potiskamo/m, /^K(ov|ar)[^\n]*silo ga potiskamo/m],
    ["dod-fiz-ss-gibalna-kolicina", 2, /plošček[^\n]*nanj\?/, /plošček[^\n]*(na žogo|nanjo)/],
    ["dod-os-elektricni-naboj", 1, /skupina atomov[^\n]*njen naboj/i, /skupina atomov[^\n]*njegov naboj|^Las /im],
    ["dod-os-elektricni-naboj", 2, /^Kroglica[^\n]*njen naboj/m, /^Kroglica[^\n]*njegov naboj/m],
    ["dod-fiz-ss-meritve-porocilo", 3, /(Zala|Nika|Ana|Eva|Maja|Sara|Lara) piše[^\n]*je merila /, /(Zala|Nika|Ana|Eva|Maja|Sara|Lara) piše[^\n]*je meril /],
    ["dod-os-razporeditev-elektronov", 3, /Oba imata 2 zunanja elektrona/, /imata [1-4] zunanjih/],
    ["dod-os-razporeditev-elektronov", 1, /Atom ima \$3\$ elektrone/, /ima \$?[34]\$? elektronov/],
    ["tek-kem-geometrija", 2, /ima 3 elektronske domene/, /ima [234] elektronskih/],
    ["dod-fiz-ss-valovanje", 2, /z \$2\$ hrbtoma/, /s \$[12]\$ hrbt/],
    ["dod-fiz-ss-kineticna-teorija", 3, /hitrost atoma (helija|neona|argona)/, /molekule (helija|neona|argona)/],
  ];
  for (const [id, level, je, ni] of primeri) {
    const b = naloge(id, level, 800).map(vidno).join("\n");
    assert.match(b, je, `${id} ${level}`);
    assert.doesNotMatch(b, ni, `${id} ${level}`);
  }
});

test("predlog s/z pred številom", () => {
  for (const [id, levels] of [["dod-os-elektromagnet", [1, 2]], ["dod-fiz-ss-valovanje", [2]], ["dod-fiz-ss-resonanca-pojmi", [2]], ["dod-fiz-ss-meritve-porocilo", [1, 2]]]) {
    let n = 0;
    for (const level of levels) {
      for (const t of naloge(id, level)) {
        for (const m of vidno(t).matchAll(/(?:^|\s)([sz]) \$?(\d+)/gm)) {
          assert.equal(m[1], predlogSZ(Number(m[2])), `${id}: ${m[0]} | ${t.text}`);
          n += 1;
        }
      }
    }
    assert.ok(n > 20, `${id} ${n}`);
  }
});

test("raztopine: koncentracija ne presega topnosti", () => {
  // mol/L pri 20–25 °C, zaokroženo navzgor
  const TOPNOST = { kalcijevega: 0.024, barijevega: 0.23, benzojske: 0.03, C6H5COOH: 0.03, "bakrovega(II)": 1.3, kalijevega: 2.8, glukoze: 3.2, "natrijevega klorida": 5.5 };
  const vzorec = [["dod-kem-ss-kisline-in-baze", 3, "kalcijevega"], ["dod-kem-ss-kisline-in-baze", 3, "barijevega"], ["dod-kem-ss-sibke-kisline-in-baze", 2, "benzojske"], ["dod-kem-ss-titracija", 2, "barijevega"]];
  for (const l of [1, 2]) for (const x of ["bakrovega(II)", "glukoze", "natrijevega klorida"]) vzorec.push(["dod-kem-ss-4-kemijsko-racunanje", l, x]);
  for (const [id, level, snov] of vzorec) {
    const vse = naloge(id, level, 800).filter((t) => t.text.includes(snov) && !t.text.includes("Masna koncentracija"));
    assert.ok(vse.length > 5, `${id} ${snov} ${vse.length}`);
    for (const t of vse) {
      const c = [...t.text.matchAll(/([\d{},]+)\\ \\mathrm\{mol\/L\}/g)].map((m) => stevilo(m[1]));
      if (id.includes("titracija")) c.splice(0, c.length, t.answer.value);
      assert.ok(Math.max(...c) <= TOPNOST[snov], t.text);
    }
  }
  for (const t of naloge("dod-kem-ss-titracija", 2, 800)) if (t.text.includes("raztopine kalcijevega")) assert.ok(t.answer.value <= TOPNOST.kalcijevega, t.text);
  for (const level of [2, 3]) for (const t of naloge("dod-kem-ss-sibke-kisline-in-baze", level, 800)) if (/C_\{?6\}?H_\{?5\}?COOH/.test(t.text)) assert.match(t.text, /\$0\{,\}0[12]\\ /);
  for (const t of naloge("dod-kem-ss-kisline-in-baze", 3)) assert.doesNotMatch(vidno(t), /14 - -/);
});

test("naboj skupka atomov: vsaj en elektron, odgovor je razlika", () => {
  let n = 0;
  for (const t of naloge("dod-os-elektricni-naboj", 1, 2000)) {
    const m = t.text.match(/ima \$(\d+)\$ proton\S* in \$(-?\d+)\$ elektron/);
    if (!m) continue;
    assert.ok(Number(m[2]) >= 1, t.text);
    assert.equal(t.answer.value, m[1] - m[2]);
    n += 1;
  }
  assert.ok(n > 500);
});

test("transformator: majhen tok ima dve veljavni mesti", () => {
  const vse = naloge("exi-fiz-alternating-current", 2, 800, "en").filter((t) => t.text.includes("current in the secondary") && t.answer.value < 0.1);
  assert.ok(vse.length > 5);
  for (const t of vse) assert.ok(t.answer.decimals == null || t.answer.decimals >= 4, t.text);
});

test("kinetična teorija: 3/2 kT je povprečna energija premega gibanja", () => {
  for (const level of [2, 3]) {
    const vse = naloge("dod-fiz-ss-kineticna-teorija", level).filter((t) => /1,5-krat kT|1\{,\}5 \\cdot 1\{,\}38/.test(vidno(t)));
    assert.ok(vse.length > 20, String(vse.length));
    for (const t of vse) {
      if (level === 2) assert.match(t.text, /energija premega gibanja/);
      assert.doesNotMatch(vidno(t), /energija je 1,5-krat kT/);
    }
  }
});

test("titracija: zelo topna hidroksida ostaneta, menja se samo slabo topen", () => {
  const vse = naloge("dod-kem-ss-titracija", 2, 800);
  assert.ok(vse.some((t) => /raztopine (natrijevega|kalijevega) hidroksida [^\n]*porabimo/.test(t.text) && t.answer.value > 1));
});
