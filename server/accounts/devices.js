// Naprave: profil je hkrati odprt samo na eni napravi, menjava profilov je omejena,
// starš vidi, na koliko napravah je bil profil odprt.
import "../env.js";
import { randomToken, sha256, readCookie } from "./auth.js";

// Ime ostane »sm_device« (iz časa prejšnjega imena), da obstoječe naprave obdržijo svoj id (zaklep profila, odklepi).
export const DEVICE_COOKIE = "sm_device";
// 400 dni: več brskalniki (Chrome) ne dovolijo; prej 2 leti (pregled javnih strani 21. 11. 2026, P6). Isti rok v
// public/zasebnost.html (tabela piškotkov) in server/mobile/web-session.js.
export const DEVICE_MAX_AGE = 400 * 86400;
export const CLAIM_IDLE_MS = 30 * 60000; // po 30 minutah nedejavnosti profil prevzame druga naprava brez vprašanja
export const SWAP_DAYS = 30;
// Zapisi »nazadnje viden« (naprava, profil na napravi, zasedenost) največ enkrat na minuto za isti profil in napravo
// (Devices.use). Rok nedejavnosti CLAIM_IDLE_MS se zato lahko izteče do minute prej; seznam naprav kaže čas na minuto.
export const USE_WRITE_MS = 60_000;
const ZADNJI_NAJVEC = 20_000; // ~3 MB
export const deviceWarnLimit = () => Number(process.env.EVKLID_DEVICE_WARN) || 3;

export function deviceLabel(ua = "") {
  const os = /iPhone|iPad/.test(ua) ? (/iPad/.test(ua) ? "iPad" : "iPhone") : /Android/.test(ua) ? "Android" : /Windows/.test(ua) ? "Windows" : /Mac OS/.test(ua) ? "Mac" : /CrOS/.test(ua) ? "Chromebook" : /Linux/.test(ua) ? "Linux" : "Naprava";
  const br = /Edg\//.test(ua) ? "Edge" : /Firefox\//.test(ua) ? "Firefox" : /Chrome\//.test(ua) ? "Chrome" : /Safari\//.test(ua) ? "Safari" : "";
  return br ? `${os} · ${br}` : os;
}

export class Devices {
  constructor(db) {
    this.db = db;
    this.zadnji = new Map(); // id naprave → "id profila|oznaka" zadnjega zapisa v use() (samo za izpust zapisov)
  }

  // Vrne id naprave; ob prvem klicu na tej napravi nastavi piškotek naprave.
  identify(req, res) {
    let token = readCookie(req, DEVICE_COOKIE);
    if (!token || token.length < 20) {
      token = randomToken();
      const secure = req.secure ? "; Secure" : "";
      res.append("Set-Cookie", `${DEVICE_COOKIE}=${token}; Path=/; HttpOnly; SameSite=Lax; Max-Age=${DEVICE_MAX_AGE}${secure}`);
    }
    return sha256(token);
  }

  // req.deviceId za vsako zahtevo (pregled javnih strani 21. 11. 2026, P6): piškotek naprave potrebuje samo prijavljen
  // uporabnik (profil na eni napravi hkrati, odklepi). S sejo (req.parent) ga določimo takoj, kot prej. Brez seje šele, ko
  // ga koda res prebere (prijava, registracija, račun gosta ga preberejo, ko ustvarijo sejo), zato anonimni obiskovalec
  // pristajalne strani, /api/account ali /api/account/prices piškotka ne dobi.
  attach(req, res) {
    if (req.parent) {
      req.deviceId = this.identify(req, res);
      return;
    }
    let id;
    Object.defineProperty(req, "deviceId", {
      configurable: true,
      enumerable: true,
      get: () => (id ??= this.identify(req, res)),
      set: (v) => {
        id = v;
      },
    });
  }

  // Zabeleži uporabo profila na napravi in preveri, ali ga ima trenutno druga naprava.
  // takeover = true: ta naprava prevzame profil (stara se ustavi ob naslednji zahtevi).
  use(studentId, deviceId, label, { takeover = false, now = Date.now() } = {}) {
    const db = this.db;
    const claim = db.prepare("SELECT device_id, last_seen FROM profile_claims WHERE student_id = ?").get(studentId);
    // Skalabilnost (več učencev hkrati): ta klic teče ob vsaki zahtevi profila (tudi ob notranjih klicih strani »/«) in je
    // pisal tri vrstice, vsako v svoji transakciji (~12 % procesorja strežnika pri 100 učencih, meri-razred.mjs). Če ima
    // profil že ta naprava, je bil zadnji zapis te naprave za isti profil z isto oznako in je mlajši od USE_WRITE_MS, se
    // spremeni samo čas »nazadnje«: zapisi počakajo. Preverjanje zasedenosti (zgoraj) teče vedno, zato prevzem druge
    // naprave velja takoj. Menjava profila na napravi (A → B → A) zapiše takoj (zadnji profil naprave, server/mobile/app-link.js).
    const kljuc = `${studentId}|${label}`;
    if (claim && claim.device_id === deviceId && now >= claim.last_seen && now - claim.last_seen < USE_WRITE_MS && this.zadnji.get(deviceId) === kljuc) return { ok: true };
    db.prepare(
      `INSERT INTO devices (id, label) VALUES (?, ?) ON CONFLICT(id) DO UPDATE SET last_seen = datetime('now'), label = excluded.label`,
    ).run(deviceId, label);
    const free = !claim || claim.device_id === deviceId || now - claim.last_seen > CLAIM_IDLE_MS;
    if (!free && !takeover) {
      const other = db.prepare("SELECT label FROM devices WHERE id = ?").get(claim.device_id);
      return { ok: false, other: other?.label || "druga naprava" };
    }
    db.prepare(
      `INSERT INTO profile_claims (student_id, device_id, last_seen) VALUES (?, ?, ?)
       ON CONFLICT(student_id) DO UPDATE SET device_id = excluded.device_id, last_seen = excluded.last_seen`,
    ).run(studentId, deviceId, now);
    db.prepare(
      `INSERT INTO profile_devices (student_id, device_id) VALUES (?, ?)
       ON CONFLICT(student_id, device_id) DO UPDATE SET last_seen = datetime('now')`,
    ).run(studentId, deviceId);
    if (this.zadnji.size >= ZADNJI_NAJVEC) this.zadnji.clear(); // meja pomnilnika; po praznjenju samo en zapis več
    this.zadnji.delete(deviceId);
    this.zadnji.set(deviceId, kljuc);
    return { ok: true };
  }

  // Seznam naprav profila v zadnjih 30 dneh.
  recent(studentId, days = 30) {
    return this.db
      .prepare(
        `SELECT d.label, pd.first_seen, pd.last_seen FROM profile_devices pd JOIN devices d ON d.id = pd.device_id
         WHERE pd.student_id = ? AND pd.last_seen >= datetime('now', ?) ORDER BY pd.last_seen DESC`,
      )
      .all(studentId, `-${days} days`);
  }

  // Odjava profilov z vseh naprav razen te.
  releaseOthers(studentIds, deviceId) {
    const del = this.db.prepare("DELETE FROM profile_claims WHERE student_id = ? AND device_id != ?");
    for (const id of studentIds) del.run(id, deviceId);
  }

  logChange(parentId, kind, studentId) {
    this.db.prepare("INSERT INTO profile_changes (parent_id, kind, student_id) VALUES (?, ?, ?)").run(parentId, kind, studentId);
  }

  // Menjava profila: po izbrisu je dovoljen en nov profil, nato šele po 30 dneh.
  // Vrne null, če je nov profil dovoljen, sicer datum (ISO), od kdaj bo.
  swapBlockedUntil(parentId) {
    const since = `-${SWAP_DAYS} days`;
    const first = this.db
      .prepare(
        "SELECT id, created_at FROM profile_changes WHERE parent_id = ? AND kind = 'deleted' AND created_at >= datetime('now', ?) ORDER BY id LIMIT 1",
      )
      .get(parentId, since);
    if (!first) return null;
    const created = this.db
      .prepare("SELECT COUNT(*) AS n FROM profile_changes WHERE parent_id = ? AND kind = 'created' AND id > ?")
      .get(parentId, first.id).n;
    if (!created) return null;
    const firstDelete = first.created_at;
    return new Date(Date.parse(firstDelete.replace(" ", "T") + "Z") + SWAP_DAYS * 86400000).toISOString();
  }
}
