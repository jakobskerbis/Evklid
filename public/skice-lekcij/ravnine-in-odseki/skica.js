// Interaktivni skici lekcije Kristalne strukture.
// odseki: ravnina hx + ky + lz = c z izbranimi odseki v enotah roba a; indeksi so najmanjša cela števila v razmerju
//         obratnih odsekov. Presek ravnine s kocko računa presek(), pogled je pravokotna projekcija z vrha oktanta + + +.
// jedkanje: prerez okenca na rezini Si; stene so {111}, na (100) pod kotom arccos(1/√3), na (110) navpične.
const { min, max, round, abs, sqrt, sin, cos, PI, hypot, atan2 } = Math;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);
const nzd = (a, b) => (b ? nzd(b, a % b) : abs(a));

export const SKICE = {};

/** Skupno obema skicama: faze napoved → tece → konec, animacija s premorom, fokus in pogled na sliko. */
function ogrodje(root, { trajanje, naKorak, naKoncu, slika, povej }) {
  const el = root.querySelector(".skica");
  const mirno = matchMedia("(prefers-reduced-motion: reduce)");
  let anim = 0;
  const o = {
    el,
    u: 0,
    faza: "napoved",
    g: (k) => el.querySelector(`[data-g="${k}"]`),
    gumb: (k) => el.querySelector(`[data-a="${k}"]`),
    drs: (k) => el.querySelector(`[data-d="${k}"]`),
    m: (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v),
    tece: () => anim !== 0,
    vse() {
      slika();
      povej();
      o.gumb("pavza").textContent = anim ? "Ustavi" : o.faza === "tece" ? "Nadaljuj" : "Ponovi";
      // Izid v ploščicah počaka na konec animacije.
      el.querySelector(".meri").classList.toggle("caka", o.faza === "tece");
      el.querySelector(".opazi").classList.toggle("vidno", o.faza === "konec");
    },
    ustavi() {
      cancelAnimationFrame(anim);
      anim = 0;
    },
    pokazi: () => el.querySelector(".oder").scrollIntoView({ block: "start", behavior: mirno.matches ? "auto" : "smooth" }),
    /** Na telefonu dno zaslona pokrivajo krogi lekcije: gumb za zagon dvignemo nadnje. */
    dvigni() {
      const b = o.gumb("vklopi").getBoundingClientRect();
      if (b.bottom > innerHeight - 80) o.pokazi();
    },
    napoved() {
      o.ustavi();
      o.faza = "napoved";
      o.u = 0;
      el.setAttribute("data-napoved", "");
      o.vse();
    },
  };
  const koncaj = () => {
    o.ustavi();
    o.u = trajanje;
    o.faza = "konec";
    naKoncu?.();
    o.vse();
  };
  const teci = () => {
    o.ustavi();
    if (mirno.matches) return koncaj();
    let prej = 0;
    const okvir = (ura) => {
      if (!el.isConnected) return o.ustavi();
      if (prej) o.u = min(trajanje, o.u + min(50, ura - prej) / 1000);
      prej = ura;
      if (o.u >= trajanje) return koncaj();
      naKorak?.();
      slika();
      anim = requestAnimationFrame(okvir);
    };
    anim = requestAnimationFrame(okvir);
    o.vse();
  };
  o.pozeni = () => {
    o.faza = "tece";
    o.u = 0;
    el.removeAttribute("data-napoved");
    o.gumb("pavza").focus({ preventScroll: true });
    teci();
    o.pokazi();
  };
  o.gumb("vklopi").addEventListener("click", o.pozeni);
  o.gumb("pavza").addEventListener("click", () => {
    if (o.tece()) {
      o.ustavi();
      return o.vse();
    }
    if (o.faza === "konec") return o.pozeni();
    teci();
    o.pokazi();
  });
  o.zacni = (svg) => {
    o.vse();
    let sir = 0;
    new ResizeObserver(() => {
      const s = svg.clientWidth;
      if (s && s !== sir) {
        sir = s;
        slika();
      }
    }).observe(el.querySelector(".oder"));
  };
  return o;
}

const ODSEKI = [-1, -0.5, 0.5, 1, 2, Infinity];
const LEGA_INF = 2.45; // tu je na osi prijemka za odsek v neskončnosti
const lego = (p) => (p === Infinity ? LEGA_INF : p);
const zapis = (p) => ({ "-1": "−1", "-0.5": "−½", 0.5: "½", 1: "1", 2: "2", Infinity: "∞" })[p];
const beseda = (p) => ({ "-1": "minus 1 a", "-0.5": "minus ena polovica a", 0.5: "ena polovica a", 1: "1 a", 2: "2 a", Infinity: "v neskončnosti" })[p];
/** Odseki (v enotah a) → najmanjša cela števila v razmerju njihovih obratnih vrednosti. */
const indeksi = (odseki) => {
  const c = odseki.map((p) => (p === Infinity ? 0 : round(2 / p)));
  const d = c.reduce(nzd, 0);
  return c.map((v) => v / d);
};
const crtica = (v) => (v < 0 ? `<span class="nad">${-v}</span>` : `${v}`);
const zLocili = (v) => v.map((x) => `${x}`.replace("-", "−")).join("; ");

/** Mnogokotnik, v katerem ravnina n·r = c seka enotsko kocko z najnižjim ogliščem lo. */
const presek = (n, c, lo) => {
  const f = (p) => n[0] * p[0] + n[1] * p[1] + n[2] * p[2] - c;
  const og = Array.from({ length: 8 }, (_, i) => [lo[0] + (i & 1), lo[1] + ((i >> 1) & 1), lo[2] + (i >> 2)]);
  const t = og.filter((p) => abs(f(p)) < 1e-9);
  for (let i = 0; i < 8; i++)
    for (const b of [1, 2, 4]) {
      if (i & b) continue;
      const [p, q] = [og[i], og[i | b]];
      const [u, v] = [f(p), f(q)];
      if (min(abs(u), abs(v)) > 1e-9 && u * v < 0) t.push(p.map((x, k) => x + ((q[k] - x) * u) / (u - v)));
    }
  return t;
};

SKICE.odseki = (root) => {
  let odseki = [1, 0.5, 1];
  let izbrana = "1;0.5;1";
  let ugib = [null, null, null];
  let oddano = null;
  let pogled = 35;
  const OSI = ["x", "y", "z"];

  const projekcija = (W) => {
    const E = min(96, (W - 26) / 3.95);
    const f = (pogled * PI) / 180;
    const n = (22 * PI) / 180;
    const x0 = (W - 2.75 * E * (sin(f) + cos(f))) / 2 + 2.75 * E * sin(f);
    const y0 = 8 + 2.72 * E * cos(n);
    return { E, H: r1(y0 + 1.16 * E), P: ([x, y, z]) => [x0 + E * (y * cos(f) - x * sin(f)), y0 - E * (z * cos(n) - (x * cos(f) + y * sin(f)) * sin(n))] };
  };
  const naOsi = (i, v) => [0, 1, 2].map((k) => (k === i ? v : 0));
  const pot = (P, t, zapri = true) => t.map((p, i) => `${i ? "L" : "M"}${P(p).map(r1).join(" ")}`).join("") + (zapri ? "z" : "");
  /** Oglišča izbočenega lika uredimo po kotu na sliki. */
  const lik = (P, t) => {
    const s = t.map(P);
    const cx = s.reduce((a, p) => a + p[0], 0) / s.length;
    const cy = s.reduce((a, p) => a + p[1], 0) / s.length;
    const v = s.sort((a, b) => atan2(a[1] - cy, a[0] - cx) - atan2(b[1] - cy, b[0] - cx));
    return v.map((p, i) => `${i ? "L" : "M"}${p.map(r1).join(" ")}`).join("") + "z";
  };
  const kocka = (P, lo, kl) => {
    let a = "";
    let b = "";
    for (let i = 0; i < 8; i++)
      for (const [k, bit] of [1, 2, 4].entries()) {
        if (i & bit) continue;
        const p = [lo[0] + (i & 1), lo[1] + ((i >> 1) & 1), lo[2] + (i >> 2)];
        const q = p.map((v, j) => v + (j === k ? 1 : 0));
        // Robovi iz oglišča, ki je najdlje od gledalca, so skriti.
        if (i) a += pot(P, [p, q], false);
        else b += pot(P, [p, q], false);
      }
    return `<path class="${kl}" d="${a}"/><path class="${kl} skriti" d="${b}"/>`;
  };
  /** Lik skozi izbrane odseke: trikotnik, pas vzdolž ene osi ali kvadrat. */
  const skoziOdseke = () => {
    const kon = [0, 1, 2].filter((i) => odseki[i] !== Infinity);
    const nes = [0, 1, 2].filter((i) => odseki[i] === Infinity);
    let t = kon.map((i) => naOsi(i, odseki[i]));
    for (const i of nes) t = t.flatMap((p) => [p, p.map((v, k) => (k === i ? 1 : v))]);
    return t;
  };

  const slika = () => {
    const svg = o.el.querySelector('[data-s="kocka"]');
    const W = sirina(svg);
    const { E, H, P } = projekcija(W);
    const n = indeksi(odseki);
    const i0 = odseki.findIndex((p) => p !== Infinity);
    const c0 = n[i0] * odseki[i0];
    const lo = odseki.map((p) => (p < 0 ? -1 : 0));
    let s = "";
    for (let i = 0; i < 3; i++) {
      s += `<path class="osi" d="${pot(P, [naOsi(i, -1.15), naOsi(i, 2.62)], false)}"/>`;
      for (const v of [-1, -0.5, 0.5, 1, 2]) s += `<circle class="zn" cx="${r1(P(naOsi(i, v))[0])}" cy="${r1(P(naOsi(i, v))[1])}" r="2.4"/>`;
      const [x, y] = P(naOsi(i, 2.76));
      s += T(x + [-3, 3, 0][i], y + [6, 6, 3][i], OSI[i], "sr k");
    }
    if (lo.some((v) => v)) s += kocka(P, lo, "sos");
    s += kocka(P, [0, 0, 0], "kc");
    s += `<path class="lik" d="${lik(P, skoziOdseke())}"/>`;
    const vCelici = presek(n, c0, lo);
    if (vCelici.length > 2) s += `<path class="rav" d="${lik(P, vCelici)}"/>`;

    // Družina v kocki: ravnina n·r = c potuje skozi kocko, pri celih c pusti sled.
    const cMin = n.reduce((a, v) => a + min(0, v), 0);
    const cMax = n.reduce((a, v) => a + max(0, v), 0);
    const druzina = (del, potuje) => {
      const c = cMin + (cMax - cMin) * del;
      let d = "";
      for (let k = cMin; k <= c + 1e-9; k++) {
        const t = presek(n, k, [0, 0, 0]);
        if (t.length > 2) d += `<path class="dru" d="${lik(P, t)}"/>`;
      }
      const t = potuje ? presek(n, c, [0, 0, 0]) : [];
      return d + (t.length > 2 ? `<path class="pot" d="${lik(P, t)}"/>` : "");
    };
    const normala = () => {
      const t = vCelici.length > 2 ? vCelici : skoziOdseke();
      const s_ = [0, 1, 2].map((k) => t.reduce((a, p) => a + p[k], 0) / t.length);
      const dol = 0.8 / hypot(...n);
      const [a, b] = [P(s_), P(s_.map((v, k) => v + n[k] * dol))];
      const kot = (atan2(b[1] - a[1], b[0] - a[0]) * 180) / PI;
      const l = hypot(b[0] - a[0], b[1] - a[1]);
      return `<circle class="nk" cx="${r1(a[0])}" cy="${r1(a[1])}" r="2.6"/><path class="nor" d="M${a.map(r1).join(" ")}L${b.map(r1).join(" ")}"/>${l > 10 ? `<path class="nk" transform="translate(${b.map(r1).join(" ")}) rotate(${r1(kot)})" d="M3 0L-7 4.5V-4.5z"/>` : ""}`;
    };
    if (o.faza === "tece") {
      if (o.u > 5) s += druzina(min(1, (o.u - 5) / 3), true);
    } else s += `<g class="odg">${druzina(1, false)}${normala()}</g>`;

    let r = "";
    if (o.faza !== "tece") {
      odseki.forEach((p, i) => {
        const [x, y] = P(naOsi(i, lego(p)));
        r += `<g class="rocaj"><circle cx="${r1(x)}" cy="${r1(y)}" r="11"/>${T(x, y + 4.5, zapis(p), "sr")}</g>`;
      });
      s += `<g class="pred navod">${r}</g>`;
    }
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    o.g("kocka").innerHTML = s;
    const opis = `Kocka in ravnina z odseki x ${beseda(odseki[0])}, y ${beseda(odseki[1])}, z ${beseda(odseki[2])}.`;
    svg.setAttribute("aria-label", o.faza === "konec" ? `${opis} Indeksi ${zLocili(n)}.` : opis);

    const obratne = odseki.map((p) => (p === Infinity ? "0" : { 2: "½", 1: "1", 0.5: "2", "-0.5": "−2", "-1": "−1" }[p]));
    const vidno = (od, i) => o.faza !== "tece" || o.u >= od + 0.8 * i;
    odseki.forEach((p, i) => {
      o.m(`o${i}`, zapis(p));
      o.m(`p${i}`, zapis(p));
      o.m(`r${i}`, vidno(0.4, i) ? obratne[i] : "");
      o.m(`i${i}`, vidno(2.9, i) ? `${n[i]}`.replace("-", "−") : "");
      const d = o.drs(OSI[i]);
      d.value = ODSEKI.indexOf(p);
      d.setAttribute("aria-valuetext", beseda(p));
      o.drs("hkl"[i]).value = ugib[i] ?? "";
    });
    const f = odseki.includes(2) ? 2 : 1;
    const c = odseki.map((p) => (p === Infinity ? 0 : f / p));
    const d = c.reduce(nzd, 0);
    o.m("krat", !vidno(2.5, 0) ? "Najmanjša cela števila" : f === 2 && d === 1 ? "Krat 2: cela števila" : d > 1 && f === 1 ? `Deljeno z ${d}: najmanjša cela` : "Najmanjša cela števila");
    o.m("hkl", `(${n.map(crtica).join("\u2009")})`);
    o.m("smer", `[${n.map(crtica).join("\u2009")}]`);
    for (const k of ["hkl", "smer"]) o.el.querySelector(`[data-m="${k}"]`).setAttribute("aria-label", zLocili(n));
    const q = n.reduce((a, v) => a + v * v, 0);
    o.m("d", q === 1 ? "a" : `${q === 9 ? "a/3" : `a/√${q}`} ≈ ${st(1 / sqrt(q), 3)}\u00a0a`);
    o.drs("pogled").value = pogled;
    o.drs("pogled").setAttribute("aria-valuetext", `${pogled} stopinj`);
    return E;
  };

  const sodba = (n, p) => {
    const enak = (a, b) => a.every((v, i) => v === b[i]);
    const vzpor = (a, b) => [0, 1, 2].every((i) => abs(a[i] * b[(i + 1) % 3] - a[(i + 1) % 3] * b[i]) < 1e-9);
    if (enak(n, p)) return "Drži.";
    if (vzpor(n, p)) {
      const isti = n.reduce((a, v, i) => a + v * p[i], 0) > 0;
      if (!isti) return "To je ista družina ravnin, a z nasprotnimi predznaki od odsekov.";
      return "Razmerje drži, števila pa niso najmanjša cela.";
    }
    if (vzpor(odseki.map((v) => (v === Infinity ? 0 : v)), p)) return "To je razmerje odsekov. Vzeti je treba obratne vrednosti.";
    if (enak(n.map(abs), p.map(abs))) return "Velikosti držijo, predznaki ne.";
    if (n.some((v, i) => !v && p[i])) return "Vzporedna os ima indeks 0.";
    return "Ne drži.";
  };
  const povej = () => {
    const n = indeksi(odseki);
    const polno = ugib.every((v) => v !== null) && ugib.some((v) => v);
    let s;
    if (o.faza === "napoved") s = polno ? `Tvoja napoved: h = ${ugib[0]}, k = ${ugib[1]}, l = ${ugib[2]}.`.replace(/-/g, "−") : "Izberi odseke, nato vpiši h, k in l.";
    else if (o.faza === "tece") s = o.tece() ? "Od odsekov do družine ravnin …" : "Ustavljeno.";
    else s = `${sodba(n, oddano)} h\u00a0=\u00a0${n[0]}, k\u00a0=\u00a0${n[1]}, l\u00a0=\u00a0${n[2]}.`.replace(/-/g, "−");
    o.el.querySelector(".stanje").textContent = s;
    o.gumb("vklopi").disabled = !polno;
    for (const b of o.el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === izbrana));
    const kaj = { nic: odseki.includes(Infinity), minus: odseki.some((p) => p < 0), navadno: !odseki.includes(Infinity) && !odseki.some((p) => p < 0) };
    for (const x of o.el.querySelectorAll("[data-o]")) x.classList.toggle("vidno", kaj[x.dataset.o]);
  };

  const o = ogrodje(root, { trajanje: 8.3, slika, povej });
  const nastavi = (i, p) => {
    if (o.faza !== "napoved" || p === odseki[i]) return;
    // Ravnina, ki ne seka nobene osi, ne obstaja.
    if (p === Infinity && odseki.every((v, k) => k === i || v === Infinity)) return slika();
    odseki = odseki.map((v, k) => (k === i ? p : v));
    izbrana = "";
    ugib = [null, null, null];
    o.vse();
  };
  OSI.forEach((k, i) => o.drs(k).addEventListener("input", () => nastavi(i, ODSEKI[+o.drs(k).value])));
  ["h", "k", "l"].forEach((k, i) =>
    o.drs(k).addEventListener("change", () => {
      const v = o.drs(k).value;
      ugib[i] = v === "" ? null : +v;
      oddano = [...ugib];
      povej();
      if (!o.gumb("vklopi").disabled) o.dvigni();
    }),
  );
  o.gumb("nova").addEventListener("click", () => {
    ugib = [null, null, null];
    o.napoved();
    o.pokazi();
    o.drs("x").focus({ preventScroll: true });
  });
  for (const b of o.el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      izbrana = b.dataset.p;
      odseki = izbrana.split(";").map(Number);
      ugib = [null, null, null];
      o.napoved();
      o.pokazi();
    });
  o.drs("pogled").addEventListener("input", () => {
    pogled = +o.drs("pogled").value;
    slika();
  });

  // Poteg prijemke po osi: prst projiciramo na os in vzamemo najbližji dovoljeni odsek.
  const svg = o.el.querySelector('[data-s="kocka"]');
  let os = -1;
  const tocka = (e) => {
    const r = svg.getBoundingClientRect();
    const W = sirina(svg);
    return [((e.clientX - r.left) * W) / r.width, ((e.clientY - r.top) * W) / r.width];
  };
  const najblizja = (e) => {
    if (o.faza !== "napoved") return -1;
    const { P } = projekcija(sirina(svg));
    const [x, y] = tocka(e);
    const d = odseki.map((p, i) => hypot(P(naOsi(i, lego(p)))[0] - x, P(naOsi(i, lego(p)))[1] - y));
    const i = d.indexOf(min(...d));
    return d[i] < 26 ? i : -1;
  };
  svg.addEventListener("touchstart", (e) => najblizja(e.touches[0]) >= 0 && e.preventDefault(), { passive: false });
  svg.addEventListener("pointerdown", (e) => {
    os = najblizja(e);
    if (os >= 0) svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => {
    if (os < 0) return void svg.classList.toggle("prime", najblizja(e) >= 0);
    const { P } = projekcija(sirina(svg));
    const [a, b] = [P([0, 0, 0]), P(naOsi(os, 1))];
    const [x, y] = tocka(e);
    const v = ((x - a[0]) * (b[0] - a[0]) + (y - a[1]) * (b[1] - a[1])) / ((b[0] - a[0]) ** 2 + (b[1] - a[1]) ** 2);
    nastavi(os, ODSEKI.reduce((p, q) => (abs(lego(q) - v) < abs(lego(p) - v) ? q : p)));
  });
  for (const k of ["pointerup", "pointercancel"]) svg.addEventListener(k, () => (os = -1));
  o.zacni(svg);
};

SKICE.jedkanje = (root) => {
  const DNO = 150; // µm, do tod gre dno, če ga stene ne ustavijo
  const NAGIB = Math.acos(1 / sqrt(3)); // kot med (100) in {111}
  let ploskev = "100";
  let w = 160;
  let ugib = 0;
  let premaknjen = false;
  let oddano = null;
  const videne = new Set();

  const koncna = (d = DNO) => (ploskev === "100" ? min(d, (w / 2) * Math.tan(NAGIB)) : d);
  const slika = () => {
    const svg = o.el.querySelector('[data-s="prerez"]');
    const W = sirina(svg);
    const L = 40;
    const D = W - 10;
    const E = (D - L) / 280;
    const Y = (d) => 46 + d * E;
    const S = (L + D) / 2;
    const H = Y(180);
    const dno = o.faza === "tece" ? min(DNO, (DNO * o.u) / 5) : o.faza === "konec" ? DNO : 0;
    const narisi = (gl) => {
      const g = koncna(gl);
      const zamik = ploskev === "100" ? g / Math.tan(NAGIB) : 0;
      const [a, b] = [S - (w / 2) * E, S + (w / 2) * E];
      let t = `<path class="si" d="M${L} ${Y(0)}H${r1(a)}L${r1(a + zamik * E)} ${r1(Y(g))}H${r1(b - zamik * E)}L${r1(b)} ${Y(0)}H${D}V${r1(H)}H${L}z"/>`;
      if (g > 1) t += `<path class="ste" d="M${r1(a)} ${Y(0)}L${r1(a + zamik * E)} ${r1(Y(g))}M${r1(b - zamik * E)} ${r1(Y(g))}L${r1(b)} ${Y(0)}"/>`;
      return t;
    };
    let s = "";
    for (const d of [0, 50, 100, 150]) s += `<path class="mr" d="M${L} ${r1(Y(d))}H${D}"/>` + T(L - 7, Y(d) + 4.5, d, "de mu");
    if (o.faza === "napoved") s += `<g class="pred navod">${narisi(0)}</g><g class="odg">${narisi(DNO)}</g>`;
    else s += narisi(dno);
    s += `<path class="mas" d="M${L} 41H${r1(S - (w / 2) * E)}M${r1(S + (w / 2) * E)} 41H${D}"/>`;
    s += T(L + 2, 30, "maska", "mu") + T(S, 30, `${ploskev === "100" ? "okence" : "žleb"} ${w} µm`, "sr k") + T(L - 34, 14, "globina (µm)", "mu");
    s += T(D - 4, H - 8, `Si, površina (${ploskev})`, "de k");
    const u = oddano ?? ugib;
    if (o.faza !== "konec" || oddano !== null) s += `<path class="ugk navod" d="M${L} ${r1(Y(u))}l11 -6v12zM${D} ${r1(Y(u))}l-11 -6v12z"/>`;
    svg.setAttribute("viewBox", `0 0 ${W} ${r1(H)}`);
    svg.setAttribute("height", r1(H));
    svg.setAttribute("aria-label", o.faza === "konec" ? `Prerez: vdolbina je globoka ${st(koncna(), 0)} µm, steni sta pod kotom ${ploskev === "100" ? "54,7" : "90"} stopinj.` : `Prerez silicijeve rezine s površino ${ploskev} in odprtino v maski, široko ${w} µm.`);
    o.g("prerez").innerHTML = s;
    o.m("kot", ploskev === "100" ? "54,7°" : "90°");
    o.m("glob", `${st(koncna(), 0)} µm`);
    o.m("sir", `${st(ploskev === "100" ? max(0, w - 2 * (koncna() / Math.tan(NAGIB))) : w, 0)} µm`);
    o.m("ug", `${ugib} µm`);
    o.m("w", `${w} µm`);
    o.drs("ug").value = ugib;
    o.drs("ug").setAttribute("aria-valuetext", `${ugib} mikrometrov`);
    o.drs("w").value = w;
    o.drs("w").setAttribute("aria-valuetext", `${w} mikrometrov`);
    o.el.querySelector('[data-l="w"]').hidden = o.faza !== "konec" || videne.size < 2;
  };
  const povej = () => {
    let s;
    const g = koncna();
    if (o.faza === "napoved") s = premaknjen ? `Tvoja napoved: ${ugib} µm.` : "Globino nastavi z drsnikom.";
    else if (o.faza === "tece") s = o.tece() ? "Jedkamo …" : "Ustavljeno.";
    else s = `${oddano !== null ? `Tvoja napoved: ${oddano} µm. ${abs(oddano - g) <= 10 ? "Drži." : "Ne drži."} ` : ""}Globina je ${st(g, 0)} µm.`;
    o.el.querySelector(".stanje").textContent = s;
    o.gumb("vklopi").disabled = !premaknjen;
    for (const b of o.el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === ploskev));
    for (const x of o.el.querySelectorAll("[data-o]")) x.classList.toggle("vidno", x.dataset.o === ploskev);
  };
  const o = ogrodje(root, { trajanje: 5, slika, povej, naKoncu: () => videne.add(ploskev) });
  const nova = (k) => {
    ploskev = k;
    w = 160;
    ugib = 0;
    premaknjen = false;
    oddano = null;
    o.napoved();
    o.pokazi();
  };
  o.drs("ug").addEventListener("input", () => {
    ugib = +o.drs("ug").value;
    premaknjen = true;
    oddano = null;
    o.vse();
  });
  o.drs("ug").addEventListener("change", o.dvigni);
  o.gumb("vklopi").addEventListener("click", () => (oddano = ugib), { capture: true });
  o.gumb("nova").addEventListener("click", () => {
    nova(ploskev);
    o.drs("ug").focus({ preventScroll: true });
  });
  for (const b of o.el.querySelectorAll("[data-p]")) b.addEventListener("click", () => nova(b.dataset.p));
  o.drs("w").addEventListener("input", () => {
    w = +o.drs("w").value;
    oddano = null;
    o.vse();
  });
  o.zacni(o.el.querySelector('[data-s="prerez"]'));
};
