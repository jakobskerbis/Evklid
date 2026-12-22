// AUDIT-122 (j, 1. 12. 2026: »Prečrtaj + popravek«): popravek pregleda prečrta napačno trditev v odgovoru in stoji
// takoj za njenim odstavkom, v prikazu in v zgodovini; gumbi IZBIRE ostanejo. Brez dobesednega citata velja stari način.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { modeParams } from "../../server/instruktor/claude.js";
import { applyFix, fixBlock, fixQuotes, fixKeepsChoices, correction } from "../../server/live-check.js";

const R = String.raw;
const META = '\n<<META subject=MAT topic="x" error=0 mode=B flag=none done=0>>';
const BLOK = "\n\n> **Popravek:** $7 \\cdot 8 = 56$.";

test("AUDIT-122: fixQuotes in fixBlock preberesta vrstice WRONG", () => {
  const t = "WRONG: Torej je $7 \\cdot 8 = 54$.\nPopravek: $7 \\cdot 8 = 56$.";
  assert.deepEqual(fixQuotes(t), ["Torej je $7 \\cdot 8 = 54$."]);
  assert.equal(fixBlock(t), BLOK);
  assert.deepEqual(fixQuotes("**WRONG:** »Krvna skupina 0 je dominantna.«\nPopravek: …"), ["Krvna skupina 0 je dominantna."]);
  assert.deepEqual(fixQuotes("Popravek: $x = 4$."), []);
  assert.equal(fixBlock("WRONG: nekaj napačnega\nOK"), null);
});

test("AUDIT-122: applyFix prečrta in vstavi popravek za odstavek, strojni bloki ostanejo", () => {
  const raw = 'Najprej pomnožimo.\nTorej je $7 \\cdot 8 = 54$.\n\nKaj narediš zdaj?\n<<IZBIRE ["Seštejem", "Ne vem"]>>' + META;
  const out = applyFix(raw, BLOK, ["Torej je $7 \\cdot 8 = 54$."]);
  assert.equal(out, 'Najprej pomnožimo.\n~~Torej je $7 \\cdot 8 = 54$.~~\n\n> **Popravek:** $7 \\cdot 8 = 56$.\n\nKaj narediš zdaj?\n<<IZBIRE ["Seštejem", "Ne vem"]>>' + META);
  // dve napačni trditvi: obe prečrtani, popravek za prvim odstavkom
  const two = applyFix("A je 5.\n\nB je 6.\n\nKonec.", BLOK, ["B je 6.", "A je 5."]);
  assert.equal(two, "~~A je 5.~~" + BLOK + "\n\n~~B je 6.~~\n\nKonec.");
});

test("AUDIT-122: brez varnega citata applyFix vrne null (popravek na konec kot prej)", () => {
  const raw = "Torej je $7 \\cdot 8 = 54$. In $54$ je rezultat.";
  for (const q of [
    ["Torej je $7 \\cdot 9 = 54$."], // ni v besedilu
    ["54"], // prekratko
    ["8 = 54$. In"], // odpre formulo
    ["$54$ je"], // ... je natanko enkrat, a začne zunaj; preveri še dvakratno pojavitev:
  ].slice(0, 3))
    assert.equal(applyFix(raw, BLOK, q), null, q[0]);
  assert.equal(applyFix("Ena dva tri. Ena dva tri.", BLOK, ["Ena dva tri."]), null); // dvakrat
  assert.equal(applyFix("Besedilo.\n<<IZBIRE [\"napačna izbira\"]>>", BLOK, ["napačna izbira"]), null); // v strojnem bloku
  assert.equal(applyFix("| a | napačna celica |\n|---|---|", BLOK, ["napačna celica"]), null); // tabela
  assert.equal(applyFix("**Pravilo je narobe** in še kaj.", BLOK, ["**Pravilo je narobe"]), null); // krepko
  assert.equal(applyFix("x", BLOK, []), null);
  assert.equal(applyFix("x", "", ["x"]), null);
});

test("AUDIT-122: correction vrne citate le ob popravku", async () => {
  const fn = (text) => async () => ({ text, stopReason: "end_turn", usage: {}, model: "m" });
  const c = await correction({ streamFn: fn("WRONG: Torej je $7 \\cdot 8 = 54$.\nPopravek: $7 \\cdot 8 = 56$."), mode: "fast", answer: "a", issue: "b" });
  assert.equal(c.block, BLOK);
  assert.deepEqual(c.quotes, ["Torej je $7 \\cdot 8 = 54$."]);
  const ok = await correction({ streamFn: fn("WRONG: x je 5\nOK"), mode: "fast", answer: "a", issue: "b" });
  assert.deepEqual(ok.quotes, []);
});

async function run(answer, fixText) {
  const store = openDb(":memory:");
  const streamFn = async ({ system, mode, onText }) => {
    const isFix = String(system).startsWith("You fix the mistakes");
    const text = isFix ? fixText : answer + META;
    if (!isFix) onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 100, output_tokens: 20 } };
  };
  const reviewCreateFn = async (p) => ({ content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 10, output_tokens: 1 } });
  const server = createApp(store, { streamFn, reviewCreateFn }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const call = async (p, b) => {
    const r = await fetch(base + p, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(b || {}) });
    return (r.headers.get("content-type") || "").includes("json") ? r.json() : r.text();
  };
  try {
    const s = await call("/api/students", { name: "Ana", settings: {} });
    const c = await call(`/api/students/${s.id}/conversations`, {});
    const sse = await call(`/api/conversations/${c.id}/messages`, { text: "Koliko je 7 krat 8 plus 2?" });
    const m = store.listMessages(c.id).at(-1);
    const done = sse.split("\n\n").find((e) => e.startsWith("event: done"));
    return { display: m.display_text, content: JSON.stringify(m.api_content), done: done ? JSON.parse(done.slice(done.indexOf("data: ") + 6)) : null };
  } finally {
    server.close();
  }
}

test("AUDIT-122: v aplikaciji je napačna trditev prečrtana v prikazu in zgodovini, gumbi ostanejo", async () => {
  const answer = R`Najprej pomnožimo. Torej $7 \cdot 8 = 54$.` + '\n\nKaj narediš zdaj?\n<<IZBIRE ["Prištejem", "Ne vem"]>>';
  const r = await run(answer, R`WRONG: Torej $7 \cdot 8 = 54$.` + "\n" + R`Popravek: $7 \cdot 8 = 56$.`);
  assert.match(r.display, /~~Torej \$7 \\cdot 8 = 54\$\.~~\n\n> \*\*Popravek:\*\* \$7 \\cdot 8 = 56\$\.\n\nKaj narediš zdaj\?/);
  assert.match(r.content, /~~Torej \$7 \\\\cdot 8 = 54\$\.~~/);
  assert.match(r.content, /IZBIRE/);
  assert.deepEqual(r.done?.choices, ["Prištejem", "Ne vem"]);
  // izbira s številom je lahko zgrajena na napačni vrednosti: gumbov ni, tudi v zgodovini ne (pregled #1268)
  const num = await run(R`Najprej pomnožimo. Torej $7 \cdot 8 = 54$.` + '\n\nKaj narediš zdaj?\n<<IZBIRE ["Prištejem 2", "Ne vem"]>>', R`WRONG: Torej $7 \cdot 8 = 54$.` + "\n" + R`Popravek: $7 \cdot 8 = 56$.`);
  assert.match(num.display, /~~Torej/);
  assert.doesNotMatch(num.content, /IZBIRE/);
  assert.ok(!num.done?.choices?.length);
});

test("AUDIT-122: brez citata ostane stari način (popravek na koncu, brez gumbov)", async () => {
  const answer = R`Najprej pomnožimo. Torej $7 \cdot 8 = 54$.` + '\n\nKaj narediš zdaj?\n<<IZBIRE ["Prištejem 2", "Ne vem"]>>';
  const r = await run(answer, R`Popravek: $7 \cdot 8 = 56$.`);
  assert.doesNotMatch(r.display, /~~/);
  assert.match(r.display, /Kaj narediš zdaj\?[\s\S]*> \*\*Popravek:\*\*/);
  assert.doesNotMatch(r.content, /IZBIRE/);
  assert.ok(!r.done?.choices?.length);
});

test("AUDIT-122: pregled #1268 – formule, koda, povezave, meje besed in oblike vrstice WRONG", () => {
  for (const [t, q] of [
    ["Koda:\n```python\nx = 10  # napacno\n\nprint(x)\n```", "x = 10  # napacno"],
    ["Torej:\n\n$$x^2 = 16$$\n\nKonec.", "x^2 = 16"],
    ["Velja $$a = 5$$ in b je 7.", "5$$ in b je 7"],
    ["Torej \\(x = 3\\) velja.", "x = 3"],
    ["Rezultat je 125 kg.", "je 12"],
    ["To je *res pomembno* in x je 5.", "pomembno* in x je 5"],
    ["a(b je 5) ok", "(b je 5)"],
    ["Glej [zakon gravitacije](u) ki pravi 5.", "gravitacije](u) ki pravi 5"],
    ["Uporabi `print(x je 5)` zdaj.", "print(x je 5)"],
  ])
    assert.equal(applyFix(t, BLOK, [q]), null, q);
  assert.equal(applyFix("Zato je $x = 3$ in konec.", BLOK, ["Zato je $x = 3$"]), "~~Zato je $x = 3$~~ in konec." + BLOK);
  for (const f of ["Wrong: x je 5\nPopravek: y", "- WRONG: x je 5\nPopravek: y", "WRONG 1: x je 5\nPopravek: y", "1. WRONG: x je 5\nPopravek: y"]) {
    assert.deepEqual(fixQuotes(f), ["x je 5"], f);
    assert.equal(fixBlock(f), "\n\n> **Popravek:** y", f);
  }
  assert.equal(fixBlock("WRONG: x je 5"), null);
});

test("AUDIT-122: gumbi ostanejo le, ko napaka ni v vprašanju in izbire nimajo števil ali formul", () => {
  assert.equal(fixKeepsChoices("A je 5.\n\nKaj zdaj?", ["A je 5."], ["Seštejem", "Ne vem"]), true);
  assert.equal(fixKeepsChoices("Zato je $x = 3$.\n\nKoliko je $x^2$?", ["Zato je $x = 3$."], ["9", "16"]), false);
  assert.equal(fixKeepsChoices("Uvod.\n\nKaj je A? A je 5.", ["A je 5."], ["Ne vem"]), false);
  assert.equal(fixKeepsChoices("A je 5.\n\nKaj zdaj?", ["A je 5."], ["$x$ prenesem"]), false);
});
