// Interaktivna skica lekcije o pričakovani vrednosti in disperziji: isti podatki o vetru, drugače razporejeni po
// dnevih. Povprečji in disperziji ostaneta, kovarianca in disperzija vsote se izračunata iz trenutnega razporeda.
const NS = "http://www.w3.org/2000/svg";
const SONCE = [8, 2, 6, 4, 10];
const VETER = [3, 7, 6, 6, 3];
const TABELA = [0, 1, 2, 3, 4]; // dan → kateri blok vetra stoji na njem
const SKUPAJ = [2, 0, 3, 4, 1]; // največ vetra ob največ sonca

const st = (v, d = 1) => v.toLocaleString("sl-SI", { maximumFractionDigits: d }).replace("-", "−").replace(/^−0$/, "0");
const n = (v) => +v.toFixed(2);
const pov = (a) => a.reduce((s, v) => s + v, 0) / a.length;
const T = (x, y, s, k = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.dnevi = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  const sloj = () => svg.appendChild(document.createElementNS(NS, "g"));
  const spodaj = sloj();
  const bloki = VETER.map(sloj);
  // Črta povprečja je nad bloki, številke blokov pa nad črto.
  const crta = sloj();
  const stevilke = VETER.map(sloj);
  const zgoraj = sloj();
  for (const g of [crta, ...stevilke, zgoraj]) g.style.pointerEvents = "none";
  stevilke.forEach((g) => g.setAttribute("class", "stevilka"));

  const eS = pov(SONCE);
  const eV = pov(VETER);
  const dS = pov(SONCE.map((x) => (x - eS) ** 2));
  const dV = pov(VETER.map((y) => (y - eV) ** 2));
  let red = [...TABELA];
  let vleka = null; // { blok, dan, red, dx }
  let z = null;

  svg.setAttribute("aria-label", "Stolpci skupne energije za pet dni: spodaj sonce, na njem blok vetra, ki ga lahko prestaviš na drug dan");
  bloki.forEach((b, i) => {
    b.setAttribute("class", "prijem");
    b.setAttribute("tabindex", 0);
    b.setAttribute("role", "slider");
    b.setAttribute("aria-label", `Veter ${VETER[i]} MWh, na dan`);
    b.setAttribute("aria-valuemin", 1);
    b.setAttribute("aria-valuemax", 5);
  });

  const zamenjaj = (r, a, b) => {
    const novi = [...r];
    [novi[a], novi[b]] = [novi[b], novi[a]];
    return novi;
  };

  const slika = () => {
    if (!z) return;
    const veter = red.map((i) => VETER[i]);
    const vsote = SONCE.map((x, d) => x + veter[d]);
    const produkti = SONCE.map((x, d) => (x - eS) * (veter[d] - eV));
    const k = pov(produkti);
    const d = dS + dV + 2 * k;
    const e = pov(vsote);
    const s = Math.sqrt(d);
    let a = `<rect class="pas" x="${z.x0}" y="${n(z.Y(e + s))}" width="${n(z.W - z.x0 - 6)}" height="${n(2 * s * z.k)}"/>`;
    for (let v = 0; v <= 15; v += 5) a += `<path class="mr" d="M${z.x0} ${z.Y(v)}H${z.W - 6}"/>` + T(z.x0 - 6, z.Y(v) + 4.5, v, "de mu");
    SONCE.forEach((x, i) => {
      a += `<rect class="sonce" x="${n(z.X(i) - z.b / 2)}" y="${n(z.Y(x))}" width="${n(z.b)}" height="${n(x * z.k)}"/>` + T(z.X(i), z.Y(x / 2) + 5, x, "sr k");
      a += T(z.X(i), z.Y(0) + 18, `dan ${i + 1}`, "sr") + T(z.X(i), z.Y(0) + 60, st(produkti[i]), "sr k");
    });
    a += `<path class="os" d="M${z.x0} ${z.Y(0)}H${z.W - 6}"/>` + T(8, 14, "energija (MWh)", "mu");
    a += T(z.x0, z.Y(0) + 41, "produkt odmikov sonca in vetra:", "mu");
    spodaj.innerHTML = a;
    crta.innerHTML = `<path class="pov" d="M${z.x0} ${n(z.Y(e))}H${z.W - 6}"/>`;
    zgoraj.innerHTML = vsote.map((v, i) => T(z.X(i), z.Y(v) - 7, v, "sr k ob")).join("");
    bloki.forEach((b, i) => {
      const dan = red.indexOf(i);
      const x = vleka?.blok === i ? vleka.x : z.X(dan);
      b.style.transform = stevilke[i].style.transform = `translate(${n(x)}px, ${n(z.Y(vsote[dan]))}px)`;
      stevilke[i].classList.toggle("vleka", vleka?.blok === i);
      b.setAttribute("aria-valuenow", dan + 1);
      b.setAttribute("aria-valuetext", `dan ${dan + 1}, sonce ${SONCE[dan]}, skupaj ${vsote[dan]} MWh`);
    });
    m("e", st(e));
    m("k", st(k));
    m("r", `8 + 2,8 + 2 · ${k < -1e-9 ? `(${st(k)})` : st(k)}`);
    m("d", st(d));
    const nic = Math.abs(k) < 1e-9;
    el.querySelector(".stanje").textContent = nic
      ? "Kovarianca je 0: disperzija vsote je natanko 8 + 2,8 = 10,8."
      : k < 0
        ? `Kovarianca je negativna: veter pretežno blaži nihanje sonca. Disperzija vsote je ${st(d)}, vsota disperzij pa 10,8.`
        : `Kovarianca je pozitivna: veter pretežno ojača nihanje sonca. Disperzija vsote je ${st(d)}, vsota disperzij pa 10,8.`;
  };

  const risi = (W) => {
    const k = 14; // px na MWh: tudi najnižji blok (3 MWh) je visok 42 px
    const x0 = 30;
    const y0 = 24 + 17 * k;
    const korak = (W - x0 - 6) / 5;
    const b = Math.min(72, korak - 8);
    z = { W, k, x0, korak, b, X: (i) => x0 + (i + 0.5) * korak, Y: (v) => y0 - v * k };
    svg.setAttribute("viewBox", `0 0 ${W} ${y0 + 72}`);
    svg.setAttribute("height", y0 + 72);
    bloki.forEach((g, i) => {
      const h = VETER[i] * k;
      let crte = "";
      // poševne črte, obrezane na blok; sredina ostane prosta za številko
      for (let c = 10; c < b + h; c += 10) {
        const [xa, ya] = c <= h ? [0, c] : [c - h, h];
        const [xb, yb] = c <= b ? [c, 0] : [b, c - b];
        crte += `M${n(xa - b / 2)} ${n(ya)}L${n(xb - b / 2)} ${n(yb)}`;
      }
      g.innerHTML =
        `<rect class="veter" x="${n(-b / 2)}" y="0" width="${n(b)}" height="${h}" rx="4"/><path class="crte" d="${crte}"/>`;
      stevilke[i].innerHTML =
        `<rect x="-19" y="${h / 2 - 11}" width="38" height="22" rx="11" style="fill:var(--surface)"/>` +
        T(0, h / 2 + 5, VETER[i], "sr k") +
        `<path d="M-11 ${h / 2 - 4}l-4 4l4 4M11 ${h / 2 - 4}l4 4l-4 4" style="fill:none;stroke:var(--accent);stroke-width:2"/>`;
    });
    slika();
  };

  const xOd = (ev) => {
    const r = svg.getBoundingClientRect();
    return ((ev.clientX - r.left) * z.W) / r.width;
  };
  bloki.forEach((g, i) => {
    // Vodoraven poteg premika blok, navpičen pomika stran.
    let dotik = null;
    let vodoravno = null;
    g.addEventListener("touchstart", (ev) => ((dotik = ev.touches[0]), (vodoravno = null)), { passive: true });
    g.addEventListener(
      "touchmove",
      (ev) => {
        const p = ev.touches[0];
        vodoravno ??= Math.abs(p.clientX - dotik.clientX) > Math.abs(p.clientY - dotik.clientY);
        if (vodoravno && ev.cancelable) ev.preventDefault();
      },
      { passive: false },
    );
    g.addEventListener("pointerdown", (ev) => {
      if (vleka || ev.button) return;
      ev.preventDefault();
      g.setPointerCapture(ev.pointerId);
      g.focus({ preventScroll: true });
      const dan = red.indexOf(i);
      vleka = { id: ev.pointerId, blok: i, dan, red, x: z.X(dan), dx: z.X(dan) - xOd(ev) };
      g.classList.add("vleka");
    });
    g.addEventListener("pointermove", (ev) => {
      if (vleka?.id !== ev.pointerId) return;
      vleka.x = Math.max(z.X(0), Math.min(z.X(4), xOd(ev) + vleka.dx));
      red = zamenjaj(vleka.red, vleka.dan, Math.round((vleka.x - z.X(0)) / z.korak));
      slika();
    });
    const konec = (ev) => {
      if (vleka?.id !== ev.pointerId) return;
      if (ev.type === "pointercancel") red = vleka.red; // poteg je postal drsenje strani
      vleka = null;
      g.classList.remove("vleka");
      slika();
    };
    g.addEventListener("pointerup", konec);
    g.addEventListener("pointercancel", konec);
    g.addEventListener("keydown", (ev) => {
      const dan = red.indexOf(i);
      const cilj = { ArrowLeft: dan - 1, ArrowDown: dan - 1, ArrowRight: dan + 1, ArrowUp: dan + 1, Home: 0, End: 4 }[ev.key];
      if (cilj === undefined) return;
      ev.preventDefault();
      if (vleka || cilj < 0 || cilj > 4) return;
      red = zamenjaj(red, dan, cilj);
      slika();
    });
  });
  const gumb = (g, r) =>
    el.querySelector(`[data-g="${g}"]`).addEventListener("click", () => {
      red = [...r];
      slika();
    });
  gumb("tabela", TABELA);
  gumb("skupaj", SKUPAJ);

  let sir = 0;
  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (w && w !== sir) risi((sir = w));
  }).observe(svg.parentNode);
};
