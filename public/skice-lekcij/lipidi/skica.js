// Interaktivne skice lekcije o lipidih. Predloge (HTML in SVG) so v slike.html, slog v slog.css.
// Vsaka krivulja in vsako število se izračuna iz formule.
const NS = "http://www.w3.org/2000/svg";
const mirno = () => matchMedia("(prefers-reduced-motion: reduce)").matches;
const omeji = (v, a, b) => Math.max(a, Math.min(b, v));
const st = (v, d = 0) => v.toFixed(d).replace(".", ",");
const lepo = (t) => t * t * (3 - 2 * t);
const ses = (koren) => {
  const svg = koren.querySelector(".oder svg");
  return {
    koren,
    svg,
    $: (s) => koren.querySelector(s),
    $$: (s) => [...koren.querySelectorAll(s)],
    o: (k, v) => {
      const e = koren.querySelector(`[data-o="${k}"]`);
      if (e.innerHTML !== v) e.innerHTML = v;
    },
  };
};
// Animacija od 0 do 1; vrne funkcijo za prekinitev. Ob zmanjšanem gibanju skoči na konec.
const teci = (ms, f, konec) => {
  if (mirno()) {
    f(1);
    konec?.();
    return () => {};
  }
  let t0 = null,
    id = requestAnimationFrame(function k(t) {
      t0 ??= t;
      const u = Math.min(1, (t - t0) / ms);
      f(lepo(u));
      if (u < 1) id = requestAnimationFrame(k);
      else konec?.();
    });
  return () => cancelAnimationFrame(id);
};
const tocka = (svg, e) => new DOMPoint(e.clientX, e.clientY).matrixTransform(svg.getScreenCTM().inverse());
// Vlečenje ročaja z miško ali prstom; premik = razlika od začetka v enotah risbe.
const vleci = (rocaj, svg, { zacni, premik, konec }) => {
  let z = null,
    kje = false;
  rocaj.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  rocaj.addEventListener("pointerdown", (e) => {
    if (e.button) return;
    rocaj.setPointerCapture(e.pointerId);
    z = tocka(svg, e);
    kje = false;
    zacni?.(z);
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (!z) return;
    const p = tocka(svg, e);
    if (Math.hypot(p.x - z.x, p.y - z.y) > 4) kje = true;
    if (kje) premik(p.x - z.x, p.y - z.y, p);
  });
  const spusti = () => {
    if (z) {
      z = null;
      konec?.(kje);
    }
  };
  rocaj.addEventListener("pointerup", spusti);
  rocaj.addEventListener("pointercancel", spusti);
};
const smer = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, -1], ArrowDown: [0, 1] };
const izbira = (gumbi, i) => gumbi.forEach((b, k) => b.setAttribute("aria-pressed", k === i));
// Ion mila z glavo v (0, 0) in repom v smeri osi x
const ion = (oce, { L = 26, r = 5, n = 6, w = 2 } = {}) => {
  const g = document.createElementNS(NS, "g");
  let d = "";
  for (let i = 0; i <= n; i++) d += `${(r * 0.8 + (L * i) / n).toFixed(1)},${i === 0 || i === n ? 0 : i % 2 ? w : -w} `;
  g.innerHTML = `<polyline class="rep" points="${d}"/><circle class="glava" r="${r}"/><path class="minus" d="M${-r / 2} 0h${r}"/>`;
  oce.append(g);
  return g;
};
const minusRaven = (g, kot) => g.lastChild.setAttribute("transform", `rotate(${-kot})`);

// Skica v bloku »:::skica lipidi/<ime>« → priklop na njen senčni koren (public/skice-lekcij/nalozi.js).
export const SKICE = {};

/* 1. Kapljica: odsek krogle s prostornino 50 mm³ */
SKICE.kapljica = (root) => {
  const s = ses(root.querySelector(".skica")),
    MM = 20,
    X = 170,
    Y = 118,
    V = 50;
  const zob = s.$(".zob"),
    kap = s.$(".kap"),
    blesk = s.$(".blesk"),
    mere = s.$(".mere"),
    gel = s.$(".gel");
  const ioni = Array.from({ length: 13 }, () => ion(s.$(".ioni"), { L: 15, r: 4, n: 5, w: 1.6 }));
  let q = 0,
    tip = { x: 262, y: 56 },
    id = 0,
    prej = 0,
    dotik = false,
    ustavi = () => {};
  const oblika = () => {
    const kot = ((85 - 65 * q) * Math.PI) / 180,
      t = Math.tan(kot / 2);
    const a = Math.cbrt((6 * V) / (Math.PI * t * (3 + t * t)));
    return { kot, a, h: a * t, R: a / Math.sin(kot) };
  };
  const gladina = (x) => {
    const o = oblika(),
      dx = (x - X) / MM;
    return Math.abs(dx) >= o.a ? Y : Y - (Math.sqrt(o.R ** 2 - dx * dx) - (o.R - o.h)) * MM;
  };
  const vKaplji = () => tip.y > gladina(tip.x) - 2 && Math.abs(tip.x - X) < oblika().a * MM;
  const risi = () => {
    const o = oblika(),
      a = o.a * MM,
      h = o.h * MM,
      R = o.R * MM,
      cy = Y - h + R;
    kap.setAttribute("d", `M${X - a} ${Y}A${R} ${R} 0 0 1 ${X + a} ${Y}Z`);
    const k = (u, rr) => `${(X + rr * Math.sin(u)).toFixed(1)} ${(cy - rr * Math.cos(u)).toFixed(1)}`;
    blesk.setAttribute("d", `M${k(-o.kot * 0.72, R - 5)}A${R - 5} ${R - 5} 0 0 1 ${k(-o.kot * 0.32, R - 5)}`);
    mere.setAttribute("d", `M${X - a} ${Y}V146M${X + a} ${Y}V146`);
    ioni.forEach((g, i) => {
      const u = o.kot * 0.86 * ((i - 6) / 6),
        red = Math.abs(i - 8.5) / 9,
        v = omeji(q * 1.6 - red * 0.6, 0, 1);
      const kot = (u * 180) / Math.PI - 90;
      g.setAttribute("transform", `translate(${k(u, R - 3)}) rotate(${kot})`);
      minusRaven(g, kot);
      g.style.opacity = omeji(v * 1.6, 0, 1);
    });
    gel.style.opacity = 1 - 0.75 * q;
    zob.setAttribute("transform", `translate(${tip.x} ${tip.y})`);
    s.o("d", `${st(2 * o.a, 1)} mm`);
    s.o("h", `${st(o.h, 1)} mm`);
    s.o(
      "op",
      q >= 1
        ? "<b>Opazi:</b> premer se je skoraj podvojil, višina se je zmanjšala, vode pa je ves čas enako. Ioni na gladini so znižali površinsko napetost."
        : q > 0
          ? "<b>Opazi:</b> ioni se nabirajo na gladini, glave v vodi, repi v zraku. Več ko jih je, bolj se kapljica razleze." +
            (vKaplji() ? "" : " Zobotrebec ni več v kapljici, potisni ga nižje.")
          : "<b>Opazi:</b> dokler detergenta ni, voda drži skupaj in kapljica ostane izbočena.",
    );
  };
  const korak = (t) => {
    id = 0;
    if (mirno() && vKaplji()) q = 1;
    else if (vKaplji()) {
      q = Math.min(1, q + (prej ? Math.min(50, t - prej) : 16) / 1900);
      if (dotik) tip.y = Math.min(Y - 3, gladina(tip.x) + 5);
    }
    prej = t;
    risi();
    if (q < 1 && vKaplji()) id = requestAnimationFrame(korak);
    else {
      prej = 0;
      dotik = false;
    }
  };
  const pozeni = () => {
    risi();
    if (!id && q < 1 && vKaplji()) {
      prej = 0;
      id = requestAnimationFrame(korak);
    }
  };
  const nastavi = (x, y) => {
    tip = { x: omeji(x, 24, 290), y: omeji(y, 40, Y - 3) };
    pozeni();
  };
  const dotakni = () => {
    ustavi();
    const z = { ...tip };
    dotik = true;
    ustavi = teci(
      600,
      (u) => {
        const x = z.x + (186 - z.x) * u;
        tip = { x, y: z.y + (gladina(186) + 5 - z.y) * u };
        risi();
      },
      pozeni,
    );
  };
  let z0;
  vleci(zob, s.svg, {
    zacni: () => {
      ustavi();
      dotik = false;
      z0 = { ...tip };
    },
    premik: (dx, dy) => nastavi(z0.x + dx, z0.y + dy),
  });
  zob.addEventListener("keydown", (e) => {
    if (e.key === "Enter" || e.key === " ") {
      e.preventDefault();
      return dotakni();
    }
    const d = smer[e.key];
    if (!d) return;
    e.preventDefault();
    ustavi();
    dotik = false;
    nastavi(tip.x + d[0] * 8, tip.y + d[1] * 8);
  });
  s.$('[data-b="dot"]').onclick = dotakni;
  s.$('[data-b="nova"]').onclick = () => {
    ustavi();
    cancelAnimationFrame(id);
    id = 0;
    prej = 0;
    dotik = false;
    q = 0;
    tip = { x: 262, y: 56 };
    risi();
  };
  risi();
};

/* 2. Estrenje: tri kisline na glicerol */
SKICE.estrenje = (root) => {
  const s = ses(root.querySelector(".skica")),
    VRSTE = [52, 114, 176],
    DALEC = 122;
  const ime = ["glicerol", "mono&shy;glicerid", "di&shy;glicerid", "tri&shy;glicerid"];
  const k = [0, 1, 2].map((i) => ({
    i,
    g: s.$(`.k${i}`),
    oh: s.$(`.oh${i}`),
    gh: s.$(`.gh${i}`),
    nova: s.$(`.nova${i}`),
    w: s.$(`.w${i}`),
    co: s.$(`.k${i} .co`),
    co2: s.$(`.k${i} .co2`),
    o1: s.$(`.gl${i} .o1`),
    v1: s.$(`.gl${i} .v1`),
    x: DALEC,
    vezan: false,
  }));
  let vezi = 0,
    ustavi = [];
  const lega = (a) => a.g.setAttribute("transform", `translate(${a.x} 0)`);
  const pisi = () => {
    s.o("e", String(vezi));
    s.o("w", vezi ? `${vezi} H₂O` : "0");
    s.o("n", ime[vezi]);
    s.o(
      "op",
      vezi === 3
        ? "<b>Opazi:</b> tri estrske vezi, tri molekule vode. Nastal je tripalmitin. Kisik glicerola je ostal v vezi, vodo sta dala H iz glicerola in OH iz kisline."
        : vezi
          ? "<b>Opazi:</b> nastala je nova estrska vez (vijolično) in odcepila se je ena molekula vode. Pripni še ostale kisline."
          : "<b>Opazi:</b> kje ostane kisik glicerola in od kod pride voda.",
    );
  };
  const barva = (a, da) => {
    a.o1.style.cssText = a.v1.style.cssText = a.co.style.cssText = a.co2.style.cssText = "";
    if (da) {
      a.o1.style.fill = "var(--ester)";
      a.o1.style.stroke = a.co2.style.stroke = "none";
      a.co2.style.fill = "var(--ester)";
      a.v1.style.stroke = "var(--ester)";
      a.co.style.stroke = "var(--ester)";
    }
  };
  const vezi1 = (a) => {
    if (a.vezan) return;
    a.vezan = true;
    const mesto = vezi++;
    const x0 = a.x,
      y = VRSTE[a.i];
    a.g.querySelector(".obr").style.display = "none";
    a.g.setAttribute("aria-disabled", "true");
    a.g.style.cursor = "default";
    const cx = 170 + mesto * 50;
    ustavi.push(
      teci(
        900,
        (u) => {
          const p = Math.min(1, u * 2.2),
            v = omeji((u - 0.4) / 0.6, 0, 1);
          a.x = x0 * (1 - p);
          lega(a);
          a.oh.style.opacity = a.gh.style.opacity = 1 - p;
          a.nova.style.opacity = p;
          a.w.style.opacity = p;
          a.w.setAttribute("transform", `translate(${58 + (cx - 58) * v} ${y + 8 + (234 - y - 8) * v})`);
        },
        () => {
          barva(a, true);
        },
      ),
    );
    pisi();
  };
  for (const a of k) {
    let z0;
    vleci(a.g, s.svg, {
      zacni: () => (z0 = a.x),
      premik: (dx) => {
        if (a.vezan) return;
        a.x = omeji(z0 + dx, 0, DALEC + 8);
        if (a.x < 34) vezi1(a);
        else lega(a);
      },
      konec: (premaknjen) => {
        if (!premaknjen) vezi1(a);
      },
    });
    a.g.addEventListener("keydown", (e) => {
      if (e.key === "Enter" || e.key === " ") {
        e.preventDefault();
        vezi1(a);
      } else if (e.key === "ArrowLeft" || e.key === "ArrowRight") {
        e.preventDefault();
        if (a.vezan) return;
        a.x = omeji(a.x + (e.key === "ArrowLeft" ? -22 : 22), 0, DALEC + 8);
        if (a.x < 34) vezi1(a);
        else lega(a);
      }
    });
  }
  const znova = () => {
    ustavi.forEach((f) => f());
    ustavi = [];
    vezi = 0;
    for (const a of k) {
      a.vezan = false;
      a.x = DALEC;
      lega(a);
      barva(a, false);
      a.oh.style.opacity = a.gh.style.opacity = 1;
      a.nova.style.opacity = a.w.style.opacity = 0;
      a.g.querySelector(".obr").style.display = "";
      a.g.removeAttribute("aria-disabled");
      a.g.style.cursor = "";
    }
    pisi();
  };
  s.$('[data-b="znova"]').onclick = znova;
  znova();
};

/* 3. Umiljenje: vsaka estrska vez porabi eno enoto NaOH */
SKICE.umiljenje = (root) => {
  const s = ses(root.querySelector(".skica")),
    gumbi = s.$$("[data-m]"),
    dodaj = s.$('[data-b="dodaj"]');
  const L = [
    {
      ime: "maščoba (tripalmitin)",
      vezi: 3,
      cilj: [
        [40, 34],
        [40, 78],
        [40, 122],
      ],
      nastalo: ["še nič", "1 milo", "2 mili", "3 mila + glicerol"],
    },
    { ime: "vosek C₁₅H₃₁COOC₃₀H₆₁", vezi: 1, cilj: [[112, 78]], nastalo: ["še nič", "1 milo + dolgi alkohol"] },
    { ime: "holesterol", vezi: 0, cilj: [[120, 90]], nastalo: ["nič"] },
  ];
  const na = s.$$(".na"),
    dom = (i) => [158 + i * 50, 191];
  let m = 0,
    n = 0,
    teče = false,
    ustavi = () => {};
  const mol = (i) => s.$(`.m${i}`);
  const pisi = (t) => {
    const l = L[m];
    s.o("p", String(n));
    s.o("e", String(l.vezi - n));
    s.o("n", l.nastalo[n]);
    s.o("op", t);
  };
  const uvod = () =>
    [
      "Maščoba ima tri estrske vezi (vijolično). Dodajaj NaOH in opazuj, kaj se odcepi.",
      "Vosek ima eno samo estrsko vez med dvema dolgima verigama.",
      "Holesterol ima štiri obroče in skupino OH, estrske vezi pa nima.",
    ][m];
  const razcepi = (i, u) => {
    const M = mol(m),
      izb = (c) => M.querySelector(`.${c}[data-i="${i}"]`),
      del = izb("del");
    const d = m === 0 ? [96 * u, 0] : [0, -26 * u];
    del.setAttribute("transform", `translate(${d})`);
    if (m === 1) M.querySelector(".alk").setAttribute("transform", `translate(0 ${26 * u})`);
    const p = Math.min(1, u * 3);
    M.querySelectorAll(`.vez[data-i="${i}"]`).forEach((e) => (e.style.opacity = 1 - p));
    izb("ohg").style.opacity = p;
    del.querySelector(".hd").style.opacity = p;
    del.querySelectorAll(".eb").forEach((e) => {
      e.style.stroke = e.tagName === "path" && p === 1 ? "var(--vodaR)" : "";
      e.style.fill = e.tagName === "circle" && p === 1 ? "var(--vodaR)" : "";
    });
  };
  const postavi = () => {
    ustavi();
    teče = false;
    n = 0;
    L.forEach((_, i) => (mol(i).style.display = i === m ? "" : "none"));
    const stara = m;
    for (m = 0; m < 2; m++) for (let i = 0; i < L[m].vezi; i++) razcepi(i, 0);
    m = stara;
    na.forEach((g, i) => {
      g.setAttribute("transform", `translate(${dom(i)})`);
      g.style.opacity = 1;
      [...g.children].forEach((c) => (c.style.opacity = 1));
    });
    s.$(".ime").textContent = L[m].ime;
    izbira(gumbi, m);
    dodaj.disabled = false;
    pisi(uvod());
  };
  dodaj.onclick = () => {
    if (teče) return;
    const l = L[m],
      i = n,
      g = na[i],
      a = dom(i);
    teče = true;
    if (i < l.vezi) {
      const c = l.cilj[i];
      ustavi = teci(
        650,
        (u) => g.setAttribute("transform", `translate(${a[0] + (c[0] - a[0]) * u} ${a[1] + (c[1] - a[1]) * u})`),
        () => {
          // OH⁻ ostane v novih delcih, Na⁺ gre h glavi mila
          [...g.children].slice(2).forEach((e) => (e.style.opacity = 0));
          const h = m === 0 ? [131, c[1] + 2] : [c[0] + 31, c[1] - 24];
          ustavi = teci(
            700,
            (u) => {
              razcepi(i, u);
              const k = [c[0] + (h[0] - c[0]) * u, c[1] + (h[1] - c[1]) * u];
              g.setAttribute("transform", `translate(${k})`);
            },
            () => {
              n++;
              teče = false;
              pisi(
                n < l.vezi
                  ? `Estrska vez se je razcepila: glava −COO⁻ in ion Na⁺ sta milo. ${l.vezi - n === 1 ? "Ostala je še ena vez" : "Ostali sta še dve vezi"}.`
                  : m === 0
                    ? "<b>Opazi:</b> tri estrske vezi so porabile tri enote NaOH. Nastala so tri mila in glicerol, četrta enota NaOH je ostala."
                    : "<b>Opazi:</b> ena estrska vez, ena enota NaOH. Glicerola ni: ostal je alkohol z dolgo verigo.",
              );
            },
          );
        },
      );
    } else {
      const c = l.vezi ? [170, 78] : l.cilj[0];
      ustavi = teci(
        1300,
        (u) => {
          const v = Math.sin(Math.PI * u);
          g.setAttribute("transform", `translate(${a[0] + (c[0] - a[0]) * v} ${a[1] + (c[1] - a[1]) * v})`);
        },
        () => {
          g.setAttribute("transform", `translate(${a})`);
          teče = false;
          pisi(
            l.vezi
              ? "Vse estrske vezi so že razcepljene, zato ta enota NaOH ostane neporabljena."
              : "<b>Opazi:</b> NaOH se vrne neporabljen. Holesterol nima estrske vezi, zato baza nima česa cepiti: lipid je neumiljiv.",
          );
        },
      );
    }
  };
  gumbi.forEach(
    (b, i) =>
      (b.onclick = () => {
        m = i;
        postavi();
      }),
  );
  s.$('[data-b="znova"]').onclick = postavi;
  postavi();
};

/* 4. Omega: štetje ogljikov od konca CH₃ */
SKICE.omega = (root) => {
  const D = [
    {
      p: [
        [78.87, 51.96],
        [74.51, 72.51],
        [90.11, 86.56],
        [85.75, 107.1],
        [101.35, 121.15],
        [96.99, 141.69],
        [112.59, 155.74],
        [132.56, 149.25],
        [148.17, 163.31],
        [168.14, 156.82],
        [172.51, 136.28],
        [192.48, 129.79],
        [196.85, 109.24],
        [216.82, 102.76],
        [221.18, 82.21],
        [241.16, 75.72],
        [245.52, 55.18],
        [265.49, 48.69],
      ],
      cis: [6, 9],
    },
    {
      p: [
        [106.71, 84.07],
        [107.81, 105.04],
        [90.2, 116.48],
        [91.3, 137.45],
        [110.01, 146.98],
        [111.11, 167.95],
        [129.82, 177.49],
        [147.43, 166.05],
        [166.14, 175.58],
        [183.75, 164.15],
        [182.65, 143.18],
        [200.26, 131.74],
        [199.17, 110.77],
        [216.78, 99.33],
        [215.68, 78.36],
        [233.29, 66.92],
        [232.19, 45.95],
        [249.8, 34.51],
      ],
      cis: [3, 6, 9],
    },
  ];
  const s = ses(root.querySelector(".skica")),
    gumbi = s.$$("[data-m]"),
    lupa = s.$(".lupa"),
    zast = s.$(".zast");
  let m = 0,
    u = 1;
  D.forEach((a, j) => {
    const cx = a.p.reduce((t, q) => t + q[0], 0) / 18,
      cy = a.p.reduce((t, q) => t + q[1], 0) / 18;
    const [t1, t2] = s.$$(`.k${j} .konec`);
    [
      [t1, a.p[0], a.p[1]],
      [t2, a.p[17], a.p[16]],
    ].forEach(([t, p, q]) => {
      const d = Math.hypot(p[0] - q[0], p[1] - q[1]),
        ux = (p[0] - q[0]) / d,
        uy = (p[1] - q[1]) / d;
      t.setAttribute("text-anchor", ux > 0.4 ? "start" : ux < -0.4 ? "end" : "middle");
      t.setAttribute("x", p[0] + ux * (t === t1 ? 22 : 24));
      t.setAttribute("y", p[1] + uy * 28 + 5);
    });
    a.sred = [cx, cy];
  });
  const naVerigi = (v) => {
    const p = D[m].p,
      i = Math.min(16, Math.floor(v - 1)),
      f = v - 1 - i;
    return [p[i][0] + (p[i + 1][0] - p[i][0]) * f, p[i][1] + (p[i + 1][1] - p[i][1]) * f];
  };
  const risi = () => {
    const a = D[m],
      k = Math.round(u),
      [x, y] = naVerigi(u),
      prva = a.cis[0],
      ime = ["linolna", "α-linolenska"][m];
    lupa.setAttribute("transform", `translate(${x} ${y})`);
    const i = Math.min(16, Math.max(1, k - 1)),
      t = [a.p[i + 1 > 17 ? 17 : i + 1][0] - a.p[i - 1][0], a.p[i + 1 > 17 ? 17 : i + 1][1] - a.p[i - 1][1]],
      l = Math.hypot(...t);
    let nx = -t[1] / l,
      ny = t[0] / l;
    if (nx * (x - a.sred[0]) + ny * (y - a.sred[1]) < 0) {
      nx = -nx;
      ny = -ny;
    }
    zast.setAttribute("transform", `translate(${omeji(x + nx * 34, 18, 322)} ${omeji(y + ny * 32, 16, 208)})`);
    zast.querySelector("text").textContent = k;
    s.$$(`.k${m} .c`).forEach((c, j) => (c.style.fill = j < k ? "var(--accent)" : ""));
    s.$$(`.k${m} .dv`).forEach((d) => {
      const da = +d.dataset.c <= k;
      d.querySelector("line").style.stroke = da ? "var(--danger)" : "";
    });
    const vezi = a.cis.filter((c) => c <= k).length;
    s.o("k", `${k}.`);
    s.o("d", String(vezi));
    s.o("z", vezi ? `<span style="white-space:nowrap;font-size:17px">omega-${prva}</span>` : "še ni znana");
    s.o(
      "op",
      vezi
        ? `<b>Opazi:</b> prva dvojna vez se začne pri ${prva}. ogljiku od konca CH₃, zato je ${ime} kislina omega-${prva}. ${k === 18 ? `Vseh dvojnih vezi je ${a.cis.length}.` : "Naslednje dvojne vezi oznake ne spremenijo."}`
        : "<b>Opazi:</b> štejemo od konca CH₃ in ne od skupine COOH. Dvojne vezi še ni, pojdi naprej.",
    );
    lupa.setAttribute("aria-valuenow", k);
    lupa.setAttribute("aria-valuetext", `${k}. ogljik, ${vezi ? `omega-${prva}` : "dvojne vezi še ni"}`);
  };
  const najblizji = (p) => {
    // iščemo le v okolici trenutne lege, da krog ne preskoči na drugi krak
    let best = [1e9, u];
    for (let v = Math.max(1, u - 2.5); v <= Math.min(18, u + 2.5); v += 0.05) {
      const q = naVerigi(v),
        d = Math.hypot(q[0] - p.x, q[1] - p.y);
      if (d < best[0]) best = [d, v];
    }
    return best[1];
  };
  vleci(lupa, s.svg, {
    premik: (_, __, p) => {
      u = najblizji(p);
      risi();
    },
    konec: () => {
      u = Math.round(u);
      risi();
    },
  });
  lupa.addEventListener("keydown", (e) => {
    const d = { ArrowRight: 1, ArrowUp: 1, ArrowLeft: -1, ArrowDown: -1 }[e.key];
    if (d) u = omeji(Math.round(u) + d, 1, 18);
    else if (e.key === "Home") u = 1;
    else if (e.key === "End") u = 18;
    else return;
    e.preventDefault();
    risi();
  });
  const izberi = (i) => {
    m = i;
    u = 1;
    izbira(gumbi, i);
    s.$$(".kis").forEach((g, j) => (g.style.display = j === i ? "" : "none"));
    risi();
  };
  gumbi.forEach((b, i) => (b.onclick = () => izberi(i)));
  izberi(0);
};

/* 5. Micele: 10 mest na gladini, do 4 prosti ioni, nato micele po 10 */
SKICE.micele = (root) => {
  const s = ses(root.querySelector(".skica")),
    dr = s.$("#mic-n"),
    GL = 10,
    PR = 4,
    MI = 10,
    SRED = [
      [70, 158],
      [170, 158],
      [270, 158],
    ];
  const prosti = [
    [44, 96, 8],
    [140, 100, -10],
    [212, 98, 12],
    [292, 102, 172],
  ];
  let sd = 11;
  const nak = () => (sd = (sd * 16807) % 2147483647) / 2147483647;
  const zmeda = Array.from({ length: 30 }, (_, j) => {
    const k = Math.floor(j / MI),
      i = j % MI,
      f = (i * 137.5 * Math.PI) / 180,
      r = 10 + 25 * Math.sqrt((i + 0.5) / MI);
    return [SRED[k][0] + r * Math.cos(f), SRED[k][1] + 6 + r * 0.72 * Math.sin(f), (i * 137.5 + 20 + nak() * 140) % 360];
  });
  const ioni = Array.from({ length: 44 }, () => ({ g: ion(s.$(".ioni"), { L: 25, r: 5.5, n: 6, w: 2 }), x: 170, y: -30, k: 90, o: 0 }));
  const cilj = (i, n) => {
    if (i >= n) return [i < GL ? 32 + i * 30.6 : 170, -34, -90, 0];
    if (i < GL) return [32 + i * 30.6, 71, -90, 1];
    if (i < GL + PR) return [...prosti[i - GL], 1];
    const j = i - GL - PR,
      m = Math.floor(j / MI),
      poln = n >= GL + PR + (m + 1) * MI;
    if (!poln) return [...zmeda[j], 1];
    const f = ((j % MI) * 360) / MI,
      c = SRED[m];
    return [c[0] + 41 * Math.cos((f * Math.PI) / 180), c[1] + 41 * Math.sin((f * Math.PI) / 180), f + 180, 1];
  };
  let ustavi = () => {};
  const izpis = (n) => {
    const gl = Math.min(GL, n),
      mic = Math.max(0, Math.floor((n - GL - PR) / MI)),
      pr = n - gl - mic * MI;
    s.o("n", String(n));
    s.o("g", String(gl));
    s.o("p", String(pr));
    s.o("m", mic ? `${mic * MI}` : "0");
    s.$$(".mi").forEach((t, i) => (t.style.opacity = i < mic ? 1 : 0));
    dr.setAttribute("aria-valuetext", `${n} ionov: ${gl} na gladini, ${pr} prostih, ${mic * MI} v micelah`);
    s.o(
      "op",
      mic
        ? `<b>Opazi:</b> ${["", "nastala je prva micela", "miceli sta dve", "micele so tri"][mic]}. Repi so skriti v notranjosti, glave gledajo v vodo.`
        : n > GL
          ? "Gladina je polna, zato novi ioni plavajo v vodi. Njihovi repi so še obdani z vodo. Dodaj še milo."
          : n === GL
            ? "Gladina je polna: glave so v vodi, repi molijo v zrak. Dodaj milo."
            : n
              ? "Mila je malo: ioni se najprej naberejo na gladini."
              : "V vodi še ni mila.",
    );
  };
  const risi = (hip) => {
    const n = +dr.value;
    izpis(n);
    ustavi();
    const z = ioni.map((a) => ({ x: a.x, y: a.y, k: a.k, o: a.o }));
    const korak = (u) =>
      ioni.forEach((a, i) => {
        const [x, y, k, o] = cilj(i, n),
          d = ((((k - z[i].k) % 360) + 540) % 360) - 180;
        a.x = z[i].x + (x - z[i].x) * u;
        a.y = z[i].y + (y - z[i].y) * u;
        a.k = z[i].k + d * u;
        a.o = z[i].o + (o - z[i].o) * u;
        a.g.setAttribute("transform", `translate(${a.x.toFixed(1)} ${a.y.toFixed(1)}) rotate(${a.k.toFixed(1)})`);
        a.g.style.opacity = a.o;
        minusRaven(a.g, a.k);
      });
    if (hip) korak(1);
    else ustavi = teci(650, korak);
  };
  dr.oninput = () => risi(false);
  risi(true);
};

/* 6. pH-listič */
SKICE.ph = (root) => {
  const s = ses(root.querySelector(".skica")),
    lis = s.$(".lis"),
    blaz = s.$(".blaz"),
    gumbi = s.$$("[data-m]");
  const C = [
    { x: 60, ime: "Voda", od: 7, do: 7, b: "#7fbf4d" },
    { x: 170, ime: "Milnica", od: 9, do: 10, b: "#2c8daa" },
    { x: 280, ime: "Ta detergent", od: 7, do: 7, b: "#7fbf4d" },
  ];
  let p = { x: 60, y: 146 },
    v = 0,
    u = 1,
    ustavi = () => {},
    ustaviB = () => {};
  const mesa = (a, b, t) =>
    "#" +
    [1, 3, 5]
      .map((i) =>
        Math.round(parseInt(a.slice(i, i + 2), 16) * (1 - t) + parseInt(b.slice(i, i + 2), 16) * t)
          .toString(16)
          .padStart(2, "0"),
      )
      .join("");
  const kaz = (c, da) => {
    s.$(".kaz").style.opacity = s.$(".obs").style.opacity = da ? 1 : 0;
    if (!c) return;
    s.$(".kaz").setAttribute("transform", `translate(${16 + ((c.od + c.do) / 2 - 0.5) * 22} 0)`);
    s.$(".obs").setAttribute("d", `M${16 + (c.od - 1) * 22} 221h${(c.do - c.od + 1) * 22}v26h${-(c.do - c.od + 1) * 22}Z`);
  };
  const lega = () => lis.setAttribute("transform", `translate(${p.x} ${p.y})`);
  const izmerjeno = (i) => {
    const c = C[i];
    kaz(c, true);
    s.o(`p${i}`, c.od === c.do ? `${c.od}` : `${c.od} do ${c.do}`);
    s.o(
      "op",
      [
        `<b>Opazi:</b> voda je nevtralna, pH je 7.`,
        `<b>Opazi:</b> milnica je bazična, pH je približno od 9 do 10. Milo je sol šibke kisline in močne baze.`,
        `<b>Opazi:</b> ta detergent je nevtralen, pH je 7 kot pri vodi. Detergent je lahko nevtralen, milnica pa je bazična.`,
      ][i],
    );
  };
  const potopi = (i) => {
    v = i;
    izbira(gumbi, i);
    ustaviB();
    kaz(null, false);
    blaz.style.fill = "#f3d36b";
    ustaviB = teci(
      900,
      (t) => (blaz.style.fill = mesa("#f3d36b", C[i].b, t)),
      () => izmerjeno(i),
    );
  };
  const preveri = () => {
    const i = C.findIndex((c) => Math.abs(c.x - p.x) < 25 && p.y > 122);
    if (i !== v) {
      if (i >= 0) potopi(i);
      else {
        v = -1;
        ustaviB();
        izbira(gumbi, -1);
        kaz(null, false);
        blaz.style.fill = "#f3d36b";
        s.o("op", "Nov listič je rumen. Potopi ga v eno od čaš.");
      }
    }
  };
  const pojdi = (i) => {
    ustavi();
    const z = { ...p };
    ustavi = teci(
      700,
      (t) => {
        const d = C[i].x - z.x;
        p = { x: z.x + d * t, y: d ? z.y + (146 - z.y) * t - 62 * Math.sin(Math.PI * t) : z.y + (146 - z.y) * t };
        lega();
      },
      () => {
        if (v !== i) potopi(i);
      },
    );
  };
  let z0;
  vleci(lis, s.svg, {
    zacni: () => {
      ustavi();
      z0 = { ...p };
    },
    premik: (dx, dy) => {
      let x = omeji(z0.x + dx, 20, 320),
        y = omeji(z0.y + dy, 80, 160);
      if (y > 84) {
        const c = C.find((c) => Math.abs(c.x - x) < 34);
        if (c) x = omeji(x, c.x - 22, c.x + 22);
        else y = 84;
      }
      p = { x, y };
      lega();
      preveri();
    },
  });
  lis.addEventListener("keydown", (e) => {
    const d = { ArrowLeft: -1, ArrowRight: 1 }[e.key];
    if (!d) return;
    e.preventDefault();
    const zdaj = v >= 0 ? v : C.reduce((b, c, i) => (Math.abs(c.x - p.x) < Math.abs(C[b].x - p.x) ? i : b), 0);
    pojdi(omeji(zdaj + d, 0, 2));
  });
  gumbi.forEach((b, i) => (b.onclick = () => pojdi(i)));
  lega();
  blaz.style.fill = C[0].b;
  izmerjeno(0);
};

/* 7. Trda voda: m(oborjeno) = 2 · c · V · M, največ 10,0 g */
SKICE["trda-voda"] = (root) => {
  const s = ses(root.querySelector(".skica")),
    dr = s.$("#trd-c"),
    gumbi = s.$$("[data-m]"),
    V = 5,
    M = 306.5,
    M0 = 10;
  let sd = 5,
    m = 0;
  const nak = () => (sd = (sd * 16807) % 2147483647) / 2147483647;
  const nov = (oce, html) => {
    const g = document.createElementNS(NS, "g");
    g.innerHTML = html;
    oce.append(g);
    return g;
  };
  const ca = Array.from({ length: 20 }, (_, i) => {
    const x = 58 + ((i * 0.618034 + 0.1) % 1) * 226,
      y = 116 + ((i * 0.754878 + 0.2) % 1) * 72;
    return nov(
      s.$(".ca"),
      `<circle class="kalcij" cx="${x}" cy="${y}" r="6.5"/><path d="M-6.2 -1.9a2.1 2.1 0 1 1 3.7 1.5L-6.3 3.6h4.5M1 .2h5.2M3.6 -2.4v5.2" transform="translate(${x} ${y}) scale(.68)" fill="none" stroke="var(--accent-text)" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/>`,
    );
  });
  const kos = Array.from({ length: 40 }, (_, i) => {
    const dno = i % 4 !== 3,
      x = dno ? 50 + ((i * 0.618034) % 1) * 238 : 56 + ((i * 0.38197) % 1) * 226,
      y = dno ? 199 - nak() * 7 : 118 + nak() * 70,
      r = 5 + nak() * 4;
    return nov(
      s.$(".kos"),
      `<path d="M${x - r} ${y}q${r * 0.3} ${-r * 0.9} ${r} ${-r * 0.7}q${r * 0.9} ${-r * 0.1} ${r} ${r * 0.6}q${-r * 0.4} ${r * 0.8} ${-r} ${r * 0.6}q${-r * 0.8} ${r * 0.1} ${-r} ${-r * 0.5}Z" fill="var(--obl)" stroke="var(--grudaR)" stroke-width=".9"/>`,
    );
  });
  const pena = Array.from({ length: 46 }, (_, i) => {
    const x = 42 + ((i * 0.618034 + 0.3) % 1) * 256,
      y = 103 - (i % 3) * 7 - nak() * 5,
      r = 6 + nak() * 6;
    return nov(
      s.$(".pena"),
      `<circle cx="${x}" cy="${y}" r="${r}" fill="var(--pena)" stroke="var(--penaR)"/><circle cx="${x - r * 0.35}" cy="${y - r * 0.35}" r="${r * 0.2}" fill="#fff"/>`,
    );
  });
  const kaz = (a, n) => a.forEach((g, i) => (g.style.opacity = omeji(n - i, 0, 1)));
  const risi = () => {
    const c = +dr.value,
      ni = c * V,
      treba = (2 * ni * M) / 1000,
      mo = m ? 0 : Math.min(M0, treba),
      mp = M0 - mo,
      prostih = m ? ni : ni - (mo / M / 2) * 1000;
    s.o("c", `${st(c, 1)} mmol/L`);
    s.o("n", st(ni, 1));
    // Detergenta se obori malo; koliko, je odvisno od njegove vrste, zato skica te mase ne računa.
    s.o("ko", m ? "detergenta se obori" : "mila se obori");
    s.o("kp", m ? "detergenta ostane" : "mila ostane");
    s.o("o", m && c ? "malo" : `${st(mo, 1)} g`);
    s.o("p", m && c ? "skoraj vse" : `${st(mp, 1)} g`);
    s.$(".ost").setAttribute("width", (262 * mp) / M0);
    s.$(".lo").textContent = mp > 0.05 ? "ostane za čiščenje" : "";
    s.$(".ln").textContent = mo > 0.05 ? "siva obloga" : "";
    kaz(ca, prostih > 0.05 ? prostih : 0);
    kaz(kos, mo * 4);
    kaz(pena, mp * 4.6);
    dr.setAttribute("aria-valuetext", `${st(c, 1)} milimola na liter, ostane ${m && c ? "skoraj ves detergent" : `${st(mp, 1)} grama`}`);
    s.o(
      "op",
      m
        ? c
          ? "<b>Opazi:</b> ioni (zeleno) ostanejo večinoma v vodi. Kalcijeva sol detergenta je precej bolj topna, zato se ga obori malo in skoraj ves ostane za čiščenje."
          : "Mehka voda: detergent in milo se tu ne razlikujeta."
        : c === 0
          ? "Mehka voda: vse milo ostane za čiščenje."
          : mp < 0.05
            ? "<b>Opazi:</b> vse milo je postalo obloga. To se zgodi pri približno 3,3 mmol/L, dodatni ioni (zeleno) ostanejo v vodi."
            : c === 2
              ? "To je voda iz primera 3: ostane 3,9 g mila, več kot polovica je postala obloga."
              : "<b>Opazi:</b> vsak ion veže dva iona mila, zato dvakrat večja trdota vzame dvakrat več mila.",
    );
  };
  dr.oninput = risi;
  gumbi.forEach(
    (b, i) =>
      (b.onclick = () => {
        m = i;
        izbira(gumbi, i);
        risi();
      }),
  );
  risi();
};
