// Angleška različica datotek, ki niso koda: slike in skice lekcij (public/skice-lekcij/<paket>/slike.html, tisk.html) in
// podatki 3D (.json, prevediJson). Slovar predloge ima za ključ odsek besedila skupaj z oznakami v vrstici (<b>, <i>, <sub> …)
// ali vrednost vidnega atributa. Izvirnika ne spreminjamo; odsek brez prevoda ostane, le decimalna vejica postane pika.
const V_VRSTICI = /^<\/?(?:b|i|em|strong|sub|sup|tspan|u|s|a|br|code|mark|abbr)\b/i;
const ATRIBUT = /\s(aria-label|title|alt|placeholder|aria-valuetext|aria-description)="([^"]*)"/g;
// <b data-m="…">vrednost</b>: številka, ki jo piše koda skice, je svoj odsek.
const VREDNOST = /^<b data-m="/;
const BREZ_BESEDILA = /^<(style|script)\b/i;

/** Odseki predloge v vrstnem redu: { od, do, kljuc }. */
export function odseki(html) {
  const out = [];
  let od = 0, zaprto = null, v = false;
  const vrednost = (m) => (v ? m[0] === "</b>" && ((v = false), true) : (v = VREDNOST.test(m[0])));
  const besedilo = (konec) => {
    const s = html.slice(od, konec), jedro = s.trim();
    if (jedro.replace(/<[^>]*>/g, "").trim()) {
      const a = od + s.indexOf(jedro);
      out.push({ od: a, do: a + jedro.length, kljuc: jedro });
    }
  };
  for (const m of html.matchAll(/<!--[\s\S]*?-->|<\/?[a-zA-Z][^>]*>/g)) {
    if (zaprto) {
      if (m[0].toLowerCase() === `</${zaprto}>`) (zaprto = null), (od = m.index + m[0].length);
      continue;
    }
    if (V_VRSTICI.test(m[0]) && !vrednost(m)) continue;
    besedilo(m.index);
    od = m.index + m[0].length;
    for (const a of m[0].matchAll(ATRIBUT)) {
      const z = m.index + a.index + a[0].length - 1 - a[2].length;
      if (a[2].trim()) out.push({ od: z, do: z + a[2].length, kljuc: a[2] });
    }
    const b = BREZ_BESEDILA.exec(m[0]);
    if (b && !m[0].endsWith("/>")) zaprto = b[1].toLowerCase();
  }
  besedilo(html.length);
  return out;
}

export const decimalnaPika = (s) => s.replace(/(<[^>]*>)|(\d),(?=\d)/g, (z, oznaka, d) => oznaka || `${d}.`);
/** Predloga z angleškimi odseki; slovar: slovenski odsek → angleški. */
export function prevediHtml(html, slovar) {
  let out = "", i = 0;
  for (const o of odseki(html)) {
    out += html.slice(i, o.od) + (slovar[o.kljuc] ?? decimalnaPika(o.kljuc));
    i = o.do;
  }
  return out + html.slice(i);
}
const NI_BESEDA = /^(?:[km]?mol|cos|sin|tan|ln|max|min|ACC|ADP|ATP|COO|COOH|CPT|OCOR|RCOO|NaOH)$/;
/** Odseki z besedami, ki jih mora prevesti človek (številke, enote, formule in znaki količin ne štejejo). */
export const zaPrevod = (html) => [...new Set(odseki(html).map((o) => o.kljuc))].filter((k) => (k.replace(/<[^>]*>|&#?\w+;/g, " ").match(/[a-zčšžćđ]{3,}/gi) || []).some((b) => !NI_BESEDA.test(b)));

/** Podatki JSON z angleškimi vrednostmi; opis brez prevoda je prazen (angleški učenec ne dobi slovenskega). */
export function prevediJson(json, slovar) {
  return JSON.stringify(JSON.parse(json, (k, v) => (typeof v !== "string" ? v : (slovar[v] ?? (/^opis/.test(k) ? "" : k === "vrednost" ? decimalnaPika(v) : v)))));
}
