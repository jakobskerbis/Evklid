// Interaktivna skica lekcije o krivuljnih integralih: cirkulacija magnetnega polja žice po zanki, ki jo učenec
// preoblikuje. Vodnik je iz primera 3 (polmer 2 mm, gostota toka 4 − ρ² A/mm²). Dolžine so v mm, polje v A/mm.
const { PI, abs, atan2, ceil, hypot, max, min, round } = Math;
const R0 = 2; // polmer žice
const POL = 10.5; // polovica širine prizora
const MEJA = 9; // krogi na zanki
const MEJA_ZICE = 8.4;
const NA_KOS = 90; // odsekov zanke med sosednjima krogoma
const ZICA = [2, 0];
const krog = () => [90, 162, 234, 306, 18].map((k) => [6 * Math.cos((k * PI) / 180), 6 * Math.sin((k * PI) / 180)]);

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const r1 = (v) => round(v * 10) / 10 || 0;
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

/** Velikost polja, deljena z razdaljo od osi (tok znotraj polmera ρ, deljen z 2πρ²). */
const jakost = (ro2) => (ro2 >= R0 * R0 ? 4 / ro2 : 2 - ro2 / 4);

/** Gladka sklenjena krivulja skozi točke (Catmull–Romov zlepek). */
function zanka(t) {
  const n = t.length;
  const out = [];
  for (let i = 0; i < n; i++) {
    const [a, b, c, d] = [t[(i + n - 1) % n], t[i], t[(i + 1) % n], t[(i + 2) % n]];
    for (let j = 0; j < NA_KOS; j++) {
      const u = j / NA_KOS;
      out.push([0, 1].map((q) => 0.5 * (2 * b[q] + (c[q] - a[q]) * u + (2 * a[q] - 5 * b[q] + 4 * c[q] - d[q]) * u * u + (3 * b[q] - a[q] - 3 * c[q] + d[q]) * u ** 3)));
    }
  }
  return out;
}

/** Vsota H · Δr po odsekih zanke, ločeno po predznaku; ovoj = kolikokrat zanka obide os žice. */
function cirkulacija(pot, zica) {
  const deli = [];
  let plus = 0;
  let minus = 0;
  let dolzina = 0;
  let kot = 0;
  let najblizje = Infinity;
  for (let i = 0; i < pot.length; i++) {
    const [ax, ay] = [pot[i][0] - zica[0], pot[i][1] - zica[1]];
    const b = pot[(i + 1) % pot.length];
    const [bx, by] = [b[0] - zica[0], b[1] - zica[1]];
    const [mx, my] = [(ax + bx) / 2, (ay + by) / 2];
    const ds = hypot(bx - ax, by - ay);
    const dc = jakost(mx * mx + my * my) * (mx * (by - ay) - my * (bx - ax));
    if (dc > 0) plus += dc;
    else minus -= dc;
    kot += atan2(ax * by - ay * bx, ax * bx + ay * by);
    najblizje = min(najblizje, hypot(ax, ay));
    deli.push({ s: dolzina, ds, h: ds > 1e-9 ? dc / ds : 0 });
    dolzina += ds;
  }
  return { deli, plus, minus, dolzina, ovoj: round(kot / (2 * PI)), dotik: najblizje < R0 };
}

export const SKICE = {};

SKICE.zanka = (root) => {
  const el = root.querySelector(".skica");
  const g = (k) => el.querySelector(`[data-g="${k}"]`);
  const svg = g("slika").ownerSVGElement;
  const graf = g("graf");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let zica = [...ZICA];
  let tocke = krog();

  const rocajiG = g("rocaji");
  rocajiG.innerHTML =
    `<g class="prijem zica" tabindex="0" role="slider" aria-label="Žica"><circle class="baker"/><circle class="pika" r="4.5"/></g>` +
    tocke.map((_, i) => `<g class="prijem" tabindex="0" role="slider" aria-label="Krog ${i + 1} na zanki"><circle r="22" fill="transparent"/><circle class="krog" r="12"/><text y="4.5" class="k sr stev">${i + 1}</text></g>`).join("");
  const rocaji = [...rocajiG.children];
  const lega = (i) => (i ? tocke[i - 1] : zica);

  let k = 1; // slikovnih pik na mm
  const X = (x) => (x + POL) * k;
  const Y = (y) => (POL - y) * k;

  const risi = () => {
    const W = svg.clientWidth;
    if (!W) return;
    k = W / (2 * POL);
    svg.setAttribute("viewBox", `0 0 ${W} ${W}`);
    svg.setAttribute("height", W);
    const pot = zanka(tocke);
    const c = cirkulacija(pot, zica);

    // Silnice: med sosednjima je enak magnetni pretok, zato so ob žici gostejše.
    let a = "";
    for (let ro = 2.9; ro < 27; ro *= 1.45) {
      a += `<circle class="polje" cx="${r2(X(zica[0]))}" cy="${r2(Y(zica[1]))}" r="${r2(ro * k)}"/>`;
      for (const f of [0.6, 2.7, 4.8]) a += trikotnik("smer", X(zica[0] + ro * Math.cos(f)), Y(zica[1] + ro * Math.sin(f)), -Math.sin(f), -Math.cos(f), 5);
    }
    for (const [razred, znak] of [["naprej", 1], ["proti", -1]]) {
      let d = "";
      let tece = false;
      c.deli.forEach((o, i) => {
        if ((o.h >= 0 ? 1 : -1) !== znak) return (tece = false);
        const b = pot[(i + 1) % pot.length];
        if (!tece) d += `M${r2(X(pot[i][0]))} ${r2(Y(pot[i][1]))}`;
        d += `L${r2(X(b[0]))} ${r2(Y(b[1]))}`;
        tece = true;
      });
      if (d) a += `<path class="${razred}" d="${d}"/>`;
    }
    for (let i = 0; i < tocke.length; i++) {
      const j = i * NA_KOS + NA_KOS / 2;
      const [p, q] = [pot[j], pot[j + 1]];
      const d = hypot(q[0] - p[0], q[1] - p[1]);
      if (d > 1e-6) a += trikotnik("obhod", X(p[0]), Y(p[1]), (q[0] - p[0]) / d, -(q[1] - p[1]) / d, 9);
    }
    g("slika").innerHTML = a;

    rocaji.forEach((r, i) => {
      const [x, y] = lega(i);
      r.setAttribute("transform", `translate(${r2(X(x))} ${r2(Y(y))})`);
      r.setAttribute("aria-valuemin", -meja(i));
      r.setAttribute("aria-valuemax", meja(i));
      r.setAttribute("aria-valuenow", x.toFixed(1));
      r.setAttribute("aria-valuetext", `vodoravno ${st(r1(x), 1)} mm, navpično ${st(r1(y), 1)} mm`);
    });
    rocaji[0].firstChild.setAttribute("r", r2(R0 * k));

    risiGraf(c);

    const vsota = r1(c.plus - c.minus);
    const minus = r1(c.minus);
    m("l", `${st(c.dolzina, 0)} mm`);
    m("p", `${st(r1(vsota + minus), 1)} A`);
    m("n", `${st(-minus || 0, 1)} A`);
    m("c", `${st(vsota, 1)} A`);
    el.querySelector(".stanje").textContent = c.dotik
      ? "Zanka poteka skozi žico. Šteje le tok na njeni notranji strani, zato se vsota tu spreminja."
      : c.ovoj === 0
        ? "Žica je zunaj zanke. Polje na zanki ni nič, a prispevka v smeri polja in proti njemu se izničita."
        : c.ovoj === 1
          ? `Zanka enkrat obkroži žico: vsota je ves njen tok, 25,1 A.${minus ? " Kar zanka izgubi na črtkanih delih, pridobi na polnih." : ""}`
          : c.ovoj === -1
            ? "Zanka obkroži žico v smeri urinega kazalca, zato je vsota nasprotno enaka toku."
            : `Zanka je prekrižana in žico obkroži ${abs(c.ovoj)}-krat${c.ovoj < 0 ? " v smeri urinega kazalca" : ""}, zato je vsota ${c.ovoj < 0 ? "−" : ""}${abs(c.ovoj)}-kratnik toka.`;
  };

  const trikotnik = (razred, x, y, ux, uy, v) =>
    `<path class="${razred}" d="M${r2(x + ux * v)} ${r2(y + uy * v)}L${r2(x - ux * v * 0.6 - uy * v * 0.75)} ${r2(y - uy * v * 0.6 + ux * v * 0.75)}L${r2(x - ux * v * 0.6 + uy * v * 0.75)} ${r2(y - uy * v * 0.6 - ux * v * 0.75)}Z"/>`;

  const risiGraf = (c) => {
    const W = graf.clientWidth;
    const H = min(340, max(230, W * 0.8));
    graf.setAttribute("viewBox", `0 0 ${W} ${H}`);
    graf.setAttribute("height", H);
    const L = max(60, ceil(c.dolzina / 20) * 20);
    const GX = (s) => 34 + (s / L) * (W - 34 - 12);
    const GY = (h) => 20 + ((2.3 - h) / 4.6) * (H - 20 - 24);
    let a = "";
    for (const h of [-2, -1, 0, 1, 2]) a += `<path class="mr" d="M${GX(0)} ${r2(GY(h))}H${r2(GX(L))}"/>` + T(28, GY(h) + 4.5, st(h, 0), "de mu");
    const lik = (znak) => {
      let d = `M${r2(GX(0))} ${r2(GY(0))}`;
      for (const o of c.deli) d += `L${r2(GX(o.s + o.ds / 2))} ${r2(GY(znak * max(0, znak * o.h)))}`;
      return `${d}L${r2(GX(c.dolzina))} ${r2(GY(0))}Z`;
    };
    a += `<path class="plus" d="${lik(1)}"/><path fill="url(#tk-crte)" d="${lik(-1)}"/>`;
    a += `<path class="crta" d="M${c.deli.map((o) => `${r2(GX(o.s + o.ds / 2))} ${r2(GY(o.h))}`).join("L")}"/>`;
    a += `<path class="os" d="M${GX(0)} ${r2(GY(0))}H${r2(GX(L))}M${GX(0)} ${r2(GY(-2.3))}V${r2(GY(2.3))}"/>`;
    for (let s = 0; s <= L; s += L > 100 ? 40 : 20) a += T(GX(s), H - 7, s, "sr mu");
    a += T(4, 12, "polje v smeri zanke (A/mm)", "mu") + T(GX(L), GY(-2.3) - 6, "dolžina po zanki (mm)", "de mu ob");
    graf.innerHTML = a;
  };

  const meja = (i) => (i ? MEJA : MEJA_ZICE);
  const postavi = (i, x, y) => {
    const p = lega(i);
    p[0] = min(meja(i), max(-meja(i), x));
    p[1] = min(meja(i), max(-meja(i), y));
    risi();
  };

  const kje = (e) => {
    const r = svg.getBoundingClientRect();
    return [((e.clientX - r.left) / r.width) * 2 * POL - POL, POL - ((e.clientY - r.top) / r.height) * 2 * POL];
  };
  let vlece = null;
  // touch-action na delih SVG ne zadošča: brez tega brskalnik poteg s prstom prekine in pomakne stran.
  rocajiG.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocajiG.addEventListener("pointerdown", (e) => {
    if (!e.target.closest(".prijem") || vlece || e.button) return;
    // Prijemne ploskve se lahko prekrivajo: velja najbližji krog na zanki, šele nato žica.
    const q = kje(e);
    const d = tocke.map((t) => hypot(t[0] - q[0], t[1] - q[1]));
    const naj = min(...d);
    const i = naj * k <= 22 ? d.indexOf(naj) + 1 : 0;
    vlece = { id: e.pointerId, i, dx: lega(i)[0] - q[0], dy: lega(i)[1] - q[1] };
    rocajiG.setPointerCapture(e.pointerId);
    rocaji[i].focus({ preventScroll: true });
    e.preventDefault();
  });
  rocajiG.addEventListener("pointermove", (e) => {
    if (vlece?.id !== e.pointerId) return;
    const q = kje(e);
    postavi(vlece.i, q[0] + vlece.dx, q[1] + vlece.dy);
  });
  const spusti = (e) => vlece?.id === e.pointerId && (vlece = null);
  rocajiG.addEventListener("pointerup", spusti);
  rocajiG.addEventListener("pointercancel", spusti);
  rocajiG.addEventListener("keydown", (e) => {
    const i = rocaji.indexOf(e.target.closest(".prijem"));
    const s = { ArrowUp: [0, 0.5], ArrowDown: [0, -0.5], ArrowRight: [0.5, 0], ArrowLeft: [-0.5, 0], PageUp: [0, 3], PageDown: [0, -3], Home: [-20, 0], End: [20, 0] }[e.key];
    if (i < 0 || !s) return;
    e.preventDefault();
    postavi(i, lega(i)[0] + s[0], lega(i)[1] + s[1]);
  });
  g("zunaj").addEventListener("click", () => {
    tocke = krog();
    zica = [MEJA_ZICE, 2.8];
    risi();
  });
  g("zacetek").addEventListener("click", () => {
    tocke = krog();
    zica = [...ZICA];
    risi();
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) {
      sir = w;
      risi();
    }
  }).observe(el.querySelector(".oder"));
};
