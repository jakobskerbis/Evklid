// Šifriranje osebnih polj v bazi (AES-256-GCM, node:crypto). Pregled: docs/varnost-podatkov.md.
// Zapis: enc1:<keyId>:<base64(iv 12 B | tag 16 B | šifrirano)>; keyId = prvih 8 hex sha256(ključa).
// Ključ: EVKLID_DATA_KEY (base64, 32 bajtov). Stari ključi za menjavo: EVKLID_DATA_KEYS_OLD="id:ključ,id:ključ"
// (id je lahko tudi poljuben, ključ se prepozna po svojem keyId). Brez ključa ostane besedilo nešifrirano
// (razvoj, testi, preizkusni način). Neberljiv zapis vrne nadomestno besedilo, strežnik se ne ustavi.
import crypto from "node:crypto";
import zlib from "node:zlib";

export const PREFIX = "enc1:";
export const UNREADABLE = "[Tega besedila ni mogoče prebrati (manjka ključ za šifriranje).]";

const keyIdOf = (key) => crypto.createHash("sha256").update(key).digest("hex").slice(0, 8);

function parseKey(b64, name) {
  const key = Buffer.from(String(b64).trim(), "base64");
  if (key.length !== 32) throw new Error(`${name} mora biti 32 bajtov v base64 (node scripts/kljuc-podatkov.js).`);
  return key;
}

let cache = { sig: null, state: null };
// Ključi se preberejo iz okolja ob prvi uporabi (in znova, če se okolje spremeni – testi).
function keys() {
  const cur = process.env.EVKLID_DATA_KEY || "";
  const old = process.env.EVKLID_DATA_KEYS_OLD || "";
  const sig = `${cur}\n${old}`;
  if (cache.sig === sig) return cache.state;
  let state = null;
  if (cur) {
    const key = parseKey(cur, "EVKLID_DATA_KEY");
    const all = new Map([[keyIdOf(key), key]]);
    for (const part of old.split(",").map((s) => s.trim()).filter(Boolean)) {
      const k = parseKey(part.includes(":") ? part.slice(part.indexOf(":") + 1) : part, "EVKLID_DATA_KEYS_OLD");
      all.set(keyIdOf(k), k);
    }
    state = { id: keyIdOf(key), key, all };
  }
  cache = { sig, state };
  return state;
}

// Ključ za kopije baze zunaj strežnika (server/varnost/kopije-oblak.js), izpeljan iz EVKLID_DATA_KEY (HKDF), da ni
// nove skrivnosti. id = keyId ključa podatkov (tudi starega iz EVKLID_DATA_KEYS_OLD); brez id sedanji. Brez ključa null.
export function backupKey(id = null) {
  const k = keys();
  const raw = k ? (id ? k.all.get(id) : k.key) : null;
  if (!raw) return null;
  return { id: id || k.id, key: Buffer.from(crypto.hkdfSync("sha256", raw, Buffer.alloc(0), "baza-kopija-v1", 32)) };
}

export const encryptionOn = () => !!keys();
export const currentKeyId = () => keys()?.id ?? null;
export const isEncrypted = (v) => typeof v === "string" && v.startsWith(PREFIX);

// Zašifrira besedilo (null in undefined ostaneta). Brez ključa vrne besedilo nespremenjeno.
export function seal(text) {
  if (text === null || text === undefined) return text;
  const k = keys();
  const s = String(text);
  if (!k || isEncrypted(s)) return s;
  const iv = crypto.randomBytes(12);
  const c = crypto.createCipheriv("aes-256-gcm", k.key, iv);
  const body = Buffer.concat([c.update(s, "utf8"), c.final()]);
  return `${PREFIX}${k.id}:${Buffer.concat([iv, c.getAuthTag(), body]).toString("base64")}`;
}

// Stisnjen zapis (I-02, načrt 9,5): enc1:<keyId>:!<base64(iv | tag | šifrirano(deflateRaw(besedilo)))>. Šifrirano se ne
// da stisniti, zato stisnemo pred šifriranjem: poteze zvezka (JSON s celimi števili) se stisnejo ~3-krat (meritev niti
// Zvezka na sintetičnem rokopisu, 150–1.500 potez: 3,0–3,4×). »!« ni znak base64, zato se ne zamenja s starim zapisom.
// Isti prefiks enc1: velja za šifrirano (isEncrypted, statistika, menjava ključa). Starejša različica strežnika
// stisnjenega zapisa ne prebere (vrne nadomestno besedilo, glej AAD_STISNJENO): pisanje stisnjenih zapisov naj se vklopi
// šele, ko je ta različica na produkciji in se nanjo ne bo vračalo. Ne za polja z dopolnjeno dolžino (sealFlag, t.pad):
// stiskanje bi dolžino spet razkrilo. Samo za zapise, v katere tretji ne more ponavljajoče vrivati besedila (dolžina
// stisnjenega zapisa je odvisna od vsebine).
const STISNJENO = "!";
export const NAJVEC_RAZSIRJENO = 2 * 1024 * 1024; // zaščita pred »bombo«: pokvarjen ali podtaknjen zapis ne razširi čez 2 MB
// Oblika je vezana v GCM (dodatni overjeni podatki): starejši strežnik (ki »!« pri base64 preskoči) ali zapis z odstranjenim
// »!« pade na preverjanju in vrne nadomestno besedilo, namesto da bi stisnjene bajte vrnil kot besedilo (pregled 1).
const AAD_STISNJENO = Buffer.from("enc1!deflate-raw");

export const jeStisnjeno = (v) => isEncrypted(v) && v[PREFIX.length + 9] === STISNJENO;

/** Kot seal(), a besedilo pred šifriranjem stisne (deflateRaw). Brez ključa vrne besedilo nespremenjeno (kot seal). */
export function sealStisnjeno(text) {
  if (text === null || text === undefined) return text;
  const k = keys();
  const s = String(text);
  if (!k || isEncrypted(s)) return s;
  // Česar unseal ne bi znal razširiti (nad mejo), ostane navaden zapis: nikoli zapisa, ki ga ni mogoče prebrati.
  if (Buffer.byteLength(s, "utf8") > NAJVEC_RAZSIRJENO) return seal(s);
  const iv = crypto.randomBytes(12);
  const c = crypto.createCipheriv("aes-256-gcm", k.key, iv);
  c.setAAD(AAD_STISNJENO);
  const body = Buffer.concat([c.update(zlib.deflateRawSync(Buffer.from(s, "utf8"))), c.final()]);
  return `${PREFIX}${k.id}:${STISNJENO}${Buffer.concat([iv, c.getAuthTag(), body]).toString("base64")}`;
}

// Odšifrira (navaden ali stisnjen zapis); nešifrirano besedilo vrne, kot je. Ob napaki vrne `fallback` (privzeto UNREADABLE).
export function unseal(value, fallback = UNREADABLE) {
  if (!isEncrypted(value)) return value;
  try {
    const id = value.slice(PREFIX.length, PREFIX.length + 8);
    const key = keys()?.all.get(id);
    if (!key || value[PREFIX.length + 8] !== ":") return fallback;
    const stisnjeno = value[PREFIX.length + 9] === STISNJENO;
    const raw = Buffer.from(value.slice(PREFIX.length + 9 + (stisnjeno ? 1 : 0)), "base64");
    if (raw.length < 28) return fallback;
    const d = crypto.createDecipheriv("aes-256-gcm", key, raw.subarray(0, 12));
    if (stisnjeno) d.setAAD(AAD_STISNJENO);
    d.setAuthTag(raw.subarray(12, 28));
    const odprto = Buffer.concat([d.update(raw.subarray(28)), d.final()]);
    return (stisnjeno ? zlib.inflateRawSync(odprto, { maxOutputLength: NAJVEC_RAZSIRJENO }) : odprto).toString("utf8");
  } catch {
    return fallback;
  }
}

// Binarni zapis (izvirniki priprave na test, server/priprava/shramba.js): isti algoritem in ključi kot seal(), brez
// base64, da 15 MB datoteka v bazi ne zraste za tretjino. Zapis: »enc1:<keyId>:« | iv 12 B | tag 16 B | šifrirano.
// Brez ključa vrne null (nešifrirano ne shranimo); neberljiv zapis (manjka ključ, poškodba) odšifriranje vrne null.
export function sealBytes(buf) {
  const k = keys();
  if (!k) return null;
  const iv = crypto.randomBytes(12);
  const c = crypto.createCipheriv("aes-256-gcm", k.key, iv);
  const body = Buffer.concat([c.update(buf), c.final()]);
  return Buffer.concat([Buffer.from(`${PREFIX}${k.id}:`, "latin1"), iv, c.getAuthTag(), body]);
}
export function unsealBytes(value) {
  try {
    const buf = Buffer.isBuffer(value) ? value : Buffer.from(value ?? []);
    const head = PREFIX.length + 9;
    if (buf.length < head + 28 || buf.subarray(0, PREFIX.length).toString("latin1") !== PREFIX || buf[head - 1] !== 0x3a) return null;
    const key = keys()?.all.get(buf.subarray(PREFIX.length, head - 1).toString("latin1"));
    if (!key) return null;
    const d = crypto.createDecipheriv("aes-256-gcm", key, buf.subarray(head, head + 12));
    d.setAuthTag(buf.subarray(head + 12, head + 28));
    return Buffer.concat([d.update(buf.subarray(head + 28)), d.final()]);
  } catch {
    return null;
  }
}

// Ali je zapis berljiv s trenutnimi ključi (za --preveri).
export function canOpen(value) {
  if (!isEncrypted(value)) return true;
  return unseal(value, null) !== null;
}

// Oznaka dogodka (events.flag, j 18. 11. 2026): »none« ostane berljiv (SQL loči opozorila od navadnih odgovorov),
// vse ostale (distress, unsafe, injection, offtopic, photo) se zašifrirajo, da se iz baze ne vidi, katera je stiska.
// Pred šifriranjem dopolnjena na FLAG_PAD znakov: vsi zapisi so enako dolgi, dolžina ne izda vrste oznake.
export const FLAG_PAD = 12;
// Brez ključa ostane nedopolnjena (kot vsa polja brez ključa: nešifrirano).
export const sealFlag = (flag) => (flag === null || flag === undefined || flag === "none" || !keys() ? flag : seal(String(flag).padEnd(FLAG_PAD)));
// Odšifrirana oznaka; neberljiva (manjka ključ) vrne `fallback` (privzeto null).
export function openFlag(flag, fallback = null) {
  if (!isEncrypted(flag)) return typeof flag === "string" ? flag.trim() : flag;
  const v = unseal(flag, null);
  return v === null ? fallback : v.trim();
}

// Pregled oznake (events.pregled, server/instruktor/stiska-obvestilo.js): vrsta varnostnega okna ob stiski in čas, ko je skrbnik
// oznako pregledal. Zapiše se ob vsaki oznaki razen »none« (ne samo ob stiski) in je dopolnjen na PREGLED_PAD znakov,
// zato se iz baze po prisotnosti ali dolžini ne vidi, katera oznaka je stiska ali je bila pregledana.
export const PREGLED_PAD = 96;
export const sealPregled = (obj) => seal(JSON.stringify(obj || {}).padEnd(PREGLED_PAD));
// Odšifriran pregled ({} ali { v, pregledano_ob, pregledal }); NULL ali neberljiv vrne `fallback` (privzeto null).
export function openPregled(value, fallback = null) {
  if (value === null || value === undefined) return fallback;
  const s = unseal(value, null);
  if (s === null) return fallback;
  try {
    const o = JSON.parse(s.trim());
    return o && typeof o === "object" ? o : fallback;
  } catch {
    return fallback;
  }
}

// JSON polje: zašifriran niz JSON; ob neberljivem zapisu vrne `fallback`.
export const sealJson = (obj) => seal(JSON.stringify(obj));
export function unsealJson(value, fallback) {
  const s = unseal(value, null);
  if (s === null) return fallback;
  try {
    return JSON.parse(s);
  } catch {
    return fallback;
  }
}

// Slepi indeks (za UNIQUE/iskanje enakih vrednosti brez razkritja besedila): HMAC s ključem, izpeljanim iz
// EVKLID_DATA_KEY. Brez ključa vrne vrednost nespremenjeno.
export function blindIndex(text) {
  const k = keys();
  if (!k) return text;
  const sub = crypto.createHmac("sha256", k.key).update("evklid-indeks").digest();
  return `h1:${k.id}:${crypto.createHmac("sha256", sub).update(String(text)).digest("base64url").slice(0, 32)}`;
}

// Zgoščena vrednost omrežja (naslova IP) za kvote gostov: HMAC s ključem, izpeljanim iz EVKLID_DATA_KEY, da je iz baze
// ni mogoče obrniti s preizkušanjem vseh naslovov IPv4 (pregled DPIA, 21. 11. 2026). Brez ključa (razvoj, testi) sha256.
export function netHash(text) {
  const k = keys();
  if (!k) return crypto.createHash("sha256").update(`evklid-guest-net|${text}`).digest("hex");
  return crypto.createHmac("sha256", crypto.createHmac("sha256", k.key).update("evklid-gost-omrezje").digest()).update(String(text)).digest("hex");
}

// Skrivnost za HMAC naslovov IP v dnevniku dostopov: iz ključa podatkov ali naključna, shranjena v bazi.
export function auditSecret(db) {
  const k = keys();
  if (k) return crypto.createHmac("sha256", k.key).update("evklid-dnevnik").digest();
  db.exec("CREATE TABLE IF NOT EXISTS kv (key TEXT PRIMARY KEY, value TEXT NOT NULL)");
  let v = db.prepare("SELECT value FROM kv WHERE key = 'audit_secret'").get()?.value;
  if (!v) {
    v = crypto.randomBytes(32).toString("base64");
    db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES ('audit_secret', ?)").run(v);
    v = db.prepare("SELECT value FROM kv WHERE key = 'audit_secret'").get().value;
  }
  return Buffer.from(v, "base64");
}

export const newKey = () => crypto.randomBytes(32).toString("base64");

// Produkcija: Render (sam nastavi RENDER=true), NODE_ENV=production ali javni naslov s https.
export const jeProdukcija = (env = process.env) => env.NODE_ENV === "production" || (!!env.RENDER && env.RENDER !== "false" && env.RENDER !== "0") || /^https:/i.test(env.EVKLID_BASE_URL || "");

/**
 * Ob zagonu (server/index.js): v produkciji brez EVKLID_DATA_KEY se strežnik ne zažene, ker bi pogovori in druga
 * osebna polja šli v bazo nešifrirani. Izjema samo izrecno z EVKLID_ALLOW_PLAINTEXT=1. Vrne besedilo napake ali null.
 * Razvoj, testi in preizkusni način (brez produkcijskih znakov) delajo brez ključa kot prej.
 */
export function zagonBrezKljuca(env = process.env) {
  if (!jeProdukcija(env) || env.EVKLID_ALLOW_PLAINTEXT === "1") return null;
  if (String(env.EVKLID_DATA_KEY || "").trim()) return null; // napačno obliko ključa javi keys() ob prvi uporabi
  return (
    "[evklid] Strežnik se ne zažene: v produkciji ni nastavljen EVKLID_DATA_KEY, zato bi se pogovori in drugi osebni " +
    "podatki v bazi shranjevali nešifrirani. Nastavi EVKLID_DATA_KEY (isti ključ kot doslej, iz upravitelja gesel; nov ključ: " +
    "node scripts/kljuc-podatkov.js). Samo če nešifrirano shranjevanje res želiš: EVKLID_ALLOW_PLAINTEXT=1. Več: docs/varnost-podatkov.md."
  );
}

// Opozorilo ob zagonu v produkciji brez ključa (enkrat).
let warned = false;
export function warnIfNoKey(log = console) {
  if (warned || keys()) return;
  if (!jeProdukcija()) return;
  warned = true;
  log.warn?.("[evklid] OPOZORILO: EVKLID_DATA_KEY ni nastavljen, pogovori se v bazi shranjujejo nešifrirani (docs/varnost-podatkov.md).");
}

// Ključi v tabeli kv, katerih vrednosti so šifrirane s seal()/sealJson().
export const SEALED_KV = ["stiska_obvestilo", "stiska_starsi", "nujno_stevci"];

// Šifrirani stolpci. Nešifrirano ostane, kar SQL uporablja za iskanje ali je skupno vsem (glej dokument):
// students.name (iskanje podvojenih), answer_cache (skupni, brez osebnih podatkov), knowledge_items (samo id-ji predmetov).
export const SEALED = [
  { table: "messages", cols: ["api_content", "display_text"] },
  { table: "conversations", cols: ["title"] },
  { table: "conversation_summaries", cols: ["text"] },
  { table: "message_reports", cols: ["note", "question", "answer", "raw", "shown"] },
  { table: "bug_reports", cols: ["note", "context"] },
  { table: "feedback", cols: ["name", "good", "bad", "ideas", "interview"] },
  { table: "schedules", cols: ["data"] },
  // norm (za UNIQUE) postane slepi indeks HMAC, sicer bi razkril vprašanje s kartice.
  { table: "flashcards", cols: ["front", "back"], norm: true },
  // Naloge za člane pilota (server/pilot/pilot-naloge.js): opombe, prepis naloge, fotografija (samo ob soglasju).
  { table: "pilot_scans", cols: ["note", "problems"] },
  { table: "pilot_features", cols: ["note"] },
  { table: "pilot_photos", cols: ["image"] },
  // Mnenja članov pilota (server/pilot/pilot-mnenja.js): prosto besedilo učenca.
  { table: "pilot_mnenja", cols: ["liked", "bothers"] },
  // Učenčevi zapiski (server/orodja/zapiski.js): naslov in prepis rokopisa.
  { table: "zapiski", cols: ["naslov", "prepis"] },
  // Zvezek (server/zvezek.js): ime zvezka, vsebina strani (poteze), prepis rokopisa strani za iskanje, elementi in
  // prejšnje različice strani (funkcija 35).
  { table: "zvezki", cols: ["naslov"] },
  { table: "zvezek_strani", cols: ["vsebina"] },
  { table: "zvezek_prepisi", cols: ["besedilo"] },
  { table: "zvezek_elementi", cols: ["ime", "vsebina"] },
  { table: "zvezek_razlicice", cols: ["vsebina"] },
  // tabla iz kosov (server/zvezek-kosi.js): vsebina kosa neskončne table
  { table: "zvezek_kosi", cols: ["vsebina"] },
  // Priprava na test iz zapiskov (server/priprava/): naslov priprave in ime naložene datoteke. Izvirniki so šifrirani
  // binarno (sealBytes) v priprava_izvirniki in jih ta seznam ne zajame.
  { table: "priprave", cols: ["naslov"] },
  { table: "priprava_viri", cols: ["ime"] },
  { table: "priprava_izseki", cols: ["naslov", "besedilo", "negotovo"] },
  { table: "priprava_prepisi", cols: ["besedilo"] },
  { table: "priprava_postavke", cols: ["vsebina"] },
  // Oznaka dogodka učenja (stiska, nevarna vsebina …; j 18. 11. 2026). »none« ostane berljiv (where), rok hrambe
  // oznak 90 dni: server/varnost/zasebnost.js RETENTION.flagDays.
  // pad: dopolnitev pred šifriranjem (sealFlag); clearIf: ob stiski se ob selitvi pobriše tudi tema (kot v addEvent).
  { table: "events", cols: ["flag"], where: "flag <> 'none'", pad: FLAG_PAD, clearIf: { value: "distress", cols: ["topic", "topic_id"] } },
  // Pregled oznake (vrsta okna ob stiski, pregledano_ob; server/instruktor/stiska-obvestilo.js), dopolnjen kot oznaka.
  { table: "events", cols: ["pregled"], where: "pregled IS NOT NULL", pad: PREGLED_PAD, label: "events.pregled" },
  // Ustni izpit (server/orodja/ustno-api.js): odgovori učenca s citati njegovih besed (K-13, 26. 11. 2026).
  { table: "ustno_seje", cols: ["stanje"] },
  // Šifrirane vrednosti v kv (K-13): čakajoča obvestila ob stiski in čas zadnjega obvestila staršem
  // (server/instruktor/stiska-obvestilo.js), števci varnostnega pregleda (server/instruktor/nujno.js STEVCI_KV). Ostali ključi v kv niso
  // šifrirani in jih ta vrstica ne zajame. Nov šifriran ključ v kv dodaj sem (test/varnost/sifrirano-vse.test.js).
  { table: "kv", cols: ["value"], where: `key IN (${SEALED_KV.map((k) => `'${k}'`).join(", ")})`, label: "kv (stiska, nujno)" },
];

const hasTable = (db, t) => !!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?").get(t);
const hasCol = (db, t, c) => db.prepare(`PRAGMA table_info(${t})`).all().some((x) => x.name === c);

// Koliko vrstic je šifriranih, nešifriranih in neberljivih (scripts/kljuc-podatkov.js --preveri).
export function encryptionStats(db) {
  const out = [];
  for (const t of SEALED) {
    if (!hasTable(db, t.table)) continue;
    for (const c of t.cols.filter((x) => hasCol(db, t.table, x))) {
      const s = { table: t.table, col: c, encrypted: 0, plain: 0, unreadable: 0, oldKey: 0 };
      const cur = currentKeyId();
      for (const r of db.prepare(`SELECT ${c} AS v FROM ${t.table} WHERE ${c} IS NOT NULL${t.where ? ` AND (${t.where})` : ""}`).iterate()) {
        if (!isEncrypted(r.v)) s.plain++;
        else if (!canOpen(r.v)) s.unreadable++;
        else {
          s.encrypted++;
          if (cur && !r.v.startsWith(`enc1:${cur}:`)) s.oldKey++;
        }
      }
      out.push(s);
    }
  }
  // Izvirniki priprave na test (binarno, sealBytes): po glavi ključa; neberljiv = ključa ni med sedanjimi in starimi.
  if (hasTable(db, "priprava_izvirniki")) {
    const s = { table: "priprava_izvirniki", col: "podatki", encrypted: 0, plain: 0, unreadable: 0, oldKey: 0 };
    const cur = currentKeyId();
    const all = keys()?.all;
    for (const r of db.prepare("SELECT substr(podatki, 1, 14) AS h FROM priprava_izvirniki").iterate()) {
      const h = Buffer.from(r.h ?? []).toString("latin1");
      if (!h.startsWith(PREFIX) || h[13] !== ":") s.plain++;
      else if (!all?.has(h.slice(5, 13))) s.unreadable++;
      else {
        s.encrypted++;
        if (cur && h.slice(5, 13) !== cur) s.oldKey++;
      }
    }
    out.push(s);
  }
  return out;
}
