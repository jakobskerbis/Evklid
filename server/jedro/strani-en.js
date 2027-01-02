// Javne strani v angleščini (j, 30. 12. 2026): /o-evklidu, /zakaj-evklid, /starsi.html, /sole, /garancija.html, /pogoji.html,
// /zasebnost.html. Stran sestavi isti strežnik kot slovensko (cene, pogojni deli, osnutek), tu se tik pred pošiljanjem
// prevedejo odstavki. Slovenska stran ostane do bajta enaka.
//
// Jezik: ?l=en oziroma ?l=sl v naslovu, sicer jezik brskalnika (Accept-Language); shranjeno izbiro v aplikaciji uveljavi
// public/jezik-strani.js. Slovar: server/prevodi/en/strani.json, { odstavek: prevod }. V ključu je vsaka oznaka v vrstici
// <1>…</1> (ikona <1/>), vsako število, znesek ali datum pa ⟨1⟩, zato sprememba cene prevoda ne pokvari.
// Sprememba slovenskega odstavka: node scripts/prevodi/strani.mjs pokaže, kaj manjka (test/jezik/strani-en.test.js).
import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";
import { brezOznak } from "../prevodi/html.js";
import { jezikStrani, vrednostEn, zneski } from "../prevodi/sporocila.js";
import { BRAND } from "../brand.js";

export const STRANI = ["/o-evklidu", "/zakaj-evklid", "/starsi.html", "/sole", "/garancija.html", "/pogoji.html", "/zasebnost.html"];
// Pravna besedila: velja slovensko besedilo, prevod je v pomoč.
const PRAVNE = new Set(["/garancija.html", "/pogoji.html", "/zasebnost.html"]);
const STATICNE = new Set(["/starsi.html", "/garancija.html", "/pogoji.html", "/zasebnost.html"]);

const VRSTICNE = /^<\/?(?:a|abbr|b|bdi|br|cite|code|em|i|kbd|mark|q|s|small|span|strong|sub|sup|time|u|wbr)\b/i;
const ATRIBUTI = /\s(content|aria-label|alt|placeholder|title)="([^"]*)"/g;
const STEVILO = /\d{1,2}\. ?(?:\d{1,2}\.|(?:januar|februar|marec|marc|april|maj|junij|julij|avgust|septemb|oktob|novemb|decemb)\p{L}*) ?\d{4}|\d+(?:[.,]\d+)*(?:[ \u00a0]€)?/gu;

// Iskanje parov »začetek … konec« z indexOf: regularni izraz [\s\S]*? je pri mnogih začetkih brez konca kvadratno počasen.
/** Brez opomb HTML; ponavlja, dokler nastaja nova (»<!-<!-- x -->-«). Opomba brez konca ostane. */
export function brezOpomb(html) {
  for (;;) {
    let out = "", i = 0;
    for (;;) {
      const a = html.indexOf("<!--", i), b = a < 0 ? -1 : html.indexOf("-->", a + 4);
      if (b < 0) break;
      out += html.slice(i, a);
      i = b + 3;
    }
    if (!i) return html;
    html = out + html.slice(i);
  }
}
/** Prvi del od začetka do vključno konca → fn(del); brez ujemanja nespremenjeno. */
function zamenjajDel(html, zacetek, konec, fn) {
  const a = html.indexOf(zacetek), b = a < 0 ? -1 : html.indexOf(konec, a + zacetek.length);
  return b < 0 ? html : html.slice(0, a) + fn(html.slice(a, b + konec.length)) + html.slice(b + konec.length);
}
/** Konec oznake, ki se začne pri a (narekovaji smejo vsebovati »>«); -1, če oznake ni ali se ne konča. */
function konecOznake(html, a) {
  if (!/^<!?\/?[a-z]/i.test(html.slice(a, a + 4))) return -1;
  for (let i = a + 2; ; i++) {
    const n = html.indexOf('"', i), k = html.indexOf(">", i);
    if (k < 0) return -1;
    if (n < 0 || k < n) return k + 1;
    i = html.indexOf('"', n + 1);
    if (i < 0) return -1;
  }
}
const razrezi = (html) => {
  // Oznake in neprevedeni deli (skripte, slogi, ikone) kot celota.
  const out = [], male = html.replace(/[A-Z]+/g, (x) => x.toLowerCase()); // samo ASCII: dolžina ostane ista
  const brezKonca = new Set(); // celote, ki se od tu naprej ne zaprejo več (brez ponovnega iskanja do konca)
  let i = 0;
  for (let a = html.indexOf("<"); a >= 0; a = html.indexOf("<", Math.max(i, a + 1))) {
    const celota = /^<(script|style|svg)\b/.exec(male.slice(a, a + 8))?.[1];
    const z = celota && !brezKonca.has(celota) ? male.indexOf(`</${celota}>`, a) : -1;
    if (celota && z < 0) brezKonca.add(celota);
    const konec = z < 0 ? konecOznake(html, a) : z + celota.length + 3;
    if (konec < 0) {
      if (/^<!?\/?[a-z]/.test(male.slice(a, a + 4))) break; // oznaka brez konca: ostanek je besedilo
      continue;
    }
    if (a > i) out.push({ t: html.slice(i, a) });
    const o = html.slice(a, konec), ikona = celota === "svg";
    out.push({ o, ikona, vrstica: ikona || VRSTICNE.test(o) });
    i = konec;
  }
  if (i < html.length) out.push({ t: html.slice(i) });
  return out;
};

// Zaporedje delov enega odstavka → { kljuc, oznake, stevila, pred, po } (pred/po: oznake in presledki okoli besedila).
function odstavek(deli) {
  let a = 0, b = deli.length;
  const prazno = (d) => d.t !== undefined && !d.t.trim();
  // Oznaka, ki obda cel odstavek, ostane del ključa samo, kadar ni na robu obeh strani hkrati prazna.
  while (a < b && prazno(deli[a])) a++;
  while (b > a && prazno(deli[b - 1])) b--;
  const jedro = deli.slice(a, b);
  if (!jedro.some((d) => d.t !== undefined && /\p{L}/u.test(d.t))) return null;
  const oznake = [], stevila = [], odprte = [];
  let kljuc = "";
  for (const d of jedro) {
    if (d.t !== undefined) {
      kljuc += d.t.replace(/\s+/g, " ").replace(STEVILO, (x) => (stevila.push(x), `⟨${stevila.length}⟩`));
    } else if (/^<\//.test(d.o)) {
      const n = odprte.pop();
      if (!n) return null;
      oznake.push([`</${n}>`, d.o]);
      kljuc += `</${n}>`;
    } else {
      const n = oznake.filter(([k]) => !k.startsWith("</")).length + 1;
      const sama = d.ikona || /^<(?:br|wbr)\b/i.test(d.o);
      const k = sama ? `<${n}/>` : `<${n}>`;
      if (!sama) odprte.push(n);
      oznake.push([k, d.o]);
      kljuc += k;
    }
  }
  if (odprte.length) return null;
  const rob = (s) => [/^\s*/.exec(s)[0], /\s*$/.exec(s)[0]];
  return { kljuc: kljuc.trim(), oznake, stevila, pred: deli.slice(0, a), po: deli.slice(b), rob: [rob(kljuc)[0], rob(kljuc)[1]] };
}
const besedilo = (v) => {
  const stevila = [];
  return { kljuc: v.replace(/\s+/g, " ").trim().replace(STEVILO, (x) => (stevila.push(x), `⟨${stevila.length}⟩`)), stevila };
};
const vstavi = (en, stevila) => zneski(en.replace(/⟨(\d+)⟩/g, (m, n) => (stevila[n - 1] === undefined ? m : vrednostEn(stevila[n - 1]))));

/** Prevede stran; prevod(kljuc) vrne angleško besedilo ali undefined (ostane slovensko). */
export function prevediStran(html, prevod) {
  // Celica z golim zneskom (»9,99 €«) nima besedila za slovar, zapis zneska pa je angleški.
  const znesek = (t) => (/^\s*\d+(?:,\d+)?[ \u00a0]€\s*$/.test(t) ? zneski(vrednostEn(t)) : t);
  const zapis = (deli) => deli.map((d) => (d.t !== undefined ? znesek(d.t) : atributi(d.o))).join("");
  const atributi = (o) =>
    /^<(?:!--|\/|script|style|svg)/i.test(o)
      ? o
      : o.replace(ATRIBUTI, (m, ime, v) => {
          if (!/\p{L}{2}/u.test(v) || (ime === "content" && !/\b(?:name|property)="(?:description|og:title|og:description|og:image:alt|twitter:\w+|apple-mobile-web-app-title)"/i.test(o))) return m;
          const { kljuc, stevila } = besedilo(v);
          const en = prevod(kljuc);
          return en === undefined ? m : ` ${ime}="${vstavi(en, stevila).replace(/"/g, "&quot;")}"`;
        });
  html = brezOpomb(html); // oznake pogojnih delov so lahko tudi sredi odstavka ali atributa
  let out = "", tek = [];
  const izpisi = () => {
    if (!tek.length) return;
    const o = odstavek(tek);
    const en = o && prevod(o.kljuc);
    if (en === undefined || !o) out += zapis(tek);
    else {
      const oznake = new Map(o.oznake);
      out += zapis(o.pred) + o.rob[0] + vstavi(en, o.stevila).replace(/<\/?\d+\/?>/g, (k) => (oznake.has(k) ? atributi(oznake.get(k)) : "")) + o.rob[1] + zapis(o.po);
    }
    tek = [];
  };
  for (const d of razrezi(html)) {
    if (d.t !== undefined || d.vrstica) tek.push(d);
    else {
      izpisi();
      out += atributi(d.o);
    }
  }
  izpisi();
  return out;
}

let SLOVAR = null;
const slovar = () => (SLOVAR ||= JSON.parse(fs.readFileSync(new URL("../prevodi/en/strani.json", import.meta.url), "utf8")));

const OPOZORILO = `<p class="jezik-opomba" style="border:1px solid currentColor;border-radius:10px;padding:10px 14px;margin:0 0 16px">This is an English translation for your convenience. The Slovenian text is the binding one.</p>`;

const LD = `<script type="application/ld+json">`;

// Povezave na angleški strani ostanejo angleške: strani s prevodom dobijo ?l=en, prenos aplikacije lang=en (AUDIT-441).
const povezaveEn = (html) =>
  html.replace(/(<a\s(?:[^>]{0,400}?\s)?href=")(\/[^"?#]{0,80})(\?[^"#]{0,200})?(#[^"]{0,80})?"/gi, (m, pred, pot, q = "", sidro = "") => {
    if (pot === "/prenesi") return `${pred}${pot}?lang=en${sidro}"`;
    return STRANI.includes(pot) && !q ? `${pred}${pot}?l=en${sidro}"` : m;
  });

/** Angleška stran iz pripravljene slovenske (pot: naslov strani za povezave rel=alternate). */
export function angleskaStran(html, pot) {
  const s = slovar();
  let en = zamenjajDel(povezaveEn(prevediStran(html, (k) => s[k])), "<html", ">", (o) => o.replace('lang="sl"', 'lang="en"'));
  const naslov = `https://${BRAND.domain}${pot}`;
  en = zamenjajDel(en, '<link rel="canonical"', ">", () => `<link rel="canonical" href="${naslov}?l=en">`).replace(/(<meta property="og:url" content=")[^"]*"/i, `$1${naslov}?l=en"`).replace(/(<meta property="og:locale" content=")[^"]*"/i, '$1en_GB"');
  // Strukturirani podatki vprašanj (server/jedro/vidnost.js faqData) iz angleškega besedila.
  const vprasanjaEn = (j) => JSON.stringify(vprasanja(JSON.parse(j), en)).replace(/</g, "\\u003c");
  en = zamenjajDel(en, `${LD}{"@context":"https://schema.org","@type":"FAQPage"`, "</script>", (d) => `${LD}${vprasanjaEn(d.slice(LD.length, -"</script>".length))}</script>`);
  if (PRAVNE.has(pot)) en = zamenjajDel(en, "<h1", "</h1>", (h) => `${h}\n${OPOZORILO}`);
  // Vrnitev na slovensko stran: v nogi, sicer na koncu glavnega dela.
  const nazaj = `<p class="jezik-izbira" style="text-align:center;margin:16px 0"><a href="?l=sl" hreflang="sl" lang="sl">Slovenščina</a></p>`;
  return en.replace(/<\/body>/i, `${nazaj}\n</body>`);
}
const golo = (h) => brezOznak(h).replace(/[<>]/g, "").replace(/\s+/g, " ").trim();
function vprasanja(podatki, html) {
  const vsa = [];
  for (const del of html.split("<details").slice(1)) {
    const v = del.slice(del.indexOf(">") + 1).trimStart();
    const q = v.indexOf("</summary>"), a = q < 0 ? -1 : v.indexOf("</details>", q);
    if (v.startsWith("<summary>") && a > 0) vsa.push([v.slice("<summary>".length, q), v.slice(q + "</summary>".length, a)]);
  }
  return { ...podatki, inLanguage: "en", mainEntity: vsa.map(([q, a]) => ({ "@type": "Question", name: golo(q), acceptedAnswer: { "@type": "Answer", text: golo(a) } })) };
}

const kopije = new Map(); // zgoščena vrednost slovenske strani → angleška
function prevedi(html, pot) {
  const k = pot + crypto.createHash("sha1").update(html).digest("hex");
  let en = kopije.get(k);
  if (!en) {
    if (kopije.size > 40) kopije.clear();
    kopije.set(k, (en = angleskaStran(html, pot)));
  }
  return en;
}

/** Pred potmi strani (server/jedro/ni-strani.js): angleškemu obiskovalcu se poslana slovenska stran prevede. */
export function angleskeStrani(req, res, next) {
  if ((req.method !== "GET" && req.method !== "HEAD") || !STRANI.includes(req.path)) return next();
  res.vary("Accept-Language");
  if (jezikStrani(req) !== "en") return next();
  const send = res.send;
  res.send = function (telo) {
    res.send = send;
    return send.call(this, typeof telo === "string" && /^\s*<!doctype/i.test(telo) ? prevedi(telo, req.path) : telo);
  };
  req.angleskaStran = true;
  next();
}

/**
 * Za števcem obiskov (server/jedro/vidnost.js): strani, ki jih sicer pošlje express.static. Prebrane so enkrat, ob zagonu:
 * zahteva ne bere diska (nova različica aplikacije pomeni nov zagon).
 */
export const angleskeStaticne = (publicDir) => {
  const strani = new Map();
  for (const pot of STATICNE) {
    try {
      strani.set(pot, fs.readFileSync(path.join(publicDir, pot.slice(1)), "utf8"));
    } catch {} // brez datoteke odloči naslednja pot
  }
  return (req, res, next) => {
    const html = req.angleskaStran ? strani.get(req.path) : undefined;
    if (html === undefined) return next();
    res.set("Cache-Control", "no-cache").type("html").send(html);
  };
};
