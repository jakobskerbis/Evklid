// Slepi nabor test/fixtures/slepi-matura-koraki.json je ločen od razvoja (MAT-18, 17. 12. 2026): bere ga le meritev
// scripts/meritve/pokritost-sodbe.mjs, datoteka je zamrznjena (sha256), besedila slepih korakov ne smejo biti v kodi ali testih.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";

const koren = new URL("../../", import.meta.url).pathname;
const NABOR = "test/fixtures/slepi-matura-koraki.json";
const SHA = "f32cf13852d09a0d82d77c5c3f67fb49003d4977c42e425d8e0c572fb0193ecd";
// AUDIT-184 (#1435, združen 10. 12. ob 5.10, pred nastankom slepega nabora): učbeniški x² − 5x + 6 z D = 1
const STAREJSI = new Set([
  "test/preverjanje/audit-184-naloga.test.js|D = 25 - 24 = 1",
  // datoteka niti jedra (#1457); javljeno niti 17. 12., naj zamenja števila
  "test/preverjanje/jedro-predloge.test.js|5/8 · 4/7 = 20/56 = 5/14",
]);
const DOVOLJENI = new Set([NABOR, "scripts/meritve/pokritost-sodbe.mjs", "test/preverjanje/slepi-nabor-locen.test.js"]);

function datoteke(dir, out = []) {
  for (const e of fs.readdirSync(path.join(koren, dir), { withFileTypes: true })) {
    const rel = path.join(dir, e.name);
    if (e.isDirectory()) datoteke(rel, out);
    else if (/\.(?:m?js|cjs|json|py)$/.test(e.name)) out.push(rel);
  }
  return out;
}

test("slepi nabor je zamrznjen (sha256)", () => {
  const h = crypto.createHash("sha256").update(fs.readFileSync(path.join(koren, NABOR))).digest("hex");
  assert.equal(h, SHA, "slepi nabor se ne spreminja; nov slepi nabor dobi novo datoteko in nov protokol");
});

test("slepi nabor bere le meritev; naloga s korakom slepega primera ni v kodi ali testih", () => {
  const { primeri } = JSON.parse(fs.readFileSync(path.join(koren, NABOR), "utf8"));
  // par naloga + korak (kratki šolski zapisi, kot »D = 25 - 24 = 1«, so lahko v testih neodvisno od slepega nabora)
  // pomišljaji in nedeljivi presledki enotno, da prepis z drugim znakom ne uide
  const enotno = (x) => String(x).replace(/[−–—]/g, "-").replace(/[\u00a0\u202f]/g, " ");
  const pari = primeri.map((p) => [enotno(p.naloga || "").replace(/\$/g, "").trim(), enotno(p.ucenec || "").trim()]).filter(([n, u]) => n.length >= 15 && u.length >= 5);
  const vse = [...datoteke("server"), ...datoteke("test"), ...datoteke("scripts")].filter((f) => !DOVOLJENI.has(f) && !f.startsWith("test/fixtures/"));
  const sklici = [], kopije = [];
  for (const f of vse) {
    const s = enotno(fs.readFileSync(path.join(koren, f), "utf8"));
    if (s.includes("slepi-matura-koraki")) sklici.push(f);
    // dolg, značilen korak (≥ 20 znakov) kjer koli, tudi ob prepisani nalogi (»r² = 1,21, r = 1,1, p = 10 %«)
    for (const [, u] of pari) if (u.length >= 20 && s.includes(u) && !STAREJSI.has(`${f}|${u}`)) kopije.push(`${f}: ${u.slice(0, 40)}`);
    // naloga in korak blizu skupaj (isti primer v testu), razen znanih učbeniških primerov, starejših od slepega nabora
    for (const [n, u] of pari) {
      for (let i = s.indexOf(n); i >= 0; i = s.indexOf(n, i + 1)) {
        const okno = s.slice(Math.max(0, i - 300), i + n.length + 300);
        if (okno.includes(u) && !STAREJSI.has(`${f}|${u}`)) { kopije.push(`${f}: ${n.slice(0, 40)} | ${u.slice(0, 30)}`); break; }
      }
    }
  }
  assert.deepEqual(sklici, [], "slepi nabor sme brati le scripts/meritve/pokritost-sodbe.mjs");
  assert.deepEqual(kopije, [], "naloga s korakom slepega primera je prepisana v kodo ali test");
});
