// Samodejna ciljna meritev natančnosti po vsaki spremembi lekcij ali prompta v main (j 2026-11-12).
// Od 16. 11. 2026 teče v GitHubu (.github/workflows/meritev-po-objavi.yml, scripts/meritve/meritev-po-objavi.mjs), ne več na
// strežniku: na Render starter (512 MB) sta strežnik in meritev skupaj presegla mejo in Render je strežnik med pilotom
// ponovno zagnal (j 16. 11.: »Meritev v GitHub«). Isto, kar je prej j ročno zagnal v Render Shell:
//   node scripts/meritve/primerjava-modelov.js --s-preverjanjem --samo <id> --ponovi 4 --pogoj s --max-usd 1
// samo za lekcije, ki jih je ta objava spremenila (in za primere zadnjega kroga natančnosti, če se je spremenil
// prompt ali sprotno preverjanje). Izid je v povzetku zagona v GitHubu (Actions > Meritev po objavi); stara zgodovina
// z Renderja ostane na GET /api/admin/meritev-po-objavi.
//
// STROŠEK AI – varovalke (vse v odlociZagon in zaženi, vsaka s testom v test/pilot/meritev-po-objavi.test.js):
//   1. največ MAX_ZAGON_USD (1 $) na zagon: skripta dobi --max-usd 1 in se sama ustavi pred mejo;
//   2. največ MAX_TEDEN_USD (15 $) na teden ISO (UTC) za samodejne meritve: vsak plačan odgovor meritve
//      (primerjava-modelov.js) se sproti vpiše v knjigo <mapa baze>/meritve-strosek.jsonl (v GitHubu v predpomnilniku
//      Actions; ročne meritve na Renderju ali računalniku pišejo v svojo knjigo); tedenska poraba = knjiga +
//      rezervacije samodejnih zagonov. Pred zagonom se rezervira cel 1 $; zagon se zavrne, če bi presegel 15 $. Po koncu
//      rezervacija odpade (dejanski strošek je v knjigi); če proces pade ali ga objava ustavi, ostane rezerviran cel 1 $;
//   3. največ en zagon na commit (GITHUB_SHA); commit se zapiše PRED zagonom, zato ponovni zagon istega commita meritve
//      ne ponovi;
//   4. le v GitHub Actions z EVKLID_MERITEV_PO_OBJAVI=1 in ključem (delovni tok), nikoli na strežniku (Render),
//      lokalno, v testih ali v preizkusnem načinu;
//   5. brez spremenjenih lekcij ali prompta ni zagona (in ni stroška).
// Izmerjena je lekcija šele z vsaj enim ocenjenim odgovorom (AUDIT-382): spremenjena lekcija, ki ga nima (ponudnik AI
// nedosegljiv, tedenska meja, sesut zagon, več kot MAX_PRIMEROV sprememb hkrati), ostane na seznamu stanje.cakajo in v
// povzetku. Seznam sam ne sproži ničesar; čakajoče izmeri le ročni zagon delovnega toka z izbiro »cakajoce« (iste meje stroška).
// Stanje: <mapa baze>/meritev-po-objavi.json, dnevniki zagonov v <mapa baze>/meritve-po-objavi/ (v GitHubu mapa .meritev
// v predpomnilniku Actions; dnevniki tudi kot artefakt zagona).
// Učenčevih podatkov tu ni: meritev uporablja rešene primere iz lekcij in izmišljenega učenca v pomnilniški bazi.
import "../env.js";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import crypto from "node:crypto";
import { spawn } from "node:child_process";
import { fileURLToPath } from "node:url";
import { BRAND } from "../brand.js";

export const MAX_ZAGON_USD = 1;
export const MAX_TEDEN_USD = 15;
export const MAX_PRIMEROV = 4; // id-jev na zagon (vsak 4×): več se v 1 $ ne izide za uravnotežen izid
export const PONOVI = 4;
// Znesek z decimalno vejico za besedila, ki jih bere človek (povzetek zagona, dnevnik).
const dec = (x) => Number(x).toFixed(2).replace(".", ",");
const ZGODOVINA = 30; // zadnjih zagonov v stanju
const DNEVNIKI = 20; // zadnjih dnevnikov na disku

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
// Datoteke, katerih sprememba vpliva na vse odgovore: meri se zadnji krog natančnosti (docs/spremembe-prompta.md).
export const PROMPT_DATOTEKE = ["prompts/system_prompt.md", "server/instruktor/prompt.js", "server/live-check.js"];

export const dataDir = (env = process.env) => path.dirname(path.resolve(ROOT, env.EVKLID_DB || `data/${BRAND.slug}.db`));
export const stateFile = (env = process.env) => path.join(dataDir(env), "meritev-po-objavi.json");
export const knjigaFile = (env = process.env) => path.join(dataDir(env), "meritve-strosek.jsonl");

// Knjiga stroška meritev: ena vrstica na plačan odgovor (dodajanje je za kratke vrstice nedeljivo).
export function vpisiVKnjigo(file, usd, { now = new Date(), vir = "" } = {}) {
  if (!(Number(usd) > 0)) return;
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.appendFileSync(file, JSON.stringify({ cas: now.toISOString(), teden: isoTeden(now), usd: Number(Number(usd).toFixed(6)), vir }) + "\n");
}
// Poraba tedna iz knjige. Ni knjige → 0; neberljiva knjiga → Infinity (zagon se zavrne). Pretrgana vrstica (en odgovor) se izpusti.
export function porabaKnjige(file, teden) {
  let txt;
  try {
    txt = fs.readFileSync(file, "utf8");
  } catch (e) {
    return e?.code === "ENOENT" ? 0 : Infinity;
  }
  let s = 0;
  for (const l of txt.split("\n")) {
    if (!l.trim()) continue;
    try {
      const x = JSON.parse(l);
      if (x.teden === teden) s += Number(x.usd) || 0;
    } catch {}
  }
  return s;
}

// Teden ISO 8601 v UTC, npr. »2026-W46« (ponedeljek–nedelja).
export function isoTeden(d = new Date()) {
  const t = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), d.getUTCDate()));
  const dan = t.getUTCDay() || 7;
  t.setUTCDate(t.getUTCDate() + 4 - dan); // četrtek istega tedna določa leto
  const leto = t.getUTCFullYear();
  const teden = Math.ceil(((t - Date.UTC(leto, 0, 1)) / 86400000 + 1) / 7);
  return `${leto}-W${String(teden).padStart(2, "0")}`;
}

// Ali sme ta proces sploh kdaj zagnati meritev: le v GitHub Actions z izrecnim vklopom, nikoli na strežniku.
export function vklopljeno(env = process.env, { mock = false } = {}) {
  if (env.EVKLID_MERITEV_PO_OBJAVI !== "1") return false;
  if (env.GITHUB_ACTIONS !== "true") return false; // lokalno in na strežniku ga ni
  if (env.RENDER) return false; // strežnik z učenci: nikoli (meja 512 MB)
  if (env.NODE_ENV === "test") return false;
  if (mock || env.EVKLID_MOCK === "1" || !env.ANTHROPIC_API_KEY) return false;
  return true;
}

// Odtis (sha1) vsake lekcije in datotek prompta: tako vemo, kaj je ta objava spremenila, brez gita na strežniku.
export function odtisi(root = ROOT) {
  const out = {};
  const sha = (f) => crypto.createHash("sha1").update(fs.readFileSync(f)).digest("hex").slice(0, 16);
  const dir = path.join(root, "content/lessons");
  for (const p of fs.existsSync(dir) ? fs.readdirSync(dir) : []) {
    const full = path.join(dir, p);
    if (!fs.statSync(full).isDirectory()) continue;
    for (const f of fs.readdirSync(full).filter((f) => f.endsWith(".md"))) out[`content/lessons/${p}/${f}`] = sha(path.join(full, f));
  }
  for (const f of PROMPT_DATOTEKE) if (fs.existsSync(path.join(root, f))) out[f] = sha(path.join(root, f));
  return out;
}

// Dodane ali spremenjene poti (izbrisane ne štejejo: ni česa meriti).
export const spremenjene = (prej, zdaj) => Object.keys(zdaj).filter((k) => prej[k] !== zdaj[k]).sort();

// Id-ji zadnje ciljne ponovitve: prvi »--samo <id,id>« pod najnovejšim naslovom »natančnost, krog N« (datoteka je od novega k staremu).
export function idjiKroga(md) {
  for (const odsek of String(md).split(/^## /m).slice(1)) {
    if (!/^[^\n]*natančnost, krog/i.test(odsek)) continue;
    const m = odsek.match(/--samo\s+([A-Za-z0-9_\-/,]+)/);
    if (m) return m[1].split(",").filter(Boolean);
  }
  return [];
}

// Kaj meriti: spremenjene lekcije + (ob spremembi prompta) id-ji zadnjega kroga; le merljive, največ MAX_PRIMEROV.
// Seznam vseh (tudi čez mejo) da max: Infinity.
export function izberiIdje(poti, { krog = [], merljiv = () => true, max = MAX_PRIMEROV } = {}) {
  const lekcije = poti.map((p) => p.match(/^content\/lessons\/([^/]+\/[^/]+)\.md$/)?.[1]).filter(Boolean);
  const prompt = poti.some((p) => PROMPT_DATOTEKE.includes(p));
  const vsi = [...new Set([...(prompt ? krog : []), ...lekcije])];
  return vsi.filter((id) => merljiv(id)).slice(0, max);
}

// Rezervacije samodejnih zagonov tega tedna (ki niso v knjigi): novi teden začne pri 0.
export function porabaTedna(stanje, teden) {
  return stanje.teden === teden ? Number(stanje.porabljeno_usd) || 0 : 0;
}

// Ali sme ta objava zagnati meritev. Vrne { ok, razlog }.
// knjiga: poraba tedna iz knjige stroška (v GitHubu le samodejne meritve; ročne pišejo v svojo knjigo).
export function odlociZagon(stanje, { objava, teden, idji, knjiga = 0, maxZagon = MAX_ZAGON_USD, maxTeden = MAX_TEDEN_USD }) {
  if (!objava) return { ok: false, razlog: "neznana objava" };
  if ((stanje.objave || []).includes(objava)) return { ok: false, razlog: "ta objava je že obdelana (največ en zagon na objavo)" };
  if (!idji.length) return { ok: false, razlog: "objava ni spremenila merljivih lekcij ne prompta" };
  const poraba = porabaTedna(stanje, teden) + knjiga;
  if (!(poraba + maxZagon <= maxTeden + 1e-9)) // tudi NaN ali Infinity (neberljiva knjiga) zavrne
    return { ok: false, razlog: `tedenska meja: porabljeno ${dec(poraba)} $ od ${maxTeden} $, zagon rezervira ${maxZagon} $` };
  return { ok: true, razlog: "" };
}

// Ni datoteke → {} (prvi zagon). Pokvarjena ali neberljiva → null: zagon se zavrne in datoteka ostane za pregled.
export function preberiStanje(file) {
  let txt;
  try {
    txt = fs.readFileSync(file, "utf8");
  } catch (e) {
    return e?.code === "ENOENT" ? {} : null;
  }
  try {
    const s = JSON.parse(txt);
    return s && typeof s === "object" && !Array.isArray(s) ? s : null;
  } catch {
    return null;
  }
}
function zapisiStanje(file, s) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  const tmp = `${file}.${process.pid}.tmp`;
  fs.writeFileSync(tmp, JSON.stringify(s, null, 1));
  fs.renameSync(tmp, file);
}

// Privzeti zagon skripte: ločen proces z najnižjo prednostjo (nice 19), izpis v dnevnik na disku.
// skripta: samo za test (test/pilot/meritev-po-objavi.test.js), sicer scripts/meritve/primerjava-modelov.js.
export function zaženiSkripto({ idji, maxUsd, izidFile, logFile, root, skripta = "scripts/meritve/primerjava-modelov.js" }) {
  return new Promise((resolve) => {
    const fd = fs.openSync(logFile, "a");
    // Meja kopice: varovalka pred uhajanjem pomnilnika (stroj GitHub ima dovolj pomnilnika; meritev ni več ob strežniku).
    const args = ["--disable-warning=ExperimentalWarning", "--max-old-space-size=1024", skripta, "--s-preverjanjem", "--samo", idji.join(","), "--ponovi", String(PONOVI), "--pogoj", "s", "--max-usd", String(maxUsd), "--izid-json", izidFile];
    const child = spawn(process.execPath, args, { cwd: root, stdio: ["ignore", fd, fd], env: { ...process.env, EVKLID_MERITEV_PO_OBJAVI: "0" } });
    try {
      os.setPriority(child.pid, 19);
    } catch {}
    // Brez child.unref(): skripta v GitHubu čaka na otroka. Z unref() Node ni imel več česa čakati, končal je z
    // izhodno kodo 13 (»unsettled top-level await«), ob izhodu ubil otroka, zato je bil vsak zagon rdeč (točka 11 načrta izboljšav, 19. 11. 2026).
    // Ob izhodu starša (preklic zagona) se ustavi tudi meritev: nič več klicev AI; rezervacija 1 $ ostane šteta.
    const ubij = () => child.kill("SIGTERM");
    // Preklic v GitHubu pošlje SIGINT/SIGTERM, ob katerih Node dogodka »exit« ne sproži: ustavi otroka tudi takrat.
    const ubijInKoncaj = () => (ubij(), process.exit(130));
    process.once("exit", ubij);
    process.once("SIGINT", ubijInKoncaj);
    process.once("SIGTERM", ubijInKoncaj);
    const konec = (r) => (process.off("exit", ubij), process.off("SIGINT", ubijInKoncaj), process.off("SIGTERM", ubijInKoncaj), fs.closeSync(fd), resolve(r));
    child.on("error", (e) => konec({ code: -1, napaka: String(e?.message || e) }));
    child.on("exit", (code) => konec({ code }));
  });
}

// Kaj zagon res pokrije: izmerjeni id-ji (vsaj en ocenjen odgovor), neizmerjeni in stanje za človeka.
export function pokritost(primeri, idji = [], ponovi = PONOVI) {
  const od = new Map(idji.map((id) => [id, 0]));
  for (const p of primeri || []) od.set(p.id, (od.get(p.id) || 0) + (Number(p.od) || 0));
  const izmerjeni = [...od].filter(([, n]) => n > 0).map(([id]) => id);
  const neizmerjeni = [...od].filter(([, n]) => !n).map(([id]) => id);
  return { izmerjeni, neizmerjeni, stanje: !izmerjeni.length ? "ni izmerjeno" : [...od.values()].some((n) => n < ponovi) ? "delno izmerjeno" : "končano" };
}

// Zakaj odgovori niso ocenjeni, v enem stavku (najpogostejši razlog). razlogi: besedila iz runChecked; »napaka klica: …« je
// neuspel klic (HTTP ali omrežje), vse drugo je besedilo ocenjevalca brez veljavne ocene.
export function razlogNeocenjenih(razlogi) {
  const stej = new Map();
  for (const x of razlogi || []) {
    const t = String(x || "").replace(/\s+/g, " ").trim();
    if (!t) continue;
    const napaka = /"error":\s*"((?:[^"\\]|\\.)*)/.exec(t)?.[1] || t.replace(/^napaka klica: /, "");
    const r = !t.startsWith("napaka klica:") ? "ocenjevalec ni vrnil veljavne ocene" : /dobroimetj|credit balance/i.test(t) ? "ponudnik AI je klice zavrnil: na računu ni dobroimetja" : /klepet 429\b|^napaka klica: 429\b/.test(t) ? "klici so bili zavrnjeni (429, omejitev)" : /klepet 5\d\d\b|^napaka klica: 5\d\d\b|fetch failed/.test(t) ? "ponudnik AI ali strežnik ni bil dosegljiv" : `klic ni uspel: ${napaka.slice(0, 120)}`;
    stej.set(r, (stej.get(r) || 0) + 1);
  }
  return [...stej].sort((a, b) => b[1] - a[1])[0]?.[0] || "";
}

// Seznam čakajočih iz zgodovine stanja, zapisanega pred AUDIT-382 (od najstarejšega zagona k najnovejšemu).
export function cakajoIzZgodovine(zgodovina) {
  const c = {};
  for (const z of [...(zgodovina || [])].reverse()) {
    if (z.stanje === "preskočeno" && !/tedenska meja/.test(z.razlog || "")) continue;
    const { izmerjeni, neizmerjeni } = pokritost(z.primeri, z.idji);
    for (const id of izmerjeni) delete c[id];
    for (const id of neizmerjeni) c[id] = { objava: z.objava, razlog: z.stanje === "končano" ? "noben odgovor ni bil ocenjen" : z.razlog || z.stanje };
  }
  return c;
}

// En poskus za to objavo. Vse odločitve so zapisane v stanje (zgodovina), da jih skrbnik vidi brez lupine.
export async function zaženi({
  env = process.env,
  root = ROOT,
  file = stateFile(env),
  now = () => new Date(),
  merljiv,
  zagon = zaženiSkripto,
  log = console.log,
  knjiga = knjigaFile(env),
} = {}) {
  // Vse await pred branjem stanja: od branja do zapisa rezervacije ni prekinitve v tem procesu.
  const jeMerljiv = merljiv || (await privzetoMerljiv(root));
  const stanje = preberiStanje(file);
  if (!stanje) {
    log(`[evklid] meritev po objavi: ne zaženem (stanje ${path.basename(file)} je pokvarjeno; preglej ali izbriši)`);
    return { ok: false, razlog: "pokvarjeno stanje" };
  }
  const teden = isoTeden(now());
  if (stanje.teden !== teden) Object.assign(stanje, { teden, porabljeno_usd: 0 });
  // Prekinjen prejšnji zagon: rezervacija (cel 1 $) ostane šteta.
  for (const z of stanje.zgodovina || []) if (z.stanje === "teče") Object.assign(z, { stanje: "prekinjeno", strosek_usd: z.rezervirano_usd });

  const zdaj = odtisi(root);
  // Spremenjene, a še neizmerjene lekcije (AUDIT-382); izbrisanih ni več treba meriti.
  if (!stanje.cakajo) {
    stanje.cakajo = cakajoIzZgodovine(stanje.zgodovina);
    // Stara zgodovina pozna največ MAX_PRIMEROV lekcij na zagon; drugih spremenjenih lekcij iz nje ni mogoče obnoviti.
    if ((stanje.zgodovina || []).some((z) => z.spremenjenih > (z.idji || []).length)) stanje.cakajo_nepopoln = true;
  }
  for (const id of Object.keys(stanje.cakajo)) if (!zdaj[`content/lessons/${id}.md`] || !jeMerljiv(id)) delete stanje.cakajo[id];
  // Ročni zagon delovnega toka z izbiro »cakajoce«: izmeri čakajoče lekcije; nove spremembe pusti naslednji objavi.
  const rocno = env.EVKLID_MERITEV_CAKAJOCE === "1" && !!stanje.odtisi;
  const commit = env.GITHUB_SHA || env.RENDER_GIT_COMMIT || `odtis-${crypto.createHash("sha1").update(JSON.stringify(zdaj)).digest("hex").slice(0, 12)}`;
  const objava = rocno ? `${commit.slice(0, 12)} ročno ${env.GITHUB_RUN_ID || now().toISOString()}` : commit;
  if ((stanje.objave || []).includes(objava)) {
    zapisiStanje(file, stanje);
    return { ok: false, razlog: "ta objava je že obdelana (največ en zagon na objavo)" };
  }
  const prvic = !stanje.odtisi;
  const poti = prvic || rocno ? [] : spremenjene(stanje.odtisi, zdaj);
  let krog = [];
  try {
    krog = idjiKroga(fs.readFileSync(path.join(root, "docs/spremembe-prompta.md"), "utf8"));
  } catch {}
  const vsi = rocno ? Object.keys(stanje.cakajo) : izberiIdje(poti, { krog, merljiv: jeMerljiv, max: Infinity });
  const idji = vsi.slice(0, MAX_PRIMEROV);
  const odl = prvic ? { ok: false, razlog: "prvi zagon: shranjeno izhodišče za primerjavo naslednjih objav" } : odlociZagon(stanje, { objava, teden, idji, knjiga: porabaKnjige(knjiga, teden) });

  // Commit je obdelan že zdaj (pred zagonom): ponovni zagon istega commita ne meri znova.
  stanje.objave = [...(stanje.objave || []), objava].slice(-50);
  if (!rocno) stanje.odtisi = zdaj;
  // Odtisi so že premaknjeni, zato vsaka izbrana lekcija čaka, dokler ni ocenjen vsaj en njen odgovor (tudi če se zagon sesuje).
  const kratko = rocno ? objava : objava.slice(0, 12);
  for (const [i, id] of vsi.entries())
    if (!rocno || i < MAX_PRIMEROV) {
      delete stanje.cakajo[id]; // na konec seznama: tudi po sesutem ročnem zagonu so naslednje na vrsti druge
      stanje.cakajo[id] = { objava: kratko, razlog: !odl.ok ? odl.razlog : i < MAX_PRIMEROV ? "zagon se ni končal" : `v enem zagonu največ ${MAX_PRIMEROV} lekcije` };
    }
  const vnos = { cas: now().toISOString(), objava: kratko, teden, spremenjenih: poti.length, idji, stanje: odl.ok ? "teče" : !prvic && !vsi.length ? (poti.length ? "brez merljivih sprememb" : "brez sprememb") : "preskočeno", razlog: rocno && !vsi.length ? "nobena lekcija ne čaka na meritev" : odl.razlog };
  stanje.zgodovina = [vnos, ...(stanje.zgodovina || [])].slice(0, ZGODOVINA);
  if (!odl.ok) {
    zapisiStanje(file, stanje);
    log(`[evklid] meritev po objavi: ne zaženem (${odl.razlog})`);
    return odl;
  }

  // Rezervacija celega zagona pred klicem: tedenska meja drži tudi, če proces pade.
  vnos.rezervirano_usd = MAX_ZAGON_USD;
  stanje.porabljeno_usd = porabaTedna(stanje, teden) + MAX_ZAGON_USD;
  zapisiStanje(file, stanje);
  const mapa = path.join(path.dirname(file), "meritve-po-objavi");
  fs.mkdirSync(mapa, { recursive: true });
  const ime = `${vnos.cas.replace(/[:.]/g, "-")}-${vnos.objava.replace("ročno", "rocno").replace(/[^\w-]+/g, "-")}`;
  const izidFile = path.join(mapa, `${ime}.json`);
  vnos.dnevnik = `${ime}.log`;
  log(`[evklid] meritev po objavi: ${idji.join(", ")} (${PONOVI}×, največ ${MAX_ZAGON_USD} $; ta teden že ${dec(stanje.porabljeno_usd - MAX_ZAGON_USD + porabaKnjige(knjiga, teden))} $)`);
  const r = await zagon({ idji, maxUsd: MAX_ZAGON_USD, izidFile, logFile: path.join(mapa, vnos.dnevnik), root });

  // Rezervacija odpade le, če je skripta zapisala izid (njen strošek je že v knjigi); sicer ostane cel 1 $.
  const s2 = preberiStanje(file) || stanje;
  const v2 = (s2.zgodovina || []).find((z) => z.cas === vnos.cas && z.objava === vnos.objava) || vnos;
  let izid = null;
  try {
    izid = JSON.parse(fs.readFileSync(izidFile, "utf8"));
  } catch {}
  const dejansko = Number(izid?.strosek_usd);
  if (izid && Number.isFinite(dejansko) && dejansko >= 0) {
    if (s2.teden === teden) s2.porabljeno_usd = Math.max(0, (Number(s2.porabljeno_usd) || 0) - MAX_ZAGON_USD);
    const p = pokritost(izid.primeri, idji, Number(izid.ponovi) || PONOVI);
    const razlog = p.stanje === "končano" ? "" : izid.razlog_neocenjenih || (izid.ustavljeno_ob_meji ? `ustavljeno ob meji ${MAX_ZAGON_USD} $` : "noben odgovor ni bil ocenjen");
    s2.cakajo ||= {};
    for (const id of p.izmerjeni) delete s2.cakajo[id];
    for (const id of p.neizmerjeni) {
      delete s2.cakajo[id]; // na konec seznama: naslednji ročni zagon začne pri drugih
      s2.cakajo[id] = { objava: vnos.objava, razlog };
    }
    Object.assign(v2, { stanje: r.code === 0 ? p.stanje : "napaka", razlog, strosek_usd: Number(dejansko.toFixed(4)), ustavljeno_ob_meji: !!izid.ustavljeno_ob_meji, primeri: izid.primeri });
  } else Object.assign(v2, { stanje: "napaka", strosek_usd: MAX_ZAGON_USD, razlog: `skripta ni zapisala izida (izhod ${r.code}${r.napaka ? `, ${r.napaka}` : ""}); šteje cel ${MAX_ZAGON_USD} $` });
  zapisiStanje(file, s2);
  fs.rmSync(`${izidFile}.napredek.json`, { force: true }); // odgovori modela; povzetek je v izidu
  pocistiDnevnike(mapa);
  log(`[evklid] meritev po objavi: ${v2.stanje}, strošek ${dec(v2.strosek_usd)} $; ta teden ${dec(porabaTedna(s2, teden) + porabaKnjige(knjiga, teden))} $ od ${MAX_TEDEN_USD} $`);
  return { ok: true, vnos: v2 };
}

// Opozorilo za stran zagona v GitHubu iz izida zaženi() (ena vrstica); prazno, ko je vse izmerjeno ali ni bilo česa meriti.
export function opozoriloZagona(r) {
  const v = r?.vnos;
  const t = !v ? (/tedenska meja|pokvarjeno/.test(r?.razlog || "") ? `ni izmerjeno: ${r.razlog}` : "") : v.stanje === "končano" ? "" : `${v.stanje}${v.razlog ? `: ${v.razlog}` : ""}`;
  return t.replace(/\s+/g, " ");
}

function pocistiDnevnike(mapa) {
  try {
    const f = fs.readdirSync(mapa).filter((x) => x.endsWith(".log")).sort();
    for (const x of f.slice(0, Math.max(0, f.length - DNEVNIKI))) {
      fs.rmSync(path.join(mapa, x), { force: true });
      fs.rmSync(path.join(mapa, x.replace(/\.log$/, ".json")), { force: true });
    }
  } catch {}
}

// Merljiva lekcija: tema obstaja in ima vsaj en rešeni primer (isti pogoj kot pick() v primerjava-modelov.js),
// sicer bi skripta ob neznanem id-ju končala brez meritve.
async function privzetoMerljiv(root) {
  const { getTopic } = await import("../vsebina/curriculum.js");
  const { examplesOf } = await import("../../scripts/meritve/meritev-natancnosti.js");
  return (id) => {
    const f = path.join(root, "content/lessons", `${id}.md`);
    try {
      return !!getTopic(id) && fs.existsSync(f) && examplesOf(f).length > 0;
    } catch {
      return false;
    }
  };
}

// Skrbnik: GET /api/admin/meritev-po-objavi (besedilo) ali ?json=1. Brez prijave skrbnika 403.
// Znesek za skrbnika: decimalna vejica; neberljiva knjiga (Infinity) ni »Infinity $«.
const usd = (x) => (Number.isFinite(Number(x)) ? `${Number(x).toFixed(2).replace(".", ",")} $` : "neznano (knjiga stroška ni berljiva, zagon se ne zažene)");
export function povzetekBesedilo(s, { knjiga = 0 } = {}) {
  const teden = isoTeden();
  const vrstice = [
    "Meritev natančnosti po objavi",
    `Ta teden (${teden}, UTC): ${usd(porabaTedna(s, teden) + knjiga)} od ${MAX_TEDEN_USD} $ (vse meritve v tej knjigi stroška); en zagon največ ${MAX_ZAGON_USD} $.`,
    "",
  ];
  const cakajo = Object.entries(s.cakajo || {});
  if (cakajo.length) {
    vrstice.push(`Čaka na meritev: ${cakajo.length} (spremenjene lekcije brez ocenjenega odgovora; izmeri jih le ročni zagon z izbiro »cakajoce«, do ${MAX_PRIMEROV} naenkrat):`);
    for (const [id, c] of cakajo.slice(0, 40)) vrstice.push(`  - ${id} (objava ${c.objava}: ${c.razlog})`);
    if (cakajo.length > 40) vrstice.push(`  … in še ${cakajo.length - 40}`);
    vrstice.push("");
  }
  if (s.cakajo_nepopoln) vrstice.push("Seznam čakajočih ni popoln: pred uvedbo seznama (31. 12. 2026) so bile spremenjene še druge lekcije, ki jih stara zgodovina ne našteje.", "");
  const zg = s.zgodovina || [];
  if (!zg.length) vrstice.push("Še ni bilo nobenega zagona.");
  for (const z of zg) {
    // Zapisi pred AUDIT-382 imajo »končano« tudi brez ocenjenih odgovorov.
    const stanjeZ = z.stanje === "končano" ? pokritost(z.primeri, z.idji).stanje : z.stanje;
    vrstice.push(`${z.cas.slice(0, 16).replace("T", " ")} UTC · objava ${z.objava} · ${stanjeZ}${z.strosek_usd != null ? ` · ${usd(z.strosek_usd)}` : ""}`);
    if (z.razlog) vrstice.push(`  ${z.razlog}`);
    if (z.idji?.length && z.stanje !== "preskočeno") vrstice.push(`  primeri: ${z.idji.join(", ")}`);
    for (const p of z.primeri || []) {
      vrstice.push(Number(p.od) > 0 ? `  - ${p.id}: napaka ${p.napaka}, manjša ${p.manjsa_napaka}, pravilno ${p.pravilno} od ${p.od}${p.od < PONOVI ? ` (načrtovano ${PONOVI})` : ""}` : `  - ${p.id}: ni izmerjeno (ocenjenih odgovorov 0 od ${PONOVI})`);
      for (const r of p.razlogi || []) vrstice.push(`      ${r}`);
    }
    if (z.ustavljeno_ob_meji) vrstice.push(`  ustavljeno ob meji ${MAX_ZAGON_USD} $ (niso vsi odgovori ocenjeni)`);
    if (z.dnevnik) vrstice.push(`  dnevnik: meritve-po-objavi/${z.dnevnik}`);
  }
  return vrstice.join("\n") + "\n";
}

export function mountMeritevPoObjavi(app, { isAdmin, file = () => stateFile(), knjiga = () => knjigaFile() }) {
  app.get("/api/admin/meritev-po-objavi", (req, res) => {
    if (!isAdmin(req)) return res.status(403).json({ error: "Samo za skrbnika." });
    const prebrano = preberiStanje(file());
    const s = prebrano || { zgodovina: [] };
    const k = porabaKnjige(knjiga(), isoTeden());
    const { odtisi: _o, objave: _b, ...javno } = s;
    res.set("Cache-Control", "no-store");
    if (req.query.json) return res.json({ ...javno, pokvarjeno_stanje: !prebrano, porabljeno_ta_teden_usd: porabaTedna(s, isoTeden()) + k, meja_zagon_usd: MAX_ZAGON_USD, meja_teden_usd: MAX_TEDEN_USD });
    const opomba = "Od 16. 11. 2026 meritev teče v GitHubu (Actions > Meritev po objavi); tu je zgodovina zagonov na strežniku.\n\n";
    res.type("text/plain; charset=utf-8").send(opomba + (prebrano ? "" : "POZOR: stanje meritve je pokvarjeno.\n") + povzetekBesedilo(s, { knjiga: k }));
  });
}
