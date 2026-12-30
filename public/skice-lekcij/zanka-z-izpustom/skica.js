// Interaktivna skica lekcije o snovnih bilancah: zanka za sintezo amonijaka z reciklom in izpustom (Primer 3).
// Stanje sta tokova argona a in dušika b na vstopu v reaktor (kmol/h); en korak je en obhod plina po zanki.
const { abs, min, max, round, floor } = Math;
const SVEZ_AR = 1;
const SVEZ_N2 = 24.75;
const X = 0.25; // pretvorba dušika v enem prehodu
const PMAX = 20;
const TEK = 100; // obhodov po vsaki spremembi izpusta
const OKNO = 300;

// Za ločevanjem ostanejo argon, 3/4 dušika in trikrat toliko vodika: S = a + 4(1 − X)b.
const plin = ({ a, b }) => a + 4 * (1 - X) * b;
const obhod = (z, P) => {
  const vrne = 1 - P / plin(z);
  return { a: SVEZ_AR + vrne * z.a, b: SVEZ_N2 + vrne * (1 - X) * z.b };
};
// Ustaljeno stanje Primera 3: pri izpustu 8 kmol/h je v njem 7 kmol/h reaktantov, zato je b = (24,75 − 7/4)/X.
const zacetno = () => {
  const b = (SVEZ_N2 - 7 / 4) / X;
  return { a: (0.125 / 0.875) * 4 * (1 - X) * b, b };
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const PUSCICA = { d: "-9 -4.5v9z", l: "9 -4.5v9z", n: "-4.5 -9h9z", g: "-4.5 9h9z" };
const ost = (x, y, smer) => `<path class="ost" d="M${r1(x)} ${r1(y)}l${PUSCICA[smer]}"/>`;

export const SKICE = {};

SKICE.amonijak = (root) => {
  const el = root.querySelector(".skica");
  const svgs = [...el.querySelectorAll(".oder svg")];
  const drs = el.querySelector("input");
  const stanjeEl = el.querySelector(".stanje");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 290;
  const YZ = 226; // višina zapornice

  let z, t, sled, zasuki, cilj, anim, cakaj, P;
  const ponastavi = () => {
    z = zacetno();
    t = 0;
    sled = [[-40, 12.5], [0, 12.5]];
    zasuki = [];
    cilj = 0;
    P = 8;
  };

  // Zapornica leži desno od roba x0 + odprtje; širina odprtine je sorazmerna z izpustom.
  const zapornica = (W) => ({ x0: 72, s: min(130, W - 226) });

  const shema = () => {
    const W = svgs[0].clientWidth;
    const S = plin(z);
    const R = S - P;
    const w = min(52, R * 0.085);
    const wa = max(1.5, (w * z.a) / S);
    const xm = 36;
    const vrzel = (W - 300) / 4;
    const xr = 66 + vrzel;
    const xl = xr + 68 + 28 + vrzel;
    const xs = xl + 41;
    const yb = 164;
    const { x0, s } = zapornica(W);
    const xz = x0 + (P / PMAX) * s;
    const pot = `M${r1(xs)} 104V${yb}H${xm}V92`;
    let a = `<path class="plin" stroke-width="${r1(w)}" d="${pot}"/>`;
    a += `<path class="plinp" d="M${x0} ${yb}H${x0 + s}V${YZ}H${x0}Z"/>`;
    a += `<path class="argon" stroke-width="${r1(wa)}" d="${pot}"/>`;
    // Pod zapornico: izpust z istim deležem argona kot v reciklu.
    if (P > 0) {
      const sir = xz - x0;
      a += `<rect class="plinp" x="${x0}" y="${YZ}" width="${r1(sir)}" height="36"/><rect class="argonp" x="${x0}" y="${YZ}" width="${r1((sir * z.a) / S)}" height="36"/>`;
      a += ost(x0 + sir / 2, 277, "n");
    }
    a += `<path class="stena" d="M${x0} ${r1(yb + w / 2)}V264M${r1(x0 + s)} ${r1(yb + w / 2)}V${YZ}"/><path class="zapora" d="M${r1(xz)} ${YZ}H${r1(x0 + s + 8)}"/>`;
    a += `<path class="tok" d="M${xm} 24V62M${xm + 9} 72H${r1(xr - 8)}M${r1(xr + 68)} 72H${r1(xl - 8)}M${r1(xl + 82)} 72H${W - 12}"/>`;
    a += ost(xm, 65, "n") + ost(xm, 81, "g") + ost(xr, 72, "d") + ost(xl, 72, "d") + ost(W - 5, 72, "d");
    a += `<circle class="skatla" cx="${xm}" cy="72" r="9"/><rect class="skatla" x="${r1(xr)}" y="42" width="68" height="60" rx="6"/><rect class="skatla" x="${r1(xl)}" y="42" width="82" height="62" rx="6"/>`;
    a += T(xr + 34, 76.5, "reaktor", "sr") + T(xs, 76.5, "ločevanje", "sr");
    a += T(8, 17, "svež plin: 100 kmol/h") + T(W - 5, 34, `NH₃: ${st(2 * X * z.b, 1)}`, "de k");
    a += T(xm + w / 2 + 8, yb - w / 2 - 8, `recikel: ${st(R, 0)}`, "k ob");
    a += T(x0 + s + 16, 250, `izpust: ${st(P, 0)}`, "k") + T(x0 + s + 16, 268, `argon: ${st((P * z.a) / S, 2)}`);
    a += `<circle class="rocaj" cx="${r1(xz)}" cy="${YZ}" r="13"/><path class="puscica" d="M${r1(xz - 3)} ${YZ - 4}l-4 4 4 4M${r1(xz + 3)} ${YZ - 4}l4 4-4 4"/>`;
    const g = svgs[0];
    g.setAttribute("viewBox", `0 0 ${W} ${H}`);
    g.setAttribute("height", H);
    g.setAttribute("aria-label", `Shema zanke, tokovi v kmol/h: svež plin 100, recikel ${st(R, 0)}, izpust ${st(P, 0)}, amonijak ${st(2 * X * z.b, 1)}.`);
    g.innerHTML = a;
  };

  const graf = () => {
    const W = svgs[1].clientWidth;
    const L = 40;
    const D = 16;
    const od = max(-40, t - OKNO);
    const do_ = od + OKNO + 40;
    const vrh = max(...sled.filter((q) => q[0] >= od).map((q) => q[1])) > 57 ? 100 : 60;
    const Xt = (x) => L + ((x - od) / (do_ - od)) * (W - L - D);
    const Y = (v) => 244 - (v / vrh) * 204;
    let a = "";
    for (let v = 0; v <= vrh; v += 20) a += `<path class="mr" d="M${L} ${r1(Y(v))}H${W - D}"/>` + T(L - 6, Y(v) + 4.5, v, "de mu");
    for (let x = max(0, floor((od + 99) / 100) * 100); x <= do_; x += 100) a += `<path class="mr" d="M${r1(Xt(x))} 40V244"/>` + (Xt(x) < W - 12 ? T(Xt(x), 261, st(x, 0), "sr") : "");
    let zadnji = -1e9;
    for (const [x, p] of zasuki) {
      if (x < od) continue;
      a += `<path class="zasuk" d="M${r1(Xt(x))} 34V244"/>`;
      if (x - zadnji < 80 && zadnji > -1e9) continue;
      a += T(min(Xt(x) + 4, W - 62), 32, `izpust ${p}`, "mu ob");
      zadnji = x;
    }
    if (P > 0 && 100 / P <= vrh) a += `<path class="cilj" d="M${L} ${r1(Y(100 / P))}H${W - D}"/>`;
    const v = sled.filter((q) => q[0] >= od);
    a += `<path class="krivulja" d="M${v.map((q) => `${r1(Xt(q[0]))} ${r1(Y(q[1]))}`).join("L")}"/>`;
    const [xk, yk] = sled.at(-1);
    a += `<circle class="tocka" cx="${r1(Xt(xk))}" cy="${r1(Y(yk))}" r="6.5"/>`;
    // Napis je na tisti strani ciljne črte, s katere krivulja ne prihaja; ob osi ostane nad črto.
    if (P > 0 && 100 / P <= vrh) {
      const yc = Y(100 / P);
      const pod = 100 / P > vrh * 0.8 || (yk - 100 / P > 0.01 && yc < 228);
      a += T(W - D, pod ? min(yc + 18, 241) : yc - 8, `ustaljeno: ${st(100 / P, 1)} %`, "de ob");
    }
    a += T(6, 15, "argon (%)", "mu") + T(W - D, 281, "število obhodov", "de mu");
    const g = svgs[1];
    g.setAttribute("viewBox", `0 0 ${W} ${H}`);
    g.setAttribute("height", H);
    g.setAttribute("aria-label", `Delež argona v reciklu po ${st(t, 0)} obhodih je ${st(yk, 1)} %.`);
    g.innerHTML = a;
  };

  const besedilo = (odteka) => {
    if (P === 0) return "Izpust je zaprt. Argon priteka, odteka pa ne: v zanki se kopiči in se nikoli ne ustali.";
    if (P === 1) return "Za ravnovesje bi moral biti izpust iz samega argona. Odteče ga premalo, zato se ne ustali.";
    if (abs(odteka - 1) < 0.005) return "Ustaljeno: argona odteče toliko, kot ga priteče.";
    if (abs(odteka - 1) < 0.05) return "Skoraj ustaljeno: argona odteče skoraj toliko, kot ga priteče.";
    return odteka < 1 ? "Argona odteče manj, kot ga priteče, zato se še kopiči." : "Argona odteče več, kot ga priteče, zato se zanka čisti.";
  };

  const slika = () => {
    const S = plin(z);
    m("P", `${P} kmol/h`);
    m("y", `${st((100 * z.a) / S, 1)} %`);
    m("ar", `${st((P * z.a) / S, 2)} kmol/h`);
    m("R", `${st(S - P, 0)} kmol/h`);
    m("X", `${st((100 * X * z.b) / SVEZ_N2, 1)} %`);
    drs.setAttribute("aria-valuetext", `${P} kilomolov na uro`);
    if (!svgs[0].clientWidth) return;
    shema();
    graf();
  };
  // Živo območje se spremeni šele, ko se potek ustavi, da ga bralnik zaslona ne bere sproti.
  const povej = () => (stanjeEl.textContent = besedilo((P * z.a) / plin(z)));

  const korak = () => {
    z = obhod(z, P);
    t++;
    sled.push([t, (100 * z.a) / plin(z)]);
  };
  const ustavi = () => {
    cancelAnimationFrame(anim);
    clearTimeout(cakaj);
    anim = 0;
  };
  const teci = () => {
    ustavi();
    if (P !== (zasuki.at(-1)?.[1] ?? 8)) zasuki.push([t, P]);
    cilj = t + TEK;
    if (mirno.matches) {
      while (t < cilj) korak();
      slika();
      povej();
      return;
    }
    const t0 = t;
    let zac = 0;
    const okvir = (cas) => {
      zac ||= cas;
      const do_ = min(cilj, t0 + round(((cas - zac) / 2500) * TEK));
      while (t < do_) korak();
      slika();
      if (t < cilj) anim = requestAnimationFrame(okvir);
      else povej();
    };
    anim = requestAnimationFrame(okvir);
  };
  const nastavi = (p) => {
    p = min(PMAX, max(0, round(p)));
    if (p === P) return;
    P = p;
    drs.value = p;
    ustavi();
    slika();
    povej();
    if (vlece === null) cakaj = setTimeout(teci, 350);
  };

  let vlece = null; // odmik prsta od roba zapornice, da ta ob prijemu ne skoči
  drs.addEventListener("input", () => nastavi(+drs.value));
  el.querySelector("[data-p]").addEventListener("click", () => nastavi(0));
  el.querySelector("[data-naprej]").addEventListener("click", teci);
  el.querySelector("[data-znova]").addEventListener("click", () => {
    ustavi();
    ponastavi();
    drs.value = 8;
    slika();
    povej();
  });

  const svg = svgs[0];
  const PRIJEM = 26;
  const polozaj = (e) => {
    const r = svg.getBoundingClientRect();
    const { x0, s } = zapornica(r.width);
    return { x: e.clientX - r.left, y: e.clientY - r.top, xz: x0 + (P / PMAX) * s, x0, s };
  };
  const obRocaju = (q) => abs(q.x - q.xz) <= PRIJEM && abs(q.y - YZ) <= PRIJEM;
  // Na ročaju prst premika zapornico, drugod po sliki navpični poteg pomika stran (touch-action: pan-y).
  svg.addEventListener("touchstart", (e) => obRocaju(polozaj(e.touches[0])) && e.preventDefault(), { passive: false });
  svg.addEventListener("pointerdown", (e) => {
    const q = polozaj(e);
    if (!obRocaju(q)) return;
    ustavi();
    vlece = q.x - q.xz;
    svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => {
    if (vlece === null) return;
    const q = polozaj(e);
    nastavi(((q.x - vlece - q.x0) / q.s) * PMAX);
  });
  for (const k of ["pointerup", "pointercancel"])
    svg.addEventListener(k, () => {
      if (vlece === null) return;
      vlece = null;
      if (P !== (zasuki.at(-1)?.[1] ?? 8)) teci();
    });

  ponastavi();
  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgs[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
