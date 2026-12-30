#!/usr/bin/env node
// Wiki za razvoj kot ena spletna stran (j 20. 12. 2026: »naredi ga še za iPad«). Iste strani kot trezor Obsidian
// (docs/, začetek docs/wiki/Domov.md), zapakirane v eno datoteko HTML, ki jo odpreš v brskalniku ali v aplikaciji
// Claude na iPadu, telefonu ali računalniku: vsi dokumenti, iskanje, diagrami Mermaid in zemljevid (Zemljevid.canvas).
// Besedilo se izriše v brskalniku (marked, DOMPurify, Mermaid s CDN jsdelivr, pripete različice).
//
//   node scripts/wiki.mjs && node scripts/wiki-splet.mjs <izhod.html>
//
// Datoteka ni v repozitoriju; nit jo objavi kot Artifact (docs/wiki/Obsidian.md, »Na iPadu«) in jo ob spremembi
// wikija znova ustvari in objavi.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { razcleni } from "./spomin/format.mjs";
import * as odl from "./spomin/splet-odlocitve.mjs";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const DOCS = path.join(ROOT, "docs");

function md(dir) {
  const out = [];
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    if (e.name.startsWith(".")) continue;
    const p = path.join(dir, e.name);
    // Osebni zapiski v Obsidianu (wiki/zapiski/) niso v repozitoriju in ne sodijo na objavljeno stran.
    if (e.isDirectory()) { if (path.relative(DOCS, p).split(path.sep).join("/") !== "wiki/zapiski") out.push(...md(p)); }
    else if (e.name.endsWith(".md")) out.push(p);
  }
  return out;
}

// Ime pogleda v naslovu (#…): samo črke ASCII, številke in vezaji.
export const oznaka = (rel) =>
  rel.replace(/\.md$/, "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");

// Naslov je prvi # ; predloge imajo namesto njega {{title}}, zato zanje ime datoteke.
const naslov = (besedilo, rel) => {
  const h = besedilo.replace(/\r\n/g, "\n").match(/^#\s+(.+)$/m)?.[1];
  return (h && !h.includes("{{") ? h : path.basename(rel, ".md")).replace(/[`*_]/g, "");
};

// Lastnosti (YAML na vrhu ročnih strani wikija): preprosti pari »ključ: vrednost« in seznami »[a, b]«.
// Predloge jih obdržijo v besedilu, ker so del predloge.
export function lastnosti(besedilo) {
  const m = besedilo.match(/^---\n([\s\S]*?)\n---\n/);
  if (!m) return { meta: {}, md: besedilo };
  const meta = {};
  for (const vrsta of m[1].split("\n")) {
    const k = vrsta.match(/^([A-Za-z_]+):\s*(.*)$/);
    if (!k) continue;
    const v = k[2].trim();
    meta[k[1]] = /^\[.*\]$/.test(v) ? v.slice(1, -1).split(",").map((x) => x.trim()).filter(Boolean) : v;
  }
  return { meta, md: besedilo.slice(m[0].length) };
}

export function zberi() {
  const zapiski = path.join(DOCS, "wiki/zapiski/README.md");
  const strani = [...md(DOCS), ...(fs.existsSync(zapiski) ? [zapiski] : [])]
    .map((abs) => {
      const rel = path.relative(DOCS, abs).split(path.sep).join("/");
      const besedilo = fs.readFileSync(abs, "utf8").replace(/\r\n/g, "\n");
      const skupina = /^wiki\/odlocitve\/ADR-/.test(rel) ? "odlocitve" : rel.startsWith("wiki/samodejno/") ? "samodejno" : rel.startsWith("wiki/predloge/") ? "predloge" : rel.startsWith("wiki/") ? "wiki" : "docs";
      if (skupina === "odlocitve") {
        const id = path.basename(rel, ".md"), z = { id, ...razcleni(besedilo) };
        return { rel, id: oznaka(rel), naslov: `${id}: ${z.meta.naslov}`, skupina, razdelek: "", stanje: z.meta.stanje, md: odl.zaSplet(z) };
      }
      const { meta, md: telo } = skupina === "wiki" ? lastnosti(besedilo) : { meta: {}, md: besedilo };
      return { rel, id: oznaka(rel), naslov: naslov(telo, rel), skupina, razdelek: meta.razdelek || "", md: telo };
    })
    .sort((a, b) => a.rel.localeCompare(b.rel, "sl"));
  const platno = JSON.parse(fs.readFileSync(path.join(DOCS, "wiki/Zemljevid.canvas"), "utf8"));
  return { strani, platno };
}

// Razdelki menija (polje »razdelek« na vrhu strani) in vrstni red strani v njih, kot na strani Domov.
export const RAZDELKI = ["Začetek", "Projektni spomin", "Kako delamo", "Evklid", "Zgodovina", "Tvoj prostor"];
const RED = ["Domov", "ZACNI-TUKAJ", "VZDRZEVANJE", "POMEMBNE-UGOTOVITVE", "ZAVRNJENE-RESITVE", "Navodila", "Slovar", "Obsidian", "Pot-spremembe", "Procesi", "Preizkusi", "Recepti", "Zgradba", "Odlocitve", "Zgodovina", "README"];

// Povratne povezave (kot »Backlinks« v Obsidianu): za vsako stran id-ji strani, ki se povezujejo nanjo, ročne strani wikija
// najprej. Upoštevane so relativne povezave Markdown na .md (tudi v blokih kode, kar ni škodljivo); samodejni seznami
// niso vir (povezujejo se na vse). Pokvarjena povezava (npr. »%zz«) se preskoči in ne podre gradnje.
export function povratne(strani) {
  const poRel = new Map(strani.map((s) => [s.rel, s]));
  const nazaj = new Map();
  for (const s of strani) {
    if (s.skupina === "samodejno") continue;
    const ze = new Set();
    for (const [, h] of s.md.matchAll(/\]\(([^)\s]+?\.md)(?:#[^)\s]*)?\)/g)) {
      if (/^[a-z]+:/i.test(h) || h.startsWith("/")) continue;
      let pot;
      try { pot = decodeURIComponent(h); } catch { continue; }
      const cilj = path.posix.normalize(path.posix.join(path.posix.dirname(s.rel), pot));
      const t = poRel.get(cilj);
      if (!t || t === s || ze.has(t.rel)) continue;
      ze.add(t.rel);
      if (!nazaj.has(t.rel)) nazaj.set(t.rel, []);
      nazaj.get(t.rel).push(s);
    }
  }
  const red = (x) => (x.skupina === "wiki" ? 0 : x.skupina === "predloge" ? 1 : 2);
  for (const s of strani) s.nazaj = (nazaj.get(s.rel) || []).sort((a, b) => red(a) - red(b) || a.rel.localeCompare(b.rel, "sl")).map((x) => x.id);
  return strani;
}

export function sestavi(datum) {
  const { strani, platno } = zberi();
  for (const s of strani.filter((s) => s.skupina === "wiki")) {
    const i = RED.indexOf(path.basename(s.rel, ".md"));
    s.red = i < 0 ? 99 : i;
  }
  povratne(strani);
  const podatki = JSON.stringify({ datum, strani, platno, razdelki: RAZDELKI, odlocitve: odl.podatki(ROOT) }).replace(/</g, "\\u003c");
  return PREDLOGA.replace("/*ODL-SLOG*/", () => odl.SLOG).replace("/*ODL-KODA*/", () => odl.KODA).replace("__PODATKI__", () => podatki).replace(/__DATUM__/g, datum);
}

const PREDLOGA = String.raw`<!DOCTYPE html>
<html lang="sl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Evklid: wiki za razvoj</title>
<meta name="claude:search" content="Wiki za razvoj aplikacije Evklid: zgradba, pravila, odločitve, pot spremembe, slovar in vsi razvojni dokumenti. Na levi je meni z iskanjem, na desni stran za branje; zemljevid prikaže dele aplikacije kot kartice s puščicami. Podobno kot Obsidian ali interni wiki projekta.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
:root{color-scheme:light dark;--bg:light-dark(#ffffff,#0f1420);--side:light-dark(#eef3fb,#161d2c);--ink:light-dark(#152033,#e6ebf3);--mut:light-dark(#5a6678,#9aa6b8);--acc:light-dark(#2563eb,#6ea2ff);--line:light-dark(#d9e1ec,#2a3446);--code:light-dark(#f2f5f9,#1b2333)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
html,body{height:100%}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.6 Inter,system-ui,-apple-system,Segoe UI,sans-serif;overflow-x:clip}
a{color:var(--acc)}
#app{display:grid;grid-template-columns:300px minmax(0,1fr);height:100%}
#side{background:var(--side);border-right:1px solid var(--line);display:flex;flex-direction:column;height:100%;overflow:hidden}
#glava{padding:18px 16px 10px}
#glava h1{font-size:20px;margin:0;line-height:1.2}
#glava p{margin:2px 0 10px;color:var(--mut);font-size:13px}
#isci{width:100%;font:16px Inter,system-ui,sans-serif;padding:10px 12px;border:1px solid var(--line);border-radius:10px;background:var(--bg);color:var(--ink)}
#isci:focus-visible,button:focus-visible,a:focus-visible{outline:3px solid var(--acc);outline-offset:2px}
#meni{overflow-y:auto;padding:4px 8px 24px;flex:1}
#meni h2{font-size:13px;color:var(--mut);margin:16px 8px 4px;font-weight:600}
#meni a{display:block;padding:9px 10px;border-radius:8px;text-decoration:none;color:var(--ink);font-size:15px;line-height:1.3}
#meni a small{display:block;color:var(--mut);font-size:13px}
#meni a[aria-current]{background:var(--acc);color:#fff}
#meni a[aria-current] small{color:#dbe7ff}
#meni details summary{cursor:pointer;padding:8px 10px;font-size:14px;color:var(--mut);min-height:44px;display:flex;align-items:center}
main{overflow-y:auto;height:100%}
#vrh{position:sticky;top:0;display:none;align-items:center;gap:10px;padding:8px 12px;background:var(--bg);border-bottom:1px solid var(--line);z-index:2}
#vrh button{font:600 15px Inter,system-ui,sans-serif;min-height:44px;padding:0 14px;border:1px solid var(--line);border-radius:10px;background:var(--side);color:var(--ink)}
#vrh span{font-weight:600;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
article{max-width:820px;margin:0 auto;padding:28px 24px 80px}
article h1{font-size:34px;line-height:1.15;margin:0 0 16px}
article h2{font-size:23px;margin:32px 0 8px}
article h3{font-size:18px;margin:24px 0 6px}
article code{background:var(--code);padding:1px 5px;border-radius:5px;font-size:.9em;overflow-wrap:anywhere}
article pre{background:var(--code);padding:12px 14px;border-radius:10px;overflow-x:auto}
article pre code{padding:0;overflow-wrap:normal}
article blockquote{margin:12px 0;padding:6px 14px;border-left:4px solid var(--acc);color:var(--mut)}
article blockquote.opomba{color:var(--ink);background:light-dark(#eef4ff,#172238);border-radius:0 10px 10px 0;padding:10px 16px}
article blockquote.opomba .on{font-weight:700;margin-bottom:2px}
article blockquote.op-tip{border-color:#16a34a;background:light-dark(#ecfbf1,#13261b)}
article blockquote.op-warning,article blockquote.op-important{border-color:#d97706;background:light-dark(#fff7e8,#2a2112)}
article blockquote.opomba p{margin:4px 0}article blockquote.opomba ul{margin:4px 0;padding-left:20px}
.scroll{overflow-x:auto;margin:12px 0}
table{border-collapse:collapse;font-size:14px;line-height:1.45}
th,td{border:1px solid var(--line);padding:6px 9px;text-align:left;vertical-align:top}
th{background:var(--side)}
.pot{color:var(--mut);font-size:13px;margin-bottom:6px}
.pot a{margin-left:8px}
.nazaj{margin-top:32px;padding-top:12px;border-top:1px solid var(--line)}.nazaj h2{font-size:15px}.nazaj small{color:var(--mut)}
.mermaid{background:#fff;border-radius:10px;padding:10px;overflow-x:auto}
.zadetek{margin:0 0 16px}
.zadetek p{margin:2px 0;color:var(--mut);font-size:14px}
mark{background:#ffe58a;color:#111;border-radius:3px}
#platno{position:relative;overflow:auto;border:1px solid var(--line);border-radius:12px;height:calc(100vh - 170px);min-height:420px;background:light-dark(#f6f8fc,#0b1019);touch-action:pan-x pan-y}
#platno .notr{position:relative;transform-origin:0 0}
.sk{position:absolute;border:2px solid;border-radius:14px}
.sk b{position:absolute;top:-34px;left:4px;font-size:22px}
.kr{position:absolute;border:2px solid var(--line);border-radius:10px;background:var(--bg);padding:10px 14px;overflow:hidden;font-size:15px;line-height:1.4;color:var(--ink);text-align:left;font-family:inherit}
.kr h1,.kr h2{font-size:18px;margin:0 0 6px}.kr ul{margin:0;padding-left:18px}.kr p{margin:4px 0}
button.kr{cursor:pointer;display:flex;flex-direction:column;justify-content:flex-start;align-items:stretch}
button.kr .dat{color:var(--mut);font-size:12px}
button.kr strong{display:block;font-size:18px;margin:2px 0 6px}
button.kr span.opis{color:var(--mut);font-size:14px}
#zoom{display:flex;gap:8px;margin:0 0 10px}
#zoom button{min-width:44px;min-height:44px;font:600 18px Inter,system-ui,sans-serif;border:1px solid var(--line);border-radius:10px;background:var(--side);color:var(--ink)}
/*ODL-SLOG*/
@media(max-width:900px){#app{grid-template-columns:minmax(0,1fr)}#side{position:fixed;inset:0 25% 0 0;z-index:5;transform:translateX(-102%);visibility:hidden;transition:transform .2s,visibility .2s;box-shadow:0 0 40px #0005}#app.odprt #side{transform:none;visibility:visible}#vrh{display:flex}article{padding:18px 16px 80px}article h1{font-size:28px}}
@media(max-width:560px){#side{inset:0 8% 0 0}}
@media(prefers-reduced-motion:reduce){#side{transition:none}}
</style>
</head>
<body>
<div id="app">
<nav id="side" aria-label="Strani wikija">
<div id="glava"><h1>Evklid wiki</h1><p>Stanje repozitorija __DATUM__</p>
<input id="isci" type="search" placeholder="Išči po vseh straneh" aria-label="Išči po vseh straneh" autocomplete="off"></div>
<div id="meni"></div>
</nav>
<main id="glavno">
<div id="vrh"><button id="odpri" aria-controls="side">Meni</button><span id="vrhnaslov">Evklid wiki</span></div>
<article id="vsebina"><h1>Evklid: wiki za razvoj</h1><p>Nalagam strani …</p></article>
</main>
</div>
<script id="podatki" type="application/json">__PODATKI__</script>
<script src="https://cdn.jsdelivr.net/npm/marked@15.0.6/marked.min.js" integrity="sha384-b5hg04N6F0rvyz1a/GVoPPY0JcqGTARCmEuFCqwQKX3zq7LsxhV+n+6Ykh2pQOCH" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/dompurify@3.2.3/dist/purify.min.js" integrity="sha384-osZDKVu4ipZP703HmPOhWdyBajcFyjX2Psjk//TG1Rc0AdwEtuToaylrmcK3LdAl" crossorigin="anonymous"></script>
<script>
{
const P = JSON.parse(document.getElementById("podatki").textContent);
const poRel = new Map(P.strani.map(s => [s.rel, s]));
const poId = new Map(P.strani.map(s => [s.id, s]));
const GH = "https://github.com/jakobskerbis/Evklid/blob/main/docs/";
const $ = id => document.getElementById(id);
const esc = t => String(t).replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"})[c]);
const app = $("app"), meni = $("meni"), vsebina = $("vsebina"), glavno = $("glavno");

function pot(od, cilj) {
  const deli = od.split("/").slice(0, -1);
  for (const d of cilj.split("/")) { if (d === "..") deli.pop(); else if (d && d !== ".") deli.push(d); }
  return deli.join("/");
}

function zgradiMeni(filter) {
  const s = P.strani;
  const vrsta = (x, sm) => '<a href="#' + x.id + '">' + esc(x.naslov) + (sm ? '<small>' + esc(x.rel) + '</small>' : '') + '</a>';
  const wiki = s.filter(x => x.skupina === "wiki").sort((a, b) => a.red - b.red || a.rel.localeCompare(b.rel));
  const sam = s.filter(x => x.skupina === "samodejno");
  const pred = s.filter(x => x.skupina === "predloge");
  const docs = s.filter(x => x.skupina === "docs");
  const mape = {};
  for (const d of docs) { const m = d.rel.includes("/") ? d.rel.split("/")[0] + "/" : "docs/"; (mape[m] = mape[m] || []).push(d); }
  const raz = [...P.razdelki, ""].map(r => [r, wiki.filter(x => (P.razdelki.includes(x.razdelek) ? x.razdelek : "") === r)]).filter(([r, l]) => l.length || r === "Evklid");
  const ISCI_ODL = '<a href="#odlocitve">Išči odločitve (' + P.odlocitve.vse.length + ')</a>';
  meni.innerHTML = raz.map(([r, l]) => '<h2>' + esc(r || "Wiki") + '</h2>' + l.map(x => vrsta(x)).join("") + (r === "Evklid" ? '<a href="#zemljevid">Zemljevid Evklida</a>' : r === "Projektni spomin" ? ISCI_ODL : "")).join("") +
    '<h2>Samodejni seznami</h2>' + sam.map(x => vrsta(x)).join("") +
    '<h2>Predloge</h2>' + pred.map(x => vrsta(x)).join("") +
    '<h2>Vsi dokumenti (' + docs.length + ')</h2>' +
    Object.entries(mape).map(([m, l]) => '<details' + (m === "docs/" ? ' open' : '') + '><summary>' + esc(m) + ' (' + l.length + ')</summary>' + l.map(x => vrsta(x, true)).join("") + '</details>').join("");
  oznaci();
}

function oznaci() {
  const h = location.hash.slice(1) || "wiki-domov";
  for (const a of meni.querySelectorAll("a")) a.toggleAttribute("aria-current", a.getAttribute("href") === "#" + h);
}

function popraviPovezave(stran) {
  for (const a of vsebina.querySelectorAll("a[href]")) {
    if (a.closest(".nazaj")) continue; // povratne povezave že kažejo na stran (#id)
    const h = a.getAttribute("href");
    if (/^(https?:|mailto:)/.test(h)) { a.target = "_blank"; a.rel = "noopener"; continue; }
    if (h.startsWith("#")) { const id = decodeURIComponent(h.slice(1)); a.removeAttribute("href"); a.setAttribute("role", "link"); a.tabIndex = 0; a.dataset.sidro = id; continue; }
    const [datoteka, sidro] = h.split("#");
    const cilj = pot(stran.rel, decodeURIComponent(datoteka));
    if (cilj === "wiki/Zemljevid.canvas") { a.href = "#zemljevid"; continue; }
    const s = poRel.get(cilj);
    if (s) { a.href = "#" + s.id; if (sidro) a.dataset.cakaSidro = sidro; }
    else { a.href = "https://github.com/jakobskerbis/Evklid/tree/main/docs/" + cilj; a.target = "_blank"; a.rel = "noopener"; }
  }
  for (const img of vsebina.querySelectorAll("img")) {
    const a = document.createElement("a"); a.textContent = "Slika: " + (img.alt || img.getAttribute("src"));
    a.href = GH + pot(stran.rel, img.getAttribute("src") || ""); a.target = "_blank"; img.replaceWith(a);
  }
  // Opombe (callout) v obliki Obsidiana: »> [!vrsta] Naslov« na začetku citata.
  for (const bq of vsebina.querySelectorAll("blockquote")) {
    const p = bq.firstElementChild;
    const m = p && p.tagName === "P" && p.firstChild && p.firstChild.nodeType === 3 && p.firstChild.nodeValue.match(/^\[!([a-z]+)\][+-]?[ \t]*([^\n]*)\n?/i);
    if (!m) continue;
    const vrsta = m[1].toLowerCase();
    p.firstChild.nodeValue = p.firstChild.nodeValue.slice(m[0].length);
    const n = document.createElement("div"); n.className = "on";
    n.textContent = m[2] || ({ tip: "Namig", warning: "Pozor", important: "Pomembno", summary: "Na kratko" })[vrsta] || "Opomba";
    bq.classList.add("opomba", "op-" + vrsta); bq.prepend(n);
    if (!p.textContent.trim() && !p.children.length) p.remove();
  }
  for (const t of vsebina.querySelectorAll("table")) { const d = document.createElement("div"); d.className = "scroll"; t.replaceWith(d); d.append(t); }
}

let mermaidNalaganje = null;
function mermaid() {
  if (!mermaidNalaganje) mermaidNalaganje = new Promise((ok, ne) => {
    const s = document.createElement("script"); s.src = "https://cdn.jsdelivr.net/npm/mermaid@11.4.1/dist/mermaid.min.js"; s.integrity = "sha384-rbtjAdnIQE/aQJGEgXrVUlMibdfTSa4PQju4HDhN3sR2PmaKFzhEafuePsl9H/9I"; s.crossOrigin = "anonymous";
    s.onload = () => { window.mermaid.initialize({ startOnLoad: false, theme: "default" }); ok(window.mermaid); }; s.onerror = ne; document.body.append(s);
  });
  return mermaidNalaganje;
}

// »Povezave sem«: strani, ki se povezujejo na to (sestavi jih povratne() ob gradnji).
function nazajHtml(s) {
  const l = (s.nazaj || []).map(id => poId.get(id)).filter(Boolean);
  if (!l.length) return "";
  return '<section class="nazaj"><h2>Povezave sem (' + l.length + ')</h2><ul>' +
    l.map(x => '<li><a href="#' + x.id + '">' + esc(x.naslov) + '</a> <small>' + esc(x.rel) + '</small></li>').join("") + '</ul></section>';
}

function pokaziStran(s) {
  // Brez obeh knjižnic (CDN ni dosegljiv) pokažemo surovo besedilo, nikoli neprečiščenega HTML.
  const html = window.marked && window.DOMPurify ? DOMPurify.sanitize(marked.parse(s.md)) : "<pre>" + esc(s.md) + "</pre>";
  vsebina.innerHTML = '<div class="pot">' + esc(s.rel) + '<a href="' + GH + encodeURI(s.rel) + '" target="_blank" rel="noopener">na GitHubu</a></div>' +
    html + nazajHtml(s);
  popraviPovezave(s);
  const m = [...vsebina.querySelectorAll("pre code.language-mermaid")];
  if (m.length) {
    for (const c of m) { const d = document.createElement("div"); d.className = "mermaid"; d.textContent = c.textContent; c.parentElement.replaceWith(d); }
    mermaid().then(mm => mm.run({ nodes: vsebina.querySelectorAll(".mermaid") })).catch(() => {});
  }
}

function pokaziPlatno() {
  const c = P.platno;
  const minX = Math.min(...c.nodes.map(n => n.x)) - 40, minY = Math.min(...c.nodes.map(n => n.y)) - 60;
  const W = Math.max(...c.nodes.map(n => n.x + n.width)) - minX + 40, H = Math.max(...c.nodes.map(n => n.y + n.height)) - minY + 40;
  const barve = { "1": "#ef4444", "2": "#f97316", "3": "#eab308", "4": "#22c55e", "5": "#06b6d4", "6": "#a855f7" };
  const poz = Object.fromEntries(c.nodes.map(n => [n.id, n]));
  const st = n => 'left:' + (n.x - minX) + 'px;top:' + (n.y - minY) + 'px;width:' + n.width + 'px;height:' + n.height + 'px';
  let h = "";
  for (const n of c.nodes) {
    const b = barve[n.color] || "";
    if (n.type === "group") h += '<div class="sk" style="' + st(n) + ';border-color:' + (b || "#888") + ';background:' + (b || "#888") + '14"><b style="color:' + (b || "#888") + '">' + esc(n.label) + '</b></div>';
    else if (n.type === "text") h += '<div class="kr" style="' + st(n) + (b ? ';border-color:' + b : '') + '">' + (window.marked && window.DOMPurify ? DOMPurify.sanitize(marked.parse(n.text)) : "<pre>" + esc(n.text) + "</pre>") + '</div>';
    else { const s = poRel.get(n.file); const opis = s ? s.md.replace(/\x60\x60\x60[\s\S]*?\x60\x60\x60/g, "").replace(/^#.*$/m, "").replace(/[#>*_|\x60\[\]()-]/g, " ").replace(/\s+/g, " ").trim().slice(0, 170) + " …" : ""; h += '<button class="kr" data-cilj="' + (s ? s.id : "") + '" style="' + st(n) + (b ? ';border-color:' + b : '') + '"><span class="dat">' + esc(n.file) + '</span><strong>' + esc(s ? s.naslov : n.file) + '</strong><span class="opis">' + esc(opis) + '</span></button>'; }
  }
  const stran = (n, s) => s === "right" ? [n.x + n.width, n.y + n.height / 2] : s === "left" ? [n.x, n.y + n.height / 2] : s === "top" ? [n.x + n.width / 2, n.y] : [n.x + n.width / 2, n.y + n.height];
  h += '<svg width="' + W + '" height="' + H + '" style="position:absolute;left:0;top:0;pointer-events:none"><defs><marker id="pu" markerWidth="10" markerHeight="10" refX="9" refY="5" orient="auto"><path d="M0,0L10,5L0,10z" fill="#8a97ab"/></marker></defs>';
  for (const e of c.edges) {
    const [x1, y1] = stran(poz[e.fromNode], e.fromSide), [x2, y2] = stran(poz[e.toNode], e.toSide);
    h += '<line x1="' + (x1 - minX) + '" y1="' + (y1 - minY) + '" x2="' + (x2 - minX) + '" y2="' + (y2 - minY) + '" stroke="#8a97ab" stroke-width="2.5" marker-end="url(#pu)"/>';
    if (e.label) h += '<text x="' + ((x1 + x2) / 2 - minX) + '" y="' + ((y1 + y2) / 2 - minY - 8) + '" fill="#8a97ab" font-size="15" text-anchor="middle">' + esc(e.label) + '</text>';
  }
  h += "</svg>";
  vsebina.innerHTML = '<h1>Zemljevid Evklida</h1><p>Tapni kartico z dokumentom, da ga odpreš. Povečavo spremeniš z gumboma, premikaš pa s prstom.</p>' +
    '<div id="zoom"><button id="manj" aria-label="Pomanjšaj">−</button><button id="vec" aria-label="Povečaj">+</button><button id="cel" aria-label="Prilagodi zaslonu">Cel zemljevid</button></div>' +
    '<div id="platno"><div class="notr" style="width:' + W + 'px;height:' + H + 'px">' + h + '</div></div>';
  const pl = $("platno"), notr = pl.firstElementChild;
  // Povezave v besedilnih karticah so od korena trezorja (docs/).
  for (const a of pl.querySelectorAll(".kr a[href]")) {
    const s = poRel.get(decodeURIComponent(a.getAttribute("href").split("#")[0]));
    if (s) a.href = "#" + s.id; else if (!/^https?:/.test(a.getAttribute("href"))) a.removeAttribute("href");
  }
  let z = 1;
  const nastavi = v => { z = Math.min(1.5, Math.max(0.2, v)); notr.style.transform = "scale(" + z + ")"; notr.parentElement.style.setProperty("--z", z); notr.style.marginRight = (W * z - W) + "px"; notr.style.marginBottom = (H * z - H) + "px"; };
  const cel = () => nastavi(Math.min(pl.clientWidth / W, pl.clientHeight / H));
  $("manj").onclick = () => nastavi(z / 1.25); $("vec").onclick = () => nastavi(z * 1.25); $("cel").onclick = cel;
  pl.addEventListener("click", e => { const b = e.target.closest("button.kr"); if (b && b.dataset.cilj) location.hash = b.dataset.cilj; });
  cel();
}

function isci(q) {
  const besede = q.toLowerCase().split(/\s+/).filter(Boolean);
  const zad = P.strani.map(s => {
    const t = s.md.toLowerCase(); let ocena = 0;
    for (const b of besede) { if (!t.includes(b)) return null; ocena += (s.naslov.toLowerCase().includes(b) ? 10 : 0) + Math.min(5, t.split(b).length - 1) + (s.skupina === "wiki" ? 3 : 0); }
    return { s, ocena };
  }).filter(Boolean).sort((a, b) => b.ocena - a.ocena).slice(0, 40);
  const izsek = s => { const t = s.md.replace(/\s+/g, " "); const i = t.toLowerCase().indexOf(besede[0]); const iz = t.slice(Math.max(0, i - 70), i + 130); let h = esc(iz); for (const b of besede) h = h.replace(new RegExp(b.replace(/[.*+?^$()|[\]\\{}]/g, "\\$&"), "gi"), m => "<mark>" + m + "</mark>"); return "… " + h + " …"; };
  vsebina.innerHTML = '<h1>Iskanje: ' + esc(q) + '</h1>' + (zad.length ? zad.map(z => '<div class="zadetek"><a href="#' + z.s.id + '">' + esc(z.s.naslov) + '</a>' + (z.s.stanje ? " " + znak(z.s.stanje) : "") + '<p>' + izsek(z.s) + '</p></div>').join("") : "<p>Ni zadetkov.</p>");
}

function prikazi() {
  const h = decodeURIComponent(location.hash.slice(1)) || "wiki-domov";
  if (PRESKOK[h]) { location.replace("#" + PRESKOK[h]); return; }
  if (h === "odlocitve") { pokaziOdlocitve(); $("vrhnaslov").textContent = "Odločitve"; document.title = "Odločitve · Evklid wiki"; }
  else if (h === "zemljevid") { pokaziPlatno(); $("vrhnaslov").textContent = "Zemljevid"; }
  else { const s = poId.get(h) || poId.get("wiki-domov"); pokaziStran(s); $("vrhnaslov").textContent = s.naslov; document.title = s.naslov + " · Evklid wiki"; }
  glavno.scrollTop = 0; oznaci();
  if (cakaSidro) { pojdiNaSidro(cakaSidro); cakaSidro = null; }
}

// Zaprt meni na ozkem zaslonu je skrit: fokus, ki bi ostal v njem, gre na gumb »Meni«.
function zapri() {
  if (!app.classList.contains("odprt")) return;
  const vMeniju = $("side").contains(document.activeElement);
  app.classList.remove("odprt");
  if (vMeniju) $("odpri").focus();
}

/*ODL-KODA*/

let cakaSidro = null;
function pojdiNaSidro(id) {
  id = decodeURIComponent(id).toLowerCase();
  const naslovi = [...vsebina.querySelectorAll("h1,h2,h3,h4")];
  const ime = x => x.textContent.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
  const cilj = naslovi.find(x => x.id === id || ime(x) === id.normalize("NFD").replace(/[\u0300-\u036f]/g, ""));
  if (cilj) cilj.scrollIntoView();
}

vsebina.addEventListener("click", e => {
  const a = e.target.closest("a"); if (!a) return;
  if (a.dataset.cakaSidro) cakaSidro = a.dataset.cakaSidro;
  if (a.dataset.sidro && !a.getAttribute("href")) { e.preventDefault(); pojdiNaSidro(a.dataset.sidro); }
});
vsebina.addEventListener("keydown", e => { const a = e.target.closest("[data-sidro]"); if (a && e.key === "Enter") pojdiNaSidro(a.dataset.sidro); });
meni.addEventListener("click", e => { if (e.target.closest("a")) zapri(); });
glavno.addEventListener("click", e => { if (!e.target.closest("#odpri")) zapri(); });
addEventListener("keydown", e => { if (e.key === "Escape") zapri(); });
// Med tipkanjem meni ostane odprt (iskalnik je v njem); zapre ga Enter ali izbira.
let zamik;
const poIskanju = () => { clearTimeout(zamik); const q = $("isci").value.trim(); if (q.length >= 2) isci(q); else prikazi(); };
$("isci").addEventListener("input", () => { clearTimeout(zamik); zamik = setTimeout(poIskanju, 200); });
$("isci").addEventListener("keydown", e => {
  if (e.key !== "Enter") return;
  e.preventDefault(); // fokus gre na »Meni«: brez tega bi ga isti Enter pritisnil in meni spet odprl
  poIskanju(); zapri();
});
$("odpri").addEventListener("click", () => app.classList.toggle("odprt"));
addEventListener("hashchange", () => { zapri(); prikazi(); });
zgradiMeni(); prikazi();
}
</script>
</body>
</html>
`;

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  const izhod = process.argv[2];
  if (!izhod) {
    console.error("Uporaba: node scripts/wiki-splet.mjs <izhod.html>");
    process.exit(1);
  }
  const html = sestavi(new Date().toISOString().slice(0, 10));
  fs.writeFileSync(izhod, html);
  console.log(`${izhod}: ${(html.length / 1024).toFixed(0)} KB`);
}
