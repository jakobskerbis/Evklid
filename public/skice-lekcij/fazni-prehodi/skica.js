// Interaktivna skica lekcije o faznih ravnotežjih: led pri stalnem tlaku segrevamo in sledimo poti po faznem diagramu.
// Krivulja izparevanja gre skozi parne tlake iz lekcije (vmes Clausius-Clapeyronova enačba), krivulja sublimacije je iz
// trojne točke in sublimacijske entalpije (Primer 4), meja led–voda iz Clapeyronovega naklona.
const { abs, exp, log, log10, sin } = Math;
const K = 273.15;
const T3 = 273.16;
const P3 = 0.6117; // kPa
const SUB = 51100 / 8.314; // K
const NAKLON = -1.35e4; // kPa/K, taljenje
const VODA = [[T3, P3], [20 + K, 2.34], [40 + K, 7.38], [60 + K, 19.9], [80 + K, 47.4], [100 + K, 101.3], [121 + K, 205]];
const TLAKI = [0.01, 0.02, 0.05, 0.1, 0.2, 0.5, P3, 0.7, 1, 2, 5, 10, 20, 50, 101.3, 205, 500];

/** Vrednost med znanima točkama, kjer je ln p linearna funkcija 1/T. */
const odsek = (preveri) => {
  let i = 1;
  while (i < VODA.length - 1 && preveri(VODA[i])) i++;
  const [[ta, pa], [tb, pb]] = [VODA[i - 1], VODA[i]];
  return { ta, pa, b: log(pb / pa) / (1 / tb - 1 / ta) };
};
/** Parni tlak (kPa) ledu oziroma vode pri temperaturi v kelvinih. */
const parni = (t) => {
  if (t < T3) return P3 * exp(-SUB * (1 / t - 1 / T3));
  const { ta, pa, b } = odsek(([tt]) => tt < t);
  return pa * exp(b * (1 / t - 1 / ta));
};
/** Prehodi pri tlaku p, od nizke temperature navzgor: [temperatura v °C, faza pod njo, faza nad njo]. */
const prehodi = (p) => {
  if (p === P3) return [[0.01, "led", "para"]];
  if (p < P3) return [[1 / (1 / T3 - log(p / P3) / SUB) - K, "led", "para"]];
  const { ta, pa, b } = odsek(([, pp]) => pp < p);
  return [
    [T3 + (p - P3) / NAKLON - K, "led", "voda"],
    [1 / (1 / ta + log(p / pa) / b) - K, "voda", "para"],
  ];
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const stopinj = (t) => `${st(abs(t) < 0.5 ? 0 : t, 0)}\u00a0°C`;
const tlak = (p) => (p >= 100 ? st(p, p % 1 ? 1 : 0) : p >= 10 ? st(p, 0) : p >= 1 ? st(p, 1).replace(/,0$/, "") : p >= 0.1 ? st(p, 2).replace(/0$/, "") : st(p, p >= 0.0095 ? 2 : 4)) + " kPa";
const parniTlak = (p) => (p >= 100 ? st(p, 0) : p >= 10 ? st(p, 1) : p >= 0.1 ? st(p, 2) : st(p, p >= 0.01 ? 3 : 4)) + " kPa";
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const IMENA = { led: "led", voda: "voda", para: "para" };
const GLAGOL = { "led-voda": "Led se tali", "voda-para": "Voda vre", "led-para": "Led sublimira" };

export const SKICE = {};

SKICE.segrevanje = (root) => {
  const el = root.querySelector(".skica");
  const [diagram, posoda] = el.querySelectorAll(".oder svg");
  const [dP, dT] = ["p", "t"].map((k) => el.querySelector(`[data-d="${k}"]`));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);

  const narisiDiagram = (p, t, pot) => {
    const W = diagram.clientWidth;
    const H = 270;
    const X = (x) => 50 + ((x + 60) / 220) * (W - 64);
    const Y = (q) => 232 - ((log10(q) + 3) / 6) * 206;
    let a = T(10, 14, "p [kPa]", "mu");
    for (const [q, s] of [[0.01, "0,01"], [0.1, "0,1"], [1, "1"], [10, "10"], [100, "100"], [1000, "1000"]]) a += `<path class="mr" d="M50 ${r2(Y(q))}H${r2(X(160))}"/>` + T(44, Y(q) + 4.5, s, "de mu");
    for (const x of [-40, 0, 40, 80, 120]) a += `<path class="mr" d="M${r2(X(x))} 232V26"/>` + T(X(x), 249, st(x, 0), "sr");
    a += T(X(160), 265, "T [°C]", "de mu");
    const kriv = (od, do_) => {
      let d = "";
      for (let i = 0; i <= 80; i++) {
        const x = od + ((do_ - od) * i) / 80;
        d += `${i ? "L" : "M"}${r2(X(x))} ${r2(Y(parni(x + K)))}`;
      }
      return d;
    };
    a += `<path class="kr" d="${kriv(-60, 0.01)}"/><path class="kr" d="${kriv(0.01, 160)}"/><path class="kr" d="M${r2(X(0.01))} ${r2(Y(P3))}L${r2(X(0.01 + 1000 / NAKLON))} ${Y(1000)}"/>`;
    a += `<path class="izo" d="M50 ${r2(Y(p))}H${r2(X(160))}"/><path class="pot" d="M${r2(X(-60))} ${r2(Y(p))}H${r2(X(t))}"/><path class="os" d="M50 26V232H${r2(X(160))}"/>`;
    for (const [x] of pot) a += `<circle class="pre" cx="${r2(X(x))}" cy="${r2(Y(p))}" r="5"/>`;
    a += `<circle class="tu" cx="${r2(X(t))}" cy="${r2(Y(p))}" r="8"/>`;
    // Napisi področij se umaknejo poti.
    a += T(X(-32), Y(p > 4 && p < 30 ? 200 : 12), "LED", "sr k ob") + T(X(32), Y(p > 80 ? 40 : 200), "VODA", "sr k ob") + T(X(100), Y(p > 0.15 && p < 0.9 ? 0.04 : 0.32), "PARA", "sr k ob");
    diagram.setAttribute("viewBox", `0 0 ${W} ${H}`);
    diagram.setAttribute("height", H);
    diagram.innerHTML = a;
  };

  const narisiPosodo = (faze, p) => {
    const W = posoda.clientWidth;
    const H = 270;
    const x1 = W / 2 - 74;
    const x2 = W / 2 + 74;
    const dno = 246;
    const para = faze.includes("para");
    const bat = para ? (faze.length > 1 ? 130 : 92) : 190; // spodnja ploskev bata
    let a = T(W / 2, 14, `zunanji tlak ${tlak(p)}`, "sr");
    for (const dx of [-46, 0, 46]) a += `<path class="sila" d="M${W / 2 + dx} 22V${bat - 18}m-5 -7l5 7l5 -7"/>`;
    const gladina = 206;
    const imaVodo = faze.includes("voda");
    if (imaVodo) {
      const vrh = para ? gladina : bat;
      a += `<rect class="voda" x="${x1}" y="${vrh}" width="148" height="${dno - vrh}"/>`;
    }
    if (faze.includes("led")) {
      // Sam led napolni prostor pod batom, z drugo fazo ostane manjša kocka (na vodi plava).
      const y = faze.length === 1 ? bat : imaVodo ? (para ? 200 : 192) : 212;
      const [xa, xb] = faze.length === 1 ? [x1, x2] : [W / 2 - 34, W / 2 + 26];
      const yb = faze.length === 1 ? dno : y + 34;
      a += `<rect class="led" x="${xa}" y="${y}" width="${xb - xa}" height="${yb - y}" rx="${faze.length === 1 ? 0 : 5}"/>`;
      a += `<path class="raz" d="M${xa + 12} ${yb - 8}l12 -16l8 7M${xb - 22} ${y + 8}l-9 12l11 6"/>`;
    }
    if (para) {
      const y2 = imaVodo ? gladina : faze.length > 1 ? 208 : dno;
      const n = faze.length > 1 ? 14 : 22;
      // Raztreseni delci (mirni, zlati rez), da je para vidna tudi brez barve.
      for (let i = 0; i < n; i++) a += `<circle class="pl" cx="${r2(x1 + 10 + ((i * 0.618 + 0.13) % 1) * 128)}" cy="${r2(bat + 10 + ((i + 0.5) / n) * (y2 - bat - 22) + 3 * sin(i * 5))}" r="2.6"/>`;
    }
    a += `<path class="stena" d="M${x1} 60V${dno}H${x2}V60"/><rect class="bat" x="${x1 + 2}" y="${bat - 14}" width="144" height="14" rx="2"/>`;
    const nap = (y, s) => T(x2 + 10, y, s, "k");
    if (para) a += nap(faze.length > 1 ? 168 : 172, "para");
    if (imaVodo) a += nap(para ? 240 : faze.length > 1 ? 236 : 222, "voda");
    if (faze.includes("led")) a += nap(faze.length === 1 ? 222 : imaVodo ? (para ? 220 : 212) : 232, "led");
    posoda.setAttribute("viewBox", `0 0 ${W} ${H}`);
    posoda.setAttribute("height", H);
    posoda.innerHTML = a;
  };

  const slika = () => {
    if (!diagram.clientWidth) return;
    const p = TLAKI[+dP.value];
    const t = +dT.value;
    const vsi = prehodi(p);
    // Drsnik ima korak 1 °C: v pol stopinje od prehoda stojimo na meji.
    const na = vsi.find(([x]) => abs(x - t) <= 0.5);
    const prej = vsi.filter(([x]) => x < t && abs(x - t) > 0.5);
    const trojna = na && p === P3;
    const faze = trojna ? ["led", "voda", "para"] : na ? [na[1], na[2]] : [prej.length ? prej[prej.length - 1][2] : "led"];
    narisiDiagram(p, na ? na[0] : t, prej);
    narisiPosodo(faze, p);

    const F = 3 - faze.length;
    const imena = faze.map((f) => IMENA[f]).join(" + ");
    m("p", tlak(p));
    m("t", `${st(t, 0)} °C`);
    dP.setAttribute("aria-valuetext", tlak(p));
    dT.setAttribute("aria-valuetext", stopinj(t));
    m("f", imena);
    m("F", String(F));
    m("pi", `Parni tlak ${t + K < T3 ? "ledu" : "vode"} pri ${st(t, 0)} °C`);
    m("pp", parniTlak(na && na[2] === "para" ? p : parni(t + K)));
    diagram.setAttribute("aria-label", `Fazni diagram vode: točka pri ${stopinj(t)} in ${tlak(p)}, v ravnotežju: ${imena}.`);
    posoda.setAttribute("aria-label", `Posoda z batom pri tlaku ${tlak(p)}, v njej: ${imena}.`);
    const opis = prej.map(([x, a, b]) => (`${a}-${b}` === "led-voda" ? `Led se je stalil pri ${stopinj(x)}` : `${a}-${b}` === "voda-para" ? `voda je zavrela pri ${stopinj(x)}` : p === P3 ? `Led je v trojni točki pri ${stopinj(x)} prešel v paro` : `Led je sublimiral pri ${stopinj(x)}, tekočine ni bilo`));
    el.querySelector(".stanje").textContent = trojna
      ? "Trojna točka: led, voda in para so v ravnotežju hkrati. Ne temperature ne tlaka ne moreš izbrati sam."
      : na
        ? `${GLAGOL[`${na[1]}-${na[2]}`]}: fazi sta v ravnotežju. Pri tem tlaku je to mogoče samo pri ${stopinj(na[0])}.`
        : opis.length
          ? `${opis.join(", ")}.`
          : "Še vedno sam led. Segrevaj naprej.";
  };
  dP.addEventListener("input", slika);
  dT.addEventListener("input", slika);

  let sir = 0;
  new ResizeObserver(() => {
    const w = diagram.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
