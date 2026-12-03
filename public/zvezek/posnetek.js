// Posnetek pisanja (ideja 20, j 3. 12. 2026): stran se predvaja potezo za potezo v vrstnem redu, kot je nastajala
// (poteze so shranjene po vrsti; zbrisane poteze in Evklidovi zapisi niso del posnetka). Poteza se riše točko za
// točko (TOCKA_MS na točko pri hitrosti 1), med potezami je kratek premor. Riše enako kot platno (stran.js).
import { STRAN_W as W, STRAN_H as H } from "./poteza.js";
import { risiPapir, risiPotezo } from "./stran.js";

export const TOCKA_MS = 10;
export const PREMOR_MS = 150;
export const HITROSTI = [1, 2, 4, 8, 16];
export const CILJ_MS = 90_000; // privzeta hitrost: posnetek traja največ toliko (ali najhitrejša hitrost)

// Časovnica: za vsako potezo začetek in trajanje (ms pri hitrosti 1); skupaj = konec zadnje.
export function casovnica(poteze) {
  let t = 0;
  const deli = poteze.map((s) => {
    const d = Math.max(1, s.pts.length) * TOCKA_MS;
    const del = { od: t, d };
    t += d + PREMOR_MS;
    return del;
  });
  return { deli, skupaj: deli.length ? t - PREMOR_MS : 0 };
}
export const privzetaHitrost = (skupaj) => HITROSTI.find((h) => skupaj / h <= CILJ_MS) ?? HITROSTI[HITROSTI.length - 1];
// Stanje ob času t: koliko potez je cele in koliko točk ima naslednja.
export function stanjeOb(cas, t) {
  let cele = 0;
  while (cele < cas.deli.length && t >= cas.deli[cele].od + cas.deli[cele].d) cele++;
  const del = cas.deli[cele];
  const tock = del && t > del.od ? Math.ceil((t - del.od) / TOCKA_MS) : 0;
  return { cele, tock };
}

// Predvajalnik na platnu (širina v točkah CSS). Vrne { igraj, ustavi, znova, hitrost, unici }; obStanju(igra, konec).
export function ustvariPredvajalnik(platno, stran, { sirina, obStanju = () => {} }) {
  const dpr = Math.min(2, devicePixelRatio || 1);
  const k = sirina / W;
  platno.style.width = `${sirina}px`;
  platno.style.height = `${Math.round(H * k)}px`;
  platno.width = Math.round(sirina * dpr);
  platno.height = Math.round(H * k * dpr);
  const c = platno.getContext("2d");
  // narisane cele poteze (da vsaka slika ne riše vseh potez znova)
  const osnova = document.createElement("canvas");
  osnova.width = platno.width;
  osnova.height = platno.height;
  const o = osnova.getContext("2d");
  const lw = 1 / (k * dpr);
  const cas = casovnica(stran.poteze);
  let hitrost = privzetaHitrost(cas.skupaj);
  let t = 0;
  let narisane = 0;
  let igra = false;
  let okvir = 0;
  let prej = 0;
  const pobrisi = () => {
    o.setTransform(k * dpr, 0, 0, k * dpr, 0, 0);
    risiPapir(o, stran.predloga, lw);
    narisane = 0;
  };
  const izrisi = () => {
    const { cele, tock } = stanjeOb(cas, t);
    if (cele < narisane) pobrisi();
    o.save();
    o.beginPath();
    o.rect(0, 0, W, H);
    o.clip();
    for (; narisane < cele; narisane++) risiPotezo(o, { ...stran.poteze[narisane] });
    o.restore();
    c.setTransform(1, 0, 0, 1, 0, 0);
    c.drawImage(osnova, 0, 0);
    const s = stran.poteze[cele];
    if (s && tock > 0) {
      c.setTransform(k * dpr, 0, 0, k * dpr, 0, 0);
      c.save();
      c.beginPath();
      c.rect(0, 0, W, H);
      c.clip();
      risiPotezo(c, { ...s, pts: s.pts.slice(0, Math.max(1, tock)), _pot: undefined }); // delna poteza: brez shranjene poti cele
      c.restore();
    }
  };
  const korak = (zdaj) => {
    t = Math.min(cas.skupaj, t + (zdaj - prej) * hitrost);
    prej = zdaj;
    izrisi();
    if (t >= cas.skupaj) {
      igra = false;
      obStanju(false, true);
      return;
    }
    okvir = requestAnimationFrame(korak);
  };
  const api = {
    trajanje: cas.skupaj,
    get hitrost() {
      return hitrost;
    },
    nastaviHitrost(h) {
      if (HITROSTI.includes(h)) hitrost = h;
    },
    igraj() {
      if (igra) return;
      if (t >= cas.skupaj) api.znova(false);
      igra = true;
      prej = performance.now();
      okvir = requestAnimationFrame(korak);
      obStanju(true, false);
    },
    ustavi() {
      igra = false;
      cancelAnimationFrame(okvir);
      obStanju(false, t >= cas.skupaj);
    },
    znova(igraj = true) {
      cancelAnimationFrame(okvir);
      igra = false;
      t = 0;
      pobrisi();
      izrisi();
      if (igraj) api.igraj();
    },
    // do konca (preizkus, »preskoči«): cela stran
    doKonca() {
      api.ustavi();
      t = cas.skupaj;
      izrisi();
      obStanju(false, true);
    },
    unici() {
      igra = false;
      cancelAnimationFrame(okvir);
      osnova.width = osnova.height = 0;
    },
  };
  pobrisi();
  izrisi();
  return api;
}

// Okence »Posnetek pisanja«: platno, igraj/ustavi, znova, hitrost.
export function htmlPosnetka(i, { esc, t, icon, hitrost }) {
  return `<h2>${esc(t("zv.replay.title", { i: i + 1 }))}</h2>
    <div class="zv-posnetek-oder"><canvas class="zv-posnetek-platno" role="img" aria-label="${esc(t("zv.replay.canvas", { i: i + 1 }))}"></canvas></div>
    <div class="zv-posnetek-gumbi">
      <button type="button" class="zv-gumb" data-pn-igraj aria-label="${esc(t("zv.replay.pause"))}" title="${esc(t("zv.replay.pause"))}"><span class="zv-pn-igraj">${icon("play")}</span><span class="zv-pn-ustavi">${icon("pause")}</span></button>
      <button type="button" class="zv-gumb" data-pn-znova aria-label="${esc(t("zv.replay.again"))}" title="${esc(t("zv.replay.again"))}">${icon("rotate-ccw")}</button>
      <div class="zv-skupina" role="group" aria-label="${esc(t("zv.replay.speed"))}">${HITROSTI.map((h) => `<button type="button" class="zv-gumb zv-pn-hitrost" data-pn-hitrost="${h}" aria-pressed="${h === hitrost}">${h}×</button>`).join("")}</div>
    </div>`;
}
