// I-09 (načrt 9,5, j 10. 12. 2026): skener dobi matematično jedro kot drugo, neodvisno sodbo.
//
// Skener sodi AI-jev odgovor s public/scan/verify.js in SymPy (server/scan.js presodi). Jedro (server/preverjanje/jedro*,
// točna racionalna aritmetika, pravila z Lean izreki) je napisano neodvisno od obeh. Ta modul isti par (naloga, odgovor)
// prevede v vhod jedra in obe sodbi združi:
//   - jedro ne odloči (ne prebere naloge ali odgovora natanko): status skenerja ostane, ena pot;
//   - jedro in skener se strinjata: status ostane, poti: 2 (sodbo sta dali dve neodvisni poti);
//   - ne strinjata se (skener »drži«, jedro »ne drži« ali obratno): v načinu »vklop« »Nepreverjeno« (raje nič kot napačna
//     potrditev ali lažni »Napačno«), v načinu »senca« status ostane, šteje se neskladje;
//   - skener ne odloči, jedro odloči: status ostane (jedro samo nikoli ne da »Preverjeno« ali »Napačno«), šteje se
//     »jedro bi zapolnilo«. Ali naj jedro te vrzeli zapolni, odloči j.
// Jedro torej status lahko le oslabi na »Nepreverjeno«, nikoli ga ne okrepi in nikoli ne obrne.
//
// Stikalo EVKLID_JEDRO_SKENER (privzeto izklopljeno): "senca" = jedro sodi in šteje, učenec vidi isto kot brez njega;
// "1" = neskladje da »Nepreverjeno«. Vklop v produkciji samo na kartici j (načrt 9,5: senčni način do kartice j).
import { sodbaBesedila } from "./preverjanje/jedro/razvrsti.js";
import { sodbaJedra } from "./preverjanje/jedro-vr.js";
import { primerjaj } from "./preverjanje/jedro/resi.js";

export function nacinJedra(izbira) {
  const v = izbira ?? process.env.EVKLID_JEDRO_SKENER ?? "";
  return v === "1" || v === "vklop" ? "vklop" : v === "senca" ? "senca" : "";
}

// skladno: obe poti isto; neskladno: nasprotni sodbi; zapolnilo: odločilo samo jedro; brezJedra: jedro ni odločilo
export const stevecSkenerja = { klicev: 0, skladno: 0, neskladno: 0, zapolnilo: 0, brezJedra: 0, napak: 0 };

const DRZI = new Set(["verified", "numeric", "partial"]);
const jeCrka = (x) => typeof x === "string" && /^[a-z]$/.test(x);
// rešitev »x = 2« ali »2« → »2«; drug zapis (»x_1 = 2«, »x ∈ …«) ni za jedro
function golaResitev(s, x) {
  const t = String(s ?? "").trim();
  const m = new RegExp(`^${x}\\s*=\\s*(.+)$`).exec(t);
  const v = m ? m[1] : t;
  return v && !/[=<>≤≥∈;]/.test(v) && !/(?<![a-z])(?:or|ali|in|and)(?![a-z])/i.test(v) ? v : null;
}
// meja intervala (»-oo«, »oo«, »∞«, »-∞«) → null za neskončnost, sicer besedilo; »+oo« enako kot »oo«
const NESKONCNO = /^[+-]?\s*(?:oo|∞|inf(?:inity)?)$/i;
function intervalVTrditev(value, x) {
  const kosi = String(value).trim().split(/\s*(?:\bU\b|∪)\s*/);
  if (!kosi.length || kosi.length > 8) return null;
  const deli = [];
  for (const kos of kosi) {
    const m = /^([[(])\s*([^,;[\]()]+?)\s*[,;]\s*([^,;[\]()]+?)\s*([\])])$/.exec(kos);
    if (!m) return null;
    const [, lo, a, b, ld] = m;
    const lInf = NESKONCNO.test(a), dInf = NESKONCNO.test(b);
    // leva neskončnost mora biti -∞, desna +∞, obe odprti; vsa realna števila (−∞, ∞) jedro kot trditev ne zapiše
    if (lInf && (!a.trim().startsWith("-") || lo === "[")) return null;
    if (dInf && (b.trim().startsWith("-") || ld === "]")) return null;
    if (lInf && dInf) return null;
    // »x« v meji ni zapis, ki bi ga jedro bralo enako (prazen ali obrnjen interval jedro sodi kot zapisano množico)
    if (new RegExp(`(?<![a-z])${x}(?![a-z])`).test(a + " " + b)) return null;
    const lz = lo === "[" ? "<=" : "<", dz = ld === "]" ? "<=" : "<";
    if (lInf) deli.push(`${x} ${dz} ${b}`);
    else if (dInf) deli.push(`${x} ${lz === "<=" ? ">=" : ">"} ${a}`);
    else if (a === b && lo === "[" && ld === "]") deli.push(`${x} = ${a}`);
    else deli.push(`${a} ${lz} ${x} ${dz} ${b}`);
  }
  return deli.join(" ali ");
}

/** Sodba jedra o AI-jevem odgovoru skenerja: { drzi: boolean, del, lean, poti } ali null (jedro ne odloči). */
export async function sodbaJedraSkenerja(text, sol) {
  const j = await sodba(text, sol);
  // decimalni odgovor, ki ni natanko pravi, je lahko zaokrožen (skener: »numerično«): brez sodbe, kot v sodbaBesedila
  const odgovor = JSON.stringify([sol?.solutions ?? null, sol?.value ?? null]);
  return j && !j.drzi && /\d[.,]\d/.test(odgovor) ? null : j;
}
async function sodba(text, sol) {
  const n = String(text ?? "").trim();
  if (!n || !sol || n.length > 400) return null;
  const x = sol.variable ?? "x";
  const izBesedila = (naloga, odgovor) => {
    const r = sodbaBesedila(naloga, odgovor);
    return r ? { drzi: r.izid === "enako", del: r.del, lean: r.lean || [] } : null;
  };
  const iz = (r) => (r ? { drzi: r.izid === "enako", del: r.obseg || "jedro", lean: r.lean || [], poti: r.poti || 1 } : null);
  switch (sol.kind) {
    case "equation": {
      if (!jeCrka(x) || !Array.isArray(sol.solutions) || sol.solutions.length > 12) return null;
      if (!sol.solutions.length) {
        // »ni rešitve«: samo točni reševalec (jedro/resi.js) zna prazno množico; ena pot
        if (!/=/.test(n) || /[<>≤≥]/.test(n)) return null;
        try {
          const r = primerjaj(n, [], x);
          return { drzi: r.izid === "enako", del: `resi_${r.oblika}`, lean: r.lean || [], poti: 1 };
        } catch {
          return null;
        }
      }
      const vr = sol.solutions.map((s) => golaResitev(s, x));
      if (vr.some((v) => v === null)) return null;
      return iz(await sodbaJedra(n, vr.map((v) => `${x} = ${v}`).join(" ali "), x));
    }
    case "inequality": {
      if (!jeCrka(x) || typeof sol.value !== "string") return null;
      const trditev = intervalVTrditev(sol.value, x);
      return trditev ? iz(await sodbaJedra(n, trditev, x)) : null;
    }
    case "derivative": {
      // »f(x) = …« → »Odvajaj f(x) = ….«; druge oblike (»(x^3)'«, »d/dx …«) jedro ne bere
      if (x !== "x" || typeof sol.value !== "string" || !/^f\s*\(\s*x\s*\)\s*=/.test(n)) return null;
      return izBesedila(`Odvajaj ${n.replace(/\.\s*$/, "")}.`, sol.value);
    }
    case "integral": {
      if (x !== "x" || typeof sol.value !== "string" || !/^∫/.test(n)) return null;
      return izBesedila(`Izračunaj ${n.replace(/\.\s*$/, "")}.`, sol.value);
    }
    case "arith":
      return typeof sol.value === "string" ? izBesedila(n, sol.value) : null;
    case "system": {
      if (!Array.isArray(sol.solutions) || sol.solutions.length !== 1) return null;
      return izBesedila(n, String(sol.solutions[0]));
    }
    default:
      return null;
  }
}

/** Združi sodbo skenerja (izid presodi) s sodbo jedra. Vrne nov izid; učenec vidi le status. */
export async function zJedrom(check, text, sol, izbira) {
  const nacin = nacinJedra(izbira);
  if (!nacin || !check) return check;
  stevecSkenerja.klicev++;
  let j = null;
  try {
    j = await sodbaJedraSkenerja(text, sol);
  } catch (e) {
    stevecSkenerja.napak++;
    if (process.env.EVKLID_JEDRO_DEBUG) console.warn("[jedro skenerja] napaka:", e);
    return check;
  }
  if (!j) {
    stevecSkenerja.brezJedra++;
    return check;
  }
  const s = check.status;
  const skener = s === "wrong" ? false : DRZI.has(s) ? true : null;
  // »Numerično« in »Delno« sta šibka »drži«: jedro »ne drži« je proti njima neskladje, jedro »drži« pa ni druga pot
  // odločene sodbe, ampak vrzel, ki bi jo jedro lahko zapolnilo (pregled I-09, krog 2)
  if (skener === null || (j.drzi && (s === "numeric" || s === "partial"))) {
    stevecSkenerja.zapolnilo++;
    return { ...check, jedro: j.drzi ? "drzi" : "ne_drzi" };
  }
  if (skener === j.drzi) {
    stevecSkenerja.skladno++;
    return { ...check, jedro: j.drzi ? "drzi" : "ne_drzi", poti: 2 };
  }
  stevecSkenerja.neskladno++;
  // brez besedila naloge (osebni podatki ostanejo v zahtevi)
  if (process.env.EVKLID_JEDRO_DEBUG) console.warn("[jedro skenerja] neskladje:", { kind: sol?.kind, status: s, jedro: j.drzi ? "drzi" : "ne_drzi", del: j.del });
  if (nacin === "senca") return { ...check, jedro: "neskladje" };
  // »Napačno« → »Nepreverjeno«: solveWithRetries ob reason »unknown« ne ponovi klica AI (sodbo je ovrglo jedro)
  return { verified: false, reason: "unknown", status: "unverified", jedro: "neskladje" };
}
