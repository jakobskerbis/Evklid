// AUDIT-230: vadnica FIZ-SS-2/elektricno-polje-in-prevodniki je pri končni foliji (npr. raven 1, seme 287:
// 2,1 m × 1,4 m, 0,37 µAs, 14 mm pred sredino) pričakovala e/(2ε₀S) = 7110 V/m, točni račun za končni
// pravokotnik pa da 7001 V/m, ki ga ocenjevalnik zavrne. Besedilo zdaj zahteva približek neskončne plošče
// (pri dveh ploščah dveh neskončnih plošč), pričakovani odgovor in toleranca ostaneta enaka.
import test from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";

const TEMA = "FIZ-SS-2/elektricno-polje-in-prevodniki";
const ENA = "Uporabi približek neskončne enakomerno nabite plošče; zanemari robne učinke.";
const DVE = "Uporabi približek dveh neskončnih enakomerno nabitih plošč; zanemari robne učinke.";

test("AUDIT-230: vsaka naloga s končno ploščo in formulo neskončne plošče pove približek", () => {
  let ena = 0;
  let dve = 0;
  for (const level of [1, 2, 3]) {
    for (let seed = 0; seed < 1500; seed++) {
      const t = generateTask(TEMA, level, seed, "sl");
      const formule = (t.formula || []).join(" ") + "\n" + (t.solution || "");
      const koncna = (t.data?.given || []).some((g) => /^(S|a|b) = /.test(g));
      if (!koncna) continue;
      const kje = `raven ${level}, seme ${seed}: ${t.text}`;
      // formula polja neskončne plošče: e/(2ε₀S) pri eni plošči, e/(ε₀S) med dvema
      if (!/\\varepsilon_0 S/.test(formule)) continue;
      if (/Vzporedni kovinski plošči/.test(t.text)) {
        assert.ok(t.text.includes(DVE), kje);
        dve++;
      } else {
        assert.match(formule, /2\s*\\varepsilon_0 S/, kje);
        assert.ok(t.text.includes(ENA), kje);
        ena++;
      }
    }
  }
  assert.ok(ena > 300, `premalo nalog z eno ploščo: ${ena}`);
  assert.ok(dve > 300, `premalo nalog z dvema ploščama: ${dve}`);
});

test("AUDIT-230: raven 1, seme 287 pove približek in še vedno pričakuje približno 7110 V/m", () => {
  const t = generateTask(TEMA, 1, 287, "sl");
  assert.match(t.text, /2\{,\}1\\ \\mathrm\{m\} \\times 1\{,\}4\\ \\mathrm\{m\}/);
  assert.match(t.text, /14\\ \\mathrm\{mm\}\$ pred sredino folije/);
  assert.ok(t.text.includes(ENA));
  assert.ok(t.text.indexOf(ENA) < t.text.indexOf("Kolikšna je jakost"), "približek je naveden pred vprašanjem");
  assert.equal(t.answer.unit, "V/m");
  assert.equal(t.answer.decimals, 0);
  assert.ok(Math.abs(t.answer.value - 7110.19) < 0.05, `pričakovano ≈ 7110 V/m, dobljeno ${t.answer.value}`);
  assert.doesNotMatch(t.solution, /je polje homogeno\./, "rešitev ne trdi, da je polje končne plošče točno homogeno");
});

test("AUDIT-230: namigi, rešitve in povratne informacije homogenost vežejo na približek neskončne plošče", () => {
  // Vsaka poved zunaj besedila naloge, ki trdi homogenost ali neodvisnost od razdalje, mora omeniti približek:
  // pri končni plošči polje z razdaljo pada (seme 287: 7110 V/m v približku, 7001 V/m točno pri 14 mm).
  const trditev = /homogen|ni odvisn\w* od razdalje|z razdaljo ne slabi|na vsaki razdalji/i;
  const nizi = (o, out = []) => {
    if (typeof o === "string") out.push(o);
    else if (o && typeof o === "object") for (const [k, v] of Object.entries(o)) if (k !== "text") nizi(v, out);
    return out;
  };
  const brez = new Set();
  let stTrditev = 0;
  for (const level of [1, 2, 3]) {
    for (let seed = 0; seed < 600; seed++) {
      const t = generateTask(TEMA, level, seed, "sl", null, "dod-fiz-ss-polje-prevodniki");
      for (const s of nizi(t)) {
        for (const poved of s.split(/(?<=\.)\s+|\n/)) {
          if (!trditev.test(poved)) continue;
          stTrditev++;
          if (!/približ/i.test(poved)) brez.add(`raven ${level}, seme ${seed}: ${poved.trim()}`);
        }
      }
    }
  }
  assert.deepEqual([...brez], []);
  assert.ok(stTrditev > 100, `premalo povedi o homogenosti: ${stTrditev}`);
  const t = generateTask(TEMA, 1, 287, "sl");
  assert.match(t.hint, /^V približku neskončne plošče je polje homogeno/);
});
