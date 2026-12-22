// Napake v nalogah fizike in kemije, najdene ob dokazovanju obrazcev v Leanu (pregled 22. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { GENERATORS, generateTask } from "../../server/practice/index.js";

const naloge = (id, level, n = 400, lang = "sl") => {
  const topic = GENERATORS.find((g) => g.id === id).topics[0];
  return Array.from({ length: n }, (_, i) => generateTask(topic, level, i + 1, lang, null, id)).filter(Boolean);
};
const stevilo = (s) => Number(s.replace("{,}", ".").replace(",", ".").replace("−", "-"));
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
  const besedila = (id, level) => naloge(id, level).map((t) => t.text).join("\n");
  const doppler = [1, 2].map((l) => besedila("dod-fiz-ss-doppler", l)).join("\n");
  assert.doesNotMatch(doppler, /oddaljuje od opazovalcu|mirujočemu zvonika|približuje križišča/);
  assert.match(doppler, /mirujočemu zvoniku/);
  for (const t of naloge("dod-fiz-ss-trenje", 1)) if (/^Kov|^Kar/.test(t.text)) assert.doesNotMatch(t.text, /silo ga potiskamo/);
  assert.doesNotMatch(besedila("dod-fiz-ss-trenje", 2), /lepenja na zaboj/);
  assert.doesNotMatch(besedila("dod-fiz-ss-gibalna-kolicina", 2), /plošček[^\n]*(na žogo|nanjo)/);
  assert.doesNotMatch(besedila("dod-os-elektricni-naboj", 1), /^K(apljica|roglica)[^\n]*njegov naboj/m);
  assert.doesNotMatch(besedila("dod-fiz-ss-meritve-porocilo", 3), /(Zala|Nika|Ana|Eva|Maja|Sara) piše[^\n]*je meril /);
});

test("kinetična teorija: 3/2 kT je povprečna energija premega gibanja", () => {
  const vse = naloge("dod-fiz-ss-kineticna-teorija", 2).filter((t) => /[Pp]ovprečna kinetična energija/.test(t.text));
  assert.ok(vse.length > 100);
  for (const t of vse) assert.match(t.text, /energija premega gibanja/);
});
