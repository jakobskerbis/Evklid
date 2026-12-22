// Meritev izrisa neskončne table od daleč (načrt neskoncna-tabla-nacrt.md, korak 6 »Hitrost pri pomanjšanem
// pogledu«): čas izrisa okvirja (ms na okvir, manjše je boljše) pri ~2400 potezah in povečavi 0,2.
//
//   node test/zvezek-meritev-izrisa.mjs [--prej <git-rev>] [--okvirjev 60] [--potez 2400] [--posnetki <mapa>]
//
// Meri v brezglavem Chromiumu (Playwright) na tem računalniku, zato je le približek: »iPad« je zaslon 820 × 1180 pri
// dpr 2 in procesorju, upočasnjenem 2×, »telefon« zaslon 390 × 844 pri dpr 3 in upočasnjen 4×. Cilj iz načrta:
// < 16 ms na iPadu, < 33 ms na telefonu. Z --prej <rev> izmeri še public/zvezek/stran.js iz te različice (npr. HEAD~1,
// pred ravnjo podrobnosti) in izpiše oboje. Čas okvirja je trajanje klica requestAnimationFrame (narisi) skupaj z
// rastrom osnove (getImageData ene točke prisili izris platna), kot ga sproži premik s kolescem; štejejo le okvirji, v
// katerih se je pogled premaknil.
import crypto from "node:crypto";
import { execFileSync } from "node:child_process";
import { createRequire } from "node:module";
import { openDb } from "../server/db.js";
import { createApp } from "../server/app.js";
import { vZapis } from "../public/zvezek/poteza.js";

const arg = (ime, privzeto) => {
  const k = process.argv.indexOf(ime);
  return k > 0 ? process.argv[k + 1] : privzeto;
};
const PREJ = arg("--prej", null);
const POSNETKI = arg("--posnetki", null); // mapa za posnetke zaslona (izrez pri povečavi 0,2)
const OKVIRJEV = Number(arg("--okvirjev", 60));
const POTEZ = Number(arg("--potez", 2400));
const OB = [-1600, -800, 4800, 3200];
const POVECAVA = 0.2;
const NAPRAVE = [
  { ime: "iPad", viewport: { width: 820, height: 1180 }, deviceScaleFactor: 2, upocasni: 2, cilj: 16 },
  { ime: "telefon", viewport: { width: 390, height: 844 }, deviceScaleFactor: 3, upocasni: 4, cilj: 33 },
];

// rokopisu podobne poteze (20 točk, ~30 točk strani dolge) v vrsticah čez ves obseg
function poteze() {
  let seme = 7;
  const nak = () => ((seme = (seme * 16807) % 2147483647) / 2147483647);
  const out = [];
  const stolpcev = 60, vrstic = Math.ceil(POTEZ / stolpcev);
  for (let k = 0; k < POTEZ; k++) {
    const x0 = OB[0] + 60 + (k % stolpcev) * ((OB[2] - OB[0] - 120) / stolpcev), y0 = OB[1] + 60 + Math.floor(k / stolpcev) * ((OB[3] - OB[1] - 120) / vrstic);
    const pts = Array.from({ length: 20 }, (_, j) => [x0 + j * 1.6 + 6 * Math.sin(j * 0.9 + nak() * 3), y0 + 14 * Math.sin(j * 0.55 + nak()), 0.5]);
    out.push(vZapis({ o: "pero", b: nak() < 0.7 ? "modra" : "crna", d: 0, pts }, OB));
  }
  return out;
}

async function streznik(fn) {
  process.env.EVKLID_ZVEZEK_EMAILS = "meritev@primer.si";
  process.env.EVKLID_DATA_KEY = crypto.randomBytes(32).toString("base64");
  const quiet = { error() {}, warn() {}, info() {}, log() {} };
  const store = openDb(":memory:");
  const app = createApp(store, { accounts: true, scheduler: false, log: quiet });
  const server = app.listen(0);
  const base = `http://127.0.0.1:${server.address().port}`;
  const jar = {};
  const c = async (path, o = {}) => {
    const res = await fetch(base + path, { method: o.method || "GET", redirect: "manual", headers: { "Content-Type": "application/json", cookie: Object.entries(jar).map(([k, v]) => `${k}=${v}`).join("; ") }, body: o.body ? JSON.stringify(o.body) : undefined });
    for (const ck of res.headers.getSetCookie()) {
      const [kv] = ck.split(";");
      jar[kv.slice(0, kv.indexOf("="))] = kv.slice(kv.indexOf("=") + 1);
    }
    return { status: res.status, body: await res.json().catch(() => null) };
  };
  try {
    const r = await c("/api/auth/register", { method: "POST", body: { email: "meritev@primer.si", password: "geslo1234", accept_privacy: true, birth_date: "1985-04-12" } });
    const u = new URL(r.body.dev_verify_url);
    await c(u.pathname + u.search);
    const s = await c("/api/students", { method: "POST", body: { name: "Ana", birth_year: new Date().getFullYear() - 17, consent: true } });
    const sid = s.body.id;
    await c(`/api/students/${sid}`, { method: "PUT", body: { settings: { interests: [], game_childhood: [], tour_version: 99 } } });
    await c(`/api/students/${sid}/anketa-teden/pozneje`, { method: "POST", body: {} });
    const pot = `/api/students/${sid}/zvezek`;
    const z = (await c(pot, { method: "POST", body: { naslov: "Meritev", format: "neskoncna", predloga: "karo" } })).body.zvezek;
    const s0 = (await c(`${pot}/${z.id}`)).body.strani[0];
    const vsebina = { v: 1, ob: OB, poteze: poteze(), predmeti: [], pr: 1, pj: 1, pf: 3, pt: 1 };
    const put = await c(`${pot}/${z.id}/strani/${s0.id}`, { method: "PUT", body: { vsebina, razlicica: s0.razlicica } });
    if (put.status !== 200) throw new Error(`PUT ${put.status} ${JSON.stringify(put.body)} (${JSON.stringify(vsebina).length} B)`);
    await fn({ base, jar, sid, zid: z.id });
  } finally {
    await new Promise((r) => server.close(r));
    store.db.close();
  }
}

const mediana = (a) => [...a].sort((p, q) => p - q)[Math.floor(a.length / 2)];
const p95 = (a) => [...a].sort((p, q) => p - q)[Math.min(a.length - 1, Math.floor(a.length * 0.95))];

async function izmeri(chromium, { base, jar, sid, zid }, naprava, stranJs) {
  const ctx = await chromium.newContext({ locale: "sl-SI", serviceWorkers: "block", reducedMotion: "reduce", viewport: naprava.viewport, deviceScaleFactor: naprava.deviceScaleFactor, isMobile: true, hasTouch: true });
  await ctx.addCookies(Object.entries(jar).map(([name, value]) => ({ name, value, url: base })));
  await ctx.addInitScript((id) => {
    localStorage.setItem("evklid.tour", "done");
    localStorage.setItem("evklid.lang", "sl");
    localStorage.setItem("studentId", String(id));
    // trajanje vsakega okvirja (requestAnimationFrame) z rastrom osnove
    const raf = window.requestAnimationFrame.bind(window);
    window.__okvirji = [];
    window.requestAnimationFrame = (cb) =>
      raf((t) => {
        const oder = document.querySelector(".zv-oder"), prej = oder?.dataset.kamera;
        const t0 = performance.now();
        cb(t);
        // le okvirji, v katerih je pogon izrisal premaknjen pogled (ne druge animacije aplikacije)
        if (!oder || oder.dataset.kamera === prej) return;
        oder.querySelector(".zv-osnova").getContext("2d").getImageData(0, 0, 1, 1);
        window.__okvirji.push(performance.now() - t0);
      });
  }, sid);
  if (stranJs) await ctx.route(/\/zvezek\/stran\.js(\?|$)/, (r) => r.fulfill({ status: 200, contentType: "text/javascript", body: stranJs }));
  const p = await ctx.newPage();
  try {
    await p.goto(base + "/");
    await p.waitForFunction(() => !document.documentElement.hasAttribute("data-zacetek") && !!document.querySelector("#view-path:not([hidden]), #view-me"), null, { timeout: 60000 });
    await p.evaluate(() => (document.querySelector('#tabbar [data-view="me"]:not([hidden])') || document.querySelector("#me-tab-top") || document.querySelector('[data-view="me"]'))?.click());
    await p.waitForSelector("#view-me:not([hidden])", { timeout: 20000 });
    await p.locator("#me-zvezek").click();
    await p.locator(`[data-zv-odpri="${zid}"]`).click();
    await p.locator(".zv-urejevalnik .zv-oder").waitFor();
    await p.waitForTimeout(300);
    // povečava 0,2 okoli sredine (Ctrl + kolesce)
    await p.evaluate((cilj) => {
      const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
      const s = Number(o.dataset.kamera.split(",")[2]);
      o.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, ctrlKey: true, deltaY: -100 * Math.log(cilj / s), clientX: r.left + r.width / 2, clientY: r.top + r.height / 2 }));
    }, POVECAVA);
    await p.waitForTimeout(300);
    const s = Number((await p.evaluate(() => document.querySelector(".zv-oder").dataset.kamera)).split(",")[2]);
    const cdp = await ctx.newCDPSession(p);
    await cdp.send("Emulation.setCPUThrottlingRate", { rate: naprava.upocasni });
    // ogrevanje (prvi izris, predpomnilniki), nato OKVIRJEV premikov s kolescem, vsak v svojem okvirju
    const casi = await p.evaluate(async (n) => {
      const o = document.querySelector(".zv-oder"), r = o.getBoundingClientRect();
      const okvir = () => new Promise((ok) => requestAnimationFrame(() => setTimeout(ok, 0)));
      const premik = (k) => o.dispatchEvent(new WheelEvent("wheel", { bubbles: true, cancelable: true, deltaX: k % 2 ? 6 : -6, deltaY: 0, clientX: r.left + 100, clientY: r.top + 100 }));
      for (let k = 0; k < 5; k++) (premik(k), await okvir());
      window.__okvirji.length = 0;
      for (let k = 0; k < n; k++) (premik(k), await okvir());
      return [...window.__okvirji];
    }, OKVIRJEV);
    await cdp.send("Emulation.setCPUThrottlingRate", { rate: 1 });
    if (POSNETKI) await p.locator(".zv-oder").screenshot({ path: `${POSNETKI}/meritev-${naprava.ime}-${stranJs ? "prej" : "zdaj"}.png` });
    return { s, mediana: mediana(casi), p95: p95(casi), n: casi.length };
  } finally {
    await ctx.close();
  }
}

const require = createRequire(import.meta.url);
const chromium = await require("playwright").chromium.launch();
try {
  const prejJs = PREJ ? execFileSync("git", ["show", `${PREJ}:public/zvezek/stran.js`], { encoding: "utf8" }) : null;
  await streznik(async (okolje) => {
    console.log(`Izris neskončne table: ${POTEZ} potez, obseg ${OB.join(", ")}, povečava ${POVECAVA}; ms na okvir (manjše je boljše), brezglavi Chromium (le približek)`);
    for (const naprava of NAPRAVE) {
      const zdaj = await izmeri(chromium, okolje, naprava, null);
      const prej = prejJs ? await izmeri(chromium, okolje, naprava, prejJs) : null;
      const f = (m) => `mediana ${m.mediana.toFixed(1)} ms, p95 ${m.p95.toFixed(1)} ms (${m.n} okvirjev, povečava ${m.s})`;
      console.log(`${naprava.ime} (${naprava.viewport.width} × ${naprava.viewport.height}, dpr ${naprava.deviceScaleFactor}, CPU ${naprava.upocasni}× počasneje; cilj < ${naprava.cilj} ms):`);
      if (prej) console.log(`  prej (${PREJ}): ${f(prej)}`);
      console.log(`  zdaj:${" ".repeat(prej ? PREJ.length + 3 : 0)} ${f(zdaj)}`);
    }
  });
} finally {
  await chromium.close();
}
