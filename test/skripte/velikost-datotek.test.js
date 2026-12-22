// Varovalo velikosti datotek (j 9. 12. 2026: »Zmanjšaj vse večje datoteke, če bo to kaj izboljšalo«; načrt
// https://claude.ai/artifact/SFoFKPPyKfxuDjQ9aBEin2). Velike datoteke so težke za pregled in recenzijo, zato:
//  - nova datoteka s kodo ima največ MEJA vrstic;
//  - datoteke, ki so bile 9. 12. večje (velikost-meje.json), ne smejo rasti; ko se zmanjšajo, se zmanjša tudi meja.
// Izjeme so podatki v obliki kode (generatorji nalog, slovarji, 3D modeli, paketi pojmov iger, predmetniki fakultet)
// ter knjižnice tretjih oseb. Če nova koda res mora v veliko datoteko, jo daj v nov modul ob njej; le izjemoma
// zvišaj mejo v velikost-meje.json in v opisu PR napiši zakaj.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { gitDatoteke } from "../../scripts/premakni.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
export const MEJA = 1500;
const KODA = /\.(m?js|cjs|tsx?)$/;
export const IZJEME = /(^|\/)(node_modules|vendor)\/|\.min\.js$|^server\/vsebina\/university-extra\.js$|^server\/practice\/generators\/|^public\/i18n\/|^public\/3d\/modeli\/|^public\/games\/subjects\/|^mobile\//;
const MEJE_POT = path.join(ROOT, "test", "skripte", "velikost-meje.json");
// Ko se velika datoteka zmanjša za vsaj toliko vrstic, test zahteva nižjo mejo (da ne zraste nazaj).
const ZNIZAJ_PRI = 50;

export const vrstic = (src) => (src === "" ? 0 : src.split("\n").length - (src.endsWith("\n") ? 1 : 0));

export function preveriVelikosti(datoteke, beri, meje) {
  const napake = [];
  const obstaja = new Set(datoteke);
  for (const f of datoteke) {
    if (!KODA.test(f) || IZJEME.test(f)) continue;
    const n = vrstic(beri(f));
    const m = meje[f];
    if (m === undefined) {
      if (n > MEJA) napake.push(`${f}: ${n} vrstic (nova datoteka največ ${MEJA}; razdeli jo v module)`);
    } else if (n > m) {
      napake.push(`${f}: ${n} vrstic, meja ${m} (velika datoteka ne sme rasti; novo kodo daj v nov modul ob njej)`);
    } else if (n <= m - ZNIZAJ_PRI) {
      napake.push(`${f}: zmanjšana na ${n} vrstic; v test/skripte/velikost-meje.json znižaj mejo z ${m} na ${n > MEJA ? n : "(izbriši vrstico)"}`);
    }
  }
  for (const f of Object.keys(meje)) if (!obstaja.has(f)) napake.push(`${f}: v velikost-meje.json, a datoteke ni (premik ali izbris: popravi ključ)`);
  return napake;
}

test("velikost: nova koda največ 1.500 vrstic na datoteko, velike datoteke ne rastejo", () => {
  const meje = JSON.parse(fs.readFileSync(MEJE_POT, "utf8"));
  const napake = preveriVelikosti(gitDatoteke(ROOT), (f) => fs.readFileSync(path.join(ROOT, f), "utf8"), meje);
  assert.deepEqual(napake, []);
});

test("velikost: pravila varovala na primerih", () => {
  const vsebina = { "a/nova.js": "x\n".repeat(MEJA + 1), "a/mala.js": "x\n".repeat(10), "a/velika.js": "x\n".repeat(2001), "a/manjsa.js": "x\n".repeat(1900), "server/practice/generators/g.js": "x\n".repeat(9000), "a/podatki.json": "x\n".repeat(9000) };
  const meje = { "a/velika.js": 2000, "a/manjsa.js": 2000, "a/ni.js": 1800 };
  const napake = preveriVelikosti(Object.keys(vsebina), (f) => vsebina[f], meje);
  assert.equal(napake.length, 4, napake.join("\n"));
  assert.match(napake[0], /^a\/nova\.js: 1501 vrstic \(nova datoteka/);
  assert.match(napake[1], /^a\/velika\.js: 2001 vrstic, meja 2000/);
  assert.match(napake[2], /^a\/manjsa\.js: zmanjšana na 1900 vrstic; .* z 2000 na 1900/);
  assert.match(napake[3], /^a\/ni\.js: v velikost-meje\.json, a datoteke ni/);
  assert.equal(vrstic(""), 0);
  assert.equal(vrstic("a"), 1);
  assert.equal(vrstic("a\nb\n"), 2);
});
