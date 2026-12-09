// Dimni test celotne aplikacije v pravem brskalniku: ali vsak del deluje od začetka do konca.
// Zažene svoj strežnik (preizkusni način, začasna baza, brez novic), nato v Chromiumu na računalniški
// (1280×800) in telefonski širini (360×740, dotik) prehodi uvod treh profilov (OŠ, SŠ, fakulteta),
// vse zavihke, nalogo (narobe, nato prav, lestev namigov), lekcijo s simulacijo, klepet, igro,
// tekmovalni trening, nastavitve, meni profila, urnik in izpite; z računi še registracijo,
// prijavo, Račun in stran za starše. Beleži napake strani in konzole, neuspele zahteve in odgovore
// ≥ 400, vodoravno drsenje in vidne neprevedene ključe (npr. »nav.path«).
// Zagon: node scripts/preveri-aplikacijo.cjs [--posnetki <mapa>] [--brez-racunov] [--samo racunalnik|racunalnik-1|racunalnik-2|telefon|racuni]
//   [--brskalnik chromium|webkit|firefox] [--jezik sl|en|de|it|hu]
//   [--zaslon ŠxV] [--dotik] [--mobilno] [--tema temna] [--meritve] (druge naprave)
//   [--naprave [seznam]] (vse naprave in legi naenkrat, s kazalom: scripts/posnetki-naprave.cjs)
// (--samo: en del, CI hkrati zažene racunalnik-1, racunalnik-2, telefon in racuni; računi tečejo samo brez --samo ali z --samo racuni).
// --brskalnik webkit (#11): Safarijev pogon, telefon s profilom iPhone 13 (390×664, dotik); v CI vsako noč
// (.github/workflows/matrika-nocna.yml), ne ob vsakem PR.
// --jezik en (#11): namesto slovenskega obhoda (ta išče slovenska besedila) nov profil v tem jeziku in tuji državi
// (en: Velika Britanija), Učna pot, kazalo učbenika in lekcija na računalniku in telefonu, z vsemi splošnimi
// preverjanji; na teh zaslonih išče č, š, ž zunaj besedila lekcije (pomešan jezik). Zaenkrat le opozorila
// (JEZIK_STROGO), ker jih je na main še nekaj; ko jih ni več, naj postane napaka.
// Izhod 1, če je kaj narobe. Potrebuje Playwright s Chromiumom ali WebKitom (require("playwright")).
const { spawn } = require("node:child_process");
const fs = require("node:fs");
const os = require("node:os");
const net = require("node:net");
const path = require("node:path");
const { pathToFileURL } = require("node:url");
const playwright = require("playwright");

const ROOT = path.join(__dirname, "..");
const args = process.argv.slice(2);
// --naprave [tel-390,ipad-820,…]: vse naprave in obe legi naenkrat (scripts/posnetki-naprave.cjs), z istimi preverjanji.
if (args.includes("--naprave")) {
  const i = args.indexOf("--naprave");
  const izbor = args[i + 1] && !args[i + 1].startsWith("--") ? ["--naprave", args[i + 1]] : [];
  const ostalo = args.filter((a, j) => j !== i && !(izbor.length && j === i + 1));
  const r = require("node:child_process").spawnSync(process.execPath, [path.join(__dirname, "posnetki-naprave.cjs"), ...izbor, ...ostalo], { stdio: "inherit" });
  process.exit(r.status ?? 1);
}
const arg = (name) => {
  const i = args.indexOf(name);
  return i >= 0 ? args[i + 1] : null;
};
const SHOTS = arg("--posnetki") ? path.resolve(arg("--posnetki")) : null;
const ONLY = arg("--samo");
const ACCOUNTS = !args.includes("--brez-racunov");
const BRSKALNIK = arg("--brskalnik") || "chromium";
const WEBKIT = BRSKALNIK === "webkit";
// Firefox (K-12, matrika naprav): Playwright v Firefoxu ne pozna isMobile (mobilni pogled), zato samo računalnik ali
// zaslon na dotik brez mobilnega pogleda.
const FIREFOX = BRSKALNIK === "firefox";
const JEZIK = arg("--jezik") || "sl";
// Jezik → nastavitve naprave (navigator.languages, časovni pas): aplikacija iz njih izbere jezik in šolski sistem.
// Samo živi jeziki brez č, š, ž (public/i18n/languages.js LIVE_UI_LANGUAGES; hrvaščina jih ima, zato je tu ni).
const NAPRAVA = {
  sl: { locale: "sl-SI", timezoneId: "Europe/Ljubljana" },
  en: { locale: "en-GB", timezoneId: "Europe/London" },
  de: { locale: "de-DE", timezoneId: "Europe/Berlin" },
  it: { locale: "it-IT", timezoneId: "Europe/Rome" },
  hu: { locale: "hu-HU", timezoneId: "Europe/Budapest" },
};
// Pomešan jezik (č, š, ž zunaj lekcije pri tujem jeziku): true = napaka, false = samo opozorilo (stanje na main 25. 11. 2026).
const JEZIK_STROGO = false;
// Druge naprave (scripts/posnetki-naprave.cjs, zunanji pregled 25. 11. 2026): --zaslon ŠxV zamenja velikost okna
// obeh tokov, --dotik vklopi dotik, --mobilno mobilni pogled (meta viewport). Brez njih ostane 1280×800 in 360×740.
const ZASLON = (() => {
  const m = /^(\d{3,4})x(\d{3,4})$/.exec(arg("--zaslon") || "");
  return m ? { width: Number(m[1]), height: Number(m[2]) } : null;
})();
if (arg("--zaslon") && !ZASLON) throw new Error("--zaslon: npr. 390x844");
const DOTIK = args.includes("--dotik");
const MOBILNO = args.includes("--mobilno");
// --tema temna: sistemska temna tema (privzeti način videza je »system«, public/theme.js).
const TEMNA = arg("--tema") === "temna";
// --meritve: ob vsakem posnetku zapiše v <posnetki>/meritve.jsonl premajhne cilje za dotik, odrezano besedilo in
// kršitve axe-core (če je nameščen). To so opombe za pregled, ne napake: izhod testa se zaradi njih ne spremeni.
const MERITVE = args.includes("--meritve") && SHOTS;
let AXE = null;
if (MERITVE) {
  try {
    AXE = fs.readFileSync(require.resolve("axe-core/axe.min.js"), "utf8");
  } catch {}
}
const T0 = Date.now();

const problems = []; // { where, what }
const notes = [];
const opozorila = []; // { where, what }: ne podrejo izida (pomešan jezik, dokler JEZIK_STROGO ni true)
let shotN = 0;
const problem = (where, what) => {
  const key = `${where}|${what}`;
  if (!problems.some((p) => `${p.where}|${p.what}` === key)) problems.push({ where, what });
};

// ---------- strežnik ----------
const freePort = () =>
  new Promise((resolve, reject) => {
    const s = net.createServer();
    s.listen(0, () => {
      const { port } = s.address();
      s.close(() => resolve(port));
    });
    s.on("error", reject);
  });

const servers = [];
async function startServer(extraEnv = {}) {
  const port = await freePort();
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-preveri-"));
  const env = {
    ...process.env,
    PORT: String(port),
    EVKLID_MOCK: "1",
    EVKLID_SKRCI: "1", // skrčene datoteke JS kot na produkciji (server/jedro/skrci.js)
    EVKLID_MOCK_DELAY_MS: "0",
    EVKLID_NEWS: "0",
    EVKLID_DB: path.join(dir, "t.db"),
    EVKLID_PASSWORD: "",
    ANTHROPIC_API_KEY: "",
    RESEND_API_KEY: "",
    STRIPE_SECRET_KEY: "",
    ...extraEnv,
  };
  const log = [];
  const srv = spawn(process.execPath, ["--disable-warning=ExperimentalWarning", "server/index.js"], { cwd: ROOT, env, stdio: ["ignore", "pipe", "pipe"] });
  srv.stdout.on("data", (d) => log.push(String(d)));
  srv.stderr.on("data", (d) => log.push(String(d)));
  const base = `http://localhost:${port}`;
  servers.push({ srv, dir });
  for (let i = 0; i < 100; i++) {
    try {
      if ((await fetch(base + "/healthz")).ok) return { base, db: env.EVKLID_DB, log };
    } catch {}
    await new Promise((r) => setTimeout(r, 100));
  }
  throw new Error(`strežnik se ni zagnal:\n${log.join("")}`);
}
function stopServers() {
  for (const { srv, dir } of servers) {
    srv.kill();
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

// ---------- pravilni in napačni odgovori iz baze (koda za preverjanje je ista kot na strežniku) ----------
let checkAnswer;
let sqlite;
function taskAnswer(dbPath, taskId) {
  const db = new sqlite.DatabaseSync(dbPath, { readOnly: true });
  try {
    const row = db.prepare("SELECT payload FROM tasks WHERE id = ?").get(Number(taskId));
    return row ? JSON.parse(row.payload).answer : null;
  } finally {
    db.close();
  }
}
// Id naloge, ki je zdaj prikazana (app.js renderTask: data-task-id na kartici naloge). Iz zaslona in ne iz odgovorov
// strežnika: zahteva v ozadju ali odgovor, prebran za izrisom, bi sicer dal id druge naloge. Z »prev« počaka na novo
// nalogo; vrne null, če je namesto nje prikazan konec (#practice .result).
async function shownTaskId(p, prev = null) {
  const h = await p.waitForFunction((old) => {
    if (old && document.querySelector("#practice .result")) return { id: null };
    const id = document.querySelector("#practice .card.task[data-task-id]")?.dataset.taskId;
    return id && id !== old ? { id } : null;
  }, prev, { timeout: 5000 }).catch(() => null);
  if (!h) throw new Error(prev ? "nova naloga se ni prikazala" : "ne najdem id prikazane naloge");
  return (await h.jsonValue()).id;
}
function answersFor(a) {
  const round = (v, d) => (d == null ? String(v) : (Math.round(v * 10 ** d + 1e-9) / 10 ** d).toFixed(d));
  let right = [];
  let wrong = [];
  if (a.type === "number") {
    const u = a.unit ? ` ${a.unit}` : "";
    const s = round(a.value, a.decimals);
    right = [s.replace(".", ",") + u, s + u, String(a.value).replace(".", ",") + u];
    wrong = [round(a.value * 3 + 17, a.decimals).replace(".", ",") + u, `${Math.round(a.value) + 101}${u}`];
  } else if (a.type === "fraction") {
    right = [`${a.num}/${a.den}`];
    wrong = [`${a.num + 1}/${a.den + 3}`, `${a.num * 5 + 2}/${a.den}`];
  } else if (a.type === "choice") {
    right = [String(a.index)];
    wrong = [String(a.index === 0 ? 1 : 0)];
  } else if (a.type === "coefficients") {
    right = [a.values.join(", ")];
    wrong = [a.values.map((v, i) => v + i + 1).join(", "), a.values.map((v, i) => (i ? v : v + 1)).join(", ")];
  }
  return {
    right: right.find((x) => checkAnswer(a, x).kind === "correct"),
    wrong: wrong.find((x) => checkAnswer(a, x).kind === "wrong"),
  };
}

// ---------- brskalnik ----------
let KEYS = [];
let NEIZRISANO = null; // scripts/vsebina/popis-formul.js neizrisanoVDom (iskanje neizrisane matematike na zaslonu)
async function newPage(browser, phone, label, base) {
  const ctx = await browser.newContext({
    viewport: ZASLON || (phone ? { width: 360, height: 740 } : { width: 1280, height: 800 }),
    hasTouch: phone || DOTIK,
    ...(FIREFOX ? {} : { isMobile: phone || MOBILNO }),
    colorScheme: TEMNA ? "dark" : "light",
    deviceScaleFactor: 1,
    // WebKit na telefonu: iPhone 13 (zaslon, dotik, uporabniški niz Safarija); posnetki ostanejo v merilu 1.
    // Z --zaslon (matrika naprav, K-12) pa velja izbrani zaslon; iPhonov uporabniški niz samo z --mobilno (iPad je brez).
    ...(phone && WEBKIT && !ZASLON ? { ...playwright.devices["iPhone 13"], deviceScaleFactor: 1 } : {}),
    ...(WEBKIT && ZASLON && MOBILNO ? { userAgent: playwright.devices["iPhone 13"].userAgent } : {}),
    ...NAPRAVA[JEZIK],
    reducedMotion: "reduce",
    serviceWorkers: "block",
  });
  const p = await ctx.newPage();
  p.label = label;
  p.where = "zagon";
  p.base = base;
  p.allow = []; // pričakovani odgovori ≥ 400 (npr. napačno geslo)
  p.on("pageerror", (e) => problem(`${label} ${p.where}`, `napaka strani: ${String(e.message).split("\n")[0].slice(0, 160)}`));
  p.on("console", (m) => {
    if (m.type() !== "error") return;
    const txt = m.text();
    if (/Failed to load resource/.test(txt)) return; // zabeleži že odgovor ≥ 400
    // WebKit ne pozna ključa interactive-widget v <meta name="viewport"> (index.html) in ga prezre. Ključ potrebuje Chrome
    // na Androidu (tipkovnica skrči vsebino), zato ostane; to sporočilo ni napaka aplikacije (nočna matrika, 4. 12. 2026).
    if (WEBKIT && /^Viewport argument key "interactive-widget" not recognized and ignored\.?$/.test(txt)) return;
    problem(`${label} ${p.where}`, `konzola: ${txt.slice(0, 160)}`);
  });
  p.on("requestfailed", (r) => {
    const why = r.failure()?.errorText || "";
    if (/ERR_ABORTED|cancelled|NS_BINDING_ABORTED/i.test(why)) return; // prekinjeno ob menjavi strani ali pretoku (Chromium, WebKit »Load request cancelled«, Firefox)
    problem(`${label} ${p.where}`, `zahteva ni uspela: ${r.method()} ${r.url().replace(base, "")} (${why})`);
  });
  p.on("response", (r) => {
    if (r.status() < 400) return;
    const u = r.url().replace(base, "");
    if (p.allow.some((re) => re.test(`${r.status()} ${u}`))) return;
    problem(`${label} ${p.where}`, `HTTP ${r.status()} ${r.request().method()} ${u}`);
  });
  p.on("dialog", (d) => d.accept().catch(() => {}));
  p.on("crash", () => problem(`${label} ${p.where}`, "stran se je sesula (crash)"));
  // Tipka Nazaj ali zgodovina ne sme odpeljati iz aplikacije (npr. na about:blank).
  p.on("framenavigated", (f) => {
    if (f === p.mainFrame() && !f.url().startsWith(base) && !p.mayLeave) problem(`${label} ${p.where}`, `stran je zapustila aplikacijo: ${f.url()}`);
  });
  await p.addInitScript(PAGE_HOOKS);
  return p;
}

// V strani: id zadnje prikazane naloge (za pravilen/napačen odgovor iz baze) in pospešena ura iger
// (window.__fastGames: vsak okvir izriše 10 korakov po 50 ms, core.js pa čas igre še pospeši 8×, da se igra konča tudi na počasnem stroju).
function PAGE_HOOKS() {
  try {
    if (sessionStorage.getItem("__brezPosnetka")) {
      sessionStorage.removeItem("__brezPosnetka");
      localStorage.removeItem("evklid.zadnji-posnetek");
    }
    const patch = sessionStorage.getItem("__zadnjiZaslon");
    if (patch) {
      sessionStorage.removeItem("__zadnjiZaslon");
      localStorage.setItem("evklid.zadnji-zaslon", JSON.stringify({ ...JSON.parse(localStorage.getItem("evklid.zadnji-zaslon")), ...JSON.parse(patch) }));
    }
  } catch {}
  // Odprtje na zadnjem zaslonu (public/zacetek.js): štejemo, kolikokrat je bila v prvih sekundah vidna Učna pot.
  window.__potVidna = 0;
  const potT0 = Date.now();
  const potTimer = setInterval(() => {
    const el = document.getElementById("view-path");
    // Šteje šele z naloženim style.css (do takrat brskalnik ne riše, slog pa Učno pot skrije).
    // Med zagonom se pravi pogled pripravi neviden pod posnetkom zadnjega zaslona (visibility: hidden): to ni utrip.
    if (el && !el.hasAttribute("data-posnetek") && el.offsetParent !== null && getComputedStyle(el).visibility !== "hidden" && [...document.styleSheets].some((x) => /\/style\.css/.test(x.href || ""))) window.__potVidna++;
    if (Date.now() - potT0 > 6000) clearInterval(potTimer);
  }, 10);
  // Hiter zagon (public/zacetek.js): čas od začetka nalaganja do prvega izrisa z vsebino pogleda (posnetek zadnjega
  // zaslona ali pravi pogled; okostje ne šteje), in število izrisov z lupino brez vsebine.
  const zagon = (window.__zagon = { vsebina: null, posnetek: null, okostje: null, prazno: 0 });
  const zagonTick = () => {
    const now = performance.now();
    if (document.body && [...document.styleSheets].some((x) => /\/style\.css/.test(x.href || ""))) {
      const shot = document.querySelector("main[data-posnetek]");
      if (shot && zagon.posnetek == null && !shot.classList.contains("zagon-okostje")) zagon.posnetek = now;
      if (shot && zagon.okostje == null && shot.classList.contains("zagon-okostje")) zagon.okostje = now;
      const full = [...document.querySelectorAll("main.view")].some((v) => !v.hidden && v.offsetHeight > 40 && getComputedStyle(v).visibility !== "hidden" && (v.innerText || "").trim().length > 20);
      if (full && zagon.vsebina == null) zagon.vsebina = now;
      if (!full && document.querySelector(".topbar, #tabbar")?.offsetHeight) zagon.prazno++;
    }
    if (now < 8000) requestAnimationFrame(zagonTick);
  };
  requestAnimationFrame(zagonTick);
  // Neobravnavane zavrnitve aplikacija pokaže le kot obvestilo; tukaj jih zabeležimo kot napako.
  addEventListener("unhandledrejection", (e) => console.error(`neobravnavana zavrnitev: ${e.reason?.message || e.reason}`));
  const raf = window.requestAnimationFrame.bind(window);
  const caf = window.cancelAnimationFrame.bind(window);
  const pending = new Map();
  let seq = 0;
  let fake = 0;
  let scheduled = false;
  const flush = () => {
    scheduled = false;
    fake = Math.max(fake, performance.now());
    for (let i = 0; i < 10 && pending.size; i++) {
      const cbs = [...pending.values()];
      pending.clear();
      fake += 50;
      for (const cb of cbs) cb(fake);
    }
    if (pending.size && !scheduled) (scheduled = true), raf(flush);
  };
  window.requestAnimationFrame = (cb) => {
    if (!window.__fastGames) return raf(cb);
    const id = -++seq;
    pending.set(id, cb);
    if (!scheduled) (scheduled = true), raf(flush);
    return id;
  };
  window.cancelAnimationFrame = (id) => (id < 0 ? pending.delete(id) : caf(id));
}

// Stanje zaslona: vodoravno drsenje in vidni neprevedeni ključi; posnetek.
async function screen(p, name) {
  p.where = name;
  await settle(p);
  const r = await p
    .evaluate((keys) => {
      const set = new Set(keys);
      const vis = (el) => !!(el.offsetParent || el.getClientRects().length) && getComputedStyle(el).visibility !== "hidden";
      const texts = [document.body.innerText];
      for (const el of document.querySelectorAll("[placeholder],[aria-label],[title]")) {
        if (!vis(el)) continue;
        for (const a of ["placeholder", "aria-label", "title"]) if (el.getAttribute(a)) texts.push(el.getAttribute(a));
      }
      const raw = new Set();
      for (const t of texts) for (const m of t.matchAll(/\b[a-z]+\.[a-zA-Z]+(\.[a-zA-Z]+)*\b/g)) if (set.has(m[0])) raw.add(m[0]);
      const over = Math.max(document.documentElement.scrollWidth, document.body.scrollWidth) - innerWidth;
      // V aplikaciji drsi samo odprt pogled, nikoli cela stran: sicer jo scrollIntoView premakne in spodnja vrstica
      // obvisi sredi zaslona (j 2026-11-04, skrit napis na dnu Nastavitev).
      const down = document.querySelector("#tabbar") ? document.documentElement.scrollHeight - innerHeight : 0;
      // Mali navpični drsnik s puščicama ▲▼ ob vrstici (j 2026-11-04: »never use scrollbars like that again«).
      const mini = [...document.querySelectorAll("body *")]
        .filter((el) => !/^(TEXTAREA|INPUT|SELECT)$/.test(el.nodeName) && el.clientHeight > 0 && el.clientHeight < 80 && el.scrollHeight > el.clientHeight + 1 && /auto|scroll/.test(getComputedStyle(el).overflowY) && getComputedStyle(el).scrollbarWidth !== "none" && vis(el))
        .map((el) => `${el.nodeName.toLowerCase()}.${[...el.classList].join(".")}`);
      return { raw: [...raw], over, down, mini: [...new Set(mini)] };
    }, KEYS)
    .catch((e) => ({ raw: [], over: 0, err: e.message }));
  if (r.err) problem(`${p.label} ${name}`, `ni mogoče pregledati: ${r.err.slice(0, 120)}`);
  if (r.over > 1) problem(`${p.label} ${name}`, `vodoravno drsenje za ${r.over} px`);
  if (r.down > 1) problem(`${p.label} ${name}`, `cela stran je za ${r.down} px višja od zaslona (drsi stran namesto pogleda)`);
  if (r.raw.length) problem(`${p.label} ${name}`, `neprevedeni ključi: ${r.raw.join(", ")}`);
  if (r.mini?.length) problem(`${p.label} ${name}`, `mali navpični drsnik (▲▼) v: ${r.mini.slice(0, 5).join(", ")} (docs/oblikovanje.md)`);
  // Neizrisana matematika (N-07, j 25. 11. 2026: vsa matematika v KaTeX): napaka izrisa, surov LaTeX ali $…$ zunaj formul.
  // V kalkulatorju (lastnik je druga seja, CLAUDE.md) samo opozorilo za register AUDIT.
  for (const z of NEIZRISANO ? await p.evaluate(NEIZRISANO).catch(() => []) : []) {
    const what = `neizrisana matematika (${z.vrsta}) v ${z.kje}: »${z.odlomek}«`;
    if (z.kalk) opozorila.push({ where: `${p.label} ${name}`, what: `${what} – za register AUDIT (kalkulator)` });
    else problem(`${p.label} ${name}`, what);
  }
  const pokrito = await bubbleCovers(p);
  if (pokrito.length) problem(`${p.label} ${name}`, `mehurček inštruktorja prekriva: ${pokrito.join(", ")}`);
  const obvestilo = await toastCovers(p);
  if (obvestilo.length) problem(`${p.label} ${name}`, `obvestilo prekriva: ${obvestilo.join(", ")}`);
  if (SHOTS) {
    const file = path.join(SHOTS, `${String(++shotN).padStart(3, "0")}-${p.label}-${name}.png`.replace(/[^\w.\-]+/g, "_"));
    await p.screenshot({ path: file }).catch(() => {});
    if (MERITVE) await meritve(p, path.basename(file, ".png"));
  }
}
// Meritve za zunanji pregled (scripts/posnetki-naprave.cjs). To so kandidati za ročni pregled, ne napake:
// - cilji pod 24 × 24 px brez izjem WCAG 2.2 (2.5.8): izjema za razmik (krog s premerom 24 px okoli cilja ne seka
//   kroga drugega cilja) in za cilje v vrstici besedila; dokončno sodbo da axe-core (pravilo target-size, wcag22aa);
// - na dotik (--dotik) cilji pod 40 px (docs/pregled.md: »touch targets ≥ 40 px«), štetje različnih elementov;
// - besedilo, ki ga rob odreže (overflow hidden/clip, brez tropičja), brez .sr-only in brez namenoma drsnih vrstic;
// - kršitve axe-core (wcag2a, wcag21a, wcag2aa, wcag21aa, wcag22aa), če je axe-core nameščen.
async function meritve(p, posnetek) {
  const m = await p
    .evaluate((dotik) => {
      const vis = (el) => {
        const r = el.getBoundingClientRect();
        return r.width > 2 && r.height > 2 && r.bottom > 0 && r.right > 0 && r.top < innerHeight && r.left < innerWidth && getComputedStyle(el).visibility !== "hidden" && !el.closest("[hidden],[inert],[aria-hidden=true],.sr-only");
      };
      const ime = (el) => `${el.nodeName.toLowerCase()}${el.id ? "#" + el.id : el.classList[0] ? "." + el.classList[0] : ""}${(el.getAttribute("aria-label") || el.innerText || "").trim() ? ` »${(el.getAttribute("aria-label") || el.innerText).trim().slice(0, 24)}«` : ""}`;
      const cilji = [...document.querySelectorAll("button, a[href], input:not([type=hidden]), select, [role=button], [role=tab], [role=switch]")].filter(vis);
      const sredisca = cilji.map((el) => {
        const r = el.getBoundingClientRect();
        return { el, x: r.left + r.width / 2, y: r.top + r.height / 2, r };
      });
      // Cilj v vrstici besedila (povezava v stavku): izjema 2.5.8.
      const vBesedilu = (el) => getComputedStyle(el).display === "inline" && [...(el.parentElement?.childNodes || [])].some((n) => n.nodeType === 3 && n.textContent.trim());
      const pod24 = [];
      const pod40 = [];
      for (const c of sredisca) {
        const { el, r } = c;
        if (el.matches("input[type=checkbox], input[type=radio]") && el.closest("label")) continue; // cilj je oznaka
        if (r.width < 24 || r.height < 24) {
          if (vBesedilu(el)) continue;
          // Izjema za razmik: krog s premerom 24 px okoli središča ne seka kroga (24 px) nobenega drugega cilja pod 24 px.
          const majhen = (d) => d.r.width < 24 || d.r.height < 24;
          const blizu = sredisca.some((d) => d !== c && !d.el.contains(el) && !el.contains(d.el) && Math.hypot(d.x - c.x, d.y - c.y) < (majhen(d) ? 24 : 12 + Math.min(d.r.width, d.r.height) / 2));
          if (blizu) pod24.push(`${ime(el)} ${Math.round(r.width)}×${Math.round(r.height)}`);
        } else if (dotik && (r.width < 40 || r.height < 40)) pod40.push(ime(el));
      }
      const odrezano = [];
      for (const el of document.querySelectorAll("body *")) {
        if (el.children.length || !vis(el) || !(el.textContent || "").trim()) continue;
        const cs = getComputedStyle(el);
        if (!/hidden|clip/.test(cs.overflowX) || cs.textOverflow === "ellipsis" || cs.webkitLineClamp !== "none") continue;
        if (el.scrollWidth > el.clientWidth + 2) odrezano.push(ime(el));
      }
      return { cilji: cilji.length, pod24: [...new Set(pod24)].slice(0, 15), pod40: [...new Set(pod40)], odrezano: [...new Set(odrezano)].slice(0, 10) };
    }, DOTIK || p.label === "tel")
    .catch((e) => ({ napaka: e.message.slice(0, 120) }));
  if (AXE) {
    m.axe = await p
      .evaluate(async (src) => {
        if (!window.axe) (0, eval)(src);
        const r = await window.axe.run(document, { runOnly: { type: "tag", values: ["wcag2a", "wcag21a", "wcag2aa", "wcag21aa", "wcag22aa"] }, resultTypes: ["violations"] });
        // K-11 (WCAG 2.2 AA): vsa mesta (do 10) in pri kontrastu barvi in razmerje, da poročilo pove, kaj popraviti.
        return r.violations.map((v) => ({
          id: v.id,
          vpliv: v.impact,
          n: v.nodes.length,
          primer: v.nodes[0]?.target?.join(" "),
          mesta: v.nodes.slice(0, 10).map((x) => x.target?.join(" ")),
          ...(v.id === "color-contrast" ? { kontrast: v.nodes.slice(0, 10).map((x) => { const d = x.any?.[0]?.data; return d ? `${d.fgColor} na ${d.bgColor}: ${d.contrastRatio} (potrebno ${d.expectedContrastRatio})` : null; }) } : {}),
        }));
      }, AXE)
      .catch((e) => [{ id: "axe-napaka", primer: e.message.slice(0, 120) }]);
  }
  fs.appendFileSync(path.join(SHOTS, "meritve.jsonl"), JSON.stringify({ posnetek, sirina: p.viewportSize().width, axeTekel: !!AXE, ...m }) + "\n");
}
// Mehurček inštruktorja (public/okna.js) ne sme prekriti gumba, povezave ali polja (primerjava z Astro 24. 11. 2026:
// prekrit X na pasu, gumb za pripenjanje v poskusu). Mesto popravi v 400 ms po menjavi pogleda, zato počakamo.
async function bubbleCovers(p) {
  // Najprej počakamo (mesto in »umaknjen« se popravita v 400 ms), šele nato preverimo vidnost.
  if (!(await p.locator("#chat-bubble:not([hidden])").count().catch(() => 0))) return [];
  await p.waitForTimeout(500);
  return p
    .evaluate(() => {
      const b = document.querySelector("#chat-bubble");
      // Med vlečenjem (tudi magnet na X) je mehurček pod prstom namenoma kjerkoli.
      if (!b || b.hidden || ["umaknjen", "scrolling", "dragging", "magnet", "show-x"].some((c) => b.classList.contains(c))) return [];
      const r = b.querySelector(".cb-main").getBoundingClientRect();
      const sel = "button, a[href], input:not([type=hidden]), select, textarea, [role=button], [role=switch], .sc-empty p";
      const out = [];
      for (const el of document.querySelectorAll(sel)) {
        if (b.contains(el) || el.closest(".cb-drop, [hidden], [inert]")) continue;
        const s = el.getBoundingClientRect();
        if (!s.width || !s.height || getComputedStyle(el).visibility === "hidden") continue;
        // Prekrivanje vsaj 6 × 6 px, mehurček je tam na vrhu (meni z višjim z-index ga prekrije, to je v redu),
        // element pa je takoj pod njim (ne pod drugim oknom).
        const x0 = Math.max(r.left, s.left), x1 = Math.min(r.right, s.right), y0 = Math.max(r.top, s.top), y1 = Math.min(r.bottom, s.bottom);
        if (x1 - x0 < 6 || y1 - y0 < 6) continue;
        const sloji = document.elementsFromPoint((x0 + x1) / 2, (y0 + y1) / 2);
        if (!sloji.length || !b.contains(sloji[0])) continue;
        const pod = sloji.find((e) => !b.contains(e));
        if (pod && !el.contains(pod) && !pod.contains(el)) continue;
        out.push(`${el.nodeName.toLowerCase()}${el.className && typeof el.className === "string" ? "." + el.className.trim().split(/\s+/).slice(0, 2).join(".") : ""}${el.getAttribute("aria-label") ? ` »${el.getAttribute("aria-label").slice(0, 30)}«` : ""}`);
      }
      return [...new Set(out)].slice(0, 4);
    })
    .catch(() => []);
}
// Obvestilo (#toast, UX PR 1): ne sme prekriti polja, gumba ali površine data-ne-prekrij. Tapi gredo skozenj
// (pointer-events: none), zato elementsFromPoint ne pomaga: šteje presek pravokotnikov z vidnimi kontrolniki.
async function toastCovers(p) {
  return p
    .evaluate(() => {
      const t = document.querySelector("#toast");
      if (!t || t.hidden || !t.getClientRects().length) return [];
      const r = t.getBoundingClientRect();
      const sel = "main.view:not([hidden]) :is(button, a[href], input:not([type=hidden]), select, textarea, [role=button], [role=switch]), [data-ne-prekrij]";
      // Šteje samo vidni del: kar je odrinjeno pod glavo, odreže rob pogleda (main.view).
      const vidni = (el) => {
        const s = el.getBoundingClientRect();
        const v = (el.closest(".okno") || el.closest("main.view"))?.getBoundingClientRect();
        return v ? { left: s.left, right: s.right, top: Math.max(s.top, v.top), bottom: Math.min(s.bottom, v.bottom) } : s;
      };
      return [...new Set([...document.querySelectorAll(sel)]
        // Tudi v oknih in spodnjem listu: obvestilo je nad njimi (--z-okno < --z-obvestilo).
        .filter((el) => !el.closest("[hidden], [inert]") && el.checkVisibility())
        .filter((el) => {
          const s = vidni(el);
          return Math.min(r.right, s.right) - Math.max(r.left, s.left) >= 6 && Math.min(r.bottom, s.bottom) - Math.max(r.top, s.top) >= 6;
        })
        .map((el) => `${el.nodeName.toLowerCase()}${el.id ? "#" + el.id : ""}`))].slice(0, 4);
    })
    .catch(() => []);
}
// Počaka, da se zahteve umirijo (brez fiksnih dolgih čakanj).
async function settle(p, ms = 150) {
  await p.waitForLoadState("networkidle", { timeout: 3000 }).catch(() => {});
  await p.waitForTimeout(ms);
}

// Korak: napaka v enem koraku ne ustavi pregleda, zabeleži se z imenom koraka.
// Trajanje korakov (izpis na koncu): za razdelitev CI na dele, ki trajajo približno enako dolgo.
const casiKorakov = [];
async function step(p, name, fn) {
  p.where = name;
  const t0 = Date.now();
  try {
    await fn();
  } catch (e) {
    const at = await p
      .evaluate(() => `${[...document.querySelectorAll("main.view")].find((v) => !v.hidden)?.id || "brez pogleda"} ${document.body.className}`.trim())
      .catch(() => "?");
    problem(`${p.label} ${name}`, `korak ni uspel: ${String(e.message).split("\n")[0].slice(0, 200)} [${at}]`);
    if (SHOTS) await p.screenshot({ path: path.join(SHOTS, `NAPAKA-${p.label}-${name}.png`.replace(/[^\w.\-]+/g, "_")) }).catch(() => {});
    if (SHOTS) fs.writeFileSync(path.join(SHOTS, `NAPAKA-${p.label}-${name}.html`.replace(/[^\w.\-]+/g, "_")), await p.content().catch(() => ""));
  } finally {
    casiKorakov.push([`${p.label} ${name}`, Date.now() - t0]);
  }
}
const visible = (p, sel) => p.locator(sel).filter({ visible: true }).first();
// Čestitka ob novi ravni XP (public/napredek/xp-fx.js) prekrije zaslon, dokler je učenec ne zapre.
async function closeLevelUp(p) {
  if (!(await p.locator(".xp-cele").isVisible().catch(() => false))) return false;
  await screen(p, "nova-raven").catch(() => {});
  await p.locator(".xp-cele button").click({ timeout: 3000 });
  return true;
}
async function click(p, sel, opts = {}) {
  await closeLevelUp(p);
  try {
    await visible(p, sel).click({ timeout: opts.timeout ?? 5000 });
  } catch (e) {
    // Čestitka se je odprla med klikom (pride malo za animacijo XP): zapri in klikni znova.
    if (!(await closeLevelUp(p))) throw e;
    await visible(p, sel).click({ timeout: opts.timeout ?? 5000 });
  }
  await settle(p, opts.wait ?? 100);
}
async function expectVisible(p, sel, what, timeout = 5000) {
  await visible(p, sel).waitFor({ state: "visible", timeout }).catch(() => {
    throw new Error(`ni vidno: ${what || sel}`);
  });
}
// Telefon: na zaslonih za branje (klepet, tema, lekcija, kalkulator) se spodnja vrstica umakne (touch.css);
// kolešček ali poteg navzgor po vsebini jo pokaže (app.js). Ob fokusu v polju (tipkovnica) se ne pokaže.
async function revealBar(p) {
  const bar = p.locator("#tabbar");
  if ((await bar.isVisible()) || !(await bar.evaluate((b) => getComputedStyle(b).position === "fixed"))) return;
  await p.evaluate(() => {
    document.activeElement?.blur();
    document.body.dispatchEvent(new WheelEvent("wheel", { deltaY: -200, bubbles: true }));
  });
  await bar.waitFor({ state: "visible", timeout: 2000 }).catch(() => {
    throw new Error("spodnja vrstica se ob drsenju gor ne pokaže");
  });
}
async function barTab(p, view, opts) {
  await revealBar(p);
  return click(p, `#tabbar .tab[data-view="${view}"]`, opts);
}
// Učbenik, Laboratorij in 3D svet so zavihki pogleda »Uči se« (public/ucenje/uci-se.js).
const UCI_TABS = ["textbook", "lab", "3d"];
async function tab(p, view) {
  if (UCI_TABS.includes(view)) {
    await tab(p, "uci");
    const seg = p.locator(`#view-uci [data-uci-tab="${view}"]`);
    // Na telefonu se preklopnik v odprti lekciji ali poskusu umakne: najprej nazaj na seznam.
    if (!(await seg.isVisible())) await click(p, "#view-uci .uci-pane:not([hidden]) :is(.tb-back, [data-lab-back])", { wait: 200 });
    return click(p, `#view-uci [data-uci-tab="${view}"]`, { wait: 200 });
  }
  // Računalnik: zgornja vrstica; telefon: spodnja vrstica ali »Jaz« → seznam.
  const top = p.locator(`.topbar .tab[data-view="${view}"]`);
  if (await top.isVisible()) return click(p, `.topbar .tab[data-view="${view}"]`);
  // Računalnik: pogledi pod »Jaz« (data-pod-jaz) so na seznamu v »Jaz«.
  if (view !== "me" && (await p.locator('.topbar .tab[data-view="me"]').isVisible())) {
    await click(p, '.topbar .tab[data-view="me"]');
    return click(p, `#view-me [data-go="${view}"]`);
  }
  await revealBar(p);
  const bottom = p.locator(`#tabbar .tab[data-view="${view}"]`);
  if (await bottom.isVisible()) return click(p, `#tabbar .tab[data-view="${view}"]`);
  await barTab(p, "me");
  await click(p, `#view-me [data-go="${view}"]`);
}
const currentMain = (p) => p.evaluate(() => [...document.querySelectorAll("main.view:not(.in-okno)")].find((v) => !v.hidden)?.id || "");
// V »Uči se« šteje viden zavihek (view-textbook, view-lab, view-3d).
const currentView = (p) =>
  p.evaluate(() => {
    const v = [...document.querySelectorAll("main.view:not(.in-okno)")].find((x) => !x.hidden);
    return (v?.id === "view-uci" ? [...v.querySelectorAll(".uci-pane")].find((x) => !x.hidden)?.id : v?.id) || "";
  });

// Klobuk zgoraj levo: »Nadaljuj z učenjem« (public/profil/quick-start.js). Nazaj zapre meni, vrstica odpre temo.
async function quickStart(p) {
  await tab(p, "path");
  await click(p, ".topbar .brand", { wait: 300 });
  await expectVisible(p, '#quick-pop .qs-row[data-act="new"]', "»Nadaljuj« pod klobukom");
  if ((await p.locator("#quick-pop .qs-row").count()) < 2) throw new Error("pod klobukom manjka današnji trening");
  await screen(p, "nadaljuj-meni");
  await p.goBack();
  await settle(p, 200);
  if (await p.locator("#quick-pop").isVisible()) throw new Error("tipka Nazaj ne zapre menija pod klobukom");
  await click(p, ".topbar .brand", { wait: 300 });
  await click(p, '#quick-pop .qs-row[data-act="new"]', { wait: 500 });
  if ((await currentView(p)) !== "view-topic") throw new Error("»Nadaljuj« ne odpre teme");
  await screen(p, "nadaljuj-tema");
  // Na telefonu plošča za vnos prekrije spodnjo vrstico: nazaj s tipko Nazaj.
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-path") throw new Error("tipka Nazaj po »Nadaljuj« ne vodi na učno pot");
}

// Koraki (posamezni zasloni): scripts/preverjanje/aplikacija-koraki.cjs.
const {
  closeTour, onboard, intro, practiceTopic, textbook, chat, calculator, oknaVsi, okna, razdelilnik, competition, contest, examsView, games, lab,
  views, odpriSkupino, settingsChange, nastavitveTelefon, schedule, scan, subjectSwitch, profileMenu, league, flashcards, feedback,
} = require("./preverjanje/aplikacija-koraki.cjs")({
  expectVisible, screen, click, settle, currentView, tab, closeLevelUp, shownTaskId, taskAnswer, answersFor, notes, currentMain, step, visible,
});

// Scenariji (računalnik, telefon, računi, tuj jezik): scripts/preverjanje/aplikacija-scenariji.cjs.
const {
  desktop, phone, accounts, tujJezik,
} = require("./preverjanje/aplikacija-scenariji.cjs")({
  newPage, step, onboard, practiceTopic, intro, click, expectVisible, screen, quickStart, subjectSwitch, currentView, tab, textbook, chat,
  calculator, lab, okna, razdelilnik, oknaVsi, competition, contest, examsView, games, views, feedback, settingsChange, league, flashcards, schedule,
  scan, settle, odpriSkupino, closeTour, profileMenu, problem, UCI_TABS, barTab, nastavitveTelefon, currentMain, revealBar, notes, JEZIK_STROGO,
  opozorila, JEZIK,
});

(async () => {
  checkAnswer = (await import(pathToFileURL(path.join(ROOT, "server/practice/check.js")))).checkAnswer;
  process.removeAllListeners("warning");
  sqlite = require("node:sqlite");
  KEYS = Object.keys((await import(pathToFileURL(path.join(ROOT, "public/i18n/sl.js")))).default);
  NEIZRISANO = (await import(pathToFileURL(path.join(ROOT, "scripts", "vsebina", "popis-formul.js")))).neizrisanoVDom;
  if (SHOTS) fs.mkdirSync(SHOTS, { recursive: true });
  if (!["chromium", "webkit", "firefox"].includes(BRSKALNIK)) throw new Error(`--brskalnik: chromium, webkit ali firefox (ne »${BRSKALNIK}«)`);
  // Firefox v Playwrightu nima mobilnega pogleda: brez --zaslon le del za računalnik (sicer bi telefon tekel brez isMobile).
  if (FIREFOX && (MOBILNO || (!ZASLON && ONLY !== "racunalnik"))) throw new Error("--brskalnik firefox: brez mobilnega pogleda (--mobilno, telefon brez --zaslon); uporabi --samo racunalnik ali --zaslon");
  if (!NAPRAVA[JEZIK]) throw new Error(`--jezik: ${Object.keys(NAPRAVA).join(", ")} (ne »${JEZIK}«)`);
  if (JEZIK !== "sl" && ONLY === "racuni") throw new Error("--jezik: računi se preverjajo samo v slovenščini");
  // Z --zaslon (scripts/posnetki-naprave.cjs) teče Chromium v slovenščini: sicer polje za datum kaže mm/dd/llll
  // in zunanji recenzent to prijavi kot napako lokalizacije (pregled 3, PR #1079). Brez --zaslon kot prej.
  const browser = await playwright[BRSKALNIK].launch(ZASLON && BRSKALNIK === "chromium" ? { args: ["--lang=sl-SI"] } : {});
  try {
    if (ONLY && !["racunalnik", "racunalnik-1", "racunalnik-2", "telefon", "racuni"].includes(ONLY)) throw new Error(`--samo: racunalnik, racunalnik-1, racunalnik-2, telefon ali racuni (ne »${ONLY}«)`);
    const app = ONLY === "racuni" ? null : await startServer(); // del »racuni« ima samo svoj strežnik
    if (JEZIK !== "sl") {
      if (!ONLY || ONLY === "racunalnik") await tujJezik(browser, app, false);
      if (!ONLY || ONLY === "telefon") await tujJezik(browser, app, true);
    }
    if (JEZIK === "sl" && (!ONLY || ONLY === "racunalnik")) await desktop(browser, app);
    if (JEZIK === "sl" && ONLY === "racunalnik-1") await desktop(browser, app, 1);
    if (JEZIK === "sl" && ONLY === "racunalnik-2") await desktop(browser, app, 2);
    if (JEZIK === "sl" && ONLY === "telefon") {
      // Samo telefon (CI ga zažene hkrati z računalnikom): prvi profil, ki ga sicer ustvari del »računalnik«.
      const p = await newPage(browser, false, "pc", app.base);
      p.db = app.db;
      await p.goto(app.base + "/");
      await step(p, "uvod-OS", () => onboard(p, "Ana", ["OSNOVNA_SOLA", "8. razred"]));
      await p.context().close();
    }
    if (JEZIK === "sl" && (!ONLY || ONLY === "telefon")) await phone(browser, app);
    if (JEZIK === "sl" && ACCOUNTS && (!ONLY || ONLY === "racuni")) {
      const acc = await startServer({ EVKLID_ACCOUNTS: "1" });
      await accounts(browser, acc);
      const bad = acc.log.join("").split("\n").filter((l) => /napaka|Error|TypeError/.test(l) && !/\[evklid\] 4\d\d /.test(l));
      bad.forEach((l) => problem("strežnik (računi)", l.slice(0, 200)));
    }
    const bad = (app?.log || []).join("").split("\n").filter((l) => /napaka|Error|TypeError/.test(l) && !/\[evklid\] 4\d\d /.test(l));
    bad.forEach((l) => problem("strežnik", l.slice(0, 200)));
  } finally {
    await browser.close();
    stopServers();
  }
  for (const n of notes) console.log(`opomba: ${n}`);
  const vsota = casiKorakov.reduce((a, [, ms]) => a + ms, 0);
  console.log(`Najdaljši koraki (skupaj ${Math.round(vsota / 1000)} s v korakih): ${casiKorakov.sort((a, b) => b[1] - a[1]).slice(0, 12).map(([k, ms]) => `${k} ${(ms / 1000).toFixed(1)} s`).join(", ")}`);
  for (const { where, what } of opozorila) {
    console.log(`OPOZORILO ${where}: ${what}`);
    if (process.env.GITHUB_ACTIONS) console.log(`::warning::${where}: ${what}`);
  }
  for (const { where, what } of problems) console.log(`NAPAKA ${where}: ${what}`);
  console.log(`Preverjeno (${BRSKALNIK}, ${JEZIK}) v ${Math.round((Date.now() - T0) / 1000)} s${SHOTS ? `, posnetki: ${shotN} v ${SHOTS}` : ""}. Težav: ${problems.length}${opozorila.length ? `, opozoril: ${opozorila.length}` : ""}.`);
  process.exit(problems.length ? 1 : 0);
})().catch((e) => {
  console.error(e);
  stopServers();
  process.exit(1);
});
