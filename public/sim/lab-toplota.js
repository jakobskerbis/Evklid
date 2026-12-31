// Virtualni laboratorij, toplota: grelec in izkoristek (lab-grelnik), mešanje tople in hladne vode (lab-mesanje),
// taljenje ledu in vrenje vode (lab-faze), ohlajanje čaja v različnih posodah (lab-ohlajanje), Boylov zakon z brizgo (lab-boyle).
// Modeli: lab-model-toplota.js (brez DOM). Čas teče v realnem času, učenec ga lahko pospeši.
import { kotNaZaslonu } from "./kot-na-zaslonu.js";
import { h, s, fmt, decZapis, svgBox, slider, select, segmented, button, toggle, layout, label, stage as stageBox, controls as controlsBox, texBlock } from "./kit.js";
import { ticker, lcd, dataTable, dataGraph, conclusion, eventLog, notes, fixed, tex, en, rez, shramba, napoved, racun, lepaOs } from "./lab.js";
import { drawMeter } from "./lab-fiz.js";
import { naklonSkoziIzhodisce } from "./lab-model-sile.js";
import { GrelnikBench, MesanjeBench, FazeBench, OhlajanjeBench, BoyleBench, BRIZGA, SENZOR_P, izkoristek, geometrija, POSODE, VODA, GRELEC, NAPAJALNIK_T, KRAJI, SKODELICE, CAJ, T_IDEALNA, tlakNaVisini, vrelisce, POENOSTAVITVE_TOPLOTA } from "./lab-model-toplota.js";

const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
const grp = (title, ...kids) => h("fieldset", { class: "lab-tit-grp" }, h("legend", {}, title), ...kids);
const buttons = (...k) => h("div", { class: "demo-buttons" }, ...k);
const row = (lab, ...kids) => h("div", { class: "lab-row" }, h("span", { class: "demo-slider-label" }, lab), ...kids);
const seg = (name, options, value, onChange) => {
  const x = segmented({ options, value, onChange });
  x.setAttribute("aria-label", name);
  return x;
};
const hint = (text) => h("p", { class: "lab-tit-hint", html: text });
// Štoparica: minute:sekunde,desetinke.
const ura = (t) => {
  const m = Math.floor(t / 60), sec = t - 60 * m;
  if (m >= 10) return `${m}:${String(Math.floor(sec)).padStart(2, "0")}`; // po 10 min brez desetink, da gre na zaslon
  return `${m}:${decZapis(sec.toFixed(1).padStart(4, "0"))}`;
};
const zadnji = (list, f) => list.reduce((a, x) => Math.max(a, f(x)), 0);
const minSek = (t) => ((t = Math.round(t)), `${Math.floor(t / 60)}:${String(t % 60).padStart(2, "0")}`); // najprej zaokroži, sicer 22:60
// Barva vode po temperaturi (od modrikaste hladne do rožnate vroče).
// Modra do ~45 °C bledi, nad tem postaja rožnato oranžna (brez sivih in zelenih vmesnih barv).
const barva = (T) => {
  const x = clamp((T - 5) / 85, 0, 1), k = x < 0.5 ? x * 2 : (x - 0.5) * 2;
  const [p, q] = x < 0.5 ? [[191, 224, 247], [226, 238, 248]] : [[226, 238, 248], [247, 196, 168]];
  return `rgb(${p.map((v, i) => Math.round(v + (q[i] - v) * k)).join(" ")})`;
};
const hitrostSeg = (opts, value, onChange) => row("hitrost časa", seg("hitrost časa", opts.map((v) => [String(v), `×${v}`]), String(value), (v) => onChange(+v)));
// Risba se nariše znova 10-krat na sekundo: zamik animacije iz ure, da mehurčki in dim tečejo gladko naprej.
const faza = (T, d) => (-((performance.now() / 1000 + d) % T)).toFixed(2);
// Čaša: obris s kljunom. x0 levo, x1 desno, yT zgoraj, yB dno.
function casa(svg, x0, x1, yT, yB) {
  s("path", { d: `M${x0 - 6},${yT - 2} Q${x0},${yT} ${x0},${yT + 6} V${yB - 6} Q${x0},${yB} ${x0 + 6},${yB} H${x1 - 6} Q${x1},${yB} ${x1},${yB - 6} V${yT}`, class: "lab-glass" }, svg);
}
function voda(svg, x0, x1, yTop, yB, T, cls = "") {
  if (yB - yTop < 2) return;
  s("rect", { x: x0 + 1.5, y: yTop, width: x1 - x0 - 3, height: yB - yTop - 1.5, rx: 3, fill: barva(T), class: `lab-top-water ${cls}` }, svg);
  s("line", { x1: x0 + 1.5, y1: yTop, x2: x1 - 1.5, y2: yTop, class: "lab-top-surface" }, svg);
}
function mehurcki(svg, x0, x1, yTop, yB, n) {
  for (let i = 0; i < n; i++) {
    const x = x0 + 10 + ((i * 37) % Math.max(10, x1 - x0 - 20)), y = yB - 8 - ((i * 23) % Math.max(8, yB - yTop - 12));
    s("circle", { cx: x, cy: y, r: 2.2 + (i % 3), class: "lab-top-bubble lab-rise", style: `animation-delay:${faza(1.4, i * 0.27)}s` }, svg);
  }
}
function para(svg, xc, yT, moc) {
  if (moc <= 0.02) return;
  for (let i = -1; i <= 1; i++)
    s("path", { d: `M${xc + i * 20},${yT - 6} q-7,-10 0,-20 q7,-10 0,-20`, class: "lab-top-steam", opacity: clamp(moc, 0, 0.8).toFixed(2) }, svg);
}
// Sonda digitalnega termometra: ročaj in kovinska palica do konice (x, yTip).
function sonda(svg, x, yTop, yTip) {
  s("line", { x1: x, y1: yTop + 22, x2: x, y2: yTip, class: "lab-top-probe" }, svg);
  s("rect", { x: x - 5, y: yTop, width: 10, height: 24, rx: 3, class: "lab-top-handle" }, svg);
  s("path", { d: `M${x},${yTop} q0,-10 -12,-14`, class: "lab-top-cable" }, svg);
}
function merilo(svg, x, y, px, text) {
  s("path", { d: `M${x},${y - 4} V${y} H${x + px} V${y - 4}`, class: "lab-scale" }, svg);
  label(svg, x + px / 2, y + 12, text, "tick small");
}
// Pogosti deli: ura s pospeševanjem in samodejnim zapisom ob okroglih časih (model stopi točno do tega časa).
function ura0(el, B, { speed, auto, running, record, tick }) {
  ticker(el, (dt) => {
    let left = dt * speed();
    for (let g = 0; left > 1e-9 && g < 200; g++) {
      const tgt = auto.on && running() ? auto.next : Infinity;
      const d = Math.min(left, Math.max(0, tgt - B.t));
      if (d > 0) B.step(d), (left -= d);
      if (auto.on && running() && B.t >= auto.next - 1e-6) record(true), (auto.next += auto.every);
      else if (d <= 0) break;
    }
    tick();
  }, 100);
}

// ================================================================ grelec: Q = m c ΔT in W = U I t
export function labGrelnik(el) {
  const zap = shramba(el); // meritve ostanejo ob vrnitvi (lab.js); nov vklop grelca jih zamenja z novimi
  const B = new GrelnikBench({ seed: zap.seed });
  el._labBench = B; // maturitetni poskus (lab-matura.js): pravi izkoristek iz B.m0, B.T0, B.Tvrh in B.E
  const W = 400, H = 282;
  const svg = svgBox(W, H, "lab-bench lab-top lab-top-grel");
  const log = eventLog();
  const supL = lcd("napajalnik"), vmL = lcd("voltmeter"), amL = lcd("ampermeter"), thL = lcd("termometer"), swL = lcd("štoparica"), balL = lcd("tehtnica");
  const table = dataTable([
    { key: "t", label: "<i>t</i> [s]" },
    { key: "U", label: "<i>U</i> [V]" },
    { key: "I", label: "<i>I</i> [A]" },
    { key: "T", label: "<i>T</i> [°C]" },
  ], { empty: "Še ni meritev. Zapiši začetno temperaturo, nato vklopi grelec." });
  const graph = dataGraph({ x: [0, 600], y: [10, 50], xStep: 60, yStep: 5, xLabel: "t [s]", yLabel: "T [°C]", title: "Temperatura vode v odvisnosti od časa", origin: false });
  const calc = h("div", { class: "lab-top-calc", "aria-live": "polite" });
  const qBox = h("div");
  const meas = []; // { t, U, I, T, on, mes }
  const auto = { on: true, every: 30, next: 30 };
  let speed = 1, mStud = null, nEv = 0, ccSaid = false, asked = false, tOn0 = null; // tOn0: čas segrevanja obnovljenih meritev

  const mSl = slider({ label: "masa vode", min: 100, max: 350, step: 10, value: 200, unit: "g" });
  const pourBtn = button("Natoči svežo vodo", () => pour());
  const weighBtn = button("Stehtaj vodo", () => weigh(), "primary small");
  const potT = toggle("grelec je potopljen v vodo", true, (v) => ((B.potopljen = v), v || log.push("Grelec si dvignil iz vode.", "warn"), draw()));
  const lidT = toggle("pokrov na čaši", false, (v) => ((B.pokrov = v), draw()));
  const uSl = slider({ label: "napetost napajalnika", min: 0, max: NAPAJALNIK_T.max, step: 0.5, value: 12, unit: "V", onInput: (v) => ((B.U0 = v), (ccSaid = false)) });
  const iSl = slider({ label: "omejitev toka", min: NAPAJALNIK_T.imin, max: NAPAJALNIK_T.imax, step: 0.5, value: 5, unit: "A", onInput: (v) => ((B.Ilim = v), (ccSaid = false)) });
  const onBtn = button("Vklopi grelec", () => setOn(!B.on), "primary small");
  const fixBtn = button("Zamenjaj grelec", () => (B.zamenjajGrelec(), log.push("Nov grelec je v čaši.", "ok"), draw()));
  const mixT = toggle("mešaj z mešalno palčko", false, (v) => ((B.mesaj = v), draw()));
  const autoT = toggle("zapisuj vsakih 30 s", true, (v) => (auto.on = v));
  const recBtn = button("Zapiši meritev", () => record(false), "primary small");
  const clrBtn = button("Izbriši meritve", () => (table.clear(), (meas.length = 0), redraw()));

  layout(el, {
    extra: [
      h("div", { class: "lab-tit-top" }, stageBox(svg, h("div", { class: "lab-meters" }, supL, vmL, amL, thL, swL, balL)), controlsBox(
        grp("1. Voda in grelec", hint("Natoči vodo v čašo 400 mL in jo stehtaj (čaša je že tarirana). Grelec mora biti ves pod vodo."), mSl, buttons(pourBtn, weighBtn), potT, lidT),
        grp("2. Napajalnik", hint("Grelec je narejen za 12 V in 50 W. Napajalnik da do 30 V; ko tok doseže omejitev, zniža napetost (lučka CC)."), uSl, iSl, buttons(onBtn, fixBtn)),
        grp("3. Meri", hitrostSeg([1, 10, 60], 1, (v) => (speed = v)), mixT, autoT, buttons(recBtn, clrBtn)),
        log,
      )),
      h("h4", { class: "lab-h" }, "Meritve"), table,
      h("h4", { class: "lab-h" }, "Segrevanje vode"), graph,
      h("h4", { class: "lab-h" }, "Toplota, delo in izkoristek"), calc, qBox,
      notes(POENOSTAVITVE_TOPLOTA.grelnik, `${tex(String.raw`Q = mc\,\Delta T`)}, ${tex("W = UIt")}, ${tex(String.raw`\eta = \frac{Q}{W}`)}. Specifična toplota vode 4182 J/(kg·K) pri 20 °C (IAPWS, CRC Handbook); borosilikatno steklo ~0,83 kJ/(kg·K) (Schott). Natančnost multimetra iz navodil šolskega multimetra s 3½ mesta; termometer ±0,5 °C, ločljivost 0,1 °C; tehtnica ±0,2 g, ločljivost 0,1 g. Ocene: koeficienti prestopa toplote, izhlapevanje (analogija Chilton–Colburn), razplastenost, pregrevanje grelca.`),
    ],
    tryText: "Segrej 200 g vode z grelcem 12 V približno 5 minut (izberi ×10) in izračunaj izkoristek. Nato poskus ponovi s pokrovom in z mešanjem. Kdaj je izkoristek večji in zakaj? Kaj se zgodi, če grelec vklopiš, ko ni v vodi?",
  });
  el.classList.add("lab");
  // Končni rezultat izračuna učenec sam (lab.js → racun); izračun aplikacije se pokaže po pravilnem računu ali »Pokaži rešitev«.
  const Rr = racun({ enota: "%", dec: 1, tol: 0.03, onOdkrij: () => (sync(), zap.shrani()) });
  calc.after(Rr.el);

  function pour() {
    if (B.on) setOn(false);
    B.nalij(mSl.get());
    mStud = null;
    meas.length = 0;
    table.clear();
    auto.next = auto.every;
    log.push(`V čaši je sveža voda iz pipe (približno ${mSl.get()} g). Stehtaj jo.`, "info");
    redraw(), readMeters(), draw();
  }
  function weigh() {
    const r = B.readM();
    mStud = r.value;
    zap.shrani();
    balL.set(r.text, "g", "masa vode");
    log.push(`Tehtnica: ${decZapis(r.text)} g vode.`, "ok");
    if (B.voda.m < 0.14) log.push("Voda komaj pokrije grelno spiralo. Natoči je več.", "warn");
    sync();
  }
  function setOn(v) {
    if (v && !B.tekla) {
      if (zap.obnovljeno) (meas.length = 0), table.clear(), (tOn0 = null); // nov poskus: obnovljene meritve so bile prejšnji
      record(true); // začetna temperatura pri t = 0
      B.tekla = true;
      auto.next = auto.every;
    }
    B.on = v;
    onBtn.textContent = v ? "Izklopi grelec" : "Vklopi grelec";
    log.push(v ? "Grelec je vklopljen, štoparica teče." : `Grelec je izklopljen (segreval je ${fixed(B.tOn, 1)} s). Premešaj vodo in odčitaj najvišjo temperaturo.`, v ? "info" : "ok");
    zap.shrani();
    readMeters(), draw();
  }
  let lastU = null, lastI = null, lastT = null;
  function readMeters() {
    const st = B.state;
    supL.set(B.on ? fixed(st.Uout, 1) : "", B.on ? "V" : "", B.on ? (st.cc ? `CC: omejitev ${fmt(B.Ilim, 1)}\u00a0A` : `nastavljeno ${fmt(B.U0, 1)}\u00a0V`) : "izhod izklopljen");
    lastU = B.readV(), lastI = B.readA(), lastT = B.readT();
    vmL.set(lastU.text, lastU.over ? "" : "V", "na grelcu");
    amL.set(lastI.text, lastI.over ? "" : "A", "območje 10 A");
    thL.set(lastT.text, "°C", B.mesaj ? "voda se meša" : "sonda ob strani");
    swL.set(ura(B.t), "", B.on ? "grelec greje" : B.tekla ? "grelec je izklopljen" : "čaka na vklop");
    if (mStud == null) balL.set("", "", "stehtaj vodo");
  }
  function record(isAuto) {
    readMeters();
    const r = { t: B.t, U: lastU.value, I: lastI.value, T: lastT.value, on: B.on, mes: B.mesaj };
    meas.push(r);
    const num = (x, d) => (x.over ? "OL" : fixed(x.value, d));
    table.add({ t: fixed(r.t, isAuto ? 0 : 1), U: num(lastU, lastU.value >= 19.995 ? 1 : 2), I: num(lastI, 2), T: fixed(r.T, 1) }, { quiet: isAuto });
    if (!isAuto && B.tekla && !B.on && !B.mesaj && B.plasti > 0.3) log.push("Voda ni premešana: termometer ob strani kaže manj od povprečne temperature.", "warn");
    redraw(), sync();
  }
  function redraw() {
    const tMax = Math.max(600, Math.ceil((Math.max(B.t, zadnji(meas, (m) => m.t)) + 1) / 300) * 300);
    const Ts = meas.map((m) => m.T).filter(Number.isFinite);
    const lo = Math.floor((Math.min(B.voda.T, ...Ts) - 2) / 5) * 5, hi = Math.max(lo + 20, Math.ceil((Math.max(B.voda.T, ...Ts) + 3) / 5) * 5);
    graph.setAxes({ x: [0, tMax], y: [lo, hi], xStep: tMax > 1200 ? 300 : tMax > 600 ? 120 : 60, yStep: hi - lo > 50 ? 10 : 5 });
    graph.draw(meas.length ? [{ id: "T", pts: meas.map((m) => [m.t, m.T]), cls: "a", label: "termometer" }] : []);
  }
  // Izračun iz učenčevih podatkov: začetna T pri t = 0, najvišja T po izklopu, povprečna U in I med segrevanjem.
  function sync() {
    const zac = [...meas].reverse().find((m) => m.t === 0);
    const med = meas.filter((m) => m.on && m.I > 0 && Number.isFinite(m.U));
    const po = meas.filter((m) => !m.on && m.t > 0);
    const out = [];
    if (mStud == null) out.push("<li>Stehtaj vodo: potrebuješ maso <i>m</i>.</li>");
    if (!zac) out.push("<li>Pred vklopom zapiši začetno temperaturo (ob vklopu se zapiše sama).</li>");
    if (!med.length) out.push("<li>Med segrevanjem zapiši vsaj eno meritev napetosti in toka.</li>");
    if (B.on) out.push("<li>Ko se voda segreje za 10–20 °C, izklopi grelec.</li>");
    else if (B.tekla && !po.length) out.push("<li>Po izklopu premešaj vodo in zapiši najvišjo temperaturo.</li>");
    if (out.length) return Rr.nastavi([]), (calc.innerHTML = `<ul>${out.join("")}</ul>`);
    const U = med.reduce((a, m) => a + m.U, 0) / med.length, I = med.reduce((a, m) => a + m.I, 0) / med.length;
    const T1 = zac.T, T2 = Math.max(...po.map((m) => m.T)), m = mStud / 1000, t = B.tekla ? B.tOn : tOn0 ?? B.tOn;
    const r = izkoristek({ m, T1, T2, U, I, t });
    const dT = T2 - T1;
    // vsak korak v svoji vrstici: na telefonu (360 px) cela vrstica W = UIt = … ne gre v okvir
    const izracun = `${texBlock(String.raw`\begin{aligned} W &= UIt \\ &= ${fixed(U, 2)}${en("V")} \cdot ${fixed(I, 2)}${en("A")} \cdot ${fixed(t, 1)}${en("s")} \\ &= ${rez(fixed(r.W / 1000, 2), "kJ")} \end{aligned}`)}
      ${texBlock(String.raw`\begin{aligned} \Delta T &= ${fixed(T2, 1)}${en("°C")} - ${fixed(T1, 1)}${en("°C")} \\ &= ${fixed(dT, 1)}${en("K")} \\[4pt] Q &= mc\,\Delta T \\ &= ${fixed(m, 4)}${en("kg")} \cdot 4182\,\tfrac{\mathrm{J}}{\mathrm{kg\,K}} \cdot ${fixed(dT, 1)}${en("K")} \\ &= ${rez(fixed(r.Q / 1000, 2), "kJ")} \end{aligned}`)}
      ${texBlock(String.raw`\eta = \dfrac{Q}{W} = ${rez(fixed(100 * r.eta, 1), "%")}`)}`;
    const opozorila = `${dT < 3 ? `<p class="lab-top-warn">Δ<i>T</i> je samo ${fixed(dT, 1)} K. Napaka razlike dveh odčitkov je ~0,2 K, to je že ${fmt((100 * 0.2) / Math.max(dT, 0.1), 0)} %. Manj vode ali daljše segrevanje da natančnejši rezultat.</p>` : ""}
      ${po.every((x) => !x.mes) ? `<p class="lab-top-warn">Končne temperature nisi zapisal med mešanjem. Voda brez mešanja ni enako topla povsod.</p>` : ""}`;
    Rr.nastavi([{ key: "eta", ime: "izkoristek", kaj: "Iz svojih meritev izračunaj delo <i>W</i>, toploto <i>Q</i> in izkoristek grelca η (v odstotkih).", vrednost: 100 * r.eta }]);
    // podatki za račun so za namigom: najprej jih poišče v tabeli sam (pregled A3)
    const odprt = calc.querySelector("details.lab-top-podatki")?.open ? " open" : "";
    const podatki = `<details class="lab-top-podatki"${odprt}><summary>Namig: podatki iz tvojih meritev</summary><p><i>m</i> = ${fixed(m, 4)}\u00a0kg, <i>T</i>₁ = ${fixed(T1, 1)}\u00a0°C, <i>T</i>₂ = ${fixed(T2, 1)}\u00a0°C (najvišja po izklopu), <i>U</i> = ${fixed(U, 2)}\u00a0V in <i>I</i> = ${fixed(I, 2)}\u00a0A (povprečje med segrevanjem), <i>t</i> = ${fixed(t, 1)}\u00a0s, <i>c</i> = 4182\u00a0J/(kg·K).</p></details>`;
    calc.innerHTML = (Rr.odkrito("eta") ? izracun : podatki) + opozorila;
    if (!asked && r.eta > 0 && r.eta < 1.2) {
      asked = true;
      qBox.append(conclusion({
        text: "Zakaj je izkoristek grelca manjši od 100\u00a0%?",
        options: [
          { t: "Del električnega dela segreje čašo, grelec in termometer, del toplote pa uide v zrak skozi steno, dno in gladino (tudi z izhlapevanjem).", ok: true, why: "Električna energija se v grelcu skoraj v celoti spremeni v toploto, a vsa ne ostane v vodi. Steklena čaša (~110 g) prejme okoli desetino toplote, ki jo prejme 200 g vode, zrak pa še nekaj. Pokrov zmanjša izhlapevanje, mešanje pa da pravo končno temperaturo, zato je izmerjeni izkoristek večji." },
          { t: "Grelec del električne energije uniči.", ok: false, why: "Energija se ne uniči (zakon o ohranitvi energije). V grelcu se električno delo spremeni v toploto, ki pa se razdeli med vodo, posodo in okolico." },
          { t: "Večino energije porabita ampermeter in voltmeter.", ok: false, why: "Ampermeter ima upor ~0,01 Ω: pri 4 A je to ~0,2 W, voltmeter z 10 MΩ pa porabi le nekaj mikrovatov. Grelec ima 50 W." },
          { t: "Topla voda ima precej manjšo specifično toploto kot hladna.", ok: false, why: "Specifična toplota vode se med 0 in 100 °C spremeni za manj kot 1 %. Razlika do 100 % je veliko večja." },
        ],
      }));
    }
  }

  const say = {
    suh: () => ["Grelec ni v vodi! Zrak mu toplote ne odvzame dovolj hitro, zato se hitro segreva. Takoj ga izklopi.", "bad"],
    plitvo: () => ["Voda ne pokrije vse grelne spirale. Del grelca je v zraku in se pregreva.", "warn"],
    vroc: (e) => [`Grelec je segret že na ${fmt(e.T, 0)} °C. V vodi bi bil le kakšnih 20 °C toplejši od vode.`, "warn"],
    varovalka: () => ["Ohišje grelca se je segrelo nad 250 °C in termična varovalka je prekinila tok. Grelec je pokvarjen; zamenjaj ga.", "bad"],
    zica: (e) => [`Grelna žica je pregorela: moč je bila ${fmt(e.P, 0)} W, grelec pa je narejen za 50 W. Moč raste s kvadratom napetosti (${tex(String.raw`P = \frac{U^2}{R}`)}).`, "bad"],
    prenapetost: (e) => [`Na grelcu je ${fmt(e.U, 1)} V, več od nazivnih 12 V. Grelec se bolj greje, kot je zanj varno.`, "warn"],
    vre: () => ["Voda vre. Temperatura ne raste več, voda izpareva.", "info"],
  };
  ura0(el, B, {
    speed: () => speed, auto, running: () => B.tekla, record,
    tick: () => {
      while (nEv < B.events.length) {
        const e = B.events[nEv++];
        log.push(...say[e.type](e));
        if (e.type === "zica" || e.type === "varovalka") draw();
      }
      const st = B.state;
      if (st.cc && !ccSaid) (ccSaid = true), log.push(`Napajalnik je omejil tok na ${fmt(B.Ilim, 1)} A (lučka CC). Na grelcu je le ${fmt(st.Uh, 1)} V.`, "warn");
      readMeters();
      draw();
      if (B.tekla && meas.length) redraw();
    },
  });

  // ---------------------------------------------------------------- risba (1 cm = 14 px)
  const K = 1400, yB = 248, X0 = 205, X1 = 311, yT = yB - 133;
  function draw() {
    svg.replaceChildren();
    const st = B.state, w = B.voda;
    s("line", { x1: 0, y1: yB + 1, x2: W, y2: yB + 1, class: "lab-tit-bench" }, svg);
    // napajalnik
    s("rect", { x: 8, y: 150, width: 86, height: 66, rx: 6, class: "lab-box" }, svg);
    label(svg, 51, 172, "0–30 V", "tick");
    label(svg, 51, 190, B.on ? `${fmt(st.Uout, 1)} V` : "izklopljen", "tick small");
    s("circle", { cx: 80, cy: 206, r: 4, class: st.cc ? "fill-danger" : "lab-led-off" }, svg);
    s("circle", { cx: 22, cy: 206, r: 4, class: B.on ? "fill-ok" : "lab-led-off" }, svg);
    label(svg, 40, 146, "+", "lbl small");
    label(svg, 80, 146, "−", "lbl small");
    // grelec: v čaši ali na mizi ob čaši
    const hx = B.potopljen ? 280 : 380;
    const wire = (d) => s("path", { d, class: "lab-wire" }, svg);
    wire(`M30,150 V30 H${hx + 4} V84`);
    wire(`M70,150 V74 H${hx - 4} V84`);
    drawMeter(svg, 130, 30, "A");
    s("path", { d: "M200,30 V35 M200,69 V74", class: "lab-wire" }, svg);
    drawMeter(svg, 200, 52, "V");
    // čaša in voda
    const Hpx = geometrija(POSODE.casa400, w.m).H * K;
    voda(svg, X0, X1, yB - Hpx, yB, w.T);
    if (B.plasti > 0.4) s("rect", { x: X0 + 2, y: yB - Hpx + 1, width: X1 - X0 - 4, height: Hpx * 0.45, fill: barva(w.T + B.plasti), opacity: 0.85 }, svg);
    if (w.vre) mehurcki(svg, X0, X1, yB - Hpx, yB, 9);
    casa(svg, X0, X1, yT, yB);
    for (let v = 100; v <= 400; v += 100) {
      const y = yB - (v / 1e6 / ((Math.PI * 0.076 * 0.076) / 4)) * K;
      if (y > yT + 6) s("line", { x1: X0, y1: y, x2: X0 + 9, y2: y, class: "lab-mark" }, svg);
    }
    // grelec: ročaj, palica in spirala med 0,5 in 3 cm nad dnom
    const hot = B.pokvarjen ? 0 : clamp((B.Tel - 60) / 200, 0, 1);
    const cls = B.pokvarjen ? "lab-top-coil burnt" : "lab-top-coil";
    s("rect", { x: hx - 9, y: 84, width: 18, height: 30, rx: 4, class: "lab-top-handle" }, svg);
    const yc0 = yB - GRELEC.z0 * K, yc1 = yB - GRELEC.z1 * K;
    s("line", { x1: hx, y1: 114, x2: hx, y2: yc1, class: cls }, svg);
    for (let i = 0; i < 5; i++) {
      const y = yc1 + ((yc0 - yc1) * i) / 4;
      s("ellipse", { cx: hx - 22, cy: y, rx: 22, ry: 4.5, class: cls }, svg);
    }
    if (hot > 0) s("rect", { x: hx - 46, y: yc1 - 6, width: 50, height: yc0 - yc1 + 12, rx: 6, class: "fill-danger", opacity: (0.55 * hot).toFixed(2) }, svg);
    if (B.pokvarjen) for (let i = 0; i < 3; i++) s("circle", { cx: hx - 30 + i * 12, cy: yc1 - 14 - i * 6, r: 6 + i * 2, class: "lab-smoke", style: `animation-delay:${faza(1.6, i * 0.5)}s` }, svg);
    if (B.potopljen) label(svg, hx + 16, 104, B.pokvarjen ? "pokvarjen" : "12 V / 50 W", "tick small", "start");
    else label(svg, W - 4, yB + 16, B.pokvarjen ? "grelec pokvarjen" : "grelec v zraku", "tick small", "end"); // pod mizo: nad spiralo je dim
    // termometer, pokrov, mešalna palčka
    sonda(svg, X0 + 18, 96, yB - 22);
    if (B.pokrov) s("rect", { x: X0 - 6, y: yT - 7, width: X1 - X0 + 12, height: 6, rx: 2, class: "lab-top-lid" }, svg);
    if (B.mesaj) s("line", { x1: X0 + 64, y1: yT - 26, x2: X0 + 46, y2: yB - 8, class: "lab-top-rod" }, svg);
    if (!B.pokrov && w.T > 45) para(svg, (X0 + X1) / 2, yT, (w.T - 45) / 60);
    label(svg, (X0 + X1) / 2, yB + 16, "čaša 400 mL", "tick small");
    merilo(svg, 120, yB + 14, 28, "2 cm");
    fixBtn.hidden = !B.pokvarjen;
    svg.setAttribute("aria-label", `Potopni grelec ${B.potopljen ? "v čaši z vodo" : "na mizi ob čaši, ni v vodi"}${B.pokvarjen ? ", pokvarjen" : ""}; napajalnik ${B.on ? "vklopljen" : "izklopljen"}; ampermeter zaporedno, voltmeter vzporedno z grelcem; termometer v vodi${B.pokrov ? ", čaša je pokrita" : ""}${B.mesaj ? ", voda se meša" : ""}.`);
  }

  zap.vezi(table, {
    get: () => ({ racun: Rr.stanje(), meas, mStud, tOn: B.tekla ? B.tOn : tOn0 }),
    set: (d) => {
      Rr.obnovi(d?.racun);
      if (Array.isArray(d?.meas)) meas.push(...d.meas.filter((m) => m && Number.isFinite(m.t) && Number.isFinite(m.T)));
      if (Number.isFinite(d?.mStud)) (mStud = d.mStud), balL.set(fixed(mStud, 1), "g", "masa vode");
      if (Number.isFinite(d?.tOn)) tOn0 = d.tOn;
    },
  });
  readMeters();
  redraw();
  draw();
  sync();
}

// ================================================================ mešanje tople in hladne vode
export function labMesanje(el) {
  const zap = shramba(el); // meritve ostanejo ob vrnitvi (lab.js)
  const B = new MesanjeBench({ seed: zap.seed });
  const W = 400, H = 250;
  const svg = svgBox(W, H, "lab-bench lab-top lab-top-mes");
  const log = eventLog();
  const thL = lcd("termometer"), balL = lcd("tehtnica"), swL = lcd("štoparica");
  const table = dataTable([
    { key: "pos", label: "posoda" },
    { key: "w1", label: "topla <i>m</i>₁, <i>T</i>₁" },
    { key: "w2", label: "hladna <i>m</i>₂, <i>T</i>₂" },
    { key: "Tm", label: "<i>T</i> izm. [°C]" },
    { key: "Tc", label: "<i>T</i> izr. [°C]" },
  ], { empty: "Še ni meritev. Natoči hladno vodo, zlij k njej toplo, premešaj in zapiši končno temperaturo." });
  const graph = dataGraph({ x: [0, 120], y: [0, 60], xStep: 20, yStep: 10, xLabel: "t [s]", yLabel: "T [°C]", title: "Temperatura zmesi po zlivanju", origin: false });
  const graphNote = h("p", { class: "muted lab-graph-note", "aria-live": "polite" });
  const calc = h("div", { class: "lab-top-calc", "aria-live": "polite" });
  const qBox = h("div");
  const pts = [];
  const auto = { on: true, every: 2, next: 2 };
  let speed = 1, trial = null, asked = false, prvi = null; // prvi: prvi zapisani poskus (za primerjavo z napovedjo)
  const st = { m1: 100, T1: 80, m2: 100, T2: 20, tehtaj: true };

  const posSeg = seg("posoda", [["stiropor", "lonček iz stiropora"], ["casa400", "steklena čaša"]], B.posoda, (v) => ((B.posoda = v), B.faza === "prazno" || log.push("Posodo zamenjaš pri novem poskusu.", "info"), draw()));
  const lidT = toggle("pokrov s luknjo za termometer", true, (v) => ((B.pokrov = v), draw()));
  // nova mešanica (mase, temperature): napoved za prejšnjo ne velja več (napoved → kljuc)
  const noviPodatki = () => (draw(), N.osvezi());
  const m2Sl = slider({ label: "hladna voda m₂", min: 50, max: 150, step: 10, value: 100, unit: "g", onInput: (v) => ((st.m2 = v), noviPodatki()) });
  const T2Sl = slider({ label: "hladna voda T₂", min: 10, max: 25, step: 1, value: 20, unit: "°C", onInput: (v) => ((st.T2 = v), noviPodatki()) });
  const m1Sl = slider({ label: "topla voda m₁", min: 50, max: 150, step: 10, value: 100, unit: "g", onInput: (v) => ((st.m1 = v), noviPodatki()) });
  const T1Sl = slider({ label: "topla voda T₁", min: 40, max: 80, step: 5, value: 80, unit: "°C", onInput: (v) => ((st.T1 = v), noviPodatki()) });
  const wT = toggle("vodo stehtam (sicer natočim do oznake)", true, (v) => (st.tehtaj = v));
  const coldBtn = button("Natoči hladno vodo", () => cold(), "primary small");
  const mixBtn = button("Zlij toplo vodo v posodo", () => mix(), "primary small");
  const stirT = toggle("mešaj", false, (v) => ((B.mesaj = v), draw()));
  const recBtn = button("Zapiši končno temperaturo", () => record(), "primary small");
  const newBtn = button("Nov poskus", () => reset());

  layout(el, {
    extra: [
      h("div", { class: "lab-tit-top" }, stageBox(svg, h("div", { class: "lab-meters" }, thL, balL, swL)), controlsBox(
        grp("1. Posoda (kalorimeter)", row("posoda", posSeg), lidT),
        grp("2. Voda", m2Sl, T2Sl, m1Sl, T1Sl, wT),
        grp("3. Poskus", hint("Hladno vodo natoči v posodo in počakaj, da se termometer ustali. Nato zlij toplo vodo, premešaj in zapiši najvišjo temperaturo."), buttons(coldBtn, mixBtn), stirT, hitrostSeg([1, 10], 1, (v) => (speed = v)), buttons(recBtn, newBtn)),
        log,
      )),
      h("h4", { class: "lab-h" }, "Meritve"), table, calc,
      h("h4", { class: "lab-h" }, "Temperatura po zlivanju"), graph, graphNote, qBox,
      notes(POENOSTAVITVE_TOPLOTA.mesanje, `Toplotna bilanca: ${tex("m_1c(T_1 - T) = m_2c(T - T_2)")}, torej ${tex(String.raw`T = \frac{m_1T_1 + m_2T_2}{m_1 + m_2}`)}. Steklo ~0,83 kJ/(kg·K), k = 1,14 W/(m·K) (Schott Duran); stiropor k = 0,035 W/(m·K) (EN 13163). Termometer ±0,5 °C, tehtnica ±0,2 g. Ocene: mase in stene posod, prestop toplote, razplastenost.`),
    ],
    tryText: "Zmešaj 100 g vode z 80 °C in 100 g vode z 20 °C v lončku iz stiropora s pokrovom. Napovej končno temperaturo, nato poskus ponovi v stekleni čaši brez pokrova. Kaj se zgodi, če zapišeš temperaturo, preden premešaš?",
  });
  el.classList.add("lab");
  // Napoved pred zlivanjem: po zlivanju izračun (samo voda) že pokaže rezultat.
  const N = napoved({
    id: "T-zmesi",
    vprasanje: "Kolikšna bo temperatura zmesi, ko zliješ toplo vodo k hladni? Nastavi mase in temperature, nato napovej, preden zliješ.",
    enota: "°C",
    primer: "npr. 37",
    abs: 2,
    kljuc: () => `${st.m1}:${st.T1}:${trial?.k2 ?? `${st.m2}:${st.T2}`}`, // ko je hladna voda v posodi, štejeta njena drsnika ob nalivanju
    odprto: () => !trial?.T1 && !prvi,
    izmerjeno: () => prvi && { vrednost: prvi.T, besedilo: `${fixed(prvi.T, 1)}\u00a0°C (${fmt(prvi.m1, 0)}\u00a0g s ${fixed(prvi.T1, 1)}\u00a0°C in ${fmt(prvi.m2, 0)}\u00a0g s ${fixed(prvi.T2, 1)}\u00a0°C)` },
  });
  m2Sl.closest("fieldset").after(N.el); // pod drsniki za vodo: vprašanje pravi, naj jih najprej nastaviš
  qBox.before(N.primerjava);

  function cold() {
    if (B.faza === "zmes") return log.push("V posodi je že zmes. Za nov poskus pritisni »Nov poskus«.", "warn");
    const m = B.nalijHladno(st.m2, st.T2);
    trial = { pos: B.posoda, pokrov: B.pokrov, m2: st.tehtaj ? B.readM(m).value : st.m2, m2w: st.tehtaj, k2: `${st.m2}:${st.T2}` };
    if (st.tehtaj) balL.set(B.readM(m).text, "g", "hladna voda");
    else balL.set("", "", "ne tehtaš");
    pts.length = 0;
    log.push(`V posodi je hladna voda (${st.tehtaj ? `${fixed(trial.m2, 1)} g` : `do oznake ${st.m2} mL`}). Počakaj, da se termometer ustali.`, "info");
    N.osvezi(); // ponovno nalivanje z drugimi drsniki: druga mešanica
    stanje(), redraw(), draw();
  }
  function mix() {
    if (B.faza !== "hladna") return log.push(B.faza === "prazno" ? "Najprej natoči hladno vodo v posodo." : "Topla voda je že v posodi.", "warn");
    const r = B.zlij(st.m1, st.T1);
    trial.T2 = r.T2;
    trial.T1 = r.T1;
    trial.m1 = st.tehtaj ? B.readM(r.m1).value : st.m1;
    if (st.tehtaj) balL.set(B.readM(r.m1).text, "g", "topla voda");
    pts.length = 0;
    pts.push([0, B.readT().value]);
    zap.shrani();
    auto.next = auto.every;
    log.push(`Topla voda (${fixed(trial.T1, 1)} °C) je v posodi. Hladna je imela ${fixed(trial.T2, 1)} °C.`, "info");
    N.osvezi();
    redraw(), draw(), sync();
  }
  function record() {
    if (B.faza !== "zmes") return log.push("Najprej zlij toplo vodo k hladni.", "warn");
    const T = B.readT().value, Tc = T_IDEALNA(trial.m1, trial.T1, trial.m2, trial.T2);
    const name = `${trial.pos === "stiropor" ? "stiropor" : "steklo"}${trial.pokrov ? " s pokrovom" : ""}`;
    const g = (m, T) => `${trial.m2w ? fixed(m, 1) : `≈\u00a0${m}`}\u00a0g, ${fixed(T, 1)}\u00a0°C`;
    table.add({ pos: name, w1: g(trial.m1, trial.T1), w2: g(trial.m2, trial.T2), Tm: fixed(T, 1), Tc: fixed(Tc, 1) });
    if (B.premesano < 5) log.push("Zmesi nisi premešal: termometer pri dnu kaže temperaturo hladnejše plasti. Premešaj in zapiši znova.", "bad");
    else if (B.t > 240) log.push("Dolgo si čakal: zmes se je medtem že ohladila, zato je izmerjena temperatura nižja.", "warn");
    if (!trial.m2w) log.push("Vode nisi stehtal: maso si ocenil po oznaki, ki je natančna le na ~5 %.", "warn");
    trial.done = { T, Tc, ok: B.premesano >= 5 };
    if (!prvi && trial.done.ok) prvi = { T, m1: trial.m1, T1: trial.T1, m2: trial.m2, T2: trial.T2 }; // za napoved le veljavna meritev (premešano)
    N.osvezi();
    sync();
    if (trial.done.ok) vprasaj();
  }
  function vprasaj() {
    if (!asked) {
      asked = true;
      qBox.append(conclusion({
        text: "Zakaj je izmerjena končna temperatura malo nižja od izračunane?",
        options: [
          { t: "Topla voda je oddala toploto ne le hladni vodi, ampak tudi posodi, termometru in zraku.", ok: true, why: `Formula ${tex(String.raw`T = \frac{m_1T_1 + m_2T_2}{m_1 + m_2}`)} upošteva samo vodo. Steklena čaša (~110 g stekla) prejme kar nekaj toplote in jo oddaja v zrak, zato je zmes v njej za nekaj stopinj hladnejša. Lonček iz stiropora je lahek in dober izolator, zato je razlika manjša od 1 °C.` },
          { t: "Pri mešanju se je del toplote uničil.", ok: false, why: "Toplota se ne uniči. Kolikor je topla voda odda, toliko je prejmejo hladna voda, posoda in okolica." },
          { t: "Hladna voda se vedno segreje za več stopinj, kot se topla ohladi.", ok: false, why: "Pri enakih masah sta spremembi enaki: <i>m</i>₁Δ<i>T</i>₁ = <i>m</i>₂Δ<i>T</i>₂. Večjo spremembo ima voda z manjšo maso." },
          { t: "Termometer kaže preveč, ker je bil prej v topli vodi.", ok: false, why: "Sonda se ustali v nekaj sekundah. Če bi kazala preveč, bi bila izmerjena temperatura višja, ne nižja." },
        ],
      }));
    }
  }
  // Besedilo pod tabelo in grafom sledi korakom poskusa.
  function stanje() {
    table.setEmpty(B.faza === "prazno" ? "Še ni meritev. Natoči hladno vodo, zlij k njej toplo, premešaj in zapiši končno temperaturo."
      : B.faza === "hladna" ? "Hladna voda je v posodi. Počakaj, da se termometer ustali, nato zlij k njej toplo vodo."
      : "Zmes je v posodi. Premešaj in pritisni »Zapiši končno temperaturo«. V tabeli bo meritev šele, ko jo zapišeš.");
    const note = B.faza !== "zmes" ? "" : `Polna črta s točkami kaže odčitke termometra (vsaki 2 s), črtkana pa izračun, ki upošteva samo vodo (brez posode, termometra in zraka).${B.premesano < 5 ? " Dokler ne premešaš, je sonda pri dnu v hladnejši plasti, zato termometer kaže manj in odčitek le počasi raste." : ""} Zakaj termometer ostane malo pod črto, preveriš v sklepu, ko zapišeš končno temperaturo.`;
    if (graphNote.textContent !== note) graphNote.textContent = note; // aria-live: le ob spremembi, ne vsakih 100 ms
  }
  function sync() {
    stanje();
    if (!trial?.T1) return (calc.innerHTML = "");
    const Tc = T_IDEALNA(trial.m1, trial.T1, trial.m2, trial.T2);
    calc.innerHTML = `<p>Izračun (samo voda):</p>${texBlock(String.raw`T = \dfrac{m_1T_1 + m_2T_2}{m_1 + m_2} = \dfrac{${fixed(trial.m1, 1)}${en("g")} \cdot ${fixed(trial.T1, 1)}${en("°C")} + ${fixed(trial.m2, 1)}${en("g")} \cdot ${fixed(trial.T2, 1)}${en("°C")}}{${fixed(trial.m1 + trial.m2, 1)}${en("g")}} = ${rez(fixed(Tc, 1), "°C")}`)}${trial.done ? `<p>Izmeril si ${fixed(trial.done.T, 1)} °C, to je ${fixed(Math.abs(trial.done.T - Tc), 1)} °C ${trial.done.T < Tc ? "manj" : "več"}, kot kaže izračun.</p>` : ""}`;
  }
  function reset() {
    B.faza = "prazno";
    B.mesaj = false;
    stirT.set(false);
    trial = null;
    pts.length = 0;
    B.th.Tp = null;
    calc.innerHTML = "";
    balL.set("", "", "");
    stanje(), redraw(), draw();
  }
  function redraw() {
    const tMax = Math.max(120, Math.ceil(Math.max(B.t, zadnji(pts, (p) => p[0])) / 60) * 60);
    // Os T od 0 °C do vsaj 5 °C nad izračunom in najvišjo meritvijo: hladna voda, zmes in izračun so vedno na grafu.
    const top = Math.max(trial?.T1 ? T_IDEALNA(trial.m1, trial.T1, trial.m2, trial.T2) : 0, ...pts.map((p) => p[1]));
    const yMax = Math.max(40, Math.ceil((top + 5) / 10) * 10);
    graph.setAxes({ x: [0, tMax], xStep: tMax > 600 ? 120 : tMax > 180 ? 60 : 20, y: [0, yMax] }); // ≤ 11 oznak, da se na telefonu ne stikajo
    const ser = pts.length ? [{ id: "T", pts: [...pts], cls: "a", label: "termometer" }] : [];
    if (trial?.T1) ser.push({ id: "Tc", pts: [], cls: "b", label: "izračun", line: () => T_IDEALNA(trial.m1, trial.T1, trial.m2, trial.T2) });
    graph.draw(ser);
  }
  ura0(el, B, {
    speed: () => speed, auto, running: () => B.faza === "zmes",
    record: () => (pts.push([B.t, B.readT().value]), zap.shrani()),
    tick: () => {
      const r = B.readT();
      thL.set(B.faza === "prazno" ? "" : r.text, "°C", B.faza === "prazno" ? "posoda je prazna" : B.mesaj ? "mešaš" : "sonda pri dnu");
      swL.set(B.faza === "zmes" ? ura(B.t) : "", "", B.faza === "zmes" ? "od zlivanja" : "začne ob zlivanju");
      if (B.faza === "zmes") stanje(), redraw();
      draw();
    },
  });

  // ---------------------------------------------------------------- risba (1 cm = 12 px)
  function draw() {
    svg.replaceChildren();
    const yB = 214, P = POSODE[B.posoda];
    s("line", { x1: 0, y1: yB + 1, x2: W, y2: yB + 1, class: "lab-tit-bench" }, svg);
    // kozarca s toplo in hladno vodo (pred zlivanjem)
    const small = (xc, m, T, name, empty) => {
      const x0 = xc - 34, x1 = xc + 34, A = (Math.PI * 0.068 * 0.068) / 4;
      if (!empty) voda(svg, x0, x1, yB - (m / 1e6 / A) * 1200, yB, T);
      casa(svg, x0, x1, yB - 96, yB);
      label(svg, xc, yB + 16, name, "tick small");
      label(svg, xc, yB - 104, empty ? "prazna" : `${m} g, ${T} °C`, "tick small");
    };
    small(52, st.m1, st.T1, "topla voda", B.faza === "zmes");
    small(348, st.m2, st.T2, "hladna voda", B.faza !== "prazno");
    // kalorimeter
    const xc = 200, wd = P.d * 1200, x0 = xc - wd / 2, x1 = xc + wd / 2, yT = yB - 130;
    if (B.faza !== "prazno") {
      const w = B.voda, Hpx = geometrija(P, w.m).H * 1200;
      const lo = w.T - B.plasti, hi = w.T + (B.plasti * (B.m2 ?? 0.1)) / (B.m1 ?? 0.1);
      voda(svg, x0 + 3, x1 - 3, yB - Hpx, yB - 3, lo);
      if (B.plasti > 0.5) s("rect", { x: x0 + 5, y: yB - Hpx, width: wd - 10, height: Hpx * 0.45, fill: barva(hi), opacity: 0.9 }, svg);
    }
    if (B.posoda === "stiropor") {
      s("path", { d: `M${x0 - 8},${yT} L${x0},${yB} H${x1} L${x1 + 8},${yT}`, class: "lab-top-foam" }, svg);
      s("path", { d: `M${x0 - 2},${yT} L${x0 + 4},${yB - 4} H${x1 - 4} L${x1 + 2},${yT}`, class: "lab-top-foam-in" }, svg);
    } else casa(svg, x0, x1, yT, yB);
    if (B.pokrov) s("rect", { x: x0 - 12, y: yT - 7, width: wd + 24, height: 7, rx: 2, class: B.posoda === "stiropor" ? "lab-top-foam" : "lab-top-lid" }, svg);
    sonda(svg, xc - 18, yT - 40, yB - 10);
    if (B.mesaj) s("line", { x1: xc + 30, y1: yT - 30, x2: xc + 8, y2: yB - 8, class: "lab-top-rod" }, svg);
    label(svg, xc, yB + 16, B.posoda === "stiropor" ? "lonček iz stiropora" : "steklena čaša", "tick small");
    merilo(svg, 300, yB + 30, 24, "2 cm");
    svg.setAttribute("aria-label", `Kalorimeter: ${P.name}${B.pokrov ? " s pokrovom" : ""}. ${B.faza === "prazno" ? "Posoda je prazna." : B.faza === "hladna" ? "V posodi je hladna voda." : `V posodi je zmes${B.plasti > 0.5 ? ", topla voda je še zgoraj" : ""}.`}`);
  }
  // obnovljeno: zadnji poskus (krivulja in izračun) ostane, dokler ne natočiš nove vode
  zap.vezi(table, {
    get: () => ({ trial, pts, prvi, napoved: N.stanje() }),
    set: (d) => {
      if (d?.prvi && ["T", "m1", "T1", "m2", "T2"].every((k) => Number.isFinite(d.prvi[k]))) prvi = d.prvi;
      if (d?.trial && Number.isFinite(d.trial.m1) && Number.isFinite(d.trial.T1) && Number.isFinite(d.trial.m2) && Number.isFinite(d.trial.T2)) trial = d.trial;
      if (Array.isArray(d?.pts)) pts.push(...d.pts.filter((p) => Array.isArray(p) && p.every(Number.isFinite)));
      N.obnovi(d?.napoved); // zadnja, ko so poskus in meritve že obnovljeni
      if (trial?.done?.ok) vprasaj();
      sync();
    },
  });
  redraw();
  draw();
  thL.set("", "°C", "posoda je prazna");
}

// ================================================================ taljenje ledu in vrenje vode
export function labFaze(el) {
  const zap = shramba(el); // meritve ostanejo ob vrnitvi (lab.js); nov vklop kuhalnika jih zamenja z novimi
  const B = new FazeBench({ seed: zap.seed });
  const W = 400, H = 262;
  const svg = svgBox(W, H, "lab-bench lab-top lab-top-faze");
  const log = eventLog();
  const thL = lcd("termometer"), swL = lcd("štoparica"), plL = lcd("kuhalnik");
  const status = h("p", { class: "lab-status", "aria-live": "polite" });
  const table = dataTable([
    { key: "t", label: "<i>t</i> [min:s]" },
    { key: "T", label: "<i>T</i> [°C]" },
    { key: "v", label: "v čaši" },
  ], { empty: "Še ni meritev. Vklopi kuhalnik; meritve se zapisujejo vsakih 30 s." });
  const graph = dataGraph({ x: [0, 20], y: [-25, 115], xStep: 2, yStep: 20, xLabel: "t [min]", yLabel: "T [°C]", title: "Temperatura vsebine čaše med segrevanjem", origin: false });
  const qBox = h("div");
  const meas = [];
  const auto = { on: true, every: 30, next: 30 };
  let speed = 10, nEv = 0, gram = 150, salt = 0;
  const asked = new Set();

  const iceSeg = seg("led", [["100", "100 g"], ["150", "150 g"], ["200", "200 g"]], "150", (v) => (gram = +v));
  const saltSeg = seg("sol", [["0", "brez"], ["10", "10 g"], ["30", "30 g"]], "0", (v) => (salt = +v));
  const krajSel = select({ label: "kraj (zračni tlak)", options: Object.entries(KRAJI).map(([k, x]) => [k, `${x.name}, ${fmt(tlakNaVisini(x.h) / 1000, 1)} kPa`]), value: B.kraj, onChange: (v) => ((B.kraj = v), draw()) });
  const prepBtn = button("Pripravi čašo z ledom", () => prep(), "primary small");
  const stSeg = seg("stopnja kuhalnika", [["1", "1"], ["2", "2"], ["3", "3"]], "2", (v) => (B.stopnja = +v));
  const posSeg = seg("termometer", [["sredina", "v sredini"], ["dno", "na dnu"]], "sredina", (v) => ((B.polozaj = v), v === "dno" && log.push("Sonda se zdaj dotika dna čaše.", "info"), draw()));
  const onBtn = button("Vklopi kuhalnik", () => setOn(!B.on), "primary small");
  const autoT = toggle("zapisuj vsakih 30 s", true, (v) => (auto.on = v));
  const recBtn = button("Zapiši meritev", () => record(false));

  layout(el, {
    extra: [
      h("div", { class: "lab-tit-top" }, stageBox(svg, h("div", { class: "lab-meters" }, thL, swL, plL), status), controlsBox(
        grp("1. Priprava", hint("V čašo 600 mL daš zdrobljen led iz zamrzovalnika (−15 °C). Lahko mu dodaš kuhinjsko sol."), row("led", iceSeg), row("sol", saltSeg), krajSel, buttons(prepBtn)),
        grp("2. Segrevanje", hint("Led ves čas mešaš. Sonda termometra naj bo v sredini, ne na dnu."), row("stopnja", stSeg), row("termometer", posSeg), buttons(onBtn), hitrostSeg([1, 10, 60], 10, (v) => (speed = v)), autoT, buttons(recBtn)),
        log,
      )),
      h("h4", { class: "lab-h" }, "Meritve"), table,
      h("h4", { class: "lab-h" }, "Krivulja segrevanja"), graph, qBox,
      notes(POENOSTAVITVE_TOPLOTA.faze, "Talilna toplota ledu 334 kJ/kg, izparilna toplota vode 2257 kJ/kg pri 100 °C, specifična toplota ledu 2,1 kJ/(kg·K) (CRC Handbook). Vrelišče iz Antoinove enačbe (pri 101,3 kPa 100,0 °C, pri 96 kPa 98,5 °C, kot v parnih tabelah); tlak iz standardne atmosfere (ISA). Tališče slane vode: CRC Handbook (5 % NaCl −3,05 °C, 10 % −6,56 °C, evtektik −21,1 °C). Ocene: moč, ki jo kuhalnik odda v čašo, izgube, segrevanje dna."),
    ],
    tryText: "Segrevaj 150 g ledu brez soli na stopnji 2 (×60). Kaj se dogaja s temperaturo, ko se led tali, in kaj, ko voda vre? Pri kateri temperaturi zavre voda v Ljubljani in pri kateri na Kredarici? Nato ponovi z 10 g soli in s sondo na dnu čaše.",
  });
  el.classList.add("lab");

  function prep() {
    B.pripravi(gram, salt);
    meas.length = 0;
    table.clear();
    auto.next = auto.every;
    nEv = 0;
    B.events.length = 0;
    onBtn.textContent = "Vklopi kuhalnik";
    log.push(`V čaši je ${gram} g zdrobljenega ledu${salt ? ` in ${salt} g soli` : ""}.`, "info");
    redraw(), draw();
  }
  function setOn(v) {
    if (v && B.W < 0.02) return log.push("V čaši skoraj ni več vode. Pripravi novo čašo z ledom.", "warn");
    if (v && !B.tekla && zap.obnovljeno) (meas.length = 0), table.clear();
    if (v && !B.tekla) record(true), (B.tekla = true), (auto.next = auto.every);
    B.on = v;
    onBtn.textContent = v ? "Izklopi kuhalnik" : "Vklopi kuhalnik";
    draw();
  }
  function record(isAuto) {
    const r = B.readT();
    if (!Number.isFinite(r.value)) return;
    if (zap.obnovljeno) (meas.length = 0), table.clear(); // obnovljene meritve so od prejšnjega obiska: nova čaša, nov niz
    meas.push([B.t / 60, r.value]);
    table.add({ t: minSek(B.t), T: fixed(r.value, 1), v: B.stanje }, { quiet: isAuto });
    if (!isAuto && B.polozaj === "dno" && B.Pk > 20 && !asked.has("dno-hint")) asked.add("dno-hint"), log.push("Sonda se dotika dna, ki je na kuhalniku toplejše od vode. Termometer kaže preveč.", "warn");
    redraw();
  }
  function redraw() {
    const tMax = Math.max(20, Math.ceil(Math.max(B.t / 60, zadnji(meas, (p) => p[0])) / 10) * 10);
    graph.setAxes({ x: [0, tMax], xStep: tMax > 40 ? 10 : tMax > 20 ? 5 : 2 });
    graph.draw(meas.length ? [{ id: "T", pts: [...meas], cls: "a", label: "termometer" }] : []);
  }
  function ask(k, q) {
    if (asked.has(k)) return;
    asked.add(k);
    qBox.append(conclusion(q));
  }
  const say = {
    tali: () => (B.sol > 0 ? ["Sol topi led: nastaja slana voda, temperatura pada pod 0 °C.", "info"] : ["Led se začne taliti. Opazuj termometer.", "info"]),
    stalilo: (e) => [`Ves led se je stalil (pri ${fmt(e.T, 1)} °C). Zdaj se segreva voda.`, "ok"],
    vre: (e) => [`Voda vre pri ${fixed(e.T, 1)} °C. Mehurčki so vodna para.`, "ok"],
    suho: () => ["Skoraj vsa voda je izparela, zato se je kuhalnik izklopil: prazna čaša na vroči plošči lahko poči.", "bad"],
  };
  ura0(el, B, {
    speed: () => speed, auto, running: () => B.tekla, record,
    tick: () => {
      while (nEv < B.events.length) {
        const e = B.events[nEv++];
        log.push(...say[e.type](e));
        if (e.type === "stalilo" && B.sol === 0)
          ask("tali", {
            text: "Zakaj je temperatura med taljenjem ledu ostala pri 0\u00a0°C, čeprav je kuhalnik ves čas grel?",
            options: [
              { t: "Vsa dovedena toplota se je porabila za taljenje: za razbijanje vezi med molekulami v kristalu ledu, ne za hitrejše gibanje molekul.", ok: true, why: "To je talilna toplota: za 1 kg ledu pri 0 °C potrebuješ 334 kJ. Dokler je v čaši še led, temperatura ne naraste. Iz dolžine ravnega dela grafa lahko oceniš moč kuhalnika: <i>P</i> ≈ <i>m</i> · 334 kJ/kg / <i>t</i>." },
              { t: "Kuhalnik med taljenjem ni grel.", ok: false, why: "Kuhalnik je grel ves čas z enako močjo. Toplota je šla v led, a je ni bilo videti na termometru." },
              { t: "Termometer v ledu ne meri pravilno.", ok: false, why: "Termometer meri pravilno: zmes ledu in vode ima res 0 °C. Ko se led stali, temperatura spet raste." },
              { t: "Led toploto odbija nazaj v zrak.", ok: false, why: "Led toplote ne odbija, prejema jo. Vsa prejeta toplota se porabi za taljenje, zato temperatura ne naraste." },
            ],
          });
        if (e.type === "vre" && e.T < 99.5) // ob morju voda zavre pri ~100 °C: vprašanje »zakaj ne pri 100 °C« tam ni smiselno
          ask("vre", {
            text: `Zakaj je voda zavrela pri ${fixed(e.T, 1)}\u00a0°C in ne točno pri 100\u00a0°C?`,
            options: [
              { t: "Vrelišče je odvisno od zračnega tlaka: 100 °C velja pri 101,3 kPa. Višje kot smo, manjši je tlak, zato voda zavre pri nižji temperaturi.", ok: true, why: `Voda zavre, ko je tlak njene pare enak zračnemu tlaku. ${B.sol > 0 ? "Sol vrelišče še malo zviša. " : ""}Ob morju voda vre pri 100 °C, v Ljubljani pri ~99 °C, na Kredarici pri ~92 °C. V loncu na pritisk je tlak večji, zato voda vre pri ~120 °C in hrana se skuha hitreje.` },
              { t: "Termometer je pokvarjen.", ok: false, why: "Termometer meri na ±0,5 °C. Razlika je v zraku nad nami, ne v termometru: izberi drug kraj in poglej." },
              { t: "Kuhalnik je prešibak, da bi vodo segrel do 100 °C.", ok: false, why: "Tudi z najmočnejšo stopnjo voda ne bo toplejša od vrelišča. Več moči pomeni le, da voda hitreje izpareva." },
            ],
          });
      }
      const r = B.readT();
      thL.set(r.text, "°C", B.polozaj === "dno" ? "sonda na dnu" : "sonda v sredini");
      swL.set(ura(B.t), "", B.tekla ? "od vklopa" : "čaka na vklop");
      plL.set(B.on ? String(B.stopnja) : "0", "", B.on ? `stopnja ${B.stopnja}` : B.Pk > 5 ? "izklopljen, še topel" : "izklopljen");
      status.textContent = `V čaši: ${B.stanje}${B.sol ? " (slana)" : ""}. Vrelišče tu: ${fixed(vrelisce(B.p), 1)}\u00a0°C.`;
      if (!B.on && onBtn.textContent !== kotNaZaslonu("Vklopi kuhalnik")) onBtn.textContent = "Vklopi kuhalnik";
      if (B.tekla) redraw();
      draw();
    },
  });

  // ---------------------------------------------------------------- risba (1 cm = 12 px)
  const ICE = Array.from({ length: 30 }, (_, i) => ({ x: (i * 0.37) % 1, y: Math.floor(i / 6), r: (i * 47) % 90 }));
  function draw() {
    svg.replaceChildren();
    const P = POSODE.casa600, yB = 222, wd = P.d * 1200, xc = 250, x0 = xc - wd / 2, x1 = xc + wd / 2, yT = yB - 144;
    s("line", { x1: 0, y1: 246, x2: W, y2: 246, class: "lab-tit-bench" }, svg);
    // kuhalnik
    s("rect", { x: 160, y: yB + 2, width: 180, height: 22, rx: 4, class: "lab-top-plate" }, svg);
    s("rect", { x: 178, y: yB, width: 144, height: 5, rx: 2, class: "lab-top-plate-top" }, svg);
    if (B.Pk > 3) s("rect", { x: 178, y: yB, width: 144, height: 5, rx: 2, class: "fill-danger", opacity: clamp(B.Pk / 250, 0, 0.9).toFixed(2) }, svg);
    s("circle", { cx: 326, cy: yB + 13, r: 6, class: "lab-top-knob" }, svg);
    label(svg, 154, yB + 17, B.on ? `stopnja ${B.stopnja}` : "izklopljen", "tick small", "end");
    // vsebina: tekoča voda in koščki ledu
    const A = (Math.PI * P.d * P.d) / 4;
    // koščki ledu: brez vode ležijo na dnu, v vodi plavajo tik pod gladino
    const hl = (B.ml / VODA.rho / A) * 1200, nIce = Math.min(30, Math.round((B.led / 0.2) * 30)), plava = hl > 14;
    if (B.ml > 1e-4) voda(svg, x0, x1, yB - hl, yB, B.T);
    for (let i = 0; i < nIce; i++) {
      const c = ICE[i], col = i % 6, rw = Math.floor(i / 6);
      const x = x0 + 8 + (col * (wd - 30)) / 5 + c.x * 6;
      const y = plava ? Math.min(yB - 13, yB - hl - 4 + rw * 10) : yB - 13 - rw * 10;
      s("rect", { x, y, width: 14, height: 11, rx: 2, transform: `rotate(${c.r - 45} ${x + 7} ${y + 5})`, class: "lab-top-ice" }, svg);
    }
    if (B.sol > 0 && B.led > 0.01 && !plava) for (let i = 0; i < 8; i++) s("circle", { cx: x0 + 14 + i * 11, cy: yB - 18 - Math.ceil(nIce / 6) * 10 + ((i * 5) % 7), r: 1.8, class: "lab-top-salt" }, svg);
    if (B.stanje === "voda vre") mehurcki(svg, x0, x1, yB - hl, yB, 11), para(svg, xc, yT, 0.7);
    else if (B.T > 50 && B.ml > 0.01) para(svg, xc, yT, (B.T - 50) / 80);
    casa(svg, x0, x1, yT, yB);
    for (let v = 100; v <= 500; v += 100) {
      const y = yB - (v / 1e6 / A) * 1200;
      s("line", { x1: x0, y1: y, x2: x0 + 10, y2: y, class: "lab-mark" }, svg);
      if (v % 200 === 0) label(svg, x0 + 13, y + 4, String(v), "tick small", "start");
    }
    sonda(svg, x1 - 22, yT - 42, B.polozaj === "dno" ? yB - 2 : yB - 40);
    label(svg, xc, 256, "čaša 600 mL na kuhalniku", "tick small");
    // tlak in vrelišče
    label(svg, 12, 30, KRAJI[B.kraj].name, "tick small", "start");
    label(svg, 12, 48, `p = ${fmt(B.p / 1000, 1)} kPa`, "tick small", "start");
    label(svg, 12, 66, `vrelišče ${fixed(vrelisce(B.p), 1)} °C`, "tick small", "start");
    merilo(svg, 20, 238, 24, "2 cm");
    svg.setAttribute("aria-label", `Čaša na kuhalniku (${B.on ? `stopnja ${B.stopnja}` : "izklopljen"}). V čaši: ${B.stanje}, ${fmt(B.led * 1000, 0)} g ledu in ${fmt(B.ml * 1000, 0)} g vode${B.sol ? ", s soljo" : ""}. Sonda termometra je ${B.polozaj === "dno" ? "na dnu" : "v sredini"}.`);
  }
  zap.vezi(table, {
    get: () => ({ meas }),
    set: (d) => Array.isArray(d?.meas) && meas.push(...d.meas.filter((p) => Array.isArray(p) && p.length === 2 && p.every(Number.isFinite))),
  });
  redraw();
  draw();
}

// ================================================================ ohlajanje čaja v različnih posodah
// Temperatura čaja v prvi napolnjeni posodi ob času tMin [min]: prva meritev ob tMin ali pozneje. Za napoved.
export function poPolUre(meas, imena, tMin = 30) {
  const i = imena.findIndex(Boolean), p = i < 0 ? null : meas[i]?.find((q) => q[0] >= tMin - 1e-6);
  return p ? { vrednost: p[1], besedilo: `${fixed(p[1], 1)}\u00a0°C (posoda ${i + 1}: ${imena[i]}, po ${fmt(p[0], 0)}\u00a0min)` } : null;
}

export function labOhlajanje(el) {
  const zap = shramba(el); // meritve ostanejo ob vrnitvi (lab.js); novo nalivanje jih zamenja z novimi
  const B = new OhlajanjeBench({ seed: zap.seed });
  const W = 400, H = 242;
  const svg = svgBox(W, H, "lab-bench lab-top lab-top-ohl");
  const log = eventLog();
  const thL = [0, 1, 2].map((i) => lcd(`posoda ${i + 1}`));
  const swL = lcd("štoparica");
  const CLS = ["a", "b", "c"];
  const table = dataTable([
    { key: "t", label: "<i>t</i> [min]" },
    { key: "T0", label: "<i>T</i>₁ [°C]" },
    { key: "T1", label: "<i>T</i>₂ [°C]" },
    { key: "T2", label: "<i>T</i>₃ [°C]" },
  ], { empty: "Še ni meritev. Nalij čaj; meritve se zapisujejo vsako minuto." });
  const graph = dataGraph({ x: [0, 60], y: [20, 100], xStep: 10, yStep: 10, xLabel: "t [min]", yLabel: "T [°C]", title: "Ohlajanje čaja v treh posodah", origin: false });
  const qBox = h("div");
  const meas = [[], [], []];
  const auto = { on: true, every: 60, next: 60 };
  let speed = 60, asked = false, imena = [null, null, null], nalite = null; // imena in vrste posod ob nalivanju (tudi za obnovljene meritve)
  const opts = [["", "brez posode"], ...Object.entries(SKODELICE).map(([k, x]) => [k, x.name])];
  const sels = [0, 1, 2].map((i) => select({ label: `posoda ${i + 1}`, options: opts, value: B.vrste[i], onChange: (v) => ((B.vrste[i] = v || null), draw()) }));
  const pourBtn = button(`Nalij čaj (${CAJ.T} °C, ${CAJ.m * 1000} g)`, () => pour(), "primary small");
  const recBtn = button("Zapiši meritev", () => record(false));

  layout(el, {
    extra: [
      h("div", { class: "lab-tit-top" }, stageBox(svg, h("div", { class: "lab-meters" }, ...thL, swL)), controlsBox(
        grp("1. Posode", hint("Izberi tri posode. V vsako naliješ enako čaja, posode imajo sobno temperaturo (20 °C)."), ...sels, buttons(pourBtn)),
        grp("2. Merjenje", hitrostSeg([10, 60, 300], 60, (v) => (speed = v)), buttons(recBtn)),
        log,
      )),
      h("h4", { class: "lab-h" }, "Meritve"), table,
      h("h4", { class: "lab-h" }, "Ohlajanje"), graph, qBox,
      notes(POENOSTAVITVE_TOPLOTA.ohlajanje, "Newtonov zakon ohlajanja: toplotni tok je sorazmeren z razliko temperatur, <i>P</i> = <i>G</i> (<i>T</i> − <i>T</i><sub>sobe</sub>). Porcelan ~1,1 kJ/(kg·K), k ≈ 1,5 W/(m·K); stiropor k = 0,035 W/(m·K) (EN 13163); izhlapevanje po analogiji Chilton–Colburn. Ocene: mase in stene posod, prestop toplote, termovka."),
    ],
    tryText: "Nalij čaj v porcelansko skodelico s pokrovčkom in brez njega ter v termovko. Napovej, v kateri bo čez pol ure najtoplejši. Zakaj se čaj na začetku ohlaja hitreje kot pozneje? Kaj naredi pokrovček?",
  });
  el.classList.add("lab");
  // Napoved pred nalivanjem: temperatura v prvi izbrani posodi po 30 minutah (število, ±3 °C). Velja za posodo, ki je bila
  // izbrana ob napovedi: če jo zamenjaš, se napoved pobriše (o.kljuc).
  const prva = () => B.vrste.findIndex(Boolean);
  const N = napoved({
    id: "T-po-30-min",
    vprasanje: () => {
      const i = prva();
      return i < 0 ? "Izberi vsaj eno posodo, nato napovej temperaturo čaja v njej po 30 minutah." : `Kolikšna bo temperatura čaja v posodi ${i + 1} (${SKODELICE[B.vrste[i]].name}) 30 minut po nalivanju? Čaj ima ob nalivanju ${CAJ.T}\u00a0°C, soba 20\u00a0°C. Napovej, preden naliješ.`;
    },
    enota: "°C",
    primer: "npr. 65",
    abs: 3,
    kljuc: () => `${prva()}:${B.vrste[prva()]}`,
    odprto: () => !B.cups && !meas.some((m) => m.length),
    izmerjeno: () => poPolUre(meas, imena, 30),
  });
  el.querySelector(".demo-controls")?.prepend(N.el);
  qBox.before(N.primerjava);

  function pour() {
    if (!B.vrste.some(Boolean)) return log.push("Izberi vsaj eno posodo.", "warn");
    B.nalij();
    B.cups.forEach((c, i) => c && (B.th[i].Tp = c.T)); // sonda je takoj v čaju: zapis pri t = 0 ni prazen (sicer NaN, »1 izven grafa«)
    meas.forEach((m) => (m.length = 0));
    imena = B.vrste.map((v, i) => (B.cups[i] && v ? SKODELICE[v].name : null));
    nalite = [...B.vrste];
    table.clear();
    auto.next = auto.every;
    record(true);
    log.push("Čaj je v posodah. Štoparica teče.", "info");
    draw();
  }
  function record(isAuto) {
    if (!B.cups) return log.push("Najprej nalij čaj.", "warn");
    const r = [0, 1, 2].map((i) => B.readT(i));
    r.forEach((x, i) => x && meas[i].push([B.t / 60, x.value]));
    table.add({ t: isAuto ? String(Math.round(B.t / 60)) : fixed(B.t / 60, 1), T0: r[0] ? fixed(r[0].value, 1) : "–", T1: r[1] ? fixed(r[1].value, 1) : "–", T2: r[2] ? fixed(r[2].value, 1) : "–" }, { quiet: isAuto });
    redraw();
    if (B.t >= 20 * 60) vprasaj();
  }
  function vprasaj() {
    if (!asked) {
      asked = true;
      qBox.append(conclusion({
        text: "Zakaj se čaj v zaprti termovki skoraj ne ohladi, v odprti skodelici pa hitro?",
        options: [
          { t: "Med stenama termovke je vakuum (ni prevajanja in konvekcije), svetleča stena slabo seva, zamašek pa prepreči izhlapevanje.", ok: true, why: "Čaj oddaja toploto s prevajanjem skozi steno, s konvekcijo zraka, s sevanjem in z izhlapevanjem z gladine. Termovka zavira vse štiri poti. Odprta skodelica največ izgubi z izhlapevanjem: zato tudi pokrovček veliko pomaga. Bolj ko je čaj topel, hitreje se ohlaja (Newtonov zakon), zato je krivulja na začetku strma." },
          { t: "Termovka je iz kovine, ki dobro prevaja toploto in jo vrača čaju.", ok: false, why: "Dober prevodnik toploto odvaja, ne vrača. Termovka deluje, ker med notranjo in zunanjo steno ni snovi, ki bi prevajala." },
          { t: "V termovki je manj čaja.", ok: false, why: "V vseh posodah je 200 g čaja. Razlika je v tem, kako hitro posoda prepušča toploto v okolico." },
          { t: "Porcelan toploto ustvarja, termovka pa ne.", ok: false, why: "Posoda toplote ne ustvarja. Porcelan na začetku čaju toploto vzame (skodelica se segreje), zato se čaj v težki skodelici v prvi minuti ohladi za ~15 °C." },
        ],
      }));
    }
  }
  function redraw() {
    const tMax = Math.max(60, Math.ceil(Math.max(B.t / 60, ...meas.map((m) => zadnji(m, (p) => p[0]))) / 30) * 30);
    graph.setAxes({ x: [0, tMax], xStep: tMax > 120 ? 30 : 10 });
    graph.draw(meas.map((pts, i) => (imena[i] ? { id: `c${i}`, pts: [...pts], cls: CLS[i], shape: i === 1 ? "^" : "o", label: `${i + 1}: ${imena[i]}` } : null)).filter(Boolean));
  }
  ura0(el, B, {
    speed: () => speed, auto, running: () => B.teče, record,
    tick: () => {
      N.osvezi(); // izbira posod spremeni vprašanje (in pobriše napoved za drugo posodo), nalivanje jo zapre, meritev po 30 min jo primerja
      thL.forEach((L, i) => {
        const r = B.readT(i);
        L.set(r ? r.text : "", "°C", B.vrste[i] ? SKODELICE[B.vrste[i]].name : "brez posode");
      });
      swL.set(B.teče ? ura(B.t) : "", "", B.teče ? "od nalivanja" : "nalij čaj");
      if (B.teče) redraw();
      draw();
    },
  });

  // ---------------------------------------------------------------- risba: tri posode (1 cm = 9 px)
  function cup(xc, vrsta, c, i) {
    const yB = 196;
    label(svg, xc, yB + 16, `${i + 1}`, "lbl small");
    if (!vrsta) return void s("rect", { x: xc - 30, y: yB - 60, width: 60, height: 60, rx: 6, class: "lab-socket" }, svg);
    const S = SKODELICE[vrsta], P = POSODE[S.posoda], wd = P.d * 900;
    const x0 = xc - wd / 2, x1 = xc + wd / 2;
    const tall = S.posoda === "termovka" ? 130 : S.posoda === "stiropor" ? 92 : 80;
    const yT = yB - tall;
    const T = c ? c.T : 20, H = c ? Math.min(tall - 8, geometrija(P, c.m).H * 900) : 0;
    if (S.posoda === "termovka") {
      s("rect", { x: x0 - 7, y: yT, width: wd + 14, height: tall, rx: 10, class: "lab-top-thermos" }, svg);
      if (c && !S.pokrov) s("ellipse", { cx: xc, cy: yT + 6, rx: wd / 2 - 2, ry: 4, class: "lab-top-tea" }, svg);
      if (S.pokrov) s("rect", { x: xc - wd / 2 + 4, y: yT - 14, width: wd - 8, height: 16, rx: 3, class: "lab-top-stopper" }, svg);
    } else {
      if (S.posoda === "porcelan" || S.posoda === "kovina") s("path", { d: `M${x1},${yT + 18} q22,4 0,40`, class: S.posoda === "kovina" ? "lab-top-enamel-h" : "lab-top-porc-h" }, svg);
      if (c) s("rect", { x: x0 + 3, y: yB - H, width: wd - 6, height: H - 3, fill: barva(T), class: "lab-top-tea-in" }, svg);
      const path = S.posoda === "stiropor" ? `M${x0 - 6},${yT} L${x0 + 2},${yB} H${x1 - 2} L${x1 + 6},${yT} Z` : `M${x0},${yT} V${yB - 8} Q${x0},${yB} ${x0 + 8},${yB} H${x1 - 8} Q${x1},${yB} ${x1},${yB - 8} V${yT} Z`;
      s("path", { d: path, class: { porcelan: "lab-top-porc", kovina: "lab-top-enamel", stiropor: "lab-top-foam" }[S.posoda] }, svg);
      if (c) s("rect", { x: x0 + 4, y: yB - H, width: wd - 8, height: 4, class: "lab-top-tea" }, svg);
      if (S.pokrov) s("rect", { x: x0 - 8, y: yT - 7, width: wd + 16, height: 7, rx: 3, class: S.posoda === "stiropor" ? "lab-top-foam" : "lab-top-porc" }, svg);
    }
    if (c) sonda(svg, x0 + 12, yT - 34, yB - 14);
    if (c && !S.pokrov && T > 40) para(svg, xc + 6, yT - 4, (T - 40) / 60);
  }
  function draw() {
    svg.replaceChildren();
    s("line", { x1: 0, y1: 197, x2: W, y2: 197, class: "lab-tit-bench" }, svg);
    [70, 200, 330].forEach((x, i) => cup(x, B.vrste[i], B.cups?.[i], i));
    merilo(svg, 360, 226, 18, "2 cm");
    svg.setAttribute("aria-label", `Tri posode s čajem: ${B.vrste.map((k, i) => `${i + 1} ${k ? SKODELICE[k].name : "brez posode"}`).join(", ")}.`);
  }
  zap.vezi(table, {
    get: () => ({ meas, imena, vrste: nalite, napoved: N.stanje() }),
    set: (d) => {
      // napoved obnovimo zadnjo: izbira posod spremeni ključ napovedi (kljuc) in bi jo sicer pobrisala
      if (!Array.isArray(d?.meas) || !Array.isArray(d.imena)) return N.obnovi(d?.napoved);
      // posode, v katere je bil čaj nalit: izbira in risba se ujemata z obnovljenimi meritvami
      const vrste = Array.isArray(d.vrste) ? d.vrste : d.imena.map((n) => Object.keys(SKODELICE).find((k) => SKODELICE[k].name === n)); // starejši zapis: po imenu
      vrste.slice(0, 3).forEach((v, i) => sels[i].set(Object.hasOwn(SKODELICE, v ?? "") ? v : ""));
      nalite = [...B.vrste];
      d.meas.slice(0, 3).forEach((m, i) => Array.isArray(m) && meas[i].push(...m.filter((p) => Array.isArray(p) && p.every(Number.isFinite))));
      imena = [0, 1, 2].map((i) => (typeof d.imena[i] === "string" ? d.imena[i] : null));
      N.obnovi(d?.napoved);
      if (zadnji(meas.flat(), (p) => p[0]) >= 20) vprasaj();
    },
  });
  redraw();
  draw();
}

// ================================================================ Boylov zakon: brizga in senzor tlaka
// Napoved »prostornino razpoloviš«: razmerje tlakov pri prvem paru meritev istega poskusa, pri katerem je
// prostornina na skali natanko pol manjša (±2 %). Meritve, zapisane pred ustalitvijo, šele, če drugih ni. Za napoved.
const pisi = (x, t) => x && x.textContent !== t && (x.textContent = t);
export function razmerjeTlakov(meas) {
  const pari = [];
  for (const a of meas) for (const b of meas) if (a.s === b.s && Math.abs(a.V / b.V - 2) <= 0.04 && Number.isFinite(a.p) && Number.isFinite(b.p) && a.p > 0) pari.push({ a, b, r: b.p / a.p, ok: !a.nestalno && !b.nestalno });
  const P = pari.find((x) => x.ok) || pari[0];
  return P ? { V1: P.a.V, V2: P.b.V, p1: P.a.p, p2: P.b.p, vrednost: P.r } : null;
}

export function labBoyle(el) {
  const zap = shramba(el); // meritve ostanejo ob vrnitvi (lab.js)
  const B = new BoyleBench({ seed: zap.seed });
  const W = 400, H = 250, S = 2.6, xb0 = 62, yc = 74, rb = 19.5; // 2,6 px na mL (≈ 1,46 px na mm), polmer valja brizge
  const svg = svgBox(W, H, "lab-bench lab-top lab-boy");
  const log = eventLog();
  const pL = lcd("senzor tlaka"), vL = lcd("prostornina na skali");
  const table = dataTable([
    { key: "s", label: "poskus" },
    { key: "V", label: "<i>V</i> [mL]" },
    { key: "p", label: "<i>p</i> [kPa]" },
  ], { empty: "Še ni meritev. Nastavi začetno prostornino, zapri ventil, nato premikaj bat in zapisuj tlak." });
  const gV = dataGraph({ x: [0, 60], y: [0, 220], xStep: 10, yStep: 40, xLabel: "V [mL]", yLabel: "p [kPa]", title: "Tlak v odvisnosti od prostornine" });
  const gI = dataGraph({ x: [0, 100], y: [0, 220], xStep: 20, yStep: 40, xLabel: "1/V [1/L]", yLabel: "p [kPa]", title: "Tlak v odvisnosti od obratne vrednosti prostornine" });
  const calc = h("div", { class: "lab-top-calc", "aria-live": "polite" });
  const qBox = h("div");
  const meas = []; // { s, ime, V, p, nestalno }
  let graf = "p1V", poskus = 0, asked = false, odcitek = B.read(), doOdcitka = 0, mejaJavljena = false;
  let bat, zrak, puscica, silaTxt, lcdTxt;

  const vSl = slider({ label: "prostornina na skali", min: 5, max: 60, step: 1, value: 60, unit: "mL", onInput: (v) => premakni(v) });
  const ventBtn = button("Zapri ventil", () => ventil(), "primary small");
  const recBtn = button("Zapiši meritev", () => record(), "primary small");
  const clrBtn = button("Izbriši meritve", () => (table.clear(), (meas.length = 0), redraw()));
  const grSeg = seg("graf", [["pV", "p(V)"], ["p1V", "p(1/V)"]], "p1V", (v) => ((graf = v), redraw()));

  layout(el, {
    extra: [
      h("div", { class: "lab-tit-top" }, stageBox(svg, h("div", { class: "lab-meters" }, pL, vL)), controlsBox(
        grp("1. Brizga in ventil", hint("Ko je ventil odprt proti zraku, bat zrak le vleče v brizgo ali ga potiska ven. Nastavi začetno prostornino in zapri ventil: zrak v brizgi, cevki in senzorju je zdaj zaprt."), vSl, buttons(ventBtn)),
        grp("2. Merjenje", hint("Bat premikaj po korakih in po vsakem počakaj nekaj sekund: zrak se ob stiskanju segreje, zato tlak še malo pada. Ko se ustali, ga zapiši."), buttons(recBtn, clrBtn)),
        log,
      )),
      h("h4", { class: "lab-h" }, "Meritve"), table,
      h("h4", { class: "lab-h" }, "Graf"), row("prikaži", grSeg), gV, gI, calc, qBox,
      notes(POENOSTAVITVE_TOPLOTA.boyle, `Boylov zakon: pri stalni temperaturi in stalni množini plina je ${tex(String.raw`pV = \text{konst.}`)} (iz ${tex("pV = nRT")}). Hitra sprememba: ${tex(String.raw`TV^{\kappa - 1} = \text{konst.}`)}, κ = 1,40 za zrak. Toplotna difuzivnost zraka 2,2·10⁻⁵ m²/s (20 °C). Zračni tlak: standardna atmosfera (ISO 2533) za 295 m. 1 kPa · 1 L = 1 J. Ocene: zrak v cevki in senzorju, delež adiabatne spremembe, napaka skale in senzorja, največja sila roke.`),
    ],
    tryText: "Bat izvleci na 40 mL in zapri ventil. Zapiši tlak, nato bat po 5 mL potiskaj do 20 mL; po vsakem koraku počakaj, da se tlak ustali. Nariši p(1/V) in izračunaj pV. Kaj se zgodi s tlakom, ko bat izvlečeš na 60 mL?",
  });
  el.classList.add("lab");
  // Končni rezultat izračuna učenec sam (lab.js → racun); izračun aplikacije se pokaže po pravilnem računu ali »Pokaži rešitev«.
  const Rr = racun({ enota: "J", dec: 2, tol: 0.03, onOdkrij: () => (redraw(), zap.shrani()) });
  calc.after(Rr.el);
  // Napoved pred prvo meritvijo (Preizkusi: od 40 mL do 20 mL).
  const N = napoved({
    id: "boyle-polovica",
    vprasanje: "Zaprti zrak stisneš na pol manjšo prostornino (npr. s 40 mL na 20 mL) in počakaš, da se tlak ustali. Kolikokrat večji bo tlak? Napovej, preden začneš meriti.",
    enota: "-krat",
    primer: "npr. 3",
    dec: 2,
    odprto: () => meas.length === 0,
    izmerjeno: () => {
      const r = razmerjeTlakov(meas);
      return r && { vrednost: r.vrednost, besedilo: `${fmt(r.vrednost, 2)}-krat (${r.V1} mL → ${r.V2} mL: ${fixed(r.p1, 1)} kPa → ${fixed(r.p2, 1)} kPa)` };
    },
  });
  el.querySelector(".demo-controls")?.prepend(N.el);
  qBox.before(N.primerjava);

  function premakni(v) {
    const prej = B.V, V = B.premakni(v);
    if (V !== v) {
      vSl.set(V, true);
      if (!mejaJavljena) log.push(`Bata ne moreš potisniti dlje kot do ${V}${" "}mL: sila nanj bi bila že ~${Math.round(BRIZGA.sila)}${" "}N. Senzor meri le do ${SENZOR_P.max}${" "}kPa.`, "warn");
      mejaJavljena = true;
    } else if (V > prej) mejaJavljena = false;
    doOdcitka = 0;
    drawBat();
  }
  function ventil() {
    if (B.zaprto) {
      B.odpri();
      ventBtn.textContent = "Zapri ventil";
      log.push("Ventil je odprt: v brizgi je spet zračni tlak.", "info");
    } else {
      B.zapri();
      poskus++;
      ventBtn.textContent = "Odpri ventil";
      log.push(`Ventil je zaprt pri ${B.V}${" "}mL (poskus ${poskus}). Zdaj premikaj bat.`, "info");
    }
    doOdcitka = 0;
    draw();
  }
  function record() {
    if (!B.zaprto) return log.push("Ventil je odprt: v brizgi je zračni tlak, ne glede na prostornino. Zapri ventil, da bo zrak zaprt.", "warn");
    const R = odcitek;
    table.add({ s: String(poskus), V: String(B.V), p: R.over ? "OL" : fixed(R.value, 1) });
    if (R.over) return log.push(`Senzor kaže OL: tlak je večji od ${SENZOR_P.max}${" "}kPa. Bata ne potisni tako daleč.`, "bad");
    const nestalno = !B.ustaljeno;
    if (nestalno) log.push("Tlak se še spreminja: zrak se je ob premiku bata segrel (ali ohladil) in se še vrača na sobno temperaturo. Počakaj nekaj sekund in zapiši znova.", "warn");
    meas.push({ s: poskus, ime: `poskus ${poskus}`, V: B.V, p: R.value, nestalno });
    redraw();
  }
  function redraw() {
    gV.hidden = graf !== "pV";
    gI.hidden = graf === "pV";
    const top = lepaOs(Math.max(120, ...meas.map((r) => r.p)));
    const ser = [...skupineP(meas).entries()];
    gV.setAxes({ y: [0, top.top], yStep: top.step });
    const xi = lepaOs(Math.max(30, ...meas.map((r) => 1000 / r.V)));
    gI.setAxes({ x: [0, xi.top], xStep: xi.step, y: [0, top.top], yStep: top.step });
    const out = [], cilji = [], sez = [];
    ser.forEach(([ime, L], i) => {
      const pv = L.map((r) => (r.p * r.V) / 1000), C = pv.reduce((a, b) => a + b, 0) / pv.length; // J
      const dovolj = L.length >= 3 && new Set(L.map((r) => r.V)).size >= 3;
      const k = dovolj ? naklonSkoziIzhodisce(L.map((r) => [1000 / r.V, r.p])) : NaN; // naklon p(1/V): kPa·L = J
      sez.push({ ime, L, C, k, cls: "abc"[i % 3], shape: i % 6 < 3 ? "o" : "^" });
      if (!dovolj) return;
      cilji.push({ key: ime, ime, kaj: `Za vsako meritev (${ime}) izračunaj produkt <i>pV</i> in vzemi povprečje. Vpiši ga v J (1${" "}kPa · 1${" "}L = 1${" "}J).`, vrednost: C });
      const Vs = [...L].sort((a, b) => a.V - b.V), mal = (Vs[0].p * Vs[0].V) / 1000, vel = (Vs[Vs.length - 1].p * Vs[Vs.length - 1].V) / 1000;
      const trend = Vs[Vs.length - 1].V / Vs[0].V >= 1.5 && (vel - mal) / C > 0.015 ? ` <i>pV</i> je pri majhnih prostorninah malo manjši: zrak v nastavku, cevki in senzorju (~1,5${" "}mL) skala ne pokaže, zato je prava prostornina malo večja od odčitane.` : "";
      const nest = L.some((r) => r.nestalno) ? " Meritve, ki si jih zapisal, preden se je tlak ustalil, odstopajo." : "";
      out.push(Rr.odkrito(ime)
        ? `<p><b>${ime}</b>: <i>pV</i> od ${fixed(Math.min(...pv), 2)} do ${fixed(Math.max(...pv), 2)}${" "}J, povprečje <b>${fixed(C, 2)}${" "}J</b>. Naklon premice <i>p</i>(1/<i>V</i>) je ${fixed(k, 2)}${" "}kPa·L = ${fixed(k, 2)}${" "}J.${trend}${nest}</p>`
        : `<p><b>${ime}</b>: izračunaj povprečni produkt <i>pV</i> in ga preveri spodaj. Približno enako vrednost ima naklon premice <i>p</i>(1/<i>V</i>), vendar nanj bolj vplivajo meritve pri majhnih prostorninah; tu vpiši povprečje <i>pV</i>.</p>`);
    });
    gV.draw(sez.map((S) => ({ id: S.ime, pts: S.L.map((r) => [r.V, r.p]), cls: S.cls, shape: S.shape, label: S.ime, line: Number.isFinite(S.k) ? (x) => (x > 0 ? (S.C * 1000) / x : NaN) : null })));
    gI.draw(sez.map((S) => ({ id: S.ime, pts: S.L.map((r) => [1000 / r.V, r.p]), cls: S.cls, shape: S.shape, label: S.ime, line: Number.isFinite(S.k) ? (x) => S.k * x : null })));
    if (!out.length && meas.length) out.push("<p>Za graf in <i>pV</i> zapiši vsaj tri meritve pri različnih prostorninah z zaprtim ventilom.</p>");
    calc.innerHTML = out.join("");
    Rr.nastavi(cilji);
    N.osvezi();
    if (!asked && sez.some((S) => S.L.length >= 5 && Math.max(...S.L.map((r) => r.V)) / Math.min(...S.L.map((r) => r.V)) >= 1.8)) {
      asked = true;
      qBox.append(conclusion({
        text: "Kaj pokažeta grafa <i>p</i>(<i>V</i>) in <i>p</i>(1/<i>V</i>)?",
        options: [
          { t: "Tlak je obratno sorazmeren s prostornino: točke <i>p</i>(1/<i>V</i>) ležijo na premici skozi izhodišče, produkt <i>pV</i> je stalen.", ok: true, why: `Pri stalni temperaturi in stalni množini plina velja Boylov zakon ${tex(String.raw`pV = \text{konst.}`)}: ko prostornino razpoloviš, se tlak podvoji. Graf <i>p</i>(<i>V</i>) je hiperbola, <i>p</i>(1/<i>V</i>) premica. Pri tvojih meritvah je <i>pV</i> stalen na nekaj odstotkov; malo manjši je pri majhnih prostorninah, ker zraka v cevki do senzorja skala ne pokaže.` },
          { t: "Tlak je sorazmeren s prostornino: večja prostornina, večji tlak.", ok: false, why: "Ko si bat izvlekel (večja prostornina), je tlak padel. Tlak in prostornina se spreminjata nasprotno." },
          { t: "Tlak narašča enakomerno: za vsak mililiter manj se poveča za enako vrednost.", ok: false, why: "To bi bila premica <i>p</i>(<i>V</i>). Tvoje točke na <i>p</i>(<i>V</i>) niso na premici: pri majhnih prostorninah tlak narašča vse hitreje. Premica je šele <i>p</i>(1/<i>V</i>)." },
          { t: "Produkt <i>pV</i> raste, ko zrak stiskaš, ker se pri tem segreje.", ok: false, why: "Ob hitrem stiskanju se zrak res za kratek čas segreje in tlak je malo višji, a v nekaj sekundah se vrne na sobno temperaturo. Če počakaš, da se tlak ustali, je <i>pV</i> stalen." },
        ],
      }));
    }
  }
  const zaslon = () => `${decZapis(odcitek.text)}${odcitek.over ? "" : " kPa"}`;
  function skupineP(list) {
    const m = new Map();
    for (const r of list) (m.get(r.ime) || m.set(r.ime, []).get(r.ime)).push(r);
    return m;
  }

  // ura: zrak se vrača na sobno temperaturo; senzor se osveži dvakrat na sekundo (zadnja števka niha)
  ticker(el, (dt) => {
    B.step(dt);
    doOdcitka -= dt;
    if (doOdcitka > 0) return;
    doOdcitka = 0.5;
    odcitek = B.read();
    const spr = !odcitek.over && !B.ustaljeno; // isto merilo kot opozorilo ob »Zapiši meritev«
    pL.set(odcitek.text, odcitek.over ? "" : "kPa", odcitek.over ? "nad 210 kPa" : spr ? "se spreminja" : B.zaprto ? "ventil zaprt" : "ventil odprt");
    pisi(lcdTxt, zaslon());
    sila();
  }, 100);

  // Sila roke na ploščico bata: puščica z začetkom na ploščici, v levo (potiskaš) ali desno (vlečeš).
  function sila() {
    const F = B.sila, L = Math.abs(F) < 1.5 ? 0 : Math.min(50, 6 + Math.abs(F) * 0.3), xt = xb0 + B.V * S + 158, y = yc + rb + 8;
    puscica?.setAttribute("d", !L ? "" : F > 0 ? `M${xt},${y} H${xt - L} m6,-4 l-6,4 l6,4` : `M${xt},${y} H${xt + L} m-6,-4 l6,4 l-6,4`);
    if (silaTxt) pisi(silaTxt, L ? `${F > 0 ? "potiskaš" : "vlečeš"} bat s ~${Math.round(Math.abs(F))} N` : "");
  }
  function drawBat() {
    const xs = xb0 + B.V * S;
    bat?.setAttribute("transform", `translate(${(xs - xb0 - 60 * S).toFixed(1)},0)`);
    zrak?.setAttribute("width", Math.max(0, xs - xb0 + 6).toFixed(1));
    vL.set(String(B.V), "mL", B.zaprto ? "zrak zaprt" : "ventil odprt");
    sila();
  }
  function draw() {
    svg.replaceChildren();
    const x60 = xb0 + 60 * S;
    s("line", { x1: 0, y1: H - 8, x2: W, y2: H - 8, class: "lab-tit-bench" }, svg);
    // nastavek brizge in cevka do ventila
    s("rect", { x: 36, y: yc - 4, width: xb0 - 36 - 6, height: 8, rx: 2, class: "lab-boy-valj" }, svg);
    s("path", { d: `M38,${yc} H24 V138`, class: "lab-boy-cevka" }, svg);
    // valj brizge s skalo (1 mL, številke na 10 mL)
    zrak = s("rect", { x: xb0 - 6, y: yc - rb + 1.5, width: 0, height: 2 * rb - 3, class: "lab-boy-zrak" }, svg);
    s("rect", { x: xb0 - 6, y: yc - rb, width: x60 - xb0 + 16, height: 2 * rb, rx: 4, class: "lab-boy-valj" }, svg);
    s("rect", { x: x60 + 10, y: yc - rb - 12, width: 6, height: 2 * rb + 24, rx: 2, class: "lab-boy-krilca" }, svg);
    for (let v = 0; v <= 60; v++) {
      const x = xb0 + v * S, d = v % 10 === 0 ? 9 : v % 5 === 0 ? 6 : 3.5;
      s("line", { x1: x, y1: yc - rb, x2: x, y2: yc - rb + d, class: "lab-boy-crtica" }, svg);
      if (v % 10 === 0) label(svg, x, yc - rb - 8, String(v), "tick small");
    }
    label(svg, x60 + 26, yc - rb - 8, "mL", "tick small", "start");
    // bat: gumijasti čep, drog in ploščica za palec (gibljivo: le transform)
    bat = s("g", {}, svg);
    s("rect", { x: x60 - 2, y: yc - rb + 1.5, width: 8, height: 2 * rb - 3, rx: 2, class: "lab-boy-cep" }, bat);
    s("rect", { x: x60 + 6, y: yc - 3, width: 150, height: 6, class: "lab-boy-drog" }, bat);
    s("rect", { x: x60 + 156, y: yc - rb - 2, width: 5, height: 2 * rb + 4, rx: 1.5, class: "lab-boy-drog" }, bat);
    puscica = s("path", { class: "lab-boy-sila" }, svg);
    silaTxt = s("text", { x: W - 8, y: yc + rb + 30, class: "lab-boy-silatxt", "text-anchor": "end" }, svg, "");
    // tripotni ventil: pot proti zraku je odprta ali zaprta
    s("circle", { cx: 24, cy: 146, r: 9, class: "lab-boy-ventil" }, svg);
    s("path", { d: `M24,137 V155${B.zaprto ? "" : " M24,146 H6"}`, class: "lab-boy-pot" }, svg);
    s("path", { d: "M15,146 H4", class: "lab-boy-cevka" }, svg);
    s("rect", { x: 30, y: 142, width: 22, height: 8, rx: 3, transform: B.zaprto ? "" : "rotate(60 24 146)", class: "lab-boy-rocka" }, svg); // ročka ventila
    label(svg, 58, 146, B.zaprto ? "ventil zaprt" : "ventil odprt proti zraku", "tick small", "start");
    // senzor tlaka z zaslonom
    s("path", { d: "M24,155 V178", class: "lab-boy-cevka" }, svg);
    s("rect", { x: 8, y: 178, width: 176, height: 52, rx: 5, class: "lab-boy-ohisje" }, svg);
    label(svg, 16, 188, "SENZOR TLAKA 0–210 kPa", "lab-boy-panel", "start");
    s("rect", { x: 16, y: 195, width: 160, height: 28, rx: 3, class: "lab-gib-lcdbg" }, svg);
    lcdTxt = s("text", { x: 168, y: 215, class: "lab-gib-lcdtxt lab-boy-lcd", "text-anchor": "end" }, svg, "");
    label(svg, W - 8, H - 18, `soba ~${Math.round(B.Tsoba - 273.15)} °C, zračni tlak ~98 kPa`, "tick small", "end");
    merilo(svg, W - 60, H - 52, 29, "2 cm"); // nad napisom o sobi (ne čez njega)
    lcdTxt.textContent = zaslon();
    drawBat();
    svg.setAttribute("aria-label", `Brizga 60 mL, bat na ${B.V} mL, s cevko in ventilom na senzorju tlaka. Ventil je ${B.zaprto ? "zaprt" : "odprt proti zraku"}.`);
  }
  draw();
  redraw();
  zap.vezi(table, {
    get: () => ({ racun: Rr.stanje(), meas, poskus, napoved: N.stanje() }),
    set: (d) => {
      Rr.obnovi(d?.racun);
      meas.push(...(Array.isArray(d?.meas) ? d.meas : []).filter((m) => m && typeof m === "object" && Number.isFinite(m.V) && Number.isFinite(m.p) && typeof m.ime === "string"));
      poskus = Number.isInteger(d?.poskus) ? d.poskus : poskus;
      N.obnovi(d?.napoved); // zadnja, ko so meritve že obnovljene
      redraw();
    },
  });
}
