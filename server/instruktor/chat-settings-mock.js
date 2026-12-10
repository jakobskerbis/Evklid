// Preizkusni način (brez ključa API): klic orodja nastavitev ali urnika iz besedila učenca in besedilo odgovora iz
// rezultata orodja. Premaknjeno nespremenjeno iz chat-settings.js (ARCH-002: brez krožnega uvoza claude.js ↔ chat-settings.js).
const ASK = /zamenjaj|spremeni|nastavi|preklopi|vklopi|izklopi|prestavi|daj\b|hočem|želim|rad bi|sem v|sem zdaj|piši|govori|switch|change|set\b|turn|speak/i;

export function mockToolCall(text, hasPending = false) {
  const t = String(text || "").toLowerCase().trim();
  const ev = mockEvent(t);
  if (ev) return { name: "change_schedule", input: { add_events: [ev] } };
  if (hasPending && /^(da|ja|ok|okej|potrdi|potrdim|seveda|yes)\b/.test(t)) return { name: "change_settings", input: { changes: {}, confirmed: true } };
  if (!ASK.test(t)) return null;
  const changes = {};
  if (/temn|dark/.test(t)) changes.theme = "dark";
  else if (/svetl|light/.test(t)) changes.theme = "light";
  if (/naključne barve|random colou?rs/.test(t)) changes.colors = "random";
  else if (/privzete barve|ponastavi barve/.test(t)) changes.colors = "default";
  if (/hitrej|hitro/.test(t) && /piš|izpis|odgovor|besedil/.test(t)) changes.reply_speed = "hitro";
  else if (/počasnej|počasi/.test(t) && /piš|izpis|odgovor|besedil/.test(t)) changes.reply_speed = "pocasi";
  const lvl = t.match(/([1-9])\.\s*(letnik|razred)/);
  if (lvl) changes.curriculum_level = `${lvl[1]}. ${lvl[2]}`;
  const subj = [["MAT", /matematik/], ["FIZ", /fizik/], ["KEM", /kemij/], ["NAR", /naravoslov/], ["BIO", /biologij/]].find(([, re]) => re.test(t));
  if (subj && /predmet|preklopi|zamenjaj/.test(t)) changes.subject = subj[0];
  const dia = t.match(/po (ljubljansk|gorenjsk|dolenjsk|štajersk|prekmursk|korošk|primorsk|pogovorn|knjižn)/);
  if (dia) changes.dialect = dia[1] === "knjižn" ? "" : dia[1];
  if (/celo rešitev|celotno rešitev|način b/.test(t)) changes.solving_mode = "B";
  else if (/način a|korak za korakom/.test(t)) changes.solving_mode = "A";
  return Object.keys(changes).length ? { name: "change_settings", input: { changes } } : null;
}

// »V petek 14. 11. pišem test iz matematike« → dogodek v urniku (preizkusni način).
function mockEvent(t, now = new Date()) {
  if (!/(imam|pišem|pisem|bo|dodaj|zapiši|zapisi)/.test(t)) return null;
  const kind = /kolokvij/.test(t) ? "kolokvij" : /izpit/.test(t) ? "izpit" : /ustno|spraševanj/.test(t) ? "ustno" : /test|kontroln/.test(t) ? "test" : null;
  const d = t.match(/\b(\d{1,2})\.\s*(\d{1,2})\.(?:\s*(\d{4}))?/);
  if (!kind || !d) return null;
  let year = Number(d[3]) || now.getFullYear();
  const pad = (n) => String(n).padStart(2, "0");
  let date = `${year}-${pad(d[2])}-${pad(d[1])}`;
  if (!d[3] && date < now.toISOString().slice(0, 10)) date = `${year + 1}-${pad(d[2])}-${pad(d[1])}`;
  const subj = [["matematike", /matematik/], ["fizike", /fizik/], ["kemije", /kemij/], ["biologije", /biologij/], ["naravoslovja", /naravoslov/]].find(([, re]) => re.test(t));
  const names = { test: "Test", kolokvij: "Kolokvij", izpit: "Izpit", ustno: "Ustno spraševanje" };
  return { date, kind, name: `${names[kind]}${subj ? ` iz ${subj[0]}` : ""}` };
}

const MOCK_LABELS = {
  style: "slog",
  goal: "cilj",
  goal_date: "datum cilja",
  theme: "videz",
  colors: "barve",
  accent: "poudarek",
  reply_speed: "hitrost izpisa",
  curriculum_level: "razred/letnik",
  educational_track: "šola",
  study_program: "program",
  subject: "predmet",
  solving_mode: "način",
  dialect: "narečje",
  game_childhood: "igre iz otroštva",
  game_titles: "lastni naslovi iger",
};

// Besedilo odgovora v preizkusnem načinu iz rezultata orodja.
export function mockToolText(resultContent) {
  let r;
  try {
    r = JSON.parse(resultContent);
  } catch {
    return "Nastavitve ne morem spremeniti.";
  }
  const fmt = (list) => list.map((c) => `${MOCK_LABELS[c.setting] || c.setting}: ${c.from ? `${c.from} → ` : ""}${Array.isArray(c.to) ? c.to.join(", ") : c.to}`).join(", ");
  if (r.tool === "schedule") {
    const added = [...(r.added_lessons || []), ...(r.added_events || [])].map((x) => x.replace(/^\w+: /, ""));
    return added.length ? `Zapisal sem v urnik: ${added.join(", ")}. ✅` : r.removed ? "Odstranil sem iz urnika. ✅" : "V urniku ni sprememb.";
  }
  if (r.status === "error") return `Tega ne morem nastaviti (${r.errors.join("; ")}).`;
  const parts = [];
  if (r.applied?.length || r.device?.length) parts.push(`Urejeno: ${fmt([...(r.applied || []), ...(r.device || [])])}. ✅`);
  if (r.status === "needs_confirmation") parts.push(`Res želiš spremembo (${fmt(r.needs_confirmation)})? Potrdi z gumbom spodaj ali napiši »da«.`);
  if (!parts.length) parts.push("To je že nastavljeno.");
  return parts.join(" ");
}
