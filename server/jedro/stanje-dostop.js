// SEC-003 (utrditev strežnika 9,5): /healthz/stanje javno pokaže samo, kar potrebujejo odjemalci; podrobnosti
// (pošta, kopije, disk, pomnilnik, AI, ponovni zagoni, preverjevalniki …) samo z žetonom ali z istega računalnika.
// Javna polja in kdo jih bere:
//   id        stara povezava (tunel) → lastna domena (server/app.js mountOldLinkRedirect)
//   razlicica objava na Render in vrnitev (scripts/render-objava.js), osvežitev odprtih strani (public/app.js)
//   datoteke  osvežitev odprtih strani in 3D (public/app.js, public/3d/napake.js)
//   aktivni, mirujeMs, gorMs  mirni trenutek za posodobitev (scripts/nadzor.js), gorMs pri prijavah napak (docs)
// Podrobno: glava »Authorization: Bearer <EVKLID_STANJE_TOKEN>« (Straža, scripts/straza.mjs) ali zahteva z
// localhost brez posredniških glav (scripts/nadzor.js, scripts/vaja-obnove.mjs). Dokler EVKLID_STANJE_TOKEN ni
// nastavljen, ostane vse kot prej (vse podrobno), da Straža ne oslepi pred nastavitvijo skrivnosti v GitHubu.
// UptimeRobot bere /healthz/alarm (samo kratke kode), ki ostane javen.
import crypto from "node:crypto";

export const JAVNA_POLJA = ["id", "razlicica", "datoteke", "aktivni", "mirujeMs", "gorMs"];

export function javnoStanje(s) {
  const out = {};
  for (const k of JAVNA_POLJA) out[k] = s[k] ?? null;
  out.podrobno = false;
  return out;
}

const zgosti = (t) => crypto.createHash("sha256").update(String(t)).digest();

// Ista naprava: povezava z zanke in brez glav posrednika (Render, Cloudflare in ngrok jih vedno dodajo).
function lokalno(req) {
  const ip = String(req.socket?.remoteAddress || "");
  const h = req.headers || {};
  return /^(127\.|::1$|::ffff:127\.)/.test(ip) && !h["x-forwarded-for"] && !h.forwarded && !h["x-real-ip"] && !h["cf-connecting-ip"];
}

export function smePodrobno(req, env = process.env) {
  const zeton = env.EVKLID_STANJE_TOKEN;
  if (!zeton) return true;
  const m = /^Bearer\s+(\S+)$/i.exec(String(req.headers?.authorization || ""));
  if (m && crypto.timingSafeEqual(zgosti(m[1]), zgosti(zeton))) return true;
  return lokalno(req);
}
