// AUDIT-307: ponovitev padlih testov v CI (scripts/preverjanje/padli-testi.mjs, testi.yml, datumi-nocni.yml). Koraka iz
// delovnih tokov tečeta na umetnih testih v začasni mapi; datumski korak brez libfaketime (navidezni čas je le
// spremenljivka NAVIDEZNO, po kateri umetni test pade).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { preberi, nepotrjeni } from "../../scripts/preverjanje/padli-testi.mjs";

const ROOT = path.join(import.meta.dirname, "..", "..");
const skip = process.platform === "win32" && "koraka delovnih tokov sta v bashu";
const mape = [];
test.after(() => mape.forEach((d) => fs.rmSync(d, { recursive: true, force: true })));

// Vsebina »run: |« koraka z danim imenom (brez zamika).
function korak(tok, ime) {
  const vrstice = fs.readFileSync(path.join(ROOT, ".github/workflows", tok), "utf8").split("\n");
  let i = vrstice.findIndex((v) => v.trim() === `- name: ${ime}`);
  assert.ok(i >= 0, `${tok}: ni koraka »${ime}«`);
  while (vrstice[i].trim() !== "run: |") i++;
  const zamik = vrstice[i].indexOf("run:") + 2;
  const out = [];
  for (const v of vrstice.slice(i + 1)) {
    if (v.trim() && v.search(/\S/) < zamik) break;
    out.push(v.slice(zamik));
  }
  return out.join("\n");
}

// Umetni testi: trajni, datumski (pade le ob NAVIDEZNO) in prehodni (pade le prvič).
const PREAMBULA = `const { test } = require("node:test"); const fs = require("node:fs");
const trajni = () => test("trajni", () => { throw new Error("vedno"); });
const datumski = () => test("datumski", () => { if (process.env.NAVIDEZNO) throw new Error("datum"); });
const prehodni = () => test("prehodni", () => { if (!fs.existsSync(__filename + ".ze")) { fs.writeFileSync(__filename + ".ze", ""); throw new Error("prvič"); } });
`;

function pozeni(skripta, datoteke, env = {}) {
  const d = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-padli-"));
  mape.push(d);
  fs.mkdirSync(path.join(d, "test/pomoc"), { recursive: true });
  fs.mkdirSync(path.join(d, "scripts/preverjanje"), { recursive: true });
  fs.copyFileSync(path.join(ROOT, "scripts/preverjanje/padli-testi.mjs"), path.join(d, "scripts/preverjanje/padli-testi.mjs"));
  const vstopne = Object.keys(datoteke).filter((f) => /\.test\.m?js$/.test(f));
  for (const s of ["scripts/razdeli-teste.mjs", "scripts/preverjanje/navidezni-datumi.mjs"]) fs.writeFileSync(path.join(d, s), `console.log(${JSON.stringify(vstopne.join(" "))});\n`);
  for (const [f, koda] of Object.entries(datoteke)) fs.writeFileSync(path.join(d, f), f.endsWith(".mjs") ? koda : PREAMBULA + koda);
  const cisto = { ...process.env, TEST_ZASTAVICE: "--test-timeout=60000 --test-force-exit", GITHUB_OUTPUT: path.join(d, "izhod"), GITHUB_STEP_SUMMARY: path.join(d, "povzetek"), ...env };
  delete cisto.NODE_TEST_CONTEXT; // sicer notranji node --test poroča zunanjemu
  delete cisto.NAVIDEZNO;
  delete cisto.PADLI_ZAPIS;
  const r = spawnSync("bash", ["-e", "-c", skripta], { cwd: d, env: cisto, encoding: "utf8", timeout: 90000 });
  const beri = (f) => (fs.existsSync(path.join(d, f)) ? fs.readFileSync(path.join(d, f), "utf8") : "");
  return { status: r.status, izpis: r.stdout + r.stderr, izhod: beri("izhod"), povzetek: beri("povzetek") };
}

const testiKorak = () => korak("testi.yml", "Testi (kot npm test)").replaceAll("${{ matrix.del }}", "1");
const POMOZNA = (kaj) => ({ "test/pomoc/p.js": `module.exports = () => ${kaj}();`, "test/a.test.js": `require("./pomoc/p.js")();` });

test("AUDIT-307: trajni padec v pomožni datoteki ostane rdeč ob nestabilnem drugje (komentar 7920466550)", { skip }, () => {
  const r = pozeni(testiKorak(), { ...POMOZNA("trajni"), "test/b.test.js": "prehodni();" });
  assert.notEqual(r.status, 0, r.izpis);
  assert.match(r.izpis, /Ponovitev \(1x\) padlih testov: test\/a\.test\.js test\/b\.test\.js/);
});

test("AUDIT-307: nestabilen test iz pomožne datoteke se ponovi in uspe (komentar 7920466550)", { skip }, () => {
  const r = pozeni(testiKorak(), POMOZNA("prehodni"));
  assert.equal(r.status, 0, r.izpis);
  assert.match(r.izhod, /ponovljeno=true/);
  const trajno = pozeni(testiKorak(), POMOZNA("trajni"));
  assert.notEqual(trajno.status, 0, trajno.izpis);
});

test("AUDIT-307: test iz pomožne datoteke, ki je v ponovitvi preskočen, ni potrjen (pregled #1641)", { skip }, () => {
  const r = pozeni(testiKorak(), {
    "test/pomoc/p.js": `module.exports = () => test("p", (t) => { if (fs.existsSync(__filename + ".ze")) return t.skip(); fs.writeFileSync(__filename + ".ze", ""); throw new Error("prvič"); });`,
    "test/a.test.js": `require("./pomoc/p.js")();`,
  });
  assert.notEqual(r.status, 0, r.izpis);
  assert.match(r.izpis, /v ponovitvi niso izvedli in uspeli: p/);
});

test("AUDIT-307: nočni datumi primerjajo teste, ne le datotek (komentar 7891996543)", { skip }, () => {
  const skripta = korak("datumi-nocni.yml", "Testi z navideznim datumom")
    .replace(/^LIB=.*$/m, "LIB=x")
    .replace(/^navidezno\(\) .*$/m, 'navidezno() { NAVIDEZNO=1 "$@"; }');
  const env = { CAS: new Date().toISOString().slice(0, 10) + " 12:00:00", IME: "test", DEL: "1", DELOV: "1", ARTEFAKT: "x" };
  const tek = (datoteke) => pozeni(skripta, datoteke, env);
  const obe = tek({ "test/a.test.js": "datumski(); trajni();" });
  assert.equal(obe.status, 1, obe.izpis);
  assert.match(obe.povzetek, /Napaka zaradi datuma.*test\/a\.test\.js/);
  assert.match(obe.povzetek, /test\/a\.test\.js \(datumski\)/);
  assert.doesNotMatch(obe.povzetek, /trajni/);
  const vPomozni = tek({ ...POMOZNA("datumski"), "test/b.test.js": "trajni();" });
  assert.equal(vPomozni.status, 1, vPomozni.izpis);
  assert.match(vPomozni.povzetek, /test\/a\.test\.js test\/pomoc\/p\.js \(datumski\)|test\/pomoc\/p\.js \(datumski\)/);
  const nedatumska = tek({ "test/a.test.js": "trajni();" });
  assert.equal(nedatumska.status, 0, nedatumska.izpis);
  assert.equal(nedatumska.povzetek, "");
  // datumska napaka zunaj testov ob trajnem padcu v isti datoteki (pregled #1641)
  for (const koda of [`throw new Error("vrh");`, "process.exit(1);", `setTimeout(() => process.kill(process.pid, "SIGKILL"), 400); test("caka", () => new Promise((r) => setTimeout(r, 3000)));`, `require("node:test").after(() => { throw new Error("kljuka"); });`]) {
    const zunaj = tek({ "test/a.test.js": `trajni(); if (process.env.NAVIDEZNO) { ${koda} }` });
    assert.equal(zunaj.status, 1, koda + zunaj.izpis);
    assert.match(zunaj.povzetek, /test\/a\.test\.js \(napaka zunaj testov\)/, koda);
  }
  const modul = tek({ "test/a.test.mjs": `import { test } from "node:test"; test("trajni", () => { throw new Error("vedno"); }); if (process.env.NAVIDEZNO) throw new Error("vrh");` });
  assert.equal(modul.status, 1, modul.izpis);
  assert.match(modul.povzetek, /test\/a\.test\.mjs \(napaka zunaj testov\)/);
  for (const koda of [`throw new Error("vrh");`, `process.kill(process.pid, "SIGKILL");`]) {
    const vedno = tek({ "test/a.test.js": `trajni(); ${koda}` });
    assert.equal(vedno.status, 0, koda + vedno.izpis);
  }
  assert.equal(tek({ "test/a.test.js": "prehodni();" }).status, 0);
  assert.equal(tek(POMOZNA("prehodni")).status, 0);
});

test("AUDIT-307: poročilo brez konca ali nepotrjen test iz pomožne datoteke ne da zelenega", () => {
  const z = (...v) => v.map((x) => JSON.stringify(x)).join("\n");
  const a = path.resolve("test/a.test.js");
  const t = { izid: "padec", ime: "t", datoteka: path.resolve("test/pomoc.js"), vrstica: 1, stolpec: 1 };
  const izhodi = z({ datoteka: a, koda: 1 });
  assert.throws(() => preberi(z(t), izhodi, ["test/a.test.js"]), /ni popolno/);
  const prvi = preberi(z(t, { konec: true }), izhodi, ["test/a.test.js"]);
  assert.deepEqual(prvi.datoteke, ["test/a.test.js"]);
  const prazna = preberi(z({ konec: true }), "", ["test/a.test.js"]);
  assert.deepEqual(nepotrjeni(prvi, prazna, ["test/a.test.js"]), ["t"]);
  const uspela = preberi(z({ ...t, izid: "uspeh" }, { konec: true }), "", ["test/a.test.js"]);
  assert.deepEqual(nepotrjeni(prvi, uspela, ["test/a.test.js"]), []);
});

test("AUDIT-307: padec kljuke, napaka ob nalaganju, izhod procesa, časovna meja in # TODO", { skip }, () => {
  const r = pozeni(
    `PADLI_ZAPIS=p.jsonl.izhodi node --import=./scripts/preverjanje/padli-testi.mjs --test --test-timeout=2000 --test-force-exit --test-reporter=./scripts/preverjanje/padli-testi.mjs --test-reporter-destination=p.jsonl test/*.test.js >/dev/null 2>&1 || true
     node scripts/preverjanje/padli-testi.mjs datoteke p.jsonl test/*.test.js`,
    {
      "test/kljuka.test.js": `const { after } = require("node:test"); after(() => { throw 1; }); test("ok", () => {});`,
      "test/skupina.test.js": `require("node:test").describe("s", () => { throw 1; });`,
      "test/nalaganje.test.js": `throw new Error("ob nalaganju");`,
      "test/izhod.test.js": `test("x", () => { process.exit(1); });`,
      "test/visi.test.js": `test("x", () => new Promise((r) => setTimeout(r, 100000)));`,
      "test/todo.test.js": `test("t", { todo: true }, () => { throw 1; });`,
      "test/v.test.js": `test("ok", () => {});`,
    },
  );
  assert.equal(r.status, 0, r.izpis);
  assert.deepEqual(r.izpis.trim().split("\n"), ["test/izhod.test.js", "test/kljuka.test.js", "test/nalaganje.test.js", "test/skupina.test.js", "test/visi.test.js"]);
});

test("AUDIT-307: dolgo poročilo je popolno tudi z --test-force-exit, padec na koncu ne izgine (pregled #1641)", { skip }, () => {
  const veliko = `for (let i = 0; i < 400; i++) test("t" + i + "x".repeat(200), () => {});`;
  for (const konec of [`require("node:test").after(() => { throw new Error("kljuka"); });`, "trajni();"]) {
    const r = pozeni(testiKorak(), { "test/a.test.js": konec.startsWith("require") ? konec + veliko : veliko + konec });
    assert.notEqual(r.status, 0, konec);
    assert.match(r.izpis, /^# pass 400$|^# pass 401$/m, konec);
  }
});
