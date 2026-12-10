// Meritev inštruktorja brez kredita API (scripts/meritve/meri-brez-api.mjs, j 10. 12. 2026): teče brez ključa, ne plača
// ničesar, da enak izid ob ponovitvi in primerja s prejšnjim izidom s smerjo merila.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";

const skripta = "scripts/meritve/meri-brez-api.mjs";
const env = { ...process.env, ANTHROPIC_API_KEY: "sk-ne-sme-biti-uporabljen", ANTHROPIC_AUTH_TOKEN: "ne-sme-biti-uporabljen", GITHUB_ACTIONS: "" };
const zagon = (...a) => spawnSync(process.execPath, [skripta, ...a], { env, encoding: "utf8", timeout: 120000 });

test("meri-brez-api: 0 $, ponovljivo, primerjava s smerjo, brez lažnih opomb", () => {
  const d = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-brez-api-test-"));
  try {
    const a = path.join(d, "a.json"), b = path.join(d, "b.json");
    const r1 = zagon("--nabori", "koraki,matura", "--najvec", "16", "--json", a);
    assert.equal(r1.status, 0, r1.stderr + r1.stdout);
    assert.match(r1.stdout, /plačano 0\.0000 \$/, "ključ API v okolju se ne uporabi");
    const j = JSON.parse(fs.readFileSync(a, "utf8"));
    assert.equal(j.vrstice.length, 32, "16 korakov × 2 nadomestna inštruktorja");
    assert.ok(j.vrstice.every((r) => r.ok), "vsak korak dobi odgovor");
    assert.ok(j.vrstice.some((r) => r.ponovni > 0), "koda vsaj enkrat zahteva ponovni odgovor (sodba je prezrta)");
    const s = j.povzetek.skupaj;
    assert.deepEqual(s.lazniAlarmi.v[0], 0);
    assert.deepEqual(s.laznePotrditve.v[0], 0);
    assert.equal(s.napacniUjeti.smer, "večje je boljše");
    const r2 = zagon("--nabori", "koraki,matura", "--najvec", "16", "--json", b, "--primerjaj", a);
    assert.equal(r2.status, 0, r2.stderr);
    assert.match(r2.stdout, /\| merilo \| smer \| cilj \| prej \| zdaj \|/);
    const ms0 = (x) => JSON.stringify(JSON.parse(fs.readFileSync(x, "utf8")).vrstice.map((r) => ({ ...r, ms: 0 })));
    assert.equal(ms0(a), ms0(b), "isti izid ob ponovitvi");
  } finally {
    fs.rmSync(d, { recursive: true, force: true });
  }
});

test("meri-brez-api: neznan argument ali stikalo konča brez meritve", () => {
  assert.equal(zagon("--kar-tako").status, 1);
  assert.equal(zagon("--vklopi", "neobstojece").status, 1);
});
