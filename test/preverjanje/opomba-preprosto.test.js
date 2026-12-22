// AUDIT-125: opomba preverjenega računa je pri »Koliko je 0,1 + 0,2 · 3?« prepovedala razkritje rezultata v načinu A,
// poziv (Preprosto vprašanje, prompts/system_prompt.md) pa za isti zgled zahteva takojšen rezultat.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { presolve } from "../../server/live-check.js";

test("AUDIT-125: opomba preverjenega računa pozna izjemi poziva (Samo rezultat, Preprosto vprašanje)", () => {
  const p = presolve("Koliko je $0{,}1 + 0{,}2 \\cdot 3$?", { first: true });
  assert.ok(p, "presolve reši zgled iz poziva");
  assert.match(p.note, /Samo rezultat pri eni nalogi/);
  assert.match(p.note, /Preprosto vprašanje/);
  // izjema se nasloni na definicijo v pozivu in našteje izključitve (pregled #1274)
  assert.match(p.note, /Preprosto vprašanje as your rules define it \(not, e\.g\., when the student wants to solve it alone, for OŠ 1\.–5\./);
  assert.match(p.note, /after two such calculations in a row/);
  // pregled #1274: nobena izjema ne velja za naloge, ki jih je dal Evklid (tudi pole)
  assert.match(p.note, /neither exception applies to a task the Evklid app gave \(Vaja, učna pot, Vadnica, Priprava na test, pole\)/);
  // imeni izjem se ujemata s pozivom
  const prompt = fs.readFileSync(new URL("../../prompts/system_prompt.md", import.meta.url), "utf8");
  for (const ime of ["Samo rezultat pri eni nalogi", "Preprosto vprašanje"]) assert.ok(prompt.includes(ime), ime);
});
