// Starševski računi, soglasja, naročnine (Stripe), priporočila in tedenska poročila (Resend).
// Vklop: EVKLID_ACCOUNTS=1. Brez tega aplikacija deluje kot prej (brez prijave).
import crypto from "node:crypto";
import "../env.js";
import { isLocalRequest } from "../pilot/feedback.js";
import express from "express";
import { migrateAccounts } from "./schema.js";
import { verifyPassword, randomToken, sha256, Sessions, Throttle } from "./auth.js";
import { audit } from "../varnost/dnevnik-dostopov.js";
import { auditSecret, jeProdukcija } from "../varnost/crypto-polje.js";
import { BRAND } from "../brand.js";
import { migratePredprijava } from "./predprijava.js";
import { emailList, privilegedEmail } from "./pilot-meja.js";
import { createPaidPeriods } from "../placila/placano.js";
import { accessFor, PRIVACY_VERSION } from "./plans.js";
import { Stripe } from "./stripe.js";
import { Mailer, verifyEmail, appleLinkedEmail } from "./email.js";
import { createPostaKvota } from "./posta-kvota.js";
import { migrateBilling } from "./billing.js";
import { termsNotice } from "./potrdilo.js";
import { isSendTime } from "./weekly.js";
import { isReminderTime } from "./goal-reminder.js";
import { Devices } from "./devices.js";
import { Usage } from "../poraba/usage.js";
import { promoConfig, createPromo } from "./promo.js";
import { ageOn, ADULT_AGE } from "./age.js";
import { guestModeOn, GuestInvites, GuestQuota } from "./guest.js";
import { eraseProfiles, posnetekIzbrisa, zapisiIzbris } from "./izbris.js";
import { AccountLocks } from "./account-lock.js";
import { ProfileLocks } from "./profile-lock.js";
import { purgeOldGuarantees } from "../placila/garancija.js";
import { ensureInviteUses, createInviteLimiter } from "./vabila.js";
import { setInviteSecret } from "./vabila-kode.js";
import { pripraviMeje } from "./meje-racuna.js";
import { namestiPrijavo } from "./poti-prijava.js";
import { namestiRacun } from "./poti-racun.js";
import { namestiUcence } from "./poti-ucenci.js";
import { namestiPlacila } from "./poti-placila.js";
import { namestiPorocila } from "./poti-porocila.js";
import { opravila } from "../proces/opravila.js";

export { CONSENT_TEXT, SELF_CONSENT_TEXT, VERIFY_DAYS } from "./skupno.js";

export function mountAccounts(app, store, opts = {}) {
  const enabled = opts.accounts ?? process.env.EVKLID_ACCOUNTS === "1";
  if (!enabled) {
    app.get("/api/account/status", (_req, res) => res.json({ enabled: false }));
    return null;
  }

  const db = store.db;
  migrateAccounts(db);
  ensureInviteUses(db); // porabljene kode vabila v pilot (#751, server/accounts/vabila.js)
  setInviteSecret(auditSecret(db)); // zgoščene kode vabila: HMAC s strežniško skrivnostjo (server/accounts/vabila-kode.js)
  migrateBilling(db);
  migratePredprijava(db);
  const aiUsage = new Usage(db);
  // Uporaba brez registracije je odstranjena: vedno izklopljena, vklopijo jo le testi (opts.guest).
  const guestOn = opts.guest ?? guestModeOn(process.env);
  const guests = new GuestQuota(db);
  const invites = new GuestInvites(db);
  // Gost sme naprej, če je uporaba brez računa vklopljena (testi) ali če je prišel z lastnikovim povabilom.
  const guestAllowed = (p) => guestOn || !!p?.guest_invite_id;
  app.set("trust proxy", 1);

  const kv = {
    get: (k) => db.prepare("SELECT value FROM kv WHERE key = ?").get(k)?.value ?? null,
    set: (k, v) => db.prepare("INSERT OR REPLACE INTO kv (key, value) VALUES (?, ?)").run(k, v),
  };
  // Dejansko plačilo naročnine po obdobjih (meja AI in vračilo, server/placila/placano.js).
  const paidPeriods = createPaidPeriods(kv);

  const env = process.env;
  const stripe = new Stripe({ secretKey: opts.stripeKey ?? env.STRIPE_SECRET_KEY, fetchFn: opts.fetchFn, kv });
  const mailer = new Mailer({ apiKey: opts.resendKey ?? env.RESEND_API_KEY, fetchFn: opts.fetchFn, log: opts.mailLog, kvota: opts.postaKvota === false ? null : createPostaKvota(db, { env }) }); // SRV-002
  const webhookSecret = opts.webhookSecret ?? env.STRIPE_WEBHOOK_SECRET;
  // Isti razčlenjevalnik kot meja lastnika (pilot-meja.js emailList, pregled #477 B3).
  const adminEmails = emailList(env.EVKLID_ADMIN_EMAILS);
  const sessions = new Sessions(db);
  const devices = new Devices(db);
  // Varnostne meje in meje e-pošte so trajne (REV-SRV-007): objava ali sesutje jih ne ponastavi (tabela omejitve).
  const omejitev = (ime, max, okno) => new Throttle(max, okno, { trajno: { db, ime } });
  const throttle = omejitev("prijava");
  // Ugibanje kod vabila (AUDIT-138): isti omejevalnik kot stran /api/vabilo (server/app.js ga da obema; IP 10 / 15 min,
  // vse napačne kode skupaj 200 / uro). Brez njega (samostojni testi računov) svoj.
  const inviteLimiter = opts.inviteLimiter || createInviteLimiter();
  // Brez skupnega gesla je registracija odprta spletu: največ 5 novih računov z enega naslova IP na dan.
  const signupThrottle = omejitev("registracija", Number(env.EVKLID_SIGNUPS_PER_DAY) || 5, 24 * 3600000);
  // Veljavna, še neporabljena koda vabila v pilot obide to mejo (šesti maturant na istem šolskem Wi-Fi ali za istim
  // mobilnim CGNAT naslovom bi sicer čakal do jutri). Ostaneta meji: z eno kodo največ 3 registracije na dan mimo
  // meje (koda se porabi šele ob potrditvi e-naslova), z omrežja nad mejo največ 10 poskusov s kodo na dan (veljavnih
  // ali ne: ugibanje kod in preverjanje e-naslovov).
  const vabiloMimoMejeThrottle = omejitev("vabilo-mimo-meje", 3, 24 * 3600000);
  const vabiloUgibanjeThrottle = omejitev("vabilo-ugibanje", 10, 24 * 3600000);
  // Povezava za potrditev ali novo geslo v odgovoru (ko e-pošta ni nastavljena) samo na računalniku s strežnikom
  // ali za skupnim geslom; sicer bi kdorkoli prevzel tuj račun (»pozabljeno geslo«) ali potrdil izmišljen e-naslov.
  const forgotThrottle = omejitev("pozabljeno-geslo", 5, 3600000); // pošiljanje povezav za novo geslo: 5 na uro
  // Prošnja za starše (premlad za lasten račun): z enega naslova IP 3 na uro, na isti e-naslov 2 na dan.
  const inviteIpThrottle = omejitev("prosnja-ip", 3, 3600000);
  const inviteToThrottle = omejitev("prosnja-naslov", 2, 24 * 3600000);
  // Skupaj največ 30 na dan za ves strežnik, da prošnje ne porabijo kvote Resend za potrditve in gesla.
  const inviteAllThrottle = omejitev("prosnja-vse", 30, 24 * 3600000);
  // Ponovno pošiljanje povezave za potrditev (#747 točka 4): vsak klic pošlje e-pošto, zato na račun 3 v 15 min in
  // z enega omrežja 10 v 15 min (spletni 60-sekundni zaklep v public/account.js je samo prijaznost, ne zaščita).
  const resendThrottle = omejitev("potrditev-racun", 3, 15 * 60000);
  const resendNetThrottle = omejitev("potrditev-omrezje", 10, 15 * 60000);
  // Povezave za potrditev in novo geslo v odgovoru (brez e-pošte) samo na računalniku, kjer teče strežnik, in nikoli
  // v produkciji: s skupnim geslom (EVKLID_GATE) bi jih sicer dobil vsak tester za tuj e-naslov in prevzel račun
  // (ponastavitev gesla) ali postal skrbnik (EVKLID_ADMIN_EMAILS), če Resend ne deluje (pregled #492 B, P2-4).
  const production = jeProdukcija(env); // tudi Render brez NODE_ENV in brez https EVKLID_BASE_URL (SRV-005)
  // Za naslove s seznama pilota ali skrbnikov nikoli (pregled #477 A): sicer bi kdorkoli za vstopnimi vrati
  // registriral tak naslov, ga sam »potrdil« in dobil mejo pilota oziroma inštruktorja brez meje.
  const devLinks = (req, email) => !mailer.enabled && !production && isLocalRequest(req) && !privilegedEmail(email);
  const locks = new ProfileLocks(db);
  // Geslo profila ločuje profile na istem računu (brat ne odpre sestrinega). Račun z enim profilom ga ne
  // potrebuje, prijava v račun zadošča (j, 2026-10-30: »nočem, da se ta zaslon prikazuje«).
  const profileLockOn = (p) => !p.is_guest && childIds(p.id).length > 1;
  const profileLocked = (p, studentId, deviceId) => profileLockOn(p) && locks.locked(studentId, deviceId);
  const accountLocks = new AccountLocks(db);
  // Zaklep računa: dejanja lastnika zahtevajo geslo računa. Privzeto izklopljen (j, 2026-10-30: geslo samo
  // enkrat); EVKLID_ACCOUNT_LOCK=1 ga vklopi. Izvoz in izbris računa geslo zahtevata vedno.
  const accountLockOn = opts.accountLock ?? env.EVKLID_ACCOUNT_LOCK === "1";
  const accountThrottle = omejitev("zaklep-racuna");
  // Račun brez gesla (prijava z Apple) ali gost: zaklepa ni, ker ni gesla za odklep.
  const lockable = (p) => accountLockOn && !p.is_guest && !String(p.password_hash || "").startsWith("none$");
  const reauthHooks = []; // potrditev izbrisa računa brez gesla (prijava z Apple)
  const profileThrottle = omejitev("geslo-profila");
  // Poskusi ugibanja z več naslovov IP: e-naslov 30 napačnih na uro, en naslov IP 100 na 15 minut,
  // profil (geslo ima lahko samo 4 znake) in račun 30 na uro ne glede na IP.
  const emailThrottle = omejitev("prijava-naslov", 30, 3600000);
  const ipThrottle = omejitev("prijava-ip", 100, 15 * 60000);
  const acrossThrottle = omejitev("racun-vse", 30, 3600000);
  // Meja za ves račun (acct<id>: odklep, izvoz, geslo profila) velja eno uro; prijava z geslom računa napravo odklene.
  const ACCT_BLOCKED = "Preveč napačnih poskusov. Poskusi čez eno uro ali se odjavi in znova prijavi z geslom računa.";
  // Potrditev, da dejanje opravi imetnik računa (geslo računa ali nova prijava z Apple), ne kdo drug na napravi s
  // sejo (zaklep računa je privzeto izklopljen): obvestilo o zasebnosti, vprašanje o plačilu, izbris fotografij pilota.
  // Vrne true, false (napačno geslo) ali "throttled".
  // Isti števec kot izvoz in geslo profila (acct<id>), zato ne da dodatnih ugibanj (A4). Neuspeh se zabeleži pred
  // preverjanjem (vzporedne zahteve ne presežejo meje) in v dnevnik dostopov. Račun brez gesla (Apple) potrdi s
  // kodo, poslano na potrjeni e-naslov (POST /api/account/owner-code).
  const noPassword = (p) => String(p?.password_hash || "").startsWith("none$");
  const confirmOwner = async (req) => {
    const p = req.parent;
    if (!p || p.is_guest) return false;
    const key = `acct${p.id}`;
    if (acrossThrottle.blocked(key)) return "throttled";
    acrossThrottle.fail(key);
    let ok = false;
    if (noPassword(p)) {
      const code = String(req.body?.code || "").replace(/\D/g, "");
      const row = code.length === 6 ? db.prepare("SELECT code_hash, expires_at FROM owner_codes WHERE parent_id = ?").get(p.id) : null;
      if (row && row.expires_at > Date.now() && row.code_hash === sha256(`${p.id}:${code}`)) {
        db.prepare("DELETE FROM owner_codes WHERE parent_id = ?").run(p.id);
        ok = true;
      }
    } else ok = await verifyPassword(String(req.body?.password || ""), p.password_hash);
    if (!ok) for (const fn of reauthHooks) if (await fn(req, p)) ok = true;
    if (ok) acrossThrottle.reset?.(key);
    else audit(db, { req, parentId: p.id, action: "owner_confirm", ok: false });
    return ok;
  };
  const json = express.json({ limit: "100kb" });
  const log = opts.log || console;
  const promoCfg = opts.promo ?? promoConfig(env);
  const promo = createPromo(db, promoCfg);
  if (promoCfg.code) log.info?.(`[evklid] aktivacijska koda ${promoCfg.code}: porabljenih ${promo.used()}/${promoCfg.limit}, ${promoCfg.days} dni`);
  // Število profilov pri aktivacijski kodi je lastnost kode, ki jo je račun porabil.
  const accessOf = (p) => accessFor(p, Date.now(), p.promo_until ? promo.termsOf(p.id).seats : promoCfg.seats);

  // Naslov v povezavah e-pošte in plačil. V produkciji brez EVKLID_BASE_URL nikoli iz glave Host (SRV-001: kdor pošlje
  // tujo glavo Host, bi dobil povezavo za novo geslo na svoj strežnik) in ne localhost (opravila v ozadju), ampak domena.
  const baseUrl = (req) =>
    (env.EVKLID_BASE_URL ||
      (jeProdukcija(env) ? `https://${BRAND.domain}` : req ? `${req.protocol}://${req.get("host")}` : `http://localhost:${env.PORT || 3000}`)
    ).replace(/\/$/, "");
  if (jeProdukcija(env) && !env.EVKLID_BASE_URL) log.warn?.(`[evklid] EVKLID_BASE_URL ni nastavljen: povezave v e-pošti in plačilih kažejo na https://${BRAND.domain}`);

  // --- podatki ---
  // Vroče poizvedbe (pravice in meje se na eno sporočilo inštruktorju izračunajo večkrat: ~340 branj staršev) imajo
  // stavek pripravljen enkrat (K-14, meritev 26. 11. 2026); prevajanje SQL na vsak klic je bilo ~15 % procesorja.
  const stavek = (sql) => {
    let st = null;
    return () => (st ??= db.prepare(sql));
  };
  const qParent = stavek("SELECT * FROM parents WHERE id = ?");
  const qChildIds = stavek("SELECT id FROM students WHERE parent_id = ? ORDER BY id");
  const qOwner = stavek("SELECT parent_id FROM students WHERE id = ?");
  const getParent = (id) => qParent().get(id);
  const parentByEmail = (email) => db.prepare("SELECT * FROM parents WHERE email = ?").get(String(email).trim());
  const parentByCustomer = (cid) => cid && db.prepare("SELECT * FROM parents WHERE stripe_customer_id = ?").get(cid);
  const childIds = (parentId) => qChildIds().all(parentId).map((r) => r.id);
  const birthYear = (id) => db.prepare("SELECT birth_year FROM students WHERE id = ?").get(id)?.birth_year ?? null;
  const children = (parentId) => childIds(parentId).map((id) => ({ ...store.getStudent(id), birth_year: birthYear(id) }));
  const ownerOf = (studentId) => qOwner().get(studentId)?.parent_id;
  const update = (id, fields) => {
    const keys = Object.keys(fields);
    db.prepare(`UPDATE parents SET ${keys.map((k) => `${k} = ?`).join(", ")} WHERE id = ?`).run(...keys.map((k) => fields[k]), id);
  };
  // Dostop, ki ga ima lahko nekdo drug kot lastnik e-naslova (prevzem pred registracijo, pregled #492): vse seje,
  // zaklep računa na napravah, žetoni potisnih obvestil (ime otroka na tujem telefonu), ključi razredov, ki jih je
  // dobil ob ustvarjanju razreda, in zasedenost profilov na napravah. Tabele drugih modulov morda ne obstajajo.
  // classKeys: false pri ponastavitvi gesla potrjenega računa – ključe razredov je dobil lastnik sam (učitelj na šolskem
  // računalniku bi sicer brez obvestila izgubil pregled razreda; pregled #492 A P2-4). Ob prevzemu (nepotrjen račun) da.
  function dropForeignAccess(parentId, { classKeys = true } = {}) {
    sessions.destroyAll(parentId);
    accountLocks.lockAll(parentId);
    const run = (sql, ...args) => {
      try {
        db.prepare(sql).run(...args);
      } catch (err) {
        if (!/no such table/.test(String(err.message))) throw err;
      }
    };
    run("DELETE FROM push_tokens WHERE parent_id = ?", parentId);
    run("DELETE FROM profile_devices WHERE student_id IN (SELECT id FROM students WHERE parent_id = ?)", parentId);
    if (!classKeys) return;
    try {
      for (const c of db.prepare("SELECT id FROM classes WHERE owner_parent_id = ? AND kind = 'class'").all(parentId))
        db.prepare("UPDATE classes SET teacher_key_hash = ? WHERE id = ?").run(sha256(randomToken()), c.id);
    } catch (err) {
      if (!/no such table|no such column/.test(String(err.message))) throw err;
    }
  }

  // Nepotrjen račun je lahko ustvaril nekdo drug kot lastnik naslova (napačno vpisan e-naslov, prevzem pred
  // registracijo; #747 pregled 2, P1). Ko lastnik nabiralnika račun prevzame (»Računa nisem ustvaril jaz«, novo geslo
  // prek povezave iz e-pošte, povezava z Apple), profili iz časa pred potrditvijo in shranjena aktivacijska koda
  // odpadejo: sicer bi tujec videl in vodil profil (lahko mladoletnega) pod tujim naslovom ali obratno. Izbris kot
  // DELETE /api/account (server/accounts/izbris.js), poraba ostane šteta za omrežje. how: not_mine | reset | apple.
  function dropPreConfirm(p, req, how) {
    if (!p || p.is_guest || p.email_verified_at) return 0;
    db.exec("BEGIN IMMEDIATE");
    let n, z;
    try {
      z = posnetekIzbrisa(db, { studentIds: childIds(p.id) });
      n = eraseProfiles(db, p.id, { guests });
      update(p.id, { promo_pending: null });
      db.exec("COMMIT");
    } catch (err) {
      db.exec("ROLLBACK");
      throw err;
    }
    if (n) zapisiIzbris(db, z, log); // seznam izbrisov: obnova iz kopije profilov ne vrne
    if (n || p.promo_pending) audit(db, { req, parentId: p.id, action: "unverified_takeover_cleared", target: `${how}:${n}` });
    return n;
  }

  // Kaj bi prevzem nepotrjenega računa (novo geslo prek povezave, »Računa nisem ustvaril jaz«) izbrisal: dropPreConfirm
  // (profili, shranjena aktivacijska koda) in dropPilotInvite (koda vabila). AUDIT-135 (j 1. 12. 2026 »Izbriši, a
  // opozori«): zaslon to pove pred shranjevanjem (public/account.js renderReset, renderVerifyLink), pravilo izbrisa ostane.
  // Samo da/ne in število profilov, brez imen; potrjen račun ali nič za izbris: null. Kliče se samo z veljavnim žetonom.
  function preConfirmLoss(p) {
    if (!p || p.is_guest || p.email_verified_at) return null;
    const profiles = childIds(p.id).length;
    const code = !!(p.pilot_invite_hash || p.promo_pending);
    return profiles || code ? { profiles, code } : null;
  }

  // Skrbnik po e-naslovu (EVKLID_ADMIN_EMAILS) šele po potrditvi e-naslova: sicer bi se kdorkoli registriral z njim.
  const isAdminEmail = (p) => !!p?.email_verified_at && adminEmails.includes(String(p.email).toLowerCase());
  // Točka A9: skrbniške pravice šele po kodi na e-pošto (glej skrbnik_potrditve spodaj).
  const skrbnikKoda =
    env.EVKLID_ADMIN_KODA === "1" || (env.EVKLID_ADMIN_KODA !== "0" && jeProdukcija(env));

  // Imetnik računa, mlajši od 18 let (dijak, ki je račun ustvaril sam): sme imeti samo svoj profil.
  const isMinor = (p) => {
    const age = p?.birth_date ? ageOn(p.birth_date) : null;
    return age !== null && age < ADULT_AGE;
  };
  // Potrditvena e-pošta (#747 točka 2): mladoletni imetnik (15–17) dobi besedilo s »ti« brez izjave zakonitega zastopnika.
  const pismoPotrditve = (p, url) => verifyEmail(url, { minor: isMinor(p) });
  // Račun brez datuma rojstva (star račun, »Pozneje«): ne plača ničesar, dokler datuma ne vpiše (j 2026-11-06).
  const birthMissing = (p) => !!p && !p.is_guest && !p.birth_date;

  const publicParent = (p) => ({
    id: p.id,
    email: p.is_guest ? null : p.email,
    guest: !!p.is_guest,
    name: p.name,
    minor: isMinor(p),
    birth_year: p.birth_date ? Number(p.birth_date.slice(0, 4)) : null,
    // Star račun brez datuma rojstva: aplikacija ga ob prijavi enkrat vpraša (need_birth), pozneje v zavihku Račun.
    birth_missing: !p.is_guest && !p.birth_date,
    need_birth: !p.is_guest && !p.birth_date && !p.birth_asked_at,
    // Politika zasebnosti se je spremenila po registraciji: aplikacija enkrat pokaže kratko obvestilo s povezavo.
    privacy_notice: !p.is_guest && (p.privacy_seen || p.privacy_version || "") < PRIVACY_VERSION ? PRIVACY_VERSION : null,
    // Nova različica splošnih pogojev (samo objavljeni pogoji, EVKLID_POGOJI_OBJAVLJENI): imetnik jo potrdi v zavihku Račun.
    terms_notice: termsNotice(db, p),
    verified: !!p.email_verified_at,
    // Račun brez gesla (prijava z Apple): potrditev imetnika s kodo na e-pošto namesto gesla; splet za izvoz
    // in izbris namesto gesla ponudi nastavitev gesla. (Prej je bil ključ zapisan dvakrat; veljal je ta, z gostom.)
    has_password: !p.is_guest && !String(p.password_hash || "").startsWith("none$"),
    // S kodo za skrbnika (A9) je nova seja vedno nepotrjena: odgovori prijave skrbniških delov ne obljubijo
    // (/api/account pove po seji).
    is_admin: !skrbnikKoda && (!!p.is_admin || isAdminEmail(p)),
    weekly_email: !!p.weekly_email,
    referral_code: p.referral_code,
    trial_ends_at: p.trial_ends_at,
    bonus_until: p.bonus_until,
    promo_until: p.promo_until,
    has_customer: !!p.stripe_customer_id,
    subscription: p.sub_status
      ? { status: p.sub_status, plan: p.sub_plan, seats: p.sub_seats, period_end: p.sub_period_end, cancel_at_period_end: !!p.sub_cancel_at_period_end }
      : null,
  });

  // Skupni kontekst za module računov (meje-racuna.js, poti-*.js), zgrajen enkrat; vsak modul doda svoje funkcije.
  // Vrstni red klicev je vrstni red namestitve vmesnikov in poti (Express jih preverja po vrsti).
  const ctx = {
    store, opts, db, aiUsage, guestOn, guests, invites, guestAllowed, kv, paidPeriods, env, stripe, mailer, webhookSecret, sessions, devices,
    throttle, inviteLimiter, signupThrottle, vabiloMimoMejeThrottle, vabiloUgibanjeThrottle, forgotThrottle, inviteIpThrottle, inviteToThrottle,
    inviteAllThrottle, resendThrottle, resendNetThrottle, devLinks, locks, profileLockOn, profileLocked, accountLocks, accountThrottle, lockable,
    reauthHooks, profileThrottle, emailThrottle, ipThrottle, acrossThrottle, ACCT_BLOCKED, noPassword, confirmOwner, json, log, promoCfg, promo,
    accessOf, baseUrl, getParent, parentByEmail, parentByCustomer, childIds, birthYear, children, ownerOf, update, dropForeignAccess, dropPreConfirm,
    preConfirmLoss, isAdminEmail, skrbnikKoda, isMinor, pismoPotrditve, birthMissing, publicParent, omejitev, pozni: [],
  };
  Object.assign(ctx, pripraviMeje(ctx));
  Object.assign(ctx, namestiPrijavo(app, ctx));
  Object.assign(ctx, namestiRacun(app, ctx));
  Object.assign(ctx, namestiUcence(app, ctx));
  Object.assign(ctx, namestiPlacila(app, ctx));
  Object.assign(ctx, namestiPorocila(app, ctx));
  const {
    inactiveDaily, sendWeeklyAll, sendGoalRemindersAll, billing, withdrawals, purgePilotKv, confirmEmail, sendMail, accountView, createParent,
    checkAge, clearPilotLevels, pricesFor, ageOfStudent, dailyBlock, pilotBeforeLevelChange, credits, marginGroupOf, aiUnlimited, shareWeightFor,
    freeOver, guaranteeFor, paidWindow, poolFor, dailyLimitFor, topupPrompt, topupButton, offerKindFor, maybeRewardReferral, premiumFor, aiPremiumFor,
    modelCapFor, offersFor, rightsFor, lessonInteractive, ladderFor, schools,
  } = ctx;

  if (opts.scheduler !== false) {
    const timer = setInterval(() => {
      // Med zaustavitvijo se opravila v ozadju ne začnejo; začeta zaustavitev počaka do konca (REV-SRV-001).
      if (opravila.zaprto) return;
      const vOzadju = (ime, fn) => opravila.sledi(ime, fn).catch((e) => log.error?.(`[evklid] ${ime}:`, e.message));
      vOzadju("neaktivni računi", inactiveDaily);
      if (process.env.EVKLID_WEEKLY_EMAIL !== "0" && isSendTime()) vOzadju("tedenska poročila", sendWeeklyAll);
      if (process.env.EVKLID_GOAL_EMAIL !== "0" && isReminderTime()) vOzadju("opomniki cilja", sendGoalRemindersAll);
      vOzadju("dnevna opravila plačil", () => billing.billingDaily());
      if (withdrawals) vOzadju("potrdila o odstopu (ponovno)", () => withdrawals.retryAcks());
      try {
        guests.cleanup();
      } catch (e) {
        log.error?.("[evklid] čiščenje gostov:", e.message);
      }
      try {
        purgePilotKv(); // zapisi pilota preteklih mesecev, po koncu pilota vsi (pregled #477 A2)
      } catch (e) {
        log.error?.("[evklid] brisanje zapisov pilota:", e.message);
      }
      try {
        purgeOldGuarantees(db); // zapisi garancije 10 let po odločitvi
      } catch (e) {
        log.error?.("[evklid] brisanje starih garancij:", e.message);
      }
    }, 30 * 60000);
    timer.unref();
  }

  // Za mobilno aplikacijo (server/mobile): prijava z Apple, nakupi v trgovinah, obvestila.
  const mobile = { dropForeignAccess, dropPreConfirm, confirmEmail, sendMail, appleLinkedEmail, audit, privacyVersion: PRIVACY_VERSION, db, sessions, locks, accountLocks, devices, accountOpen: (p, deviceId) => !lockable(p) || (!!deviceId && accountLocks.isUnlocked(p.id, deviceId)), getParent, parentByEmail, publicParent, accountView, createParent, checkAge, childIds, children, accessOf, signupThrottle, addReauth: (fn) => reauthHooks.push(fn) };
  return { clearPilotLevels, pricesFor, inactiveDaily, ageOfStudent, dailyBlock, pilotBeforeLevelChange, confirmOwner, noPassword, profileLockedFor: (req, sid) => !!req.parent && profileLocked(req.parent, sid, req.deviceId), credits, paidPeriods, marginGroupOf, aiUnlimited, shareWeightFor, ownerOf, freeOver, guaranteeFor, aiWindowOf: (pid) => paidWindow(getParent(pid)), poolFor, dailyLimitFor, aiUsage, topupPrompt, topupButton, offerKindFor, sendWeeklyAll, sendGoalRemindersAll, maybeRewardReferral, stripe, mailer, premiumFor, aiPremiumFor, modelCapFor, offersFor, rightsFor, lessonInteractive, ladderFor, schools, guests, billing, mobile };
}
