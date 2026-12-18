// Tabla iz kosov, odjemalec (korak 9 neskončne table, načrt tabla-iz-kosov-nacrt.md §3, PR 3): čiste funkcije brez
// platna in omrežja (testi v test/zvezek-kosi-odjemalec.test.js). Strežnik: server/zvezek-kosi.js; kos, ključ in
// razdelitev: public/zvezek/poteza.js (KOS, kljucKosa, razdeliNaKose), da odjemalec in strežnik poteze in predmete
// dasta v iste kose. Uporabita jih shramba-kosi.js (PR 4: shrani le spremenjene kose, ob 409 združi in ponovi) in
// stran-neskoncna.js (PR 5: nalaga vidne kose in en obroč).
//
// - Ključ kosa je niz "kx,ky". Poteza gre v kos svoje prve točke, kot jo kodira zapis (četrtine točke, kot strežnik),
//   živi predmet v kos svoje lege (x, y, zaokrožene na desetinko).
// - Poteze so nespremenljive: premik, povečava in barva naredijo nov predmet (public/zvezek/stran.js zamenjane), zato
//   se kodiran zapis vsake poteze hrani v WeakMap (ob novi tabeli točk ali drugem številu točk se izračuna znova).
//   Poteze in njenih točk ne spreminjaj na mestu (s.pts[i][0] = …, s.b = …): ključ predpomnilnika je istovetnost
//   s.pts in njena dolžina, zato bi zapis (razlika, združi) ostal star. Dodajanje točk med risanjem je dovoljeno.
//   Živi predmeti se lahko spremenijo na mestu, zato se njihov zapis izračuna vsakič (jih je malo).
// - Niz kosa (zapisKosa().niz) je kanoničen: JSON.stringify({ v: 1, poteze, predmeti }) iz zapisov potez (vZapis) in
//   predmetov (predmetIzZapisa, kot shramba.js zapis). Shramba hrani niz vsakega kosa ob zadnjem shranjevanju
//   (osnova); razlika primerja z njim.
// - Trismerno združevanje kosa (zdruzi): rezultat = strežnik − (osnova − lokalno) + ((lokalno − osnova) − (strežnik −
//   osnova)), na kanoničnih nizih potez (večkratna množica: enaka poteza dvakrat šteje dvakrat) in predmetov. Lokalne
//   poteze in predmeti, ki ostanejo, obdržijo istovetnost (razveljavi in ponovi delata naprej); nove s strežnika so
//   novi predmeti.
// - Razveljavi po združitvi: poteze, ki jo je zbrisala druga naprava, v seznamu ni več; zato stran.js uporabi
//   odstranjuje z odstrani (poteza.js), ne s splice(indexOf(x), 1), ki bi pri -1 zbrisal zadnjo potezo.
import { KOS, OB_MAX, mejeVsebine, vZapis, izZapisa, kljucKosa, razdeliNaKose, okvir } from "./poteza.js";
import { predmetIzZapisa } from "./evklid.js";

export const kljuc = (kx, ky) => `${kx},${ky}`;
export const izKljuca = (k) => k.split(",").map(Number);

// Privzete meje zapisa: cela tabla (±OB_MAX). Shramba poda meje iz pokrijVsebino (kot shramba.js zapis).
const CELA_TABLA = Object.freeze([-OB_MAX, -OB_MAX, OB_MAX, OB_MAX]);
const BREZ_MEJ = [-Infinity, -Infinity, Infinity, Infinity];
const VELIKOST = mejeVsebine("neskoncna");

// --- zapis poteze in predmeta ---
const zapisi = new WeakMap(); // poteza → { pts, n, z, niz, okv }
// Kodiran zapis poteze { z, niz } (z kot vZapis(s, meje)). V WeakMap gre zapis brez vpenjanja; točke dlje od meje z
// robom 90 kodiraj vpne (kot shramba.js zapis), tak zapis se izračuna sproti (ne bi se smelo zgoditi: pokrijVsebino).
export function zapisPoteze(s, meje = CELA_TABLA) {
  let c = zapisi.get(s);
  if (!c || c.pts !== s.pts || c.n !== s.pts.length) {
    const z = vZapis(s, BREZ_MEJ);
    c = { pts: s.pts, n: s.pts.length, z, niz: JSON.stringify(z), okv: okvir(s.pts) };
    zapisi.set(s, c);
  }
  const o = c.okv;
  if (o.x0 < meje[0] - 90 || o.y0 < meje[1] - 90 || o.x1 > meje[2] + 90 || o.y1 > meje[3] + 90) {
    const z = vZapis(s, meje);
    return { z, niz: JSON.stringify(z) };
  }
  return c;
}
// Zapis živega predmeta { z, niz } ali null (predmet, ki ga strežnik ne bi sprejel; shramba.js ga tudi izpusti).
export function zapisPredmeta(p, meje = CELA_TABLA) {
  const z = predmetIzZapisa(p, VELIKOST, meje);
  return z && { z, niz: JSON.stringify(z) };
}
// Kos poteze v pomnilniku: po prvi kodirani točki (kot strežnik po t[0], t[1]).
export function kosPoteze(s, meje = CELA_TABLA) {
  const t = zapisPoteze(s, meje).z.t;
  return kljucKosa(t[0] / 4, t[1] / 4);
}

// --- razdelitev in razlika ---
// Poteze in predmeti v pomnilniku → Map "kx,ky" → { kx, ky, poteze, predmeti } (isti predmeti, vrstni red ostane).
export function razdeli(poteze = [], predmeti = [], { meje = CELA_TABLA } = {}) {
  return razdeliNaKose({ poteze, predmeti }, (s) => kosPoteze(s, meje));
}

// Zapis kosa: { vsebina: { v: 1, poteze, predmeti } (za PUT …/kosi), niz } ali null (prazen kos: PUT vsebina null).
// vsebina.poteze so zapisi iz predpomnilnika: samo za pošiljanje, ne spreminjaj jih.
export function zapisKosa(kos, { meje = CELA_TABLA } = {}) {
  const poteze = [], nizi = [], predmeti = [], pnizi = [];
  for (const s of kos?.poteze || []) {
    const c = zapisPoteze(s, meje);
    poteze.push(c.z);
    nizi.push(c.niz);
  }
  for (const p of kos?.predmeti || []) {
    const c = zapisPredmeta(p, meje);
    if (c) (predmeti.push(c.z), pnizi.push(c.niz));
  }
  if (!poteze.length && !predmeti.length) return null;
  return { vsebina: { v: 1, poteze, predmeti }, niz: `{"v":1,"poteze":[${nizi.join(",")}],"predmeti":[${pnizi.join(",")}]}` };
}

// Spremenjeni kosi: kosi (razdeli) proti shranjeni (Map ključ → niz ob zadnjem shranjevanju; kos, ki ga ni, je prazen).
// Vrne Map ključ → zapisKosa (null: kos je zdaj prazen in se izbriše); ključi so množica umazanih kosov.
// shranjeni sme imeti le kose, ki so naloženi v pomnilnik (kos, ki ni naložen, bi bil sicer »prazen« in izbrisan);
// v kos iz kazala, ki še ni naložen, se ne sme pisati, preden se naloži (shramba-kosi.js).
export function razlika(kosi, shranjeni, moznosti) {
  const umazani = new Map();
  for (const [k, kos] of kosi) {
    const z = zapisKosa(kos, moznosti);
    if ((z ? z.niz : null) !== (shranjeni.get(k) ?? null)) umazani.set(k, z);
  }
  for (const [k, niz] of shranjeni) if (niz != null && !kosi.has(k)) umazani.set(k, null);
  return umazani;
}

// --- trismerno združevanje ---
const stej = (nizi) => {
  const m = new Map();
  for (const n of nizi) m.set(n, (m.get(n) || 0) + 1);
  return m;
};
// Združi en kos po sporu (409): streznik je kos iz GET …/kosi ({ vsebina | null, neberljiv? }), osnova niz kosa ob
// zadnjem shranjevanju (ali null), lokalno kos v pomnilniku ({ poteze, predmeti } ali null).
// Vrne { poteze, predmeti, osnova }: osnova je kanoničen niz strežnikovega kosa (nova osnova za razliko; rezultat se
// od nje razlikuje, ko ima ta naprava kaj, česar strežnik še nima). Neberljiv kos (strežnik ga vrne praznega) ostane,
// kot je lokalno (z isto osnovo): sicer bi združitev zbrisala, kar je na napravi, PUT pa ga tako ali tako zavrne (423).
// Predmeti: kanoničen niz vsebuje id. Isti predmet (id), ki sta ga spremenili obe napravi, dobi lokalno spremembo;
// predmet, ki ga je ta naprava zbrisala, druga pa spremenila, ostane (sprememba ni izgubljena).
export function zdruzi(streznik, osnova, lokalno, { meje = CELA_TABLA } = {}) {
  if (streznik?.neberljiv) return { poteze: (lokalno?.poteze || []).slice(), predmeti: (lokalno?.predmeti || []).slice(), osnova: osnova ?? null };
  const b = osnova ? JSON.parse(osnova) : { poteze: [], predmeti: [] };
  const v = streznik?.vsebina || { poteze: [], predmeti: [] };

  // poteze: trismerno na večkratni množici nizov. Za vsak niz: rezultat = (S − (B − L)⁺) + max(0, (L − B)⁺ − (S − B)⁺)
  // (S strežnik, B osnova, L lokalno). Drugi člen doda lokalno dodane, ki jih strežnik še nima: lokalni dvojnik poteze iz
  // osnove ostane, poteza iz izgubljenega odgovora (prejšnji PUT je uspel, strežnik jo že ima) pa se ne podvoji.
  const lok = (lokalno?.poteze || []).map((s) => [zapisPoteze(s, meje).niz, s]);
  const sZapisi = (v.poteze || []).map((z) => {
    const nova = izZapisa(z);
    return [zapisPoteze(nova, meje).niz, nova];
  });
  const nB = stej(b.poteze.map((z) => JSON.stringify(z)));
  const nL = stej(lok.map(([n]) => n));
  const nS = stej(sZapisi.map(([n]) => n));
  const izbrisane = new Map(), dodatne = new Map();
  for (const [n, c] of nB) if (c > (nL.get(n) || 0)) izbrisane.set(n, c - (nL.get(n) || 0));
  for (const [n, c] of nL) {
    const k = Math.max(0, c - (nB.get(n) || 0)) - Math.max(0, (nS.get(n) || 0) - (nB.get(n) || 0));
    if (k > 0) dodatne.set(n, k);
  }
  const prosti = new Map(); // niz → lokalne poteze tega niza, ki še niso v rezultatu (po vrsti)
  for (const [n, s] of lok) prosti.has(n) ? prosti.get(n).push(s) : prosti.set(n, [s]);
  const poteze = [], sNizi = [];
  for (const [n, nova] of sZapisi) {
    sNizi.push(n);
    if (izbrisane.get(n) > 0) {
      izbrisane.set(n, izbrisane.get(n) - 1); // ta naprava jo je zbrisala
      continue;
    }
    poteze.push(prosti.get(n)?.shift() || nova); // lokalna poteza z istim zapisom obdrži istovetnost
  }
  // lokalno dodane, ki jih strežnik še nima (po lokalnem vrstnem redu)
  for (const [n, s] of lok) {
    const ostanek = prosti.get(n);
    const k = ostanek.indexOf(s);
    if (k < 0 || !(dodatne.get(n) > 0)) continue;
    ostanek.splice(k, 1);
    poteze.push(s);
    dodatne.set(n, dodatne.get(n) - 1);
  }

  // predmeti: množica nizov; lokalno neveljaven predmet (brez zapisa) ostane le na napravi
  const pB = new Set(b.predmeti.map((p) => JSON.stringify(p)));
  const pLok = (lokalno?.predmeti || []).map((p) => [zapisPredmeta(p, meje)?.niz ?? null, p]);
  const pL = new Set(pLok.map(([n]) => n).filter(Boolean));
  const poNizu = new Map(pLok.filter(([n]) => n).map(([n, p]) => [n, p]));
  const dodaniP = pLok.filter(([n]) => n === null || !pB.has(n));
  const spremenjeniId = new Set(dodaniP.map(([, p]) => p?.id));
  const predmeti = [], uporabljeni = new Set(), pNizi = [];
  for (const z of v.predmeti || []) {
    const c = zapisPredmeta(z, meje);
    if (!c) continue;
    pNizi.push(c.niz);
    if (pB.has(c.niz) && !pL.has(c.niz)) continue; // osnova − lokalno: zbrisan ali spremenjen na tej napravi
    const p = poNizu.get(c.niz);
    if (p && !uporabljeni.has(p)) (predmeti.push(p), uporabljeni.add(p));
    else if (!spremenjeniId.has(c.z.id)) predmeti.push(c.z); // isti id spremenjen tudi tu: velja lokalni
  }
  for (const [, p] of dodaniP) if (!uporabljeni.has(p)) (predmeti.push(p), uporabljeni.add(p));

  const osnovaS = sNizi.length || pNizi.length ? `{"v":1,"poteze":[${sNizi.join(",")}],"predmeti":[${pNizi.join(",")}]}` : null;
  return { poteze, predmeti, osnova: osnovaS };
}

// --- dvojniki predmetov na tabli ---
// Id živega predmeta je edinstven na tabli (strežnik zavrne zapis, po katerem bi bil v dveh kosih: 409 z drugim kosom).
// Dvojnik nastane, ko sta dve napravi isti predmet premaknili v različna kosa: po nalaganju ali združitvi je v pomnilniku
// dvakrat. Vrne Set predmetov, ki naj gredo iz strani (en predmet na id ostane): ostane kopija, ki je na tej napravi
// spremenjena glede na osnovo svojega kosa ali je samo na napravi (lokalno zmaga, kot v zdruzi; med več takimi prva);
// sicer kopija strežnika iz kosa z najvišjo različico (zadnji zapis). osnova(k) → { razlicica, niz } naloženega kosa ali
// undefined (kos ni naložen: predmet je samo na napravi). Kos, ki kopijo izgubi, je s tem umazan (izbris gre na strežnik).
export function dvojniki(predmeti, osnova, { meje = CELA_TABLA } = {}) {
  const poId = new Map();
  for (const p of predmeti || []) if (typeof p?.id === "string") poId.has(p.id) ? poId.get(p.id).push(p) : poId.set(p.id, [p]);
  const ven = new Set();
  const nizi = new Map(); // ključ kosa → Set nizov predmetov osnove
  const vOsnovi = (k) => {
    if (!nizi.has(k)) {
      const n = osnova(k)?.niz;
      nizi.set(k, new Set(n ? JSON.parse(n).predmeti.map((x) => JSON.stringify(x)) : []));
    }
    return nizi.get(k);
  };
  for (const kopije of poId.values()) {
    if (kopije.length < 2) continue;
    const o = kopije.map((p) => {
      const k = kljuc(...kljucKosa(p.x, p.y));
      const niz = zapisPredmeta(p, meje)?.niz;
      return { p, lokalna: !osnova(k) || !niz || !vOsnovi(k).has(niz), razlicica: osnova(k)?.razlicica || 0 };
    });
    const obdrzi = o.find((x) => x.lokalna) || o.reduce((a, b) => (b.razlicica > a.razlicica ? b : a));
    for (const x of o) if (x !== obdrzi) ven.add(x.p);
  }
  return ven;
}

// --- vidni kosi ---
// Kosi za nalaganje: kazalo [[kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n]] (server/zvezek-kosi.js kazalo),
// okno [x0, y0, x1, y1] v točkah strani. Najprej vidni (okvir črnila seka okno, razširjeno za rob; tako pride zraven
// tudi dolga poteza, ki v okno seže iz sosednjega kosa), nato en obroč: kosi v celicah ob oknu (kos 1 celico stran)
// ali z okvirjem črnila do KOS točk od okna. Kosa, ki ga ni v kazalu, ni (prazen), zato ga ni na seznamu.
export function vidniKosi(kazalo, okno, rob = 0) {
  const [x0, y0, x1, y1] = okno;
  const kx0 = Math.floor(x0 / KOS), ky0 = Math.floor(y0 / KOS), kx1 = Math.floor(x1 / KOS), ky1 = Math.floor(y1 / KOS);
  const seka = (v, r) => v[4] != null && v[4] <= x1 + r && v[6] >= x0 - r && v[5] <= y1 + r && v[7] >= y0 - r;
  const vidni = [], obroc = [];
  for (const v of kazalo || []) {
    const [kx, ky] = v;
    const vCelici = kx >= kx0 && kx <= kx1 && ky >= ky0 && ky <= ky1;
    if (seka(v, rob) || (vCelici && v[4] == null)) vidni.push(kljuc(kx, ky));
    else if ((kx >= kx0 - 1 && kx <= kx1 + 1 && ky >= ky0 - 1 && ky <= ky1 + 1) || seka(v, rob + KOS)) obroc.push(kljuc(kx, ky));
  }
  return [...vidni, ...obroc];
}
