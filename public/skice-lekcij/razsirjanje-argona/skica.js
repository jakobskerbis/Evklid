// Interaktivna skica lekcije o prvem zakonu: izotermno razširjanje 1 mol argona pri 298 K z 10 na 1 bar v n stopnicah
// s stalnim zunanjim tlakom in stiskanje nazaj po istih stopnicah. Delo je v kJ, tlak v barih, prostornina v litrih.
const { log, round, min, max } = Math;
const NRT = 8.314 * 0.298; // kJ
const PV = NRT * 10; // bar · L
const PA = 10;
const PB = 1;
const N = [1, 2, 3, 4, 5, 10, 30, 100, 1000];
const ROCNO = 5; // do toliko stopnic tlake nastavlja učenec
const RAZMIK = 0.6; // najmanjša razlika zaporednih tlakov (bar)
const W_REV = NRT * log(PA / PB);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

const enakaRazmerja = (n) => Array.from({ length: n - 1 }, (_, i) => PA * (PB / PA) ** ((i + 1) / n));
// Prvi poskus so enaki koraki tlaka, da ima učenec kaj izboljšati; pri dveh stopnicah vmesni tlak iz lekcije.
const zacetni = (n) => (n === 2 ? [4] : n <= ROCNO ? Array.from({ length: n - 1 }, (_, i) => round(10 * (PA - ((PA - PB) * (i + 1)) / n)) / 10) : enakaRazmerja(n));
/** Zunanji tlaki vseh stopnic → oddano delo pri razširjanju in prejeto delo pri vrnitvi. */
export const delo = (tlaki) => {
  let oddano = 0;
  let vrnitev = 0;
  for (let i = 1; i < tlaki.length; i++) {
    oddano += NRT * (1 - tlaki[i] / tlaki[i - 1]);
    vrnitev += NRT * (tlaki[i - 1] / tlaki[i] - 1);
  }
  return { oddano, vrnitev };
};

/**
 * Vmesni tlaki po spremembi števila stopnic. Izbrana enaka razmerja ostanejo; tudi sicer dodana stopnica nikoli ne
 * pokaže manj oddanega ali več vloženega dela kot prej: če bi ga privzeti tlaki, začnemo z enakimi razmerji.
 */
export const noviTlaki = (p, n, razmerja) => {
  if (razmerja) return enakaRazmerja(n);
  const novi = zacetni(n);
  const [a, b] = [p, novi].map((t) => delo([PA, ...t, PB]));
  return n > p.length + 1 && (b.oddano < a.oddano || b.vrnitev > a.vrnitev) ? enakaRazmerja(n) : novi;
};

export const SKICE = {};

SKICE.stopnice = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const [slikaG, rocajiG] = svg.querySelectorAll("g[data-g]");
  const drs = el.querySelector("input");
  const gumb = (g) => el.querySelector(`button[data-g="${g}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  let n = 2;
  let p = zacetni(n);
  let razmerja = false; // učenec je izbral enaka razmerja in tlakov potem ni premikal
  let nazaj = false;

  const H = 300;
  const X = (v) => 32 + (v / 26) * (svg.clientWidth - 32 - 14);
  const Y = (b) => H - 38 - (b / 10.6) * (H - 38 - 22);

  const slika = () => {
    if (!svg.clientWidth) return;
    const t = [PA, ...p, PB];
    const { oddano, vrnitev } = delo(t);
    const v = t.map((x) => PV / x);
    const desno = X(26);
    let a = "";
    for (const y of [0, 2, 4, 6, 8, 10]) a += `<path class="mr" d="M${X(0)} ${r2(Y(y))}H${r2(desno)}"/>` + T(26, Y(y) + 4.5, y, "de mu");
    let tja = `M${r2(X(v[0]))} ${r2(Y(PA))}`;
    let sem = tja;
    for (let i = 1; i < t.length; i++) {
      tja += `V${r2(Y(t[i]))}H${r2(X(v[i]))}`;
      sem += `H${r2(X(v[i]))}V${r2(Y(t[i]))}`;
    }
    a += `<path class="delo" d="${tja}V${Y(0)}H${r2(X(v[0]))}Z"/>`;
    if (nazaj) {
      let vec = "";
      for (let i = 1; i < t.length; i++) vec += `M${r2(X(v[i - 1]))} ${r2(Y(t[i - 1]))}H${r2(X(v[i]))}V${r2(Y(t[i]))}H${r2(X(v[i - 1]))}Z`;
      a += `<path class="vec" fill="url(#ra-crte)" d="${vec}"/>`;
    }
    let izo = "";
    for (let i = 0; i <= 120; i++) {
      const x = v[0] + ((v[v.length - 1] - v[0]) * i) / 120;
      izo += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(PV / x))}`;
    }
    a += `<path class="izo" d="${izo}"/><path class="pot" d="${tja}"/>`;
    if (nazaj) a += `<path class="nazaj" d="${sem}"/>`;
    a += `<path class="os" d="M${X(0)} ${Y(0)}H${r2(desno)}M${X(0)} ${Y(0)}V${Y(10.6)}"/>`;
    for (const x of [0, 5, 10, 15, 20, 25]) a += T(X(x), Y(0) + 16, x, "sr");
    a += T(6, 13, "tlak (bar)", "mu") + T(desno, H - 5, "prostornina (L)", "de mu");
    // Napisa se umakneta krogu, ki pride tik do njiju.
    const krogi = n > 1 && n <= ROCNO;
    if (!krogi || p[0] < 8.7) a += T(X(v[0]) + 7, Y(PA) - 6, "začetek", "ob");
    if (!krogi || X(PV / p[n - 2]) + 48 < X(v[n]) - 32) a += T(X(v[n]) + 6, Y(PB) - 9, "konec", "de ob");
    if (!nazaj) a += T(X(11), Y(PV / 11) - 14, "izoterma: tlak plina", "ob");
    svg.setAttribute("viewBox", `0 0 ${svg.clientWidth} ${H}`);
    svg.setAttribute("height", H);
    slikaG.innerHTML = a;

    [...rocajiG.children].forEach((g, i) => {
      g.setAttribute("transform", `translate(${r2(X(PV / p[i]))} ${r2(Y(p[i]))})`);
      g.setAttribute("aria-valuemin", st((p[i + 1] ?? PB) + RAZMIK, 1).replace(",", "."));
      g.setAttribute("aria-valuemax", st((p[i - 1] ?? PA) - RAZMIK, 1).replace(",", "."));
      g.setAttribute("aria-valuenow", p[i].toFixed(1));
      g.setAttribute("aria-valuetext", `${st(p[i], 1)} bar, plin se razširi do ${st(PV / p[i], 1)} litra`);
      g.querySelector("text").textContent = st(p[i], 1);
    });

    const o = r2(oddano);
    const w = r2(vrnitev);
    m("n", st(n, 0));
    m("o", `${st(o, 2)} kJ`);
    m("v", `${st(w, 2)} kJ`);
    m("r", `${st(w - o, 2)} kJ`);
    m("w", `${st(W_REV, 2)} kJ`);
    drs.setAttribute("aria-valuetext", `${n}`);
    const najvec = delo([PA, ...enakaRazmerja(n), PB]).oddano;
    gumb("razmerja").disabled = n === 1 || n > ROCNO;
    el.querySelector(".stanje").textContent =
      n === 1
        ? "Zunanji tlak je ves čas 1 bar. Za vrnitev v enem koraku ga moraš dvigniti na 10 bar, zato vložiš desetkrat toliko dela."
        : n > ROCNO
          ? `Tlaki so v enakih razmerjih. Do reverzibilnega dela pri razširjanju manjka ${W_REV - oddano < 0.01 ? "manj kot 0,01" : st(r2(W_REV) - o, 2)} kJ.`
          : oddano > 0.998 * najvec
            ? `Pri n = ${n} boljše izbire skoraj ni: razmerja zaporednih tlakov so približno enaka. Več dela dajo le dodatne stopnice.`
            : `Pri n = ${n} lahko dobiš več dela. ${n === 2 ? "Premakni krog" : "Premakni kroge"} tako, da bo osenčena ploščina večja.`;
  };

  const nastavi = (i, tlak) => {
    const zg = (p[i - 1] ?? PA) - RAZMIK;
    const sp = (p[i + 1] ?? PB) + RAZMIK;
    razmerja = false;
    p[i] = min(zg, max(sp, round(tlak * 10) / 10));
    slika();
  };

  const rocaji = () => {
    rocajiG.innerHTML =
      n > ROCNO
        ? ""
        : p
            .map((_, i) => `<g class="prijem" tabindex="0" role="slider" aria-orientation="vertical" aria-label="${i + 1}. zunanji tlak v barih"><circle r="22" fill="transparent"/><circle class="krog" r="12"/><path class="pus" d="M-3.5 -2.5L0 -6L3.5 -2.5M-3.5 2.5L0 6L3.5 2.5"/><text x="17" y="-5" class="k ob"></text></g>`)
            .join("");
  };

  const tlakPri = (e) => {
    const r = svg.getBoundingClientRect();
    const k = svg.clientWidth / r.width;
    return { x: (e.clientX - r.left) * k, y: (e.clientY - r.top) * k };
  };
  let vlece = null;
  // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
  rocajiG.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocajiG.addEventListener("pointerdown", (e) => {
    if (!e.target.closest(".prijem") || vlece) return;
    // Prijemne ploskve sosednjih krogov se lahko prekrivajo: velja najbližji.
    const q = tlakPri(e);
    const d = p.map((t) => (X(PV / t) - q.x) ** 2 + (Y(t) - q.y) ** 2);
    const i = d.indexOf(min(...d));
    vlece = { id: e.pointerId, i, dy: Y(p[i]) - q.y };
    rocajiG.setPointerCapture(e.pointerId);
    rocajiG.children[i].focus({ preventScroll: true });
    e.preventDefault();
  });
  rocajiG.addEventListener("pointermove", (e) => {
    if (vlece?.id !== e.pointerId) return;
    nastavi(vlece.i, ((Y(0) - tlakPri(e).y - vlece.dy) / (Y(0) - Y(10))) * 10);
  });
  const spusti = (e) => vlece?.id === e.pointerId && (vlece = null);
  rocajiG.addEventListener("pointerup", spusti);
  rocajiG.addEventListener("pointercancel", spusti);
  rocajiG.addEventListener("keydown", (e) => {
    const i = [...rocajiG.children].indexOf(e.target.closest(".prijem"));
    // Desno po izotermi pomeni nižji tlak, zato krog sledi smeri puščice.
    const k = { ArrowUp: 0.1, ArrowLeft: 0.1, ArrowDown: -0.1, ArrowRight: -0.1, PageUp: 1, PageDown: -1, Home: -10, End: 10 }[e.key];
    if (i < 0 || !k) return;
    e.preventDefault();
    nastavi(i, p[i] + k);
  });

  drs.addEventListener("input", () => {
    n = N[+drs.value];
    p = noviTlaki(p, n, razmerja);
    rocaji();
    slika();
  });
  gumb("razmerja").addEventListener("click", () => {
    razmerja = true;
    p = enakaRazmerja(n);
    slika();
  });
  gumb("nazaj").addEventListener("click", () => {
    nazaj = !nazaj;
    gumb("nazaj").setAttribute("aria-pressed", nazaj);
    slika();
  });

  rocaji();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
