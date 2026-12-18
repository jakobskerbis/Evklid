// Besedilo v pisavi (ideja 50): natipkano besedilo postane poteze peresa v pisani (rokopisni) pisavi, ki jih učenec
// premika, pobarva, zbriše ali zravna kot svoj zapis. Pisava je pripravljena (EMS Felix, pisava-felix.js), ni učenčeva:
// posnemanje učenčeve pisave bi potrebovalo model AI in vzorce njegove pisave (Apple Smart Script), tega Evklid ne dela.
// Črke s strešico in drugimi znaki (č, š, ž, ć, ő, ű) so sestavljene iz osnovne črke in znaka nad njo, đ in Đ iz d, D in prečke.
// Čiste funkcije (preizkusi v test/zvezek-pisava.test.js); zvezek.js vstavi poteze z izborom (kot element).
import PISAVA from "./pisava-felix.js";

export const MAX_BESEDILA = 200;
// velikost: višina velike črke v točkah strani (≈ 0,7 razmika črt, kot Evklidov zapis na črtah)
export const PISAVA_BESEDILA = Object.freeze({ velikost: 21, razmik: 30, sirina: 640 });

const VELIKA = 700; // višina velike črke v enotah pisave (1000 na em)
// nadomestki: znaki, ki jih pisava nima, a imajo enako obliko
const NADOMESTKI = { "−": "-", "–": "-", "—": "-", "‘": "'", "’": "'", "‚": ",", "\t": " ", " ": " ", " ": " ", " ": " ", "⋅": "·", "∶": ":" };
// nadomestki z več znaki (tri pike, spodnji narekovaj, ≤ in ≥ s tipkovnice zvezka)
const VEC_ZNAKOV = [[/…/g, "..."], [/„/g, ",,"], [/≤/g, "<="], [/≥/g, ">="]];
// nevidni znaki (izbira oblike emojija, spoj): ne štejejo kot manjkajoči
const NEVIDNI = /[\u200b-\u200d\ufe0e\ufe0f\u2060]/g;
// znaki nad (ali pod) črko iz razstavljene oblike (NFD)
const ZNAKI = { "́": "´", "̀": "`", "̈": "¨", "̂": "^", "̃": "~", "̧": "¸", "\u030a": "°" };

const okvirG = (pol) => {
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  for (const p of pol) for (let i = 0; i < p.length; i += 2) (x0 = Math.min(x0, p[i])), (x1 = Math.max(x1, p[i])), (y0 = Math.min(y0, p[i + 1])), (y1 = Math.max(y1, p[i + 1]));
  return { x0, y0, x1, y1 };
};
const zamakniG = (pol, dx, dy) => pol.map((p) => p.map((v, i) => v + (i % 2 ? dy : dx)));
// strešica (ˇ) in dvojni ostrivec (˝): pisava ju nima, narišeta se
const STRESICA = [[-60, 70, 0, 0, 60, 70]];
const DVOJNI = (a) => [...zamakniG(a, -45, 0), ...zamakniG(a, 45, 0)];

// x, kjer poteze sekajo višino y (za prečko đ, Đ)
const preseki = (pol, y) => {
  const xs = [];
  for (const p of pol)
    for (let i = 2; i < p.length; i += 2) {
      const [xa, ya, xb, yb] = [p[i - 2], p[i - 1], p[i], p[i + 1]];
      if ((ya - y) * (yb - y) <= 0 && ya !== yb) xs.push(xa + ((xb - xa) * (y - ya)) / (yb - ya));
    }
  return xs;
};
// đ in Đ se ne razstavita (NFD): d s prečko čez vrh debla, D s prečko čez deblo na sredini
const PRECKA = { "đ": ["d", 0.8, Math.max, 60, 70], "Đ": ["D", 0.45, Math.min, 90, 70] };
function sPrecko(z) {
  const [o, h, izberi, levo, desno] = PRECKA[z];
  const g = PISAVA[o];
  if (!g) return null;
  const y = okvirG(g[1]).y1 * h;
  const xs = preseki(g[1], y);
  if (!xs.length) return null;
  const x = izberi(...xs);
  return [g[0], [...g[1], [x - levo, y, x + desno, y]]];
}

// Črka → [premik, poteze] v enotah pisave ali null (pisava znaka nima).
export function crka(z) {
  z = NADOMESTKI[z] ?? z;
  // velika črka z naglasom (Á, Ö, Å …): v pisavi sega naglas do prejšnje vrstice, zato se sestavi kot Č
  const velika = z !== z.toLowerCase() && z.normalize("NFD").length > 1;
  if (PISAVA[z] && !velika) return PISAVA[z];
  if (PRECKA[z]) return sPrecko(z);
  return sestavi(z) || PISAVA[z] || null;
}
function sestavi(z) {
  const [osnova, ...znaki] = z.normalize("NFD");
  const g = PISAVA[osnova];
  if (!g || !znaki.length) return null;
  let pol = g[1];
  const o = okvirG(pol);
  const sx = (o.x0 + o.x1) / 2;
  for (const zn of znaki) {
    let p;
    if (zn === "̌") p = STRESICA;
    else if (zn === "̋") p = PISAVA["´"] && DVOJNI(zamakniG(PISAVA["´"][1], -okvirG(PISAVA["´"][1]).x0 - 30, 0));
    else if (ZNAKI[zn] && PISAVA[ZNAKI[zn]]) p = PISAVA[ZNAKI[zn]][1];
    if (!p?.length) return null;
    const m = okvirG(p);
    const spodaj = zn === "̧";
    // znak nad črko (60 enot nad vrhom, krožec 25) ali pod njo (cedilja), na sredini črke
    const dy = spodaj ? o.y0 - 20 - m.y1 : o.y1 + (zn === "\u030a" ? 25 : 60) - m.y0; // krožec (Å) je visok, zato bliže
    pol = [...pol, ...zamakniG(p, sx - (m.x0 + m.x1) / 2, dy)];
  }
  return [g[0], pol];
}

// Besedilo → { poteze (levi zgornji kot v 0, 0), manjka: znaki brez oblike, osnovnica: y prve osnovnice }. Vrstice se lomijo ob \n in po besedah,
// ko bi vrstica presegla sirina (točke strani); beseda, širša od sirina (dolg naslov, formula brez presledkov), se razdeli
// med črkami, da zapis ostane na strani. Prazne vrstice na začetku se izpustijo. Barva, debelina in širina peresa (b, d, w) kot pri pisanju.
export function besediloVPoteze(besedilo, { b = "modra", d = 0, w = null, velikost = PISAVA_BESEDILA.velikost, razmik = PISAVA_BESEDILA.razmik, sirina = PISAVA_BESEDILA.sirina } = {}) {
  const k = velikost / VELIKA;
  const presledek = (PISAVA[" "]?.[0] ?? 378) * k;
  const manjka = new Set();
  const poteze = [];
  const besedaV = (beseda) => {
    let x = 0;
    const deli = [];
    for (const z of beseda) {
      const g = crka(z);
      if (!g) {
        manjka.add(z);
        x += presledek;
        continue;
      }
      deli.push({ x, pol: g[1] });
      x += g[0] * k;
    }
    return { sirina: x, deli };
  };
  let y = velikost; // osnovnica prve vrstice: velika črka se začne pri y 0
  let cisto = String(besedilo).normalize("NFC").replace(NEVIDNI, "");
  cisto = [...cisto].slice(0, MAX_BESEDILA).join(""); // po znakih (emoji ni razpolovljen)
  for (const [re, nad] of VEC_ZNAKOV) cisto = cisto.replace(re, nad);
  const vrstice = cisto.replace(/\r\n?/g, "\n").split("\n");
  while (vrstice.length && !vrstice[0].trim()) vrstice.shift();
  // beseda, širša od vrstice: kosi, ki vsak gre v svojo vrstico
  const kosi = (beseda) => {
    const out = [[]];
    let x = 0;
    for (const z of beseda) {
      const w = (crka(z)?.[0] ?? 0) * k || presledek;
      if (out.at(-1).length && x + w > sirina) out.push([]), (x = 0);
      out.at(-1).push(z);
      x += w;
    }
    return out.map((d) => d.join(""));
  };
  vrstice.forEach((vrstica, n) => {
    if (n) y += razmik;
    let x = 0;
    for (const cela of vrstica.split(/ +/)) {
      if (!cela) continue;
      for (const [j, beseda] of (besedaV(cela).sirina > sirina ? kosi(cela) : [cela]).entries()) {
        const v = besedaV(beseda);
        if (x > 0 && (j > 0 || x + presledek + v.sirina > sirina)) (y += razmik), (x = 0);
        else if (x > 0) x += presledek;
        for (const { x: dx, pol } of v.deli)
          for (const p of pol) {
            if (p.length < 4) continue;
            const pts = [];
            for (let i = 0; i < p.length; i += 2) pts.push([x + dx + p[i] * k, y - p[i + 1] * k, 0.5]);
            poteze.push({ o: "pero", b, d, ...(w ? { w } : {}), pts });
          }
        x += v.sirina;
      }
    }
  });
  if (!poteze.length) return { poteze, manjka: [...manjka], osnovnica: 0 };
  // levi zgornji kot v (0, 0) (kot element, zvezek.js vstavi)
  let x0 = Infinity, y0 = Infinity;
  for (const s of poteze) for (const [px, py] of s.pts) (x0 = Math.min(x0, px)), (y0 = Math.min(y0, py));
  for (const s of poteze) s.pts = s.pts.map(([px, py, p]) => [px - x0, py - y0, p]);
  // osnovnica: y prve osnovnice glede na vrh (zvezek.js jo postavi na črto papirja)
  return { poteze, manjka: [...manjka], osnovnica: velikost - y0 };
}
