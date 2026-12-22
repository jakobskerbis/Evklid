// Paketi, cene in pravica do polnega dostopa.
import "../env.js";
import { BRAND, LEGACY } from "../brand.js";
import { STOPNJE, rang } from "../../public/stopnja.js";

export const TRIAL_DAYS = 7;
export const REFERRAL_DAYS = 30;
export const MAX_CHILDREN = 4;
// Ob spremembi politike (public/zasebnost.html) novo različico: obstoječi računi ob prijavi enkrat vidijo kratko obvestilo
// (publicParent.privacy_notice, public/account.js). 2026-11-06: izvoz in izbris brez ostankov (#464), naloge in merjenje v pilotu (#474).
// 2026-11-10 (potrdil j 10. 11.): #511: neujemajoče plačilo 1 leto; #477: odstavek o pilotu.
// 2026-11-11 (j 10. 11., združeno 11. 11.): eno obvestilo za Moje zapiske #563 (odstavek »Moji zapiski«: prepis rokopisa,
// fotografija se ne shrani) in ustno spraševanje #564 (stikalo starša za glas, tudi mikrofon v Inštruktorju).
// 2026-11-14 (j 14. 11., »Vse ja«): alineja »Kratka anketa po 7 dneh« (B3, #674).
// 2026-11-18 (j 17. 11.): strani usklajene s kodo (#817): fotografije 7 dni, kdo vidi podatke, šola upravljavec
// podatkov razreda, šifrirana kopija v EU (R2), študenti.
// 2026-11-21 (j 21. 11., kartica »Da, v aplikaciji«, brez e-pošte): urnik in zgoščeni IP (#908), tabela piškotkov (#916),
// ogledi pogovora v dnevniku dostopov (#924).
// 2026-11-25 (j 25. 11., obvestilo v aplikaciji kot 21. 11.): alineja »Varnost ob stiski« (e-mail skrbniku ob vsakem
// varnostnem oknu, staršu otroka pod 15 let brez nasilja in blažjega okna; IN-14).
// 2026-12-09 (j 9. 12., kartica »Da, obvestilo vsem« in »Izklop za <15, starš vklopi«): odstavek Zvezek (samodejni
// prepis strani za iskanje, pod 15 let šele po vklopu starša v zavihku Račun).
export const PRIVACY_VERSION = "2026-12-09";

// Cene v centih (z DDV). lookup_key poveže ceno v Stripu s paketom.
// Cene po stopnjah (j 2026-11-04, »Cene z najmanj 75 % dobička«, Predlog A): cena velja za profil in sledi
// stopnji profila (public/stopnja.js): OŠ 9,99 € na mesec ali 99 € na leto, SŠ 13,99 / 129 €, faks 19,99 / 199 €.
// Družina (2–4 profili OŠ ali SŠ) 18,99 / 189 €, Družina s študentom (2–4 profili, tudi faks) 27,99 / 269 €.
// Letna cena ≈ 10 mesečnih plačil (SŠ ≈ 9, glej spodaj). Pravilo j: vsak paket ima v najslabšem primeru (učenec porabi ves zajamčeni
// AI) vsaj 75 % dobička (worstProfit spodaj). Prejšnje cene (1. 11.): OŠ 9,99 / 89, SŠ 12,99 / 119, faks
// 16,99 / 149, Družina 17,99 / 159, s študentom 24,99 / 219 €.
// Letna SŠ 129 € (j 2026-11-25, kartica; prej 99 € od 2026-11-19, pred tem 139 €): ≈ 9 mesečnih plačil, dražja od
// letne OŠ (99 €), da prehod OŠ → SŠ ni brez doplačila. Prehod med paketoma z isto ceno ostaja podprt (planChangeEmail).
// Paket OŠ obdrži stari lookup_key (<slug>_1_month), da obstoječe naročnine ostanejo pri isti ceni v Stripu.
// Ob spremembi zneska Stripe sam ustvari novo ceno in staro arhivira (glej ensurePrices); obstoječe
// naročnine ostanejo pri stari ceni. Naročnina odpre svojo stopnjo in vse nižje (server/placila/pravice.js).
export const LEVEL_PRICES = {
  OS: { month: 999, year: 9900 },
  SS: { month: 1399, year: 12900 },
  FAKS: { month: 1999, year: 19900 },
};
export const FAMILY_PRICES = {
  druzina: { month: 1899, year: 18900 },
  druzina_student: { month: 2799, year: 26900 },
};

// ---------- stroški paketa in najslabši dobiček (j 2026-11-04) ----------
// Dobiček = cena − Stripe (1,5 % + 0,25 € na plačilo) − strežnik (~0,30 € na profil na mesec) − ves zajamčeni AI.
// Brez DDV (pod pragom). AI v $ se preračuna z 0,92 € za 1 $ (previdno, višje od tečaja v EVKLID_EUR_PER_USD).
// Pri letnem paketu se 0,25 € plačila razdeli na 12 mesecev (tako so izračunani deleži Predloga A).
export const COST = { stripePct: 0.015, stripeFixedEur: 0.25, serverEurPerProfile: 0.3, eurPerUsd: 0.92, minProfit: 0.75 };
const monthsOf = (interval) => (interval === "year" ? 12 : 1);
// Najslabši dobiček v deležu cene: eurMonth = cena na mesec (letna / 12), aiUsd = zajamčeni AI na mesec.
export const worstProfit = (eurMonth, aiUsd, { months = 1, profiles = 1 } = {}) =>
  (eurMonth * (1 - COST.stripePct) - COST.stripeFixedEur / months - COST.serverEurPerProfile * profiles - aiUsd * COST.eurPerUsd) / eurMonth;
// ---------- pravili marže A in B (j 2026-11-27, kartica »Pravili A in B, meje AI ostanejo«; docs/marza-in-sp.md) ----------
// worstProfit zgoraj (»75 %«) je bruto marža enote PRED nekaterimi stroški; iz njega so izračunane meje AI regijskih paketov
// in starega paketa »2 otroka« (guaranteeFromPrice spodaj); vse meje ostanejo nespremenjene. Pravilo A preverja isto najslabšo enoto z VSEMI stroški enote: Stripe 1,5 % + 0,25 € na
// plačilo (kartice EGP), pri naročninah še Stripe Billing 0,7 % (stripe.com/en-si/pricing), DDV 22 % po obrnjeni davčni
// obveznosti na AI, strežnik in Stripe Billing (storitve iz tujine; provizija za plačilo s kartico je oproščena; pod pragom
// DDV brez odbitka; ocena, potrdi računovodja). Brez DDV na prodajo (pod pragom). Prag 69,4 % (kartica j 2026-12-02).
// Pravilo B (čisti dobiček po prispevkih in dohodnini ≥ 20 % prihodkov pri ≥ 500 plačnikih) je pravilo podjetja, ne
// paketa: preverja ga finančna analiza (»Evklid – finančna vzdržnost«, claude.ai/artifact/9mS9mVSrSgBYJg2jJoAwUC), ne koda.
// Regijski paketi v tuji valuti (višja provizija kartic zunaj EGP + pretvorba valute) so znana vrzel: docs/marza-in-sp.md §0.
export const UNIT_COST = { billingPct: 0.007, reverseChargeVat: 0.22, minMargin: 0.694 };
// Najslabša bruto marža enote po pravilu A (delež cene). subscription: false za enkratna plačila (paket pred testom, darilo, dokup).
export const worstUnitMargin = (eurMonth, aiUsd, { months = 1, profiles = 1, subscription = true } = {}) => {
  const billing = subscription ? UNIT_COST.billingPct * (1 + UNIT_COST.reverseChargeVat) : 0;
  const fees = eurMonth * (COST.stripePct + billing) + COST.stripeFixedEur / months;
  const foreign = (COST.serverEurPerProfile * profiles + aiUsd * COST.eurPerUsd) * (1 + UNIT_COST.reverseChargeVat);
  return (eurMonth - fees - foreign) / eurMonth;
};
// Največji zajamčeni AI na mesec, pri katerem paket obdrži 75 %: (cena × (1 − 0,015 − 0,75) − 0,25 − 0,30) / 0,92,
// navzdol na 0,1 $, najmanj 0. Za regijske cene (spodaj) in stari paket »2 otroka«.
export const guaranteeFromPrice = (eurMonth, { months = 1, profiles = 1 } = {}) => {
  const usd = (eurMonth * (1 - COST.stripePct - COST.minProfit) - COST.stripeFixedEur / months - COST.serverEurPerProfile * profiles) / COST.eurPerUsd;
  return Math.max(0, Math.floor(usd * 10 + 1e-9) / 10);
};

// ---------- trda meja AI: največ 25 % plačila (j 2026-11-06 6:40, »marža vedno ≥ 75 %«) ----------
// Strošek AI (vhod, izhod, predpomnilnik, skener, slike, ponovni poskusi, prekinjeni odgovori) ne sme preseči
// 25 % tega, kar uporabnik plača (brez DDV), za noben paket. € v $ previdno z 0,92 € za 1 $ (višje od tečaja), navzdol na 0,001 $.
// Vsaka meja paketa spodaj (tudi nastavitve skrbnika in EVKLID_*) se z aiCapFromEur omeji navzgor; brezplačni
// paketi (brezplačni, gost, preizkus, koda, bonus) imajo nizko stalno mejo (server/poraba/meje-ai.js).
// j 2026-11-06 ~9:00: 25 % se računa od cene BREZ DDV. Cene so z DDV (22 % v Sloveniji); regijske cene in šolske
// licence štejemo enako (previdno: nižja meja). Edino mesto za stopnjo DDV (tudi server/poraba/advice.js, schools.js).
export const VAT_RATE = 0.22;
// DDV po državi kupca (j 2026-11-06 12:53; pri prodaji potrošnikom v EU velja stopnja države kupca, OSS). Splošne
// stopnje 2026 (potrdi računovodja). Zunaj EU: stopnja DDV/GST na digitalne storitve, zaokroženo navzgor (previdno),
// tudi če je Evklid tam ne obračuna. Neznana država: najvišja stopnja (VAT_MAX).
export const VAT_RATES = {
  AT: 0.2, BE: 0.21, BG: 0.2, HR: 0.25, CY: 0.19, CZ: 0.21, DK: 0.25, EE: 0.24, FI: 0.255, FR: 0.2, DE: 0.19, GR: 0.24,
  HU: 0.27, IE: 0.23, IT: 0.22, LV: 0.21, LT: 0.21, LU: 0.17, MT: 0.18, NL: 0.21, PL: 0.23, PT: 0.23, RO: 0.21, SK: 0.23,
  SI: 0.22, ES: 0.21, SE: 0.25,
  IN: 0.18, PK: 0.2, BD: 0.15, NG: 0.075, GH: 0.22, KE: 0.16, ZA: 0.15, EG: 0.14, PH: 0.12, ID: 0.12, VN: 0.1,
  SN: 0.18, CI: 0.18, ML: 0.18, BF: 0.18, NE: 0.19, BJ: 0.18, TG: 0.18, GW: 0.19,
};
export const VAT_MAX = 0.27;
export const vatRateFor = (country) => VAT_RATES[String(country || "").toUpperCase()] ?? VAT_MAX;
// Plačilo v evrih: največ od stopnje Slovenije in države kupca (pod pragom OSS prodajalec plača slovenski DDV;
// država se lahko ponaredi z VPN ali naslovom v portalu, pregled #462 B3).
export const eurVatFor = (country) => Math.max(VAT_RATE, vatRateFor(country));
export const netOfVat = (eur, vat = VAT_RATE) => (Number(eur) || 0) / (1 + vat);
export const AI_MAX_SHARE = 0.25;
// eur = plačilo z DDV; meja = 25 % plačila brez DDV (stopnja vat), v $ navzdol na 0,001 $.
export const aiCapFromEur = (eur, vat = VAT_RATE) => aiCapFromNetEur(netOfVat(eur, vat));
// Meja iz plačila brez DDV (dejansko plačilo obdobja, server/placila/placano.js).
export const aiCapFromNetEur = (netEur) => Math.max(0, Math.floor(((Number(netEur) || 0) * AI_MAX_SHARE) / COST.eurPerUsd * 1000 + 1e-9) / 1000);
const capTo = (usd, eur, vat = VAT_RATE) => Math.min(Math.max(0, Number(usd) || 0), aiCapFromEur(eur, vat));

// Kratka oznaka stopnje v nazivu paketa (Stripe, zavihek Račun).
export const LEVEL_LABEL = { OS: "OŠ", SS: "SŠ", FAKS: "Faks" };
const LEVEL_KEY = { OS: "1", SS: "ss", FAKS: "faks" };
const PERIOD = (interval, level) => (interval === "month" ? "mesečno" : level === "FAKS" ? "študijsko leto" : "šolsko leto");
export const PLANS = [
  ...STOPNJE.flatMap((level) =>
    ["month", "year"].map((interval) => ({
      key: `${BRAND.slug}_${LEVEL_KEY[level]}_${interval}`,
      seats: 1,
      interval,
      amount: LEVEL_PRICES[level][interval],
      level,
      label: `${LEVEL_LABEL[level]}, ${PERIOD(interval, level)}`,
    })),
  ),
  ...[
    ["druzina", "SS", "Družina"],
    ["druzina_student", "FAKS", "Družina s študentom"],
  ].flatMap(([id, level, name]) =>
    ["month", "year"].map((interval) => ({
      key: `${BRAND.slug}_${id}_${interval}`,
      seats: MAX_CHILDREN,
      interval,
      amount: FAMILY_PRICES[id][interval],
      level,
      family: true,
      familyId: id,
      label: `${name}, ${PERIOD(interval, "OS")}`,
    })),
  ),
];
// Stari paket »2 otroka« (do 2026-11-04): ni več v ponudbi. Obstoječe naročnine ostanejo pri svoji ceni in
// odprejo vse stopnje do naslednjega podaljšanja; nato preidejo na Družino (ali Družino s študentom, če je
// med profili študent), z e-pošto 30 dni prej (server/accounts/billing.js, levelChanges).
export const LEGACY_PLANS = [
  { key: `${BRAND.slug}_2_month`, seats: 2, interval: "month", amount: 1599, label: "2 otroka, mesečno", level: "FAKS", family: true, legacy: true },
  { key: `${BRAND.slug}_2_year`, seats: 2, interval: "year", amount: 13900, label: "2 otroka, šolsko leto", level: "FAKS", family: true, legacy: true },
];
export const levelPlanFor = (level, interval) => PLANS.find((p) => !p.family && p.level === level && p.interval === interval) || null;
export const familyPlanFor = (withStudent, interval) => PLANS.find((p) => p.family && p.level === (withStudent ? "FAKS" : "SS") && p.interval === interval) || null;
// V trgovinah z aplikacijami (App Store, Google Play) je vsak paket 2 € dražji kot na spletu (j 2026-11-01);
// splet je privzet. Ceni v trgovini se vpišeta v App Store Connect in Google Play Console (server/mobile).
export const STORE_MARKUP_CENTS = 200;
export const storeAmount = (plan) => plan.amount + STORE_MARKUP_CENTS;

// ---------- regijske cene (potrdil j, 2026-10-28) ----------
// Cene v lokalni valuti: [1 otrok mesečno, 1 otrok šolsko leto, 2 otroka mesečno,
// 2 otroka šolsko leto] v glavnih enotah valute (rupije, naire …).
// Merilo: ~4–5 € na mesec za enega otroka, da pokrijejo strošek AI na aktivnega učenca
// (1–2 €), ki s kupno močjo ne pade. Razmerja med paketi so kot pri cenah v evrih.
// Slovenija in ostale države ostanejo pri cenah v evrih zgoraj.
export const REGIONAL_DRAFT = false;
// Letni paket za 2 otroka v INR, BDT in IDR dvignjen 4. 11. 2026 (j, kartica), da ima zajamčeni AI nad 0.
export const REGIONAL_PRICES = {
  INR: { countries: ["IN"], prices: [399, 3499, 649, 5699] },
  PKR: { countries: ["PK"], prices: [1399, 11999, 2199, 18999] },
  BDT: { countries: ["BD"], prices: [549, 4799, 899, 7999] },
  NGN: { countries: ["NG"], prices: [7500, 64000, 12000, 103000] },
  GHS: { countries: ["GH"], prices: [59, 499, 95, 799] },
  KES: { countries: ["KE"], prices: [649, 5599, 1049, 8999] },
  ZAR: { countries: ["ZA"], prices: [89, 779, 149, 1249] },
  EGP: { countries: ["EG"], prices: [249, 2199, 399, 3499] },
  PHP: { countries: ["PH"], prices: [279, 2399, 449, 3899] },
  IDR: { countries: ["ID"], prices: [79000, 699000, 129000, 1149000] },
  VND: { countries: ["VN"], prices: [129000, 1099000, 199000, 1799000] },
  XOF: { countries: ["SN", "CI", "ML", "BF", "NE", "BJ", "TG", "GW"], prices: [2900, 25000, 4700, 40000] },
  // Ostale države z nižjimi dohodki v Afriki in Aziji: ena cena v dolarjih.
  USD: {
    countries: ["NP", "LK", "TZ", "UG", "RW", "ET", "ZM", "ZW", "MW", "MZ", "CM", "CD", "CG", "GA", "TD", "GN", "MG", "SL", "LR", "GM", "SD", "SS", "SO", "MM", "KH", "LA", "AF", "TJ", "KG", "UZ", "MN", "BT", "MV", "LS", "SZ", "BW", "NA", "AO"],
    prices: [4.99, 42.99, 7.99, 68.99],
  },
};
// Fiksni tečaji za izračun zajamčenega AI regijskih paketov: koliko € je ena enota valute (november 2026,
// zaokroženo navzdol, da je ocena dobička previdna). Ne vpliva na ceno, ki jo plača kupec; posodobi ob večji
// spremembi tečaja (zajamčeni AI se spremeni šele z novo vrednostjo tu).
export const EUR_PER_UNIT = {
  INR: 0.0098,
  PKR: 0.003,
  BDT: 0.007,
  NGN: 0.00055,
  GHS: 0.075,
  KES: 0.0065,
  ZAR: 0.048,
  EGP: 0.017,
  PHP: 0.0145,
  IDR: 0.00005,
  VND: 0.000032,
  XOF: 0.0015244, // vezan na evro: 1 € = 655,957 XOF
  USD: 0.85,
};
// Tečaji za mejo AI (j 2026-11-06 12:53): tedensko osveženi iz odprtega vira brez ključa (server/poraba/tecaji.js) z rezervo
// 10 %; brez svežih (datum podatkov starejši od 8 dni ali vir ne deluje) stalni EUR_PER_UNIT z rezervo 20 %. XOF je vezan na evro
// (brez rezerve). Rezerva tečaja ni namenjena DDV (ta je zgoraj, po državi).
export const FX_RESERVE = 0.1;
export const FX_FIXED_RESERVE = 0.2;
export const FX_MAX_AGE_MS = 8 * 86400000;
let fx = { rates: {}, at: 0 };
export function setFxRates(rates, at = Date.now()) {
  fx = { rates: { ...(rates || {}) }, at: Number(at) || 0 };
}
// € za eno enoto valute za izračun meje (z rezervo); 0 za neznano valuto.
export function eurPerUnitNow(cur, now = Date.now()) {
  if (cur === "EUR") return 1;
  if (cur === "XOF") return EUR_PER_UNIT.XOF;
  const live = Number(fx.rates[cur]);
  if (live > 0 && now - fx.at <= FX_MAX_AGE_MS) return live * (1 - FX_RESERVE);
  return (EUR_PER_UNIT[cur] || 0) * (1 - FX_FIXED_RESERVE);
}
// Valute brez decimalk v Stripu (znesek je v celih enotah).
const ZERO_DECIMAL = new Set(["VND", "XOF", "XAF", "UGX", "RWF", "JPY", "KRW", "GNF", "MGA"]);
const SHAPE = [
  [1, "month", "1 otrok, mesečno"],
  [1, "year", "1 otrok, šolsko leto"],
  [2, "month", "2 otroka, mesečno"],
  [2, "year", "2 otroka, šolsko leto"],
];
// Znesek v najmanjših enotah (centi, paise …), kot ga pričakuje Stripe.
export const minorUnits = (currency, major) => Math.round(major * (ZERO_DECIMAL.has(currency) ? 1 : 100));
export const currencyDecimals = (currency) => (ZERO_DECIMAL.has(currency) ? 0 : 2);

export const currencyForCountry = (country) => {
  const c = String(country || "").toUpperCase();
  return Object.entries(REGIONAL_PRICES).find(([, v]) => v.countries.includes(c))?.[0] || "EUR";
};

// Paketi v valuti: EUR = PLANS (lookup_key brez pripone), drugje lookup_key s pripono valute.
export function plansFor(currency = "EUR") {
  const r = REGIONAL_PRICES[currency];
  if (!r) return PLANS.map((p) => ({ ...p, currency: "EUR" }));
  // Regijske cene so ena cena za vse stopnje (nespremenjeno): level null = vse stopnje.
  return SHAPE.map(([seats, interval, label], i) => ({
    key: `${BRAND.slug}_${seats}_${interval}_${currency.toLowerCase()}`,
    seats,
    interval,
    amount: minorUnits(currency, r.prices[i]),
    label,
    currency,
    level: null,
  }));
}
// Zajamčeni AI regijskega paketa na mesec (v $): pravilo 75 % iz cene v evrih (EUR_PER_UNIT). Paket za 2 otroka
// ima en skupen delež (kot Družina) s strežnikom za 2 profila.
export const regionalGuaranteeUsd = (plan) => {
  const eur = planEurMonth(plan);
  if (!eur) return 0;
  return guaranteeFromPrice(eur, { months: monthsOf(plan.interval), profiles: plan.seats || 1 });
};
// Mesečna cena paketa v € (letna / 12; regijske valute po EUR_PER_UNIT), 0 za neznano valuto.
export function planEurMonth(plan) {
  if (!plan) return 0;
  const cur = plan.currency || "EUR";
  const rate = eurPerUnitNow(cur);
  if (!rate) return 0;
  const major = plan.amount / (ZERO_DECIMAL.has(cur) ? 1 : 100);
  return (major * rate) / monthsOf(plan.interval);
}
// ---------- Evklid Osebno za učence s šolsko licenco (j 2026-10-30, načrt »Šolska licenca in Osebno«) ----------
// 5,99 € na mesec ali 49 € na šolsko leto za en profil z veljavno šolsko licenco (šola že plača šolske
// predmete, Osebno doda vse ostalo). Samo v evrih. Ni v portalu za preklop paketa (glej stripe.js), da
// redne naročnine ne morejo preiti na nižjo ceno. Ob izteku licence naročnina teče naprej po tej ceni.
export const SCHOOL_PLANS = [
  { key: `${BRAND.slug}_sola_month`, seats: 1, interval: "month", amount: 599, label: "Osebno ob šolski licenci, mesečno", school: true, currency: "EUR" },
  { key: `${BRAND.slug}_sola_year`, seats: 1, interval: "year", amount: 4900, label: "Osebno ob šolski licenci, šolsko leto", school: true, currency: "EUR" },
];
export const schoolPlanFor = (interval) => SCHOOL_PLANS.find((p) => p.interval === interval) || null;

// Darilna koda: eno leto za en profil izbrane stopnje, enkratno plačilo po letni ceni stopnje
// (j 2026-11-04, SŠ 2026-11-25: 99 / 129 / 199 €; server/placila/darila.js). Zajamčeni AI kot pri letni naročnini stopnje.
export const giftFor = (level = "OS") => {
  const l = LEVEL_PRICES[level] ? level : "OS";
  return { amount: LEVEL_PRICES[l].year, days: 365, currency: "EUR", level: l, label: `Darilna koda: 1 leto ${LEVEL_LABEL[l]}` };
};
export const GIFT = giftFor("OS");
export const GIFT_PRICES = Object.fromEntries(STOPNJE.map((l) => [l, giftFor(l).amount]));

export const ALL_PLANS = [...PLANS.map((p) => ({ ...p, currency: "EUR" })), ...LEGACY_PLANS.map((p) => ({ ...p, currency: "EUR" })), ...SCHOOL_PLANS, ...Object.keys(REGIONAL_PRICES).flatMap(plansFor)];

// Cene, ustvarjene pod prejšnjim imenom aplikacije (brand.json → legacy), imajo v Stripu lookup_key »<staro>_…«.
const currentKey = (key) => LEGACY.reduce((k, l) => (k.startsWith(`${l.slug}_`) ? `${BRAND.slug}_${k.slice(l.slug.length + 1)}` : k), String(key ?? ""));
export const planByKey = (key) => ALL_PLANS.find((p) => p.key === currentKey(key)) || null;
// Paket cene v Stripu. Ob spremembi zneska (npr. SŠ letno 139 → 99 €, j 2026-11-19; 99 → 129 €, j 2026-11-25) ensurePrices prenese lookup_key na
// novo ceno in staro arhivira; obstoječe naročnine ostanejo na stari ceni brez lookup_key. Takrat paket po
// metadata.plan_key (cene od 2026-11-19) ali po nazivu (nickname = label, v drugih valutah »label (VALUTA)«),
// valuti in obdobju, ki so med paketi enolični.
export const planOfPrice = (price) => {
  if (!price) return null;
  const byKey = planByKey(price.lookup_key) || planByKey(price.metadata?.plan_key);
  if (byKey) return byKey;
  const cur = String(price.currency || "").toUpperCase();
  const interval = price.recurring?.interval;
  if (!price.nickname || !cur || !interval) return null;
  return ALL_PLANS.find((p) => p.currency === cur && p.interval === interval && (cur === "EUR" ? p.label : `${p.label} (${cur})`) === price.nickname) || null;
};
export const isSchoolPlan = (key) => !!planByKey(key)?.school;
// Paket za nakup: v evrih 1 profil po stopnji profila, 2 ali več profilov Družina (s študentom, če je stopnja
// faks); v regijskih valutah kot doslej po številu otrok (1 ali 2).
export function planFor(seats, interval, currency = "EUR", level = "OS") {
  if (!(seats >= 1)) return null; // manjkajoče ali neveljavno število profilov: 400 pri nakupu
  if (currency === "EUR" || !REGIONAL_PRICES[currency]) {
    if (currency !== "EUR") return null;
    return seats >= 2 ? familyPlanFor(level === "FAKS", interval) : levelPlanFor(STOPNJE.includes(level) ? level : "OS", interval);
  }
  return plansFor(currency).find((p) => p.seats === (seats >= 2 ? 2 : 1) && p.interval === interval) || null;
}
// Mesečni par paketa (isti paket, mesečno; ključ <slug>_<paket>_month[_valuta]).
export const monthlyOf = (plan) => (!plan ? null : plan.interval === "month" ? plan : planByKey(plan.key.replace(/_year(?=$|_)/, "_month")) || plan);
// Mesečna cena paketa za nakup.
export const monthlyAmount = (seats, currency = "EUR", level = "OS") => planFor(seats, "month", currency, level)?.amount ?? LEVEL_PRICES.OS.month;
// Najvišja stopnja, ki jo paket odpre (null pri regijskih cenah, šolski ceni in neznanem paketu = vse stopnje).
export const planLevel = (plan) => (plan && STOPNJE.includes(plan.level) && !plan.school ? plan.level : null);
// Ali paket odpre stopnjo: svojo in vse nižje (j 2026-11-01).
export const opensLevel = (open, level) => !open || rang(level) <= rang(open);

export const freeDailyQuestions = () => {
  const v = Number(process.env.EVKLID_FREE_DAILY_QUESTIONS);
  return Number.isFinite(v) && process.env.EVKLID_FREE_DAILY_QUESTIONS ? v : 10;
};

// Brezplačni paket ne sme stati več, kot določi skrbnik (v dolarjih, kot zaračunava Claude API; 0 = brez omejitve).
// Skupaj za vse brezplačne učence na mesec (10 $ ≈ 8,7 €) in na enega brezplačnega učenca na mesec.
// 10 vprašanj na dan s Haikujem je največ ~0,14 $ na mesec, zato meja na učenca ujame le izjeme (veliko fotografij).
const envUsd = (k, d) => {
  const v = Number(process.env[k]);
  return process.env[k] !== undefined && process.env[k] !== "" && Number.isFinite(v) ? v : d;
};
export const freeMonthlyPoolUsd = () => envUsd("EVKLID_FREE_POOL_USD", 10);
export const freeStudentMonthlyUsd = () => envUsd("EVKLID_FREE_STUDENT_USD", 0.2);
// Vsi nepotrjeni računi in gostje skupaj na dan (#747 pregled 2), znotraj skupne meje brezplačnih: 0,2 $ ≈ 400 vprašanj
// s Haikujem (≈ 40 novincev po 10 vprašanj), da množica izmišljenih naslovov ne porabi mesečnega bazena v enem dnevu.
export const unverifiedDayUsd = () => envUsd("EVKLID_UNVERIFIED_DAY_USD", 0.2);

// ---------- paketi pred testom (enkratno plačilo, j 2026-10-30, cene j 2026-11-04) ----------
// Poln dostop za en profil za 7 ali 14 dni, brez naročnine. aiUsd = največja poraba AI v času paketa; ko je
// porabljena, profil do konca paketa dela kot v brezplačnem paketu. Vsak paket ima vsaj 75 % (worstProfit).
// 30-dnevnega paketa ni več (j 2026-11-04, brez mikrotransakcij); že kupljeni 30-dnevni paketi v bazi (passes.days = 30)
// veljajo do konca, stare neplačane povezave zanj pa ne veljajo več (billing.js linkView).
// Zaenkrat samo v evrih.
export const PASSES = [
  { days: 7, amount: 549, aiUsd: 0.8, label: "Kratka priprava" },
  { days: 14, amount: 849, aiUsd: 1.5, label: "Temeljita priprava" },
].map((p) => ({ ...p, key: `${BRAND.slug}_pass_${p.days}`, currency: "EUR" }));
// Paketi pred testom za faks: 6,99 / 11,49 € z mejo AI 1,1 / 2,3 $.
export const FAKS_PASSES = [
  { days: 7, amount: 699, aiUsd: 1.1 },
  { days: 14, amount: 1149, aiUsd: 2.3 },
].map((p) => ({ ...PASSES.find((x) => x.days === p.days), ...p, key: `${BRAND.slug}_pass_faks_${p.days}`, level: "FAKS" }));
// Paketi za stopnjo profila: faks svoje, OŠ in SŠ kot doslej.
export const passesFor = (level) => (level === "FAKS" ? FAKS_PASSES : PASSES);
export const passByDays = (days, level = "OS") => passesFor(level).find((p) => p.days === Number(days)) || null;
export const passByKey = (key) => [...PASSES, ...FAKS_PASSES].find((p) => p.key === key) || null;
// Stopnja, ki jo paket pred testom odpre: faks vse, paket OŠ/SŠ (ista cena) OŠ in SŠ. Paketi, kupljeni pred
// cenami po stopnjah (level prazen), odprejo vse stopnje kot ob nakupu (null), da študent ne izgubi dostopa.
export const passLevel = (pass) => (pass?.level === "FAKS" ? "FAKS" : pass?.level ? "SS" : null);
// Najmanjši paket, ki pokrije čas do dneva po testu (test čez daysLeft dni; 0 = danes); null, ko je test dlje,
// kot ga pokrije najdaljši paket (14 dni): takrat se paket še ne ponudi.
export const passForDaysLeft = (daysLeft, level = "OS") => passesFor(level).find((p) => p.days >= daysLeft + 1) || null;

// ---------- poraba AI v naročnini (j 2026-11-01, deleži j 2026-11-04 »Predlog A«) ----------
// Zajamčeno na profil na mesec (v $, kot zaračunava Claude API): mesečna naročnina OŠ 1,9 $, SŠ 2,9 $, faks 4,5 $;
// letna OŠ 1,7 $, SŠ 2,3 $ (letna cena 129 € od 2026-11-25, guaranteeFromPrice; pri 99 € 1,7 $, pri 139 € 2,6 $), faks 3,8 $. Družina ima en skupen delež za ves račun (vsi profili skupaj): Družina 3,2 $
// (letno 2,6 $), Družina s študentom 5,5 $ (letno 4,3 $); obvestila 80 % / 100 % in »še N razlag« veljajo za skupni
// delež. Osebno ob šolski licenci 0,9 $ (letno 0,6 $). Regijski paketi po pravilu 75 % (regionalGuaranteeUsd).
// Deleži naročnikov imajo prednost pred brezplačnimi v skupnem mesečnem proračunu (server/poraba/usage.js).
//
// Trda mesečna meja (j 2026-11-04: paket ne sme preseči svojega stroška): vrednosti zgoraj so ves mesečni strošek AI
// paketa (najslabši primer, worstProfit), skupaj z brezplačnim repom 0,2 $ na profil nad mejo (subscriptionCeiling
// spodaj; meja paketa = vrednost − rep). Hitri način je vštet v mejo: podrobne razlage do meje / 1,15
// (to se pokaže učencu kot »še N razlag«), nato hitri model (Haiku) še FAST_TAIL (15 % podrobnega dela) do meje. Nad
// mejo profil vsak dan do konca obdobja paketa (ali do dokupa) dela kot brezplačni paket: dnevna meja vprašanj
// (freeDailyQuestions, 10 na dan, hitri model) in brezplačni rep, razporejen po dnevih (j 2026-11-17; server/poraba/usage.js
// overCeiling/tailToday, server/accounts/meje-racuna.js dailyLimitFor).
export const AI_GUARANTEE_USD = { OS: 1.9, SS: 2.9, FAKS: 4.5 };
export const AI_GUARANTEE_YEAR_USD = { OS: 1.7, SS: 2.3, FAKS: 3.8 };
export const FAMILY_POOL_USD = { druzina: { month: 3.2, year: 2.6 }, druzina_student: { month: 5.5, year: 4.3 } };
export const SCHOOL_PLAN_AI_USD = { month: 0.9, year: 0.6 };
export const FAST_TAIL = 0.15;
// Del meje za podrobne razlage (zmogljivejši model); ostanek do meje je hitri način.
export const detailedShare = (ceilingUsd) => (ceilingUsd || 0) / (1 + FAST_TAIL);
// Zajamčeno za stopnjo; EVKLID_AI_GUARANTEE_<OS|SS|FAKS>_USD (za teste in skrbnika) velja za mesečno in letno.
// Nastavitev skrbnika ne more preseči 25 % cene stopnje (aiCapFromEur).
export const guaranteeUsd = (level, interval = "month") => {
  const prices = LEVEL_PRICES[level] || LEVEL_PRICES.OS;
  const eurMonth = interval === "year" ? prices.year / 100 / 12 : prices.month / 100;
  const v = Number(process.env[`EVKLID_AI_GUARANTEE_${level}_USD`]);
  if (process.env[`EVKLID_AI_GUARANTEE_${level}_USD`] && Number.isFinite(v) && v >= 0) return capTo(v, eurMonth);
  const table = interval === "year" ? AI_GUARANTEE_YEAR_USD : AI_GUARANTEE_USD;
  return capTo(table[level] ?? table.OS, eurMonth);
};
// Brezplačni rep (j 2026-11-04): nad mejo paketa naročnik dela kot brezplačni profil, z enako mesečno mejo
// (freeStudentMonthlyUsd, 0,2 $ na profil; po dnevih server/poraba/usage.js tailToday, ves rep overFreeTail). Ta rep je vštet v vrednosti iz tabele:
// meja paketa = vrednost − 0,2 $ × profili paketa (Družina 4), nikoli pod 0. Najslabši primer je tako
// meja + rep = vrednost iz tabele (ali manj).
export const subscriptionCeiling = (totalUsd, profiles = 1) => Math.max(0, Math.round(((totalUsd || 0) - freeStudentMonthlyUsd() * profiles) * 1000) / 1000);
const withTail = (total, profiles, pool) => ({ usd: subscriptionCeiling(total, profiles), total, profiles, pool });
// Zajamčeni AI paketa: { usd, total, profiles, pool } ali null (neznan paket). usd = meja paketa (podrobni del in
// hitri način, server/poraba/usage.js), total = vrednost iz tabele (meja + brezplačni rep), pool = en skupen delež za vse
// profile paketa.
// Stopnja DDV za paket brez znane države kupca: najvišja na trgu paketa (evri: vsa EU, VAT_MAX; regijska valuta:
// najvišja med državami te valute).
export const marketVat = (plan) => {
  const r = plan?.currency && plan.currency !== "EUR" ? REGIONAL_PRICES[plan.currency] : null;
  return r ? Math.max(...r.countries.map(vatRateFor)) : VAT_MAX;
};
// vat: stopnja DDV države kupca (server/accounts/meje-racuna.js subGuarantee), sicer najvišja na trgu paketa.
export function planGuarantee(plan, vat = marketVat(plan)) {
  if (!plan) return null;
  const g = planGuaranteeRaw(plan);
  // Trda meja 25 %: vrednost iz tabele (meja + rep) nikoli nad 25 % cene paketa na mesec brez DDV.
  const max = aiCapFromEur(planEurMonth(plan), vat);
  return g.total > max ? withTail(max, g.profiles, g.pool) : g;
}
function planGuaranteeRaw(plan) {
  const seats = plan.seats || 1;
  if (plan.school) return withTail(SCHOOL_PLAN_AI_USD[plan.interval] ?? SCHOOL_PLAN_AI_USD.year, 1, false);
  if (plan.currency && plan.currency !== "EUR") return withTail(regionalGuaranteeUsd(plan), seats, seats > 1);
  if (plan.family && plan.legacy) {
    return withTail(guaranteeFromPrice(plan.amount / 100 / monthsOf(plan.interval), { months: monthsOf(plan.interval), profiles: seats }), seats, true);
  }
  if (plan.family) return withTail(FAMILY_POOL_USD[plan.familyId]?.[plan.interval] ?? 0, seats, true);
  return withTail(guaranteeUsd(plan.level || "OS", plan.interval), 1, false);
}
// Darilna koda: zajamčeni AI kot letna naročnina stopnje (useLevel = stopnja profila, največ stopnja darila).
// Stara darila brez stopnje (49 €, pred 2026-11-04) po pravilu 75 % iz cene 49 € na leto (≈ 0,6 $).
export const LEGACY_GIFT_CENTS = 4900;
// Trda meja 25 %: največ 25 % cene darila na mesec (letna cena stopnje darila / 12) brez DDV; kupec darila ni
// znan, zato najvišja stopnja (VAT_MAX).
export const giftGuarantee = (giftLevel, useLevel) =>
  STOPNJE.includes(giftLevel)
    ? withTail(capTo(guaranteeUsd(useLevel, "year"), giftFor(giftLevel).amount / 100 / 12, VAT_MAX), 1, false)
    : withTail(capTo(guaranteeFromPrice(LEGACY_GIFT_CENTS / 100 / 12, { months: 12 }), LEGACY_GIFT_CENTS / 100 / 12, VAT_MAX), 1, false);
// Meja AI paketa pred testom (ves čas paketa): shranjena ob nakupu (passes.ai_usd), največ 25 % plačila.
// Kupec iz katere koli države EU: najvišja stopnja DDV (VAT_MAX).
export const passCapUsd = (pass) => capTo(pass?.ai_usd, (Number(pass?.amount) || 0) / 100, VAT_MAX);
// Najmanjša meja naročnika: tudi paket z mejo 0 (majhna regijska cena) ostane »zajamčen« (hitri način, nato
// brezplačni rep), ne pa brez meje po utežeh skupnega proračuna.
export const MIN_CEILING_USD = 0.001;
// Nadgradnja med mesecem: ta mesec zajamčeni AI starega paketa za pretekle dni in novega za preostale (dan
// nadgradnje šteje k novemu); od naslednjega meseca novi v celoti. Mesec AI je koledarski mesec v UTC (enako
// kot server/poraba/proracun.js periodOf). Nižji paket (ali nadgradnja v prejšnjem mesecu) velja takoj v celoti.
// win = { start, end } (ms): okno meje AI naročnine (pregled #462 L1: obdobje naročnine, ne koledarski mesec);
// brez win koledarski mesec (stari zapisi, testi).
const monthOf = (now) => {
  const d = new Date(now);
  return { start: Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), 1), end: Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 1) };
};
export function upgradeMonthUsd(oldUsd, newUsd, upgradedAt, now = Date.now(), win = null) {
  const { start, end } = win || monthOf(now);
  if (!(upgradedAt >= start && upgradedAt < end) || !(newUsd > oldUsd)) return newUsd;
  const days = Math.round((end - start) / 86400000);
  const left = days - Math.floor((upgradedAt - start) / 86400000);
  return Math.round((oldUsd * (days - left) + newUsd * left) / days * 1000) / 1000;
}
// Druga zamenjava paketa v istem mesecu: »stari« delež za dneve do nje je povprečje po dnevih prejšnje
// zamenjave (prev = { usd, at }: stari delež, če je bila nadgradnja, sicer takoj sedanji) in sedanjega paketa
// (curUsd), da dnevi pred prvo nadgradnjo ne dobijo vmesnega paketa. Brez prev ali iz prejšnjega meseca: curUsd.
export function upgradeFromUsd(prev, curUsd, now = Date.now(), win = null) {
  const { start, end } = win || monthOf(now);
  if (!prev || !(prev.at >= start && prev.at < end) || !(prev.usd >= 0)) return curUsd;
  const d1 = Math.floor((prev.at - start) / 86400000);
  const d2 = Math.floor((now - start) / 86400000);
  if (!(d2 > 0)) return curUsd;
  return Math.round((Math.min(prev.usd, curUsd) * d1 + curUsd * (d2 - d1)) / d2 * 1000) / 1000;
}
// Učencu in staršu pokažemo porabo kot število preostalih podrobnih razlag (nikoli € ali $).
// Ocena za eno podrobno razlago (zmogljivejši model, kratka zgodovina); zaokroženo navzdol.
export const usdPerExplanation = () => {
  const v = Number(process.env.EVKLID_USD_PER_EXPLANATION);
  return process.env.EVKLID_USD_PER_EXPLANATION && Number.isFinite(v) && v > 0 ? v : 0.04;
};
export const explanationsFor = (usd) => Math.max(0, Math.floor((usd || 0) / usdPerExplanation() + 1e-9));
// Obvestilo pri 80 %, opomba pri 100 % (inštruktor nadaljuje v hitrem načinu).
export const ALLOWANCE_NOTICE = 0.8;
// Razmerje z majhno toleranco: 0,04 / 0,05 je v plavajoči vejici malo pod 0,8, prikazano pa je »80 %«.
export const allowanceStage = (spent, allowance) => {
  if (!(allowance > 0)) return null;
  const r = spent / allowance + 1e-9;
  return r >= 1 ? "out" : r >= ALLOWANCE_NOTICE ? "low" : "ok";
};

// Neuspelo plačilo: poln dostop ostane še GRACE_DAYS dni, nato velja brezplačni paket.
export const GRACE_DAYS = 7;

const PAID = new Set(["active", "trialing", "past_due"]);
const later = (iso, now) => iso && Date.parse(iso.replace(" ", "T") + (iso.includes("Z") ? "" : "Z")) > now;

// Naročnina daje poln dostop (status past_due samo GRACE_DAYS dni od prvega neuspelega plačila).
export function paidActive(parent, now = Date.now()) {
  if (!parent?.sub_status || !PAID.has(parent.sub_status)) return false;
  if (parent.sub_status !== "past_due" || !parent.past_due_since) return true;
  return later(new Date(Date.parse(parent.past_due_since) + GRACE_DAYS * 86400000).toISOString(), now);
}

// Kaj starš trenutno ima: paid (naročnina), promo (koda), trial (preizkus), gift (darilna koda),
// bonus (mesec iz priporočila) ali free.
export function accessFor(parent, now = Date.now(), promoSeats = 1) {
  if (paidActive(parent, now)) {
    // level: najvišja stopnja, ki jo naročnina odpre (null = vse stopnje: regijske cene, šolska cena, neznan paket).
    return { tier: "paid", seats: parent.sub_seats || 1, until: parent.sub_period_end, level: planLevel(planByKey(parent.sub_plan)) };
  }
  // Aktivacijska koda; med 7-dnevnim preizkusom ostaneta 2 profila.
  if (later(parent.promo_until, now)) {
    const seats = later(parent.trial_ends_at, now) ? Math.max(2, promoSeats) : promoSeats;
    return { tier: "promo", seats, until: parent.promo_until };
  }
  if (later(parent.trial_ends_at, now)) return { tier: "trial", seats: 2, until: parent.trial_ends_at };
  // Darilna koda (server/placila/darila.js): eno leto za en profil.
  // Stopnja darila (gift_level); stara darila (49 €, pred 2026-11-04) odprejo vse stopnje.
  if (later(parent.gift_until, now)) return { tier: "gift", seats: 1, until: parent.gift_until, level: STOPNJE.includes(parent.gift_level) ? parent.gift_level : null };
  if (later(parent.bonus_until, now)) return { tier: "bonus", seats: 1, until: parent.bonus_until };
  return { tier: "free", seats: 0, until: null };
}

// Otrok ima poln dostop, če je med prvimi »seats« otroki starša.
export function isPremiumChild(access, childIds, studentId) {
  if (!access.seats) return false;
  return [...childIds].sort((a, b) => a - b).slice(0, access.seats).includes(studentId);
}

// Preostanek preizkusa, kode ali darila se ob nakupu prenese v Stripe (trial_end) le, če je do konca še več kot 49 ur
// (Stripe zahteva vsaj 48). AUDIT-202: isti pogoj odloča o besedilu v Računu, zato obljuba o kasnejšem prvem plačilu
// velja samo, ko jo blagajna res izpolni.
export const CARRY_MIN_MS = 49 * 3600000;
export const carriesToStripe = (endMs, now = Date.now()) => endMs - now > CARRY_MIN_MS;
// Za Račun med preizkusom: true = prenese se, false = prvo plačilo takoj, null = odvisno od paketa (darilo stopnje).
export function trialKept(parent, now = Date.now()) {
  if (carriesToStripe(Date.parse(parent?.trial_ends_at || 0) || 0, now)) return true;
  return later(parent?.gift_until, now) ? null : false;
}

export const isoIn = (days, from = Date.now()) => new Date(from + days * 86400000).toISOString();
