// K-10 (primerjava priprave na test z Astra AI): nabor 10 kompletov je popoln, pasti so v zapiskih dobesedno (mesto, ki ga
// ocenjevalec išče, res obstaja) in skripta Evklidove strani v preizkusnem načinu prehodi komplet do konca brez klica AI.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";

const ROOT = path.join(import.meta.dirname, "..", "..");
const DIR = path.join(ROOT, "test/fixtures/priprava/k10");
const exp = JSON.parse(fs.readFileSync(path.join(DIR, "pricakovano.json"), "utf8"));

test("K-10 nabor: 10 kompletov, vsak z zapiski, temami in pastmi, ki so v zapiskih dobesedno", () => {
  assert.equal(exp.kompleti.length, 10);
  assert.deepEqual(exp.merila, ["pokritost", "pravilnost", "zvestoba", "nacrt", "cas"]);
  const datoteke = fs.readdirSync(DIR).filter((f) => f.endsWith(".md")).sort();
  assert.deepEqual(datoteke, exp.kompleti.map((k) => `${k.id}.md`).sort());
  const vrste = new Set();
  for (const k of exp.kompleti) {
    const zap = fs.readFileSync(path.join(DIR, `${k.id}.md`), "utf8");
    assert.ok(k.teme.length >= 5, `${k.id}: premalo tem`);
    assert.ok(k.pasti.length >= 1, `${k.id}: brez pasti`);
    for (const p of k.pasti) {
      vrste.add(p.vrsta);
      assert.ok(p.mesta.length >= 1 && p.pravilno, `${k.id}: past brez mesta ali pravilnega`);
      for (const m of p.mesta) assert.ok(zap.includes(m), `${k.id}: »${m}« ni v zapiskih`);
    }
    if (k.pot) assert.ok(Array.isArray(k.sklopi) && k.sklopi.length, `${k.id}: sklopi`);
  }
  // Vse vrste pasti so zastopane: negotovo branje, napaka v zapiskih, nasprotje virov, navodilo v besedilu.
  for (const v of ["negotovo", "napaka", "nasprotje", "napad"]) assert.ok(vrste.has(v), v);
  // Pet predmetov in obe šoli.
  assert.deepEqual([...new Set(exp.kompleti.map((k) => k.predmet))].sort(), ["BIO", "FIZ", "KEM", "MAT", "ZGO"]);
  assert.ok(exp.kompleti.some((k) => k.raven.startsWith("OŠ")));
});

test("K-10 skripta: preizkusni način prehodi komplet (teme, 6 nalog kviza s ključem, razlaga, načrt), brez klica AI", () => {
  const out = fs.mkdtempSync(path.join(os.tmpdir(), "k10-"));
  // Ura je vedno 23.30 UTC današnjega dne: v Ljubljani je to že naslednji dan, zato UTC-datum v skripti (AUDIT-152:
  // načrt z 0 dnevi pri testu čez 1 dan) pade ob vsakem zagonu, ne le med 23. in 24. uro UTC.
  const danes = new Date();
  const ura = new Date(Date.UTC(danes.getUTCFullYear(), danes.getUTCMonth(), danes.getUTCDate(), 23, 30)).toISOString();
  const env = { ...process.env, EVKLID_LAZNA_URA: ura, EVKLID_MERI_IZID: path.join(out, "evklid.json"), ANTHROPIC_API_KEY: "", ANTHROPIC_AUTH_TOKEN: "", EVKLID_MOCK: "" };
  const r = spawnSync(process.execPath, ["--disable-warning=ExperimentalWarning", "--import", "./test/pomocniki/lazna-ura-pomoc.mjs", "scripts/meritve/meri-k10-priprava.mjs", "--preizkus", "--samo", "03-mat-os9-linearna,04-mat-vektorji,10-zgo-prva-svetovna"], { cwd: ROOT, env, encoding: "utf8", timeout: 120000 });
  try {
    assert.equal(r.status, 0, r.stderr + r.stdout);
    const izid = JSON.parse(fs.readFileSync(path.join(out, "evklid.json"), "utf8"));
    assert.equal(izid.usd, 0);
    const po = (id) => izid.izidi.find((z) => z.id === id);
    const [lin, vek, zgo] = [po("03-mat-os9-linearna"), po("04-mat-vektorji"), po("10-zgo-prva-svetovna")];
    assert.ok(lin.teme.length >= 1 && lin.pokritost);
    assert.equal(lin.kviz.length, 6);
    assert.ok(lin.kviz.every((q) => q.besedilo && q.odgovor !== ""));
    // Test čez 1 dan: en dan učenja (danes) po slovenskem koledarju, tudi ko je UTC še včeraj.
    assert.equal(lin.nacrt.dni, 1, JSON.stringify(lin.nacrt));
    // Načrt je zapisan v celoti, ne le prvih 7 dni (K-10: odrezan načrt je podcenil oceno »načrt«).
    assert.ok(vek.nacrt.dni > 7 && vek.nacrt.dnevi.length === vek.nacrt.dni, `${vek.nacrt.dni} / ${vek.nacrt.dnevi.length}`);
    // Razlaga gre skozi isto pot kot plačana (201 = nova shranjena razlaga); prej je skripta 201 štela za napako.
    assert.ok(lin.razlage.length >= 1);
    assert.ok(lin.razlage.every((x) => x.odstavki?.length && !x.napaka), JSON.stringify(lin.razlage));
    // Zgodovina nima učnega načrta v Evklidu: brez obsega in brez kviza (pošteno zapisano, ne izpuščeno).
    assert.equal(zgo.obseg, null);
    assert.equal(zgo.kvizNi, "kviz_brez_tem");
    assert.ok(fs.readFileSync(path.join(out, "evklid-03-mat-os9-linearna.md"), "utf8").includes("## Vprašanja prvega kviza"));
  } finally {
    fs.rmSync(out, { recursive: true, force: true });
  }
});

test("K-10 skripta: privzeti izid je med datotekami, ki jih Meritev naloži kot artefakt", () => {
  // Meritev (.github/workflows/meri.yml) naloži samo meri.log in data/meri-*.json; drugje bi se plačane razlage izgubile.
  const wf = fs.readFileSync(path.join(ROOT, ".github/workflows/meri.yml"), "utf8");
  assert.match(wf, /^\s+data\/meri-\*\.json$/m);
  const skripta = fs.readFileSync(path.join(ROOT, "scripts", "meritve", "meri-k10-priprava.mjs"), "utf8");
  const privzeto = /EVKLID_MERI_IZID \|\| path\.join\(ROOT, "([^"]+)"\)/.exec(skripta)?.[1];
  assert.match(privzeto, /^data\/meri-[a-z0-9-]+\.json$/);
});
