// Interaktivna skica lekcije o sistemih diferencialnih enačb: x' = −x + 2y, y' = 2x − y (podjetji iz uvoda).
// Rešitev je natančna: (x, y) = a·e^t·(1, 1) + b·e^(−3t)·(1, −1), kjer je a = (x₀ + y₀)/2 in b = (x₀ − y₀)/2.
const { exp, abs, hypot, round, min, max } = Math;
const OBSEG = 6; // ravnina od −6 do 6
const MEJA = 3; // začetek od −3 do 3
const KORAK = 0.5;

const st = (v, d) => (abs(v) < 0.5 * 10 ** -d ? 0 : v).toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const kr = (v) => String(v).replace(".", ",").replace("-", "−");
const r1 = (v) => +v.toFixed(1);

export const SKICE = {};

SKICE.podjetji = (root) => {
  const el = root.querySelector(".skica");
  const svg = el.querySelector(".oder svg");
  const drs = el.querySelector("input");
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).textContent = v);
  svg.innerHTML = `<g data-g="ozadje"></g><g data-g="zac" class="zac" tabindex="0" role="slider" aria-label="Začetna točka" aria-valuemin="${-MEJA}" aria-valuemax="${MEJA}"><circle class="prijem" r="24"/><circle class="obroc" r="10"/></g>`;
  const ozadje = svg.querySelector('[data-g="ozadje"]');
  const rocaj = svg.querySelector('[data-g="zac"]');
  let z = { x: 3, y: 1 };
  let W = 0;
  const X = (x) => W / 2 + (x * W) / (2 * OBSEG);
  const Y = (y) => W / 2 - (y * W) / (2 * OBSEG);

  /** Puščica med točkama ravnine; »pred« pove, koliko pik pred ciljem se konča (da je pika stanja ne prekrije). */
  const puscica = (x1, y1, x2, y2, razred, pred = 0) => {
    const ax = X(x1);
    const ay = Y(y1);
    const cel = hypot(X(x2) - ax, Y(y2) - ay);
    const d = cel - pred;
    if (d < 3) return "";
    const dx = ((X(x2) - ax) * d) / cel;
    const dy = ((Y(y2) - ay) * d) / cel;
    const g = min(11, d); // dolžina konice
    const ux = dx / d;
    const uy = dy / d;
    const bx = ax + dx - ux * g;
    const by = ay + dy - uy * g;
    return `<path class="${razred}" d="M${r1(ax)} ${r1(ay)}L${r1(bx)} ${r1(by)}"/><path class="${razred}-k" d="M${r1(ax + dx)} ${r1(ay + dy)}L${r1(bx - uy * g * 0.5)} ${r1(by + ux * g * 0.5)}L${r1(bx + uy * g * 0.5)} ${r1(by - ux * g * 0.5)}Z"/>`;
  };

  const slika = () => {
    if (!W) return;
    const t = +drs.value;
    const a = (z.x + z.y) / 2;
    const b = (z.x - z.y) / 2;
    const stanje = (s) => ({ x: a * exp(s) + b * exp(-3 * s), y: a * exp(s) - b * exp(-3 * s) });
    const zdaj = stanje(t);
    const at = a * exp(t);
    const bt = b * exp(-3 * t);
    let s = "";
    for (let i = -OBSEG; i <= OBSEG; i++) s += `<path class="mr" d="M${r1(X(i))} 0V${W}M0 ${r1(Y(i))}H${W}"/>`;
    s += `<path class="os" d="M0 ${r1(Y(0))}H${W}M${r1(X(0))} 0V${W}"/>`;
    s += `<path class="smer" d="M${X(-6)} ${Y(-6)}L${X(6)} ${Y(6)}M${X(-6)} ${Y(6)}L${X(6)} ${Y(-6)}"/>`;
    for (const i of [-4, -2, 2, 4]) s += `<text class="sr mu ob" x="${r1(X(i))}" y="${r1(Y(0) + 16)}">${kr(i)}</text><text class="de mu ob" x="${r1(X(0) - 6)}" y="${r1(Y(i) + 4.5)}">${kr(i)}</text>`;
    s += `<text class="ob" x="${W - 14}" y="${r1(Y(0) - 7)}">x</text><text class="ob" x="${r1(X(0) + 8)}" y="14">y</text>`;
    s += `<text class="de ob" x="${r1(X(4.4))}" y="${r1(Y(5.2))}">smer (1;\u00a01)</text><text class="de ob" x="${r1(X(4.2))}" y="${r1(Y(-5.4))}">smer (1;\u00a0−1)</text>`;
    s += puscica(0, 0, at, at, "pa") + puscica(at, at, at + bt, at - bt, "pb", 7);
    let pot = "";
    for (let i = 0; i <= 100; i++) {
      const p = stanje((t * i) / 100);
      pot += `${i ? "L" : "M"}${r1(X(p.x))} ${r1(Y(p.y))}`;
    }
    s += `<path class="pot" d="${pot}"/><circle class="zdaj" cx="${r1(X(zdaj.x))}" cy="${r1(Y(zdaj.y))}" r="6"/>`;
    ozadje.innerHTML = s;
    rocaj.setAttribute("transform", `translate(${r1(X(z.x))} ${r1(Y(z.y))})`);
    rocaj.setAttribute("aria-valuenow", String(z.x));
    rocaj.setAttribute("aria-valuetext", `x = ${kr(z.x)}, y = ${kr(z.y)}`);
    drs.setAttribute("aria-valuetext", `${st(t, 2)} leta`);
    m("t", `${st(t, 2)} leta`);
    m("a", st(at, 2));
    m("b", st(bt, 2));
    m("x", st(zdaj.x, 2));
    m("y", st(zdaj.y, 2));
    const zunaj = max(abs(zdaj.x), abs(zdaj.y)) > OBSEG ? " Točka je že zunaj slike." : "";
    const zacetek = `Začetek (${kr(z.x)}; ${kr(z.y)}) = ${kr(a)} · (1;\u00a01) ${b < 0 ? "−" : "+"} ${kr(abs(b))} · (1;\u00a0−1).`;
    el.querySelector(".stanje").textContent =
      t === 0
        ? `${zacetek} Kam bo šla točka?`
        : !a && !b
          ? "Začetek v ravnovesju: nič se ne spreminja."
          : !a
            ? "Začetek je na smeri (1;\u00a0−1): ni dela, ki bi rasel, zato se odstopanji umirita."
            : !b
              ? `Začetek je na smeri (1;\u00a01): točka na njej ostane in se oddaljuje.${zunaj}`
              : `Ostane del v smeri (1;\u00a01): odstopanji sčasoma ${a > 0 ? "rasteta nad načrt" : "padata pod načrt"}.${zunaj}`;
  };

  const nastavi = (x, y) => {
    const v = (u) => max(-MEJA, min(MEJA, round(u / KORAK) * KORAK)) + 0;
    z = { x: v(x), y: v(y) };
    slika();
  };
  const vRavnini = (e) => {
    const r = svg.getBoundingClientRect();
    return { x: ((e.clientX - r.left) / r.width - 0.5) * 2 * OBSEG, y: (0.5 - (e.clientY - r.top) / r.height) * 2 * OBSEG };
  };
  let vleka = null;
  rocaj.addEventListener("pointerdown", (e) => {
    const p = vRavnini(e);
    vleka = { id: e.pointerId, dx: z.x - p.x, dy: z.y - p.y };
    rocaj.setPointerCapture(e.pointerId);
    e.preventDefault();
    rocaj.focus({ preventScroll: true });
  });
  rocaj.addEventListener("pointermove", (e) => {
    if (vleka?.id !== e.pointerId) return;
    const p = vRavnini(e);
    nastavi(p.x + vleka.dx, p.y + vleka.dy);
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
    nastavi(z.x + s[0] * KORAK, z.y + s[1] * KORAK);
  });
  drs.addEventListener("input", slika);

  new ResizeObserver(() => {
    const w = svg.clientWidth;
    if (!w || w === W) return;
    W = w;
    svg.setAttribute("viewBox", `0 0 ${W} ${W}`);
    svg.setAttribute("height", W);
    slika();
  }).observe(el.querySelector(".oder"));
};
