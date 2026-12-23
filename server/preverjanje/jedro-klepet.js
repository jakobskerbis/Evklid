// Del jedra za naloge v besedilu (server/preverjanje/jedro/razvrsti.js) kot zadnje orodje sodbe v klepetu
// (j 22. 12. 2026, kartica »Poveži in pripravi vklop«). Pokrije, česar SymPy in druga orodja ne berejo: tangento, asimptote,
// ploščine in prostornine, kombinatoriko in verjetnost v besedilu, razdalje, krožnice.
//
// Jedro primerja učenčev končni odgovor z natančnim rezultatom cele naloge. V klepetu pa učenec pogosto napiše vmesni korak,
// zato ta modul sodi strožje kot jedro samo:
//   - pravilno: inštruktorjevo vprašanje je splošno ali po metodi (»Kateri obrazec uporabiš?«), odgovor je natanko rezultat;
//   - napačno: vprašanje mora biti splošno ali z besedami naloge (»Kaj dobiš?«), odgovor pa mora imenovati vprašano količino v obliki, ki ne more
//     biti vmesni korak ali podatek naloge (IMENOVAN, moznoDrugace); pri verjetnosti (dan podatek »P(A) = 0,3«), površini
//     (»S = 9π« je lahko osnovna ploskev), tangenti na krožnico, elipsi in vzporedni ali pravokotni premici nikoli;
//   - mešano število v TeX (»1\frac{5}{6}«) jedro bere kot zmnožek: brez sodbe;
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

// cela enačba premice »y = kx + n« (brez n je lahko šele smerni koeficient)
const PREMICA = /^y\s*=\s*[^x^=]*x[^x^=]*[+-][^x^=]+$/u;

// Odgovor, ki imenuje vprašano količino in ne more biti vmesni korak: (naloga, odgovor) → true
const IMENOVAN = {
  // »y = x - 1« ja; »y = -1« (ordinata dotikališča), »y = x^3 - 2x« (prepis funkcije) in »y = 3x^2 - 2« ne; odvod »f'(x) = …«
  analiza: (n, o) => (/tangent/iu.test(n) ? PREMICA.test(o) : /odvajaj|odvod/iu.test(n) && /^[fy]'\s*(?:\(\s*x\s*\))?\s*=/u.test(o)),
  telesa: (n, o) => (/prostornin/iu.test(n) ? /^V\s*=/u.test(o) : /ploščin/iu.test(n) ? /^S\s*=/u.test(o) : /obseg/iu.test(n) && /^[oO]\s*=/u.test(o)),
  zaporedja: (n, o) => {
    const clen = /Izračunaj a_?\{?(\d+)/u.exec(n);
    return !!clen && new RegExp(`^a_?\\{?${clen[1]}\\}?\\s*=`, "u").test(o);
  },
  funkcije: (n, o) => (/asimptot/iu.test(n) && /asimptot/iu.test(o) && /=/.test(o)) || (/premic/iu.test(n) && !/vzporedn|pravokotn/iu.test(n) && PREMICA.test(o)),
  // samo enačba krožnice; pri tangenti je enačba krožnice ali nosilke polmera vmesni korak, pri elipsi lega polosi ni določena
  stoznice: (n, o) => /enačbo krožnice/iu.test(n) && !/tangent|elips/iu.test(n) && /^[^=]*x[^=]*\^\s*2[^=]*y[^=]*\^\s*2[^=]*=[^=]+$/u.test(o),
};

// »Napačen« odgovor, ki ima razumno drugo razlago: podatek iz naloge, π ≈ 3, neizračunana potenca (»-2^4« kot (-2)^4,
// »1/2^4« kot (1/2)^4), odvod kvadratne funkcije pri tangenti (»y = 2x - 4«), odvod brez oklepaja okrog števca
const strni = (t) => t.replace(/\s+/g, "");
const drzi = (n, o) => sodbaBesedila(n, o)?.izid === "enako";
function moznoDrugace(n, o, del) {
  const desna = o.slice(o.indexOf("=") + 1).trim();
  if (strni(n).includes(strni(desna)) && /[a-z]/iu.test(desna)) return true;
  if (del === "zaporedja") return /\^/.test(o);
  if (del === "telesa") return /krog|krogl|valj|sto[žz]/iu.test(n) && !/π/u.test(o);
  if (del !== "analiza") return false;
  const f = /f\(x\)\s*=\s*(.+?)\s+v\s+točk/iu.exec(n)?.[1];
  // tudi neizračunan zapis odvoda (»y = 2x - 2·2«, brez sodbe jedra) je lahko vmesni korak
  if (f) return sodbaBesedila(`Odvajaj f(x) = ${f}.`, `f'(x) = ${desna}`)?.izid !== "napaka";
  // »3x^3-1 - 2« (mišljeno 3x^(3-1) - 2) in »3x - (3x + 2)/x^2« (mišljeno (3x - (3x + 2))/x^2): drugo branje je prav
  if (drzi(n, `f'(x) = ${desna.replace(/\^\s*(-?\d+)\s*-\s*1(?!\d)/g, (_, k) => `^(${Number(k) - 1})`)}`)) return true;
  const u = desna.lastIndexOf("/");
  return /\S\s*[-+].*\/\s*\(/u.test(desna) || (u > 0 && drzi(n, `f'(x) = (${desna.slice(0, u)})/${desna.slice(u + 1)}`));
}

// mešano število v TeX: »1\frac{5}{6}«, »1\ \frac{5}{6}«, »1$\frac{5}{6}$«; po pretvorbi še »1 (5/6)«
const MESANO = /\d(?:[\s${}~]|\\[,;!:> ])*\\[dtc]?frac/u;
const MESANO_OKLEPAJ = /\d\s*\([\s(]*\d+[\s)]*\/[\s(]*\d+\s*\)/u;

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

/** Sodba jedra za korak v klepetu: { verdict } ali null. */
export function jedroKlepet(text, { naloga = "", tutor = "" } = {}) {
  if (MESANO.test(String(naloga)) || MESANO.test(String(text))) return null;
  const n = navaden(naloga).replace(/\s+/g, " ").trim();
  const t = navaden(text).replace(/[ \t]+/g, " ").trim();
  if (!n || !t || t.length > 300 || /\n/.test(t) || DVOM.test(t) || MESANO_OKLEPAJ.test(t) || MESANO_OKLEPAJ.test(n) || !tutorDopusca(tutor, n)) return null;
  // AUDIT-303: »4!« je lahko 4! = 24 ali 4 s klicajem, zato brez sodbe
  if (/[\d)\]}²³]\s*!+[\s.]*$/u.test(t)) return null;
  const odgovor = t.replace(/^(?:(?:torej|zato|dobim|dobimo|rezultat je|odgovor je|rešitev je)[\s:,]+)+/iu, "").replace(/[.!]+$/, "").trim();
  const r = sodbaBesedila(n, odgovor);
  if (!r) return null;
  if (r.izid === "enako") {
    if (odprtoPravilo(n, odgovor, r.del)) return null;
    const finding = `the student's final answer »${odgovor}« is exactly the answer of the task »${n}«`;
    return { verdict: { wrong: false, finding, fact: null, how: "symbolic", status: "pravilno", vir: "sympy", izvor: "jedro",
      note: `<${NOTE_TAG}>\nAn exact check computed the answer of the task independently and compared it with the student's final answer: ${finding}. Only this final answer was checked, not every line before it.\n${RIGHT_RULES}\n</${NOTE_TAG}>` } };
  }
  if (r.izid === "manjka" || KORAKNO.test(tutor) || (tutor && !splosenTutor(tutor, n)) || !IMENOVAN[r.del]?.(n, odgovor) || moznoDrugace(n, odgovor, r.del)) return null;
  const finding = `the student's final answer »${odgovor}« is not the answer of the task »${n}«`;
  return { verdict: { wrong: true, finding, fact: null, how: "symbolic", status: "napaka", vir: "sympy", izvor: "jedro",
    note: `<${NOTE_TAG}>\nAn exact check computed the answer of the task independently and found an error in the student's last message: ${finding}.\n${WRONG_RULES}\n</${NOTE_TAG}>` } };
}
