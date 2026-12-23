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
  const priklop = premicna && (await enkrat(besedila, `${k.paket}.js`, () => import(`./${k.paket}/skica.js`))).SKICE[k.ime];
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

/** Vse slike in skice v `root`; vsaka zase, da napaka ene ne ustavi drugih. */
export function oziviSkice(root) {
  return Promise.all([...root.querySelectorAll(".skica-lekcije:not([data-ziva])")].map((f) => ozivi(f).catch((e) => console.warn("Skica:", f.dataset.skica, e?.message))));
}
