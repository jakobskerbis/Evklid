// Gesla (scrypt), seje s piškotkom in žetoni za e-poštne povezave.
import crypto from "node:crypto";
import { auditSecret } from "../varnost/crypto-polje.js";

export const COOKIE = "sm_session";
const SESSION_DAYS = 365; // prijava enkrat na napravo (j, 2026-10-30: »naj se mora vsak uporabnik prijavit samo enkrat«)

// Novi zapisi: scrypt2$N$r$p$sol$ključ (N = 2^17, r = 8, p = 1, priporočilo OWASP). Stari scrypt$sol$ključ
// (Node privzeto, N = 2^14) še vedno preverimo in ob uspešni prijavi tiho zamenjamo (needsRehash).
// scrypt teče asinhrono (ne ustavi strežnika); naenkrat največ en izračun, ker vsak porabi 128 MB pomnilnika.
// Testi (node --test) uporabljajo N = 2^14, da ostanejo hitri; parametri so zapisani v vsakem zapisu.
const COST = () => (process.env.NODE_TEST_CONTEXT ? { N: 2 ** 14, r: 8, p: 1 } : { N: 2 ** 17, r: 8, p: 1 });
const KEY_LEN = 64;
const maxmem = ({ N, r }) => 128 * N * r + 32 * 1024 * 1024;

// Vrsta (I-04): naenkrat en izračun, ostali čakajo. Sprejmemo zahtevek, dokler je ocenjeno čakanje (cena izračunov v
// vrsti, N·r·p, × izmerjen čas na enoto cene) krajše od SCRYPT_CAKANJE_MS, in nikoli več kot SCRYPT_QUEUE_MAX hkrati (ob
// navalu, npr. 1000 hkratnih prijav, bi čakanje sicer raslo brez meje). Polna vrsta vrne napako SCRYPT_BUSY, ki jo
// app.js pretvori v 503. Izračun, ki bi se začel po roku (odjemalec je verjetno že odnehal), se ne začne: SCRYPT_BUSY.
// Neobvezen izračun (samoProsto: zamenjava starega zapisa gesla ob prijavi) se začne samo, ko je vrsta prazna.
// Meritev: 30 hkratnih prijav na pol jedra (Render) je z vrsto 8 uspelo 8-krat (22 × 503); en izračun ~0,36 s na
// celem jedru, ~1,3 s na pol jedra.
export const SCRYPT_QUEUE_MAX = 64;
export const SCRYPT_CAKANJE_MS = 60_000;
let running = Promise.resolve();
let waiting = 0;
let enotVVrsti = 0; // vsota cene (N·r·p) izračunov v vrsti
// Drseče povprečje trajanja na enoto cene. Začetna ocena je previdna (1,5 s za N = 2^17, r = 8, ~pol jedra Renderja), da
// prvi naval po zagonu ne sprejme 64 zahtevkov, ki bi jih večina dobila 503 šele po roku; prva meritev jo popravi.
const ZACETNA_MS_NA_ENOTO = 1500 / 2 ** 20;
let msNaEnoto = ZACETNA_MS_NA_ENOTO;
const cena = ({ N, r, p = 1 }) => N * r * p;
const zaseden = () => Object.assign(new Error("Evklid je trenutno preobremenjen. Poskusi čez nekaj sekund."), { code: "SCRYPT_BUSY", status: 503 });
function scrypt(password, salt, len, opts, { ura = () => performance.now(), cakanjeMs = SCRYPT_CAKANJE_MS, samoProsto = false } = {}) {
  if (waiting >= SCRYPT_QUEUE_MAX || (samoProsto && waiting > 0) || enotVVrsti * msNaEnoto > cakanjeMs) return Promise.reject(zaseden());
  const enot = cena(opts);
  waiting++;
  enotVVrsti += enot;
  const vVrsti = ura();
  // Števca se zmanjšata ob koncu izračuna (sinhrono z rezultatom), tudi ob napaki ali zavrnitvi po roku.
  const konec = () => {
    waiting--;
    enotVVrsti -= enot;
  };
  const job = running.then(
    () =>
      new Promise((resolve, reject) => {
        if (ura() - vVrsti > cakanjeMs) {
          konec();
          return reject(zaseden());
        }
        const t0 = ura();
        try {
          crypto.scrypt(String(password), salt, len, { ...opts, maxmem: maxmem(opts) }, (err, key) => {
            konec();
            const m = (ura() - t0) / enot;
            msNaEnoto = msNaEnoto * 0.8 + m * 0.2;
            if (err) reject(err);
            else resolve(key);
          });
        } catch (e) {
          konec();
          reject(e);
        }
      }),
  );
  running = job.catch(() => {});
  return job;
}

// Za teste: ponastavi meritev trajanja (vsak test začne brez ocene) in vrsta z drugim rokom.
export const _ponastaviVrsto = (ms = ZACETNA_MS_NA_ENOTO) => (msNaEnoto = ms);
export const _vrsta = (cakanjeMs) => (password, salt, len, opts) => scrypt(password, salt, len, opts, { cakanjeMs });

export async function hashPassword(password, cost = COST(), { samoProsto = false } = {}) {
  const salt = crypto.randomBytes(16);
  const key = await scrypt(password, salt, KEY_LEN, cost, { samoProsto });
  return `scrypt2$${cost.N}$${cost.r}$${cost.p}$${salt.toString("base64")}$${key.toString("base64")}`;
}

// Zamenjava starega zapisa po uspešni prijavi: samo, ko nihče ne čaka (sicer vrne null in zamenjamo naslednjič), da
// prijava ob navalu ne čaka še na neobvezen izračun na koncu vrste.
export const rehashPassword = (password) => hashPassword(password, COST(), { samoProsto: true }).catch(() => null);

function parseHash(stored) {
  const parts = String(stored || "").split("$");
  if (parts[0] === "scrypt" && parts.length === 3) return { N: 2 ** 14, r: 8, p: 1, salt: parts[1], key: parts[2] };
  if (parts[0] === "scrypt2" && parts.length === 6) {
    const [N, r, p] = parts.slice(1, 4).map(Number);
    // Razumne meje: zapis v bazi ne sme sprožiti izračuna, ki bi porabil ves pomnilnik.
    if (!(N >= 2 ** 10 && N <= 2 ** 18 && (N & (N - 1)) === 0 && r >= 1 && r <= 8 && p >= 1 && p <= 2)) return null;
    return { N, r, p, salt: parts[4], key: parts[5] };
  }
  return null;
}

export async function verifyPassword(password, stored) {
  const h = parseHash(stored);
  if (!h || !h.salt || !h.key) {
    await scrypt("x", "x", KEY_LEN, COST()); // enak čas kot pravo preverjanje
    return false;
  }
  const expected = Buffer.from(h.key, "base64");
  if (!expected.length) return false;
  const actual = await scrypt(password, Buffer.from(h.salt, "base64"), expected.length, { N: h.N, r: h.r, p: h.p });
  return crypto.timingSafeEqual(actual, expected);
}

// Ali je treba geslo ob naslednji uspešni prijavi znova zgostiti (starejši ali šibkejši zapis).
export function needsRehash(stored) {
  const h = parseHash(stored);
  const c = COST();
  return !h || !String(stored).startsWith("scrypt2$") || h.N < c.N || h.r !== c.r || h.p !== c.p;
}

// Namesto gesla, ki ga nihče ne pozna (gost, prijava z Apple): zapis, ki se nikoli ne ujema.
export const unusablePasswordHash = () => `none$${crypto.randomBytes(16).toString("base64")}`;

// Ob neobstoječem računu porabimo enak čas kot pri preverjanju gesla (brez razkritja, ali e-naslov obstaja).
export const fakeVerify = () => verifyPassword("x", `scrypt2$${COST().N}$8$1$AAAAAAAAAAAAAAAAAAAAAA==$${Buffer.alloc(KEY_LEN).toString("base64")}`).then(() => false);

export const randomToken = (bytes = 32) => crypto.randomBytes(bytes).toString("base64url");
export const sha256 = (s) => crypto.createHash("sha256").update(String(s)).digest("hex");

// SEC-001: neveljavno kodiran piškotek (npr. »%E0%A4%A«) je neveljavna seja, ne napaka 500 na vsaki poti.
export function readCookie(req, name = COOKIE) {
  for (const part of (req.headers.cookie || "").split(";")) {
    const i = part.indexOf("=");
    if (i > 0 && part.slice(0, i).trim() === name) {
      try {
        return decodeURIComponent(part.slice(i + 1).trim());
      } catch {
        return null;
      }
    }
  }
  return null;
}

export class Sessions {
  constructor(db) {
    this.db = db;
  }
  create(parentId, days = SESSION_DAYS) {
    const token = randomToken();
    const expires = new Date(Date.now() + days * 86400000).toISOString();
    this.db.prepare("INSERT INTO parent_sessions (token_hash, parent_id, expires_at) VALUES (?, ?, ?)").run(sha256(token), parentId, expires);
    return { token, maxAge: days * 86400 };
  }
  parentId(token) {
    if (!token) return null;
    const row = this.db.prepare("SELECT parent_id, expires_at FROM parent_sessions WHERE token_hash = ?").get(sha256(token));
    if (!row) return null;
    if (Date.parse(row.expires_at) < Date.now()) {
      this.destroy(token);
      return null;
    }
    return row.parent_id;
  }
  destroy(token) {
    if (token) this.db.prepare("DELETE FROM parent_sessions WHERE token_hash = ?").run(sha256(token));
  }
  destroyOthers(parentId, keepToken) {
    this.db.prepare("DELETE FROM parent_sessions WHERE parent_id = ? AND token_hash != ?").run(parentId, sha256(keepToken || ""));
  }
  destroyAll(parentId) {
    this.db.prepare("DELETE FROM parent_sessions WHERE parent_id = ?").run(parentId);
  }
}

export function setSessionCookie(req, res, { token, maxAge }) {
  const secure = req.secure ? "; Secure" : "";
  res.append("Set-Cookie", `${COOKIE}=${token}; Path=/; HttpOnly; SameSite=Lax; Max-Age=${maxAge}${secure}`);
}
export function clearSessionCookie(req, res) {
  const secure = req.secure ? "; Secure" : "";
  res.append("Set-Cookie", `${COOKIE}=; Path=/; HttpOnly; SameSite=Lax; Max-Age=0${secure}`);
}

// Omejitev poskusov na ključ (e-naslov, IP, račun …) v oknu windowMs (okno se začne s prvim neuspehom).
// SEC-002 / REV-SRV-007: pomnilnik je strogo omejen (maxKeys). Zapisi so v dveh tabelah: hits (še ni zaklep) in
// zaklepi (count >= max), vsaka v vrstnem redu vstavljanja. Ko je vse polno in ni poteklih zapisov, gre ven najstarejši
// nezaklenjen zapis (prvi v hits, O(1)); zaklep šele, ko nezaklenjenih ni več. Množica novih ključev tako ne odklene
// žrtve, dokler napadalec sam ne zaklene maxKeys drugih ključev (vsakega s polnim številom neuspehov).
// trajno: { db, ime }: zapisi so tudi v tabeli omejitve (ključ kot HMAC z imenom omejevalnika, brez e-naslova ali IP
// v bazi; v kopije baze ne gre, server/varnost/kopije.js), zato ponovni zagon (objava, sesutje) meje ne ponastavi. Napaka baze ne ustavi omejevanja v pomnilniku.
export function migrateOmejitve(db) {
  db.exec(`CREATE TABLE IF NOT EXISTS omejitve (
    razred TEXT NOT NULL,
    kljuc TEXT NOT NULL,
    zacetek INTEGER NOT NULL,
    stevec INTEGER NOT NULL,
    PRIMARY KEY (razred, kljuc)
  ) WITHOUT ROWID`);
}
export class Throttle {
  constructor(max = 10, windowMs = 15 * 60000, { maxKeys = 20000, now = () => Date.now(), trajno = null, log = console } = {}) {
    this.max = max;
    this.windowMs = windowMs;
    this.maxKeys = maxKeys;
    this.now = now;
    this.hits = new Map(); // še ni zaklep
    this.zaklepi = new Map(); // count >= max
    this.pometeno = 0;
    this.vTeku = new Map(); // poskusi, ki še čakajo na izid (zacni), po ključu
    this.trajno = null;
    this.log = log;
    if (trajno?.db) this.#odpriTrajno(trajno);
  }
  #odpriTrajno({ db, ime }) {
    try {
      migrateOmejitve(db);
      const st = {
        pisi: db.prepare("INSERT INTO omejitve (razred, kljuc, zacetek, stevec) VALUES (?, ?, ?, ?) ON CONFLICT (razred, kljuc) DO UPDATE SET zacetek = excluded.zacetek, stevec = excluded.stevec"),
        brisi: db.prepare("DELETE FROM omejitve WHERE razred = ? AND kljuc = ?"),
        pometi: db.prepare("DELETE FROM omejitve WHERE razred = ? AND zacetek < ?"),
      };
      // HMAC s skrivnostjo, izpeljano iz EVKLID_DATA_KEY (kot naslovi IP v dnevniku dostopov): iz baze ali kopije se
      // e-naslova ali IP ne da dobiti s preizkušanjem vseh naslovov IPv4 ali slovarjem e-naslovov (pregled DPIA 21. 11.).
      const skrivnost = crypto.createHmac("sha256", auditSecret(db)).update("evklid-omejitve").digest();
      this.trajno = { db, ime, st, skrivnost, napakaOb: 0 };
      const t = this.now();
      st.pometi.run(ime, t - this.windowMs);
      // Najnovejših maxKeys (zaklepi imajo prednost), v vrstnem redu začetka okna.
      const vrstice = db.prepare("SELECT kljuc, zacetek, stevec FROM omejitve WHERE razred = ? ORDER BY stevec >= ? DESC, zacetek DESC LIMIT ?").all(ime, this.max, this.maxKeys);
      vrstice.sort((a, b) => a.zacetek - b.zacetek);
      for (const v of vrstice) (v.stevec >= this.max ? this.zaklepi : this.hits).set(v.kljuc, { start: v.zacetek, count: v.stevec });
    } catch (e) {
      this.trajno = null;
      this.log.error?.(`[evklid] omejevalnik ${ime}: trajni zapis ni na voljo (${e.message}); meja velja samo do ponovnega zagona`);
    }
  }
  #trajno(fn) {
    const tr = this.trajno;
    if (!tr || tr.db.isOpen === false) return;
    try {
      fn(tr.st, tr.ime);
    } catch (e) {
      // Največ ena vrstica na 10 minut na omejevalnik: trajna okvara ostane vidna, prehodna ne zasuje dnevnika.
      const t = Date.now();
      if (t - tr.napakaOb > 10 * 60000) this.log.error?.(`[evklid] omejevalnik ${tr.ime}: zapis v bazo ni uspel (${e.message})`);
      if (t - tr.napakaOb > 10 * 60000) tr.napakaOb = t;
    }
  }
  // Poskus v teku (I-04): šteje k meji, dokler se ne konča (vrnjena funkcija, kliči v finally). Brez tega bi vsi hkratni
  // poskusi prešli blocked(), preden prvi zabeleži fail() (vrsta za scrypt sprejme do 64 hkrati).
  zacni(key) {
    key = this.#k(key);
    this.vTeku.set(key, (this.vTeku.get(key) || 0) + 1);
    let konec = false;
    return () => {
      if (konec) return;
      konec = true;
      const n = (this.vTeku.get(key) || 1) - 1;
      if (n > 0) this.vTeku.set(key, n);
      else this.vTeku.delete(key);
    };
  }
  // Ključ je pogosto napadalčev niz (e-naslov iz telesa zahtevka, do 100 kB): dolg ključ hranimo kot SHA-256, da meja
  // zapisov omeji tudi bajte (~150 B na zapis, 20.000 zapisov ≈ 3 MB).
  static kljuc(key) {
    return typeof key === "string" && key.length > 256 ? `#${sha256(key)}` : key;
  }
  // Trajni omejevalnik: vedno zgoščen ključ z imenom (v bazi ni e-naslova ali IP, ključi različnih omejevalnikov se ne mešajo).
  #k(key) {
    return this.trajno ? `#${crypto.createHmac("sha256", this.trajno.skrivnost).update(`${this.trajno.ime}\0${key}`).digest("hex")}` : Throttle.kljuc(key);
  }
  #potekel(h, t) {
    return t - h.start > this.windowMs;
  }
  #pometi(t, { zaklepi = true } = {}) {
    for (const [k, v] of this.hits) {
      if (!this.#potekel(v, t)) break; // vrstni red vstavljanja = vrstni red začetka okna
      this.hits.delete(k);
    }
    if (!zaklepi) return; // polna tabela ob vsakem novem ključu: samo hitri del (sicer O(zaklepov) na neuspeh)
    // Zaklepi so v vrstnem redu zaklepa, ne začetka okna: pregledamo vse, a največ enkrat na desetino okna.
    for (const [k, v] of this.zaklepi) if (this.#potekel(v, t)) this.zaklepi.delete(k);
    this.#trajno((st, ime) => st.pometi.run(ime, t - this.windowMs));
    this.pometeno = t;
  }
  #brisi(m, k) {
    m.delete(k);
    this.#trajno((st, ime) => st.brisi.run(ime, k));
  }
  // Najstarejši nezaklenjen zapis; zaklep šele, ko nezaklenjenih ni.
  #izrini() {
    const m = this.hits.size ? this.hits : this.zaklepi;
    const prvi = m.keys().next().value;
    this.#brisi(m, prvi);
  }
  /** Zapis ključa ({ start, count }) ali undefined. */
  zapis(key) {
    key = this.#k(key);
    return this.zaklepi.get(key) ?? this.hits.get(key);
  }
  blocked(key) {
    key = this.#k(key);
    const v = this.vTeku.get(key) || 0;
    const m = this.zaklepi.has(key) ? this.zaklepi : this.hits;
    const h = m.get(key);
    if (!h) return v >= this.max;
    if (this.#potekel(h, this.now())) {
      this.#brisi(m, key);
      return v >= this.max;
    }
    return h.count + v >= this.max;
  }
  fail(key) {
    key = this.#k(key);
    const t = this.now();
    if (t - this.pometeno > this.windowMs / 10) this.#pometi(t);
    const m = this.zaklepi.has(key) ? this.zaklepi : this.hits;
    const h = m.get(key);
    if (h && !this.#potekel(h, t)) {
      h.count++;
      if (m === this.hits && h.count >= this.max) {
        this.hits.delete(key);
        this.zaklepi.set(key, h);
      }
      this.#trajno((st, ime) => st.pisi.run(ime, key, h.start, h.count));
      return;
    }
    if (h) m.delete(key); // novo okno: na konec vrstnega reda
    if (this.size >= this.maxKeys) {
      this.#pometi(t, { zaklepi: false });
      while (this.size >= this.maxKeys) this.#izrini();
    }
    const nov = { start: t, count: 1 };
    (nov.count >= this.max ? this.zaklepi : this.hits).set(key, nov);
    this.#trajno((st, ime) => st.pisi.run(ime, key, t, 1));
  }
  reset(key) {
    key = this.#k(key);
    this.hits.delete(key);
    this.zaklepi.delete(key);
    this.#trajno((st, ime) => st.brisi.run(ime, key));
  }
  get size() {
    return this.hits.size + this.zaklepi.size;
  }
}
