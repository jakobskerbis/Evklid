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
import { activeLicence, schoolStudents } from "../accounts/schools.js";
import { ageOn, ADULT_AGE } from "../accounts/age.js";

const DAY = 864e5;
const has = (db, name) => !!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?").get(name);
// Časi v tabeli: »LLLL-MM-DD HH:MM:SS« (UTC). Branje sprejme tudi ISO (email_verified_at).
const ms = (s) => {
  const t = String(s).replace(" ", "T");
  return Date.parse(/[zZ]|[+-]\d\d:?\d\d$/.test(t) ? t : `${t}Z`);
};
const sqlTs = (t) => new Date(t).toISOString().slice(0, 19).replace("T", " ");

// Član pilota za meritev (zgodovina članstva, poročilo o učinku): isPilotAccount brez mladoletnih z znanim datumom
// rojstva (pilot samo s polnoletnimi, N-11; pilotMember jim naloge in preizkuse zapre, endMinorPilots konča oznako).
export function clanMeritve(p, now = Date.now(), env = process.env) {
  if (!isPilotAccount(p, now, env)) return false;
  return !(p.birth_date && !(ageOn(p.birth_date, new Date(now)) >= ADULT_AGE));
}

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
    CREATE INDEX IF NOT EXISTS idx_pilot_clanstvo ON pilot_clanstvo(parent_id, od);
    CREATE UNIQUE INDEX IF NOT EXISTS idx_pilot_clanstvo_odprt ON pilot_clanstvo(parent_id) WHERE do IS NULL;`);
  return true;
}

// Začetek članstva (odprt interval), če račun še nima odprtega (en sam odprt na račun: delni enolični indeks).
// at: »LLLL-MM-DD HH:MM:SS« (privzeto zdaj).
export function clanstvoZacetek(db, parentId, at = null) {
  if (!migratePilotClanstvo(db) || parentId == null) return;
  db.prepare("INSERT OR IGNORE INTO pilot_clanstvo (parent_id, od) VALUES (?, COALESCE(?, datetime('now')))").run(parentId, at);
}

// Konec članstva: zapre odprti interval (ob at, privzeto zdaj).
export function clanstvoKonec(db, parentId, at = null) {
  if (!migratePilotClanstvo(db) || parentId == null) return;
  db.prepare("UPDATE pilot_clanstvo SET do = COALESCE(?, datetime('now')) WHERE parent_id = ? AND do IS NULL").run(at, parentId);
}

// Uskladitev s stanjem (clanMeritve ob now): odpre manjkajoče in zapre interval računa, ki ni več član (odstranjen s
// seznama, konec pilota, mladoleten). Prvi zapis računa, ki je bil član že pred to tabelo, začne ob oznaki pilota
// (pilot_at) ali, za člana samo s seznama, ob potrditvi e-naslova (prej član s seznama ni mogel biti), da se okna, ki so
// se odprla pred uvedbo tabele, ne skrajšajo. Vrne { odprti, zaprti }.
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
    const clan = clanMeritve(p, now, env);
    if (clan && !p.odprt) {
      // Na seznamu je bil član od potrditve e-naslova, tudi če je oznako pilota dobil pozneje (»Dodaj«, koda vabila).
      const naSeznamu = emails.includes(String(p.email || "").trim().toLowerCase());
      const kandidati = [ms(p.pilot_at), naSeznamu ? ms(p.email_verified_at) : NaN].filter(Number.isFinite);
      const prej = p.zapis || !kandidati.length ? NaN : Math.min(...kandidati);
      clanstvoZacetek(db, p.id, sqlTs(Number.isFinite(prej) ? Math.min(prej, now) : now));
      odprti++;
    } else if (!clan && p.odprt) {
      clanstvoKonec(db, p.id, sqlTs(now));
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
  const schoolsOf = new Map(); // učenec → šole (po id, kot schoolAccess)
  const vRazreduOd = new Map(); // `učenec|šola` → prva znana pridružitev razredu te šole (ms)
  if (has(db, "school_licences") && has(db, "class_members")) {
    for (const r of db
      .prepare(
        `SELECT DISTINCT m.student_id AS sid FROM class_members m JOIN classes c ON c.id = m.class_id
         WHERE c.kind = 'class' AND m.student_id IN (SELECT value FROM json_each(?))
           AND EXISTS (SELECT 1 FROM school_licences l WHERE l.school_id = c.school_id AND l.plan = 'pilot')`,
      )
      .all(ids))
      inSchool.add(r.sid);
    for (const r of db
      .prepare(
        `SELECT m.student_id AS sid, c.school_id AS sch, MIN(m.joined_at) AS od FROM class_members m JOIN classes c ON c.id = m.class_id
         WHERE c.kind = 'class' AND m.student_id IN (SELECT value FROM json_each(?))
         GROUP BY m.student_id, c.school_id ORDER BY m.student_id, c.school_id`,
      )
      .all(JSON.stringify([...inSchool]))) {
      if (!schoolsOf.has(r.sid)) schoolsOf.set(r.sid, []);
      schoolsOf.get(r.sid).push(r.sch);
      vRazreduOd.set(`${r.sid}|${r.sch}`, ms(r.od));
    }
  }
  // Paket šolskega dostopa učenca na dan (UTC) po pravilu schoolAccess (accounts/schools.js: prva šola po id z veljavno
  // licenco, učenec med prvimi `seats` po pridružitvi), z licencami in vrstnim redom učencev, prebranimi enkrat na šolo
  // oz. šolo in dan (prej schoolAccess za vsak dan vsakega učenca: kvadratno s številom učencev šole). AUDIT-249: šola
  // šteje šele od pridružitve razredu (joined_at), tudi sredi dneva; prej bi poznejši vpis staro okno razglasil za celo.
  // Prejšnjega članstva po izstopu in ponovnem vpisu baza ne hrani, zato ga ne domnevamo.
  const licDay = new Map();
  const ranks = new Map();
  // Vrne [{ plan, od, do }]: šola z manjšim id ima prednost (kot schoolAccess), a šele od svoje pridružitve; do tedaj velja naslednja.
  const solskiPaket = (sid, d) => {
    const out = [];
    let konec = d + DAY;
    const today = new Date(d).toISOString().slice(0, 10);
    for (const sch of schoolsOf.get(sid) || []) {
      const key = `${sch}|${today}`;
      if (!licDay.has(key)) licDay.set(key, activeLicence(db, sch, today));
      const lic = licDay.get(key);
      if (!lic) continue;
      if (!ranks.has(sch)) ranks.set(sch, new Map(schoolStudents(db, sch).map((id, i) => [id, i])));
      const rank = ranks.get(sch).get(sid);
      if (rank === undefined || !(rank < lic.seats)) continue;
      const od = Math.max(d, vRazreduOd.get(`${sid}|${sch}`) ?? NaN);
      if (!(od < konec)) continue; // tedaj še ni bil v razredu te šole
      out.push({ plan: lic.plan, od, do: konec });
      konec = od;
      if (od <= d) break;
    }
    return out;
  };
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
      if (own) {
        for (const [a, b0] of own) {
          const b = Math.min(b0, end);
          if (b > a) iv.push([a, b]); // prazen ali obrnjen (dodan po koncu pilota, od = do) ni vrnitev dostopa
        }
      }
      // Račun brez zapisa (pred tabelo): član ob koncu prvega preizkusa → do konca pilota.
      else if (clanMeritve(parents.get(pid), f, env)) iv.push([-Infinity, end]);
    }
    if (inSchool.has(sid)) {
      // Licence veljajo po dnevih (UTC, activeLicence); po dnevih tudi menjava tipa licence in mesta (schoolAccess).
      for (let d = Math.floor(f / DAY) * DAY; d < closes.getTime(); d += DAY) {
        try {
          for (const x of solskiPaket(sid, d)) if (x.plan === "pilot") iv.push([x.od, x.do]);
        } catch {}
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
    // Okno se je začelo brez članstva: meja je konec zadnjega članstva pred odprtjem. Brez takšnega konca je izstop
    // neznan (časov ne izmišljamo): okno skrajšano šele ob zaprtju.
    const before = iv.filter(([, b]) => b <= opens.getTime()).map(([, b]) => b);
    return { cut: before.length ? Math.max(...before) : close };
  };
}
