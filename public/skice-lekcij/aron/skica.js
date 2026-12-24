// Interaktivna skica lekcije o merjenju moči: Aronova vezava pri simetričnem bremenu, U_L = 400 V, I = 5 A (Primer 4).
// P1 = U_L·I·cos(φ + 30°), P3 = U_L·I·cos(φ − 30°); kot je ena sama spremenljivka, vse drugo sledi iz formul lekcije.
const { cos, sin, atan2, round, min, max, sqrt, PI, abs } = Math;
const UI = 2000;
const O = [178, 150]; // izhodišče kazalcev
const I = 100; // dolžina tokovnega kazalca v pikah
const rad = (s) => (s * PI) / 180;
const c = (s) => {
  const v = cos(rad(s));
  return abs(v) < 1e-12 ? 0 : v;
};

const st = (v) => (round(v) || 0).toLocaleString("sl-SI", { useGrouping: false }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const ind = (a, n) => `<tspan class="i">${a}</tspan><tspan dy="4" font-size="12">${n}</tspan>`;
/** Točka na oddaljenosti r v smeri s (stopinje, od vodoravne osi v levo okoli). */
const tocka = (s, r, [x, y] = O) => [r2(x + r * cos(rad(s))), r2(y - r * sin(rad(s)))];
const crta = (k, a, b) => `<path class="${k}" d="M${a}L${b}"/>`;
const konica = (s, r, k) => `<path class="${k}" d="M${tocka(s, r)}L${tocka(s - 90, 5, tocka(s, r - 13))}L${tocka(s + 90, 5, tocka(s, r - 13))}Z"/>`;
const lok = (od, do_, r) => `<path class="lok" d="M${tocka(od, r)}A${r} ${r} 0 0 1 ${tocka(do_, r)}"/>`;

export const SKICE = {};

SKICE.vatmetra = (root) => {
  const el = root.querySelector(".skica");
  const kaz = el.querySelector(".kaz");
  const ska = el.querySelector(".ska2");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  /** Ena faza: tok v smeri s, medfazna napetost v smeri u, fazna v smeri f. */
  const faza = (k, n, s, u, f, fi) => {
    const p = I * c(s - u);
    const vrh = tocka(s, I);
    const noga = tocka(u, p);
    const napis = tocka(s + (n === "1" ? -8 : 8), I + 14); // malo vstran, da ne leži na osi, s katero se tok poravna
    return (
      `<g class="${k}">` +
      (abs(p) > 0.5 ? crta("pro", O, noga) : "") +
      crta("pra", vrh, noga) +
      (fi > 4 ? lok(f, s, 34) : "") +
      crta("tok", O, tocka(s, I - 11)) +
      konica(s, I, "kon") +
      `<g class="rocaj" data-f="${f}"><circle class="prijem" cx="${vrh[0]}" cy="${vrh[1]}" r="24"/></g></g>` +
      T(napis[0], napis[1] + 5, ind("I", n), `sr ob ${k}`)
    );
  };
  const merilnik = (x, ime, k, v) => {
    const kot = (w) => 150 - ((w + 1) / 3) * 120; // −1 kW pri 150°, 2 kW pri 30°
    const S = [x, 100];
    let a = `<g class="${k}">`;
    if (v < -0.0005 || v > 0.0005) a += `<path class="odst" d="M${tocka(kot(0), 58, S)}A58 58 0 0 ${v > 0 ? 1 : 0} ${tocka(kot(v), 58, S)}"/>`;
    a += `<path class="ska" d="M${tocka(150, 66, S)}A66 66 0 0 1 ${tocka(30, 66, S)}"/>`;
    for (let w = -1; w <= 2; w += 0.5) a += crta("ska", tocka(kot(w), w % 1 ? 61 : 56, S), tocka(kot(w), 66, S));
    a += crta("tok", S, tocka(kot(v), 62, S)) + `<circle class="kon" cx="${x}" cy="100" r="5"/></g>`;
    for (let w = -1; w <= 2; w++) {
      const [tx, ty] = tocka(kot(w), 78, S);
      a += T(tx, ty + 4.5, String(w).replace("-", "−"), "sr mu");
    }
    return a + T(x, 125, ime, `sr ${k}`);
  };

  const slika = () => {
    const fi = +drs.value;
    const p1 = UI * c(fi + 30);
    const p3 = UI * c(fi - 30);
    const p = sqrt(3) * UI * c(fi);
    kaz.innerHTML =
      crta("neg", O, tocka(300, 80)) +
      crta("neg", O, tocka(0, 60)) +
      crta("ref", O, tocka(90, 124)) +
      crta("ref", O, tocka(210, 124)) +
      crta("nap", O, tocka(120, 138)) +
      konica(120, 140, "vrh") +
      crta("nap", O, tocka(180, 138)) +
      konica(180, 140, "vrh") +
      T(O[0] - 6, 34, ind("U", "1"), "de mu") +
      T(tocka(210, 138)[0], tocka(210, 138)[1] + 8, ind("U", "3"), "sr mu") +
      T(tocka(120, 152)[0] - 8, tocka(120, 152)[1] + 8, ind("U", "12"), "sr k") +
      T(20, O[1] + 5, ind("U", "32"), "sr k") +
      faza("a", "1", 90 - fi, 120, 90, fi) +
      faza("b", "3", 210 - fi, 180, 210, fi);
    ska.innerHTML = merilnik(82, "W1", "a", p1 / 1000) + merilnik(238, "W3", "b", p3 / 1000);
    kaz.setAttribute("aria-label", `Kazalčni diagram: kot med U12 in I1 je ${fi + 30} stopinj, med U32 in I3 ${abs(fi - 30)} stopinj.`);
    ska.setAttribute("aria-label", `Vatmeter W1 kaže ${st(p1)} W, vatmeter W3 ${st(p3)} W.`);
    drs.setAttribute("aria-valuetext", `${fi} stopinj`);
    m("f", `${fi}°`);
    m("p1", `${st(p1)} W`);
    m("p3", `${st(p3)} W`);
    m("p", `${st(p)} W`);
    m("q", `${st(UI * sqrt(3) * sin(rad(fi)))} var`);
    el.querySelector(".stanje").textContent =
      fi === 0
        ? "Tok je v fazi s fazno napetostjo: vatmetra kažeta enako."
        : fi < 60
          ? `Oba odčitka sta pozitivna, W3 kaže več. ${fi === 30 ? "Razmerje je natanko 1 : 2." : "Razlika raste s faznim kotom."}`
          : fi === 60
            ? `W1 kaže nič, breme pa jemlje ${st(p)} W: vso moč pokaže W3.`
            : fi < 90
              ? `W1 kaže nazaj: njegovih ${st(abs(p1))} W odšteješ.`
              : "Odčitka sta nasprotna, vsota je nič: breme jemlje samo jalovo moč.";
  };
  drs.addEventListener("input", slika);

  // Vlečenje konice toka je dodatek k drsniku (tipkovnica dela na drsniku). Kot je zamik za fazno napetostjo.
  let f0 = null;
  kaz.addEventListener("pointerdown", (e) => {
    const g = e.target.closest(".rocaj");
    if (!g) return;
    f0 = +g.dataset.f;
    kaz.setPointerCapture(e.pointerId);
  });
  kaz.addEventListener("pointermove", (e) => {
    if (f0 === null) return;
    const p = new DOMPoint(e.clientX, e.clientY).matrixTransform(kaz.getScreenCTM().inverse());
    const s = (atan2(O[1] - p.y, p.x - O[0]) * 180) / PI;
    const fi = ((f0 - s + 540) % 360) - 180;
    drs.value = min(90, max(0, round(fi)));
    slika();
  });
  for (const d of ["pointerup", "pointercancel"]) kaz.addEventListener(d, () => (f0 = null));
  slika();
};
