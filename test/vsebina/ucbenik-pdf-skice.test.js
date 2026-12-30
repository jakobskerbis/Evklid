// AUDIT-314 (7988807009): PDF-ji poglavij z novimi skicami niso prestali pregleda (opis skice, ki ga stran ne izriše, je
// štel kot manjkajoče besedilo; obroba napisov se je vdelala kot pisava Type 3) in niso bili objavljeni.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { createRequire } from "node:module";
import * as cfg from "../../server/vsebina/ucbenik-pdf.js";

const require = createRequire(import.meta.url);
let chromium = null;
try {
  chromium = require("playwright").chromium;
  if (!fs.existsSync(chromium.executablePath())) chromium = null;
} catch {}
const skip = chromium ? false : "Playwright/Chromium ni nameščen";
const { renderPdf, checkPdf, startServer, servePdfFonts, READ_DOM, PODLAGE_NAPISOV } = require("../../scripts/vsebina/ucbenik-pdf.cjs");
const nastavitve = { domain: "evklid.app", maxBytes: cfg.PDF_MAX_BYTES, fontNames: cfg.PDF_FONT_NAMES, requiredFonts: cfg.PDF_FONT_REQUIRED };

test("AUDIT-314 (7988807009): PDF poglavij s skicami »Nihanje in valovanje« in »Biološko pomembne spojine« prestaneta pregled", { skip, timeout: 300_000 }, async () => {
  const server = await startServer();
  const browser = await chromium.launch();
  try {
    const context = await browser.newContext();
    await servePdfFonts(context, cfg);
    for (const id of ["FIZ-SS-3?Nihanje in valovanje", "KEM-SS-3?Biološko pomembne spojine"]) {
      const cilj = cfg.pdfTargets().find((t) => t.id === id);
      const { buf, dom, tocPages } = await renderPdf(context, server.base, cilj, cfg);
      assert.deepEqual((await checkPdf(buf, dom, { ...nastavitve, tocPages })).errors, [], id);
    }
  } finally {
    await browser.close();
    server.stop();
  }
});

test("AUDIT-314: pregled izpusti le opis, namesto katerega je izrisana skica; manjkajoče vidno besedilo še vedno pade", { skip, timeout: 120_000 }, async () => {
  const browser = await chromium.launch();
  try {
    const page = await browser.newPage();
    const skica = (opis, senca) => `<div class="skica-lekcije">${senca == null ? "" : `<template shadowrootmode="open">${senca}</template>`}<p class="risba-opis">${opis}</p></div>`;
    await page.setContent(`<!doctype html><meta charset=utf-8><main><article class="lesson" id="a"><h2>Lekcija</h2><p>Vidno besedilo lekcije.</p>
      ${skica("skritiopis", '<svg class="il" width="100" height="40"><path d="M0 9H90"/></svg>')}
      ${skica("brezslike", null)}
      ${skica("praznasenca", "<style></style>")}
      ${skica("samopodnapis", '<figure class="slika"><figcaption>podnapis</figcaption></figure>')}
      ${skica("praznaslika", '<svg width="100" height="40"></svg>')}
      ${skica("nevidnaslika", '<svg width="100" height="40" style="visibility:hidden"><path d="M0 9H90"/></svg>')}
      ${skica("izrisanopis", '<svg width="100" height="40"><path d="M0 9H90"/></svg><slot></slot>')}
      </article></main>`);
    const dom = await page.evaluate(READ_DOM);
    const besedilo = dom.lessons[0].text;
    assert.doesNotMatch(besedilo, /skritiopis/);
    for (const w of ["Vidno besedilo", "brezslike", "praznasenca", "samopodnapis", "praznaslika", "nevidnaslika", "izrisanopis"]) assert.ok(besedilo.includes(w), w);

    const pdf = await page.pdf({ outline: true, tagged: true });
    const manjka = async (d) => (await checkPdf(pdf, d, { domain: "evklid.app", maxBytes: cfg.PDF_MAX_BYTES })).errors.filter((e) => /manjka \d+ od/.test(e));
    // Besedilo, ki ga stran ima, PDF pa ne (dodano po izdelavi), mora še vedno pasti.
    await page.evaluate(() => document.querySelector("article").insertAdjacentHTML("beforeend", "<p>Popolnoma drugačen odstavek zaradi preverjanja manjkajočega besedila.</p>"));
    assert.equal((await manjka(await page.evaluate(READ_DOM))).length, 1);
  } finally {
    await browser.close();
  }
});

test("AUDIT-314: pred izdelavo PDF obrobo napisa zamenja podlaga pod njim; PDF nima pisave Type 3", { skip, timeout: 60_000 }, async () => {
  const browser = await chromium.launch();
  try {
    const page = await browser.newPage();
    const slika = `<style>text{font:20px sans-serif}.ob{paint-order:stroke;stroke:#fff;stroke-width:4px}</style><svg width="300" height="80"><path d="M0 30H300" stroke="#000"/><text class="ob" x="10" y="36" transform="translate(5 0)">z obrobo</text><text x="200" y="36">brez</text></svg>`;
    await page.setContent(`<!doctype html><meta charset=utf-8><div class="skica-lekcije"><template shadowrootmode="open">${slika}</template></div>`);
    await page.evaluate(PODLAGE_NAPISOV);
    const stanje = await page.evaluate(() => {
      const k = document.querySelector(".skica-lekcije").shadowRoot;
      const [a, b] = k.querySelectorAll("text");
      const p = k.querySelectorAll("rect");
      const o = a.getBBox();
      return {
        podlag: p.length,
        predNapisom: p[0]?.nextElementSibling === a,
        obroba: getComputedStyle(a).stroke,
        barva: getComputedStyle(p[0]).fill,
        transform: p[0].getAttribute("transform"),
        pokrije: +p[0].getAttribute("x") <= o.x && +p[0].getAttribute("width") >= o.width,
        brez: b.getAttribute("style"),
      };
    });
    assert.deepEqual(stanje, { podlag: 1, predNapisom: true, obroba: "none", barva: "rgb(255, 255, 255)", transform: "translate(5 0)", pokrije: true, brez: null });
    const dom = { lessons: [], toc: [] };
    const { errors } = await checkPdf(await page.pdf(), dom, { domain: "evklid.app", maxBytes: cfg.PDF_MAX_BYTES });
    assert.deepEqual(errors.filter((e) => /Type 3/.test(e)), []);
  } finally {
    await browser.close();
  }
});
