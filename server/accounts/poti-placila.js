// Poti računov (del mountAccounts v ./index.js): naročnina (Stripe), paketi pred testom, darila, garancija, odstop
// in webhook Stripa.
import express from "express";
import { verifyPassword } from "./auth.js";
import { audit } from "../varnost/dnevnik-dostopov.js";
import { planByKey, planOfPrice, monthlyAmount, paidActive, isoIn, schoolPlanFor, planLevel, opensLevel, planGuarantee, upgradeFromUsd, monthlyOf, carriesToStripe, REFERRAL_DAYS, GRACE_DAYS } from "./plans.js";
import { isPilotParent } from "./pilot-meja.js";
import { verifyWebhook } from "./stripe.js";
import { referralRewardEmail, paymentFailedEmail } from "./email.js";
import { mountBilling, ADULT_TEXT, WITHDRAWAL_TEXT, WITHDRAWAL_VERSION } from "./billing.js";
import { insertBillingConsent, sendPurchaseConfirmation, subItem, firstChargeText, termsAccepted, TERMS_ERROR, livePayBlocked, LIVE_BLOCKED } from "./potrdilo.js";
import { mountWithdrawal } from "../placila/odstop.js";
import { BIRTH_MISSING_PAY } from "./age.js";
import { STOPNJE } from "../../public/stopnja.js";
import { mountGifts } from "../placila/darila.js";
import { mountGuarantee } from "../placila/garancija.js";
import { mountPodari } from "../placila/podari.js";
import { parentFromMeta, unmatchedRecorder } from "./ponoven-id.js";
import { appMark } from "../mobile/trgovina.js";
import { PAID } from "./skupno.js";
import { kotOpravilo } from "../proces/opravila.js";
import { jezikTeka } from "../prevodi/sporocila.js";

export function namestiPlacila(app, ctx) {
  const {
    stripe, json, update, specialOf, currencyOf, planForAccount, childIds, schools, birthMissing, isMinor, baseUrl, db, log, env, upgradeFor,
    reauthHooks, throttle, acrossThrottle, ACCT_BLOCKED, accountView, getParent, kv, paidWindow, sendMail, paidPeriods, credits, offersFor, store,
    promo, ownerOf, accessOf, levelOf, aiUsage, ageOfStudent, lockable, accountLocks, parentByCustomer, webhookSecret, pozni,
  } = ctx;
  let withdrawals = null; // funkcija za odstop (server/placila/odstop.js)
  let billing = null; // paketi pred testom, povezave za starše (mountBilling spodaj)
  let gifts = null; // darilne kode (mountGifts spodaj)
  let guarantee = null; // garancija »Boljša ocena ali vrnemo denar« (mountGuarantee spodaj)
  let podari = null; // »Podari Evklid« (mountPodari spodaj)

  // --- naročnina (Stripe) ---
  const needStripe = (res) => {
    if (stripe.enabled) return false;
    res.status(503).json({ error: "Plačila še niso nastavljena (manjka STRIPE_SECRET_KEY)." });
    return true;
  };

  async function ensureCustomer(p) {
    if (p.stripe_customer_id) return p.stripe_customer_id;
    const c = await stripe.request("POST", "/customers", { email: p.email, name: p.name || undefined, metadata: { parent_id: p.id, parent_uid: p.uid || undefined } });
    update(p.id, { stripe_customer_id: c.id });
    return c.id;
  }

  app.post("/api/billing/checkout", json, kotOpravilo("placilo", async (req, res) => {
    if (needStripe(res)) return;
    const p = req.parent;
    if (specialOf(p)) return res.status(409).json({ error: "Ta račun ima v pilotu poln paket brezplačno, zato naročnina ni potrebna.", pilot: true });
    const currency = currencyOf(req, p);
    const school = req.body?.school === true;
    const plan = school ? schoolPlanFor(req.body?.interval) : planForAccount(p.id, Number(req.body?.seats), req.body?.interval, currency);
    if (!plan) return res.status(400).json({ error: "Neznan paket." });
    if (school && currency !== "EUR") return res.status(400).json({ error: "Šolska cena je samo v evrih." });
    if (school && !childIds(p.id).some((id) => schools.hasLicence(id))) {
      return res.status(403).json({ error: "Ta cena velja samo za učence s šolsko licenco." });
    }
    if (PAID.has(p.sub_status)) return res.status(409).json({ error: "Naročnino že imaš. Paket spremeniš z gumbom »Upravljaj naročnino in račune«.", portal: true });
    // Naročnino sklene polnoletna oseba; mladoletni imetnik pošlje staršu povezavo za plačilo. Brez datuma rojstva: najprej ga vpiše.
    if (birthMissing(p)) return res.status(403).json(BIRTH_MISSING_PAY);
    if (isMinor(p)) return res.status(403).json({ error: "Naročnino plača starš. Pošlji mu povezavo za plačilo.", pay_link: true });
    if (req.body?.adult !== true || req.body?.withdrawal !== true) return res.status(400).json({ error: "Pred plačilom so potrebne vse potrditve.", consent: true });
    if (livePayBlocked(stripe)) return res.status(409).json(LIVE_BLOCKED);
    if (!termsAccepted(req.body)) return res.status(400).json(TERMS_ERROR);
    // Preostanek preizkusa, aktivacijske ali darilne kode se prenese v Stripe (carriesToStripe: več kot 49 ur; Stripe dovoli največ 730 dni).
    // Darilo stopnje (gift_level) samo, če odpre stopnjo paketa: darilo OŠ ne sme dati brezplačnega faksa do konca darila.
    const giftCarries = opensLevel(STOPNJE.includes(p.gift_level) ? p.gift_level : null, planLevel(plan) || "FAKS");
    const trialEnd = Math.min(
      Date.now() + 729 * 86400000,
      Math.max(Date.parse(p.trial_ends_at || 0) || 0, Date.parse(p.promo_until || 0) || 0, giftCarries ? Date.parse(p.gift_until || 0) || 0 : 0),
    );
    const subscription_data = { metadata: { parent_id: p.id, parent_uid: p.uid || undefined } };
    if (carriesToStripe(trialEnd)) subscription_data.trial_end = Math.floor(trialEnd / 1000);
    // AUDIT-202: Račun je obljubil kasnejše prvo plačilo (trial_kept), meja pa je medtem minila: pred blagajno to povemo.
    if (req.body?.trial_kept === true && !subscription_data.trial_end) {
      return res.status(409).json({ error: "Preizkus se bo kmalu iztekel, zato se ne prenese več v naročnino: prvo plačilo bo takoj. Če vseeno želiš nadaljevati, klikni še enkrat.", trial_changed: true });
    }
    try {
      const customer = await ensureCustomer(p);
      const { prices } = school ? await stripe.ensureSchoolPrices() : await stripe.ensurePrices(currency);
      const base = baseUrl(req);
      const session = await stripe.request("POST", "/checkout/sessions", {
        mode: "subscription",
        customer,
        client_reference_id: String(p.id),
        line_items: [{ price: prices[plan.key], quantity: 1 }],
        success_url: `${base}/?billing=success${appMark(req)}&session_id={CHECKOUT_SESSION_ID}`,
        cancel_url: `${base}/?billing=cancel`,
        locale: currency === "EUR" ? jezikTeka() : "auto",
        // Šolska cena je že znižana: brez dodatnih kod za popust.
        ...(school ? {} : { allow_promotion_codes: "true" }),
        subscription_data,
        metadata: { parent_id: p.id, parent_uid: p.uid || undefined },
      });
      insertBillingConsent(db, { parentId: p.id, email: p.email, kind: "sub", lines: [ADULT_TEXT, WITHDRAWAL_TEXT], lang: req.body?.lang, checkoutId: session.id, item: subItem(plan), odstop: WITHDRAWAL_VERSION, firstCharge: subscription_data.trial_end ? firstChargeText(subscription_data.trial_end, plan) : "" });
      res.json({ url: session.url });
    } catch (err) {
      log.error?.("[evklid] Stripe checkout:", err.message);
      res.status(502).json({ error: "Plačilne strani ni bilo mogoče odpreti. Poskusi znova." });
    }
  }));

  // Nadgradnja na višjo stopnjo: Stripe zaračuna razliko za preostanek obdobja takoj (always_invoice), dostop je takoj.
  app.post("/api/billing/upgrade", json, kotOpravilo("placilo", async (req, res) => {
    if (needStripe(res)) return;
    // j še nima s.p.: nadgradnja s proracijo samo v testnem načinu Stripa (EVKLID_STRIPE_LIVE_UPGRADE=1 jo vklopi).
    if (!stripe.testMode && env.EVKLID_STRIPE_LIVE_UPGRADE !== "1") return res.status(503).json({ error: "Nadgradnja trenutno ni na voljo." });
    const p = req.parent;
    if (birthMissing(p)) return res.status(403).json(BIRTH_MISSING_PAY);
    if (isMinor(p)) return res.status(403).json({ error: "Nadgradnjo plača starš. Pošlji mu povezavo za plačilo.", pay_link: true });
    const up = upgradeFor(p);
    const to = up?.options.find((o) => o.key === req.body?.plan);
    if (!to) return res.status(400).json({ error: "Ta nadgradnja ni mogoča." });
    // K-13 (26. 11. 2026): nadgradnja takoj bremeni shranjeno kartico. Seja računa je skupna profilom na napravi,
    // zato kot ob nakupu iste potrditve in zapis o njih, poleg tega geslo računa (kot izvoz; prijava z Apple: reauthHooks).
    if (req.body?.adult !== true || req.body?.withdrawal !== true) return res.status(400).json({ error: "Pred plačilom so potrebne vse potrditve.", consent: true });
    if (!termsAccepted(req.body)) return res.status(400).json(TERMS_ERROR);
    const upKey = `upgrade${p.id}|${req.ip}`;
    if (throttle.blocked(upKey)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez 15 minut." });
    if (acrossThrottle.blocked(`acct${p.id}`)) return res.status(429).json({ error: ACCT_BLOCKED });
    const reauth = async () => {
      for (const fn of reauthHooks) if (await fn(req, p, { revoke: false })) return true;
      return false;
    };
    if (!(await verifyPassword(String(req.body?.password || ""), p.password_hash)) && !(await reauth())) {
      throttle.fail(upKey);
      acrossThrottle.fail(`acct${p.id}`);
      audit(db, { req, parentId: p.id, actor: "parent", action: "plan_upgrade", ok: false });
      return res.status(401).json({ error: "Napačno geslo.", password: true });
    }
    // Zapis potrditev pred bremenitvijo (kot ob nakupu: zapis obstaja, tudi če plačilo nato ne uspe).
    insertBillingConsent(db, { parentId: p.id, email: p.email, kind: "upgrade", lines: [ADULT_TEXT, WITHDRAWAL_TEXT], lang: req.body?.lang, item: subItem(to), odstop: WITHDRAWAL_VERSION });
    try {
      const sub = await stripe.request("GET", `/subscriptions/${p.sub_id}`);
      const item = sub.items?.data?.[0];
      const { prices } = await stripe.ensurePrices("EUR");
      if (!item?.id || !prices[to.key]) throw new Error("ni postavke naročnine");
      // pending_if_incomplete: paket se zamenja šele, ko je razlika plačana; ob zavrnjeni kartici (ali 3-D Secure)
      // ostane stari paket (sicer bi bila višja stopnja odprta brez plačila in naročnina past_due). Čakajoče
      // posodobitve Stripe ne dovolijo spremembe metadata (parent_id je na naročnini že od nakupa).
      const updated = await stripe.request("POST", `/subscriptions/${p.sub_id}`, {
        items: [{ id: item.id, price: prices[to.key] }],
        proration_behavior: "always_invoice",
        payment_behavior: "pending_if_incomplete",
      });
      if (updated.pending_update) {
        return res.status(402).json({ error: "Plačilo razlike ni uspelo, paket ostaja isti. Preveri kartico z gumbom »Upravljaj naročnino in račune« in poskusi znova." });
      }
      await applySubscription(p.id, updated);
      db.prepare("DELETE FROM plan_changes WHERE parent_id = ?").run(p.id);
      audit(db, { req, parentId: p.id, actor: "parent", action: "plan_upgrade" });
      res.json(accountView(req, getParent(p.id)));
    } catch (err) {
      log.error?.("[evklid] Stripe nadgradnja:", err.message);
      res.status(502).json({ error: "Nadgradnja ni uspela. Poskusi znova." });
    }
  }));

  app.post("/api/billing/portal", kotOpravilo("placilo", async (req, res) => {
    if (needStripe(res)) return;
    const p = req.parent;
    if (!p.stripe_customer_id) return res.status(400).json({ error: "Naročnine še nimaš." });
    try {
      // Preklop samo med mesečnim in letnim obdobjem sedanjega paketa (stripe.js ensurePortalConfig).
      const configuration = await stripe.ensurePortalConfig(PAID.has(p.sub_status) && (p.sub_provider || "stripe") === "stripe" ? p.sub_plan : null);
      const s = await stripe.request("POST", "/billing_portal/sessions", { customer: p.stripe_customer_id, return_url: `${baseUrl(req)}/?billing=portal`, configuration });
      res.json({ url: s.url });
    } catch (err) {
      log.error?.("[evklid] Stripe portal:", err.message);
      res.status(502).json({ error: "Strani za upravljanje naročnine ni bilo mogoče odpreti. Poskusi znova." });
    }
  }));

  // opts.noFallback: brez prehoda na drugo naročnino (garancija: vrnjena so vsa plačila); opts.retry: napaka seznama
  // naročnin se vrže naprej (webhook odgovori 500 in Stripe dogodek pošlje znova); opts.adopt: notranji prehod.
  async function applySubscription(parentId, sub, opts = {}) {
    const item = sub.items?.data?.[0];
    const price = item?.price || {};
    const plan = planOfPrice(price);
    const seats = plan?.seats || Number(price.metadata?.seats) || 1;
    const end = sub.current_period_end ?? item?.current_period_end;
    const before = getParent(parentId);
    // Naročnina iz druge trgovine (npr. Apple v aplikaciji za iOS, sub_provider = 'apple'), ki še velja,
    // ima prednost: dogodek Stripa je ne prepiše.
    if (before?.sub_provider && before.sub_provider !== "stripe" && paidActive(before) && sub.id !== before.sub_id) {
      log.error?.("[evklid] Stripe naročnina prezrta: račun ima veljavno naročnino", before.sub_provider, parentId);
      return;
    }
    // Dve naročnini istega kupca (dvojni nakup, zamujen dogodek, pregledi #490 B, #497 A in B). Trenutna ostane, dokler
    // velja; druga postane trenutna samo, če je active/trialing (nikoli past_due, incomplete ali preklicana) in:
    // trenutna ni več active/trialing (npr. past_due v odlogu) ali je druga višji paket (nakup višje stopnje). Obnova
    // druge naročnine istega ali nižjega paketa tako ne preklaplja trenutne.
    const good = (s) => s?.status === "active" || s?.status === "trialing";
    const rank = (s) => monthlyOf(planOfPrice(s?.items?.data?.[0]?.price))?.amount ?? 0;
    const curRank = monthlyOf(planByKey(before?.sub_plan))?.amount ?? 0;
    if (!opts.adopt && before?.sub_id && sub.id !== before.sub_id && paidActive(before)) {
      const curGood = before.sub_status === "active" || before.sub_status === "trialing";
      if (!good(sub) || (curGood && rank(sub) <= curRank)) {
        log.error?.("[evklid] dogodek druge naročnine prezrt (velja trenutna)", parentId, sub.id, sub.status, before.sub_id);
        return;
      }
    }
    // Trenutna ni več active/trialing (konec, unpaid, past_due), kupec pa ima v Stripu drugo active/trialing: velja ta
    // (najvišji paket). Napaka seznama: iz webhooka 500 (ponovna dostava), drugje kot doslej.
    if (!opts.noFallback && before?.sub_id === sub.id && !good(sub) && stripe.enabled && before.stripe_customer_id) {
      let other = null;
      try {
        const list = await stripe.request("GET", "/subscriptions", { customer: before.stripe_customer_id, status: "all", limit: 10 });
        other = (list?.data || []).filter((s) => s?.id && s.id !== sub.id && good(s)).sort((x, y) => rank(y) - rank(x))[0] || null;
      } catch (err) {
        log.error?.("[evklid] druge naročnine ni bilo mogoče preveriti:", err.message);
        if (opts.retry) throw err;
      }
      if (other) {
        log.error?.("[evklid] trenutna naročnina ne velja več, velja druga plačana naročnina istega kupca", parentId, sub.id, other.id);
        return applySubscription(parentId, other, { adopt: true });
      }
    }
    // Zamenjava paketa med veljavno naročnino: zapomnimo si stari paket za zajamčeni AI tega meseca (subGuarantee).
    const planKey = plan?.key || price.lookup_key || price.id || null;
    const fromG = before?.sub_plan && planGuarantee(planByKey(before.sub_plan));
    if (fromG && planKey && planKey !== (planByKey(before.sub_plan)?.key || before.sub_plan) && paidActive(before) && before.sub_id === sub.id) {
      // Druga zamenjava v istem mesecu: dnevi pred prvo ostanejo pri prvotnem deležu (plans.js upgradeFromUsd).
      const prev = JSON.parse(kv.get(`ai_upgrade_${parentId}`) || "null");
      const now = Date.now();
      const usd = upgradeFromUsd(prev?.sub === sub.id ? prev : null, fromG.usd || 0, now, paidWindow(before, now));
      kv.set(`ai_upgrade_${parentId}`, JSON.stringify({ from: before.sub_plan, usd, at: now, sub: sub.id }));
    }
    update(parentId, {
      // Prvo neuspelo plačilo začne odlog (GRACE_DAYS); ob uspešnem plačilu se ponastavi.
      past_due_since: sub.status === "past_due" ? before?.past_due_since || new Date().toISOString() : null,
      sub_id: sub.id,
      sub_status: sub.status,
      sub_plan: plan?.key || price.lookup_key || price.id || null,
      sub_seats: seats,
      sub_period_end: end ? new Date(end * 1000).toISOString() : null,
      sub_cancel_at_period_end: sub.cancel_at_period_end ? 1 : 0,
    });
    if (sub.status === "active") await maybeRewardReferral(parentId);
  }

  async function syncCustomer(p) {
    if (!p.stripe_customer_id) return;
    const list = await stripe.request("GET", "/subscriptions", { customer: p.stripe_customer_id, status: "all", limit: 10 });
    const subs = list.data || [];
    // Najprej active/trialing z najvišjim paketom (ne past_due pred aktivno, pregled #497 B P3-2), nato past_due, nato najnovejša.
    const rank = (s) => monthlyOf(planOfPrice(s?.items?.data?.[0]?.price))?.amount ?? 0;
    const good = subs.filter((s) => s.status === "active" || s.status === "trialing").sort((a, b) => rank(b) - rank(a));
    const best = good[0] || subs.find((s) => PAID.has(s.status)) || [...subs].sort((a, b) => b.created - a.created)[0];
    if (best) await applySubscription(p.id, best, { adopt: true });
  }

  // Največ en klic Stripa na 5 s za istega starša (vrnitev v aplikacijo po plačilu, public/pay-ui.js
  // watchReturnFromPay, in več zavihkov hkrati); vmes stanje iz baze.
  const syncedAt = new Map();
  app.post("/api/billing/sync", kotOpravilo("placilo", async (req, res) => {
    if (needStripe(res)) return;
    const now = Date.now();
    const id = req.parent.id;
    if (now - (syncedAt.get(id) || 0) < 5000) return res.json(accountView(req, getParent(id)));
    syncedAt.set(id, now);
    if (syncedAt.size > 5000) for (const [k, at] of syncedAt) if (now - at >= 5000) syncedAt.delete(k);
    try {
      await syncCustomer(req.parent);
    } catch (err) {
      log.error?.("[evklid] Stripe sync:", err.message);
    }
    res.json(accountView(req, getParent(req.parent.id)));
  }));

  // Priporočilo: ko povabljeni prvič plača, oba dobita mesec brezplačno.
  async function giveFreeMonth(p) {
    if (stripe.enabled && p.stripe_customer_id && PAID.has(p.sub_status)) {
      try {
        await stripe.request("POST", `/customers/${p.stripe_customer_id}/balance_transactions`, {
          // Dobropis v višini mesečne cene naročnikovega paketa (tudi starega »2 otroka«).
          amount: -(monthlyOf(planByKey(p.sub_plan))?.amount ?? monthlyAmount(p.sub_seats || 1, planByKey(p.sub_plan)?.currency || "EUR")),
          currency: (planByKey(p.sub_plan)?.currency || "EUR").toLowerCase(),
          description: "Evklid: brezplačni mesec (priporočilo)",
        });
        return "credit";
      } catch (err) {
        log.error?.("[evklid] dobropis ni uspel, dodajam dneve:", err.message);
      }
    }
    const from = Math.max(Date.now(), Date.parse(p.bonus_until || 0) || 0);
    update(p.id, { bonus_until: isoIn(REFERRAL_DAYS, from) });
    return "bonus";
  }

  async function maybeRewardReferral(parentId) {
    const p = getParent(parentId);
    if (!p?.referred_by || p.referral_rewarded) return;
    if (db.prepare("UPDATE parents SET referral_rewarded = 1 WHERE id = ? AND referral_rewarded = 0").run(p.id).changes === 0) return;
    const referrer = getParent(p.referred_by);
    const referredReward = await giveFreeMonth(getParent(p.id));
    const referrerReward = referrer ? await giveFreeMonth(referrer) : null;
    db.prepare("INSERT INTO referral_rewards (referrer_id, referred_id, referrer_reward, referred_reward) VALUES (?, ?, ?, ?)").run(
      referrer?.id ?? null,
      p.id,
      referrerReward,
      referredReward,
    );
    const appUrl = baseUrl(null);
    if (referrer) await sendMail(referrer.email, { ...referralRewardEmail(appUrl), nujno: false }); // SRV-002: nagrada je že vpisana
    await sendMail(p.email, { ...referralRewardEmail(appUrl), nujno: false });
  }

  billing = mountBilling(app, {
    specialOf,
    paidPeriods,
    credits,
    db,
    offersFor,
    store,
    stripe,
    log,
    json,
    kv,
    promo,
    getParent,
    update,
    childIds,
    ownerOf,
    ensureCustomer,
    accessOf,
    baseUrl,
    sendMail,
    currencyOf,
    isMinor,
    birthMissing,
    applySubscription,
    syncCustomer,
    hasSchoolChild: (parentId) => childIds(parentId).some((id) => schools.hasLicence(id)),
    levelOf,
    planForParent: planForAccount,
    aiUsage,
    ageOf: ageOfStudent,
  });
  gifts = mountGifts(app, { db, stripe, json, log, getParent, ensureCustomer, baseUrl, isMinor, birthMissing, paidActive, pilotOf: (p) => isPilotParent(p) });
  podari = mountPodari(app, { db, stripe, json, log, ensureCustomer, baseUrl, isMinor, birthMissing, pilotOf: (p) => isPilotParent(p) });
  // Garancija: ob vračilu se naročnina takoj prekliče (profili preidejo na brezplačni paket).
  // Vračilo zajame vsa plačila naročnin kupca (garancija.js refundAll), zato prekličemo vse njegove veljavne naročnine
  // (dvojni nakup) in ne preidemo na drugo (pregled #497 B, N8). Napaka seznama ustavi vračilo (skrbnik poskusi znova).
  async function cancelSubscription(p) {
    const list = p.stripe_customer_id ? await stripe.request("GET", "/subscriptions", { customer: p.stripe_customer_id, status: "all", limit: 100 }) : null;
    for (const s of list?.data || []) {
      if (s?.id && s.id !== p.sub_id && PAID.has(s.status)) await stripe.request("DELETE", `/subscriptions/${s.id}`);
    }
    const sub = await stripe.request("DELETE", `/subscriptions/${p.sub_id}`);
    await applySubscription(p.id, sub?.id ? sub : { ...p, id: p.sub_id, status: "canceled", items: { data: [{ price: { lookup_key: p.sub_plan } }] } }, { noFallback: true });
  }
  // Odstop od pogodbe: prekliče samo naročnino, od katere je kupec odstopil (p.sub_id); že preklicana = uspeh.
  async function cancelOneSubscription(p) {
    if (!String(p?.sub_id || "").startsWith("sub_")) return;
    let sub = null;
    try {
      sub = await stripe.request("DELETE", `/subscriptions/${p.sub_id}`);
    } catch (err) {
      // Že preklicana: samo resource_missing ali naročnina, ki jo Stripe vrne kot canceled.
      let gone = err?.stripe?.code === "resource_missing";
      if (!gone) gone = (await stripe.request("GET", `/subscriptions/${p.sub_id}`).catch(() => null))?.status === "canceled";
      if (!gone) throw err;
    }
    await applySubscription(p.id, sub?.id ? sub : { ...p, id: p.sub_id, status: "canceled", items: { data: [{ price: { lookup_key: p.sub_plan } }] } }, { noFallback: true });
  }
  guarantee = mountGuarantee(app, { db, stripe, json, log, getParent, childIds, levelOf, paidActive, isMinor, birthMissing, cancelSubscription, addonOf: podari.addonOf });
  // Funkcija za odstop od pogodbe (ZVPot-1A 138.a člen): /odstop.html, potrdilo o prejemu, vračilo in preklic (server/placila/odstop.js).
  withdrawals = mountWithdrawal(app, {
    db,
    stripe,
    json,
    log,
    getParent,
    quote: (p, now) => billing.withdrawalQuote(p, now),
    cancelSub: cancelOneSubscription,
    passes: billing.passes,
    credits,
    sendMail,
    baseUrl,
    isMinor,
    ownerOk: (req) => !lockable(req.parent) || accountLocks.isUnlocked(req.parent.id, req.deviceId),
  });
  app.locals.withdrawals = withdrawals; // testi: dnevni ponovni poskus potrdil (retryAcks)
  for (const nastavi of pozni) nastavi({ withdrawals, billing, gifts, guarantee, podari }); // meje-racuna.js, poti-prijava.js, poti-racun.js

  // Naročnina iz dogodka: sveže stanje iz Stripa (dogodki lahko pridejo v napačnem vrstnem redu).
  async function freshSubscription(obj) {
    if (!stripe.enabled || !obj?.id) return obj;
    try {
      const fresh = await stripe.request("GET", `/subscriptions/${obj.id}`);
      return fresh?.id === obj.id ? fresh : obj;
    } catch (err) {
      log.error?.("[evklid] sveža naročnina:", err.message);
      return obj;
    }
  }

  // Vsak dogodek obdelamo enkrat; ob napaki odgovorimo 500, da ga Stripe pošlje znova.
  async function handleEvent(event) {
    const obj = event.data?.object || {};
    // Plačilo, ki ga ni mogoče pripisati nobenemu računu (izbrisan račun, ponovno uporabljen id): zapis za ročno vračilo
    // (kv stripe_unmatched:<id dogodka>, ponoven-id.js). Samo pri dogodkih plačila, ne pri vsaki posodobitvi.
    const paying = /^checkout\.session\.(completed|async_payment_succeeded)$|^customer\.subscription\.created$/.test(event.type);
    const record = paying ? unmatchedRecorder(kv, event) : null;
    // Stara naročnina brez uid (prehod 24 h po namestitvi): ni pripisana, a tudi ni zapis »za vračilo«, ker jo
    // checkout.session.completed iste seje pripiše pravemu lastniku (ponovni pregled #511 B, P3-B). Napad tam
    // ujame preverjanje seje, ki ima svoj zapis.
    const unmatched = record && (event.type === "customer.subscription.created" ? (why, n) => why !== "brez_uid" && record(why, n) : record);
    // Po stranki; po id iz metapodatkov samo ob enakem parent_uid (ponovno uporabljen id, ponoven-id.js).
    const parentFor = () =>
      parentByCustomer(obj.customer) || (obj.metadata?.parent_id && parentFromMeta(getParent, obj.metadata.parent_id, obj, log, event.type, unmatched));
    switch (event.type) {
      case "checkout.session.completed":
      case "checkout.session.async_payment_succeeded": {
        if (obj.metadata?.kind === "pass") {
          billing.completePassSession(obj, unmatched);
          break;
        }
        if (obj.metadata?.kind === "credit") {
          billing.completeCreditSession(obj, unmatched);
          break;
        }
        if (obj.metadata?.kind === "gift") {
          gifts.complete(obj, unmatched);
          break;
        }
        if (obj.metadata?.kind === "podari") {
          podari.complete(obj, unmatched);
          break;
        }
        if (obj.metadata?.pay_link && obj.subscription && stripe.enabled) {
          await billing.completeSubSession(obj, unmatched);
          break;
        }
        const p = parentFor() || (!obj.metadata?.parent_id && parentFromMeta(getParent, obj.client_reference_id, obj, log, event.type, unmatched));
        if (!p) break;
        if (!p.stripe_customer_id && obj.customer) update(p.id, { stripe_customer_id: obj.customer });
        if (obj.subscription && stripe.enabled) await applySubscription(p.id, await stripe.request("GET", `/subscriptions/${obj.subscription}`));
        break;
      }
      case "customer.subscription.created":
      case "customer.subscription.updated":
      case "customer.subscription.deleted": {
        const p = parentFor();
        if (p) await applySubscription(p.id, await freshSubscription(obj), { retry: true });
        break;
      }
      case "invoice.paid": {
        const p = parentFor();
        // Dejansko plačilo obdobja brez DDV in popustov (meja AI, vračilo; pregled #462 A2). Pred invoicePaid, da je
        // dodatek »Podari« na tem računu še prepoznan.
        if (p) paidPeriods.record(p.id, obj, { country: p.country, addonCents: podari.addonOf(obj).amount });
        podari.invoicePaid(obj); // stari dodatek »Podari Evklid« pri prvem plačilu naročnine (novih ni)
        // Nagrada za priporočilo šele ob plačilu naročnine (sam dodatek ob začetku preizkusa ne šteje).
        if (p && obj.amount_paid - podari.addonOf(obj).amount > 0) await maybeRewardReferral(p.id);
        break;
      }
      case "invoice.payment_failed": {
        const p = parentFor();
        if (!p) break;
        const claim = db.prepare("INSERT OR IGNORE INTO email_log (parent_id, kind, period) VALUES (?, 'payment_failed', ?)").run(p.id, String(obj.id || ""));
        if (claim.changes) await sendMail(p.email, paymentFailedEmail(baseUrl(null) + "/", GRACE_DAYS));
        break;
      }
      // Vračilo ali spor pri paketu pred testom: paket se takoj konča.
      case "charge.refunded": {
        // Vračilo plačila naročnine (tudi delno, npr. odstop): vrnjeni del ne šteje več v plačilo obdobja, meja AI
        // se zniža takoj (pregled #462 S1). Naročnino prekliče skrbnik (ali kupec) posebej.
        {
          const inv = typeof obj.invoice === "string" ? obj.invoice : obj.invoice?.id;
          const rp = inv && obj.amount > 0 ? parentByCustomer(obj.customer) : null;
          if (rp && paidPeriods.refund(rp.id, inv, obj.amount_refunded / obj.amount)) log.info?.("[evklid] vračilo naročnine: meja AI znižana", rp.id);
        }
        // Vračilo dokupa: kredit se odvzame (porabljeni del ostane porabljen).
        if (obj.amount_refunded > 0 && credits.refund(obj.payment_intent)) break;
        // »Podari«: samostojen nakup se konča tu; dodatek je na plačilu naročnine, zato obdelava teče naprej.
        if (obj.amount_refunded > 0 && podari.end(obj.payment_intent, "refunded", obj) === "month") break;
        const pass = billing.passes.byPayment(obj.payment_intent);
        if (pass && obj.amount_refunded > 0) billing.passes.end(pass.id, "refunded"); // tudi delno vračilo ob odstopu
        if (obj.amount_refunded > 0) gifts.end(obj.payment_intent, "refunded"); // darilna koda: tudi delno vračilo
        break;
      }
      case "charge.dispute.created": {
        if (credits.refund(obj.payment_intent)) break;
        if (gifts.end(obj.payment_intent, "disputed")) break;
        if (podari.end(obj.payment_intent, "disputed") === "month") break;
        const pass = billing.passes.byPayment(obj.payment_intent);
        if (pass) {
          billing.passes.end(pass.id, "disputed");
          break;
        }
        // Spor pri naročnini: naročnina se takoj prekliče, profili preidejo na brezplačni paket.
        if (!stripe.enabled || !obj.charge) break;
        const charge = await stripe.request("GET", `/charges/${obj.charge}`);
        const p = parentByCustomer(charge.customer);
        const inv = charge.invoice ? await stripe.request("GET", `/invoices/${typeof charge.invoice === "string" ? charge.invoice : charge.invoice.id}`) : null;
        const disputedSub = typeof inv?.subscription === "string" ? inv.subscription : inv?.subscription?.id;
        // Plačilo brez računa naročnine je enkratno (dokup, ki je že vrnjen, paket izbrisanega profila …): naročnine, ki
        // jo starš plačuje, ne prekličemo zaradi spora pri drugem nakupu; skrbnik ga reši v Stripu.
        if (!disputedSub) {
          log.error?.("[evklid] spor pri enkratnem plačilu, ki ga v bazi ni (naročnina ostane)", p?.id ?? null, obj.payment_intent || obj.charge);
          break;
        }
        if (p?.sub_id && PAID.has(p.sub_status) && (p.sub_provider || "stripe") === "stripe" && disputedSub === p.sub_id) {
          const sub = await stripe.request("DELETE", `/subscriptions/${p.sub_id}`);
          await applySubscription(p.id, sub?.id ? sub : { ...p, id: p.sub_id, status: "canceled", items: { data: [{ price: { lookup_key: p.sub_plan } }] } });
          log.error?.("[evklid] spor pri plačilu: naročnina preklicana", p.id);
        }
        break;
      }
    }
    // Potrdilo o nakupu po e-pošti (trajni nosilec, #765 točka 3): enkrat na plačano sejo, ne glede na vrsto nakupa.
    if (/^checkout\.session\.(completed|async_payment_succeeded)$/.test(event.type)) {
      await sendPurchaseConfirmation({ db, session: obj, sendMail, appUrl: baseUrl(null), log });
    }
  }

  // Oznaka prevzema dogodka Stripe (točka A7) in čas, po katerem velja prevzem za opuščen.
  const PREVZEM = "v obdelavi";
  const PREVZEM_MS = 5 * 60 * 1000;
  app.post("/api/stripe/webhook", express.raw({ type: "*/*", limit: "1mb" }), kotOpravilo("webhook Stripe", async (req, res) => {
    const raw = Buffer.isBuffer(req.body) ? req.body.toString("utf8") : "";
    if (!verifyWebhook(raw, req.get("stripe-signature"), webhookSecret)) return res.status(400).json({ error: "Neveljaven podpis." });
    let event;
    try {
      event = JSON.parse(raw);
    } catch {
      return res.status(400).json({ error: "Neveljaven JSON." });
    }
    const id = typeof event.id === "string" && event.id ? event.id.slice(0, 100) : null;
    let oznaka = null; // oznaka prevzema te dostave (točka A7)
    if (id) {
      db.prepare("INSERT OR IGNORE INTO billing_events (id, type) VALUES (?, ?)").run(id, String(event.type || "").slice(0, 100));
      // Točka A7: dogodek prevzamemo atomarno (en stavek UPDATE). Druga sočasna dostava istega dogodka ga ne obdela še
      // enkrat, ampak dobi 409 in jo Stripe ponovi pozneje. Prevzem, star več kot PREVZEM_MS (proces je med obdelavo
      // padel), se lahko prevzame znova; oznaka je v stolpcu error, zato shema ostane ista.
      const zdaj = Date.now();
      oznaka = `${PREVZEM} ${zdaj}`;
      const prevzet = db
        .prepare(
          `UPDATE billing_events SET error = ? WHERE id = ? AND processed_at IS NULL
             AND (error IS NULL OR error NOT LIKE '${PREVZEM} %' OR CAST(substr(error, ${PREVZEM.length + 2}) AS INTEGER) < ?)`,
        )
        .run(oznaka, id, zdaj - PREVZEM_MS).changes;
      if (!prevzet) {
        if (db.prepare("SELECT processed_at FROM billing_events WHERE id = ?").get(id)?.processed_at) return res.json({ received: true, duplicate: true });
        return res.status(409).json({ error: "Dogodek je že v obdelavi." });
      }
    }
    try {
      await handleEvent(event);
      if (id) db.prepare("UPDATE billing_events SET processed_at = datetime('now'), error = NULL WHERE id = ?").run(id);
      res.json({ received: true });
    } catch (err) {
      log.error?.("[evklid] webhook:", event.type, err.message);
      // Predpona »napaka:« loči sporočilo od oznake prevzema (sporočilo »v obdelavi …« dogodka ne sme zakleniti).
      // Samo če je prevzem še naš: dolga obdelava, ki jo je po PREVZEM_MS prevzela druga dostava, ne pobriše njene oznake.
      if (id) db.prepare("UPDATE billing_events SET error = ? WHERE id = ? AND error = ?").run(`napaka: ${String(err.message).slice(0, 290)}`, id, oznaka);
      res.status(500).json({ error: "Napaka pri obdelavi." });
    }
  }));

  return { maybeRewardReferral, withdrawals, billing, gifts, guarantee, podari };
}
