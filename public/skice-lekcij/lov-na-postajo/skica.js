// Interaktivna skica lekcije o centralnih silah (Primer 2): kapsula 10 km za postajo na isti krožnici spremeni hitrost
// za Δv vzdolž tira. Nova elipsa in lega na njej sta izračunani točno (Keplerjeva enačba), brez linearizacije.
const { PI, sin, cos, atan, abs, min, max, round, sqrt } = Math;
const GM = 3.986e5; // km³/s²
const R0 = 6778.1; // km
const VK = sqrt(GM / R0); // km/s
const T0 = (2 * PI * R0) / VK; // s
const ZAOSTANEK = 10; // km
const PRETIRANO = 100; // povečava spremembe hitrosti in razmika na sliki tira
const TRAJA = 8000; // ms za en obhod

/** Tir po spremembi hitrosti dv (m/s): obhodni čas (s) in lega (kot od mesta potiska, razdalja v km) po deležu obhoda q. */
const tir = (dv) => {
  const v = VK + dv / 1000;
  const a = 1 / (2 / R0 - (v * v) / GM);
  const e = abs(1 - R0 / a);
  const zac = dv < 0 ? PI : 0; // po zaviranju je mesto potiska apocenter
  const b = e / (1 + sqrt(1 - e * e));
  const lega = (q) => {
    const M = zac + 2 * PI * q;
    let E = M;
    for (let i = 0; i < 12; i++) E -= (E - e * sin(E) - M) / (1 - e * cos(E));
    return { kot: E + 2 * atan((b * sin(E)) / (1 - b * cos(E))) - zac, r: a * (1 - e * cos(E)) };
  };
  return { T: 2 * PI * sqrt(a ** 3 / GM), skrajna: 2 * a - 2 * R0, lega };
};
/** Lega glede na postajo (km): x vzdolž krožnice (naprej +), y višina nad krožnico. */
const glede = (k, q) => {
  const { kot, r } = k.lega(q);
  return { x: R0 * (kot - (2 * PI * q * k.T) / T0) - ZAOSTANEK, y: r - R0 };
};

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const predznak = (v, d) => {
  const z = +v.toFixed(d) || 0; // brez »−0,0«
  return (z > 0 ? "+" : "") + st(z, d);
};
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const kjer = (x, d) => (abs(x) < 0.5 ? "ob postaji" : `${st(abs(x), d)} km ${x < 0 ? "za postajo" : "pred postajo"}`);

export const SKICE = {};

SKICE.obhod = (root) => {
  const el = root.querySelector(".skica");
  const [svgT, svgP] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = el.querySelector(".rocaj");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 250;
  const YK = 84; // višina krožnice v pogledu s postaje
  const YO = 176; // os z razdaljo

  let napoved = true;
  let dv = 3;
  let ugib = 0; // km glede na postajo
  let dvUgiba = dv; // sprememba hitrosti, za katero velja oddana napoved
  let ocena = "";
  let q = 1; // delež obhoda
  let anim = 0;
  let pavza = false;

  // Pri majhni spremembi hitrosti merilo povečamo; odvisno je le od velikosti, zato smeri odmika ne izda.
  const obseg = () => (abs(dv) <= 1 ? { od: -35, do: 25, korak: 10 } : { od: -120, do: 100, korak: 40 });
  const Xp = (W) => {
    const o = obseg();
    const k = (W - 36) / (o.do - o.od);
    return { X: (x) => 18 + (x - o.od) * k, k, o };
  };

  const slikaTira = () => {
    const W = svgT.clientWidth;
    const cx = W / 2 + 8;
    const cy = H / 2 + 2;
    const s = 78 / R0;
    const tocka = (kot, r) => [r1(cx + r * s * cos(kot)), r1(cy - r * s * sin(kot))];
    const k = tir(dv * PRETIRANO);
    const zam = (ZAOSTANEK * PRETIRANO) / R0;
    const postaja = ([x, y]) => `<rect class="postaja" x="${r1(x - 5)}" y="${r1(y - 5)}" width="10" height="10"/>`;
    const kapsula = ([x, y]) => `<circle class="kapsula" cx="${x}" cy="${y}" r="9"/>`;
    let a = `<circle class="zemlja" cx="${cx}" cy="${cy}" r="30"/>` + T(cx, cy + 4.5, "Zemlja", "sr");
    a += `<circle class="kroznica" cx="${cx}" cy="${cy}" r="78"/>`;
    a += `<g class="pred navod">${kapsula(tocka(0, R0))}${postaja(tocka(zam, R0))}`;
    if (dv) {
      const d = (dv > 0 ? -1 : 1) * (12 + 5 * abs(dv));
      a += `<path class="potisk" d="M${cx + 98} ${cy}v${r1(d)}m-5 ${dv > 0 ? 6 : -6}l5 ${dv > 0 ? -6 : 6} 5 ${dv > 0 ? 6 : -6}"/>`;
    }
    a += `</g><g class="odg">`;
    let d = "";
    for (let i = 0; i <= 120; i++) {
      const l = k.lega(i / 120);
      d += `${i ? "L" : "M"}${tocka(l.kot, l.r).join(" ")}`;
    }
    a += `<path class="tir" d="${d}Z"/>`;
    const l = k.lega(q);
    a += kapsula(tocka(l.kot, l.r)) + postaja(tocka(zam + (2 * PI * q * k.T) / T0, R0)) + "</g>";
    a += `<rect class="postaja" x="8" y="8" width="12" height="12"/>` + T(26, 18.5, "postaja") + `<circle class="kapsula" cx="14" cy="${H - 14}" r="7"/>` + T(26, H - 9.5, "kapsula");
    a += T(W - 6, 18.5, "smer kroženja ↺", "de mu");
    if (dv) a += T(W - 6, H - 9.5, `v resnici do ${st(abs(tir(dv).skrajna), 1)} km ${dv > 0 ? "višje" : "nižje"}`, "de ob odg");
    svgT.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgT.setAttribute("aria-label", napoved ? "Zemlja in krožnica, na njej kapsula in malo pred njo postaja." : `Pretirana slika: novi tir kapsule je ${dv > 0 ? "elipsa, večja od krožnice" : dv < 0 ? "elipsa, manjša od krožnice" : "nespremenjena krožnica"}.`);
    g("tir").innerHTML = a;
  };

  const pogled = () => {
    const W = svgP.clientWidth;
    const { X, k: mer, o } = Xp(W);
    const Yp = (y) => YK - y * mer;
    const k = tir(dv);
    const konec = glede(k, 1);
    let a = `<path class="kroznica" d="M8 ${YK}H${W - 8}"/><path class="os" d="M8 ${YO}H${W - 8}"/>`;
    for (let x = Math.ceil(o.od / o.korak) * o.korak; x <= o.do; x += o.korak) a += `<path class="os" d="M${r1(X(x))} ${YO - 4}v8"/>` + T(X(x), YO + 34, st(x, 0), "sr");
    a += `<path class="mr" d="M${r1(X(0))} ${YK}V${YO}"/>`;
    a += T(8, H - 7, "← zadaj", "mu") + T(W / 2, H - 7, "km od postaje", "sr mu") + T(W - 8, H - 7, "spredaj →", "de mu");
    a += T(8, 18.5, "smer leta →", "mu") + T(W - 8, 18.5, `Δv = ${predznak(dv, 1)} m/s`, "k de");
    a += dv < 0 ? T(X(0), YK - 32, "postaja", "sr ob") : T(X(0) + 10, YK - 11, "postaja", "ob");
    const stran = dv < 0 ? -14 : 24; // napisi kapsule so na strani, kjer ni njenega tira
    a += `<g class="pred navod"><circle class="kapsula" cx="${r1(X(-ZAOSTANEK))}" cy="${YK}" r="7"/>${T(X(-ZAOSTANEK) - 6, YK + 24, "kapsula", "de ob")}</g>`;
    const ux = X(ugib);
    // Napis se umakne črti, ki kaže izid.
    const xs = min(W - 40, max(40, ux));
    const velja = napoved || dv === dvUgiba;
    const blizu = !napoved && q === 1 && abs(xs - X(konec.x)) < 34;
    const levo = blizu && (ux < X(konec.x) ? ux > 66 : ux > W - 66);
    const xn = blizu ? (levo ? min(ux, X(konec.x)) - 6 : max(ux, X(konec.x)) + 6) : xs;
    const napis = T(xn, YO - 20, "napoved", `ugibt ${blizu ? (levo ? "de" : "") : "sr"} ob navod`);
    if (velja) a += napis + `<path class="ugib odg navod" d="M${r1(ux)} ${YO - 14}V${YO + 12}"/>`;
    a += `<g class="odg">`;
    let d = "";
    const N = max(2, round(160 * q));
    for (let i = 0; i <= N; i++) {
      const l = glede(k, (q * i) / N);
      d += `${i ? "L" : "M"}${r1(X(l.x))} ${r1(Yp(l.y))}`;
    }
    a += `<path class="tir" d="${d}"/>`;
    const l = glede(k, q);
    a += `<circle class="lega" cx="${r1(X(-ZAOSTANEK))}" cy="${YK}" r="3.5"/>`;
    if (q === 1) {
      a += `<path class="pad" d="M${r1(X(konec.x))} ${dv < 0 ? YK : YK + 30}V${YO}"/>`;
      a += T(min(W - 44, max(44, X(konec.x))), YK + stran, `${predznak(konec.x, 1)} km`, "k sr ob");
    }
    a += `<circle class="kapsula" cx="${r1(X(l.x))}" cy="${r1(Yp(l.y))}" r="9"/></g>`;
    a += `<rect class="postaja" x="${r1(X(0) - 5)}" y="${YK - 5}" width="10" height="10"/>`;
    svgP.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgP.setAttribute("aria-label", napoved ? `Kapsula je 10 km za postajo. Napoved je ${kjer(ugib, 0)}.` : `Pot kapsule, gledana s postaje: po enem obhodu je ${kjer(konec.x, 1)}.`);
    g("pogled").innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r1(ux)} ${YO})`);
  };

  const slika = () => {
    const k = tir(dv);
    const x = glede(k, 1).x;
    m("dv", `${predznak(dv, 1)} m/s`);
    m("ug", kjer(ugib, ugib % 1 ? 1 : 0));
    m("T", `${predznak(k.T - T0, 1)} s`);
    m("skrajna", dv < 0 ? "Najnižje pod krožnico" : "Najvišje nad krožnico");
    m("h", `${st(abs(k.skrajna), 1)} km`);
    m("D", `${predznak(dv ? x + ZAOSTANEK : 0, 2)} km`);
    m("x", `${predznak(x, 2)} km`);
    drs("dv").setAttribute("aria-valuetext", `${predznak(dv, 1)} metra na sekundo`);
    drs("ug").setAttribute("aria-valuetext", kjer(ugib, ugib % 1 ? 1 : 0));
    if (!svgT.clientWidth) return;
    slikaTira();
    pogled();
  };

  // Živo območje se spremeni šele po obhodu, da ga bralnik zaslona ne bere sproti.
  const povej = () => {
    const k = tir(dv);
    const x = glede(k, 1).x;
    let s;
    if (napoved) s = dv ? `Motor bo hitrost ${dv > 0 ? "povečal" : "zmanjšal"} za ${st(abs(dv), 1)} m/s. Kje bo kapsula po enem obhodu?` : "Motor ne bo deloval. Kje bo kapsula po enem obhodu?";
    else if (pavza) s = "Ustavljeno.";
    else if (anim) s = "Kapsula potuje …";
    else {
      s = ocena;
      if (!dv) s += "Brez potiska ostane kapsula 10 km za postajo.";
      else {
        const dt = `${st(abs(k.T - T0), 1)} s`;
        s += dv > 0 ? `Obhod je ${dt} daljši, postaja medtem uide.` : `Obhod je ${dt} krajši, kapsula nadoknadi razdaljo.`;
        s += abs(x) < 0.5 ? ` Kapsula je ob postaji. Da tam ostane, mora hitrost spet povečati za ${st(abs(dv), 1)} m/s.` : ` Kapsula je ${kjer(x, 1)}.`;
      }
    }
    el.querySelector(".stanje").textContent = s;
    gumb("pavza").textContent = pavza ? "Nadaljuj" : anim ? "Ustavi" : "Predvajaj obhod";
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    pavza = false;
    q = 1;
    slika();
    povej();
  };
  const teci = () => {
    ustavi();
    pavza = false;
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      if (prej) q += min(60, t - prej) / TRAJA;
      prej = t;
      if (q >= 1) return koncaj();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };

  const nastaviUgib = (v) => {
    const o = obseg();
    const korak = abs(dv) <= 1 ? 0.5 : 1;
    const d = drs("ug");
    d.min = o.od;
    d.max = o.do;
    d.step = korak;
    ugib = min(o.do, max(o.od, round(v / korak) * korak));
    d.value = ugib;
    slika();
  };
  const nastaviDv = (v) => {
    v = round(v * 10) / 10;
    if (v === dv) return;
    dv = v;
    drs("dv").value = v;
    ocena = "";
    ustavi();
    pavza = false;
    q = 1;
    if (napoved) nastaviUgib(ugib);
    else slika(); // oddane napovedi ne spreminjamo
    povej();
  };

  drs("dv").addEventListener("input", () => nastaviDv(+drs("dv").value));
  drs("ug").addEventListener("input", () => nastaviUgib(+drs("ug").value));
  for (const b of el.querySelectorAll("[data-v]")) b.addEventListener("click", () => nastaviDv(+b.dataset.v));
  // Gumb za zagon je na telefonu precej pod sliko, zato jo ob zagonu pripeljemo v pogled skupaj z gumbi pod njo.
  const pokazi = () => el.querySelector(".oder").scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  gumb("vzgi").addEventListener("click", () => {
    napoved = false;
    el.removeAttribute("data-napoved");
    ocena = `Tvoja napoved: ${kjer(ugib, ugib % 1 ? 1 : 0)}. `;
    dvUgiba = dv;
    q = 0;
    teci();
    pokazi();
    (mirno.matches ? gumb("nova") : gumb("pavza")).focus({ preventScroll: true });
  });
  gumb("pavza").addEventListener("click", () => {
    if (anim) {
      ustavi();
      pavza = true;
      return povej();
    }
    if (!pavza) q = 0;
    teci();
  });
  gumb("pavza").hidden = mirno.matches;
  gumb("nova").addEventListener("click", () => {
    ustavi();
    pavza = false;
    q = 1;
    napoved = true;
    el.setAttribute("data-napoved", "");
    nastaviUgib(ugib);
    povej();
    drs("ug").focus({ preventScroll: true });
  });

  // Črtkani krog na osi sledi prstu; drugod po sliki poteg pomika stran.
  let vlece = null; // odmik prsta od kroga, da krog ob prijemu ne skoči
  const PRIJEM = 26;
  const polozaj = (e) => {
    const r = svgP.getBoundingClientRect();
    const { X, k } = Xp(r.width);
    return { d: e.clientX - r.left - X(ugib), y: e.clientY - r.top - YO, k };
  };
  const obRocaju = (p) => napoved && abs(p.d) <= PRIJEM && abs(p.y) <= PRIJEM;
  svgP.addEventListener("touchstart", (e) => obRocaju(polozaj(e.touches[0])) && e.preventDefault(), { passive: false });
  svgP.addEventListener("pointerdown", (e) => {
    const p = polozaj(e);
    if (!obRocaju(p)) return;
    vlece = p.d;
    svgP.setPointerCapture(e.pointerId);
  });
  svgP.addEventListener("pointermove", (e) => {
    if (vlece === null) return;
    const p = polozaj(e);
    nastaviUgib(ugib + (p.d - vlece) / p.k);
  });
  for (const k of ["pointerup", "pointercancel"]) svgP.addEventListener(k, () => (vlece = null));

  slika();
  povej();
  let sir = 0;
  new ResizeObserver(() => {
    const w = svgT.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
