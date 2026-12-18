// Cela tabla iz kosov (korak 9, PR 6; public/zvezek/kosi-vse.js): sličica iz 4 najgostejših kosov (po n v kazalu),
// predogled različice table iz kosov, okvirji nenaloženih kosov za pregled od daleč. Tisk in prepis:
// test/zvezek-tisk.test.js, test/zvezek-prepis-ai.test.js; v brskalniku test/zvezek-kosi-vse-brskalnik.test.js.
import test from "node:test";
import assert from "node:assert/strict";
import { izberiKose, naloziVse, sestavi, vsebinaRazlicice, okvirjiNenalozenih, steviloVidnih, NAJ_SLICICA, poKljucu } from "../public/zvezek/kosi-vse.js";
import { razdeli, kljuc } from "../public/zvezek/kosi.js";
import { izZapisa, okvirCrnila, KOS } from "../public/zvezek/poteza.js";
import { tablaKosov, gostota, SIR, VIS, NALOZENI } from "./zvezek-kosi-pomoc.js";

const najgostejsi = (n) => {
  const vsi = [];
  for (let ky = 0; ky < VIS; ky++) for (let kx = 0; kx < SIR; kx++) vsi.push([kljuc(kx, ky), gostota(kx, ky), ky, kx]);
  return vsi.sort((a, b) => b[1] - a[1] || a[2] - b[2] || a[3] - b[3]).slice(0, n).map((x) => x[0]);
};

test("sličica table iz kosov: 4 najgostejši kosi po n iz kazala (med enakimi po ky, kx), prebrani le nenaloženi med njimi", async () => {
  const f = tablaKosov();
  assert.equal(NAJ_SLICICA, 4);
  const izbrani = izberiKose(f.kazalo, razdeli(f.st.poteze, f.st.predmeti), NAJ_SLICICA);
  assert.deepEqual(izbrani, najgostejsi(4));
  assert.ok(izbrani.every((k) => f.kazalo.get(k)[8] === 9), "gostota 9 je največja");
  const { stran, kosov, vseh } = await naloziVse(f.st, { kazalo: f.kazalo, nalozen: f.nalozen, preberi: f.preberi, budget: NAJ_SLICICA });
  assert.deepEqual([kosov, vseh], [4, SIR * VIS]);
  assert.deepEqual(f.zahteve, [izbrani.filter((k) => !NALOZENI.includes(k))], "ena zahteva, le manjkajoči izbrani kosi");
  // črnilo kopije: natanko poteze teh 4 kosov
  const kosi = razdeli(stran.poteze, stran.predmeti);
  assert.deepEqual([...kosi.keys()].sort(), izbrani.slice().sort());
  for (const k of izbrani) assert.equal(kosi.get(k).poteze.length, 9);
  // okvir sličice: le ti kosi (ne vsa tabla)
  const b = okvirCrnila(stran);
  const iz = izbrani.map((k) => f.kazalo.get(k));
  assert.ok(b[0] >= Math.min(...iz.map((v) => v[4])) - 5 && b[2] <= Math.max(...iz.map((v) => v[6])) + 5);
  // vse v budget: vsi kosi, tudi kos samo v pomnilniku (nov kos te naprave, ki ga v kazalu še ni)
  const nov = { o: "pero", b: "crna", d: 1, pts: [[10 * KOS + 5, 5, 0.5], [10 * KOS + 50, 8, 0.5]] };
  const vsi = izberiKose(f.kazalo, razdeli([...f.st.poteze, nov], []), Infinity);
  assert.equal(vsi.length, SIR * VIS + 1);
  assert.ok(vsi.includes("10,0"));
  // predpomnilnik sličice: kos, ki je že prebran, se ne bere znova; naložen kos pride iz pomnilnika (ne iz prebranega)
  const prebrani = new Map(f.zahteve[0].map((k) => [k, f.streznik.get(k)]));
  f.zahteve.length = 0;
  await naloziVse(f.st, { kazalo: f.kazalo, nalozen: f.nalozen, preberi: f.preberi, budget: NAJ_SLICICA, prebrani });
  assert.deepEqual(f.zahteve, []);
  const zLokalnim = sestavi(f.st, ["0,0", "6,4"], { nalozen: f.nalozen, prebrani: new Map([["0,0", f.streznik.get("1,1")], ["6,4", f.streznik.get("6,4")]]) });
  assert.equal(zLokalnim.poteze.filter((s) => f.st.poteze.includes(s)).length, gostota(0, 0) + 1, "0,0 iz pomnilnika, lokalna poteza v 6,4 ostane");
  assert.equal(zLokalnim.poteze.length, gostota(0, 0) + gostota(6, 4) + 1);
});

test("predogled različice table iz kosov: glava in vsi kosi različice; različica v enem zapisu ostane, kot je", () => {
  const f = tablaKosov();
  const glava = { v: 1, ob: [0, 0, 9600, 6000], jz: { ime: "Prej", b: 1 }, kosi: 1 };
  const kosi = [...f.streznik.values()].map((k) => ({ kx: k.kx, ky: k.ky, vsebina: k.vsebina }));
  const vs = vsebinaRazlicice({ id: 3, vsebina: glava, kosi });
  assert.equal(vs.poteze.length, kosi.reduce((n, k) => n + k.vsebina.poteze.length, 0));
  assert.deepEqual(vs.ob, glava.ob);
  assert.deepEqual(vs.predmeti, []);
  assert.ok(vs.poteze.map(izZapisa).every((s) => s.pts.length === 9));
  const cela = { v: 1, ob: [0, 0, 3200, 2400], poteze: [], predmeti: [] };
  assert.equal(vsebinaRazlicice({ vsebina: cela }), cela);
  assert.deepEqual(vsebinaRazlicice({ vsebina: glava, kosi: [{ kx: 0, ky: 0, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 }] }).poteze, []);
});

test("pregled od daleč: okvirji črnila nenaloženih kosov iz kazala, število vidnih kosov", () => {
  const f = tablaKosov();
  const obrisi = okvirjiNenalozenih(f.kazalo, f.nalozen);
  assert.equal(obrisi.length, SIR * VIS - NALOZENI.length);
  assert.deepEqual(obrisi[0], f.kazalo.get("2,0").slice(4, 8));
  assert.equal(steviloVidnih(f.kazalo, [0, 0, SIR * KOS, VIS * KOS]), SIR * VIS);
  assert.equal(steviloVidnih(f.kazalo, [0, 0, 1000, 1000]), 1);
  assert.equal(steviloVidnih(f.kazalo, [-500, -500, -10, -10]), 0);
  assert.equal(poKljucu(f.st.kazalo).size, SIR * VIS);
});
