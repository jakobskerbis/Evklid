// Interaktivna skica lekcije o elektrokemiji: ista vodikova celica pod 1,23 V (gorivna) in nad 1,23 V (elektrolizer).
// Bilanca na mol H₂ pri 25 °C: elektrika zFU, toplota je razlika do 285,8 kJ. Smer reakcije določa predznak U − E°.
const { abs, min, round, sin, PI } = Math;
const ZF = (2 * 96485) / 1000; // kJ/mol na volt
const DG = 237.1; // kJ/mol, velikost
const DH = 285.8;
const E_REV = 1.23; // DG/ZF, zaokroženo na korak drsnika
const E_TN = 1.48; // DH/ZF, zaokroženo na korak drsnika

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
/** Vodoravna puščica od x1 do x2. */
const P = (x1, x2, y, k) => {
  const s = x2 > x1 ? -6 : 6;
  return `<path class="pus ${k}" d="M${r1(x1)} ${y}H${r1(x2)}m${s} -5L${r1(x2)} ${y}l${s} 5"/>`;
};
/** Valovita navpična puščica toplote od y1 do y2. */
const val = (x, y1, y2) => {
  const s = y2 > y1 ? 1 : -1;
  let d = `M${r1(x)} ${y1}`;
  for (let i = 1; i <= 16; i++) d += `L${r1(x + 3.5 * sin((i / 16) * 4 * PI))} ${r1(y1 + ((y2 - 5 * s - y1) * i) / 16)}`;
  return `<path class="pus top" d="${d}L${r1(x)} ${y2}M${r1(x - 5)} ${y2 - 6 * s}L${r1(x)} ${y2}L${r1(x + 5)} ${y2 - 6 * s}"/>`;
};

export const SKICE = {};

SKICE.napetost = (root) => {
  const el = root.querySelector(".skica");
  const [celica, bilanca] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button[data-u]")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const vstavi = (svg, a, h, opis) => {
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth} ${h}`);
    svg.setAttribute("height", h);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  // smer: −1 gorivna celica, 0 ravnotežje, 1 elektrolizer; toplota: −1 jo odda, 0 nič, 1 jo vzame
  const narisiCelico = (smer, toplota) => {
    const W = celica.clientWidth;
    const c = W / 2;
    const e = min(120, W * 0.25);
    const [L, D] = [c - e, c + e];
    const gor = smer < 0;
    let a = `<rect class="celica" x="${r1(L - 9)}" y="78" width="${r1(2 * e + 18)}" height="112" rx="6"/><rect class="membrana" x="${r1(c - 13)}" y="78" width="26" height="112"/>`;
    a += `<path class="zica" d="M${r1(L)} 78V36H${r1(D)}V78"/><rect class="naprava" x="${r1(c - 36)}" y="20" width="72" height="32" rx="6"/>`;
    a += T(c, 40.5, gor ? "breme" : smer ? "vir" : "brez toka", "sr k");
    for (const x of [L, D]) a += `<rect class="elektroda" x="${r1(x - 9)}" y="78" width="18" height="112" rx="3"/>`;
    a += T(L - 16, 72, "−", "de k") + T(D + 16, 72, "+", "k");
    if (smer) {
      const puscica = (x1, x2, y, k) => (gor ? P(x1, x2, y, k) : P(x2, x1, y, k)); // v gorivni celici od x1 do x2
      a += puscica(L + 6, c - 42, 60, "el") + puscica(c + 42, D - 6, 60, "el") + puscica(L + 20, D - 20, 140, "ion");
      a += T((L + c - 36) / 2, 27, "2 e⁻", "sr") + T((D + c + 36) / 2, 27, "2 e⁻", "sr");
      a += puscica(L - 48, L - 16, 112, "plin") + puscica(D + 48, D + 16, 112, "plin") + puscica(D + 16, D + 48, 166, "plin");
    }
    a += T(c, 125, "2 H⁺", "sr ob") + T(L - 32, 100, "H₂", "sr k") + T(D + 32, 100, "½ O₂", "sr k") + T(D + 32, 154, "H₂O", "sr k");
    a += T(L, 214, gor ? "anoda" : smer ? "katoda" : "negativni", "sr k") + T(D, 214, gor ? "katoda" : smer ? "anoda" : "pozitivni", "sr k");
    a += T(L, 231, gor ? "oksidacija" : smer ? "redukcija" : "pol", "sr mu") + T(D, 231, gor ? "redukcija" : smer ? "oksidacija" : "pol", "sr mu");
    if (toplota) for (const x of [-14, 0, 14]) a += toplota < 0 ? val(c + x, 198, 236) : val(c + x, 236, 198);
    a += T(c, 254, toplota < 0 ? "odda toploto" : toplota ? "vzame toploto" : "brez toplote", "sr k");
    a += T(L, 278, gor ? "H₂ →" : smer ? "2 H⁺ + 2 e⁻" : "H₂ ⇌", "sr") + T(L, 295, gor ? "2 H⁺ + 2 e⁻" : smer ? "→ H₂" : "2 H⁺ + 2 e⁻", "sr");
    a += T(D, 278, smer > 0 ? "H₂O →" : "½ O₂ + 2 H⁺ + 2 e⁻", "sr") + T(D, 295, gor ? "→ H₂O" : smer ? "½ O₂ + 2 H⁺ + 2 e⁻" : "⇌ H₂O", "sr");
    const opis = gor
      ? "Gorivna celica: na levi elektrodi, anodi, vodik oddaja elektrone; ti gredo skozi breme na desno katodo, ioni H⁺ gredo skozi membrano v desno. "
      : smer
        ? "Elektrolizer: vir potiska elektrone na levo elektrodo, katodo, kjer nastaja vodik; na desni anodi nastaja kisik, ioni H⁺ gredo skozi membrano v levo. "
        : "Ravnotežje: skozi celico ne teče tok. ";
    vstavi(celica, a, 304, opis + (toplota < 0 ? "Celica oddaja toploto." : toplota ? "Celica jemlje toploto iz okolice." : "Celica toplote ne oddaja in ne jemlje."));
  };

  const narisiBilanco = (w, q, smer, toplota) => {
    const W = bilanca.clientWidth;
    const X = (kJ) => 18 + (kJ / 400) * (W - 18 - 22);
    let a = `<rect class="delo" x="18" y="7" width="16" height="12"/>` + T(39, 18, smer < 0 ? "odda elektriko" : smer ? "prejme elektriko" : "elektrika");
    if (toplota) a += `<rect class="vrzel" x="${r1(W / 2 + 14)}" y="7" width="16" height="12" fill="url(#vc-crte)"/>` + T(W / 2 + 35, 18, toplota < 0 ? "odda toploto" : "vzame toploto");
    for (const v of [0, 100, 200, 300, 400]) a += `<path class="mr" d="M${r1(X(v))} 52V108"/>` + T(X(v), 124, v, "sr mu");
    a += `<rect class="delo" x="${X(0)}" y="54" width="${r1(X(w) - X(0))}" height="25"/>`;
    if (toplota) a += `<rect class="vrzel" x="${r1(X(min(w, DH)))}" y="82" width="${r1(abs(X(DH) - X(w)))}" height="22" fill="url(#vc-crte)"/>`;
    a += T(X(min(w, DG) / 2), 71, `${st(w, 0)} kJ`, "sr na");
    a += `<path class="meja crt" d="M${r1(X(DG))} 50V108"/><path class="meja" d="M${r1(X(DH))} 50V108"/>`;
    a += T(X(DG) + 3, 44, "1,23 V", "de") + T(X(DH) - 3, 44, "1,48 V", "k");
    a += `<path class="os" d="M${X(0)} 108H${r1(X(400))}"/>` + T(X(400) + 8, 143, "energija na mol vodika (kJ)", "de mu");
    vstavi(bilanca, a, 150, `Stolpec energije na mol vodika: elektrika ${st(w, 0)} kJ, toplota ${st(q, 0)} kJ. Črtkana meja pri 237 kJ ustreza 1,23 V, polna pri 286 kJ pa 1,48 V.`);
  };

  const stanje = (smer, toplota) => {
    if (smer < 0) return "Gorivna celica: 286 kJ iz reakcije se razdeli na elektriko in toploto. Nižja ko je napetost, več je toplote.";
    if (!smer) return "Ravnotežje: tok ne teče. Malo pod to napetostjo celica odda približno 49 kJ toplote na mol, malo nad njo jih toliko vzame.";
    if (toplota > 0) return "Elektrolizer se hladi: elektrika prinese manj kot 286 kJ, preostanek vzame iz okolice kot toploto.";
    if (!toplota) return "Termonevtralna napetost: elektrika prinese ravno 286 kJ. Celica se ne hladi in ne greje.";
    return "Elektrolizer se greje: elektrika prinese več kot 286 kJ, presežek celica odda kot toploto.";
  };

  const slika = () => {
    const U = round(+drs.value * 100) / 100;
    const smer = U < E_REV ? -1 : U > E_REV ? 1 : 0;
    // Pri obeh mejah ostane le zaokrožitev napetosti na 0,01 V, zato je toplota tam nič.
    const toplota = !smer || U === E_TN ? 0 : smer < 0 || U > E_TN ? -1 : 1;
    const w = ZF * U;
    const q = toplota ? abs(DH - w) : 0;
    m("U", `${st(U, 2)} V`);
    m("n", smer < 0 ? "gorivna celica" : smer ? "elektrolizer" : "ne deluje");
    m("w", smer ? `${smer < 0 ? "odda" : "prejme"} ${st(w, 0)} kJ` : "brez toka");
    m("q", toplota ? `${toplota < 0 ? "odda" : "vzame"} ${st(q, 0)} kJ` : smer ? "0 kJ" : "brez toka");
    m("i", smer ? `${st(100 * (smer < 0 ? w / DH : DH / w), 0)} %` : "–");
    drs.setAttribute("aria-valuetext", `${st(U, 2)} volta`);
    for (const g of gumbi) g.setAttribute("aria-pressed", +g.dataset.u === U);
    const s = stanje(smer, toplota);
    const p = el.querySelector(".stanje");
    if (p.textContent !== s) p.textContent = s;
    if (!celica.clientWidth) return;
    narisiCelico(smer, toplota);
    narisiBilanco(w, q, smer, toplota);
  };

  drs.addEventListener("input", slika);
  for (const g of gumbi)
    g.addEventListener("click", () => {
      drs.value = g.dataset.u;
      slika();
    });

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = celica.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
