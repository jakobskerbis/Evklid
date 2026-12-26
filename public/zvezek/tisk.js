// Izvoz v PDF in tisk (ideja 17, j 3. 12. 2026): strani zvezka (ena ali vse) se za tisk izrišejo kot vektorska slika
// SVG (papir s predlogo in poteze, ostre tudi pri povečavi PDF-ja) z Evklidovimi zapisi nad njo, nato brskalnikov
// tisk, kjer učenec izbere tiskalnik ali »Shrani kot PDF«. Stran 800 × 1120 točk zapolni širino lista A4; ležeča stran gre
// na ležeč list, A5 na A5 (funkcija 30: velikost in lega strani, zvezek.css .zv-tisk-stran[data-format]).
// Poteze riše enako kot platno (public/zvezek/stran.js potZaPotezo, risiPotezo, risiPapir).
import { mereStrani, barvaHex, OZN_BARVA, obris, polmer, POLNILO_ALFA, zapolnljiva, jeNeskoncna, obmocjeCrnila, listiTable, brezTraku, LIST, okvir, okvirPredmeta } from "./poteza.js";
import { KARO, CRTE, delitevX, sredinaX, izhodisce, imaDelitev, crtaDelitve, PREDLOGE_STRANI, delePredloge, napisPredloge } from "./oblike.js";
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
  const barva = barvaHex(s.b);
  const alfa = s.k === 2 ? ` opacity="0.65"` : ""; // svinčnik (funkcija 20): svetlejša sled, kot na zaslonu (zrno × prosojnost)
  // polnilo (funkcija 21) le sklenjenega lika; svinčnikova prosojnost samo na črti (polnilo kot na zaslonu)
  if (s.r && s.f === 1 && zapolnljiva(s)) return `<path d="${d}" fill="${barva}" fill-opacity="${POLNILO_ALFA}" stroke="${barva}" stroke-width="${f(polmer(s) * 2)}" stroke-linecap="round" stroke-linejoin="round"${alfa.replace("opacity", "stroke-opacity")}/>`;
  if (s.r) return `<path d="${d}" fill="none" stroke="${barva}" stroke-width="${f(polmer(s) * 2)}" stroke-linecap="round" stroke-linejoin="round"${alfa}/>`;
  return `<path d="${d}" fill="${barva}"${alfa}/>`;
}
// Predloga strani (funkcija 25) kot na zaslonu (stran.js risiPredlogo): karo, vrstice, okvir, napisi.
function svgPredloge(p, modra) {
  const d = delePredloge(p);
  let mr = "";
  for (const m of d.mreze) {
    for (let x = m.x0; x <= m.x1; x += KARO) mr += `M${x} ${m.y0}V${m.y1}`;
    for (let y = m.y0; y <= m.y1; y += KARO) mr += `M${m.x0} ${y}H${m.x1}`;
  }
  const vr = d.vrstice.map(([a, b, y]) => `M${a} ${y}H${b}`).join("");
  const ok = d.crte.map(([a, g, b, h]) => `M${a} ${g}L${b} ${h}`).join("");
  const esc = (s) => s.replace(/[&<>"]/g, (z) => `&#${z.charCodeAt(0)};`);
  const napisi = d.napisi
    .map((n) => {
      const s = napisPredloge(n.k);
      if (!s) return "";
      // ocena širine (SVG brez merjenja): predolg napis se stisne v svoj stolpec
      const stisni = s.length * n.v * 0.6 > n.w ? ` textLength="${n.w}" lengthAdjust="spacingAndGlyphs"` : "";
      return `<text x="${n.x}" y="${n.y}" font-size="${n.v}"${n.b ? ' font-weight="700"' : ""}${stisni}>${esc(s)}</text>`;
    })
    .join("");
  return modra(mr, 0.28) + modra(vr, 0.38) + modra(ok, 0.62, 1.2) + (napisi ? `<g fill="#4a6286" font-family="system-ui, sans-serif">${napisi}</g>` : "");
}
// Papir s predlogo (bel list, da tisk ne porabi barve za ozadje) in poteze: označevalnik pod črnilom.
// obmocje [x0, y0, x1, y1]: le ta del strani (neskončna tabla: list ali okvir črnila; viewBox, poteze v njem), velikost
// [širina, višina] SVG (privzeto kot območje). Brez: cela stran [0, 0, W, H] kot doslej.
export const NAJMANJ_RAZMIK = 3;
export function svgStrani(stran, obmocje = null, velikost = null) {
  const p = stran.predloga;
  const [W, H] = mereStrani(stran);
  const [X0, Y0, X1, Y1] = obmocje || [0, 0, W, H], SW = X1 - X0, SH = Y1 - Y0;
  const modra = (d, a, w = 0.6) => (d ? `<path d="${d}" stroke="rgba(70, 110, 170, ${a})" stroke-width="${w}" fill="none"/>` : "");
  const zacetek = (a, k) => Math.ceil(a / k) * k;
  // pomanjšana tabla (en list): vzorec papirja z razmikom pod NAJMANJ_RAZMIK točk lista se izpusti (kot na zaslonu;
  // pike na veliki tabli bi bile milijon poti). Cela stran in list v naravni velikosti: merilo 1, kot doslej.
  const merilo = velikost ? velikost[0] / SW : 1;
  const gosto = (k) => k * merilo < NAJMANJ_RAZMIK;
  const mreza = (k) => {
    if (gosto(k)) return "";
    let d = "";
    for (let x = zacetek(X0, k); x <= X1; x += k) d += `M${x} ${Y0}V${Y1}`;
    for (let y = zacetek(Y0, k); y <= Y1; y += k) d += `M${X0} ${y}H${X1}`;
    return d;
  };
  let papir = "";
  if (p === "karo" || p === "koord" || p === "stolpca") papir = modra(mreza(KARO), 0.28);
  if (p === "sirok") papir = modra(mreza(2 * KARO), 0.3);
  if (p === "mm") papir = modra(mreza(KARO / 5), 0.2, 0.3) + modra(mreza(KARO), 0.26, 0.5) + modra(mreza(2 * KARO), 0.42, 0.7);
  if (p === "tocke" && !gosto(KARO)) {
    // pika = ničelna daljica z okroglim koncem
    let d = "";
    for (let x = zacetek(X0, KARO); x <= X1; x += KARO) for (let y = zacetek(Y0, KARO); y <= Y1; y += KARO) d += `M${x} ${y}h0`;
    papir = `<path d="${d}" stroke="rgba(70, 110, 170, 0.6)" stroke-width="2" stroke-linecap="round" fill="none"/>`;
  }
  if (p === "crte" && !gosto(CRTE)) {
    let d = "";
    // neskončna tabla brez zgornjega roba (kot na zaslonu)
    for (let y = obmocje ? zacetek(Y0, CRTE) : 3 * CRTE; y <= Y1; y += CRTE) d += `M${X0} ${y}H${X1}`;
    papir = modra(d, 0.38);
  }
  if (p === "koord") {
    const [ox, oy] = izhodisce(W, H), a = 8, k = KARO;
    papir += `<path d="M${k} ${oy}H${W - k}M${ox} ${H - k}V${k}M${W - k - a} ${oy - a / 2}L${W - k} ${oy}L${W - k - a} ${oy + a / 2}M${ox - a / 2} ${k + a}L${ox} ${k}L${ox + a / 2} ${k + a}" stroke="#2b4a75" stroke-width="1.4" stroke-linecap="round" fill="none"/>`;
    papir += `<g fill="#2b4a75" font-family="'Times New Roman', serif"><text x="${W - k - 10}" y="${oy + 18}" font-size="16" font-style="italic">x</text><text x="${ox + 7}" y="${k + 12}" font-size="16" font-style="italic">y</text><text x="${ox - 12}" y="${oy + 15}" font-size="14">0</text></g>`;
  }
  if (PREDLOGE_STRANI.includes(p)) papir += svgPredloge(p, modra);
  const xd = crtaDelitve(p, W);
  const delitev = xd != null && xd >= X0 && xd <= X1 ? `<path d="M${xd} ${Y0}V${Y1}" stroke="rgba(210, 55, 55, 0.38)" stroke-width="0.8"/>` : "";
  // v območju: le poteze, ki ga sekajo (velika tabla na več listih)
  const vObmocju = (s) => {
    if (!obmocje) return true;
    const b = s.okvir || okvir(s.pts || []), r = polmer(s, 1) + 1;
    return !(b.x1 + r < X0 || b.x0 - r > X1 || b.y1 + r < Y0 || b.y0 - r > Y1);
  };
  const poteze = (stran.poteze || []).filter(vObmocju);
  const ozn = poteze.filter((s) => s.o === "oznacevalec").map(potezaSvg).join("");
  // trakov (funkcija 3) PDF in tisk ne kažeta: rešitev je na papirju vidna
  const crnilo = poteze.filter((s) => s.o === "pero").map(potezaSvg).join("");
  const [VW, VH] = velikost || [SW, SH];
  const list = obmocje ? `<rect x="${f(X0)}" y="${f(Y0)}" width="${f(SW)}" height="${f(SH)}" fill="#fff"/>` : `<rect width="${W}" height="${H}" fill="#fff"/>`;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="${f(X0)} ${f(Y0)} ${f(SW)} ${f(SH)}" width="${f(VW)}" height="${f(VH)}" aria-hidden="true">${list}${papir}${delitev}<g>${ozn}</g><g>${crnilo}</g></svg>`;
}

// Listi neskončne table za tisk (načrt, odločitev 5, možnost C): »listi« (privzeto, B) v naravni velikosti na listih A4
// ležeče (poteza.js listiTable, prazni izpuščeni); »en« (A) okvir črnila pomanjšan na en list A4 ležeče. Tabla, ki bi
// v naravni velikosti potrebovala več kot MAX_LISTOV listov, se natisne pomanjšana na en list (okence izvoza to pove).
// Vrne [{ ob: [x0, y0, x1, y1] (del table na listu, razmerje lista), f (merilo: točke lista na točko table) }].
export const NACINI_TABLE = Object.freeze(["listi", "en"]);
export const MAX_LISTOV = 40;
export const prevecListov = (st) => jeNeskoncna(st) && listiTable(st).length > MAX_LISTOV;
export function listiZaTisk(st, nacin = "listi") {
  const [LW, LH] = LIST;
  if (nacin !== "en") {
    const l = listiTable(st);
    if (l.length <= MAX_LISTOV) return l.map((ob) => ({ ob, f: 1 }));
  }
  // trak se ne natisne: le trak je kot prazna tabla (ves obseg), ob zapisu ne razširi lista
  const [x0, y0, x1, y1] = obmocjeCrnila(brezTraku(st), { rob: 40, min: [LW, LH] });
  // območje v razmerju lista, na sredini (cel okvir črnila na listu)
  const f = Math.min(LW / (x1 - x0), LH / (y1 - y0)), w = LW / f, h = LH / f, cx = (x0 + x1) / 2, cy = (y0 + y1) / 2;
  return [{ ob: [cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2], f }];
}

// Ali okvir predmeta p (okvirPredmeta) seka list ob = [x0, y0, x1, y1] (desni in spodnji rob lista že pripadata naslednjemu).
export function predmetNaListu(p, [x0, y0, x1, y1]) {
  const b = okvirPredmeta(p);
  return !!b && b.x1 >= x0 && b.x0 < x1 && b.y1 >= y0 && b.y0 < y1;
}

// Pripravi strani za tisk in odpre brskalnikov tisk. ustvariPredmet(p, { tisk: true, stran }) → element zapisa (brez, ko so
// zapisi skriti); izrisi: WeakMap element → obljuba konca izrisa (grafi, tabele, KaTeX). Zapisi se izrišejo po NAHKRAT
// hkrati, vsak čaka največ cakaj ms; platno grafa ali tabele nato postane slika (pomnilnik platen na iPadu: sto strani
// z grafi bi sicer naenkrat zasedlo več sto MB). aktivno(): zvezek je še odprt (sicer se tisk ne odpre).
// Vrne { nedokoncani } (zapisi, ki se v času niso izrisali) ali null, ko se tisk ni odprl.
const NAHKRAT = 4;
let pospravi = null; // prejšnja priprava: odstrani strani, slike in vrne naslov
export const pospraviTisk = () => pospravi?.();
async function vSliko(cv, url) {
  try {
    if (!cv.width || !cv.height) return;
    const blob = await new Promise((ok) => cv.toBlob(ok));
    if (!blob) return;
    const img = document.createElement("img");
    img.src = URL.createObjectURL(blob);
    url.push(img.src);
    img.alt = "";
    img.className = cv.className;
    img.style.cssText = cv.style.cssText;
    img.style.width = `${cv.offsetWidth}px`;
    img.style.height = `${cv.offsetHeight}px`;
    cv.replaceWith(img);
    cv.width = cv.height = 0;
  } catch {}
}
// vkljuci(p): le ti predmeti (»Skrij Evklida«: le učenčev natisnjen zapis, funkcija 31); brez: vsi
// tabla: način tiska neskončne table (listiZaTisk: »listi« ali »en«)
export async function natisni(strani, { naslov = "", ustvariPredmet = null, vkljuci = null, izrisi = null, cakaj = 6000, aktivno = () => true, tiskaj = () => print(), tabla = "listi" } = {}) {
  pospravi?.();
  document.querySelector(".zv-tisk")?.remove();
  const box = document.createElement("div");
  box.className = "zv-tisk";
  // listi z imenom (@page zvezek-a4l …): brez njih ležeče strani pomanjšane na pokončen list (zvezek.css)
  if (!globalThis.CSS?.supports?.("page", "zvezek")) box.classList.add("zv-tisk-brez-listov");
  box.setAttribute("aria-hidden", "true");
  const url = [];
  const prej = document.title;
  let ziv = true, pospravljen = false;
  // Pospravi enkrat (AUDIT-305): preklican tisk (naslednji tisk ga pospravi) ob koncu svojega zadnjega zapisa ne sme
  // drugič vrniti naslova in razreda zv-tiskam, ki ju je medtem nastavil naslednji tisk; pozne slike le sprosti.
  const pocisti = () => {
    ziv = false;
    for (const u of url.splice(0)) URL.revokeObjectURL(u);
    if (pospravljen) return;
    pospravljen = true;
    if (pospravi === pospraviTa) pospravi = null;
    for (const d of ["pointerdown", "keydown"]) removeEventListener(d, poTisku, true);
    document.body.classList.remove("zv-tiskam");
    box.remove();
    document.title = prej;
  };
  // Pospravi šele ob naslednjem dotiku ali tipki po tisku (iOS in Android: »afterprint« lahko pride, preden je
  // predogled tiska izrisan), ob zaprtju zvezka ali ob naslednjem tisku.
  const poTisku = () => pocisti();
  const pospraviTa = () => pocisti();
  pospravi = pospraviTa;
  const zapisi = [];
  for (const st of strani) {
    // Vsi listi strani si delijo predmete. Za izris ni treba zadržati še vseh potez table.
    const stran = { predmeti: st.predmeti, predloga: st.predloga, format: st.format, ob: st.ob };
    // neskončna tabla: več listov A4 ležeče (ali en pomanjšan); predmet gre na vsak list, ki ga seka njegov okvir
    // (okvirPredmeta; plast predmetov je premaknjena in pomanjšana kot list, list ga obreže)
    const listi = jeNeskoncna(st) ? listiZaTisk(st, tabla) : [null];
    for (const L of listi) {
      const list = document.createElement("section");
      list.className = "zv-tisk-stran";
      if (L) list.dataset.format = "a4l"; // list A4 ležeče (zvezek.css)
      else if (st.format && st.format !== "a4") list.dataset.format = st.format;
      const v = document.createElement("div");
      v.className = "zv-tisk-list";
      v.innerHTML = L ? svgStrani(st, L.ob, LIST) : svgStrani(st);
      let plast = v;
      if (L) {
        plast = document.createElement("div");
        plast.className = "zv-tisk-predmeti";
        plast.style.cssText = `position:absolute;left:0;top:0;transform-origin:0 0;transform:scale(${L.f}) translate(${-L.ob[0]}px, ${-L.ob[1]}px)`;
        v.append(plast);
      }
      const naListu = (p) => !L || listi.length === 1 || predmetNaListu(p, L.ob);
      if (ustvariPredmet) for (const p of st.predmeti || []) if ((!vkljuci || vkljuci(p)) && naListu(p)) zapisi.push({ p, v: plast, stran });
      list.append(v);
      box.append(list);
    }
  }
  document.body.append(box);
  let nedokoncani = 0;
  let k = 0;
  const delavec = async () => {
    while (k < zapisi.length && ziv) {
      const { p, v, stran } = zapisi[k++];
      const el = ustvariPredmet(p, { tisk: true, stran });
      el.classList.add("zv-predmet");
      el.dataset.vrsta = p.vrsta;
      el.style.transform = `translate(${p.x}px, ${p.y}px)${okvirni(p) ? "" : " translateY(-50%)"}`;
      v.append(el);
      let casovnik;
      const pravocasno = await Promise.race([(izrisi?.get(el) || Promise.resolve()).then(() => true), new Promise((ok) => (casovnik = setTimeout(ok, cakaj, false)))]);
      clearTimeout(casovnik);
      if (!pravocasno) nedokoncani++;
      for (const cv of el.querySelectorAll("canvas")) await vSliko(cv, url);
    }
  };
  await Promise.all(Array.from({ length: NAHKRAT }, delavec));
  await document.fonts?.ready;
  if (!ziv || !aktivno()) {
    pocisti();
    return null;
  }
  if (naslov) document.title = naslov; // ime datoteke PDF
  document.body.classList.add("zv-tiskam");
  try {
    tiskaj();
  } catch {
    pocisti();
    return null;
  }
  // dotik ali tipka po tisku (zajem, preden ga dobi stran)
  setTimeout(() => {
    if (ziv) for (const d of ["pointerdown", "keydown"]) addEventListener(d, poTisku, true);
  }, 0);
  return { nedokoncani, box };
}

// Okence »PDF in tisk«: tekoča stran ali cel zvezek; z neskončno tablo v zvezku (tabla) še način tiska table
// (privzeto v naravni velikosti na več listih).
// prevec: tabla v zvezku bi potrebovala več kot MAX_LISTOV listov (opomba, da se natisne pomanjšana).
export function htmlIzvoza(tekoca, n, { esc, t, tabla = false, prevec = false }) {
  const izbira = (v, besedilo, da, ime = "obseg") => `<label class="zv-izvoz-izbira"><input type="radio" name="${ime}" value="${v}"${da ? " checked" : ""}><span>${esc(besedilo)}</span></label>`;
  return `<h2>${esc(t("zv.print.title"))}</h2>
    ${n > 1 ? `<fieldset class="zv-izvoz-obseg"><legend>${esc(t("zv.print.range"))}</legend>${izbira("stran", t("zv.print.page", { i: tekoca + 1 }), true)}${izbira("vse", t("zv.print.all", { n }), false)}</fieldset>` : ""}
    ${tabla ? `<fieldset class="zv-izvoz-obseg"><legend>${esc(t("zv.print.canvas"))}</legend>${izbira("listi", t("zv.print.sheets"), true, "tabla")}${izbira("en", t("zv.print.fit"), false, "tabla")}${prevec ? `<p class="muted">${esc(t("zv.print.tooMany", { n: MAX_LISTOV }))}</p>` : ""}</fieldset>` : ""}
    <p class="muted">${esc(t("zv.print.hint"))}</p>`;
}
