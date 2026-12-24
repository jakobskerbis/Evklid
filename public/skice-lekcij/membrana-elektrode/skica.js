// Interaktivna skica lekcije o elektroanaliznih metodah: ravnotežni potencial membrane, ki prepušča en ion,
// φ_not − φ_zun = (RT ln 10 / zF) · log(a_zun / a_not) pri 25 °C. Notranja raztopina ima a = 10⁻³, zato je začetna
// napetost (nitrat v podtalnici, log a = −3,2095) enaka razliki do srednjega standarda iz tabele v lekciji.
const { abs, round, min, max } = Math;
const NAKLON = 59.16;
const LOG_NOT = -3;
const IONI = [
  { ime: "NO₃⁻", znak: "−", z: -1 },
  { ime: "K⁺", znak: "+", z: 1 },
  { ime: "Ca²⁺", znak: "2+", z: 2 },
];
const NAD = { "-": "⁻", 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶" };

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const mv = (v) => (abs(v) < 0.05 ? "0,0" : (v > 0 ? "+" : "") + st(v, 1));
const znanstveno = (l) => {
  let e = Math.floor(l + 1e-9);
  let m = 10 ** (l - e);
  if (+m.toFixed(2) >= 10) (m /= 10), e++;
  return `${st(m, 2)} · 10${[...String(e)].map((c) => NAD[c]).join("")}`;
};
const krat = (r) => (r >= 100 ? st(r, 0) : r >= 0.995 ? st(r, r >= 10 ? 1 : 2) : st(r, r < 0.0995 ? 4 : 3).replace(/0+$/, ""));
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const napetost = (l, z) => (NAKLON / z) * (l - LOG_NOT);

// Stalna mesta ionov v polju (enotski kvadrat), da se ob premiku slika ne premeša.
const MESTA = Array.from({ length: 20 }, (_, i) => [((i * 7) % 20) % 5, Math.floor(((i * 7) % 20) / 5)]);

export const SKICE = {};

SKICE.napetost = (root) => {
  const el = root.querySelector(".skica");
  const [svgM, svgG] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const ioni = [...el.querySelectorAll("[data-ion]")];
  const koraki = [...el.querySelectorAll("[data-k]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let ion = 0;
  let zadnji = null;
  const H = 250;

  const membrana = (l, U) => {
    const W = svgM.clientWidth;
    if (!W) return;
    const { znak } = IONI[ion];
    const sr = W / 2;
    const pol = 17;
    const vrh = 26;
    const dno = 172;
    let a = `<rect class="voda" x="8" y="${vrh}" width="${sr - pol - 8}" height="${dno - vrh}"/><rect class="notr" x="${sr + pol}" y="${vrh}" width="${W - 8 - sr - pol}" height="${dno - vrh}"/><rect class="mem" x="${sr - pol}" y="${vrh}" width="${2 * pol}" height="${dno - vrh}"/>`;
    a += T((8 + sr - pol) / 2, 16, "vzorec", "sr k") + T(sr, 16, "membrana", "sr") + T((W - 8 + sr + pol) / 2, 16, "elektroda", "sr k");
    const polje = (x0, sir, n) => {
      for (let i = 0; i < n; i++) {
        const [s, v] = MESTA[i];
        const x = x0 + ((s + 0.5 + (v % 2 ? 0.12 : -0.12)) / 5) * sir;
        const y = vrh + 8 + ((v + 0.5) / 4) * (dno - vrh - 16);
        a += `<circle class="ion" cx="${r2(x)}" cy="${r2(y)}" r="9.5"/>` + T(x, y + 4.3, znak, "ion-n");
      }
    };
    const n = (x) => round(3 + 4 * (x + 5));
    const rob = 20; // pas ob membrani za presežek naboja
    polje(14, sr - pol - rob - 14, n(l));
    polje(sr + pol + rob, W - 14 - sr - pol - rob, n(LOG_NOT));
    const nab = min(8, abs(U) < 0.05 ? 0 : max(1, round(abs(U) / 15)));
    for (let i = 0; i < nab; i++) {
      const y = (vrh + dno) / 2 + (i - (nab - 1) / 2) * 17.5 + 6;
      a += T(sr - pol - 10, y, U > 0 ? "−" : "+", "nab") + T(sr + pol + 10, y, U > 0 ? "+" : "−", "nab");
    }
    const d = (l - LOG_NOT) * min(58, sr / 2 - 26);
    const puscica = (y, dx, k, ime) => {
      a += T(sr, y - 9, ime, "sr");
      if (abs(dx) < 2) return void (a += `<circle class="${k}" cx="${sr}" cy="${y + 3}" r="3"/>`);
      const s = Math.sign(dx);
      const gl = min(10, abs(dx));
      a += `<path class="steblo ${k}" d="M${r2(sr - dx / 2)} ${y + 3}H${r2(sr + dx / 2 - s * gl)}"/><path class="${k}" d="M${r2(sr + dx / 2)} ${y + 3}l${r2(-s * gl)} -6v12Z"/>`;
    };
    puscica(200, d, "p1", "razlika v aktivnosti ga žene");
    puscica(237, -d, "p2", "napetost ga vleče");
    svgM.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgM.setAttribute("height", H);
    svgM.innerHTML = a;
  };

  const graf = (l, U) => {
    const W = svgG.clientWidth;
    if (!W) return;
    const X = (x) => 46 + ((x + 5) / 4) * (W - 46 - 46);
    const Y = (y) => 112 - (y / 130) * 92;
    let a = "";
    for (const y of [-118.3, -59.2, 0, 59.2, 118.3]) a += `<path class="mr" d="M${X(-5)} ${r2(Y(y))}H${r2(X(-1))}"/>` + T(40, Y(y) + 4.5, st(y, y ? 1 : 0), "de mu");
    for (let x = -5; x <= -1; x++) a += `<path class="mr" d="M${r2(X(x))} ${Y(130)}V${Y(-130)}"/>` + T(X(x), 222, st(x, 0), "sr");
    IONI.forEach((o, i) => {
      a += `<path class="${i === ion ? "kr" : "dr"}" d="M${X(-5)} ${r2(Y(napetost(-5, o.z)))}L${r2(X(-1))} ${r2(Y(napetost(-1, o.z)))}"/>`;
    });
    IONI.forEach((o, i) => (a += T(X(-1) + 5, Y(napetost(-1, o.z)) + 4.5, o.ime, i === ion ? "k" : "mu")));
    a += `<path class="vod" d="M${r2(X(l))} ${Y(-130)}V${r2(Y(U))}H${X(-5)}"/><circle class="st" cx="${r2(X(LOG_NOT))}" cy="${Y(0)}" r="4.5"/><circle class="to" cx="${r2(X(l))}" cy="${r2(Y(U))}" r="7.5"/>`;
    a += T(X(-3), 243, "log a v vzorcu", "sr");
    svgG.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgG.setAttribute("height", H);
    svgG.innerHTML = a;
  };

  const slika = () => {
    const l = +drs.value;
    const { ime, z } = IONI[ion];
    const U = napetost(l, z);
    membrana(l, U);
    graf(l, U);
    ioni.forEach((b, i) => b.setAttribute("aria-pressed", String(i === ion)));
    koraki.forEach((b) => (b.disabled = b.dataset.k > 0 ? l > -1.0005 : l < -4.9995));
    drs.setAttribute("aria-valuetext", znanstveno(l));
    m("a", znanstveno(l));
    const r = 10 ** (l - LOG_NOT);
    m("r", `${krat(r)} : 1`);
    m("e", `${mv(U)} mV`);
    m("s", `${mv(NAKLON / z)} mV`);
    const strani = abs(U) < 0.05 ? "Aktivnosti sta enaki, zato napetosti ni." : `Notranja stran je ${U > 0 ? "pozitivna" : "negativna"}.`;
    let kaj = "";
    if (zadnji) {
      const dl = l - zadnji.l;
      kaj = `Aktivnost ${ime} ${dl > 0 ? "se poveča" : "se zmanjša"} ${abs(abs(dl) - 1) < 1e-6 ? "10" : krat(10 ** abs(dl))}-krat, napetost se spremeni za ${mv(U - napetost(zadnji.l, z))} mV. `;
    } else if (ion === 0 && abs(l + 3.2095) < 1e-6) {
      kaj = `Nitrat v podtalnici: 197,6 mV pri standardu 10⁻³ in ${st(U, 1)} mV zraven da 210,0 mV. `;
    }
    el.querySelector(".stanje").textContent = kaj + strani;
    svgM.setAttribute("aria-label", `Membrana med vzorcem in notranjo raztopino elektrode, ion ${ime}. Napetost ${mv(U)} mV; gnanje zaradi razlike v aktivnosti in električna sila na ion sta nasprotno enaka.`);
    svgG.setAttribute("aria-label", `Napetost membrane v odvisnosti od logaritma aktivnosti za ${ime}: naklon ${mv(NAKLON / z)} mV na dekado, točka pri ${st(l, 2)} in ${mv(U)} mV.`);
  };

  ioni.forEach((b, i) =>
    b.addEventListener("click", () => {
      ion = i;
      zadnji = null;
      slika();
    }),
  );
  koraki.forEach((b) =>
    b.addEventListener("click", () => {
      const l = +drs.value;
      zadnji = { l };
      drs.value = String(min(-1, max(-5, l + +b.dataset.k)));
      slika();
    }),
  );
  drs.addEventListener("input", () => {
    zadnji = null;
    slika();
  });
  // Korak drsnika je zaradi začetne točke drobcen, zato puščice na tipkovnici premikajo po desetinki dekade.
  drs.addEventListener("keydown", (e) => {
    const s = { ArrowRight: 0.1, ArrowUp: 0.1, ArrowLeft: -0.1, ArrowDown: -0.1 }[e.key];
    if (!s) return;
    e.preventDefault();
    drs.value = String(min(-1, max(-5, +drs.value + s)));
    zadnji = null;
    slika();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgM.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
