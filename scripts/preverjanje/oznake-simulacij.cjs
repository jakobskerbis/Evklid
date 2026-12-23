// Pregled oznak v slikah vseh simulacij: vsako simulacijo prižge, premakne vse drsnike, gumbe in izbire ter išče napise, ki
// jih učenec ne more prebrati. Manjše je boljše, cilj je 0 najdb:
//   IZREZ     napis sega čez rob slike           PREKRIV   dva napisa se prekrivata
//   ČRNO      oblika brez barvnega razreda       KONTRAST  napis na barvni ploskvi pod 3 : 1 (brez temnega roba)
//   PODČRTAJ  surov indeks »F_g«                 LEGENDA   gumb »Prikaži« se imenuje le po barvi
//   DROBNO    pisava pod 8,5 px (samo štejemo, ni napaka)
// Zagon: node scripts/preverjanje/oznake-simulacij.cjs [--sirina=360] [--tema=dark] [--samo=^klanec$] [--hitro]
// --hitro preveri le začetno stanje (cel katalog v približno minuti). Izhodna koda 1, če je kaj najdenega.
const { spawn } = require("node:child_process");
const fs = require("node:fs");
const os = require("node:os");
const path = require("node:path");
const { chromium } = require("playwright");

const arg = (ime, privzeto) => process.argv.find((a) => a.startsWith(`--${ime}=`))?.slice(ime.length + 3) ?? privzeto;
const SIRINA = Number(arg("sirina", 360)), TEMA = arg("tema", "light"), HITRO = process.argv.includes("--hitro");
// 3D, laboratorij in zbirka imajo svoje preglede (docs/3d.md, docs/laboratorij.md)
const SAMO = arg("samo", "^(?!3d-|lab-|mikroskop|zbirka)");
const PORT = 3000 + (process.pid % 4000); // več pregledov lahko teče hkrati

// Teče v brskalniku: pripravi seznam simulacij, pregled ene slike in sprehod po kontrolah.
async function pripravi([samo, tema]) {
  document.documentElement.lang = "sl";
  document.documentElement.classList.toggle("dark", tema === "dark");
  document.head.innerHTML = '<meta name="viewport" content="width=device-width,initial-scale=1">' +
    ["vendor/atkinson-hyperlegible-next/index.css", "vendor/jost/index.css", "vendor/katex/katex.min.css", "style.css", "ui.css", "textbook.css", "videz.css"].map((h) => `<link rel="stylesheet" href="/${h}">`).join("");
  document.body.innerHTML = '<div class="textbook" style="max-width:none"><div id="box" style="padding:12px;max-width:760px"></div></div>';
  await new Promise((r) => { const c = document.createElement("script"); c.src = "/vendor/katex/katex.min.js"; c.onload = r; document.head.append(c); });
  const { mountSim } = await import("/sim/index.js");
  const { SIM_TOPICS } = await import("/sim/katalog.js");
  const razlicne = new Map();
  for (const [tema, v] of Object.entries(SIM_TOPICS)) for (const [id, , opts] of Array.isArray(v[0]) ? v : [v]) {
    const k = `${id} ${JSON.stringify(opts || {})}`;
    if (new RegExp(samo).test(id) && !razlicne.has(k)) razlicne.set(k, { k, tema, id, opts: opts || {} });
  }
  window.SIMS = [...razlicne.values()];
  const slicica = () => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)));
  const box = document.getElementById("box");

  const svetlost = (barva) => {
    let [r, g, b, a = 1] = (barva.match(/[\d.]+/g) || []).map(Number);
    if (barva.startsWith("color(srgb")) [r, g, b] = [r * 255, g * 255, b * 255];
    const f = (v) => ((v /= 255) <= 0.03928 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4);
    return { l: 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b), a };
  };
  const najdi = () => {
    const out = new Set();
    for (const svg of box.querySelectorAll("svg.demo-svg")) {
      const okvir = svg.getBoundingClientRect();
      if (okvir.width < 20) continue;
      const vidno = (e) => {
        if (e.closest("defs, clipPath, mask")) return false;
        for (let n = e; n && n !== svg; n = n.parentElement) {
          const c = getComputedStyle(n);
          if (c.display === "none" || c.visibility === "hidden" || +c.opacity < 0.15) return false;
        }
        return true;
      };
      const napisi = [...svg.querySelectorAll("text")].filter((t) => t.textContent.trim() && vidno(t)).map((t) => {
        const m = t.getScreenCTM(), merilo = Math.hypot(m.a, m.b), c = getComputedStyle(t), p = parseFloat(c.fontSize) * merilo;
        const r = t.getBoundingClientRect(), odvec = Math.max(0, (r.height - p) / 2) + p * 0.12;
        return { ime: t.textContent.trim().slice(0, 28), t, c, p, zasukan: Math.abs(m.b) > 0.05 * merilo, l: r.left + 1, d: r.right - 1, z: r.top + odvec, s: r.bottom - odvec };
      }).filter((n) => n.d - n.l > 1);
      const ploskve = [...svg.querySelectorAll("rect, circle, ellipse")].filter(vidno).map((e) => ({ e, r: e.getBoundingClientRect(), c: getComputedStyle(e) })).filter(({ r }) => r.width * r.height > 30);
      napisi.forEach((n, i) => {
        const cez = Math.max(okvir.left - n.l, n.d - okvir.right, okvir.top - n.z, n.s - okvir.bottom);
        if (cez > 2 && getComputedStyle(svg).overflow !== "visible") out.add(`IZREZ »${n.ime}« ${cez.toFixed(0)} px`);
        if (n.p < 8.5) out.add(`DROBNO »${n.ime}«`);
        if (/[A-Za-zα-ω]_[A-Za-z{]/.test(n.t.textContent)) out.add(`PODČRTAJ »${n.ime}«`);
        for (const o of napisi.slice(i + 1)) {
          if (n.zasukan || o.zasukan) continue;
          const w = Math.min(n.d, o.d) - Math.max(n.l, o.l), v = Math.min(n.s, o.s) - Math.max(n.z, o.z);
          const del = (w * v) / Math.min((n.d - n.l) * (n.s - n.z), (o.d - o.l) * (o.s - o.z));
          if (w > 1.5 && v > 1.5 && del > 0.12) out.add(`PREKRIV »${n.ime}« × »${o.ime}« ${(del * 100).toFixed(0)} %`);
        }
        if (n.c.stroke !== "none" && parseFloat(n.c.strokeWidth) > 1) return; // napis ima svoj rob
        const x = (n.l + n.d) / 2, y = (n.z + n.s) / 2;
        const pod = ploskve.filter(({ e, r }) => e.compareDocumentPosition(n.t) & 4 && r.left <= x && r.right >= x && r.top <= y && r.bottom >= y)
          .map(({ c }) => c.fill !== "none" && [svetlost(c.fill), c.fillOpacity * c.opacity]).filter((q) => q && q[0].a * q[1] > 0.75).at(-1);
        if (!pod) return;
        const a = pod[0].l, b = svetlost(n.c.fill).l, k = (Math.max(a, b) + 0.05) / (Math.min(a, b) + 0.05);
        if (k < 3) out.add(`KONTRAST »${n.ime}« ${k.toFixed(1)}`);
      });
      for (const e of svg.querySelectorAll("rect, circle, path, polygon, ellipse")) {
        const c = getComputedStyle(e), r = e.getBoundingClientRect();
        if (c.fill === "rgb(0, 0, 0)" && +c.fillOpacity > 0 && !e.style.fill && !e.getAttribute("fill") && r.width > 4 && r.height > 4 && vidno(e)) out.add(`ČRNO <${e.tagName} class="${e.getAttribute("class") || ""}">`);
      }
    }
    for (const e of box.querySelectorAll(".demo-readout, .demo-slider, .demo-check, .demo-buttons, .demo-try, option")) {
      const c = e.cloneNode(true);
      c.querySelectorAll(".katex").forEach((x) => x.remove());
      const m = c.textContent.match(/\S*[A-Za-zα-ωρ]_[A-Za-zčšž{]\S*/);
      if (m) out.add(`PODČRTAJ »${m[0].slice(0, 28)}«`);
    }
    for (const b of box.querySelectorAll(".demo-layers .layer-chip")) if (/^(Modra|Oranžna|Turkizna|Vijolična|Rdeča|Zelena|Siva)$/.test(b.textContent.trim())) out.add(`LEGENDA »${b.textContent.trim()}«`);
    return out;
  };

  window.preglej = async (i, hitro) => {
    const najdbe = new Map();
    const dodaj = (stanje) => {
      for (const x of najdi()) {
        const k = x.replace(/ [\d,.]+( px| %)?$/, "").replace(/\d+[.,]?\d*/g, "#");
        if (!najdbe.has(k)) najdbe.set(k, `${x}  (${stanje})`);
      }
    };
    const m = document.createElement("div");
    box.replaceChildren(m);
    await mountSim(SIMS[i].id, m, SIMS[i].opts);
    await new Promise((r) => setTimeout(r, 250));
    dodaj("začetek");
    if (hitro) return [...najdbe.values()];
    const rok = performance.now() + 12000, pocakaj = (ms) => new Promise((r) => setTimeout(r, ms)), ime = (e) => e.getAttribute("aria-label") || e.textContent.trim().slice(0, 20);
    const nastavi = (e, v, vrsta = "input") => { e.value = v; e.dispatchEvent(new Event(vrsta, { bubbles: true })); };
    const drsniki = async (pred) => {
      const vsi = [...m.querySelectorAll("input[type=range]")].slice(0, 5);
      for (const e of vsi) {
        const prej = e.value;
        for (const f of [0, 0.25, 0.5, 0.75, 1]) {
          if (performance.now() > rok) return;
          nastavi(e, +e.min + f * (e.max - e.min));
          await slicica();
          dodaj(`${pred}${ime(e)} = ${e.value}`);
        }
        nastavi(e, prej);
      }
      for (const kraj of vsi.length > 1 ? ["min", "max"] : []) {
        vsi.forEach((e) => nastavi(e, e[kraj]));
        await slicica();
        dodaj(`${pred}vsi drsniki ${kraj}`);
      }
    };
    await drsniki("");
    // Simulacija lahko ob izbiri kontrole nariše na novo, zato gumb ali izbiro vsakič poiščemo po zaporedni številki.
    // Po izbiri počakamo še na legendo »Prikaži« (prikaz.js jo osveži po 120 ms).
    const vsi = (s) => [...m.querySelectorAll(s)], poVrsti = async (s, najvec, naredi) => {
      for (let j = 0; j < Math.min(najvec, vsi(s).length) && performance.now() < rok; j++) {
        const stanje = naredi(vsi(s)[j]);
        await pocakaj(150);
        dodaj(stanje);
        await drsniki(`${stanje}, `);
      }
    };
    const klikni = (e) => { const n = ime(e); e.click(); return n; };
    await poVrsti(".demo-seg:not(.demo-choice) .seg-btn", 8, klikni);
    for (let q = 0; q < Math.min(2, vsi("select").length); q++) for (let o = 0; o < Math.min(8, vsi("select")[q]?.options.length || 0); o++) {
      const izbira = vsi("select")[q];
      if (!izbira || performance.now() > rok) break;
      const stanje = izbira.options[o].textContent;
      nastavi(izbira, izbira.options[o].value, "change");
      await pocakaj(150);
      dodaj(stanje);
    }
    await poVrsti(".demo-check input", 4, (e) => { e.click(); return e.closest("label").textContent.trim().slice(0, 20); });
    // glavni gumb (Poveži, Vrzi …): sredi animacije in proti koncu
    const glavni = m.querySelector(".demo-buttons button:not(.demo-reset)");
    if (glavni) {
      const n = klikni(glavni);
      for (const ms of [250, 900]) await pocakaj(ms), dodaj(`${n}, animacija`);
    }
    return [...najdbe.values()];
  };
  return SIMS.length;
}

(async () => {
  const root = path.join(__dirname, "..", "..");
  const mapa = fs.mkdtempSync(path.join(os.tmpdir(), "oznake-")); // baza in njene kopije ne smejo v repozitorij
  const srv = spawn(process.execPath, ["--disable-warning=ExperimentalWarning", "server/index.js"], { cwd: root, env: { ...process.env, PORT, EVKLID_MOCK: "1", EVKLID_DB: path.join(mapa, "oznake.db") }, stdio: "ignore" });
  const base = `http://localhost:${PORT}`;
  for (let i = 0; i < 80; i++) {
    try { if ((await fetch(base + "/style.css")).ok) break; } catch {}
    await new Promise((r) => setTimeout(r, 200));
  }
  const b = await chromium.launch();
  const napake = [], najdbe = [];
  let n = 0, k = 0, drobno = 0;
  await Promise.all(Array.from({ length: Math.min(8, 2 * os.cpus().length) }, async () => {
    const p = await b.newPage({ viewport: { width: SIRINA, height: 900 }, hasTouch: SIRINA < 700, colorScheme: TEMA, locale: "sl-SI" });
    let sim = null;
    p.on("pageerror", (e) => napake.push(`${sim?.k}: ${String(e.message).slice(0, 160)}`));
    p.on("console", (m) => m.type() === "error" && napake.push(`${sim?.k}: ${m.text().slice(0, 160)}`));
    await p.goto(base + "/zasebnost.html");
    n = await p.evaluate(pripravi, [SAMO, TEMA]);
    while (k < n) {
      const i = k++;
      sim = await p.evaluate((i) => SIMS[i], i);
      const vse = await p.evaluate(([i, h]) => preglej(i, h), [i, HITRO]);
      const prave = vse.filter((x) => !x.startsWith("DROBNO"));
      if (vse.length > prave.length) drobno++;
      if (prave.length) najdbe.push(`${sim.k} [${sim.tema}]\n${prave.map((x) => `    ${x}`).join("\n")}`);
    }
  }));
  await b.close();
  srv.kill();
  fs.rmSync(mapa, { recursive: true, force: true });
  najdbe.sort().forEach((x) => console.log(x));
  napake.forEach((x) => console.log("NAPAKA " + x));
  console.log(`Simulacij: ${n} (širina ${SIRINA} px, ${TEMA}${HITRO ? ", le začetno stanje" : ""}), s slabimi oznakami: ${najdbe.length} (cilj 0), z drobno pisavo: ${drobno}, napak v konzoli: ${napake.length}`);
  process.exit(najdbe.length || napake.length ? 1 : 0);
})();
