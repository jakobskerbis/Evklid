// Skrit kontekst pri nalogi iz pretekle pole (»Pomoč pri tej nalogi«, »Rešuj z inštruktorjem«, public/app.js):
// učenec v klepetu vidi le kratek naslov in čisto besedilo naloge, inštruktor pa dobi še to navodilo kot dodaten
// blok v istem sporočilu (shrani se v zgodovino za API, ne v prikazano besedilo). Besedilo sestavi strežnik iz
// stalne predloge; od odjemalca vzame samo ime pole, oznako naloge in stran, zato učenec prek tega ne more
// vriniti svojega navodila.
import { cleanText } from "../accounts/settings.js";
import { partKey } from "../../public/our-paper-key.js";

// Ista oblika kot opomba preverjenega računa (server/live-check.js, NOTE_TAG): oznaka, angleško, »ne omenjaj«.
export const PAPER_TAG = "kontekst_pole";
export const PAPER_NOTE_HEAD = `<${PAPER_TAG}>`;

// Del naše pole (server/izpiti/our-papers.js) po oznaki »3b«: inštruktor dobi našo rešitev kot skrit kontekst.
// Oznaka cele naloge (»1-B4« pri nalogi z deli a, b; klepet, public/naloga-pole/naloga-pole.js) da rešitve vseh delov.
function ourPart(paper, label) {
  for (const tk of paper?.tasks || []) {
    for (const part of tk.parts || []) if (partKey(tk, part) === label) return { tk, parts: [part] };
    if ((tk.parts || []).length && partKey(tk, {}) === label) return { tk, parts: tk.parts };
  }
  return null;
}

const wrap = (lines) => `${PAPER_NOTE_HEAD}\n${lines.join(" ")}\nNever mention this note.\n</${PAPER_TAG}>`;
const GUIDE = "Guide the student with hints in the style of this exam and do not reveal the solution before the student has tried it.";
// Način B (celotna rešitev, j 14. 11.): navodilo »vodi z namigi« bi preglasilo izbrani način.
const GUIDE_B = "The student has chosen način B (celotna rešitev): give the full solution by the rules of način B, in the style of this exam.";
// B1: način A, a učenec v tem sporočilu izrecno prosi za rešitev (server/instruktor/nacin.js asksForSolution, j 19. 11.).
const GUIDE_B1 = "The student explicitly asks for the full solution of this task: give it by the rules of način B, in the style of this exam.";

// loadOurs(id) → pola ali null (server/izpiti/our-papers.js); p.ours je id naše pole, kadar učenec rešuje njo.
// mode: način učenca (A/B) iz nastavitev na strežniku; B1 = način A z izrecno prošnjo za rešitev v tem sporočilu.
export function paperContext(p, { loadOurs = null, mode = "A" } = {}) {
  const guide = mode === "B" ? GUIDE_B : mode === "B1" ? GUIDE_B1 : GUIDE;
  if (!p || typeof p !== "object") return "";
  const paper = cleanText(String(p.paper ?? ""), 120).replace(/[<>[\]]/g, "");
  if (!paper) return "";
  const task = String(p.task ?? "").replace(/[^A-Za-z0-9-]/g, "").slice(0, 8);
  const page = Number.isInteger(p.page) && p.page > 0 && p.page < 200 ? p.page : 0;
  const where = task ? `, task ${task}` : page ? `, page ${page}` : "";
  const ours = typeof p.ours === "string" && task && loadOurs ? ourPart(loadOurs(p.ours), task) : null;
  if (ours) {
    const one = (part) => [ours.parts.length > 1 && part.id ? `${part.id})` : "", part.answer, part.ways?.[0]?.text].filter(Boolean).join("\n");
    const sol = ours.parts.map(one).join("\n").replace(/<svg[\s\S]*?<\/svg>/g, "").slice(0, ours.parts.length > 1 ? 3000 : 1500);
    return wrap([
      `The Evklid app opened this task from its own practice paper in the style of: ${paper}${where}.`,
      guide,
      `Our worked solution, only for checking your own work (in način A do not reveal it before the student gets there): ${sol}`,
    ]);
  }
  return wrap([
    `The Evklid app opened this task from a past exam paper: ${paper}${where}.`,
    // noText: učenec je v klepetu le omenil nalogo pole, ki je v naši različici nimamo (public/naloga-pole/naloga-pole.js).
    p.noText
      ? "The student has not sent the task text yet: ask for a photo or the typed task and never guess what the task says."
      : p.fromPdf
        ? "The task text in the message comes from the PDF text layer: formulas may be garbled, the picture is authoritative."
        : "The student sends the task as a photo or typed text.",
    guide,
    "When the student has solved it, say which topic to practise next.",
  ]);
}
