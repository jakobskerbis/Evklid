// Interaktivne skice lekcije o dušenem in vsiljenem nihanju. Predloge (HTML in SVG) so v slike.html, slog v slog.css.
// Vsaka krivulja in vsako število se izračuna iz formule.
const NS = "http://www.w3.org/2000/svg",
  TAU = 2 * Math.PI,
  { sin, cos, sqrt, exp, log, abs, max, min, PI } = Math;
const mirno = matchMedia("(prefers-reduced-motion: reduce)").matches;
const st = (v, d = 1) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d, useGrouping: false }).replace("-", "−");
const n = (v) => +v.toFixed(2);
const om = (v, a, b) => max(a, min(b, v));
const L = (pts, v, w = 1.5, x = "") =>
  `<path d="M${pts.map((p) => n(p[0]) + " " + n(p[1])).join("L")}" fill="none" stroke-linecap="round" stroke-linejoin="round" stroke-width="${w}" style="stroke:var(--${v})" ${x}/>`;
const P = (d, v, x = "") => `<path d="${d}" style="fill:${v.startsWith("url") ? v : `var(--${v})`}" ${x}/>`;
const R = (x, y, w, h, v, rx = 0, a = "") =>
  `<rect x="${n(x)}" y="${n(y)}" width="${n(max(0, w))}" height="${n(max(0, h))}" rx="${rx}" style="fill:${v.startsWith("url") ? v : `var(--${v})`}" ${a}/>`;
const C = (x, y, r, v, a = "") => `<circle cx="${n(x)}" cy="${n(y)}" r="${r}" style="fill:var(--${v})" ${a}/>`;
const T = (x, y, s, k = "", a = "") => `<text x="${n(x)}" y="${n(y)}" class="${k}" ${a}>${s}</text>`;
const pus = (x1, y1, x2, y2, v, w = 3, g = 8) => {
  const d = Math.hypot(x2 - x1, y2 - y1);
  if (d < 2) return "";
  g = min(g, d);
  const ux = (x2 - x1) / d,
    uy = (y2 - y1) / d,
    bx = x2 - ux * g,
    by = y2 - uy * g,
    h = g * 0.55;
  return (
    L(
      [
        [x1, y1],
        [bx, by],
      ],
      v,
      w,
    ) + P(`M${n(x2)} ${n(y2)}L${n(bx - uy * h)} ${n(by + ux * h)}L${n(bx + uy * h)} ${n(by - ux * h)}Z`, v)
  );
};
const kr = (f, a, b, m, k = "kr", x = "") => {
  let d = "";
  for (let i = 0; i <= m; i++) {
    const [X, Y] = f(a + ((b - a) * i) / m);
    d += (i ? "L" : "M") + n(X) + " " + n(Y);
  }
  return `<path d="${d}" class="${k}" ${x}/>`;
};
const NU = '<tspan class="i">ν</tspan>',
  ind = (k) => `<tspan dy="3" style="font-size:12px">${k}</tspan>`;

/** Ovojnica skice: plasti slike, meritve, risanje ob spremembi širine, zanka samo med ogledom. */
function skica(root, plasti, opis) {
  const el = root.querySelector(".skica"),
    svgs = [...el.querySelectorAll(".oder svg")];
  const g = plasti.map((ime, i) => {
    const s = document.createElementNS(NS, "g");
    svgs[ime.svg || 0].append(s);
    for (const [k, v] of Object.entries(ime.a || {})) s.setAttribute(k, v);
    return s;
  });
  svgs.forEach((s, i) => {
    s.setAttribute("class", "il");
    s.setAttribute("role", plasti.some((p) => (p.svg || 0) === i && p.a) ? "group" : "img");
    s.setAttribute("aria-label", opis[i]);
  });
  const o = {
    el,
    svgs,
    g,
    vidna: false,
    tece: false,
    b: (d) => el.querySelector(`[data-g="${d}"]`),
    m: (k, v) => {
      const e = el.querySelector(`[data-m="${k}"]`);
      if (e.textContent !== v) e.textContent = v;
    },
    s: (v) => {
      const e = el.querySelector(".stanje");
      if (e.textContent !== v) e.textContent = v;
    },
    dim: (i, W, H) => {
      svgs[i].setAttribute("viewBox", `0 0 ${W} ${H}`);
      svgs[i].setAttribute("height", H);
    },
    risi() {},
    korak() {},
    zazeni() {
      if (!o.tece) {
        o.tece = true;
        zanka();
      }
    },
    ustavi() {
      o.tece = false;
    },
  };
  let raf = 0,
    prej = 0;
  const kadar = (t) => {
    raf = 0;
    const dt = min(0.05, prej ? (t - prej) / 1000 : 0.016);
    prej = t;
    o.korak(dt);
    if (o.tece && o.vidna) zanka();
    else prej = 0;
  };
  const zanka = () => {
    if (!raf && o.tece && o.vidna) raf = requestAnimationFrame(kadar);
  };
  new IntersectionObserver(
    (e) => {
      o.vidna = e[e.length - 1].isIntersecting;
      zanka();
    },
    { threshold: 0.05 },
  ).observe(el.querySelector(".oder"));
  let sir = 0;
  o.zacni = () =>
    new ResizeObserver(() => {
      const w = svgs[0].clientWidth;
      if (w && w !== sir) {
        sir = w;
        o.risi(w);
      }
    }).observe(svgs[0].parentNode);
  return o;
}
/** Vlečenje v koordinatah slike (1 enota = 1 px). */
function vleci(e, svg, { zacetek, premik, konec }) {
  if (!e.classList.contains("vod")) e.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
  else {
    // vodoraven poteg premika vedro, navpičen pomika stran
    let s, h;
    e.addEventListener(
      "touchstart",
      (ev) => {
        s = ev.touches[0];
        h = null;
      },
      { passive: true },
    );
    e.addEventListener(
      "touchmove",
      (ev) => {
        const p = ev.touches[0];
        h ??= abs(p.clientX - s.clientX) > abs(p.clientY - s.clientY);
        if (h && ev.cancelable) ev.preventDefault();
      },
      { passive: false },
    );
  }
  const xy = (ev) => {
    const r = svg.getBoundingClientRect(),
      v = svg.viewBox.baseVal;
    return [((ev.clientX - r.left) * v.width) / r.width, ((ev.clientY - r.top) * v.height) / r.height];
  };
  let id = null;
  e.addEventListener("pointerdown", (ev) => {
    if (id !== null || ev.button) return;
    id = ev.pointerId;
    e.setPointerCapture(id);
    ev.preventDefault();
    e.focus({ preventScroll: true });
    zacetek?.(...xy(ev));
  });
  e.addEventListener("pointermove", (ev) => {
    if (ev.pointerId === id) premik(...xy(ev));
  });
  const k = (ev) => {
    if (ev.pointerId === id) {
      id = null;
      konec?.(...xy(ev));
    }
  };
  e.addEventListener("pointerup", k);
  e.addEventListener("pointercancel", k);
}
const gumbV = '<circle class="prazno" r="24" fill="transparent"/><circle class="krog" r="13"/><path class="pus" d="M-4 -3L0 -7L4 -3M-4 3L0 7L4 3"/>';
const gumbH = '<circle class="prazno" r="24" fill="transparent"/><circle class="krog" r="14"/><path class="pus" d="M-3 -4L-7 0L-3 4M3 -4L7 0L3 4"/>';
const deska = (x, y, l, tip, h) => {
  const f = (s) => (tip * (3 * s * s - s ** 3)) / 2,
    a = [];
  for (let i = 0; i <= 20; i++) a.push([x + (l * i) / 20, y - f(i / 20)]);
  return (
    P(
      "M" +
        a.map((p) => n(p[0]) + " " + n(p[1] - h / 2)).join("L") +
        "L" +
        a
          .reverse()
          .map((p) => n(p[0]) + " " + n(p[1] + h / 2))
          .join("L") +
        "Z",
      "url(#g-les)",
    ) +
    L(
      a.map((p) => [p[0], p[1] + h / 2 - 1]),
      "s-les3",
      2,
    ) +
    L(
      a.slice(3, 15).map((p) => [p[0], p[1] - h / 6]),
      "s-les3",
      0.8,
      'opacity=".6"',
    )
  );
};
const oder = (y, H, x = 14) => {
  let o = "";
  for (const q of [x, x + 26]) o += R(q - 4, 0, 8, H, "url(#g-jek)");
  o +=
    L(
      [
        [x, y + 60],
        [x + 26, y + 26],
      ],
      "s-jek2",
      4,
    ) +
    R(x - 12, y + 8, 50, 7, "url(#g-jekv)", 3) +
    R(x - 10, y - 13, 46, 6, "url(#g-jekv)", 3);
  for (const q of [x, x + 26]) o += R(q - 6, y + 6, 12, 11, "s-jek3", 2) + R(q - 6, y - 15, 12, 10, "s-jek3", 2);
  return o;
};

// Skica v bloku »:::skica nihanje/<ime>« → priklop na njen senčni koren (public/skice-lekcij/nalozi.js).
export const SKICE = {};

// 1. Dušeno nihanje deske -------------------------------------------------
SKICE.deska = (root) => {
  const o = skica(
    root,
    [
      {},
      {},
      {
        a: {
          class: "prijem",
          tabindex: 0,
          role: "slider",
          "aria-label": "Začetni odmik deske v milimetrih",
          "aria-orientation": "vertical",
          "aria-valuemin": -12,
          "aria-valuemax": 12,
        },
      },
    ],
    ["Deska na gradbenem odru in graf njenega odmika v odvisnosti od časa"],
  );
  const T0 = 0.25,
    sl = o.el.querySelector("input");
  let x0 = 10,
    q = 0.8,
    t = 0,
    z;
  // spust iz mirovanja: vrhovi so natanko pri N·T0 in merijo x0·q^N
  const x = (t) => {
    const d = -log(q) / T0,
      w = TAU / T0;
    return x0 * exp(-d * t) * (cos(w * t) + (d / w) * sin(w * t));
  };
  o.risi = (W) => {
    const s = W < 500,
      k = s ? 5 : 7,
      l = s ? 84 : 220,
      xd = 40,
      y0 = 12 * k + 26,
      H = 24 * k + 76,
      xt = xd + l,
      xg = xt + 58,
      xe = W - 22;
    z = { k, l, xd, y0, xt, X: (t) => xg + t * (xe - xg), Y: (v) => y0 - v * k, xg, xe };
    o.dim(0, W, H);
    let a = R(0, 0, xt + 12, H, "url(#g-nebo)") + oder(y0, H) + `<path class="rav" d="M${xd} ${y0}H${xe + 8}"/>`;
    for (const v of [-12, -8, -4, 0, 4, 8, 12]) a += `<path class="mr" d="M${xg} ${z.Y(v)}H${xe}"/>` + T(xg - 6, z.Y(v) + 4.5, st(v, 0), "de ob");
    for (let i = 0; i <= 4; i++)
      a +=
        `<path class="mr" d="M${n(z.X(i / 4))} ${z.Y(12)}V${z.Y(-12)}"/>` +
        T(z.X(i / 4), z.Y(-12) + 32, ["0", "0,25", "0,5", "0,75", "1"][i], "sr", s && i % 2 ? 'visibility="hidden"' : "");
    a +=
      `<path class="os" d="M${xg} ${z.Y(-12)}V${z.Y(12) - 6}"/>` +
      T(xg + 10, 13, '<tspan class="i">x</tspan> [mm]', "de") +
      T(W - 6, z.Y(-12) + 47, '<tspan class="i">t</tspan> [s]', "de");
    o.g[0].innerHTML = a;
    slika();
  };
  const slika = () => {
    if (!z) return;
    const v = x(t),
      F = (u) => [z.X(u), z.Y(x(u))],
      teka = o.tece || t > 0;
    const ovoj = (s) => kr((u) => [z.X(u), z.Y(s * abs(x0) * q ** (u / T0))], 0, 1, 60, "ov");
    let a = ovoj(1) + ovoj(-1) + kr((u) => [z.X(u), z.Y(x0 * cos((TAU * u) / T0))], 0, 1, 200, "kt") + kr(F, 0, 1, 240, "kr", teka ? 'opacity=".35"' : "");
    if (teka && t > 0) a += kr(F, 0, t, max(2, Math.round(240 * t)));
    for (let N = 0; N <= 4; N++) {
      const p = x0 * q ** N;
      a +=
        C(z.X(N / 4), z.Y(p), 3.6, "accent") +
        (N ? T(z.X(N / 4), z.Y(p) + (x0 > 0 ? -9 : 18), st(abs(p), abs(p - Math.round(p)) < 0.05 ? 0 : 1), "sr k t-gib ob") : "");
    }
    a +=
      `<path d="M${n(z.xt)} ${n(z.Y(v))}H${n(z.X(t))}" stroke-dasharray="2 4" stroke-width="1.4" style="stroke:var(--gib)"/>` +
      C(z.X(t), z.Y(v), 5.5, "accent");
    a += deska(z.xd - 24, z.y0, z.l + 24, v * z.k, 10);
    o.g[1].innerHTML = a;
    o.g[2].setAttribute("transform", `translate(${n(z.xt + 6)} ${n(z.Y(v))})`);
    if (!o.g[2].firstChild) o.g[2].innerHTML = gumbV;
    o.g[2].setAttribute("aria-valuenow", x0);
    o.g[2].setAttribute("aria-valuetext", st(x0, 0) + " mm");
    o.m("a", st(abs(x0), 0) + " mm");
    o.m("a3", st(abs(x0) * q ** 3, 1) + " mm");
    o.m("w3", st(100 * q ** 6, 0) + " %");
    o.m("t", "0,25 s");
    o.m("q", `${st(q, 2)}${q === 1 ? " (nedušeno)" : ""}`);
    o.b("spusti").textContent = o.tece ? "Ustavi" : "Spusti desko";
  };
  const stop = () => {
      o.ustavi();
      t = 0;
      slika();
    },
    go = () => {
      t = 0;
      o.zazeni();
      slika();
    };
  o.korak = (dt) => {
    if (!o.tece) return;
    t += dt / 4;
    if (t >= 1) return stop();
    slika();
  };
  const nast = (v) => {
    v = Math.round(om(v, -12, 12));
    if (abs(v) < 2) v = v < 0 || (v === 0 && x0 < 0) ? -2 : 2;
    x0 = v;
  };
  vleci(o.g[2], o.svgs[0], {
    zacetek: stop,
    premik: (X, Y) => {
      nast((z.y0 - Y) / z.k);
      slika();
    },
    konec: () => (mirno ? slika() : go()),
  });
  o.g[2].addEventListener("keydown", (e) => {
    const d = { ArrowUp: 1, ArrowRight: 1, ArrowDown: -1, ArrowLeft: -1 }[e.key];
    if (d) {
      stop();
      x0 = x0 + d;
      if (abs(x0) < 2) x0 = 2 * d;
      x0 = om(x0, -12, 12);
      slika();
    } else if (e.key === "Home") {
      stop();
      x0 = -12;
      slika();
    } else if (e.key === "End") {
      stop();
      x0 = 12;
      slika();
    } else if (e.key === "Enter" || e.key === " ") o.tece ? stop() : go();
    else return;
    e.preventDefault();
  });
  sl.oninput = () => {
    q = +sl.value;
    slika();
  };
  o.b("spusti").onclick = () => (o.tece ? stop() : go());
  o.zacni();
};

// 2. Resonančna krivulja --------------------------------------------------
SKICE.resonanca = (root) => {
  const o = skica(
    root,
    [
      {},
      {},
      { svg: 1 },
      {
        svg: 1,
        a: { class: "prijem ora", tabindex: 0, role: "slider", "aria-label": "Frekvenca vzbujanja v hercih", "aria-valuemin": 0.2, "aria-valuemax": 10 },
      },
    ],
    ["Deska, ki jo naprava izmenično potiska in vleče", "Resonančni krivulji deske z lastno frekvenco 4 Hz"],
  );
  // Q = 14,1 ustreza dušenju deske q = 0,8 (Q = π / −ln q); močnejše dušenje Q = 5
  const QS = [PI / -log(0.8), 5],
    amp = (u, Q) => 1 / sqrt((1 - (u / 4) ** 2) ** 2 + (u / 4 / Q) ** 2),
    faza = (u, Q) => Math.atan2(u / 4 / Q, 1 - (u / 4) ** 2);
  let nu = 1,
    i = 0,
    f = PI / 2,
    z,
    y;
  o.risi = (W) => {
    const H = o.el.clientWidth > 560 ? 262 : 232,
      x = 40,
      l = W - x - 62,
      y0 = 92;
    y = { x, l, y0, W, k: 3.2, xs: x + l * 0.5 };
    o.dim(0, W, H);
    const b = y.xs;
    o.g[0].innerHTML =
      R(0, 0, W, H, "url(#g-nebo)") +
      R(0, H - 20, W, 20, "s-tla") +
      oder(y0, H - 14) +
      `<path class="rav" d="M${x} ${y0}H${W - 8}"/>` +
      L(
        [
          [b - 22, H - 16],
          [b - 12, 172],
        ],
        "s-jek2",
        5,
      ) +
      L(
        [
          [b + 22, H - 16],
          [b + 12, 172],
        ],
        "s-jek2",
        5,
      ) +
      T(b + 38, 172, "naprava") +
      T(W - 10, H - 6, "", "de");
    const W2 = o.svgs[1].clientWidth || W,
      h = 262,
      xa = 34,
      xe = W2 - 26,
      yb = 194,
      yt = 26;
    z = { X: (u) => xa + (u * (xe - xa)) / 10, Y: (a) => yb - (a * (yb - yt)) / 16, xa, xe, yb, U: (X) => ((X - xa) * 10) / (xe - xa) };
    o.dim(1, W2, h);
    let a = "";
    for (const v of [0, 4, 8, 12, 16]) a += `<path class="mr" d="M${xa} ${z.Y(v)}H${xe}"/>` + T(xa - 6, z.Y(v) + 4.5, v, "de");
    for (const u of [0, 2, 4, 6, 8, 10]) a += `<path class="mr" d="M${z.X(u)} ${yb}V${yt}"/>` + T(z.X(u), yb + 17, u, "sr");
    a += `<path class="os" d="M${xa} ${yt - 6}V${yb}H${xe + 6}"/>` + T(8, 13, "amplituda [mm]") + T(W2 - 6, yb - 7, NU + " [Hz]", "de");
    o.g[2].innerHTML = a + "<g></g>";
    stalno();
    slika();
  };
  const stalno = () => {
    const g = o.g[2].lastChild,
      c = (j) => kr((u) => [z.X(u), z.Y(amp(u, QS[j]))], 0, 10, 400, j === i ? "kr" : "kt"),
      A = amp(nu, QS[i]);
    g.innerHTML =
      c(1 - i) +
      c(i) +
      T(z.X(4.45), z.Y(12), "šibko dušenje", "ob " + (i ? "mu" : "k t-gib")) +
      T(z.X(5.15), z.Y(3.2), "močnejše dušenje", "ob " + (i ? "k t-gib" : "mu")) +
      `<path d="M${n(z.X(nu))} ${z.yb + 28}V${z.yb + 21}M${n(z.X(nu))} ${z.yb + 3}V${n(z.Y(A))}" stroke-width="2" stroke-dasharray="4 3" style="stroke:var(--sila)"/>` +
      L(
        [
          [z.xa, z.yb + 42],
          [z.xe, z.yb + 42],
        ],
        "border",
        5,
      ) +
      C(z.X(nu), z.Y(A), 6, "accent", 'stroke-width="2.5" stroke="var(--surface)"');
    const e = o.g[3];
    if (!e.firstChild) e.innerHTML = gumbH;
    e.setAttribute("transform", `translate(${n(z.X(nu))} ${z.yb + 42})`);
    e.setAttribute("aria-valuenow", nu);
    e.setAttribute("aria-valuetext", st(nu) + " Hz, amplituda " + st(A, A >= 9.95 ? 0 : 1) + " mm");
    o.m("nu", st(nu) + " Hz");
    o.m("a", st(A, A >= 9.95 ? 0 : 1) + " mm");
    o.s(
      abs(nu - 4) < 0.05
        ? "Resonanca: naprava potiska v ritmu lastne frekvence deske."
        : abs(nu - 4) < 0.15
          ? "Blizu resonance: frekvenca vzbujanja je tik ob lastni frekvenci deske."
          : nu < 4
            ? A < 1.35
              ? "Počasno vzbujanje: deska sproti sledi sili."
              : "Blizu lastne frekvence: amplituda je večja."
            : A < 1
              ? "Prehitro vzbujanje: deska se komaj premakne, ko jo sila že vleče nazaj."
              : "Nad lastno frekvenco: amplituda je manjša kot v resonanci.",
    );
    for (const [b, j] of [
      ["sibko", 0],
      ["mocno", 1],
    ])
      o.b(b).setAttribute("aria-pressed", i === j);
  };
  const slika = () => {
    const A = amp(nu, QS[i]),
      F = sin(f),
      v = A * sin(f - faza(nu, QS[i])),
      { x, l, y0, k, xs } = y,
      s = (xs - x + 24) / (l + 24),
      ys = y0 - (v * k * (3 * s * s - s ** 3)) / 2,
      xt = x + l;
    let a =
      L(
        [
          [xs, ys + 5],
          [xs, 160],
        ],
        "s-jek3",
        6,
      ) +
      R(xs - 28, 146, 56, 30, "url(#g-jekv)", 4) +
      R(xs - 28, 153, 56, 16, "s-stroj", 0) +
      [0, 1, 2, 3, 4, 5, 6]
        .map((j) =>
          L(
            [
              [xs - 22 + j * 7.3, 153],
              [xs - 22 + j * 7.3, 169],
            ],
            "s-stroj2",
            1.6,
          ),
        )
        .join("");
    a += deska(x - 24, y0, l + 24, v * k, 10) + R(xs - 9, ys + 5, 18, 7, "s-jek3", 2);
    a +=
      L(
        [
          [xt + 8, y0 - A * k],
          [xt + 30, y0 - A * k],
        ],
        "gib",
        1.6,
      ) +
      L(
        [
          [xt + 8, y0 + A * k],
          [xt + 30, y0 + A * k],
        ],
        "gib",
        1.6,
      ) +
      (A * k > 9 ? pus(xt + 22, y0, xt + 22, y0 - A * k, "gib", 2, 7) + pus(xt + 22, y0, xt + 22, y0 + A * k, "gib", 2, 7) : "");
    a +=
      pus(xs, ys - 7, xs, ys - 7 - 34 * max(0, F), "sila", 5, 11) +
      (F < 0 ? pus(xs, ys - 7 - 34 * -F, xs, ys - 7, "sila", 5, 11) : "") +
      T(xs + 14, 30, "sila naprave", "k t-sila") +
      T(xt + 58, y0 - max(A * k, 6) - 8, st(A, A >= 9.95 ? 0 : 1) + " mm", "de k t-gib ob");
    o.g[1].innerHTML = a;
  };
  const vse = () => {
    stalno();
    slika();
  };
  o.korak = (dt) => {
    f += (TAU * nu * dt) / 5;
    slika();
  };
  const nast = (u) => {
    nu = Math.round(om(u, 0.2, 10) * 10) / 10;
    vse();
  };
  vleci(o.g[3], o.svgs[1], { premik: (X) => nast(z.U(X)) });
  // Dotik ali klik kjerkoli ob progi (±22 px). »click« in ne »pointerdown«: navpični pomik strani ga ne sproži. Začeti
  // se mora ob progi (poteg iz grafa vrednosti ne prestavi).
  const obProgi = (e) => z && abs(e.clientY - o.svgs[1].getBoundingClientRect().top - (z.yb + 42)) <= 22;
  let zacetek = false;
  o.svgs[1].addEventListener("pointerdown", (e) => (zacetek = obProgi(e)));
  o.svgs[1].addEventListener("click", (e) => {
    if (zacetek && obProgi(e)) nast(z.U(e.clientX - o.svgs[1].getBoundingClientRect().left));
  });
  o.g[3].addEventListener("keydown", (e) => {
    const d = { ArrowUp: 0.1, ArrowRight: 0.1, ArrowDown: -0.1, ArrowLeft: -0.1, PageUp: 1, PageDown: -1 }[e.key];
    if (d) nast(nu + d);
    else if (e.key === "Home") nast(0);
    else if (e.key === "End") nast(10);
    else return;
    e.preventDefault();
  });
  o.b("sibko").onclick = () => {
    i = 0;
    vse();
  };
  o.b("mocno").onclick = () => {
    i = 1;
    vse();
  };
  const p = o.b("pavza"),
    pp = () => (p.textContent = o.tece ? "Ustavi" : "Zaženi");
  p.onclick = () => {
    o.tece ? o.ustavi() : o.zazeni();
    pp();
  };
  if (!mirno) o.zazeni();
  pp();
  o.zacni();
};

// 3. Voda v vedru ---------------------------------------------------------
SKICE.vedro = (root) => {
  const o = skica(
    root,
    [{}, {}, { a: { class: "prijem vod" } }, {}],
    ["Prerez vedra z vodo, ki ga je mogoče premikati levo in desno; spodaj časovni potek gibanja vedra in vode"],
  );
  const F0 = 1.8,
    w0 = TAU * F0,
    Rv = 0.14,
    Q = 12,
    PX = 150 / 28,
    POV = 8,
    ROB = 5; // px na cm, povečava premikov, cm praznega roba
  let W = 0,
    cx,
    t = 0,
    x = 0,
    vx = 0,
    cilj = 0,
    h = 0,
    vh = 0,
    hod = 0,
    th = 0,
    vlece = false,
    xm = 0,
    kap = [],
    sled = [],
    obr = [],
    smer = 0,
    naj = 0,
    val = 0,
    polito = 0,
    dx0 = 0;
  const Yr = 74,
    Hv = 132,
    w = 75,
    bw = 54,
    Yg = Yr + ROB * PX,
    YS = 262;
  o.risi = (S) => {
    W = S;
    cx = W / 2;
    xm = min(W / 2 - 88, 110);
    o.dim(0, W, 318);
    const e = W < 420 ? 74 : 110;
    o.g[0].innerHTML =
      R(0, 0, W, 222, "url(#g-nebo)") +
      R(0, 212, W, 14, "s-tla") +
      L(
        [
          [e, YS],
          [W - 10, YS],
        ],
        "border",
        1,
      ) +
      L(
        [
          [e, YS + 34],
          [W - 10, YS + 34],
        ],
        "border",
        1,
      ) +
      T(10, YS + 4, "vedro", "k t-sila") +
      T(10, YS + 38, "voda", "k t-gib") +
      T(W - 10, 242, "zadnjih 5 s", "de mu");
    slika();
  };
  const slika = () => {
    const X = cx + x,
      q = (d) => w + ((bw - w) * d) / Hv,
      a = om(h * 100, -ROB * 1.12, ROB * 1.12) * PX;
    let vrh = "";
    for (let j = -10; j <= 10; j++) {
      const s = j / 10,
        y = Yg - a * sin((PI * s) / 2);
      vrh += (j > -10 ? "L" : "M") + n(X + s * (q(y - Yr) - 2)) + " " + n(y);
    }
    const e = W < 420 ? 74 : 110,
      tr = (k, y, m) =>
        sled.length > 1
          ? `<path d="M${sled.map((p) => n(W - 10 - ((t - p[0]) * (W - 10 - e)) / 5) + " " + n(y - p[k] * m)).join("L")}" fill="none" stroke-width="2.2" stroke-linejoin="round" style="stroke:var(--${k === 1 ? "sila" : "gib"})"/>`
          : "";
    o.g[1].innerHTML =
      `<ellipse cx="${n(X)}" cy="213" rx="${hod || vlece || abs(x) > 2 ? 48 : 62}" ry="4" style="fill:var(--s-senca)"/>` + tr(1, YS, 0.16) + tr(2, YS + 34, 3);
    if (!o.g[2].firstChild) o.g[2].innerHTML = `<g></g><rect x="${-w - 6}" y="4" width="${2 * w + 12}" height="${Yr + Hv}" fill="transparent"/>`; // prijemna ploskev ostane ista ves čas dotika
    o.g[2].lastChild.setAttribute("transform", `translate(${n(X)} 0)`);
    o.g[2].firstChild.innerHTML =
      `<path d="M${n(X - w + 2)} ${Yr - 2}C${n(X - w + 4)} ${Yr - 40} ${n(X - 40)} ${Yr - 50} ${n(X)} ${Yr - 50}S${n(X + w - 4)} ${Yr - 40} ${n(X + w - 2)} ${Yr - 2}" fill="none" stroke-width="3" style="stroke:var(--s-vrv)"/>` +
      R(X - 17, Yr - 55, 34, 9, "s-les2", 4.5) +
      L(
        [
          [X - 30, -10],
          [X - 8, Yr - 62],
        ],
        "s-majica",
        26,
      ) +
      L(
        [
          [X - 14, 4],
          [X - 8, Yr - 60],
        ],
        "s-koza",
        17,
      ) +
      [-10, -3, 4, 11]
        .map((d) =>
          L(
            [
              [X + d, Yr - 60],
              [X + d, Yr - 47],
            ],
            "s-koza",
            7.5,
          ),
        )
        .join("") +
      [-6.5, 0.5, 7.5]
        .map((d) =>
          L(
            [
              [X + d, Yr - 58],
              [X + d, Yr - 47],
            ],
            "s-les2",
            0.8,
          ),
        )
        .join("") +
      P(vrh + `L${n(X + bw)} ${Yr + Hv}H${n(X - bw)}Z`, "url(#g-voda)", 'opacity=".88"') +
      `<path d="${vrh}" fill="none" stroke-width="2.6" style="stroke:var(--s-voda1)"/>` +
      L(
        [
          [X - w, Yr],
          [X - bw, Yr + Hv],
          [X + bw, Yr + Hv],
          [X + w, Yr],
        ],
        "s-jek2",
        6,
      ) +
      L(
        [
          [X - w, Yr],
          [X - bw, Yr + Hv - 1],
        ],
        "s-jek1",
        2,
      ) +
      L(
        [
          [X - w - 4, Yr],
          [X - w + 3, Yr],
        ],
        "s-jek3",
        5,
      ) +
      L(
        [
          [X + w - 3, Yr],
          [X + w + 4, Yr],
        ],
        "s-jek3",
        5,
      );
    o.g[3].innerHTML = kap.map((k) => `<circle cx="${n(k.x)}" cy="${n(k.y)}" r="${k.r}" style="fill:var(--s-voda)"/>`).join("");
    const fr = hod || (obr.length > 2 ? (obr.length - 1) / 2 / (obr[obr.length - 1] - obr[0]) : 0);
    o.m("f", fr ? st(fr) + " Hz" : "miruje");
    o.m("f0", "1,8 Hz");
    o.m("v", st(min(val, ROB * 1.12)) + " cm");
    o.m("r", "5,0 cm");
    o.s(
      (hod || vlece) && t - polito < 1.2 && polito
        ? "Pljusk! Voda gre čez rob."
        : hod || vlece
          ? fr
            ? abs(fr - F0) < 0.18
              ? "Ritem se ujema z lastno frekvenco vode: val raste."
              : fr < F0
                ? "Ritem je počasnejši od lastnega: val ostane nizek."
                : "Ritem je hitrejši od lastnega: voda mu ne sledi."
            : "Zibaj vedro enakomerno."
          : val >= 0.05
            ? "Vzbujanja ni več: voda niha dušeno."
            : "Voda miruje.",
    );
    for (const b of ["1.2", "1.8"]) o.b(b).setAttribute("aria-pressed", hod === +b);
  };
  const poc = (dt) => {
    const m = 10,
      d = dt / m,
      M = PX * POV * 100; // px na resnični meter
    for (let j = 0; j < m; j++) {
      t += d;
      if (hod) {
        th += TAU * hod * d;
        cilj = 0.0042 * M * sin(th);
      }
      const a = 900 * (cilj - x) - 60 * vx;
      vx += a * d;
      x += vx * d;
      const ah = (-0.837 * Rv * w0 * w0 * (a / M)) / 9.81,
        cez = abs(h) * 100 > ROB;
      vh += (ah - w0 * w0 * h - (w0 / Q) * vh * (cez ? 14 : 1)) * d;
      h += vh * d;
      if (cez && t - polito > 0.05) {
        polito = t;
        const s = h > 0 ? 1 : -1;
        for (let i = 0; i < 3; i++)
          kap.push({ x: cx + x + s * (w + 3), y: Yr - 4, vx: s * (30 + 90 * Math.random()), vy: -60 - 90 * Math.random(), r: 2 + 2.5 * Math.random() });
      }
      const s = abs(vx) > 6 ? Math.sign(vx) : smer;
      if (s !== smer) {
        if (smer) obr.push(t);
        smer = s;
        if (obr.length > 6) obr.shift();
      }
    }
    if (obr.length && t - obr[obr.length - 1] > 1.2) {
      obr = [];
      smer = 0;
    }
    val = max(abs(h) * 100, val * exp(-dt / 1.5));
    if (abs(h) * 100 >= val) val = abs(h) * 100;
    for (const k of kap) {
      k.vy += 700 * dt;
      k.x += k.vx * dt;
      k.y += k.vy * dt;
    }
    kap = kap.filter((k) => k.y < 216).slice(-60);
    sled.push([t, x, h * 100]);
    while (sled.length && t - sled[0][0] > 5) sled.shift();
  };
  o.korak = (dt) => {
    poc(dt);
    if (!hod && !vlece && abs(x) < 0.3 && val < 0.03 && !kap.length) {
      o.ustavi();
      x = vx = h = vh = 0;
      val = 0;
    }
    slika();
  };
  vleci(o.g[2], o.svgs[0], {
    zacetek: (X) => {
      hod = 0;
      vlece = true;
      dx0 = X - x;
      o.zazeni();
    },
    premik: (X) => (cilj = om(X - dx0, -xm, xm)),
    konec: () => {
      vlece = false;
      cilj = 0;
    },
  });
  for (const b of ["1.2", "1.8"])
    o.b(b).onclick = () => {
      hod = +b;
      th = 0;
      obr = [];
      smer = 0;
      o.zazeni();
    };
  o.b("0").onclick = () => {
    hod = 0;
    cilj = 0;
    obr = [];
    smer = 0;
    if (o.tece) slika();
  };
  o.zacni();
};

// 4. Utež na vzmeti -------------------------------------------------------
SKICE.vzmet = (root) => {
  const ut = (j) => ({ a: { class: "prijem", tabindex: 0, role: "button", "aria-label": `${j}. utež 1 kg` } });
  const o = skica(root, [{}, {}, ut(1), ut(2), ut(3)], ["Vzmet z utežmi in sled njenega nihanja"]);
  const sl = o.el.querySelector("input"),
    M = 170,
    A = 0.1,
    D = 23;
  let k = 40,
    na = [true, false, false],
    f = 0,
    ys = null,
    z,
    t = 0,
    sled = [],
    drz = null;
  const xv = 74,
    kavelj = () => 24 + 64 + ((ys ?? 0) + A * cos(f)) * M,
    m = () => na.filter(Boolean).length,
    w = () => sqrt(k / m()),
    rav = () => (m() * 9.81) / k;
  const vrsta = () => {
    const v = [0, 1, 2].filter((j) => na[j] && drz?.j !== j);
    return v;
  };
  const napolni = () => {
    sled = [];
    for (let u = -4; u <= 0; u += 0.02) sled.push([t + u, rav() + A * cos(f + w() * u)]);
  };
  o.risi = (W) => {
    const H = 326,
      xp = min(W - 168, 170);
    z = { W, H, xs: 132, xe: W - 12, xp, yp: 312, mesto: (j) => [xp + 28 + j * 52, 312 - D] };
    o.dim(0, W, H);
    o.g[0].innerHTML =
      R(0, 0, xv + 46, H, "url(#g-nebo)") +
      R(14, 8, xv + 18, 14, "url(#g-les)", 2) +
      R(14, 20, xv + 18, 2.5, "s-les3") +
      R(xp - 2, 312, 164, 8, "url(#g-les)", 2) +
      R(xp - 2, 318, 164, 2.5, "s-les3") +
      T(z.xs, 16, "sled konca vzmeti", "mu") +
      `<path class="os" d="M${z.xs} 26V250"/>`;
    if (ys === null) {
      ys = rav();
      napolni();
    }
    slika();
  };
  const slika = () => {
    const y = kavelj(),
      nav = 9;
    let d = `M${xv} 22V30`;
    const a = 32,
      b = y - 12;
    for (let i = 0; i < nav * 12; i++) {
      const s = i / (nav * 12);
      d += `L${n(xv + 15 * sin(s * nav * TAU))} ${n(a + (b - a) * s + 3 * cos(s * nav * TAU))}`;
    }
    d += `L${xv} ${n(b + 3)}V${n(y)}`;
    const px = (z.xe - z.xs) / 4,
      tr = sled.map((p) => n(z.xs + (t - p[0]) * px) + " " + n(88 + p[1] * M));
    let o1 = "";
    for (let u = Math.ceil(t - 4); u <= t; u++) {
      const X = z.xs + (t - u) * px;
      o1 += `<path class="mr" d="M${n(X)} 34V244"/>`;
    }
    o.g[1].innerHTML =
      o1 +
      T(z.xe - 2, 262, "med črtama: 1 s", "de mu") +
      `<path d="M${tr.join("L")}" class="kr"/>` +
      `<path class="rav" d="M${xv - 34} ${n(88 + ys * M)}H${z.xe}"/>` +
      `<path d="M${xv + 4} ${n(y)}H${z.xs}" stroke-width="1.4" stroke-dasharray="2 4" style="stroke:var(--gib)"/>` +
      C(z.xs, y, 5, "accent") +
      `<path d="${d}" fill="none" stroke-width="3.2" stroke-linejoin="round" style="stroke:var(--s-jek3)"/><path d="${d}" fill="none" stroke-width="1.2" style="stroke:var(--s-jek1)"/>` +
      L(
        [
          [xv, y - 2],
          [xv, y + 8 + m() * D],
        ],
        "s-jek3",
        3,
      );
    const v = vrsta();
    [0, 1, 2].forEach((j) => {
      const e = o.g[j + 2];
      let X, Y;
      if (drz?.j === j) [X, Y] = [drz.x, drz.y];
      else if (na[j]) [X, Y] = [xv, y + 6 + v.indexOf(j) * D];
      else [X, Y] = z.mesto(j);
      if (!e.firstChild)
        e.innerHTML =
          '<rect class="prazno" x="-26" y="-11" width="52" height="44" fill="transparent"/>' +
          R(-25, 0, 50, D - 1.5, "url(#g-jek)", 4, 'class="obroc"') +
          `<text y="16" class="sr" style="font-size:12.5px;font-weight:700;fill:#1b222c">1 kg</text>`;
      e.setAttribute("transform", `translate(${n(X)} ${n(Y)})`);
      e.setAttribute("aria-pressed", na[j]);
    });
    o.m("m", m() + " kg");
    o.m("f", st(w() / TAU, 2) + " Hz");
    o.m("t", st(TAU / w(), 2) + " s");
    o.m("k", k + " N/m");
  };
  const mir = () => {
    if (!o.tece) {
      ys = rav();
      napolni();
    }
    slika();
  };
  const daj = (j, v) => {
    if (!v && m() === 1) return;
    na[j] = v;
  };
  [0, 1, 2].forEach((j) => {
    const e = o.g[j + 2];
    let s, pr;
    vleci(e, o.svgs[0], {
      zacetek: (X, Y) => {
        s = [X, Y];
        pr = false;
      },
      premik: (X, Y) => {
        if (!pr && Math.hypot(X - s[0], Y - s[1]) < 6) return;
        pr = true;
        drz = { j, x: om(X, 26, z.W - 26), y: om(Y - 10, 0, z.H - D) };
        slika();
      },
      konec: (X) => {
        drz = null;
        daj(j, pr ? X < z.xs + 20 : !na[j]);
        mir();
      },
    });
    e.addEventListener("keydown", (ev) => {
      if (ev.key === "Enter" || ev.key === " ") {
        ev.preventDefault();
        daj(j, !na[j]);
        mir();
      }
    });
  });
  o.korak = (dt) => {
    t += dt;
    f += w() * dt;
    ys += (rav() - ys) * min(1, dt * 5);
    sled.push([t, ys + A * cos(f)]);
    while (t - sled[0][0] > 4) sled.shift();
    slika();
  };
  sl.oninput = () => {
    k = +sl.value;
    mir();
  };
  const p = o.b("pavza"),
    pp = () => (p.textContent = o.tece ? "Ustavi" : "Zanihaj");
  p.onclick = () => {
    o.tece ? o.ustavi() : o.zazeni();
    pp();
  };
  if (!mirno) o.zazeni();
  pp();
  o.zacni();
};

// 5. Kompresor pri zagonu -------------------------------------------------
SKICE["kompresor-zagon"] = (root) => {
  const o = skica(
    root,
    [{}, {}, { svg: 1 }, { svg: 1 }],
    ["Kompresor na gumijastih nogicah se trese", "Tresenje kompresorja v odvisnosti od vrtljajev motorja, vrh pri 600 vrtljajih na minuto"],
  );
  const NU0 = sqrt(160000 / 40) / TAU,
    Q = 6,
    sl = o.el.querySelector("input"); // sunek vrtečega se motorja raste s kvadratom vrtljajev
  const g = (v) => {
      const r = v / 60 / NU0;
      return (r * r) / sqrt((1 - r * r) ** 2 + (r / Q) ** 2);
    },
    a = (v) => g(v) / g(1500);
  let N = 1500,
    f = 0,
    cilj = 1500,
    z,
    y;
  o.risi = (W) => {
    const H = 224;
    y = { W, x: W / 2, y: H - 46 };
    o.dim(0, W, H);
    o.g[0].innerHTML =
      R(0, 0, W, H, "s-nebo2", 0, 'opacity=".45"') +
      R(0, H - 30, W, 30, "s-beton") +
      R(0, H - 30, W, 2, "s-beton2") +
      `<ellipse cx="${W / 2 + 8}" cy="${H - 27}" rx="112" ry="5" style="fill:var(--s-senca)"/>`;
    const w = o.svgs[1].clientWidth || W,
      xa = 30,
      xe = w - 20,
      yb = 186,
      yt = 30;
    o.dim(1, w, 224);
    z = { X: (v) => xa + (v * (xe - xa)) / 1500, Y: (v) => yb - (v * (yb - yt)) / 5.5, yb };
    let q = "";
    for (const v of [0, 1, 2, 3, 4, 5]) q += `<path class="mr" d="M${xa} ${n(z.Y(v))}H${xe}"/>` + T(xa - 6, z.Y(v) + 4.5, v, "de");
    for (const v of [0, 600, 1500]) q += T(z.X(v), yb + 17, v, "sr") + `<path class="mr" d="M${n(z.X(v))} ${yb}V${yt}"/>`;
    q +=
      `<path class="os" d="M${xa} ${yt - 6}V${yb}H${xe + 6}"/>` +
      T(6, 13, "tresenje (med delom = 1)") +
      T(w - 6, yb + 34, "vrtljaji na minuto", "de") +
      kr((v) => [z.X(v), z.Y(a(v))], 0, 1500, 300) +
      T(z.X(760), z.Y(4.5), "resonanca", "k t-gib") +
      T(z.X(1500), z.Y(1) - 14, "delo", "de k");
    o.g[2].innerHTML = q;
    slika();
  };
  const slika = () => {
    const A = a(N),
      d = N ? A * 2.2 * sin(f) : 0,
      { x, y: Y } = y,
      ug = (q) => {
        const h = 16 - d;
        return P(
          `M${x + q - 11} ${n(Y + d)}H${x + q + 11}Q${n(x + q + 15 + d * 0.4)} ${n(Y + d + h / 2)} ${x + q + 12} ${Y + 16}H${x + q - 12}Q${n(x + q - 15 - d * 0.4)} ${n(Y + d + h / 2)} ${x + q - 11} ${n(Y + d)}Z`,
          "s-guma",
        );
      };
    o.g[1].innerHTML =
      ug(-62) +
      ug(62) +
      `<use href="#kompresor" x="${n(x)}" y="${n(Y + d)}"/>` +
      (N
        ? [1, 2]
            .map((j) =>
              A > j * 1.6
                ? L(
                    [
                      [x - 96 - j * 9, Y - 66],
                      [x - 100 - j * 9, Y - 50],
                      [x - 96 - j * 9, Y - 34],
                    ],
                    "gib",
                    2.4,
                  ) +
                  L(
                    [
                      [x + 96 + j * 9, Y - 66],
                      [x + 100 + j * 9, Y - 50],
                      [x + 96 + j * 9, Y - 34],
                    ],
                    "gib",
                    2.4,
                  )
                : "",
            )
            .join("")
        : "");
    o.g[3].innerHTML =
      `<path d="M${n(z.X(N))} ${z.yb}V${n(z.Y(A))}" stroke-width="2" stroke-dasharray="4 3" style="stroke:var(--sila)"/>` +
      C(z.X(N), z.Y(A), 6.5, "accent", 'stroke-width="2.5" stroke="var(--surface)"');
    o.m("n", st(N, 0));
    o.m("nu", st(N / 60) + " Hz");
    o.m("a", st(A));
    if (root.activeElement !== sl || o.el.dataset.teka) sl.value = N;
    sl.setAttribute("aria-valuetext", st(N, 0) + " vrtljajev na minuto");
    o.s(
      N < 5
        ? "Motor miruje."
        : abs(N - NU0 * 60) < 60
          ? "Resonanca: sunki motorja se ujemajo z lastno frekvenco 10,1 Hz."
          : N > 1490
            ? "Delo pri 25 Hz: daleč od resonance."
            : N < NU0 * 60
              ? "Pod lastno frekvenco."
              : "Nad lastno frekvenco.",
    );
  };
  o.korak = (dt) => {
    if (N !== cilj) {
      const hitrost = N > 450 && N < 800 ? 80 : 250; // skozi resonanco počasneje, da se vidi
      N = cilj > N ? min(cilj, N + dt * hitrost) : max(cilj, N - dt * hitrost);
    } else delete o.el.dataset.teka;
    f += (TAU * (N / 60) * dt) / 5;
    if (!N && !cilj) o.ustavi();
    slika();
  };
  const go = (od, d) => {
    o.el.dataset.teka = 1;
    if (od !== null) N = od;
    cilj = d;
    o.zazeni();
  };
  o.b("zagon").onclick = () => go(0, 1500);
  o.b("stop").onclick = () => go(null, 0);
  sl.oninput = () => {
    delete o.el.dataset.teka;
    N = cilj = +sl.value;
    if (!mirno) o.zazeni();
    slika();
  };
  o.zacni();
};

// 6. Gugalnica ------------------------------------------------------------
SKICE.gugalnica = (root) => {
  const o = skica(root, [{}, {}], ["Otrok na gugalnici, za njim oseba, ki ga poriva"]);
  const S = 0.82,
    l = 2,
    w0 = sqrt(9.81 / l),
    T0 = TAU / w0,
    q = 0.85,
    del = -log(q) / T0,
    SUN = ((8.2 * PI) / 180) * w0 * w0,
    TR = 0.55; // pospešek med potiskom, trajanje potiska [s]
  let W,
    px,
    th = 0,
    v = 0,
    t = 0,
    amp = 0,
    naj = 0,
    pot = 0,
    pom = 0,
    zad = -9,
    casi = [],
    nacin = "",
    nasl = 0,
    izid = "",
    xo = null,
    delo = 0,
    sunek = false;
  const py = 26,
    lp = l * 100 * S,
    tla = py + lp + 40;
  o.risi = (w) => {
    W = w;
    px = W * 0.5 + 22;
    o.dim(0, W, tla + 24);
    const f = 74;
    let a =
      R(0, 0, W, tla + 24, "url(#g-nebo)") +
      P(`M0 ${tla - 70}Q${W * 0.2} ${tla - 110} ${W * 0.45} ${tla - 74}T${W} ${tla - 88}V${tla}H0Z`, "s-dalj", 'opacity=".55"') +
      R(0, tla - 6, W, 30, "s-tla") +
      `<ellipse cx="${px}" cy="${tla + 6}" rx="70" ry="5" style="fill:var(--s-tla2)"/>`;
    a +=
      L(
        [
          [px - 20, py - 8],
          [px - f - 8, tla + 4],
        ],
        "s-les3",
        8,
      ) +
      L(
        [
          [px + 20, py - 8],
          [px + f + 8, tla + 4],
        ],
        "s-les3",
        8,
      );
    o.g[0].innerHTML = a;
    if (xo === null) xo = -46;
    slika();
  };
  const doseg = () => px + lp * sin(th) - 12 - (px + xo); // px od trupa porivača do otrokovega hrbta
  const slika = () => {
    const st0 = (th * 180) / PI,
      seka = sunek ? sin(om((t - zad) / TR, 0, 1) * PI) : 0,
      bx = px + xo,
      by = tla;
    const hx = px + lp * sin(th),
      hy = py + lp * cos(th),
      rx = min(bx + 12 + 30 + 26 * seka, hx - 9),
      ry = hy - 32 * S - 6;
    let a = "";
    if (amp > 0.03) for (const s of [-1, 1]) a += `<path class="rav" d="M${px} ${py}L${n(px + s * lp * sin(amp))} ${n(py + lp * cos(amp))}" opacity=".7"/>`;
    a += `<ellipse cx="${n(hx)}" cy="${tla + 6}" rx="26" ry="4" style="fill:var(--s-senca)"/><ellipse cx="${n(bx)}" cy="${by + 6}" rx="26" ry="4" style="fill:var(--s-senca)"/>`;
    const roka = (d, b) =>
      L(
        [
          [bx + 2 + d, by + 4 - 138 * S],
          [(bx + rx) / 2, (by + 4 - 138 * S + ry) / 2 + 9],
          [rx, ry],
        ],
        b,
        8.5,
      ) + C(rx, ry, 4, "s-koza");
    a +=
      roka(3, "s-les3").replace("s-les3", "s-majica2") + `<use href="#porivac" transform="translate(${n(bx)} ${by + 4}) scale(${S})"/>` + roka(0, "s-majica2");
    a +=
      `<g transform="rotate(${n(-st0)} ${px} ${py})">` +
      L(
        [
          [px + 4, py],
          [px + 4, py + lp],
        ],
        "s-vrv",
        1.6,
      ) +
      `<use href="#otrok" transform="translate(${px} ${py + lp - 2}) scale(${S * 0.92})"/>` +
      R(px - 19, py + lp - 3, 38, 6, "url(#g-les)", 2) +
      L(
        [
          [px - 2, py],
          [px - 2, py + lp],
        ],
        "s-vrv",
        2,
      ) +
      "</g>";
    a += R(px - 34, py - 14, 68, 11, "url(#g-les)", 3) + C(px, py - 3, 4, "s-jek3");
    if (sunek) a += pus(hx + 22, hy - 60, hx + 22 + 34, hy - 60, "sila", 5, 11);
    if (amp > 0.03)
      a += T(px + lp * sin(amp) + 6, py + lp * cos(amp) + 34 > tla ? tla - 12 : py + lp * cos(amp) + 34, st((amp * 180) / PI, 0) + "°", "k t-gib ob");
    o.g[1].innerHTML = a;
    o.m("a", st((amp * 180) / PI, 0) + "°");
    o.m("n", pot ? `${pot}, od tega ${pom} v pomoč` : "0");
    o.m("t", st(T0) + " s");
    const r = casi.length > 2 ? (casi[casi.length - 1] - casi[0]) / (casi.length - 1) : 0;
    o.m("r", r ? "vsake " + st(r) + " s" : "–");
    o.s(izid || "Gugalnica miruje. Porini in opazuj, kdaj se začne bratec gibati stran od tebe.");
    for (const b of ["prav", "narobe"]) o.b(b).setAttribute("aria-pressed", nacin === b);
    o.el.querySelector(".stanje").setAttribute("aria-live", nacin ? "off" : "polite"); // samodejni potiski: bralnik ne bere vsakega
  };
  const porini = () => {
    if (sunek) return;
    o.zazeni();
    if (doseg() > 78) {
      izid = "Predaleč je, nisi ga dosegel. Počakaj, da se vrne k tebi.";
      return slika();
    }
    zad = t;
    delo = 0;
    sunek = true;
    if (!nacin || !izid) izid = "Potiskaš.";
    pot++;
    casi.push(t);
    if (casi.length > 5) casi.shift();
    slika();
  };
  const konecSunka = () => {
    sunek = false;
    const pomoc = delo > 0;
    if (pomoc) pom++; // delo sile na tej poti: pozitivno doda energijo, negativno jo vzame
    izid = pomoc
      ? nacin === "prav"
        ? "Vsak potisk pride, ko se bratec začne gibati stran: zamahi rastejo."
        : "Potisk v smeri gibanja: dodal si energijo."
      : "Potisk proti gibanju: bratca si zavrl.";
  };
  o.korak = (dt) => {
    const m = 8,
      d = dt / m;
    for (let i = 0; i < m; i++) {
      t += d;
      const pv = v;
      v += (-w0 * w0 * sin(th) - 2 * del * v + (sunek ? SUN : 0)) * d;
      if (sunek) {
        delo += v * d;
        if (t - zad >= TR) konecSunka();
      }
      th += v * d;
      if (pv * v < 0) naj = abs(th);
      if (nacin === "prav" && th < 0 && pv < 0 && v >= 0) porini();
      if (nacin === "narobe" && t >= nasl) {
        nasl += 1.8;
        porini();
      }
    }
    amp = Math.acos(om(cos(th) - (v * v) / (2 * w0 * w0), -1, 1));
    xo += sunek ? (max(xo, lp * sin(th) - 46) - xo) * min(1, dt * 12) : (-(lp * sin(amp)) - 46 - xo) * min(1, dt * 4);
    if (!nacin && amp < 0.006 && t - zad > 3) {
      o.ustavi();
      th = v = amp = 0;
      izid = "";
    }
    slika();
  };
  o.b("porini").onclick = () => {
    nacin = "";
    porini();
  };
  const nac = (b) => {
    nacin = b;
    nasl = t + 0.1;
    casi = [];
    izid = "";
    pot = pom = 0;
    o.zazeni();
    if (b === "prav" && amp < 0.05) porini();
  };
  o.b("prav").onclick = () => nac("prav");
  o.b("narobe").onclick = () => nac("narobe");
  o.b("znova").onclick = () => {
    nacin = "";
    th = v = amp = 0;
    pot = pom = 0;
    casi = [];
    izid = "";
    xo = -46;
    zad = -9;
    sunek = false;
    o.ustavi();
    slika();
  };
  o.zacni();
};
