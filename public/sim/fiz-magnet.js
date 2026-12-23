// Magnetno polje paličastega magneta in tuljave v prerezu skozi os. Oba računamo iz istega modela: krožni toki vzdolž osi
// (pri magnetu namesto njegovih elementarnih magnetkov), zato so silnice sklenjene in v notranjosti tečejo od S k N.
// Polje krožnega toka je točno (popolna eliptica integrala K in E, npr. Jackson, Classical Electrodynamics, 5.37).
import { s, svgBox, slider, toggle, readout, layout, texBlock, fmt, tfmt, clamp, label, draggable, handle } from "./kit.js";
import { zica } from "./fiz-elektro.js";

const CX = 170, CY = 132, POL = 60, ZANK = 31; // središče, pol dolžine (px), število računskih zank

// K(m) in E(m) z aritmetično-geometrijsko sredino.
export function eliptica(m) {
  let a = 1, b = Math.sqrt(1 - m), vsota = m / 2, p = 1;
  for (let i = 0; i < 8 && Math.abs(a - b) > 1e-9; i++) {
    const c = (a - b) / 2;
    [a, b] = [(a + b) / 2, Math.sqrt(a * b)];
    vsota += p * c * c;
    p *= 2;
  }
  const K = Math.PI / (2 * a);
  return [K, K * (1 - vsota)];
}
// Gostota magnetnega polja (brez skupnega faktorja) v točki z (vzdolž osi) in ro ≥ 0 (od osi) za tuljavo s polmerom R.
export function polje(z, ro, R) {
  let bz = 0, br = 0;
  for (let i = 0; i < ZANK; i++) {
    const dz = z - (-POL + (2 * POL * i) / (ZANK - 1)), v = (R + ro) ** 2 + dz * dz, n = Math.max((R - ro) ** 2 + dz * dz, 4);
    const [K, E] = eliptica(Math.min((4 * R * ro) / v, 0.99999)), k = 1 / Math.sqrt(v);
    bz += k * (K + ((R * R - ro * ro - dz * dz) / n) * E);
    if (ro > 1e-6) br += ((k * dz) / ro) * (-K + ((R * R + ro * ro + dz * dz) / n) * E);
  }
  return [bz, br];
}
// Polovica silnice od sredine magneta (z = 0, ro0) do vrnitve v ravnino z = 0 zunaj; drugo polovico dobimo z zrcaljenjem.
export function polSilnice(ro0, R) {
  const tocke = [[0, ro0]];
  let z = 0, ro = ro0;
  for (let i = 0; i < 900; i++) {
    const d = Math.abs(z) > 260 || ro > 260 ? 14 : 3;
    const smer = (a, b) => { const [u, v] = polje(a, Math.abs(b), R), L = Math.hypot(u, v) || 1; return [u / L, (v / L) * (b < 0 ? -1 : 1)]; };
    const [u, v] = smer(z, ro), [u2, v2] = smer(z + (u * d) / 2, ro + (v * d) / 2);
    z += u2 * d;
    ro += v2 * d;
    if (z <= 0) { tocke.push([0, ro]); break; }
    tocke.push([z, ro]);
    if (z > 900 || ro > 900) break;
  }
  return tocke;
}
// Zadnji del zavoja: od spodnjega roba tuljave pri x0 navzgor do zgornjega roba pri x0 + d, izbočen za rx v levo.
export const zadnjiLok = (x0, d, rx, R) => Array.from({ length: 17 }, (_, i) => {
  const u = i / 16;
  return [x0 + d * u - rx * Math.sin(Math.PI * u), CY + R * Math.cos(Math.PI * u)];
});
const shramba = new Map();
function silnice(n, R) {
  const k = `${n}/${R}`;
  if (!shramba.has(k)) shramba.set(k, Array.from({ length: n }, (_, j) => polSilnice(R * 0.86 * Math.sqrt((j + 0.6) / n), R)));
  return shramba.get(k);
}

export function magnet(el, { mode = "magnet" } = {}) {
  if (mode === "zica") return zica(el);
  const tuljava = mode === "tuljava";
  const R = tuljava ? 30 : 17;
  const svg = svgBox(340, 280);
  const out = readout();
  const T = (x, d = 2) => tfmt(x, d);
  let I = 3, N = 200, comp = { x: 270, y: 60 }, grid = false;

  const puscica = (x, y, ux, uy, barva = "muted") => s("path", { d: `M${x + ux * 6},${y + uy * 6} L${x - ux * 4 - uy * 4.5},${y - uy * 4 + ux * 4.5} L${x - ux * 4 + uy * 4.5},${y - uy * 4 - ux * 4.5} Z`, class: `fill-${barva}` }, svg);
  // Vse silnice z zrcaljenjem čez os in čez sredino; smer: +1 = N desno.
  const narisiSilnice = (n, smer) => {
    s("line", { x1: 0, y1: CY, x2: 340, y2: CY, class: "graph-line stroke-muted thin-line" }, svg);
    [40, 300].forEach((x) => puscica(x, CY, smer, 0));
    for (const t of silnice(n, R)) for (const gor of [-1, 1]) {
      const pot = (zr) => t.map(([z, ro], i) => `${i ? "L" : "M"}${(CX + zr * z).toFixed(1)},${(CY + gor * ro).toFixed(1)}`).join("");
      [1, -1].forEach((zr) => s("path", { d: pot(zr), class: "graph-line stroke-muted thin-line", fill: "none" }, svg));
      // puščica na zunanjem delu: sredi loka, če je na sliki, sicer kjer silnica že zapusti pol
      const vrh = t.at(-1), sklenjena = vrh[0] === 0 && CY - vrh[1] > 8;
      if (sklenjena) puscica(CX, CY + gor * vrh[1], -smer, 0);
      else {
        const i = t.findIndex(([z, ro]) => Math.hypot(z - POL, ro) > 62 && z > POL * 0.6), [z, ro] = t[i] || t.at(-1), [z2, ro2] = t[i + 1] || t.at(-1), L = Math.hypot(z2 - z, ro2 - ro) || 1;
        const ux = (z2 - z) / L, uy = (gor * (ro2 - ro)) / L;
        puscica(CX + z, CY + gor * ro, smer * ux, smer * uy);
        puscica(CX - z, CY + gor * ro, smer * ux, -smer * uy);
      }
    }
    if (tuljava) puscica(CX, CY, smer, 0);
  };
  const B = (x, y) => {
    const [bz, br] = polje(x - CX, Math.abs(y - CY), R);
    return [bz, br * Math.sign(y - CY)];
  };
  // Žica je vijačnica: zadnji loki (pred risanjem silnic) gredo od spodaj navzgor k naslednjemu zavoju, sprednji navzdol.
  // Pri I > 0 teče tok spredaj navzdol, zato je po pravilu desne roke polje v tuljavi usmerjeno v desno.
  const zavoji = (spredaj, n) => {
    const d = (2 * POL - 8) / n, rx = Math.min(7, d * 0.8);
    for (let i = 0; i < n; i++) {
      const x = CX - POL + 4 + (i + 1) * d;
      const zadaj = () => zadnjiLok(x - d, d, rx, R).map((q, j) => `${j ? "L" : "M"}${q[0].toFixed(1)},${q[1].toFixed(1)}`).join("");
      s("path", { d: spredaj ? `M${x},${CY - R} A${rx},${R} 0 0 1 ${x},${CY + R}` : zadaj(), class: "graph-line stroke-a", "stroke-width": spredaj ? 3 : 2, opacity: spredaj ? 1 : 0.45, fill: "none" }, svg);
      if (spredaj && I && (n < 10 ? i % 2 === 0 : i % 4 === 1)) puscica(x + rx, CY + 12, 0, Math.sign(I), "a");
    }
  };

  const draw = () => {
    svg.replaceChildren();
    const smer = tuljava ? Math.sign(I) : 1, moc = Math.abs(I * N);
    const n = Math.round(N / 25); // ena narisana zanka = 25 ovojev
    if (tuljava) zavoji(false, n);
    // več silnic pomeni močnejše polje
    if (smer) narisiSilnice(tuljava ? 1 + Math.round(5 * Math.sqrt(moc / 2500)) : 5, smer);
    if (tuljava) {
      zavoji(true, n);
      const xl = CX - POL + 4, xd = CX + POL - 4, y = CY + 104;
      s("path", { d: `M${xl},${CY + R} V${y} H${CX - 34} M${xd},${CY + R} V${y} H${CX + 34}`, class: "wire", fill: "none" }, svg);
      if (I) puscica(xl, y - 22, 0, -smer, "a"), puscica(xd, y - 22, 0, smer, "a");
      label(svg, CX, y, I ? `${fmt(Math.abs(I), 1)} A` : "ni toka", "lbl");
      label(svg, CX, y + 24, `${N} ovojev (ena narisana zanka = 25 ovojev)`, "lbl small");
      if (smer) {
        label(svg, CX + smer * (POL + 14), CY - 38, "N", "lbl big");
        label(svg, CX - smer * (POL + 14), CY - 38, "S", "lbl big");
      }
      // pisarniške sponke, ki jih tuljava pritegne
      const sponk = Math.min(8, Math.floor(moc / 300));
      for (let i = 0; i < sponk; i++) {
        const x = CX + POL + 6 + (i % 4) * 9, y0 = CY + 8 + Math.floor(i / 4) * 17;
        s("path", { d: `M${x},${y0 + 12} V${y0 + 2} a2.5,2.5 0 0 1 5,0 V${y0 + 13} a1.8,1.8 0 0 1 -3.4,0 V${y0 + 4}`, class: "magnet-sponka" }, svg);
      }
      if (sponk) label(svg, CX + POL + 6, CY + (sponk > 4 ? 50 : 33), "sponke", "lbl small", "start");
    } else {
      s("rect", { x: CX - POL, y: CY - R, width: POL, height: 2 * R, class: "fill-accent" }, svg);
      s("rect", { x: CX, y: CY - R, width: POL, height: 2 * R, class: "fill-danger" }, svg);
      label(svg, CX - POL / 2, CY + 1, "S", "lbl inv big");
      label(svg, CX + POL / 2, CY + 1, "N", "lbl inv big");
    }
    const igla = (x, y, r) => {
      const [bx, by] = smer ? B(x, y).map((v) => v * smer) : [0, -1]; // brez toka kaže proti severu
      const L = Math.hypot(bx, by) || 1, ux = bx / L, uy = by / L;
      s("circle", { cx: x, cy: y, r, class: "meter" }, svg);
      [["danger", 1], ["accent", -1]].forEach(([barva, p]) => s("path", { d: `M${x + p * ux * r * 0.85},${y + p * uy * r * 0.85} L${x - uy * r * 0.24},${y + ux * r * 0.24} L${x + uy * r * 0.24},${y - ux * r * 0.24} Z`, class: `fill-${barva}` }, svg));
    };
    if (grid) for (let gx = 24; gx < 340; gx += 49) for (let gy = 22; gy < 236; gy += 44) if (Math.abs(gy - CY) > R + 12 || Math.abs(gx - CX) > POL + 22) igla(gx, gy, 9);
    igla(comp.x, comp.y, 17);
    const hc = handle(svg, "text", 1);
    hc.move(comp.x, comp.y);
    draggable(svg, hc, (x, y) => ((comp = { x: clamp(x, 18, 322), y: clamp(y, 18, 262) }), draw()), { label: "Kompas: premikaj ga s puščicami" });
    out.innerHTML = tuljava
      ? texBlock(`B = \\mu_0\\frac{N I}{l} = 4\\pi\\cdot 10^{-7}\\cdot\\frac{${N}\\cdot ${T(Math.abs(I), 1)}}{0{,}1\\ \\text{m}} = ${T(((4e-7 * Math.PI * moc) / 0.1) * 1000, 2)}\\ \\text{mT}`) +
        `<p>Tuljava s tokom je <b>elektromagnet</b>: zunaj ima polje kot paličasti magnet, v notranjosti je polje skoraj homogeno in teče od S k N. Pravilo desne roke: prsti kažejo smer toka po ovojih (oranžne puščice), palec kaže proti N. Ko obrneš tok, se pola zamenjata. ${I ? "" : "Zdaj ni toka: tuljava ni magnet, kompas kaže proti severu."}</p><p class="muted">Več ovojev in večji tok pomenita močnejši magnet (več silnic, pritegne več sponk). Železno jedro polje še močno poveča. Formula velja za dolgo tuljavo.</p>`
      : `<p>Magnetne silnice zunaj magneta tečejo od severnega pola (N) k južnemu (S), v magnetu pa nazaj od S k N: so <b>sklenjene</b>. Severni (rdeči) konec kompasove igle kaže v smeri polja.</p><p class="muted">Kjer so silnice gostejše, je polje močnejše: ob polih. Povleci kompas okoli magneta. Tudi Zemlja je velik magnet: kompas kaže proti geografskemu severu, kjer je južni magnetni pol.</p>`;
  };
  const ctl = [toggle("pokaži mrežo kompasov", grid, (v) => ((grid = v), draw()))];
  if (tuljava) ctl.unshift(slider({ label: "tok I", min: -5, max: 5, step: 0.5, value: I, unit: "A", onInput: (v) => ((I = v), draw()) }), slider({ label: "število ovojev", min: 50, max: 500, step: 50, value: N, onInput: (v) => ((N = v), draw()) }));
  layout(el, { stage: [svg], controls: ctl, out, tryText: tuljava ? "Obrni smer toka. Kaj se zgodi s kompasom?" : "Kam kaže kompas tik ob sredini magneta?" });
  draw();
}
