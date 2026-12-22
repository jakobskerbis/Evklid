// Ledvični sinus, krog r4 (scripts/atlas/ledvica-sinus.mjs): votli sistem z malimi čašicami okoli papil, velikimi
// čašicami in lijakastim mehom ter arterija in vena z vejami do ločnih žil, v obeh GLB in presek v ravnini reza.
// Zagon: node --test test/3d/3d-ledvica-sinus.test.js

import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { zankePreseka } from "../../public/3d/organ-presek.js";
import { preberi } from "../../scripts/atlas/zile-mreza.mjs";

const ORGANI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
const j = JSON.parse(fs.readFileSync(path.join(ORGANI, "ledvica.json"), "utf8"));
const zr = -j.prerez.ravnine[0].d / j.prerez.ravnine[0].n[2];
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);

async function deli(datoteka) {
  const doc = await io.read(path.join(ORGANI, datoteka));
  const r = {};
  for (const n of doc.getRoot().listNodes()) if (n.getMesh() && ["meh", "arterija", "vena"].includes(n.getExtras()?.tkivo)) r[n.getExtras().tkivo] = { m: preberi(n, n.getMesh().listPrimitives()[0]), extras: n.getExtras() };
  return r;
}
const znotraj = (z, x, y) => { // sodo-liho pravilo
  let in_ = false;
  for (let i = 0, k = z.length - 1; i < z.length; k = i++) if ((z[i][1] > y) !== (z[k][1] > y) && x < ((z[k][0] - z[i][0]) * (y - z[i][1])) / (z[k][1] - z[i][1]) + z[i][0]) in_ = !in_;
  return in_;
};
const vZankah = (zanke, x, y) => zanke.reduce((s, z) => s + (znotraj(z, x, y) ? 1 : 0), 0) % 2 === 1;

test("ledvica-sinus: meh, arterija in vena v obeh GLB (velikost, škatla izvoza za ledvica-piramide.mjs)", async () => {
  for (const [f, meja] of [["ledvica.glb", 6291456], ["ledvica-telefon.glb", 1992294]]) {
    assert.ok(fs.statSync(path.join(ORGANI, f)).size <= meja, f);
    const d = await deli(f);
    for (const t of ["meh", "arterija", "vena"]) {
      const n = d[t].m.F.length / 3;
      assert.ok(n > (f === "ledvica.glb" ? 6000 : 2000) && n < 20000, `${f} ${t}: ${n} trikotnikov`);
    }
    if (f === "ledvica.glb") assert.equal(d.meh.extras.izvozSkatla?.length, 6);
  }
  for (const t of ["meh", "arterija", "vena"]) assert.ok(j.tkiva[t].orm === false && j.tkiva[t].normala === 0, `${t}: brez pečenih tekstur`);
});

test("ledvica-sinus: v ravnini reza vsako papilo objame mala čašica, čašice se stečejo v meh in sečevod", async () => {
  const { meh } = await deli("ledvica.glb");
  const { zanke } = zankePreseka(meh.m.P, meh.m.F, [0, 0, 1], -zr, 1e-6, j.tkiva.meh.rezPresek.skleni); // odprt konec v sečevodu: skleni kot pregledovalnik
  const sez = j.tkiva.skorja.rezPiramide.seznam;
  assert.equal(sez.length, 7);
  for (const c of sez) {
    const [x, y, , ux, uy] = c, r = c[8];
    assert.ok(!vZankah(zanke, x, y), "vrh papile ni v svetlini");
    assert.ok(vZankah(zanke, x - ux * (r + 0.0007), y - uy * (r + 0.0007)), "pred vrhom papile je svetlina čašice");
    // čaša objame papilo z obeh strani (forniksa): svetlina ob strani vrha
    for (const s of [1, -1]) assert.ok(vZankah(zanke, x - uy * s * (r + 0.0006), y + ux * s * (r + 0.0006)), "svetlina ob strani papile");
  }
  // ena sama zanka (svetlina je povezana: čašice → meh), večja od 150 mm²
  const pl = (z) => Math.abs(z.reduce((s, p, i) => s + p[0] * z[(i + 1) % z.length][1] - z[(i + 1) % z.length][0] * p[1], 0) / 2);
  const velike = zanke.filter((z) => pl(z) > 1e-6);
  assert.equal(velike.length, 1, `zank svetline: ${velike.length}`);
  assert.ok(pl(velike[0]) > 150e-6, `ploščina ${pl(velike[0]) * 1e6} mm²`);
});

test("ledvica-sinus: arterija in vena se razvejita do ledvičnih stebrov in ločnih žil (krog r5: par v vsakem stebru)", async () => {
  const d = await deli("ledvica.glb");
  const sez = j.tkiva.skorja.rezPiramide.seznam;
  const st = {}, tocke = {};
  for (const t of ["arterija", "vena"]) {
    const { zanke } = zankePreseka(d[t].m.P, d[t].m.F, [0, 0, 1], -zr, 1e-6);
    // medlobarne žile: točke preseka v stebru med sosednjima piramidama dlje od vrhov kot obe čaši (≥ 6 mm)
    let n = 0;
    tocke[t] = [];
    for (let i = 0; i + 1 < sez.length; i++) {
      const M = [(sez[i][0] + sez[i + 1][0]) / 2, (sez[i][1] + sez[i + 1][1]) / 2];
      let w = [sez[i][3] + sez[i + 1][3], sez[i][4] + sez[i + 1][4]]; const l = Math.hypot(...w); w = w.map((x) => x / l);
      const v = zanke.flatMap((z) => z.filter((p) => { const q = [p[0] - M[0], p[1] - M[1]], s = q[0] * w[0] + q[1] * w[1]; return s > 0.006 && Math.abs(q[0] * w[1] - q[1] * w[0]) < 0.002; }));
      tocke[t].push(v);
      if (v.length) n++;
    }
    st[t] = n;
  }
  assert.ok(st.arterija >= 6, `stebri z arterijo: ${st.arterija}`);
  assert.ok(st.vena >= 6, `stebri z veno: ${st.vena}`);
  // ocena r4: »arterije le zgoraj, vene le spodaj« – v vsakem stebru leži vena ob arteriji (obrisa ≤ 1,5 mm narazen)
  let pari = 0;
  for (let i = 0; i < tocke.arterija.length; i++) {
    let naj = Infinity;
    for (const a of tocke.arterija[i]) for (const b of tocke.vena[i]) naj = Math.min(naj, Math.hypot(a[0] - b[0], a[1] - b[1]));
    if (naj < 0.0015) pari++;
  }
  assert.ok(pari >= 6, `stebri s parom arterija–vena: ${pari}`);
});

test("ledvica-sinus r5: žili na rezu kot prerezani cevi (tanka obroba, temnejša svetlina), tanjša stena čašic, brez naslikanih žil v maščobi", () => {
  const svetlost = (h) => { const c = parseInt(h.slice(1), 16); return 0.2126 * (c >> 16) + 0.7152 * ((c >> 8) & 255) + 0.0722 * (c & 255); };
  for (const t of ["arterija", "vena"]) {
    const r = j.tkiva[t].rezPresek;
    assert.ok(r.rob <= 0.0001, `${t}: obroba ≤ 0,1 mm (prej 0,2–0,3 mm, bled »nalepek« ob žili)`);
    assert.ok(svetlost(r.zleb.barva) < svetlost(j.tkiva[t].rez) && svetlost(r.luknjaBarva) < svetlost(j.tkiva[t].rez), `${t}: svetlina temnejša od stene`);
  }
  assert.ok(j.tkiva.meh.rezPresek.rob <= 0.0004, "stena čašic in meha na rezu ≤ 0,8 mm");
  assert.ok(!j.tkiva.ovojnica.rezPiramide.sinus.zile, "brez naslikanih prerezanih žil v maščobi sinusa (temna pika)");
  const py = fs.readFileSync(path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "scripts", "atlas", "ledvica-sinus.py"), "utf8");
  const stena = py.match(/STENA = \{"arterija": \(([\d.]+), ([\d.]+)\), "vena": \(([\d.]+), ([\d.]+)\)\}/);
  assert.ok(stena && +stena[1] <= 0.25 && +stena[3] <= 0.25, "stena žil v mreži ≤ 0,25 mm");
});
