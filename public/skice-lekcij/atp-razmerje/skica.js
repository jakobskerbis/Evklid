// Interaktivna skica lekcije o bioenergetiki: kalcijeva črpalka sarkoplazemskega retikuluma. Učenec spreminja
// koncentracije ATP, ADP in Pi; ΔG = ΔG°′ + RT ln Q pove, ali energija še zadošča za prenos dveh ionov Ca²⁺.
import { kotNaZaslonu } from "../../sim/kot-na-zaslonu.js";

const RT = 0.008314 * 310; // kJ/mol
const G0 = -30.5;
const POTREBA = 2 * RT * Math.log(1e4); // 2 Ca²⁺ iz 0,1 µmol/L v 1 mmol/L
const LOG_K = -G0 / (RT * Math.LN10);
const C = [0.01, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2, 5, 10, 20, 50, 100, 200, 500, 1000]; // mmol/L
const MIR = [9, 1, 8];
const STD = [15, 15, 15];
const IMENA = ["ATP", "ADP", "fosfat"];

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const n = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;
const nad = (e) => String(e).replace(/./g, (z) => (z === "-" ? "⁻" : "⁰¹²³⁴⁵⁶⁷⁸⁹"[z]));
const konc = (v) => (v >= 1000 ? "1 mol/L" : `${st(v, v < 0.1 ? 2 : v < 1 ? 1 : 0)} mmol/L`);
const potenca = (q) => {
  let e = Math.floor(Math.log10(q) + 1e-9);
  const m = Math.round((q / 10 ** e) * 10) / 10;
  if (e >= 0 && e < 3) return st(q);
  return m === 1 ? `10${nad(e)}` : `${st(m, m % 1 ? 1 : 0)} · 10${nad(e)}`;
};
const kolicnik = ([atp, adp, pi]) => (((C[adp] * C[pi]) / C[atp]) * 1e-3);
const prosta = (q) => G0 + RT * Math.log(q);

export const SKICE = {};

SKICE.crpalka = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = [0, 1, 2].map((i) => el.querySelector(`[data-v="${i}"]`));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let W = 0;

  const prizor = (dela) => {
    const x = W / 2;
    let a = `<rect class="zb" x="0" y="96" width="${W}" height="62"/>`;
    // Ioni: v citosolu dva, v zbiralniku gosto (razmerje 1 : 10 000 je zapisano, ne narisano).
    for (const [u, v] of [[0.28, 58], [0.8, 50]]) a += `<circle class="ion" cx="${n(u * W)}" cy="${v}" r="4"/>`;
    for (let i = 0; i < 26; i++) {
      const u = (i * 0.381966) % 1;
      const px = 8 + u * (W - 16);
      const py = 106 + ((i * 17) % 28);
      if (Math.abs(px - x) > 40) a += `<circle class="ion" cx="${n(px)}" cy="${py}" r="4"/>`;
    }
    a += `<rect class="mem" x="-2" y="74" width="${W + 4}" height="22"/>`;
    a += `<path class="crp" d="M${n(x - 30)} 62Q${n(x - 30)} 54 ${n(x - 20)} 54H${n(x + 20)}Q${n(x + 30)} 54 ${n(x + 30)} 62L${n(x + 22)} 106Q${n(x + 20)} 112 ${n(x + 12)} 112H${n(x - 12)}Q${n(x - 20)} 112 ${n(x - 22)} 106Z"/>`;
    a += dela
      ? `<path class="tok" d="M${n(x)} 64V126M${n(x - 9)} 117L${n(x)} 127L${n(x + 9)} 117"/>`
      : `<path class="kriz" d="M${n(x - 11)} 72L${n(x + 11)} 94M${n(x + 11)} 72L${n(x - 11)} 94"/>`;
    a += T(x, 20, "ATP → ADP + P<tspan dy=\"3\" font-size=\"10\">i</tspan>", "sr k t-top");
    a += T(x, 42, dela ? "črpalka dela" : "črpalka stoji", `sr k ${dela ? "t-ok" : "t-ne"}`);
    a += T(8, 20, "citosol", "k") + T(8, 37, "0,1 µmol/L", "mu");
    a += T(W - 8, 20, "Ca²⁺", "de k t-pot") + T(8, 152, "zbiralnik", "k ob") + T(W - 8, 152, "Ca²⁺ 1 mmol/L", "de ob");
    return a;
  };

  const lestvica = (q, g, dela) => {
    const X = (l) => 12 + ((l + 10.3) / 15.9) * (W - 24);
    const xk = X(LOG_K);
    const xq = X(Math.log10(q));
    const xm = X(LOG_K - POTREBA / (RT * Math.LN10));
    const x0 = X(Math.log10(kolicnik(MIR)));
    const os = 296;
    let a = `<path class="os" d="M4 ${os}H${W - 4}"/>`;
    for (const l of [-8, -4, 0, 4]) a += `<path class="mr" d="M${n(X(l))} 206V${os}"/><path class="os" d="M${n(X(l))} ${os}v5"/>` + T(X(l), os + 19, l ? `10${nad(l)}` : "1", "sr mu");
    a += `<path class="meja" d="M${n(xm)} 246V${os + 28}"/>`;
    a += T(xk - 6, 200, `ATP da ${st(-g, 1)} kJ/mol`, "de k t-top ob") + `<rect class="da" x="${n(xq)}" y="207" width="${n(Math.max(xk - xq, 1))}" height="18"/>`;
    a += T(xk - 6, 242, `črpalka potrebuje ${st(POTREBA, 1)}`, "de k t-pot ob") + `<rect class="rabi" x="${n(xm)}" y="249" width="${n(xk - xm)}" height="18"/>`;
    a += `<path class="rav" d="M${n(xk)} 188V${os}"/>` + T(W - 4, 181, "ravnotežje, <tspan class=\"i\">K</tspan>′", "de k");
    a += `<path class="prej" d="M${n(x0)} ${os - 13}V${os}"/>`;
    a += `<path class="kaz" d="M${n(xq)} ${os}l-8 -14h16z"/>` + T(xq + (xq < 40 ? 12 : -12), os - 5, "Q", `k i t-top ob ${xq < 40 ? "" : "de"}`);
    a += T(xm - 7, os + 39, "◂ črpalka dela", `de ${dela ? "k t-ok" : "mu"}`) + T(xm + 7, os + 39, "črpalka stoji ▸", dela ? "mu" : "k t-ne");
    a += T(W / 2, os + 60, "razmerje Q (med črtama je 10 000-krat)", "sr mu");
    return a;
  };

  const povej = (v, g, dela) => {
    const rez = -g - POTREBA;
    const f = v.map((k, i) => C[k] / C[MIR[i]]);
    const krat = (x) => `${st(x >= 1 ? x : 1 / x, (x >= 1 ? x : 1 / x) % 1 > 0.01 ? 1 : 0)}-krat`;
    const premik = f.map((x) => Math.abs(x - 1) > 0.01);
    if (!premik.some(Boolean)) return `Mišica v mirovanju: ATP da ${st(-g, 1)} kJ/mol, rezerve je ${st(rez, 1)} kJ/mol.`;
    if (dela && premik[0] && f[0] < 1) return `ATP je ${krat(f[0])} manj kot v mirovanju, črpalka pa še dela: Q je dovolj daleč od ravnotežja.`;
    if (!dela && f[0] >= 0.99) return `Črpalka stoji, čeprav je ATP ${premik[0] ? `${krat(f[0])} več kot` : "toliko kot"} v mirovanju. Q je preblizu ravnotežja.`;
    if (!dela) return "Črpalka stoji: Q je preblizu ravnotežja, ATP da premalo.";
    const kaj = IMENA.filter((_, i) => premik[i]);
    return `Črpalka dela, rezerve je ${st(rez, 1)} kJ/mol. ${kaj.length === 1 ? `Spremenil si samo ${kaj[0]}.` : ""}`.trim();
  };

  const slika = () => {
    if (!W) return;
    const v = drs.map((d) => +d.value);
    const q = kolicnik(v);
    const g = prosta(q);
    const dela = -g >= POTREBA;
    svg.innerHTML = prizor(dela) + lestvica(q, g, dela);
    v.forEach((k, i) => {
      el.querySelector(`[data-o="${i}"]`).textContent = konc(C[k]);
      drs[i].setAttribute("aria-valuetext", konc(C[k]).replace("mmol/L", kotNaZaslonu("milimola na liter")).replace("mol/L", kotNaZaslonu("mol na liter")));
    });
    m("q", potenca(q));
    m("g", st(g, 1));
    m("r", dela ? st(-g - POTREBA, 1) : `ni, manjka ${st(POTREBA + g, 1)}`);
    svg.setAttribute("aria-label", `Q je ${potenca(q)}, ravnotežje pri 1,4 · 10⁵. ATP da ${st(-g, 1)} kJ/mol, črpalka potrebuje ${st(POTREBA, 1)} kJ/mol. Črpalka ${dela ? "dela" : "stoji"}.`);
    el.querySelector(".stanje").textContent = povej(v, g, dela);
    for (const [k, c] of [["mir", MIR], ["std", STD]]) el.querySelector(`[data-g="${k}"]`).setAttribute("aria-pressed", c.every((x, i) => x === v[i]));
  };

  drs.forEach((d) => d.addEventListener("input", slika));
  for (const [k, c] of [["mir", MIR], ["std", STD]])
    el.querySelector(`[data-g="${k}"]`).addEventListener("click", () => {
      drs.forEach((d, i) => (d.value = c[i]));
      slika();
    });
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} 366`);
    slika();
  }).observe(svg.parentNode);
};
