// Krog r3 (ocena r2: »spinal-cord end is a stair-stepped jagged white cut«, »cord runs off the bottom of the stage«):
// node scripts/atlas/mozgani-hrbtenjaca-konec.mjs [--suho]
// Hrbtenjača iz mozgani-hrbtenjaca.mjs (zaprta eliptična cev z ravnim pokrovom; UV pokrova iz najbližjih oglišč debla
// je dal belo nazobčano liso) postane krajša (DOLZINA pod dnom debla) in se konča z zaobljeno kupolo (višina KUPOLA ×
// polos spredaj-zadaj). Obroči cevi se razporedijo na novo po isti osi; zadnji KUP obroči tvorijo kupolo, ravni pokrov se
// skrči v vrh kupole. Kupola in pokrov dobijo UV in barvo zadnjega obroča cevi (enobarven zaobljen konec, brez lis).
// Os in polosi (z obroči kupole) gredo v mozgani.json prerez.hrbtenjaca: risba reza nariše zaobljen konec.
// Enkrat: vozlišče dobi extras »hrbtenjacaKonec«. Teče po mozgani-hrbtenjaca.mjs in mozgani-deblo-oblika.mjs.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import * as G from "./zile-mreza.mjs";
import { DOLZINA as DOLZINA0, ZACETEK } from "./mozgani-hrbtenjaca.mjs";

const MAPA = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
export const DOLZINA = 0.017, KUPOLA = 0.9, KUP = 4;

// Točka na lomljeni osi pri ločni dolžini s (od začetka); vrne [točka, tangenta, indeks odseka, delež].
export function naOsi(os, s) {
  let acc = 0;
  for (let i = 0; i + 1 < os.length; i++) {
    const d = G.v3.sub(os[i + 1], os[i]), l = Math.hypot(...d);
    if (s <= acc + l || i + 2 === os.length) {
      const u = Math.max(0, Math.min(1, (s - acc) / l));
      return [G.v3.add(os[i], G.v3.mul(d, u)), G.v3.norm(d), i, u];
    }
    acc += l;
  }
  return [os[0], [0, -1, 0], 0, 0];
}

// Nove lege obročev: Nr obročev; prvih Nr − KUP enakomerno do s_t, zadnji KUP na kupoli (kot φ do ≈ 80°).
// Vrne [{ s, phi }] (phi 0 za cev).
export function razpored(Nr, sT, kup = KUP) {
  const r = [];
  const nc = Nr - kup;
  for (let i = 0; i < nc; i++) r.push({ s: (sT * i) / (nc - 1), phi: 0 });
  for (let q = 1; q <= kup; q++) r.push({ s: sT, phi: (Math.PI / 2) * (q / (kup + 0.6)) });
  return r;
}

export async function popravi(datoteka, opis0, { suho = false } = {}) {
  const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);
  const doc = await io.read(datoteka);
  const telefon = /-telefon\.glb$/.test(datoteka);
  const node = doc.getRoot().listNodes().find((n) => n.getMesh() && /^Brainstem/.test(n.getName()));
  if (!node) throw new Error(`${path.basename(datoteka)}: ni debla`);
  if (node.getExtras()?.hrbtenjacaKonec) return { porocilo: `${path.basename(datoteka)}: konec že popravljen` };
  if (!node.getExtras()?.hrbtenjaca) throw new Error("najprej mozgani-hrbtenjaca.mjs");
  const prim = node.getMesh().listPrimitives()[0];
  const m = G.preberi(node, prim);
  const st = telefon ? 14 : 22, Nr = (telefon ? 9 : 14) + 1;
  const n = m.P.length / 3, b0 = n - (Nr * st + 2 * (st + 1));
  const P = (i) => [m.P[i * 3], m.P[i * 3 + 1], m.P[i * 3 + 2]];
  // stara os in polosi iz obročev (težišče, polosi iz razdalj do oglišč j = 0 in j = st/4)
  const os = [], a = [], b = [];
  for (let i = 0; i < Nr; i++) {
    const c = [0, 0, 0];
    for (let j = 0; j < st; j++) for (let k = 0; k < 3; k++) c[k] += P(b0 + i * st + j)[k] / st;
    os.push(c);
    a.push(Math.hypot(...G.v3.sub(P(b0 + i * st), c)));
    // oglišče na kotu 90° (st/4; pri 22 stranicah med dvema): polos b iz elipse skozi to oglišče
    const j4 = Math.round(st / 4), f4 = (2 * Math.PI * j4) / st, r4 = Math.hypot(...G.v3.sub(P(b0 + i * st + j4), c));
    b.push(Math.abs(Math.sin(f4)) > 0.99 ? r4 : Math.abs(r4 * Math.sin(f4)) / Math.sqrt(Math.max(1e-12, 1 - (r4 * Math.cos(f4) / a[i]) ** 2)));
  }
  const Lst = (ZACETEK + DOLZINA0), sT0 = ZACETEK + DOLZINA;
  const sKonec = (s) => { // polosi pri ločni dolžini (linearno po starih obročih)
    const f = Math.min(Nr - 1, (s / Lst) * (Nr - 1)), i = Math.floor(f), u = f - i, j = Math.min(Nr - 1, i + 1);
    return [a[i] * (1 - u) + a[j] * u, b[i] * (1 - u) + b[j] * u];
  };
  const hK = KUPOLA * sKonec(sT0)[1];
  const sT = sT0 - hK;
  const raz = razpored(Nr, sT);
  const novaOs = [], novA = [], novB = [];
  const UV = m.A.get("TEXCOORD_0"), COL = m.A.get("COLOR_0"), NOR = m.A.get("NORMAL");
  const kopiraj = (iz, v) => {
    for (const A of [UV, COL]) if (A) for (let c = 0; c < A.n; c++) A.d[v * A.n + c] = A.d[iz * A.n + c];
  };
  const zadnjiCevi = Nr - KUP - 1;
  for (let i = 0; i < Nr; i++) {
    const { s, phi } = raz[i];
    const [c, t] = naOsi(os, s);
    const [ai, bi] = sKonec(s);
    const x = G.v3.norm(G.v3.sub([1, 0, 0], G.v3.mul(t, t[0]))), y = G.v3.cross(t, x);
    const cs = Math.cos(phi), sn = Math.sin(phi);
    const sred = G.v3.add(c, G.v3.mul(t, hK * sn));
    novaOs.push(sred); novA.push(ai * cs); novB.push(bi * cs);
    for (let j = 0; j < st; j++) {
      const f = (2 * Math.PI * j) / st, fc = Math.cos(f), fs = Math.sin(f);
      // smer oglišča j obroča: ohranimo kot okoli osi (oglišče j je bilo na kotu f)
      const p = G.v3.add(sred, G.v3.add(G.v3.mul(x, ai * cs * fc), G.v3.mul(y, bi * cs * fs)));
      const v = b0 + i * st + j;
      m.P[v * 3] = p[0]; m.P[v * 3 + 1] = p[1]; m.P[v * 3 + 2] = p[2];
      const nn = G.v3.norm(G.v3.add(G.v3.add(G.v3.mul(x, (fc * cs) / ai), G.v3.mul(y, (fs * cs) / bi)), G.v3.mul(t, sn / hK)));
      if (NOR) for (let k = 0; k < 3; k++) NOR.d[v * 3 + k] = nn[k];
      if (i > zadnjiCevi) kopiraj(b0 + zadnjiCevi * st + j, v);
    }
  }
  // pokrova: začetni (v deblu) sledi prvemu obroču; končni se skrči v vrh kupole (obroč = zadnji obroč kupole, sredina = vrh)
  const kapa0 = b0 + Nr * st;
  for (let j = 0; j < st; j++) for (let k = 0; k < 3; k++) m.P[(kapa0 + j) * 3 + k] = m.P[(b0 + j) * 3 + k];
  for (let k = 0; k < 3; k++) m.P[(kapa0 + st) * 3 + k] = novaOs[0][k];
  const [cK, tK] = naOsi(os, sT);
  const vrh = G.v3.add(cK, G.v3.mul(tK, hK));
  const kapa = b0 + Nr * st + (st + 1);
  for (let j = 0; j < st; j++) {
    const v = kapa + j, iz = b0 + (Nr - 1) * st + j;
    for (let k = 0; k < 3; k++) m.P[v * 3 + k] = m.P[iz * 3 + k];
    if (NOR) for (let k = 0; k < 3; k++) NOR.d[v * 3 + k] = NOR.d[iz * 3 + k];
    kopiraj(b0 + zadnjiCevi * st + j, v);
  }
  for (let k = 0; k < 3; k++) m.P[(kapa + st) * 3 + k] = vrh[k];
  if (NOR) for (let k = 0; k < 3; k++) NOR.d[(kapa + st) * 3 + k] = tK[k];
  kopiraj(b0 + zadnjiCevi * st, kapa + st);
  novaOs.push(vrh); novA.push(0); novB.push(0);
  m.spremenjeno = true;
  const opis = { os: novaOs.map((p) => p.map((x) => +x.toFixed(5))), a: novA.map((x) => +x.toFixed(5)), b: novB.map((x) => +x.toFixed(5)) };
  if (!suho) {
    G.zapisi(doc, node, prim, m);
    for (const acc of doc.getRoot().listAccessors()) if (acc.listParents().every((p) => p === doc.getRoot())) acc.dispose();
    node.setExtras({ ...(node.getExtras() || {}), hrbtenjacaKonec: 1 });
    await io.write(datoteka, doc);
  }
  return { porocilo: `${path.basename(datoteka)}: hrbtenjača ${(DOLZINA * 1000).toFixed(0)} mm pod dnom debla (prej ${(DOLZINA0 * 1000).toFixed(0)}), kupola ${(hK * 1000).toFixed(1)} mm`, opis };
}

async function glavni() {
  const suho = process.argv.includes("--suho");
  const j = path.join(MAPA, "mozgani.json");
  const podatki = JSON.parse(fs.readFileSync(j, "utf8"));
  for (const [ime, kljuc] of [["mozgani.glb", "racunalnik"], ["mozgani-telefon.glb", "telefon"]]) {
    const r = await popravi(path.join(MAPA, ime), podatki.prerez.hrbtenjaca, { suho });
    console.log(r.porocilo);
    if (!suho && kljuc === "racunalnik" && r.opis) podatki.prerez.hrbtenjaca = r.opis;
  }
  if (!suho) fs.writeFileSync(j, JSON.stringify(podatki, null, 1) + "\n");
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) await glavni();
