// Skeniranje nalog (zaslon »Skeniraj«, public/scan/):
//   POST /api/students/:id/scan/read   { image: dataURL }  → { problems: [{ text, tex, goal, given?, sought?, unclear? }] }  prepis s fotografije
//        (nejasen znak je [?] v text/given, unclear = možnosti za vsako oznako v text; public/scan/nejasno.js)
//   POST /api/students/:id/scan/solve  { text, goal?, given?, sought? } → { solution }       AI rešitev po korakih
// Večino nalog reši brez AI že vmesnik (public/scan/solvecore.js). AI pride na vrsto le pri nalogah, ki jih
// ta ne zna (koreni, logaritmi, trigonometrija, integrali …). AI rešitev strežnik preveri z isto kodo kot vmesnik
// (public/scan/verify.js); vsaka rešitev dobi enega od petih statusov (public/scan/status.js), »Preverjeno« samo z dokazom.
import { AI_JSON } from "./instruktor/ai-oznaka.js";
import { getClient, isMockMode, quickParams, MODEL, MODEL_MID, errorText, apiErrorCode } from "./instruktor/claude.js";
import { verifyAi, normalizeSet, zaokrozenRacun, kindOfText, parseIntegral, parseLimit, bezKonstante, vImenovalcu, krajisceBlizu } from "../public/scan/verify.js";
import { prep, splitSystem, kombinatorika, argumentiKlica, mesanaStevila } from "../public/scan/solvecore.js";
import { parse, splitTop, freeVars } from "../public/graph/math.js";
import { cleanUnclear, unclearCount, hasUnclear, normalizeUnclear } from "../public/scan/nejasno.js";
import { preimenujIndeks } from "../public/scan/neznanka.js";
import { casCheck } from "./cas.js";
import { STATUSES } from "../public/scan/status.js";
import { preveriPodatke, cleanRacun, iskanaKolicina } from "../public/scan/podatki.js";
import { zJedrom } from "./scan-jedro.js";
import { stopinjeNeznanke } from "../public/scan/natancnost.js";
import { prepisi, dvoumenOklepaj, periodicnoVOdgovoru } from "../public/scan/periodicna.js";

// AI rešitev preverita dve neodvisni kodi: public/scan/verify.js (točna algebra za polinome, sicer numerika) in
// SymPy (server/cas.js). SymPy je odločilen, kadar se odloči (true/false); kadar ne zna (null), velja verify.js.
// Ujame tudi rešitve izven numeričnega iskanja (|x| > 10⁶) in točne vrednosti (√2 proti 1,414).
// Status (public/scan/status.js): »verified« samo, ko SymPy ali točna algebra dokaže celotno množico rešitev;
// numerična potrditev je največ »numeric«, sistem in periodične rešitve brez dokaza popolnosti »partial« (AUDIT-001).
// verified: true samo pri statusu »verified« (stari odjemalci prikažejo značko »preverjeno« le takrat).
// Pri nalogi s podatki (given) besedilo ni naloga, ki bi jo koda razumela. Pri »S=?« AI vrne še »check« (vrednosti in
// formule), ki ga public/scan/podatki.js sam preračuna: račun drži → »partial«, ne drži → »wrong« (in ponovitev);
// postavitve naloge (ali so formule prave) koda ne preveri. Druge naloge s podatki ostanejo »unverified«.
const ROUNDED = /\d\.\d|≈|~|approx|\d\s*[eE][+-]?\d|[*·×]\s*10\s*\^|·\s*10[⁰¹²³⁴⁵⁶⁷⁸⁹⁻]/;
const periodicClaim = (sol) => (sol?.solutions || []).some((s) => /(?<![A-Za-z])k(?![A-Za-z])/.test(String(s)));
// AUDIT-106: decimalna vejica v rešitvi enačbe. Seznam rešitev gre v SymPy ločen z vejicami, zato je worker »1,5« bral
// kot rešitvi 1 in 5 (lažno »Napačno«); lokalno preverjanje pa pri vejici ne pozna tolerance zaokrožitve (»0,33« za 1/3).
// Niz z eno samo vejico, ki je na vrhnji ravni in tik med števkama (»1,5«, »- 0,25«, »1.234,5«, »1,5·10^3«,
// »0,5*sqrt(2)«, »1,5π«), dobi za oba motorja decimalno piko, kadar ga razčlenjevalnik lokalnega preverjanja (parse(prep(…)),
// kot fnOf v public/scan/verify.js) s piko prebere kot izraz brez neznank; null, če niz ni tak. Z neznanko (»0,5+2k«,
// »1,5 cm«, »1,5x«) ostane dvoumen: pri periodičnih rešitvah s piko (»0.17+2k«) koda že zdaj ne sodi zanesljivo.
// Predpona »x =«, »x_1 =«, »x_{1,2} =«, »x_1,2 =«; indeks z vejico (skupina 1) napove dve rešitvi v istem nizu.
const PREDPONA = /^\s*[a-zA-Z](?:_\{?\d+(,\d+)?\}?)?\s*=(?!=)/;
const brezPredpone = (x) => String(x).replace(PREDPONA, "").trim(); // »x = 2«, »x_{1,2} = ±2« → »2«, »±2«
const dveResitvi = (x) => Boolean(PREDPONA.exec(String(x))?.[1]);
function decimalnaPika(s) {
  const t = prep(s); // »1.234,5« → »1234,5«
  // ena vejica, na vrhnji ravni, med števkama in brez drugega števila tik ob tem (»1,5.2«, »1,5 2«)
  if (t.split(",").length !== 2 || !/(?<![\d.]\s*)\d+,\d+(?!\s*[\d.])/.test(t) || splitTop(t, ",").length !== 2) return null;
  const d = t.replace(",", ".");
  try {
    const n = parse(d);
    return n.k !== "cmp" && freeVars(n).size === 0 ? d : null;
  } catch {
    return null;
  }
}
// Vsaka druga vejica ob števki je lahko decimalna ali ločilo: tik med števkama ali pred periodo (»1,5,2«, »0,5+2k«,
// »0,(3)«, »sqrt(2,25)«, »log(8,2)«, »1,234.5«, »2,0.5«: lokalno preverjanje take vejice bere kot decimalne) in s presledkom
// na vrhnji ravni, kadar bi števili ob njej skupaj lahko bili eno število (»1, 5«, »-2, 3«, »1.234, 5«). Koda ne sodi.
// Ločilo je vejica pred predznakom, črko ali izrazom v oklepaju (»3,-2«, »x_1=2,x_2=3«, »1,pi«, »1/2,(3-sqrt(5))/2«:
// decimalni del je iz števk), vejica s presledkom ob decimalni piki (»1.5, 2.5«) in vejica s presledkom v oklepaju
// (argumenta, »log(7, 5)«): ostane, kot je bilo.
const enoStevilo = (s) => /^\d+,\d+$/.test(prep(s)); // »1,5«, »1.234,5« (prep: »1234,5«), ne »1.5,2.5«
function dvoumnaVejica(s) {
  if (/\d,(?:\d|\(\d+\))/.test(s)) return true;
  return splitTop(s, ",").some((p, i, a) => {
    const [l, d] = [i > 0 && a[i - 1].match(/([\d.]*\d)\s*$/), p.match(/^\s*(\d[\d.]*)/)];
    return l && d && enoStevilo(`${l[1]},${d[1]}`);
  });
}
const neSodi = () => ({ verified: false, reason: "parse", status: "unverified" });
// Neznanke, kot jih vidi lokalno preverjanje (brez konstant in imen funkcij); prazno, če zapisa ne prebere.
function neznanke(t) {
  try {
    return freeVars(parse(prep(kombinatorika(String(t ?? "")))));
  } catch {
    return new Set();
  }
}
// AUDIT-127: decimalna vejica v besedilu naloge (»sin(pi*x)=0,5«, »log(x+0,5)=0«). Worker jo pretvori v piko le, če v
// besedilu ni druge vejice, v klicu z dvema argumentoma (log, root …) pa je vejica ločilo; lokalno je vejica v oklepaju
// nepreverljiva (AUDIT-101). Branje s piko (vsaka vejica tik med števkama, razen v kombinatoriki) je zanesljivo, kadar je
// vsaka taka vejica na vrhnji ravni ali v znani funkciji z enim argumentom. Drugje (log, oklepaj, neznano ime, vrhnja
// raven sistema) je lahko tudi ločilo: presodimo obe branji in sodimo le, če se ujemata. Kombinatorika, root, max, min, atan2,
// gcd, lcm in mod imajo vedno dva argumenta: tam je vejica ločilo.
// Le znane funkcije z enim argumentom so nedvoumne (vejica v njih je decimalna). Vsako drugo ime (log, »binom«, »D«,
// »f«, »x(…)«) je lahko klic z dvema argumentoma ali zmnožek: obe branji (pregled: neznano ime ni dokaz za decimalno).
const ENOARG = /^(?:sin|cos|tan|tg|cot|ctg|sec|csc|arcsin|arccos|arctan|arctg|arccot|arcctg|asin|acos|atan|acot|sinh|cosh|tanh|coth|arsinh|arcosh|artanh|asinh|acosh|atanh|sqrt|cbrt|ln|lg|exp|abs|sgn|sign|floor|ceil|round)$/i;
// vedno dva argumenta (vejica je ločilo): kombinatorika in funkcije, ki brez drugega argumenta ne obstajajo
const KOMBINATORIKA = /^(?:nCr|nPr|C|V|binom|binomial|Binomial|root|Root|nthRoot|nthroot|max|min|Max|Min|MAX|MIN|atan2|gcd|lcm|GCD|LCM|mod|Mod|pow|power|hypot|Rational)$/;
function branjeSPiko(text, kind) {
  const t = String(text);
  if (!/\d,\d/.test(t)) return null;
  let dvoumno = false;
  let out = "";
  const sklad = []; // ime funkcije za vsak odprt oklepaj ("" brez imena)
  for (let i = 0; i < t.length; i++) {
    const c = t[i];
    if (c === "(") sklad.push(/([A-Za-z_]\w*)\s*(?:\^\s*\d+|[²³])?\s*$/.exec(t.slice(0, i))?.[1] || "");
    else if (c === ")") sklad.pop();
    if (c === "," && /\d/.test(t[i - 1] || "") && /\d/.test(t[i + 1] || "")) {
      const ime = sklad.at(-1);
      if (ime !== undefined && KOMBINATORIKA.test(ime)) {
        out += c;
        continue;
      }
      if (ime === undefined ? kind === "system" : !ENOARG.test(ime)) dvoumno = true;
      out += ".";
      continue;
    }
    out += c;
  }
  return out === t ? null : { besedilo: out, dvoumno };
}
// Interval z decimalno vejico (»(-oo, 0,33)«, AUDIT-128): v oklepaju, kjer je ločilo vejica s presledkom, je vejica tik med
// števkama decimalna; zunaj oklepajev (»x<0,33«) tudi. »(0,1)« brez presledka ostane interval od 0 do 1.
function intervalSPiko(value) {
  const v = String(value ?? "");
  if (!/\d,\d/.test(v)) return value;
  if (!/[()[\]]/.test(v)) return v.replace(/(\d),(\d)/g, "$1.$2");
  return v.replace(/([([\]])([^()[\]]*)([)\][])/g, (m, a, b, c) => (/,\s/.test(b) ? a + b.replace(/(\d),(\d)/g, "$1.$2") + c : m));
}
// Neznanke naloge, kot jih vidi lokalno preverjanje; null, če zapisa ne prebere (takrat ne sklepamo ničesar).
function neznankeAliNull(t) {
  try {
    return freeVars(parse(prep(kombinatorika(String(t ?? "")))));
  } catch {
    return null;
  }
}
// AUDIT-183: edina neznanka naloge ni tista, ki jo preverjanje vstavlja (privzeto x, AI ime odreže na 2 znaka). Ime z
// indeksom (»V_1^2 = 4«) dosledno preimenujemo v svežo črko (public/scan/neznanka.js), pri eni črki (»a^2 = 4« z
// »variable: x«) pa vstavljamo v to črko. Brez tega je »2« veljal za napačno rešitev, »ni rešitve« pa za potrjeno.
// e, i, E, I izpustimo: SymPy in lokalno preverjanje ju bereta različno (konstanta, imaginarna enota).
function edinaNeznanka(text, sol, kind) {
  if ((kind !== "equation" && kind !== "inequality") || !sol) return null;
  const vs = neznankeAliNull(text);
  if (!vs || vs.size !== 1) return null;
  const [ime] = vs;
  // »V_n^2 = 16«, »C_n^2«, »P_n = 6«: s črko v indeksu je to lahko kombinatorika (variacije, kombinacije, permutacije
  // n elementov), ne potenca neznanke; branje je dvoumno, zato ne sodimo (neodvisni pregled 10. 12.).
  if (/^[CVP]_[A-Za-z]/.test(ime)) return { neSodi: true };
  if (/^[a-df-hj-zA-DF-HJ-Z]$/.test(ime)) return sol.variable === ime ? null : { text, sol: { ...sol, variable: ime } };
  const sols = Array.isArray(sol.solutions) ? sol.solutions : [];
  const p = preimenujIndeks(ime, [text, typeof sol.value === "string" ? sol.value : "", ...sols.map((x) => String(x ?? ""))]);
  if (!p) return null;
  const [t, value, ...nove] = p.besedila;
  const po = neznankeAliNull(t);
  if (!po || po.size !== 1 || !po.has(p.crka)) return null;
  return { text: t, sol: { ...sol, variable: p.crka, ...(typeof sol.value === "string" ? { value } : {}), ...(Array.isArray(sol.solutions) ? { solutions: nove } : {}) } };
}
// Mešano število v odgovoru modela (»2 1/2«, »2\frac{1}{2}«) je vsota kot v nalogi (AUDIT-105), ne zmnožek (AUDIT-425).
const mesanOdgovor = (sol) => ({
  ...sol,
  ...(typeof sol?.value === "string" ? { value: mesanaStevila(sol.value) } : {}),
  ...(Array.isArray(sol?.solutions) ? { solutions: sol.solutions.map((x) => (typeof x === "string" ? mesanaStevila(x) : x)) } : {}),
});
// I-09: jedro kot druga, neodvisna sodba (server/scan-jedro.js; stikalo EVKLID_JEDRO_SKENER, privzeto izklopljeno)
export async function verifyAiFull(text, sol0, opts = {}) {
  // Periodična decimalna števila (AUDIT-326): »0.(6)«, »0.\overline{6}« → točen ulomek. Zapis z oklepajem je lahko tudi
  // zmnožek s piko (»2.(3)« v nalogi, »1.5(2)« v odgovoru): koda sodi le, kadar vsa branja dajo isto.
  const odg = periodicnoVOdgovoru(mesanOdgovor(sol0));
  const per = prepisi(text);
  if (!odg || !per.ok) return neSodi();
  if (!per.najdeno && !odg.zmnozek) return verifyAiFullBesedilo(text, odg.sol, opts);
  const besedila = [per.niz, ...(dvoumenOklepaj(text) ? [prepisi(text, { oklepaj: false }).niz] : [])];
  const odgovori = [odg.sol, ...(odg.zmnozek ? [odg.zmnozek] : [])];
  let prvi = null;
  for (const t of besedila)
    for (const s of odgovori) {
      const r = await verifyAiFull1(t, s, opts);
      if (!prvi) prvi = r;
      else if (r.status !== prvi.status) return zJedrom(neSodi(), mesanaStevila(per.niz), odg.sol, opts.jedro);
    }
  // jedro enkrat, na periodičnem branju (števci senčnega načina štejejo en klic)
  return zJedrom(prvi, mesanaStevila(per.niz), odg.sol, opts.jedro);
}
async function verifyAiFullBesedilo(text, sol, opts) {
  const r = await verifyAiFull1(text, sol, opts);
  return zJedrom(r, mesanaStevila(text), sol, opts.jedro);
}
async function verifyAiFull1(text, sol, opts) {
  text = mesanaStevila(text);
  // »cos(x°) = 0« z »90° + 180°·k«: x = 90 + 180k (MAT-22)
  const vStopinjah = stopinjeNeznanke(text, sol);
  if (vStopinjah !== sol) ({ sol, opts } = { sol: vStopinjah, opts: { ...opts, stopinje: true } }); // »2 1/2 + 1 1/4«: mešano število v nalogi je vsota, ne zmnožek (AUDIT-105)
  const kind0 = kindOfText(text) ?? sol?.kind;
  // AUDIT-182: enačba ali neenačba brez neznanke (»C_{10}^{3} = 120« po prepisu 120 = 120) je trditev, ne naloga za
  // reševanje: seznam rešitev (prazen, »1«) o njej ne pove ničesar, zato ni ne »Napačno« ne »Preverjeno«.
  if ((kind0 === "equation" || kind0 === "inequality") && neznankeAliNull(text)?.size === 0) return neSodi();
  const ena = edinaNeznanka(text, sol, kind0);
  if (ena?.neSodi) return neSodi();
  if (ena) ({ text, sol } = ena);
  // AUDIT-181: odvod izraza brez neznank (»C(10,3)« = 120) je vedno 0, zato preverjanje odvoda ne dokaže, da je AI rešil
  // nalogo, ki jo je učenec dal (9. 12.: »C(10,3)« → odvod 0 s »Preverjeno«). Ne sodimo: »Nepreverjeno«.
  if (kind0 === "derivative" && !neznanke(text).size) return neSodi();
  if (kind0 === "inequality" && sol?.value) sol = { ...sol, value: intervalSPiko(sol.value) };
  const branje = branjeSPiko(text, kind0);
  if (branje) {
    const a = await verifyAiFull0(branje.besedilo, sol, opts);
    if (!branje.dvoumno) return a;
    const b = await verifyAiFull0(text, sol, opts);
    return a.status === b.status ? a : neSodi();
  }
  return verifyAiFull0(text, sol, opts);
}
async function verifyAiFull0(text, sol, opts) {
  const kind = kindOfText(text) ?? sol?.kind;
  if (kind === "equation" && Array.isArray(sol.solutions)) {
    const gole = sol.solutions.map(brezPredpone);
    const pike = gole.map(decimalnaPika);
    // Kjer je branje dvoumno, koda ne sodi: ne »Napačno« ne »Preverjeno« na podlagi ugibanja.
    if (gole.some((g, i) => !pike[i] && dvoumnaVejica(g))) return neSodi();
    if (pike.some(Boolean)) {
      const r = await presodi(text, { ...sol, solutions: gole.map((g, i) => pike[i] ?? g) }, opts);
      // »x_{1,2} = 1,5«: indeks napove dve rešitvi, zato je »1,5« lahko dvojna rešitev 1,5 ali rešitvi 1 in 5 (krog 2).
      const dvojno = sol.solutions.some((s, i) => pike[i] && dveResitvi(s));
      if (r.status !== "wrong" && !dvojno) return r;
      // »Napačno« samo z dokazom: »1,5« je lahko tudi seznam 1 in 5 ((x−1)(x−5)=0). Ostane, če je napačno tudi to branje;
      // pri »x_{1,2} = 1,5« enako velja tudi »Preverjeno« ali »Numerično« le, če ga da tudi branje kot seznam.
      const seznam = await presodi(text, { ...sol, solutions: gole.flatMap((g, i) => (pike[i] ? g.split(",") : [g])) }, opts);
      return seznam.status === r.status ? r : { verified: false, reason: "unknown", status: "unverified" };
    }
  }
  const r = await presodi(text, sol, opts);
  // Račun brez neznank (»arith«) z besedo, ki je koda ne razume (»15 % od 240«: razčlenjevalnika bereta »od« kot zmnožek
  // neznank o·d, ki jih rezultat nima): besedila koda ni prebrala kot račun, zato »Napačno« ni dokazano.
  if (r.status === "wrong" && kind === "arith") {
    const v = neznanke(sol.value);
    const tuje = [...neznanke(text)].filter((x) => /^[A-Za-z]$/.test(x) && !v.has(x)).join("");
    // beseda: vsaj dve taki črki, ločeni s presledkom od števil ali drugih besed, ne ob računski operaciji. Ime funkcije
    // (»Abs(-3)«, »ceiling(2.1)«: SymPy ga razume) in zmnožek neznank (»2ab - 2ab«, »ab - ab«) nista beseda. Oklepaj za
    // presledkom besede ne izključi: »15 % od (240)« = 36 bi sicer dobil lažno »Napačno«; »Abs (-3)« ostane brez sodbe.
    const beseda = new RegExp(`(?<![-+*/^=(·×]\\s*)(?<!\\S)[${tuje}]{2,}(?!\\S)(?!\\s*[-+*/^=)·×])`);
    if (tuje && beseda.test(String(text))) return neSodi();
  }
  return r;
}
async function presodi(text, sol, { cas = true, stopinje = false } = {}) {
  const num = verifyAi(text, sol);
  // Neberljiv člen seznama rešitev: ne sodimo, tudi če SymPy preostale sprejme (AUDIT-132).
  if (num.neberljivo) return neSodi();
  // Točna rešitev, pri kateri je imenovalec 0: dokaz, da ni rešitev (AUDIT-129), SymPy po krajšanju tega ne vidi.
  if (num.zunajObmocja) return { verified: false, reason: "wrong", cas: "imenovalec je 0", status: "wrong" };
  const c = cas ? await casScan(text, sol).catch(() => ({ ok: null })) : { ok: null };
  if (c.ok === true) {
    // Neznanka v stopinjah: SymPy popolnost periodičnih rešitev preveri le na [−20, 20], kjer v stopinjah ni nobene ničle;
    // lokalno »manjka« ali »ne drži« ima prednost: ne potrdimo (pregled MAT-22)
    if (stopinje && (num.reason === "missing" || num.reason === "wrong")) return { verified: false, reason: "unknown", status: "unverified" };
    // Lokalno negotovo zaradi plavajoče vejice (ničla ali pol tik ob rešitvi): potrdi le simbolni dokaz SymPy (MAT-04)
    if (num.negotovo && c.how !== "symbolic") return { verified: false, reason: "unknown", status: "unverified" };
    // Motorja se ne strinjata: točna lokalna algebra je trditev ovrgla, SymPy pa jo je sprejel (lahko le s preizkusom
    // v točkah ali s toleranco zapisa, worker.py is_zero / decimals_tol). Ne potrdimo: »Nepreverjeno« (PV-02).
    if (num.exact) return { verified: false, reason: "unknown", status: "unverified" };
    // Zaokrožene rešitve, ki jih SymPy sprejme s toleranco, lokalno pa nekaj ničel ostane nepokritih (ena »0,3« za
    // 0,31 in 0,34): ne potrdimo (AUDIT-130).
    if (sol?.kind === "equation" && num.reason === "missing" && ROUNDED.test(JSON.stringify(sol?.solutions))) return { verified: false, reason: "unknown", status: "unverified" };
    // SymPy pri periodičnih rešitvah preveri popolnost samo na [−20, 20] (worker.py solve_one): »delno«.
    // Zaokroženo decimalno število (1.414) SymPy sprejme s toleranco (worker.py decimals_tol): to je približek,
    // »Preverjeno« ostane le, če ga točna algebra potrdi kot točno vrednost (2.5).
    // Približek je tudi »≈ 1414«, znanstveni zapis (2e6, 2*10^6, 2·10⁶) in »approx«: SymPy jih sprejme s toleranco.
    const rounded = ROUNDED.test(JSON.stringify([sol?.solutions, sol?.value])) && num.status !== "verified";
    // SymPy, ki je odločil le s števili ali v naključnih točkah (worker how ≠ symbolic, PV-03), ni dokaz: »numerično«,
    // razen če je lokalna točna algebra odgovor dokazala.
    const sampled = c.how !== "symbolic" && num.status !== "verified"; // brez how ni dokaza: največ numerično
    const status = sol?.kind === "equation" && periodicClaim(sol) ? "partial" : rounded || sampled ? "numeric" : "verified";
    return { verified: status === "verified", reason: status === "verified" ? null : "unknown", status };
  }
  // Zaokrožena krajišča neenačbe SymPy primerja točno in zavrne. Kadar je lokalni dokaz (Sturm) vse drugo dokazal in
  // je numeričen le zaradi zaokroženih krajišč (num.rounded), velja »numerično«; izid same mreže točk ne prevlada.
  if (c.ok === false && sol?.kind === "inequality" && num.rounded && num.status === "numeric") {
    return { verified: false, reason: "unknown", status: "numeric" };
  }
  // SymPy po krajšanju (x²/x = 0) trdi, da manjka rešitev, pri kateri je imenovalec 0: ta ni rešitev (AUDIT-129).
  const manjkaSympy = /^manjka rešitev (.+)$/.exec(c.why || "");
  if (c.ok === false && sol?.kind === "equation" && manjkaSympy && vImenovalcu(text, /^[a-zA-Z]$/.test(sol?.variable || "") ? sol.variable : "x", manjkaSympy[1].trim()) && num.reason !== "missing" && num.reason !== "wrong") {
    return { verified: false, reason: "unknown", status: "unverified" };
  }
  // Zaokroženo krajišče neenačbe v zapisu »x < 0.33«, ki ga lokalno ne preberemo: SymPy ga primerja točno, zato brez
  // lokalne presoje ni »Napačno« (AUDIT-128). Kar lokalno preberemo (mreža, Sturm), ostane, kot je bilo.
  // Krajišče, ki je dlje od pol zadnjega mesta (»x < 0.5« za 3x < 1), ostane »Napačno«.
  if (c.ok === false && sol?.kind === "inequality" && ROUNDED.test(String(sol?.value ?? "")) && num.reason === "parse" && krajisceBlizu(text, /^[a-zA-Z]$/.test(sol?.variable || "") ? sol.variable : "x", sol.value) !== false) {
    return { verified: false, reason: "unknown", status: "unverified" };
  }
  if (c.ok === false) {
    const missing = num.reason === "missing" || /^manjka rešitev/.test(c.why || "");
    // Nasprotje v drugo smer (AUDIT-106): SymPy pravi »X ni rešitev«, lokalna točna algebra pa je dokazala celo množico
    // rešitev (status »verified«: vsaka navedena vrednost točno reši enačbo in nobena ne manjka). Motorja sta zapis
    // prebrala različno (»1 000«): ne sodimo. Ne velja za »manjka rešitev« in ne za numerično lokalno potrditev.
    if (!missing && sol?.kind === "equation" && num.status === "verified" && / ni rešitev$/.test(c.why || "")) return { verified: false, reason: "unknown", status: "unverified" };
    return { verified: false, reason: missing ? "missing" : "wrong", missing: num.missing || [], cas: c.why, status: "wrong" };
  }
  const status = num.status || (num.verified ? "numeric" : "unverified");
  if (status === "verified") return { verified: true, reason: null, status };
  return { verified: false, reason: num.verified ? "unknown" : num.reason, ...(num.missing ? { missing: num.missing } : {}), status };
}
// boljši status prej (za izbiro med prvim in ponovljenim odgovorom)
const statusRank = (s) => STATUSES.length - STATUSES.indexOf(s || "unverified");

// Zapis za SymPy (server/cas/worker.py). Tam je log brez osnove ln, v šoli in v public/graph/math.js pa desetiški,
// zato log(x) → lg(x); log_b(x), log_(b)(x), log_{b}(x) → log(x, b) (tako ga piše READ_PROMPT); √2 → sqrt(2).
// Z imeni spremenljivk sistema še implicitno množenje (xy → x*y; worker bi »xy« prebral kot eno ime). Pregled #935.
// Imena kalkulatorja, ki jih SymPy ne pozna (prep v solvecore jih napiše): nCr(n, k) → binomial(n, k),
// nPr(n, k) → factorial(n)/factorial(n-k), logb(a, b) → log(a, b); C(n, k) in V(n, k) s celima številoma prav tako
// (sicer jih SymPy bere kot neznano funkcijo). casText je le za preverjanje, ne gre ne učencu ne AI.
const CAS_KLIC = /(?<![A-Za-z_])(nCr|nPr|logb)\s*\(/g;
function casKlici(s) {
  let out = "";
  let i = 0;
  for (const m of s.matchAll(CAS_KLIC)) {
    if (m.index < i) continue;
    const k = argumentiKlica(s, m.index + m[0].length);
    if (!k) break;
    if (k.args.length !== 2) continue;
    const [a, b] = k.args.map((x) => casKlici(x).trim());
    out += s.slice(i, m.index) + (m[1] === "nCr" ? `binomial(${a}, ${b})` : m[1] === "nPr" ? `(factorial(${a})/factorial((${a})-(${b})))` : `log(${a}, ${b})`);
    i = k.end;
  }
  return out + s.slice(i);
}

export function casText(text, names = []) {
  let t = casKlici(kombinatorika(String(text))).replace(/√\s*\(/g, "sqrt(").replace(/√\s*([0-9]+(?:[.,][0-9]+)?|[a-zA-Z])/g, "sqrt($1)");
  const head = /(?<![A-Za-z_])log(?:_(?:\{([^{}]+)\}|\(([^()]+)\)|([0-9]+|[a-zA-Z])))?\s*\(/y;
  let out = "";
  for (let i = 0; i < t.length; ) {
    head.lastIndex = i;
    const m = head.exec(t);
    if (!m) {
      out += t[i++];
      continue;
    }
    let depth = 1;
    let j = head.lastIndex;
    for (; j < t.length && depth; j++) depth += t[j] === "(" ? 1 : t[j] === ")" ? -1 : 0;
    if (depth) return t; // brez zaklepaja: pustimo, SymPy javi napako (ok: null)
    const inner = casText(t.slice(head.lastIndex, j - 1), names);
    const base = m[1] ?? m[2] ?? m[3];
    let d = 0;
    const comma = [...inner].some((c) => ((d += c === "(" ? 1 : c === ")" ? -1 : 0), c === "," && d === 0));
    out += base ? `log(${inner}, ${base})` : comma ? `log(${inner})` : `lg(${inner})`;
    i = j;
  }
  if (names.length) out = out.replace(/(?<![A-Za-z_])[a-z]{2,3}(?![A-Za-z_(])/g, (w) => ([...w].every((c) => names.includes(c)) ? [...w].join("*") : w));
  return out;
}

// Rešitve sistema kot skupine »x=3, y=4«: ena rešitev na niz ali več v enem nizu (»x=3, y=4; x=4, y=3«);
// nova skupina se začne, ko se ime ponovi. null = zapisa ne razumemo.
function systemGroups(solutions) {
  const groups = [];
  for (const s of solutions) {
    let cur = null;
    let d = 0;
    let part = "";
    const parts = [];
    const str = String(s);
    for (let i = 0; i < str.length; i++) {
      const c = str[i];
      d += c === "(" || c === "[" || c === "{" ? 1 : c === ")" || c === "]" || c === "}" ? -1 : 0;
      // decimalna vejica (»x=0,33; y=0,33«) ni ločilo (AUDIT-128): vejica med števkama ostane v vrednosti
      if (d === 0 && (c === ";" || (c === "," && !(/\d$/.test(part) && /^\d/.test(str[i + 1] || ""))))) (parts.push(part), (part = ""));
      else part += c;
    }
    parts.push(part);
    for (const p of parts.map((x) => x.trim()).filter(Boolean)) {
      const m = /^([a-zA-Z])\s*=(?!=)\s*(.+)$/.exec(p);
      if (!m) return null;
      if (!cur || cur.has(m[1])) groups.push((cur = new Map()));
      cur.set(m[1], m[2].trim());
    }
  }
  return groups;
}

async function casScan(text, sol) {
  const v = /^[a-zA-Z]$/.test(sol?.variable || "") ? sol.variable : "x";
  // integral in limito po zapisu naloge (public/scan/verify.js kindOfText), ne po vrsti, ki jo je dal AI
  const kind = kindOfText(text);
  if (kind === "integral") {
    const m = parseIntegral(text);
    if (!m || !sol?.value) return { ok: null };
    const f = casText(prep(m.f));
    if (m.a !== undefined) return casCheck("int", [f, m.x, casText(prep(m.a)), casText(prep(m.b)), casText(prep(sol.value))]);
    const F = bezKonstante(sol.value);
    return F ? casCheck("int", [f, m.x, casText(prep(F))]) : { ok: null };
  }
  if (kind === "limit") {
    const m = parseLimit(text);
    if (!m || !sol?.value) return { ok: null };
    return casCheck("limit", [casText(prep(m.f)), m.x, casText(m.point), casText(prep(sol.value))]);
  }
  const sols = (sol?.solutions || []).map(brezPredpone).filter(Boolean);
  if (sol?.kind === "equation") return casCheck("solve", [casText(prep(text)), v, sols.length ? sols.map((x) => casText(x)).join(", ") : "none"]);
  if (sol?.kind === "system") {
    const raw = (splitSystem(text) || String(text).split(/;|\n/).filter((x) => x.includes("="))).map((e) => prep(e));
    // Vse rešitve naenkrat (»x=3, y=4; x=4, y=3«), da SymPy preveri tudi popolnost; prej je sistem z več
    // rešitvami SymPy preskočil in odločila je numerika, ki popolnosti ne preveri (AUDIT-001).
    // »ni rešitve« / »no solution« kot besedilo je isto kot prazen seznam (worker: »none«).
    const given = (sol.solutions || []).filter((x) => !/^\s*((sistem\s+)?(ni|nima)\s+rešit(ev|ve)|(the\s+system\s+has\s+)?no\s+solutions?|none|∅|\{\s*\})\s*\.?\s*$/i.test(String(x)));
    const groups = systemGroups(given);
    // Periodične rešitve v sistemu (k ob π ali °, tudi »2k«) worker vstavi s prostim k in jih zavrne: tu ne odloča
    // (numerika: partial). Prost parameter k brez π ostane workerju.
    if (!raw.length || !groups || given.some((s) => /(?<![A-Za-z])k(?![A-Za-z])/.test(s) && /pi|π|°/.test(s))) return { ok: null };
    // Imena: iz rešitev in iz enačb (tudi »2x«, »4y«; ne »e«).
    const names = [...new Set([...groups.flatMap((g) => [...g.keys()]), ...(raw.join(" ").match(/(?<![A-Za-z_])[a-z](?![A-Za-z_(])/g) || [])])].filter((n) => n !== "e");
    const eqs = raw.map((e) => casText(e, names));
    const claim = groups.length ? groups.map((g) => [...g].map(([n, x]) => `${n}=${casText(x.replace(/(\d),(\d)/g, "$1.$2"))}`).join(", ")).join("; ") : "none";
    return casCheck("solve", [eqs.join(", "), names.join(", "), claim]);
  }
  // Račun brez neznank z zaokroženim decimalnim rezultatom: »value« sprejme zaokroženo decimalno število v mejah zapisa (1/3 = 0.33) kot številsko potrditev;
  // »equal« ga je zavrnil kot napačnega (N-01, skoraj-016/018/022).
  // Pogoji kot lokalno (verify.js zaokrozenRacun): golo decimalno število z vsaj dvema števkama, točna vrednost brez
  // kratkega decimalnega zapisa in toleranca, ki jo 53-bitni Float in relativna rezerva workerja ne prekrijeta
  // (15240740602.07, 1.2193263111263526*10^17 ostaneta pri strogem »equal«).
  const zaokrozeno = sol?.kind === "arith" && zaokrozenRacun(text, sol.value) > 0;
  if ((sol?.kind === "expression" || sol?.kind === "arith") && sol.value) return casCheck(zaokrozeno ? "value" : "equal", [casText(prep(text)), casText(prep(sol.value))]);
  // Neenačba (P3-3): obstoječa operacija »ineq« primerja množico rešitev s SymPy solveset (worker.py op_ineq).
  // Dvojne neenačbe (1 < x < 5) worker ne razčleni in vrne null (velja verify.js).
  if (sol?.kind === "inequality" && sol.value) return casCheck("ineq", [casText(prep(text)), v, casText(normalizeSet(sol.value))]);
  if (sol?.kind === "derivative" && sol.value) {
    const f = String(text).replace(/^\s*(d\/d[a-z]|\\[dt]?frac\s*\{\s*d\s*\}\s*\{\s*d\s*[a-z]\s*\}|f\(x\)\s*=)\s*/, "");
    return casCheck("diff", [casText(prep(f)), v, casText(prep(sol.value))]);
  }
  return { ok: null };
}
import { languagePrompt } from "./instruktor/prompt.js";
import { imageCallReserveUsd, callMaxUsd } from "./poraba/meje-ai.js";

const env = (k, d) => (process.env[k] === undefined || process.env[k] === "" ? d : process.env[k]);
// Branje matematike z rokopisa zahteva natančen model; ena fotografija je ~1500 žetonov.
const READ_MODEL = () => env("EVKLID_SCAN_MODEL", MODEL_MID);
const SOLVE_MODEL = () => env("EVKLID_SCAN_SOLVE_MODEL", MODEL_MID);
// Branje naloge za Inštruktorja (kamera v klepetu, j 17. 11.): privzeto hitri model inštruktorja (Haiku), ker učenec
// prepis pregleda in popravi, preden gre inštruktorju; strošek in izbira modela: docs/stroski-ai.md »Skener v Inštruktorju«.
const TASK_READ_MODEL = () => env("EVKLID_SCAN_TUTOR_MODEL", MODEL);
const MAX_IMAGE = 6 * 1024 * 1024;
const MAX_TEXT = 600;

const jsonFrom = (raw) => {
  try {
    return JSON.parse(raw.slice(raw.indexOf("{"), raw.lastIndexOf("}") + 1));
  } catch {
    return null;
  }
};
const textOf = (msg) => msg.content.filter((b) => b.type === "text").map((b) => b.text).join("");

export const READ_PROMPT =
  "The image shows a maths task (printed or handwritten) that a student photographed to get a step-by-step solution. " +
  "Transcribe every separate maths problem you can see, exactly as written (do not solve, do not fix mistakes, do not invent missing parts). " +
  "Look at the whole image first: the page may be turned sideways or upside down, and tasks may stand to the right of others. " +
  "A page often holds several tasks (numbered, side by side or one below another): list each of them, not only the first. Subtasks a), b), c) count as separate tasks when each has its own equation, inequality or expression (e.g. a later f(x)=3, f(x)=g(x) or f(x)<g(x)). " +
  'Make such a subtask self-contained: put in the formula of each named function as first written in the task, with its letters for unknown parameters, never a later line where the student has put in values found (log_a(x-1)=3, not f(x)=3 and not log_2(x-1)=3 with a value the student found; sqrt(x)<2-x, not f(x)<g(x)); keep the order and direction of every inequality sign, and if the subtask still has letters for unknown parameters, repeat the "given" of the task it belongs to. ' +
  "Exception: a line under a function where a number stands in place of f(x) or y (5=3*sqrt(x+2)-1) and that is not a step of the student's working is the subtask f(x)=5: list it as 3*sqrt(x+2)-1=5. When you list the function's own line, give it as written, f(x)=…, not only its right-hand side.\n" +
  "Give each task as originally stated, never a line of the student's working or a result: if a task is followed by its solution, give only the task; if only working is visible, give its first line. " +
  "If any maths is legible, never return an empty list: when unsure whether a line is a task, include it.\n" +
  "For each problem give:\n" +
  '- "text": the problem in calculator syntax: * for multiplication, / for division and fractions with parentheses ((x+1)/2), ^ for powers, sqrt(), abs(), sin(), ln(), log(), pi, e; ' +
  "decimal point as a dot; an equation with =, inequalities with <, >, <=, >=; a system as equations separated by ; ; a derivative as d/dx(...); an integral as ∫ f dx or ∫_a^b f dx; " +
  "a limit as lim_(x->a) f; a binomial coefficient (n choose k) or C_n^k as nCr(n,k); variations V_n^k as nPr(n,k); a factorial as n!; " +
  "a double inequality as a<x<b; a logarithm with its base as log_10(x), log_2(x), log_a(x). Keep the student's letters for variables. " +
  "Copy every base, index and exponent exactly as written: never replace a written digit by a letter (log_10 stays log_10, not log_a). " +
  "Read every sign and digit with care (x+b and x-b; 1, 4 and 7, which look alike in handwriting). If one is unclear, the student's next lines may help with a sign or a letter, but the task line always wins: never change a written value to match the working. " +
  // P3-5: nejasen znak ni ugibanje (public/scan/nejasno.js); učenec ga popravi pred reševanjem.
  "Never guess: if a digit, sign, letter, exponent, index or bracket of the task could really be read two ways (smudged, blurred, cut off at the edge, 1 or 7, + or -, x or a times sign) and nothing in the task itself settles it (the student's working may only confirm a sign or a letter, never a digit), " +
  'write [?] in its place in "text" and \\\\boxed{?} in "tex", and add "unclear": one list per [?], in the order they stand in "text", of what it could be (most likely first, at most 3, each as it would stand in "text", e.g. [["1","7"]]). ' +
  'An unclear value in "given" is written as [?] there too, not \\\\boxed{?} (no list); never put [?] in "sought". Mark only a real doubt: a clearly written character is never [?].\n' +
  "Coordinates of a point and the values in conditions are numbers unless a letter is clearly written.\n" +
  'Each "text" is one expression, one equation or one inequality (or a system): never chain several = or a definition and an inequality: give only the part that is the task (x^2>4 for h(x)=x^2>4, nCr(5,2) for nCr(5,2)=5!/(2!*3!)); a right-hand side that is working or a result is left out.\n' +
  '- "given": only if the task states data or conditions needed to solve it (a measured quantity with its unit such as a = 3 cm, m = 2 kg or α = 30°, ' +
  "a point on the graph, an asymptote, a pole, a zero, a domain, a value such as f(0)=5 or k=0, a set of allowed digits or elements such as {1,2,4,8}, also when written in a »dano:« / »podatki:« line, in a box or short notes beside the task that belong to it (not a theory, hint or example box), or only in the sentence): " +
  'a list of them in LaTeX, one each, with the meaning of the page, keeping every unit and writing a decimal comma as {,} (e.g. ["a = 3\\\\ \\\\mathrm{cm}", "b = 2{,}5\\\\ \\\\mathrm{cm}", "T(7,2)", "\\\\text{pol: } x=3", "f(0)=5"]). Never drop a value stated in the task; never add a value from the student\'s working or a result, never invent one, and leave out a bare domain such as x ∈ ℝ. Otherwise leave it out.\n' +
  '- "sought": what the task asks you to find is never data. If it is already "text" as <letter>=?, or it is what "goal" does to "text" (solve it, its zeros, simplify, factor, evaluate, differentiate), leave "sought" out. ' +
  'Otherwise (e.g. the angle at which the graph cuts the x-axis, the vertex of the parabola) write it in "sought" as one short phrase (LaTeX for maths), in the language of the language line below, e.g. in Slovene "\\\\text{kot, pod katerim graf seka os x}".\n' +
  "For a word or geometry problem without one equation or expression, give as \"text\" only the unknown asked for in calculator syntax as <letter>=? (e.g. P=?, v=?), never a sentence, and every stated value in \"given\". When the task asks for the formula of a function that is not written in it (e.g. read from its graph or from given points), \"text\" is its name and variable with =? (f(x)=?, g(x)=?, p(t)=?), never a general form such as a*(x-p)^2+q, and \"sought\" names the form asked for (e.g. \"\\\\text{predpis v temenski obliki}\"). A task with a written formula (izračunaj f(3), odvajaj f(x)=x^2, inverzna funkcija od f(x)=2x+1) keeps that formula in \"text\".\n" +
  '- "tex": the same problem in LaTeX.\n' +
  "Ignore task numbers (1., a)), the wording of instructions (but keep their conditions in \"given\") and crossed-out work. If the instruction says what to do (Razstavi / factor, Poenostavi / simplify, Izračunaj / evaluate, Odvajaj / differentiate), add \"goal\": factor|simplify|evaluate|derivative|solve; if there is neither such an instruction nor an equation or inequality to solve, leave \"goal\" out.\n" +
  'Return only JSON: {"problems":[{"text":"...","tex":"...","goal":"...","given":["..."],"sought":"...","unclear":[["...","..."]]}]} (most prominent problem first, at most 6). If no maths is readable: {"problems":[]}.\n' +
  // Fotografije, ki niso učno gradivo, zavrnemo (j, 2026-10-30); slike strežnik nikoli ne shrani.
  'Accept schoolwork even if people appear in the frame (book illustrations, a teacher at a whiteboard, hands). Only if a person or a private item is the main subject (face, selfie, ID or other personal document, private message) or it is a random scene, do not describe it and return only {"problems":[],"unrelated":true}. If unsure, read it.';

// lang: jezik aplikacije (j 14. 11. 2026: besede v »Podatki« so bile v angleščini). V svojem bloku za READ_PROMPT,
// da READ_PROMPT ostane enak za vse jezike (klic nima cache_control; slika je pred navodili).
export const readLangLine = (lang) => `Language line: write every word in "given" and "sought" (inside \\text{}) in ${languagePrompt(lang || "sl")}, never in English unless that is the language; keep maths, units and symbols as written.`;
export async function readMathPhoto({ imageBase64, mediaType = "image/jpeg", lang = "sl" }) {
  const model = READ_MODEL();
  if (isMockMode()) return { mock: true, problems: [], usage: null, model };
  const final = await getClient().messages.create({
    model,
    max_tokens: 2000, // več nalog na strani in njihovi podatki
    ...quickParams(model),
    messages: [
      {
        role: "user",
        content: [
          { type: "image", source: { type: "base64", media_type: mediaType, data: imageBase64 } },
          { type: "text", text: READ_PROMPT },
          { type: "text", text: readLangLine(lang) },
        ],
      },
    ],
  });
  const data = jsonFrom(textOf(final)) || {};
  return { problems: data.unrelated === true ? [] : cleanProblems(data.problems), unrelated: data.unrelated === true, usage: final.usage, model: final.model || model };
}

const GOALS = ["factor", "simplify", "evaluate", "derivative", "solve"];
export function cleanProblems(list) {
  return (Array.isArray(list) ? list : [])
    .filter((p) => p && typeof p.text === "string" && p.text.trim())
    .slice(0, 6)
    .map((p) => {
      const given = cleanGiven(p.given);
      const sought = cleanSought(p.sought);
      const text = normalizeUnclear(p.text).trim().slice(0, MAX_TEXT);
      const unclear = cleanUnclear(p.unclear, unclearCount(text));
      return {
        text,
        // »\b« iz neubežanega \boxed v JSON je znak backspace (JSON.parse): popravimo, da se oznaka izriše
        tex: typeof p.tex === "string" ? p.tex.replace(/\x08oxed/g, "\\boxed").trim().slice(0, MAX_TEXT * 2) : "",
        goal: GOALS.includes(p.goal) ? p.goal : null,
        ...(given.length ? { given } : {}),
        ...(sought ? { sought } : {}),
        ...(unclear.length ? { unclear } : {}),
      };
    });
}

// Pogoji naloge »določi parametre« (točka, asimptota, pol, ničla …): brez njih naloga ni rešljiva.
const MAX_GIVEN = 10; // fizikalne naloge imajo lahko več danih količin
const MAX_GIVEN_LEN = 160;
export function cleanGiven(list) {
  return (Array.isArray(list) ? list : [])
    .filter((g) => typeof g === "string" && g.trim())
    .slice(0, MAX_GIVEN)
    .map((g) => normalizeUnclear(g).replace(/\s+/g, " ").trim().slice(0, MAX_GIVEN_LEN)); // brez novih vrstic v pozivu
}
// Iskana količina (»kot, pod katerim graf seka os x«): ni podatek, zato ne v given (j 16. 11. 2026: »to ni podatek«).
// Ne izklopi lastnega reševalnika ne SymPy (ti gledata le given); AI jo dobi, da ve, kaj iskati.
// Oznaka [?] sodi le v račun in podatke; v opisu iskanega je navaden vprašaj (učenec je tam ne more popraviti).
export const cleanSought = (v) => (typeof v === "string" ? normalizeUnclear(v).split("[?]").join("?").replace(/\s+/g, " ").trim().slice(0, MAX_GIVEN_LEN) : "");

// Cilj, ki ga je učenec izbral na zaslonu (npr. »Razstavi«): brez njega bi AI izraz morda le poenostavil.
const GOAL_TEXT = {
  factor: "Task: factor the expression completely (kind expression, value = the factored form).",
  simplify: "Task: simplify the expression (kind expression).",
  evaluate: "Task: evaluate it (kind arith).",
  derivative: "Task: differentiate it with respect to the variable (kind derivative).",
  solve: "Task: solve it.",
};

// Povratna informacija za ponovni poskus: en niz ali seznam (en vnos za vsak neuspel poskus).
function feedbackText(feedback) {
  const list = [].concat(feedback || []).filter(Boolean);
  if (!list.length) return "";
  if (list.length === 1) return `Your previous answer failed an automatic check (${list[0]}). Find the mistake and answer again.`;
  return `Your previous answers failed an automatic check:\n${list.map((f, i) => `- attempt ${i + 1}: ${f}`).join("\n")}\nFind the mistake and answer again; do not repeat a rejected answer.`;
}

export function solvePrompt(text, lang, feedback = null, goal = null, given = [], sought = "") {
  return (
    `A student wants a step-by-step solution of this maths problem (calculator syntax): ${text}\n` +
    (given.length ? `Data and conditions stated in the task (LaTeX; use them with their units, e.g. to find the parameters or the asked quantity, and give the answer with its unit): ${given.join("; ")}\n` : "") +
    (sought ? `What the task asks to find (LaTeX/text): ${sought}\n` : "") +
    (GOAL_TEXT[goal] ? `${GOAL_TEXT[goal]}\n` : "") +
    `Write every title and explanation in ${lang}, simply, for a student at school level; use the notation of Slovenian schools (decimal comma in LaTeX as {,}, intervals with ( ) and [ ], »D« for the discriminant).\n` +
    "Solve it correctly; check your result yourself before answering. Steps must be small (one idea each), as a good teacher writes them on the board. Give a second method only if it is commonly taught.\n" +
    "Return only JSON:\n" +
    '{"kind":"equation|inequality|system|expression|arith|derivative|integral|limit|other","variable":"x","problem_tex":"LaTeX",' +
    '"answer_tex":"LaTeX of the final answer","solutions":["values in calculator syntax, one per solution (equations); for periodic solutions use k, e.g. pi/6+2*k*pi; for a system one string like x=2; y=-1"],' +
    '"value":"final result in calculator syntax (expression, arith, derivative, integral without +C, limit; for an inequality its solution set as intervals joined by U, e.g. (-oo, -2) U [3, oo), {} if none, R if all)",' +
    '"methods":[{"name":"short method name","steps":[{"title":"what we do, one sentence","tex":"LaTeX of the line after this step","why":"why this step is allowed or how to do it, 1–3 sentences; inline maths in $...$"}]}]}' +
    (given.length && iskanaKolicina(text) ? `\n${checkPrompt(text)}` : "") +
    (feedbackText(feedback) ? `\n${feedbackText(feedback)}` : "")
  );
}

// Naloga s podatki »S=?«: AI doda še »check«, ki ga strežnik sam preračuna (public/scan/podatki.js).
const checkPrompt = (text) =>
  'Because this task has data, add to the JSON also "check": {"values":{"name":"number"},"equations":["formula"]}, the calculation in a form a program recomputes. ' +
  `"values": every quantity you use as a plain number without units (decimal point, rounded values with the digits you used; angles in degrees with °, e.g. "22.62°"): each stated datum converted to the units you compute in (2 kW → "2000"), each intermediate result, and the asked quantity named ${JSON.stringify(String(text).replace(/=\s*\?\s*$/, "").trim().replace(/_[{(](\w+)[})]/g, "_$1"))}, in the unit of your final answer and with the same number. ` +
  "Names are one letter or a Greek letter name, with an optional index (a, S_10, T_1, c_w, alpha), never two letters without _. " +
  '"equations": the formulas you used, in calculator syntax with these names and no units (S=(a+c)/2*v, P*t=m*c*(T_2-T_1), tan(alpha)=a/b); write π as pi and constants not stated in the task as numbers in the formula (F=m*9.81). ' +
  "With the values put in, every equation must hold, and together they must determine the asked quantity from the data.";

export function cleanSolution(s) {
  if (!s || typeof s !== "object") return null;
  const str = (v, n = 600) => (typeof v === "string" ? v.slice(0, n) : "");
  const methods = (Array.isArray(s.methods) ? s.methods : [])
    .slice(0, 3)
    .map((m) => ({
      name: str(m?.name, 60),
      steps: (Array.isArray(m?.steps) ? m.steps : []).slice(0, 25).map((st) => ({ title: str(st?.title, 300), tex: str(st?.tex, 800), why: str(st?.why, 800) })),
    }))
    .filter((m) => m.steps.length);
  if (!methods.length) return null;
  return {
    kind: str(s.kind, 20),
    variable: str(s.variable, 2),
    problem_tex: str(s.problem_tex, 800),
    answer_tex: str(s.answer_tex, 800),
    solutions: (Array.isArray(s.solutions) ? s.solutions : []).filter((x) => typeof x === "string").slice(0, 8).map((x) => x.slice(0, 120)),
    value: str(s.value, 400),
    methods,
    ...(cleanRacun(s.check) ? { racun: cleanRacun(s.check) } : {}),
  };
}

// Največ toliko klicev AI za eno nalogo: ko preverjanje pokaže napačno ali manjkajočo rešitev (ali odgovor ni
// berljiv), strežnik sam poskusi znova s povratno informacijo vseh prejšnjih poskusov; učenec ne pritiska ničesar
// (j, 25. 11. 2026: »Naj preverjanje avtomatsko poskusi znova brez obremenjevanja učenca«).
export const SOLVE_ATTEMPTS = 3;

/** Manjkajoča ničla za povratno informacijo: »-1.0472 (= -pi/3)«, kadar je racionalen večkratnik π (periodične veje). */
export function kotPi(m) {
  const s = m.toFixed(4);
  if (Math.abs(m) < 1e-9) return s;
  for (let q = 1; q <= 12; q++) {
    const p = Math.round((m * q) / Math.PI);
    if (p && Math.abs(m - (p * Math.PI) / q) < 1e-9 * Math.max(1, Math.abs(m))) {
      const st = Math.abs(p) === 1 ? "pi" : `${Math.abs(p)}*pi`;
      return `${s} (= ${p < 0 ? "-" : ""}${st}${q > 1 ? `/${q}` : ""})`;
    }
  }
  return s;
}

// Kaj je bilo narobe s poskusom (za naslednji poziv AI): navedeni odgovor in izid preverjanja.
export function retryFeedback(sol, check, { cut = false } = {}) {
  if (cut) return "your answer was cut off because it was too long: give fewer, shorter steps and only one method";
  if (!sol) return "the answer was not the requested JSON";
  const vals = (sol.solutions || []).map(String).filter(Boolean);
  const said = sol.kind === "inequality" && sol.value ? `your solution set was ${sol.value}` : vals.length ? `your solutions were ${vals.join("; ")}` : sol.value ? `your result was ${sol.value}` : "you gave no solution";
  const miss = (check.missing || []).filter(Number.isFinite);
  const why = check.cas
    ? `an exact check says: ${check.cas}`
    : check.note
      ? `recomputing your "check": ${check.note}`
    : check.reason === "missing"
      ? miss.length
        ? `x ≈ ${miss.slice(0, 6).map(kotPi).join(", ")} also satisfies the equation`
        : "a solution is missing"
      : "substituting your result back does not give the original";
  return `${said}; ${why}`.slice(0, 600); // dolžina omejena: rezerva poti računa z ~400 bajti na poskus
}

/**
 * Reševanje s samodejnimi ponovitvami. ask(feedback[], { cut }) → { sol, usage, model, cut }, verify(sol) → izid preverjanja.
 * canAfford(): rezervira strošek naslednjega klica (meje porabe učenca); false → brez nadaljnjih ponovitev.
 * Ponovi, dokler je zadnji poskus napačen (wrong / missing) ali neberljiv, največ attempts klicev. canRetry: false
 * izklopi ponovitev ob napačnem izidu (neberljiv odgovor jo še sproži). Naloga s podatki se ponovi, ko preračun
 * njenega »check« ne drži (public/scan/podatki.js); nepreverljiva ostane brez ponovitve.
 * Obdrži najboljši poskus po statusu (prvi pri enakem).
 */
export async function solveWithRetries({ ask, verify, canRetry = true, attempts = SOLVE_ATTEMPTS, canAfford = () => true }) {
  const bad = (c) => c.reason === "wrong" || c.reason === "missing";
  let out = await ask([]);
  const usage = [out.usage];
  let check = out.sol ? await verify(out.sol) : { verified: false, reason: "parse", status: "unverified" };
  let last = { sol: out.sol, check, cut: !!out.cut };
  const notes = [];
  while (usage.length < attempts && (!last.sol || (canRetry && bad(last.check)))) {
    if (!canAfford()) break; // za naslednji klic ni več prostora v mejah porabe: ostane najboljši poskus
    notes.push(retryFeedback(last.sol, last.check, { cut: last.cut }));
    let again;
    try {
      again = await ask([...notes], { cut: last.cut });
    } catch (err) {
      // Napaka ponovitve (529, povezava) ne sme odnesti plačanega prvega klica (pregled #462 L3): ostane najboljša rešitev.
      console.warn(`[evklid] reševanje: ponovitev ni uspela (${err?.message || err}), ostane najboljša rešitev`);
      break;
    }
    usage.push(again.usage);
    const c2 = again.sol ? await verify(again.sol) : { verified: false, reason: "parse", status: "unverified" };
    last = { sol: again.sol, check: c2, cut: !!again.cut };
    if (again.sol && (!out.sol || statusRank(c2.status) > statusRank(check.status))) {
      out = again;
      check = c2;
    }
  }
  return { out, check, usage };
}

export async function solveWithAi({ text, lang = "sl", goal = null, given = [], sought = "", canAfford }) {
  const model = SOLVE_MODEL();
  if (isMockMode()) return { mock: true, solution: null, usage: null, model };
  const ask = async (feedback, { cut = false } = {}) => {
    const final = await getClient().messages.create({
      model,
      max_tokens: 8000,
      thinking: { type: "adaptive" },
      // ponovitev po napaki: več razmisleka (meja izhodnih žetonov ostane ista); po odrezanem odgovoru ne,
      // ker bi daljše razmišljanje odgovor spet odrezalo
      output_config: { effort: feedback.length && !cut ? "high" : "medium" },
      messages: [{ role: "user", content: solvePrompt(text, languagePrompt(lang), feedback, goal, given, sought) }],
    });
    return { sol: cleanSolution(jsonFrom(textOf(final))), usage: final.usage, model: final.model || model, cut: final.stop_reason === "max_tokens" };
  };
  // Naloga s podatki: preračun AI »check« (public/scan/podatki.js); kar ne zna preveriti, ostane »unverified« brez ponovitve
  const verify = async (sol) => (given.length ? preveriPodatke(text, given, sol) : await verifyAiFull(text, sol));
  const { out, check, usage } = await solveWithRetries({ ask, verify, ...(canAfford ? { canAfford } : {}) });
  return { solution: out.sol ? { ...out.sol, verified: !!check.verified, check: check.reason || null, status: check.status || "unverified", attempts: usage.length } : null, usage, model: out.model || model };
}

// Branje naloge za Inštruktorja: vse predmete (matematika, fizika, kemija, biologija), besedilo kot na listu, formule
// v $…$, brez reševanja. figure: naloga ima skico, graf ali sliko, ki je besedilo ne nadomesti (inštruktor dobi še sliko).
export const TASK_READ_PROMPT =
  "The image shows a school task (maths, physics, chemistry or biology; printed or handwritten) that a student photographed to ask a tutor for help. " +
  "Transcribe the task exactly as written, in its own language: the full wording with all numbers, units and sub-tasks a), b) …; maths and formulas in LaTeX between $ … $ (chemical formulas such as H₂O may stay plain). " +
  "Do not solve, do not fix mistakes, do not add anything. If several separate tasks are visible, transcribe the most prominent one (the one in the middle or marked), set \"more\": true and \"tasks\" to how many separate tasks you see. Leave out the student's own working and crossed-out parts.\n" +
  "Set \"figure\": true if the task depends on a drawing, graph, diagram, table image, circuit, geometric figure or structure formula that the text cannot fully replace; otherwise false.\n" +
  'Return only JSON: {"text":"...","figure":false,"more":false,"tasks":1}. If no task is readable: {"text":""}.\n' +
  'Accept schoolwork even if people appear in the frame. Only if a person or a private item is the main subject (face, selfie, ID or other personal document, private message) or it is a random scene, return only {"text":"","unrelated":true}.';
const TASK_READ_PROMPT_TOKENS = Buffer.byteLength(TASK_READ_PROMPT, "utf8") + 300;
const TASK_READ_MAX = 1200; // izhodni žetoni: dolga besedilna naloga s podnalogami
const MAX_TASK_TEXT = 3000;
export async function readTaskPhoto({ imageBase64, mediaType = "image/jpeg" }) {
  const model = TASK_READ_MODEL();
  if (isMockMode()) return { mock: true, text: "", usage: null, model };
  const final = await getClient().messages.create({
    model,
    max_tokens: TASK_READ_MAX,
    messages: [
      {
        role: "user",
        content: [
          { type: "image", source: { type: "base64", media_type: mediaType, data: imageBase64 } },
          { type: "text", text: TASK_READ_PROMPT },
        ],
      },
    ],
  });
  const data = jsonFrom(textOf(final)) || {};
  const unrelated = data.unrelated === true;
  const text = unrelated || typeof data.text !== "string" ? "" : data.text.trim().slice(0, MAX_TASK_TEXT);
  const tasks = Number.isInteger(data.tasks) && data.tasks > 0 ? Math.min(data.tasks, 20) : data.more === true ? 2 : 1;
  return { text, figure: data.figure === true, more: data.more === true || tasks > 1, tasks, unrelated, usage: final.usage, model: final.model || model };
}

// Navodila branja v žetonih za rezervo (žeton ≤ bajt, pregled #462 S7) + sporočilo in ovoj.
const READ_PROMPT_TOKENS = Buffer.byteLength(READ_PROMPT, "utf8") + 500;
export function mountScan(app, { loadStudent, usage, readFn = readMathPhoto, solveFn = solveWithAi, readTaskFn = readTaskPhoto, dailyBlock = () => null, chatOff = () => false }) {
  // Kamera v Inštruktorju: prepis naloge, ki ga učenec pregleda in pošlje inštruktorju (public/scan/scan.js, način tutor).
  // Slike strežnik ne shrani; ob napaki učenec pošlje fotografijo ali nalogo vpiše (nikoli slepa ulica).
  app.post("/api/students/:id/scan/read-task", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const m = /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(req.body?.image || ""));
    if (!m || m[2].length > MAX_IMAGE) return res.status(400).json({ error: "Slika manjka ali je prevelika." });
    // Branje plačamo le, če bo naloga lahko šla k inštruktorju: klepet vklopljen in dnevna meja vprašanj ni dosežena.
    if (chatOff()) return res.status(503).json({ error: "Klepet z inštruktorjem je začasno izklopljen. Vaje, lekcije in igre delujejo.", chat_off: true });
    const dnevna = dailyBlock(s.id);
    if (dnevna) return res.status(429).json(dnevna);
    const blocked = usage?.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    const hold = usage?.guard ? usage.guard(s.id, imageCallReserveUsd(TASK_READ_MODEL(), TASK_READ_MAX, 1, TASK_READ_PROMPT_TOKENS)) : null;
    if (usage?.guard && !hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const out = await readTaskFn({ imageBase64: m[2], mediaType: m[1] });
      if (out.mock) return res.json({ text: "", mock: true });
      if (out.usage) usage?.log(s.id, out.model, out.usage, "skeniranje");
      const more = !!out.more || out.tasks > 1;
      res.json({ text: out.text || "", figure: !!out.figure, more, ...(more ? { tasks: Math.max(2, Number(out.tasks) || 2) } : {}), ...(out.unrelated ? { unrelated: true } : {}) });
    } catch (err) {
      console.error("[evklid] branje naloge:", err?.message || err);
      res.status(502).json({ error: errorText(err, "Branje fotografije trenutno ne deluje. Nalogo vpiši s tipkami.") });
    } finally {
      hold?.release();
    }
  });

  app.post("/api/students/:id/scan/read", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const m = /^data:(image\/(?:png|jpeg|webp));base64,(.+)$/.exec(String(req.body?.image || ""));
    if (!m || m[2].length > MAX_IMAGE) return res.status(400).json({ error: "Slika manjka ali je prevelika." });
    const blocked = usage?.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    // Trda meja AI (server/meje-ai.js): najvišji strošek branja mora iti pod mejo profila.
    const hold = usage?.guard ? usage.guard(s.id, imageCallReserveUsd(READ_MODEL(), 2000, 1, READ_PROMPT_TOKENS)) : null;
    if (usage?.guard && !hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const out = await readFn({ imageBase64: m[2], mediaType: m[1], lang: s.settings?.language || "sl" });
      if (out.mock) return res.json({ problems: [], mock: true });
      if (out.usage) usage?.log(s.id, out.model, out.usage, "skeniranje");
      res.json({ problems: out.problems, ...(out.unrelated ? { unrelated: true } : {}) });
    } catch (err) {
      console.error("[evklid] skeniranje:", err?.message || err);
      res.status(502).json({ error: errorText(err, "Branje fotografije trenutno ne deluje. Nalogo vpiši s tipkami.") });
    } finally {
      hold?.release();
    }
  });

  app.post("/api/students/:id/scan/solve", async (req, res) => {
    const s = loadStudent(req, res);
    if (!s) return;
    const text = typeof req.body?.text === "string" ? req.body.text.trim() : "";
    if (!text || text.length > MAX_TEXT) return res.status(400).json({ error: "Naloga manjka ali je predolga." });
    const goal = req.body?.goal ?? null;
    if (goal !== null && !GOALS.includes(goal)) return res.status(400).json({ error: "Neznan cilj naloge." });
    const rawGiven = req.body?.given ?? [];
    if (!Array.isArray(rawGiven) || rawGiven.length > MAX_GIVEN || rawGiven.some((g) => typeof g !== "string" || g.length > MAX_GIVEN_LEN))
      return res.status(400).json({ error: "Podatki naloge niso veljavni." });
    const given = cleanGiven(rawGiven);
    const rawSought = req.body?.sought ?? "";
    if (typeof rawSought !== "string" || rawSought.length > MAX_GIVEN_LEN) return res.status(400).json({ error: "Podatki naloge niso veljavni." });
    const sought = cleanSought(rawSought);
    // Neprebran znak [?] (P3-5) mora učenec popraviti; AI ga ne sme uganiti namesto njega.
    if ([text, ...given].some(hasUnclear)) return res.status(400).json({ error: "V nalogi so še neprebrani znaki (?). Popravi jih in poskusi znova.", unclear: true });
    const blocked = usage?.blockInfo(s.id);
    if (blocked) return res.status(429).json(blocked);
    // Do SOLVE_ATTEMPTS klicev (samodejne ponovitve ob napačni rešitvi), vsak z navodili, nalogo, podatki,
    // povratno informacijo prejšnjih poskusov (do 600 znakov na poskus) ter do 8000 izhodnimi žetoni.
    // Rezerviramo en klic; vsako ponovitev posebej, šele ko je potrebna (meja ni strožja kot pred ponovitvami).
    const input = 6000 + 600 * SOLVE_ATTEMPTS + Buffer.byteLength(text + rawGiven.join("") + rawSought, "utf8");
    const perCall = callMaxUsd(SOLVE_MODEL(), input, 8000);
    const hold = usage?.guard ? usage.guard(s.id, perCall) : null;
    if (usage?.guard && !hold) return res.status(429).json(usage.guardBlock(s.id));
    try {
      const out = await solveFn({ text, goal, given, sought, lang: s.settings?.language || "sl", canAfford: () => !hold || hold.take(perCall) });
      if (out.mock) return res.json({ solution: null, mock: true });
      for (const u of [].concat(out.usage || [])) if (u) usage?.log(s.id, out.model, u, "skeniranje");
      if (!out.solution) return res.status(502).json({ error: "Rešitve ni bilo mogoče sestaviti. Poskusi znova ali vprašaj inštruktorja." });
      res.json({ solution: out.solution, ...AI_JSON });
    } catch (err) {
      console.error("[evklid] reševanje:", err?.message || err);
      // Inštruktor (AI) ni na voljo (ni dobroimetja, ključ, preobremenjenost): vmesnik pokaže prijazno
      // sporočilo v jeziku učenca (scan.tutorDown), koda ostane v besedilu za iskanje napake.
      const unavailable = /^(400 ni dobroimetja|401|403|429|529)/.test(apiErrorCode(err) || "");
      res.status(unavailable ? 503 : 502).json({ error: errorText(err, "Reševanje trenutno ne deluje. Poskusi znova čez trenutek."), ...(unavailable ? { unavailable: true } : {}) });
    } finally {
      hold?.release();
    }
  });
}
