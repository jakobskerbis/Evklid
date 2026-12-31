// Interaktivna skica lekcije o magnetostatiki: jeklen rotacijski elipsoid (polosi a, a, c; c vzdolž polja) z enako
// prostornino kot krogla R = 15 cm v homogenem polju B0. Telo je enakomerno namagneteno, M = χH0/(1 + Nχ).
// Zunaj in znotraj: A_φ = (μ0 M/2) a²c ρ J(λ), J(λ) = ∫_λ^∞ ds/((a² + s)² √(c² + s)); λ je konfokalna koordinata
// točke, v telesu λ = 0. Silnice so črte s stalnim pretokom ρA_φ + ρ²B0/2, odklon je navpična komponenta dodatnega polja.
const { abs, min, max, round, sqrt, atan, atanh } = Math;
const B0 = 48300; // nT
const R = 0.15; // m
const H = 2; // m, višina magnetometra nad središčem telesa
const DOSEG = 2.5; // m, vožnja na vsako stran
const CAS = 4.5; // s, trajanje vožnje
const VRH = 280; // nT, konec navpične osi
const OBLIKE = [1 / 5, 1 / 4, 1 / 3, 1 / 2, 2 / 3, 1, 3 / 2, 2, 3, 4, 5]; // c/a
const SNOVI = [30, 100, 300, 1000, 3000];

/** ∫_{u² − c²}^∞ ds/((a² + s)² √(c² + s)), kjer je u = √(c² + λ) in f2 = c² − a². */
function J(f2, u) {
  const e = f2 / (u * u);
  if (abs(e) < 0.05) {
    let s = 0;
    for (let n = 0, p = 1; n < 14; n++, p *= e) s += ((n + 1) * p) / (2 * n + 3);
    return (2 * s) / u ** 3;
  }
  const f = sqrt(abs(f2));
  return f2 > 0 ? (u / (u * u - f2) - atanh(f / u) / f) / f2 : (atan(f / u) / f - u / (u * u - f2)) / -f2;
}
function telo(q, mu) {
  const a = R * q ** (-1 / 3);
  const c = a * q;
  const f2 = c * c - a * a;
  const N = 1 - a * a * c * J(f2, c);
  const M = (mu - 1) / (1 + N * (mu - 1)); // v enotah H0
  // u = √(c² + λ) v točki (ro, z); v telesu je λ = 0
  const u = (ro, z) => {
    const b = ro * ro + z * z + f2;
    return max(c, sqrt((b + sqrt(max(0, b * b - 4 * f2 * z * z))) / 2));
  };
  return {
    a,
    c,
    N,
    M,
    /** Pretok skozi krog s polmerom ro na višini z, deljen z 2πB0. */
    pretok: (ro, z) => (ro * ro * (1 + M * a * a * c * J(f2, u(ro, z)))) / 2,
    /** Navpična komponenta dodatnega polja zunaj telesa (nT). */
    odklon: (ro, z) => {
      const w = u(ro, z);
      const v2 = w * w - f2; // a² + λ
      const K = 2 / (v2 * w) - 2 * J(f2, w);
      const dl = (2 * z) / (w * w) / ((ro / v2) ** 2 + (z / (w * w)) ** 2);
      return -B0 * M * ((a * a * c) / 2) * (K - (z * dl) / (w ** 3 * v2));
    },
  };
}

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const nT = (v) => `${st(v, v < 99.95 ? 1 : 0)} nT`;
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const PADEZI = { krogla: ["Krogla", "kroglo"], palica: ["Palica", "palico"], plošča: ["Plošča", "ploščo"] };
const oblika = (q) => (q === 1 ? ["krogla", ""] : q > 1 ? ["palica", ` ${st(q, q % 1 ? 1 : 0)} : 1`] : ["plošča", ` 1 : ${st(1 / q, abs(1 / q - round(1 / q)) > 0.01 ? 1 : 0)}`]);
const KROGLA = telo(1, 300);

export const SKICE = {};

SKICE.odklon = (root) => {
  const el = root.querySelector(".skica");
  const [svgT, svgP] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = el.querySelector(".rocaj");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");

  let faza = "napoved";
  let q = 5;
  let mu = 300;
  let t = telo(q, mu);
  let ugib = 100; // nT
  let zaUgib = ""; // oblika in snov, za kateri velja oddana napoved
  let x = -DOSEG; // lega čolna, m
  let anim = 0;
  let pavza = false;

  const kljuc = () => `${q}|${mu}`;
  const nad = () => t.odklon(0, H);
  const nastaviFazo = (f) => {
    faza = f;
    el.dataset.faza = f;
  };

  // --- pogled od blizu
  const HT = 290;
  const elipsa = (cx, cy, k, r) => `<ellipse class="${r}" cx="${r1(cx)}" cy="${r1(cy)}" rx="${r1(t.a * k)}" ry="${r1(t.c * k)}"/>`;
  const silnice = (W) => {
    const k = 225;
    const cx = W / 2;
    const cy = HT / 2;
    const zv = HT / 2 / k + 0.01;
    const n = 30;
    let d = "";
    let konice = "";
    for (let ro0 = 0.045; ro0 < 1.6; ro0 += 0.09) {
      const F = (ro0 * ro0) / 2;
      const pol = [];
      for (let i = 0; i <= n; i++) {
        const z = (zv * i) / n;
        let lo = 0;
        let hi = ro0;
        for (let j = 0; j < 22; j++) {
          const s = (lo + hi) / 2;
          if (t.pretok(s, z) < F) lo = s;
          else hi = s;
        }
        pol.push([lo * k, z * k]);
      }
      if (min(...pol.map((p) => p[0])) > W / 2) break;
      for (const s of [-1, 1]) {
        const tocke = [...pol.slice(1).reverse().map(([r, z]) => [cx + s * r, cy - z]), ...pol.map(([r, z]) => [cx + s * r, cy + z])];
        d += `M${tocke.map(([a, b]) => `${r1(a)} ${r1(b)}`).join("L")}`;
        // Konica kaže navzdol, v smeri polja, in je nagnjena po silnici.
        const i = 5;
        const [ax, ay] = tocke[i];
        const kot = (Math.atan2(tocke[i + 1][1] - ay, tocke[i + 1][0] - ax) * 180) / Math.PI;
        if (ax > 4 && ax < W - 4) konice += `<path class="konica" transform="translate(${r1(ax)} ${r1(ay)}) rotate(${r1(kot)})" d="M5 0L-3.5 3.6V-3.6z"/>`;
      }
    }
    return `<path class="sil" d="${d}"/>${konice}`;
  };
  const odBlizu = () => {
    const W = svgT.clientWidth;
    const cx = W / 2;
    const cy = HT / 2;
    let a = elipsa(cx, cy, 225, "jeklo");
    a += `<g class="odg">${silnice(W)}${elipsa(cx, cy, 225, "obris")}</g>`;
    a += `<g class="pred navod">${T(8, 38, "Silnice se pokažejo po vožnji.", "mu")}</g>`;
    const [ime, r] = oblika(q);
    a += T(8, 20, `${ime}${r}, μᵣ = ${mu}`, "k ob");
    a += T(8, HT - 22, "Zemljino", "ob mu") + T(8, HT - 7, "polje ↓", "ob mu");
    a += `<path class="os" d="M${W - 64} ${HT - 12}h45m0-4v8m-45-8v8"/>` + T(W - 41.5, HT - 18, "20 cm", "sr ob");
    svgT.setAttribute("viewBox", `0 0 ${W} ${HT}`);
    svgT.setAttribute("aria-label", `Prerez telesa: ${ime}${r}. ${faza === "napoved" ? "Silnice se pokažejo po vožnji." : "Silnice polja B se zgostijo v telo, tik nad njim in tik pod njim."}`);
    g("telo").innerHTML = a;
  };

  // --- vožnja: zgoraj graf, spodaj jezero v istem vodoravnem merilu
  const LEVO = 38;
  const SIRINA = 370; // graf ni širši, da jezero na velikem zaslonu ni previsoko
  const meje = (W) => {
    const sir = min(SIRINA, W - LEVO - 12);
    const L = round((W - sir + LEVO - 12) / 2);
    return { sir, L, De: L + sir };
  };
  const Y = (v) => 146 - (v / VRH) * 130;
  const naJezeru = () => {
    const W = svgP.clientWidth;
    const { sir, L, De } = meje(W);
    const k = sir / (2 * DOSEG);
    const X = (v) => L + (v + DOSEG) * k;
    const yg = 196; // višina magnetometra
    const ys = yg + H * k; // središče telesa
    const dno = ys + t.c * k; // telo leži na dnu
    const V = r1(ys + 0.5 * k);
    let a = "";
    for (const v of [100, 200]) a += `<path class="mr" d="M${L} ${r1(Y(v))}H${De}"/>` + T(L - 5, Y(v) + 4.5, v, "de mu");
    a += `<path class="os" d="M${L} ${Y(0)}H${De}"/>` + T(L - 5, Y(0) + 4.5, "0", "de mu") + T(L, 13, "ΔB [nT]", "mu");
    const krivulja = (f, do_) => {
      let d = "";
      for (let i = 0; i <= 100; i++) {
        const v = min(do_, -DOSEG + (i * DOSEG) / 50);
        d += `${d ? "L" : "M"}${r1(X(v))} ${r1(Y(f.odklon(abs(v), H)))}`;
        if (v >= do_) break;
      }
      return d;
    };
    a += `<path class="krogla" d="${krivulja(KROGLA, DOSEG)}"/>` + T(De, Y(0) + 17, "siva: krogla", "de mu");
    // jezero
    a += `<path class="voda" d="M${L} ${yg}H${De}V${r1(dno)}H${L}z"/><path class="gladina" d="M${L} ${yg}H${De}"/><path class="dno" d="M${L} ${r1(dno)}H${De}V${V}H${L}z"/>`;
    a += elipsa(X(0), ys, k, "jeklo");
    a += `<path class="kota" d="M${r1(X(0))} ${yg + 4}V${r1(ys - t.c * k - 3)}"/>` + T(X(0) + 8, (yg + ys) / 2, "2,00 m", "mu");
    const coln = (v) => `<path class="coln" d="M${r1(X(v) - 15)} ${yg - 9}h30l-5 10h-20z"/><circle class="tocka" cx="${r1(X(v))}" cy="${yg}" r="4.5"/>`;
    a += `<g class="pred navod">${coln(-DOSEG + 0.3)}</g>`;
    const vrh = nad();
    a += `<g class="odg"><path class="krivulja" d="${krivulja(t, DOSEG)}"/>${coln(0)}<circle class="tocka" cx="${r1(X(0))}" cy="${r1(Y(vrh))}" r="5"/>${vrh < 100 ? T(X(0), vrh < 30 ? Y(0) + 17 : Y(vrh) - 12, nT(vrh), "k ob sr") : T(X(0) + 40, Y(vrh) + 4.5, nT(vrh), "k ob")}</g>`;
    if (faza === "tece") {
      const v = t.odklon(abs(x), H);
      a += `<g class="tece"><path class="krivulja" d="${krivulja(t, x)}"/>${coln(max(-DOSEG + 0.3, min(DOSEG - 0.3, x)))}<circle class="tocka" cx="${r1(X(x))}" cy="${r1(Y(v))}" r="5"/></g>`;
    }
    if (faza === "napoved" || zaUgib === kljuc()) {
      const p = faza === "napoved" ? "navod pred" : "navod";
      a += `<g class="${p}"><path class="ugib" d="M${r1(X(0) - 34)} ${r1(Y(ugib))}h68"/>${T(X(0) - 40, max(Y(ugib) + 4.5, 28), "napoved", "ugibt de ob")}</g>`;
    }
    svgP.setAttribute("viewBox", `0 0 ${W} ${V}`);
    svgP.setAttribute("height", V);
    svgP.setAttribute("aria-label", `Graf odklona ob vožnji čolna čez telo. Krogla z relativno permeabilnostjo 300 da 40,3 nanotesla. ${faza === "konec" ? `Izbrano telo da ${nT(vrh)}.` : `Napoved je ${ugib} nT.`}`);
    g("pot").innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r1(X(0))} ${r1(Y(ugib))})`);
  };

  const slika = (tudiTelo = true) => {
    const [ime, r] = oblika(q);
    m("obl", `${ime}${r}`);
    m("mu", mu);
    m("ug", `${ugib} nT`);
    m("N", st(t.N, 3));
    m("M", st(t.M, 2));
    m("H", st(1 / (1 + t.N * (mu - 1)), 4));
    m("dB", nT(nad()));
    drs("q").setAttribute("aria-valuetext", `${ime}${r}`);
    drs("mu").setAttribute("aria-valuetext", mu);
    drs("ug").setAttribute("aria-valuetext", `${ugib} nanotesel`);
    if (!svgP.clientWidth) return;
    if (tudiTelo) odBlizu();
    naJezeru();
  };

  const povej = () => {
    const [ime, r] = oblika(q);
    let s;
    if (faza === "napoved") s = `${PADEZI[ime][0]}${r} z μᵣ = ${mu}: kolikšen odklon pokaže magnetometer 2,00 m nad njenim središčem?`;
    else if (faza === "tece") s = pavza ? "Čoln stoji." : "Čoln pelje čez telo …";
    else {
      const v = nad() / KROGLA.odklon(0, H);
      s = `Nad ${PADEZI[ime][1]}${r} z μᵣ = ${mu} je odklon ${nT(nad())}`;
      s += q === 1 && mu === 300 ? "." : `, to je ${st(v, 2)}-kratnik odklona krogle z μᵣ = 300.`;
      if (zaUgib === kljuc()) s += ` Tvoja napoved: ${ugib} nT.`;
    }
    el.querySelector(".stanje").textContent = s;
    gumb("pavza").textContent = pavza ? "Nadaljuj" : "Ustavi";
    drs("q").disabled = drs("mu").disabled = faza === "tece";
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    pavza = false;
    const fokus = root.activeElement === gumb("pavza");
    nastaviFazo("konec");
    slika();
    povej();
    if (fokus) gumb("nova").focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    let prej = 0;
    const okvir = (cas) => {
      if (!el.isConnected) return ustavi();
      if (prej) x += (min(0.05, (cas - prej) / 1000) * 2 * DOSEG) / CAS;
      prej = cas;
      if (x >= DOSEG) return koncaj();
      naJezeru();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };

  const spremeni = () => {
    q = OBLIKE[+drs("q").value];
    mu = SNOVI[+drs("mu").value];
    t = telo(q, mu);
    slika();
    povej();
  };
  const nastaviUgib = (v) => {
    ugib = min(VRH, max(0, 5 * round(v / 5)));
    drs("ug").value = ugib;
    slika(false);
  };
  drs("q").addEventListener("input", spremeni);
  drs("mu").addEventListener("input", spremeni);
  drs("ug").addEventListener("input", () => nastaviUgib(+drs("ug").value));
  // Gumb za zagon je na telefonu precej pod sliko, zato jo ob zagonu pripeljemo v pogled skupaj z gumbi pod njo.
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  gumb("meri").addEventListener("click", () => {
    zaUgib = kljuc();
    x = -DOSEG;
    if (mirno.matches) {
      koncaj();
      pokazi();
      return gumb("nova").focus({ preventScroll: true });
    }
    nastaviFazo("tece");
    slika();
    teci();
    pokazi();
    gumb("pavza").focus({ preventScroll: true });
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    ustavi();
    pavza = true;
    povej();
  });
  gumb("nova").addEventListener("click", () => {
    zaUgib = "";
    nastaviFazo("napoved");
    slika();
    povej();
    drs("q").focus({ preventScroll: true });
  });

  // Oranžni krog sledi prstu navpično; drugod po sliki poteg pomika stran.
  let odmik = null;
  const prijem = (e) => {
    const r = svgP.getBoundingClientRect();
    const dx = e.clientX - r.left - (meje(r.width).L + meje(r.width).sir / 2);
    const y = e.clientY - r.top;
    return { y, blizu: faza === "napoved" && dx * dx + (y - Y(ugib)) ** 2 < 26 * 26 };
  };
  svgP.addEventListener("touchstart", (e) => prijem(e.touches[0]).blizu && e.preventDefault(), { passive: false });
  svgP.addEventListener("pointerdown", (e) => {
    const p = prijem(e);
    if (!p.blizu) return;
    odmik = p.y - Y(ugib);
    svgP.setPointerCapture(e.pointerId);
  });
  svgP.addEventListener("pointermove", (e) => {
    if (odmik !== null) nastaviUgib(((146 - (prijem(e).y - odmik)) / 130) * VRH);
  });
  for (const k of ["pointerup", "pointercancel"]) svgP.addEventListener(k, () => (odmik = null));

  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgP.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
