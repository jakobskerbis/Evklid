// Slike in interaktivne skice v lekcijah (j, 23. 12. 2026): blok
//   :::skica nihanje/deska
//   opis: Deska z utežjo niha gor in dol, amplituda pojema …
//   :::
// pokaže predlogo »deska« iz public/skice-lekcij/nihanje/. V aplikaciji strežnik izpiše samo okvir z opisom, sliko doda
// brskalnik (public/skice-lekcij/nalozi.js); v tisku in PDF je slika že v strani (deklarativni senčni koren, brez skript).
// Inštruktor, iskanje in branje na glas dobijo opis. Zapis in dodajanje: content/lessons/README.md, »Skice«.
import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { enaBarva, kljucSkice, razcleniPaket, senca } from "../../public/skice-lekcij/paket.js";
import { BRAND } from "../brand.js";
import { prevediHtml } from "../prevodi/html.js";
import { slovar } from "../prevodi/moduli.js";
import { drawingText } from "../../public/risbe-izris.js";

export const SKICE_DIR = path.join(path.dirname(fileURLToPath(import.meta.url)), "../../public/skice-lekcij");
export const SKICA_RE = /^([ \t]*):::[ \t]*skica(?:[ \t]+([^\n]*?))?[ \t]*\n([\s\S]*?)\n[ \t]*:::[ \t]*$/gm;

/** Skica, ki se premika (ima kodo v skica.js in svojo sliko za tisk); druge predloge so mirne slike. */
const JE_SKICA = /^<\w+ class="skica"/;

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);

// Datoteke paketa v pomnilniku; znova le, ko se datoteka spremeni (kot lekcije: server/vsebina/textbook.js readLesson).
const datoteke = new Map();
function beri(pot, obdelaj = (s) => s, kljuc = pot) {
  let fd;
  try {
    fd = fs.openSync(pot, "r");
  } catch {
    return null;
  }
  // Čas in vsebina iz iste odprte datoteke: zamenjava med branjem ne more shraniti nove vsebine pod starim časom.
  try {
    const mtime = fs.fstatSync(fd).mtimeMs;
    const prej = datoteke.get(kljuc);
    if (prej?.mtime === mtime) return prej.v;
    const v = obdelaj(fs.readFileSync(fd, "utf8"));
    datoteke.set(kljuc, { mtime, v });
    return v;
  } finally {
    fs.closeSync(fd);
  }
}
// Angleško besedilo slik; slovar tiska ima samo odseke, ki jih slike.html nima (scripts/prevodi/skice.mjs).
const slovarSlik = (ime) => ({ ...slovar(path.join(SKICE_DIR, ime, "slike.html")), ...slovar(path.join(SKICE_DIR, ime, "tisk.html")) });
const paket = (ime, datoteka, jezik = "sl") => {
  const pot = path.join(SKICE_DIR, ime, datoteka);
  if (jezik !== "en") return beri(pot, razcleniPaket);
  return beri(pot, (s) => razcleniPaket(prevediHtml(s, slovarSlik(ime))), `${pot}?en`);
};

// Barve za tisk: strani za tisk nimajo barv aplikacije (public/style.css), papir je svetel. Slika je ožja, da na stran
// gre še besedilo. Slog pride za skupnim (osnova.css), da ga preglasi.
const SLOG_TISK =
  ":host{max-width:440px;margin:16px auto;--bg:#fff;--surface:#fff;--surface-2:#eef1f5;--text:#141821;--muted:#566070;--border:#d5dae2;--accent:#2353d1;--accent-soft:#e8eefc;--accent-text:#fff;--ok:#1e7a4c;--ok-bg:#e5f4ec;--danger:#c8323a;--danger-bg:#fdecec;--warm:#b0500a;--gold:#f5a524;color-scheme:light;print-color-adjust:exact;-webkit-print-color-adjust:exact}.v-aplikaciji{margin:0;padding:0 16px 12px;font-size:13px;color:var(--muted)}";
// Ena vrstica: prazna vrstica bi v Markdownu končala blok HTML, zamik pa bi postal koda.
const vVrstico = (s) => s.replace(/\/\*[\s\S]*?\*\//g, "").replace(/\s*\n\s*/g, " ").trim();

function zaTisk({ paket: p, ime }, jezik) {
  const slike = paket(p, "slike.html", jezik);
  let telo = paket(p, "tisk.html", jezik)?.slike.get(ime) ?? slike?.slike.get(ime);
  if (!telo) return "";
  const slog = `${beri(path.join(SKICE_DIR, "osnova.css"))}\n${SLOG_TISK}\n${beri(path.join(SKICE_DIR, p, "slog.css"))}`;
  if (JE_SKICA.test(telo)) telo = telo.replace(/<\/(section|div)>$/, `<p class="v-aplikaciji">${jezik === "en" ? "This sketch moves in the app" : "Skica se premika v aplikaciji"} ${esc(BRAND.name)}.</p></$1>`);
  return vVrstico(enaBarva(senca(slog, slike.skupno, telo)));
}

/** Besedilo brez skic, za mesta zunaj bralnika lekcije (kartica teme, povzetek za tisk). */
export const brezSkic = (md) => md.replace(SKICA_RE, "").replace(/\n{3,}/g, "\n\n");

/** Bloke »:::skica« zamenja z okvirjem in opisom (html), s sliko (print) ali z »[Slika: opis]« (plain). */
export function expandSketches(md, mode = "html", jezik = "sl") {
  if (!md || !md.includes(":::")) return md;
  return md.replace(SKICA_RE, (_, zamik, kljuc, telo) => {
    const opis = drawingText(telo, jezik);
    const k = kljucSkice(kljuc);
    if (mode === "plain") return opis ? `[${jezik === "en" ? "Picture" : "Slika"}: ${opis}]` : "";
    const napis = `<p class="risba-opis">${esc(opis)}</p>`;
    const slika = mode === "print" && k ? zaTisk(k, jezik) : "";
    const okvir = slika
      ? `<div class="skica-lekcije"><template shadowrootmode="open">${slika}</template>${napis}</div>`
      : `<div class="skica-lekcije"${k ? ` data-skica="${k.paket}/${k.ime}"` : ""}>${napis}</div>`;
    return `\n\n${zamik}${okvir}\n\n`;
  });
}

/** Vsebina paketov, ki jih lekcija uporablja, za prstni odtis PDF-ja (ucbenik-pdf.js); brez skic prazen seznam, da se
 *  odtisi drugih PDF-jev ne spremenijo. */
export function sketchVersion(lesson) {
  const md = [...lesson.sections.map((s) => s.md), ...lesson.alternatives.map((s) => s.md), ...lesson.checks.map((c) => c.q)].join("\n");
  const paketi = new Set([...md.matchAll(SKICA_RE)].map((m) => kljucSkice(m[2])?.paket).filter(Boolean));
  if (!paketi.size) return [];
  const poti = ["osnova.css", ...[...paketi].sort().flatMap((p) => ["slike.html", "slog.css", "tisk.html"].map((f) => path.join(p, f)))];
  const h = crypto.createHash("sha256").update(SLOG_TISK);
  for (const f of poti) h.update(`\0${f}\0`).update(fs.existsSync(path.join(SKICE_DIR, f)) ? fs.readFileSync(path.join(SKICE_DIR, f)) : "");
  return [h.digest("hex")];
}

/** Napake v blokih »:::skica« ene lekcije (scripts/vsebina/check-lesson.js). */
export function sketchErrors(md) {
  const napake = [];
  for (const [, , kljuc, telo] of String(md || "").matchAll(SKICA_RE)) {
    const kje = `skica »${kljuc || ""}«`;
    const k = kljucSkice(kljuc);
    if (!k) napake.push(`${kje}: ime zapiši kot <paket>/<ime> (public/skice-lekcij/<paket>/slike.html)`);
    else {
      const p = paket(k.paket, "slike.html");
      const slika = p?.slike.get(k.ime);
      if (!p) napake.push(`${kje}: paketa public/skice-lekcij/${k.paket}/ ni`);
      else if (!slika) napake.push(`${kje}: v public/skice-lekcij/${k.paket}/slike.html ni predloge »${k.ime}«`);
      else if (JE_SKICA.test(slika) && !paket(k.paket, "tisk.html")?.slike.has(k.ime))
        napake.push(`${kje}: ni slike za tisk (node scripts/vsebina/skice-tisk.cjs ${k.paket})`);
    }
    const opis = drawingText(telo);
    if (opis.length < 20) napake.push(`${kje}: manjka »opis:« (vsaj 20 znakov): besedilo, ki sliko nadomesti slepemu učencu in inštruktorju`);
    if (/[_^$]/.test(opis)) napake.push(`${kje}: opis bere bralnik zaslona: brez formul, indekse in eksponente zapiši z besedami ali znaki Unicode (F₁, x²)`);
    const drugo = telo.split("\n").find((v) => v.trim() && !/^\s*opis\s*:/i.test(v));
    if (drugo) napake.push(`${kje}: neznana vrstica »${drugo.trim().slice(0, 60)}« (dovoljen je samo »opis:«)`);
  }
  return napake;
}
