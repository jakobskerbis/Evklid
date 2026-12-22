// Del jedra za naloge v besedilu (server/preverjanje/jedro/razvrsti.js) kot zadnje orodje sodbe v klepetu
// (j 22. 12. 2026, kartica »Poveži in pripravi vklop«). Pokrije, česar SymPy in druga orodja ne berejo: tangento, asimptote,
// ploščine in prostornine, kombinatoriko in verjetnost v besedilu, razdalje, krožnice.
//
// Jedro primerja učenčev končni odgovor z natančnim rezultatom cele naloge. V klepetu pa učenec pogosto napiše vmesni korak,
// zato ta modul sodi strožje kot jedro samo:
//   - pravilno: inštruktorjevo vprašanje je splošno ali po metodi (»Kateri obrazec uporabiš?«), odgovor je natanko rezultat;
//   - napačno: poleg tega mora odgovor imenovati vprašano količino v obliki, ki ne more biti vmesni korak (IMENOVAN);
//     pri verjetnosti (dan podatek »P(A) = 0,3«) in pri površini (»S = 9π« je lahko osnovna ploskev) nikoli;
//   - potrditev, za katero pravilo še ni določeno (manjka enota ali »+ C«), ostane brez sodbe (odprtoPravilo);
//   - »manjka« (del rešitve) je lahko le nedokončan korak: brez sodbe.
// Brez klicev AI in brez SymPy (točna racionalna aritmetika). EVKLID_JEDRO_BESEDILO=0 izklopi.
import { NOTE_TAG } from "../live-check.js";
import { WRONG_RULES, RIGHT_RULES } from "../sodba-koraka.js";
import { sodbaBesedila, jedroBesediloOn } from "./jedro/razvrsti.js";
import { navaden, DVOM } from "./resitev-naloge.js";
import { splosenTutor, podoperacija, matematikaZunaj, TUTOR_NEVTRALNE } from "./sodba-oblika.js";

export { jedroBesediloOn };

// vprašanje po metodi, ne po vmesnem rezultatu
const METODA = /^(?:kateri|katero|katera|obrazec|obrazca|formul[oa]|pravil[oa]|uporabi|uporabiš|poznaš|za|kje|zapiši|zapišeš|enačb[oae])$/iu;
const besede = (t) => String(t || "").match(/\p{L}+/gu) || [];
function tutorDopusca(tutor, naloga) {
  const t = String(tutor || "").trim();
  if (!t) return true;
  // izraz ali količina v $…$ je lahko drugo vprašanje (»Koliko je $r^2$?«)
  if (/\$/.test(t) || matematikaZunaj(t) || podoperacija(t, naloga)) return false;
  if (splosenTutor(t, naloga)) return true;
  const nal = new Set(besede(naloga).map((w) => w.toLowerCase()));
  return besede(t).every((w) => TUTOR_NEVTRALNE.has(w.toLowerCase()) || METODA.test(w) || nal.has(w.toLowerCase()));
}

// Odgovor, ki imenuje vprašano količino in ne more biti vmesni korak: (naloga, odgovor) → true
const IMENOVAN = {
  // »y = x - 1« ja, »y = -1« (ordinata dotikališča) ne; odvod »f'(x) = …«
  analiza: (n, o) => (/tangent/iu.test(n) ? /^y\s*=.*x/u.test(o) : /odvajaj|odvod/iu.test(n) && /^[fy]'\s*(?:\(\s*x\s*\))?\s*=/u.test(o)),
  telesa: (n, o) => (/prostornin/iu.test(n) ? /^V\s*=/u.test(o) : /ploščin/iu.test(n) ? /^S\s*=/u.test(o) : /obseg/iu.test(n) && /^[oO]\s*=/u.test(o)),
  zaporedja: (n, o) => {
    const clen = /Izračunaj a_?\{?(\d+)/u.exec(n);
    return !!clen && new RegExp(`^a_?\\{?${clen[1]}\\}?\\s*=`, "u").test(o);
  },
  funkcije: (n, o) => (/asimptot/iu.test(n) && /asimptot/iu.test(o) && /=/.test(o)) || (/premic/iu.test(n) && /^y\s*=.*x/u.test(o)),
  stoznice: (n, o) => /^[^=]*x[^=]*y[^=]*=[^=]+$/u.test(o) && /enačbo/iu.test(n),
};

// vprašanje po začetku ali naslednjem koraku (»Kako bi začel?«): odgovor je lahko vmesni korak, zato nikoli »napačno«
const KORAKNO = /(?<!\p{L})(?:zač\p{L}*|nadalj\p{L}*|naprej|najprej|korak\p{L}*|gremo|še)(?!\p{L})/iu;

// Potrditve, o katerih pravila še niso določena (raje brez sodbe): nedoločeni integral brez »+ C«, stacionarne točke brez
// ordinate, elipsa (lega polosi), količina z enoto v nalogi in brez enote v odgovoru.
function odprtoPravilo(n, o, del) {
  if (/∫(?!_)/u.test(n) && !/\+\s*C\s*$/u.test(o)) return true;
  if (/stacionarn/iu.test(n) && !/\(/.test(o)) return true;
  if (/elips/iu.test(n)) return true;
  const enota = /\d\s*(?:mm|cm|dm|km|m)(?!\p{L})/u;
  return /^(?:telesa|besedilna)$/.test(del) && enota.test(n) && !/(?:mm|cm|dm|km|(?<!\p{L})m)(?:\^?[23]|²|³)?$/u.test(o);
}

const izreki = (l) => (l?.length ? ` (rules proved in Lean: ${l.slice(0, 3).join(", ")})` : "");

/** Sodba jedra za korak v klepetu: { verdict } ali null. */
export function jedroKlepet(text, { naloga = "", tutor = "" } = {}) {
  const n = navaden(naloga).replace(/\s+/g, " ").trim();
  const t = navaden(text).replace(/[ \t]+/g, " ").trim();
  if (!n || !t || t.length > 300 || /\n/.test(t) || DVOM.test(t) || !tutorDopusca(tutor, n)) return null;
  const odgovor = t.replace(/^(?:(?:torej|zato|dobim|dobimo|rezultat je|odgovor je|rešitev je)[\s:,]+)+/iu, "").replace(/[.!]+$/, "").trim();
  const r = sodbaBesedila(n, odgovor);
  if (!r) return null;
  if (r.izid === "enako") {
    if (odprtoPravilo(n, odgovor, r.del)) return null;
    const finding = `the student's final answer »${odgovor}« is exactly the answer of the task »${n}«`;
    return { verdict: { wrong: false, finding, fact: null, how: "symbolic", status: "pravilno", vir: "sympy", izvor: "jedro",
      note: `<${NOTE_TAG}>\nAn exact check computed the answer of the task independently and compared it with the student's final answer${izreki(r.lean)}: ${finding}. Only this final answer was checked, not every line before it.\n${RIGHT_RULES}\n</${NOTE_TAG}>` } };
  }
  if (r.izid === "manjka" || KORAKNO.test(tutor) || !IMENOVAN[r.del]?.(n, odgovor)) return null;
  const finding = `the student's final answer »${odgovor}« is not the answer of the task »${n}«`;
  return { verdict: { wrong: true, finding, fact: null, how: "symbolic", status: "napaka", vir: "sympy", izvor: "jedro",
    note: `<${NOTE_TAG}>\nAn exact check computed the answer of the task independently and found an error in the student's last message${izreki(r.lean)}: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` } };
}
