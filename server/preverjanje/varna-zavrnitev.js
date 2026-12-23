// Varovalo za živo zavrnitev (»napačno«/»nepopolno«) pri računskih nalogah (izraz, vrednost, razstavi, odvod, integral,
// določeni integral): 46. in 47. neodvisni pregled sta pokazala, da je vmesni korak po namigu inštruktorja (»Okrajšaj ulomek.«,
// »Uporabi pravilo za odvod produkta.«, »Koliko je sin?«), opis druge količine (»Skupni imenovalec je 12.«) ali pravilna
// veriga dela naloge (»x^2 - 4 = (x - 2)(x + 2)«) lahko dobil »napačno«, čeprav je pravilen. Zavrnitev zato velja le, ko:
//   1. je bilo zadnje inštruktorjevo sporočilo splošno vprašanje (le nevtralne besede, besede naloge brez imen funkcij in
//      imena cele naloge: »Kaj dobiš?«, »Zapiši odvod.«);
//   2. učenec ne piše proze (le »torej«, »je«, »dobim«, »rezultat« … ob računu);
//   3. veriga z »=« začne pri nalogi ali pri imenu rezultata (»f'(x) =«, »F(x) =«), v sporočilu je največ en »∫« in
//      največ ena vrstica z »=«.
// Potrditve (»pravilno«) ostanejo nespremenjene. Brez SymPy, brez klicev AI.
import { izTeX, prepoznajNalogo } from "./naloga.js";
import { splosenTutor, sestavljena } from "./sodba-oblika.js";

const RACUNSKE = /^(?:izraz|vrednost|razstavi|odvod|integral|dolocen)$/;
const FUNKCIJE = /^(?:sin|cos|tg|tan|ctg|cot|ln|lg|log|sqrt|frac|cdot|left|right|dx|dt|du|pi|arcsin|arccos|arctg|arctan|exp|sinus\p{L}*|kosinus\p{L}*|tangens\p{L}*|kotangens\p{L}*|logarit\p{L}*|koren\p{L}*)$/iu;
// ob računu tudi vprašanje o pravilnosti (»a je to to?«, »Je prav?«, »ok?«, »kajne?«)
const PROZA_DOVOLJENA = /^(?:torej|je|sta|so|dobim|dobimo|dobil|dobila|sem|mislim|moj|moja|moje|rezultat|rešitev|odgovor|končni|končno|zato|potem|sledi|to|ta|tako|prav|pravilno|točno|res|ok|okej|kajne|ali|ne|da)$/iu;

const besede = (t) => String(t || "").match(/\p{L}{2,}/gu) || [];
const ploskaNaloga = (t) => izTeX(String(t || "")).replace(/\$/g, " ").replace(/\s+/g, "").replace(/[.?!]+$/u, "");
// račun naloge brez uvodnih besed (»Poenostavi ulomek (x^2 - 9)/(x^2 + 3x)« → »(x^2-9)/(x^2+3x)«)
const jedroNaloge = (t) => ploskaNaloga(izTeX(String(t || "")).replace(/\$/g, " ").replace(/^\s*(?:(?!(?:tg|tan|sin|cos|ctg|cot|ln|lg|log)(?!\p{L}))\p{L}{2,}[\s:,]*)+/u, ""));
// vprašanje po koraku (»Kako bi začel?«, »Nadaljuj.«, »Kako izračunaš?«): odgovor je lahko le naslednji korak
const KORAKNO = /^(?:kako|začel|začela|začneš|začni|nadaljeval|nadaljevala|nadaljuješ|nadaljuj|nadaljujva|naprej|najprej|pokaži|pokažeš)$/iu;
// del besedila z računom (število, operator, oklepaj, ∫, √ ali ime funkcije)
const racun = (d) => /[\d∫√π=+\-−^/()|]/u.test(d) || besede(d).some((w) => FUNKCIJE.test(w));
const alternativi = (t, aliTudi) => String(t).split(aliTudi ? /(?<!\p{L})(?:ne|da|ali)(?!\p{L})/iu : /(?<!\p{L})(?:ne|da)(?!\p{L})/iu).filter(racun).length > 1;
const crke = (z) => new Set((String(z).match(/\p{L}+/gu) || []).filter((w) => !FUNKCIJE.test(w)).map((w) => w.toLowerCase()));

export function varnaZavrnitev(args = {}, k = null) {
  const v = k?.verdict;
  if (!v || (!v.wrong && !v.partial)) return true;
  const nalogaBesedilo = k.taskMsg || args.taskMsg || (args.earlier || []).at(-1) || "";
  const prvo = !!(k.prvo || args.isFirst);
  const n = prvo ? prepoznajNalogo(args.text) : prepoznajNalogo(nalogaBesedilo);
  // na prvem sporočilu je naloga del besedila (»Odvajaj f(x) = …\nDobil sem f'(x) = …«): presojamo le odgovor za njo
  const text = prvo && k.taskMsg && String(args.text || "").includes(k.taskMsg) ? String(args.text).replace(k.taskMsg, " ") : String(args.text || "");
  const t = izTeX(text).replace(/\$/g, " ");
  // 48. pregled: dve vrednosti, ločeni z »ne«/»da« (pri računskih nalogah tudi »ali«): »Rezultat je 3/2, ne 5/3«,
  //    »(x + 2)(x + 3) da, (x + 1)(x + 6) ne«, »Je 3/2 ali 5/3?«: ena je zavrnjena ali je vprašanje, ni ena trditev
  if (alternativi(t, !!n && RACUNSKE.test(n.vrsta || ""))) return false;
  if (!n || !RACUNSKE.test(n.vrsta || "")) return true;
  // 3. več integralov ali več vrstic z enačajem: rešitev po delih (»∫ 3x^2 dx = x^3 + C … Skupaj: …«); vrstica, ki se
  //    začne z »=«, se lahko napačno stakne s prejšnjo, zato tudi brez sodbe o koraku
  if ((t.match(/∫/g) || []).length > (prvo ? 2 : 1) || text.split(/\n/).filter((l) => /=/.test(l)).length > 1) return false;
  // napaka v učenčevem koraku samem (»a = b«, strani nista enaki; neveljavno splošno pravilo) velja ne glede na namig
  const napake = (v.ugotovitve || []).filter((u) => u.ok !== true);
  // (le, ko korak uporablja samo spremenljivke naloge: »x_1 x_2 = 6« ni korak naloge)
  const crkeNaloge = crke(izTeX(n.besedilo || nalogaBesedilo));
  const lastenKorak = (u) => {
    const m = /^(?:the student's step )?\$([^$]+=[^$]+)\$ is wrong/u.exec(String(u.kaj || ""));
    return !!m && !/_/.test(m[1]) && [...crke(m[1])].every((w) => w.length === 1 && crkeNaloge.has(w));
  };
  if (napake.length && napake.every((u) => lastenKorak(u) || /^the general rule/u.test(String(u.kaj || "")))) return true;
  // veriga (»… je …« je enako kot »=«: »|3 - 4i| je 5«): levo stran preberemo pred pravili 1–3
  const tj = t.replace(/(\S)\s+(?:je|sta|so)\s+(?=[-−+\d(|√∫]|[a-z](?!\p{L}))/giu, "$1 = ");
  const lev = /=/.test(tj) ? tj.split("=")[0].replace(/^\s*(?:(?:torej|dobim|dobimo|dobil|dobila|sem|moj|moja|rezultat|rešitev|odgovor|končni|je)\s+|(?:rezultat|rešitev|odgovor)\s*:\s*)+/iu, "").trim() : "";
  const levP = lev.replace(/\s+/g, "");
  const levBeseda = !!lev && besede(lev).length > 0 && besede(lev).every((w) => PROZA_DOVOLJENA.test(w)) && !/[\d(|∫√^]/.test(lev);
  const ime = /^(?:[a-zA-Z]'+\s*\(\s*[a-z]\s*\)|[yF]'*\s*\(\s*[a-z]\s*\)|[yI]'*|∫.*)$/u.test(lev.replace(/\s+/g, " "));
  const celo = !!levP && (levP === jedroNaloge(nalogaBesedilo) || levP === ploskaNaloga(n.izraz || n.f || "-"));
  // »∫ 3x^2 dx = x^3 + C« pri »∫ (3x^2 + 2x) dx«: integral enega člena, ne naloge
  const intDel = (tj.split("=").find((d) => /∫/.test(d)) || "").replace(/^[^∫]*/u, "").replace(/\s+/g, "").replace(/[()]/g, "");
  const tujIntegral = !!intDel && intDel !== jedroNaloge(nalogaBesedilo).replace(/[()]/g, "");
  if (prvo) return !tujIntegral && besede(t).every((w) => FUNKCIJE.test(w) || PROZA_DOVOLJENA.test(w) || new Set(besede(izTeX(n.besedilo || ""))).has(w));
  // 1. splošno vprašanje inštruktorja; ime funkcije iz naloge (»Koliko je sin?«) in vprašanje po koraku (»Kako bi začel?«)
  //    pomenita del naloge, razen ko učenec trdi rezultat cele naloge: veriga od naloge, »f'(x) = …« ali »… + C« pri
  //    nalogi, ki ni sestavljena
  const tutor = String(args.prevTutorText || "");
  // inštruktor je vprašal za del naloge v $…$ in sodba je za ta del (»Koliko je $(2a - 3)^2$?«)
  if (/\$[^$]+\$/.test(tutor) && napake.length && napake.every((u) => /^the student's value \$[^$]+\$ for \$[^$]+\$ is wrong/u.test(String(u.kaj || "")))) return true;
  const imeF = ime && !/^∫/.test(lev);
  const plusC = /^(?:integral|dolocen)$/.test(n.vrsta) && /\+\s*C\s*[?.!]?\s*$/u.test(t.trim()) && !sestavljena(nalogaBesedilo);
  // »Rezultat je 48.«, »Končni rezultat je …«: trditev za celo nalogo
  const rezultat = /^(?:(?:končni\s+)?rezultat|odgovor|rešitev)$/iu.test(lev);
  const trdiCelo = (celo && !/^(?:odvod|integral|dolocen)$/.test(n.vrsta)) || imeF || plusC || (ime && !tujIntegral) || rezultat;
  if (tutor.trim() && !trdiCelo && (!splosenTutor(tutor, nalogaBesedilo) || besede(tutor.replace(/\$[^$]*\$/g, " ")).some((w) => FUNKCIJE.test(w) || KORAKNO.test(w)))) return false;
  // 2. brez proze
  if (!besede(t).every((w) => FUNKCIJE.test(w) || PROZA_DOVOLJENA.test(w) || /^[a-z]$/i.test(w))) return false;
  // 3. veriga začne pri nalogi ali pri imenu rezultata; pri odvodu in integralu le imenovan rezultat (»f'(x) =«, »∫ … =«)
  if (tujIntegral || (lev && !levBeseda && (/^(?:odvod|integral|dolocen)$/.test(n.vrsta) ? !ime : !(ime || celo)))) return false;
  return true;
}
