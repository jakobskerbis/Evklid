// Vidnost v iskalnikih in pri pomočnikih AI (server/jedro/vidnost.js, j 2026-11-10): glava vstopne strani, schema.org,
// robots.txt, sitemap.xml, llms.txt in statična stran /o-evklidu brez JavaScripta.
import { STRANI } from "../../server/jedro/strani-en.js";
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync, existsSync, readdirSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { BRAND } from "../../server/brand.js";
import SL from "../../public/i18n/sl.js";
import { startupFiles } from "../../server/jedro/startup-files.js";
import { LEVEL_PRICES, FAMILY_PRICES, TRIAL_DAYS } from "../../server/accounts/plans.js";
import { structuredData, uiLanguages, robotsTxt, sitemapXml, llmsTxt, aboutPage, whyPage, accuracy, wilson, eur, OBJAVI_MERITEV, PUBLIC_PAGES, DRAFT_PAGES, NOINDEX_PAGES, PRIVATE_PATHS, ORIGIN } from "../../server/jedro/vidnost.js";
import { presolve, claimNote } from "../../server/live-check.js";
import { latestMeasurement, measurementError, pctText, slDate, summarize, tableMd, updateDoc, finalNumbers, codeResult, DOC_START, DOC_END } from "../../scripts/meritve/meritev-natancnosti.js";

const index = readFileSync(new URL("../../public/index.html", import.meta.url), "utf8");
// Pristajalna stran brez JavaScripta: blok med oznakama scripts/pristajalna-noscript.js (ne <noscript> s slogom v glavi).
const landingNoscript = () => index.slice(index.indexOf("<!-- pristajalna-noscript: začetek"), index.indexOf("<!-- pristajalna-noscript: konec"));
const meta = (html, attr, name) => html.match(new RegExp(`<meta ${attr}="${name}" content="([^"]*)"`))?.[1];
const textOf = (html) => html.replace(/<style[\s\S]*?<\/style>|<script[\s\S]*?<\/script>|<[^>]+>/g, " ").replace(/\s+/g, " ");
// Širina in višina slike JPEG iz glave SOF (brez knjižnic).
const jpegSize = (b) => {
  for (let i = 2; i < b.length; ) {
    const m = b[i + 1], len = b.readUInt16BE(i + 2);
    if (m >= 0xc0 && m <= 0xcf && m !== 0xc4 && m !== 0xc8 && m !== 0xcc) return [b.readUInt16BE(i + 7), b.readUInt16BE(i + 5)];
    i += 2 + len;
  }
  return null;
};
const ldBlocks = (html) => [...html.matchAll(/<script type="application\/ld\+json">([\s\S]*?)<\/script>/g)].map((m) => JSON.parse(m[1]));

async function withApp(fn) {
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: false, scheduler: false, log: { error() {} } });
  const server = app.listen(0);
  try {
    await fn(`http://127.0.0.1:${server.address().port}`);
  } finally {
    server.close();
    store.db.close();
  }
}

test("vstopna stran: naslov, opis, canonical, Open Graph in Twitter", () => {
  const title = index.match(/<title>([^<]*)<\/title>/)[1];
  assert.ok(title.startsWith(`${BRAND.name} – slovenski AI inštruktor`) && title.endsWith(`| ${BRAND.domain}`), title);
  assert.ok(title.length <= 65, `naslov ima ${title.length} znakov`);
  const desc = meta(index, "name", "description");
  assert.ok(desc.includes(BRAND.domain) && /slovenski AI inštruktor/.test(desc) && /matematiko, fiziko, kemijo in biologijo/.test(desc));
  assert.ok(desc.length <= 220, `opis ima ${desc.length} znakov`);
  assert.ok(index.includes(`<link rel="canonical" href="${ORIGIN}/">`));
  assert.equal(meta(index, "property", "og:url"), `${ORIGIN}/`);
  assert.equal(meta(index, "property", "og:site_name"), BRAND.name);
  assert.equal(meta(index, "property", "og:locale"), "sl_SI");
  assert.ok(meta(index, "property", "og:title") && meta(index, "property", "og:description") && meta(index, "property", "og:image"));
  assert.equal(meta(index, "name", "twitter:card"), "summary_large_image");
  // Opis za iskalnike in predogled povezave: naslov in uvod pristajalne strani (#750, land.title in land.lead v sl.js).
  // Matura v naslovu, opisu in predogledu (pregled javnih strani 21. 11. 2026, P1).
  assert.ok(desc.startsWith(SL["land.title"]) && desc.includes("Za gimnazijo in maturo, vse šolsko leto."), desc);
  assert.match(title, /maturo/);
  assert.match(meta(index, "property", "og:title"), /maturo/);
  for (const k of ["og:description", "twitter:description"]) {
    const d = meta(index, k.startsWith("og") ? "property" : "name", k);
    assert.equal(d, `${SL["land.title"]} ${SL["land.lead"]}`, k);
    assert.ok(d.length <= 220, `${k} ima ${d.length} znakov`);
  }
  assert.equal(meta(index, "name", "twitter:title"), meta(index, "property", "og:title"));
  // Slika za predogled 1200 × 630 (scripts/slike/og-slika.cjs) obstaja in je res te velikosti; ni del prvega odprtja (test/jedro/hitrost-proracun.test.js).
  const og = meta(index, "property", "og:image");
  const ogFile = new URL(`../../public${og.slice(ORIGIN.length)}`, import.meta.url);
  assert.ok(og.startsWith(`${ORIGIN}/`) && existsSync(ogFile), og);
  assert.deepEqual(jpegSize(readFileSync(ogFile)), [1200, 630], og);
  assert.equal(meta(index, "name", "twitter:image"), og);
  assert.equal(meta(index, "property", "og:image:width"), "1200");
  assert.equal(meta(index, "property", "og:image:height"), "630");
  assert.ok(meta(index, "property", "og:image:alt").startsWith(`${BRAND.name} · ${BRAND.domain}`));
  // Brez imen drugih aplikacij v opisih in predogledu (j 2026-11-17).
  for (const k of ["description", "og:description", "twitter:description", "og:image:alt", "og:title", "twitter:title"]) {
    const v = meta(index, k.startsWith("og") ? "property" : "name", k);
    assert.ok(!/Euclid|Photomath|Khan|ChatGPT|Gemini|Brainly|Socratic/i.test(v), `${k}: ${v}`);
  }
  assert.ok(!/hreflang/.test(index), "aplikacija nima jezikovnih naslovov URL, zato brez hreflang");
  // Brez JavaScripta (pomočniki AI strani ne izrišejo) je pristajalna stran s povezavo na /o-evklidu (scripts/pristajalna-noscript.js).
  const noscript = landingNoscript();
  assert.ok(noscript.includes('href="/o-evklidu"') && noscript.includes(BRAND.domain));
  // Povezave v <noscript> (npr. /starsi.html) server/jedro/startup-files.js ne šteje k prvemu odprtju.
  const first = startupFiles(fileURLToPath(new URL("../../public/", import.meta.url)).replace(/\/$/, ""), "index.html");
  for (const [, href] of noscript.matchAll(/href="(\/[^"]+)"/g)) assert.ok(!first.includes(href), href);
});

test("schema.org v vstopni strani se ujema s cenikom in jeziki vmesnika", () => {
  const blocks = ldBlocks(index);
  assert.equal(blocks.length, 1);
  assert.deepEqual(blocks[0], JSON.parse(JSON.stringify(structuredData())), "public/index.html: posodobi zapis iz structuredData()");
  const graph = blocks[0]["@graph"];
  const org = graph.find((n) => n["@type"] === "Organization");
  assert.equal(org.name, BRAND.name);
  assert.equal(org.url, `${ORIGIN}/`);
  assert.ok(existsSync(new URL(`../../public${new URL(org.logo).pathname}`, import.meta.url)), "logotip obstaja");
  const app = graph.find((n) => [].concat(n["@type"]).includes("SoftwareApplication"));
  assert.equal(app.applicationCategory, "EducationalApplication");
  assert.equal(app.operatingSystem, "Web, Android");
  assert.equal(app.inLanguage[0], "sl");
  assert.equal(app.inLanguage.length, 33);
  assert.deepEqual(app.inLanguage, uiLanguages());
  const prices = app.offers.map((o) => o.price);
  assert.deepEqual(prices, ["0.00", "9.99", "13.99", "19.99"]);
  assert.equal(prices[1], (LEVEL_PRICES.OS.month / 100).toFixed(2));
  assert.ok(app.offers.every((o) => o.priceCurrency === "EUR"));
  const all = JSON.stringify(blocks[0]);
  assert.ok(!/aggregateRating|ratingValue|reviewCount|userInteractionCount/.test(all), "brez ocen in števila uporabnikov");
});

test("robots.txt, sitemap.xml in llms.txt: vsebina", () => {
  const robots = robotsTxt();
  assert.match(robots, /^User-agent: \*\nAllow: \/\n/);
  for (const p of PRIVATE_PATHS) assert.ok(robots.includes(`Disallow: ${p}\n`), p);
  assert.ok(robots.includes("Disallow: /api/\n"));
  assert.ok(robots.includes(`Sitemap: ${ORIGIN}/sitemap.xml`));
  for (const p of PUBLIC_PAGES) assert.ok(!PRIVATE_PATHS.some((d) => p.startsWith(d)), `${p} ni prepovedana`);

  const xml = sitemapXml();
  assert.ok(xml.startsWith('<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">'));
  assert.ok(xml.trimEnd().endsWith("</urlset>"));
  const locs = [...xml.matchAll(/<url><loc>([^<]+)<\/loc>/g)].map((m) => m[1]);
  // Strani z angleško različico (?l=en, server/jedro/strani-en.js) so v zemljevidu v obeh jezikih.
  assert.deepEqual(locs.filter((l) => !l.endsWith("?l=en")), PUBLIC_PAGES.map((p) => ORIGIN + p));
  assert.equal(locs.filter((l) => l.endsWith("?l=en")).length, PUBLIC_PAGES.filter((p) => STRANI.includes(p)).length);
  assert.equal(xml.match(/<url>/g).length, xml.match(/<\/url>/g).length);
  assert.ok(!/[&<>]/.test(locs.join("")), "naslovi brez znakov, ki bi pokvarili XML");
  assert.ok(locs.includes(`${ORIGIN}/o-evklidu`) && !locs.some((l) => /\/api\/|placaj/.test(l)));

  const llms = llmsTxt();
  assert.ok(llms.startsWith(`# ${BRAND.name} (${BRAND.domain})\n`));
  assert.match(llms, /je slovenska aplikacija/);
  assert.match(llms, /Ni povezana s projekti z imenom »Euclid«/);
  assert.match(llms, /is not related to projects named "Euclid"/);
  assert.ok(llms.includes(`družina s študentom (2–4 profili) ${eur(FAMILY_PRICES.druzina_student.month)} (${eur(FAMILY_PRICES.druzina_student.year)})`), "Družina s študentom v llms.txt");
  assert.ok(llms.includes(eur(LEVEL_PRICES.OS.month)) && llms.includes("9.99 EUR") && llms.includes(`${TRIAL_DAYS} dni brezplačno`));
  // Ime ponudnika modela (j, 10. 11. 2026): slovensko in angleško.
  assert.ok(llms.includes("pripravijo modeli Claude podjetja Anthropic") && llms.includes("Anthropic's Claude models"));
});

test("stran /o-evklidu: brez JavaScripta, cene iz cenika, pogosta vprašanja", () => {
  const html = aboutPage();
  assert.ok(!/\{\{[\w:-]+\}\}/.test(html), "vse spremenljivke so zamenjane");
  const scripts = [...html.matchAll(/<script\b([^>]*)>/g)].map((m) => m[1]);
  assert.ok(scripts.length === 1 && /application\/ld\+json/.test(scripts[0]), "edini <script> je podatkovni (schema.org)");
  assert.ok(!/\son\w+="/.test(html), "brez vrinjenih dogodkov");
  assert.ok(html.includes('<html lang="sl">') && html.includes(`<link rel="canonical" href="${ORIGIN}/o-evklidu">`));
  for (const c of [LEVEL_PRICES.OS, LEVEL_PRICES.SS, LEVEL_PRICES.FAKS, FAMILY_PRICES.druzina, FAMILY_PRICES.druzina_student]) {
    assert.ok(html.includes(`<td>${eur(c.month)}</td><td>${eur(c.year)}</td>`), `cena ${c.month}`);
  }
  assert.ok(html.includes("9,99 €") && html.includes("99 €"));
  assert.ok(html.includes("33 jezikih") && !html.includes("33 jezikov") && html.includes(`${TRIAL_DAYS} dni brezplačno`));
  assert.match(html, /Ni povezan s projekti z imenom »Euclid«/);
  assert.ok(html.includes("Odgovore inštruktorja pripravijo modeli Claude podjetja Anthropic; izračune in rezultate preveri Evklidov program."));
  assert.ok(html.includes("vidijo samo njegov starš in, če je otrok v razredu, učitelj razreda") && !html.includes("Ime je dobil"));
  const faq = ldBlocks(html)[0];
  assert.equal(faq["@type"], "FAQPage");
  const n = (html.match(/<details/g) || []).length;
  assert.ok(n >= 6 && n <= 10, `${n} vprašanj`);
  assert.equal(faq.mainEntity.length, n);
  for (const q of faq.mainEntity) assert.ok(q.name.endsWith("?") && q.acceptedAnswer.text.length > 20 && !/[<>{&]/.test(q.name + q.acceptedAnswer.text));
  // Videz samodejno po napravi, brez JavaScripta in brez razreda na <html>: temne barve so prepis :root.dark iz style.css.
  assert.ok(html.includes('<meta name="color-scheme" content="light dark">'));
  const decls = (block) => block.split("\n").map((l) => l.trim()).filter((l) => l && !l.startsWith("/*"));
  const appDark = readFileSync(new URL("../../public/style.css", import.meta.url), "utf8").match(/:root\.dark \{\n([\s\S]*?)\n\}/)[1];
  const pageDark = html.match(/@media \(prefers-color-scheme: dark\) \{\s*:root \{\n([\s\S]*?)\n\s*\}/)[1];
  assert.deepEqual(decls(pageDark), decls(appDark), "temne barve strani = :root.dark v public/style.css");
  // Vikanje (docs/besedila.md): na strani za obiskovalce ni tikanja.
  const text = html.replace(/<style[\s\S]*?<\/style>|<script[\s\S]*?<\/script>|<[^>]+>/g, " ");
  assert.ok(!/\b(tvoj\w*|tebe|moraš|lahko\s+(fotografiraš|izbereš)|vprašaš)\b/i.test(text), "brez tikanja");
  // Notranje povezave kažejo na javne strani (in na javna kazala učbenika, AUDIT-193 in AUDIT-234; da se odprejo brez prijave, preverita testa AUDIT-193 in AUDIT-234).
  for (const [, href] of html.matchAll(/<a [^>]*href="(\/[^"#]*)"/g)) assert.ok(PUBLIC_PAGES.includes(href.split("?")[0]) || DRAFT_PAGES.includes(href.split("?")[0]) || NOINDEX_PAGES.includes(href.split("?")[0]) || /^\/ucbenik\/[A-Z]+-SS(-\d)?$/.test(href), href);
});

test("stran /zakaj-evklid (predloga z meritvijo, podano izrecno): številke iz docs/meritve, cene iz cenika, brez imen in cen tekmecev", () => {
  // Javna stran meritve zdaj ne kaže (OBJAVI_MERITEV, glej naslednji test); tu preverimo, da predloga razdelka ostane pravilna.
  const html = whyPage(latestMeasurement());
  assert.ok(!/\{\{[\w:-]+\}\}|<!--\/?ce:/.test(html), "vse spremenljivke in pogojni deli so obdelani");
  const scripts = [...html.matchAll(/<script\b([^>]*)>/g)].map((m) => m[1]);
  assert.ok(scripts.length === 1 && /application\/ld\+json/.test(scripts[0]), "edini <script> je podatkovni (schema.org)");
  assert.ok(!/\son\w+="/.test(html), "brez vrinjenih dogodkov");
  assert.ok(html.includes('<html lang="sl">') && html.includes(`<link rel="canonical" href="${ORIGIN}/zakaj-evklid">`) && html.includes("<h1>Zakaj Evklid</h1>"));
  const text = textOf(html);

  // Izmerjena natančnost: stran pokaže zadnjo meritev iz docs/meritve/ in nobenega drugega odstotka.
  const m = latestMeasurement();
  assert.ok(m && m.datoteka.startsWith("docs/meritve/natancnost-"), "meritev obstaja");
  for (const r of m.vrstice) {
    assert.ok(Number.isFinite(r.napake) ? r.napake <= r.primeri : Number.isFinite(r.napake_pct), r.kljuc);
    const cell = Number.isFinite(r.napake) ? `<td>${pctText(r)} % <small>${r.napake} od ${r.primeri}</small> <small class="why-ci">95-% interval ${wilson(r.napake, r.primeri).join("–")}\u00a0%</small></td>` : `<td>${pctText(r)} %</td>`;
    // Celica je vezana na ime svoje vrstice (ne samo »nekje na strani«).
    const head = `<tr><th scope="row">${r.ime}${r.opomba ? `<small>${r.opomba}</small>` : ""}</th>`;
    assert.ok(html.includes(`${head}${cell}<td>${r.primeri}</td></tr>`), `vrstica ${r.kljuc}`);
  }
  const allowed = m.vrstice.map(pctText);
  // Intervali zaupanja (točka 16) so izračunani iz »X od N«, ne iz meritve: iz preverjanja odstotkov jih izpustimo.
  const pcts = [...text.replace(/95-% interval [\d,]+–[\d,]+ %/g, "").matchAll(/(\d+(?:,\d+)?) %/g)].map((x) => x[1]);
  assert.ok(pcts.length >= 2 * m.vrstice.length && pcts.every((p) => allowed.includes(p)), pcts.join(" "));
  // Števila »X od N« samo, če so res zapisana v meritvi (pregled #555).
  const counts = [...text.matchAll(/(\d+) od (\d+)/g)].map((x) => `${x[1]}/${x[2]}`);
  assert.deepEqual(counts.sort(), m.vrstice.filter((r) => Number.isFinite(r.napake)).map((r) => `${r.napake}/${r.primeri}`).sort());
  assert.ok(text.includes(`${slDate(m.datum)} smo`) && text.includes(`${m.primeri} rešenih primerov`));
  for (const s of ["Vzorec je majhen", "Ocenjeval jih ni človek", "Natančnosti drugih orodij nismo merili", "Manjših nenatančnosti, ki učenca ne zavedejo (na primer zaokroževanje ali nenatančen zapis), nismo šteli kot napako", "samo vodi z vprašanji in rezultata ne pove, šteje kot odgovor brez napake"]) assert.ok(text.includes(s), s);
  // Tabela v docs/stroski-ai.md je zapis iste meritve.
  const doc = readFileSync(new URL("../../docs/stroski-ai.md", import.meta.url), "utf8");
  assert.equal(updateDoc(doc, m), doc, "docs/stroski-ai.md: node scripts/meritve/primerjava-modelov.js --iz-json <zadnja meritev>");

  // Primer na strani je resničen: reševalnik reši enačbo in učenčev napačni rezultat označi kot napačen.
  // Od 16. 11. 2026 kot oblački pogovora (učenec predlaga x = 6, inštruktor vpraša, učenec popravi na x = 5).
  assert.ok(text.includes("Reši enačbo 3x + 5 = 20. Mislim, da je x = 6.") && text.includes("Program enačbo reši sam: x = 5."));
  assert.ok(text.includes("koliko je 3 · 6 + 5?") && text.includes("3 · 6 + 5 = 23") && text.includes("3x = 15, zato x = 5") && text.includes("3 · 5 + 5 = 20"));
  const pre = presolve("Reši enačbo 3x + 5 = 20.", { first: true });
  assert.equal(pre.problems[0].answer, "x = 5");
  assert.match(claimNote("x = 6", pre), /WRONG/);
  assert.match(claimNote("x = 5", pre), /CORRECT/);
  // Trditev o preverjanju je omejena na to, kar program res preveri (pregled #555).
  assert.ok(text.includes("Račune v enačbah, odvodih in daljših izračunih preveri program") && !/Račune preveri program|račune in rezultate/i.test(text));
  assert.ok(text.includes("Pri nekaterih nalogah (na primer tekmovanja, fakulteta) v plačljivih paketih odgovor pregleda še zmogljivejši model. Teh pregledov je na dan omejeno število.") && !text.includes("do dnevne meje"));

  // Kaj dobite: cene, preizkus, brezplačni paket in jeziki iz kode.
  for (const c of [LEVEL_PRICES.OS, LEVEL_PRICES.SS, LEVEL_PRICES.FAKS, FAMILY_PRICES.druzina, FAMILY_PRICES.druzina_student]) {
    assert.ok(html.includes(`<td>${eur(c.month)} na mesec ali ${eur(c.year)} na leto</td>`), `cena ${c.month}`);
  }
  assert.ok(html.includes(`<td>${TRIAL_DAYS} dni, brez kartice</td>`) && html.includes("<td>10 vprašanj inštruktorju na dan</td>") && html.includes("vmesnik v 33 jezikih"));
  const known = [LEVEL_PRICES.OS, LEVEL_PRICES.SS, LEVEL_PRICES.FAKS, FAMILY_PRICES.druzina, FAMILY_PRICES.druzina_student].flatMap((c) => [eur(c.month), eur(c.year)]);
  for (const [x] of text.matchAll(/\d+(?:,\d+)? €/g)) assert.ok(known.includes(x), x);

  // Pošteno: česa Evklid še ne zna.
  for (const s of ["Česa Evklid (še) ne zna", "Aplikacije še ni v trgovinah Google Play in App Store", "Pri besedni razlagi se umetna inteligenca lahko zmoti", "drugih predmetov ne pokriva"]) assert.ok(text.includes(s), s);
  // Primerjalno oglaševanje (j 10. 11.: brez imen tekmecev): brez imen, cen in slabosti tekmecev. Edino tuje ime je
  // Tudi splošni klepetalniki niso imenovani; imen modelov na strani ni.
  assert.ok(!/Photomath|Khan|Gemini|Copilot|Astra|Duolingo|Brainly|Mathway|Wolfram|Socratic|Claude|Haiku|Sonnet|Opus|ChatGPT|OpenAI|GPT|Grok|Perplexity|DeepSeek|Mistral/i.test(text + html.split("<body>")[0]), "brez imen tekmecev in modelov");
  assert.ok(!/\b(boljši|boljša|boljše|najboljš\w*|natančnejš\w*|cenejš\w*|slabš\w*)\b/i.test(text), "brez primerjalnih trditev");

  const faq = ldBlocks(html)[0];
  assert.equal(faq["@type"], "FAQPage");
  assert.equal(faq.mainEntity.length, (html.match(/<details/g) || []).length);
  for (const q of faq.mainEntity) assert.ok(q.name.endsWith("?") && q.acceptedAnswer.text.length > 20 && !/[<>{&]/.test(q.name + q.acceptedAnswer.text));
  // Enak videz kot /o-evklidu: glava z istim slogom (temne barve preveri test strani /o-evklidu).
  const css = (h) => h.match(/@media \(prefers-color-scheme: dark\) \{[\s\S]*?<\/style>/)[0];
  assert.equal(css(html), css(aboutPage()), "temni način = /o-evklidu");
  assert.ok(html.includes('<meta name="color-scheme" content="light dark">'));
  assert.ok(!/\b(tvoj\w*|tebe|moraš|vprašaš)\b/i.test(text), "brez tikanja");
  for (const [, href] of html.matchAll(/<a [^>]*href="(\/[^"#]*)"/g)) assert.ok(PUBLIC_PAGES.includes(href.split("?")[0]) || DRAFT_PAGES.includes(href.split("?")[0]) || NOINDEX_PAGES.includes(href.split("?")[0]), href);
  for (const [, id] of html.matchAll(/href="#([\w-]+)"/g)) assert.ok(html.includes(`id="${id}"`), `sidro ${id}`);
  // Povezave na stran: /o-evklidu, vstopna stran brez JavaScripta, llms.txt (z isto meritvijo).
  assert.ok(aboutPage().includes('<a href="/zakaj-evklid">Zakaj Evklid</a>'));
  assert.ok(landingNoscript().includes('href="/zakaj-evklid"'));
  const llms = llmsTxt(m);
  assert.ok(llms.includes(`[Zakaj Evklid](${ORIGIN}/zakaj-evklid)`) && llms.includes(accuracy(m).sentence) && llms.includes(accuracy(m).sentenceEn));
  assert.ok(llms.includes("Natančnosti drugih orodij nismo merili.") && llms.includes("Other tools were not measured.") && !/\d+ od \d+ rešenih/.test(llms));
  assert.ok(llms.includes("račune v enačbah, odvodih in daljših izračunih preveri Evklidov program") && !llms.includes("številke izračuna program"));
});

test("javne strani ne objavljajo odstotka napak, dokler meritev ni neodvisna (j, 18. 11. 2026)", () => {
  assert.equal(OBJAVI_MERITEV, false);
  // Kar dobi obiskovalec (whyPage brez argumenta), iskalnik (llms.txt) in aplikacija iz trgovine.
  for (const html of [whyPage(), whyPage(undefined, true)]) {
    const text = textOf(html);
    assert.ok(!/\d+(?:,\d+)? ?%/.test(text), "brez odstotkov na strani");
    assert.ok(!/\d+ od \d+/.test(text) && !text.includes("Kaj smo izmerili") && !/izmerjen\w* natančnost/i.test(text + html.split("<body>")[0]), "brez meritve in brez trditve o izmerjeni natančnosti");
    assert.ok(text.includes("Natančnosti Evklida še nismo neodvisno izmerili, zato o njej ne objavljamo številk."));
    assert.ok(text.includes("ocenil drug model umetne inteligence, ne človek") && text.includes("ocenili ljudje"));
    assert.ok(text.includes("Natančnosti še nismo neodvisno izmerili, zato številk o napakah ne objavljamo."), "Česa Evklid (še) ne zna");
    assert.ok(!/\{\{|<!--\/?ce:/.test(html));
    for (const [, id] of html.matchAll(/href="#([\w-]+)"/g)) assert.ok(html.includes(`id="${id}"`), id);
    const faq = ldBlocks(html)[0];
    assert.equal(faq.mainEntity.length, (html.match(/<details/g) || []).length);
    const q = faq.mainEntity.find((e) => e.name === "Kako natančen je Evklid?");
    assert.ok(q && q.acceptedAnswer.text.startsWith("Natančnosti še nismo neodvisno izmerili") && !/%/.test(q.acceptedAnswer.text));
  }
  const llms = llmsTxt();
  assert.ok(!/Izmerjena natančnost|Measured accuracy|% odgovorov|% of answers|\d+ od \d+/.test(llms));
  assert.ok(llms.includes("Natančnosti inštruktorja še nismo neodvisno izmerili") && llms.includes("has not been independently measured yet"));
  // Številke iz meritve ne gredo na nobeno drugo javno stran.
  const m = latestMeasurement();
  const pcts = [...new Set(m.vrstice.map((r) => `${pctText(r)} %`))];
  for (const page of ["index.html", "o-evklidu.html", "starsi.html", "sole.html", "zasebnost.html", "garancija.html"]) {
    const t = readFileSync(new URL(`../../public/${page}`, import.meta.url), "utf8");
    for (const p of pcts) assert.ok(!t.includes(p) && !t.includes(p.replace(" ", "&nbsp;")), `${page}: ${p}`);
  }
  for (const p of pcts) assert.ok(!aboutPage().includes(p) && !Object.values(SL).some((v) => typeof v === "string" && v.includes(p)), p);
  assert.ok(!/kaj smo izmerili|izmerjen\w* natančnost/i.test(textOf(aboutPage())), "/o-evklidu ne obljublja meritve");
});

test("meritev 4. 11. 2026 (sam model): samo zapisani odstotki, z opozorili; meritve s preverjanjem stran ne izmišlja", () => {
  const m = JSON.parse(readFileSync(new URL("../../docs/meritve/natancnost-2026-11-04.json", import.meta.url), "utf8"));
  // Datoteka je prepis docs/stroski-ai.md (odstotki in število nalog; števila napak niso bila shranjena).
  const doc = readFileSync(new URL("../../docs/stroski-ai.md", import.meta.url), "utf8");
  const row = (k) => m.vrstice.find((r) => r.kljuc === k);
  assert.ok(doc.includes(`na ${row("hitri").primeri} rešenih primerih iz lekcij je imel navadni Haiku ${row("hitri").napake_pct} % napak`));
  assert.ok(doc.includes(`Sonnet ${row("zmogljivejsi").napake_pct} % (SŠ 0 %)`));
  assert.ok(doc.includes(`na istih ${row("razmislek").primeri} nalogah SŠ in tekmovanj imel ${row("razmislek").napake_pct} % napak`));
  assert.ok(readFileSync(new URL("../../docs/spremembe-prompta.md", import.meta.url), "utf8").includes("v primerjavi modelov (4. 11., ocenjevalec Opus)"));
  assert.ok(m.vrsta === "model" && m.vrstice.every((r) => r.napake === undefined), "brez rekonstruiranih števil napak");
  const text = textOf(whyPage(m));
  for (const s of ["4. 11. 2026 smo modelu naročili, naj reši 50 rešenih primerov", "Merili smo sam model, brez sprotnega preverjanja s programom", "Meritev celega odgovora s preverjanjem še pripravljamo", "Meritev je bila pred spremembo navodil inštruktorja", "ne na vseh 50"]) assert.ok(text.includes(s), s);
  assert.ok(!/pred izboljšavo|stranskih trditvah|plačljivi paket (brez|z) dnevn/.test(text));
  assert.ok(!/\d+ od \d+/.test(text) && !text.includes("skozi Evklidov klepet") && !text.includes("s preverjanjem ,"), "brez številk meritve, ki je še ni");
  assert.deepEqual([...text.matchAll(/(\d+) %/g)].map((x) => x[1]).filter((p, i, a) => a.indexOf(p) === i).sort(), ["12", "2", "4"]);
});

test("meritev s preverjanjem: povzetek, tabela in stran iz istih številk; skripta brez ključa ne kliče API", () => {
  // Povzetek iz vrstic zagona: štejejo samo primeri, ocenjeni v obeh pogojih.
  const rows = [];
  for (let i = 0; i < 40; i++) {
    for (const pogoj of ["brez", "s"]) {
      const napaka = pogoj === "brez" ? i < 5 : i < 1;
      rows.push({ id: `L/${i}`, grade_usd: 0.02, stopnja: i % 2 ? "srednja šola" : "osnovna šola", pogoj, ocena: napaka ? "napaka" : "pravilno", vrsta: napaka ? "trditev" : "ni", rezultat_podan: true, koda: i === 7 ? false : true, usd: 0.01, model: "m", popravek: pogoj === "s" && i === 3, pregled: false, razlog: "r" });
    }
  }
  rows.push({ id: "L/x", stopnja: "osnovna šola", pogoj: "brez", ocena: "napaka" }, { id: "L/x", stopnja: "osnovna šola", pogoj: "s", ocena: "neocenjeno" });
  const sum = summarize(rows, { datum: "2026-12-01", ocenjevalec: "Opus (model AI)", vprasanje: "q", meja_pregledov: "brez", strosek_usd: { aplikacija: 1, ocenjevalec: 3, skupaj: 4 }, trajanje_min: 50 });
  assert.equal(sum.primeri, 40);
  assert.equal(sum.izpusceni, 1);
  assert.deepEqual(sum.vrstice.map((r) => [r.kljuc, r.napake, r.primeri, r.popravki]), [["brez", 5, 40, 0], ["s", 1, 40, 1]]);
  assert.deepEqual(sum.vrstice[0].po_stopnjah["osnovna šola"], { primeri: 20, napake: 3 });
  assert.equal(sum.vrstice[1].koda_neujemanje, 1);
  assert.deepEqual(sum.pari, { bolje: 4, slabse: 0, napaka_v_obeh: 1, brez_napake_v_obeh: 35 });
  assert.equal(measurementError(sum), null);
  assert.ok(sum.napake.length === 8 && sum.napake.every((n) => !("answer" in n)));
  // Tabela za dokument in stran pokažeta ista števila; 1 od 40 je 2,5 %.
  const md = tableMd(sum);
  assert.ok(md.includes("Pari (isti primer v obeh pogojih): bolje 4, slabše 0, napaka v obeh 1, brez napake v obeh 35.") && md.includes("Rezultat podan: Sam model, brez preverjanja 100 %"));
  assert.ok(md.includes("| Sam model, brez preverjanja | 12,5 % (5 od 40) | 40 |") && md.includes("| Cel Evklidov odgovor, s preverjanjem | 2,5 % (1 od 40) | 40 |") && md.includes("| osnovna šola | 3 od 20 | 1 od 20 |"));
  const doc = `a\n${DOC_START}\nstaro\n${DOC_END}\nb`;
  assert.equal(updateDoc(doc, sum), `a\n${DOC_START}\n${md}\n${DOC_END}\nb`);
  assert.equal(updateDoc(updateDoc(doc, sum), sum), updateDoc(doc, sum));
  const html = whyPage(sum);
  const text = textOf(html);
  assert.ok(html.includes('<tr><th scope="row">Sam model, brez preverjanja</th><td>12,5 % <small>5 od 40</small> <small class="why-ci">95-% interval 5,5–26,1\u00a0%</small></td><td>40</td></tr>'));
  assert.ok(html.includes('<tr><th scope="row">Cel Evklidov odgovor, s preverjanjem</th><td>2,5 % <small>1 od 40</small> <small class="why-ci">95-% interval 0,4–12,9\u00a0%</small></td><td>40</td></tr>'));
  // Viden pripis, kaj je bilo merjeno: plačljivi paket brez dnevne meje pregledov; z --resnicna-meja drugo besedilo.
  assert.ok(text.includes("enkrat s preverjanjem (program preveri račune, pri delu nalog odgovor pregleda še zmogljivejši model), z nastavitvami plačljivega paketa") && !text.includes("kot odgovor vidi učenec"));
  assert.ok(text.includes("Merili smo plačljivi paket brez dnevne meje pregledov z zmogljivejšim modelom.") && !text.includes("z dnevno mejo pregledov z zmogljivejšim modelom, kot velja"));
  const real = textOf(whyPage({ ...sum, meja_pregledov: "resnicna" }));
  assert.ok(real.includes("Merili smo plačljivi paket z dnevno mejo pregledov z zmogljivejšim modelom, kot velja v aplikaciji.") && !real.includes("brez dnevne meje pregledov"));
  assert.ok(llmsTxt(sum).includes("Med meritvijo dnevna meja pregledov ni veljala") && llmsTxt({ ...sum, meja_pregledov: "resnicna" }).includes("Med meritvijo je veljala dnevna meja pregledov"));
  assert.ok(text.includes("1. 12. 2026 smo skozi Evklidov klepet poslali 40 rešenih primerov") && text.includes("Vsak odgovor je nastal posebej"));
  assert.ok(!text.includes("še pripravljamo") && !text.includes("pred spremembo navodil") && !/12 %|4 %/.test(text), "stara meritev ni več na strani");
  assert.ok(!/\{\{|<!--\/?ce:/.test(html));
  // Koda kot drugi ocenjevalec: končna števila iz vrstice »Odgovor« lekcije.
  assert.deepEqual(finalNumbers("1. $I = 0{,}15$\n2. Odgovor: teče tok $0{,}150\\,\\text{A}$ na $2\\,\\text{m}^2$."), ["0,15", "2"]);
  assert.equal(codeResult("Odgovor: $0{,}15\\,\\text{A}$", "Tok je $I = 0{,}15\\,\\mathrm{A}$."), true);
  assert.equal(codeResult("Odgovor: $x = 5$", "Torej je $x = 6$."), false);
  assert.equal(codeResult("Odgovor: trikotnika sta skladna.", "Sta skladna."), null);

  // Brez ključa in z EVKLID_MOCK=1: izhod 0, brez klica (aplikacija se sploh ne zažene) in brez zapisa v docs/meritve.
  const before = readdirSync(new URL("../../docs/meritve/", import.meta.url)).join();
  for (const env of [{ ANTHROPIC_API_KEY: "" }, { ANTHROPIC_API_KEY: "sk-ant-test", EVKLID_MOCK: "1" }]) {
    const r = spawnSync(process.execPath, ["--disable-warning=ExperimentalWarning", "scripts/meritve/primerjava-modelov.js", "--s-preverjanjem", "--n", "4"], {
      cwd: fileURLToPath(new URL("../../", import.meta.url)),
      env: { PATH: process.env.PATH, HOME: process.env.HOME, EVKLID_DB: ":memory:", ANTHROPIC_BASE_URL: "http://127.0.0.1:9", ...env },
      encoding: "utf8",
      timeout: 60000,
    });
    assert.equal(r.status, 0, r.stderr);
    assert.match(r.stdout, /Brez ključa ni klica in ni zapisa/);
    assert.ok(!/\[\d+\/\d+\]|POVZETEK ZA REPOZITORIJ/.test(r.stdout), "noben primer ni bil poslan");
  }
  assert.equal(readdirSync(new URL("../../docs/meritve/", import.meta.url)).join(), before);
});

test("brez uporabne meritve strani delujejo: razdelek z meritvijo se skrije, nič ne vrne napake", () => {
  const warn = console.warn;
  console.warn = () => {};
  try {
    for (const bad of [null, {}, { vrsta: "model", datum: "2026-11-04", primeri: 50, vrstice: [{ ime: "A", primeri: 0 }] }, { vrsta: "aplikacija", datum: "x" }, "niz", [1, 2]]) {
      assert.equal(accuracy(bad), null);
      const html = whyPage(bad);
      const text = textOf(html);
      assert.ok(html.includes("<h1>Zakaj Evklid</h1>") && !/\{\{|<!--\/?ce:/.test(html), "stran se sestavi");
      assert.ok(!text.includes("Kaj smo izmerili") && !/\d %/.test(text) && !text.includes("Meritev natančnosti je majhna") && text.includes("Natančnosti Evklida še nismo neodvisno izmerili"), "brez razdelka in brez številk, namesto njih pošten opis");
      for (const [, id] of html.matchAll(/href="#([\w-]+)"/g)) assert.ok(html.includes(`id="${id}"`), id);
      const faq = ldBlocks(html)[0];
      assert.equal(faq.mainEntity.length, (html.match(/<details/g) || []).length);
      const llms = llmsTxt(bad);
      assert.ok(llms.includes("[Zakaj Evklid]") && !/Izmerjena natančnost|Measured accuracy|undefined|null/.test(llms) && llms.includes("Natančnosti inštruktorja še nismo neodvisno izmerili"));
    }
    assert.ok(aboutPage().includes("<h1>Evklid je slovenski AI inštruktor za šolo</h1>"));
  } finally {
    console.warn = warn;
  }
  // /o-evklidu in pristajalna stran: ista zožena trditev o preverjanju kot na /zakaj-evklid (pregled #555).
  const about = textOf(aboutPage());
  assert.ok(about.includes("Številske račune v enačbah, odvodih in daljših izračunih preračuna program. Pri nekaterih nalogah v plačljivih paketih odgovor pregleda še zmogljivejši model."));
  assert.ok(!/Številke (torej )?(in rezultate )?izračuna program|ne umetna inteligenca/.test(about));
  assert.ok(readFileSync(new URL("../../public/i18n/sl.js", import.meta.url), "utf8").includes('"land.f2.d": "Številske račune v enačbah, odvodih in daljših izračunih preračuna program. Pri nekaterih nalogah gre odgovor še skozi dodaten pregled."'));
});

test("strežnik: prave vrste vsebine, stran /o-evklidu in povezava s pristajalne strani", async () => {
  await withApp(async (base) => {
    const get = (p) => fetch(base + p, { redirect: "manual" });
    const robots = await get("/robots.txt");
    assert.equal(robots.status, 200);
    assert.match(robots.headers.get("content-type"), /^text\/plain; charset=utf-8$/i);
    assert.equal(await robots.text(), robotsTxt());
    const map = await get("/sitemap.xml");
    assert.equal(map.status, 200);
    assert.match(map.headers.get("content-type"), /^application\/xml; charset=utf-8$/i);
    assert.equal(await map.text(), sitemapXml());
    const llms = await get("/llms.txt");
    assert.equal(llms.status, 200);
    assert.match(llms.headers.get("content-type"), /^text\/plain; charset=utf-8$/i);
    assert.ok((await llms.text()).includes("»Euclid«"));
    const about = await get("/o-evklidu");
    assert.equal(about.status, 200);
    assert.match(about.headers.get("content-type"), /^text\/html; charset=utf-8$/i);
    assert.ok((await about.text()).includes("<h1>Evklid je slovenski AI inštruktor za šolo</h1>"));
    const old = await get("/o-evklidu.html");
    assert.equal(old.status, 301);
    assert.equal(old.headers.get("location"), "/o-evklidu");
    const why = await get("/zakaj-evklid");
    assert.equal(why.status, 200);
    assert.match(why.headers.get("content-type"), /^text\/html; charset=utf-8$/i);
    assert.ok((await why.text()).includes("<h1>Zakaj Evklid</h1>"));
    const oldWhy = await get("/zakaj-evklid.html");
    assert.equal(oldWhy.status, 301);
    assert.equal(oldWhy.headers.get("location"), "/zakaj-evklid");
    // Vsaka stran iz sitemap.xml se res odpre (brez prijave).
    for (const p of PUBLIC_PAGES) assert.equal((await get(p)).status, 200, p);
    const home = await (await get("/")).text();
    assert.ok(home.includes('<link rel="canonical" href="https://evklid.app/">') && home.includes("application/ld+json"));
  });
  const land = readFileSync(new URL("../../public/pristajalna.js", import.meta.url), "utf8");
  assert.ok(land.includes('<a href="/o-evklidu">${esc(t("land.what"))}</a>'), "povezava v nogi pristajalne strani");
  assert.ok(land.includes('<a href="/zakaj-evklid">${esc(t("land.why"))}</a>'), "povezava na Zakaj Evklid v nogi pristajalne strani");
});

// j 2026-11-15: vse javne strani za obiskovalce so videti enako, kot je nastavljen telefon (svetlo ali temno), ne v
// slogu, ki ga je kdo izbral v aplikaciji (theme.js). Temne barve so prepis :root.dark iz style.css.
test("javne strani (Za starše, Za šole, Zasebnost) imajo videz po napravi, brez theme.js", () => {
  const read = (f) => readFileSync(new URL(`../../public/${f}`, import.meta.url), "utf8");
  const decls = (block) => block.split("\n").map((l) => l.trim()).filter((l) => l && !l.startsWith("/*"));
  const appDark = read("style.css").match(/:root\.dark \{\n([\s\S]*?)\n\}/)[1];
  const pageDark = read("videz-naprave.css").match(/@media \(prefers-color-scheme: dark\) \{\s*:root \{\n([\s\S]*?)\n\s*\}/)[1];
  assert.deepEqual(decls(pageDark), decls(appDark), "temne barve = :root.dark v public/style.css");
  for (const f of ["starsi.html", "sole.html", "zasebnost.html"]) {
    const html = read(f);
    assert.ok(!html.includes("theme.js"), f);
    assert.ok(html.includes('<meta name="color-scheme" content="light dark">') && html.includes('href="/videz-naprave.css"'), f);
    assert.ok(html.includes("matematiko, fiziko, kemijo, biologijo in naravoslovje"), f);
  }
  // Obvestilo »Vaš otrok bi rad …« samo po povezavi, ki jo pošlje otrok (?prosnja=1), ne s klikom na »Za starše«.
  assert.match(read("starsi.html"), /<p class="ask" id="ask" hidden>/);
  assert.match(read("starsi.js"), /if \(q\.has\("prosnja"\) \|\| ime\) document\.getElementById\("ask"\)\.hidden = false;/);
  assert.ok(read("account.js").includes("/starsi.html?${name ? `ime=${encodeURIComponent(name)}&` : \"\"}prosnja=1"), "povezava v prošnji otroka");
  for (const href of ['href="/starsi.html?prosnja=1" target="_blank">${esc(t("birth.parents"))}', 'href: "/starsi.html?prosnja=1", target: "_blank", textContent: t("guest.parentLink")'])
    assert.ok((read("account.js") + read("racun.js")).includes(href), href); // zavihek Račun in računi gostov: racun.js
  // V aplikaciji (WebView) brez dvojnega odmika, enako kot theme.js.
  const app = read("v-aplikaciji.js").match(/\(function \(\) \{[\s\S]*\}\)\(\);/)[0];
  assert.ok(read("theme.js").includes(app), "v-aplikaciji.js = blok iz theme.js");
  for (const f of ["starsi.html", "sole.html", "zasebnost.html"]) assert.ok(read(f).includes('<script src="/v-aplikaciji.js"></script>'), f);
});

// Pregled kupca 16. 11. 2026 (Gemini): cenik pove, kaj doda naročnina, razdelek za maturante, pogosta vprašanja
// staršev in noga na podstraneh. Trditve so preverjene v kodi; številke pridejo iz kode (server/placila/pravice.js).
test("javne strani: kaj doda naročnina, matura, vprašanja staršev, noga podstrani", async () => {
  const { personalDailyQuestions } = await import("../../server/placila/pravice.js");
  const { freeDailyQuestions } = await import("../../server/accounts/plans.js");
  const read = (f) => readFileSync(new URL(`../../public/${f}`, import.meta.url), "utf8");
  const text = (html) => html.replace(/<style[\s\S]*?<\/style>|<script[\s\S]*?<\/script>|<[^>]+>/g, " ").replace(/\s+/g, " ");
  const about = text(aboutPage());
  assert.ok(about.includes(`Brezplačni paket ima ${freeDailyQuestions()} vprašanj inštruktorju na dan, naročnina pa ${personalDailyQuestions("SS")} (na fakulteti ${personalDailyQuestions("FAKS")}) in podrobne razlage.`));
  assert.ok(about.includes(`${personalDailyQuestions("OS")} vprašanj inštruktorju na dan namesto ${freeDailyQuestions()} (na fakulteti ${personalDailyQuestions("FAKS")}).`));
  assert.ok(about.includes("Kaj doda naročnina"));
  // Brezplačni rep po dnevih (#821, server/poraba/usage.js tailToday): po hitrem načinu vsak dan kot brezplačni paket.
  assert.ok(about.includes(`nato do konca mesečnega obdobja naročnine vsak dan kot v brezplačnem paketu (do ${freeDailyQuestions()} vprašanj na dan). Ko so vprašanja za tisti dan porabljena, jih spet dobite naslednji dan ali pa takoj nadaljujete z dokupom pogovorov.`));
  for (const s of ["učna pot od 6. do 9. razreda", "vsi letniki in matura, tudi snov osnovne šole", "2–4 profili, osnovna in srednja šola", "2–4 profili, tudi fakulteta", "Priprava na maturo iz matematike, fizike, kemije in biologije", "Celotno rešitev pokaže, če jo otrok izrecno zahteva ali izbere način Celotna rešitev", "Samo rezultat brez razlage da le pri posamezni nalogi", "novo stopnjo odprto takoj in brez doplačila, najmanj do konca plačanega obdobja", "najmanj 30 dni pred podaljšanjem, s katerim začne veljati", "začetni izbor za nekatere fakultetne predmete (v razvoju), tudi snov osnovne in srednje šole"])
    assert.ok(about.includes(s), s);
  // Tri prednosti na vrhu /o-evklidu in strani za starše (Gemini, točka 3); brez poudarka na jezikih in »vajah, ki ne zmanjkajo« (točka 10).
  const strengths = ["Program preveri račune", "Matura z inštruktorjem", "Varno za otroke", "Ni klepeta z drugimi uporabniki"];
  for (const s of strengths) assert.ok(about.includes(s) && text(read("starsi.html")).includes(s), s);
  assert.ok(about.indexOf("Program preveri račune") < about.indexOf("Kaj zna Evklid"));
  assert.ok(!/ne zmanjkajo|neskončn/i.test(about) && about.includes("Na iPhonu Evklid odprete v Safariju"));
  // Brez obljub, ki jih koda ne drži: naročnina ni neomejena.
  assert.ok(!/neomejen\w* vprašanj|brez dnevne (meje|zapore)/i.test(about));
  // Za starše: pet vprašanj, vikanje, brez obljube branja na glas ali omejitve časa.
  const starsi = read("starsi.html");
  assert.equal((starsi.match(/<details>/g) || []).length, 5);
  const st = text(starsi);
  for (const s of ["Odgovorov inštruktorja Evklid ne bere na glas", "Omejitve časa uporabe Evklid nima", "pri novi nalogi ne začne z rezultatom", "največ pri dveh nalogah v pogovoru", "samega rezultata ne dobi", "(privzeto je izklopljeno)", "okoli 15 minut"]) assert.ok(st.includes(s), s);
  assert.ok(!/\b(tvoj\w*|tebe|moraš|vprašaš)\b/i.test(st), "vikanje");
  // Noga na podstraneh in na /o-evklidu, /zakaj-evklid: povezave na vse javne strani.
  for (const html of [read("starsi.html"), read("sole.html"), read("zasebnost.html"), read("garancija.html"), aboutPage(), whyPage()]) {
    const foot = html.match(/<footer class="(?:mkt|land)-foot">([\s\S]*?)<\/footer>/)[1];
    for (const href of ["/", "/o-evklidu", "/zakaj-evklid", "/starsi.html", "/sole", "/prenesi?lang=sl", "/zasebnost.html"].filter((h) => !html.includes(`<link rel="canonical" href="${ORIGIN}${h}">`)))
      assert.ok(foot.includes(`href="${href}"`), href);
  }
  // Podstrani: tudi Pogoji uporabe; v aplikaciji (razred v-aplikaciji) noge ni.
  for (const f of ["starsi.html", "sole.html", "zasebnost.html", "garancija.html"])
    assert.ok(read(f).match(/<footer class="mkt-foot">([\s\S]*?)<\/footer>/)[1].includes('<a href="/pogoji.html">Pogoji uporabe</a>'), f);
  assert.match(read("predstavitev.css"), /\.v-aplikaciji \.mkt-foot \{ display: none; \}/);
  assert.ok(read("zasebnost.html").includes('href="/predstavitev.css"'));
});

// Iskrena obljuba o stopnjah (j, 18. 11. 2026): vsebina je za 6.–9. razred OŠ in gimnazijo, fakulteta le kot začetni izbor
// (v razvoju). Javne strani, meta, schema.org, llms.txt in nizi pristajalne strani ne smejo spet obljubiti »od 1. razreda
// do fakultete«. Izbira 1.–5. razreda in fakultete v aplikaciji ostane.
test("javne strani: brez obljube »od 1. razreda do fakultete«", () => {
  const read = (f) => readFileSync(new URL(`../../public/${f}`, import.meta.url), "utf8");
  const ui = readdirSync(new URL("../../public/i18n/ui/", import.meta.url)).filter((f) => f.endsWith(".json"));
  const land = (o) => Object.entries(o).filter(([k]) => k.startsWith("land.")).map(([, v]) => JSON.stringify(v)).join("\n");
  const pages = {
    "o-evklidu": aboutPage(),
    "zakaj-evklid": whyPage(),
    "llms.txt": llmsTxt(),
    "schema.org": JSON.stringify(structuredData()),
    "index.html": index,
    "starsi.html": read("starsi.html"),
    "sole.html": read("sole.html"),
    // Predloge tudi brez izrisa: skriti pogojni razdelki (npr. meritev, dokler je OBJAVI_MERITEV false) se ne smejo izmuzniti.
    "o-evklidu.html (predloga)": read("o-evklidu.html"),
    "zakaj-evklid.html (predloga)": read("zakaj-evklid.html"),
    "server/jedro/vidnost.js": readFileSync(new URL("../../server/jedro/vidnost.js", import.meta.url), "utf8"),
    "i18n sl land.*": land(SL),
    ...Object.fromEntries(ui.map((f) => [`i18n ${f} land.*`, land(JSON.parse(read(`i18n/ui/${f}`)))])),
  };
  const PROMISE = [
    /od\s+1\.\s*(razreda|do\s+9)/i,
    /od\s+prvega\s+razreda/i,
    /od\s+osnovne\s+šole\s+do\s+(fakultete|univerze|faksa)/i,
    /razreda\s+osnovne\s+šole\s+do\s+(fakultete|univerze)/i,
    /srednj\w*\s+šol\w*,?\s+(ter|in)\s+fakultet/i,
    /več kot \d+ (slovenskih )?študijskih programov/i,
    /šolo in študij\b/i,
    /from (grade 1|first grade|1st grade)|primary school to university|grade 1 of primary/i,
  ];
  for (const [name, html] of Object.entries(pages)) {
    const t = textOf(html);
    for (const re of PROMISE) assert.ok(!re.test(t), `${name}: obljuba ${re} (glavna ponudba je 6.–9. razred OŠ in gimnazija)`);
  }
  // Iskrena navedba je prisotna na glavnih mestih.
  for (const name of ["o-evklidu", "zakaj-evklid", "llms.txt", "schema.org", "starsi.html"]) assert.match(textOf(pages[name]), /6\.–9\. razred osnovne šole in gimnazij/, name);
  for (const name of ["o-evklidu", "llms.txt", "starsi.html"]) assert.match(textOf(pages[name]), /začetni izbor za nekatere fakultetne predmete \(v razvoju\)/, name);
  assert.match(pages["llms.txt"], /grades 6–9 of primary school and gimnazija/);
});

test("Wilsonov 95-% interval za delež napak (točka 16): 3 od 91 ≈ 1,1–9,2 %", () => {
  assert.deepEqual(wilson(3, 91), ["1,1", "9,2"]);
  assert.deepEqual(wilson(0, 50), ["0", "7,1"]);
  assert.equal(wilson(1, 0), null);
  assert.equal(wilson(5, 3), null);
});

test("/o-evklidu in /zakaj-evklid: pisavi Instrument Sans vnaprej (preload), da zamenjava pisave ne premakne vsebine ob sidru", () => {
  // Meritev 21. 11. 2026 (telefon, 9 Mbit/s, 170 ms): brez tega CLS 0,20 ob /o-evklidu#cene, 0,10 ob #h-matura; s tem 0.
  const css = readFileSync(new URL("../../node_modules/@fontsource-variable/instrument-sans/index.css", import.meta.url), "utf8");
  const files = [...css.matchAll(/url\(\.\/files\/([^)]+-wght-normal\.woff2)\)/g)].map((m) => `/vendor/instrument-sans/files/${m[1]}`);
  assert.equal(files.length, 2, "latinica in razširjena latinica (č, š, ž)");
  for (const [name, html] of [["/o-evklidu", aboutPage()], ["/zakaj-evklid", whyPage()]]) {
    for (const f of files) {
      const at = html.indexOf(`<link rel="preload" href="${f}" as="font" type="font/woff2" crossorigin>`);
      assert.ok(at > 0, `${name}: preload ${f}`);
      assert.ok(at < html.indexOf('<link rel="stylesheet"'), `${name}: preload pred slogi`);
    }
  }
});

test("llms.txt: povezave na izpite RIC in naši izpiti v slogu preteklih, s pravilno obliko (21. 11. 2026)", async () => {
  const { llmsTxt } = await import("../../server/jedro/vidnost.js");
  const { PAPERS_SI } = await import("../../server/izpiti/exam-papers-si.js");
  const imena = readdirSync(new URL("../../content/exam-papers/", import.meta.url)).filter((f) => f.endsWith(".json"));
  const t = llmsTxt(null);
  assert.ok(PAPERS_SI.length > 0 && imena.length > 0);
  assert.match(t, new RegExp(`povezave na ${PAPERS_SI.length} preteklih izpit(ov|a|i)? Državnega izpitnega centra`));
  assert.match(t, new RegExp(`in ${imena.length} izpit(ov|a|i)? v slogu preteklih z lastnimi nalogami`));
  assert.match(t, new RegExp(`links to ${PAPERS_SI.length} past national exams by RIC`));
  // Naši izpiti niso pretekli izpiti (naloge so lastne, server/izpiti/our-papers.js).
  assert.doesNotMatch(t, /preteklimi izpitnimi polami \(\d/);
});

// AUDIT-193 (ChatGPT, 13. 12. 2026): razdelek »Priprava na maturo« je navajal ročno vpisano število lekcij za 4. letnik
// (fizika 6, kemija 3), objavljenih pa je bilo 8 in 5. Namesto števil vodi na javni kazali, ki se ne razhajata z učbenikom.
// Fizika od AUDIT-234 vodi na kazalo vseh letnikov /ucbenik/FIZ-SS (glej test AUDIT-234), zato tu ostane le kemija.
test("AUDIT-193: /o-evklidu, priprava na maturo: povezava na kazalo KEM-SS-4, brez ročnega števila lekcij", async () => {
  const section = (html) => html.match(/<section class="land-sec about-matura"[\s\S]*?<\/section>/)?.[0] || "";
  const kazala = ["/ucbenik/KEM-SS-4"];
  for (const html of [readFileSync(new URL("../../public/o-evklidu.html", import.meta.url), "utf8"), aboutPage()]) {
    const sec = section(html);
    assert.ok(sec, "razdelek about-matura obstaja");
    for (const href of kazala) assert.ok(sec.includes(`<a href="${href}">`), href);
    assert.doesNotMatch(textOf(sec).replace(/&nbsp;/g, " "), /\d+\s+lekcij/, "brez ročnega števila lekcij");
    // Pojasnilo o delni pokritosti ostane; brez obljube o celotnem katalogu ali učiteljskem pregledu.
    assert.match(textOf(sec), /še delne/);
    assert.doesNotMatch(textOf(sec), /ves katalog|celoten katalog|pregledal\w* učitelj|učiteljsk\w* pregled/i);
  }
  // Kazali sta javni: odpreta se brez prijave (tudi ko so računi vklopljeni).
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: { error() {} } });
  const server = app.listen(0);
  try {
    const base = `http://127.0.0.1:${server.address().port}`;
    for (const href of kazala) {
      const res = await fetch(base + href, { redirect: "manual" });
      assert.equal(res.status, 200, href);
      assert.match(await res.text(), /4\. letnik · učbenik/, href);
    }
  } finally {
    server.close();
    store.db.close();
  }
});

// AUDIT-234 (ChatGPT, 17. 12. 2026): pri fiziki je razdelek »Priprava na maturo« vodil le na kazalo 4. letnika,
// nove lekcije za maturo iz 1.–3. letnika (#1517) pa so v javnem kazalu vseh letnikov /ucbenik/FIZ-SS.
test("AUDIT-234: /o-evklidu, priprava na maturo: fizika vodi na kazalo vseh letnikov FIZ-SS, ki ima tudi nove lekcije 1.–3. letnika", async () => {
  const section = (html) => html.match(/<section class="land-sec about-matura"[\s\S]*?<\/section>/)?.[0] || "";
  for (const html of [readFileSync(new URL("../../public/o-evklidu.html", import.meta.url), "utf8"), aboutPage()]) {
    const sec = section(html);
    const text = textOf(sec).replace(/&nbsp;/g, " ");
    assert.ok(sec.includes('<a href="/ucbenik/FIZ-SS">'), "povezava na kazalo vseh letnikov fizike");
    assert.ok(!sec.includes('href="/ucbenik/FIZ-SS-4"'), "ne le na 4. letnik");
    assert.match(text, /Pri fiziki so lekcije za ponavljanje razporejene od 1\. do 4\. letnika/);
    // Brez obljube o celotnem izpitu: laboratorijske vaje so ločen praktični del. Kemija ostane opisana posebej.
    assert.match(text, /laboratorijske vaje so pri maturi ločen praktični del/);
    assert.doesNotMatch(text, /celotn\w* (izpit|matur)|vso snov mature iz fizike/i);
    assert.match(text, /Pri kemiji so lekcije za 3\. in 4\. letnik še delne/);
  }
  // Kazalo je javno (brez prijave, tudi ko so računi vklopljeni) in ima nove lekcije iz 1., 2. in 3. letnika.
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: { error() {} } });
  const server = app.listen(0);
  try {
    const res = await fetch(`http://127.0.0.1:${server.address().port}/ucbenik/FIZ-SS`, { redirect: "manual" });
    assert.equal(res.status, 200);
    const page = await res.text();
    assert.match(page, /Fizika · srednja šola · učbenik/);
    for (const title of ["Prožni trki in trki v ravnini", "Električno polje in prevodniki", "Zrcala in oko"]) assert.ok(page.includes(title), title);
  } finally {
    server.close();
    store.db.close();
  }
});
