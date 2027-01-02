// AUDIT-307: manjše napake v razvojnih orodjih (katalog pol RIC, zlati nabor, meritev hitrosti).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { primerjaj } from "../../scripts/meritve/zlati-nabor-ocena.mjs";

const ROOT = path.join(import.meta.dirname, "..", "..");
const env = { ...process.env };
delete env.NODE_TEST_CONTEXT;
const node = (args) => spawnSync(process.execPath, args, { cwd: ROOT, env, encoding: "utf8", timeout: 60000 });

// pole-ric.js --dry z lažnim fetch: ena stran mature z dvema polama; HEAD druge pole vrne podane kode po vrsti.
function poleRic(kode) {
  const html = '<li class="exam-item"><div class="exam-name"><span>spomladanski izpitni rok 2025</span></div><div class="exam-text"><a href="/mma/p1">Izpitna pola 1</a> <a href="/mma/p2">Izpitna pola 2</a></div></li>';
  const lazni = `const kode = ${JSON.stringify(kode)};
    globalThis.fetch = async (url, o) => {
      if (o?.method !== "HEAD") return new Response(url.includes("splosna-matura/predmeti/fizika") ? ${JSON.stringify(html)} : "");
      return new Response(null, { status: url.endsWith("p2") ? (kode.length > 1 ? kode.shift() : kode[0]) : 200 });
    };`;
  return node(["--import", `data:text/javascript,${encodeURIComponent(lazni)}`, "scripts/vsebina/pole-ric.js", "--dry"]);
}

test("AUDIT-307: katalog pol – začasni 503 se ponovi, trajni ustavi zapis, 404 izpusti (komentar 7865225685)", () => {
  const zacasni = poleRic([503, 200]);
  assert.equal(zacasni.status, 0, zacasni.stderr);
  assert.match(zacasni.stdout, /2 povezav, 0 ni več/);
  const trajni = poleRic([503]);
  assert.notEqual(trajni.status, 0, trajni.stdout);
  assert.match(trajni.stderr, /mma\/p2 \(503\)/);
  const ni = poleRic([404]);
  assert.equal(ni.status, 0, ni.stderr);
  assert.match(ni.stdout, /2 povezav, 1 ni več/);
});

test("AUDIT-307: zlati nabor – zapisi porabe niso klici, primerjava opozori na model brez zapisa (komentar 7936849661)", () => {
  const izid = [{ id: "a", koncna: { merila: { rezultat: "DA" }, pedagogika: 8 } }];
  const z = (pregled, klici) => ({ nacin: "think", pregled, klici, izid });
  const prej = z("m1", { "m1 preverjanje": 1 });
  const brez = primerjaj(prej, z("m2", { "m1 chat": 1 }));
  assert.equal(brez.brezPregleda, true);
  assert.equal(brez.opozorila.length, 2);
  const drug = primerjaj(prej, z("m2", { "m2 preverjanje-sola": 1 }));
  assert.equal(drug.brezPregleda, false);
  assert.equal(drug.opozorila.length, 1);
  assert.deepEqual(primerjaj(prej, prej).opozorila, []);
  const skripta = fs.readFileSync(path.join(ROOT, "scripts/meritve/meri-zlati-nabor.mjs"), "utf8");
  assert.match(skripta, /Zapisi porabe po modelu: \$\{JSON/);
});

test("AUDIT-307: meri-hitrost.cjs se uvozi brez Playwrighta (komentar 7938155315)", () => {
  const r = node([
    "-e",
    `const M = require("node:module"); const r = M._resolveFilename;
     M._resolveFilename = function (ime, ...a) { if (ime === "playwright") throw new Error("Cannot find module 'playwright'"); return r.call(this, ime, ...a); };
     require(${JSON.stringify(path.join(ROOT, "scripts/meritve/meri-hitrost.cjs"))});`,
  ]);
  assert.equal(r.status, 0, r.stderr);
});
