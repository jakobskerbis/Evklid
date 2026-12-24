// Interaktivna skica lekcije o drugem zakonu: stroj med dvema rezervoarjema iz 1 kWh toplote odda izbrano delo.
// Privzeti temperaturi in obe ponudbi so iz uvodne naloge (90 °C, 15 °C; 0,30 in 0,12 kWh dela).
const { abs, min } = Math;
const QH = 1; // kWh
const KJ = 3600; // kJ v 1 kWh
const PONUDBE = { A: 0.3, B: 0.12 };

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const P = (x, y, w, h, k, vec = "") => `<rect x="${r2(x)}" y="${r2(y)}" width="${r2(w)}" height="${r2(h)}" class="${k}"${vec}/>`;
const CRTE = ' fill="url(#ts-crte)"';

export const SKICE = {};

SKICE.stroj = (root) => {
  const el = root.querySelector(".skica");
  const [tok, ent] = el.querySelectorAll(".oder svg");
  const d = Object.fromEntries([...el.querySelectorAll("input")].map((x) => [x.dataset.d, x]));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let w = PONUDBE.B;

  const meja = () => 1 - (+d.c.value + 273.15) / (+d.h.value + 273.15);

  const slika = () => {
    const th = +d.h.value + 273.15;
    const tc = +d.c.value + 273.15;
    const lim = meja();
    const naMeji = abs(w - lim) < 1e-9;
    const ne = !naMeji && w > lim;
    const sh = (QH * KJ) / th;
    const sc = ((QH - w) * KJ) / tc;
    const dS = naMeji ? 0 : sc - sh;
    const izg = naMeji ? 0 : lim - w; // enako T_C · ΔS / 3600
    const nujno = QH - lim;

    // Tok energije: 110 px = 1 kWh.
    const W = tok.clientWidth;
    if (!W) return;
    const S = 110;
    const x0 = 14 + (min(W, 440) < W ? (W - 440) / 2 : 0);
    const xt = x0 + S + 14;
    let a = P(x0 - 6, 4, min(W, 440) - 16, 28, "topla", ' rx="6"') + T(x0 + 4, 23, `vroči rezervoar: ${st(th, 2)} K`, "k");
    a += P(x0, 32, S, 52, "topla") + T(xt, 55, "prejeta toplota") + T(xt, 72, `${st(QH, 3)} kWh`, "k");
    const wy = 121;
    if (w > 0) {
      const h = w * S;
      const xs = x0 + S + 6;
      a += `<path class="delo" d="M${xs} ${r2(wy - h / 2)}H${xs + 38}V${r2(wy - h / 2 - 5)}L${xs + 60} ${wy}L${xs + 38} ${r2(wy + h / 2 + 5)}V${r2(wy + h / 2)}H${xs}Z"/>`;
    }
    a += T(x0 + S + 72, wy - 4, "oddano delo") + T(x0 + S + 72, wy + 13, `${st(w, 3)} kWh`, "k");
    const oddano = (QH - w) * S;
    a += P(x0, 158, min(oddano, nujno * S), 56, "hladna");
    if (ne) a += P(x0 + oddano, 158, (nujno - (QH - w)) * S, 56, "manj");
    else if (izg > 0) a += P(x0 + nujno * S, 158, izg * S, 56, "izg", CRTE);
    a += P(x0 - 6, 84, S + 12, 74, `stroj${ne ? " ne" : ""}`, ' rx="10"');
    a += T(x0 + S / 2, wy + 5, ne ? "NI MOGOČE" : naMeji ? "reverzibilen" : "stroj", `sr k${ne ? " t-ne" : ""}`);
    a += T(xt, 179, `${ne ? "mora oddati" : "nujno odda"} ${st(nujno, 3)} kWh`);
    a += T(xt, 200, ne ? `odda le ${st(QH - w, 3)} kWh` : naMeji ? "izgubljenega dela ni" : `izgubljeno ${st(izg, 3)} kWh`, ne || !naMeji ? "k t-ne" : "k");
    a += P(x0 - 6, 214, min(W, 440) - 16, 28, "hladna", ' rx="6"') + T(x0 + 4, 233, `hladni rezervoar: ${st(tc, 2)} K`, "k");
    tok.setAttribute("viewBox", `0 0 ${W} 246`);
    tok.setAttribute("height", 246);
    tok.innerHTML = a;

    const We = ent.clientWidth;
    const X = (s) => 14 + (s / 14) * (We - 28);
    let b = T(14, 16, `vroči izgubi ${st(sh, 2)}`) + P(14, 22, X(sh) - 14, 24, "topla");
    b += T(14, 70, `hladni dobi ${st(sc, 2)}`) + P(14, 76, X(min(sh, sc)) - 14, 24, "hladna");
    if (ne) b += P(X(sc), 76, X(sh) - X(sc), 24, "manj");
    else if (dS > 0) b += P(X(sh), 76, X(sc) - X(sh), 24, "izg", CRTE);
    b += `<path class="meja" d="M${r2(X(sh))} 20V48M${r2(X(sh))} 74V106"/>`;
    const nap = naMeji ? "razlike ni" : ne ? `manjka ${st(-dS, 2)}` : `nastalo ${st(dS, 2)}`;
    b += T(min(X(sh) + 6, We - 100), 122, nap, naMeji ? "k" : "k t-ne");
    ent.setAttribute("viewBox", `0 0 ${We} 130`);
    ent.setAttribute("height", 130);
    ent.innerHTML = b;

    tok.setAttribute("aria-label", `Stroj med ${st(th, 2)} K in ${st(tc, 2)} K prejme 1 kWh toplote in odda ${st(w, 3)} kWh dela.${ne ? " Tak stroj ni mogoč." : ""}`);
    ent.setAttribute("aria-label", `Vroči rezervoar izgubi ${st(sh, 2)}, hladni dobi ${st(sc, 2)} kJ/K entropije: ${nap}.`);
    const hc = `${d.h.value} °C`;
    const cc = `${d.c.value} °C`;
    d.w.setAttribute("aria-valuetext", `${st(w, 3)} kWh${naMeji ? ", Carnotova meja" : ne ? ", ni mogoče" : ""}`);
    d.h.setAttribute("aria-valuetext", hc);
    d.c.setAttribute("aria-valuetext", cc);
    m("w", `${st(w, 3)} kWh`);
    m("h", hc);
    m("c", cc);
    m("e", st(w / QH, 3));
    m("m", st(lim, 3));
    m("s", `${dS > 0 ? "+" : ""}${st(dS, 2)} kJ/K`);
    m("i", ne ? "stroj ni mogoč" : `${st(izg, 3)} kWh = ${st(izg * KJ, 0)} kJ`);
    el.querySelector(".stanje").textContent = ne
      ? `Ni mogoče: skupna entropija bi se zmanjšala za ${st(-dS, 2)} kJ/K. Hladni rezervoar dobi premalo toplote.`
      : naMeji
        ? "Meja: skupna entropija se ne spremeni, stroj je reverzibilen. Več dela pri teh temperaturah ne da noben stroj."
        : `Mogoče, vendar nastane ${st(dS, 2)} kJ/K entropije. Najboljši stroj bi dal še ${st(izg, 3)} kWh dela več.`;
  };

  d.w.addEventListener("input", () => {
    // Meja ni na lestvici drsnika: najbližja lega pomeni natanko mejo.
    const v = +d.w.value;
    w = abs(v - meja()) <= 0.0025 ? meja() : v;
    slika();
  });
  d.h.addEventListener("input", slika);
  d.c.addEventListener("input", slika);
  el.querySelectorAll("button[data-g]").forEach((g) =>
    g.addEventListener("click", () => {
      w = PONUDBE[g.dataset.g];
      d.w.value = w;
      d.h.value = 90;
      d.c.value = 15;
      slika();
    }),
  );

  let sir = 0;
  new ResizeObserver(() => {
    const s = tok.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
