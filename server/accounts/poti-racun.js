// Poti računov (del mountAccounts v ./index.js): stanje in nastavitve računa, skrbnik, cene, koda, izvoz, izbris, odjava
// od tedenskih poročil.
import { personalDailyQuestions } from "../placila/pravice.js";
import crypto from "node:crypto";
import { BRAND } from "../brand.js";
import { isLocalRequest } from "../pilot/feedback.js";
import express from "express";
import { verifyPassword, sha256, readCookie, clearSessionCookie } from "./auth.js";
import { audit, ensureAuditTable } from "../varnost/dnevnik-dostopov.js";
import { openMessage } from "../db.js";
import { openReport } from "../pilot/reports.js";
import { unseal, openFlag, UNREADABLE } from "../varnost/crypto-polje.js";
import { exportOtherTables } from "../varnost/zasebnost.js";
import { pilotSummary, pilotWtp } from "../pilot/pilot-naloge.js";
import { planByKey, planFor, plansFor, currencyForCountry, REGIONAL_DRAFT, paidActive, SCHOOL_PLANS, GIFT_PRICES, planLevel, levelPlanFor, familyPlanFor, freeDailyQuestions, trialKept, TRIAL_DAYS, REFERRAL_DAYS, PRIVACY_VERSION, GRACE_DAYS } from "./plans.js";
import { predprijavaView, setPredprijava } from "./predprijava.js";
import { isPilotParent, pilotLastDay } from "./pilot-meja.js";
import { esc, ownerCodeEmail, skrbnikKodaEmail } from "./email.js";
import { publicPass, ADULT_TEXT, WITHDRAWAL_TEXT, CREDIT_WITHDRAWAL_TEXT } from "./billing.js";
import { recordSignupTerms, TERMS_VERSION } from "./potrdilo.js";
import { contractsFor } from "../placila/odstop.js";
import { deviceWarnLimit } from "./devices.js";
import { cleanText } from "./settings.js";
import { minAgeOf, ageOn, parseBirthDate, MIN_HOLDER_AGE, SELF_CONSENT_PREFIX } from "./age.js";
import { eraseAccount } from "./izbris.js";
import { zvezekOdprt } from "../zvezek.js";
import { rang, STOPNJE } from "../../public/stopnja.js";
import { guaranteeAdvertised, GUARANTEE } from "../placila/garancija.js";
import { isInviteCode, MIN_CODE, MAX_CODE } from "./vabila.js";
import { norm as normInvite } from "./vabila-kode.js";
import { simplePage } from "../jedro/ni-strani.js";
import { jezikStrani } from "../prevodi/sporocila.js";
import { prevediHtml } from "../prevodi/posta.js";
import { CONSENT_TEXT, SELF_CONSENT_TEXT, PAID } from "./skupno.js";
import { kotOpravilo } from "../proces/opravila.js";

export function namestiRacun(app, ctx) {
  const {
    db, childIds, claimPilotInvite, pilotCaka, getParent, json, guestAllowed, publicParent, children, stripe, mailer, lockable, accountLocks, isMinor,
    noPassword, devLinks, SKRBNIK_KODA_MS, SKRBNIK_POSKUSOV, SKRBNIK_POTRJENO_MS, confirmOwner, accountThrottle, acrossThrottle, ACCT_BLOCKED, env,
    levelOf, specialOf, store, log, accessOf, profileSeats, schools, rightsFor, premiumFor, questionsToday, aiUsage, devices, locks, promo, promoCfg,
    baseUrl, isAdminEmail, invites, pendInvite, inviteLimiter, throttle, update, reauthHooks, guests, recordPilotDeletion, clearPilotLevels, omejitev,
  } = ctx;
  // Objekti plačil nastanejo šele v poti-placila.js (mountBilling ipd.), ki jih sporoči prek ctx.pozni.
  let billing = null, gifts = null, guarantee = null, podari = null;
  ctx.pozni.push((v) => ({ billing, gifts, guarantee, podari } = v));

  // Profili »Zame« (učenec 15+ sam): poročilo ga nagovori neposredno, brez nasvetov za starše.
  // Po prvem stavku (»Profil je moj.«), da stara soglasja ostanejo prepoznana tudi po preimenovanju aplikacije v besedilu.
  const selfPrefix = SELF_CONSENT_PREFIX;
  const selfIds = (parentId) =>
    db.prepare("SELECT student_id FROM consents WHERE parent_id = ? AND substr(text, 1, ?) = ?").all(parentId, selfPrefix.length, selfPrefix).map((r) => r.student_id);
  // Račun ima profile in vsi so »Zame« (soglasje dal učenec sam): zasloni ga nagovorijo kot učenca, ne kot starša.
  function selfOnly(parentId) {
    const ids = childIds(parentId);
    if (!ids.length) return false;
    const own = new Set(selfIds(parentId));
    return ids.every((id) => own.has(id));
  }

  // --- račun ---
  app.get("/api/account/status", (req, res) => {
    let p = req.parent;
    if (p?.pilot_invite_hash && !p.pilot_invite_at && p.email_verified_at && claimPilotInvite(p.id, req)) p = getParent(p.id);
    res.json({
      enabled: true,
      guest_mode: guestAllowed(p),
      logged_in: !!p,
      parent: p ? publicParent(p) : null,
      // Zvezek (server/zvezek.js): vstop pod Jaz se pokaže samo, ko je true (potrjen e-naslov; EVKLID_ZVEZEK_VSEM ali seznam EVKLID_ZVEZEK_EMAILS).
      zvezek: zvezekOdprt(p),
      children: p ? childIds(p.id).length : 0,
      self_only: p ? selfOnly(p.id) : false,
      pilot_pending: pilotCaka(p), // koda vabila čaka na potrditev e-naslova (UX-137)
      billing: stripe.enabled,
      email: mailer.enabled,
      account_lock: p ? lockable(p) : false,
      account_unlocked: p ? !lockable(p) || accountLocks.isUnlocked(p.id, req.deviceId) : false,
    });
  });

  // Star račun brez datuma rojstva ga vpiše enkrat (ob prijavi na odklenjeni napravi ali v zavihku Račun) ali izbere »Pozneje«.
  // Samo lastnik računa (OWNER_ONLY v account-lock.js): otrok na starševi napravi ga ne vpiše namesto starša.
  // Vpisanega datuma ni mogoče spremeniti sam (sicer bi se mladoletni naredil polnoletnega); napako popravi skrbnik
  // s scripts/popravi-datum-rojstva.js (zapis v dnevnik dostopov). Datuma ne beležimo v dnevnik.
  // Mlajši od 18 let: plačila prek staršev (isMinor, pay_link). Mlajši od starosti digitalne privolitve (SI: 15, age.js):
  // datum se shrani, račun deluje naprej, odgovor ima under_age (aplikacija pove, da plačila potekajo prek starša).
  // Zapis je atomski (WHERE birth_date IS NULL): ob dveh hkratnih zahtevkih uspe samo prvi, drugi dobi 409.
  app.post("/api/account/birth-date", json, (req, res) => {
    const p = req.parent;
    if (!p) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (p.is_guest) return res.status(400).json({ error: "Najprej ustvari račun.", guest: true });
    const taken = () => res.status(409).json({ error: "Datum rojstva je že vpisan.", parent: publicParent(getParent(p.id)) });
    if (p.birth_date) return taken();
    const now = new Date().toISOString();
    if (req.body?.later === true) {
      const r = db.prepare("UPDATE parents SET birth_asked_at = ? WHERE id = ? AND birth_date IS NULL").run(now, p.id);
      if (!r.changes) return taken();
      return res.json({ parent: publicParent(getParent(p.id)) });
    }
    const birth = parseBirthDate(req.body?.birth_date);
    const age = birth ? ageOn(birth) : null;
    // Mlajši od 5 let ne more biti imetnik računa (kot birth_year pri profilih): zatipkana letnica, ne pravi datum.
    if (age === null || age < MIN_HOLDER_AGE || age > 120) return res.status(400).json({ error: "Vpiši pravi datum rojstva.", birth_date: true });
    const iso = `${birth.y}-${String(birth.m).padStart(2, "0")}-${String(birth.d).padStart(2, "0")}`;
    const r = db.prepare("UPDATE parents SET birth_date = ?, birth_asked_at = ? WHERE id = ? AND birth_date IS NULL").run(iso, now, p.id);
    if (!r.changes) return taken();
    claimPilotInvite(p.id, req); // čakajoča koda vabila (star račun brez datuma rojstva, N-11): zdaj se porabi ali odpade
    const minAge = minAgeOf(p.country, String(req.headers["cf-ipcountry"] || ""));
    res.json({ parent: publicParent(getParent(p.id)), ...(age < minAge ? { under_age: true, min_age: minAge } : {}) });
  });

  // Enkratna koda za račun brez gesla (Apple): 6 števk na potrjeni e-naslov, velja 10 minut, največ 3 na uro.
  db.exec(`CREATE TABLE IF NOT EXISTS owner_codes (
    parent_id INTEGER PRIMARY KEY REFERENCES parents(id) ON DELETE CASCADE,
    code_hash TEXT NOT NULL,
    expires_at INTEGER NOT NULL
  )`);
  const codeThrottle = omejitev("koda-lastnika", 3, 3600000);
  app.post("/api/account/owner-code", json, async (req, res) => {
    const p = req.parent;
    if (!p) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (!noPassword(p)) return res.status(400).json({ error: "Račun ima geslo." });
    if (!p.email_verified_at || p.is_guest) return res.status(400).json({ error: "E-naslov ni potrjen." });
    if (codeThrottle.blocked(`code${p.id}`)) return res.status(429).json({ error: "Preveč kod. Poskusi čez eno uro." });
    codeThrottle.fail(`code${p.id}`);
    const code = String(crypto.randomInt(0, 1000000)).padStart(6, "0");
    db.prepare("INSERT INTO owner_codes (parent_id, code_hash, expires_at) VALUES (?, ?, ?) ON CONFLICT(parent_id) DO UPDATE SET code_hash = excluded.code_hash, expires_at = excluded.expires_at").run(p.id, sha256(`${p.id}:${code}`), Date.now() + 10 * 60000);
    try {
      await mailer.send({ to: p.email, ...ownerCodeEmail(code) });
    } catch {
      return res.status(502).json({ error: "Kode ni bilo mogoče poslati. Poskusi znova." });
    }
    res.json({ ok: true, ...(devLinks(req, p.email) ? { dev_code: code } : {}) });
  });

  // Točka A9: koda za skrbniški dostop (6 števk na e-naslov skrbnika), največ 3 na uro; potrditev velja 12 ur za to sejo.
  // Meje so v dnevniku dostopov (audit_log), ne v pomnilniku: ponovni zagon strežnika jih ne pobriše.
  // Največ 10 napačnih kod v 24 urah (nato ni nove kode do naslednjega dne): ugibanje ostane brez možnosti.
  const SKRBNIK_NAPAK_DAN = 10;
  ensureAuditTable(db);
  const auditSteje = (parentId, action, okVal, okno) =>
    db.prepare(`SELECT COUNT(*) AS n FROM audit_log WHERE parent_id = ? AND action = ? AND ok = ? AND at >= datetime('now', ?)`).get(parentId, action, okVal, okno).n;
  const skrbnikPrevecNapak = (parentId) => auditSteje(parentId, "admin_code", 0, "-1 day") >= SKRBNIK_NAPAK_DAN;
  app.post("/api/account/skrbnik/koda", json, async (req, res) => {
    const p = req.parent;
    const token = readCookie(req);
    if (!p || !token) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (!req.skrbnikCaka) return res.status(400).json({ error: "Potrditev ni potrebna." });
    if (p.is_guest || !p.email || !p.email_verified_at) return res.status(400).json({ error: "Račun nima potrjenega e-naslova za kodo." });
    // Brez e-pošte (Resend) kode ni mogoče poslati: skrbnik jo izklopi z EVKLID_ADMIN_KODA=0.
    if (!mailer.enabled) return res.status(503).json({ error: "E-pošta ni nastavljena, kode ni mogoče poslati (EVKLID_ADMIN_KODA=0 jo izklopi)." });
    if (skrbnikPrevecNapak(p.id)) return res.status(429).json({ error: "Preveč napačnih kod. Poskusi jutri ali zamenjaj geslo." });
    if (auditSteje(p.id, "admin_code_sent", 1, "-1 hour") >= 3) return res.status(429).json({ error: "Preveč kod. Poskusi čez eno uro." });
    // Zapis pred pošiljanjem: vzporedne zahteve ne morejo preseči meje (pošiljanje je asinhrono).
    audit(db, { req, parentId: p.id, action: "admin_code_sent", ok: true });
    const code = String(crypto.randomInt(0, 1000000)).padStart(6, "0");
    const th = sha256(token);
    db.prepare(
      `INSERT INTO skrbnik_potrditve (token_hash, parent_id, code_hash, code_expires, tries) VALUES (?, ?, ?, ?, 0)
       ON CONFLICT(token_hash) DO UPDATE SET parent_id = excluded.parent_id, code_hash = excluded.code_hash, code_expires = excluded.code_expires, tries = 0`,
    ).run(th, p.id, sha256(`${th}:${code}`), Date.now() + SKRBNIK_KODA_MS);
    // Stare potrditve (potekle in brez veljavne kode) sproti počistimo.
    db.prepare("DELETE FROM skrbnik_potrditve WHERE (potrjeno_do IS NULL OR potrjeno_do < ?) AND (code_expires IS NULL OR code_expires < ?)").run(Date.now(), Date.now());
    try {
      await mailer.send({ to: p.email, ...skrbnikKodaEmail(code) });
    } catch {
      return res.status(502).json({ error: "Kode ni bilo mogoče poslati. Poskusi znova." });
    }
    res.json({ ok: true });
  });
  app.post("/api/account/skrbnik/potrdi", json, (req, res) => {
    const p = req.parent;
    const token = readCookie(req);
    if (!p || !token) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (!req.skrbnikCaka) return res.status(400).json({ error: "Potrditev ni potrebna." });
    if (p.is_guest || !p.email || !p.email_verified_at) return res.status(400).json({ error: "Račun nima potrjenega e-naslova za kodo." });
    // Brez e-pošte (Resend) kode ni mogoče poslati: skrbnik jo izklopi z EVKLID_ADMIN_KODA=0.
    if (!mailer.enabled) return res.status(503).json({ error: "E-pošta ni nastavljena, kode ni mogoče poslati (EVKLID_ADMIN_KODA=0 jo izklopi)." });
    if (skrbnikPrevecNapak(p.id)) return res.status(429).json({ error: "Preveč napačnih kod. Poskusi jutri ali zamenjaj geslo." });
    const th = sha256(token);
    const row = db.prepare("SELECT code_hash, code_expires, tries FROM skrbnik_potrditve WHERE token_hash = ? AND parent_id = ?").get(th, p.id);
    if (!row?.code_hash || row.code_expires < Date.now() || row.tries >= SKRBNIK_POSKUSOV) return res.status(400).json({ error: "Koda je potekla. Pošlji novo." });
    const code = String(req.body?.code ?? "").replace(/\s+/g, "");
    const want = Buffer.from(row.code_hash);
    const got = Buffer.from(sha256(`${th}:${code}`));
    if (!/^\d{6}$/.test(code) || want.length !== got.length || !crypto.timingSafeEqual(want, got)) {
      db.prepare("UPDATE skrbnik_potrditve SET tries = tries + 1 WHERE token_hash = ?").run(th);
      audit(db, { req, parentId: p.id, action: "admin_code", ok: false });
      return res.status(400).json({ error: "Napačna koda." });
    }
    db.prepare("UPDATE skrbnik_potrditve SET code_hash = NULL, code_expires = NULL, tries = 0, potrjeno_do = ? WHERE token_hash = ?").run(Date.now() + SKRBNIK_POTRJENO_MS, th);
    audit(db, { req, parentId: p.id, action: "admin_code", ok: true });
    res.json({ ok: true });
  });

  // Obvestilo o spremenjeni politiki zasebnosti zaprto (»V redu« ali ×): ne pokaže se več do naslednje spremembe.
  // Samo z geslom računa (pasica v zavihku Račun), da obvestila ne zapre otrok na starševi napravi.
  app.post("/api/account/privacy-seen", json, async (req, res) => {
    const p = req.parent;
    if (!p) return res.status(401).json({ error: "Prijavi se.", login: true });
    const ok = await confirmOwner(req);
    if (ok === "throttled") return res.status(429).json({ error: "Preveč poskusov. Poskusi čez eno uro." });
    if (!ok) return res.status(401).json({ error: "Napačno geslo.", password: true });
    db.prepare("UPDATE parents SET privacy_seen = ? WHERE id = ?").run(PRIVACY_VERSION, p.id);
    res.json({ parent: publicParent(getParent(p.id)) });
  });

  // Ponovna potrditev splošnih pogojev ob novi različici (terms_notice): zapis različice in časa v consents (brez
  // dodatnih osebnih podatkov; e-naslov računa kot pri registraciji). Samo imetnik (OWNER_ONLY v account-lock.js).
  app.post("/api/account/terms", json, (req, res) => {
    const p = req.parent;
    if (p.is_guest) return res.status(403).json({ error: "Najprej ustvari račun." });
    if (req.body?.version !== TERMS_VERSION || req.body?.accept !== true) return res.status(409).json({ error: "Pogoji so se medtem spremenili. Osveži stran.", version: TERMS_VERSION });
    recordSignupTerms(db, p.id, p.email);
    res.json({ parent: publicParent(getParent(p.id)) });
  });

  // Odklep računa na tej napravi z geslom računa (zavihek Račun, nov ali izbrisan profil).
  app.post("/api/account/unlock", json, async (req, res) => {
    const p = req.parent;
    if (!lockable(p)) return res.json({ ok: true });
    const key = `${p.id}|${req.ip}`;
    // Tudi meja za ves račun (acct<id>, kot izvoz in geslo profila): z menjavo omrežja se gesla ne da ugibati brez konca.
    if (accountThrottle.blocked(key)) return res.status(429).json({ error: "Preveč napačnih poskusov. Poskusi čez 15 minut." });
    if (acrossThrottle.blocked(`acct${p.id}`)) return res.status(429).json({ error: ACCT_BLOCKED });
    const ok = await verifyPassword(String(req.body?.password || ""), p.password_hash);
    if (!ok) {
      accountThrottle.fail(key);
      acrossThrottle.fail(`acct${p.id}`);
      audit(db, { req, parentId: p.id, action: "account_unlock", ok: false });
      return res.status(401).json({ error: "Napačno geslo." });
    }
    accountThrottle.reset(key);
    accountLocks.unlock(p.id, req.deviceId);
    res.json({ ok: true });
  });

  // Zaklep takoj (ob odhodu iz zavihka Račun).
  app.post("/api/account/lock", (req, res) => {
    accountLocks.lock(req.parent.id, req.deviceId);
    res.json({ ok: true });
  });

  // Država za ceno: Cloudflare (CF-IPCountry), sicer država, shranjena ob registraciji, sicer Slovenija. Naročnina
  // ostane v valuti, v kateri je sklenjena.
  // K-13 (j, 26. 11. 2026, »Evri za vse do zanesljivega vira«): glavo in državo ob registraciji lahko pošlje odjemalec.
  // Regijske cene veljajo samo z EVKLID_ZAUPAJ_CF=1, ki ga nastavi, kdor ima strežnik res za posrednikom Cloudflare
  // (glavo nastavi Cloudflare, izvor sprejema samo od njega). Brez tega je cenik za vse v evrih (slovenske cene).
  const cfZaupanja = env.EVKLID_ZAUPAJ_CF === "1";
  const countryOf = (req, p) => {
    if (!cfZaupanja) return "SI";
    const cf = String(req.headers["cf-ipcountry"] || "").toUpperCase();
    return /^[A-Z]{2}$/.test(cf) && cf !== "XX" && cf !== "T1" ? cf : p?.country || "SI";
  };
  const currencyOf = (req, p) => {
    const sub = p?.sub_plan && planByKey(p.sub_plan);
    return sub?.currency || currencyForCountry(countryOf(req, p));
  };

  // Paket za nakup (j 2026-11-01): en profil po stopnji profila s sedežem (najstarejši profil), 2 ali več profilov
  // Družina; Družina s študentom, če je med profili faks. V regijskih valutah kot doslej (1 ali 2 otroka).
  function planForAccount(parentId, seats, interval, currency = "EUR") {
    const levels = childIds(parentId).map(levelOf);
    const level = seats >= 2 ? (levels.includes("FAKS") ? "FAKS" : "SS") : levels[0] || "OS";
    return planFor(seats, interval, currency, level);
  }

  // Nadgradnja med obdobjem (j 2026-11-01): višja stopnja le z doplačilom razlike za preostanek obdobja (proracija
  // Stripa). En profil: vse višje stopnje; Družina: Družina s študentom. Samo naročnina prek Stripa v evrih.
  function upgradeFor(p) {
    if (!paidActive(p) || (p.sub_provider || "stripe") !== "stripe" || !p.sub_id || !String(p.sub_id).startsWith("sub_")) return null;
    const plan = planByKey(p.sub_plan);
    const level = planLevel(plan);
    if (!level || plan.legacy) return null;
    const options = plan.family
      ? level === "FAKS" ? [] : [familyPlanFor(true, plan.interval)]
      : STOPNJE.filter((l) => rang(l) > rang(level)).map((l) => levelPlanFor(l, plan.interval)).filter((o) => o && o.amount > plan.amount);
    // Višja stopnja po isti ceni (npr. OŠ → SŠ letno 19.–25. 11. 2026, oboje 99 €) ni nadgradnja z doplačilom 0 €: profil za en sedež
    // ima stopnjo odprto že zdaj (pravice.js grace), paket se zamenja ob podaljšanju (billing.js levelChanges).
    return options.length ? { from: plan.key, options: options.map((o) => ({ key: o.key, level: o.level, family: !!o.family, label: o.label, amount: o.amount, interval: o.interval, currency: "EUR" })) } : null;
  }

  const predprijavaCtx = (p) => ({ stripe, minor: isMinor(p), pilot: !!specialOf(p), paid: paidActive(p) });

  function withdrawalOpen(p) {
    try {
      const c = contractsFor(db, p, billing.withdrawalQuote);
      return c.options.length > 0 || !!c.store;
    } catch (err) {
      log.error?.("[evklid] odstop (seznam pogodb):", err.message);
      return false;
    }
  }
  function accountView(req, p) {
    const access = accessOf(p);
    // Skrbniški podatki po seji (req.parent), ne po vrstici v bazi: p je pogosto sveže prebran (is_admin = 1 v bazi).
    const admin = !!req.parent?.is_admin && req.parent.id === p.id;
    const rewards = db.prepare("SELECT COUNT(*) AS n FROM referral_rewards WHERE referrer_id = ?").get(p.id).n;
    const special = specialOf(p);
    return {
      parent: { ...publicParent(p), is_admin: admin },
      access,
      // AUDIT-202: ali blagajna zdaj prenese preostanek preizkusa (isti prag kot /api/billing/checkout); Račun obljubi le takrat.
      trial_kept: access.tier === "trial" ? trialKept(p) : null,
      // Vsi profili so »Zame« (dijak ali študent sam): Račun brez besedil za starše (ovire na telefonu 2026-11-18).
      self_only: selfOnly(p.id),
      // Pilot: poln paket brezplačno do zadnjega dne pilota (LLLL-MM-DD); lastnik: brez meje (public/account.js planText).
      pilot: special ? { kind: special, last_day: special === "pilot" ? pilotLastDay() : null, profiles: profileSeats(p) } : null,
      free_daily_questions: freeDailyQuestions(),
      // Osebno ob šolski licenci: ponudi se, ko ima vsaj en otrok šolsko licenco (samo v evrih).
      school_plans: childIds(p.id).some((id) => schools.hasLicence(id)) && currencyOf(req, p) === "EUR" ? SCHOOL_PLANS : [],
      gifts: gifts ? gifts.listFor(p.id) : [],
      // V pilotu brez nakupa darilne kode in brez »Podari Evklid« (j 2026-11-10); strežnik nakup zavrne (409).
      gift_buy: !isPilotParent(p),
      guarantee: guarantee ? guarantee.viewFor(p) : null,
      podari: podari && !isPilotParent(p) ? podari.stats() : null,
      // Darilna koda po letni ceni stopnje (99 / 129 / 199 €).
      gift_prices: GIFT_PRICES,
      gift_price: GIFT_PRICES.OS,
      // Stopnja profila s sedežem (cena paketa za en profil) in ali je Družina na izbiro (vsaj 2 profila).
      plan_level: childIds(p.id).map(levelOf)[0] || "OS",
      family_ok: childIds(p.id).length >= 2,
      // Nadgradnja na višjo stopnjo med obdobjem (doplačilo razlike) in čakajoča nova cena ob podaljšanju.
      upgrade: upgradeFor(p),
      pending_change: billing?.pendingChange(p) || null,
      children: children(p.id).map((c) => ({
        id: c.id,
        name: c.name,
        birth_year: c.birth_year,
        level: levelOf(c.id),
        // V pilotu brez oznake »stopnja zaklenjena« (j 2026-11-10); zaklep stopnje pilota še velja (pilotLock).
        level_locked: rightsFor(c.id).personalTier !== "pilot" && rightsFor(c.id).levelLocked,
        premium: premiumFor(c.id),
        school: rightsFor(c.id).school,
        pass: publicPass(billing?.passes.latestFor(c.id)),
        questions_today: questionsToday(c.id),
        ai_month: aiUsage.studentMonth(c.id),
        devices: devices.recent(c.id),
        has_password: locks.hasPassword(c.id),
        pilot: pilotSummary(db, c.id), // naloge za pilot: član? koliko fotografij je shranjenih (server/pilot/pilot-naloge.js)
      })),
      // Pilot: vprašanje »Ali bi za Evklid plačali?« 14 dni po začetku (samo polnoleten imetnik, server/pilot/pilot-ucinek.js).
      pilot_wtp: pilotWtp(db, p),
      // Predprijava na naročnino (server/accounts/predprijava.js): null = ne ponudi, sicer { on }.
      predprijava: predprijavaView(p, predprijavaCtx(p)),
      max_children: profileSeats(p),
      device_warn_limit: deviceWarnLimit(),
      swap_blocked_until: devices.swapBlockedUntil(p.id),
      // Paketi v valuti, za evre s stopnjo (level) in družinska paketa (family); stari paketi so v planByKey.
      plans: plansFor(currencyOf(req, p)),
      currency: currencyOf(req, p),
      prices_draft: REGIONAL_DRAFT && currencyOf(req, p) !== "EUR",
      billing: stripe.enabled,
      email: mailer.enabled,
      promo: {
        redeemed: !!db.prepare("SELECT 1 FROM promo_redemptions WHERE parent_id = ?").get(p.id),
        available: promo.anyActive(),
        seats: promo.termsOf(p.id).seats,
        ...(admin && promoCfg.code ? { admin: { ...promo.stats(), url: `${baseUrl(req)}/?koda=${promoCfg.code}` } } : {}),
        ...(admin ? { codes: promo.list(), base_url: `${baseUrl(req)}/?koda=` } : {}),
      },
      ...(admin && isAdminEmail(p) ? { guest_invite: true } : {}),
      ...(admin
        ? { billing_events: db.prepare("SELECT id, type, received_at, processed_at, error FROM billing_events ORDER BY received_at DESC, rowid DESC LIMIT 10").all() }
        : {}),
      // Točka A9: skrbnik mora to sejo še potrditi s kodo na e-pošto (public/account.js skrbnikBox).
      ...(req.skrbnikCaka ? { skrbnik_potrditev: true } : {}),
      consents: { adult: ADULT_TEXT, withdrawal: WITHDRAWAL_TEXT, credit_withdrawal: CREDIT_WITHDRAWAL_TEXT },
      // Funkcija za odstop (ZVPot-1A): povezava v zavihku Račun, dokler je kaka pogodba v roku 14 dni (ali nakup v trgovini).
      withdrawal_open: !!billing && withdrawalOpen(p),
      terms_version: TERMS_VERSION,
      grace_days: GRACE_DAYS,
      referral: { code: p.referral_code, url: `${baseUrl(req)}/?ref=${p.referral_code}`, rewards, days: REFERRAL_DAYS },
      consent_text: CONSENT_TEXT,
      consent_self: SELF_CONSENT_TEXT,
      consent_age: minAgeOf(p.country), // od te starosti dijak ali študent soglaša sam (kot POST /api/students)
    };
  }

  app.get("/api/account", (req, res) => res.json(accountView(req, req.parent)));

  // Lastnik (EVKLID_ADMIN_EMAILS s potrjenim e-naslovom) ustvari povezavo za uporabo brez e-naslova.
  // Žeton je v odgovoru samo enkrat; v bazi je le njegov sha256.
  app.post("/api/admin/guest-invite", (req, res) => {
    if (!req.parent?.is_admin || !isAdminEmail(req.parent)) return res.status(403).json({ error: "Samo za lastnika." });
    const inv = invites.create(req.parent.id);
    res.status(201).json({ url: `${baseUrl(req)}/?gost=${inv.token}`, expires_at: inv.expires_at, max_uses: inv.max_uses });
  });

  // Točka 1.4: koliko posrednikov je pred strežnikom (Render, Cloudflare)? `trust proxy` (zgoraj) določa, kateri
  // naslov iz X-Forwarded-For Express vzame za req.ip, na katerem temeljijo vse omejitve poskusov po IP.
  // Skrbnik tu vidi, kaj strežnik dejansko prejme; vrednost trust proxy se spremeni šele po potrditvi lastnika.
  app.get("/api/admin/omrezje", (req, res) => {
    if (!req.parent?.is_admin) return res.status(403).json({ error: "Samo za skrbnika." });
    const xff = String(req.headers["x-forwarded-for"] || "");
    const chain = xff.split(",").map((x) => x.trim()).filter(Boolean);
    res.json({
      trust_proxy: app.get("trust proxy"),
      ip: req.ip,
      ips: req.ips,
      x_forwarded_for: xff || null,
      skokov_v_x_forwarded_for: chain.length,
      neposredni_naslov: req.socket.remoteAddress || null,
      cf_connecting_ip: req.headers["cf-connecting-ip"] || null,
      x_real_ip: req.headers["x-real-ip"] || null,
      x_forwarded_proto: req.headers["x-forwarded-proto"] || null,
    });
  });

  // Cene in preizkus za stran za starše (starsi.html), brez prijave.
  // Isti podatki gredo tudi v pristajalno stran, ki jo strežnik pošlje že izrisano (server/jedro/pristajalna-takoj.js).
  // Prijavljen račun (#759): valuta kot povezava za plačilo (pay-link, currencyOf računa), da se cena na kartici ob meji
  // ujema s ceno na placaj.html; brez računa iz ?country= ali države zahteve.
  const pricesFor = (req, countryParam) => {
    const country = String(countryParam || "").toUpperCase();
    const own = req.parent && !req.parent.is_guest ? req.parent : null;
    const currency = currencyOf(req, own || (/^[A-Z]{2}$/.test(country) ? { country } : null));
    // Garancija na pristajalni strani: samo ob vklopljenem stikalu in živih plačilih (garancija.js guaranteeAdvertised),
    // samo pri cenah v evrih (garancija velja za slovensko lestvico ocen 1–5).
    const guarantee = currency === "EUR" && guaranteeAdvertised(stripe) ? { weeks: GUARANTEE.weeks, min_days: GUARANTEE.minDays, enroll_days: GUARANTEE.enrollDays } : null;
    return { currency, plans: plansFor(currency), trial_days: TRIAL_DAYS, free_daily_questions: freeDailyQuestions(), paid_daily_questions: { OS: personalDailyQuestions("OS"), SS: personalDailyQuestions("SS"), FAKS: personalDailyQuestions("FAKS") }, min_age: minAgeOf(String(req.headers["cf-ipcountry"] || ""), country), ...(guarantee ? { guarantee } : {}) };
  };
  app.get("/api/account/prices", (req, res) => res.json(pricesFor(req, req.query.country)));

  // Koda vabila v pilot v Računu in na strani /vabilo (AUDIT-138, j 1. 12. 2026 »Dovoli v Računu«): prijavljen račun brez
  // pilota se vključi s kodo po istih pravilih kot registracija s kodo (pendInvite, claimPilotInvite; dnevnik
  // pilot_invite_*). Potrjen in polnoleten račun je član takoj, nepotrjen ob potrditvi, star račun brez datuma rojstva,
  // ko ga vpiše. Član pilota kode ne porabi; račun, ki ga je skrbnik odstranil ali mu je bila koda umaknjena, se s kodo
  // ne vrne. Napačna koda šteje v omejevalnik /api/vabilo (inviteLimiter) in v mejo računa (throttle, spodaj).
  // Vrne null, če koda ni koda vabila (naprej kot aktivacijska koda). Omejevalnik preveri klicatelj (pot promo).
  function joinPilotByCode(req, res, code, key) {
    const p = req.parent;
    if (!isInviteCode(code)) {
      inviteLimiter.fail(req.ip);
      return null;
    }
    const view = (invite, fresh = getParent(p.id)) => res.json({ ...accountView(req, fresh), invite, do: pilotLastDay() });
    if (isPilotParent(p)) return view("member", p);
    if (p.pilot_invite_at) {
      audit(db, { req, parentId: p.id, action: "pilot_invite_removed", ok: false });
      return res.status(409).json({ error: "Ta račun ni več v pilotu, zato se s kodo ne more vključiti znova.", invite: "removed" });
    }
    const r = pendInvite(req, p.id, code);
    if (r === "ended") return res.status(400).json({ error: "Pilot je že končan, zato koda vabila ne velja več.", invite: "ended" });
    if (r === "minor") return res.status(400).json({ error: "Pilot je samo za polnoletne (od 18 let).", invite: "minor" });
    if (r !== "pending") {
      throttle.fail(key);
      return res.status(400).json({ error: "Ta koda vabila je že porabljena.", invite: "used" });
    }
    claimPilotInvite(p.id, req);
    const fresh = getParent(p.id);
    if (fresh.pilot_invite_at) return view("joined", fresh);
    // Koda je medtem odpadla (porabil jo je drug račun, umaknjena): kot porabljena.
    if (!fresh.pilot_invite_hash) return res.status(400).json({ error: "Ta koda vabila je že porabljena.", invite: "used" });
    return view(fresh.email_verified_at ? "birth" : "pending", fresh);
  }

  app.post("/api/account/promo", json, (req, res) => {
    if (req.parent.is_guest) return res.status(403).json({ error: "Najprej ustvari račun." });
    const key = `promo|${req.parent.id}`;
    if (throttle.blocked(key)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez 15 minut." });
    const code = typeof req.body?.code === "string" ? req.body.code.trim() : "";
    // Koda vabila (8–64 znakov, ni darilna ne veljavna aktivacijska koda; oblike se prekrivajo kot pri signupCodeKind).
    const len = normInvite(code).length;
    const inviteShaped = len >= MIN_CODE && len <= MAX_CODE && !gifts?.isGift(code);
    // Omejevalnik vabil se preveri pred promo.exists, sicer bi blokiran IP ločil obstoječo aktivacijsko kodo (gre mimo)
    // od neobstoječe (429) brez meje računa. Ob blokadi se poti vabila ne preverja; koda gre naprej kot aktivacijska z
    // enakim odgovorom kot pred AUDIT-138 (veljavna se porabi, napačna šteje v mejo računa), le napaka je 429.
    const stop = inviteShaped ? inviteLimiter.blocked(req.ip) : null;
    const stopped = () => {
      throttle.fail(key);
      if (stop === "global") return res.status(429).json({ error: "Kode zdaj ne moremo preveriti. Poskusi znova pozneje.", busy: true });
      return res.status(429).json({ error: "Preveč poskusov. Poskusi čez 15 minut.", tooMany: true });
    };
    if (inviteShaped && !stop && !promo.exists(code)) {
      const sent = joinPilotByCode(req, res, code, key);
      if (sent) return sent;
    }
    // Aktivacijska in darilna koda šele po potrditvi e-naslova (#747; prej UNVERIFIED_BLOCKED). Nepotrjen račun ob
    // blokadi dobi 429 za vsako kodo (obstoječo ali ne), ker je koda lahko koda vabila.
    if (!req.parent.email_verified_at) return stop ? stopped() : res.status(403).json({ error: "Najprej potrdi e-naslov (povezava je v e-pošti).", verify: true });
    // Darilna koda (DAR-XXXX-XXXX) ima svoja pravila (server/placila/darila.js).
    const r = gifts?.isGift(req.body?.code) ? gifts.redeem(req.parent, req.body?.code) : promo.redeem(req.parent, req.body?.code);
    if (r.error) {
      if (stop) return stopped();
      throttle.fail(key);
      return res.status(r.exhausted ? 410 : 400).json({ error: r.error });
    }
    // Darilo med preizkusom ali kodo začne teči pozneje, zato je datum v odgovoru (access je lahko še trial).
    res.json({ ...accountView(req, getParent(req.parent.id)), ...(r.gift ? { gift_until: r.until } : {}) });
  });

  // Na računalniku, kjer teče strežnik: »ta račun je moj«, da števec porabe vidim tudi na telefonu.
  app.post("/api/usage/claim", (req, res) => {
    if (!isLocalRequest(req)) return res.status(403).json({ error: "Samo na računalniku, kjer teče Evklid." });
    db.prepare("UPDATE parents SET is_admin = 1 WHERE id = ?").run(req.parent.id);
    res.json({ ok: true });
  });

  app.put("/api/account", json, (req, res) => {
    const p = req.parent;
    const fields = {};
    if (req.body?.name !== undefined) fields.name = cleanText(req.body.name, 60);
    if (req.body?.weekly_email !== undefined) fields.weekly_email = req.body.weekly_email ? 1 : 0;
    if (req.body?.predprijava !== undefined && !setPredprijava(db, p, req.body.predprijava === true, predprijavaCtx(p)))
      return res.status(409).json({ error: "Obvestilo o naročnini za ta račun ni na voljo." });
    if (Object.keys(fields).length) update(p.id, fields);
    res.json(accountView(req, getParent(p.id)));
  });

  // Izvoz vseh podatkov (GDPR čl. 15 in 20).
  // Prenos vseh podatkov: s seje računa, ki si jo delijo profili na napravi, zato z geslom računa
  // (sicer bi brat prebral pogovore zaklenjenega sestrinega profila). Gost gesla nima. Račun brez gesla (prijava
  // z Apple) se potrdi z novo prijavo pri Applu (reauthHooks, kot izbris), sicer izvoza nikoli ne bi mogel.
  app.post("/api/account/export", json, kotOpravilo("izvoz podatkov", async (req, res) => {
    const p = req.parent;
    const key = `export${p.id}|${req.ip}`;
    if (throttle.blocked(key)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez 15 minut." });
    if (acrossThrottle.blocked(`acct${p.id}`)) return res.status(429).json({ error: ACCT_BLOCKED });
    const reauth = async () => {
      for (const fn of reauthHooks) if (await fn(req, p, { revoke: false })) return true;
      return false;
    };
    if (!p.is_guest && !(await verifyPassword(String(req.body?.password || ""), p.password_hash)) && !(await reauth())) {
      throttle.fail(key);
      acrossThrottle.fail(`acct${p.id}`);
      audit(db, { req, parentId: p.id, action: "export", ok: false });
      return res.status(401).json({ error: "Napačno geslo." });
    }
    audit(db, { req, parentId: p.id, action: "export" });
    const parent = { ...p };
    for (const k of ["password_hash", "verify_token_hash", "verify_expires_at", "reset_token_hash", "reset_expires_at", "unsubscribe_token", "store_account_token", "pilot_invite_hash"]) delete parent[k];
    const q = (sql, ...a) => db.prepare(sql).all(...a);
    const data = {
      exported_at: new Date().toISOString(),
      parent,
      consents: q("SELECT * FROM consents WHERE parent_id = ?", p.id),
      children: children(p.id).map((c) => ({
        ...c,
        vir: db.prepare("SELECT vir FROM students WHERE id = ?").get(c.id)?.vir ?? null, // od kod je profil prišel (server/pilot/rast.js)
        conversations: store.listConversations(c.id).map((conv) => ({
          ...conv,
          // Šifrirana besedila (server/varnost/crypto-polje.js) gredo v izvoz odšifrirana.
          messages: q("SELECT role, display_text, has_image > 0 AS has_image, created_at FROM messages WHERE conversation_id = ? ORDER BY id", conv.id).map((m) => {
            const { display_text, ...rest } = openMessage(m);
            return { role: rest.role, text: display_text, has_image: rest.has_image, created_at: rest.created_at };
          }),
          // Sprotni povzetek starejšega dela pogovora (server/instruktor/povzetek.js), ki ga vidi le inštruktor.
          summary: store.getSummary(conv.id)?.text || null,
        })),
        // Oznaka (stiska, nevarna vsebina …) je šifrirana (crypto-polje.js sealFlag): v izvoz gre odšifrirana.
        events: q("SELECT subject, topic, topic_id, error, mode, flag, created_at FROM events WHERE student_id = ?", c.id).map((e) => ({ ...e, flag: openFlag(e.flag, UNREADABLE) })),
        // Šibke točke iz iger, učbenika, pol, kartic in kviza (server/napredek/weaknesses.js): dnevne vsote po temi.
        weak_points: q("SELECT day, source, topic_id, subject, topic, n, wrong FROM skill_results WHERE student_id = ?", c.id),
        weak_points_seen: q("SELECT item, created_at FROM skill_seen WHERE student_id = ?", c.id),
        topics: q("SELECT * FROM topic_state WHERE student_id = ?", c.id),
        tasks: q("SELECT topic_id, mode, level, attempts, hint_used, solved, first_try_correct, last_answer, created_at, answered_at FROM tasks WHERE student_id = ?", c.id),
        xp: q("SELECT amount, reason, created_at FROM xp_events WHERE student_id = ?", c.id),
        // Prijave napak (server/pilot/reports.js): tudi opomba učenca so njegovi podatki.
        reports: q("SELECT message_id, reason, note, question, answer, device, created_at FROM message_reports WHERE student_id = ?", c.id).map(openReport),
        lesson_reports: (() => {
          try {
            return q("SELECT kind, topic_id, step, reason, note, created_at FROM bug_reports WHERE student_id = ? AND kind = 'lesson'", c.id).map((r) => ({ ...r, note: unseal(r.note) }));
          } catch {
            return [];
          }
        })(),
        flashcards: (() => {
          try {
            return q("SELECT front, back, subject, topic, source, box, due, reviews, verified, zapisek_id, checked, created_at FROM flashcards WHERE student_id = ?", c.id).map((f) => ({ ...f, front: unseal(f.front), back: unseal(f.back) }));
          } catch {
            return [];
          }
        })(),
        // Naloge za člane pilota (server/pilot/pilot-naloge.js): ocene, opombe, anketa; sama fotografija (če je shranjena) je v data.other.pilot_photos.
        // Vsak del posebej (docs/izbris-izvoz.md, najdba 3): manjkajoča tabela ali ena pokvarjena vrstica ne skrije ostalega.
        pilot: (() => {
          const del = (fn) => {
            try {
              return fn();
            } catch {
              return [];
            }
          };
          const seznam = (v) => {
            const t = unseal(v, "[]") || "[]";
            try {
              return JSON.parse(t);
            } catch {
              return t; // ni JSON: izvoz dobi besedilo, kot je shranjeno
            }
          };
          return {
            scans: del(() =>
              q("SELECT s.cond, s.ok, s.note, s.problems, s.created_at, (p.scan_id IS NOT NULL) AS photo_saved, p.created_at AS photo_at FROM pilot_scans s LEFT JOIN pilot_photos p ON p.scan_id = s.id WHERE s.student_id = ?", c.id).map(
                (r) => ({ ...r, note: unseal(r.note), problems: r.problems ? seznam(r.problems) : [] }),
              ),
            ),
            features: del(() => q("SELECT feature, ok, note, created_at FROM pilot_features WHERE student_id = ?", c.id).map((r) => ({ ...r, note: unseal(r.note) }))),
            survey: del(() => q("SELECT answers, created_at FROM pilot_survey WHERE student_id = ?", c.id)),
          };
        })(),
        // Mnenja člana pilota (server/pilot/pilot-mnenja.js): ocena, besedili, razred ali letnik in dovoljenje za objavo.
        pilot_opinions: (() => {
          try {
            return q("SELECT label, stars, liked, bothers, grade, publish, consent, lang, created_at FROM pilot_mnenja WHERE student_id = ?", c.id).map((r) => ({ ...r, liked: unseal(r.liked), bothers: unseal(r.bothers) }));
          } catch {
            return [];
          }
        })(),
        // Igre (server/igre/games.js, server/igre/daily-puzzle.js); tabele morda še ne obstajajo.
        games: Object.fromEntries(
          [
            ["scores", "SELECT game, best, plays, tier, correct, wrong, cleared, updated_at FROM game_scores WHERE student_id = ?"],
            ["ratings", "SELECT engine, up, updated_at FROM game_ratings WHERE student_id = ?"],
            ["wishes", "SELECT week, genre FROM game_wishes WHERE student_id = ?"],
            ["unlocks", "SELECT concept, created_at FROM game_unlocks WHERE student_id = ?"],
            ["days", "SELECT day, plays, returns, pending, last_end FROM game_days WHERE student_id = ?"],
            ["concept_days", "SELECT day, concept, weak, correct, wrong FROM game_concept_days WHERE student_id = ?"],
            // Vzdevek na lestvicah (tudi pri dnevni uganki), lige, avatar in kovanci.
            ["league_profile", "SELECT nickname, tier, created_at FROM league_profiles WHERE student_id = ?"],
            ["leagues", "SELECT week, final_rank, final_xp, outcome FROM league_members WHERE student_id = ?"],
            ["avatar", "SELECT equipped FROM avatar_state WHERE student_id = ?"],
            ["avatar_items", "SELECT item, bought_at FROM avatar_items WHERE student_id = ?"],
            ["coins", "SELECT amount, reason, created_at FROM coin_events WHERE student_id = ?"],
            ["daily_puzzle", "SELECT day, level, started_at, finished_at, hints, wrong, solved, time_ms, total_ms FROM daily_puzzle WHERE student_id = ?"],
          ].map(([k, sql]) => {
            try {
              return [k, q(sql, c.id)];
            } catch {
              return [k, []];
            }
          }),
        ),
        schedule: (() => {
          try {
            const r = db.prepare("SELECT data FROM schedules WHERE student_id = ?").get(c.id);
            return r ? JSON.parse(unseal(r.data)) : null;
          } catch {
            return null; // tabela urnikov še ne obstaja
          }
        })(),
        // Vse prijave napak (lekcija, aplikacija, naloga …), ne samo lekcije.
        bug_reports: (() => {
          try {
            return q("SELECT kind, topic_id, step, reason, note, context, created_at FROM bug_reports WHERE student_id = ?", c.id).map((r) => ({ ...r, note: unseal(r.note), context: unseal(r.context) }));
          } catch {
            return [];
          }
        })(),
        // Mnenja in pogovor za povratne informacije (server/pilot/feedback.js).
        feedback: (() => {
          try {
            return q("SELECT kind, name, ratings, recommend, good, bad, ideas, interview, lang, device, screen, created_at FROM feedback WHERE student_id = ?", c.id).map((f) => ({
              ...f,
              name: unseal(f.name),
              good: unseal(f.good),
              bad: unseal(f.bad),
              ideas: unseal(f.ideas),
              interview: unseal(f.interview),
            }));
          } catch {
            return [];
          }
        })(),
      })),
    };
    // Vse ostale tabele z vrsticami računa ali profilov (server/varnost/zasebnost.js exportOtherTables): nove tabele niso izpuščene.
    // Zgodovina skenerja in neposlani odgovori so samo na napravi: doda jih aplikacija ob prenosu (public/offline.js deviceData).
    data.other = exportOtherTables(db, { parentId: p.id, studentIds: data.children.map((c) => c.id), skip: EXPORTED_TABLES });
    res.set("Content-Disposition", 'attachment; filename="evklid-podatki.json"');
    res.json(data);
  }));

  // Tabele, ki jih izvoz zgoraj zajame posebej (ostale doda exportOtherTables).
  const EXPORTED_TABLES = [
    "consents", "conversations", "messages", "conversation_summaries", "events", "skill_results", "skill_seen", "topic_state", "tasks", "xp_events",
    "message_reports", "bug_reports", "flashcards", "game_scores", "game_ratings", "game_wishes", "game_unlocks", "game_days", "game_concept_days",
    "league_profiles", "league_members", "avatar_state", "avatar_items", "coin_events", "daily_puzzle", "schedules", "feedback",
    // Naloge pilota: ocene, opombe in anketa zgoraj (data.children[].pilot); fotografija in nagrade v data.other.
    "pilot_scans", "pilot_features", "pilot_survey",
    "pilot_mnenja",
  ];

  // Izbris računa z vsemi otroki in pogovori (GDPR čl. 17).
  app.delete("/api/account", json, kotOpravilo("izbris računa", async (req, res) => {
    const p = req.parent;
    // Brez gesla (račun s prijavo z Apple): potrditev z novo prijavo pri Applu (server/mobile).
    const reauth = async () => {
      for (const fn of reauthHooks) if (await fn(req, p, { revoke: true })) return true;
      return false;
    };
    const delKey = `delete${p.id}`;
    if (acrossThrottle.blocked(delKey)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez eno uro." });
    if (!p.is_guest && !(await verifyPassword(String(req.body?.password || ""), p.password_hash)) && !(await reauth())) {
      acrossThrottle.fail(delKey);
      audit(db, { req, parentId: p.id, action: "account_delete", ok: false });
      return res.status(401).json({ error: "Napačno geslo." });
    }
    // Naročnino iz App Store ali Google Play prekliče uporabnik v trgovini; Stripe je ne pozna.
    if (stripe.enabled && p.sub_id && PAID.has(p.sub_status) && (!p.sub_provider || p.sub_provider === "stripe")) {
      try {
        await stripe.request("DELETE", `/subscriptions/${p.sub_id}`);
      } catch (err) {
        log.error?.("[evklid] preklic naročnine ni uspel:", err.message);
        return res.status(502).json({ error: "Naročnine ni bilo mogoče preklicati. Poskusi znova ali jo prekliči z gumbom »Upravljaj naročnino in račune«." });
      }
    }
    // Zapis pilota in izbris v eni transakciji (pregled #477 B3 P3-3): če izbris pade, zapis pilot_prej_* ne ostane.
    // Poraba gosta in nepotrjenega računa ostane šteta za omrežje (server/accounts/izbris.js).
    audit(db, { req, parentId: p.id, action: "account_delete" });
    const stranka = stripeCustomerToForget(p); // pred izbrisom: odstop od pogodbe izgubi parent_id
    // Dnevnik dostopov ostane brez povezave na izbrisani račun (brez e-naslova).
    eraseAccount(db, p.id, { guests, transaction: true, log, before: () => (recordPilotDeletion(p), clearPilotLevels(p.id)) });
    clearSessionCookie(req, res);
    res.json({ ok: true });
    forgetStripeCustomer(stranka);
  }));

  // Po izbrisu računa izbrišemo še stranko v Stripu (e-naslov, ime, metapodatki), v ozadju: napaka izbrisa ne ustavi.
  // Plačila, vračila in spori ostanejo v Stripu (vezani na plačilo, ne na stranko), zato ročno vračilo po izbrisu še
  // gre. Izjema: odprt odstop od pogodbe ali zahtevek garancije (vračilo še ni končano) ali stranka, ki jo uporablja še drug račun: takrat
  // stranka ostane, skrbnik jo izbriše ročno po zaključku (docs/izbris-izvoz.md).
  function stripeCustomerToForget(p) {
    const cus = p?.stripe_customer_id;
    if (!stripe.enabled || !cus) return null;
    try {
      const odprt = db
        .prepare("SELECT id FROM withdrawals WHERE parent_id = ? AND (status IN ('received', 'processing', 'failed') OR refunds LIKE '%\"pending\"%') LIMIT 1")
        .get(p.id);
      if (odprt) {
        // Notranji številki (brez e-naslova in id-ja stranke): stranko skrbnik najde v Stripu po metapodatku parent_id.
        log.error?.(`[evklid] stranka v Stripu za izbrisani račun ${p.id} ni izbrisana: odprt odstop od pogodbe ${odprt.id} (izbriši jo ročno po zaključku)`);
        return null;
      }
    } catch (err) {
      if (!/no such table/.test(String(err.message))) return null; // ne vemo, ali je odstop odprt: stranka ostane
    }
    // Enako zahtevek garancije, o katerem skrbnik še ni odločil (vračilo morda še pride; server/placila/garancija.js).
    try {
      const g = db.prepare("SELECT id FROM guarantees WHERE parent_id = ? AND status = 'claimed'").get(p.id);
      if (g) {
        log.error?.(`[evklid] stranka v Stripu za izbrisani račun ${p.id} ni izbrisana: odprt zahtevek garancije ${g.id} (izbriši jo ročno po zaključku)`);
        return null;
      }
    } catch (err) {
      if (!/no such table/.test(String(err.message))) return null;
    }
    return { cus, parentId: p.id };
  }
  function forgetStripeCustomer(x) {
    if (!x) return;
    if (db.prepare("SELECT 1 FROM parents WHERE stripe_customer_id = ? AND id != ?").get(x.cus, x.parentId)) {
      log.info?.(`[evklid] stranka v Stripu za izbrisani račun ${x.parentId} ostane: uporablja jo še drug račun`);
      return;
    }
    stripe.request("DELETE", `/customers/${encodeURIComponent(x.cus)}`).catch((err) => {
      if (err.status === 404) return; // stranke ni več (izbrisana v Stripu ročno ali z drugim klicem)
      // Brez id-ja stranke in besedila Stripa (lahko vsebuje e-naslov): koda in notranja številka izbrisanega računa
      // (v Stripu metapodatek parent_id stranke).
      log.error?.(`[evklid] stranke v Stripu za izbrisani račun ${x.parentId} ni bilo mogoče izbrisati (${err.status || "omrežje"}${err.stripe?.code ? ` ${err.stripe.code}` : ""}); izbriši jo ročno`);
    });
  }

  // Odjava od tedenskih poročil (pregled javnih strani 21. 11. 2026, P7). GET samo pokaže stran z gumbom: varnostni
  // pregledovalniki pošte (Outlook Safe Links, Mimecast …) povezave v sporočilih odpirajo sami in bi starša odjavili brez
  // klika. Odjavi šele POST: gumb na strani ali odjava z enim klikom iz programa za pošto (RFC 8058, glavi
  // List-Unsubscribe in List-Unsubscribe-Post v reportFor). Žeton je v naslovu (?token=), pri gumbu tudi v telesu.
  const unsubForm = express.urlencoded({ extended: false, limit: "2kb" });
  const unsubParent = (token) => (/^[\w-]{1,200}$/.test(token) ? db.prepare("SELECT id, weekly_email FROM parents WHERE unsubscribe_token = ?").get(token) : null);
  const unsubPage = (res, status, title, body) =>
    res
      .status(status)
      .set({ "Cache-Control": "no-store", "Referrer-Policy": "no-referrer" })
      .type("html")
      .send(jezikStrani(res.req) === "en" ? prevediHtml(simplePage({ title, body })) : simplePage({ title, body }));
  const unsubDone = (res) =>
    unsubPage(res, 200, "Odjava je uspela", `<p>Tedenskih poročil ne boste več prejemali.</p><p class="muted">Znova jih vklopite v zavihku Račun.</p><a class="link" href="/">Odpri ${esc(BRAND.name)}</a>`);
  const unsubBad = (res) => unsubPage(res, 404, "Povezava ni veljavna", `<p>Ta povezava za odjavo ne velja več.</p><p class="muted">Tedenska poročila izklopite v zavihku Račun.</p><a class="link" href="/">Odpri ${esc(BRAND.name)}</a>`);
  app.get("/api/account/unsubscribe", (req, res) => {
    const token = String(req.query.token || "");
    const p = unsubParent(token);
    if (!p) return unsubBad(res);
    if (!p.weekly_email) return unsubDone(res);
    unsubPage(
      res,
      200,
      "Odjava od tedenskih poročil",
      `<p>Se želite odjaviti od tedenskega poročila o učenju, ki vam ga pošiljamo po e‑pošti?</p>
<form method="post" action="/api/account/unsubscribe?token=${encodeURIComponent(token)}"><input type="hidden" name="token" value="${esc(token)}"><button class="btn" type="submit">Odjavi me</button></form>
<a class="link" href="/">Ne, odpri ${esc(BRAND.name)}</a>`,
    );
  });
  app.post("/api/account/unsubscribe", unsubForm, (req, res) => {
    const token = String(req.query.token || req.body?.token || "");
    const p = unsubParent(token);
    if (!p) return unsubBad(res);
    if (p.weekly_email) update(p.id, { weekly_email: 0 });
    unsubDone(res);
  });

  return { selfIds, selfOnly, currencyOf, planForAccount, upgradeFor, accountView, pricesFor, stripeCustomerToForget, forgetStripeCustomer };
}
