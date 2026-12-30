// Samodejni pregled (scripts/preveri-aplikacijo.cjs) po kliku počaka na pravi pogled (jePogled, do 8 s). Enkratno branje
// po stalnih 500 ms je na počasnem GitHubovem računalniku padlo brez napake v aplikaciji (PR #1664).
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const src = readFileSync(new URL("../../scripts/preveri-aplikacijo.cjs", import.meta.url), "utf8");

test("pregled aplikacije nikjer ne sodi pogleda po enem samem branju", () => {
  const enkrat = src.split("\n").flatMap((v, i) => (/\(await currentView\(p\)\) !==|= await currentView\(p\)/.test(v) ? [`${i + 1}: ${v.trim()}`] : []));
  assert.deepEqual(enkrat, [], "namesto tega: !(await jePogled(p, \"view-…\"))");
});

test("jePogled: počaka na pogled, ki pride pozneje, in odneha, ko ga ni", async () => {
  const vrstica = src.split("\n").find((v) => v.startsWith("const jePogled = "));
  let pogled = "view-exams";
  const jePogled = new Function("currentView", `${vrstica}\nreturn jePogled;`)(async () => pogled);
  let cakanj = 0;
  const p = { waitForTimeout: async () => void (++cakanj === 3 && (pogled = "view-chat")) };
  assert.equal(await jePogled(p, "view-chat"), true);
  assert.equal(cakanj, 3);
  assert.equal(await jePogled(p, "view-chat"), true, "pravi pogled takoj, brez čakanja");
  assert.equal(cakanj, 3);
  assert.equal(await jePogled(p, "view-path", Date.now() - 1), false);
});
