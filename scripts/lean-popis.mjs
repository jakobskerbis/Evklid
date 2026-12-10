#!/usr/bin/env node
// Popis matematičnih trditev v Evklidu in delež, ki je dokazan v Leanu (j, 10. 12. 2026: »Naj pokriva vse
// matematične trditve mogoče in smiselno«; načrt https://claude.ai/artifact/Cqk1yXE6TwTBy7abpYaKuf).
//
// Kaj šteje kot trditev (smiselno = natančna matematična izjava):
// - lekcije: vsaka vrstica z matematiko ($…$ ali $$…$$), v kateri je relacija (=, <, >, ≤, ≥, ≠, ⇒, ⇔, ≡ …),
//   in vsaka besedna trditev, ki je že dokazana (njen citat je v lean/trditve.json);
//   brez glave (frontmatter), vrstic »Podatki«/»Iščemo« (to so dani podatki, ne trditve) in »≈« brez druge
//   relacije (zaokrožena vrednost, ne točna trditev);
// - generatorji nalog: vsak generator je ena trditev (obrazec, po katerem izračuna pravilni odgovor);
// - pravila jedra: vsak izrek Lean, ki ga navaja sodba jedra (server/preverjanje/jedro*).
// Dokazana: vrstica lekcije vsebuje citat (»besedilo«, vsaj 15 znakov brez presledkov) izreka iz lean/trditve.json;
// pravilo jedra ima izrek v
// lean/Evklid/Jedro/MaturaVR.lean; generator ima povezavo na izrek (danes je ni nobene).
// Uporaba: node scripts/lean-popis.mjs [--json]
import fs from "node:fs";
import path from "node:path";

const ROOT = path.resolve(import.meta.dirname, "..");
const LEKCIJE = path.join(ROOT, "content", "lessons");

const MATEMATIKA = /\$\$([^$]+)\$\$|\$([^$]+)\$/g;
const RELACIJA = /(?<![\\a-zA-Z])(?:=|<|>|≤|≥|≠|⇒|⇔|≡|→)|\\(?:le|ge|leq|geq|neq|ne|lt|gt|Rightarrow|Leftrightarrow|iff|equiv|implies)(?![a-zA-Z])/;
const PRIBLIZNO = /≈|\\approx/;
const DANO = /^\s*(?:[-*]\s*)?\*\*(?:Podatki|Iščemo|Dano|Iskano)/i;

const normaliziraj = (s) => s.replace(/\s+/g, "");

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
  const n = normaliziraj(vrstica);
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

export async function popis() {
  const kazalo = JSON.parse(fs.readFileSync(path.join(ROOT, "lean", "trditve.json"), "utf8"));
  const citatiPoViru = new Map();
  for (const t of Array.isArray(kazalo) ? kazalo : Object.values(kazalo)) {
    if (!t.vir || !t.besedilo) continue;
    if (!citatiPoViru.has(t.vir)) citatiPoViru.set(t.vir, []);
    citatiPoViru.get(t.vir).push(normaliziraj(t.besedilo));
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
  // generatorji: en obrazec na generator; povezave na izreke še ni
  const { GENERATORS } = await import(path.join(ROOT, "server", "practice", "index.js"));
  const poPredmetu = {};
  for (const g of GENERATORS) {
    const p = String((g.topics || [])[0] || "?").split("-")[0];
    const k = `generatorji ${["MAT", "FIZ", "KEM", "UNI"].includes(p) ? p : "drugo"}`;
    poPredmetu[k] = (poPredmetu[k] || 0) + 1;
  }
  for (const [k, n] of Object.entries(poPredmetu)) dodaj(k, n, 0, false);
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
      if (typeof v !== "object") continue;
      vs += v.trditev;
      ds += v.dokazanih;
      const l = v.lekcij ? `${v.lekcijZDokazom}/${v.lekcij}` : "–";
      console.log(`${k}\t${v.trditev}\t${v.dokazanih}\t${((100 * v.dokazanih) / v.trditev).toFixed(1)} %\t${l}`);
    }
    console.log(`skupaj\t${vs}\t${ds}\t${((100 * ds) / vs).toFixed(1)} %`);
    console.log(`(izrekov v lean/Evklid/Jedro/MaturaVR.lean: ${p.izrekovJedra}; sodba jih navaja ${p["pravila jedra (navedena v sodbi)"].trditev}; pregled zvestobe šolski matematiki je še odprt)`);
  }
}
