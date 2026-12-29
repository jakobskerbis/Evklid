// Interaktivna skica lekcije o Hamiltonovem formalizmu: oblak začetnih stanj nihala v fazni ravnini (Liouvillov izrek).
// Brez enot: H = p²/2 − cos θ, θ' = p, p' = −sin θ − γp; čas v enoti √(l/g), impulz v enoti ml√(gl).
const { PI, sin, cos, sqrt, exp, hypot, min, max, round, floor, ceil } = Math;
const ST = 180 / PI;
const NIHAJ = 2 * PI;
const NIHAJEV = 3;
const GAMA = 0.4 / NIHAJ; // v enem nihaju je γt = 0,4
const R = 0.4; // polmer oblaka
const DT = 0.01;
const KORAKOV = round((NIHAJEV * NIHAJ) / DT);
const KORAKOV_NIHAJA = KORAKOV / NIHAJEV;
const HITROST = 1.6; // enot časa v sekundi prikaza
const TOCK = 360; // točk na začetnem robu
const NAJVEC = 0.04; // med sosednji točki roba, ki sta bolj narazen, vrinemo novo; pri tej vrednosti ploščina kaže 0,503 v vsaki legi
const OKROGEL = 1.25; // obseg oblaka, deljen z obsegom kroga z isto ploščino; do sem mu rečemo skoraj okrogel

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => round(v * 10) / 10;
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;

/** Verletov korak: brez dušenja je simplektičen, z njim zmanjša ploščino natanko za e^(−γ dt). */
const premakni = (q, k, dus, dt = DT) => {
  const d = dus ? exp((-GAMA * dt) / 2) : 1;
  let [a, b] = q;
  let s = sin(a);
  for (let i = 0; i < k; i++) {
    b = b * d - (dt / 2) * s;
    a += dt * b;
    s = sin(a);
    b = (b - (dt / 2) * s) * d;
  }
  q[0] = a;
  q[1] = b;
  return q;
};
// Točka roba: kot, impulz in parameter f, to je smer od središča na začetnem krogu.
const krog = (c, n) =>
  Array.from({ length: n }, (_, i) => {
    const f = (2 * PI * i) / n;
    return [c[0] + R * cos(f), c[1] + R * sin(f), f];
  });
/** Nova točka na sredi med i in i + 1: kubični polinom v f skozi štiri sosednje točke. Ploščina ostane točna na 0,0003. */
const vmesna = (P, i) => {
  const S = [i - 1, i, i + 1, i + 2].map((j) => {
    const q = P[(j + P.length) % P.length];
    return [q[0], q[1], q[2] + 2 * PI * floor(j / P.length)];
  });
  const f = (S[1][2] + S[2][2]) / 2;
  const N = [0, 0, f];
  for (const q of S) {
    let u = 1;
    for (const r of S) if (r !== q) u *= (f - r[2]) / (q[2] - r[2]);
    N[0] += u * q[0];
    N[1] += u * q[1];
  }
  return N;
};
/** Rob se razteza, zato mu sproti dodajamo točke. Kliči na nekaj korakov: vsakič dobi vsaka vrzel le eno. */
const zgosti = (P) => {
  const N = [];
  P.forEach((q, i) => {
    N.push(q);
    const r = P[(i + 1) % P.length];
    if (hypot(q[0] - r[0], q[1] - r[1]) > NAJVEC) N.push(vmesna(P, i));
  });
  return N;
};
const mere = (P) => {
  let a = 0;
  let o = 0;
  P.forEach((q, i) => {
    const r = P[(i + 1) % P.length];
    a += q[0] * r[1] - r[0] * q[1];
    o += hypot(q[0] - r[0], q[1] - r[1]);
  });
  return { a: a / 2, o };
};
/** Del mnogokotnika na eni strani navpičnice θ = x. */
const odrezi = (P, x, desno) => {
  const N = [];
  P.forEach((q, i) => {
    const r = P[(i + 1) % P.length];
    const a = desno ? q[0] >= x : q[0] <= x;
    const b = desno ? r[0] >= x : r[0] <= x;
    if (a) N.push(q);
    if (a !== b) N.push([x, q[1] + ((r[1] - q[1]) * (x - q[0])) / (r[0] - q[0])]);
  });
  return N;
};

export const SKICE = {};

SKICE.nihalo = (root) => {
  const el = root.querySelector(".skica");
  const [svgF, svgN] = el.querySelectorAll(".oder svg");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const drs = (k) => el.querySelector(`[data-d="${k}"]`);
  const gumb = (k) => el.querySelector(`[data-a="${k}"]`);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const rocaj = el.querySelector(".rocaj");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  const H = 290;
  const YS = 132; // višina osi p = 0

  let napoved = true;
  let dus = false;
  let kot = 90; // stopinje
  let imp = 0;
  let k = 0; // opravljeni koraki
  let rob = [];
  let pike = [];
  let anim = 0;
  let pavza = false;
  let ocena = false; // po teku povemo, ali je napoved držala
  const izbira = { oblika: "", ploscina: "" };

  const sredisce = () => [kot / ST, imp];
  const naZacetek = () => {
    const c = sredisce();
    k = 0;
    rob = krog(c, TOCK);
    pike = [[...c], ...[0, 1, 2, 3, 4, 5].flatMap((i) => [0.45, 0.88].map((f, j) => [c[0] + f * R * cos((i + j / 2) * (PI / 3)), c[1] + f * R * sin((i + j / 2) * (PI / 3))]))];
  };
  const naprej = (n) => {
    for (let i = 0; i < n; ) {
      const d = min(6, n - i);
      for (const q of rob) premakni(q, d, dus);
      for (const q of pike) premakni(q, d, dus);
      k += d;
      i += d;
      rob = zgosti(rob);
    }
  };

  // Širini slik shranimo: branje med animacijo bi ob vsaki sliki sprožilo nov izračun postavitve strani.
  let sir = [0, 0];
  const mera = () => {
    const W = sir[0];
    return { W, e: min(40, (W - 44) / (2 * PI)), x0: W / 2 + 14 };
  };
  /** Osi in tiri: odvisni so le od širine, zato jih med gibanjem ne rišemo znova. */
  const ozadje = () => {
    const { W, e, x0 } = mera();
    const X = (t) => x0 + e * t;
    const Y = (p) => YS - e * p;
    const L = X(-PI);
    const D = X(PI);
    let a = "";
    for (const p of [-2, 0, 2]) a += `<path class="mr" d="M${r1(L)} ${r1(Y(p))}H${r1(D)}"/>` + T(L - 6, Y(p) + 4.5, st(p, 0), "de mu");
    for (const d of [-180, -90, 0, 90, 180]) a += `<path class="mr" d="M${r1(X(d / ST))} ${r1(Y(3))}V${r1(Y(-3))}"/>` + T(X(d / ST), Y(-3) + 17, `${st(d, 0)}°`, d === 180 ? "de mu" : "sr mu");
    a += T(L + 4, Y(3) + 4, "impulz ↑", "mu ob") + T(D, H - 2, "kot θ →", "de mu");
    for (const E of [-0.6, 0, 0.6, 1, 2]) {
      const t0 = E < 1 ? Math.acos(-E) : PI;
      let zg = "";
      let sp = "";
      for (let i = 0; i <= 60; i++) {
        const t = -t0 * cos((PI * i) / 60);
        const p = sqrt(max(0, 2 * (E + cos(t))));
        zg += `${i ? "L" : "M"}${r1(X(t))} ${r1(Y(p))}`;
        sp += `${i ? "L" : "M"}${r1(X(t))} ${r1(Y(-p))}`;
      }
      a += `<path class="${E === 1 ? "sep" : "tir"}" d="${zg}${sp}"/>`;
    }
    svgF.setAttribute("viewBox", `0 0 ${W} ${H}`);
    g("ozadje").innerHTML = a;
  };
  const faza = (vse, Q) => {
    const { e, x0 } = mera();
    const X = (t) => x0 + e * t;
    const Y = (p) => YS - e * p;
    // Za sliko zadošča točka na približno dva piksla, za ploščino jih štejemo vse.
    let z = vse[0];
    const P = vse.filter((q, i) => (i && hypot(q[0] - z[0], q[1] - z[1]) < 0.05 ? false : (z = q)));
    let a = `<g class="odg"><circle class="start" cx="${r1(X(kot / ST))}" cy="${r1(Y(imp))}" r="${r1(R * e)}"/>`;
    // Fazna ravnina je po kotu zavita: vsak pas širine 2π narišemo na isto mesto.
    let od = Infinity;
    let doo = -Infinity;
    for (const q of P) {
      od = min(od, q[0]);
      doo = max(doo, q[0]);
    }
    let d = "";
    for (let v = floor((od + PI) / NIHAJ); v <= floor((doo + PI) / NIHAJ); v++) {
      const s = v * NIHAJ;
      odrezi(odrezi(P, s - PI, true), s + PI, false).forEach((q, i) => (d += `${i ? "L" : "M"}${r1(X(q[0] - s))} ${r1(Y(q[1]))}`));
      d += "Z";
    }
    a += `<path class="oblak" d="${d}"/>`;
    d = "";
    let pas = null;
    for (let i = 0; i <= P.length; i++) {
      const q = P[i % P.length];
      const v = floor((q[0] + PI) / NIHAJ);
      d += `${v === pas ? "L" : "M"}${r1(X(q[0] - v * NIHAJ))} ${r1(Y(q[1]))}`;
      pas = v;
    }
    a += `<path class="rob" d="${d}"/></g>`;
    for (const q of Q) a += `<circle class="pika" cx="${r1(X(q[0] - floor((q[0] + PI) / NIHAJ) * NIHAJ))}" cy="${r1(Y(q[1]))}" r="1.8"/>`;
    svgF.setAttribute("aria-label", `Fazna ravnina nihala s separatriso. Oblak je na začetku pri kotu ${kot} stopinj in impulzu ${st(imp, 1)}.`);
    g("faza").innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r1(X(kot / ST))} ${r1(Y(imp))})`);
    rocaj.querySelector(".telo").setAttribute("r", r1(R * e));
  };
  const nihala = (Q) => {
    const W = sir[1];
    const c = W / 2;
    const l = 112;
    let a = `<path class="os2" d="M${c} ${YS + 16}V${YS + 16 + l + 22}"/>`;
    for (const q of Q) a += `<path class="palica" d="M${c} ${YS + 16}L${r1(c + l * sin(q[0]))} ${r1(YS + 16 + l * cos(q[0]))}"/>`;
    for (const q of Q) a += `<circle class="utez" cx="${r1(c + l * sin(q[0]))}" cy="${r1(YS + 16 + l * cos(q[0]))}" r="6"/>`;
    a += `<circle class="pika" cx="${c}" cy="${YS + 16}" r="3.5"/>`;
    svgN.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svgN.setAttribute("aria-label", "Trinajst nihal na skupni osi, vsako v svoji legi.");
    g("nihala").innerHTML = a;
  };

  let zaTisk = null; // končna lega začetnega oblaka: pred napovedjo skrita, vidna v tisku
  const slika = () => {
    m("th", `${st(kot, 0)}°`);
    m("p", st(imp, 1));
    m("cas", st(napoved ? NIHAJEV : k / KORAKOV_NIHAJA, 1));
    m("dus", dus ? "z dušenjem" : "brez dušenja");
    drs("th").value = kot;
    drs("p").value = imp;
    drs("th").setAttribute("aria-valuetext", `${st(kot, 0)} stopinj`);
    drs("p").setAttribute("aria-valuetext", st(imp, 1));
    zaTisk ||= krog(sredisce(), 160).map((q) => premakni(q, KORAKOV / 5, false, DT * 5));
    const z = mere(rob);
    const zdaj = napoved ? mere(zaTisk) : z;
    m("a0", st(PI * R * R, 3));
    m("a", napoved ? "0,503" : st(z.a, 3));
    m("rob", st(zdaj.o / (2 * PI * R), 1));
    if (!sir[0]) return;
    faza(napoved ? zaTisk : rob, pike);
    nihala(pike);
  };

  const OBLIKA = { okrogel: "skoraj okrogla", trak: "raztegnjena" };
  const PLOSCINA = { manj: "manjša", enaka: "enaka", vec: "večja" };
  const povej = () => {
    let s;
    if (napoved) s = izbira.oblika && izbira.ploscina ? `Napoved je oddana${dus ? ", dušenje je vklopljeno" : ""}. Spusti nihala.` : `${dus ? "Zdaj nihala zavira upor. " : ""}Izberi obliko in ploščino.`;
    else if (pavza) s = "Ustavljeno.";
    else if (anim) s = "Nihala nihajo …";
    else if (!k) s = "Oblak je na novem mestu. Spusti nihala.";
    else {
      const { a, o } = mere(rob);
      const obl = o / (2 * sqrt(PI * a)) < OKROGEL ? "okrogel" : "trak";
      const pl = dus ? "manj" : "enaka";
      s = `Po treh nihajih: oblika je ${OBLIKA[obl]}, ploščina ${dus ? "manjša, 30 % začetne" : "enaka"}.`;
      if (ocena) {
        const n = (izbira.oblika === obl) + (izbira.ploscina === pl);
        s += ` Tvoja napoved: ${OBLIKA[izbira.oblika]}, ${PLOSCINA[izbira.ploscina]}. ${n === 2 ? "Drži oboje." : n ? `Drži ${izbira.oblika === obl ? "oblika, ploščina ne" : "ploščina, oblika ne"}.` : "Ne drži nobena od obeh."}`;
      }
    }
    el.querySelector(".stanje").textContent = s;
    gumb("spusti").disabled = !(izbira.oblika && izbira.ploscina);
    // Onemogočen gumb izgubi fokus, zato ga ob koncu prej premaknemo na sosednjega.
    if (!napoved && !anim && !pavza && root.activeElement === gumb("pavza")) gumb("znova").focus({ preventScroll: true });
    gumb("pavza").disabled = !anim && !pavza;
    gumb("pavza").textContent = pavza ? (mirno.matches ? "Naprej za en nihaj" : "Nadaljuj") : "Ustavi";
    gumb("znova").textContent = k || anim ? "Spusti znova" : "Spusti nihala";
    gumb("dusi").textContent = dus ? "Napovej brez dušenja" : "Napovej z dušenjem";
    for (const b of el.querySelectorAll("[data-q]")) b.setAttribute("aria-pressed", String(izbira[b.dataset.q] === b.dataset.v));
  };

  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const koncaj = () => {
    ustavi();
    pavza = false;
    el.querySelector(`[data-o="${dus ? "dus" : "brez"}"]`).classList.add("vidno");
    slika();
    povej();
  };
  const teci = () => {
    ustavi();
    pavza = false;
    if (mirno.matches) {
      // Brez gibanja: vsak pritisk pokaže stanje en nihaj pozneje.
      naprej(min(KORAKOV - k, ceil(KORAKOV_NIHAJA)));
      if (k >= KORAKOV) return koncaj();
      pavza = true;
      slika();
      return povej();
    }
    let prej = 0;
    let ostanek = 0;
    const okvir = (t) => {
      if (!el.isConnected) return ustavi();
      ostanek += prej ? (min(0.05, (t - prej) / 1000) * HITROST) / DT : 0;
      prej = t;
      const n = min(KORAKOV - k, floor(ostanek));
      ostanek -= n;
      if (n) naprej(n);
      if (k >= KORAKOV) return koncaj();
      if (n) slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    povej();
  };
  /** Na telefonu sta gumb in slika predaleč narazen: ob zagonu stran pomaknemo do prve slike, če ni vidna. */
  const pokazi = () => svgF.parentNode.scrollIntoView({ block: "nearest", behavior: mirno.matches ? "auto" : "smooth" });
  const prestavi = (t, p) => {
    const a = min(150, max(-150, round(t)));
    const b = min(2.5, max(-2.5, round(p * 10) / 10));
    if (a === kot && b === imp && !k) return;
    const tekel = anim || pavza || k;
    ustavi();
    pavza = false;
    if (!napoved) ocena = false;
    kot = a;
    imp = b;
    zaTisk = null;
    naZacetek();
    slika();
    if (tekel) povej();
  };

  for (const d of ["th", "p"]) drs(d).addEventListener("input", () => prestavi(+drs("th").value, +drs("p").value));
  for (const b of el.querySelectorAll("[data-q]"))
    b.addEventListener("click", () => {
      izbira[b.dataset.q] = b.dataset.v;
      povej();
    });
  for (const b of el.querySelectorAll("[data-l]"))
    b.addEventListener("click", () => {
      const [t, p] = b.dataset.l.split(",").map(Number);
      prestavi(t, p);
      ocena = false;
      naZacetek();
      teci();
      pokazi();
    });
  gumb("spusti").addEventListener("click", () => {
    napoved = false;
    ocena = true;
    el.removeAttribute("data-napoved");
    naZacetek();
    teci();
    gumb("pavza").focus({ preventScroll: true });
    pokazi();
  });
  gumb("znova").addEventListener("click", () => {
    naZacetek();
    teci();
    pokazi();
  });
  gumb("pavza").addEventListener("click", () => {
    if (pavza) return teci();
    ustavi();
    pavza = true;
    povej();
  });
  gumb("dusi").addEventListener("click", () => {
    ustavi();
    pavza = false;
    dus = !dus;
    napoved = true;
    izbira.oblika = izbira.ploscina = "";
    el.setAttribute("data-napoved", "");
    naZacetek();
    slika();
    povej();
    el.querySelector("[data-q]").focus({ preventScroll: true });
  });

  // Oblak sledi prstu; drugod po sliki poteg pomika stran.
  let vlece = null; // odmik prsta od središča ob prijemu, da oblak ne skoči
  const polozaj = (e) => {
    const r = svgF.getBoundingClientRect();
    const { e: enota, x0 } = mera();
    const t = (e.clientX - r.left - x0) / enota;
    const p = (YS - (e.clientY - r.top)) / enota;
    return { t, p, blizu: hypot(t - kot / ST, p - imp) * enota <= 26 };
  };
  svgF.addEventListener("touchstart", (e) => polozaj(e.touches[0]).blizu && e.preventDefault(), { passive: false });
  svgF.addEventListener("pointerdown", (e) => {
    const q = polozaj(e);
    if (!q.blizu) return;
    vlece = [q.t - kot / ST, q.p - imp];
    svgF.setPointerCapture(e.pointerId);
  });
  svgF.addEventListener("pointermove", (e) => {
    if (!vlece) return;
    const q = polozaj(e);
    prestavi((q.t - vlece[0]) * ST, q.p - vlece[1]);
  });
  for (const d of ["pointerup", "pointercancel"]) svgF.addEventListener(d, () => (vlece = null));

  const izmeri = () => {
    const w = [svgF.clientWidth, svgN.clientWidth];
    if (!w[0] || (w[0] === sir[0] && w[1] === sir[1])) return false;
    sir = w;
    ozadje();
    return true;
  };
  naZacetek();
  izmeri();
  slika();
  povej();
  new ResizeObserver(() => izmeri() && slika()).observe(el.querySelector(".oder"));
};
