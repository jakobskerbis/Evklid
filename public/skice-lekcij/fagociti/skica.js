// Interaktivna skica lekcije o prirojeni imunosti: N(t) = N(0)·e^((g − kP)t) s podatki Primera 3
// (podvojitev v 90 min, k = 2·10⁻⁸ mL/min na nevtrofilec). Račun je natančen, ne simuliran.
const { log, log10, exp, min, max } = Math;
const g = log(2) / 90;
const k = 2e-8;
const PK = g / k;
const P = [0.5, 1, 1.5, 2, 2.5, 3, 3.5, PK / 1e5, 4.5, 5, 6, 8, 10, 15, 20, 30, 40]; // v 10⁵ na mL
const TMAX = 360;
const EKSP = ["1", "10", "10²", "10³", "10⁴", "10⁵", "10⁶", "10⁷", "10⁸"];

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−").replace(/\./g, " ");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, kl = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${kl}">${s}</text>`;

export const SKICE = {};

SKICE.okuzba = (root) => {
  const el = root.querySelector(".skica");
  const [trak, graf] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const manj = el.querySelector("[data-n]");
  const m = (ime, v) => (el.querySelector(`[data-m="${ime}"]`).textContent = v);
  let malo = false;

  const narisiTrak = (W, p) => {
    const H = 78;
    const X = (v) => 14 + (log10(v / 0.4) / log10(50 / 0.4)) * (W - 28);
    const xk = X(PK / 1e5);
    let a = `<rect class="gor" x="14" y="22" width="${r2(xk - 14)}" height="26"/><rect class="dol" x="${r2(xk)}" y="22" width="${r2(W - 14 - xk)}" height="26"/>`;
    a += T((14 + xk) / 2, 14, "okužba raste", "sr") + T((xk + W - 14) / 2, 14, "okužba upada", "sr");
    a += `<path class="meja" d="M${r2(xk)} 4V54"/>`;
    for (const v of [0.5, 1, 2, 10, 20, 40]) a += T(X(v), 70, st(v, v % 1 ? 1 : 0), "sr mu");
    a += T(xk, 70, "3,85", "sr k") + `<circle class="kaz" cx="${r2(X(p))}" cy="35" r="9"/>`;
    trak.setAttribute("viewBox", `0 0 ${W} ${H}`);
    trak.innerHTML = a;
  };

  const narisiGraf = (W, r, n0) => {
    const H = 244;
    const X = (t) => 42 + (t / TMAX) * (W - 42 - 16);
    const Y = (e) => H - 42 - (e / 8) * (H - 42 - 12);
    let a = "";
    for (let e = 0; e <= 8; e++) a += `<path class="mr" d="M42 ${r2(Y(e))}H${W - 16}"/>` + (e % 2 ? "" : T(36, Y(e) + 4.5, EKSP[e], "de mu"));
    // Premica v logaritemski lestvici; ustavi se na robu grafa.
    const premica = (hitrost) => {
      const b = hitrost / log(10);
      const e0 = log10(n0);
      const t = b > 0 ? min(TMAX, (8 - e0) / b) : b < 0 ? min(TMAX, -e0 / b) : TMAX;
      return `M${X(0)} ${r2(Y(e0))}L${r2(X(t))} ${r2(Y(max(0, e0 + b * t)))}`;
    };
    a += `<path class="os" d="M42 ${Y(0)}H${W - 16}"/><path class="brez" d="${premica(g)}"/><path class="kr${r > 0 ? " raste" : ""}" d="${premica(r)}"/>`;
    for (let h = 0; h <= 6; h++) a += T(X(h * 60), Y(0) + 17, String(h), "sr");
    a += T(W - 16, H - 6, "čas (h)", "de");
    graf.setAttribute("viewBox", `0 0 ${W} ${H}`);
    graf.innerHTML = a;
  };

  const slika = () => {
    const W = graf.clientWidth;
    if (!W) return;
    const i = +drs.value;
    const p = P[i];
    const naMeji = p === PK / 1e5;
    const kp = k * p * 1e5;
    const r = naMeji ? 0 : g - kp;
    const n0 = malo ? 1e3 : 1e5;
    narisiTrak(W, p);
    narisiGraf(W, r, n0);
    const pis = `${st(p, naMeji ? 2 : p % 1 ? 1 : 0)} · 10⁵/mL`;
    m("p", pis);
    m("g", st(g, 4));
    m("kp", st(kp, 4));
    m("r", st(r, 4));
    const cas = r > 0 ? log(2) / r : log(1000) / -r;
    m("tn", r > 0 ? "Bakterije se podvojijo v" : r < 0 ? "1000-krat manj bakterij v" : "Podvojitev ali upad");
    m("t", r ? `${st(cas, 0)} min` : "nikoli");
    const po = n0 * exp(r * 60);
    const opis = r > 0 ? "Nevtrofilcev je premalo: okužbo upočasnijo, vendar še raste." : r < 0 ? "Nevtrofilcev je nad mejo: bakterij je vsako minuto manj." : "Natanko na meji: rast in pobiranje se izravnata, bakterij je ves čas enako.";
    el.querySelector(".stanje").textContent = `${opis} Na začetku je bakterij ${st(n0, 0)}, po eni uri ${po < 10 ? st(po, 1) : st(+po.toPrecision(2), 0)} na mililiter.`;
    trak.setAttribute("aria-label", `Lestvica koncentracije nevtrofilcev: izbrano ${pis}, meja 3,85 · 10⁵/mL.`);
    graf.setAttribute("aria-label", `Število bakterij v šestih urah: ${r > 0 ? "narašča" : r < 0 ? "pada" : "ostane enako"}, začetek ${st(n0, 0)} na mililiter.`);
    drs.setAttribute("aria-valuetext", pis);
    manj.setAttribute("aria-pressed", String(malo));
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(+b.dataset.p === i));
  };

  drs.addEventListener("input", slika);
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      drs.value = b.dataset.p;
      slika();
    });
  manj.addEventListener("click", () => {
    malo = !malo;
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
