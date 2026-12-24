// Dopolnitev pregleda mrež (preveri-mreze.mjs) za modele, ki so eno vodotesno telo, razrezano na dele (srce): del je sam
// zase odprt tam, kjer se stika s sosednjim. Tak rob je šiv, ne luknja, a samo če ima isti rob (obe oglišči na istem mestu,
// brez dodatne tolerance) tudi drug del, ki je viden v istem pogledu. Vse drugo ostane luknja in mora biti 0.
// Velja izključno za spodaj naštete datoteke (srce, oko, možgani); pri vseh drugih se ne spremeni nič.

// Pogleda organa (skrijTkiva v organi-3d/srce.json): »prerez« skrije pokrov (tkiva s pripono -p), »celota« rezno ploskev.
// V pogledu »celota« se ne preverja samo stik z notranjo steno votlin (endokard, svetlina žil na pokrovu): notranjost
// pokrova v datoteki ni, ker je zaprto srce ne pokaže (svetlina-p zato ni preverjena v nobenem pogledu). V pogledu »prerez«, kjer je endokard viden, se preverja tudi on.
const SRCE = {
  prerez: { viden: (t) => !t.endsWith("-p"), preveri: () => true },
  celota: { viden: (t) => t !== "rez", preveri: (t) => t !== "endokard" && t !== "svetlina-p" },
};
// Oko (organi-3d/oko.json, scripts/atlas/oko2): »prerez« skrije pokrov (-p), »celota« rezni ploskvi ter lečo in zonularna vlakna
// (skrita tudi v JSON). Pokrov ima vse ploskve, zato se v obeh pogledih preverja vse, kar je vidno.
const OKO_C = new Set(["rez", "rez-prozorno", "rez-steklovina", "leča", "leča-p", "vlakna", "vlakna-p"]);
const OKO = { // stik: rob roženice v beločnici, na rezu viden kot plošča v prekatu, zato samo v celoti
  prerez: { viden: (t) => !t.endsWith("-p") && t !== "stik", preveri: () => true },
  celota: { viden: (t) => !OKO_C.has(t), preveri: () => true },
};
// Možgani (organi-3d/mozgani.json, scripts/atlas/mozgani2): »prerez« skrije desno stran (-p), »celota« rezno ploskev.
const MOZGANI = {
  prerez: { viden: (t) => !t.endsWith("-p"), preveri: () => true },
  celota: { viden: (t) => t !== "rez", preveri: () => true },
};
export const ENO_TELO = { "srce.glb": SRCE, "srce-telefon.glb": SRCE, "oko.glb": OKO, "oko-telefon.glb": OKO, "mozgani.glb": MOZGANI, "mozgani-telefon.glb": MOZGANI };

/**
 * Odprti robovi vsakega dela, ki v katerem od pogledov niso tudi rob drugega vidnega dela.
 * deli: [{ tkivo, p: Float64Array svetovnih položajev, idx: indeksi ali null }]
 * Vrne za vsak del { odprtiRobovi, luknje, zanke } po najslabšem pogledu.
 */
export function nepokritiRobovi(deli, pogledi) {
  const izid = deli.map(() => ({ odprtiRobovi: 0, luknje: 0, zanke: [] }));
  // Skupno varjenje vseh delov po položaju, zrno 1e-5 diagonale telesa (≈ 3 µm).
  const mn = [Infinity, Infinity, Infinity], mx = [-Infinity, -Infinity, -Infinity];
  for (const { p } of deli) for (let i = 0; i < p.length; i++) { const c = i % 3; if (p[i] < mn[c]) mn[c] = p[i]; if (p[i] > mx[c]) mx[c] = p[i]; }
  const eps = (Math.hypot(mx[0] - mn[0], mx[1] - mn[1], mx[2] - mn[2]) || 1) * 1e-5;
  const B = 131072;
  const kljuci = new Map(), tocke = [];
  const zvar = deli.map(({ p }) => {
    const z = new Uint32Array(p.length / 3);
    for (let i = 0; i < z.length; i++) {
      const k = Math.round((p[i * 3] - mn[0]) / eps) * B * B + Math.round((p[i * 3 + 1] - mn[1]) / eps) * B + Math.round((p[i * 3 + 2] - mn[2]) / eps);
      let w = kljuci.get(k);
      if (w === undefined) { w = kljuci.size; kljuci.set(k, w); tocke.push([p[i * 3], p[i * 3 + 1], p[i * 3 + 2]]); }
      z[i] = w;
    }
    return z;
  });
  const N = kljuci.size;
  // Robovi po delih: ključ roba → število ploskev.
  const robovi = deli.map(({ p, idx }, d) => {
    const m = new Map();
    const n = idx ? idx.length : p.length / 3;
    for (let f = 0; f + 2 < n; f += 3) {
      const t = [0, 1, 2].map((k) => zvar[d][idx ? idx[f + k] : f + k]);
      if (t[0] === t[1] || t[1] === t[2] || t[0] === t[2]) continue;
      for (let k = 0; k < 3; k++) { const a = t[k], b = t[(k + 1) % 3]; const e = Math.min(a, b) * N + Math.max(a, b); m.set(e, (m.get(e) || 0) + 1); }
    }
    return m;
  });
  for (const { viden, preveri } of Object.values(pogledi)) {
    const vidni = deli.map((x) => viden(x.tkivo));
    const kje = new Map(); // rob → število vidnih delov, ki ga imajo
    robovi.forEach((m, d) => { if (vidni[d]) for (const e of m.keys()) kje.set(e, (kje.get(e) || 0) + 1); });
    deli.forEach((x, d) => {
      if (!vidni[d] || !preveri(x.tkivo)) return;
      const goli = [];
      for (const [e, n] of robovi[d]) if (n === 1 && kje.get(e) === 1) goli.push([Math.floor(e / N), e % N]);
      if (goli.length <= izid[d].odprtiRobovi) return;
      const par = new Map();
      const najdi = (v) => { while (par.get(v) !== v) v = par.get(v); return v; };
      for (const r of goli) { for (const v of r) if (!par.has(v)) par.set(v, v); par.set(najdi(r[0]), najdi(r[1])); }
      const zanke = new Map();
      for (const [a, b] of goli) {
        const k = najdi(a), z = zanke.get(k) || { robov: 0, obseg: 0 };
        z.robov++; z.obseg += Math.hypot(tocke[a][0] - tocke[b][0], tocke[a][1] - tocke[b][1], tocke[a][2] - tocke[b][2]);
        zanke.set(k, z);
      }
      izid[d] = { odprtiRobovi: goli.length, luknje: zanke.size, zanke: [...zanke.values()].sort((u, v) => v.obseg - u.obseg) };
    });
  }
  return izid;
}
