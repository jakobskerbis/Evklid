// Interaktivna skica lekcije o alkoholih, etrih in aminih: lij ločnik, v katerem pH vodne plasti določa, kje je snov.
// Račun je isti kot v izreku o ekstrakciji: f = 1/(1 + 10^(pKa − pH)) za bazo, D = P·f, delež v etru D/(D + 1).
const SNOVI = {
  amin: { P: 80, pk: 9.7, znak: -1, ime: "Amin", tozilnik: "amina", atom: "N", nab: "N⁺", nen: "R–NH₂, nenabit", nabit: "R–NH₃⁺, nabit" },
  fenol: { P: 40, pk: 10, znak: 1, ime: "Fenol", tozilnik: "fenola", atom: "O", nab: "O⁻", nen: "C₆H₅–OH, nenabit", nabit: "C₆H₅–O⁻, nabit" },
};
// Oddaljenost preklopa (D = 1) od pKa: f = 1/P.
const odmik = (s) => Math.log10(s.P - 1);
const N = 20;
const PH = [1, 13];

const racun = (s, ph) => {
  const f = 1 / (1 + 10 ** (s.znak * (ph - s.pk)));
  const D = s.P * f;
  return { f, D, eter: D / (D + 1) };
};

const n = (v) => +v.toFixed(2);
const sl = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
const odst = (v) => {
  const p = 100 * v;
  if (p < 0.1) return "pod 0,1 %";
  if (p > 99.9) return "nad 99,9 %";
  return `${sl(p, p < 1 ? 2 : 1)} %`;
};
const NAD = { "-": "⁻", 0: "⁰", 1: "¹", 2: "²", 3: "³", 4: "⁴", 5: "⁵", 6: "⁶", 7: "⁷", 8: "⁸", 9: "⁹" };
const stevilo = (v) => {
  if (v >= 0.01) return sl(v, v < 1 ? 3 : v < 10 ? 2 : 1);
  const [m, e] = v.toExponential(1).split("e");
  return `${m.replace(".", ",")} · 10${[...String(+e)].map((c) => NAD[c]).join("")}`;
};
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

// Lij: valj, ki se spodaj zoži do pipe. Vse mere so od sredine lija in od vrha slike.
const L = { r: 112, vrh: 52, gladina: 66, meja: 164, dno: 178, pipa: 278 };
const sirina = (y) => (y <= L.dno ? L.r : L.r - ((L.r - 11) * (y - L.dno)) / (L.pipa - L.dno));

// Mesta za delce v mreži z rahlim zamikom; vsak delec ima v vsaki plasti svoje stalno mesto.
const vrsta = (y, st, z = 1) => {
  const k = sirina(y + 11) - 16;
  return Array.from({ length: st }, (_, i) => [n(-k + (2 * k * i) / (st - 1) + z * (((i * 7 + y) % 5) - 2)), y + z * (((i * 3 + y) % 5) - 2)]);
};
const ETER = [vrsta(82, 8), vrsta(105, 7), vrsta(128, 8), vrsta(149, 7)].flat();
const VODA = [vrsta(180, 8, 0.3), vrsta(203, 6, 0.3), vrsta(226, 4, 0.3), vrsta(248, 2, 0.3)].flat();
const NECI = ETER.filter((_, i) => i % 3 === 1);
const ETER_S = ETER.filter((_, i) => i % 3 !== 1);
// Vrstni red, v katerem delci prehajajo, je premešan, da se plast ne prazni od enega roba.
const RED = Array.from({ length: N }, (_, i) => (i * 7) % N);

const delec = (a) => `<circle r="10"/><text y="4.2">${a}</text>`;

export const SKICE = {};

SKICE.ph = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let kljuc = "amin";
  let W = 0;
  let siroko = false;

  const lij = () => {
    const { r, vrh, gladina, meja, dno, pipa } = L;
    let a = `<path class="eter" d="M${-r} ${gladina}H${r}V${meja}H${-r}Z"/><path class="voda" d="M${-r} ${meja}H${r}V${dno}L11 ${pipa}H-11L${-r} ${dno}Z"/>`;
    a += `<path class="meja" d="M${-r} ${meja}H${r}"/>`;
    a += `<path class="steklo" d="M-15 14V32C-15 42 ${-r} 38 ${-r} ${vrh + 14}V${dno}L-11 ${pipa}V322H11V${pipa}L${r} ${dno}V${vrh + 14}C${r} 38 15 42 15 32V14"/>`;
    a += `<rect class="kov" x="-19" y="6" width="38" height="11" rx="3"/><rect class="kov" x="-24" y="288" width="48" height="11" rx="4"/>`;
    return a;
  };

  // Graf: odstotek v etru in nenabiti delež v vodi proti pH.
  const graf = (g, s, ph, v) => {
    const X = (p) => g.x + ((p - PH[0]) / (PH[1] - PH[0])) * g.w;
    const Y = (d) => g.y + (1 - d) * g.h;
    let a = "";
    for (const d of [0, 0.5, 1]) a += `<path class="mr" d="M${g.x} ${n(Y(d))}H${n(g.x + g.w)}"/>` + T(g.x - 6, Y(d) + 4, `${100 * d}`, "de mu");
    a += T(g.x - 30, g.y - 26, "Delež v %", "mu");
    for (let p = 1; p <= 13; p += 2) a += T(X(p), g.y + g.h + 18, p, "sr mu");
    a += T(g.x + g.w, g.y + g.h + 36, "pH vode", "de mu");
    const krivulja = (k) => {
      let d = "";
      for (let p = PH[0]; p <= PH[1] + 0.01; p += 0.1) d += `${d ? "L" : "M"}${n(X(p))} ${n(Y(racun(s, p)[k]))}`;
      return d;
    };
    a += `<path class="pka" d="M${n(X(s.pk))} ${g.y - 6}V${g.y + g.h}"/>` + T(X(s.pk), g.y - 11, "pKₐ", "sr k");
    a += `<path class="k-f" d="${krivulja("f")}"/><path class="k-eter" d="${krivulja("eter")}"/>`;
    const pol = s.pk + s.znak * odmik(s);
    a += `<path class="raz" d="M${n(X(pol))} ${n(Y(0.5))}H${n(X(s.pk))}M${n(X(pol))} ${n(Y(0.5) - 5)}v10M${n(X(s.pk))} ${n(Y(0.5) - 5)}v10"/>`;
    a += T((X(pol) + X(s.pk)) / 2, Y(0.5) - 8, sl(odmik(s), 1), "sr k ob");
    a += `<path class="zdaj" d="M${n(X(ph))} ${g.y}V${g.y + g.h}"/><circle cx="${n(X(ph))}" cy="${n(Y(v.f))}" r="4.5" class="t-f"/><circle cx="${n(X(ph))}" cy="${n(Y(v.eter))}" r="6" class="t-eter"/>`;
    return a;
  };

  const postavi = () => {
    siroko = W >= 560;
    const cx = siroko ? 170 : W / 2;
    const H = siroko ? 336 : 570;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    let a = `<g transform="translate(${n(cx)} 0)">${lij()}`;
    a += NECI.map(([x, y]) => `<path class="neci" transform="translate(${x} ${y})" d="M0-8L8 0L0 8L-8 0Z"/>`).join("");
    a += Array.from({ length: N }, () => '<g class="mol"></g>').join("") + "</g>";
    // Imeni plasti ob liju (na ozkem zaslonu je ob valju okoli 45 px, ob zoženju več).
    a += T(cx - L.r - 8, 112, "eter", "de k") + T(cx - sirina(218) - 10, 218, "voda", "de k");
    a += '<g class="graf"></g>';
    svg.innerHTML = a;
  };

  const slika = () => {
    if (!W) return;
    const s = SNOVI[kljuc];
    const ph = +drs.value;
    const v = racun(s, ph);
    const vEtru = Math.round(N * v.eter);
    const vodaNen = Math.round(N * (1 - v.eter) * v.f);
    let vVodi = 0;
    [...svg.querySelectorAll(".mol")].forEach((g, i) => {
      const mesto = RED[i];
      const eter = mesto < vEtru;
      const nen = eter || vVodi++ < vodaNen;
      const [x, y] = eter ? ETER_S[i] : VODA[i];
      g.style.transform = `translate(${x}px,${y}px)`;
      g.setAttribute("class", `mol ${nen ? "nen" : "nab"}`);
      g.innerHTML = delec(nen ? s.atom : s.nab);
    });
    svg.querySelector(".graf").innerHTML = graf(siroko ? { x: 350, y: 62, w: W - 370, h: 200 } : { x: 46, y: 382, w: W - 66, h: 140 }, s, ph, v);

    const lik = (k, t) => `<span><svg class="il" viewBox="-13 -12 26 24" style="height:24px" aria-hidden="true">${k}</svg>${t}</span>`;
    el.querySelector(".legenda").innerHTML =
      lik(`<g class="mol nen">${delec(s.atom)}</g>`, s.nen) +
      lik(`<g class="mol nab">${delec(s.nab)}</g>`, s.nabit) +
      lik('<path class="neci" d="M0-8L8 0L0 8L-8 0Z"/>', "etrska nečistoča") +
      lik('<path class="k-eter" d="M-13 0H13"/>', `${s.ime.toLowerCase()} v etru`) +
      lik('<path class="k-f" d="M-13 0H13"/>', "nenabiti delež v vodi");

    const phT = sl(ph, 1);
    el.querySelector('[data-o="ph"]').textContent = phT;
    drs.setAttribute("aria-valuetext", `pH ${phT}, ${s.ime.toLowerCase()} v etru ${odst(v.eter)}`);
    el.querySelectorAll("[data-s]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.s === kljuc));
    m("f", odst(v.f));
    m("d", stevilo(v.D));
    m("ime", `${s.ime} v etru`);
    m("e", odst(v.eter));
    svg.setAttribute("aria-label", `Lij ločnik z etrom zgoraj in vodo spodaj pri pH ${phT}. ${s.ime} v etru: ${odst(v.eter)}. V vodi je nenabitega ${odst(v.f)}. Nečistoča je v etru. Graf ob liju kaže, da se ${s.ime.toLowerCase()} preseli pri pH ${sl(s.pk + s.znak * odmik(s), 1)}.`);

    const smer = kljuc === "amin" ? "pod" : "nad";
    let t;
    if (v.eter < 0.01) t = kljuc === "amin" ? "Praktično ves amin je nabit in ostane v vodi, nečistoča pa v etru. To je kislo spiranje iz Primera 3: plasti ločiš in amin je rešen nečistoče." : "Praktično ves fenol je v vodi.";
    else if (Math.abs(v.eter - 0.5) < 0.06) t = `Preklop: polovica ${s.tozilnik} je v etru, čeprav je v vodi nenabitega le ${odst(v.f)}. Od pKₐ smo oddaljeni približno ${sl(odmik(s), 1)} enote (${smer} njim).`;
    else if (v.eter < 0.1) t = kljuc === "amin" ? `V eter prehaja prvih ${odst(v.eter)} amina. Spiraj pri nižjem pH, da ga ne izgubiš.` : `Fenol je kot fenoksid v vodi, etrska nečistoča ostane v etru. Tako ju ločiš z NaOH.`;
    else if (v.eter > 0.9) t = kljuc === "amin" ? "Amin je v etru, a v isti plasti je tudi nečistoča. Ta pH deluje šele, ko smo nečistočo odstranili s kislim spiranjem." : "Fenol je skoraj ves v etru, skupaj z nečistočo. Iz etra ga spraviš šele z močno bazo.";
    else t = `V vodi je nenabitega ${odst(v.f)} ${s.tozilnik}, v etru pa ga je že ${odst(v.eter)}. Pri tem pH se snov razdeli med plasti, zato ločba ni čista.`;
    el.querySelector(".stanje").textContent = t;
  };

  drs.addEventListener("input", slika);
  el.querySelectorAll("[data-s]").forEach((b) =>
    b.addEventListener("click", () => {
      kljuc = b.dataset.s;
      slika();
    }),
  );
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    postavi();
    slika();
  }).observe(svg.parentNode);
};
