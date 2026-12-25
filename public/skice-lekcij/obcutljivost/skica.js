// Interaktivna skica lekcije o sistemih linearnih enačb: merilnik v lakirnici, x + y = 2 in x + ay = s₂. Prava
// sestava je (1; 1), zato je s₂ brez napake 1 + a; pri a = 1,01 gre s₂ od 2,00 do 2,02 kot v lekciji.
const { abs, atan, min, PI } = Math;
const KANAL = [1.01, 1.02, 1.05, 1.1, 1.2, 1.5, 2, 3];
const NAJ = 0.01; // največja napaka drugega signala

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const pr = (v) => `${st(v * 100, v < 0.1 ? 2 : 1)} %`; // majhni odstotki na dve decimalki
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.signala = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const signal = el.querySelector('[data-d="signal"]');
  const kanal = el.querySelector('[data-d="kanal"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const slika = () => {
    const a = KANAL[+kanal.value];
    const d = +signal.value / 1000;
    const s2 = 1 + a + d;
    const y = 1 + d / (a - 1);
    const x = 1 - d / (a - 1);
    // Neskončna norma kot v lekciji: ‖A‖ = 1 + a, ‖A⁻¹‖ = (1 + a)/(a − 1), ‖b‖ = 1 + a, ‖x‖ = 1.
    const kapa = (1 + a) ** 2 / (a - 1);
    const napB = abs(d) / (1 + a);
    const napX = abs(d) / (a - 1);

    const W = svg.clientWidth;
    if (W) {
      const od = -0.35;
      const do_ = 2.5;
      const e = min(W - 24, 330) / (do_ - od); // isto merilo na obeh oseh, da je kot pravi
      const levo = (W - e * (do_ - od)) / 2;
      const H = r2(e * (do_ - od) + 12);
      const X = (v) => r2(levo + (v - od) * e);
      const Y = (v) => r2(6 + (do_ - v) * e);
      let s = "";
      for (const v of [1, 2]) s += `<path class="mr" d="M${X(v)} ${Y(od)}V${Y(do_)}M${X(od)} ${Y(v)}H${X(do_)}"/>`;
      s += `<path class="os" d="M${X(od)} ${Y(0)}H${X(do_)}M${X(0)} ${Y(od)}V${Y(do_)}"/>`;
      for (const v of [1, 2]) s += T(X(v), Y(0) + 17, v, "sr") + T(X(0) - 7, Y(v) + 4.5, v, "de");
      const naj = NAJ / (a - 1);
      s += `<path class="pas" d="M${X(1 + naj)} ${Y(1 - naj)}L${X(1 - naj)} ${Y(1 + naj)}"/>`;
      s += `<path class="p1" d="M${X(2.2)} ${Y(-0.2)}L${X(-0.3)} ${Y(2.3)}"/>`;
      const na2 = (v) => (s2 - v) / a;
      const konec = min(do_, s2 + 0.2 * a);
      s += `<path class="p2" d="M${X(od)} ${Y(na2(od))}L${X(konec)} ${Y(na2(konec))}"/>`;
      s += `<circle class="prava" cx="${X(1)}" cy="${Y(1)}" r="9"/><circle class="rez" cx="${X(x)}" cy="${Y(y)}" r="6"/>`;
      const napis = `(${st(x, 3)}; ${st(y, 3)})`;
      s += x > 1.4 ? T(X(do_), Y(y) - 24, napis, "de k ob") : T(X(x) + 13, Y(y) - 10, napis, "k ob"); // desno ni prostora
      s += T(X(1.7), Y(0) + 32, "aceton x", "de mu ob") + T(X(0) + 8, Y(do_) + 11, "toluen y", "mu ob");
      svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
      svg.setAttribute("height", H);
      svg.innerHTML = s;
    }
    const kot = st((atan((a - 1) / (a + 1)) * 180) / PI, 1);
    svg.setAttribute("aria-label", `Premici signalov se sekata pod kotom ${kot}°, presečišče je pri acetonu ${st(x, 3)} in toluenu ${st(y, 3)}. Prava sestava je 1 in 1.`);
    signal.setAttribute("aria-valuetext", `${st(s2, 3)}, brez napake bi bil ${st(1 + a, 3)}`);
    kanal.setAttribute("aria-valuetext", st(a, 2));
    m("s", st(s2, 3));
    m("a", st(a, 2));
    m("r", `(${st(x, 3)}; ${st(y, 3)})`);
    m("k", st(kapa, 2));
    m("b", pr(napB));
    m("x", pr(napX));
    m("m", pr(kapa * napB));
    m("f", `${kot}°`);
    el.querySelector(".stanje").textContent = d
      ? `Napaka signala se je v rezultatu ojačala ${st((1 + a) / (a - 1), 0)}-krat.`
      : "Signal je točen, zato je točen tudi rezultat (1; 1).";
  };
  signal.addEventListener("input", slika);
  kanal.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
