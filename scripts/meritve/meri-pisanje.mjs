// DATA-004 (utrditev strežnika 9,5): pisanje v bazo pod obremenitvijo, z dnevno kopijo med njim.
// SQLite (node:sqlite) je sinhron in v enem procesu, zato »čakanje na pisanje« ni čakanje na zaklep, ampak zamik zanke
// dogodkov: vsako pisanje, ki traja dlje, zadrži vse druge zahteve. Meritev zato poroča:
//   - trajanje enega pisanja (sporočilo učenca + odgovor + dogodek, vsako v svoji transakciji) p50/p95/p99/največ;
//   - zamik zanke dogodkov (perf_hooks.monitorEventLoopDelay) p50/p99/največ, ves čas in med kopijo;
//   - pretok (pisanj na sekundo), CPU procesa (% enega jedra), RSS in kopico (največ), velikost WAL (največ, na koncu);
//   - trajanje dnevne kopije (VACUUM INTO + preverjanje, server/varnost/kopije.js makeBackup) sredi obremenitve.
// Uporabniki so navidezni (U hkratnih zank v istem procesu, vsaka piše in počaka 0–20 ms), baza je začasna, ključ
// šifriranja zavržen: nobenih pravih podatkov. Ista skripta meri »prej« in »potem« z --koren <mapa repozitorija>.
//   node scripts/meritve/meri-pisanje.mjs [--koren .] [--uporabniki 50] [--trajanje 20] [--ponovitve 3] [--json izid.json]
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { monitorEventLoopDelay, performance } from "node:perf_hooks";
import { pathToFileURL } from "node:url";

const arg = (n, d) => (process.argv.indexOf(n) >= 0 ? process.argv[process.argv.indexOf(n) + 1] : d);
const KOREN = path.resolve(arg("--koren", "."));
const U = Number(arg("--uporabniki", 50));
const TRAJANJE = Number(arg("--trajanje", 20)) * 1000;
const PONOVITVE = Number(arg("--ponovitve", 3));
const JSON_IZID = arg("--json", null);

process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
process.env.EVKLID_MOCK = "1";
const { openDb } = await import(pathToFileURL(path.join(KOREN, "server/db.js")));
const { makeBackup } = await import(pathToFileURL(path.join(KOREN, "server/varnost/kopije.js")));

const kvantil = (a, q) => {
  if (!a.length) return null;
  const s = [...a].sort((x, y) => x - y);
  return s[Math.min(s.length - 1, Math.floor(q * s.length))];
};
const ms = (ns) => Math.round((ns / 1e6) * 100) / 100;
const spi = (t) => new Promise((r) => setTimeout(r, t));

async function enKrog() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-pisanje-"));
  const file = path.join(dir, "evklid.db");
  const store = openDb(file);
  const pogovori = [];
  for (let i = 0; i < U; i++) {
    const s = store.createStudent(`Učenec${i}`);
    pogovori.push({ s: s.id, c: store.createConversation(s.id).id });
  }
  const pisanja = [];
  let wal = 0;
  const walDatoteka = `${file}-wal`;
  const vzorec = setInterval(() => {
    try {
      wal = Math.max(wal, fs.statSync(walDatoteka).size);
    } catch {}
  }, 100);
  let rss = 0;
  let kopica = 0;
  const pomnilnik = setInterval(() => {
    const m = process.memoryUsage();
    rss = Math.max(rss, m.rss);
    kopica = Math.max(kopica, m.heapUsed);
  }, 100);
  const zanka = monitorEventLoopDelay({ resolution: 1 });
  const zankaKopija = monitorEventLoopDelay({ resolution: 1 });
  zanka.enable();
  const cpu0 = process.cpuUsage();
  const t0 = performance.now();
  const konec = t0 + TRAJANJE;
  let kopija = null;
  const besedilo = "Reši enačbo 3x + 5 = 20 in pojasni vsak korak. ".repeat(4);
  const ucenec = async ({ s, c }) => {
    while (performance.now() < konec) {
      const a = process.hrtime.bigint();
      store.addMessage(c, "user", [{ type: "text", text: besedilo }], besedilo);
      store.addMessage(c, "assistant", [{ type: "text", text: besedilo }], besedilo);
      store.addEvent({
        student_id: s,
        conversation_id: c,
        subject: "MAT",
        topic: "enacbe",
        error: "none",
        mode: "chat",
      });
      pisanja.push(Number(process.hrtime.bigint() - a));
      await spi(Math.random() * 20);
    }
  };
  const kopijaSredi = (async () => {
    await spi(TRAJANJE / 2);
    zankaKopija.enable();
    const a = performance.now();
    const izidKopije = makeBackup(store.db, file, { now: new Date() });
    // Preskočena kopija (malo prostora, današnja že obstaja) ni meritev: brez časa, z razlogom.
    kopija = izidKopije?.made === false ? { preskocena: izidKopije.reason || "neznano" } : Math.round(performance.now() - a);
    await spi(200);
    zankaKopija.disable();
  })();
  let wall;
  let cpu;
  let walKonec = 0;
  try {
    await Promise.all([...pogovori.map(ucenec), kopijaSredi]);
    wall = performance.now() - t0;
    cpu = process.cpuUsage(cpu0);
    try {
      walKonec = fs.statSync(walDatoteka).size;
    } catch {}
  } finally {
    zanka.disable();
    zankaKopija.disable();
    clearInterval(vzorec);
    clearInterval(pomnilnik);
    try {
      store.db.close();
    } catch {}
    fs.rmSync(dir, { recursive: true, force: true });
  }
  return {
    pisanj: pisanja.length,
    pisanjNaSekundo: Math.round((pisanja.length / wall) * 1000),
    pisanjeMs: {
      p50: ms(kvantil(pisanja, 0.5)),
      p95: ms(kvantil(pisanja, 0.95)),
      p99: ms(kvantil(pisanja, 0.99)),
      najvec: ms(Math.max(...pisanja)),
    },
    zamikZankeMs: {
      p50: ms(zanka.percentile(50)),
      p99: ms(zanka.percentile(99)),
      najvec: ms(zanka.max),
    },
    zamikMedKopijoMs: {
      p99: ms(zankaKopija.percentile(99)),
      najvec: ms(zankaKopija.max),
    },
    kopijaMs: typeof kopija === "number" ? kopija : null,
    kopijaPreskocena: typeof kopija === "number" ? null : (kopija?.preskocena ?? "ni izvedena"),
    cpuOdstotekJedra: Math.round(((cpu.user + cpu.system) / 1000 / wall) * 100),
    rssMbNajvec: Math.round(rss / 1048576),
    kopicaMbNajvec: Math.round(kopica / 1048576),
    walMbNajvec: Math.round((wal / 1048576) * 10) / 10,
    walMbKonec: Math.round((walKonec / 1048576) * 10) / 10,
  };
}

const krogi = [];
for (let i = 0; i < PONOVITVE; i++) krogi.push(await enKrog());
const izid = {
  koren: KOREN,
  node: process.version,
  uporabniki: U,
  trajanjeS: TRAJANJE / 1000,
  ponovitve: PONOVITVE,
  krogi,
};
console.log(JSON.stringify(izid, null, 1));
if (JSON_IZID) fs.writeFileSync(JSON_IZID, JSON.stringify(izid, null, 1));
