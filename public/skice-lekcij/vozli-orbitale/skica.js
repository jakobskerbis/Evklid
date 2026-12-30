// Interaktivna skica lekcije Vodikov atom in kvantna števila: vozli, radialna gostota in ploskev z izbranim deležem.
// Točne vodikove funkcije (razdalje v enotah a). Ploskev je |ψ|² = c; delež znotraj nje je ∫ r²R² G(c/R²) dr, kjer je
// G(t) = ∫ Y² dΩ po smereh z Y² > t. Zato je delež izračunan v treh razsežnostih, ne iz ploščine prereza.
const { PI, abs, sqrt, exp, log, hypot, min, max, round, floor, ceil } = Math;
const EH = 13.5983; // eV
const RAVNI = [0.1, 0.25, 0.4, 0.55, 0.7, 0.8, 0.9, 0.96, 0.99]; // deleži, pri katerih se menja odtenek
const M = 100; // celic od jedra do roba slike
const TOCK = 2000;

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const fakulteta = (k) => (k < 2 ? 1 : k * fakulteta(k - 1));

/** Normirani radialni del R_nl(r). */
const radialni = (n, l) => {
  const k = n - l - 1;
  const al = 2 * l + 1;
  const N = sqrt(((2 / n) ** 3 * fakulteta(k)) / (2 * n * fakulteta(n + l)));
  return (r) => {
    const x = (2 * r) / n;
    let L0 = 1;
    let L1 = 1 + al - x;
    if (!k) L1 = 1;
    for (let j = 1; j < k; j++) [L0, L1] = [L1, ((2 * j + 1 + al - x) * L1 - (j + al) * L0) / (j + 1)];
    return N * x ** l * exp(-x / 2) * L1;
  };
};
// Realni kotni deli v prerezu: ključ »l,|m|«; enotski vektor (vodoravno, navpično). Navpično je z, pri |m| = 2 pa y.
const Y0 = 1 / sqrt(4 * PI);
const KOTNI = {
  "0,0": { y: () => Y0, naj: Y0, vozli: [], ime: "s", opis: "" },
  "1,0": { y: (h, v) => sqrt(3) * Y0 * v, naj: sqrt(3) * Y0, vozli: [0], ime: "p<sub>z</sub>", opis: "ravnina xy" },
  "1,1": { y: (h) => sqrt(3) * Y0 * h, naj: sqrt(3) * Y0, vozli: [90], ime: "p<sub>x</sub>", opis: "ravnina yz" },
  "2,0": { y: (h, v) => (sqrt(5) / 2) * Y0 * (3 * v * v - 1), naj: sqrt(5) * Y0, vozli: [35.264, -35.264], ime: "d<sub>z²</sub>", opis: "dva stožca" },
  "2,1": { y: (h, v) => sqrt(15) * Y0 * h * v, naj: (sqrt(15) / 2) * Y0, vozli: [0, 90], ime: "d<sub>xz</sub>", opis: "ravnini xy in yz" },
  "2,2": { y: (h, v) => (sqrt(15) / 2) * Y0 * (h * h - v * v), naj: (sqrt(15) / 2) * Y0, vozli: [45, -45], ime: "d<sub>x²−y²</sub>", opis: "ravnini pod kotom 45° med osema x in y" },
};
/** Delež ∫Y²dΩ po smereh z |Y| > q·naj, za q = 0 … 1. */
const DELI = {};
const kotniDelez = (l, u) => {
  if (l === 0) return (q) => (q < 1 ? 1 : 0);
  if (l === 1) return (q) => (q < 1 ? 1 - q ** 3 : 0);
  const kljuc = u ? "xz" : "z2"; // dxz in dx²−y² sta isti funkciji, le zasukani
  if (!DELI[kljuc]) {
    const K = 800;
    const h = new Float64Array(K + 1);
    const dodaj = (y, w) => (h[min(K, floor(abs(y) * K))] += y * y * w);
    const S = 700;
    for (let i = 0; i < (u ? S : 40 * S); i++) {
      const c = (i + 0.5) / (u ? S : 40 * S);
      if (!u) dodaj((3 * c * c - 1) / 2, 1);
      else for (let j = 0; j < S; j++) dodaj(2 * c * sqrt(1 - c * c) * Math.cos((((j + 0.5) / S) * PI) / 2), 1);
    }
    let v = 0;
    const G = new Float64Array(K + 2);
    for (let i = K; i >= 0; i--) G[i] = v += h[i];
    DELI[kljuc] = G.map((x) => x / v);
  }
  const G = DELI[kljuc];
  return (q) => {
    if (q >= 1) return 0;
    const x = q * 800;
    const i = floor(x);
    return G[i] + (x - i) * (G[i + 1] - G[i]);
  };
};

/** Plastnica polja F na mreži: sklenjene zanke, kjer je F = t. Mreža je proti jedru gostejša. */
const plastnica = (F, t, tocka) => {
  const S = 2 * M + 1;
  const sosedi = new Map();
  const vez = (a, b) => (sosedi.has(a) ? sosedi.get(a).push(b) : sosedi.set(a, [b]));
  const nad = (i, j) => F[j * S + i] > t;
  for (let j = 0; j < S - 1; j++)
    for (let i = 0; i < S - 1; i++) {
      const k = (nad(i, j) ? 1 : 0) | (nad(i + 1, j) ? 2 : 0) | (nad(i + 1, j + 1) ? 4 : 0) | (nad(i, j + 1) ? 8 : 0);
      if (!k || k === 15) continue;
      const s = 2 * (j * S + i); // vodoravni rob; navpični ima +1
      const rob = [s, s + 3, s + 2 * S, s + 1];
      const e = [];
      for (let q = 0; q < 4; q++) if (((k >> q) & 1) !== ((k >> ((q + 1) % 4)) & 1)) e.push(rob[q]);
      for (let q = 0; q < e.length; q += 2) {
        vez(e[q], e[q + 1]);
        vez(e[q + 1], e[q]);
      }
    }
  const na = (e) => {
    const a = e >> 1;
    const b = a + (e & 1 ? S : 1);
    const d = (t - F[a]) / (F[b] - F[a]);
    return tocka((a % S) + (e & 1 ? 0 : d), floor(a / S) + (e & 1 ? d : 0));
  };
  let pot = "";
  while (sosedi.size) {
    const zac = sosedi.keys().next().value;
    let e = zac;
    let prej = null;
    let x0 = null;
    let y0 = 0;
    let zanka = "";
    let tock = 0;
    do {
      const [x, y] = na(e).map((v) => round(v * 10));
      if (x0 === null) zanka = `M${x / 10} ${y / 10}l`;
      else if (hypot(x - x0, y - y0) < 14) {
        // zelo kratke korake izpustimo, slika je enaka in zapis krajši
        [prej, e] = [e, naslednji(sosedi, e, prej)];
        continue;
      } else {
        zanka += `${(x - x0) / 10} ${(y - y0) / 10} `;
        tock++;
      }
      [x0, y0] = [x, y];
      [prej, e] = [e, naslednji(sosedi, e, prej)];
    } while (e !== undefined && e !== zac);
    if (tock > 1) pot += `${zanka}z`; // drobci pod ločljivostjo mreže
  }
  return pot;
};
const naslednji = (sosedi, e, prej) => {
  const s = sosedi.get(e);
  sosedi.delete(e);
  return s && (s[0] === prej ? s[1] : s[0]);
};

/** Pri orbitalah s so plastnice krogi: polmeri, kjer je R·Y = ±t. */
const krogi = (o, L, pol, t, cx, cy) => {
  const S = 1200;
  const F = (i) => o.R(L * (i / S) ** 2) * Y0 - t;
  const G = (i) => -o.R(L * (i / S) ** 2) * Y0 - t;
  return [F, G].map((f) => {
    let pot = "";
    for (let i = 1, a = f(0); i <= S; i++) {
      const b = f(i);
      if (a * b < 0) {
        const q = r1(pol * ((i - 1 + a / (a - b)) / S) ** 2);
        pot += `M${r1(cx - q)} ${cy}a${q} ${q} 0 1 0 ${r1(2 * q)} 0a${q} ${q} 0 1 0 ${r1(-2 * q)} 0z`;
      }
      a = b;
    }
    return pot;
  });
};

/** Vse, kar je odvisno le od orbitale. */
const SHRANJENE = {};
const orbitala = (n, l, u) => {
  const kljuc = `${n},${l},${u}`;
  if (SHRANJENE[kljuc]) return SHRANJENE[kljuc];
  const R = radialni(n, l);
  const K = KOTNI[`${l},${u}`];
  const G = kotniDelez(l, u);
  const naj = n * (3 * n + 12);
  const r = Float64Array.from({ length: TOCK + 1 }, (_, i) => naj * (i / TOCK) ** 2);
  const Rr = r.map(R);
  const w = r.map((x, i) => (x * x * Rr[i] ** 2 * (r[min(TOCK, i + 1)] - r[max(0, i - 1)])) / 2);
  /** prag: |ψ| na ploskvi */
  const delez = (prag) => w.reduce((v, x, i) => v + x * G(prag / (abs(Rr[i]) * K.naj + 1e-300)), 0);
  const prag = (f) => {
    let a = -40;
    let b = 0;
    for (let i = 0; i < 40; i++) {
      const c = (a + b) / 2;
      if (delez(exp(c)) > f) a = c;
      else b = c;
    }
    return exp((a + b) / 2);
  };
  const doseg = (p) => {
    let i = TOCK;
    while (i > 0 && abs(Rr[i]) * K.naj < p) i--;
    let [a, b] = [r[i], r[min(TOCK, i + 1)]];
    for (let q = 0; q < 30; q++) {
      const c = (a + b) / 2;
      if (abs(R(c)) * K.naj < p) b = c;
      else a = c;
    }
    return a;
  };
  const vozli = [];
  for (let i = 2; i <= TOCK; i++)
    if (Rr[i] * Rr[i - 1] < 0) {
      let [a, b] = [r[i - 1], r[i]];
      for (let q = 0; q < 40; q++) {
        const c = (a + b) / 2;
        if (R(c) * Rr[i - 1] > 0) a = c;
        else b = c;
      }
      vozli.push(a);
    }
  return (SHRANJENE[kljuc] = { n, l, u, R, K, G, prag, delez, doseg, vozli, ravni: RAVNI.map(prag), povprecje: (3 * n * n - l * (l + 1)) / 2, poti: {} });
};
/** Rob slike: isti za vse orbitale z istim n, da se velikosti dajo primerjati; ob robu je prostor za oznaki osi. */
const ROB = {};
const rob = (n) => (ROB[n] ||= 1.15 * max(...[0, 1, 2].filter((l) => l < n).map((l) => ((o) => o.doseg(o.prag(0.99)))(orbitala(n, l, 0)))));
const lep = (v) => [1, 2, 5, 10, 20, 50].findLast((x) => x <= v) || 1;

export const SKICE = {};

SKICE.orbitala = (root) => {
  const el = root.querySelector(".skica");
  const [svg, svgG] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v);
  const drs = el.querySelector('[data-d="f"]');
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 244;
  const HG = 128;

  let faza = "napoved";
  let krog = 1; // 1 = vozli, 2 = ploskev z 99 %
  let znaPloskev = false;
  let [n, l, u] = [3, 1, 0];
  let f = 0.9;
  let izbira = {};
  let pavza = false;
  let anim = 0;

  const nastavi = (x) => {
    faza = x;
    el.dataset.faza = x;
  };
  const cakamo = () => faza === "napoved" && krog === 1;

  const prerez = () => {
    const W = svg.clientWidth;
    const o = orbitala(n, l, u);
    const L = rob(n);
    const cx = W / 2;
    const cy = H / 2;
    const pol = min(W, H) / 2 - 4;
    const mer = pol / L;
    const kljuc = `${W}`;
    // Mreža: indeks 0 … 2M, razdalja od jedra raste kot potenca 1,8, zato so tudi notranji vozli gladki.
    const lega = (i, j) => {
      const a = (i / M - 1) * 1.02;
      const b = (1 - j / M) * 1.02;
      const q = hypot(a, b) ** 0.8;
      return [a * q, b * q];
    };
    const tocka = (i, j) => {
      const [a, b] = lega(i, j);
      return [cx + a * pol, cy - b * pol];
    };
    const plastnici = (t) => (l ? [plastnica(o.F, t, tocka), plastnica(o.nF, t, tocka)] : krogi(o, L, pol, t, cx, cy));
    if (l && !o.F) {
      const S = 2 * M + 1;
      o.F = new Float64Array(S * S);
      for (let j = 0; j < S; j++)
        for (let i = 0; i < S; i++) {
          const [a, b] = lega(i, j);
          const q = hypot(a, b);
          o.F[j * S + i] = o.R(q * L) * (q ? o.K.y(a / q, b / q) : o.K.y(0, 1));
        }
      o.nF = o.F.map((x) => -x);
    }
    o.poti[kljuc] ||= o.ravni.map(plastnici);
    let osi = `<path class="mr" d="M${r1(cx - pol)} ${cy}H${r1(cx + pol)}M${r1(cx)} ${cy - pol}V${cy + pol}"/>`;
    osi += T(cx + pol - 2, cy - 6, "x", "de mu ob") + T(cx + 7, 14, u === 2 ? "y" : "z", "mu ob");
    const e = lep(L / 2.5);
    osi += `<path class="os" d="M${r1(W - 10 - e * mer)} ${H - 12}v5h${r1(e * mer)}v-5"/>` + T(W - 10 - (e * mer) / 2, H - 14, `${st(e)} a`, "sr mu ob");
    const kaj = (ff) => {
      let a = "";
      RAVNI.forEach((x, i) => {
        if (faza === "tece" && krog === 1 && x > ff) return;
        const [p, q] = o.poti[kljuc][i];
        if (p) a += `<path class="plus" fill-rule="evenodd" d="${p}"/>`;
        if (q) a += `<path class="minus" fill-rule="evenodd" d="${q}"/>`;
      });
      const c = o.prag(ff);
      a += `<path class="meja" d="${plastnici(c).join("")}"/>`;
      if (faza !== "tece" || krog > 1) {
        for (const v of o.vozli) a += `<circle class="vozel" cx="${r1(cx)}" cy="${cy}" r="${r1(v * mer)}"/>`;
        for (const k of o.K.vozli) {
          const [dx, dy] = [pol * Math.cos((k * PI) / 180), pol * Math.sin((k * PI) / 180)];
          a += `<path class="vozel" d="M${r1(cx - dx)} ${r1(cy + dy)}L${r1(cx + dx)} ${r1(cy - dy)}"/>`;
        }
      }
      a += T(6, 18, "ψ &gt; 0", "tplus ob");
      if (n > 1) a += T(6, 36, "ψ &lt; 0", "tminus ob");
      return a;
    };
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("aria-label", cakamo() ? "Osi prereza skozi jedro. Orbitala se nariše po napovedi." : faza === "tece" && krog === 1 ? "Orbitala se riše." : `Prerez orbitale. ${kajVozli()} Ploskev z ${st(100 * f)} % verjetnosti sega do ${st(o.doseg(o.prag(f)), 1)} a.`);
    g("prerez").innerHTML = cakamo() ? `${osi}<g class="odg">${kaj(0.9)}</g><g class="navod">${T(cx + 30, cy - 34, "?", "sr mu velik")}</g><circle class="jedro" cx="${r1(cx)}" cy="${cy}" r="2.5"/>` : `${osi}${kaj(f)}<circle class="jedro" cx="${r1(cx)}" cy="${cy}" r="2.5"/>`;
  };

  const graf = () => {
    const W = svgG.clientWidth;
    const o = orbitala(n, l, u);
    const L = rob(n);
    const [x0, x1, y0, y1] = [10, W - 12, HG - 26, 12];
    const X = (r) => x0 + (r / L) * (x1 - x0);
    const N = 160;
    const P = Array.from({ length: N + 1 }, (_, i) => {
      const r = L * (i / N) ** 1.4;
      return [r, (r * o.R(r)) ** 2, abs(o.R(r)) * o.K.naj];
    });
    const naj = max(...P.map((p) => p[1]));
    const Y = (v) => y0 - (v / naj) * (y0 - y1);
    const korak = lep(L / 3.5);
    let osi = `<path class="os" d="M${x0} ${y0}H${W - 4}"/>`;
    for (let r = 0; r < L * 0.93; r += korak) osi += `<path class="os" d="M${r1(X(r))} ${y0}v5"/>` + T(X(r), y0 + 19, st(r), "sr mu");
    osi += T(W - 4, y0 + 19, "r/a", "de mu");
    const kaj = (ff) => {
      const c = o.prag(ff);
      const crta = P.map(([r, p]) => `${r1(X(r))} ${r1(Y(p))}`).join("L");
      const not = P.map(([r, p, a]) => `${r1(X(r))} ${r1(Y(p * o.G(c / (a + 1e-300))))}`).join("L");
      let a = `<path class="znotraj" d="M${x0} ${y0}L${not}V${y0}z"/>`;
      if (faza !== "tece" || krog > 1) {
        a += `<path class="gost" d="M${crta}"/>`;
        for (const v of o.vozli) a += `<path class="vozel" d="M${r1(X(v))} ${y0}V${y1 + 4}"/>`;
      }
      return a;
    };
    svgG.setAttribute("viewBox", `0 0 ${W} ${HG}`);
    svgG.setAttribute("aria-label", cakamo() ? "Osi radialne gostote. Krivulja se nariše po napovedi." : faza === "tece" && krog === 1 ? "Radialna gostota se riše." : `Radialna gostota ima ${o.vozli.length ? `ničle pri ${o.vozli.map((v) => st(v, 1)).join("; ")} a` : "en sam vrh in nobene ničle vmes"}.`);
    g("graf").innerHTML = cakamo() ? `${osi}<g class="odg">${kaj(0.9)}</g><g class="navod">${T((x0 + x1) / 2, 60, "?", "sr mu velik")}</g>` : osi + kaj(f);
  };

  const slika = () => {
    if (!svg.clientWidth) return;
    prerez();
    graf();
  };
  const stevila = () => {
    const o = orbitala(n, l, u);
    m("prerez", u === 2 ? "v ravnini <i>xy</i>" : "v ravnini <i>xz</i>");
    m("ime", `${n}${o.K.ime}`);
    m("del", cakamo() ? "?" : `${st(100 * f)} %`);
    m("doseg", cakamo() ? "?" : `${st(o.doseg(o.prag(f)), 1)} <i>a</i>`);
    m("tdoseg", `${st(o.doseg(o.prag(0.9)), 1)} <i>a</i>`);
    m("r", `${st(o.povprecje, 1)} <i>a</i>`);
    m("E", `${st(-EH / n ** 2, 2)} eV`);
    m("f", `${st(100 * f)} %`);
    drs.value = round(100 * f);
    drs.setAttribute("aria-valuetext", `${st(100 * f)} odstotkov`);
  };
  const kajVozli = () => {
    const o = orbitala(n, l, u);
    const k = o.vozli.length;
    const kr = k ? `Krogelni vozli: ${k}, pri ${o.vozli.map((v) => st(v, 1)).join("; ")} a.` : "Krogelnih vozlov ni.";
    return `${kr} ${l ? `Kotni: ${l}, ${o.K.opis}.` : "Kotnih ni."}`;
  };
  const povej = () => {
    let s = "";
    const o = orbitala(n, l, u);
    if (faza === "napoved") {
      const manjka = krog === 1 ? !(izbira.kr && izbira.ko) : !izbira.pl;
      gumb("pozeni").disabled = manjka;
      s = manjka ? (krog === 1 ? "Izberi orbitalo in napovej obe števili vozlov." : "Ploskev z 90 % je narisana. Odgovori na vprašanje.") : "Napoved je oddana.";
    } else if (faza === "tece") s = pavza ? "Ustavljeno." : krog === 1 ? "Barvamo od najgostejših krajev navzven …" : "Ploskev se širi, barve ostanejo …";
    else if (krog === 1) {
      const prav = +izbira.kr === o.vozli.length && +izbira.ko === l;
      s = `${kajVozli()} Tvoja napoved: ${izbira.kr} in ${izbira.ko}. ${prav ? "Drži." : "Ne drži."}`;
    } else if (izbira.pl) s = `Ploskev sega dlje, ⟨r⟩ in energija pa sta enaka. Tvoja napoved ${izbira.pl === "nic" ? "drži" : "ne drži"}: delež je izbira risarja.`;
    else s = `Ploskev zajame ${st(100 * f)} % verjetnosti in sega do ${st(o.doseg(o.prag(f)), 1)} a. Orbitala je ista.`;
    el.querySelector(".stanje").textContent = s;
    m("naloga", krog === 1 ? "Najprej izberi orbitalo in napovej njene vozle." : faza === "napoved" ? "Zdaj delež povečamo." : "Izbiraj delež in opazuj, kaj se spremeni in kaj ne.");
    for (const [k, v] of [["k1", krog === 1], ["k2", krog === 1], ["k3", krog === 2], ["prosto", krog === 2 || znaPloskev]]) el.querySelector(`[data-k="${k}"]`).hidden = !v;
    gumb("naprej").hidden = krog === 2 || znaPloskev;
    gumb("pozeni").textContent = krog === 1 ? "Nariši orbitalo" : "Premakni ploskev na 99 %";
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
    for (const b of el.querySelectorAll("[data-n]")) b.setAttribute("aria-pressed", String(+b.dataset.n === n));
    for (const b of el.querySelectorAll("[data-l]")) {
      b.setAttribute("aria-pressed", String(+b.dataset.l === l));
      b.disabled = +b.dataset.l >= n;
    }
    for (const b of el.querySelectorAll("[data-u]")) {
      b.setAttribute("aria-pressed", String(+b.dataset.u === u));
      b.disabled = +b.dataset.u > l;
    }
    for (const b of el.querySelectorAll("[data-f]")) b.setAttribute("aria-pressed", String(+b.dataset.f === round(100 * f)));
  };
  const vse = () => {
    slika();
    stevila();
    povej();
  };

  /** Na telefonu je gumb za zagon precej pod sliko: ob zagonu jo pripeljemo v pogled skupaj z gumbi pod njo. */
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const cilj = () => (krog === 1 ? 0.9 : 0.99);
  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    f = cilj();
    pavza = false;
    if (krog === 2) {
      znaPloskev = true;
      el.querySelector(".opazi").classList.add("vidno");
    }
    nastavi("konec");
    vse();
    if (fokus) (gumb("naprej").hidden ? drs : gumb("naprej")).focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    gumb("pavza").textContent = "Ustavi";
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return;
      const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      f += dt * (krog === 1 ? 0.16 : 0.03);
      if (f >= cilj()) return koncaj();
      slika();
      stevila();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  gumb("pozeni").addEventListener("click", () => {
    cancelAnimationFrame(anim);
    if (mirno.matches) {
      koncaj();
      return pokazi();
    }
    f = krog === 1 ? 0.02 : 0.9;
    nastavi("tece");
    vse();
    teci();
    pokazi();
    gumb("pavza").focus({ preventScroll: true });
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    cancelAnimationFrame(anim);
    pavza = true;
    gumb("pavza").textContent = "Nadaljuj";
    povej();
  });
  gumb("naprej").addEventListener("click", () => {
    krog = 2;
    nastavi("napoved");
    vse();
    el.querySelector('[data-q="pl"]').focus({ preventScroll: true });
  });
  gumb("druga").addEventListener("click", () => {
    krog = 1;
    izbira = {};
    f = 0.9;
    nastavi("napoved");
    vse();
    el.querySelector('[data-n][aria-pressed="true"]').focus({ preventScroll: true });
  });
  const izberi = (a, b, c) => {
    l = min(b, a - 1);
    u = min(c, l);
    n = a;
    izbira = {};
    vse();
  };
  for (const b of el.querySelectorAll("[data-n]")) b.addEventListener("click", () => izberi(+b.dataset.n, l, u));
  for (const b of el.querySelectorAll("[data-l]")) b.addEventListener("click", () => izberi(n, +b.dataset.l, u));
  for (const b of el.querySelectorAll("[data-u]")) b.addEventListener("click", () => izberi(n, l, +b.dataset.u));
  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  const delez = (v) => {
    f = v / 100;
    delete izbira.pl;
    if (krog === 1) krog = 2;
    vse();
  };
  drs.addEventListener("input", () => delez(+drs.value));
  for (const b of el.querySelectorAll("[data-f]")) b.addEventListener("click", () => delez(+b.dataset.f));

  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
