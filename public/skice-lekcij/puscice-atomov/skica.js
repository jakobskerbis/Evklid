// Interaktivna skica lekcije Rentgenska difrakcija: puščice atomov v kocki (fazorji) se seštejejo v strukturni faktor.
// Modri atomi so na točkah mreže fcc, zeleni so premaknjeni za s(1, 1, 1). Puščica atoma je dolga f (število elektronov)
// in zasukana za −2π(hx + ky + lz); |vsota| je |F|. Višina črte je |F|² glede na (4f₁ + 4f₂)².
const { min, max, abs, sin, cos, PI, hypot, asin, cbrt, floor, atan2 } = Math;

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const sirina = (svg) => max(280, svg.clientWidth || 328);

export const SKICE = {};

/** Faze napoved → tece → konec, animacija s premorom, fokus in pogled na sliko. */
function ogrodje(root, { trajanje, naKoncu, slika, povej }) {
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
      for (const x of el.querySelectorAll(".opazi")) x.classList.toggle("vidno", o.faza === "konec");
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

const LAMBDA = 154.059; // pm, bakrova črta Kα₁
const FCC = [[0, 0, 0], [0, 0.5, 0.5], [0.5, 0.5, 0], [0.5, 0, 0.5]];
const VPRASANI = ["111", "200", "220", "311"];
const KORAK = 2.4; // s na odboj
const KOTI = ["100", "110", "111", "200", "210", "211", "220", "221", "310", "311"];
/** s je v štiriindvajsetinah roba, a v pm (KCl iz gostote 1,988 g/cm³ in M = 74,551 g/mol, CRC); ogled je odboj, ki ga po koncu pokažejo puščice. */
const NALOGE = {
  si: { s: 6, f1: 14, f2: 14, a: 543.102, ogled: "200" },
  nacl: { s: 12, f1: 10, f2: 18, a: 564, ogled: "111" },
  kcl: { s: 12, f1: 18, f2: 18, a: 629.2, ogled: "111" },
};
const ULOMEK = { 3: "⅛", 4: "⅙", 5: "5/24", 6: "¼", 7: "7/24", 8: "⅓", 9: "⅜", 10: "5/12", 11: "11/24", 12: "½" };
const stevke = (h) => [...h].map(Number);
const dvaTheta = (h, a) => (2 * asin((LAMBDA * hypot(...stevke(h))) / (2 * a)) * 180) / PI;

SKICE.odboji = (root) => {
  let izbrana = "si";
  let { s: lega, f1, f2, a } = NALOGE.si;
  let ogled = "100";
  let ugib = new Set();
  let oddano = null;
  const videne = new Set();

  const atomi = () => [0, lega / 24].flatMap((d, vrsta) => FCC.map((p) => ({ p: p.map((v) => v + d), f: vrsta ? f2 : f1, vrsta })));
  /** Zasuk puščice v obratih, 0 ≤ zasuk < 1; zaokrožen na 1/48, da so vsote natančne. */
  const zasuk = (p, h) => {
    const n = stevke(h).reduce((v, x, i) => v + x * p[i], 0);
    return (((Math.round(-48 * n) % 48) + 48) % 48) / 48;
  };
  const vsota = (h) => atomi().reduce(([x, y], { p, f }) => [x + f * cos(2 * PI * zasuk(p, h)), y + f * sin(2 * PI * zasuk(p, h))], [0, 0]);
  const F = (h) => hypot(...vsota(h));
  const visina = (h) => (F(h) / (4 * (f1 + f2))) ** 2;
  const izgine = (h) => visina(h) < 1e-9;
  const prosto = () => videne.size === 3;
  const nastavljivo = () => o.faza === "napoved" || (o.faza === "konec" && prosto());

  const projekcija = (W) => {
    const E = min(125, W * 0.29);
    const f = (25 * PI) / 180;
    const n = (20 * PI) / 180;
    const vis = E * (cos(n) + sin(n) * (sin(f) + cos(f)));
    return { E, f, n, H: r1(max(vis + 54, 190)), P: ([x, y, z]) => [14 + E * (x * cos(f) + y * sin(f)), 26 + vis - E * (z * cos(n) + (y * cos(f) + (1 - x) * sin(f)) * sin(n))] };
  };

  const kocka = (W, zdaj) => {
    const { P, f } = projekcija(W);
    let d = "";
    let skriti = "";
    for (let i = 0; i < 8; i++)
      for (const b of [1, 2, 4]) {
        if (i & b) continue;
        const [p, q] = [i, i | b].map((k) => [k & 1, (k >> 1) & 1, k >> 2]);
        // Skriti so robovi iz oglišča (0, 1, 0), ki je najdlje od gledalca.
        const zadaj = [p, q].some((r) => !r[0] && r[1] && !r[2]);
        const pot = `M${P(p).map(r1).join(" ")}L${P(q).map(r1).join(" ")}`;
        if (zadaj) skriti += pot;
        else d += pot;
      }
    let t = `<path class="kc skriti" d="${skriti}"/><path class="kc" d="${d}"/>`;
    t += `<path class="dia" d="M${P([0, 0, 0]).map(r1).join(" ")}L${P([0.5, 0.5, 0.5]).map(r1).join(" ")}"/>`;
    // Vsak atom ima v sosednjih kockah enakovredne; tisti na robu te kocke so narisani bledo.
    const vsi = atomi().flatMap(({ p, f: el, vrsta }, j) => {
      const slike = [];
      for (const x of [-1, 0, 1]) for (const y of [-1, 0, 1]) for (const z of [-1, 0, 1]) {
        const q = [p[0] + x, p[1] + y, p[2] + z];
        if (q.every((v) => v > -1e-9 && v < 1 + 1e-9)) slike.push({ q, el, vrsta, j, pravi: !x && !y && !z });
      }
      return slike;
    });
    vsi.sort((u, v) => v.q[1] * cos(f) - v.q[0] * sin(f) - v.q[2] * 0.3 - (u.q[1] * cos(f) - u.q[0] * sin(f) - u.q[2] * 0.3));
    // Atom s prijemko je zadnji, da ga pri premikanju ne prekrije drug.
    if (nastavljivo()) vsi.sort((u, v) => (u.j === 4 && u.pravi) - (v.j === 4 && v.pravi));
    for (const v of vsi) {
      const [x, y] = P(v.q).map(r1);
      const r = r1(2.5 * cbrt(v.el));
      t += `<circle class="${v.vrsta ? "zel" : "mod"}${v.pravi ? "" : " bled"}" cx="${x}" cy="${y}" r="${r}"/>`;
      if (v.pravi && v.j === zdaj) t += `<circle class="zdaj" cx="${x}" cy="${y}" r="${r + 4}"/>`;
    }
    if (nastavljivo()) {
      const [x, y] = P(Array(3).fill(lega / 24)).map(r1);
      t += `<circle class="rocaj navod" cx="${x}" cy="${y}" r="11.5"/>`;
    }
    return t;
  };

  /** Puščice odboja h; stevilo je, koliko jih je že narisanih, zVsoto doda vsoto. */
  const puscice = (W, H, h, stevilo, zVsoto) => {
    const { E } = projekcija(W);
    const x0 = 14 + E * 1.33 + 22;
    const sir = W - x0 - 8;
    const vis = H - 62;
    const k = min(sir / (4 * (f1 + f2)), (vis - 18) / (4 * f2));
    const kos = [];
    let [x, y] = [0, 0];
    let [zx, zy] = [0, 0];
    let prej = null;
    for (const { p, f, vrsta } of atomi()) {
      const z = zasuk(p, h);
      const [c, s] = [cos(2 * PI * z), -sin(2 * PI * z)];
      // Puščica, ki se obrne nazaj po prejšnji, bi jo prekrila: malo jo zamaknemo.
      if (prej !== null && abs(abs(z - prej) - 0.5) < 1e-9) {
        const w = 2 * PI * (z % 0.5);
        zx += 9 * sin(w);
        zy += 9 * cos(w);
      }
      prej = z;
      kos.push({ vrsta, od: [x * k + zx, y * k + zy], do: [(x + f * c) * k + zx, (y + f * s) * k + zy] });
      x += f * c;
      y += f * s;
    }
    const poravnane = kos.every((q) => abs(q.do[1] - q.od[1]) < 0.01);
    const zam = poravnane ? -11 : 0;
    const konec = [x * k, y * k + zam];
    const tocke = [...kos.flatMap((q) => [q.od, q.do]), [0, zam], konec];
    const [xs, ys] = [0, 1].map((i) => tocke.map((t) => t[i]));
    const dx = x0 + sir / 2 - (min(...xs) + max(...xs)) / 2;
    const dy = 32 + vis / 2 - (min(...ys) + max(...ys)) / 2;
    const crta = ([ax, ay], [bx, by], kl, g) => {
      const l = hypot(bx - ax, by - ay);
      const gl = min(g, l * 0.62);
      return `<path class="${kl}" d="M${r1(ax + dx)} ${r1(ay + dy)}L${r1(bx + dx - ((bx - ax) / l) * gl * 0.7)} ${r1(by + dy - ((by - ay) / l) * gl * 0.7)}"/><path class="${kl} ost" transform="translate(${r1(bx + dx)} ${r1(by + dy)}) rotate(${r1((atan2(by - ay, bx - ax) * 180) / PI)})" d="M0 0L${r1(-gl)} ${r1(gl * 0.5)}V${r1(-gl * 0.5)}z"/>`;
    };
    let t = T(x0 + sir / 2, 16, o.faza === "napoved" && h === "100" ? "Zgled: odboj 100" : `Odboj ${h}`, "sr k");
    t += kos.slice(0, stevilo).map((q) => crta(q.od, q.do, q.vrsta ? "pz" : "pm", 7)).join("");
    if (zVsoto) {
      if (izgine(h)) t += `<circle class="nic" cx="${r1(dx)}" cy="${r1(dy + zam)}" r="5"/>`;
      else t += crta([0, zam], konec, "ps", 10);
      t += T(x0 + sir / 2, H - 8, `|F| = ${st(F(h), 0)}`, "sr k");
    }
    return t;
  };

  const slika = () => {
    const svg = o.el.querySelector('[data-s="kocka"]');
    const W = sirina(svg);
    const { H } = projekcija(W);
    const tece = o.faza === "tece";
    const i = tece ? min(3, floor(o.u / KORAK)) : 3;
    const v = tece ? o.u - i * KORAK : KORAK;
    const n = min(8, floor(v / 0.19) + 1);
    const h = tece ? VPRASANI[i] : ogled;
    const narisi = (odboj) => kocka(W, tece && n < 8 ? n - 1 : -1) + puscice(W, H, odboj, tece ? n : 8, !tece || v > 1.6);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    // Tisk pokaže odgovor, zaslon pred napovedjo zgled z odbojem 100.
    o.g("kocka").innerHTML = o.faza === "napoved" ? `<g class="pred navod">${narisi("100")}</g><g class="odg">${narisi("200")}</g>` : narisi(h);
    const kje = `Kocka z modrimi atomi (${f1} elektronov) na točkah mreže fcc in zelenimi (${f2} elektronov), premaknjenimi za ${st(lega / 24, 2)} roba po vseh treh oseh.`;
    const opisPuscic = (q) => `${kje} Vsota osmih puščic pri odboju ${q} je ${st(F(q), 0)}.`;
    svg.setAttribute("aria-label", tece ? `${kje} Puščice se seštevajo.` : opisPuscic(o.faza === "napoved" ? "100" : h));
    svg.dataset.opisTisk = opisPuscic("200");

    const sv = o.el.querySelector('[data-s="vzorec"]');
    const Wv = sirina(sv);
    const [L, D, DNO] = [12, Wv - 12, 112];
    const X = (k) => L + ((D - L) * (k - 12)) / 46;
    let t = `<path class="os" d="M${L} ${DNO}H${D}"/>`;
    for (const k of [20, 30, 40, 50]) t += `<path class="os" d="M${r1(X(k))} ${DNO}v5"/>` + T(X(k), DNO + 19, `${k}°`, "sr mu");
    t += T(D, DNO + 19, "2θ", "de mu");
    const crte = (del) => VPRASANI.map((q, j) => {
      const y = visina(q) * 72 * del(j);
      return y > 0.05 ? `<path class="crt" d="M${r1(X(dvaTheta(q, a)))} ${DNO}v${r1(-y)}"/>` : "";
    }).join("");
    for (const q of KOTI) {
      const x = X(dvaTheta(q, a));
      const vp = VPRASANI.includes(q);
      t += `<path class="dov" d="M${r1(x)} ${DNO}V${vp || q === "100" ? 34 : 92}"/>`;
      if (vp || q === "100") t += T(x, 14, q, vp ? "sr k" : "sr mu");
      const izbran = vp && (oddano || ugib).has(q);
      if (izbran) t += `<path class="kriz navod" d="M${r1(x - 5)} 20l10 10m0 -10l-10 10"/>`;
    }
    if (o.faza === "napoved") t += `<g class="odg">${crte(() => 1)}</g>`;
    else t += crte((j) => (!tece || j < i ? 1 : j > i ? 0 : max(0, min(1, (v - 1.6) / 0.5))));
    sv.setAttribute("viewBox", `0 0 ${Wv} 136`);
    o.g("vzorec").innerHTML = t;
    const visine = `Praškovni posnetek, višine črt: ${VPRASANI.map((q) => `${q}: ${st(visina(q), 2)}`).join("; ")}.`;
    sv.setAttribute("aria-label", o.faza === "konec" ? visine : "Praškovni posnetek. Črtkano so označeni koti, ki jih dovoli Braggov zakon.");
    sv.dataset.opisTisk = visine;

    for (const q of VPRASANI) {
      o.m(`k${q}`, `${q} pri ${st(dvaTheta(q, a), 1)}°`);
      o.m(`v${q}`, st(visina(q), 2));
    }
    o.m("lega", `${ULOMEK[lega]}`);
    o.m("f1", f1);
    o.m("vpr", { si: "Silicij, 14 in 14 elektronov.", nacl: "NaCl, 10 in 18 elektronov.", kcl: "KCl, 18 in 18 elektronov." }[izbrana] || "Tvoj kristal.");
    o.m("f2", f2);
    o.drs("lega").value = lega;
    o.drs("lega").setAttribute("aria-valuetext", `${st(lega / 24, 2)} roba`);
    for (const [k, w] of [["f1", f1], ["f2", f2]]) {
      o.drs(k).value = w;
      o.drs(k).setAttribute("aria-valuetext", `število elektronov: ${w}`);
    }
    o.el.querySelector('[data-l="nastavi"]').hidden = !nastavljivo();
  };

  const sodba = () => {
    const je = VPRASANI.filter(izgine);
    const odvec = VPRASANI.filter((q) => oddano.has(q) && !izgine(q));
    const manjka = je.some((q) => !oddano.has(q));
    if (!manjka && !odvec.length) return "Drži.";
    if (!manjka && odvec.every((q) => visina(q) < 0.15)) return `Ne povsem: ${odvec.length > 1 ? "označeni črti sta šibki, a ne izgineta" : "označena črta je šibka, a ne izgine"}.`;
    return "Ne drži.";
  };
  const povej = () => {
    let s;
    const je = VPRASANI.filter(izgine);
    if (o.faza === "napoved") s = ugib.has("0") ? "Tvoja napoved: nobena črta ne izgine." : ugib.size ? `Tvoja napoved, izginule črte: ${VPRASANI.filter((q) => ugib.has(q)).join(", ")}.` : "Označi vse črte, ki izginejo.";
    else if (o.faza === "tece") s = o.tece() ? "Seštevamo puščice, odboj za odbojem …" : "Ustavljeno.";
    else s = `${oddano ? `${sodba()} ` : ""}${je.length ? `Izginule črte: ${je.join(", ")}.` : "Nobena od štirih črt ne izgine."}`;
    o.el.querySelector(".stanje").textContent = s;
    o.gumb("vklopi").disabled = !ugib.size;
    for (const b of o.el.querySelectorAll("[data-u]")) b.setAttribute("aria-pressed", String(ugib.has(b.dataset.u)));
    for (const b of o.el.querySelectorAll("[data-h]")) b.setAttribute("aria-pressed", String(b.dataset.h === ogled));
    for (const b of o.el.querySelectorAll("[data-p]")) b.setAttribute("aria-pressed", String(b.dataset.p === izbrana));
    for (const x of o.el.querySelectorAll("[data-o]")) x.classList.toggle("vidno", x.dataset.o === (izbrana || "splosno"));
    o.el.querySelector('[data-l="ogled"]').hidden = o.faza !== "konec";
    o.el.querySelector('[data-l="odprto"]').hidden = prosto();
  };

  const o = ogrodje(root, {
    trajanje: 4 * KORAK,
    slika,
    povej,
    naKoncu: () => {
      if (izbrana) videne.add(izbrana);
      ogled = izbrana ? NALOGE[izbrana].ogled : "311";
    },
  });
  const novaNapoved = () => {
    ugib = new Set();
    oddano = null;
    ogled = "100";
    o.napoved();
  };
  const spremeni = (fn) => {
    if (!nastavljivo()) return;
    fn();
    izbrana = "";
    oddano = null;
    ugib = new Set();
    o.vse();
  };
  o.drs("lega").addEventListener("input", () => spremeni(() => (lega = +o.drs("lega").value)));
  o.drs("f1").addEventListener("input", () => spremeni(() => (f1 = +o.drs("f1").value)));
  o.drs("f2").addEventListener("input", () => spremeni(() => (f2 = +o.drs("f2").value)));
  for (const b of o.el.querySelectorAll("[data-u]"))
    b.addEventListener("click", () => {
      const k = b.dataset.u;
      if (ugib.has(k)) ugib.delete(k);
      else if (k === "0") ugib = new Set(["0"]);
      else {
        ugib.delete("0");
        ugib.add(k);
      }
      o.vse();
      if (ugib.size) o.dvigni();
    });
  for (const b of o.el.querySelectorAll("[data-h]"))
    b.addEventListener("click", () => {
      ogled = b.dataset.h;
      o.vse();
    });
  o.gumb("vklopi").addEventListener("click", () => (oddano = new Set(ugib)), { capture: true });
  o.gumb("nova").addEventListener("click", () => {
    novaNapoved();
    o.pokazi();
    o.el.querySelector("[data-u]").focus({ preventScroll: true });
  });
  for (const b of o.el.querySelectorAll("[data-p]"))
    b.addEventListener("click", () => {
      izbrana = b.dataset.p;
      ({ s: lega, f1, f2, a } = NALOGE[izbrana]);
      novaNapoved();
      o.pokazi();
    });

  // Poteg zelenega atoma po telesni diagonali: prst projiciramo na njeno sliko.
  const svg = o.el.querySelector('[data-s="kocka"]');
  let vlece = false;
  const tocka = (e) => {
    const r = svg.getBoundingClientRect();
    const k = sirina(svg) / r.width;
    return [(e.clientX - r.left) * k, (e.clientY - r.top) * k];
  };
  const blizu = (e) => {
    if (!nastavljivo()) return false;
    const [x, y] = tocka(e);
    const [u, v] = projekcija(sirina(svg)).P(Array(3).fill(lega / 24));
    return hypot(x - u, y - v) < 26;
  };
  svg.addEventListener("touchstart", (e) => blizu(e.touches[0]) && e.preventDefault(), { passive: false });
  svg.addEventListener("pointerdown", (e) => {
    vlece = blizu(e);
    if (vlece) svg.setPointerCapture(e.pointerId);
  });
  svg.addEventListener("pointermove", (e) => {
    if (!vlece) return void svg.classList.toggle("prime", blizu(e));
    const { P } = projekcija(sirina(svg));
    const [p, q] = [P([0, 0, 0]), P([1, 1, 1])];
    const [x, y] = tocka(e);
    const d = ((x - p[0]) * (q[0] - p[0]) + (y - p[1]) * (q[1] - p[1])) / ((q[0] - p[0]) ** 2 + (q[1] - p[1]) ** 2);
    const nova = max(3, min(12, Math.round(d * 24)));
    if (nova !== lega) spremeni(() => (lega = nova));
  });
  for (const k of ["pointerup", "pointercancel"]) svg.addEventListener(k, () => (vlece = false));
  o.zacni(svg);
};
