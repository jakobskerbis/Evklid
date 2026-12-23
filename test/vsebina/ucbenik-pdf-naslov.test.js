// AUDIT-304 (7885704718): dolg naslov naloge v poglavju »Odvod« se je prelomil čez stran (vmes noga), zato PDF ni
// prestal pregleda in ni bil objavljen. Poglavje izdelamo in pregledamo kot v CI (scripts/vsebina/ucbenik-pdf.cjs).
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

test("AUDIT-304 (7885704718): PDF poglavja »Odvod« se izdela brez prelomljenih naslovov", { skip: chromium ? false : "Playwright/Chromium ni nameščen", timeout: 180_000 }, async () => {
  const { renderPdf, checkPdf, startServer, servePdfFonts } = require("../../scripts/vsebina/ucbenik-pdf.cjs");
  const cilj = cfg.pdfTargets().find((t) => t.id === "MAT-SS-4?Odvod");
  const server = await startServer();
  const browser = await chromium.launch();
  try {
    const context = await browser.newContext();
    await servePdfFonts(context, cfg);
    const { buf, dom } = await renderPdf(context, server.base, cilj, cfg);
    const { errors } = await checkPdf(buf, dom, { domain: "evklid.app", maxBytes: cfg.PDF_MAX_BYTES, fontNames: cfg.PDF_FONT_NAMES, requiredFonts: cfg.PDF_FONT_REQUIRED });
    assert.deepEqual(errors, []);
  } finally {
    await browser.close();
    server.stop();
  }
});
