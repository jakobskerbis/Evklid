#!/usr/bin/env node
// Popis matematičnih trditev v Evklidu in delež, ki je dokazan v Leanu (j, 10. 12. 2026: »Naj pokriva vse
// matematične trditve mogoče in smiselno«; načrt https://claude.ai/artifact/Cqk1yXE6TwTBy7abpYaKuf).
//
// Kaj šteje kot trditev (smiselno = natančna matematična izjava):
// - lekcije: vsaka vrstica z matematiko ($…$ ali $$…$$), v kateri je relacija (=, <, >, ≤, ≥, ≠, ⇒, ⇔, ≡ …),
//   in vsaka besedna trditev, ki je že dokazana (njen citat je v lean/trditve.json);
//   brez glave (frontmatter), vrstic »Podatki«/»Iščemo« (to so dani podatki, ne trditve) in »≈« brez druge
//   relacije (zaokrožena vrednost, ne točna trditev);
// - generatorji nalog: vsak različen splošen obrazec, ki ga generator pokaže pod »Pokaži formulo« (polje `formula`
//   pri ravneh 1–3 in semenih 1–40; splošen = ima relacijo zunaj \text{…} in nobenega večmestnega ali decimalnega
//   števila, torej ni le izračun z danimi podatki); obrazec, ki je v Leanu naveden kot »iz:« (definicija ali naravni
//   zakon), ni trditev in se šteje posebej;
// - pravila jedra: vsak izrek Lean, ki ga navaja sodba jedra (server/preverjanje/jedro*).
// Dokazana: vrstica lekcije vsebuje citat (»besedilo«, vsaj 15 znakov brez presledkov) izreka iz lean/trditve.json;
// pravilo jedra ima izrek v
// lean/Evklid/Jedro/MaturaVR.lean; obrazec generatorja je dobesedno (brez presledkov) naveden kot »obrazec: »…««
// v docstringu izreka v lean/Evklid/Generatorji/*.lean.
// Uporaba: node scripts/lean-popis.mjs [--json]
import fs from "node:fs";
import path from "node:path";
import { deklaracije, jePredpostavka, implikacija, uporabi } from "./lean-lekcije.mjs";

const ROOT = path.resolve(import.meta.dirname, "..");
const LEKCIJE = path.join(ROOT, "content", "lessons");

const MATEMATIKA = /\$\$([^$]+)\$\$|\$([^$]+)\$/g;
const RELACIJA = /(?<![\\a-zA-Z])(?:=|<|>|≤|≥|≠|⇒|⇔|≡|→)|\\(?:le|ge|leq|geq|neq|ne|lt|gt|Rightarrow|Leftrightarrow|iff|equiv|implies)(?![a-zA-Z])/;
const PRIBLIZNO = /≈|\\approx/;
const DANO = /^\s*(?:[-*]\s*)?\*\*(?:Podatki|Iščemo|Dano|Iskano)/i;

const normaliziraj = (s) => s.replace(/\s+/g, "");
// citat in vrstica lekcije tudi brez LaTeX \, \; \: \! (lean/trditve.json jih nima, glej normaliziraj v lean-lekcije.mjs)
// (»\\ « med vrsticama matrike je v zapisih skrajšan na »\ «, zato gre ven na obeh straneh)
const brezRazmikov = (s) => normaliziraj(s.replace(/\\\\\s*/g, "").replace(/\\[,;:! ]/g, ""));

/** Vrstice lekcije, ki so matematične trditve; z `citati` štejejo tudi besedne trditve, ki so dokazane. */
export function trditveLekcije(besedilo, citati = []) {
  let vrstice = besedilo.split("\n");
  if (vrstice[0]?.trim() === "---") {
    const konec = vrstice.indexOf("---", 1);
    if (konec > 0) vrstice = vrstice.slice(konec + 1);
  }
  const out = [];
  for (const v of vrstice) {
    if (DANO.test(v)) continue;
    const deli = [...v.matchAll(MATEMATIKA)].map((m) => m[1] ?? m[2]);
    if (deli.some((d) => RELACIJA.test(d.replace(PRIBLIZNO, ""))) || (v.trim() && dokazana(v, citati))) out.push(v.trim());
  }
  return out;
}

// citat, krajši od tega (brez presledkov), je preveč splošen (»($9$.)«), da bi z njim vrstico šteli za dokazano
const NAJKRAJSI_CITAT = 15;
/** Ali je vrstica dokazana: vsebuje dovolj dolg citat izreka. */
export function dokazana(vrstica, citati) {
  const n = brezRazmikov(vrstica);
  return citati.some((c) => c.length >= NAJKRAJSI_CITAT && n.includes(c));
}

function lekcije() {
  const out = [];
  for (const pot of fs.readdirSync(LEKCIJE, { withFileTypes: true })) {
    if (!pot.isDirectory()) continue;
    for (const f of fs.readdirSync(path.join(LEKCIJE, pot.name))) {
      if (f.endsWith(".md")) out.push(path.join("content", "lessons", pot.name, f));
    }
  }
  return out.sort();
}

const PODROCJE = (vir) => {
  const pot = vir.split("/")[2];
  const p = pot.split("-")[0];
  return ["MAT", "FIZ", "KEM", "UNI"].includes(p) ? p : "drugo";
};

const DANA_STEVILA = /\d{2,}|\d(?:[.,]|\{,\})\d/;
const RELACIJA_OBRAZCA = /(?<![\\a-zA-Z])(?:=|<|>|≤|≥|≠|⇒|⇔|≡|→)|\\(?:le|ge|leq|geq|neq|ne|lt|gt|Rightarrow|Leftrightarrow|iff|equiv|implies|mapsto|to)(?![a-zA-Z])/;
/** Ali je obrazec splošen (trditev z relacijo, ne izračun z danimi števili). */
// stopinje (180°, 360°) in odstotki (· 100 %) so del splošnega obrazca, ne dani podatki
const STALNA_STEVILA = /\d+\s*\^\s*\{?\s*\\circ\s*\}?|(?<!\d)100\s*(?:\\[,;!]\s*)?\\%/g;
export function splosenObrazec(f) {
  return typeof f === "string" && RELACIJA_OBRAZCA.test(f.replace(/\\text\{[^}]*\}/g, "")) && !DANA_STEVILA.test(f.replace(STALNA_STEVILA, "°"));
}

/** Različni splošni obrazci vseh generatorjev: Map obrazec (brez presledkov) → predmet (MAT/FIZ/KEM/UNI/drugo) prvega
 * generatorja. Map ima še `brezObrazca`: { predmet: število generatorjev, ki ne pokažejo nobenega splošnega obrazca }. */
export async function obrazciGeneratorjev() {
  const { GENERATORS, generateTask } = await import(path.join(ROOT, "server", "practice", "index.js"));
  const out = new Map();
  out.brezObrazca = {};
  for (const g of GENERATORS) {
    const p = String((g.topics || [])[0] || "?").split("-")[0];
    const predmet = ["MAT", "FIZ", "KEM", "UNI"].includes(p) ? p : "drugo";
    let ima = false;
    // vse teme generatorja: v drugi temi lahko pokaže drug obrazec
    for (const tema of g.topics || []) for (let raven = 1; raven <= 3; raven++) {
      for (let seme = 1; seme <= 40; seme++) {
        let t;
        try {
          t = generateTask(tema, raven, seme, "sl", null, g.id);
        } catch {
          continue;
        }
        for (const f of [].concat(t?.formula || [])) {
          // isti obrazec z drugačnimi presledki je ena trditev
          if (!splosenObrazec(f)) continue;
          ima = true;
          if (!out.has(normaliziraj(f))) out.set(normaliziraj(f), predmet);
        }
      }
    }
    if (!ima) out.brezObrazca[predmet] = (out.brezObrazca[predmet] || 0) + 1;
  }
  return out;
}

export const VRSTE_OBRAZCEV = Object.freeze(["trditev", "definicija", "naloga", "postopek", "napacno"]);
/** Razvrstitev obrazcev generatorjev: { obrazec brez presledkov: vrsta }. */
export function vrsteObrazcev() {
  return JSON.parse(fs.readFileSync(path.join(ROOT, "scripts", "lean-obrazci-vrste.json"), "utf8"));
}

/** Citati »obrazec: »…«« (dokazani) in »iz: »…«« (definicije, zakoni) iz besedila Leana. Obrazec iz docstringa z
 * vrstico »pogoj: »…«« je dokazan le pod pogojem, ki ga prikazani obrazec ne pove (npr. √(a²) = a pri a ≥ 0): je v
 * `sPogojem`, razen če ga brez pogoja navaja še drug izrek. Šteje samo docstring
 * javnega izreka (razčlenjevalnik iz scripts/lean-lekcije.mjs: komentarji in nizi so zakriti, zakomentiran izrek ne
 * šteje; besedilo za `#exit` se ne prevede, zato ne šteje); »iz:« šteje samo ob »obrazec:« v istem docstringu (sicer bi
 * osamljen »iz:« skril pravo trditev iz imenovalca). */
export function citatiIzLeana(src) {
  const dokazani = new Set(), definicije = new Set(), sPogojem = new Set(), brezPogoja = new Set();
  const izhod = src.search(/^#exit\b/m);
  for (const d of deklaracije(izhod >= 0 ? src.slice(0, izhod) : src)) {
    if (d.vrsta !== "theorem" || d.privatno || !d.doc) continue;
    const vrstice = [...d.doc.text.matchAll(/^\s*(obrazec|iz):\s*»(.+)«/gm)];
    if (!vrstice.some((m) => m[1] === "obrazec")) continue;
    const pogoj = /^\s*pogoj:\s*».+«/m.test(d.doc.text);
    for (const m of vrstice) {
      if (m[1] !== "obrazec") definicije.add(normaliziraj(m[2]));
      else {
        dokazani.add(normaliziraj(m[2]));
        (pogoj ? sPogojem : brezPogoja).add(normaliziraj(m[2]));
      }
    }
  }
  for (const f of brezPogoja) sPogojem.delete(f);
  return { dokazani, definicije, sPogojem };
}

/** Izreki s predpostavkami (ali »→« v sklepu), ki nimajo primera izpolnljivosti: `example` brez lastnih predpostavk, ki
 * izrek uporabi na argumentih (docs/lean.md; isto pravilo kot scripts/lean-lekcije.mjs za lekcije). */
export function brezPrimera(src) {
  const decl = deklaracije(src);
  const sprem = (d) => new Set(d.binderji.flatMap((b) => b.imena));
  const hip = (d) => (b) => jePredpostavka(b, sprem(d));
  const primeri = decl.filter((d) => {
    if (d.vrsta !== "example") return false;
    const telo = d.koda.slice(d.telo - d.start + 2).trimStart();
    return !d.binderji.some(hip(d)) && !implikacija(d.izjava, ["∧"]) && !/^(?:fun|λ)(?![\p{L}\p{N}_'!?])/u.test(telo);
  });
  return decl
    .filter((t) => t.vrsta === "theorem" && !t.privatno && (t.binderji.some(hip(t)) || implikacija(t.izjava)))
    .filter((t) => !primeri.some((e) => uporabi(e.koda, t, e.ns, sprem(t))))
    .map((t) => t.ime);
}

function citatiObrazcev() {
  const dir = path.join(ROOT, "lean", "Evklid", "Generatorji");
  const dokazani = new Set(), definicije = new Set(), sPogojem = new Set(), brezPogoja = new Set();
  for (const f of fs.existsSync(dir) ? fs.readdirSync(dir).filter((f) => f.endsWith(".lean")) : []) {
    const c = citatiIzLeana(fs.readFileSync(path.join(dir, f), "utf8"));
    c.dokazani.forEach((x) => dokazani.add(x));
    c.definicije.forEach((x) => definicije.add(x));
    c.dokazani.forEach((x) => (c.sPogojem.has(x) ? sPogojem : brezPogoja).add(x));
  }
  // obrazec, ki ga brez pogoja dokaže izrek v kateri koli datoteki, ni »s pogojem« (enako pravilo kot v citatiIzLeana)
  for (const f of brezPogoja) sPogojem.delete(f);
  return { dokazani, definicije, sPogojem };
}

export async function popis() {
  const kazalo = JSON.parse(fs.readFileSync(path.join(ROOT, "lean", "trditve.json"), "utf8"));
  const citatiPoViru = new Map();
  for (const t of Array.isArray(kazalo) ? kazalo : Object.values(kazalo)) {
    if (!t.vir || !t.besedilo) continue;
    if (!citatiPoViru.has(t.vir)) citatiPoViru.set(t.vir, []);
    citatiPoViru.get(t.vir).push(brezRazmikov(t.besedilo));
  }
  const podrocja = {};
  const dodaj = (k, vseh, dok, lekcija) => {
    const p = (podrocja[k] ??= { trditev: 0, dokazanih: 0, lekcij: 0, lekcijZDokazom: 0 });
    p.trditev += vseh;
    p.dokazanih += dok;
    if (lekcija) {
      p.lekcij++;
      if (dok > 0) p.lekcijZDokazom++;
    }
  };
  for (const vir of lekcije()) {
    const citati = citatiPoViru.get(vir) || [];
    const tr = trditveLekcije(fs.readFileSync(path.join(ROOT, vir), "utf8"), citati);
    if (!tr.length) continue;
    dodaj(PODROCJE(vir), tr.length, tr.filter((v) => dokazana(v, citati)).length, true);
  }
  // generatorji: različni splošni obrazci; dokazan = naveden kot »obrazec:« v lean/Evklid/Generatorji/*.lean
  const { dokazani, definicije, sPogojem } = citatiObrazcev();
  const obrazci = await obrazciGeneratorjev();
  podrocja.definicijGeneratorjev = 0;
  podrocja.generatorjevBrezObrazca = obrazci.brezObrazca;
  // razvrstitev obrazcev (scripts/lean-obrazci-vrste.json): v imenovalcu so trditve, še nerazvrščeni in »napacno«;
  // definicije, enačbe naloge in postopki niso trditve za dokaz. »napacno« = trditev, ki je brez pogoja ob obrazcu
  // napačna (npr. vsota geometrijske vrste brez |q| < 1): ostane v imenovalcu kot nedokazana (tako zapisana se ne da dokazati) in je na seznamu za popravek
  // generatorja; pogoj, zapisan v obrazcu (»s = a₁/(1 − q), |q| < 1«), naredi trditev.
  const vrste = vrsteObrazcev();
  podrocja.vrsteObrazcev = {};
  podrocja.napacniObrazci = [];
  podrocja.obrazciSPogojem = []; // dokazani le pod pogojem iz okvira naloge, ki ga obrazec ne pove (vrstica »pogoj:«)
  for (const [f, predmet] of obrazci) {
    if (definicije.has(normaliziraj(f))) {
      podrocja.definicijGeneratorjev++;
      continue;
    }
    const vrsta = vrste[normaliziraj(f)];
    if (vrsta && vrsta !== "trditev") podrocja.vrsteObrazcev[vrsta] = (podrocja.vrsteObrazcev[vrsta] || 0) + 1;
    if (vrsta === "napacno") podrocja.napacniObrazci.push(f);
    else if (vrsta && vrsta !== "trditev") continue;
    dodaj(`obrazci generatorjev ${predmet}`, 1, dokazani.has(normaliziraj(f)) ? 1 : 0, false);
    if (sPogojem.has(normaliziraj(f))) podrocja.obrazciSPogojem.push(f);
  }
  // pravila jedra: izreki, ki jih navajajo sodbe jedra (server/preverjanje/jedro*.js in jedro/*.js), in ali obstajajo
  const lean = fs.readFileSync(path.join(ROOT, "lean", "Evklid", "Jedro", "MaturaVR.lean"), "utf8");
  const vsiIzreki = new Set([...lean.matchAll(/^(?:theorem|lemma)\s+([a-z]{3}_\d{3})\b/gm)].map((m) => m[1]));
  const imena = new Set();
  const P = path.join(ROOT, "server", "preverjanje");
  const datoteke = [
    ...fs.readdirSync(P).filter((f) => /^jedro.*\.js$/.test(f)).map((f) => path.join(P, f)),
    ...fs.readdirSync(path.join(P, "jedro")).filter((f) => f.endsWith(".js")).map((f) => path.join(P, "jedro", f)),
  ];
  for (const f of datoteke) for (const m of fs.readFileSync(f, "utf8").matchAll(/["']([a-z]{3}_\d{3})["']/g)) imena.add(m[1]);
  dodaj("pravila jedra (navedena v sodbi)", imena.size, [...imena].filter((i) => vsiIzreki.has(i)).length, false);
  podrocja.izrekovJedra = vsiIzreki.size;
  return podrocja;
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const p = await popis();
  if (process.argv.includes("--json")) console.log(JSON.stringify(p, null, 2));
  else {
    console.log("področje\ttrditev\tdokazanih\tdelež (večje je boljše)\tlekcij z dokazom");
    let vs = 0, ds = 0;
    for (const [k, v] of Object.entries(p).sort()) {
      if (typeof v !== "object" || !("trditev" in v)) continue; // števci, ne področja
      vs += v.trditev;
      ds += v.dokazanih;
      const l = v.lekcij ? `${v.lekcijZDokazom}/${v.lekcij}` : "–";
      console.log(`${k}\t${v.trditev}\t${v.dokazanih}\t${((100 * v.dokazanih) / v.trditev).toFixed(1)} %\t${l}`);
    }
    console.log(`skupaj\t${vs}\t${ds}\t${((100 * ds) / vs).toFixed(1)} %`);
    const brez = Object.entries(p.generatorjevBrezObrazca).map(([k, n]) => `${k} ${n}`).join(", ");
    console.log(`(generatorji brez splošnega obrazca, njihove trditve še niso v popisu: ${brez})`);
    console.log(`(obrazcev generatorjev, ki so definicija ali naravni zakon (»iz:«) in niso trditev: ${p.definicijGeneratorjev})`);
    const vr = Object.entries(p.vrsteObrazcev).filter(([k]) => k !== "napacno").map(([k, n]) => `${k} ${n}`).join(", ");
    console.log(`(razvrščeni obrazci, ki niso trditev in niso v imenovalcu: ${vr || "0"})`);
    if (p.obrazciSPogojem.length) console.log(`(od dokazanih obrazcev generatorjev dokazani le pod pogojem, ki ga obrazec ne pove (pogoj iz okvira naloge ali ožji model v Leanu), za popravek obrazca ali dokaza (manjši je boljše, cilj 0): ${p.obrazciSPogojem.length})\n${p.obrazciSPogojem.map((f) => `  ${f}`).join("\n")}`);
    if (p.napacniObrazci.length) console.log(`(napačni obrazci v generatorjih (v imenovalcu kot nedokazani), za popravek (manjši je boljše, cilj 0): ${p.napacniObrazci.length})\n${p.napacniObrazci.map((f) => `  ${f}`).join("\n")}`);
    console.log(`(izrekov v lean/Evklid/Jedro/MaturaVR.lean: ${p.izrekovJedra}; sodba jih navaja ${p["pravila jedra (navedena v sodbi)"].trditev}; pregled zvestobe šolski matematiki je še odprt)`);
  }
}
