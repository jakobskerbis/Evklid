// Interaktivna skica lekcije o faznih ravnotežjih: črte μ(T) ledu, vode in pare nad faznim diagramom z isto osjo T.
// Meje spodaj so ničle razlik μ zgoraj, zato presečišča in krivulje vedno ležijo na isti navpičnici.
const { abs, log, log10, max, min, round } = Math;
const R = 8.314e-3; // kJ/(mol K)
const T3 = 273.16;
const P3 = 0.6117; // kPa
const L3 = log10(P3);
const SL = 0.0633; // molska entropija vode v trojni točki, kJ/(mol K)
const HF = 6.01; // kJ/mol
const HS = 51.1; // kJ/mol
// Izparilna entalpija 44,86 − 0,0347·(T − T3) kJ/mol: krivulja gre skozi 100 °C pri 101,325 kPa in 121 °C pri 205 kPa.
const HV = 44.8643;
const CV = -0.0347423;

const muV = (T) => -SL * (T - T3);
const muL = (T) => muV(T) - HF * (1 - T / T3);
// ln parnega tlaka (glede na P3): pod trojno točko nad ledom, nad njo nad vodo.
const lnPara = (T) => (T < T3 ? (HS / R) * (1 / T3 - 1 / T) : ((HV - CV * T3) / R) * (1 / T3 - 1 / T) + (CV / R) * log(T / T3));
const muP = (T, lp) => (T < T3 ? muL(T) : muV(T)) + R * T * ((lp - L3) * Math.LN10 - lnPara(T));
const lpPara = (T) => L3 + lnPara(T) / Math.LN10;
const prehod = (lp) => {
  let [a, b] = [150, 600];
  for (let i = 0; i < 50; i++) lpPara((a + b) / 2) < lp ? (a = (a + b) / 2) : (b = (a + b) / 2);
  return (a + b) / 2;
};

const [T0, T1, M0, M1] = [-60, 140, -11, 5];
const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const C = (x1, y1, x2, y2, k) => `<path class="${k}" d="M${r2(x1)} ${r2(y1)}L${r2(x2)} ${r2(y2)}"/>`;
const tlak = (lp) => {
  const p = 10 ** lp;
  return `${st(p, p >= 99.5 ? 0 : p >= 9.95 ? 1 : p >= 0.0995 ? 2 : p >= 0.00995 ? 3 : 4)} kPa`;
};
// Trojna točka ni na lestvici koraka: najbližji legi pomenita natanko njen tlak.
const naLestvico = (l) => {
  l = max(-3, min(3, round(l * 50) / 50));
  return abs(l - L3) < 0.0199 ? L3 : l;
};
/**
 * Tlak po premiku drsnika. S tipko gre iz trojne točke v desno na prvo višjo lego, sicer bi se vedno znova pripel nanjo.
 * Med vlečenjem velja lega prsta: s preskakovanjem bi tlak na istem mestu nihal med 0,61 in 0,66 kPa.
 */
export const poDrsniku = (l, prej, vlece = false) => (!vlece && prej === L3 && l > L3 && naLestvico(l) === L3 ? naLestvico(l + 0.02) : naLestvico(l));
/**
 * Ravnotežje pri log₁₀ p in celi temperaturi t (°C). Meja le redko pade na celo stopinjo, zato najbližja lega pomeni
 * natanko temperaturo prehoda; `tt` je temperatura, ki res velja in jo skica nariše in izpiše.
 */
export const ravnotezje = (lp, t) => {
  const tb = prehod(lp) - 273.15; // vrelišče ali temperatura sublimacije
  const troj = abs(lp - L3) < 1e-9;
  const tekoca = !troj && lp > L3;
  const naB = round(tb) === t;
  const naT = tekoca && t === 0;
  const faze = troj && t === 0 ? ["led", "voda", "para"] : [...(naT ? ["led", "voda"] : []), ...(naB ? (naT ? ["para"] : [tekoca ? "voda" : "led", "para"]) : [])];
  if (!faze.length) faze.push(tekoca ? (t < 0 ? "led" : t < tb ? "voda" : "para") : t < tb ? "led" : "para");
  return { tb, troj, tekoca, naB, tt: naB ? tb : t, faze };
};
const IME = { led: "led", voda: "voda", para: "para" };

export const SKICE = {};

SKICE.voda = (root) => {
  const el = root.querySelector(".skica");
  const [mu, pt] = el.querySelectorAll(".oder svg");
  const risba = pt.querySelector('[data-r="risba"]');
  const roc = pt.querySelector('[data-r="t"]');
  const vnos = Object.fromEntries([...el.querySelectorAll("input")].map((x) => [x.dataset.d, x]));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let lp = log10(101.325);
  let t = 25; // °C
  let mere = null;

  const slika = () => {
    const W = mu.clientWidth;
    if (!W) return;
    const L = 46;
    const D = W - 14;
    const X = (c) => L + ((c - T0) / (T1 - T0)) * (D - L);
    const { tb, troj, tekoca, naB, tt, faze } = ravnotezje(lp, t);
    const osT = (y, crta) => {
      let s = "";
      for (const c of [-40, 0, 40, 100]) s += C(X(c), crta, X(c), y, "mreza");
      return s;
    };

    // Oznake osi pridejo nazadnje, da jih navpičnice ne prečrtajo. Na telefonu ob 100 ostane prostor le za enoto.
    const oznT = (y) => [-40, 0, 40, 100].map((c) => T(X(c), y + 17, st(c), "sr mu ob")).join("") + T(D, y + 17, W < 430 ? "°C" : "T [°C]", "de mu ob");

    // Zgoraj: μ(T)
    const H1 = 250;
    const Y1 = (v) => 10 + ((M1 - v) / (M1 - M0)) * (H1 - 38);
    const vrste = { led: (c) => muL(c + 273.15), voda: (c) => muV(c + 273.15), para: (c) => muP(c + 273.15, lp) };
    // Izsek črte, ki je znotraj slike; robove poišče linearno.
    const crta = (f, a, b, k) => {
      let pot = "";
      let prej = null;
      const N = 100;
      for (let i = 0; i <= N; i++) {
        const c = a + ((b - a) * i) / N;
        const v = f(c);
        const notri = v <= M1 && v >= M0;
        if (prej && notri !== prej.notri) {
          const rob = (notri ? prej.v : v) > M1 ? M1 : M0;
          const cr = prej.c + ((rob - prej.v) / (v - prej.v)) * (c - prej.c);
          pot += `${pot && prej.notri ? "L" : "M"}${r2(X(cr))} ${r2(Y1(rob))}`;
        }
        if (notri) pot += `${pot ? "L" : "M"}${r2(X(c))} ${r2(Y1(v))}`;
        prej = { c, v, notri };
      }
      return pot ? `<path class="${k}" d="${pot}"/>` : "";
    };
    const rez = (c) => max(T0, min(T1, c));
    const odseki = tekoca ? [["led", T0, 0.01], ["voda", 0.01, rez(tb)], ["para", rez(tb), T1]] : [["led", T0, rez(tb)], ["para", rez(tb), T1]];
    let a = osT(Y1(M0), Y1(M1));
    for (const v of [4, 0, -4, -8]) a += C(L, Y1(v), D, Y1(v), "mreza") + T(L - 6, Y1(v) + 4, st(v), "de mu");
    a += `<path class="os" d="M${L} ${r2(Y1(M1))}V${r2(Y1(M0))}H${r2(D)}"/>`;
    const krizi = [];
    if (tekoca) krizi.push([0.01, muV(T3)]);
    if (tb > T0 && tb < T1) krizi.push([tb, vrste.para(tb)]);
    for (const [c, v] of krizi) if (v > M0) a += C(X(c), Y1(v), X(c), H1, "zveza");
    a += C(X(tt), Y1(M1), X(tt), H1, "tt");
    for (const k of ["led", "voda", "para"]) a += crta(vrste[k], T0, T1, k);
    for (const [k, od, ido] of odseki) if (ido - od > 0.05) a += crta(vrste[k], od, ido, `${k} naj`);
    for (const [c, v] of krizi) if (v > M0) a += `<circle class="kri" cx="${r2(X(c))}" cy="${r2(Y1(v))}" r="5"/>`;
    // Presečišča navpičnice z vsemi tremi črtami; najnižje je polno.
    const v3 = ["led", "voda", "para"].map((k) => [k, vrste[k](tt)]);
    const najn = min(...v3.map((q) => q[1]));
    for (const [, v] of v3) if (v <= M1 && v >= M0) a += `<circle class="${v - najn < 1e-6 ? "mt" : "kri"}" cx="${r2(X(tt))}" cy="${r2(Y1(v))}" r="${v - najn < 1e-6 ? 5 : 3.5}"/>`;
    // Imeni ledu in vode stojita levo; pri nizkem tlaku je tam črta pare, zato sta desno.
    const levo = tekoca || troj;
    a += levo ? T(X(-57), Y1(vrste.led(-57)) + 21, "led", "k ob t-led") : T(D - 2, Y1(vrste.led(132)) - 10, "led", "de k ob t-led");
    a += levo ? T(X(-46), Y1(vrste.voda(-46)) - 7, "voda", "k ob t-voda") : T(D - 2, Y1(vrste.voda(132)) - 12, "voda", "de k ob t-voda");
    let cp = null;
    for (let c = T0; c <= T1 && cp === null; c += 1) if (vrste.para(c) < M1 - 1.2) cp = c;
    if (cp === null || cp > 128) a += T(D - 2, Y1(M1) + 14, "para (nad sliko)", "de k ob t-para");
    else if (cp > T0) a += T(X(cp) + 10, Y1(vrste.para(cp)) + 2, "para", "k ob t-para");
    else {
      let c = T0;
      while (vrste.para(c) > M0 + 2) c++;
      a += T(X(c) + 9, Y1(vrste.para(c)), "para", "k ob t-para");
    }
    mu.setAttribute("viewBox", `0 0 ${W} ${H1}`);
    mu.setAttribute("height", H1);
    mu.innerHTML = a + oznT(Y1(M0));

    // Spodaj: p–T
    const H2 = 270;
    const Y2 = (l) => 12 + ((3 - l) / 6) * (H2 - 40);
    mere = { L, D, Y0: Y2(3), Yd: Y2(-3) };
    const kriv = (od, ido) => {
      const out = [];
      for (let i = 0; i <= 60; i++) {
        const c = od + ((ido - od) * i) / 60;
        out.push([X(c), Y2(max(-3, lpPara(c + 273.15)))]);
      }
      return out;
    };
    const sub = kriv(prehod(-3) - 273.15 > T0 ? prehod(-3) - 273.15 : T0, 0.01);
    const izp = kriv(0.01, T1);
    const niz = (p) => p.map((q) => `${r2(q[0])} ${r2(q[1])}`).join("L");
    const xt = X(0.01);
    let b = "";
    b += `<path class="o-led" d="M${L} ${r2(Y2(3))}H${r2(xt)}L${niz([...sub].reverse())}L${L} ${r2(sub[0][1])}Z"/>`;
    b += `<path class="o-voda" d="M${r2(xt)} ${r2(Y2(3))}L${niz(izp)}V${r2(Y2(3))}Z"/>`;
    b += `<path class="o-para" d="M${L} ${r2(Y2(-3))}L${L} ${r2(sub[0][1])}L${niz([...sub, ...izp])}V${r2(Y2(-3))}Z"/>`;
    b += osT(Y2(-3), Y2(3));
    for (const l of [-2, -1, 0, 1, 2, 3]) b += C(L, Y2(l), D, Y2(l), "mreza") + T(L - 6, Y2(l) + 4, st(10 ** l, max(0, -l)), "de mu");
    b += `<path class="os" d="M${L} ${r2(Y2(3))}V${r2(Y2(-3))}H${r2(D)}"/>`;
    b += `<path class="meja" d="M${niz(sub)}L${niz(izp)}M${r2(xt)} ${r2(Y2(L3))}V${r2(Y2(3))}"/>`;
    b += T(X(-32), Y2(1.4), "LED", "sr k t-led ob") + T(X(48), Y2(2.45), "VODA", "sr k t-voda ob") + T(X(85), Y2(-1.6), "PARA", "sr k t-para ob");
    for (const [c] of krizi) b += C(X(c), 0, X(c), Y2(lp), "zveza");
    b += C(X(tt), 0, X(tt), Y2(-3), "tt") + C(L, Y2(lp), D, Y2(lp), "izo");
    for (const [c] of krizi) b += `<circle class="kri" cx="${r2(X(c))}" cy="${r2(Y2(lp))}" r="5"/>`;
    if (!troj) b += `<circle class="kri" cx="${r2(xt)}" cy="${r2(Y2(L3))}" r="3"/>`;
    b += T(xt + 10, Y2(L3) + 19, "trojna točka", "ob");
    pt.setAttribute("viewBox", `0 0 ${W} ${H2}`);
    pt.setAttribute("height", H2);
    risba.innerHTML = b + oznT(Y2(-3));
    roc.setAttribute("transform", `translate(${r2(X(tt))} ${r2(Y2(lp))})`);

    // Na meji je izpisana temperatura prehoda na desetinko, da se obe številki ujemata.
    const tbs = `${naB ? tb.toLocaleString("sl-SI", { maximumFractionDigits: 1 }).replace("-", "−") : st(round(tb) + 0)}\u00a0°C`;
    const ts = troj && t === 0 ? "0,01\u00a0°C" : naB ? tbs : `${st(t)}\u00a0°C`;
    const ps = tlak(lp);
    const prehodi = troj ? "vse pri 0,01\u00a0°C" : tekoca ? `tali 0\u00a0°C, vre ${tbs}` : `sublimira ${tbs}`;
    m("p", ps);
    m("t", ts);
    m("f", faze.map((f) => IME[f]).join(" + "));
    m("F", `${3 - faze.length}`);
    m("pr", prehodi);
    vnos.p.value = lp;
    vnos.t.value = t;
    vnos.p.setAttribute("aria-valuetext", ps);
    vnos.t.setAttribute("aria-valuetext", ts);
    roc.setAttribute("aria-valuenow", r2(lp));
    roc.setAttribute("aria-valuetext", `${ps}, ${ts}: ${faze.map((f) => IME[f]).join(", ")}`);
    mu.setAttribute("aria-label", `Črte kemijskega potenciala ledu, vode in pare pri ${ps}. ${tekoca ? `Najnižja je do 0\u00a0°C črta ledu, do ${tbs} črta vode, nato črta pare.` : `Najnižja je do ${troj ? "0,01\u00a0°C" : tbs} črta ledu, nato črta pare.`}`);
    el.querySelectorAll("button[data-g]").forEach((g) => g.setAttribute("aria-pressed", String(abs(log10(+g.dataset.g) - lp) < 1e-9)));
    el.querySelector(".stanje").textContent = troj
      ? "Trojna točka: vse tri črte se sekajo v eni točki. Pri 0,61\u00a0kPa in 0,01\u00a0°C so led, voda in para hkrati v ravnotežju."
      : tekoca
        ? `Črta vode je najnižja med 0\u00a0°C in ${tbs}${tb > T1 ? " (desno od slike)" : ""}: v tem območju je tekočina.`
        : `Črta vode ni nikjer najnižja, zato tekočine ni. Led pri ${tbs}${tb < T0 ? " (levo od slike)" : ""} preide naravnost v paro.`;
  };

  const nastaviP = (l) => (lp = naLestvico(l));
  const nastaviT = (c) => (t = max(T0, min(T1, round(c))) + 0);
  let vlece = false; // drsnik tlaka vleče prst ali miška
  vnos.p.addEventListener("pointerdown", () => (vlece = true));
  for (const k of ["pointerup", "pointercancel", "keydown", "change"]) vnos.p.addEventListener(k, () => (vlece = false));
  vnos.p.addEventListener("input", () => {
    lp = poDrsniku(+vnos.p.value, lp, vlece);
    slika();
  });
  vnos.t.addEventListener("input", () => {
    nastaviT(+vnos.t.value);
    slika();
  });
  el.querySelectorAll("button[data-g]").forEach((g) =>
    g.addEventListener("click", () => {
      lp = log10(+g.dataset.g);
      nastaviT(prehod(lp) - 273.15);
      slika();
    }),
  );

  let zamik = null;
  const kje = (e) => {
    const o = pt.getBoundingClientRect();
    return { x: e.clientX - o.left, y: e.clientY - o.top };
  };
  // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
  roc.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  roc.addEventListener("pointerdown", (e) => {
    const p = kje(e);
    const s = roc.transform.baseVal.consolidate().matrix;
    zamik = { x: s.e - p.x, y: s.f - p.y };
    roc.setPointerCapture(e.pointerId);
  });
  roc.addEventListener("pointermove", (e) => {
    if (!zamik) return;
    const p = kje(e);
    nastaviT(T0 + ((p.x + zamik.x - mere.L) / (mere.D - mere.L)) * (T1 - T0));
    nastaviP(3 - ((p.y + zamik.y - mere.Y0) / (mere.Yd - mere.Y0)) * 6);
    slika();
  });
  for (const k of ["pointerup", "pointercancel"]) roc.addEventListener(k, () => (zamik = null));
  // S trojne točke in z gumbov (lege med koraki) puščica vedno pride na naslednjo drugačno lego.
  const korakP = (s, n) => {
    const prej = lp;
    let l = (s > 0 ? Math.floor(lp * 50 + 1e-6) : Math.ceil(lp * 50 - 1e-6)) / 50;
    do {
      l += (s * n) / 50;
      nastaviP(l);
    } while (lp === prej && abs(l) < 3);
  };
  roc.addEventListener("keydown", (e) => {
    const [s, n] = { ArrowUp: [1, 1], ArrowDown: [-1, 1], PageUp: [1, 10], PageDown: [-1, 10] }[e.key] || [];
    if (s) korakP(s, n);
    else if (e.key === "ArrowLeft" || e.key === "ArrowRight") nastaviT(t + (e.key === "ArrowRight" ? 1 : -1));
    else if (e.key === "Home") nastaviP(-3);
    else if (e.key === "End") nastaviP(3);
    else return;
    e.preventDefault();
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const s = mu.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
