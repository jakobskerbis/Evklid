// Zvezek: čiste funkcije za poteze (brez platna, testi v test/zvezek-geometrija.test.js).
// Poteza v pomnilniku: { o: "pero" | "oznacevalec", b: barva, d: 0 | 1, w?: širina, r?: 1, pts: [[x, y, p], …] }
// (b: ime iz PERO_BARVE ali lastna barva »#rrggbb«; w: širina z drsnika, sicer DEBELINE[o][d])
// (x, y v točkah strani 800 × 1120, p = pritisk 0–1). Na strežnik gre kodirana (server/zvezek.js): t = cela števila
// [x0·4, y0·4, p0·100, dx·4, dy·4, dp·100, …].

export const STRAN_W = 800;
export const STRAN_H = 1120;
// Velikost in lega strani (funkcija 30; strežnik: server/zvezek.js FORMATI): [širina, višina] v točkah strani.
// A4 pokončno (privzeto, vse starejše strani), A4 ležeče, A5 (polovica A4 na isti merili, na celih kvadratkih), široka 16 : 10,
// tabla (ideja 44): velika ležeča ploskev 4 : 3 za miselne vzorce in skice (≈ 8,5 strani A4).
// neskončna tabla (načrt neskoncna-tabla-nacrt.md): [W, H] je le začetni obseg (stara koda, ki pokliče mereStrani, dobi
// smiselno vrednost); pravi obseg je v vsebini strani (ob, glej obseg).
export const FORMATI = Object.freeze({ a4: [800, 1120], a4l: [1120, 800], a5: [560, 800], a5l: [800, 560], siroka: [1280, 800], tabla: [3200, 2400], neskoncna: [3200, 2400] });
export const jeTabla = (s) => s?.format === "tabla";
export const jeNeskoncna = (s) => s?.format === "neskoncna";
// Velikosti v izbiri. Neskončna tabla je v izbiri le, ko jo učenec vklopi v nastavitvah zvezka (stikalo na napravi,
// knjiznica.js neskoncnaVklopljena); obstoječe neskončne table se odprejo in delujejo tudi brez stikala.
export const IMENA_FORMATOV = Object.keys(FORMATI).filter((f) => f !== "neskoncna");
export const imenaFormatov = (neskoncna = false) => (neskoncna ? [...IMENA_FORMATOV, "neskoncna"] : IMENA_FORMATOV);
// meje vsebine (kot server/zvezek.js mejeVsebine): največja stran brez obeh tabel; tabla ima svoje, neskončna tabla
// enake kot tabla za velikost predmetov (lega je v obsegu ob, glej obsegVsebine)
const VELIKI = ["tabla", "neskoncna"];
export const MAX_W = Math.max(...Object.entries(FORMATI).filter(([f]) => !VELIKI.includes(f)).map(([, f]) => f[0]));
export const MAX_H = Math.max(...Object.entries(FORMATI).filter(([f]) => !VELIKI.includes(f)).map(([, f]) => f[1]));
export const mejeVsebine = (format) => (VELIKI.includes(format) ? FORMATI[format] : [MAX_W, MAX_H]);
// [W, H] strani (neznan format iz novejše aplikacije ali brez strani: A4 pokončno)
export const mereStrani = (s) => (Object.hasOwn(FORMATI, s?.format) ? FORMATI[s.format] : FORMATI.a4);

// Obseg neskončne table (kot server/zvezek.js cistOb): ob = [x0, y0, x1, y1] v točkah strani, cela števila na mreži
// KARO (20), |koordinata| ≤ OB_MAX, vsaj OB_MIN × OB_MIN (800 × 800: manj kot A4 ležeče ni smiselno, tabla se tako ali
// tako ne krči in začne pri 3200 × 2400). Negativne koordinate so dovoljene (mreža je pripeta na 0).
export const KARO = 20;
export const OB_MAX = 16000;
export const OB_MIN = 800;
export const ZACETNI_OB = Object.freeze([0, 0, ...FORMATI.neskoncna]);
export const cistOb = (ob) =>
  Array.isArray(ob) && ob.length === 4 && ob.every((v) => Number.isInteger(v) && Math.abs(v) <= OB_MAX && v % KARO === 0) && ob[2] - ob[0] >= OB_MIN && ob[3] - ob[1] >= OB_MIN ? ob.slice() : null;
// Obseg strani [x0, y0, x1, y1]: neskončna tabla ima svoj ob (brez veljavnega začetnega), druge [0, 0, W, H].
export const obseg = (s) => (jeNeskoncna(s) ? cistOb(s.ob) || ZACETNI_OB.slice() : [0, 0, ...mereStrani(s)]);
// Meje lege vsebine (poteze, predmeti) za zapis: neskončna tabla obseg, druge [0, 0, mejeVsebine] (kot strežnik).
// s: stran ali { format, ob } (vsebina s strežnika ali naprave).
export const obsegVsebine = (s) => (jeNeskoncna(s) ? obseg(s) : [0, 0, ...mejeVsebine(s?.format)]);
// pf, ki ga mora imeti zapis strani (kopija na napravi, strežnik: PUT), da ga stran sprejme: 1 velikost strani
// (funkcija 30), 2 tabla (ideja 44), 3 neskončna tabla. Novejši pf pozna vse starejše. Tabla iz kosov (kosi: kazalo s
// strežnika) potrebuje PF_KOSI: kopija cele strani (pf 3) je ne prepiše, ampak gre med spore (zvezek.js).
export const PF = 3;
export const potrebenPf = (format, kosi) => (kosi ? PF_KOSI : format === "neskoncna" ? 3 : format === "tabla" ? 2 : format && format !== "a4" ? 1 : 0);
// Tabla iz kosov (korak 9, načrt tabla-iz-kosov-nacrt.md; strežnik server/zvezek-kosi.js): neskončna tabla se shrani v
// stalnih kosih KOS × KOS točk strani. Kos poteze določi njena prva točka, kos živega predmeta njegova lega (x, y);
// poteza sme segati čez rob kosa. Zapis kosov (PUT …/kosi) ima pf: PF_KOSI. Lega se prej zaokroži na desetinko kot na
// strežniku (server/zvezek.js z1 v cistPredmet), da odjemalec in strežnik predmet pri x = 1199,96 dasta v isti kos.
export const KOS = 1200;
export const PF_KOSI = 4;
const kosOs = (v) => Math.floor(Math.round(v * 10) / 10 / KOS) || 0; // || 0: brez -0
export const kljucKosa = (x, y) => [kosOs(x), kosOs(y)];
// Razdeli kodirano vsebino table ({ poteze: [{ t }], predmeti }) na kose: Map "kx,ky" → { kx, ky, poteze, predmeti };
// vrstni red v kosu ostane. Ista razdelitev kot server/zvezek-kosi.js razdeliNaKose (strežnik jo lahko uvozi od tu).
// kosPoteze: kos poteze v drugi obliki (public/zvezek/kosi.js razdeli: poteza v pomnilniku po svojem kodiranem zapisu).
export function razdeliNaKose({ poteze = [], predmeti = [] }, kosPoteze = (p) => kljucKosa(p.t[0] / 4, p.t[1] / 4)) {
  const kosi = new Map();
  const kos = ([kx, ky]) => {
    const k = `${kx},${ky}`;
    if (!kosi.has(k)) kosi.set(k, { kx, ky, poteze: [], predmeti: [] });
    return kosi.get(k);
  };
  for (const p of poteze) kos(kosPoteze(p)).poteze.push(p);
  for (const p of predmeti) kos(kljucKosa(p.x, p.y)).predmeti.push(p);
  return kosi;
}
// Odstrani x iz seznama, le če je v njem; vrne mesto ali -1. splice(indexOf(x), 1) bi pri -1 odstranil zadnji element
// (razveljavi po združitvi kosov: poteze, ki jo je druga naprava zbrisala, ni več; public/zvezek/stran.js uporabi).
export function odstrani(seznam, x) {
  const k = seznam.indexOf(x);
  if (k >= 0) seznam.splice(k, 1);
  return k;
}
// Rast neskončne table (načrt, priloga E): ko je okvir { x0, y0, x1, y1 } (poteza, izbor, predmet) bližje robu obsega
// kot rob, se ta stran obsega razširi za korak (vsaj do okvirja z robom), na mreži KARO in največ do ±max. Obseg se
// nikoli ne skrči; brez spremembe vrne isti ob.
export function rast(ob, okvir, { rob = 200, korak = 800, max = OB_MAX } = {}) {
  const [x0, y0, x1, y1] = ob;
  const dol = (v) => Math.max(-max, Math.floor(v / KARO) * KARO || 0); // || 0: brez -0
  const gor = (v) => Math.min(max, Math.ceil(v / KARO) * KARO || 0);
  const n = [
    okvir.x0 < x0 + rob ? Math.min(x0, dol(Math.min(x0 - korak, okvir.x0 - rob))) : x0,
    okvir.y0 < y0 + rob ? Math.min(y0, dol(Math.min(y0 - korak, okvir.y0 - rob))) : y0,
    okvir.x1 > x1 - rob ? Math.max(x1, gor(Math.max(x1 + korak, okvir.x1 + rob))) : x1,
    okvir.y1 > y1 - rob ? Math.max(y1, gor(Math.max(y1 + korak, okvir.y1 + rob))) : y1,
  ];
  return n.every((v, i) => v === ob[i]) ? ob : n;
}
// Okvir črnila strani [x0, y0, x1, y1] (načrt neskoncna-tabla-nacrt.md, priloga F): poteze z debelino in živi predmeti
// (okvirPredmeta: račun brez širine le njegova točka), izrezano na obseg; brez vsega null.
export function okvirCrnila(st) {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  const dodaj = (b, r = 0) => {
    if (!b || !Number.isFinite(b.x0)) return;
    x0 = Math.min(x0, b.x0 - r);
    y0 = Math.min(y0, b.y0 - r);
    x1 = Math.max(x1, b.x1 + r);
    y1 = Math.max(y1, b.y1 + r);
  };
  for (const s of st?.poteze || []) if (s.pts?.length) dodaj(s.okvir || okvir(s.pts), polmer(s, 1));
  for (const p of st?.predmeti || []) dodaj(okvirPredmeta(p));
  if (x0 === Infinity) return null;
  const [X0, Y0, X1, Y1] = obseg(st);
  const b = [Math.max(X0, x0), Math.max(Y0, y0), Math.min(X1, x1), Math.min(Y1, y1)];
  return b[2] >= b[0] && b[3] >= b[1] ? b : null;
}
// Območje, ki ga pokažejo sličica, predstavitev, posnetek in tisk neskončne table: okvir črnila z robom, vsaj
// min[0] × min[1] (okoli sredine črnila), v obsegu; brez črnila ves obseg. Druge strani [0, 0, W, H].
export function obmocjeCrnila(st, { rob = 40, min = [800, 600], okv = undefined } = {}) {
  const ob = obseg(st);
  if (!jeNeskoncna(st)) return ob;
  const b = okv === undefined ? okvirCrnila(st) : okv;
  if (!b) return ob;
  const os = (a, z, A, Z, m) => {
    a -= rob;
    z += rob;
    if (z - a < m) (a -= (m - (z - a)) / 2), (z = a + m);
    if (a < A) (z = Math.min(Z, z + (A - a))), (a = A);
    if (z > Z) (a = Math.max(A, a - (z - Z))), (z = Z);
    return [a, z];
  };
  const [x0, x1] = os(b[0], b[2], ob[0], ob[2], min[0]), [y0, y1] = os(b[1], b[3], ob[1], ob[3], min[1]);
  return [x0, y0, x1, y1];
}
// Tisk neskončne table v naravni velikosti (načrt, priloga F, način B): mreža listov LIST (A4 ležeče, točke strani) od
// levega zgornjega kota okvirja črnila; listi brez potez in predmetov se izpustijo (poteza označi liste, ki jih sekajo
// njeni odseki, ne vseh v svojem okvirju: diagonala čez veliko tablo ni tisoč listov). Vrne [[x0, y0, x1, y1] …] po
// vrsticah; brez črnila (trak se ne natisne, zato ne šteje) en prazen list v levem zgornjem kotu obsega.
export const LIST = Object.freeze([1120, 800]);
// Stran brez trakov (funkcija 3: trak je le na zaslonu, na papirju ga ni): tisk in okvir zanj.
export const brezTraku = (st) => ({ ...st, poteze: (st.poteze || []).filter((s) => s.o !== "trak") });
// Ovojno število sklenjene lomljenke pts okoli točke (x, y) ni nič: točka je v zapolnjenem liku (pravilo nonzero).
function ovojno(pts, x, y) {
  let w = 0;
  for (let i = 0; i < pts.length; i++) {
    const [ax, ay] = pts[i], [bx, by] = pts[(i + 1) % pts.length];
    const v = (bx - ax) * (y - ay) - (x - ax) * (by - ay);
    if (ay <= y) w += by > y && v > 0 ? 1 : 0;
    else w -= by <= y && v < 0 ? 1 : 0;
  }
  return w !== 0;
}
export function listiTable(st, { rob = 20 } = {}) {
  const [LW, LH] = LIST;
  st = brezTraku(st);
  const ob = obseg(st), b = okvirCrnila(st);
  if (!b) return [[ob[0], ob[1], ob[0] + LW, ob[1] + LH]];
  const gx = Math.floor((b[0] - rob) / KARO) * KARO, gy = Math.floor((b[1] - rob) / KARO) * KARO;
  const nx = Math.max(1, Math.ceil((b[2] + rob - gx) / LW)), ny = Math.max(1, Math.ceil((b[3] + rob - gy) / LH));
  const poln = new Set();
  const oznaci = (o, r = 0) => {
    if (!o || !Number.isFinite(o.x0)) return;
    for (let j = Math.max(0, Math.floor((o.y0 - r - gy) / LH)); j <= Math.min(ny - 1, Math.floor((o.y1 + r - gy) / LH)); j++)
      for (let k = Math.max(0, Math.floor((o.x0 - r - gx) / LW)); k <= Math.min(nx - 1, Math.floor((o.x1 + r - gx) / LW)); k++) poln.add(j * nx + k);
  };
  // odsek poteze po kosih največ četrt lista: okvir kosa z debelino (nikoli ne izpusti lista, ki ga poteza seka).
  // Pero brez r se riše z obrisom iz krivulj skozi razpolovišča (stran.js potZaPotezo): ob oglišču med odsekoma s
  // polovicama a in b pod kotom φ krivulja odstopi od lomljenke za največ sin φ · ab / (√a + √b)² (pri dolgih odsekih
  // pod kotom precej), zato kosa obeh odsekov ob oglišču dobita še ta rob. Zapolnjen lik označi še liste v njem.
  const korak = Math.min(LW, LH) / 4;
  const oznaciPotezo = (s) => {
    const pts = s.pts, r = polmer(s, 1) + 1;
    if (pts.length === 1) return oznaci({ x0: pts[0][0], y0: pts[0][1], x1: pts[0][0], y1: pts[0][1] }, r);
    const dol = pts.map((p, i) => (i ? Math.hypot(p[0] - pts[i - 1][0], p[1] - pts[i - 1][1]) : 0));
    const krivulja = s.o === "pero" && !s.r;
    const odmik = (i) => {
      if (!krivulja) return 0;
      if (i === 0 || i === pts.length - 1) return r; // okrogel konec
      const a = dol[i] / 2 + r, b = dol[i + 1] / 2 + r;
      const [ux, uy, vx, vy] = [pts[i - 1][0] - pts[i][0], pts[i - 1][1] - pts[i][1], pts[i + 1][0] - pts[i][0], pts[i + 1][1] - pts[i][1]];
      const sin = Math.abs(ux * vy - uy * vx) / (dol[i] * dol[i + 1] || 1); // ravno naprej: brez odmika
      return (sin * a * b) / (Math.sqrt(a) + Math.sqrt(b)) ** 2 + r / 2; // r / 2: obris s pritiskom ni povsem vzporeden
    };
    for (let i = 1; i < pts.length; i++) {
      const [ax, ay] = pts[i - 1], [bx, by] = pts[i];
      if (![ax, ay, bx, by].every(Number.isFinite)) continue;
      const n = Math.max(1, Math.ceil(dol[i] / korak)), ri = r + Math.max(odmik(i - 1), odmik(i));
      for (let j = 0; j < n; j++) {
        const [px, py, qx, qy] = [ax + ((bx - ax) * j) / n, ay + ((by - ay) * j) / n, ax + ((bx - ax) * (j + 1)) / n, ay + ((by - ay) * (j + 1)) / n];
        oznaci({ x0: Math.min(px, qx), y0: Math.min(py, qy), x1: Math.max(px, qx), y1: Math.max(py, qy) }, ri);
      }
    }
    // zapolnjen lik (funkcija 21): list, ki ga rob ne seka, je ves v liku ali ves zunaj; odloči sredina lista
    // (pravilo neničelnega ovojnega števila, kot polnilo na platnu in v SVG)
    if (s.f === 1 && zapolnljiva(s)) {
      const o = okvir(pts);
      for (let j = Math.max(0, Math.floor((o.y0 - gy) / LH)); j <= Math.min(ny - 1, Math.floor((o.y1 - gy) / LH)); j++)
        for (let k = Math.max(0, Math.floor((o.x0 - gx) / LW)); k <= Math.min(nx - 1, Math.floor((o.x1 - gx) / LW)); k++)
          if (!poln.has(j * nx + k) && ovojno(pts, gx + (k + 0.5) * LW, gy + (j + 0.5) * LH)) poln.add(j * nx + k);
    }
  };
  for (const s of st.poteze) if (s.pts?.length) oznaciPotezo(s);
  for (const p of st.predmeti || []) oznaci(okvirPredmeta(p));
  return [...poln].sort((a, c) => a - c).map((n) => [gx + (n % nx) * LW, gy + Math.floor(n / nx) * LH, gx + ((n % nx) + 1) * LW, gy + (Math.floor(n / nx) + 1) * LH]);
}
// Iskanje po rokopisu (zvezek.js slikaRokopisa, načrt, priloga F, odločitev 6): slika rokopisa je pomanjšana na
// ROKOPIS_PX slikovnih točk po daljši stranici. Na neskončni tabli zajame okvir črnila (ne vsega obsega); razdeli ga na
// največ `najvec` izrezov (stolpci × vrstice). Vsak izrez je en klic AI v mesečni meji (odločitev 6, j 18. 12. 2026: do
// NAJVEC_IZREZOV = 4; strežnik server/zvezek.js PREPIS_IZREZOV), zato jih je čim manj: najmanj izrezov, pri katerih je
// merilo vsaj ROKOPIS_MERILO (med enako številčnimi največje merilo); če ga ne doseže niti najvec izrezov, mreža z
// največjim merilom. Druge strani: [[0, 0, W, H]]. Izrez je vsaj min (točke strani, okoli sredine črnila, v obsegu):
// ena kratka poteza ne gre modelu kot slika 40 slikovnih točk.
export const ROKOPIS_PX = 1600;
export const NAJVEC_IZREZOV = 4;
export const ROKOPIS_MERILO = 0.5;
export const ROKOPIS_MIN = Object.freeze([400, 300]);
export function izreziRokopisa(st, { najvec = NAJVEC_IZREZOV, rob = 20, min = ROKOPIS_MIN } = {}) {
  if (!jeNeskoncna(st)) return [obseg(st)];
  const b = okvirCrnila({ ...brezTraku(st), predmeti: [] });
  if (!b) return [obseg(st)];
  const ob = obseg(st);
  let [x0, y0, x1, y1] = [Math.max(ob[0], b[0] - rob), Math.max(ob[1], b[1] - rob), Math.min(ob[2], b[2] + rob), Math.min(ob[3], b[3] + rob)];
  // najmanjša velikost: razširi okoli sredine, premakni v obseg
  const os = (a, z, A, Z, m) => {
    if (z - a >= m) return [a, z];
    const c = (a + z) / 2;
    [a, z] = [c - m / 2, c + m / 2];
    if (a < A) [a, z] = [A, Math.min(Z, A + m)];
    if (z > Z) [a, z] = [Math.max(A, Z - m), Z];
    return [a, z];
  };
  [x0, x1] = os(x0, x1, ob[0], ob[2], min[0]);
  [y0, y1] = os(y0, y1, ob[1], ob[3], min[1]);
  const W = x1 - x0, H = y1 - y0;
  // stranica izreza (daljša) za mrežo c × r; merilo = ROKOPIS_PX / stranica
  const stranica = ([c, r]) => Math.max(W / c, H / r);
  const dovolj = (m) => stranica(m) <= ROKOPIS_PX / ROKOPIS_MERILO + 1e-9;
  let naj = [1, 1];
  for (let c = 1; c <= najvec; c++)
    for (let r = 1; c * r <= najvec; r++) {
      const m = [c, r];
      const boljsa = dovolj(naj)
        ? dovolj(m) && (c * r < naj[0] * naj[1] || (c * r === naj[0] * naj[1] && stranica(m) < stranica(naj) - 1e-9))
        : dovolj(m) || stranica(m) < stranica(naj) - 1e-9;
      if (boljsa) naj = m;
    }
  const [c, r] = naj, out = [];
  for (let j = 0; j < r; j++) for (let k = 0; k < c; k++) out.push([x0 + (k * W) / c, y0 + (j * H) / r, x0 + ((k + 1) * W) / c, y0 + ((j + 1) * H) / r]);
  return out;
}
// Okvir predmeta { x0, y0, x1, y1 } v točkah strani za rast neskončne table (kot ga upošteva pokrijVsebino: lega x, y,
// ob oznake in povezave, desni spodnji kot x + w, y + h); brez veljavne lege null.
export function okvirPredmeta(p) {
  if (!p || !Number.isFinite(p.x) || !Number.isFinite(p.y)) return null;
  const b = { x0: p.x, y0: p.y, x1: p.x, y1: p.y };
  const dodaj = (x, y) => {
    if (!Number.isFinite(x) || !Number.isFinite(y)) return;
    b.x0 = Math.min(b.x0, x);
    b.y0 = Math.min(b.y0, y);
    b.x1 = Math.max(b.x1, x);
    b.y1 = Math.max(b.y1, y);
  };
  if (Array.isArray(p.ob) && p.ob.length === 4) (dodaj(p.ob[0], p.ob[1]), dodaj(p.ob[2], p.ob[3]));
  if (Number.isFinite(p.w)) dodaj(p.x + p.w, p.y + (Number.isFinite(p.h) ? p.h : 0));
  return b;
}
// Ali okvir { x0, y0, x1, y1 } sega čez največji obseg neskončne table (±OB_MAX z robom 90, kot vpne kodiraj): take
// poteze tabla ne more pokriti (strežnik bi zapis zavrnil, vpenjanje bi jo premaknilo), zato je pogon ne sprejme.
export const zunajTable = (b) => !!b && (b.x0 < -OB_MAX - 90 || b.y0 < -OB_MAX - 90 || b.x1 > OB_MAX + 90 || b.y1 > OB_MAX + 90);
// Obseg neskončne table za zapis (nikoli ne krči): ob, razširjen na okvir vseh potez (točke) in predmetov (x, y, ob
// oznake in povezave, desni spodnji kot x + w, y + h), navzven na mrežo KARO in vpet na ±OB_MAX. Tako kodiraj nobene
// točke ne premakne in predmetIzZapisa nobenega predmeta ne izpusti (brez tihega vpenjanja).
// cez: točka ali lega predmeta je dlje od ±OB_MAX (z robom 90, kot vpne kodiraj); obseg je ne more pokriti in strežnik
// bi zapis zavrnil. Ne bi se smelo zgoditi (rast se ustavi pri OB_MAX); shramba takega zapisa ne pošlje (kot polna
// stran, obPolno). meje: obseg za kodiraj in predmetIzZapisa; pri cez okvir vsebine, da kopija na napravi ostane
// nespremenjena (ob v njej je vpet, zato bi ob ponovnem odprtju predmet čez mejo izpadel: vsebina ostane do tedaj).
export function pokrijVsebino(ob, poteze = [], predmeti = []) {
  // l: lega (točke, x, y, ob), ki jo preveri strežnik; r: le še desni spodnji kot predmeta
  const l = [Infinity, Infinity, -Infinity, -Infinity], r = l.slice();
  const dodaj = (b, x, y) => {
    if (!Number.isFinite(x) || !Number.isFinite(y)) return;
    b[0] = Math.min(b[0], x);
    b[1] = Math.min(b[1], y);
    b[2] = Math.max(b[2], x);
    b[3] = Math.max(b[3], y);
  };
  for (const s of poteze) for (const [x, y] of s.pts || []) dodaj(l, x, y);
  for (const p of predmeti) {
    if (!p || typeof p !== "object") continue;
    dodaj(l, p.x, p.y);
    if (Array.isArray(p.ob) && p.ob.length === 4) (dodaj(l, p.ob[0], p.ob[1]), dodaj(l, p.ob[2], p.ob[3]));
    if (Number.isFinite(p.w)) dodaj(r, p.x + p.w, p.y + (Number.isFinite(p.h) ? p.h : 0));
  }
  const dol = (v) => Math.max(-OB_MAX, Math.floor(v / KARO) * KARO || 0); // || 0: brez -0
  const gor = (v) => Math.min(OB_MAX, Math.ceil(v / KARO) * KARO || 0);
  const n = [dol(Math.min(ob[0], l[0], r[0])), dol(Math.min(ob[1], l[1], r[1])), gor(Math.max(ob[2], l[2], r[2])), gor(Math.max(ob[3], l[3], r[3]))];
  const cez = l[0] < -OB_MAX - 90 || l[1] < -OB_MAX - 90 || l[2] > OB_MAX + 90 || l[3] > OB_MAX + 90;
  const meje = cez ? [Math.min(n[0], l[0]), Math.min(n[1], l[1]), Math.max(n[2], l[2]), Math.max(n[3], l[3])] : n;
  return { ob: n.every((v, i) => v === ob[i]) ? ob : n, meje, cez };
}
export const PERO_BARVE = {
  modra: "#23408E",
  grafit: "#3A3D42",
  rdeca: "#C62828",
  zelena: "#1E7F4F",
  // paleta (funkcija 7 iz seznama 50)
  crna: "#17181C",
  svetlomodra: "#1E88E5",
  turkizna: "#00838F",
  vijolicna: "#6A1B9A",
  roza: "#D81B60",
  oranzna: "#E65100",
  rjava: "#6D4C41",
};
// Barve, ki jih izbere učenec; zelena je pridržana za dodatke Evklida (public/zvezek/evklid.js).
export const UCENCEVE_BARVE = ["modra", "grafit", "rdeca"];
// Paleta (funkcija 7): 10 barv brez zelene; lastna barva je »#rrggbb«, ne sme biti podobna Evklidovi zeleni.
export const PALETA = ["modra", "grafit", "crna", "rdeca", "svetlomodra", "turkizna", "vijolicna", "roza", "oranzna", "rjava"];
export const LASTNA_BARVA = /^#[0-9a-f]{6}$/;
export const barvaHex = (b) => PERO_BARVE[b] || (LASTNA_BARVA.test(b) ? b : PERO_BARVE.modra);
// Zelenkasta barva (odtenek 85–170°, dovolj nasičena in ne skoraj črna ali bela) bi se zamenjala z Evklidovimi zapisi.
export function podobnaZeleni(hex) {
  if (!LASTNA_BARVA.test(hex)) return false;
  const [r, g, b] = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255);
  const max = Math.max(r, g, b), min = Math.min(r, g, b), l = (max + min) / 2, d = max - min;
  if (!d) return false;
  const s = d / (1 - Math.abs(2 * l - 1));
  const h = max === r ? 60 * (((g - b) / d) % 6) : max === g ? 60 * ((b - r) / d + 2) : 60 * ((r - g) / d + 4);
  const hue = (h + 360) % 360;
  return hue >= 85 && hue <= 170 && s > 0.25 && l > 0.12 && l < 0.8;
}
export const OZN_BARVA = "#F2C53D";
// Trak (funkcija 3 iz seznama 50): neprozoren pas čez rešitev, dotik ga odpre (učenje s priklicem); ravna poteza z r: 1.
export const TRAK_BARVA = "#A9C4EB";
export const DEBELINE = { pero: [2.2, 4], oznacevalec: [12, 22], trak: [28, 44] };
// Drsnik debeline (funkcija 7): meje širine w (točke strani); strežnik sprejme iste.
export const SIRINE = { pero: [1, 8], oznacevalec: [6, 30] };
export const cistaSirina = (o, w) => (SIRINE[o] && Number.isFinite(w) && w >= SIRINE[o][0] && w <= SIRINE[o][1] ? Math.round(w * 10) / 10 : null);
// Meje strežnika (server/zvezek.js): točk na potezo, potez na stran, znakov zapisa strani.
export const MAX_TOCK = 4000;
export const MAX_POTEZ = 6000;
export const STRAN_B = 512_000;

// Dolga poteza (strežnik sprejme največ MAX_TOCK točk) postane več zaporednih potez, ki se stikajo v isti točki.
export function razdeli(s, n = MAX_TOCK - 100) {
  if (s.pts.length <= n) return [s];
  const deli = [];
  for (let i = 0; i < s.pts.length - 1; i += n - 1) deli.push({ ...s, pts: s.pts.slice(i, i + n) });
  return deli;
}

// meje: [W, H] vsebine strani (mejeVsebine; tabla je večja) ali [x0, y0, x1, y1] (obsegVsebine; neskončna tabla ima
// lahko negativno izhodišče), privzeto največja navadna stran
const kotObseg = (m) => (m.length === 4 ? m : [0, 0, m[0], m[1]]);
export function kodiraj(pts, meje = mejeVsebine()) {
  const [X0, Y0, X1, Y1] = kotObseg(meje);
  const t = [];
  let px = 0, py = 0, pp = 0;
  pts.forEach(([x, y, p], i) => {
    // Na strani z robom (strežnik zavrne prvo točko daleč zunaj strani).
    x = Math.max(X0 - 90, Math.min(X1 + 90, x));
    y = Math.max(Y0 - 90, Math.min(Y1 + 90, y));
    const X = Math.round(x * 4), Y = Math.round(y * 4), P = Math.round(Math.max(0, Math.min(1, p ?? 0.5)) * 100);
    if (i === 0) t.push(X, Y, P);
    else t.push(X - px, Y - py, P - pp);
    px = X;
    py = Y;
    pp = P;
  });
  return t;
}
export function dekodiraj(t) {
  const pts = [];
  let x = 0, y = 0, p = 0;
  for (let i = 0; i + 2 < t.length; i += 3) {
    x += t[i];
    y += t[i + 1];
    p += t[i + 2];
    pts.push([x / 4, y / 4, p / 100]);
  }
  return pts;
}
const sirinaZ = (s) => (cistaSirina(s.o, s.w) ? { w: cistaSirina(s.o, s.w) } : {});
// Vrsta peresa (funkcija 20): brez k kemični (kot doslej), k: 1 nalivno (debelina močno po pritisku), k: 2 svinčnik.
export const VRSTE_PERESA = ["kemicni", "nalivno", "svincnik"];
export const cistaVrsta = (o, k) => (o === "pero" && (k === 1 || k === 2) ? k : 0);
const vrstaZ = (s) => (cistaVrsta(s.o, s.k) ? { k: s.k } : {});
// Polnilo (funkcija 21): sklenjen raven lik peresa (pravokotnik, trikotnik, krog, mnogokotnik, elipsa) je lahko
// zapolnjen s prosojno barvo črte (f: 1).
export const zapolnljiva = (s) => s.o === "pero" && !!s.r && s.pts?.length >= 4 && Math.hypot(s.pts[0][0] - s.pts.at(-1)[0], s.pts[0][1] - s.pts.at(-1)[1]) <= 1;
export const POLNILO_ALFA = 0.22;
const polniloZ = (s) => (s.f === 1 && s.o === "pero" && s.r ? { f: 1 } : {});
// meje (neobvezno, mejeVsebine(format) ali obsegVsebine(stran)): ne indeks iz .map(vZapis), zato preverjeno
export const vZapis = (s, meje) => ({ o: s.o, b: s.b, d: s.d, ...sirinaZ(s), ...vrstaZ(s), ...(s.r ? { r: 1 } : {}), ...polniloZ(s), t: kodiraj(s.pts, Array.isArray(meje) ? meje : mejeVsebine()) });
export const izZapisa = (z) => ({ o: z.o, b: z.b, d: z.d, ...sirinaZ(z), ...vrstaZ(z), ...(z.r ? { r: 1 } : {}), ...polniloZ(z), pts: dekodiraj(z.t) });

export function okvir(pts) {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const [x, y] of pts) {
    if (x < x0) x0 = x;
    if (y < y0) y0 = y;
    if (x > x1) x1 = x;
    if (y > y1) y1 = y;
  }
  return { x0, y0, x1, y1, w: x1 - x0, h: y1 - y0 };
}
export const dolzina = (pts) => pts.reduce((s, p, i) => (i ? s + Math.hypot(p[0] - pts[i - 1][0], p[1] - pts[i - 1][1]) : 0), 0);

// Razdalja točke do daljice ab.
export function doDaljice(x, y, a, b) {
  const dx = b[0] - a[0], dy = b[1] - a[1];
  const l2 = dx * dx + dy * dy;
  const k = l2 ? Math.max(0, Math.min(1, ((x - a[0]) * dx + (y - a[1]) * dy) / l2)) : 0;
  return Math.hypot(x - a[0] - k * dx, y - a[1] - k * dy);
}
// Ali je točka (x, y) največ r od poteze (radirka za cele poteze).
export function zadene(s, x, y, r) {
  const pol = polmer(s, 1) + r;
  const b = s.okvir || okvir(s.pts);
  if (x < b.x0 - pol || x > b.x1 + pol || y < b.y0 - pol || y > b.y1 + pol) return false;
  if (s.pts.length === 1) return Math.hypot(x - s.pts[0][0], y - s.pts[0][1]) <= pol;
  for (let i = 1; i < s.pts.length; i++) if (doDaljice(x, y, s.pts[i - 1], s.pts[i]) <= pol) return true;
  return false;
}

// Delna radirka (funkcija 2 iz seznama 50): poteza brez delov v krogu (x, y, r) (r skupaj s pol debeline črte). Vrne
// null, ko radirka poteze ne zadene, sicer kose (lahko prazen seznam: zbrisana cela). Dele daljših odsekov ob krogu najprej
// zgosti (ravna črta ima le dve točki), da se odreže le zbrisani del; pritisk se vmes linearno prelije. Kos z več kot
// MAX_TOCK točkami (strežnik ga zavrne) razdeli.
export function razrezi(s, x, y, r) {
  if (!zadene(s, x, y, r)) return null;
  const rr = polmer(s, 1) + r;
  const notri = (p) => Math.hypot(p[0] - x, p[1] - y) <= rr;
  if (s.pts.length === 1) return notri(s.pts[0]) ? [] : null;
  const korak = Math.max(0.5, rr / 3);
  const pts = [s.pts[0]];
  for (let i = 1; i < s.pts.length; i++) {
    const a = s.pts[i - 1], b = s.pts[i];
    const l = Math.hypot(b[0] - a[0], b[1] - a[1]);
    if (l > korak && doDaljice(x, y, a, b) <= rr + korak) {
      // Le del odseka znotraj kroga s polmerom rr + korak (preseka daljice s krogom), da se dolga ravna črta ne zgosti vsa.
      const dx = b[0] - a[0], dy = b[1] - a[1], fx = a[0] - x, fy = a[1] - y, R = rr + korak;
      const A = dx * dx + dy * dy, B = 2 * (fx * dx + fy * dy), C = fx * fx + fy * fy - R * R;
      const D = Math.sqrt(Math.max(0, B * B - 4 * A * C));
      const t0 = Math.max(0, (-B - D) / (2 * A)), t1 = Math.min(1, (-B + D) / (2 * A));
      const n = Math.ceil(((t1 - t0) * l) / korak);
      for (let k = 0; n > 0 && k <= n; k++) {
        const t = t0 + ((t1 - t0) * k) / n;
        if (t <= 0 || t >= 1) continue;
        pts.push([a[0] + dx * t, a[1] + dy * t, (a[2] ?? 0.5) + ((b[2] ?? 0.5) - (a[2] ?? 0.5)) * t]);
      }
    }
    pts.push(b);
  }
  if (!pts.some(notri)) return null; // le debelina črte se dotika kroga: nič za rezati
  const kosi = [];
  let kos = [];
  for (const p of pts) {
    if (!notri(p)) kos.push(p);
    else if (kos.length) (kosi.push(kos), (kos = []));
  }
  if (kos.length) kosi.push(kos);
  return kosi
    .filter((k) => k.length >= 2 && dolzina(k) >= 0.5)
    .flatMap((k) => {
      const n = { ...s, pts: k, okvir: okvir(k) };
      delete n._pot;
      delete n.f; // kos lika ni več sklenjen: brez polnila (funkcija 21)
      return razdeli(n).map((d) => (d === n ? d : { ...d, okvir: okvir(d.pts) }));
    });
}

// Polmer poteze v točki s pritiskom p (pero: tanjše ob rahlem pritisku; poravnana oblika in označevalec enakomerno).
// Nalivno pero se na pritisk odzove močneje (rahlo 0,35 ×, močno 1,7 ×), svinčnik komaj; pri pritisku 0,5 (prst,
// miška) so vse vrste enako debele kot izbrana debelina. Nalivno je pod 0,5 izbočeno (običajen pritisk pisala
// 0,2–0,35 da 0,7–0,9 ×, ne lasu) in nikoli tanjše od 0,3 točke.
export function polmer(s, p = 0.5) {
  const w = (Number.isFinite(s.w) ? s.w : DEBELINE[s.o]?.[s.d]) ?? 2.2;
  if (s.o !== "pero" || s.r) return w / 2;
  const q = Math.max(0, Math.min(1, p));
  if (s.k === 1) return Math.max(0.15, (w / 2) * (q < 0.5 ? 0.35 + 0.65 * (q / 0.5) ** 0.6 : 1 + 0.7 * ((q - 0.5) / 0.5)));
  if (s.k === 2) return (w / 2) * (0.85 + 0.3 * q);
  return (w / 2) * (0.55 + 0.9 * q);
}

// Gladenje vhoda (drseče povprečje s prejšnjo zglajeno točko): manj tresenja roke, brez zamika na koncu poteze.
export function zgladi(prej, x, y, k = 0.45) {
  if (!prej) return [x, y];
  return [prej[0] + (x - prej[0]) * (1 - k), prej[1] + (y - prej[1]) * (1 - k)];
}

// Obris poteze s spremenljivo debelino: mnogokotnik (levi rob naprej, okrogel konec, desni rob nazaj, okrogel
// začetek). Risar ga zapolni s krivuljami skozi razpolovišča (stran.js), zato je rob gladek.
export function obris(s) {
  const pts = s.pts;
  const rs = pts.map((p) => polmer(s, p[2]));
  if (pts.length === 1 || dolzina(pts) < 0.5) return krog(pts[0][0], pts[0][1], rs[0]);
  // Zelo goste točke (pisalo poroča do 240 Hz) redčimo: normala iz sosednjih točk je takrat stabilnejša.
  const P = [pts[0]], R = [rs[0]];
  for (let i = 1; i < pts.length; i++) {
    const q = P[P.length - 1];
    if (Math.hypot(pts[i][0] - q[0], pts[i][1] - q[1]) >= 0.8 || i === pts.length - 1) {
      P.push(pts[i]);
      R.push(rs[i]);
    }
  }
  const L = [], D = [];
  for (let i = 0; i < P.length; i++) {
    const a = P[Math.max(0, i - 1)], b = P[Math.min(P.length - 1, i + 1)];
    let tx = b[0] - a[0], ty = b[1] - a[1];
    const l = Math.hypot(tx, ty) || 1;
    tx /= l;
    ty /= l;
    L.push([P[i][0] - ty * R[i], P[i][1] + tx * R[i]]);
    D.push([P[i][0] + ty * R[i], P[i][1] - tx * R[i]]);
  }
  const n = P.length - 1;
  const kot = (a, b) => Math.atan2(b[1] - a[1], b[0] - a[0]);
  const lok = (c, r, od) => Array.from({ length: 7 }, (_, k) => [c[0] + r * Math.cos(od - ((k + 1) * Math.PI) / 8), c[1] + r * Math.sin(od - ((k + 1) * Math.PI) / 8)]);
  const konec = lok(P[n], R[n], kot(P[n], L[n]));
  const zacetek = lok(P[0], R[0], kot(P[0], D[0]));
  return [...L, ...konec, ...D.reverse(), ...zacetek];
}
export function krog(x, y, r, n = 12) {
  return Array.from({ length: n }, (_, k) => [x + r * Math.cos((2 * Math.PI * k) / n), y + r * Math.sin((2 * Math.PI * k) / n)]);
}
