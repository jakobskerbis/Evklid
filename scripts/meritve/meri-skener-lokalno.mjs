// Meritev: koliko od 50 šolskih nalog (test/fixtures/skener-lokalno/solska-50.json) skener reši BREZ AI in ali so te rešitve
// pravilne (naloga 5 načrta 9,5, j 10. 12. 2026). Brez klica modela, 0 $.
//   node scripts/meritve/meri-skener-lokalno.mjs            zaslon Skeniraj (public/scan/resi.js)
//   node scripts/meritve/meri-skener-lokalno.mjs --osnova   samo osnovni reševalnik (public/scan/solvecore.js), za primerjavo
//   --json pot                                              še izid v JSON
// Pravilnost preveri neodvisno od reševalnika: odgovor (TeX) prepiše v zapis kalkulatorja in ga izračuna (math.js), nato
// primerja s pričakovanim odgovorom iz nabora. Merila:
//   resene      rešene brez AI in pravilne (večje je boljše, cilj ≥ 45 od 50 = 90 %)
//   napacne     rešene brez AI, a odgovor se ne ujema s pričakovanim (manjše je boljše, cilj 0)
//   neresene    prepuščene AI (manjše je boljše)
import fs from "node:fs";
import { fileURLToPath } from "node:url";
import { dirname, join } from "node:path";
import { texToText, prep, parse, equalNumerically } from "../../public/scan/solvecore.js";
import { compile } from "../../public/graph/math.js";

const ROOT = join(dirname(fileURLToPath(import.meta.url)), "..", "..");
const arg = (n) => {
  const i = process.argv.indexOf(n);
  return i >= 0 ? process.argv[i + 1] : null;
};
const OSNOVA = process.argv.includes("--osnova");
const { solve } = await import(OSNOVA ? "../../public/scan/solvecore.js" : "../../public/scan/resi.js");
const { naloge } = JSON.parse(fs.readFileSync(join(ROOT, "test", "fixtures", "skener-lokalno", "solska-50.json"), "utf8"));

const vrednost = (s) => compile(parse(prep(String(s))))({});
const blizu = (a, b) => Number.isFinite(a) && Number.isFinite(b) && Math.abs(a - b) <= 1e-7 * Math.max(1, Math.abs(b));
// »x_1 = -2,  x_2 = 1/2« → [{ ime, izraz }]
const pari = (t) =>
  texToText(t)
    .split(/,\s+(?=[A-Za-z][A-Za-z0-9_(){}]*\s*=)/)
    .map((d) => /^\s*([A-Za-z][A-Za-z0-9_(){}]*)\s*=\s*(.+?)\s*$/.exec(d))
    .map((m) => (m ? { ime: m[1].replace(/[_({})]/g, "").replace(/\d+$/, ""), izraz: m[2] } : null));
const brez = (r) => ["scan.a.none", "scan.a.noReal"].includes(r.answer?.key) || /\\emptyset/.test(r.answer?.tex || "");

function interval(s) {
  return s.split(/\s*U\s*/).map((d) => {
    const m = /^([([])\s*(.+?)\s*,\s*(.+?)\s*([)\]])$/.exec(d.trim());
    const kraj = (x) => (/^-oo$/.test(x) ? -Infinity : /^oo$/.test(x) ? Infinity : vrednost(x));
    return { lo: kraj(m[2]), hi: kraj(m[3]), loClosed: m[1] === "[", hiClosed: m[4] === "]" };
  });
}
const vMnozici = (ivs, x) => ivs.some((iv) => (iv.point != null ? blizu(x, iv.point) : (x > iv.lo || (iv.loClosed && x === iv.lo)) && (x < iv.hi || (iv.hiClosed && x === iv.hi))));
const stevilo = (e) => (e == null ? null : typeof e.num === "function" ? e.num() : Number(e.num ?? e));

function pravilno(n, r) {
  const p = n.pricakovano;
  const a = r.answer?.tex || "";
  if (p.vrednost != null) return blizu(vrednost(texToText(a).replace(/^\s*=\s*/, "")), vrednost(p.vrednost));
  if (p.resitve) {
    if (!p.resitve.length) return brez(r);
    const dobljene = pari(a);
    if (dobljene.some((x) => !x)) return false;
    const xs = dobljene.map((x) => vrednost(x.izraz)).sort((u, v) => u - v);
    const ys = p.resitve.map(vrednost).sort((u, v) => u - v);
    return xs.length === ys.length && xs.every((x, i) => blizu(x, ys[i]));
  }
  if (p.interval) {
    const ivs = interval(p.interval);
    const nl = (r.numberLine?.intervals || []).map((iv) => (iv.point ? { point: stevilo(iv.point) } : { lo: iv.lo == null ? -Infinity : stevilo(iv.lo), hi: iv.hi == null ? Infinity : stevilo(iv.hi), loClosed: !!iv.loClosed, hiClosed: !!iv.hiClosed }));
    if (!nl.length) return false;
    const tocke = [...ivs.flatMap((iv) => [iv.lo, iv.hi]), ...Array.from({ length: 81 }, (_, i) => -10 + i * 0.25)].filter(Number.isFinite).flatMap((x) => [x, x - 1e-6, x + 1e-6]);
    return tocke.every((x) => vMnozici(ivs, x) === vMnozici(nl, x));
  }
  if (p.sistem) {
    const dobljene = pari(a);
    if (dobljene.some((x) => !x)) return false;
    const skupine = [];
    for (const x of dobljene) {
      if (!skupine.length || x.ime in skupine[skupine.length - 1]) skupine.push({});
      skupine[skupine.length - 1][x.ime] = vrednost(x.izraz);
    }
    return skupine.length === p.sistem.length && p.sistem.every((s) => skupine.some((g) => Object.entries(s).every(([k, v]) => blizu(g[k], vrednost(v)))));
  }
  if (p.izraz) {
    const izraz = texToText(a).replace(/^\s*[a-zA-Z]'\s*\(\s*[a-z]\s*\)\s*=\s*/, "").replace(/,\s+[a-z]\s+.*$/, "");
    return equalNumerically(parse(prep(izraz)), parse(prep(p.izraz)));
  }
  if (p.periodicno) {
    const dobljene = pari(a.replace(/,\s*\\quad\s*k\s*\\in\s*\\mathbb\{Z\}/, ""));
    if (dobljene.some((x) => !x)) return false;
    const tau = 2 * Math.PI;
    const v0 = dobljene.flatMap((x) => [0, 1, -1].map((k) => compile(parse(prep(x.izraz)))({ k }))).map((x) => ((x % tau) + tau) % tau);
    const ys = p.periodicno.map(vrednost);
    return ys.every((y) => v0.some((x) => blizu(x, y))) && v0.every((x) => ys.some((y) => blizu(x, y)));
  }
  return false;
}

const vrstice = [];
let resene = 0;
let napacne = 0;
for (const n of naloge) {
  let r;
  try {
    r = solve(n.naloga, n.cilj ? { goal: n.cilj } : {});
  } catch (err) {
    r = { ok: false, reason: `izjema: ${err.message}` };
  }
  let ok = false;
  if (r.ok) {
    try {
      ok = pravilno(n, r);
    } catch {
      ok = false;
    }
  }
  const izid = !r.ok ? "AI" : ok ? "rešeno" : "NAPAČNO";
  if (r.ok && ok) resene++;
  if (r.ok && !ok) napacne++;
  vrstice.push({ id: n.id, naloga: n.naloga, izid, status: r.status || null, odgovor: r.answer?.tex || r.reason });
}
for (const v of vrstice) console.log(`${v.id}\t${v.izid}\t${v.status ?? ""}\t${v.naloga}\t${v.odgovor}`);
const vse = naloge.length;
console.log(`\n${OSNOVA ? "osnovni reševalnik (solvecore.js)" : "zaslon Skeniraj (resi.js)"}:`);
console.log(`  rešene brez AI in pravilne: ${resene}/${vse} = ${Math.round((100 * resene) / vse)} % (večje je boljše, cilj ≥ 90 %)`);
console.log(`  rešene brez AI, a napačne: ${napacne} (manjše je boljše, cilj 0)`);
console.log(`  prepuščene AI: ${vse - resene - napacne} (manjše je boljše)`);
if (arg("--json")) fs.writeFileSync(arg("--json"), JSON.stringify({ osnova: OSNOVA, vse, resene, napacne, vrstice }, null, 2));
process.exitCode = napacne ? 1 : 0;
