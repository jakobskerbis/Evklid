// Slike in interaktivne skice v lekcijah: blok »:::skica <paket>/<ime>« (server/vsebina/skice.js,
// public/skice-lekcij/). Vsaka uporabljena slika mora obstajati, imeti opis in (če se premika) sliko za tisk.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createRequire } from "node:module";
import { marked } from "marked";
import { SKICE_DIR, SKICA_RE, brezSkic, expandSketches, sketchErrors, sketchVersion } from "../../server/vsebina/skice.js";
import { DRAW_RE, drawingErrors, expandDrawings } from "../../server/vsebina/risbe.js";
import { enaBarva, kljucSkice, razcleniPaket } from "../../public/skice-lekcij/paket.js";
import { LESSONS_DIR, loadLesson, checkPlain, lessonExplanation, viewCheck } from "../../server/vsebina/textbook.js";
import { lessonHtml } from "../../server/vsebina/textbook-print.js";
import { getTopic } from "../../server/vsebina/curriculum.js";
import { speakMarkdown } from "../../server/vsebina/govor.js";

const OPIS = "Deska z utežjo niha gor in dol, amplituda pojema.";
const blok = (kljuc, opis = OPIS) => `:::skica ${kljuc}\nopis: ${opis}\n:::`;
const paketi = fs.readdirSync(SKICE_DIR, { withFileTypes: true }).filter((d) => d.isDirectory()).map((d) => d.name);
const beri = (p, f) => fs.readFileSync(path.join(SKICE_DIR, p, f), "utf8");

test("aplikacija dobi okvir z opisom, inštruktor in branje na glas samo opis", () => {
  const md = `Prej.\n\n${blok("nihanje/deska")}\n\nPotem.`;
  const html = expandDrawings(md, "html");
  assert.match(html, /<div class="skica-lekcije" data-skica="nihanje\/deska"><p class="risba-opis">Deska z utežjo/);
  assert.doesNotMatch(html, /<svg|:::/);
  assert.equal(expandDrawings(md, "plain"), `Prej.\n\n[Slika: ${OPIS}]\n\nPotem.`);
  assert.match(speakMarkdown(md), /Deska z utežjo niha/);
  assert.doesNotMatch(speakMarkdown(md), /:::|nihanje\/deska/);
  assert.equal([...md.matchAll(DRAW_RE)].length, 1);
});

test("tisk: slika je v strani brez skript, z barvami za papir in brez gumbov", () => {
  const html = expandDrawings(blok("nihanje/deska"), "print").trim();
  assert.doesNotMatch(html, /\n/, "prazna vrstica ali zamik bi v Markdownu prekinila blok HTML");
  assert.match(html, /<template shadowrootmode="open"><style>[^<]*--bg:#fff/);
  assert.match(html, /<svg[^>]*viewBox="0 0 \d+/);
  assert.doesNotMatch(html, /light-dark\(|<button|<input|<script/);
  assert.equal(marked.parse(html).trim(), html);
  // Neznana slika v tisku ne pusti prazne luknje: ostane opis.
  assert.match(expandDrawings(blok("nihanje/ni-je"), "print"), /risba-opis">Deska/);
});

test("skica v alineji ostane v alineji", () => {
  const md = `- Prva.\n\n  ${blok("nihanje/napaka-energija").replace(/\n/g, "\n  ")}\n\n- Druga.`;
  const html = marked.parse(expandSketches(md, "html"));
  assert.equal((html.match(/<ul>/g) || []).length, 1);
  assert.match(html, /<li><p>Prva\.<\/p>\s*<div class="skica-lekcije"/);
});

test("opis se zapiše varno, napačno ime ne pride v HTML", () => {
  const html = expandSketches(blok('../x" onload="y', "Opis z <b>oznako</b> in znakom & v besedilu."), "html");
  assert.doesNotMatch(html, /onload|<b>|data-skica/);
  assert.match(html, /&lt;b&gt;oznako&lt;\/b&gt; in znakom &amp;/);
  assert.equal(kljucSkice("../../x/y"), null);
});

test("preverjanje lekcije javi neznano sliko, manjkajoč opis in formulo v opisu", () => {
  assert.deepEqual(drawingErrors(blok("nihanje/deska")), []);
  const napaka = (md) => sketchErrors(md).join("\n");
  assert.match(napaka(blok("nihanje/ni-je")), /ni predloge »ni-je«/);
  assert.match(napaka(blok("ni-paketa/deska")), /paketa public\/skice-lekcij\/ni-paketa\/ ni/);
  assert.match(napaka(blok("deska")), /<paket>\/<ime>/);
  assert.match(napaka(blok("nihanje/deska", "Kratko.")), /manjka »opis:«/);
  assert.match(napaka(blok("nihanje/deska", "Deska niha s frekvenco $\\nu_0$ gor in dol.")), /brez formul/);
  assert.match(napaka(`:::skica nihanje/deska\nopis: ${OPIS}\nbarva: rdeča\n:::`), /neznana vrstica/);
});

test("vsak paket: sklici na skupne oblike obstajajo, vsaka skica ima svojo kodo in sliko za tisk", async () => {
  assert.ok(paketi.length);
  for (const p of paketi) {
    const { skupno, slike } = razcleniPaket(beri(p, "slike.html"));
    const tisk = razcleniPaket(beri(p, "tisk.html")).slike;
    const koda = beri(p, "skica.js");
    // Oblike, ki jih skica nariše sama (skica.js), so v isti senci kot predloga.
    const ids = (s) => new Set([...s.matchAll(/\sid="([^"]+)"/g)].map((m) => m[1]));
    const skupni = ids(skupno);
    for (const [ime, telo] of [...slike, ...tisk]) {
      const svoji = ids(telo);
      for (const [, id] of telo.matchAll(/(?:url\(#|href="#)([\w-]+)/g)) assert.ok(skupni.has(id) || svoji.has(id), `${p}/${ime}: ni oblike #${id}`);
      assert.doesNotMatch(telo, /<script|\son\w+=|https?:\/\/(?!www\.w3\.org)/i, `${p}/${ime}`);
      if (telo.includes('class="skica"')) {
        assert.ok(koda.includes(`SKICE.${ime} =`) || koda.includes(`SKICE["${ime}"] =`), `${p}/${ime}: v skica.js ni kode`);
        assert.ok(tisk.has(ime), `${p}/${ime}: zaženi scripts/vsebina/skice-tisk.cjs ${p}`);
      }
    }
    for (const [, id] of koda.matchAll(/(?:url\(#|href="#)([\w-]+)/g)) assert.ok(skupni.has(id) || ids(beri(p, "slike.html")).has(id), `${p}/skica.js: ni oblike #${id}`);
  }
});

test("vse slike paketov so uporabljene v lekcijah in vse uporabljene obstajajo", () => {
  const uporabljene = new Set();
  for (const d of fs.readdirSync(LESSONS_DIR, { withFileTypes: true })) {
    if (!d.isDirectory()) continue;
    for (const f of fs.readdirSync(path.join(LESSONS_DIR, d.name))) {
      if (!f.endsWith(".md")) continue;
      const md = fs.readFileSync(path.join(LESSONS_DIR, d.name, f), "utf8");
      if (!md.includes(":::skica")) continue;
      assert.deepEqual(sketchErrors(md), [], `${d.name}/${f}`);
      for (const m of md.matchAll(SKICA_RE)) uporabljene.add(m[2]);
      assert.equal(md.match(/:::[ \t]*skica/g).length, [...md.matchAll(SKICA_RE)].length, `${d.name}/${f}: nezaprt blok`);
    }
  }
  const vse = paketi.flatMap((p) => [...razcleniPaket(beri(p, "slike.html")).slike.keys()].map((i) => `${p}/${i}`));
  assert.deepEqual([...uporabljene].sort(), vse.sort());
});

test("skica v vprašanju »Preveri se«: aplikacija dobi okvir, inštruktor opis", () => {
  const lesson = loadLesson("KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi");
  const c = lesson.checks[0];
  assert.equal(c.options.length >= 3, true);
  assert.match(viewCheck(c).q, /data-skica="lipidi\/kviz-micela"/);
  assert.match(checkPlain(c), /\[Slika: Kapljica maščobe v vodi/);
});

test("stran za tisk ima vse slike lekcije", () => {
  const id = "FIZ-SS-3/duseno-in-vsiljeno-nihanje";
  const lesson = loadLesson(id);
  const bloki = [...lesson.sections, ...lesson.alternatives].flatMap((s) => [...s.md.matchAll(SKICA_RE)]).length;
  const html = lessonHtml(getTopic(id), lesson);
  assert.ok(bloki > 10);
  assert.equal((html.match(/shadowrootmode="open"/g) || []).length, bloki);
  assert.doesNotMatch(html, /:::/);
});

test("brskalnik brez light-dark() dobi eno barvo", () => {
  const css = "a{fill:light-dark(#fff,#111);stroke:light-dark(rgba(60,45,20,.24),rgba(0,0,0,.42))}";
  assert.equal(enaBarva(css), "a{fill:#fff;stroke:rgba(60,45,20,.24)}");
  assert.equal(enaBarva(css, true), "a{fill:#111;stroke:rgba(0,0,0,.42)}");
  for (const p of paketi) assert.doesNotMatch(enaBarva(beri(p, "slog.css") + beri(p, "slike.html") + beri(p, "tisk.html")), /light-dark\(/);
});

test("odtis PDF-ja se spremeni s slikami, lekcije brez skic ostanejo pri starem", () => {
  const lekcija = (md) => ({ sections: [{ md }], alternatives: [], checks: [] });
  assert.deepEqual(sketchVersion(lekcija("Brez slik.")), []);
  const [a] = sketchVersion(lekcija(blok("nihanje/deska")));
  const [b] = sketchVersion(lekcija(blok("lipidi/uvod")));
  assert.match(a, /^[0-9a-f]{64}$/);
  assert.notEqual(a, b);
});

test("kartica teme in povzetek za tisk ostaneta brez opisov skic", () => {
  assert.equal(brezSkic(`Prej.\n\n${blok("nihanje/deska")}\n\nPotem.`), "Prej.\n\nPotem.");
  for (const id of ["FIZ-SS-3/duseno-in-vsiljeno-nihanje", "KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi"]) {
    const besedilo = lessonExplanation(id);
    assert.ok(besedilo.length > 300);
    assert.doesNotMatch(besedilo, /skica-lekcije|risba-opis|:::/);
  }
});

test("brskalnik: vse slike in skice obeh lekcij oživijo; ob napaki v kodi skice ostane opis", async (t) => {
  let chromium;
  try {
    chromium = await createRequire(import.meta.url)("playwright").chromium.launch();
  } catch {
    return t.skip("brez brskalnika");
  }
  t.after(() => chromium.close());
  const page = await chromium.newPage({ viewport: { width: 360, height: 800 } });
  const vrste = { ".js": "text/javascript", ".css": "text/css", ".html": "text/html" };
  let pokvari = false;
  await page.route("**/*", (r) => {
    const pot = new URL(r.request().url()).pathname;
    if (pot === "/") return r.fulfill({ contentType: "text/html", body: "<!doctype html><meta charset=utf-8>" });
    const f = path.join(SKICE_DIR, "..", pot);
    if (!fs.existsSync(f)) return r.fulfill({ status: 404 });
    let body = fs.readFileSync(f, "utf8");
    if (pokvari && pot.endsWith("/nihanje/skica.js")) body += '\nSKICE.deska = () => { throw new Error("poskus"); };';
    return r.fulfill({ contentType: vrste[path.extname(f)], body });
  });
  const ozivi = async (kljuci) => {
    await page.goto("http://skice.test/");
    return page.evaluate(async (kljuci) => {
      document.body.innerHTML = kljuci.map((k) => `<div class="skica-lekcije" data-skica="${k}"><p>opis</p></div>`).join("");
      await (await import("/skice-lekcij/nalozi.js")).oziviSkice(document);
      return [...document.querySelectorAll(".skica-lekcije")].map((f) => ({ k: f.dataset.skica, ziva: f.dataset.ziva === "1", opis: f.firstChild.getBoundingClientRect().height > 0 }));
    }, kljuci);
  };
  const vsi = paketi.flatMap((p) => [...razcleniPaket(beri(p, "slike.html")).slike.keys()].map((i) => `${p}/${i}`));
  assert.ok(vsi.length > 40);
  assert.deepEqual((await ozivi(vsi)).filter((f) => !f.ziva || f.opis), []);
  pokvari = true;
  assert.deepEqual(await ozivi(["nihanje/deska", "nihanje/vedri"]), [
    { k: "nihanje/deska", ziva: false, opis: true },
    { k: "nihanje/vedri", ziva: true, opis: false },
  ]);
});
