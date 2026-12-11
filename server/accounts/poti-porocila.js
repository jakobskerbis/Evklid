// Poti računov (del mountAccounts v ./index.js): tedensko poročilo, opomniki cilja in neaktivni računi.
import { audit } from "../varnost/dnevnik-dostopov.js";
import { inactiveEmail } from "./email.js";
import { buildWeeklyReport, weekKey } from "./weekly.js";
import { buildGoalReminder, reminderDays, ljNow, vadilDanes } from "./goal-reminder.js";
import { eraseAccount } from "./izbris.js";
import { runInactive, neaktivniVklopljeni } from "./neaktivni.js";
import { kotOpravilo, opravila } from "../proces/opravila.js";

export function namestiPorocila(app, ctx) {
  const {
    baseUrl, db, children, selfIds, aiUsage, childIds, sendMail, mailer, selfOnly, isMinor, isAdminEmail, log, stripeCustomerToForget, guests,
    recordPilotDeletion, clearPilotLevels, forgetStripeCustomer, omejitev,
  } = ctx;

  // --- tedensko poročilo ---
  const unsubscribeUrlOf = (p, req) => `${baseUrl(req)}/api/account/unsubscribe?token=${encodeURIComponent(p.unsubscribe_token)}`;
  const reportFor = (p, req) =>
    buildWeeklyReport(db, p, children(p.id), {
      appUrl: baseUrl(req) + "/",
      unsubscribeUrl: unsubscribeUrlOf(p, req),
      selfIds: selfIds(p.id),
      aiOf: (id) => aiUsage.studentMonth(id),
    });
  // Odjava z enim klikom v Gmailu, Yahooju, Outlooku (RFC 8058): program za pošto pošlje POST na isti naslov (P7).
  const reportMail = (p, req) => ({
    ...reportFor(p, req),
    headers: { "List-Unsubscribe": `<${unsubscribeUrlOf(p, req)}>`, "List-Unsubscribe-Post": "List-Unsubscribe=One-Click" },
  });

  app.get("/api/account/weekly-report/preview", (req, res) => res.type("html").send(reportFor(req.parent, req).html));

  // Ročno pošiljanje poročila: vsak klic je e-pošta, zato meja na račun (SRV-002: brez nje je en račun lahko porabil
  // kvoto pošiljanja za vse, tudi za potrditve in nova gesla). Trajni meji (ponovni zagon ju ne ponastavi): 3 poslana
  // poročila na dan (šteje samo uspešno poslano; pošiljanje v teku šteje, da hkratni kliki ne obidejo meje) in 10
  // poskusov na dan (tudi neuspelih: ponavljanje ob izpadu Resend ne pošilja v nedogled).
  const rocnoPorocilo = omejitev("porocilo-poslano", 3, 24 * 3600000);
  const rocnoPoskusi = omejitev("porocilo-poskusi", 10, 24 * 3600000);
  app.post("/api/account/weekly-report/send", kotOpravilo("poročilo", async (req, res) => {
    const p = req.parent;
    if (p.is_guest) return res.status(400).json({ error: "Najprej ustvari račun." });
    if (!childIds(p.id).length) return res.status(400).json({ error: "Najprej dodaj profil." });
    if (rocnoPorocilo.blocked(p.id)) {
      const poslanih = rocnoPorocilo.zapis(p.id)?.count ?? 0;
      return res.status(429).json({ error: poslanih >= 3 ? "Poročilo je bilo danes poslano že trikrat. Poskusi jutri." : "Pošiljanje poročila že poteka. Počakaj trenutek." });
    }
    if (rocnoPoskusi.blocked(p.id)) return res.status(429).json({ error: "Danes je bilo preveč poskusov pošiljanja. Poskusi jutri." });
    // Skupna kvota e-pošte (SRV-002) dosežena: ne porabi uporabnikovega poskusa.
    const kvota = mailer.kvota?.dovoli(false);
    if (kvota && !kvota.ok) return res.status(503).json({ error: /počaka/.test(kvota.razlog) ? "Pošiljanje e-pošte trenutno ne deluje. Poskusi čez nekaj minut." : "Pošiljanje poročil je danes začasno ustavljeno. Poskusi jutri." });
    rocnoPoskusi.fail(p.id);
    const koncaj = rocnoPorocilo.zacni(p.id);
    let ok = false;
    try {
      ok = await sendMail(p.email, { ...reportMail(p, req), nujno: false });
      if (ok) rocnoPorocilo.fail(p.id);
    } finally {
      koncaj();
    }
    res.status(ok ? 200 : 502).json(ok ? { ok: true, dev: !mailer.enabled } : { error: "Pošiljanje ni uspelo." });
  }));

  async function sendWeeklyAll(now = new Date()) {
    const period = weekKey(now);
    // Najprej tisti, ki so poročilo dobili najdlje nazaj (ali nikoli): če skupna kvota e-pošte (SRV-002) ustavi
    // pošiljanje, naslednji teden ne izpadejo isti starši.
    const parents = db.prepare(`SELECT p.* FROM parents p WHERE p.weekly_email = 1 AND p.email_verified_at IS NOT NULL
      ORDER BY (SELECT MAX(e.period) FROM email_log e WHERE e.parent_id = p.id AND e.kind = 'weekly' AND e.ok IS NOT 0) IS NOT NULL,
        (SELECT MAX(e.period) FROM email_log e WHERE e.parent_id = p.id AND e.kind = 'weekly' AND e.ok IS NOT 0), p.id`).all();
    let sent = 0;
    for (const p of parents) {
      if (!childIds(p.id).length) continue;
      // Že poslano ta teden: poročila ne sestavljamo znova (urnik teče vsakih 30 minut).
      if (db.prepare("SELECT 1 FROM email_log WHERE parent_id = ? AND kind = 'weekly' AND period = ?").get(p.id, period)) continue;
      const report = reportMail(p, null);
      if (report.quiet) continue; // dva tedna brez vaje: ne pošiljamo praznih poročil
      // Zaustavitev (REV-SRV-001): naslednjega prejemnika ne zasedemo; ostali dobijo poročilo ob naslednjem teku.
      if (opravila.zaprto) break;
      // Skupna kvota (SRV-002): nenujna pošta se ustavi pred rezervo; neposlani ostanejo za naslednji zagon urnika.
      if (mailer.kvota && !mailer.kvota.dovoli(false).ok) break;
      const claim = db.prepare("INSERT OR IGNORE INTO email_log (parent_id, kind, period) VALUES (?, 'weekly', ?)").run(p.id, period);
      if (!claim.changes) continue;
      const ok = await sendMail(p.email, { ...report, nujno: false });
      if (!ok) db.prepare("UPDATE email_log SET ok = 0 WHERE parent_id = ? AND kind = 'weekly' AND period = ?").run(p.id, period);
      else sent++;
    }
    return sent;
  }

  // --- dnevni opomnik do datuma cilja (od OPOMNIK_URA v Ljubljani, enkrat na dan za vsakega otroka) ---
  // Ne, če je otrok ta dan že vadil; račun »Zame« dobi besedilo v 2. osebi (buildGoalReminder self).
  async function sendGoalRemindersAll(now = new Date()) {
    const { date } = ljNow(now);
    const goalSent = db.prepare("SELECT 1 FROM email_log WHERE parent_id = ? AND kind = 'goal' AND period = ?");
    const parents = db.prepare("SELECT * FROM parents WHERE email_verified_at IS NOT NULL").all();
    let sent = 0;
    for (const p of parents) {
      if (opravila.zaprto) break; // zaustavitev: ostali ob naslednjem teku (REV-SRV-001)
      const self = selfOnly(p.id);
      for (const child of children(p.id)) {
        const n = reminderDays(child, date);
        if (n === null) continue;
        const period = `${date}:${child.id}`;
        // Že poslan danes: brez poizvedbe o vaji. Sicer vadilDanes (ena omejena poizvedba), nato zasedba.
        if (goalSent.get(p.id, period) || vadilDanes(db, child.id, date)) continue;
        if (opravila.zaprto) break;
        if (mailer.kvota && !mailer.kvota.dovoli(false).ok) return sent; // SRV-002: rezerva kvote ostane nujni pošti
        const claim = db.prepare("INSERT OR IGNORE INTO email_log (parent_id, kind, period) VALUES (?, 'goal', ?)").run(p.id, period);
        if (!claim.changes) continue;
        const ok = await sendMail(p.email, { ...buildGoalReminder(child, n, { appUrl: baseUrl(null) + "/", self }), nujno: false });
        if (!ok) db.prepare("UPDATE email_log SET ok = 0 WHERE parent_id = ? AND kind = 'goal' AND period = ?").run(p.id, period);
        else sent++;
      }
    }
    return sent;
  }

  // --- neaktivni računi (./neaktivni.js; samo z EVKLID_NEAKTIVNI=1, enkrat na dan po 10.00 v Ljubljani) ---
  const inactiveCtx = () => ({
    db,
    sendMail,
    isMinor,
    selfOnly,
    childIds,
    isAdminEmail,
    email: inactiveEmail,
    appUrl: baseUrl(null) + "/",
    audit: (o) => audit(db, o),
    log,
    // Ista pot kot DELETE /api/account (plačane račune neaktivni.js izpusti, zato brez preklica naročnine). check() v
    // transakciji: ponovno preverjanje mirovanja in zapis v dnevnik dostopov pred izbrisom.
    erase: (p, check) => {
      const stranka = stripeCustomerToForget(p);
      eraseAccount(db, p.id, {
        guests,
        transaction: true,
        log,
        before: () => {
          check();
          recordPilotDeletion(p);
          clearPilotLevels(p.id);
        },
      });
      forgetStripeCustomer(stranka);
    },
  });
  async function inactiveDaily(now = new Date(), { force = false } = {}) {
    if (!neaktivniVklopljeni()) return null;
    // Brez Resenda ne gre nobeno obvestilo, zato tudi nobenega izbrisa.
    if (!mailer.enabled) return null;
    const day = ljNow(now).date;
    if (!force && (ljNow(now).hour < 10 || db.prepare("SELECT value FROM kv WHERE key = 'neaktivni_dan'").get()?.value === day)) return null;
    db.prepare("INSERT INTO kv (key, value) VALUES ('neaktivni_dan', ?) ON CONFLICT(key) DO UPDATE SET value = excluded.value").run(day);
    const out = await runInactive(inactiveCtx(), { now: now.getTime() });
    if (out.obvestilo || out.izbris) log.info?.(`[evklid] neaktivni računi: ${JSON.stringify(out)}`);
    return out;
  }
  // Skrbniško poročilo brez e-pošte in izbrisa: koliko računov bi dobilo obvestilo in koliko bi bilo izbrisanih.
  app.get("/api/admin/neaktivni", async (req, res) => {
    if (!req.parent?.is_admin) return res.status(403).json({ error: "Samo za skrbnika." });
    const out = await runInactive(inactiveCtx(), { dryRun: true });
    res.json({ vklopljeno: neaktivniVklopljeni(), eposta: mailer.enabled, ...out });
  });

  return { sendWeeklyAll, sendGoalRemindersAll, inactiveDaily };
}
