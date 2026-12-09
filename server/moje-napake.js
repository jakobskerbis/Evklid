// »Moje napake« (Evklid 2.0, faza 2): naloge, ki jih je učenec v prvem poskusu rešil napačno, po temah, s
// ponovitvijo čez nekaj dni. Samo branje iz tabele tasks (brez novih tabel, brez klicev modela).
// Stikalo EVKLID_MOJE_NAPAKE=1, privzeto izklopljeno (j, kartice 9. 12. 2026); brez njega pot vrne 404.
//
// Napaka je »na vrsti« NA_VRSTI_DNI dni po tem, ko jo je učenec naredil, dokler je ne odpravi: odpravljena je,
// ko pri isti temi kasneje, vsaj en dan po napaki, reši nalogo enake ali višje težavnosti v prvem poskusu.
// Takojšen popravek v isti vaji ne šteje, ker učenje pokaže šele priklic z zamikom.
import { getTopic, localTopic } from "./curriculum.js";
import { localName } from "./exams.js";
import { publicTask } from "./practice/index.js";

export const mojeNapakeOn = () => process.env.EVKLID_MOJE_NAPAKE === "1";
export const NAPAKE = { dni: 60, naVrstiDni: 2, odpravaDni: 1, najvec: 50 };

const ms = (sql) => Date.parse(String(sql).replace(" ", "T") + "Z");
const DAN = 86400000;

// progress: primerek Progress (db in jezik vmesnika). topicId: le ena tema. now: za teste.
export function mojeNapake(progress, studentId, { topicId = null, now = Date.now() } = {}) {
  const od = new Date(now - NAPAKE.dni * DAN).toISOString().replace("T", " ").slice(0, 19);
  const rows = progress.db
    .prepare(
      `SELECT id, topic_id, mode, level, payload, first_try_correct, last_answer, created_at FROM tasks
       WHERE student_id = ? AND created_at >= ? AND first_try_correct IS NOT NULL ${topicId ? "AND topic_id = ?" : ""}
       ORDER BY id`,
    )
    .all(...[studentId, od, topicId].filter((v) => v != null));
  const ui = progress.uiLang(studentId);
  // Po temah: zadnja neodpravljena napaka, število napak in kdaj je bila tema nazadnje odpravljena.
  const teme = new Map();
  for (const r of rows) {
    const t = teme.get(r.topic_id) || { napake: [], zadnja: null };
    if (!r.first_try_correct) t.napake.push(r);
    else
      for (const n of t.napake)
        if (!n.odpravljena && r.level >= n.level && ms(r.created_at) - ms(n.created_at) >= NAPAKE.odpravaDni * DAN) n.odpravljena = true;
    teme.set(r.topic_id, t);
  }
  const out = [];
  for (const [id, t] of teme) {
    const odprte = t.napake.filter((n) => !n.odpravljena);
    if (!odprte.length) continue;
    const n = odprte[odprte.length - 1];
    let payload = null;
    try {
      payload = JSON.parse(n.payload);
    } catch {
      payload = null;
    }
    const starost = now - ms(n.created_at);
    out.push({
      topicId: id,
      topicName: localName(localTopic(getTopic(id), ui)?.name || getTopic(id)?.name || id, payload?.textLang),
      taskId: n.id,
      mode: n.mode,
      level: n.level,
      createdAt: n.created_at,
      napak: odprte.length,
      naVrsti: starost >= NAPAKE.naVrstiDni * DAN,
      // Besedilo naloge in učenčev odgovor; rešitve ne, ker pride ponovitev kot nova podobna naloga.
      naloga: payload?.answer ? { text: publicTask(payload).text, figure: payload.figure || null } : null,
      tvojOdgovor: n.last_answer ?? null,
    });
  }
  out.sort((a, b) => Number(b.naVrsti) - Number(a.naVrsti) || (a.createdAt < b.createdAt ? -1 : 1));
  return { napake: out.slice(0, NAPAKE.najvec), naVrsti: out.filter((x) => x.naVrsti).length, skupaj: out.length };
}
