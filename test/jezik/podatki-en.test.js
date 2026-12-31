// Angleško besedilo podatkov, ki niso moduli: slike in skice lekcij (public/skice-lekcij/*/slike.html, tisk.html) in podatki
// 3D (.json). Prevaja jih server/prevodi/html.js ob strežbi (?l=en) in v tisku; slovenska datoteka ostane, kot je.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { KOREN, podatkiZaBrskalnik, slovar } from "../../server/prevodi/moduli.js";
import { decimalnaPika, prevediHtml, prevediJson } from "../../server/prevodi/html.js";
import { manjkajo, napakaOdseka, paketi } from "../../scripts/prevodi/skice.mjs";
import { expandSketches } from "../../server/vsebina/skice.js";
import { naslovPodatkov } from "../../public/i18n-podatki.js";

const TRI_D = path.join(KOREN, "public/3d");
const beri = (pot) => fs.readFileSync(path.join(KOREN, "public", pot), "utf8");
const podatki3d = () => fs.readdirSync(TRI_D, { recursive: true }).filter((f) => /(^|\/)(viri|atlas-imena)\.json$|organi-3d\/[a-z]+\.json$/.test(f)).sort();

test("slike lekcij: vsak odsek ima angleško besedilo z istimi oznakami in števili", () => {
  assert.deepEqual(manjkajo(), []);
  const slabi = [];
  for (const p of paketi())
    for (const f of ["slike.html", "tisk.html"])
      for (const [sl, en] of Object.entries(slovar(path.join(KOREN, "public/skice-lekcij", p, f)))) if (napakaOdseka(sl, en)) slabi.push(`${p}/${f}: ${napakaOdseka(sl, en)}: ${en.slice(0, 80)}`);
  assert.deepEqual(slabi, []);
});

test("prevediHtml zamenja samo besedilo; brez slovarja ostane vse razen decimalne vejice", () => {
  const html = '<p class="a">Masa <i>m</i> je 1,5 kg.</p><svg aria-label="Klada"><path d="M1,2 3,4"></path></svg><style>a{top:1,5}</style>';
  assert.equal(prevediHtml(html, { "Masa <i>m</i> je 1,5 kg.": "The mass <i>m</i> is 1.5 kg.", Klada: "Block" }), '<p class="a">The mass <i>m</i> is 1.5 kg.</p><svg aria-label="Block"><path d="M1,2 3,4"></path></svg><style>a{top:1,5}</style>');
  assert.equal(prevediHtml(html, {}), html.replace("je 1,5", "je 1.5"));
  assert.equal(decimalnaPika('<path d="1,2"> 3,4'), '<path d="1,2"> 3.4');
});

test("prevediJson: opis brez prevoda je prazen, mere dobijo decimalno piko, ključi ostanejo", () => {
  const j = JSON.stringify({ sl: "srce", opis: "Mišica.", opisOs: "Črpalka.", vrednost: "≈ 1,5 l" });
  assert.deepEqual(JSON.parse(prevediJson(j, { "Mišica.": "A muscle." })), { sl: "srce", opis: "A muscle.", opisOs: "", vrednost: "≈ 1.5 l" });
});

test("podatki 3D: opisi, imena in viri imajo angleško besedilo z istimi števili", () => {
  const stevila = (s) => (s.replace(/(\d)[\s,](?=\d{3}\b)/g, "$1").replace(/(\d),(?=\d)/g, "$1.").match(/\d+(?:\.\d+)?/g) || []).join(" ");
  const slabi = [];
  for (const f of podatki3d()) {
    const s = slovar(path.join(TRI_D, f));
    const en = JSON.parse(podatkiZaBrskalnik(`3d/${f}`));
    (function pojdi(a, b, kje, raven) {
      if (typeof a === "string") {
        const k = kje.split(".").at(-1);
        if (/^(opis|opisOs|opisStudij|naslov|besedilo|ime|vrednost|za)$/.test(k) && /[čšžČŠŽ]/.test(b)) slabi.push(`${f} ${kje}: ${b.slice(0, 60)}`);
        if (/^opis/.test(k) && a && !b && raven <= 2) slabi.push(`${f} ${kje}: brez prevoda`);
        if (s[a] && stevila(a) !== stevila(b)) slabi.push(`${f} ${kje}: druga števila`);
      } else if (a && typeof a === "object") for (const k in a) pojdi(a[k], b[k], `${kje}.${k}`, a.raven ?? raven);
    })(JSON.parse(beri(`3d/${f}`)), en, "", 1);
  }
  assert.deepEqual(slabi.filter((x) => !/\._opis/.test(x)), []);
});

test("angleški modul prosi za angleške podatke, slovenski za izvirnik; tisk lekcije je v jeziku učenca", () => {
  assert.equal(naslovPodatkov("./viri.json", "https://x.si/3d/atlas.js?l=en"), "https://x.si/3d/viri.json?l=en");
  assert.equal(naslovPodatkov("./viri.json", "https://x.si/3d/atlas.js"), "https://x.si/3d/viri.json");
  const blok = ":::skica atp-razmerje/crpalka\nopis: Opis slike za preizkus.\n:::";
  const ime = /<template id="([^"]+)"/.exec(beri("skice-lekcij/atp-razmerje/slike.html"))[1];
  const tisk = (jezik) => expandSketches(blok.replace("crpalka", ime), "print", jezik);
  assert.match(tisk("sl"), /Napovej:/);
  assert.match(tisk("en"), /Predict:/);
  assert.doesNotMatch(tisk("en"), /Napovej|Skica se premika/);
});
