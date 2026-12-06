// Most do pravega računalniškega algebrskega sistema (SymPy, server/cas/worker.py).
// En dolgoživ proces Python ob strežniku; zahteve gredo po vrsti (ena vrstica JSON), vsaka ima rok.
// Če Pythona ali SymPy ni (npr. lokalni zagon brez namestitve), vsak klic vrne { ok: null } in aplikacija
// dela naprej s preverjanjem, ki ga je imela že prej (lesson-math, solvecore, AI pregled). Izklop: EVKLID_CAS=0.
import { spawn } from "node:child_process";
import { existsSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";

const HERE = dirname(fileURLToPath(import.meta.url));
const ROOT = join(HERE, "..");
const WORKER = join(HERE, "cas", "worker.py");
// SymPy, nameščen ob gradnji (render.yaml: pip install --target .pylib); sicer sistemski.
const PYLIB = join(ROOT, ".pylib");

export const casOn = () => process.env.EVKLID_CAS !== "0";
const TIMEOUT_MS = () => Number(process.env.EVKLID_CAS_TIMEOUT_MS) || 9000;

let proc = null;
let ready = null; // Promise<boolean>
let lastStart = null; // izid zadnjega zagona (true/false), null = še ni bil zagnan (casStanje)
let failedAt = 0; // po neuspelem zagonu nekaj časa ne poskušamo znova
let seq = 0;
// Zahteve brez odgovora zapored (K-04, /healthz/stanje): proces lahko teče in se vseeno zatika ali sesuje ob vsaki
// zahtevi. Ena sama prepočasna naloga (ogromen izraz) ni izpad, zato šteje šele niz (server/preverjevalniki.js).
const zahteve = { zapored: 0, razlog: "" };
const neuspeh = (razlog) => Object.assign(zahteve, { zapored: zahteve.zapored + 1, razlog });
// Vse zahteve brez odgovora od zagona procesa Node (PV-05): dnevna meritev z --strogo pade, če je SymPy sredi dela
// izpadel (statusi bi tiho padli na lokalno preverjanje in meritev bi bila zelena z napačnimi številkami).
const izpadi = { rok: 0, sesutje: 0, ni_na_voljo: 0 };
const waiting = new Map(); // id → { resolve, timer }
let buf = "";

function start() {
  if (!casOn()) return Promise.resolve(false);
  if (ready) return ready;
  if (failedAt && Date.now() - failedAt < 60_000) return Promise.resolve(false);
  const python = process.env.EVKLID_PYTHON || "python3";
  const pr = new Promise((resolve) => {
    let settled = false;
    // zabelezi = false: proces je namerno ustavil casStop (ali ga je zamenjal nov); to ni neuspel zagon, zato ne
    // blokira novih zagonov za minuto (pregled K-04: ustavljen proces je sicer onemogočil naslednji test izpada).
    const done = (v, zabelezi = true) => {
      if (settled) return;
      settled = true;
      if (!zabelezi) return resolve(v);
      lastStart = v;
      if (!v) failedAt = Date.now();
      resolve(v);
    };
    try {
      const env = { ...process.env, PYTHONDONTWRITEBYTECODE: "1", PYTHONIOENCODING: "utf-8" };
      if (existsSync(PYLIB)) env.PYTHONPATH = PYLIB + (env.PYTHONPATH ? `:${env.PYTHONPATH}` : "");
      buf = ""; // ostanek vrstice ubitega procesa ne sme pokvariti prve vrstice novega
      proc = spawn(python, [WORKER], { env, stdio: ["pipe", "pipe", "pipe"] });
      // Pisanje v ustavljen proces (EPIPE) pride kot dogodek »error«: brez poslušalca bi podrl strežnik.
      proc.stdin.on("error", () => {});
      // Proces ne zadrži strežnika (ali testa) pri izhodu.
      proc.unref();
      for (const s of [proc.stdin, proc.stdout, proc.stderr]) s?.unref?.();
    } catch {
      return done(false);
    }
    const p = proc;
    const boot = setTimeout(() => {
      p.kill("SIGKILL");
      done(false);
    }, 20_000);
    p.on("error", () => {
      clearTimeout(boot);
      done(false);
    });
    p.stderr.on("data", (d) => {
      const s = String(d).trim();
      if (s && !/ModuleNotFoundError|No module named/.test(s)) console.warn(`[evklid] cas: ${s.slice(0, 300)}`);
    });
    p.on("exit", () => {
      clearTimeout(boot);
      done(false, proc === p);
      // Proces, ki ga je že zamenjal nov (ubit ob roku), ne sme pobrisati stanja novega.
      if (proc !== p) return;
      proc = null;
      ready = null;
      for (const [, w] of waiting) {
        clearTimeout(w.timer);
        w.resolve({ ok: null, why: "preverjevalnik se je ustavil" });
      }
      if (waiting.size) neuspeh("sesutje");
      izpadi.sesutje += waiting.size;
      waiting.clear();
    });
    p.stdout.setEncoding("utf8");
    p.stdout.on("data", (chunk) => {
      buf += chunk;
      let i;
      while ((i = buf.indexOf("\n")) >= 0) {
        const line = buf.slice(0, i);
        buf = buf.slice(i + 1);
        let msg;
        try {
          msg = JSON.parse(line);
        } catch {
          continue;
        }
        if (msg.ready) {
          clearTimeout(boot);
          done(true);
          continue;
        }
        const w = waiting.get(msg.id);
        if (w) {
          waiting.delete(msg.id);
          clearTimeout(w.timer);
          zahteve.zapored = 0;
          // how (PV-03): symbolic | numeric | sampled; vrsta (PV-06, ukaz korak): ekvivalenca | posledica | izguba | napaka;
          // samo, kadar ju worker pošlje
          w.resolve({
            ok: msg.ok,
            why: msg.why || "",
            ...(typeof msg.how === "string" ? { how: msg.how } : {}),
            ...(typeof msg.vrsta === "string" ? { vrsta: msg.vrsta } : {}),
          });
        }
      }
    });
  });
  ready = pr;
  pr.then((v) => {
    if (!v && ready === pr) ready = null;
  });
  return pr;
}

/**
 * Ena trditev: op ∈ solve | equal | diff | int | limit | value | ineq | units | korak, args = deli ločeni z »|«.
 * @returns {Promise<{ok: boolean|null, why: string, how?: "symbolic"|"numeric"|"sampled", vrsta?: string}>} ok null =
 *   koda ne zna preveriti (ni napaka); how = najšibkejši način, ki ga je worker uporabil (docs/preverjanje.md, PV-03);
 *   vrsta = vrsta prehoda pri ukazu korak (PV-06).
 */
// Zahteve gredo v proces po vrsti: rok vsake teče šele, ko je poslana (sicer bi čakajoče v vrsti, npr. kartice
// iz zapiskov s Promise.all, potekle in ubile proces sredi dela).
let queue = Promise.resolve();
// opts.rok (ms od epohe, neobvezno): klic, ki pride na vrsto po roku, se ne izvede; med izvajanjem velja krajši od
// rokov (klicatelj s proračunom, npr. sodba v klepetu, tako ne zadrži skupne vrste drugim učencem do 9 s).
export function casCheck(op, args, opts = {}) {
  const r = queue.then(() => (opts.rok && opts.rok - Date.now() < 50 ? { ok: null, why: "proračun časa" } : casCheckNow(op, args, opts)));
  queue = r.catch(() => {});
  return r;
}

async function casCheckNow(op, args, opts = {}) {
  if (!(await start()) || !proc) {
    izpadi.ni_na_voljo++;
    return { ok: null, why: "preverjevalnik ni na voljo" };
  }
  // zagon procesa je lahko porabil proračun klicatelja: zahteve ne pošljemo (sicer bi nov proces takoj ubili)
  if (opts.rok && opts.rok - Date.now() < 50) return { ok: null, why: "proračun časa" };
  const id = ++seq;
  const p = proc;
  // proračun klicatelja, krajši od roka: ob izteku je to odpoved klicatelja, ne izpad preverjevalnika (Straža)
  const proracun = opts.rok ? opts.rok - Date.now() : Infinity;
  const kratek = proracun < TIMEOUT_MS();
  return new Promise((resolve) => {
    const timer = setTimeout(() => {
      waiting.delete(id);
      // Zataknjen proces (npr. ogromen izraz): ubijemo ga, naslednji klic zažene novega.
      p.kill("SIGKILL");
      if (proc === p) {
        proc = null;
        ready = null;
      }
      if (!kratek) {
        neuspeh("rok");
        izpadi.rok++;
      }
      resolve({ ok: null, why: kratek ? "proračun časa" : "prepočasno" });
    }, kratek ? Math.max(50, proracun) : TIMEOUT_MS());
    waiting.set(id, { resolve, timer });
    try {
      p.stdin.write(JSON.stringify({ id, op, args: args.map(String) }) + "\n");
    } catch {
      clearTimeout(timer);
      waiting.delete(id);
      izpadi.ni_na_voljo++;
      resolve({ ok: null, why: "preverjevalnik ni na voljo" });
    }
  });
}

// Ali preverjevalnik dela (za /healthz in teste).
export async function casAvailable() {
  return !!(await start());
}

// Stanje za /healthz/stanje in Stražo (skener P3-3): brez SymPy noben rezultat AI ne more biti »Preverjeno«.
// Ne čaka. Proces teče → deluje: true. Sicer ga zažene v ozadju (po neuspehu največ enkrat na minuto) in vrne izid
// zadnjega zagona: false, če zadnji zagon ni uspel (alarm Straže), null, če še ni bil zagnan ali se je proces ustavil
// po uspešnem zagonu (naslednji klic ve več). Ko popravljen zagon uspe, alarm sam izgine.
// »neuspesnih« = zahteve brez odgovora zapored (rok ali sesutje) z razlogom zadnje; ob uspehu 0 (K-04).
export function casStanje() {
  if (!casOn()) return { vklopljen: false, deluje: null };
  const niz = zahteve.zapored ? { neuspesnih: zahteve.zapored, razlog: zahteve.razlog } : {};
  if (proc && lastStart === true) return { vklopljen: true, deluje: true, ...niz };
  start().catch(() => {});
  return { vklopljen: true, deluje: lastStart === false ? false : null, ...niz };
}

/** Zahteve brez odgovora od zagona procesa Node: { rok, sesutje, ni_na_voljo, skupaj } (PV-05). */
export function casIzpadi() {
  return { ...izpadi, skupaj: izpadi.rok + izpadi.sesutje + izpadi.ni_na_voljo };
}

export function casStop() {
  if (proc) proc.kill();
  proc = null;
  ready = null;
}
