// Izvoz v PDF in tisk (ideja 17, j 3. 12. 2026): strani zvezka (ena ali vse) se za tisk izrišejo kot vektorska slika
// SVG (papir s predlogo in poteze, ostre tudi pri povečavi PDF-ja) z Evklidovimi zapisi nad njo, nato brskalnikov
// tisk, kjer učenec izbere tiskalnik ali »Shrani kot PDF«. Stran 800 × 1120 točk zapolni širino lista A4.
// Poteze riše enako kot platno (public/zvezek/stran.js potZaPotezo, risiPotezo, risiPapir).
import { STRAN_W as W, STRAN_H as H, PERO_BARVE, OZN_BARVA, obris, polmer } from "./poteza.js";
import { KARO, CRTE, DELITEV_X } from "./oblike.js";
import { okvirni } from "./stran.js";

const f = (x) => String(Math.round(x * 100) / 100);
// Pot ene poteze v zapisu SVG: pero je obris s krivuljami skozi razpolovišča, ravna črta in označevalnik sta lomljenki.
export function potSvg(s) {
  if (s.o === "pero" && !s.r) {
    const o = obris(s);
    const n = o.length;
    if (!n) return "";
    const sr = (a, b) => [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2];
    const z = sr(o[n - 1], o[0]);
    let d = `M${f(z[0])} ${f(z[1])}`;
    for (let i = 0; i < n; i++) {
      const m = sr(o[i], o[(i + 1) % n]);
      d += `Q${f(o[i][0])} ${f(o[i][1])} ${f(m[0])} ${f(m[1])}`;
    }
    return `${d}Z`;
  }
  if (!s.pts?.length) return "";
  let d = s.pts.map(([x, y], i) => `${i ? "L" : "M"}${f(x)} ${f(y)}`).join("");
  if (s.pts.length === 1) d += `L${f(s.pts[0][0] + 0.01)} ${f(s.pts[0][1])}`;
  return d;
}
function potezaSvg(s) {
  const d = potSvg(s);
  if (!d) return "";
  if (s.o === "oznacevalec")
    return `<path d="${d}" fill="none" stroke="${OZN_BARVA}" stroke-opacity="0.38" stroke-width="${f(polmer(s) * 2)}" stroke-linecap="${s.r ? "butt" : "round"}" stroke-linejoin="round"/>`;
  const barva = PERO_BARVE[s.b] || PERO_BARVE.modra;
  if (s.r) return `<path d="${d}" fill="none" stroke="${barva}" stroke-width="${f(polmer(s) * 2)}" stroke-linecap="round" stroke-linejoin="round"/>`;
  return `<path d="${d}" fill="${barva}"/>`;
}
// Papir s predlogo (bel list, da tisk ne porabi barve za ozadje) in poteze: označevalnik pod črnilom.
export function svgStrani(stran) {
  const crte = [];
  if (stran.predloga === "karo") {
    for (let x = 0; x <= W; x += KARO) crte.push(`M${x} 0V${H}`);
    for (let y = 0; y <= H; y += KARO) crte.push(`M0 ${y}H${W}`);
  }
  if (stran.predloga === "crte") for (let y = 3 * CRTE; y <= H; y += CRTE) crte.push(`M0 ${y}H${W}`);
  const papir = crte.length ? `<path d="${crte.join("")}" stroke="rgba(70, 110, 170, ${stran.predloga === "karo" ? 0.28 : 0.38})" stroke-width="0.6" fill="none"/>` : "";
  const delitev = stran.predloga !== "prazno" ? `<path d="M${DELITEV_X} 0V${H}" stroke="rgba(210, 55, 55, 0.38)" stroke-width="0.8"/>` : "";
  const poteze = stran.poteze || [];
  const ozn = poteze.filter((s) => s.o === "oznacevalec").map(potezaSvg).join("");
  const crnilo = poteze.filter((s) => s.o !== "oznacevalec").map(potezaSvg).join("");
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" aria-hidden="true"><rect width="${W}" height="${H}" fill="#fff"/>${papir}${delitev}<g>${ozn}</g><g>${crnilo}</g></svg>`;
}

// Pripravi strani za tisk in odpre brskalnikov tisk. ustvariPredmet(p) → element Evklidovega zapisa (brez, ko so
// zapisi skriti); izrisi: WeakMap element → obljuba konca izrisa (grafi, tabele, KaTeX), počakamo največ cakaj ms.
let pospravi = null; // prejšnja priprava (če afterprint ni prišel): odstrani strani in vrni naslov
export async function natisni(strani, { naslov = "", ustvariPredmet = null, izrisi = null, cakaj = 8000, tiskaj = () => print() } = {}) {
  pospravi?.();
  document.querySelector(".zv-tisk")?.remove();
  const box = document.createElement("div");
  box.className = "zv-tisk";
  box.setAttribute("aria-hidden", "true");
  const cakam = [];
  for (const st of strani) {
    const list = document.createElement("section");
    list.className = "zv-tisk-stran";
    const v = document.createElement("div");
    v.className = "zv-tisk-list";
    v.innerHTML = svgStrani(st);
    if (ustvariPredmet)
      for (const p of st.predmeti || []) {
        const el = ustvariPredmet(p);
        el.classList.add("zv-predmet");
        el.dataset.vrsta = p.vrsta;
        el.style.transform = `translate(${p.x}px, ${p.y}px)${okvirni(p) ? "" : " translateY(-50%)"}`;
        v.append(el);
        if (izrisi?.get(el)) cakam.push(izrisi.get(el));
      }
    list.append(v);
    box.append(list);
  }
  document.body.append(box);
  let casovnik;
  await Promise.race([Promise.allSettled(cakam), new Promise((ok) => (casovnik = setTimeout(ok, cakaj)))]);
  clearTimeout(casovnik);
  await document.fonts?.ready;
  const prej = document.title;
  if (naslov) document.title = naslov; // ime datoteke PDF
  document.body.classList.add("zv-tiskam");
  const pocisti = () => {
    removeEventListener("afterprint", pocisti);
    pospravi = null;
    document.body.classList.remove("zv-tiskam");
    box.remove();
    document.title = prej;
  };
  pospravi = pocisti;
  addEventListener("afterprint", pocisti);
  tiskaj();
  return box;
}

// Okence »PDF in tisk«: tekoča stran ali cel zvezek.
export function htmlIzvoza(tekoca, n, { esc, t }) {
  const izbira = (v, besedilo, da) => `<label class="zv-izvoz-izbira"><input type="radio" name="obseg" value="${v}"${da ? " checked" : ""}><span>${esc(besedilo)}</span></label>`;
  return `<h2>${esc(t("zv.print.title"))}</h2>
    ${n > 1 ? `<fieldset class="zv-izvoz-obseg"><legend>${esc(t("zv.print.range"))}</legend>${izbira("stran", t("zv.print.page", { i: tekoca + 1 }), true)}${izbira("vse", t("zv.print.all", { n }), false)}</fieldset>` : ""}
    <p class="muted">${esc(t("zv.print.hint"))}</p>`;
}
