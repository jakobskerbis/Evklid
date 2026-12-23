// Poti računov (del mountAccounts v ./index.js): preverjanje prijave za vse /api klice, registracija, prijava, gesla.
import { isLocalRequest } from "../pilot/feedback.js";
import { hashPassword, verifyPassword, needsRehash, rehashPassword, fakeVerify, unusablePasswordHash, randomToken, sha256, readCookie, setSessionCookie, clearSessionCookie } from "./auth.js";
import { audit, detachAudit } from "../varnost/dnevnik-dostopov.js";
import { adultParent } from "../pilot/pilot-naloge.js";
import { clanstvoZacetek } from "../pilot/pilot-clanstvo.js";
import { isoIn, TRIAL_DAYS, PRIVACY_VERSION } from "./plans.js";
import { pilotEndMs, pilotLastDay } from "./pilot-meja.js";
import { resetEmail, parentInviteEmail } from "./email.js";
import { recordSignupTerms, termsAccepted } from "./potrdilo.js";
import { deviceLabel } from "./devices.js";
import { cleanText } from "./settings.js";
import { USTNO_QUESTIONS } from "../orodja/ustno.js";
import { minAgeOf, ageOn, parseBirthDate, ADULT_AGE } from "./age.js";
import { guestNet, guestPerDay, GUEST_SESSION_DAYS, netKey } from "./guest.js";
import { ownerOnly } from "./account-lock.js";
import { isInviteCode, inviteHash, inviteHashValid, inviteUsed, inviteHashUsed, claimInvite } from "./vabila.js";
import { EMAIL_RE, VERIFY_DAYS, AGE_COOKIE, LEGACY_AGE_COOKIES, referralCode } from "./skupno.js";

export function namestiPrijavo(app, ctx) {
  const {
    sessions, getParent, db, isAdminEmail, skrbnikKoda, skrbnikPotrjen, devices, promo, json, lockable, accountLocks, guestAllowed, store, ownerOf,
    profileLocked, guests, dailyBlock, aiPremiumFor, credits, freeBudgetInfo, upsell, parentByEmail, update, signupThrottle, vabiloUgibanjeThrottle,
    vabiloMimoMejeThrottle, baseUrl, sendMail, pismoPotrditve, publicParent, devLinks, guestOn, invites, childIds, profileSeats, isMinor, inTx, log,
    preConfirmLoss, dropPreConfirm, dropForeignAccess, acrossThrottle, ipThrottle, resendThrottle, resendNetThrottle, throttle, emailThrottle,
    inviteIpThrottle, inviteToThrottle, inviteAllThrottle, mailer, forgotThrottle,
  } = ctx;
  // Objekti plačil nastanejo šele v poti-placila.js (mountBilling ipd.), ki jih sporoči prek ctx.pozni.
  let gifts = null;
  ctx.pozni.push((v) => ({ gifts } = v));

  // --- prijava in preverjanje lastništva za vse /api klice ---
  app.use("/api", (req, _res, next) => {
    const token = readCookie(req);
    const pid = sessions.parentId(token);
    req.parent = pid ? getParent(pid) : null;
    // Zadnja dejavnost (neaktivni računi, ./neaktivni.js): en zapis na dan.
    if (req.parent && !req.parent.is_guest && String(req.parent.last_active_at || "").slice(0, 10) !== new Date().toISOString().slice(0, 10)) {
      try {
        db.prepare("UPDATE parents SET last_active_at = datetime('now') WHERE id = ?").run(req.parent.id);
      } catch {}
    }
    // Skrbnik: e-naslov v EVKLID_ADMIN_EMAILS (tudi če je bil dodan po registraciji).
    if (req.parent && isAdminEmail(req.parent)) req.parent.is_admin = 1;
    if (skrbnikKoda && req.parent?.is_admin && !skrbnikPotrjen(token, req.parent.id)) {
      req.parent.is_admin = 0;
      req.skrbnikCaka = true;
    }
    devices.attach(req, _res); // piškotek naprave samo s sejo ali ko ga prijava res potrebuje (P6)
    next();
  });

  // Izvoz in stanje prijav (server/pilot/reports.js): brez seje s ključem ali na računalniku s strežnikom; s sejo gredo skozi
  // preverjanje spodaj (zaklep računa, OWNER_ONLY), da otrok na skrbnikovi napravi ne vidi prijav mimo zaklepa.
  // Pred potrditvijo e-naslova (#747) tudi pridružitve, kjer drugi vidijo ime profila (pregled 2, P3): razred (urnik in
  // liga), šola, prenos profila, skupina prijateljev in kviz v živo.
  const UNVERIFIED_BLOCKED = [
    /^\/billing\//i,
    /^\/account\/(export|profile-password|weekly-report\/send)\/?$/i, // promo: aktivacijska koda šele po potrditvi, koda vabila se shrani (spodaj, AUDIT-138)
    /^\/students\/\d+\/(class|classes|transfer|friend-groups)\/?$/i,
    /^\/students\/\d+\/kviz\/[^/]+\/join\/?$/i,
    /^\/schools\/join\/?$/i,
  ];
  const SESSIONLESS = [/^\/kozmetika\/prijave\/izvoz$/, /^\/kozmetika\/prijave\/(message|lesson|app)\/\d+\/stanje$/];
  const PUBLIC = [/^\/kozmetika\/export$/, /^\/app-links$/, /^\/auth\//, /^\/account\/status$/, /^\/account\/prices$/, /^\/account\/unsubscribe$/, /^\/stripe\/webhook$/, /^\/config$/, /^\/school-orders$/, /^\/podari$/, /^\/pay\/[^/]+(\/checkout|\/confirm)?$/, /^\/withdrawal$/];
  // Nekanonična pot /api (server/app.js, točka A1): 404, le zaklenjen račun ostane 403 (enako kot kanonična pot).
  const ni = (res) => res.status(404).json({ error: "Pot ne obstaja." });
  app.use("/api", (req, res, next) => {
    if (PUBLIC.some((re) => re.test(req.path))) return req.nekanonicnaApi ? ni(res) : next();
    if (!req.parent && SESSIONLESS.some((re) => re.test(req.path))) return req.nekanonicnaApi ? ni(res) : next();
    const p = req.parent;
    if (!p) return req.nekanonicnaApi ? ni(res) : res.status(401).json({ error: "Prijavi se.", login: true });
    if (lockable(p) && ownerOnly(req.path, req.method) && !accountLocks.touch(p.id, req.deviceId)) {
      return res.status(403).json({ error: "Za to vpiši geslo računa.", account_locked: true });
    }
    if (req.nekanonicnaApi) return ni(res);
    if (p.is_guest && /^\/billing\//i.test(req.path)) return res.status(403).json({ error: "Najprej ustvari račun v zavihku Račun.", guest: true });
    // Pred potrditvijo e-naslova se lahko učiš (#747), varnostno pomembna dejanja pa čakajo na potrditev: plačila,
    // izvoz podatkov, gesla profilov, aktivacijska koda, poročilo na e-pošto (drugi profil ali profil otroka: /api/students).
    if (!p.is_guest && !p.email_verified_at && req.method !== "GET" && UNVERIFIED_BLOCKED.some((re) => re.test(req.path)))
      return res.status(403).json({ error: "Najprej potrdi e-naslov (povezava je v e-pošti).", verify: true });
    if (p.is_guest && !guestAllowed(p)) return res.status(401).json({ error: "Uporaba brez računa ni več mogoča. Ustvari račun, da obdržiš napredek.", login: true, guest_off: true });
    // Porabo AI vidi samo skrbnik ali kdor aplikacijo odpre na računalniku, kjer teče strežnik.
    if (/^\/usage(\/|$)/i.test(req.path) && !p.is_admin && !isLocalRequest(req)) return res.status(403).json({ error: "Samo za skrbnika." });

    // Express poti ujema brez ozira na velike črke in parametre dekodira (%31 = 1, Number(" 1") = 1),
    // zato je id učenca ali pogovora v poti samo iz števk, sicer bi šel mimo preverjanja lastništva in zaklepa.
    const seg = /^\/(students|conversations)\/([^/]+)/i.exec(req.path);
    if (seg && !/^\d+$/.test(seg[2])) return res.status(404).json({ error: "Ne obstaja." });
    let studentId = null;
    const s = /^\/students\/(\d+)(\/|$)/i.exec(req.path);
    const c = /^\/conversations\/(\d+)(\/|$)/i.exec(req.path);
    if (s) studentId = Number(s[1]);
    if (c) {
      studentId = store.getConversation(Number(c[1]))?.student_id ?? null;
      if (studentId === null) return res.status(404).json({ error: "Pogovor ne obstaja." });
    }
    if (studentId !== null && ownerOf(studentId) !== p.id) {
      return res.status(404).json({ error: s ? "Učenec ne obstaja." : "Pogovor ne obstaja." });
    }

    // Geslo profila: odklep je mogoč brez odklepa; profil z geslom je sicer odprt samo na napravi, kjer je bil odklenjen.
    if (s && req.method === "POST" && req.path === `/students/${studentId}/unlock`) return next();
    if (studentId !== null && profileLocked(p, studentId, req.deviceId)) {
      return res.status(423).json({
        error: "Profil je zaklenjen. Vpiši geslo profila.",
        locked: true,
        student_id: studentId,
        name: store.getStudent(studentId)?.name || "",
      });
    }

    // Profil je hkrati odprt samo na eni napravi. Izbris profila je dovoljen z vsake naprave staršu.
    // Skrbnik (is_admin: EVKLID_ADMIN_EMAILS s potrjenim naslovom ali zastavica v bazi) ima profile lahko
    // odprte na več napravah hkrati (j, 4. 11.).
    if (studentId !== null) {
      const own = s && /^\/students\/\d+\/?$/i.test(req.path);
      if (own && req.method === "DELETE") {
        devices.logChange(p.id, "deleted", studentId);
        guests.snapshot(studentId);
      } else if (c && req.method === "DELETE" && /^\/conversations\/\d+\/?$/i.test(req.path)) {
        guests.snapshotConversation(Number(c[1]), studentId);
      } else {
        const takeover = !!p.is_admin || (req.method === "POST" && req.path === `/students/${studentId}/claim`);
        const r = devices.use(studentId, req.deviceId, deviceLabel(req.get("user-agent")), { takeover });
        if (!r.ok) {
          return res.status(409).json({
            error: `Ta profil je trenutno odprt na drugi napravi (${r.other}). Profil je lahko hkrati odprt samo na eni napravi.`,
            taken: true,
            student_id: studentId,
            // ime druge naprave (»Android · Chrome«) za okno v jeziku vmesnika (account.js showTaken); privzeti slovenski
            // napis (»druga naprava«, »Naprava«) ne: odjemalec pokaže prevedeni mob.takenOtherDevice
            device: r.other && r.other !== "druga naprava" && r.other !== "Naprava" ? r.other : null,
          });
        }
      }
    }

    // Sporočilo inštruktorju: zavrnitev zaradi meje (dnevna meja vprašanj, mesečna meja brezplačnega paketa) pošlje
    // obdelava sporočila (server/app.js), ki pred tem prebere besedilo in doda varnostni odgovor (server/instruktor/nujno.js,
    // j 18. 11. 2026: prej je bilo sporočilo čez mejo zavrnjeno, še preden ga je strežnik prebral). Telo zavrnitve
    // ostane isto; do klica AI ali štetja vprašanja ne pride.
    const sporocilo = !!c && req.method === "POST" && /^\/conversations\/\d+\/messages$/i.test(req.path);
    const zavrni = (telo) => (sporocilo ? ((req.zavrnitevRacunov = telo), next()) : res.status(429).json(telo));
    // Dnevna meja vprašanj inštruktorju (dailyBlock zgoraj). Tu samo zgodnja zavrnitev pred drugimi preverjanji; meja
    // velja v obdelavi sporočila (server/app.js), ne glede na obliko poti (točka A1).
    if (c && req.method === "POST" && /\/messages$/i.test(req.path)) {
      const dnevna = dailyBlock(studentId);
      if (dnevna) return zavrni(dnevna);
    }
    // Ustno spraševanje (server/orodja/ustno-api.js) šteje kot USTNO_QUESTIONS vprašanj (j 10. 11.: 3 od 10 v brezplačnem paketu);
    // začne se le, če jih je danes še toliko na voljo. Samoocena (brez AI, /ustno/samoocena) ne šteje.
    if (s && req.method === "POST" && /^\/students\/\d+\/ustno\/zacni\/?$/i.test(req.path)) {
      const dnevna = dailyBlock(studentId, USTNO_QUESTIONS); // isto preverjanje še enkrat ob štetju (server/orodja/ustno-api.js)
      if (dnevna) return res.status(429).json(dnevna);
    }
    // Mesečna meja porabe brezplačnega paketa velja za vse klice AI (inštruktor, branje zapisa, fotografija urnika).
    // Z dokupljenim kreditom ta meja ne velja (poraba gre iz kredita, server/poraba/usage.js chargeCredit).
    if (studentId !== null && req.method === "POST" && /(\/messages|\/tasks\/\d+\/read|\/schedule\/photo|\/ustno\/(zacni|\d+\/odgovor|\d+\/ugovor))$/i.test(req.path) && !aiPremiumFor(studentId) && !(credits.balance(ownerOf(studentId)) > 0)) {
      const blocked = freeBudgetInfo(studentId);
      if (blocked) return zavrni({ ...blocked, limit: true, upgrade: !!guests.netOf(studentId) || upsell(studentId) });
    }
    next();
  });

  // --- registracija, prijava, gesla ---
  // Skupna preverjanja za registracijo in nadgradnjo gosta. Ob napaki pošlje odgovor in vrne null.
  function checkSignup(req, res) {
    const email = String(req.body?.email || "").trim().toLowerCase();
    const password = String(req.body?.password || "");
    if (!EMAIL_RE.test(email) || email.length > 200) return res.status(400).json({ error: "Vpiši veljaven e-naslov." }), null;
    if (password.length < 8) return res.status(400).json({ error: "Geslo mora imeti vsaj 8 znakov." }), null;
    if (req.body?.accept_privacy !== true) return res.status(400).json({ error: "Označi, da si prebral(a) obvestilo o varstvu podatkov." }), null;
    const birthIso = checkAge(req, res);
    if (!birthIso) return null;
    if (parentByEmail(email)) return res.status(409).json({ error: "Ta e-naslov je že registriran. Prijavi se.", exists: true }), null;
    return { email, password, birthIso };
  }

  const BIRTH_MISSING = "Vpiši svoj datum rojstva. Z njim preverimo, ali lahko račun ustvariš sam ali ga ustvari starš.";

  // Preverjanje starosti: mlajši od starosti digitalne privolitve dobijo povezavo za starše.
  // Vrne datum rojstva (YYYY-MM-DD) ali null (odgovor je že poslan). Tudi za prijavo z Apple (server/mobile).
  function checkAge(req, res) {
    const birth = parseBirthDate(req.body?.birth_date);
    const age = birth ? ageOn(birth) : null;
    if (age === null || age < 0 || age > 120) return res.status(400).json({ error: BIRTH_MISSING, birth_date: true }), null;
    const cf = String(req.headers["cf-ipcountry"] || "").toUpperCase();
    const minAge = minAgeOf(cf, req.body?.country);
    const blockedBefore = readCookie(req, AGE_COOKIE) === "1" || LEGACY_AGE_COOKIES.some((c) => readCookie(req, c) === "1");
    if (age < minAge || (blockedBefore && age < ADULT_AGE)) {
      const secure = req.secure ? "; Secure" : "";
      res.append("Set-Cookie", `${AGE_COOKIE}=1; Path=/; HttpOnly; SameSite=Lax; Max-Age=86400${secure}`);
      return res.status(403).json({
        error: `Za mlajše od ${minAge} let račun ustvari starš. Pokaži mu povezavo za starše.`,
        under_age: true,
        min_age: minAge,
      }), null;
    }
    return `${birth.y}-${String(birth.m).padStart(2, "0")}-${String(birth.d).padStart(2, "0")}`;
  }

  // Nov račun (registracija z e-naslovom ali prijava z Apple). verified: e-naslov je že potrjen (Apple).
  // Vrne { id, verifyToken }.
  function createParent(req, { email, passwordHash, name, birthIso, referrerId = null, verified = false }) {
    const token = randomToken();
    let code = referralCode();
    while (db.prepare("SELECT 1 FROM parents WHERE referral_code = ?").get(code)) code = referralCode();
    const r = db
      .prepare(
        `INSERT INTO parents (email, password_hash, name, is_admin, verify_token_hash, privacy_version, trial_ends_at, unsubscribe_token, referral_code, referred_by)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      )
      .run(email, passwordHash, cleanText(name, 60), 0, verified ? null : sha256(token), PRIVACY_VERSION, isoIn(TRIAL_DAYS), randomToken(18), code, referrerId);
    const id = Number(r.lastInsertRowid);
    db.prepare("UPDATE parents SET birth_date = ? WHERE id = ?").run(birthIso, id);
    if (verified) update(id, { email_verified_at: new Date().toISOString() });
    else update(id, { verify_expires_at: isoIn(VERIFY_DAYS) });
    const country = String(req.headers["cf-ipcountry"] || req.body?.country || "").toUpperCase();
    if (/^[A-Z]{2}$/.test(country)) db.prepare("UPDATE parents SET country = ? WHERE id = ?").run(country, id);
    return { id, verifyToken: token };
  }

  app.post("/api/auth/register", json, async (req, res) => {
    // Ključ je omrežje (IPv6: /56, guest.js netKey), sicer bi en priključek z menjavo naslovov v svojem omrežju ustvaril neomejeno računov.
    const signupKey = netKey(req.ip);
    const prevec = () => res.status(429).json({ error: "S tega omrežja je danes ustvarjenih že preveč računov. Poskusi jutri." });
    let mimoMeje = null; // zgoščena koda vabila, s katero ta registracija obide mejo omrežja
    const nadMejo = !isLocalRequest(req) && signupThrottle.blocked(signupKey);
    // Nad mejo s kodo: najprej obrazec (enak odgovor za veljavno in napačno kodo), šele nato koda. Šteje samo napačna,
    // potekla ali porabljena koda (ugibanje); veljavne ne, da se cel razred z enega šolskega Wi-Fi registrira v eni uri.
    if (nadMejo && (!kodaVabila(req) || vabiloUgibanjeThrottle.blocked(signupKey))) return prevec();
    const v = checkSignup(req, res);
    if (!v) return;
    if (nadMejo) {
      mimoMeje = vabiloMimoMeje(req);
      if (!mimoMeje) {
        vabiloUgibanjeThrottle.fail(signupKey);
        return prevec();
      }
    }
    signupThrottle.fail(signupKey);
    if (mimoMeje) vabiloMimoMejeThrottle.fail(mimoMeje);
    const { email, password } = v;

    // Ena koda (»Imam kodo«): vrsto določi strežnik in jo zapiše v staro polje (promo_code, referral_code, invite),
    // ki ga spodnja koda (in #819 pendInvite) bere kot prej. Stara polja (mobilna aplikacija) veljajo naprej.
    const codeKind = signupCodeKind(req.body?.code);
    if (codeKind === "promo") req.body.promo_code = req.body.code;
    else if (codeKind === "referral") req.body.referral_code = req.body.code;
    else if (codeKind === "invite") req.body.invite = req.body.code;
    const refCode = String(req.body?.referral_code || "").trim().toUpperCase();
    const referrer = refCode ? db.prepare("SELECT id FROM parents WHERE referral_code = ? AND is_guest = 0").get(refCode) : null;
    const { id, verifyToken: token } = createParent(req, { email, passwordHash: await hashPassword(password), name: req.body?.name, birthIso: v.birthIso, referrerId: referrer?.id ?? null });
    const invite = pendInvite(req, id);
    // Do potrditve e-naslova se račun uči z brezplačnim paketom (personalOf) in šteje v kvoto omrežja kot nekdanji gost
    // (guest_net, server/accounts/guest.js): novi računi z izmišljenimi naslovi ne dobijo vsak svoje kvote (#747).
    update(id, { guest_net: guestNet(req) });
    // Splošni pogoji (#765 točka 2): spletni obrazec jih zahteva; mobilna aplikacija in starejši odjemalci jih še ne
    // pošiljajo, zato jih strežnik ob registraciji samo zapiše, obvezni pa so pred vsakim plačilom.
    if (termsAccepted({ terms: req.body?.accept_terms })) recordSignupTerms(db, id, email);

    const url = `${baseUrl(req)}/api/auth/verify?token=${token}`;
    await sendMail(email, pismoPotrditve(getParent(id), url));
    // Aktivacijska koda ob registraciji; napačna koda registracije ne ustavi. Veljavna se shrani in porabi šele ob
    // potrditvi e-naslova (confirmEmail; #747 pregled 2): sicer bi izmišljeni naslovi porabili mesta kode.
    const promoRaw = String(req.body?.promo_code || "").trim();
    const promoResult = promoRaw ? promo.check(getParent(id), promoRaw) : null;
    if (promoResult?.ok) update(id, { promo_pending: promoResult.code });
    accountLocks.unlock(id, req.deviceId);
    setSessionCookie(req, res, sessions.create(id));
    res.status(201).json({
      parent: publicParent(getParent(id)),
      referred: !!referrer,
      ...(codeKind ? { code_kind: codeKind } : {}),
      ...(invite ? { invite } : {}),
      ...(promoResult?.ok ? { promo_pending: true } : promoResult ? { promo_error: promoResult.error } : {}),
      ...(devLinks(req, getParent(id)?.email) ? { dev_verify_url: url } : {}),
    });
  });

  // Koda vabila v pilot iz registracije (polje invite ali »Imam kodo«), ki sme obiti mejo omrežja: veljavna (na seznamu
  // EVKLID_VABILA), še neporabljena, pilot še traja in z njo danes še ni bilo 3 registracij mimo meje. Vrne zgoščeno
  // kodo ali null. Neuspele poskuse z omrežja nad mejo šteje klicatelj (vabiloUgibanjeThrottle).
  const kodaVabila = (req) => {
    const invite = typeof req.body?.invite === "string" ? req.body.invite.trim() : "";
    const code = invite || (typeof req.body?.code === "string" ? req.body.code.trim() : "");
    return code ? { invite, code } : null;
  };
  function vabiloMimoMeje(req) {
    const k = kodaVabila(req);
    if (!k) return null;
    const { invite, code } = k;
    // Mladoletni (datum rojstva v obrazcu, N-11) z vabilom ne obide meje: kode ne more porabiti.
    const birth = parseBirthDate(req.body?.birth_date);
    const adult = birth ? ageOn(birth) >= ADULT_AGE : true;
    const veljavna = adult && (invite ? isInviteCode(invite) : signupCodeKind(code) === "invite") && !inviteUsed(db, code) && Date.now() < pilotEndMs();
    if (!veljavna) return null;
    const hash = inviteHash(code);
    return vabiloMimoMejeThrottle.blocked(hash) ? null : hash;
  }

  // Vrsta kode iz polja »Imam kodo« ob registraciji: darilna (DAR-XXXX-XXXX, velja šele v Računu po potrditvi), aktivacijska
  // (obstaja v promo_codes, 4–30 znakov A–Z, 0–9, -), priporočila (7 znakov iz CODE_CHARS, obstoječ račun), vabilo v pilot
  // (na seznamu EVKLID_VABILA, 8–64 poljubnih znakov) ali "unknown". Oblike se prekrivajo, zato odloči zapis v bazi ali
  // okolju, ne oblika sama; vrstni red je od najožje oblike naprej. Ugibanje omejuje meja registracij na omrežje.
  function signupCodeKind(raw) {
    const code = typeof raw === "string" ? raw.trim() : "";
    if (!code) return null;
    const up = code.toUpperCase();
    if (gifts?.isGift(up)) return "gift";
    if (promo.exists(up)) return "promo";
    if (/^[A-Z0-9]{7}$/.test(up) && db.prepare("SELECT 1 FROM parents WHERE referral_code = ? AND is_guest = 0").get(up)) return "referral";
    if (isInviteCode(code)) return "invite";
    return "unknown";
  }

  // --- uporaba brez registracije (gost) ---
  app.post("/api/auth/guest", json, (req, res) => {
    // Brez vklopljene uporabe brez računa samo z veljavnim povabilom lastnika (/?gost=…).
    const invite = guestOn ? null : invites.find(req.body?.invite);
    if (!guestOn && !invite) return res.status(404).json({ error: "Povabilo ne velja več (poteklo je ali je porabljeno). Ustvari račun ali prosi za novo povezavo.", invite_invalid: true });
    if (req.parent) return res.json({ parent: publicParent(req.parent) });
    if (req.body?.accept_privacy !== true) return res.status(400).json({ error: "Označi, da si prebral(a) obvestilo o varstvu podatkov." });
    // Naprava, ki je bila zavrnjena pri registraciji zaradi starosti, tudi brez računa ne more naprej.
    if (readCookie(req, AGE_COOKIE) === "1" || LEGACY_AGE_COOKIES.some((c) => readCookie(req, c) === "1")) {
      return res.status(403).json({ error: "Za mlajše učence račun ustvari starš. Pokaži mu povezavo za starše.", under_age: true });
    }
    const net = guestNet(req);
    if (guests.createdToday(net) >= guestPerDay()) {
      return res.status(429).json({ error: "S tega omrežja je danes nastalo že preveč profilov brez računa. Ustvari račun ali poskusi jutri.", guest_limit: true });
    }
    if (invite && !invites.use(invite.id)) return res.status(404).json({ error: "Povabilo ne velja več (poteklo je ali je porabljeno). Ustvari račun ali prosi za novo povezavo.", invite_invalid: true });
    let code = referralCode();
    while (db.prepare("SELECT 1 FROM parents WHERE referral_code = ?").get(code)) code = referralCode();
    const r = db
      .prepare(
        `INSERT INTO parents (email, password_hash, privacy_version, unsubscribe_token, referral_code, weekly_email, is_guest, guest_net, guest_invite_id)
         VALUES (?, ?, ?, ?, ?, 0, 1, ?, ?)`,
      )
      .run(`gost-${randomToken(12)}@gost.invalid`, unusablePasswordHash(), PRIVACY_VERSION, randomToken(18), code, net, invite?.id ?? null);
    const id = Number(r.lastInsertRowid);
    guests.logCreated(net);
    const country = String(req.headers["cf-ipcountry"] || req.body?.country || "").toUpperCase();
    if (/^[A-Z]{2}$/.test(country)) db.prepare("UPDATE parents SET country = ? WHERE id = ?").run(country, id);
    // Piškotek naprave skupaj s sejo (kot prijava in registracija): sicer bi vzporedne zahteve s samo sejo dobile vsaka
    // svojo napravo in profil bi bil »odprt na drugi napravi« (pregled 2, točka 4).
    void req.deviceId;
    setSessionCookie(req, res, sessions.create(id, GUEST_SESSION_DAYS));
    res.status(201).json({ parent: publicParent(getParent(id)) });
  });

  // Gost ustvari račun: isti profili in napredek, dobi e-naslov in geslo. Do potrditve e-naslova
  // ostane v kvoti omrežja (guest_net); 7-dnevni preizkus dobi šele ob potrditvi (/api/auth/verify).
  app.post("/api/auth/upgrade", json, async (req, res) => {
    const p = req.parent;
    if (!p) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (!p.is_guest) return res.status(400).json({ error: "Račun že imaš." });
    const v = checkSignup(req, res);
    if (!v) return;
    const token = randomToken();
    const hash = await hashPassword(v.password);
    db.prepare(
      `UPDATE parents SET email = ?, password_hash = ?, name = ?, is_admin = ?, verify_token_hash = ?, privacy_version = ?,
         privacy_accepted_at = datetime('now'), birth_date = ?, weekly_email = 1, is_guest = 0, verify_expires_at = ? WHERE id = ?`,
    ).run(v.email, hash, cleanText(req.body?.name, 60), 0, sha256(token), PRIVACY_VERSION, v.birthIso, isoIn(VERIFY_DAYS), p.id);
    db.prepare("UPDATE consents SET parent_email = ? WHERE parent_id = ?").run(v.email, p.id);
    if (termsAccepted({ terms: req.body?.accept_terms })) recordSignupTerms(db, p.id, v.email);
    const url = `${baseUrl(req)}/api/auth/verify?token=${token}`;
    await sendMail(v.email, pismoPotrditve(getParent(p.id), url));
    sessions.destroyAll(p.id);
    accountLocks.unlock(p.id, req.deviceId);
    setSessionCookie(req, res, sessions.create(p.id));
    res.json({ parent: publicParent(getParent(p.id)), ...(devLinks(req, v.email) ? { dev_verify_url: url } : {}) });
  });

  // Gost se prijavi v obstoječi račun: njegove profile prenesemo, če je v paketu prostor.
  const canAdopt = (guest, p) => {
    const n = childIds(guest.id).length;
    const room = profileSeats(p) - childIds(p.id).length;
    return !n || (n <= room && !(isMinor(p) && childIds(p.id).length));
  };
  function adoptGuest(guest, p) {
    const ids = childIds(guest.id);
    db.prepare("UPDATE students SET parent_id = ? WHERE parent_id = ?").run(p.id, guest.id);
    db.prepare("UPDATE consents SET parent_id = ?, parent_email = ? WHERE parent_id = ?").run(p.id, p.email, guest.id);
    db.prepare("DELETE FROM parents WHERE id = ?").run(guest.id);
    detachAudit(db, guest.id);
    return { moved: ids.length };
  }

  // Potrditev e-naslova: gost zapusti kvoto omrežja, skrbnik prevzame učence iz časa pred računi.
  function confirmEmail(parentId, req = null) {
    // Nekdanji gost: s potrditvijo zapusti kvoto omrežja in dobi 7-dnevni preizkus. Poraba gosta ostane šteta za
    // omrežje (guest_spent), zapisana, dokler je račun še na omrežju (pred potrditvijo; pregled #462).
    const before = getParent(parentId);
    if (before.guest_net && !before.is_guest && !before.email_verified_at) guests.snapshotParent(parentId);
    update(parentId, { email_verified_at: new Date().toISOString(), verify_token_hash: null, verify_expires_at: null });
    const full = getParent(parentId);
    if (full.guest_net && !full.is_guest) update(parentId, { guest_net: null, trial_ends_at: full.trial_ends_at || isoIn(TRIAL_DAYS) });
    // Aktivacijska koda iz registracije (#747 pregled 2): zdaj se porabi. Če medtem ni več veljavna, ostane brez nje.
    if (full.promo_pending) {
      const r = promo.redeem(full, full.promo_pending);
      update(parentId, { promo_pending: null });
      audit(db, { parentId, action: "promo_redeem_verified", ok: !!r.ok });
    }
    // Skrbnik (potrjen e-naslov iz EVKLID_ADMIN_EMAILS) prevzame učence iz časa pred računi.
    if (isAdminEmail(full)) {
      update(parentId, { is_admin: 1 });
      db.prepare("UPDATE students SET parent_id = ? WHERE parent_id IS NULL").run(parentId);
    }
    claimPilotInvite(parentId, req);
  }

  // Koda vabila v pilot (#751, j 2026-11-15: koda za vsako osebo, velja enkrat). Registracija z veljavno, še neporabljeno
  // kodo (polje invite, public/vabilo.js jo hrani v brskalniku) shrani samo zgoščeno kodo; brez potrjenega e-naslova
  // ne velja nič. Vrne "pending", "invalid", "ended" (pilot je končan) ali null (brez kode). Ugibanje kod tu omejuje meja registracij na omrežje.
  function pendInvite(req, parentId, code = typeof req.body?.invite === "string" ? req.body.invite.trim() : "") {
    if (!code) return null;
    // Po koncu pilota koda ne velja več (claimPilotInvite je ne bi porabil): ne obljubimo »čaka«.
    if (Date.now() >= pilotEndMs()) {
      audit(db, { req, parentId, action: "pilot_invite_ended", ok: false });
      return "ended";
    }
    if (!isInviteCode(code) || inviteUsed(db, code)) {
      audit(db, { req, parentId, action: "pilot_invite_rejected", ok: false });
      return "invalid";
    }
    // Pilot samo s polnoletnimi (j 2026-11-25, N-11): mlajši od 18 let (ali neveljaven datum) kode ne shrani (koda ostane
    // neporabljena). Brez datuma rojstva koda počaka (claimPilotInvite).
    const holder = getParent(parentId);
    if (holder?.birth_date && !adultParent(holder)) {
      audit(db, { req, parentId, action: "pilot_invite_minor", ok: false });
      return "minor";
    }
    update(parentId, { pilot_invite_hash: inviteHash(code) });
    audit(db, { req, parentId, action: "pilot_invite_pending" });
    return "pending";
  }
  // Ob potrditvi e-naslova (in ob ogledu stanja za račune, potrjene drugače, npr. ponastavitev gesla že potrjenega) se koda
  // porabi in račun postane član pilota (pilot-meja.js isPilotParent) z oznako za naloge in mnenja (pilot_at, kot ga
  // nastavi skrbnik). Koda mora biti še na seznamu EVKLID_VABILA in pilot še ne končan; porabljena koda (drug račun
  // jo je potrdil prej) se ne podeli dvakrat. Vsak izid gre v dnevnik dostopov (pilot_invite_*).
  function claimPilotInvite(parentId, req = null) {
    const p = getParent(parentId);
    if (!p || p.is_guest || !p.email_verified_at || !p.pilot_invite_hash || p.pilot_invite_at) return false;
    const drop = (action) => {
      update(parentId, { pilot_invite_hash: null });
      audit(db, { req, parentId, action, ok: false });
      return false;
    };
    if (Date.now() >= pilotEndMs()) return drop("pilot_invite_ended");
    if (!inviteHashValid(p.pilot_invite_hash)) return drop("pilot_invite_revoked");
    // Pilot samo s polnoletnimi (N-11): mlajši od 18 let kode ne porabi; brez datuma rojstva (star račun) koda počaka,
    // da imetnik datum vpiše v Računu (ogled stanja jo nato porabi, spodaj).
    if (!p.birth_date) return false;
    if (!adultParent(p)) return drop("pilot_invite_minor");
    // Poraba kode in oznaka na računu skupaj (#819): brez pol porabljene kode ob napaki vmes.
    const claimed = inTx(() => {
      if (!claimInvite(db, p.pilot_invite_hash, parentId)) return false;
      db.prepare("UPDATE parents SET pilot_invite_at = datetime('now'), pilot_at = COALESCE(pilot_at, datetime('now')) WHERE id = ?").run(parentId);
      clanstvoZacetek(db, parentId); // AUDIT-250
      return true;
    });
    if (!claimed) return drop("pilot_invite_taken");
    audit(db, { req, parentId, action: "pilot_invite_used" });
    log.info?.(`[vabilo] račun ${parentId} je s kodo vabila član pilota do ${pilotLastDay()}`);
    return true;
  }
  // Račun čaka samo še na potrditev e-naslova, da postane član pilota (UX-137, j 23. 12. 2026): /api/account/status to pove
  // le lastniku seje, da po »Ustvari profil« in na Učni poti vidi korak »Potrdi e-naslov, nato te čaka preizkus znanja«.
  // Isti pogoji kot claimPilotInvite: kode, ki bi ob potrditvi odpadla, ne obljubimo.
  function pilotCaka(p) {
    if (!p || p.is_guest || p.email_verified_at || !p.pilot_invite_hash || p.pilot_invite_at) return false;
    return Date.now() < pilotEndMs() && adultParent(p) && inviteHashValid(p.pilot_invite_hash) && !inviteHashUsed(db, p.pilot_invite_hash);
  }
  // Kodo je vnesel tisti, ki je račun ustvaril, ne nujno lastnik naslova (»Računa nisem ustvaril jaz«, ponastavitev gesla
  // nepotrjenega računa, prijava z Apple na nepotrjen račun): ne porabi se (#751, #819).
  function dropPilotInvite(parentId, req = null) {
    if (!getParent(parentId)?.pilot_invite_hash) return;
    update(parentId, { pilot_invite_hash: null });
    audit(db, { req, parentId, action: "pilot_invite_rejected", ok: false });
  }
  // Povezava velja VERIFY_DAYS dni (#493), za GET in POST: potekla se ne more več uporabiti (nova: »Pošlji znova« v Računu).
  const byVerifyToken = (token) => {
    const p = token ? db.prepare("SELECT * FROM parents WHERE verify_token_hash = ?").get(sha256(token)) : null;
    return p && Date.parse(p.verify_expires_at || "") > Date.now() ? p : null;
  };

  // GET (povezava iz e-pošte) ne spremeni ničesar, razen iz seje tega računa: povezavo odprejo tudi pregledovalniki
  // povezav v e-pošti (Microsoft Safe Links, Mimecast) in Safari brez seje mobilne aplikacije (pregled #492 B, P1-1).
  // Brez seje stran vpraša za geslo računa ali »tega računa nisem ustvaril« (POST spodaj).
  app.get("/api/auth/verify", (req, res) => {
    const token = String(req.query.token || "");
    const p = byVerifyToken(token);
    if (!p) return res.redirect("/?verified=0");
    // Že potrjen račun (npr. s ponastavitvijo gesla): stara povezava samo počisti žeton.
    if (p.email_verified_at) {
      update(p.id, { verify_token_hash: null, verify_expires_at: null });
      return res.redirect("/?verified=1");
    }
    // Samo seja tega računa potrdi takoj; brez nje (tudi račun brez gesla) GET ne potrdi ničesar, ker povezavo odprejo
    // tudi pregledovalniki pošte (pregled #492/#500 A P3-1).
    if (req.parent?.id === p.id) {
      confirmEmail(p.id, req);
      return res.redirect("/?verified=1");
    }
    res.redirect(`/?verify=${encodeURIComponent(token)}`);
  });

  // { token, password }: geslo računa dokaže, da je račun ustvaril lastnik naslova; seje ostanejo.
  // { token, not_mine: true }: lastnik naslova računa ni ustvaril ali gesla ne pozna. Geslo je lahko tujčevo (prevzem
  // pred registracijo, pregled #492 B), zato ga zamenjamo z neuporabnim in odjavimo vse naprave. Povezavo za novo geslo
  // pošljemo na naslov računa (velja 1 uro), ne v odgovor: kdor ima samo povezavo za potrditev (zgodovina brskalnika,
  // posredovana pošta), brez nabiralnika računa ne dobi (pregled #492/#500 A in B, P2-1).
  app.post("/api/auth/verify", json, async (req, res) => {
    const token = String(req.body?.token || "");
    const p = byVerifyToken(token);
    if (!p) return res.status(400).json({ error: "Povezava za potrditev ni veljavna ali je že uporabljena." });
    // { token, check: true }: ob odprtju povezave samo, kaj bi »Računa nisem ustvaril jaz« izbrisal (AUDIT-135); nič se ne spremeni.
    if (req.body?.check === true) return res.json({ ok: true, drop: preConfirmLoss(p) });
    if (p.email_verified_at) {
      update(p.id, { verify_token_hash: null, verify_expires_at: null });
      return res.json({ ok: true });
    }
    // Seja istega računa (povezava odprta v brskalniku, kjer je lastnik prijavljen): potrdi brez gesla.
    if (req.parent?.id === p.id && req.body?.not_mine !== true) {
      confirmEmail(p.id, req);
      return res.json({ ok: true });
    }
    if (req.body?.not_mine === true) {
      dropPreConfirm(p, req, "not_mine");
      dropPilotInvite(p.id, req); // kodo je vnesel tujec, ne lastnik naslova (#751)
      confirmEmail(p.id, req);
      const reset = randomToken();
      // Tujčev Apple ID (če ga je povezal) odpade z njegovim geslom (pregled #492 A P3-7).
      update(p.id, { password_hash: unusablePasswordHash(), reset_token_hash: sha256(reset), reset_expires_at: isoIn(1 / 24) });
      if (p.apple_sub) update(p.id, { apple_sub: null });
      dropForeignAccess(p.id);
      audit(db, { req, parentId: p.id, action: "verify_foreign_session" });
      const url = `${baseUrl(req)}/?reset=${reset}`;
      const sent = await sendMail(p.email, resetEmail(url));
      return res.json({ ok: true, mail: sent !== false, ...(devLinks(req, p.email) ? { dev_reset_url: url } : {}) });
    }
    // Meja za ves račun (ugibanje z menjavo omrežja, kot odklep in izvoz; pregled #492 A P1-1) in za omrežje.
    const acct = `acct${p.id}`;
    if (acrossThrottle.blocked(acct) || ipThrottle.blocked(req.ip))
      return res.status(429).json({ error: "Preveč poskusov. Poskusi čez eno uro ali izberi »Računa nisem ustvaril jaz / ne poznam gesla«." });
    const ok = await verifyPassword(String(req.body?.password || ""), p.password_hash);
    // Med čakanjem na scrypt se je geslo ali žeton lahko zamenjal.
    const same = ok && db.prepare("SELECT 1 FROM parents WHERE id = ? AND password_hash = ? AND verify_token_hash = ?").get(p.id, p.password_hash, p.verify_token_hash);
    if (!same) {
      acrossThrottle.fail(acct);
      ipThrottle.fail(req.ip);
      audit(db, { req, parentId: p.id, action: "verify_password_fail", ok: false });
      return res.status(401).json({ error: "Napačno geslo." });
    }
    confirmEmail(p.id, req);
    audit(db, { req, parentId: p.id, action: "verify_password" });
    // Geslo in dostop do e-pošte: kot prijava (Safari po registraciji v aplikaciji je potem tudi prijavljen).
    if (!req.parent) {
      accountLocks.unlock(p.id, req.deviceId);
      setSessionCookie(req, res, sessions.create(p.id));
    }
    res.json({ ok: true });
  });

  app.post("/api/auth/resend-verification", async (req, res) => {
    const p = req.parent;
    if (!p) return res.status(401).json({ error: "Prijavi se.", login: true });
    if (p.is_guest) return res.status(400).json({ error: "Najprej ustvari račun." });
    if (p.email_verified_at) return res.json({ ok: true, verified: true });
    const acct = `resend${p.id}`;
    const net = netKey(req.ip);
    const own = resendThrottle.blocked(acct);
    const hit = own ? resendThrottle.zapis(acct) : resendNetThrottle.blocked(net) ? resendNetThrottle.zapis(net) : null;
    if (hit && !isLocalRequest(req)) {
      const retry = Math.max(1, Math.ceil((hit.start + resendThrottle.windowMs - Date.now()) / 1000));
      const min = Math.ceil(retry / 60);
      res.set("Retry-After", String(retry));
      // Meja omrežja (šola, skupna povezava): nevtralno besedilo, ne »smo ti poslali« (#747 pregled 3).
      if (!own) return res.status(429).json({ error: `Iz tega omrežja je bilo poslanih veliko povezav. Poskusi znova čez ${min} min.`, code: "verify.tooManyNet", retry_after: retry, net: true });
      // Meja šteje tudi neuspela pošiljanja (AUDIT-196): besedilo ne trdi, da je sporočilo prišlo.
      return res.status(429).json({ error: `Za povezavo je bilo v kratkem že več zahtev. Če je sporočilo prišlo, ga poišči v e-pošti (tudi v mapah Promocije in Vsiljena pošta), sicer poskusi znova čez ${min} min.`, retry_after: retry });
    }
    // Neuspelo pošiljanje tudi šteje v mejo: skript ob izpadu ponudnika ne kliče Resend brez konca.
    resendThrottle.fail(acct);
    resendNetThrottle.fail(net);
    const token = randomToken();
    const url = `${baseUrl(req)}/api/auth/verify?token=${token}`;
    // AUDIT-196: nov žeton zamenja starega šele, ko ponudnik sporočilo sprejme; ob napaki prejšnja povezava velja naprej.
    // (Brez ključa Resend, lokalni razvoj: mailer sporočilo izpiše v dnevnik in to šteje kot poslano.)
    if (!(await sendMail(p.email, pismoPotrditve(p, url)))) {
      const kvota = mailer.kvota?.dovoli(true);
      if (kvota && !kvota.ok) {
        // Kvota pošte (naša ali Resend): nova pošta gre ven šele naslednji dan oz. mesec UTC.
        const zdaj = new Date();
        const naprej = /mesečn/.test(kvota.razlog) ? Date.UTC(zdaj.getUTCFullYear(), zdaj.getUTCMonth() + 1, 1) : Date.UTC(zdaj.getUTCFullYear(), zdaj.getUTCMonth(), zdaj.getUTCDate() + 1);
        const retry = Math.max(60, Math.ceil((naprej - zdaj.getTime()) / 1000));
        const h = Math.ceil(retry / 3600);
        const d = Math.ceil(retry / 86400); // mesečna kvota: do ~744 h, nad 48 h v dneh (vsaj 3)
        const cez = h > 48 ? { code: "verify.mailQuotaDays", params: { d }, text: `${d} dni` } : { code: "verify.mailQuota", params: { h }, text: `${h} h` };
        res.set("Retry-After", String(retry));
        return res.status(429).json({ error: `Dosežena je meja pošiljanja e-pošte. Nove povezave nismo poslali, zato prejšnja še velja (če ni potekla). Poskusi znova čez ${cez.text}.`, code: cez.code, params: cez.params, retry_after: retry });
      }
      res.set("Retry-After", "60");
      return res.status(503).json({ error: "Pošiljanje e-pošte trenutno ne deluje. Nove povezave nismo poslali, zato prejšnja še velja (če ni potekla). Poskusi znova čez nekaj minut.", code: "verify.mailDown", retry_after: 60 });
    }
    // Velja zadnje uspešno poslano sporočilo (hkratni »Pošlji znova« v dveh zavihkih, kot pred AUDIT-196). Ne pišemo, če
    // je bil e-naslov med pošiljanjem potrjen (potrditev, nova gesla, Apple: vsi ti tokovi žeton počistijo in naslov
    // potrdijo) ali zamenjan (pošta je šla na star naslov).
    const zapis = db.prepare("UPDATE parents SET verify_token_hash = ?, verify_expires_at = ? WHERE id = ? AND email_verified_at IS NULL AND email = ?")
      .run(sha256(token), isoIn(VERIFY_DAYS), p.id, p.email);
    if (!zapis.changes) {
      if (getParent(p.id)?.email_verified_at) return res.json({ ok: true, verified: true });
      return res.status(409).json({ error: "Račun se je medtem spremenil. Osveži stran in poskusi znova." });
    }
    res.json({ ok: true, ...(devLinks(req, p.email) ? { dev_verify_url: url } : {}) });
  });

  app.post("/api/auth/login", json, async (req, res) => {
    const email = String(req.body?.email || "").trim().toLowerCase();
    const key = `prijava|${email}|${req.ip}`; // predpona: ključi drugih poti v istem omejevalniku (export5|IP, promo|5) se ne prekrivajo z e-naslovom
    if (throttle.blocked(key) || emailThrottle.blocked(email) || ipThrottle.blocked(req.ip)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez 15 minut." });
    const p = parentByEmail(email);
    const password = String(req.body?.password || "");
    // Poskusi v teku štejejo k mejam (I-04): hkratni poskusi z istim e-naslovom ne obidejo meje ugibanja.
    const koncaj = [throttle.zacni(key), emailThrottle.zacni(email), ipThrottle.zacni(req.ip)];
    let ok;
    let rehashed;
    try {
      // Brez računa enako dolgo računamo, da čas odgovora ne izda, ali e-naslov obstaja.
      ok = p ? await verifyPassword(password, p.password_hash) : await fakeVerify();
      // Močnejši zapis gesla, samo ko vrsta za scrypt ni zasedena (I-04); sicer prijava vseeno uspe, zamenjamo naslednjič.
      rehashed = ok && needsRehash(p.password_hash) ? await rehashPassword(password) : null;
    } finally {
      for (const k of koncaj) k();
    }
    // Med čakanjem na scrypt se je geslo lahko zamenjalo (ponastavitev odjavi vse seje) ali je bil račun izbrisan:
    // takrat staro geslo ne sme odpreti nove seje.
    const same = ok && db.prepare("SELECT password_hash FROM parents WHERE id = ?").get(p.id)?.password_hash === p.password_hash;
    if (!same) {
      throttle.fail(key);
      emailThrottle.fail(email);
      ipThrottle.fail(req.ip);
      audit(db, { req, parentId: p?.id ?? null, action: "login_fail", ok: false });
      return res.status(401).json({ error: "Napačen e-naslov ali geslo." });
    }
    const fromGuest = req.parent?.is_guest && req.parent.id !== p.id ? req.parent : null;
    // Profila brez računa ne zavržemo potiho: brez prostora v paketu prijava ne uspe.
    if (fromGuest && !canAdopt(fromGuest, p)) {
      return res.status(409).json({ error: "Profila brez računa ni mogoče prenesti, ker v paketu tega računa ni prostora. Ustvari nov račun ali najprej izbriši podatke brez računa.", guest_conflict: true });
    }
    throttle.reset(key);
    if (rehashed) db.prepare("UPDATE parents SET password_hash = ? WHERE id = ? AND password_hash = ?").run(rehashed, p.id, p.password_hash);
    audit(db, { req, parentId: p.id, action: "login" });
    const guest = fromGuest ? adoptGuest(fromGuest, p) : null;
    accountLocks.unlock(p.id, req.deviceId);
    setSessionCookie(req, res, sessions.create(p.id));
    res.json({ parent: publicParent(p), ...(guest ? { guest_moved: guest.moved } : {}) });
  });

  app.post("/api/auth/logout", (req, res) => {
    // Profili na napravi ostanejo odklenjeni (geslo samo enkrat, j 2026-10-30); brez seje niso dostopni,
    // ob ponovni prijavi z geslom računa pa jih ni treba odklepati znova.
    if (req.parent) accountLocks.lock(req.parent.id, req.deviceId);
    if (req.parent) audit(db, { req, parentId: req.parent.id, action: "logout" });
    sessions.destroy(readCookie(req));
    clearSessionCookie(req, res);
    // Gumb »Odjava« na zaslonu za geslo profila je navaden obrazec (deluje tudi, če skript odpove).
    if (req.accepts(["json", "html"]) === "html") return res.redirect(303, "/");
    res.json({ ok: true });
  });

  // Premlad za lasten račun (checkAge): Evklid pošlje staršu povezavo na stran za starše.
  // Naslova ne shranimo; besedilo je stalno, zato ga ni mogoče zlorabiti za poljubna sporočila.
  app.post("/api/auth/ask-parent", json, async (req, res) => {
    const email = String(req.body?.email || "").trim().toLowerCase();
    if (!EMAIL_RE.test(email) || email.length > 200) return res.status(400).json({ error: "Vpiši veljaven e-naslov starša." });
    const net = netKey(req.ip);
    if (inviteIpThrottle.blocked(net) || inviteToThrottle.blocked(email) || inviteAllThrottle.blocked("*")) return res.status(429).json({ error: "Preveč sporočil. Poskusi čez eno uro ali pošlji povezavo drugače." });
    if (!mailer.enabled && !devLinks(req, req.body?.email)) return res.status(503).json({ error: "Pošiljanje e-pošte trenutno ne deluje. Pošlji povezavo drugače.", mail: false });
    inviteIpThrottle.fail(net);
    inviteToThrottle.fail(email);
    inviteAllThrottle.fail("*");
    const name = String(req.body?.name || "").replace(/[^\p{L}\p{M} '-]/gu, "").replace(/\s+/g, " ").trim().slice(0, 30);
    // »prosnja=1«: stran za starše pokaže obvestilo »Vaš otrok bi rad …« samo staršu, ki mu je otrok poslal povezavo.
    const url = `${baseUrl(req)}/starsi.html?${name ? `ime=${encodeURIComponent(name)}&` : ""}prosnja=1`;
    const sent = await sendMail(email, parentInviteEmail(url, name));
    if (!sent) return res.status(502).json({ error: "Sporočila ni bilo mogoče poslati. Pošlji povezavo drugače.", mail: false });
    res.json({ ok: true });
  });

  app.post("/api/auth/forgot", json, async (req, res) => {
    const email = String(req.body?.email || "").trim().toLowerCase();
    if (forgotThrottle.blocked(email) || forgotThrottle.blocked(req.ip)) return res.status(429).json({ error: "Preveč poskusov. Poskusi čez eno uro." });
    forgotThrottle.fail(email);
    forgotThrottle.fail(req.ip);
    const p = parentByEmail(email);
    let devUrl;
    if (p) {
      const token = randomToken();
      update(p.id, { reset_token_hash: sha256(token), reset_expires_at: isoIn(1 / 24) });
      audit(db, { req, parentId: p.id, action: "password_reset_request" });
      devUrl = `${baseUrl(req)}/?reset=${token}`;
      await sendMail(p.email, resetEmail(devUrl));
    }
    // Enak odgovor ne glede na to, ali račun obstaja.
    res.json({ ok: true, ...(devLinks(req, p?.email) && devUrl ? { dev_reset_url: devUrl } : {}) });
  });

  app.post("/api/auth/reset", json, async (req, res) => {
    const token = String(req.body?.token || "");
    const password = String(req.body?.password || "");
    const check = req.body?.check === true;
    if (!check && password.length < 8) return res.status(400).json({ error: "Geslo mora imeti vsaj 8 znakov." });
    const p = token && db.prepare("SELECT * FROM parents WHERE reset_token_hash = ?").get(sha256(token));
    if (!p || Date.parse(p.reset_expires_at) < Date.now()) return res.status(400).json({ error: "Povezava je potekla. Zahtevaj novo." });
    // { token, check: true }: ob odprtju povezave samo, kaj bi novo geslo izbrisalo (AUDIT-135); nič se ne spremeni.
    if (check) return res.json({ ok: true, drop: preConfirmLoss(p) });
    const hash = await hashPassword(password);
    // Povezava velja enkrat: ob hkratnih zahtevah z istim žetonom uspe le prva.
    if (!db.prepare("SELECT 1 FROM parents WHERE id = ? AND reset_token_hash = ?").get(p.id, p.reset_token_hash)) return res.status(400).json({ error: "Povezava je potekla. Zahtevaj novo." });
    // Nepotrjen račun: novo geslo nastavi lastnik nabiralnika, račun pa je lahko ustvaril kdo drug (#747 pregled 2).
    // Tudi kodo vabila je vnesel tisti, ki ga je ustvaril, ne nujno lastnik nabiralnika (#819).
    dropPreConfirm(p, req, "reset");
    if (!p.email_verified_at) dropPilotInvite(p.id, req);
    update(p.id, {
      password_hash: hash,
      reset_token_hash: null,
      reset_expires_at: null,
      email_verified_at: p.email_verified_at || new Date().toISOString(),
      verify_token_hash: null, // stara povezava za potrditev po ponastavitvi ne velja več (pregled #492 B, P2-2)
      verify_expires_at: null,
    });
    // Povezan Apple ID ni nujno lastnikov: povezan pred potrditvijo naslova (pregled #492 B, P2-1) ali dodan na potrjen
    // račun, o čemer je lastnik dobil e-pošto »če niste vi, nastavite novo geslo« (A P3-7). Ostane samo pri računu,
    // ustvarjenem s prijavo z Apple (brez gesla). Lastnik ga znova poveže s prijavo z Apple. Stolpec obstaja samo s
    // prijavo z Apple (server/mobile/apple-signin.js).
    if (p.apple_sub && (!p.email_verified_at || !String(p.password_hash || "").startsWith("none$"))) update(p.id, { apple_sub: null });
    // Vse seje (tudi napadalčeve) in obvestila na telefon po novem geslu ne veljajo; ključi razredov samo, če naslov še ni
    // bil potrjen (prevzem pred registracijo), sicer jih je dobil lastnik sam (pregled #492 A P2-4).
    dropForeignAccess(p.id, { classKeys: !p.email_verified_at });
    audit(db, { req, parentId: p.id, action: "password_reset" });
    claimPilotInvite(p.id, req); // potrjen račun s čakajočo kodo (sicer odpade zgoraj)
    accountLocks.unlock(p.id, req.deviceId);
    setSessionCookie(req, res, sessions.create(p.id));
    res.json({ ok: true });
  });

  return { checkAge, createParent, confirmEmail, pendInvite, claimPilotInvite, pilotCaka };
}
