// Naloga na strani (ideja 12, j 3. 12. 2026): naloga iz Evklidove pole v slogu mature ali NPZ (content/exam-papers,
// GET /api/exam-papers/ours/:id) se prilepi na vrh nove strani, rešitev učenec piše pod njo. Točkovnik (odgovor in
// točkovanje vsakega dela) se odpre z gumbom; učenec si točke šteje sam (kot pri poskusni poli, public/our-paper.js),
// vsota se shrani v predmet (tocke: { del: točke }).
// Predmet: { vrsta: "naloga", id, x, y, w, h, vnos: "<pola>#<naloga>", c, tocke?, pz? } (server/zvezek.js cistPredmet);
// pz: naloga pole v zvezku (funkcija 13), 1 = točkovnik zaklenjen do oddaje, 2 = pola oddana; zc = začetek reševanja.
import { partKey } from "../our-paper-key.js";
import { zavrzi } from "../odgovor.js";

export const MAX_BESEDILA = 3000; // naloga s fotografije (ideja 13), server/zvezek.js MAX_BESEDILA
export const NALOGA_VNOS = /^([A-Za-z0-9-]{3,80})#((?:\d+-)?[A-Z]?\d{1,3})$/;
export const kljucNaloge = (tk) => `${tk.pola ? `${tk.pola}-` : ""}${tk.section || ""}${tk.n}`;
// Ključ dela v tocke: črka dela (»a«) ali »-« pri nalogi brez delov.
export const kljucDela = (p) => p.id || "-";
export const vsotaTock = (tk, tocke = {}) => ({
  got: tk.parts.reduce((s, p) => s + Math.min(p.points, tocke[kljucDela(p)] || 0), 0),
  max: tk.parts.reduce((s, p) => s + p.points, 0),
  ocenjeno: tk.parts.some((p) => tocke[kljucDela(p)] !== undefined),
});
// Oddane naloge (pz 2) pole paperId na straneh zvezka, vsaka naloga (vnos) enkrat: podvojena stran pole ne podvoji točk;
// šteje prva po vrsti strani, običajno izvirnik (AUDIT-305).
export function nalogePole(strani, paperId) {
  const videne = new Set();
  return strani
    .flatMap((st) => (st.predmeti || []).filter((p) => p.vrsta === "naloga" && p.pz === 2 && p.vnos.startsWith(`${paperId}#`)))
    .filter((p) => !videne.has(p.vnos) && videne.add(p.vnos));
}

const pole = new Map();
export function naloziPolo(id) {
  if (!pole.has(id))
    pole.set(
      id,
      fetch(`/api/exam-papers/ours/${encodeURIComponent(id)}`)
        .then((r) => (r.ok ? r.json() : (zavrzi(r), Promise.reject(new Error(String(r.status))))))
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

// Slike nalog: strežnik jih preveri (server/our-papers.js validatePaper), tu še DOMPurify s profilom svg. Kot
// pregledovalnik pole (public/our-paper.js izrisPole clean): <use> ostane le z notranjo povezavo, oznake (id) dobijo
// predpono slike, da si naloge na več straneh ne delijo puščic (skrita stran bi jih skrila drugim).
let stSlike = 0;
export function cistaSlika(svg, purify = globalThis.DOMPurify) {
  if (!svg || !purify) return "";
  const frag = purify.sanitize(svg, { USE_PROFILES: { svg: true }, ADD_TAGS: ["use"], RETURN_DOM_FRAGMENT: true });
  for (const u of frag.querySelectorAll("use")) if ([...u.attributes].some((a) => a.localName === "href" && !a.value.startsWith("#"))) u.remove();
  const ids = new Map();
  const pre = `zn${++stSlike}-`;
  for (const n of frag.querySelectorAll("[id]")) ids.set(n.id, (n.id = pre + n.id));
  if (ids.size)
    for (const n of frag.querySelectorAll("*"))
      for (const a of [...n.attributes]) {
        const v = a.value.replace(/url\(\s*(["']?)#([^"')\s]+)\1\s*\)/g, (m, q, id) => (ids.has(id) ? `url(#${ids.get(id)})` : m));
        const w = a.localName === "href" && v.startsWith("#") && ids.has(v.slice(1)) ? `#${ids.get(v.slice(1))}` : v;
        if (w !== a.value) a.value = w;
      }
  const box = document.createElement("div");
  box.append(frag);
  return box.innerHTML;
}
// Navodila naloge na karo ali črte (j 5. 12. 2026): vrstica besedila je visoka en kvadratek (na črtah razmik črt),
// vsak blok (glava, odstavek, slika, del naloge, izbira, prikazana formula) se začne na črti mreže; blok, višji od
// vrstic (ulomek, slika), zasede cele vrstice. korak: razmik mreže v točkah strani (0 = prazen papir, brez
// poravnave); y: zgornji rob predmeta na strani; m: merilo pomanjšane naloge (odstotki, vsebina je izrisana širše).
// Na črtah besedilo sede na črto (dvig, CSS .zv-n-crte), dvig se doda po merjenju. Vrne true, ko je poravnana;
// skrit element (stran izven pogleda, skriti predmeti) ostane neporavnan (false), poravna se, ko ga spet vidiš.
// Glava (naslov, vir, gumbi) je vrstica flex: poravna se cela, ne vsak njen del. Omejitev: visok ulomek sredi
// odstavka (v vrstici) zamakne vrstice za njim do naslednjega bloka.
const BLOKI = new Set(["block", "list-item", "flex", "grid", "table", "flow-root"]);
export function poravnajVrstice(el, { korak = 0, y = 0, m = 0, crte = false } = {}) {
  el.classList.remove("zv-n-crte");
  const bloki = [...el.querySelectorAll("*")].filter((b) => !b.parentElement.closest(".katex, svg, .zv-n-glava") && b.tagName !== "svg" && b.tagName !== "BUTTON");
  for (const b of bloki) b.style.paddingTop = b.style.paddingBottom = "";
  const notri = m ? (korak * 100) / m : korak; // vrstica v točkah vsebine
  const vidna = !!korak && el.isConnected && el.offsetHeight > 0;
  el.classList.toggle("zv-n-poravnano", vidna);
  el.style.setProperty("--zv-vr", vidna ? `${notri}px` : "");
  if (!vidna) return !korak;
  const s = el.getBoundingClientRect().height / el.offsetHeight; // točke strani → zaslon (povečava platna)
  if (!s) return false;
  for (const b of bloki) {
    if (!BLOKI.has(getComputedStyle(b).display)) continue;
    const yb = y + (b.getBoundingClientRect().top - el.getBoundingClientRect().top) / s;
    const manjka = Math.ceil(yb / korak - 0.02) * korak - yb;
    if (manjka > 0.5) b.style.paddingTop = `${(manjka * notri) / korak}px`;
    // prikazana formula ali slika sredi odstavka: konča se na črti, da besedilo za njo spet sede v vrstico
    if (b.matches(".katex-display, figure")) {
      const h = b.getBoundingClientRect().height / s - (manjka > 0.5 ? manjka : 0);
      const dno = Math.ceil(h / korak - 0.02) * korak - h;
      if (dno > 0.5) b.style.paddingBottom = `${(dno * notri) / korak}px`;
    }
  }
  el.style.setProperty("--zv-dvig", `${Math.round(notri * 0.22)}px`);
  el.classList.toggle("zv-n-crte", crte);
  return true;
}
const slika = (svg) => (svg ? `<figure class="zv-n-slika">${cistaSlika(svg)}</figure>` : "");

// HTML naloge v zvezku. vir: oznaka pole (»Splošna matura – Matematika …«, nalogo je napisal Evklid, ne RIC).
// Točkovnik (odgovor, točkovanje in štetje točk) je v okencu (htmlTockovnika), da ne prekrije učenčeve rešitve.
// zaklenjeno (pola v zvezku, funkcija 13): točkovnika še ni, namesto njega gumb »Oddaj polo«.
// podobna (funkcija 14): gumb »Podobna naloga« (ne med polo in ne v branju)
export function htmlNaloge(paper, tk, { rich, esc, t, vir = "", tocke = {}, zaklenjeno = false, podobna = true }) {
  const v = vsotaTock(tk, tocke);
  const deli = tk.parts
    .map((p) => {
      const choices = p.format === "choice" && p.choices ? `<ol class="zv-n-izbire" type="A">${p.choices.map((c) => `<li>${rich(c)}</li>`).join("")}</ol>` : "";
      return `<li class="zv-n-del"><span class="zv-n-no">${esc(p.id ? `${p.id})` : "")}</span><div class="zv-n-besedilo">${rich(p.text || "")}${slika(p.figure)}${choices}</div><span class="zv-n-pts">${esc(t("zv.task.points", { n: p.points }))}</span></li>`;
    })
    .join("");
  return `<div class="zv-n-glava">
      <span class="zv-n-naslov">${esc(imeNaloge(tk, t))}</span>
      <span class="zv-n-vir">${esc(t("zv.task.source", { paper: vir || paper.id }))}</span>
      ${v.ocenjeno && !zaklenjeno ? `<span class="zv-n-vsota">${esc(t("zv.task.sum", { got: v.got, max: v.max }))}</span>` : ""}
      ${zaklenjeno ? `<button type="button" class="zv-n-gumb" data-n-oddaj aria-haspopup="dialog">${esc(t("zv.exam.submit"))}</button>` : `<button type="button" class="zv-n-gumb" data-n-tockovnik aria-haspopup="dialog">${esc(t("zv.task.scoringBtn"))}</button>`}
      ${podobna && !zaklenjeno ? `<button type="button" class="zv-n-gumb" data-n-podobna>${esc(t("zv.similar.btn"))}</button>` : ""}
    </div>
    ${tk.intro ? `<div class="zv-n-uvod">${rich(tk.intro)}</div>` : ""}${slika(tk.figure)}
    <ol class="zv-n-deli">${deli}</ol>`;
}
export const imeNaloge = (tk, t) => [tk.pola ? t("zv.task.pola", { n: tk.pola }) : "", t("zv.task.title", { n: `${tk.section || ""}${tk.n}` })].filter(Boolean).join(" · ");
// Štetje točk enega dela: »2 / 3« in gumba − + (brez gumbov samo za branje).
export function stejDel(p, dobil, { esc, t, samoBranje = false }) {
  const k = kljucDela(p);
  return `${samoBranje ? "" : `<button type="button" class="zv-gumb" data-n-del="${esc(k)}" data-n-d="-1" aria-label="${esc(t("zv.task.less"))}"${(dobil ?? 0) <= 0 ? " disabled" : ""}>−</button>`}
      <span class="zv-n-tocke" aria-live="polite">${dobil === undefined ? "–" : dobil} / ${p.points}</span>
      ${samoBranje ? "" : `<button type="button" class="zv-gumb" data-n-del="${esc(k)}" data-n-d="1" aria-label="${esc(t("zv.task.more"))}"${(dobil ?? 0) >= p.points ? " disabled" : ""}>+</button>`}`;
}
// Točkovnik v okencu: po delih odgovor (s sliko rešitve), točkovanje in štetje točk.
export function htmlTockovnika(tk, { rich, esc, t, tocke = {}, samoBranje = false }) {
  const v = vsotaTock(tk, tocke);
  const deli = tk.parts
    .map((p) => {
      const del = p.id ? `${p.id})` : "";
      return `<section class="zv-n-tdel">
        ${del ? `<h3>${esc(del)} <span class="zv-n-pts">${esc(t("zv.task.points", { n: p.points }))}</span></h3>` : ""}
        ${p.answer ? `<div class="zv-n-odg"><b>${esc(t("zv.task.answer"))}</b> ${rich(p.answer)}</div>` : ""}${slika(p.solutionFigure)}
        ${p.scoring ? `<div class="zv-n-tockovanje"><b>${esc(t("zv.task.scoring"))}</b> ${rich(p.scoring)}</div>` : ""}
        <div class="zv-n-stej" role="group" aria-label="${esc(t("zv.task.myPoints", { del: p.id || `${tk.section || ""}${tk.n}` }))}" data-n-stej="${esc(kljucDela(p))}">${stejDel(p, tocke[kljucDela(p)], { esc, t, samoBranje })}</div>
      </section>`;
    })
    .join("");
  return `<h2>${esc(t("zv.task.scoringBtn"))} · ${esc(imeNaloge(tk, t))}</h2>
    <p class="zv-n-tvsota" aria-live="polite">${esc(t("zv.task.sum", { got: v.got, max: v.max }))}</p>
    <div class="zv-n-tdeli">${deli}</div>`;
}

// Za preizkus in strežnik: deli naloge s ključi poskusne pole (isti kot public/our-paper-key.js partKey).
export const deliNaloge = (tk) => tk.parts.map((p) => ({ kljuc: kljucDela(p), pola: partKey(tk, p), max: p.points }));

// Naloga s fotografije (ideja 13, j 3. 12. 2026): prepis Evklida (server/scan.js readTaskPhoto, kot kamera v
// Inštruktorju) na vrhu nove strani. Učenec ga pred lepljenjem pregleda; slike iz naloge prepis ne nadomesti (sl).
export function htmlFotoNaloge(p, { rich, esc, t }) {
  return `<div class="zv-n-glava">
      <span class="zv-n-naslov">${esc(t("zv.photo.title"))}</span>
      <span class="zv-n-vir">${esc(t("zv.photo.source"))}</span>
    </div>
    <div class="zv-n-besedilo zv-n-foto">${rich(p.besedilo)}</div>
    ${p.sl === 1 ? `<p class="zv-n-opomba">${esc(t("zv.photo.figure"))}</p>` : ""}`;
}
// Podobna naloga za vajo (funkcija 14, server/zvezek-vaja.js): naloga iz generatorja Vadnice, vnos = ime teme.
// Rešitev in odgovor sta v okencu (htmlResitveVaje), ki ga odpre »Pokaži rešitev«; »Še ena podobna« da novo nalogo
// iste teme. gumbi = false: brez gumbov (branje).
export function htmlVaje(p, { rich, esc, t, gumbi = true }) {
  return `<div class="zv-n-glava">
      <span class="zv-n-naslov">${esc(t("zv.similar.title"))}</span>
      <span class="zv-n-vir">${esc(t("zv.similar.source", { tema: p.vnos }))}</span>
      ${gumbi ? `<button type="button" class="zv-n-gumb" data-v-resitev aria-haspopup="dialog">${esc(t("zv.similar.show"))}</button><button type="button" class="zv-n-gumb" data-v-se>${esc(t("zv.similar.another"))}</button>` : ""}
    </div>
    <div class="zv-n-besedilo zv-n-foto">${rich(p.besedilo)}</div>`;
}
export function htmlResitveVaje(p, { rich, esc, t }) {
  return `<h2>${esc(t("zv.similar.solution"))}</h2>
    ${p.odgovor ? `<div class="zv-n-odg"><b>${esc(t("zv.similar.answer"))}</b> ${rich(p.odgovor)}</div>` : ""}
    <div class="zv-n-tockovanje zv-n-foto"><b>${esc(t("zv.similar.steps"))}</b> ${rich(p.resitev)}</div>`;
}
// Kratek opis prepisa v eni vrstici (vnos predmeta, bralnik zaslona in izbira): brez $ in ukazov LaTeX.
export const povzetek = (s, n = 120) =>
  String(s || "")
    .replace(/\$+/g, "")
    .replace(/\\[a-z]+\{?|[{}]/gi, "")
    .replace(/\s+/g, " ")
    .trim()
    .slice(0, n);
// Prepis s fotografije (server/scan.js readTaskPhoto, JSON.parse): ukaz LaTeX brez podvojene poševnice v JSON postane
// krmilni znak (\frac → U+000C »rac«, \beta → U+0008, \theta → tabulator, \right → CR, \neq v formuli → nova vrstica).
// Te vrnemo v ukaz; preostale krmilne znake (razen nove vrstice) odstranimo, da strežnik strani ne zavrne.
export function popraviPrepis(s) {
  return String(s || "")
    .replace(/\u0008/g, "\\b")
    .replace(/\u000c/g, "\\f")
    .replace(/\u000b/g, "\\v")
    .replace(/\r(?=[a-z]{2})/g, "\\r")
    .replace(/\t(?=[a-z]{2})/g, "\\t")
    .replace(/\r\n?/g, "\n")
    .replace(/\$[^$]*\$/g, (m) => m.replace(/\n(?=[a-z]{2})/g, "\\n"))
    .replace(/[\u0000-\u0009\u000b-\u001f\u007f]/g, (c) => (c === "\t" ? " " : ""));
}
