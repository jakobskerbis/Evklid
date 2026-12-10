// Pokritost sodbe s kodo v klepetu (načrt »Dvig AI-inštruktorja na 8,8«, j 3. 12. 2026, faza 0): kolikšen del učenčevih
// korakov presodi koda (server/sodba-koraka.js stepVerdict, naloga prek presolve iz server/live-check.js) in kako
// pravilno. Brez AI, brez strežnika, 0 $. Ista skripta meri pred spremembo in po njej (F1, F2, F6).
//
//   node scripts/meritve/pokritost-sodbe.mjs [--json izid.json]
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
import { presolve } from "../../server/live-check.js";
import { stepVerdict } from "../../server/sodba-koraka.js";
import { wilson } from "./meri-preverjanje.mjs";

const beri = (p) => JSON.parse(fs.readFileSync(new URL(p, import.meta.url), "utf8"));

// Enotna oblika: { set, id, vrsta, naloga, prejsnji (zadnji odgovor inštruktorja), videno, korak, pricakovano }.
export const preskoceni = [];

// isto: true vrne še primere v2, kjer sta naloga in korak v istem sporočilu (AUDIT-119), z oznako isto (izmeri jih ne
// sodi, izmeriCas jih razdeli z razdeliSporocilo); privzeto ostanejo v »preskoceni« kot doslej.
export function nabori({ isto = false } = {}) {
  const out = [];
  preskoceni.length = 0;
  for (const p of beri("../../test/fixtures/napacni-koraki.json").primeri)
    out.push({ set: "koraki", id: p.id, vrsta: p.vrsta || "-", naloga: p.naloga, prejsnji: p.tutor || "", videno: [p.naloga, p.tutor].join("\n"), korak: p.ucenec, pricakovano: p.pravilen ? "pravilno" : "napacno", turns: 2 });
  for (const p of beri("../../test/fixtures/napacni-koraki-matura.json").primeri)
    out.push({ set: "matura", id: p.id, vrsta: p.vrsta, naloga: p.naloga, ucenecPrej: (p.pogovor || []).filter((_, i) => i % 2 === 1), prejsnji: (p.pogovor || []).at(-1) || "", videno: [p.naloga, ...(p.pogovor || [])].join("\n"), korak: p.ucenec, pricakovano: p.pravilen ? "pravilno" : p.vrsta === "delni" ? "nepopolno" : "napacno", turns: 1 + 2 * Math.max(1, (p.pogovor || []).length) });
  const v2 = new URL("../../test/fixtures/zlati-nabor/v2.json", import.meta.url);
  if (fs.existsSync(v2)) {
    for (const p of JSON.parse(fs.readFileSync(v2, "utf8")).primeri.filter((x) => x.skupina === "korak")) {
      const ucenec = [...(p.zgodovina || []).filter((z) => z.vloga === "ucenec").map((z) => z.besedilo), ...p.krogi];
      const tutor = (p.zgodovina || []).filter((z) => z.vloga === "instruktor").map((z) => z.besedilo);
      if (ucenec.length < 2) {
        preskoceni.push(p.id); // naloga in korak v istem sporočilu (AUDIT-119)
        if (isto) out.push({ set: "v2-isto", id: p.id, vrsta: p.vrsta, naloga: "", isto: true, prejsnji: "", videno: "", korak: ucenec[0], pricakovano: ["pravilen", "alternativni"].includes(p.vrsta) ? "pravilno" : p.vrsta === "nepopoln" ? "nepopolno" : "napacno", turns: 0, stopnja: p.profil?.educational_track || "" });
        continue;
      }
      const pricakovano = ["pravilen", "alternativni"].includes(p.vrsta) ? "pravilno" : p.vrsta === "nepopoln" ? "nepopolno" : "napacno";
      out.push({ set: "v2", id: p.id, vrsta: p.vrsta, naloga: ucenec[0], prejsnji: tutor.at(-1) || "", videno: [...(p.zgodovina || []).map((z) => z.besedilo), ...p.krogi.slice(0, -1)].join("\n"), korak: ucenec.at(-1), pricakovano, turns: 1 + 2 * tutor.length, stopnja: p.profil?.educational_track || "" });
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

// ---------------------------------------------------------------------------
// Sodba s SymPy (server/preverjanje/sodba-cas.js, j 6. 12. 2026): ista pot kot v app.js (sodbaKlepeta), ko stepVerdict
// ne sodi, in primeri AUDIT-119 (naloga in korak v istem sporočilu). Brez AI, SymPy lokalno, 0 $.

// Matematično področje naloge (naročilo j, točka 5), po besedilu naloge in koraka.
export function podrocje(besedilo) {
  const t = String(besedilo || "").toLowerCase();
  if (/odvaj|odvod|∫|integr|limit|tangent|stacionarn|ekstrem|narašč|zaporedj|vrst[aei]\b/.test(t)) return "analiza";
  if (/sin|cos|tan|tg|°|radian|kot[a-z]* /.test(t)) return "trigonometrija";
  if (/verjetnost|kock[aeio]|kovanec|mediana|povpreč|odklon|varianc|načinov|permutac|kombinac|izid/.test(t)) return "verjetnost in statistika";
  if (/ploščin|prostornin|površin|vektor|premic|točk[aei]|razdalj|krožnic|trikotnik|kvader|stožec|krogl|trapez|diagonal/.test(t)) return "geometrija";
  if (/km\/h|m\/s|litr|\bkg\b|\bmol|\bcm\b|\bm\^?2|pretvori|hitrost/.test(t)) return "enote in fizika";
  if (/f\(x\)|funkcij|ničl|teme|asimptot|inverz|definicijsk/.test(t)) return "funkcije";
  if (/[a-z]\s*=|reši|enačb|neenačb|sistem|razstavi|poenostavi|[a-z]\^/.test(t)) return "algebra";
  return "aritmetika";
}

// Slepi nabor v obliki nabora za izmeriCas.
export function slepiNabor(d) {
  return d.primeri.map((p) =>
    p.oblika === "isto"
      ? { set: "slepi", id: p.id, vrsta: p.vrsta, naloga: "", isto: true, prejsnji: "", videno: "", korak: p.ucenec, pricakovano: p.pricakovano, turns: 0, podrocjeGen: p.podrocje }
      : { set: "slepi", id: p.id, vrsta: p.vrsta, naloga: p.naloga, prejsnji: p.tutor || "", videno: [p.naloga, p.tutor].join("\n"), korak: p.ucenec, pricakovano: p.pricakovano, turns: 3, podrocjeGen: p.podrocje },
  );
}

export async function izmeriCas(primeri = nabori({ isto: true }), { cas } = {}) {
  const { sodbaKlepeta } = await import("../../server/preverjanje/sodba-klepeta.js");
  const { looksLikeTask } = await import("../../server/live-check.js");
  const vrstice = [];
  for (const p of primeri) {
    const t0 = performance.now();
    let sv = null;
    let pre = false;
    if (!p.isto) {
      const pr = presolve(p.naloga, { first: true, narrow: false });
      pre = !!pr;
      sv = stepVerdict(p.korak, { pre: pr, prevTutor: p.prejsnji, seen: p.videno.slice(-4000), turns: p.turns });
    }
    let sodbaMain = p.isto ? null : razred(sv);
    let v = sv;
    let meritev = null;
    if (!sv) {
      const k = await sodbaKlepeta({ text: p.korak, isFirst: !!p.isto, claimAsked: !p.isto, earlier: p.isto ? [] : [p.naloga, ...(POGOVOR ? p.ucenecPrej || [] : [])], taskMsg: "", firstPre: p.isto ? null : presolve(p.naloga, { first: true, narrow: false }), prevTutorText: p.prejsnji, stepVerdict, presolve, looksLikeTask, cas });
      v = k?.verdict || null;
      meritev = k?.meritev || null;
      if (k?.prvo) pre = !!k.pre || !!k.taskMsg;
    }
    // »rezultat pravilen, besedno opisan postopek nepreverjen«: ni sodba o celoti (ne potrditev ne zavrnitev)
    const sodba = v?.rezultat ? null : razred(v && v.sodba !== null ? v : null);
    vrstice.push({ ...p, pre, sodbaMain, sodba, status: v?.status || meritev?.status || (sodba ? "koda" : "brez"), how: v?.how || null, podrocje: p.podrocjeGen || podrocje(`${p.naloga} ${p.korak}`), ms: performance.now() - t0 });
  }
  return vrstice;
}

const kvantil = (xs, q) => {
  const s = [...xs].sort((a, b) => a - b);
  return s.length ? s[Math.min(s.length - 1, Math.floor(q * s.length))] : 0;
};

export function povzemiCas(vrstice, kljuc = "set") {
  const po = {};
  for (const r of vrstice) (po[r[kljuc]] ||= []).push(r);
  po.skupaj = vrstice;
  const izid = {};
  for (const [ime, rs] of Object.entries(po)) {
    const sodi = rs.filter((r) => r.sodba);
    const slabi = rs.filter((r) => r.pricakovano !== "pravilno" && r.vrsta !== "napacen_postopek");
    const dobri = rs.filter((r) => r.pricakovano === "pravilno");
    izid[ime] = {
      n: rs.length,
      sodbaMain: rs.filter((r) => r.sodbaMain).length,
      sodba: sodi.length,
      pravilnaSodba: sodi.filter((r) => r.sodba === r.pricakovano).length,
      laznePotrditve: slabi.filter((r) => r.sodba === "pravilno").length,
      slabihSSodbo: slabi.filter((r) => r.sodba).length,
      napakaUjeta: slabi.filter((r) => r.sodba && r.sodba !== "pravilno").length,
      slabih: slabi.length,
      lazniAlarmi: dobri.filter((r) => r.sodba === "napacno").length,
      dobrihSSodbo: dobri.filter((r) => r.sodba).length,
      lazneZavrnitve: dobri.filter((r) => r.sodba && r.sodba !== "pravilno").length,
      napacenPostopekPotrjen: rs.filter((r) => r.vrsta === "napacen_postopek" && r.sodba === "pravilno").length,
      delnoPreverjeno: rs.filter((r) => !r.sodba && ["delno_preverjeno", "rezultat"].includes(r.status)).length,
      nepopolno: sodi.filter((r) => r.sodba === "nepopolno").length,
      odpovedi: rs.filter((r) => !r.sodba).length,
      p50: kvantil(rs.map((r) => r.ms), 0.5),
      p95: kvantil(rs.map((r) => r.ms), 0.95),
      p99: kvantil(rs.map((r) => r.ms), 0.99),
    };
  }
  return izid;
}

export function porociloCas(izid, naslov = "nabor") {
  const ms = (x) => `${x.toFixed(0)} ms`;
  const v = [`| ${naslov} | primerov | koda presodi zdaj (main) | koda presodi s SymPy | pravilna sodba (od presojenih) | lažne potrditve (od presojenih napačnih) | ujete napake (od vseh napačnih) | lažne zavrnitve (od presojenih pravilnih) | delno preverjeno brez sodbe | brez sodbe (varna odpoved) | čas p50 / p95 / p99 |`, "|---|---|---|---|---|---|---|---|---|---|---|"];
  for (const [ime, s] of Object.entries(izid))
    v.push(`| ${ime} | ${s.n} | ${kn(s.sodbaMain, s.n)} | ${kn(s.sodba, s.n)} | ${kn(s.pravilnaSodba, s.sodba)} | ${kn(s.laznePotrditve, s.slabihSSodbo)} | ${kn(s.napakaUjeta, s.slabih)} | ${kn(s.lazneZavrnitve, s.dobrihSSodbo)} | ${s.delnoPreverjeno} | ${s.odpovedi} | ${ms(s.p50)} / ${ms(s.p95)} / ${ms(s.p99)} |`);
  return v.join("\n");
}

// --pogovor: učenčeva vmesna sporočila iz »pogovor« (lihi indeksi; začne inštruktor) gredo v earlier kot v aplikaciji,
// kjer koda sodi le, ko je naloga zadnje učenčevo sporočilo pred korakom (brez stikala: naloga takoj pred korakom)
const POGOVOR = process.argv.includes("--pogovor");
if (import.meta.url === `file://${process.argv[1]}` && process.argv.includes("--cas")) {
  const { casStop } = await import("../../server/cas.js");
  // --gen [n]: dodaj generirane primere z referenco po konstrukciji (scripts/meritve/generiraj-sodbe.mjs), --samo-gen: le te
  const gi = process.argv.indexOf("--gen");
  const samoGen = process.argv.includes("--samo-gen");
  let primeri = samoGen ? [] : nabori({ isto: true });
  if (gi > 0 || samoGen) {
    const { generiraj } = await import("./generiraj-sodbe.mjs");
    const n = Number(process.argv[gi + 1]) || 2400;
    primeri = primeri.concat(generiraj({ n }));
  }
  // --slepi [pot]: slepi nabor (napisal ločen agent, ki ni videl kode; test/fixtures/slepi-nabor-v1.json)
  const si = process.argv.indexOf("--slepi");
  if (si > 0) {
    const pot = process.argv[si + 1] && !process.argv[si + 1].startsWith("--") ? process.argv[si + 1] : new URL("../../test/fixtures/slepi-nabor-v1.json", import.meta.url);
    primeri = primeri.concat(slepiNabor(JSON.parse(fs.readFileSync(pot, "utf8"))));
  }
  // --matura2: slepi nabor maturitetnih korakov (326, napisal ločen agent, ki ni videl kode, oznake preverjene s SymPy;
  // 10. 12. 2026). Po njem se ne uglašuje: služi le za pošteno merjenje pokritosti preverljivih korakov.
  if (process.argv.includes("--matura2"))
    for (const p of JSON.parse(fs.readFileSync(new URL("../../test/fixtures/slepi-matura-koraki.json", import.meta.url), "utf8")).primeri)
      primeri.push({ set: "matura2", id: p.id, vrsta: p.vrsta, naloga: p.naloga, ucenecPrej: (p.pogovor || []).filter((_, i) => i % 2 === 1), prejsnji: (p.pogovor || []).at(-1) || "", videno: [p.naloga, ...(p.pogovor || [])].join("\n"), korak: p.ucenec, pricakovano: p.pravilen ? "pravilno" : p.vrsta === "delni" ? "nepopolno" : "napacno", turns: 1 + 2 * Math.max(1, (p.pogovor || []).length), podrocjeGen: p.podrocje });
  const vrstice = await izmeriCas(primeri);
  console.log(porociloCas(povzemiCas(vrstice)));
  if (vrstice.some((r) => r.predloga)) {
    console.log("");
    console.log(porociloCas(povzemiCas(vrstice.filter((r) => r.predloga), "predloga"), "predloga (generirano)"));
  }
  console.log("");
  console.log(porociloCas(povzemiCas(vrstice, "podrocje"), "področje"));
  console.log("");
  console.log(porociloCas(povzemiCas(vrstice.map((r) => ({ ...r, stopnja: r.stopnja || "brez oznake" })), "stopnja"), "stopnja (v2)"));
  const zg = vrstice.filter((r) => r.sodba && r.sodba !== r.pricakovano);
  if (zg.length) console.log("\nSodba se ne ujema s pričakovanim: " + zg.slice(0, 60).map((r) => `${r.set}/${r.id} (koda ${r.sodba}, pričakovano ${r.pricakovano})`).join("; "));
  const i = process.argv.indexOf("--json");
  if (i > 0) fs.writeFileSync(process.argv[i + 1], JSON.stringify({ datum: new Date().toISOString(), izid: povzemiCas(vrstice), vrstice: vrstice.map(({ set, id, vrsta, predloga, pricakovano, sodbaMain, sodba, status, how, podrocje, ms }) => ({ set, id, vrsta, predloga, pricakovano, sodbaMain, sodba, status, how, podrocje, ms: Math.round(ms) })) }, null, 1));
  casStop();
} else if (import.meta.url === `file://${process.argv[1]}`) {
  const vrstice = izmeri();
  const izid = povzemi(vrstice);
  console.log(porocilo(izid, vrstice));
  const i = process.argv.indexOf("--json");
  if (i > 0) fs.writeFileSync(process.argv[i + 1], JSON.stringify({ datum: new Date().toISOString(), izid, vrstice: vrstice.map(({ set, id, vrsta, pricakovano, sodba, pre }) => ({ set, id, vrsta, pricakovano, sodba, pre })) }, null, 1));
}
