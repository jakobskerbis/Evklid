// Interaktivna skica lekcije o presnovi lipidov: nasičeno verigo režemo na acetil-CoA in seštevamo ATP.
// Bilanca iz lekcije: krog 4 ATP, acetil-CoA 10 ATP, aktivacija −2 ATP; zadnji rez da dva acetil-CoA.
const IMENA = { 12: "lavroil-CoA", 16: "palmitoil-CoA", 18: "stearoil-CoA" };

const st = (v) => String(v).replace("-", "−");
/** Predlog pred številom ogljikov: s 4, 6, 14, 16, sicer z (8, 10, 12, 18). */
const zOgljiki = (n) => `${[4, 6, 14, 16].includes(n) ? "s" : "z"} ${n} ogljiki`;
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const bilanca = (n, k) => {
  const acetil = k === n / 2 - 1 ? k + 1 : k;
  return { acetil, atp: 4 * k + 10 * acetil - 2 };
};

export const SKICE = {};

SKICE.bilanca = (root) => {
  const el = root.querySelector(".skica");
  const [svgV, svgA] = el.querySelectorAll(".oder svg");
  const drs = el.querySelector("input");
  const gumbi = [...el.querySelectorAll("button")];
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let n = 16;

  const okvir = (svg, W, H, a) => {
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    svg.innerHTML = a;
  };

  // C1 je desno, tako kot na sliki v lekciji; odrezani kosi se spustijo pod verigo.
  const veriga = (k, acetil, W) => {
    const H = 124;
    const d = Math.min(26, (W - 84) / (n - 1));
    const x0 = (W - 50 - d * (n - 1)) / 2;
    const X = (c) => x0 + (n - c) * d;
    const pot = (od, do_, y) => {
      let p = "";
      for (let c = do_; c >= od; c--) p += `${p ? "L" : "M"}${r2(X(c))} ${y + (c % 2 ? 0 : 12)}`;
      return p;
    };
    const ostane = n - 2 * acetil;
    let a = "";
    if (ostane) {
      a += `<path class="veriga" d="${pot(2 * k + 1, n, 34)}"/>`;
      a += T(X(2 * k + 1) + 9, 39, "CoA", "k") + T(X(n), 22, `C${n}`, "sr mu");
      a += `<path class="rez" d="M${r2(X(2 * k + 2.5))} 20V60"/>`;
    }
    for (let i = 0; i < acetil; i++) {
      const sredina = X(2 * i + 1.5);
      a += `<path class="kos" d="${pot(2 * i + 1, 2 * i + 2, 84)}"/>` + T(sredina, 115, String(i + 1), "sr t-kos");
    }
    if (acetil) a += T(X(1) + 9, 88, "acetil-", "t-kos") + T(X(1) + 9, 103, "CoA", "t-kos");
    okvir(svgV, W, H, a);
  };

  const stolpci = (k, W) => {
    const H = 214;
    const K = n / 2 - 1;
    const Y = (v) => H - 48 - (v / 125) * (H - 48 - 20);
    let a = "";
    for (const v of [0, 40, 80, 120]) a += `<path class="mr" d="M34 ${r2(Y(v))}H${W - 10}"/>` + T(28, Y(v) + 4.5, String(v), "de mu");
    const korak = (W - 44) / (K + 1);
    const sir = Math.min(40, korak * 0.7);
    const kos = (razred, x, od, do_) => `<rect class="${razred}" x="${r2(x - sir / 2)}" y="${r2(Y(Math.max(od, do_)))}" width="${r2(sir)}" height="${r2(Math.abs(Y(od) - Y(do_)))}"/>`;
    for (let i = 0; i <= K; i++) {
      const x = 34 + korak * (i + 0.5);
      a += T(x, H - 24, String(i), i === k ? "sr k" : "sr mu");
      if (i > k) continue;
      const { atp } = bilanca(n, i);
      if (i === 0) a += kos(k ? "prej" : "novo", x, 0, atp);
      else {
        const prej = bilanca(n, i - 1).atp;
        if (i === k) a += kos("prej", x, 0, Math.max(0, prej)) + kos("novo", x, Math.max(0, prej), atp);
        else a += kos("prej", x, 0, atp);
      }
      a += T(x, Y(Math.max(0, atp)) - 6, st(atp), i === k ? "sr k ob" : "sr ob");
    }
    a += `<path class="os" d="M34 ${r2(Y(0))}H${W - 10}"/>` + T(W - 10, H - 5, "število rezov", "de");
    okvir(svgA, W, H, a);
  };

  const slika = () => {
    const W = svgV.clientWidth;
    if (!W) return;
    const K = n / 2 - 1;
    const k = +drs.value;
    const { acetil, atp } = bilanca(n, k);
    veriga(k, acetil, W);
    stolpci(k, W);
    m("k", `${k} od ${K}`);
    m("f", String(k));
    m("h", String(k));
    m("a", String(acetil));
    m("s", `${st(atp)} ATP`);
    drs.setAttribute("aria-valuetext", `${k} od ${K} rezov, ${st(atp)} ATP`);
    svgV.setAttribute("aria-label", k === K ? `Veriga je razrezana na ${acetil} acetil-CoA.` : `Od verige ${zOgljiki(n)} je ostalo ${n - 2 * k} ogljikov, odrezanih kosov acetil-CoA je ${acetil}.`);
    svgA.setAttribute("aria-label", `Skupni izkupiček po ${k} rezih je ${st(atp)} ATP.`);
    el.querySelector(".stanje").textContent = !k
      ? `Cela veriga (${IMENA[n]}): aktivacija je stala 2 ATP.`
      : k === K
        ? "Zadnji rez: 4 + 2 · 10 = 24 ATP, ker iz štirih ogljikov nastaneta dva acetil-CoA."
        : `${k}. rez: 4 + 10 = 14 ATP. Ostane acil-CoA ${zOgljiki(n - 2 * k)}.`;
  };
  drs.addEventListener("input", slika);
  gumbi.forEach((g) =>
    g.addEventListener("click", () => {
      n = +g.dataset.n;
      gumbi.forEach((x) => x.setAttribute("aria-pressed", String(x === g)));
      drs.max = String(n / 2 - 1);
      drs.value = "1";
      slika();
    }),
  );

  let sir = 0;
  new ResizeObserver(() => {
    const w = svgV.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
