// Slike in interaktivne skice v lekcijah (j, 23. 12. 2026): blok »:::skica <paket>/<ime>« strežnik izpiše kot
// <div class="skica-lekcije" data-skica="…"> z opisom. Tu opis zamenja prava slika iz public/skice-lekcij/<paket>/.
// Slika živi v senčnem korenu (Shadow DOM), zato njen slog ne vpliva na aplikacijo in obratno. Paket se prenese šele,
// ko ga lekcija potrebuje; brez povezave ali ob napaki ostane opis. Zapis in dodajanje: content/lessons/README.md, »Skice«.
import { enaBarva, kljucSkice, razcleniPaket, senca } from "./paket.js";

const besedilo = async (pot) => {
  const r = await fetch(new URL(pot, import.meta.url));
  if (!r.ok) throw new Error(`${pot}: ${r.status}`);
  return r.text();
};
// Isti paket (in skupni slog) se prenese enkrat; po neuspehu ga naslednja lekcija poskusi znova.
const enkrat = (mapa, kljuc, nalozi) => {
  if (!mapa.has(kljuc)) mapa.set(kljuc, nalozi().catch((e) => (mapa.delete(kljuc), Promise.reject(e))));
  return mapa.get(kljuc);
};
// Koda skice, ki se ni naložila: brskalnik si neuspeli import() zapomni, zato gre ponovni poskus na nov naslov.
const spodleteli = new Map();
const koda = (paket) => {
  const n = spodleteli.get(paket) || 0;
  return import(`./${paket}/skica.js${n ? `?poskus=${n}` : ""}`).catch((e) => (spodleteli.set(paket, n + 1), Promise.reject(e)));
};
const besedila = new Map();
const paketi = new Map();
const nalozi = (paket) =>
  enkrat(paketi, paket, async () => {
    const [osnova, slog, slike] = await Promise.all([
      enkrat(besedila, "osnova", () => besedilo("./osnova.css")),
      besedilo(`./${paket}/slog.css`),
      besedilo(`./${paket}/slike.html`),
    ]);
    return { slog: `${osnova}\n${slog}`, ...razcleniPaket(slike) };
  });

// Poteg po ročaju ali drsniku skice ni drsenje lekcije (app.js bi ob njem pokazal spodnjo vrstico zavihkov).
const JE_ROCAJ = 'input, [role="slider"], .prijem, .rocaj';
const mimoStrani = (e) => {
  if (e.composedPath().some((x) => x instanceof Element && x.matches(JE_ROCAJ))) e.stopPropagation();
};

async function ozivi(fig) {
  const k = kljucSkice(fig.dataset.skica);
  if (!k || fig.shadowRoot) return;
  const p = await nalozi(k.paket);
  const telo = p.slike.get(k.ime);
  if (!telo || fig.shadowRoot) return;
  // Skica, ki se premika, brez svoje kode ne bi delala: najprej koda, nato slika.
  const premicna = /^<\w+ class="skica"/.test(telo);
  const priklop = premicna && (await enkrat(besedila, `${k.paket}.js`, () => koda(k.paket))).SKICE[k.ime];
  if ((premicna && !priklop) || fig.shadowRoot) return;
  let html = senca(p.slog, p.skupno, telo);
  if (!CSS.supports("color", "light-dark(red, red)")) html = enaBarva(html, document.documentElement.classList.contains("dark"));
  const koren = fig.attachShadow({ mode: "open" });
  koren.innerHTML = html;
  koren.addEventListener("touchstart", mimoStrani, { passive: true });
  try {
    if (priklop) priklop(koren);
  } catch (e) {
    koren.innerHTML = "<slot></slot>"; // koda skice je odpovedala: spet se vidi opis
    throw e;
  }
  fig.dataset.ziva = "1";
}

// Safari nima overflow-anchor: ko se skice nad bralcem naložijo z zamikom, sami obdržimo mesto branja. En opazovalec
// in eno sidro (prvi vidni odstavek), da se popravek ne sešteje. Lego sidra merimo v vsebini (neodvisno od drsenja),
// zato učenčevega pomika ne razveljavimo.
let varuje = null;
function drziMesto(skice) {
  if (!skice.length || CSS.supports("overflow-anchor", "auto")) return;
  if (varuje) return skice.forEach((f) => varuje.observe(f));
  let drsi = skice[0].parentElement;
  while (drsi && !(drsi.scrollHeight > drsi.clientHeight && /auto|scroll/.test(getComputedStyle(drsi).overflowY))) drsi = drsi.parentElement;
  drsi ||= document.scrollingElement;
  const vrh = drsi === document.scrollingElement ? 0 : drsi.getBoundingClientRect().top;
  const sidro = [...drsi.querySelectorAll("p, li, h1, h2, h3, h4, table")].find(
    (x) => !x.closest(".skica-lekcije") && x.getBoundingClientRect().height && x.getBoundingClientRect().bottom > vrh,
  );
  if (!sidro) return;
  const lega = () => sidro.getBoundingClientRect().top + drsi.scrollTop;
  let prej = lega();
  const ro = new ResizeObserver(() => {
    const zdaj = lega();
    drsi.scrollTop += zdaj - prej;
    prej = zdaj;
  });
  skice.forEach((f) => ro.observe(f));
  varuje = ro;
  setTimeout(() => (ro.disconnect(), (varuje = null)), 5000); // koda se prenese in gibljive skice se dorišejo
}

// Povezava se je vrnila: nenaložene skice v odprti lekciji naložimo znova.
if (typeof window !== "undefined")
  window.addEventListener("online", () => {
    const cakajo = [...document.querySelectorAll(".skica-lekcije:not([data-ziva])")].filter((f) => f.getClientRects().length);
    drziMesto(cakajo);
    oziviSkice(document);
  });

/** Vse slike in skice v `root`; vsaka zase, da napaka ene ne ustavi drugih. */
export function oziviSkice(root) {
  return Promise.all([...root.querySelectorAll(".skica-lekcije:not([data-ziva])")].map((f) => ozivi(f).catch((e) => console.warn("Skica:", f.dataset.skica, e?.message))));
}
