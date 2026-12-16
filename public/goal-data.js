import { jeFaks, jeSs, jeOs } from "./stopnja.js";
// Cilj učenca (NPZ, matura, tekmovanje, izpit …) in neobvezni datum. Vpraša se enkrat ob novem profilu,
// spremeni ali izbriše se v Nastavitvah. Brez DOM: uporabljata ga strežnik (prompt, opomnik) in odjemalec.

// Ura dnevnega opomnika cilja (Ljubljana): e-pošta, potisno obvestilo in kartica na Učni poti (j, 21. 11. 2026: 16.00,
// ko je maturant že iz šole). Ena konstanta za vse tri; besedila jo dobijo kot {h}.
export const OPOMNIK_URA = 16;

export const GOALS = ["sprotno", "test", "npz", "matura", "tekmovanje", "izpit"];
export const DEFAULT_GOAL = "sprotno";

// Cilji, ki imajo smisel za izbrano šolo: OŠ ima NPZ, SŠ maturo, fakulteta izpit; regijski sistemi svoje izpite.
export function goalsFor(settings = {}) {
  if (jeFaks(settings)) return ["sprotno", "izpit"];
  if (settings.school_system && settings.school_system !== "SI") return ["sprotno", "test", "izpit"];
  if (jeSs(settings)) return ["sprotno", "test", "matura", "tekmovanje"];
  return ["sprotno", "test", "npz", "tekmovanje"];
}

// Učenec ima cilj (ne le sprotno učenje) ali datum: vrstica na Učni poti in značka v zgornji vrstici (public/goal.js).
export const hasGoal = (s = {}) => (s.goal && s.goal !== DEFAULT_GOAL) || validDate(s.goal_date);

export const validDate = (s) => typeof s === "string" && /^\d{4}-\d{2}-\d{2}$/.test(s) && !Number.isNaN(Date.parse(`${s}T00:00:00Z`));

// Dni do datuma (v lokalnem času naprave ali podanem »today« kot YYYY-MM-DD). null = ni datuma.
export function daysUntil(date, today = null) {
  if (!validDate(date)) return null;
  const t0 = today && validDate(today) ? Date.parse(`${today}T00:00:00Z`) : (() => {
    const d = new Date();
    return Date.UTC(d.getFullYear(), d.getMonth(), d.getDate());
  })();
  return Math.round((Date.parse(`${date}T00:00:00Z`) - t0) / 86400000);
}

// Uradni datumi pisnih izpitov spomladanskega roka po koledarjih RIC (ric.si, »Koledar splošne mature« in »Koledar
// poklicne mature«; AUDIT-194): po vrsti mature in predmetu, le predmeti z izpiti v aplikaciji (server/izpiti/exam-data-si.js).
// 2026/27: splošna matura MAT 5. 6., BIO 14. 6., FIZ 16. 6., KEM 18. 6. 2027 (29. 5. je angleščina), poklicna MAT 5. 6. 2027.
// Vsako šolsko leto dopiši novo vrstico; predmeta brez objavljenega datuma ne dopisuj (brez datuma kartica vpraša za svojega).
export const MATURA_ROKI = [{ leto: "2026/27", MATURA: { MAT: "2027-06-05", BIO: "2027-06-14", FIZ: "2027-06-16", KEM: "2027-06-18" }, POKLICNA: { MAT: "2027-06-05" } }];
// Pisna matematika splošne mature od danes naprej ali "" (za tisto leto datuma še ni): privzeti cilj maturanta (privzetiCilj).
export const maturaDatum = (today = null) => uradniDatum("MATURA", "MAT", today);
// Prejšnji samodejni datum mature (začetek roka, do AUDIT-194). Shranjena vrednost se nikoli ne prepiše.
const STARI_PRIVZETI = "2027-05-29";
// Datum cilja »matura«, ki ga je vpisala aplikacija (privzetiCilj), pomeni izpit sam, ne lastnega roka priprave: kartica
// Pripravljenost, »Danes« in inštruktor tedaj pokažejo uradni dan izpita (efektivniDatum). Tak je datum, enak uradnemu
// dnevu pisne matematike; tudi ročno izbran 5. 6. 2027 šteje sem (je dan izpita), zato pri BIO/FIZ/KEM kartica pokaže
// njihov uradni dan, shranjeni datum pa ostane. Star samodejni 29. 5. 2027 šteje le z izklopljenim opomnikom (tako ga je
// shranil privzetiCilj); z vklopljenim opomnikom ali drug datum je učenčev lasten.
export const samodejniDatum = (s = {}) =>
  s.goal === "matura" &&
  validDate(s.goal_date) &&
  (MATURA_ROKI.some((r) => r.MATURA?.MAT === s.goal_date || r.POKLICNA?.MAT === s.goal_date) || (s.goal_date === STARI_PRIVZETI && s.goal_reminder === false));

// NPZ po koledarju RIC (ric.si, »Koledar NPZ«): matematika za 6. in 9. razred, tretji predmet 9. razreda. Tretji predmet
// minister vsako šolsko leto določi vsaki šoli posebej (AUDIT-200; 2026/27: sklep na gov.si 1. 9. 2026 – DKE, fizika,
// glasbena umetnost, tuji jezik, drugi jezik na NMO). tretjiPredmeti = predmeti NPZ9 v aplikaciji s tega seznama: le zanje
// velja datum tretjega predmeta, in to pogojno (kartica: »če je ta predmet tretji predmet na tvoji šoli« s povezavo
// na seznam); drugi (2026/27 KEM, BIO) nimajo uradnega datuma, vadba in stare pole ostanejo. Vsako leto dopiši nov rok.
export const NPZ_ROKI = [
  {
    leto: "2026/27",
    MAT: "2027-04-01",
    tretji: "2027-03-24",
    tretjiPredmeti: ["FIZ"],
    seznam: "https://www.gov.si/novice/2026-09-01-nacionalno-preverjanje-znanja-v-solskem-letu-20262027/",
  },
];
// Rok NPZ od danes naprej: [datum, povezava na seznam šol, če velja le pri dodeljenem tretjem predmetu] ali null.
function npzRok(exam, subject, today) {
  if (exam !== "NPZ6" && exam !== "NPZ9") return null;
  for (const r of NPZ_ROKI) {
    const tretji = exam === "NPZ9" && r.tretjiPredmeti.includes(subject);
    const d = subject === "MAT" ? r.MAT : tretji ? r.tretji : "";
    if (d && daysUntil(d, today) >= 0) return [d, tretji ? r.seznam : ""];
  }
  return null;
}
// Uradni datum izpita s strani »NPZ in matura« (od danes naprej) ali "": matura in poklicna matura = dan pisnega izpita
// predmeta, NPZ = dan predmeta (tretji predmet le, če je na seznamu za šolsko leto).
export function uradniDatum(exam, subject, today = null) {
  if (exam === "MATURA" || exam === "POKLICNA") return MATURA_ROKI.map((r) => r[exam]?.[subject]).find((d) => d && daysUntil(d, today) >= 0) || "";
  return npzRok(exam, subject, today)?.[0] || "";
}
// Datum tretjega predmeta NPZ velja le na šolah, ki jim ga je minister dodelil: povezava na seznam šol ali "".
export const tretjiSeznam = (exam, subject, today = null) => npzRok(exam, subject, today)?.[1] || "";
// Datum izpita za odštevanje, skupen kartici Pripravljenost, »Danes« in inštruktorju: učenčev lasten datum cilja šole (NPZ
// v OŠ, matura v SŠ) ali, brez njega oziroma pri samodejnem cilju, uradni dan izpita predmeta. { datum, uraden } (datum "" = ni).
export function efektivniDatum(s = {}, exam, subject, today = null) {
  if (s.goal === (jeOs(s) ? "npz" : "matura") && validDate(s.goal_date) && !samodejniDatum(s)) return { datum: s.goal_date, uraden: false };
  return { datum: uradniDatum(exam, subject, today), uraden: true };
}
// Uradni dan pisne matematike za šolsko leto samodejnega cilja, tudi po izpitu (star 29. 5. 2027 = vrstica 2026/27).
function samodejniRok(s) {
  const r = MATURA_ROKI.find((r) => r.MATURA?.MAT === s.goal_date || r.POKLICNA?.MAT === s.goal_date) || (s.goal_date === STARI_PRIVZETI ? MATURA_ROKI.find((r) => r.leto === "2026/27") : null);
  return r?.MATURA?.MAT || r?.POKLICNA?.MAT || s.goal_date;
}
// Datum cilja izven strani izpita (»Danes«, gumb in vrstica cilja, obrazec cilja, inštruktor, tedensko poročilo): shranjeni
// datum, pri samodejnem cilju maturanta pa uradni dan pisne matematike (efektivniDatum), po izpitu ta dan (»5. 6. 2027, že mimo«).
export const datumCilja = (s = {}, today = null) =>
  samodejniDatum(s) ? efektivniDatum(s, "MATURA", "MAT", today).datum || samodejniRok(s) : validDate(s.goal_date) ? s.goal_date : "";

// Maturant (j, 20. 11. 2026): 4. letnik srednje šole v Sloveniji pri matematiki ima cilj matura z datumom pisne
// matematike (AUDIT-194: uradni dan izpita, prej začetek roka 29. 5.; raven ostane v curriculum_level: »4. letnik OR/VR«,
// »še ne vem« = »4. letnik«). Opomnika (in e-pošte staršu) samodejno ne vklopimo; vklopi ga učenec v Nastavitvah.
// Vrne popravek nastavitev ali {}.
export function privzetiCilj(settings = {}, today = null) {
  const s = settings || {};
  if ((s.school_system || "SI") !== "SI" || !jeSs(s) || (s.subject || "MAT") !== "MAT" || !/^4\. letnik\b/.test(String(s.curriculum_level || ""))) return {};
  return { goal: "matura", goal_date: maturaDatum(today), goal_reminder: false };
}
// Obrazec ob prvem zagonu, ko se je učenec dotaknil cilja: datum mature, ki ga je vpisal obrazec sam (privzetiCilj),
// tudi tedaj ne vklopi opomnika in e-pošte staršu (enako kot nedotaknjen obrazec); vklopi ga v Nastavitvah.
export function ciljObrazca(polja, where, today = null) {
  const p = privzetiCilj(where, today);
  return p.goal && polja.goal === p.goal && polja.goal_date === p.goal_date ? { ...polja, goal_reminder: false } : polja;
}
// Star profil maturanta s privzetim ciljem (sprotno, brez datuma), ki ponudbe še ni sprejel ali zavrnil: kartica na Učni poti.
export const ponudiMaturo = (settings = {}) =>
  !!privzetiCilj(settings).goal && (settings.goal || DEFAULT_GOAL) === DEFAULT_GOAL && !validDate(settings.goal_date) && !settings.matura_offer;

// Slovenski zapis datuma: 1. 6. 2027
export const fmtDateSl = (s) => (validDate(s) ? s.split("-").map(Number).reverse().join(". ") : "");

const NAMES_SL = { sprotno: "sprotno učenje", test: "test v šoli", npz: "NPZ", matura: "matura", tekmovanje: "tekmovanje", izpit: "izpit" };

// Za sistemski prompt inštruktorja (slovensko, kot ostali prompt).
export function goalPrompt(settings = {}, today = null) {
  const g = GOALS.includes(settings.goal) ? settings.goal : DEFAULT_GOAL;
  if (g === DEFAULT_GOAL && !validDate(settings.goal_date)) return "";
  const date = datumCilja(settings, today);
  const n = daysUntil(date, today);
  const when = n === null ? "" : n < 0 ? ` (${fmtDateSl(date)}, že mimo)` : ` (${fmtDateSl(date)}, še ${n} dni)`;
  return `; cilj učenca: ${NAMES_SL[g]}${when}`;
}

// Domači zaslon po cilju (j, 1. 11.): ena aplikacija, isti videz; cilj določi le dve bližnjici na Učni poti
// in ali sta nad načini učenja (first) ali pod njimi. Nič se ne skrije, vse ostane tudi v meniju.
// Bližnjice: scan, games, chat, textbook, exams (NPZ in matura), izpiti (regijski izpiti), tek (tekmovalni trening), contest.
export function goalShortcuts(settings = {}) {
  const g = GOALS.includes(settings.goal) ? settings.goal : DEFAULT_GOAL;
  if (jeFaks(settings)) return { first: g === "izpit", items: ["textbook", "chat"] };
  if (settings.school_system && settings.school_system !== "SI")
    return g === "izpit" ? { first: true, items: ["izpiti", "scan"] } : { first: false, items: ["scan", "chat"] };
  if (g === "npz" || g === "matura") return { first: true, items: ["exams", "scan"] };
  if (g === "tekmovanje") return { first: true, items: ["tek", "contest"] };
  if (g === "test") return { first: false, items: ["scan", "chat"] };
  return { first: false, items: ["scan", "games"] };
}

// Telefon: četrti zavihek spodnje vrstice po cilju (exams ali competition, fakulteta: nič); kar ni tam, je pod »Jaz«.
// Laboratorij je od 4. 11. zavihek v »Uči se«, zato ga tu ni (prej privzeti četrti zavihek, j, 1. 11.).
export function goalTabbarView(settings = {}, { siExams = false } = {}) {
  if (jeFaks(settings)) return null;
  if (siExams && (settings.goal === "npz" || settings.goal === "matura")) return "exams";
  return "competition";
}
