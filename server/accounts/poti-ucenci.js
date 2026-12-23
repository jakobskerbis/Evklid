// Poti računov (del mountAccounts v ./index.js): profili otrok (GET/POST /api/students, odklep, geslo profila).
import { neprimernoIme, NEPRIMERNO_IME } from "../varnost/ime-oznaka.js";
import { verifyPassword, hashPassword, readCookie } from "./auth.js";
import { audit } from "../varnost/dnevnik-dostopov.js";
import { PRIVACY_VERSION } from "./plans.js";
import { deviceLabel } from "./devices.js";
import { cleanText } from "./settings.js";
import { minAgeOf, ageOn } from "./age.js";
import { checkProfilePassword } from "./profile-lock.js";
import { setSource } from "../pilot/rast.js";
import { CONSENT_TEXT, SELF_CONSENT_TEXT } from "./skupno.js";

export function namestiUcence(app, ctx) {
  const {
    json, children, profileLockOn, locks, db, profileThrottle, acrossThrottle, ownerOf, ACCT_BLOCKED, sessions, devices, childIds, accountLocks,
    isMinor, profileSeats, store, confirmOwner, noPassword, update,
  } = ctx;

  // --- otroci (nadomesti osnovni GET/POST /api/students) ---
  // Zaklenjen profil (ima geslo, na tej napravi ni odklenjen): samo ime, nastavitve šele po odklepu.
  // needs_password: profil še nima gesla; aplikacija ob odprtju zahteva, da ga nastaviš (gost ne).
  app.get("/api/students", (req, res) => {
    const p = req.parent;
    res.json(
      children(p.id).map((c) => {
        if (p.is_guest) return c;
        if (!profileLockOn(p)) return c;
        if (locks.locked(c.id, req.deviceId)) return { id: c.id, name: c.name, locked: true };
        return { ...c, needs_password: !locks.hasPassword(c.id) };
      }),
    );
  });

  // Odklep profila na tej napravi z geslom profila. Profil brez gesla: { password, set: true } nastavi prvo geslo.
  app.post("/api/students/:id/unlock", json, async (req, res) => {
    const p = req.parent;
    const id = Number(req.params.id);
    if (p.is_guest) return res.json({ ok: true });
    const pw = req.body?.password;
    if (!locks.hasPassword(id)) {
      if (req.body?.set !== true) return res.status(409).json({ error: "Profil še nima gesla. Nastavi ga.", needs_password: true });
      const bad = checkProfilePassword(pw);
      if (bad) return res.status(400).json({ error: bad });
      await locks.setPassword(id, pw);
      locks.unlock(id, req.deviceId);
      audit(db, { req, parentId: p.id, action: "profile_password_set", target: `student:${id}` });
      return res.json({ ok: true });
    }
    const key = `${id}|${req.ip}`;
    if (profileThrottle.blocked(key)) return res.status(429).json({ error: "Preveč napačnih poskusov. Poskusi čez 15 minut." });
    // Meja za profil na vseh omrežjih ima okno 1 ure (acrossThrottle).
    if (acrossThrottle.blocked(`profile${id}`)) return res.status(429).json({ error: "Preveč napačnih poskusov. Poskusi čez eno uro." });
    if (!(await locks.verify(id, pw))) {
      profileThrottle.fail(key);
      acrossThrottle.fail(`profile${id}`);
      audit(db, { req, parentId: p.id, action: "profile_unlock_fail", target: `student:${id}`, ok: false });
      return res.status(401).json({ error: "Napačno geslo profila." });
    }
    profileThrottle.reset(key);
    locks.unlock(id, req.deviceId);
    res.json({ ok: true });
  });

  // Novo geslo profila (sprememba ali pozabljeno geslo): potrdi ga geslo računa ali sedanje geslo profila.
  app.post("/api/account/profile-password", json, async (req, res) => {
    const p = req.parent;
    if (p.is_guest) return res.status(403).json({ error: "Najprej ustvari račun v zavihku Račun.", guest: true });
    const id = Number(req.body?.student_id);
    if (!Number.isInteger(id) || ownerOf(id) !== p.id) return res.status(404).json({ error: "Učenec ne obstaja." });
    const key = `acct${p.id}|${req.ip}`;
    if (profileThrottle.blocked(key)) return res.status(429).json({ error: "Preveč napačnih poskusov. Poskusi čez 15 minut." });
    if (acrossThrottle.blocked(`acct${p.id}`)) return res.status(429).json({ error: ACCT_BLOCKED });
    const auth = String(req.body?.auth ?? "");
    if (!(await verifyPassword(auth, p.password_hash)) && !(await locks.verify(id, auth))) {
      profileThrottle.fail(key);
      acrossThrottle.fail(`acct${p.id}`);
      audit(db, { req, parentId: p.id, action: "profile_password_set", target: `student:${id}`, ok: false });
      return res.status(401).json({ error: "Napačno geslo računa." });
    }
    const bad = checkProfilePassword(req.body?.password);
    if (bad) return res.status(400).json({ error: bad });
    profileThrottle.reset(key);
    await locks.setPassword(id, req.body.password);
    audit(db, { req, parentId: p.id, action: "profile_password_set", target: `student:${id}` });
    res.json({ ok: true });
  });

  // Ta naprava prevzame profil (druga naprava se ustavi ob naslednji zahtevi).
  app.post("/api/students/:id/claim", (_req, res) => res.json({ ok: true }));

  // Odjava z vseh drugih naprav: seje staršev in odprti profili.
  const odjaviDruge = (req) => {
    sessions.destroyOthers(req.parent.id, readCookie(req));
    devices.releaseOthers(childIds(req.parent.id), req.deviceId);
    locks.lockOtherDevices(childIds(req.parent.id), req.deviceId);
    accountLocks.lockAll(req.parent.id);
    accountLocks.unlock(req.parent.id, req.deviceId);
  };
  app.post("/api/account/logout-others", (req, res) => {
    odjaviDruge(req);
    res.json({ ok: true });
  });

  // Novo geslo računa v zavihku Račun (UX-164): { password: sedanje, new_password }. Meja poskusov in dnevnik napačnih sta v
  // confirmOwner. Ta naprava ostane prijavljena, vse druge se odjavijo; že poslana povezava za ponastavitev ne velja več.
  // Račun brez gesla (Apple) ga nastavi s povezavo iz e-pošte (/api/auth/forgot).
  app.post("/api/account/password", json, async (req, res) => {
    const p = req.parent;
    if (p.is_guest) return res.status(403).json({ error: "Najprej ustvari račun v zavihku Račun.", guest: true });
    if (noPassword(p)) return res.status(400).json({ error: "Račun nima gesla.", no_password: true });
    const novo = typeof req.body?.new_password === "string" ? req.body.new_password : "";
    if (novo.length < 8) return res.status(400).json({ error: "Geslo mora imeti vsaj 8 znakov.", short: true });
    const ok = await confirmOwner(req);
    if (ok === "throttled") return res.status(429).json({ error: ACCT_BLOCKED });
    if (!ok) return res.status(401).json({ error: "Napačno geslo računa." });
    const hash = await hashPassword(novo);
    // Samo, če se geslo medtem ni spremenilo (hkratna ponastavitev s povezavo ali druga sprememba): obvelja prva.
    const r = db.prepare("UPDATE parents SET password_hash = ?, reset_token_hash = NULL, reset_expires_at = NULL WHERE id = ? AND password_hash = ?").run(hash, p.id, p.password_hash);
    if (!r.changes) return res.status(409).json({ error: "Geslo se je medtem spremenilo. Prijavi se znova.", login: true });
    // Kot ob ponastavitvi s povezavo (poti-prijava.js /api/auth/reset): povezan Apple ID ni nujno lastnikov, zato povezava
    // odpade; prijava z Apple jo ob istem potrjenem naslovu spet vzpostavi.
    if (p.apple_sub) update(p.id, { apple_sub: null });
    odjaviDruge(req);
    audit(db, { req, parentId: p.id, action: "password_change" });
    res.json({ ok: true });
  });

  app.post("/api/students", json, async (req, res) => {
    const p = req.parent;
    // Pred potrditvijo e-naslova (#747) samo prvi, lasten profil (dijak ali študent soglaša sam), da se lahko takoj uči;
    // profil za otroka (soglasje starša) in vsak nadaljnji profil šele po potrditvi.
    if (!p.email_verified_at && !p.is_guest && (childIds(p.id).length || !(isMinor(p) || req.body?.self === true)))
      return res.status(403).json({ error: "Najprej potrdi e-naslov (povezava je v e-pošti).", verify: true });
    // Število profilov = paket (preizkus: 2, brezplačno: 1). Menjava profila največ enkrat na 30 dni.
    const seats = profileSeats(p);
    if (childIds(p.id).length >= seats) {
      return res.status(400).json({
        error: seats === 1 ? "Tvoj paket ima 1 profil. Za drugega otroka izberi paket za 2 otroka v zavihku Račun." : `Tvoj paket ima ${seats} profila.`,
        seats: true,
      });
    }
    const blocked = devices.swapBlockedUntil(p.id);
    if (blocked) {
      return res.status(400).json({
        error: `Profil lahko zamenjaš največ enkrat na 30 dni. Nov profil lahko dodaš ${new Date(blocked).toLocaleDateString("sl-SI")}.`,
        swap: true,
      });
    }
    const name = cleanText(req.body?.name, 40);
    if (!name) return res.status(400).json({ error: "Vpiši ime ali vzdevek otroka." });
    if (neprimernoIme(name)) return res.status(400).json({ error: NEPRIMERNO_IME, code: "ime_neprimerno" }); // #754
    const minor = isMinor(p);
    // Mladoletni imetnik (dijak, ki je račun ustvaril sam) ima samo svoj profil; za otroke soglaša starš.
    if (minor && childIds(p.id).length) {
      return res.status(403).json({ error: "Profile za druge otroke lahko doda samo polnoleten starš s svojim računom.", minor: true });
    }
    // Lasten profil (dijak ali študent soglaša sam): letnica iz datuma rojstva ob registraciji.
    const self = minor || req.body?.self === true;
    const year = self && p.birth_date ? Number(p.birth_date.slice(0, 4)) : Number(req.body?.birth_year);
    const now = new Date().getFullYear();
    if (self) {
      const minAge = minAgeOf(p.country);
      // Brez datuma rojstva (stari računi) štejemo previdno: rojeni v letu now-minAge so morda še mlajši.
      const oldEnough = p.birth_date ? ageOn(p.birth_date) >= minAge : now - year > minAge;
      if (!oldEnough) {
        return res.status(403).json({ error: `Sam lahko soglašaš od ${minAge}. leta. Za mlajše otroke profil ustvari starš in izbere »Za mojega otroka«.`, self_too_young: true });
      }
    }
    // Tudi odrasli študenti fakultet ustvarijo svoj profil, zato ni zgornje starostne meje za otroke.
    if (!Number.isInteger(year) || year < now - 90 || year > now - 5) return res.status(400).json({ error: "Vpiši letnico rojstva." });
    if (req.body?.consent !== true) return res.status(400).json({ error: self ? "Označi soglasje za obdelavo podatkov." : "Za otrokov profil je potrebno soglasje starša.", consent: true });
    // Geslo profila (neobvezno v API; brez njega ga aplikacija zahteva ob prvem odprtju profila).
    const profilePw = req.body?.profile_password;
    if (profilePw != null && profilePw !== "") {
      const bad = checkProfilePassword(profilePw);
      if (bad) return res.status(400).json({ error: bad, profile_password: true });
    }
    // Drugi profil na računu: odslej velja geslo profila, zato ga dobijo tudi obstoječi profili brez gesla
    // (sicer bi ga nastavil, kdor jih prvi odpre). { other_passwords: { "<id>": "geslo" } }
    const others = {};
    for (const id of childIds(p.id)) {
      const pw = req.body?.other_passwords?.[id];
      if (pw == null || pw === "" || locks.hasPassword(id)) continue;
      const bad = checkProfilePassword(pw);
      if (bad) return res.status(400).json({ error: bad, profile_password: true });
      others[id] = pw;
    }
    const under15 = now - year <= 15; // previdno: v letu 15. rojstnega dne še štejemo kot mlajšega od 15
    const s = store.createStudent(name, req.body?.settings);
    db.prepare("UPDATE students SET parent_id = ?, birth_year = ? WHERE id = ?").run(p.id, year, s.id);
    setSource(db, s.id, req.body?.vir); // od kod je prišel (server/pilot/rast.js)
    db.prepare("INSERT INTO consents (parent_id, student_id, child_birth_year, under_15, version, text, parent_email) VALUES (?, ?, ?, ?, ?, ?, ?)").run(
      p.id,
      s.id,
      year,
      under15 ? 1 : 0,
      PRIVACY_VERSION,
      self ? SELF_CONSENT_TEXT : CONSENT_TEXT,
      p.email,
    );
    devices.logChange(p.id, "created", s.id);
    devices.use(s.id, req.deviceId, deviceLabel(req.get("user-agent")));
    if (profilePw) {
      await locks.setPassword(s.id, profilePw);
      locks.unlock(s.id, req.deviceId);
    }
    for (const [id, pw] of Object.entries(others)) {
      await locks.setPassword(Number(id), pw);
      locks.unlock(Number(id), req.deviceId);
    }
    res.status(201).json({ ...store.getStudent(s.id), birth_year: year });
  });
}
