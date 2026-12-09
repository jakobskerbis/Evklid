// Faza 0 – izhodiščne meritve zmogljivosti (docs/meritve/zmogljivost-2026-11-13.md).
// Ista skripta da številke »prej« in »potem« za vsak PR, ki spreminja hitrost ali pomnilnik.
//
// Deli (--samo zagon,poti,sql,prvo,instruktor,velika,obremenitev,prijavljen,kliki; privzeto vsi razen obremenitev, prijavljen in kliki):
//   zagon      0.1 čas do prvega /healthz 200 in RSS/kopica po uvozih, createApp, warmStatic, tiskPredgrej
//   poti       0.2 p50/p95/p99 in zamik zanke dogodkov pri 1, 10 in 50 hkratnih uporabnikih
//   sql        0.3 EXPLAIN QUERY PLAN za vsak stavek SQL na teh poteh (SCAN brez indeksa)
//   prvo       0.4 prvo odprtje v brskalniku (zahteve, bajti, globina uvozov, LCP, INP, CLS, dolge naloge)
//   instruktor 0.5 inštruktor v preizkusnem načinu: čas do prvega bajta SSE in do konca po načinih
//   velika     0.6 poti in sql še na sintetični bazi (5000 profilov, 200 000 sporočil, 1 000 000 vrstic porabe)
//   obremenitev D6 obremenitveni test z omejitvijo kot Render starter (cgroup v1: --pomnilnik 512 MB, --cpu 0,5):
//              c sočasnih učencev (--stopnje, tu privzeto 20,40,60,80) --trajanje s (privzeto 120) sprašuje inštruktorja
//              in pošilja fotografije; po stopnjah statusi, latence, največji pomnilnik, OOM, zamik zanke dogodkov.
//              Samo z --samo obremenitev (traja ~10 min, potrebuje koren za /sys/fs/cgroup; podrobnosti pri
//              merjenjeObremenitve). Zastavice: --pomnilnik 512, --cpu 0.5, --trajanje 120, --premor 0 (ms med dejanji
//              učenca), --mock-zamik 15 (EVKLID_MOCK_DELAY_MS), --stopnje 20,40,60,80; --hitro skrajša stopnjo na 20 s.
//   prijavljen P1 prijavljen učenec (21 dni napredka, 40 pogovorov, zadnji s 120 sporočili) na strežniku z mejo kot
//              Render starter (cgroup, --cpu/--pomnilnik) za posrednikom HTTP/2, Chromium CPU 4× + Slow 4G, telefon in
//              računalnik, prvi in ponovni obisk (service worker): Učna pot uporabna, LCP, CLS, INP, prenos; Inštruktor:
//              polje uporabno, dolgi pogovor, prvi znak odgovora (--mock-zamik, brez časa pravega modela). Zastavice:
//              --naprave, --velika-baza, --brez-cgroup, --http1, --slike <mapa>. Potrebuje koren za cgroup (sicer samo
//              taskset) in openssl. Podrobnosti pri merjenjePrijavljenega.
//   kliki      P2 isti učenec in strežnik kot »prijavljen«, telefon 390×844 s CPU 4× in Slow 4G, ponovni obisk (service
//              worker): pravi tap na vsak glavni zavihek in dejanje (tema, Vadi, Preveri, pogovor, menjava profila, meni,
//              Nazaj …) – INP tega klika in čas do uporabne vsebine. Zastavice kot pri »prijavljen« (--naprave telefon),
//              --kroga 2 (še drugo odprtje istega zaslona). Podrobnosti pri klikiVBrskalniku.
// Zastavice: --json <datoteka> (vsi rezultati), --md <datoteka> (povzetek v Markdown), --brskalnik chromium,webkit,
//   --stopnje 1,10,50, --uporabniki 50, --brez-taskset, --hitro (manj ponovitev, za preizkus skripte),
//   --tople-povezave (poti 0.2: pred meritvijo odpre c povezav, kot za posrednikom Renderja),
//   --obdrzi (začasna mapa z bazami ostane, npr. za scripts/meritve/meritev-produkcija.mjs na sintetični bazi).
//
// Strežnik teče v svojem procesu (server/index.js), z računi (EVKLID_ACCOUNTS=1), v preizkusnem načinu (EVKLID_MOCK=1,
// brez ključa API: pravega modela ne kliče nikoli), z zavrženo bazo v začasni mapi in zavrženim ključem šifriranja.
// Pripet je na eno jedro (taskset -c 0), da je bližje Renderju (0,5 CPU); merilnik in brskalnik tečeta na ostalih.
// V strežnik se naloži majhen predhodni modul (--import, samo za meritev): zamik zanke dogodkov
// (perf_hooks.monitorEventLoopDelay) in zajem stavkov SQL (ovoj DatabaseSync.prototype.prepare); poroča prek IPC.
// Aplikacija se ne spremeni in ne dobi nove poti.
//
// Zagon (težko delo, glej docs/pregled.md): flock /tmp/evklid-tezko.lock node scripts/meritve/meritev-zmogljivosti.mjs --json m.json --md m.md
import { spawn, spawnSync } from "node:child_process";
import crypto from "node:crypto";
import fs from "node:fs";
import http from "node:http";
import os from "node:os";
import path from "node:path";
import { createRequire } from "node:module";
import { performance } from "node:perf_hooks";
import { DatabaseSync } from "node:sqlite";
import { fileURLToPath, pathToFileURL } from "node:url";
import zmogljivostStreznik from "./zmogljivost-streznik.mjs";
import zmogljivostPrijavljen from "./zmogljivost-prijavljen.mjs";
import zmogljivostPovzetek from "./zmogljivost-povzetek.mjs";

const require = createRequire(import.meta.url);
const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const BRAND = JSON.parse(fs.readFileSync(path.join(ROOT, "brand.json"), "utf8"));
const hitrost = require("./meri-hitrost.cjs"); // DEVICES, SLOW_4G, cdpSetup, freePort, PAGE_MERI

const args = process.argv.slice(2);
const arg = (n) => (args.indexOf(n) >= 0 ? args[args.indexOf(n) + 1] : null);
const DELI = ["zagon", "poti", "sql", "prvo", "instruktor", "velika", "obremenitev", "prijavljen", "kliki"];
const SAMO = new Set(
  (arg("--samo") || DELI.filter((d) => d !== "obremenitev" && d !== "prijavljen" && d !== "kliki").join(","))
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean),
);
for (const d of SAMO) if (!DELI.includes(d)) throw new Error(`neznan del »${d}« (možni: ${DELI.join(", ")})`);
const HITRO = args.includes("--hitro");
// --tople-povezave: pred vsako meritvijo poti c hkratnih /healthz odpre c povezav HTTP (kot pri Renderju, kjer posrednik
// drži odprte povezave do strežnika). Brez zastavice nove povezave nastajajo med nasičenjem; strežnik jih takrat sprejme
// šele ob naslednjem krogu zanke dogodkov, kar doda rep več sekund (K-14, docs/meritve/obremenitev-2026-11-26.md).
const TOPLE = args.includes("--tople-povezave");
const STOPNJE = (arg("--stopnje") || "1,10,50").split(",").map(Number);
const N_UPORABNIKOV = Math.max(Number(arg("--uporabniki")) || 50, ...STOPNJE);
// Obremenitev (D6): stopnje sočasnih učencev (isti --stopnje kot pri poteh; z --samo obremenitev privzeto 20,40,60,80), trajanje stopnje, meje cgroup, premor med dejanji učenca, zamik kosov
// preizkusnega odgovora (server/instruktor/claude.js mockReply: 6 znakov na kos).
const O_STOPNJE = (arg("--stopnje") || "20,40,60,80").split(",").map(Number);
const O_TRAJANJE_S = Number(arg("--trajanje")) || (HITRO ? 20 : 120);
const O_POMNILNIK_MB = Number(arg("--pomnilnik")) || 512;
const O_CPU = Number(arg("--cpu")) || 0.5;
const O_PREMOR_MS = Number(arg("--premor")) || 0;
const O_MOCK_ZAMIK = arg("--mock-zamik") ?? "15";
const BRSKALNIKI = (arg("--brskalnik") || "chromium").split(",");
const TASKSET = !args.includes("--brez-taskset") && spawnSync("taskset", ["-c", "0", "true"]).status === 0;
const JEDRA = os.cpus().length;

// Merilnik (ta proces in brskalnik) na jedrih 1…n, strežnik sam na jedru 0.
if (TASKSET && JEDRA > 1 && !process.env.MERITEV_ZMOGLJIVOSTI_OTROK) {
  const r = spawnSync(
    "taskset",
    ["-c", `1-${JEDRA - 1}`, process.execPath, "--disable-warning=ExperimentalWarning", ...process.execArgv, ...process.argv.slice(1)],
    {
      stdio: "inherit",
      env: { ...process.env, MERITEV_ZMOGLJIVOSTI_OTROK: "1" },
    },
  );
  process.exit(r.status ?? 1);
}

const TMP = fs.mkdtempSync(path.join(os.tmpdir(), `${BRAND.slug}-meritev-`));
const KLJUC = crypto.randomBytes(32).toString("base64"); // zavržen ključ šifriranja polj (server/varnost/crypto-polje.js)
process.env.EVKLID_DATA_KEY = KLJUC; // seal() pri polnjenju baze uporabi isti ključ kot strežnik
const GESLO = "geslo-meritve-1234";
const LEKCIJA = "MAT-OS-8/algebrski-izrazi";
const SLIKA_PNG = fs.readFileSync(path.join(ROOT, "assets", `${BRAND.slug}.png`)); // 342 KB, kot fotografija naloge
const SLIKA = `data:image/png;base64,${SLIKA_PNG.toString("base64")}`;
// Besedilo v celici tabele Markdown: najprej poševnica, nato navpičnica.
const mdCelica = (t) => String(t).replace(/\\/g, "\\\\").replace(/\|/g, "\\|");
const log = (...a) => console.error(`[meritev ${new Date().toISOString().slice(11, 19)}]`, ...a);
// Ctrl-C ali ukinitev: brez tega bi »finally« na koncu ne tekel in začasna mapa bi ostala (strežniki so v isti
// skupini procesov in dobijo isti signal; prazno skupino cgroup pobriše naslednji zagon).
for (const sig of ["SIGINT", "SIGTERM"])
  process.once(sig, () => {
    fs.rmSync(TMP, { recursive: true, force: true });
    process.exit(130);
  });

// Okolje strežnika: brez ključev in brez nastavitev iz lupine (tudi s predpono starega imena, brand.json → legacy).
const PREDPONE = [BRAND.env, ...(BRAND.legacy || []).map((l) => l.env)].map((p) => `${p}_`);
const cistoOkolje = Object.fromEntries(
  Object.entries(process.env).filter(([k]) => !PREDPONE.some((p) => k.startsWith(p)) && !/^(ANTHROPIC|STRIPE|RESEND)_|^NODE_ENV$|^MERITEV_/.test(k)),
);
const OKOLJE = {
  ...cistoOkolje,
  // Nastavitve glibc iz render.yaml (vrnejo sproščen pomnilnik sistemu), da je RSS kot v produkciji (K-14).
  MALLOC_ARENA_MAX: "2",
  MALLOC_TRIM_THRESHOLD_: "131072",
  MALLOC_MMAP_THRESHOLD_: "131072",
  EVKLID_MOCK: "1",
  EVKLID_MOCK_DELAY_MS: "0", // brez umetnega čakanja med kosi odgovora: merimo samo čas strežnika
  EVKLID_SKRCI: process.env.MERITEV_SKRCI === "0" ? "0" : "1", // skrčene datoteke JS kot na produkciji (server/jedro/skrci.js); primerjava brez: MERITEV_SKRCI=0
  EVKLID_ACCOUNTS: "1",
  EVKLID_NEWS: "0",
  EVKLID_PASSWORD: "",
  EVKLID_DATA_KEY: KLJUC,
  EVKLID_BACKUPS: "0", // varnostna kopija po 2 min bi padla sredi meritve
  EVKLID_CAS: "0", // SymPy je ločen proces Python; ni del pomnilnika procesa Node
  EVKLID_PDF: "0",
  ANTHROPIC_API_KEY: "",
  STRIPE_SECRET_KEY: "",
  RESEND_API_KEY: "",
};

// ---------------------------------------------------------------------------------------------------------------
// Predhodni modul v strežniku (samo za meritev): zamik zanke dogodkov in zajem SQL; ukazi prek IPC.
const PREDLOG = `
import { monitorEventLoopDelay } from "node:perf_hooks";
import { DatabaseSync, StatementSync } from "node:sqlite";
const LOCLJIVOST = 10;
const eld = monitorEventLoopDelay({ resolution: LOCLJIVOST });
eld.enable();
const sqls = new Map();
let oznaka = null;
let priprav = 0;
let zadnjaBaza = null;
const vnos = (sql, db) => {
  let e = sqls.get(sql);
  if (!e) sqls.set(sql, (e = { n: 0, poti: {}, ms: 0, max: 0, klicev: 0, db }));
  return e;
};
const prepare = DatabaseSync.prototype.prepare;
DatabaseSync.prototype.prepare = function (sql, ...rest) {
  priprav++;
  zadnjaBaza = this;
  if (oznaka !== null && typeof sql === "string") {
    const e = vnos(sql, this);
    e.n++;
    e.poti[oznaka] = (e.poti[oznaka] || 0) + 1;
  }
  return prepare.call(this, sql, ...rest);
};
// Čas izvajanja stavkov (all/get/run; iterate je len in ni štet), samo med zajemom.
for (const m of ["all", "get", "run"]) {
  const f = StatementSync.prototype[m];
  StatementSync.prototype[m] = function (...a) {
    if (oznaka === null) return f.apply(this, a);
    const t = process.hrtime.bigint();
    try {
      return f.apply(this, a);
    } finally {
      const d = Number(process.hrtime.bigint() - t) / 1e6;
      const e = vnos(this.sourceSQL, zadnjaBaza);
      e.ms += d;
      e.klicev++;
      if (d > e.max) e.max = d;
    }
  };
}
// Histogram šteje cel interval (LOCLJIVOST ms) in zamik; poročamo samo zamik.
const ms = (ns) => Math.max(0, Math.round((ns / 1e6 - LOCLJIVOST) * 100) / 100);
process.on("message", (m) => {
  if (!m || typeof m !== "object" || !m.meritev) return;
  const odg = { id: m.id };
  if (m.meritev === "ponastavi") {
    eld.reset();
    priprav = 0;
  } else if (m.meritev === "porocilo") {
    odg.eld = { p50: ms(eld.percentile(50)), p95: ms(eld.percentile(95)), p99: ms(eld.percentile(99)), max: ms(eld.max), povp: ms(eld.mean) };
    odg.priprav = priprav;
    odg.mem = process.memoryUsage();
  } else if (m.meritev === "sql") {
    oznaka = m.oznaka ?? null;
  } else if (m.meritev === "razlozi") {
    oznaka = null;
    odg.sql = [...sqls].map(([sql, e]) => {
      let plan;
      try {
        plan = prepare.call(e.db || zadnjaBaza, "EXPLAIN QUERY PLAN " + sql).all().map((r) => r.detail);
      } catch (err) {
        plan = ["napaka: " + err.message];
      }
      return { sql, n: e.n, poti: e.poti, ms: Math.round(e.ms * 100) / 100, max: Math.round(e.max * 100) / 100, klicev: e.klicev, plan };
    });
    sqls.clear();
  }
  process.send(odg);
});
process.channel?.unref?.();
`;
const PREDLOG_DAT = path.join(TMP, "predlog.mjs");
fs.writeFileSync(PREDLOG_DAT, PREDLOG);

// Zagon po fazah (0.1): kot server/index.js, a z meritvijo pomnilnika med koraki in s čakanjem na oba predgretja.
const FAZE = `
const root = process.env.MERITEV_ROOT;
const u = (p) => new URL(p, "file://" + root + "/").href;
const mem = (extra = {}) => {
  const m = process.memoryUsage();
  return { t: Math.round(performance.now()), rss: m.rss, heapUsed: m.heapUsed, heapTotal: m.heapTotal, external: m.external, arrayBuffers: m.arrayBuffers, ...extra };
};
const faze = { zacetek: mem() };
await import(u("server/env.js"));
const path = await import("node:path");
const { openDb } = await import(u("server/db.js"));
await import(u("server/brand.js"));
await import(u("server/varnost/kopije.js"));
const { createApp } = await import(u("server/app.js"));
await import(u("server/instruktor/claude.js"));
await import(u("server/cas.js"));
await import(u("server/pilot/meritev-po-objavi.js"));
faze.uvozi = mem();
const store = openDb();
const feedbackFile = path.resolve(path.dirname(process.env.EVKLID_DB), "povratne-informacije.json");
const trendsFile = path.resolve(path.dirname(feedbackFile), "kozmetika-trendi.json");
const app = createApp(store, { feedbackFile, trendsFile });
faze.createApp = mem();
const server = await new Promise((r) => { const s = app.listen(0, () => r(s)); });
const res = await fetch("http://127.0.0.1:" + server.address().port + "/healthz");
faze.healthz = mem({ status: res.status });
let t = performance.now();
const n = await app.locals.warmStatic();
faze.warmStatic = mem({ datotek: n, ms: Math.round(performance.now() - t) });
t = performance.now();
const strani = await app.locals.tiskPredgrej();
faze.tiskPredgrej = mem({ strani, ms: Math.round(performance.now() - t) });
globalThis.gc?.();
faze.poGC = mem();
console.log("MERITEV_FAZE " + JSON.stringify(faze));
process.exit(0);
`;
const FAZE_DAT = path.join(TMP, "faze.mjs");
fs.writeFileSync(FAZE_DAT, FAZE);

// ---------------------------------------------------------------------------------------------------------------
// Pomožno
const kvantil = (arr, p) => {
  if (!arr.length) return null;
  const s = [...arr].sort((a, b) => a - b);
  return s[Math.min(s.length - 1, Math.max(0, Math.ceil((p / 100) * s.length) - 1))];
};
const r1 = (x) => (x == null ? null : Math.round(x * 10) / 10);
const MB = (b) => (b == null ? null : Math.round((b / 1048576) * 10) / 10);
const KB = (b) => (b == null ? null : Math.round(b / 1024));
const pocakaj = (ms) => new Promise((r) => setTimeout(r, ms));
const vmRss = (pid) => {
  try {
    return Number(/VmRSS:\s+(\d+)/.exec(fs.readFileSync(`/proc/${pid}/status`, "utf8"))[1]) * 1024;
  } catch {
    return null;
  }
};

function ukazNode(nodeArgs) {
  return TASKSET ? ["taskset", ["-c", "0", process.execPath, ...nodeArgs]] : [process.execPath, nodeArgs];
}

// Strežnik (server/index.js) v svojem procesu; vrne sejo z ukazi IPC.
// cgroup: seznam datotek cgroup.procs; lupina vanje zapiše svoj pid in se nato zamenja s strežnikom (exec), zato
// meje veljajo od prvega bajta procesa Node.
// Meja kopice V8 iz »npm start« (package.json), kot v produkciji: brez nje V8 v vsebniku s 512 MB ne čuti meje in
// pospravlja prepozno (K-14, docs/meritve/obremenitev-2026-11-26.md).
const KOPICA_MB = /--max-old-space-size=(?:\$\{EVKLID_KOPICA_MB:-)?(\d+)/.exec(JSON.parse(fs.readFileSync(path.join(ROOT, "package.json"), "utf8")).scripts?.start || "")?.[1];
const KOPICA = KOPICA_MB ? [`--max-old-space-size=${KOPICA_MB}`] : [];
async function zazeniStreznik(dbFile, { predlog = true, okolje = {}, cgroup = null } = {}) {
  const port = await hitrost.freePort();
  const nodeArgs = ["--disable-warning=ExperimentalWarning", ...KOPICA, ...(predlog ? ["--import", pathToFileURL(PREDLOG_DAT).href] : []), "server/index.js"];
  let [cmd, argv] = ukazNode(nodeArgs);
  if (cgroup?.length) {
    // Poti skupine kot argumenti (ne vstavljene v ukaz): lupina vpiše svoj PID v vsako, nato exec strežnika.
    const vpis = 'while [ "$1" != "--" ]; do echo $$ > "$1" || exit 1; shift; done; shift; exec "$@"';
    [cmd, argv] = ["sh", ["-c", vpis, "sh", ...cgroup, "--", cmd, ...argv]];
  }
  const t0 = performance.now();
  const srv = spawn(cmd, argv, { cwd: ROOT, env: { ...OKOLJE, PORT: String(port), EVKLID_DB: dbFile, ...okolje }, stdio: ["ignore", "pipe", "pipe", "ipc"] });
  const izpis = [];
  const vrstice = [];
  const ob = (d) => {
    const s = String(d);
    izpis.push(s);
    for (const l of s.split("\n")) if (l.trim()) vrstice.push({ t: performance.now() - t0, l });
  };
  srv.stdout.on("data", ob);
  srv.stderr.on("data", ob);
  let konec = null;
  let signal = null;
  srv.on("exit", (code, sig) => {
    konec = code ?? sig ?? "?";
    signal = sig;
  });
  const base = `http://127.0.0.1:${port}`;
  let tHealthz = null;
  while (performance.now() - t0 < 120_000 && konec === null) {
    const ok = await new Promise((res) => {
      const rq = http.get(base + "/healthz", (r) => {
        r.resume();
        res(r.statusCode === 200);
      });
      rq.on("error", () => res(false));
      rq.setTimeout(1000, () => rq.destroy());
    });
    if (ok) {
      tHealthz = performance.now() - t0;
      break;
    }
    await pocakaj(10);
  }
  if (tHealthz === null) {
    srv.kill("SIGKILL");
    throw new Error(`strežnik se ni zagnal:\n${izpis.join("").slice(-3000)}`);
  }
  let n = 0;
  const cakajo = new Map();
  srv.on("message", (m) => {
    const f = cakajo.get(m?.id);
    if (f) {
      cakajo.delete(m.id);
      f(m);
    }
  });
  const ukaz = (m) =>
    predlog
      ? new Promise((res, rej) => {
          const id = ++n;
          cakajo.set(id, res);
          srv.send({ ...m, id }, (e) => e && rej(e));
        })
      : Promise.resolve({});
  const ustavi = async () => {
    if (konec !== null) return;
    srv.kill("SIGTERM");
    for (let i = 0; i < 100 && konec === null; i++) await pocakaj(100);
    if (konec === null) srv.kill("SIGKILL");
  };
  const stanje = () => ({ konec, signal });
  return { base, srv, pid: srv.pid, t0, tHealthz, izpis, vrstice, ukaz, ustavi, dbFile, stanje };
}

// Odjemalec s piškotki (en na uporabnika), kot v testih (test/accounts/accounts.test.js).
class Odjemalec {
  constructor(base) {
    this.base = base;
    this.jar = {};
  }
  glave() {
    return {
      "Content-Type": "application/json",
      cookie: Object.entries(this.jar)
        .map(([k, v]) => `${k}=${v}`)
        .join("; "),
    };
  }
  piskotki(res) {
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(";");
      const i = kv.indexOf("=");
      this.jar[kv.slice(0, i)] = kv.slice(i + 1);
    }
  }
  async z(pot, { method = "GET", body, signal } = {}) {
    const res = await fetch(this.base + pot, {
      method,
      signal,
      redirect: "manual",
      headers: this.glave(),
      body: body === undefined ? undefined : JSON.stringify(body),
    });
    this.piskotki(res);
    const buf = Buffer.from(await res.arrayBuffer());
    return { status: res.status, bytes: buf.length, text: () => buf.toString("utf8"), json: () => JSON.parse(buf.toString("utf8")) };
  }
  // Pogovor z inštruktorjem (Server-Sent Events): čas do glav, prvega bajta telesa, prvega »delta«, »done« in konca.
  async tok(pot, body, { signal } = {}) {
    const t0 = performance.now();
    const res = await fetch(this.base + pot, { method: "POST", signal, headers: this.glave(), body: JSON.stringify(body) });
    const glave = performance.now() - t0;
    let prvi = null;
    let delta = null;
    let done = null;
    let buf = "";
    if (res.body) {
      const rd = res.body.getReader();
      const dec = new TextDecoder();
      for (;;) {
        const { done: d, value } = await rd.read();
        if (d) break;
        const t = performance.now() - t0;
        if (prvi === null) prvi = t;
        buf += dec.decode(value, { stream: true });
        if (delta === null && buf.includes("event: delta")) delta = t;
        if (done === null && buf.includes("event: done")) done = t;
      }
    }
    const napaka = buf.includes("event: error") || res.status !== 200;
    return {
      status: res.status,
      glave,
      prvi,
      delta,
      done,
      konec: performance.now() - t0,
      napaka,
      opis: napaka ? `${res.status} ${(/"code":"([^"]+)"/.exec(buf) || /"error":"([^"]{0,80})/.exec(buf) || [])[1] || ""}` : null,
      bytes: buf.length,
    };
  }
}

// Meritve strežnika (poti, inštruktor, SQL, zagon, prvi obisk, velika baza, obremenitev): ./zmogljivost-streznik.mjs.
const {
  pripraviUporabnike, merjenjePoti, NACINI, merjenjeInstruktorja, merjenjeSql, merjenjeZagona, staticnoPrvo, VITALI, odpriVBrskalniku,
  napolniVelikoBazo, IME_VRSTE, cgBeri, cgPisi, cgPolja, odstraniCgroup, ustvariCgroup, merjenjeObremenitve,
} = zmogljivostStreznik({
  ROOT, Odjemalec, GESLO, LEKCIJA, SLIKA, HITRO, TOPLE, vmRss, r1, kvantil, MB, STOPNJE, log, SLIKA_PNG, zazeniStreznik, pocakaj, ukazNode, FAZE_DAT,
  OKOLJE, KB, require, hitrost, BRAND, O_POMNILNIK_MB, O_CPU, O_TRAJANJE_S, O_PREMOR_MS, TMP, O_STOPNJE, O_MOCK_ZAMIK, TASKSET,
});

// Prijavljen učenec, kliki in seja: ./zmogljivost-prijavljen.mjs.
const {
  merjenjePrijavljenega, seja,
} = zmogljivostPrijavljen({
  arg, ROOT, pocakaj, hitrost, require, VITALI, BRAND, log, r1, TMP, O_CPU, O_POMNILNIK_MB, O_MOCK_ZAMIK, TASKSET, args, napolniVelikoBazo,
  zazeniStreznik, pripraviUporabnike, ustvariCgroup, cgPisi, MB, vmRss, cgBeri, cgPolja, odstraniCgroup, N_UPORABNIKOV, NACINI, merjenjePoti,
  merjenjeInstruktorja, merjenjeSql, staticnoPrvo, BRSKALNIKI, odpriVBrskalniku,
});

// Povzetek v Markdown: ./zmogljivost-povzetek.mjs.
const {
  povzetek,
} = zmogljivostPovzetek({
  MB, mdCelica, r1, BRSKALNIKI, IME_VRSTE,
});

// ---------------------------------------------------------------------------------------------------------------
const R = {
  datum: new Date().toISOString(),
  deli: [...SAMO],
  okolje: { node: process.version, cpu: os.cpus()[0]?.model, jeder: JEDRA, taskset: TASKSET, stopnje: STOPNJE, uporabnikov: N_UPORABNIKOV, hitro: HITRO },
};
const t00 = performance.now();
try {
  if (SAMO.has("zagon")) {
    const dbFile = path.join(TMP, "zagon", `${BRAND.slug}.db`);
    R.zagon = await merjenjeZagona(dbFile);
  }
  const izMale = { poti: SAMO.has("poti"), sql: SAMO.has("sql"), instruktor: SAMO.has("instruktor"), prvo: SAMO.has("prvo") };
  if (Object.values(izMale).some(Boolean)) R.male = await seja(path.join(TMP, "mala", `${BRAND.slug}.db`), izMale);
  if (SAMO.has("velika")) {
    const dbFile = path.join(TMP, "velika", `${BRAND.slug}.db`);
    fs.mkdirSync(path.dirname(dbFile), { recursive: true });
    const baza = await napolniVelikoBazo(dbFile);
    R.velika = { baza, ...(await seja(dbFile, { poti: true, sql: true })) };
  }
  if (SAMO.has("obremenitev")) R.obremenitev = await merjenjeObremenitve();
  if (SAMO.has("prijavljen")) R.prijavljen = await merjenjePrijavljenega();
  if (SAMO.has("kliki")) R.kliki = await merjenjePrijavljenega(true);
} finally {
  if (args.includes("--obdrzi")) log(`začasna mapa ostane: ${TMP}`);
  else fs.rmSync(TMP, { recursive: true, force: true });
}
R.trajanjeS = Math.round((performance.now() - t00) / 1000);
if (arg("--json")) fs.writeFileSync(arg("--json"), JSON.stringify(R, null, 1));
const md = povzetek(R);
if (arg("--md")) fs.writeFileSync(arg("--md"), md);
console.log(md);
log(`končano v ${R.trajanjeS} s`);
