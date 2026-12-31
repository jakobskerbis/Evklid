// Koda, ki bere besedilo z zaslona (vodeni in maturitetni poskusi), mora v angleščini brati angleško besedilo.
// Vodenje primerja napise (par, num, poudari) in preizkuša vrstice dnevnika z regularnimi izrazi; v angleškem modulu so napisi
// in dnevnik prevedeni, zato mora imeti vsak tak niz in vsak slovenski izraz svoj angleški par, sicer se korak nikoli ne opravi.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { analiziraj, pretvori } from "../../server/prevodi/pretvornik.js";
import { KORAKI } from "../../public/sim/lab-vodeno-koraki.js";

const KOREN = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const SIM = path.join(KOREN, "public/sim");
const slovar = (f) => {
  const p = path.join(KOREN, "server/prevodi/en/koda/public/sim", `${f}.json`);
  return fs.existsSync(p) ? JSON.parse(fs.readFileSync(p, "utf8")) : {};
};
const v = (m) => fs.readdirSync(path.join(SIM, m)).filter((f) => f.endsWith(".js")).map((f) => `${m}/${f}`);
const BEREJO = ["lab-vodeno.js", "lab-vodeno-koraki.js", "lab-vodeno-pomoc.js", ...v("vodeno"), ...v("matura")];
const MOTORJI = fs.readdirSync(SIM).filter((f) => /^lab.*\.js$/.test(f) && !BEREJO.includes(f));
const napisi = new Map(MOTORJI.flatMap((f) => Object.entries(slovar(f)))); // slovensko → angleško, vsi motorji
// Napis se začne z iskanim nizom; ⟨n⟩ v predlogi (»pipa ⟨1⟩ odprta«) je poljubna beseda.
const zacne = (napis, iskano) => new RegExp(`^${nizko(iskano).replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}`).test(nizko(napis)) || (/⟨\d+⟩/.test(napis) && new RegExp(`^${nizko(napis).replace(/[.*+?^${}()|[\]\\]/g, "\\$&").replace(/⟨\d+⟩/g, "\\S+")}$`).test(nizko(iskano)));
const nizko = (s) => String(s).replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim().toLowerCase();
const vsi = new Map([...BEREJO.flatMap((f) => Object.entries(slovar(f))), ...napisi].reverse());
const SLOVENSKO = /[čšž]|\b(?:ni|je|si|se|po|za|na)\b|voda|pipa|reakcij|klor|mehur|bireto|vzorc/i;

test("vsak regularni izraz s slovenskim besedilom ima angleški izraz z istim številom skupin", () => {
  let n = 0;
  for (const f of BEREJO) {
    const s = slovar(f);
    for (const { kljuc } of analiziraj(fs.readFileSync(path.join(SIM, f), "utf8")).vzorci) {
      if (!SLOVENSKO.test(kljuc.replace(/\\[a-zA-Z]/g, " "))) continue;
      assert.ok(s[kljuc], `${f}: ${kljuc} nima prevoda`);
      const [a, b] = [kljuc, s[kljuc]].map((x) => /^\/(.+)\/([a-z]*)$/s.exec(x));
      const skupin = (x) => new RegExp(`${x}|`).exec("").length;
      assert.equal(skupin(b[1]), skupin(a[1]), `${f}: ${kljuc}`);
      n++;
    }
  }
  assert.ok(n > 60, `le ${n} izrazov`);
});

test("izraz, ki se v slovenščini ujema s sporočilom motorja, se v angleščini ujema s prevodom istega sporočila", () => {
  const izraz = (x) => new RegExp(...(/^\/(.+)\/([a-z]*)$/s.exec(x)).slice(1));
  const golo = (x) => x.replace(/<[^>]+>/g, "");
  const slabi = [];
  let n = 0;
  for (const f of BEREJO)
    for (const [k, e] of Object.entries(slovar(f))) {
      if (!k.startsWith("/")) continue;
      const zadeti = [...napisi].filter(([sl]) => sl.length > 3 && !sl.startsWith("/") && izraz(k).test(golo(sl)));
      n += zadeti.length;
      const ni = zadeti.filter(([, en]) => !izraz(e).test(golo(en)));
      if (zadeti.length && ni.length === zadeti.length) slabi.push(`${f}: ${k} → ${e}\n   ${ni[0][0].slice(0, 120)}\n   ${ni[0][1].slice(0, 120)}`);
    }
  assert.deepEqual(slabi, []);
  assert.ok(n > 100, `le ${n} ujemanj`);
});

test("napisi, ki jih vodenje išče (par, num, poudari), so prevedeni enako kot v motorju poskusa", () => {
  const iskani = new Set(Object.values(KORAKI).flatMap((k) => k.koraki.flatMap((x) => [x.poudari].flat().filter((y) => typeof y === "string"))));
  for (const f of BEREJO) for (const m of fs.readFileSync(path.join(SIM, f), "utf8").matchAll(/\b(?:par|num)\("([^"]+)"/g)) iskani.add(m[1]);
  const slabi = [];
  for (const x of iskani) {
    const [jedro, enota] = x.split(/ (?=\[)/); // »tvoj rezultat [N/m]« sestavi lab.js iz dveh delov
    const zadeti = [...napisi].filter(([sl]) => /[^⟨\d⟩]{3}/.test(sl) && zacne(sl, jedro));
    const en = nizko(vsi.get(x) ?? x);
    if (en === nizko(x) && !SLOVENSKO.test(x)) continue; // voltmeter
    if (!zadeti.length || !zadeti.some(([, b]) => zacne(b, en.split(" [")[0])) || (enota && !en.endsWith(enota.toLowerCase())))
      slabi.push(`${x} → ${en}: ${zadeti.slice(0, 2).map((z) => z.join(" → ")).join("; ") || "ni v motorju"}`);
  }
  assert.deepEqual(slabi, []);
  assert.ok(iskani.size > 60);
});

test("pretvornik prevede regularni izraz, kotNaZaslonu(…) in String.raw`…`, brez prevoda jih pusti", () => {
  const koda = 'export const a = (s) => /je v čaši/.test(s) || s === kotNaZaslonu("čaša"); export const b = (x) => String.raw`\\text{naklon} = ${x}`;';
  const slo = { "/je v čaši/": "/is in the beaker/", "čaša": "beaker", "\\text{naklon} = ⟨1⟩": "\\text{gradient} = ⟨1⟩" };
  const en = pretvori(koda, slo, {});
  assert.match(en, /\/is in the beaker\//);
  assert.match(en, /beaker/);
  assert.match(en, /text\{gradient\}/);
  assert.doesNotMatch(en.replace(/^.*\n/, ""), /naklon|je v čaši/);
  assert.match(pretvori(koda, {}, {}), /\/je v čaši\//);
});
