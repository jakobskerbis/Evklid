// Interaktivna skica lekcije o krivuljnih in ploskovnih integralih: cirkulacija polja ravne žice po zanki klešč.
// Polje je H = I/(2πr) v smeri kota, zato je prispevek kosa zanke natanko I/(2π) krat sprememba polarnega kota,
// gledano iz žice. Seštejemo posebej kose, kjer kot raste, in kose, kjer pada. Dolžine so v milimetrih.
const { PI, atan2, hypot, cos, sin, min, max, round } = Math;
const TOK = 10; // A
const ROB = 8; // najmanjša razdalja med žico in zanko (čeljust ima debelino)
const MEJA = { x: 66, y: 48 };
const KORAK = 4;
const TRAK = 5 * 36; // širina traku v mm je TRAK/r krat kosinus kota med poljem in zanko

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);

/** Stranica od a do b kot seznam točk z zunanjo normalo (obhod v nasprotni smeri urinega kazalca). */
const stranica = (a, b, n = 240) => {
  const d = hypot(b[0] - a[0], b[1] - a[1]);
  const nx = (b[1] - a[1]) / d;
  const ny = -(b[0] - a[0]) / d;
  return Array.from({ length: n + 1 }, (_, i) => ({ x: a[0] + ((b[0] - a[0]) * i) / n, y: a[1] + ((b[1] - a[1]) * i) / n, nx, ny }));
};
const mnogokotnik = (t) => t.map((a, i) => stranica(a, t[(i + 1) % t.length]));
const krog = (r, n = 720) => [
  Array.from({ length: n + 1 }, (_, i) => {
    const nx = cos((2 * PI * i) / n);
    const ny = sin((2 * PI * i) / n);
    return { x: r * nx, y: r * ny, nx, ny };
  }),
];
const OBLIKE = {
  krog: krog(36),
  kvader: mnogokotnik([[-42, -28], [42, -28], [42, 28], [-42, 28]]),
  kot: mnogokotnik([[-42, -36], [42, -36], [42, 0], [-4, 0], [-4, 36], [-42, 36]]),
};

/** Pozitivni in negativni del cirkulacije (A) ter najmanjša razdalja z najbližjo točko zanke. */
const izracun = (zanka, z) => {
  let plus = 0;
  let minus = 0;
  let naj = { d: Infinity };
  for (const s of zanka)
    for (let i = 0; i < s.length; i++) {
      const ax = s[i].x - z.x;
      const ay = s[i].y - z.y;
      const d = hypot(ax, ay);
      if (d < naj.d) naj = { d, t: s[i] };
      if (i + 1 === s.length) break;
      const bx = s[i + 1].x - z.x;
      const by = s[i + 1].y - z.y;
      const kot = atan2(ax * by - ay * bx, ax * bx + ay * by);
      if (kot > 0) plus += kot;
      else minus += kot;
    }
  const a = TOK / (2 * PI);
  return { plus: plus * a, minus: minus * a, vsota: (plus + minus) * a, naj };
};

export const SKICE = {};

SKICE.zanka = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  svg.innerHTML = `<g data-g="ozadje"></g><g data-g="zica" class="zica" tabindex="0" role="slider" aria-label="Lega žice" aria-valuemin="${-MEJA.x}" aria-valuemax="${MEJA.x}"><circle class="prijem" r="24"/><circle class="obroc" r="13"/><circle class="pika" r="4"/></g>`;
  const ozadje = svg.querySelector('[data-g="ozadje"]');
  const rocaj = svg.querySelector('[data-g="zica"]');
  let oblika = "krog";
  let zica = { x: 0, y: 0 };
  let W = 0;
  let H = 0;
  let k = 1;
  const X = (x) => W / 2 + x * k;
  const Y = (y) => H / 2 - y * k;

  const vMejah = (p) => Math.abs(p.x) <= MEJA.x && Math.abs(p.y) <= MEJA.y;
  const prosto = (p) => izracun(OBLIKE[oblika], p).naj.d >= ROB - 1e-6;
  /** Žica ne more stati v čeljusti: potisnemo jo pravokotno stran, na stran, na kateri je kazalec. */
  const odmakni = (p) => {
    let q = { x: max(-MEJA.x, min(MEJA.x, p.x)), y: max(-MEJA.y, min(MEJA.y, p.y)) };
    for (let i = 0; i < 6 && !prosto(q); i++) {
      const r = izracun(OBLIKE[oblika], q);
      const smer = r.vsota > TOK / 2 ? -1 : 1;
      const { t } = r.naj;
      q = { x: t.x + t.nx * smer * ROB, y: t.y + t.ny * smer * ROB };
    }
    return prosto(q) && vMejah(q) ? q : null;
  };

  const slika = () => {
    if (!W) return;
    const zanka = OBLIKE[oblika];
    const r = izracun(zanka, zica);
    let a = "";
    for (let i = 1; i <= 11; i++) {
      const R = i * 14;
      a += `<circle class="sil" cx="${r1(X(zica.x))}" cy="${r1(Y(zica.y))}" r="${r1(R * k)}"/>`;
      const f = 0.6 + i * 2.4;
      a += `<path class="sil-p" transform="translate(${r1(X(zica.x + R * cos(f)))} ${r1(Y(zica.y + R * sin(f)))}) rotate(${r1((-f * 180) / PI - 90)})" d="M5 0L-4 -4V4Z"/>`;
    }
    // Trak: komponenta polja vzdolž zanke, po kosih z istim predznakom.
    for (const s of zanka) {
      const h = s.map((t) => {
        const dx = t.x - zica.x;
        const dy = t.y - zica.y;
        return (TRAK * (dx * t.nx + dy * t.ny)) / (dx * dx + dy * dy);
      });
      for (let i = 0; i < s.length - 1; ) {
        const znak = h[i] + h[i + 1] >= 0;
        let j = i;
        while (j < s.length - 1 && h[j] + h[j + 1] >= 0 === znak) j++;
        let zunaj = "";
        let rob = "";
        for (let q = i; q <= j; q++) {
          zunaj += `${q === i ? "M" : "L"}${r1(X(s[q].x + s[q].nx * h[q]))} ${r1(Y(s[q].y + s[q].ny * h[q]))}`;
          rob = `L${r1(X(s[q].x))} ${r1(Y(s[q].y))}${rob}`;
        }
        a += `<path class="${znak ? "tp" : "tn"}" d="${zunaj}${rob}Z"/><path class="${znak ? "tp" : "tn"}-r" d="${zunaj}"/>`;
        i = j;
      }
    }
    a += `<path class="zanka" d="${zanka.map((s, i) => s.map((t, j) => `${i || j ? "L" : "M"}${r1(X(t.x))} ${r1(Y(t.y))}`).join("")).join("")}Z"/>`;
    // Smer obhoda: puščica na spodnjem delu zanke.
    const spodaj = zanka[0][zanka.length === 1 ? 540 : 120];
    a += `<path class="obhod" transform="translate(${r1(X(spodaj.x))} ${r1(Y(spodaj.y))})" d="M10 0L-7 -8V8Z"/>`;
    a += `<text class="ob sr" x="${r1(X(spodaj.x))}" y="${r1(Y(spodaj.y) - 13)}">smer obhoda</text>`;
    ozadje.innerHTML = a;
    rocaj.setAttribute("transform", `translate(${r1(X(zica.x))} ${r1(Y(zica.y))})`);

    const znotraj = r.vsota > TOK / 2;
    m("p", `+${st(r.plus, 1)} A`);
    m("n", r.minus < -0.05 ? `${st(r.minus, 1)} A` : "0,0 A");
    m("v", `${st(znotraj ? TOK : 0, 1)} A`);
    m("h", `${st(round(TOK / (2 * PI * r.naj.d * 1e-3)), 0)} A/m`);
    rocaj.setAttribute("aria-valuenow", String(round(zica.x)));
    rocaj.setAttribute("aria-valuetext", `${st(zica.x, 0)} mm vodoravno, ${st(zica.y, 0)} mm navpično, ${znotraj ? "v zanki" : "zunaj zanke"}, odčitek ${znotraj ? TOK : 0} A`);
    el.querySelector(".stanje").textContent = !znotraj
      ? "Žica je zunaj: polje na zanki ni nič, prispevka pa se natanko izničita."
      : r.minus < -0.05
        ? "Žica je v zanki: del zanke šteje negativno, preostali del pa ravno toliko več."
        : oblika === "krog" && hypot(zica.x, zica.y) < 1
          ? "Žica je na sredini: polje je vzdolž vse zanke enako močno."
          : "Žica je v zanki: bližji del zanke prispeva več, daljni manj, vsota ostane 10 A.";
  };

  const vMm = (e) => {
    const b = svg.getBoundingClientRect();
    return { x: (((e.clientX - b.left) / b.width) * W - W / 2) / k, y: -(((e.clientY - b.top) / b.height) * H - H / 2) / k };
  };
  let vleka = null;
  rocaj.addEventListener("pointerdown", (e) => {
    const p = vMm(e);
    vleka = { id: e.pointerId, dx: zica.x - p.x, dy: zica.y - p.y };
    rocaj.setPointerCapture(e.pointerId);
    e.preventDefault();
    rocaj.focus({ preventScroll: true });
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (vleka?.id !== e.pointerId) return;
    const p = vMm(e);
    zica = odmakni({ x: p.x + vleka.dx, y: p.y + vleka.dy }) || zica;
    slika();
  });
  const konec = (e) => {
    if (vleka?.id === e.pointerId) vleka = null;
  };
  rocaj.addEventListener("pointerup", konec);
  rocaj.addEventListener("pointercancel", konec);
  rocaj.addEventListener("keydown", (e) => {
    const s = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, 1], ArrowDown: [0, -1] }[e.key];
    if (!s) return;
    e.preventDefault();
    // Čeljust preskočimo: v isti smeri gremo naprej, dokler ni prosto.
    for (let p = { x: zica.x + s[0] * KORAK, y: zica.y + s[1] * KORAK }; vMejah(p); p = { x: p.x + s[0], y: p.y + s[1] })
      if (prosto(p)) {
        zica = p;
        break;
      }
    slika();
  });
  for (const b of el.querySelectorAll("[data-o]"))
    b.addEventListener("click", () => {
      oblika = b.dataset.o;
      for (const c of el.querySelectorAll("[data-o]")) c.setAttribute("aria-pressed", String(c === b));
      zica = odmakni(zica) || { x: -20, y: -18 };
      slika();
    });

  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    k = W / 160;
    H = round(120 * k);
    svg.setAttribute("viewBox", `0 0 ${W} ${H}`);
    svg.setAttribute("height", H);
    slika();
  }).observe(el.querySelector(".oder"));
};
