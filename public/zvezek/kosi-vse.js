// Cela tabla iz kosov (korak 9 neskončne table, načrt tabla-iz-kosov-nacrt.md §3, PR 6): tisk in PDF, posnetek,
// sličica, prepis rokopisa in predogled različice potrebujejo črnilo vse table (ali njenih najgostejših kosov), urejevalnik
// pa ima v pomnilniku le vidne kose z obročem (zvezek-kosi.js, MAX_CISTIH). Čiste funkcije (testi v
// test/zvezek-kosi-vse.test.js); omrežje pride kot preberi (shramba-kosi.js beri).
//
// - naloziVse sestavi KOPIJO strani: kosi, ki so naloženi, pridejo iz pomnilnika (s spremembami te naprave), drugi s
//   strežnika (GET po MAX_BRANJE kosov, obNapredku po vsakem), združeni s tem, kar je naprava v kos narisala, ne da bi
//   ga naložila (kopija na napravi; kot shramba-kosi.js vstavi). Stran v urejevalniku se ne spremeni: meja pomnilnika
//   (24 kosov) velja ves čas, prebrani kosi gredo s kopijo, ko je opravilo (tisk, prepis …) končano.
// - budget: največ toliko kosov; več jih je: najgostejši po kazalu (n = število potez, kos samo na napravi: njegove
//   poteze), med enakimi po vrsti ky, kx. Sličica table: NAJ_SLICICA = 4 kosi.
// - Pregled od daleč (»Pokaži celo tablo«): kosi se ne nalagajo, nenaloženi se pokažejo kot okvirji črnila iz kazala
//   (okvirjiNenalozenih, stran-risanje.js risiObriseKosov).
import { razdeli, zdruzi, kljuc } from "./kosi.js";
import { MAX_BRANJE } from "./shramba-kosi.js";

export const NAJ_SLICICA = 4;

// Kazalo [[kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n]] → Map ključ → vnos
export const poKljucu = (kazalo) => new Map((kazalo || []).map((v) => [kljuc(v[0], v[1]), v]));

// Ključi kosov, ki jih zajame opravilo: vsi kosi kazala in kosi v pomnilniku (lokalni: razdeli), nad budget le
// najgostejši. kazalo: Map ključ → vnos.
export function izberiKose(kazalo, lokalni, budget = Infinity) {
  const n = new Map();
  for (const [k, v] of kazalo) n.set(k, v[8] || 0);
  for (const [k, kos] of lokalni) if (!n.has(k) && (kos.poteze.length || kos.predmeti.length)) n.set(k, kos.poteze.length + kos.predmeti.length);
  const kljuci = [...n.keys()];
  if (kljuci.length <= budget) return kljuci;
  const kx = (k) => k.split(",").map(Number);
  return kljuci
    .sort((a, b) => {
      const [ax, ay] = kx(a), [bx, by] = kx(b);
      return n.get(b) - n.get(a) || ay - by || ax - bx;
    })
    .slice(0, Math.max(0, budget));
}

// Kosi s strežnika po MAX_BRANJE: preberi(ključi) → Map ključ → kos (GET …/kosi). Vrne Map vseh prebranih.
export async function preberiKose(kljuci, preberi, { obNapredku = () => {}, out = new Map() } = {}) {
  for (let i = 0; i < kljuci.length; i += MAX_BRANJE) {
    const del = kljuci.slice(i, i + MAX_BRANJE);
    for (const [k, s] of await preberi(del)) out.set(k, s);
    obNapredku(Math.min(kljuci.length, i + del.length), kljuci.length);
  }
  return out;
}

// Kopija strani st s črnilom izbranih kosov (sinhrono, iz stanja v tem trenutku): naložen kos (nalozen(k)) ali kos brez
// prebranega iz pomnilnika (v vrstnem redu strani), prebran kos združen z lokalnim delom (zdruzi brez osnove).
export function sestavi(st, izbrani, { nalozen = () => false, prebrani = new Map() } = {}) {
  const lokalni = razdeli(st.poteze, st.predmeti || []);
  const zIzPomnilnika = new Set(), poteze = [], predmeti = [];
  const dodatne = [];
  for (const k of izbrani) {
    if (nalozen(k) || !prebrani.has(k)) zIzPomnilnika.add(k);
    else dodatne.push(zdruzi(prebrani.get(k), null, lokalni.get(k)));
  }
  const vzemi = new Set();
  for (const k of zIzPomnilnika) for (const x of [...(lokalni.get(k)?.poteze || []), ...(lokalni.get(k)?.predmeti || [])]) vzemi.add(x);
  for (const s of st.poteze) if (vzemi.has(s)) poteze.push(s);
  for (const p of st.predmeti || []) if (vzemi.has(p)) predmeti.push(p);
  for (const d of dodatne) (poteze.push(...d.poteze), predmeti.push(...d.predmeti));
  return { ...st, poteze, predmeti };
}

// Cela tabla (ali budget najgostejših kosov). o: kazalo (Map), nalozen(k), preberi(ključi), budget, obNapredku(n, vseh),
// prebrani (Map, predpomnilnik: kos v njem se ne bere znova). Vrne { stran, kosov, vseh }.
export async function naloziVse(st, { kazalo, nalozen = () => false, preberi, budget = Infinity, obNapredku = () => {}, prebrani = new Map() }) {
  const lokalni = razdeli(st.poteze, st.predmeti || []);
  const izbrani = izberiKose(kazalo, lokalni, budget);
  const zaBranje = izbrani.filter((k) => kazalo.has(k) && !nalozen(k) && !prebrani.has(k));
  if (zaBranje.length) await preberiKose(zaBranje, preberi, { obNapredku, out: prebrani });
  const vseh = new Set([...kazalo.keys(), ...[...lokalni].filter(([, x]) => x.poteze.length || x.predmeti.length).map(([k]) => k)]).size;
  return { stran: sestavi(st, izbrani, { nalozen, prebrani }), kosov: izbrani.length, vseh };
}

// Okvirji črnila nenaloženih kosov kazala (vnosi z okvirjem) za pregled od daleč.
export const okvirjiNenalozenih = (kazalo, nalozen) => [...kazalo].filter(([k, v]) => v[4] != null && !nalozen(k)).map(([, v]) => [v[4], v[5], v[6], v[7]]);

// Kosov kazala, katerih okvir črnila seka okno [x0, y0, x1, y1] (kot vidni v kosi.js vidniKosi, brez obroča).
export function steviloVidnih(kazalo, [x0, y0, x1, y1]) {
  let n = 0;
  for (const v of kazalo.values()) if (v[4] != null && v[4] <= x1 && v[6] >= x0 && v[5] <= y1 && v[7] >= y0) n++;
  return n;
}

// Predogled različice (server/zvezek.js GET …/razlicice/:rid): različica table iz kosov ima vsebino = glavo in kosi =
// [{ kx, ky, vsebina }] (vsi kosi različice); vrne vsebino cele table (poteze in predmeti vseh kosov).
export function vsebinaRazlicice(r) {
  const vs = r?.vsebina;
  if (!Array.isArray(r?.kosi)) return vs;
  return { ...vs, poteze: [...(vs?.poteze || []), ...r.kosi.flatMap((k) => k.vsebina?.poteze || [])], predmeti: [...(vs?.predmeti || []), ...r.kosi.flatMap((k) => k.vsebina?.predmeti || [])] };
}
