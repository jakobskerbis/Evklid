// Interaktivna skica lekcije o linearnih enačbah višjega reda: realna ničla l in par a ± bi določijo enačbo tretjega
// reda in njen odziv z y(0) = y'(0) = 0, y''(0) = 6. Odziv je zapisan v bazi iz lekcije, zato je natančen.
const { exp, cos, sin, abs, min, max, round, cbrt, sqrt } = Math;
const Y2 = 6;
const E = 46; // enota ravnine v pikah
const RX = (x) => 222 + x * E;
const RY = (y) => 153 - y * E;
const TX = (t) => 34 + t * 27.4;
const TY = (y) => 116 - y * 46;

const st = (v) => (abs(v) < 0.005 ? 0 : v).toLocaleString("sl-SI", { maximumFractionDigits: 2, useGrouping: false }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const des = (v) => round(v * 10) / 10 || 0;
const omeji = (v, a, b) => min(b, max(a, v));
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const L = (n) => `<tspan class="i">λ</tspan><tspan dy="4" font-size="12">${n}</tspan>`;

/** Rešitev C1·e^(lt) + e^(at)·(…) za začetne vrednosti 0, 0, Y2; konstante iz sistema, rešenega na roke. */
export const odziv = (l, a, b) => {
  const d = a - l;
  if (b === 0 && d === 0) return (t) => (Y2 / 2) * t * t * exp(l * t);
  const c1 = Y2 / (d * d + b * b);
  // Iz y(0) = 0 in y'(0) = 0: koeficient pri kosinusu je −c1, pri sinusu c1·d/b (pri b = 0 pa pri t: c1·d).
  if (b === 0) return (t) => c1 * (exp(l * t) + exp(a * t) * (d * t - 1));
  return (t) => c1 * (exp(l * t) + exp(a * t) * ((d / b) * sin(b * t) - cos(b * t)));
};

const clen = (k, spredaj, sup) => {
  const f = k === 0 ? "" : `e<sup>${k === 1 ? "" : k === -1 ? "−" : st(k)}t</sup>`;
  return `${spredaj}${f}${sup ? (f ? " " : "") + sup : ""}` || "1";
};
const baza = (l, a, b) => {
  const [A, Lr] = [+a.toFixed(2), +l.toFixed(2)];
  if (b > 0) return [clen(Lr, ""), clen(A, "", `cos ${st(b)}t`), clen(A, "", `sin ${st(b)}t`)];
  if (a === l) return [clen(A, ""), clen(A, "t"), clen(A, "t²")];
  return [clen(Lr, ""), clen(A, ""), clen(A, "t")];
};
const zapisi = (k, ime) => (abs(k) < 0.005 ? "" : ` ${k < 0 ? "−" : "+"} ${abs(abs(k) - 1) < 0.005 ? "" : st(abs(k))}${ime}`);

export const SKICE = {};

SKICE.ravnina = (root) => {
  const el = root.querySelector(".skica");
  const rav = el.querySelector(".ravnina");
  const odz = el.querySelector(".odziv");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v);
  let l, a, b;

  let mreza = `<rect class="leva" x="8" y="6" width="${RX(0) - 8}" height="294"/>`;
  for (let x = -4; x <= 1; x++) if (x) mreza += `<path class="mr" d="M${RX(x)} 6V300"/>` + T(RX(x), RY(0) + 16, st(x), "sr mu");
  for (let y = -3; y <= 3; y++) if (y) mreza += `<path class="mr" d="M8 ${RY(y)}H312"/>` + T(311, RY(y) + 4.5, y === 1 ? "i" : y === -1 ? "−i" : `${st(y)}i`, "de mu ob");
  mreza += `<path class="os" d="M8 ${RY(0)}H312M${RX(0)} 6V300"/>` + T((8 + RX(0)) / 2, 317, "zamira", "sr") + T((RX(0) + 312) / 2, 317, "narašča", "sr");
  rav.innerHTML =
    mreza +
    `<g class="zr"><circle class="zrc" r="8"/><text class="ob" x="13" y="18">${L("3")}</text></g>` +
    `<g class="rocaj re" tabindex="0" role="slider" aria-label="Realna ničla" aria-valuemin="-4" aria-valuemax="1"><circle class="prijem" r="25"/><rect class="rea" x="-9" y="-9" width="18" height="18" rx="2"/><text class="ob sr" y="-15">${L("1")}</text></g>` +
    `<g class="rocaj pa" tabindex="0" role="slider" aria-label="Konjugirani par: levo in desno realni del, gor in dol imaginarni del" aria-valuemin="-3.5" aria-valuemax="1"><circle class="prijem" r="25"/><circle class="par" r="10"/><text class="ob" x="13" y="-10">${L("2")}</text></g>`;
  const [re, pa, zr] = [".re", ".pa", ".zr"].map((s) => rav.querySelector(s));

  let okvir = "";
  for (let y = -2; y <= 2; y++) okvir += `<path class="${y ? "mr" : "os"}" d="M${TX(0)} ${TY(y)}H${TX(10)}"/>` + T(28, TY(y) + 4.5, st(y), "de mu");
  for (let t = 0; t <= 10; t += 2) okvir += `<path class="mr" d="M${TX(t)} ${TY(2)}V${TY(-2)}"/>` + T(TX(t), TY(-2) + 17, st(t), "sr mu");
  okvir += T(TX(10), 243, "čas (ms)", "de") + T(8, 13, "y", "i");

  const slika = () => {
    re.setAttribute("transform", `translate(${r2(RX(l))} ${RY(0)})`);
    pa.setAttribute("transform", `translate(${r2(RX(a))} ${r2(RY(b))})`);
    zr.setAttribute("transform", `translate(${r2(RX(a))} ${r2(RY(-b))})`);
    re.setAttribute("aria-valuenow", r2(l));
    re.setAttribute("aria-valuetext", st(l));
    pa.setAttribute("aria-valuenow", r2(a));
    pa.setAttribute("aria-valuetext", b ? `${st(a)} plus minus ${st(b)} i` : `dvojna ničla ${st(a)}`);

    // Del krivulje zunaj okvira se odreže natanko na robu: rob je meja slike, ne vrednost odziva.
    const f = odziv(l, a, b);
    let d = "";
    let konec = null;
    for (let i = 0, y0 = f(0); i < 500; i++) {
      const y1 = f((i + 1) / 50);
      if (min(y0, y1) <= 2 && max(y0, y1) >= -2) {
        const tocka = (y) => {
          const rob = omeji(y, -2, 2);
          return `${r2(TX((i + (rob === y1 ? 1 : y1 === y0 ? 0 : (rob - y0) / (y1 - y0))) / 50))} ${r2(TY(rob))}`;
        };
        const od = tocka(y0);
        d += (od === konec ? "" : `M${od}`) + `L${(konec = tocka(y1))}`;
      }
      y0 = y1;
    }
    odz.innerHTML = okvir + `<path class="kr" d="${d}"/>`;

    const [ka, kb, kc] = [-(l + 2 * a), 2 * a * l + a * a + b * b, -l * (a * a + b * b)];
    m("e", `y‴${zapisi(ka, "y″")}${zapisi(kb, "y′")}${zapisi(kc, "y")} = 0`);
    m("b", baza(l, a, b).map((x) => `<span style="display:inline;color:inherit;font-size:inherit;white-space:nowrap">${x}</span>`).join(";&ensp;"));
    m("ab", st(ka * kb));
    m("c", st(kc));
    const naj = max(l, a);
    let s;
    if (naj < 0) s = "Vse ničle so levo od navpične osi: odziv zamre.";
    else if (naj > 0) s = `Vsaj ena ničla je desno od navpične osi: odziv narašča.${ka > 0 && kb > 0 && kc > 0 ? " Vsi koeficienti so pozitivni, a ab < c." : ""}`;
    else if (a === 0 && b === 0) s = "Večkratna ničla 0: zaradi faktorja t odziv narašča, čeprav nobena ničla ni desno.";
    else if (l === 0) s = a === 0 ? "Ničla 0 in par na osi: odziv niha in ne zamre." : "Ničla 0 da stalen člen: odziv se ustali, vendar ne pri 0.";
    else s = "Par je na navpični osi: nihanje ne zamre in ne narašča.";
    if (b === 0 && naj !== 0) s += a === l ? " Ničla je trojna: v bazi sta faktorja t in t²." : " Par je dvojna ničla: v bazi je faktor t.";
    el.querySelector(".stanje").textContent = s;
    odz.setAttribute("aria-label", `Odziv od 0 do 10 ms. ${s}`);
  };

  const nastavi = (nl, na, nb) => {
    l = nl;
    a = na;
    b = nb;
    slika();
  };
  const oznaci = (g) => gumbi.forEach((x) => (x.classList.toggle("gl", x === g), x.setAttribute("aria-pressed", x === g)));
  const zanka = (K) => {
    const k = cbrt(K);
    nastavi(-1 - k, K === 8 ? 0 : k / 2 - 1, (sqrt(3) / 2) * k);
  };
  gumbi.forEach((g) => g.addEventListener("click", () => (oznaci(g), zanka(+g.dataset.k))));

  const premakni = (kaj, x, y) => {
    oznaci(null);
    if (kaj === re) nastavi(omeji(des(x), -4, 1), des(a), des(b));
    else nastavi(des(l), omeji(des(x), -3.5, 1), omeji(des(y), 0, 3));
  };
  for (const g of [re, pa]) {
    let zamik = null;
    const kje = (e) => {
      const p = new DOMPoint(e.clientX, e.clientY).matrixTransform(rav.getScreenCTM().inverse());
      return [(p.x - RX(0)) / E, (RY(0) - p.y) / E];
    };
    g.addEventListener("pointerdown", (e) => {
      const [x, y] = kje(e);
      zamik = g === re ? [l - x, 0] : [a - x, b - y];
      g.setPointerCapture(e.pointerId);
    });
    g.addEventListener("pointermove", (e) => {
      if (!zamik) return;
      const [x, y] = kje(e);
      premakni(g, x + zamik[0], y + zamik[1]);
    });
    for (const d of ["pointerup", "pointercancel"]) g.addEventListener(d, () => (zamik = null));
    g.addEventListener("keydown", (e) => {
      const k = { ArrowLeft: [-0.1, 0], ArrowRight: [0.1, 0], ArrowUp: [0, 0.1], ArrowDown: [0, -0.1] }[e.key];
      if (!k) return;
      e.preventDefault();
      if (g === re) premakni(re, l + k[0] + k[1], 0);
      else premakni(pa, a + k[0], b + k[1]);
    });
  }
  oznaci(gumbi[0]);
  zanka(1);
};
