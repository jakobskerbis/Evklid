// Zravnaj rokopis (ideja 47): izbor z lasom (ena ali več vrstic zapisa) dobi ravne vrstice. Brez AI, le geometrija:
//  1. poteze se razvrstijo: znak (črka, tudi mala, števka, znak), drobno (pika nad i, vejica), črta (ulomkova črta,
//     podčrtaj), kratka (črta čez eno števko ali minus), oznaka (označevalec) in skica (dolga neravna poteza, lik z
//     ravnilom, os grafa);
//  2. ulomek (črta s števcem in imenovalcem tik nad in pod njo, tudi ½) je ena celota; vrstice nastanejo od leve proti
//     desni (znak k vrstici, ki ji je po višini najbližji); pike, meje integrala in podobno gredo k najbližji vrstici;
//  3. naklon vsake vrstice posebej iz osnovnice (najnižja točka črk; repki g, j, y in indeksi so osamelci); kadar so
//     vse vrstice nagnjene enako, se najprej razdelijo po skupnem naklonu, da se tesne poševne vrstice ne zlijejo;
//     vrstica se zasuka okoli svoje sredine; poteze z ravnilom se le premaknejo;
//  4. beseda polne višine, ki je ušla gor ali dol (več kot 0,4 višine črke), se vrne; majhni deli gredo z besedo pred njimi;
//  5. na papirju s črtami ali karom osnovnica sede na najbližjo prosto črto v svojem stolpcu (vrstice po vrsti, ne na
//     črto, kjer je že drug zapis); naslov nad prvo črto ostane, kjer je.
// Vrstica s skico, pod trakom, ob zavitem oklepaju (sistem enačb) ali le s pikami ostane, kot je. Črke ostanejo
// učenčeve (brez lepopisa in glajenja); ponovljen ukaz ne spremeni ničesar. Čiste funkcije (test/zvezek-zravnaj.test.js);
// stran.js izborZravnaj zapiše spremembo v zgodovino.
import { okvir } from "./poteza.js";
import { KARO, CRTE, vrstaPapirja, PREDLOGE_STRANI } from "./oblike.js";

export const ZRAVNAJ = Object.freeze({ najvecKot: 20, najmanjKot: 0.8, beseda: 0.7, majhna: 0.35, polna: 0.8, ubeg: 0.4, nadCrto: 2, premik: 0.5, dolga: 4.5, ploska: 0.35, okno: 0.75, kratka: 0.5, osamelec: 0.2 });

const RAD = Math.PI / 180;
const mediana = (a) => {
  if (!a.length) return 0;
  const s = [...a].sort((p, q) => p - q);
  return s.length % 2 ? s[(s.length - 1) / 2] : (s[s.length / 2 - 1] + s[s.length / 2]) / 2;
};
// zgornji kvartil: višina črke (mediana bi pri =, −, + in polovicah x dala pol višine)
const kvartil = (a) => {
  if (!a.length) return 0;
  const s = [...a].sort((p, q) => p - q);
  return s[Math.min(s.length - 1, Math.floor(s.length * 0.75))];
};
const unija = (bb) => {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const b of bb) (x0 = Math.min(x0, b.x0)), (y0 = Math.min(y0, b.y0)), (x1 = Math.max(x1, b.x1)), (y1 = Math.max(y1, b.y1));
  return { x0, y0, x1, y1, w: x1 - x0, h: y1 - y0 };
};
const sekata = (a, b) => a.x0 <= b.x1 && b.x0 <= a.x1 && a.y0 <= b.y1 && b.y0 <= a.y1;

// Razmik črt papirja, na katere sede osnovnica, ali 0 (prazen papir in predloge strani: Cornell, plan, poročilo imajo
// svoje vrstice in glave, zato tam vrstica postane le ravna).
export function korakCrt(predloga) {
  if (PREDLOGE_STRANI.includes(predloga)) return 0;
  if (predloga === "sirok") return 2 * KARO;
  const v = vrstaPapirja(predloga);
  return v === "crte" ? CRTE : v === "karo" ? KARO : 0;
}
// Prva črta za pisanje: na strani pod glavo (papir s črtami) oziroma prva črta mreže pod robom; na neskončni tabli
// (Y0: zgornji rob obsega, stran-risanje.js risiPapir riše črte čez ves obseg brez glave) prva črta pod robom obsega.
export const prvaCrta = (predloga, korak, Y0 = null) => (Y0 != null ? (Math.floor(Y0 / korak) + 1) * korak : vrstaPapirja(predloga) === "crte" ? 3 * CRTE : korak);

// Naklon (stopinje) robustne premice skozi točke [x, y]: mediana naklonov parov, vsaj dx narazen (Theil–Sen).
export function naklonTock(t, dx = 1) {
  // največ 60 točk (enakomerno): mediana naklonov ~1800 parov je dovolj natančna in hitra
  if (t.length > 60) t = Array.from({ length: 60 }, (_, i) => t[Math.floor((i * t.length) / 60)]);
  const k = [];
  for (let i = 0; i < t.length; i++) for (let j = i + 1; j < t.length; j++) if (Math.abs(t[j][0] - t[i][0]) >= dx) k.push((t[j][1] - t[i][1]) / (t[j][0] - t[i][0]));
  return k.length ? Math.atan(mediana(k)) / RAD : 0;
}
// Osnovnica: najnižja točka vsake črke (repki g, j, y in znak integrala so osamelci, mediana naklonov jih ne upošteva).
// Najnižja točka se ob majhnem zasuku skoraj ne premakne, zato je ocena stabilna (ponovljen ukaz ne zasuka še enkrat).
const dnoCrk = (poteze) => poteze.map((s) => s.pts.reduce((a, p) => (p[1] > a[1] ? p : a), s.pts[0]));

// Točke osnovnice vrstice: dno črk (ne v ulomku, ne drobnih), za ulomek točka pol črke pod njegovo črto. Repki (g, j,
// y), indeksi in dvignjeni deli so od grobe premice dlje kot 0,3 višine črke in ne štejejo.
function osnovnica(deli, hv) {
  const t = dnoCrk(deli.filter((d) => d.v === "znak" && !d.u && d.b.h >= ZRAVNAJ.majhna * hv).map((d) => ({ pts: d.pts || d.s.pts })));
  for (const d of deli) if (d.u && (d.v === "crta" || d.v === "kratka")) t.push([(d.b.x0 + d.b.x1) / 2, (d.b.y0 + d.b.y1) / 2 + 0.5 * hv]);
  if (t.length < 4) return t;
  const k = Math.tan(naklonTock(t, hv) * RAD);
  const n = mediana(t.map(([x, y]) => y - k * x));
  const ostane = t.filter(([x, y]) => Math.abs(y - k * x - n) <= ZRAVNAJ.osamelec * hv);
  return ostane.length >= 4 ? ostane : t;
}
const razponX = (t) => (t.length ? Math.max(...t.map((p) => p[0])) - Math.min(...t.map((p) => p[0])) : 0);

const zasukaj = (pts, mx, my, kot) => {
  const c = Math.cos(-kot * RAD), s = Math.sin(-kot * RAD);
  return pts.map(([x, y, ...r]) => [mx + (x - mx) * c - (y - my) * s, my + (x - mx) * s + (y - my) * c, ...r]);
};
const zamakni = (pts, dx, dy) => (dx || dy ? pts.map(([x, y, ...r]) => [x + dx, y + dy, ...r]) : pts);

// Vrsta poteze glede na višino črke h.
function vrsta(s, b, h) {
  if (s.o === "oznacevalec") return "oznaka"; // označevalec gre z vrstico, ki jo prekriva
  const m = Math.max(b.w, b.h), ploska = b.h <= ZRAVNAJ.ploska * h;
  if (m > ZRAVNAJ.dolga * h) return ploska ? "crta" : "skica";
  if (s.r && !ploska && b.w > ZRAVNAJ.ploska * h) return "skica"; // lik ali poševna črta z ravnilom
  if (m < ZRAVNAJ.majhna * h) return "drobno";
  if (ploska && b.w >= 1.2 * h) return "crta";
  if (ploska && b.w >= ZRAVNAJ.kratka * h) return "kratka"; // kratka ulomkova črta (½) ali minus
  return "znak";
}

// Vrstice izbora. r: [{ s, b }] (b okvir v koordinatah po skupnem naklonu), h višina črke, delitev: x delitve strani
// (stranski račun desno ni del vrstice levo) ali null. Vrne vrstice od zgoraj navzdol: [{ deli: [{ s, b, v }] }].
// pisano: dolga nizka poteza brez ravnila (pisana beseda v eni potezi) je črka, ne skica (preveri črkovanje, ideja 48)
export function vrsticeRokopisa(r, h, { delitev = null, pisano = false } = {}) {
  // vrsta po izvirnem okvirju (b0): poševna črta skice po skupnem zasuku ni ploska
  const deli = r.map((x) => {
    const b = x.b0 || x.b, v = vrsta(x.s, b, h);
    return { ...x, v: pisano && v === "skica" && !x.s.r && b.h > ZRAVNAJ.ploska * h && b.h <= 1.6 * h ? "znak" : v };
  });
  const stran = (b) => (delitev != null && (b.x0 + b.x1) / 2 >= delitev ? 1 : 0);
  // ulomki: ploska črta z zapisom tik nad njo in tik pod njo (podčrtaj ali minus nima obeh)
  const vUlomku = new Set();
  const enote = [];
  for (const c of deli) {
    if ((c.v !== "crta" && c.v !== "kratka") || vUlomku.has(c)) continue;
    // kratka črta (en števec nad njo): števec in imenovalec tik ob črti in na njeni sredini, sicer je minus
    const kratka = c.v === "kratka", blizu = (kratka ? 0.45 : 0.8) * h;
    const v = c.b.w, nad = [], pod = [];
    for (const d of deli) {
      if (d === c || vUlomku.has(d) || (d.v !== "znak" && d.v !== "drobno" && d.v !== "kratka")) continue;
      const sx = (d.b.x0 + d.b.x1) / 2;
      if (sx < c.b.x0 - 0.1 * v || sx > c.b.x1 + 0.1 * v) continue;
      if (d.b.y1 <= c.b.y0 + 2 && c.b.y0 - d.b.y1 <= blizu) nad.push(d);
      else if (d.b.y0 >= c.b.y1 - 2 && d.b.y0 - c.b.y1 <= blizu) pod.push(d);
    }
    if (!nad.some((d) => d.v === "znak") || !pod.some((d) => d.v === "znak")) continue;
    // ulomek, ne podčrtaj med vrsticama: zapis levo ali desno v višini črte ali števec in imenovalec na sredini črte
    const cy = (c.b.y0 + c.b.y1) / 2, sc = (c.b.x0 + c.b.x1) / 2;
    const vVrsti = deli.some((d) => d.v === "znak" && (d.b.x1 < c.b.x0 || d.b.x0 > c.b.x1) && d.b.x0 - c.b.x1 < 2 * h && c.b.x0 - d.b.x1 < 2 * h && d.b.y0 < cy && d.b.y1 > cy);
    const naSredini = [nad, pod].every((a) => {
      const o = unija(a.map((d) => d.b));
      return o.w <= (kratka ? 1.3 : 1.05) * v && Math.abs((o.x0 + o.x1) / 2 - sc) <= (kratka ? 0.25 : 0.15) * v;
    });
    if (kratka ? !naSredini : !vVrsti && !naSredini) continue;
    // še deli, ki so v okvirju števca ali imenovalca (minus v »x − 1« je dlje od črte kot črke ob njej)
    for (const o of [unija(nad.map((d) => d.b)), unija(pod.map((d) => d.b))])
      for (const d of deli) {
        if (d === c || vUlomku.has(d) || nad.includes(d) || pod.includes(d) || (d.v !== "znak" && d.v !== "drobno" && d.v !== "kratka")) continue;
        const sx = (d.b.x0 + d.b.x1) / 2, sy = (d.b.y0 + d.b.y1) / 2;
        if (sx >= o.x0 && sx <= o.x1 && sy >= o.y0 && sy <= o.y1) (sy < c.b.y0 ? nad : pod).push(d);
      }
    for (const d of [c, ...nad, ...pod]) vUlomku.add(d);
    enote.push({ deli: [c, ...nad, ...pod], b: unija([c, ...nad, ...pod].map((d) => d.b)), cy: (c.b.y0 + c.b.y1) / 2, polna: true });
  }
  // kratka črta, ki ni ulomek, je minus (znak v vrstici)
  for (const d of deli) if (d.v === "kratka" && !vUlomku.has(d)) d.v = "znak";
  for (const d of deli) if (d.v === "znak" && !vUlomku.has(d)) enote.push({ deli: [d], b: d.b, cy: (d.b.y0 + d.b.y1) / 2, polna: d.b.h >= ZRAVNAJ.polna * h });
  // vrstice: enote od leve proti desni, k vrstici na isti strani delitve, ki ji je po višini najbližja. Majhna enota
  // ob visokem znaku (meja integrala ali vsote) gre k njegovi vrstici, da ne začne svoje, ki bi pritegnila naslednje črke.
  enote.sort((a, b) => a.b.x0 - b.b.x0 || a.cy - b.cy);
  const vrstice = [];
  for (const e of enote) {
    let naj = null, d = Infinity;
    for (const v of vrstice) {
      // čez delitev strani le, kadar ni presledka (stavek čez rdečo črto ostane ena vrstica)
      if ((v.stran !== stran(e.b) && e.b.x0 - v.x1 >= 1.5 * h) || e.b.x0 - v.x1 > 6 * h) continue;
      const dd = Math.abs(e.cy - v.cy);
      const obVisokem = !e.polna && v.visok && e.b.x0 - v.visok.x1 <= h && e.cy >= v.visok.y0 && e.cy <= v.visok.y1;
      if ((dd <= ZRAVNAJ.okno * h || obVisokem) && dd < d) (naj = v), (d = dd);
    }
    const visok = e.b.h >= 1.5 * h ? e.b : null;
    // sredina vrstice je mediana sredin črk polne višine in ulomkov (eksponent, indeks, x in vejica je ne premaknejo)
    if (naj) {
      naj.deli.push(...e.deli);
      naj.x1 = Math.max(naj.x1, e.b.x1);
      if (e.polna) (naj.cs = naj.cs.slice(-2)).push(e.cy), (naj.cy = mediana(naj.cs)), (naj.visok = visok || naj.visok);
    } else vrstice.push({ deli: [...e.deli], cy: e.cy, cs: [e.cy], x1: e.b.x1, stran: stran(e.b), visok });
  }
  // ostalo (pike, meje, minus, podčrtaj, skice) k najbližji vrstici, ki jo vodoravno prekriva; daleč od vseh: svoja
  const ok = (v) => unija(v.deli.map((x) => x.b));
  const ostalo = deli.filter((d) => !vUlomku.has(d) && d.v !== "znak");
  // okvirji in črke vrstic pred razvrščanjem (rezultat ni odvisen od vrstnega reda); pika, strešica, alineja gre k
  // vrstici, katere sredina (iz črk v bližini) ji je najbližja; podčrtaj, skica in oznaka k najbližjemu okvirju
  const okvirji = new Map(vrstice.map((v) => [v, ok(v)]));
  const crkeV = new Map(vrstice.map((v) => [v, v.deli.filter((x) => x.v === "znak").map((x) => [(x.b.x0 + x.b.x1) / 2, (x.b.y0 + x.b.y1) / 2])]));
  const sredinaPri = (v, x) => {
    const c = crkeV.get(v);
    if (!c?.length) return null;
    return mediana([...c].sort((p, q) => Math.abs(p[0] - x) - Math.abs(q[0] - x)).slice(0, 3).map((t) => t[1]));
  };
  for (const d of ostalo) {
    const sx = (d.b.x0 + d.b.x1) / 2, sy = (d.b.y0 + d.b.y1) / 2, drobno = d.v === "drobno";
    let naj = null, raz = Infinity;
    for (const v of vrstice) {
      const b = okvirji.get(v);
      if (!b || sx < b.x0 - (drobno ? 2 : 1) * h || sx > b.x1 + h) continue;
      const c = drobno ? sredinaPri(v, sx) : null;
      const r = c != null ? Math.max(0, Math.abs(sy - c) - 0.5 * h) : sy < b.y0 ? b.y0 - sy : sy > b.y1 ? sy - b.y1 : 0;
      if (r < raz) (raz = r), (naj = v);
    }
    if (naj && raz <= 2 * h) naj.deli.push(d);
    else vrstice.push({ deli: [d], cy: sy, x1: d.b.x1, stran: stran(d.b) });
  }
  // kratka »vrstica« tik nad ali pod drugo (meji integrala ali vsote, ločen indeks): k njej
  for (let spremembe = true; spremembe; ) {
    spremembe = false;
    for (const v of vrstice) {
      const a = ok(v);
      // vrstica s črko polne višine (kratka zadnja vrstica, »= 5«) ostane svoja
      if (v.deli.some((x) => x.v === "znak" && x.b.h >= ZRAVNAJ.polna * h) || a.w >= 3 * h) continue;
      const sx = (a.x0 + a.x1) / 2;
      const m = vrstice.find((q) => {
        if (q === v) return false;
        const b = ok(q);
        // tik ob njej (presledek med okvirjema do tretjine črke): ločena kratka vrstica pod njo (»x =«) ostane svoja
        return sx >= b.x0 - h && sx <= b.x1 + h && Math.max(a.y0 - b.y1, b.y0 - a.y1, 0) <= 0.35 * h && b.w > a.w;
      });
      if (!m) continue;
      m.deli.push(...v.deli);
      vrstice.splice(vrstice.indexOf(v), 1);
      spremembe = true;
      break;
    }
  }
  return vrstice.map((v) => ({ deli: v.deli.map((d) => ({ ...d, u: vUlomku.has(d) })), stran: v.stran })).sort((p, q) => ok(p).y0 - ok(q).y0);
}

// poteze: izbor (s.pts [x, y, ...]); predloga strani; H višina strani (spodnji rob); Y0: zgornji rob obsega neskončne
// table (null: stran, prva črta po predlogi); delitev: x delitve strani ali null;
// ostale: druge poteze strani (črte z njihovim zapisom so zasedene, trak nad vrstico jo pusti, kot je).
// Vrne { nove (poravnan z vhodom; nespremenjena poteza je isti predmet), spremenjenih, vrstic, skic }.
export function zravnajRokopis(poteze, { predloga = "prazno", H = 1120, Y0 = null, delitev = null, ostale = [] } = {}) {
  const nove = [...poteze];
  const idx = new Map(poteze.map((s, i) => [s, i]));
  const korak = korakCrt(predloga);
  const zapis = poteze.filter((s) => s.pts?.length && s.o !== "trak");
  const pisava = zapis.filter((s) => s.o !== "oznacevalec");
  const trakovi = [...poteze, ...ostale].filter((s) => s.o === "trak" && s.pts?.length).map((s) => {
    const b = okvir(s.pts), r = (s.d ?? 0) + 6;
    return { x0: b.x0 - r, y0: b.y0 - r, x1: b.x1 + r, y1: b.y1 + r };
  });
  if (!zapis.length) return { nove, spremenjenih: 0, vrstic: 0, skic: 0 };
  const visine = pisava.map((s) => okvir(s.pts)).filter((b) => b.h > 2 && Math.max(b.w, b.h) < 120).map((b) => b.h);
  const h = Math.max(6, kvartil(visine) || 16);
  // 1. vrstice brez zasuka; skupni naklon je mediana naklonov teh vrstic (Theil–Sen čez vse vrstice skupaj bi pri
  // vrsticah različnih dolžin vodili pari točk iz različnih vrstic). Pri večjem naklonu se vrstice razdelijo še enkrat
  // po zasuku, da se poševne sosednje vrstice ne zlijejo.
  const r0 = zapis.map((s) => ({ s, b0: okvir(s.pts), b: okvir(s.pts) }));
  let vrstice = vrsticeRokopisa(r0, h, { delitev });
  const skupni = (() => {
    const koti = [];
    for (const v of vrstice) {
      const hv = Math.max(6, kvartil(v.deli.filter((d) => d.v === "znak").map((d) => d.b.h)));
      const t = osnovnica(v.deli, hv);
      if (t.length >= 4 && razponX(t) >= 3 * hv) koti.push(naklonTock(t, hv));
    }
    const k = mediana(koti);
    // le kadar se vrstice ujemajo (pisane z isto roko pod istim kotom); različno nagnjene vrstice ostanejo, kot so,
    // saj bi skupni zasuk bolj nagnil tiste, ki so nagnjene drugače
    const odmik = mediana(koti.map((x) => Math.abs(x - k)));
    return Math.abs(k) >= 2 && Math.abs(k) <= ZRAVNAJ.najvecKot && odmik <= 2 ? k : 0;
  })();
  if (skupni) {
    const ok0 = unija(r0.map((x) => x.b0)), mx0 = (ok0.x0 + ok0.x1) / 2, my0 = (ok0.y0 + ok0.y1) / 2;
    vrstice = vrsticeRokopisa(zapis.map((s) => ({ s, b0: okvir(s.pts), b: okvir(zasukaj(s.pts, mx0, my0, skupni)) })), h, { delitev });
  }
  // stolpec (levo ali desno od delitve strani): vsak ima svoje zasedene črte in svojo prejšnjo vrstico
  const stolpec = (b) => (delitev != null && (b.x0 + b.x1) / 2 >= delitev ? 1 : 0);
  // zasedene črte: zapis zunaj izbora (osnovnica tik nad črto) le tam, kjer je (x od do): črka, ki je laso ni zajel,
  // ali opomba desno na isti črti vrstice ne zasedeta
  const zasedene = new Map();
  const zasedi = (st, crta, x0, x1) => {
    const k = `${st}:${crta}`;
    if (!zasedene.has(k)) zasedene.set(k, []);
    zasedene.get(k).push([x0, x1]);
  };
  const zasedena = (st, crta, x0, x1) => (zasedene.get(`${st}:${crta}`) || []).some(([a, b]) => a < x1 && x0 < b);
  if (korak)
    for (const s of ostale) {
      if (s.o !== "pero" || !s.pts?.length) continue;
      const b = s.okvir || okvir(s.pts);
      if (b.h > 2 && b.h <= 2.5 * korak) zasedi(stolpec(b), Math.round(b.y1 / korak) * korak, b.x0, b.x1);
    }
  let vrstic = 0, skic = 0;
  // že postavljene vrstice v stolpcu (x od do, črta, premik): vrstica gre pod tisto, ki je nad njo (se prekrivata po x);
  // dva bloka drug ob drugem (račun levo, opomba desno) se ne porivata navzdol
  const postavljene = [[], []];
  const nadNjo = (st, o) => postavljene[st].filter((p) => p.x0 < o.x1 && o.x0 < p.x1);
  const imaSkico = vrstice.some((v) => v.deli.some((d) => d.v === "skica"));
  // visok ozek zavit ali velik oklepaj (sistem enačb, matrika): sega čez vsaj dve vrstici; te ostanejo, kot so
  const okvirBrez = (v, k) => unija(v.deli.filter((d) => d !== k).map((d) => d.b0 || d.b));
  const prekriva = (o, k) => o.h > 0 && Math.min(o.y1, k.y1) - Math.max(o.y0, k.y0) >= 0.5 * Math.min(o.h, k.h);
  const obOklepaju = new Set();
  for (const v of vrstice)
    for (const k of v.deli) {
      const b = k.b0 || k.b;
      if ((k.v !== "skica" && k.v !== "znak") || b.h < 1.5 * h || b.w > 0.5 * b.h) continue;
      const ob = vrstice.filter((q) => {
        if (q === v) return true;
        const o = okvirBrez(q, k);
        return prekriva(o, b) && ((o.x0 >= b.x1 - h && o.x0 <= b.x1 + 2 * h) || (o.x1 <= b.x0 + h && o.x1 >= b.x0 - 2 * h));
      });
      if (ob.filter((q) => q.deli.some((d) => d !== k)).length >= 2) for (const q of ob) obOklepaju.add(q);
    }
  // koraki 3 in 4 za vse vrstice, nato 5 (gostota se meri na že zravnanih vrsticah, zato drugi pritisk odloči enako)
  const pripravljene = [];
  for (const vr of vrstice) {
    const vrstica = vr.deli.map((d) => d.s);
    const ok = unija(vrstica.map((s) => okvir(s.pts)));
    // vrstica s skico, pod trakom ali brez črk ostane
    if (vr.deli.some((d) => d.v === "skica")) {
      skic++;
      continue;
    }
    if (!vr.deli.some((d) => d.v === "znak") || trakovi.some((t) => sekata(t, ok))) continue;
    if (obOklepaju.has(vr)) {
      skic++;
      continue;
    }
    const znaki = vr.deli.filter((d) => d.v === "znak").map((d) => d.s);
    // izbor s skico (lik, graf, puščica): oznake ob njej (A, B, x, y, F) niso vrstice in ostanejo
    if (imaSkico && znaki.length < 3) continue;
    const hv = Math.max(6, kvartil(znaki.map((s) => okvir(s.pts).h)));
    const st = vr.stran ?? stolpec(ok);
    // 3. naklon iz osnovnice (ulomek s točko pod svojo črto); zasuk okoli sredine vrstice; poteze z ravnilom se le premaknejo
    const tocke = osnovnica(vr.deli.map((d) => ({ ...d, b: okvir(d.s.pts) })), hv);
    const kot = tocke.length >= 4 && razponX(tocke) >= 3 * hv ? naklonTock(tocke, hv) : 0;
    const zasuk = Math.abs(kot) >= ZRAVNAJ.najmanjKot && Math.abs(kot) <= ZRAVNAJ.najvecKot ? kot : 0;
    const mx = (ok.x0 + ok.x1) / 2, my = (ok.y0 + ok.y1) / 2;
    const deli = vr.deli.map((d) => {
      let pts = d.s.pts;
      if (zasuk && d.s.r) {
        const b = okvir(pts), [[cx, cy]] = zasukaj([[(b.x0 + b.x1) / 2, (b.y0 + b.y1) / 2]], mx, my, zasuk);
        pts = zamakni(pts, cx - (b.x0 + b.x1) / 2, cy - (b.y0 + b.y1) / 2);
      } else if (zasuk) pts = zasukaj(pts, mx, my, zasuk);
      return { s: d.s, v: d.v, u: d.u, pts, b: okvir(pts) };
    });
    // 4. beseda polne višine, ki je ušla iz vrstice, se vrne; majhni deli gredo z besedo pred njimi
    // sredina besede: mediana sredin njenih črk (eksponent ali repek je ne premakne)
    const bs = besede(deli, Math.max(8, ZRAVNAJ.beseda * hv)).map((b) => {
      const o = unija(b.map((d) => d.b));
      const crke = b.filter((d) => d.v === "znak" && !d.u && d.b.h >= ZRAVNAJ.majhna * hv);
      // ulomek: sredina je njegova črta (števec in imenovalec sta nad in pod vrstico)
      const crte = b.filter((d) => d.u && (d.v === "crta" || d.v === "kratka"));
      if (crte.length) return { b, polna: true, c: mediana(crte.map((d) => (d.b.y0 + d.b.y1) / 2)) };
      return { b, polna: o.h >= ZRAVNAJ.polna * hv && o.w >= hv && crke.length > 0, c: crke.length ? mediana(crke.map((d) => (d.b.y0 + d.b.y1) / 2)) : (o.y0 + o.y1) / 2 };
    });
    const sredina = mediana(bs.filter((x) => x.polna).map((x) => x.c));
    let prejsnji = 0;
    for (const x of bs) {
      // majhna beseda v višini vrstice (+, =, −) ostane; dvignjena ali spuščena (eksponent, indeks) gre s prejšnjo
      const dy = !x.polna ? (Math.abs(x.c - sredina) <= ZRAVNAJ.ubeg * hv ? 0 : prejsnji) : Math.abs(sredina - x.c) > ZRAVNAJ.ubeg * hv ? sredina - x.c : 0;
      prejsnji = dy;
      if (Math.abs(dy) >= ZRAVNAJ.premik) for (const d of x.b) (d.pts = zamakni(d.pts, 0, dy)), (d.b = okvir(d.pts));
    }
    const dna = osnovnica(deli, hv).map((t) => t[1]);
    pripravljene.push({ st, hv, deli, dna, cilj: dna.length ? mediana(dna) : NaN });
  }
  // vrstice, pisane gosteje od črt (razmik osnovnic pod 0,7 razmika črt): le zravnaj, brez pripenjanja na črte
  const gosto = (() => {
    if (!korak) return false;
    const dna = pripravljene.filter((p) => p.dna.length).map((p) => p.cilj).sort((a, b) => a - b);
    const razmiki = dna.slice(1).map((y, i) => y - dna[i]).filter((r) => r > 0.3 * h);
    return razmiki.length > 0 && mediana(razmiki) < 0.7 * korak;
  })();
  for (const { st, hv, deli, dna, cilj } of pripravljene) {
    // 5. osnovnica (mediana dna črk brez repkov in indeksov) na najbližjo prosto črto pod prejšnjo vrstico v stolpcu
    const visina = unija(deli.map((d) => d.b)).h;
    if (korak && !gosto && dna.length && hv <= 2.5 * korak && visina <= 4 * korak && cilj >= prvaCrta(predloga, korak, Y0) - 0.5 * korak) {
      const zadnjaCrta = Math.floor(H / korak) * korak;
      let crta = Math.max(prvaCrta(predloga, korak, Y0), Math.min(zadnjaCrta, Math.round(cilj / korak) * korak));
      // vrstica pod prejšnjo vsaj za višino svojih črk (na karu dve vrstici ne prideta druga na drugo)
      const nad = Math.min(cilj - unija(deli.map((d) => d.b)).y0, 2 * hv);
      const najblizja = crta;
      const ox = unija(deli.map((d) => d.b));
      const zgoraj = nadNjo(st, ox);
      const zadnja = Math.max(-Infinity, ...zgoraj.map((p) => p.crta));
      const premikPrej = zgoraj.length ? zgoraj[zgoraj.length - 1].dy : 0;
      // spodnji rob premaknjene vrstice (repki črk) ostane na strani (AUDIT-305: zadnja črta strani)
      const naStrani = (dy) => ox.y1 + dy <= H;
      const prosta = (c) => !zasedena(st, c, ox.x0, ox.x1) && c - nad >= zadnja + 2 && naStrani(c - ZRAVNAJ.nadCrto - cilj);
      while (crta <= zadnjaCrta && !prosta(crta)) crta += korak;
      // najbližja črta je zasedena: sme na naslednjo prosto (do ene črte dlje), sicer drugi pritisk premakne še enkrat
      let ok2 = crta <= zadnjaCrta && Math.abs(crta - cilj) <= (crta !== najblizja ? korak : ZRAVNAJ.okno * korak) + 2;
      if (!ok2 && premikPrej) {
        // ni proste črte blizu: črta, kamor jo prinese premik prejšnje vrstice (prvi pritisk da končno stanje)
        crta = Math.max(prvaCrta(predloga, korak, Y0), Math.round((cilj + premikPrej + ZRAVNAJ.nadCrto) / korak) * korak);
        while (crta <= zadnjaCrta && !prosta(crta)) crta += korak;
        ok2 = crta <= zadnjaCrta && Math.abs(crta - (cilj + premikPrej + ZRAVNAJ.nadCrto)) <= ZRAVNAJ.okno * korak + 2;
      }
      if (ok2) {
        zasedi(st, crta, ox.x0, ox.x1);
        const dy = crta - ZRAVNAJ.nadCrto - cilj;
        postavljene[st].push({ x0: ox.x0, x1: ox.x1, crta, dy });
        // vrstica, ki se je že zasukala ali premaknila, sede točno (sicer bi drugi pritisk dodal še ostanek)
        const ze = deli.some((d) => d.pts !== d.s.pts);
        if (Math.abs(dy) >= ZRAVNAJ.premik || (ze && dy)) for (const d of deli) (d.pts = zamakni(d.pts, 0, dy)), (d.b = okvir(d.pts));
      } else if (premikPrej && naStrani(premikPrej)) {
        // ni proste črte blizu: vrstica gre za toliko kot prejšnja v stolpcu (razmik med njima ostane)
        for (const d of deli) (d.pts = zamakni(d.pts, 0, premikPrej)), (d.b = okvir(d.pts));
        postavljene[st].push({ x0: ox.x0, x1: ox.x1, crta: cilj + premikPrej + ZRAVNAJ.nadCrto, dy: premikPrej });
      }
    }
    let spremenjena = false;
    for (const d of deli) {
      const premik = d.pts.some((p, i) => Math.abs(p[0] - d.s.pts[i][0]) >= ZRAVNAJ.premik || Math.abs(p[1] - d.s.pts[i][1]) >= ZRAVNAJ.premik);
      if (!premik) continue;
      const n = { ...d.s, pts: d.pts };
      delete n._pot;
      delete n._vlek;
      n.okvir = okvir(d.pts);
      nove[idx.get(d.s)] = n;
      spremenjena = true;
    }
    if (spremenjena) vrstic++;
  }
  const spremenjenih = nove.reduce((n, s, i) => n + (s !== poteze[i] ? 1 : 0), 0);
  return { nove, spremenjenih, vrstic, skic };
}

// Besede vrstice od leve proti desni: skupine potez, med katerimi je vodoravni presledek vsaj prag.
function besede(deli, prag) {
  const s = [...deli].sort((a, b) => a.b.x0 - b.b.x0);
  const out = [];
  let desno = -Infinity;
  for (const d of s) {
    if (!out.length || d.b.x0 - desno >= prag) out.push([]);
    out.at(-1).push(d);
    desno = Math.max(desno, d.b.x1);
  }
  return out;
}

// Presledek med besedami v vrstici: med urejenimi presledki med deli (po x) največji preskok, ki loči tesne presledke
// med črkami od širših med besedami (vsaj 1,6-krat večji in vsaj 0,35 višine črke); brez jasnega preskoka 0,55 višine.
function pragBesed(deli, hv) {
  const s = [...deli].sort((a, b) => a.b.x0 - b.b.x0);
  // vrzeli med deli; vrzel med dvema širokima deloma (pisani besedi v eni potezi) ni merilo za razmik med črkami
  const vrzeli = [];
  let levi = null;
  for (const d of s) {
    if (levi && d.b.x0 > levi.b.x1 && (levi.b.w <= 1.5 * hv || d.b.w <= 1.5 * hv)) vrzeli.push(d.b.x0 - levi.b.x1);
    if (!levi || d.b.x1 > levi.b.x1) levi = d;
  }
  vrzeli.sort((a, b) => a - b);
  // prvi jasen skok med urejenimi vrzelmi (ne največji: presledek za vejico ali piko je širši od drugih med besedami);
  // vrzel pod 0,45 višine črk je vedno v besedi (ena širša vrzel med črkami ne razbije besede)
  for (let i = 0; i + 1 < vrzeli.length; i++) {
    const [a, b] = [vrzeli[i], vrzeli[i + 1]];
    if (b >= 0.45 * hv && b >= 1.6 * Math.max(a, 0.05 * hv)) return Math.max(0.4 * hv, Math.min(1.2 * hv, (a + b) / 2));
  }
  return 0.55 * hv;
}

// Besede izbora v bralnem vrstnem redu (ideja 48, preveri črkovanje): vrstice kot pri zravnavi (pisana beseda v eni
// potezi je beseda, ne skica), v vrstici skupine potez s presledkom vsaj pragBesed. Le besede s črko (pike, črte in
// skice same niso besede); vrstica s skico se preskoči. Vrne [{ x0, y0, x1, y1, poteze }].
export function besedeRokopisa(poteze) {
  const zapis = poteze.filter((s) => s.o === "pero" && s.pts?.length);
  if (!zapis.length) return [];
  const visine = zapis.map((s) => okvir(s.pts)).filter((b) => b.h > 2 && Math.max(b.w, b.h) < 120).map((b) => b.h);
  const h = Math.max(6, kvartil(visine) || 16);
  const out = [];
  let vr = 0;
  for (const v of vrsticeRokopisa(zapis.map((s) => ({ s, b0: okvir(s.pts), b: okvir(s.pts) })), h, { pisano: true })) {
    vr++;
    if (v.deli.some((d) => d.v === "skica")) continue;
    const hv = Math.max(6, kvartil(v.deli.filter((d) => d.v === "znak").map((d) => d.b.h)));
    for (const b of besede(v.deli, Math.max(4, pragBesed(v.deli, hv)))) {
      if (!b.some((d) => d.v === "znak")) continue;
      const o = unija(b.map((d) => d.b));
      out.push({ x0: o.x0, y0: o.y0, x1: o.x1, y1: o.y1, poteze: b.map((d) => d.s), vr });
    }
  }
  // strešica ali naglas, ki je ploska ali visoko nad črkami, začne svojo vrstico: pripne se besedi tik pod njo
  // (popravek c → č je najpogostejši), sicer bi bila svoja »beseda« in številke besed bi se premaknile
  // merilo je višina malih črk besede pod njo (mediana njenih potez), ne zgornji kvartil: enočrkovna beseda »v« ali »a«
  // v vrstici nad njo ni strešica; strešica je sama v svoji vrstici
  const vVrstici = (w) => out.filter((t) => t.vr === w.vr).length;
  const xv = new Map(out.map((t) => [t, mediana(t.poteze.map((s) => okvir(s.pts).h))]));
  const drobna = (w, x) => w.y1 - w.y0 < 0.5 * x && w.x1 - w.x0 < 1.2 * x;
  for (const w of out.filter((w) => w.poteze.length <= 2 && vVrstici(w) === 1)) {
    const sx = (w.x0 + w.x1) / 2;
    let naj = null;
    for (const t of out) {
      const x = xv.get(t);
      if (t !== w && drobna(w, x) && !drobna(t, x) && sx >= t.x0 - 0.2 * x && sx <= t.x1 + 0.2 * x && w.y1 <= t.y0 + 0.3 * x && t.y0 - w.y1 <= 0.8 * x && (!naj || t.y0 < naj.y0)) naj = t;
    }
    if (!naj) continue;
    naj.poteze.push(...w.poteze);
    (naj.x0 = Math.min(naj.x0, w.x0)), (naj.y0 = Math.min(naj.y0, w.y0)), (naj.x1 = Math.max(naj.x1, w.x1));
    out.splice(out.indexOf(w), 1);
  }
  return out.map(({ vr, ...w }) => w);
}
