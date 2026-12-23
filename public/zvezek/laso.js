// Zvezek: laso (čiste funkcije, test/zvezek-laso.test.js). Učenec z orodjem Laso obkroži zapisano; izbrane poteze gredo
// kot slika na branje (public/zvezek/evklid.js preberi → POST /api/students/:id/calc/read), iz prepisa nastane živ
// predmet Evklida (račun ali graf) ob izboru.
import { okvir, polmer, zadene } from "./poteza.js";
import { KARO, CRTE, ROB_X, delitevX, sredinaX, CORNELL_X, CORNELL_Y, PLAN_X, PLAN_Y, PLAN_KONEC, vrstaPapirja, imaDelitev, SIRINA_TABLE } from "./oblike.js";

// Poteza je izbrana, ko je vsaj ta delež njenih točk v lasu (pol čez rob ne šteje, cela v lasu vedno).
export const DELEZ = 0.6;
// Laso, manjši od tega (slikovne točke zaslona), je dotik: izbere živ predmet pod pisalom, ne potez.
export const DOTIK = 14;

// Ali je točka v mnogokotniku (pravilo lihega števila presečišč; laso se sam zapre med zadnjo in prvo točko).
export function vLasu([x, y], poli) {
  let v = false;
  for (let i = 0, j = poli.length - 1; i < poli.length; j = i++) {
    const [xi, yi] = poli[i], [xj, yj] = poli[j];
    if (yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi) + xi) v = !v;
  }
  return v;
}

// Indeksi potez peresa, ki jih laso zajame (označevalnika ne bere nihče). Hiter izločitveni test z okvirjem lasa.
export function izbrane(poteze, poli, delez = DELEZ) {
  if (!Array.isArray(poli) || poli.length < 3) return [];
  const L = okvir(poli);
  const out = [];
  poteze.forEach((s, k) => {
    if (s.o !== "pero" || !s.pts.length) return;
    const b = s.okvir || okvir(s.pts);
    if (b.x1 < L.x0 || b.x0 > L.x1 || b.y1 < L.y0 || b.y0 > L.y1) return;
    let n = 0;
    for (const p of s.pts) if (vLasu(p, poli)) n++;
    if (n / s.pts.length >= delez) out.push(k);
  });
  return out;
}

// Eksponent ob izboru (j 3. 12. 2026: x² − 3x + 9 = 0 se je prebral kot x − 3x + 9 = 0): dvignjen eksponent je pogosto
// nad vrhom vrstice in ga laso ne zajame. Majhna poteza (števka, črka), ki je dvignjena nad izbran znak (osnovo) ali nad
// že sprejet eksponent desno ob njem (x¹⁰) in se s spodnjim robom skoraj dotika vrstice (manj kot RAZMAK_VRSTIC, da jo
// vrsticeIzbora da v isto vrstico), gre zraven. Ne, ko je del vrstice višje (ob njej je druga neizbrana poteza na isti
// višini: zapis v vrstici, vejica, indeks).
const RAZMAK_VRSTIC = 6; // vrsticeIzbora: nova vrstica pri razmiku vsaj toliko točk
export function zEksponenti(poteze, kateri) {
  if (!kateri.length) return kateri;
  const izbrane = new Set(kateri);
  const ok = kateri.map((k) => poteze[k]).filter((s) => s?.pts?.length).map((s) => s.okvir || okvir(s.pts));
  if (!ok.length) return kateri;
  const vrh = Math.min(...ok.map((b) => b.y0));
  const najvisja = Math.max(...ok.map((b) => b.y1 - b.y0));
  // višina prve (zgornje) vrstice izbora; pri več vrsticah le ta dobi eksponent od zunaj
  const h = Math.max(12, ...ok.filter((b) => b.y0 < vrh + 0.5 * najvisja).map((b) => b.y1 - b.y0));
  const levo = Math.min(...ok.map((b) => b.x0));
  const kandidati = [];
  const ostale = [];
  poteze.forEach((s, k) => {
    if (izbrane.has(k) || s.o !== "pero" || s.r || !s.pts?.length) return;
    const b = s.okvir || okvir(s.pts);
    const majhna = b.y1 - b.y0 <= 0.75 * h && b.x1 - b.x0 <= 1.2 * h;
    const blizu = b.y1 >= vrh - (RAZMAK_VRSTIC - 1) && b.y0 < vrh + h && b.x1 >= levo - 0.2 * h;
    if (majhna && blizu) kandidati.push({ k, b });
    else ostale.push(b);
  });
  if (!kandidati.length) return kateri;
  // del vrstice višje: ob kandidatu (do h vodoravno) je neizbrana poteza, ki ni kandidat, na isti višini
  const vVrstici = (b) => ostale.some((c) => c.x0 - b.x1 < h && b.x0 - c.x1 < h && Math.min(b.y1, c.y1) - Math.max(b.y0, c.y0) > 0.3 * Math.min(b.y1 - b.y0, c.y1 - c.y0));
  const dvignjen = (b, c) => b.y0 < c.y0 && b.y1 <= c.y0 + 0.45 * h; // b nad vrhom c (eksponent ob osnovi c)
  const sprejeti = [];
  for (const { k, b } of kandidati.sort((p, q) => p.b.x0 - q.b.x0)) {
    if (vVrstici(b)) continue;
    // osnova: izbran znak pod njim ali levo spodaj; ali sprejet eksponent tik levo (druga števka eksponenta)
    const naIzbranem = ok.some((c) => c.x1 >= b.x0 - 0.5 * h && c.x0 <= b.x1 && dvignjen(b, c));
    const zaEksponentom = sprejeti.some((e) => b.x0 - e.x1 < 0.6 * h && b.x0 >= e.x0 && Math.min(b.y1, e.y1) - Math.max(b.y0, e.y0) > 0.3 * Math.min(b.y1 - b.y0, e.y1 - e.y0));
    if (naIzbranem || zaEksponentom) (izbrane.add(k), sprejeti.push(b));
  }
  return [...izbrane].sort((a, b) => a - b);
}

// --- obkrožen zapis kot laso (j 3. 12. 2026: »obkrožiš z navadnim pisalom, pritisneš na krog, krog postane laso«) ---

// Ali je poteza zanka: prostoročno pero, sklenjena (konec blizu začetka) in dovolj velika, da kaj obkroži.
export function jeZanka(s, { najmanj = 24 } = {}) {
  if (s?.o !== "pero" || s.r || !s.pts || s.pts.length < 8) return false;
  const b = s.okvir || okvir(s.pts);
  if (Math.min(b.w, b.h) < najmanj) return false;
  const a = s.pts[0], z = s.pts[s.pts.length - 1];
  return Math.hypot(a[0] - z[0], a[1] - z[1]) <= Math.max(16, 0.3 * Math.max(b.w, b.h));
}

// Zanka pod dotikom pisala (x, y, polmer r točk strani): le zadnja poteza peresa na strani (pravkar narisan krog, da
// pika na starejšem krogu ostane pika), ki v sebi obkroža vsaj eno potezo peresa. Vrne indeks zanke in indekse
// obkroženih potez (kot izbrane) ali null. skrita(s): poteza, ki je na zaslonu ni (skrit svinčnik), se preskoči (AUDIT-305).
export function zankaPri(poteze, x, y, r, skrita = () => false) {
  let k = poteze.length - 1;
  while (k >= 0 && (poteze[k].o !== "pero" || skrita(poteze[k]))) k--;
  const s = poteze[k];
  if (!s || !jeZanka(s) || !zadene(s, x, y, r)) return null;
  const kateri = zEksponenti(poteze, izbrane(poteze, s.pts).filter((j) => j !== k)).filter((j) => j !== k);
  return kateri.length ? { k, kateri } : null;
}

// Okvir izbranih potez z debelino črte (točke strani).
export function okvirIzbora(poteze) {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const s of poteze) {
    const b = s.okvir || okvir(s.pts);
    const r = polmer(s, 1);
    x0 = Math.min(x0, b.x0 - r);
    y0 = Math.min(y0, b.y0 - r);
    x1 = Math.max(x1, b.x1 + r);
    y1 = Math.max(y1, b.y1 + r);
  }
  return { x0, y0, x1, y1, w: x1 - x0, h: y1 - y0 };
}

// Velikost slike za branje (kot okno »Piši« kalkulatorja, public/crnilo.js exportImage): rob 16 točk, daljša stranica
// največ 1000 slikovnih točk, krajša vsaj 220 (drobna pisava se poveča), povečava vsaj 1,5.
// »Preveri korak«: izbrane poteze v vrstice po navpičnih presledkih (vsaj rob točk); vrne zadnji dve vrstici
// [prej, potem] (korak, ki ga učenec preverja) ali null, ko izbor nima dveh vrstic.
export function dveVrstici(poteze, opt) {
  const v = vrsticeIzbora(poteze, opt);
  return v.length >= 2 ? v.slice(-2) : null;
}
// Vse vrstice izbora od zgoraj navzdol (Preveri izpeljavo, ideja 2).
export function vrsticeIzbora(poteze, { rob = 6 } = {}) {
  const s = poteze.filter((p) => p.pts?.length).map((p) => ({ p, b: p.okvir || okvir(p.pts) })).sort((a, b) => a.b.y0 - b.b.y0);
  const vrstice = [];
  let spodaj = -Infinity;
  for (const x of s) {
    if (!vrstice.length || x.b.y0 - spodaj >= rob) vrstice.push([]);
    vrstice[vrstice.length - 1].push(x.p);
    spodaj = Math.max(spodaj, x.b.y1);
  }
  return vrstice;
}

export function merilo(w, h) {
  const k = Math.min(1000 / Math.max(w, h, 1), Math.max(1.5, 220 / Math.max(1, Math.min(w, h))));
  return { k, W: Math.max(1, Math.round(w * k)), H: Math.max(1, Math.round(h * k)) };
}
export const ROB_SLIKE = 16;

// Kam gre rezultat računa: desno od zapisa na isti višini, če je tam dovolj prostora, sicer pod zapisom.
// sirina = ocenjena širina rezultata (točke strani). Vrne levi rob in sredino vrstice.
// x0, W: meji stolpca (stolpec), da rezultat ostane v delu strani, kjer je zapis.
export function mestoRezultata(ok, sirina, { W = 800, H = 1120, rob = 12, x0 = 0, vrstica = 0 } = {}) {
  const y = (ok.y0 + ok.y1) / 2;
  if (ok.x1 + rob + sirina <= W - rob) return { x: ok.x1 + rob, y };
  // pod zapisom: v višini ene vrstice (vrstica) ali zapisa
  const v = Math.max(24, Math.min(vrstica || ok.h, 80));
  return { x: Math.max(x0 + rob, Math.min(ok.x0, W - rob - sirina)), y: Math.min(H - v / 2, ok.y1 + rob + v / 2) };
}

// Stolpec strani, v katerem je izbor (sredina okvirja): levo do delitve ali desno od nje; prazna stran je en stolpec.
export function stolpec(ok, predloga, { W = 800 } = {}) {
  if (W >= SIRINA_TABLE) return { x0: 0, x1: W }; // tabla (ideja 44): brez stolpcev
  if (predloga === "stolpca") return (ok.x0 + ok.x1) / 2 < sredinaX(W) ? { x0: ROB_X, x1: sredinaX(W) } : { x0: sredinaX(W), x1: W };
  // predloge strani (funkcija 25): Cornell levo stolpec vprašanj, desno zapiski (glava in povzetek čez vso širino);
  // tedenski plan po stolpcih tabele (naslov in opombe čez vso širino)
  const sy = (ok.y0 + ok.y1) / 2;
  if (predloga === "cornell") {
    if (sy < 3 * CRTE || sy > CORNELL_Y) return { x0: 0, x1: W };
    return (ok.x0 + ok.x1) / 2 < CORNELL_X ? { x0: ROB_X, x1: CORNELL_X } : { x0: CORNELL_X, x1: W };
  }
  if (predloga === "plan") {
    if (sy < PLAN_Y || sy > PLAN_KONEC) return { x0: 0, x1: W };
    // dan | snov in cilj | čas in opravljeno skupaj (ozka stolpca nista dovolj za graf), robova k zunanjima stolpcema
    const sx = (ok.x0 + ok.x1) / 2;
    return sx < PLAN_X[1] ? { x0: 0, x1: PLAN_X[1] } : sx < PLAN_X[2] ? { x0: PLAN_X[1], x1: PLAN_X[2] } : { x0: PLAN_X[2], x1: W };
  }
  if (!imaDelitev(predloga, W)) return { x0: 0, x1: W };
  return (ok.x0 + ok.x1) / 2 < delitevX(W) ? { x0: ROB_X, x1: delitevX(W) } : { x0: delitevX(W), x1: W };
}

// Višina ene vrstice zapisa: izbor z več vrsticami (sistem enačb) da višino najvišje vrstice, ne vseh skupaj.
export function visinaVrstice(poteze, { rob = 6 } = {}) {
  const s = poteze.filter((p) => p.pts?.length).map((p) => p.okvir || okvir(p.pts)).sort((a, b) => a.y0 - b.y0);
  let h = 0, y0 = Infinity, y1 = -Infinity;
  for (const b of s) {
    if (b.y0 - y1 >= rob) (h = Math.max(h, y1 - y0)), (y0 = b.y0), (y1 = b.y1);
    else (y0 = Math.min(y0, b.y0)), (y1 = Math.max(y1, b.y1));
  }
  return Math.max(h, y1 - y0, 0);
}

// Kam gre graf: pod zapisom (širina w, višina h), na strani; če pod zapisom ni prostora, nad njim.
// Y0: zgornji rob (neskončna tabla z negativnim izhodiščem; stran 0)
export function mestoGrafa(ok, { w = 360, h = 260, W = 800, H = 1120, rob = 12, x0 = 0, Y0 = 0 } = {}) {
  const x = Math.max(x0 + rob, Math.min(ok.x0, W - rob - w));
  const y = ok.y1 + rob + h <= H - rob ? ok.y1 + rob : Math.max(Y0 + rob, ok.y0 - rob - h);
  return { x, y, w, h };
}

// --- kot zapis v papirnatem zvezku (j 2. 12. 2026: »vse kot da bi pisal v papirnato knjigo«) ---

// Rezultat sedi v vrsticah predloge kot učenčev zapis. Karo: visok 1–3 kvadratke (po višini zapisa v = visinaPisave),
// osnovnica tik nad črto kara pod zapisom, levi rob na navpični črti kara. Črte: ena vrstica, osnovnica tik nad črto
// pod sredino zapisa. Prazna stran ostane, kot je. sirina: ocenjena širina rezultata (točke strani), da ostane na strani.
// Vrne { x, y (sredina elementa), v (velikost pisave) }.
export function rezultatNaCrto({ x, y, v }, predloga, { W = 800, H = 1120, sirina = 0, rob = 12, x0 = 0, Y0 = 0 } = {}) {
  // element KaTeX (line-height 1,25, translateY(−50 %)): osnovnica je ≈ 0,32 velikosti pod sredino; 2 točki nad črto
  const nadCrto = (crta, fs) => crta - 2 - 0.32 * fs;
  predloga = vrstaPapirja(predloga);
  if (predloga === "karo") {
    const n = Math.max(1, Math.min(3, Math.round(v / (0.8 * KARO))));
    const fs = Math.round(n * KARO * 0.9);
    // črta kara najbližje spodnjemu robu zapisa (v = 0,8 · višina zapisa): osnovnica kot pri učenčevem zapisu
    const crta = Math.max(Math.ceil(Y0 / KARO) * KARO + n * KARO, Math.min(Math.floor(H / KARO) * KARO, Math.round((y + v / 1.6) / KARO) * KARO));
    const desno = Math.floor((W - rob - sirina) / KARO) * KARO;
    return { x: Math.max(Math.ceil(x0 / KARO) * KARO, Math.min(Math.ceil(x / KARO) * KARO, desno)), y: nadCrto(crta, fs), v: fs };
  }
  if (predloga === "crte") {
    const fs = Math.round(0.7 * CRTE);
    // neskončna tabla z negativnim zgornjim robom: črte brez zgornjega roba strani (stran.js risiPapir)
    const crta = Math.min(Math.floor(H / CRTE) * CRTE, Math.max(Y0 < 0 ? Math.ceil(Y0 / CRTE) * CRTE + CRTE : 3 * CRTE, Math.ceil(y / CRTE) * CRTE));
    return { x: Math.max(x0, Math.min(x, W - rob - sirina)), y: nadCrto(crta, fs), v: fs };
  }
  return { x, y, v };
}

// Graf leži na karu strani: levi zgornji kot na presečišču kara (na črtah: zgornji rob na črti), ves na strani.
export function grafNaKaro({ x, y, w, h }, predloga, { W = 800, H = 1120, x0 = 0, Y0 = 0 } = {}) {
  predloga = vrstaPapirja(predloga);
  const g = predloga === "karo" ? KARO : predloga === "crte" ? CRTE : 0;
  if (!g) return { x, y, w, h };
  const gx = predloga === "karo" ? KARO : 1;
  return {
    // en kvadratek od levega roba strani (ROB_X), da številke osi ne sedijo na robu
    x: Math.max(Math.ceil((x0 < 0 ? x0 + ROB_X : Math.max(ROB_X, x0)) / gx) * gx, Math.min(Math.floor((W - w) / gx) * gx, Math.round(x / gx) * gx)),
    y: Math.max(Math.ceil(Y0 / g) * g, Math.min(Math.floor((H - h) / g) * g, Math.round(y / g) * g)),
    w,
    h,
  };
}

// Okno grafa, ki se ujema s karom: en kvadratek je lepa enota (1, 2, 5 · 10ⁿ, enaka ali večja od prileganja
// kalkulatorja), meje so večkratniki enote, zato so cela števila na črtah kara (os x in y na črti, kot v zvezku).
// v: okno kalkulatorja { xmin, xmax, ymin, ymax }, w, h: velikost grafa v točkah strani (večkratnik g).
// kvadratno: enaka enota na obeh oseh (krožnica ostane okrogla).
// stopinje: enota osi x v stopinjah, deljiva s 15 (kvadratek 15°, 30°, 45° …: oznake na 30°, 90°, 180°).
export function oknoNaKaro(v, { w, h, g = KARO, kvadratno = false, stopinje = false }) {
  if (!v || !g || !(v.xmax > v.xmin) || !(v.ymax > v.ymin)) return v;
  // 2,5 tudi (0,25 na kvadratek): sin x z y ∈ [−1,2; 1,2] ne skoči na 0,5 na kvadratek
  const lepo = (a) => {
    const e = 10 ** Math.floor(Math.log10(a));
    for (const m of [1, 2, 2.5, 5, 10]) if (m * e >= a * (1 - 1e-9)) return m * e;
    return 10 * e;
  };
  const lepoKot = (a) => [15, 30, 45, 60, 90, 120, 180, 270, 360, 450, 540, 720, 900, 1080, 1440, 1800, 3600].find((m) => m >= a * (1 - 1e-9)) ?? 15 * lepo(a / 15);
  const lepoX = stopinje && !kvadratno ? lepoKot : lepo;
  const nx = w / g, ny = h / g;
  // brez napak plavajoče vejice (0,1 · 3 = 0,30000000000000004)
  const cist = (a) => Number(a.toPrecision(12));
  // spodnja meja: večkratnik enote, pri katerem okno zajame celo prileganje [lo, hi], najbližje sredinski postavitvi;
  // če takega ni, večja lepa enota
  const meje = (lo, hi, n, u) => {
    const kMin = Math.ceil((hi - n * u) / u - 1e-9), kMax = Math.floor(lo / u + 1e-9);
    if (kMin > kMax) return null;
    const k = Math.max(kMin, Math.min(kMax, Math.round(((lo + hi) / 2 - (n * u) / 2) / u)));
    return [cist(k * u), cist(k * u + n * u)];
  };
  let ux = lepoX(((v.xmax - v.xmin) * g) / w), uy = lepo(((v.ymax - v.ymin) * g) / h);
  if (kvadratno) ux = uy = Math.max(ux, uy);
  for (let k = 0; k < 6; k++) {
    const mx = meje(v.xmin, v.xmax, nx, ux), my = meje(v.ymin, v.ymax, ny, uy);
    if (mx && my) return { ...v, xmin: mx[0], xmax: mx[1], ymin: my[0], ymax: my[1] };
    if (!mx || kvadratno) ux = lepoX(ux * 1.01);
    if (!my || kvadratno) uy = lepo(uy * 1.01);
    if (kvadratno) ux = uy = Math.max(ux, uy);
  }
  return v;
}

// --- urejanje izbora (funkcija 1 iz seznama 50, j 3. 12. 2026 »Vseh 50 idej inkorporiraj«) ---
// Izbor se premakne (vlek znotraj okvirja), poveča ali pomanjša (ročaj v spodnjem desnem kotu), kopira, prilepi,
// pobarva in izbriše. Premik { ox, oy, f, dx, dy }: točka (x, y) gre v (ox + (x − ox)·f + dx, oy + (y − oy)·f + dy),
// (ox, oy) je levi zgornji kot okvirja izbora. Debelina črte ostane (kot pri povečavi v GoodNotes s stalno debelino).
export const ROB_IZBORA = 6; // okvir izbora na strani je za toliko točk večji od potez (stran.js risiIzbor)
export const MIN_F = 0.25;
export const MAX_F = 4;
export function premakni(poteze, { ox = 0, oy = 0, f = 1, dx = 0, dy = 0 }) {
  return poteze.map((s) => {
    const n = { ...s, pts: s.pts.map(([x, y, ...r]) => [ox + (x - ox) * f + dx, oy + (y - oy) * f + dy, ...r]) };
    delete n.okvir;
    delete n._pot;
    delete n._vlek;
    n.okvir = okvir(n.pts);
    return n;
  });
}
// Okvir po premiku.
export const okvirPo = (b, { ox = b.x0, oy = b.y0, f = 1, dx = 0, dy = 0 }) => {
  const x0 = ox + (b.x0 - ox) * f + dx, y0 = oy + (b.y0 - oy) * f + dy;
  return { x0, y0, x1: x0 + b.w * f, y1: y0 + b.h * f, w: b.w * f, h: b.h * f };
};
// Premik ostane na strani (W × H): okvir po premiku ne gre čez rob. Izbor,
// ki že sega čez rob (poteze smejo do 90 točk čez), ne skoči: premik ven ni dovoljen, ostati na mestu ali proti strani je.
// X0, Y0: levi zgornji rob (privzeto 0); neskončna tabla (stran.js mejePremika) ima meje ±OB_MAX, W in H sta tedaj
// desni in spodnji rob (ne širina), tabla pa zraste do izbora.
export function omejiPremik(b, v, { W = 800, H = 1120, X0 = 0, Y0 = 0 } = {}) {
  const p = okvirPo(b, { ...v, dx: 0, dy: 0 });
  const dx = Math.max(Math.min(0, X0 - p.x0), Math.min(Math.max(0, W - p.x1), v.dx || 0));
  const dy = Math.max(Math.min(0, Y0 - p.y0), Math.min(Math.max(0, H - p.y1), v.dy || 0));
  // širši ali višji od strani (poteze smejo čez rob): v tej smeri ostane na mestu
  return { ...v, dx: p.w > W - X0 ? 0 : dx, dy: p.h > H - Y0 ? 0 : dy };
}
// Povečava ob vleku ročaja do (x, y): razmerje diagonale, levi zgornji kot ostane; meje MIN_F–MAX_F in rob strani.
export function faktor(b, x, y, { W = 800, H = 1120 } = {}) {
  const d0 = Math.hypot(b.w, b.h) || 1;
  // projekcija na diagonalo okvirja (vlek vstran ne spremeni velikosti)
  const f = ((x - b.x0) * b.w + (y - b.y0) * b.h) / (d0 * d0);
  const doRoba = Math.min(b.w > 0 ? (W - b.x0) / b.w : MAX_F, b.h > 0 ? (H - b.y0) / b.h : MAX_F);
  // izbor že čez rob: ne pomanjša se sam od sebe ob prijemu (povečati ga ni mogoče)
  return Math.max(MIN_F, Math.min(MAX_F, Math.max(doRoba, Math.min(1, f)), f));
}
// Ali je točka na ročaju povečave (spodnji desni kot okvirja z robom), r točk strani.
export const naRocaju = (b, x, y, r) => Math.hypot(x - (b.x1 + ROB_IZBORA), y - (b.y1 + ROB_IZBORA)) <= r;
// Ali je točka v okvirju izbora (z robom in toleranco r).
export const vOkvirju = (b, x, y, r = 0) => x >= b.x0 - ROB_IZBORA - r && x <= b.x1 + ROB_IZBORA + r && y >= b.y0 - ROB_IZBORA - r && y <= b.y1 + ROB_IZBORA + r;
// Kam prilepiti: na (x, y) (levi zgornji kot, dotik z lasom) ali 20 točk desno in nižje od izvirnika, vedno na strani.
// Izbor s table (ideja 44, 3200 × 2400) na manjši strani: večji od strani se pomanjša, da je ves na njej (rob 20), in
// izbor, ki bi bil zunaj strani (več kot 90 točk čez rob, kolikor smejo poteze), gre na stran; sicer kot prej.
// X0, Y0: kot pri omejiPremik (neskončna tabla).
export function mestoLepljenja(b, x, y, opt = {}) {
  const { W = 800, H = 1120, X0 = 0, Y0 = 0 } = opt, rob = 20, cez = 90;
  const v = x == null ? { dx: 20, dy: 20 } : { dx: x - b.x0, dy: y - b.y0 };
  const f = Math.min(1, (W - X0 - 2 * rob) / Math.max(1, b.w), (H - Y0 - 2 * rob) / Math.max(1, b.h));
  const p = okvirPo(b, { ox: b.x0, oy: b.y0, f, ...v });
  if (f === 1 && p.x0 >= X0 - cez && p.y0 >= Y0 - cez && p.x1 <= W + cez && p.y1 <= H + cez) return omejiPremik(b, { ox: b.x0, oy: b.y0, f: 1, ...v }, opt);
  const x0 = Math.max(X0 + rob, Math.min(p.x0, W - rob - p.w)), y0 = Math.max(Y0 + rob, Math.min(p.y0, H - rob - p.h));
  return { ox: b.x0, oy: b.y0, f, dx: v.dx + x0 - p.x0, dy: v.dy + y0 - p.y0 };
}
