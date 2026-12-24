// Interaktivna skica lekcije o prenosnih funkcijah: zanka z motorjem 20/(0,4s + 1), ojačevalnikom in filtrom 1/(0,1s + 1).
// Karakteristična enačba 0,004s³ + 0,09s² + 0,6s + 1 + 20K = 0; poli in odziv na stopnico so izračunani natančno.
const { sqrt, exp, cos, sin, abs, PI } = Math;
const CILJ = 120;
const KORAK = 0.025;
const K_MEJA = 0.625;
const CAS = 3;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Poli s³ + 22,5s² + 150s + c = 0: realni pol −r in par −a ± jw (za K ≥ 0,025 je par vedno kompleksen). */
const poli = (K) => {
  const c = 250 * (1 + 20 * K);
  let s = -30;
  for (let i = 0; i < 60; i++) s -= (s ** 3 + 22.5 * s * s + 150 * s + c) / (3 * s * s + 45 * s + 150);
  const a = (22.5 + s) / 2;
  return { r: -s, a, w: sqrt(-c / s - a * a) };
};
/** Odziv na stopnico 120: konec·(1 − A·e^(−rt) − e^(−at)(B cos wt + C sin wt)), koeficienti iz y(0) = y'(0) = y''(0) = 0. */
const odziv = (K) => {
  const { r, a, w } = poli(K);
  const konec = (CILJ * 20 * K) / (1 + 20 * K);
  const A = (a * a + w * w) / ((r - a) ** 2 + w * w);
  const B = 1 - A;
  const C = (r * A + a * B) / w;
  return { konec, y: (t) => konec * (1 - A * exp(-r * t) - exp(-a * t) * (B * cos(w * t) + C * sin(w * t))) };
};

export const SKICE = {};

SKICE.ojacenje = (root) => {
  const el = root.querySelector(".skica");
  const [ravnina, graf] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 250;
  const nastavi = (svg, W, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const risiRavnino = (K) => {
    const W = ravnina.clientWidth;
    if (!W) return;
    const X = (x) => 14 + ((x + 25) / 36) * (W - 28);
    const Y = (y) => H / 2 - (y / 16) * (H / 2 - 8);
    const { r, a, w } = poli(K);
    let s = `<rect class="pas" x="${X(-25)}" y="${Y(16)}" width="${r2(X(0) - X(-25))}" height="${r2(Y(-16) - Y(16))}"/>`;
    for (const x of [-20, -10]) s += `<path class="mr" d="M${r2(X(x))} ${Y(16)}V${Y(-16)}"/>` + T(X(x), Y(0) + 17, st(x, 0), "sr mu ob");
    for (const y of [-10, 10]) s += `<path class="mr" d="M${X(-25)} ${r2(Y(y))}H${r2(X(11))}"/>` + T(X(0) + 6, Y(y) + 4.5, `${st(y, 0)}j`, "mu ob");
    s += `<path class="os" d="M${X(-25)} ${Y(0)}H${r2(X(11))}M${r2(X(0))} ${Y(16)}V${Y(-16)}"/>`;
    s += T(X(-25) + 6, 24, "stabilno", "k") + T(X(11), H - 14, "nestabilno", "k de ob");
    const tir = [[], [], []];
    for (let i = 10; i <= 300; i++) {
      const p = poli(i / 400);
      tir[0].push(`${r2(X(-p.a))} ${r2(Y(p.w))}`);
      tir[1].push(`${r2(X(-p.a))} ${r2(Y(-p.w))}`);
      tir[2].push(`${r2(X(-p.r))} ${Y(0)}`);
    }
    s += tir.map((t) => `<path class="tir" d="M${t.join("L")}"/>`).join("");
    for (const [x, y] of [[-a, w], [-a, -w], [-r, 0]]) s += `<path class="pol" d="M${r2(X(x) - 6)} ${r2(Y(y) - 6)}l12 12m0 -12l-12 12"/>`;
    nastavi(ravnina, W, s);
  };

  const risiGraf = (K) => {
    const W = graf.clientWidth;
    if (!W) return;
    const VRH = 240;
    const X = (t) => 40 + (t / CAS) * (W - 40 - 16);
    const Y = (y) => H - 38 - (y / VRH) * (H - 38 - 12);
    const { konec, y } = odziv(K);
    let s = "";
    for (const v of [0, 60, 120, 180, 240]) s += `<path class="mr" d="M${X(0)} ${r2(Y(v))}H${X(CAS)}"/>` + T(34, Y(v) + 4.5, st(v, 0), "de mu");
    let d = "";
    for (let i = 0; i <= 400; i++) d += `${i ? "L" : "M"}${r2(X((CAS * i) / 400))} ${r2(Y(y((CAS * i) / 400)))}`;
    s += `<path class="cilj" d="M${X(0)} ${Y(CILJ)}H${X(CAS)}"/>`;
    if (K < K_MEJA - 1e-9) s += `<path class="konec" d="M${X(0)} ${r2(Y(konec))}H${X(CAS)}"/>`;
    s += `<clipPath id="polje"><rect x="${X(0)}" y="${Y(VRH)}" width="${r2(X(CAS) - X(0))}" height="${Y(0) - Y(VRH)}"/></clipPath><path class="kr" clip-path="url(#polje)" d="${d}"/><path class="os" d="M${X(0)} ${Y(0)}H${X(CAS)}"/>`;
    s += T(X(CAS), 26, "črtkano: želena 120", "de ob");
    if (K < K_MEJA - 1e-9) s += T(X(CAS), 44, `pikčasto: končna ${st(konec, 0)}`, "de ob t-konec");
    for (const t of [0, 1, 2, 3]) s += T(X(t), Y(0) + 17, st(t, 0), "sr");
    s += T(X(1.5), H - 5, "čas (s)", "sr");
    nastavi(graf, W, s);
  };

  const slika = () => {
    const K = +drs.value * KORAK;
    const { r, a, w } = poli(K);
    const { konec, y } = odziv(K);
    const naMeji = abs(K - K_MEJA) < 1e-9;
    const stabilna = K < K_MEJA - 1e-9;
    let vrh = 0;
    for (let i = 0; i <= 4000; i++) vrh = Math.max(vrh, y((i / 4000) * ((2 * PI) / w)));
    const prenihaj = (vrh / konec - 1) * 100;
    risiRavnino(K);
    risiGraf(K);
    const par = `${naMeji ? "" : `${st(-a, 2)} `}± ${st(w, 2)}j`;
    drs.setAttribute("aria-valuetext", `ojačenje ${st(K, 3)}`);
    m("k", st(K, 3));
    m("p", par);
    m("q", st(-r, 2));
    m("y", stabilna ? `${st(konec, 0)} rad/s` : "se ne ustali");
    m("m", stabilna ? `${st(prenihaj, prenihaj < 1 ? 1 : 0)} %` : "–");
    const stanje = naMeji
      ? `Meja stabilnosti: par polov je na imaginarni osi, nihanje s periodo ${st((2 * PI) / w, 2)} s ne zamre.`
      : !stabilna
        ? "Nestabilno: par polov je v desni polravnini, nihanje narašča (na grafu sega čez rob)."
        : a > 3.5
          ? "Stabilno in umirjeno, a daleč pod želeno hitrostjo."
          : a > 1
            ? "Stabilno: hitrost zaniha in se umiri pod želeno."
            : "Še stabilno, vendar nihanje zelo počasi zamira.";
    el.querySelector(".stanje").textContent = stanje;
    ravnina.setAttribute("aria-label", `Kompleksna ravnina: poli ${par} in ${st(-r, 2)}. ${stanje}`);
    graf.setAttribute("aria-label", `Hitrost v odvisnosti od časa, 0 do 3 s. ${stabilna ? `Končna hitrost ${st(konec, 0)}, prvi vrh ${st(vrh, 0)} radianov na sekundo.` : stanje}`);
  };
  drs.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = ravnina.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
