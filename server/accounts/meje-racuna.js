// Pravice in meje računov (del mountAccounts v ./index.js): stopnje pilota, osebni paket, zajamčeni AI, okna
// obdobij, meje brezplačnega paketa in dnevna meja vprašanj. pripraviMeje(ctx) vrne pomožne funkcije za ctx.
import { rights as rightsOf, lessonInteractive as lessonOpen } from "../placila/pravice.js";
import { createHmac } from "node:crypto";
import { sha256 } from "./auth.js";
import { audit } from "../varnost/dnevnik-dostopov.js";
import { auditSecret } from "../varnost/crypto-polje.js";
import { endAccountPilot, adultParent } from "../pilot/pilot-naloge.js";
import { uskladiClanstvo } from "../pilot/pilot-clanstvo.js";
import { aiCapFromNetEur, vatRateFor, eurVatFor, planByKey, monthlyAmount, accessFor, isPremiumChild, isSchoolPlan, planLevel, guaranteeUsd, planGuarantee, giftGuarantee, subscriptionCeiling, MIN_CEILING_USD, upgradeMonthUsd, familyPlanFor, passLevel, freeDailyQuestions, freeMonthlyPoolUsd, freeStudentMonthlyUsd, unverifiedDayUsd, passCapUsd, TRIAL_DAYS, REFERRAL_DAYS, MAX_CHILDREN } from "./plans.js";
import { isPilotParent, isOwnerParent, pilotEndMs, PILOT_PROFILES, PILOT_LOCK_PROFILES } from "./pilot-meja.js";
import { BLOCK_TEXT } from "../poraba/usage.js";
import { NOPAY_USD, nopayPoolUsd } from "../poraba/meje-ai.js";
import { ageOn } from "./age.js";
import { createSchoolSource } from "../placila/sola-vir.js";
import { offerPolicy, oneOffer } from "../placila/ponudbe.js";
import { Credits } from "../placila/krediti.js";
import { SHARE } from "../poraba/proracun.js";
import { stopnja, rang, STOPNJE } from "../../public/stopnja.js";
import { Schedules, nowParts } from "../orodja/schedule.js";
import { inviteHashValid } from "./vabila.js";
import { jezikPrejemnika, prevediPosto } from "../prevodi/posta.js";

export function pripraviMeje(ctx) {
  const {
    db, kv, childIds, store, getParent, ownerOf, log, accessOf, opts, paidPeriods, promo, aiUsage, guests, birthYear, isMinor, birthMissing, mailer,
  } = ctx;
  // Objekti plačil nastanejo šele v poti-placila.js (mountBilling ipd.), ki jih sporoči prek ctx.pozni.
  let billing = null;
  ctx.pozni.push((v) => ({ billing } = v));

  // Naročnina iz trgovine za en profil (j 2026-11-04): višja stopnja profila je odprta do konca obdobja, v katerem
  // jo je prvič dobil (zapis v store_level_grace ob prvem ogledu), nato samo stopnja izdelka in nižje. Stripe
  // ceno ob podaljšanju zamenja sam (billing.js levelChanges), trgovini pa ne, zato bi bila sicer odprta za vedno.
  function storeGrace(parent, plan, lvl) {
    if (rang(lvl) <= rang(plan.level) || !parent.sub_id) return null;
    db.prepare("INSERT OR IGNORE INTO store_level_grace (parent_id, sub_id, level, until) VALUES (?, ?, ?, ?)").run(parent.id, parent.sub_id, lvl, parent.sub_period_end || new Date().toISOString());
    const row = db.prepare("SELECT until FROM store_level_grace WHERE parent_id = ? AND sub_id = ? AND level = ?").get(parent.id, parent.sub_id, lvl);
    return Date.parse(String(row.until).replace(" ", "T")) > Date.now() ? lvl : null;
  }
  // Zapisi pilota v kv (pregled #477 A2, GDPR): ključ se konča z mesecem (UTC, obdobje meje pilota usage.monthStart).
  //   pilot_stopnja_p<račun>_<LLLL-MM>       zaklenjena stopnja računa (B2, C1)
  //   pilot_prej_<HMAC e-naslova>_<LLLL-MM>  poraba izbrisanih pilotnih računov istega naslova (B1)
  // Zapisi preteklih mesecev se brišejo ob zagonu in v opravilu na 30 min (purgePilotKv), po koncu pilota vsi.
  const monthKey = () => new Date().toISOString().slice(0, 7);
  const levelKeyPrefix = (parentId) => `pilot_stopnja_p${parentId}_`;
  // Zaklep pilotnega RAČUNA v tem mesecu (pregled #477 B2/C1, potrdil j 2026-11-06 19:5x): { level, family }.
  // Zaklep nastopi ob PRVI porabi AI v mesecu (j 2026-11-10), ne ob pogledu: dokler račun ta mesec ni porabil AI,
  // velja sprotna stopnja (učenec jo lahko še zamenja) in nič se ne zapiše. Zapiše se ob prvi rezervaciji klica AI
  // (usage.js onUse → commit), ob že zapisani porabi v tem mesecu ali ob podedovanem zaklepu izbrisanega računa.
  // level = najvišja stopnja profilov ob prvi porabi AI v mesecu; family = ali je imel račun takrat več profilov
  // (uporabi se samo pri PILOT_LOCK_PROFILES, A3-2). Menjava stopnje, izbris profila in nov profil višje stopnje sredi
  // meseca meje in stopenj ne dvignejo (profil dobi največ to stopnjo); naslednji mesec velja nova. Nov račun z istim
  // naslovom v istem mesecu podeduje zaklep izbrisanega računa (zapis pilot_prej_*, pregled #477 A3-1).
  const parseLock = (v) => {
    if (!v) return null;
    try {
      const o = JSON.parse(v);
      if (o && typeof o === "object" && STOPNJE.includes(o.level)) return { level: o.level, family: !!o.family };
    } catch {}
    return STOPNJE.includes(v) ? { level: v, family: false } : null; // stari zapis: samo stopnja
  };
  // Ali je račun ta mesec (UTC, kot monthKey) že porabil AI (zapis v usage, tudi prekinjen klic ali rezerva).
  const usedAiThisMonth = (parentId) =>
    !!db.prepare("SELECT 1 FROM usage WHERE parent_id = ? AND cost_usd > 0 AND created_at >= datetime('now','start of month') LIMIT 1").get(parentId);
  function pilotLock(parentId, { commit = false } = {}) {
    const key = `${levelKeyPrefix(parentId)}${monthKey()}`;
    const saved = parseLock(kv.get(key));
    if (saved) return saved;
    const ids = childIds(parentId);
    const levels = ids.map((id) => stopnja(store.getStudent(id)?.settings));
    const top = levels.reduce((t, l) => (rang(l) > rang(t) ? l : t), levels[0] || "OS");
    const prior = pilotPrior(getParent(parentId)); // izbrisan račun z istim naslovom ta mesec
    const lock = prior?.level ? { level: prior.level, family: !!prior.family } : { level: top, family: ids.length > 1 };
    // Pred prvo porabo AI v mesecu: sprotna stopnja, brez zapisa (j 2026-11-10).
    if (!commit && !prior && !usedAiThisMonth(parentId)) return lock;
    db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES (?, ?)").run(key, JSON.stringify(lock));
    return parseLock(kv.get(key)) || lock;
  }
  const pilotLevel = (parentId) => pilotLock(parentId).level;
  // Ob izbrisu računa (pregled #477 A2): ponovno uporabljen id računa ne podeduje zaklenjene stopnje.
  const clearPilotLevels = (parentId) => db.prepare("DELETE FROM kv WHERE substr(key, 1, length(?)) = ?").run(levelKeyPrefix(parentId), levelKeyPrefix(parentId));
  // Pilot po e-naslovu (pregled #477 B1): izbris računa in nov račun z istim naslovom meje ne ponastavita. Ob izbrisu
  // pilotnega računa (sprožilec v schema.js porabi odvzame parent_id) se poraba računa v tem mesecu zapiše pod HMAC
  // e-naslova s strežniško skrivnostjo (crypto-polje.js auditSecret; brez skrivnosti iz seznama pilota ni razrešljiv)
  // in se prišteje vsem pilotnim profilom novega računa z istim naslovom (usage.js priorSpentOf). Hramba: do konca
  // meseca (purgePilotKv), docs/stroski-ai.md, public/zasebnost.html.
  const pilotSecret = auditSecret(db);
  const pilotKey = (email, month = monthKey()) =>
    `pilot_prej_${createHmac("sha256", pilotSecret).update(`pilot:${String(email || "").trim().toLowerCase()}`).digest("hex")}_${month}`;
  // Zapis izbrisanih pilotnih računov istega naslova v tem mesecu: { usd, level, family } (stari zapis: samo znesek).
  function pilotPrior(p) {
    const v = p?.email ? kv.get(pilotKey(p.email)) : null;
    if (!v) return null;
    try {
      const o = JSON.parse(v);
      if (o && typeof o === "object") return { usd: Number(o.usd) || 0, level: STOPNJE.includes(o.level) ? o.level : null, family: !!o.family };
      return { usd: Number(o) || 0, level: null, family: false };
    } catch {
      return null;
    }
  }
  function pilotPriorSpent(studentId) {
    const owner = ownerOf(studentId);
    const p = owner ? getParent(owner) : null;
    if (!p || !isPilotParent(p) || rightsFor(studentId).personalTier !== "pilot") return 0;
    return pilotPrior(p)?.usd || 0;
  }
  function recordPilotDeletion(p) {
    if (!isPilotParent(p)) return;
    const since = db.prepare("SELECT datetime('now','start of month') AS d").get().d;
    const usd = db.prepare("SELECT COALESCE(SUM(cost_usd),0) AS s FROM usage WHERE parent_id = ? AND created_at >= ?").get(p.id, since).s;
    const lock = parseLock(kv.get(`${levelKeyPrefix(p.id)}${monthKey()}`));
    if (!(usd > 0) && !lock) return;
    const prev = pilotPrior(p);
    // Zaklep: prvi v mesecu velja (prejšnji izbrisani račun ima prednost, ker ga je novi račun že podedoval).
    const keep = prev?.level ? prev : lock || prev || {};
    kv.set(pilotKey(p.email), JSON.stringify({ usd: (prev?.usd || 0) + usd, level: keep.level || null, family: !!keep.family }));
  }
  // Kratka transakcija (node:sqlite nima pomočnika za transakcije); znotraj že odprte samo izvede fn.
  function inTx(fn) {
    if (db.isTransaction) return fn();
    db.exec("BEGIN IMMEDIATE");
    try {
      const out = fn();
      db.exec("COMMIT");
      return out;
    } catch (err) {
      db.exec("ROLLBACK");
      throw err;
    }
  }
  // Brisanje zapisov pilota: preteklih mesecev vedno, po koncu pilota vseh (tudi porabljenih kod vabila in kod na
  // računih, #751/#819: po koncu pilota nimajo več namena). Med pilotom konča članstvo iz umaknjenih kod.
  function purgePilotKv(now = Date.now()) {
    // Zgodovina članstva (AUDIT-250): spremembe brez dogodka (seznam EVKLID_PILOT_EMAILS, konec pilota), na 30 min.
    try {
      uskladiClanstvo(db, now);
    } catch (e) {
      log.error?.("[evklid] usklajevanje članstva pilota:", e.message);
    }
    const like = "(key LIKE 'pilot\\_prej\\_%' ESCAPE '\\' OR key LIKE 'pilot\\_stopnja\\_%' ESCAPE '\\')";
    if (now >= pilotEndMs()) {
      inTx(() => {
        db.prepare("DELETE FROM pilot_vabila").run();
        db.prepare("UPDATE parents SET pilot_invite_hash = NULL, pilot_invite_at = NULL WHERE pilot_invite_hash IS NOT NULL OR pilot_invite_at IS NOT NULL").run();
      });
      return db.prepare(`DELETE FROM kv WHERE ${like}`).run().changes;
    }
    endRevokedInvites();
    return db.prepare(`DELETE FROM kv WHERE ${like} AND substr(key, -7) <> ?`).run(new Date(now).toISOString().slice(0, 7)).changes;
  }
  // Koda člana je bila umaknjena iz EVKLID_VABILA (j člana izključi): kot skrbnikov »Odstrani« (server/pilot/pilot-naloge.js)
  // odpadejo oznaka pilota (naloge, »Povej mnenje«, seznam skrbnika) in fotografije pilota; meja plačanega paketa
  // odpade že sama (pilot-meja.js isPilotParent). Ob zagonu in vsakih 30 min (purgePilotKv). Vrne število računov.
  // Enkratno (#819): koda odpade z računa (pilot_invite_hash/at = NULL), zato naslednje čiščenje računa ne najde več in
  // skrbnikov »Dodaj« po izključitvi ostane (naloge in mnenje; meje iz kode ni več, ta je samo z EVKLID_PILOT_EMAILS).
  // Vrstica v pilot_vabila ostane: koda je porabljena.
  function endRevokedInvites() {
    const rows = db.prepare("SELECT id, pilot_invite_hash FROM parents WHERE pilot_invite_at IS NOT NULL").all();
    let n = 0;
    for (const r of rows) {
      if (inviteHashValid(r.pilot_invite_hash)) continue;
      inTx(() => {
        const photos = endAccountPilot(db, r.id);
        db.prepare("UPDATE parents SET pilot_invite_hash = NULL, pilot_invite_at = NULL WHERE id = ?").run(r.id);
        audit(db, { parentId: r.id, actor: "system", action: "pilot_invite_revoked", ok: false, target: photos ? `photos:${photos}` : null });
      });
      n++;
    }
    if (n) log.info?.(`[vabilo] umaknjene kode: ${n} računov ni več v pilotu`);
    return n + endMinorPilots();
  }
  // Pilot samo s polnoletnimi (N-11, pregled #1121): račun z znanim datumom rojstva imetnika, mlajšega od 18 let, ki je
  // v pilot prišel pred tem pravilom, izstopi kot ob skrbnikovem »Odstrani« (oznaka, meja iz kode, fotografije).
  // Ob zagonu in vsakih 30 min (purgePilotKv). Vrne število računov.
  function endMinorPilots() {
    const rows = db.prepare("SELECT id, birth_date FROM parents WHERE pilot_at IS NOT NULL AND birth_date IS NOT NULL").all().filter((p) => !adultParent(p));
    for (const r of rows) {
      inTx(() => {
        const photos = endAccountPilot(db, r.id);
        db.prepare("UPDATE parents SET pilot_invite_hash = NULL, pilot_invite_at = NULL WHERE id = ?").run(r.id);
        audit(db, { parentId: r.id, actor: "system", action: "pilot_minor_ended", ok: false, target: photos ? `photos:${photos}` : null });
      });
    }
    if (rows.length) log.info?.(`[vabilo] ${rows.length} računov mlajših od 18 let ni več v pilotu`);
    return rows.length;
  }
  try {
    purgePilotKv(); // ob zagonu
  } catch (e) {
    log.error?.("[evklid] brisanje zapisov pilota:", e.message);
  }
  // Račun pilota ali lastnika (pregled #477 B3 P1-1): "pilot", "owner" ali null. Ta računa ne vidita ponudb za nakup
  // (naročnina, dokup, paket pred testom) in strežnik nakupa ne sprejme; zavihek Račun pokaže pilot (accountView).
  const specialOf = (p) => {
    if (!p || p.is_guest) return null;
    if (isOwnerParent(p)) return "owner";
    return isPilotParent(p) && (accessOf(p).tier !== "paid" || unpaidTier(p)) ? "pilot" : null;
  };
  // Koliko profilov sme imeti račun: po paketu (preizkus 2, brezplačno 1, družina do MAX_CHILDREN); član pilota med
  // pilotom PILOT_PROFILES (j 2026-11-06 18:3x), a ne manj kot paket. Po pilotu obstoječi profili ostanejo.
  const profileSeats = (p) => {
    const plan = Math.min(MAX_CHILDREN, accessOf(p).seats || 1);
    return isPilotParent(p) ? Math.max(plan, Math.min(MAX_CHILDREN, PILOT_PROFILES)) : plan;
  };
  // Osebni paket (»Evklid Osebno«): naročnina, preizkus, koda, bonus ali paket pred testom. Vrne { tier, until } ali null.
  function personalOf(studentId) {
    const parentId = ownerOf(studentId);
    if (!parentId) return { tier: "legacy", until: null }; // stari podatki brez starša
    const parent = getParent(parentId);
    const access = accessOf(parent);
    // Lastnik (j 2026-11-06, server/accounts/pilot-meja.js): vsi profili imajo poln paket, inštruktor brez meje
    // (aiUnlimited spodaj). Član pilota: do konca pilota VSI profili računa (j 2026-11-06 17:0x) kot plačan paket
    // svoje stopnje (več profilov: Družina s skupnim deležem, j 19:0x), brezplačno; stopnja je zaklenjena na račun in
    // mesec (pilotLevel, pregled #477 B2/C1), kot pri plačanem paketu. Prava plačana naročnina ostane naročnina (Stripe v preizkusni dobi še
    // ni plačilo, zato tam velja pilot).
    if (isOwnerParent(parent)) return { tier: "owner", until: null, level: null };
    // Nepotrjen e-naslov (#747: profil in prva naloga že pred potrditvijo): samo brezplačni paket. Preizkus, aktivacijska
    // koda in pilot začnejo veljati s potrditvijo; plačila so do potrditve zaprta (spodaj, UNVERIFIED_BLOCKED).
    if (!parent.is_guest && !parent.email_verified_at) return null;
    if (isPilotParent(parent) && (access.tier !== "paid" || unpaidTier(parent))) {
      return { tier: "pilot", until: new Date(pilotEndMs()).toISOString(), level: pilotLevel(parentId) };
    }
    // level: najvišja stopnja paketa (null = vse); grace: profil za en sedež, ki je prešel na višjo stopnjo,
    // jo ima odprto do naslednjega podaljšanja (tedaj velja nova cena, billing.js levelChanges).
    const own = { tier: access.tier, until: access.until, level: access.level ?? null };
    const plan = access.tier === "paid" ? planByKey(parent.sub_plan) : null;
    if (plan && !plan.family && plan.seats === 1 && planLevel(plan)) {
      const lvl = stopnja(store.getStudent(studentId)?.settings);
      own.grace = (parent.sub_provider || "stripe") === "stripe" ? lvl : storeGrace(parent, plan, lvl);
    }
    // Osebno ob šolski licenci: mesto dobi najprej otrok s šolsko licenco (sicer najstarejši profil).
    if (access.tier === "paid" && isSchoolPlan(parent.sub_plan)) {
      const ids = childIds(parentId);
      const order = [...ids.filter((id) => schools.hasLicence(id)), ...ids.filter((id) => !schools.hasLicence(id))];
      if (order.slice(0, access.seats).includes(studentId)) return own;
    } else if (isPremiumChild(access, childIds(parentId), studentId)) return own;
    if (billing?.passPremium(studentId)) {
      const pass = billing.passes.activeFor(studentId);
      return { tier: "pass", until: pass?.ends_at || null, level: passLevel(pass) };
    }
    return null;
  }
  const schools = createSchoolSource(db, { source: opts.schoolSource, personalOf: (id) => !!personalOf(id) });

  // Vse pravice učenca iz vseh virov (server/placila/pravice.js): osebni paket in šolska licenca se seštejeta.
  const levelOf = (studentId) => stopnja(store.getStudent(studentId)?.settings);
  // Šolska licenca ne velja za profil nepotrjenega računa (#747 pregled 2: rezerva, če bi pridružitev šli mimo
  // UNVERIFIED_BLOCKED, npr. star zapis članstva).
  const unverifiedOwner = (studentId) => {
    const p = getParent(ownerOf(studentId));
    return !!p && !p.is_guest && !p.email_verified_at;
  };
  const rightsFor = (studentId) =>
    rightsOf({ personal: personalOf(studentId), schools: unverifiedOwner(studentId) ? [] : schools.forStudent(studentId), freeDaily: freeDailyQuestions(), ownLevel: levelOf(studentId) });

  // Poln dostop iz katerega koli vira (osebni paket ali šolska licenca).
  function premiumFor(studentId) {
    const r = rightsFor(studentId);
    return r.personal || r.school;
  }

  // Plačan AI iz katerega koli vira; šola, ki je porabila mesečno mejo AI, za AI šteje kot brezplačni paket.
  function aiPremiumFor(studentId) {
    const r = rightsFor(studentId);
    return r.personal || (r.school && !r.schoolAiOut);
  }

  // Utež profila pri delitvi mesečnega proračuna AI (server/poraba/proracun.js): plačljiva naročnina po mesečni
  // ceni na otroka v €, preizkus/koda/bonus/paket kot mesečna naročnina za enega otroka, šola in brezplačni po SHARE.
  function shareWeightFor(studentId) {
    const r = rightsFor(studentId);
    const standard = monthlyAmount(1, "EUR", r.useLevel) / 100;
    if (r.personal) {
      if (r.personalTier !== "paid") return standard;
      const p = getParent(ownerOf(studentId));
      const plan = p?.sub_plan && planByKey(p.sub_plan);
      if (!plan || plan.currency && plan.currency !== "EUR") return standard;
      return plan.amount / 100 / (plan.interval === "year" ? 12 : 1) / Math.max(1, plan.seats || 1);
    }
    return r.school && !r.schoolAiOut ? SHARE.school() : SHARE.free();
  }
  // Dokupljena poraba AI, vezana na račun (server/placila/krediti.js).
  const credits = new Credits(db);
  // Brezplačni profil nad mejo paketa: s kreditom nadaljuje, strošek gre iz kredita (server/poraba/usage.js chargeCredit).
  const freeOver = (studentId) => !aiPremiumFor(studentId) && !!freeBudgetReason(studentId);
  // Zajamčena poraba AI na mesec (j 2026-11-04, plans.js planGuarantee): naročnina po paketu (stopnja in obdobje,
  // Družina en skupen delež za ves račun, šolska cena, regijska cena po pravilu 75 %), darilna koda kot letna
  // naročnina stopnje; ima prednost pred deleži brezplačnih v skupnem proračunu, nad njo hitri model (server/poraba/usage.js).
  function subGuarantee(studentId) {
    const r = rightsFor(studentId);
    if (!r.personal) return null;
    const owner = ownerOf(studentId);
    if (r.personalTier === "gift") return giftGuarantee(getParent(owner)?.gift_level, r.useLevel);
    // Pilot (j 2026-11-06 19:0x): en profil = meja plačanega paketa stopnje (levelGuarantee); več profilov = meja
    // ustrezne Družine s skupnim deležem (familyPlanFor po zaklenjeni stopnji računa, planGuarantee, pool), tako kot
    // plačujoča družina. Lastnik je brez meje (aiUnlimited).
    if (r.personalTier === "pilot") {
      const n = childIds(owner).length;
      // A3-2 (PILOT_LOCK_PROFILES): oblika meje iz zaklepa ob začetku meseca, sicer sproti po številu profilov.
      const family = PILOT_LOCK_PROFILES ? pilotLock(owner).family : n > 1;
      if (!family) {
        if (n < 2) return levelGuarantee(r.useLevel);
        // Zaklenjen en profil, zdaj jih je več: delijo si mejo enega paketa zaklenjene stopnje (ne vsak svoje), z enim
        // brezplačnim repom (total), kot en profil.
        const one = levelGuarantee(r.openLevel);
        return { ...one, pool: true, total: one.usd + freeStudentMonthlyUsd(), profiles: 1 };
      }
      const fam = familyPlanFor(r.openLevel === "FAKS", "month");
      return fam ? { ...planGuarantee(fam), pool: true } : levelGuarantee(r.useLevel);
    }
    if (NOPAY_USD[r.personalTier]) return nopayGuarantee(r.personalTier, owner);
    if (r.personalTier !== "paid") return null;
    // Naročnina v preizkusni dobi pri Stripu (trialing): plačila še ni bilo, zato do prvega plačanega računa velja meja
    // paketa, ki dejansko teče (preizkus, koda, darilo ali bonus), ne meja plačanega paketa (pregled #462, KRITIČNO).
    const under = unpaidTier(getParent(owner));
    if (under === "gift") return giftGuarantee(getParent(owner)?.gift_level, r.useLevel);
    if (under) return nopayGuarantee(under, owner);
    // DDV po državi kupca (j 2026-11-06 12:53); neznana: najvišja na trgu paketa.
    const country = getParent(owner)?.country;
    const subPlan = planByKey(getParent(owner)?.sub_plan);
    const vat = country ? (!subPlan?.currency || subPlan.currency === "EUR" ? eurVatFor(country) : vatRateFor(country)) : undefined;
    const g = (subPlan && planGuarantee(subPlan, vat)) || levelGuarantee(r.useLevel);
    // Nadgradnja ta mesec (applySubscription): stari paket za pretekle dni, novi za preostale (plans.js upgradeMonthUsd).
    // Zapis velja samo za isto naročnino (id računa se po izbrisu lahko ponovno uporabi, nova naročnina začne znova).
    const up = JSON.parse(kv.get(`ai_upgrade_${owner}`) || "null");
    const was = up && up.sub && up.sub === getParent(owner)?.sub_id ? (up.usd ?? planGuarantee(planByKey(up.from))?.usd) : null;
    // Mešanje po oknu meje (obdobje naročnine), ne po koledarskem mesecu (pregled #462 L1).
    const win = paidWindow(getParent(owner));
    const usd = was != null ? upgradeMonthUsd(was || 0, g.usd || 0, up.at, Date.now(), win) : g.usd;
    const out = usd !== g.usd ? { ...g, usd, total: Math.min(g.total ?? Infinity, usd + freeStudentMonthlyUsd() * (g.profiles || 1)) } : g;
    return paidCap(out, owner, win);
  }
  // Meja plačanega paketa stopnje (naročnina z neznanim paketom in pilot): zajamčeni AI stopnje brez brezplačnega repa.
  function levelGuarantee(level) {
    return { usd: subscriptionCeiling(guaranteeUsd(level)), pool: false };
  }
  // Lastnik (server/accounts/pilot-meja.js): inštruktor brez meje, poraba se še vedno zapiše.
  const aiUnlimited = (studentId) => {
    const owner = ownerOf(studentId);
    return !!owner && isOwnerParent(getParent(owner));
  };
  // Skupina za poročilo marže (server/poraba/advice.js): "owner", "pilot" ali null (plačniki in brezplačni).
  const marginGroupOf = (studentId) => {
    if (aiUnlimited(studentId)) return "owner";
    return rightsFor(studentId).personalTier === "pilot" ? "pilot" : null;
  };
  // Okno meje plačane naročnine { start, end } (ms) ali null. Sidrano na konec obdobja; neuspelo plačilo (past_due)
  // ne odpre novega okna. Preklop mesečno ↔ letno (portal Stripe) premakne konec obdobja in bi odprl novo okno brez
  // novega denarja (pregled #462 L2): okno iste naročnine se zato ne zamenja, dokler od začetka prejšnjega ni minil
  // mesec (ai_window_<račun>); takrat se začne novo okno ob preteku meseca.
  function paidWindow(p, now = Date.now()) {
    if (!p) return null;
    const end = Date.parse(p.sub_period_end || "");
    if (!Number.isFinite(end)) return null;
    const failed = p.sub_status === "past_due" && Date.parse(p.past_due_since || "");
    const key = `ai_window_${p.id}`;
    const prev = p.sub_id ? JSON.parse(kv.get(key) || "null") : null;
    const same = !!(prev && prev.sub === p.sub_id);
    // Meje oken: konec obdobja − k mesecev na dan sidra (AUDIT-257, sidro 31. → 30. 9., 31. 10., 30. 11.).
    const dan = anchorDay(p, end, same ? prev.dan : null);
    const meja = (k) => monthsBackOnDay(end, k, dan);
    // Mesec naprej in nazaj od začetka okna na dan mreže d; začetek na zadnji dan meseca (omejen) na dan sidra.
    const danOd = (t, d) => (new Date(t).getUTCDate() === zadnjiDan(t) ? Math.max(zadnjiDan(t), d) : new Date(t).getUTCDate());
    const after = (t, d) => monthsBackOnDay(t, -1, danOd(t, d));
    const ref = failed ? failed - DAY : now;
    let start = null;
    for (let k = 1; k <= 240 && start == null; k++) if (meja(k) <= ref) start = meja(k);
    if (start == null) return null;
    let mreza = dan; // dan mreže okna, ki velja (ob preklopu paketa ostane dan starega okna)
    if (p.sub_id) {
      // Staro okno po preklopu velja do svojega konca (sidro 31.: 30. 9. – 31. 10., ne 30. 10., AUDIT-268); novo obdobje, ki
      // se začne vsaj koledarski mesec po njem (preklop 30. 10.), odpre svoje okno.
      if (same && start !== prev.start && start < after(prev.start, 1)) {
        mreza = prev.dan ?? dan;
        const next = after(prev.start, mreza);
        start = ref < next ? prev.start : next; // ref: tudi staro okno se ob neuspelem plačilu ne zamenja
      }
      if (!same || prev.start !== start || prev.dan !== mreza) kv.set(key, JSON.stringify({ sub: p.sub_id, start, dan: mreza }));
      // Obnovitev (ali konec preizkusa) pred invoice.paid: Stripe premakne konec obdobja takoj, račun pa je plačan šele
      // čez uro (SEPA dneve, ali nikoli). Dokler za novo okno ni plačila, velja zadnje plačano okno (pregled #462
      // H1/K3-1); naročnine brez kakršnega koli zapisa (pred to spremembo) ostanejo na ceniku.
      if (paidPeriods.has(p.id, p.sub_id) && !paidPeriods.eurIn(p.id, p.sub_id, start, after(start, mreza)).rows) {
        const last = paidPeriods.lastEnd(p.id, p.sub_id);
        if (last > 0 && last <= start) {
          for (let k = 0; k < 24 && start >= last; k++) start = monthsBackOnDay(start, 1, danOd(start, mreza));
        }
      }
    }
    // Konec: mesec po začetku ali prej, če se po koledarskem mesecu začne okno nove mreže (preklop 28. 2. ob sidru 31.:
    // naslednje okno se odpre 28. 3., ne 31. 3.).
    let konec = after(start, mreza);
    for (let k = 0; k <= 240 && meja(k) >= after(start, 1); k++) konec = Math.min(konec, meja(k));
    return { start, end: konec };
  }
  // Dan sidra mesečnih oken naročnine (AUDIT-257): Stripe konec obdobja omeji na zadnji dan meseca (sidro 31. → 30. 11.),
  // zato tak konec ne pove pravega dne. Velja dan konca; kadar je ta zadnji dan meseca, večji od dneva konca in dneva
  // iz zapisa plačil (začetek obdobja s tem koncem ali konec prejšnjega), brez zapisa pa zapomnjenega dne naročnine.
  function anchorDay(p, end, known) {
    let dan = new Date(end).getUTCDate();
    if (dan !== zadnjiDan(end)) return dan;
    // Plačano obdobje odloči, kadar je (po preklopu paketa Stripe sidro ponastavi, zapomnjeni dan bi bil prevelik); brez
    // njega (obnovitev še ni plačana, past_due) konec zadnjega plačanega obdobja mesec prej; zapomnjeni dan samo brez
    // obojega. Šteje samo čas ob isti uri kot konec: Stripe uro sidra ohrani, začetek preizkusa ali proracije pa ne.
    const ura = (t) => t > 0 && (t - end) % 86400000 === 0;
    const s0 = p.sub_id ? paidPeriods?.periodStart?.(p.id, p.sub_id, end) || 0 : 0;
    const le = p.sub_id ? paidPeriods?.lastEnd?.(p.id, p.sub_id) || 0 : 0;
    const t = ura(s0) ? s0 : le < end && end - le <= 32 * 86400000 && ura(le) ? le : 0;
    // Letna naročnina z 29. 2.: v navadnih letih sta začetek in konec 28. 2., dan 29 pove samo zapomnjeni dan (AUDIT-268).
    if (t && known === 29 && new Date(t).getUTCMonth() === 1 && t === s0 && new Date(t).getUTCDate() === zadnjiDan(t)) return Math.max(dan, 29);
    if (t) dan = Math.max(dan, new Date(t).getUTCDate());
    else if (Number.isInteger(known) && known >= 1 && known <= 31) dan = Math.max(dan, known);
    return dan;
  }
  function zadnjiDan(t) {
    const d = new Date(t);
    return new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 0)).getUTCDate();
  }
  // t − k mesecev na dan `dan` (omejen na zadnji dan meseca), ura od t.
  function monthsBackOnDay(t, k, dan) {
    const d = new Date(t);
    d.setUTCDate(1);
    d.setUTCMonth(d.getUTCMonth() - k);
    const last = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 0)).getUTCDate();
    d.setUTCDate(Math.min(dan, last));
    return d.getTime();
  }
  // Meja iz dejanskega plačila obdobja (j 2026-11-06 12:53, pregled #462 A2): promocijske kode Stripa, proracije in
  // vračila znižajo plačilo, zato meja ni nikoli nad 25 % tega, kar je kupec za to okno res plačal brez DDV
  // (server/placila/placano.js). Brez zapisa za okno (naročnina pred to spremembo, obnovitev še ni plačana): cenik.
  // Okno, plačano z 0 € (popust 100 %): kot aktivacijska koda (meja brez plačila in skupni bazen).
  function paidCap(g, owner, win) {
    const p = getParent(owner);
    if (!g || !p?.sub_id || !win) return g;
    const m = paidPeriods.eurIn(owner, p.sub_id, win.start, win.end);
    if (!m.rows) return g;
    if (!(m.eur > 0.005)) return nopayGuarantee("promo", owner);
    const max = aiCapFromNetEur(m.eur);
    if ((g.total ?? Infinity) <= max) return g;
    return { ...g, total: max, usd: Math.min(g.usd || 0, subscriptionCeiling(max, g.profiles || 1)), paidEur: m.eur };
  }
  // Brez plačila (j 2026-11-06: trda meja AI): preizkus, aktivacijska koda, bonus in stari profili brez računa imajo nizko
  // stalno mejo za ves račun (server/poraba/meje-ai.js NOPAY_USD). Brezplačni rep je ZNOTRAJ te meje (total), tudi pri več
  // sedežih (pregled #462: 3 sedeži so dali 0,001 $ + 3 × 0,2 $ namesto 0,5 $).
  function nopayGuarantee(tier, owner) {
    const n = owner ? Math.max(1, accessOf(getParent(owner)).seats || 1) : 1;
    const total = NOPAY_USD[tier]();
    return { usd: subscriptionCeiling(total, n), total, profiles: n, pool: !!owner, nopay: tier };
  }
  // Paket, ki teče pod naročnino v preizkusni dobi (trialing, še brez plačanega računa): promo, trial, gift ali bonus.
  // Preizkus pri Stripu brez drugega paketa (npr. potekel) šteje kot preizkus. null = naročnina je plačana.
  function unpaidTier(parent) {
    if (parent?.sub_status !== "trialing") return null;
    const t = accessFor({ ...parent, sub_status: null }).tier;
    return t === "free" ? "trial" : t;
  }
  // Obdobje meje AI (pregled #462, VISOKO): meja velja za plačano obdobje, ne za koledarski mesec (sicer naročnina,
  // sklenjena 28., dobi dve meji za eno plačilo). Naročnina, darilo in koda: mesečna okna, sidrana na konec obdobja
  // (letni paket: 12 mesečnih oken); preizkus in bonus: ves paket eno okno. Neuspelo plačilo (past_due): Stripe že
  // premakne konec obdobja, a novo okno se ne odpre (okno ob prvem neuspelem plačilu velja do plačila).
  const DAY = 86400000;
  function addMonthsUtc(t, k) {
    const d = new Date(t);
    const day = d.getUTCDate();
    d.setUTCDate(1);
    d.setUTCMonth(d.getUTCMonth() + k);
    const last = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 0)).getUTCDate();
    d.setUTCDate(Math.min(day, last));
    return d.getTime();
  }
  // Začetek mesečnega okna, sidranega na endIso, ki vsebuje »now« (po koncu: zadnje okno, nikoli novo).
  function monthWindowStart(endIso, now = Date.now()) {
    const end = Date.parse(endIso || "");
    if (!Number.isFinite(end)) return null;
    for (let k = 1; k <= 240; k++) {
      const start = addMonthsUtc(end, -k);
      if (start <= now) return new Date(start).toISOString();
    }
    return null;
  }
  function aiPeriodStart(studentId) {
    const r = rightsFor(studentId);
    if (!r.personal) return null;
    const p = getParent(ownerOf(studentId));
    if (!p) return null;
    const tier = r.personalTier === "paid" ? unpaidTier(p) || "paid" : r.personalTier;
    const future = (iso) => Date.parse(iso || "") > Date.now();
    switch (tier) {
      case "paid": {
        const w = paidWindow(p);
        return w ? new Date(w.start).toISOString() : null;
      }
      case "gift":
        return monthWindowStart(p.gift_until);
      case "promo":
        return monthWindowStart(p.promo_until);
      case "trial":
        return future(p.trial_ends_at) ? new Date(Date.parse(p.trial_ends_at) - TRIAL_DAYS * DAY).toISOString() : monthWindowStart(p.sub_period_end);
      case "bonus":
        return future(p.bonus_until) ? new Date(Date.parse(p.bonus_until) - REFERRAL_DAYS * DAY).toISOString() : null;
      default:
        return null;
    }
  }
  // Konec obdobja meje AI (ISO) za brezplačni rep po dnevih (server/poraba/usage.js tailToday): mesečno okno traja do istega
  // dne naslednjega meseca, preizkus in bonus do svojega konca; null = koledarski mesec.
  function aiPeriodEnd(studentId) {
    const iso = aiPeriodStart(studentId);
    const start = Date.parse(iso || "");
    if (!Number.isFinite(start)) return null;
    const r = rightsFor(studentId);
    const p = getParent(ownerOf(studentId));
    const tier = r.personalTier === "paid" ? unpaidTier(p) || "paid" : r.personalTier;
    // Plačana naročnina: konec istega okna kot začetek (dan sidra 29.–31. in okno po preklopu paketa, AUDIT-268).
    if (tier === "paid") {
      const w = paidWindow(p);
      return w ? new Date(w.end).toISOString() : null;
    }
    const until = tier === "trial" && Date.parse(p?.trial_ends_at || "") > Date.now() ? p.trial_ends_at : tier === "bonus" ? p?.bonus_until : null;
    const end = Date.parse(until || "");
    if (Number.isFinite(end) && end > start) return new Date(end).toISOString();
    // Mesečna okna, sidrana na obnovitev (konec obdobja, darila, kode): konec okna je prvi datum sidra, štet nazaj, ki je
    // za začetkom (obnovitev 31.: okno 28. 2. – 31. 3., ne do 28. 3.; pregled #821). Datum sidra velja le blizu meseca od
    // začetka (± 3 dni) in v prihodnosti.
    const month = addMonthsUtc(start, 1);
    const anchor = Date.parse((tier === "gift" ? p?.gift_until : tier === "promo" ? p?.promo_until : null) || "");
    if (Number.isFinite(anchor)) {
      for (let k = 240; k >= 0; k--) {
        const t = addMonthsUtc(anchor, -k);
        if (t <= start) continue;
        if (t >= month - 3 * DAY && t <= month + 3 * DAY && t > Date.now()) return new Date(t).toISOString();
        break;
      }
    }
    return new Date(month).toISOString();
  }
  // Vrednost paketa (meja + brezplačni rep) v $: trda meja (server/poraba/usage.js capsFor), največ to.
  const guaranteeTotalFor = (studentId) => subGuarantee(studentId)?.total ?? null;
  // Meja paketa (brez brezplačnega repa, plans.js subscriptionCeiling); naročnik z mejo 0 ostane zajamčen (MIN_CEILING_USD).
  const guaranteeFor = (studentId) => {
    const g = subGuarantee(studentId);
    return g ? Math.max(g.usd || 0, MIN_CEILING_USD) : 0;
  };
  // Profili s skupnim deležem: profili s sedežem pri družinskem paketu (isPremiumChild), sicer null.
  function poolFor(studentId) {
    if (!subGuarantee(studentId)?.pool) return null;
    const owner = ownerOf(studentId);
    const access = accessOf(getParent(owner));
    // Pilot: vsi profili računa (največ MAX_CHILDREN) v skupnem deležu Družine.
    const seats = rightsFor(studentId).personalTier === "pilot" ? MAX_CHILDREN : access.seats || 1;
    const ids = [...childIds(owner)].sort((a, b) => a - b).slice(0, seats);
    return ids.includes(studentId) ? ids : null;
  }
  // Trda meja AI (j 2026-11-06, server/poraba/meje-ai.js): meje profila brez zajamčenega paketa za server/poraba/usage.js hold.
  // Paket pred testom: meja paketa (25 % plačila); šola: mesečna meja licence (25 % plačila); brezplačni paket in
  // gost: meja na profil (omrežje) in skupna meja vseh brezplačnih; s kreditom brezplačni profil plača iz kredita.
  function capsOf(studentId) {
    const owner = ownerOf(studentId);
    if (!owner) return [];
    const r = rightsFor(studentId);
    const credit = credits.balance(owner) || 0;
    // Kredit računa si delijo vsi profili: kdor ga sme uporabiti, ima tudi skupni ključ credit:<račun>, da hkratni
    // klici dveh profilov kredita ne presežejo (pregled #462).
    const creditCap = (room) => ({ key: `credit:${owner}`, usd: credit + Math.max(0, room), spent: 0, code: "block.freeMonth" });
    if (r.personal) {
      if (r.personalTier !== "pass") {
        // Zajamčeni paketi: meja v server/poraba/usage.js capsFor. Brez plačila (preizkus, koda, bonus, tudi pod naročnino v
        // preizkusni dobi): še skupni bazen vseh takih računov (pregled #462: vsak nov e-naslov dobi preizkus).
        const out = [];
        if (subGuarantee(studentId)?.nopay) {
          const pool = { key: "nopaypool", usd: nopayPoolUsd(), spent: nopayPoolSpent(), code: "block.freePool" };
          // Izčrpan bazen (pregled #462 L4): profil ni zaklenjen, nadaljuje z mejami brezplačnega paketa; poraba nad
          // bazenom šteje v skupno mejo brezplačnih (freeCaps over), da bazen ne zraste brez meje.
          if (aiUsage.headroom(studentId, [pool]) >= aiUsage.minCallUsd()) out.push(pool);
          else out.push(...freeCaps(studentId, owner, Math.max(0, pool.spent - pool.usd)));
        }
        // S kreditom še skupni ključ kredita (kredit + preostanek paketa).
        const sb = credit > 0 ? aiUsage.studentBudget(studentId) : null;
        if (sb?.guaranteed) {
          const n = sb.group?.length || 1;
          out.push(creditCap(Math.min(sb.ceiling + freeStudentMonthlyUsd() * n, guaranteeTotalFor(studentId) ?? Infinity) - sb.spent));
        }
        return out;
      }
      // Paket pred testom: meja paketa brez kredita (kredit se porabi šele v brezplačnem paketu po koncu paketa),
      // poraba brez dela iz kredita (Passes.spentUsd).
      const p = billing?.passes.activeFor(studentId);
      return p ? [{ key: `pass:${p.id}`, usd: passCapUsd(p), spent: billing.passes.spentUsd(p), code: "block.passOut" }] : [];
    }
    if (r.school && !r.schoolAiOut) {
      const s = r.schools.find((x) => x.ai_month_usd > 0 && (x.ai_spent_usd || 0) < x.ai_month_usd);
      if (s) {
        const cap = { key: `school:${s.school_id}`, usd: s.ai_month_usd, spent: s.ai_spent_usd || 0, code: "block.monthLimit" };
        // Šola brez prostora za najcenejši klic velja kot porabljena: profil nadaljuje v brezplačnem paketu.
        if (aiUsage.headroom(studentId, [cap]) >= aiUsage.minCallUsd()) return [cap];
      }
    }
    if (credit > 0) return [{ key: `credit:${owner}`, usd: credit, spent: 0, code: "block.freeMonth" }];
    return freeCaps(studentId, owner);
  }
  function freeCaps(studentId, owner = ownerOf(studentId), over = 0) {
    const caps = [];
    const scope = quotaScope(studentId);
    const per = freeStudentMonthlyUsd();
    if (per) caps.push({ key: scope.net ? `net:${scope.net}` : `s:${studentId}`, usd: per, spent: freeSpent(studentId, owner, scope), code: "block.freeMonth" });
    const pool = freeMonthlyPoolUsd();
    if (pool) caps.push({ key: "freepool", usd: pool, spent: freePoolSpent() + over, code: "block.freePool" });
    // Nepotrjeni računi in gostje (kvota omrežja): še skupna dnevna meja za vse njih (#747 pregled 2).
    const day = scope.net ? unverifiedDayUsd() : 0;
    if (day) caps.push({ key: "unverifiedday", usd: day, spent: unverifiedDaySpent(), code: "block.unverifiedDay" });
    return caps;
  }
  // Besedilo zavrnitve: preizkus in bonus → poziv k naročnini (ne »spet jih dobiš«); brezplačni paket z namigom.
  function aiBlockFor(studentId, code) {
    const g = subGuarantee(studentId);
    // Preizkus in bonus (nopay): rep ni razporejen po dnevih (spreadOf), ob koncu repa poziv k naročnini.
    if (/^block\.freeTail(Topup|Birth)?$/.test(code) && (g?.nopay === "trial" || g?.nopay === "bonus")) code = "block.trialOut";
    // Konec preizkusa ali bonusa (#759): z istim namigom kot brezplačni paket, da kartica ponudi naročnino.
    if (code === "block.freeMonth" || code === "block.freePool" || code === "block.unverifiedDay" || code === "block.trialOut") return freeBlock(studentId, code);
    return { error: BLOCK_TEXT[code], code };
  }
  // Paket pred testom: poraba nad mejo paketa (brez dela iz kredita), ki jo plača kredit; null brez paketa.
  function passCreditOver(studentId) {
    const r = rightsFor(studentId);
    if (!r.personal || r.personalTier !== "pass") return null;
    const p = billing?.passes.activeFor(studentId);
    return p ? billing.passes.spentUsd(p) - passCapUsd(p) : null;
  }
  aiUsage.configure({ blockFor: aiBlockFor, creditOverOf: passCreditOver });
  // Zapis porabe: predpomnilnika (šola, bazena) in knjiga šole – poraba, ki je šla pod mejo šole, ostane v šoli tudi,
  // ko učenec razred zapusti (pregled #462 H7). Šola, katere meja velja (capsOf), je prva z mejo.
  // Prvi klic AI profila pilota v mesecu zaklene stopnjo računa za ta mesec (j 2026-11-10, usage.js hold.take).
  function pilotOnUse(studentId) {
    const owner = ownerOf(studentId);
    if (owner && rightsFor(studentId).personalTier === "pilot") pilotLock(owner, { commit: true });
  }
  // Pred menjavo stopnje profila (PUT /api/students/:id, app.js): če je račun ta mesec že porabil AI brez rezervacije
  // (zaklepa še ni), se zaklene sedanja stopnja, ne nova (pregled #545).
  function pilotBeforeLevelChange(studentId) {
    const owner = ownerOf(studentId);
    if (owner && rightsFor(studentId).personalTier === "pilot") pilotLevel(owner);
  }
  function schoolOnLog(studentId, cost) {
    poolMemo.clear();
    try {
      if (studentId != null && cost > 0) {
        schools.clearCache();
        const r = rightsFor(studentId);
        // Ali je šola imela prostor PRED tem zapisom (poraba sedanjih učencev že vsebuje ta strošek).
        const s = !r.personal && r.school ? r.schools.find((x) => x.ai_month_usd > 0 && (x.ai_spent_usd || 0) - cost < x.ai_month_usd) : null;
        if (s) schools.recordUse(s.school_id, studentId, cost);
      }
    } finally {
      schools.clearCache();
    }
  }
  aiUsage.configure({ weightOf: shareWeightFor, ownerOf, credits, freeOver, guaranteeOf: guaranteeFor, totalOf: guaranteeTotalFor, periodOf: aiPeriodStart, periodEndOf: aiPeriodEnd, spreadOf: (id) => !subGuarantee(id)?.nopay, poolOf: poolFor, capsOf, unlimitedOf: aiUnlimited, priorSpentOf: pilotPriorSpent, pilotOf: (id) => rightsFor(id).personalTier === "pilot", onLog: schoolOnLog, onUse: pilotOnUse });

  // Dnevna meja vprašanj plačljivega ali šolskega profila: stalna meja iz pravic (Osebno 60 + šola 15) je
  // spodnja meja, s proračunom AI zraste (server/poraba/usage.js dailyLimit). Kredit računa se deli med otroke.
  // null = brez meje (stari profili, meja 0 v nastavitvah). Mesečni delež še vedno omeji usage.blockReason.
  const dailyLimitFor = (studentId, r = rightsFor(studentId)) => {
    if (r.dailyQuestions === null || aiUnlimited(studentId)) return null;
    // Nad trdo mesečno mejo naročnine (zajamčeni AI paketa: podrobni del in hitri način, plans.js FAST_TAIL): kot brezplačni
    // paket vsak dan do konca obdobja (dnevni del brezplačnega repa preveri server/poraba/usage.js tailToday).
    if (aiUsage.overCeiling(studentId)) return freeDailyQuestions();
    const owner = ownerOf(studentId);
    const credit = owner ? credits.balance(owner) / Math.max(1, childIds(owner).length) : 0;
    return Math.max(r.dailyQuestions, aiUsage.dailyLimit(studentId, { credit }) ?? 0);
  };

  // Interaktivni del lekcije: Osebno za vse teme, šolska licenca za svoje predmete in razrede.
  const lessonInteractive = (studentId, topicId) => lessonOpen(rightsFor(studentId), topicId);

  // Lestev »Razloži podrobneje«: opus = ali sme do Opusa (ob 3. zaporedni prošnji), promo = skrita meja Opusa
  // aktivacijske kode (usage.promoOpusSpent). Šolska licenca brez osebnega paketa: največ Sonnet.
  function ladderFor(studentId) {
    const r = rightsFor(studentId);
    // Skrita meja velja le za kodo z omejenim modelom (EVKLID_PROMO_MODEL=opus je brez nje, kot doslej).
    return { opus: r.maxModel === "opus", promo: r.personalTier === "promo" && !!promo.termsOf(ownerOf(studentId)).maxModel };
  }

  // Najzmogljivejši dovoljeni model za učenca (za klice zunaj lestve, npr. fotografija urnika): pri dostopu
  // iz aktivacijske kode model kode (EVKLID3X: »sonnet« namesto Opusa), pri samo šolski licenci »sonnet«,
  // sicer null (brez omejitve; brezplačni paket omeji usage.chooseMode).
  function modelCapFor(studentId) {
    const r = rightsFor(studentId);
    if (r.personalTier === "promo") return promo.termsOf(ownerOf(studentId)).maxModel;
    return !r.personal && r.school && !r.schoolAiOut ? "sonnet" : null;
  }

  // Poraba AI brezplačnih učencev v tem mesecu (učenci brez naročnine, preizkusa, bonusa ali kode).
  // Varnostni pregledi (server/instruktor/nujno.js) plača aplikacija, zato ne jemljejo brezplačnega bazena.
  const monthUsdByStudent = () =>
    // INDEXED BY (D1): sicer bi planer zaradi GROUP BY šel prek idx_usage_student skozi vso zgodovino porabe.
    db.prepare("SELECT student_id AS id, COALESCE(SUM(cost_usd),0) AS usd FROM usage INDEXED BY idx_usage WHERE created_at >= date('now','start of month') AND kind != 'varnost' GROUP BY student_id").all();
  // Gostje: kvota velja za omrežje (vsi gostje z istega omrežja skupaj, tudi izbrisani), ne za profil.
  const quotaScope = (studentId) => {
    const net = guests.netOf(studentId);
    return net ? { ids: guests.idsOnNet(net), net } : { ids: [studentId], net: null };
  };
  // Pravila ponudb (server/placila/ponudbe.js): ne med poukom, ne, če jih je učitelj izklopil, pod 15 let brez cene.
  // Starost: ob letu rojstva vzamemo mlajšo možnost (rojen 2011 je leta 2026 »14«), neznana velja kot pod 15.
  const schedules = new Schedules(db);
  function ageOfStudent(studentId, now = new Date()) {
    const year = birthYear(studentId);
    // Lasten profil imetnika (dijak ali študent): letnica je iz njegovega datuma rojstva, zato velja točna starost.
    const own = getParent(ownerOf(studentId))?.birth_date;
    return own && Number(own.slice(0, 4)) === year ? ageOn(own, now) : year ? Number(nowParts(now).date.slice(0, 4)) - year - 1 : null;
  }
  function offersFor(studentId, now = new Date()) {
    // Pilot in lastnik (pregled #477 B7): brez ponudb (paket pred testom, naročnina, dokup) – pilot ima mejo plačanega
    // paketa brezplačno, kupljen paket med pilotom ne bi dal ničesar.
    const tier = rightsFor(studentId).personalTier;
    if (tier === "pilot" || tier === "owner") return { show: false, prices: false, reason: tier };
    return offerPolicy({ age: ageOfStudent(studentId, now), membership: schools.membership(studentId), lessons: schedules.get(studentId).lessons, now: nowParts(now) });
  }
  // Ena ponudba naenkrat (ponudbe.js oneOffer): "pass", "topup" ali null za profil.
  function offerKindFor(studentId) {
    const r = rightsFor(studentId);
    const subscribed = r.personal && (r.personalTier === "paid" || r.personalTier === "gift");
    const a = subscribed ? aiUsage.allowance(studentId) : null;
    return oneOffer({ subscribed, testSoon: !subscribed && !!billing?.passOfferFor(studentId), overShare: !!a && (a.stage === "low" || a.stage === "out") });
  }
  // Ali sme sporočilo o porabljenem delu inštruktorja predlagati dokup: polnoleten imetnik računa, profil 15+
  // (pod 15 brez poziva k nakupu) in ne hkrati s ponudbo paketa pred testom.
  function topupPrompt(studentId) {
    const p = getParent(ownerOf(studentId));
    if (!p || p.is_guest || isMinor(p)) return false;
    const o = offersFor(studentId);
    if (!(o.show && o.prices && offerKindFor(studentId) !== "pass")) return false;
    // Brez datuma rojstva dokup ni mogoč: sporočilo pove, naj ga vpiše v zavihku Račun (usage.js »block.*Birth«).
    return birthMissing(p) ? "birth" : true;
  }
  // Gumb »Dokupi« ob obvestilu o porabi (80 %, 100 %): samo naročniku po pravilu ene ponudbe in samo polnoletnemu
  // profilu (j 2026-11-01: gumb za dokup le polnoletni in starši); dijak 15–17 na računu staršev ga ne vidi.
  const topupButton = (studentId) => (ageOfStudent(studentId) ?? 0) >= 18 && topupPrompt(studentId) === true && offerKindFor(studentId) === "topup";
  aiUsage.configure({ topupPrompt });

  // Ali sme sporočilo o porabljenih vprašanjih predlagati nakup: le ponudba s ceno in ne učencu iz šole
  // (ta izve za Osebno v zavihku Račun, ne ob vsaki omejitvi).
  const upsell = (studentId) => {
    const o = offersFor(studentId);
    return o.show && o.prices && !schools.membership(studentId)?.inSchool;
  };
  // Namig, kako do več vprašanj: ključ i18n (block.hint*) ali null; odjemalec ga doda razlogu (public/app.js serverError).
  // Mlajši od 18: naj starš izbere naročnino; polnoleten (npr. študent) jo izbere sam. Brez znane starosti ponudbe
  // s ceno ni (ponudbe.js), zato tudi namiga ne.
  const moreHintCode = (studentId) =>
    guests.netOf(studentId) ? (getParent(ownerOf(studentId))?.is_guest ? "block.hintGuest" : "block.hintVerify") : upsell(studentId) ? ((ageOfStudent(studentId) ?? 0) >= 18 ? "block.hintAdult" : "block.hintParent") : null;
  // Odgovor 429 za brezplačni paket: { error, code, params?, hint? }; error je slovenska rezerva (razlog + namig).
  // offer_reason (#759): zakaj ni ponudbe s ceno (ponudbe.js: lesson, school_hours, teacher_off, under_15; »school«
  // za učenca iz šole). Kartica ga otroku ne pokaže kot poziv (pod 15 nič o staršu, pregled #1042); za podporo in
  // poznejša besedila.
  function freeBlock(studentId, code, params) {
    const hint = moreHintCode(studentId);
    const text = params ? BLOCK_TEXT[code].replace("{n}", params.n) : BLOCK_TEXT[code];
    let offerReason = null;
    if (!hint) {
      const o = offersFor(studentId);
      offerReason = o.reason || (schools.membership(studentId)?.inSchool ? "school" : null);
    }
    // block.trialOut že sam pozove k naročnini: namig gre samo v polje hint (kartica), ne še enkrat v besedilo (pregled #1042).
    return { error: hint && code !== "block.trialOut" ? `${text} ${BLOCK_TEXT[hint]}` : text, code, ...(params ? { params } : {}), ...(hint ? { hint } : {}), ...(offerReason ? { offer_reason: offerReason } : {}) };
  }

  // Poraba brezplačnega profila ta mesec (gost: vse omrežje) in poraba izbrisanih profilov istega računa.
  function freeSpent(studentId, owner = ownerOf(studentId), scope = quotaScope(studentId)) {
    return guests.monthUsd(scope.ids, scope.net) + (scope.net ? 0 : aiUsage.orphanSpent(owner));
  }
  // Poraba vseh profilov brez plačila (preizkus, koda, bonus) ta mesec, za skupni bazen (meje-ai.js nopayPoolUsd).
  // Skupna bazena seštejeta porabo vseh profilov (pregled #462 A10: pri tisočih profilih tisoče poizvedb na klic):
  // vsota se hrani do 30 s ali do naslednjega zapisa porabe (onLog spodaj), zato ostane meja trda.
  const poolMemo = new Map();
  const memo = (key, fn) => {
    const hit = poolMemo.get(key);
    if (hit && Date.now() - hit.at < 30_000) return hit.v;
    const v = fn();
    poolMemo.set(key, { v, at: Date.now() });
    return v;
  };
  function nopayPoolSpent() {
    return memo("nopay", () => monthUsdByStudent().filter((r) => r.id != null && subGuarantee(r.id)?.nopay).reduce((t, r) => t + r.usd, 0));
  }
  // Današnja poraba vseh nepotrjenih računov in gostov (tudi izbrisanih profilov, guest_spent), brez varnostnih pregledov.
  function unverifiedDaySpent() {
    return memo("unverifiedday", () => {
      const live = db
        .prepare(
          `SELECT COALESCE(SUM(u.cost_usd),0) AS usd FROM usage u INDEXED BY idx_usage JOIN students s ON s.id = u.student_id JOIN parents p ON p.id = s.parent_id
           WHERE u.created_at >= date('now') AND u.kind != 'varnost' AND (p.is_guest = 1 OR (p.guest_net IS NOT NULL AND p.email_verified_at IS NULL))`,
        )
        .get().usd;
      const gone = db.prepare("SELECT COALESCE(SUM(usd),0) AS usd FROM guest_spent WHERE day = date('now')").get().usd;
      return live + gone;
    });
  }
  function freePoolSpent() {
    return memo("free", () => {
      const gone = db.prepare("SELECT COALESCE(SUM(usd),0) AS usd FROM guest_spent WHERE day >= date('now','start of month')").get().usd;
      return monthUsdByStudent().filter((r) => r.id != null && !aiPremiumFor(r.id)).reduce((t, r) => t + r.usd, gone);
    });
  }
  // Meja velja že, ko ne ostane prostora niti za najcenejši klic (trda meja, server/poraba/meje-ai.js).
  function freeBudgetInfo(studentId) {
    const need = aiUsage.minCallUsd();
    const room = (c) => c.usd - c.spent - aiUsage.inflightOf(c);
    for (const c of freeCaps(studentId)) if (room(c) < need) return freeBlock(studentId, c.code);
    return null;
  }
  function freeBudgetReason(studentId) {
    return freeBudgetInfo(studentId)?.error ?? null;
  }

  // Vprašanja inštruktorju na dan: brezplačni paket (10); plačljivi paketi in šolska licenca vsaj vsota
  // šolske licence (15) in Osebno (60), s proračunom AI več (dailyLimitFor). Vrne telo odgovora 429 ali null.
  // Kliče ga server/app.js v obdelavi sporočila, sinhrono z rezervacijo in štetjem vprašanja (točka A1); n = koliko
  // vprašanj bo zahteva porabila (ustno spraševanje USTNO_QUESTIONS, server/orodja/ustno-api.js).
  function dailyBlock(studentId, n = 1) {
    const r = rightsFor(studentId);
    if (!r.personal && (!r.school || r.schoolAiOut)) {
      const limit = freeDailyQuestions();
      if (questionsToday(studentId) + n > limit) return { ...freeBlock(studentId, "block.freeDaily", { n: limit }), limit: true, upgrade: !!guests.netOf(studentId) || upsell(studentId) };
      return null;
    }
    const limit = dailyLimitFor(studentId, r);
    if (limit && questionsToday(studentId) + n > limit) return { error: BLOCK_TEXT["block.daily"].replace("{n}", limit), code: "block.daily", params: { n: limit }, limit: true };
    return null;
  }
  function questionsToday(studentId) {
    const scope = quotaScope(studentId);
    return guests.questionsToday(scope.ids, scope.net);
  }

  async function sendMail(to, msg) {
    if (/@gost\.invalid$/i.test(String(to))) return false; // gost nima e-naslova
    try {
      // jezik: znan pri nakupu (potrdilo.js), sicer jezik profilov prejemnika.
      const { jezik = jezikPrejemnika(db, to), ...pismo } = msg;
      await mailer.send({ to, ...prevediPosto(pismo, jezik) });
      return true;
    } catch (err) {
      log.error?.("[evklid] pošiljanje e-pošte ni uspelo:", err.message);
      return false;
    }
  }

  // Točka A9 (odločitev j 14. 11.): skrbniške pravice šele po kodi na e-pošto. Koda velja 10 minut (največ 5 poskusov),
  // potrditev 12 ur za to sejo. Do takrat je skrbnik navaden starš (req.parent.is_admin = 0). Velja v produkciji
  // (jeProdukcija: NODE_ENV=production, Render ali https EVKLID_BASE_URL) ali z EVKLID_ADMIN_KODA=1; EVKLID_ADMIN_KODA=0 jo izklopi.
  // Meja AI lastnika (isOwnerParent) ni skrbniška pravica in ostane brez kode.
  // (skrbnikKoda je zgoraj, ob isAdminEmail)
  const SKRBNIK_KODA_MS = 10 * 60000;
  const SKRBNIK_POTRJENO_MS = 12 * 3600000;
  const SKRBNIK_POSKUSOV = 5;
  db.exec(`CREATE TABLE IF NOT EXISTS skrbnik_potrditve (
    token_hash TEXT PRIMARY KEY,
    parent_id INTEGER NOT NULL REFERENCES parents(id) ON DELETE CASCADE,
    code_hash TEXT,
    code_expires INTEGER,
    tries INTEGER NOT NULL DEFAULT 0,
    potrjeno_do INTEGER
  )`);
  const skrbnikPotrjen = (token, parentId) =>
    !!token && !!db.prepare("SELECT 1 FROM skrbnik_potrditve WHERE token_hash = ? AND parent_id = ? AND potrjeno_do > ?").get(sha256(token), parentId, Date.now());

  return {
    clearPilotLevels, recordPilotDeletion, inTx, purgePilotKv, specialOf, profileSeats, schools, levelOf, rightsFor, premiumFor, aiPremiumFor,
    shareWeightFor, credits, freeOver, aiUnlimited, marginGroupOf, paidWindow, guaranteeFor, poolFor, pilotBeforeLevelChange, dailyLimitFor,
    lessonInteractive, ladderFor, modelCapFor, ageOfStudent, offersFor, offerKindFor, topupPrompt, topupButton, upsell, freeBudgetInfo, dailyBlock,
    questionsToday, sendMail, SKRBNIK_KODA_MS, SKRBNIK_POTRJENO_MS, SKRBNIK_POSKUSOV, skrbnikPotrjen,
  };
}
