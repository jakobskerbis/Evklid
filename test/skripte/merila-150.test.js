// Register 150 meril kakovosti (docs/kakovost/register-150.csv) in skript scripts/meritve/merila-150.mjs (I-77, 10. 12. 2026).
import test from "node:test";
import assert from "node:assert/strict";
import { register, izmeri, MERILA, beriCsv } from "../../scripts/meritve/merila-150.mjs";

test("register ima 150 meril z enoličnimi ID-ji, smerjo in ciljem", () => {
  const r = register();
  assert.equal(r.length, 150);
  const id = r.map((x) => x["ID merila"]);
  assert.equal(new Set(id).size, 150, "podvojen ID");
  for (const x of r) {
    assert.match(x["ID merila"], /^[A-Z0-9]+-\d+$/, x["ID merila"]);
    assert.ok(["večje je boljše", "manjše je boljše"].includes(x.Smer), `${x["ID merila"]}: smer »${x.Smer}«`);
    assert.ok(x["Ciljno stanje"].trim(), `${x["ID merila"]}: brez cilja`);
    assert.ok(x["Izhodišče (10. 12. 2026)"].trim(), `${x["ID merila"]}: brez izhodišča`);
    assert.match(x.Prioriteta, /^P[0-3]$/, x["ID merila"]);
  }
  // 30 področij po 5 meril
  const podrocja = new Map();
  for (const x of r) podrocja.set(x.Področje, (podrocja.get(x.Področje) || 0) + 1);
  assert.equal(podrocja.size, 30);
  for (const [p, n] of podrocja) assert.equal(n, 5, p);
});

test("skript izmeri vsa svoja merila; merila iz registra revizije smejo biti brez podatka", () => {
  const izid = izmeri();
  assert.equal(izid.length, Object.keys(MERILA).length);
  for (const r of izid) {
    if (["ZK-3", "PRO-1", "PRO-2"].includes(r.id)) continue; // veja review/chatgpt-audit v CI ni nujno dosegljiva
    assert.equal(typeof r.zdaj, "number", `${r.id}: ${r.zdaj}`);
    assert.ok(Number.isFinite(r.zdaj), r.id);
    assert.ok(["boljše", "slabše", "enako"].includes(r.premik), r.id);
  }
  assert.equal(izid.find((r) => r.id === "PRO-4").zdaj, Object.keys(MERILA).length);
});

test("bralnik CSV: narekovaji, vejice in podvojeni narekovaji", () => {
  assert.deepEqual(beriCsv('a,b\n"x, y","re ""z"""\n'), [{ a: "x, y", b: 're "z"' }]);
});
