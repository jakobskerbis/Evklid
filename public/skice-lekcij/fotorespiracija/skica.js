// Interaktivna skica lekcije o fotosintezi: delež zmot rubiska φ = [O₂] / (S·[CO₂]) in poraba ATP na obdržani CO₂,
// a = (3 + 3,5φ) / (1 − 0,5φ), v primerjavi s 5 ATP pri rastlinah C4. Konstante so iz lekcije (Primer 3).
const { abs, min, round } = Math;
const DAN = { 25: { S: 100, O: 250 }, 38: { S: 70, O: 210 } };
const C4 = 5;
const MEJA = 1 / 3;
const cena = (f) => (3 + 3.5 * f) / (1 - 0.5 * f);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE["cena-napake"] = (root) => {
  const el = root.querySelector(".skica");
  const [mreza, graf] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let t = 25;
  const H = 230;
  const vpisi = (svg, W, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const slika = () => {
    const c = +drs.value;
    const f = DAN[t].O / (DAN[t].S * c);
    const a = cena(f);
    const zmot = round((100 * f) / (1 + f));
    const W = graf.clientWidth;
    if (!W) return;

    // Levo: 100 reakcij, zmote na koncu, da se delež bere kot dolžina.
    const d = 17;
    const korak = min((W - 40) / 10, 34);
    const xl = (W - 9 * korak) / 2;
    let s = "";
    for (let i = 0; i < 100; i++) {
      const x = r2(xl + (i % 10) * korak);
      const y = r2(14 + ((i / 10) | 0) * 18);
      const r = d * 0.36;
      const q = r2(r * 0.55);
      s += i < 100 - zmot ? `<circle class="prav" cx="${x}" cy="${y}" r="${r2(r)}"/>` : `<path class="zmota" d="M${r2(x - q)} ${r2(y - q)}l${2 * q} ${2 * q}m0 ${-2 * q}l${-2 * q} ${2 * q}"/><circle class="zmota" cx="${x}" cy="${y}" r="${r2(r)}" style="stroke-width:1.4"/>`;
    }
    s += `<circle class="prav" cx="22" cy="213" r="6"/>` + T(34, 217.5, `CO₂: ${100 - zmot}`, "k");
    const xz = W / 2 + 6;
    s += `<path class="zmota" d="M${r2(xz - 3.4)} 209.6l6.8 6.8m0 -6.8l-6.8 6.8"/><circle class="zmota" cx="${r2(xz)}" cy="213" r="6" style="stroke-width:1.4"/>` + T(xz + 12, 217.5, `O₂ (zmota): ${zmot}`, "k");
    vpisi(mreza, W, s);
    mreza.setAttribute("aria-label", `Od 100 reakcij jih ${100 - zmot} veže ogljikov dioksid, ${zmot} pa kisik.`);

    // Desno: cena v odvisnosti od φ.
    const X = (v) => 34 + (v / 0.7) * (W - 34 - 16);
    const Y = (v) => H - 42 - (v / 9) * (H - 42 - 12);
    let g = "";
    for (const v of [0, 3, 6, 9]) g += `<path class="mr" d="M${X(0)} ${r2(Y(v))}H${r2(X(0.7))}"/>` + T(28, Y(v) + 4.5, String(v), "de mu");
    let pot = "";
    for (let i = 0; i <= 70; i++) pot += `${i ? "L" : "M"}${r2(X(i / 100))} ${r2(Y(cena(i / 100)))}`;
    g += `<path class="meja" d="M${r2(X(MEJA))} ${Y(0)}V${r2(Y(C4))}"/><path class="c4" d="M${X(0)} ${r2(Y(C4))}H${r2(X(0.7))}"/><path class="c3" d="${pot}"/>`;
    g += T(X(0.02), Y(C4) - 8, "koruza (C4)", "t-c4 ob") + T(X(0.6), Y(8.2), "pšenica (C3)", "t-c3 ob de") + T(X(MEJA) + 5, Y(0) - 8, "meja 1/3", "mu ob");
    g += `<path class="os" d="M${X(0)} ${Y(0)}H${r2(X(0.7))}"/>`;
    for (const v of [0, 0.2, 0.4, 0.6]) g += T(X(v), Y(0) + 17, st(v, v ? 1 : 0), "sr");
    g += T(X(0.7), H - 6, "razmerje φ", "de");
    g += `<circle class="lega" cx="${r2(X(f))}" cy="${r2(Y(a))}" r="8"/>`;
    vpisi(graf, W, g);
    graf.setAttribute("aria-label", `Pri razmerju ${st(f, 2)} stane obdržani ogljikov dioksid pšenico ${st(a, 1)} ATP, koruzo 5 ATP. Krivulji se sekata pri eni tretjini.`);

    m("c", `${st(c, 1)} µmol/L`);
    drs.setAttribute("aria-valuetext", `${st(c, 1)} mikromola na liter`);
    m("f", st(f, 2));
    m("i", st(50 * f, 1));
    m("a", st(a, 1));
    for (const b of gumbi) b.setAttribute("aria-pressed", String(+b.dataset.t === t));
    el.querySelector(".stanje").textContent =
      abs(f - MEJA) < 1e-9
        ? "Izenačeni: obe porabita 5 ATP na obdržani CO₂."
        : f < MEJA
          ? "Pšenica porabi manj ATP: črpalka C4 bi stala več, kot prihrani."
          : "Koruza porabi manj ATP: zmote stanejo pšenico več kot koruzo črpalka.";
  };
  drs.addEventListener("input", slika);
  for (const b of gumbi) b.addEventListener("click", () => {
    t = +b.dataset.t;
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = graf.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
