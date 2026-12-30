// AUDIT-184 (P1, nit »Povečaj pokritost matematičnega preverjanja«, 10. 12. 2026): stepVerdict je rekel »pravilno«
// proti nalogi, ki ne velja več. Učenec je po nalogi poslal popravek ali pogoj, ki ga looksLikeTask ne zazna
// (»Popravek: x^2 + 5x + 6 = 0«, »pa 3x + 5 = 20?«, »x > 0«, »Ups, 2/3 - 1/4«), ali pa je inštruktor vprašal po
// drugi količini (»Kolikšna je vrednost izraza 3x + 5 za x = 4?«). Zdaj koda v teh primerih ne sodi (sodi model).
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { modeParams } from "../../server/instruktor/claude.js";
import { presolve, looksLikeTask } from "../../server/live-check.js";
import { stepVerdict, taskStillOpen, taskCloser } from "../../server/sodba-koraka.js";
import { sodbaKlepeta } from "../../server/preverjanje/sodba-cas.js";

// Kot server/app.js: zadnja naloga, ki jo reševalnik reši; ne velja, če ji sledi nova naloga ali popravek.
function sodi(users, prevTutor, text) {
  let pre = null;
  let at = -1;
  for (let i = users.length - 1; i >= 0 && !pre; i--) {
    pre = presolve(users[i], { first: i === 0, narrow: false });
    at = i;
  }
  if (pre && users.slice(at + 1).some(looksLikeTask)) pre = null;
  if (pre && !taskStillOpen(users.slice(at + 1), pre)) pre = null;
  const v = stepVerdict(text, { pre, prevTutor, seen: users.join("\n"), turns: users.length * 2 });
  return v ? (v.wrong ? "napačno" : v.partial ? "nepopolno" : "pravilno") : null;
}

const T = "Reši enačbo x^2 - 5x + 6 = 0.";

test("AUDIT-184: popravek ali pogoj po nalogi, ki ni nova naloga → koda ne reče »pravilno« proti stari nalogi", () => {
  assert.notEqual(sodi([T, "Popravek: x^2 + 5x + 6 = 0"], "Kaj dobiš?", "x = 2, x = 3"), "pravilno");
  assert.notEqual(sodi(["Reši enačbo 2x + 1 = 7.", "pa 3x + 5 = 20?"], "Kaj dobiš?", "x = 3"), "pravilno");
  assert.notEqual(sodi(["Reši enačbo x^2 = 16.", "x > 0"], "Kaj dobiš?", "x = 4, x = -4"), "pravilno");
  assert.notEqual(sodi(["Izračunaj 1/2 - 1/4.", "Ups, 2/3 - 1/4"], "Kaj dobiš?", "1/4"), "pravilno");
  // pogoj ali popravek brez števke (pregled)
  for (const pogoj of ["x ∈ N", "x je pozitiven", "samo pozitivne rešitve"]) assert.notEqual(sodi(["Reši enačbo x^2 = 16.", pogoj], "Kaj dobiš?", "x = 4, x = -4"), "pravilno", pogoj);
  assert.notEqual(sodi([T, "narobe sem prepisal, pred petico je plus"], "Kaj dobiš?", "x = 2, x = 3"), "pravilno");
  // drugi pregled: popravki in pogoji z besedami, nova enačba brez »?«
  for (const fix of ["na desni je 9, ne 7", "ne 7 ampak 9", "desno je 9", "pa 3x + 5 = 20", "in še 3x + 5 = 20", "Kaj pa 3x + 5 = 20?"]) assert.notEqual(sodi(["Reši enačbo 2x + 1 = 7.", fix], "Kaj dobiš?", "x = 3"), "pravilno", fix);
  for (const pogoj of ["x pripada N", "rešuj v množici N", "x mora biti večji od nič", "le rešitve večje od 0"]) assert.notEqual(sodi(["Reši enačbo x^2 = 16.", pogoj], "Kaj dobiš?", "x = 4, x = -4"), "pravilno", pogoj);
});

test("AUDIT-184: inštruktor vpraša po drugi količini (vrednost izraza, vstavljanje) → koda ne sodi neznanke", () => {
  const n = ["Reši enačbo 2x + 1 = 7."];
  assert.equal(sodi(n, "Kolikšna je vrednost izraza 3x + 5 za x = 4?", "x = 3"), null);
  assert.equal(sodi(n, "Koliko je $3x + 5$ pri $x = 4$?", "x = 3"), null);
  assert.equal(sodi(n, "Koliko je 3x + 5, če je x = 4?", "x = 3"), null);
  assert.equal(sodi(n, "Koliko je 3x + 5, ko je x = 4?", "x = 3"), null);
  assert.equal(sodi(n, "Izračunaj 3x + 5 za x = 4.", "x = 3"), null);
  for (const q of ["Koliko je 3x + 5, kadar je x = 4?", "Koliko je 3x + 5, če x = 4?", "Kaj dobiš, če vstaviš x = 4 v 3x + 5?", "Zdaj vstavi x = 4 v izraz 3x + 5.", "Koliko znaša 3x + 5 pri x = 4", "koliko je 3x+5 (x = 4)?"]) assert.notEqual(sodi(n, q, "x = 3"), "pravilno", q);
  // vstavljena vrednost v trditvi, ne v vprašanju: koda še sodi (pregled)
  assert.equal(sodi([T], "Pravilno, za x = 2 je leva stran 0. Kaj pa druga rešitev?", "x = 4"), "napačno");
  assert.equal(sodi([T], "Pri x = 2 velja. Kaj dobiš, ko razstaviš?", "(x-2)(x-4) = 0"), "napačno");
  assert.equal(sodi(n, "Kaj dobiš za x? Pri x = 1 bi bilo 3.", "x = 4"), "napačno");
  // vprašanje po neznanki ostane sojeno
  assert.equal(sodi(n, "Kaj dobiš za x?", "x = 3"), "pravilno");
  assert.equal(sodi(n, "Kaj dobiš za x?", "x = 4"), "napačno");
});

test("AUDIT-184: vmesni koraki, poskusi in besedilo naloge ne razveljavijo", () => {
  assert.equal(sodi([T], "Kaj dobiš?", "x = 2, x = 3"), "pravilno");
  assert.equal(sodi([T], "Kaj dobiš?", "x = 2, x = 4"), "napačno");
  assert.equal(sodi([T, "ne vem kako začeti"], "Poskusi razstaviti.", "x = 2, x = 3"), "pravilno");
  assert.equal(sodi([T, "x = 4"], "Ne, poskusi znova.", "x = 2, x = 3"), "pravilno");
  assert.equal(sodi([T, "D = 25 - 24 = 1"], "Kaj dobiš?", "x = 2, x = 3"), "pravilno");
  assert.equal(sodi([T, "D = 25 - 24 = 1"], "Kaj dobiš?", "x = 2, x = 4"), "napačno");
  assert.equal(sodi(["Izračunaj 1/2 - 1/4."], "Kaj dobiš?", "1/4"), "pravilno");
  // poskusi, vrednosti, vprašanja in izračuni neznanke vmes (pregled: na main koda tu sodi)
  const L = "Reši enačbo 2x + 1 = 7.";
  for (const vmes of ["4", "dobim 4", "a je 4?", "Ali smem odšteti 1 na obeh straneh?", "x = 6/2 = 3", "2x = 7 - 1 = 6", "x = 2 ali x = 4"]) assert.equal(sodi([L, vmes], "Ne čisto.", "x = 5"), "napačno", vmes);
  for (const vmes of ["x = 2, x = 4", "x = (5+1)/2 = 3", "x1,2 = (5 ± 1)/2", "x ≈ 1.5", "x - 3 = 0 ali x - 2 = 0", "D = 1", "x = ±2"]) assert.equal(sodi([T, vmes], "Kaj dobiš?", "x = 2, x = 5"), "napačno", vmes);
  assert.equal(sodi(["Izračunaj 1/2 - 1/4.", "2/4 - 1/4 = 2/4"], "Ne.", "1/4"), "pravilno");
  // drugi pregled: ±, puščice, diskriminanta, oznake korakov, preizkus, opravičilo, napačen sklep, istovetnost
  for (const vmes of ["x = (5 ± 1)/2", "$x = \\frac{5 \\pm 1}{2}$", "x = 5/2 ± 1/2", "x = (5 ± 1) : 2", "D = 1 > 0, torej dve rešitvi", "D je pozitivna", "x = 6/2 = 3, x = 4/2 = 2", "x1 + x2 = 5, x1·x2 = 6", "ups, x = 3", "(x - 2)(x - 3)", "x² − 5x + 6 = (x − 2)(x − 3)"]) assert.equal(sodi([T, vmes], "Kaj dobiš?", "x = 2, x = 5"), "napačno", vmes);
  for (const vmes of ["2x = 6 -> x = 3", "2x = 6 => x = 3", "korak 1: 2x = 6", "pomnožim z 2: 4x + 2 = 14", "x = 3 (preizkus: 2·3+1 = 7)", "Oprostite, 2x = 6", "mislil sem, da je 2x = 6", "2x = 6, torej x = 12"]) assert.equal(sodi([L, vmes], "Kaj dobiš?", "x = 5"), "napačno", vmes);
  // »x = 1/0.5« je zdaj x = 2 kot »x = 4/2« (prej (1/0).5, AUDIT-337): koda ne sodi, a nikoli ne potrdi x = 5
  for (const vmes of ["x = 1/0.5", "x = 4/2"]) assert.notEqual(sodi([L, vmes], "Kaj dobiš?", "x = 5"), "pravilno", vmes);
  // tretji pregled: oznaka operacije, besede brez pogoja, preizkus z vstavljanjem
  for (const vmes of ["2x = 6 / :2", "2x = 6 /:2", "2x = 6 (:2)", "2x + 1 = 7 | -1", "x = 3, ker je 3 pozitivno", "dobim negativno število", "namesto x vstavim 3"]) assert.equal(sodi([L, vmes], "Kaj dobiš?", "x = 5"), "napačno", vmes);
  for (const vmes of ["D je večja od 0", "obe rešitvi sta pozitivni", "√D = 1"]) assert.equal(sodi([T, vmes], "Kaj dobiš?", "x = 2, x = 5"), "napačno", vmes);
  for (const q of ["Koliko je x? Namig: vstavi x = 3 in preveri.", "Določi x. Ali velja za x = 3?"]) assert.equal(sodi([L], q, "x = 4"), "napačno", q);
  const pre = presolve(T, { first: true, narrow: false });
  assert.equal(taskStillOpen([], pre), true);
  assert.equal(taskStillOpen(["x = 2", "D = 25 - 24 = 1"], pre), true);
  assert.equal(taskStillOpen(["Popravek: x^2 + 5x + 6 = 0"], pre), false);
  assert.equal(taskStillOpen(["x > 0"], pre), false);
  assert.equal(taskStillOpen(["x"], null), false);
  assert.equal(taskCloser(["x = 2", "Popravek: x^2 + 5x + 6 = 0", "x = 3"], pre), "Popravek: x^2 + 5x + 6 = 0");
});

test("AUDIT-184 s SymPy (EVKLID_SODBA_CAS): sporočilo, ki je nalogo zaprlo, šteje kot nova naloga", async () => {
  const earlier = [T, "Popravek: x^2 + 5x + 6 = 0"];
  const closer = taskCloser(earlier.slice(1), presolve(T, { first: true, narrow: false }));
  let klici = 0;
  const cas = async () => (klici++, { ok: true, vrednost: true });
  const k = await sodbaKlepeta({ text: "x = 2, x = 3", isFirst: false, claimAsked: true, earlier, taskMsg: T, firstPre: null, prevTutorText: "Kaj dobiš?", stepVerdict, presolve, looksLikeTask: (m) => m === closer || looksLikeTask(m), cas });
  assert.equal(k, null, "brez sodbe proti stari nalogi");
  assert.equal(klici, 0);
});

function harness(answers) {
  const store = openDb(":memory:");
  const calls = [];
  const reviewCalls = [];
  const META = '\n<<META subject=MAT topic="enačbe" error=0 mode=A flag=none done=0>>';
  const streamFn = async ({ system, messages, mode, onText }) => {
    calls.push({ system, messages, mode });
    const text = (answers.shift() ?? "Odgovor.") + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const reviewCreateFn = async (params) => {
    reviewCalls.push(params);
    return { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: params.model, usage: { input_tokens: 1000, output_tokens: 10 } };
  };
  const server = createApp(store, { streamFn, reviewCreateFn }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (p, body) => {
    const res = await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
    return (res.headers.get("content-type") || "").includes("json") ? res.json() : res.text();
  };
  const conversation = async () => {
    const s = await call("/api/students", { name: "Ana", settings: {} });
    const c = await call(`/api/students/${s.id}/conversations`, {});
    return (text) => call(`/api/conversations/${c.id}/messages`, { text });
  };
  return { calls, reviewCalls, conversation, close: () => server.close() };
}

test("AUDIT-184 v klepetu: po »Popravek: …« koda ne potrdi rešitev stare naloge", async () => {
  const h = harness(["Kaj narediš najprej?", "Velja, rešujemo popravljeno enačbo. Kaj dobiš?", "Preveri še enkrat."]);
  try {
    const post = await h.conversation();
    await post(T);
    await post("Popravek: x^2 + 5x + 6 = 0");
    await post("x = 2, x = 3");
    const note = h.calls.at(-1).messages.at(-1).content.map((x) => x.text || "").join("\n");
    assert.doesNotMatch(note, /CORRECT/, "brez sodbe »pravilno« proti stari nalogi");
  } finally {
    h.close();
  }
});
