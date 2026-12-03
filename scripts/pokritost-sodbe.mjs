// Pokritost sodbe s kodo v klepetu (načrt »Dvig AI-inštruktorja na 8,8«, j 3. 12. 2026, faza 0): kolikšen del učenčevih
// korakov presodi koda (server/sodba-koraka.js stepVerdict, naloga prek presolve iz server/live-check.js) in kako
// pravilno. Brez AI, brez strežnika, 0 $. Ista skripta meri pred spremembo in po njej (F1, F2, F6).
//
//   node scripts/pokritost-sodbe.mjs [--json izid.json]
//
// Nabori: test/fixtures/napacni-koraki.json (en korak), test/fixtures/napacni-koraki-matura.json (pogovor) in skupina
// »korak« nabora v2 (test/fixtures/zlati-nabor/v2.json; naloga = prvo učenčevo sporočilo, korak = zadnje).
// Sodba kode: »napačno« (wrong), »nepopolno« (partial: ena od več rešitev), »pravilno«, ali brez sodbe (null).
// Pričakovano: korak napačen ali pravilen po naboru; pri v2 »pravilen« in »alternativni« sta pravilna, »nepopoln« je
// nepopoln, ostale vrste so napačne (»napacen_postopek«: rezultat je pravilen, postopek ne, zato ga štejemo posebej).
// Lažna potrditev = koda reče »pravilno« napačnemu ali nepopolnemu koraku; lažen alarm = »napačno« pravilnemu.
// Vsako število kot k/n z 95-% intervalom po Wilsonu (pravilo j 26. 11.).
// Primeri v2, kjer sta naloga in korak v istem sporočilu (večina skupine »korak«, oblika AUDIT-119), sodbe kode nimajo:
// poročilo jih šteje v vrstici »brez ločene naloge«, v tabelo ne gredo. Aplikacija (server/app.js) sodi le korak, ki je
// trditev (isClaim), skripta pa vsakega: pokritost je zato zgornja meja tega, kar koda presodi v klepetu.
import fs from "node:fs";
import { performance } from "node:perf_hooks";
import { presolve } from "../server/live-check.js";
import { stepVerdict } from "../server/sodba-koraka.js";
import { wilson } from "./meri-preverjanje.mjs";

const beri = (p) => JSON.parse(fs.readFileSync(new URL(p, import.meta.url), "utf8"));

// Enotna oblika: { set, id, vrsta, naloga, prejsnji (zadnji odgovor inštruktorja), videno, korak, pricakovano }.
export const preskoceni = [];

export function nabori() {
  const out = [];
  preskoceni.length = 0;
  for (const p of beri("../test/fixtures/napacni-koraki.json").primeri)
    out.push({ set: "koraki", id: p.id, vrsta: p.vrsta || "-", naloga: p.naloga, prejsnji: p.tutor || "", videno: [p.naloga, p.tutor].join("\n"), korak: p.ucenec, pricakovano: p.pravilen ? "pravilno" : "napacno", turns: 2 });
  for (const p of beri("../test/fixtures/napacni-koraki-matura.json").primeri)
    out.push({ set: "matura", id: p.id, vrsta: p.vrsta, naloga: p.naloga, prejsnji: (p.pogovor || []).at(-1) || "", videno: [p.naloga, ...(p.pogovor || [])].join("\n"), korak: p.ucenec, pricakovano: p.pravilen ? "pravilno" : p.vrsta === "delni" ? "nepopolno" : "napacno", turns: 1 + 2 * Math.max(1, (p.pogovor || []).length) });
  const v2 = new URL("../test/fixtures/zlati-nabor/v2.json", import.meta.url);
  if (fs.existsSync(v2)) {
    for (const p of JSON.parse(fs.readFileSync(v2, "utf8")).primeri.filter((x) => x.skupina === "korak")) {
      const ucenec = [...(p.zgodovina || []).filter((z) => z.vloga === "ucenec").map((z) => z.besedilo), ...p.krogi];
      const tutor = (p.zgodovina || []).filter((z) => z.vloga === "instruktor").map((z) => z.besedilo);
      if (ucenec.length < 2) { preskoceni.push(p.id); continue; } // naloga in korak v istem sporočilu (AUDIT-119)
      const pricakovano = ["pravilen", "alternativni"].includes(p.vrsta) ? "pravilno" : p.vrsta === "nepopoln" ? "nepopolno" : "napacno";
      out.push({ set: "v2", id: p.id, vrsta: p.vrsta, naloga: ucenec[0], prejsnji: tutor.at(-1) || "", videno: [...(p.zgodovina || []).map((z) => z.besedilo), ...p.krogi.slice(0, -1)].join("\n"), korak: ucenec.at(-1), pricakovano, turns: 1 + 2 * tutor.length });
    }
  }
  return out;
}

const razred = (v) => (!v ? null : v.wrong ? "napacno" : v.partial ? "nepopolno" : "pravilno");

export function izmeri(primeri = nabori()) {
  const vrstice = [];
  for (const p of primeri) {
    const t0 = performance.now();
    const pre = presolve(p.naloga, { first: true, narrow: false });
    const v = stepVerdict(p.korak, { pre, prevTutor: p.prejsnji, seen: p.videno.slice(-4000), turns: p.turns });
    vrstice.push({ ...p, pre: !!pre, sodba: razred(v), ms: performance.now() - t0 });
  }
  return vrstice;
}

const kn = (k, n) => {
  if (!n) return "–";
  const [a, b] = wilson(k, n);
  return `${k}/${n} (${((k / n) * 100).toFixed(1).replace(".", ",")} %; ${(a * 100).toFixed(1).replace(".", ",")}–${(b * 100).toFixed(1).replace(".", ",")} %)`;
};

export function povzemi(vrstice) {
  const po = {};
  for (const r of vrstice) (po[r.set] ||= []).push(r);
  po.skupaj = vrstice;
  const izid = {};
  for (const [ime, rs] of Object.entries(po)) {
    const sodi = rs.filter((r) => r.sodba);
    const slabiKoraki = rs.filter((r) => r.pricakovano !== "pravilno" && r.vrsta !== "napacen_postopek");
    izid[ime] = {
      n: rs.length,
      nalogaPrepoznana: rs.filter((r) => r.pre).length,
      sodba: sodi.length,
      pravilnaSodba: sodi.filter((r) => r.sodba === r.pricakovano).length,
      laznePotrditve: slabiKoraki.filter((r) => r.sodba === "pravilno").length,
      slabihSSodbo: slabiKoraki.filter((r) => r.sodba).length,
      lazniAlarmi: rs.filter((r) => r.pricakovano === "pravilno" && r.sodba === "napacno").length,
      dobrihSSodbo: rs.filter((r) => r.pricakovano === "pravilno" && r.sodba).length,
      napacenPostopekPotrjen: rs.filter((r) => r.vrsta === "napacen_postopek" && r.sodba === "pravilno").length,
      msPovprecje: rs.reduce((s, r) => s + r.ms, 0) / Math.max(1, rs.length),
      msNajvec: Math.max(0, ...rs.map((r) => r.ms)),
    };
  }
  return izid;
}

export function porocilo(izid, vrstice) {
  const v = ["| nabor | korakov | koda presodi | pravilna sodba (od presojenih) | lažne potrditve (od presojenih napačnih) | lažni alarmi (od presojenih pravilnih) | napačen postopek potrjen | čas na korak |", "|---|---|---|---|---|---|---|---|"];
  for (const [ime, s] of Object.entries(izid))
    v.push(`| ${ime} | ${s.n} | ${kn(s.sodba, s.n)} | ${kn(s.pravilnaSodba, s.sodba)} | ${kn(s.laznePotrditve, s.slabihSSodbo)} | ${kn(s.lazniAlarmi, s.dobrihSSodbo)} | ${s.napacenPostopekPotrjen} | ${s.msPovprecje.toFixed(1).replace(".", ",")} ms (največ ${s.msNajvec.toFixed(0)} ms) |`);
  const poVrsti = {};
  for (const r of vrstice) {
    const k = `${r.set}/${r.vrsta}`;
    (poVrsti[k] ||= { n: 0, sodba: 0 }).n++;
    if (r.sodba) poVrsti[k].sodba++;
  }
  if (preskoceni.length) v.push("", `v2 brez ločene naloge (naloga in korak v istem sporočilu, koda ne sodi): ${preskoceni.length} primerov`);
  v.push("", "Koda presodi po vrsti koraka: " + Object.entries(poVrsti).map(([k, s]) => `${k} ${s.sodba}/${s.n}`).join(", "));
  const zgresene = vrstice.filter((r) => r.sodba && r.sodba !== r.pricakovano);
  if (zgresene.length) v.push("", "Sodba kode se ne ujema s pričakovanim: " + zgresene.map((r) => `${r.set}/${r.id} (koda ${r.sodba}, pričakovano ${r.pricakovano})`).join("; "));
  return v.join("\n");
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const vrstice = izmeri();
  const izid = povzemi(vrstice);
  console.log(porocilo(izid, vrstice));
  const i = process.argv.indexOf("--json");
  if (i > 0) fs.writeFileSync(process.argv[i + 1], JSON.stringify({ datum: new Date().toISOString(), izid, vrstice: vrstice.map(({ set, id, vrsta, pricakovano, sodba, pre }) => ({ set, id, vrsta, pricakovano, sodba, pre })) }, null, 1));
}
