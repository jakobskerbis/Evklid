// Ena pot za transakcije nad node:sqlite (DATA-003).
//
// transakcija(db, fn) požene fn v transakciji: ob uspehu COMMIT, ob izjemi ROLLBACK in izjema gre naprej.
// - Gnezdenje je varno: klic znotraj odprte transakcije uporabi SAVEPOINT, zato notranji neuspeh razveljavi samo
//   svoj del, zunanja transakcija pa teče naprej (golo »BEGIN« v transakciji bi vrglo »cannot start a transaction
//   within a transaction«).
// - fn mora biti sinhrona: node:sqlite je sinhron, transakcija čez await pa bi vanjo spustila pisanja drugih zahtev.
//   Asinhrono funkcijo zavrne, preden karkoli zapiše; obljubo, ki jo vrne navadna funkcija, razveljavi in javi.
// - Privzeto BEGIN IMMEDIATE (zaklep za pisanje takoj, brez nadgradnje bralne transakcije med pisanjem, ki lahko pade
//   z SQLITE_BUSY ob drugem procesu, npr. skripti ob zagonu); { takoj: false } da navaden BEGIN.
// - Če fn ujame napako gnezdenega klica, po kateri je SQLite celo transakcijo razveljavil sam (SQLITE_FULL,
//   RAISE(ROLLBACK)), in piše naprej, ta pisanja niso več v transakciji; ob koncu pade »no transaction is active«.
//   Take napake naj fn ne lovi.
// - fn lahko spremembe razveljavi brez izjeme: vrne vrednost, za katero razveljavi(vrednost) vrne true.

let zaporedna = 0;

const jeObljuba = (v) => v != null && typeof v.then === "function";
const NAPAKA_ASYNC = "transakcija: funkcija mora biti sinhrona (await v transakciji spusti vmes pisanja drugih zahtev)";

export function transakcija(db, fn, { takoj = true, razveljavi = null } = {}) {
  if (typeof fn !== "function") throw new TypeError("transakcija: manjka funkcija");
  if (fn.constructor?.name === "AsyncFunction") throw new TypeError(NAPAKA_ASYNC);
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
    } else db.exec("ROLLBACK");
  };
  const razveljaviIn = (e) => {
    try {
      nazaj();
    } catch {
      // Prvotna napaka je pomembnejša od napake pri razveljavitvi.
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
    preklici = !!razveljavi?.(r);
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
