#!/usr/bin/env node
// Stanje CI za PR ali commit v enem pogledu (j, 20. 12. 2026: izboljšave delovnega toka).
// Loči pravo napako od preklica (nov push prekliče star tek, povzetna posla `testi`/`preveri` sta takrat
// »failure«, čeprav ni padel noben test) in pokaže nestabilne teste (annotations_count > 0 na delu testov,
// docs/pregled.md §1). Bere GitHub prek `gh api`, zato teče tam, kjer je `gh` prijavljen (seje Claude).
//
// Zagon: node scripts/ci-stanje.mjs <številka PR | SHA> [--json]
// Izhod: 0 zeleno, 1 padlo, 2 še teče ali preklicano (počakaj na nov tek), 3 napaka orodja.
import { execFileSync } from "node:child_process";
import { pathToFileURL } from "node:url";

const REPO = "jakobskerbis/Evklid";
const PADLO = new Set(["failure", "timed_out", "action_required", "startup_failure", "stale"]);

// Isto ime lahko teče večkrat (ponovni zagon): obdrži najnovejši tek. Novejši tek ima vedno večji id (tudi
// ponovitev, ki še čaka in nima started_at). Različna poteka imata lahko posel z istim imenom (»lekcije« v Testi in v
// lean-lekcije): to sta dva preizkusa, zato šteje par potek + ime (t.potek doda vsiTeki; PR #1741 je bil zato lažno zelen).
const kljuc = (t) => `${t.potek ?? ""}\n${t.name}`;
export function zadnjiTeki(teki) {
  const po = new Map();
  for (const t of teki) {
    const prej = po.get(kljuc(t));
    if (!prej || t.id > prej.id) po.set(kljuc(t), t);
  }
  return [...po.values()].sort((a, b) => a.name.localeCompare(b.name, "sl"));
}

// Najnovejši tek vsakega poteka. Posel z `needs` še nima check-runa, dokler čaka, potek z napako ob zagonu pa ga nima
// nikoli; oboje se vidi samo na teku poteka.
function zadnjiPoteki(poteki) {
  const po = new Map();
  for (const w of poteki) if (!po.has(w.path) || w.id > po.get(w.path).id) po.set(w.path, w);
  return [...po.values()];
}

// Iz seznama check-runov in tekov potekov naredi povzetek: stanje (zeleno | teče | preklicano | padlo), padli, preklicani,
// nestabilni.
export function povzemi(teki, poteki = []) {
  const zadnji = zadnjiTeki(teki);
  const deli = (cel) => zadnji.filter((t) => t.potek === cel.potek && t.name.startsWith(`${cel.name} (`));
  const tece = zadnji.filter((t) => t.status !== "completed");
  const preklicani = zadnji.filter((t) => t.status === "completed" && t.conclusion === "cancelled");
  const padli = [];
  const zaradiPreklica = [];
  for (const t of zadnji) {
    if (t.status !== "completed" || !PADLO.has(t.conclusion)) continue;
    const d = deli(t);
    // Povzetni posel je padel samo zato, ker so bili njegovi deli preklicani (noben del ni padel).
    if (d.length && d.some((x) => x.conclusion === "cancelled") && !d.some((x) => PADLO.has(x.conclusion))) {
      zaradiPreklica.push(t);
    } else {
      padli.push(t);
    }
  }
  for (const w of zadnjiPoteki(poteki)) {
    const potek = { id: w.id, name: "(cel potek)", potek: w.name, status: w.status, conclusion: w.conclusion, html_url: w.html_url };
    const svoji = (seznam) => seznam.some((t) => t.potek === w.name);
    if (w.status !== "completed") {
      if (!svoji(tece)) tece.push(potek);
    } else if (PADLO.has(w.conclusion) && !svoji(padli) && !svoji(zaradiPreklica)) padli.push(potek);
    else if (w.conclusion === "cancelled" && !svoji(preklicani)) preklicani.push(potek);
  }
  const nestabilni = zadnji.filter(
    (t) => t.status === "completed" && t.conclusion === "success" && /^testi \(\d+\/\d+\)$/.test(t.name) && (t.output?.annotations_count || 0) > 0,
  );
  let stanje = "zeleno";
  if (padli.length) stanje = "padlo";
  else if (tece.length) stanje = "teče";
  else if (preklicani.length || zaradiPreklica.length) stanje = "preklicano";
  else if (!zadnji.length && !poteki.length) stanje = "brez";
  return { stanje, skupaj: zadnji.length, tece, padli, preklicani, zaradiPreklica, nestabilni };
}

function gh(pot) {
  return JSON.parse(execFileSync("gh", ["api", pot], { encoding: "utf8", maxBuffer: 32 * 1024 * 1024 }));
}

// Iskanje potekov zahteva celoten SHA, uporabnik pa sme vpisati skrajšanega.
const polni = (sha, teki) => teki[0]?.head_sha ?? sha;

function vsiTeki(sha) {
  const teki = [];
  for (let stran = 1; stran <= 10; stran++) {
    const odg = gh(`repos/${REPO}/commits/${sha}/check-runs?per_page=100&page=${stran}`);
    if (!Array.isArray(odg.check_runs)) throw new Error(`ni check-runov za ${sha}`);
    teki.push(...odg.check_runs);
    if (odg.check_runs.length < 100) break;
  }
  const poteki = [];
  for (let stran = 1; stran <= 10; stran++) {
    const { workflow_runs: teciPotekov } = gh(`repos/${REPO}/actions/runs?head_sha=${polni(sha, teki)}&per_page=100&page=${stran}`);
    poteki.push(...teciPotekov);
    if (teciPotekov.length < 100) break;
  }
  const ime = new Map(poteki.map((w) => [w.check_suite_id, w.name]));
  // Posel GitHub Actions brez znanega poteka se loči po check suite, da se dva taka ne zlijeta v enega.
  for (const t of teki) t.potek = ime.get(t.check_suite?.id) ?? (t.app?.slug === "github-actions" ? `suite ${t.check_suite?.id}` : t.app?.slug);
  return { teki, poteki };
}

const polnoIme = (t) => (t.potek ? `${t.potek} / ` : "") + t.name;

const OPIS = {
  zeleno: "ZELENO: vsi preizkusi so uspeli.",
  "teče": "TEČE: počakaj, da se konča.",
  brez: "NI ŠE NOBENEGA PREIZKUSA: CI se morda ni sprožil ali se šele začenja.",
  preklicano: "PREKLICANO: tek je bil ustavljen, test ni padel. Verjetno ga je ustavil nov push: poglej najnovejši commit.",
  preklicanoPR: "PREKLICANO na zadnjem commitu PR: novega pusha ni bilo, zato tek ponovno zaženi ali preveri, kdo ga je ustavil.",
  padlo: "PADLO: spodnji preizkusi so res padli.",
};

function main(argv) {
  const cilj = argv.find((a) => !a.startsWith("--"));
  if (!cilj || !/^(\d+|[0-9a-f]{7,40})$/i.test(cilj)) {
    console.error("Uporaba: node scripts/ci-stanje.mjs <številka PR | SHA> [--json]");
    return 3;
  }
  let sha = cilj;
  let pr = null;
  if (/^\d+$/.test(cilj)) {
    pr = gh(`repos/${REPO}/pulls/${cilj}`);
    sha = pr.head.sha;
  }
  const { teki, poteki } = vsiTeki(sha);
  const p = povzemi(teki, poteki);
  // Ponovitev označi .github/workflows/testi.yml z »::warning::Ponovitev (1x) padlih testov: …«; druge opombe
  // (npr. GitHubova opozorila o zastarelih akcijah) niso nestabilni testi.
  p.nestabilni = p.nestabilni.filter((t) => {
    try {
      t.opombe = gh(`repos/${REPO}/check-runs/${t.id}/annotations`)
        .filter((a) => /^Ponovitev/.test(a.message || ""))
        .map((a) => (a.path && a.path !== ".github" ? `${a.path}:${a.start_line} ` : "") + a.message.split("\n")[0]);
      return t.opombe.length > 0;
    } catch {
      t.opombe = [];
      return true;
    }
  });
  if (argv.includes("--json")) {
    const kratko = (t) => ({ ime: t.name, potek: t.potek, sklep: t.conclusion, povezava: t.html_url, opombe: t.opombe });
    console.log(JSON.stringify({ sha, pr: pr?.number ?? null, zdruzljivost: pr?.mergeable_state ?? null, stanje: p.stanje, skupaj: p.skupaj,
      padli: p.padli.map(kratko), tece: p.tece.map(polnoIme), preklicani: [...p.preklicani, ...p.zaradiPreklica].map(polnoIme),
      nestabilni: p.nestabilni.map(kratko) }, null, 2));
  } else {
    console.log(`${pr ? `PR #${pr.number} · ` : ""}commit ${sha.slice(0, 10)} · ${p.skupaj} preizkusov`);
    if (pr) console.log(`Združljivost: ${pr.mergeable_state} (behind/dirty = najprej uskladi z main)`);
    console.log(OPIS[p.stanje === "preklicano" && pr ? "preklicanoPR" : p.stanje]);
    for (const t of p.padli) console.log(`  ✗ ${polnoIme(t)} (${t.conclusion}) ${t.html_url}`);
    if (p.tece.length) console.log(`  … še teče: ${p.tece.map(polnoIme).join(", ")}`);
    const prek = [...p.preklicani, ...p.zaradiPreklica];
    if (prek.length) console.log(`  ○ preklicano: ${prek.map(polnoIme).join(", ")}`);
    for (const t of p.nestabilni) {
      console.log(`  ! nestabilen test v ${t.name} (uspel šele v ponovitvi, docs/pregled.md §1):`);
      for (const o of t.opombe) console.log(`      ${o}`);
    }
  }
  return { zeleno: 0, padlo: 1 }[p.stanje] ?? 2;
}

if (import.meta.url === pathToFileURL(process.argv[1] || "").href) {
  try {
    process.exitCode = main(process.argv.slice(2));
  } catch (e) {
    console.error(`Napaka: ${e.message}`);
    process.exitCode = 3;
  }
}
