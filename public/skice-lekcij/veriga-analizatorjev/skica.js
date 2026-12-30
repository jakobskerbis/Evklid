// Interaktivna skica lekcije Spin: veriga Stern-Gerlachovih analizatorjev z osmi v isti ravnini (kot od +z v stopinjah).
// Atom vstopi v stanju + vzdolž z. Izid + na naslednjem analizatorju ima verjetnost cos²(Δ/2), kjer je Δ kot med
// zadnjo osjo in novo; po izidu + je atom v stanju + vzdolž nove osi. Izide žrebamo atom za atomom, s semenom.
const { PI, cos, min, max, round, floor, ceil } = Math;
const N = 1000;
const NAJVEC = 18;
const SEME = 5;

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const odst = (d) => `${st(100 * d + 1e-9, 1)} %`;
const verjetnosti = (koti) => koti.map((a, i) => (1 + cos(((a - (i ? koti[i - 1] : 0)) * PI) / 180)) / 2);
const izracunaj = (koti) => verjetnosti(koti).reduce((p, q) => p * q, 1);
const enaki = (n) => Array.from({ length: n }, (_, i) => (180 * (i + 1)) / n);
/** Kot na sredini krajšega loka od a do b, na 5°: −180° in 180° sta ista smer, zato morata dati isti kot (AUDIT-379). */
export const vmesniKot = (a, b) => {
  const lok = 180 - ((((180 - b + a) % 360) + 360) % 360); // v (−180, 180]
  const k = Math.round((a + lok / 2) / 5) * 5;
  return (k > 180 ? k - 360 : k < -180 ? k + 360 : k) + 0; // + 0: brez izpisa »−0°«
};
const nakljucno = (a) => () => {
  a = (a + 0x6d2b79f5) | 0;
  let t = Math.imul(a ^ (a >>> 15), 1 | a);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
/** Za vsak atom zaporedna številka analizatorja, ki ga je ustavil; koti.length pomeni, da je prišel skozi vse. */
const poskus = (koti, stevilka) => {
  const p = verjetnosti(koti);
  const u = nakljucno((SEME + stevilka) * 7919 + koti.reduce((v, k, i) => v + (i + 1) * round(k), 0) * 101);
  return Array.from({ length: N }, () => {
    let i = 0;
    while (i < p.length && u() < p[i]) i++;
    return i;
  });
};

export const SKICE = {};

SKICE.veriga = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const g = el.querySelector('[data-g="slika"]');
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const drs = el.querySelector('[data-d="kot"]');
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const KROGI = { 1: [90, 0], 2: [90, 180], 3: enaki(6) };

  let faza = "napoved";
  let krog = 1; // 1 = x in z, 2 = −z z vstavljenim x, 3 = šest korakov, 4 = prosto
  let koti = KROGI[1];
  let stevilka = 0;
  let izidi = poskus(koti, stevilka);
  let n = 0; // koliko atomov je že končalo pot
  let let_ = null; // atom na poti: { s: opravljeni del poti v celicah }
  let izbran = 0;
  let pavza = false;
  let anim = 0;
  let izbira = {};

  const nastavi = (f) => {
    faza = f;
    el.dataset.faza = f;
  };
  /** Koliko od prvih j atomov je analizator i prepustil in ustavil. */
  const prestej = (j) => {
    const plus = new Array(koti.length).fill(0);
    const minus = new Array(koti.length).fill(0);
    for (let q = 0; q < j; q++) {
      for (let i = 0; i < izidi[q]; i++) plus[i]++;
      if (izidi[q] < koti.length) minus[izidi[q]]++;
    }
    return { plus, minus };
  };

  const postavitev = (W) => {
    const vVrsti = max(2, min(6, koti.length));
    const vrst = ceil(koti.length / vVrsti);
    const korak = koti.length > 6 ? 98 : 114;
    return { vVrsti, cw: (W - 8) / vVrsti, vrst, korak, H: 28 + vrst * korak, minusi: koti.length <= 6 };
  };
  const mesto = (W, i) => {
    const P = postavitev(W);
    return { x: 4 + P.cw * ((i % P.vVrsti) + 0.5), y: 28 + floor(i / P.vVrsti) * P.korak + 28 };
  };
  const stevke = (W, j) => {
    // curki in števila za prvih j atomov
    const P = postavitev(W);
    const { plus, minus } = prestej(j);
    let pod = "";
    let nad = "";
    const crta = (x1, x2, y, v) => (v ? `<path class="curek" style="stroke-width:${r1(1 + (7 * v) / max(j, 1))}" d="M${r1(x1)} ${y}H${r1(x2)}"/>` : "");
    koti.forEach((_, i) => {
      const { x, y } = mesto(W, i);
      pod += crta(x - P.cw / 2, x, y, i ? plus[i - 1] : j) + crta(x, x + P.cw / 2, y, plus[i]);
      if (minus[i]) pod += `<path class="stran" style="stroke-width:${r1(1 + (7 * minus[i]) / j)}" d="M${r1(x)} ${y}v24"/>`;
      nad += T(x, y + 59, `+ ${plus[i]}`, "plus sr");
      if (P.minusi) nad += T(x, y + 76, `− ${minus[i]}`, "minus sr");
    });
    return [pod, nad];
  };
  const slika = () => {
    const W = svg.clientWidth;
    if (!W) return;
    const P = postavitev(W);
    const prazno = faza === "napoved" && krog === 1;
    let a = `<path class="smerk" d="M8 26v-9H4l7-8 7 8h-4v9z"/>` + T(24, 18, "vstopajo atomi v stanju +z", "mu");
    for (let v = 0; v < P.vrst; v++) {
      const y = mesto(W, v * P.vVrsti).y;
      const zadnji = min(koti.length, (v + 1) * P.vVrsti) - 1;
      a += `<path class="pot" d="M4 ${y}H${r1(mesto(W, zadnji).x + P.cw / 2)}"/>`;
    }
    let nad = "";
    if (n || prazno) {
      const [p, s] = stevke(W, prazno ? N : n);
      a += prazno ? `<g class="odg">${p}</g>` : p;
      nad = prazno ? `<g class="odg">${s}</g>` : s;
    }
    koti.forEach((kot, i) => {
      const { x, y } = mesto(W, i);
      a += `<path class="stop" d="M${r1(x - 9)} ${y + 25}h18"/>`;
      a += `<g transform="translate(${r1(x)} ${y}) rotate(${r1(kot)})"><rect class="ohisje" x="-14" y="-14" width="28" height="28" rx="5"/><path class="smer" d="M0 10V-13"/><path class="smerk" d="M0-22l-6 10H6z"/></g>`;
      a += T(x, y + 42, `${st(kot)}°`, "sr k");
      if (krog === 4 && i === izbran && faza !== "tece") a += `<rect class="izbran" x="${r1(x - P.cw / 2 + 2)}" y="${y - 27}" width="${r1(P.cw - 4)}" height="${P.korak - 8}" rx="8"/>`;
    });
    a += nad;
    if (let_) {
      const cilj = izidi[n];
      const i = min(koti.length - 1, floor(let_.s));
      const { x, y } = mesto(W, i);
      const del = let_.s - i;
      if (i === cilj && del > 0.5) a += `<circle class="atomx" cx="${r1(x)}" cy="${r1(y + min(1, (del - 0.5) * 2) * 24)}" r="6"/>`;
      else a += `<circle class="atom" cx="${r1(x + (del - 0.5) * P.cw)}" cy="${y}" r="6"/>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${P.H}`);
    svg.setAttribute("height", P.H);
    const opis = `Veriga analizatorjev z osmi pod koti ${koti.map((k) => `${st(k)}°`).join(", ")}.`;
    svg.setAttribute("aria-label", n && faza !== "tece" ? `${opis} Skozi vse je prišlo ${prestej(n).plus.at(-1)} od ${n} atomov.` : opis);
    g.innerHTML = a;
  };
  const stevila = () => {
    const skozi = prestej(n).plus.at(-1);
    const cakamo = faza === "napoved" && krog === 1;
    m("n", n);
    m("skozi", cakamo ? "?" : n ? skozi : "–");
    m("izm", cakamo ? "?" : n ? odst(skozi / n) : "–");
    m("izr", krog < 4 && faza !== "konec" && !(faza === "napoved" && krog > 1) ? "?" : odst(izracunaj(koti)));
    const t = poskus(KROGI[1], 0).filter((i) => i === 2).length;
    m("tskozi", t);
    m("tizm", odst(t / N));
    m("tizr", odst(izracunaj(KROGI[1])));
  };

  const BES = { vsi: "pri vseh", pol: "polovica", nic: "nič", cetrt: "četrtina", manj: "manj", enako: "približno enako", vec: "več", vrne: "vrnil je ustavljene atome", stanje: "novo stanje", zmota: "slaba izbira na začetku" };
  const PRAV = { a: "pol", b: "cetrt", c: "stanje", d: "vec" };
  const sodba = (q, ime = "Tvoja napoved") => ` ${ime}: ${BES[izbira[q]]}. ${izbira[q] === PRAV[q] ? "Drži." : "Ne drži."}`;
  const povej = () => {
    let s;
    const { plus, minus } = prestej(n);
    if (faza === "napoved") {
      const manjka = krog === 1 ? !izbira.a : krog === 2 ? !izbira.b : !(izbira.c && izbira.d);
      gumb("pozeni").disabled = manjka;
      s = !manjka ? "Napoved je oddana." : krog === 1 ? "Prvi analizator v verigi kaže v smer x, zadnji spet v +z." : krog === 2 ? "Vmesnega analizatorja ni, zadnji kaže v −z: skozi ne pride noben atom." : "Odgovori na obe vprašanji.";
    } else if (faza === "tece") s = pavza ? "Ustavljeno." : n < uvod() ? "Atomi prihajajo posamič …" : "Atomi še vedno prihajajo posamič, le hitreje …";
    else if (krog === 1) s = `Do zadnjega je prišlo ${plus[0]} atomov: ${plus[1]} z izidom + in ${minus[1]} z izidom −.${sodba("a")} Od začetne izbire ni ostalo nič.`;
    else if (krog === 2) s = `Brez vmesnega analizatorja 0 atomov, z njim ${plus[1]}.${sodba("b")}`;
    else if (krog === 3) s = `Skozi šest analizatorjev je prišlo ${plus[5]} atomov.${sodba("d")}${sodba("c", "Tvoj razlog")}`;
    else if (n) s = `Izmerjeno ${odst(plus.at(-1) / n)}, izračunano ${odst(izracunaj(koti))}.`;
    else s = "Veriga je pripravljena. Pošlji atome.";
    el.querySelector(".stanje").textContent = s;
    m("naloga", krog === 1 ? "Napovej, kaj pokaže zadnji analizator." : krog === 2 ? "Zadnjega smo obrnili v −z. Pred njega bomo vstavili analizator x; napovej, kaj se zgodi." : krog === 3 ? "Napovej, kaj naredijo še štirje dodatni analizatorji." : "Naloga: s tremi analizatorji, od katerih zadnji kaže v −z, spravi skozi čim več atomov. Analizator izbereš tudi z dotikom.");
    for (const q of [1, 2, 3]) el.querySelector(`[data-k="k${q}"]`).hidden = krog !== q;
    el.querySelector('[data-k="prosto"]').hidden = krog !== 4;
    el.classList.toggle("prosto", krog === 4);
    gumb("naprej").hidden = krog === 4;
    gumb("naprej").textContent = krog === 1 ? "Obrni zadnjega v −z" : krog === 2 ? "Dodaj še štiri" : "Sestavi svojo verigo";
    gumb("poslji").hidden = krog !== 4;
    gumb("poslji").textContent = n ? "Pošlji novih 1000" : "Pošlji 1000 atomov";
    gumb("pozeni").textContent = krog === 1 ? "Pošlji 1000 atomov" : krog === 2 ? "Vstavi x in pošlji atome" : "Vstavi in pošlji atome";
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
    m("kateri", `Os analizatorja ${izbran + 1} od ${koti.length}`);
    m("kot", `${st(koti[izbran] ?? 0)}°`);
    drs.value = koti[izbran] ?? 0;
    drs.setAttribute("aria-valuetext", `${st(koti[izbran] ?? 0)} stopinj od osi z`);
    gumb("vstavi").disabled = koti.length >= NAJVEC;
    gumb("odstrani").disabled = koti.length < 2;
    el.querySelector('[data-p="-1"]').disabled = izbran === 0;
    el.querySelector('[data-p="1"]').disabled = izbran >= koti.length - 1;
  };
  const vse = () => {
    slika();
    stevila();
    povej();
  };

  /** Toliko prvih atomov pokažemo na poti, ostale le s števili. */
  const uvod = () => (koti.length <= 3 ? 5 : koti.length <= 6 ? 3 : 2);
  const koncaj = () => {
    const fokus = root.activeElement === gumb("pavza") || root.activeElement === gumb("pozeni");
    n = N;
    let_ = null;
    pavza = false;
    if (krog === 3) el.querySelector(".opazi").classList.add("vidno");
    nastavi("konec");
    vse();
    if (fokus) gumb(krog === 4 ? "poslji" : "naprej").focus({ preventScroll: true });
  };
  const teci = () => {
    pavza = false;
    gumb("pavza").textContent = "Ustavi";
    let prej = 0;
    let zvezno = n;
    const okvir = (t) => {
      if (!el.isConnected) return;
      const dt = prej ? min(0.05, (t - prej) / 1000) : 0;
      prej = t;
      if (n < uvod()) {
        let_ ||= { s: 0 };
        let_.s += dt * (koti.length <= 3 ? 1.7 : koti.length <= 6 ? 3 : 6);
        if (let_.s >= min(koti.length, izidi[n] + 1)) {
          let_ = null;
          n++;
          zvezno = n;
          stevila();
          if (n === uvod()) povej();
        }
      } else {
        zvezno *= (N / uvod()) ** (dt / 6);
        n = min(N, floor(zvezno));
        stevila();
      }
      if (n >= N) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Na telefonu je gumb za zagon precej pod sliko: ob zagonu jo pripeljemo v pogled skupaj z gumbi pod njo. */
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const pozeni = () => {
    cancelAnimationFrame(anim);
    izidi = poskus(koti, stevilka);
    n = 0;
    let_ = null;
    if (mirno.matches) {
      koncaj();
      return pokazi();
    }
    nastavi("tece");
    vse();
    teci();
    pokazi();
    gumb("pavza").focus({ preventScroll: true });
  };
  /** Nova veriga v prostem delu: prejšnje meritve zanjo ne veljajo. */
  const veriga = (k, i) => {
    koti = k;
    izbran = max(0, min(k.length - 1, i));
    izidi = poskus(koti, stevilka);
    n = 0;
    vse();
  };

  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  gumb("pozeni").addEventListener("click", () => {
    koti = KROGI[krog];
    pozeni();
  });
  gumb("poslji").addEventListener("click", () => {
    stevilka++;
    pozeni();
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    cancelAnimationFrame(anim);
    pavza = true;
    gumb("pavza").textContent = "Nadaljuj";
    povej();
  });
  gumb("naprej").addEventListener("click", () => {
    krog++;
    if (krog === 4) {
      veriga([90, 180], 0);
      drs.focus({ preventScroll: true });
      return pokazi();
    }
    if (krog === 2) {
      // Pred napovedjo pokažemo izid brez vmesnega analizatorja: skozi −z ne pride nič.
      koti = [180];
      izidi = poskus(koti, 0);
    }
    nastavi("napoved");
    vse();
    el.querySelector(krog === 2 ? '[data-q="b"]' : '[data-q="c"]').focus({ preventScroll: true });
  });
  drs.addEventListener("input", () => veriga(koti.map((k, i) => (i === izbran ? +drs.value : k)), izbran));
  for (const b of el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      izbran = max(0, min(koti.length - 1, izbran + +b.dataset.p));
      vse();
    });
  for (const b of el.querySelectorAll("[data-n]"))
    b.addEventListener("click", () => {
      veriga(enaki(+b.dataset.n), 0);
      pokazi();
    });
  gumb("vstavi").addEventListener("click", () => {
    const pred = izbran ? koti[izbran - 1] : 0;
    veriga([...koti.slice(0, izbran), vmesniKot(pred, koti[izbran]), ...koti.slice(izbran)], izbran);
  });
  gumb("odstrani").addEventListener("click", () => veriga(koti.filter((_, i) => i !== izbran), izbran));
  // Gumb, ki se ob kliku onemogoči, bi izgubil fokus: s tipkovnico nadaljujemo na drsniku.
  for (const b of el.querySelectorAll('[data-p], [data-a="vstavi"], [data-a="odstrani"]')) b.addEventListener("click", () => b.disabled && drs.focus({ preventScroll: true }));
  svg.addEventListener("click", (e) => {
    if (krog !== 4 || faza === "tece") return;
    const r = svg.getBoundingClientRect();
    const P = postavitev(r.width);
    const stolpec = floor((e.clientX - r.left - 4) / P.cw);
    const i = floor((e.clientY - r.top - 28) / P.korak) * P.vVrsti + stolpec;
    if (stolpec < 0 || stolpec >= P.vVrsti || i < 0 || i >= koti.length) return;
    izbran = i;
    vse();
  });
  gumb("nova").addEventListener("click", () => {
    krog = 1;
    koti = KROGI[1];
    stevilka = 0;
    izidi = poskus(koti, 0);
    n = 0;
    izbran = 0;
    izbira = {};
    el.querySelector(".opazi").classList.remove("vidno");
    nastavi("napoved");
    vse();
    el.querySelector("[data-q]").focus({ preventScroll: true });
    pokazi();
  });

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
