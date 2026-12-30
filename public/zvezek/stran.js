// Zvezek: risalni pogon (strani, poteze, povečava in premik, pisalo in prst, radirka, »zadrži za ravno«, ravnilo,
// razveljavi in ponovi). Strani so ena pod drugo (800 × 1120 točk); kamera { x, y, s } preslika točke v zaslon.
// Dve platni velikosti zaslona: osnova (papir, predloga, shranjene poteze; ponovni izris samo vidnih strani in potez)
// in sveže (poteza, ki jo učenec ravno piše). Končana poteza se na osnovo doriše, cel izris samo ob premiku kamere,
// razveljavitvi, brisanju in označevalniku (ta je pod črnilom).
//
// Pisalo in prst (kot public/crnilo.js, ki tega dela ne izvaža; skupna pomožna funkcija je predlagana za poznejši PR):
// - ko naprava enkrat zazna pisalo, prsti 3 dni ne pišejo (isti ključ »evklid.pisalo«), ampak premikajo in povečujejo;
// - dotik dlani pred pisalom se zavrže, prst tik ob pisalu (1,5 s) se prezre;
// - brez pisala piše en prst, dva prsta premikata in povečujeta (drugi prst v prvih 250 ms potezo prekliče);
// - dvojni dotik s prstom (ko piše pisalo) zamenja pero in radirko (Safari dvojnega tapa Apple Pencila ne sporoči).
import { isScratch, scratchVictims } from "../crnilo.js";
import { urediDiagram } from "./diagram.js";
import { mereStrani, obseg, obmocjeCrnila, jeNeskoncna, okvirPredmeta, zunajTable, zadene, okvir, zgladi, polmer, razdeli, razrezi, MAX_POTEZ, zapolnljiva, odstrani } from "./poteza.js";
import { KARO, CRTE, vrstaPapirja, ravnaOblika, daljica, obRavnilu, naRavnilu, SESTILO, KOTOMER, obSestilu, rocajSestila, naKotomeru, obKotomeru } from "./oblike.js";
import { okvirIzbora, zankaPri, ROB_IZBORA, premakni, okvirPo, omejiPremik, faktor, naRocaju, vOkvirju, mestoLepljenja } from "./laso.js";
import { vIzboru } from "./oznake.js";
import { ustvariIzborPogona } from "./stran-izbor.js";
import { prvaCrta } from "./zravnaj.js";
import { ustvariPripomocke } from "./stran-pripomocki.js";
import { ustvariCrkovanje } from "./stran-crkovanje.js";
import { ustvariRazpored } from "./stran-neskoncna.js";
import { epapir, risiStran, risiPapir, risiPotezo, jePapirTemen, pozabiPot, LOD, slikaCrnila, narisiSlikoCrnila, sprostiSlike, risiObriseKosov } from "./stran-risanje.js";
export { pozabiPot, nastaviEpapir, jeEpapir, BARVE_PAPIRJA, nastaviPapir, jePapirTemen, papirZdaj, crniloNaTemnem, risiPotezo, risiPapir, risiStran, narisiSlicico, narisiIzrez, LOD, slikaCrnila, sprostiSlike, SLICICA_POTEZ } from "./stran-risanje.js";

const PEN_KEY = "evklid.pisalo";
const PEN_DAYS = 3;
const DRZI_MS = 480; // »zadrži za ravno«
const DRGNI = 60; // radirka zbriše graf Evklida, ko po njem podrgne toliko točk strani (3 kvadratki)
const DOTIK_TOCKE = 12; // dotik na grafu zadene posebno točko do toliko zaslonskih točk stran (ideja 7)
export function pisaloZnano() {
  try {
    return Date.now() - Number(localStorage.getItem(PEN_KEY)) < PEN_DAYS * 864e5;
  } catch {
    return false;
  }
}
// Samo pisalo (ideja 18): učenčeva izbira na tej napravi. »samo«: prst nikoli ne piše (tudi preden naprava zazna
// pisalo), »prst«: prst vedno piše (dlan tik ob pisalu se še vedno prezre); brez izbire velja samodejno (zgoraj).
const NACIN_KEY = "evklid.pisalo.nacin";
const nacinPisala = () => {
  try {
    const n = localStorage.getItem(NACIN_KEY);
    return n === "samo" || n === "prst" ? n : "";
  } catch {
    return "";
  }
};
const zacetnoSamoPisalo = () => (nacinPisala() === "samo" ? true : nacinPisala() === "prst" ? false : pisaloZnano());
const zabeleziPisalo = () => {
  try {
    localStorage.setItem(PEN_KEY, String(Date.now()));
  } catch {}
};
// graf, namig (ideja 3), tabela (ideja 8), naloga (ideja 12) in foto (ideja 13) so okvirji z levim zgornjim kotom (x, y);
// ostali so vrstica s sredino na y (tudi izvoz v PDF, public/zvezek/tisk.js)
export const okvirni = (p) => p.vrsta === "graf" || p.vrsta === "namig" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja";

// oder: element, ki ga pogon napolni s platni. strani: [{ id, predloga, razlicica, poteze, predmeti }] (poteze s pts).
// nastavitve(): { orodje: "pero" | "oznacevalec" | "radirka" | "laso", barva, debelina }.
// Živi predmeti Evklida (public/zvezek/evklid.js) so elementi v plasti nad osnovo; pogon jih postavlja ob vsakem izrisu,
// ustvari jih ustvariPredmet(p) → element. Laso: obIzbor({ i, poteze, okvir }) ob izboru, obPredmet(i, p) ob dotiku
// predmeta, obKamera() ob vsakem premiku ali povečavi (okence izbora sledi zapisu).
// Kotomer (ideja 11): polkrog v točkah sveta (polmer KOTOMER.r), središče na (m, m) slike; zunanja skala od desne
// (0°) proti levi, notranja obratno, kot na šolskem kotomeru. Velikost na zaslonu določi postaviKotomer.
const ROB_KOTOMERA = 8;
function svgKotomera() {
  const R = KOTOMER.r, m = R + ROB_KOTOMERA;
  let crte = "", st = "";
  for (let d = 0; d <= 180; d++) {
    const a = (d * Math.PI) / 180, c = Math.cos(a), s = -Math.sin(a);
    const l = d % 10 === 0 ? 12 : d % 5 === 0 ? 8 : 4;
    crte += `M${(m + R * c).toFixed(2)} ${(m + R * s).toFixed(2)}L${(m + (R - l) * c).toFixed(2)} ${(m + (R - l) * s).toFixed(2)}`;
    if (d % 10 === 0) {
      const z = (r, t, k) => `<text x="${(m + r * c).toFixed(2)}" y="${(m + r * s).toFixed(2)}" class="${k}">${t}</text>`;
      st += z(R - 19, d, "zv-k-zunaj") + z(R - 30, 180 - d, "zv-k-znotraj");
    }
  }
  return `<svg viewBox="0 0 ${2 * m} ${m + ROB_KOTOMERA}" aria-hidden="true">
    <path class="zv-k-telo" d="M${m - R} ${m}A${R} ${R} 0 0 1 ${m + R} ${m}Z"/>
    <path class="zv-k-crte" d="${crte}M${m - R} ${m}H${m + R}M${m} ${m}V${m - 10}"/>
    <circle class="zv-k-sredisce" cx="${m}" cy="${m}" r="2"/>${st}
  </svg><span class="zv-k-kot" hidden></span>`;
}

// Radirka (funkcija 2): polmer v slikovnih točkah zaslona za majhno, srednjo (prej edina) in veliko.
export const RADIRKA_PX = [5, 9, 18];

// Odložišče lasa (kopiraj, izreži, prilepi; funkcija 1): poteze s pts, okvir izvirnika. Ostane, dokler je stran odprta
// (tudi v drugem zvezku), ne gre na strežnik.
let odlozisce = null;
export const imaOdlozisce = () => !!odlozisce?.poteze.length;

export function ustvariPogon(oder, { strani, samoBranje = false, nastavitve, obSpremembi = () => {}, obStrani = () => {}, obZgodovini = () => {}, obDvojniDotik = () => {}, ustvariPredmet = null, obIzbor = () => {}, obPredmet = () => {}, obDotikGrafa = () => false, obKamera = () => {}, obPokaziPredmete = () => {}, obPrazenDotik = () => {}, obTrak = () => {}, obPlast = () => {}, obKretnjaZgodovine = () => {}, obRadirkaOzn = () => {}, obMejaTable = () => {} }) {
  // Deli pogona so v svojih modulih (stran-*.js, razdelitev velikih datotek): stanje pogona dobijo prek ur (getterji in
  // setterji, vedno trenutna vrednost), zato se obnašajo enako kot prej znotraj te funkcije.
  const ur = {
    get aktivna() { return aktivna; }, set aktivna(v) { aktivna = v; }, get decVejica() { return decVejica; },
    get izbor() { return izbor; }, set izbor(v) { izbor = v; }, get kam() { return kam; }, get kazalci() { return kazalci; },
    get kotomer() { return kotomer; }, get kotomerEl() { return kotomerEl; }, get naKaru() { return naKaru; }, get narisi() { return narisi; },
    get obIzbor() { return obIzbor; }, get obPrazenDotik() { return obPrazenDotik; }, get obPredmet() { return obPredmet; },
    get obSpremembi() { return obSpremembi; }, get ox() { return ox; }, get oy() { return oy; }, get predmetPri() { return predmetPri; },
    get ravnilo() { return ravnilo; }, get ravniloEl() { return ravniloEl; }, get ravniloVlek() { return ravniloVlek; }, get risiSvezo() { return risiSvezo; },
    get ROB_KOTOMERA() { return ROB_KOTOMERA; }, get sestilo() { return sestilo; }, get sestiloEl() { return sestiloEl; },
    get sredinaKretnje() { return sredinaKretnje; }, get strani() { return strani; }, get stranPri() { return stranPri; }, get vSvet() { return vSvet; },
    get zapisi() { return zapisi; }, get skrita() { return skrita; }, get pokaziSvincnik() { return pokaziSvincnik; },
    get oder() { return oder; }, get mere() { return mere; }, get prilegaj() { return prilegaj; }, get omeji() { return omeji; }, get zrasti() { return zrasti; }, get narisiKmalu() { return narisiKmalu; }, get velikost() { return velikost; }, get postaviRavnilo() { return postaviRavnilo; }, get vw() { return vw; }, get vh() { return vh; }, get cs() { return cs; }, get transformacija() { return transformacija; },
  };
  const { koncajLaso, koncajVlek, zamenjajIzbor, dodajIzbor, prekliciVlek, pocistiIzbor, izborZravnaj } = ustvariIzborPogona(ur);
  const { premakniRavnilo, koti, postaviRavnilo, pokaziKot } = ustvariPripomocke(ur);
  const crk = ustvariCrkovanje(ur); // Preveri črkovanje (ideja 48): oznake le na zaslonu
  // razpored strani (funkcija 30) in neskončna tabla: obseg strani v svetu
  const { mere, razpored, ob, vrh, pozabiRazpored, sirinaVseh, veliki, sirinaPrileganja, najmanjPovecava, oy, ox, stranNaY, stranPri, visina, mejePremika, poSpremembiObsega, zrasti, okvirPotez, okvirPredmetov, poSpremembiStrani, omejiPovecavo, premakniPogled, povecaj, pokaziCelo } = ustvariRazpored(ur);
  oder.classList.add("zv-oder");
  oder.innerHTML = `<canvas class="zv-osnova" aria-hidden="true"></canvas><div class="zv-predmeti"></div><canvas class="zv-sveze" aria-hidden="true"></canvas><div class="zv-ravnilo" hidden></div><div class="zv-sestilo" hidden></div><div class="zv-kotomer" hidden></div>`;
  const [osnova, sveze] = oder.querySelectorAll("canvas");
  const ravniloEl = oder.querySelector(".zv-ravnilo");
  const sestiloEl = oder.querySelector(".zv-sestilo");
  const kotomerEl = oder.querySelector(".zv-kotomer");
  kotomerEl.innerHTML = svgKotomera();
  const plastPredmetov = oder.querySelector(".zv-predmeti");
  const elementi = new Map(); // predmet → element
  let izbor = null; // { i, poteze, okvir }
  const co = osnova.getContext("2d");
  const cs = sveze.getContext("2d");
  let dpr = Math.min(3, devicePixelRatio || 1);
  let vw = 0, vh = 0;
  const kam = { x: 0, y: 0, s: 1 };
  let prilegaj = 1; // povečava »cela širina strani«
  const slikeLod = new Map(); // raven podrobnosti: stran → slika črnila (slikaCrnila)
  let tekoca = -1;
  for (const s of strani) {
    for (const p of s.poteze) p.okvir ||= okvir(p.pts);
    s.predmeti ||= [];
  }

  // --- kamera ---
  const vSvet = (sx, sy) => [sx / kam.s + kam.x, sy / kam.s + kam.y];
  const tockaDogodka = (e) => {
    const r = oder.getBoundingClientRect();
    return [e.clientX - r.left, e.clientY - r.top];
  };
  let predstavitev = -1; // predstavitev (ideja 42): stran, prilegana zaslonu (kamera se ne omejuje)
  let predPredstavitvijo = null; // povečava pred predstavitvijo (glede na prilegaj), vrne se ob koncu
  function omeji() {
    if (predstavitev >= 0) return void predstavi_(predstavitev);
    kam.s = Math.max(najmanjPovecava(), Math.min(6, kam.s));
    const ws = vw / kam.s, hs = vh / kam.s, W = sirinaVseh();
    kam.x = ws >= W ? -(ws - W) / 2 : Math.max(-ws * 0.4, Math.min(W - ws * 0.6, kam.x));
    kam.y = Math.max(-hs * 0.5, Math.min(visina() - hs * 0.5, kam.y));
  }
  // cela stran i na zaslonu, na sredini (brez meje povečave: pokončna stran na ležečem zaslonu); neskončna tabla:
  // okvir črnila (vsaj kot ležeča stran A4, načrt, priloga F), ne ves obseg
  function predstavi_(i) {
    if (i >= strani.length) i = predstavitev = strani.length - 1; // stran izbrisana med predstavitvijo
    const [X0, Y0, X1, Y1] = jeNeskoncna(strani[i]) ? obmocjeCrnila(strani[i], { rob: 60, min: [1120, 800] }) : ob(i), W = X1 - X0, H = Y1 - Y0;
    kam.s = Math.min(vw / W, vh / H) * 0.97;
    kam.x = ox(i) + X0 - (vw / kam.s - W) / 2;
    kam.y = oy(i) + Y0 - (vh / kam.s - H) / 2;
  }
  function velikost() {
    const r = oder.getBoundingClientRect();
    const sredina = vw ? vSvet(vw / 2, vh / 2) : null;
    vw = Math.max(1, r.width);
    vh = Math.max(1, r.height);
    dpr = Math.min(3, devicePixelRatio || 1);
    for (const c of [osnova, sveze]) {
      c.width = Math.round(vw * dpr);
      c.height = Math.round(vh * dpr);
    }
    const rob = vw < 600 ? 8 : 24;
    const prej = prilegaj;
    prilegaj = Math.min(1.5, (vw - 2 * rob) / sirinaPrileganja());
    if (!sredina && veliki(strani[0])) {
      // tabla (ideja 44) in neskončna tabla: odpre se na sredini (obsega) s povečavo strani A4 na tem zaslonu (pisava
      // enako velika), ne cela
      const [X0, Y0, X1, Y1] = ob(0);
      kam.s = prilegaj;
      kam.x = ox(0) + (X0 + X1 - vw / kam.s) / 2;
      kam.y = oy(0) + (Y0 + Y1 - vh / kam.s) / 2;
    } else if (!sredina) {
      kam.s = prilegaj;
      kam.x = -(vw / kam.s - sirinaVseh()) / 2;
      kam.y = -rob / kam.s;
    } else {
      kam.s *= prilegaj / prej;
      kam.x = sredina[0] - vw / 2 / kam.s;
      kam.y = sredina[1] - vh / 2 / kam.s;
    }
    omeji();
    narisi();
  }
  let rafId = 0;
  const narisiKmalu = () => {
    if (!rafId) rafId = requestAnimationFrame(() => ((rafId = 0), narisi()));
  };
  const transformacija = (c, i = 0) => c.setTransform(dpr * kam.s, 0, 0, dpr * kam.s, (ox(i) - kam.x) * kam.s * dpr, (oy(i) - kam.y) * kam.s * dpr);
  function narisi() {
    // obseg neskončne table je spremenil kdo drug (shramba.js pokrijVsebino): pogled ostane na tekoči strani
    const zdaj = razpored().nesk.find(([i, o]) => strani[i]?.ob !== o);
    if (zdaj) poSpremembiObsega(Math.max(0, Math.min(strani.length - 1, tekoca)));
    co.setTransform(1, 0, 0, 1, 0, 0);
    co.clearRect(0, 0, osnova.width, osnova.height);
    const [x0, y0] = vSvet(0, 0);
    const [x1, y1] = vSvet(vw, vh);
    const lw = 1 / kam.s;
    let lod = false;
    for (let i = Math.max(0, stranNaY(y0)); i < strani.length && vrh(i) <= y1; i++) {
      const [X0, Y0, X1, Y1] = ob(i), W = X1 - X0, H = Y1 - Y0, x = ox(i), y = oy(i);
      transformacija(co, i);
      // senca pod stranjo
      // na e-papirju namesto sence tanek črn rob
      co.fillStyle = epapir ? "#000" : "rgba(15, 23, 42, 0.10)";
      if (epapir) co.fillRect(X0 - lw, Y0 - lw, W + 2 * lw, H + 2 * lw);
      else co.fillRect(X0 + 2 * lw, Y0 + 3 * lw, W, H);
      // Ena (pri dpr ≥ 2 dve) slikovni točki naprave; liha širina gre na sredino točke (+0,5).
      const k = kam.s * dpr;
      const sir = Math.max(1, Math.round(dpr * 0.75));
      const pol = sir % 2 ? 0.5 : 0;
      const px = (u) => (Math.round((u + x - kam.x) * k - pol) + pol) / k - x + kam.x;
      const py = (v) => (Math.round((v + y - kam.y) * k - pol) + pol) / k - y + kam.y;
      const okno = { x0: x0 - x, x1: x1 - x, y0: y0 - y, y1: y1 - y, px, py, lwMreza: sir / k, dp: 1 / k, pol, skrij: brezSvincnika ? skrita : null };
      // neskončna tabla od daleč: črnilo iz predizrisane slike (raven podrobnosti, LOD; s skrito plastjo svinčnika,
      // ideja 49, poteza za potezo, ker slika riše vse črnilo)
      const st = strani[i];
      // (le dovolj ostra slika: povečava zaslona k največ LOD.ostrina × merilo slike)
      const L = jeNeskoncna(st) && !brezSvincnika && kam.s < LOD.povecava && st.poteze.length >= LOD.potez ? slikaCrnila(slikeLod, st, k) : null;
      if (L) {
        risiPapir(co, st.predloga, lw, okno, mereStrani(st), [X0, Y0, X1, Y1]);
        // le vidni del slike; slika pokriva območje črnila L.ob
        narisiSlikoCrnila(co, L, okno);
        lod = true;
      } else risiStran(co, st, lw, okno);
      risiObriseKosov(co, st, okno); // tabla iz kosov: nenaloženi kosi (zvezek-kosi.js)
      // neskončna tabla: viden rob na vseh štirih straneh (raste s tablo; načrt, odločitev 4A)
      if (!epapir && jeNeskoncna(strani[i])) {
        co.strokeStyle = jePapirTemen() ? "rgba(226, 232, 240, 0.45)" : "rgba(15, 23, 42, 0.28)";
        co.lineWidth = lw;
        co.strokeRect(X0, Y0, W, H);
      }
    }
    risiSvezo();
    postaviRavnilo();
    postaviPredmete();
    obKamera();
    oder.dataset.kamera = `${kam.x.toFixed(2)},${kam.y.toFixed(2)},${kam.s.toFixed(4)}`; // za preizkuse in iskanje napak
    if (lod) oder.dataset.lod = "1";
    else delete oder.dataset.lod;
    // spet blizu: slike črnila niso več potrebne (pomnilnik)
    if (kam.s >= LOD.povecava && slikeLod.size) sprostiSlike(slikeLod);
    oder.dataset.lodSlik = String(slikeLod.size); // za preizkuse
    const t = Math.max(0, Math.min(strani.length - 1, stranNaY(vSvet(vw / 2, vh / 2)[1])));
    // izhodišče (točka 0, 0) tekoče strani v svetu: na neskončni tabli zamaknjeno za obseg (za preizkuse)
    oder.dataset.izhodisce = `${ox(t)},${oy(t)}`;
    if (t !== tekoca) {
      tekoca = t;
      obStrani(t);
    }
  }
  function dorisi(i, s) {
    transformacija(co, i);
    co.save();
    co.beginPath();
    const [X0, Y0, X1, Y1] = ob(i);
    co.rect(X0, Y0, X1 - X0, Y1 - Y0);
    co.clip();
    risiPotezo(co, s);
    co.restore();
  }
  function risiSvezo() {
    cs.setTransform(1, 0, 0, 1, 0, 0);
    cs.clearRect(0, 0, sveze.width, sveze.height);
    if (izbor && strani[izbor.i]) risiIzbor();
    crk.risiCrkovanje();
    if (aktivna?.radirka && aktivna.zadnjaRadirka) {
      // krog radirke (njena velikost) pod pisalom
      const [x, y] = aktivna.zadnjaRadirka;
      transformacija(cs, aktivna.i);
      cs.save();
      cs.lineWidth = 1.2 / kam.s;
      // radirka samo za označevalnik: črtkan rob (viden tudi na e-papirju, kjer ni barv)
      if (aktivna.ozn) cs.setLineDash([4 / kam.s, 3 / kam.s]);
      cs.strokeStyle = jePapirTemen() ? "rgba(226, 232, 240, 0.7)" : "rgba(15, 23, 42, 0.55)";
      // radirka samo za označevalnik (funkcija 29): rumenkasto polnilo
      cs.fillStyle = aktivna.ozn ? "rgba(250, 204, 21, 0.3)" : jePapirTemen() ? "rgba(255, 255, 255, 0.12)" : "rgba(255, 255, 255, 0.35)";
      cs.beginPath();
      cs.arc(x, y, (aktivna.rZaslon ?? RADIRKA_PX[1]) / kam.s, 0, 2 * Math.PI);
      cs.fill();
      cs.stroke();
      cs.restore();
    }
    if (povecava && strani[povecava.i]) risiPovecavo();
    if (!aktivna || aktivna.radirka || aktivna.vlek) return;
    if (aktivna.laso) return risiLaso(aktivna);
    if (!aktivna.s.pts.length) return;
    transformacija(cs, aktivna.i);
    delete aktivna.s._pot;
    risiPotezo(cs, aktivna.s);
  }
  // Okno za povečavo (funkcija 17): okvir na strani, kamor gre zapis iz okna (modri pravokotnik, rahlo obarvan).
  let povecava = null; // { i, x, y, w, h } v točkah strani
  let povecavaDotik = null; // (i, x, y): kratek dotik strani, ko je okno odprto, postavi okvir
  function risiPovecavo() {
    const b = povecava;
    transformacija(cs, b.i);
    cs.save();
    cs.fillStyle = "rgba(37, 99, 235, 0.06)";
    cs.fillRect(b.x, b.y, b.w, b.h);
    cs.lineWidth = 1.5 / kam.s;
    cs.strokeStyle = "rgba(37, 99, 235, 0.8)";
    cs.strokeRect(b.x, b.y, b.w, b.h);
    cs.restore();
  }
  // Laso: črtkana sled; izbor: izbrane poteze poudarjene in črtkan okvir okoli njih.
  function risiLaso(a) {
    if (a.pts.length < 2) return;
    transformacija(cs, a.i);
    cs.save();
    cs.setLineDash([6 / kam.s, 5 / kam.s]);
    cs.lineWidth = 1.6 / kam.s;
    cs.strokeStyle = "#1E7F4F";
    cs.fillStyle = "rgba(30, 127, 79, 0.06)";
    cs.beginPath();
    a.pts.forEach(([x, y], k) => (k ? cs.lineTo(x, y) : cs.moveTo(x, y)));
    cs.closePath();
    cs.fill();
    cs.stroke();
    cs.restore();
  }
  function risiIzbor() {
    transformacija(cs, izbor.i);
    const v = aktivna?.vlek?.v;
    // med vlekom: poteze na novem mestu (na osnovi so skrite) in okvir po premiku
    if (v) for (const s of premakni(izbor.poteze, v)) risiPotezo(cs, s);
    const b = v ? okvirPo(izbor.okvir, v) : izbor.okvir;
    const r = ROB_IZBORA;
    cs.save();
    cs.fillStyle = "rgba(30, 127, 79, 0.08)";
    cs.fillRect(b.x0 - r, b.y0 - r, b.w + 2 * r, b.h + 2 * r);
    cs.setLineDash([6 / kam.s, 5 / kam.s]);
    cs.lineWidth = 1.6 / kam.s;
    cs.strokeStyle = "#1E7F4F";
    cs.strokeRect(b.x0 - r, b.y0 - r, b.w + 2 * r, b.h + 2 * r);
    // ročaj za povečavo v spodnjem desnem kotu
    if (!samoBranje) {
      cs.setLineDash([]);
      cs.fillStyle = "#fff";
      cs.beginPath();
      cs.arc(b.x1 + r, b.y1 + r, 7 / kam.s, 0, 2 * Math.PI);
      cs.fill();
      cs.stroke();
    }
    cs.restore();
  }

  // --- živi predmeti (plast elementov nad osnovo) ---
  function postaviPredmete() {
    if (!ustvariPredmet) return;
    const [x0, y0] = vSvet(0, 0);
    const [x1, y1] = vSvet(vw, vh);
    const videni = new Set();
    strani.forEach((st, i) => {
      const vrh = oy(i), levo = ox(i), nesk = jeNeskoncna(st);
      for (const p of st.predmeti || []) {
        videni.add(p);
        let el = elementi.get(p);
        // zapis po kvadratkih (evklid.js izrisiRacun): vse njegove vrstice (dataset.vrh, vis)
        const vis = p.vrsta === "racun" ? Number(el?.dataset.vis) || 0 : 0;
        // namig: skrit element nima višine, zato velikodušna ocena (do 8 vrstic)
        // natisnjen zapis (funkcija 31): višina izrisa (sistem v več vrsticah), sicer ena vrstica KaTeX
        const h = p.vrsta === "graf" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja" ? p.h : p.vrsta === "namig" ? el?.offsetHeight || (p.v || 24) * 10 : p.vrsta === "tisk" ? el?.offsetHeight || p.v * 1.3 : vis || (p.v || 24) * 2.1;
        const top = vrh + (okvirni(p) ? p.y : vis ? Number(el.dataset.vrh) : p.y - h / 2);
        // neskončna tabla je tudi široka: predmet daleč levo ali desno od pogleda ni viden (širina: p.w, izris ali ocena)
        const w = nesk ? p.w || el?.offsetWidth || 800 : 0;
        const vidno = top + h >= y0 - 50 && top <= y1 + 50 && (!nesk || (levo + p.x + w >= x0 - 50 && levo + p.x - (okvirni(p) ? 0 : 50) <= x1 + 50));
        // Element (in izris grafa) nastane šele, ko je predmet blizu vidnega dela (pomnilnik platen na iPadu).
        if (!el && !vidno) continue;
        if (!el) {
          el = ustvariPredmet(p);
          el.classList.add("zv-predmet");
          el.dataset.vrsta = p.vrsta;
          elementi.set(p, el);
          plastPredmetov.append(el);
        }
        el.hidden = !vidno;
        if (!vidno) continue;
        const sx = (levo + p.x - kam.x) * kam.s;
        const sy = (vrh + p.y - kam.y) * kam.s;
        el.style.transform = `translate(${sx.toFixed(2)}px, ${sy.toFixed(2)}px) scale(${kam.s.toFixed(4)})${okvirni(p) ? "" : " translateY(-50%)"}`;
      }
    });
    for (const [p, el] of elementi) if (!videni.has(p)) (el.remove(), elementi.delete(p));
  }
  // Plasti (ideja 49): pomožne črte s svinčnikom (pero k: 2) skrite: ne vidijo se in jih radirka, čečka, krog in laso
  // ne zadenejo; nova poteza s svinčnikom jih spet pokaže (učenec ne piše na nevidno plast)
  let brezSvincnika = false;
  const skrita = (s) => brezSvincnika && s.o === "pero" && s.k === 2;
  // Nova ali spremenjena poteza s svinčnikom (pisanje, prilepi, element, okno povečave, razveljavi, ponovi) pokaže
  // skrito plast, da se nič ne zgodi nevidno (ideja 49). Vrne true, ko je plast pokazala.
  const pokaziSvincnik = (poteze) => {
    if (!brezSvincnika || !poteze.some((s) => s?.o === "pero" && s.k === 2)) return false;
    brezSvincnika = false;
    obPlast(false);
    return true;
  };
  let skrito = false; // Evklidovi zapisi skriti: ne vidijo se in jih radirka ter laso ne zadeneta
  // Ali je točka (x, y) strani v predmetu p (z robom rob točk strani). tesno (radirka): pri računu samo pas znakov
  // (≈ 0,8 velikosti pisave KaTeX), da radirka ob zapisu v vrstici nad ali pod rezultatom tega ne zbriše.
  // okvirni(p): modul zgoraj
  function vPredmetu(p, x, y, rob, { tesno = false } = {}) {
    if (skrito && p.vrsta !== "tisk") return false;
    const el = elementi.get(p);
    const w = okvirni(p) ? p.w : (el?.offsetWidth || 80);
    // rezultat je v pisavi roke 1,32-krat večji od p.v (zvezek.css)
    // zapis po kvadratkih (evklid.js izrisiRacun): vidni pas vrstice kara; radirka malo ožje, laso malo širše
    const vis = p.vrsta === "racun" ? Number(el?.dataset.vis) || 0 : 0;
    if (vis) {
      // rob po višini ene vrstice (ne vseh vrstic prelomljenega zapisa)
      const ch = Number(el.dataset.ch) || vis;
      const u = tesno ? -0.1 * ch : 0.25 * ch;
      const top = Number(el.dataset.vrh) - u;
      return x >= p.x - rob && x <= p.x + w + rob && y >= top - rob && y <= top + vis + 2 * u + rob;
    }
    const h = p.vrsta === "graf" || p.vrsta === "tabela" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja" ? p.h : p.vrsta === "namig" ? el?.offsetHeight || (p.v || 24) * 4 : p.vrsta === "oznaka" || p.vrsta === "povezava" ? p.v : p.vrsta === "tisk" ? (el?.offsetHeight || p.v * 1.3) * (tesno ? 0.85 : 1) : (p.v || 24) * (tesno ? 1.05 : 2.1);
    const top = okvirni(p) ? p.y : p.y - h / 2;
    return x >= p.x - rob && x <= p.x + w + rob && y >= top - rob && y <= top + h + rob;
  }
  // Predmet pod točko strani i (dotik z lasom).
  function predmetPri(i, x, y) {
    const st = strani[i];
    for (let k = (st?.predmeti || []).length - 1; k >= 0; k--) if (vPredmetu(st.predmeti[k], x, y, 8)) return st.predmeti[k];
    return null;
  }

  // --- zgodovina (razveljavi / ponovi) ---
  function razveljavi() {
    const v = zgodovina.pop();
    if (v) (naprej.push(v), uporabi(v, true));
  }
  function ponovi() {
    const v = naprej.pop();
    if (v) (zgodovina.push(v), uporabi(v, false));
  }
  const zgodovina = [];
  const naprej = [];
  function zapisi(v) {
    crk.spremembaPotez();
    zgodovina.push(v);
    if (zgodovina.length > 200) zgodovina.shift();
    naprej.length = 0;
    obZgodovini();
  }
  function uporabi(v, nazaj) {
    crk.spremembaPotez();
    prekliciVlek();
    const p = v.stran.poteze;
    const q = v.stran.predmeti;
    // zamenjane [stara, nova]: premik, povečava, barva izbora (poteza ostane na svojem mestu v vrstnem redu)
    for (const [stara, nova] of v.zamenjane || []) {
      const k = p.indexOf(nazaj ? nova : stara);
      if (k >= 0) p[k] = nazaj ? stara : nova;
    }
    if (nazaj) {
      for (const s of v.dodane) odstrani(p, s); // po združitvi kosov je poteza lahko že zbrisana (ne splice(-1, 1))
      for (const [k, s] of v.odstranjene) p.splice(k, 0, s);
      for (const o of v.pDodani || []) odstrani(q, o);
      for (const [k, o] of v.pOdstranjeni || []) q.splice(k, 0, o);
    } else {
      for (const [, s] of [...v.odstranjene].reverse()) odstrani(p, s);
      if (v.dodaneNa) v.dodane.forEach((s, j) => p.splice(v.dodaneNa[j], 0, s)); // naraščajoča mesta: isti vrstni red
      else for (const s of v.dodane) p.push(s);
      for (const [, o] of [...(v.pOdstranjeni || [])].reverse()) odstrani(q, o);
      for (const o of v.pDodani || []) q.push(o);
    }
    // skriti Evklidovi zapisi: ob spremembi predmeta (razveljavi, ponovi) se pokažejo, da se nič ne zgodi nevidno
    if (skrito && [...(v.pDodani || []), ...(v.pOdstranjeni || []).map(([, o]) => o)].some((o) => o.vrsta !== "tisk")) obPokaziPredmete();
    pokaziSvincnik([...v.dodane, ...v.odstranjene.map(([, s]) => s), ...(v.zamenjane || []).flat()]);
    pocistiIzbor();
    narisi();
    obSpremembi(v.stran);
    obZgodovini();
  }

  // --- vnos ---
  let nacin = nacinPisala();
  let penOnly = zacetnoSamoPisalo();
  let penZapisan = -Infinity;
  let lastPen = -Infinity;
  const kazalci = new Map(); // id → { x, y, tip }
  // Dotik z več prsti (funkcija 6 iz seznama 50): kratek dotik z dvema prstoma razveljavi, s tremi ponovi.
  // { t0, max: največ prstov hkrati, premik: kak prst se je premaknil }; prekine ga pisalo ali miška.
  let niz = null;
  let kapalkaCb = null; // kapalka (funkcija 7): naslednji dotik vzame barvo
  const NIZ_MS = 400, NIZ_PREMIK = 20, NIZ_RAZMIK = 12, NIZ_SKUPAJ = 150, NIZ_PO_PISALU = 600;
  let penGor = -Infinity; // zadnji dvig pisala (dlan po dolgi potezi pride šele po njem)
  const razmikPrstov = () => {
    const [a, b] = [...kazalci.values()].filter((k) => k.tip === "touch");
    return a && b ? Math.hypot(a.x - b.x, a.y - b.y) : 0;
  };
  const dotiki = () => [...kazalci.values()].filter((k) => k.tip === "touch").length;
  let aktivna = null; // { id, tip, i, s, surove, radirka, t0, ravna, ob, drzi, drziTocka, zbrisane }
  let kretnja = null; // { ids, prej }
  let ravnilo = null; // { x, y, kot } v točkah sveta (ne strani)
  let sestilo = null; // { x, y, r } (ideja 11)
  let kotomer = null; // { x, y, kot }
  // Premik pripomočka s prsti: cilj (ravnilo, kotomer ali šestilo), nacin »razpon« pri ročaju šestila.
  let ravniloVlek = null; // { ids, prej, surovKot, cilj, nacin, surov }
  let zadnjiDotik = null;
  const nast = () => nastavitve();
  const naKaru = (i) => vrstaPapirja(strani[i]?.predloga) === "karo";
  const lokalno = (e, i) => {
    const [x, y] = vSvet(...tockaDogodka(e));
    return [x - ox(i), y - oy(i)];
  };

  function zacniPotezo(e, tip, radirka) {
    const [wx, wy] = vSvet(...tockaDogodka(e));
    const i = stranPri(wx, wy);
    if (i < 0) return false;
    const n = nast();
    const orodje = radirka ? "radirka" : n.orodje;
    // Vlek izbora (funkcija 1), le z lasom (kot v GoodNotes; pero v izboru piše naprej): iz okvirja premakne, z ročaja
    // zunaj spodnjega desnega kota poveča ali pomanjša. Znotraj samih potez vedno premik (majhen izbor na telefonu).
    if (izbor?.i === i && orodje === "laso") {
      const [x, y] = [wx - ox(i), wy - oy(i)];
      const b = izbor.okvir;
      const tol = (tip === "touch" ? 22 : 14) / kam.s;
      const vPotezah = x >= b.x0 && x <= b.x1 && y >= b.y0 && y <= b.y1;
      const nacin = !vPotezah && naRocaju(b, x, y, tol) ? "povecaj" : vOkvirju(b, x, y, 4 / kam.s) ? "premik" : null;
      if (nacin) {
        for (const s of izbor.poteze) s._vlek = true;
        aktivna = { id: e.pointerId, tip, i, t0: performance.now(), surove: [], vlek: { nacin, poteze: izbor.poteze, zacetek: [x, y], v: { ox: b.x0, oy: b.y0, f: 1, dx: 0, dy: 0 } } };
        obIzbor(null); // okence se skrije med vlekom
        narisi();
        return true;
      }
    }
    if (orodje === "laso") {
      pocistiIzbor();
      const [x, y] = [wx - ox(i), wy - oy(i)];
      aktivna = { id: e.pointerId, tip, i, t0: performance.now(), laso: true, pts: [[x, y]], surove: [] };
      risiSvezo();
      return true;
    }
    pocistiIzbor();
    aktivna = { id: e.pointerId, tip, i, t0: performance.now(), surove: [], radirka: orodje === "radirka", zbrisane: [], zbrisaniP: [], ravna: null, ob: false };
    // Radirka (funkcija 2): velikost (slikovne točke zaslona) in ali briše le del poteze; novi kosi te poteze radirke
    // funkcija 29: ozn = briše le poteze označevalnika (črnilo, trak in Evklidov zapis ostanejo)
    if (aktivna.radirka) Object.assign(aktivna, { del: !!n.radirkaDel, ozn: !!n.radirkaOzn, rZaslon: RADIRKA_PX[n.radirkaV] ?? RADIRKA_PX[1], kosi: new Set() });
    if (!aktivna.radirka) {
      const o = orodje === "oznacevalec" ? "oznacevalec" : orodje === "trak" ? "trak" : "pero";
      aktivna.s = { o, b: o === "pero" ? n.barva : o === "trak" ? "trak" : "rumena", d: n.debelina, ...(o !== "trak" && n.sirina ? { w: n.sirina } : {}), ...(o === "pero" && n.vrsta ? { k: n.vrsta } : {}), pts: [] };
      // trak: raven pas od začetka do pisala (vodoraven, ko je skoraj vodoraven), brez glajenja in pripomočkov
      if (o === "trak") Object.assign(aktivna, { ravna: "trak" });
      aktivna.s.r = o === "trak" ? 1 : undefined;
      if (!aktivna.s.r) delete aktivna.s.r;
      // Ob ravnilu: poteza gre vzdolž roba. Ob šestilu: lok na njegovem razponu. Iz središča kotomera: poltrak pod celo
      // stopinjo.
      if (ravnilo && obRavnilu([[wx, wy]], ravnilo, 22 / kam.s)) aktivna.ob = true;
      else if (sestilo && obSestilu([[wx, wy]], sestilo, 22 / kam.s)) aktivna.ob = "sestilo";
      else if (kotomer && obKotomeru([[wx, wy]], kotomer, 22 / kam.s)) aktivna.ob = "kotomer";
    }
    dodaj(e);
    return true;
  }
  function dodaj(e) {
    const a = aktivna;
    const evs = e.getCoalescedEvents?.() || [];
    for (const ev of evs.length ? evs : [e]) {
      const [x, y] = lokalno(ev, a.i);
      if (a.vlek) {
        if (!izbor) continue; // izbor je med vlekom izginil (vlek se prekliče)
        const b = izbor.okvir, g = a.vlek;
        const m = mejePremika(a.i);
        const v = g.nacin === "povecaj" ? { ...g.v, f: faktor(b, x, y, m) } : { ...g.v, dx: x - g.zacetek[0], dy: y - g.zacetek[1] };
        g.v = omejiPremik(b, v, m);
        continue;
      }
      if (a.laso) {
        const z = a.pts[a.pts.length - 1];
        if (Math.hypot(x - z[0], y - z[1]) >= 1.5 / kam.s) a.pts.push([x, y]);
        continue;
      }
      if (a.radirka) {
        // hiter vlek: vmesne točke na razmiku manj od polmera, da radirka ne preskoči dela poteze
        const z = a.zadnjaRadirka, r = (a.rZaslon ?? RADIRKA_PX[1]) / kam.s;
        const n = z ? Math.min(200, Math.floor(Math.hypot(x - z[0], y - z[1]) / (0.8 * r))) : 0;
        for (let k = 1; k <= n; k++) brisiPri(a.i, z[0] + ((x - z[0]) * k) / (n + 1), z[1] + ((y - z[1]) * k) / (n + 1));
        brisiPri(a.i, x, y);
        continue;
      }
      const p = a.tip === "pen" ? (ev.pressure > 0 ? ev.pressure : 0.5) : 0.5;
      const zad = a.surove[a.surove.length - 1];
      if (zad && Math.hypot(x - zad[0], y - zad[1]) < 0.35 / Math.max(0.5, kam.s)) continue;
      a.surove.push([x, y, p]);
      if (a.ravna === "trak") {
        const [x0, y0] = a.surove[0];
        const vodoravno = Math.abs(y - y0) < 0.15 * Math.abs(x - x0);
        a.s.pts = [[x0, y0, 0.5], [x, vodoravno ? y0 : y, 0.5]];
      } else if (a.ravna === "daljica") {
        const [A, B] = daljica(a.s.pts[0], [x, y], { karo: naKaru(a.i) });
        a.s.pts = [[...A, 0.5], [...B, 0.5]];
      } else if (a.ravna) {
        // pravokotnik, trikotnik in krog ostanejo, kot so bili prepoznani
      } else if (a.ob && !(a.ob === "sestilo" ? sestilo : a.ob === "kotomer" ? kotomer : ravnilo)) {
        // pripomoček je med potezo izginil (izklopljen): poteza ostane, kot je bila
      } else if (a.ob) {
        const svet = a.surove.map(([u, v]) => [u + ox(a.i), v + oy(a.i)]);
        let d;
        if (a.ob === "sestilo") d = obSestilu(svet, sestilo, Infinity);
        else if (a.ob === "kotomer") {
          const k = obKotomeru(svet, kotomer, Infinity);
          d = k.pts;
          pokaziKot(k.stopinje);
        } else d = obRavnilu(svet, ravnilo, Infinity);
        a.s.r = 1;
        a.s.pts = d.map(([u, v]) => [u - ox(a.i), v - oy(a.i), 0.5]);
      } else {
        const g = a.tip === "pen" ? zgladi(a.s.pts[a.s.pts.length - 1], x, y) : zgladi(a.s.pts[a.s.pts.length - 1], x, y, 0.3);
        a.s.pts.push([g[0], g[1], p]);
      }
      // Zadrži za ravno: časovnik se ponastavi ob vsakem opaznem premiku (2,5 točke zaslona).
      if (!a.ravna && !a.ob) {
        const sx = x * kam.s, sy = y * kam.s;
        if (!a.drziTocka || Math.hypot(sx - a.drziTocka[0], sy - a.drziTocka[1]) > 2.5) {
          a.drziTocka = [sx, sy];
          clearTimeout(a.drzi);
          a.drzi = setTimeout(zravnaj, DRZI_MS);
        }
      }
    }
    risiSvezo();
  }
  function zravnaj() {
    const a = aktivna;
    if (!a || a.laso || a.radirka || a.ravna || a.ob || a.surove.length < 4) return;
    const o = ravnaOblika(a.surove, { karo: naKaru(a.i) });
    if (!o) return;
    a.ravna = o.vrsta;
    a.s.r = 1;
    a.s.pts = o.pts.map(([x, y]) => [x, y, 0.5]);
    oder.classList.add("zv-pripeto");
    setTimeout(() => oder.classList.remove("zv-pripeto"), 260);
    risiSvezo();
  }
  // Radirka obriše, kar zadane, kot na papirju: poteze in tudi Evklidov zapis. Rezultat izgine ob dotiku, graf (velik,
  // učenec v njem tudi piše) šele, ko radirka po njem podrgne vsaj DRGNI točk strani v potezi radirke, ki ni zbrisala
  // nobene učenčeve poteze (brisanje oznake v grafu ne zbriše grafa).
  function brisiPri(i, x, y) {
    const a = aktivna;
    const st = strani[i];
    const r = (a.rZaslon ?? RADIRKA_PX[1]) / kam.s;
    let spremenjeno = false;
    for (let k = st.poteze.length - 1; k >= 0; k--) {
      const s = st.poteze[k];
      if (skrita(s)) continue;
      if (a.ozn && s.o !== "oznacevalec") {
        // zadela je le črnilo: ob koncu poteze kratko obvestilo, da radirka briše le označevalnik
        if (!a.crnilo && zadene(s, x, y, r)) a.crnilo = true;
        continue;
      }
      if (a.del) {
        // le del poteze: poteza se zamenja s kosi zunaj radirke (na istem mestu v vrstnem redu)
        let kosi = razrezi(s, x, y, r);
        if (!kosi) continue;
        // ob polni strani (strežnik sprejme največ MAX_POTEZ potez) se zbriše cela poteza namesto razreza
        if (kosi.length > 1 && st.poteze.length - 1 + kosi.length > MAX_POTEZ) kosi = [];
        a.prvotne ||= st.poteze.slice();
        st.poteze.splice(k, 1, ...kosi);
        if (a.kosi.has(s)) a.kosi.delete(s); // kos, ki je nastal med to potezo radirke
        else a.zbrisane.push(s);
        for (const n of kosi) a.kosi.add(n);
        spremenjeno = true;
        continue;
      }
      if (zadene(s, x, y, r)) {
        a.prvotne ||= st.poteze.slice();
        st.poteze.splice(k, 1);
        a.zbrisane.push(s);
        spremenjeno = true;
      }
    }
    const zadnja = a.zadnjaRadirka;
    a.zadnjaRadirka = [x, y];
    for (let k = a.ozn ? -1 : (st.predmeti || []).length - 1; k >= 0; k--) {
      const p = st.predmeti[k];
      // naloga (ideja 12), naloga s fotografije (ideja 13) in vaja (funkcija 14) čez celo širino strani: radirka jih ne
      // zbriše (odstranijo se z brisanjem strani)
      if (p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja") continue;
      // graf in tabela (ideja 8) se zbrišeta šele, ko radirka po njima podrgne (ne ob brisanju zapisa ob njima)
      const drgni = p.vrsta === "graf" || p.vrsta === "tabela";
      if (!vPredmetu(p, x, y, drgni ? 0 : r, { tesno: true })) continue;
      if (drgni) {
        if (a.zbrisane.length) continue;
        a.drgnjenje ||= new Map();
        const pot = (a.drgnjenje.get(p) || 0) + (zadnja ? Math.hypot(x - zadnja[0], y - zadnja[1]) : 0);
        a.drgnjenje.set(p, pot);
        if (pot < DRGNI) continue;
      }
      a.prvotniP ||= st.predmeti.slice();
      st.predmeti.splice(k, 1);
      a.zbrisaniP.push(p);
      spremenjeno = true;
    }
    if (spremenjeno) narisiKmalu();
  }
  function koncajPotezo(preklici = false) {
    const a = aktivna;
    aktivna = null;
    if (!a) return;
    clearTimeout(a.drzi);
    if (a.ob === "kotomer") pokaziKot(null);
    const st = strani[a.i];
    if (a.vlek) return koncajVlek(a, preklici);
    if (a.laso) return koncajLaso(a, preklici);
    if (a.radirka) {
      // preklicana radirka (drugi prst takoj za prvim, dlan pred pisalom, pointercancel): zbrisano se vrne
      if (preklici) {
        if (a.prvotne) st.poteze.splice(0, st.poteze.length, ...a.prvotne);
        if (a.prvotniP) st.predmeti.splice(0, st.predmeti.length, ...a.prvotniP);
        return narisi();
      }
      if (a.zbrisane.length || a.zbrisaniP.length) {
        // Prvotni indeksi (posnetek pred brisanjem), naraščajoče: vstavljanje po vrsti vrne prvotni vrstni red.
        const odstranjene = a.zbrisane.map((s) => [a.prvotne.indexOf(s), s]).sort((p, q) => p[0] - q[0]);
        const pOdstranjeni = a.zbrisaniP.map((p) => [a.prvotniP.indexOf(p), p]).sort((p, q) => p[0] - q[0]);
        // delna radirka: kosi, ki so ostali (razveljavi jih odstrani in vrne cele poteze)
        // (dodaneNa: njihova mesta, da jih »ponovi« vrne na isto mesto v vrstnem redu, ne na vrh)
        const dodane = a.kosi ? st.poteze.filter((s) => a.kosi.has(s)) : [];
        const dodaneNa = dodane.map((s) => st.poteze.indexOf(s));
        zapisi({ stran: st, dodane, dodaneNa, odstranjene, pDodani: [], pOdstranjeni });
        obSpremembi(st);
      } else if (a.ozn && a.crnilo) obRadirkaOzn();
      risiSvezo();
      return;
    }
    if (preklici || !a.s.pts.length) return risiSvezo();
    const s = a.s;
    pozabiPot(s);
    // okno za povečavo (funkcija 17): kratek dotik na stran postavi okvir tja (pika ne nastane)
    if (povecava && povecavaDotik && s.o !== "trak" && kratekDotik(a)) {
      povecavaDotik(a.i, s.pts[0][0], s.pts[0][1]);
      return risiSvezo();
    }
    // Dotik traku (funkcija 3): z orodjem »Trak« ga odpre ali zapre (prekratek trak ne nastane); s peresom zaprt trak
    // odpre, na odprtem pa pero piše (pika, decimalna vejica pod trakom ostane), zapre ga orodje »Trak« ali prst.
    // Kratek dotik peresa ali označevalnika na zaprt trak (do 500 ms) ga vedno odpre, da pod trakom ne ostane skrita pika.
    const kratekTrak = s.o === "trak" && Math.hypot(s.pts[1][0] - s.pts[0][0], s.pts[1][1] - s.pts[0][1]) * kam.s < 12;
    if (kratekTrak || kratekDotik(a, 500)) {
      if (preklopiTrak(a.i, s.pts[0][0], s.pts[0][1], { leZaprte: !kratekTrak })) return risiSvezo();
      if (kratekTrak) return risiSvezo();
      // skrit rezultat (funkcija 5): dotik ga pokaže, pika ne nastane
      if (skritRezultat(a.i, s.pts[0][0], s.pts[0][1], true)) return risiSvezo();
    }
    // Dotik s peresom na obkrožen zapis (sklenjena poteza): krog postane laso in izbere, kar je v njem; pika ostane
    // nenarisana, krog izgine (razveljavi ga vrne).
    if (s.o === "pero" && !s.r && tapPeresa(a)) {
      const z = zankaPri(st.poteze, s.pts[0][0], s.pts[0][1], 10 / kam.s, skrita);
      if (z) z.kateri = z.kateri.filter((k) => !skrita(st.poteze[k]));
      if (z?.kateri.length && !skrita(st.poteze[z.k])) {
        const krog = st.poteze[z.k];
        const poteze = z.kateri.map((k) => st.poteze[k]);
        st.poteze.splice(z.k, 1);
        zapisi({ stran: st, dodane: [], odstranjene: [[z.k, krog]] });
        narisi();
        obSpremembi(st);
        izbor = { i: a.i, poteze, okvir: okvirIzbora(poteze) };
        risiSvezo();
        obIzbor(izbor);
        return;
      }
    }
    // Dotik na grafu (točke na grafu, ideja 7): blizu ničle, presečišča ali teme označi točko, pika ostane nenarisana.
    if (s.o === "pero" && !s.r && kratekDotik(a)) {
      const [x, y] = s.pts[0];
      const p = predmetPri(a.i, x, y);
      if (p?.vrsta === "graf" && obDotikGrafa(a.i, p, x - p.x, y - p.y, DOTIK_TOCKE / kam.s)) return risiSvezo();
    }
    // Počečkaj za brisanje (samo prostoročno pero): poteze, ki jih čečka prečka, izginejo, čečka tudi.
    if (s.o === "pero" && !s.r && isScratch(s.pts)) {
      const zrtve = scratchVictims(st.poteze.map((p) => ({ tool: p.o === "pero" ? "pen" : "hl", pts: p.pts })), { pts: s.pts }).filter((k) => !skrita(st.poteze[k]));
      if (zrtve.length) {
        const odstranjene = zrtve.map((k) => [k, st.poteze[k]]);
        for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
        zapisi({ stran: st, dodane: [], odstranjene });
        narisi();
        obSpremembi(st);
        return;
      }
    }
    // Neskončna tabla: poteza čez največji obseg (±OB_MAX) se ne sprejme (strežnik bi zapis zavrnil); učenec izve zakaj.
    const ok = okvir(s.pts);
    if (jeNeskoncna(st) && zunajTable(ok)) {
      obMejaTable();
      return risiSvezo();
    }
    // Zelo dolga poteza (več kot ~4000 točk) gre na strežnik kot več zaporednih potez (meja strežnika).
    const deli = razdeli(s);
    for (const d of deli) {
      pozabiPot(d);
      st.poteze.push(d);
    }
    if (pokaziSvincnik([s])) narisi();
    zapisi({ stran: st, dodane: deli, odstranjene: [] });
    // ob robu neskončne table: tabla zraste (isti korak zgodovine), izris celote
    const zrasla = zrasti(a.i, ok);
    risiSvezo();
    // označevalnik pod črnilom; zaprt trak (funkcija 3) ostane nad novim zapisom
    if (s.o === "trak") obTrak("nov");
    if (zrasla || s.o === "oznacevalec" || st.poteze.some((t) => t.o === "trak" && !t._odkrit)) narisi();
    else for (const d of deli) dorisi(a.i, d);
    obSpremembi(st);
  }
  // Trak pod točko (zadnji, ki je zgoraj): odpre ali zapre se le na tej napravi, ne shrani se (ob odprtju so zaprti).
  function preklopiTrak(i, x, y, { leZaprte = false } = {}) {
    const st = strani[i];
    if (!st) return false;
    for (let k = st.poteze.length - 1; k >= 0; k--) {
      const s = st.poteze[k];
      // dotik zadene trak vsaj 12 zaslonskih točk od sredine (tanek trak na telefonu)
      if (s.o === "trak" && !(leZaprte && s._odkrit) && zadene(s, x, y, Math.max(2, 12 - polmer(s) * kam.s) / kam.s)) {
        s._odkrit = !s._odkrit;
        narisi();
        obTrak(s._odkrit ? "odprt" : "zaprt");
        return true;
      }
    }
    return false;
  }
  // Skrit rezultat (funkcija 5) pod točko: obPredmet ga pokaže.
  // pisalo (tesno): le na samem »= ?«, da pika ali vejica tik ob njem ostane zapis; prst malo širše
  function skritRezultat(i, x, y, tesno = false) {
    const pr = strani[i]?.predmeti || [];
    let p = null;
    for (let k = pr.length - 1; k >= 0 && !p; k--) if (pr[k].vrsta === "racun" && pr[k].sk === 1 && vPredmetu(pr[k], x, y, tesno ? 2 : 8, { tesno })) p = pr[k];
    if (!p) return false;
    obPredmet(i, p);
    return true;
  }
  // Poteza je dotik pisala (ali miške, ne prsta): kratka in na zaslonu manjša od 6 točk, da pika ali vejica ob krogu
  // ostane zapis.
  function tapPeresa(a) {
    return a.tip !== "touch" && kratekDotik(a);
  }
  function kratekDotik(a, ms = 300) {
    const b = okvir(a.s.pts);
    return performance.now() - a.t0 < ms && Math.max(b.w, b.h) * kam.s < 6;
  }

  // Kretnja: en prst premika, dva premikata in povečujeta okoli sredine.
  const sredinaKretnje = (ids) => {
    const ps = ids.map((id) => kazalci.get(id)).filter(Boolean);
    const cx = ps.reduce((a, p) => a + p.x, 0) / ps.length, cy = ps.reduce((a, p) => a + p.y, 0) / ps.length;
    const d = ps.length > 1 ? Math.hypot(ps[0].x - ps[1].x, ps[0].y - ps[1].y) : 0;
    return { cx, cy, d, n: ps.length };
  };
  function zacniKretnjo(id) {
    if (!kretnja) kretnja = { ids: [] };
    if (!kretnja.ids.includes(id)) kretnja.ids.push(id);
    kretnja.ids = kretnja.ids.slice(-2);
    kretnja.prej = sredinaKretnje(kretnja.ids);
  }
  function premakniKretnjo() {
    const z = sredinaKretnje(kretnja.ids);
    const p = kretnja.prej;
    if (z.n !== p.n) return void (kretnja.prej = z);
    const [wx, wy] = vSvet(p.cx, p.cy);
    if (z.n > 1 && p.d > 0) kam.s *= z.d / p.d;
    omejiPovecavo();
    kam.x = wx - z.cx / kam.s;
    kam.y = wy - z.cy / kam.s;
    omeji();
    kretnja.prej = z;
    narisiKmalu();
  }


  const decVejica = (() => {
    try {
      return (1.5).toLocaleString(document.documentElement.lang || "sl").includes(",");
    } catch {
      return true;
    }
  })();

  function dol(e) {
    const tip = e.pointerType || "mouse";
    const zdaj = performance.now();
    const [x, y] = tockaDogodka(e);
    // kapalka (funkcija 7): dotik vzame barvo poteze peresa pod njim (prazno mesto: null); nič se ne nariše
    // dlan (samo pisalo ali takoj po pisalu) in desni gumb miške kapalke ne porabita
    const dlan = tip === "touch" && (penOnly || zdaj - lastPen < 1500);
    if (kapalkaCb && !samoBranje && !kazalci.size && !dlan && !(tip !== "touch" && e.button > 0)) {
      e.preventDefault();
      const cb = kapalkaCb;
      kapalkaCb = null;
      const [wx, wy] = vSvet(x, y);
      const i = stranPri(wx, wy);
      const pot = i >= 0 ? strani[i].poteze : [];
      let b = null;
      for (let k = pot.length - 1; k >= 0 && !b; k--) if (pot[k].o === "pero" && !skrita(pot[k]) && zadene(pot[k], wx - ox(i), wy - oy(i), 8 / kam.s)) b = pot[k].b;
      return void cb(b);
    }
    if (tip === "pen") {
      lastPen = zdaj;
      if (!samoBranje && ((!penOnly && nacin !== "prst") || zdaj - penZapisan > 60000)) {
        if (nacin !== "prst") penOnly = true; // samodejno vklopljeno (nastavitve zvezka to pokažejo)
        penZapisan = zdaj;
        zabeleziPisalo();
      }
      // Dlan se je dotaknila pred pisalom: njena poteza se zavrže, pisalo ima prednost.
      if (aktivna?.tip === "touch") koncajPotezo(true);
    }
    if (tip === "touch" && !penOnly && !samoBranje && zdaj - lastPen < 1500) return; // dlan ob pisalu
    kazalci.set(e.pointerId, { x, y, tip, t: zdaj, x0: x, y0: y });
    if (tip !== "touch") niz = null;
    // dlan ob pisalu (med pisanjem ali takoj po njem) ni dotik za razveljavi
    else if (dotiki() === 1) niz = zdaj - Math.max(lastPen, penGor) > NIZ_PO_PISALU && aktivna?.tip !== "pen" ? { t0: zdaj, max: 1, premik: false } : null;
    else if (niz) {
      niz.max = Math.max(niz.max, dotiki());
      // pravi dotik: prsti pristanejo skoraj hkrati (dlan se spušča počasi, prst za prstom)
      if (zdaj - niz.t0 > NIZ_SKUPAJ) niz.premik = true;
      if (dotiki() === 2) niz.d0 = razmikPrstov();
    }
    try {
      oder.setPointerCapture(e.pointerId);
    } catch {}
    e.preventDefault();
    const piseTa = !samoBranje && (tip === "pen" || tip === "mouse" ? e.button === 0 || e.button === 5 : !penOnly);
    if (tip === "touch" && aktivna?.tip === "touch") {
      // Drugi prst: na začetku poteze (ali radirke) je to kretnja (poteza se prekliče, radirka vrne zbrisano), pozneje
      // se prezre.
      if (zdaj - aktivna.t0 < 250 || (!aktivna.vlek && !aktivna.radirka && aktivna.surove.length < 6)) {
        const prvi = aktivna.id;
        koncajPotezo(true);
        zacniKretnjo(prvi);
        zacniKretnjo(e.pointerId);
      } else if (niz) niz.premik = true; // poteza teče naprej: ni dotik za razveljavi
      return;
    }
    if (aktivna || ravniloVlek) niz && (niz.premik = true); // radirka ali ravnilo s prsti
    if (aktivna) return;
    if (ravniloVlek && tip === "touch") {
      ravniloVlek.ids = [...ravniloVlek.ids, e.pointerId].slice(-2);
      ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: koti(ravniloVlek.ids) };
      return;
    }
    // Samo pisalo: dlan je na strani pred pisalom (kretnja samih dotikov); pisalo ne gre v kretnjo, ampak piše.
    if (kretnja && tip === "pen" && kretnja.ids.every((id) => kazalci.get(id)?.tip === "touch")) kretnja = null;
    if (kretnja) return zacniKretnjo(e.pointerId);
    if (tip === "touch") {
      const w = vSvet(x, y), rob = SESTILO.rob / kam.s;
      const d = (p) => Math.hypot(w[0] - p[0], w[1] - p[1]);
      // majhen šestilo: ročaj in središče se prekrivata, zato prime bližji od obeh
      const dR = sestilo ? d(rocajSestila(sestilo)) : Infinity, dS = sestilo ? d([sestilo.x, sestilo.y]) : Infinity;
      // iz središča kotomera prst nariše krak (ne premakne kotomera)
      const vKotomeru = kotomer && naKotomeru(w, kotomer) && d([kotomer.x, kotomer.y]) > rob;
      const cilj = Math.min(dR, dS) <= rob ? (dR < dS ? [sestilo, "razpon"] : [sestilo, "sestilo"]) : vKotomeru ? [kotomer] : ravnilo && naRavnilu(w, ravnilo) ? [ravnilo] : null;
      if (cilj) {
        ravniloVlek = { ids: [e.pointerId], cilj: cilj[0], nacin: cilj[1] || null, surovKot: cilj[0].kot ?? 0, surov: { x: cilj[0].x, y: cilj[0].y } };
        ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: 0 };
        return;
      }
    }
    if (piseTa && zacniPotezo(e, tip === "pen" ? "pen" : tip, e.button === 5 || (e.buttons & 32) === 32)) return;
    zacniKretnjo(e.pointerId);
  }
  function premik(e) {
    const k = kazalci.get(e.pointerId);
    if (!k) return;
    [k.x, k.y] = tockaDogodka(e);
    if (niz && k.tip === "touch" && Math.hypot(k.x - k.x0, k.y - k.y0) > NIZ_PREMIK) niz.premik = true;
    // hitra majhna povečava: razmik med prstoma se spremeni (vsak prst se premakne malo)
    if (niz?.d0 && dotiki() >= 2 && Math.abs(razmikPrstov() - niz.d0) > NIZ_RAZMIK) niz.premik = true;
    if (aktivna?.id === e.pointerId) return dodaj(e);
    if (ravniloVlek?.ids.includes(e.pointerId)) return premakniRavnilo();
    if (kretnja?.ids.includes(e.pointerId)) premakniKretnjo();
  }
  function gor(e) {
    const k = kazalci.get(e.pointerId);
    if (k?.tip === "pen") penGor = performance.now();
    if (niz && e.type !== "pointerup") niz.premik = true; // pointercancel (sistemska kretnja) ni dotik
    kazalci.delete(e.pointerId);
    if (aktivna?.id === e.pointerId) koncajPotezo(e.type === "pointercancel" && aktivna.tip === "touch");
    if (ravniloVlek?.ids.includes(e.pointerId)) {
      ravniloVlek.ids = ravniloVlek.ids.filter((i) => i !== e.pointerId);
      if (!ravniloVlek.ids.length) ravniloVlek = null;
      else ravniloVlek.prej = { ...sredinaKretnje(ravniloVlek.ids), kot: 0 };
    }
    if (kretnja?.ids.includes(e.pointerId)) {
      kretnja.ids = kretnja.ids.filter((i) => i !== e.pointerId);
      if (!kretnja.ids.length) {
        kretnja = null;
        narisi();
      } else kretnja.prej = sredinaKretnje(kretnja.ids);
    }
    // Zadnji prst kratkega dotika z dvema ali tremi prsti: razveljavi ali ponovi (premik ali pinch ne šteje).
    if (k?.tip === "touch" && niz && !dotiki()) {
      const v = niz;
      niz = null;
      if (!samoBranje && e.type === "pointerup" && Math.max(lastPen, penGor) < v.t0 && !v.premik && (v.max === 2 || v.max === 3) && performance.now() - v.t0 < NIZ_MS) {
        const nazaj = v.max === 2;
        if (nazaj ? zgodovina.length : naprej.length) {
          (nazaj ? razveljavi : ponovi)();
          obKretnjaZgodovine(nazaj ? "razveljavi" : "ponovi");
        } else obKretnjaZgodovine(nazaj ? "nicNazaj" : "nicNaprej");
        return void (zadnjiDotik = null);
      }
    }
    // Dotik na trak ga odpre, ko dotik ne piše: prst ob »Samo pisalo«, branje (tudi miška na računalniku).
    if (k && (samoBranje || (k.tip === "touch" && penOnly)) && e.type === "pointerup" && performance.now() - k.t < 300 && Math.hypot(k.x - k.x0, k.y - k.y0) < 14 && !kazalci.size) {
      const [wx, wy] = vSvet(k.x, k.y);
      const i = stranPri(wx, wy);
      if (i >= 0 && (preklopiTrak(i, wx - ox(i), wy - oy(i)) || skritRezultat(i, wx - ox(i), wy - oy(i)))) return void (zadnjiDotik = null);
      // okno za povečavo (funkcija 17): dotik s prstom na stran postavi okvir tja
      if (i >= 0 && povecava && povecavaDotik && !samoBranje) return void ((zadnjiDotik = null), povecavaDotik(i, wx - ox(i), wy - oy(i)));
    }
    // Dvojni dotik s prstom, ko piše pisalo: zamenja pero in radirko.
    if (k?.tip === "touch" && penOnly && !samoBranje && e.type === "pointerup") {
      const zdaj = performance.now();
      // le na napravi, ki je pisalo že videla (»Samo pisalo« brez pisala dvojni dotik ne zamenja orodja)
      const tap = (lastPen > -Infinity || pisaloZnano()) && zdaj - lastPen > 500 && zdaj - k.t < 300 && Math.hypot(k.x - k.x0, k.y - k.y0) < 14 && !kazalci.size;
      if (!tap) zadnjiDotik = null;
      else if (zadnjiDotik && zdaj - zadnjiDotik.t < 400 && Math.hypot(k.x - zadnjiDotik.x, k.y - zadnjiDotik.y) < 48) {
        zadnjiDotik = null;
        obDvojniDotik();
      } else zadnjiDotik = { t: zdaj, x: k.x, y: k.y };
    }
  }
  function kolesce(e) {
    e.preventDefault();
    const [x, y] = tockaDogodka(e);
    if (e.ctrlKey || e.metaKey) {
      const [wx, wy] = vSvet(x, y);
      kam.s *= Math.exp(-e.deltaY * 0.01);
      omejiPovecavo();
      kam.x = wx - x / kam.s;
      kam.y = wy - y / kam.s;
    } else {
      const f = e.deltaMode === 1 ? 16 : e.deltaMode === 2 ? vh : 1;
      // Shift + kolesce brez vodoravnega premika (miška z enim kolescem) premakne vodoravno, le na neskončni tabli
      // (navadna stran kot prej)
      const nesk = jeNeskoncna(strani[Math.max(0, Math.min(strani.length - 1, tekoca))]);
      const [dx, dy] = nesk && e.shiftKey && !e.deltaX ? [e.deltaY, 0] : [e.deltaX, e.deltaY];
      kam.x += (dx * f) / kam.s;
      kam.y += (dy * f) / kam.s;
    }
    omeji();
    narisiKmalu();
  }
  oder.addEventListener("pointerdown", dol);
  oder.addEventListener("pointermove", premik);
  oder.addEventListener("pointerup", gor);
  oder.addEventListener("pointercancel", gor);
  oder.addEventListener("lostpointercapture", (e) => kazalci.has(e.pointerId) && gor(e));
  oder.addEventListener("wheel", kolesce, { passive: false });
  oder.addEventListener("contextmenu", (e) => e.preventDefault());
  const ro = new ResizeObserver(() => velikost());
  ro.observe(oder);
  velikost();

  return {
    narisi,
    // pisalo je na strani ali je bilo pravkar (dotik dlani ob pisalu ni dotik drsnika)
    peroNedavno: () => aktivna?.tip === "pen" || performance.now() - lastPen < 1500,
    get tekoca() {
      return tekoca;
    },
    // ali je pogled na vrhu strani i (dotik sličice tekoče strani: na vrhu odpre možnosti, sicer skoči na vrh)
    naVrhuStrani: (i) => Math.abs(kam.y - (vrh(i) - (vw < 600 ? 8 : 24) / kam.s)) * kam.s < 24,
    // y: mesto na strani (oznaka zapisa, funkcija 23), ki naj bo v zgornji tretjini zaslona
    // predstavitev (ideja 42): i = stran čez cel zaslon; null konča (povečava kot pred predstavitvijo)
    predstavi(i) {
      if (i == null) {
        if (predstavitev < 0) return;
        predstavitev = -1;
        velikost();
        // povečava kot pred predstavitvijo (glede na širino strani na novi velikosti zaslona)
        if (predPredstavitvijo) kam.s = prilegaj * predPredstavitvijo.s;
        predPredstavitvijo = null;
        omeji();
        narisi();
        return;
      }
      if (!strani[i]) return;
      if (predstavitev < 0) predPredstavitvijo = { s: kam.s / prilegaj };
      predstavitev = i;
      velikost();
    },
    // pogled s tipkovnico in »Pokaži celo tablo« (stran-neskoncna.js)
    premakniPogled,
    povecaj,
    pokaziCelo,
    pojdiNaStran(i, y = null) {
      // y: točka strani (na neskončni tabli od zgornjega roba obsega)
      kam.y = vrh(i) - (vw < 600 ? 8 : 24) / kam.s + (Number.isFinite(y) ? Math.max(0, y - ob(i)[1] - vh / 3 / kam.s) : 0);
      omeji();
      narisi();
    },
    dodajStran(stran, i) {
      if (izbor) pocistiIzbor(); // izbor.i bi kazal na drugo stran
      if (aktivna) koncajPotezo(true);
      for (const p of stran.poteze) p.okvir ||= okvir(p.pts);
      stran.predmeti ||= [];
      const w0 = sirinaVseh();
      strani.splice(i, 0, stran);
      // nova najširša stran (funkcija 30): prileganje širini se preračuna
      if (!poSpremembiStrani(w0)) narisi();
    },
    // funkcija 9: stran z mesta i na mesto j (zgodovina kaže na predmet strani, zato ostane pravilna)
    premakniStran(i, j) {
      if (izbor) pocistiIzbor();
      if (aktivna) koncajPotezo(true); // poteza se ne konča na drugi strani
      const [st] = strani.splice(i, 1);
      strani.splice(j, 0, st);
      pozabiRazpored();
      omeji();
      narisi();
    },
    odstraniStran(i) {
      if (izbor) pocistiIzbor();
      const w0 = sirinaVseh();
      const [st] = strani.splice(i, 1);
      sprostiSlike(slikeLod, st);
      for (const seznam of [zgodovina, naprej]) for (let k = seznam.length - 1; k >= 0; k--) if (seznam[k].stran === st) seznam.splice(k, 1);
      obZgodovini();
      if (poSpremembiStrani(w0)) return;
      omeji();
      narisi();
    },
    zamenjajStran(i, stran) {
      for (const p of stran.poteze) p.okvir ||= okvir(p.pts);
      stran.predmeti ||= [];
      if (izbor?.i === i || aktivna?.vlek) pocistiIzbor();
      const st = strani[i];
      sprostiSlike(slikeLod, st);
      for (const seznam of [zgodovina, naprej]) for (let k = seznam.length - 1; k >= 0; k--) if (seznam[k].stran === st) seznam.splice(k, 1);
      const w0 = sirinaVseh();
      // neskončna tabla (stara ali nova): pogled ostane na istem mestu tekoče strani, tudi ko ima zamenjana drug obseg
      const t = Math.max(0, Math.min(strani.length - 1, tekoca));
      const sidro = jeNeskoncna(st) || jeNeskoncna(stran) ? [t, ox(t), oy(t)] : null;
      strani[i] = stran;
      obZgodovini();
      if (!poSpremembiStrani(w0, sidro)) narisi();
    },
    // Živi predmeti: dodaj, zamenjaj (urejen prepis), odstrani; vse gre v zgodovino (Razveljavi in Ponovi).
    get samoPisalo() {
      return penOnly;
    },
    // Pisanje (ideja 18, v nastavitvah zvezka): »samo« pisalo, »prst« tudi prst, "" samodejno; izbira ostane na napravi.
    get nacinPisanja() {
      return nacin;
    },
    nastaviNacinPisanja(n) {
      nacin = n === "samo" || n === "prst" ? n : "";
      try {
        if (nacin) localStorage.setItem(NACIN_KEY, nacin);
        else localStorage.removeItem(NACIN_KEY);
      } catch {}
      penOnly = nacin === "samo" || (nacin === "" && (pisaloZnano() || lastPen > -Infinity));
      return penOnly;
    },
    // Plast »svinčnik« (ideja 49): true skrije pomožne črte s svinčnikom; vrne stanje in število takih potez
    skrijSvincnik(da) {
      brezSvincnika = !!da;
      if (brezSvincnika && izbor?.poteze.some(skrita)) pocistiIzbor();
      narisi();
      return { skrito: brezSvincnika, n: strani.reduce((n, st) => n + st.poteze.filter((s) => s.o === "pero" && s.k === 2).length, 0) };
    },
    skrijPredmete(da) {
      skrito = !!da;
      // natisnjen zapis (funkcija 31) je učenčev, ne Evklidov: ostane viden (zvezek.css .zv-skriti)
      plastPredmetov.classList.toggle("zv-skriti", skrito);
      return skrito;
    },
    dodajPredmet(i, p) {
      const st = strani[i];
      if (!st) return;
      if (skrito && p.vrsta !== "oznaka" && p.vrsta !== "povezava" && p.vrsta !== "tisk") obPokaziPredmete(); // oznaka in povezava ne razkrijeta skritih Evklidovih zapisov
      st.predmeti.push(p);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [p], pOdstranjeni: [] });
      zrasti(i, okvirPredmeta(p)); // živi predmet ob robu neskončne table
      narisi();
      obSpremembi(st);
    },
    // več predmetov naenkrat (ocene vseh korakov izpeljave): en korak zgodovine
    dodajPredmete(i, ps) {
      const st = strani[i];
      if (!st || !ps.length) return;
      if (skrito) obPokaziPredmete();
      st.predmeti.push(...ps);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [...ps], pOdstranjeni: [] });
      zrasti(i, okvirPredmetov(ps));
      narisi();
      obSpremembi(st);
    },
    zamenjajPredmet(star, nov) {
      if (skrito && nov.vrsta !== "tisk") obPokaziPredmete();
      const st = strani.find((s) => s.predmeti.includes(star));
      if (!st) return;
      const k = st.predmeti.indexOf(star);
      st.predmeti.splice(k, 1);
      st.predmeti.push(nov);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [nov], pOdstranjeni: [[k, star]] });
      zrasti(strani.indexOf(st), okvirPredmeta(nov));
      narisi();
      obSpremembi(st);
    },
    // Pretvori rokopis (funkcija 31): poteze rokopisa na strani i zamenjajo predmeti ps (en ali več); en korak
    // zgodovine (Razveljavi vrne rokopis). Poteze, ki jih na strani ni več, se preskočijo. Vrne število odstranjenih.
    zamenjajPotezeSPredmetom(i, stare, ps) {
      const st = strani[i];
      if (!st) return 0;
      prekliciVlek();
      const odstranjene = stare.map((s) => [st.poteze.indexOf(s), s]).filter(([k]) => k >= 0).sort((a, b) => a[0] - b[0]);
      for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
      st.predmeti.push(...ps);
      zapisi({ stran: st, dodane: [], odstranjene, pDodani: [...ps], pOdstranjeni: [] });
      if (izbor?.i === i && izbor.poteze.some((s) => stare.includes(s))) pocistiIzbor();
      zrasti(i, okvirPredmetov(ps));
      narisi();
      obSpremembi(st);
      return odstranjene.length;
    },
    odstraniPredmet(p) {
      const st = strani.find((s) => s.predmeti.includes(p));
      if (!st) return;
      const k = st.predmeti.indexOf(p);
      st.predmeti.splice(k, 1);
      zapisi({ stran: st, dodane: [], odstranjene: [], pDodani: [], pOdstranjeni: [[k, p]] });
      narisi();
      obSpremembi(st);
    },
    // Element predmeta (po izrisu se lahko spremeni širina; za postavitev in preizkuse).
    elementPredmeta: (p) => elementi.get(p) || null,
    // predmeti strani i se izrišejo znova (spremenljivke na strani: spremenjeno »a = …«)
    osveziPredmete(i) {
      const st = strani[i];
      if (!st) return;
      for (const p of st.predmeti || []) {
        const el = elementi.get(p);
        if (el) (el.remove(), elementi.delete(p));
      }
      narisi();
    },
    // --- okno za povečavo (funkcija 17) ---
    // okvir { i, x, y, w, h } (točke strani i) ali null; nariše se na plasti svežega zapisa
    nastaviPovecavo(b, obDotik = povecavaDotik) {
      povecava = b && strani[b.i] ? { ...b } : null;
      povecavaDotik = povecava ? obDotik : null;
      risiSvezo();
    },
    // levi zgornji kot vidnega dela strani pod vrhom zaslona: { i, x, y } (točke strani) ali null
    vidnoZgoraj() {
      const [wx, wy] = vSvet(Math.min(vw / 2, 24), 24);
      const [, sy] = vSvet(vw / 2, vh / 3);
      const n = Math.max(0, Math.min(strani.length - 1, stranNaY(Math.min(wy, sy))));
      const i = stranPri(Math.max(ox(n) + ob(n)[0], Math.min(ox(n) + ob(n)[2], wx)), Math.min(wy, sy));
      const j = i >= 0 ? i : Math.max(0, Math.min(strani.length - 1, tekoca));
      const [X0, Y0, , Y1] = ob(j);
      return { i: j, x: Math.max(X0, wx - ox(j)), y: Math.max(Y0, Math.min(Y1, wy - oy(j))) };
    },
    // Neskončna tabla: okvir (okno za povečavo) ob robu razširi tablo kot poteza (povecava.js).
    zrastiDo(i, okv) {
      if (zrasti(i, okv)) narisi();
    },
    // Kamera pokaže okvir b strani i nad spodnjim robom (spodaj: višina okna povečave na zaslonu).
    pokazi(i, b, spodaj = 0) {
      if (!strani[i]) return;
      const rob = 12;
      const zg = (oy(i) + b.y - kam.y) * kam.s, sp = (oy(i) + b.y + b.h - kam.y) * kam.s;
      if (sp > vh - spodaj - rob) kam.y += (sp - (vh - spodaj - rob)) / kam.s;
      else if (zg < rob) kam.y -= (rob - zg) / kam.s;
      const le = (ox(i) + b.x - kam.x) * kam.s, de = (ox(i) + b.x + b.w - kam.x) * kam.s;
      if (de > vw - rob) kam.x += (de - (vw - rob)) / kam.s;
      else if (le < rob) kam.x -= (rob - le) / kam.s;
      omeji();
      narisi();
    },
    // Doda poteze na stran i (pisanje v oknu povečave): en korak zgodovine na potezo, brez izbora.
    dodajPoteze(i, nove) {
      const st = strani[i];
      if (!st || !nove.length || samoBranje) return false;
      if (st.poteze.length + nove.length > MAX_POTEZ) return false;
      const ok = okvirPotez(nove);
      if (jeNeskoncna(st) && zunajTable(ok)) {
        obMejaTable();
        return false;
      }
      for (const s of nove) pozabiPot(s);
      st.poteze.push(...nove);
      pokaziSvincnik(nove);
      zapisi({ stran: st, dodane: nove, odstranjene: [] });
      zrasti(i, ok);
      narisi();
      obSpremembi(st);
      return true;
    },
    // Elementi (funkcija 28): poteze (levi zgornji kot točk v 0, 0) na sredino vidnega dela strani i, na kvadratek in
    // na strani; en korak zgodovine, vstavljene so izbrane (premik in povečava z lasom). false: ni prostora.
    // osnovnica: y prve osnovnice v potezah (besedilo v pisavi, ideja 50): na papirju s črtami ali karom sede na črto
    vstavi(i, poteze, { osnovnica = null } = {}) {
      const st = strani[i];
      if (!st || !poteze.length || samoBranje || st.poteze.length + poteze.length > MAX_POTEZ) return false;
      const nove = poteze.map((s) => ({ ...s, pts: s.pts.map((p) => [...p]) }));
      const b = okvirIzbora(nove);
      const [cx, cy] = vSvet(vw / 2, vh / 2);
      // sredina vidnega dela na strani i (med stranema: na njen rob)
      const [, Y0, , Y1] = ob(i), m = mejePremika(i), najmanj = m.X0 ?? 0;
      const sx = cx - ox(i), sy = Math.max(Y0, Math.min(Y1, cy - oy(i)));
      const v = omejiPremik(b, { ox: b.x0, oy: b.y0, f: 1, dx: Math.round((sx - b.w / 2) / KARO) * KARO, dy: Math.round((sy - b.h / 2) / KARO) * KARO }, m);
      // ob robu strani premik omeji rob črte: navzdol na kvadratek, da točke ostanejo na mreži (neskončna tabla: do
      // -OB_MAX, ki je na kvadratku)
      v.dx = Math.max(najmanj, Math.floor(v.dx / KARO) * KARO);
      v.dy = Math.max(najmanj, Math.floor(v.dy / KARO) * KARO);
      const vp = vrstaPapirja(st.predloga), korak = osnovnica == null ? 0 : vp === "crte" ? CRTE : vp === "karo" ? KARO : 0;
      if (korak) {
        // osnovnica tik nad črto (kot pri zravnavi, ideja 47); na papirju s črtami ne nad prvo črto (glava), na neskončni
        // tabli ne nad prvo črto obsega. Osnovnica je merjena od točk (y 0), okvir b pa vključuje debelino peresa.
        const nesk = jeNeskoncna(st), prva = prvaCrta(st.predloga, korak, nesk ? Y0 : null);
        let crta = Math.max(prva, Math.round((v.dy + osnovnica + 2) / korak) * korak);
        while (crta > (nesk ? prva : korak) && b.y1 + crta - 2 - osnovnica > Y1) crta -= korak;
        const dy = crta - 2 - osnovnica;
        if (b.y0 + dy >= Y0) v.dy = dy;
      }
      return dodajIzbor(i, premakni(nove, v));
    },
    // skrita plast svinčnika (ideja 49): okno povečave riše enako kot stran
    skrita: (s) => skrita(s),
    // Okvir na zaslonu (glede na oder) za okvir v točkah strani i.
    naZaslonu(i, b) {
      return { x: (ox(i) + b.x0 - kam.x) * kam.s, y: (oy(i) + b.y0 - kam.y) * kam.s, w: b.w * kam.s, h: b.h * kam.s, vw, vh };
    },
    get izbor() {
      return izbor;
    },
    pocistiIzbor,
    // --- urejanje izbora (funkcija 1) ---
    izborKopiraj() {
      if (!izbor) return false;
      odlozisce = { poteze: izbor.poteze.map((s) => ({ ...s, pts: s.pts.map((p) => [...p]) })), okvir: { ...izbor.okvir } };
      return true;
    },
    izborIzbrisi() {
      const st = izbor && strani[izbor.i];
      if (!st) return false;
      const odstranjene = izbor.poteze.map((s) => [st.poteze.indexOf(s), s]).filter(([k]) => k >= 0).sort((p, q) => p[0] - q[0]);
      if (!odstranjene.length) return void pocistiIzbor();
      for (const [k] of [...odstranjene].reverse()) st.poteze.splice(k, 1);
      // oznake zapisov v izboru (funkcija 23) gredo z izbrisanim zapisom (Razveljavi vrne oboje)
      const pOdstranjeni = (st.predmeti || []).map((p, k) => [k, p]).filter(([, p]) => vIzboru(p, izbor.okvir));
      for (const [k] of [...pOdstranjeni].reverse()) st.predmeti.splice(k, 1);
      zapisi({ stran: st, dodane: [], odstranjene, ...(pOdstranjeni.length ? { pOdstranjeni, pDodani: [] } : {}) });
      pocistiIzbor();
      narisi();
      obSpremembi(st);
      return true;
    },
    // Polnilo (funkcija 21): sklenjeni ravni liki v izboru dobijo polnilo; če ga imajo že vsi, ga izgubijo. Vrne
    // število spremenjenih likov (0: v izboru ni sklenjenega ravnega lika).
    izborZapolni() {
      const st = izbor && strani[izbor.i];
      if (!st) return 0;
      const liki = izbor.poteze.filter(zapolnljiva);
      if (!liki.length) return 0;
      const zapolni = liki.some((s) => s.f !== 1);
      const nove = izbor.poteze.map((s) => {
        if (!zapolnljiva(s)) return s;
        const n = { ...s };
        delete n._pot;
        if (zapolni) n.f = 1;
        else delete n.f;
        return n;
      });
      zamenjajIzbor(st, nove);
      return liki.length;
    },
    // Uredi diagram (ideja 43): skica v izboru postane urejen diagram (diagram.js). Konice puščic, narisane posebej, se
    // zlijejo s puščico (izbrišejo); vse je en korak zgodovine. Vrne število spremenjenih potez; 0 brez sprememb, -1
    // ko so v izboru liki ali puščice, a je diagram že urejen.
    izborDiagram() {
      const st = izbor && strani[izbor.i];
      if (!st) return 0;
      const { nove, odstrani, spremenjenih, oblik } = urediDiagram(izbor.poteze, { karo: naKaru(izbor.i) });
      if (!spremenjenih) return oblik ? -1 : 0;
      const zamenjane = [], odstranjene = [];
      izbor.poteze.forEach((s, k) => {
        const j = st.poteze.indexOf(s);
        if (j < 0) return;
        if (odstrani.includes(k)) odstranjene.push([j, s]);
        else if (nove[k] !== s) zamenjane.push([s, nove[k]]);
      });
      odstranjene.sort((p, q) => p[0] - q[0]);
      for (const [s, n] of zamenjane) st.poteze[st.poteze.indexOf(s)] = n;
      for (const [, s] of [...odstranjene].reverse()) st.poteze.splice(st.poteze.indexOf(s), 1);
      zapisi({ stran: st, dodane: [], odstranjene, zamenjane });
      const poteze = nove.filter(Boolean).filter((s) => st.poteze.includes(s));
      izbor = poteze.length ? { i: izbor.i, poteze, okvir: okvirIzbora(poteze) } : null;
      narisi();
      obSpremembi(st);
      obIzbor(izbor);
      return spremenjenih;
    },
    // Preveri črkovanje (ideja 48): oznake [{ poteze, popravek }] na strani i; prazen seznam ali null jih pobriše
    oznaciCrkovanje: (i, oznake) => crk.oznaciCrkovanje(i, oznake),
    stejVBesedah: (i, besede) => crk.stejVBesedah(i, besede),
    // Zravnaj rokopis (ideja 47): vrstice izbora vodoravno in na črto papirja; en korak zgodovine. Vrne število
    // spremenjenih potez (0: izbor je že raven).
    izborZravnaj: () => izborZravnaj(),
    izborPobarvaj(barva) {
      const st = izbor && strani[izbor.i];
      if (!st) return false;
      const nove = izbor.poteze.map((s) => {
        const n = { ...s, b: barva };
        delete n._pot;
        return n;
      });
      zamenjajIzbor(st, nove);
      return true;
    },
    imaOdlozisce,
    steviloOdlozisca: () => odlozisce?.poteze.length || 0,
    // Prilepi na stran i: na (x, y) (levi zgornji kot) ali zamaknjeno ob izvirniku. Vrne false, ko ni kaj prilepiti.
    // Neskončna tabla: privzeto mesto (20 točk ob izvirniku) je lahko daleč zunaj pogleda (tabla bi zrasla tja); ko ni
    // celo v pogledu, se prilepi na sredino pogleda.
    prilepi(i, x = null, y = null) {
      if (!odlozisce?.poteze.length || !strani[i]) return false;
      const b = odlozisce.okvir;
      if (x == null && jeNeskoncna(strani[i])) {
        const [ax, ay] = vSvet(0, 0), [bx, by] = vSvet(vw, vh), X = ox(i), Y = oy(i);
        if (b.x0 + 20 < ax - X || b.y0 + 20 < ay - Y || b.x1 + 20 > bx - X || b.y1 + 20 > by - Y) [x, y] = [(ax + bx) / 2 - X - b.w / 2, (ay + by) / 2 - Y - b.h / 2];
      }
      const v = mestoLepljenja(b, x, y, mejePremika(i));
      return dodajIzbor(i, premakni(odlozisce.poteze, v));
    },
    razveljavi,
    ponovi,
    // kapalka (funkcija 7): naslednji dotik strani vrne barvo poteze peresa pod njim (ali null); null prekliče
    kapalka(cb) {
      kapalkaCb = cb;
      oder.classList.toggle("zv-kapalka", !!cb);
      if (!cb) return;
      const prej = cb;
      kapalkaCb = (b) => (oder.classList.remove("zv-kapalka"), prej(b));
    },
    lahkoRazveljavi: () => zgodovina.length > 0,
    lahkoPonovi: () => naprej.length > 0,
    // koraki zgodovine strani st (zvezek-kosi.js: kos z njihovo potezo ostane v pomnilniku, da razveljavi deluje)
    zgodovinaStrani: (st) => [...zgodovina, ...naprej].filter((v) => v.stran === st),
    preklopiRavnilo() {
      if (ravnilo) ravnilo = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        ravnilo = { x, y, kot: 0 };
      }
      postaviRavnilo();
      return !!ravnilo;
    },
    get ravnilo() {
      return ravnilo;
    },
    // Šestilo in kotomer (ideja 11): vklop sredi zaslona, izklop.
    preklopiSestilo() {
      if (sestilo) sestilo = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        sestilo = { x, y, r: SESTILO.r };
      }
      postaviRavnilo();
      return !!sestilo;
    },
    preklopiKotomer() {
      if (kotomer) kotomer = null;
      else {
        const [x, y] = vSvet(vw / 2, vh / 2);
        kotomer = { x, y: y + KOTOMER.r / 2, kot: 0 };
      }
      postaviRavnilo();
      return !!kotomer;
    },
    get sestilo() {
      return sestilo;
    },
    get kotomer() {
      return kotomer;
    },
    unici() {
      sprostiSlike(slikeLod); // sprosti pomnilnik slik (iOS)
      ro.disconnect();
      cancelAnimationFrame(rafId);
      if (aktivna) clearTimeout(aktivna.drzi);
    },
  };
}
