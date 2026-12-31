// Interaktivna skica lekcije o toplotnih prenosnikih: laboratorijska dvojna cev iz lekcije v sotoku ali protitoku.
// Vstopni temperaturi, pretoka in U so stalni, učenec spreminja površino; izstopa sledita iz bilance in prenosa.
const CT = 0.05 * 4180; // W/K
const CH = 0.1 * 4180;
const U = 1100;
const TT1 = 60;
const TH1 = 15;
const TM = (CT * TT1 + CH * TH1) / (CT + CH); // mešanica, 30 °C
const A_MAX = 0.6;

const st = (v, d = 1) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const n = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

export function racun(A, proti) {
  const k = 1 / CT + (proti ? -1 : 1) / CH; // padec razlike na enoto prenesenega toka
  const E = Math.exp(-k * U * A);
  const D = TT1 - TH1;
  const F = proti ? (D * (1 - E)) / (1 / CT - E / CH) : (D * (1 - E)) / k;
  const tt2 = TT1 - F / CT;
  const th2 = TH1 + F / CH;
  const levo = proti ? th2 : TH1; // hladna ob vstopu tople
  const d1 = TT1 - levo;
  const d2 = tt2 - (proti ? TH1 : th2);
  const tok = (a) => (d1 * (1 - Math.exp(-k * U * a))) / k; // preneseno od levega konca do a
  return { F, tt2, th2, d1, d2, ln: (d1 - d2) / Math.log(d1 / d2), topla: (a) => TT1 - tok(a) / CT, hladna: (a) => levo + ((proti ? -1 : 1) * tok(a)) / CH };
}

/** Stavek o izstopnih temperaturah; ko je razlika premajhna za eno decimalko, ju izpiše na dve. */
export const primerjava = (s, proti) => {
  const nacin = proti ? "Protitok" : "Sotok";
  if (Math.abs(s.th2 - s.tt2) < 0.1) return `${nacin}: izstopni temperaturi sta skoraj enaki, hladna voda ima ${st(s.th2, 2)} °C, topla ${st(s.tt2, 2)} °C.`;
  const r = +s.th2.toFixed(1) - +s.tt2.toFixed(1); // ujema se z izpisanima temperaturama
  return r > 0
    ? `${nacin}: hladna voda izstopi za ${st(r)} K toplejša od izstopajoče tople.`
    : `${nacin}: hladna voda izstopi za ${st(-r)} K hladnejša od izstopajoče tople.${proti ? "" : " Dodatna površina to razliko manjša, prehiteti pa je ne more."}`;
};

export const SKICE = {};

SKICE.smer = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let proti = true;
  let W = 0;

  const slika = () => {
    if (!W) return;
    const A = +drs.value;
    const s = racun(A, proti);
    const x0 = 72;
    const X = (a) => x0 + (a / A_MAX) * (W - x0 - 56);
    const Y = (t) => 262 - t * 3.5;
    const xA = X(A);
    let a = `<rect class="ploskev" x="${x0}" y="${Y(65)}" width="${n(xA - x0)}" height="${Y(0) - Y(65)}"/>`;
    for (let t = 0; t <= 60; t += 10) a += `<path class="mr" d="M${x0} ${Y(t)}H${W - 56}"/>` + (t % 20 ? "" : T(20, Y(t) + 4.5, t, "de mu"));
    a += `<path class="os" d="M${x0} ${Y(65)}V${Y(0)}H${W - 56}"/><path class="rob" d="M${n(xA)} ${Y(65)}V${Y(0)}"/>` + T(4, 15, "T (°C)", "mu");
    for (let v = 0; v < 0.7; v += 0.2) a += `<path class="os" d="M${n(X(v))} ${Y(0)}v5"/>` + T(X(v), Y(0) + 19, st(v, v ? 1 : 0), "sr mu");
    a += T(X(0.3), Y(0) + 38, "površina od vstopa tople vode (m²)", "sr mu");
    a += `<path class="mes" d="M${x0} ${Y(TM)}H${W - 56}"/>`;
    const N = 60;
    const pot = (f) => Array.from({ length: N + 1 }, (_, i) => `${i ? "L" : "M"}${n(X((A * i) / N))} ${n(Y(f((A * i) / N)))}`).join("");
    a += `<path class="topla" d="${pot(s.topla)}"/><path class="hladna pot" d="${pot(s.hladna)}"/>`;
    // Puščica na sredini krivulje kaže smer toka.
    const smer = (f, k, desno) => {
      const x = X(A / 2);
      const y = Y(f(A / 2));
      const kot = (Math.atan2(Y(f(A * 0.52)) - Y(f(A * 0.48)), X(A * 0.52) - X(A * 0.48)) * 180) / Math.PI + (desno ? 0 : 180);
      return `<path class="${k}" d="M-6 -7L4 0L-6 7" transform="translate(${n(x)} ${n(y)}) rotate(${n(kot)})"/>`;
    };
    a += smer(s.topla, "topla", true) + smer(s.hladna, "hladna", !proti);
    const pika = (x, t, k) => `<circle class="pika ${k}" cx="${n(x)}" cy="${n(Y(t))}" r="5.5"/>`;
    const hL = s.hladna(0);
    const hD = s.hladna(A);
    a += pika(x0, TT1, "topla") + pika(xA, s.tt2, "topla iz") + pika(x0, hL, proti ? "hladna iz" : "hladna") + pika(xA, hD, proti ? "hladna" : "hladna iz");
    a += T(x0 - 10, Y(TT1) + 4.5, st(TT1), "de k t-top") + T(x0 - 10, Y(hL) + 4.5, st(hL), "de k t-hla");
    // Desni oznaki se ne smeta prekriti, ko sta temperaturi skoraj enaki.
    const razmik = Math.max(0, 17 - (Y(hD) - Y(s.tt2))) / 2;
    a += T(xA + 11, Y(s.tt2) + 4.5 - razmik, st(s.tt2), "k t-top ob") + T(xA + 11, Y(hD) + 4.5 + razmik, st(hD), "k t-hla ob");
    svg.innerHTML = a;

    el.querySelector("output").textContent = `${st(A, 3)} m²`;
    drs.setAttribute("aria-valuetext", `${st(A, 3)} kvadratnega metra`);
    el.querySelectorAll("[data-n]").forEach((b) => b.setAttribute("aria-pressed", (b.dataset.n === "proti") === proti));
    m("t", `${st(s.tt2)} °C`);
    m("h", `${st(s.th2)} °C`);
    m("k", `${st(s.d1)} in ${st(s.d2)} K`);
    m("l", `${st(s.ln)} K`);
    m("f", `${st(s.F / 1000, 2)} kW`);
    const nacin = proti ? "Protitok" : "Sotok";
    svg.setAttribute("aria-label", `${nacin}, površina ${st(A, 3)} m². Topla voda se ohladi s 60 °C na ${st(s.tt2)} °C, hladna se segreje s 15 °C na ${st(s.th2)} °C. Črtkana vodoravna črta je temperatura mešanice, 30 °C.`);
    el.querySelector(".stanje").textContent = primerjava(s, proti);
  };

  drs.addEventListener("input", slika);
  el.querySelectorAll("[data-n]").forEach((b) =>
    b.addEventListener("click", () => {
      proti = b.dataset.n === "proti";
      slika();
    }),
  );
  el.querySelector('[data-g="zacetek"]').addEventListener("click", () => {
    drs.value = 0.128;
    slika();
  });
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} 306`);
    slika();
  }).observe(svg.parentNode);
};
