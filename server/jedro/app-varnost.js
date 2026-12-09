// Varnost strežnika aplikacije (del createApp v server/app.js): preusmeritev stare povezave na lastno domeno,
// varnostne glave (CSP, Permissions-Policy, HSTS, Cache-Control za /api). server/app.js izvozi CSP in sezname naprej.
import helmet from "helmet";
import crypto from "node:crypto";
import { BRAND } from "../brand.js";

// Stara povezava (ngrok ali začasni tunel Cloudflare) vodi na lastno domeno (brand.json), ko ta
// kaže na ta isti strežnik: nameščena aplikacija in shranjene povezave tako ne ostanejo prazne.
export const INSTANCE = crypto.randomUUID();
const TUNNEL_HOST = /\.(ngrok(-free)?\.(app|dev|io|pizza)|trycloudflare\.com)$/i;
export function mountOldLinkRedirect(app, homeCheck) {
  const domain = BRAND.domain;
  if (!domain || process.env[`${BRAND.env}_PREUSMERI`] === "0") return;
  const check = homeCheck || (async () => {
    const r = await fetch(`https://${domain}/healthz/stanje`, { signal: AbortSignal.timeout(4000) });
    return (await r.json()).id === INSTANCE;
  });
  // Odgovor velja 5 minut; potem ga osvežimo v ozadju (zahteva ne čaka do 4 s, sicer bi service
  // worker po svojem roku 4 s ponudil shranjeno stran namesto preusmeritve). Čaka le prva zahteva.
  let known = { at: 0, ok: false };
  let pending = null;
  const refresh = () => (pending ||= check().catch(() => false).then((ok) => {
    known = { at: Date.now(), ok };
    pending = null;
    return ok;
  }));
  const homeIsUs = () => {
    if (Date.now() - known.at < 5 * 60 * 1000) return known.ok;
    const p = refresh();
    return known.at ? known.ok : p;
  };
  app.use(async (req, res, next) => {
    if (!TUNNEL_HOST.test(req.hostname || "") || !req.originalUrl.startsWith("/") || !(await homeIsUs())) return next();
    res.set("Cache-Control", "no-store");
    res.redirect(302, `https://${domain}${req.originalUrl}`);
  });
}

// Varnostne glave (helmet). CSP: samo lastne skripte (brez vrinjenih), slogi tudi vrinjeni (KaTeX, style=),
// slike samo lastne, data: in blob: (fotografije s kamere, posnetki); točka A3: nobena slika z drugih strani
// (kotiček z novicami slik nima, besedilo od modela in učencev jih ne sme naložiti, public/rich.js).
// Plačilo (Stripe) in portal sta navadni preusmeritvi (location.href), zato ju CSP ne omejuje.
// Mobilna aplikacija (Expo) uporablja API in svoj WebView z lokalnim HTML, zato je CSP ne zadeva.
export const CSP = {
  "default-src": ["'self'"],
  "script-src": ["'self'"],
  "style-src": ["'self'", "'unsafe-inline'"],
  "img-src": ["'self'", "data:", "blob:"],
  "font-src": ["'self'", "data:"],
  "connect-src": ["'self'"],
  "media-src": ["'self'", "blob:"],
  "worker-src": ["'self'", "blob:"],
  "object-src": ["'none'"],
  "base-uri": ["'self'"],
  "form-action": ["'self'"],
  "frame-ancestors": ["'none'"],
};
// Kamera (skeniranje, fotografija naloge) in mikrofon (govor) samo za to stran; senzorji gibanja za igre.
// Brez »web-share«: Chrome ga ne pozna in na vsaki strani izpiše opozorilo v konzolo (pregled javnih strani 21. 11. 2026, P11);
// navigator.share deluje tudi brez njega.
export const PERMISSIONS_POLICY = [
  "camera=(self)",
  "microphone=(self)",
  "fullscreen=(self)",
  "accelerometer=(self)",
  "gyroscope=(self)",
  "magnetometer=(self)",
  "clipboard-write=(self)",
  "geolocation=()",
  "payment=()",
  "usb=()",
  "serial=()",
  "hid=()",
  "midi=()",
  "display-capture=()",
  "browsing-topics=()",
  "xr-spatial-tracking=()",
].join(", ");
// Imena polj obrazcev z geslom ali osebnimi podatki (public/racun/account.js, public/racun/racun.js): gesla računa in profilov
// (other_pw_<id>), letnica rojstva profila (vedno v #child-form), datum rojstva in e-naslov starša (#ask-parent; »name«
// ne, ker ga imajo tudi druge strani). Ne »geslo« (server/accounts/gate.js /?geslo=). Isti seznam ima public/sw.js (navigacija iz
// kopije ne pride do strežnika; test/accounts/obrazec-profila.test.js primerja oba).
export const POLJA_OBRAZCA = /^(?:(?:current_|new_|profile_)?password|other_pw_.*|birth_(?:year|date)|parent_email)$/;
// Polja poizvedbe z žetonom ali kodo iz povezave (/?reset=, /?verify=, /?gost=, ?koda=, ?token=, /?geslo=,
// /placaj.html?t=, &session_id=): stran s takim poljem dobi Cache-Control: no-store, da je brskalnikov predpomnilnik HTTP
// ne hrani pod polnim naslovom z žetonom. Isti seznam ima public/sw.js (test/varnost/zeton-no-store.test.js primerja oba).
export const POLJA_ZETONA = /^(?:reset|verify|gost|token|koda|geslo|t|session_id)$/;
// Javni podatki brez osebnih (učne poti, učbenik, formule): brskalnik jih sme hraniti in preveriti (ETag).
const PUBLIC_API = /^\/api\/(paths|programs|formulas|references|textbook\/|topic|lesson|teacher\/topics|account\/prices)(\/|\?|$)/;

export function securityHeaders(app) {
  app.use(
    helmet({
      contentSecurityPolicy: { useDefaults: false, directives: CSP },
      strictTransportSecurity: false, // spodaj, samo prek https
      referrerPolicy: { policy: "strict-origin-when-cross-origin" },
      crossOriginOpenerPolicy: { policy: "same-origin" },
      crossOriginEmbedderPolicy: false,
      xFrameOptions: { action: "deny" },
    }),
  );
  app.use((req, res, next) => {
    res.set("Permissions-Policy", PERMISSIONS_POLICY);
    if (req.secure) res.set("Strict-Transport-Security", "max-age=31536000; includeSubDomains");
    // Odgovori API so osebni: ne v predpomnilnik (poti, ki nastavijo svoje predpomnjenje, to prepišejo).
    if (req.path.startsWith("/api/")) res.set("Cache-Control", PUBLIC_API.test(req.originalUrl) ? "no-cache" : "no-store");
    next();
  });
}
