// Interaktivna skica lekcije o prestopu toplote: stena reaktorja iz uvoda z zmesjo na eni in hladilom na drugi strani.
// Učenec spreminja hitrosti; prestopnost je sorazmerna z v^0,8, vse drugo sledi iz zaporedne vezave uporov.
const TZ = 80;
const TH = 20;
const PLOSCINA = 1.2; // m²
const RS = 0.005 / 16; // jeklo, m² K/W
const Q0 = 15675; // W/m², izmerjena gostota toka iz lekcije
const ZMES = { a: Q0 / 26.1, l: 0.6 };
const HLADILO = {
  voda: { a: Q0 / 29, l: 0.6, ime: "voda", strani: "vode", drsnik: "Hitrost vode v plašču" },
  zrak: { a: 40, l: 0.026, ime: "zrak", strani: "zraka", drsnik: "Hitrost zraka v plašču" },
};

const st = (v, d = 0) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const n = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;
const hitrost = (k) => 2 ** (k / 4);
const zapis = (k) => (k ? `${st(hitrost(k), 1)}-kratna` : "začetna");

function racun(k1, k2, h) {
  const a1 = ZMES.a * hitrost(k1) ** 0.8;
  const a2 = h.a * hitrost(k2) ** 0.8;
  const r = [1 / a1, RS, 1 / a2];
  const R = r[0] + r[1] + r[2];
  const q = (TZ - TH) / R;
  return { a1, a2, r, R, U: 1 / R, T1: TZ - q * r[0], T2: TH + q * r[2], d1: (ZMES.l / a1) * 1000, d2: (h.l / a2) * 1000 };
}

export const SKICE = {};

SKICE.hitrosti = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = [1, 2].map((i) => el.querySelector(`[data-v="${i}"]`));
  const izp = (k, v) => (el.querySelector(`[data-o="${k}"]`).textContent = v);
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let vrsta = "voda";
  let W = 0;

  const profil = (s, X, Y) => {
    let levo = "";
    let desno = "";
    for (let i = 0; i <= 60; i++) {
      const x = -6 + i / 10;
      levo += `${i ? "L" : "M"}${n(X(x))} ${n(Y(TZ - (TZ - s.T1) * Math.exp(x / s.d1)))}`;
      const y = (i / 60) ** 2 * 7;
      desno += `${i ? "L" : "M"}${n(X(5 + y))} ${n(Y(TH + (s.T2 - TH) * Math.exp(-y / s.d2)))}`;
    }
    return [levo, `M${n(X(0))} ${n(Y(s.T1))}L${n(X(5))} ${n(Y(s.T2))}`, desno];
  };

  const slika = () => {
    if (!W) return;
    const h = HLADILO[vrsta];
    const [k1, k2] = drs.map((d) => +d.value);
    const s = racun(k1, k2, h);
    const z = racun(0, 0, h);
    const x0 = 34;
    const X = (x) => x0 + ((x + 6) / 18) * (W - x0 - 10);
    const Y = (t) => 246 - t * 2.2;
    let a = "";
    for (let t = 0; t <= 80; t += 20) a += `<path class="mr" d="M${x0} ${n(Y(t))}H${W - 10}"/>` + T(x0 - 6, Y(t) + 4.5, t, "de mu");
    const film = (od, sirina) => `<rect class="film" x="${n(od)}" y="${Y(90)}" width="${n(sirina)}" height="${Y(0) - Y(90)}" style="fill:url(#crtice)"/>`;
    a += film(X(-s.d1), X(0) - X(-s.d1)) + film(X(5), X(5 + s.d2) - X(5));
    a += `<rect class="jeklo" x="${n(X(0))}" y="${Y(90)}" width="${n(X(5) - X(0))}" height="${Y(0) - Y(90)}"/><path class="os" d="M${x0} ${Y(0)}H${W - 10}"/>`;
    a += T(4, 15, "T (°C)", "mu") + T(X(-3), 38, "zmes", "sr k ob") + T(X(2.5), 38, "jeklo", "sr k") + T(X(8.5), 38, h.ime, "sr k ob");
    if (k1 || k2) a += profil(z, X, Y).map((d) => `<path class="prej" d="${d}"/>`).join("");
    a += profil(s, X, Y).map((d, i) => `<path class="pr pr${i + 1}" d="${d}"/>`).join("");
    // Temperaturi površin stojita v jeklu; ko sta si blizu, ju razmaknemo.
    const y1 = Y(s.T1) - 9;
    const y2 = Math.max(Y(s.T2) + 19, y1 + 20);
    a += T(X(0) + 4, y1, `${st(s.T1, 1)} °C`, "ob-j") + T(X(5) - 4, y2, `${st(s.T2, 1)} °C`, "de ob-j");
    a += T(X(-3), Y(0) + 18, `film ${st(s.d1, 2)} mm`, "sr") + T(X(2.5), Y(0) + 18, "5 mm", "sr") + T(X(8.5), Y(0) + 18, `film ${st(s.d2, 2)} mm`, "sr");
    // Trak uporov: dolžina je 1/U, merilo je največji upor pri istem hladilu.
    const merilo = (W - 20) / racun(-4, -4, h).R;
    const y = 300;
    const d = s.r.map((r) => r * merilo);
    a += T(10, y - 8, "Upor na 1 m²: krajši trak pomeni večjo U", "mu");
    a += `<rect class="r1" x="10" y="${y}" width="${n(d[0])}" height="26"/><rect class="jeklo" x="${n(10 + d[0])}" y="${y}" width="${n(d[1])}" height="26"/><rect class="r3" x="${n(10 + d[0] + d[1])}" y="${y}" width="${n(d[2])}" height="26"/>`;
    const xz = 10 + z.R * merilo;
    a += `<path class="prej" d="M${n(xz)} ${y - 4}V${y + 30}"/>`;
    const del = s.r.map((r) => Math.round((100 * r) / s.R));
    a += T(10, y + 46, `<tspan class="t-top k">zmes ${del[0]} %</tspan>  ·  jeklo ${del[1]} %  ·  <tspan class="t-hla k">${h.ime} ${del[2]} %</tspan>`);
    svg.innerHTML = a;

    izp(1, zapis(k1));
    izp(2, zapis(k2));
    izp("ime", h.drsnik);
    drs.forEach((e, i) => e.setAttribute("aria-valuetext", `${zapis(i ? k2 : k1)} hitrost`));
    el.querySelectorAll("[data-h]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.h === vrsta));
    const dU = vrsta === "zrak" ? 1 : 0;
    const moc = (s.U * PLOSCINA * (TZ - TH)) / 1000;
    m("u", st(s.U, dU));
    m("f", `${st(moc, 1)} kW`);
    m("ime", h.ime);
    m("a", `${st(s.a1)} in ${st(s.a2)}`);
    svg.setAttribute("aria-label", `Temperatura od zmesi pri 80 °C skozi jeklo do hladila pri 20 °C. Površini stene imata ${st(s.T1, 1)} °C in ${st(s.T2, 1)} °C. Delež upora: zmes ${del[0]} %, jeklo ${del[1]} %, ${h.ime} ${del[2]} %.`);
    const p = Math.round((s.U / z.U - 1) * 100);
    const sprememba = !k1 && !k2 ? `Začetno stanje: U je ${st(s.U, dU)}.` : p === 0 ? "U je skoraj enaka kot na začetku." : `U je ${p > 0 ? "večja" : "manjša"} za ${st(Math.abs(p))} % kot na začetku.`;
    const [vecja, delez] = s.r[0] > s.r[2] ? ["zmesi", del[0]] : [h.strani, del[2]];
    const blizu = Math.abs(del[0] - del[2]) <= 8;
    el.querySelector(".stanje").textContent = `${sprememba} ${blizu ? "Upora obeh filmov sta podobna, zato pomaga pospešitev katere koli strani." : `Največ upora (${delez} %) je na strani ${vecja}: tam pospešitev pomaga najbolj.`}`;
  };

  drs.forEach((d) => d.addEventListener("input", slika));
  el.querySelectorAll("[data-h]").forEach((b) =>
    b.addEventListener("click", () => {
      vrsta = b.dataset.h;
      slika();
    }),
  );
  el.querySelector('[data-g="zacetek"]').addEventListener("click", () => {
    drs.forEach((d) => (d.value = 0));
    slika();
  });
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} 354`);
    slika();
  }).observe(svg.parentNode);
};
