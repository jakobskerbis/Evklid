// Periodična decimalna števila v nalogi in odgovoru skenerja (AUDIT-326): »0.(6)«, »0.1(6)«, »0.\overline{6}«,
// »0,\overline{142857}« in »0.6̅« (kombinirana črta nad števko). Kalkulator jih ne pozna: »0.(6)« prebere kot 0·6 = 0, zato je
// bil pravilen odgovor x = 0.(6) za 3x = 2 »Napačno«, napačen x = 0 za 3x = 0.(6) pa »Preverjeno«.
// Zapis se prepiše v točen ulomek »(p/q)«. Zapis z oklepajem je lahko tudi zmnožek s piko (»2.(3)« = 2·3), zato ga skener
// bere na oba načina (server/scan.js); zapis s črto je enoumen.

// Ne za števko, ».«, »\«, »_« ali »0,« (»0,1.(3)« je lahko 0,1·3; dvoumno vejico presodi AUDIT-106). Za črko (»sin0.(3)«,
// »a1.(2)«) se zapis najde, a koda ne sodi (zamenjaj); »\cdot0.(3)« se prepiše.
const PREDNJI = String.raw`(?<![\d.\\_])(?<!\d,)`;
const ZADNJI = String.raw`(?![\d.(\u0304\u0305])`;
// »0,(6)« z vejico ostane dvoumen (seznam 0 in 6 ali perioda, AUDIT-106): koda ga ne prepiše in o njem ne sodi.
const OKLEPAJ = new RegExp(PREDNJI + String.raw`(\d+)(\.)(\d*)\(\s*(\d+)\s*\)` + ZADNJI, "g");
const CRTA = new RegExp(PREDNJI + String.raw`(\d+)([.,])(\d*)\\(?:overline|bar)\s*(?:\{\s*(\d+)\s*\}|(\d))` + ZADNJI, "g");
const KOMBINIRANA = new RegExp(PREDNJI + String.raw`(\d+)([.,])(\d*?)((?:\d[\u0304\u0305])+)` + ZADNJI, "g");
const OSTANEK = /\d[.,]\d*(?:\(\s*\d+\s*\)|\\(?:overline|bar)(?![A-Za-z]))|\d[\u0304\u0305]/;
const MAKS_STEVK = 60;

const gcd = (a, b) => (b ? gcd(b, a % b) : a);

/** Ulomek »(p/q)« za cel del, neperiodični in periodični del decimalk; null, če je števk preveč. */
export function ulomek(cel, ne, per) {
  if (cel.length + ne.length + per.length > MAKS_STEVK || !per) return null;
  const p = BigInt(cel + ne + per) - BigInt(cel + ne);
  const q = BigInt("9".repeat(per.length) + "0".repeat(ne.length));
  const d = gcd(p, q);
  return q / d === 1n ? `(${p / d})` : `(${p / d}/${q / d})`;
}

/** Prepis vseh periodičnih zapisov; ok:false, če zapisa ni mogoče točno in enoumno prepisati (predolg, za imenom funkcije). */
export function prepisi(niz, { oklepaj = true } = {}) {
  if (typeof niz !== "string") return { niz, najdeno: false, ok: true };
  let najdeno = false;
  let ok = true;
  // Število takoj za imenom funkcije ali za »}« (»\sin 0.\overline{3}x«, »\frac{d}{dx} 0.\overline{3}x^2«): ulomek v oklepaju
  // bi spremenil, kaj je argument (sin(1/3)·x namesto sin(x/3)), zato zapisa ne prepišemo in koda ne sodi.
  const zamenjaj = (cel, ne, per, i, ves) => {
    najdeno = true;
    const pred = ves.slice(0, i).replace(/\s+$/, "");
    const u = ulomek(cel, ne, per);
    if (!u || (/[A-Za-z}]$/.test(pred) && !/\\(?:cdot|times)$/.test(pred))) ok = false;
    return u ?? "";
  };
  let out = niz.replace(CRTA, (_, cel, _l, ne, a, b, i, ves) => zamenjaj(cel, ne, a ?? b, i, ves));
  out = out.replace(KOMBINIRANA, (_, cel, _l, ne, per, i, ves) => zamenjaj(cel, ne, per.replace(/[\u0304\u0305]/g, ""), i, ves));
  if (oklepaj) out = out.replace(OKLEPAJ, (_, cel, _l, ne, per, i, ves) => zamenjaj(cel, ne, per, i, ves));
  // Zapis, ki je videti periodičen, a ga nismo prepisali (»[1,1.(6)]«, »0,(6)«, »1,\overline{6}« za »digit,«): kalkulator bi ga
  // prebral kot zmnožek, zato koda ne sodi.
  if (oklepaj && OSTANEK.test(out)) ok = false;
  return { niz: out, najdeno, ok };
}

/** Ima besedilo zapis z oklepajem, ki je lahko tudi zmnožek s piko (»2.(3)« = 2·3, »1.5(2)« = 1,5·2)? */
export const dvoumenOklepaj = (niz) => typeof niz === "string" && new RegExp(OKLEPAJ.source).test(niz);
/** Zapis z oklepajem v odgovoru z decimalkami pred oklepajem (»1.5(2)«): perioda ali zmnožek 1,5·2. »0.(6)« je enoumen. */
const dvoumenVOdgovoru = (niz) => typeof niz === "string" && [...niz.matchAll(new RegExp(OKLEPAJ.source, "g"))].some((m) => m[3] !== "");

const vsakOdgovor = (sol, f) => {
  const out = { ...sol };
  if (typeof sol.value === "string") out.value = f(sol.value);
  if (Array.isArray(sol.solutions)) out.solutions = sol.solutions.map((s) => (typeof s === "string" ? f(s) : s));
  return out;
};

/**
 * Odgovor AI s periodičnimi zapisi, prepisanimi v ulomke. AI odgovarja s končnimi vrednostmi v zapisu kalkulatorja, zato je
 * »0.(6)« v odgovoru periodično število, ne zmnožek. Pri »1.5(2)« je lahko tudi zmnožek: takrat je v »zmnozek« odgovor,
 * prebran kot zmnožek (zapis s črto prepisan), in koda sodi le, kadar se obe branji ujemata. null, če zapisa ni mogoče
 * točno prepisati.
 */
export function periodicnoVOdgovoru(sol) {
  if (!sol || typeof sol !== "object") return { sol };
  let ok = true;
  let dvoumno = false;
  const p = (opts) => (s) => {
    const r = prepisi(s, opts);
    if (!r.ok) ok = false;
    if (opts.oklepaj && dvoumenVOdgovoru(s)) dvoumno = true;
    return r.niz;
  };
  const periodicno = vsakOdgovor(sol, p({ oklepaj: true }));
  const zmnozek = vsakOdgovor(sol, p({ oklepaj: false }));
  return ok ? { sol: periodicno, ...(dvoumno ? { zmnozek } : {}) } : null;
}
