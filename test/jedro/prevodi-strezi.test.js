// Prevedeni moduli (server/jedro/prevodi-strezi.js): en modul ima en sam naslov. Drugače zapisana pot (/./, //, /x/../,
// zapolnjena z znaki) ne sme narediti novega vnosa v pomnilniku, število in velikost vnosov pa imata mejo.
import test from "node:test";
import assert from "node:assert/strict";
import { prevedeniModuliPot } from "../../server/jedro/prevodi-strezi.js";

const pot = prevedeniModuliPot({ version: null });
const klic = (naslov) =>
  new Promise((ok, ne) => {
    const glave = {};
    const res = { statusCode: 200, setHeader: (k, v) => (glave[k] = v), status: (s) => ((res.statusCode = s), res), end: (telo) => ok({ status: res.statusCode, telo: telo || Buffer.alloc(0), glave }) };
    pot({ path: naslov, method: "GET", query: { l: "en" }, headers: {} }, res, () => ok({ naprej: true })).catch(ne);
  });

test("en modul ima en vnos, drugače zapisane poti gredo naprej (next)", async () => {
  const prvi = await klic("/preveri-se.js");
  assert.equal(prvi.status, 200);
  assert.ok(prvi.telo.length > 100);
  const { vnosov, bajtov } = pot.stanje();
  assert.equal(vnosov, 1);
  assert.ok(bajtov > prvi.telo.length, "v mejo šteje tudi ključ");
  const dvojniki = ["/./preveri-se.js", "//preveri-se.js", "/x/../preveri-se.js", "/3d/../preveri-se.js", "/%2e/preveri-se.js", "/%2e%2e/preveri-se.js", "/x%5c..%5cpreveri-se.js", "/preveri-se.js%00.js", "/%zz.js"];
  for (let i = 1; i < 60; i++) dvojniki.push(`/${"./".repeat(i)}preveri-se.js`, `${"/".repeat(i + 1)}preveri-se.js`, `/${"x/../".repeat(i)}preveri-se.js`);
  for (const d of dvojniki) assert.deepEqual(await klic(d), { naprej: true }, d);
  assert.deepEqual(pot.stanje(), { vnosov, bajtov });
  await klic("/preveri-se.js");
  await klic("/%70reveri-se.js"); // isti naslov, zapisan s kodo znaka
  assert.deepEqual(pot.stanje(), { vnosov, bajtov });
});

test("neobstoječi moduli in predolge poti ne ostanejo v pomnilniku", async () => {
  const prej = pot.stanje();
  await Promise.all(Array.from({ length: 200 }, (_, i) => klic(`/ni-modula-${i}.js`)));
  assert.deepEqual(await klic(`/${"a".repeat(5000)}.js`), { naprej: true });
  assert.deepEqual(pot.stanje(), prej);
});
