// AUDIT-215: naloge »povprečje dveh razredov« dajo točni povprečji (cela vsota ocen ali točk), zato je skupno
// povprečje enoznačno. Prej sta bili povprečji na desetinko (»25 dijakov s povprečjem 3,4, 23 pa 4,2«): rešitev je
// navajala nemogočo vsoto 181,6, preverjanje pa je zavrnilo s podatki združljiv odgovor (3,75 ali 3,81).
import test from "node:test";
import assert from "node:assert/strict";
import { generateTask } from "../../server/practice/index.js";
import { checkAnswer } from "../../server/practice/check.js";
import { tocnaSkupina, naPolovici } from "../../server/practice/generators/povprecje-skupin.js";
import { makeRng } from "../../server/practice/rng.js";

const SEMENA = 400;
const PRIMERI = [
  { id: "dod-mat-ss34-statistika", tema: "MAT-SS-4/statistika", raven: 2, vrsta: "ocene", re: /\$(\d+)\$ dijakov s povprečno oceno \$(\d)\{,\}(\d\d?)\$, v razredu 4\.b pa \$(\d+)\$ dijakov s povprečno oceno \$(\d)\{,\}(\d\d?)\$/ },
  { id: "dod-mat-ss12-podatki", tema: "MAT-SS-1/obdelava-podatkov", raven: 3, vrsta: "točke", re: /\$(\d+)\$ dijakov s povprečjem \$(\d+)\{,\}(\d\d?)\$ točke, razred B pa \$(\d+)\$ dijakov s povprečjem \$(\d+)\{,\}(\d\d?)\$ točke/ },
  { id: "dod-mat-ss12-podatki", tema: "MAT-SS-4/vadbena-maturitetna-pola", raven: 3, vrsta: "točke", re: /\$(\d+)\$ dijakov s povprečjem \$(\d+)\{,\}(\d\d?)\$ točke, razred B pa \$(\d+)\$ dijakov s povprečjem \$(\d+)\{,\}(\d\d?)\$ točke/ },
];
// Šolsko zaokroževanje S/N na stotinke v celih številih (brez plavajoče vejice): vrne stotinke.
const stotinke = (S, N) => Math.floor((200 * S + N) / (2 * N));
const zapis = (h) => `${Math.floor(h / 100)},${String(h % 100).padStart(2, "0")}`;

for (const p of PRIMERI) {
  test(`AUDIT-215: ${p.id} (${p.tema}, raven ${p.raven}) – točni povprečji in enoznačno skupno povprečje, semena 1–${SEMENA}`, () => {
    let nalog = 0;
    for (let seme = 1; seme <= SEMENA; seme++) {
      const t = generateTask(p.tema, p.raven, seme, "sl", null, p.id);
      assert.deepEqual(generateTask(p.tema, p.raven, seme, "sl", null, p.id), t, `seme ${seme}: ni determinizma`);
      const k = t.text.match(p.re);
      if (!k) continue;
      nalog++;
      const n1 = +k[1], h1 = +k[2] * 100 + +k[3].padEnd(2, "0"), n2 = +k[4], h2 = +k[5] * 100 + +k[6].padEnd(2, "0");
      const kje = `seme ${seme}: ${t.text}`;
      // točno povprečje: vsota je celo število (cele ocene ali točke) …
      assert.equal((n1 * h1) % 100, 0, kje);
      assert.equal((n2 * h2) % 100, 0, kje);
      const S1 = (n1 * h1) / 100, S2 = (n2 * h2) / 100;
      if (p.vrsta === "ocene") for (const [n, S] of [[n1, S1], [n2, S2]]) assert.ok(S >= n && S <= 5 * n, `${kje}: ocene 1–5`);
      // … in edina cela vsota, ki se zaokroži na prikazano povprečje (tudi če ga učenec bere kot zaokroženega)
      for (const [n, S, h] of [[n1, S1, h1], [n2, S2, h2]]) for (const T of [S - 1, S + 1]) assert.notEqual(stotinke(T, n), h, `${kje}: vsota ${T} da isto povprečje`);
      assert.ok(k[3].length === 2 && k[6].length === 2, `seme ${seme}: povprečji na dve decimalki`);
      assert.notEqual(n1, n2, kje);
      // pričakovani odgovor je pravilno zaokroženo točno skupno povprečje
      const N = n1 + n2, S = S1 + S2;
      assert.ok(!naPolovici(S, N), `${kje}: skupno povprečje na polovici`);
      const h = stotinke(S, N);
      assert.equal(t.answer.decimals, 2, kje);
      assert.ok(Math.abs(t.answer.value - S / N) < 1e-9, kje);
      assert.equal(checkAnswer(t.answer, zapis(h)).kind, "correct", `${kje}: ${zapis(h)}`);
      for (const d of [-1, 1]) assert.notEqual(checkAnswer(t.answer, zapis(h + d)).kind, "correct", `${kje}: ${zapis(h + d)}`);
      // rešitev navaja cele vsote, ne nemogočih (181,6)
      for (const v of [S1, S2, S]) assert.match(t.solution, new RegExp(`(^|[^\\d,}])${v}([^\\d{]|$)`), `${kje}: vsota ${v} v rešitvi`);
      assert.doesNotMatch(t.solution.split("\n").slice(0, 2).join(" "), /= \d+\{,\}\d+\$?,? /, `${kje}: necela vsota v rešitvi`);
    }
    assert.ok(nalog >= 40, `premalo nalog te vrste: ${nalog}`);
  });
}

test("AUDIT-215: tocnaSkupina in naPolovici", () => {
  const r = makeRng(1);
  for (let i = 0; i < 200; i++) {
    const s = tocnaSkupina(r, 10, 32, 2.5, 4.6);
    assert.ok(s && Number.isInteger(s.S) && (100 * s.S) % s.n === 0 && s.S % s.n !== 0);
    assert.equal(Math.round(s.m * 100) * s.n, 100 * s.S);
    assert.ok(s.m >= 2.5 && s.m <= 4.6);
  }
  assert.equal(tocnaSkupina(makeRng(1), 13, 13, 2.5, 4.6), null, "praštevilo 13: le cela povprečja");
  assert.equal(naPolovici(139, 40), true); // 3,475
  assert.equal(naPolovici(180, 45), false);
});
