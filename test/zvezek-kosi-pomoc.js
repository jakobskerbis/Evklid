// Tabla iz kosov za teste brez brskalnika (PR 6, public/zvezek/kosi-vse.js): 8 × 5 kosov z različno gostoto, v
// pomnilniku (stran urejevalnika) le kosi 0,0, 1,0, 0,1 in 1,1, v nenaloženem kosu 6,4 ena poteza samo na napravi
// (kopija na napravi, kos se še ni naložil). Strežnik: Map ključ → kos, preberi beleži zahteve (ključi na GET).
import { vZapis, izZapisa, okvir, KOS } from "../public/zvezek/poteza.js";
import { kljuc } from "../public/zvezek/kosi.js";

export const SIR = 8, VIS = 5;
export const OB = [0, 0, SIR * KOS, VIS * KOS];
export const NALOZENI = ["0,0", "1,0", "0,1", "1,1"];
export const gostota = (kx, ky) => 1 + ((kx * 7 + ky * 3) % 9); // potez v kosu
const crta = (x, y) => Array.from({ length: 9 }, (_, i) => [x + i * 10, y + (i % 2) * 6, 0.5]);
// poteze kosa: v notranjosti kosa (200–900 točk od roba)
export const zapisiKosa = (kx, ky) => Array.from({ length: gostota(kx, ky) }, (_, j) => vZapis({ o: "pero", b: "crna", d: 1, pts: crta(kx * KOS + 200 + (j % 5) * 140, ky * KOS + 200 + Math.floor(j / 5) * 300) }, OB));

export function tablaKosov() {
  const streznik = new Map();
  const kazalo = new Map();
  for (let ky = 0; ky < VIS; ky++)
    for (let kx = 0; kx < SIR; kx++) {
      const poteze = zapisiKosa(kx, ky);
      const k = kljuc(kx, ky);
      streznik.set(k, { kx, ky, razlicica: 1, vsebina: { v: 1, poteze, predmeti: [] } });
      let b = null;
      for (const z of poteze) {
        const o = okvir(izZapisa(z).pts);
        b = b ? [Math.min(b[0], o.x0), Math.min(b[1], o.y0), Math.max(b[2], o.x1), Math.max(b[3], o.y1)] : [o.x0, o.y0, o.x1, o.y1];
      }
      kazalo.set(k, [kx, ky, 1, JSON.stringify(poteze).length, ...b.map((v, i) => (i < 2 ? Math.floor(v) : Math.ceil(v))), poteze.length]);
    }
  const lokalna = izZapisa(vZapis({ o: "pero", b: "rdeca", d: 1, pts: crta(6 * KOS + 1000, 4 * KOS + 1000) }, OB));
  const st = { id: 9, format: "neskoncna", predloga: "karo", ob: OB.slice(), kosi: 1, kazalo: [...kazalo.values()], poteze: [...NALOZENI.flatMap((k) => streznik.get(k).vsebina.poteze.map(izZapisa)), lokalna], predmeti: [] };
  const zahteve = [];
  const preberi = async (kljuci) => {
    zahteve.push(kljuci.slice());
    return new Map(kljuci.map((k) => [k, streznik.get(k)]));
  };
  return { st, kazalo, streznik, zahteve, preberi, lokalna, nalozen: (k) => NALOZENI.includes(k) };
}
// okvir črnila vseh kosov strežnika in lokalne poteze [x0, y0, x1, y1]
export function okvirVsega({ kazalo, lokalna }) {
  const b = [Infinity, Infinity, -Infinity, -Infinity];
  const o = okvir(lokalna.pts);
  for (const v of [...kazalo.values()].map((v) => v.slice(4, 8)).concat([[o.x0, o.y0, o.x1, o.y1]])) [b[0], b[1], b[2], b[3]] = [Math.min(b[0], v[0]), Math.min(b[1], v[1]), Math.max(b[2], v[2]), Math.max(b[3], v[3])];
  return b;
}
