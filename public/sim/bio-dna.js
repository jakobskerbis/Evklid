// Od DNA do beljakovine: matrična veriga, komplementarna veriga, mRNA in aminokisline na eni sliki, prepis in prevod kot
// animacija ter mutacije s primerjavo prej/potem. Barve baz so iste kot v modelu 3D (public/3d/modeli/kemija/dnk.js).
import { s, h, svgBox, button, buttons, readout, layout, label, clamp, animate, playButton } from "./kit.js";

const BASES = "UCAG";
const AA = "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG";
const AA3 = { F: "Phe", L: "Leu", S: "Ser", Y: "Tyr", C: "Cys", W: "Trp", P: "Pro", H: "His", Q: "Gln", R: "Arg", I: "Ile", M: "Met", T: "Thr", N: "Asn", K: "Lys", V: "Val", A: "Ala", D: "Asp", E: "Glu", G: "Gly", "*": "STOP" };
const IME = { Phe: "fenilalanin", Leu: "levcin", Ser: "serin", Tyr: "tirozin", Cys: "cistein", Trp: "triptofan", Pro: "prolin", His: "histidin", Gln: "glutamin", Arg: "arginin", Ile: "izolevcin", Met: "metionin", Thr: "treonin", Asn: "asparagin", Lys: "lizin", Val: "valin", Ala: "alanin", Asp: "asparaginska kislina", Glu: "glutaminska kislina", Gly: "glicin" };
export function codon(c) {
  const i = 16 * BASES.indexOf(c[0]) + 4 * BASES.indexOf(c[1]) + BASES.indexOf(c[2]);
  return AA3[AA[i]];
}
const PAIR_DNA = { A: "T", T: "A", C: "G", G: "C" };
const PAIR_RNA = { A: "U", T: "A", C: "G", G: "C" };
export const transcribe = (template) => [...template].map((b) => PAIR_RNA[b]).join("");
export function translate(mrna) {
  const out = [];
  for (let i = 0; i + 3 <= mrna.length; i += 3) {
    const a = codon(mrna.slice(i, i + 3));
    out.push(a);
    if (a === "STOP") break;
  }
  return out;
}

// Kaj je mutacija naredila z beljakovino. mesto = indeks spremenjene, vrinjene ali izbrisane baze; okvir = vrinek ali izbris.
export function ucinek(prej, zdaj, mesto, okvir = false) {
  const a = translate(transcribe(prej)), b = translate(transcribe(zdaj));
  let k = Math.floor(mesto / 3);
  // pri vrinku je prvi trojček lahko po naključju ostal enak (vrinjena baza je enaka sosednji)
  if (okvir) while (k * 3 + 3 <= Math.min(prej.length, zdaj.length) && prej.slice(k * 3, k * 3 + 3) === zdaj.slice(k * 3, k * 3 + 3)) k++;
  const stop = a.indexOf("STOP");
  if (stop >= 0 && k > stop) return "Mutacija je za stop kodonom, zato se beljakovina ni spremenila.";
  if (a[0] === "Met" && b[0] !== "Met") return "Spremenil se je začetni kodon AUG: ribosom tu ne bi začel in beljakovina ne bi nastala.";
  if (okvir && k * 3 + 3 > Math.min(prej.length, zdaj.length)) {
    if (a.join() === b.join()) return "Sprememba je za zadnjim popolnim trojčkom, zato se beljakovina ni spremenila.";
    if (zdaj.length < prej.length) return "Zadnji trojček ni več popoln, zato ga ribosom ne more prebrati.";
  }
  if (a.join() === b.join()) return okvir ? "Bralni okvir se je premaknil, a so aminokisline po naključju ostale iste." : "<b>Tiha mutacija:</b> aminokislina se ni spremenila, ker isto aminokislino določa več kodonov.";
  if (okvir) return `<b>Premik bralnega okvirja:</b> od ${k + 1}. kodona naprej se trojčki berejo drugače${b.includes("STOP") && b.length < a.length ? ", nastal je tudi prezgodnji stop kodon" : ""}.`;
  if (b[k] === "STOP") return "<b>Nesmiselna mutacija:</b> nastal je prezgodnji stop kodon, beljakovina je krajša.";
  if (a[k] === "STOP") return "Stop kodon je izginil: ribosom bere naprej in beljakovina je daljša.";
  if (a[k] && b[k]) return `<b>Sprememba smisla</b> (drugačnosmiselna mutacija): zamenjala se je ena aminokislina, ${a[k]} (${IME[a[k]]}) → ${b[k]} (${IME[b[k]]}).`;
  return "Zadnji trojček ni popoln, zato se beljakovina ni spremenila.";
}

const NA_VRSTICO = 15, SIRINA = 16.5, X0 = 55, VISINA = 138, VRH = 24;
const Y = { kompl: 0, matrica: 27, mrna: 54, belj: 92 };
const lega = (i) => [X0 + (i % NA_VRSTICO) * SIRINA + Math.floor((i % NA_VRSTICO) / 3) * 5, VRH + Math.floor(i / NA_VRSTICO) * VISINA];

export function dna(el, { seq = "TACGGTCTAAAGATT" } = {}) {
  const out = readout();
  const svg = svgBox(340, VRH + VISINA);
  let s0 = seq, prej = null, mesto = -1, vrsta = "";
  let t = null; // null = končna slika; sicer čas animacije v »korakih« (1 baza prepisa, nato 1 kodon prevoda)
  const input = h("input", { type: "text", value: s0, maxlength: 30, "aria-label": "matrična veriga DNA", spellcheck: "false", autocomplete: "off", class: "demo-text" });
  input.addEventListener("input", () => {
    const v = input.value.toUpperCase().replace(/[^ACGT]/g, "");
    if (v !== input.value) input.value = v;
    nastavi(v);
  });

  const slika = s("g", {}, svg), encim = s("g", {}, svg);
  const baza = (x, y, b, { oznaci, bledo } = {}) => {
    const g = s("g", bledo ? { opacity: 0.35 } : {}, slika);
    s("rect", { x: x + 0.5, y, width: SIRINA - 1, height: 18, rx: 3, class: `dna-baza dna-${b}${oznaci ? " dna-spremenjena" : ""}` }, g);
    label(g, x + SIRINA / 2, y + 9.5, b, "dna-crka");
  };
  const konca = (y, levo, desno, L) => {
    label(slika, X0 - 2, y + 9, levo, "tick small", "end");
    const [x, y0] = lega(L - 1);
    label(slika, x + SIRINA + 3, y0 + (y - VRH) + 9, desno, "tick small", "start");
  };

  const draw = () => {
    slika.replaceChildren();
    encim.replaceChildren();
    const L = s0.length, m = transcribe(s0), prot = translate(m), stop = prot.indexOf("STOP");
    const staro = prej == null ? null : translate(transcribe(prej));
    const prepisano = t == null ? L : Math.min(L, Math.floor(t)), prevedeno = t == null ? prot.length : Math.max(0, Math.min(prot.length, Math.floor(t - L)));
    const vrstic = Math.max(1, Math.ceil(L / NA_VRSTICO));
    svg.setAttribute("viewBox", `0 0 340 ${VRH + vrstic * VISINA - 12}`);
    if (!L) label(slika, 170, 70, "Vpiši baze A, C, G in T.", "lbl");
    for (let v = 0; v < vrstic && L; v++) {
      const y0 = VRH + v * VISINA;
      [["DNA", Y.kompl], ["matrica", Y.matrica], ["mRNA", Y.mrna]].forEach(([ime, y]) => label(slika, 2, y0 + y + 9, ime, "tick", "start"));
      // nit beljakovine
      const od = v * NA_VRSTICO / 3, kon = Math.min(prevedeno, od + NA_VRSTICO / 3) - (stop >= 0 && prevedeno > stop && stop < od + NA_VRSTICO / 3 ? 1 : 0);
      if (kon - od > 1) s("line", { x1: lega(od * 3)[0] + SIRINA * 1.5, y1: y0 + Y.belj + 4, x2: lega((kon - 1) * 3)[0] + SIRINA * 1.5, y2: y0 + Y.belj + 4, class: "dna-nit" }, slika);
    }
    const prevod = t != null && t >= L; // med prevodom je DNA (v jedru) bleda, ribosom bere samo mRNA
    const mehur = t != null && t < L ? Math.floor(t) : -9; // tu je DNA razprta
    [...s0].forEach((b, i) => {
      const [x, y0] = lega(i), oznaci = i === mesto && vrsta !== "izbris", odprto = Math.abs(i - mehur) <= 1, dy = odprto ? -7 : 0;
      baza(x, y0 + Y.kompl + dy, PAIR_DNA[b], { oznaci, bledo: prevod });
      baza(x, y0 + Y.matrica, b, { oznaci, bledo: prevod });
      // vodikovi vezi (A–T) ali tri (C–G)
      if (!odprto) (b === "A" || b === "T" ? [-3, 3] : [-4, 0, 4]).forEach((d) => s("line", { x1: x + SIRINA / 2 + d, y1: y0 + 19.5, x2: x + SIRINA / 2 + d, y2: y0 + 25.5, class: "dna-vez", ...(prevod ? { opacity: 0.35 } : {}) }, slika));
      if (i < prepisano) baza(x, y0 + Y.mrna, m[i], { oznaci, bledo: stop >= 0 && i > stop * 3 + 2 });
    });
    if (vrsta === "izbris" && L) {
      // tu je bila izbrisana baza
      const [x, y0] = lega(Math.min(mesto, L - 1)), xr = mesto < L ? x : x + SIRINA;
      s("line", { x1: xr, y1: y0 - 4, x2: xr, y2: y0 + Y.mrna + 22, class: "dna-izbris" }, slika);
    }
    if (L) {
      konca(VRH + Y.kompl, "5′", "3′", L);
      konca(VRH + Y.matrica, "3′", "5′", L);
      if (prepisano) konca(VRH + Y.mrna, "5′", prepisano === L ? "3′" : "", L);
    }
    prot.slice(0, prevedeno).forEach((a, k) => {
      const [x, y0] = lega(k * 3), cx = x + SIRINA * 1.5, cy = y0 + Y.belj + 4, nova = staro && staro[k] !== a;
      s("path", { d: `M${x + 1} ${y0 + 75} v4 h${3 * SIRINA - 2} v-4`, class: "dna-kodon" }, slika);
      if (a === "STOP") s("rect", { x: cx - 19, y: cy - 10, width: 38, height: 20, rx: 5, class: `fill-danger${nova ? " dna-spremenjena" : ""}` }, slika);
      else s("circle", { cx, cy, r: 14, class: `dna-ak${k ? "" : " dna-prva"}${nova ? " dna-spremenjena" : ""}` }, slika);
      label(slika, cx, cy + 0.5, a, a === "STOP" ? "lbl small inv" : "dna-crka");
      if (nova && staro[k]) label(slika, cx, cy + 21, `prej ${staro[k]}`, "tick small");
    });
    if (t != null) narisiEncim(L, prot.length);
  };

  // RNA-polimeraza med prepisom, ribosom med prevodom
  const narisiEncim = (L, kodonov) => {
    encim.replaceChildren();
    if (t < L) {
      const [x, y0] = lega(Math.floor(t));
      s("ellipse", { cx: x + SIRINA / 2, cy: y0 + 34, rx: 33, ry: 44, class: "dna-encim" }, encim);
      label(encim, clamp(x + SIRINA / 2, 72, 268), y0 - 16, "RNA-polimeraza (v jedru)", "lbl small");
    } else if (t < L + kodonov) {
      const [x, y0] = lega(Math.floor(t - L) * 3);
      s("rect", { x: x - 8, y: y0 + 50, width: 67, height: 26, rx: 12, class: "dna-encim" }, encim);
      s("rect", { x: x - 14, y: y0 + 72, width: 79, height: 42, rx: 20, class: "dna-encim" }, encim);
      label(encim, clamp(x + 25, 62, 278), y0 + 120, "ribosom (v citoplazmi)", "lbl small");
    }
  };

  const info = () => {
    const prot = translate(transcribe(s0));
    out.innerHTML = (prej == null ? "" : `<p>${ucinek(prej, s0, mesto, vrsta !== "zamenjava")}</p>`) +
      `<p>mRNA: <b>${(transcribe(s0).match(/.{1,3}/g) || []).join(" ")}</b></p><p>Beljakovina: ${prot.map((a) => (a === "STOP" ? "<b>STOP</b>" : `<b>${a}</b> (${IME[a]})`)).join(" – ") || "ni popolnega trojčka baz"}.</p>
      <p class="muted"><b>Matrica</b> je veriga DNA, po kateri se prepiše mRNA. Prepis poteka v jedru, prevod pa na ribosomu v citoplazmi; na sliki sta narisana skupaj.</p>
      <p class="muted">V DNA se vedno povežeta A in T (dve vodikovi vezi) ter C in G (tri vezi). V mRNA je namesto T uracil (U). Vsak kodon, trojček baz v mRNA, določa eno aminokislino: AUG je začetni (Met), UAA, UAG in UGA pomenijo stop.</p>`;
  };
  const nastavi = (v, sprememba = null) => {
    [prej, mesto, vrsta] = sprememba ? [s0, sprememba.i, sprememba.vrsta || "zamenjava"] : [null, -1, ""];
    s0 = v;
    if (input.value !== v) input.value = v;
    anim.pause();
    t = null;
    draw();
    info();
  };
  const nakljucna = (brez = "") => {
    const izbor = "ACGT".replace(brez, "");
    return izbor[Math.floor(Math.random() * izbor.length)];
  };
  const mestoMutacije = () => 3 + Math.floor(Math.random() * Math.max(1, s0.length - 3));

  let korak = -1;
  const anim = animate(el, (dt) => {
    const L = s0.length, konec = L + translate(transcribe(s0)).length;
    t += dt * (t < L ? 5 : 1.1);
    if (t >= konec) {
      t = null;
      korak = -1;
      draw();
      return false;
    }
    if (Math.floor(t) !== korak) (korak = Math.floor(t)), draw();
  }, { autoplay: false });
  const predvajaj = anim.play;
  anim.play = () => {
    if (!s0.length) return;
    if (t == null) (t = 0), (korak = -1);
    predvajaj();
  };

  // Dotik baze na matrici jo zamenja z naslednjo (A → C → G → T).
  svg.addEventListener("click", (ev) => {
    const p = new DOMPoint(ev.clientX, ev.clientY).matrixTransform(svg.getScreenCTM().inverse());
    const i = [...s0].findIndex((_, j) => {
      const [x, y0] = lega(j);
      return p.x >= x && p.x < x + SIRINA + 2 && p.y >= y0 + Y.matrica - 6 && p.y <= y0 + Y.matrica + 24;
    });
    if (i >= 0) nastavi(s0.slice(0, i) + "ACGT"[("ACGT".indexOf(s0[i]) + 1) % 4] + s0.slice(i + 1), { i });
  });

  draw();
  info();
  layout(el, {
    // gumbi so nad sliko: daljši zapis dobi novo vrsto, gumbi pa ostanejo pod prstom
    stage: [
      h("label", { class: "demo-dna" }, h("span", { class: "muted" }, "matrična veriga DNA (od 3′ proti 5′)"), input),
      buttons(
        playButton(anim, { play: "Prepiši in prevedi" }),
        button("Zamenjaj eno bazo", () => {
          if (!s0.length) return;
          const i = Math.min(s0.length - 1, mestoMutacije());
          nastavi(s0.slice(0, i) + nakljucna(s0[i]) + s0.slice(i + 1), { i });
        }),
        button("Vrini bazo", () => {
          const i = Math.min(s0.length, mestoMutacije());
          nastavi((s0.slice(0, i) + nakljucna() + s0.slice(i)).slice(0, 30), { i, vrsta: "vrinek" });
        }),
        button("Izbriši bazo", () => {
          if (s0.length < 2) return;
          const i = Math.min(s0.length - 1, mestoMutacije());
          nastavi(s0.slice(0, i) + s0.slice(i + 1), { i, vrsta: "izbris" });
        }),
        button("Naključni gen", () => nastavi("TAC" + Array.from({ length: 9 }, () => nakljucna()).join("") + "ATT")),
      ),
      svg,
    ],
    out,
    tryText: "Zamenjaj eno bazo (gumb ali dotik baze na matrici): ali se je beljakovina vedno spremenila? Vrini ali izbriši bazo: zakaj se spremenijo tudi naslednje aminokisline?",
  });
}
