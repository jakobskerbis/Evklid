// »Moje napake« (Evklid 2.0, faza 2): naloge, ki jih je učenec v prvem poskusu rešil napačno, po temah, s
// ponovitvijo čez nekaj dni. Samo branje iz tabele tasks (brez novih tabel, brez klicev modela).
// Stikalo EVKLID_MOJE_NAPAKE=1, privzeto izklopljeno (j, kartice 9. 12. 2026); brez njega pot vrne 404.
//
// Napaka je »na vrsti« NA_VRSTI_DNI dni po tem, ko jo je učenec naredil, dokler je ne odpravi: odpravljena je,
// ko pri isti temi kasneje, vsaj en dan po napaki, reši nalogo enake ali višje težavnosti v prvem poskusu.
// Takojšen popravek v isti vaji ne šteje, ker učenje pokaže šele priklic z zamikom.
import { getTopic, localTopic } from "../vsebina/curriculum.js";
import { localName } from "../izpiti/exams.js";
import { hasGenerator } from "../practice/index.js";

export const mojeNapakeOn = () => process.env.EVKLID_MOJE_NAPAKE === "1";
export const NAPAKE = { dni: 60, naVrstiDni: 2, odpravaDni: 1, najvec: 50 };
// Samo vaja in ponavljanje (kot server/pilot/pilot-meritve.js PRACTICE): test predznanja, uvrstitev in »Tega še ne znam« niso
// napake, tekmovanja in poskusni izpiti pa pravilnosti do konca ne pokažejo (progress.js, contest vrne le »saved«).
// Test iz priprave (mode test) šteje kot pri obvladanju teme ne (progress.js checkMastery), zato tudi tu ne.
export const NAPAKE_NACINI = ["practice", "review", "list"];

const ms = (sql) => Date.parse(String(sql).replace(" ", "T") + "Z");
const DAN = 86400000;

// progress: primerek Progress (db in jezik vmesnika). topicId: le ena tema. now: za teste.
// vse: vse teme brez omejitve NAPAKE.najvec in brez besedila naloge (za skupno fasado znanja, server/napredek/znanje.js).
export function mojeNapake(progress, studentId, { topicId = null, now = Date.now(), vse = false } = {}) {
  const od = new Date(now - NAPAKE.dni * DAN).toISOString().replace("T", " ").slice(0, 19);
  const rows = progress.db
    .prepare(
      `SELECT id, topic_id, mode, level, first_try_correct, hint_used, solved, created_at FROM tasks
       WHERE student_id = ? AND created_at >= ? AND first_try_correct IS NOT NULL
         AND mode IN (${NAPAKE_NACINI.map(() => "?").join(",")}) ${topicId ? "AND topic_id = ?" : ""}
       ORDER BY id`,
    )
    .all(...[studentId, od, ...NAPAKE_NACINI, topicId].filter((v) => v != null));
  const naloga = progress.db.prepare("SELECT payload, last_answer FROM tasks WHERE id = ?");
  const ui = progress.uiLang(studentId);
  // Po temah: napake, vsaka z oznako, ali je že odpravljena.
  const teme = new Map();
  for (const r of rows) {
    const t = teme.get(r.topic_id) || { napake: [] };
    if (!r.first_try_correct) t.napake.push(r);
    // Odpravi jo le pravilen prvi poskus brez namiga ali pomoči inštruktorja (markHelped nastavi hint_used).
    else if (!r.hint_used)
      for (const n of t.napake)
        if (!n.odpravljena && r.level >= n.level && ms(r.created_at) - ms(n.created_at) >= NAPAKE.odpravaDni * DAN) n.odpravljena = true;
    teme.set(r.topic_id, t);
  }
  const out = [];
  for (const [id, t] of teme) {
    // Tema, ki je ni več v načrtu ali nima generatorja, nima ponovitve: ne prikaži je.
    if (!getTopic(id) || !hasGenerator(id)) continue;
    const odprte = t.napake.filter((n) => !n.odpravljena);
    if (!odprte.length) continue;
    const n = odprte[odprte.length - 1];
    const row = vse ? null : naloga.get(n.id);
    let payload = null;
    try {
      payload = row ? JSON.parse(row.payload) : null;
    } catch {
      payload = null;
    }
    // Na vrsti je po najstarejši odprti napaki: nova napaka iste teme starejše ne odloži (AUDIT-304).
    const starost = now - Math.min(...odprte.map((x) => ms(x.created_at)));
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
      naloga: typeof payload?.text === "string" ? { text: payload.text, figure: payload.figure || null } : null,
      // Zadnji odgovor je učenčev napačen le, dokler naloga ni rešena (pozneje je lahko že pravilen).
      tvojOdgovor: n.solved || !row ? null : row.last_answer ?? null,
    });
  }
  out.sort((a, b) => Number(b.naVrsti) - Number(a.naVrsti) || (a.createdAt < b.createdAt ? -1 : 1));
  return { napake: vse ? out : out.slice(0, NAPAKE.najvec), naVrsti: out.filter((x) => x.naVrsti).length, skupaj: out.length };
}
