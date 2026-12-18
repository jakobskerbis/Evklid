// Različice table iz kosov (korak 9 neskončne table, PR 2; načrt tabla-iz-kosov-nacrt.md, server/zvezek-kosi.js).
//
// Različica table iz kosov je vrstica v zvezek_razlicice (vsebina = šifrirana glava table, kot je bila, glava =
// velikost glave, velikost = vsa tabla ob posnetku) in seznam vrstic kosov, na katere kaže (zvezek_razlicice_kosi).
// Vrstica kosa, na katero kaže katera koli različica, se nikoli ne prepiše: ob naslednjem zapisu tega kosa ostane kot
// arhivirana (zive = 0), živ kos dobi novo vrstico. Živo vrstico, na katero ne kaže nobena različica, zapis zamenja kot
// doslej. Tako različica stane le kose, ki so se od nje spremenili.
// Pravila ostanejo (server/zvezek.js RAZLICICE): največ 20 na stran, 15 min, 30 dni, do ⅓ prostora zvezkov; prostor
// različic učenca = različice v enem zapisu + glave različic tabel iz kosov + arhivirane vrstice kosov. Arhivirana
// vrstica, na katero ne kaže več nobena različica, se izbriše po vsakem izbrisu različic (redčenje, ⅓ prostora,
// 30 dni); izbris strani, zvezka ali profila pobriše vse (CASCADE).
// Vrnitev (obnovi, ena transakcija): trenutno stanje gre med različice, nato žive vrstice različice ostanejo žive,
// druge žive gredo v arhiv (ali se izbrišejo, če nanje ne kaže nobena različica), arhivirane vrstice različice znova
// oživijo (zive = 1, ista vrstica, brez kopije: prostor se ne podvoji); vsi živi kosi dobijo različico table + 1, glava
// (ob, jz) je glava različice. Različico table v enem zapisu (pred pretvorbo) strežnik razdeli na kose kot ob pretvorbi.
// Predogled različice table iz kosov: vsebina = glava, kosi = [{ kx, ky, vsebina, neberljiv? }] (vsi kosi različice).

// ctx: db, transakcija, poraba, meje, cistOb, seal, unseal, shraniRazlicico, urediRazlicice (server/zvezek.js) ter
// zapisGlave, vstaviKos, odpriKos, vsotaKosov, razdeliNaKose, okvirKosa, pidKosa (server/zvezek-kosi.js).
export function razliciceKosov(ctx) {
  const { db, transakcija, poraba, meje, cistOb, seal, unseal, shraniRazlicico, urediRazlicice, zapisGlave, vstaviKos, odpriKos, vsotaKosov, razdeliNaKose, okvirKosa, pidKosa } = ctx;
  if (!db.prepare("PRAGMA table_info(zvezek_razlicice)").all().some((c) => c.name === "glava")) db.exec("ALTER TABLE zvezek_razlicice ADD COLUMN glava INTEGER");
  db.exec(`
    -- Vrstice kosov različice table iz kosov (server/zvezek-kosi-razlicice.js): le kazalci, brez vsebine (vsebina je
    -- šifrirana v zvezek_kosi). Izbris različice, kosa ali profila pobriše kazalce (CASCADE).
    CREATE TABLE IF NOT EXISTS zvezek_razlicice_kosi (
      razlicica_id INTEGER NOT NULL REFERENCES zvezek_razlicice(id) ON DELETE CASCADE,
      kos_id INTEGER NOT NULL REFERENCES zvezek_kosi(id) ON DELETE CASCADE,
      student_id INTEGER NOT NULL REFERENCES students(id) ON DELETE CASCADE,
      PRIMARY KEY (razlicica_id, kos_id)
    ) WITHOUT ROWID;
    CREATE INDEX IF NOT EXISTS idx_zvezek_razlicice_kosi_kos ON zvezek_razlicice_kosi(kos_id);
    CREATE INDEX IF NOT EXISTS idx_zvezek_razlicice_kosi_student ON zvezek_razlicice_kosi(student_id);
    -- arhivirane vrstice kosov (čiščenje po izbrisu različic)
    CREATE INDEX IF NOT EXISTS idx_zvezek_kosi_arhiv ON zvezek_kosi(stran_id) WHERE zive = 0;
    -- prostor arhiva učenca (prostor, meja ⅓) brez branja živih kosov
    CREATE INDEX IF NOT EXISTS idx_zvezek_kosi_arhiv_student ON zvezek_kosi(student_id, velikost) WHERE zive = 0;
  `);

  const VRAZLICICI = "SELECT 1 FROM zvezek_razlicice_kosi rk WHERE rk.kos_id = zvezek_kosi.id";
  const imaKose = (stranId) => !!db.prepare("SELECT 1 FROM zvezek_kosi WHERE stran_id = ? AND zive = 1 LIMIT 1").get(stranId);

  // Posnetek trenutnega stanja table iz kosov (st: vrstica strani): glava (šifrirana, kot je) in kazalci na žive kose.
  const posnemi = (st) => {
    const glava = st.velikost - vsotaKosov(st.id);
    const rid = db.prepare("INSERT INTO zvezek_razlicice (stran_id, student_id, razlicica, vsebina, velikost, glava) VALUES (?, ?, ?, ?, ?, ?)").run(st.id, st.student_id, st.razlicica, st.vsebina, st.velikost, glava).lastInsertRowid;
    db.prepare("INSERT INTO zvezek_razlicice_kosi (razlicica_id, kos_id, student_id) SELECT ?, id, student_id FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").run(rid, st.id);
  };

  // Umakni živ kos z mesta (kx, ky): na katerega kaže različica, ostane v arhivu (zive = 0, → true), drugače se izbriše.
  const umakniZiv = (stranId, kx, ky) => {
    const k = db.prepare("SELECT id FROM zvezek_kosi WHERE stran_id = ? AND kx = ? AND ky = ? AND zive = 1").get(stranId, kx, ky);
    if (!k) return false;
    if (db.prepare("SELECT 1 FROM zvezek_razlicice_kosi WHERE kos_id = ? LIMIT 1").get(k.id)) {
      db.prepare("UPDATE zvezek_kosi SET zive = 0 WHERE id = ?").run(k.id);
      return true;
    }
    db.prepare("DELETE FROM zvezek_kosi WHERE id = ?").run(k.id);
    return false;
  };

  // Izbriši arhivirane vrstice, na katere ne kaže nobena različica: ene strani ({ stran }), učenca ({ student }) ali vse.
  // → sproščeni bajti (server/zvezek.js omejiRazlicice jih odšteje, ne sešteva prostora znova).
  const pocistiArhiv = ({ stran = null, student = null } = {}) => {
    const [pogoj, arg] = stran != null ? [" AND stran_id = ?", [stran]] : student != null ? [" AND student_id = ?", [student]] : ["", []];
    return db.prepare(`DELETE FROM zvezek_kosi WHERE zive = 0${pogoj} AND NOT EXISTS (${VRAZLICICI}) RETURNING velikost`).all(...arg).reduce((b, k) => b + k.velikost, 0);
  };

  // Prostor različic učenca (meja RAZLICICE.delez): različice v enem zapisu, glave različic tabel iz kosov in arhiv.
  const prostor = (sid) =>
    db.prepare("SELECT COALESCE(SUM(COALESCE(glava, velikost)), 0) AS b FROM zvezek_razlicice WHERE student_id = ?").get(sid).b +
    db.prepare("SELECT COALESCE(SUM(velikost), 0) AS b FROM zvezek_kosi WHERE student_id = ? AND zive = 0").get(sid).b;

  // Kosi različice za predogled (kot GET …/kosi: neberljiv kos prazen z neberljiv: 1).
  const kosiRazlicice = (rid) =>
    db
      .prepare("SELECT k.kx, k.ky, k.vsebina FROM zvezek_razlicice_kosi rk JOIN zvezek_kosi k ON k.id = rk.kos_id WHERE rk.razlicica_id = ? ORDER BY k.ky, k.kx")
      .all(rid)
      .map((k) => {
        const vsebina = odpriKos(k.vsebina);
        return vsebina ? { kx: k.kx, ky: k.ky, vsebina } : { kx: k.kx, ky: k.ky, vsebina: { v: 1, poteze: [], predmeti: [] }, neberljiv: 1 };
      });

  // Vrnitev različice v tablo iz kosov. o: { s, st, v } (server/zvezek.js svojaRazlicica); naNapravi: različica strani
  // na napravi. → { st } (nova vrstica strani) ali { status, body }.
  const obnovi = ({ s, st, v }, naNapravi) => {
    const spor = (razlicica) => ({ status: 409, body: { error: "Stran je bila medtem spremenjena drugje.", code: "zvezek_razlicica", razlicica } });
    if (naNapravi !== st.razlicica) return spor(st.razlicica);
    // različica pred kosi: cela tabla, razdeljena kot ob pretvorbi (server/zvezek-kosi.js PUT pretvori)
    let glava, glavaB, novi = null;
    if (v.glava != null) {
      glava = v.vsebina;
      glavaB = v.glava;
    } else {
      let cela = null;
      try {
        cela = JSON.parse(unseal(v.vsebina, null) || "null");
      } catch {}
      const ob = cela && typeof cela === "object" && cistOb(cela.ob);
      if (!ob) return { status: 400, body: { error: "Te različice ni mogoče prebrati.", code: "zvezek_neberljiva" } };
      const g = zapisGlave(ob, cela.jz);
      glava = seal(g);
      glavaB = g.length;
      novi = [...razdeliNaKose(cela).values()].map((x) => ({ ...x, json: JSON.stringify({ v: 1, poteze: x.poteze, predmeti: x.predmeti }) }));
    }
    const velikost = glavaB + (novi ? novi.reduce((b, x) => b + x.json.length, 0) : db.prepare("SELECT COALESCE(SUM(k.velikost), 0) AS b FROM zvezek_razlicice_kosi rk JOIN zvezek_kosi k ON k.id = rk.kos_id WHERE rk.razlicica_id = ?").get(v.id).b);
    if (poraba(s.id).bajti - st.velikost + velikost > meje().skupajB) return { status: 413, body: { error: "Zvezki so polni. Izbriši kakšno staro stran.", code: "zvezek_poln" } };

    return transakcija(() => {
      const zdaj = db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(st.id);
      if (zdaj.razlicica !== st.razlicica) return spor(zdaj.razlicica);
      // trenutno stanje kot različica (vrnitev se da preklicati); redčenje šele na koncu, ko so kosi različice znova živi
      shraniRazlicico(zdaj, { nujno: true, redci: false });
      const razlicica = zdaj.razlicica + 1;
      if (novi) {
        for (const z of db.prepare("SELECT kx, ky FROM zvezek_kosi WHERE stran_id = ? AND zive = 1").all(zdaj.id)) umakniZiv(zdaj.id, z.kx, z.ky);
        for (const x of novi) vstaviKos.run(zdaj.id, s.id, x.kx, x.ky, razlicica, seal(x.json), x.json.length, ...(okvirKosa(x) || [null, null, null, null]), x.poteze.length, pidKosa(x.predmeti));
      } else {
        // vrstice različice, ki so še žive, ostanejo (ista vrstica, nova različica kosa); druge žive gredo
        db.prepare("UPDATE zvezek_kosi SET razlicica = ? WHERE stran_id = ? AND zive = 1 AND id IN (SELECT kos_id FROM zvezek_razlicice_kosi WHERE razlicica_id = ?)").run(razlicica, zdaj.id, v.id);
        for (const z of db.prepare("SELECT kx, ky FROM zvezek_kosi WHERE stran_id = ? AND zive = 1 AND razlicica <> ?").all(zdaj.id, razlicica)) umakniZiv(zdaj.id, z.kx, z.ky);
        // arhivirane vrstice različice znova oživijo (ista vrstica, brez kopije); njihova mesta so prosta, ker je bil vsak
        // živ kos zunaj različice zgoraj umaknjen (različica ima en kos na mesto; edinstveni indeks živih kosov bi sicer
        // vrgel napako in transakcija bi se preklicala)
        db.prepare("UPDATE zvezek_kosi SET zive = 1, razlicica = ? WHERE stran_id = ? AND zive = 0 AND id IN (SELECT kos_id FROM zvezek_razlicice_kosi WHERE razlicica_id = ?)").run(razlicica, zdaj.id, v.id);
      }
      const n = db.prepare("UPDATE zvezek_strani SET vsebina = ?, velikost = ?, razlicica = ?, kosi = 1, updated_at = datetime('now') WHERE id = ? AND razlicica = ?").run(glava, glavaB + vsotaKosov(zdaj.id), razlicica, zdaj.id, zdaj.razlicica).changes;
      if (!n) throw new Error("različica table");
      urediRazlicice(zdaj);
      return { st: db.prepare("SELECT * FROM zvezek_strani WHERE id = ?").get(zdaj.id) };
    })();
  };

  return { imaKose, posnemi, umakniZiv, pocistiArhiv, prostor, kosiRazlicice, obnovi };
}
