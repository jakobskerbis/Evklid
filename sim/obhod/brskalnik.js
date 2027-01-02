// Brskalnik za obhod: zažene Evklid (preizkusni strežnik z računi, začasna baza) ali uporabi podan naslov,
// odpre Chromium z napravo in dostopnostjo uporabnika, pripravi račun in profil ter izvaja dejanja AI uporabnika
// po oznakah iz drevesa dostopnosti (page.ariaSnapshot({ mode: "ai" }) → [ref=e12] → lokator »aria-ref=e12«).
import { spawn } from "node:child_process";
import fs from "node:fs";
import net from "node:net";
import os from "node:os";
import path from "node:path";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "..");
const require = createRequire(import.meta.url);

export function loadPlaywright() {
  try {
    return require("playwright");
  } catch {
    throw new Error("Obhod potrebuje Playwright: npm install --no-save playwright@1.63.0 in npx playwright install chromium (ali SIM_CHROME=<pot do Chroma>).");
  }
}

const freePort = () =>
  new Promise((resolve, reject) => {
    const s = net.createServer();
    s.listen(0, () => {
      const { port } = s.address();
      s.close(() => resolve(port));
    });
    s.on("error", reject);
  });

/**
 * Preizkusni strežnik Evklida z računi (kot na produkciji, EVKLID_ACCOUNTS=1) in začasno bazo.
 * pravAi: true = pravi AI inštruktor (ANTHROPIC_API_KEY iz .env, stane), sicer preizkusni način (EVKLID_MOCK).
 */
export async function startServer({ pravAi = false, env: extra = {} } = {}) {
  const port = await freePort();
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-obhod-"));
  const env = {
    ...process.env,
    PORT: String(port),
    EVKLID_ACCOUNTS: "1",
    EVKLID_MOCK: pravAi ? "" : "1",
    EVKLID_MOCK_DELAY_MS: "0",
    EVKLID_NEWS: "0",
    EVKLID_DB: path.join(dir, "obhod.db"),
    EVKLID_PASSWORD: "",
    EVKLID_ZVEZEK_VSEM: "1", // kot na produkciji (render.yaml): Zvezek za vse račune s potrjenim e-naslovom
    RESEND_API_KEY: "",
    STRIPE_SECRET_KEY: "",
    ...(pravAi ? {} : { ANTHROPIC_API_KEY: "" }),
    ...extra,
  };
  const log = [];
  const srv = spawn(process.execPath, ["--disable-warning=ExperimentalWarning", "server/index.js"], { cwd: ROOT, env, stdio: ["ignore", "pipe", "pipe"] });
  srv.stdout.on("data", (d) => log.push(String(d)));
  srv.stderr.on("data", (d) => log.push(String(d)));
  const base = `http://localhost:${port}`;
  const stop = () => {
    srv.kill();
    fs.rmSync(dir, { recursive: true, force: true });
  };
  for (let i = 0; i < 150; i++) {
    try {
      if ((await fetch(base + "/healthz")).ok) return { base, stop, log, mock: !pravAi, posta: (email) => zadnjaPosta(log, email) };
    } catch {}
    await new Promise((r) => setTimeout(r, 100));
  }
  stop();
  throw new Error(`Strežnik se ni zagnal:\n${log.join("").slice(-2000)}`);
}

// Lokalni strežnik brez Resenda zapiše pošto v dnevnik (server/accounts/email.js): zadnje sporočilo za naslov.
export function zadnjaPosta(log, email) {
  const vse = log.join("");
  const i = vse.lastIndexOf(`za ${email}:`);
  if (i < 0) return null;
  const konec = vse.indexOf("[evklid]", i + 10);
  return vse.slice(i + `za ${email}:`.length, konec < 0 ? undefined : konec).trim().slice(0, 2500);
}

export async function launchBrowser() {
  const { chromium } = loadPlaywright();
  const executablePath = process.env.SIM_CHROME || undefined;
  return chromium.launch({ executablePath, headless: process.env.SIM_GLAVA !== "1" });
}

const NAPRAVE = {
  telefon: { viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 },
  tablica: { viewport: { width: 820, height: 1180 }, isMobile: true, hasTouch: true, deviceScaleFactor: 2 },
  racunalnik: { viewport: { width: 1366, height: 768 }, isMobile: false, hasTouch: false, deviceScaleFactor: 1 },
};
const PASOVI = { "sl-SI": "Europe/Ljubljana", "en-GB": "Europe/London", "de-DE": "Europe/Berlin", "it-IT": "Europe/Rome", "hu-HU": "Europe/Budapest", "hr-HR": "Europe/Zagreb" };

/** Nastavitve konteksta Playwrighta za uporabnika (naprava, povečava, jezik, tema, gibanje). */
export function contextOptions(u) {
  const n = NAPRAVE[u.naprava] || NAPRAVE.racunalnik;
  const d = u.dostopnost || {};
  const o = u.okolje || {};
  const z = d.povecava || 1;
  // Povečava brskalnika (200 %): polovica širine v točkah CSS, dvakrat gostejše slikovne pike.
  const viewport = { width: Math.round(n.viewport.width / z), height: Math.round(n.viewport.height / z) };
  const locale = o.jezik || "sl-SI";
  return {
    viewport,
    deviceScaleFactor: n.deviceScaleFactor * z,
    isMobile: n.isMobile,
    hasTouch: n.hasTouch,
    locale,
    timezoneId: PASOVI[locale] || "Europe/Ljubljana",
    colorScheme: o.temno ? "dark" : "light",
    reducedMotion: o.manjGibanja ? "reduce" : "no-preference",
    forcedColors: o.vsiljeneBarve ? "active" : "none",
  };
}

/**
 * Stran za enega uporabnika. Beleži napake strani, konzole in odgovore ≥ 400 (v page.dogodki),
 * z emulacijo vida in počasne povezave prek CDP (samo Chromium).
 */
export async function openPage(browser, u, base) {
  const ctx = await browser.newContext(contextOptions(u));
  const page = await ctx.newPage();
  page.base = base;
  page.dogodki = [];
  page.dovoli = []; // pričakovani odgovori ≥ 400 (npr. napačno geslo, ki ga uporabnik vpiše namenoma)
  const zapisi = (vrsta, opis) => page.dogodki.push({ vrsta, opis: String(opis).slice(0, 240), url: page.url().replace(base, ""), cas: Date.now() });
  page.on("pageerror", (e) => zapisi("napaka strani", String(e.message).split("\n")[0]));
  page.on("console", (m) => m.type() === "error" && !/Failed to load resource/.test(m.text()) && zapisi("konzola", m.text()));
  page.on("response", (r) => {
    if (r.status() < 400) return;
    const url = r.url().replace(base, "");
    if (page.dovoli.some((re) => re.test(`${r.status()} ${url}`))) return;
    zapisi("HTTP", `${r.status()} ${r.request().method()} ${url}`);
  });
  page.on("dialog", (dlg) => {
    zapisi("okno brskalnika", `${dlg.type()}: ${dlg.message()}`);
    dlg.accept().catch(() => {});
  });
  page.on("crash", () => zapisi("sesutje", "stran se je sesula"));
  const d = u.dostopnost || {};
  page.pocasno = !!d.pocasno;
  if (d.vid || d.pocasno) {
    page.cdp = await ctx.newCDPSession(page);
    if (d.vid) await page.cdp.send("Emulation.setEmulatedVisionDeficiency", { type: d.vid });
  }
  return page;
}

/** Počasna povezava (»Slow 3G« iz Chromovih orodij: 400 ms, ~50 kB/s). Vklopi se po pripravi računa. */
export async function pocasnaPovezava(page) {
  if (!page.pocasno || !page.cdp) return;
  await page.cdp.send("Network.enable");
  await page.cdp.send("Network.emulateNetworkConditions", { offline: false, latency: 400, downloadThroughput: 50 * 1024, uploadThroughput: 50 * 1024 });
}

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
export async function settle(page, ms = 250) {
  await page.waitForLoadState("domcontentloaded").catch(() => {});
  await sleep(ms);
}

const vis = (page, sel) => page.locator(sel).locator("visible=true").first();
// Na počasni povezavi (3G) vse čaka dlje.
const rok = (page, ms) => ms * (page.pocasno ? 5 : 1);
async function klikni(page, sel, timeout = 6000) {
  // Cilj v zaprti skupini (<details>, npr. Nastavitve): najprej odpri skupino, kot bi jo uporabnik.
  await page.evaluate((s) => {
    for (let d = document.querySelector(s)?.closest("details"); d; d = d.parentElement?.closest("details")) d.open = true;
  }, sel).catch(() => {});
  await vis(page, sel).click({ timeout: rok(page, timeout) });
  await settle(page, 250);
}

// Rojstni datum za dano starost (starš: odrasel, sicer uporabnik sam).
const rojen = (leta) => {
  const d = new Date();
  d.setFullYear(d.getFullYear() - leta, 0, 15);
  return d.toISOString().slice(0, 10);
};

// Starost profila: starš ali stari starš ustvari profil za otroka, katerega starost sledi razredu (N. razred → 5 + N).
export function starostProfila(u) {
  if (u.vloga !== "stars") return u.starost;
  const r = /^(\d)\. razred$/.exec(u.profil[1] || "");
  return r ? 5 + Number(r[1]) : 12;
}

// Obrazec za profil (#child-form): čigav, ime, stopnja, letnica rojstva in soglasje pri otroku.
async function izpolniProfil(page, u) {
  await vis(page, "#child-form").waitFor({ timeout: rok(page, 10000) });
  const whose = page.locator(`#child-form input[name="whose"][value="${u.otrok ? "child" : "self"}"]`);
  if (await whose.count()) await whose.check();
  await page.fill('#child-form input[name="name"]', u.ime);
  // Tuj jezik naprave izbere tuj šolski sistem (npr. en-GB → Key Stage): uporabnik v Sloveniji izbere slovenskega.
  if (!(await page.locator(`#child-form .lp-opt[data-val="${u.profil[0]}"]`).locator("visible=true").count())) {
    await page.evaluate(() => {
      const sel = document.querySelector('#child-form select[name="school_system"]');
      const o = sel && [...sel.options].find((x) => /sloven/i.test(x.textContent));
      if (o) (sel.value = o.value), sel.dispatchEvent(new Event("change", { bubbles: true }));
    });
    await settle(page, 300);
  }
  for (const val of u.profil) await klikni(page, `#child-form .lp-opt[data-val="${val}"]`);
  const leto = page.locator('#child-form select[name="birth_year"]');
  if ((await leto.count()) && (await leto.isVisible())) await leto.selectOption(String(new Date().getFullYear() - starostProfila(u)), { timeout: 3000 }).catch(() => {});
  const soglasje = page.locator('#child-form input[name="consent"]');
  if ((await soglasje.count()) && (await soglasje.isVisible())) await soglasje.check();
  await klikni(page, '#child-form button[type="submit"]');
  await sleep(500);
}

/**
 * Pripravi račun in profil brez modela (zacetek: "profil"). Vrne e-naslov in geslo, da jih uporabnik pozna.
 * Starš (ali odrasel lastnik računa) ustvari otrokov profil s soglasjem; sicer uporabnik ustvari lasten račun.
 */
export async function pripraviRacun(page, u, { email, geslo, posta = null }) {
  await page.goto(page.base + "/");
  await settle(page, 500);
  const land = page.locator('#view-auth [data-land="login"]').locator("visible=true");
  if (await land.count()) await klikni(page, '#view-auth [data-land="login"]');
  await klikni(page, '#view-auth [data-go="register"]');
  const lastnik = u.otrok ? `Starš (${u.ime})` : u.ime;
  await page.fill('#auth-form input[name="name"]', lastnik);
  await page.fill('#auth-form input[name="email"]', email);
  await page.fill('#auth-form input[name="password"]', geslo);
  await page.fill('#auth-form input[name="birth_date"]', rojen(u.otrok ? 42 : Math.max(u.starost, 18)));
  await page.check('#auth-form input[name="accept_privacy"]');
  await page.check('#auth-form input[name="accept_terms"]');
  page.dovoli = [/^403 \/api\/students$/];
  await klikni(page, '#auth-form button[type="submit"]');
  await izpolniProfil(page, u);
  // Otrokov profil šele po potrditvi e-naslova: povezava za potrditev je v preizkusnem načinu na zaslonu.
  const potrdi = page.locator('#view-auth a[href*="/api/auth/verify"]');
  if (await potrdi.count()) {
    await page.goto(await potrdi.first().getAttribute("href"));
    await settle(page, 600);
    if (await page.locator("#child-form").locator("visible=true").count()) await izpolniProfil(page, u);
  }
  // Lasten profil: potrditev e-naslova iz pošte (Zvezek in drugo, kar zahteva potrjen naslov).
  const url = posta && /\/api\/auth\/verify\?token=\S+/.exec(posta(email) || "")?.[0];
  if (url && !(await potrdi.count())) await page.goto(page.base + url), await settle(page, 600);
  page.dovoli = [];
  await vis(page, "#view-path").waitFor({ timeout: rok(page, 10000) });
  await settle(page, 800);
}

// ---------- pogled AI uporabnika ----------

const MAX_DREVO = 14000;
/** Kaj uporabnik »vidi«: naslov, pot, odprt pogled in drevo dostopnosti z oznakami [ref=eN]. */
export async function snapshot(page) {
  let drevo = "";
  try {
    drevo = await page.ariaSnapshot({ mode: "ai", timeout: 8000 });
  } catch (e) {
    drevo = `(drevesa dostopnosti ni bilo mogoče prebrati: ${e.message.split("\n")[0]})`;
  }
  const info = await page
    .evaluate(() => {
      const v = [...document.querySelectorAll("main.view:not(.in-okno)")].find((x) => !x.hidden);
      const pane = v?.id === "view-uci" ? [...v.querySelectorAll(".uci-pane")].find((x) => !x.hidden)?.id : null;
      const a = document.activeElement;
      return {
        naslov: document.title,
        pogled: pane || v?.id || null,
        fokus: a && a !== document.body ? `${a.tagName.toLowerCase()}${a.id ? "#" + a.id : ""} »${(a.getAttribute("aria-label") || a.innerText || a.value || "").trim().slice(0, 40)}«` : null,
      };
    })
    .catch(() => ({}));
  const url = page.url().replace(page.base, "") || "/";
  const skrajsano = drevo.length > MAX_DREVO;
  return { url, ...info, drevo: skrajsano ? drevo.slice(0, MAX_DREVO) + "\n… (drevo je skrajšano; podrsaj ali uporabi iskanje po strani)" : drevo, skrajsano };
}

export async function posnetek(page, file) {
  try {
    await page.screenshot({ path: file, timeout: 8000 });
    return file;
  } catch {
    return null;
  }
}

// Ali ima element s fokusom viden obris (WCAG 2.4.7): obroba, senca ali sprememba ozadja.
export async function fokusViden(page) {
  return page
    .evaluate(() => {
      const a = document.activeElement;
      if (!a || a === document.body) return { ok: true, nic: true };
      const s = getComputedStyle(a);
      const outline = s.outlineStyle !== "none" && parseFloat(s.outlineWidth) > 0;
      const senca = s.boxShadow && s.boxShadow !== "none";
      const ime = (a.getAttribute("aria-label") || a.innerText || a.value || a.tagName).trim().slice(0, 50);
      return { ok: outline || senca, ime };
    })
    .catch(() => ({ ok: true, nic: true }));
}

/**
 * Izvede dejanje AI uporabnika. Vrne { ok, opis } (opis je povratna informacija modelu, npr. zakaj ni šlo).
 * Uporabnik s samo tipkovnico ne more klikati in ne more izbrati z miško.
 */
export async function izvedi(page, u, d) {
  const tipkovnica = !!u.dostopnost?.tipkovnica;
  const loc = d.ref ? page.locator(`aria-ref=${d.ref}`) : null;
  const t = 6000;
  try {
    switch (d.dejanje) {
      case "klik":
        if (tipkovnica) return { ok: false, opis: "Miške ne uporabljaš: do elementa pridi s Tab in pritisni Enter ali preslednico." };
        if (!loc) return { ok: false, opis: "Manjka ref." };
        if (u.naprava !== "racunalnik") await loc.tap({ timeout: t });
        else await loc.click({ timeout: t });
        break;
      case "vpisi":
        if (tipkovnica || !loc) await page.keyboard.type(d.besedilo || "", { delay: 20 });
        else await loc.fill(d.besedilo || "", { timeout: t });
        break;
      case "izberi":
        if (!loc) return { ok: false, opis: "Manjka ref." };
        await loc.selectOption({ label: d.besedilo }, { timeout: t }).catch(() => loc.selectOption(d.besedilo, { timeout: t }));
        break;
      case "tipka":
        await page.keyboard.press(d.besedilo || "Tab");
        break;
      case "drsi":
        await page.mouse.wheel(0, /gor/.test(d.besedilo || "") ? -600 : 600);
        break;
      case "nazaj":
        await page.goBack({ timeout: t }).catch(() => {});
        break;
      case "pojdi": {
        const p = String(d.besedilo || "/");
        if (/^https?:/i.test(p) && !p.startsWith(page.base)) return { ok: false, opis: "Ostani na Evklidu." };
        await page.goto(p.startsWith("http") ? p : page.base + (p.startsWith("/") ? p : "/" + p), { timeout: 20000 });
        break;
      }
      case "posta": {
        const m = page.posta?.(u.racun?.email);
        return { ok: !!m, opis: m ? `Tvoj nabiralnik, zadnje sporočilo:\n${m}` : "V nabiralniku ni novih sporočil." };
      }
      case "pocakaj":
        await sleep(1500);
        break;
      default:
        return { ok: true, opis: "" };
    }
  } catch (e) {
    const m = e.message.split("\n")[0];
    return { ok: false, opis: /intercepts pointer|not visible|outside of the viewport|Timeout/i.test(m) ? `Ni šlo: element je prekrit, neviden ali se ne odziva (${m.slice(0, 120)}).` : `Ni šlo: ${m.slice(0, 160)}` };
  }
  await settle(page, d.dejanje === "vpisi" ? 150 : 450);
  return { ok: true, opis: "" };
}

// Zavihek kot ga odpre uporabnik: zgornja vrstica (računalnik), spodnja vrstica (telefon) ali »Jaz« → seznam.
async function odpriZavihek(page, view) {
  if (!page.url().startsWith(page.base) || !(await page.locator(".topbar, #tabbar").count())) await page.goto(page.base + "/"), await settle(page, 800);
  const poskusi = async (sel) => {
    const l = page.locator(sel).locator("visible=true").first();
    if (!(await l.count())) return false;
    await l.click({ timeout: 5000 });
    await settle(page, 400);
    return true;
  };
  // Na telefonu se spodnja vrstica ob drsenju skrije: kolešček navzgor jo pokaže.
  await page.mouse.wheel(0, -400).catch(() => {});
  if (await poskusi(`.topbar .tab[data-view="${view}"]`)) return;
  if (await poskusi(`#tabbar .tab[data-view="${view}"]`)) return;
  if (view === "me") return;
  if (!(await poskusi('.topbar .tab[data-view="me"]'))) await poskusi('#tabbar .tab[data-view="me"]');
  await poskusi(`#view-me [data-go="${view}"]`);
}

/** Pot suhega obhoda do funkcije (funkcije.js »pot«). Vrne true, če je na koncu viden izbirnik »vidno«. */
export async function pojdiPoPoti(page, f) {
  // Vsaka funkcija od začetka (Učna pot), da odprto okno prejšnje funkcije ne zapre poti.
  if (!f.pot?.[0]?.pojdi) await page.goto(page.base + "/", { timeout: rok(page, 20000) }).catch(() => {}), await settle(page, 600);
  for (const k of f.pot || []) {
    try {
      if (k.pojdi) await page.goto(page.base + k.pojdi, { timeout: 20000 }), await settle(page, 600);
      else if (k.zavihek) await odpriZavihek(page, k.zavihek);
      else if (k.klik) await klikni(page, k.klik);
      else if (k.vpisi) await page.fill(k.vpisi[0], k.vpisi[1], { timeout: 6000 });
      else if (k.tipka) await page.keyboard.press(k.tipka);
      else if (k.cakaj) await sleep(k.cakaj);
    } catch {
      break;
    }
  }
  if (!f.vidno) return true;
  return page
    .locator(f.vidno)
    .locator("visible=true")
    .first()
    .waitFor({ timeout: rok(page, 5000) })
    .then(() => true, () => false);
}
