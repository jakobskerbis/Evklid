// Bralnik strani (ideja 40): besedilo strani (prepis rokopisa in Evklidovi zapisi) v veliki pisavi in branje na glas
// (govor brskalnika, brez strežnika). Matematični zapis se za glas prepiše v besede jezika vmesnika (x^2 → »x na 2«).
// Brez DOM razen govora (preizkusi v test/zvezek-bralnik.test.js).

export const KLJUC_BRALNIKA = "evklid.zvezek.bralnik"; // velikost pisave na tej napravi (ni osebni podatek)
export const PISAVA = Object.freeze({ min: 18, max: 44, korak: 4, privzeto: 26 });

// besede za matematične znake; jezik vmesnika (sl, en, de, hr, it, hu), drugače angleško
const BESEDE = {
  sl: { na: "na", kvadrat: "na kvadrat", kub: "na kub", krat: "krat", deljeno: "deljeno z", plus: "plus", minus: "minus", je: "je enako", ni: "ni enako", manj: "je manjše od", vec: "je večje od", manjEn: "je manjše ali enako", vecEn: "je večje ali enako", koren: "koren iz", pi: "pi", plusMinus: "plus minus", sledi: "sledi", ulomek: "ulomek" },
  en: { na: "to the power of", kvadrat: "squared", kub: "cubed", krat: "times", deljeno: "divided by", plus: "plus", minus: "minus", je: "equals", ni: "is not equal to", manj: "is less than", vec: "is greater than", manjEn: "is less than or equal to", vecEn: "is greater than or equal to", koren: "the square root of", pi: "pi", plusMinus: "plus or minus", sledi: "implies", ulomek: "fraction" },
  de: { na: "hoch", kvadrat: "zum Quadrat", kub: "hoch drei", krat: "mal", deljeno: "geteilt durch", plus: "plus", minus: "minus", je: "gleich", ni: "ungleich", manj: "kleiner als", vec: "größer als", manjEn: "kleiner oder gleich", vecEn: "größer oder gleich", koren: "Wurzel aus", pi: "Pi", plusMinus: "plus minus", sledi: "daraus folgt", ulomek: "Bruch" },
  hr: { na: "na", kvadrat: "na kvadrat", kub: "na kub", krat: "puta", deljeno: "podijeljeno s", plus: "plus", minus: "minus", je: "jednako je", ni: "nije jednako", manj: "manje je od", vec: "veće je od", manjEn: "manje je ili jednako", vecEn: "veće je ili jednako", koren: "korijen iz", pi: "pi", plusMinus: "plus minus", sledi: "slijedi", ulomek: "razlomak" },
  it: { na: "elevato alla", kvadrat: "al quadrato", kub: "al cubo", krat: "per", deljeno: "diviso", plus: "più", minus: "meno", je: "uguale a", ni: "diverso da", manj: "minore di", vec: "maggiore di", manjEn: "minore o uguale a", vecEn: "maggiore o uguale a", koren: "radice quadrata di", pi: "pi greco", plusMinus: "più o meno", sledi: "quindi", ulomek: "frazione" },
  hu: { na: "hatvány", kvadrat: "a négyzeten", kub: "a köbön", krat: "szorozva", deljeno: "osztva", plus: "plusz", minus: "mínusz", je: "egyenlő", ni: "nem egyenlő", manj: "kisebb, mint", vec: "nagyobb, mint", manjEn: "kisebb vagy egyenlő", vecEn: "nagyobb vagy egyenlő", koren: "négyzetgyök", pi: "pí", plusMinus: "plusz-mínusz", sledi: "következik", ulomek: "tört" },
};

// Matematični zapis v besede za govor. Besedilo brez matematike ostane (le odvečni presledki gredo).
export function zaGlas(besedilo, jezik = "sl") {
  const b = BESEDE[jezik] || BESEDE.en;
  let s = String(besedilo ?? "").replace(/\s+/g, " ").trim();
  if (!s) return "";
  s = s
    .replace(/\\(?:cdot|times)/g, "·")
    .replace(/\bsqrt\s*\(/gi, ` ${b.koren} (`)
    .replace(/√\s*/g, ` ${b.koren} `)
    .replace(/\bpi\b|π/gi, ` ${b.pi} `)
    .replace(/±/g, ` ${b.plusMinus} `)
    // potence: x^2 »na kvadrat«, x^3 »na kub«, x^n »na n«, x² …
    .replace(/\^\s*\(?\s*2\s*\)?(?![\d.,])|²/g, ` ${b.kvadrat} `)
    .replace(/\^\s*\(?\s*3\s*\)?(?![\d.,])|³/g, ` ${b.kub} `)
    .replace(/\^\s*/g, ` ${b.na} `)
    .replace(/[*·×]/g, ` ${b.krat} `)
    .replace(/[⇒→]/g, ` ${b.sledi} `)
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
  const najdi = () => ss.getVoices().find((v) => v.lang?.toLowerCase().replace("_", "-").split("-")[0] === jezik) || null;
  if (ss.getVoices().length) return Promise.resolve(najdi());
  return new Promise((ok) => {
    const konec = () => ok(najdi());
    ss.addEventListener?.("voiceschanged", konec, { once: true });
    setTimeout(konec, 1500);
  });
}

// Prebere dele enega za drugim; obDelu(i) ob začetku vsakega (-1 na koncu ali ob ustavitvi). Vrne ustavi().
export function preberi(deli, { jezik, glas = null, obDelu = () => {} }) {
  const ss = window.speechSynthesis;
  let ustavljeno = false;
  ss.cancel();
  const naslednji = (i) => {
    if (ustavljeno || i >= deli.length) return obDelu(-1);
    const u = new SpeechSynthesisUtterance(zaGlas(deli[i].besedilo, jezik));
    u.lang = glas?.lang || jezik;
    if (glas) u.voice = glas;
    u.rate = 0.95;
    u.onstart = () => obDelu(i);
    u.onend = () => naslednji(i + 1);
    u.onerror = () => naslednji(i + 1);
    ss.speak(u);
  };
  naslednji(0);
  return () => {
    ustavljeno = true;
    ss.cancel();
    obDelu(-1);
  };
}
