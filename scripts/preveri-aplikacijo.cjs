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
const { tinyPdf, SAMPLE } = require("../test/fixtures/tiny-pdf.cjs");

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
  // DIAG AUDIT-171 (samo veja za diagnozo, ne združi): kateri opazovalci velikosti so tekli tik pred napako zanke in
  // katere opazovane elemente je njihov klic spremenil
  await p.addInitScript(() => {
    const RO = window.ResizeObserver;
    if (!RO) return;
    const log = [];
    const vsi = new Set(); // [el, where]
    const ime = (el) => `${el.tagName}${el.id ? "#" + el.id : ""}.${String(el.className || "").split(" ")[0]}`;
    const mera = () => new Map([...vsi].map(([el]) => [el, el.isConnected ? (({ width: w, height: h }) => `${Math.round(w * 10) / 10}x${Math.round(h * 10) / 10}`)(el.getBoundingClientRect()) : "-"]));
    window.ResizeObserver = class extends RO {
      constructor(cb) {
        const where = String(new Error().stack || "").split("\n").slice(1, 3).map((x) => x.replace(/https?:\/\/[^/]+/, "")).join(" < ");
        super((entries, obs) => {
          const t = performance.now();
          const pred = mera();
          const r = cb(entries, obs);
          const po = mera();
          const spr = [...po].filter(([el, v]) => pred.get(el) !== v).map(([el, v]) => `${ime(el)} ${pred.get(el)}→${v}`).join(", ");
          log.push({ t: Math.round(t * 10) / 10, f: window.__roFrame || 0, where, sizes: entries.map((e) => `${ime(e.target)}:${Math.round(e.contentRect.width)}x${Math.round(e.contentRect.height)}`).join(","), spr });
          if (log.length > 600) log.splice(0, 300);
          return r;
        });
        this.__where = where;
      }
      observe(el, o) {
        vsi.add([el, this.__where]);
        return super.observe(el, o);
      }
    };
    let f = 0;
    const tick = () => ((window.__roFrame = ++f), requestAnimationFrame(tick));
    requestAnimationFrame(tick);
    window.addEventListener("error", (e) => {
      if (!String(e.message).includes("ResizeObserver")) return;
      const now = performance.now();
      const fr = window.__roFrame;
      setTimeout(() => console.log("ROLOOP f" + fr + " " + JSON.stringify(log.filter((x) => x.t > now - 120 && x.t < now + 400))), 500);
    }, true);
  });
  p.on("console", (m) => m.text().startsWith("ROLOOP") && console.log(`${label} ${p.where} ${m.text().slice(0, 12000)}`));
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
// Čestitka ob novi ravni XP (public/xp-fx.js) prekrije zaslon, dokler je učenec ne zapre.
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
// Učbenik, Laboratorij in 3D svet so zavihki pogleda »Uči se« (public/uci-se.js).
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

// Klobuk zgoraj levo: »Nadaljuj z učenjem« (public/quick-start.js). Nazaj zapre meni, vrstica odpre temo.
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

// ---------- koraki ----------

// Vodič ob prvi uporabi: vsak profil ga dobi enkrat (settings.tour_version na strežniku).
// how: "vse" (vsi koraki z Naprej, enkrat Nazaj), "esc" ali "preskoci". Po zaprtju mora biti v profilu shranjen.
async function closeTour(p, how, timeout = 5000) {
  await expectVisible(p, "#tour", "vodič ob prvi uporabi", timeout);
  if (how === "vse") {
    for (let i = 0; i < 40 && (await p.locator("#tour").isVisible()); i++) {
      if (i === 0) await screen(p, "uvodni-ogled");
      if (i === 2) {
        const at = await p.locator("#tour .tour-step").innerText();
        await click(p, '#tour [data-tour="back"]');
        if ((await p.locator("#tour .tour-step").innerText()) === at) throw new Error("»Nazaj« v vodiču ne gre korak nazaj");
      }
      await click(p, '#tour [data-tour="next"]');
    }
  } else if (how === "esc") await p.keyboard.press("Escape");
  else await click(p, '#tour [data-tour="skip"]');
  await p.locator("#tour").waitFor({ state: "hidden", timeout: 3000 }).catch(() => {
    throw new Error(`vodič se ni zaprl (${how})`);
  });
  await settle(p, 200);
  const tv = await p.evaluate(async () => {
    const r = await fetch(`/api/students/${localStorage.getItem("studentId")}`);
    return r.ok ? (await r.json()).settings?.tour_version || 0 : -1;
  });
  if (!(tv >= 1)) throw new Error(`vodič ni shranjen v profilu (tour_version ${tv})`);
}

// Nov profil (j, 15. 11. 2026): po uvodu takoj Učna pot z »Začni trening«, brez vprašalnika zanimanj,
// vodiča in kartice mnenja (ta pride od drugega dne). Vprašalnik in vodič pridejo po prvi rešeni nalogi (intro).
async function onboard(p, name, levelSteps) {
  await expectVisible(p, "#onboard-form", "obrazec za nov profil", 10000);
  await p.fill('#onboard-form input[name="name"]', name);
  for (const val of levelSteps) await click(p, `#onboard-form .lp-opt[data-val="${val}"]`);
  await screen(p, `uvod-${name}`);
  await click(p, '#onboard-form button[type="submit"]', { wait: 300 });
  await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 8000);
  await settle(p, 1200);
  if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj pred prvo nalogo");
  if (await p.locator("#tour").isVisible()) throw new Error("vodič pred prvo nalogo");
  if (await p.locator("#feedback-card").isVisible()) throw new Error("kartica mnenja že prvi dan");
  await screen(p, `pot-${name}`);
}

// Po prvi rešeni nalogi, ob prihodu na Učno pot: vprašalnik zanimanj, nato kratek vodič.
// tour: kako zapreti vodič; away: takoj po vprašalniku odpre Učbenik, vodič pa mora počakati na
// vrnitev na Učno pot (ne sme se odpreti čez drug pogled).
async function intro(p, name, { interests = false, tour = "preskoci", away = false } = {}) {
  await expectVisible(p, ".iq-wrap .iq", "vprašalnik zanimanj po prvi nalogi", 8000);
  // Gumba vprašalnika sta vidna brez drsenja (noga prilepljena na dno okna).
  const off = await p.evaluate(() => [...document.querySelectorAll(".iq-wrap .iq-actions button")].some((b) => { const r = b.getBoundingClientRect(); return r.bottom > innerHeight + 1 || r.top < 0; }));
  if (off) throw new Error("gumba vprašalnika zanimanj nista vidna v oknu");
  await screen(p, `zanimanja-${name}`);
  if (interests) {
    await click(p, '.iq-wrap [data-int="space"]');
    await click(p, '.iq-wrap [data-int="math"]');
    await click(p, ".iq-wrap [data-iq=next]");
    await click(p, ".iq-wrap [data-level]");
    await click(p, ".iq-wrap [data-iq=next]");
    await p.fill(".iq-wrap .iq-custom input", "šah");
  }
  const zapri = interests ? ".iq-wrap [data-iq=save]" : ".iq-wrap [data-iq=skip]";
  if (away)
    await p.evaluate((sel) => {
      document.querySelector(sel).click();
      document.querySelector('.topbar .tab[data-view="uci"]').click();
      document.querySelector('#view-uci [data-uci-tab="textbook"]').click();
    }, zapri);
  else await click(p, zapri, { wait: 300 });
  await p.locator(".iq-wrap").waitFor({ state: "detached", timeout: 5000 }).catch(() => {
    throw new Error("vprašalnik zanimanj se ni zaprl");
  });
  if (away) {
    await p.waitForTimeout(1200);
    if ((await currentView(p)) !== "view-textbook") throw new Error(`po vprašalniku je odprt ${await currentView(p)} namesto Učbenika`);
    if (await p.locator("#tour").isVisible()) throw new Error("vodič se je odprl čez drug pogled");
    await tab(p, "path");
  }
  await expectVisible(p, "#tour", "vodič po prvi nalogi", 5000);
  const steps = (await p.locator("#tour .tour-step").innerText()).trim();
  if (!/^1 \/ 3$/.test(steps)) throw new Error(`prvi vodič nima 3 korakov (${steps})`);
  await closeTour(p, tour);
  await expectVisible(p, "#view-path #xp-card .hero", "učna pot");
}

// Odgovor na nalogo prek vmesnika: izbira ali vpis.
async function answerTask(p, db, value) {
  // Čestitka za novo raven po prejšnjem odgovoru (xp-fx.js, z zamikom zvezdic) lahko pride šele zdaj: v Safariju
  // (WebKit) pozneje kot v Chromu. Učenec jo zapre z »Naprej«; brez tega klik na izbiro čaka 30 s (K-12, Mac 1440).
  const odgovori = async () => {
    const choice = p.locator("#practice .task .choices .choice");
    if (await choice.count()) await choice.nth(Number(value)).click({ timeout: 5000 });
    else {
      await p.fill("#answer", value, { timeout: 5000 });
      await p.locator("#practice .answer-row button.primary").click({ timeout: 5000 });
    }
  };
  await closeLevelUp(p);
  try {
    await odgovori();
  } catch (e) {
    // Čestitka se je odprla med odgovarjanjem (kot v click()): zapri in odgovori znova.
    if (!(await closeLevelUp(p))) throw e;
    await odgovori();
  }
  await p.locator("#feedback .fb:not(.info), #feedback .fb.info:not(:has-text('Preverjam'))").first().waitFor({ timeout: 5000 });
  await settle(p);
}
// Gumb, ki je med zahtevo onemogočen in jo po koncu odstrani ali znova omogoči (#hint-btn, #p-skip): počakaj na konec
// zahteve. Brez tega je na počasnem strežniku (CI) gumb še viden, a onemogočen, naslednji klik pa čaka na element,
// ki ga aplikacija medtem odstrani (locator.click: Timeout).
async function clickUntilIdle(p, sel, opts = {}) {
  await click(p, sel, opts);
  await p.waitForFunction((s) => { const b = document.querySelector(s); return !b || !b.disabled || !b.isConnected; }, sel, { timeout: 10000 });
}
async function practiceTopic(p, db) {
  // Naslednja tema na učni poti → stran teme (pri novi temi test predznanja).
  await click(p, "#xp-card .next-row[data-open]", { wait: 300 });
  await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "stran teme");
  await screen(p, "tema");
  // Test predznanja: »Ne vem« do konca, nato vaja.
  for (let i = 0; i < 5 && (await p.locator("#p-skip").isVisible()); i++) await clickUntilIdle(p, "#p-skip", { wait: 250 });
  if (await p.locator(".pretest-result").isVisible()) {
    await screen(p, "test-predznanja");
    await click(p, "#pt-practice", { wait: 300 });
  } else await click(p, "#t-practice", { wait: 300 });
  // Rešen zgled, nato prva naloga. Oba prideta z zahtevo practice/next: počakaj, da je eden izrisan. Sicer je na počasnem
  // strežniku (CI) zgled še na poti, ko preverimo #ex-next, njegova kartica (.task .task-text) pa potem velja za nalogo.
  await p.waitForFunction(() => document.querySelector("#ex-next, #practice .card.task[data-task-id]"), null, { timeout: 10000 }).catch(() => {});
  if (await p.locator("#ex-next").isVisible()) {
    await screen(p, "zgled");
    await click(p, "#ex-next", { wait: 300 });
  }
  await expectVisible(p, "#practice .task .task-text", "naloga");
  const taskId = await shownTaskId(p);
  // Lestev namigov do konca.
  let hints = 0;
  for (; hints < 5 && (await p.locator("#hint-btn").isVisible()); hints++) {
    await clickUntilIdle(p, "#hint-btn", { wait: 200 });
  }
  const steps = await p.locator("#hint-box .fb.hint").count();
  if (await p.locator("#hint-box").count()) {
    if (!steps) throw new Error("lestev namigov ni pokazala nobenega koraka");
    if (steps !== hints) throw new Error(`lestev namigov: ${hints} klikov, ${steps} korakov`);
  }
  await screen(p, "naloga-namigi");
  const ans = taskAnswer(db, taskId);
  const { right, wrong } = answersFor(ans);
  if (!right || !wrong) throw new Error(`ne znam sestaviti odgovora (${ans?.type})`);
  await answerTask(p, db, wrong);
  if (!(await p.locator("#feedback .fb.bad").isVisible())) throw new Error("napačen odgovor ni označen kot napačen");
  await screen(p, "naloga-narobe");
  if (await p.locator("#fb-retry").isVisible()) {
    await click(p, "#fb-retry");
    await answerTask(p, db, right);
    if (!(await p.locator("#feedback .fb.ok").isVisible())) throw new Error("pravilen odgovor ni označen kot pravilen");
    await screen(p, "naloga-prav");
  } else notes.push("naloga je po prvem napačnem odgovoru pokazala rešitev (izbirna)");
  // Naslednja naloga se odpre.
  await click(p, "#fb-next", { wait: 300 });
  await expectVisible(p, "#practice .task", "naslednja naloga");
  // Kalkulator iz naloge (okno čez zaslon) in nazaj.
  await click(p, "#practice .task-calc", { wait: 300 });
  await expectVisible(p, "#graph-overlay", "kalkulator iz naloge");
  await screen(p, "naloga-kalkulator");
  await click(p, "#graph-close");
  if (await p.locator("#graph-overlay").isVisible()) throw new Error("kalkulator se ni zaprl");
  // Nazaj na učno pot.
  await click(p, "#back-to-path");
  if ((await currentView(p)) !== "view-path") throw new Error("»Učna pot« z naloge ne vodi na učno pot");
}

async function textbook(p, label) {
  await tab(p, "textbook");
  await expectVisible(p, "#view-textbook .tb-head", "učbenik");
  await screen(p, `ucbenik-${label}`);
  // Lekcija s poskusom (simulacijo), sicer katera koli napisana lekcija.
  let lesson = p.locator("#tb-body .tb-topic:has(.tb-badge.demo):has(.tb-badge:text('lekcija'))").first();
  if (!(await lesson.count())) lesson = p.locator("#tb-body .tb-topic:not(.pending)").first();
  if (!(await lesson.count())) throw new Error("v učbeniku ni nobene lekcije");
  await lesson.scrollIntoViewIfNeeded();
  await lesson.click();
  await settle(p, 400);
  await expectVisible(p, "#view-textbook .tb-title", "lekcija");
  await screen(p, `lekcija-${label}`);
  // Glava lekcije (#10): gradiva pod enim gumbom »Gradiva ▾« (Esc ga zapre), orodja v eni vrstici, na telefonu noben
  // gumb ob odprtju lekcije ni pod krogi Nazaj · 1/12 · Naprej.
  if (await p.locator("#tb-gradiva-btn").count()) {
    await click(p, "#tb-gradiva-btn", { wait: 50 });
    await expectVisible(p, "#tb-gradiva-list .tb-pdf", "seznam »Gradiva« v lekciji");
    await screen(p, `lekcija-gradiva-${label}`);
    await p.keyboard.press("Escape");
    if ((await p.locator("#tb-gradiva-list").isVisible()) || (await p.locator("#tb-gradiva-btn").getAttribute("aria-expanded")) !== "false") throw new Error("Esc ne zapre seznama »Gradiva«");
    // Nazaj (tipka telefona) z odprtim seznamom zapre seznam, lekcija ostane odprta.
    await click(p, "#tb-gradiva-btn", { wait: 50 });
    await p.goBack();
    await p.waitForTimeout(150);
    if (!(await p.locator("#view-textbook .tb-title").isVisible())) throw new Error("Nazaj z odprtim »Gradiva« je zaprl lekcijo");
    if (await p.locator("#tb-gradiva-list").isVisible()) throw new Error("Nazaj ne zapre seznama »Gradiva«");
  }
  if (p.viewportSize().width <= 400) {
    const g = await p.evaluate(() => {
      const box = document.querySelector("#view-textbook");
      const bar = box.querySelector(":scope > .tb-stepper")?.getBoundingClientRect();
      const tools = box.querySelector(".tb-tools").getBoundingClientRect();
      const pod = [];
      if (bar)
        for (const b of box.querySelectorAll(".tb-main :is(button, a[href], summary)")) {
          const r = b.getBoundingClientRect();
          if (r.width && r.height && b.checkVisibility() && r.bottom > bar.top && r.top < bar.bottom && r.right > bar.left && r.left < bar.right)
            pod.push(b.id || b.textContent.trim().slice(0, 30));
        }
      return { pod, tools: Math.round(tools.height) };
    });
    if (g.pod.length) throw new Error(`gumb v lekciji je pod krogi Nazaj · Naprej: ${g.pod.join(", ")}`);
    if (g.tools > 48) throw new Error(`orodja lekcije (Gradiva, Prijavi napako) niso v eni vrstici: ${g.tools} px`);
  }
  // »Prijavi napako« v lekciji (public/prijave.js): brez razloga opozori, z razlogom pošlje.
  await click(p, "#tb-report", { wait: 150 });
  await expectVisible(p, "#view-textbook .tb-tools + .report-box", "okvir za prijavo napake v lekciji");
  await screen(p, `lekcija-prijava-${label}`);
  await click(p, "#view-textbook .report-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-textbook .report-box .rep-err", "opozorilo, da je treba izbrati razlog");
  await click(p, "#view-textbook .report-box .rep-reasons button >> nth=1", { wait: 50 });
  await click(p, "#view-textbook .report-box .rep-send", { wait: 100 });
  // Okvir izgine šele, ko strežnik prijavo sprejme (prijave.js onSend): čakamo na to, ne na stalnih 400 ms (CI #1243:
  // na počasnem stroju je bil okvir po 400 ms še odprt, prijava pa je uspela).
  await p.locator("#view-textbook .report-box").waitFor({ state: "detached", timeout: 5000 }).catch(() => {});
  if (await p.locator("#view-textbook .report-box").count()) throw new Error("prijava napake v lekciji se ni poslala");
  if (!(await p.locator("#tb-report").isDisabled())) throw new Error("gumb »Prijavi napako« po prijavi ni označen kot prijavljeno");
  // Lekcija po korakih (privzeto): Naprej do konca, enkrat Nazaj; »Preveri se« in »Razloži drugače«
  // preveri v koraku, kjer sta (skriti koraki so hidden).
  const shown = (sel) => p.locator(sel).filter({ visible: true }).first();
  const steps = await p.locator("#tb-step-next").count();
  let checked = false;
  let alt = false;
  let sim = false;
  for (let i = 0; i < 60; i++) {
    // Simulacija: na računalniku ob strani, na telefonu v enem od korakov.
    if (!sim && (await shown(".tb-demo").count())) {
      const demo = shown(".tb-demo");
      await demo.scrollIntoViewIfNeeded();
      await p.waitForTimeout(300);
      if (!(await demo.locator(".tb-demo-mount").first().evaluate((m) => m.children.length))) throw new Error("simulacija se ni naložila");
      // Prvi viden drsnik ali gumb simulacije (nastavitev z malo vrednostmi ima skrit drsnik in gumbe).
      const ctl = demo.locator("input[type=range]:visible, button:visible").first();
      if (await ctl.count()) {
        if ((await ctl.getAttribute("type")) === "range") await ctl.fill(String(await ctl.evaluate((x) => x.max)));
        else await ctl.click();
      }
      await screen(p, `simulacija-${label}`);
      sim = true;
    }
    if (!checked && (await shown(".tb-check .tb-opt").count())) {
      const opt = shown(".tb-check .tb-opt");
      await opt.scrollIntoViewIfNeeded();
      await opt.click();
      if (!(await shown(".tb-check .tb-why").count())) throw new Error("»Preveri se« ne pokaže odziva");
      checked = true;
    }
    if (!alt && (await shown("#tb-alt-btn").count())) {
      await shown("#tb-alt-btn").scrollIntoViewIfNeeded();
      await click(p, "#tb-alt-btn");
      if (!(await p.locator("#tb-alt-body .explanation").isVisible())) throw new Error("»Razloži drugače« ne pokaže razlage");
      alt = true;
    }
    if (!steps || !(await p.locator("#tb-step-next").isEnabled())) break;
    if (i === 1) {
      await click(p, "#tb-step-prev", { wait: 50 });
      if (parseInt((await p.locator(".tb-step-count").innerText()).trim(), 10) !== 1) throw new Error("»Nazaj« v lekciji po korakih ne gre na 1. korak");
      await click(p, "#tb-step-next", { wait: 50 });
    }
    await click(p, "#tb-step-next", { wait: 50 });
    if (i === 0) await screen(p, `lekcija-korak-${label}`);
  }
  if (steps && (await p.locator("#tb-step-next").isEnabled())) throw new Error("lekcija po korakih ne pride do konca");
  if ((await p.locator(".tb-demo").count()) && !sim) throw new Error("simulacija lekcije ni bila vidna v nobenem koraku");
  // Nazaj na seznam in iskanje.
  await p.locator("#tb-back").scrollIntoViewIfNeeded();
  await click(p, "#tb-back");
  // Obvestilo »Hvala« po prijavi napake (3,5 s, app.js toast) je lahko na hitrem stroju še vidno: posnetek iskanja
  // naj ga ne zajame (CI #1243, racunalnik-1). Tapi gredo skozenj (pointer-events: none).
  await p.waitForFunction(() => { const t = document.querySelector("#toast"); return !t || t.hidden || !t.getClientRects().length; }, null, { timeout: 6000 }).catch(() => {});
  await p.fill("#tb-q", "ulom");
  await settle(p, 500);
  await screen(p, `ucbenik-iskanje-${label}`);
  await p.fill("#tb-q", "");
  await settle(p, 300);
}

async function chat(p, label) {
  await tab(p, "chat");
  await expectVisible(p, "#view-chat #composer", "inštruktor");
  if (await p.locator("#new-chat").isVisible()) await click(p, "#new-chat");
  await p.fill("#input", "Koliko je 3/4 + 1/8?");
  await click(p, "#send", { wait: 300 });
  await p.locator("#messages .msg.assistant, #messages [class*=assistant]").last().waitFor({ timeout: 8000 }).catch(() => {
    throw new Error("ni odgovora inštruktorja");
  });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  await settle(p, 300);
  await screen(p, `klepet-${label}`);
  // Ulomki, vsote in integrali s tipk (j, 4. 11.; 14. 11.: izris kar v polju, brez surovega zapisa).
  await p.fill("#input", "Koliko je (3)/(4) + ∑_(n=1)^(5) n in ∫_(0)^(1) (x^(2)) dx?");
  await expectVisible(p, "#composer .vnos-izris .katex .mfrac", "ulomek izrisan v polju");
  if (!(await p.locator("#composer .vnos-izris .katex .mop").count())) throw new Error("vsota ali integral nista izrisana v polju");
  if (!(await p.evaluate(() => document.querySelector("#input").classList.contains("vnos-izrisan")))) throw new Error("surov zapis je viden v polju");
  await screen(p, `klepet-formule-${label}`);
  await p.fill("#input", "");
  await p.waitForFunction(() => document.querySelector("#composer .vnos-izris")?.hidden, null, { timeout: 3000 }).catch(() => {
    throw new Error("izris ostane po praznjenju polja");
  });
  // Način v glavi se zamenja kar tam (j, 4. 11.): »Celotna rešitev«, nato nazaj na »Vodenje«.
  for (const want of ["Celotna rešitev", "Vodenje"]) {
    await click(p, '#chat-state .chip-pick:has(select[data-pick="mode"]) .dd-btn', { wait: 200 });
    if (want !== "Vodenje") await screen(p, `klepet-glava-izbira-${label}`);
    await click(p, `.dd-list .dd-opt:has-text("${want}")`, { wait: 400 });
    const shown = await p.locator('#chat-state .chip-pick:has(select[data-pick="mode"]) .dd-label').textContent();
    if (shown.trim() !== want) throw new Error(`način v glavi ni »${want}«, ampak »${shown}«`);
  }
  const n = await p.locator("#conversation-list li").count();
  if (!n) throw new Error("pogovor ni na seznamu");
  // Gumbi z izbirami (<<IZBIRE [...]>>): pod zadnjim odgovorom, tap pošlje odgovor, gumbi izginejo.
  await p.fill("#input", "kaj je rešitev enačbe");
  await click(p, "#send", { wait: 300 });
  // Dolg odgovor se izpisuje z berljivim tempom; dotik pokaže vse naenkrat (gumbi pridejo na koncu izpisa).
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if (await p.locator("#messages .msg.assistant.typing").count()) await click(p, "#messages .msg.assistant.typing", { wait: 300 });
  await expectVisible(p, "#messages .msg.assistant:last-child .choice-row .choice-btn", "gumbi z izbirami pod odgovorom", 8000);
  if (await p.locator("#messages .msg.assistant").last().evaluate((m) => m.textContent.includes("IZBIRE"))) throw new Error("blok IZBIRE je viden učencu");
  await screen(p, `klepet-izbire-${label}`);
  const before = await p.locator("#messages .msg.user").count();
  await click(p, "#messages .choice-row .choice-btn >> nth=0", { wait: 300 });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if ((await p.locator("#messages .msg.user").count()) !== before + 1) throw new Error("tap na izbiro ne pošlje odgovora");
  if ((await p.locator("#messages .msg.user").last().textContent()).trim() !== "Preverim z vstavljanjem") throw new Error("poslano ni besedilo izbire");
  await settle(p, 300);
  // Orodja aplikacije pod odgovorom (<<ODPRI …>>, <<GRAF …>>, <<SKICA …>>; public/odpri.js): poskus z nastavljeno
  // višino v oknu nad pogovorom (Esc ga zapre), 3D, premičen graf z drsnikom in skica.
  await p.fill("#input", "pokaži poskus");
  await click(p, "#send", { wait: 300 });
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  if (await p.locator("#messages .msg.assistant.typing").count()) await click(p, "#messages .msg.assistant.typing", { wait: 300 });
  const last = "#messages .msg.assistant:last-child";
  await expectVisible(p, `${last} .open-tools .open-btn`, "gumbi orodij pod odgovorom", 8000);
  if (await p.locator(last).evaluate((m) => /ODPRI|GRAF \[|SKICA/.test(m.textContent))) throw new Error("blok orodij je viden učencu");
  if ((await p.locator(`${last} .open-btn`).count()) < 2) throw new Error("manjka gumb za poskus ali 3D");
  await expectVisible(p, `${last} .open-graph canvas`, "graf v sporočilu");
  await expectVisible(p, `${last} .open-graph-slider input`, "drsnik grafa");
  await expectVisible(p, `${last} .open-sketch svg line`, "skica v sporočilu");
  await screen(p, `klepet-orodja-${label}`);
  await click(p, `${last} .open-btn >> nth=0`, { wait: 600 });
  await expectVisible(p, ".open-sim .open-sim-body.demo", "poskus v oknu nad pogovorom", 8000);
  const h = await p.evaluate(() => [...document.querySelectorAll(".open-sim input[type=range]")].find((i) => /^višina/i.test(i.getAttribute("aria-label") || ""))?.value);
  if (h != null && Number(h) !== 20) throw new Error(`nastavljena višina v poskusu je ${h}, ne 20`);
  await screen(p, `klepet-poskus-${label}`);
  await p.keyboard.press("Escape");
  await settle(p, 300);
  if (await p.locator(".open-sim").count()) throw new Error("Esc ne zapre okna s poskusom");
  // Brisanje pogovora z enim klikom, brez potrditve (j, 4. 11.): na koncu prejšnji pogovor odpremo znova.
  if (p.viewportSize().width > 760 && (await p.locator("#conversation-list").isVisible())) {
    const keep = await p.evaluate(() => document.querySelector("#conversation-list li.active span")?.textContent);
    await click(p, "#new-chat", { wait: 200 });
    await p.fill("#input", "Živjo");
    await click(p, "#send", { wait: 300 });
    await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
    await settle(p, 300);
    const count = await p.locator("#conversation-list li").count();
    let asked = false;
    const onDialog = () => (asked = true);
    p.on("dialog", onDialog);
    await click(p, "#conversation-list li.active button", { wait: 500 });
    p.off("dialog", onDialog);
    if (asked) throw new Error("brisanje pogovora še vedno sprašuje za potrditev");
    if ((await p.locator("#conversation-list li").count()) !== count - 1) throw new Error("pogovor se z enim klikom ni izbrisal");
    if (keep) await p.evaluate((k) => [...document.querySelectorAll("#conversation-list li span")].find((x) => x.textContent === k)?.click(), keep);
    await settle(p, 400);
  }
}

// Mehurček inštruktorja: imena delov kalkulatorja, ki jih prekrije (prazno, če je skrit ali nič ne prekrije).
const covers = () => {
  const b = document.getElementById("chat-bubble");
  if (!b || b.hidden) return "";
  const r = b.getBoundingClientRect();
  return [...document.querySelectorAll("#view-graph :is(.calc-modes, .sc-keys, .sc-entry, .gc-panel, .gc-zoom)")]
    .filter((el) => el.offsetParent)
    .filter((el) => { const q = el.getBoundingClientRect(); return r.left < q.right && r.right > q.left && r.top < q.bottom && r.bottom > q.top; })
    .map((el) => el.className.split(" ")[0])
    .join(", ");
};
async function calculator(p, label) {
  await tab(p, "graph");
  await expectVisible(p, "#view-graph #graph-slot > *", "kalkulator");
  for (const mode of ["sci", "graph", "tools", "pse", "formulas"]) {
    await click(p, `#view-graph [data-calc-mode="${mode}"]`, { wait: 400 });
    const empty = await p.locator("#graph-slot").evaluate((s) => !s.innerText.trim() && !s.querySelector("canvas,svg"));
    if (empty) throw new Error(`kalkulator »${mode}« je prazen`);
    // Mehurček inštruktorja (po pogovoru) ne prekrije tipk, vnosa ali seznama grafa (okna.js KEEP_CLEAR, pilot 14. 11. 2026).
    const covered = await p.evaluate(covers);
    if (covered) throw new Error(`mehurček inštruktorja prekrije ${covered} v kalkulatorju »${mode}«`);
    await screen(p, `kalkulator-${mode}-${label}`);
    // Telefon ležeče: tipke so čez ves zaslon, zato se mehurček skrije namesto da bi pokril tipko (j 14. 11. 2026).
    if (mode === "sci" && p.viewportSize().width < 760) {
      const size = p.viewportSize();
      await p.setViewportSize({ width: size.height, height: size.width });
      let lez;
      try {
        await settle(p, 300);
        lez = await p.evaluate(covers);
      } finally {
        await p.setViewportSize(size);
        await settle(p, 300);
      }
      if (lez) throw new Error(`mehurček inštruktorja ležeče prekrije ${lez} v kalkulatorju`);
    }
  }
  // Znanstveni: izračun.
  await click(p, '#view-graph [data-calc-mode="sci"]', { wait: 300 });
  // Tipka Nazaj ob odprti plošči funkcij (⋯) in ob povečanem grafu (telefon) zapre samo to plast, kalkulator ostane
  // (j, 14. 11. 2026). Klik prek DOM, kot drugje v tem pregledu.
  const layers = [
    ["sci", '#view-graph .sc-key[data-ins="#more"]', "#view-graph .sc.sc-panel-open", "plošča funkcij"],
    ["graph", '#view-graph [data-act="expand"]', "#view-graph .gc.gc-full", "povečan graf"],
  ];
  for (const [mode, btn, open, what] of layers) {
    await click(p, `#view-graph [data-calc-mode="${mode}"]`, { wait: 400 });
    if (!(await p.locator(btn).isVisible())) continue; // gumb za povečan graf je samo na ozkem zaslonu
    await p.locator(btn).evaluate((b) => b.click());
    await settle(p, 200);
    if (!(await p.locator(open).count())) throw new Error(`ni se odprla plast »${what}«`);
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-graph") throw new Error(`tipka Nazaj ob odprti plasti »${what}« zapre kalkulator (${await currentView(p)})`);
    if (await p.locator(open).count()) throw new Error(`tipka Nazaj ne zapre plasti »${what}«`);
  }
  // Nazaj se vrne na prejšnji zavihek kalkulatorja z nedotaknjenim stanjem (j, 24. 11. 2026: povezani zavihki)
  await click(p, '#view-graph [data-calc-mode="sci"]', { wait: 300 });
  await p.locator("#view-graph .sc-input").fill("12 + 30");
  await click(p, '#view-graph [data-calc-mode="tools"]', { wait: 400 });
  await p.goBack();
  await settle(p, 400);
  const active = await p.locator("#view-graph .calc-modes [data-calc-mode].active").getAttribute("data-calc-mode");
  if ((await currentView(p)) !== "view-graph" || active !== "sci") throw new Error(`Nazaj iz Orodij ni vrnil na Znanstveni (${await currentView(p)}, ${active})`);
  if ((await p.locator("#view-graph .sc-input").inputValue()) !== "12 + 30") throw new Error("Nazaj na Znanstveni: vnos se je izgubil");
  await p.locator("#view-graph .sc-input").fill("");
}

// Premična okna (public/okna.js): ukaz inštruktorju odpre kalkulator v oknu (telefon: spodnji list),
// zunaj klepeta ostane mehurček, ki odpre klepet v oknu; zavihek iz zgornje vrstice potegnemo na stran.
// Vsak zavihek zgoraj (tudi tedenske novosti) se odpre kot premično okno brez napak, vodoravnega
// drsenja in s pogledom na svojem mestu po zaprtju. Na računalniku vsak glavni pogled z dvema
// visokima stolpcema drug ob drugem dobi ročaj za širino (public/razdelilnik.js), docs/oblikovanje.md.
async function oknaVsi(p) {
  await tab(p, "path");
  // Okna iz prejšnjih korakov zapremo in jih na koncu vrnemo (sicer bi zavihek odprl okno namesto glavnega pogleda).
  const before = await p.$$eval(".okno[data-view]", (ws) => ws.map((w) => w.dataset.view));
  for (const v of before) await p.evaluate((v) => window.evklid.closeWindow(v), v);
  // Vidni zavihki brez »Jaz« (seznam, ne okno) in brez tistih pod »Jaz« (data-pod-jaz, odprejo se s seznama).
  const views = await p.$$eval(".topbar .tabs .tab[data-view]", (ts) =>
    ts.filter((t) => !t.hidden && t.getClientRects().length && t.dataset.view !== "me").map((t) => t.dataset.view),
  );
  for (const v of views) {
    if (v === "path") continue; // Učna pot je glavni pogled tega koraka
    const ok = await p.evaluate((v) => window.evklid.openWindow(v), v);
    if (!ok) throw new Error(`zavihek »${v}« se ne odpre kot okno`);
    await settle(p, 400);
    const bad = await p.evaluate((v) => {
      const w = document.querySelector(`.okno[data-view="${v}"]`);
      if (!w) return "ni okna";
      const body = w.querySelector(".okno-body") || w;
      if (body.scrollWidth > body.clientWidth + 2) return `vodoravno drsenje v oknu (${body.scrollWidth} > ${body.clientWidth})`;
      if (!w.querySelector(`#view-${v}`)) return "pogled ni v oknu";
      return "";
    }, v);
    if (bad) throw new Error(`okno »${v}«: ${bad}`);
    await p.evaluate((v) => window.evklid.closeWindow(v), v);
    await settle(p, 200);
    if (!(await p.locator(`#view-${v}`).evaluate((el) => el.parentElement === document.body || !el.closest(".okno")))) throw new Error(`pogled »${v}« se po zaprtju okna ni vrnil`);
  }
  // Dvostolpčne postavitve brez ročaja (nov pogled tedna brez makeSplitter): mreža z dvema stolpcema ali
  // vrstica flex z dvema deloma drug ob drugem. Dve visoki kartici, ki nista dvodelni pogled: data-brez-locnice.
  for (const v of views) {
    await tab(p, v);
    await settle(p, 300);
    const miss = await p.evaluate(() => {
      const main = document.querySelector("main.view:not([hidden]):not(.in-okno)");
      if (!main) return [];
      const out = [];
      for (const el of [main, ...main.querySelectorAll("*")]) {
        if (!el.offsetParent && el !== main) continue;
        const cs = getComputedStyle(el);
        if (cs.display === "grid") {
          const cols = cs.gridTemplateColumns.split(" ").filter((c) => parseFloat(c) > 0);
          if (cols.length !== 2 || cols.some((c) => parseFloat(c) < 240)) continue;
        } else if (!(cs.display.endsWith("flex") && cs.flexDirection.startsWith("row"))) continue;
        if (el.closest("[data-brez-locnice]")) continue;
        const kids = [...el.children].filter((c) => c.offsetParent && !c.classList.contains("split-handle") && !/absolute|fixed/.test(getComputedStyle(c).position));
        if (kids.length !== 2) continue;
        const [a, b] = kids.map((k) => k.getBoundingClientRect());
        if (Math.min(a.width, b.width) < 240 || Math.min(a.height, b.height) < innerHeight * 0.5) continue;
        if (!(a.right <= b.left + 2 || b.right <= a.left + 2)) continue; // eden pod drugim
        if (el.querySelector(":scope > .split-handle") || el.closest(".split-host")?.querySelector(":scope > .split-handle")) continue;
        out.push(el.id ? `#${el.id}` : `${el.tagName.toLowerCase()}.${[...el.classList].join(".")}`);
      }
      return out;
    });
    if (miss.length) throw new Error(`pogled »${v}«: dva stolpca brez ročaja za širino (${miss.join(", ")}); uporabi makeSplitter`);
  }
  await tab(p, "path");
  for (const v of before) await p.evaluate((v) => window.evklid.openWindow(v), v);
}

async function okna(p, label) {
  // Spodnji list je pravilo naprave, ne oznake toka: okna.js sheetMode (ozko ali dotik). iPad Pro ležeče (1366 × 1024,
  // dotik) gre po toku »racunalnik« (posnetki-naprave.cjs tokZa), aplikacija pa tam pravilno odpre list (7. 12. 2026:
  // pričakovano »okno« je padlo, odprt list je zaprl pot vsem nadaljnjim korakom, 42 težav).
  const sheet = await p.evaluate(() => matchMedia("(max-width: 760px), (hover: none) and (pointer: coarse)").matches);
  await tab(p, "chat");
  // Skrbnik (računalnik s strežnikom): »Prijavi napako« v glavi klepeta; brez opisa opozori, z opisom pošlje.
  await click(p, "#chat-bug", { wait: 150 });
  await expectVisible(p, "#view-chat .bug-box textarea", "okvir za skrbnikovo prijavo napake");
  await click(p, "#view-chat .bug-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-chat .bug-box .rep-err", "opozorilo, da je treba opisati napako");
  await p.fill("#view-chat .bug-box textarea", "Preizkus: prijava iz klepeta");
  await screen(p, `klepet-prijava-${label}`);
  await click(p, "#view-chat .bug-box .rep-send", { wait: 400 });
  if (await p.locator("#view-chat .bug-box").count()) throw new Error("skrbnikova prijava napake se ni poslala");
  // Skrbnik: »Predlagaj novo funkcijo« (žarnica) zamenja odprt obrazec za napako in pošlje zahtevo (kind = feature).
  await click(p, "#chat-bug", { wait: 150 });
  await click(p, "#chat-idea", { wait: 150 });
  if ((await p.locator("#view-chat .bug-box").count()) !== 1 || !(await p.locator('#view-chat .bug-box[data-kind="idea"]').count())) throw new Error("žarnica ni zamenjala obrazca za napako z obrazcem za novo funkcijo");
  await click(p, "#view-chat .bug-box .rep-send", { wait: 100 });
  await expectVisible(p, "#view-chat .bug-box .rep-err", "opozorilo, da je treba opisati novo funkcijo");
  await p.fill("#view-chat .bug-box textarea", "Preizkus: zahteva za novo funkcijo");
  await screen(p, `klepet-funkcija-${label}`);
  await click(p, "#view-chat .bug-box .rep-send", { wait: 400 });
  if (await p.locator("#view-chat .bug-box").count()) throw new Error("skrbnikova zahteva za novo funkcijo se ni poslala");
  await p.fill("#input", "Pokaži periodni sistem");
  await click(p, "#send", { wait: 300 });
  await expectVisible(p, '.okno[data-view="graph"] #graph-slot .pse, .okno[data-view="graph"] #graph-slot > *', "kalkulator v oknu po ukazu inštruktorju", 8000);
  if (sheet !== (await p.locator(".okno-sheet").count()) > 0) throw new Error(sheet ? "na telefonu okno ni spodnji list" : "na računalniku je okno spodnji list");
  if ((await currentView(p)) !== "view-chat") throw new Error("ukaz za okno je zamenjal glavni pogled");
  await screen(p, `okno-kalkulator-${label}`);
  await click(p, '.okno[data-view="graph"] .okno-x');
  if (await p.locator(".okno").count()) throw new Error("okno se ni zaprlo");
  // Prijava odgovora: skrbnik vidi odgovor tako, kot ga je videl učenec (izrisan HTML in naprava).
  // Odgovor pripnemo na besedilo: »Odprl sem …« pride za oknom, zato bi se »zadnji odgovor« med kliki spremenil
  // (okvir prijave je ostal v prejšnjem odgovoru in .rep-send v novem ni obstajal: locator.click 5000 ms, [view-chat]).
  const ans = '#view-chat .msg.assistant:has(.msg-report):has-text("Odprl sem")';
  {
    await p.locator(ans).first().waitFor({ timeout: 8000 }).catch(() => {});
    if (!(await p.locator(ans).count())) throw new Error("v klepetu ni odgovora s »Prijavi napako«");
    await click(p, `${ans} >> .msg-report`, { wait: 150 });
    await click(p, `${ans} >> .report-box .rep-reasons button >> nth=0`, { wait: 50 });
    await click(p, `${ans} >> .report-box .rep-send`, { wait: 400 });
    const seen = await p.evaluate(async () => {
      const { renderAdminReports } = await import("/prijave.js");
      const box = document.createElement("div");
      document.body.append(box);
      const api = async (u) => {
        const r = await fetch(u, { credentials: "same-origin" });
        if (!r.ok) throw new Error(`${u}: ${r.status}`);
        return r.json();
      };
      await renderAdminReports(box, { api });
      const li = box.querySelector('.adm-rep[data-kind="message"]');
      const { t } = await import("/i18n.js");
      const label = li?.querySelector(".adm-rep-shown > small")?.textContent;
      const out = { shown: label === t("adm.rep.shown") ? li.querySelector(".adm-rep-shown .msg").textContent.trim().length : 0, device: li?.querySelector("small")?.textContent || "" };
      box.remove();
      return out;
    });
    if (!seen.shown) throw new Error("prijava odgovora skrbniku ne pokaže odgovora, kot ga je videl učenec");
    if (!/web-(phone|tablet|desktop) \d+x\d+/.test(seen.device)) throw new Error(`prijava odgovora brez naprave (${seen.device})`);
  }
  if (!(await p.locator("#view-graph").evaluate((v) => v.hidden && v.parentElement === document.body))) throw new Error("kalkulator se po zaprtju okna ni vrnil na svoje mesto");
  await tab(p, "path");
  await expectVisible(p, "#chat-bubble .cb-main", "mehurček inštruktorja zunaj klepeta");
  await screen(p, `mehurcek-${label}`);
  await click(p, "#chat-bubble .cb-main", { wait: 300 });
  await expectVisible(p, '.okno[data-view="chat"] #composer', "klepet v oknu iz mehurčka");
  if (await p.locator("#chat-bubble").isVisible()) throw new Error("mehurček ostane, ko je klepet odprt");
  await click(p, '.okno[data-view="chat"] .okno-x');
  if (!sheet) {
    // Poteg zavihka Uči se na desni rob: okno, pripeto na desno polovico.
    const b = await p.locator('.topbar .tab[data-view="uci"]').boundingBox();
    const vw = p.viewportSize().width;
    await p.mouse.move(b.x + b.width / 2, b.y + b.height / 2);
    await p.mouse.down();
    for (let i = 1; i <= 10; i++) await p.mouse.move(b.x + b.width / 2 + (vw - 4 - b.x - b.width / 2) * (i / 10), b.y + 30 + 300 * (i / 10));
    await p.mouse.up();
    await settle(p, 300);
    const w = await p.locator('.okno[data-view="uci"]').boundingBox();
    if (!w || Math.abs(w.x + w.width - vw) > 2 || Math.abs(w.width - vw / 2) > 2) throw new Error("zavihek, spuščen ob desnem robu, ni okno na desni polovici");
    await screen(p, `okno-ucbenik-desno-${label}`);
    // Zavihek v oknu se zamenja kot v glavnem pogledu.
    await click(p, '.okno[data-view="uci"] [data-uci-tab="lab"]', { wait: 300 });
    await expectVisible(p, '.okno[data-view="uci"] #view-lab .lab-card', "laboratorij v oknu Uči se");
    await click(p, '.okno[data-view="uci"] .okno-max');
    if ((await currentMain(p)) !== "view-uci" || (await p.locator(".okno").count())) throw new Error("»Odpri čez cel zaslon« ne vrne Uči se v glavni pogled");
    await tab(p, "path");
  }
  // Mehurček, povlečen na X, izgine (prej se je X skril, preden je bil spust preverjen); X ga privlači.
  await tab(p, "path");
  if (await p.locator("#chat-bubble").isVisible()) {
    const b = await p.locator("#chat-bubble .cb-main").boundingBox();
    const vw = p.viewportSize().width;
    const vh = p.viewportSize().height;
    // Prime sredino: na nizkem zaslonu je mehurček jeziček, širok 24 px (UX PR 1).
    const cx = b.x + b.width / 2;
    const cy = b.y + b.height / 2;
    await p.mouse.move(cx, cy);
    await p.mouse.down();
    for (let i = 1; i <= 12; i++) await p.mouse.move(cx + (vw / 2 - 40 - cx) * (i / 12), cy + (vh - 100 - cy) * (i / 12));
    await settle(p, 150);
    if (!(await p.locator("#chat-bubble.magnet").count())) throw new Error("X ne privlači mehurčka");
    await screen(p, `mehurcek-x-${label}`);
    await p.mouse.up();
    await settle(p, 400);
    if (await p.locator("#chat-bubble").isVisible()) throw new Error("mehurček, spuščen na X, se ni zaprl");
  }
}

// Ločnice med deli strani (public/razdelilnik.js): poteg ločnice ob seznamu pogovorov razširi seznam,
// širina ostane po ponovnem nalaganju, puščica jo spremeni za 16 px, dvoklik vrne privzeto.
async function razdelilnik(p, label) {
  const handle = async () => {
    await tab(p, "chat");
    const h = p.locator("#view-chat > .split-handle");
    await h.waitFor({ state: "visible", timeout: 5000 }).catch(() => {
      throw new Error("ni ločnice ob seznamu pogovorov");
    });
    return h;
  };
  const width = () => p.locator("#view-chat > .sidebar").evaluate((el) => Math.round(el.getBoundingClientRect().width));
  let h = await handle();
  const w0 = await width();
  const b = await h.boundingBox();
  const y = b.y + Math.min(b.height / 2, 300);
  await p.mouse.move(b.x + b.width / 2, y);
  await p.mouse.down();
  for (let i = 1; i <= 5; i++) await p.mouse.move(b.x + b.width / 2 + 16 * i, y);
  await p.mouse.up();
  await settle(p, 200);
  const w1 = await width();
  if (Math.abs(w1 - w0 - 80) > 3) throw new Error(`poteg ločnice ni razširil seznama pogovorov (${w0} → ${w1} px)`);
  await screen(p, `razdelilnik-klepet-${label}`);
  await p.reload();
  await settle(p, 500);
  h = await handle();
  const w2 = await width();
  if (Math.abs(w2 - w1) > 2) throw new Error(`širina seznama se po ponovnem nalaganju ni ohranila (${w1} → ${w2} px)`);
  await h.focus();
  await p.keyboard.press("ArrowLeft");
  await settle(p, 150);
  if (Math.abs((await width()) - (w2 - 16)) > 2) throw new Error("puščica levo na ločnici ne zoži seznama za 16 px");
  await h.dblclick();
  await settle(p, 200);
  if (Math.abs((await width()) - w0) > 2) throw new Error("dvoklik na ločnico ne vrne privzete širine");
  await tab(p, "path");
}

async function competition(p, label, view = "competition") {
  await tab(p, view);
  await expectVisible(p, `#${view}-content [data-comp-train]`, "tekmovanja ali izpiti");
  if (view === "competition" && (await p.locator("#competition-content [data-prep]").count())) throw new Error("v Tekmovanjih je še preklop na NPZ in maturo");
  await screen(p, `${view === "exams" ? "npz-matura" : "tekmovanja"}-${label}`);
  await click(p, `#${view}-content [data-comp-train]`, { wait: 400 });
  await expectVisible(p, "#practice .task", "naloga tekmovalnega treninga");
  // Trening do konca: »Ne vem« ni, zato odgovorimo pravilno ali narobe, dokler ni konec.
  let id = null;
  for (let i = 0; i < 12; i++) {
    if (await p.locator("#practice .result").isVisible()) break;
    id = await shownTaskId(p, id);
    if (!id) break;
    const { right, wrong } = answersFor(taskAnswer(p.db, id));
    await answerTask(p, p.db, i % 2 ? wrong || right : right || wrong);
    if (await p.locator("#fb-retry").isVisible()) {
      await click(p, "#fb-retry");
      await answerTask(p, p.db, right);
    }
    if (await p.locator("#practice .result").isVisible()) break;
    await click(p, "#fb-next", { wait: 250 });
  }
  if (!(await p.locator("#practice .result").isVisible())) throw new Error("trening se ni končal");
  await screen(p, `trening-konec-${label}`);
  await click(p, "#fb-back");
  if ((await currentView(p)) !== `view-${view}`) throw new Error(`gumb na koncu treninga ne vodi na ${view}`);
}

async function contest(p, label, view = "competition") {
  // Poskusno tekmovanje: začni, preskoči eno nalogo, končaj, poglej rezultat.
  await click(p, `#${view}-content [data-comp-contest]`, { wait: 400 });
  await expectVisible(p, "#practice .task", "naloga poskusnega tekmovanja");
  await screen(p, `poskusni-${label}`);
  await click(p, "#c-skip", { wait: 300 });
  await click(p, "#c-finish", { wait: 400 });
  await expectVisible(p, "#practice .result", "rezultat poskusnega tekmovanja");
  await screen(p, `poskusni-rezultat-${label}`);
  await click(p, "#fb-back");
  if ((await currentView(p)) !== `view-${view}`) throw new Error(`rezultat poskusnega izpita ne vodi na ${view}`);
}

// NPZ in matura (slovenska OŠ in SŠ): pripravljenost, »Vadi« pri šibki temi, pretekle pole (samo povezave na ric.si).
async function examsView(p, label) {
  await tab(p, "exams");
  await expectVisible(p, "#exams-content .exam-ready", "NPZ in matura: pripravljenost");
  await expectVisible(p, '#exam-papers .pp-row a[href^="https://www.ric.si/mma/"]', "pretekle pole");
  await screen(p, `npz-matura-pole-${label}`);
  // Poskusni izpit na naši poli (public/our-paper.js openExamSim): uvod → pisanje z uro → ocena po točkovniku →
  // rezultat po temah; po zaprtju je rezultat na strani (Tvoje poskusne pole).
  await click(p, "#exam-papers .pp-sim", { wait: 500 });
  await expectVisible(p, ".pv.op-sim [data-sim-start]", "poskusni izpit: uvod", 8000);
  await screen(p, `poskusni-izpit-uvod-${label}`);
  await click(p, ".pv.op-sim [data-sim-start]", { wait: 300 });
  await expectVisible(p, ".pv.op-sim .op-timer", "poskusni izpit: ura");
  if (await p.locator(".pv.op-sim .op-sol, .pv.op-sim [data-op-show]").count()) throw new Error("poskusni izpit: rešitve so vidne med pisanjem");
  await screen(p, `poskusni-izpit-pisanje-${label}`);
  await click(p, ".pv.op-sim [data-sim-finish]", { wait: 300 });
  await expectVisible(p, ".pv.op-sim .op-pick [data-sim-pt]", "poskusni izpit: ocena po točkovniku");
  await click(p, ".pv.op-sim .op-pick [data-sim-pt]:last-child", { wait: 100 });
  await screen(p, `poskusni-izpit-ocena-${label}`);
  await click(p, ".pv.op-sim [data-sim-save]", { wait: 800 });
  await expectVisible(p, ".pv.op-sim .op-sim-result", "poskusni izpit: rezultat", 8000);
  await screen(p, `poskusni-izpit-rezultat-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre poskusnega izpita");
  await expectVisible(p, "#exams-content .exam-sims .sim-list li", "Tvoje poskusne pole", 8000);
  // Naša pola (public/our-paper.js openOurPaper): izbirni odgovor z dotikom, rešitve samo na koncu (»Preveri rešitve«).
  await click(p, "#exam-papers .pp-ours", { wait: 500 });
  await expectVisible(p, ".pv.op [data-op-finish]", "naša pola: Preveri rešitve", 8000);
  if (await p.locator(".pv.op .op-sol, .pv.op [data-op-show]").count()) throw new Error("naša pola: rešitve so vidne pred koncem");
  if (await p.locator(".pv.op [data-op-ch]").count()) {
    await click(p, ".pv.op [data-op-ch]", { wait: 100 });
    if ((await p.locator(".pv.op [data-op-ch]").first().getAttribute("aria-pressed")) !== "true") throw new Error("naša pola: dotik ne izbere odgovora");
  }
  await screen(p, `nasa-pola-izbira-${label}`);
  await click(p, ".pv.op [data-op-finish]", { wait: 300 });
  await expectVisible(p, ".pv.op .op-sol", "naša pola: rešitve na koncu");
  await screen(p, `nasa-pola-resitve-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre naše pole");
  await click(p, "#exams-content [data-er-practice]", { wait: 500 });
  await expectVisible(p, "#view-topic #practice .task", "vaja šibke teme");
  await click(p, "#back-to-path", { wait: 300 });
  if ((await currentView(p)) !== "view-exams") throw new Error("»Nazaj« z vaje šibke teme ne vodi v NPZ in maturo");
  // »Rešuj z inštruktorjem« pri poli: nov pogovor z vnaprej napisanim sporočilom (ne pošlje ga samo).
  await click(p, "#exam-papers .pp-tutor", { wait: 500 });
  if ((await currentView(p)) !== "view-chat") throw new Error("»Rešuj z inštruktorjem« ne odpre inštruktorja");
  if (!(await p.inputValue("#input")).trim()) throw new Error("»Rešuj z inštruktorjem«: sporočilo ni pripravljeno");
  await p.fill("#input", "");
  await tab(p, "exams");
  await expectVisible(p, '#exam-papers .pp-row', "pretekle pole po vrnitvi");
  // »Odpri preneseno polo«: majhen PDF (ne prava pola RIC) se odpre v napravi, naloga dobi »Pomoč pri tej nalogi«.
  // EVKLID_PREVERI_POLA=<pot do prenesene pole>: ročni preizkus s pravo polo (samo lokalno, nikoli v repozitorij).
  const real = process.env.EVKLID_PREVERI_POLA;
  const pdf = real ? { name: "pola.pdf", mimeType: "application/pdf", buffer: fs.readFileSync(real) } : { name: "pola.pdf", mimeType: "application/pdf", buffer: tinyPdf(SAMPLE) };
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli", 15000);
  const found = await p.locator(".pv .pv-task").count();
  if (real ? !found : found !== 2) throw new Error(`prenesena pola: najdenih nalog ${found}, pričakovani 2`);
  if (real) console.log(`prenesena pola (${label}): ${await p.locator(".pv .pv-help").count()} gumbov za ${found} območij`);
  await expectVisible(p, ".pv .pv-page canvas[width]:not([width='0'])", "izris strani prenesene pole", 15000);
  await screen(p, `prenesena-pola-${label}`);
  await click(p, ".pv [data-pv-close]", { wait: 200 });
  if (await p.locator(".pv").count()) throw new Error("prenesene pole ni mogoče zapreti");
  // »Pomoč pri tej nalogi«: nov pogovor, v enem sporočilu izrez naloge (slika) in besedilo.
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli", 15000);
  await click(p, ".pv .pv-task .pv-help", { wait: 800 });
  if ((await currentView(p)) !== "view-chat") throw new Error("»Pomoč pri tej nalogi« ne odpre inštruktorja");
  await expectVisible(p, "#messages .msg.user", "sporočilo z nalogo iz pole", 10000);
  const sent = await p.locator("#messages .msg.user").last().innerText();
  if (!/1/.test(sent) || !(await p.locator("#messages .msg.user").last().locator("img, .photo-note").count())) throw new Error("»Pomoč pri tej nalogi«: v sporočilu ni naloge s sliko");
  await screen(p, `prenesena-pola-pomoc-${label}`);
  await tab(p, "exams");
  await expectVisible(p, '#exam-papers .pp-row', "pretekle pole po pomoči pri nalogi");
  // Pola ostane v pomnilniku: »Odpri preneseno polo« jo po pomoči odpre znova brez izbire datoteke; Esc jo pozabi.
  await p.locator("#exam-papers .pp-local").first().click();
  await expectVisible(p, ".pv .pv-task .pv-help", "ponovno odprta pola po pomoči", 15000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre ponovno odprte pole");
  // Ista pola na telefonski širini (360 px): brez vodoravnega drsenja, gumb za pomoč viden.
  const size = p.viewportSize();
  await p.setViewportSize({ width: 360, height: 740 });
  await p.locator("#exam-papers [data-pp-local]").first().setInputFiles(pdf);
  await expectVisible(p, ".pv .pv-task .pv-help", "naloga v preneseni poli na telefonu", 15000);
  await expectVisible(p, ".pv .pv-page canvas[width]:not([width='0'])", "izris strani na telefonu", 15000);
  await screen(p, `prenesena-pola-360-${label}`);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre prenesene pole");
  await p.setViewportSize(size);
  // Naloga pole, omenjena v klepetu (public/naloga-pole.js): manjkajoča pola → gumbi; nato naša naloga z opombo,
  // »Odpri v Evklidovi poli« in izvirnik (napačna pola RIC se ne odpre, prava se odpre).
  await tab(p, "chat");
  await p.fill("#input", "matura mat OR 2024 naloga B4");
  await click(p, "#send", { wait: 500 });
  await expectVisible(p, ".paper-note [data-np-add]", "vprašanje po izpitni poli v klepetu");
  await screen(p, `naloga-pole-vprasanje-${label}`);
  await click(p, ".paper-note [data-np-add]:nth-child(2)", { wait: 800 }); // 2. izpitna pola
  await expectVisible(p, ".paper-note [data-np-ours]", "Evklidova naloga v klepetu", 8000);
  const asked = await p.locator("#messages .msg.user").last().innerText();
  if (!/B4\. naloga/.test(asked) || /pola 2/.test(asked)) throw new Error(`naloga pole v klepetu: nepričakovano sporočilo »${asked.slice(0, 120)}«`);
  await p.waitForFunction(() => !document.querySelector("#send")?.disabled, null, { timeout: 8000 }).catch(() => {});
  await screen(p, `naloga-pole-klepet-${label}`);
  await p.locator(".paper-note [data-np-file]").last().setInputFiles({ ...pdf, name: "M241-401-1-1.pdf" });
  await p.waitForTimeout(300);
  if (await p.locator(".pv").count()) throw new Error("izvirnik: odprla se je napačna pola (1 namesto 2)");
  await p.locator(".paper-note [data-np-file]").last().setInputFiles({ ...pdf, name: "M241-401-1-2.pdf" });
  await expectVisible(p, ".pv .pv-page", "izvirnik iz klepeta", 15000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  await click(p, ".paper-note [data-np-ours]", { wait: 800 });
  await expectVisible(p, ".pv.op .op-task", "Evklidova pola iz klepeta", 8000);
  await p.keyboard.press("Escape");
  await p.waitForTimeout(200);
  if (await p.locator(".pv").count()) throw new Error("Esc ne zapre Evklidove pole, odprte iz klepeta");
  await tab(p, "exams");
  // Pole sledijo čipom na vrhu; »Druge pretekle pole« odpre izbiro po korakih (drobtine vrnejo korak, izbira ga zapre).
  if (await p.locator("#exam-papers .lp-opt").count()) throw new Error("pri polah je še drug izbirnik šole/izpita");
  await click(p, "#exam-papers [data-pp-other]", { wait: 200 });
  await click(p, "#exam-papers .lp-crumb[data-pp-step=\"exam\"]", { wait: 200 });
  await expectVisible(p, "#exam-papers .lp-opt", "izbira izpita pri polah");
  await click(p, "#exam-papers .lp-opt", { wait: 200 });
}

async function games(p, label) {
  await tab(p, "games");
  await expectVisible(p, "#games-content .gm-portal", "igre");
  await screen(p, `igre-${label}`);
  // strani mreže (60 iger na stran): druga stran ima igre, nato nazaj na prvo
  if (await p.locator("#games-content .gm-pager").count()) {
    await click(p, '#games-content .gm-pager [data-page="1"]', { wait: 300 });
    const cur = await p.locator("#games-content .gm-pager [aria-current]").textContent();
    if (cur.trim() !== "2") throw new Error(`strani iger: po kliku na 2 je izbrana stran ${cur}`);
    if (!(await p.locator("#games-content .gm-sec .gm-tile").count())) throw new Error("strani iger: druga stran je prazna");
    await click(p, '#games-content .gm-pager [data-page="0"]', { wait: 300 });
  }
  const tile = p.locator("#games-content .gm-tile:not(.gm-locked)").first();
  if (!(await tile.count())) throw new Error("ni odklenjene igre");
  await tile.click();
  await expectVisible(p, ".gm-play [data-act=play]", "začetek igre");
  await screen(p, `igra-${label}`);
  await p.evaluate(() => (window.__fastGames = true));
  await click(p, ".gm-play [data-act=play]", { wait: 200 });
  // Do konca igre: brez odgovorov se čas za nalogo izteče in igra porabi vsa življenja.
  const over = () => p.locator(".gm-end").isVisible();
  for (let i = 0; i < 240 && !(await over()); i++) await p.waitForTimeout(250); // do 60 s (počasen stroj, igra brez časovne meje)
  await p.evaluate(() => (window.__fastGames = false));
  if (!(await over())) throw new Error("igra se ni končala (brez odgovorov bi morala izgubiti vsa življenja)");
  await settle(p, 400);
  await screen(p, `igra-konec-${label}`);
  await click(p, ".gm-end [data-act=exit]");
  await expectVisible(p, "#games-content .gm-portal", "igre po koncu igre");
}

// Laboratorij (public/laboratorij.js): seznam poskusov, odprt poskus s simulacijo; Nazaj in Esc vrneta na seznam,
// »Odpri temo v učbeniku« odpre lekcijo.
async function lab(p, label) {
  await tab(p, "lab");
  await expectVisible(p, "#view-lab .lab-card", "poskusi v laboratoriju");
  await screen(p, `laboratorij-${label}`);
  const opened = "#view-lab .lab-mount .demo-reset, #view-lab .lab-locked";
  await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
  await expectVisible(p, opened, "odprt poskus");
  await screen(p, `poskus-${label}`);
  // »Vprašaj inštruktorja« v poskusu (odklenjenem): klepet z vpisanim vprašanjem, gumb »Nazaj na: …« vrne v isti poskus.
  const ask = p.locator("#view-lab [data-lab-ask]");
  if (await ask.count()) {
    const naslov = ((await p.locator("#view-lab .lab-title span").textContent()) || "").trim();
    await ask.click();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-chat") throw new Error("»Vprašaj inštruktorja« v poskusu ne odpre klepeta");
    if (!(await p.locator("#input").inputValue()).includes(naslov)) throw new Error("v klepetu ni vpisano ime poskusa");
    await expectVisible(p, "#chat-return", "gumb »Nazaj na: …« v klepetu");
    if (!((await p.locator("#chat-return").textContent()) || "").includes(naslov)) throw new Error("gumb »Nazaj na: …« nima imena poskusa");
    // Faza B: vrstica »Inštruktor bo videl …« in posnetek stanja (server/instruktor/ucni-kontekst.js) z naslednjim sporočilom.
    await expectVisible(p, "#chat-kontekst", "vrstica »Inštruktor bo videl …«");
    await screen(p, `poskus-vprasaj-${label}`);
    await p.locator("#input").fill(`${await p.locator("#input").inputValue()}zakaj?`);
    const [req] = await Promise.all([
      p.waitForRequest((r) => r.method() === "POST" && /\/api\/conversations\/\d+\/messages$/.test(r.url()), { timeout: 10000 }),
      p.locator("#send").click(),
    ]);
    const k = JSON.parse(req.postData() || "{}").kontekst;
    if (k?.sourceType !== "lab" || !k.sourceId) throw new Error(`sporočilo iz poskusa nima posnetka stanja (${JSON.stringify(k)})`);
    if (!k.parameters?.length) throw new Error("posnetek poskusa nima nobene nastavitve");
    await (await req.response())?.finished(); // odgovor (SSE) do konca, preden zapustimo klepet
    await settle(p, 500);
    if (await p.locator("#chat-kontekst").isVisible()) throw new Error("vrstica »Inštruktor bo videl …« ostane po poslanem sporočilu");
    await click(p, "#chat-return", { wait: 300 });
    if ((await currentView(p)) !== "view-lab") throw new Error("»Nazaj na: …« ne vrne v laboratorij");
    await expectVisible(p, "#view-lab .lab-mount .demo-reset", "isti poskus po vrnitvi iz klepeta");
    if (((await p.locator("#view-lab .lab-title span").textContent()) || "").trim() !== naslov) throw new Error("po vrnitvi iz klepeta je odprt drug poskus");
    // Tipka Nazaj v klepetu vodi prav tako nazaj v poskus.
    await ask.click();
    await settle(p, 300);
    await p.locator("#input").fill("");
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-lab" || !(await p.locator("#view-lab .lab-mount .demo-reset").count())) throw new Error("tipka Nazaj iz klepeta ne vrne v poskus");
  }
  // »Povečaj risbo« (ozek zaslon): tipka Nazaj zapre le povečavo, poskus ostane odprt; ozadje ni več neodzivno (inert).
  const zoom = p.locator("#view-lab .lab-mount .lab-zoom");
  if ((await zoom.count()) && (await zoom.isVisible())) {
    await zoom.click();
    await expectVisible(p, "#view-lab .demo-stage.lab-povecano", "povečana risba");
    await screen(p, `poskus-povecan-${label}`);
    await p.goBack();
    await settle(p, 300);
    if (await p.locator(".lab-povecano").count()) throw new Error("Nazaj ne zapre povečave risbe");
    if (!(await p.locator(opened).first().isVisible())) throw new Error("Nazaj je s povečavo zaprl tudi poskus");
    if (await p.locator("[inert]").count()) throw new Error("po zaprti povečavi je del strani ostal neodziven (inert)");
    // poskus se zapre med odprto povečavo (drug pogled): inert mora izginiti
    await zoom.click();
    await expectVisible(p, "#view-lab .demo-stage.lab-povecano", "povečana risba");
    await p.evaluate(() => document.querySelector("#view-lab .lab-mount").replaceChildren());
    await p.waitForFunction(() => !document.querySelector("[inert]"), null, { timeout: 3000 }).catch(() => { throw new Error("odstranjen poskus med povečavo: stran je ostala neodzivna (inert)"); });
    await p.goBack();
    await settle(p, 300);
    await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
    await expectVisible(p, opened, "odprt poskus");
  }
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-lab") throw new Error("Nazaj v poskusu ne vodi na seznam laboratorija");
  await expectVisible(p, "#view-lab .lab-card", "seznam po tipki Nazaj");
  await click(p, "#view-lab .lab-card [data-lab-open]", { wait: 300 });
  await expectVisible(p, opened, "odprt poskus");
  await p.keyboard.press("Escape");
  await expectVisible(p, "#view-lab .lab-card", "seznam po Esc");
  await click(p, "#view-lab .lab-card [data-lab-topic]", { wait: 300 });
  await expectVisible(p, "#view-textbook .tb-title", "tema učbenika iz laboratorija");
  // Tipka Nazaj iz te lekcije vrne v Laboratorij (ne na kazalo učbenika); nato znova v isto temo.
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-lab") throw new Error("Nazaj iz lekcije, odprte v laboratoriju, ne vrne v laboratorij");
  await click(p, "#view-lab .lab-card [data-lab-topic]", { wait: 300 });
  await expectVisible(p, "#view-textbook .tb-title", "tema učbenika iz laboratorija");
  // Iz lekcije en dotik nazaj v isti poskus (»Uči se«: povezava iz kataloga, textbook.js .tb-links).
  await expectVisible(p, "#view-textbook .tb-link[data-tb-lab]", "povezava »Poskus v laboratoriju« v lekciji");
  await screen(p, `lekcija-povezave-${label}`);
  await click(p, "#view-textbook .tb-link[data-tb-lab]", { wait: 400 });
  await expectVisible(p, "#view-lab .lab-stage", "poskus iz lekcije");
  if ((await currentView(p)) !== "view-lab") throw new Error("povezava iz lekcije ne odpre zavihka Laboratorij");
  await click(p, "#view-lab [data-lab-back]", { wait: 300 });
}

async function views(p, label) {
  for (const v of ["corner", "progress", "settings", "league", "schedule"]) {
    await step(p, `${v}-${label}`, async () => {
      await tab(p, v);
      await settle(p, 300);
      if ((await currentView(p)) !== `view-${v}`) throw new Error(`zavihek ${v} se ni odprl`);
      await screen(p, `${v}-${label}`);
    });
  }
}

// Nastavitve so v skupinah (<details>, index.html): pred dotikom polja v zaprti skupini jo odpremo.
const odpriSkupino = (p, sel) =>
  p.evaluate((sel) => {
    for (let d = document.querySelector(sel)?.closest("details"); d; d = d.parentElement?.closest("details")) d.open = true;
  }, sel);
async function settingsChange(p) {
  await tab(p, "settings");
  await odpriSkupino(p, '#settings-form select[name="data_mode"]');
  const sel = p.locator('#settings-form select[name="data_mode"]');
  await sel.selectOption("lite");
  await click(p, '#settings-form button[type="submit"]', { wait: 300 });
  await expectVisible(p, "#settings-saved", "»Shranjeno«");
  const saved = await p.evaluate(async () => {
    const id = localStorage.getItem("studentId");
    return (await (await fetch(`/api/students/${id}`)).json()).settings.data_mode;
  });
  if (saved !== "lite") throw new Error(`nastavitev ni shranjena (${saved})`);
  await sel.selectOption("auto");
  await click(p, '#settings-form button[type="submit"]', { wait: 300 });
}

// Nastavitve na telefonu (j 25. 11. 2026: bile so 8,9 zaslona): skupine, privzeto odprta le Učenje, so skupaj največ
// NASTAVITVE_ZASLONOV zaslonov; kartica Varnost (stiska, starši) je vidna brez dotika (ni v zaprti skupini).
const NASTAVITVE_ZASLONOV = 3.5;
async function nastavitveTelefon(p) {
  await tab(p, "settings");
  await p.evaluate(() => document.querySelectorAll("#view-settings details[data-skupina]").forEach((d) => (d.open = d.dataset.skupina === "ucenje")));
  await settle(p, 300);
  const r = await p.evaluate(() => {
    const v = document.querySelector("#view-settings");
    const s = document.querySelector("#safety-card");
    const glave = [...v.querySelectorAll(".set-grp > summary")].filter((x) => x.getClientRects().length);
    return {
      // Merilo je zaslon pokončno (j 25. 11.: 8,9 → 3,1 zaslona na telefonu pokončno). Ležeče je zaslon 390 px nizek,
      // zato se šteje v višinah pokončnega zaslona (daljša stranica), sicer bi isto besedilo štelo dvakrat več zaslonov.
      zasloni: v.scrollHeight / Math.max(innerHeight, innerWidth),
      varnost: !!s && s.getClientRects().length > 0 && !s.closest("details") && !!s.textContent.trim(),
      glave: glave.length,
      nizke: glave.filter((x) => x.getBoundingClientRect().height < 44).length,
    };
  });
  if (r.zasloni > NASTAVITVE_ZASLONOV) throw new Error(`Nastavitve so dolge ${r.zasloni.toFixed(1)} zaslona (največ ${NASTAVITVE_ZASLONOV})`);
  if (!r.varnost) throw new Error("kartica Varnost ni vidna brez dotika");
  if (r.glave < 4 || r.nizke) throw new Error(`glave skupin: ${r.glave}, nižjih od 44 px: ${r.nizke}`);
  await screen(p, "nastavitve-skupine");
  // Dotik glave odpre skupino in pokaže njeno vsebino, drugi dotik jo zapre.
  await click(p, '#view-settings [data-skupina="videz"] > summary', { wait: 200 });
  await expectVisible(p, "#appearance", "Videz po dotiku glave skupine");
  await click(p, '#view-settings [data-skupina="videz"] > summary', { wait: 200 });
  if (await p.locator("#appearance").isVisible()) throw new Error("drugi dotik ne zapre skupine Videz");
}

async function schedule(p) {
  await tab(p, "schedule");
  await click(p, '#view-schedule [data-act="lesson"]');
  await p.fill('#sch-lesson-form input[name="name"]', "Matematika");
  await p.selectOption('#sch-lesson-form select[name="period"]', "2");
  await click(p, '#sch-lesson-form button.primary', { wait: 300 });
  await expectVisible(p, "#view-schedule .sch-lesson", "ura v urniku");
  await click(p, '#view-schedule [data-act="event"]');
  const d = new Date(Date.now() + 10 * 864e5).toISOString().slice(0, 10);
  await p.fill('#sch-event-form input[name="subject"]', "Matematika");
  await p.fill('#sch-event-form input[name="date"]', d);
  await click(p, '#sch-event-form button.primary', { wait: 400 });
  // Nov test s predmetom aplikacije odpre izbiro sklopov: izberemo prvega in shranimo.
  if (await p.locator('#sch-event-form input[name="unit"]').count()) {
    await p.locator('#sch-event-form input[name="unit"]').first().check();
    await click(p, '#sch-event-form button.primary', { wait: 400 });
  }
  await expectVisible(p, '#view-schedule [data-event]', "test v urniku");
  await screen(p, "urnik-izpolnjen");
}

// Skeniraj nalogo: vpis (fotografija v preizkusnem načinu ne bere), rešitev po korakih, metode, graf, premica.
async function scan(p, label) {
  await tab(p, "scan");
  await expectVisible(p, '#view-scan [data-act="type"]', "skeniranje");
  await screen(p, `skeniraj-${label}`);
  await click(p, '#view-scan [data-act="type"]');
  await p.fill("#scan-input", "(x+1)/2 - (x-1)/3 = 1");
  await expectVisible(p, "#view-scan .scan-preview .katex", "predogled naloge");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await expectVisible(p, "#view-scan .scan-answer .scan-badge.ok", "preverjena rešitev");
  await click(p, '#view-scan [data-act="next"]');
  await click(p, '#view-scan [data-why="1"]');
  await expectVisible(p, "#view-scan .scan-why", "razlaga koraka");
  await click(p, '#view-scan [data-act="all"]');
  await screen(p, `skeniraj-linearna-${label}`);
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "2x^2+3x-2=0");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await click(p, '#view-scan [data-method="1"]', { wait: 200 });
  await click(p, '#view-scan [data-act="all"]');
  await expectVisible(p, "#view-scan .scan-graph-host canvas", "graf");
  await screen(p, `skeniraj-kvadratna-${label}`);
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "2x - 3 < 5x + 6");
  await click(p, '#view-scan [data-act="solve"]', { wait: 300 });
  await expectVisible(p, "#view-scan .scan-nl-svg", "številska premica");
  await click(p, '#view-scan [data-act="edit"]');
  await p.fill("#scan-input", "sqrt(x+3) = x - 3");
  await click(p, '#view-scan [data-act="solve"]', { wait: 600 });
  await expectVisible(p, "#view-scan .scan-ai-state", "naloga za AI (preizkusni način)");
  await click(p, '#view-scan [data-act="new"]', { wait: 200 });
  await expectVisible(p, "#view-scan .scan-hist .list-row", "zadnje naloge");
  await screen(p, `skeniraj-zgodovina-${label}`);
}

// Predmet v menijih zgoraj (public/subject-switch.js): menjava pod klobukom (meni ostane odprt)
// in v meniju profila (meni se zapre); na koncu spet prvotni predmet.
async function subjectSwitch(p, lbl) {
  await tab(p, "path");
  const label = (pop) => p.locator(`${pop} .subj-sw-btn b`).innerText().then((x) => x.trim());
  await click(p, ".topbar .brand", { wait: 300 });
  await expectVisible(p, "#quick-pop .subj-sw-btn", "predmet pod klobukom");
  const first = await label("#quick-pop");
  await click(p, "#quick-pop .subj-sw-btn", { wait: 200 });
  await expectVisible(p, "#quick-pop .subj-sw-opt[aria-checked=false]", "seznam predmetov pod klobukom");
  await screen(p, `predmet-klobuk-${lbl}`);
  const other = p.locator("#quick-pop .subj-sw-opt[aria-checked=false]").first();
  const want = (await other.innerText()).trim();
  await other.click();
  await settle(p, 700);
  if (!(await p.locator("#quick-pop").isVisible())) throw new Error("po menjavi predmeta se meni pod klobukom zapre");
  if ((await label("#quick-pop")) !== want) throw new Error(`predmet pod klobukom: pričakoval »${want}«, vidim »${await label("#quick-pop")}«`);
  await expectVisible(p, "#quick-pop .qs-row", "naslednji korak v novem predmetu");
  await p.keyboard.press("Escape");
  await click(p, "#profile-btn", { wait: 300 });
  if ((await label("#profile-pop")) !== want) throw new Error("meni profila ne kaže novega predmeta");
  await click(p, "#profile-pop .subj-sw-btn", { wait: 200 });
  await screen(p, `predmet-profil-${lbl}`);
  await p.locator("#profile-pop .subj-sw-opt").filter({ has: p.getByText(first, { exact: true }) }).first().click();
  await settle(p, 700);
  if (await p.locator("#profile-pop").isVisible()) throw new Error("po menjavi predmeta se meni profila ne zapre");
  await click(p, "#profile-btn", { wait: 300 });
  if ((await label("#profile-pop")) !== first) throw new Error("predmet se ni vrnil na prvotnega");
  await p.keyboard.press("Escape");
}

async function profileMenu(p) {
  await click(p, "#profile-btn");
  await expectVisible(p, "#profile-pop .pm-item", "meni profila");
  await screen(p, "meni-profila");
  const others = p.locator("#profile-pop .pm-student[aria-checked=false]");
  if (await others.count()) {
    const name = (await others.first().locator("span[dir=auto]").innerText()).trim();
    await others.first().click();
    await settle(p, 500);
    const now = (await p.locator("#profile-btn .pm-name").innerText()).trim();
    if (now !== name) throw new Error(`menjava profila: pričakoval »${name}«, vidim »${now}«`);
  } else await p.keyboard.press("Escape");
}

async function league(p) {
  await tab(p, "league");
  await expectVisible(p, "#nick-change", "liga");
  // Vzdevek: izbira iz predlogov.
  await click(p, "#nick-change", { wait: 300 });
  const nick = (await visible(p, "#nick-picker [data-nick]").innerText()).trim();
  await click(p, "#nick-picker [data-nick]", { wait: 400 });
  const now = (await p.locator("#league-content .nick b").innerText()).trim();
  if (now !== nick) throw new Error(`vzdevek se ni zamenjal (${now} namesto ${nick})`);
  // Skupina prijateljev: nastane, se pokaže s kodo, zapustimo jo.
  await p.fill("#friends-name", "Šahisti");
  await click(p, '#friends-form button[type="submit"]', { wait: 400 });
  await expectVisible(p, "#league-content .code-chip", "skupina prijateljev");
  await screen(p, "liga-skupina");
  await click(p, "#league-content [data-leave]", { wait: 400 });
  if (await p.locator("#league-content .code-chip").count()) throw new Error("skupine ni bilo mogoče zapustiti");
}

async function flashcards(p) {
  await tab(p, "path");
  await click(p, '#modebar [data-mode="cards"]', { wait: 400 });
  await expectVisible(p, "#fc-add", "kartice");
  await p.fill('#fc-add textarea[name="front"]', "Koliko je 7 · 8?");
  await p.fill('#fc-add textarea[name="back"]', "56");
  await click(p, "#fc-add button.primary", { wait: 400 });
  await expectVisible(p, ".fc-list li", "nova kartica na seznamu");
  if (await p.locator(".fc-list .fc-a").first().isVisible()) throw new Error("odgovor na seznamu kartic je viden pred tapom");
  await screen(p, "kartice");
  // vaja: kartica se obrne, ocena šele po obratu, med vajo ni seznama
  await click(p, "#view-cards [data-start]", { wait: 300 });
  await expectVisible(p, "#view-cards .fc-flip", "kartica za vajo");
  if (await p.locator("#view-cards .fc-list").count()) throw new Error("med vajo je viden seznam kartic");
  if (await p.locator("#view-cards .fc-face-back").isVisible()) throw new Error("odgovor viden pred obratom");
  await click(p, "#view-cards .fc-flip", { wait: 700 });
  await expectVisible(p, "#view-cards .fc-face-back", "hrbet kartice po obratu");
  await screen(p, "kartice-obrnjena");
  // na vrsti je lahko več kartic (tudi vzorčne): oceni vse do konca vaje
  for (let i = 0; i < 20 && !(await p.locator("#view-cards .fc-done").count()); i++) {
    if (!(await p.locator("#view-cards .fc-flip.flipped").count())) await click(p, "#view-cards .fc-flip", { wait: 650 });
    await click(p, '#view-cards .fc-grade [data-act="know"]', { wait: 400 });
  }
  await expectVisible(p, "#view-cards .fc-done", "konec vaje");
  await click(p, "#view-cards [data-back]", { wait: 400 });
  await click(p, ".fc-back");
}

async function feedback(p, label) {
  // Zavihek je na računalniku pod »Jaz«: šteje atribut hidden, ne vidnost.
  const on = await p.locator("#feedback-tab").evaluate((t) => !t.hidden);
  const meTop = await p.locator('.topbar .tab[data-view="me"]').isVisible();
  if (!(on && meTop) && !(await p.locator("#tabbar").evaluate((b) => getComputedStyle(b).display !== "none"))) return;
  await tab(p, "feedback");
  await settle(p, 300);
  if ((await currentView(p)) !== "view-feedback") throw new Error("Mnenje se ni odprlo");
  await screen(p, `mnenje-${label}`);
}

// ---------- scenariji ----------

// Računalnik: »racunalnik« = vse (lokalno, matrika naprav, posnetki); CI teče hkrati »racunalnik-1« (profil Ana, OŠ)
// in »racunalnik-2« (Ana samo z uvodom, nato profila SŠ in fakulteta, meni profila, izpiti), vsak s svojim strežnikom.
async function desktop(browser, app, del = 0) {
  const p = await newPage(browser, false, "pc", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await step(p, "uvod-OS", () => onboard(p, "Ana", ["OSNOVNA_SOLA", "8. razred"]));
  if (del !== 2) await desktopOS(p, app);
  if (del !== 1) await desktopProfili(p);
  await p.context().close();
}

async function desktopOS(p, app) {
  await step(p, "naloga", () => practiceTopic(p, app.db));
  // away: vodič počaka na vrnitev na Učno pot (SŠ uvoda nima več, zato to preveri osnovnošolka).
  await step(p, "zanimanja-vodic", () => intro(p, "Ana", { interests: true, tour: "vse", away: true }));
  await step(p, "dnevni-trening", async () => {
    await click(p, "#xp-card [data-daily]", { wait: 400 });
    await expectVisible(p, "#practice .task, #practice .result, #practice p", "dnevni trening");
    await screen(p, "dnevni-trening");
    await click(p, "#back-to-path");
  });
  await step(p, "nadaljuj", () => quickStart(p));
  await step(p, "predmet-meni", () => subjectSwitch(p, "OS"));
  // Zbirke so na računalniku v meniju profila (na telefonu pod »Jaz«).
  await step(p, "profil-zbirke", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="zbirke"]', { wait: 400 });
    if ((await currentView(p)) !== "view-zbirke") throw new Error("Zbirke se iz menija profila niso odprle");
    await tab(p, "path");
  });
  for (const m of ["review", "test", "cards"]) {
    await step(p, `nacin-${m}`, async () => {
      await tab(p, "path");
      await click(p, `#modebar [data-mode="${m}"]`, { wait: 400 });
      await screen(p, `nacin-${m}`);
      await tab(p, "path");
    });
  }
  await step(p, "ucbenik", () => textbook(p, "OS"));
  await step(p, "klepet", () => chat(p, "OS"));
  await step(p, "kalkulator", () => calculator(p, "OS"));
  await step(p, "laboratorij", () => lab(p, "OS"));
  await step(p, "okna", () => okna(p, "OS"));
  await step(p, "razdelilnik", () => razdelilnik(p, "OS"));
  await step(p, "okna-vsi", () => oknaVsi(p));
  await step(p, "tekmovanja", () => competition(p, "OS"));
  await step(p, "poskusno-tekmovanje", () => contest(p, "OS"));
  await step(p, "npz-matura", () => examsView(p, "OS"));
  await step(p, "npz-trening", () => competition(p, "OS-npz", "exams"));
  await step(p, "npz-poskusni", () => contest(p, "OS-npz", "exams"));
  await step(p, "igre", () => games(p, "OS"));
  await views(p, "OS");
  await step(p, "mnenje", () => feedback(p, "OS"));
  await step(p, "nastavitve", () => settingsChange(p));
  await step(p, "lige", () => league(p));
  await step(p, "kartice", () => flashcards(p));
  await step(p, "urnik", () => schedule(p));
  await step(p, "skeniraj", () => scan(p, "OS"));
  // »Dodaj profil« se da preklicati: Nastavitve in zavihki se vrnejo.
  await step(p, "nov-profil-preklic", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="add"]', { wait: 300 });
    await p.fill('#new-student-form input[name="name"]', "Preklic");
    await click(p, '#new-student-form button[type="submit"]', { wait: 400 });
    await expectVisible(p, "#onboard-form [data-onb-cancel]", "»Prekliči« na uvodu profila");
    await click(p, "#onboard-form [data-onb-cancel]", { wait: 300 });
    if ((await currentView(p)) !== "view-settings") throw new Error("»Prekliči« ne vodi nazaj v Nastavitve");
    if (!(await p.locator(".topbar .tabs").isVisible())) throw new Error("po preklicu so zavihki še skriti");
  });
}

async function desktopProfili(p) {
  // Drugi in tretji profil: »Dodaj profil« iz menija profila.
  for (const [name, levels, lbl, opts] of [
    // SŠ (j, 20. 11. 2026): brez vprašalnika zanimanj in vodiča tudi po prvi nalogi; vodič iz Nastavitev se zapre z Esc.
    ["Bor", ["SREDNJA_SOLA", "2. letnik", "VR"], "SS", { intro: true, noIntro: true }],
    ["Cene", ["UNIVERZA", "UL", "UL-FMF", "UL-FMF-MAT", "1. letnik"], "UNI", {}],
  ]) {
    await step(p, `nov-profil-${lbl}`, async () => {
      await click(p, "#profile-btn");
      await click(p, '#profile-pop [data-act="add"]', { wait: 300 });
      await p.fill('#new-student-form input[name="name"]', name);
      await click(p, '#new-student-form button[type="submit"]', { wait: 400 });
      await onboard(p, name, levels);
      // Prva rešena naloga brez klikanja skozi temo: oznaka v profilu (kot jo shrani odgovor), nato osvežitev.
      if (opts.intro) {
        await p.evaluate(async () => {
          await fetch(`/api/students/${localStorage.getItem("studentId")}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: { first_task: 1 } }) });
        });
        await p.reload();
        if (opts.noIntro) {
          await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 8000);
          await settle(p, 2500);
          if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj v srednji šoli");
          if (await p.locator("#tour").isVisible()) throw new Error("vodič v srednji šoli");
          await tab(p, "settings");
          await odpriSkupino(p, "#tour-again");
          await click(p, "#tour-again", { wait: 200 });
          await closeTour(p, "esc");
        } else await intro(p, name, opts);
      }
    });
    await step(p, `pot-${lbl}`, async () => {
      await click(p, "#xp-card .next-row[data-open]", { wait: 300 });
      await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "stran teme");
      await screen(p, `tema-${lbl}`);
      await click(p, "#back-to-path");
    });
    await step(p, `ucbenik-${lbl}`, () => textbook(p, lbl));
    if (lbl === "UNI") await step(p, "predmet-meni-UNI", () => subjectSwitch(p, lbl));
    await step(p, `klepet-${lbl}`, () => chat(p, lbl));
    if (lbl === "SS") await step(p, `tekmovanja-${lbl}`, () => competition(p, lbl));
    if (lbl === "SS") await step(p, `npz-matura-${lbl}`, () => examsView(p, lbl));
    if (lbl === "UNI")
      await step(p, "faks-brez-npz", async () => {
        if (await p.locator("#exams-tab").evaluate((t) => !t.hidden)) throw new Error("fakulteta ima zavihek NPZ in matura");
      });
    if (lbl === "UNI")
      await step(p, "faks-brez-tekmovanj", async () => {
        if (await p.locator("#competition-tab").evaluate((t) => !t.hidden)) throw new Error("fakulteta ima zavihek Tekmovanja");
      });
    await views(p, lbl);
  }
  await step(p, "meni-profila", () => profileMenu(p));
  // Izpiti: profil v tujem šolskem sistemu (zavihek »Izpiti«). Osvežitev na podstrani (Urnik)
  // preveri tudi, da zgodovina ne odpelje iz aplikacije.
  await step(p, "izpiti", async () => {
    const id = await p.evaluate(() => localStorage.getItem("studentId"));
    // Tuji sistem velja samo za ta korak: telefonski del nadaljuje z istim profilom (prej so bili telefonski
    // posnetki zato v indijskem učnem načrtu, zunanji pregled 25. 11. 2026). Prejšnje nastavitve vrnemo v finally.
    // Cele nastavitve: preklop na IN-CBSE počisti tudi study_program, study_course in subject (server/accounts/settings.js).
    p.prejsnjiId = id;
    p.prejsnjiSistem = await p.evaluate(async (id) => (await (await fetch(`/api/students/${id}`)).json()).settings || null, id);
    await p.evaluate(async (id) => {
      await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: { school_system: "IN-CBSE", educational_track: "SREDNJA_SOLA", curriculum_level: "Class 11", language: "sl" } }) });
    }, id);
    await tab(p, "path"); // po osvežitvi se odpre zadnji zaslon
    await p.reload();
    await settle(p, 500);
    await expectVisible(p, "#view-path #xp-card .hero", `učna pot po osvežitvi (${p.url()})`, 8000);
    await tab(p, "competition");
    await expectVisible(p, "#competition-content [data-comp-train]", "izpiti");
    if (await p.locator("#exams-tab").evaluate((t) => !t.hidden)) throw new Error("regijski sistem ima zavihek NPZ in matura");
    await screen(p, "izpiti");
    await click(p, "#competition-content [data-comp-train]", { wait: 400 });
    await expectVisible(p, "#practice .task", "naloga izpitnega treninga");
    await screen(p, "izpit-trening");
    // Razlaga ob seriji nalog: »Celotna lekcija« odpre lekcijo te teme v učbeniku.
    await expectVisible(p, "#session-side #side-lesson", "razlaga ob nalogi");
    const topic = (await p.locator("#session-side h2").innerText()).trim();
    await click(p, "#side-lesson", { wait: 500 });
    await expectVisible(p, "#view-textbook .tb-title", "lekcija iz razlage ob nalogi");
    const title = (await p.locator("#view-textbook .tb-title").innerText()).trim();
    if (title !== topic) throw new Error(`»Celotna lekcija« odpre »${title}« namesto »${topic}«`);
  });
  if (p.prejsnjiSistem)
    await p
      .evaluate(async ([id, settings]) => {
        await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings }) });
      }, [p.prejsnjiId, p.prejsnjiSistem])
      .catch((e) => problem("pc izpiti", `nastavitev šolskega sistema ni vrnjena: ${e.message.slice(0, 100)}`));
}

// Uči se na telefonu: trije zavihki, zadnji ostane izbran, 3D svet odpre model čez cel zaslon in Nazaj ga zapre.
async function uciPhone(p) {
  for (const v of UCI_TABS) {
    await click(p, `#view-uci [data-uci-tab="${v}"]`, { wait: 300 });
    if ((await currentView(p)) !== `view-${v}`) throw new Error(`zavihek »${v}« v Uči se se ni odprl`);
    const over = await p.evaluate(() => document.documentElement.scrollWidth - innerWidth);
    if (over > 1) throw new Error(`Uči se → ${v}: vodoravno drsenje (${over} px)`);
  }
  await expectVisible(p, "#view-3d .uci-3d-veja", "veje drevesa 3D sveta", 8000);
  await screen(p, "uci-3d");
  await click(p, '#view-3d .uci-3d-veja[data-pot="matematika"]', { wait: 300 });
  await expectVisible(p, "#view-3d .uci-3d-card", "modeli v veji Matematika", 8000);
  await click(p, "#view-3d .uci-3d-card", { wait: 300 });
  // Okvir je istega izvora in si deli glavno nit: gradnja prizora (swiftshader) lahko za nekaj sekund ustavi strani.
  await p.locator(".uci-3d-full iframe").waitFor({ state: "attached", timeout: 20000 }).catch(async () => {
    throw new Error(`3D se ni odprl čez cel zaslon (${await p.evaluate(() => document.querySelectorAll(".uci-3d-full").length)} okvirjev)`);
  });
  const box = await p.locator(".uci-3d-full").boundingBox();
  if (!box || box.width < p.viewportSize().width - 1 || box.height < p.viewportSize().height - 1) throw new Error(`3D ni čez cel zaslon (${JSON.stringify(box)})`);
  const frame = p.frameLocator(".uci-3d-full iframe");
  await frame.locator("#k3-glavni > *").first().waitFor({ state: "attached", timeout: 20000 }).catch(() => {
    throw new Error("stran /3d se v okvirju ni naložila");
  });
  // »Vprašaj inštruktorja« v oknu izbranega dela: klepet z vpisanim vprašanjem, »Nazaj na: …« odpre isti model z istim delom.
  const delGumb = frame.locator(".k3-deli [data-del]").first();
  await delGumb.waitFor({ state: "attached", timeout: 30000 }).catch(() => {
    throw new Error("model v okvirju nima seznama delov");
  });
  const delId = await delGumb.getAttribute("data-del");
  await delGumb.evaluate((b) => b.click());
  await frame.locator(".k3-info .k3-vprasaj").waitFor({ state: "attached", timeout: 15000 }).catch(() => {
    throw new Error("okno dela nima gumba »Vprašaj inštruktorja«");
  });
  await screen(p, "uci-3d-del");
  await frame.locator(".k3-info .k3-vprasaj").evaluate((b) => b.click());
  await settle(p, 400);
  if (await p.locator(".uci-3d-full").count()) throw new Error("»Vprašaj inštruktorja« v 3D ne zapre okvirja");
  if ((await currentView(p)) !== "view-chat") throw new Error("»Vprašaj inštruktorja« v 3D ne odpre klepeta");
  if (!(await p.locator("#input").inputValue()).trim()) throw new Error("v klepetu ni vpisanega vprašanja iz 3D");
  await expectVisible(p, "#chat-return", "gumb »Nazaj na: …« po vprašanju iz 3D");
  await screen(p, "uci-3d-vprasaj");
  await p.locator("#input").fill("");
  await click(p, "#chat-return", { wait: 400 });
  const nazaj3d = (await p.locator(".uci-3d-full iframe").getAttribute("src").catch(() => "")) || "";
  if (!nazaj3d.includes(`del=${encodeURIComponent(delId)}`)) throw new Error(`»Nazaj na: …« ne odpre istega modela in dela (${nazaj3d || "brez okvirja"})`);
  if ((await currentView(p)) !== "view-3d") throw new Error(`pod 3D po vrnitvi iz klepeta je ${await currentView(p)}`);
  await p.goBack();
  await settle(p, 300);
  if (await p.locator(".uci-3d-full").count()) throw new Error("tipka Nazaj ne zapre 3D čez cel zaslon");
  if ((await currentView(p)) !== "view-3d") throw new Error(`po zaprtju 3D je odprt ${await currentView(p)}`);
  // Laboratorij in 3D svet sta zamrznjena (j, 1. 12. 2026, public/uci-se.js UCI_ODPRI_UCBENIK): ob vrnitvi se »Uči se«
  // odpre na Učbeniku, ne na zadnjem zavihku (Laboratorij). Ko j ta dela odmrzne, spet view-lab.
  await click(p, '#view-uci [data-uci-tab="lab"]', { wait: 300 });
  await barTab(p, "path", { wait: 300 });
  await barTab(p, "uci", { wait: 300 });
  if ((await currentView(p)) !== "view-textbook") throw new Error(`»Uči se« se ne odpre na Učbeniku (${await currentView(p)})`);
  // Povezave iz lekcije (katalog): »Poglej v 3D« odpre pravi model čez cel zaslon (Nazaj in Esc sta preverjena zgoraj);
  // »Poskus v laboratoriju« odpre poskus, Nazaj vrne v lekcijo (ne na seznam poskusov). Klik prek DOM in dolgi roki:
  // lekcija s 3D modelom ga gradi na glavni niti in telefon brez grafične kartice med tem skoraj ne riše.
  const uciTb = async (id) => {
    await p.evaluate((id) => window.evklid.openLesson(id), id);
    await expectVisible(p, "#view-textbook .tb-links", `povezave v lekciji ${id}`, 15000);
  };
  const closeLesson = async () => {
    await p.goBack();
    await p.locator("#view-textbook .tb-title").waitFor({ state: "detached", timeout: 15000 }).catch(() => {
      throw new Error("Nazaj ne zapre lekcije");
    });
  };
  await uciTb("BIO-OS-8/dna-in-dedna-informacija");
  // Klik in Esc v enem koraku: okvir se zapre, preden začne graditi prizor.
  const src = await p.evaluate(() => {
    document.querySelector("#view-textbook .tb-link[data-tb-3d]").click();
    const f = document.querySelector(".uci-3d-full iframe")?.getAttribute("src") || "";
    document.dispatchEvent(new KeyboardEvent("keydown", { key: "Escape", bubbles: true, cancelable: true }));
    return f;
  });
  if (!/^\/3d\?vgrajeno=1(&raven=[123])?(&ucenec=\d+)?#[a-z0-9]+(-[a-z0-9]+)*(\?[\w%.-]+=[\w%.-]+(&[\w%.-]+=[\w%.-]+)*)?$/.test(src)) throw new Error(`»Poglej v 3D« v lekciji ne odpre modela (${src || "brez okvirja"})`);
  if (await p.locator(".uci-3d-full").count()) throw new Error("Esc ne zapre 3D modela iz lekcije");
  await closeLesson();
  await uciTb("FIZ-OS-8/gostota");
  await p.evaluate(() => document.querySelector("#view-textbook .tb-link[data-tb-lab]").click());
  await expectVisible(p, "#view-lab .lab-stage", "poskus iz lekcije", 15000);
  await p.goBack();
  await settle(p, 300);
  if ((await currentView(p)) !== "view-textbook") throw new Error(`Nazaj iz poskusa, odprtega v lekciji, odpre ${await currentView(p)} namesto lekcije`);
  await expectVisible(p, "#view-textbook .tb-title", "lekcija po Nazaj iz poskusa");
  await closeLesson();
}

async function phone(browser, app) {
  const p = await newPage(browser, true, "tel", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await settle(p, 500);
  // Profil iz baze se odpre brez uvoda (prvi profil).
  await step(p, "zagon", async () => {
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot na telefonu", 8000);
    if (!(await p.locator("#tabbar").isVisible())) throw new Error("spodnja vrstica ni vidna");
    await screen(p, "pot");
  });
  // Prvi zaslon: vrstica »Skeniraj nalogo« pod današnjim treningom odpre skener (j, 18. 11. 2026).
  await step(p, "tel-pot-skeniraj", async () => {
    await click(p, "#xp-card [data-scan-home]", { wait: 300 });
    if ((await currentView(p)) !== "view-scan") throw new Error("»Skeniraj nalogo« na Učni poti ne odpre skenerja");
    // »←« v skenerju vodi nazaj, od koder je učenec prišel (Učna pot), ne na Jaz.
    await click(p, "#view-scan .me-back", { wait: 300 });
    if ((await currentView(p)) !== "view-path") throw new Error(`»←« iz skenerja, odprtega z Učne poti, odpre ${await currentView(p)}`);
    if (await p.locator('#goal-modes [data-gm="scan"]').count()) throw new Error("»Skeniraj nalogo« je na Učni poti dvakrat (tudi med bližnjicami cilja)");
    await barTab(p, "path", { wait: 300 });
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot po vrnitvi iz skenerja", 8000);
  });
  // Vodič na telefonu: »Ponovi uvodni ogled« v Nastavitvah, vsi koraki (zavihki pod »Jaz« se preskočijo).
  await step(p, "tel-vodic", async () => {
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 300 });
    await odpriSkupino(p, "#tour-again");
    await click(p, "#tour-again", { wait: 200 });
    await closeTour(p, "vse");
    if ((await currentView(p)) !== "view-path") throw new Error("po vodiču ni odprta Učna pot");
  });
  await step(p, "tel-nastavitve-skupine", () => nastavitveTelefon(p));
  // Uči se (Učbenik | Laboratorij | 3D svet, j 4. 11.), Inštruktor in četrto mesto: Tekmovanja ali NPZ/Matura.
  const fourth = await p.locator("#competition-tab-m").getAttribute("data-view");
  for (const v of ["uci", "chat", fourth]) {
    await step(p, `zavihek-${v}`, async () => {
      await barTab(p, v, { wait: 300 });
      if ((await currentMain(p)) !== `view-${v}`) throw new Error(`zavihek ${v} se ni odprl`);
      await screen(p, v);
      if (v === "uci") await uciPhone(p);
      if (v === fourth) {
        if (!(await p.locator("#competition-tab-m").evaluate((b) => b.classList.contains("active")))) throw new Error(`${v} v spodnji vrstici ni označen`);
        if (await p.locator(`#view-${v} .me-back`).isVisible()) throw new Error(`${v} v spodnji vrstici ima gumb »← Jaz«`);
      }
    });
  }
  // Klepet: spodnja vrstica umaknjena, vrstica za pisanje na dnu; kolešček gor jo pokaže, Nazaj v glavi vodi nazaj.
  await step(p, "tel-vrstica", async () => {
    await barTab(p, "chat", { wait: 400 });
    if (await p.locator("#tabbar").isVisible()) throw new Error("spodnja vrstica v klepetu ni skrita");
    const gap = await p.evaluate(() => innerHeight - document.querySelector("#composer").getBoundingClientRect().bottom);
    if (Math.abs(gap) > 1) throw new Error(`vrstica za pisanje ni na dnu (${gap} px)`);
    await revealBar(p);
    const over = await p.evaluate(() => document.querySelector("#composer").getBoundingClientRect().bottom - document.querySelector("#tabbar").getBoundingClientRect().top);
    if (over > 1) throw new Error(`pokazana spodnja vrstica prekrije vrstico za pisanje (${over} px)`);
    await click(p, "#chat-back", { wait: 400 });
    if ((await currentMain(p)) !== `view-${fourth}`) throw new Error(`Nazaj v klepetu vodi na ${await currentMain(p)}`);
  });
  await step(p, "jaz", async () => {
    await barTab(p, "me", { wait: 300 });
    await expectVisible(p, "#view-me .me-head", "Jaz");
    await screen(p, "jaz");
  });
  // Vsaka vrstica v »Jaz« in nazaj (gumb in tipka Nazaj).
  const rows = await p.locator("#view-me [data-go]").evaluateAll((bs) => bs.filter((b) => !b.hidden && b.offsetParent).map((b) => b.dataset.go));
  for (const v of rows) {
    await step(p, `jaz-${v}`, async () => {
      await barTab(p, "me", { wait: 200 });
      await click(p, `#view-me [data-go="${v}"]`, { wait: 400 });
      if ((await currentView(p)) !== `view-${v}`) throw new Error(`»${v}« se ni odprl`);
      await screen(p, `jaz-${v}`);
      await p.goBack();
      await settle(p, 300);
      const now = await currentView(p);
      if (now !== "view-me") throw new Error(`tipka Nazaj z »${v}« vodi na ${now} namesto na »Jaz«`);
    });
  }
  await step(p, "tel-naloga", async () => {
    await barTab(p, "path", { wait: 300 });
    await click(p, "#xp-card .next-row[data-open]", { wait: 400 });
    await expectVisible(p, "#view-topic", "tema");
    await screen(p, "tema");
    if (await p.locator("#t-practice").isVisible()) await click(p, "#t-practice", { wait: 400 });
    if (await p.locator("#ex-next").isVisible()) await click(p, "#ex-next", { wait: 400 });
    await screen(p, "naloga");
    // Plasti: odprta plošča za vnos ali tipkovnica se zapre prva (pogled ostane), naslednji Nazaj vodi na Učno pot.
    const layer = () => p.evaluate(() => document.body.classList.contains("tk-open") || document.body.classList.contains("pad-open"));
    if (await layer()) {
      await p.goBack();
      await settle(p, 300);
      if ((await currentView(p)) !== "view-topic") throw new Error("tipka Nazaj ob odprti tipkovnici zapre temo namesto tipkovnice");
      if (await layer()) throw new Error("tipka Nazaj ne zapre tipkovnice ali plošče za vnos");
    }
    await p.goBack();
    await settle(p, 300);
    if ((await currentView(p)) !== "view-path") throw new Error("tipka Nazaj s teme ne vodi na učno pot");
  });
  await step(p, "tel-nadaljuj", () => quickStart(p));
  await step(p, "tel-klepet", () => chat(p, "tel"));
  await step(p, "tel-osvezitev", async () => {
    // Osvežitev na podstrani (potegni za osvežitev): odpre se isti zaslon brez utripa Učne poti (public/zacetek.js);
    // tipka Nazaj nato vodi po plasteh in aplikacija ostane odprta.
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 300 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-settings", "Nastavitve po osvežitvi", 8000);
    const flash = await p.evaluate(() => window.__potVidna);
    if (flash) throw new Error(`Učna pot je ob odprtju na zadnjem zaslonu utripnila (${flash}×)`);
    if (await p.evaluate(() => document.documentElement.hasAttribute("data-zacetek"))) throw new Error("oznaka data-zacetek je ostala po zagonu");
    await p.goBack();
    await settle(p, 400);
    if ((await currentView(p)) !== "view-me") throw new Error(`tipka Nazaj po osvežitvi v Nastavitvah vodi na ${await currentView(p)} namesto na »Jaz«`);
    await barTab(p, "chat", { wait: 300 });
    await p.goBack();
    await settle(p, 400);
    if (!p.url().startsWith(p.base)) throw new Error(`tipka Nazaj po osvežitvi zapre aplikacijo (${p.url()})`);
    if ((await currentView(p)) !== "view-path") throw new Error(`tipka Nazaj po osvežitvi vodi na ${await currentView(p)}`);
  });
  await step(p, "tel-odprtje", async () => {
    // Odprta tema se po ponovnem odprtju vrne; po več kot 12 urah (ali zapisu drugega profila) se odpre Učna pot.
    await barTab(p, "path", { wait: 300 });
    await click(p, "#xp-card .next-row[data-open]", { wait: 400 });
    await expectVisible(p, "#view-topic .topic-head, #view-topic #practice .task", "tema");
    const rec = await p.evaluate(() => JSON.parse(localStorage.getItem("evklid.zadnji-zaslon") || "null"));
    if (rec?.v !== "topic" || !rec.s) throw new Error(`zadnji zaslon ni zapisan (${JSON.stringify(rec)})`);
    if (rec.p) {
      await p.reload();
      await settle(p, 600);
      await expectVisible(p, "#view-topic .topic-head", "tema po ponovnem odprtju", 8000);
      if (await p.evaluate(() => window.__potVidna)) throw new Error("Učna pot je utripnila pred temo");
    }
    // Popravek zapisa (starost, profil) se uporabi ob naslednjem nalaganju, pred skripti strani (PAGE_HOOKS).
    const old = (patch) => p.evaluate((patch) => sessionStorage.setItem("__zadnjiZaslon", JSON.stringify(patch)), patch);
    await barTab(p, "chat", { wait: 300 });
    await old({ t: Date.now() - 12 * 3600 * 1000 - 60 * 1000 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot po več kot 12 urah", 8000);
    await barTab(p, "chat", { wait: 300 });
    await old({ s: -1 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot ob zapisu drugega profila", 8000);
    await barTab(p, "chat", { wait: 300 });
    await old({ t: Date.now() - 11 * 3600 * 1000 });
    await p.reload();
    await settle(p, 600);
    await expectVisible(p, "#view-chat", "Inštruktor po 11 urah", 8000);
    await barTab(p, "path", { wait: 300 });
  });
  await step(p, "tel-zagon", async () => {
    // Hiter zagon (j 10. 11. 2026: po odprtju je bil zaslon 2–3 s prazen): ob ponovnem odprtju se takoj pokaže posnetek
    // zadnjega zaslona, pravi pogled ga zamenja brez praznega vmesnega izrisa. Meri čas do prve vsebine (mediana treh
    // odprtij). Čas je odvisen od stroja: nad EVKLID_PRAG_ZAGON (privzeto 1500 ms) le opozorilo (CI je lahko počasen),
    // napaka šele nad EVKLID_PRAG_ZAGON_NAPAKA (privzeto 5000 ms, blizu varovala 8 s v zacetek.js) ali če posnetek
    // ni bil prva vsebina (zanesljivo, ne glede na hitrost stroja). Lokalno je ~0,3 s.
    const PRAG = Number(process.env.EVKLID_PRAG_ZAGON) || 1500;
    const NAPAKA = Number(process.env.EVKLID_PRAG_ZAGON_NAPAKA) || 5000;
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 600 });
    await settle(p, 2500); // modul posnetka se naloži 1,5 s po zagonu (ob mirovanju); brez tega na počasnem CI ob prvem odprtju posnetka še ni
    const casi = [];
    for (let i = 0; i < 3; i++) {
      await p.reload();
      await settle(p, 1200);
      await expectVisible(p, "#view-settings:not([data-posnetek])", "Nastavitve po ponovnem odprtju", 8000);
      const z = await p.evaluate(() => ({ ...window.__zagon, ostal: !!document.querySelector("main[data-posnetek]") || document.documentElement.hasAttribute("data-zacetek") || document.documentElement.hasAttribute("data-zacetek-pod"), pot: window.__potVidna }));
      if (z.posnetek == null) throw new Error(`ob odprtju ni posnetka zadnjega zaslona (${JSON.stringify(z)})`);
      if (z.vsebina == null) throw new Error("čas do prve vsebine ni izmerjen");
      if (z.ostal) throw new Error("posnetek ali oznaka zagona je ostala po zagonu");
      if (z.pot) throw new Error(`Učna pot je ob odprtju utripnila (${z.pot}×)`);
      if (z.prazno > 3) throw new Error(`med lupino in vsebino je bilo ${z.prazno} praznih izrisov`);
      // Relativno (neodvisno od hitrosti stroja): prva vsebina je posnetek, ne šele pravi pogled.
      if (z.posnetek > z.vsebina + 50) throw new Error(`posnetek se je pokazal šele po pravem pogledu (${Math.round(z.posnetek)} > ${Math.round(z.vsebina)} ms)`);
      casi.push(Math.round(z.vsebina));
    }
    const med = [...casi].sort((a, b) => a - b)[1];
    notes.push(`zagon na telefonu: prva vsebina po ${casi.join(", ")} ms (mediana ${med} ms, opozorilo nad ${PRAG} ms, napaka nad ${NAPAKA} ms)`);
    if (med > NAPAKA) throw new Error(`prva vsebina ob odprtju šele po ${med} ms (meja ${NAPAKA} ms; meritve ${casi.join(", ")})`);
    if (med > PRAG) {
      notes.push(`OPOZORILO tel-zagon: prva vsebina po ${med} ms (nad ${PRAG} ms; počasen stroj ali počasnejši zagon)`);
      if (process.env.GITHUB_ACTIONS) console.log(`::warning title=tel-zagon::prva vsebina ob odprtju po ${med} ms (nad ${PRAG} ms)`);
    }
    // Zasebnost: posnetek drugega profila se ne pokaže (zapis zadnjega zaslona drugega profila → Učna pot kot prej).
    await p.evaluate(() => sessionStorage.setItem("__zadnjiZaslon", JSON.stringify({ s: -1 })));
    await p.reload();
    await settle(p, 800);
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot ob zapisu drugega profila", 8000);
    if (await p.evaluate(() => window.__zagon.posnetek != null)) throw new Error("pokazal se je posnetek zaslona drugega profila");
    // Brez posnetka (npr. prvič po posodobitvi): okostje namesto praznega zaslona.
    await barTab(p, "me", { wait: 200 });
    await click(p, '#view-me [data-go="settings"]', { wait: 400 });
    await p.evaluate(() => sessionStorage.setItem("__brezPosnetka", "1"));
    await p.reload();
    await settle(p, 800);
    await expectVisible(p, "#view-settings:not([data-posnetek])", "Nastavitve brez posnetka", 8000);
    const o = await p.evaluate(() => window.__zagon);
    if (o.okostje == null || o.posnetek != null) throw new Error(`brez posnetka ni okostja (${JSON.stringify(o)})`);
    await barTab(p, "path", { wait: 300 });
  });
  await step(p, "tel-nazaj", async () => {
    // Plasti: tipkovnica → pogled → »Jaz« → Učna pot; zgodovina se ne nabira.
    const len = () => p.evaluate(() => history.length);
    const back = async (want, what) => {
      await p.goBack();
      await settle(p, 300);
      if (!p.url().startsWith(p.base)) throw new Error(`${what}: Nazaj je zapustil aplikacijo`);
      const now = await currentView(p);
      if (now !== want) throw new Error(`${what}: Nazaj vodi na ${now} namesto na ${want}`);
    };
    await barTab(p, "path", { wait: 300 });
    await barTab(p, "chat", { wait: 300 });
    const n0 = await len();
    for (let i = 0; i < 3; i++) {
      await barTab(p, "me", { wait: 200 });
      await click(p, '#view-me [data-go="progress"]', { wait: 300 });
      await back("view-me", "Napredek");
      await back("view-path", "Jaz");
      await barTab(p, "uci", { wait: 300 });
      await back("view-path", "Uči se");
      await barTab(p, "chat", { wait: 300 });
    }
    if ((await len()) !== n0) throw new Error(`zgodovina se nabira (${n0} → ${await len()} zapisov)`);
    // Evklidova tipkovnica v klepetu: Nazaj jo zapre, pogled ostane.
    await p.evaluate(() => document.querySelector("#sym-btn")?.click());
    await settle(p, 300);
    if (await p.evaluate(() => document.body.classList.contains("tk-open"))) {
      await back("view-chat", "tipkovnica");
      if (await p.evaluate(() => document.body.classList.contains("tk-open"))) throw new Error("Nazaj ne zapre Evklidove tipkovnice");
    } else notes.push("tel-nazaj: tipkovnice ni bilo mogoče odpreti (gumb ni najden)");
    await back("view-path", "Inštruktor");
    // Učna pot: prvi pritisk pokaže obvestilo in aplikacija ostane; brez drugega pritiska se varovalo vrne.
    await p.goBack();
    await settle(p, 300);
    if (!p.url().startsWith(p.base)) throw new Error("prvi pritisk Nazaj na Učni poti je zaprl aplikacijo");
    await expectVisible(p, "#toast", "obvestilo za izhod");
    const txt = (await p.locator("#toast").innerText()).trim();
    if (!/Nazaj/.test(txt) || /nav\./.test(txt)) throw new Error(`napačno obvestilo za izhod: »${txt}«`);
    await screen(p, "nazaj-izhod");
    await p.waitForFunction(() => history.state?.stm === 2, null, { timeout: 6000 }).catch(() => {
      throw new Error("varovalo Učne poti se po obvestilu ni vrnilo");
    });
    if ((await len()) !== n0 - 1 && (await len()) !== n0) throw new Error(`zgodovina po obvestilu: ${await len()} zapisov (prej ${n0})`);
    // Dva pritiska zapored zapustita aplikacijo (v brskalniku prejšnja stran, nameščena aplikacija se zapre).
    p.mayLeave = true;
    await p.goBack();
    await p.waitForTimeout(200);
    await expectVisible(p, "#toast", "obvestilo za izhod (drugič)");
    await p.goBack().catch(() => {});
    await p.waitForTimeout(300);
    const out = p.url();
    await p.goto(p.base + "/");
    await settle(p, 600);
    p.mayLeave = false;
    if (out.startsWith(p.base)) throw new Error("drugi pritisk Nazaj na Učni poti ni zapustil aplikacije");
    await expectVisible(p, "#view-path #xp-card .hero", "Učna pot po vrnitvi", 8000);
  });
  await step(p, "tel-ucbenik", () => textbook(p, "tel"));
  await step(p, "tel-kalkulator", () => calculator(p, "tel"));
  await step(p, "tel-laboratorij", () => lab(p, "tel"));
  await step(p, "tel-okna", () => okna(p, "tel"));
  await step(p, "tel-igre", () => games(p, "tel"));
  await step(p, "tel-skeniraj", () => scan(p, "tel"));
  await step(p, "tel-dostopnost", () => dostopnostTelefon(p));
  await p.context().close();
}

async function accounts(browser, app) {
  const p = await newPage(browser, false, "racun", app.base);
  p.db = app.db;
  await p.goto(app.base + "/");
  await settle(p, 500);
  const email = "stars@primer.si";
  // Nov obiskovalec najprej vidi pristajalno stran (public/pristajalna.js), od tam gre na prijavo.
  await step(p, "pristajalna", async () => {
    await expectVisible(p, "#view-auth .land .land-hero", "pristajalna stran");
    await screen(p, "pristajalna");
    await click(p, '#view-auth .land-hero [data-land="login"]', { wait: 300 });
  });
  await step(p, "prijava-prazna", async () => {
    await expectVisible(p, "#view-auth #auth-form", "prijava");
    await screen(p, "prijava");
    p.allow = [/^401 \/api\/auth\/login$/];
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "napacno-geslo");
    await click(p, '#auth-form button[type="submit"]', { wait: 300 });
    await expectVisible(p, "#auth-form .form-error", "napaka ob napačnem geslu");
    p.allow = [];
  });
  await step(p, "registracija", async () => {
    await click(p, '#view-auth [data-go="register"]');
    await p.fill('#auth-form input[name="name"]', "Mama");
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "geslo1234");
    await p.fill('#auth-form input[name="birth_date"]', "1985-04-02");
    await p.check('#auth-form input[name="accept_privacy"]');
    await p.check('#auth-form input[name="accept_terms"]');
    await screen(p, "registracija");
    await click(p, '#auth-form button[type="submit"]', { wait: 400 });
    // Potrditev e-naslova ni zid pred profilom (#747): najprej obrazec za profil; profil za otroka (soglasje starša)
    // pa šele po potrditvi, zato odda obrazec za otroka zaslon »Potrdi e-naslov«.
    await expectVisible(p, "#child-form", "obrazec za profil pred potrditvijo", 8000);
    await p.check('#child-form input[name="whose"][value="child"]');
    await p.fill('#child-form input[name="name"]', "Miha");
    for (const val of ["OSNOVNA_SOLA", "7. razred"]) await click(p, `#child-form .lp-opt[data-val="${val}"]`);
    await p.selectOption('#child-form select[name="birth_year"]', String(new Date().getFullYear() - 12));
    await p.check('#child-form input[name="consent"]');
    p.allow = [/^403 \/api\/students$/];
    await click(p, '#child-form button[type="submit"]', { wait: 600 });
    await expectVisible(p, "#verify-done", "potrditev e-naslova");
    p.allow = [];
    await screen(p, "potrditev");
    const href = await p.locator('#view-auth a[href*="/api/auth/verify"]').getAttribute("href");
    await p.goto(href);
    await settle(p, 500);
  });
  await step(p, "otrok", async () => {
    await expectVisible(p, "#child-form", "obrazec za otroka", 8000);
    await p.check('#child-form input[name="whose"][value="child"]');
    await p.fill('#child-form input[name="name"]', "Miha");
    for (const val of ["OSNOVNA_SOLA", "7. razred"]) await click(p, `#child-form .lp-opt[data-val="${val}"]`);
    await p.selectOption('#child-form select[name="birth_year"]', String(new Date().getFullYear() - 12));
    // Prvi profil nima gesla profila (j, 2026-10-30): polja ni.
    if (await p.$('#child-form input[name="profile_password"]')) throw new Error("prvi profil sprašuje za geslo profila");
    await p.check('#child-form input[name="consent"]');
    await screen(p, "otrok");
    await click(p, '#child-form button[type="submit"]', { wait: 600 });
    // Pred prvo nalogo ni vprašalnika zanimanj in vodiča (j, 15. 11. 2026).
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot otroka", 8000);
    await settle(p, 1200);
    if (await p.locator(".iq-wrap").count()) throw new Error("vprašalnik zanimanj otroka pred prvo nalogo");
    if (await p.locator("#tour").isVisible()) throw new Error("vodič otroka pred prvo nalogo");
    await screen(p, "pot-otroka");
  });
  await step(p, "racun", async () => {
    await tab(p, "account");
    await settle(p, 500);
    await expectVisible(p, "#view-account #logout-btn", "Račun");
    await screen(p, "racun");
  });
  await step(p, "dodaj-profil", async () => {
    await click(p, "#profile-btn");
    await click(p, '#profile-pop [data-act="add"]', { wait: 400 });
    if ((await currentView(p)) !== "view-account") throw new Error("»Dodaj profil« ne odpre Računa");
  });
  await step(p, "klepet-racun", () => chat(p, "racun"));
  await step(p, "odjava-prijava", async () => {
    await tab(p, "account");
    await settle(p, 400);
    // Delo v prostem času ob odprtem »Jaz« (liga vnaprej) naj steče pred odjavo, kot pri uporabniku, ki ne klikne v 400 ms.
    await p.evaluate(() => new Promise((r) => (window.requestIdleCallback ? requestIdleCallback(() => r(), { timeout: 2500 }) : setTimeout(r, 0))));
    await click(p, "#logout-btn", { wait: 500 });
    await expectVisible(p, "#auth-form", "prijava po odjavi", 8000);
    await p.fill('#auth-form input[name="email"]', email);
    await p.fill('#auth-form input[name="password"]', "geslo1234");
    await click(p, '#auth-form button[type="submit"]', { wait: 600 });
    // Geslo samo enkrat (j, 2026-10-30): po ponovni prijavi z geslom računa profil ne zahteva gesla znova.
    if (await p.$("#lock-overlay")) throw new Error("po ponovni prijavi profil spet zahteva geslo");
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot po prijavi", 8000);
    // Račun z enim profilom: na drugi napravi ni zaslona za geslo profila (j, 2026-10-30), samo prevzem.
    const p2 = await newPage(browser, false, "pc2", app.base);
    try {
      await p2.goto(app.base + "/#prijava");
      await expectVisible(p2, "#auth-form", "prijava na drugi napravi", 8000);
      await p2.fill('#auth-form input[name="email"]', email);
      await p2.fill('#auth-form input[name="password"]', "geslo1234");
      // Profil je odprt na prvi napravi: druga ga prevzame (»Nadaljuj tukaj«).
      p2.allow = [/^409 \/api\/students\/\d+\//];
      await click(p2, '#auth-form button[type="submit"]', { wait: 600 });
      if (await p2.$("#lock-overlay #lock-form")) throw new Error("en profil, pa druga naprava zahteva geslo profila");
      await expectVisible(p2, "#taken-here", "prevzem profila na drugi napravi", 8000);
      await click(p2, "#taken-here", { wait: 800 });
      p2.allow = [];
      await expectVisible(p2, "#view-path #xp-card .hero", "učna pot na drugi napravi", 8000);
    } finally {
      await p2.context().close();
    }
  });
  await step(p, "ucitelj", async () => {
    await p.goto(app.base + "/ucitelj.html");
    await expectVisible(p, "#class-form", "stran za učitelje", 8000);
    if (await p.$("#school-form")) {
      await p.fill('#school-form input[name="name"]', "OŠ Preizkus");
      await click(p, '#school-form button[type="submit"]', { wait: 600 });
      await expectVisible(p, "[data-leave-school]", "šola dodana");
    }
    await p.fill('#class-form input[name="name"]', "7.a");
    await p.selectOption('#class-form select[name="path"]', "MAT-OS-7");
    await click(p, '#class-form button[type="submit"]', { wait: 800 });
    await expectVisible(p, "[data-class] .tc-add", "pregled novega razreda", 8000);
    await p.waitForFunction(() => document.querySelector('.tc-add select[name="topic"]')?.options.length > 2, null, { timeout: 8000 });
    const topic = await p.$eval('.tc-add select[name="topic"] optgroup option', (o) => o.value);
    await p.selectOption('.tc-add select[name="topic"]', topic);
    await click(p, '.tc-add button[type="submit"]', { wait: 800 });
    await expectVisible(p, ".tc-assign li", "naloga razreda dodana", 8000);
    await screen(p, "ucitelj");
  });
  await step(p, "starsi", async () => {
    await p.goto(app.base + "/starsi.html");
    await settle(p, 400);
    await screen(p, "starsi");
  });
  await step(p, "sole", async () => {
    await p.goto(app.base + "/sole");
    await settle(p, 400);
    await screen(p, "sole");
  });
  await p.context().close();
}

// Dostopnost na telefonu (A9): oba menija sta navigacija z aria-current="page" (ne tablist brez zavihkov), napisi
// spodnje vrstice vsaj 12 px, gumbi za dotik na Učni poti, v Napredku in Nastavitvah vsaj 40 px visoki, ločilo »·« in
// datum cilja v vrstici cilja se ne prelomita (nedeljiv presledek, public/datum.js zdruzi).
async function dostopnostTelefon(p) {
  const nastavi = (s) =>
    p.evaluate(async (s) => {
      const id = localStorage.getItem("studentId");
      const r = await fetch(`/api/students/${id}`, { method: "PUT", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ settings: s }) });
      return r.ok;
    }, s);
  const prej = await p.evaluate(async () => (await (await fetch(`/api/students/${localStorage.getItem("studentId")}`)).json()).settings || {});
  if (!(await nastavi({ goal: "test", goal_date: "2027-05-29", goal_reminder: true }))) throw new Error("cilja z datumom ni bilo mogoče nastaviti");
  try {
    await p.goto(p.base + "/");
    await settle(p, 600);
    if (await p.locator('.topbar .tabs[role="tablist"]').count()) throw new Error("zgornji meni ima role=tablist brez zavihkov (role=tab)");
    for (const v of ["path", "progress", "settings"]) {
      await tab(p, v);
      await settle(p, 300);
      if (v === "path") await expectVisible(p, "#view-path .goal-line .gl-edit", "vrstica cilja s »Spremeni«");
      const r = await p.evaluate(() => {
        const vis = (el) => el.getClientRects().length > 0 && getComputedStyle(el).visibility !== "hidden";
        const ime = (el) => `${el.nodeName.toLowerCase()}${el.id ? `#${el.id}` : ""}${[...el.classList].map((c) => `.${c}`).join("")} »${(el.textContent || el.getAttribute("aria-label") || "").trim().slice(0, 24)}«`;
        const tabs = [...document.querySelectorAll("#tabbar .tab")].filter(vis);
        const cur = tabs.filter((t) => t.getAttribute("aria-current") === "page");
        const pogled = [...document.querySelectorAll("main.view:not(.in-okno):not([data-posnetek])")].find((x) => !x.hidden);
        const mali = [...(pogled?.querySelectorAll('button, [role="button"], [role="tab"], [role="switch"], [role="radio"]') || [])]
          .filter((el) => vis(el) && el.getBoundingClientRect().height < 39.5)
          .map((el) => `${ime(el)} ${Math.round(el.getBoundingClientRect().height)} px`);
        const pisava = tabs.map((t) => [t.dataset.view, parseFloat(getComputedStyle(t.querySelector("span") || t).fontSize)]).filter(([, px]) => px < 12);
        const cilj = pogled?.querySelector(".goal-line .gl-text")?.textContent || "";
        return { n: tabs.length, cur: cur.map((t) => t.dataset.view), active: tabs.filter((t) => t.classList.contains("active")).map((t) => t.dataset.view), mali, pisava, cilj };
      });
      if (!r.n) throw new Error(`${v}: spodnja vrstica ni vidna`);
      if (r.cur.length !== 1 || r.cur[0] !== r.active[0]) throw new Error(`${v}: aria-current="page" na [${r.cur}], izbran zavihek [${r.active}]`);
      if (r.pisava.length) throw new Error(`${v}: napis v spodnji vrstici manjši od 12 px: ${r.pisava.map(([k, px]) => `${k} ${px} px`).join(", ")}`);
      if (r.mali.length) throw new Error(`${v}: gumbi nižji od 40 px: ${r.mali.slice(0, 6).join("; ")}`);
      if (r.cilj && (/ ·/.test(r.cilj) || /\d\. \d/.test(r.cilj))) throw new Error(`${v}: ločilo »·« ali datum se lahko prelomi: »${r.cilj}«`);
      if (v === "path" && !r.cilj.includes("2027")) throw new Error(`vrstica cilja brez datuma: »${r.cilj}«`);
    }
    await screen(p, "dostopnost-nastavitve");
  } finally {
    await nastavi({ goal: prej.goal || "sprotno", goal_date: prej.goal_date || "", goal_reminder: prej.goal_reminder !== false });
  }
}

// ---------- tuj jezik (--jezik en …) ----------

// Besedilo lekcije (naslov, razlage, »Razloži drugače«, »Preveri se«) in polja za vnos: tu č, š, ž niso napaka vmesnika.
// Napisi okoli lekcije (»Cilji:«, poskus ob strani, gumbi) pa so vmesnik in se preverijo.
const VSEBINA = [".tb-title", ".tb-crumb", ".tb-section > h2", ".tb-section .explanation", ".tb-alt-body", ".tb-checks", ".katex", "math", "input", "textarea", "select"].join(", ");
// Lastna imena s č, š, ž, ki so prav v vsakem jeziku (cele besede brez ločil); zaenkrat nobeno.
const LASTNA_IMENA = [];
// Vidno besedilo (in aria-label, title, placeholder) odprtega pogleda, zgornje in spodnje vrstice s č, š ali ž.
async function slovenskeCrke(p, izkljuci) {
  return p.evaluate(
    ({ izkljuci, imena }) => {
      const SL = /[čšžČŠŽ]/;
      const vis = (el) => !!(el.offsetParent || el.getClientRects().length) && getComputedStyle(el).visibility !== "hidden";
      const skip = (el) => !el || !vis(el) || el.closest("[hidden], script, style, noscript, [aria-hidden=true]") || el.closest(izkljuci);
      const kje = (el) => {
        const e = el.closest("[id], [class]") || el;
        const cls = typeof e.className === "string" && e.className.trim() ? "." + e.className.trim().split(/\s+/).slice(0, 2).join(".") : "";
        return `${e.nodeName.toLowerCase()}${e.id ? "#" + e.id : ""}${cls}`;
      };
      const out = new Set();
      const add = (el, txt) => {
        const besede = txt.split(/\s+/).filter((w) => SL.test(w) && !imena.includes(w.replace(/[^\p{L}]/gu, "")));
        if (besede.length) out.add(`${kje(el)} »${txt.trim().replace(/\s+/g, " ").slice(0, 70)}«`);
      };
      const view = [...document.querySelectorAll("main.view:not(.in-okno)")].find((v) => !v.hidden);
      for (const root of [view, document.querySelector(".topbar"), document.querySelector("#tabbar")].filter(Boolean)) {
        const w = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
        for (let n; (n = w.nextNode()); ) if (SL.test(n.nodeValue) && !skip(n.parentElement)) add(n.parentElement, n.nodeValue);
        for (const el of root.querySelectorAll("[aria-label], [title], [placeholder]"))
          for (const a of ["aria-label", "title", "placeholder"]) if (SL.test(el.getAttribute(a) || "") && !skip(el)) add(el, `[${a}] ${el.getAttribute(a)}`);
      }
      return [...out];
    },
    { izkljuci, imena: LASTNA_IMENA },
  );
}
async function jezikZaslon(p, ime) {
  await screen(p, ime);
  const najdbe = await slovenskeCrke(p, VSEBINA);
  if (!najdbe.length) return;
  const where = `${p.label} ${ime}`;
  const what = `č/š/ž v vmesniku (${najdbe.length}): ${najdbe.slice(0, 15).join(" | ")}${najdbe.length > 15 ? " …" : ""}`;
  if (JEZIK_STROGO) problem(where, what);
  else opozorila.push({ where, what });
}
// Nov profil v tujem jeziku (država naprave določi šolski sistem), nato Učna pot, učbenik in lekcija.
// Telefon dobi svoj, nov kontekst (brez shranjenega profila), zato gre znova skozi uvod; če bi se odprl obstoječi
// profil, korak uvoda preskoči.
async function tujJezik(browser, app, phone) {
  const p = await newPage(browser, phone, `${phone ? "tel" : "pc"}-${JEZIK}`, app.base);
  await p.goto(app.base + "/");
  await settle(p, 500);
  await step(p, "jezik-uvod", async () => {
    await p.locator("#onboard-form, #view-path #xp-card .hero").first().waitFor({ state: "visible", timeout: 10000 });
    if (!(await p.locator("#onboard-form").isVisible())) return;
    await p.fill('#onboard-form input[name="name"]', "Alex");
    // Koraki šolskega sistema države (npr. Key Stage 3 → Year 8): možnost z »8«, sicer prva.
    for (let i = 0; i < 6; i++) {
      const opts = p.locator("#onboard-form .lp-opt").filter({ visible: true });
      if (!(await opts.count())) break;
      const z8 = opts.filter({ hasText: /\b8\b/ });
      await ((await z8.count()) ? z8 : opts).first().click();
      await settle(p, 100);
    }
    await jezikZaslon(p, "uvod");
    await click(p, '#onboard-form button[type="submit"]', { wait: 300 });
  });
  await step(p, "jezik-pot", async () => {
    await expectVisible(p, "#view-path #xp-card .hero", "učna pot", 10000);
    const st = await p.evaluate(async () => {
      const r = await fetch(`/api/students/${localStorage.getItem("studentId")}`);
      return { lang: document.documentElement.lang, s: r.ok ? (await r.json()).settings || {} : {} };
    });
    if (st.lang !== JEZIK) throw new Error(`stran je v jeziku »${st.lang}« namesto »${JEZIK}«`);
    if (st.s.language !== JEZIK) throw new Error(`profil ima jezik »${st.s.language}« namesto »${JEZIK}«`);
    if (!st.s.school_system || st.s.school_system === "SI") throw new Error(`profil iz tuje države ima šolski sistem »${st.s.school_system}«`);
    notes.push(`${p.label}: šolski sistem ${st.s.school_system}, ${st.s.curriculum_level}`);
    await jezikZaslon(p, "pot");
  });
  await step(p, "jezik-ucbenik", async () => {
    await tab(p, "textbook");
    await expectVisible(p, "#view-textbook .tb-head", "učbenik");
    await jezikZaslon(p, "ucbenik");
  });
  await step(p, "jezik-lekcija", async () => {
    let lesson = p.locator("#tb-body .tb-topic:not(.pending)").first();
    if (!(await lesson.count())) lesson = p.locator("#tb-body .tb-topic").first();
    if (!(await lesson.count())) throw new Error("v učbeniku ni nobene teme");
    await lesson.scrollIntoViewIfNeeded();
    await lesson.click();
    await settle(p, 400);
    await expectVisible(p, "#view-textbook .tb-title", "lekcija");
    await jezikZaslon(p, "lekcija");
  });
  await p.context().close();
}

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
