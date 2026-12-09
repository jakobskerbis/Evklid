import { jeFaks, jeSs } from "../stopnja.js";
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

// Učenec ima cilj (ne le sprotno učenje) ali datum: vrstica na Učni poti in značka v zgornji vrstici (public/napredek/goal.js).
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

// Začetek spomladanskega roka splošne in poklicne mature (pisni del) po okvirnem koledarju ministrstva za šolsko leto
// (gov.si, »okvirni koledar splošne in poklicne mature«; 2026/27: sobota 29. 5. 2027). Vsako leto dopiši novi datum.
export const MATURA_SPOMLADI = ["2027-05-29"];
// Prvi rok mature od danes naprej ali "" (za tisto leto datuma še ni).
export const maturaDatum = (today = null) => MATURA_SPOMLADI.find((d) => daysUntil(d, today) >= 0) || "";

// NPZ po navodilih ministrstva o šolskem koledarju (gov.si, »Navodila o šolskem koledarju 2026/27 – NPZ«): matematika
// za 6. in 9. razred, tretji predmet 9. razreda (FIZ, KEM, BIO). 2026/27: četrtek 1. 4. 2027 in sreda 24. 3. 2027.
// Vsako leto dopiši nov rok.
export const NPZ_ROKI = [{ MAT: "2027-04-01", tretji: "2027-03-24" }];
// Uradni datum izpita s strani »NPZ in matura« (od danes naprej) ali "": matura in poklicna matura = začetek
// spomladanskega roka (točen dan predmeta objavi RIC pozneje), NPZ = dan predmeta.
export function uradniDatum(exam, subject, today = null) {
  if (exam === "MATURA" || exam === "POKLICNA") return maturaDatum(today);
  const key = subject === "MAT" ? "MAT" : exam === "NPZ9" && ["FIZ", "KEM", "BIO"].includes(subject) ? "tretji" : "";
  if ((exam !== "NPZ6" && exam !== "NPZ9") || !key) return "";
  return NPZ_ROKI.map((r) => r[key]).find((d) => d && daysUntil(d, today) >= 0) || "";
}

// Maturant (j, 20. 11. 2026): 4. letnik srednje šole v Sloveniji pri matematiki ima cilj matura z datumom spomladanskega
// roka (raven ostane v curriculum_level: »4. letnik OR/VR«, »še ne vem« = »4. letnik«). Opomnika (in e-pošte
// staršu) samodejno ne vklopimo; vklopi ga učenec v Nastavitvah. Vrne popravek nastavitev ali {}.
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
  const n = daysUntil(settings.goal_date, today);
  const when = n === null ? "" : n < 0 ? ` (${fmtDateSl(settings.goal_date)}, že mimo)` : ` (${fmtDateSl(settings.goal_date)}, še ${n} dni)`;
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
