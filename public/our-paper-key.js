// Oznake delov naše pole (public/our-paper.js, server/instruktor/paper-context.js). Pola z dvema izpitnima polama ali deli
// A/B lahko ima nalogo 1 večkrat, zato ključ vsebuje polo in del: »3b«, »A3b«, »2-5«, »1-A3b«.
export const partKey = (tk, p) => `${tk.pola ? `${tk.pola}-` : ""}${tk.section || ""}${tk.n}${p.id || ""}`;
// Oznaka cele naloge za izbiro izbirnih nalog (»B1«, »2-A3«; AUDIT-198).
export const taskKey = (tk) => partKey(tk, {});
// Oznaka za učenca in inštruktorja brez pole (»A3b«); pola gre posebej (»2. izpitna pola«).
export const partLabel = (tk, p) => `${tk.section || ""}${tk.n}${p.id || ""}`;
// Poskusni izpit (server/izpiti/poskusna-pola.js, public/our-paper.js openExamSim): naloge in največ točk ene izpitne pole
// (pola = 1, 2) ali cele pole brez delitve (pola = null).
// Pri izbirnih nalogah (maxPoints, učenec izbere nekaj nalog) je izbira v zadnji izpitni poli (matura BIO/FIZ pola 2,
// poklicna matura): največ točk te pole je vsota naštetih minus presežek. groups: skupine izbirnih nalog po pravilu
// paper.choose (zgradba izvirne pole: { pola?, section?, solve } ali seznam), npr. poklicna matura »iz dela B 2 od 3«;
// vse ostale naloge so obvezne (AUDIT-198).
export function simScope(paper, pola = null) {
  const polas = (paper.polas || []).map((x) => x.pola);
  if (polas.length ? !polas.includes(pola) : pola !== null) return null;
  const tasks = polas.length ? paper.tasks.filter((tk) => tk.pola === pola) : paper.tasks;
  const listed = tasks.reduce((s, tk) => s + tk.parts.reduce((a, p) => a + p.points, 0), 0);
  const total = paper.tasks.reduce((s, tk) => s + tk.parts.reduce((a, p) => a + p.points, 0), 0);
  const extra = paper.maxPoints ? total - paper.maxPoints : 0;
  const last = !polas.length || pola === polas[polas.length - 1];
  const info = (paper.polas || []).find((x) => x.pola === pola);
  const groups = [paper.choose || []]
    .flat()
    .filter((c) => Number.isInteger(c?.solve) && c.solve > 0 && (c.pola ?? null) === pola)
    .map((c) => ({ solve: c.solve, tasks: tasks.filter((tk) => c.section === undefined || tk.section === c.section) }))
    .filter((g) => g.tasks.length > g.solve);
  return { pola, tasks, maxPoints: Math.max(1, listed - (last ? extra : 0)), minutes: info?.minutes || paper.minutes, tools: info?.tools || (polas.length ? "" : paper.tools || ""), choice: groups.length > 0, groups };
}

// Naloge obsega, ki štejejo (AUDIT-198): vse obvezne, iz vsake skupine izbirnih pa največ solve celih nalog. Kot na
// izpitu (RIC) najprej štejejo naloge, ki jih je učenec označil (izbira: ključi taskKey), ne glede na ocene drugih.
// Preostala mesta (brez oznak ali z manj oznakami kot solve) zapolnijo neoznačene naloge z vsaj enim
// ocenjenim delom, po vrsti na poli (kot na izpitu, ko kandidat izbire ne označi: ocenijo se prve rešene). Naloge, ki
// jih je učenec ocenil sam, imajo prednost pred nalogami s samo samodejno ocenjenimi deli (auto: ključi delov, ki jih je
// ocenila aplikacija in jih učenec ni spremenil). Neocenjeni deli štetih nalog so 0 točk; ostale izbirne naloge ne
// štejejo nikamor. open: prosta mesta (izbirne naloge, ki jih učenec ni rešil): 0 točk pri rezultatu, a brez teme.
// given: { ključ dela: točke }; manjkajoč ali null pomeni neocenjen del. → { tasks: Set, open: število }
export function simCounted(scope, given, auto = null, izbira = null) {
  const has = (tk, own) => tk.parts.some((p) => given?.[partKey(tk, p)] !== undefined && given?.[partKey(tk, p)] !== null && (!own || !auto?.includes(partKey(tk, p))));
  const tasks = new Set(scope.tasks);
  let open = 0;
  for (const g of scope.groups || []) {
    const marked = g.tasks.filter((tk) => izbira?.includes(taskKey(tk)));
    const rest = g.tasks.filter((tk) => !marked.includes(tk));
    const keep = [...marked, ...rest.filter((tk) => has(tk, true)), ...rest.filter((tk) => has(tk, false) && !has(tk, true))].slice(0, g.solve);
    for (const tk of g.tasks) if (!keep.includes(tk)) tasks.delete(tk);
    open += g.solve - keep.length;
  }
  return { tasks, open };
}

// Preveri izbiro učenca (AUDIT-198): seznam ključev taskKey, vsak iz ene skupine izbirnih nalog, brez ponovitev, največ
// solve na skupino. Vrne napako (besedilo) ali "".
export function simIzbiraError(scope, izbira) {
  if (izbira === undefined || izbira === null) return "";
  if (!Array.isArray(izbira) || izbira.length > 50 || new Set(izbira).size !== izbira.length) return "Neveljavna izbira nalog.";
  const groups = scope.groups || [];
  for (const k of izbira) if (!groups.some((g) => g.tasks.some((tk) => taskKey(tk) === k))) return "Neveljavna izbira nalog.";
  for (const g of groups) if (g.tasks.filter((tk) => izbira.includes(taskKey(tk))).length > g.solve) return "Izbranih je preveč nalog.";
  return "";
}

// Vse izpitne pole za uvod poskusnega izpita (pola brez delitve: ena, pola = null).
export const simPolas = (paper) => (paper.polas?.length ? paper.polas.map((x) => simScope(paper, x.pola)) : [simScope(paper, null)]);
