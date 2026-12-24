// Oko v »Organih v 3D« (scripts/atlas/oko2): eno zaprto telo iz predznačenih razdalj, razrezano na dele. Nadomešča teste
// starega popravljanega očesa, ki so merili staro mrežo. Preverja iste dele in
// besedila, zaprtost v obeh pogledih (preveri-sive.mjs), anatomske mere na sami mreži (debelina roženice in stene zadaj,
// dolžina zrkla, papila nazalno od zadnjega pola, narastišča premih mišic po Tillauxovi spirali, prerezan živec na vrhu
// očnice) in velikost datotek. Zagon: node --test test/3d/3d-oko2.test.js
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import { ENO_TELO, nepokritiRobovi } from "../../scripts/atlas/preveri-sive.mjs";

const platno = await import("@napi-rs/canvas").catch(() => null); // neobvezna odvisnost (bere WebP)
const ORGANI = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
const j = JSON.parse(fs.readFileSync(path.join(ORGANI, "oko.json"), "utf8"));
const DELI = ["belocnica", "rozenica", "sarenica", "leca", "steklovina", "mreznica", "zilnica", "vidni-zivec", "misice"];

// Vozlišča GLB z oglišči v milimetrih (svetovni položaj) in indeksi.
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
const tocke = (deli, f) => deli.filter(f).flatMap((d) => Array.from({ length: d.p.length / 3 }, (_, i) => [d.p[i * 3], d.p[i * 3 + 1], d.p[i * 3 + 2]]));
const kot = ([x, y, z]) => (Math.atan2(Math.hypot(x, y), z) * 180) / Math.PI;

test("oko.json: isti deli z besedili kot prej, vsak ima vozlišča, telefon ima ista vozlišča kot računalnik", async () => {
  assert.deepEqual(j.deli.map((d) => d.id), DELI, "id-ji delov (povezave iz lekcij, kvizov in skupin)");
  for (const d of j.deli) {
    for (const k of ["ime", "la", "opis", "opisOs", "opisStudij"]) assert.ok(d[k]?.length > 3, `${d.id}.${k}`);
    assert.ok(d.vozlisca.length > 0, `${d.id}: brez vozlišč`);
  }
  const imena = async (f) => new Set((await beri(f)).map((d) => d.ime));
  const [r, t] = [await imena("oko.glb"), await imena("oko-telefon.glb")];
  assert.deepEqual([...r].filter((x) => !t.has(x)), [], "vozlišče računalnika manjka na telefonu");
  assert.deepEqual(j.deli.flatMap((d) => d.vozlisca).sort(), [...r].sort());
});

test("pogledi: pokrov (-p) skrit v prerezu, rezni ploskvi in leča skriti v celoti; pregled šivov pozna iste poglede", () => {
  const pokrov = Object.keys(j.tkiva).filter((t) => t.endsWith("-p"));
  assert.ok(pokrov.length >= 10);
  for (const t of pokrov) assert.ok(j.pogledi.prerez.skrijTkiva.includes(t), t);
  // v celoti: skrite samo rezne ploskve ter leča z vlakni (za črno zenico); vsa druga tkiva pokrova so vidna
  assert.deepEqual([...j.pogledi.celota.skrijTkiva].sort(), ["leča", "leča-p", "rez", "rez-prozorno", "rez-steklovina", "vlakna", "vlakna-p"].sort());
  for (const t of ["rez", "rez-prozorno", "rez-steklovina"]) assert.ok(!j.pogledi.prerez.skrijTkiva.includes(t), t);
  for (const [pogled, s] of Object.entries(ENO_TELO["oko.glb"])) {
    assert.deepEqual(Object.keys(j.tkiva).filter((t) => !s.viden(t)).sort(), [...j.pogledi[pogled].skrijTkiva].sort(), pogled);
  }
  assert.equal(j.prerez, undefined, "brez ravnine rezanja: pokrov je svoje telo");
  assert.ok(j.pogledi.celota.tkiva.steklovina.barva === "#050303", "zenica črna (steklovina v celoti temna)");
  assert.ok(j.tkiva.steklovina.globina && j.tkiva["steklovina-p"].globina, "steklovina piše globino, sicer papila gleda skozi zenico");
  for (const [t, x] of Object.entries(j.tkiva)) assert.equal(x.naRezu, true, `${t}: tap po pravi mreži`);
  const smer = j.deli.find((d) => d.id === "vidni-zivec").smer;
  assert.ok(smer[2] < 0, "vidni živec v celoti pokaže pogled od zadaj");
});

test("eno zaprto telo: v nobenem pogledu ni odprtega roba ali luknje (računalnik in telefon)", async () => {
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const deli = await beri(f);
    const izid = nepokritiRobovi(deli, ENO_TELO[f]);
    const slabi = izid.map((r, i) => [deli[i].ime, r.odprtiRobovi, r.luknje]).filter((x) => x[1] || x[2]);
    assert.deepEqual(slabi, [], f);
  }
});

// Zvarjena ploskev: oglišča na istem mestu (zrno 2 µm) dobijo isti ključ, izrojeni trikotniki odpadejo.
function zvari(deli) {
  const kl = new Map(), P = [], F = [];
  for (const d of deli) {
    const id = Array.from({ length: d.p.length / 3 }, (_, i) => {
      const q = [d.p[i * 3], d.p[i * 3 + 1], d.p[i * 3 + 2]], k = q.map((x) => Math.round(x * 500)).join();
      if (!kl.has(k)) kl.set(k, P.push(q) - 1);
      return kl.get(k);
    });
    for (let i = 0; i < d.idx.length; i += 3) {
      const t = [id[d.idx[i]], id[d.idx[i + 1]], id[d.idx[i + 2]]];
      if (t[0] !== t[1] && t[1] !== t[2] && t[0] !== t[2]) F.push(t);
    }
  }
  return { P, F };
}
// Usmerjeni robovi a→b brez nasprotnega b→a (obrnjen trikotnik ali luknja).
function robBrezPara({ F }) {
  const r = new Map();
  for (const t of F) for (let i = 0; i < 3; i++) { const k = `${t[i]},${t[(i + 1) % 3]}`; r.set(k, (r.get(k) || 0) + 1); }
  return [...r].filter(([k, n]) => (r.get(k.split(",").reverse().join()) || 0) !== n).length;
}
// Predznačena prostornina (mm³) povezanih kosov ploskve.
function prostornine({ P, F }) {
  const oce = P.map((_, i) => i), koren = (i) => { while (oce[i] !== i) i = oce[i] = oce[oce[i]]; return i; };
  for (const [a, b, c] of F) { oce[koren(a)] = koren(b); oce[koren(b)] = koren(c); }
  const v = new Map();
  for (const [a, b, c] of F) {
    const [x, y, z] = [P[a], P[b], P[c]], k = koren(a);
    v.set(k, (v.get(k) || 0) + (x[0] * (y[1] * z[2] - y[2] * z[1]) - x[1] * (y[0] * z[2] - y[2] * z[0]) + x[2] * (y[0] * z[1] - y[1] * z[0])) / 6);
  }
  return [...v.values()].sort((a, b) => a - b);
}
// Podlage (podloga, stik) ležijo pod drugim delom na istih robovih, zato niso del ploskve telesa in se preverijo posebej.
const podlaga = (d) => /^(podloga|stik)/.test(d.tkivo);

test("navitje: v vsakem pogledu ima vsak rob a→b svoj b→a, nobeno telo ni obrnjeno navznoter (računalnik in telefon)", async () => {
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const vsi = (await beri(f)).filter((d) => !podlaga(d));
    for (const pogled of ["celota", "prerez"]) {
      const skrita = new Set(j.pogledi[pogled].skrijTkiva), vidni = vsi.filter((d) => !skrita.has(d.tkivo));
      const steklovina = (d) => /steklovina/.test(d.tkivo), vlakna = (d) => /^vlakna/.test(d.tkivo), leca = (d) => d.del === "leca" && !vlakna(d);
      const telesa = { stena: (d) => !steklovina(d) && d.del !== "leca", steklovina, leca, vlakna };
      for (const [ime, izb] of Object.entries(telesa)) {
        const kosi = vidni.filter(izb);
        if (!kosi.length) { assert.ok(pogled === "celota" && (ime === "leca" || ime === "vlakna"), ime); continue; }
        const m = zvari(kosi), v = prostornine(m), oz = `${f}, ${pogled}, ${ime}`;
        assert.equal(robBrezPara(m), 0, `${oz}: robovi brez nasprotnega`);
        // zaprto oko ima votlino zrkla (≈ −6 cm³ … navznoter obrnjena ploskev je tam prava); vse drugo je pozitivno
        const votline = v.filter((x) => x < -1e-3);
        assert.equal(votline.length, ime === "stena" && pogled === "celota" ? 1 : 0, `${oz}: navznoter obrnjena telesa ${votline.map((x) => x.toFixed(1))}`);
        assert.ok(v.reduce((a, b) => a + b, 0) > (ime === "vlakna" ? 0.1 : 50), `${oz}: prostornina ${v.reduce((a, b) => a + b, 0).toFixed(1)} mm³`);
      }
    }
  }
});

test("beločnica in živec sta cela tudi brez mišic (skupina »Ovojnice zrkla«): v obeh pogledih brez odprtega roba", async () => {
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const vsi = await beri(f);
    for (const pogled of ["celota", "prerez"]) {
      const skrita = new Set(j.pogledi[pogled].skrijTkiva);
      const deli = vsi.filter((d) => !skrita.has(d.tkivo) && d.del !== "misice" && d.del !== "leca" && d.del !== "steklovina" && !d.tkivo.startsWith("stik"));
      assert.equal(robBrezPara(zvari(deli)), 0, `${f}, ${pogled}`);
    }
    for (const t of ["podloga", "podloga-p", "stik", "stik-p"]) assert.ok(vsi.some((d) => d.tkivo === t && d.del === "belocnica"), `${f}: ${t}`);
  }
  for (const [k, p] of Object.entries(j.pogledi)) assert.ok(!p.skrijTkiva.includes("podloga"), `${k}: podloga`);
  assert.ok(!j.pogledi.celota.skrijTkiva.includes("stik") && j.pogledi.prerez.skrijTkiva.includes("stik"), "rob roženice samo v celoti (na rezu bi stal kot plošča v prekatu)");
});

test("točke za oznake: vsaka leži v okviru modela (metri) in v bližini svojega dela", async () => {
  const deli = await beri("oko.glb");
  const okvir = (kosi) => [0, 1, 2].map((c) => kosi.reduce(([a, b], d) => { for (let i = c; i < d.p.length; i += 3) { a = Math.min(a, d.p[i]); b = Math.max(b, d.p[i]); } return [a, b]; }, [Infinity, -Infinity]));
  for (const d of j.deli) {
    assert.ok(Object.keys(d.tocke || {}).length, `${d.id}: brez točk`);
    const o = okvir(deli.filter((x) => x.del === d.id));
    for (const [pogled, t] of Object.entries(d.tocke)) for (let c = 0; c < 3; c++) assert.ok(t[c] * 1000 > o[c][0] - 0.5 && t[c] * 1000 < o[c][1] + 0.5, `${d.id}, ${pogled}: ${t} m, okvir ${o.map((x) => x.map((y) => y.toFixed(1)))} mm`);
  }
});

test("točke za oznake: najbližje vidno oglišče vsake točke pripada istemu delu (oba pogleda); prerez mišic v trebuhu, roženica stran od limbusa", async () => {
  const deli = await beri("oko.glb");
  for (const d of j.deli) for (const [pogled, t] of Object.entries(d.tocke)) {
    const skrita = new Set(j.pogledi[pogled].skrijTkiva), q = t.map((x) => x * 1000);
    let naj = Infinity, cigav = "", moje = Infinity;
    for (const x of deli) {
      if (skrita.has(x.tkivo)) continue;
      for (let i = 0; i < x.p.length; i += 3) { const r = Math.hypot(x.p[i] - q[0], x.p[i + 1] - q[1], x.p[i + 2] - q[2]); if (r < naj) { naj = r; cigav = x.del; } if (x.del === d.id && r < moje) moje = r; }
    }
    // tanka plast (žilnica) ima oglišča samo na meji, ki si jo deli s sosednjo: enaka razdalja je prav
    assert.ok(moje <= naj + 1e-6, `${d.id}, ${pogled}: najbližje oglišče je ${cigav} (${naj.toFixed(3)} mm), svoje ${moje.toFixed(3)} mm`);
  }
  const t = Object.fromEntries(j.deli.map((d) => [d.id, d.tocke.prerez.map((x) => x * 1000)]));
  assert.ok(Math.hypot(...t.misice) > 13, `oznaka mišice ${Math.hypot(...t.misice).toFixed(1)} mm od središča: v steni zrkla`);
  assert.ok(kot(t.rozenica) < 22, `oznaka roženice ${kot(t.rozenica).toFixed(1)}° od osi: ob limbusu`);
});

// Krog 4 (j, 24. 12.): prozorni deli na rezu niso siva ali mlečna plošča, beločnica je brez mišic in živca gladka in cela.
test("prozorni deli na rezu: steklovina, leča in roženica prosojne in brez mlečnega sija; ciliarnik in mrežnica brez sivega roba", () => {
  const T = j.tkiva, s = T["rez-steklovina"], p = T["rez-prozorno"];
  assert.ok(s.prosojnost > 0 && s.prosojnost <= 0.08 && !s.zrcalo && !s.sijaj && !s.fresnel && !s.lak, "steklovina na rezu: bister gel");
  assert.ok(p.prosojnost >= 0.4 && p.prosojnost <= 0.8 && p.globina && !p.sijaj, "leča in roženica na rezu: prosojni");
  const voz = j.deli.flatMap((d) => d.vozlisca);
  for (const v of ["leca (rez-prozorno)", "rozenica (rez-prozorno)"]) assert.ok(voz.includes(v), v);
  for (const v of ["leca (rez)", "rozenica (rez)"]) assert.ok(!voz.includes(v), v);
  for (const t of ["ciliarnik", "mrežnica", "šarenica"]) assert.ok(!T[t].sijaj && !T[t].rob, `${t}: sij in rob dasta siv nadih`);
});

test("barve: pars plana temno rjava in temnejša od mrežnice, mrežnica topla oranžnordeča; računalnik in telefon enako", { skip: !platno && "ni @napi-rs/canvas" }, async () => {
  const { createCanvas, loadImage } = platno;
  const povp = {};
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const doc = await new NodeIO().registerExtensions(ALL_EXTENSIONS).read(path.join(ORGANI, f));
    const mat = doc.getRoot().listMaterials()[0], slika = await loadImage(Buffer.from(mat.getBaseColorTexture().getImage()));
    const info = { width: slika.width, height: slika.height, channels: 4 }, ctx = createCanvas(info.width, info.height).getContext("2d");
    ctx.drawImage(slika, 0, 0);
    const { data } = ctx.getImageData(0, 0, info.width, info.height);
    const barva = (tkivo, izb) => {
      const v = [0, 0, 0]; let n = 0; const e = [0, 0, 0], u = [0, 0];
      for (const node of doc.getRoot().listNodes()) {
        if (node.getExtras().tkivo !== tkivo) continue;
        const M = node.getWorldMatrix();
        for (const pr of node.getMesh().listPrimitives()) {
          const P = pr.getAttribute("POSITION"), U = pr.getAttribute("TEXCOORD_0");
          for (let i = 0; i < P.getCount(); i++) {
            P.getElement(i, e); U.getElement(i, u);
            if (!izb([0, 1, 2].map((c) => (M[c] * e[0] + M[4 + c] * e[1] + M[8 + c] * e[2] + M[12 + c]) * 1000))) continue;
            const o = (Math.min(info.height - 1, Math.floor(u[1] * info.height)) * info.width + Math.min(info.width - 1, Math.floor(u[0] * info.width))) * info.channels;
            for (let c = 0; c < 3; c++) v[c] += data[o + c];
            n++;
          }
        }
      }
      assert.ok(n > 50, `${f}, ${tkivo}: ${n} oglišč`);
      return v.map((x) => x / n);
    };
    const pp = barva("ciliarnik", (p) => kot(p) > 48 && kot(p) < 58), mr = barva("mrežnica", (p) => kot(p) > 80 && kot(p) < 130);
    assert.ok(pp[0] > 1.3 * pp[2] && pp[0] > pp[1] && Math.max(...pp) < 120, `${f}: pars plana ${pp.map(Math.round)}`);
    assert.ok(mr[0] > 170 && mr[0] > 1.9 * mr[1] && mr[1] > mr[2], `${f}: mrežnica ${mr.map(Math.round)}`);
    assert.ok(mr[0] > 1.7 * pp[0], `${f}: pars plana ni temnejša od mrežnice`);
    povp[f] = [...pp, ...mr];
  }
  povp["oko.glb"].forEach((x, i) => assert.ok(Math.abs(x - povp["oko-telefon.glb"][i]) < 12, `kanal ${i}: računalnik in telefon se razlikujeta`));
});

test("»Ovojnice zrkla«: beločnica brez mišic in živca je gladka (brez odtisov) in cela tudi ob izstopu živca", async () => {
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const vsi = await beri(f);
    const osn = (d) => d.tkivo.replace(/-p$/, "");
    const lupina = vsi.filter((d) => d.del === "belocnica" && (osn(d) === "beločnica" || osn(d) === "podloga"));
    // odmik od gladke ploskve zrkla (polosi 11,95 × 11,7 × 11,2 mm; spredaj v z 1,0545-krat daljša), 5 mm za limbusom in dalje
    const O = tocke(lupina, () => true).filter((p) => kot(p) > 45).map((p) => {
      const L = [11.95, 11.7, p[2] > 0 ? 11.2 * 1.0545 : 11.2], k = Math.hypot(p[0] / L[0], p[1] / L[1], p[2] / L[2]);
      return Math.hypot(...p) * (1 - 1 / k);
    });
    O.sort((a, b) => a - b);
    const vecina = O[Math.floor(O.length * 0.99)], naj = O.at(-1); // najvišje so posamezne točke na rezu ob koncu kit
    assert.ok(O.length > 1000 && vecina < 0.035 && naj < 0.09, `${f}: beločnica se dvigne ${vecina.toFixed(3)} mm (99 %) oziroma ${naj.toFixed(3)} mm nad zrklo (odtis mišice)`);
    // odprti robovi lupine z zaporo izstopa živca: zadaj nobenega (ostane le rob ob roženici)
    const zapora = vsi.filter((d) => osn(d) === "stik");
    const m = zvari([...lupina, ...zapora]), r = new Map();
    for (const t of m.F) for (let i = 0; i < 3; i++) { const k = `${t[i]},${t[(i + 1) % 3]}`; r.set(k, (r.get(k) || 0) + 1); }
    const odprti = [...r].filter(([k, n]) => (r.get(k.split(",").reverse().join()) || 0) !== n && m.P[+k.split(",")[0]][2] < 5);
    assert.equal(odprti.length, 0, `${f}: odprti robovi beločnice ob izstopu živca`);
    assert.ok(zapora.some((d) => tocke([d], () => true).some((p) => p[2] < -9)), `${f}: zapora za izstopom živca`);
  }
});

test("viri: fotografija šarenice (Alexander Antipov, CC BY 4.0) je navedena v viri.json, CREDITS.txt in oko.json; mere so dejstva", () => {
  const viri = JSON.parse(fs.readFileSync(path.join(ORGANI, "..", "..", "viri.json"), "utf8"));
  const seznam = Array.isArray(viri) ? viri : Object.values(viri).find(Array.isArray);
  const foto = seznam.find((v) => v.id === "sketchfab-realistic-human-eye"), mere = seznam.find((v) => v.id === "oko-mere-literatura");
  assert.match(foto.avtor, /Alexander Antipov/);
  assert.equal(foto.licenca, "CC BY 4.0");
  for (const d of ["organi-3d/oko-foto.webp", "organi-3d/oko*.glb"]) assert.ok(foto.datoteke.includes(d), d);
  assert.equal(mere.licenca, "znanstveni podatki (dejstva)");
  const zasluge = fs.readFileSync(path.join(ORGANI, "CREDITS.txt"), "utf8");
  assert.match(zasluge, /oko-foto\.webp[\s\S]{0,300}Alexander Antipov[\s\S]{0,120}CC-BY-4\.0/);
  assert.match(j.vir, /Alexander Antipov, Sketchfab, CC BY 4\.0/);
  for (const t of [j.vir, mere.ime, zasluge.slice(zasluge.indexOf("oko.glb, oko-telefon.glb"), zasluge.indexOf("ledvica.glb"))]) assert.doesNotMatch(t, /odprte literature/);
});

test("mere na mreži: roženica 0,55 mm, stena zadaj, dolžina zrkla, papila 3 mm nazalno od zadnjega pola", async () => {
  const deli = await beri("oko.glb");
  const os = (t, r = 0.45) => tocke(deli, (d) => d.tkivo.replace(/(-n)?(-p)?$/, "") === t).filter(([x, y]) => Math.hypot(x, y) < r);
  const roz = os("roženica").map((p) => p[2]).filter((z) => z > 9);
  const vrh = Math.max(...roz), zadaj = Math.max(...roz.filter((z) => z < vrh - 0.2));
  assert.ok(vrh - zadaj > 0.45 && vrh - zadaj < 0.65, `osrednja debelina roženice ${(vrh - zadaj).toFixed(2)} mm`);
  // stena zadaj ob zadnjem polu, temporalno od papile (12° od pola, zunaj prehoda ovojnic živca v beločnico): beločnica + žilnica + mrežnica
  const d = [Math.sin((168 * Math.PI) / 180), 0, Math.cos((168 * Math.PI) / 180)];
  const stozec = (t) => tocke(deli, (x) => x.tkivo.replace(/-p$/, "") === t).filter((p) => (p[0] * d[0] + p[2] * d[2]) / Math.hypot(...p) > Math.cos((1.5 * Math.PI) / 180)).map((p) => Math.hypot(...p));
  const povp = (a) => a.reduce((x, y) => x + y, 0) / a.length;
  const sz = povp(stozec("beločnica")) - povp(stozec("mrežnica"));
  assert.ok(sz > 1.2 && sz < 1.9, `stena zadaj (beločnica + žilnica + mrežnica) ${sz.toFixed(2)} mm`);
  const bel = Math.min(...os("beločnica", 0.6).map((p) => p[2]));
  assert.ok(vrh - bel > 23.2 && vrh - bel < 24.6, `zunanja dolžina zrkla ${(vrh - bel).toFixed(1)} mm`);
  const pap = tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === "papila");
  const c = [0, 1, 2].map((k) => pap.reduce((s, p) => s + p[k], 0) / pap.length);
  assert.ok(c[0] < -2.4 && c[0] > -3.6 && Math.abs(c[1]) < 1 && c[2] < -8.5, `papila ${c.map((x) => x.toFixed(1))} mm (levo oko: nazalno = −X)`);
});

test("mere na mreži: narastišča premih mišic po Tillauxovi spirali (MR 5,5 < IR 6,5 < LR 6,9 < SR 7,7 mm od limbusa)", async () => {
  const deli = await beri("oko.glb");
  const zun = tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === "roženica").filter((p) => Math.hypot(...p) > 11);
  const limbus = Math.max(...zun.map(kot));
  const mis = tocke(deli, (d) => d.del === "misice" && d.tkivo.replace(/-p$/, "") === "mišica").filter((p) => Math.hypot(...p) < 12.5);
  const izmeri = (f) => { // sredina narastišča (±1 mm od meridiana): SR in IR imata poševno črto narastišča
    const q = mis.filter(f), p = q.reduce((a, b) => (kot(b) < kot(a) ? b : a));
    return ((kot(p) - limbus) * Math.PI / 180) * Math.hypot(...p);
  };
  const m = {
    MR: izmeri(([x, y]) => x < -6 && Math.abs(y) < 1), IR: izmeri(([x, y]) => y < -6 && Math.abs(x) < 1),
    LR: izmeri(([x, y]) => x > 6 && Math.abs(y) < 1), SR: izmeri(([x, y]) => y > 6 && Math.abs(x) < 1),
  };
  for (const [k, cilj] of Object.entries({ MR: 5.5, IR: 6.5, LR: 6.9, SR: 7.7 })) assert.ok(Math.abs(m[k] - cilj) < 1.0, `${k}: ${m[k].toFixed(1)} mm (cilj ${cilj})`);
  assert.ok(m.MR < m.IR && m.IR < m.SR && m.LR < m.SR, `spirala ${JSON.stringify(m)}`);
});

// Krog 2 (slepa ocena 23. 12.): oblike, ki jih je ocena pogrešala ali videla narobe, izmerjene na mreži.
test("sprednji del: leča z zaobljenim ekvatorjem, vlakna se končajo na odrastkih in leči, limbus z dvema ukrivljenostma", async () => {
  for (const f of ["oko.glb", "oko-telefon.glb"]) {
    const deli = await beri(f), t = (x) => tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === x);
    const L = t("leča"), r = (p) => Math.hypot(p[0], p[1]), R = Math.max(...L.map(r));
    assert.ok(R > 4.4 && R < 4.75, `${f}: polmer leče ${R.toFixed(2)} mm`);
    // zaobljen ekvator (polmer 0,8 mm): 0,1 mm pod največjim polmerom je rob širok ≈ 0,8 mm; oster rob dveh krogel ima ≈ 0,25 mm
    const z = L.filter((p) => r(p) > R - 0.1).map((p) => p[2]), sir = Math.max(...z) - Math.min(...z);
    assert.ok(sir > 0.5 && sir < 1.2, `${f}: širina ekvatorja leče ${sir.toFixed(2)} mm`);
    // vlakna: krajišča bodisi ob leči (polmer < 4,65) bodisi na ciliarnih odrastkih (34–45° od osi, ne nad pars plana)
    const zun = t("vlakna").filter((p) => r(p) > 5.0), kotv = zun.map(kot);
    assert.ok(zun.length > 200, `${f}: sidra vlaken ${zun.length}`);
    assert.ok(Math.max(...kotv) < 45, `${f}: vlakno sega do ${Math.max(...kotv).toFixed(1)}° (pars plana)`);
  }
  // zunanji obris: polmer ukrivljenosti roženice ≈ 7,8 mm in beločnice ≈ 12 mm (krog skozi točke po najmanjših kvadratih)
  const deli = await beri("oko.glb"), krog = (P) => { // središče na osi: r² + z² = 2 c z + (R² − c²)
    const x = P.map((p) => p[2]), y = P.map((p) => p[0] ** 2 + p[1] ** 2 + p[2] ** 2), n = P.length, mx = x.reduce((a, b) => a + b) / n, my = y.reduce((a, b) => a + b) / n;
    const k = x.reduce((s, v, i) => s + (v - mx) * (y[i] - my), 0) / x.reduce((s, v) => s + (v - mx) ** 2, 0), c = k / 2; return { c, R: Math.sqrt(my - k * mx + c * c) };
  };
  const roz = krog(tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === "roženica").filter((p) => Math.hypot(p[0], p[1]) < 5));
  assert.ok(Math.abs(roz.R - 7.8) < 0.3, `polmer roženice ${roz.R.toFixed(2)} mm`);
  const bel = krog(tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === "beločnica").filter((p) => p[2] > 5 && p[2] < 9.3 && Math.hypot(...p) > 11.4));
  assert.ok(bel.R > 11.3 && bel.R < 12.7, `polmer sprednje beločnice ${bel.R.toFixed(2)} mm`);
  assert.ok(roz.c - bel.c > 3.5, `središči kupole in zrkla ${(roz.c - bel.c).toFixed(1)} mm narazen`);
  // limbalni žleb: zunanja ploskev v limbusu pod gladkim nadaljevanjem beločnice in roženice
  const limb = tocke(deli, (d) => ["beločnica", "roženica"].includes(d.tkivo.replace(/-p$/, ""))).filter((p) => Math.abs(Math.hypot(p[0], p[1]) - 5.85) < 0.12 && p[2] > 9.9);
  const zleb = limb.map((p) => Math.min(Math.hypot(p[0], p[1], p[2] - roz.c) - roz.R, Math.hypot(p[0], p[1], p[2] - bel.c) - bel.R)).reduce((a, b) => a + b, 0) / limb.length;
  assert.ok(limb.length > 20 && zleb < -0.02 && zleb > -0.4, `žleb v limbusu ${zleb.toFixed(2)} mm (${limb.length} točk)`);
});

test("poševna in stranska mišica: SO pod SR, narastišče za ekvatorjem zadaj lateralno; kita LR v rezu do 6,9 mm za limbusom", async () => {
  const deli = await beri("oko.glb"), mis = tocke(deli, (d) => d.del === "misice" && d.tkivo.replace(/-p$/, "") === "mišica");
  // SO: skrajni konec kite v smeri škripec → narastišče (zadnji 1,2 mm na beločnici, zgoraj lateralno)
  const D = [20, -2.7, -13].map((x) => x / Math.hypot(20, 2.7, 13)), vz = (p) => p[0] * D[0] + p[1] * D[1] + p[2] * D[2];
  const kand = mis.filter((p) => p[1] > 6.5 && p[0] > 0 && Math.hypot(...p) < 12.2 && p[2] < 2 && p[2] > -9.5 && p[0] > -p[2] * 0.2);
  const skraj = Math.max(...kand.map(vz)), so = kand.filter((p) => vz(p) > skraj - 1.2);
  const sr = [0, 1, 2].map((k) => so.reduce((s, p) => s + p[k], 0) / so.length), naj = Math.max(...so.map((p) => p[2]));
  assert.ok(so.length > 10, `narastišče SO: ${so.length} točk`);
  assert.ok(naj < 0 && sr[2] < -2.5, `narastišče SO za ekvatorjem (z = 0): najbolj spredaj ${naj.toFixed(1)}, sredina ${sr[2].toFixed(1)} mm`);
  assert.ok(sr[0] > 2.5 && sr[1] > 7, `narastišče SO zgoraj lateralno: x ${sr[0].toFixed(1)}, y ${sr[1].toFixed(1)} mm`);
  // SO pod SR: nad premico škripec–narastišče je na meridianu x = −2 najprej kita SO na beločnici, nad njo SR
  const stolp = mis.filter((p) => Math.abs(p[0] + 2) < 0.8 && Math.abs(p[2] + 0.4) < 0.8 && p[1] > 10).map((p) => Math.hypot(...p));
  assert.ok(Math.max(...stolp) > 12.6, `SR leži na kiti SO (${Math.max(...stolp).toFixed(2)} mm od središča)`);
  // LR v rezni ploskvi: sprednji konec kite 6,9 mm za limbusom (po loku), mišica seže za ekvator
  const lr = tocke(deli, (d) => d.del === "misice" && d.tkivo === "rez").filter((p) => p[0] > 5 && p[2] > -14);
  const limbus = Math.max(...tocke(deli, (d) => d.tkivo.replace(/-p$/, "") === "roženica").filter((p) => Math.hypot(...p) > 11).map(kot));
  const p = lr.reduce((a, b) => (kot(b) < kot(a) ? b : a)), mm = (((kot(p) - limbus) * Math.PI) / 180) * Math.hypot(...p);
  assert.ok(Math.abs(mm - 6.9) < 1.0, `narastišče LR v rezu ${mm.toFixed(1)} mm za limbusom`);
});

test("vrh očnice: prerezan živec (krem jedro z ovojnico) in kitni obroč z izvori mišic, škripec je odprt obroč", async () => {
  const deli = await beri("oko.glb");
  const st = tocke(deli, (d) => d.del === "vidni-zivec" && d.tkivo.replace(/-p$/, "") === "konec");
  assert.ok(st.length > 20, "konec živca");
  const c = [0, 1, 2].map((k) => st.reduce((s, p) => s + p[k], 0) / st.length);
  assert.ok(Math.hypot(...c) > 27, `konec živca ${Math.hypot(...c).toFixed(1)} mm od središča zrkla (vrh očnice)`);
  const r = Math.max(...st.map((p) => Math.hypot(p[0] - c[0], p[1] - c[1], p[2] - c[2])));
  assert.ok(r > 1.7 && r < 2.6, `polmer živca z ovojnicami ${r.toFixed(2)} mm`);
  assert.ok(deli.some((d) => d.del === "misice" && d.tkivo === "konec"), "odrezan kitni obroč in izvori");
  const tk = Object.keys(j.tkiva);
  for (const t of ["beločnica", "roženica", "šarenica", "ciliarnik", "mrežnica", "papila", "živec", "mišica", "konec", "leča", "steklovina", "vlakna", "rez", "rez-prozorno", "rez-steklovina"]) assert.ok(tk.includes(t), t);
});

test("velikost: računalnik ≤ 6 MB, telefon ≤ 1,9 MB, trikotniki v oko.json", async () => {
  const r = fs.statSync(path.join(ORGANI, "oko.glb")).size, t = fs.statSync(path.join(ORGANI, "oko-telefon.glb")).size;
  assert.ok(r <= 6291456, `oko.glb ${r}`);
  assert.ok(t <= 1992294, `oko-telefon.glb ${t}`);
  for (const [f, k] of [["oko.glb", "racunalnik"], ["oko-telefon.glb", "telefon"]]) {
    const n = (await beri(f)).reduce((s, d) => s + d.idx.length / 3, 0);
    assert.equal(j.trikotniki[k], n, f);
  }
});
