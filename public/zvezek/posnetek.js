// Posnetek pisanja (ideja 20, j 3. 12. 2026): stran se predvaja potezo za potezo v vrstnem redu, kot je nastajala
// (poteze so shranjene po vrsti; zbrisane poteze in Evklidovi zapisi niso del posnetka). Poteza se riše točko za
// točko (TOCKA_MS na točko pri hitrosti 1), ravna črta in lik po dolžini (RAVNA_TOCKA točk strani na TOCKA_MS), med
// potezami je kratek premor. Riše enako kot platno (stran.js): označevalnik vedno pod črnilom.
import { mereStrani, jeNeskoncna, obmocjeCrnila } from "./poteza.js";
import { risiPapir, risiPotezo } from "./stran.js";

export const TOCKA_MS = 10;
export const RAVNA_TOCKA = 5;
export const PREMOR_MS = 150;
export const HITROSTI = [1, 2, 4, 8, 16];
export const CILJ_MS = 90_000; // privzeta hitrost: posnetek traja največ toliko (ali najhitrejša hitrost)
const MAX_KORAK_MS = 100; // ena slika premakne posnetek največ toliko (zavihek v ozadju ne preskoči na konec)

const dolzina = (pts) => {
  let l = 0;
  for (let i = 1; i < pts.length; i++)
    l += Math.hypot(pts[i][0] - pts[i - 1][0], pts[i][1] - pts[i - 1][1]);
  return l;
};
// Začetni del lomljenke do deleža f njene dolžine (ravna črta in lik se rišeta postopno, ne naenkrat).
export function delPoti(pts, f) {
  if (f >= 1 || pts.length < 2) return pts;
  let ostane = Math.max(0, f) * dolzina(pts);
  const out = [pts[0]];
  for (let i = 1; i < pts.length; i++) {
    const [a, b] = [pts[i - 1], pts[i]];
    const l = Math.hypot(b[0] - a[0], b[1] - a[1]);
    if (l >= ostane) {
      const k = l ? ostane / l : 0;
      out.push([a[0] + (b[0] - a[0]) * k, a[1] + (b[1] - a[1]) * k, b[2]]);
      return out;
    }
    ostane -= l;
    out.push(b);
  }
  return out;
}

// Časovnica: za vsako potezo začetek in trajanje (ms pri hitrosti 1); skupaj = konec zadnje.
export function casovnica(poteze) {
  let t = 0;
  const deli = poteze.map((s) => {
    const n = s.r ? Math.ceil(dolzina(s.pts) / RAVNA_TOCKA) : s.pts.length;
    const d = Math.max(1, n) * TOCKA_MS;
    const del = { od: t, d };
    t += d + PREMOR_MS;
    return del;
  });
  return { deli, skupaj: deli.length ? t - PREMOR_MS : 0 };
}
export const privzetaHitrost = (skupaj) =>
  HITROSTI.find((h) => skupaj / h <= CILJ_MS) ?? HITROSTI[HITROSTI.length - 1];
// Stanje ob času t: koliko potez je cele, koliko točk ima naslednja in kolikšen delež nje je narisan.
export function stanjeOb(cas, t) {
  let cele = 0;
  while (cele < cas.deli.length && t >= cas.deli[cele].od + cas.deli[cele].d)
    cele++;
  const del = cas.deli[cele];
  const tock = del && t > del.od ? Math.ceil((t - del.od) / TOCKA_MS) : 0;
  return { cele, tock, f: tock ? (t - del.od) / del.d : 0 };
}

// Območje posnetka [x0, y0, x1, y1]: neskončna tabla okvir črnila vseh potez (lahko negativne koordinate), ne cel
// obseg (načrt, priloga F); druge strani vsa stran. Razmerje stranic platna je razmerje tega območja.
export const obmocjePosnetka = (stran) => (jeNeskoncna(stran) ? obmocjeCrnila({ ...stran, predmeti: [] }) : [0, 0, ...mereStrani(stran)]);
// Največ slikovnih točk platna (in vsake od treh plasti): dolga ozka tabla (npr. 800 × 32000) bi sicer zasedla več sto
// MB; merilo se tedaj zmanjša (platno je na zaslonu raztegnjeno na svojo širino).
export const POSNETEK_TOCK = 4_000_000;
// Predvajalnik na platnu (širina v točkah CSS). Vrne { igraj, ustavi, znova, hitrost, unici }; obStanju(igra, konec).
// celePoteze (e-papir): poteza se pokaže šele cela in platno se nariše le, ko pride nova (e-papir ob vsakem izrisu utripa).
export function ustvariPredvajalnik(
  platno,
  stran,
  { sirina, obStanju = () => {}, celePoteze = false },
) {
  const dpr = Math.min(2, devicePixelRatio || 1);
  // funkcija 30: velikost in lega strani; neskončna tabla: okvir črnila (obmocjePosnetka)
  const [W, H] = mereStrani(stran), nesk = jeNeskoncna(stran);
  const [X0, Y0, X1, Y1] = obmocjePosnetka(stran), RW = X1 - X0, RH = Y1 - Y0;
  const k = sirina / RW;
  // slikovne točke platna na točko strani: širina × dpr, a največ POSNETEK_TOCK točk platna (zmanjšano merilo)
  const kMax = Math.sqrt(POSNETEK_TOCK / (RW * RH)), manjse = k * dpr > kMax;
  const kp = manjse ? kMax : k * dpr;
  platno.style.width = `${sirina}px`;
  platno.style.height = ""; // višina po razmerju strani, tudi ko se okno pozneje zoži
  platno.style.aspectRatio = `${RW} / ${RH}`;
  platno.width = manjse ? Math.max(1, Math.floor(RW * kp)) : Math.round(sirina * dpr);
  platno.height = manjse ? Math.max(1, Math.floor(RH * kp)) : Math.round(RH * k * dpr);
  const c = platno.getContext("2d");
  // narisane cele poteze v dveh plasteh (označevalnik pod črnilom, kot na strani), da vsaka slika ne riše vseh znova
  const plast = () => {
    const p = document.createElement("canvas");
    p.width = platno.width;
    p.height = platno.height;
    return p;
  };
  // trak (funkcija 3) nad črnilom kot v urejevalniku, vedno zaprt
  const plasti = { ozn: plast(), crn: plast(), trak: plast() };
  const lw = 1 / kp;
  const cas = casovnica(stran.poteze);
  let hitrost = privzetaHitrost(cas.skupaj);
  let t = 0;
  let narisane = 0;
  let igra = false;
  let okvir = 0;
  let prej = 0;
  let zadnjeCele = -1;
  const vPlast = (s) => plasti[s.o === "oznacevalec" ? "ozn" : s.o === "trak" ? "trak" : "crn"];
  const naStran = (x) => {
    x.setTransform(kp, 0, 0, kp, -X0 * kp, -Y0 * kp);
    x.beginPath();
    x.rect(X0, Y0, RW, RH);
    x.clip();
  };
  const pobrisi = () => {
    for (const p of Object.values(plasti))
      p.getContext("2d").clearRect(0, 0, p.width, p.height);
    narisane = 0;
    zadnjeCele = -1;
  };
  const izrisi = () => {
    const { cele, tock, f } = stanjeOb(cas, t);
    if (cele < narisane) pobrisi();
    if (celePoteze && cele === zadnjeCele) return;
    zadnjeCele = cele;
    for (; narisane < cele; narisane++) {
      const s = stran.poteze[narisane];
      const x = vPlast(s).getContext("2d");
      x.save();
      naStran(x);
      risiPotezo(x, { ...s, _odkrit: undefined });
      x.restore();
    }
    const s = stran.poteze[cele];
    const delna =
      s && tock > 0 && !celePoteze
        ? {
            ...s,
            pts: s.r ? delPoti(s.pts, f) : s.pts.slice(0, tock),
            _pot: undefined,
            _odkrit: undefined,
          }
        : null; // brez shranjene poti cele
    c.save();
    c.setTransform(kp, 0, 0, kp, -X0 * kp, -Y0 * kp);
    risiPapir(c, stran.predloga, lw, null, [W, H], nesk ? [X0, Y0, X1, Y1] : null);
    c.setTransform(1, 0, 0, 1, 0, 0);
    for (const ime of ["ozn", "crn", "trak"]) {
      c.drawImage(plasti[ime], 0, 0);
      if (delna && vPlast(delna) === plasti[ime]) {
        c.save();
        naStran(c);
        risiPotezo(c, delna);
        c.restore();
        c.setTransform(1, 0, 0, 1, 0, 0);
      }
    }
    c.restore();
  };
  const korak = (zdaj) => {
    t = Math.min(
      cas.skupaj,
      t + Math.min(MAX_KORAK_MS, Math.max(0, zdaj - prej)) * hitrost,
    );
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
      for (const p of [...Object.values(plasti), platno]) p.width = p.height = 0;
    },
  };
  pobrisi();
  izrisi();
  return api;
}

// Okence »Posnetek pisanja«: platno, igraj/ustavi, znova, do konca, hitrost.
export function htmlPosnetka(i, { esc, t, icon, hitrost }) {
  return `<h2>${esc(t("zv.replay.title", { i: i + 1 }))}</h2>
    <div class="zv-posnetek-oder"><canvas class="zv-posnetek-platno" role="img" aria-label="${esc(t("zv.replay.canvas", { i: i + 1 }))}"></canvas></div>
    <div class="zv-posnetek-gumbi">
      <button type="button" class="zv-gumb" data-pn-igraj aria-label="${esc(t("zv.replay.play"))}" title="${esc(t("zv.replay.play"))}"><span class="zv-pn-igraj">${icon("play")}</span><span class="zv-pn-ustavi">${icon("pause")}</span></button>
      <button type="button" class="zv-gumb" data-pn-znova aria-label="${esc(t("zv.replay.again"))}" title="${esc(t("zv.replay.again"))}">${icon("rotate-ccw")}</button>
      <button type="button" class="zv-gumb" data-pn-konec aria-label="${esc(t("zv.replay.end"))}" title="${esc(t("zv.replay.end"))}">${icon("skip-forward")}</button>
      <div class="zv-skupina" role="group" aria-label="${esc(t("zv.replay.speed"))}">${HITROSTI.map((h) => `<button type="button" class="zv-gumb zv-pn-hitrost" data-pn-hitrost="${h}" aria-pressed="${h === hitrost}">${h}×</button>`).join("")}</div>
    </div>`;
}
