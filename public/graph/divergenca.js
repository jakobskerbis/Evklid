// Navpična asimptota »pravilno ali nič« (revizija 28. 11.): skupno za podatke znanstvenega kalkulatorja (sci-info.js)
// in asimptote, ki jih nariše Grafični kalkulator (plot.js). Brez uvozov, da ga oba naložita poceni.
/**
 * Ali gre f proti +∞ ali −∞ vsaj z ene strani točke a (navpična asimptota)? Na vsaki strani |f| pri razdaljah
 * 10⁻²…10⁻¹⁰ (glede na |a|): strogo narašča in zraste vsaj tisočkrat (pol: 1/x, tan x) ali narašča z nepojemajočimi
 * prirastki (logaritem: ln x pri 0). Končna limita (sin x pri π/2 za cos x · tan x), skok (|x|/x) ali nihanje → false,
 * tudi ko ne vemo (»pravilno ali nič«: navpično asimptoto raje izpustimo kot napačno pokažemo).
 */
export function divergesAt(f, a) {
  const u = Math.max(1, Math.abs(a));
  for (const s of [-1, 1]) {
    const ys = [];
    for (let k = 2; k <= 10; k++) ys.push(Math.abs(f(a + s * u * 10 ** -k)));
    if (ys.some(Number.isNaN)) continue; // na tej strani f ni definirana (ali ne vemo)
    const inf = ys.indexOf(Infinity);
    const fin = inf < 0 ? ys : ys.slice(0, inf);
    let up = true;
    for (let i = 1; i < fin.length; i++) if (!(fin[i] > fin[i - 1])) up = false;
    if (!up) continue;
    if (inf >= 0 && ys.slice(inf).every((y) => y === Infinity)) return true; // e^(1/x) pri 0⁺: prekorači obseg števil
    if (inf >= 0 || fin.length < 3) continue;
    if (fin.at(-1) >= 1e3 * fin[0] && fin.at(-1) > 0) return true;
    const d1 = fin[1] - fin[0];
    const dn = fin.at(-1) - fin.at(-2);
    if (dn >= 0.5 * d1 && fin.at(-1) - fin[0] >= 4 * d1) return true;
  }
  return false;
}
