// Fotografski prikaz laboratorija (public/sim/foto.js, scripts/lab-foto/; docs/laboratorij.md »Fotografski prikaz«).
// Brez brskalnika: stikalo je privzeto vklopljeno, sloji in sidra v meta.json se ujemajo z modeli poskusov (merilo
// birete, prostornina bučke, menisk iz Young–Laplaceove enačbe, barvne kode uporov, vezava in polariteta vodnikov),
// slike obstajajo v vseh gostotah in so dovolj majhne za telefon (≤ 600 KB na poskus).
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import http from "node:http";
import path from "node:path";
import { createRequire } from "node:module";
import SL from "../../public/i18n/sl.js";
import { fotoVklopljen, fotoIzbran, vodnikiKroga, visinaIzProstornine, eksponent, gostota, velikostStevilk, OKNA_TITRACIJA, OKNA_DOKAZ, OKNA_KROG } from "../../public/sim/foto.js";
import { BIRETA } from "../../public/sim/lab-model-titracija.js";
import { LOADS, UPOR, AM_RANGES, VM_RANGES, Co2Bench, ACIDS, APNICA } from "../../public/sim/lab-model.js";
import { BANDS } from "../../public/sim/lab-fiz.js";
import { OKNA_PH, barvaVzorca, gladinaEpruvete, zaslonPh, motnostCase } from "../../public/sim/foto-ph.js";
import { PH_VZORCI, PH_KOLICINE } from "../../public/sim/lab-model-indikatorji.js";
import { OKNA_PLAMENSKA, SPEKTROSKOP_FOTO, oblikaPlamena, barvaVzorca as barvaSoli, barvePlamena, kobaltovoSteklo, zarenje, nasici, jakostSoli } from "../../public/sim/foto-plamenska.js";
import { PlamenBench, VZORCI, imeBarve, barvaSpektra, spekterPlamena, spekterSoli } from "../../public/sim/lab-model-reakcije.js";
import { OKNA_CO2, BARVE_TEKOCIN, meriloKupcka, visinaPene, zaslon } from "../../public/sim/foto-co2.js";
import { OKNA_KOVINE, F0, prikazKovine } from "../../public/sim/foto-kovine.js";
import { OKNA_GALVANSKI, elektrodaSloj, siceVrsta, vodnikiGalvanski, svetlostLed } from "../../public/sim/foto-galvanski.js";
import { POSODA_K, MASE, OBLIKE, KOVINE, KovineBench, GalvanBench, BREME, SOLI, barvaRaztopine } from "../../public/sim/lab-model-elektrokemija.js";

import { OKNA_PREVODNOST, vodnikiPrevodnosti, prosojnostSvetenja, prosojnostNitke, prosojnostMehurckov } from "../../public/sim/foto-prevodnost.js";
import { KALORIMETRI, KalorimeterBench } from "../../public/sim/lab-model-reakcije.js";
import { OKNA_ENERGIJA, najblizjaGladina, delezZrnc, srednjiSloj, kupcekSloj, vidniDelez } from "../../public/sim/foto-energija.js";
import { OKNA_SLINA, VISINA_SLINA, PISAVA_SLINA, deleziSkroba, barvaKapljice, zapisCasa } from "../../public/sim/foto-slina.js";
import { SlinaBench, EPRUVETE, JOD_STOPNJE } from "../../public/sim/lab-model-indikatorji.js";
import { MATERIALI, TESTER, tester } from "../../public/sim/lab-model-elektrika.js";
import { playwright, serve, odpri } from "./laboratorij-pomoc.js";
const FOTO = path.resolve("public/sim/foto");
const meta = (p) => JSON.parse(fs.readFileSync(path.join(FOTO, p, "meta.json"), "utf8"));
const POSKUSI = ["titracija", "dokaz", "krog", "ph", "plamenska", "co2", "prevodnost", "kovine", "galvanski", "slina", "energija", "hitrost", "elektroliza"];

test("stikalo je privzeto vklopljeno (j, 2026-11-24) in prevedeno v vse jezike", () => {
  assert.equal(fotoIzbran(), true);
  assert.equal(fotoVklopljen(), true);
  assert.ok(SL["sim.lab.foto"]);
  for (const f of fs.readdirSync("public/i18n/ui")) assert.ok(JSON.parse(fs.readFileSync(`public/i18n/ui/${f}`, "utf8"))["sim.lab.foto"], `${f}: sim.lab.foto`);
  // motorji narišejo risbo, kadar risi() vrne false (rezerva brez povezave in pri »manj podatkov«)
  for (const [f, klic] of [["lab-titracija.js", "risiTitracijo"], ["lab-indikatorji.js", "risiDokaz"], ["lab-fiz.js", "risiKrog"], ["lab-elektrika.js", "risiPrevodnost"], ["lab-indikatorji.js", "risiPh"], ["lab-indikatorji.js", "risiSlina"], ["lab-reakcije.js", "risiEnergijo"], ["lab-reakcije.js", "risiPlamensko"], ["lab-kem.js", "risiCo2"], ["lab-elektrokemija.js", "risiKovine"], ["lab-elektrokemija.js", "risiGalvanski"]]) {
    const src = fs.readFileSync(`public/sim/${f}`, "utf8");
    assert.match(src, new RegExp(`foto\\.risi\\(\\(o, meta\\) => ${klic}\\(`), f);
  }
});

test("gostota slik: telefon 3× ali 2×, redek zaslon 1×, nikoli gostota, ki je ni", () => {
  assert.equal(gostota([1, 2, 3], 3, 360), 3);
  assert.equal(gostota([1, 2, 3], 2, 360), 2);
  assert.equal(gostota([1, 2, 3], 1, 360), 1);
  assert.equal(gostota([1, 2, 3], 1, 1280), 2);
  assert.equal(gostota([1, 2], 3, 360), 2);
});

test("vsak sloj ima slike v vseh gostotah in formatih; telefon naloži največ 600 KB na poskus", () => {
  for (const p of POSKUSI) {
    const m = meta(p);
    assert.equal(m.poskus, p);
    assert.ok(m.gostote.includes(1) && m.gostote.includes(2), `${p}: gostoti 1× in 2×`);
    for (const n of m.nujni) assert.ok(m.sloji[n], `${p}: nujni sloj ${n}`);
    for (const g of m.gostote) {
      let vsota = { webp: 0, avif: 0 };
      for (const [ime, s] of Object.entries(m.sloji)) {
        for (const f of s.brezIzgub ? ["webp"] : m.formati) {
          const pot = path.join(FOTO, p, `${ime}@${g}x.${f}`);
          assert.ok(fs.existsSync(pot), `manjka ${p}/${ime}@${g}x.${f}`);
          vsota[f] += fs.statSync(pot).size;
          if (s.brezIzgub) vsota.avif += fs.statSync(pot).size;
        }
        assert.ok(s.w > 0 && s.h > 0 && s.x >= 0 && s.y >= 0, `${p}/${ime}: izrez`);
      }
      // vsi sloji poskusa skupaj (v resnici se naložijo le tisti, ki jih stanje potrebuje)
      for (const f of m.formati) assert.ok(vsota[f] <= 600 * 1024, `${p} ${g}× ${f}: ${Math.round(vsota[f] / 1024)} KB > 600 KB`);
    }
  }
});

test("titracija: merilo birete iz modela, odčitek na spodnjem robu meniska, prostornina bučke", () => {
  const m = meta("titracija"), A = m.sidra.celota;
  // 50 mL = 50 · 10,5 mm pri 0,6 enote/mm (kamera ortografska: preslikava je linearna)
  assert.equal(m.bireta.mmNaML, BIRETA.mmNaML);
  assert.ok(Math.abs(A.bireta50[1] - A.bireta0[1] - BIRETA.V * BIRETA.mmNaML * m.merila.celota) < 0.2, "dolžina lestvice v oknu celote");
  assert.ok(Math.abs(A.bireta0[0] - A.bireta50[0]) < 0.01, "bireta je navpična");
  assert.ok(A.konica[1] > A.buckaVrh[1] && A.konica[1] < A.buckaVrh[1] + 15 * m.merila.celota + 1, "konica birete je v vratu bučke");
  // povečava: 9 enot/mm, kamera v višini meniska (0°), gladina na sredini okna
  assert.equal(m.merila.visinaKamere.menisk, 0);
  assert.ok(Math.abs(m.sidra.menisk.gladina[1] - OKNA_TITRACIJA.menisk[3] / 2) < 0.5);
  assert.ok(Math.abs(m.sidra.menisk.desno - m.sidra.menisk.levo - m.bireta.notranji * m.merila.menisk) < 0.2, "notranji premer 11 mm v povečavi");
  // menisk: neodvisna integracija Young–Laplaceove enačbe (voda 20 °C, kot omočenja 0°) da isto višino kot izris
  const a = m.optika.kapilarnaMm, R = m.bireta.notranji / 2;
  const strel = (k0) => {
    let r = 0, z = 0, fi = 0;
    const ds = a / 2000;
    for (let i = 0; i < 1e6; i++) {
      fi += (2 * k0 + z / (a * a) - (r < 1e-9 ? k0 : Math.sin(fi) / r)) * ds;
      r += Math.cos(fi) * ds; z += Math.sin(fi) * ds;
      if (fi >= Math.PI / 2) return { prej: true, z };
      if (r >= R) return { prej: false, z };
    }
  };
  let lo = 0, hi = 2;
  for (let i = 0; i < 60; i++) { const mid = (lo + hi) / 2; strel(mid).prej ? (hi = mid) : (lo = mid); }
  const visina = strel(lo).z;
  assert.ok(visina > 1.5 && visina < 3.9, `višina meniska ${visina} mm`); // med polkroglo ob majhnem Bondovem številu in ravno steno √2·a
  assert.ok(Math.abs(visina - m.bireta.meniskMm) < 0.05, `menisk: test ${visina.toFixed(3)} mm, izris ${m.bireta.meniskMm} mm`);
  assert.ok(Math.abs(a - Math.sqrt(0.0728 / (998.2 * 9.81)) * 1000) < 0.02, "kapilarna dolžina vode");
  // bučka: tabela V(h) prave notranje oblike narašča, 25 mL vzorca + 50 mL titranta ostane pod izrisano gladino
  const T = m.bucka.VodH;
  for (let i = 1; i < T.length; i++) assert.ok(T[i][1] > T[i - 1][1] && T[i][0] > T[i - 1][0]);
  assert.ok(visinaIzProstornine(T, 78) < m.bucka.polnaMm, "78 mL je pod gladino polne slike");
  assert.ok(Math.abs(visinaIzProstornine(T, T[40][1]) - T[40][0]) < 1e-9);
  // stožec z notranjim polmerom 30,7 → 9,7 mm v 80 mm (ISO 1773, stena 1,3 mm): prostornina do 40 mm brez zaobljenega dna
  const k = (32 - 11) / 80, R0 = 32 - 1.3, V40 = (Math.PI * (R0 ** 3 - (R0 - k * 40) ** 3)) / (3 * k) / 1000;
  const iz = T.find((t) => t[0] >= 40)[1];
  assert.ok(iz < V40 && iz > 0.93 * V40, `V(40 mm) = ${iz} mL, stožec ${V40.toFixed(1)} mL`);
  assert.ok(Math.abs(m.optika.nSteklo - 1.474) < 0.01 && Math.abs(m.optika.nVoda - 1.333) < 0.002);
});

test("barva raztopine po Beer–Lambertu: pri referenčni debelini je točno barva iz modela", () => {
  // sloj debeline hrani t = exp(−L/Lref); filter izračuna t^E, E = −ln c
  for (const c of [255, 200, 128, 30, 4]) {
    for (const u of [0.25, 1, 1.5]) assert.ok(Math.abs(Math.exp(-u) ** eksponent(c) - (c / 255) ** u) < 1e-9);
  }
  assert.equal(Math.abs(eksponent(255)), 0); // brezbarvna raztopina slike ne spremeni
});

test("dokazne reakcije: šest epruvet 16 × 160 mm v merilu, gladina iz izrisa", () => {
  const m = meta("dokaz"), D = m.sidra.dokaz;
  assert.equal(D.epruvete.length, 6);
  assert.deepEqual([m.epruveta.premer, m.epruveta.dolzina], [16, 160]);
  for (let i = 1; i < 6; i++) assert.ok(Math.abs(D.epruvete[i][0] - D.epruvete[i - 1][0] - 40 * m.merila.dokaz / Math.cos((6 * Math.PI) / 180)) < 0.05);
  assert.ok(Math.abs(D.dnoZnotraj - D.gladina - m.epruveta.gladinaMm * m.merila.dokaz) < 0.1);
  assert.ok(D.pult + 30 < OKNA_DOKAZ.dokaz[3], "napisa pod epruvetami sta v risbi");
  assert.equal(m.epruveta.lref, 16 - 2 * m.epruveta.stena);
});

test("električni krog: vodniki za vsako vezavo sestavijo pravi krog s pravo polariteto", () => {
  const m = meta("krog");
  const konca = { P: "P+", N: "P-", L1: "L1", L2: "L2", AmA: "A+", A10: "A+", ACOM: "A-", VV: "V+", VCOM: "V-" };
  for (const amPos of ["zaporedno", "vzporedno", "brez"]) for (const vmPos of ["zaporedno", "vzporedno", "brez"]) for (const obm of Object.keys(AM_RANGES)) {
    const v = vodnikiKroga(amPos, vmPos, obm);
    for (const ime of v) assert.ok(m.sloji[`krog-vod-${ime}`], `manjka sloj vodnika ${ime}`);
    const g = {}; // graf: vozlišče → sosedje; merilnik je povezava med svojima priključkoma
    const dodaj = (a, b) => ((g[a] ||= new Set()).add(b), (g[b] ||= new Set()).add(a));
    for (const ime of v) { const [a, b] = ime.split("-").map((k) => konca[k]); dodaj(a, b); }
    const pot = (od, do_, brez = []) => { const vid = new Set([od]), q = [od]; while (q.length) { const x = q.pop(); if (x === do_) return true; for (const y of g[x] || []) if (!vid.has(y) && !brez.includes(y)) vid.add(y), q.push(y); } return false; };
    if (amPos !== "brez") dodaj("A+", "A-");
    if (vmPos !== "brez") dodaj("V+", "V-");
    assert.ok(pot("P+", "L1") && pot("L2", "P-"), `${amPos}/${vmPos}: porabnik je med + in −`);
    // zaporedni merilnik: brez njega tok ne pride do porabnika; tok vstopa v + (mA ali 10 A) in izstopa iz COM
    if (amPos === "zaporedno") assert.ok(!pot("P+", "L1", ["A+"]) && v.includes(obm === "10" ? "P-A10" : "P-AmA"), "ampermeter zaporedno");
    if (vmPos === "zaporedno") assert.ok(!pot("P+", "L1", ["V+"]), "voltmeter zaporedno");
    // vzporedni merilnik: + na strani L1 (višji potencial), COM na L2
    if (vmPos === "vzporedno") assert.ok(v.includes("VV-L1") && v.includes("VCOM-L2"));
    if (amPos === "vzporedno") assert.ok(v.includes(obm === "10" ? "A10-L1" : "AmA-L1") && v.includes("ACOM-L2"));
    assert.equal(v.filter((x) => x.includes("A10")).length, amPos !== "brez" && obm === "10" ? 1 : 0, "priključek 10 A samo na območju 10 A");
  }
  // rdeč vodnik s pozitivne strani, črn iz COM ali proti minusu
  for (const [ime, d] of Object.entries(m.vodniki)) assert.equal(d.barva, /^(ACOM|VCOM|L2)-/.test(ime) ? "crna" : "rdeca", ime);
  for (const r of Object.keys(AM_RANGES)) if (r !== "200m") assert.ok(m.sloji[`krog-gumb-am-${r}`], `gumb ampermetra ${r}`);
  for (const r of Object.keys(VM_RANGES)) if (r !== "20") assert.ok(m.sloji[`krog-gumb-vm-${r}`], `gumb voltmetra ${r}`);
  for (const id of Object.keys(LOADS)) assert.ok(m.sloji[`krog-breme-${id}`] && m.sloji[`makro-${id}`], `porabnik ${id}`);
  for (const k of ["psuZaslon", "amLcd", "vmLcd"]) assert.equal(m.sidra.krog[k].length, 3);
  assert.ok(OKNA_KROG.makro[1] + OKNA_KROG.makro[3] <= OKNA_KROG.krog[3]);
});

test("barvni obročki izrisanih uporov po IEC 60062 ustrezajo upornosti iz modela", () => {
  const m = meta("krog");
  assert.equal(m.upornik.moc, UPOR.P);
  const BARVA = ["#000", "#7b4a12", "#d62728", null, "#f2c500", null, null, "#8e44ad"]; // števka → barva risbe (lab-fiz.js BANDS)
  for (const [id, L] of Object.entries(LOADS)) {
    if (L.type !== "R") continue;
    const [a, b, e, tol] = m.upornik.kode[id];
    assert.equal((a * 10 + b) * 10 ** e, L.nom, `${id}: ${a}${b}×10^${e}`);
    assert.equal(tol, "zlata"); // ±5 %
    assert.deepEqual([BARVA[a], BARVA[b], BARVA[e]], BANDS[id].slice(0, 3), `${id}: enake barve kot v risbi`);
  }
});

test("pH snovi: merila, gladini in elektroda iz modela, barve samo iz modela", () => {
  const m = meta("ph"), S = m.sidra.ph, k = m.merila.ph;
  // ortografska kamera: navpične razdalje so mm · 0,66 enote
  assert.ok(Math.abs(S.epruvetaDno - S.epruvetaVrh - (160 - m.epruveta.dno) * k) < 0.05, "epruveta 160 mm");
  assert.ok(Math.abs(S.casaDno - S.casaVrh - (m.casa.visina - m.casa.dno) * k) < 0.05, "čaša 95 mm");
  assert.deepEqual([m.epruveta.premer, m.epruveta.dolzina, m.casa.premer, m.casa.visina], [16, 160, 70, 95]);
  // papir: mere iz modela, v merilu
  assert.deepEqual([m.papir.sirina, m.papir.dolzina, m.papir.mokro], [PH_KOLICINE.papir.sirina, PH_KOLICINE.papir.dolzina, PH_KOLICINE.papir.mokro]);
  const [[, y0], [, y1]] = S.papir;
  assert.ok(Math.abs(y1 - y0 - m.papir.dolzina * k) < 0.05 && Math.abs(S.papirMokro - y0 - m.papir.mokro * k) < 0.05);
  // gladini: izris je pri gladini iz modela (100 mL v čaši, 4 mL v epruveti)
  assert.equal(m.casa.V, PH_KOLICINE.casaMl);
  assert.equal(m.epruveta.V, PH_KOLICINE.epruvetaMl);
  const T = m.casa.VodH;
  for (let i = 1; i < T.length; i++) assert.ok(T[i][1] > T[i - 1][1]);
  const hc = visinaIzProstornine(T, PH_KOLICINE.casaMl);
  assert.ok(Math.abs(hc - m.casa.gladinaMm) < 0.3, `čaša: model ${hc.toFixed(2)} mm, izris ${m.casa.gladinaMm} mm`);
  // valj z notranjim polmerom: nekaj več, ker ima čaša zaobljen prehod v dno (R 5,6 mm) in steno, ki se proti dnu zoži za 0,4 mm
  const Ri = m.casa.premer / 2 - m.casa.stena, valj = (Math.PI * Ri * Ri * hc) / 1000;
  assert.ok(valj > PH_KOLICINE.casaMl && valj < 1.06 * PH_KOLICINE.casaMl, `valj do ${hc} mm: ${valj.toFixed(1)} mL`);
  const he = gladinaEpruvete(PH_KOLICINE.epruvetaMl, m.epruveta.premer, m.epruveta.stena), r = 8 - 1.1;
  assert.ok(Math.abs((2 / 3) * Math.PI * r ** 3 + Math.PI * r * r * (he - r) - 4000) < 1, "4 mL = polkrogla + valj");
  assert.ok(Math.abs(he - m.epruveta.gladinaMm) < 0.01, `epruveta: model ${he}, izris ${m.epruveta.gladinaMm}`);
  const h5 = gladinaEpruvete(0.5, 16, 1.1);
  assert.ok(h5 < r && Math.abs((Math.PI * h5 * h5 * (3 * r - h5)) / 3 - 500) < 0.1, "krogelni odsek pod polkroglo");
  // elektroda: v vzorcu sta bučka in diafragma pod gladino, dvignjena je nad robom čaše
  const E = m.elektroda;
  assert.ok(E.vPotopljena - m.casa.dno + E.bucka + 3 < hc, "bučka in diafragma potopljeni");
  assert.ok(E.vZunaj > m.casa.visina, "dvignjena elektroda je nad čašo");
  // odrez polne čaše (gladina iz modela minus lok gladine in menisk) je znotraj izrisanega sloja
  const yc = S.casaDno - hc * k, sl = m.sloji["ph-casa-polna"];
  assert.ok(yc - Ri * k * Math.tan((8 * Math.PI) / 180) - 4 * k > sl.y && S.casaDno < sl.y + sl.h);
  // zaslon pH-metra 60 × 26 mm v ravnini zaslona
  assert.ok(Math.abs(S.lcd[1][0] - S.lcd[0][0] - 60 * k / Math.cos((8 * Math.PI) / 180)) < 0.05);
  assert.equal(zaslonPh(7.026), "7,03");
  assert.equal(zaslonPh(-0.5), "−0,50");
  // barve: brezbarvni vzorci ne obarvajo, obarvani dajo barvo modela, motni so motni
  assert.equal(barvaVzorca("hcl").barva, null);
  for (const [id, V] of Object.entries(PH_VZORCI)) {
    if (!V.barva) continue;
    const b = barvaVzorca(id);
    if (Math.min(...V.barva) >= 200) assert.deepEqual([b.barva, b.motnost], [V.barva, V.a], id);
    else V.barva.forEach((c, i) => assert.ok(Math.abs(b.barva[i] - (255 - (255 - c) * V.a)) < 1e-9, id));
  }
  assert.ok(barvaVzorca("mleko").motnost > 0 && barvaVzorca("kola").motnost === 0);
  // napisi in lestvica papirja so v risbi 400 × 262
  assert.ok(S.pult + 11 < 210 && OKNA_PH.ph[3] <= 210, "okno nad barvno lestvico");
  // nič barv v izrisu: papir in tekočine so v slojih brezbarvni (barvo doda aplikacija)
  const src = fs.readFileSync("scripts/lab-foto/prizor_ph.py", "utf8");
  assert.match(src, /snov\("papir-bel", \((0\.\d+), \1, \1\)/, "papir je v izrisu nevtralno bel");
  assert.doesNotMatch(src, /steklo\("[^"]*", [^)]*barva=/, "tekočine v izrisu so brezbarvne");
});

test("plamenska: gorilnik, zanka in urni stekli v merilu; plamen in barve samo iz modela", () => {
  const m = meta("plamenska"), S = m.sidra.plamenska, k = m.merila.plamenska, G = m.gorilnik;
  // gorilnik Ø 13 × 150 mm, podnožje Ø 90 mm; ortografska kamera: navpično 0,9 enote/mm
  assert.deepEqual([G.cev, G.visina, G.podnozje], [13, 150, 90]);
  assert.ok(Math.abs(S.podnozje[1] - S.ustje[1] - G.visina * k) < 0.05, "višina gorilnika");
  assert.ok(Math.abs(m.merila.vodoravno - k / Math.cos((m.merila.visinaKamere.plamenska * Math.PI) / 180)) < 1e-4);
  // zračna odprtina: odprti delež ploščine pri zasuku obroča (presek dveh krogov Ø 7 mm) = model (0, ½, 1)
  for (const [ime, f] of [["zrak0", 0], ["zrak05", 0.5], ["zrak1", 1]]) assert.ok(Math.abs(G.odprtost[ime] - f) < 0.002, `${ime}: ${G.odprtost[ime]}`);
  // zanka Ø 3 mm iz žice Ø 0,5 mm, 40 mm nad ustjem: v plamenu pri vsaki odprtosti in nad notranjim stožcem
  assert.deepEqual([m.zanka.premer, m.zanka.zica], [3, 0.5]);
  assert.ok(Math.abs(S.ustje[1] - S.zankaPlamen[1] - m.zanka.nadUstjem * k) < 0.05);
  for (const z of [0, 0.5, 1]) {
    const F = oblikaPlamena(z);
    assert.ok(m.zanka.nadUstjem < F.H * 0.8 && m.zanka.nadUstjem > F.stozec, `zanka v plamenu pri zrak = ${z}`);
    assert.ok(Math.abs(m.zanka.x) < F.W / 2);
  }
  // oblika plamena je ista kot v risbi (lab-reakcije.js, 1 cm = 10 enot)
  const src = fs.readFileSync("public/sim/lab-reakcije.js", "utf8");
  assert.match(src, /const Hf = \(12 - 4 \* z\) \* S, Wf = \(2\.4 - 0\.6 \* z\) \* S;/);
  assert.match(src, /const hc = \(2\.5 \+ \(1 - z\) \* 2\) \* S;/);
  for (const z of [0.5, 1]) assert.deepEqual([oblikaPlamena(z).H, oblikaPlamena(z).W, oblikaPlamena(z).stozec], [(12 - 4 * z) * 10, (2.4 - 0.6 * z) * 10, (2.5 + (1 - z) * 2) * 10]);
  assert.equal(oblikaPlamena(0).stozec, 0, "svetel plamen nima notranjega stožca");
  // HCl na urnem steklu: 2 mL v krogelni kapici V = πh²(3R − h)/3
  const H = m.hcl;
  assert.ok(Math.abs((Math.PI * H.gladinaMm ** 2 * (3 * H.Ri - H.gladinaMm)) / 3 - H.V * 1000) < 2, "gladina zaokrožena na µm");
  assert.ok(H.polmer < m.urnoSteklo.premer / 2 - 5, "HCl ne sega do roba");
  // barve plamena iz modela: saje le pri zaprti in pol odprti odprtini, sol iz črt in pasov (CIE 1931)
  assert.equal(barvePlamena({ zrak: 1 }).saje, null);
  assert.ok(barvePlamena({ zrak: 0 }).sajeA > barvePlamena({ zrak: 0.5 }).sajeA);
  for (const el of Object.keys(VZORCI)) {
    const zanka = { [el]: 1 }, c = barvaSpektra(spekterSoli(zanka));
    assert.deepEqual(barvePlamena({ zrak: 1, vPlamenu: true, zanka }).sol, nasici(c.rgb, c.Y / 10), el);
  }
  const na = barvePlamena({ zrak: 1, vPlamenu: true, zanka: { Na: 1 } }).sol, cu = barvePlamena({ zrak: 1, vPlamenu: true, zanka: { Cu: 1 } }).sol;
  assert.ok(na[0] > 200 && na[1] > 120 && na[2] < 40, `natrij rumen: ${na}`);
  assert.ok(cu[1] > 150 && cu[0] < 60, `baker modro zelen: ${cu}`);
  // skozi kobaltovo steklo natrij ni rumen: kot v modelu (barva() z modrim plamenom) rožnato vijoličen
  const nk = barvePlamena({ zrak: 1, vPlamenu: true, zanka: { Na: 1 }, steklo: true }).sol;
  assert.ok(nk[2] > 150 && nk[1] < 0.6 * nk[0], `natrij skozi kobaltovo steklo: ${nk}`);
  const sp = spekterPlamena(1), b = barvePlamena({ zrak: 1 });
  assert.deepEqual(b.modri, barvaSpektra(sp.filter((q) => q.vir === "plamen")).rgb);
  // kobaltovo steklo zadrži rumeno: prepušča malo svetlobe, modro; žareča žica je oranžna
  const kb = kobaltovoSteklo();
  assert.ok(kb.T < 0.06 && kb.rgb[2] > kb.rgb[0] && kb.rgb[1] < 5);
  const zr = zarenje();
  assert.ok(zr[0] === 255 && zr[1] > zr[2]);
  // sol na urnem steklu: vsak vzorec, ki ga poskus ponudi (tudi neznani), ima barvo; CuCl₂ je modro zelen, drugi beli
  const B = new PlamenBench({ seed: 3 });
  for (const [id, V] of Object.entries(B.vzorci)) {
    const c = barvaSoli(V.sestava);
    if ("Cu" in V.sestava) assert.deepEqual(c, [95, 179, 160], id);
    else assert.equal(c, null, id);
  }
  // okno spektroskopa ne prekrije plamena ali gorilnika in je v oknu
  const [sx, sy] = SPEKTROSKOP_FOTO;
  assert.ok(sx > S.ustje[0] + oblikaPlamena(0).W * m.merila.vodoravno && sx + 232 <= OKNA_PLAMENSKA.plamenska[2] && sy >= 0);
  // plamena v izrisu ni (nobenega svetila), sol je v izrisu nevtralno bela
  const py = fs.readFileSync("scripts/lab-foto/prizor_plamenska.py", "utf8");
  assert.doesNotMatch(py, /svetilo\(/);
  assert.match(py, /snov\("sol-bela", \((0\.\d+), \1, \1\)/);
});

test("CO₂: bučka na tehtnici, zamašek s cevko in apnica v merilu; gladina, pena, sode in motnost iz modela", () => {
  const m = meta("co2"), S = m.sidra.co2, k = m.merila.co2, F = m.bucka, E = m.epruveta;
  assert.deepEqual(OKNA_CO2.co2, [0, 0, 400, 300]);
  assert.ok(Math.abs(m.merila.vodoravno - k / Math.cos((m.merila.visinaKamere.co2 * Math.PI) / 180)) < 1e-4);
  // bučka 100 mL (ISO 1773, h 105 mm) stoji na tehtalni plošči; ortografska kamera: navpično 1 enota/mm
  assert.equal(F.visina, 105);
  assert.ok(Math.abs(S.pult - S.buckaDno[1] - (m.tehtnica.panZ + F.dno) * k) < 0.05, "dno bučke na plošči tehtnice");
  assert.ok(Math.abs(S.buckaDno[1] - S.buckaVrh[1] - (F.visina - F.dno) * k) < 0.05);
  // gladina: tabela V(h) prave notranje oblike narašča; »polna« slika pokrije vso tekočino, ki jo poskus dovoli (≤ 100 mL + šum valja)
  const T = F.VodH;
  for (let i = 1; i < T.length; i++) assert.ok(T[i][1] > T[i - 1][1] && T[i][0] > T[i - 1][0]);
  assert.ok(visinaIzProstornine(T, 101.5) < F.polnaMm, "101,5 mL je pod gladino polne slike");
  assert.ok(F.polnaMm < (S.buckaDno[1] - S.zamasek[1]) / k, "polna slika je pod zamaškom");
  // pena: tekočina + pena po isti tabeli, največ do vrha izrisane pene ali do zamaška
  assert.equal(visinaPene(F, 30, 0, null), visinaIzProstornine(T, 30));
  assert.ok(visinaPene(F, 30, 40, null) > visinaIzProstornine(T, 30));
  assert.equal(visinaPene(F, 60, 500, 91), 91);
  assert.equal(visinaPene(F, 60, 500, null), F.penaMm);
  // zamašek Ø 17/22 × 25 mm sedi v vratu (notranji Ø 22 − 2 · 1,3 mm) toliko globoko, kot ga vrat sprejme
  const Z = m.zamasek;
  assert.ok(Math.abs(Z.spodaj + ((Z.zgoraj - Z.spodaj) * Z.globina) / Z.visina - (22 - 2 * F.stena)) < 0.01);
  assert.ok(Math.abs(S.zamasek[1] - S.buckaVrh[1] - Z.globina * k) < 0.05);
  // epruveta 16 × 160 mm z 10 mL apnice (model: APNICA.V); konica cevke globoko pod gladino, nad dnom
  assert.deepEqual([E.premer, E.dolzina, E.V], [16, 160, APNICA.V * 1000]);
  assert.ok(Math.abs(E.gladinaMm - gladinaEpruvete(APNICA.V * 1000, E.premer, E.stena)) < 0.01);
  assert.ok(Math.abs(S.epruvetaDno - S.epruvetaGladina - E.gladinaMm * k) < 0.05);
  assert.ok(m.cevka.konicaMm > 5 && m.cevka.konicaMm < E.gladinaMm - 40, "mehurček gre skozi > 4 cm apnice");
  assert.ok(Math.abs(S.epruvetaDno - S.cevkaKonica[1] - m.cevka.konicaMm * k) < 0.05);
  assert.ok(m.cevka.zunaj < 2 * (E.premer / 2 - E.stena) - 6, "cevka se ne dotika sten epruvete");
  // kupček sode: 5 g pri nasipni gostoti 1,1 g/mL (stožec z zaobljenim vrhom, do 4 % manj); manjša masa = podobno telo
  const Sd = m.soda, Vk = (Math.PI * Sd.polmer ** 2 * Sd.visina) / 3;
  assert.ok(Math.abs(Vk - (Sd.masa / Sd.gostota) * 1000) < 2, `stožec ${Vk.toFixed(0)} mm³`);
  assert.ok(Math.abs(Sd.visina / Sd.polmer - Math.tan((Sd.nasip * Math.PI) / 180)) < 1e-3);
  assert.equal(meriloKupcka(5, 5), 1);
  assert.ok(Math.abs(meriloKupcka(0.625, 5) - 0.5) < 1e-12);
  assert.ok(Sd.polmer < 64 / 2 - 1.3 - 5, "kupček je na ravnem dnu");
  // zasloni: okni v ravnini sprednje plošče v pravem merilu; odčitek z decimalno vejico
  const [lz, dz, ls] = S.lcdTehtnica;
  assert.ok(Math.abs(dz[0] - lz[0] - m.zasloni.tehtnica[0] * m.merila.vodoravno) < 0.05 && Math.abs(ls[1] - lz[1] - m.zasloni.tehtnica[1] * k) < 0.05);
  assert.equal(zaslon(103.456, 2), "103,46");
  assert.equal(zaslon(0, 1), "0,0");
  // barve tekočin: le za tekočine iz modela; klorovodikova kislina in voda sta brezbarvni
  for (const id of Object.keys(BARVE_TEKOCIN)) assert.ok(id in ACIDS || id === "mesanica", id);
  assert.equal(BARVE_TEKOCIN.hcl, undefined);
  assert.equal(BARVE_TEKOCIN.voda, undefined);
  // apnica se pomotni iz modela (CaCO₃), ko gre CO₂ skozi cevko; z vodo v epruveti ne
  const B = new Co2Bench({ seed: 5 });
  B.setStopper("cevka"); B.pour("kis", 30); B.addSoda(1); B.step(20);
  assert.ok(B.milky() > 0.3 && B.events.some((e) => e.type === "motna"));
  // izris: brez plamena (svetil), tekočine brezbarvne, zasloni prazni (besedilo nariše aplikacija)
  const py = fs.readFileSync("scripts/lab-foto/prizor_co2.py", "utf8");
  assert.doesNotMatch(py, /svetilo\(/);
  assert.doesNotMatch(py, /steklo\("[^"]*", [^)]*barva=/);
  assert.match(fs.readFileSync("scripts/lab-foto/lab_prizori.py", "utf8"), /PRIZORI\["co2"\] = __import__\("prizor_co2"\)\.co2/);
});

test("prevodnost: vsaka snov iz modela ima sloj, sponki 6 cm narazen, celica v čaši ima K iz modela", () => {
  const m = meta("prevodnost"), K = m.sidra.prevodnost, V = m.snovi;
  for (const [id, mat] of Object.entries(MATERIALI)) {
    if (mat.tekocina) assert.ok(V.tekocine.includes(id), `${id}: tekočina`);
    else assert.ok(V.trdne.includes(id) && m.sloji[`vzorec-${id}`], `${id}: sloj vzorca`);
  }
  assert.equal(V.trdne.length + V.tekocine.length, Object.keys(MATERIALI).length);
  for (const n of ["vzorec-tekocina", "sponke-tekocina", "magnet-privlaci", "magnet-blizu", "gumb-200m", "gumb-10"]) assert.ok(m.sloji[n], n);
  for (const n of ["zarnica", "led"]) assert.ok(m.sloji[`ind-${n}`] && m.sloji[`ind-${n}-sveti`], `lučka ${n} in njen sveteči sloj`);
  // kos snovi med sponkama je dolg 6 cm (model: R = ρ · 0,06 m / S); kamera ortografska, stični točki na isti višini
  assert.equal(V.razmikMm, 60);
  assert.ok(Math.abs(K.stikD[0] - K.stikL[0] - 60 * m.merila.prevodnost) < 0.01 && K.stikD[1] === K.stikL[1]);
  // žice in mina v izrisu imajo premer iz modela: R(baker) = ρ · 0,06 / (π · (d/2)²)
  const R = (rho, d) => (rho * 0.06) / (Math.PI * (d / 2000) ** 2);
  assert.ok(Math.abs(MATERIALI.baker.R / R(1.68e-8, V.debelina.baker) - 1) < 1e-9);
  assert.ok(Math.abs(MATERIALI.grafit.R / R(3e-5, V.debelina.grafit) - 1) < 1e-9);
  // ploščici: razmik 30 mm, potopljeni sirina × (gladina − dno ploščice) = 2 cm × 3 cm → K = d/A = 50 m⁻¹ kot v modelu
  const c = V.casa, A = (c.sirina / 1000) * ((c.gladinaMm - c.nad_dnom) / 1000);
  assert.ok(Math.abs(c.razmik / 1000 / A - TESTER.K) < 1e-9, `K = ${c.razmik / 1000 / A}`);
  for (const k of ["potopL", "potopD", "amLcd"]) assert.equal(K[k].length, 3, k);
  assert.ok(K.vzorec[1] < OKNA_PREVODNOST.prevodnost[3] && K.am[1] + 25 < OKNA_PREVODNOST.prevodnost[3]);
});

test("prevodnost: vodniki sklenejo krog s pravo polariteto (+ → ampermeter → lučka → desna sponka, leva sponka → −)", () => {
  const m = meta("prevodnost");
  const konca = { plus: "B+", minus: "B-", ind: "Lizh", AmA: "A+", A10: "A+", ACOM: "A-" };
  for (const am of [false, true]) for (const obm of ["200m", "10"]) for (const tek of [false, true]) {
    const v = vodnikiPrevodnosti(am, obm, tek);
    const g = {};
    const dodaj = (a, b) => ((g[a] ||= new Set()).add(b), (g[b] ||= new Set()).add(a));
    for (const ime of v) {
      assert.ok(m.sloji[`vod-${ime}`], `manjka sloj vodnika ${ime}`);
      const [a, b] = ime.split("-");
      if (b === "trdno" || b === "tekocina") dodaj(konca[a], a === "minus" ? "S-L" : "S-D");
      else dodaj(konca[a], b === "ind" ? "Lvh" : konca[b]);
    }
    dodaj("Lvh", "Lizh"); dodaj("S-L", "S-D"); dodaj("B+", "B-"); // lučka, snov med sponkama, baterija
    if (am) dodaj("A+", "A-");
    // ena sama zanka: vsako vozlišče ima dva soseda
    for (const [k, n] of Object.entries(g)) assert.equal(n.size, 2, `${am}/${obm}/${tek}: ${k}`);
    if (am) assert.ok(v.includes(obm === "10" ? "plus-A10" : "plus-AmA") && v.includes("ACOM-ind"), "tok vstopi v ampermeter skozi mA ali 10 A in izstopi iz COM");
    assert.equal(v.filter((x) => x.includes(tek ? "tekocina" : "trdno")).length, 2);
  }
  for (const [ime, d] of Object.entries(m.vodniki)) assert.equal(d.barva, /^(minus|ACOM)-/.test(ime) ? "crna" : "rdeca", ime);
});

test("prevodnost: svetenje in mehurčki iz modela, ne iz slike", () => {
  assert.equal(prosojnostSvetenja(0), 0);
  assert.equal(prosojnostSvetenja(1), 1);
  assert.equal(prosojnostSvetenja(1.5), 1);
  assert.ok(Math.abs(prosojnostSvetenja(0.5) - 0.5 ** (1 / 2.2)) < 1e-12);
  // vidni prag modela (žarnica 3 %, LED 0,25 %) da viden, a šibek sij
  for (const b of [0.03, 0.0025]) assert.ok(prosojnostSvetenja(b) > 0.05 && prosojnostSvetenja(b) < 0.25);
  assert.equal(prosojnostMehurckov(0.5e-3), 0);
  assert.ok(Math.abs(prosojnostMehurckov(0.2) - 1) < 1e-12);
  // slana voda z LED (nekaj mA): mehurčki so vidni; z žarnico jih je več
  const led = tester("slana1", "led"), zar = tester("slana20", "zarnica");
  assert.ok(led.mehurcki && prosojnostMehurckov(led.I) > 0.25 && prosojnostMehurckov(zar.I) > prosojnostMehurckov(led.I));
  assert.ok(!tester("destilirana", "zarnica").mehurcki);
  // žarnica: »ne sveti« je brez žareče nitke, »sveti šibko« (grafit, slana voda 20 %) pa je jasno viden (pregled 22. 12.: prej 0,28 in komaj opazno)
  for (const id of ["grafit", "slana20"]) {
    const t = tester(id, "zarnica");
    assert.equal(t.stanje, "sibko", id);
    assert.ok(prosojnostNitke(t.b, t.stanje) > 0.6, id);
  }
  const ne = tester("slana5", "zarnica");
  assert.equal(ne.stanje, "ne");
  assert.equal(prosojnostNitke(ne.b, ne.stanje), 0);
});

test("zasloni na fotografiji: pH 13,70 in štoparica nad 100 s ostaneta na zaslonu (prej je prva števka padla na okvir: 3,70)", () => {
  const sirina = (txt, v) => txt.length * 0.6 * v; // pisava s stalno širino znaka
  const [w, hh] = meta("ph").zaslon;
  assert.ok(sirina("13,70", hh * velikostStevilk("13,70", w - 17, hh, 0.7)) <= w - 13 - 3);
  const [ws, hs] = meta("co2").zasloni.stoparica;
  for (const txt of ["9,9", "180,0", "1000,0"]) assert.ok(sirina(txt, hs * velikostStevilk(txt, ws - 13, hs, 0.72)) <= ws - 9 - 3, txt);
});

test("ph: mleko in zobna pasta sta v čaši neprosojna, čeprav sta v ozki epruveti le motna", () => {
  const m = meta("ph"), D = 2 * m.casa.notranjiPolmer, d = m.epruveta.premer - 2 * m.epruveta.stena;
  assert.ok(D / d > 3 && D / d < 7, `razmerje ${D / d}`);
  assert.ok(motnostCase(PH_VZORCI.mleko.a, D, d) > 0.95 && motnostCase(PH_VZORCI.pasta.a, D, d) > 0.9);
  assert.equal(motnostCase(0, D, d), 0);
});

test("plamenska: baker skozi kobaltovo steklo je moder, svetel plamen je viden tudi za steklom, šibki plameni so bledi", () => {
  assert.equal(imeBarve(barvaSpektra([{ l: 465, I: 1, w: 0 }]).xyz), "modra");
  assert.match(imeBarve(barvaSpektra(spekterSoli({ Cu: 1 }), { steklo: true }).xyz), /modra$/);
  assert.match(imeBarve(barvaSpektra(spekterSoli({ K: 1 })).xyz), /vijolična$/);
  const brez = barvePlamena({ zrak: 0 }), za = barvePlamena({ zrak: 0, steklo: true });
  assert.ok(za.sajeA === brez.sajeA && za.sajeA > 0.5, `saje za steklom ${za.sajeA}`);
  assert.equal(jakostSoli(11.6), 1);
  assert.ok(jakostSoli(0.018) > 0.4 && jakostSoli(0.018) < 0.6);
});

test("kovine: brizga, posodi in kovina v merilu; bat, barve in količina kovine samo iz modela", () => {
  const m = meta("kovine"), S = m.sidra.kovine, k = m.merila.kovine, kx = m.merila.vodoravno.kovine, Bz = m.brizga;
  // brizga 100 mL: 1 mL = 1,5 mm, notranji premer iz tega (π r² · 1,5 mm = 1 mL), bat izpade pri 110 mL kot v modelu
  assert.equal(POSODA_K.brizga, 100);
  assert.ok(Math.abs((Math.PI * (Bz.notranji / 2) ** 2 * Bz.mmNaML) / 1000 - 1) < 0.003, "prerez valja");
  assert.ok(Math.abs(Bz.izpadeML - POSODA_K.izpade) < 0.5, `izpade ${Bz.izpadeML}`);
  assert.ok(Math.abs(S.brizga.x100 - S.brizga.x0 - 100 * Bz.mmNaML * kx) < 0.01, "lestvica 0–100 mL");
  assert.ok(S.brizga.x100 < S.brizga.obroc && S.brizga.obroc < S.brizga.konec, "100 mL pred prijemko");
  assert.ok(Bz.bat.r < Bz.notranji / 2 && Bz.bat.dolzina >= Bz.dolzina, "bat v valju");
  // posodi: erlenmajerica DIN ISO 1773 in nizka čaša 100 mL, obe s 50 mL iz modela; izris je pri gladini modela
  assert.deepEqual([m.bucka.premer, m.bucka.visina, m.casa.premer, m.casa.visina], [64, 105, 50, 70]);
  assert.ok(Math.abs(S.buckaDno - S.buckaVrh - (105 - m.bucka.dno) * k) < 0.05);
  for (const B of [m.bucka, m.casa]) {
    assert.equal(B.V, POSODA_K.V);
    assert.ok(Math.abs(visinaIzProstornine(B.VodH, POSODA_K.V) - B.gladinaMm) < 0.01, `gladina ${B.gladinaMm}`);
    assert.equal(B.lref, 40, "barvaRaztopine(c, 4): 4 cm");
  }
  // čaša: valj z notranjim polmerom do te višine ima malo več kot 50 mL (zaobljeno dno)
  const vc = (Math.PI * m.casa.notranjiPolmer ** 2 * m.casa.gladinaMm) / 1000;
  assert.ok(vc > 50 && vc < 53, `čaša ${vc}`);
  // kovina: zvit Mg trak (0,5 g = 480 mm), trak, 21 zrnc Ø 3 mm, kupček 0,5 g Mg; vse mase modela gredo v izris
  const K = m.kovina, Z = K.zvitek;
  assert.ok(Math.abs(Z.zavoji * Math.hypot(2 * Math.PI * Z.R, (Z.x1 - Z.x0) / Z.zavoji) - Z.L) < 0.5, "dolžina vijačnice");
  assert.ok(Math.abs(prikazKovine("Mg", "trak", 0.5, K).L - 0.5 / (1.738 * 0.3 * 0.02) * 10) < 1e-9);
  assert.ok(Math.abs(prikazKovine("Mg", "trak", 0.05, K).L - 47.9) < 0.1, "5 cm traku za 0,05 g");
  assert.ok(Math.abs(K.prah.V - (0.5 / 1.738 / 0.5) * 1000) < 0.5, "prostornina kupčka");
  assert.equal(K.zrnca.lege.length, K.zrnca.N);
  for (const kov of ["Mg", "Zn", "Fe", "Cu"]) for (const mm of MASE) {
    const t = prikazKovine(kov, "trak", mm, K), z = prikazKovine(kov, "granule", mm, K), p = prikazKovine(kov, "prah", mm, K);
    assert.ok(t.f <= 1 + 1e-9 && t.f > 0, `${kov} ${mm} g trak ${t.L}`);
    assert.ok(z.n <= K.zrnca.N && z.k >= 1, `${kov} ${mm} g zrnca ${z.n}`);
    assert.ok(p.sc <= 1 + 1e-9 && p.sc > 0.2, `${kov} ${mm} g prah ${p.sc}`);
    assert.equal(t.obl, kov === "Mg" ? "zvitek" : "trak");
  }
  assert.ok(Object.keys(OBLIKE).every((o) => ["trak", "granule", "prah"].includes(o)));
  // trak v modelu ima debelino 0,2 mm (Mg) in 0,25 mm (drugi): ista kot v izrisu
  assert.ok(Math.abs(OBLIKE.trak.a(KOVINE.Mg) - 2 / (Z.d / 10 * KOVINE.Mg.rho)) < 1e-9 && Math.abs(OBLIKE.trak.a(KOVINE.Zn) - 2 / (K.trak.d / 10 * KOVINE.Zn.rho)) < 1e-9);
  // barva kovine F0: baker rdečkast, železo najtemnejše, izris je bela kovina
  assert.ok(F0.Cu[0] > F0.Cu[2] + 40 && F0.Fe[1] < F0.Mg[1] && F0.Zn[2] > F0.Zn[0]);
  const py = fs.readFileSync("scripts/lab-foto/prizor_kovine.py", "utf8");
  assert.match(py, /kovina\("kov-bela-gl", \(1, 1, 1\)/);
  assert.doesNotMatch(py, /steklo\("[^"]*", [^)]*barva=/, "tekočine v izrisu so brezbarvne");
  // okni povečave ne prekrijeta brizge in bučke
  const [, dy, , dh] = OKNA_KOVINE.dno, [lx, ly] = OKNA_KOVINE.lupa;
  assert.ok(dy + dh < S.brizga.vrh && ly > S.brizga.dno && lx > S.os + (m.bucka.premer / 2) * kx);
  // model: bat se premakne za prostornino plina (Mg v HCl), sloji imajo kovino za vse štiri oblike in obe posodi
  const B = new KovineBench({ seed: 4 });
  B.ocala = true; B.nalij("HCl", 1); B.dodaj("Mg", "trak", 0.05); B.step(120);
  assert.ok(B.Vbrizga() > 40 && B.Vbrizga() < 60, `V(H₂) ${B.Vbrizga()}`);
  for (const pos of ["bucka", "casa"]) for (const o of ["zvitek", "trak", "zrnca", "prah"]) for (const pre of ["k", "dno"]) {
    assert.ok(m.sloji[`${pre}-${pos}-${o}`], `${pre}-${pos}-${o}`);
    if (o !== "prah") assert.ok(m.sloji[`${pre}-${pos}-${o}-id`]?.brezIzgub, `${pre}-${pos}-${o}-id brez izgub`);
    assert.equal(K.obseg[`${pre}-${pos}-${o}`].length, 3);
  }
});

test("galvanski člen: čaši, elektrodi in merilnika v merilu; vezava in polariteta vodnikov za vse kombinacije mostu, porabnika in polaritete", () => {
  const m = meta("galvanski"), S = m.sidra.galvanski, k = m.merila.galvanski, a = (m.merila.visinaKamere.galvanski * Math.PI) / 180, kz = k * Math.cos(a), E = m.elektroda, C = m.casa;
  assert.deepEqual(OKNA_GALVANSKI.galvanski, [0, 0, 400, 346]);
  // čaša 100 mL (ISO 3819: Ø 50 × 70 mm), gladina 39 mm nad dnom; ortografska kamera 28°: vodoravno k, navpično k·cos 28° na mm
  assert.deepEqual([C.premer, C.visina], [50, 70]);
  assert.ok(Math.abs(S.merilo20[1] - S.merilo20[0] - 20 * k) < 0.05, "merilo 2 cm");
  assert.ok(Math.abs(S.dnoL[1] - S.casaVrh[1] - (C.visina - C.dno) * kz) < 0.05, "višina čaše");
  assert.ok(Math.abs(S.dnoL[1] - S.gladinaL[1] - C.gladinaMm * kz) < 0.05, "gladina");
  assert.ok(Math.abs(C.gladinaMm - 39) <= 1, "gladina kot v risbi: 4,1 cm nad pultom, z dnom 2 mm");
  assert.ok(Math.abs(S.casaD[0] - S.casaL[0] - m.premikD) < 0.01, "desna čaša je leva, premaknjena za premikD");
  assert.equal(C.lref, 50, "Beer–Lambert: referenčna debelina sloja je pot 5 cm iz motorja");
  assert.match(fs.readFileSync("public/sim/lab-elektrokemija.js", "utf8"), /barvaRaztopine\(SOLI\[b\.sol\]\.ion === "Cu" \? \{ Cu: b\.c \} : SOLI\[b\.sol\]\.ion === "Fe" \? \{ Fe: b\.c \} : \{\}, 5\)/);
  // elektroda 1,5 × 9 cm kot v risbi: stoji na dnu, naslonjena na zadnji rob, spodnji del je v raztopini
  assert.deepEqual([E.w, E.l], [15, 90]);
  assert.ok(Math.abs(S.elDesno - S.elLevo - E.w * k) < 0.05);
  const ny = E.y0 + E.l * Math.sin((E.nagib * Math.PI) / 180), nz = E.l * Math.cos((E.nagib * Math.PI) / 180);
  assert.ok(nz > C.visina && ny < C.premer, "vrh elektrode gleda iz čaše");
  const robT = (C.visina - C.dno) / Math.cos((E.nagib * Math.PI) / 180), robY = E.y0 + robT * Math.sin((E.nagib * Math.PI) / 180);
  assert.ok(Math.abs(robY - (C.premer / 2 - C.stena)) < 1.5, `naslon na rob čaše: y = ${robY.toFixed(1)} mm`);
  assert.ok(S.elL[1] < S.casaVrh[1] && S.elGladinaL[1] < S.elDnoL[1]);
  assert.ok(Math.abs(S.elD[0] - S.elL[0] - m.premikD) < 0.01);
  // vsaka kovina modela ima obrušen in neobrušen sloj, vsak most svoj sloj, masko potopljenega dela in pot svetlobe
  assert.deepEqual([...m.kovine].sort(), Object.keys(KOVINE).sort());
  for (const kov of Object.keys(KOVINE)) for (const o of [true, false]) assert.ok(m.sloji[elektrodaSloj(kov, o)], elektrodaSloj(kov, o));
  for (const sloj of ["debelina", "el-potop", "el-pot"]) assert.ok(m.sloji[sloj].brezIzgub, `${sloj} brez izgub`);
  // raztopine: brezbarvne razen Cu²⁺ in Fe²⁺, barva iz modela; v izrisu tekočina ni obarvana
  for (const v of Object.values(SOLI)) {
    const c = barvaRaztopine({ [v.ion]: 1 }, 5);
    assert.equal(Math.min(...c) < 200, ["Cu", "Fe"].includes(v.ion), v.formula);
  }
  assert.doesNotMatch(fs.readFileSync("scripts/lab-foto/prizor_galvanski.py", "utf8"), /steklo\("[^"]*", [^)]*barva=/);
  // upori: barvne kode IEC 60062 iz imena bremena
  for (const [id, [d1, d2, e, tol]] of Object.entries(m.upornik.kode)) {
    assert.equal((d1 * 10 + d2) * 10 ** e, BREME[id].R, id);
    assert.equal(tol, "zlata");
  }
  // zaslona obeh merilnikov: širina 52 mm v merilu
  for (const z of [S.vmLcd, S.amLcd]) assert.ok(Math.abs(z[1][0] - z[0][0] - m.zasloni.vm[0] * k) < 0.05);
  // vezava: preveri graf in smer toka za vsak most, porabnik in lego rdečega vodnika; odčitka morata imeti isti predznak
  let n = 0;
  for (const most of ["brez", "papir", "suh", "ucev"]) for (const breme of Object.keys(BREME)) for (const rdeca of [0, 1]) {
    const v = vodnikiGalvanski(rdeca, breme), kje = `${most}/${breme}/rdeči ${rdeca ? "desno" : "levo"}`;
    n++;
    for (const ime of v) {
      assert.ok(m.sloji[`vod-${ime}`], `${kje}: manjka vod-${ime}`);
      assert.equal(m.vodniki[ime].barva, ime.split("-")[2], ime);
    }
    const plus = "LD"[rdeca], minus = "LD"[1 - rdeca];
    assert.deepEqual(v.filter((x) => x.startsWith("vm")).sort(), [`vm-${plus}-rdeca`, `vm-${minus}-crna`].sort(), `${kje}: voltmeter V na rdeči, COM na črni elektrodi`);
    const br = v.filter((x) => x.startsWith("br"));
    if (breme === "brez") assert.equal(br.length, 0, kje);
    else {
      assert.equal(br.length, 3, kje);
      // sledi toku od rdeče elektrode: levi vodnik gre na porabnik, desni na ampermeter; rdeč vtič je v mA, črn v COM
      const konca = br.map((x) => { const [, d, b] = x.split("-"), A = b === "rdeca" ? "mA" : "COM"; return d === "L" ? ["L", "R1"] : d === "am" ? ["R2", A] : ["D", A]; });
      const pot = [plus], notranje = { R1: "R2", R2: "R1", mA: "COM", COM: "mA" }, ost = [...konca];
      while (ost.length) {
        const zadnji = pot.at(-1), i = ost.findIndex((q) => q.includes(zadnji));
        assert.ok(i >= 0, `${kje}: krog je prekinjen pri ${zadnji}`);
        const q = ost.splice(i, 1)[0], dr = q[0] === zadnji ? q[1] : q[0];
        pot.push(dr);
        if (notranje[dr]) pot.push(notranje[dr]);
      }
      assert.equal(pot.at(-1), minus, `${kje}: tok konča na črni elektrodi (${pot})`);
      assert.equal(pot.indexOf("COM"), pot.indexOf("mA") + 1, `${kje}: tok vstopi v mA in izstopi iz COM (${pot})`);
      assert.ok(m.sloji[`br-${breme}`] && m.sloji.porabnik && m.sloji.am, kje);
    }
    // predznak v modelu: rdeči na bakru pozitivno, na cinku negativno, tok ima isti predznak
    if (most === "ucev" && ["brez", "R1k"].includes(breme)) {
      const B = new GalvanBench({ seed: 5 });
      B.obrusi(0); B.obrusi(1); B.most = most; B.breme = breme; B.rdeca = rdeca; B.step(1);
      assert.equal(Math.sign(B.readV().value), rdeca ? 1 : -1, kje);
      if (breme !== "brez") assert.equal(Math.sign(parseFloat(B.readA().text)), rdeca ? 1 : -1, kje);
    }
    if (most !== "brez") for (const sloj of [`most-${most}`, `potop-${siceVrsta(most)}`, `pot-${siceVrsta(most)}`]) assert.ok(m.sloji[sloj], sloj);
  }
  assert.equal(n, 4 * Object.keys(BREME).length * 2);
  // vodniki nimajo kolen (polmer krivine ≥ 13 mm) in ne prekrijejo zaslonov merilnikov
  for (const [ime, d] of Object.entries(m.vodniki)) {
    assert.ok(d.polmer >= 13, `${ime}: ${d.polmer} mm`);
    const s = m.sloji[`vod-${ime}`];
    assert.ok(s.y > S.amLcd[2][1] || s.x > S.amLcd[1][0], `${ime} ne sega na zaslon ampermetra`);
  }
  for (const r of ["2", "20"]) assert.ok(m.sloji[`vm-${r}`]);
  for (const r of ["20m", "200m"]) assert.ok(m.sloji[`am-${r}`]);
  // svetlost LED raste s tokom, predznak odčitka je ne spremeni
  assert.ok(svetlostLed(1e-4) < 0.3 && svetlostLed(1e-3) > 0.6 && svetlostLed(2e-3) === 1);
  assert.equal(svetlostLed(-1e-3), svetlostLed(1e-3));
  // napisa pod čašama sta v oknu
  assert.ok(S.casaL[1] + 25 < 346);
});

test("slina: kopeli, epruvete, termometri in ploščica v merilu; vsaka vdolbina je pod svojo epruveto", () => {
  const m = meta("slina"), S = m.sidra.slina, P = m.sidra.ploscica, k = m.merila.slina, kp = m.merila.ploscica;
  const rad = (x) => (x * Math.PI) / 180, blizu = (a, b, e, kaj) => assert.ok(Math.abs(a - b) <= e, `${kaj}: ${a} ≠ ${b}`);
  const kv = k * Math.cos(rad(m.merila.visinaKamere.slina)); // navpično merilo pri kameri 33°
  // šest epruvet v vrstnem redu modela, termometri kažejo temperature iz modela (prekuhana slina in kontrola 37 °C)
  assert.deepEqual(m.kopel.temperature, EPRUVETE.map((e) => e.T));
  for (const n of ["kopeli", "epruveteDno", "epruveteVrh", "gladina5", "gladina6", "termometri"]) assert.equal(S[n].length, EPRUVETE.length, n);
  assert.equal(P.vdolbine.length, EPRUVETE.length);
  // čaša 100 mL Ø 50 × 70 mm (ISO 3819), epruveta 16 × 160 mm; razmik osi 58 mm, čaše se ne prekrivajo
  assert.equal(m.epruveta.premer, 16); assert.equal(m.epruveta.dolzina, 160);
  for (let i = 1; i < 6; i++) blizu(S.kopeli[i][0] - S.kopeli[i - 1][0], 58 * k, 0.01, "razmik čaš");
  assert.ok(58 > m.kopel.premer);
  // vdolbina je točno pod čašo (en napis za oboje), Ø 21 mm × 7 mm, razmik večji od vdolbine
  P.vdolbine.forEach(([x], i) => blizu(x, S.kopeli[i][0], 0.05, `vdolbina ${i}`));
  assert.equal(m.ploscica.vdolbina, 21);
  assert.ok(m.ploscica.razmikX > m.ploscica.vdolbina + 5);
  blizu((P.ploscica[1][0] - P.ploscica[0][0]) / kp, m.ploscica.sirina, 0.01, "širina ploščice");
  blizu(P.merilo10[1] - P.merilo10[0], 10 * kp, 0.01, "merilo 1 cm"); blizu(S.merilo20[1] - S.merilo20[0], 20 * k, 0.01, "merilo 2 cm");
  // rezultat je na telefonu (slika široka ~300 px) velik vsaj 18 px, napisi vsaj 11 px
  assert.ok((2 * m.kaplja.r * kp * 300) / 400 >= 18, "premer kapljice na telefonu");
  assert.ok((PISAVA_SLINA * 300) / 400 >= 11);
  // okni se ne prekrivata; napis je pod čašami in še v zgornjem oknu
  const [, y, , h] = OKNA_SLINA.slina, [, py, , ph] = OKNA_SLINA.ploscica;
  assert.ok(y + h < py && py + ph + 2 * (PISAVA_SLINA + 2) <= VISINA_SLINA, "pod ploščico je prostor za dve vrstici razlage");
  assert.ok(S.pult + 17 + 3 < y + h, "napis v oknu");
  // prostornina: 5 mL škrobovice, po dodani slini 6 mL (polkrogla + valj), gladina po osi epruvete, nagnjene nazaj
  const ri = m.epruveta.premer / 2 - m.epruveta.stena;
  m.epruveta.V.forEach((V, i) => {
    const hh = m.epruveta.gladinaMm[i];
    blizu((Math.PI * ri * ri * (hh - ri) + (2 / 3) * Math.PI * ri ** 3) / 1000, V, 0.005, `${V} mL`);
  });
  assert.deepEqual(m.epruveta.V, [5, 6]);
  // škrobovica je vsa pod gladino kopeli (ima temperaturo kopeli)
  assert.ok(m.epruveta.gladinaMm[1] < m.kopel.gladinaMm);
  // termometer: vrh stolpca je linearen v T (projekcija je linearna, vsi termometri imajo isto lego)
  const T = m.kopel.temperature, yT = S.termometri.map(([, v]) => v), nakl = (yT[0] - yT[4]) / 70;
  T.forEach((t, i) => blizu(yT[0] - yT[i], nakl * t, 0.02, `termometer ${t} °C`));
  assert.ok(nakl > 0.9 * m.termometer.mmNaK * kv && nakl <= m.termometer.mmNaK * k, `${nakl} enote/°C`);
});

test("slina: motnost, barva kapljic in čas samo iz modela", () => {
  const m = meta("slina");
  for (const n of ["slina", "slina-5-5", "slina-6-0", "slina-6-1", "slina-6-5", "slina-ploscica", "slina-kaplje-debelina", "slina-kaplje-odsev"]) assert.ok(m.sloji[n], n);
  assert.ok(m.sloji["slina-kaplje-debelina"].brezIzgub);
  // kapljica: pri referenčni debelini je barva iz modela (vse štiri stopnje jodovice), pred prvo meritvijo rumeno rjava
  for (const [, , rgb] of JOD_STOPNJE) rgb.forEach((c) => assert.ok(Math.abs(255 * Math.exp(-1) ** eksponent(c) - Math.max(c, 1)) <= 1.5, `${rgb}`));
  assert.deepEqual(barvaKapljice(null, 0), JOD_STOPNJE[3][2]);
  assert.ok(m.kaplja.V < 1.4 && m.kaplja.h < m.ploscica.globinaVdolbine, "kapljica ne teče čez rob");
  // prelivanje motnosti: 0, 1 in 5 % so čisti sloji, vmes je monotono in zvezno
  const d = (S) => deleziSkroba(S, m.skrob);
  assert.deepEqual(d(0), { a1: 0, a5: 0 }); assert.deepEqual(d(1), { a1: 1, a5: 0 });
  assert.ok(Math.abs(d(5).a5 - 1) < 1e-12);
  for (let S = 0.05, p = 0; S <= 5; S += 0.05) { const q = d(S).a1 + d(S).a5; assert.ok(q > p, `S = ${S}`); p = q; }
  // 1 % škrob po 7 min: pri 37 °C je bister in kapljica rumeno rjava, vse druge epruvete so motne
  const B = new SlinaBench({ seed: 3 });
  B.zacni(); B.step(420);
  const kap = B.vzorci(), i37 = EPRUVETE.findIndex((e) => e.id === "t37");
  B.tubes.forEach((u, i) => {
    if (i === i37) return assert.ok(d(u.S).a1 < 0.2, `37 °C bistra: ${d(u.S).a1}`);
    assert.ok(d(u.S).a1 > d(B.tubes[i37].S).a1 + 0.3, `${u.name} motna: ${d(u.S).a1}`);
  });
  assert.deepEqual(barvaKapljice(kap, i37), JOD_STOPNJE[3][2]);
  assert.deepEqual(barvaKapljice(kap, EPRUVETE.findIndex((e) => e.id === "kuh")), JOD_STOPNJE[0][2]);
  // 5 % škrob: po 5 min je tudi pri 37 °C še vse neprosojno
  const C = new SlinaBench({ seed: 3 });
  C.skrob = 5; C.zacni(); C.step(300);
  assert.ok(C.tubes.every((u) => d(u.S).a1 === 1));
  assert.equal(zapisCasa(306), "5:06"); assert.equal(zapisCasa(2400), "40:00");
  // v izrisu ni barve jodovice: kapljice so prozorne
  assert.match(fs.readFileSync("scripts/lab-foto/prizor_slina.py", "utf8"), /vrtenina\(f"kaplja\{i\}", list\(reversed\(top\)\), steklo\("gladina", N_VODA\)/);
});

test("energija: posodi, termometer in valj v merilu; za vsako stanje obstaja sloj", () => {
  const m = meta("energija"), S = m.sidra.energija, Q = m.sidra.vrh, ima = (n) => assert.ok(m.sloji[n], `manjka sloj ${n}`);
  const blizu = (a, b, e, kaj) => assert.ok(Math.abs(a - b) <= e, `${kaj}: ${a} ≠ ${b}`);
  // notranji premer čaše in lončka kot v modelu izgub toplote
  blizu(m.casa.notranjiPremer, KALORIMETRI.casa.d * 1000, 0.5, "čaša 400 mL");
  const [sp, zg] = m.stiropor.notranji;
  assert.ok(sp < KALORIMETRI.stiropor.d * 1000 && KALORIMETRI.stiropor.d * 1000 < zg, "lonček: premer iz modela je med dnom in robom");
  blizu(m.stiropor.stena / 1000, KALORIMETRI.stiropor.t, 0.0006, "stena lončka");
  // najhladnejši poskus (10 g NH₄NO₃ v 100 mL): stolpec ostane nad pokrovom tudi ob najhladnejši vodi (−0,5 °C) in zamiku termometra (−0,3 °C)
  const B = new KalorimeterBench({ idealno: true });
  Object.assign(B, { ocala: true, termometer: "stekleni" });
  B.nalij("voda", 0, 100); B.stresi("NH4NO3", 10);
  let Tmin = 20;
  for (let i = 0; i < 300; i++) { B.step(1); Tmin = Math.min(Tmin, B.w.T); }
  assert.ok(Tmin > 11.5 && Tmin < 14, `najnižja temperatura ${Tmin}`);
  assert.ok(S.termo0[1] - (Tmin - 0.8) * m.termometer.mmNaK < S.vrhStiropor, "stolpec nad pokrovom lončka");
  assert.ok(S.termo0[1] - 60 * m.termometer.mmNaK > 0, "60 °C še v sliki");
  blizu(S.merilo50[1] - S.merilo50[0], 50 / Math.cos((m.merila.visinaKamere.energija * Math.PI) / 180), 0.01, "merilo 5 cm");
  blizu(Q.polmer, (m.merila.vrh * sp) / 2, 0.01, "pogled od zgoraj v merilu");
  assert.ok(OKNA_ENERGIJA.vrh[1] + OKNA_ENERGIJA.vrh[3] < OKNA_ENERGIJA.lupa[1], "okni se ne prekrivata");
  for (const p of ["stiropor", "casa"]) {
    for (const k of ["p", "o"]) for (const t of ["d", "s"]) ima(`en-${p}-${k}-${t}`);
    ima(`vrh-${p}`); ima(`vrh-${p}-voda`);
    for (const v of ["NaOH", "NH4NO3", "CaCl2", "mg", "mgtrak"]) { ima(`vrh-${p}-${v}`); ima(`vrh-id-${v}`); }
  }
  for (const V of m.casa.gladine.slice(1)) for (const t of ["d", "s"]) ima(`en-voda-${V}-${t}`);
    for (let V = 25; V <= 100; V++) assert.ok(Math.abs(najblizjaGladina(V, m.casa.gladine.slice(1)) - V) <= 13, `gladina ${V} mL`);
  for (const [st, n] of [[{ proc: "nevtr" }, "valj-poln"], [{ proc: "ocetna", dodano: true }, "valj-prazen"], [{ proc: "titr" }, "bireta"], [{ proc: "NaOH", snov: {} }, "ladjica"]]) {
    assert.equal(srednjiSloj(st), n);
    for (const t of ["d", "s"]) { ima(`en-${n}-${t}`); ima(`en-${n}-pult-${t}`); }
  }
  for (const vrsta of ["NaOH", "NH4NO3", "CaCl2"]) for (const masa of m.mase) for (const t of ["d", "s", "pult-d", "pult-s"]) ima(kupcekSloj({ vrsta, masa }, t));
  for (const [vrsta, masa] of [["mg", 0.2], ["mg", 0.3], ["mgtrak", 0.3]]) for (const t of ["d", "s", "pult-d", "pult-s"]) ima(kupcekSloj({ vrsta, masa }, t));
  assert.equal(delezZrnc(5, 10), 0.5); assert.equal(delezZrnc(12, 10), 1); assert.equal(delezZrnc(-1e-9, 10), 0);
  // masa v modelu pada proti nič, zadnje zrnce (in njegov sloj) pa izgine; vidni delež sledi masi na eno zrnce natančno
  const D = new KalorimeterBench({ idealno: true });
  Object.assign(D, { ocala: true });
  D.nalij("voda", 0, 100); D.stresi("NaOH", 5);
  const masa = () => D.reak.n * 39.997;
  let prej = vidniDelez({ vrsta: "NaOH", m: masa() }, m.zrnca);
  blizu(prej, 0.5, 0.01, "5 g od 10 g");
  for (let i = 0; i < 600; i++) {
    D.step(1);
    const f = vidniDelez({ vrsta: "NaOH", m: masa() }, m.zrnca);
    assert.ok(f <= prej && Math.abs(f - masa() / 10) <= 0.51 / m.zrnca.stevilo.NaOH); prej = f;
  }
  assert.ok(masa() > 0, "v modelu ostane sled"); assert.equal(prej, 0, "na sliki ni več zrnc");
  assert.equal(vidniDelez(null, m.zrnca), 0);
  // konica sonde in bučka steklenega termometra segata v tekočino tudi pri najmanjši prostornini (25 mL v čaši Ø 76 mm)
  const h25 = 25000 / (Math.PI * (m.casa.notranjiPremer / 2) ** 2);
  assert.ok(m.potopitev.sonda < h25 - 2, `sonda ${m.potopitev.sonda} mm nad dnom, gladina ${h25}`);
  assert.ok(m.potopitev.bucka < h25 - 2, `bučka termometra ${m.potopitev.bucka} mm nad dnom`);
  // zrnca predstavljajo maso: število × masa enega ≈ 10 g
  assert.ok(m.zrnca.stevilo.NaOH > 60 && m.zrnca.stevilo.NH4NO3 > m.zrnca.stevilo.CaCl2);
});

test("v brskalniku: izklop in manjkajoč sloj vrneta risbo brez ostankov fotografije, vklop jo naloži znova", { timeout: 120000 }, async (t) => {
  let chromium;
  try { ({ chromium } = createRequire(import.meta.url)("playwright")); } catch { return t.skip("Playwright ni nameščen"); }
  const b = await chromium.launch().catch(() => null);
  if (!b) return t.skip("Chromium ni nameščen");
  const VRSTE = { ".js": "text/javascript", ".css": "text/css", ".json": "application/json", ".webp": "image/webp", ".avif": "image/avif" };
  const srv = http.createServer((q, r) => {
    const u = q.url.split("?")[0];
    if (u === "/t.html") return r.writeHead(200, { "content-type": "text/html; charset=utf-8" }).end('<!doctype html><link rel="stylesheet" href="/textbook.css"><div id="m"></div>');
    const f = path.join(path.resolve("public"), path.normalize(u));
    if (!f.startsWith(path.resolve("public")) || !fs.existsSync(f) || fs.statSync(f).isDirectory()) return r.writeHead(404).end();
    r.writeHead(200, { "content-type": VRSTE[path.extname(f)] || "application/octet-stream" }).end(fs.readFileSync(f));
  });
  await new Promise((ok) => srv.listen(0, "127.0.0.1", ok));
  t.after(async () => { await b.close(); srv.close(); });
  // sloj, ki manjka: pri plamenski ga stanje potrebuje takoj, pri kovinah je v osnovnem prikazu
  for (const [id, sloj] of [["lab-plamenska", "pl-zanka-miza"], ["lab-kovine", "k-bat-zunaj"], ["lab-prevodnost", "vzorec-baker"], ["lab-galvanski", "el-Zn-oks"], ["lab-slina", "slina-ploscica"], ["lab-energija", "vrh-stiropor"], ["lab-hitrost", "marmor"], ["lab-elektroliza", "hofmann"]]) {
    const p = await b.newPage();
    await p.goto(`http://127.0.0.1:${srv.address().port}/t.html`);
    await p.evaluate(async (e) => { const { mountSim } = await import("/sim/index.js"); await mountSim(e, document.getElementById("m"), {}); }, id);
    const slike = (n) => p.waitForFunction((n) => (document.querySelectorAll(".demo-svg g.lab-foto").length === n), n);
    const gumb = p.locator(".lab-foto-gumb");
    await slike(1);
    const okno = () => p.locator(".demo-svg.lab-ind-sl").getAttribute("viewBox"); // fotografija sline je višja od risbe
    if (id === "lab-slina") assert.equal(await okno(), `0 0 400 ${VISINA_SLINA}`);
    if (id === "lab-galvanski") { // zaslon na sliki in prikazovalnik pod njo kažeta isti odčitek
      const par = () => p.evaluate(() => [document.querySelector("g.lab-gal-lcd, .lab-gal-lcd").textContent, document.querySelector(".lab-lcd-v, .lab-lcd").textContent].map((x) => (x.replace(/−/g, "-").replace(".", ",").match(/-?\d+[,.]\d+/) || [""])[0]));
      for (let i = 0; i < 12; i++) { const [slika, spodaj] = await par(); assert.ok(slika); assert.equal(slika, spodaj); await p.waitForTimeout(130); }
    }
    await gumb.evaluate((e) => e.click());
    await slike(0);
    if (id === "lab-slina") assert.equal(await okno(), "0 0 400 238");
    await p.route(new RegExp(`/${sloj}@`), (r) => r.abort());
    await gumb.evaluate((e) => e.click());
    await p.waitForFunction(() => document.querySelector(".lab-foto-gumb").getAttribute("aria-pressed") === "false");
    await slike(0);
    await p.unroute(new RegExp(`/${sloj}@`));
    await gumb.evaluate((e) => e.click()); // en klik: poskusi znova
    await slike(1);
    assert.equal(await gumb.getAttribute("aria-pressed"), "true", id);
    await p.close();
  }
  // hitrost reakcije z magnezijem: stojalo z brizgo je iz poskusa kovine; ko njegov sloj odpove, gumb to pokaže in en klik poskusi znova
  {
    const p = await b.newPage(), stanje = (v) => p.waitForFunction((v) => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === v, v, { timeout: 15000 });
    let zahtevkov = 0;
    await p.route(/\/k-bat-zunaj@/, (r) => (zahtevkov++ ? r.abort() : r.continue()));
    await p.goto(`http://127.0.0.1:${srv.address().port}/t.html`);
    await p.evaluate(async () => { const { mountSim } = await import("/sim/index.js"); await mountSim("lab-hitrost", document.getElementById("m"), {}); });
    await p.waitForFunction(() => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === "true");
    zahtevkov = 1;
    await p.locator("#m").getByText(/^Mg/).first().click();
    await stanje("false");
    assert.equal(await p.locator("svg.lab-foto-on image").count(), 0, "namesto nepopolne fotografije je risba");
    // marmor stojala ne potrebuje: fotografija je spet tu in gumb to pokaže; pri magneziju okvara ostane
    await p.locator("#m").getByText(/^marmor \+ HCl/).first().click();
    await stanje("true");
    await p.locator("#m").getByText(/^Mg \+ HCl/).first().click();
    await stanje("false");
    await p.unroute(/\/k-bat-zunaj@/);
    await p.locator(".lab-foto-gumb").evaluate((e) => e.click());
    await stanje("true");
    await p.waitForFunction(() => document.querySelectorAll("svg g.lab-foto image").length > 3);
    await p.close();
  }
  // štoparica na sliki in pod njo se ustavita na istem času
  const p = await b.newPage();
  await p.clock.install();
  await p.goto(`http://127.0.0.1:${srv.address().port}/t.html`);
  await p.evaluate(async () => { const { mountSim } = await import("/sim/index.js"); await mountSim("lab-slina", document.getElementById("m"), {}); });
  await p.locator(".demo-svg g.lab-foto").waitFor({ state: "attached" });
  await p.getByText("Dodaj slino v epruvete").click();
  await p.getByText("×60").click();
  await p.clock.runFor(45000);
  assert.deepEqual(await p.evaluate(() => [".lab-foto-sl-lcd", ".lab-lcd-val"].map((k) => document.querySelector(k).textContent.trim())), ["40:00", "40:00"]);
});

test("AUDIT-306: po neuspelem nalaganju osnovnih slik gumb kaže izklopljeno in en klik fotografijo naloži", { timeout: 90000 }, async (t) => {
  if (!playwright) return t.skip("Playwright ni nameščen");
  const b = await playwright.chromium.launch().catch(() => null);
  if (!b) return t.skip("Chromium ni nameščen");
  const srv = await serve();
  t.after(async () => { await b.close(); srv.close(); });
  for (const izpad of [/\/foto\/ph\/meta\.json/, /\/foto\/ph\/ph@/]) {
    const ctx = await b.newContext({ locale: "sl-SI", serviceWorkers: "block" });
    let zahtevkov = 0;
    await ctx.route(izpad, (r) => (zahtevkov++, r.fulfill({ status: 503, body: "" })));
    const { p } = await odpri(ctx, `http://127.0.0.1:${srv.address().port}`, "lab-ph");
    const gumb = p.locator(".lab-foto-gumb"), stanje = (v) => p.waitForFunction((v) => document.querySelector(".lab-foto-gumb")?.getAttribute("aria-pressed") === v, v, { timeout: 8000 });
    await stanje("false");
    assert.ok(zahtevkov > 0);
    assert.equal(await p.locator(".lab-foto-on").count(), 0, "medtem je risba");
    // klik med izpadom poskusi znova in spet pokaže izklopljeno
    const prej = zahtevkov;
    await gumb.click();
    await stanje("false");
    assert.ok(zahtevkov > prej, `${izpad}: klik med izpadom pošlje nov zahtevek`);
    await ctx.unroute(izpad);
    await gumb.click();
    await p.locator("svg.lab-foto-on").waitFor({ timeout: 8000 });
    assert.equal(await gumb.getAttribute("aria-pressed"), "true");
    // naslednji klik jo izklopi
    await gumb.click();
    assert.equal(await gumb.getAttribute("aria-pressed"), "false");
    assert.equal(await p.locator("svg.lab-foto-on").count(), 0);
    await ctx.close();
  }
});
