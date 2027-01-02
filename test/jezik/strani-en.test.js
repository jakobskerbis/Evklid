// Angleške javne strani (server/jedro/strani-en.js): vsak odstavek preveden, slovenska stran nespremenjena, pravne z opombo.
import test from "node:test";
import assert from "node:assert/strict";
import express from "express";
import fs from "node:fs";
import path from "node:path";
import { kljuci, razlicice } from "../../scripts/prevodi/strani.mjs";
import { angleskaStran, prevediStran } from "../../server/jedro/strani-en.js";
import { mountShortLinks } from "../../server/jedro/ni-strani.js";
import { mountVidnost, sitemapXml } from "../../server/jedro/vidnost.js";

const koren = path.join(import.meta.dirname, "..", "..");
const slovar = JSON.parse(fs.readFileSync(path.join(koren, "server/prevodi/en/strani.json"), "utf8"));

test("vsak odstavek vseh različic strani ima prevod z istimi mesti (node scripts/prevodi/strani.mjs)", () => {
  const mesta = (s) => (s.match(/⟨\d+⟩|<\/?\d+\/?>/g) || []).sort().join(" ");
  for (const [k, pot] of kljuci()) {
    assert.ok(slovar[k], `${pot}: brez prevoda: ${k}`);
    assert.equal(mesta(slovar[k]), mesta(k), k);
    assert.ok(!/[čšž»«—]/i.test(slovar[k].replace(/Skerbiš|Šolska ulica/g, "")), slovar[k]);
  }
});

test("angleška stran: ista zgradba, angleške cene in jezik, pravne z opombo o veljavnem besedilu", () => {
  const oznake = (h) => (h.match(/<(?!\/?(?:p|script|a)\b)\/?[a-z][^>\s]*/gi) || []).sort().join("");
  for (const [pot, strani] of Object.entries(razlicice()))
    for (const sl of strani) {
      const en = angleskaStran(sl, pot);
      assert.match(en, /<html[^>]*lang="en"/, pot);
      assert.equal(oznake(en), oznake(sl), `${pot}: oznake`);
      assert.equal(/Slovenian text is the binding one/.test(en), /garancija|pogoji|zasebnost/.test(pot), pot);
      assert.ok(!/\d [€]/.test(en.replace(/<script[\s\S]*?<\/script>/g, "")), `${pot}: zapis zneska`);
      assert.ok(!/⟨|<\d/.test(en), pot);
      const vid = en.replace(/<(script|style|svg)[\s\S]*?<\/\1>/g, "").replace(/<[^>]*>/g, "\n");
      const ostanki = vid.split("\n").filter((v) => /[čšž]/i.test(v) && !/Skerbiš|Slovenščina|Šolska ulica/.test(v));
      assert.deepEqual(ostanki, [], pot);
    }
  assert.equal(prevediStran("<p>Neznano <b>besedilo</b> brez 5</p>", () => undefined), "<p>Neznano <b>besedilo</b> brez 5</p>");
});

test("strežnik: jezik po ?l= in Accept-Language, brez njiju slovensko", async () => {
  const app = express();
  mountShortLinks(app);
  mountVidnost(app);
  app.use(express.static(path.join(koren, "public")));
  const s = app.listen(0);
  try {
    const beri = async (pot, jezik) => (await fetch(`http://127.0.0.1:${s.address().port}${pot}`, { headers: jezik ? { "accept-language": jezik } : {} })).text();
    assert.match(await beri("/o-evklidu?l=en"), /What Evklid is/);
    assert.match(await beri("/o-evklidu", "en-GB,en;q=0.9"), /What Evklid is/);
    assert.match(await beri("/o-evklidu?l=sl", "en-GB"), /Kaj je Evklid/);
    assert.match(await beri("/zasebnost.html?l=en"), /Privacy notice/);
    assert.equal(await beri("/zasebnost.html", "sl"), fs.readFileSync(path.join(koren, "public/zasebnost.html"), "utf8"));
    const faq = /<script type="application\/ld\+json">(\{"@context":"https:\/\/schema.org","@type":"FAQPage".*?)<\/script>/.exec(await beri("/o-evklidu?l=en"))[1];
    assert.equal(JSON.parse(faq).mainEntity[0].name, "What is Evklid?");
  } finally {
    s.close();
  }
  assert.match(sitemapXml(), /o-evklidu\?l=en<\/loc>/);
});

test("AUDIT-441: povezave z angleških strani vodijo na angleške strani in angleški prenos", () => {
  const PREVEDENE = ["/o-evklidu", "/zakaj-evklid", "/starsi.html", "/sole", "/garancija.html", "/pogoji.html", "/zasebnost.html"];
  let n = 0, prenosov = 0, sidro = 0;
  for (const [pot, strani] of Object.entries(razlicice()))
    for (const sl of strani) {
      const cilji = (h) => [...h.matchAll(/<a\s[^>]*?href="([^"]*)"/g)].map((m) => m[1]);
      const en = cilji(angleskaStran(sl, pot)).filter((h) => h !== "?l=sl");
      const izvirni = cilji(sl);
      assert.equal(en.length, izvirni.length, pot);
      en.forEach((h, i) => {
        const [, stran, , frag = ""] = /^([^?#]*)(\?[^#]*)?(#.*)?$/.exec(izvirni[i]);
        if (stran === "/prenesi") assert.equal(h, `/prenesi?lang=en${frag}`, pot), prenosov++;
        else if (PREVEDENE.includes(stran)) assert.equal(h, `${stran}?l=en${frag}`, pot), n++, (sidro += !!frag);
        else assert.equal(h, izvirni[i], pot);
      });
    }
  assert.ok(n > 40 && prenosov > 4 && sidro > 3, `${n}, ${prenosov}, ${sidro}`);
});
