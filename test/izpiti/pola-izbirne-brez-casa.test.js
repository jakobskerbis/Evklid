// Naša pola brez časa (public/our-paper.js openOurPaper): pri izbirnih nalogah šteje le toliko nalog, kot jih šteje
// reševanje na čas (public/our-paper-key.js simScope, simCounted); neštete so označene. Prave pole iz content/exam-papers.
import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { loadOurPaper, ourPaperIds } from "../../server/izpiti/our-papers.js";
import { partKey } from "../../public/our-paper-key.js";

const require = createRequire(import.meta.url);
let browser = null;
try {
  browser = await require("playwright").chromium.launch();
} catch {}
const skip = browser ? false : "Playwright/Chromium ni nameščen";
const PUB = path.resolve("public");

const PAGE = `<!doctype html><meta charset="utf-8"><link rel="stylesheet" href="/style.css"><link rel="stylesheet" href="/competition.css">
<body><script type="module">
import { openOurPaper, closeOurPaper } from "/our-paper.js";
window.odpri = (paper, shranjeno) => {
  window.shranjeno = shranjeno;
  openOurPaper(paper, { title: "Pola", rich: (s) => String(s), score: { get: () => window.shranjeno, set: (v) => (window.shranjeno = v) }, onChecked: (d) => window.oddano.push(d) });
};
window.oddano = [];
window.zapri = closeOurPaper;
window.ready = true;
</script>`;

const tocke = (tk) => tk.parts.reduce((s, p) => s + p.points, 0);
const vse = (paper, tasks) => Object.fromEntries(tasks.flatMap((tk) => tk.parts.map((p) => [partKey(tk, p), true])));
const skupine = (paper) =>
  [paper.choose || []].flat().map((c) => ({ solve: c.solve, tasks: paper.tasks.filter((tk) => (tk.pola ?? null) === (c.pola ?? null) && (c.section === undefined || tk.section === c.section)) }));

test("AUDIT-310: pri poli brez časa šteje le dovoljeno število izbirnih nalog, neštete so označene", { skip, timeout: 120000 }, async (t) => {
  const server = http.createServer((req, res) => {
    const url = req.url.split("?")[0];
    if (url === "/t.html") return res.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end(PAGE);
    const file = path.join(PUB, path.normalize(url));
    if (!file.startsWith(PUB) || !fs.existsSync(file) || !fs.statSync(file).isFile()) return res.writeHead(404).end();
    const type = file.endsWith(".js") ? "text/javascript" : file.endsWith(".css") ? "text/css" : file.endsWith(".json") ? "application/json" : "application/octet-stream";
    res.writeHead(200, { "content-type": type }).end(fs.readFileSync(file));
  });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const page = await browser.newPage({ viewport: { width: 390, height: 844 }, locale: "sl-SI" });
  t.after(async () => {
    await browser.close();
    server.close();
  });
  const napake = [];
  page.on("pageerror", (e) => napake.push(e.message));
  await page.goto(`http://127.0.0.1:${server.address().port}/t.html`);
  await page.waitForFunction(() => window.ready);
  const odpri = (paper, shranjeno) => page.evaluate(([p, s]) => (window.zapri(), window.odpri(p, s)), [paper, shranjeno]);
  const vsota = async () => Number((await page.textContent(".op-score")).trim().split("/")[0]);
  const nestete = () => page.$$eval("[data-op-nesteta]:not([hidden])", (ps) => ps.map((p) => p.textContent));

  let zIzbiro = 0;
  for (const id of ourPaperIds().keys()) {
    const paper = loadOurPaper(id);
    if (!paper.choose) {
      // Brez izbirnih nalog je vsota nespremenjena: vse rešeno = vse točke, pola brez ene naloge = brez njenih točk.
      const [prva, ...ostale] = paper.tasks;
      await odpri(paper, vse(paper, ostale));
      assert.equal(await vsota(), paper.tasks.reduce((s, tk) => s + tocke(tk), 0) - tocke(prva), id);
      assert.deepEqual(await nestete(), [], id);
      continue;
    }
    zIzbiro++;
    // Rešene: v vsaki skupini ena izbirna naloga več, kot šteje.
    const groups = skupine(paper);
    const resene = groups.flatMap((g) => g.tasks.slice(0, g.solve + 1));
    const shranjeno = vse(paper, resene);
    await odpri(paper, structuredClone(shranjeno));
    const prav = groups.flatMap((g) => g.tasks.slice(0, g.solve)).reduce((s, tk) => s + tocke(tk), 0);
    assert.equal(await vsota(), prav, id);
    const odvec = groups.filter((g) => g.tasks.length > g.solve).map((g) => g.tasks[g.solve]);
    assert.deepEqual(await nestete(), odvec.map((tk) => `Te izbirne naloge ne štejejo: ${tk.section || ""}${tk.n}.`), id);
    assert.deepEqual(await page.evaluate(() => window.shranjeno), shranjeno, `${id}: shranjene ocene ostanejo`);
    // Vse rešeno: največ točk pole.
    await odpri(paper, vse(paper, paper.tasks));
    assert.equal(await vsota(), paper.maxPoints, id);
  }
  assert.ok(zIzbiro >= 5, `pole z izbiro: ${zIzbiro}`);

  // Primer iz prijave: B1, B2 = 20/70; B3 ne doda ničesar; ko učenec B1 pobriše, štejeta B2 in B3.
  const pm = loadOurPaper("POKLICNA-MAT-2025-spomladanski");
  const b = pm.tasks.filter((tk) => tk.section === "B");
  await odpri(pm, vse(pm, b));
  assert.equal(await vsota(), tocke(b[0]) + tocke(b[1]));
  assert.equal((await nestete()).length, 1);
  for (const p of b[0].parts) await page.click(`[data-op="${partKey(b[0], p)}"] [data-sim-pt="${p.points}"]`);
  assert.equal(await vsota(), tocke(b[1]) + tocke(b[2]));
  assert.deepEqual(await nestete(), []);
  // Pola z izbiro pove, da se neizbrane naloge ne ocenjujejo (ročna 0 zasede mesto); pola brez izbire tega nima.
  const navodilo = () => page.evaluate(() => /Neizbranih nalog ne oceni\./.test(document.querySelector(".op-body").textContent));
  assert.equal(await navodilo(), true);
  await odpri(loadOurPaper([...ourPaperIds().keys()].find((id) => !loadOurPaper(id).choose)), {});
  assert.equal(await navodilo(), false);

  // Napačen samodejno ocenjen odgovor je ocenjen z 0, kot na čas: šteje ročno ocenjena B7, B6 je označena kot nešteta.
  const bio = loadOurPaper("MATURA-BIO-2025-spomladanski");
  const [b6, b7] = bio.tasks.filter((tk) => tk.pola === 2 && tk.section === "B");
  const del = b6.parts.find((p) => p.format === "choice" && p.correct?.length === 1);
  const napacen = del.choices.findIndex((_, i) => !del.correct.includes(i));
  await odpri(bio, { ...vse(bio, [b7]), _izb: { [partKey(b6, del)]: [napacen] }, _konec: true });
  assert.equal(await vsota(), tocke(b7));
  assert.deepEqual(await nestete(), ["Te izbirne naloge ne štejejo: B6."]);

  // Šibke točke (ostanek AUDIT-310): na strežnik gredo samo deli nalog, ki štejejo.
  const oddaja = () => page.evaluate(() => (window.zapri(), window.oddano.splice(0).flat()));
  const kljuci = (tasks) => tasks.flatMap((tk) => tk.parts.map((p) => partKey(tk, p))).sort();
  const oceni = async (tk, koliko = (p) => p.points) => {
    for (const p of tk.parts) await page.click(`[data-op="${partKey(tk, p)}"] [data-sim-pt="${koliko(p)}"]`);
  };
  const aDel = pm.tasks.filter((tk) => tk.section === "A");
  assert.ok(pm.tasks.every((tk) => tk.parts.every((p) => p.correct?.length !== 1)), "pola brez samodejno ocenjenih delov");
  // B3 neocenjena ali izrecno ocenjena z 0: 70/70, oddani samo A, B1 in B2, vsi pravilni.
  for (const nic of [false, true]) {
    await oddaja();
    await odpri(pm, {});
    await page.click("[data-op-finish]");
    for (const tk of [...aDel, b[0], b[1]]) await oceni(tk);
    if (nic) await oceni(b[2], () => 0);
    assert.equal(await vsota(), 70);
    const deli = await oddaja();
    assert.deepEqual(deli.map((d) => d.key).sort(), kljuci([...aDel, b[0], b[1]]));
    assert.ok(deli.every((d) => d.ok && d.ocenjen));
  }
  // Kdor izbirnih nalog ne oceni, zanje nima napak; obvezne neocenjene ostanejo oddane kot prej.
  await odpri(pm, {});
  await page.click("[data-op-finish]");
  await oceni(aDel[0]);
  assert.deepEqual((await oddaja()).map((d) => d.key).sort(), kljuci(aDel));
  // Ponovno odprta pola: učenec pobriše B1, zato zdaj šteje B3 (ocenjena že prej): gresta B2 in B3, B1 ne; del A ni ponovljen.
  await odpri(pm, { ...vse(pm, b), _konec: true });
  await oceni(b[0]);
  assert.deepEqual((await oddaja()).map((d) => d.key).sort(), kljuci([b[1], b[2]]));
  // Učenec ocenjuje po en del na odprtje: neocenjen del iste naloge še ni oddan kot napaka (strežnik bi si ga zapomnil).
  await odpri(pm, { _konec: true });
  await page.click(`[data-op="${partKey(b[0], b[0].parts[0])}"] [data-sim-pt="${b[0].parts[0].points}"]`);
  assert.deepEqual(await oddaja(), [{ key: partKey(b[0], b[0].parts[0]), ok: true, ocenjen: true }]);
  // Samo odprta pola brez ocenjevanja: nič.
  await odpri(pm, { ...vse(pm, b), _konec: true });
  assert.deepEqual(await oddaja(), []);
  // Pola z dvema izpitnima polama in samodejno ocenjenimi deli: gre samo ročno ocenjena B7; neštete B6 (samodejno 0),
  // neizbranih nalog A in izbirnih delov brez odgovora ni.
  await odpri(bio, { _izb: { [partKey(b6, del)]: [napacen] } });
  await page.click("[data-op-finish]");
  await oceni(b7);
  assert.deepEqual((await oddaja()).map((d) => d.key).sort(), kljuci([b7]));
  assert.deepEqual(napake, []);
});
