// Tedensko poročilo: kaj se je učenec ta teden učil, kaj mu gre, kje se zatika in kaj naj naredi naslednji teden.
// Staršem (ali učencu samemu, če je profil »Zame«). Brez dejavnosti dva tedna zapored se ne pošlje (gl. isQuiet).
import { getTopic, localTopic, pathKeyFor } from "../vsebina/curriculum.js";
import { weakTopicsFor } from "../napredek/weaknesses.js";
import { Progress } from "../napredek/progress.js";
import { SUBJECT_NAMES } from "../vsebina/subjects.js";
import { GOALS, daysUntil, fmtDateSl, validDate, datumCilja } from "../../public/goal-data.js";
import { BRAND } from "../brand.js";
import { esc, layout, button } from "./email.js";

const BLUE = "#4f6bed";
const MUTED = "#5f6779"; // AA (≥ 4,5 : 1) tudi na sivi podlagi ploščic
const DAYS_SL = ["ne", "po", "to", "sr", "če", "pe", "so"];
const GOAL_NAMES = { test: "Test v šoli", npz: "NPZ", matura: "Matura", tekmovanje: "Tekmovanje", izpit: "Izpit" };

// Slovenske dvojinske in množinske oblike: plural(3, ["naloga", "nalogi", "naloge", "nalog"]) → "3 naloge".
export function plural(n, [one, two, few, many]) {
  const m = Math.abs(n) % 100;
  return `${n} ${m === 1 ? one : m === 2 ? two : m === 3 || m === 4 ? few : many}`;
}
const NALOG = ["naloga", "nalogi", "naloge", "nalog"];
const RESENA = ["rešena", "rešeni", "rešene", "rešenih"];
const DNI = ["dan", "dneva", "dnevi", "dni"];

const topicName = (id) => {
  const t = getTopic(id);
  return (t && localTopic(t, "sl").name) || String(id).split("/").pop();
};
const subjectName = (code) => SUBJECT_NAMES[code] || code || "Drugo";
// Kje so bile napake (viri šibkih točk, server/napredek/weaknesses.js), od največ napak.
const SOURCE_SL = { chat: "v klepetu", practice: "pri vajah", game: "v igrah", lesson: "pri vprašanjih v učbeniku", paper: "na vadbenih polah", cards: "pri karticah", kviz: "v kvizu v razredu", scan: "pri skeniranih nalogah", lab: "v laboratoriju", atlas: "v kvizu 3D atlasa", ustno: "pri ustnem spraševanju" };
export const sourceWords = (sources = {}) =>
  Object.entries(sources)
    .filter(([k, v]) => SOURCE_SL[k] && v.wrong > 0)
    .sort((a, b) => b[1].wrong - a[1].wrong)
    .slice(0, 2)
    .map(([k]) => SOURCE_SL[k])
    .join(" in ") || "pri nalogah";

// Dan po slovenskem času (»YYYY-MM-DD«): poročilo šteje dneve, kot jih vidi družina, ne po UTC
// (sicer bi naloga ob 0.30 padla na prejšnji dan).
const LJ_DAY = new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Ljubljana", year: "numeric", month: "2-digit", day: "2-digit" });
// created_at v bazi je UTC brez pasu (»2026-11-10 23:30:00«, datetime('now')); starejši zapisi so lahko ISO z »Z«.
const utcMs = (text) => Date.parse(/[zZ]|[+-]\d\d:?\d\d$/.test(text) ? text : `${String(text).replace(" ", "T")}Z`);
export const ljDay = (t) => {
  const ms = t instanceof Date ? t.getTime() : typeof t === "number" ? t : utcMs(String(t ?? ""));
  return Number.isFinite(ms) ? LJ_DAY.format(new Date(ms)) : ""; // neveljaven zapis ne podre poročila, le ne šteje
};
// Koledarski dan i dni pred dnem »YYYY-MM-DD« (brez ur, zato poletni/zimski čas ne zmoti).
const dayBefore = (day, i) => new Date(Date.parse(`${day}T12:00:00Z`) - i * 86400000).toISOString().slice(0, 10);

// Zbrani podatki za enega učenca (zadnjih 7 koledarskih dni z današnjim, in 7 dni pred tem), po slovenskem času.
// Ena osnova povsod: naloge, ki se jih je učenec lotil (attempts > 0); »prav v prvem poskusu« = first_try_correct
// med temi nalogami. Ploščica, stolpci po dnevih, teme in »Še vaditi« zato kažejo iste številke.
export function childWeek(db, student, { now = Date.now() } = {}) {
  const id = student.id;
  const one = (sql, ...a) => db.prepare(sql).get(id, ...a);
  const today = ljDay(now);
  const week = [6, 5, 4, 3, 2, 1, 0].map((i) => dayBefore(today, i));
  const inWeek = new Set(week);
  const inPrev = new Set([13, 12, 11, 10, 9, 8, 7].map((i) => dayBefore(today, i)));
  // SQL vzame en dan več na vsako stran (UTC ↔ Ljubljana), natančno izbiro naredi ljDay.
  // Primerjava created_at >= 'YYYY-MM-DD' (brez date()) uporabi indekse (student_id, created_at).
  const from = dayBefore(today, 14);
  const rows = (sql) => db.prepare(sql).all(id, from).map((r) => ({ ...r, day: ljDay(r.created_at) }));

  const taskRows = rows(`SELECT topic_id, solved, first_try_correct, created_at FROM tasks WHERE student_id = ? AND attempts > 0 AND created_at >= ?`);
  const asked = rows(
    `SELECT m.created_at FROM messages m JOIN conversations c ON c.id = m.conversation_id
     WHERE c.student_id = ? AND m.role = 'user' AND m.created_at >= ?`,
  );
  const xpRows = rows(`SELECT amount, created_at FROM xp_events WHERE student_id = ? AND created_at >= ?`);
  const eventRows = rows(`SELECT subject, topic, conversation_id, created_at FROM events WHERE student_id = ? AND created_at >= ?`);
  // Dejaven dan: naloga, dogodek, XP ali vprašanje inštruktorju (dan samo z vprašanji je »dan z drugo vajo«).
  const activeIn = (set) => new Set([...taskRows, ...eventRows, ...xpRows, ...asked].map((r) => r.day).filter((d) => set.has(d)));
  const dates = activeIn(inWeek);
  const weekTasks = taskRows.filter((r) => inWeek.has(r.day));

  // Graf po dnevih: naloge, ki se jih je lotil (ista osnova kot ploščica »naloge«). Vprašanja inštruktorju so v svoji ploščici.
  const count = (list, day) => list.filter((r) => r.day === day).length;
  const strip = week.map((key) => ({
    label: DAYS_SL[new Date(`${key}T12:00:00Z`).getUTCDay()],
    active: dates.has(key),
    tasks: count(weekTasks, key),
  }));

  const sum = (list, f) => list.reduce((n, r) => n + (f(r) ? 1 : 0), 0);
  const firstOk = sum(weekTasks, (r) => r.first_try_correct === 1);
  const judged = sum(weekTasks, (r) => r.first_try_correct !== null && r.first_try_correct !== undefined);
  const xp = xpRows
    .filter((r) => inWeek.has(r.day))
    .reduce((n, r) => n + (r.amount || 0), 0);
  const questions = asked.filter((r) => inWeek.has(r.day)).length;

  // Naloge po temah: koliko se jih je lotil, koliko jih je rešil in koliko je bilo pravilnih v prvem poskusu.
  const topicMap = new Map();
  for (const r of weekTasks) {
    const t = topicMap.get(r.topic_id) || { topic_id: r.topic_id, tried: 0, solved: 0, first_ok: 0, judged: 0 };
    t.tried += 1;
    t.solved += r.solved ? 1 : 0;
    t.first_ok += r.first_try_correct === 1 ? 1 : 0;
    t.judged += r.first_try_correct !== null && r.first_try_correct !== undefined ? 1 : 0;
    topicMap.set(r.topic_id, t);
  }
  const byTopic = [...topicMap.values()]
    .sort((a, b) => b.tried - a.tried)
    .map((r) => ({ ...r, name: topicName(r.topic_id), subject: getTopic(r.topic_id)?.subject || r.topic_id.split("-")[0], rate: r.judged ? r.first_ok / r.judged : null }));

  // Teme iz klepeta z inštruktorjem.
  const chatCount = new Map();
  for (const e of eventRows) {
    if (e.topic == null || e.conversation_id == null || !inWeek.has(e.day)) continue;
    const key = JSON.stringify([e.subject, e.topic]);
    const c = chatCount.get(key) || { subject: e.subject, topic: e.topic, n: 0 };
    c.n += 1;
    chatCount.set(key, c);
  }
  const chatTopics = [...chatCount.values()].sort((a, b) => b.n - a.n).slice(0, 6);

  // Kaj se je učil, po predmetih.
  const subjects = new Map();
  const add = (code) => {
    if (!subjects.has(code)) subjects.set(code, { name: subjectName(code), practice: [], chat: [] });
    return subjects.get(code);
  };
  for (const t of byTopic.slice(0, 8)) add(t.subject).practice.push(t);
  for (const c of chatTopics) {
    const s = add(c.subject || "");
    if (!s.practice.some((t) => t.name.toLowerCase() === String(c.topic).toLowerCase())) s.chat.push(c.topic);
  }

  const mastered = db
    .prepare(`SELECT topic_id, mastered_at FROM topic_state WHERE student_id = ? AND status = 'mastered' AND mastered_at IS NOT NULL AND mastered_at >= ?`)
    .all(id, from)
    .filter((r) => inWeek.has(ljDay(r.mastered_at)))
    .map((r) => topicName(r.topic_id));
  const strong = byTopic.filter((t) => t.judged >= 3 && t.rate >= 0.8 && !mastered.includes(t.name)).slice(0, 3).map((t) => t.name);
  const hardPractice = byTopic
    .filter((t) => t.judged >= 3 && t.rate < 0.5)
    .sort((a, b) => a.rate - b.rate)
    .map((t) => ({ name: t.name, topic_id: t.topic_id, detail: `${t.first_ok} od ${t.judged} pravilno v prvem poskusu` }));
  // Šibke teme iz vseh drugih virov (klepet, igre, učbenik, pole, kartice, kviz, orodja; server/napredek/weaknesses.js).
  const hardChat = weakTopicsFor({ db }, student, 30)
    .filter((w) => !hardPractice.some((h) => (w.topic_id && h.topic_id === w.topic_id) || h.name.toLowerCase() === String(w.topic).toLowerCase()))
    .filter((w, i, all) => all.findIndex((x) => String(x.topic).toLowerCase() === String(w.topic).toLowerCase()) === i) // ista tema pri dveh predmetih
    .map((w) => ({
      // Ime iz klepeta brez teme učne poti je z malo začetnico (»ulomki«); v seznamu kot ime teme.
      name: w.topic_id ? topicName(w.topic_id) : String(w.topic).charAt(0).toUpperCase() + String(w.topic).slice(1),
      ...(w.topic_id ? { topic_id: w.topic_id } : {}),
      // V e-pošti v oklepaju za imenom: »Gostota (fizika: veliko napak v klepetu in pri karticah)«.
      detail: `${w.subject ? `${subjectName(w.subject).toLowerCase()}: ` : ""}veliko napak ${sourceWords(w.sources)}`,
    }));
  const weak = [...hardPractice, ...hardChat].slice(0, 3);

  const due = one(`SELECT COUNT(*) AS n FROM topic_state WHERE student_id = ? AND status = 'mastered' AND review_due IS NOT NULL AND review_due <= datetime('now')`).n;

  const progress = new Progress({ db, getStudent: () => student });
  let streak = 0;
  let next = null;
  try {
    streak = progress.dayStreak(id);
    const key = pathKeyFor(student.settings || {});
    next = key ? progress.currentTopic(id, key)?.name || null : null;
  } catch {
    // Brez učne poti (npr. star profil): poročilo gre brez predloga naslednje teme.
  }

  const s = student.settings || {};
  const goalDate = datumCilja(s); // samodejni cilj maturanta: uradni dan izpita (AUDIT-194)
  const goalDays = GOALS.includes(s.goal) && GOAL_NAMES[s.goal] && validDate(goalDate) ? daysUntil(goalDate) : null;
  const goal = goalDays !== null && goalDays >= 0 ? { name: GOAL_NAMES[s.goal], date: fmtDateSl(goalDate), days: goalDays } : null;

  return {
    active_days: dates.size,
    prev_active_days: activeIn(inPrev).size,
    strip,
    tasks: weekTasks.length, // naloge, ki se jih je lotil (osnova za vse številke)
    prev_tasks: taskRows.filter((r) => inPrev.has(r.day)).length,
    solved: sum(weekTasks, (r) => r.solved),
    accuracy: judged ? Math.round((100 * firstOk) / judged) : null,
    first_ok: firstOk, // pri manj kot 5 ocenjenih nalogah poročilo kaže »x od y« namesto odstotka
    judged,
    xp,
    questions,
    subjects: [...subjects.values()],
    mastered,
    strong,
    weak,
    due_reviews: due,
    streak,
    next,
    goal,
  };
}

// Dva tedna brez vaje: poročila ne pošljemo (eno »tiho« poročilo pride, potem počakamo na novo dejavnost).
export const isQuiet = (w) => !w.active_days && !w.prev_active_days;

// En stavek na vrhu: kako je šlo ta teden.
export function headline(w) {
  if (!w.active_days) return "Ta teden ni bilo vaje.";
  const parts = [`${plural(w.active_days, DNI)} vaje`];
  if (w.tasks) parts.push(plural(w.tasks, NALOG));
  if (w.mastered.length) parts.push(plural(w.mastered.length, ["nova osvojena tema", "novi osvojeni temi", "nove osvojene teme", "novih osvojenih tem"]));
  const mood = w.active_days >= 4 || w.mastered.length ? "Odličen teden" : w.tasks >= 3 && w.accuracy === 0 ? "Zahteven teden" : w.active_days >= 2 ? "Dober teden" : w.prev_active_days > 1 ? "Mirnejši teden" : "Dober začetek";
  return `${mood}: ${parts.join(", ")}.`;
}

// Do trije konkretni koraki za naslednji teden.
export function nextSteps(w, self = false) {
  const steps = [];
  if (!w.active_days) {
    const start = self ? "Začni" : "Začnite";
    steps.push(w.next ? `${start} s 15 minutami: »Današnji trening« ali tema »${w.next}«.` : `${start} s 15 minutami: gumb »Današnji trening« na Učni poti.`);
    if (w.due_reviews) steps.push(`${plural(w.due_reviews, ["tema čaka", "temi čakata", "teme čakajo", "tem čaka"])} na ponovitev, da se znanje ne pozabi.`);
    return steps;
  }
  if (w.due_reviews) steps.push(`Kratka ponovitev (okoli 5 minut): ${plural(w.due_reviews, ["tema čaka", "temi čakata", "teme čakajo", "tem čaka"])} na osvežitev.`);
  if (w.weak[0]) steps.push(`Vaja iz teme »${w.weak[0].name}«, kjer je bilo največ napak. Inštruktor lahko pokaže rešen primer korak za korakom.`);
  if (w.next && !w.weak.some((x) => x.name === w.next)) steps.push(`Nadaljevanje na Učni poti: »${w.next}«.`);
  if (w.active_days < 4) steps.push("Cilj za naslednji teden: 4 dni po 15 minut. Kratko in redno se najbolj obrestuje.");
  return steps.slice(0, 3);
}

// --- HTML (samo vgrajeni slogi in tabele, ker jih e-poštni odjemalci tako najbolje prikažejo) ---

const h3 = (t) => `<p style="margin:18px 0 6px;font-size:13px;font-weight:bold;color:${MUTED};text-transform:uppercase;letter-spacing:.04em">${t}</p>`;

// Graf po dnevih: stolpec = naloge, ki se jih je lotil ta dan (ista osnova kot ploščica »naloge«), število nad stolpcem.
// Vprašanja inštruktorju niso v stolpcu, ker bi se potem vsota stolpcev razlikovala od ploščice (»9 proti 8«).
// Samo tabele: e-poštni odjemalci ne prikažejo SVG ali canvas, Outlook pa ne upošteva višine in širine divov,
// zato je vsak del stolpca celica z višino (height) in barvo (bgcolor).
const cell = (h, color, extra = "") =>
  `<tr><td height="${h}" bgcolor="${color}" style="height:${h}px;background:${color};font-size:1px;line-height:1px;mso-line-height-rule:exactly;${extra}">&nbsp;</td></tr>`;
export function barsHtml(strip) {
  const H = 64;
  const max = Math.max(1, ...strip.map((d) => d.tasks));
  const px = (n) => (n ? Math.max(4, Math.round((n / max) * H)) : 0);
  const col = (d) => {
    const n = d.tasks;
    // Dejaven dan brez nalog (npr. lekcija, igra, klepet): nizek stolpec, da se dan vseeno vidi; prazen dan: siva črta.
    const parts = n ? [[px(n), BLUE]] : [[d.active ? 4 : 2, d.active ? BLUE : "#dfe3ee"]];
    const rows = parts.map(([h, color], i) => cell(h, color, i ? "" : "border-radius:4px 4px 0 0")).join("");
    return `<td width="14%" valign="bottom" style="width:14%;padding:0 3px;vertical-align:bottom;text-align:center;height:${H + 18}px">
<div style="font-size:11px;font-weight:bold;color:#1d2433;line-height:14px">${n || (d.active ? "✓" : "")}</div>
<table role="presentation" width="26" cellpadding="0" cellspacing="0" align="center" style="width:26px;border-collapse:collapse;margin:0 auto">${rows}</table></td>`;
  };
  const label = (d) => `<td style="text-align:center;font-size:11px;color:${MUTED};padding-top:4px;border-top:1px solid #dfe3ee">${d.label}</td>`;
  const key = (color, text) => `<span style="color:${color};font-size:14px">■</span> ${text}`;
  return `<table role="presentation" cellpadding="0" cellspacing="0" style="width:100%;max-width:340px;border-collapse:collapse;margin:6px 0 0"><tr>${strip.map(col).join("")}</tr><tr>${strip
    .map(label)
    .join("")}</tr></table>
<p style="margin:4px 0 0;font-size:12px;color:${MUTED}">${key(BLUE, "naloge na dan")}${strip.some((d) => d.active && !d.tasks) ? " &nbsp; ✓ dan z drugo vajo" : ""}</p>`;
}

function trend(now, prev) {
  if (!prev && !now) return "";
  if (!prev) return `<div style="font-size:12px;color:#167a3e">nov začetek</div>`;
  const d = now - prev;
  if (d > 0) return `<div style="font-size:12px;color:#167a3e">▲ ${d} več kot teden prej</div>`;
  if (d < 0) return `<div style="font-size:12px;color:#b45309">▼ ${-d} manj kot teden prej</div>`;
  return `<div style="font-size:12px;color:${MUTED}">enako kot teden prej</div>`;
}

// »Prav v prvem poskusu«: odstotek šele od 5 ocenjenih nalog naprej, prej »x od y« (»0 %« pri dveh nalogah bi prestrašil).
const firstTry = (w) => (w.accuracy === null ? "–" : (w.judged ?? 5) < 5 ? `${w.first_ok} od ${w.judged}` : `${w.accuracy} %`);

function tiles(w) {
  const tile = (value, label, extra = "") =>
    `<td style="width:33%;padding:4px;vertical-align:top"><div style="background:#f4f6fb;border-radius:10px;padding:12px 8px;text-align:center">
<div style="font-size:${/ od /.test(value) ? 20 : 24}px;font-weight:bold;color:#1d2433;white-space:nowrap">${value}</div><div style="font-size:12px;color:${MUTED};margin-top:2px">${label}</div>${extra}</div></td>`;
  return `<table role="presentation" style="width:100%;border-collapse:collapse;margin:12px 0 0"><tr>
${tile(`<b>${w.tasks}</b>`, `${plural(w.tasks, NALOG).replace(/^\d+ /, "")}, ${plural(w.solved, RESENA)}`, trend(w.tasks, w.prev_tasks))}
${tile(firstTry(w), "prav v prvem poskusu")}
${tile(`${w.questions}`, plural(w.questions, ["vprašanje", "vprašanji", "vprašanja", "vprašanj"]).replace(/^\d+ /, "") + " inštruktorju")}
</tr></table>`;
}

// Graf po temah: vodoravni pas = delež pravilnih v prvem poskusu, številka zraven (ne le barva).
const rateColor = (r) => (r >= 0.8 ? "#167a3e" : r >= 0.5 ? BLUE : "#b45309");
function learnedHtml(subjects) {
  if (!subjects.length) return "";
  const topicRow = (t) => {
    const pct = t.rate !== null && t.judged >= 2 ? Math.round((100 * t.first_ok) / t.judged) : null;
    // Dve celici (pobarvan del + ostanek) namesto diva s širino v %, ki ga Outlook raztegne čez vso širino.
    const w = pct === null ? 0 : Math.max(pct, 3);
    const seg = (width, color, radius) =>
      `<td width="${width}%" height="8" bgcolor="${color}" style="width:${width}%;height:8px;background:${color};border-radius:${radius};padding:0;font-size:1px;line-height:1px;mso-line-height-rule:exactly">&nbsp;</td>`;
    const graph =
      pct === null
        ? ""
        : `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="width:100%;border-collapse:collapse"><tr>${seg(w, rateColor(t.rate), w < 100 ? "4px 0 0 4px" : "4px")}${
            w < 100 ? seg(100 - w, "#eef0f6", "0 4px 4px 0") : ""
          }</tr></table>`;
    return `<tr><td style="padding:5px 8px 5px 0;vertical-align:middle">${esc(t.name)}<div style="font-size:12px;color:${MUTED}">${plural(t.tried, NALOG)}, ${plural(t.solved, RESENA)}</div></td>
<td style="width:34%;padding:5px 0;vertical-align:middle">${graph}</td>
<td style="width:52px;padding:5px 0 5px 8px;text-align:right;vertical-align:middle;font-weight:bold;white-space:nowrap">${pct === null ? "" : `${pct} %`}</td></tr>`;
  };
  const block = (s) =>
    `<p style="margin:10px 0 2px"><b>${esc(s.name)}</b></p>${
      s.practice.length ? `<table role="presentation" style="width:100%;border-collapse:collapse;font-size:14px">${s.practice.map(topicRow).join("")}</table>` : ""
    }${s.chat.length ? `<p style="margin:2px 0;font-size:14px">💬 V klepetu: ${s.chat.map(esc).join(", ")}</p>` : ""}`;
  const legend = subjects.some((s) => s.practice.some((t) => t.judged >= 2))
    ? `<p style="margin:0 0 4px;font-size:12px;color:${MUTED}">Pas pokaže, kolikšen del nalog je bil pravilen že v prvem poskusu.</p>`
    : "";
  return h3("Snov tega tedna") + legend + subjects.map(block).join("");
}

function listHtml(icon, title, items) {
  if (!items.length) return "";
  return `<p style="margin:10px 0 0">${icon} <b>${title}:</b> ${items.join(", ")}</p>`;
}

// Poraba podrobnih razlag v tem obdobju (naročnina: od dneva plačila; pilot: koledarski mesec) v odstotkih (j 2026-11-01), brez zneskov; null = ni meje.
const aiLine = (ai) =>
  ai?.percent == null ? "" : ai.guaranteed ? `Podrobne razlage v tem obdobju: porabljenih ${ai.percent} %${ai.stage === "out" ? ", inštruktor odgovarja v hitrem načinu" : ""}.` : `Inštruktor ta mesec: porabljenih ${ai.percent} % mesečnega dela.`;

function childBlock({ child, week: w, self, ai }) {
  const quiet = !w.active_days;
  // Brez float (Outlook ga ne upošteva): ime in niz dni v isti vrstici tabele.
  const streak = w.streak >= 2 ? `<td style="text-align:right;vertical-align:middle;white-space:nowrap;font-size:13px;color:#b45309;font-weight:bold">🔥 ${plural(w.streak, DNI)} zapored</td>` : "";
  const goal = w.goal
    ? `<p style="margin:12px 0 0;padding:10px 12px;background:#fff8e6;border-radius:8px">🎯 <b>${esc(w.goal.name)}</b> ${esc(w.goal.date)}: ${
        w.goal.days === 0 ? "danes je dan cilja" : `še ${plural(w.goal.days, DNI)}`
      }</p>`
    : "";
  const steps = nextSteps(w, self);
  const stepsHtml = steps.length
    ? `<div style="margin:16px 0 0;padding:12px 14px;background:#eef1fd;border-radius:10px">
<p style="margin:0 0 6px;font-weight:bold;color:#3b55d9">Naslednji koraki</p>
<ol style="margin:0;padding-left:20px">${steps.map((s) => `<li style="margin:4px 0">${esc(s)}</li>`).join("")}</ol></div>`
    : "";
  // Starš vpraša po temi, ki jo otrok že obvlada: razlaganje utrdi znanje in otrok se pokaže v dobri luči.
  const talkTopic = w.mastered[0] || w.strong[0] || w.subjects[0]?.practice[0]?.name || w.subjects[0]?.chat[0];
  const talk =
    !self && !quiet && talkTopic
      ? `<p style="margin:12px 0 0;font-size:14px">💬 <b>Za pogovor doma:</b> naj vam v dveh stavkih razloži temo »${esc(talkTopic)}«. Kdor razloži, si najbolje zapomni.</p>`
      : "";
  return `
<div style="border-top:1px solid #e6e9f2;margin-top:20px;padding-top:16px">
<table role="presentation" style="width:100%;border-collapse:collapse;margin:0 0 4px"><tr><td style="vertical-align:middle"><h2 style="font-size:19px;margin:0">${esc(child.name)}</h2></td>${streak}</tr></table>
<p style="margin:0 0 10px;font-size:15px">${esc(headline(w))}</p>
${barsHtml(w.strip)}
${quiet ? "" : tiles(w)}
${goal}
${quiet ? "" : learnedHtml(w.subjects)}
${listHtml("🏆", "Osvojeno", w.mastered.map(esc))}
${listHtml("💪", "Gre dobro", w.strong.map(esc))}
${listHtml("🔎", "Še vaditi", w.weak.map((x) => `${esc(x.name)} <span style="color:${MUTED}">(${esc(x.detail)})</span>`))}
${stepsHtml}
${talk}
${aiLine(ai) ? `<p style="margin:12px 0 0;font-size:13px;color:${MUTED}">🤖 ${esc(aiLine(ai))}</p>` : ""}
</div>`;
}

function childText({ child, week: w, self, ai }) {
  const lines = [`${child.name}: ${headline(w)}`];
  if (w.active_days)
    lines.push(
      `Naloge: ${w.tasks} (prejšnji teden ${w.prev_tasks}), od tega ${plural(w.solved, RESENA)}; prav v prvem poskusu: ${firstTry(w)}; vprašanja inštruktorju: ${w.questions}.`,
    );
  for (const s of w.subjects) lines.push(`${s.name}: ${[...s.practice.map((t) => t.name), ...s.chat].join(", ")}`);
  if (w.mastered.length) lines.push(`Osvojeno: ${w.mastered.join(", ")}`);
  if (w.weak.length) lines.push(`Še vaditi: ${w.weak.map((x) => x.name).join(", ")}`);
  if (w.goal) lines.push(`${w.goal.name} ${w.goal.date}: ${w.goal.days === 0 ? "danes je dan cilja" : `še ${plural(w.goal.days, DNI)}`}`);
  const steps = nextSteps(w, self);
  if (steps.length) lines.push("Naslednji koraki:", ...steps.map((s, i) => `${i + 1}. ${s}`));
  if (aiLine(ai)) lines.push(aiLine(ai));
  return lines.join("\n");
}

function subjectLine(rows) {
  if (rows.length === 1) {
    const { child, week: w } = rows[0];
    if (!w.active_days) return `${child.name}: ta teden brez vaje · 15 minut za nov začetek?`;
    const bits = [plural(w.active_days, DNI) + " vaje"];
    if (w.mastered.length) bits.push(`🏆 ${plural(w.mastered.length, ["nova tema", "novi temi", "nove teme", "novih tem"])}`);
    else if (w.tasks) bits.push(plural(w.tasks, NALOG));
    if (w.streak >= 3) bits.push(`🔥 ${plural(w.streak, DNI)} zapored`);
    return `${child.name} ta teden: ${bits.join(", ")}`;
  }
  return `${BRAND.name}, tedenski pregled: ${rows.map((r) => r.child.name).join(", ").replace(/, ([^,]*)$/, " in $1")}`;
}

// aiOf(id): poraba inštruktorja ta mesec (Usage.studentMonth) za odstotek v poročilu.
export function buildWeeklyReport(db, parent, children, { appUrl, unsubscribeUrl, selfIds = [], aiOf = () => null, now = Date.now() }) {
  const rows = children.map((c) => ({ child: c, week: childWeek(db, c, { now }), self: selfIds.includes(c.id), ai: aiOf(c.id) }));
  const allSelf = rows.length > 0 && rows.every((r) => r.self);
  const hello = allSelf
    ? `<p style="margin:0">Živjo${rows[0] ? `, ${esc(rows[0].child.name)}` : ""}! Tvoj teden na kratko.</p>`
    : `<p style="margin:0">Pozdravljeni${parent.name ? `, ${esc(parent.name)}` : ""}! Takole je minil zadnji teden.</p>`;
  const html = layout("Tedenski pregled", `${hello}${rows.map(childBlock).join("")}${button(appUrl, `${allSelf ? "Odpri" : "Odprite"} ${BRAND.name}`)}`,
    `To poročilo prihaja vsako nedeljo zvečer. Če dva tedna ni vaje, ga ne pošljemo. <a href="${esc(unsubscribeUrl)}" style="color:${MUTED}">Odjava od tedenskih poročil</a>.`,
  );
  const text = `${rows.map(childText).join("\n\n")}\n\n${appUrl}\n\nOdjava: ${unsubscribeUrl}`;
  return {
    subject: subjectLine(rows),
    html,
    text,
    izvirno: [parent.name, ...rows.map((r) => r.child.name)],
    quiet: rows.every((r) => isQuiet(r.week)),
    children: rows.map((r) => ({ id: r.child.id, name: r.child.name, ...r.week })),
  };
}

// Oznaka tedna (ISO), da se poročilo pošlje samo enkrat.
export function weekKey(d = new Date()) {
  const t = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), d.getUTCDate()));
  const day = t.getUTCDay() || 7;
  t.setUTCDate(t.getUTCDate() + 4 - day);
  const y = t.getUTCFullYear();
  const week = Math.ceil(((t - Date.UTC(y, 0, 1)) / 86400000 + 1) / 7);
  return `${y}-W${String(week).padStart(2, "0")}`;
}

// Ali je v Ljubljani nedelja po 17. uri?
export function isSendTime(d = new Date()) {
  const parts = Object.fromEntries(
    new Intl.DateTimeFormat("en-GB", { timeZone: "Europe/Ljubljana", weekday: "short", hour: "numeric", hour12: false })
      .formatToParts(d)
      .map((p) => [p.type, p.value]),
  );
  return parts.weekday === "Sun" && Number(parts.hour) >= 17;
}
