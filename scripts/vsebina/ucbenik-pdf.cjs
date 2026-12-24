// Izdela PDF-je učbenika vnaprej (server/vsebina/ucbenik-pdf.js; j, 10. 11. 2026): za vsak predmet, razred in poglavje
// šolskega učbenika odpre isti pogled za tisk kot brskalnik (/ucbenik/…), ga s Chromiumom shrani kot PDF
// (pisave iz repozitorija, noga z virom in številko strani, kazalo s številkami strani, zaznamki) in vsak PDF
// samodejno pregleda. PDF, ki pregleda ne prestane, ne pride v kazalo (kazalo.json), zato zanj ostane rezerva.
//
//   node scripts/vsebina/ucbenik-pdf.cjs --out <mapa> [--samo MAT-OS-8,"MAT-OS-8?Racionalna števila"] [--vrsta razred,poglavje,predmet]
//        [--prejsnje <kazalo.json>]   že objavljeni PDF-ji z enako zgoščeno vrednostjo se ne izdelajo znova
//        [--obstojece <seznam.txt>]   imena datotek, ki so še objavljena (vnos brez datoteke se izdela znova)
//        [--vse]                      izdelaj vse, tudi nespremenjene
//        [--strogo]                   manjkajoče orodje (pdftoppm, qpdf) je napaka (CI); sicer se korak preskoči
// Izhod: <mapa>/<ime>.<zgoščena vrednost>.pdf, <mapa>/kazalo.json, <mapa>/porocilo.json. Koda 1, če kateri PDF pade.
// Potrebuje Playwright s Chromiumom, pdftoppm (poppler-utils) in qpdf. V CI: .github/workflows/ucbenik-pdf.yml.
const { spawn } = require("node:child_process");
const crypto = require("node:crypto");
const fs = require("node:fs");
const os = require("node:os");
const net = require("node:net");
const path = require("node:path");
const { pathToFileURL } = require("node:url");

const ROOT = path.join(__dirname, "..", "..");
const esm = (f) => import(pathToFileURL(path.join(ROOT, f)).href);

const freePort = () =>
  new Promise((resolve, reject) => {
    const s = net.createServer();
    s.listen(0, () => {
      const { port } = s.address();
      s.close(() => resolve(port));
    });
    s.on("error", reject);
  });

async function startServer() {
  const port = await freePort();
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-pdf-"));
  const env = { ...process.env, PORT: String(port), EVKLID_MOCK: "1", EVKLID_NEWS: "0", EVKLID_DB: path.join(dir, "t.db"), EVKLID_PASSWORD: "", ANTHROPIC_API_KEY: "", RESEND_API_KEY: "", STRIPE_SECRET_KEY: "", EVKLID_TISK_PREDGREJ: "0", EVKLID_PDF: "0", EVKLID_BACKUPS: "0" };
  const log = [];
  const srv = spawn(process.execPath, ["--disable-warning=ExperimentalWarning", "server/index.js"], { cwd: ROOT, env, stdio: ["ignore", "pipe", "pipe"] });
  srv.stdout.on("data", (d) => log.push(String(d)));
  srv.stderr.on("data", (d) => log.push(String(d)));
  const base = `http://localhost:${port}`;
  for (let i = 0; i < 200; i++) {
    try {
      if ((await fetch(base + "/healthz")).ok) return { base, stop: () => (srv.kill(), fs.rmSync(dir, { recursive: true, force: true })) };
    } catch {}
    await new Promise((r) => setTimeout(r, 100));
  }
  srv.kill();
  throw new Error(`strežnik se ni zagnal:\n${log.join("")}`);
}

let pdfjsLib;
async function openPdf(buf) {
  pdfjsLib ||= await import("pdfjs-dist/legacy/build/pdf.mjs");
  return pdfjsLib.getDocument({ data: new Uint8Array(buf), useSystemFonts: false, disableFontFace: true, fontExtraProperties: true, verbosity: 0, standardFontDataUrl: path.join(ROOT, "node_modules/pdfjs-dist/standard_fonts/") }).promise;
}
const norm = (s) => String(s).normalize("NFKC").replace(/[­​]/g, "").replace(/\s+/g, " ").trim();
async function pageText(page) {
  const tc = await page.getTextContent();
  let s = "";
  for (const it of tc.items) s += it.str + (it.hasEOL ? "\n" : "");
  return s;
}
async function destPage(doc, dest) {
  const d = typeof dest === "string" ? await doc.getDestination(dest) : dest;
  if (!Array.isArray(d) || !d[0]) return null;
  try {
    return (await doc.getPageIndex(d[0])) + 1;
  } catch {
    return null;
  }
}
// Notranje povezave (kazalo) po vrsti: [{ page, to }] (stran, na kateri je povezava, in ciljna stran).
async function internalLinks(doc, maxPage) {
  const out = [];
  for (let i = 1; i <= Math.min(maxPage, doc.numPages); i++) {
    const page = await doc.getPage(i);
    const anns = (await page.getAnnotations()).filter((a) => a.subtype === "Link" && a.dest);
    anns.sort((a, b) => b.rect[3] - a.rect[3] || a.rect[0] - b.rect[0]);
    for (const a of anns) out.push({ page: i, to: await destPage(doc, a.dest) });
  }
  return out;
}

// Kar stran za tisk vsebuje (pričakovano stanje za pregled PDF-ja).
const READ_DOM = () => {
  const text = (el) => {
    const c = el.cloneNode(true);
    // Opis skice (»:::skica«) stran z izrisano sliko skrije (senčni koren brez <slot>), zato ga v PDF ni. Izpustimo ga
    // samo, če res ni izrisan in je namesto njega slika; sicer ostane pričakovano besedilo.
    const opisi = el.querySelectorAll(".skica-lekcije > .risba-opis");
    c.querySelectorAll(".skica-lekcije > .risba-opis").forEach((k, i) => {
      const koren = opisi[i].parentElement.shadowRoot;
      if (!opisi[i].getClientRects().length && koren && [...koren.querySelectorAll("svg")].some((x) => x.childElementCount && x.getBoundingClientRect().height > 0 && getComputedStyle(x).visibility === "visible")) k.remove();
    });
    // Opis risbe (<title> v SVG) bere bralnik zaslona, v PDF se ne izpiše.
    c.querySelectorAll(".katex, .katex-display, svg title").forEach((k) => k.replaceWith(" "));
    // Bloki in napisi risb so v PDF ločene besede; textContent bi jih brez presledka zlepil (»enačbeŠkatle«).
    c.querySelectorAll("p, li, div, h1, h2, h3, h4, h5, h6, tr, td, th, dt, dd, caption, figcaption, summary, blockquote, br, svg, svg text").forEach((b) => b.after(" "));
    return c.textContent.replace(/\s+/g, " ").trim();
  };
  // Neizrisan Markdown (tabela, krepko, ograja bloka) zunaj skic <pre> in formul.
  const plain = document.querySelector("main").cloneNode(true);
  plain.querySelectorAll("pre, code, .katex").forEach((x) => x.replaceWith(" "));
  const rawMd = (plain.textContent.match(/\|\s*:?-{3,}:?\s*\||\*\*\S[^*\n]{0,30}|^\s*:::.*|\$[^$\n]{1,40}\$/gm) || []).slice(0, 5);
  return {
    rawMd,
    title: document.title,
    errors: document.querySelectorAll(".katex-error").length,
    formulas: document.querySelectorAll(".katex").length,
    images: document.querySelectorAll("main img, main svg:not(.katex svg), main canvas, main iframe, main video").length,
    toc: [...document.querySelectorAll(".toc a")].map((a) => a.getAttribute("href").slice(1)),
    parts: [...document.querySelectorAll("section.part h1")].map((h) => h.textContent.trim()),
    lessons: [...document.querySelectorAll("article.lesson")].map((a) => ({
      id: a.id,
      title: a.querySelector("h2").textContent.replace(/\s+/g, " ").trim(),
      sections: [...a.querySelectorAll("h3")].map((h) => text(h)).filter(Boolean),
      text: text(a),
      formulas: a.querySelectorAll(".katex").length,
    })),
  };
};

// Obrobo napisov v skicah (paint-order: stroke) bi Chromium v PDF vdelal kot pisavo Type 3. Tik pred izdelavo jo zato
// zamenja podlaga iste barve pod napisom (sicer se napisi zlijejo s krivuljami in črtami mreže). Rahlo prosojna, da na
// ilustraciji ne zakrije slike. Tisk v brskalniku obdrži pravo obrobo.
const PODLAGE_NAPISOV = () => {
  for (const fig of document.querySelectorAll(".skica-lekcije")) {
    for (const t of fig.shadowRoot?.querySelectorAll("svg text") || []) {
      const s = getComputedStyle(t);
      if (!s.paintOrder.startsWith("stroke") || s.stroke === "none") continue;
      const barva = s.stroke;
      const rob = parseFloat(s.strokeWidth) / 2 || 0;
      t.style.stroke = "none";
      const b = t.getBBox();
      if (!b.width || s.visibility === "hidden") continue;
      const p = document.createElementNS(t.namespaceURI, "rect");
      // Okvir pisave je višji od znakov, zato navpično brez dodanega roba (da ne zakrije sosednjega napisa).
      const mere = { x: b.x - rob, y: b.y + 1, width: b.width + 2 * rob, height: Math.max(0, b.height - 2), rx: 3, class: "podlaga" };
      for (const [k, v] of Object.entries(mere)) p.setAttribute(k, v);
      if (t.hasAttribute("transform")) p.setAttribute("transform", t.getAttribute("transform"));
      p.style.cssText = `fill:${barva};fill-opacity:.85;stroke:none`;
      t.before(p);
    }
  }
};

// Surov zapis v besedilu PDF, ki se ne bi smel videti: LaTeX, ograje blokov, pokvarjen znak.
const RAW = /\\(?:frac|dfrac|sqrt|cdot|mathrm|text|left|right|begin|end|times|quad|,|;)|\$\$|\\\(|\\\[|@@MATH|^:::|�/m;

// Odrezani koščki formul na robu strani: tanek pas črnila tik nad spodnjim (ali tik pod zgornjim) robom vsebine,
// ki ga od ostale vsebine loči prazen pas. Strani pretvori v sive slike s pdftoppm (poppler-utils). Vrne opise napak;
// null, če pdftoppm ni nameščen.
function findSlivers(buf, { dpi = 100, marginMm = 18, sideMm = 16 } = {}) {
  const { spawnSync } = require("node:child_process");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-rezine-"));
  try {
    fs.writeFileSync(path.join(dir, "a.pdf"), buf);
    const r = spawnSync("pdftoppm", ["-r", String(dpi), "-gray", path.join(dir, "a.pdf"), path.join(dir, "p")], { stdio: "ignore" });
    if (r.error || r.status !== 0) return null;
    const mm = dpi / 25.4;
    const out = [];
    const files = fs.readdirSync(dir).filter((f) => f.endsWith(".pgm")).sort();
    files.forEach((f, i) => {
      const img = fs.readFileSync(path.join(dir, f));
      const head = img.subarray(0, 40).toString("latin1").match(/^P5\s+(\d+)\s+(\d+)\s+(\d+)\s/);
      if (!head) return;
      const [W, H] = [Number(head[1]), Number(head[2])];
      const off = head[0].length;
      const x0 = Math.round(sideMm * mm);
      const x1 = W - x0;
      const ink = (y) => {
        for (let x = x0; x < x1; x++) if (img[off + y * W + x] < 160) return true;
        return false;
      };
      const any = (a, b) => {
        for (let y = Math.max(0, a); y < Math.min(H, b); y++) if (ink(y)) return true;
        return false;
      };
      const band = Math.round(1.3 * mm);
      const gap = Math.round(1.5 * mm);
      const bot = Math.round(H - marginMm * mm);
      const top = Math.round(marginMm * mm);
      let y = bot - band;
      while (y < bot + 2 && !ink(y)) y++;
      if (y < bot + 2 && !any(y - gap, y)) out.push(`stran ${i + 1}: odrezan košček vsebine na dnu strani`);
      y = top + band;
      while (y > top - 2 && !ink(y)) y--;
      if (y > top - 2 && !any(y + 1, y + 1 + gap)) out.push(`stran ${i + 1}: odrezan košček vsebine na vrhu strani`);
    });
    return out;
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

// Manjša datoteka in hitrejše odpiranje: qpdf zloži predmete v stisnjene tokove (označen PDF z zaznamki je tako
// ~40 % manjši) in PDF linearizira (»fast web view«: bralnik pokaže prvo stran, preden se prenese vse).
// Vrne nov Buffer; null, če qpdf ni nameščen ali ne uspe.
function optimizePdf(buf) {
  const { spawnSync } = require("node:child_process");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-qpdf-"));
  try {
    const [a, b] = [path.join(dir, "a.pdf"), path.join(dir, "b.pdf")];
    fs.writeFileSync(a, buf);
    const r = spawnSync("qpdf", ["--object-streams=generate", "--linearize", a, b], { stdio: "ignore" });
    if (r.error || r.status !== 0 || !fs.existsSync(b)) return null;
    if (spawnSync("qpdf", ["--check", b], { stdio: "ignore" }).status !== 0) return null;
    return fs.readFileSync(b);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

// Cel predmet z več kot PDF_BOOK_MAX_LESSONS lekcijami: sestavi ga pypdf iz PDF-jev razredov (Chromium ga v enem
// kosu ne izriše). Zaznamki (vsak razred ena veja) in povezave kazal razredov ostanejo. Vrne Buffer ali vrže napako.
// Ob spremembi sestave ali pregleda povečaj PDF_MERGE_VERSION (server/vsebina/ucbenik-pdf.js).
// Podporni metapodatki AI (server/instruktor/ai-oznaka.js): Info in XMP (IPTC DigitalSourceType).
// meta = JSON { info, xmp }; brez meta ostane PDF brez oznake.
const OZNACI_PY = `
import json
from xml.sax.saxutils import escape
from pypdf.generic import NameObject, DecodedStreamObject
def oznaci(w, meta, title):
    if not meta:
        return
    m = json.loads(meta)
    w.add_metadata(m["info"])
    s = DecodedStreamObject()
    s.set_data(m["xmp"].replace("{title}", escape(title or "")).encode("utf-8"))
    s.update({NameObject("/Type"): NameObject("/Metadata"), NameObject("/Subtype"): NameObject("/XML")})
    w._root_object[NameObject("/Metadata")] = w._add_object(s)
`;
const MERGE_PY = `
import sys
from pypdf import PdfWriter
${OZNACI_PY}
out, title, meta, *ins = sys.argv[1:]
w = PdfWriter()
for f in ins:
    w.append(f)
if hasattr(w, "compress_identical_objects"):
    w.compress_identical_objects()
w.add_metadata({"/Title": title})
oznaci(w, meta, title)
with open(out, "wb") as fh:
    w.write(fh)
`;
const MARK_PY = `
import sys
from pypdf import PdfReader, PdfWriter
${OZNACI_PY}
src, out, meta = sys.argv[1:]
r = PdfReader(src)
w = PdfWriter(clone_from=r)
oznaci(w, meta, (r.metadata or {}).get("/Title", ""))
with open(out, "wb") as fh:
    w.write(fh)
`;
const aiMetaArg = (meta) => (meta ? JSON.stringify({ info: meta.info, xmp: meta.xmp }) : "");

// PDF iz Chromiuma dobi oznako AI (Info in XMP). Vrne nov Buffer; null, če pypdf ni nameščen ali ne uspe.
function markAiPdf(buf, meta) {
  const { spawnSync } = require("node:child_process");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-oznaka-"));
  try {
    const [a, b] = [path.join(dir, "a.pdf"), path.join(dir, "b.pdf")];
    fs.writeFileSync(a, buf);
    const r = spawnSync("python3", ["-I", "-c", MARK_PY, a, b, aiMetaArg(meta)], { encoding: "utf8", timeout: 300_000, maxBuffer: 16e6 });
    if (r.error || r.status !== 0 || !fs.existsSync(b)) return null;
    return fs.readFileSync(b);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

// Ali ima PDF oznako AI (pdf.js: Info in XMP).
async function hasAiMeta(buf) {
  const doc = await openPdf(buf);
  try {
    const { info, metadata } = await doc.getMetadata();
    const custom = info?.Custom instanceof Map ? Object.fromEntries(info.Custom) : info?.Custom || {};
    return custom.AIGenerated === "true" && /AI-generated/.test(info?.Keywords || "") && /trainedAlgorithmicMedia/.test(metadata?.getRaw?.() || "");
  } finally {
    await doc.loadingTask.destroy();
  }
}

function mergePdfs(bufs, title, meta = null) {
  const { spawnSync } = require("node:child_process");
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-zdruzi-"));
  try {
    const ins = bufs.map((b, i) => {
      const f = path.join(dir, `${i}.pdf`);
      fs.writeFileSync(f, b);
      return f;
    });
    const out = path.join(dir, "out.pdf");
    const r = spawnSync("python3", ["-I", "-c", MERGE_PY, out, title, aiMetaArg(meta), ...ins], { encoding: "utf8", timeout: 600_000, maxBuffer: 16e6 });
    if (r.error || r.status !== 0 || !fs.existsSync(out)) throw new Error(`pypdf ni uspel: ${(r.error?.message || r.stderr || "").trim().split("\n").pop()}`);
    return fs.readFileSync(out);
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

// PDF razreda za sestavljen predmet: iz te izdelave (mapa out) ali že objavljen (prenos iz izdaje, preverjen SHA-256).
async function partPdf(e, out, url) {
  const local = path.join(out, e.file);
  let buf = fs.existsSync(local) ? fs.readFileSync(local) : null;
  for (let poskus = 1; !buf; poskus++) {
    try {
      const r = await fetch(`${url}/${e.file}`, { redirect: "follow", signal: AbortSignal.timeout(120_000) });
      if (!r.ok) throw new Error(`${e.file}: HTTP ${r.status}`);
      buf = Buffer.from(await r.arrayBuffer());
    } catch (err) {
      if (poskus >= 3) throw err;
      await new Promise((ok) => setTimeout(ok, poskus * 5000));
    }
  }
  if (crypto.createHash("sha256").update(buf).digest("hex") !== e.sha256) throw new Error(`${e.file}: SHA-256 se ne ujema`);
  return buf;
}

// Pregled sestavljenega PDF-ja: velikost, qpdf --check (optimizePdf), število strani in zaznamek za vsak razred.
async function checkMerged(buf, parts, maxBytes) {
  const errors = [];
  if (buf.length > maxBytes) errors.push(`velikost ${(buf.length / 1e6).toFixed(1)} MB presega mejo ${(maxBytes / 1e6).toFixed(0)} MB`);
  const doc = await openPdf(buf);
  const pages = doc.numPages;
  const want = parts.reduce((n, e) => n + (e.pages || 0), 0);
  if (want && pages !== want) errors.push(`ima ${pages} strani, razredi skupaj ${want}`);
  const outline = (await doc.getOutline()) || [];
  if (outline.length !== parts.length) errors.push(`zaznamkov na vrhu ${outline.length}, razredov ${parts.length}`);
  outline.forEach((o, i) => parts[i]?.title && !norm(parts[i].title).startsWith(norm(o.title)) && errors.push(`zaznamek ${i + 1} »${o.title}« ni razred »${parts[i].title}«`));
  // Kazalo vsakega razreda (prve strani njegovega dela): vse povezave morajo voditi v isti razred.
  let start = 0;
  for (const e of parts) {
    let links = 0;
    for (let i = start + 1; i <= Math.min(start + 8, pages); i++) {
      const anns = (await (await doc.getPage(i)).getAnnotations()).filter((a) => a.subtype === "Link" && a.dest);
      for (const a of anns) {
        const to = await destPage(doc, a.dest);
        links++;
        if (!to || to <= start || to > start + (e.pages || pages)) errors.push(`povezava na strani ${i} vodi na ${to ?? "nič"} (razred ${e.title || e.file})`);
      }
    }
    if (!links) errors.push(`kazalo razreda ${e.title || e.file} nima povezav`);
    start += e.pages || 0;
  }
  await doc.loadingTask.destroy();
  errors.splice(12);
  return { errors, pages };
}

// Začetna stran vsake lekcije (iz zaznamkov PDF, ki nastanejo iz naslovov h2); null, če zaznamka ni.
async function lessonStarts(doc, dom) {
  const flat = [];
  const walk = (items) => {
    for (const it of items || []) {
      flat.push(it);
      walk(it.items);
    }
  };
  walk(await doc.getOutline());
  const starts = [];
  let from = 0;
  for (const l of dom.lessons) {
    const at = flat.findIndex((o, k) => k >= from && norm(o.title) === norm(l.title));
    if (at < 0) {
      starts.push(null);
      continue;
    }
    from = at + 1;
    starts.push(await destPage(doc, flat[at].dest));
  }
  return starts;
}

// Lekcije, ki se končajo s skoraj prazno stranjo (zadnja stran zapolnjena manj kot »pod«): [{ k, page, fill }].
// Zapolnjenost = kako nizko seže besedilo na strani (brez noge), kot delež višine vsebine.
async function sparseEndings(buf, dom, pod = 0.25) {
  const doc = await openPdf(buf);
  try {
    const starts = await lessonStarts(doc, dom);
    const out = [];
    for (let k = 0; k < starts.length; k++) {
      if (!starts[k]) continue;
      const next = starts.slice(k + 1).find(Boolean);
      const last = (next || doc.numPages + 1) - 1;
      if (last <= starts[k]) continue;
      const page = await doc.getPage(last);
      const [, , , H] = page.view;
      const margin = (18 / 25.4) * 72;
      let low = H;
      for (const it of (await page.getTextContent()).items) if (it.str.trim() && it.transform[5] > margin - 4) low = Math.min(low, it.transform[5]);
      const fill = (H - margin - low) / (H - 2 * margin);
      if (fill < pod) out.push({ k, page: last, fill: Math.round(fill * 100) / 100 });
    }
    return out;
  } finally {
    await doc.loadingTask.destroy();
  }
}

// Samodejni pregled PDF-ja. dom = READ_DOM pred izdelavo; tocPages = številke strani, vpisane v kazalo.
async function checkPdf(buf, dom, { domain, maxBytes, tocPages = null, fontNames = null, requiredFonts = null, strict = false }) {
  const errors = [];
  const info = { pages: 0, bytes: buf.length, lessons: 0, fonts: 0, formulas: dom.formulas };
  if (buf.length > maxBytes) errors.push(`velikost ${(buf.length / 1e6).toFixed(1)} MB presega mejo ${(maxBytes / 1e6).toFixed(0)} MB`);
  if (buf.subarray(0, 5).toString("latin1") !== "%PDF-") return { errors: ["ni PDF"], info };
  if (dom.errors) errors.push(`${dom.errors} formul z napako (katex-error)`);
  for (const x of dom.rawMd || []) errors.push(`neizrisan zapis v besedilu: »${x.trim().slice(0, 40)}«`);
  // Prelomi strani ne režejo formul. Brez pdftoppm: napaka v strogem načinu (CI), sicer se pregled preskoči.
  const cut = findSlivers(buf);
  if (cut == null) strict && errors.push("pregled prelomov strani ni mogoč: pdftoppm (poppler-utils) ni nameščen");
  else errors.push(...cut);
  let doc;
  try {
    doc = await openPdf(buf);
  } catch (e) {
    return { errors: [`pdf.js ga ne odpre: ${e.message}`], info };
  }
  const N = (info.pages = doc.numPages);
  const texts = [];
  const fonts = new Map();
  for (let i = 1; i <= N; i++) {
    const page = await doc.getPage(i);
    const t = await pageText(page);
    texts.push(t);
    const footer = new RegExp(`${domain.replace(".", "\\.")}[\\s\\S]*\\b${i}\\s*/\\s*${N}\\s*$`);
    if (!footer.test(t.trim())) errors.push(`stran ${i}: ni noge z virom in številko strani`);
    const bodyLen = norm(t).replace(new RegExp(`Vir: .*${i} / ${N}$`), "").length;
    if (bodyLen < 3) errors.push(`stran ${i}: prazna stran`);
    const m = t.match(RAW);
    if (m) errors.push(`stran ${i}: surov zapis formule ali pokvarjen znak »${m[0]}«`);
    // Pisave: vse vdelane (pdf.js jih naloži iz datoteke, brez nadomestne sistemske pisave).
    const ops = await page.getOperatorList();
    for (let k = 0; k < ops.fnArray.length; k++) {
      if (ops.fnArray[k] !== pdfjsLib.OPS.setFont) continue;
      const name = ops.argsArray[k][0];
      if (fonts.has(name)) continue;
      const f = page.commonObjs.has(name) ? page.commonObjs.get(name) : null;
      fonts.set(name, f);
      if (!f || f.missingFile) errors.push(`stran ${i}: pisava ${f?.name || name} ni vdelana`);
      else if (f.isType3Font || /Type3/i.test(f.type || "")) errors.push(`stran ${i}: pisava ${f.name} je vdelana kot Type 3`);
      else if (fontNames && !fontNames.test(String(f.name).replace(/^[A-Z]{6}\+/, ""))) errors.push(`stran ${i}: nepredvidena (sistemska) pisava ${f.name}`);
    }
    page.cleanup();
  }
  info.fonts = fonts.size;
  // Predvidene pisave so res uporabljene (če se pisava ne naloži, bi besedilo tiho dobilo nadomestno).
  const names = [...fonts.values()].map((f) => String(f?.name || ""));
  for (const need of requiredFonts || []) if (!names.some((n) => n.includes(need))) errors.push(`pisava ${need} ni uporabljena (se ni naložila?)`);
  const all = norm(texts.join("\n"));
  for (const ch of "čšž") if (dom.lessons.some((l) => l.text.includes(ch)) && !all.includes(ch)) errors.push(`v besedilu PDF ni znaka »${ch}« (pisava ali kodiranje)`);

  // Lekcije: zaznamki (iz naslovov h2) po vrsti, vsaka na svoji strani.
  const starts = await lessonStarts(doc, dom);
  starts.forEach((p, k) => p == null && errors.push(`lekcija »${dom.lessons[k].title}« nima zaznamka v PDF`));
  info.lessons = starts.filter(Boolean).length;
  if (info.lessons !== dom.lessons.length) errors.push(`lekcij v PDF ${info.lessons}, pričakovanih ${dom.lessons.length}`);
  for (let k = 1; k < starts.length; k++) if (starts[k] && starts[k - 1] && starts[k] <= starts[k - 1]) errors.push(`lekcija »${dom.lessons[k].title}« se ne začne na novi strani`);

  // Vsebina vsake lekcije: naslov, vsi razdelki in (skoraj) vse besede besedila so na njenih straneh.
  const words = (s) => new Set(norm(s).toLowerCase().match(/[\p{L}\p{N}]{4,}/gu) || []);
  dom.lessons.forEach((l, k) => {
    if (!starts[k]) return;
    const next = starts.slice(k + 1).find(Boolean);
    const end = next ? next : N + 1;
    const body = norm(texts.slice(starts[k] - 1, Math.max(end - 1, starts[k])).join("\n"));
    const squash = body.replace(/\s+/g, "");
    if (!squash.includes(norm(l.title).replace(/\s+/g, ""))) errors.push(`»${l.title}«: naslova ni na strani ${starts[k]}`);
    for (const s of l.sections) if (!squash.includes(norm(s).replace(/\s+/g, ""))) errors.push(`»${l.title}«: manjka razdelek »${s}«`);
    const have = words(body);
    const want = [...words(l.text)];
    const missing = want.filter((w) => !have.has(w) && !squash.toLowerCase().includes(w));
    if (missing.length > Math.max(2, want.length * 0.01)) errors.push(`»${l.title}«: v PDF manjka ${missing.length} od ${want.length} besed (npr. ${missing.slice(0, 5).join(", ")})`);
  });

  // Kazalo: vsaka povezava vodi na stran svoje lekcije in vpisana številka strani je prava.
  if (dom.toc.length) {
    const first = starts.find(Boolean) || N;
    const links = (await internalLinks(doc, first - 1)).filter((x) => x.to);
    const byId = new Map(dom.lessons.map((l, k) => [l.id, starts[k]]));
    if (links.length !== dom.toc.length) errors.push(`kazalo: ${links.length} delujočih povezav, pričakovanih ${dom.toc.length}`);
    else
      dom.toc.forEach((id, k) => {
        if (links[k].to !== byId.get(id)) errors.push(`kazalo: povezava ${k + 1} (${id}) vodi na stran ${links[k].to}, lekcija je na ${byId.get(id)}`);
        if (tocPages && tocPages[k] !== byId.get(id)) errors.push(`kazalo: pri ${id} piše stran ${tocPages[k]}, lekcija je na ${byId.get(id)}`);
      });
    if (!tocPages) errors.push("kazalo nima številk strani");
    else {
      const tocText = norm(texts.slice(0, first - 1).join(" "));
      for (const n of new Set(tocPages)) if (!new RegExp(`(^|\\D)${n}(\\D|$)`).test(tocText)) errors.push(`kazalo: številka strani ${n} ni izpisana`);
    }
    info.toc = dom.toc.length;
  }
  info.starts = starts;
  // Skoraj prazne zadnje strani lekcij (podatek za poročilo, ni napaka: prelom je odvisen od dolžine lekcije).
  info.redke = (await sparseEndings(buf, dom).catch(() => [])).map((x) => x.page);
  await doc.loadingTask.destroy();
  return { errors, info };
}

// Vsebina lista A4 z robovi 16 mm / 18 mm v slikovnih pikah CSS (96 na palec).
const PAGE_W = Math.round(((210 - 32) / 25.4) * 96);
const PAGE_H = Math.round(((297 - 36) / 25.4) * 96);

// Izdela en PDF: prvi prehod določi strani lekcij, drugi jih vpiše v kazalo (ponovi, če se strani premaknejo).
async function renderPdf(context, base, target, cfg) {
  const page = await context.newPage();
  try {
    const q = target.unit != null ? `?poglavje=${encodeURIComponent(target.unit)}` : "";
    const r = await page.goto(`${base}/ucbenik/${target.key}${q}`, { waitUntil: "load", timeout: 180_000 });
    if (!r || r.status() !== 200) throw new Error(`HTTP ${r?.status()}`);
    await page.evaluate(async ({ css, fonts }) => {
      for (const href of fonts) {
        const l = document.createElement("link");
        l.rel = "stylesheet";
        l.href = href;
        document.head.append(l);
        await new Promise((ok, no) => ((l.onload = ok), (l.onerror = () => no(new Error(`pisava ${href}`)))));
      }
      const s = document.createElement("style");
      s.textContent = css;
      document.head.append(s);
      document.getElementById("priprava")?.remove();
      // Ločilo tik za formulo v vrstici ostane ob njej (sicer se pika ali podpičje prelomi samo v novo vrstico).
      for (const k of document.querySelectorAll("main .katex")) {
        if (k.closest(".katex-display")) continue;
        const next = k.nextSibling;
        const m = next?.nodeType === 3 && next.data.match(/^[.,;:!?)\]«“”]+/);
        if (!m) continue;
        const wrap = document.createElement("span");
        wrap.style.whiteSpace = "nowrap";
        k.replaceWith(wrap);
        wrap.append(k, m[0]);
        next.data = next.data.slice(m[0].length);
      }
      // Vse različice pisav naložimo izrecno: tisk ne čaka na pisave, ki se naložijo šele ob prvi rabi.
      await Promise.all([...document.fonts].map((f) => f.load().catch(() => null)));
      await document.fonts.ready;
    }, { css: cfg.PDF_CSS, fonts: cfg.PDF_FONTS });
    await page.emulateMedia({ media: "print" });
    // Okno je široko kot vsebina lista A4 (178 mm), da izmerjene višine ustrezajo tisku.
    await page.evaluate((pageH) => {
      // Okvir ali vprašanje, višje od tretjine strani, se sme prelomiti (sicer pred njim ostane velika praznina).
      for (const el of document.querySelectorAll("main .think, main .formula, main table, main .checks > ol > li")) if (el.getBoundingClientRect().height > pageH / 3) el.classList.add("dolg");
      // Skica iz znakov, širša od strani: manjša pisava, da se ne odreže.
      for (const pre of document.querySelectorAll("main pre")) {
        for (let size = 9; pre.scrollWidth > pre.clientWidth + 1 && size >= 6; size -= 0.5) pre.style.fontSize = `${size}pt`;
      }
    }, PAGE_H);
    const dom = await page.evaluate(READ_DOM);
    await page.evaluate(PODLAGE_NAPISOV);
    let buf = await page.pdf(cfg.PDF_OPTIONS);
    // Lekcije, ki bi se končale z nekaj vrsticami na novi strani: bolj strnjeno preverjanje, nato znova.
    const sparse = await sparseEndings(buf, dom).catch(() => []);
    if (sparse.length) {
      await page.evaluate((ids) => ids.forEach((id) => document.getElementById(id)?.classList.add("tesno")), sparse.map((x) => dom.lessons[x.k].id));
      buf = await page.pdf(cfg.PDF_OPTIONS);
    }
    let tocPages = null;
    if (dom.toc.length) {
      for (let round = 0; round < 4; round++) {
        const doc = await openPdf(buf);
        // Kazalo je pred prvo lekcijo; povezave po vrsti ustrezajo vnosom kazala.
        const links = (await internalLinks(doc, Math.min(doc.numPages, 12))).filter((x) => x.to).slice(0, dom.toc.length);
        await doc.loadingTask.destroy();
        if (links.length !== dom.toc.length) throw new Error(`kazalo: ${links.length} povezav za ${dom.toc.length} lekcij`);
        const pages = links.map((x) => x.to);
        if (tocPages && pages.every((p, i) => p === tocPages[i])) break;
        if (round === 3) throw new Error("kazalo: številke strani se ne ustalijo");
        tocPages = pages;
        await page.evaluate((pages) => {
          document.querySelectorAll(".toc li").forEach((li, i) => {
            li.querySelectorAll(".toc-pike, .toc-stran").forEach((x) => x.remove());
            li.insertAdjacentHTML("beforeend", `<span class="toc-pike"></span><span class="toc-stran">${pages[i]}</span>`);
          });
        }, pages);
        buf = await page.pdf(cfg.PDF_OPTIONS);
      }
    }
    return { buf, dom, tocPages };
  } finally {
    await page.close();
  }
}

// Pisave PDF-ja (server/vsebina/ucbenik-pdf.js PDF_FONT_DIRS) brskalnik dobi iz node_modules, ne s strežnika aplikacije.
async function servePdfFonts(context, cfg) {
  await context.route("**/__pisave/**", (route) => {
    const m = new URL(route.request().url()).pathname.match(/^\/__pisave\/([a-z0-9-]+)\/((?:files\/)?[A-Za-z0-9._-]+\.(css|woff2|woff|ttf))$/);
    const dir = m && cfg.PDF_FONT_DIRS[m[1]];
    const file = dir ? path.join(ROOT, "node_modules", dir, m[2]) : null;
    if (!file || !fs.existsSync(file)) return route.fulfill({ status: 404, body: "" });
    route.fulfill({ status: 200, contentType: m[3] === "css" ? "text/css" : `font/${m[3]}`, body: fs.readFileSync(file) });
  });
}

async function main() {
  const args = process.argv.slice(2);
  const arg = (n) => (args.indexOf(n) >= 0 ? args[args.indexOf(n) + 1] : null);
  const cfg = await esm("server/vsebina/ucbenik-pdf.js");
  const { BRAND } = await esm("server/brand.js");
  const { PDF_AI_INFO, PDF_AI_XMP } = await esm("server/instruktor/ai-oznaka.js");
  const aiMeta = { info: PDF_AI_INFO, xmp: PDF_AI_XMP };
  const out = path.resolve(arg("--out") || "ucbenik-pdf");
  const only = arg("--samo")?.split(",").map((s) => s.trim()).filter(Boolean);
  const kinds = arg("--vrsta")?.split(",");
  let prev = {};
  try {
    if (arg("--prejsnje")) prev = JSON.parse(fs.readFileSync(arg("--prejsnje"), "utf8")).files || {};
  } catch {}
  const all = args.includes("--vse");
  const strict = args.includes("--strogo");
  // Imena datotek, ki so še objavljena: prejšnji vnos velja le, če njegova datoteka še obstaja.
  let existing = null;
  try {
    if (arg("--obstojece")) existing = new Set(fs.readFileSync(arg("--obstojece"), "utf8").split("\n").map((x) => x.trim()).filter(Boolean));
  } catch {}
  if (existing) for (const [id, e] of Object.entries(prev)) if (!existing.has(e.file)) delete prev[id];
  fs.mkdirSync(out, { recursive: true });
  // Sestavljeni predmeti (zdruzi) na koncu: potrebujejo že izdelane PDF-je razredov.
  const targets = cfg.pdfTargets().filter((t) => (!only || only.includes(t.id)) && (!kinds || kinds.includes(t.kind))).sort((a, b) => !!a.zdruzi - !!b.zdruzi);
  const releaseUrl = process.env.EVKLID_PDF_URL || `https://github.com/${BRAND.repo}/releases/download/${process.env.OZNAKA || cfg.PDF_TAG}`;
  if (only) for (const id of only) if (!targets.some((t) => t.id === id)) throw new Error(`neznan PDF: ${id}`);
  const { chromium } = require("playwright");
  const server = await startServer();
  const browser = await chromium.launch();
  const context = await browser.newContext({ viewport: { width: PAGE_W, height: PAGE_H } });
  await servePdfFonts(context, cfg);
  const files = {};
  const report = [];
  let failed = 0;
  try {
    for (const t of targets) {
      const hash = cfg.pdfHash(t.key, t.unit);
      const old = prev[t.id];
      if (old && old.hash === hash && !only && !all && (!existing || existing.has(old.file))) {
        files[t.id] = old;
        report.push({ id: t.id, stanje: "nespremenjen", ...old });
        continue;
      }
      const t0 = Date.now();
      let res;
      if (t.zdruzi) {
        try {
          const parts = t.zdruzi.map((k) => {
            const e = files[k] || (prev[k]?.hash === cfg.pdfHash(k) ? prev[k] : null);
            if (!e) throw new Error(`PDF razreda ${k} ni izdelan`);
            return e;
          });
          const title = cfg.pdfDownloadName(t.key).replace(/^[^-]+ - /, "").replace(/\.pdf$/, "");
          const merged = mergePdfs(await Promise.all(parts.map((e) => partPdf(e, out, releaseUrl))), title, aiMeta);
          const small = optimizePdf(merged);
          const buf = small || merged;
          const { errors, pages } = await checkMerged(buf, parts, cfg.PDF_BOOK_MAX_BYTES);
          if (!small && strict) errors.push("qpdf ni nameščen ali ni uspel (stiskanje in linearizacija)");
          if (strict && !(await hasAiMeta(buf).catch(() => false))) errors.push("PDF nima oznake AI (Info, XMP; pypdf)");
          const file = `${t.base}.${hash}.pdf`;
          res = { id: t.id, vrsta: t.kind, file, hash, bytes: buf.length, pages, lessons: t.lessons, zdruzi: t.zdruzi, ms: Date.now() - t0, errors };
          fs.writeFileSync(path.join(out, (errors.length ? "NAPAKA-" : "") + file), buf);
          if (!errors.length) files[t.id] = { file, hash, bytes: buf.length, sha256: crypto.createHash("sha256").update(buf).digest("hex"), pages, lessons: t.lessons, title };
        } catch (e) {
          res = { id: t.id, vrsta: t.kind, hash, ms: Date.now() - t0, errors: [`sestava ni uspela: ${e.message}`] };
        }
        res.stanje = res.errors.length ? "NAPAKA" : "izdelan";
        if (res.errors.length) failed++;
        report.push(res);
        console.log(`${res.stanje.padEnd(8)} ${t.id} (sestavljen iz ${t.zdruzi.join(", ")}) · ${res.pages ?? "?"} strani · ${res.bytes ? (res.bytes / 1e6).toFixed(2) : "?"} MB · ${(res.ms / 1000).toFixed(1)} s${res.errors.length ? `\n   - ${res.errors.join("\n   - ")}` : ""}`);
        continue;
      }
      try {
        // Če prelom strani odreže košček vrstice (redko: vrh črke ali formule iz prve vrstice naslednje strani),
        // poskusi znova z vsebino lekcij, zamaknjeno za nekaj pik, da prelomi padejo drugam.
        let made, small, buf, errors, info, zamik = 0;
        for (const px of [0, 3, 6, 9]) {
          zamik = px;
          made = await renderPdf(context, server.base, t, px ? { ...cfg, PDF_CSS: `${cfg.PDF_CSS}\n.lesson > .crumb { padding-top: ${px}px; }` } : cfg);
          small = optimizePdf(made.buf);
          buf = small || made.buf;
          ({ errors, info } = await checkPdf(buf, made.dom, { domain: BRAND.domain, maxBytes: cfg.PDF_MAX_BYTES, tocPages: made.tocPages, fontNames: cfg.PDF_FONT_NAMES, requiredFonts: cfg.PDF_FONT_REQUIRED, strict }));
          if (!errors.some((e) => e.includes("odrezan košček"))) break;
        }
        const { dom } = made;
        // Oznaka AI enkrat, po izbiri zamika (ne spremeni izrisa, pregled zgoraj velja); nato znova qpdf.
        const marked = markAiPdf(made.buf, aiMeta);
        if (marked) {
          small = optimizePdf(marked);
          buf = small || marked;
          if (buf.length > cfg.PDF_MAX_BYTES) errors.push(`PDF z oznako AI ima ${(buf.length / 1e6).toFixed(1)} MB (meja ${(cfg.PDF_MAX_BYTES / 1e6).toFixed(1)} MB)`);
        }
        if (!small && strict) errors.push("qpdf ni nameščen ali ni uspel (stiskanje in linearizacija)");
        if (strict && !(await hasAiMeta(buf).catch(() => false))) errors.push("PDF nima oznake AI (Info, XMP; pypdf)");
        if (dom.lessons.length !== t.lessons) errors.push(`stran za tisk ima ${dom.lessons.length} lekcij, razred jih ima ${t.lessons}`);
        const file = `${t.base}.${hash}.pdf`;
        res = { id: t.id, vrsta: t.kind, file, hash, bytes: buf.length, pages: info.pages, lessons: info.lessons, formulas: info.formulas, fonts: info.fonts, images: dom.images, redke: info.redke, zamik, ms: Date.now() - t0, errors };
        fs.writeFileSync(path.join(out, (errors.length ? "NAPAKA-" : "") + file), buf);
        if (!errors.length) files[t.id] = { file, hash, bytes: buf.length, sha256: crypto.createHash("sha256").update(buf).digest("hex"), pages: info.pages, lessons: info.lessons, title: dom.title };
      } catch (e) {
        res = { id: t.id, vrsta: t.kind, hash, ms: Date.now() - t0, errors: [`izdelava ni uspela: ${e.message}`] };
      }
      res.stanje = res.errors.length ? "NAPAKA" : "izdelan";
      if (res.errors.length) failed++;
      report.push(res);
      console.log(`${res.stanje.padEnd(8)} ${t.id} · ${res.pages ?? "?"} strani${res.redke?.length ? ` (skoraj prazne: ${res.redke.join(", ")})` : ""} · ${res.bytes ? (res.bytes / 1e6).toFixed(2) : "?"} MB · ${(res.ms / 1000).toFixed(1)} s${res.errors.length ? `\n   - ${res.errors.slice(0, 12).join("\n   - ")}` : ""}`);
    }
  } finally {
    await browser.close();
    server.stop();
  }
  // Kazalo vsebuje samo PDF-je, ki so prestali pregled; pri delni izdelavi (--samo, --vrsta) ohrani ostale prejšnje.
  if (only || kinds) for (const [id, e] of Object.entries(prev)) files[id] ||= e;
  fs.writeFileSync(path.join(out, cfg.PDF_MANIFEST), JSON.stringify({ v: 1, izdelano: new Date().toISOString(), predloga: cfg.pdfTemplateHash(), files }, null, 1));
  fs.writeFileSync(path.join(out, "porocilo.json"), JSON.stringify(report, null, 1));
  const made = report.filter((r) => r.stanje === "izdelan");
  console.log(`\nIzdelanih ${made.length}, nespremenjenih ${report.filter((r) => r.stanje === "nespremenjen").length}, z napako ${failed}; novih ${(made.reduce((s, r) => s + r.bytes, 0) / 1e6).toFixed(1)} MB.`);
  process.exitCode = failed ? 1 : 0;
}

module.exports = { PAGE_W, PAGE_H, mergePdfs, markAiPdf, hasAiMeta, checkMerged, sparseEndings, findSlivers, optimizePdf, checkPdf, renderPdf, startServer, servePdfFonts, READ_DOM, PODLAGE_NAPISOV };
if (require.main === module) main().catch((e) => (console.error(e), process.exit(1)));
