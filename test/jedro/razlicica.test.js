// server/jedro/razlicica.js: različica datotek aplikacije (service worker, vstopna stran, glava X-Evklid-App).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { staticVersion, liveStaticVersion } from "../../server/jedro/razlicica.js";

function mapa() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "razlicica-"));
  fs.mkdirSync(path.join(dir, "pod"));
  fs.writeFileSync(path.join(dir, "a.js"), "a");
  fs.writeFileSync(path.join(dir, "pod", "b.css"), "b");
  return dir;
}

// Okoljska spremenljivka samo med klicem f (privzeta vrednost parametra ms se prebere ob klicu liveStaticVersion).
function zOkoljem(ime, vrednost, f) {
  const prej = process.env[ime];
  if (vrednost === undefined) delete process.env[ime];
  else process.env[ime] = vrednost;
  try {
    return f();
  } finally {
    if (prej === undefined) delete process.env[ime];
    else process.env[ime] = prej;
  }
}

test("staticVersion: enaka za iste datoteke, nova ob spremembi velikosti, nove datoteke ali soli", () => {
  const dir = mapa();
  try {
    const v = staticVersion(dir);
    assert.match(v, /^[0-9a-f]{12}$/);
    assert.equal(staticVersion(dir), v);
    assert.notEqual(staticVersion(dir, "skrci:esbuild-1"), v, "sol (način krčenja) spremeni različico");
    fs.writeFileSync(path.join(dir, "a.js"), "daljša vsebina");
    const v2 = staticVersion(dir);
    assert.notEqual(v2, v);
    fs.writeFileSync(path.join(dir, "pod", "c.js"), "c");
    assert.notEqual(staticVersion(dir), v2);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("liveStaticVersion: zunaj Renderja po preteku roka opazi spremenjeno datoteko, prej ne", () => {
  const dir = mapa();
  try {
    zOkoljem("RENDER_GIT_COMMIT", undefined, () => {
      const zacetna = staticVersion(dir);
      const takoj = liveStaticVersion(dir, 0);
      const pocasi = liveStaticVersion(dir, 60_000);
      const privzeto = liveStaticVersion(dir);
      assert.equal(takoj(), zacetna);
      fs.writeFileSync(path.join(dir, "a.js"), "daljša vsebina");
      assert.equal(takoj(), staticVersion(dir), "rok 0: vsak klic prebere znova");
      assert.notEqual(takoj(), zacetna);
      assert.equal(pocasi(), zacetna, "pred rokom ostane vrednost iz zadnjega izračuna");
      assert.equal(privzeto(), zacetna, "privzeti rok je 5 s");
    });
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("liveStaticVersion: na Renderju (RENDER_GIT_COMMIT) velja vrednost iz zagona, mape ne bere znova", (t) => {
  const dir = mapa();
  try {
    const { ziva, zacetna } = zOkoljem("RENDER_GIT_COMMIT", "0123456789abcdef", () => ({ ziva: liveStaticVersion(dir), zacetna: staticVersion(dir) }));
    assert.equal(ziva(), zacetna);
    fs.writeFileSync(path.join(dir, "a.js"), "daljša vsebina");
    // tudi dolgo po zagonu: čas premaknemo za en dan
    t.mock.timers.enable({ apis: ["Date"], now: Date.now() + 24 * 3600 * 1000 });
    const branja = t.mock.method(fs, "readdirSync");
    assert.equal(ziva(), zacetna);
    assert.equal(branja.mock.callCount(), 0, "mape ne prebere znova");
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});

test("liveStaticVersion: zunaj Renderja po 5 s prebere mapo znova", (t) => {
  const dir = mapa();
  try {
    zOkoljem("RENDER_GIT_COMMIT", undefined, () => {
      const ziva = liveStaticVersion(dir);
      const zacetna = ziva();
      fs.writeFileSync(path.join(dir, "a.js"), "daljša vsebina");
      t.mock.timers.enable({ apis: ["Date"], now: Date.now() + 4000 });
      assert.equal(ziva(), zacetna, "po 4 s še stara");
      t.mock.timers.setTime(Date.now() + 2000);
      assert.notEqual(ziva(), zacetna, "po 6 s nova");
    });
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
});
