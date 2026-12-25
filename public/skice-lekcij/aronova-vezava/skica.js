// Interaktivna skica lekcije o merjenju moči: Aronova vezava pri simetričnem bremenu, U_L = 400 V in I = 5 A kot v
// 4. primeru. P₁ = U_L I cos(φ + 30°), P₃ = U_L I cos(φ − 30°); pravo moč računa posebej iz faznih veličin.
const { abs, atan2, cos, hypot, max, min, PI, round, sin, sqrt } = Math;
const UL = 400;
const I = 5;
const DOLG = 0.82; // dolžina kazalca toka v enotah fazne napetosti

const st = (v) => (round(v) + 0).toLocaleString("sl-SI", { useGrouping: false }).replace("-", "−");
const r2 = (v) => +v.toFixed(2);
const rad = (d) => (d * PI) / 180;
const T = (x, y, s, k = "") => `<text x="${r2(x)}" y="${r2(y)}" class="${k}">${s}</text>`;
const U = (crka, i) => `<tspan class="i">${crka}</tspan>${i}`;

// Puščica od a do b: črta do dna konice in trikotna konica.
const puscica = (x1, y1, x2, y2, crta, konica, v) => {
  const d = hypot(x2 - x1, y2 - y1);
  if (d < 1.5) return "";
  const k = min(v, d);
  const [ux, uy] = [(x2 - x1) / d, (y2 - y1) / d];
  const [bx, by] = [x2 - ux * k, y2 - uy * k];
  const s = v * 0.46;
  return `<path class="${crta}" d="M${r2(x1)} ${r2(y1)}L${r2(bx)} ${r2(by)}"/><path class="${konica}" d="M${r2(x2)} ${r2(y2)}L${r2(bx - uy * s)} ${r2(by + ux * s)}L${r2(bx + uy * s)} ${r2(by - ux * s)}Z"/>`;
};

export const SKICE = {};

SKICE.vatmetra = (root) => {
  const el = root.querySelector(".skica");
  const kaz = el.querySelector(".kazalci");
  const ozadje = el.querySelector(".ozadje");
  const mer = el.querySelector(".merilnika");
  const roc = el.querySelector(".rocaj");
  const vnos = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  let fi = 20;
  let sred = { x: 0, y: 0 };

  const slika = () => {
    const P1 = UL * I * cos(rad(fi + 30));
    const P3 = UL * I * cos(rad(fi - 30));
    const P = 3 * (UL / sqrt(3)) * I * cos(rad(fi));

    const W = kaz.clientWidth;
    if (W) {
      const H = 270;
      const e = min((W - 40) / 3.05, 96);
      const ox = (W - 3.05 * e) / 2 + 1.85 * e;
      const oy = 26 + 1.5 * e;
      sred = { x: ox, y: oy };
      const q = (r, k) => [ox + r * e * cos(rad(k)), oy - r * e * sin(rad(k))];
      const vek = (r, k, crta, konica, v) => puscica(ox, oy, ...q(r, k), crta, konica, v);
      const lok = (od, ido, r, k) => {
        const [a, b] = [q(r, od), q(r, ido)];
        return `<path class="lok ${k}" d="M${a.map(r2).join(" ")}A${r2(r * e)} ${r2(r * e)} 0 0 ${ido < od ? 1 : 0} ${b.map(r2).join(" ")}"/>`;
      };
      const [t1, t3] = [90 - fi, 210 - fi];
      let s = "";
      // Oznaki U₁ in U₃ sta na nasprotni strani, kot se odmakne tok, da se ne prekrijeta z I₁ in I₃.
      const z = fi < 0;
      for (const [k, i, dx, dy] of [[90, "₁", z ? 16 : -16, 8], [330, "₂", 4, 16], [210, "₃", z ? -14 : 16, z ? 6 : 13]]) {
        const [x, y] = q(1, k);
        s += vek(1, k, "nap", "gn", 9) + T(x + dx, y + dy, U("U", i), "sr mu ob");
      }
      s += vek(sqrt(3), 120, "med w1", "g1", 11) + vek(sqrt(3), 180, "med w3", "g3", 11);
      const [xa, ya] = q(sqrt(3), 120);
      const [xb, yb] = q(sqrt(3), 180);
      s += T(xa - 6, ya + 6, U("U", "₁₂"), "de g1 k ob") + T(xb + 4, yb - 10, U("U", "₃₂"), "g3 k ob");
      s += lok(120, t1, 0.4, "w1") + (abs(fi - 30) > 0 ? lok(180, t3, 0.52, "w3") : "");
      s += vek(DOLG, t1, "tok w1", "g1", 14) + vek(DOLG, t3, "tok w3", "g3", 14);
      const [x1, y1] = q(DOLG + 0.3, t1);
      const [x3, y3] = q(DOLG + 0.16, t3);
      s += T(x1, y1 + 5, U("I", "₁"), "sr g1 k ob") + T(x3, y3 + 5, U("I", "₃"), "sr g3 k ob");
      kaz.setAttribute("viewBox", `0 0 ${W} ${H}`);
      kaz.setAttribute("height", H);
      ozadje.innerHTML = s;
      const [rx, ry] = q(DOLG, t1);
      roc.setAttribute("transform", `translate(${r2(rx)} ${r2(ry)}) rotate(${fi})`);

      // Vatmetra: skala od −1000 do 2000 W na loku 120°.
      let o = "";
      const R = 54;
      const kot = (p) => rad(-60 + ((p + 1000) / 3000) * 120);
      for (const [cx, p, ime, g] of [[W / 4, P1, "W₁", "g1"], [(3 * W) / 4, P3, "W₃", "g3"]]) {
        const cy = 88;
        const na = (r, v) => [cx + r * sin(kot(v)), cy - r * cos(kot(v))];
        const l = (r, a, b) => `M${na(r, a).map(r2).join(" ")}A${r} ${r} 0 0 1 ${na(r, b).map(r2).join(" ")}`;
        o += `<path class="neg" d="${l(R - 5, -1000, 0)}"/><path class="skala" d="${l(R, -1000, 2000)}"/>`;
        for (const v of [-1000, 0, 1000, 2000]) {
          const [a, b] = na(R + 5, v);
          const [c, d] = na(R, v);
          // Oznaki na koncih sta pod lokom, sicer ju pri 360 px odreže rob ali se prekrijeta.
          const [x, y] = v === -1000 || v === 2000 ? [c, d + 17] : [na(R + 16, v)[0], na(R + 16, v)[1] + 4];
          o += `<path class="skala" d="M${r2(a)} ${r2(b)}L${r2(c)} ${r2(d)}"/>` + T(x, y, st(v), "sr mu");
        }
        const [kx, ky] = na(R - 2, p);
        o += `<path class="kaz" d="M${r2(cx)} ${cy}L${r2(kx)} ${r2(ky)}"/><circle class="pest" cx="${r2(cx)}" cy="${cy}" r="5"/>`;
        o += T(cx, cy + 24, `${ime}: ${st(p)}\u00a0W`, `sr k ${g}`);
      }

      // Seštevanje s predznakom: najprej P₃ od ničle, nato P₁ od konca P₃.
      const [A, B] = [16, W - 16];
      const X = (v) => A + ((v + 1100) / 4700) * (B - A);
      const y3a = 168;
      const y1a = 190;
      const os = 212;
      o += T(A, 144, "Seštevanje s predznakom", "k");
      o += `<path class="os" d="M${A} ${os}H${B}"/>`;
      for (const v of [-1000, 0, 1000, 2000, 3000]) o += `<path class="os" d="M${r2(X(v))} ${os - 4}V${os + 4}"/>` + T(X(v), os + 18, st(v), "sr mu");
      o += `<path class="skala" d="M${r2(X(0))} ${y3a - 12}V${os}"/>`;
      o += puscica(X(0), y3a, X(P3), y3a, "korak w3", "g3", 13) + puscica(X(P3), y1a, X(P3 + P1), y1a, "korak w1", "g1", 13);
      o += `<path class="skala" stroke-dasharray="3 3" d="M${r2(X(P3))} ${y3a - 8}V${y1a + 8}"/>`;
      o += `<path class="prava" d="M${r2(X(P))} ${y1a - 9}V${os}"/><path class="tr" d="M${r2(X(P))} ${os}l-6 -9h12Z"/>`;
      o += T(max(A + 52, min(B - 62, X(P))), os + 40, `prava moč ${st(P)}\u00a0W`, "sr k");
      mer.setAttribute("viewBox", `0 0 ${W} ${H}`);
      mer.setAttribute("height", H);
      mer.innerHTML = o;
    }

    const w = (p) => `${st(p)}\u00a0W`;
    const f = `${st(fi)}°`;
    const [mali, veliki, pm, pv] = fi >= 0 ? ["W₁", "W₃", P1, P3] : ["W₃", "W₁", P3, P1];
    const a = abs(fi);
    const kap = fi < 0 ? "Tok prehiteva, zato vatmetra zamenjata vlogi. " : "";
    const opis =
      a === 90
        ? `${kap}Odčitka sta nasprotno enaka, vsota je nič: breme energijo le izmenjuje z omrežjem.`
        : a > 60
          ? `${kap}${mali} kaže ${w(pm)}, vsota je ${w(P)}. Kdor predznak spregleda, dobi ${w(abs(pm) + pv)}.`
          : a === 60
            ? `${kap}${mali} kaže natanko 0, čeprav teče 5\u00a0A. Vso moč ${w(P)} kaže ${veliki}.`
            : a === 0
              ? "Tok je v fazi z napetostjo: vatmetra kažeta enako, vsak polovico moči."
              : `${kap}Oba odčitka sta pozitivna, ${mali} kaže manj. Vsota je ${w(P)}.`;
    m("fi", f);
    m("k1", `${st(abs(fi + 30))}°`);
    m("k3", `${st(abs(fi - 30))}°`);
    m("v", w(P1 + P3));
    m("p", w(P));
    el.querySelector(".stanje").textContent = opis;
    vnos.value = fi;
    vnos.setAttribute("aria-valuetext", f);
    roc.setAttribute("aria-valuenow", fi);
    roc.setAttribute("aria-valuetext", `${f}. ${opis}`);
    mer.setAttribute("aria-label", `Pri faznem kotu ${f} kaže W₁ ${w(P1)}, W₃ ${w(P3)}. Vsota s predznakom je ${w(P1 + P3)}, prava moč ${w(P)}.`);
    el.querySelectorAll("button[data-f]").forEach((g) => g.setAttribute("aria-pressed", String(+g.dataset.f === fi)));
  };

  const nastavi = (v) => {
    fi = max(-90, min(90, round(v))) + 0;
    slika();
  };
  vnos.addEventListener("input", () => nastavi(+vnos.value));
  el.querySelectorAll("button[data-f]").forEach((g) => g.addEventListener("click", () => nastavi(+g.dataset.f)));

  let vlek = false;
  // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ročaja ustavi šele touchstart.
  roc.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
  roc.addEventListener("pointerdown", (ev) => {
    vlek = true;
    roc.setPointerCapture(ev.pointerId);
  });
  roc.addEventListener("pointermove", (ev) => {
    if (!vlek) return;
    const o = kaz.getBoundingClientRect();
    const t = (atan2(ev.clientX - o.left - sred.x, sred.y - (ev.clientY - o.top)) * 180) / PI; // 0 = navzgor, v smeri urinega kazalca
    if (abs(t - fi) < 150) nastavi(t); // čez spodnjo stran kazalec ne preskoči z 90° na −90°
  });
  for (const k of ["pointerup", "pointercancel"]) roc.addEventListener(k, () => (vlek = false));
  roc.addEventListener("keydown", (ev) => {
    const d = { ArrowRight: 1, ArrowUp: 1, ArrowLeft: -1, ArrowDown: -1, PageUp: 10, PageDown: -10, Home: -180, End: 180 }[ev.key];
    if (!d) return;
    ev.preventDefault();
    nastavi(fi + d);
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = kaz.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
};
