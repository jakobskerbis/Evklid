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
// - fn lahko spremembe razveljavi brez izjeme: vrne vrednost, za katero razveljavi(vrednost) vrne true.

let zaporedna = 0;

const jeObljuba = (v) => v != null && typeof v.then === "function";
const NAPAKA_ASYNC = "transakcija: funkcija mora biti sinhrona (await v transakciji spusti vmes pisanja drugih zahtev)";

export function transakcija(db, fn, { takoj = true, razveljavi = null } = {}) {
  if (typeof fn !== "function") throw new TypeError("transakcija: manjka funkcija");
  if (fn.constructor?.name === "AsyncFunction") throw new TypeError(NAPAKA_ASYNC);
  const gnezdena = db.isTransaction;
  const ime = gnezdena ? `t_${++zaporedna}` : null;
  db.exec(gnezdena ? `SAVEPOINT ${ime}` : takoj ? "BEGIN IMMEDIATE" : "BEGIN");
  const nazaj = () => {
    if (gnezdena) {
      db.exec(`ROLLBACK TO ${ime}`);
      db.exec(`RELEASE ${ime}`);
    } else if (db.isTransaction) {
      // SQLite ob nekaterih napakah (npr. SQLITE_FULL) transakcijo razveljavi sam; drugi ROLLBACK bi vrgel in skril prvo napako.
      db.exec("ROLLBACK");
    }
  };
  let r;
  try {
    r = fn();
    if (jeObljuba(r)) {
      r.catch(() => {}); // napako javi ta izjema, ne neobravnavana obljuba
      throw new TypeError(NAPAKA_ASYNC);
    }
  } catch (e) {
    nazaj();
    throw e;
  }
  if (razveljavi?.(r)) {
    nazaj();
    return r;
  }
  if (gnezdena) db.exec(`RELEASE ${ime}`);
  else {
    try {
      db.exec("COMMIT");
    } catch (e) {
      nazaj();
      throw e;
    }
  }
  return r;
}
