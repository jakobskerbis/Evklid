// Interaktivna skica lekcije o residuumih: sklenjena pot (gumica) okoli polov 1 in 2 kompleksne hitrosti iz 1. primera,
// w(z) = (5z − 7)/(i(z − 1)(z − 2)) = (1/i)(2/(z − 1) + 3/(z − 2)). Realni del integrala do točke na poti je zato
// 2·Δarg(z − 1) + 3·Δarg(z − 2), po celi poti pa 2π krat vsota števcev 2 in 3 objetih polov.
const { atan2, cos, hypot, max, min, PI, round, sin } = Math;
const POLA = [{ z: 1, c: 2 }, { z: 2, c: 3 }];
const VIDNO = { x0: -3.3, x1: 3.6, y: 3.3 };
const ROB = [3.3, 3, 3, 3]; // do kod seže ročaj: desno, gor, levo, dol
const RMIN = 0.9; // da se ročaji ne prekrijejo
const N = 480; // točk na poti
const SMERI = [[1, 0], [0, 1], [-1, 0], [0, -1]];

const st = (v, d) => v.toLocaleString("sl-SI", { minimumFractionDigits: d, maximumFractionDigits: d }).replace("-", "−");
const r1 = (v) => +v.toFixed(1);
const na01 = (v) => round(v * 10) / 10 + 0;
const T = (x, y, s, k = "") => `<text x="${r1(x)}" y="${r1(y)}" class="${k}">${s}</text>`;
const v2pi = (d) => d - 2 * PI * round(d / (2 * PI));

// Polmer v smeri kota: med sosednjima ročajema gladko in monotono, zato se gumica nikoli ne prekriža.
const polmer = (r, kot) => {
  const q = (((kot / (PI / 2)) % 4) + 4) % 4;
  const i = Math.floor(q) % 4;
  const t = q - Math.floor(q);
  return r[i] + (r[(i + 1) % 4] - r[i]) * t * t * (3 - 2 * t);
};
/** Oddaljenost gumice od pola v smeri iz sredine: pozitivna, ko je pol znotraj. */
export const odmik = ({ x, y, r }, p) => polmer(r, atan2(-y, p - x)) - hypot(p - x, y);
/** 1 = znotraj, 0 = zunaj, null = na gumici. Na mreži desetink je najmanjši neničelni odmik 3 · 10⁻⁷. */
export const lega = (g, p) => {
  const d = odmik(g, p);
  return Math.abs(d) < 1e-9 ? null : +(d > 0);
};
/** Točke na gumici od desnega ročaja naokrog; v je realni del integrala do točke (v enotah π). */
export const potGumice = (g) => {
  // Ob polu, ki je gumici zelo blizu, dodamo točko v njegovi smeri, da ga lomljenka ne pusti na napačni strani.
  const blizu = POLA.filter((p) => Math.abs(odmik(g, p.z)) < 0.02).map((p) => (atan2(-g.y, p.z - g.x) + 2 * PI) % (2 * PI));
  const koti = [...Array.from({ length: N + 1 }, (_, i) => (2 * PI * i) / N), ...blizu].sort((a, b) => a - b);
  const tocke = [];
  let dolzina = 0;
  let kot = [0, 0];
  for (const f of koti) {
    const q = polmer(g.r, f);
    const t = { x: g.x + q * cos(f), y: g.y + q * sin(f) };
    const prej = tocke.at(-1);
    if (prej) {
      dolzina += hypot(t.x - prej.x, t.y - prej.y);
      kot = kot.map((k, j) => k + v2pi(atan2(t.y, t.x - POLA[j].z) - atan2(prej.y, prej.x - POLA[j].z)));
    }
    tocke.push({ ...t, s: dolzina, v: (2 * kot[0] + 3 * kot[1]) / PI });
  }
  return { tocke, dolzina };
};

export const SKICE = {};

SKICE.gumica = (root) => {
  const el = root.querySelector(".skica");
  const ravnina = el.querySelector(".ravnina");
  const potek = el.querySelector(".potek");
  const ozadje = el.querySelector(".ozadje");
  const sredina = el.querySelector('[data-r="s"]');
  const rocaji = SMERI.map((_, i) => el.querySelector(`[data-r="${i}"]`));
  const m = (k, v) => (el.querySelector(`[data-m="${k}"]`).innerHTML = v);
  let g = { x: 0, y: 0, r: [1.5, 1.5, 1.5, 1.5] };
  let e = { k: 1, X0: 0, Y0: 0 };

  const nastaviPolmer = (i, v) => {
    const najvec = ROB[i] - (SMERI[i][0] * g.x + SMERI[i][1] * g.y);
    g.r[i] = na01(max(RMIN, min(najvec, v)));
  };
  const nastaviSredino = (x, y) => {
    g.x = na01(max(g.r[2] - ROB[2], min(ROB[0] - g.r[0], x)));
    g.y = na01(max(g.r[3] - ROB[3], min(ROB[1] - g.r[1], y)));
  };

  const slika = () => {
    const lege = POLA.map((p) => lega(g, p.z));
    const naPolu = POLA.filter((_, i) => lege[i] === null);
    const objeti = POLA.filter((_, i) => lege[i]);
    const vsota = objeti.reduce((s, p) => s + p.c, 0);
    const izid = 2 * vsota; // v enotah π
    const pi = (n) => (n ? `${st(n, 0)}π` : "0");

    const { tocke, dolzina } = potGumice(g);
    const tik = POLA.filter((p, i) => lege[i] !== null && Math.abs(odmik(g, p.z)) < 0.02);
    const mimo = tik.length > 1 ? " Tik ob polih 1 in 2 gre, a ne skoznju." : tik.length ? ` Tik ob polu ${tik[0].z} gre, a ne skozenj.` : "";

    const objame = objeti.length === 2 ? "oba pola" : objeti.length ? `samo pol ${objeti[0].z}` : "";
    const opis = naPolu.length
      ? `Gumica gre skozi pol ${naPolu.map((p) => p.z).join(" in ")}: tam funkcija ni definirana in integrala po taki poti ni.`
      : objame
        ? `Gumica objame ${objame}: integral je ${pi(izid)}, kakršnakoli že je njena oblika.${mimo}`
        : `Gumica ne objame nobenega pola: integral je 0, kakršnakoli že je njena oblika.${mimo}`;
    m("pola", naPolu.length ? "–" : objeti.map((p) => p.z).join(" in ") || "nobeden");
    m("res", naPolu.length ? "–" : vsota ? `${vsota}/<i>i</i>` : "0");
    m("int", naPolu.length ? "ga ni" : vsota ? `${pi(izid)} ≈ ${st(izid * PI, 1)}` : "0");
    m("dol", st(dolzina, 1));
    const stanje = el.querySelector(".stanje");
    if (stanje.textContent !== opis) stanje.textContent = opis;
    const opisRocaja = (r, vrednost, besedilo) => (r.setAttribute("aria-valuenow", vrednost), r.setAttribute("aria-valuetext", `${besedilo}. ${opis}`));
    opisRocaja(sredina, g.x, `Sredina ${st(g.x, 1)}; ${st(g.y, 1)}`);
    rocaji.forEach((r, i) => opisRocaja(r, g.r[i], `${st(g.r[i], 1)} od sredine`));
    el.querySelectorAll("button[data-g]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.g === [g.x, g.y, ...g.r].join(";"))));

    const W = ravnina.clientWidth;
    if (!W) return;
    const k = W / (VIDNO.x1 - VIDNO.x0);
    const H = round(2 * VIDNO.y * k);
    const X = (v) => (v - VIDNO.x0) * k;
    const Y = (v) => (VIDNO.y - v) * k;
    e = { k };
    let s = "";
    for (const v of [-3, -2, -1, 1, 2, 3]) s += `<path class="mreza" d="M${r1(X(v))} 0V${H}M0 ${r1(Y(v))}H${W}"/>`;
    s += `<path class="os" d="M0 ${r1(Y(0))}H${W}M${r1(X(0))} 0V${H}"/>`;
    s += `<path class="gumica" d="M${tocke.slice(0, -1).map((t) => `${r1(X(t.x))} ${r1(Y(t.y))}`).join("L")}Z"/>`;
    for (const v of [-2, -1]) s += T(X(v), Y(0) + 25, st(v, 0), "sr mu ob");
    for (const v of [-2, -1, 1, 2]) s += T(X(0) + 16, Y(v) + 4.5, `${v === 1 ? "" : v === -1 ? "−" : st(v, 0)}i`, "mu ob");
    // Puščica kaže pozitivno smer obhoda.
    const [a, b] = [tocke[N / 8], tocke[N / 8 + 3]];
    s += `<path class="smer" transform="translate(${r1(X(a.x))} ${r1(Y(a.y))}) rotate(${r1((atan2(a.y - b.y, b.x - a.x) * 180) / PI)})" d="M-6 -6L5 0L-6 6"/>`;
    POLA.forEach((p, i) => {
      s += T(X(p.z), Y(0) + 25, p.z, "sr k ob") + T(X(p.z), Y(0) - 16, `${p.c}/<tspan class="i">i</tspan>`, "sr k ob rdec");
      s += `<circle class="zebelj${lege[i] ? " objet" : ""}" cx="${r1(X(p.z))}" cy="${r1(Y(0))}" r="6"/>`;
    });
    ravnina.setAttribute("viewBox", `0 0 ${W} ${H}`);
    ravnina.setAttribute("height", H);
    ozadje.innerHTML = s;
    sredina.setAttribute("transform", `translate(${r1(X(g.x))} ${r1(Y(g.y))})`);
    rocaji.forEach((r, i) => r.setAttribute("transform", `translate(${r1(X(g.x + SMERI[i][0] * g.r[i]))} ${r1(Y(g.y + SMERI[i][1] * g.r[i]))})`));

    const Wg = potek.clientWidth;
    const Hg = Wg > 420 ? 360 : 250;
    const [l, d, z, n] = [40, Wg - 48, 14, Hg - 42];
    const Xs = (v) => l + v * (d - l);
    const Yv = (v) => z + ((11.5 - v) / 16) * (n - z);
    let o = "";
    for (const v of [-4, 0, 4, 6, 10]) o += `<path class="mreza" d="M${l} ${r1(Yv(v))}H${d}"/>` + T(l - 6, Yv(v) + 4.5, pi(v), "de mu");
    o += `<path class="os" d="M${l} ${z}V${n}M${l} ${r1(Yv(0))}H${d}"/>`;
    for (const [v, t] of [[0, "0"], [0.5, "pol poti"], [1, "cela pot"]]) o += T(Xs(v), n + 17, t, "sr mu");
    if (naPolu.length) o += T((l + d) / 2, Yv(5) + 4.5, "Skozi pol ne gre.", "sr k ob");
    else {
      o += `<path class="konec" d="M${l} ${r1(Yv(izid))}H${d}"/><path class="vsota" d="M${tocke.map((t) => `${r1(Xs(t.s / dolzina))} ${r1(Yv(t.v))}`).join("L")}"/>`;
      o += `<circle class="pika" cx="${d}" cy="${r1(Yv(izid))}" r="6"/>` + T(d + 11, Yv(izid) + 5, pi(izid), "k");
    }
    o += T(d, Hg - 6, "prehojeni del poti", "de mu");
    potek.setAttribute("viewBox", `0 0 ${Wg} ${Hg}`);
    potek.setAttribute("height", Hg);
    potek.setAttribute("aria-label", naPolu.length ? "Pot gre skozi pol, integrala ni." : `Realni del integrala se od 0 nabere do ${pi(izid)}.`);
    potek.innerHTML = o;
  };

  el.querySelectorAll("button[data-g]").forEach((b) =>
    b.addEventListener("click", () => {
      const [x, y, ...r] = b.dataset.g.split(";").map(Number);
      g = { x, y, r };
      slika();
    }),
  );

  const kje = (ev) => {
    const o = ravnina.getBoundingClientRect();
    return { x: (ev.clientX - o.left) / e.k + VIDNO.x0, y: VIDNO.y - (ev.clientY - o.top) / e.k };
  };
  const PUSCICE = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, 1], ArrowDown: [0, -1] };
  // beri() vrne lego ročaja, premakni(x, y) ga postavi; oboje v ravnini z.
  const oziviRocaj = (roc, beri, premakni) => {
    let zamik = null; // odmik prsta od ročaja, da ta ob prijemu ne skoči
    // Safari na iPhonu za <g> ne upošteva touch-action, zato pomik strani ob prijemu ročaja ustavi šele touchstart.
    roc.addEventListener("touchstart", (ev) => ev.preventDefault(), { passive: false });
    roc.addEventListener("pointerdown", (ev) => {
      const p = kje(ev);
      const [x, y] = beri();
      zamik = [x - p.x, y - p.y];
      roc.setPointerCapture(ev.pointerId);
    });
    roc.addEventListener("pointermove", (ev) => {
      if (!zamik) return;
      const p = kje(ev);
      premakni(p.x + zamik[0], p.y + zamik[1]);
      slika();
    });
    for (const k of ["pointerup", "pointercancel"]) roc.addEventListener(k, () => (zamik = null));
    roc.addEventListener("keydown", (ev) => {
      const s = PUSCICE[ev.key];
      if (!s) return;
      ev.preventDefault();
      const [x, y] = beri();
      premakni(x + s[0] / 10, y + s[1] / 10);
      slika();
    });
  };
  oziviRocaj(sredina, () => [g.x, g.y], nastaviSredino);
  rocaji.forEach((roc, i) => {
    const [sx, sy] = SMERI[i];
    oziviRocaj(roc, () => [g.x + sx * g.r[i], g.y + sy * g.r[i]], (x, y) => nastaviPolmer(i, (x - g.x) * sx + (y - g.y) * sy));
  });

  let sir = 0;
  new ResizeObserver(() => {
    const w = ravnina.clientWidth;
    if (w && w !== sir) {
      sir = w;
      slika();
    }
  }).observe(el.querySelector(".oder"));
  slika();
};
