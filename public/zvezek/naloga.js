// Naloga na strani (ideja 12, j 3. 12. 2026): naloga iz Evklidove pole v slogu mature ali NPZ (content/exam-papers,
// GET /api/exam-papers/ours/:id) se prilepi na vrh nove strani, rešitev učenec piše pod njo. Točkovnik (odgovor in
// točkovanje vsakega dela) se odpre z gumbom; učenec si točke šteje sam (kot pri poskusni poli, public/our-paper.js),
// vsota se shrani v predmet (tocke: { del: točke }).
// Predmet: { vrsta: "naloga", id, x, y, w, h, vnos: "<pola>#<naloga>", c, tocke? } (server/zvezek.js cistPredmet).
import { partKey } from "../our-paper-key.js";

export const NALOGA_VNOS = /^([A-Za-z0-9-]{3,80})#((?:\d+-)?[A-Z]?\d{1,3})$/;
export const kljucNaloge = (tk) => `${tk.pola ? `${tk.pola}-` : ""}${tk.section || ""}${tk.n}`;
// Ključ dela v tocke: črka dela (»a«) ali »-« pri nalogi brez delov.
export const kljucDela = (p) => p.id || "-";
export const vsotaTock = (tk, tocke = {}) => ({
  got: tk.parts.reduce((s, p) => s + Math.min(p.points, tocke[kljucDela(p)] || 0), 0),
  max: tk.parts.reduce((s, p) => s + p.points, 0),
  ocenjeno: tk.parts.some((p) => tocke[kljucDela(p)] !== undefined),
});

const pole = new Map();
export function naloziPolo(id) {
  if (!pole.has(id))
    pole.set(
      id,
      fetch(`/api/exam-papers/ours/${encodeURIComponent(id)}`)
        .then((r) => (r.ok ? r.json() : Promise.reject(new Error(String(r.status)))))
        .catch((e) => {
          pole.delete(id);
          throw e;
        }),
    );
  return pole.get(id);
}
export async function najdiNalogo(vnos) {
  const m = NALOGA_VNOS.exec(String(vnos || ""));
  if (!m) return null;
  const paper = await naloziPolo(m[1]);
  const tk = paper.tasks.find((x) => kljucNaloge(x) === m[2]);
  return tk ? { paper, tk } : null;
}

// Slike nalog: strežnik jih preveri (server/our-papers.js validatePaper), tu še DOMPurify s profilom svg.
const slika = (svg) => (svg && globalThis.DOMPurify ? `<figure class="zv-n-slika">${globalThis.DOMPurify.sanitize(svg, { USE_PROFILES: { svg: true } })}</figure>` : "");

// HTML naloge v zvezku. vir: oznaka pole (»Splošna matura – Matematika …«, nalogo je napisal Evklid, ne RIC).
// odprt: točkovnik (odgovor, točkovanje in štetje točk) pod vsakim delom.
export function htmlNaloge(paper, tk, { rich, esc, t, vir = "", tocke = {}, odprt = false, samoBranje = false }) {
  const v = vsotaTock(tk, tocke);
  const deli = tk.parts
    .map((p) => {
      const choices = p.format === "choice" && p.choices ? `<ol class="zv-n-izbire" type="A">${p.choices.map((c) => `<li>${rich(c)}</li>`).join("")}</ol>` : "";
      const k = kljucDela(p);
      const dobil = tocke[k];
      const tockovnik = odprt
        ? `<div class="zv-n-tockovnik">
            ${p.answer ? `<p><b>${esc(t("zv.task.answer"))}</b> ${rich(p.answer)}</p>` : ""}
            ${p.scoring ? `<div class="zv-n-tockovanje"><b>${esc(t("zv.task.scoring"))}</b> ${rich(p.scoring)}</div>` : ""}
            <div class="zv-n-stej" role="group" aria-label="${esc(t("zv.task.myPoints", { del: p.id || tk.n }))}">
              ${samoBranje ? "" : `<button type="button" class="zv-gumb" data-n-del="${esc(k)}" data-n-d="-1" aria-label="${esc(t("zv.task.less"))}"${(dobil ?? 0) <= 0 ? " disabled" : ""}>−</button>`}
              <span class="zv-n-tocke">${dobil === undefined ? "–" : dobil} / ${p.points}</span>
              ${samoBranje ? "" : `<button type="button" class="zv-gumb" data-n-del="${esc(k)}" data-n-d="1" aria-label="${esc(t("zv.task.more"))}"${(dobil ?? 0) >= p.points ? " disabled" : ""}>+</button>`}
            </div>
          </div>`
        : "";
      return `<li class="zv-n-del"><span class="zv-n-no">${esc(p.id ? `${p.id})` : "")}</span><div class="zv-n-besedilo">${rich(p.text || "")}${slika(p.figure)}${choices}</div><span class="zv-n-pts">${esc(t("zv.task.points", { n: p.points }))}</span>${tockovnik}</li>`;
    })
    .join("");
  return `<div class="zv-n-glava">
      <span class="zv-n-naslov">${esc([tk.pola ? t("zv.task.pola", { n: tk.pola }) : "", t("zv.task.title", { n: `${tk.section || ""}${tk.n}` })].filter(Boolean).join(" · "))}</span>
      <span class="zv-n-vir">${esc(t("zv.task.source", { paper: vir || paper.id }))}</span>
      ${v.ocenjeno ? `<span class="zv-n-vsota">${esc(t("zv.task.sum", { got: v.got, max: v.max }))}</span>` : ""}
      <button type="button" class="zv-n-gumb" data-n-tockovnik aria-expanded="${odprt}">${esc(t(odprt ? "zv.task.hideScoring" : "zv.task.scoringBtn"))}</button>
    </div>
    ${tk.intro ? `<div class="zv-n-uvod">${rich(tk.intro)}</div>` : ""}${slika(tk.figure)}
    <ol class="zv-n-deli">${deli}</ol>`;
}

// Za preizkus in strežnik: deli naloge s ključi poskusne pole (isti kot public/our-paper-key.js partKey).
export const deliNaloge = (tk) => tk.parts.map((p) => ({ kljuc: kljucDela(p), pola: partKey(tk, p), max: p.points }));
