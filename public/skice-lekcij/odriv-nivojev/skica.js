// Interaktivna skica lekcije Perturbacijska teorija: dva nivoja z razmikom D (Δ), povezana z matričnim elementom w.
// Natančni premik je √(D²/4 + w²) − D/2, drugi red w²/D; pri D = 0 je premik w (prvi red degeneriranega nivoja).
const { sqrt, min, max, round, abs } = Math;
const NAJ_W = 4;
const NAJ_P = 5; // največja napoved in vrh grafa
const HITROST = 1; // meV na sekundo

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const premik = (D, w) => sqrt((D * D) / 4 + w * w) - D / 2;

export const SKICE = {};

SKICE.odriv = (root) => {
  const el = root.querySelector(".skica");
  const svgN = el.querySelector('[data-s="nivoja"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = el.querySelector(".rocaj");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 294;
  const Y0 = 154;
  const EY = 13; // točk na meV
  const L = 32;

  let D = 8;
  let cilj = 3; // izbrani w
  let w = 3; // prikazani w med vklapljanjem
  let napoved = true;
  let p = 0; // napovedani premik
  let premaknjen = false;
  let oddano = null; // { D, w, p } zadnje napovedi
  let anim = 0;
  let videno0 = false;
  const videni = new Set(); // že pokazani pari Δ;w: primerjava s polovičnim w pride šele za obema

  const Y = (e) => Y0 - EY * e;
  const stolpec = (W, i) => L + ((W - L - 4) * (i + 0.5)) / 4;
  /** Napoved velja le za vrednosti, pri katerih je bila oddana. */
  const veljavna = () => oddano && oddano.D === D && oddano.w === cilj;

  const narisiNivoja = () => {
    const W = svgN.clientWidth || 328;
    const pol = (W - L - 4) / 8 - 6;
    const x = [0, 1, 2, 3].map((i) => stolpec(W, i));
    const s = premik(D, w);
    const crta = (i, e, k) => `<path class="${k}" d="M${r1(x[i] - pol)} ${r1(Y(e))}H${r1(x[i] + pol)}"/>`;
    const par = (i, d, k) => crta(i, D / 2 + d, k) + crta(i, -D / 2 - d, k);
    const vrednost = (i, d, k = "") => T(x[i], Y(D / 2 + d) - 7, `+${st(d, 2)}`, `sr ob ${k}`) + T(x[i], Y(-D / 2 - d) + 17, `−${st(d, 2)}`, `sr ob ${k}`);
    let a = "";
    for (const e of [-8, -4, 0, 4, 8]) a += `<path class="mr" d="M${L} ${Y(e)}H${W - 4}"/>` + T(L - 6, Y(e) + 4.5, st(e, 0), "de mu");
    a += T(x[0], 16, "nemoteno", "sr mu") + par(0, 0, "nem");
    if (D >= 2) a += `<path class="os" d="M${r1(x[0])} ${r1(Y(D / 2) + 4)}V${r1(Y(-D / 2) - 4)}m-3.5 -6l3.5 6l3.5 -6M${r1(x[0] - 3.5)} ${r1(Y(D / 2) + 10)}l3.5 -6l3.5 6"/>` + T(x[0] + 8, Y0 + 4.5, "Δ", "k ob");
    a += D ? T(x[0], Y(D / 2) - 7, "E₂", "sr ob") + T(x[0], Y(-D / 2) + 17, "E₁", "sr ob") : T(x[0], Y(0) - 7, "E₁ = E₂", "sr ob");
    const zveza = (d) => [1, -1].map((z) => `<path class="vez" d="M${r1(x[0] + pol)} ${r1(Y((z * D) / 2))}L${r1(x[1] - pol)} ${r1(Y(z * (D / 2 + d)))}"/>`).join("");
    a += T(x[1], 16, "natančno", "sr k") + `<g class="pred navod">${T(x[1], Y0 + 5, "?", "sr k")}</g>`;
    a += `<g class="odg">${zveza(s)}${par(1, s, "nat")}${vrednost(1, s, "k")}</g>`;
    a += T(x[2], 16, D ? "drugi red" : "prvi red", "sr mu") + `<g class="pred navod">${T(x[2], Y0 + 5, "?", "sr k")}</g>`;
    const d2 = D ? (w * w) / D : w;
    if (D / 2 + d2 <= 9.2) a += `<g class="odg">${par(2, d2, "dva")}${vrednost(2, d2)}</g>`;
    else a += `<g class="odg">${[1, -1].map((z) => `<path class="os" d="M${r1(x[2])} ${r1(Y(z * 6))}V${r1(Y(z * 8))}m-4 ${z * 7}l4 ${-z * 7}l4 ${z * 7}"/>`).join("")}${T(x[2], Y(4.6), `+${st(d2, 1)}`, "sr ob")}${T(x[2], Y(-4.6) + 9, `−${st(d2, 1)}`, "sr ob")}</g>`;
    const q = napoved ? p : veljavna() ? oddano.p : null;
    if (q !== null) a += `<g class="navod">${T(x[3], 16, "napoved", "sr mu")}${par(3, q, "nap")}${napoved ? "" : vrednost(3, q)}</g>`;
    svgN.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgN.setAttribute("aria-label", `Nivoja brez motnje sta ${D ? `pri ${st(-D / 2, 2)} in ${st(D / 2, 2)}` : "oba pri 0"} meV.${napoved ? "" : ` Z motnjo sta pri ${st(-D / 2 - s, 2)} in ${st(D / 2 + s, 2)} meV.`}`);
    g("nivoja").innerHTML = a;
    // Ročaj ostane isti element: menja se le lega, sicer bi se poteg s prstom prekinil.
    rocaj.setAttribute("transform", `translate(${r1(x[3])} ${r1(Y(D / 2 + p))})`);
    rocaj.setAttribute("aria-valuenow", st(p, 1).replace(",", "."));
    rocaj.setAttribute("aria-valuetext", `premik ${st(p, 1)} meV`);
  };

  const narisiGraf = () => {
    const W = svgG.clientWidth || svgN.clientWidth || 328;
    const HG = 244;
    const X = (v) => 30 + ((W - 44) * v) / NAJ_W;
    const YG = (v) => 204 - 38 * v;
    const pot = (f, do_) => {
      let d = "";
      for (let i = 0; i <= 80; i++) {
        const v = (do_ * i) / 80;
        if (f(v) > NAJ_P) {
          // Krivulja zapusti sliko: zadnja točka je natanko na zgornjem robu.
          const rob = sqrt(NAJ_P * D);
          return `${d}L${r1(X(rob))} ${YG(NAJ_P)}`;
        }
        d += `${i ? "L" : "M"}${r1(X(v))} ${YG(f(v)).toFixed(1)}`;
      }
      return d;
    };
    const s = premik(D, w);
    const d2 = D ? (w * w) / D : w;
    // Med vklapljanjem se krivulji rišeta sproti, na koncu sta cel.
    const do_ = w < cilj ? max(w, 0.01) : NAJ_W;
    let a = "";
    for (let v = 0; v <= NAJ_P; v++) a += `<path class="mr" d="M${X(0)} ${YG(v)}H${r1(X(NAJ_W))}"/>` + T(X(0) - 8, YG(v) + 4.5, st(v, 0), "de mu");
    for (let v = 0; v <= NAJ_W; v++) a += `<path class="mr" d="M${r1(X(v))} ${YG(0)}V${YG(NAJ_P)}"/>` + T(X(v), YG(0) + 18, st(v, 0), "sr mu");
    a += T((X(0) + X(NAJ_W)) / 2, YG(0) + 36, "povezava w (meV)", "sr mu");
    if (videno0 && D) a += `<path class="ena navod" d="M${X(0)} ${YG(0)}L${r1(X(NAJ_W))} ${YG(NAJ_W)}"/>`;
    a += `<path class="nat" d="${pot((v) => premik(D, v), do_)}"/>`;
    if (D) a += `<path class="dva" d="${pot((v) => (v * v) / D, do_)}"/>`;
    if (D && d2 <= NAJ_P) a += `<circle class="pikad" cx="${r1(X(w))}" cy="${r1(YG(d2))}" r="5.5"/>`;
    a += `<circle class="pika" cx="${r1(X(w))}" cy="${r1(YG(s))}" r="6.5"/>`;
    if (veljavna()) a += `<circle class="krog navod" style="fill:none" cx="${r1(X(cilj))}" cy="${r1(YG(oddano.p))}" r="10"/>`;
    svgG.setAttribute("viewBox", `0 0 ${W} ${HG}`);
    svgG.setAttribute("aria-label", napoved ? "Graf premika" : `Graf premika v odvisnosti od povezave w. Pri w = ${st(w, 1)} je natančni premik ${st(s, 2)} meV${D ? `, drugi red da ${st(d2, 2)} meV` : ""}.`);
    g("graf").innerHTML = a;
  };

  const slika = () => {
    const s = premik(D, w);
    const wz = napoved ? cilj : w;
    m("D", `${st(D, 1)} meV`);
    m("D2", `${st(D, 1)} meV`);
    m("w", `${st(wz, 1)} meV`);
    m("nat", `${st(s, 2)} meV`);
    m("ime1", D ? "Prvi red" : "Prvi red (enaka nivoja)");
    m("ena", D ? "0" : `${st(w, 2)} meV`);
    m("dva", D ? `${st((w * w) / D, 2)} meV` : "deljenje z 0");
    m("raz", D ? st(w / D, 2) : "–");
    m("nap", D ? `${st((100 * s) / D, s / D < 1 ? 1 : 0)} %` : "–");
    m("mes", D || w ? `${st(50 * (1 - D / sqrt(D * D + 4 * w * w)), 1)} %` : "–");
    drs("D").value = D;
    drs("w").value = wz;
    drs("D").setAttribute("aria-valuetext", `${st(D, 1)} meV`);
    drs("w").setAttribute("aria-valuetext", `${st(wz, 1)} meV`);
    el.querySelector('[data-l="2"]').hidden = !D;
    el.querySelector('[data-l="1"]').hidden = !(videno0 && D);
    narisiNivoja();
    narisiGraf();
  };

  const konec = () => !anim && w === cilj;
  const povej = () => {
    let z;
    if (napoved) z = premaknjen ? `Tvoja napoved: premik za ${st(p, 1)} meV. Vklopi motnjo.` : "Povleci oranžni ročaj ali ga premakni s puščicama gor in dol.";
    else if (!konec()) z = anim ? "Povezava narašča …" : "Ustavljeno.";
    else if (!w) z = "Brez povezave ni premika.";
    else {
      const s = premik(D, w);
      z = `Zgornji nivo se dvigne za ${st(s, 2)} meV, spodnji se toliko zniža.`;
      if (veljavna()) {
        const o = oddano.p - s;
        const kako = abs(o) <= max(0.15, 0.1 * s) ? "Zelo blizu." : o > 0 ? "Previsoko." : "Prenizko.";
        z = `Tvoja napoved: ${st(oddano.p, 1)} meV. ${kako} ${z}`;
      }
    }
    el.querySelector(".stanje").textContent = z;
    gumb("vklopi").disabled = !premaknjen;
    gumb("pavza").textContent = anim ? "Ustavi" : w < cilj ? "Nadaljuj" : "Vklopi znova";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === `${D};${cilj}`));
    const vrsta = !D ? "enaka" : cilj > D / 2 ? "velika" : "mala";
    el.querySelector(".opazi").classList.toggle("vidno", !napoved && konec() && w > 0);
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("vidno", o.dataset.o === vrsta || (o.dataset.o === "pol" && cilj <= D / 4 && videni.has(`${D};${round(cilj * 20) / 10}`)));
  };
  const vse = () => {
    slika();
    povej();
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    w = cilj;
    if (!D) videno0 = true;
    videni.add(`${D};${cilj}`);
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches || !cilj) return koncaj();
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      if (prej) w = min(cilj, w + (HITROST * min(50, t - prej)) / 1000);
      prej = t;
      if (w >= cilj) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  const pokazi = () => el.querySelector('[data-k="slika"]').scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });

  const novaNapoved = () => {
    ustavi();
    napoved = true;
    premaknjen = false;
    oddano = null;
    p = 0;
    w = cilj;
    el.setAttribute("data-napoved", "");
    vse();
    pokazi();
  };

  gumb("vklopi").addEventListener("click", () => {
    napoved = false;
    oddano = { D, w: cilj, p };
    el.removeAttribute("data-napoved");
    w = 0;
    gumb("pavza").focus({ preventScroll: true });
    teci();
    pokazi();
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      return povej();
    }
    if (w === cilj) w = 0;
    teci();
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    novaNapoved();
    rocaj.focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      [D, cilj] = b.dataset.p.split(";").map(Number);
      novaNapoved();
    });
  drs("D").addEventListener("input", () => {
    D = +drs("D").value;
    if (!napoved) return koncaj();
    vse();
  });
  drs("w").addEventListener("input", () => {
    cilj = round(+drs("w").value * 10) / 10;
    if (!napoved) return koncaj();
    w = cilj;
    vse();
  });

  // Napoved: ročaj povlečeš ali premakneš s tipkami.
  const nastaviP = (v) => {
    p = min(NAJ_P, max(0, round(v * 10) / 10));
    premaknjen = true;
    vse();
  };
  let zamik = null;
  const energija = (e) => {
    const r = svgN.getBoundingClientRect();
    return (Y0 - ((e.clientY - r.top) * H) / r.height) / EY - D / 2;
  };
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    if (!napoved) return;
    zamik = energija(e) - p;
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (zamik !== null) nastaviP(energija(e) - zamik);
  });
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (zamik = null));
  rocaj.addEventListener("keydown", (e) => {
    const k = { ArrowUp: p + 0.1, ArrowRight: p + 0.1, ArrowDown: p - 0.1, ArrowLeft: p - 0.1, PageUp: p + 1, PageDown: p - 1, Home: 0, End: NAJ_P }[e.key];
    if (k === undefined) return;
    e.preventDefault();
    nastaviP(k);
  });

  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const s = svgN.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
