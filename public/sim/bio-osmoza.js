// Osmoza v živalski in rastlinski celici. Prostornina celice sledi ravnovesju z okolico: V / V₀ = b + (1 − b) · c₀ / c
// (b je delež, ki ni voda), voda pa teče skozi membrano, dokler se celica ne ustali. Krvnička z manj kot 0,45 % NaCl
// zunaj poči (hemoliza), rastlinsko celico pred tem varuje celična stena (turgor).
import { s, svgBox, slider, segmented, button, buttons, readout, layout, label, arrow, animate, playButton, clamp, fmt } from "./kit.js";

export const IZO = 0.9; // % NaCl, izotonično za človeške celice
const POCI = 1.6; // krvnička poči, ko je prostornina 1,6-krat večja (NaCl pod 0,45 %)
const STENA = 1.05; // stena se le malo raztegne

// Ravnovesna prostornina (1 = v izotonični raztopini). Pri c = 0 je neomejena, zato zgornja meja.
export function prostornina(c, vrsta) {
  const b = vrsta === "zival" ? 0.4 : 0.2;
  const V = c > 0 ? b + ((1 - b) * IZO) / c : Infinity;
  return Math.min(V, vrsta === "zival" ? 2.2 : STENA);
}
export const poci = (c) => prostornina(c, "zival") >= POCI;

const SX = 170, SY = 104; // središče celice
const STEZ = 16; // poti vode skozi membrano
// Stalna, navidezno naključna lega (ista slika ob vsakem odprtju).
const mesto = (i) => [(i * 0.7548776662) % 1, (i * 0.5698402909) % 1];

export function osmoza(el, { cell = "zival" } = {}) {
  const out = readout();
  const svg = svgBox(340, 256);
  let c = IZO, vrsta = cell === "rastlina" ? "rastlina" : "zival", V = 1, razpad = 0;
  const voda = Array.from({ length: STEZ }, (_, i) => ({ t: mesto(i + 1)[0], noter: i % 2 === 0 }));

  const okolica = s("g", {}, svg), celica = s("g", {}, svg), tok = s("g", {}, svg), napisi = s("g", {}, svg);
  const kapljice = voda.map(() => s("circle", { r: 3, class: "fill-accent" }, tok));

  // Rob celice pri kotu a: [x, y, normala x, normala y].
  const mera = () => (vrsta === "zival" ? 54 * V ** 0.6 : V ** 0.5); // krvnička: polmer; rastlina: skrčenost protoplasta
  const rob = (i) => {
    const a = ((i + 0.5) / STEZ) * 2 * Math.PI, nx = Math.cos(a), ny = Math.sin(a), m = mera();
    if (vrsta === "zival") return [SX + m * nx, SY + m * ny, nx, ny];
    const w = 74 * m, hh = 56 * m, k = Math.min(w / Math.abs(nx), hh / Math.abs(ny)), stran = w / Math.abs(nx) < hh / Math.abs(ny);
    return [SX + k * nx, SY + k * ny, stran ? Math.sign(nx) : 0, stran ? 0 : Math.sign(ny)];
  };
  // Neto tok: −1 (vsa voda ven) … 1 (vsa voda noter); v ravnovesju 0, takrat gre v obe smeri enako.
  const neto = () => (vrsta === "zival" && razpad ? 0 : clamp((prostornina(c, vrsta) - V) * 4, -1, 1));

  const narisiOkolico = () => {
    okolica.replaceChildren();
    s("rect", { x: 8, y: 8, width: 324, height: 192, rx: 14, class: "osm-voda" }, okolica);
    const n = Math.round(c * 34); // enaka gostota kot 6 delcev v izotonični celici
    for (let i = 0; i < n; i++) {
      const [u, v] = mesto(i + 7);
      s("circle", { cx: 14 + u * 312, cy: 14 + v * 180, r: 2.2, class: "fill-a" }, okolica);
    }
  };

  const krvnicka = () => {
    const r = mera(), nagub = clamp((1 - V) * 0.32, 0, 0.14);
    if (razpad) {
      // počena membrana: vsebina se razlije v okolico
      s("circle", { cx: SX, cy: SY, r: Math.min(92, r + razpad * 34), class: "fill-danger", opacity: 0.42 * (1 - 0.72 * razpad) }, celica);
      for (let i = 0; i < 6; i++) {
        const a = (i / 6) * 2 * Math.PI, sir = (Math.PI / 3) * (1 - 0.35 * razpad), R = r + razpad * 5, p = (x) => `${SX + R * Math.cos(x)},${SY + R * Math.sin(x)}`;
        s("path", { d: `M${p(a)} A${R},${R} 0 0 1 ${p(a + sir)}`, class: "osm-membrana" }, celica);
      }
    } else {
      const d = Array.from({ length: 121 }, (_, i) => {
        const a = (i / 60) * Math.PI, R = r * (1 + nagub * (2 * Math.abs(Math.cos(5.5 * a)) ** 0.7 - 1));
        return `${i ? "L" : "M"}${(SX + R * Math.cos(a)).toFixed(1)},${(SY + R * Math.sin(a)).toFixed(1)}`;
      }).join("");
      s("path", { d: d + "Z", class: "osm-kri" }, celica);
      // zdrava krvnička je na sredini tanjša, nabrekla je okrogla
      s("ellipse", { cx: SX, cy: SY, rx: r * 0.52, ry: r * 0.5, class: "osm-vdolbina", opacity: clamp(1 - Math.abs(V - 1) * 1.8, 0, 1) }, celica);
    }
    const R = razpad ? Math.min(88, r + razpad * 45) : r * 0.72;
    for (let i = 0; i < 6; i++) {
      const a = i * 1.05 + 0.4, q = R * (i % 2 ? 0.95 : 0.6);
      s("circle", { cx: SX + q * Math.cos(a), cy: SY + q * Math.sin(a), r: 2.2, class: "fill-a" }, celica);
    }
  };

  const rastlinska = () => {
    const m = mera(), turgor = clamp((IZO - c) / IZO, 0, 1) * clamp((V - 1) / (STENA - 1), 0, 1);
    const w = 78, hh = 60, b = 7 * turgor;
    // celična stena; pod tlakom se rahlo izboči
    s("path", { d: `M${SX - w},${SY - hh} Q${SX},${SY - hh - b} ${SX + w},${SY - hh} Q${SX + w + b},${SY} ${SX + w},${SY + hh} Q${SX},${SY + hh + b} ${SX - w},${SY + hh} Q${SX - w - b},${SY} ${SX - w},${SY - hh} Z`, class: "osm-stena" }, celica);
    const pw = 74 * Math.min(1, m) + b * 0.4, ph = 56 * Math.min(1, m) + b * 0.4, zaob = 8 + 60 * Math.max(0, 1 - m);
    s("rect", { x: SX - pw, y: SY - ph, width: 2 * pw, height: 2 * ph, rx: zaob, class: "osm-citoplazma" }, celica);
    const vw = pw * 0.72, vh = ph * 0.64 * Math.min(1, 0.55 + 0.45 * m);
    s("rect", { x: SX - vw + 6, y: SY - vh, width: 2 * vw - 6, height: 2 * vh, rx: Math.min(vh, 14 + zaob * 0.5), class: "osm-vakuola" }, celica);
    s("circle", { cx: SX - pw * 0.83, cy: SY - ph * 0.28, r: 7 * Math.min(1, 0.3 + 0.7 * m), class: "fill-c" }, celica); // jedro
    [[-0.45, -0.87, 0], [0.1, -0.88, 0], [0.6, -0.86, 0], [0.9, 0.25, 90], [0.45, 0.88, 0], [-0.25, 0.87, 0], [-0.88, 0.45, 90]].forEach(([u, v, kot]) =>
      s("ellipse", { cx: SX + u * pw, cy: SY + v * ph, rx: 6.5, ry: 3.6, class: "osm-kloroplast", transform: `rotate(${kot} ${SX + u * pw} ${SY + v * ph})` }, celica));
    for (let i = 0; i < 6; i++) {
      const [x, y] = mesto(i + 3);
      s("circle", { cx: SX + (x - 0.5) * 1.5 * vw, cy: SY + (y - 0.5) * 1.3 * vh, r: 2.2, class: "fill-a" }, celica);
    }
    // puščice turgorja: daljše pri večjem tlaku vsebine na steno
    const del = 0.35 + 0.65 * turgor;
    if (turgor > 0.02) [[1, 0], [-1, 0], [0, 1], [0, -1]].forEach(([x, y]) => arrow(celica, SX + x * (pw - 3 - (pw - 3 - vw * 0.5) * del), SY + y * (ph - 3 - (ph - 3 - vh * 0.45) * del), SX + x * (pw - 3), SY + y * (ph - 3), "c", 2));
    return turgor;
  };

  const stanje = () => {
    const f = neto(), cilj = prostornina(c, vrsta);
    if (razpad) return "celica je počila (hemoliza)";
    if (f > 0.06) return "voda vstopa v celico";
    if (f < -0.06) return "voda izstopa iz celice";
    if (vrsta === "rastlina" && c < IZO - 0.05) return "napeta celica (turgor)";
    if (cilj < 0.95) return vrsta === "rastlina" ? "plazmoliza: protoplast odstopi od stene" : "skrčena celica";
    if (cilj > 1.05) return "nabrekla celica";
    if (vrsta === "rastlina") return "ohlapna celica: voda v obe smeri enako";
    return "voda prehaja v obe smeri enako";
  };

  const draw = () => {
    celica.replaceChildren();
    napisi.replaceChildren();
    if (vrsta === "zival") krvnicka();
    else rastlinska();
    // ustavljena animacija (»manj gibanja«) pokaže končno stanje, puščici pa, kam je voda tekla
    const f = anim.running ? neto() : clamp((prostornina(c, vrsta) - 1) * 4, -1, 1);
    if (Math.abs(f) > 0.06) {
      const L = 16 + 20 * Math.abs(f);
      [[-1, 0], [1, 0]].forEach(([x]) => {
        const m = vrsta === "zival" ? mera() : 80, blizu = SX + x * (m + 12), dalec = SX + x * (m + 12 + L);
        arrow(napisi, f > 0 ? dalec : blizu, SY, f > 0 ? blizu : dalec, SY, "accent", 3.2);
      });
    }
    const pika = (cx, cy) => s("circle", { cx, cy, r: 2.6, class: "osm-pika" }, napisi);
    if (vrsta === "rastlina") {
      label(napisi, 100, 26, "celična stena", "lbl small");
      s("line", { x1: 100, y1: 32, x2: 108, y2: SY - 61, class: "guide solid" }, napisi);
      pika(108, SY - 60);
      label(napisi, SX + 4, SY, "vakuola", "lbl small");
      label(napisi, 242, 26, "membrana", "lbl small");
      s("line", { x1: 238, y1: 32, x2: SX + 50 * Math.min(1, mera()), y2: SY - 56 * Math.min(1, mera()), class: "guide solid" }, napisi);
      pika(SX + 50 * Math.min(1, mera()), SY - 56 * Math.min(1, mera()));
    }
    label(napisi, SX, 190, stanje(), "lbl");
    // legenda
    s("circle", { cx: 76, cy: 220, r: 3, class: "fill-accent" }, napisi);
    label(napisi, 84, 220, "voda", "lbl small", "start");
    s("circle", { cx: 142, cy: 220, r: 2.6, class: "fill-a" }, napisi);
    label(napisi, 150, 220, "raztopljene snovi (ioni)", "lbl small", "start");
    if (vrsta === "rastlina") {
      s("circle", { cx: 76, cy: 240, r: 4.5, class: "fill-c" }, napisi);
      label(napisi, 84, 240, "jedro", "lbl small", "start");
      s("ellipse", { cx: 142, cy: 240, rx: 5.5, ry: 3.2, class: "osm-kloroplast" }, napisi);
      label(napisi, 150, 240, "kloroplast", "lbl small", "start");
    } else label(napisi, SX, 240, "krvnička nima jedra, na sredini je tanjša", "tick");
    premakniVodo(0);
  };

  // Kapljice potujejo skozi membrano; smer se zamenja le na začetku nove poti.
  const premakniVodo = (dt) => {
    const noter = Math.round((STEZ / 2) * (1 + neto()));
    voda.forEach((k, i) => {
      k.t += dt * 0.55;
      if (k.t >= 1) (k.t -= 1), (k.noter = (i * 5) % STEZ < noter);
      const [x, y, nx, ny] = rob(i), q = (k.noter ? 1 - 2 * k.t : 2 * k.t - 1) * 24;
      const g = kapljice[i];
      g.setAttribute("cx", (x + nx * q).toFixed(1));
      g.setAttribute("cy", (y + ny * q).toFixed(1));
      g.setAttribute("opacity", razpad ? 0 : Math.min(1, 4 * k.t, 4 * (1 - k.t)).toFixed(2));
    });
  };

  const besedilo = () => {
    const d = c - IZO, ime = Math.abs(d) < 0.05 ? "izotonična" : d < 0 ? "hipotonična" : "hipertonična";
    const txt = ime === "izotonična"
      ? "Koncentracija je enaka kot v celici: voda prehaja v obe smeri enako, celica se ne spremeni."
      : ime === "hipotonična"
        ? vrsta === "zival"
          ? `Zunaj je manj raztopljenih snovi: voda z osmozo vstopa v celico. ${poci(c) ? "Živalska celica nima stene, zato nabreka, dokler ne poči (hemoliza; pri krvničkah pod približno 0,45 % NaCl)." : "Celica nabreka, dokler se koncentraciji ne izenačita."}`
          : "Voda vstopa v celico, a celična stena ji ne pusti počiti: vsebina pritiska na steno (vijolične puščice, turgor), rastlina je čvrsta."
        : vrsta === "zival"
          ? "Zunaj je več raztopljenih snovi: voda izstopa iz celice, celica se skrči in naguba."
          : "Voda izstopa iz vakuole, membrana s citoplazmo se odmakne od stene, ki obdrži obliko (plazmoliza): rastlina oveni.";
    out.innerHTML = `<p>Raztopina ${fmt(c, 1)} % NaCl je za celico <b>${ime}</b>.</p><p>${txt}</p><p class="muted">Skozi membrano gre voda, raztopljene snovi pa skoraj ne. Več vode prehaja tja, kjer je raztopljenih snovi več. Spremembe velikosti so na sliki poudarjene.</p>`;
  };

  const korak = (dt) => {
    const cilj = prostornina(c, vrsta), prej = [V, razpad];
    if (vrsta === "zival" && !razpad && V >= POCI) razpad = 0.01;
    if (razpad) razpad = Math.min(1, razpad + dt * 0.8);
    else V = Math.abs(cilj - V) < 0.002 ? cilj : V + (cilj - V) * Math.min(1, dt * 0.6);
    if (prej[0] !== V || prej[1] !== razpad) draw();
  };
  const anim = animate(el, (dt) => (korak(dt), premakniVodo(dt)), { naSekundo: 30 });
  const mirno = () => {
    // »manj gibanja« ali ustavljena animacija: pokaži končno stanje
    if (anim.running) return;
    V = Math.min(prostornina(c, vrsta), vrsta === "zival" ? POCI : STENA);
    razpad = vrsta === "zival" && poci(c) ? 1 : 0;
  };
  const novo = () => {
    V = 1;
    razpad = 0;
    mirno();
    narisiOkolico();
    draw();
    besedilo();
  };
  layout(el, {
    stage: svg,
    controls: [
      segmented({ options: [["zival", "živalska celica (krvnička)"], ["rastlina", "rastlinska celica"]], value: vrsta, onChange: (v) => ((vrsta = v), novo()) }),
      slider({
        label: "koncentracija NaCl zunaj", min: 0, max: 5, step: 0.1, value: c, unit: "%",
        onInput: (v) => {
          c = v;
          if (razpad) return novo(); // počena celica se ne popravi: v raztopino damo novo
          mirno();
          narisiOkolico();
          draw();
          besedilo();
        },
      }),
      buttons(playButton(anim), button("Daj v raztopino novo celico", novo)),
    ],
    out,
    tryText: { razmisli: "Zakaj bolnikom v žilo dajemo 0,9-odstotno fiziološko raztopino, ne čiste vode? Zakaj solata v slanem prelivu oveni?" },
  });
  novo();
}
