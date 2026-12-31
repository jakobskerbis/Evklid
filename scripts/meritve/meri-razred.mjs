// Obremenitveni test »cel razred«: N učencev (privzeto 100) hkrati uporablja Evklid kot pri uri (9,5 plan, skalabilnost).
// Za razliko od D6 (meritev-zmogljivosti.mjs --samo obremenitev: samo inštruktor in fotografije) tu vsak učenec dela
// mešanico, posneto iz pravega odjemalca (Playwright, 10. 12. 2026): odpre aplikacijo, odpre temo, vadi naloge
// (practice/next → answer → modes), vpraša inštruktorja, skenira nalogo, odpre kartice. Med dejanji premisli
// (naključno 0–2 × --premor). Začetek je razpršen čez --zacetek sekund (učenci ne pritisnejo hkrati).
//
// Strežnik (server/index.js) teče v svojem procesu z zavrženo bazo in ključem, v preizkusnem načinu (EVKLID_MOCK=1,
// brez ključa API: 0 $), z mejo kot Render starter (cgroup v1: --cpu 0,5, --pomnilnik 512 MB; brez korena samo taskset)
// in mejo kopice iz »npm start«. Merilnik teče na drugih jedrih. Aplikacija se ne spremeni.
//
//   node scripts/meritve/meri-razred.mjs [--ucencev 100] [--trajanje 180] [--premor 15000] [--zacetek 30]
//       [--cpu 0.5] [--pomnilnik 512] [--mock-zamik 15] [--prijava] [--profil <mapa>] [--koren <repo>]
//       [--json izid.json] [--md izid.md]
//   --prijava  vsak učenec se ob začetku prijavi z geslom (prva ura razreda); privzeto so že prijavljeni (seja 365 dni)
//   --ip       razlicni (privzeto: vsak učenec s svojega naslova IP) ali sola (vsi za istim naslovom šole)
//   --profil   profil CPU strežnika (--cpu-prof) v mapo, za iskanje ozkih grl
//   --anglesko delež učencev z angleškim vmesnikom, 0–1 (privzeto 0): profil v angleščini in glava X-Evklid-Jezik
//   --koren    izmeri drugo različico repozitorija (prej/potem) z isto skripto
// Zagon (težko delo): flock /tmp/evklid-tezko.lock node scripts/meritve/meri-razred.mjs --md m.md
import { spawn, spawnSync } from "node:child_process";
import crypto from "node:crypto";
import fs from "node:fs";
import http from "node:http";
import net from "node:net";
import os from "node:os";
import path from "node:path";
import { performance } from "node:perf_hooks";
import { DatabaseSync } from "node:sqlite";
import { fileURLToPath, pathToFileURL } from "node:url";

const TA = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const args = process.argv.slice(2);
const ZNANI = {
  "--ucencev": 1,
  "--trajanje": 1,
  "--premor": 1,
  "--zacetek": 1,
  "--cpu": 1,
  "--pomnilnik": 1,
  "--mock-zamik": 1,
  "--prijava": 0,
  "--profil": 1,
  "--koren": 1,
  "--json": 1,
  "--md": 1,
  "--seme": 1,
  "--ip": 1,
  "--anglesko": 1,
};
for (let i = 0; i < args.length; i++) {
  if (!(args[i] in ZNANI)) {
    console.error(`Neznan argument »${args[i]}« (dovoljeni: ${Object.keys(ZNANI).join(", ")}).`);
    process.exit(1);
  }
  i += ZNANI[args[i]];
}
const arg = (n, d) => (args.includes(n) ? args[args.indexOf(n) + 1] : d);
const N = Number(arg("--ucencev", 100));
const TRAJANJE_S = Number(arg("--trajanje", 180));
const PREMOR_MS = Number(arg("--premor", 15000));
const ZACETEK_S = Number(arg("--zacetek", 30));
const CPU = Number(arg("--cpu", 0.5));
const POMNILNIK_MB = Number(arg("--pomnilnik", 512));
const MOCK_ZAMIK = String(arg("--mock-zamik", 15));
const PRIJAVA = args.includes("--prijava");
const PROFIL = arg("--profil", null);
const ROOT = path.resolve(arg("--koren", TA));
const SEME = Number(arg("--seme", 1));
const ANGLESKO = Number(arg("--anglesko", 0));
// Naslov odjemalca za posrednikom (Render: trust proxy 1, glava X-Forwarded-For): »razlicni« = vsak učenec od doma,
// »sola« = vsi za istim naslovom šolskega omrežja (meje po naslovu IP). Brez glave bi bil vsak zahtevek »lokalen« in bi
// šel po poteh samo za računalnik s strežnikom (npr. /api/usage s poročilom porabe), ki jih na Renderju ni.
const IP = arg("--ip", "razlicni");
if (!["razlicni", "sola"].includes(IP)) {
  console.error("--ip razlicni|sola");
  process.exit(1);
}
if (!(ANGLESKO >= 0 && ANGLESKO <= 1)) {
  console.error("--anglesko 0–1");
  process.exit(1);
}
if (!(N >= 1 && N <= 1000) || !(TRAJANJE_S >= 5) || !(PREMOR_MS >= 0) || !(ZACETEK_S >= 0)) {
  console.error("--ucencev 1–1000, --trajanje ≥ 5 s, --premor ≥ 0 ms, --zacetek ≥ 0 s.");
  process.exit(1);
}

const JEDRA = os.cpus().length;
const TASKSET = spawnSync("taskset", ["-c", "0", "true"]).status === 0 && JEDRA > 1;
// Merilnik na jedrih 1…n, strežnik sam na jedru 0.
if (TASKSET && !process.env.MERI_RAZRED_OTROK) {
  const r = spawnSync("taskset", ["-c", `1-${JEDRA - 1}`, process.execPath, ...process.execArgv, ...process.argv.slice(1)], {
    stdio: "inherit",
    env: { ...process.env, MERI_RAZRED_OTROK: "1" },
  });
  process.exit(r.status ?? 1);
}

const BRAND = JSON.parse(fs.readFileSync(path.join(ROOT, "brand.json"), "utf8"));
const TMP = fs.mkdtempSync(path.join(os.tmpdir(), `${BRAND.slug}-razred-`));
const KLJUC = crypto.randomBytes(32).toString("base64");
const GESLO = "geslo-meritve-1234";
const SLIKA_PNG = fs.readFileSync(path.join(ROOT, "assets", `${BRAND.slug}.png`)); // 342 KB, kot fotografija naloge
const SLIKA = `data:image/png;base64,${SLIKA_PNG.toString("base64")}`;
const log = (...a) => console.error(`[razred ${new Date().toISOString().slice(11, 19)}]`, ...a);
const pocakaj = (ms) => new Promise((r) => setTimeout(r, ms));
const kvantil = (arr, p) => {
  if (!arr.length) return null;
  const s = [...arr].sort((a, b) => a - b);
  return s[Math.min(s.length - 1, Math.max(0, Math.ceil((p / 100) * s.length) - 1))];
};
const r0 = (x) => (x == null ? null : Math.round(x));
const MB = (b) => (b == null ? null : Math.round((b / 1048576) * 10) / 10);
// Ponovljivo naključje (mulberry32), da sta »prej« in »potem« enaka mešanica.
let seme = SEME >>> 0;
const nakljucno = () => {
  seme = (seme + 0x6d2b79f5) >>> 0;
  let t = seme;
  t = Math.imul(t ^ (t >>> 15), t | 1);
  t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
for (const sig of ["SIGINT", "SIGTERM"])
  process.once(sig, () => {
    fs.rmSync(TMP, { recursive: true, force: true });
    process.exit(130);
  });

const PREDPONE = [BRAND.env, ...(BRAND.legacy || []).map((l) => l.env)].map((p) => `${p}_`);
const OKOLJE = {
  ...Object.fromEntries(Object.entries(process.env).filter(([k]) => !PREDPONE.some((p) => k.startsWith(p)) && !/^(ANTHROPIC|STRIPE|RESEND)_|^NODE_ENV$|^MERI_/.test(k))),
  MALLOC_ARENA_MAX: "2",
  MALLOC_TRIM_THRESHOLD_: "131072",
  MALLOC_MMAP_THRESHOLD_: "131072",
  [`${BRAND.env}_MOCK`]: "1",
  [`${BRAND.env}_MOCK_DELAY_MS`]: "0",
  [`${BRAND.env}_SKRCI`]: "1",
  [`${BRAND.env}_ACCOUNTS`]: "1",
  [`${BRAND.env}_NEWS`]: "0",
  [`${BRAND.env}_PASSWORD`]: "",
  [`${BRAND.env}_DATA_KEY`]: KLJUC,
  [`${BRAND.env}_BACKUPS`]: "0",
  [`${BRAND.env}_CAS`]: "0",
  [`${BRAND.env}_PDF`]: "0",
  ANTHROPIC_API_KEY: "",
  STRIPE_SECRET_KEY: "",
  RESEND_API_KEY: "",
};

// Predhodni modul v strežniku (samo za meritev): zamik zanke dogodkov in pomnilnik, poroča prek IPC.
const PREDLOG = path.join(TMP, "predlog.mjs");
fs.writeFileSync(
  PREDLOG,
  `import { monitorEventLoopDelay } from "node:perf_hooks";
const eld = monitorEventLoopDelay({ resolution: 10 });
eld.enable();
let maxRss = 0;
setInterval(() => { maxRss = Math.max(maxRss, process.memoryUsage.rss()); }, 500).unref();
const ms = (ns) => Math.max(0, Math.round((ns / 1e6 - 10) * 10) / 10);
process.on("message", (m) => {
  if (!m?.meritev) return;
  if (m.meritev === "ponastavi") { eld.reset(); maxRss = 0; process.send({ id: m.id }); return; }
  const cpu = process.cpuUsage();
  process.send({ id: m.id, eld: { p50: ms(eld.percentile(50)), p99: ms(eld.percentile(99)), max: ms(eld.max) }, maxRss, mem: process.memoryUsage(), cpuMs: (cpu.user + cpu.system) / 1000 });
});
process.channel?.unref?.();
`,
);

const prostVrata = () =>
  new Promise((res) => {
    const s = net.createServer().listen(0, () => {
      const p = s.address().port;
      s.close(() => res(p));
    });
  });
const KOPICA_MB = /--max-old-space-size=(?:\$\{\w+:-)?(\d+)/.exec(JSON.parse(fs.readFileSync(path.join(ROOT, "package.json"), "utf8")).scripts?.start || "")?.[1];

async function zazeniStreznik(dbFile, { cgroup = null, okolje = {}, profil = null } = {}) {
  const port = await prostVrata();
  const nodeArgs = [
    "--disable-warning=ExperimentalWarning",
    ...(KOPICA_MB ? [`--max-old-space-size=${KOPICA_MB}`] : []),
    ...(profil ? ["--cpu-prof", "--cpu-prof-dir", profil] : []),
    "--import",
    pathToFileURL(PREDLOG).href,
    "server/index.js",
  ];
  const [cmd, argv] = TASKSET ? ["taskset", ["-c", "0", process.execPath, ...nodeArgs]] : [process.execPath, nodeArgs];
  const env = { ...OKOLJE, PORT: String(port), [`${BRAND.env}_DB`]: dbFile, ...okolje };
  // Brez lupine: proces gre v skupino cgroup takoj po zagonu (taskset ga zamenja z node pod istim PID; cgroup.procs
  // premakne vse niti). Meja velja od prvih milisekund zagona, dolgo pred obremenitvijo.
  const srv = spawn(cmd, argv, { cwd: ROOT, env, stdio: ["ignore", "pipe", "pipe", "ipc"] });
  if (cgroup)
    try {
      for (const f of cgroup.procs) fs.writeFileSync(f, String(srv.pid));
    } catch (e) {
      srv.kill("SIGKILL");
      throw new Error(`strežnika ni bilo mogoče dati v skupino cgroup: ${e.message}`);
    }
  const izpis = [];
  srv.stdout.on("data", (d) => izpis.push(String(d)));
  srv.stderr.on("data", (d) => izpis.push(String(d)));
  let konec = null;
  srv.on("exit", (c, s) => (konec = c ?? s));
  const base = `http://127.0.0.1:${port}`;
  const t0 = performance.now();
  for (;;) {
    if (konec !== null || performance.now() - t0 > 120_000) throw new Error(`strežnik se ni zagnal:\n${izpis.join("").slice(-2000)}`);
    const ok = await new Promise((r) => {
      const q = http.get(base + "/healthz", (s) => (s.resume(), r(s.statusCode === 200)));
      q.on("error", () => r(false));
    });
    if (ok) break;
    await pocakaj(50);
  }
  let n = 0;
  const cakajo = new Map();
  srv.on("message", (m) => cakajo.get(m?.id)?.(m));
  const ukaz = (m) =>
    Promise.race([
      new Promise((r) => {
        const id = ++n;
        cakajo.set(id, r);
        srv.send({ ...m, id });
      }),
      pocakaj(10_000).then(() => null),
    ]);
  const ustavi = async () => {
    if (konec !== null) return;
    srv.kill("SIGTERM");
    for (let i = 0; i < 150 && konec === null; i++) await pocakaj(100);
    if (konec === null) srv.kill("SIGKILL");
  };
  return { base, pid: srv.pid, izpis, ukaz, ustavi, ziv: () => konec === null, konec: () => konec };
}

// cgroup v1 kot Render starter; brez korena (ali brez cgroup v1) vrne napako in meritev teče samo s taskset.
const CG = "/sys/fs/cgroup";
function ustvariCgroup() {
  const ime = `${BRAND.slug}-razred-${process.pid}`;
  const cg = { ime, mem: path.join(CG, "memory", ime), cpu: path.join(CG, "cpu", ime) };
  try {
    fs.mkdirSync(cg.mem);
    fs.mkdirSync(cg.cpu);
    const meja = String(Math.round(POMNILNIK_MB * 1048576));
    fs.writeFileSync(path.join(cg.mem, "memory.limit_in_bytes"), meja);
    try {
      fs.writeFileSync(path.join(cg.mem, "memory.memsw.limit_in_bytes"), meja);
    } catch {}
    const perioda = Number(fs.readFileSync(path.join(cg.cpu, "cpu.cfs_period_us"), "utf8")) || 100_000;
    fs.writeFileSync(path.join(cg.cpu, "cpu.cfs_quota_us"), String(Math.round(CPU * perioda)));
    cg.procs = [path.join(cg.mem, "cgroup.procs"), path.join(cg.cpu, "cgroup.procs")];
    return cg;
  } catch (e) {
    odstraniCgroup(cg);
    return { napaka: `${e.code || ""} ${e.message}`.trim() };
  }
}
function odstraniCgroup(cg) {
  for (const d of [cg.mem, cg.cpu])
    try {
      if (d && fs.existsSync(d)) fs.rmdirSync(d);
    } catch {}
}
const cgPolja = (f) => {
  try {
    return Object.fromEntries(
      fs
        .readFileSync(f, "utf8")
        .trim()
        .split("\n")
        .map((l) => l.split(/\s+/))
        .map(([k, v]) => [k, Number(v)]),
    );
  } catch {
    return {};
  }
};

// Odjemalec s piškotki (en na učenca).
class Odjemalec {
  constructor(base, ip) {
    this.base = base;
    this.ip = ip;
    this.jar = {};
  }
  glave() {
    return {
      "Content-Type": "application/json",
      "User-Agent": "Mozilla/5.0 (Linux; Android 14) Chrome/131 Mobile",
      "X-Forwarded-For": this.ip,
      ...(this.en ? { "X-Evklid-Jezik": "en" } : {}),
      cookie: Object.entries(this.jar)
        .map(([k, v]) => `${k}=${v}`)
        .join("; "),
    };
  }
  async z(pot, { method = "GET", body, signal, accept = "application/json" } = {}) {
    const res = await fetch(this.base + pot, { method, signal, redirect: "manual", headers: { ...this.glave(), Accept: accept, "Accept-Encoding": "br, gzip" }, body: body === undefined ? undefined : JSON.stringify(body) });
    for (const c of res.headers.getSetCookie()) {
      const [kv] = c.split(";");
      const i = kv.indexOf("=");
      this.jar[kv.slice(0, i)] = kv.slice(i + 1);
    }
    const buf = Buffer.from(await res.arrayBuffer());
    // Pretok SSE (inštruktor): napaka v toku šteje kot neuspeh.
    const napakaToka = res.headers.get("content-type")?.includes("text/event-stream") && buf.includes("event: error");
    return { status: res.status, napakaToka, text: () => buf.toString("utf8"), json: () => JSON.parse(buf.toString("utf8")) };
  }
}

// ---------------------------------------------------------------------------------------------------------------
// Priprava: N računov z naročnino, profil 8. razreda MAT, pogovor za inštruktorja. Strežnik brez omejitev.
async function pripravi(base, dbFile) {
  const db = new DatabaseSync(dbFile);
  db.exec("PRAGMA busy_timeout = 10000");
  const ucenci = [];
  const ena = async (i) => {
    // Računi nastanejo vsak s svojega naslova (meja registracij na omrežje); --ip velja za meritev.
    const u = new Odjemalec(base, `10.${(i >> 8) & 255}.${i & 255}.7`);
    u.email = `razred${i}@meritev.test`;
    let r = await u.z("/api/auth/register", { method: "POST", body: { email: u.email, password: GESLO, accept_privacy: true, birth_date: "1985-04-12" } });
    if (r.status !== 201) throw new Error(`registracija ${r.status}: ${r.text().slice(0, 200)}`);
    const link = r.json().dev_verify_url;
    if (link) await u.z(new URL(link).pathname + new URL(link).search);
    db.prepare("UPDATE parents SET email_verified_at = COALESCE(email_verified_at, datetime('now')), sub_status = 'active', sub_seats = 1 WHERE email = ?").run(u.email);
    r = await u.z("/api/students", { method: "POST", body: { name: `Učenec ${i}`, birth_year: 2012, consent: true } });
    if (r.status !== 201) throw new Error(`profil ${r.status}: ${r.text().slice(0, 200)}`);
    u.sid = r.json().id;
    // Enakomerno med slovenskimi, da se jezika v času prepletata.
    if (Math.floor((i + 1) * ANGLESKO) > Math.floor(i * ANGLESKO)) {
      r = await u.z(`/api/students/${u.sid}`, { method: "PUT", body: { settings: { language: "en" } } });
      if (r.status !== 200) throw new Error(`angleški profil ${r.status}: ${r.text().slice(0, 200)}`);
      u.en = true;
    }
    r = await u.z(`/api/students/${u.sid}/conversations`, { method: "POST", body: {} });
    u.pogovor = r.json().id;
    ucenci[i] = u;
  };
  for (let i = 0; i < N; i += 5) await Promise.all(Array.from({ length: Math.min(5, N - i) }, (_, j) => ena(i + j)));
  // Teme učne poti (8. razred MAT), iz odgovora strežnika.
  const p = await ucenci[0].z(`/api/students/${ucenci[0].sid}/path`);
  const teme = [...new Set(p.text().match(/MAT-OS-8\/[a-z0-9-]+/g) || [])];
  db.close();
  if (!teme.length) throw new Error("učna pot nima tem MAT-OS-8");
  return { ucenci, teme };
}

// ---------------------------------------------------------------------------------------------------------------
// Dejanja učenca (zaporedja zahtev, kot jih pošlje odjemalec).
const zapisi = []; // { vrsta, ms, status, ok, t }
let tZacetek = 0;
async function zahteva(vrsta, u, pot, opts = {}) {
  const t = performance.now();
  let status = 0;
  let ok = false;
  let out = null;
  try {
    out = await u.z(pot, { ...opts, signal: AbortSignal.timeout(60_000) });
    status = out.status;
    ok = (status < 400 || opts.pricakovano === status) && !out.napakaToka;
  } catch (e) {
    status = e.name === "TimeoutError" ? "rok" : "izjema";
  }
  zapisi.push({ vrsta, ms: performance.now() - t, status, ok, t: (t - tZacetek) / 1000 });
  return out;
}
const izberi = (a) => a[Math.floor(nakljucno() * a.length)];
const POMISLI = () => pocakaj(nakljucno() * 2 * PREMOR_MS);

const nalogeEn = { vse: 0, angleske: 0 }; // naloge angleških učencev in koliko jih je res v angleščini
const DEJANJA = {
  // Odprtje aplikacije (prijavljen, service worker ima datoteke). Stran »/« že vsebuje začetne podatke (strežnik jih
  // zbere z notranjimi klici: server/jedro/zacetni-podatki.js), nato odjemalec pošlje še te zahteve (posneto). Paket
  // vaj brez povezave odjemalec hrani en dan (public/offline.js refreshPack), zato ga tu prenese samo prvič.
  async domov(u, teme) {
    await zahteva("odpri aplikacijo: stran z začetnimi podatki", u, "/", { accept: "text/html" });
    await Promise.all([
      zahteva("odpri aplikacijo: API", u, "/api/usage", { pricakovano: 403 }), // samo za skrbnika: 403 kot na Renderju
      zahteva("odpri aplikacijo: API", u, "/api/app-links"),
      zahteva("odpri aplikacijo: API", u, `/api/topic?id=${encodeURIComponent(teme[0])}&lang=sl`),
      zahteva("odpri aplikacijo: API", u, `/api/students/${u.sid}/flashcards?path=MAT-OS-8`),
      u.paket ? null : zahteva("paket vaj brez povezave (enkrat na dan)", u, `/api/students/${u.sid}/offline-pack?path=MAT-OS-8`),
    ]);
    u.paket = true;
  },
  async tema(u, teme) {
    u.tema = izberi(teme);
    await Promise.all([
      zahteva("odpri temo", u, `/api/students/${u.sid}/odprto`, { method: "POST", body: { del: "lekcije" } }),
      zahteva("odpri temo", u, `/api/topic?id=${encodeURIComponent(u.tema)}&lang=sl`),
      zahteva("odpri temo", u, `/api/students/${u.sid}/pretest`, { method: "POST", body: { topic_id: u.tema } }),
    ]);
  },
  // Vaja: naslednja naloga, premislek, odgovor (2 poskusa), načini.
  async vaja(u, teme) {
    u.tema ||= izberi(teme);
    const r = await zahteva("vaja: naslednja naloga", u, `/api/students/${u.sid}/practice/next`, { method: "POST", body: { topic_id: u.tema } });
    const id = r?.status === 200 ? r.json()?.task?.id ?? r.json()?.id : null;
    if (u.en && r?.status === 200) {
      const j = r.json();
      nalogeEn.vse++;
      if ((j.task || j.example)?.textLang === "en" || /^[^čšž]*(?:Calculate|What|How|Find|Write|Simplify|Which|Solve|Determine|Expand|Convert|Factor)/.test((j.task || j.example)?.text || "")) nalogeEn.angleske++;
    }
    if (!id) return;
    for (let k = 0; k < 2; k++) {
      await pocakaj(nakljucno() * PREMOR_MS);
      const a = await zahteva("vaja: odgovor", u, `/api/students/${u.sid}/tasks/${id}/answer`, { method: "POST", body: { answer: String(Math.floor(nakljucno() * 20) - 5) } });
      if (a?.status === 200 && a.json()?.correct) break;
    }
    await zahteva("vaja: načini", u, `/api/students/${u.sid}/modes?path=MAT-OS-8`);
  },
  async instruktor(u) {
    await zahteva("inštruktor (SSE do konca)", u, `/api/conversations/${u.pogovor}/messages`, { method: "POST", body: { text: `Kako izračunam ${Math.floor(nakljucno() * 90) + 10} − (−${Math.floor(nakljucno() * 9) + 1})?` } });
  },
  async skeniraj(u) {
    await zahteva("skeniraj nalogo (scan/read)", u, `/api/students/${u.sid}/scan/read`, { method: "POST", body: { image: SLIKA } });
  },
  async kartice(u) {
    await zahteva("kartice", u, `/api/students/${u.sid}/flashcards?path=MAT-OS-8`);
  },
};
// Delež dejanj pri uri (vsota 100): največ vaj, nato tema in inštruktor.
const MESANICA = [
  ["vaja", 50],
  ["tema", 15],
  ["instruktor", 15],
  ["domov", 10],
  ["skeniraj", 5],
  ["kartice", 5],
];
const izberiDejanje = () => {
  let x = nakljucno() * 100;
  for (const [d, w] of MESANICA) if ((x -= w) < 0) return d;
  return "vaja";
};

async function ucenec(u, teme, konecMs) {
  await pocakaj(nakljucno() * ZACETEK_S * 1000);
  if (PRIJAVA) {
    // Odjava (brez piškotka seje), naprava ostane ista: profil je hkrati odprt samo na eni napravi (server/accounts/devices.js).
    u.jar = Object.fromEntries(Object.entries(u.jar).filter(([k]) => !k.endsWith("_session")));
    await zahteva("prijava z geslom", u, "/api/auth/login", { method: "POST", body: { email: u.email, password: GESLO } });
  }
  await DEJANJA.domov(u, teme);
  while (performance.now() < konecMs) {
    await POMISLI();
    if (performance.now() >= konecMs) break;
    await DEJANJA[izberiDejanje()](u, teme);
  }
}

// ---------------------------------------------------------------------------------------------------------------
const out = {
  nastavitve: { ucencev: N, trajanjeS: TRAJANJE_S, premorMs: PREMOR_MS, zacetekS: ZACETEK_S, cpu: CPU, pomnilnikMB: POMNILNIK_MB, mockZamikMs: Number(MOCK_ZAMIK), prijava: PRIJAVA, ip: IP, seme: SEME, anglesko: ANGLESKO, taskset: TASKSET },
  koren: ROOT,
  commit: spawnSync("git", ["-C", ROOT, "rev-parse", "--short=8", "HEAD"], { encoding: "utf8" }).stdout.trim(),
};
const dbFile = path.join(TMP, `${BRAND.slug}.db`);
let cg = null;
let s = null;
try {
  const s0 = await zazeniStreznik(dbFile);
  let prip;
  try {
    const t = performance.now();
    prip = await pripravi(s0.base, dbFile);
    log(`${N} učencev pripravljenih v ${Math.round((performance.now() - t) / 1000)} s, ${prip.teme.length} tem`);
  } finally {
    await s0.ustavi();
  }
  cg = ustvariCgroup();
  if (cg.napaka) {
    for (let i = 0; i < 3; i++) log(`!!! BREZ CGROUP (${cg.napaka}): CPU in pomnilnik nista omejena kot na Renderju !!!`);
    out.cgroup = { napaka: cg.napaka };
    cg = null;
  } else out.cgroup = { cpu: CPU, pomnilnikMB: POMNILNIK_MB };
  if (PROFIL) fs.mkdirSync(PROFIL, { recursive: true });
  s = await zazeniStreznik(dbFile, { cgroup: cg, okolje: { [`${BRAND.env}_MOCK_DELAY_MS`]: MOCK_ZAMIK }, profil: PROFIL });
  for (const u of prip.ucenci) {
    u.base = s.base;
    if (IP === "sola") u.ip = "10.20.0.1";
  }
  // Ogrevanje (JIT, predpomnilniki): en učenec po eno dejanje vsake vrste.
  for (const d of Object.keys(DEJANJA)) await DEJANJA[d](prip.ucenci[0], prip.teme).catch(() => {});
  zapisi.length = 0;
  await s.ukaz({ meritev: "ponastavi" });
  const p0 = await s.ukaz({ meritev: "porocilo" });
  const cpu0 = cg ? cgPolja(path.join(cg.cpu, "cpu.stat")) : {};
  const oom0 = cg ? cgPolja(path.join(cg.mem, "memory.oom_control")).oom_kill : null;
  if (cg)
    try {
      fs.writeFileSync(path.join(cg.mem, "memory.max_usage_in_bytes"), "0");
    } catch {}
  log(`${N} učencev, ${TRAJANJE_S} s, premor ~${PREMOR_MS} ms, začetek razpršen čez ${ZACETEK_S} s${PRIJAVA ? ", s prijavo" : ""} …`);
  tZacetek = performance.now();
  const konecMs = tZacetek + TRAJANJE_S * 1000;
  await Promise.all(prip.ucenci.map((u) => ucenec(u, prip.teme, konecMs).catch((e) => log("učenec:", e.message))));
  const trajalo = (performance.now() - tZacetek) / 1000;
  const p1 = await s.ukaz({ meritev: "porocilo" });
  const cpu1 = cg ? cgPolja(path.join(cg.cpu, "cpu.stat")) : {};
  out.preziveo = s.ziv();
  out.trajaloS = Math.round(trajalo * 10) / 10;
  out.zanka = p1?.eld ?? null;
  out.cpuStreznikaPct = p1 && p0 ? Math.round(((p1.cpuMs - p0.cpuMs) / (trajalo * 1000)) * 1000) / 10 : null;
  out.najvecRssMB = MB(p1?.maxRss);
  out.kopicaMB = MB(p1?.mem?.heapUsed);
  if (cg) {
    out.cgNajvecMB = MB(Number(fs.readFileSync(path.join(cg.mem, "memory.max_usage_in_bytes"), "utf8")));
    out.oom = (cgPolja(path.join(cg.mem, "memory.oom_control")).oom_kill ?? 0) - (oom0 ?? 0);
    out.duseniS = Math.round(((cpu1.throttled_time ?? 0) - (cpu0.throttled_time ?? 0)) / 1e8) / 10;
  }
  const vrste = [...new Set(zapisi.map((z) => z.vrsta))];
  out.vrste = vrste.map((v) => {
    const z = zapisi.filter((x) => x.vrsta === v);
    const ms = z.filter((x) => x.ok).map((x) => x.ms);
    const statusi = {};
    for (const x of z) statusi[x.status] = (statusi[x.status] || 0) + 1;
    return { vrsta: v, n: z.length, ok: ms.length, p50: r0(kvantil(ms, 50)), p95: r0(kvantil(ms, 95)), p99: r0(kvantil(ms, 99)), max: r0(kvantil(ms, 100)), statusi };
  });
  const vse = zapisi.filter((x) => x.ok).map((x) => x.ms);
  out.skupaj = { n: zapisi.length, ok: vse.length, napak: zapisi.length - vse.length, naSekundo: Math.round((zapisi.length / trajalo) * 10) / 10, p50: r0(kvantil(vse, 50)), p95: r0(kvantil(vse, 95)), p99: r0(kvantil(vse, 99)) };
} finally {
  if (s) await s.ustavi();
  if (cg) {
    await pocakaj(300);
    odstraniCgroup(cg);
  }
  if (ANGLESKO) out.nalogeEn = nalogeEn;
  if (!s?.ziv?.() && s && s.konec() !== 0 && s.konec() !== null && s.konec() !== "SIGTERM") out.izpisKonec = s.izpis.join("").slice(-1500);
  fs.rmSync(TMP, { recursive: true, force: true });
}

const md = [
  `Meritev »cel razred« ${new Date().toISOString()}, ${out.commit} (${path.relative(TA, ROOT) || "."}), Node ${process.version}, ${os.cpus()[0]?.model} (${JEDRA} jeder).`,
  "",
  `${N} učencev, ${TRAJANJE_S} s, premor med dejanji 0–${(2 * PREMOR_MS) / 1000} s (povprečje ${PREMOR_MS / 1000} s), začetek razpršen čez ${ZACETEK_S} s${PRIJAVA ? ", vsak se prijavi z geslom" : ", že prijavljeni"}, ${IP === "sola" ? "vsi z istega naslova IP (šola)" : "vsak s svojega naslova IP"}. ` +
    (out.cgroup.napaka ? `**Brez cgroup** (${out.cgroup.napaka}).` : `Meja kot Render starter: ${CPU} CPU, ${POMNILNIK_MB} MB.`) +
    (ANGLESKO ? ` Angleški vmesnik: ${Math.floor(N * ANGLESKO)} učencev (naloge v angleščini: ${out.nalogeEn.angleske} od ${out.nalogeEn.vse}).` : "") +
    ` Preizkusni način (0 $), odgovor »modela« ${MOCK_ZAMIK} ms na kos.`,
  "",
  `Skupaj ${out.skupaj.n} zahtev (${out.skupaj.naSekundo}/s), napak ${out.skupaj.napak} (manjše je boljše, cilj 0); vse zahteve p50 ${out.skupaj.p50} ms, p95 ${out.skupaj.p95} ms, p99 ${out.skupaj.p99} ms (manjše je boljše).`,
  `Strežnik: CPU ${out.cpuStreznikaPct} % enega jedra, dušenje ${out.duseniS ?? "–"} s, zanka dogodkov p99 ${out.zanka?.p99} ms / največ ${out.zanka?.max} ms, največ RSS ${out.najvecRssMB} MB, cgroup ${out.cgNajvecMB ?? "–"} MB, OOM ${out.oom ?? "–"}, preživel: ${out.preziveo ? "da" : "NE"}.`,
  "",
  "| Dejanje | n | ok | p50 ms | p95 ms | p99 ms | največ ms | statusi |",
  "|---|---|---|---|---|---|---|---|",
  ...out.vrste.map((v) => `| ${v.vrsta} | ${v.n} | ${v.ok} | ${v.p50} | ${v.p95} | ${v.p99} | ${v.max} | ${Object.entries(v.statusi).map(([k, n]) => `${k}×${n}`).join(", ")} |`),
  "",
].join("\n");
console.log(md);
if (arg("--json")) fs.writeFileSync(arg("--json"), JSON.stringify({ ...out, zapisi: undefined }, null, 2));
if (arg("--md")) fs.writeFileSync(arg("--md"), md);
