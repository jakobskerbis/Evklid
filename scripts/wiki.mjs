#!/usr/bin/env node
// Samodejne strani wikija za razvoj (docs/wiki/samodejno/, j 20. 12. 2026: »wiki za Evklid v Obsidianu«).
// Wiki je mapa docs/ kot trezor Obsidian (docs/wiki/Domov.md). Ročne strani razložijo, ta skript pa iz repozitorija
// sestavi sezname, ki bi ročno hitro zastareli: vsi dokumenti, nastavitve in stikala EVKLID_*, področja testov, lekcije;
// merila kakovosti, pokritost načrtov, delovni tokovi in deli kode so v scripts/spomin/seznami.mjs.
//
//   node scripts/wiki.mjs            → zapiše docs/wiki/samodejno/*.md
//   node scripts/wiki.mjs --izpis    → samo izpiše imena strani in število vrstic (nič ne zapiše)
//
// Poženi ga ob mesečnem zapisu zemljevida kode (docs/pregled.md, »Code scope rule«) ali kadar wiki zastari.
// Strani niso preverjene v CI na svežino, da PR drugih niti ne pade zaradi novega dokumenta.
import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { dodatneStrani } from "./spomin/seznami.mjs";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const GITHUB = "https://github.com/jakobskerbis/Evklid/blob/main/";
const IZHOD = "docs/wiki/samodejno";

const beri = (rel) => fs.readFileSync(path.join(ROOT, rel), "utf8");
const obstaja = (rel) => fs.existsSync(path.join(ROOT, rel));

function datoteke(dir, ujema, { brez = [] } = {}) {
  const abs = path.join(ROOT, dir);
  if (!fs.existsSync(abs)) return [];
  const out = [];
  for (const e of fs.readdirSync(abs, { withFileTypes: true })) {
    const rel = path.posix.join(dir, e.name);
    if (e.name.startsWith(".") || e.name === "node_modules" || brez.includes(rel)) continue;
    if (e.isDirectory()) out.push(...datoteke(rel, ujema, { brez }));
    else if (ujema.test(e.name)) out.push(rel);
  }
  return out.sort((a, b) => a.localeCompare(b, "sl"));
}

// Povezava, ki deluje v Obsidianu in na GitHubu: relativna pot, presledki kot %20.
const povezava = (od, cilj) => path.posix.relative(path.posix.dirname(od), cilj).split("/").map(encodeURIComponent).join("/");
const celica = (s) => String(s).replace(/\\/g, "\\\\").replace(/\|/g, "\\|").replace(/\s+/g, " ").trim();
const skrajsaj = (s, n = 160) => (s.length > n ? s.slice(0, n - 1).replace(/\s+\S*$/, "") + " …" : s);

// Naslov (prvi # ) in prvi odstavek besedila dokumenta, brez oblikovanja Markdown.
export function povzetekDokumenta(besedilo) {
  const vrstice = besedilo.replace(/\r\n/g, "\n").replace(/^---\n[\s\S]*?\n---\n/, "").split("\n");
  let naslov = "";
  let opis = "";
  let vKodi = false;
  for (const v of vrstice) {
    if (/^```/.test(v)) { vKodi = !vKodi; continue; }
    if (vKodi) continue;
    const t = v.trim();
    if (!naslov && /^#\s+/.test(t)) { naslov = t.replace(/^#\s+/, ""); continue; }
    if (!t || /^(#|\||>|<!--|---|\*\*\*|!\[)/.test(t)) { if (opis) break; continue; }
    opis += (opis ? " " : "") + t;
    if (opis.length > 200) break;
  }
  opis = opis.replace(/\[([^\]]+)\]\([^)]*\)/g, "$1").replace(/[*_`]/g, "").replace(/^[-*]\s+/, "");
  return { naslov, opis: skrajsaj(opis) };
}

function glava(naslov, ukaz, datum) {
  return [
    `# ${naslov}`,
    "",
    `> Samodejno ustvarjeno z \`${ukaz}\` (${datum}). Ne urejaj ročno: znova poženi skript. Nazaj na [Domov](../Domov.md).`,
    "",
  ];
}

export function stranDokumenti(datum) {
  const dok = datoteke("docs", /\.md$/, { brez: ["docs/wiki"] });
  const poMapah = new Map();
  for (const rel of dok) {
    const mapa = path.posix.dirname(rel);
    if (!poMapah.has(mapa)) poMapah.set(mapa, []);
    poMapah.get(mapa).push(rel);
  }
  const od = `${IZHOD}/dokumenti.md`;
  const out = glava("Vsi dokumenti v docs/", "node scripts/wiki.mjs", datum);
  out.push(`Vseh dokumentov: **${dok.length}**. Velikih dokumentov (\`predmetniki-*\`) ne beri v celoti, išči v njih.`, "");
  for (const [mapa, seznam] of poMapah) {
    out.push(`## ${mapa}/`, "", "| Dokument | O čem |", "|---|---|");
    for (const rel of seznam) {
      const { naslov, opis } = povzetekDokumenta(beri(rel));
      const ime = path.posix.basename(rel, ".md");
      const o = [naslov && naslov !== ime ? `**${naslov}**` : "", opis].filter(Boolean).join(" – ");
      out.push(`| [${ime}](${povezava(od, rel)}) | ${celica(o)} |`);
    }
    out.push("");
  }
  return out.join("\n");
}

// Opisi stikal iz tabele »Nastavitve okolja« v README.md (vrstica lahko opiše več imen hkrati).
export function opisiIzReadme(readme) {
  const opisi = new Map();
  for (const v of readme.split("\n")) {
    if (!/^\| `[A-Z]/.test(v)) continue;
    const stolpci = v.split(/(?<!\\)\|/).map((s) => s.trim());
    const imena = stolpci[1].match(/[A-Z][A-Z0-9_]{2,}/g) || [];
    const opis = skrajsaj(stolpci[3] || "", 140);
    // Vrstica za več imen ima privzete vrednosti vseh skupaj (»low / low / high«): pokaži jih pri prvem imenu.
    imena.forEach((ime, k) => {
      if (!opisi.has(ime)) opisi.set(ime, { privzeto: k === 0 ? stolpci[2] || "" : `kot \`${imena[0]}\``, opis });
    });
  }
  return opisi;
}

// Kratek opis iz kode: komentar v isti vrstici ali začetek bloka komentarjev tik nad prvo vrstico, ki ime omenja.
// Vzame samo besedilo, ki se začne kot stavek (velika črka, številka ali »), da opis ne začne sredi stavka.
const STAVEK = /^[A-ZČŠŽ0-9»„"]/;
export function opisIzKode(besedilo, ime) {
  const vrstice = besedilo.replace(/\r\n/g, "\n").split("\n");
  const i = vrstice.findIndex((v) => v.includes(ime));
  if (i < 0) return "";
  const komentar = (v) => v.match(/^\s*(?:\/\/|\*|\/\*\*?|#)\s?(.*)$/);
  // Ime je v komentarju (npr. v glavi datoteke): stavek iz te vrstice, ki ime vsebuje, ne opis datoteke nad njo.
  if (komentar(vrstice[i])) {
    const stavki = komentar(vrstice[i])[1].split(/(?<=[.;])\s+/);
    const s = (stavki.find((t) => t.includes(ime)) || "").replace(/^[-–*]\s*/, "").trim();
    return s.length >= 8 ? skrajsaj(s, 120) : "";
  }
  const vVrstici = vrstice[i].match(/\/\/\s*(.{8,})$/);
  if (vVrstici && !vVrstici[1].includes("://") && STAVEK.test(vVrstici[1].trim())) return skrajsaj(vVrstici[1].trim(), 120);
  let j = i - 1;
  if (j < 0 || !komentar(vrstice[j])) return "";
  // Največ dve vrstici komentarja tik nad vrstico: daljši blok navadno opisuje cel odsek, ne te nastavitve.
  if (j > 0 && komentar(vrstice[j - 1]) && STAVEK.test(komentar(vrstice[j - 1])[1].trim())) j--;
  const blok = [];
  for (let k = j; k < i && komentar(vrstice[k]); k++) blok.push(komentar(vrstice[k])[1].trim());
  const opis = blok.join(" ").replace(/\s+/g, " ").trim();
  return opis.length >= 8 && STAVEK.test(opis) ? skrajsaj(opis, 120) : "";
}

export function stranStikala(datum) {
  const viri = [...datoteke("server", /\.(m|c)?js$/), ...datoteke("scripts", /\.(m|c)?js$/)].filter((r) => r !== "scripts/wiki.mjs");
  const kje = new Map();
  for (const rel of viri) {
    for (const ime of new Set(beri(rel).match(/\bEVKLID_[A-Z0-9_]*[A-Z0-9]\b/g) || [])) {
      if (!kje.has(ime)) kje.set(ime, []);
      kje.get(ime).push(rel);
    }
  }
  const opisi = opisiIzReadme(obstaja("README.md") ? beri("README.md") : "");
  // Zagon in gostovanje berejo nastavitve tudi zunaj server/ (npm start: EVKLID_KOPICA_MB).
  const zagon = ["package.json", "render.yaml", "Dockerfile"].filter(obstaja).map(beri).join("\n");
  const imena = [...kje.keys()].sort();
  const opisanih = imena.filter((i) => opisi.has(i)).length;
  const out = glava("Nastavitve in stikala EVKLID_*", "node scripts/wiki.mjs", datum);
  out.push(
    "Vsako ime `EVKLID_…`, ki ga bere strežnik ali skript. Vrednosti nastavi j na Renderju (Environment) ali v `.env`; " +
      "ključev in gesel ta stran nikoli ne vsebuje. Stikalo, ki je izdelano, a izklopljeno, je vklopljeno šele, ko ga nastavi j.",
    "",
    `Imen: **${imena.length}**, od tega opisanih v [README](${GITHUB}README.md#nastavitve-okolja): **${opisanih}**. ` +
      "Kjer README molči, je opis komentar iz kode (lahko je skop); prazno polje pomeni, da poglej datoteko. " +
      "**skript** pomeni, da ime bere samo orodje v `scripts/` (meritve, izdelava), ne strežnik na Renderju.",
    "",
    "| Ime | Privzeto | Kaj | Kje v kodi |",
    "|---|---|---|---|",
  );
  for (const ime of imena) {
    const d = opisi.get(ime);
    const mesta = kje.get(ime);
    const pokazi = mesta.slice(0, 3).map((r) => `[${r}](${GITHUB}${r})`).join(", ");
    const vec = mesta.length > 3 ? ` +${mesta.length - 3}` : "";
    const prvi = mesta.find((r) => r.startsWith("server/")) || mesta[0];
    const izKode = d ? "" : opisIzKode(beri(prvi), ime);
    const opis = d?.opis || (izKode ? `${izKode} *(komentar v kodi)*` : "");
    // Ime samo v skriptih (meritve, orodja) ni nastavitev strežnika na Renderju.
    const samoSkript = mesta.every((r) => r.startsWith("scripts/")) && !zagon.includes(ime) ? "**skript** " : "";
    out.push(`| \`${ime}\` | ${celica(d?.privzeto || "")} | ${samoSkript}${celica(opis)} | ${pokazi}${vec} |`);
  }
  return out.join("\n") + "\n";
}

export function stranTesti(datum) {
  let trajanja = {};
  try { trajanja = JSON.parse(beri("test/trajanja.json")); } catch { /* brez meritev */ }
  const vsi = datoteke("test", /\.test\.(m|c)?js$/);
  const podrocja = new Map();
  for (const rel of vsi) {
    const deli = rel.split("/");
    const p = deli.length > 2 ? deli[1] : "(vrh mape test/)";
    if (!podrocja.has(p)) podrocja.set(p, { n: 0, s: 0 });
    const z = podrocja.get(p);
    z.n += 1;
    z.s += Number(trajanja[rel]) || 0;
  }
  const out = glava("Testi po področjih", "node scripts/wiki.mjs", datum);
  out.push(
    `Testnih datotek: **${vsi.length}**. Nov test gre k testom istega področja (CLAUDE.md), skupni pomočniki so v ` +
      "`test/pomocniki/`, podatki v `test/fixtures/`. Čas je izmerjen čas ene datoteke iz `test/trajanja.json` " +
      "(manjše je boljše; CI teste razdeli na 8 delov, da en del traja največ nekaj minut).",
    "",
    "| Področje | Datotek | Izmerjen čas (s) | Mapa |",
    "|---|---:|---:|---|",
  );
  for (const [p, z] of [...podrocja].sort((a, b) => a[0].localeCompare(b[0], "sl"))) {
    const mapa = p.startsWith("(") ? "test/" : `test/${p}/`;
    out.push(`| ${p} | ${z.n} | ${Math.round(z.s)} | [${mapa}](https://github.com/jakobskerbis/Evklid/tree/main/${mapa}) |`);
  }
  return out.join("\n") + "\n";
}

const PREDMETI = { MAT: "Matematika", FIZ: "Fizika", KEM: "Kemija", BIO: "Biologija", NAR: "Naravoslovje", UNI: "Fakultete" };

export function stranLekcije(datum) {
  const poti = fs
    .readdirSync(path.join(ROOT, "content/lessons"), { withFileTypes: true })
    .filter((e) => e.isDirectory())
    .sort((a, b) => a.name.localeCompare(b.name, "sl"));
  const vrstice = [];
  const vsote = new Map();
  for (const e of poti) {
    const n = datoteke(`content/lessons/${e.name}`, /\.md$/).length;
    const kljuc = e.name.split("-")[0];
    vsote.set(kljuc, (vsote.get(kljuc) || 0) + n);
    if (kljuc !== "UNI") vrstice.push(`| ${e.name} | ${n} |`);
  }
  const skupaj = [...vsote.values()].reduce((a, b) => a + b, 0);
  const out = glava("Lekcije po učnih poteh", "node scripts/wiki.mjs", datum);
  out.push(
    `Lekcij: **${skupaj}** v ${poti.length} poteh. Oblika lekcije: [content/lessons/README.md](${GITHUB}content/lessons/README.md); ` +
      "preverjanje: `node scripts/vsebina/check-lesson.js -q <datoteke>`. Lekcije pišeta in pregledujeta samo Opus ali Fable.",
    "",
    "## Po predmetih",
    "",
    "| Predmet | Lekcij |",
    "|---|---:|",
    ...[...vsote].map(([k, n]) => `| ${PREDMETI[k] || k} | ${n} |`),
    "",
    "## Šola (OŠ, SŠ, tekmovanja)",
    "",
    "Oznaka poti: predmet, stopnja (OS = osnovna šola, SS = srednja šola, TEK = tekmovanja), razred ali letnik.",
    "",
    "| Pot | Lekcij |",
    "|---|---:|",
    ...vrstice,
    "",
    `Fakultetne poti (\`UNI-*\`, ${vsote.get("UNI") || 0} lekcij) so naštete v mapi [content/lessons](https://github.com/jakobskerbis/Evklid/tree/main/content/lessons).`,
  );
  return out.join("\n") + "\n";
}

export function vseStrani(datum) {
  return {
    "dokumenti.md": stranDokumenti(datum),
    "stikala.md": stranStikala(datum),
    "testi.md": stranTesti(datum),
    "lekcije.md": stranLekcije(datum),
    ...dodatneStrani(ROOT, datum),
  };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const commit = spawnSync("git", ["rev-parse", "--short=10", "HEAD"], { cwd: ROOT, encoding: "utf8" }).stdout?.trim();
  const datum = `${new Date().toISOString().slice(0, 10)}${commit ? `, izhodiščni commit ${commit}` : ""}`;
  const strani = vseStrani(datum);
  const samoIzpis = process.argv.includes("--izpis");
  if (!samoIzpis) fs.mkdirSync(path.join(ROOT, IZHOD), { recursive: true });
  for (const [ime, vsebina] of Object.entries(strani)) {
    const cilj = path.join(ROOT, IZHOD, ime);
    // Stran, na kateri se je spremenil samo datum ali commit, ostane nespremenjena (manj šuma v git).
    const brezDatuma = (t) => t.replace(/\(\d{4}-\d{2}-\d{2}(, izhodiščni commit \w+)?\)/, "");
    let prej = null;
    try { prej = fs.readFileSync(cilj, "utf8"); } catch { /* stran še ne obstaja */ }
    const enako = prej !== null && brezDatuma(prej) === brezDatuma(vsebina);
    if (!samoIzpis && !enako) fs.writeFileSync(cilj, vsebina);
    console.log(`${IZHOD}/${ime}: ${vsebina.split("\n").length} vrstic${enako ? " (brez sprememb)" : ""}`);
  }
}
