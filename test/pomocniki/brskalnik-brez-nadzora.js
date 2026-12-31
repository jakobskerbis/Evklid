// Chromium, ki ga test vodi samo prek strani (CDP), brez razhroščevalnika na service workerju.
//
// Zakaj ne Playwright: Playwright se pripne na vsak service worker. Če se stran osveži, medtem ko nov service worker
// čaka na menjavo, je pripet stari service worker včasih obstal takoj po dogodku fetch in osvežitev je visela za vedno.
// Meritev 31. 12. 2026 (ista koda, isti Chromium 1.63.0, veliko zaporednih objav; manjše je boljše): s pripetim
// razhroščevalnikom 6 zastojev v 11 osvežitvah med čakanjem, brez njega 0 v 270 (najdlje 2,1 s); pregled z istim
// brskalnikom v obeh načinih enako. Učenec razhroščevalnika nima, zato bi bil padec lažen (CI 30. in 31. 12. 2026, prej AUDIT-390).
//
// Stran ima samo tisti del vmesnika Playwright, ki ga ti testi potrebujejo, z enakimi imeni in pomenom.
import { spawn } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

const pocakaj = (ms) => new Promise((r) => setTimeout(r, ms));

// Povezava CDP z eno stranjo: ukaz(metoda, parametri) vrne rezultat ali vrže napako.
async function povezi(naslov) {
  const ws = new WebSocket(naslov);
  await new Promise((ok, napaka) => ((ws.onopen = ok), (ws.onerror = () => napaka(new Error("CDP: povezava s stranjo ni uspela")))));
  const cakajo = new Map();
  let id = 0;
  ws.onmessage = (e) => {
    const m = JSON.parse(e.data);
    const c = cakajo.get(m.id);
    if (!c) return;
    cakajo.delete(m.id);
    if (m.error) c.napaka(new Error(`CDP: ${m.error.message}`));
    else c.ok(m.result);
  };
  ws.onclose = () => {
    for (const c of cakajo.values()) c.napaka(new Error("CDP: povezava je zaprta"));
    cakajo.clear();
  };
  return (method, params = {}) =>
    new Promise((ok, napaka) => {
      if (ws.readyState !== WebSocket.OPEN) return napaka(new Error("CDP: povezava je zaprta"));
      cakajo.set(++id, { ok, napaka });
      ws.send(JSON.stringify({ id, method, params }));
    });
}

function stran(ukaz) {
  const izraz = (fn, arg) => `(${fn})(${JSON.stringify(arg) ?? ""})`;
  async function evaluate(fn, arg) {
    const r = await ukaz("Runtime.evaluate", { expression: izraz(fn, arg), awaitPromise: true, returnByValue: true });
    if (r.exceptionDetails) throw new Error(r.exceptionDetails.exception?.description || r.exceptionDetails.text);
    return r.result.value;
  }
  // Med navigacijo se okolje strani zamenja: takrat klic javi napako ali (redko) ne odgovori, zato poskusi znova.
  async function waitForFunction(fn, arg = null, { timeout = 30000, polling = 100 } = {}) {
    const konec = Date.now() + timeout;
    for (;;) {
      if (await Promise.race([evaluate(fn, arg).catch(() => false), pocakaj(Math.min(2000, Math.max(1, konec - Date.now()))).then(() => false)])) return;
      if (Date.now() >= konec) throw new Error(`waitForFunction: ${timeout} ms je poteklo: ${String(fn).slice(0, 160)}`);
      await pocakaj(polling);
    }
  }
  // Konec navigacije: nov dokument (brez oznake starega), naložen do dogodka load.
  async function navigacija(ime, sprozi, timeout) {
    let ura;
    const rok = new Promise((_, napaka) => (ura = setTimeout(() => napaka(new Error(`${ime}: ${timeout} ms je poteklo`)), timeout)));
    try {
      await Promise.race([evaluate(() => void (window.__stariDokument = true)), rok]); // rok velja tudi, če stara stran ne odgovori
      const r = await Promise.race([sprozi(), rok]);
      if (r?.errorText) throw new Error(`${ime}: ${r.errorText}`);
      await Promise.race([waitForFunction(() => !window.__stariDokument && document.readyState === "complete", null, { timeout, polling: 30 }), rok]);
      // osvežitev brez povezave naloži stran brskalnika z napako, ki je tudi »complete«
      if (await Promise.race([evaluate(() => location.protocol === "chrome-error:"), rok])) throw new Error(`${ime}: brskalnik strani ni mogel naložiti`);
    } finally {
      clearTimeout(ura);
    }
  }
  return {
    evaluate,
    waitForFunction,
    waitForTimeout: pocakaj,
    goto: (url, { timeout = 30000 } = {}) => navigacija(`goto ${url}`, () => ukaz("Page.navigate", { url }), timeout),
    reload: ({ timeout = 30000 } = {}) => navigacija("reload", () => ukaz("Page.reload"), timeout),
  };
}

// pot: izvedljiva datoteka Chromiuma (playwright chromium.executablePath()). Vrne { newPage, close }.
export async function brskalnikBrezNadzora(pot) {
  const profil = fs.mkdtempSync(path.join(os.tmpdir(), "evklid-brskalnik-"));
  const proces = spawn(pot, ["--headless=new", "--no-sandbox", "--no-first-run", "--disable-dev-shm-usage", "--remote-debugging-port=0", `--user-data-dir=${profil}`, "about:blank"], { stdio: "ignore", detached: true });
  const koncan = new Promise((r) => (proces.once("exit", r), proces.once("error", r)));
  // Svoja skupina procesov (detached): z brskalnikom se končajo tudi njegovi pomožni procesi, ki pišejo v profil.
  const ugasni = () => {
    try {
      process.kill(-proces.pid, "SIGKILL");
    } catch {
      proces.kill("SIGKILL"); // brez skupin procesov (Windows)
    }
  };
  const pobrisi = () => {
    try {
      fs.rmSync(profil, { recursive: true, force: true, maxRetries: 10, retryDelay: 100 });
    } catch {} // ostanek v začasni mapi ni napaka testa
  };
  // Ko test poteče (--test-force-exit) ali ga kdo ustavi, se »finally« v testu ne izvede: brskalnik ugasnemo tudi takrat,
  // sicer bi v CI obremenjeval stroj med ponovitvijo.
  const obIzhodu = () => (ugasni(), pobrisi());
  const SIGNALI = ["SIGTERM", "SIGINT", "SIGHUP"];
  const obSignalu = (signal) => {
    obIzhodu();
    odjavi();
    process.kill(process.pid, signal); // privzeti konec procesa
  };
  const odjavi = () => {
    process.off("exit", obIzhodu);
    for (const x of SIGNALI) process.off(x, obSignalu);
  };
  process.once("exit", obIzhodu);
  for (const x of SIGNALI) process.once(x, obSignalu);
  const close = async () => {
    ugasni();
    await koncan;
    odjavi();
    pobrisi();
  };
  try {
    // Vrata izbere brskalnik sam in jih zapiše v profil (vzporedni testi si jih ne vzamejo).
    const datoteka = path.join(profil, "DevToolsActivePort");
    let vrata = "";
    for (const konec = Date.now() + 30000; !vrata; ) {
      if (!proces.pid || proces.exitCode !== null || proces.signalCode !== null || Date.now() > konec) throw new Error(`Chromium se ni zagnal: ${pot}`);
      await pocakaj(50);
      vrata = fs.existsSync(datoteka) ? fs.readFileSync(datoteka, "utf8").split("\n")[0].trim() : "";
    }
    const newPage = async () => {
      const cilj = await (await fetch(`http://127.0.0.1:${vrata}/json/new?about:blank`, { method: "PUT" })).json();
      const ukaz = await povezi(cilj.webSocketDebuggerUrl);
      await ukaz("Page.enable");
      return stran(ukaz);
    };
    return { newPage, close };
  } catch (e) {
    await close();
    throw e;
  }
}
