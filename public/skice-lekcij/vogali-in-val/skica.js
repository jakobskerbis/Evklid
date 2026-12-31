// Interaktivna skica lekcije o parcialnih diferencialnih enačbah: isti začetni profil v toplotni in valovni enačbi.
// Dolžina je 1. Toplota: Fourierova vrsta s točnimi koeficienti odsekoma linearnega profila. Struna, spuščena iz
// mirovanja: d'Alembert z liho (u = 0) ali sodo (u_x = 0) razširitvijo profila čez konca, zato se vogali ne zgladijo.
const { PI, sin, cos, exp, abs, min, max, round, floor } = Math;
const M = 240; // odsekov profila
const CLENOV = 120;
const KONEC_T = 0.2; // at/L²
const KONEC_V = 2; // ct/L, en nihajni čas strune
const TRAJA = 12; // s
const S_TISK = 0.1; // trenutek, ki ga pokaže tisk
const PREMIK = 1 / 8; // en pritisk pri zmanjšanem gibanju
const PROFILI = {
  trikotnik: [[0, 0], [0.3, 0.9], [1, 0]],
  trapez: [[0, 0], [0.25, 0.8], [0.6, 0.8], [1, 0]],
  val: [[0, 0], [0.25, 0.8], [0.65, -0.8], [1, 0]],
};
const IME = { trikotnik: "trikotnik", trapez: "trapez", val: "vrh in dolina", "": "tvoj" };

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const izTock = (t) =>
  Array.from({ length: M + 1 }, (_, i) => {
    const x = i / M;
    const j = min(t.length - 2, max(0, t.findIndex((q) => q[0] >= x) - 1));
    const [[x1, y1], [x2, y2]] = [t[j], t[j + 1]];
    return y1 + ((y2 - y1) * (x - x1)) / (x2 - x1);
  });

/** Profil brez vogalov: povsod enak. (Pri u = 0 je to le ničla, ker konca sicer spustimo na nič.) */
export const jeRaven = (f) => max(...f) - min(...f) < 1e-9;
const VOGALI = { ostanejo: "ostanejo", pocasi: "počasi izginejo", takoj: "izginejo takoj" };
/** Besedilo ob koncu časa; izbira = oddana napoved ali null. */
export const izid = (raven, izbira) => {
  if (raven) return "Profil je raven, zato vogalov ni: palica in struna ostaneta ves čas enaki.";
  const z = "Palica: vogali so izginili takoj. Struna: ostali so in začetni profil je spet tu.";
  if (!izbira) return z;
  const a = izbira.topl === "takoj";
  const b = izbira.val === "ostanejo";
  return `${z} Tvoja napoved: v palici ${VOGALI[izbira.topl]}, na struni ${VOGALI[izbira.val]}. ${a && b ? "Drži oboje." : a ? "Drži za palico, za struno ne." : b ? "Drži za struno, za palico ne." : "Ne drži nobena od obeh."}`;
};

export const SKICE = {};

SKICE.profil = (root) => {
  const el = root.querySelector(".skica");
  const platna = [...el.querySelectorAll(".oder svg")];
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = el.querySelector('[data-d="s"]');
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 200;
  const YS = 92;
  const EY = 78;
  const L = 34;
  const D = 12;

  let napoved = true;
  let ime = "trikotnik";
  let risba = izTock(PROFILI.trikotnik); // narisane vrednosti, še brez robnega pogoja
  let prost = false;
  let s = 0; // delež prikazanega časa
  let anim = 0;
  let pavza = false;
  let ocena = false;
  const izbira = { topl: "", val: "" };
  let f = [];
  let koef = [];

  const pripravi = () => {
    f = [...risba];
    // Hladna ali pritrjena konca: narisani profil na zadnjih desetih odsekih spustimo na nič.
    if (!prost) for (const [k, z] of [[0, 1], [M, -1]]) if (f[k]) for (let i = 0; i < 10; i++) f[k + z * i] = (f[k + z * 10] * i) / 10;
    const nag = Array.from({ length: M }, (_, i) => (f[i + 1] - f[i]) * M);
    koef = Array.from({ length: CLENOV + 1 }, (_, n) => {
      if (!n) return prost ? f.reduce((v, y, i) => v + (i && i < M ? y : y / 2), 0) / M : 0;
      const k = n * PI;
      // Dvakratna integracija po delih: ostanejo skoki naklona (in pri kosinusih naklona na koncih).
      let v = prost ? nag[M - 1] * cos(k) - nag[0] : 0;
      for (let i = 1; i < M; i++) v -= (nag[i] - nag[i - 1]) * (prost ? cos : sin)((k * i) / M);
      return (2 * v) / (k * k);
    });
  };
  const toplota = (x, t) => {
    if (t < 1e-5) return profil(x);
    let v = koef[0];
    for (let n = 1; n <= CLENOV; n++) {
      const e = exp(-((n * PI) ** 2) * t);
      if (e < 1e-9) break;
      v += koef[n] * e * (prost ? cos : sin)(n * PI * x);
    }
    return v;
  };
  const profil = (x) => {
    const i = min(M - 1, floor(x * M));
    return f[i] + (f[i + 1] - f[i]) * (x * M - i);
  };
  const razsirjen = (x) => {
    const y = x - 2 * floor(x / 2);
    return y <= 1 ? profil(y) : (prost ? 1 : -1) * profil(2 - y);
  };
  const struna = (x, p) => (razsirjen(x - p) + razsirjen(x + p)) / 2;
  const vInterval = (x) => {
    const y = x - 2 * floor(x / 2);
    return y <= 1 ? y : 2 - y;
  };

  const narisi = (k, svg, u, krogi) => {
    const W = svg.clientWidth;
    const X = (x) => L + x * (W - L - D);
    const Y = (y) => YS - EY * y;
    const pot = (h, n) => {
      let d = "";
      for (let i = 0; i <= n; i++) d += `${i ? "L" : "M"}${r1(X(i / n))} ${Y(h(i / n)).toFixed(1)}`;
      return d;
    };
    const krog = ([x, y]) => `<circle class="vogal" cx="${r1(X(x))}" cy="${r1(Y(y))}" r="8"/>`;
    let a = "";
    for (const y of [-1, 0, 1]) a += `<path class="mr" d="M${L} ${r1(Y(y))}H${W - D}"/>` + T(L - 11, Y(y) + 4.5, st(y, 0), "de mu");
    a += T(X(0), Y(-1) + 19, "0", "sr mu") + T(X(1), Y(-1) + 19, "1", "sr mu") + T(X(0.5), Y(-1) + 19, "lega x/L", "sr mu");
    for (const x of [0, 1]) a += `<path class="konec" d="M${r1(X(x))} ${prost ? r1(Y(1)) + "V" + r1(Y(-1)) : r1(Y(0) - 6) + "v12"}"/>`;
    // Pri u_x = 0 je nagnjen konec tudi vogal: v sodi razširitvi se profil tam lomi.
    const vogali = ime ? (prost ? PROFILI[ime] : PROFILI[ime].slice(1, -1)) : [];
    a += `<path class="zac odg" d="${pot(profil, M)}"/>`;
    a += `<g class="pred navod"><path class="${k}" d="${pot(profil, M)}"/>${vogali.map(krog).join("")}</g>`;
    a += `<g class="odg"><path class="${k}" d="${pot(u, 2 * M)}"/>${krogi(vogali).map(krog).join("")}</g>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", `${k === "topl" ? "Temperatura palice" : "Odmik strune"}, začetni profil: ${IME[ime]}.${napoved ? "" : ` Največja velikost je ${st(najvec(u), 2)}.`}`);
    g(k).innerHTML = a;
  };
  const najvec = (u) => {
    let v = 0;
    for (let i = 0; i <= 2 * M; i++) v = max(v, abs(u(i / 2 / M)));
    return v;
  };

  const slika = () => {
    const q = napoved ? S_TISK : s;
    const t = q * KONEC_T;
    const p = q * KONEC_V;
    const uT = (x) => toplota(x, t);
    const uV = (x) => struna(x, p);
    m("prof", IME[ime]);
    m("robova", prost ? "palica je na koncih izolirana, struna prosta; nagnjen konec je tudi vogal" : "palica je na koncih hladna, struna pritrjena");
    m("tt", st(t, 3));
    m("tv", st(p, 2));
    m("mt", st(najvec(uT), 2));
    m("mv", st(najvec(uV), 2));
    m("cas", `${st(q * 100, 0)} %`);
    drs.value = q;
    drs.setAttribute("aria-valuetext", `${st(q * 100, 0)} odstotkov prikazanega časa`);
    if (!platna[0].clientWidth) return;
    narisi("topl", platna[0], uT, (v) => (t ? [] : v));
    // Vogal, ki se odbije od konca, je spet v intervalu [0, 1].
    narisi("val", platna[1], uV, (v) => v.flatMap(([x]) => [x - p, x + p].map(vInterval)).map((x) => [x, uV(x)]));
  };

  const povej = () => {
    const raven = jeRaven(f);
    let z;
    if (napoved && raven) z = "Profil je raven, zato vogalov ni in napoved ni potrebna. Poženi obe enačbi.";
    else if (napoved) z = izbira.topl && izbira.val ? "Napoved je oddana. Poženi obe enačbi." : "Izberi napoved za palico in za struno.";
    else if (anim) z = "Čas teče …";
    else if (s < 1) z = pavza ? "Ustavljeno. Čas lahko premikaš tudi z drsnikom." : "Začetni profil. Poženi obe enačbi.";
    else z = izid(raven, ocena ? izbira : null);
    el.querySelector(".stanje").textContent = z;
    gumb("spusti").disabled = !raven && !(izbira.topl && izbira.val);
    // Onemogočen gumb izgubi fokus, zato ga ob koncu prej premaknemo na sosednjega.
    if (!napoved && !anim && s >= 1 && root.activeElement === gumb("pavza")) gumb("znova").focus({ preventScroll: true });
    gumb("pavza").disabled = !anim && s >= 1;
    gumb("pavza").textContent = anim ? "Ustavi" : mirno.matches ? "Naprej" : "Nadaljuj";
    for (const [k, v] of [["p", ime], ["r", prost ? "1" : "0"]]) for (const b of el.querySelectorAll(`[data-${k}]`)) b.setAttribute("aria-pressed", String(b.dataset[k] === v));
    for (const b of el.querySelectorAll("[data-q]")) {
      b.setAttribute("aria-pressed", String(!raven && izbira[b.dataset.q] === b.dataset.v));
      b.disabled = raven;
    }
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const nastavi = (v) => {
    s = min(1, max(0, v));
    if (s > 0.9999) s = 1;
    if (s === 1) el.querySelector(".opazi").classList.add("vidno");
    slika();
  };
  const teci = () => {
    ustavi();
    pavza = false;
    if (mirno.matches) {
      // Brez gibanja: vsak pritisk pokaže poznejše stanje.
      pavza = true;
      nastavi(s + PREMIK);
      return povej();
    }
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      if (prej) nastavi(s + min(0.05, (t - prej) / 1000) / TRAJA);
      prej = t;
      if (s === 1) {
        anim = 0;
        return povej();
      }
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Na telefonu sta gumb in slika predaleč narazen: ob zagonu stran pomaknemo do prve slike, če ni vidna. */
  const pokazi = () => platna[0].parentNode.scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const spusti = () => {
    s = 0;
    teci();
    pokazi();
  };
  /** Po spremembi profila ali koncev: pred napovedjo le nova slika, po njej enačbi stečeta od začetka. */
  const novo = () => {
    pripravi();
    if (napoved) {
      slika();
      return povej();
    }
    ocena = false;
    spusti();
  };

  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      ime = b.dataset.p;
      risba = izTock(PROFILI[ime]);
      novo();
    });
  for (const b of el.querySelectorAll("[data-r]"))
    b.addEventListener("click", () => {
      if (prost === (b.dataset.r === "1")) return;
      prost = !prost;
      novo();
    });
  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  gumb("spusti").addEventListener("click", () => {
    napoved = false;
    ocena = !jeRaven(f);
    el.removeAttribute("data-napoved");
    spusti();
    gumb("pavza").focus({ preventScroll: true });
  });
  gumb("znova").addEventListener("click", spusti);
  gumb("pavza").addEventListener("click", () => {
    if (!anim) return teci();
    ustavi();
    pavza = true;
    povej();
  });
  gumb("nova").addEventListener("click", () => {
    ustavi();
    pavza = false;
    napoved = true;
    s = 0;
    izbira.topl = izbira.val = "";
    el.setAttribute("data-napoved", "");
    slika();
    povej();
    el.querySelector("[data-p]").focus({ preventScroll: true });
  });
  drs.addEventListener("input", () => {
    ustavi();
    pavza = true;
    nastavi(+drs.value);
    povej();
  });

  // Risanje: poteg ob krivulji ali v vodoravni smeri jo vleče za prstom; navpičen poteg drugod po sliki pomika stran.
  // Vsaka poteza je nov profil. Od njenih krajišč gre premica do ničle na koncih, pri u_x = 0 pa vodoravno do konca.
  let prejsnja = null;
  let poteza = null; // [prvi, zadnji] narisani indeks
  const tocka = (svg, e) => {
    const r = svg.getBoundingClientRect();
    return [(e.clientX - r.left - L) / (r.width - L - D), (YS - (e.clientY - r.top)) / EY];
  };
  const potegni = (a, b) => {
    const [[x1, y1], [x2, y2]] = a[0] <= b[0] ? [a, b] : [b, a];
    const vMeje = (x) => min(M, max(0, round(x * M)));
    const i1 = vMeje(x1);
    const i2 = vMeje(x2);
    for (let i = i1; i <= i2; i++) {
      const y = x2 - x1 < 1 / M ? b[1] : y1 + ((y2 - y1) * min(1, max(0, (i / M - x1) / (x2 - x1))));
      risba[i] = min(1, max(-1, y));
    }
    const [p, z] = (poteza = poteza ? [min(poteza[0], i1), max(poteza[1], i2)] : [i1, i2]);
    for (let i = 0; i < p; i++) risba[i] = prost ? risba[p] : (risba[p] * i) / p;
    for (let i = z + 1; i <= M; i++) risba[i] = prost ? risba[z] : (risba[z] * (M - i)) / (M - z);
    ime = "";
    pripravi();
    slika();
  };
  for (const svg of platna) {
    svg.addEventListener(
      "touchstart",
      (e) => {
        const [x, y] = tocka(svg, e.touches[0]);
        if (napoved && x > -0.05 && x < 1.05 && abs(y - profil(min(1, max(0, x)))) * EY < 28) e.preventDefault();
      },
      { passive: false },
    );
    svg.addEventListener("pointerdown", (e) => {
      if (!napoved) return;
      prejsnja = tocka(svg, e);
      poteza = null;
      svg.setPointerCapture(e.pointerId);
    });
    svg.addEventListener("pointermove", (e) => {
      if (!prejsnja) return;
      const q = tocka(svg, e);
      potegni(prejsnja, q);
      prejsnja = q;
    });
    for (const d of ["pointerup", "pointercancel"])
      svg.addEventListener(d, () => {
        if (prejsnja) povej();
        prejsnja = null;
      });
  }

  pripravi();
  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = platna[0].clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
