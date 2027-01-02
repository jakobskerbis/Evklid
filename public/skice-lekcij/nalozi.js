// Slike in interaktivne skice v lekcijah (j, 23. 12. 2026): blok »:::skica <paket>/<ime>« strežnik izpiše kot
// <div class="skica-lekcije" data-skica="…"> z opisom. Tu opis zamenja prava slika iz public/skice-lekcij/<paket>/.
// Slika živi v senčnem korenu (Shadow DOM), zato njen slog ne vpliva na aplikacijo in obratno. Paket se prenese šele,
// ko ga lekcija potrebuje; brez povezave ali ob napaki ostane opis. Zapis in dodajanje: content/lessons/README.md, »Skice«.
import { naslovPodatkov } from "../i18n-podatki.js";
import { enaBarva, kljucSkice, razcleniPaket, senca } from "./paket.js";

const besedilo = async (pot) => {
  const r = await fetch(pot.endsWith(".html") ? naslovPodatkov(pot, import.meta.url) : new URL(pot, import.meta.url));
  if (!r.ok) throw new Error(`${pot}: ${r.status}`);
  return r.text();
};
// Isti paket (in skupni slog) se prenese enkrat; po neuspehu ga naslednja lekcija poskusi znova.
const enkrat = (mapa, kljuc, nalozi) => {
  if (!mapa.has(kljuc)) mapa.set(kljuc, nalozi().catch((e) => (mapa.delete(kljuc), Promise.reject(e))));
  return mapa.get(kljuc);
};
// Koda skice, ki se ni naložila: nekateri brskalniki si neuspeli import() zapomnijo, zato gre ponovni poskus na nov
// naslov. Parameter mora biti »r«: service worker (public/sw.js appFileKey) datoteko z njim shrani pod čistim imenom.
const spodleteli = new Map();
const koda = (paket) => {
  const n = spodleteli.get(paket) || 0;
  return import(`./${paket}/skica.js${n ? `?r=${n}` : ""}`).catch((e) => (spodleteli.set(paket, n + 1), Promise.reject(e)));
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

// Ko se skice naložijo z zamikom, mesto branja obdržimo sami, v vseh brskalnikih enako: Safari nima overflow-anchor,
// sidro Chromiuma pa je lahko prav opis, ki ga skica zamenja (zato ga ta čas izklopimo). En opazovalec in eno sidro
// (prvi odstavek ali skica, ki je viden vsaj do polovice), da se popravek ne sešteje. Lego sidra merimo v vsebini
// (neodvisno od drsenja), zato učenčevega pomika ne razveljavimo; po pomiku sidro izberemo znova. Vrne funkcijo, ki
// pove, da je poskus nalaganja končan.
let varuje = null;
function drziMesto(skice) {
  const vidna = skice.find((f) => f.getClientRects().length);
  if (!vidna) return;
  const spusti = varuje?.(skice);
  if (spusti) return spusti;
  let drsi = vidna.parentElement;
  while (drsi && !(drsi.scrollHeight > drsi.clientHeight && /auto|scroll/.test(getComputedStyle(drsi).overflowY))) drsi = drsi.parentElement;
  drsi ||= document.scrollingElement;
  const izberi = () => {
    const vrh = drsi === document.scrollingElement ? 0 : drsi.getBoundingClientRect().top;
    return [...drsi.querySelectorAll(".skica-lekcije, p, li, h1, h2, h3, h4, table")].find((x) => {
      const r = x.getBoundingClientRect();
      return !x.parentElement.closest(".skica-lekcije") && r.height && (r.top + r.bottom) / 2 > vrh;
    });
  };
  let sidro = izberi();
  if (!sidro) return;
  const lega = () => sidro.getBoundingClientRect().top + drsi.scrollTop;
  let prej = lega();
  const sidranje = drsi.style.overflowAnchor;
  drsi.style.overflowAnchor = "none";
  const popravi = () => {
    if (!sidro.getClientRects().length) {
      sidro = izberi() || sidro; // učenec je odprl drug korak: staro sidro je skrito in nima lege
      prej = lega();
      return;
    }
    const d = lega() - prej;
    if (d) drsi.scrollTop += d;
    prej += d;
  };
  const pomik = () => {
    if (!sidro.isConnected) return konec();
    popravi();
    sidro = izberi() || sidro;
    prej = lega();
  };
  const vir = drsi === document.scrollingElement ? document : drsi;
  vir.addEventListener("scroll", pomik, { passive: true });
  let ura = 0;
  let poskusi = 0;
  let koncano = false;
  const konec = () => {
    if (koncano) return;
    koncano = true;
    clearTimeout(ura);
    vir.removeEventListener("scroll", pomik);
    ro.disconnect();
    varuje = null;
    drsi.style.overflowAnchor = sidranje;
  };
  const ro = new ResizeObserver(() => {
    if (!sidro.isConnected) return konec(); // učenec je medtem odprl drugo lekcijo
    popravi();
  });
  varuje = (nove) => {
    if (!sidro.isConnected) return konec(); // druga lekcija: novo sidro
    nove.forEach((f) => ro.observe(f));
    clearTimeout(ura);
    poskusi++;
    // Prenos je lahko počasen: varujemo do konca vseh poskusov in še toliko, da se gibljive skice dorišejo.
    return () => --poskusi || (ura = setTimeout(konec, 2000));
  };
  return varuje(skice);
}

/** Povezava se je vrnila: nenaložene skice v odprti lekciji naložimo znova. */
export async function poVrnitvi() {
  const cakajo = () => [...document.querySelectorAll(".skica-lekcije:not([data-ziva])")];
  const poskus = async () => {
    const spusti = drziMesto(cakajo());
    await oziviSkice(document);
    spusti?.();
  };
  await poskus();
  // Poskus se je lahko obesil na star prenos, ki je odpovedal šele zdaj: še en, nov.
  if (cakajo().length) await poskus();
}
if (typeof window !== "undefined") window.addEventListener("online", poVrnitvi);

/** Vse slike in skice v `root`; vsaka zase, da napaka ene ne ustavi drugih. */
export function oziviSkice(root) {
  return Promise.all([...root.querySelectorAll(".skica-lekcije:not([data-ziva])")].map((f) => ozivi(f).catch((e) => console.warn("Skica:", f.dataset.skica, e?.message))));
}
