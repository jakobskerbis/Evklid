// Prevod besedil v kodi med izvajanjem. Uporabljajo ga samo prevedeni moduli (naslov …?l=en), ki jih strežnik pripravi iz
// slovenskih (server/prevodi/pretvornik.js); slovenski moduli tega modula ne uvozijo. Isti modul uporabljajo prevedeni
// generatorji nalog na strežniku. Besede, ki jih pretvornik v kodi pusti slovenske (lahko so tudi ključi), prevedemo šele ob izpisu.
const skupno = new Map();

const zamenjajPrvo = (s, velika) => (velika ? s[0].toUpperCase() : s[0].toLowerCase()) + s.slice(1);
const najdi = (m, s) => {
  const v = m.get(s);
  if (v !== undefined || !s) return v;
  const velika = s[0] !== s[0].toLowerCase();
  const w = m.get(zamenjajPrvo(s, !velika)); // isti niz z drugačno začetnico (koda jo spreminja na začetku in sredi stavka)
  return w ? zamenjajPrvo(w, velika) : undefined;
};

const VIDNE = new Set(["aria-label", "title", "placeholder", "alt", "aria-description", "aria-roledescription", "aria-valuetext"]);
const dodaj = (v) => (v === undefined ? v : `${v}.`);

export const neprevedene = new Set(); // strežnik: slovenske besede v kodi, ki še nimajo prevoda
export function prevajalec(besede = {}, manjka = "") {
  for (const b of manjka ? manjka.split(" ") : []) neprevedene.add(b);
  const lastne = new Map(Object.entries(besede));
  for (const [k, v] of lastne) if (!skupno.has(k)) skupno.set(k, v);
  // Natančno ujemanje niza (tudi z drugačno začetnico, brez pike na koncu in s presledki ob robu); vse drugo gre nespremenjeno.
  const beseda = (x) => {
    const v = najdi(lastne, x) ?? najdi(skupno, x);
    if (v !== undefined || x.length < 12) return v;
    if (x.endsWith(".")) return dodaj(najdi(lastne, x.slice(0, -1)) ?? najdi(skupno, x.slice(0, -1)));
    const w = najdi(lastne, `${x}.`) ?? najdi(skupno, `${x}.`);
    return w?.replace(/\.$/, "");
  };
  const t = (x) => {
    if (typeof x !== "string" || x.length < 2) return x;
    const v = beseda(x);
    if (v !== undefined) return v;
    const jedro = x.trim();
    if (jedro.length < 2 || jedro.length === x.length) return x;
    const w = beseda(jedro);
    return w === undefined ? x : x.replace(jedro, () => w);
  };
  const c = (x) => (typeof x === "string" && x ? ((x = t(x)), zamenjajPrvo(x, true)) : x);
  // Predloga »besedilo ⟨1⟩ …«: izrazi so izračunani v prvotnem vrstnem redu, izpišejo se po številkah.
  const f = (predloga, ...izrazi) => predloga.replace(/⟨(\d+)⟩/g, (_, k) => `${t(izrazi[k - 1])}`);
  const j = (a, ...s) => (Array.isArray(a) && s.length < 2 ? a.map(t).join(...s.map(t)) : a.join(...s));
  const a = (ime, x) => (VIDNE.has(ime) ? t(x) : x);
  return { t, c, f, j, a, u: naslov };
}

// Naslov modula za import(): prevedena različica (?l=en), razen knjižnic in tujih naslovov.
export function naslov(spec) {
  const s = String(spec);
  if (/(?:^|\/)vendor\//.test(s) || /[?&]l=/.test(s) || /^(?:data|blob):/.test(s)) return s;
  if (/^https?:/.test(s) && !(typeof location !== "undefined" && s.startsWith(`${location.origin}/`))) return s;
  if (!/\.m?js(?:[?#]|$)/.test(s)) return s;
  return s.includes("?") ? s.replace("?", "?l=en&") : `${s}?l=en`;
}
