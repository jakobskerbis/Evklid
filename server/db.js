// Shramba (SQLite, vgrajen v Node 22).
import "./env.js";
import { BRAND, LEGACY } from "./brand.js";
import fs from "node:fs";
import path from "node:path";
import { DatabaseSync } from "node:sqlite";
import { DEFAULT_SETTINGS, normalizeSettings, mergeSettings, normalizeWeaknessList } from "./accounts/settings.js";
import { privzetiCilj, samodejniDatum, datumCilja } from "../public/goal-data.js";
import { Flashcards, preracunajKljuceKartic } from "./instruktor/flashcards.js";
import { seal, unseal, sealJson, unsealJson, UNREADABLE, sealFlag, openFlag, sealPregled } from "./varnost/crypto-polje.js";
import { migratePriprava } from "./priprava/shema.js";
import { transakcija } from "./jedro/transakcija.js";

// Šibke točke: kako dolgo hranimo dnevne vsote (skill_results) in oznake »že šteto« (skill_seen).
export const SKILL_KEEP_DAYS = 365;

// Baza ima ime aplikacije (data/<ime>.db). Ob prvem zagonu po preimenovanju prepišemo najnovejšo
// bazo s prejšnjim imenom (brand.json → legacy) v novo (VACUUM INTO zajame tudi neshranjeni WAL).
// Stara datoteka ostane kot varnostna kopija in za morebitno vrnitev na prejšnjo različico.
export function migrateLegacyDb(file) {
  if (file === ":memory:" || path.basename(file) !== `${BRAND.slug}.db` || fs.existsSync(file)) return false;
  const old = LEGACY.map((l) => path.join(path.dirname(file), `${l.slug}.db`)).find((f) => fs.existsSync(f));
  if (!old) return false;
  const src = new DatabaseSync(old);
  try {
    src.exec(`VACUUM INTO '${file.replace(/'/g, "''")}'`);
  } finally {
    src.close();
  }
  return true;
}

export function openDb(file = process.env.EVKLID_DB || `data/${BRAND.slug}.db`) {
  if (file !== ":memory:") fs.mkdirSync(path.dirname(file), { recursive: true });
  migrateLegacyDb(file);
  const db = new DatabaseSync(file);
  db.exec(`
    -- D6: pisanje drugega procesa (npr. skripta v lupini Renderja) zaklene bazo za kratek čas. Brez čakanja (privzeto 0)
    -- strežnik takoj vrže »database is locked« (500, izgubljen odgovor); tako počaka največ 2 s (ves strežnik, ker je
    -- DatabaseSync sinhron).
    -- Prvo, da velja tudi za WAL in migracije ob zagonu.
    PRAGMA busy_timeout = 2000;
    PRAGMA journal_mode = WAL;
    PRAGMA foreign_keys = ON;
    CREATE TABLE IF NOT EXISTS students (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL,
      settings TEXT NOT NULL,
      manual_weaknesses TEXT NOT NULL DEFAULT '[]',
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE TABLE IF NOT EXISTS conversations (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      title TEXT NOT NULL DEFAULT 'Nov pogovor',
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      updated_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE TABLE IF NOT EXISTS messages (
      id INTEGER PRIMARY KEY,
      conversation_id INTEGER NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
      role TEXT NOT NULL CHECK (role IN ('user','assistant')),
      api_content TEXT NOT NULL,   -- vsebina, kot gre v API (JSON)
      display_text TEXT NOT NULL,  -- besedilo za prikaz (brez META)
      has_image INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE TABLE IF NOT EXISTS events (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      conversation_id INTEGER REFERENCES conversations(id) ON DELETE CASCADE, -- NULL pri vajah
      message_id INTEGER REFERENCES messages(id) ON DELETE SET NULL,
      subject TEXT,
      topic TEXT,
      error INTEGER NOT NULL DEFAULT 0,
      mode TEXT,
      flag TEXT NOT NULL DEFAULT 'none',
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      topic_id TEXT                              -- tema učne poti (šibke točke, server/napredek/weaknesses.js)
    );
    -- Stanje učenca pri posamezni temi učne poti
    CREATE TABLE IF NOT EXISTS topic_state (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      topic_id TEXT NOT NULL,
      level INTEGER NOT NULL DEFAULT 1,          -- težavnost 1–3
      streak INTEGER NOT NULL DEFAULT 0,         -- zaporedni pravilni odgovori
      wrong_streak INTEGER NOT NULL DEFAULT 0,   -- zaporedni napačni odgovori na trenutni ravni
      status TEXT NOT NULL DEFAULT 'new',        -- new | learning | mastered
      source TEXT,                               -- practice | chat | placement
      mastered_at TEXT,
      review_stage INTEGER NOT NULL DEFAULT 0,   -- 0..4 (1, 3, 7, 21 dni)
      review_due TEXT,
      seen_example INTEGER NOT NULL DEFAULT 0,
      updated_at TEXT NOT NULL DEFAULT (datetime('now')),
      PRIMARY KEY (student_id, topic_id)
    );
    -- Naloge iz generatorja (odgovor ostane na strežniku)
    CREATE TABLE IF NOT EXISTS tasks (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      topic_id TEXT NOT NULL,
      mode TEXT NOT NULL DEFAULT 'practice',     -- practice | review | placement
      session_id TEXT,                           -- skupina nalog (preizkus, ponavljanje)
      level INTEGER NOT NULL,
      payload TEXT NOT NULL,
      attempts INTEGER NOT NULL DEFAULT 0,
      hint_used INTEGER NOT NULL DEFAULT 0,
      solved INTEGER NOT NULL DEFAULT 0,
      first_try_correct INTEGER,
      last_answer TEXT,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_tasks_topic ON tasks(student_id, topic_id, id);
    CREATE TABLE IF NOT EXISTS xp_events (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      amount INTEGER NOT NULL,
      reason TEXT NOT NULL,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_xp ON xp_events(student_id, created_at);
    -- Poraba AI (žetoni in strošek)
    CREATE TABLE IF NOT EXISTS usage (
      id INTEGER PRIMARY KEY,
      student_id INTEGER REFERENCES students(id) ON DELETE SET NULL,
      model TEXT NOT NULL,
      kind TEXT NOT NULL DEFAULT 'chat',
      input_tokens INTEGER NOT NULL DEFAULT 0,
      output_tokens INTEGER NOT NULL DEFAULT 0,
      cache_read_tokens INTEGER NOT NULL DEFAULT 0,
      cache_write_tokens INTEGER NOT NULL DEFAULT 0,
      cost_usd REAL NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_usage ON usage(created_at);
    -- Ponovna uporaba odgovorov na enaka prva vprašanja (brez slike)
    CREATE TABLE IF NOT EXISTS answer_cache (
      key TEXT PRIMARY KEY,
      text TEXT NOT NULL,
      hits INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    -- Seje vaj (ponavljanje, preizkus, dnevni trening, priprava na test, vaja sklopa).
    -- Naloge se ustvarijo sproti po načrtu, da se težavnost lahko prilagaja.
    CREATE TABLE IF NOT EXISTS sessions (
      id TEXT PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      kind TEXT NOT NULL,                        -- review | placement | daily | test | unit
      params TEXT NOT NULL DEFAULT '{}',
      plan TEXT NOT NULL,                        -- [{topic, mode, level?}]
      finished INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_sessions ON sessions(student_id, kind, finished);
    -- Načrt priprave na test: tabela priprave (server/priprava/shema.js; nekdanja test_plans se tam preseli)
    -- Odgovori na naloge, rešene brez povezave (da se ista naloga ne prešteje dvakrat)
    CREATE TABLE IF NOT EXISTS offline_results (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      topic_id TEXT NOT NULL,
      seed INTEGER NOT NULL,
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      PRIMARY KEY (student_id, topic_id, seed)
    );
    -- Naloge, ki jih je strežnik izdal v paketu brez povezave (offline-pack): sinhronizacija sprejme samo te
    CREATE TABLE IF NOT EXISTS offline_issued (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      topic_id TEXT NOT NULL,
      seed INTEGER NOT NULL,
      level INTEGER NOT NULL,
      year INTEGER,
      generator TEXT,
      odtis TEXT,
      lang TEXT,
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      PRIMARY KEY (student_id, topic_id, seed)
    );
    -- Izdani paketi brez povezave (zadnji dan): omejitev izdaje na profil
    CREATE TABLE IF NOT EXISTS offline_packs (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_offline_packs ON offline_packs(student_id, created_at);
    -- Kartice za ponavljanje (od inštruktorja ali lastne), ponavljanje z razmiki
    CREATE TABLE IF NOT EXISTS flashcards (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      conversation_id INTEGER REFERENCES conversations(id) ON DELETE SET NULL,
      topic_id TEXT,                             -- tema učne poti (če je pogovor o njej)
      subject TEXT,
      topic TEXT,                                -- ime teme iz META
      front TEXT NOT NULL,                       -- vprašanje
      back TEXT NOT NULL,                        -- odgovor
      norm TEXT NOT NULL,                        -- vprašanje za iskanje podvojenih
      source TEXT NOT NULL DEFAULT 'tutor',      -- tutor | own | zapiski | zvezek
      box INTEGER NOT NULL DEFAULT 0,            -- 0 = novo ali pozabljeno, 1..6 = škatle (1, 3, 7, 16, 35, 90 dni)
      due TEXT NOT NULL DEFAULT (datetime('now')),
      reviews INTEGER NOT NULL DEFAULT 0,
      lapses INTEGER NOT NULL DEFAULT 0,
      last_review TEXT,
      created_at TEXT NOT NULL DEFAULT (datetime('now')),
      UNIQUE (student_id, norm)
    );
    CREATE INDEX IF NOT EXISTS idx_cards_due ON flashcards(student_id, due);
    -- Učenčevi zapiski (server/orodja/zapiski.js): naslov in prepis rokopisa šifrirana kot pogovori; prepisa tiskanih strani
    -- ne shranimo (prepis NULL), slik nikoli. Kartice iz zapiskov so v flashcards (zapisek_id, izbris skupaj).
    CREATE TABLE IF NOT EXISTS zapiski (
      id INTEGER PRIMARY KEY,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      naslov TEXT NOT NULL,
      teme TEXT NOT NULL DEFAULT '[]',           -- id-ji tem učne poti (JSON)
      prepis TEXT,                               -- rokopis in vpisano besedilo; NULL pri tiskanih straneh
      vrsta TEXT NOT NULL,                       -- rokopis | tiskano | besedilo
      strani INTEGER NOT NULL DEFAULT 0,         -- prebrane fotografije
      vsebina_hash TEXT,                         -- ista vsebina dvakrat: shranjeni rezultat brez novega klica
      ai_off INTEGER NOT NULL DEFAULT 0,         -- 1 = shranjen brez kartic (meja AI); ob ponovni oddaji poskusi znova
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_zapiski_student ON zapiski(student_id, id);
    -- Ista vsebina pri istem učencu samo enkrat (tudi ob hkratnih zahtevkih).
    CREATE UNIQUE INDEX IF NOT EXISTS idx_zapiski_hash ON zapiski(student_id, vsebina_hash);
    -- Porabljene strani zapiskov v mesecu (meja strani po paketih: fotografija ali prilepljeno besedilo). Izbris zapiska
    -- strani ne vrne. Izbris profila tudi ne: vrstica ostane z računom (student_id NULL, parent_id) in šteje v mejo
    -- drugih profilov računa ta mesec, kot poraba AI (server/poraba/usage.js orphanSpent); ob izbrisu računa se izbriše.
    CREATE TABLE IF NOT EXISTS zapiski_strani (
      student_id INTEGER REFERENCES students(id) ON DELETE SET NULL,
      parent_id INTEGER,
      mesec TEXT NOT NULL,
      strani INTEGER NOT NULL DEFAULT 0,
      branja INTEGER NOT NULL DEFAULT 0,         -- prebrane fotografije, ki še niso v zapisku (stran je že porabljena)
      UNIQUE (student_id, mesec)
    );
    -- Šibke točke iz iger, učbenika, pol, kartic in kviza (server/napredek/weaknesses.js): samo dnevne vsote po temi,
    -- brez odgovorov in časov posameznih nalog. Klepet in Vadnica sta v events.
    CREATE TABLE IF NOT EXISTS skill_results (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      day TEXT NOT NULL,                         -- YYYY-MM-DD (UTC)
      source TEXT NOT NULL,                      -- game | lesson | paper | cards | kviz
      key TEXT NOT NULL,                         -- id teme ali »~ime« (tema, ki je ni bilo mogoče preslikati)
      topic_id TEXT,
      subject TEXT,
      topic TEXT,
      n INTEGER NOT NULL DEFAULT 0,
      wrong INTEGER NOT NULL DEFAULT 0,
      last_at TEXT NOT NULL DEFAULT (datetime('now')),
      PRIMARY KEY (student_id, day, source, key)
    );
    CREATE INDEX IF NOT EXISTS idx_skill_results_day ON skill_results(day);
    -- Kar je za šibke točke že šteto (vprašanje lekcije na dan, del pole enkrat).
    CREATE TABLE IF NOT EXISTS skill_seen (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      item TEXT NOT NULL,
      created_at TEXT NOT NULL DEFAULT (date('now')), -- samo dan (brez ure)
      PRIMARY KEY (student_id, item)
    );
    CREATE INDEX IF NOT EXISTS idx_msg_conv ON messages(conversation_id, id);
    CREATE INDEX IF NOT EXISTS idx_events_student ON events(student_id, created_at);
    -- Sprotni povzetek starejšega dela dolgega pogovora (server/instruktor/povzetek.js), šifriran; upto = število
    -- sporočil, ki jih povzetek pokrije. Izbriše se s pogovorom.
    CREATE TABLE IF NOT EXISTS conversation_summaries (
      conversation_id INTEGER PRIMARY KEY REFERENCES conversations(id) ON DELETE CASCADE,
      text TEXT NOT NULL,
      upto INTEGER NOT NULL,
      updated_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
  `);
  // Vprašanja inštruktorju na dan (dnevne meje): ostanejo šteta tudi po izbrisu pogovora ali prekinjenem odgovoru.
  // Rezervacije klicev AI v teku (server/poraba/usage.js hold, pregled #462 S4): ob ponovnem zagonu med klicem bi se strošek
  // sicer ne zapisal; ob zagonu se ostanek zapiše kot poraba (zgornja meja, recoverHolds).
  db.exec(`CREATE TABLE IF NOT EXISTS ai_holds (
      id INTEGER PRIMARY KEY,
      student_id INTEGER,
      usd REAL NOT NULL,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );`);
  // Knjiga porabe AI šole ob zapisu (pregled #462 H7): poraba, ki je šla pod mejo šole, ostane v šoli tudi, ko učenec
  // razred zapusti ali kupi osebni paket. Začetek knjige (kv) loči starejšo porabo, ki se šteje po članstvu.
  const hadSchoolUse = !!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'ai_school_use'").get();
  db.exec(`CREATE TABLE IF NOT EXISTS ai_school_use (
      id INTEGER PRIMARY KEY,
      school_id INTEGER NOT NULL,
      student_id INTEGER,
      usd REAL NOT NULL,
      created_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
    CREATE INDEX IF NOT EXISTS idx_school_use ON ai_school_use(school_id, created_at);
    CREATE TABLE IF NOT EXISTS kv (key TEXT PRIMARY KEY, value TEXT NOT NULL);`);
  if (!hadSchoolUse) db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES ('ai_school_ledger_start', datetime('now'))").run();
  // Izbrisan profil (docs/izbris-izvoz.md, najdba 2): poraba ostane šoli, brez id profila (id dobi lahko nov profil).
  // Ob zagonu še za profile, izbrisane pred sprožilcem (brez takih vrstic ne zapiše nič).
  db.exec(`CREATE TRIGGER IF NOT EXISTS ai_school_use_student_delete AFTER DELETE ON students BEGIN
      UPDATE ai_school_use SET student_id = NULL WHERE student_id = OLD.id;
    END;
    UPDATE ai_school_use SET student_id = NULL WHERE student_id IS NOT NULL AND student_id NOT IN (SELECT id FROM students);
    -- Dnevni števec varnostnih pregledov profila (server/instruktor/nujno.js, varnost_<dan>_<id>; najdba 5): nov profil z istim id
    -- ga ne podeduje.
    CREATE TRIGGER IF NOT EXISTS kv_student_delete AFTER DELETE ON students BEGIN
      DELETE FROM kv WHERE key GLOB 'varnost_[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]_' || OLD.id;
    END;`);
  // Migracija: nova tabela dobi današnja vprašanja iz obstoječih pogovorov, da se števec ob posodobitvi ne ponastavi.
  const hadQuestionLog = !!db.prepare("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'question_log'").get();
  db.exec(`CREATE TABLE IF NOT EXISTS question_log (
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      day TEXT NOT NULL,
      n INTEGER NOT NULL DEFAULT 0,
      PRIMARY KEY (student_id, day)
    );`);
  if (!hadQuestionLog) {
    db.exec(`INSERT OR IGNORE INTO question_log (student_id, day, n)
      SELECT c.student_id, date('now'), COUNT(*) FROM messages m JOIN conversations c ON c.id = m.conversation_id
      WHERE m.role = 'user' AND date(m.created_at) = date('now') GROUP BY c.student_id`);
  }
  // Lastnik računa ob zapisu porabe (j 2026-11-06, trda meja AI): poraba izbrisanega profila (student_id NULL) ostane
  // šteta za račun, da izbris in nov profil ne obideta meje paketa. Ob izbrisu računa se odklopi (accounts/schema.js).
  const usageCols = db.prepare("PRAGMA table_info(usage)").all().map((c) => c.name);
  if (!usageCols.includes("parent_id")) {
    db.exec("ALTER TABLE usage ADD COLUMN parent_id INTEGER");
    if (studentParentCol(db)) db.exec("UPDATE usage SET parent_id = (SELECT parent_id FROM students WHERE students.id = usage.student_id) WHERE student_id IS NOT NULL");
  }
  db.exec("CREATE INDEX IF NOT EXISTS idx_usage_parent ON usage(parent_id, created_at)");
  // Migracije za starejše baze
  const studentCols = db.prepare("PRAGMA table_info(students)").all().map((c) => c.name);
  // Kdaj je učenec nazadnje spremenil šolo ali letnik (za predlog prehoda na začetku šolskega leta).
  if (!studentCols.includes("level_changed_at")) db.exec("ALTER TABLE students ADD COLUMN level_changed_at TEXT");
  // Od kod je profil prišel (server/pilot/rast.js): kratka oznaka iz povezave, »priporocilo« ali »razred«; brez piškotkov in IP.
  if (!studentCols.includes("vir")) db.exec("ALTER TABLE students ADD COLUMN vir TEXT");
  // Čas prvega odgovora na nalogo (N-09, samostojnost v pilotu: ali je učenec med izdajo naloge in prvim odgovorom
  // vprašal inštruktorja). Starejše naloge ga nimajo in v meritvi ne štejejo.
  const taskCols = db.prepare("PRAGMA table_info(tasks)").all().map((c) => c.name);
  if (!taskCols.includes("answered_at")) db.exec("ALTER TABLE tasks ADD COLUMN answered_at TEXT");
  if (!taskCols.includes("answer_order")) db.exec("ALTER TABLE tasks ADD COLUMN answer_order INTEGER");
  db.exec("CREATE INDEX IF NOT EXISTS idx_tasks_answer_order ON tasks(answer_order) WHERE answer_order IS NOT NULL");
  // Začetni test predznanja teme: koliko stopenj (0–3) je učenec rešil zapored od lažje proti težji.
  const stateCols = db.prepare("PRAGMA table_info(topic_state)").all().map((c) => c.name);
  if (!stateCols.includes("pretest")) db.exec("ALTER TABLE topic_state ADD COLUMN pretest INTEGER");
  // Zaporedni napačni odgovori na trenutni ravni teme (raven se zniža šele po dveh, RULES.levelDownStreak).
  if (!stateCols.includes("wrong_streak")) db.exec("ALTER TABLE topic_state ADD COLUMN wrong_streak INTEGER NOT NULL DEFAULT 0");
  const convCols = db.prepare("PRAGMA table_info(conversations)").all().map((c) => c.name);
  // Razred ob izdaji paketa brez povezave: sinhronizacija nalogo iz semena ustvari z istim razredom (tek-mladi-*).
  const issuedCols = db.prepare("PRAGMA table_info(offline_issued)").all().map((c) => c.name);
  if (!issuedCols.includes("year")) db.exec("ALTER TABLE offline_issued ADD COLUMN year INTEGER");
  // Generator in odtis izdane naloge (AUDIT-263, server/practice/odtis.js); NULL = paket, izdan pred tem.
  if (!issuedCols.includes("generator")) db.exec("ALTER TABLE offline_issued ADD COLUMN generator TEXT");
  if (!issuedCols.includes("odtis")) db.exec("ALTER TABLE offline_issued ADD COLUMN odtis TEXT");
  // Jezik izdane naloge (AUDIT-406): vejica in pika v odgovoru pomenita, kar sta ob izdaji; NULL = paket, izdan pred tem.
  if (!issuedCols.includes("lang")) db.exec("ALTER TABLE offline_issued ADD COLUMN lang TEXT");
  if (!convCols.includes("path_topic")) db.exec("ALTER TABLE conversations ADD COLUMN path_topic TEXT");
  if (!convCols.includes("deep")) db.exec("ALTER TABLE conversations ADD COLUMN deep INTEGER NOT NULL DEFAULT 0");
  // Način (A/B), s katerim je inštruktor nazadnje odgovoril v tem pogovoru: ob zamenjavi v glavi dobi opombo (server/instruktor/nacin.js).
  if (!convCols.includes("solving_mode")) db.exec("ALTER TABLE conversations ADD COLUMN solving_mode TEXT");
  // Trojno preverjanje (server/instruktor/verify.js): shranjen odgovor in kartica sta vidna šele, ko sta preverjena.
  // Stari shranjeni odgovori niso bili preverjeni, zato ostanejo skriti (privzeto 0); stare kartice ostanejo.
  const cacheCols = db.prepare("PRAGMA table_info(answer_cache)").all().map((c) => c.name);
  if (!cacheCols.includes("verified")) db.exec("ALTER TABLE answer_cache ADD COLUMN verified INTEGER NOT NULL DEFAULT 0");
  // Enkrat: shranjeni odgovori izpred #484 lahko nosijo zanimanja, cilj, urnik, rezultate ali ime (brez strešic,
  // v drugi pisavi) drugega otroka. Izbrišemo jih; odgovori nastanejo znova.
  if (db.prepare("INSERT OR IGNORE INTO kv (key, value) VALUES ('answer_cache_personal_purge', datetime('now'))").run().changes) {
    db.exec("DELETE FROM answer_cache");
  }
  const cardCols = db.prepare("PRAGMA table_info(flashcards)").all().map((c) => c.name);
  if (!cardCols.includes("verified")) db.exec("ALTER TABLE flashcards ADD COLUMN verified INTEGER NOT NULL DEFAULT 1");
  // Kartice iz zapiskov (server/orodja/zapiski.js): zapisek (izbris zapiska izbriše tudi kartice) in oznaka preverjeno (1) / nepreverjeno (0).
  if (!cardCols.includes("zapisek_id")) db.exec("ALTER TABLE flashcards ADD COLUMN zapisek_id INTEGER REFERENCES zapiski(id) ON DELETE CASCADE");
  if (!cardCols.includes("checked")) db.exec("ALTER TABLE flashcards ADD COLUMN checked INTEGER");
  transakcija(db, () => preracunajKljuceKartic(db));
  // Starejše baze: events.conversation_id je bil NOT NULL, vaje (brez pogovora) pa zapisujejo NULL.
  const convIdCol = db.prepare("PRAGMA table_info(events)").all().find((c) => c.name === "conversation_id");
  if (convIdCol?.notnull) {
    // V transakciji z ROLLBACK ob napaki: pri golem BEGIN … COMMIT v enem exec bi napaka sredi pustila transakcijo odprto.
    transakcija(db, () => db.exec(`
      CREATE TABLE events_new (
        id INTEGER PRIMARY KEY,
        student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
        conversation_id INTEGER REFERENCES conversations(id) ON DELETE CASCADE,
        message_id INTEGER REFERENCES messages(id) ON DELETE SET NULL,
        subject TEXT,
        topic TEXT,
        error INTEGER NOT NULL DEFAULT 0,
        mode TEXT,
        flag TEXT NOT NULL DEFAULT 'none',
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );
      INSERT INTO events_new (id, student_id, conversation_id, message_id, subject, topic, error, mode, flag, created_at)
        SELECT id, student_id, conversation_id, message_id, subject, topic, error, mode, flag, created_at FROM events;
      DROP TABLE events;
      ALTER TABLE events_new RENAME TO events;
      CREATE INDEX IF NOT EXISTS idx_events_student ON events(student_id, created_at);
    `), { takoj: false });
  }
  // Tema učne poti pri dogodku (šibke točke iz vseh virov pod istim ključem, server/napredek/weaknesses.js).
  const eventCols = db.prepare("PRAGMA table_info(events)").all().map((c) => c.name);
  if (!eventCols.includes("topic_id")) db.exec("ALTER TABLE events ADD COLUMN topic_id TEXT");
  // Pregled oznake (server/instruktor/stiska-obvestilo.js): šifriran JSON ob vsaki oznaki razen »none« (vrsta okna ob stiski, pregledano_ob).
  if (!eventCols.includes("pregled")) db.exec("ALTER TABLE events ADD COLUMN pregled TEXT");
  // Starejše oznake (pred stolpcem pregled) dobijo prazen pregled, kot ga dobi vsaka nova oznaka razen »none«, da se iz
  // baze po prisotnosti pregleda ne vidi, katera stara oznaka je stiska (pregled #856).
  {
    const brez = db.prepare("SELECT id FROM events WHERE pregled IS NULL AND flag IS NOT NULL AND flag <> 'none'").all();
    if (brez.length) {
      const upd = db.prepare("UPDATE events SET pregled = ? WHERE id = ?");
      transakcija(db, () => { for (const r of brez) upd.run(sealPregled({}), r.id); }, { takoj: false });
    }
  }
  // Rok hrambe dnevnih vsot za šibke točke.
  db.prepare("DELETE FROM skill_results WHERE day < date('now', ?)").run(`-${SKILL_KEEP_DAYS} days`);
  db.prepare("DELETE FROM skill_seen WHERE created_at < date('now', ?)").run(`-${SKILL_KEEP_DAYS} days`);
  // D1 (hitrost, j 13. 11.): indeksi za poizvedbe po profilu, ki so brez njih brale celo tabelo ali ves mesec porabe
  // (meritev 13. 11.: docs/meritve). Po vseh migracijah, ker obnova tabele events zgoraj ohrani samo idx_events_student.
  db.exec(`
    CREATE INDEX IF NOT EXISTS idx_conv_student ON conversations(student_id, updated_at);
    CREATE INDEX IF NOT EXISTS idx_usage_student ON usage(student_id, created_at);
    CREATE INDEX IF NOT EXISTS idx_tasks_session ON tasks(session_id);
    CREATE INDEX IF NOT EXISTS idx_events_conv ON events(conversation_id, id);
  `);
  // D7 (hitrost, j 14. 11.): poraba AI vseh učencev po dnevih (UTC), da skupna vsota za danes in za ta mesec ni
  // seštevanje celega meseca vrstic usage ob vsakem sporočilu (pri 1 M vrsticah ~0,3 s na vsoto, ~11 vsot na
  // sporočilo). Vsoto vzdržujejo sprožilci ob vsakem vpisu, spremembi in brisanju iz usage (tudi iz drugega procesa),
  // zato je enaka SUM(cost_usd) nad istimi vrsticami. Pozor: INSERT OR REPLACE / REPLACE INTO v usage bi vsoto
  // podvojil (zamenjana vrstica ne sproži brisanja); tega v kodi ni. Če tabela ali kateri od sprožilcev manjka (prvi
  // zagon, ročni poseg), se vse ustvari znova in napolni iz obstoječe porabe, v eni transakciji.
  const dnevnoCelo = () =>
    db.prepare("SELECT COUNT(*) AS n FROM sqlite_master WHERE name IN ('usage_dnevno', 'usage_dnevno_ins', 'usage_dnevno_del', 'usage_dnevno_upd')").get().n === 4;
  if (!dnevnoCelo()) {
    db.exec("BEGIN IMMEDIATE");
    try {
      if (!dnevnoCelo()) {
        db.exec(`
          CREATE TABLE IF NOT EXISTS usage_dnevno (dan TEXT PRIMARY KEY, usd REAL NOT NULL DEFAULT 0);
          CREATE TRIGGER IF NOT EXISTS usage_dnevno_ins AFTER INSERT ON usage BEGIN
            INSERT INTO usage_dnevno (dan, usd) VALUES (substr(NEW.created_at, 1, 10), NEW.cost_usd)
              ON CONFLICT(dan) DO UPDATE SET usd = usd + excluded.usd;
          END;
          CREATE TRIGGER IF NOT EXISTS usage_dnevno_del AFTER DELETE ON usage BEGIN
            UPDATE usage_dnevno SET usd = usd - OLD.cost_usd WHERE dan = substr(OLD.created_at, 1, 10);
          END;
          CREATE TRIGGER IF NOT EXISTS usage_dnevno_upd AFTER UPDATE OF cost_usd, created_at ON usage BEGIN
            UPDATE usage_dnevno SET usd = usd - OLD.cost_usd WHERE dan = substr(OLD.created_at, 1, 10);
            INSERT INTO usage_dnevno (dan, usd) VALUES (substr(NEW.created_at, 1, 10), NEW.cost_usd)
              ON CONFLICT(dan) DO UPDATE SET usd = usd + excluded.usd;
          END;
          DELETE FROM usage_dnevno;
          INSERT INTO usage_dnevno (dan, usd) SELECT substr(created_at, 1, 10), SUM(cost_usd) FROM usage GROUP BY 1;
        `);
      }
      db.exec("COMMIT");
    } catch (err) {
      db.exec("ROLLBACK");
      throw err;
    }
  }
  // Priprava na test iz zapiskov (server/priprava/shema.js, docs/priprava.md): tabele priprave, viri, izvirniki.
  migratePriprava(db);
  const store = new Store(db);
  store.file = file; // za dnevne varnostne kopije (server/varnost/kopije.js)
  return store;
}

const parseStudent = (row) =>
  row && {
    id: row.id,
    name: row.name,
    settings: normalizeSettings(JSON.parse(row.settings)),
    manual_weaknesses: JSON.parse(row.manual_weaknesses),
    created_at: row.created_at,
    level_since: row.level_changed_at || row.created_at,
  };

// Branje šifriranih polj; neberljiva vrstica dobi nadomestno besedilo (strežnik se ne ustavi).
const openConv = (c) => c && { ...c, title: unseal(c.title) };
export const openMessage = (m) => ({
  ...m,
  display_text: unseal(m.display_text),
  api_content: unsealJson(m.api_content, [{ type: "text", text: UNREADABLE }]),
});

export class Store {
  constructor(db) {
    this.db = db;
    this.cards = new Flashcards(db);
  }

  // --- učenci ---
  listStudents() {
    return this.db.prepare("SELECT * FROM students ORDER BY id").all().map(parseStudent);
  }
  getStudent(id) {
    // Stavek pripravljen enkrat na bazo: getStudent je na sporočilo inštruktorju klican ~70-krat (K-14).
    this._qStudent ??= this.db.prepare("SELECT * FROM students WHERE id = ?");
    return parseStudent(this._qStudent.get(id));
  }
  // Isti učenec (ime in nastavitve), ustvarjen v zadnji minuti: dvojni klik ali ponovljena zahteva.
  recentDuplicate(name, settings = DEFAULT_SETTINGS) {
    const row = this.db
      .prepare("SELECT * FROM students WHERE name = ? AND settings = ? AND created_at >= datetime('now', '-60 seconds') ORDER BY id DESC LIMIT 1")
      .get(name, JSON.stringify(normalizeSettings(settings)));
    return row ? parseStudent(row) : null;
  }
  createStudent(name, settings = DEFAULT_SETTINGS) {
    // Maturant (4. letnik SŠ, matematika): brez izbranega cilja dobi cilj matura z dnem pisne matematike (public/goal-data.js);
    // z izbranim ciljem je odločitev že sprejeta, zato mu Učna pot ponudbe ne pokaže.
    const izbran = settings?.goal !== undefined;
    let s = normalizeSettings(settings || {});
    const matura = privzetiCilj(s);
    if (matura.goal) s = izbran ? { ...s, matura_offer: 1 } : normalizeSettings({ ...s, ...matura });
    const r = this.db
      .prepare("INSERT INTO students (name, settings) VALUES (?, ?)")
      .run(name, JSON.stringify(s));
    return this.getStudent(Number(r.lastInsertRowid));
  }
  updateStudent(id, { name, settings, manual_weaknesses }) {
    const cur = this.getStudent(id);
    if (!cur) return null;
    // Samodejni cilj maturanta (tudi star 29. 5. z izklopljenim opomnikom): sprememba cilja ali opomnika brez datuma
    // (orodje inštruktorja, katera koli zahteva) shrani prikazani uradni dan (datumCilja, kot obrazec in get_settings),
    // da star 29. 5. ne postane tiho učenčev lasten datum (AUDIT-194).
    const p = settings || {};
    const cilj = p.goal_date === undefined && (p.goal !== undefined || p.goal_reminder !== undefined) && samodejniDatum(cur.settings);
    const next = mergeSettings(cur.settings, cilj ? { ...p, goal_date: datumCilja(cur.settings) } : p);
    const levelChanged = ["educational_track", "curriculum_level", "study_program", "school_system"].some((k) => next[k] !== cur.settings[k]);
    this.db
      .prepare(
        `UPDATE students SET name = ?, settings = ?, manual_weaknesses = ?${levelChanged ? ", level_changed_at = datetime('now')" : ""} WHERE id = ?`,
      )
      .run(
        name ?? cur.name,
        JSON.stringify(next),
        JSON.stringify(manual_weaknesses !== undefined ? normalizeWeaknessList(manual_weaknesses) : cur.manual_weaknesses),
        id,
      );
    return this.getStudent(id);
  }
  deleteStudent(id) {
    return this.db.prepare("DELETE FROM students WHERE id = ?").run(id).changes > 0;
  }

  // --- pogovori (naslov je začetek učenčevega vprašanja, zato šifriran; server/varnost/crypto-polje.js) ---
  listConversations(studentId) {
    return this.db
      .prepare("SELECT * FROM conversations WHERE student_id = ? ORDER BY updated_at DESC, id DESC")
      .all(studentId)
      .map(openConv);
  }
  getConversation(id) {
    return openConv(this.db.prepare("SELECT * FROM conversations WHERE id = ?").get(id));
  }
  createConversation(studentId, { pathTopic = null, title = "Nov pogovor" } = {}) {
    const r = this.db
      .prepare("INSERT INTO conversations (student_id, path_topic, title) VALUES (?, ?, ?)")
      .run(studentId, pathTopic, seal(title));
    return this.getConversation(Number(r.lastInsertRowid));
  }
  renameConversation(id, title) {
    this.db.prepare("UPDATE conversations SET title = ? WHERE id = ?").run(seal(title), id);
  }
  touchConversation(id) {
    this.db.prepare("UPDATE conversations SET updated_at = datetime('now') WHERE id = ?").run(id);
  }
  // Vprašanje inštruktorju za dnevno mejo (delta -1: odgovora ni bilo zaradi napake strežnika ali API).
  logQuestion(studentId, delta = 1) {
    this.db
      .prepare("INSERT INTO question_log (student_id, day, n) VALUES (?, date('now'), MAX(0, ?)) ON CONFLICT(student_id, day) DO UPDATE SET n = MAX(0, n + ?)")
      .run(studentId, delta, delta);
  }
  deleteConversation(id) {
    return this.db.prepare("DELETE FROM conversations WHERE id = ?").run(id).changes > 0;
  }

  // Transakcija nad bazo trgovine (server/jedro/transakcija.js) za module, ki jedra ne smejo uvoziti sami (krog map,
  // test/skripte/odvisnosti.test.js), npr. server/napredek/progress.js.
  transakcija(fn, opts) {
    return transakcija(this.db, fn, opts);
  }

  // --- sporočila ---
  // Sporočilo in čas pogovora skupaj (DATA-003): ob padcu med njima ne ostane sporočilo v pogovoru s starim časom.
  addMessage(conversationId, role, apiContent, displayText, hasImage = false) {
    const api = sealJson(apiContent);
    const besedilo = seal(displayText);
    return transakcija(this.db, () => {
      const r = this.db
        .prepare(
          "INSERT INTO messages (conversation_id, role, api_content, display_text, has_image) VALUES (?, ?, ?, ?, ?)",
        )
        .run(conversationId, role, api, besedilo, hasImage ? 1 : 0);
      this.touchConversation(conversationId);
      return Number(r.lastInsertRowid);
    });
  }
  // Ali ima pogovor kakšno sporočilo (D3: brez nalaganja in odšifriranja vseh sporočil, tudi fotografij).
  hasMessages(conversationId) {
    return !!this.db.prepare("SELECT EXISTS(SELECT 1 FROM messages WHERE conversation_id = ?) AS e").get(conversationId).e;
  }
  listMessages(conversationId) {
    return this.db
      .prepare("SELECT * FROM messages WHERE conversation_id = ? ORDER BY id")
      .all(conversationId)
      .map(openMessage);
  }
  // Zamenja vsebino uporabnikovega sporočila (npr. odstranjena fotografija, server/varnost/zasebnost.js).
  setMessageContent(id, apiContent, hasImage) {
    this.db.prepare("UPDATE messages SET api_content = ?, has_image = ? WHERE id = ?").run(sealJson(apiContent), hasImage, id);
  }
  // Sprotni povzetek pogovora (server/instruktor/povzetek.js): { text, upto } ali null (tudi neberljiv po menjavi ključa).
  getSummary(conversationId) {
    const r = this.db.prepare("SELECT text, upto, updated_at FROM conversation_summaries WHERE conversation_id = ?").get(conversationId);
    const text = r ? unseal(r.text, null) : null;
    return text ? { text, upto: r.upto, at: r.updated_at } : null;
  }
  setSummary(conversationId, text, upto) {
    this.db
      .prepare(
        `INSERT INTO conversation_summaries (conversation_id, text, upto) VALUES (?, ?, ?)
         ON CONFLICT(conversation_id) DO UPDATE SET text = excluded.text, upto = excluded.upto, updated_at = datetime('now')`,
      )
      .run(conversationId, seal(text), upto);
  }
  // Zgodovina za API: dosledno zaporedje, brez sprememb že poslanih blokov.
  apiHistory(conversationId) {
    return this.listMessages(conversationId).map((m) => ({ role: m.role, content: m.api_content }));
  }

  // --- analitika ---
  // Vrne id dogodka (oznaka stiske → server/instruktor/stiska-obvestilo.js).
  addEvent(e) {
    const flag = e.flag ?? "none";
    const info = this.db
      .prepare(
        `INSERT INTO events (student_id, conversation_id, message_id, subject, topic, error, mode, flag, topic_id, pregled)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      )
      // Ob stiski brez teme (j 18. 11. 2026): tema bi v nešifriranem stolpcu ostala tudi po roku hrambe oznake.
      // Pregled ob vsaki oznaki razen »none« (enako dolg), da iz baze ni vidno, katera je stiska.
      .run(e.student_id, e.conversation_id, e.message_id ?? null, e.subject, flag === "distress" ? null : e.topic, e.error, e.mode, sealFlag(flag), flag === "distress" ? null : (e.topic_id ?? null), flag === "none" ? null : sealPregled({}));
    return Number(info.lastInsertRowid);
  }
  // Varnostno okno brez oznake inštruktorja (IN-14): dogodek odgovora postane oznaka stiske, brez teme (kot addEvent).
  markDistress(eventId) {
    this.db.prepare("UPDATE events SET flag = ?, topic = NULL, topic_id = NULL, pregled = COALESCE(pregled, ?) WHERE id = ?").run(sealFlag("distress"), sealPregled({}), eventId);
  }
  // Oznaka je šifrirana (razen »none«); neberljiva šteje kot opozorilo (»unknown«), ne kot navaden odgovor.
  lastEvent(conversationId) {
    const r = this.db.prepare("SELECT * FROM events WHERE conversation_id = ? ORDER BY id DESC LIMIT 1").get(conversationId);
    return r && { ...r, flag: openFlag(r.flag, "unknown") };
  }
  topicStats(studentId, days = 60) {
    return this.db
      .prepare(
        `SELECT subject, topic, COUNT(*) AS turns, SUM(error) AS errors, MAX(created_at) AS last_seen
         FROM events
         WHERE student_id = ? AND topic IS NOT NULL AND created_at >= datetime('now', ?)
         GROUP BY subject, topic
         ORDER BY last_seen DESC`,
      )
      .all(studentId, `-${days} days`);
  }
  // Oznake so šifrirane (crypto-polje.js sealFlag), zato se »photo« in neberljive izločijo po odšifriranju.
  flagEvents(studentId, limit = 50) {
    const out = [];
    const rows = this.db
      .prepare(
        `SELECT e.flag, e.created_at, e.conversation_id, c.title
         FROM events e JOIN conversations c ON c.id = e.conversation_id
         WHERE e.student_id = ? AND e.flag <> 'none'
         ORDER BY e.id DESC`,
      )
      .iterate(studentId);
    for (const r of rows) {
      const flag = openFlag(r.flag);
      if (!flag || flag === "photo") continue; // zavrnjena fotografija ni opozorilo za starše
      out.push(openConv({ ...r, flag }));
      if (out.length >= limit) break;
    }
    return out;
  }
  // XP po dnevih (vse dejavnosti: lekcije, vaje, igre, inštruktor) za koledar aktivnosti na Napredku in strani Jaz.
  xpByDay(studentId, days = 371) {
    return this.db
      .prepare(
        `SELECT date(created_at) AS day, SUM(amount) AS xp FROM xp_events
         WHERE student_id = ? AND created_at >= datetime('now', ?) GROUP BY day ORDER BY day`,
      )
      .all(studentId, `-${days} days`);
  }
  activityByDay(studentId, days = 30) {
    return this.db
      .prepare(
        `SELECT date(created_at) AS day, COUNT(*) AS turns, SUM(error) AS errors
         FROM events WHERE student_id = ? AND created_at >= datetime('now', ?)
         GROUP BY day ORDER BY day`,
      )
      .all(studentId, `-${days} days`);
  }
}

// Ali ima tabela students stolpec parent_id (računi; brez njih lokalno ni lastnika).
function studentParentCol(db) {
  return db.prepare("PRAGMA table_info(students)").all().some((c) => c.name === "parent_id");
}
