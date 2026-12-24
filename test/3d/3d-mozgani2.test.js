// Možgani v »Organih v 3D« (scripts/atlas/mozgani2): ena zaprta ploskev iz posnetka 7T MRI 0,1 mm (Edlow 2019, CC0), razrezana po
// srednji ploskvi. Nadomešča preverbe stare sestavljene mreže (skorja FreeSurfer + HRA + Z-Anatomy + naslikana rezina). Preverja
// iste dele in besedila, zaprtost v obeh pogledih (preveri-sive.mjs), anatomske mere na sami mreži, celo ohranjeno poloblo v
// prerezu (tudi senčni reženj, brez česarkoli na odrezani strani), pravi relief medialne skorje, folije in velikost datotek.
// Zagon: node --test test/3d/3d-mozgani2.test.js
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { ENO_TELO, nepokritiRobovi } from "../../scripts/atlas/preveri-sive.mjs";

const ORGANI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
const j = JSON.parse(fs.readFileSync(path.join(ORGANI, "mozgani.json"), "utf8"));
const DELI = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok", "mali", "deblo", "zuljevo", "forniks", "talamus", "hipotalamus", "hipofiza", "cesarika", "krizisce"];
const REZNJI = ["celni", "temenski", "senceni", "zatilni", "limbicni", "otok"];
const DATOTEKE = ["mozgani.glb", "mozgani-telefon.glb"];

// Vozlišča GLB z oglišči v milimetrih (X levo +, Y gor, Z naprej) in indeksi.
const mreze = new Map();
async function beri(datoteka) {
  if (mreze.has(datoteka)) return mreze.get(datoteka);
  const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).read(path.join(ORGANI, datoteka));
  const izh = [];
  const el = [0, 0, 0];
  for (const node of doc.getRoot().listNodes()) {
    const mesh = node.getMesh();
    if (!mesh) continue;
    const M = node.getWorldMatrix(), ex = node.getExtras();
    for (const prim of mesh.listPrimitives()) {
      const pos = prim.getAttribute("POSITION"), n = pos.getCount(), p = new Float64Array(n * 3);
      for (let i = 0; i < n; i++) {
        pos.getElement(i, el);
        for (let c = 0; c < 3; c++) p[i * 3 + c] = (M[c] * el[0] + M[4 + c] * el[1] + M[8 + c] * el[2] + M[12 + c]) * 1000;
      }
      izh.push({ ime: node.getName(), del: ex.del, tkivo: ex.tkivo, p, idx: prim.getIndices().getArray() });
    }
  }
  mreze.set(datoteka, izh);
  return izh;
}
const tocke = (deli, f = () => true) => deli.filter(f).flatMap((d) => Array.from({ length: d.p.length / 3 }, (_, i) => [d.p[i * 3], d.p[i * 3 + 1], d.p[i * 3 + 2]]));
// jedri bele snovi (mreza.py jedro): zaprti telesi v notranjosti polobel, vidni samo ob skupini »Režnji« v prerezu
const jedro = (d) => REZNJI.includes(d.del) && d.tkivo.startsWith("bela");
const leva = (d) => !d.tkivo.endsWith("-p") && d.tkivo !== "rez";
const obseg = (T, c) => { let a = Infinity, b = -Infinity; for (const t of T) { if (t[c] < a) a = t[c]; if (t[c] > b) b = t[c]; } return [a, b]; };
const razpon = (T, c) => { const [a, b] = obseg(T, c); return b - a; };
function trikotniki(d, f) { // f(težišče, normala × 2 ploščina)
  for (let i = 0; i < d.idx.length; i += 3) {
    const [a, b, c] = [0, 1, 2].map((k) => d.p.subarray(d.idx[i + k] * 3, d.idx[i + k] * 3 + 3));
    const u = [0, 1, 2].map((k) => b[k] - a[k]), v = [0, 1, 2].map((k) => c[k] - a[k]);
    f([0, 1, 2].map((k) => (a[k] + b[k] + c[k]) / 3), [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]);
  }
}

test("mozgani.json: deli z besedili, vsak ima vozlišča, telefon ima ista vozlišča kot računalnik", async () => {
  assert.deepEqual(j.deli.map((d) => d.id), DELI, "id-ji delov (povezave iz lekcij, kvizov in skupin)");
  for (const d of j.deli) {
    for (const k of ["ime", "la", "opis", "opisOs", "opisStudij"]) assert.ok(d[k]?.length > 3, `${d.id}.${k}`);
    assert.ok(d.vozlisca.length > 0, `${d.id}: brez vozlišč`);
  }
  const imena = async (f) => new Set((await beri(f)).map((d) => d.ime));
  const [r, t] = [await imena("mozgani.glb"), await imena("mozgani-telefon.glb")];
  assert.deepEqual([...r].filter((x) => !t.has(x)), [], "vozlišče računalnika manjka na telefonu");
  assert.deepEqual(j.deli.flatMap((d) => d.vozlisca).sort(), [...r].sort());
});

test("pogledi: v prerezu je skrita natanko odrezana stran (-p), v celoti samo rezna ploskev; pregled šivov pozna iste poglede", () => {
  const tk = Object.keys(j.tkiva);
  assert.deepEqual([...j.pogledi.prerez.skrijTkiva].sort(), tk.filter((t) => t.endsWith("-p")).sort());
  assert.deepEqual(j.pogledi.celota.skrijTkiva, ["rez"]);
  for (const [pogled, s] of Object.entries(ENO_TELO["mozgani.glb"])) assert.deepEqual(tk.filter((t) => !s.viden(t)).sort(), [...j.pogledi[pogled].skrijTkiva].sort(), pogled);
  assert.equal(j.prerez, undefined, "brez ravnine rezanja in brez naslikane rezine");
  for (const p of Object.values(j.pogledi)) assert.ok(!p.skrijMreze && !p.skrijDele, "noben del se v prerezu ne skrije");
});

test("eno zaprto telo: v nobenem pogledu ni odprtega roba ali luknje (računalnik in telefon)", async () => {
  for (const f of DATOTEKE) {
    const deli = await beri(f);
    const slabi = nepokritiRobovi(deli, ENO_TELO[f]).map((r, i) => [deli[i].ime, r.odprtiRobovi, r.luknje]).filter((x) => x[1] || x[2]);
    assert.deepEqual(slabi, [], f);
  }
});

test("ploskev je obrnjena navzven: v vsakem pogledu ima vsak usmerjeni rob a→b svoj par b→a, prostornina je pozitivna", async () => {
  for (const f of DATOTEKE) {
    const deli = await beri(f), id = new Map(), st = (d, i) => { const k = [0, 1, 2].map((c) => Math.round(d.p[i * 3 + c] * 1e4)).join(); if (!id.has(k)) id.set(k, id.size); return id.get(k); };
    const K = deli.map((d) => { const o = Int32Array.from({ length: d.p.length / 3 }, (_, i) => st(d, i)); return Array.from(d.idx, (i) => o[i]); });
    const V = [];
    for (const [pogled, s] of Object.entries(ENO_TELO[f])) {
      const E = new Map();
      const v = [0, 0]; // telo in jedri bele snovi v njem
      deli.forEach((d, n) => {
        if (!s.viden(d.tkivo)) return;
        for (let i = 0; i < d.idx.length; i += 3) {
          const t = [K[n][i], K[n][i + 1], K[n][i + 2]], [a, b, c] = [0, 1, 2].map((k) => d.p.subarray(d.idx[i + k] * 3, d.idx[i + k] * 3 + 3));
          v[jedro(d) ? 1 : 0] += a[0] * (b[1] * c[2] - b[2] * c[1]) + a[1] * (b[2] * c[0] - b[0] * c[2]) + a[2] * (b[0] * c[1] - b[1] * c[0]);
          if (t[0] === t[1] || t[1] === t[2] || t[0] === t[2]) continue;
          for (let k = 0; k < 3; k++) { const x = t[k] * 2 ** 26 + t[(k + 1) % 3]; E.set(x, (E.get(x) || 0) + 1); }
        }
      });
      let slabi = 0;
      for (const [x, n] of E) { const a = Math.floor(x / 2 ** 26), b = x % 2 ** 26; if ((E.get(b * 2 ** 26 + a) || 0) !== n) slabi++; }
      assert.equal(slabi, 0, `${f}, ${pogled}: ${slabi} robov brez nasprotnega para`);
      assert.ok(v[1] > 0 && v[1] < 0.8 * v[0], `${f}, ${pogled}: jedro ${(v[1] / 6e3).toFixed(0)} cm³`);
      V.push(v[0] / 6e3);
    }
    const [vecji, manjsi] = [Math.max(...V), Math.min(...V)];
    assert.ok(vecji > 900 && vecji < 1600, `${f}: prostornina celote ${vecji.toFixed(0)} cm³`);
    assert.ok(manjsi > 0.4 * vecji && manjsi < 0.6 * vecji, `${f}: polovica v prerezu ${manjsi.toFixed(0)} cm³`);
  }
});

test("jedro bele snovi: v obeh pogledih leži globoko v telesu (nikjer ob ploskvi), izbrana skupina Režnji nima votle lupine", async () => {
  for (const f of DATOTEKE) {
    const deli = await beri(f), J = tocke(deli, jedro), mreza = new Map(), k = (p) => p.map((x) => Math.floor(x / 4)).join();
    assert.ok(J.length > 300, `${f}: jedro`);
    for (const p of tocke(deli, (d) => !jedro(d))) { const q = k(p); if (!mreza.has(q)) mreza.set(q, []); mreza.get(q).push(p); }
    let naj = Infinity;
    for (const p of J) for (let a = -1; a < 2; a++) for (let b = -1; b < 2; b++) for (let c = -1; c < 2; c++) for (const q of mreza.get(k([p[0] + 4 * a, p[1] + 4 * b, p[2] + 4 * c])) || []) naj = Math.min(naj, Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]));
    assert.ok(naj > 0.4, `${f}: najmanjša razdalja do ploskve ${naj.toFixed(2)} mm`);
  }
});

test("oznake delov brez krp: na vidni ploskvi je vsak del v kosih po vsaj 100 mm² (največji kos lahko manjši)", async () => {
  for (const f of DATOTEKE) for (const stran of ["", "-p"]) {
    const deli = (await beri(f)).filter((d) => d.tkivo !== "rez" && d.tkivo.endsWith("-p") === !!stran && !jedro(d));
    for (const ime of new Set(deli.map((d) => d.del))) {
      const id = new Map(), T = [], A = [], oce = [], naj = (i) => { while (oce[i] !== i) i = oce[i] = oce[oce[i]]; return i; }, robovi = new Map();
      for (const d of deli.filter((q) => q.del === ime)) {
        const o = Array.from({ length: d.p.length / 3 }, (_, i) => { const k = [0, 1, 2].map((c) => Math.round(d.p[i * 3 + c] * 1e4)).join(); if (!id.has(k)) id.set(k, id.size); return id.get(k); });
        let i = 0;
        trikotniki(d, (_, n) => { const t = T.push([0, 1, 2].map((k) => o[d.idx[i + k]])) - 1; i += 3; oce[t] = t; A[t] = Math.hypot(...n) / 2; for (let k = 0; k < 3; k++) { const [a, b] = [T[t][k], T[t][(k + 1) % 3]].sort((x, y) => x - y), r = a * 2 ** 26 + b; if (robovi.has(r)) oce[naj(t)] = naj(robovi.get(r)); else robovi.set(r, t); } });
      }
      const S = new Map();
      T.forEach((_, t) => S.set(naj(t), (S.get(naj(t)) || 0) + A[t]));
      const kosi = [...S.values()].sort((a, b) => b - a).slice(1).filter((x) => x > 2 && x < 80); // do 2 mm²: kos, ki ga obdaja samo rob reza; 100 mm² pred pomanjšanjem na povprečno velikost
      assert.deepEqual(kosi.map((x) => +x.toFixed(1)), [], `${f}, ${ime}${stran}: krpe (mm²)`);
    }
  }
});

test("mere velikih možganov: dolžina 160–180 mm, širina 125–145 mm, polobli sta enako veliki", async () => {
  for (const f of DATOTEKE) {
    const T = tocke(await beri(f), (d) => REZNJI.includes(d.del));
    assert.ok(razpon(T, 2) > 160 && razpon(T, 2) < 180, `${f}: dolžina ${razpon(T, 2).toFixed(0)} mm`);
    assert.ok(razpon(T, 0) > 125 && razpon(T, 0) < 145, `${f}: širina ${razpon(T, 0).toFixed(0)} mm`);
    const [a, b] = obseg(T, 0);
    assert.ok(Math.abs(a + b) < 8, `${f}: polobli ${a.toFixed(0)} … ${b.toFixed(0)} mm`);
  }
});

test("prerez: ohranjena je cela leva polobla z vsemi režnji, na odrezani strani ni ničesar", async () => {
  for (const f of DATOTEKE) {
    const deli = await beri(f);
    const x = obseg(tocke(deli, (d) => leva(d) || d.tkivo === "rez"), 0);
    assert.ok(x[0] > -7, `${f}: najbolj desna točka ${x[0].toFixed(1)} mm (srednja ploskev sledi medpolobelni razpoki)`);
    assert.ok(x[1] > 60, `${f}: bočna ploskev ${x[1].toFixed(1)} mm`);
    // senčni reženj: konica spredaj, spodnja in medialna ploskev (stara ocena: v prerezu ga ni bilo ali je bil samo naslikan)
    const S = tocke(deli, (d) => leva(d) && d.del === "senceni");
    assert.ok(razpon(S, 2) > 75, `${f}: senčni reženj ${razpon(S, 2).toFixed(0)} mm spredaj–zadaj`);
    assert.ok(obseg(S, 0)[0] < 25 && obseg(S, 0)[1] > 55, `${f}: senčni reženj od ${obseg(S, 0)[0].toFixed(0)} do ${obseg(S, 0)[1].toFixed(0)} mm od sredine`);
    for (const id of DELI) assert.ok(deli.some((d) => leva(d) && d.del === id), `${f}: ${id} v prerezu`);
  }
});

test("rezna ploskev: ravna v komisurah, deblu in črvu, obrnjena k gledalcu, z vsemi srednjimi strukturami", async () => {
  const deli = await beri("mozgani.glb");
  const rez = deli.filter((d) => d.tkivo === "rez");
  for (const id of ["zuljevo", "forniks", "talamus", "hipotalamus", "hipofiza", "cesarika", "deblo", "mali"]) assert.ok(rez.some((d) => d.del === id), `${id} ni prerezan`);
  const P = {};
  for (const d of rez) {
    P[d.del] = 0;
    let stran = 0;
    trikotniki(d, (c, n) => {
      P[d.del] += Math.hypot(...n) / 2;
      assert.ok(n[0] < 0, `${d.ime}: trikotnik obrnjen stran`);
      if (Math.abs(c[0]) > 1.2) stran += Math.hypot(...n) / 2;
      if (["deblo", "talamus"].includes(d.del)) assert.ok(Math.abs(c[0]) < 1.2, `${d.ime}: x = ${c[0].toFixed(2)} mm`);
    });
    // črv: na zadnjem robu preide ploskev v medpolobelno razpoko
    if (d.del === "mali") assert.ok(stran < 0.03 * P.mali, `črv: ${stran.toFixed(0)} mm² reza izven sredine`);
  }
  // površine na sredinskem prerezu (mm²): vsak del posebej (prej sta bila hipofiza »hipotalamus« in češerika »talamus«)
  assert.ok(P.zuljevo > 400 && P.zuljevo < 900, `žuljevo telo ${P.zuljevo.toFixed(0)} mm² (odrasli ≈ 600 mm²)`);
  assert.ok(P.forniks > 200 && P.forniks < 700, `forniks s prozornim pretinom ${P.forniks.toFixed(0)} mm²`);
  assert.ok(P.hipofiza > 35 && P.hipofiza < 110, `hipofiza s pecljem ${P.hipofiza.toFixed(0)} mm²`);
  assert.ok(P.cesarika > 12 && P.cesarika < 45, `češerika ${P.cesarika.toFixed(0)} mm²`);
  assert.ok(P.mali > 700 && P.mali < 1500, `črv ${P.mali.toFixed(0)} mm²`);
  const cc = rez.filter((d) => d.del === "zuljevo"), dol = razpon(tocke(cc), 2);
  assert.ok(dol > 60 && dol < 82, `žuljevo telo ${dol.toFixed(0)} mm (odrasli ≈ 70 mm)`);
});

test("deblo: most je na prerezu vsaj za četrtino debelejši od podaljšane hrbtenjače, hrbtenjača se konča 11 × 8 mm", async () => {
  const deli = await beri("mozgani.glb");
  const R = tocke(deli, (d) => d.tkivo === "rez" && d.del === "deblo");
  // debelina spredaj–zadaj po višini (pas 2 mm)
  const deb = (y) => razpon(R.filter((p) => Math.abs(p[1] - y) < 1.2), 2);
  const [dno] = obseg(R, 1);
  let most = 0;
  for (let y = dno + 25; y < dno + 60; y += 2) { const w = deb(y); if (Number.isFinite(w)) most = Math.max(most, w); }
  const podaljsana = deb(dno + 24), konec = deb(dno + 3);
  assert.ok(most > 1.25 * podaljsana, `most ${most.toFixed(1)} mm, podaljšana hrbtenjača ${podaljsana.toFixed(1)} mm`);
  assert.ok(konec > 7 && konec < 10.5, `hrbtenjača ${konec.toFixed(1)} mm spredaj–zadaj`);
  const H = tocke(deli, (d) => d.del === "deblo" && d.tkivo !== "rez").filter((p) => p[1] < dno + 4);
  assert.ok(razpon(H, 0) > 9.5 && razpon(H, 0) < 13.5, `hrbtenjača ${razpon(H, 0).toFixed(1)} mm široka`);
});

test("medialna ploskev je prava ploskev: brazde ob sredini so globoke vsaj 4 mm (ne naslikane na ravnino)", async () => {
  const deli = await beri("mozgani.glb");
  // ploščina ploskve skorje v pasu 0–8 mm od sredine, razdeljena po globini: naslikana ravnina bi bila vsa v prvem milimetru
  let plitvo = 0, globoko = 0;
  for (const d of deli.filter((q) => leva(q) && !jedro(q) && ["celni", "temenski", "zatilni", "limbicni"].includes(q.del))) {
    trikotniki(d, (c, n) => { const a = Math.hypot(...n) / 2; if (c[0] > -7 && c[0] < 4) plitvo += a; else if (c[0] >= 4 && c[0] < 10) globoko += a; });
  }
  assert.ok(globoko > 0.35 * plitvo, `stene brazd ${(globoko / 100).toFixed(0)} cm², ploskev ob sredini ${(plitvo / 100).toFixed(0)} cm²`);
});

test("mali možgani: prečni lističi so pravi relief, ne le slika (računalnik in telefon)", async () => {
  // povprečni odklon normal od povprečja v kocki 6 mm: gladka polobla brez lističev ≈ 15–18°
  const nemir = (deli) => {
    const K = new Map();
    for (const d of deli) trikotniki(d, (c, n) => { const k = c.map((x) => Math.floor(x / 6)).join(); if (!K.has(k)) K.set(k, []); K.get(k).push(n); });
    let v = 0, w = 0;
    for (const N of K.values()) {
      const s = N.reduce((a, n) => a.map((x, i) => x + n[i]), [0, 0, 0]), l = Math.hypot(...s) || 1;
      for (const n of N) { const a = Math.hypot(...n); if (!a) continue; v += a * Math.acos(Math.max(-1, Math.min(1, (n[0] * s[0] + n[1] * s[1] + n[2] * s[2]) / (a * l)))); w += a; }
    }
    return (v / w) * (180 / Math.PI);
  };
  for (const [f, meja] of [["mozgani.glb", 25], ["mozgani-telefon.glb", 25]]) {
    const o = nemir((await beri(f)).filter((d) => d.del === "mali" && d.tkivo !== "rez"));
    assert.ok(o > meja, `${f}: ${o.toFixed(1)}°`);
  }
});

test("režnji: čelni spredaj, zatilni zadaj, temenski zgoraj, senčni ob strani spodaj; otok globoko v stranski brazdi", async () => {
  const deli = await beri("mozgani.glb");
  const t = Object.fromEntries(REZNJI.map((id) => { const T = tocke(deli, (d) => leva(d) && d.del === id); return [id, [0, 1, 2].map((c) => T.reduce((s, p) => s + p[c], 0) / T.length)]; }));
  assert.ok(t.celni[2] > t.temenski[2] + 40 && t.temenski[2] > t.zatilni[2] + 10, "spredaj–zadaj");
  assert.ok(t.temenski[1] > t.senceni[1] + 30, "temenski nad senčnim");
  assert.ok(t.senceni[0] > 35 && t.limbicni[0] < 15, "senčni ob strani, limbični ob sredini");
  const bok = obseg(tocke(deli, (d) => leva(d) && d.del === "senceni"), 0)[1];
  assert.ok(t.otok[0] > 25 && t.otok[0] < bok - 15, `otok ${t.otok[0].toFixed(0)} mm od sredine, bok ${bok.toFixed(0)} mm`);
});

test("lekcije, mere in besedila: hipofiza ni del hipotalamusa, velikost se ujema z modelom", async () => {
  const d = Object.fromEntries(j.deli.map((x) => [x.id, x]));
  assert.match(d.hipofiza.opisOs, /[Gg]lavna žleza.*hipotalamus/);
  assert.ok(!d.zuljevo.vozlisca.some((v) => /forniks/.test(v)));
  const [dol, sir, vis] = j.mere.find((x) => x.ime === "Veliki možgani").vrednost.match(/\d+/g).map(Number);
  const T = tocke(await beri("mozgani.glb"), (x) => REZNJI.includes(x.del));
  for (const [c, cm] of [[2, dol], [0, sir], [1, vis]]) assert.ok(Math.abs(razpon(T, c) / 10 - cm) < 1, `mera ${cm} cm, model ${(razpon(T, c) / 10).toFixed(1)} cm`);
  const lek = fs.readFileSync(path.join(ORGANI, "..", "..", "..", "..", "content", "lessons", "BIO-SS-3", "zivcevje-in-vedenje.md"), "utf8");
  assert.ok(!lek.includes("Opazi temnejšo skorjo ob površini"), "prerez teče po medpolobelni razpoki");
});

// Presek kosov z ravnino (os c, vrednost v, mm): usmerjene daljice v drugih dveh oseh. Ploščina po usmerjenih daljicah je
// neodvisna od vrstnega reda; razmerje do izbočene ovojnice pove, ali je obris gladko okrogel (konice in zareze ga zmanjšajo).
function presek(deli, c, v, f = () => true) {
  const [a, b] = [0, 1, 2].filter((k) => k !== c), S = [];
  for (const d of deli) for (let i = 0; i < d.idx.length; i += 3) {
    const T = [0, 1, 2].map((k) => Array.from(d.p.subarray(d.idx[i + k] * 3, d.idx[i + k] * 3 + 3))), R = [];
    for (let k = 0; k < 3; k++) {
      const P = T[k], Q = T[(k + 1) % 3];
      if (P[c] < v === Q[c] < v) continue;
      const t = (v - P[c]) / (Q[c] - P[c]), X = [P[a] + t * (Q[a] - P[a]), P[b] + t * (Q[b] - P[b])];
      if (P[c] < v) R[0] = X;
      else R[1] = X;
    }
    if (R[0] && R[1] && f(R[0])) S.push(R);
  }
  return S;
}
const ploscina = (S) => Math.abs(S.reduce((s, [p, q]) => s + p[0] * q[1] - p[1] * q[0], 0) / 2);
function ovojnica(S) {
  const P = S.flat().sort((p, q) => p[0] - q[0] || p[1] - q[1]), kr = (o, p, q) => (p[0] - o[0]) * (q[1] - o[1]) - (p[1] - o[1]) * (q[0] - o[0]);
  const pol = (T) => T.reduce((H, p) => { while (H.length > 1 && kr(H.at(-2), H.at(-1), p) <= 0) H.pop(); H.push(p); return H; }, []);
  const H = [...pol(P).slice(0, -1), ...pol([...P].reverse()).slice(0, -1)];
  return Math.abs(H.reduce((s, p, i) => { const q = H[(i + 1) % H.length]; return s + p[0] * q[1] - p[1] * q[0]; }, 0) / 2);
}
const sirina = (S, k) => razpon(S.flat().map((p) => [p[0], p[1], 0]), k);
const zunaj = (deli, id) => deli.filter((d) => d.del === id && d.tkivo !== "rez");
// Robovi kosov brez para (obod dela), zvarjeni po legi: [začetek, konec].
function obod(deli) {
  const id = new Map(), P = [], E = new Map();
  for (const d of deli) {
    const o = Array.from({ length: d.p.length / 3 }, (_, i) => { const p = Array.from(d.p.subarray(i * 3, i * 3 + 3)), k = p.map((x) => Math.round(x * 1e4)).join(); if (!id.has(k)) id.set(k, P.push(p) - 1); return id.get(k); });
    for (let i = 0; i < d.idx.length; i += 3) for (let k = 0; k < 3; k++) { const a = o[d.idx[i + k]], b = o[d.idx[i + ((k + 1) % 3)]]; if (a !== b) E.set(`${a},${b}`, [a, b]); }
  }
  return { P, E: [...E.values()].filter(([a, b]) => !E.has(`${b},${a}`)) };
}

test("križišče vidnih živcev: gladek križ iz okroglih vrvic, spredaj raven okrogel rez, brez konic (računalnik in telefon)", async () => {
  for (const f of DATOTEKE) {
    const K = zunaj(await beri(f), "krizisce"), T = tocke(K), [zad, spr] = obseg(T, 2);
    // živca pred križiščem: vsak presek je en sam izbočen, skoraj okrogel obris
    for (const dz of [2.5, 4, 5.5]) for (const s of [-1, 1]) {
      const S = presek(K, 2, spr - dz, (p) => p[0] * s > 0), r = ploscina(S) / ovojnica(S);
      assert.ok(r > 0.95, `${f}: presek živca ${dz} mm za rezom ni okrogel (${r.toFixed(2)})`);
      assert.ok(sirina(S, 0) > 4 && sirina(S, 0) < 6.2, `${f}: živec širok ${sirina(S, 0).toFixed(1)} mm (poševno)`);
    }
    // rez: ravna okrogla ploskev, vse točke pri koncu ležijo v eni ravnini (prej raztrgane konice)
    for (const s of [-1, 1]) {
      let A = 0;
      const N = [0, 0, 0], C = [], os = [s * 0.33, -0.62, 0.71]; // smer živca: naprej, navzdol in navzven
      for (const d of K) trikotniki(d, (c, n) => { const a = Math.hypot(...n); if (c[0] * s > 0 && c[2] > spr - 4 && n[0] * os[0] + n[1] * os[1] + n[2] * os[2] > 0.85 * a) { A += a / 2; for (let k = 0; k < 3; k++) N[k] += n[k]; C.push(c); } });
      const l = Math.hypot(...N), h = C.map((c) => (c[0] * N[0] + c[1] * N[1] + c[2] * N[2]) / l), sr = h.reduce((a, b) => a + b, 0) / h.length;
      assert.ok(A > 8 && A < 20, `${f}: prerezani konec ${A.toFixed(1)} mm²`);
      assert.ok(Math.max(...h.map((x) => Math.abs(x - sr))) < 0.75, `${f}: rez živca ni raven`);
    }
    // križišče: najožji del križa; trakta segata nazaj ob možganska kraka, en sam kos, meja z drugimi deli šele za križiščem
    let naj = Infinity;
    for (let z = spr - 14; z < spr - 7; z += 0.5) naj = Math.min(naj, sirina(presek(K, 2, z), 0));
    assert.ok(naj > 10.5 && naj < 15.5, `${f}: križišče široko ${naj.toFixed(1)} mm`);
    assert.ok(spr - zad > 22, `${f}: živca s traktoma ${(spr - zad).toFixed(0)} mm spredaj–zadaj`);
    const { P, E } = obod(K);
    const pred = E.filter(([a, b]) => Math.max(P[a][2], P[b][2]) > spr - 8);
    assert.equal(pred.length, 0, `${f}: živca se spredaj dotikata možganov (rob dela ${pred.length} robov)`);
  }
});

test("hipofiza: 13 × 9 × 6 mm velika ovalna žleza na tankem peclju, brez reže po sredini", async () => {
  for (const f of DATOTEKE) {
    const H = zunaj(await beri(f), "hipofiza"), T = tocke(H), [dno] = obseg(T, 1), Z = T.filter((p) => p[1] < dno + 5);
    assert.ok(Math.abs(razpon(Z, 0) - 13) < 1 && Math.abs(razpon(Z, 2) - 9) < 1, `${f}: ${razpon(Z, 0).toFixed(1)} × ${razpon(Z, 2).toFixed(1)} mm`);
    for (const y of [1, 2, 3, 4.5]) { const S = presek(H, 1, dno + y), r = ploscina(S) / ovojnica(S); assert.ok(r > 0.96, `${f}: obris žleze ${y} mm nad dnom ${r.toFixed(2)}`); }
    const p = presek(H, 1, dno + 8.5); // pecelj
    assert.ok(sirina(p, 0) > 1.4 && sirina(p, 0) < 3 && sirina(p, 1) < 3, `${f}: pecelj ${sirina(p, 0).toFixed(1)} mm`);
  }
});

test("vohalna betiča: ovalni vrvici, dvignjeni nad vijuge čelnega režnja (ne naslikana trakova)", async () => {
  for (const f of DATOTEKE) {
    const deli = await beri(f), z0 = obseg(tocke(zunaj(deli, "krizisce")), 2)[1] + 24.5, C = zunaj(deli, "celni");
    for (const s of [-1, 1]) {
      const S = presek(C, 2, z0, (p) => p[0] * s > 1 && p[0] * s < 13 && p[1] < -20).flat(), g = (a, b) => Math.min(...S.filter((p) => p[0] * s >= a && p[0] * s <= b).map((p) => p[1]));
      const x = S.reduce((n, p) => (p[1] < n[1] ? p : n))[0] * s;
      assert.ok(x > 3.5 && x < 8, `${f}: betič ${x.toFixed(1)} mm od sredine`);
      const dvig = g(x + 3, x + 5.5) - g(x - 1, x + 1);
      assert.ok(dvig > 2.2 && dvig < 5, `${f}: betič dvignjen ${dvig.toFixed(1)} mm`);
    }
  }
});

test("tretji prekat na rezu: medtalamični stik do 1 cm z gladkim robom, obod votline brez raztrganih zob", async () => {
  for (const f of DATOTEKE) {
    const rez = (await beri(f)).filter((d) => d.tkivo === "rez"), t = rez.filter((d) => d.del === "talamus"), { P, E } = obod(t), S = E.map(([a, b]) => [P[a].slice(1), P[b].slice(1)]);
    const A = ploscina(S), L = Math.max(sirina(S, 0), sirina(S, 1));
    assert.ok(A > 25 && A < 60 && L < 10.5, `${f}: stik ${A.toFixed(0)} mm², ${L.toFixed(1)} mm`);
    assert.ok(A / ovojnica(S) > 0.95, `${f}: rob stika ${(A / ovojnica(S)).toFixed(2)}`);
    // obod reza ob prekatu in pod forniksom: zaporedna robova se nikjer ne zlomita za več kot 75°
    const o = obod(rez), naprej = new Map(o.E.map(([a, b]) => [a, b])), hip = obseg(tocke(rez.filter((d) => d.del === "hipofiza")), 1)[1], [z0, z1] = obseg(tocke(t), 2), zobje = [];
    for (const [a, b] of o.E) {
      const c = naprej.get(b), p = o.P[b];
      if (c === undefined || p[1] < hip + 14 || p[2] < z0 - 3 || p[2] > z1 + 6 || p[1] > obseg(tocke(t), 1)[1] + 10) continue;
      const u = [1, 2].map((k) => p[k] - o.P[a][k]), v = [1, 2].map((k) => o.P[c][k] - p[k]);
      if ((u[0] * v[0] + u[1] * v[1]) / (Math.hypot(...u) * Math.hypot(...v)) < Math.cos((75 * Math.PI) / 180)) zobje.push(p.map((x) => +x.toFixed(1)));
    }
    assert.deepEqual(zobje, [], `${f}: zobje na robu prekata`);
  }
});

test("dotik in masa: vsa tkiva se izbirajo po pravi mreži (naRezu), masa je v merah in podrobnostih enaka", () => {
  for (const [k, t] of Object.entries(j.tkiva)) assert.equal(t.naRezu, true, k);
  const masa = j.mere.find((m) => /kg/.test(m.vrednost)).vrednost.match(/\d,\d/g), bes = j.podrobnosti.odseki[0].besedilo.match(/(\d,\d) do (\d,\d) kilograma/);
  assert.deepEqual(masa, bes.slice(1, 3));
});

test("velikost: računalnik ≤ 6 MB, telefon ≤ 1,9 MB, trikotniki v mozgani.json; stare slike reza niso več v paketu", async () => {
  for (const [f, k, meja] of [["mozgani.glb", "racunalnik", 6291456], ["mozgani-telefon.glb", "telefon", 1992294]]) {
    const b = fs.statSync(path.join(ORGANI, f)).size;
    assert.ok(b <= meja, `${f}: ${b} B`);
    assert.equal(j.trikotniki[k], (await beri(f)).reduce((s, d) => s + d.idx.length / 3, 0), f);
  }
  for (const f of ["mozgani-rez.webp", "mozgani-rez-ucne.webp"]) assert.ok(!fs.existsSync(path.join(ORGANI, f)), f);
});
