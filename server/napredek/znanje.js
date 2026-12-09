// Skupna fasada znanja (Evklid 2.0, faza 2): en pogled na učenčevo znanje po temah iz treh obstoječih modelov,
// samo branje, brez novih tabel in brez klicev modela:
// - napredek učne poti (topic_state, server/napredek/progress.js: status, raven, urnik ponavljanja, ocena teme topicScore);
// - šibke točke iz vseh virov (server/napredek/weaknesses.js skillStats: odgovori in napake v zadnjih 60 dneh);
// - kartice za ponavljanje (tabela flashcards: koliko jih je pri temi in koliko je na vrsti);
// in pretekle napake (server/napredek/moje-napake.js). Vsak model ostane, kakršen je; fasada jih le združi po id teme.
// Stikalo EVKLID_ZNANJE=1, privzeto izklopljeno (j, kartice 9. 12. 2026); brez njega pot vrne 404.
import { getTopic, localTopic } from "../vsebina/curriculum.js";
import { STANJE_OCENE, topicScore } from "./progress.js";
import { hasGenerator } from "../practice/index.js";
import { skillStats } from "./weaknesses.js";
import { mojeNapake } from "./moje-napake.js";
import { sameSubject } from "../vsebina/subjects.js";

export const znanjeOn = () => process.env.EVKLID_ZNANJE === "1";

const nowSql = () => new Date().toISOString().replace("T", " ").slice(0, 19);

// store: openDb, progress: Progress, student: vrstica učenca (id, settings, manual_weaknesses). subject: le ta predmet.
export function znanjeTeme(store, progress, student, { subject = null } = {}) {
  const db = store.db;
  const sid = student.id;
  const now = nowSql();
  const ui = progress.uiLang(sid);
  const teme = new Map();
  const tema = (id) => {
    let t = teme.get(id);
    if (!t) {
      const g = getTopic(id);
      t = {
        topicId: id,
        topicName: localTopic(g, ui)?.name || g?.name || id,
        subject: g?.subject || null,
        pot: null,
        vaja: null,
        kartice: { skupaj: 0, naVrsti: 0 },
        napake: { odprte: 0, naVrsti: false, zadnja: null },
      };
      teme.set(id, t);
    }
    return t;
  };

  // 1. napredek učne poti
  const stanje = db.prepare(STANJE_OCENE);
  for (const r of db.prepare("SELECT topic_id FROM topic_state WHERE student_id = ?").all(sid)) {
    if (!getTopic(r.topic_id)) continue;
    const s = stanje.get(sid, r.topic_id);
    // ocena kot v pripravi na test (izkazano: ročna oznaka brez dokaza 0,4, zgrešena ponovitev 0,6; priprava/nacrt.js)
    tema(r.topic_id).pot = {
      status: s.status,
      level: s.level,
      ocena: topicScore(s, now, { izkazano: true }),
      rocno: s.source === "manual",
      ponavljanjeZgreseno: !!s.review_failed,
      ponavljanje: s.review_due || null,
      // kot dueTopics: le teme z generatorjem (teme s končanim urnikom, review_due null, niso na vrsti)
      naVrsti: !!(s.status === "mastered" && s.review_due && s.review_due <= now && hasGenerator(r.topic_id)),
    };
  }
  // 2. odgovori in napake iz vseh virov (le teme iz učnega načrta; prosta imena ostanejo šibkim točkam)
  for (const x of skillStats(store, student)) {
    if (!x.topic_id) continue;
    // odgovori in napake iz vseh virov (klepet, vaja, igre, orodja …, 60 dni); vključujejo tudi naloge iz »napake« spodaj,
    // zato se polji ne seštevata
    tema(x.topic_id).vaja = { odgovori: x.turns, napake: x.errors, sibka: !!x.weak, nazadnje: x.last_seen || null };
  }
  // 3. kartice s temo (kartice brez teme niso tu; vse kartice na vrsti šteje Flashcards.dueCount)
  for (const r of db
    .prepare(
      `SELECT topic_id, COUNT(*) AS n, SUM(due <= datetime('now')) AS due FROM flashcards
       WHERE student_id = ? AND verified = 1 AND topic_id IS NOT NULL GROUP BY topic_id`,
    )
    .all(sid)) {
    if (!getTopic(r.topic_id)) continue;
    tema(r.topic_id).kartice = { skupaj: r.n, naVrsti: r.due || 0 };
  }
  // 4. pretekle napake
  for (const n of mojeNapake(progress, sid, { vse: true }).napake) tema(n.topicId).napake = { odprte: n.napak, naVrsti: n.naVrsti, zadnja: n.createdAt };

  const out = [...teme.values()].filter((t) => sameSubject(t.subject, subject));
  out.sort((a, b) => (a.topicId < b.topicId ? -1 : a.topicId > b.topicId ? 1 : 0));
  return {
    teme: out,
    povzetek: {
      tem: out.length,
      osvojenih: out.filter((t) => t.pot?.status === "mastered").length,
      sibkih: out.filter((t) => t.vaja?.sibka).length,
      ponavljanjeNaVrsti: out.filter((t) => t.pot?.naVrsti).length,
      karticSTemoNaVrsti: out.reduce((s, t) => s + t.kartice.naVrsti, 0),
      napakNaVrsti: out.filter((t) => t.napake.naVrsti).length,
    },
  };
}
