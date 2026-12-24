// Interaktivna skica lekcije o gredeh: napetosti v eni točki na površini med vrtenjem (gred iz Primera 1).
// σ(φ) = −σa·cos φ, φ merimo od vrha; σa = 32M/(πd³), τ = 16T/(πd³). Če se sila vrti z gredjo, je σ stalna.
const { PI, sin, cos, atan2, round, min } = Math;
const D = 25;
const SA = (32 * 60000) / (PI * D ** 3);
const TAU = (16 * 80000) / (PI * D ** 3);

const st = (v, d = 1) => {
  const s = v.toFixed(d);
  return (+s === 0 ? (0).toFixed(d) : s).replace("-", "−").replace(".", ",");
};
const predznak = (v) => (+v.toFixed(1) > 0 ? "+" : "") + st(v);
const r2 = (v) => +v.toFixed(2);
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;

export const SKICE = {};

SKICE.tocka = (root) => {
  const el = root.querySelector(".skica");
  const prerez = el.querySelector(".prerez");
  const potek = el.querySelector(".potek");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let kot = 0;
  let zGredjo = false;
  let anim = 0;
  const sigma = (stopinje) => (zGredjo ? -SA : -SA * cos((stopinje * PI) / 180));

  const CX = 150;
  const CY = 142;
  const R = 78;
  prerez.innerHTML = `<g class="polje"></g><g class="rocaj" tabindex="0" role="slider" aria-label="Zasuk gredi" aria-valuemin="0" aria-valuemax="360"><circle class="cilj" r="24"/><circle class="obroc" r="14"/><circle class="toc" r="9"/></g>`;
  const polje = prerez.querySelector(".polje");
  const rocaj = prerez.querySelector(".rocaj");

  const slika = () => {
    const f = (kot * PI) / 180;
    const s = sigma(kot);
    const sila = zGredjo ? kot : 0; // smer, iz katere pritiska sila
    const lok = (r) => `M${CX - R} ${CY}A${R} ${R} 0 0 ${r} ${CX + R} ${CY}Z`;
    // Napisa »tlak« in »nateg« se selita s silo, a ostaneta pokončna.
    const nap = (a, b) => T(CX + 40 * sin(a), CY - 40 * cos(a) + 5, b, "sr k ob");
    const fs = (sila * PI) / 180;
    polje.innerHTML =
      `<g transform="rotate(${sila} ${CX} ${CY})"><path class="tl" d="${lok(1)}"/><path class="na" d="${lok(0)}"/><path class="meja" d="M${CX - R} ${CY}H${CX + R}"/><path class="sila" d="M${CX} ${CY - R - 44}V${CY - R - 21}"/><path class="konica" d="M${CX - 7} ${CY - R - 23}h14l-7 11z"/></g>` +
      `<circle cx="${CX}" cy="${CY}" r="${R}" fill="none" class="os"/>` +
      `<rect class="utor" x="${CX - 6}" y="${CY + R - 9}" width="12" height="9" transform="rotate(${kot} ${CX} ${CY})"/>` +
      nap(fs, "tlak") +
      nap(fs + PI, "nateg") +
      T(CX + (R + 34) * sin(fs) + 16 * cos(fs), CY - (R + 34) * cos(fs) + 16 * sin(fs) + 5, "F", "i k sr");
    rocaj.setAttribute("transform", `translate(${r2(CX + R * sin(f))} ${r2(CY - R * cos(f))})`);
    const opisTocke = `${round(kot)} stopinj, upogibna napetost ${predznak(s)} MPa`;
    rocaj.setAttribute("aria-valuenow", round(kot));
    rocaj.setAttribute("aria-valuetext", opisTocke);
    drs.value = kot;
    drs.setAttribute("aria-valuetext", opisTocke);

    const W = potek.clientWidth;
    if (W) {
      const H = 264;
      const X = (x) => 50 + (x / 360) * (W - 50 - 18);
      const Y = (y) => 118 - (y / 50) * 100;
      let a = "";
      for (const y of [-40, -20, 0, 20, 40]) a += `<path class="mr" d="M${X(0)} ${Y(y)}H${r2(X(360))}"/>` + T(36, Y(y) + 4.5, st(y, 0), "de mu");
      for (const x of [0, 90, 180, 270, 360]) a += `<path class="mr" d="M${r2(X(x))} ${Y(50)}V${Y(-50)}"/>` + T(X(x), Y(-50) + 16, `${x}°`, "sr");
      let sled = "";
      for (let x = 0; x <= kot; x += 3) sled += `${x ? "L" : "M"}${r2(X(x))} ${r2(Y(sigma(x)))}`;
      if (kot) sled += `L${r2(X(kot))} ${r2(Y(s))}`;
      a += `<path class="os" d="M${X(0)} ${Y(0)}H${r2(X(360))}"/><path class="nor" d="M${X(0)} ${r2(Y(TAU))}H${r2(X(kot))}"/><path class="kr" d="${sled}"/>`;
      a += `<path class="meja" d="M${r2(X(kot))} ${Y(50)}V${Y(-50)}"/><circle class="toc" cx="${r2(X(kot))}" cy="${r2(Y(s))}" r="7"/><circle class="t-nor" cx="${r2(X(kot))}" cy="${r2(Y(TAU))}" r="5"/>`;
      const levo = kot > 300;
      const dx = levo ? -13 : 13;
      a += T(X(kot) + dx, Y(s) + (s > 0 ? -8 : 18) * (Math.abs(s - TAU) < 14 && s > 0 ? (s > TAU ? 1 : -2) : 1), "σ", `i k ob t-kr${levo ? " de" : ""}`);
      a += T(X(kot) + dx, Y(TAU) + (s > TAU && s - TAU < 20 ? 18 : -7), "τ", `i k ob t-nor${levo ? " de" : ""}`);
      a += T(X(360), H - 6, "kot zasuka", "de");
      potek.setAttribute("viewBox", `0 0 ${W} ${H}`);
      potek.setAttribute("height", H);
      potek.innerHTML = a;
    }
    potek.setAttribute("aria-label", `Napetost v točki med vrtenjem. Pri ${round(kot)}° je upogibna ${predznak(s)} MPa, strižna ${st(TAU)} MPa.`);
    m("k", `${round(kot)}°`);
    m("s", `${predznak(s)} MPa`);
    m("t", `${st(TAU)} MPa`);
    m("o", zGredjo ? "stalna" : `niha za ±${st(SA)} MPa`);
    m("opazi", zGredjo
      ? "točka se vrti skupaj s silo in ostane na isti strani, zato je njena upogibna napetost stalna. Vrtečo se silo čutita ležaj in ohišje."
      : "sila se ne spreminja, upogibna napetost pa gre v vsakem vrtljaju iz tlaka v nateg in nazaj. Strižna je ves čas enaka, zato jo pri utrujanju upoštevamo z manjšim deležem.");
    const kje = +s.toFixed(1) === 0 ? "na meji med tlakom in nategom" : s < 0 ? "na tlačni strani" : "na natezni strani";
    // Med animacijo bralnik zaslona ne bere vsakega vmesnega kota.
    if (!anim) el.querySelector(".stanje").textContent = `Točka je ${kje}.`;
  };
  const ustavi = () => {
    cancelAnimationFrame(anim);
    anim = 0;
  };
  const nastavi = (k) => {
    ustavi();
    kot = k;
    slika();
  };

  drs.addEventListener("input", () => nastavi(+drs.value));
  rocaj.addEventListener("keydown", (e) => {
    const korak = { ArrowRight: 5, ArrowUp: 5, ArrowLeft: -5, ArrowDown: -5, PageUp: 45, PageDown: -45 }[e.key];
    if (!korak && e.key !== "Home" && e.key !== "End") return;
    e.preventDefault();
    nastavi(e.key === "Home" ? 0 : e.key === "End" ? 360 : Math.max(0, min(360, round(kot) + korak)));
  });
  let vlece = false;
  rocaj.addEventListener("pointerdown", (e) => {
    vlece = true;
    rocaj.setPointerCapture(e.pointerId);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (!vlece) return;
    const p = new DOMPoint(e.clientX, e.clientY).matrixTransform(prerez.getScreenCTM().inverse());
    const k = (round((atan2(p.x - CX, CY - p.y) * 36) / PI) * 5 + 360) % 360;
    nastavi(k === 0 && kot > 180 ? 360 : k);
  });
  for (const d of ["pointerup", "pointercancel"]) rocaj.addEventListener(d, () => (vlece = false));

  el.querySelectorAll("[data-s]").forEach((b) =>
    b.addEventListener("click", () => {
      zGredjo = b.dataset.s === "1";
      el.querySelectorAll("[data-s]").forEach((x) => x.setAttribute("aria-pressed", x === b));
      nastavi(kot);
    }),
  );
  el.querySelector("[data-v]").addEventListener("click", () => {
    ustavi();
    // Brez animacije se gred zasuka za četrt vrtljaja na klik.
    if (matchMedia("(prefers-reduced-motion: reduce)").matches) return nastavi(kot >= 360 ? 90 : min(360, kot + 90));
    let zac = 0;
    const korak = (cas) => {
      zac ||= cas;
      kot = min(360, ((cas - zac) / 4000) * 360);
      if (kot >= 360) return nastavi(360);
      anim = requestAnimationFrame(korak);
      slika();
    };
    anim = requestAnimationFrame(korak);
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = potek.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
