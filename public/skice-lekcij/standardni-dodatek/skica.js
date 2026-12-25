// Interaktivna skica lekcije o elektroanaliznih metodah: fluorid v zobni pasti z umeritvene premice in s standardnim
// dodatkom. Podatki so iz rešenega primera 3; koncentracije so v mol/L, prostornine v mL, napetosti v mV.
const { log10, abs, max, min, round } = Math;
const S = -58.5;
const VX = 50;
const CS = 0.02;
/** Koncentracija vzorca iz spremembe napetosti po dodatku V mL standarda. */
const izDodatka = (dE, V) => (CS * V) / (10 ** (dE / S) * (VX + V) - VX);
const CX = izDodatka(-31.9, 1);
const E0 = 100; // izbrana napetost vzorca pri nepremaknjeni konstanti
const MG_KG = (0.1 * 19 * 1000) / 0.0002; // mol/L → mg fluorida na kg paste (0,2000 g v 100,0 mL)
const DODATKI = [0.05, 0.1, 0.2, 0.3, 0.5, 0.7, 1, 1.5, 2, 3, 5];
const poDodatku = (V) => (CX * VX + CS * V) / (VX + V);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const naDeset = (v) => st(round(v / 10) * 10, 0);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.dodatek = (root) => {
  const el = root.querySelector(".skica");
  const [graf, lestvica] = el.querySelectorAll(".oder svg");
  const drsK = el.querySelector('[data-v="K"]');
  const drsV = el.querySelector('[data-v="V"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const vstavi = (svg, a, h, opis) => {
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth} ${h}`);
    svg.setAttribute("height", h);
    svg.setAttribute("aria-label", opis);
    svg.innerHTML = a;
  };

  const narisiGraf = (dK, c2, cUm) => {
    const W = graf.clientWidth;
    const H = 290;
    const X = (c) => 38 + ((log10(c) + 4.3) / 1.8) * (W - 38 - 14);
    const Y = (E) => H - 42 - (E / 145) * (H - 42 - 30);
    const E = (c) => E0 + S * log10(c / CX);
    const [cL, cD] = [10 ** -4.3, 10 ** -2.5];
    let a = "";
    for (const v of [0, 50, 100]) a += `<path class="mr" d="M38 ${r1(Y(v))}H${W - 14}"/>` + T(32, Y(v) + 4.5, v, "de mu");
    for (const [c, s] of [[1e-4, "10⁻⁴"], [1e-3, "10⁻³"]]) a += `<path class="mr" d="M${r1(X(c))} ${r1(Y(0))}V30"/>` + T(X(c), Y(0) + 17, s, "sr mu");
    a += `<path class="os" d="M38 30V${r1(Y(0))}H${W - 14}"/>` + T(6, 18, "E (mV)", "mu") + T(W - 14, H - 6, "koncentracija F⁻ (mol/L)", "de mu");
    const crta = (k, d) => `<path class="${k}" d="M${r1(X(cL))} ${r1(Y(E(cL) + d))}L${r1(X(cD))} ${r1(Y(E(cD) + d))}"/>`;
    if (dK) a += crta("jutro", 0);
    a += crta("zdaj", dK);
    const [e1, e2] = [E0 + dK, E(c2) + dK];
    if (dK) a += `<path class="branje" d="M${r1(X(CX))} ${r1(Y(e1))}H${r1(X(cUm))}V${r1(Y(0))}"/>`;
    const x2 = r1(X(c2));
    a += `<path class="pom" d="M${r1(X(CX))} ${r1(Y(e1))}H${x2}"/><path class="krak" d="M${x2} ${r1(Y(e1))}V${r1(Y(e2))}"/>`;
    a += T(x2 + 8, Y((e1 + e2) / 2) - (e1 - e2 < 14 ? 14 : 0) + 4, "ΔE", "k ob");
    a += `<circle class="t-sd" cx="${r1(X(CX))}" cy="${r1(Y(e1))}" r="6.5"/><circle class="t-sd" cx="${x2}" cy="${r1(Y(e2))}" r="6.5"/>`;
    a += (x2 - X(CX) < 26 ? T(X(CX) - 4, Y(e1) - 12, "1", "sr k ob") : T(X(CX) - 10, Y(e1) + 20, "1", "de k ob")) + T(x2 - 9, Y(e2) + 18, "2", "de k ob");
    if (dK) a += `<path class="t-um" d="M${r1(X(cUm))} ${r1(Y(e1) - 7)}l7 7l-7 7l-7 -7Z"/>`;
    a += `<path class="zdaj" d="M${W - 150} 13h22"/>` + T(W - 122, 18, "elektroda zdaj");
    if (dK) a += `<path class="jutro" d="M${W - 150} 31h22"/>` + T(W - 122, 36, "umeritev zjutraj", "ob");
    vstavi(graf, a, H, `Napetost proti logaritmu koncentracije fluorida. Točka 1 pred dodatkom je pri ${st(e1, 0)} mV, točka 2 po dodatku pri ${st(e2, 1)} mV.${dK ? ` Z jutranje premice bi pri ${st(e1, 0)} mV odčitali napačno koncentracijo.` : ""}`);
  };

  const narisiLestvico = (um, sd) => {
    const W = lestvica.clientWidth;
    const X = (v) => 18 + ((v - 900) / 1400) * (W - 40);
    let a = `<path class="dekl" d="M${r1(X(1450))} 22V36M${r1(X(1450))} 56V94M${r1(X(1450))} 112V148"/>` + T(X(1450), 15, "deklaracija 1450", "sr mu");
    for (const v of [1000, 1400, 1800, 2200]) a += `<path class="os" d="M${r1(X(v))} 148v5"/>` + T(X(v), 168, v, "sr mu");
    a += `<path class="os" d="M18 148H${W - 22}"/>` + T(W - 14, 185, "fluorid (mg/kg), črta: ±1 mV", "de mu");
    const vrsta = (y, ime, [lo, x, hi], k) =>
      T(18, y - 14, ime, "ob") +
      `<path class="r-${k}" d="M${r1(X(max(900, lo)))} ${y}H${r1(X(min(2300, hi)))}"/>` +
      (k === "um" ? `<path class="t-um" d="M${r1(X(x))} ${y - 9}l9 9l-9 9l-9 -9Z"/>` : `<circle class="t-sd" cx="${r1(X(x))}" cy="${y}" r="8"/>`);
    a += vrsta(66, "z umeritvene premice", um, "um") + vrsta(122, "s standardnim dodatkom", sd, "sd");
    vstavi(lestvica, a, 190, `Z umeritvene premice ${naDeset(um[1])} mg/kg, s standardnim dodatkom od ${naDeset(sd[0])} do ${naDeset(sd[2])} mg/kg.`);
  };

  const stanje = (dK, dE, odst) => {
    const premik = dK
      ? `Umeritvena premica zdaj kaže ${dK > 0 ? "premalo" : "preveč"} fluorida, standardnega dodatka pa premik ne pokvari. `
      : "Konstanta se ni premaknila, zato se metodi ujemata. ";
    if (dE < 15) return premik + `ΔE je majhna: napaka 1 mV pomeni do ${odst} %.`;
    return premik + (odst < 5 ? `Napaka 1 mV pomeni približno ${odst} %, večji dodatek skoraj ne pomaga več.` : `Napaka 1 mV pomeni do ${odst} %.`);
  };

  const slika = () => {
    const dK = +drsK.value;
    const V = DODATKI[+drsV.value];
    const c2 = poDodatku(V);
    const dE = S * log10(c2 / CX);
    // Odčitek s premice, ki je bila umerjena pred premikom konstante.
    const cUm = CX * 10 ** (dK / S);
    const um = [cUm * 10 ** (1 / S), cUm, cUm * 10 ** (-1 / S)].map((c) => c * MG_KG);
    const sd = [izDodatka(dE - 1, V), CX, izDodatka(dE + 1, V)].map((c) => c * MG_KG);
    m("K", dK ? `${dK > 0 ? "+" : ""}${st(dK, 0)} mV` : "0 mV");
    m("V", `${st(V, 2)} mL`);
    m("dE", `${st(dE, 1)} mV`);
    m("um", `${naDeset(um[1])} mg/kg`);
    m("sd", `${naDeset(sd[1])} mg/kg`);
    m("ob", `${naDeset(sd[0])} do ${naDeset(sd[2])}`);
    drsK.setAttribute("aria-valuetext", `${st(dK, 0)} milivoltov`);
    drsV.setAttribute("aria-valuetext", `${st(V, 2)} mililitra`);
    const s = stanje(dK, abs(dE), round(100 * (sd[2] / sd[1] - 1)));
    const p = el.querySelector(".stanje");
    if (p.textContent !== s) p.textContent = s;
    if (!graf.clientWidth) return;
    narisiGraf(dK, c2, cUm);
    narisiLestvico(um, sd);
  };

  drsK.addEventListener("input", slika);
  drsV.addEventListener("input", slika);

  slika();
  let sir = 0;
  new ResizeObserver(() => {
    const w = graf.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
