// Interaktivna skica lekcije o endokrinem sistemu: os hipofiza–ščitnica kot presečišče dveh odzivnih črt.
// Model: ščitnica T = f·8·H, hipofiza H = p·2·(16/T)³ (T v pmol/L, H v mU/L); f in p sta zmogljivosti.
// Ustaljeno stanje je zato natančno: T = 16·(f·p)^(1/4), H = T/(8f).
const { cbrt, log, max, min } = Math;
const T0 = 16;
const H0 = 2;
const F = [0.02, 0.05, 0.1, 0.2, 0.4, 0.7, 1, 2, 5, 10];
const P = [0.02, 0.05, 0.1, 0.2, 0.4, 0.7, 1];
const REF = { T: [10, 22], H: [0.4, 4] };
const OS = { T: [2, 40], H: [0.1, 100] };

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d });
const r2 = (v) => +v.toFixed(2);
const T_ = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const lega = (v, [a, b]) => (v < a ? "nizek" : v > b ? "visok" : "v referenčnem območju");

export const SKICE = {};

SKICE.okvara = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const df = el.querySelector('[data-d="f"]');
  const dp = el.querySelector('[data-d="p"]');
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const sklep = (f, p, T, H) => {
    if (f === 1 && p === 1) return "Zdrav človek: T₄ in TSH sta v referenčnem območju.";
    const izvid = `T₄ je ${lega(T, REF.T)}, TSH je ${lega(H, REF.H)}. `;
    if (f !== 1 && p < 1) return `${izvid}Spremenjeni sta obe žlezi, zato je izvid težje razbrati.`;
    if (p < 1) return `${izvid}${T < REF.T[0] ? "Pri tako malo T₄ bi moral biti TSH visok: okvara je v hipofizi." : "Hipofiza je šibkejša, a TSH tega še ne izda."}`;
    if (f > 1) return `${izvid}Ščitnica dela preveč, hipofiza jo pravilno zavira.`;
    if (T < REF.T[0]) return `${izvid}Hipofiza pravilno priganja, ščitnica ne zmore: okvara je v ščitnici.`;
    return `${izvid}${H > REF.H[1] ? "Okvaro ščitnice izda najprej TSH." : "Zanka okvaro ščitnice skoraj izravna."}`;
  };

  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const f = F[+df.value];
    const p = P[+dp.value];
    const T = T0 * (f * p) ** 0.25;
    const H = T / ((T0 / H0) * f);
    const V = 300;
    const L = 44;
    const D = W - 16;
    const Z = 30;
    const S = V - 44;
    const X = (t) => L + (log(t / OS.T[0]) / log(OS.T[1] / OS.T[0])) * (D - L);
    const Y = (h) => S - (log(h / OS.H[0]) / log(OS.H[1] / OS.H[0])) * (S - Z);
    // Črti sta v logaritemskih oseh ravni; krajišči (T, pri katerem pride H na rob) ostaneta v okviru.
    const crta = (fn, tPri) => {
      const [a, b] = [tPri(OS.H[0]), tPri(OS.H[1])].sort((u, v) => u - v);
      const [od, do_] = [max(a, OS.T[0]), min(b, OS.T[1])];
      return `M${r2(X(od))} ${r2(Y(fn(od)))}L${r2(X(do_))} ${r2(Y(fn(do_)))}`;
    };
    let a = "";
    a += `<rect class="pas" x="${r2(X(REF.T[0]))}" y="${r2(Y(REF.H[1]))}" width="${r2(X(REF.T[1]) - X(REF.T[0]))}" height="${r2(Y(REF.H[0]) - Y(REF.H[1]))}"/>`;
    for (const h of [0.1, 1, 10, 100]) a += `<path class="mr" d="M${L} ${r2(Y(h))}H${r2(D)}"/>` + T_(L - 6, Y(h) + 4.5, st(h, h < 1 ? 1 : 0), "de mu");
    for (const t of [2, 5, 10, 20, 40]) a += `<path class="mr" d="M${r2(X(t))} ${Z}V${S}"/>` + T_(X(t), S + 17, st(t, 0), "sr mu");
    a += `<path class="os" d="M${L} ${Z}V${S}H${r2(D)}"/>`;
    a += `<path class="sc" d="${crta((t) => t / (8 * f), (h) => 8 * f * h)}"/>`;
    a += `<path class="hi" d="${crta((t) => p * H0 * (T0 / t) ** 3, (h) => T0 * cbrt((p * H0) / h))}"/>`;
    a += `<circle class="zdr" cx="${r2(X(T0))}" cy="${r2(Y(H0))}" r="7"/>`;
    const zdravo = f === 1 && p === 1;
    if (!zdravo) a += T_(X(T0) + 12, Y(H0) + 5, "zdrav", "ob");
    a += `<circle class="pika" cx="${r2(X(T))}" cy="${r2(Y(H))}" r="${zdravo ? 5 : 8}"/>`;
    // Napis bolnika na levi, da ne trči v napis »zdrav«; ob levem robu na desni.
    const levo = X(T) - L > 70;
    a += zdravo ? T_(X(T) + 12, Y(H) + 5, "zdrav", "ob k") : T_(X(T) + (levo ? -13 : 13), Y(H) + 5, "bolnik", `ob k ${levo ? "de" : ""}`);
    a += T_(4, 16, "TSH (mU/L)", "") + T_(D, V - 8, "T₄ (pmol/L)", "de");
    svg.setAttribute("viewBox", `0 0 ${W} ${V}`);
    svg.setAttribute("height", V);
    svg.innerHTML = a;

    const dT = 1;
    const dH = H < 1 ? 2 : 1;
    svg.setAttribute("aria-label", `Graf TSH proti T₄. Črti ščitnice in hipofize se sekata pri T₄ ${st(T, dT)} pmol/L in TSH ${st(H, dH)} mU/L. Zdrav človek ima 16 in 2.`);
    for (const [d, v] of [[df, f], [dp, p]]) d.setAttribute("aria-valuetext", `${st(v * 100, 0)} odstotkov`);
    m("f", `${st(f * 100, 0)} %`);
    m("p", `${st(p * 100, 0)} %`);
    m("T", st(T, dT));
    m("H", st(H, dH));
    m("B", st(T0 * f, 1));
    el.querySelector(".stanje").textContent = sklep(f, p, T, H);
  };
  df.addEventListener("input", slika);
  dp.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
