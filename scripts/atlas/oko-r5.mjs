// Oko krog r5 (ocena r2: »živec se od zadaj konča z zaobljenim belim koncem nad kitnim obročem namesto v obroču«):
// node scripts/atlas/oko-r5.mjs [--suho]. Teče po oko-zivec.mjs. Živec in duralna ovojnica se končata v ravnini
// skupnega kitnega obroča (anulus Zinni, ravnina skozi težišče obroča pravokotno na os živca na koncu, ODMIK za njim):
// oglišča za to ravnino se stisnejo vzdolž osi v pas STISK za njo (skoraj ravna kapa v obroču, brez kupole), konec živca v oko.json
// (tkiva.živec.konec.sredisce) se premakne na to ravnino. Okvirji pogledov ostanejo enako veliki v metrih.
// Ponovljivo: vozlišči dobita extras »r5«.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { NodeIO } from "@gltf-transform/core";
import { ALL_EXTENSIONS } from "@gltf-transform/extensions";
import * as G from "./zile-mreza.mjs";

const MAPA = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..", "public", "3d", "modeli", "organi-3d");
export const ODMIK = 0.0002, STISK = 0.00005; // konec 0,2 mm za težiščem obroča (znotraj debeline obroča); kapa 0,05 mm

const suho = process.argv.includes("--suho");
const io = new NodeIO().registerExtensions(ALL_EXTENSIONS);

async function polmerModela(f) {
  const doc = await io.read(f);
  const W = [];
  for (const n of doc.getRoot().listNodes()) if (n.getMesh()) W.push(...G.preberi(n, n.getMesh().listPrimitives()[0]).W);
  const lo = [1, 1, 1], hi = [-1, -1, -1];
  for (const p of W) for (let c = 0; c < 3; c++) (lo[c] = Math.min(lo[c], p[c])), (hi[c] = Math.max(hi[c], p[c]));
  const c = lo.map((v, k) => (v + hi[k]) / 2);
  let r = 0;
  for (const p of W) r = Math.max(r, G.v3.dist(p, c));
  return r;
}

const jPot = path.join(MAPA, "oko.json");
const podatki = JSON.parse(fs.readFileSync(jPot, "utf8"));
const konec = podatki.tkiva["živec"].konec;
const a = G.v3.norm(konec.os);
const r0 = await polmerModela(path.join(MAPA, "oko.glb"));
let nov = null;
for (const ime of ["oko.glb", "oko-telefon.glb"]) {
  const doc = await io.read(path.join(MAPA, ime));
  const vozli = doc.getRoot().listNodes();
  const zivec = vozli.find((n) => /^Optic nerve/.test(n.getName())), ovoj = vozli.find((n) => /^Dural sheath/.test(n.getName()));
  const obroc = vozli.find((n) => /^Common tendinous ring/.test(n.getName()));
  if (zivec.getExtras()?.r5) console.log(`${ime}: živec r5 že narejen`);
  else {
    const W = G.preberi(obroc, obroc.getMesh().listPrimitives()[0]).W;
    const c = W.reduce((s, p) => G.v3.add(s, G.v3.mul(p, 1 / W.length)), [0, 0, 0]);
    const q = G.v3.add(konec.sredisce, G.v3.mul(a, G.v3.dot(G.v3.sub(c, konec.sredisce), a) + ODMIK));
    console.log(`${ime}: konec živca ${(G.v3.dot(G.v3.sub(konec.sredisce, q), a) * 1000).toFixed(2)} mm za ravnino obroča`);
    for (const n of [zivec, ovoj]) {
      const prim = n.getMesh().listPrimitives()[0];
      const m = G.preberi(n, prim);
      let k = 0, smax = 0;
      for (let i = 0; i < m.P.length / 3; i++) smax = Math.max(smax, G.v3.dot(G.v3.sub([m.P[i * 3], m.P[i * 3 + 1], m.P[i * 3 + 2]], q), a));
      for (let i = 0; i < m.P.length / 3; i++) {
        const p = [m.P[i * 3], m.P[i * 3 + 1], m.P[i * 3 + 2]], s = G.v3.dot(G.v3.sub(p, q), a);
        if (s <= 0) continue;
        // stisk vzdolž osi (monotono, STISK na konec): ploskve kupole ostanejo nezložene in neizrojene
        for (let c3 = 0; c3 < 3; c3++) m.P[i * 3 + c3] -= a[c3] * (s - STISK * (s / smax));
        G.nastaviAtribut(m, "NORMAL", i, a); // normala ravne kape vzdolž osi (kupola je imela normale navzven)
        k++;
      }
      G.zapisi(doc, n, prim, m);
      n.setExtras({ ...(n.getExtras() || {}), r5: 1 });
      console.log(`  ${n.getName()}: ${k} oglišč na ravnino obroča`);
    }
    if (ime === "oko.glb") nov = q;
  }
  if (!suho) await io.write(path.join(MAPA, ime), doc);
}
if (!suho && nov) {
  konec.sredisce = nov.map((x) => +x.toFixed(5));
  const k = r0 / (await polmerModela(path.join(MAPA, "oko.glb")));
  if (Math.abs(k - 1) > 1e-4) for (const p of Object.values(podatki.pogledi || {})) if (p.okvir) for (const kl of ["polmer", "polmerTelefon"]) if (p.okvir[kl]) p.okvir[kl] = +(p.okvir[kl] * k).toFixed(4);
  console.log(`okvir: polmer modela ×${(1 / k).toFixed(4)}`);
  fs.writeFileSync(jPot, JSON.stringify(podatki, null, 1) + "\n");
}
