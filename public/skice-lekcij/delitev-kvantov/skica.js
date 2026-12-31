// Interaktivna skica lekcije Boltzmannova porazdelitev: N oscilatorjev si deli N kvantov, a od njih je telo A.
// Število razporeditev q kvantov po a oscilatorjih je C(q + a − 1, a − 1); vse so enako verjetne.
const { min, max, round } = Math;
const NAJ = 9; // največ narisanih kvantov v A
const HITROST = 1.6; // stolpcev na sekundo

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false });
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
/** Širina slike; med odpiranjem lekcije je lahko za hip skoraj nič. */
const sirina = (svg) => max(280, svg.clientWidth || 328);
const NAD = "⁰¹²³⁴⁵⁶⁷⁸⁹";
const eksp = (v) => {
  const [m, e] = v.toExponential(1).split("e");
  return `${m.replace(".", ",")}\u2009·\u200910${e.replace("+", "").replace("-", "⁻").replace(/\d/g, (c) => NAD[c])}`;
};
const celo = (v) => (v < 1e6 ? st(round(v), 0).replace(/(\d{2})(\d{3})$/, "$1\u202f$2") : eksp(v));
const verj = (v) => (v < 0.0005 ? eksp(v) : st(v, 3));
const kvantov = (n) => `${n} ${["kvantov", "kvant", "kvanta", "kvanti", "kvanti"][n] || "kvantov"}`;

const nacinov = (q, a) => {
  let v = 1;
  for (let i = 1; i <= q; i++) v = (v * (a - 1 + i)) / i;
  return v;
};
/** Zaporedje, v kateri oscilator gre naslednji kvant: vsaka začetna skupina je ena od enako verjetnih razporeditev. */
const vrstni = (koliko, a, seme) => {
  const n = Array(a).fill(0);
  let s = seme;
  return Array.from({ length: koliko }, (_, k) => {
    s = (s * 16807) % 2147483647;
    let r = (s / 2147483647) * (k + a);
    let i = 0;
    while (i < a - 1 && (r -= n[i] + 1) >= 0) i++;
    n[i]++;
    return i;
  });
};

export const SKICE = {};

SKICE.delitev = (root) => {
  const el = root.querySelector(".skica");
  const svgT = el.querySelector('[data-s="telesi"]');
  const svgG = el.querySelector('[data-s="graf"]');
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const drsnik = el.querySelector('[data-d="a"]');
  const velikost = el.querySelector('[data-l="velikost"]');
  const rocaj = el.querySelector(".rocaj");
  const vrednost = rocaj.querySelector(".vrednost");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const KONEC = NAJ + 1;

  let N = 9; // oscilatorjev in kvantov skupaj
  let a = 3;
  let napoved = true;
  let p = 5; // napovedana delitev
  let q = 2; // delitev na sliki po napovedi
  let premaknjen = false;
  let oddano = null; // { N, a, p }
  let t = KONEC; // koliko stolpcev je že narisanih
  let anim = 0;
  const videni = new Set();

  const oa = (n) => nacinov(n, a);
  const ob = (n) => nacinov(N - n, N - a);
  const P = (n) => (oa(n) * ob(n)) / nacinov(N, N);
  const vrh = () => {
    let i = 0;
    for (let n = 1; n <= NAJ; n++) if (P(n) > P(i) * (1 + 1e-9)) i = n;
    return i;
  };
  /** Črtice neskončno velikega telesa B pridejo šele z velikim telesom, sicer bi izdale njegov izid. */
  const crtice = () => N === 50 || videni.has("1;50");
  const konec = () => !anim && t >= KONEC;
  const zdaj = () => (napoved ? p : t < KONEC ? min(NAJ, Math.floor(t)) : q);
  const veljavna = () => oddano && oddano.N === N && oddano.a === a;

  const telesi = (W, n) => {
    const vrzel = 26;
    const pa = N === 9 ? (W - 16 - vrzel) / 9 : 26;
    const pb = (W - 16 - vrzel - pa * a) / (N - a);
    const xb = 8 + pa * a + vrzel;
    const dno = 106;
    let s = `<rect class="posoda a" x="8" y="22" width="${r1(pa * a)}" height="${dno - 19}" rx="5"/><rect class="posoda b" x="${r1(xb)}" y="22" width="${r1(pb * (N - a))}" height="${dno - 19}" rx="5"/>`;
    const kupcek = (x0, korak, koliko, od, k, seme) => {
      const visina = Array(od).fill(0);
      const r = min(3.9, korak * 0.4);
      for (const i of vrstni(N, od, seme).slice(0, koliko)) s += `<circle class="${k}" cx="${r1(x0 + korak * (i + 0.5))}" cy="${r1(dno - 5 - 8.6 * visina[i]++)}" r="${r1(r)}"/>`;
      for (let i = 0; i < od; i++) s += `<path class="os" d="M${r1(x0 + korak * (i + 0.18))} ${dno}h${r1(korak * 0.64)}"/>`;
    };
    kupcek(8, pa, n, a, "ka", 11);
    kupcek(xb, pb, N - n, N - a, "kb", 5);
    s += T(8, 14, `A: ${kvantov(n)}`, "k") + T(W - 8, 14, `B: ${kvantov(N - n)}`, "k de");
    return s;
  };

  const narisiTelesi = () => {
    const W = sirina(svgT);
    const n = napoved ? p : zdaj();
    const omega = (x) => `Ω<tspan dy="3" font-size="10">${x}</tspan><tspan dy="-3"> </tspan>`;
    const zm = (i) => T(W / 2, 129, `${omega("A")}· ${omega("B")}= ${celo(oa(i))} · ${celo(ob(i))} = ${celo(oa(i) * ob(i))}`, "sr");
    // Pred napovedjo slika sledi gumbu, v tisku pa pokaže najverjetnejšo delitev.
    let s = "";
    if (napoved) s = `<g class="pred navod">${telesi(W, p)}${T(W / 2, 129, "koliko razporeditev je takih?", "sr mu")}</g><g class="odg">${telesi(W, q)}${zm(q)}</g>`;
    else s = telesi(W, n) + zm(n);
    svgT.setAttribute("viewBox", `0 0 ${W} 138`);
    svgT.setAttribute("aria-label", napoved || konec() ? `Telo A ima ${kvantov(n)}, telo B ${kvantov(N - n)}.` : "Telesi si izmenjujeta kvante.");
    g("telesi").innerHTML = s;
  };

  const narisiGraf = () => {
    const W = sirina(svgG);
    const L = 36;
    const korak = (W - L - 6) / KONEC;
    const X = (n) => L + korak * (n + 0.5);
    const DNO = 142;
    const Y = (v) => DNO - 230 * v;
    let s = "";
    for (let i = 0; i <= 5; i++) s += `<path class="mr" d="M${L} ${Y(i / 10)}H${W - 6}"/>` + T(L - 6, Y(i / 10) + 4.5, st(i / 10, 1), "de mu");
    const n = zdaj();
    s += `<rect class="pas navod" x="${r1(X(n) - korak / 2)}" y="${Y(0.5)}" width="${r1(korak)}" height="${DNO - Y(0.5)}"/>`;
    let o = "";
    let napisi = "";
    for (let i = 0; i <= NAJ; i++) {
      const del = min(1, max(0, t - i));
      const v = P(i) * del;
      if (v) o += `<rect class="st ${i === (napoved ? q : n) ? "izb" : ""}" x="${r1(X(i) - korak * 0.36)}" y="${r1(min(DNO - 1, Y(v)))}" width="${r1(korak * 0.72)}" height="${r1(max(1, DNO - Y(v)))}"/>`;
      if (a !== 1 || del < 1) continue;
      const meja = 2 ** -(i + 1);
      if (crtice()) o += `<path class="mej" d="M${r1(X(i) - korak * 0.46)} ${r1(Y(meja))}h${r1(korak * 0.92)}"/>`;
      // Razmerja pišemo le pri prvih stolpcih: naprej so stolpci prenizki in napisi bi se prekrivali.
      if (i && i <= 4) napisi += T(X(i), Y(max(crtice() ? meja : 0, P(i))) - (i === 3 ? 11 : 6), st(P(i) / P(i - 1), 2), "sr ob");
    }
    if (!napoved && veljavna()) {
      const x = X(oddano.p);
      napisi = `<g class="navod"><path class="naps" d="M${r1(x)} 20V${DNO}"/>${T(min(max(x, L + 27), W - 32), 14, "napoved", "sr k napt")}</g>${napisi}`;
    }
    s += `<g class="odg">${o}${napisi}</g><path class="os" d="M${L} ${DNO}H${W - 6}"/>`;
    for (let i = 0; i <= NAJ; i++) s += T(X(i), DNO + 17, i, !napoved && i === n ? "sr k" : "sr mu");
    s += T((L + W - 6) / 2, DNO + 35, "kvantov v telesu A", "sr mu");
    svgG.setAttribute("viewBox", `0 0 ${W} 230`);
    svgG.setAttribute("aria-label", !napoved && konec() ? `Verjetnosti za 0 do 9 kvantov v telesu A: ${Array.from({ length: KONEC }, (_, i) => verj(P(i))).join("; ")}.${a === 1 ? ` Razmerja prvih petih stolpcev: ${[1, 2, 3, 4].map((i) => st(P(i) / P(i - 1), 2)).join("; ")}.` : ""}` : "Graf verjetnosti");
    g("graf").innerHTML = s;
    // Gumb ostane isti element: menjata se le lega in število, sicer bi se poteg s prstom prekinil.
    rocaj.setAttribute("transform", `translate(${r1(min(W - 40, max(40, X(n))))} 205)`);
    rocaj.classList.toggle("skrit", !napoved && !konec());
    rocaj.setAttribute("aria-valuenow", n);
    rocaj.setAttribute("aria-valuetext", napoved || !konec() ? kvantov(n) : `${kvantov(n)}, verjetnost ${verj(P(n))}`);
    vrednost.textContent = n;
  };

  const slika = () => {
    const n = napoved ? q : zdaj();
    m("uvod", N === 9 ? "Devet enakih oscilatorjev si deli devet kvantov energije." : "Petdeset enakih oscilatorjev si deli petdeset kvantov energije.");
    m("oa", celo(oa(n)));
    m("ob", celo(ob(n)));
    m("z", celo(oa(n) * ob(n)));
    m("p", verj(P(n)));
    m("fa", `${st(oa(n + 1) / oa(n), 2)}-krat`);
    m("fb", n < N ? `${st(ob(n) / ob(n + 1), 2)}-krat` : "–");
    m("a", a);
    drsnik.value = a;
    drsnik.setAttribute("aria-valuetext", `${a} od 9`);
    el.querySelector(".leg").hidden = a !== 1;
    el.querySelector("[data-c]").hidden = !crtice();
    el.querySelector("[data-v]").hidden = N !== 50;
    velikost.hidden = N !== 9 || !videni.has("3;9") || !videni.has("1;9");
    narisiTelesi();
    narisiGraf();
  };

  const povej = () => {
    let z;
    if (napoved) z = premaknjen ? `Tvoja napoved: ${kvantov(p)} v telesu A. Preštej razporeditve.` : "Povleci oranžni gumb ali ga premakni s puščicama levo in desno.";
    else if (!konec()) z = anim ? "Kvanti prehajajo iz B v A, razporeditve se štejejo …" : "Ustavljeno.";
    else {
      const v = vrh();
      z = `Največ razporeditev je pri ${v}, verjetnost je ${verj(P(v))}.`;
      if (veljavna()) z = `Tvoja napoved: ${oddano.p}. ${oddano.p === v ? "Drži." : P(oddano.p) > 0.95 * P(v) ? "Skoraj." : "Ne drži."} ${z}`;
    }
    el.querySelector(".stanje").textContent = z;
    gumb("vklopi").disabled = !premaknjen;
    gumb("pavza").textContent = anim ? "Ustavi" : t < KONEC ? "Nadaljuj" : "Ponovi";
    for (const b of el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === `${a};${N}`));
    const vrsta = N === 50 ? "velik" : a === 1 ? "ena" : a === 3 ? "tri" : "drugo";
    m("drugo", `V telesu A je povprečno toliko kvantov, kolikor ima oscilatorjev, torej ${a}. Vrh je pri ${vrh()}. Čim manjše je telo A, tem bliže ničli je vrh.`);
    el.querySelector(".opazi").classList.toggle("vidno", !napoved && konec());
    for (const o of el.querySelectorAll("[data-o]")) o.classList.toggle("vidno", o.dataset.o === vrsta);
  };
  const vse = () => {
    slika();
    povej();
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    t = KONEC;
    q = vrh();
    videni.add(`${a};${N}`);
    vse();
  };
  const teci = () => {
    ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return ustavi();
      if (prej) t = min(KONEC, t + (HITROST * min(50, ura - prej)) / 1000);
      prej = ura;
      if (t >= KONEC) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    vse();
  };
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" });

  const novaNapoved = () => {
    ustavi();
    napoved = true;
    premaknjen = false;
    oddano = null;
    p = 5;
    t = KONEC;
    q = vrh();
    el.setAttribute("data-napoved", "");
    vse();
    pokazi();
  };

  gumb("vklopi").addEventListener("click", () => {
    napoved = false;
    oddano = { N, a, p };
    el.removeAttribute("data-napoved");
    t = 0;
    gumb("pavza").focus({ preventScroll: true });
    teci();
    pokazi();
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      return vse();
    }
    if (t >= KONEC) t = 0;
    teci();
    pokazi();
  });
  gumb("nova").addEventListener("click", () => {
    novaNapoved();
    rocaj.focus({ preventScroll: true });
  });
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      [a, N] = b.dataset.p.split(";").map(Number);
      novaNapoved();
    });
  drsnik.addEventListener("input", () => {
    a = +drsnik.value;
    koncaj();
  });

  // Gumb pod grafom: pred preštevanjem je to napoved, potem pregled posameznih delitev.
  const nastavi = (v) => {
    if (!napoved && !konec()) return;
    v = min(NAJ, max(0, round(v)));
    if (napoved) {
      p = v;
      premaknjen = true;
      return vse();
    }
    q = v;
    slika();
  };
  let zamik = null;
  const lega = (e) => {
    const r = svgG.getBoundingClientRect();
    return ((e.clientX - r.left) / (r.width - 42)) * KONEC;
  };
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    if (!napoved && !konec()) return;
    zamik = lega(e) - zdaj();
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (zamik !== null) nastavi(lega(e) - zamik);
  });
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (zamik = null));
  rocaj.addEventListener("keydown", (e) => {
    const n = zdaj();
    const k = { ArrowUp: n + 1, ArrowRight: n + 1, ArrowDown: n - 1, ArrowLeft: n - 1, PageUp: n + 3, PageDown: n - 3, Home: 0, End: NAJ }[e.key];
    if (k === undefined) return;
    e.preventDefault();
    nastavi(k);
  });

  vse();
  let sir = 0;
  new ResizeObserver(() => {
    const s = svgG.clientWidth;
    if (s && s !== sir) {
      sir = s;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
