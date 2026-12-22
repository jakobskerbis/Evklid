// Razvrstitev orodij kalkulatorja po predmetih in temah ter iskanje (brez DOM; testi v test/orodja-iskanje.test.js).
// Orodja po predmetih in temah (j 28. 11.: »naj bodo orodja urejena po predmetih in temah, da ne bodo vsa v eni
// predolgi vrsti«): predmet → tema → orodja. Isto orodje je lahko pri več predmetih (enote pri fiziki in kemiji).
// Prvo orodje predmeta je privzeto (matematika: enačbe, fizika: enote, kemija: enačbe reakcij).
export const TOOL_GROUPS = {
  MAT: [
    ["alg", ["eq", "complex", "matrix", "base"]],
    ["ana", ["calc", "table", "ode"]],
    ["geo", ["vec", "plot3", "telesa"]],
    ["stat", ["stats", "sheet", "tests", "prob", "trials"]],
    ["fin", ["tvm"]],
  ],
  FIZ: [
    ["meas", ["units", "err", "stats", "table"]],
    ["mech", ["vec", "eq", "calc", "ode"]],
  ],
  KEM: [
    ["rxn", ["rxn"]],
    ["sol", ["conc", "solub"]],
    ["kcalc", ["units", "err", "eq", "stats"]],
  ],
};
/** Iskanje brez šumnikov in velikih črk: »ENACBE« najde »Enačbe«. */
export const fold = (x) => String(x || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().trim();
/** Predmet in tema, kjer je orodje k: najprej pri predmetu prefer (učenčev predmet), sicer prvi, ki ga ima. */
export function toolPlace(k, prefer = "MAT") {
  for (const s of [prefer, ...Object.keys(TOOL_GROUPS)]) {
    const g = (TOOL_GROUPS[s] || []).find(([, l]) => l.includes(k));
    if (g) return { subj: s, topic: g[0] };
  }
  return null;
}

/**
 * Število zadetkov iskanja v markdownu lista formul (za »Zadetki na drugih listih«), tako kot jih pokaže iskanje po
 * odprtem listu: vrstica dvostolpčne tabele z vsemi besedami (ali vsaka, če jih ima naslov razdelka ## …), glava tabele
 * ne (pregled 28. 11.: »kationi« je bil le v glavi), tabela z več stolpci ali odstavek šteje enkrat.
 */
export function mdHits(md, words) {
  if (!words.length) return 0;
  const lines = String(md || "").split("\n");
  const sepRe = /^\s*\|?\s*:?-{3,}/;
  let head = "";
  let n = 0;
  let table = null; // { wide, hit } trenutne tabele
  const has = (x) => words.every((w) => x.includes(w));
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    const h = /^##\s+(.*)/.exec(line);
    if (h) {
      head = fold(h[1]);
      table = null;
      continue;
    }
    if (!line.trim() || sepRe.test(line) || /^\s*:::/.test(line)) continue;
    const cells = /^\s*\|/.test(line) ? line.trim().replace(/^\||\|$/g, "").split("|") : null;
    if (!cells) {
      table = null;
      if (has(head) || has(fold(line))) n++;
      continue;
    }
    if (sepRe.test(lines[i + 1] || "")) {
      table = { wide: cells.length > 2, hit: false }; // glava tabele
      continue;
    }
    table ||= { wide: cells.length > 2, hit: false };
    if (!cells.join("").trim()) continue;
    if (!(has(head) || has(fold(line)))) continue;
    if (table.wide) {
      if (!table.hit) n++;
      table.hit = true;
    } else n++;
  }
  return n;
}
