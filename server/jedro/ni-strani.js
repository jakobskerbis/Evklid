// Kratke povezave na javne strani in prijazna stran 404 (pregled celotne aplikacije, 17. 11. 2026).
// - /pogoji, /zasebnost, /starsi, /garancija, /odstop: preusmeritev na .html (poizvedba, npr. ?vir=…, ostane), tako da
//   števec obiskov (pilot.js, rast.js) šteje isto stran kot prej. /sole ima svojo pot (server/accounts/sole.js).
// - Neznana pot: stran v slogu aplikacije namesto Expressovega »Cannot GET«; /api dobi JSON, drugo kratko besedilo.
import { folioGlava, folioSlog } from "./folio-list.js";
import { BRAND } from "../brand.js";

// - /sole.html → /sole (pregled javnih strani 21. 11. 2026, P8): ista stran na dveh naslovih je razpolovila uvrstitev pri
//   iskalnikih. Preusmeritev je pred števcem obiskov, zato se obisk šteje enkrat (na /sole).
export const KRATKE_POTI = { "/pogoji": "/pogoji.html", "/zasebnost": "/zasebnost.html", "/starsi": "/starsi.html", "/garancija": "/garancija.html", "/odstop": "/odstop.html", "/sole.html": "/sole" };

// Naslovi, ki jih kdo nareka ali napiše v opis profila (»evklid.app/prijava«), vodijo na del strani (P8). 302, ne 301:
// cilj je sidro, ki se lahko spremeni, brskalnik pa 301 hrani brez roka. Samo GET: POST /prijava ostane vratom z geslom
// (server/accounts/gate.js), ki so pred temi potmi in GET /prijava tam preusmerijo na začetek.
export const KRATKA_SIDRA = { "/prijava": "/#prijava", "/registracija": "/#registracija", "/cenik": "/o-evklidu#cene", "/cene": "/o-evklidu#cene" };

export function mountShortLinks(app) {
  app.get([...Object.keys(KRATKE_POTI), ...Object.keys(KRATKA_SIDRA)], (req, res, next) => {
    // Usmerjevalnik ne loči velikih črk in sprejme poševnico na koncu: preusmerimo samo točno pot.
    const q = req.originalUrl.indexOf("?");
    const query = q >= 0 ? req.originalUrl.slice(q) : "";
    const cilj = KRATKE_POTI[req.path];
    if (cilj) return res.redirect(301, cilj + query);
    const sidro = KRATKA_SIDRA[req.path];
    if (!sidro) return next();
    // Poizvedba (npr. ?vir=…) gre pred sidro: /cene?vir=ig → /o-evklidu?vir=ig#cene.
    const [pot, del] = sidro.split("#");
    res.redirect(302, `${pot}${query}#${del}`);
  });
}

const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);

// Preprosta stran v slogu aplikacije (barve iz public/style.css, svetla in temna po napravi), brez skript: stran 404 in
// odjava od tedenskih poročil (server/accounts/index.js). body je že pripravljen HTML (besedila ubežena pri klicatelju).
export function simplePage({ title, docTitle = title, body, lang = "sl" }) {
  const name = esc(BRAND.name);
  return `<!doctype html>
<html lang="${esc(lang)}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex">
<title>${esc(docTitle)} · ${name}</title><link rel="icon" type="image/svg+xml" href="/icons/favicon.svg?v=kristal">
<style>${folioSlog}</style></head><body><main><section>
${folioGlava}
<h1>${esc(title)}</h1>
${body}
</section></main></body></html>`;
}

export function notFoundPage() {
  const name = esc(BRAND.name);
  return simplePage({
    title: "Te strani ni",
    docTitle: "Strani ni",
    body: `<p>Povezava je morda zastarela ali napačno prepisana.</p>
<p class="muted" lang="en">This page does not exist.</p>
<a class="btn" href="/">Na začetek – ${name}</a>`,
  });
}

// Zadnji vmesnik v createApp (za vsemi potmi).
export function notFound(req, res) {
  if (/^\/api(\/|$)/i.test(req.path)) return res.status(404).json({ error: "Pot ne obstaja." });
  if ((req.method === "GET" || req.method === "HEAD") && req.accepts(["html", "json", "text"]) === "html") {
    return res.status(404).set("Cache-Control", "no-cache").type("html").send(notFoundPage());
  }
  res.status(404).type("text").send("Ta stran ne obstaja.");
}
