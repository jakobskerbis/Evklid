// DATA-004: meritev pisanja v bazo (scripts/meritve/meri-pisanje.mjs) teče na začasni bazi brez pravih podatkov
// in vrne vsa polja, ki jih navaja zaključno poročilo utrditve strežnika.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const skripta = fileURLToPath(new URL("../../scripts/meritve/meri-pisanje.mjs", import.meta.url));

test("meri-pisanje: kratek krog vrne pisanja, zamik zanke, kopijo, WAL in pomnilnik", () => {
  const mapa = fs.mkdtempSync(path.join(os.tmpdir(), "meri-pisanje-"));
  const izhod = path.join(mapa, "izid.json");
  try {
    const r = spawnSync(
      process.execPath,
      [
        skripta,
        "--koren",
        fileURLToPath(new URL("../..", import.meta.url)),
        "--uporabniki",
        "3",
        "--trajanje",
        "1",
        "--ponovitve",
        "1",
        "--json",
        izhod,
      ],
      { encoding: "utf8", timeout: 60000 },
    );
    assert.equal(r.status, 0, r.stderr);
    const izid = JSON.parse(fs.readFileSync(izhod, "utf8"));
    assert.equal(izid.uporabniki, 3);
    assert.equal(izid.krogi.length, 1);
    const k = izid.krogi[0];
    assert.ok(k.pisanj > 0, "vsaj eno pisanje");
    for (const q of ["p50", "p95", "p99", "najvec"]) assert.ok(k.pisanjeMs[q] >= 0, q);
    assert.ok(k.pisanjeMs.p50 <= k.pisanjeMs.p99 && k.pisanjeMs.p99 <= k.pisanjeMs.najvec);
    assert.equal(k.kopijaPreskocena, null, "kopija se ni preskočila");
    assert.ok(Number.isInteger(k.kopijaMs) && k.kopijaMs >= 0, "kopija se je izvedla sredi obremenitve");
    for (const p of ["zamikZankeMs", "zamikMedKopijoMs"]) assert.ok(k[p].najvec >= 0, p);
    assert.ok(k.rssMbNajvec > 0 && k.kopicaMbNajvec > 0);
    assert.ok(k.walMbNajvec >= 0 && k.walMbKonec >= 0);
  } finally {
    fs.rmSync(mapa, { recursive: true, force: true });
  }
});
