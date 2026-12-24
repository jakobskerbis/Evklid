// Interaktivna skica lekcije o prvem zakonu: 1 mol argona (idealni plin, C_V = 3/2 R) se reverzibilno razširja z 10 bar in
// 298 K, izotermno ali adiabatno. Učenec niža tlak; Q, W in ΔU so izračunani po enačbah iz lekcije.
const { log, sqrt, abs } = Math;
const R = 8.314;
const T1 = 298;
const P1 = 10;
const CV = 1.5 * R;
/** Prostornina v litrih pri tlaku v barih. */
const prostornina = (T, p) => (R * T) / (100 * p);
const V1 = prostornina(T1, P1);
/** Stanje po reverzibilni poti do tlaka p; energije v kJ. */
const stanje = (pot, p) => {
  if (pot === "izo") {
    const W = (-R * T1 * log(P1 / p)) / 1000;
    return { T: T1, V: prostornina(T1, p), W, Q: -W, U: 0 };
  }
  const T = T1 * (p / P1) ** 0.4;
  const U = (CV * (T - T1)) / 1000;
  return { T, V: prostornina(T, p), W: U, Q: 0, U };
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const zPredznakom = (v, d) => (abs(v) < 0.5 * 10 ** -d ? "0" : (v > 0 ? "+" : "") + st(v, d));
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
// Delci: lega v deležih prostornine in smer repka.
const DELCI = [[0.12, 0.2, 1, 0.4], [0.3, 0.72, -0.6, 0.8], [0.45, 0.3, 0.7, -0.7], [0.62, 0.8, 1, -0.2], [0.8, 0.22, -0.9, 0.4], [0.9, 0.6, 0.3, 1], [0.2, 0.5, 0.9, -0.5], [0.55, 0.55, -1, -0.1], [0.74, 0.5, 0.5, 0.9]];

export const SKICE = {};

SKICE.bat = (root) => {
  const el = root.querySelector(".skica");
  const [valj, graf] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let pot = "izo";
  const H = 270;
  const izrisi = (svg, W, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  const narisiValj = (s) => {
    const W = valj.clientWidth;
    const izo = pot === "izo";
    const [x0, y0, h] = [30, 34, 62];
    const xk = W - 52;
    const X = (V) => x0 + (V / 25.5) * (xk - x0);
    const xb = X(s.V);
    let a = "";
    // Ovoj: vodna kopel ali šrafirana izolacija.
    if (izo) a += `<rect class="kopel" x="12" y="${y0 - 16}" width="${r2(xk - 12 + 10)}" height="${h + 32}" rx="6"/>`;
    else {
      let d = "";
      for (let x = 14; x < xk; x += 10) d += `M${x} ${y0 - 4}l8 -11M${x} ${y0 + h + 15}l8 -11`;
      for (let y = y0 + 6; y < y0 + h; y += 10) d += `M14 ${y + 5}l11 -8`;
      a += `<path class="izol" d="${d}"/>`;
    }
    a += `<rect class="plin" x="${x0}" y="${y0}" width="${r2(xk - x0)}" height="${h}"/>`;
    const rep = 18 * sqrt(s.T / T1);
    for (const [u, v, dx, dy] of DELCI) {
      const [x, y] = [x0 + 6 + u * (xb - x0 - 12), y0 + 8 + v * (h - 16)];
      const n = sqrt(dx * dx + dy * dy);
      // Repek ostane v plinu, tudi ko je ta stisnjen.
      const kx = Math.min(xb - 3, Math.max(x0 + 3, x - (rep * dx) / n));
      const ky = Math.min(y0 + h - 4, Math.max(y0 + 4, y - (rep * dy) / n));
      a += `<path class="rep" d="M${r2(x)} ${r2(y)}L${r2(kx)} ${r2(ky)}"/><circle class="delec" cx="${r2(x)}" cy="${r2(y)}" r="3.6"/>`;
    }
    a += `<path class="stena" d="M${r2(xk)} ${y0}H${x0}V${y0 + h}H${r2(xk)}"/>`;
    a += `<rect class="bat" x="${r2(xb)}" y="${y0 + 2}" width="11" height="${h - 4}"/><rect class="bat" x="${r2(xb + 11)}" y="${y0 + h / 2 - 3}" width="${r2(xk + 24 - xb - 11)}" height="6"/>`;
    a += T(12, 13, izo ? "vodna kopel, 298 K" : "izolacija", "mu") + T(W - 8, 13, `plin: ${st(s.T, 0)} K`, "de k");
    // Bilanca: stolpci okrog ničle, desno prejeto, levo oddano.
    const z = 34 + (W - 34 - 8) / 2;
    const E = (e) => (e / 6) * ((W - 42) / 2 - 58);
    const yb = 160;
    a += T(z - 8, yb - 12, "← oddano", "de mu") + T(z + 8, yb - 12, "prejeto →", "mu");
    [["Q", s.Q, "st-q"], ["W", s.W, "st-w"], ["ΔU", s.U, "st-u"]].forEach(([ime, e, k], i) => {
      const y = yb + i * 34;
      const x = z + E(e);
      a += `<path class="mr" d="M34 ${y + 28}H${W - 8}"/>` + T(8, y + 16, ime, "k") + `<rect class="${k}" x="${r2(Math.min(z, x))}" y="${y + 2}" width="${r2(abs(x - z))}" height="19"/>`;
      const besedilo = `${zPredznakom(e, 2)} kJ`;
      a += e < -0.005 ? T(x - 5, y + 16, besedilo, "de") : T(x + 6, y + 16, besedilo);
    });
    a += `<path class="os" d="M${r2(z)} ${yb - 4}V${yb + 96}"/>`;
    izrisi(valj, W, a);
    valj.setAttribute("aria-label", `Valj ${izo ? "v vodni kopeli" : "v izolaciji"}: plin zavzema ${st(s.V, 2)} L pri ${st(s.T, 0)} K. Q ${zPredznakom(s.Q, 2)} kJ, W ${zPredznakom(s.W, 2)} kJ, sprememba U ${zPredznakom(s.U, 2)} kJ.`);
  };

  const narisiGraf = (s, p) => {
    const W = graf.clientWidth;
    const X = (V) => 36 + (V / 26) * (W - 36 - 12);
    const Y = (q) => H - 42 - (q / 11) * (H - 42 - 24);
    const krivulja = (k, doP) => {
      let d = "";
      for (let i = 0; i <= 120; i++) {
        const q = P1 * (doP / P1) ** (i / 120);
        d += `${i ? "L" : "M"}${r2(X(stanje(k, q).V))} ${r2(Y(q))}`;
      }
      return d;
    };
    let a = "";
    for (const q of [0, 2, 4, 6, 8, 10]) a += (q ? `<path class="mr" d="M${X(0)} ${r2(Y(q))}H${r2(X(26))}"/>` : "") + T(30, Y(q) + 4.5, q, "de mu");
    for (const V of [0, 5, 10, 15, 20, 25]) a += T(X(V), Y(0) + 17, V, "sr mu");
    a += `<path class="pas" d="${krivulja(pot, p)}V${Y(0)}H${r2(X(V1))}Z"/>`;
    a += `<path class="druga" d="${krivulja(pot === "izo" ? "adi" : "izo", 1)}"/><path class="druga" d="${krivulja(pot, 1)}"/><path class="kr" d="${krivulja(pot, p)}"/>`;
    a += `<path class="os" d="M${X(0)} ${Y(11)}V${Y(0)}H${r2(X(26))}"/>`;
    a += T(X(9.3), Y(3) - 6, "izoterma", pot === "izo" ? "ob k t-kr" : "ob mu") + T(X(3.1), Y(0) - 7, "adiabata", pot === "adi" ? "ob k t-kr" : "ob mu");
    a += T(X(V1) + 11, Y(10) + 1, "začetek: 298 K") + `<circle class="tocka" cx="${r2(X(V1))}" cy="${r2(Y(10))}" r="5"/><circle class="tocka" cx="${r2(X(s.V))}" cy="${r2(Y(p))}" r="8"/>`;
    a += T(8, 14, "p [bar]", "mu") + T(X(26), H - 6, "V [L]", "de mu");
    izrisi(graf, W, a);
    graf.setAttribute("aria-label", `Diagram p(V): ${pot === "izo" ? "izoterma" : "adiabata"} od 10 bar in 2,48 L do ${st(p, 1)} bar in ${st(s.V, 2)} L. Oddano delo ${st(abs(s.W), 2)} kJ.`);
  };

  const slika = () => {
    if (!valj.clientWidth) return;
    const p = P1 - drs.value / 10;
    const s = stanje(pot, p);
    narisiValj(s);
    narisiGraf(s, p);
    drs.setAttribute("aria-valuetext", `${st(p, 1)} bar`);
    m("p", `${st(p, 1)} bar`);
    m("t", `${st(s.T, 0)} K`);
    m("v", `${st(s.V, 2)} L`);
    el.querySelector(".stanje").textContent =
      p === P1
        ? "Začetek: plin še ni opravil dela."
        : pot === "izo"
          ? `Oddano delo ${st(-s.W, 2)} kJ v celoti plača toplota iz kopeli.`
          : `Oddano delo ${st(-s.W, 2)} kJ v celoti plača notranja energija: plin je hladnejši za ${st(T1 - s.T, 0)} K.`;
  };
  drs.addEventListener("input", slika);
  gumbi.forEach((g) =>
    g.addEventListener("click", () => {
      pot = g.dataset.pot;
      gumbi.forEach((x) => x.setAttribute("aria-pressed", String(x === g)));
      slika();
    })
  );

  let sir = 0;
  new ResizeObserver(() => {
    if (valj.clientWidth && valj.clientWidth !== sir) {
      sir = valj.clientWidth;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
