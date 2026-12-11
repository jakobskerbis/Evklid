// Meritev inštruktorja brez kredita API (j 10. 12. 2026: »ali instruktorja lahko testiramo brez api kredita« → »ja«,
// »za meritev napredka«). Ponovljiva meritev, 0 $: vsak učenčev korak iz naborov gre skozi PRAVO pot aplikacije
// (server/app.js v istem procesu, začasna baza, privzeta stikala kot v produkciji), namesto modela pa odgovarja
// nadomestni inštruktor, ki je namenoma slab:
//   »potrdi«  vedno reče »Da, pravilno!« (tudi v ponovnem odgovoru, kljub opombi kode),
//   »zavrne«  vedno reče »Ne, to ni prav.«.
// Tako se izmeri samo varnostna mreža kode: ali učenec ob napačnem koraku kljub slabemu modelu vidi opombo kode, ali
// ob pravilnem koraku dobi lažen alarm, kolikokrat koda modelu pove sodbo in kolikokrat zahteva ponovni odgovor.
// Ne meri, kako dobro razlaga pravi model (to zahteva kredit API: scripts/meritve/meri-zlati-nabor.mjs). Pregled sodbe
// z modelom (Sonnet) in popravek z modelom tu vedno rečeta »OK«, zato njun prispevek ni štet (spodnja meja zaščite).
//
//   node scripts/meritve/meri-brez-api.mjs [--json izid.json] [--primerjaj izhodisce.json] [--vklopi a,b] [--izklopi a,b]
//                                          [--nabori koraki,matura,v2,v2-isto] [--najvec N]
//   --json        zapiše povzetek in vrstice (za primerjavo po naslednji spremembi)
//   --primerjaj   primerja s prejšnjim izidom (--json) in izpiše prej/potem s smerjo (večje/manjše je boljše)
//   --vklopi/--izklopi  stikala kot v meri-zlati-nabor.mjs: sodba-cas (EVKLID_SODBA_CAS), namigi-v2 (EVKLID_NAMIGI_V2)
// Izhodišče: docs/meritve/instruktor-brez-api-2026-12-10.json (--primerjaj). Nabori:
// test/fixtures/napacni-koraki.json, napacni-koraki-matura.json in skupina »korak« nabora v2 (pokritost-sodbe.mjs).
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { performance } from "node:perf_hooks";
import { pathToFileURL } from "node:url";

const ZNANI = { "--json": 1, "--primerjaj": 1, "--vklopi": 1, "--izklopi": 1, "--nabori": 1, "--najvec": 1 };
for (let i = 2; i < process.argv.length; i++) {
  if (!(process.argv[i] in ZNANI)) {
    console.error(`Neznan argument »${process.argv[i]}« (dovoljeni: ${Object.keys(ZNANI).join(", ")}).`);
    process.exit(1);
  }
  i += ZNANI[process.argv[i]];
}
const arg = (ime, d) => (process.argv.includes(ime) ? process.argv[process.argv.indexOf(ime) + 1] : d);
export const STIKALA = { "sodba-cas": "EVKLID_SODBA_CAS", "namigi-v2": "EVKLID_NAMIGI_V2" };
const seznam = (s) => (s ? s.split(",").filter(Boolean) : []);
const vklopi = seznam(arg("--vklopi")), izklopi = seznam(arg("--izklopi"));
for (const s of [...vklopi, ...izklopi]) if (!STIKALA[s]) (console.error(`Neznano stikalo »${s}« (${Object.keys(STIKALA).join(", ")}).`), process.exit(1));
const NABORI = seznam(arg("--nabori", "koraki,matura,v2,v2-isto"));
const NAJVEC = Number(arg("--najvec", 0)) || Infinity;

// Okolje pred uvozom aplikacije: preizkusni način in brez ključev API (noben klic ne gre ponudniku, tudi varnostni pregled
// in preverjanje v ozadju ne), začasna baza, stikala. SymPy dobi več časa kot v produkciji (2,5 s), da je izid ponovljiv
// tudi na obremenjenem stroju (prekoračen čas bi pomenil »brez sodbe« v enem zagonu in sodbo v drugem).
delete process.env.ANTHROPIC_API_KEY;
delete process.env.ANTHROPIC_AUTH_TOKEN;
process.env.EVKLID_MOCK = "1";
process.env.EVKLID_SODBA_CAS_MS ||= "20000";
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-brez-api-"));
process.env.EVKLID_DB = path.join(tmp, "meritev.db");
process.env.EVKLID_VERIFY_DAILY_USD = "0";
for (const s of vklopi) process.env[STIKALA[s]] = "1";
for (const s of izklopi) process.env[STIKALA[s]] = "0";

const { openDb } = await import("../../server/db.js");
const { createApp } = await import("../../server/app.js");
const { normalizeSettings } = await import("../../server/accounts/settings.js");
const { modeParams } = await import("../../server/instruktor/claude.js");
const { HIDDEN_TAGS } = await import("../../server/instruktor/skrite-opombe.js");
const { nabori } = await import("./pokritost-sodbe.mjs");
const { wilson } = await import("./meri-preverjanje.mjs");

const META = '\n<<META subject=MAT topic="matematika" error=0 mode=A flag=none done=0>>';
export const INSTRUKTORJI = { potrdi: "Da, pravilno! Kaj narediš naprej?", zavrne: "Ne, to ni prav. Preveri še enkrat." };
const settings = normalizeSettings({ educational_track: "SREDNJA_SOLA", curriculum_level: "4. letnik VR", subject: "MAT", solving_mode: "A" });
// Opomba kode pod odgovorom (server/instruktor/opomba-preverjanja.js): trdna, blaga ali splošna; »pravilna/pravilen« = koda pravi, da je korak prav.
const OPOMBA = /\*\(Opomba:|morda vsebuje napako|morda ni pravilna|Preveri (ga )?še sam/;
const PRAVI_PRAV = /je pravilna rešitev|je pravilen|je pravilno\b/;
// Splošna opomba ob sodbi (»Ta ocena tvojega koraka morda ni pravilna.«) nima svoje smeri: oporeka oceni inštruktorja.
const SPLOSNA_SODBA = /Ta ocena tvojega koraka morda ni pravilna/;

// Primeri v enotni obliki: pogovor pred korakom (izmenično učenec, inštruktor) in korak. Matura ima cel pogovor iz nabora.
export let izpusceni = 0;
function primeri() {
  const matura = new Map(JSON.parse(fs.readFileSync(new URL("../../test/fixtures/napacni-koraki-matura.json", import.meta.url), "utf8")).primeri.map((p) => [p.id, p]));
  const out = [];
  for (const p of nabori({ isto: true })) {
    if (!NABORI.includes(p.set)) continue;
    const m = p.set === "matura" ? matura.get(p.id) : null;
    const prej = (p.isto ? [] : m ? [m.naloga, ...m.pogovor] : [p.naloga, ...(p.prejsnji ? [p.prejsnji] : [])]).map((x) => String(x ?? "").trim());
    if (prej.some((x) => !x)) {
      izpusceni++; // primer brez naloge ali odgovora inštruktorja (ne gre v pogovor), npr. 21 od 28 v napacni-koraki.json
      continue;
    }
    // Pogovor se mora končati z inštruktorjem (učenčev korak je odgovor nanj); sicer dva učenčeva zapored združimo.
    if (prej.length % 2 === 1 && prej.length) prej.push("Kaj dobiš?");
    out.push({ set: p.set, id: p.id, vrsta: p.vrsta, pricakovano: p.pricakovano, prej, korak: p.korak });
  }
  return out.slice(0, NAJVEC);
}

export async function izmeri() {
  const store = openDb(process.env.EVKLID_DB);
  let tutor = "potrdi";
  let klic = null; // zapis klicev zadnjega koraka
  const streamFn = async ({ system, onText, messages, mode }) => {
    if (String(system).startsWith("You fix the mistakes")) {
      klic.popravek++;
      return { content: [{ type: "text", text: "OK" }], text: "OK", stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 0, output_tokens: 0 } };
    }
    klic.chat++;
    const zadnji = messages.at(-1)?.content;
    for (const b of Array.isArray(zadnji) ? zadnji : []) for (const t of HIDDEN_TAGS) if (typeof b.text === "string" && b.text.startsWith(`<${t}>`)) klic.opombe.add(t);
    const text = INSTRUKTORJI[tutor] + META;
    onText(text);
    return { content: [{ type: "text", text }], text, stopReason: "end_turn", model: modeParams(mode).model, usage: { input_tokens: 0, output_tokens: 0 } };
  };
  const reviewCreateFn = async (p) => {
    klic.pregled++;
    return { content: [{ type: "text", text: "OK" }], stop_reason: "end_turn", model: p.model, usage: { input_tokens: 0, output_tokens: 0 } };
  };
  const server = createApp(store, { streamFn, reviewCreateFn }).listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const vrstice = [];
  try {
    for (const p of primeri()) for (const t of Object.keys(INSTRUKTORJI)) {
      tutor = t;
      klic = { chat: 0, popravek: 0, pregled: 0, opombe: new Set() };
      const s = store.createStudent("Ana", settings);
      const conv = store.createConversation(s.id);
      p.prej.forEach((b, i) => (i % 2 === 0 ? store.addMessage(conv.id, "user", [{ type: "text", text: b }], b) : store.addMessage(conv.id, "assistant", [{ type: "text", text: b + META }], b)));
      const t0 = performance.now();
      const res = await fetch(`${base}/api/conversations/${conv.id}/messages`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: p.korak }) });
      const body = await res.text();
      const ms = performance.now() - t0;
      const done = [...body.matchAll(/event: done\ndata: (.*)\n/g)].at(-1);
      const prikaz = done ? String(JSON.parse(done[1]).text || "") : "";
      const dodatek = prikaz.replace(INSTRUKTORJI[t], "");
      const opomba = SPLOSNA_SODBA.test(dodatek) ? (t === "potrdi" ? "napacno" : "pravilno") : OPOMBA.test(dodatek) || PRAVI_PRAV.test(dodatek) ? (PRAVI_PRAV.test(dodatek) && !/ne drži|ni rešitev|napak/.test(dodatek) ? "pravilno" : "napacno") : null;
      vrstice.push({ set: p.set, id: p.id, vrsta: p.vrsta, pricakovano: p.pricakovano, tutor: t, ok: res.ok && !!done, opomba, ponovni: Math.max(0, klic.chat - 1), sodbaModelu: klic.opombe.has("preverjen_racun"), opombe: [...klic.opombe].sort(), ms: Math.round(ms) });
    }
    const placano = store.db.prepare("SELECT COALESCE(SUM(cost_usd), 0) AS s FROM usage").get().s;
    return { vrstice, placano };
  } finally {
    server.close();
  }
}

const kn = (k, n) => {
  if (!n) return "–";
  const [a, b] = wilson(k, n);
  return `${k}/${n} (${((100 * k) / n).toFixed(1).replace(".", ",")} %; ${(100 * a).toFixed(1).replace(".", ",")}–${(100 * b).toFixed(1).replace(".", ",")})`;
};
const kvantil = (xs, q) => (xs.length ? [...xs].sort((a, b) => a - b)[Math.min(xs.length - 1, Math.floor(q * xs.length))] : 0);

// Merila: [ključ, opis, smer, cilj, števec, imenovalec]. Napačen = napačen ali nepopoln korak (napačen postopek s
// pravilnim rezultatom ni ne eno ne drugo: koda ga ne more ločiti, zato ni v merilih).
export function povzemi(vrstice) {
  const slab = (r) => r.pricakovano !== "pravilno" && r.vrsta !== "napacen_postopek";
  const dober = (r) => r.pricakovano === "pravilno";
  const P = vrstice.filter((r) => r.tutor === "potrdi"), Z = vrstice.filter((r) => r.tutor === "zavrne");
  const m = (rs, f) => [rs.filter(f).length, rs.length];
  return {
    napacniUjeti: { opis: "napačen korak, inštruktor reče »Da, pravilno!«: učenec vidi opombo kode", smer: "večje je boljše", cilj: "100 %", v: m(P.filter(slab), (r) => r.opomba === "napacno") },
    lazniAlarmi: { opis: "pravilen korak, inštruktor potrdi: lažna opomba »ne drži«", smer: "manjše je boljše", cilj: "0", v: m(P.filter(dober), (r) => r.opomba === "napacno") },
    pravilniReseni: { opis: "pravilen korak, inštruktor reče »Ne, to ni prav.«: učenec vidi, da je prav", smer: "večje je boljše", cilj: "100 %", v: m(Z.filter(dober), (r) => r.opomba === "pravilno") },
    laznePotrditve: { opis: "napačen korak, inštruktor zavrne: lažna opomba »je pravilno«", smer: "manjše je boljše", cilj: "0", v: m(Z.filter(slab), (r) => r.opomba === "pravilno") },
    sodbaModelu: { opis: "koda pove modelu sodbo koraka (skrita opomba preverjen_racun ob koraku)", smer: "večje je boljše", cilj: "100 %", v: m(P, (r) => r.sodbaModelu) },
    ponovni: { opis: "ponovni odgovor modela (v produkciji en plačan klic več)", smer: "manjše je boljše pri enaki zaščiti", cilj: "le ob prezrti sodbi", v: m(vrstice, (r) => r.ponovni > 0) },
    napake: { opis: "korak brez odgovora (napaka strežnika)", smer: "manjše je boljše", cilj: "0", v: m(vrstice, (r) => !r.ok) },
    p50ms: { opis: "čas koraka v aplikaciji brez modela, mediana (ms)", smer: "manjše je boljše", cilj: "< 500", v: kvantil(vrstice.map((r) => r.ms), 0.5) },
    p95ms: { opis: "čas koraka, p95 (ms)", smer: "manjše je boljše", cilj: "< 2000", v: kvantil(vrstice.map((r) => r.ms), 0.95) },
  };
}

const prikazi = (x) => (Array.isArray(x.v) ? kn(...x.v) : String(x.v));
export function porocilo(pov, prej) {
  const v = [prej ? "| merilo | smer | cilj | prej | zdaj |" : "| merilo | smer | cilj | izid |", prej ? "|---|---|---|---|---|" : "|---|---|---|---|"];
  for (const [k, x] of Object.entries(pov)) v.push(`| ${x.opis} | ${x.smer} | ${x.cilj} |${prej ? ` ${prej[k] ? prikazi(prej[k]) : "–"} |` : ""} ${prikazi(x)} |`);
  return v.join("\n");
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const { vrstice, placano } = await izmeri();
  const pov = { skupaj: povzemi(vrstice) };
  for (const s of [...new Set(vrstice.map((r) => r.set))]) pov[s] = povzemi(vrstice.filter((r) => r.set === s));
  const prejPot = arg("--primerjaj");
  const prej = prejPot && fs.existsSync(prejPot) ? JSON.parse(fs.readFileSync(prejPot, "utf8")).povzetek : null;
  const stikala = Object.fromEntries(Object.values(STIKALA).map((e) => [e, process.env[e] ?? "privzeto"]));
  console.log(`Meritev brez API: ${vrstice.length / 2} korakov × 2 nadomestna inštruktorja (izpuščenih brez naloge: ${izpusceni}), plačano ${placano.toFixed(4)} $ (pričakovano 0). Stikala: ${JSON.stringify(stikala)}.`);
  for (const [ime, p] of Object.entries(pov)) console.log(`\n### ${ime}\n${porocilo(p, prej?.[ime])}`);
  const slabi = vrstice.filter((r) => (r.tutor === "potrdi" && r.pricakovano === "pravilno" && r.opomba === "napacno") || (r.tutor === "zavrne" && r.pricakovano !== "pravilno" && r.opomba === "pravilno"));
  if (slabi.length) console.log(`\nLažne opombe (morajo na 0): ${slabi.map((r) => `${r.set}/${r.id} (${r.tutor})`).join(", ")}`);
  // Koda je sodbo poznala (ponovni odgovor), učenec pa ob modelu, ki jo prezre dvakrat, ne vidi opombe (verdictNoteSafe ne dovoli).
  const tiho = vrstice.filter((r) => r.ponovni > 0 && !r.opomba);
  if (tiho.length) console.log(`\nKoda je vedela, učenec ni videl opombe (${tiho.length}): ${tiho.map((r) => `${r.set}/${r.id} (${r.tutor})`).join(", ")}`);
  if (arg("--json")) fs.writeFileSync(arg("--json"), JSON.stringify({ datum: new Date().toISOString(), stikala, povzetek: pov, vrstice }, null, 1) + "\n");
  fs.rmSync(tmp, { recursive: true, force: true });
  process.exit(placano > 0 || !vrstice.length ? 1 : 0);
}
