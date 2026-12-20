// Testi, ki predpostavljajo, da pilot še teče (član pilota, naloge, mnenja, plačilo …), ne smejo pasti po koncu pilota
// (privzeto 31. 1. 2027, server/accounts/pilot-meja.js). Nočni preizkus z navideznimi datumi (PR #1576) jih je ujel ob
// vsakem trenutku po koncu pilota: CI bi bil na main rdeč od 1. 2. 2027. Uvoz tega modula nastavi EVKLID_PILOT_DO na dan,
// ki je vsaj `PILOT_TECE_DNI` dni od zdaj in nikoli pred privzetim koncem; test, ki potrebuje določen konec, ga nastavi sam.
import { PILOT_DO_DEFAULT } from "../../server/accounts/pilot-meja.js";

export const PILOT_TECE_DNI = 60;

// Zadnji dan pilota "LLLL-MM-DD": privzeti ali `dni` dni od `now` (kar je pozneje). pilot-meja sprejme največ 366 dni
// naprej, zato je `dni` omejen na 366.
export function pilotTeceDo(dni = PILOT_TECE_DNI, now = Date.now()) {
  return new Date(Math.max(Date.parse(`${PILOT_DO_DEFAULT}T00:00:00Z`), now + Math.min(dni, 366) * 86400000)).toISOString().slice(0, 10);
}

if (!process.env.EVKLID_PILOT_DO) process.env.EVKLID_PILOT_DO = pilotTeceDo();
