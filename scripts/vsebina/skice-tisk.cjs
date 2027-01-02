#!/usr/bin/env node
// Slike interaktivnih skic za tisk in PDF: vsako skico paketa odpre v brskalniku, počaka na začetno stanje in ga brez
// gumbov in drsnikov zapiše v public/skice-lekcij/<paket>/tisk.html (bere ga server/vsebina/skice.js).
//   node scripts/vsebina/skice-tisk.cjs nihanje [lipidi …]
// Zaženi po vsaki spremembi slike.html ali skica.js; test/vsebina/skice.test.js preveri, da nobena skica ne manjka.
const fs = require("node:fs");
const path = require("node:path");
const { chromium } = require("playwright");

const PUBLIC = path.join(__dirname, "../../public");
const VRSTE = { ".js": "text/javascript", ".css": "text/css", ".html": "text/html" };

async function zajemi(browser, paket) {
  const dir = path.join(PUBLIC, "skice-lekcij", paket);
  const imena = [...fs.readFileSync(path.join(dir, "slike.html"), "utf8").matchAll(/<template id="([a-z0-9-]+)">\s*<\w+ class="skica"/g)].map((m) => m[1]);
  const page = await browser.newPage({ viewport: { width: 472, height: 1000 }, reducedMotion: "reduce", locale: "sl-SI" });
  await page.route("**/*", (route) => {
    const { pathname } = new URL(route.request().url());
    if (pathname === "/") return route.fulfill({ contentType: "text/html", body: '<!doctype html><meta charset="utf-8"><body style="margin:16px"></body>' });
    const f = path.join(PUBLIC, path.normalize(pathname));
    return fs.existsSync(f) ? route.fulfill({ contentType: VRSTE[path.extname(f)] || "application/octet-stream", body: fs.readFileSync(f) }) : route.fulfill({ status: 404 });
  });
  page.on("console", (m) => m.type() !== "log" && console.warn(m.text()));
  await page.goto("http://skice.test/");
  let out = `<!-- Začetne slike skic za tisk. Naredi jih scripts/vsebina/skice-tisk.cjs; ne popravljaj ročno. -->\n`;
  for (const ime of imena) {
    const html = await page.evaluate(async (kljuc) => {
      document.body.innerHTML = `<div class="skica-lekcije" style="margin:0" data-skica="${kljuc}"></div>`;
      const { oziviSkice } = await import("/skice-lekcij/nalozi.js");
      await oziviSkice(document);
      await new Promise((r) => setTimeout(r, 400));
      const el = document.querySelector(".skica-lekcije").shadowRoot?.querySelector(".skica");
      if (!el) return "";
      el.querySelectorAll("button, input, label, .navod, .upr, .krmila, .drs, .stanje").forEach((x) => x.remove());
      // Tisk pokaže odgovor: opis slike, ki velja za tisk, zamenja opis začetnega stanja na zaslonu.
      el.querySelectorAll("[data-opis-tisk]").forEach((x) => (x.setAttribute("aria-label", x.dataset.opisTisk), x.removeAttribute("data-opis-tisk")));
      el.querySelectorAll("[tabindex], [role=slider]").forEach((x) => [...x.attributes].forEach((a) => /^(tabindex|role|aria-)/.test(a.name) && x.removeAttribute(a.name)));
      return el.outerHTML;
    }, `${paket}/${ime}`);
    if (!html) throw new Error(`${paket}/${ime}: skica se ni odprla`);
    out += `\n<template id="${ime}">\n${html.replace(/\s*\n\s*/g, "\n")}\n</template>\n`;
    console.log(`${paket}/${ime}: ${Math.round(html.length / 1024)} KB`);
  }
  await page.close();
  fs.writeFileSync(path.join(dir, "tisk.html"), out);
}

(async () => {
  const paketi = process.argv.slice(2);
  if (!paketi.length) throw new Error("Navedi paket, npr. nihanje (mapa v public/skice-lekcij/).");
  const browser = await chromium.launch();
  for (const p of paketi) await zajemi(browser, p);
  await browser.close();
})().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
