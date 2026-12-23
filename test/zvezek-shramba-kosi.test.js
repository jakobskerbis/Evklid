// Tabla iz kosov, shramba odjemalca (public/zvezek/shramba-kosi.js, PR 4) z lažnim strežnikom kosov (GET in PUT
// …/kosi kot server/zvezek-kosi.js: različice, 409 z zastarelimi kosi, 423 neberljiv, 413 telo čez 2 MB). Brez
// IndexedDB (Node) shramba uporabi vrsto v pomnilniku (public/zvezek/shramba.js), kot test/zvezek-shramba.test.js.
// Vsak test na koncu zapre svoje shrambe (brez poslušalcev »online« in intervalov iz drugih testov).
import test, { afterEach } from "node:test";
import assert from "node:assert/strict";

const poslusalci = {};
globalThis.addEventListener ||= (t, f) => ((poslusalci[t] ||= []).push(f));
globalThis.removeEventListener ||= (t, f) => (poslusalci[t] = (poslusalci[t] || []).filter((x) => x !== f));
const { ustvariShramboKosov, vPakete, poveziPremike, brezIzgube, prevelikeSkupine, beri, PAKET_B } = await import("../public/zvezek/shramba-kosi.js");
const { naloziVse, poKljucu } = await import("../public/zvezek/kosi-vse.js");
const { ustvariKoseZvezka, zapriShramboKosov } = await import("../public/zvezek/zvezek-kosi.js");
const { posljiPredOdjavo } = await import("../public/zvezek/shramba.js");
const { zapisKosa, kljuc, razdeli } = await import("../public/zvezek/kosi.js");
const { razdeliNaKose, potrebenPf, PF_KOSI, vZapis, izZapisa } = await import("../public/zvezek/poteza.js");

const poteza = (x, y, n = 3) => ({ o: "pero", b: "modra", d: 0, pts: Array.from({ length: n }, (_, i) => [x + i * 7, y + ((i * 13) % 50), 0.5]) });
const stran = (id) => ({ id, format: "neskoncna", ob: [0, 0, 3200, 2400], razlicica: 1, poteze: [], predmeti: [] });
const nizi = (v) => (v?.poteze || []).map((p) => JSON.stringify(p.t)).sort();

// Lažen strežnik kosov (ena tabla, profil v poti se ne preverja: dve »napravi« sta dva profila na isti tabli).
// prisili: odgovori, ki imajo prednost (status, telo; 0 = ni povezave); prisiliPut le za PUT. zadrzi(): naslednji PUT
// počaka, da test pokliče vrnjeno funkcijo (shranjevanje teče).
function streznik() {
  const s = { kosi: new Map(), razlicica: 1, neberljivi: new Set(), klici: [], prisili: [], prisiliPut: [], ovire: [], brezPovezave: false };
  s.zadrzi = () => {
    let spusti;
    s.ovire.push(new Promise((ok) => (spusti = ok)));
    return spusti;
  };
  s.kazalo = () => [...s.kosi].map(([k, v]) => [...k.split(",").map(Number), v.razlicica]);
  s.daj = (k, poteze) => {
    s.razlicica++;
    s.kosi.set(k, { razlicica: s.razlicica, vsebina: zapisKosa({ poteze, predmeti: [] }).vsebina });
  };
  const odgovor = (status, body) => ({ ok: status < 300, status, headers: { get: () => null }, json: async () => body });
  globalThis.fetch = async (url, o = {}) => {
    const method = o.method || "GET";
    s.klici.push({ url, method, body: o.body ? JSON.parse(o.body) : null, bajti: o.body?.length || 0, keepalive: !!o.keepalive });
    if (s.brezPovezave) throw new TypeError("Failed to fetch");
    if (method === "PUT" && s.ovire.length) await s.ovire.shift();
    if (method === "PUT" && s.prisiliPut.length) {
      const [status, body] = s.prisiliPut.shift();
      if (status === 0) throw new TypeError("Failed to fetch");
      return odgovor(status, body);
    }
    if (s.prisili.length) {
      const [status, body] = s.prisili.shift();
      if (status === 0) throw new TypeError("Failed to fetch");
      return odgovor(status, body);
    }
    if (method === "GET") {
      const k = decodeURIComponent(url.split("?k=")[1]).split(";");
      return odgovor(200, { razlicica: s.razlicica, kosi: k.map((kk) => {
        const [kx, ky] = kk.split(",").map(Number), v = s.kosi.get(kk);
        if (s.neberljivi.has(kk)) return { kx, ky, razlicica: v.razlicica, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 };
        return { kx, ky, razlicica: v ? v.razlicica : 0, vsebina: v ? structuredClone(v.vsebina) : null };
      }) });
    }
    if (o.body.length > MEJA_TELESA) return odgovor(413, { error: "Zahteva je prevelika." });
    const b = JSON.parse(o.body);
    assert.equal(b.pf, PF_KOSI);
    for (const x of b.kosi) for (const [kk] of x.vsebina ? razdeliNaKose(x.vsebina) : []) assert.equal(kk, kljuc(x.kx, x.ky), "poteza v svojem kosu");
    // tabla v enem zapisu (s.enZapis: { poteze, predmeti } zapisi): pretvori iz iste različice jo razdeli na kose, nato
    // zapiše poslane kose čeznje (kot server/zvezek-kosi.js); odgovor ima vse kose
    if (s.enZapis && b.pretvori === undefined) return odgovor(400, { error: "Tabla še ni v kosih.", code: "zvezek_ni_kosi" });
    if (s.enZapis || b.pretvori !== undefined) {
      if (!s.enZapis || b.pretvori !== s.razlicica || b.kosi.some((x) => x.razlicica)) return odgovor(409, { code: "zvezek_razlicica", razlicica: s.razlicica, kosi: [] });
      s.razlicica++;
      const vsi = new Set();
      for (const [k, x] of razdeliNaKose(s.enZapis)) (s.kosi.set(k, { razlicica: s.razlicica, vsebina: { v: 1, poteze: x.poteze, predmeti: x.predmeti } }), vsi.add(k));
      for (const x of b.kosi) (x.vsebina ? s.kosi.set(kljuc(x.kx, x.ky), { razlicica: s.razlicica, vsebina: x.vsebina }) : s.kosi.delete(kljuc(x.kx, x.ky)), vsi.add(kljuc(x.kx, x.ky)));
      s.enZapis = null;
      return odgovor(200, { razlicica: s.razlicica, kosi: [...vsi].map((k) => ({ kx: Number(k.split(",")[0]), ky: Number(k.split(",")[1]), razlicica: s.kosi.has(k) ? s.razlicica : 0 })) });
    }
    const zastareli = b.kosi.filter((x) => (s.kosi.get(kljuc(x.kx, x.ky))?.razlicica || 0) !== x.razlicica);
    if (zastareli.length) return odgovor(409, { code: "zvezek_razlicica", razlicica: s.razlicica, kosi: zastareli.map((x) => ({ kx: x.kx, ky: x.ky, razlicica: s.kosi.get(kljuc(x.kx, x.ky))?.razlicica || 0 })) });
    const neb = b.kosi.filter((x) => s.neberljivi.has(kljuc(x.kx, x.ky)));
    if (neb.length) return odgovor(423, { code: "zvezek_kos_neberljiv", kosi: neb.map(({ kx, ky }) => ({ kx, ky })) });
    // id predmeta je edinstven na tabli (server/zvezek-kosi.js): id iz zapisanega kosa v drugem kosu po zapisu → 409
    const po = new Map([...s.kosi].map(([k, v]) => [k, v.vsebina]));
    for (const x of b.kosi) x.vsebina ? po.set(kljuc(x.kx, x.ky), x.vsebina) : po.delete(kljuc(x.kx, x.ky));
    const drugi = new Set();
    for (const x of b.kosi) for (const p of x.vsebina?.predmeti || []) for (const [k, v] of po) if (k !== kljuc(x.kx, x.ky) && v.predmeti?.some((q) => q.id === p.id)) drugi.add(k);
    if (drugi.size) return odgovor(409, { code: "zvezek_razlicica", razlicica: s.razlicica, kosi: [...drugi].map((k) => ({ kx: Number(k.split(",")[0]), ky: Number(k.split(",")[1]), razlicica: s.kosi.get(k)?.razlicica || 0 })) });
    s.razlicica++;
    for (const x of b.kosi) x.vsebina ? s.kosi.set(kljuc(x.kx, x.ky), { razlicica: s.razlicica, vsebina: x.vsebina }) : s.kosi.delete(kljuc(x.kx, x.ky));
    return odgovor(200, { razlicica: s.razlicica, kosi: b.kosi.map((x) => ({ kx: x.kx, ky: x.ky, razlicica: x.vsebina ? s.razlicica : 0 })) });
  };
  return s;
}
const puti = (s) => s.klici.filter((k) => k.method === "PUT");
const MEJA_TELESA = 2 * 1024 * 1024; // server/app.js VELIKA_TELESA za …/kosi: "2mb"

const odprte = [];
afterEach(() => {
  while (odprte.length) odprte.pop().zapri();
});
// počaka (po korakih zanke dogodkov), da pogoj velja
async function cakaj(pogoj) {
  for (let i = 0; i < 2000 && !pogoj(); i++) await new Promise((ok) => setImmediate(ok));
  assert.ok(pogoj(), "pogoj ne velja");
}
const naOnline = () => Promise.all((poslusalci.online || []).map((f) => f()));
function shramba(profil = 7, dodatno = {}) {
  const stanja = [], zdruzeni = [], polni = [];
  const sh = ustvariShramboKosov(profil, { obStanju: (x, k) => stanja.push([x, k]), obZdruzeno: (zid, st, k) => zdruzeni.push(k), obPolno: (zid, st, k) => polni.push(k), ...dodatno });
  odprte.push(sh);
  return { sh, stanja, zdruzeni, polni, zadnje: () => stanja.at(-1) };
}

test("le spremenjeni kos gre na strežnik; lokalni zapis ima njegovo različico", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  s.daj("1,0", [poteza(1300, 10)]);
  const { sh, zadnje } = shramba();
  const st = stran(1);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  assert.deepEqual((await sh.nalozi(1, ["0,0", "1,0"])).sort(), ["0,0", "1,0"]);
  assert.equal(st.poteze.length, 2);
  st.poteze.push(poteza(50, 50));
  await sh.shraniZdaj(1, st);
  const [put] = puti(s);
  assert.deepEqual(put.body.kosi.map((x) => [x.kx, x.ky, x.razlicica]), [[0, 0, 2]]);
  assert.equal(put.body.kosi[0].vsebina.poteze.length, 2);
  assert.deepEqual(put.body.glava.ob, [0, 0, 3200, 2400]);
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.equal(st.razlicica, s.razlicica);
  // brez sprememb: nič
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1);
  assert.deepEqual(await sh.naNapravi(1, 1), []);
  assert.ok(sh.shranjena(1));
});

test("premik z lasom čez rob: en paket z obema kosoma, dodani pred izbrisanim", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(1100, 10)]);
  const { sh } = shramba();
  const st = stran(2);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(2, ["0,0"]);
  const [p] = st.poteze;
  st.poteze.splice(0, 1, { ...p, pts: p.pts.map(([x, y, t]) => [x + 200, y, t]) }); // laso: nov predmet v kosu 1,0
  sh.shraniKasneje(1, st);
  await sh.izprazni();
  const pp = puti(s);
  assert.equal(pp.length, 1, "en paket");
  assert.deepEqual(pp[0].body.kosi.map((x) => [x.kx, x.ky, x.vsebina ? 1 : null]), [[1, 0, 1], [0, 0, null]]);
  assert.deepEqual([...s.kosi.keys()], ["1,0"]);
});

test("kos iz kazala, ki ni naložen, se nikoli ne zapiše: najprej se naloži (unija), brez povezave počaka", async () => {
  const s = streznik();
  s.daj("2,0", [poteza(2500, 10), poteza(2600, 20)]);
  const { sh, zdruzeni } = shramba();
  const st = stran(3);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  // brez povezave: nič se ne zapiše (ne prazen ne delni kos)
  s.brezPovezave = true;
  st.poteze.push(poteza(2450, 30));
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 0);
  const [kopija] = await sh.naNapravi(1, 3);
  assert.equal(kopija.nalozen, false, "osnova ni znana");
  s.brezPovezave = false;
  s.klici.length = 0;
  await sh.shraniZdaj(1, st);
  assert.deepEqual(s.klici.map((k) => k.method), ["GET", "PUT"], "najprej prebere");
  assert.equal(puti(s)[0].body.kosi[0].razlicica, 2);
  assert.equal(s.kosi.get("2,0").vsebina.poteze.length, 3, "strežnikovi poteze ostanejo");
  assert.equal(st.poteze.length, 3, "naložene so tudi v pomnilniku");
  assert.deepEqual(zdruzeni.at(-1), ["2,0"]);
  assert.deepEqual(await sh.naNapravi(1, 3), []);
});

test("409: zastareli kos se prebere, trismerno združi in zapiše znova; ostane črnilo obeh naprav", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const A = shramba(7), B = shramba(8);
  const sa = stran(4), sb = stran(4);
  for (const [x, st] of [[A, sa], [B, sb]]) {
    await x.sh.odpriTablo(1, st, { kazalo: s.kazalo() });
    await x.sh.nalozi(4, ["0,0"]);
  }
  sa.poteze.push(poteza(100, 100));
  await A.sh.shraniZdaj(1, sa);
  sb.poteze.splice(0, 1); // B zbriše skupno potezo in nariše svojo
  sb.poteze.push(poteza(200, 200));
  await B.sh.shraniZdaj(1, sb);
  const zadnji = puti(s).at(-1).body.kosi[0];
  assert.equal(zadnji.razlicica, s.kosi.get("0,0").razlicica - 1);
  assert.deepEqual(nizi(s.kosi.get("0,0").vsebina), nizi(zapisKosa({ poteze: [poteza(100, 100), poteza(200, 200)] }).vsebina), "A doda, B zbriše in doda");
  assert.equal(sb.poteze.length, 2, "B ima v pomnilniku potezo A");
  assert.deepEqual(B.zdruzeni, [["0,0"]], "obvestilo (toast) in ponoven izris");
  assert.deepEqual(B.zadnje(), ["saved", null]);
  // A ob naslednji spremembi dobi 409 in potezo B
  sa.poteze.push(poteza(300, 300));
  await A.sh.shraniZdaj(1, sa);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 3);
  assert.equal(sa.poteze.length, 3);
});

test("423: neberljiv kos se nikoli ne prepiše; kopija ostane, drugi kosi se shranijo", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  s.daj("1,0", [poteza(1300, 10)]);
  const { sh, zadnje } = shramba();
  const st = stran(5);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(5, ["0,0", "1,0"]);
  // kos postane neberljiv po nalaganju (manjka ključ): PUT 423, nato drugi kos sam
  s.neberljivi.add("0,0");
  const prej = structuredClone(s.kosi.get("0,0"));
  st.poteze.push(poteza(20, 20), poteza(1400, 20));
  await sh.shraniZdaj(1, st);
  assert.deepEqual(s.kosi.get("0,0"), prej, "neberljiv kos nespremenjen");
  assert.equal(s.kosi.get("1,0").vsebina.poteze.length, 2);
  assert.deepEqual(zadnje(), ["error", "zvezek_kos_neberljiv"]);
  assert.deepEqual((await sh.naNapravi(1, 5)).map((v) => v.kos), ["0,0"], "kopija ostane");
  const n = puti(s).length;
  st.poteze.push(poteza(30, 30));
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, n, "zadržan kos se ne pošlje več");
  // neberljiv že ob nalaganju: brez PUT
  const s2 = stran(6);
  await sh.odpriTablo(1, s2, { kazalo: s.kazalo() });
  await sh.nalozi(6, ["0,0"]);
  s2.poteze.push(poteza(40, 40));
  await sh.shraniZdaj(1, s2);
  assert.equal(puti(s).length, n);
  assert.deepEqual(s.kosi.get("0,0"), prej);
  // stran izbrisana: kopije njenih kosov se pozabijo
  await sh.pozabiTablo(1, 5);
  await sh.pozabiTablo(1, 6);
  assert.deepEqual(await sh.naNapravi(1, 5), []);
});

test("paketi pod 2 MB, dodani pred izbrisanimi; 413 brez code razdeli paket", async () => {
  // čisti del: vrstni red in meja (b in c skupaj čez PAKET_B)
  const z = (n) => ({ niz: "x".repeat(n), vsebina: {} });
  assert.ok(2 * 1_000_000 > PAKET_B && PAKET_B < MEJA_TELESA);
  const p = vPakete([{ k: "a", z: null }, { k: "b", z: z(1_000_000) }, { k: "c", z: z(1_000_000) }, { k: "d", z: z(10) }]);
  assert.deepEqual(p.map((x) => x.map((y) => y.k)), [["b"], ["c", "d", "a"]]);
  // kosi, ki izgubijo črnilo (spremenjeni z manj potezami), za tistimi, ki ga dobijo, pred izbrisanimi
  const q = vPakete([{ k: "a", z: null }, { k: "b", z: z(10), izgubi: true }, { k: "c", z: z(10) }], 200);
  assert.deepEqual(q.map((x) => x.map((y) => y.k)), [["c", "b"], ["a"]]);
  // pravi kosi s ~360 KB (8 kosov, skupaj čez PAKET_B): več paketov, vsako telo pod 2 MB, izbris v zadnjem
  const s = streznik();
  s.daj("5,5", [poteza(6100, 6100)]);
  const { sh } = shramba();
  const st = stran(7);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(7, ["5,5"]);
  st.poteze.length = 0;
  let seme = 1;
  const nakljucno = () => ((seme = (seme * 16807) % 2147483647) / 2147483647);
  const gosta = (x0, y0) => ({ o: "pero", b: "modra", d: 0, pts: Array.from({ length: 3900 }, () => [x0 + nakljucno() * 1000, y0 + nakljucno() * 1000, 0.3 + nakljucno() * 0.5]) });
  for (let i = 0; i < 8; i++) for (let j = 0; j < 7; j++) st.poteze.push(gosta(i * 1200 + 50, 50));
  await sh.shraniZdaj(1, st);
  const pp = puti(s);
  assert.ok(pp.length >= 2, `${pp.length} paketov`);
  for (const x of pp) assert.ok(x.bajti < PAKET_B + 5000 && x.bajti < MEJA_TELESA, `${x.bajti} B`);
  assert.ok(pp[0].bajti > 1_100_000, `prvi paket ${pp[0].bajti} B: več kot stara meja 1 MB`);
  assert.deepEqual(pp.at(-1).body.kosi.at(-1), { kx: 5, ky: 5, razlicica: 2, vsebina: null }, "izbris zadnji");
  assert.deepEqual([...s.kosi.keys()].sort(), ["0,0", "1,0", "2,0", "3,0", "4,0", "5,0", "6,0", "7,0"]);
  assert.ok(sh.shranjena(7));
  // 413 brez code (telo čez mejo strežnika): spremenjeni kosi 0,0–3,0 (~1,4 MB) bi šli v en paket; po 413 polovična
  // meja (PAKET_B / 2) → več manjših paketov, nič izgubljeno
  for (let i = 0; i < 4; i++) st.poteze[i * 7].pts.push([i * 1200 + 51, 60, 0.5]);
  st.poteze.push(poteza(1300, 100));
  s.prisili.push([413, { error: "Zahteva je prevelika." }]);
  const pred = puti(s).length;
  await sh.shraniZdaj(1, st);
  const po = puti(s).slice(pred);
  assert.equal(po[0].body.kosi.length, 4, "prvi poskus: vsi štirje kosi v enem paketu");
  assert.ok(po.length >= 3, `413, nato vsaj dva paketa (${po.length - 1})`);
  for (const x of po.slice(1)) assert.ok(x.bajti < PAKET_B / 2 + 5000, `${x.bajti} B`);
  assert.deepEqual(po.slice(1).flatMap((x) => x.body.kosi.map((y) => `${y.kx},${y.ky}`)).sort(), ["0,0", "1,0", "2,0", "3,0"]);
  assert.equal(s.kosi.get("1,0").vsebina.poteze.length, 8);
  assert.ok(sh.shranjena(7));
});

test("premik predmeta med kosi: izvor in cilj v istem paketu (skupina), zadržan kos zadrži celo skupino", () => {
  const z = (n, predmeti = []) => ({ niz: "x".repeat(n), vsebina: { v: 1, poteze: [], predmeti } });
  const osnove = { a: JSON.stringify({ v: 1, poteze: [], predmeti: [{ id: "p1" }] }) };
  // a izgubi p1 (izbris), c ga dobi; b in d nista povezana
  const seznam = poveziPremike([{ k: "a", z: null }, { k: "b", z: z(1_000_000) }, { k: "c", z: z(1_000_000, [{ id: "p1" }]) }, { k: "d", z: z(10) }], (x) => osnove[x.k] ?? null);
  assert.deepEqual(seznam.map((x) => x.skupina), ["a", undefined, "a", undefined]);
  assert.deepEqual(vPakete(seznam).map((x) => x.map((y) => y.k)), [["b"], ["c", "a", "d"]]);
  // zadržan kos: izvor (izguba) počaka, z njim tudi cilj; drugi kosi gredo
  seznam[0].izgubi = true;
  assert.deepEqual(brezIzgube(seznam).map((x) => x.k), ["b", "d"]);
});

test("prevelikeSkupine: skupina nad mejo bajtov ali nad 64 kosi", () => {
  const z = (n) => ({ niz: "x".repeat(n), vsebina: {} });
  const sez = [...Array.from({ length: 5 }, (_, i) => ({ k: `${i},0`, z: z(510_000), skupina: "0,0" })), { k: "0,5", z: z(510_000), skupina: "0,5" }, { k: "1,5", z: z(510_000), skupina: "0,5" }, { k: "9,9", z: z(1_950_000) }];
  assert.deepEqual([...prevelikeSkupine(sez)], ["0,0"], "pet polnih kosov da, dva ne, sam kos ni skupina");
  const mnogo = Array.from({ length: 65 }, (_, i) => ({ k: `${i},2`, z: null, skupina: "x" }));
  assert.deepEqual([...prevelikeSkupine(mnogo)], ["x"]);
});

test("premik predmeta med dvema skoraj polnima kosoma (~500 KB vsak): en paket, shranjeno", async () => {
  const s = streznik();
  const racun = (x) => ({ vrsta: "racun", id: "p1", x, y: 100, v: 20, vnos: "1+1", c: 0 });
  const gosta = gostePoteze();
  // ~51 KB na gosto potezo: 9 celih in ena krajša → ~508 KB na kos (tik pod STRAN_B 512 000)
  const poln = (x0) => [...Array.from({ length: 9 }, () => gosta(x0, 50)), { ...gosta(x0, 50), pts: gosta(x0, 50).pts.slice(0, 3500) }];
  s.razlicica = 2;
  s.kosi.set("0,0", { razlicica: 2, vsebina: zapisKosa({ poteze: poln(50), predmeti: [racun(1100)] }).vsebina });
  s.kosi.set("1,0", { razlicica: 2, vsebina: zapisKosa({ poteze: poln(1250), predmeti: [] }).vsebina });
  for (const v of s.kosi.values()) {
    const b = JSON.stringify(v.vsebina).length;
    assert.ok(b > 500_000 && b < 512_000, `kos ${b} B`);
  }
  const { sh, zadnje } = shramba(33);
  const st = stran(33);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(33, ["0,0", "1,0"]);
  st.predmeti[0].x = 1300; // v kos 1,0
  await sh.shraniZdaj(1, st);
  const pp = puti(s);
  assert.equal(pp.length, 1, "en paket");
  assert.deepEqual(pp[0].body.kosi.map((x) => `${x.kx},${x.ky}`).sort(), ["0,0", "1,0"]);
  assert.ok(pp[0].bajti > 1_000_000 && pp[0].bajti < PAKET_B, `${pp[0].bajti} B: nad staro mejo (paket 900 000, telo 1 MB), pod PAKET_B`);
  assert.deepEqual([...s.kosi].flatMap(([k, v]) => v.vsebina.predmeti.map((p) => [k, p.id, p.x])), [["1,0", "p1", 1300]]);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 10, "izvor obdrži poteze");
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.ok(sh.shranjena(33));
});

test("prevelik premik čez pet polnih kosov: ne pošlje se, strežnik obdrži stanje, kopije ostanejo, razveljavitev ga sprosti", async () => {
  const s = streznik();
  const racun = (id, x) => ({ vrsta: "racun", id, x, y: 100, v: 20, vnos: "1+1", c: 0 });
  const gosta = gostePoteze();
  const poln = (x0) => [...Array.from({ length: 9 }, () => gosta(x0, 50)), { ...gosta(x0, 50), pts: gosta(x0, 50).pts.slice(0, 3500) }];
  s.razlicica = 2;
  for (let i = 0; i < 5; i++) s.kosi.set(`${i},0`, { razlicica: 2, vsebina: zapisKosa({ poteze: poln(50 + i * 1200), predmeti: i < 4 ? [racun(`p${i}`, 1100 + i * 1200)] : [] }).vsebina });
  s.kosi.set("0,1", { razlicica: 2, vsebina: zapisKosa({ poteze: [poteza(100, 1300)], predmeti: [] }).vsebina });
  const prej = JSON.stringify([...s.kosi]);
  const kode = [];
  const { sh, zadnje, stanja } = shramba(34, { obPolno: (zid, st, k, sid, koda) => kode.push(koda) });
  const st = stran(34);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(34, [...s.kosi.keys()]);
  // štirje računi z enim izborom za +200: vsak v sosednji kos, premiki povežejo vseh pet kosov (~2,5 MB)
  for (const p of st.predmeti) p.x += 200;
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 0, "nedeljive skupine nad PAKET_B ni v nobenem PUT");
  assert.equal(JSON.stringify([...s.kosi]), prej, "strežnik obdrži zadnje stanje");
  assert.deepEqual(zadnje(), ["error", "zvezek_premik_velik"]);
  assert.deepEqual(kode, ["zvezek_premik_velik"]);
  assert.ok(!sh.shranjena(34), "kopije na napravi ostanejo");
  // »Poskusi znova«: premik se znova preveri (brez PUT) in napaka ostane, ne lažno »shranjeno«
  const n = stanja.length;
  sh.poskusiZnova();
  await cakaj(() => stanja.length > n && zadnje()[0] !== "saving");
  assert.equal(puti(s).length, 0);
  assert.deepEqual(zadnje(), ["error", "zvezek_premik_velik"]);
  // nova poteza v nepovezanem kosu gre, premik še vedno čaka (brez ponavljanja)
  st.poteze.push(poteza(200, 1400));
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1);
  assert.deepEqual(puti(s)[0].body.kosi.map((x) => `${x.kx},${x.ky}`), ["0,1"]);
  assert.deepEqual(zadnje(), ["error", "zvezek_premik_velik"]);
  // razveljavitev premika: nič več za shraniti
  for (const p of st.predmeti) p.x -= 200;
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1);
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.ok(sh.shranjena(34));
});

test("413 za en sam nedeljiv premik: brez ponavljanja enakega telesa, po spremembi nov poskus", async () => {
  const s = streznik();
  const racun = (x) => ({ vrsta: "racun", id: "p1", x, y: 100, v: 20, vnos: "1+1", c: 0 });
  s.razlicica = 2;
  s.kosi.set("0,0", { razlicica: 2, vsebina: zapisKosa({ poteze: [poteza(100, 100)], predmeti: [racun(1100)] }).vsebina });
  s.kosi.set("1,0", { razlicica: 2, vsebina: zapisKosa({ poteze: [poteza(1300, 100)], predmeti: [] }).vsebina });
  const { sh, zadnje } = shramba(35);
  const st = stran(35);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(35, ["0,0", "1,0"]);
  st.predmeti[0].x = 1300;
  s.prisiliPut.push([413, { error: "Zahteva je prevelika." }]);
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1, "en zavrnjen PUT, brez štirih enakih ponovitev");
  assert.deepEqual(zadnje(), ["error", "zvezek_premik_velik"]);
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1, "nespremenjen premik ostane zadržan");
  // sprememba v kosu premika sprosti celo skupino: izvor in cilj spet skupaj
  st.poteze.push(poteza(1350, 200));
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 2);
  assert.deepEqual(puti(s)[1].body.kosi.map((x) => `${x.kx},${x.ky}`).sort(), ["0,0", "1,0"]);
  assert.deepEqual([...s.kosi].flatMap(([k, v]) => v.vsebina.predmeti.map((p) => [k, p.x])), [["1,0", 1300]]);
  assert.deepEqual(zadnje(), ["saved", null]);
});

test("dve napravi premakneta isti predmet v različna kosa: en predmet (zadnji zapis), tudi po ponovnem odprtju in na celi tabli", async () => {
  const s = streznik();
  const racun = (x, y = 100, id = "p1") => ({ vrsta: "racun", id, x, y, v: 20, vnos: "1+1", c: 0 });
  s.razlicica = 2;
  s.kosi.set("0,0", { razlicica: 2, vsebina: zapisKosa({ poteze: [], predmeti: [racun(1100)] }).vsebina });
  const naStrezniku = () => [...s.kosi].flatMap(([k, v]) => v.vsebina.predmeti.map((p) => [k, p.id, p.x]));
  const A = shramba(7), B = shramba(8);
  const stA = stran(1), stB = stran(1);
  for (const [n, st] of [[A, stA], [B, stB]]) (await n.sh.odpriTablo(1, st, { kazalo: s.kazalo() }), await n.sh.nalozi(1, ["0,0"]));
  const pB = stB.predmeti[0];
  stA.predmeti[0].x = 1300; // A: v kos 1,0
  await A.sh.shraniZdaj(1, stA);
  assert.deepEqual(naStrezniku(), [["1,0", "p1", 1300]]);
  pB.x = 2500; // B: v kos 2,0 (409 za 0,0, nato 409 za 1,0: naloži, odstrani kopijo A, zapiše 2,0 in izbris 1,0)
  await B.sh.shraniZdaj(1, stB);
  assert.deepEqual(B.zadnje(), ["saved", null]);
  assert.deepEqual(stB.predmeti, [pB], "B obdrži svoj predmet (istovetnost)");
  assert.deepEqual(naStrezniku(), [["2,0", "p1", 2500]]);
  // ponovno odprtje (nova naprava) in cela tabla (tisk, izvoz): en p1 pri B
  const C = shramba(9), stC = stran(1);
  const kljuci = s.kazalo().map(([kx, ky]) => kljuc(kx, ky));
  await C.sh.odpriTablo(1, stC, { kazalo: s.kazalo() });
  await C.sh.nalozi(1, kljuci);
  assert.deepEqual(stC.predmeti.map((p) => [p.id, p.x]), [["p1", 2500]]);
  const pot = "/api/students/9/zvezek/1/strani/1/kosi";
  const vse = await naloziVse(stran(1), { kazalo: poKljucu(s.kazalo()), preberi: (k) => beri(pot, k) });
  assert.deepEqual(vse.stran.predmeti.map((p) => [p.id, p.x]), [["p1", 2500]]);
  // A (zastarel pomnilnik: p1 v 1,0) naloži kos 2,0: dvojnik se odstrani (zadnji zapis zmaga), strežnik ostane
  await A.sh.nalozi(1, ["2,0"]);
  await A.sh.izprazni();
  assert.deepEqual(stA.predmeti.map((p) => [p.id, p.x]), [["p1", 2500]]);
  assert.deepEqual(naStrezniku(), [["2,0", "p1", 2500]]);
  assert.ok(A.sh.shranjena(1));
});

test("kontrola: isti predmet premaknjen znotraj kosa na obeh napravah ostane en (velja zadnji zapis)", async () => {
  const s = streznik();
  s.razlicica = 2;
  s.kosi.set("0,0", { razlicica: 2, vsebina: zapisKosa({ poteze: [], predmeti: [{ vrsta: "racun", id: "p1", x: 100, y: 100, v: 20, vnos: "1+1", c: 0 }] }).vsebina });
  const A = shramba(7), B = shramba(8);
  const stA = stran(1), stB = stran(1);
  for (const [n, st] of [[A, stA], [B, stB]]) (await n.sh.odpriTablo(1, st, { kazalo: s.kazalo() }), await n.sh.nalozi(1, ["0,0"]));
  stA.predmeti[0].x = 200;
  await A.sh.shraniZdaj(1, stA);
  const pB = stB.predmeti[0];
  pB.x = 300;
  await B.sh.shraniZdaj(1, stB);
  assert.deepEqual(stB.predmeti, [pB]);
  assert.deepEqual([...s.kosi].flatMap(([k, v]) => v.vsebina.predmeti.map((p) => [k, p.id, p.x])), [["0,0", "p1", 300]]);
});

test("kontrola: dva različna predmeta, hkrati premaknjena v različna kosa, ostaneta oba", async () => {
  const s = streznik();
  const racun = (id, x) => ({ vrsta: "racun", id, x, y: 100, v: 20, vnos: "1+1", c: 0 });
  s.razlicica = 2;
  s.kosi.set("0,0", { razlicica: 2, vsebina: zapisKosa({ poteze: [], predmeti: [racun("p1", 1000), racun("p2", 1100)] }).vsebina });
  const A = shramba(7), B = shramba(8);
  const stA = stran(1), stB = stran(1);
  for (const [n, st] of [[A, stA], [B, stB]]) (await n.sh.odpriTablo(1, st, { kazalo: s.kazalo() }), await n.sh.nalozi(1, ["0,0"]));
  stA.predmeti.find((p) => p.id === "p1").x = 1300;
  await A.sh.shraniZdaj(1, stA);
  stB.predmeti.find((p) => p.id === "p2").x = 2500;
  await B.sh.shraniZdaj(1, stB);
  assert.deepEqual(B.zadnje(), ["saved", null]);
  assert.deepEqual([...s.kosi].flatMap(([k, v]) => v.vsebina.predmeti.map((p) => [k, p.id, p.x])).sort(), [["1,0", "p1", 1300], ["2,0", "p2", 2500]]);
  const C = shramba(9), stC = stran(1);
  await C.sh.odpriTablo(1, stC, { kazalo: s.kazalo() });
  await C.sh.nalozi(1, s.kazalo().map(([kx, ky]) => kljuc(kx, ky)));
  assert.deepEqual(stC.predmeti.map((p) => [p.id, p.x]).sort(), [["p1", 1300], ["p2", 2500]]);
});

test("kopija na napravi: en vnos na umazan kos z različico; ob »online« gre na strežnik, tudi kopija zaprte table", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const { sh, zadnje } = shramba(9);
  const st = stran(8);
  await sh.odpriTablo(3, st, { kazalo: s.kazalo() });
  await sh.nalozi(8, ["0,0"]);
  s.brezPovezave = true;
  st.poteze.push(poteza(20, 20), poteza(1300, 20), poteza(-50, -50));
  sh.shraniKasneje(3, st);
  await sh.izprazni();
  assert.deepEqual(zadnje(), ["offline", null]);
  const kopije = await sh.naNapravi(3, 8);
  assert.deepEqual(kopije.map((v) => [v.kljuc, v.razlicica, v.vsebina.poteze.length]).sort(), [["9:3:8:-1,-1", 0, 1], ["9:3:8:0,0", 2, 2], ["9:3:8:1,0", 0, 1]]);
  // povezava je spet tu: odprta tabla se shrani
  s.brezPovezave = false;
  await naOnline();
  await sh.izprazni();
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.deepEqual(await sh.naNapravi(3, 8), []);
  assert.equal(s.kosi.size, 3);
  // zaprta tabla: kopija drugega profila ostane, druga naprava medtem spremeni isti kos → združi
  s.brezPovezave = true;
  st.poteze.push(poteza(30, 30));
  await sh.shraniZdaj(3, st);
  await sh.zapriTablo(8);
  assert.equal((await sh.naNapravi(3, 8)).length, 1);
  s.brezPovezave = false;
  s.daj("0,0", [poteza(10, 10), poteza(20, 20), poteza(700, 700)]);
  await naOnline();
  assert.deepEqual(await sh.naNapravi(3, 8), []);
  assert.deepEqual(nizi(s.kosi.get("0,0").vsebina), nizi(zapisKosa({ poteze: [poteza(10, 10), poteza(20, 20), poteza(700, 700), poteza(30, 30)] }).vsebina));
});

test("ponovno odprtje: kopije kosov se vrnejo v pomnilnik in shranijo; kopija cele strani (pf 3) gre med spore", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const prva = shramba(10);
  const st = stran(9);
  await prva.sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await prva.sh.nalozi(9, ["0,0"]);
  s.brezPovezave = true;
  st.poteze.push(poteza(40, 40));
  await prva.sh.shraniZdaj(1, st);
  prva.sh.zapri(); // zaprt zavihek
  s.brezPovezave = false;
  const druga = shramba(10);
  const st2 = stran(9);
  const { obnovljeni } = await druga.sh.odpriTablo(1, st2, { kazalo: s.kazalo() });
  assert.deepEqual(obnovljeni, ["0,0"]);
  assert.equal(st2.poteze.length, 2);
  assert.ok(druga.sh.nalozen(9, "0,0"));
  await druga.sh.izprazni();
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2);
  assert.deepEqual(await druga.sh.naNapravi(1, 9), []);
  // zvezek.js: kopija cele strani table iz kosov (pf 3) ne prepiše table
  assert.equal(potrebenPf("neskoncna", [[0, 0, 2]]), PF_KOSI);
  assert.equal(potrebenPf("neskoncna", []), PF_KOSI);
  assert.equal(potrebenPf("neskoncna"), 3);
});

test("odhod in odjava: keepalive za majhna telesa; posljiPredOdjavo pošlje kose zaprtih tabel po poti kosov", async () => {
  const s = streznik();
  const { sh } = shramba(11);
  const st = stran(10);
  await sh.odpriTablo(1, st, { kazalo: [] });
  st.poteze.push(poteza(10, 10));
  sh.shraniKasneje(1, st);
  await sh.posljiObOdhodu();
  assert.deepEqual(puti(s).map((k) => k.keepalive), [true]);
  // veliko telo (čez 60 KB) brez keepalive
  for (let i = 0; i < 8; i++) st.poteze.push(poteza(100 + i, 100, 2000));
  sh.shraniKasneje(1, st);
  await sh.posljiObOdhodu();
  assert.deepEqual(puti(s).map((k) => k.keepalive), [true, false]);
  // zaprta tabla drugega profila: odjava jo pošlje kot kose (ne kot celo stran)
  const drug = shramba(12);
  const s2 = stran(11);
  await drug.sh.odpriTablo(2, s2, { kazalo: [] });
  s.brezPovezave = true;
  s2.poteze.push(poteza(1300, 1300));
  await drug.sh.shraniZdaj(2, s2);
  drug.sh.zapri();
  assert.deepEqual(await posljiPredOdjavo(2000), { ostale: 1, mreza: true });
  s.brezPovezave = false;
  s.klici.length = 0;
  assert.deepEqual(await posljiPredOdjavo(2000), { ostale: 0, mreza: false });
  assert.deepEqual(s.klici.map((k) => [k.method, k.url, k.keepalive]), [["PUT", "/api/students/12/zvezek/2/strani/11/kosi", true]]);
  assert.equal(s.kosi.get("1,1").vsebina.poteze.length, 1);
});

// gosta poteza (~3900 točk, ~43 KB) v kvadratu 1000 × 1000 od (x0, y0); ponovljiva
function gostePoteze() {
  let seme = 7;
  const nakljucno = () => ((seme = (seme * 16807) % 2147483647) / 2147483647);
  return (x0, y0) => ({ o: "pero", b: "modra", d: 0, pts: Array.from({ length: 3900 }, () => [x0 + nakljucno() * 1000, y0 + nakljucno() * 1000, 0.3 + nakljucno() * 0.5]) });
}

test("pozabiTablo med shranjevanjem: izid zapisa ne velja, kopije se izbrišejo in ne vrnejo", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const { sh, zadnje } = shramba(20);
  const st = stran(20);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(20, ["0,0"]);
  st.poteze.push(poteza(50, 50));
  const spusti = s.zadrzi();
  s.prisiliPut.push([0]); // zapis, ki teče, ne uspe (ni povezave)
  const shr = sh.shraniZdaj(1, st);
  await cakaj(() => puti(s).length === 1);
  assert.equal((await sh.naNapravi(1, 20)).length, 1);
  const poz = sh.pozabiTablo(1, 20);
  st.poteze.push(poteza(60, 60)); // sprememba med zapisom: ne sme ustvariti nove kopije
  spusti();
  await shr;
  await poz;
  assert.deepEqual(await sh.naNapravi(1, 20), []);
  assert.deepEqual(zadnje(), ["saved", null], "pozabljena tabla ne čaka na povezavo");
  assert.ok(sh.shranjena(20));
  await naOnline();
  assert.equal(puti(s).length, 1, "brez novega poskusa");
  assert.deepEqual(await sh.naNapravi(1, 20), []);
});

test("zapriTablo med shranjevanjem: shraniKasneje ne pusti časovnika, zadnje stanje ostane na napravi", async (t) => {
  const s = streznik();
  const { sh, zadnje } = shramba(21);
  const st = stran(21);
  await sh.odpriTablo(1, st, { kazalo: [] });
  st.poteze.push(poteza(10, 10));
  const spusti = s.zadrzi();
  const shr = sh.shraniZdaj(1, st);
  await cakaj(() => puti(s).length === 1);
  const zap = sh.zapriTablo(21);
  t.mock.timers.enable({ apis: ["setTimeout"] });
  st.poteze.push(poteza(1300, 10));
  sh.shraniKasneje(1, st); // med zapiranjem: nič
  spusti();
  await shr;
  await zap;
  assert.doesNotThrow(() => t.mock.timers.tick(5000), "brez časovnika zaprte table");
  assert.doesNotThrow(() => sh.shraniKasneje(1, st), "zaprta tabla: nič");
  assert.equal(puti(s).length, 1);
  assert.deepEqual((await sh.naNapravi(1, 21)).map((v) => v.kos), ["1,0"], "sprememba med zapiranjem gre kot kopija zaprte table");
  assert.deepEqual(zadnje(), ["saved", null]);
});

test("odpriTablo na že odprti strani vrne obstoječe stanje: kopije se ne dodajo znova; zapri() ustavi zamik", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const prva = shramba(22);
  const st = stran(22);
  await prva.sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await prva.sh.nalozi(22, ["0,0"]);
  s.brezPovezave = true;
  st.poteze.push(poteza(40, 40));
  await prva.sh.shraniZdaj(1, st);
  prva.sh.zapri();
  s.brezPovezave = false;
  const druga = shramba(22);
  const st2 = stran(22);
  const [a, b] = await Promise.all([druga.sh.odpriTablo(1, st2, { kazalo: s.kazalo() }), druga.sh.odpriTablo(1, st2, { kazalo: s.kazalo() })]);
  assert.deepEqual([a.obnovljeni, b.obnovljeni], [["0,0"], []]);
  const c = await druga.sh.odpriTablo(1, st2, { kazalo: s.kazalo() });
  assert.deepEqual(c.obnovljeni, []);
  assert.equal(c.stran, st2, "obstoječa stran");
  assert.equal(st2.poteze.length, 2, "brez podvojenih potez");
  await druga.sh.izprazni();
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2);
  // zapri(): zamik ne velja več (shranjena ne poroča »shranjujem«)
  const tretja = shramba(23);
  const st3 = stran(23);
  await tretja.sh.odpriTablo(1, st3, { kazalo: [] });
  tretja.sh.shraniKasneje(1, st3);
  assert.equal(tretja.sh.shranjena(23), false);
  tretja.sh.zapri();
  assert.ok(tretja.sh.shranjena(23));
});

test("pošiljanje kopij zaprte table ne izbriše kopije table, ki se medtem odpre", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const A = shramba(24);
  const st = stran(24);
  await A.sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await A.sh.nalozi(24, ["0,0"]);
  s.brezPovezave = true;
  st.poteze.push(poteza(40, 40));
  await A.sh.shraniZdaj(1, st);
  A.sh.zapri();
  s.brezPovezave = false;
  const B = shramba(24);
  const spusti = s.zadrzi();
  const pos = naOnline(); // pošiljanje kopij zaprte table
  await cakaj(() => puti(s).length === 1);
  const st2 = stran(24);
  const odp = B.sh.odpriTablo(1, st2, { kazalo: s.kazalo() });
  for (let i = 0; i < 20; i++) await new Promise((ok) => setImmediate(ok));
  spusti();
  await odp;
  await pos;
  // neshranjena vsebina table ima kopijo na napravi
  assert.ok(B.sh.shranjena(24) || (await B.sh.naNapravi(1, 24)).length > 0, "neshranjeno brez kopije");
  await B.sh.nalozi(24, ["0,0"]);
  await B.sh.izprazni();
  assert.equal(st2.poteze.length, 2, "brez podvojenih potez");
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2);
  assert.ok(B.sh.shranjena(24));
  assert.deepEqual(await B.sh.naNapravi(1, 24), []);
});

test("413 zvezek_kos_velik za cilj premika z lasom: izvor se ne pošlje, obPolno", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(1100, 10)]);
  const { sh, polni, zadnje } = shramba(25);
  const st = stran(25);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(25, ["0,0"]);
  const [p] = st.poteze;
  st.poteze.splice(0, 1, { ...p, pts: p.pts.map(([x, y, t]) => [x + 200, y, t]) });
  s.prisiliPut.push([413, { error: "Ta del table je poln.", code: "zvezek_kos_velik", kx: 1, ky: 0 }]);
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 1, "izvor brez cilja ne gre");
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 1, "črnilo ostane na strežniku");
  assert.deepEqual(polni, ["1,0"]);
  assert.deepEqual((await sh.naNapravi(1, 25)).map((v) => v.kos).sort(), ["0,0", "1,0"]);
  assert.deepEqual(zadnje(), ["error", "zvezek_kos_velik"]);
  assert.equal(sh.shranjena(25), false);
});

test("zadržan kos (neberljiv ali prevelik na odjemalcu): kosi, ki izgubijo črnilo, počakajo", async () => {
  // neberljiv cilj
  const s = streznik();
  s.daj("0,0", [poteza(1100, 10)]);
  s.daj("1,0", [poteza(1300, 300)]);
  s.neberljivi.add("1,0");
  const { sh } = shramba(26);
  const st = stran(26);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(26, ["0,0", "1,0"]);
  const i = st.poteze.findIndex((x) => x.pts[0][0] === 1100);
  st.poteze.splice(i, 1, { ...st.poteze[i], pts: st.poteze[i].pts.map(([x, y, t]) => [x + 200, y, t]) });
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 0);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 1);
  // prevelik kos na odjemalcu (čez MAX_POTEZ): obPolno, izbris v drugem kosu počaka
  const s2 = streznik();
  const B = shramba(27);
  const st2 = stran(27);
  await B.sh.odpriTablo(1, st2, { kazalo: [] });
  st2.poteze.push(poteza(10, 10));
  await B.sh.shraniZdaj(1, st2);
  assert.deepEqual([...s2.kosi.keys()], ["0,0"]);
  st2.poteze.length = 0;
  for (let j = 0; j < 6001; j++) st2.poteze.push(poteza(1210 + (j % 100) * 9, 10 + Math.floor(j / 100) * 9, 2));
  await B.sh.shraniZdaj(1, st2);
  assert.deepEqual(B.polni, ["1,0"]);
  assert.equal(puti(s2).length, 1, "izbris ne gre");
  assert.deepEqual([...s2.kosi.keys()], ["0,0"]);
  assert.deepEqual(B.zadnje(), ["error", "zvezek_kos_velik"]);
});

test("po KROGI krogih velja zadnji vzrok; meja paketov se po uspehu ponastavi", async () => {
  const s = streznik();
  const { sh, polni, zadnje } = shramba(31);
  const st = stran(31);
  await sh.odpriTablo(1, st, { kazalo: [] });
  st.poteze.push(poteza(10, 10), poteza(1300, 10));
  const r409 = [409, { code: "zvezek_razlicica", kosi: [{ kx: 0, ky: 0, razlicica: 0 }] }];
  s.prisiliPut.push(r409, r409, r409, [413, { error: "Ta del table je poln.", code: "zvezek_kos_velik", kx: 1, ky: 0 }]);
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 4);
  assert.deepEqual(zadnje(), ["error", "zvezek_kos_velik"], "zadnji vzrok, ne 409");
  assert.deepEqual(polni, ["1,0"]);
  // meja: 413 brez code razpolovi pakete; po uspehu spet ena velika meja. Štirje kosi s ~260 KB (skupaj nad PAKET_B / 2,
  // pod PAKET_B): s polovično mejo dva paketa, s celo eden
  const s2 = streznik();
  const B = shramba(32);
  const st2 = stran(32);
  await B.sh.odpriTablo(1, st2, { kazalo: [] });
  const gosta = gostePoteze();
  for (let j = 0; j < 5; j++) for (let i = 0; i < 4; i++) st2.poteze.push(gosta(i * 1200 + 50, 50));
  s2.prisiliPut.push([413, { error: "Zahteva je prevelika." }]);
  await B.sh.shraniZdaj(1, st2);
  assert.equal(puti(s2).length, 3, "413, nato dva paketa");
  assert.equal(puti(s2)[0].body.kosi.length, 4, "prvi poskus: en paket");
  assert.ok(puti(s2)[0].bajti > PAKET_B / 2 && puti(s2)[0].bajti < PAKET_B, `${puti(s2)[0].bajti} B`);
  assert.deepEqual([...s2.kosi.keys()].sort(), ["0,0", "1,0", "2,0", "3,0"]);
  for (let i = 0; i < 4; i++) st2.poteze.push(poteza(i * 1200 + 100, 100));
  await B.sh.shraniZdaj(1, st2);
  assert.equal(puti(s2).length, 4, "en paket");
  assert.equal(puti(s2)[3].body.kosi.length, 4, "vsi štirje kosi v enem paketu (meja ponastavljena)");
  assert.ok(B.sh.shranjena(32));
});

test("kopije zaprte table: 413 brez code razdeli paket, zvezek_kos_velik gre v obPolno", async () => {
  const s = streznik();
  // kopija zaprte table (profil 28): zapis brez povezave, zavihek zaprt
  const zaprta = async (sid, poteze) => {
    const A = shramba(28);
    const st = stran(sid);
    await A.sh.odpriTablo(1, st, { kazalo: [] });
    s.brezPovezave = true;
    st.poteze.push(...poteze);
    await A.sh.shraniZdaj(1, st);
    A.sh.zapri();
    s.brezPovezave = false;
  };
  await zaprta(28, [poteza(10, 10), poteza(1300, 10)]);
  const B = shramba(28);
  s.prisiliPut.push([413, { error: "Zahteva je prevelika." }]);
  await naOnline();
  assert.equal(puti(s).length, 3, "413, nato dva paketa");
  assert.deepEqual([...s.kosi.keys()].sort(), ["0,0", "1,0"]);
  assert.deepEqual(await B.sh.naNapravi(1, 28), []);
  await zaprta(29, [poteza(30, 30)]);
  s.prisiliPut.push([413, { error: "Ta del table je poln.", code: "zvezek_kos_velik", kx: 0, ky: 0 }]);
  await naOnline();
  assert.deepEqual(B.polni, ["0,0"]);
  assert.equal((await B.sh.naNapravi(1, 29)).length, 1, "kopija ostane");
});

test("odlozi (PR 5): čist kos gre iz pomnilnika z osnovo in se nikoli ne izbriše; umazanih ne odloži", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  s.daj("1,0", [poteza(1300, 10)]);
  const { sh } = shramba(33);
  const st = stran(33);
  await sh.odpriTablo(1, st, { kazalo: s.kazalo() });
  await sh.nalozi(33, ["0,0", "1,0"]);
  st.poteze.push(poteza(1400, 20)); // 1,0 umazan
  assert.deepEqual(sh.odlozi(33, ["0,0", "1,0", "5,5"]), ["0,0"]);
  assert.equal(sh.nalozen(33, "0,0"), false);
  assert.ok(sh.nalozen(33, "1,0"));
  assert.equal(st.poteze.length, 2);
  await sh.shraniZdaj(1, st);
  assert.deepEqual(puti(s).map((x) => x.body.kosi.map((k) => [k.kx, k.ky])), [[[1, 0]]], "brez izbrisa odloženega kosa");
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 1);
  assert.ok(sh.shranjena(33));
  assert.deepEqual(await sh.nalozi(33, ["0,0"]), ["0,0"]);
  assert.equal(st.poteze.length, 3);
  // med shranjevanjem se nič ne odloži
  const spusti = s.zadrzi();
  st.poteze.push(poteza(1500, 30));
  const shr = sh.shraniZdaj(1, st);
  await cakaj(() => puti(s).length === 2);
  assert.deepEqual(sh.odlozi(33, ["0,0"]), []);
  spusti();
  await shr;
  assert.deepEqual(sh.odlozi(33, ["0,0", "1,0"]), ["0,0", "1,0"]);
  assert.deepEqual(st.poteze, []);
  await sh.shraniZdaj(1, st);
  assert.equal(puti(s).length, 2);
});

test("odpriTablo z novo stranjo z istim id (zamenjana stran): stara tabla se zapre in shrani, shranjujejo se spremembe nove", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const { sh, zadnje } = shramba(34);
  const stara = stran(34);
  await sh.odpriTablo(1, stara, { kazalo: s.kazalo() });
  await sh.nalozi(34, ["0,0"]);
  stara.poteze.push(poteza(60, 60)); // neshranjena sprememba stare strani
  sh.shraniKasneje(1, stara);
  const nova = stran(34);
  const r = await sh.odpriTablo(1, nova, { kazalo: s.kazalo() });
  assert.notEqual(r.stran, stara, "ne vrne stare strani");
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2, "stara tabla se je ob zaprtju shranila");
  // spremembe nove strani gredo na strežnik (tudi tiste med zapiranjem stare: shraniKasneje ob odprtju)
  assert.deepEqual(await sh.nalozi(34, ["0,0"]), ["0,0"]);
  assert.equal(nova.poteze.length, 2);
  nova.poteze.push(poteza(1300, 10));
  sh.shraniKasneje(1, nova);
  await sh.izprazni();
  assert.equal(s.kosi.get("1,0").vsebina.poteze.length, 1);
  assert.ok(sh.shranjena(34));
  assert.deepEqual(zadnje(), ["saved", null]);
  stara.poteze.push(poteza(1400, 900)); // stara stran se ne shranjuje več
  sh.shraniKasneje(1, stara);
  await sh.izprazni();
  assert.equal(s.kosi.get("1,0").vsebina.poteze.length, 1);
  // sprememba nove strani med zapiranjem stare (shraniKasneje tedaj ne naredi nič) se shrani ob odprtju
  const tretja = stran(34);
  const odpiranje = sh.odpriTablo(1, tretja, { kazalo: s.kazalo() });
  tretja.poteze.push(poteza(2500, 10));
  sh.shraniKasneje(1, tretja);
  await odpiranje;
  assert.equal(sh.shranjena(34), false, "čaka na zamik");
  await sh.izprazni();
  assert.equal(s.kosi.get("2,0").vsebina.poteze.length, 1);
  assert.ok(sh.shranjena(34));
});

// Osnova pretvorbe (kot zvezek-kosi.js osnovaPretvorbe): kosi vsebine strežnika v enem zapisu.
function osnova(poteze) {
  const out = new Map();
  for (const [k, kos] of razdeli(poteze, [])) out.set(k, zapisKosa(kos).niz);
  return out;
}

test("pretvorba (PR 7): prvi zapis pretvori tablo v enem zapisu; pošlje le cele spremenjene kose, nato običajno", async () => {
  const s = streznik();
  const zacetne = [poteza(10, 10), poteza(1300, 10), poteza(2500, 1300)];
  s.enZapis = { poteze: zacetne.map((x) => vZapis(x, [-16000, -16000, 16000, 16000])), predmeti: [] };
  const pretvorjene = [];
  const { sh, zadnje } = shramba(40, { obPretvorjeno: (zid, st) => pretvorjene.push(st.id) });
  const st = { ...stran(40), razlicica: s.razlicica, poteze: s.enZapis.poteze.map(izZapisa) };
  await sh.odpriTablo(1, st, { kazalo: [], pretvori: { razlicica: s.razlicica, osnova: osnova(st.poteze) } });
  assert.ok(sh.nalozen(40, "0,0") && sh.nalozen(40, "1,0") && sh.nalozen(40, "2,1"), "kosi osnove so naloženi");
  assert.deepEqual(sh.odlozi(40, ["0,0", "1,0"]), [], "med pretvorbo se nič ne odloži");
  st.poteze.splice(1, 1); // zbriše potezo v 1,0
  st.poteze.push(poteza(40, 40)); // doda v 0,0
  sh.shraniKasneje(1, st);
  assert.deepEqual(await sh.naNapravi(1, 40), [], "pred pretvorbo brez kopij kosov");
  await sh.izprazni();
  const [put] = puti(s);
  assert.equal(put.body.pretvori, 1);
  assert.deepEqual(put.body.kosi.map((x) => [x.kx, x.ky, x.razlicica, x.vsebina?.poteze.length ?? null]).sort(), [[0, 0, 0, 2], [1, 0, 0, null]], "cela spremenjena kosa, nespremenjen 2,1 ne");
  assert.deepEqual([...s.kosi.keys()].sort(), ["0,0", "2,1"]);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2);
  assert.deepEqual(pretvorjene, [40]);
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.equal(st.razlicica, s.razlicica);
  // naslednji zapis v neposlan kos osnove: z različico pretvorbe, brez spora in brez pretvori
  st.poteze.push(poteza(2600, 1400));
  await sh.shraniZdaj(1, st);
  const drugi = puti(s)[1].body;
  assert.equal(drugi.pretvori, undefined);
  assert.deepEqual(drugi.kosi.map((x) => [x.kx, x.ky, x.razlicica]), [[2, 1, 2]]);
  assert.equal(s.kosi.get("2,1").vsebina.poteze.length, 2);
  assert.equal(puti(s).length, 2, "brez 409");
  assert.ok(sh.shranjena(40));
});

test("pretvorba v več paketih: kosi osnove v drugem paketu gredo z različico pretvorbe (brez lažnega spora)", async () => {
  const s = streznik();
  // 70 kosov osnove (več kot 64 v paketu), vsak dobi novo potezo: dva paketa
  const mesta = Array.from({ length: 70 }, (_, i) => [(i % 10) * 1200 + 10, Math.floor(i / 10) * 1200 + 10]);
  s.enZapis = { poteze: mesta.map(([x, y]) => vZapis(poteza(x, y), [-16000, -16000, 16000, 16000])), predmeti: [] };
  const { sh, zdruzeni, zadnje } = shramba(45);
  const st = { ...stran(45), razlicica: s.razlicica, poteze: s.enZapis.poteze.map(izZapisa) };
  await sh.odpriTablo(1, st, { kazalo: [], pretvori: { razlicica: s.razlicica, osnova: osnova(st.poteze) } });
  for (const [x, y] of mesta) st.poteze.push(poteza(x + 300, y + 300));
  await sh.shraniZdaj(1, st);
  const [p1, p2, ...vec] = puti(s);
  assert.deepEqual(vec, [], "brez 409 in ponovnega poskusa");
  assert.equal(p1.body.pretvori, 1);
  assert.equal(p2.body.pretvori, undefined);
  assert.equal(p1.body.kosi.length + p2.body.kosi.length, 70);
  assert.deepEqual([...new Set(p2.body.kosi.map((x) => x.razlicica))], [2], "različica pretvorbe");
  assert.deepEqual(zdruzeni, []);
  assert.deepEqual(zadnje(), ["saved", null]);
  assert.ok([...s.kosi.values()].every((k) => k.vsebina.poteze.length === 2));
});

test("pretvorba (PR 7): 413 zvezek_poln pusti tablo v enem zapisu, nov poskus ob naslednji spremembi", async () => {
  const s = streznik();
  s.enZapis = { poteze: [vZapis(poteza(10, 10), [-16000, -16000, 16000, 16000])], predmeti: [] };
  const { sh, zadnje } = shramba(41);
  const st = { ...stran(41), razlicica: s.razlicica, poteze: s.enZapis.poteze.map(izZapisa) };
  await sh.odpriTablo(1, st, { kazalo: [], pretvori: { razlicica: s.razlicica, osnova: osnova(st.poteze) } });
  st.poteze.push(poteza(30, 30));
  s.prisiliPut.push([413, { error: "Zvezki so polni.", code: "zvezek_poln" }]);
  await sh.shraniZdaj(1, st);
  assert.deepEqual(zadnje(), ["error", "zvezek_poln"]);
  assert.ok(s.enZapis, "tabla ostane v enem zapisu");
  st.poteze.push(poteza(60, 60));
  sh.shraniKasneje(1, st);
  await sh.izprazni();
  assert.equal(puti(s).at(-1).body.pretvori, 1);
  assert.equal(s.enZapis, null);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 3);
  assert.deepEqual(zadnje(), ["saved", null]);
});

test("spor brez združevanja (zdruzi: false) in spor pretvorbe: obSporu, tabla ne pošilja, dokler koncajSpor", async () => {
  const s = streznik();
  s.daj("0,0", [poteza(10, 10)]);
  const spori = [];
  const A = shramba(42), B = shramba(43, { zdruzi: false, obSporu: (zid, st) => spori.push(st) });
  const sa = stran(5), sb = stran(5);
  for (const [x, st] of [[A, sa], [B, sb]]) {
    await x.sh.odpriTablo(1, st, { kazalo: s.kazalo() });
    await x.sh.nalozi(5, ["0,0"]);
  }
  sa.poteze.push(poteza(100, 100));
  await A.sh.shraniZdaj(1, sa);
  sb.poteze.push(poteza(200, 200));
  await B.sh.shraniZdaj(1, sb);
  await cakaj(() => spori.length === 1);
  assert.equal(spori[0], sb);
  assert.equal(sb.poteze.length, 2, "brez združevanja");
  assert.deepEqual(B.zadnje(), ["error", "zvezek_razlicica"]);
  assert.equal(s.kosi.get("0,0").vsebina.poteze.length, 2, "na strežniku le A");
  const n = puti(s).length;
  sb.poteze.push(poteza(300, 300));
  await B.sh.shraniZdaj(1, sb);
  assert.equal(puti(s).length, n, "med sporom ne pošilja");
  B.sh.koncajSpor(5);
  await B.sh.shraniZdaj(1, sb);
  await cakaj(() => spori.length === 2);
  // pretvorba, ko je bila tabla medtem spremenjena drugje: obSporu tudi z združevanjem
  const s2 = streznik();
  s2.enZapis = { poteze: [vZapis(poteza(10, 10), [-16000, -16000, 16000, 16000])], predmeti: [] };
  const spori2 = [];
  const C = shramba(44, { obSporu: (zid, st) => spori2.push(st) });
  const sc = { ...stran(6), razlicica: s2.razlicica, poteze: s2.enZapis.poteze.map(izZapisa) };
  await C.sh.odpriTablo(1, sc, { kazalo: [], pretvori: { razlicica: s2.razlicica, osnova: osnova(sc.poteze) } });
  s2.razlicica++; // druga naprava je shranila celo stran
  sc.poteze.push(poteza(50, 50));
  await C.sh.shraniZdaj(1, sc);
  await cakaj(() => spori2.length === 1);
  assert.ok(s2.enZapis, "brez pretvorbe");
  assert.deepEqual(C.zdruzeni, []);
});

// Urejevalnik (zvezek-kosi.js ustvariKoseZvezka) s tablo v enem zapisu (osnova kot zvezek.js stranIzStreznika) in
// shrambo cele strani, ki ničesar ne pošilja (kopija cele strani na napravi).
function urejevalnikTable(s, id, { spor } = {}) {
  const st = { ...stran(id), razlicica: s.razlicica, poteze: s.enZapis.poteze.map(izZapisa) };
  Object.defineProperty(st, "osnovaTable", { value: { razlicica: st.razlicica, poteze: st.poteze.slice(), predmeti: [] }, configurable: true, writable: true });
  const stanja = [], toasti = [];
  const ur = { strani: [st], zid: 1, D: { toast: (x) => toasti.push(x) }, t: (k) => k, napakaBesedilo: (e) => e.code };
  const cela = { naNapravo: async () => {}, pozabiNaNapravi: async () => {}, shranjena: () => true, kopirajStran: async () => ({ kopija: 1 }) };
  const k = ustvariKoseZvezka(ur, { cela, studentId: id, stanje: (x, koda) => stanja.push([x, koda]), spor: (...a) => spor(k.shramba, ...a) });
  return { st, ur, sh: k.shramba, stanja, toasti };
}
const umiri = async () => {
  for (let i = 0; i < 50; i++) await new Promise((ok) => setImmediate(ok));
};

test("zavrnjena pretvorba (413 zvezek_poln) v urejevalniku: stran ostane v enem zapisu (brez kosi), ni shranjena, nov poskus ob spremembi", async () => {
  const s = streznik();
  s.enZapis = { poteze: [vZapis(poteza(10, 10), [-16000, -16000, 16000, 16000])], predmeti: [] };
  const { st, sh } = urejevalnikTable(s, 46);
  try {
    st.poteze.push(poteza(30, 30));
    s.prisiliPut.push([413, { error: "Zvezki so polni.", code: "zvezek_poln" }]);
    await sh.shraniZdaj(1, st);
    assert.equal(st.kosi, undefined, "ni tabla iz kosov");
    assert.ok(st.osnovaTable);
    assert.equal(sh.shranjena(46), false, "zadnje stanje ni na strežniku");
    // kopija bi bila starejša: najprej shrani (znova zavrnjeno), kopije ni
    s.prisiliPut.push([413, { error: "Zvezki so polni.", code: "zvezek_poln" }]);
    await assert.rejects(sh.kopirajStran(1, 46));
    assert.equal(st.kosi, undefined);
    st.poteze.push(poteza(60, 60));
    await sh.shraniZdaj(1, st);
    assert.equal(puti(s).at(-1).body.pretvori, 1);
    assert.equal(s.enZapis, null);
    assert.equal(st.kosi, 1);
    assert.equal(st.osnovaTable, undefined);
    assert.ok(sh.shranjena(46));
  } finally {
    zapriShramboKosov();
  }
});

test("spor pretvorbe, strežnikove strani ni mogoče naložiti: zastarela osnova se pozabi, naslednji zapis ne naredi nove kopije", async () => {
  const s = streznik();
  s.enZapis = { poteze: [vZapis(poteza(10, 10), [-16000, -16000, 16000, 16000])], predmeti: [] };
  const spori = [];
  // nova stran nastane, strežnikove strani pa ni bilo mogoče naložiti (zvezek.js spor: stran ostane, kot je)
  const { st, sh, stanja } = urejevalnikTable(s, 47, {
    spor: async (shr, zid, x, vsebina) => {
      spori.push(vsebina);
      await shr.pozabiNaNapravi(zid, x.id);
      return true;
    },
  });
  try {
    s.razlicica++; // druga naprava je shranila celo stran
    st.poteze.push(poteza(30, 30));
    await sh.shraniZdaj(1, st);
    await cakaj(() => spori.length === 1);
    await umiri();
    st.poteze.push(poteza(60, 60));
    await sh.shraniZdaj(1, st);
    await umiri();
    assert.equal(spori.length, 1, "brez nove kopije cele table");
    assert.equal(puti(s).at(-1).body.pretvori, undefined, "brez zastarele pretvorbe");
    assert.deepEqual(stanja.at(-1), ["error", "zvezek_ni_kosi"]);
    assert.ok(s.enZapis, "tabla na strežniku ostane");
  } finally {
    zapriShramboKosov();
  }
});

test("kopije zaprte table: 413 zvezek_poln in 404 gresta v obPolno s kodo, kopije ostanejo na napravi", async () => {
  const s = streznik();
  const A = shramba(61);
  const st = stran(61);
  await A.sh.odpriTablo(1, st, { kazalo: [] });
  s.brezPovezave = true;
  st.poteze.push(poteza(10, 10));
  await A.sh.shraniZdaj(1, st);
  A.sh.zapri();
  s.brezPovezave = false;
  const klici = [];
  const B = shramba(61, { obPolno: (...a) => klici.push(a) });
  s.prisiliPut.push([413, { error: "Zvezki so polni.", code: "zvezek_poln" }]);
  await naOnline();
  assert.deepEqual(klici, [["1", null, null, "61", "zvezek_poln"]]);
  assert.equal((await B.sh.naNapravi(1, 61)).length, 1, "kopija ostane");
  s.prisiliPut.push([404, { error: "Stran ne obstaja." }]);
  await naOnline();
  assert.deepEqual(klici.at(-1), ["1", null, null, "61", "zvezek_ni_strani"]);
  s.prisiliPut.push([404, { error: "Ta stran je v košu.", code: "zvezek_stran_v_kosu" }]);
  await naOnline();
  assert.deepEqual(klici.at(-1), ["1", null, null, "61", "zvezek_stran_v_kosu"]);
  assert.equal((await B.sh.naNapravi(1, 61)).length, 1, "kopija ostane");
});
