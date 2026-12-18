// Tabla iz kosov, shramba odjemalca (public/zvezek/shramba-kosi.js, PR 4) z lažnim strežnikom kosov (GET in PUT
// …/kosi kot server/zvezek-kosi.js: različice, 409 z zastarelimi kosi, 423 neberljiv, 413 telo čez 1 MB). Brez
// IndexedDB (Node) shramba uporabi vrsto v pomnilniku (public/zvezek/shramba.js), kot test/zvezek-shramba.test.js.
import test from "node:test";
import assert from "node:assert/strict";

const poslusalci = {};
globalThis.addEventListener ||= (t, f) => ((poslusalci[t] ||= []).push(f));
globalThis.removeEventListener ||= (t, f) => (poslusalci[t] = (poslusalci[t] || []).filter((x) => x !== f));
const { ustvariShramboKosov, vPakete, PAKET_B } = await import("../public/zvezek/shramba-kosi.js");
const { posljiPredOdjavo } = await import("../public/zvezek/shramba.js");
const { zapisKosa, kljuc } = await import("../public/zvezek/kosi.js");
const { razdeliNaKose, potrebenPf, PF_KOSI } = await import("../public/zvezek/poteza.js");

const poteza = (x, y, n = 3) => ({ o: "pero", b: "modra", d: 0, pts: Array.from({ length: n }, (_, i) => [x + i * 7, y + ((i * 13) % 50), 0.5]) });
const stran = (id) => ({ id, format: "neskoncna", ob: [0, 0, 3200, 2400], razlicica: 1, poteze: [], predmeti: [] });
const nizi = (v) => (v?.poteze || []).map((p) => JSON.stringify(p.t)).sort();

// Lažen strežnik kosov (ena tabla, profil v poti se ne preverja: dve »napravi« sta dva profila na isti tabli).
// prisili: odgovori, ki imajo prednost (status, telo; 0 = ni povezave).
function streznik() {
  const s = { kosi: new Map(), razlicica: 1, neberljivi: new Set(), klici: [], prisili: [], brezPovezave: false };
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
    if (o.body.length > 1_000_000) return odgovor(413, { error: "Zahteva je prevelika." });
    const b = JSON.parse(o.body);
    assert.equal(b.pf, PF_KOSI);
    for (const x of b.kosi) for (const [kk] of x.vsebina ? razdeliNaKose(x.vsebina) : []) assert.equal(kk, kljuc(x.kx, x.ky), "poteza v svojem kosu");
    const zastareli = b.kosi.filter((x) => (s.kosi.get(kljuc(x.kx, x.ky))?.razlicica || 0) !== x.razlicica);
    if (zastareli.length) return odgovor(409, { code: "zvezek_razlicica", razlicica: s.razlicica, kosi: zastareli.map((x) => ({ kx: x.kx, ky: x.ky, razlicica: s.kosi.get(kljuc(x.kx, x.ky))?.razlicica || 0 })) });
    const neb = b.kosi.filter((x) => s.neberljivi.has(kljuc(x.kx, x.ky)));
    if (neb.length) return odgovor(423, { code: "zvezek_kos_neberljiv", kosi: neb.map(({ kx, ky }) => ({ kx, ky })) });
    s.razlicica++;
    for (const x of b.kosi) x.vsebina ? s.kosi.set(kljuc(x.kx, x.ky), { razlicica: s.razlicica, vsebina: x.vsebina }) : s.kosi.delete(kljuc(x.kx, x.ky));
    return odgovor(200, { razlicica: s.razlicica, kosi: b.kosi.map((x) => ({ kx: x.kx, ky: x.ky, razlicica: x.vsebina ? s.razlicica : 0 })) });
  };
  return s;
}
const puti = (s) => s.klici.filter((k) => k.method === "PUT");

const odprte = [];
test.after(() => odprte.forEach((x) => x.zapri()));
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

test("paketi pod 1 MB, dodani pred izbrisanimi; 413 brez code razdeli paket", async () => {
  // čisti del: vrstni red in meja
  const z = (n) => ({ niz: "x".repeat(n), vsebina: {} });
  const p = vPakete([{ k: "a", z: null }, { k: "b", z: z(500_000) }, { k: "c", z: z(500_000) }, { k: "d", z: z(10) }]);
  assert.deepEqual(p.map((x) => x.map((y) => y.k)), [["b"], ["c", "d", "a"]]);
  // pravi kosi s ~300 KB: več paketov, vsako telo pod 1 MB, izbris v zadnjem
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
  for (let i = 0; i < 4; i++) for (let j = 0; j < 7; j++) st.poteze.push(gosta(i * 1200 + 50, 50));
  await sh.shraniZdaj(1, st);
  const pp = puti(s);
  assert.ok(pp.length >= 2, `${pp.length} paketov`);
  for (const x of pp) assert.ok(x.bajti < PAKET_B + 5000 && x.bajti < 1_000_000, `${x.bajti} B`);
  assert.deepEqual(pp.at(-1).body.kosi.at(-1), { kx: 5, ky: 5, razlicica: 2, vsebina: null }, "izbris zadnji");
  assert.deepEqual([...s.kosi.keys()].sort(), ["0,0", "1,0", "2,0", "3,0"]);
  assert.ok(sh.shranjena(7));
  // 413 brez code (telo čez mejo strežnika): manjši paketi, nič izgubljeno
  for (const poteze of st.poteze.slice(0, 2)) poteze.pts.push([poteze.pts[0][0] + 1, 60, 0.5]);
  st.poteze.push(poteza(1300, 100));
  s.prisili.push([413, { error: "Zahteva je prevelika." }]);
  await sh.shraniZdaj(1, st);
  assert.equal(s.kosi.get("1,0").vsebina.poteze.length, 8);
  assert.ok(sh.shranjena(7));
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
  for (const f of poslusalci.online || []) await f();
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
  for (const f of poslusalci.online || []) await f();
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
