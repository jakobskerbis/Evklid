// Zgodovina članstva računa v pilotu (AUDIT-250, j 20. 12. 2026 »Nova majhna tabela članstva«) in pokritost okna za
// drugi preizkus znanja (AUDIT-249). Poročilo o učinku (pilot-ucinek.js impactReport) šteje kot »odpadel« samo člana,
// ki je bil član ves čas okna (odprtje + ODPAD_DAYS); kdor je bil vmes odstranjen, mu je potekla licenca ali pilot, ni
// odpadel (»okno skrajšano ali zaprto zaradi konca članstva«, cutByEnd). Časov ne izmišljamo: brez dokaza o članstvu
// je izstop »neznan« (ni osip, v cutByEnd šele po zaprtju okna).
//
// Tabela hrani samo številko računa ter začetek in konec članstva (UTC, »LLLL-MM-DD HH:MM:SS« kot datetime('now')), brez
// e-naslova; izbriše se z računom (ON DELETE CASCADE, PRAGMA foreign_keys = ON v db.js). Začetek: skrbnikov »Dodaj«
// (pilot-naloge.js), porabljena koda vabila (accounts/poti-prijava.js); konec: endAccountPilot (»Odstrani«, umaknjena
// koda, mladoletni). Ob zagonu in vsakih 30 min (accounts/meje-racuna.js purgePilotKv) uskladiClanstvo popravi tudi
// spremembe brez dogodka (seznam EVKLID_PILOT_EMAILS, konec pilota); natančnost je tam 30 min.
import { isPilotAccount, pilotEndMs, emailList } from "../accounts/pilot-meja.js";
import { schoolAccess } from "../accounts/schools.js";

const DAY = 864e5;
const has = (db, name) => !!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?").get(name);
const ms = (s) => Date.parse(`${String(s).replace(" ", "T")}Z`);

// Ustvari tabelo, ko obstajajo računi (parents). Vrne true, ko je tabela na voljo.
export function migratePilotClanstvo(db) {
  if (has(db, "pilot_clanstvo")) return true;
  if (!has(db, "parents")) return false;
  db.exec(`CREATE TABLE IF NOT EXISTS pilot_clanstvo (
      id INTEGER PRIMARY KEY,
      parent_id INTEGER NOT NULL REFERENCES parents(id) ON DELETE CASCADE,
      od TEXT NOT NULL,
      do TEXT
    );
    CREATE INDEX IF NOT EXISTS idx_pilot_clanstvo ON pilot_clanstvo(parent_id, od);`);
  return true;
}

// Začetek članstva (odprt interval), če račun še nima odprtega. at: »LLLL-MM-DD HH:MM:SS« (privzeto zdaj).
export function clanstvoZacetek(db, parentId, at = null) {
  if (!migratePilotClanstvo(db) || parentId == null) return;
  if (db.prepare("SELECT 1 FROM pilot_clanstvo WHERE parent_id = ? AND do IS NULL").get(parentId)) return;
  db.prepare("INSERT INTO pilot_clanstvo (parent_id, od) VALUES (?, COALESCE(?, datetime('now')))").run(parentId, at);
}

// Konec članstva: zapre odprti interval (zdaj).
export function clanstvoKonec(db, parentId) {
  if (!migratePilotClanstvo(db) || parentId == null) return;
  db.prepare("UPDATE pilot_clanstvo SET do = datetime('now') WHERE parent_id = ? AND do IS NULL").run(parentId);
}

// Uskladitev s stanjem (isPilotAccount zdaj): odpre manjkajoče (prvič od pilot_at, sicer zdaj) in zapre interval računa,
// ki ni več član (odstranjen s seznama, konec pilota). Vrne { odprti, zaprti }.
export function uskladiClanstvo(db, now = Date.now(), env = process.env) {
  if (!migratePilotClanstvo(db)) return { odprti: 0, zaprti: 0 };
  const emails = emailList(env.EVKLID_PILOT_EMAILS);
  const rows = db
    .prepare(
      `SELECT p.*, EXISTS (SELECT 1 FROM pilot_clanstvo c WHERE c.parent_id = p.id AND c.do IS NULL) AS odprt,
         EXISTS (SELECT 1 FROM pilot_clanstvo c WHERE c.parent_id = p.id) AS zapis
       FROM parents p
       WHERE p.pilot_at IS NOT NULL OR EXISTS (SELECT 1 FROM pilot_clanstvo c WHERE c.parent_id = p.id AND c.do IS NULL)
         OR lower(trim(p.email)) IN (SELECT value FROM json_each(?))`,
    )
    .all(JSON.stringify(emails));
  let odprti = 0;
  let zaprti = 0;
  for (const p of rows) {
    const clan = isPilotAccount(p, now, env);
    if (clan && !p.odprt) {
      // Prvi zapis računa, ki je član že od prej (pred to tabelo): od oznake pilota, če je; sicer od zdaj.
      clanstvoZacetek(db, p.id, !p.zapis && p.pilot_at ? p.pilot_at : null);
      odprti++;
    } else if (!clan && p.odprt) {
      clanstvoKonec(db, p.id);
      zaprti++;
    }
  }
  return { odprti, zaprti };
}

// Pokritost okna za vse učence poročila naenkrat (brez poizvedbe na udeleženca za račune; šolske licence samo za učence
// v razredih šol, ki so kdaj imele pilotno licenco). Vrne fn(studentId, finished, opens, closes) → null (član celo
// okno, polodprt interval [odprtje, zaprtje)), { cut: ms } (konec dostopa; zaprtje, če se je dostop pred zaprtjem vrnil)
// ali { unknown: true } (brez dokaza o članstvu).
export function pokritostOkna(db, studentIds, env = process.env) {
  const end = pilotEndMs(env);
  const ids = JSON.stringify([...new Set(studentIds)]);
  const accounts = has(db, "parents");
  const parentOf = new Map();
  const parents = new Map();
  const spans = new Map(); // parent_id → [[od, do]]
  if (accounts) {
    for (const r of db.prepare("SELECT s.id AS sid, p.* FROM students s JOIN parents p ON p.id = s.parent_id WHERE s.id IN (SELECT value FROM json_each(?))").all(ids)) {
      parentOf.set(r.sid, r.id);
      parents.set(r.id, r);
    }
    if (migratePilotClanstvo(db)) {
      for (const r of db.prepare("SELECT parent_id, od, do FROM pilot_clanstvo ORDER BY od").all()) {
        if (!parents.has(r.parent_id)) continue;
        if (!spans.has(r.parent_id)) spans.set(r.parent_id, []);
        spans.get(r.parent_id).push([ms(r.od), r.do ? ms(r.do) : Infinity]);
      }
    }
  }
  const inSchool = new Set();
  if (has(db, "school_licences") && has(db, "class_members")) {
    for (const r of db
      .prepare(
        `SELECT DISTINCT m.student_id AS sid FROM class_members m JOIN classes c ON c.id = m.class_id
         WHERE c.kind = 'class' AND m.student_id IN (SELECT value FROM json_each(?))
           AND EXISTS (SELECT 1 FROM school_licences l WHERE l.school_id = c.school_id AND l.plan = 'pilot')`,
      )
      .all(ids))
      inSchool.add(r.sid);
  }
  const allOn = env.EVKLID_PILOT_VSI === "1" && env.NODE_ENV !== "production";
  return (sid, finished, opens, closes) => {
    const f = finished.getTime();
    const iv = [];
    const pid = parentOf.get(sid);
    if (allOn || (pid == null && !inSchool.has(sid))) {
      // Profil brez računa in šole (računi izklopljeni ali EVKLID_PILOT_VSI na lastnem računalniku): član do konca pilota.
      iv.push([-Infinity, end]);
    } else if (pid != null) {
      const own = spans.get(pid);
      if (own) for (const [a, b] of own) iv.push([a, Math.min(b, end)]);
      // Račun brez zapisa (pred tabelo): član ob koncu prvega preizkusa → do konca pilota.
      else if (isPilotAccount(parents.get(pid), f, env)) iv.push([-Infinity, end]);
    }
    if (inSchool.has(sid)) {
      // Licence veljajo po dnevih (UTC, activeLicence); po dnevih tudi menjava tipa licence in mesta (schoolAccess).
      for (let d = Math.floor(f / DAY) * DAY; d < closes.getTime(); d += DAY) {
        let a = null;
        try {
          a = schoolAccess(db, sid, new Date(d));
        } catch {}
        if (a?.plan === "pilot") iv.push([d, d + DAY]);
      }
    }
    if (!iv.length) return { unknown: true };
    iv.sort((x, y) => x[0] - y[0]);
    // Prvi trenutek v oknu brez članstva.
    let cur = opens.getTime();
    for (const [a, b] of iv) if (a <= cur && b > cur) cur = b;
    const close = closes.getTime();
    if (cur >= close) return null;
    // Dostop se je pred zaprtjem vrnil (prekinjena licenca, ponovna vključitev): okno ni celo, a do zaprtja »čaka«.
    if (iv.some(([a, b]) => a < close && b > cur)) return { cut: close };
    if (cur > opens.getTime()) return { cut: cur };
    // Okno se je začelo brez članstva: meja je konec zadnjega članstva pred odprtjem (prej ni bil, a je preizkus rešil).
    const before = iv.filter(([, b]) => b <= opens.getTime()).map(([, b]) => b);
    return { cut: before.length ? Math.max(...before) : opens.getTime() };
  };
}
