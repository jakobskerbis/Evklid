// Dnevne varnostne kopije baze in obnova iz kopije (docs/objava.md → »Varnostna kopija«).
// Kopija: enkrat na dan VACUUM INTO v <mapa baze>/kopije/<ime>-LLLL-MM-DD.db (datum UTC), zadnjih 7;
// ročna (scripts/obnovi-kopijo.js --zdaj) ima še uro, <ime>-LLLL-MM-DD-UUMM.db, zadnje 3 in največ MANUAL_MAX_DAYS dni.
// Obnova: scripts/obnovi-kopijo.js pripravi <mapa baze>/obnovi.db; ob naslednjem zagonu (v 1 uri) jo
// applyPendingRestore() (server/index.js) postavi na mesto baze, staro bazo pa shrani kot <baza>.pred-obnovo-<čas>.
// Pogovori ostanejo v kopiji šifrirani (EVKLID_DATA_KEY), zato je za obnovo potreben isti ključ.
import fs from "node:fs";
import path from "node:path";
import { DatabaseSync } from "node:sqlite";
import { brezIzvirnikov } from "../priprava/shramba.js";

export const KEEP_DAYS = 7;
export const KEEP_MANUAL = 3;
// Ročna kopija (tudi prenesena iz R2) se pobriše po 22 dneh, četudi je med zadnjimi tremi: zasebnost.html §5 obljublja
// izbris iz varnostnih kopij najpozneje v 30 dneh. Posnetek diska pri Renderju (z mapo kopije) ostane še 7 dni, čiščenje
// pa teče enkrat na dan (dnevna kopija in dnevno čiščenje po rokih hrambe): 22 + 7 + 1 = 30.
export const MANUAL_MAX_DAYS = 22;
export const RESTORE_TTL_MS = 60 * 60 * 1000; // pripravljena obnova velja 1 uro, nato se ne uporabi več
const SAVED_DAYS = 14; // .pred-obnovo-* (za razveljavitev obnove) se pobrišejo po 14 dneh (+ 7 dni posnetka diska)
const HOUR = 60 * 60 * 1000;
const MB = 1024 * 1024;

export const backupDir = (dbFile) => path.join(path.dirname(path.resolve(dbFile)), "kopije");
export const restoreFile = (dbFile) => path.join(path.dirname(path.resolve(dbFile)), "obnovi.db");
const stem = (dbFile) => path.basename(dbFile, ".db");
const day = (now) => now.toISOString().slice(0, 10);
const reEsc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/** Kopije od najnovejše naprej: [{ file, date, manual, bytes }]. date: "LLLL-MM-DD" ali "LLLL-MM-DD-UUMM". */
export function listBackups(dbFile) {
  const dir = backupDir(dbFile);
  if (!fs.existsSync(dir)) return [];
  const re = new RegExp(`^${reEsc(stem(dbFile))}-(\\d{4}-\\d{2}-\\d{2}(-\\d{4})?)\\.db$`);
  return fs
    .readdirSync(dir)
    .map((name) => ({ name, m: name.match(re) }))
    .filter((x) => x.m)
    .map(({ name, m }) => ({ file: path.join(dir, name), date: m[1], manual: !!m[2], bytes: fs.statSync(path.join(dir, name)).size }))
    .sort((a, b) => b.date.localeCompare(a.date));
}

/** Preveri, ali je datoteka cela baza SQLite. Vrne "ok" ali opis napake. */
export function checkFile(file) {
  let db;
  try {
    db = new DatabaseSync(file, { readOnly: true });
    const rows = db.prepare("PRAGMA integrity_check").all();
    const msg = rows.map((r) => Object.values(r)[0]).join("; ");
    return msg === "ok" ? "ok" : msg.slice(0, 300);
  } catch (e) {
    return e.message;
  } finally {
    db?.close();
  }
}

// Fotografije iz nalog pilota ne gredo v kopije (lokalne ne in zato tudi ne v oblak): služijo le izboljšavi branja,
// zato po izbrisu ali roku ne smejo živeti naprej v kopijah (server/pilot/pilot-naloge.js, zasebnost.html).
// Enako izvirniki virov priprave na test (server/priprava/shramba.js, odločitev j 24. 11. 2026): ostanejo samo v živi
// bazi do izbrisa ali roka, v kopije (lokalne in R2) ne gredo. Metapodatki virov ostanejo.
export function withoutPilotPhotos(file) {
  const db = new DatabaseSync(file);
  try {
    const izvirnikov = brezIzvirnikov(db);
    // Števci omejitev poskusov (server/accounts/auth.js) so kratkotrajni (do 24 ur): v kopije ne gredo (REV-SRV-007).
    // secure_delete: izbrisane vrstice se prepišejo z ničlami (brez VACUUM cele kopije ob vsaki dnevni kopiji).
    if (db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'omejitve'").get()) db.exec("PRAGMA secure_delete = ON; DELETE FROM omejitve;");
    if (!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'pilot_photos'").get()) {
      if (izvirnikov) db.exec("VACUUM");
      return 0;
    }
    const n = Number(db.prepare("DELETE FROM pilot_photos").run().changes);
    // Prepis naloge sodi k fotografiji (sprožilec pilot_photo_gone ga počisti tudi sam; tu še za stare kopije brez njega).
    if (db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'pilot_scans'").get()) db.exec("UPDATE pilot_scans SET problems = NULL");
    if (n || izvirnikov) db.exec("VACUUM"); // izbrisani bajti ne ostanejo v prostih straneh kopije
    return n;
  } finally {
    db.close();
  }
}

// Pobriše dnevne kopije nad keepDaily, ročne nad keepManual (najstarejše najprej) in ročne, starejše od
// MANUAL_MAX_DAYS, ter ostanke .tmp.
export function prune(dbFile, keepDaily, keepManual, now = new Date()) {
  const list = listBackups(dbFile);
  const manual = list.filter((x) => x.manual);
  for (const b of [...list.filter((x) => !x.manual).slice(keepDaily), ...manual.slice(keepManual)]) fs.rmSync(b.file, { force: true });
  pocistiStare(dbFile, now);
  const dir = backupDir(dbFile);
  // Ostanki prekinjenih kopij (starejši od 1 ure; mlajšega morda prav zdaj piše druga kopija).
  if (fs.existsSync(dir))
    for (const n of fs.readdirSync(dir))
      if (n.endsWith(".db.tmp") && Date.now() - fs.statSync(path.join(dir, n)).mtimeMs > HOUR) fs.rmSync(path.join(dir, n), { force: true });
}

// Čas umika iz imena ostanka obnove (pred-obnovo-<ISO>, -sirota-…-<ms>, .ostanek-<ms>), 0 brez njega. Rok hrambe teče od
// poznejšega od obeh (čas v imenu, mtime): če osvežitev mtime ni uspela (osvezi), preimenovanje ohrani star mtime in
// shranjena baza bi bila pobrisana že ob isti obnovi (REV-SRV-008, pregled 2).
function casIzImena(x) {
  const iso = x.match(/\.pred-obnovo-(\d{4}-\d\d-\d\dT\d\d)-(\d\d)-(\d\d)-(\d+)Z/);
  const t = iso ? Date.parse(`${iso[1]}:${iso[2]}:${iso[3]}.${iso[4]}Z`) : 0;
  const ms = Number(x.match(/(?:-sirota-(?:wal|shm)|\.ostanek)-(\d{12,})$/)?.[1] || 0);
  return Math.max(Number.isFinite(t) ? t : 0, ms);
}

/**
 * Rok hrambe kopij ne glede na EVKLID_BACKUPS (kliče se ob kopiji, ob zagonu in v dnevnem čiščenju, server/varnost/zasebnost.js):
 * ročne kopije starejše od MANUAL_MAX_DAYS (po datumu v imenu), shranjene baze pred obnovo ter potekle in pokvarjene
 * obnove ter umaknjene -wal/-shm (.ostanek-*) starejše od SAVED_DAYS ter zapise seznama izbrisov, starejše od IZBRISI_DNI. Vrne število pobrisanih datotek.
 */
export function pocistiStare(dbFile, now = new Date()) {
  if (!dbFile || dbFile === ":memory:") return 0;
  let n = 0;
  // REV-SRV-008: dokler obnova ni dokončana (dnevnik) ali baze ni, je shranjena baza lahko edina obnovljiva kopija:
  // takrat čiščenje shranjenih baz in ostankov obnove izpusti (ne glede na njihovo starost).
  const obnovaOdprta = fs.existsSync(dnevnikObnove(dbFile)) || !fs.existsSync(dbFile);
  const meja = day(new Date(now.getTime() - MANUAL_MAX_DAYS * 864e5));
  for (const b of listBackups(dbFile))
    if (b.manual && b.date.slice(0, 10) <= meja) {
      fs.rmSync(b.file, { force: true });
      n++;
    }
  const dir = path.dirname(path.resolve(dbFile));
  const ime = path.basename(dbFile);
  const leftover = (x) =>
    x.startsWith(`${ime}.pred-obnovo-`) || /^obnovi\.db\.(potekla|pokvarjena)$/.test(x) || new RegExp(`^${reEsc(ime)}-(wal|shm)\\.ostanek-\\d+$`).test(x);
  // -wal in -shm shranjene baze gresta skupaj z njo (po roku baze), nikoli prej ali pozneje: sama -wal brez baze bi bila
  // videti kot prekinjena obnova (popraviStaroPrekinitev). Brez baze ju pobriše njun lastni rok.
  const delBaze = (x) => /-(wal|shm)$/.test(x) && fs.existsSync(path.join(dir, x.slice(0, -4)));
  if (fs.existsSync(dir))
    for (const x of fs.readdirSync(dir))
      if (!obnovaOdprta && leftover(x) && fs.existsSync(path.join(dir, x)) && !delBaze(x) && now - Math.max(fs.statSync(path.join(dir, x)).mtimeMs, casIzImena(x)) > SAVED_DAYS * 24 * HOUR) {
        for (const ext of ["-wal", "-shm", ""]) fs.rmSync(path.join(dir, x + ext), { force: true }); // -wal pred bazo: nikoli sama -wal
        n++;
      }
  // Seznam izbrisov: zapisi, starejši od IZBRISI_DNI, se pobrišejo tudi brez novih izbrisov in brez R2. Pokvarjene
  // datoteke ne prepišemo (napako javi ponovitevIzbrisov ob zagonu).
  try {
    if (fs.existsSync(izbrisiFile(dbFile))) dodajIzbrise(dbFile, [], now);
  } catch {
    // ostane do naslednjega čiščenja
  }
  return n;
}

/**
 * Naredi današnjo kopijo, če je še ni (manual: ročna kopija z uro, nikoli ne prepiše obstoječe).
 * Ko zmanjkuje prostora, najprej pobriše najstarejše kopije (najnovejša ostane). Vrne { made, file, bytes } ali { made: false, reason }.
 */
export function makeBackup(db, dbFile, { now = new Date(), keep = KEEP_DAYS, manual = false } = {}) {
  const dir = backupDir(dbFile);
  fs.mkdirSync(dir, { recursive: true });
  const name = manual ? `${day(now)}-${now.toISOString().slice(11, 16).replace(":", "")}` : day(now);
  const file = path.join(dir, `${stem(dbFile)}-${name}.db`);
  if (fs.existsSync(file)) return { made: false, reason: manual ? "kopija s to uro že obstaja" : "danes že narejena", file };
  prune(dbFile, manual ? keep : keep - 1, manual ? KEEP_MANUAL - 1 : KEEP_MANUAL, now);
  // Disk (Render: 1 GB) ne sme biti poln: kopija potrebuje vsaj dvakratno velikost baze prostora.
  const size = fs.existsSync(dbFile) ? fs.statSync(dbFile).size : 0;
  const need = size * 2 + 20 * MB;
  let free = freeBytes(dir);
  // Stare kopije brišemo le, če to res sprosti dovolj prostora (sicer ostane vsa zgodovina).
  const older = listBackups(dbFile).slice(1).reverse();
  if (free != null && free < need && free + older.reduce((a, b) => a + b.bytes, 0) >= need)
    for (const old of older) {
      if (free >= need) break;
      fs.rmSync(old.file, { force: true });
      free = freeBytes(dir) ?? free + old.bytes;
    }
  if (free != null && free < need) return { made: false, reason: `premalo prostora na disku (${mb(free)} MB prostih)` };
  const tmp = `${file}.tmp`;
  try {
    db.exec(`VACUUM INTO '${tmp.replace(/'/g, "''")}'`); // dosledna slika tudi med pisanjem (WAL)
    withoutPilotPhotos(tmp);
    const ok = checkFile(tmp);
    if (ok !== "ok") return { made: false, reason: `kopija ni cela: ${ok}` };
    fsyncDatoteko(tmp); // na disku, preden velja za najnovejšo (sicer bi lahko izrinila dobre starejše kopije)
    fs.renameSync(tmp, file);
    fsyncMapo(dir);
  } finally {
    fs.rmSync(tmp, { force: true });
  }
  return { made: true, file, bytes: fs.statSync(file).size };
}

function freeBytes(dir) {
  try {
    const s = fs.statfsSync(dir);
    return s.bavail * s.bsize;
  } catch {
    return null;
  }
}
const mb = (b) => Math.round((b / MB) * 10) / 10;

/**
 * Dnevne kopije: prva 2 min po zagonu (strežnik se najprej zažene), nato vsako uro preveri, ali je nov dan (UTC).
 * Vrne { status, run }; status() je za javni /healthz/stanje (brez poti in podrobnosti napake).
 */
export function startBackups(db, dbFile, { scheduler = true, log = console, now = () => new Date() } = {}) {
  const off = !dbFile || dbFile === ":memory:" || process.env.EVKLID_BACKUPS === "0";
  let failed = false;
  const run = () => {
    if (db.isOpen === false) return;
    try {
      const r = makeBackup(db, dbFile, { now: now() });
      if (r.made) log.info?.(`[evklid] varnostna kopija: ${path.basename(r.file)} (${mb(r.bytes)} MB)`);
      else if (r.reason !== "danes že narejena") log.error?.(`[evklid] varnostna kopija ni narejena: ${r.reason}`);
      failed = !r.made && r.reason !== "danes že narejena";
    } catch (e) {
      failed = true;
      log.error?.(`[evklid] varnostna kopija: ${e.message}`);
    }
  };
  if (!off && scheduler) {
    setTimeout(run, 2 * 60 * 1000).unref?.();
    setInterval(run, HOUR).unref?.();
  }
  const status = () => {
    if (off) return null;
    const list = listBackups(dbFile);
    return { zadnja: list[0]?.date ?? null, kopij: list.length, napaka: failed, obnovaCaka: fs.existsSync(restoreFile(dbFile)) };
  };
  return { status, run };
}

// --- obnova ob zagonu (DATA-001): dnevnik korakov, da se prekinjena obnova varno nadaljuje ---
// Obnova zamenja tri datoteke (baza, -wal, -shm) z eno (obnovi.db). Preimenovanje posamezne datoteke je atomarno, zaporedje
// ni. Zato pred prvim premikom zapišemo dnevnik <baza>.obnova.json (tmp + fsync + rename + fsync mape) s fazo in imenom
// shranjene baze. Če se proces ustavi med koraki (SIGKILL, izpad), naslednji zagon prebere dnevnik in obnovo dokonča, ne
// glede na rok obnovi.db (sicer bi potekla obnova pustila bazo brez -wal ali brez baze in strežnik bi ustvaril prazno).
// Faze: »shranjujem« (stara baza z -wal in -shm gre v .pred-obnovo-*) → »postavljam« (obnovi.db na mesto baze) →
// »koncano« (shranjena baza brez fotografij pilota, dnevnik se pobriše). Noben korak ne prepiše ali pobriše obstoječe baze.
const DELI = ["", "-wal", "-shm"];
export const dnevnikObnove = (dbFile) => `${path.resolve(dbFile)}.obnova.json`;

// fsync mape: preimenovanje je trajno šele, ko je zapisan vnos mape (REV-SRV-005). Nepodprto (Windows ne odpre mape,
// nekateri datotečni sistemi vrnejo EINVAL) preskočimo; prava napaka vhoda-izhoda (EIO, ENOSPC, EROFS …) pa ustavi obnovo,
// ker bi bil dnevnik sicer videti trajen, pa ni.
const NEPODPRTO = new Set(["EINVAL", "ENOTSUP", "EOPNOTSUPP", "EISDIR", ...(process.platform === "win32" ? ["EPERM", "EACCES"] : [])]);
export const fsyncNiPodprt = (err) => NEPODPRTO.has(err?.code);
function fsyncMapo(dir) {
  let fd;
  try {
    fd = fs.openSync(dir, "r");
    fs.fsyncSync(fd);
  } catch (err) {
    if (!fsyncNiPodprt(err)) throw Object.assign(new Error(`obnova: zapis mape ${path.basename(dir)} na disk ni uspel (${err.code || err.message})`), { cause: err, code: err.code });
  } finally {
    if (fd != null) fs.closeSync(fd);
  }
}

// Trajen zapis (dnevnik obnove, seznam izbrisov): vsebina v .tmp → fsync datoteke → rename → fsync mape. Šele nato
// sme slediti premik baze. Ob napaki (poln disk, dovoljenja) ne ostane delni .tmp; veljavna prejšnja datoteka ostane cela.
function zapisiTrajno(f, besedilo) {
  const tmp = `${f}.tmp`;
  try {
    const fd = fs.openSync(tmp, "w");
    try {
      const buf = Buffer.from(besedilo);
      let n = 0;
      while (n < buf.length) n += fs.writeSync(fd, buf, n, buf.length - n);
      fs.fsyncSync(fd);
    } finally {
      fs.closeSync(fd);
    }
    fs.renameSync(tmp, f);
  } catch (err) {
    fs.rmSync(tmp, { force: true });
    throw err;
  }
  fsyncMapo(path.dirname(f));
}

// fsync obstoječe datoteke (kopija pred preimenovanjem); nepodprto preskoči.
function fsyncDatoteko(file) {
  const fd = fs.openSync(file, "r+");
  try {
    fs.fsyncSync(fd);
  } catch (err) {
    if (!fsyncNiPodprt(err)) throw err;
  } finally {
    fs.closeSync(fd);
  }
}

// Čas spremembe na »zdaj« (rok hrambe teče od umika ali obnove). Ni nujen za varnost podatkov: brez dovoljenja (datoteka
// drugega lastnika) le zapis v dnevnik, zagon se ne ustavi.
function osvezi(file, log = console) {
  try {
    const t = new Date();
    fs.utimesSync(file, t, t);
  } catch (err) {
    log.warn?.(`[evklid] čas datoteke ${path.basename(file)} ni osvežen (${err.code || err.message}); rok hrambe teče od zadnjega pisanja`);
  }
}

function pisiDnevnik(dbFile, zapis) {
  zapisiTrajno(dnevnikObnove(dbFile), JSON.stringify(zapis));
}

function beriDnevnik(dbFile) {
  const f = dnevnikObnove(dbFile);
  if (!fs.existsSync(f)) return null;
  const z = JSON.parse(fs.readFileSync(f, "utf8")); // pokvarjen dnevnik ustavi zagon: ugibanje bi lahko izgubilo podatke
  if (!z || typeof z.saved !== "string" || !["shranjujem", "postavljam", "vracam", "koncano"].includes(z.faza)) throw new Error(`${path.basename(f)} ni veljaven dnevnik obnove`);
  if (path.dirname(path.resolve(z.saved)) !== path.dirname(path.resolve(dbFile))) throw new Error(`${path.basename(f)}: shranjena baza ni v mapi baze`);
  return z;
}

// Premakne datoteko le, če cilj še ne obstaja (nikoli ne prepiše podatkov).
function premakni(from, to) {
  if (!fs.existsSync(from)) return false;
  if (fs.existsSync(to)) throw new Error(`obnova: ${path.basename(to)} že obstaja, ${path.basename(from)} ostane na mestu`);
  fs.renameSync(from, to);
  return true;
}

// Ostanek -wal ali -shm na mestu baze, preden pride nova baza: nova baza s tujo WAL bi bila pokvarjena. Ne pobrišemo ga,
// ampak umaknemo z imenom, ki ga pocistiStare po roku pobriše (.pred-obnovo-…-sirota-wal).
function umakniSirote(dbFile, saved, log) {
  for (const ext of ["-wal", "-shm"])
    if (fs.existsSync(dbFile + ext)) {
      const kam = `${saved}-sirota${ext}-${Date.now()}`;
      fs.renameSync(dbFile + ext, kam);
      osvezi(kam, log); // rok hrambe (pocistiStare) teče od umika, ne od zadnjega pisanja
      log.error?.(`[evklid] obnova: ${path.basename(dbFile + ext)} brez baze umaknjena v ${path.basename(kam)}`);
    }
}

// Stara različica (brez dnevnika) je najprej premaknila -wal in -shm, nato bazo. Prekinitev vmes je pustila bazo na mestu,
// njeno -wal (s potrjenimi zapisi) pa ob najnovejši .pred-obnovo-* brez baze. Vrnemo ju k bazi, ki ji pripadata.
function popraviStaroPrekinitev(dbFile, log) {
  const dir = path.dirname(path.resolve(dbFile));
  const re = new RegExp(`^${reEsc(path.basename(dbFile))}\\.pred-obnovo-[\\dT-]+Z-wal$`);
  const sirote = fs.existsSync(dir) ? fs.readdirSync(dir).filter((n) => re.test(n)).sort() : [];
  const zadnja = sirote.at(-1) && path.join(dir, sirote.at(-1).slice(0, -4));
  if (!zadnja || fs.existsSync(zadnja) || !fs.existsSync(dbFile) || fs.existsSync(`${dbFile}-wal`)) return;
  // Samo, če ta obnova res ni dokončana: obnovi.db je še tu in je bila pripravljena pred začetkom obnove (čas v imenu).
  // Sicer je -wal tuja (baza je od takrat že tekla ali je bila shranjena baza pobrisana pred svojo -wal) in bi bazo prepisala.
  const src = restoreFile(dbFile);
  const cas = Date.parse(sirote.at(-1).slice(`${path.basename(dbFile)}.pred-obnovo-`.length, -4).replace(/T(\d\d)-(\d\d)-(\d\d)-(\d+)Z$/, "T$1:$2:$3.$4Z"));
  if (!fs.existsSync(src) || !(fs.statSync(src).mtimeMs <= cas)) return;
  for (const ext of ["-wal", "-shm"]) if (fs.existsSync(zadnja + ext) && !fs.existsSync(dbFile + ext)) fs.renameSync(zadnja + ext, dbFile + ext);
  fsyncMapo(dir);
  log.error?.(`[evklid] prekinjena obnova stare različice: ${path.basename(zadnja)}-wal vrnjena k bazi`);
}

// Korak obnove; testi z njim simulirajo prekinitev procesa na vsaki stopnji (test/varnost/obnova-prekinitev.test.js).
const KORAKI = new Set(["dnevnik", "shranjeno-", "shranjeno-wal", "shranjeno-shm", "faza-postavljam", "sirote", "postavljeno", "faza-vracam", "vrnjeno-", "vrnjeno-wal", "vrnjeno-shm", "faza-koncano", "brez-fotografij"]);

// Nedosleden dnevnik (npr. »koncano« ali »vracam«, baze pa ni nikjer): dnevnik OSTANE, da vsak naslednji zagon spet
// ustavi, namesto da ustvari prazno bazo (REV-SRV-008).
function brezBazeUstavi(dbFile, z) {
  if (!fs.existsSync(dbFile))
    throw new Error(`[evklid] obnova (faza ${z.faza}) je končala brez baze ${path.basename(dbFile)}: strežnik se ne zažene, da ne ustvari prazne baze; dnevnik ${path.basename(dnevnikObnove(dbFile))} ostane. Glej docs/obnova.md »Prekinjena obnova«.`);
}

function izvedi(dbFile, z, src, log, korak) {
  const dir = path.dirname(path.resolve(dbFile));
  if (z.faza === "shranjujem") {
    for (const ext of DELI) if (premakni(dbFile + ext, z.saved + ext)) korak(`shranjeno${ext || "-"}`);
    // Rok hrambe shranjene baze (pocistiStare) teče od obnove, ne od zadnjega pisanja v bazo (preimenovanje ohrani mtime).
    for (const ext of DELI) if (fs.existsSync(z.saved + ext)) osvezi(z.saved + ext, log);
    fsyncMapo(dir);
    z = { ...z, faza: "postavljam" };
    pisiDnevnik(dbFile, z);
    korak("faza-postavljam");
  }
  if (z.faza === "postavljam") {
    if (fs.existsSync(src)) {
      umakniSirote(dbFile, z.saved, log);
      korak("sirote");
      premakni(src, dbFile);
      fsyncMapo(dir);
      korak("postavljeno");
    } else if (!fs.existsSync(dbFile)) {
      // obnovi.db je izginila pred postavitvijo: vrnemo shranjeno bazo, da ne nastane prazna. Lastna faza v dnevniku, da
      // druga prekinitev med vračanjem ne pusti baze brez njene -wal.
      umakniSirote(dbFile, z.saved, log);
      z = { ...z, faza: "vracam" };
      pisiDnevnik(dbFile, z);
      korak("faza-vracam");
    }
    if (z.faza === "postavljam") {
      z = { ...z, faza: "koncano" };
      pisiDnevnik(dbFile, z);
      korak("faza-koncano");
    }
  }
  if (z.faza === "vracam") {
    for (const ext of DELI) if (premakni(z.saved + ext, dbFile + ext)) korak(`vrnjeno${ext || "-"}`);
    fsyncMapo(dir);
    brezBazeUstavi(dbFile, z);
    fs.rmSync(dnevnikObnove(dbFile), { force: true });
    fsyncMapo(dir);
    log.error?.("[evklid] obnova preklicana: obnovi.db je izginila; prejšnja baza je spet na mestu");
    return { restored: false, reason: "kopija izginila" };
  }
  // Shranjena baza (za razveljavitev obnove) brez fotografij pilota: »ne gredo v naše varnostne kopije« (B4 P2-3).
  // Ponovljivo: ob prekinitvi se ponovi.
  if (fs.existsSync(z.saved))
    try {
      withoutPilotPhotos(z.saved);
      korak("brez-fotografij");
    } catch (err) {
      if (err?.prekinitev) throw err;
      log.error?.(`[evklid] fotografij pilota iz shranjene baze ni bilo mogoče odstraniti: ${err.message}`);
    }
  brezBazeUstavi(dbFile, z);
  fs.rmSync(dnevnikObnove(dbFile), { force: true });
  fsyncMapo(dir);
  return { restored: true, saved: fs.existsSync(z.saved) ? z.saved : null };
}

/**
 * Ob zagonu strežnika, pred odprtjem baze: če čaka obnovi.db (scripts/obnovi-kopijo.js) in ni starejša od 1 ure,
 * jo postavi na mesto baze. Trenutna baza (z -wal in -shm) se preimenuje v <baza>.pred-obnovo-<čas>.
 * Starejša ali pokvarjena obnovi.db se ne uporabi (preimenuje se v .potekla oz. .pokvarjena).
 * Prekinjeno obnovo (dnevnik <baza>.obnova.json) najprej dokonča. Vrže napako, kadar bi zagon odprl napačno ali prazno
 * bazo (pokvarjen dnevnik, baze ni, ostala pa je shranjena baza prekinjene obnove brez dnevnika): strežnik se takrat ne
 * zažene, podatki ostanejo nedotaknjeni (navodila v docs/obnova.md »Prekinjena obnova«).
 */
export function applyPendingRestore(dbFile, { log = console, now = new Date(), _korak } = {}) {
  if (!dbFile || dbFile === ":memory:") return null;
  const korak = (ime) => {
    if (!KORAKI.has(ime)) throw new Error(`neznan korak obnove ${ime}`);
    _korak?.(ime);
  };
  const src = restoreFile(dbFile);
  const z = beriDnevnik(dbFile);
  if (z) {
    log.error?.(`[evklid] prekinjena obnova (faza ${z.faza}) se nadaljuje`);
    const r = izvedi(dbFile, z, src, log, korak);
    if (r.restored) log.info?.(`[evklid] prekinjena obnova dokončana; prejšnja baza je v ${path.basename(z.saved)}`);
    return { ...r, nadaljevana: true };
  }
  popraviStaroPrekinitev(dbFile, log);
  // Baze ni, shranjena baza prejšnje obnove pa je: obnova stare različice (brez dnevnika) je bila prekinjena med
  // premikom stare baze in postavitvijo nove. Prazne baze ne ustvarimo; veljavna obnovi.db jo lahko še dokonča.
  const brezBaze = !fs.existsSync(dbFile) && savedBeforeRestore(dbFile).length > 0;
  const ustavi = () => {
    throw new Error(
      `[evklid] baze ${path.basename(dbFile)} ni, ostala pa je ${path.basename(savedBeforeRestore(dbFile)[0])} (prekinjena obnova?): strežnik se ne zažene, da ne ustvari prazne baze. Preimenuj jo (z -wal in -shm) nazaj v ${path.basename(dbFile)}: docs/obnova.md »Prekinjena obnova«.`,
    );
  };
  // -wal s potrjenimi zapisi (več kot glava, 32 B) brez baze: nova prazna baza bi jo prepisala. Zagon se ustavi, razen
  // kadar jo zamenja veljavna obnovi.db (faza »shranjujem« jo shrani ob shranjeni bazi kot <saved>-wal, ne pobriše je).
  // Prazna -wal ali sama -shm (brez podatkov) se umakneta na stran (.ostanek-*, pocistiStare po SAVED_DAYS).
  const brezBazeWal = !fs.existsSync(dbFile) && fs.existsSync(`${dbFile}-wal`) && fs.statSync(`${dbFile}-wal`).size > 32;
  if (!fs.existsSync(dbFile) && !brezBazeWal)
    for (const ext of ["-wal", "-shm"])
      if (fs.existsSync(dbFile + ext)) {
        const kam = `${dbFile}${ext}.ostanek-${Date.now()}`;
        fs.renameSync(dbFile + ext, kam);
        log.error?.(`[evklid] ${path.basename(dbFile + ext)} brez baze in brez podatkov umaknjena v ${path.basename(kam)}`);
      }
  const ustaviSirota = () => {
    throw new Error(`[evklid] ${path.basename(dbFile)}-wal s potrjenimi zapisi je ostala brez baze: strežnik se ne zažene, da je ne prepiše. Glej docs/obnova.md »Prekinjena obnova«.`);
  };
  if (!fs.existsSync(src)) {
    if (brezBazeWal) ustaviSirota();
    if (brezBaze) ustavi();
    pocistiStare(dbFile, now); // šele ko je stanje nedvoumno (REV-SRV-008)
    return null;
  }
  if (now - fs.statSync(src).mtimeMs > RESTORE_TTL_MS) {
    if (brezBazeWal) ustaviSirota();
    if (brezBaze) ustavi();
    fs.renameSync(src, `${src}.potekla`);
    log.error?.("[evklid] obnova ni uporabljena: pripravljena je bila pred več kot 1 uro (obnovi.db.potekla)");
    pocistiStare(dbFile, now);
    return { restored: false, reason: "potekla" };
  }
  const ok = checkFile(src);
  if (ok !== "ok") {
    if (brezBazeWal) ustaviSirota();
    if (brezBaze) ustavi();
    fs.renameSync(src, `${src}.pokvarjena`);
    log.error?.(`[evklid] obnova preklicana, kopija ni cela (${ok}); premaknjena v obnovi.db.pokvarjena`);
    pocistiStare(dbFile, now);
    return { restored: false, reason: ok };
  }
  // obnovi.db je ena datoteka (VACUUM INTO); če ima vseeno -wal, ga najprej zapišemo vanjo, da gre na mesto cela.
  if (fs.existsSync(`${src}-wal`)) {
    const d = new DatabaseSync(src);
    try {
      d.exec("PRAGMA wal_checkpoint(TRUNCATE)");
    } finally {
      d.close();
    }
  }
  const saved = `${dbFile}.pred-obnovo-${now.toISOString().replace(/[:.]/g, "-")}`;
  const zapis = { v: 1, faza: "shranjujem", saved: path.resolve(saved), at: now.toISOString() };
  pisiDnevnik(dbFile, zapis);
  korak("dnevnik");
  const r = izvedi(dbFile, zapis, src, log, korak);
  if (r.restored) log.info?.(`[evklid] baza obnovljena iz kopije; prejšnja je v ${path.basename(saved)}`);
  pocistiStare(dbFile, now);
  return r.restored ? { restored: true, saved } : r;
}

// --- seznam izbrisov (docs/izbris-izvoz.md »Varnostne kopije«) ---
// Obnova baze iz kopije ne sme vrniti izbrisanih računov in profilov. Zato vsak izbris zapiše vrstico v
// <mapa baze>/<ime>-izbrisi.json, ZUNAJ datoteke baze, ki je obnova ne zamenja (server/accounts/izbris.js). Ob vsakem
// zagonu se izbrisi ponovijo za vrstice, ki so spet v bazi. Vsebina brez osebnih podatkov: notranji id-ji, čas nastanka
// vrstice (created_at, da nov račun s ponovno uporabljenim id-jem ostane) in čas izbrisa.
// Zapis: [{ at: ISO, r: [id računa, created_at] | null, s: [[id profila, created_at], …] }].
// Hrani se IZBRISI_DNI: najdlje živi kopija 30 dni (R2; ročna 22 + 7 dni posnetka diska + 1), +15 dni rezerve.
export const IZBRISI_DNI = 45;
export const izbrisiFile = (dbFile) => path.join(path.dirname(path.resolve(dbFile)), `${stem(dbFile)}-izbrisi.json`);

const veljaven = (z) =>
  z && typeof z.at === "string" && (z.r == null || (Array.isArray(z.r) && z.r.length === 2)) && (z.s == null || (Array.isArray(z.s) && z.s.every((x) => Array.isArray(x) && x.length === 2)));

/** Seznam izbrisov (prazen, če ga ni). Pokvarjena datoteka vrže napako: tihi prazen seznam bi izbrise izgubil. */
export function beriIzbrise(dbFile) {
  if (!dbFile || dbFile === ":memory:") return [];
  const f = izbrisiFile(dbFile);
  if (!fs.existsSync(f)) return [];
  const v = JSON.parse(fs.readFileSync(f, "utf8"));
  if (!Array.isArray(v)) throw new Error(`${path.basename(f)} ni seznam`);
  return v.filter(veljaven);
}

// EVKLID_IZBRISI_PREZRI (številke računov, z vejicami): za namerno obnovo po pomotnem izbrisu (docs/obnova.md). Zapisi
// teh računov, nastali pred zagonom tega procesa, se ne ponovijo in se ob naslednjem zapisu odstranijo s seznama (tudi
// iz R2), da se po odstranitvi nastavitve ne vrnejo. Izbris istega računa po zagonu se zapiše kot običajno.
const ZAGON = new Date().toISOString();
const javljeniPrezrti = new Set();
export function brezPrezrtih(list, { env = process.env, log = console, zagon = ZAGON } = {}) {
  const ids = new Set(
    String(env.EVKLID_IZBRISI_PREZRI || "")
      .split(",")
      .map((x) => x.trim())
      .filter((x) => /^\d+$/.test(x))
      .map(Number),
  );
  if (!ids.size) return list;
  return list.filter((z) => {
    const id = z?.r ? Number(z.r[0]) : null;
    if (id == null || !ids.has(id) || !(z.at < zagon)) return true;
    if (!javljeniPrezrti.has(id)) {
      javljeniPrezrti.add(id);
      log.warn?.(`[evklid] izbris računa ${id} se ne ponovi in se odstrani s seznama izbrisov (EVKLID_IZBRISI_PREZRI)`);
    }
    return false;
  });
}

/**
 * Doda izbrise k seznamu (brez dvojnikov), pobriše starejše od IZBRISI_DNI in zapiše atomarno (tmp + rename).
 * Vrne { list, dodanih }. Uporabi ga zapis ob izbrisu in prenos seznama iz R2 (server/varnost/kopije-oblak.js).
 */
export function dodajIzbrise(dbFile, novi, now = new Date()) {
  const meja = new Date(now.getTime() - IZBRISI_DNI * 864e5).toISOString();
  const kljuc = (z) => JSON.stringify([z.at, z.r ?? null, z.s ?? []]);
  const vse = beriIzbrise(dbFile);
  const list = brezPrezrtih(vse);
  const znani = new Set(list.map(kljuc));
  let dodanih = 0;
  for (const z of brezPrezrtih(novi.filter(veljaven)))
    if (!znani.has(kljuc(z))) {
      znani.add(kljuc(z));
      list.push({ at: z.at, r: z.r ?? null, s: z.s ?? [] });
      dodanih++;
    }
  const ostane = list.filter((z) => z.at >= meja).sort((a, b) => a.at.localeCompare(b.at));
  if (dodanih || ostane.length !== vse.length) {
    const f = izbrisiFile(dbFile);
    fs.mkdirSync(path.dirname(f), { recursive: true }); // ob zagonu po izgubi diska (prenos iz R2) mape baze še ni
    zapisiTrajno(f, JSON.stringify(ostane)); // seznam izbrisov (osebni podatki): po izpadu ne sme biti prazen ali prisekan
  }
  return { list: ostane, dodanih };
}

/** Shranjene baze pred obnovo, najnovejša prva (za razveljavitev obnove). */
export function savedBeforeRestore(dbFile) {
  const dir = path.dirname(path.resolve(dbFile));
  const re = new RegExp(`^${reEsc(path.basename(dbFile))}\\.pred-obnovo-[\\dT-]+Z$`);
  return fs.existsSync(dir)
    ? fs
        .readdirSync(dir)
        .filter((n) => re.test(n))
        .sort()
        .reverse()
        .map((n) => path.join(dir, n))
    : [];
}
