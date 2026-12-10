// Ena pot za transakcije nad node:sqlite (DATA-003).
//
// transakcija(db, fn) požene fn v transakciji: ob uspehu COMMIT, ob izjemi ROLLBACK in izjema gre naprej.
// - Gnezdenje je varno: klic znotraj odprte transakcije uporabi SAVEPOINT, zato notranji neuspeh razveljavi samo
//   svoj del, zunanja transakcija pa teče naprej (golo »BEGIN« v transakciji bi vrglo »cannot start a transaction
//   within a transaction«).
// - Pogodba: fn in razveljavi sta SINHRONI. node:sqlite je sinhron, transakcija čez await pa bi vanjo spustila pisanja
//   drugih zahtev. Asinhrono funkcijo (in generator) zavrne, preden karkoli zapiše. Če navadna funkcija vrne obljubo
//   (ali razveljavi vrne obljubo), pomoč razveljavi, kar je bilo zapisano sinhrono, in vrže TypeError. Obljube NE
//   prekliče: kar se v njej izvede pozneje (tudi pisanja), teče naprej zunaj transakcije. Taka koda je napaka klicatelja.
// - Privzeto BEGIN IMMEDIATE (zaklep za pisanje takoj, brez nadgradnje bralne transakcije med pisanjem, ki lahko pade
//   z SQLITE_BUSY ob drugem procesu, npr. skripti ob zagonu); { takoj: false } da navaden BEGIN.
// - Če fn ujame napako gnezdenega klica, po kateri je SQLite celo transakcijo razveljavil sam (SQLITE_FULL,
//   RAISE(ROLLBACK)), in piše naprej, ta pisanja niso več v transakciji; ob koncu pade »no transaction is active«.
//   Take napake naj fn ne lovi.
// - fn lahko spremembe razveljavi brez izjeme: vrne vrednost, za katero razveljavi(vrednost) vrne true.
// - Napake ukazov same pomoči: SAVEPOINT/BEGIN pade → fn se ne izvede, nič ni zapisano. COMMIT/RELEASE pade (npr.
//   odložena tuja ključa ob COMMIT) → razveljavitev, napaka gre naprej. ROLLBACK pade (dvakrat) → prvotna napaka gre naprej,
//   napaka razveljavitve je v njenem polju napakaRazveljavitve, db.isTransaction pa pove, ali je povezava še v transakciji.

let zaporedna = 0;

const jeObljuba = (v) => v != null && typeof v.then === "function";
const NAPAKA_ASYNC = "transakcija: funkcija mora biti sinhrona (await v transakciji spusti vmes pisanja drugih zahtev)";
const NAPAKA_PREDIKAT = "transakcija: razveljavi mora biti sinhrona (obljuba je vedno »resnična«)";
const NESINHRONE = new Set(["AsyncFunction", "GeneratorFunction", "AsyncGeneratorFunction"]);

export function transakcija(db, fn, { takoj = true, razveljavi = null } = {}) {
  if (typeof fn !== "function") throw new TypeError("transakcija: manjka funkcija");
  if (NESINHRONE.has(fn.constructor?.name)) throw new TypeError(NAPAKA_ASYNC);
  if (razveljavi != null && (typeof razveljavi !== "function" || NESINHRONE.has(razveljavi.constructor?.name))) throw new TypeError(NAPAKA_PREDIKAT);
  // DatabaseSync.isTransaction je v Node od 22.16; brez njega bi razveljavitev tiho izostala, zato raje glasno.
  if (typeof db.isTransaction !== "boolean") throw new Error("transakcija: potreben Node 22.16 ali novejši (DatabaseSync.isTransaction)");
  const gnezdena = db.isTransaction;
  const ime = gnezdena ? `t_${++zaporedna}` : null;
  db.exec(gnezdena ? `SAVEPOINT ${ime}` : takoj ? "BEGIN IMMEDIATE" : "BEGIN");
  const nazaj = () => {
    // SQLite ob nekaterih napakah (SQLITE_FULL, RAISE(ROLLBACK) …) razveljavi celo transakcijo sam: takrat ni več ne
    // transakcije ne točke shranjevanja, drug ROLLBACK bi vrgel in skril prvo napako.
    if (!db.isTransaction) return;
    if (gnezdena) {
      db.exec(`ROLLBACK TO ${ime}`);
      db.exec(`RELEASE ${ime}`);
    } else
      try {
        db.exec("ROLLBACK");
      } catch (napaka) {
        // Še en poskus: povezava, ki bi ostala v transakciji, bi vsa nadaljnja pisanja tiho vgnezdila vanjo (izgubljena ob
        // zaprtju). Če tudi ta pade, gre napaka naprej (napakaRazveljavitve), db.isTransaction ostane true.
        if (!db.isTransaction) return;
        try {
          db.exec("ROLLBACK");
        } catch {
          throw napaka;
        }
      }
  };
  const razveljaviIn = (e) => {
    try {
      nazaj();
    } catch (napaka) {
      // Prvotna napaka je pomembnejša od napake pri razveljavitvi; ta gre zraven (klicatelj ali dnevnik jo vidi).
      // Zamrznjena napaka (Object.freeze) polja ne sprejme: takrat gre naprej sama, nikoli napaka dodajanja polja.
      if (e !== null && typeof e === "object")
        try {
          e.napakaRazveljavitve = napaka;
        } catch {
          // brez polja
        }
    }
    throw e;
  };
  let r;
  let preklici = false;
  try {
    r = fn();
    if (jeObljuba(r)) {
      Promise.resolve(r).catch(() => {}); // napako javi ta izjema, ne neobravnavana obljuba
      throw new TypeError(NAPAKA_ASYNC);
    }
    const p = razveljavi ? razveljavi(r) : false;
    if (jeObljuba(p)) {
      Promise.resolve(p).catch(() => {});
      throw new TypeError(NAPAKA_PREDIKAT);
    }
    preklici = !!p;
  } catch (e) {
    razveljaviIn(e);
  }
  if (preklici) {
    nazaj();
    return r;
  }
  try {
    db.exec(gnezdena ? `RELEASE ${ime}` : "COMMIT");
  } catch (e) {
    razveljaviIn(e);
  }
  return r;
}
