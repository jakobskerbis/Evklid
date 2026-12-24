// Interaktivna skica lekcije o potenčnih in Fourierovih vrstah: konvergenca po točkah in enakomerna konvergenca.
// Obe funkciji imata na osi periodo 2 (čas v ms oziroma zasuk v enotah π), posebna točka je pri 1.
const { abs, ceil, cos, max, min, PI, round, sin } = Math;
const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

const C = 36 / PI ** 2;
const FUNKCIJE = {
  // u = 12 + 48/π Σ sin((2j − 1)πt)/(2j − 1); v skoku je vrednost sredina 12 V.
  stikalo: {
    eps: 1, enota: "V", d: 1, ya: -4, yb: 29, oznakeY: [0, 12, 24], oznakeX: ["0", "0,5", "1", "1,5", "2"], imeX: "čas t (ms)", imeY: "napetost (V)",
    f: (x) => (x % 1 === 0 ? 12 : x < 1 ? 24 : 0),
    odseki: [[0, 1, () => 24], [1, 2, () => 0]],
    zacni: 12,
    clen: (j, x) => ((48 / PI) * sin((2 * j - 1) * PI * x)) / (2 * j - 1),
    // Tik ob skoku je delna vsota poljubno blizu 12 V, zato je supremum napake pri vsakem N natanko 12 V.
    sup: () => 12,
    // Ostanek po N členih je po Abelovem seštevanju največ 48/π · 1/((2N + 1) sin πx).
    zadosca: (x, eps) => (x % 1 === 0 ? 1 : ceil((48 / (PI * eps * abs(sin(PI * x))) - 1) / 2)),
    tocka: (x) => `${st(x, 2)}\u00a0ms`,
  },
  // h = 9(φ/π)², periodično s periodo 2π: h = 3 + 36/π² Σ (−1)^j cos(jφ)/j².
  odmikac: {
    eps: 0.25, enota: "mm", d: 2, ya: -1, yb: 10, oznakeY: [0, 3, 6, 9], oznakeX: ["0", "π/2", "π", "3π/2", "2π"], imeX: "zasuk φ", imeY: "dvig (mm)",
    f: (x) => 9 * min(x, 2 - x) ** 2,
    odseki: [[0, 2, (x) => 9 * min(x, 2 - x) ** 2]],
    zacni: 3,
    clen: (j, x) => (C * (j % 2 ? -1 : 1) * cos(j * PI * x)) / (j * j),
    // V φ = π imajo vsi členi ostanka isti predznak, zato je tam napaka največja.
    sup: (n) => {
      let s = PI ** 2 / 6;
      for (let j = 1; j <= n; j++) s -= 1 / (j * j);
      return C * s;
    },
    zadosca: (x, eps) => ceil(C / eps),
    tocka: (x) => `${st(x, 2)}\u00a0π`,
  },
};
const delna = (F, n, x) => {
  let s = F.zacni;
  for (let j = 1; j <= n; j++) s += F.clen(j, x);
  return s;
};
/** Najmanjši N, od katerega naprej je napaka v x ves čas pod eps. */
const odKod = (F, x) => {
  let s = F.zacni;
  let zadnji = 0;
  for (let j = 1, do_ = F.zadosca(x, F.eps); j <= do_; j++) if (abs((s += F.clen(j, x)) - F.f(x)) >= F.eps) zadnji = j;
  return zadnji + 1;
};

export const SKICE = {};

SKICE.pas = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const ozadje = svg.querySelector(".ozadje");
  const rocaj = svg.querySelector(".rocaj");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const H = 290;
  const [LEVO, DESNO, ZGORAJ, SPODAJ] = [38, 16, 26, 62];
  let W = 0;
  let F = FUNKCIJE.stikalo;
  let x = 0.2;
  const X = (v) => LEVO + (v / 2) * (W - LEVO - DESNO);
  const Y = (v) => H - SPODAJ - ((v - F.ya) / (F.yb - F.ya)) * (H - SPODAJ - ZGORAJ);

  const slika = () => {
    if (!W) return;
    const n = +drs.value;
    let a = "";
    for (const y of F.oznakeY) a += `<path class="mr" d="M${LEVO} ${r2(Y(y))}H${W - DESNO}"/>` + T(LEVO - 6, Y(y) + 4.5, y, "de mu");
    for (const [od, do_, f] of F.odseki) {
      const xs = Array.from({ length: 101 }, (_, i) => od + ((do_ - od) * i) / 100);
      const pot = (d) => xs.map((v) => `${r2(X(v))} ${r2(Y(f(v) + d))}`);
      a += `<path class="pas" d="M${pot(F.eps).join("L")}L${pot(-F.eps).reverse().join("L")}Z"/><path class="fun" d="M${pot(0).join("L")}"/>`;
    }
    const M = n < 12 ? 600 : 1600;
    let kr = "";
    let zunaj = "";
    let prej = false;
    for (let i = 0; i <= M; i++) {
      const v = (2 * i) / M;
      const s = delna(F, n, v);
      const t = `${r2(X(v))} ${r2(Y(s))}`;
      kr += (i ? "L" : "M") + t;
      const ven = abs(s - F.f(v)) >= F.eps;
      if (ven) zunaj += (prej ? "L" : "M") + t;
      prej = ven;
    }
    a += `<path class="kr" d="${kr}"/>` + (zunaj ? `<path class="zunaj" d="${zunaj}"/>` : "");
    a += `<path class="os" d="M${LEVO} ${H - SPODAJ}H${W - DESNO}"/>`;
    F.oznakeX.forEach((s, i) => (a += T(X(i / 2), H - SPODAJ + 38, s, "sr")));
    a += T(8, 15, F.imeY, "mu") + T(W - DESNO, H - 6, F.imeX, "de");
    ozadje.innerHTML = a;

    const [vrh, dno] = [ZGORAJ, H - SPODAJ + 10];
    rocaj.setAttribute("transform", `translate(${r2(X(x))} 0)`);
    rocaj.querySelector(".prijem").setAttribute("y", vrh);
    rocaj.querySelector(".prijem").setAttribute("height", dno - vrh + 14);
    rocaj.querySelector(".nit").setAttribute("d", `M0 ${vrh}V${dno}`);
    rocaj.querySelector(".gumb").setAttribute("cy", dno);
    rocaj.setAttribute("aria-valuenow", r2(x));
    rocaj.setAttribute("aria-valuetext", F.tocka(x));

    const e = abs(delna(F, n, x) - F.f(x));
    const sup = F.sup(n);
    const od = odKod(F, x);
    const vsi = sup < F.eps;
    m("n", n);
    m("t", F.tocka(x));
    m("e", `${st(e, 2)} ${F.enota}`);
    m("k", `N = ${od}`);
    m("s", `${st(sup, 2)} ${F.enota}`);
    m("w", `${st(F.eps, F.eps % 1 ? 2 : 0)} ${F.enota}`);
    drs.setAttribute("aria-valuetext", `N = ${n}`);
    svg.setAttribute("aria-label", `${F.imeY}, delna vsota s ${n} harmoniki in pas okoli funkcije. ${vsi ? "Cel graf je v pasu." : "Del grafa je zunaj pasu."}`);
    el.querySelector(".stanje").textContent = vsi
      ? "Cel graf je v pasu. Isti N ustreza vsem točkam hkrati."
      : F === FUNKCIJE.stikalo && x % 1 === 0
        ? "V skoku je vsota natanko 12 V, sredina skoka. Tik ob njem je graf zunaj pasu."
        : e >= F.eps
          ? "V izbrani točki je delna vsota zunaj pasu."
          : n < od
            ? "V izbrani točki je zdaj v pasu, a ga pri večjem N še zapusti."
            : F === FUNKCIJE.stikalo
              ? "V izbrani točki je in ostane v pasu, tik ob preklopu pa graf iz njega vedno uide."
              : "V izbrani točki je in ostane v pasu, pri oglišču pa še ne.";
  };

  const nastavi = (v) => {
    x = max(0, min(2, round(v * 100) / 100));
    slika();
  };
  let zamik = null;
  const lega = (e) => {
    const r = svg.getBoundingClientRect();
    return ((((e.clientX - r.left) / r.width) * W - LEVO) / (W - LEVO - DESNO)) * 2;
  };
  rocaj.addEventListener("pointerdown", (e) => {
    rocaj.setPointerCapture(e.pointerId);
    zamik = x - lega(e);
  });
  rocaj.addEventListener("pointermove", (e) => zamik !== null && nastavi(lega(e) + zamik));
  for (const k of ["pointerup", "pointercancel"]) rocaj.addEventListener(k, () => (zamik = null));
  rocaj.addEventListener("keydown", (e) => {
    const d = { ArrowRight: 0.01, ArrowUp: 0.01, ArrowLeft: -0.01, ArrowDown: -0.01, PageUp: 0.1, PageDown: -0.1, Home: -x, End: 2 - x }[e.key];
    if (d === undefined) return;
    e.preventDefault();
    nastavi(x + d);
  });
  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      F = FUNKCIJE[g.dataset.f];
      gumbi.forEach((h) => h.setAttribute("aria-pressed", h === g));
      slika();
    });

  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    slika();
  }).observe(el.querySelector(".oder"));
};
