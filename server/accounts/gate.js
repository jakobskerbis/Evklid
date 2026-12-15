// Zaščita testne različice z enim skupnim geslom (EVKLID_PASSWORD).
// Namesto okna brskalnika (HTTP Basic) pokažemo stran za prijavo in si geslo
// zapomnimo v piškotku, ki deluje tudi v aplikaciji na začetnem zaslonu telefona.
// Povezava ".../?geslo=..." prijavi takoj (za prijatelje, ki preizkušajo).
import { folioGlava, folioSlog } from "../jedro/folio-list.js";
import "../env.js";
import { BRAND, LEGACY } from "../brand.js";
import crypto from "node:crypto";
import express from "express";

const COOKIE = `${BRAND.slug}_geslo`;
// Piškotki iz časa prejšnjih imen (brand.json → legacy) še veljajo; ob naslednjem obisku jih zamenja nov.
const LEGACY_COOKIES = LEGACY.map((l) => ({ name: `${l.slug}_geslo`, salt: `${l.slug}-gate-v1` }));
const YEAR = 365 * 24 * 3600;
// Brez gesla: zdravje strežnika, ikone in opis spletne aplikacije (telefon jih
// prebere za bližnjico na začetnem zaslonu, preden je uporabnik prijavljen).
// /.well-known/security.txt: kontakt za prijavo ranljivosti (server/jedro/webapp.js) mora biti dosegljiv tudi za testno različico z geslom.
// /api/kozmetika/export ima svoj ključ (server/igre/avatar.js), prav tako izvoz in stanje prijav (server/pilot/reports.js).
const PUBLIC = [/^\/healthz$/, /^\/healthz\/alarm$/, /^\/api\/kozmetika\/export$/, /^\/api\/kozmetika\/prijave\/izvoz$/, /^\/api\/kozmetika\/prijave\/(message|lesson|app)\/\d+\/stanje$/, /^\/manifest\.webmanifest$/, /^\/icons\/[\w.-]+\.png$/, /^\/favicon\.ico$/, /^\/\.well-known\/assetlinks\.json$/, /^\/\.well-known\/security\.txt$/];

const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

function safeNext(v) {
  const s = typeof v === "string" ? v : "/";
  return s.startsWith("/") && !s.startsWith("//") && !s.startsWith("/\\") ? s : "/";
}

function loginPage({ next = "/", error = "" } = {}) {
  return `<!doctype html>
<html lang="sl"><head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Evklid – prijava</title>
<meta name="theme-color" content="#92372c">
<link rel="manifest" href="/manifest.webmanifest">
<link rel="icon" type="image/png" href="/icons/icon-192.png?v=kristal">
<link rel="apple-touch-icon" href="/icons/apple-touch-icon.png?v=kristal">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Evklid">
<style>${folioSlog}</style>
</head><body>
<form class="card" method="post" action="/prijava">
  ${folioGlava}
  <h1>Evklid</h1>
  <p>Testna različica. Vpiši geslo za preizkus.</p>
  ${error ? `<p class="err" role="alert">${esc(error)}</p>` : ""}
  <input type="password" name="geslo" aria-label="Geslo" placeholder="Geslo" autocomplete="current-password" autofocus required>
  <input type="hidden" name="naprej" value="${esc(next)}">
  <button type="submit">Vstopi</button>
  <p class="tip">Namig: po prijavi v meniju brskalnika izberi »Dodaj na začetni zaslon«, da bo Evklid na telefonu kot aplikacija.</p>
</form>
</body></html>`;
}

// Skupno geslo velja samo brez računov. Z računi (EVKLID_ACCOUNTS=1) je vstop prijava v račun:
// kdor ni prijavljen, vidi stran za prijavo (j, 2026-10-30: »Brez skupnega gesla«).
// EVKLID_GATE=1 skupno geslo obdrži tudi z računi.
export function gateNeeded(env = process.env) {
  if (!env.EVKLID_PASSWORD) return false;
  return env.EVKLID_ACCOUNTS !== "1" || env.EVKLID_GATE === "1";
}

// Omejitev ugibanja skupnega gesla: 20 napačnih z enega naslova ali 200 skupaj v 15 minutah.
export const GATE_FAILS_IP = 20;
export const GATE_FAILS_ALL = 200;
const GATE_WINDOW_MS = 15 * 60 * 1000;

export function passwordGate(password) {
  const expected = Buffer.from(password);
  const token = crypto.createHmac("sha256", password).update(`${BRAND.slug}-gate-v1`).digest("hex");
  const legacyTokens = LEGACY_COOKIES.map((c) => ({ ...c, token: crypto.createHmac("sha256", password).update(c.salt).digest("hex") }));
  const fails = new Map(); // ip -> { n, until }
  const vsi = { n: 0, until: 0 }; // vsi napačni poskusi skupaj (K-13): menjava naslova IP omejitve ne obide
  const matches = (value) => {
    const b = Buffer.from(String(value ?? ""));
    return b.length === expected.length && crypto.timingSafeEqual(b, expected);
  };
  // Naslov za omejitev (K-13): s trust proxy req.ip, sicer naslov vtičnice. Glav, ki jih pošlje odjemalec
  // (X-Forwarded-For, CF-Connecting-IP), ne beremo. Za tunelom cloudflared imajo vsi isti naslov (127.0.0.1), zato je
  // tam omejitev skupna. Skupna meja (vsi naslovi) velja vedno; ob napadu za 15 minut ustavi nove prijave, kdor ima
  // piškotek, ostane prijavljen.
  const clientIp = (req) => String((req.app?.get("trust proxy") ? req.ip : null) || req.socket?.remoteAddress || "");
  const blocked = (req) => {
    const now = Date.now();
    if (vsi.n >= GATE_FAILS_ALL && vsi.until > now) return true;
    const f = fails.get(clientIp(req));
    return !!f && f.n >= GATE_FAILS_IP && f.until > now;
  };
  const fail = (req) => {
    const ip = clientIp(req);
    const now = Date.now();
    if (vsi.until < now) Object.assign(vsi, { n: 1, until: now + GATE_WINDOW_MS });
    else vsi.n++;
    const f = fails.get(ip);
    if (!f || f.until < now) {
      if (fails.size > 10000) for (const [k, v] of fails) if (v.until < now) fails.delete(k);
      if (fails.size > 10000) fails.clear(); // trda meja pomnilnika; skupna meja še vedno velja
      fails.set(ip, { n: 1, until: now + GATE_WINDOW_MS });
    } else f.n++;
  };
  const cookieMatches = (req, name, want) => {
    const m = String(req.headers.cookie || "").match(new RegExp(`(?:^|;\\s*)${name}=([a-f0-9]{64})`));
    return !!m && crypto.timingSafeEqual(Buffer.from(m[1]), Buffer.from(want));
  };
  const hasCookie = (req) => cookieMatches(req, COOKIE, token);
  const hasLegacyCookie = (req) => legacyTokens.some((c) => cookieMatches(req, c.name, c.token));
  // HTTP Basic šteje napačne poskuse kot obrazec (K-13); ob blokadi se geslo sploh ne preveri.
  const hasBasic = (req) => {
    const [scheme, b64] = String(req.headers.authorization || "").split(" ");
    if (!/^basic$/i.test(scheme || "")) return false;
    if (blocked(req)) return false;
    if (matches(Buffer.from(b64 || "", "base64").toString().split(":").slice(1).join(":"))) return true;
    fail(req);
    return false;
  };
  const setCookie = (req, res) => {
    const secure = req.secure || req.headers["x-forwarded-proto"] === "https";
    res.append("Set-Cookie", `${COOKIE}=${token}; Path=/; Max-Age=${YEAR}; HttpOnly; SameSite=Lax${secure ? "; Secure" : ""}`);
  };
  const wantsPage = (req) => req.method === "GET" && !req.path.startsWith("/api/") && /text\/html/.test(req.headers.accept || "");
  const showLogin = (req, res, status, error) =>
    res.status(status).type("html").set("Cache-Control", "no-store").send(loginPage({ next: safeNext(req.originalUrl), error }));

  const form = express.urlencoded({ extended: false, limit: "4kb" });
  return (req, res, next) => {
    if (req.path === "/prijava") {
      if (req.method !== "POST") return res.redirect(303, "/");
      return form(req, res, () => {
        const nextUrl = safeNext(req.body?.naprej);
        if (blocked(req)) return res.status(429).type("html").send(loginPage({ next: nextUrl, error: "Preveč napačnih poskusov. Poskusi čez 15 minut." }));
        if (!matches(req.body?.geslo)) {
          fail(req);
          return res.status(401).type("html").send(loginPage({ next: nextUrl, error: "Napačno geslo. Poskusi znova." }));
        }
        setCookie(req, res);
        res.redirect(303, nextUrl);
      });
    }
    // Povezava za prijatelje: /?geslo=... prijavi in odstrani geslo iz naslova.
    if (typeof req.query?.geslo === "string") {
      const url = new URL(req.originalUrl, "http://x");
      url.searchParams.delete("geslo");
      const clean = url.pathname + url.search;
      req.originalUrl = clean;
      if (blocked(req)) return showLogin(req, res, 429, "Preveč napačnih poskusov. Poskusi čez 15 minut.");
      if (matches(req.query.geslo)) {
        setCookie(req, res);
        return res.redirect(303, clean);
      }
      fail(req);
      return showLogin(req, res, 401, "Geslo v povezavi ne velja. Vpiši ga.");
    }
    if (PUBLIC.some((re) => re.test(req.path))) return next();
    if (hasCookie(req)) return next();
    if (hasLegacyCookie(req)) { setCookie(req, res); return next(); }
    if (hasBasic(req)) { setCookie(req, res); return next(); }
    if (wantsPage(req)) return showLogin(req, res, 401);
    res.status(401).json({ error: "Potrebna je prijava. Osveži stran in vpiši geslo." });
  };
}
