// Fotografski prikaz poskusa lab-elektroliza (public/sim/foto-elektroliza.js, scripts/lab-foto/prizor_elektroliza.py): sloji,
// merila in sidra se ujemajo z modelom, vezava in gladine so iz modela. Splošna preverjanja slojev in stikala: lab-foto.test.js.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { OKNA_ELEKTROLIZA, gladinaCevi, gladinaRezervoarja, vodnikiElektrolize, steviloMehurckov, kljuc } from "../../public/sim/foto-elektroliza.js";
import { HOFMANN, ElektrolizaBench } from "../../public/sim/lab-model-elektrokemija.js";
import { AM_RANGES } from "../../public/sim/lab-model.js";

const m = JSON.parse(fs.readFileSync("public/sim/foto/elektroliza/meta.json", "utf8"));
const K = m.sidra.hofmann, A = m.aparat;
const blizu = (a, b, d, t) => assert.ok(Math.abs(a - b) <= d, `${t}: ${a} ≠ ${b} (± ${d})`);
const ima = (n) => assert.ok(m.sloji[n], `manjka sloj ${n}`);

test("elektroliza: za vsako stanje obstajajo sloji", () => {
  for (const r of Object.keys(AM_RANGES).filter((r) => ["20m", "200m", "10"].includes(r))) {
    ima(`am-${r}`);
    for (const k of [0, 1]) vodnikiElektrolize(k, r).forEach(ima);
  }
  for (const e of ["pt", "c"]) (ima(`el-${e}`), ima(`el-${e}-suha`));
  ["hofmann", "h-polna", "h-debelina", "h-menisk", "h-menisk-debelina", "h-c", "h-c-polna", "h-pipi-odprti", "h-pipi-zaprti", "h-skala", "lupa", "lupa-debelina", "lupa-polna", "lupa-polna-debelina", "lupa-prazna", "el-debelina"].forEach(ima);
});

test("elektroliza: anoda je na plusu, katoda na minusu, ampermeter v vtičnici za izbrano območje", () => {
  const B = new ElektrolizaBench({ seed: 1 });
  assert.deepEqual(vodnikiElektrolize(B.katoda, "200m"), ["vod-plus-mA", "vod-katoda-L", "vod-anoda-D"]);
  B.pol = "L+";
  assert.deepEqual(vodnikiElektrolize(B.katoda, "10"), ["vod-plus-10A", "vod-katoda-D", "vod-anoda-L"]);
  for (const k of ["mA", "10A", "COM"]) assert.equal(K.amVticnice[k].length, 2, `mesto vtičnice ${k}`);
  for (const [ime, v] of Object.entries(m.vodniki)) assert.equal(v.barva, ime.startsWith("katoda") ? "crna" : "rdeca", ime);
});

test("elektroliza: mere aparata na sliki so mere modela", () => {
  blizu(1000 / (Math.PI * A.ri ** 2), A.mm_ml, 0.02, "1 mL v cevi [mm]");
  blizu(Math.PI * A.ri ** 2, HOFMANN.A * 1e6, 0.5, "presek cevi [mm²]");
  blizu(Math.PI * A.rez_ri ** 2, HOFMANN.Arez * 1e6, 3, "presek rezervoarja [mm²]");
  assert.equal(A.vmax, HOFMANN.Vmax);
  blizu(gladinaCevi(K, 50), K.pet, 1e-9, "oznaka 50 mL");
  blizu(K.merilo50[1] - K.merilo50[0], 50 * m.merila.vodoravno, 0.01, "merilo 5 cm");
  // vidni rob meniska na sliki je pri 25 mL
  blizu(K.menisk, gladinaCevi(K, A.vMenisk), 1, "gladina na izrisu");
  // pri polnih ceveh je gladina v rezervoarju še pod robom in na izrisu
  const y = gladinaRezervoarja(K, A, 2 * HOFMANN.Vmax, HOFMANN);
  assert.ok(y > K.rezVrh && y >= K.gladinaRez - 0.5, `gladina ${y}`);
  assert.ok(gladinaRezervoarja(K, A, 0, HOFMANN) < K.nic, "gladina v rezervoarju je nad oznako 0");
});

test("elektroliza: gladini se po elektrolizi razlikujeta v razmerju 2 : 1", () => {
  const B = new ElektrolizaBench({ seed: 1 });
  B.napolni("h2so4", 0.5); B.pipa = [false, false]; B.U = 8; B.Ilim = 0.2; B.vklop = true;
  for (let i = 0; i < 1500; i++) B.step(1);
  const [a, b] = B.volumni().map((V) => gladinaCevi(K, V) - K.nic);
  blizu(a / b, 2, 0.12, "razmerje višin plina");
});

test("elektroliza: mehurčkov je več pri večji gostoti toka, brez toka jih ni", () => {
  for (const kje of [true, false]) {
    assert.equal(steviloMehurckov(0, kje), 0);
    const n = [1e-4, 1e-3, 1e-2, 1e-1].map((i) => steviloMehurckov(i, kje));
    for (let i = 1; i < n.length; i++) assert.ok(n[i] > n[i - 1], n.join());
  }
});

test("elektroliza: okna povečav se ne prekrivajo in ustrezajo slojem", () => {
  const okna = Object.entries(OKNA_ELEKTROLIZA).filter(([k]) => k !== "hofmann");
  for (const [k, o] of okna) assert.deepEqual(o.slice(2), [m.sloji[k.startsWith("lupa") ? "lupa" : "el-pt"].w, m.sloji[k.startsWith("lupa") ? "lupa" : "el-pt"].h], k);
  for (const [k, a] of okna) for (const [l, b] of okna) if (k < l) assert.ok(a[0] + a[2] <= b[0] || b[0] + b[2] <= a[0] || a[1] + a[3] + 16 <= b[1] || b[1] + b[3] + 16 <= a[1], `${k} in ${l}`);
  for (const [k, o] of okna) (assert.ok(o[0] > K.xD + 20, `${k} ne prekrije cevi`), assert.ok(o[1] + o[3] + 16 < K.amVrh[1], `${k} ne prekrije merilnika`));
});

test("elektroliza: slika se nariše znova ob vsaki spremembi stanja, ob samem odčitku pa ne", () => {
  const st = (d = {}) => ({ poln: true, elektrode: "pt", katoda: 0, pipa: [false, false], V: [10, 5], skala: [10, 5], barva: [null, null], barvaS: null, cl: [0, 0], i: [0.05, 0.02], polna: [false, false], vklop: true, cc: false, U0: 8, Ilim: 0.2, Utxt: "8.0", Itxt: "0.18", am: { text: "176.0", enota: "mA", obmocje: "200m", varovalka: false }, efekt: null, hitrost: 1, ...d });
  const k0 = kljuc(st()), am = (d) => ({ am: { ...st().am, ...d } });
  const spremembe = { pipa: { pipa: [true, false] }, "vezava": { katoda: 1 }, "območje": am({ obmocje: "10" }), varovalka: am({ varovalka: true }), "omejitev toka": { cc: true }, izklop: { vklop: false }, indikator: { barva: [[90, 60, 160], [200, 60, 50]], barvaS: [80, 150, 80] }, elektrodi: { elektrode: "grafit" }, gladina: { V: [10.2, 5] }, praznjenje: { poln: false }, preskus: { efekt: { i: 0, k: "goreca", plin: "H2", t: 0.1 } }, klor: { cl: [0, 0.5] } };
  for (const [ime, d] of Object.entries(spremembe)) assert.notEqual(kljuc(st(d)), k0, ime);
  for (const d of [am({ text: "176.4" }), { Utxt: "8.1" }, { Itxt: "0.19" }]) assert.equal(kljuc(st(d)), k0, JSON.stringify(d));
});
