// Odvod v eni točki, preverjen z levim in desnim odvodom (AUDIT-323, ostanek AUDIT-018): simbolni odvod |x| je sign(x)
// in floor(x) ima odvod 0, zato je tangenta pri 0 bila »y = 0x«, čeprav odvoda tam ni. Znanstveni kalkulator to že
// preveri z derivCheck (math.js); isto preverjanje zdaj uporabita tangenta grafa in orodje Analiza.
// Nov modul, ker calc.js, plot.js in math.js ne smejo rasti (test/skripte/velikost-meje.json).
import { derivCheck } from "./math.js";

/** f′(x) (d je simbolna ali številska vrednost odvoda v x) ali NaN, kjer odvoda ni. */
export function odvodVTocki(f, x, d) {
  try {
    return derivCheck(f, x, d);
  } catch {
    return NaN;
  }
}
