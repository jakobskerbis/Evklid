// Mikroskop (docs/vsebina/mikroskop.md): optika, seznam preparatov, barvanja, preslikava 3D sveta → preparat in prevodi.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { createRequire } from "node:module";
import {
  OBJEKTIVI, MIN_M, MAX_M, TEM_MAX, TEM_LOCLJIVOST, svetlostSnopa, svetlost, SVETLOBNI_MAX, vidnoPolje, locljivost, globinskaOstrina, zamegljenost, raven, utezModela, merilce,
  oznakaDolzine, oznakaPovecave, SEM_MAX, SEM_LOCLJIVOST, globinskaOstrinaSem,
} from "../../public/mikroskop/optika.js";
import { BARVANJA, matrikaBarvil } from "../../public/mikroskop/barvila.js";
import { PREPARATI, SKUPINE, ZACETNI, naloziPreparat } from "../../public/mikroskop/preparati/index.js";
import { preparatAtlasa, preparatModela, pogledDela, MODELI_Z_MIKROSKOPOM, tkivoVImenu } from "../../public/mikroskop/mapa.js";
import { fragmentPreparata } from "../../public/mikroskop/glsl.js";
import { povecava, izracunajPogled, ZACETNO, najblizjaMolekula, fino } from "../../public/mikroskop/pogled.js";
import sl from "../../public/i18n/sl.js";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const D3 = path.join(ROOT, "public", "3d");
const json = (p) => JSON.parse(fs.readFileSync(path.join(ROOT, p), "utf8"));
const IDS = new Set(PREPARATI.map((p) => p.id));

test("mikroskop: povečava od 40× do 100 000 000×, svetlobni do 1000×", () => {
  assert.equal(MIN_M, 40);
  assert.equal(MAX_M, 100_000_000);
  assert.equal(SVETLOBNI_MAX, 1000);
  assert.deepEqual(OBJEKTIVI.map((o) => o.m), [4, 10, 40, 100]);
  assert.equal(OBJEKTIVI.filter((o) => o.olje).length, 1);
  assert.equal(povecava({ ...ZACETNO, nacin: "svetloba", objektiv: 3 }), 1000);
  assert.equal(oznakaPovecave(5e7), "50 000 000×");
  assert.equal(oznakaPovecave(MAX_M), "100 000 000×");
  assert.ok(vidnoPolje(MAX_M, "tem") > 0.0015 && vidnoPolje(MAX_M, "tem") < 0.002); // 1,6 nm: nekaj atomov čez polje
});

test("mikroskop: TEM brez barv le do uporabne povečave (~20 ločljivih točk čez vidno polje)", () => {
  assert.equal(TEM_MAX, 5_000_000);
  assert.ok(TEM_MAX < MAX_M && TEM_MAX > SEM_MAX);
  const tocke = vidnoPolje(TEM_MAX, "tem") / TEM_LOCLJIVOST;
  assert.ok(Math.abs(vidnoPolje(TEM_MAX, "tem") - 0.032) < 1e-12);
  assert.ok(tocke >= 20 && tocke < 25, `${tocke} točk`);
  assert.ok(vidnoPolje(MAX_M, "tem") / TEM_LOCLJIVOST < 3); // pri 100 000 000× le še ena točka: prazna povečava
  assert.equal(utezModela(TEM_MAX), 1); // model molekul je pri meji že poln
  assert.equal(oznakaPovecave(TEM_MAX), "5 000 000×");
  const ui = fs.readFileSync(path.join(ROOT, "public", "mikroskop", "mikroskop.js"), "utf8");
  assert.match(ui, /temMax = \(\) => \(s\.barve \? MAX_M : TEM_MAX\)/);
  assert.ok(sl["mk.temLimit"]);
});

test("mikroskop: snop 0 % je črn, šibek snop temen, privzeti in samodejni kot prej", () => {
  assert.equal(svetlostSnopa(0), 0);
  for (const e of [0.3, 0.365, 0.5, 0.7, 0.9, 1]) assert.ok(Math.abs(svetlostSnopa(e) - (0.9 + 0.5 * e)) < 1e-12, `${e}`);
  assert.ok(svetlostSnopa(0.05) < 0.2 && svetlostSnopa(0.1) < 0.35);
  for (let e = 0; e < 1; e += 0.01) assert.ok(svetlostSnopa(e + 0.01) > svetlostSnopa(e));
  const prep = { id: "kri", barvanje: "he" };
  const v = (nacin, zarnica) => izracunajPogled(null, prep, { ...ZACETNO, nacin, m: 20000, zarnica }, 256, { hitro: true }).v;
  for (const nacin of ["tem", "sem"]) {
    assert.equal(v(nacin, 0).svetlost, 0, nacin);
    assert.ok(Math.abs(v(nacin, ZACETNO.zarnica).svetlost - 1.25) < 1e-12, nacin);
  }
  assert.ok(v("sem", 0.1).sum > v("sem", 0.7).sum); // SEM: manj elektronov, več šuma
  // lučka svetlobnega mikroskopa: ista vrednost, 0 je temno, samodejna lučka (mikroskop.js) da svetlo podlago
  assert.equal(v("svetloba", 0).svetlost, 0);
  const obj = OBJEKTIVI[ZACETNO.objektiv];
  const auto = Math.max(0.05, Math.min(1, 0.95 / svetlost(obj, 1, ZACETNO.zaslonka, false)));
  assert.ok(Math.abs(v("svetloba", auto).svetlost - 0.95) < 1e-9);
});

test("mikroskop: optika se ujema z učbeniškimi vrednostmi", () => {
  // vidno polje: 18 mm številka polja / 10× objektiv = 1,8 mm; TEM 160 mm zaslon pri 5000× = 32 µm
  assert.equal(vidnoPolje(100), 1800);
  assert.equal(vidnoPolje(5000, "tem"), 32);
  // Rayleigh pri 100×/1,25 z oljem in polno odprto zaslonko ≈ 0,27 µm, brez olja slabše in bolj zamegljeno
  const sto = OBJEKTIVI[3];
  const d = locljivost(sto, 1, true);
  assert.ok(d > 0.2 && d < 0.3, `ločljivost ${d}`);
  assert.ok(locljivost(sto, 1, false) > d);
  assert.ok(zamegljenost(sto, { olje: false }) > 3 * zamegljenost(sto, { olje: true }));
  // globinska ostrina pada z NA; razostritev poveča zamegljenost
  assert.ok(globinskaOstrina(OBJEKTIVI[0]) > globinskaOstrina(OBJEKTIVI[2]));
  assert.ok(zamegljenost(OBJEKTIVI[2], { dz: 10 }) > zamegljenost(OBJEKTIVI[2], { dz: 0 }) * 3);
  // objektivi so skoraj parfokalni: pri menjavi ostane slika uporabna (odmik največ ~1 µm)
  for (const o of OBJEKTIVI) assert.ok(Math.abs(o.parfokal) <= 1, `${o.m}× parfokal ${o.parfokal}`);
});

test("mikroskop: ravni TEM od celic do atomov, model molekul šele nad ~800 000×", () => {
  assert.equal(raven(5000, "tem"), "celice");
  assert.equal(raven(50_000, "tem"), "organeli");
  assert.equal(raven(300_000, "tem"), "membrane");
  assert.equal(raven(2_000_000, "tem"), "molekule");
  assert.equal(raven(50_000_000, "tem"), "atomi");
  assert.equal(utezModela(100_000), 0);
  assert.equal(utezModela(50_000_000), 1);
  assert.deepEqual(merilce(37), [20, "20 µm"]);
  assert.equal(oznakaDolzine(0.0002), "2 Å");
});

test("mikroskop: SEM (j, 13. 11. 2026) – vidno polje, globinska ostrina, ravni in uniforme", () => {
  // slika 127 mm pri 1000× = 127 µm; ločljivost ~3 nm; do 300 000×
  assert.equal(vidnoPolje(1000, "sem"), 127);
  assert.equal(SEM_MAX, 300_000);
  assert.ok(SEM_LOCLJIVOST >= 0.001 && SEM_LOCLJIVOST <= 0.01);
  // globinska ostrina SEM je pri isti povečavi desetkrat do stokrat večja kot pri svetlobnem mikroskopu (Goldstein 2018)
  assert.equal(globinskaOstrinaSem(1000), 40);
  assert.ok(globinskaOstrinaSem(400) > 30 * globinskaOstrina(OBJEKTIVI[2]));
  assert.equal(raven(100, "sem"), "tkivo");
  assert.equal(raven(1000, "sem"), "celice");
  assert.equal(raven(10_000, "sem"), "povrsina"); // SEM ne vidi jeder
  assert.equal(raven(300_000, "sem"), "povrsina");
  assert.equal(povecava({ ...ZACETNO, nacin: "sem", m: 2500 }), 2500);
  const { v } = izracunajPogled(null, { barvanje: "he" }, { ...ZACETNO, nacin: "sem", m: 2500 }, 800);
  assert.equal(v.nacin, 3);
  assert.equal(v.elektroni, true);
  assert.equal(v.krog, false);
});

test("mikroskop: vsak preparat obstaja, ima opis, barvanje in GLSL s funkcijo tkivo", async () => {
  assert.ok(PREPARATI.length >= 45);
  assert.ok(IDS.has(ZACETNI));
  assert.equal(IDS.size, PREPARATI.length, "podvojen id");
  const skupine = new Set(SKUPINE.map(([k]) => k));
  for (const e of PREPARATI) {
    assert.ok(skupine.has(e.skupina), `${e.id}: skupina ${e.skupina}`);
    const p = await naloziPreparat(e.id);
    assert.ok(p, `${e.id}: ni izvoza ${e.izvoz} v ${e.datoteka}.js`);
    assert.equal(p.id, e.id);
    assert.ok(p.ime && p.opis && p.opis.length > 60, `${e.id}: opis`);
    assert.ok(BARVANJA[p.barvanje], `${e.id}: barvanje ${p.barvanje}`);
    assert.equal(matrikaBarvil(p.barvanje).length, 9);
    assert.match(p.glsl, /T\s+tkivo\s*\(\s*vec2\s+p\s*,\s*float\s+px\s*\)/, `${e.id}: tkivo()`);
    // oklepaji v senčilniku (tudi v ločenem programu SEM) so uravnoteženi (napaka prevajanja bi sicer počakala na brskalnik)
    for (const frag of [fragmentPreparata(p.glsl), fragmentPreparata(p.glsl, { sem: true })]) {
      assert.match(frag, /^#version 300 es/);
      for (const [a, b] of [["{", "}"], ["(", ")"]]) assert.equal(frag.split(a).length, frag.split(b).length, `${e.id}: ${a}${b}`);
    }
  }
});

test("mikroskop: vsaka struktura atlasa telesa ima preparat", () => {
  const atlas = json("public/3d/atlas-strukture.json");
  const zenski = json("public/3d/atlas-zenski.json").strukture || [];
  const brez = [];
  for (const r of [...atlas, ...zenski]) {
    const p = preparatAtlasa(r);
    if (!p) brez.push(`${r.ime} (${r.material})`);
    else assert.ok(IDS.has(p), `${r.ime} → ${p} ne obstaja`);
  }
  assert.deepEqual([...new Set(brez)].slice(0, 20), []);
  // nekaj značilnih primerov
  assert.equal(preparatAtlasa({ ime: "Femur", material: "Bone-1" }), "kost");
  assert.equal(preparatAtlasa({ ime: "Left ventricle of heart", material: "Organ" }), "srcna-misica");
  assert.equal(preparatAtlasa({ ime: "Cerebellum", material: "Brain" }), "mali-mozgani");
  assert.equal(preparatAtlasa({ ime: "Biceps brachii", material: "Flexion" }), "skeletna-misica");
  // tkivo v imenu ima prednost pred organom v imenu
  assert.equal(preparatAtlasa({ ime: "Left renal artery", material: "Artery" }), "arterija");
  assert.equal(preparatAtlasa({ ime: "Lacrimal bone", material: "Bone-6" }), "kost");
  assert.equal(preparatAtlasa({ ime: "Thyroid cartilage", material: "Cartilage" }), "hrustanec");
  assert.equal(preparatAtlasa({ ime: "Uvula of vermis", material: "Cerebellum" }), "mali-mozgani");
});

// mapa.js je statični uvoz strani /3d: brez pogleda nazaj ((?<!round )ligaments?), ki ga Safari pred 16.4 ne pozna.
// Nova funkcija mora ujemati natanko tako kot stari izraz (Node pogled nazaj pozna, zato ga tu lahko primerjamo).
test("mikroskop: tkivo v imenu brez pogleda nazaj ujema enako kot prej (round ligament ni vez)", () => {
  const STARI = new RegExp("\\b(arter(y|ies)|veins?|bones?|cartilages?|muscles?|(?<!round )ligaments?|nerves?|fascia)\\b", "i");
  const imena = [...json("public/3d/atlas-strukture.json"), ...(json("public/3d/atlas-zenski.json").strukture || [])].map((r) => String(r.ime || ""));
  const primeri = ["Round ligament of uterus", "round ligaments", "ROUND LIGAMENT", "Patellar ligament", "Ligament", "ligaments of liver", "Round ligament of liver and falciform ligament", "around ligament", "round  ligament", "roundligament", "Xround ligament", "round ligamentous", "musclesround ligament", "round ligament bone", "Ligamentum teres", "nerve", "Fascia lata", "arteries", "artery"];
  let razlik = 0;
  for (const s of [...imena, ...primeri]) {
    if (STARI.test(s) !== tkivoVImenu(s)) razlik++, assert.fail(`${s}: prej ${STARI.test(s)}, zdaj ${tkivoVImenu(s)}`);
  }
  assert.equal(razlik, 0);
  assert.equal(tkivoVImenu("Round ligament of uterus"), false);
  assert.equal(tkivoVImenu("Patellar ligament"), true);
  assert.equal(preparatAtlasa({ ime: "Round ligament of uterus", material: "Ligament" }), "gladka-misica");
  assert.equal(preparatAtlasa({ ime: "Patellar ligament", material: "Ligament" }), "kita");
});

test("mikroskop: vsak model celice in organa ter vsak del iz preslikave obstaja", async () => {
  const modeli = [];
  for (const d of ["celice", "organi", "procesi"]) {
    const mod = await import(pathToFileURL(path.join(D3, "modeli", d, "index.js")).href);
    modeli.push(...mod.default.map((m) => m.id));
  }
  const vsi = new Set(modeli);
  for (const id of MODELI_Z_MIKROSKOPOM) {
    assert.ok(vsi.has(id), `model ${id} ne obstaja`);
    assert.ok(IDS.has(preparatModela(id)), `${id} → ${preparatModela(id)}`);
  }
  // vsaka celica in vsak organ ima mikroskop
  for (const id of modeli.filter((m) => /^(celica|organ)-/.test(m))) assert.ok(preparatModela(id), `${id} nima preparata`);
  // deli organov iz GLB
  for (const organ of ["jetra", "ledvica", "mozgani", "oko", "pljuca", "srce"]) {
    const deli = new Set(json(`public/3d/modeli/organi-3d/${organ}.json`).deli.map((d) => d.id));
    for (const del of deli) assert.ok(IDS.has(preparatModela(`organ-${organ}`, del)), `${organ}/${del}`);
  }
  assert.equal(preparatModela("organ-srce", "aorta"), "arterija");
  assert.equal(preparatModela("organ-srce", "levi-prekat"), "srcna-misica");
  assert.equal(preparatModela("ne-obstaja"), null);
});

// j, 13. 11. 2026: »Gumb poglej pod mikroskopom pokaže za jedrce in osrednjo vakuolo isto stvar … Naj bo prilagojeno
// vsakemu posameznemu organelu«
test("mikroskop: vsak del celice odpre svoj pogled (preparat, povečava, snov pod kazalcem)", () => {
  const pogled = (m, d) => pogledDela(m, d);
  const r = (d) => pogled("celica-rastlinska", d);
  assert.deepEqual(r("jedrce"), { p: "cebula", m: 6000, snov: [28] });
  assert.deepEqual(r("vakuola"), { p: "cebula", m: 400, snov: [12] });
  assert.equal(r("kloroplast").p, "list");
  assert.notDeepEqual(r("jedrce"), r("vakuola"));
  assert.equal(pogled("celica-zivalska", "mitohondrij").snov[0], 20);
  assert.equal(pogled("celica-zivalska", "golgi").snov[0], 29);
  assert.equal(pogled("celica-eritrocit", "hemoglobin").p, "kri");
  assert.equal(pogled("virus-hiv", "rnk").snov[0], 31);
  // gladki ER je svoj organel (j, 13. 11. 2026: gumb je odprl zrnati ER ustne sluznice): v živalski celici jetra
  assert.deepEqual(pogled("celica-zivalska", "gladki-er"), { p: "jetra", m: 30000, snov: [32] });
  assert.equal(pogled("celica-zivalska", "zrnati-er").snov[0], 21);
  assert.equal(pogled("celica-epitelna", "gladki-er").p, "tanko-crevo"); // enterocit ima svoj gladki ER
  assert.equal(pogled("celica-gladka-misicna", "sarkoplazemski-retikulum").snov[0], 32);
  // T-cevke so uvihana membrana, zrnca levkocitov se vidijo v razmazu krvi, Schwannove celice so v živcu
  assert.equal(pogled("celica-srcna-misicna", "t-cevke").snov[0], 24);
  // vnaprej najdena točka T-cevke velja le za T-cevke (oznaka tocka), ne za sarkolemo ali druge membrane
  assert.equal(pogled("celica-srcna-misicna", "t-cevke").tocka, "cevke");
  assert.equal(pogled("celica-srcna-misicna", "sarkolema").tocka, undefined);
  assert.equal(pogled("celica-skeletno-misicno-vlakno", "sarkolema").tocka, undefined);
  assert.equal(pogled("celica-levkociti", "zrnca").p, "kri");
  assert.equal(pogled("celica-nevron", "schwannova-celica").p, "zivec");
  // progasta mišica: SR in T-cevke (triade) sta narisana v skeletni in srčni mišici, gosti cevasti sistem trombocita v krvi
  for (const [m, p] of [["celica-skeletno-misicno-vlakno", "skeletna-misica"], ["celica-srcna-misicna", "srcna-misica"]]) {
    assert.deepEqual(pogled(m, "sarkoplazemski-retikulum"), { p, m: 30000, snov: [32] }, m);
  }
  assert.equal(pogled("celica-skeletno-misicno-vlakno", "t-cevke").p, "skeletna-misica");
  assert.equal(pogled("celica-skeletno-misicno-vlakno", "sarkolema").snov[0], 24);
  const gcs = pogled("celica-trombocit", "gost-cevast-sistem");
  assert.equal(gcs.p, "kri");
  assert.equal(gcs.snov[0], 32);
  // vsak pogled ima obstoječ preparat in povečavo v obsegu mikroskopa; tudi deli brez posebne snovi dobijo pogled
  for (const m of MODELI_Z_MIKROSKOPOM.filter((x) => /^(celica|virus)/.test(x))) {
    for (const d of ["jedro", "jedrce", "mitohondrij", "membrana", "citoplazma", "ribosomi", "neznan-del"]) {
      const v = pogled(m, d);
      assert.ok(IDS.has(v.p), `${m}/${d} → ${v.p}`);
      assert.ok(v.m >= 40 && v.m <= MAX_M && v.snov?.length, `${m}/${d}: ${JSON.stringify(v)}`);
    }
  }
  // deli organov iz GLB ostanejo pri svojem preparatu
  assert.deepEqual(pogled("organ-srce", "aorta"), { p: "arterija" });
});

// Pregled PR #643: rastline, bakterije, kvasovke in praživali nikoli ne skočijo v človeško tkivo, deli organov ostanejo
// pri organu; preverjeno na vseh pravih delih 3D celic in procesov (public/3d/modeli/celice in procesi).
test("mikroskop: pogled dela ostane v isti skupini živih bitij", () => {
  const RASTLINSKI = new Set(["cebula", "list", "reza", "koren", "steblo"]);
  const MIKROBNI = new Set(["bakterije", "kvasovke", "kapljica"]);
  let preverjenih = 0;
  for (const mapa of ["celice", "procesi"]) {
    const indeks = fs.readFileSync(`public/3d/modeli/${mapa}/index.js`, "utf8");
    for (const [, id, pot] of indeks.matchAll(/id: "([a-z0-9-]+)", pot: "\.\/([a-z0-9-]+\.js)"/g)) {
      const osnova = pogledDela(id)?.p;
      if (!osnova) continue;
      const vir = fs.readFileSync(`public/3d/modeli/${mapa}/${pot}`, "utf8");
      const vzorec = mapa === "celice" ? /del\("([a-z0-9-]+)"/g : /\bid: "([a-z0-9-]+)"/g; // procesi: deli kot { id: "…" }
      for (const [, del] of vir.matchAll(vzorec)) {
        if (del === id) continue;
        const v = pogledDela(id, del);
        assert.ok(IDS.has(v.p) && v.m >= 40 && v.m <= MAX_M, `${id}/${del}: ${JSON.stringify(v)}`);
        if (RASTLINSKI.has(osnova)) assert.ok(RASTLINSKI.has(v.p), `${id}/${del} → ${v.p}`);
        if (MIKROBNI.has(osnova)) assert.equal(v.p, osnova, `${id}/${del} → ${v.p}`);
        preverjenih++;
      }
    }
  }
  assert.ok(preverjenih > 300, `preverjenih ${preverjenih}`);
  assert.deepEqual(pogledDela("organ-mesicki", "mesicki"), { p: "pljuca" });
  assert.deepEqual(pogledDela("celica-bakterijska", "membrana").p, "bakterije");
  assert.deepEqual(pogledDela("mitoza", "kromosomi"), { p: "koren", m: 1000, snov: [27] });
  assert.equal(pogledDela("celica-nevron", "nisslova-telesca").p, "skorja");
  assert.equal(pogledDela("celica-skeletno-misicno-vlakno", "z-linija").snov[0], 7);
});

test("mikroskop: prevodi gumbov v vseh jezikih in vstop iz lekcij", () => {
  const kljuci = ["mk.title", "mk.open", "mk.start", "mk.hub", "mk.sem", "mk.surface", "mk.semResolution", "mk.level.povrsina", "mk.truth.sem"];
  for (const k of kljuci) assert.ok(sl[k], `sl ${k}`);
  const dir = path.join(ROOT, "public", "i18n", "ui");
  for (const f of fs.readdirSync(dir).filter((f) => f.endsWith(".json"))) {
    const d = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
    for (const k of kljuci) assert.ok(d[k], `${f}: ${k}`);
  }
  // gumba − in + ob drsniku povečave (j, 13. 11. 2026), z oznakama za bralnike zaslona
  const ui = fs.readFileSync(path.join(ROOT, "public", "mikroskop", "mikroskop.js"), "utf8");
  assert.match(ui, /gumbPov\("zoom-out", "a3\.zoomOut", 0\.5\)/);
  assert.match(ui, /gumbPov\("zoom-in", "a3\.zoomIn", 2\)/);
  assert.ok(sl["a3.zoomIn"] && sl["a3.zoomOut"]);
  // trije načini: svetloba (objektivi), SEM in TEM
  assert.match(ui, /mk-obj mk-sem/);
  assert.match(sl["mk.electron"], /TEM/);
  assert.match(sl["mk.sem"], /SEM/);
  const katalog = fs.readFileSync(path.join(ROOT, "public", "sim", "katalog.js"), "utf8");
  assert.ok((katalog.match(/\["mikroskop",/g) || []).length >= 4);
  const index = fs.readFileSync(path.join(ROOT, "public", "sim", "index.js"), "utf8");
  assert.match(index, /mikroskop: \["\.\.\/mikroskop\/mikroskop\.js", "simMikroskop"\]/);
});

// Molekule (j, 13. 11. 2026): vsak preparat pokaže molekule, ki jih v njem najpogosteje najdemo, z imeni in vlogami.
test("mikroskop: prizori molekul, membrane in značilna mesta se ujemajo s katalogom in shaderjem", async () => {
  const { MOL, PRIZORI, MEMBRANE, ZNACILNO, ZNACILNA_TOCKA, S, prizor, uniformeMolekul, elementiMolekule } = await import("../../public/mikroskop/molekule-vrste.js");
  const { MOLEKULE } = await import("../../public/mikroskop/molekule.js");
  for (const [ime, [koda, ...mol]] of Object.entries(PRIZORI)) {
    assert.ok(mol.length <= 6, `${ime}: največ 6 rež`);
    for (const id of mol) if (id) assert.ok(MOL[id], `${ime}: ${id}`);
    assert.match(MOLEKULE, new RegExp(`#define P_[A-Z0-9_]+ ${koda}\\b`), `${ime}: koda ${koda} v shaderju`);
  }
  for (const [ime, [, ...mol]] of Object.entries(MEMBRANE)) for (const id of mol) assert.ok(MOL[id], `${ime}: ${id}`);
  for (const [id, m] of Object.entries(MOL)) {
    assert.match(m.barva, /^#[0-9a-f]{6}$/i, id);
    assert.ok(m.g >= 0 && Number.isInteger(m.at), id);
    assert.ok(elementiMolekule(id).length > 0, `${id}: elementi`);
  }
  for (const [p, snovi] of Object.entries(ZNACILNO)) {
    assert.ok(IDS.has(p), p);
    for (const k of snovi) assert.ok(Number.isInteger(k), `${p}: ${k}`);
  }
  for (const [p, z] of Object.entries(ZNACILNA_TOCKA)) {
    assert.ok(ZNACILNO[p], `${p}: točka brez snovi`);
    assert.ok(z.length === 2 && z.every(Number.isFinite), p);
  }
  assert.deepEqual(Object.keys(ZNACILNO).sort(), Object.keys(ZNACILNA_TOCKA).sort());
  // gojišče virusov ni krvna plazma; glava T4 ob repu nima gumbov Hoc
  assert.equal(prizor({ snov: S.PLAZMA, tip: 0, r1: 0 }, "virus-hiv").ime, "voda");
  // značilne molekule: kri → hemoglobin, mišica → miozin, T4 → DNK v glavi, rep → gp18, hrustanec → agrekan
  const pr = (snov, prep, tip = 0, r1 = 0) => prizor({ snov, tip, r1 }, prep).mol;
  assert.ok(pr(S.ERITROCIT, "kri").includes("hemoglobin"));
  assert.ok(pr(S.MIOFIBRILA, "skeletna-misica").includes("miozin"));
  assert.ok(pr(S.GENOM, "virus-t4", 7, 3.0).includes("dnk"));
  assert.ok(pr(S.VIRUS, "virus-t4", 7, 3.1).includes("gp18"));
  assert.ok(pr(S.MATRIKS, "hrustanec").includes("agrekan"));
  const u = uniformeMolekul({ snov: S.GENOM, tip: 7, r1: 3.0 }, { snov: S.VAKUOLA, tip: 7, r1: 0 }, true, "virus-t4");
  assert.equal(u.reze.length, 16);
  assert.equal(u.barve3.length, 48);
  assert.equal(u.gost.length, 16);
  assert.ok(u.reze.includes("gp23"), "glavo T4 obdaja gp23");
  // shader: oklepaji v ravnovesju, uniforme, ki jih nastavi upodobi.js
  assert.equal((MOLEKULE.match(/\{/g) || []).length, (MOLEKULE.match(/\}/g) || []).length);
  for (const un of ["uPA", "uPB", "uMemVrsta", "uZun", "uBodice", "uBarvaMol", "uGostMol", "uAtMol", "uIdPass"]) assert.match(MOLEKULE, new RegExp(`uniform \\w+ ${un}\\b`), un);
  // specializiran program za en pogled (hitrost, j 16. 11. 2026): le prizori strani A in B, izbrana membrana, vrste atomov
  const { molekuleZa, kljucMolekul } = await import("../../public/mikroskop/molekule.js");
  const kode = [...MOLEKULE.matchAll(/^#define (P_[A-Z0-9_]+) (\d+)$/gm)].map((m) => [m[1], +m[2]]);
  const veje = (src) => [...src.matchAll(/^  (?:\} else )?if \(P == (.*)\) \{$/gm)].map((m) => m[1]);
  const vse = veje(MOLEKULE).join(" ");
  for (const [ime] of kode) assert.match(vse, new RegExp(`\\b${ime}\\b`), `${ime}: veja v prizor()`);
  for (const [ime, koda] of kode) {
    for (const mem of [false, true]) {
      const pB = kode[(koda * 7) % kode.length][1];
      const src = molekuleZa({ pA: koda, pB, mem, memVrsta: 0, atomi: true, vrsteAtomov: [0, 1, 9] });
      assert.equal((src.match(/\{/g) || []).length, (src.match(/\}/g) || []).length, `${ime}: oklepaji`);
      assert.match(src, new RegExp(`^#define K_PA ${koda}$`, "m"));
      const ostale = veje(src).join(" ");
      assert.ok(new RegExp(`\\b${ime}\\b`).test(ostale), `${ime}: veja ostane`);
      const imeB = kode.find((k) => k[1] === pB)[0];
      assert.equal(new RegExp(`\\b${imeB}\\b`).test(ostale), mem || imeB === ime, `${ime}: veja strani B le z membrano`);
      assert.ok(veje(src).length <= 2, `${ime}: največ dve veji`);
    }
  }
  const zA = molekuleZa({ pA: 2, pB: 2, mem: false, memVrsta: 4, atomi: true, vrsteAtomov: [0, 1, 9, 1] });
  assert.match(zA, /if \(a == A_VODA\)/);
  assert.match(zA, /else if \(a == A_HEM\)/);
  assert.doesNotMatch(zA, /a == A_APATIT|organska\(b, x \* 1\.4/, "vrste atomov, ki jih ni, ni v programu");
  assert.match(molekuleZa({ pA: 2, pB: 2, mem: false, memVrsta: 4, atomi: true, vrsteAtomov: [11] }), /^  \{ organska\(b, x \* 1\.4/m, "le smola: ostane splošna veja");
  assert.equal(kljucMolekul({ pA: 2, pB: 9, mem: false, memVrsta: 3, atomi: false, vrsteAtomov: [1] }), kljucMolekul({ pA: 2, pB: 5, mem: false, memVrsta: 0, atomi: false }));
  assert.notEqual(kljucMolekul({ pA: 2, pB: 9, mem: true, memVrsta: 0, atomi: true, vrsteAtomov: [1] }), kljucMolekul({ pA: 2, pB: 9, mem: true, memVrsta: 0, atomi: true, vrsteAtomov: [1, 9] }));
  // imena in vloge v vseh jezikih, oznake na sliki in seznam pod njo
  const dir = path.join(ROOT, "public", "i18n", "ui");
  const jeziki = [["sl", sl], ...fs.readdirSync(dir).filter((f) => f.endsWith(".json")).map((f) => [f, json(`public/i18n/ui/${f}`)])];
  for (const [j, d] of jeziki) {
    for (const k of ["mk.molList", "mk.atomList"]) assert.ok(d[k], `${j}: ${k}`);
    for (const id of Object.keys(MOL)) assert.ok(d[`mk.mol.${id}`] && d[`mk.molv.${id}`], `${j}: ${id}`);
  }
  const ui = fs.readFileSync(path.join(ROOT, "public", "mikroskop", "mikroskop.js"), "utf8");
  assert.match(ui, /mk-mol-oznaka/);
  assert.match(ui, /ZNACILNO\[prep\.id\]/);
});

test("mikroskop: pri atomih se sredina premakne na najbližjo molekulo, ne ostane v vodi (j, 13. 11. 2026)", () => {
  const k = 16;
  const reze = ["voda", "miozin", "aktin"];
  const id = new Uint8Array(k * k).fill(1); // povsod voda
  assert.equal(najblizjaMolekula(id, k, reze), null, "le voda: ni premika");
  for (let j = 0; j < k; j++) for (let i = 11; i < 15; i++) id[j * k + i] = 2; // miozin desno od sredine
  const [dx, dy] = najblizjaMolekula(id, k, reze);
  assert.ok(dx >= 3.5 && dx <= 5.5 && Math.abs(dy) < 1, `premik v miozin: ${dx}, ${dy}`);
  const id2 = new Uint8Array(k * k).fill(3); // sredina je že v aktinu
  assert.equal(najblizjaMolekula(id2, k, reze), null);
  const id3 = new Uint8Array(k * k); // prazno (0 = ni molekule)
  assert.equal(najblizjaMolekula(id3, k, reze), null);
  // šiv sveta molekul ni blizu okroglih števil (začetki preparatov, npr. arterija pri y = 770 µm, vena pri y = 620 µm)
  for (const x of [0, 0.5, 1, 2, 4, 150, 620, 770, -1100, 900, 1150.9]) {
    const f = fino(x);
    assert.ok(f > 100 && f < 3900, `${x} µm → ${f} nm`);
  }
});

// j, 16. 11. 2026: »na racunalniku molekule se vedno niso izrisane«. Splošni program molekul (vseh 37 prizorov v eni
// verigi) se je na namizju prevajal ~20 s in risal ~65 µs na točko: pri 1920 × 1080 je bila po 90 s narisana šele
// četrtina sloja, ob vsakem premiku pa se je začel znova. Sloj molekul mora risati program, specializiran za pogled.
// j, 17. 11. 2026 (posnetek s telefona: pri 50 000 000× enakomerno siva slika; »zasteka okoli 1 000 000×«): dokler se
// program prevaja ali če se ne prevede, mikroskop to pove, ob napaki velja splošni program, stanje programa se ne bere
// pred koncem vzporednega prevajanja. Preizkus z namišljenim WebGL2 (brez brskalnika).
function lazniGL({ khr = true, napaka = () => false } = {}) {
  const st = { programi: [], prezgodaj: 0, gotovo: false };
  const ext = { COMPLETION_STATUS_KHR: "COMPLETION" };
  const impl = {
    getExtension: (n) => (n === "KHR_parallel_shader_compile" ? (khr ? ext : null) : n === "EXT_color_buffer_float" ? {} : null),
    createShader: (tip) => ({ tip, src: "" }),
    shaderSource: (sh, src) => (sh.src = src),
    createProgram: () => ({ sh: [], izbrisan: false }),
    attachShader: (p, sh) => p.sh.push(sh),
    linkProgram: (p) => {
      p.src = p.sh.map((x) => x.src).join("\n");
      p.mol = /uniform \w+ uPA\b/.test(p.src);
      st.programi.push(p);
    },
    getProgramParameter: (p, k) => {
      if (k === "COMPLETION") return st.gotovo;
      if (p.mol && khr && !st.gotovo) st.prezgodaj++;
      return !napaka(p.src);
    },
    getShaderParameter: (sh) => !napaka(sh.src),
    getShaderInfoLog: () => "ERROR: 0:1: preveč",
    getProgramInfoLog: () => "link",
    deleteProgram: (p) => (p.izbrisan = true),
    isContextLost: () => !!st.izgubljen,
    getUniformLocation: () => ({}),
  };
  const gl = new Proxy(impl, { get: (o, k) => (k in o ? o[k] : /^[A-Z0-9_]+$/.test(k) ? k : () => ({})) });
  // platno: poslušalci dogodkov (webglcontextlost) za izgubo grafike
  const posl = {};
  const platno = {
    width: 64,
    height: 64,
    getContext: () => gl,
    addEventListener: (ime, fn) => (posl[ime] ||= []).push(fn),
    sprozi: (ime) => (posl[ime] || []).splice(0).forEach((fn) => fn({ type: ime, preventDefault() {} })),
  };
  return { st, platno };
}
const cakaj = (ms = 60) => new Promise((r) => setTimeout(r, ms));
const pogledMol = (pA, { mem = 0, pB = 0 } = {}) => ({ n: 64, umNaTocko: 0.0002, mol: { utez: 1, uniforme: { pA, pB, mem, memVrsta: 0, at: new Array(16).fill(1), fine: [0, 0], n: [0, 1], smer: [1, 0] } } });

test("mikroskop: sloj molekul riše program za en pogled, ob napaki splošni, stanje za obvestilo", async () => {
  const { ustvariUpodobitev } = await import("../../public/mikroskop/upodobi.js");
  const { MOLEKULE } = await import("../../public/mikroskop/molekule.js");
  const { obvestiloMol } = await import("../../public/mikroskop/pogled.js");
  const molSrc = (st) => st.programi.filter((p) => p.mol).map((p) => (/^#define K_PA (\d+)$/m.exec(p.src) || [, "splošni"])[1]);

  // 1) program za pogled: le njegov prizor; dokler se prevaja, je stanje »caka« (obvestilo »nalaganje«), nato »ok«
  {
    const g = lazniGL();
    const upo = ustvariUpodobitev(g.platno);
    const v = pogledMol(2);
    assert.equal(upo.molStanje(v), "caka");
    const o = upo.pripraviMol(v);
    assert.equal(upo.pripraviMol(v), o, "isti pogled: ista obljuba, ne drugo prevajanje");
    assert.deepEqual(molSrc(g.st), ["2"]);
    const vejP = (src) => [...src.matchAll(/^  (?:\} else )?if \(P == (.*)\) \{$/gm)].length;
    assert.ok(vejP(g.st.programi.find((p) => p.mol).src) <= 1 && vejP(MOLEKULE) > 20, "le veja tega prizora, ne vseh 37");
    await cakaj();
    assert.equal(upo.molStanje(v), "caka");
    assert.equal(upo.molPripravljen(v), false);
    assert.equal(upo.narisiMol(v), false, "brez programa se sloj ne riše");
    assert.equal(obvestiloMol(upo.molStanje(v), v.mol.utez), "nalaganje");
    assert.equal(obvestiloMol(upo.molStanje(v), 0.3), "", "pri manjši uteži se preparat še vidi");
    g.st.gotovo = true;
    assert.equal(await o, true);
    assert.equal(g.st.prezgodaj, 0, "LINK_STATUS/COMPILE_STATUS šele po COMPLETION_STATUS_KHR");
    assert.equal(upo.molStanje(v), "ok");
    assert.equal(obvestiloMol("ok", 1), "");
    assert.equal(upo.narisiMol(v), true);
    // drug prizor: nov program
    await upo.pripraviMol(pogledMol(5));
    assert.deepEqual(molSrc(g.st), ["2", "5"]);
  }

  // 2) program za pogled se ne prevede: splošni program (vsi prizori) za ta pogled, drugi pogledi ostanejo specializirani
  {
    const g = lazniGL({ napaka: (src) => /^#define K_PA 7$/m.test(src) });
    g.st.gotovo = true;
    const upo = ustvariUpodobitev(g.platno);
    const v = pogledMol(7);
    const warn = console.warn;
    console.warn = () => {};
    try {
      assert.equal(await upo.pripraviMol(v), true);
    } finally {
      console.warn = warn;
    }
    assert.deepEqual(molSrc(g.st), ["7", "splošni"]);
    assert.equal(upo.molStanje(v), "ok");
    assert.equal(upo.narisiMol(v), true);
    assert.equal(await upo.pripraviMol(v), true, "ponovna zahteva ne prevaja znova");
    assert.deepEqual(molSrc(g.st), ["7", "splošni"]);
  }

  // 3) ne prevede se niti splošni: stanje »napaka«, mikroskop pokaže sporočilo (ne sive slike)
  {
    const g = lazniGL({ napaka: (src) => /uniform \w+ uPA\b/.test(src) });
    g.st.gotovo = true;
    const upo = ustvariUpodobitev(g.platno);
    const v = pogledMol(3);
    const warn = console.warn;
    console.warn = () => {};
    try {
      assert.equal(await upo.pripraviMol(v), false);
    } finally {
      console.warn = warn;
    }
    assert.equal(upo.molStanje(v), "napaka");
    assert.equal(obvestiloMol(upo.molStanje(v), 1), "napaka");
  }

  // 4) hranimo 8 programov; izbriše se najdlje neuporabljen (LRU), ne najstarejši
  {
    const g = lazniGL();
    g.st.gotovo = true;
    const upo = ustvariUpodobitev(g.platno);
    for (let i = 0; i < 8; i++) await upo.pripraviMol(pogledMol(i));
    assert.ok(upo.molPripravljen(pogledMol(0)), "uporaba prvega ga premakne na konec");
    await upo.pripraviMol(pogledMol(8));
    const izbrisani = g.st.programi.filter((p) => p.mol && p.izbrisan).map((p) => /^#define K_PA (\d+)$/m.exec(p.src)[1]);
    assert.deepEqual(izbrisani, ["1"]);
    assert.ok(upo.molPripravljen(pogledMol(0)));
    assert.equal(upo.molPripravljen(pogledMol(1)), false);
  }

  // 5) brez KHR_parallel_shader_compile: programi se prevajajo eden za drugim (stran naenkrat stoji le za enega)
  {
    const g = lazniGL({ khr: false });
    const upo = ustvariUpodobitev(g.platno);
    const a = upo.pripraviMol(pogledMol(2));
    const b = upo.pripraviMol(pogledMol(4));
    assert.deepEqual(molSrc(g.st), [], "nič se ne prevaja sinhrono ob zahtevi");
    assert.equal(await a, true);
    assert.deepEqual(molSrc(g.st), ["2"]);
    assert.equal(await b, true);
    assert.deepEqual(molSrc(g.st), ["2", "4"]);
    // izguba grafike (F4): programi starega konteksta, ki še čakajo v skupni vrsti, se ne prevajajo, ne štejejo za
    // neuspele (stanje ostane »caka«, ne »napaka«) in ne izpišejo opozorila – tudi ko je kontekst že obnovljen (isti gl
    // tedaj spet pravi isContextLost() false) in nova upodobitev na istem platnu prevaja svoje programe
    const c = upo.pripraviMol(pogledMol(6));
    g.st.izgubljen = true;
    g.platno.sprozi("webglcontextlost");
    g.st.izgubljen = false; // webglcontextrestored
    const nova = ustvariUpodobitev(g.platno);
    const warn = console.warn;
    const opozorila = [];
    console.warn = (...a) => opozorila.push(a.join(" "));
    try {
      const d = nova.pripraviMol(pogledMol(7));
      assert.equal(await c, false);
      assert.equal(await d, true, "nova upodobitev ne čaka na stare programe v vrsti");
    } finally {
      console.warn = warn;
    }
    assert.deepEqual(molSrc(g.st), ["2", "4", "7"], "program »6« mrtve upodobitve se ne prevaja");
    assert.equal(upo.molStanje(pogledMol(6)), "caka");
    assert.equal(nova.molStanje(pogledMol(7)), "ok");
    assert.deepEqual(opozorila, []);
  }

  const mod = await import("../../public/mikroskop/molekule.js");
  const veje = (src) => [...src.matchAll(/^  (?:\} else )?if \(P == (.*)\) \{$/gm)].length;
  assert.ok(veje(mod.MOLEKULE) > 20);
  const kode = [...mod.MOLEKULE.matchAll(/^#define P_[A-Z0-9_]+ (\d+)$/gm)].map((m) => +m[1]);
  for (const pA of kode) assert.ok(veje(mod.molekuleZa({ pA, pB: kode[0], mem: true, memVrsta: 0, atomi: false })) <= 2, `prizor ${pA}`);
  // nova besedila na odru v vseh jezikih
  const dir = path.join(ROOT, "public", "i18n", "ui");
  for (const [f, d] of [["sl", sl], ...fs.readdirSync(dir).filter((f) => f.endsWith(".json")).map((f) => [f, json(`public/i18n/ui/${f}`)])])
    for (const k of ["mk.molLoading", "mk.molError"]) assert.ok(d[k] && (f === "sl" || d[k] !== sl[k]), `${f}: ${k}`);
});

// Ne prevede se noben program molekul, niti splošni (pregled PR #781, F1): slika pri ~1 750 000× ni smela obstati, merilo
// ne pri »20 nm«, pod nadzorom pa ni namiga »ponazoritev … barve so dogovorjene« nad sivo sliko brez molekul.
// V pravem brskalniku (Playwright, če je nameščen); senčilnik molekul se namenoma ne prevede.
const require = createRequire(import.meta.url);
let playwright = null;
for (const p of ["playwright", process.env.PLAYWRIGHT, "/opt/npm-tools/node_modules/playwright"].filter(Boolean)) {
  try {
    playwright = require(p);
    break;
  } catch {}
}
test("mikroskop: brez programa molekul (niti splošnega) se slika in merilo spreminjata do 100 000 000×, namig je TEM", { skip: playwright ? false : "Playwright ni nameščen", timeout: 240000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch();
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const { createApp } = await import("../../server/app.js");
  const { openDb } = await import("../../server/db.js");
  const app = createApp(openDb(":memory:"), { accounts: true, scheduler: false, log: { error() {}, info() {}, warn() {} } });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const ctx = await browser.newContext({ viewport: { width: 480, height: 720 }, reducedMotion: "reduce", locale: "sl-SI" }); // besedila v slovenščini (sl.js)
  try {
    // vsak senčilnik molekul (uniform uPA) dobi neveljavno kodo: napaka prevajanja takoj, kot na napravi, ki ga ne zmore
    await ctx.addInitScript(() => {
      const P = WebGL2RenderingContext.prototype;
      const ss = P.shaderSource;
      P.shaderSource = function (sh, src) {
        return ss.call(this, sh, /uniform \w+ uPA\b/.test(src) ? "#version 300 es\nvoid main() { ni_funkcije(); }" : src);
      };
      // števec sličic, ki jih zahteva mikroskop (ko slika miruje, se ne riše znova); druge zanke strani ne štejejo
      window.__raf = 0;
      const raf = window.requestAnimationFrame.bind(window);
      window.requestAnimationFrame = (fn) => {
        if (/\/mikroskop\//.test(new Error().stack || "")) window.__raf++;
        return raf(fn);
      };
    });
    const p = await ctx.newPage();
    const napake = [];
    p.on("pageerror", (e) => napake.push(String(e)));
    await p.goto(`${base}/3d#mikroskop?p=mali-mozgani`, { waitUntil: "load" });
    await p.waitForSelector(".mk-tem", { timeout: 120000 });
    // stanje odra za sporočila ob napaki
    const stanje = () =>
      p.evaluate(() => {
        const o = document.querySelector(".mk-nalaganje-mol");
        return {
          znacka: document.querySelector(".mk-znacka")?.textContent,
          merilo: document.querySelector(".k3-merilo-crta")?.parentElement.textContent.trim(),
          obvestilo: o && !o.hidden ? o.textContent : "",
          barve: document.querySelectorAll(".mk-stikalo")[1]?.getAttribute("aria-pressed"),
          tem: document.querySelector(".mk-tem")?.getAttribute("aria-pressed"),
        };
      });
    const pocakaj = async (fn, arg, opis, ms = 120000) => {
      try {
        await p.waitForFunction(fn, arg, { timeout: ms, polling: 250 });
      } catch (e) {
        assert.fail(`${opis}: ${JSON.stringify(await stanje())} ${napake.join(" | ")} (${e.message.split("\n")[0]})`);
      }
    };
    await p.click(".mk-tem");
    await pocakaj(() => /TEM/.test(document.querySelector(".mk-znacka")?.textContent || ""), null, "TEM se ni vklopil");
    // drsnik povečave je logaritemski od MIN_M do največje povečave (TEM brez barv TEM_MAX, z barvami MAX_M)
    const nastaviM = (M, najvec) =>
      p.evaluate(([u]) => {
        const el = document.querySelector(".mk-drsnik input");
        el.value = String(u);
        el.dispatchEvent(new Event("input", { bubbles: true }));
      }, [(Math.log(M) - Math.log(MIN_M)) / (Math.log(najvec) - Math.log(MIN_M))]);
    // v µm iz »20 nm«, »2 Å« …
    const merilo = () =>
      p.evaluate(() => {
        const [x, e] = document.querySelector(".k3-merilo-crta").parentElement.textContent.trim().split(/\s+/);
        return parseFloat(x.replace(",", ".")) * { mm: 1000, "µm": 1, nm: 1e-3, "Å": 1e-4 }[e];
      });
    // barve (gumb se pokaže, ko je sloj molekul v igri), nato največja povečava
    await nastaviM(2e6, TEM_MAX);
    await pocakaj(() => !document.querySelectorAll(".mk-stikalo")[1].hidden, null, "gumb Barve se ni pokazal pri 2 000 000×", 60000);
    await p.evaluate(() => {
      const b = document.querySelectorAll(".mk-stikalo")[1];
      if (b.getAttribute("aria-pressed") !== "true") b.click();
    });
    await pocakaj(() => document.querySelectorAll(".mk-stikalo")[1].getAttribute("aria-pressed") === "true", null, "barve se niso vklopile", 30000);
    await nastaviM(MAX_M, MAX_M);
    await pocakaj(() => /100 000 000×/.test(document.querySelector(".mk-znacka").textContent), null, "povečava ni 100 000 000×", 30000);
    // ko se program molekul ne prevede: sporočilo na odru, slika in merilo se še spreminjata (merilo pod 2 nm, prej »20 nm«)
    await pocakaj(
      (napaka) => {
        const o = document.querySelector(".mk-nalaganje-mol");
        return o && !o.hidden && o.textContent === napaka;
      },
      sl["mk.molError"],
      "ni sporočila, da naprava ne zmore molekul",
    );
    await pocakaj(() => /Å$/.test(document.querySelector(".k3-merilo-crta").parentElement.textContent.trim()), null, "merilo je obstalo", 60000);
    const um = await merilo();
    assert.ok(um < 0.002, `merilo je obstalo pri ${um * 1000} nm (pri 100 000 000× je vidno polje manjše od 2 nm)`);
    // namig pod nadzorom: posnetek TEM, ne »ponazoritev … barve so dogovorjene« nad sliko brez molekul
    const vidniNamigi = () => [...document.querySelectorAll(".mk-resnica")].filter((e) => !e.hidden).map((e) => e.textContent);
    await pocakaj((tem) => { const r = [...document.querySelectorAll(".mk-resnica")].filter((e) => !e.hidden).map((e) => e.textContent); return r.length === 1 && r[0] === tem; }, sl["mk.truth.tem"], "namig ni mk.truth.tem", 30000);
    const resnica = await p.evaluate(vidniNamigi);
    assert.ok(!resnica.includes(sl["mk.truth.model"]) && !resnica.includes(sl["mk.truth.crystal"]), "namig o ponazoritvi z dogovorjenimi barvami nad sliko brez molekul");
    assert.deepEqual(resnica, [sl["mk.truth.tem"]]);
    // stanje »napaka« ne riše ob vsaki sličici znova (prej ~60 izrisov na sekundo brez konca)
    // polna slika po pasovih se konča: na CI (programski WebGL, štiri testne datoteke hkrati) traja to več kot nekdanjih
    // slepih 3 s, zato je test štel še pasove (16–30 sličic v 1 s). Počakamo, da mikroskop 0,5 s ne zahteva nobene sličice;
    // če riše brez konca (napaka, ki jo test lovi), se to ne zgodi in test pade z istim sporočilom.
    await pocakaj(
      () => {
        const z = (window.__mir ||= { n: -1, t: 0 });
        if (z.n !== window.__raf) Object.assign(z, { n: window.__raf, t: performance.now() });
        return performance.now() - z.t >= 500;
      },
      null,
      "slika miruje, a se riše znova (izris po pasovih se ni končal)",
      60000,
    );
    const raf0 = await p.evaluate(() => window.__raf);
    await p.waitForTimeout(1000);
    const sliciceNaSekundo = (await p.evaluate(() => window.__raf)) - raf0;
    assert.ok(sliciceNaSekundo < 10, `slika miruje, a se riše znova: ${sliciceNaSekundo} sličic v 1 s`);
    assert.deepEqual(napake, []);
  } finally {
    await ctx.close();
    await browser.close();
    server.close();
  }
});
