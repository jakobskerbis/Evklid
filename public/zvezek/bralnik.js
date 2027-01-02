// Bralnik strani (ideja 40): besedilo strani (prepis rokopisa in Evklidovi zapisi) v veliki pisavi in branje na glas
// (govor brskalnika, brez strežnika). Matematični zapis se za glas prepiše v besede jezika vmesnika (x^2 → »x na 2«).
// Brez DOM razen govora (preizkusi v test/zvezek-bralnik.test.js).

export const KLJUC_BRALNIKA = "evklid.zvezek.bralnik"; // velikost pisave na tej napravi (ni osebni podatek)
export const PISAVA = Object.freeze({ min: 18, max: 42, korak: 4, privzeto: 26 });

// besede za matematične znake; jezik vmesnika (sl, en, de, hr, it, hu), drugače angleško
const BESEDE = {
  sl: { oklepaj: "oklepaj", zaklepaj: "zaklepaj", na: "na", kvadrat: "na kvadrat", kub: "na kub", krat: "krat", deljeno: "deljeno z", plus: "plus", minus: "minus", je: "je enako", ni: "ni enako", manj: "je manjše od", vec: "je večje od", manjEn: "je manjše ali enako", vecEn: "je večje ali enako", koren: "koren iz", pi: "pi", plusMinus: "plus minus", sledi: "sledi", ulomek: "ulomek", greProti: "gre proti", priblizno: "je približno", neskoncno: "neskončno", stopinj: "stopinj", abs: "absolutna vrednost" },
  en: { oklepaj: "open bracket", zaklepaj: "close bracket", na: "to the power of", kvadrat: "squared", kub: "cubed", krat: "times", deljeno: "divided by", plus: "plus", minus: "minus", je: "equals", ni: "is not equal to", manj: "is less than", vec: "is greater than", manjEn: "is less than or equal to", vecEn: "is greater than or equal to", koren: "the square root of", pi: "pi", plusMinus: "plus or minus", sledi: "implies", ulomek: "fraction", greProti: "tends to", priblizno: "is approximately", neskoncno: "infinity", stopinj: "degrees", abs: "the absolute value of" },
  de: { oklepaj: "Klammer auf", zaklepaj: "Klammer zu", na: "hoch", kvadrat: "zum Quadrat", kub: "hoch drei", krat: "mal", deljeno: "geteilt durch", plus: "plus", minus: "minus", je: "gleich", ni: "ungleich", manj: "kleiner als", vec: "größer als", manjEn: "kleiner oder gleich", vecEn: "größer oder gleich", koren: "Wurzel aus", pi: "Pi", plusMinus: "plus minus", sledi: "daraus folgt", ulomek: "Bruch", greProti: "gegen", priblizno: "ungefähr gleich", neskoncno: "unendlich", stopinj: "Grad", abs: "Betrag von" },
  hr: { oklepaj: "otvorena zagrada", zaklepaj: "zatvorena zagrada", na: "na", kvadrat: "na kvadrat", kub: "na kub", krat: "puta", deljeno: "podijeljeno s", plus: "plus", minus: "minus", je: "jednako je", ni: "nije jednako", manj: "manje je od", vec: "veće je od", manjEn: "manje je ili jednako", vecEn: "veće je ili jednako", koren: "korijen iz", pi: "pi", plusMinus: "plus minus", sledi: "slijedi", ulomek: "razlomak", greProti: "teži prema", priblizno: "približno je", neskoncno: "beskonačno", stopinj: "stupnjeva", abs: "apsolutna vrijednost" },
  it: { oklepaj: "aperta parentesi", zaklepaj: "chiusa parentesi", na: "elevato alla", kvadrat: "al quadrato", kub: "al cubo", krat: "per", deljeno: "diviso", plus: "più", minus: "meno", je: "uguale a", ni: "diverso da", manj: "minore di", vec: "maggiore di", manjEn: "minore o uguale a", vecEn: "maggiore o uguale a", koren: "radice quadrata di", pi: "pi greco", plusMinus: "più o meno", sledi: "quindi", ulomek: "frazione", greProti: "tende a", priblizno: "circa uguale a", neskoncno: "infinito", stopinj: "gradi", abs: "valore assoluto di" },
  hu: { oklepaj: "nyitó zárójel", zaklepaj: "záró zárójel", na: "hatvány", kvadrat: "a négyzeten", kub: "a köbön", krat: "szorozva", deljeno: "osztva", plus: "plusz", minus: "mínusz", je: "egyenlő", ni: "nem egyenlő", manj: "kisebb, mint", vec: "nagyobb, mint", manjEn: "kisebb vagy egyenlő", vecEn: "nagyobb vagy egyenlő", koren: "négyzetgyök", pi: "pí", plusMinus: "plusz-mínusz", sledi: "következik", ulomek: "tört", greProti: "tart", priblizno: "körülbelül", neskoncno: "végtelen", stopinj: "fok", abs: "abszolút értéke" },
};

// Matematični zapis v besede za govor. Besedilo brez matematike ostane (le odvečni presledki gredo).
const NADPIS = Object.fromEntries([..."⁺⁻⁰¹²³⁴⁵⁶⁷⁸⁹"].map((c, i) => [c, "+-0123456789"[i]]));
export function zaGlas(besedilo, jezik = "sl") {
  const b = BESEDE[jezik] || BESEDE.en;
  let s = String(besedilo ?? "").replace(/\s+/g, " ").trim();
  if (!s) return "";
  s = s
    .replace(/\\(?:cdot|times)/g, "·")
    // decimalna pika ali vejica brez vodilne ničle (.5 + 1 je »0,5 plus 1«, ne »5 plus 1«; AUDIT-440)
    .replace(/(^|[\s([{=+\-−*/·×:;,<>≤≥≈≠±])([.,])(?=\d)/gu, "$10$2")
    .replace(/\bsqrt\s*\(/gi, ` ${b.koren} (`)
    .replace(/√\s*/g, ` ${b.koren} `)
    .replace(/\bpi\b|π/gi, ` ${b.pi} `)
    .replace(/±/g, ` ${b.plusMinus} `)
    // nadpisan eksponent (10²³, 2⁻³, x⁴): cel niz nadpisanih znakov je en eksponent ^…, ne ² in ³ posamično (AUDIT-290)
    .replace(/[⁺⁻⁰¹²³⁴⁵⁶⁷⁸⁹]+/g, (m) => `^${[...m].map((c) => NADPIS[c]).join("")}`)
    // potence: x^2 »na kvadrat«, x^3 »na kub«, x^n »na n«, x² … Kvadrat in kub le za cel eksponent 2 ali 3; sestavljen
    // eksponent v oklepaju z mejama (x^(2+1) »x na oklepaj 2 plus 1 zaklepaj«, ne »x na kvadrat plus 1«: pregled #1498)
    .replace(/\^\s*\(\s*2\s*\)|\^\s*2(?!\d|[.,]\d)|²/g, ` ${b.kvadrat} `)
    .replace(/\^\s*\(\s*3\s*\)|\^\s*3(?!\d|[.,]\d)|³/g, ` ${b.kub} `)
    .replace(/\^\s*\(((?:[^()]|\([^()]*\))*)\)/g, ` ${b.na} ${b.oklepaj} $1 ${b.zaklepaj} `)
    .replace(/\^\s*/g, ` ${b.na} `)
    .replace(/[*·×]/g, ` ${b.krat} `)
    .replace(/⇒/g, ` ${b.sledi} `)
    .replace(/→/g, ` ${b.greProti} `)
    .replace(/≈/g, ` ${b.priblizno} `)
    .replace(/∞/g, ` ${b.neskoncno} `)
    .replace(/°/g, ` ${b.stopinj} `)
    // |x| (absolutna vrednost): par navpičnic okoli kratkega izraza brez drugih navpičnic
    .replace(/\|([^|]{1,40})\|/g, ` ${b.abs} ($1) `)
    // 10:2 (deljenje z dvopičjem med števili; ura 14:05 in razmerje sta redka v računih)
    .replace(/(\d)\s*:\s*(?=\d)/g, `$1 ${b.deljeno} `)
    .replace(/≤|<=/g, ` ${b.manjEn} `)
    .replace(/≥|>=/g, ` ${b.vecEn} `)
    .replace(/≠|!=/g, ` ${b.ni} `)
    .replace(/</g, ` ${b.manj} `)
    .replace(/>/g, ` ${b.vec} `)
    .replace(/=/g, ` ${b.je} `)
    .replace(/\+/g, ` ${b.plus} `)
    // minus; vezaj med dvema črkama brez presledkov ostane (»levo-desno«), x-1 in 2-x sta minus
    .replace(/[-−]/g, (m, i, cel) => {
      const prej = cel[i - 1] || "", potem = cel[i + 1] || "";
      return /\p{L}/u.test(prej) && /\p{L}/u.test(potem) && /\p{L}{2}/u.test(cel.slice(Math.max(0, i - 2), i)) ? m : ` ${b.minus} `;
    })
    // deljenje: / med členoma (ne v datumu 3/12, kjer sta obe števili brez presledka: tudi tam »deljeno« je pravilno branje)
    .replace(/\//g, ` ${b.deljeno} `);
  return s.replace(/\s+/g, " ").replace(/\s+([,.;:!?])/g, "$1").trim();
}

// Deli za branje: [{ vir, besedilo }] iz besedilaStrani (public/zvezek/iskanje.js), brez praznih.
export const deliZaBranje = (deli) => deli.filter((d) => String(d.besedilo ?? "").trim()).map((d) => ({ vir: d.vir, besedilo: String(d.besedilo).trim() }));

export function velikostPisave() {
  try {
    const v = Number(localStorage.getItem(KLJUC_BRALNIKA));
    if (Number.isFinite(v) && v >= PISAVA.min && v <= PISAVA.max) return v;
  } catch {}
  return PISAVA.privzeto;
}
export function shraniVelikost(v) {
  try {
    localStorage.setItem(KLJUC_BRALNIKA, String(v));
  } catch {}
}

// Glas jezika vmesnika (sl-SI …); glasovi se v Chromu naložijo z zamikom. Brez govora v brskalniku: null.
export function glasZa(jezik) {
  const ss = typeof window !== "undefined" ? window.speechSynthesis : null;
  if (!ss) return Promise.resolve(null);
  // glas jezika; prednost ima glas na napravi (deluje brez povezave in ne utihne po 15 s), nato privzeti
  const najdi = () => {
    const g = ss.getVoices().filter((v) => v.lang?.toLowerCase().replace("_", "-").split("-")[0] === jezik);
    return g.find((v) => v.localService) || g.find((v) => v.default) || g[0] || null;
  };
  if (ss.getVoices().length) return Promise.resolve(najdi());
  return new Promise((ok) => {
    let ura = 0;
    const konec = () => {
      clearTimeout(ura);
      ss.removeEventListener?.("voiceschanged", konec);
      ok(najdi());
    };
    ss.addEventListener?.("voiceschanged", konec);
    ura = setTimeout(konec, 1500);
  });
}

// Besedilo v kose po stavkih, največ `naj` znakov (glasovi s strežnika v Chromu sredi dolgega besedila utihnejo).
export function kosi(besedilo, naj = 200) {
  const s = String(besedilo ?? "").replace(/\s+/g, " ").trim();
  if (!s) return [];
  const out = [];
  let kos = "";
  // ločilo na začetku (».5 + 1«) ostane v kosu (AUDIT-440)
  for (const st of s.match(/[^.!?;]+[.!?;]*\s*|[.!?;]+\s*/g) || [s]) {
    if (kos && (kos + st).length > naj) (out.push(kos.trim()), (kos = ""));
    if (st.length <= naj) kos += st;
    else {
      // predolg stavek: po besedah
      for (const w of st.split(" ")) {
        if (kos && (kos + " " + w).length > naj) (out.push(kos.trim()), (kos = ""));
        kos += (kos ? " " : "") + w;
      }
    }
  }
  if (kos.trim()) out.push(kos.trim());
  return out;
}

// Prebere dele enega za drugim (vsak del v kosih po stavkih); obDelu(i) ob začetku vsakega (-1 na koncu ali ob
// ustavitvi). Napaka »interrupted«, »canceled« ali »not-allowed« (iOS brez dotika) ustavi branje, ne preskoči na
// naslednji del. Vrne ustavi().
export function preberi(deli, { jezik, glas = null, obDelu = () => {}, obNapaki = () => {} }) {
  const ss = window.speechSynthesis;
  let ustavljeno = false;
  let tekoci = null; // referenca na izgovor (Safari in Chrome sicer včasih izgubita onend)
  ss.cancel();
  const konec = () => {
    if (ustavljeno) return;
    ustavljeno = true;
    obDelu(-1);
  };
  const naslednji = (i, k = 0) => {
    if (ustavljeno) return;
    if (i >= deli.length) return konec();
    const kk = kosi(zaGlas(deli[i].besedilo, jezik));
    if (k >= kk.length) return naslednji(i + 1);
    const u = new SpeechSynthesisUtterance(kk[k]);
    u.lang = glas?.lang || jezik;
    if (glas) u.voice = glas;
    u.rate = 0.95;
    if (k === 0) u.onstart = () => !ustavljeno && obDelu(i);
    u.onend = () => naslednji(i, k + 1);
    u.onerror = (e) => {
      if (["interrupted", "canceled", "not-allowed"].includes(e?.error)) {
        if (e.error === "not-allowed") obNapaki(e.error);
        return konec();
      }
      naslednji(i, k + 1);
    };
    tekoci = u;
    ss.speak(u);
  };
  naslednji(0);
  return () => {
    if (ustavljeno) return;
    konec();
    tekoci = null;
    ss.cancel();
  };
}
