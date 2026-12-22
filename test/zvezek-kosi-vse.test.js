// Cela tabla iz kosov (korak 9, PR 6; public/zvezek/kosi-vse.js): sličica iz 4 najgostejših kosov (po n v kazalu),
// predogled različice table iz kosov, okvirji nenaloženih kosov za pregled od daleč. Tisk in prepis:
// test/zvezek-tisk.test.js, test/zvezek-prepis-ai.test.js; v brskalniku test/zvezek-kosi-vse-brskalnik.test.js.
import test from "node:test";
import assert from "node:assert/strict";
import { izberiKose, naloziVse, sestavi, enPoId, vsebinaRazlicice, okvirjiNenalozenih, steviloVidnih, NAJ_SLICICA, poKljucu } from "../public/zvezek/kosi-vse.js";
import { razdeli, kljuc, zdruzi } from "../public/zvezek/kosi.js";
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

// urejevalnik med branjem odloži naložen kos (shramba-kosi.js odlozi: poteze gredo iz strani, kos ni več naložen)
const odlozi = (f, nalozeni, k) => {
  const ven = new Set(razdeli(f.st.poteze, f.st.predmeti).get(k)?.poteze || []);
  f.st.poteze = f.st.poteze.filter((s) => !ven.has(s));
  nalozeni.delete(k);
};

test("naloziVse: kos, ki ga urejevalnik odloži med branjem, ostane v kopiji (prebran znova, sicer iz posnetka)", async () => {
  const f = tablaKosov();
  const nalozeni = new Set(NALOZENI);
  const nalozen = (k) => nalozeni.has(k);
  const preberi = async (kljuci) => {
    if (f.zahteve.length === 0) odlozi(f, nalozeni, "0,0");
    return f.preberi(kljuci);
  };
  const vse = f.st.poteze.length + [...f.streznik.values()].reduce((n, k) => n + k.vsebina.poteze.length, 0) - NALOZENI.reduce((n, k) => n + f.streznik.get(k).vsebina.poteze.length, 0);
  const { stran, neberljivih } = await naloziVse(f.st, { kazalo: f.kazalo, nalozen, preberi });
  assert.equal(stran.poteze.length, vse, "vse črnilo table, tudi odloženega kosa 0,0");
  assert.equal(razdeli(stran.poteze, []).get("0,0").poteze.length, gostota(0, 0));
  assert.deepEqual(f.zahteve.at(-1), ["0,0"], "odložen kos se prebere znova");
  assert.equal(neberljivih, 0);
  // ponovno branje ne uspe (strežnik ga ne vrne): kos pride iz posnetka pred prvim čakanjem
  const g = tablaKosov();
  const nal = new Set(NALOZENI);
  const prej = razdeli(g.st.poteze, []).get("1,1").poteze;
  const brez = async (kljuci) => {
    if (g.zahteve.length === 0) odlozi(g, nal, "1,1");
    const m = await g.preberi(kljuci);
    m.delete("1,1");
    return m;
  };
  const r = await naloziVse(g.st, { kazalo: g.kazalo, nalozen: (k) => nal.has(k), preberi: brez });
  const kos = razdeli(r.stran.poteze, []).get("1,1").poteze;
  assert.equal(kos.length, gostota(1, 1));
  assert.ok(kos.every((s, i) => s === prej[i]), "iste poteze kot v pomnilniku ob začetku");
  assert.ok(g.zahteve.length <= 5, "omejeno število ponovnih branj");
});

test("naloziVse: neberljivi kosi (prebrani in naloženi) se preštejejo; brez lokalnega dela isto kot zdruzi", async () => {
  const f = tablaKosov();
  f.streznik.set("5,2", { kx: 5, ky: 2, razlicica: 1, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 });
  const r = await naloziVse(f.st, { kazalo: f.kazalo, nalozen: f.nalozen, neberljiv: (k) => k === "1,0", preberi: f.preberi });
  assert.equal(r.neberljivih, 2);
  assert.equal(razdeli(r.stran.poteze, []).get("5,2"), undefined);
  // hitra pot (kos brez lokalnega dela) da iste poteze kot zdruzi
  const s = f.streznik.get("3,3");
  const hitro = sestavi({ ...f.st, poteze: [], predmeti: [] }, ["3,3"], { prebrani: new Map([["3,3", s]]) });
  assert.deepEqual(hitro.poteze, zdruzi(s, null, undefined).poteze);
  assert.deepEqual(vsebinaRazlicice({ vsebina: { v: 1 }, kosi: [{ kx: 0, ky: 0, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 }] }).neberljivih, 1);
});

test("cela tabla: predmet z istim id-jem v kosu iz pomnilnika in v prebranem kosu se natisne enkrat (kopija iz pomnilnika)", () => {
  // zastarel strežnik: predmet p1 je v pomnilniku v kosu 0,0 (premaknjen tu), v prebranem kosu 3,0 pa še star
  const f = tablaKosov();
  const tu = { vrsta: "racun", id: "p1", x: 300, y: 300, v: 20, vnos: "1+1", c: 0 };
  f.st.predmeti.push(tu);
  const k3 = f.streznik.get("3,0");
  const prebrani = new Map([["3,0", { ...k3, vsebina: { ...k3.vsebina, predmeti: [{ ...tu, x: 3700 }] } }]]);
  const st = sestavi(f.st, ["0,0", "3,0"], { nalozen: f.nalozen, prebrani });
  assert.deepEqual(st.predmeti, [tu]);
  assert.equal(st.predmeti[0], tu, "istovetnost predmeta iz pomnilnika");
  // predogled različice z dvojnikom: enkrat
  const r = vsebinaRazlicice({ vsebina: { v: 1, poteze: [], predmeti: [] }, kosi: [{ kx: 0, ky: 0, vsebina: { predmeti: [tu] } }, { kx: 3, ky: 0, vsebina: { predmeti: [{ ...tu, x: 3700 }] } }] });
  assert.deepEqual(r.predmeti, [tu]);
  assert.deepEqual(enPoId([{ id: "a", n: 1 }, { n: 2 }, { id: "a", n: 3 }]), [{ id: "a", n: 1 }, { n: 2 }]);
});
