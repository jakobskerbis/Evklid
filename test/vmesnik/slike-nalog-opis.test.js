// AUDIT-302: opis številske premice za bralnik zaslona pove iste podatke kot slika (kje je krožec, ali je poln, katera
// stran je označena). Prej so imele štiri različne slike isti opis »Številska premica z označeno rešitvijo«.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import SL from "../../public/i18n/sl.js";
import { LIVE_UI_LANGUAGES } from "../../public/i18n/languages.js";
import { generateTask } from "../../server/practice/index.js";

globalThis.document ||= { documentElement: {}, addEventListener() {}, getElementById: () => null, querySelectorAll: () => [] };
const { dodajSlovenscino } = await import("../../public/i18n-osnova.js");
dodajSlovenscino(SL);
const { figureSvg } = await import("../../public/slike-nalog.js");
const opis = (f) => /role="img" aria-label="([^"]*)"/.exec(figureSvg(f))[1];

test("AUDIT-302: opis številske premice loči vse štiri slike", () => {
  const f = (x0, dir, closed) => opis({ type: "numberline", x0, dir, closed });
  assert.equal(f(2, -1, true), "Številska premica: pri 2 je poln krožec, označeno je levo od njega");
  assert.equal(f(2, 1, false), "Številska premica: pri 2 je prazen krožec, označeno je desno od njega");
  assert.equal(f(-3, 1, true), "Številska premica: pri −3 je poln krožec, označeno je desno od njega");
  // naloge iz prijave: isto besedilo, štirje različni odgovori, štirje opisi
  const opisi = [11, 33, 112, 215].map((seme) => opis(generateTask("MAT-OS-9/linearne-neenacbe", 2, seme, "sl").figure));
  assert.equal(new Set(opisi).size, 4, opisi.join("\n"));
});

test("AUDIT-302: opis je v vseh živih jezikih in ima mesto za število", () => {
  for (const jezik of LIVE_UI_LANGUAGES) {
    const d = jezik === "sl" ? SL : JSON.parse(fs.readFileSync(new URL(`../../public/i18n/ui/${jezik}.json`, import.meta.url), "utf8"));
    const v = ["task.lineClosedLeft", "task.lineClosedRight", "task.lineOpenLeft", "task.lineOpenRight"].map((k) => d[k]);
    assert.equal(new Set(v).size, 4, jezik);
    for (const x of v) assert.match(x, /\{x\}/, jezik);
  }
});
