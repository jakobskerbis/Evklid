// Zvezek (1. različica, j 1. 12. 2026): samostojen del Evklida, beležnica s pisalom. Modul, besedila in slog se naložijo
// šele ob odprtju (app.js lenModul), samo ko je Zvezek računu odprt (server/zvezek.js, /api/account/status zvezek).
// Na napravi na dotik ali z znanim pisalom se piše; na računalniku je samo ogled.
//   knjiznica.js  seznam zvezkov      stran.js   risalni pogon        oblike.js  ravne oblike, karo, ravnilo
//   orodja.js     vrstica orodij      shramba.js strežnik in vrsta    poteza.js  zapis in obris poteze
//   evklid.js     most do kalkulatorja: branje, račun, graf     laso.js    izbor z lasom
//   prepis.js     okence izbora in plošča s popravljivim prepisom
import { t as tg, currentLang } from "../i18n.js";
import { locale } from "../i18n-osnova.js";
import { izrisi } from "../mat/izris.js";
import { naloziKnjiznice, createRenderer } from "../rich.js";
import { paperLabel } from "../exam-papers.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";
import { zavrzi, jsonAliNic } from "../odgovor.js";
import SL from "./sl.js";
import { izZapisa, mereStrani, FORMATI, IMENA_FORMATOV, MAX_POTEZ, barvaHex, mejeVsebine } from "./poteza.js";
import { ustvariPogon, narisiSlicico, narisiIzrez, pisaloZnano, risiStran, nastaviEpapir, jeEpapir, nastaviPapir, jePapirTemen, papirZdaj, BARVE_PAPIRJA, risiPotezo, crniloNaTemnem } from "./stran.js";
import { VGRAJENI, zapisElementa, potezeElementa, potezeVgrajenega, narisiSlicico as slicicaElementa } from "./elementi.js";
import { ustvariOrodja } from "./orodja.js";
import { ustvariShrambo } from "./shramba.js";
import { prikaziKnjiznico, okence, izbiraPapirja, izbiraFormata, poveziFormat } from "./knjiznica.js";
import { izracunaj, slikaIzbora, preberi, zahtevajNamig, izrisiNamig, spremenljivkeNa, podpisPrirejanj, izrisiRacun, izrisiTisk, pravaBarvaTiska, izrisiGraf, izrisiKorak, izrisiTabelo, tabelaVrednosti, mereTabeleNaStrani, lastnostiGrafa, zahtevajSkico, celiceIzTex, sirinaCelic, najdaljsiDel, imaUlomek, mereCelic, noviId, visinaPisave, zmoreIzbor, predmetIzZapisa, zahtevajPodobno, MAX_VNOS, GRAF_W, GRAF_H, MAX_PREDMETOV, MAX_VRSTIC_IZPELJAVE, MAX_OZNAK } from "./evklid.js";
import { ZASUK } from "./ploskev.js";
import { zacniPredstavitev } from "./predstavitev.js";
import { mestoRezultata, mestoGrafa, rezultatNaCrto, grafNaKaro, stolpec, visinaVrstice, vrsticeIzbora, okvirIzbora } from "./laso.js";
// stolpec strani (delitev) z višino strani H (funkcija 30: velikost strani)
const stolpecStrani = (ok, stran) => {
  const [W, H] = mereStrani(stran);
  return { ...stolpec(ok, stran?.predloga, { W }), H };
};
import { KARO, CRTE, vrstaPapirja, nastaviNapisePredlog, naslednjiPapir } from "./oblike.js";
import { ustvariOkenceIzbora, ustvariPloscoPrepisa } from "./prepis.js";
import { cistJezicek, kazalo, htmlKazala, BARVE_JEZICKOV } from "./kazalo.js";
import { izrisiPovezavo, imePovezave, MAX_W_POVEZAVE, htmlPovezovanja, htmlLekcijZaPovezavo, vrstaCilja, idCilja, jeCilj } from "./povezave.js";
import { izrisiOznako, mestoOznake, sirinaZnacke, htmlSeznamaOznak, seznamOznak, jeOznaka, imeOznake, OZNAKE } from "./oznake.js";
import { natisni, htmlIzvoza, pospraviTisk } from "./tisk.js";
import { isci, htmlZadetkov, kazaloIskanja, besedilaStrani, MIN_POTEZ, potezPeresa } from "./iskanje.js";
import { deliZaBranje, velikostPisave, shraniVelikost, glasZa, preberi as preberiNaGlas, PISAVA } from "./bralnik.js";
import { ustvariPredvajalnik, htmlPosnetka, privzetaHitrost, casovnica } from "./posnetek.js";
import { ustvariPovecavo } from "./povecava.js";
import { ustvariLekcijo } from "./lekcija.js";
import { najdiNalogo, naloziPolo, htmlNaloge, htmlTockovnika, htmlFotoNaloge, htmlVaje, htmlResitveVaje, stejDel, vsotaTock, povzetek, popraviPrepis, kljucNaloge, kljucDela, imeNaloge, poravnajVrstice } from "./naloga.js";

let D = null; // { box, getStudent, back, toast, escapeHtml }
let dicts = [SL];
let loaded = null;
let shramba = null;
let shrambaZa = null;
let urejevalnik = null; // { zapri }
// »Vprašaj inštruktorja« (funkcija 10): kam se zvezek vrne iz klepeta ({ ucenec, zid, sid }). Nastavi ga le gumb
// »Nazaj na: …« v klepetu (app.js chatReturnBack → vrni), prvi prikaz Zvezka istega učenca ga porabi.
let vrniNa = null;
// Hitri zapisek (funkcija 27): en dotik z Učne poti ali iz Inštruktorja odpre prazno stran na koncu zvezka
// »Hitri zapiski« (ustvari ga ob prvem dotiku). Nastavi ga app.js (hitriZapisek), prvi prikaz Zvezka ga porabi;
// nazaj() vrne učenca tja, od koder je prišel (Učna pot ali klepet), ne v knjižnico.
let hitriNaVrsti = null;
export const hitriZapisek = (nazaj = null) => (hitriNaVrsti = { nazaj });
const HITRI_KEY = "evklid.zvezek.hitri"; // { [id učenca]: id zvezka } na tej napravi
// ime zvezka v vseh živih jezikih (druga naprava ali drug jezik najde istega; test preveri, da se ujema s prevodi)
export const HITRI_IMENA = ["Hitri zapiski", "Quick notes", "Schnellnotizen", "Brze bilješke", "Note rapide", "Gyorsjegyzetek"];
const ROB_NALOGE = KARO; // naloga na strani: kvadratek od levega, desnega in zgornjega roba

export function t(key, vars = {}) {
  for (const d of dicts) if (d[key] !== undefined) return d[key].replace(/\{(\w+)\}/g, (m, k) => (vars[k] !== undefined ? String(vars[k]) : m));
  return tg(key, vars);
}
// Graf v delu strani st (stolpec): v ožjem stolpcu (stranski računi) manjši, na celih kvadratkih.
function velikostGrafa(st) {
  const w = Math.min(GRAF_W, Math.floor((st.x1 - st.x0 - 24) / KARO) * KARO);
  return { w, h: w < GRAF_W ? Math.round((w * GRAF_H) / GRAF_W / KARO) * KARO : GRAF_H };
}

// Prevod samo v živem jeziku vmesnika (prvi živi v verigi, npr. sr → hr, fr → en); slovenščina je v sl.js.
function loadDicts() {
  const code = uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c));
  if (!code || code === "sl") return Promise.resolve();
  return fetch(`/zvezek/i18n/${code}.json`)
    .then((r) => (r.ok ? r.json() : (zavrzi(r), null)))
    .then((d) => d && (dicts = [d, SL]))
    .catch(() => {});
}
function loadCss() {
  if (document.querySelector("link[data-zvezek]")) return Promise.resolve();
  return new Promise((ok) => {
    const l = document.createElement("link");
    l.rel = "stylesheet";
    l.href = "/zvezek/zvezek.css";
    l.dataset.zvezek = "";
    l.onload = l.onerror = () => ok();
    document.head.appendChild(l);
  });
}
const esc = (s) => D.escapeHtml(String(s ?? ""));
const naDotik = () => {
  try {
    return matchMedia("(pointer: coarse)").matches || navigator.maxTouchPoints > 0;
  } catch {
    return false;
  }
};
// Piše se na napravi na dotik ali z znanim pisalom (evklid.pisalo); miška na računalniku samo gleda.
export const lahkoPise = () => {
  try {
    return matchMedia("(pointer: coarse)").matches || navigator.maxTouchPoints > 0 || pisaloZnano();
  } catch {
    return false;
  }
};
const napakaBesedilo = (e) => (e?.code && SL[`zv.err.${e.code}`] ? t(`zv.err.${e.code}`) : e?.mreza ? t("off.noConnection") : t("zv.err.other"));

export async function showZvezek(deps) {
  D = deps;
  // vrnitev iz klepeta in hitri zapisek veljata le za ta prikaz (tudi če se medtem učenec odpravi drugam)
  const v = vrniNa;
  vrniNa = null;
  const hitri = hitriNaVrsti;
  hitriNaVrsti = null;
  await Promise.all([loadCss(), (loaded ||= loadDicts())]);
  if (D.box()?.closest(".view")?.hidden) return; // med nalaganjem je učenec že odšel drugam
  document.body.classList.add("zvezek-odprt");
  const sid = D.getStudent()?.id;
  if (!sid) return D.back();
  if (shrambaZa !== sid) {
    shramba?.zapri();
    shramba = ustvariShrambo(sid, {
      obStanju: (s, koda) => urejevalnik?.stanje(s, koda),
      obSporu: async (...a) => (urejevalnik ? urejevalnik.spor(...a) : false),
      obNapaki: (e) => D.toast(napakaBesedilo(e)),
      obPolno: (...a) => urejevalnik?.polno(...a),
    });
    shrambaZa = sid;
  }
  if (v?.ucenec === sid || hitri) {
    const u = urejevalnik; // Zvezek je bil morda še odprt (klepet v oknu): stari urejevalnik se zapre kot v knjiznica()
    urejevalnik = null;
    brezEpapirja();
    await u?.zapri();
    if (hitri) return odpriHitri(sid, hitri.nazaj);
    return odpriZvezek(v.zid, { stran: v.sid });
  }
  await knjiznica();
}
// E-papir in barva papirja veljata le v odprtem zvezku (sličice v knjižnici so vedno na kremnem papirju);
// tudi če se urejevalnik ni odprl do konca (napaka med odpiranjem), ju ob odhodu ni.
const brezEpapirja = () => {
  nastaviEpapir(false);
  nastaviPapir("kremen");
  document.body.classList.remove("zv-epapir");
};
export async function leaveZvezek() {
  document.body.classList.remove("zvezek-odprt");
  const u = urejevalnik;
  urejevalnik = null;
  brezEpapirja(); // pred čakanjem na shranjevanje: ne izklopi zvezka, ki se medtem že odpre znova
  await u?.zapri();
}

function ctx() {
  return { box: D.box(), t, esc, icon, shramba, samoBranje: !lahkoPise(), nazaj: () => D.back(), odpri: odpriZvezek, napaka: (e) => D.toast(napakaBesedilo(e)), toast: (m) => D.toast(m), stranIz: stranIzStreznika, kartice: D.kartice, ponovi: (sklop) => D.ponoviKartice?.(sklop, t("zv.review.back")), pola: novaPola };
}
async function knjiznica() {
  const u = urejevalnik;
  urejevalnik = null;
  brezEpapirja();
  await u?.zapri();
  await prikaziKnjiznico(ctx());
  D.box().querySelector("h1")?.focus({ preventScroll: true });
}

const predmetiIz = (v, format) => (Array.isArray(v?.predmeti) ? v.predmeti.map((p) => predmetIzZapisa(p, mejeVsebine(format))).filter(Boolean) : []);
const stranIzStreznika = (s) => ({ id: s.id, predloga: s.predloga, ...(s.format && s.format !== "a4" ? { format: s.format } : {}), razlicica: s.razlicica, poteze: (s.vsebina?.poteze || []).map(izZapisa), predmeti: predmetiIz(s.vsebina, s.format), ...(cistJezicek(s.vsebina?.jz) ? { jz: cistJezicek(s.vsebina.jz) } : {}) });
// Decimalni ločilnik kot v kalkulatorju (graph/tools-kit.js usesComma): v slovenščini vejica.
const vejica = () => {
  try {
    return (1.5).toLocaleString(locale() || "sl").includes(",");
  } catch {
    return true;
  }
};
const izrisiTex = (tex) => izrisi(tex, { vejica: false });
// Besedilo nalog (Markdown s formulami, kot v pregledovalniku pole public/our-paper.js); knjižnice: naloziKnjiznice.
const { renderRich } = createRenderer();
const bogato = (md) => renderRich(String(md ?? ""));
const MAX_BESEDILA_FOTO = 3000; // server/zvezek.js MAX_BESEDILA
// Fotografija za branje: daljša stranica največ 1600 točk, JPEG (kot skener, public/scan/scan.js).
// Slika prek <img> (kot skener): upošteva usmeritev EXIF in deluje tudi v starejšem Safariju.
async function pomanjsajFoto(datoteka) {
  const url = URL.createObjectURL(datoteka);
  try {
    const img = new Image();
    img.src = url;
    await img.decode();
    const k = Math.min(1, 1600 / Math.max(img.naturalWidth, img.naturalHeight));
    const cv = document.createElement("canvas");
    cv.width = Math.max(1, Math.round(img.naturalWidth * k));
    cv.height = Math.max(1, Math.round(img.naturalHeight * k));
    cv.getContext("2d").drawImage(img, 0, 0, cv.width, cv.height);
    return cv.toDataURL("image/jpeg", 0.85);
  } finally {
    URL.revokeObjectURL(url);
  }
}
// Napaka branja v jeziku vmesnika: meje porabe (block.*) po ključu, izklopljen klic in napaka strežnika z besedilom
// Zvezka (strežnik piše slovensko in o klepetu z inštruktorjem).
function napakaBranja(r, status) {
  if (typeof r?.code === "string" && /^block\.[A-Za-z]+$/.test(r.code)) {
    const s = t(r.code, r.params || {});
    if (s !== r.code) return s;
  }
  if (r?.chat_off) return t("zv.photo.off");
  if (status >= 500) return t("zv.photo.unavailable");
  return r?.error || t("zv.photo.fail");
}
// Katalog pol (/api/exam-papers): oznaka pole in seznam Evklidovih pol (ours) za izbiro naloge.
let katalog = null;
const naloziKatalog = () =>
  (katalog ||= fetch("/api/exam-papers")
    .then((r) => (r.ok ? r.json() : (zavrzi(r), Promise.reject(new Error(String(r.status))))))
    .then((r) => r.papers || [])
    .catch((e) => {
      katalog = null;
      throw e;
    }));
const imePredmeta = (s) => t(`subj.${s}`);
const oznakaPole = (id, papers) => {
  const e = papers?.find((x) => x.id === id);
  return e ? paperLabel(e, imePredmeta) : id;
};
// Izbira pole (gumb »Naloga« in »Reši polo«): po predmetu, vrsti izpita in letu (novejše najprej); leto in rok na
// začetku: na telefonu izbira odreže konec oznake (vse pole matematike bi bile enake).
const urejenePole = (papers) =>
  papers.filter((e) => e.ours).sort((a, b) => imePredmeta(a.subject).localeCompare(imePredmeta(b.subject)) || String(a.exam).localeCompare(String(b.exam)) || b.year - a.year);
const kratkaOznaka = (e) => `${e.year}, ${t(`pp.term.${e.term}`)}${e.session ? ` ${e.session}` : ""} · ${paperLabel(e, imePredmeta).split(", ")[0]}`;

// Pola v zvezku (funkcija 13 iz seznama 50): Evklidova pola v slogu mature ali NPZ (ena pola ali cela) postane nov
// zvezek, vsaka naloga na svoji strani (karo), rešuje se s pisalom kot na izpitu. Točkovnik je zaklenjen (pz), dokler
// učenec pole ne odda; potem se pri vsaki nalogi odpre kot pri nalogi na strani (ideja 12), točke šteje sam.
let izbiramPolo = false; // dvojni dotik »Reši polo« ne odpre dveh okenc (in ne ustvari dveh zvezkov)
async function novaPola() {
  if (izbiramPolo) return;
  izbiramPolo = true;
  try {
    await izberiPolo();
  } finally {
    izbiramPolo = false;
  }
}
async function izberiPolo() {
  let papers;
  try {
    papers = urejenePole(await naloziKatalog());
  } catch {
    return D.toast(napakaBesedilo({ mreza: true }));
  }
  if (!papers.length) return D.toast(t("zv.task.none"));
  const html = `<h2>${esc(t("zv.exam.new"))}</h2><p class="muted">${esc(t("zv.exam.intro"))}</p>
    <label class="zv-polje"><span>${esc(t("zv.task.paper"))}</span><select name="pola" required>${papers.map((e) => `<option value="${esc(e.id)}">${esc(kratkaOznaka(e))}</option>`).join("")}</select></label>
    <label class="zv-polje zv-n-izbira"><span>${esc(t("zv.exam.part"))}</span><select name="del" required disabled><option value="">${esc(t("zv.task.loading"))}</option></select></label>
    <p class="zv-pola-orodja muted" dir="auto" hidden></p>`;
  // pripomočki (»Računala ne smeš uporabljati …«) izbranega dela, kot na naslovnici pole
  const orodja = (d, paper) => {
    const el = d.querySelector(".zv-pola-orodja");
    const del = Number(d.querySelector("[name=del]").value);
    const besedilo = paper ? (paper.polas?.find((p) => p.pola === del)?.tools ?? (del ? "" : paper.tools)) || "" : "";
    el.textContent = besedilo;
    el.hidden = !besedilo;
  };
  const napolni = async (d) => {
    const pola = d.querySelector("[name=pola]"), del = d.querySelector("[name=del]");
    const id = pola.value;
    del.disabled = true;
    orodja(d, null);
    try {
      const paper = await naloziPolo(id);
      if (pola.value !== id) return;
      // vsak del pole posebej in cela pola (vsi deli zapored)
      const deli = paper.polas?.length ? paper.polas.map((p) => [p.pola, t("zv.exam.pola", { n: p.pola, min: p.minutes })]) : [];
      deli.push([0, t("zv.exam.whole", { min: paper.minutes || (paper.polas || []).reduce((s, p) => s + (p.minutes || 0), 0) })]);
      del.innerHTML = deli.map(([v, ime]) => `<option value="${v}">${esc(ime)}</option>`).join("");
      del.disabled = false;
      del.onchange = () => orodja(d, paper);
      orodja(d, paper);
    } catch {
      if (pola.value !== id) return;
      del.innerHTML = `<option value="">${esc(t("zv.task.missing"))}</option>`;
    }
  };
  const v = await okence(html, { t, esc, potrdi: t("zv.exam.start"), ob: (d) => (d.querySelector("[name=pola]").addEventListener("change", () => napolni(d)), napolni(d)) });
  if (!v) return;
  if (!v.pola || v.del === undefined || v.del === "") return D.toast(t("zv.task.missing")); // seznam delov se ni naložil
  const paper = await naloziPolo(v.pola).catch(() => null);
  const del = Number(v.del);
  const naloge = paper?.tasks.filter((tk) => !del || tk.pola === del) || [];
  if (!naloge.length) return D.toast(t("zv.task.missing"));
  // dovolj prostih strani za vse naloge (meja strani velja za vse zvezke skupaj): sicer pola ne bi bila cela
  const { meje: m } = await shramba.seznam();
  const prostih = m?.strani ? m.strani.limit - m.strani.used : Infinity;
  if (prostih < naloge.length) return D.toast(t("zv.exam.noRoom", { n: naloge.length, m: Math.max(0, prostih) }));
  const e = papers.find((x) => x.id === v.pola);
  // del najprej: v glavi zvezka se dolga oznaka pole odreže
  const naslov = [del ? t("zv.task.pola", { n: del }) : "", e ? kratkaOznaka(e) : v.pola].filter(Boolean).join(" · ").slice(0, 80);
  const { zvezek } = await shramba.ustvari(naslov, "karo", "vstavi");
  await odpriZvezek(zvezek.id, { pola: naloge.map((tk) => `${v.pola}#${kljucNaloge(tk)}`) });
}

const EPAPIR_KEY = "evklid.zvezek.epapir";
// Barva papirja (funkcija 26): na tej napravi; »samodejno« sledi temi aplikacije (temen v temni temi). Brez izbire
// velja samodejno (j 10. 12. 2026: »Združi, privzeto po temi«): v svetli temi kremen papir kot doslej.
const PAPIR_KEY = "evklid.zvezek.papir";
const IZBIRE_PAPIRJA = ["kremen", "bel", "rumen", "temen", "auto"];
function izbraniPapir() {
  try {
    const v = localStorage.getItem(PAPIR_KEY);
    if (IZBIRE_PAPIRJA.includes(v)) return v;
  } catch {}
  return "auto";
}
const dejanskiPapir = (v) => (v === "auto" ? (document.documentElement.classList.contains("dark") ? "temen" : "kremen") : v);
const TRAK_NAMIG_KEY = "evklid.zvezek.trakNamig";
const PRSTI_NAMIG_KEY = "evklid.zvezek.prstiNamig";
function zacetniEpapir() {
  try {
    const v = localStorage.getItem(EPAPIR_KEY);
    if (v === "1" || v === "0") return v === "1";
  } catch {}
  return !!(globalThis.matchMedia?.("(update: slow)").matches || globalThis.matchMedia?.("(monochrome)").matches);
}

// Hitri zapisek (funkcija 27): zvezek po id na tej napravi, sicer po imenu (druga naprava), sicer nov s kvadratki.
// Brez pisanja (miška na računalniku) se nič ne ustvari: odpre se obstoječi zvezek ali knjižnica.
async function odpriHitri(sid, vrniSe) {
  let shranjeni = {};
  try {
    shranjeni = JSON.parse(localStorage.getItem(HITRI_KEY) || "{}") || {};
  } catch {}
  const ime = t("zv.quick.book");
  let z;
  try {
    const { zvezki } = await shramba.seznam();
    z = zvezki.find((x) => x.id === shranjeni[sid]) || zvezki.find((x) => x.naslov === ime) || zvezki.find((x) => HITRI_IMENA.includes(x.naslov));
    if (!z && !lahkoPise()) return D.toast(t("zv.readOnly")), knjiznica();
    z ||= (await shramba.ustvari(ime, "karo")).zvezek;
  } catch (e) {
    D.toast(napakaBesedilo(e));
    return knjiznica();
  }
  try {
    localStorage.setItem(HITRI_KEY, JSON.stringify({ ...shranjeni, [sid]: z.id }));
  } catch {}
  return odpriZvezek(z.id, { hitri: lahkoPise() ? "nova" : "zadnja", vrniSe });
}

async function odpriZvezek(zid, { stran: naStran = null, pola = null, hitri = null, vrniSe = null } = {}) {
  const c = ctx();
  const box = c.box;
  box.innerHTML = `<p class="zv-nalaganje muted" role="status">${esc(t("zv.loading"))}</p>`;
  let data;
  try {
    data = await shramba.odpri(zid);
  } catch (e) {
    c.napaka(e);
    return knjiznica();
  }
  const strani = data.strani.map(stranIzStreznika);
  // Strani, ki so ostale na napravi (zaprt zavihek ali brez povezave): ista različica = novejše od strežnika.
  const lokalno = await shramba.naNapravi(zid);
  const spori = [];
  for (const st of strani) {
    const l = lokalno[st.id];
    if (!l) continue;
    // Kopija na napravi ostane, dokler je strežnik ne sprejme (shraniKasneje jo prepiše z isto vsebino).
    // Kopija starejše aplikacije, ki formata strani ne pozna (pf: tabla 2, druge velikosti 1), je obrezana na A4 meje:
    // ne prepiše strani, ampak gre kot spor na novo stran (ideja 44: stara aplikacija bi sicer obrezala tablo).
    const pozna = (l.vsebina?.pf || 0) >= (st.format === "tabla" ? 2 : st.format && st.format !== "a4" ? 1 : 0);
    if (l.razlicica === st.razlicica && pozna) {
      st.poteze = l.vsebina.poteze.map(izZapisa);
      st.predmeti = predmetiIz(l.vsebina, st.format);
      // jeziček s kopije na napravi (zapis s pj: 1 pozna jezičke: brez jz pomeni odstranjen)
      const lj = cistJezicek(l.vsebina.jz);
      if (lj) st.jz = lj;
      else if (l.vsebina.pj === 1) delete st.jz;
      st.izNaprave = true;
    } else spori.push({ st, vsebina: l.vsebina });
  }
  const samoBranje = c.samoBranje;
  box.innerHTML = `<div class="zv-urejevalnik">
    <header class="zv-glava">
      <button type="button" class="ghost back zv-nazaj" data-zv-nazaj aria-label="${esc(t(vrniSe ? "nav.back" : "zv.library"))}">${icon("arrow-left")}<span aria-hidden="true">${esc(t(vrniSe ? "nav.back" : "zv.library"))}</span></button>
      <h1 class="zv-naslov" tabindex="-1">${esc(data.zvezek.naslov)}</h1>
      ${samoBranje ? "" : `<button type="button" class="zv-stanje" data-zv-stanje><span class="zv-stanje-ikona" aria-hidden="true"></span><span class="zv-stanje-txt" aria-hidden="true"></span></button>`}<span class="sr-only" role="status" aria-live="polite" data-zv-zivo></span>
      <button type="button" class="zv-gumb" data-zv-lekcija aria-pressed="false" aria-label="${esc(t("zv.lesson"))}" title="${esc(t("zv.lesson"))}">${icon("graduation-cap")}</button>
      <button type="button" class="zv-gumb" data-zv-kazalo aria-haspopup="dialog" aria-label="${esc(t("zv.toc"))}" title="${esc(t("zv.toc"))}">${icon("book-open")}</button>
      <button type="button" class="zv-gumb" data-zv-tisk aria-haspopup="dialog" aria-label="${esc(t("zv.print"))}" title="${esc(t("zv.print"))}">${icon("download")}</button>
      <span class="zv-zgodovina"></span>
    </header>
    <div class="zv-orodja"></div>
    ${samoBranje ? `<p class="zv-opomba">${icon("eye")} ${esc(t("zv.readOnly"))}</p>` : ""}
    <div class="zv-platno-ovoj"><div class="zv-platno" role="img" aria-label="${esc(data.zvezek.naslov)}"></div><nav class="zv-jezicki" aria-label="${esc(t("zv.toc"))}" hidden></nav></div>
    <nav class="zv-trak" aria-label="${esc(t("zv.pagesNav"))}"><ol class="zv-slicice"></ol><button type="button" class="zv-gumb" data-zv-posnetek aria-haspopup="dialog" aria-label="${esc(t("zv.replay"))}" title="${esc(t("zv.replay"))}">${icon("play")}</button><button type="button" class="zv-gumb" data-zv-predstavi aria-label="${esc(t("zv.present.start"))}" title="${esc(t("zv.present.start"))}">${icon("monitor-play")}</button>${
      samoBranje
        ? ""
        : `<button type="button" class="zv-gumb" data-zv-nova aria-label="${esc(t("zv.addPage"))}" title="${esc(t("zv.addPage"))}">${icon("plus")}</button><button type="button" class="zv-gumb" data-zv-nova-papir aria-haspopup="dialog" aria-label="${esc(t("zv.addPagePaper"))}" title="${esc(t("zv.addPagePaper"))}">${icon("grid-2x2")}</button><button type="button" class="zv-gumb" data-zv-naloga aria-label="${esc(t("zv.task.add"))}" title="${esc(t("zv.task.add"))}">${icon("file-text")}</button><button type="button" class="zv-gumb" data-zv-foto aria-label="${esc(t("zv.photo.add"))}" title="${esc(t("zv.photo.add"))}">${icon("camera")}</button><button type="button" class="zv-gumb" data-zv-brisi-stran aria-label="${esc(t("zv.deletePage"))}" title="${esc(t("zv.deletePage"))}">${icon("trash-2")}</button>`
    }</nav>
  </div>`;
  const koren = box.querySelector(".zv-urejevalnik");
  const stanjeEl = koren.querySelector(".zv-stanje");
  const zivoEl = koren.querySelector("[data-zv-zivo]");
  let stanjeZdaj = { s: "saved", koda: null };
  const slicice = koren.querySelector(".zv-slicice");
  let pogon = null;
  let brisemStran = false;
  // gumb Razveljavi ali Ponovi na napravi na dotik: enkrat pove, da gre tudi z dvema ali tremi prsti (funkcija 6)
  let kapalkaUra = 0;
  const kapalkaEsc = (e) => {
    if (e.key !== "Escape") return;
    clearTimeout(kapalkaUra);
    document.removeEventListener("keydown", kapalkaEsc, true);
    pogon?.kapalka(null);
  };
  const namigPrsti = () => {
    if (samoBranje) return;
    try {
      if (!matchMedia("(pointer: coarse)").matches) return; // le prst kot glavni kazalec, ne prenosnik z zaslonom na dotik
      if (localStorage.getItem(PRSTI_NAMIG_KEY)) return;
      localStorage.setItem(PRSTI_NAMIG_KEY, "1");
    } catch {
      return;
    }
    D.toast(t("zv.fingers.hint"));
  };
  let skritiZapisi = false; // »Skrij Evklidove zapise« (izvoz v PDF jih takrat ne natisne)
  // Način E-papir (j 3. 12. 2026, kartica »Da, kot na sliki«): črno-belo, brez senc in animacij (zvezek.css
  // body.zv-epapir, stran.js nastaviEpapir). Izbira je na tej napravi; brez nje je vklopljen, ko brskalnik javi zaslon
  // s počasnim osveževanjem ali brez barv.
  const uporabiEpapir = (da) => {
    nastaviEpapir(da);
    document.body.classList.toggle("zv-epapir", !!da);
  };
  uporabiEpapir(zacetniEpapir());
  // barva papirja (funkcija 26): razred za Evklidove zapise in ozadje sličic; »samodejno« sledi temi aplikacije
  let izbranPapir = izbraniPapir();
  const uporabiPapir = () => {
    const p = dejanskiPapir(izbranPapir);
    nastaviPapir(p);
    koren.classList.toggle("zv-papir-temen", jePapirTemen());
    koren.style.setProperty("--zv-papir", jeEpapir() ? "#fff" : BARVE_PAPIRJA[p]);
  };
  uporabiPapir();
  const temaOpazovalec = new MutationObserver(() => {
    if (!koren.isConnected) return temaOpazovalec.disconnect();
    if (izbranPapir !== "auto") return;
    const prej = jePapirTemen();
    uporabiPapir();
    if (prej !== jePapirTemen()) (pogon?.narisi(), izrisiSlicice());
  });
  temaOpazovalec.observe(document.documentElement, { attributes: true, attributeFilter: ["class"] });
  // Elementi (funkcija 28): pripravljeni in shranjeni narisi; dotik sličice vstavi element na vidno stran kot izbor.
  // Ozadje sličic je papir na zaslonu (na temnem papirju je črnilo svetlo).
  const ozadjeSlicic = () => (jePapirTemen() ? BARVE_PAPIRJA.temen : "#fffefb");
  async function izberiElement() {
    // okence se odpre takoj s pripravljenimi; »Moji elementi« pridejo s strežnika, ko so naloženi
    let moji = [];
    const seznam = shramba.elementi().then((r) => r.elementi || []);
    seznam.catch(() => {});
    const ploscica = (v, ime, brisi = null) =>
      `<span class="zv-element"><label class="zv-element-izbira"><input type="radio" name="element" value="${esc(v)}"><canvas aria-hidden="true" data-slicica="${esc(v)}"></canvas><span dir="auto">${esc(ime)}</span></label>${
        brisi ? `<button type="button" class="ghost zv-gumb zv-element-brisi" data-element-brisi="${brisi}" aria-label="${esc(`${t("zv.elements.delete")}: ${ime}`)}" title="${esc(t("zv.elements.delete"))}">${icon("trash-2")}</button>` : ""
      }</span>`;
    const html = `<h2>${esc(t("zv.elements.title"))}</h2>
      <fieldset class="zv-elementi"><legend>${esc(t("zv.elements.builtin"))}</legend>${Object.keys(VGRAJENI).map((k) => ploscica(`v:${k}`, t(`zv.el.${k}`))).join("")}</fieldset>
      <fieldset class="zv-elementi" data-moji><legend>${esc(t("zv.elements.mine"))}</legend>
      <p class="muted zv-elementi-prazno" role="status">${esc(t("common.loading"))}</p></fieldset>`;
    const poteze = (v) => (v.startsWith("v:") ? potezeVgrajenega(v.slice(2)) : potezeElementa(moji.find((e) => `m:${e.id}` === v)?.vsebina));
    const slicice = (koren) => {
      for (const cv of koren.querySelectorAll("canvas[data-slicica]")) slicicaElementa(cv, poteze(cv.dataset.slicica), { risiPotezo, ozadje: ozadjeSlicic() });
    };
    const r = await okence(html, {
      t,
      esc,
      potrdi: t("zv.elements.insert"),
      razred: "zv-okence-elementi",
      ob: (d) => {
        const vstavi = d.querySelector('button[type="submit"]');
        const prazno = d.querySelector(".zv-elementi-prazno");
        vstavi.disabled = true; // »Vstavi« šele, ko je element izbran
        slicice(d);
        seznam.then(
          (el) => {
            if (!d.isConnected) return;
            moji = el;
            prazno.insertAdjacentHTML("beforebegin", moji.map((e) => ploscica(`m:${e.id}`, e.ime, e.id)).join(""));
            slicice(d.querySelector("[data-moji]"));
            prazno.textContent = t("zv.elements.none");
            prazno.hidden = moji.length > 0;
          },
          () => d.isConnected && (prazno.textContent = t("zv.elements.offline")),
        );
        d.addEventListener("change", () => (vstavi.disabled = !d.querySelector('input[name="element"]:checked')));
        d.addEventListener("click", async (e) => {
          // dotik sličice (miška, prst) takoj vstavi; tipkovnica izbere s puščicami in potrdi z »Vstavi«
          if (e.target.closest(".zv-element-izbira") && e.detail > 0) return void setTimeout(() => d.isConnected && d.querySelector("form")?.requestSubmit(), 0);
          const b = e.target.closest("[data-element-brisi]");
          if (!b) return;
          const el = moji.find((x) => String(x.id) === b.dataset.elementBrisi);
          if (!el) return;
          const da = await okence(`<p>${esc(t("zv.elements.deleteAsk", { name: el.ime }))}</p>`, { t, esc, potrdi: t("zv.elements.delete"), nevarno: true });
          if (!da) return;
          try {
            await shramba.izbrisiElement(el.id);
          } catch (err) {
            return c.napaka(err);
          }
          moji = moji.filter((x) => x !== el);
          b.closest(".zv-element").remove();
          prazno.textContent = t("zv.elements.none");
          prazno.hidden = moji.length > 0;
          vstavi.disabled = !d.querySelector('input[name="element"]:checked');
          (d.querySelector('[data-moji] input[name="element"]') || d.querySelector('input[name="element"]'))?.focus();
          D.toast(t("zv.elements.deleted"));
        });
      },
    });
    if (!r?.element) return;
    const p = poteze(r.element);
    if (!p.length) return;
    if (!pogon.vstavi(pogon.tekoca, p)) return D.toast(t("zv.sel.full"));
    fokusUredi();
  }
  // Izbor z lasom → »Shrani kot element« (funkcija 28): ime, nato na strežnik (vsi zvezki, vse naprave).
  async function shraniKotElement() {
    const izb = pogon.izbor;
    const vsebina = izb && zapisElementa(izb.poteze);
    if (!vsebina?.poteze.length) return D.toast(t("zv.element.empty"));
    // meje strežnika (server/zvezek.js MAX_ELEMENT_POTEZ, MAX_ELEMENT_B): prevelik izbor se ne pošlje zaman
    if (vsebina.poteze.length > 800 || JSON.stringify(vsebina).length > 48_000) return D.toast(t("zv.err.zvezek_element_velik"));
    const v = await okence(
      `<h2>${esc(t("zv.element.title"))}</h2><canvas class="zv-element-predogled" aria-hidden="true"></canvas><label class="zv-polje"><span>${esc(t("zv.element.name"))}</span><input name="naslov" maxlength="40" required placeholder="${esc(t("zv.element.namePh"))}" autocomplete="off"></label>`,
      { t, esc, potrdi: t("zv.save"), ob: (d) => slicicaElementa(d.querySelector("canvas"), potezeElementa(vsebina), { risiPotezo, ozadje: ozadjeSlicic(), w: 160, h: 110 }) },
    );
    if (!v?.naslov?.trim()) return;
    try {
      await shramba.shraniElement(v.naslov.trim().slice(0, 40), vsebina);
    } catch (err) {
      return c.napaka(err);
    }
    D.toast(t("zv.element.saved"));
  }
  async function izberiPapir() {
    const html = `<h2>${esc(t("zv.paper.title"))}</h2><p class="muted">${esc(t("zv.paper.note"))}</p><fieldset class="zv-papirji-barve"><legend class="sr-only">${esc(t("zv.paper.title"))}</legend>${IZBIRE_PAPIRJA.map(
      (v) => `<label class="zv-papir-barva"><input type="radio" name="papir" value="${v}"${v === izbranPapir ? " checked" : ""}><span class="zv-papir-vzorec zv-pv-${v}" aria-hidden="true"></span><span>${esc(t(`zv.paper.${v}`))}</span></label>`,
    ).join("")}</fieldset>`;
    const r = await okence(html, { t, esc, potrdi: t("zv.save"), razred: "zv-okence-papir" });
    if (!r || !IZBIRE_PAPIRJA.includes(r.papir) || r.papir === izbranPapir) return;
    izbranPapir = r.papir;
    try {
      localStorage.setItem(PAPIR_KEY, izbranPapir);
    } catch {}
    uporabiPapir();
    pogon?.narisi();
    izrisiSlicice();
  }
  // napisi predlog strani (funkcija 25: Cornell, tedenski plan, laboratorijsko poročilo) v jeziku vmesnika
  nastaviNapisePredlog((k) => t(`zv.tplL.${k}`));
  let povecava = null; // okno za povečavo (funkcija 17), preklopiPovecavo
  let lekcija = null; // lekcija ob zvezku (funkcija 18), preklopiLekcijo
  const orodja = ustvariOrodja(koren.querySelector(".zv-orodja"), koren.querySelector(".zv-zgodovina"), {
    t,
    icon,
    esc,
    samoBranje,
    okence,
    // okno za povečavo (funkcija 17): ob vklopu se pero izbere samo (okno piše s peresom)
    povecava: { je: () => !!povecava, nastavi: (da) => preklopiPovecavo(da) },
    // lekcija ob zvezku (funkcija 18): na ozkem telefonu med pripomočki (glava ostane v širini zaslona)
    lekcija: { je: () => !!lekcija, nastavi: (da) => preklopiLekcijo(da) },
    // kapalka (funkcija 7): naslednji dotik strani vzame barvo poteze; obvestilo pove, kaj narediti
    // izberi = null: prekliči (drugo orodje, Esc, po 10 s)
    obKapalka: (izberi) => {
      clearTimeout(kapalkaUra);
      document.removeEventListener("keydown", kapalkaEsc, true);
      if (!izberi) return void pogon?.kapalka(null);
      D.toast(t("zv.palette.pickHint"));
      kapalkaUra = setTimeout(() => pogon?.kapalka(null), 10000);
      document.addEventListener("keydown", kapalkaEsc, true);
      pogon?.kapalka((b) => {
        clearTimeout(kapalkaUra);
        document.removeEventListener("keydown", kapalkaEsc, true);
        if (!izberi(b)) D.toast(t("zv.palette.none"));
      });
    },
    obRazveljavi: () => (pogon?.razveljavi(), namigPrsti()),
    obPonovi: () => (pogon?.ponovi(), namigPrsti()),
    obRavnilo: () => pogon?.preklopiRavnilo() ?? false,
    obSestilo: () => pogon?.preklopiSestilo() ?? false,
    obKotomer: () => pogon?.preklopiKotomer() ?? false,
    // izbor ostane, ko učenec izbere laso (obkrožen zapis s peresom se tako lahko premakne), sicer izgine
    obOrodje: (o) => {
      skrijLepljenje();
      // okno za povečavo piše s peresom: drugo orodje ga zapre
      if (o !== "pero" && povecava) (preklopiPovecavo(false), orodja.osvezi());
      if (o !== "laso") pogon?.pocistiIzbor();
    },
    obEvklid: (da) => {
      pogon?.pocistiIzbor();
      skritiZapisi = pogon?.skrijPredmete(da) ?? false;
      return skritiZapisi;
    },
    epapir: {
      je: jeEpapir,
      nastavi: (da) => {
        uporabiEpapir(da);
        uporabiPapir(); // e-papir je vedno bel
        try {
          localStorage.setItem(EPAPIR_KEY, da ? "1" : "0");
        } catch {}
        pogon?.narisi();
        izrisiSlicice(); // tudi okno za povečavo
        D.toast(t(da ? "zv.eink.on" : "zv.eink.off"));
        return da;
      },
    },
    // Nastavitve zvezka (j 5. 12. 2026): pisanje s pisalom, s prstom ali samodejno (ideja 18). Le na napravi na dotik
    // (miška na računalniku tega ne potrebuje).
    nastavitve: naDotik() ? { odpri: () => nastavitveZvezka().catch((err) => c.napaka(err)) } : null,
    papir: { odpri: () => izberiPapir().catch((err) => c.napaka(err)) },
    elementi: { odpri: () => izberiElement().catch((err) => c.napaka(err)) },
  });
  async function nastavitveZvezka() {
    if (!pogon) return;
    const nacin = pogon.nacinPisanja;
    const moznost = (v, kljuc) =>
      `<label class="zv-izbira"><input type="radio" name="pisanje" value="${v}"${v === nacin ? " checked" : ""}><span>${esc(t(kljuc))}</span></label>`;
    const zdaj = t(pogon.samoPisalo ? "zv.write.nowPen" : "zv.write.nowFinger");
    const r = await okence(
      `<h2>${esc(t("zv.settings"))}</h2><fieldset class="zv-izbire" aria-describedby="zv-pisanje-zdaj"><legend>${esc(t("zv.write.legend"))}</legend>${moznost("samo", "zv.write.pen")}${moznost("prst", "zv.write.finger")}${moznost("", "zv.write.auto")}</fieldset><p class="muted" id="zv-pisanje-zdaj" data-zv-pisanje-zdaj>${esc(zdaj)}</p>`,
      { t, esc, potrdi: t("zv.save") },
    );
    if (!r || r.pisanje === nacin || !koren.isConnected) return;
    const je = pogon.nastaviNacinPisanja(r.pisanje);
    D.toast(t(r.pisanje === "" ? (je ? "zv.write.autoPen" : "zv.write.autoFinger") : je ? "zv.penOnly.on" : "zv.penOnly.off"));
  }
  const steviloPotez = () => (koren.dataset.poteze = String(strani.reduce((n, s) => n + s.poteze.length, 0)));
  // Sličice strani (osvežijo se z zamikom po spremembi).
  const izrisiSlicice = () => {
    povecava?.osvezi(); // okno za povečavo: stran okvirja je morda drugje ali je ni več
    slicice.innerHTML = strani
      .map((s, i) => {
        const jz = cistJezicek(s.jz);
        const ime = jz ? `${t("zv.page", { i: i + 1 })}: ${jz.ime}` : t("zv.page", { i: i + 1 });
        return `<li><button type="button" class="zv-slicica" data-i="${i}" aria-label="${esc(ime)}"${jz ? ` title="${esc(jz.ime)}" data-jz="${esc(jz.ime)}"` : ""}><canvas aria-hidden="true"></canvas>${jz ? `<span class="zv-jez-trak" style="background:${BARVE_JEZICKOV[jz.b]}" aria-hidden="true"></span>` : ""}<span>${i + 1}</span></button></li>`;
      })
      .join("");
    slicice.querySelectorAll("canvas").forEach((cv, i) => narisiSlicico(cv, strani[i]));
    izrisiJezicke();
    // povezave na strani (funkcija 24): zaporedna številka ali jeziček strani se je morda spremenil
    for (const b of koren.querySelectorAll("[data-zv-povezava]")) {
      const ime = imePovezave({ cilj: b.dataset.cilj, vnos: b.dataset.vnos }, strani, { t });
      const sp = b.querySelector("span");
      if (sp && sp.textContent !== ime) (sp.textContent = ime), b.setAttribute("aria-label", t("zv.link.label", { ime }));
    }
    oznaciTekoco(pogon?.tekoca ?? 0);
  };
  // Jezički ob desnem robu zvezka (kot v pravem zvezku): dotik skoči na stran.
  const jezickiEl = koren.querySelector(".zv-jezicki");
  const izrisiJezicke = () => {
    if (!jezickiEl) return;
    const seznam = kazalo(strani);
    jezickiEl.hidden = !seznam.length;
    jezickiEl.innerHTML = seznam
      .map((j) => `<button type="button" class="zv-jezicek" data-zv-na-stran="${j.i}" style="--jez:${BARVE_JEZICKOV[j.b]}" aria-label="${esc(`${t("zv.page", { i: j.i + 1 })}: ${j.ime}`)}"><span>${esc(j.ime)}</span></button>`)
      .join("");
  };
  // Možnosti strani (funkcija 9): premakni, podvoji, kopiraj v drug zvezek. Odpre jih dotik sličice tekoče strani ali
  // dolg pritisk (desni klik) na katero koli sličico.
  async function moznostiStrani(i) {
    const st = strani[i];
    if (!st) return;
    const n = strani.length;
    // zrcalno: ikona v drugo smer (nabor ikon ima le puščice v desno)
    const gumb = (akcija, ikona, kljuc, onemogocen = false, zrcalno = false) =>
      `<button type="button" class="ghost zv-moznost" data-akcija="${akcija}"${onemogocen ? " disabled" : ""}><span class="zv-ikona${zrcalno ? " zv-zrcalno" : ""}" aria-hidden="true">${icon(ikona)}</span><span>${esc(t(kljuc))}</span></button>`;
    let akcija = null;
    await okence(
      `<h2>${esc(t("zv.pageMenu.title", { i: i + 1 }))}</h2><div class="zv-moznosti">${[
        gumb("zacetek", "skip-forward", "zv.pageMenu.first", i === 0, true),
        gumb("prej", "chevron-right", "zv.pageMenu.earlier", i === 0, true),
        gumb("pozneje", "chevron-right", "zv.pageMenu.later", i === n - 1),
        gumb("konec", "skip-forward", "zv.pageMenu.last", i === n - 1),
        gumb("podvoji", "copy", "zv.pageMenu.duplicate"),
        gumb("kopiraj", "notebook-pen", "zv.pageMenu.copyTo"),
        gumb("razlicice", "rotate-ccw", "zv.pageMenu.versions"),
        gumb("beri", "volume-2", "zv.pageMenu.read"),
      ].join("")}</div>`,
      {
        t,
        esc,
        potrdi: t("zv.close"),
        brezPreklica: true,
        razred: "zv-moznosti-okence",
        ob: (d) => {
          d.querySelectorAll("[data-akcija]").forEach((x) => x.addEventListener("click", () => ((akcija = x.dataset.akcija), d.close())));
          d.querySelector("[data-akcija]:not([disabled])")?.focus();
        },
      },
    );
    const nazaj = (s = st) => slicice.querySelector(`.zv-slicica[data-i="${strani.indexOf(s)}"]`)?.focus({ preventScroll: true });
    if (!akcija) return nazaj();
    if (akcija === "podvoji") {
      const { stran } = await shramba.kopirajStran(zid, st.id);
      if (strani.indexOf(st) < 0) return; // med čakanjem izbrisana
      const kopija = stranIzStreznika(stran);
      pogon.dodajStran(kopija, strani.indexOf(st) + 1);
      izrisiSlicice();
      steviloPotez();
      pogon.pojdiNaStran(strani.indexOf(kopija));
      D.toast(t("zv.pageMenu.duplicated"));
      slicice.querySelector(`.zv-slicica[data-i="${strani.indexOf(kopija)}"]`)?.focus({ preventScroll: true });
      return;
    }
    if (akcija === "beri") return bralnikStrani(st).finally(() => nazaj());
    if (akcija === "razlicice") return razliciceStrani(st).then((nova) => nazaj(nova || st), (e) => (nazaj(), Promise.reject(e)));
    if (akcija === "kopiraj") {
      const drugi = (await shramba.seznam()).zvezki.filter((z) => z.id !== zid);
      if (!drugi.length) return void (D.toast(t("zv.pageMenu.noOther")), nazaj());
      const v = await okence(
        `<h2>${esc(t("zv.pageMenu.copyTitle", { i: strani.indexOf(st) + 1 }))}</h2><fieldset class="zv-rezultat-izbira zv-kam"><legend class="sr-only">${esc(t("zv.pageMenu.copyTo"))}</legend>${drugi
          .map((z, k) => `<label><input type="radio" name="v" value="${z.id}"${k ? "" : " checked"}><span><b dir="auto">${esc(z.naslov)}</b></span></label>`)
          .join("")}</fieldset>`,
        { t, esc, potrdi: t("zv.pageMenu.copy"), ob: (d) => d.querySelector("input[name=v]:checked")?.focus() },
      );
      if (!v?.v) return nazaj();
      await shramba.kopirajStran(zid, st.id, Number(v.v));
      // ime osamljeno (U+2068 … U+2069), da besedilo z desne na levo ne premeša narekovajev
      D.toast(t("zv.pageMenu.copied", { ime: `\u2068${drugi.find((z) => String(z.id) === v.v)?.naslov || ""}\u2069` }));
      return nazaj();
    }
    const od = strani.indexOf(st);
    const na = { zacetek: 0, prej: od - 1, pozneje: od + 1, konec: strani.length - 1 }[akcija];
    if (na == null || na === od || na < 0 || na >= strani.length) return nazaj();
    const { strani: red } = await shramba.premakniStran(zid, st.id, na);
    if (strani.indexOf(st) < 0) return; // med čakanjem izbrisana
    // vrstni red s strežnika (tudi spremembe z druge naprave); strani, ki jih strežnik še nima, ostanejo na koncu
    red.forEach((id, k) => {
      const od = strani.findIndex((x) => x.id === id);
      if (od >= 0 && od !== k && k < strani.length) pogon.premakniStran(od, k);
    });
    izrisiSlicice();
    pogon.pojdiNaStran(strani.indexOf(st));
    const m = t("zv.pageMenu.moved", { i: strani.indexOf(st) + 1 });
    D.toast(m);
    nazaj();
  }
  // Zgodovina različic strani (funkcija 35): seznam prejšnjih stanj (strežnik jih shrani sproti), predogled izbrane in
  // »Vrni to različico«. Trenutno stanje ostane med različicami (vrnitev se da preklicati z novo vrnitvijo).
  // Čas različice: do ene ure »pred N minutami« z uro, nato »danes 14:05«, »včeraj 9:30«, starejše datum in ura. Enaki
  // napisi (različici v isti minuti) dobijo še sekunde.
  const casRazlicice = (iso, { sekunde = false } = {}) => {
    const d = new Date(iso);
    const loc = locale() || "sl";
    try {
      const ura = d.toLocaleTimeString(loc, { hour: "numeric", minute: "2-digit", ...(sekunde ? { second: "2-digit" } : {}) });
      const min = Math.round((Date.now() - d.getTime()) / 60_000);
      const rtf = new Intl.RelativeTimeFormat(loc, { numeric: "auto" });
      if (min < 60) return `${rtf.format(-Math.max(1, min), "minute")} (${ura})`;
      const danes = new Date();
      danes.setHours(0, 0, 0, 0);
      const dni = Math.ceil((danes - d) / 86_400_000); // 0 = danes, 1 = včeraj
      if (dni <= 1) return `${rtf.format(-dni, "day")} ${ura}`;
      return `${d.toLocaleDateString(loc, { day: "numeric", month: "numeric" })} ${ura}`;
    } catch {
      return d.toISOString().slice(0, sekunde ? 19 : 16).replace("T", " ");
    }
  };
  const napisiRazlicic = (razlicice) => {
    const n = razlicice.map((r) => casRazlicice(r.cas));
    return n.map((x, k) => (n.indexOf(x) !== n.lastIndexOf(x) ? casRazlicice(razlicice[k].cas, { sekunde: true }) : x));
  };
  // Vrne novo (vrnjeno) stran ali nič.
  async function razliciceStrani(st) {
    const { razlicice, minut = 15, dni = 30 } = await shramba.razlicice(zid, st.id);
    if (strani.indexOf(st) < 0) return;
    if (!razlicice.length) return void D.toast(t("zv.versions.none"));
    const vsebine = new Map();
    const napisi = napisiRazlicic(razlicice);
    const v = await okence(
      `<h2>${esc(t("zv.versions.title", { i: strani.indexOf(st) + 1 }))}</h2><p class="muted zv-razlicice-opis">${esc(t("zv.versions.about", { min: minut, dni }))}</p><div class="zv-razlicice"><fieldset class="zv-rezultat-izbira zv-razlicice-seznam"><legend class="sr-only">${esc(t("zv.pageMenu.versions"))}</legend>${razlicice
        .map((r, k) => `<label><input type="radio" name="v" value="${r.id}"${k ? "" : " checked"}><span><b>${esc(napisi[k])}</b></span></label>`)
        .join("")}</fieldset><div class="zv-razlicica-ogled"><canvas class="zv-razlicica-predogled" role="img" aria-label="${esc(t("zv.versions.preview"))}"></canvas><p class="muted zv-razlicica-predmeti" hidden></p></div></div>`,
      {
        t,
        esc,
        potrdi: t("zv.versions.restore"),
        razred: "zv-razlicice-okence",
        ob: (d) => {
          const cv = d.querySelector(".zv-razlicica-predogled");
          const opomba = d.querySelector(".zv-razlicica-predmeti");
          const pokazi = async (rid) => {
            cv.dataset.rid = rid;
            cv.removeAttribute("data-nalozeno");
            // stari predogled ne sme ostati ob novi izbiri (počasno nalaganje, napaka)
            cv.getContext("2d")?.clearRect(0, 0, cv.width, cv.height);
            opomba.hidden = true;
            try {
              if (!vsebine.has(rid)) vsebine.set(rid, shramba.razlicica(zid, st.id, rid).then((r) => r.vsebina));
              const vs = await vsebine.get(rid);
              if (cv.dataset.rid !== rid) return; // medtem izbrana druga
              narisiSlicico(cv, { predloga: st.predloga, format: st.format, poteze: (vs?.poteze || []).map(izZapisa), predmeti: [] });
              // sličica riše le poteze: predmeti (izračuni, grafi, slike, tiskano) se le preštejejo
              const np = predmetiIz(vs, st.format).length;
              opomba.hidden = !np;
              opomba.textContent = np ? t("zv.versions.objects", { n: np }) : "";
              cv.dataset.nalozeno = "1";
            } catch (e) {
              vsebine.delete(rid);
              if (cv.dataset.rid === rid) D.toast(napakaBesedilo(e));
            }
          };
          d.querySelectorAll("input[name=v]").forEach((x) => x.addEventListener("change", () => pokazi(x.value)));
          const prvi = d.querySelector("input[name=v]:checked");
          prvi?.focus();
          if (prvi) pokazi(prvi.value);
        },
      },
    );
    if (!v?.v || strani.indexOf(st) < 0) return;
    const k = razlicice.findIndex((r) => String(r.id) === v.v);
    // med vrnitvijo je zvezek zaklenjen: poteza na stari strani bi se izgubila, ko jo zamenja vrnjena
    koren.inert = true;
    koren.setAttribute("aria-busy", "true");
    let stran;
    try {
      ({ stran } = await shramba.obnoviRazlicico(zid, st, Number(v.v)));
    } catch (e) {
      if (e?.status !== 409 || e?.code !== "zvezek_razlicica") throw e;
      // stran je bila spremenjena drugje: naloži najnovejšo, da naslednji poskus ne dobi znova spora
      const sveze = (await shramba.odpri(zid).catch(() => null))?.strani.find((s) => s.id === st.id);
      if (sveze && strani.indexOf(st) >= 0) {
        const nova = stranIzStreznika(sveze);
        pogon.zamenjajStran(strani.indexOf(st), nova);
        izrisiSlicice();
        steviloPotez();
        D.toast(t("zv.versions.changed"));
        return nova;
      }
      throw e;
    } finally {
      koren.inert = false;
      koren.removeAttribute("aria-busy");
    }
    const i = strani.indexOf(st);
    if (i < 0) return; // med čakanjem izbrisana
    const nova = stranIzStreznika(stran);
    pogon.zamenjajStran(i, nova);
    izrisiSlicice();
    steviloPotez();
    D.toast(t("zv.versions.restored", { cas: k >= 0 ? napisi[k] : "" }));
    return nova;
  }
  // Bralnik strani (ideja 40): besedilo strani v veliki pisavi (A− / A+, velikost ostane na napravi) in branje na glas
  // z govorom brskalnika v jeziku vmesnika. Besedilo je isto kot za iskanje (public/zvezek/iskanje.js besedilaStrani):
  // prepis rokopisa in Evklidovi zapisi. Rokopis te različice strani se prepiše takoj (učenec je branje zahteval), ne šele
  // po minuti mirovanja; prepis je isti kot za iskanje (ena slika na spremenjeno stran, v mesečni meji AI).
  const MATEMATIKA_BRALNIKA = new Set(["racun", "graf", "tabela", "tisk"]);
  async function bralnikStrani(st) {
    const jezik = uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl";
    const rokopisZastarel = () => !samoBranje && potezPeresa(st) >= MIN_POTEZ && prepisi.get(st.id)?.razlicica !== st.razlicica;
    // trak (skrita rešitev) bi ga prepis prebral: rokopis strani s trakom se ne bere. Skriti Evklidovi zapisi ostanejo
    // skriti (le natisnjeno besedilo, kot pri izvozu).
    const zTrakom = () => st.poteze.some((s) => s.o === "trak");
    const deli = () =>
      deliZaBranje(besedilaStrani(st, null, prepisi, imenaOznak)).filter(
        // zastarel prepis (starejša različica strani) se ne pokaže in ne bere: do novega prepisa le stanje (pregled #1498)
        (d) => !(d.vir === "rokopis" && (zTrakom() || rokopisZastarel())) && (!skritiZapisi || ["jz", "rokopis", "tisk", "oznaka", "povezava"].includes(d.vir)),
      );
    let velikost = velikostPisave();
    let ustavi = null;
    let zacenjam = false; // med čakanjem na glasove (do 1,5 s): drugi dotik ne začne drugega branja
    const imaGovor = typeof window.speechSynthesis?.speak === "function";
    await okence(
      `<h2>${esc(t("zv.reader.title", { i: strani.indexOf(st) + 1 }))}</h2><div class="zv-bralnik-orodja"><button type="button" class="ghost" data-bralnik="manj" aria-label="${esc(t("zv.reader.smaller"))}">A−</button><button type="button" class="ghost" data-bralnik="vec" aria-label="${esc(t("zv.reader.larger"))}">A+</button>${imaGovor ? `<button type="button" class="primary" data-bralnik="glas"><span class="zv-ikona" aria-hidden="true">${icon("volume-2")}</span><span>${esc(t("zv.reader.aloud"))}</span></button>` : ""}</div><p class="muted zv-bralnik-stanje" aria-live="polite"></p><div class="zv-bralnik-besedilo" lang="${esc(jezik)}"></div>`,
      {
        t,
        esc,
        potrdi: t("zv.close"),
        brezPreklica: true,
        razred: "zv-bralnik-okence",
        ob: (d) => {
          const telo = d.querySelector(".zv-bralnik-besedilo");
          const stanje = d.querySelector(".zv-bralnik-stanje");
          const glas = d.querySelector('[data-bralnik="glas"]');
          const opombe = new Set(); // trajna obvestila (trak, brez glasu jezika)
          const pokaziStanje = (x = "") => (stanje.textContent = x || [...opombe].join(" "));
          let izrisano = "";
          const izrisi = () => {
            const dd = deli();
            const kljuc = JSON.stringify(dd);
            if (zTrakom() && potezPeresa(st) >= MIN_POTEZ) opombe.add(t("zv.reader.covered"));
            if (!stanje.dataset.zaseden) pokaziStanje();
            if (glas) glas.disabled = !dd.length && !ustavi;
            if (kljuc === izrisano) return dd; // nič novega: brez ponovnega izrisa formul (ne utripa, ne skače)
            izrisano = kljuc;
            telo.style.fontSize = `${velikost}px`;
            telo.innerHTML = dd.length ? dd.map((x, k) => `<p data-k="${k}"><span class="zv-bralnik-vir">${esc(t(`zv.search.src.${x.vir}`))}</span> <span class="zv-bralnik-del">${esc(x.besedilo)}</span></p>`).join("") : `<p class="muted">${esc(t("zv.reader.empty"))}</p>`;
            // Evklidovi zapisi kot formula (KaTeX z MathML za bralnik zaslona); brez rezultata (skrit rezultat ostane
            // skrit). Vejica kot pri zapisu (p.c), sicer kot v nastavitvah.
            dd.forEach((x, k) => {
              if (!MATEMATIKA_BRALNIKA.has(x.vir)) return;
              const p = (st.predmeti || []).find((q) => q.vrsta === x.vir && String(q.vnos ?? "").trim() === x.besedilo);
              Promise.all([katex, izracunaj(x.besedilo, { comma: typeof p?.c === "boolean" ? p.c : comma, zaTex: true })])
                .then(([, r]) => {
                  const el = telo.querySelector(`[data-k="${k}"] .zv-bralnik-del`);
                  if (!r?.tex || !el || el.textContent !== x.besedilo || izrisano !== kljuc) return;
                  el.innerHTML = izrisiTex(r.tex);
                })
                .catch(() => {});
            });
            return dd;
          };
          izrisi();
          // samo za branje: prepisi rokopisa še niso naloženi
          if (samoBranje && !prepisiNalozeni) naloziPrepise()?.then(() => d.isConnected && !ustavi && izrisi());
          const pisava = (k) => {
            velikost = Math.max(PISAVA.min, Math.min(PISAVA.max, velikost + k * PISAVA.korak));
            shraniVelikost(velikost);
            telo.style.fontSize = `${velikost}px`;
            d.querySelector('[data-bralnik="manj"]').disabled = velikost <= PISAVA.min;
            d.querySelector('[data-bralnik="vec"]').disabled = velikost >= PISAVA.max;
          };
          pisava(0);
          d.querySelector('[data-bralnik="manj"]').addEventListener("click", () => pisava(-1));
          d.querySelector('[data-bralnik="vec"]').addEventListener("click", () => pisava(1));
          const napisGumba = (bere) => (glas.querySelector("span:last-child").textContent = t(bere ? "zv.reader.stop" : "zv.reader.aloud"));
          let poBranju = false; // prepis je prišel med branjem: izriši po koncu
          let poskus = 0; // vsak dotik »Preberi na glas« svoj poskus; star poskus po čakanju na glasove ne začne
          const konec = () => {
            const u = ustavi;
            ustavi = null;
            zacenjam = false;
            poskus++;
            u?.();
          };
          // glasove naloži že ob odprtju (iOS: govor mora začeti v istem dotiku, brez čakanja)
          let glasJezika = null, glasoviZnani = false;
          if (glas) glasZa(jezik).then((g) => ((glasJezika = g), (glasoviZnani = true), !g && opombe.add(t("zv.reader.noVoice")), d.isConnected && !stanje.dataset.zaseden && pokaziStanje()));
          const zacni = (g) => {
            const dd = izrisi();
            if (!dd.length || !d.isConnected) return void ((zacenjam = false), napisGumba(false));
            zacenjam = false;
            ustavi = preberiNaGlas(dd, {
              jezik,
              glas: g,
              obNapaki: () => d.isConnected && opombe.add(t("zv.reader.blocked")) && pokaziStanje(),
              obDelu: (k) => {
                telo.querySelectorAll("[data-k]").forEach((p) => (Number(p.dataset.k) === k ? p.setAttribute("aria-current", "true") : p.removeAttribute("aria-current")));
                telo.querySelector(`[data-k="${k}"]`)?.scrollIntoView({ block: "nearest" });
                if (k >= 0) return;
                ustavi = null;
                napisGumba(false);
                if (poBranju && d.isConnected) ((poBranju = false), izrisi());
              },
            });
          };
          glas?.addEventListener("click", () => {
            if (ustavi || zacenjam) return void (konec(), napisGumba(false));
            zacenjam = true;
            const moj = ++poskus;
            napisGumba(true);
            // govor začne v istem dotiku, ko so glasovi že znani (iOS); sicer počaka nanje
            if (glasoviZnani) zacni(glasJezika);
            else glasZa(jezik).then((g) => zacenjam && moj === poskus && zacni(g));
          });
          const obOdhodu = () => konec();
          addEventListener("pagehide", obOdhodu);
          d.addEventListener("close", () => (konec(), removeEventListener("pagehide", obOdhodu)));
          // rokopis te različice še ni prepisan: prepiši zdaj (shranjena stran, s povezavo; ista pot kot iskanje)
          if (rokopisZastarel() && !zTrakom()) {
            stanje.dataset.zaseden = "1";
            pokaziStanje(t("zv.reader.reading"));
            (async () => {
              await naloziPrepise();
              if (!prepisiNalozeni) throw new Error("brez seznama prepisov");
              if (!rokopisZastarel()) return;
              await shramba.izprazni().catch(() => {});
              if (!shramba.shranjena(st.id) || navigator.onLine === false || prepisStop || zavrnjena.get(st) === st.razlicica) throw new Error("ni shranjena");
              if (!(await prepisiStran(st))) throw new Error("ni prepisa");
            })()
              .then(() => {
                if (!d.isConnected) return;
                delete stanje.dataset.zaseden;
                pokaziStanje();
                if (ustavi || zacenjam) poBranju = true;
                else izrisi();
              })
              .catch(() => {
                if (!d.isConnected) return;
                delete stanje.dataset.zaseden;
                opombe.add(t("zv.reader.noHandwriting"));
                pokaziStanje();
              });
          }
        },
      },
    );
  }
  // dolg pritisk na sličico (iPhone in iPad ne sprožita contextmenu): 500 ms brez premika več kot 10 px
  let dolgPritisk = false, zadnjiSkok = -Infinity, pritisk = null;
  slicice.addEventListener("pointerdown", (e) => {
    dolgPritisk = false; // nova kretnja (iOS po dolgem pritisku ne pošlje klika)
    const b = e.target.closest(".zv-slicica");
    if (!b || samoBranje || e.pointerType === "mouse") return;
    clearTimeout(pritisk?.ura);
    pritisk = {
      x: e.clientX,
      y: e.clientY,
      ura: setTimeout(() => {
        pritisk = null;
        dolgPritisk = true;
        const i = Number(b.dataset.i);
        pogon.pojdiNaStran(i);
        moznostiStrani(i).catch((err) => D.toast(napakaBesedilo(err)));
      }, 500),
    };
  });
  slicice.addEventListener("pointermove", (e) => {
    if (pritisk && Math.hypot(e.clientX - pritisk.x, e.clientY - pritisk.y) > 10) (clearTimeout(pritisk.ura), (pritisk = null));
  });
  for (const tip of ["pointerup", "pointercancel"]) slicice.addEventListener(tip, () => pritisk && (clearTimeout(pritisk.ura), (pritisk = null)));
  slicice.addEventListener("contextmenu", (e) => {
    const b = e.target.closest(".zv-slicica");
    if (!b || samoBranje) return;
    e.preventDefault();
    if (dolgPritisk || e.pointerType === "touch") return; // dotik: dolg pritisk zgoraj
    const i = Number(b.dataset.i);
    pogon.pojdiNaStran(i);
    moznostiStrani(i).catch((err) => D.toast(napakaBesedilo(err)));
  });
  const oznaciTekoco = (i) => {
    jezickiEl?.querySelectorAll(".zv-jezicek").forEach((b) => (Number(b.dataset.zvNaStran) === i ? b.setAttribute("aria-current", "page") : b.removeAttribute("aria-current")));
    slicice.querySelectorAll(".zv-slicica").forEach((b) => {
      const je = Number(b.dataset.i) === i;
      je ? b.setAttribute("aria-current", "page") : b.removeAttribute("aria-current");
      // tekoča sličica odpre možnosti strani (funkcija 9)
      if (!samoBranje) je ? b.setAttribute("aria-haspopup", "dialog") : b.removeAttribute("aria-haspopup");
      b.title = je && !samoBranje ? t("zv.pageMenu") : b.dataset.jz || "";
      if (je && !samoBranje) b.setAttribute("aria-description", t("zv.pageMenu"));
      else b.removeAttribute("aria-description");
    });
    slicice.querySelector('[aria-current="page"]')?.scrollIntoView?.({ block: "nearest", inline: "nearest" });
  };
  const casovniki = new Map();
  const osveziSlicico = (st) => {
    clearTimeout(casovniki.get(st));
    casovniki.set(
      st,
      setTimeout(() => {
        const i = strani.indexOf(st);
        const cv = slicice.querySelector(`[data-i="${i}"] canvas`);
        if (cv) narisiSlicico(cv, st);
      }, 500),
    );
  };
  const platno = koren.querySelector(".zv-platno");
  const comma = vejica();
  // Rezultat samo na zahtevo (funkcija 5): »vstavi«, »predlagaj« (skrit, dotik ga pokaže) ali »izklop« (brez rezultata)
  const nacinRezultata = ["predlagaj", "izklop"].includes(data.zvezek.rezultat) ? data.zvezek.rezultat : "vstavi";
  const odkritiVBranju = new Set(); // id skritih rezultatov, pokazanih v branju (samo ta naprava, do zaprtja)
  // KaTeX za rezultate (rich.js); dokler se nalaga, predmet pokaže nadomestek in se izriše, ko je knjižnica tu.
  const katex = naloziKnjiznice().catch(() => {});
  const label = (k) => t(`gc.poi.${k}`);
  // Dvojna rešitev v jeziku vmesnika (kot kalkulator, graph/sci.js multText).
  const multText = (m) => (m === 2 ? t("sc.mult.2") : m === 3 ? t("sc.mult.3") : t("sc.mult.n", { n: m }));
  // Element živega predmeta: izris je asinhron (modul kalkulatorja in KaTeX se naložita ob prvem predmetu).
  // Konec izrisa elementa (izvoz v PDF počaka, da se grafi, tabele in KaTeX izrišejo).
  const izrisi = new WeakMap();
  // za.tisk: izvoz v PDF (ostrina 2 tudi na zaslonu z dpr 1)
  function ustvariPredmet(p, za = {}) {
    const q = za.tisk ? 2 : Math.min(2, Math.max(1, devicePixelRatio || 1));
    const el = document.createElement("div");
    let gotovo;
    el.dataset.pid = p.id; // drsnik po zapisu najde svoj novi element (fokus s tipkovnice)
    el.setAttribute("role", "img");
    el.setAttribute("aria-label", p.vrsta === "korak" ? `${p.pred} → ${p.vnos}` : p.vnos);
    if (p.vrsta === "korak") {
      gotovo = izrisiKorak(el, p, { t })
        .then((s) => el.setAttribute("aria-label", `${p.pred} → ${p.vnos}: ${s ? t(`zv.step.${s}`) : t("zv.step.unknown")}`))
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "namig") {
      const predloga = strani.find((st) => st.predmeti?.includes(p))?.predloga;
      izrisiNamig(el, p, { vrstica: vrstaPapirja(predloga) === "karo" ? KARO : vrstaPapirja(predloga) === "crte" ? CRTE : 0 });
    } else if (p.vrsta === "oznaka") {
      izrisiOznako(el, p, { t, icon });
    } else if (p.vrsta === "povezava") {
      // povezava (funkcija 24): dotik skoči na stran ali odpre lekcijo ob zvezku
      izrisiPovezavo(el, p, { t, esc, icon, strani });
      if (!za.tisk) {
        // radirka (tudi zadnji del pisala) in pisalo s peresom ali označevalcem gredo skozi na stran: pika ob znački
        // ostane zapisana, radirka značko zbriše; povezavi sledijo laso, prst in miška
        let skozi = false;
        let dol = null; // mesto pritiska: vlek čez značko ni dotik
        for (const d of ["pointerdown", "touchstart"])
          el.addEventListener(
            d,
            (e) => {
              if (!e.target.closest?.("button")) return;
              if (d === "pointerdown") {
                dol = [e.clientX, e.clientY];
                const o = orodja?.nastavitve().orodje;
                skozi = o === "radirka" || (e.buttons & 32) !== 0 || (e.pointerType === "pen" && o !== "laso");
              }
              if (skozi) return;
              if ((e.type === "touchstart" || e.pointerType === "touch") && pogon.peroNedavno()) return e.preventDefault();
              e.stopPropagation();
            },
            { passive: false },
          );
        el.addEventListener("click", (e) => {
          const b = e.target.closest("[data-zv-povezava]");
          const vlek = e.detail > 0 && dol && Math.hypot(e.clientX - dol[0], e.clientY - dol[1]) > 12;
          if (b && !(skozi && e.detail > 0) && !vlek) sledi(p);
          skozi = false;
          dol = null;
        });
      }
    } else if (p.vrsta === "naloga") {
      el.style.width = `${p.w}px`;
      el.setAttribute("role", "group");
      gotovo = izrisiNalogo(el, p);
    } else if (p.vrsta === "vaja") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      el.setAttribute("role", "group");
      el.setAttribute("aria-label", `${t("zv.similar.title")}: ${p.vnos}`);
      const narisi = () => (el.innerHTML = vMerilu(p, htmlVaje(p, { rich: bogato, esc, t, gumbi: !samoBranje && !za.tisk })));
      narisi();
      gotovo = katex.then(narisi).then(() => poravnajNalogo(el, p));
      gumbiNaPredmetu(el);
      el.addEventListener("click", (e) => {
        if (e.target.closest("[data-v-resitev]")) pokaziResitevVaje(p).catch((err) => c.napaka(err));
        if (e.target.closest("[data-v-se]")) podobnaNaloga({ tema: p.tema }).catch((err) => c.napaka(err));
      });
    } else if (p.vrsta === "foto") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      el.setAttribute("role", "group");
      const narisi = () => (el.innerHTML = vMerilu(p, htmlFotoNaloge(p, { rich: bogato, esc, t })));
      narisi();
      gotovo = katex.then(narisi).then(() => poravnajNalogo(el, p));
    } else if (p.vrsta === "tabela") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      const st = strani.find((s) => s.predmeti?.includes(p));
      gotovo = spremenljivkeNa(st?.predmeti, p)
        .then((vars) => izrisiTabelo(el, p, { q, vars, mreza: vrstaPapirja(st?.predloga) === "karo" ? KARO : 0 }))
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "graf") {
      el.style.width = `${p.w}px`;
      el.style.height = `${p.h}px`;
      // na karu se okno grafa poravna na kvadratke strani (cela števila na črtah, kot narisano v zvezek)
      const st = strani.find((s) => s.predmeti?.includes(p));
      const mreza = vrstaPapirja(st?.predloga) === "karo" ? KARO : 0;
      // spremenljivke s strani nad grafom (a = 5)
      const drsniki = !samoBranje && !za.tisk; // 3D ploskev pusti prostor za drsnika pogleda le, ko sta na grafu
      const moznosti = (vars) => ({ label, q, mreza, vars, drsniki });
      gotovo = spremenljivkeNa(st?.predmeti, p)
        .then(async (vars) => {
          const r = await izrisiGraf(el, p, moznosti(vars));
          tockeGrafov.set(p, r?.tocke || []);
          // 3D ploskev (ideja 39): drsnika zasuka in nagiba; med vlečenjem ostrina 1 (sproti tudi na iPadu)
          if (r?.ploskev) {
            el.setAttribute("aria-label", t("zv.graph3d.aria", { vnos: p.vnos }));
            if (r.r3 && drsniki) dodajDrsnike(el, p, { a: r.r3[0], e: r.r3[1] }, (v) => izrisiGraf(el, { ...p, r3: [Math.round(v.a), Math.round(v.e)] }, { ...moznosti(vars), q: 1 }), { pogled: true });
            return;
          }
          // označene točke tudi za bralnik zaslona; data-tocke = ključi in mesta (za preizkus dotika)
          const oznacene = (r?.tocke || []).filter((t) => p.oz?.includes(t.k)).map((t) => t.zapis);
          if (oznacene.length) el.setAttribute("aria-label", `${p.vnos}: ${oznacene.join(" ")}`);
          el.dataset.tocke = (r?.tocke || []).map((t) => `${t.k}:${Math.round(t.px)},${Math.round(t.py)}`).join(" ");
          // med vlečenjem: isto okno (osi ne skačejo) in ostrina 1, da je sproti tudi na iPadu; točke se premaknejo
          // (teme ostane teme), dotik zadene, kar je zdaj narisano
          if (r?.parametri && !samoBranje)
            dodajDrsnike(el, p, r.parametri, async (par) => {
              const q = await izrisiGraf(el, { ...p, par }, { ...moznosti(vars), q: 1, okno: r.okno });
              tockeGrafov.set(p, q?.tocke || []);
            });
        })
        .catch(() => (el.dataset.ok = "0"));
    } else if (p.vrsta === "tisk") {
      // natisnjen zapis (funkcija 31): barva učenčevega črnila (na temnem papirju svetla, kot poteze)
      const hex = barvaHex(p.b);
      el.style.setProperty("--zv-tisk", hex);
      el.style.setProperty("--zv-tisk-temen", crniloNaTemnem(hex));
      const st = strani.find((s) => s.predmeti?.includes(p));
      gotovo = katex.then(() => izrisiTisk(el, p, { izrisiTex, mere: mereStrani(st), predloga: st?.predloga })).catch(() => (el.dataset.ok = "0"));
    } else if (p.sk === 1 && !odkritiVBranju.has(p.id)) {
      // skrit rezultat (funkcija 5): bled »= ?« v velikosti rezultata, dotik ga pokaže
      el.style.fontSize = `${p.v}px`;
      el.classList.add("zv-skrit");
      el.innerHTML = `<span class="zv-skrit-rez" aria-hidden="true">= ?</span>`;
      el.setAttribute("aria-label", t("zv.result.hiddenLabel", { vnos: p.vnos }));
    } else {
      // na karu vsak znak v svoj kvadratek (kot pisano v karo zvezek)
      const st = strani.find((s) => s.predmeti?.includes(p));
      const mreza = vrstaPapirja(st?.predloga) === "karo" ? KARO : 0;
      gotovo = Promise.all([katex, spremenljivkeNa(st?.predmeti, p)])
        .then(([, vars]) => izrisiRacun(el, p, { izrisiTex, multText, mreza, vars, predloga: st?.predloga, mere: mereStrani(st) }))
        .catch(() => (el.dataset.ok = "0"));
    }
    izrisi.set(el, Promise.resolve(gotovo).catch(() => {}));
    return el;
  }
  // Naloga na strani (ideja 12, j 3. 12. 2026): besedilo naloge in gumb »Točkovnik«, ki odpre okence z odgovori,
  // točkovanjem in štetjem točk (točke so v predmetu, vsak − ali + je en korak zgodovine).
  async function izrisiNalogo(el, p) {
    el.style.height = `${p.h}px`;
    el.innerHTML = `<p class="zv-n-sporocilo">${esc(t("zv.task.loading"))}</p>`;
    let r, papers;
    try {
      [r, papers] = await Promise.all([najdiNalogo(p.vnos), naloziKatalog().catch(() => null), katex]);
    } catch {
      r = null;
    }
    if (!r) {
      el.innerHTML = `<p class="zv-n-sporocilo">${esc(t("zv.task.missing"))}</p>`;
      el.setAttribute("aria-label", t("zv.task.missing"));
      return;
    }
    const { paper, tk } = r;
    el.innerHTML = vMerilu(p, htmlNaloge(paper, tk, { rich: bogato, esc, t, vir: oznakaPole(paper.id, papers), tocke: p.tocke || {}, zaklenjeno: p.pz === 1, podobna: !samoBranje }));
    el.setAttribute("aria-label", el.querySelector(".zv-n-naslov")?.textContent || p.vnos);
    gumbiNaPredmetu(el);
    el.addEventListener("click", (e) => {
      if (e.target.closest("[data-n-tockovnik]")) odpriTockovnik(p, tk).catch((err) => c.napaka(err));
      if (e.target.closest("[data-n-oddaj]")) oddajPolo().catch((err) => c.napaka(err));
      if (e.target.closest("[data-n-podobna]")) podobnaNaloga({ vnos: p.vnos }).catch((err) => c.napaka(err));
    });
    await poravnajNalogo(el, p);
  }
  // dotik gumba na predmetu ne začne poteze na strani; dlan ob pisalu (iPad) pa ga ne pritisne (kot drsnik na grafu)
  function gumbiNaPredmetu(el) {
    for (const d of ["pointerdown", "touchstart"])
      el.addEventListener(
        d,
        (e) => {
          if (!e.target.closest?.("button")) return;
          if ((e.type === "touchstart" || e.pointerType === "touch") && pogon.peroNedavno()) return e.preventDefault();
          e.stopPropagation();
        },
        { passive: false },
      );
  }
  // Podobna naloga za vajo (funkcija 14, j 3. 12. 2026): Evklid da novo nalogo iste teme iz generatorjev Vadnice
  // (strežnik, brez AI) na vrh nove strani za tekočo. Rešitev je v predmetu, učenec jo odpre sam (»Pokaži rešitev«).
  // Med reševanjem pole je ni (kot namiga in vprašanja inštruktorju).
  let iscemPodobno = false;
  async function podobnaNaloga(telo) {
    if (samoBranje) return D.toast(t("zv.readOnly"));
    if (polaTece()) return D.toast(t("zv.exam.noHelp"));
    if (iscemPodobno) return;
    iscemPodobno = true;
    try {
      let r;
      try {
        r = await zahtevajPodobno(D.getStudent()?.id, telo, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl" });
      } catch (e) {
        return D.toast(e?.mreza ? t("off.noConnection") : t("zv.similar.fail"));
      }
      if (!r.vaja) return D.toast(t("zv.similar.none"));
      if (!koren.isConnected) return;
      const v = r.vaja;
      const predmet = { vrsta: "vaja", vnos: String(v.ime || "").replace(/[\u0000-\u001f\u007f]/g, " ").trim().slice(0, MAX_VNOS) || t("zv.similar.title"), besedilo: v.besedilo, resitev: v.resitev, ...(v.odgovor ? { odgovor: v.odgovor } : {}), tema: v.tema };
      await katex;
      await naVrhNoveStrani(predmet, htmlVaje(predmet, { rich: bogato, esc, t }));
    } finally {
      iscemPodobno = false;
    }
  }
  async function pokaziResitevVaje(p) {
    if (polaTece()) return D.toast(t("zv.exam.noHelp")); // med polo ne (kot namig in inštruktor)
    await katex;
    await okence(htmlResitveVaje(p, { rich: bogato, esc, t }), { t, esc, potrdi: t("zv.close"), brezPreklica: true, razred: "zv-okence-tockovnik" });
  }
  // Velika naloga (ideja 12): pomanjšana na višino strani (m = merilo v odstotkih, izračunano ob lepljenju).
  // Navodila naloge na karo ali črte strani (j 5. 12. 2026, naloga.js poravnajVrstice); prazen papir brez poravnave.
  const korakPapirja = (predloga) => (vrstaPapirja(predloga) === "karo" ? KARO : vrstaPapirja(predloga) === "crte" ? CRTE : 0);
  // Skrita naloga (stran izven pogleda) se poravna, ko dobi velikost. Naloga, shranjena pred poravnavo (njena višina h
  // je izmerjena z nižjimi vrsticami), ostane neporavnana, če poravnana ne bi šla v svoj okvir (prekrila bi pisanje).
  async function poravnajNalogo(el, p) {
    await document.fonts?.ready;
    if (!el.isConnected) await new Promise((ok) => requestAnimationFrame(ok));
    const korak = korakPapirja(strani.find((st) => st.predmeti?.includes(p))?.predloga);
    if (!poravnajVrstice(el, { korak, y: p.y, m: p.m, crte: korak === CRTE })) {
      if (!el.isConnected || typeof ResizeObserver !== "function") return;
      const ro = new ResizeObserver(() => {
        if (!el.isConnected) return ro.disconnect();
        if (el.offsetHeight > 0) ro.disconnect(), poravnajNalogo(el, p);
      });
      ro.observe(el);
      return;
    }
    if (korak && el.scrollHeight > el.clientHeight + 1) poravnajVrstice(el);
  }
  const vMerilu = (p, html) => (p.m ? `<div class="zv-n-vsebina" style="width:${((p.w * 100) / p.m).toFixed(1)}px;transform:scale(${p.m / 100})">${html}</div>` : html);
  async function odpriTockovnik(p, tk) {
    let zdaj = p; // predmet po zadnji spremembi točk (zamenjajPredmet ustvari novega)
    const html = htmlTockovnika(tk, { rich: bogato, esc, t, tocke: p.tocke || {}, samoBranje });
    // oddana pola (funkcija 13): pod vsoto naloge še vsota cele pole v tem zvezku
    const paperId = p.vnos.split("#")[0];
    const vsotaPole = async (d) => {
      const s = p.pz === 2 ? await skupajPole(paperId) : null;
      const el = d.querySelector(".zv-n-tpola");
      if (el && s) (el.textContent = t("zv.exam.sum", { got: s.got, max: s.max })), (el.hidden = false);
    };
    await okence(`${html}<p class="zv-n-tpola" aria-live="polite" hidden></p>`, {
      t,
      esc,
      potrdi: t("zv.close"),
      brezPreklica: true,
      razred: "zv-okence-tockovnik",
      ob: (d) => (vsotaPole(d), d.addEventListener("click", (e) => {
          const b = e.target.closest("[data-n-d]");
          if (!b || b.disabled || samoBranje) return;
          const k = b.dataset.nDel;
          const del = tk.parts.find((x) => kljucDela(x) === k);
          if (!del) return;
          const v = Math.max(0, Math.min(del.points, (zdaj.tocke?.[k] ?? 0) + Number(b.dataset.nD)));
          if (v === zdaj.tocke?.[k]) return;
          const novo = { ...zdaj, id: noviId(), tocke: { ...(zdaj.tocke || {}), [k]: v } };
          pogon.zamenjajPredmet(zdaj, novo);
          zdaj = novo;
          // samo vrstica tega dela (fokus ostane na gumbu; na skrajni meji gre na drugi gumb)
          const vrsta = d.querySelector(`[data-n-stej="${CSS.escape(k)}"]`);
          vrsta.innerHTML = stejDel(del, v, { esc, t });
          const isti = vrsta.querySelector(`[data-n-d="${b.dataset.nD}"]`);
          (isti.disabled ? vrsta.querySelector("button:not(:disabled)") : isti)?.focus();
          const s = vsotaTock(tk, zdaj.tocke);
          d.querySelector(".zv-n-tvsota").textContent = t("zv.task.sum", { got: s.got, max: s.max });
          vsotaPole(d);
        })),
    });
  }
  // Kazalo (ideja 16): skok na stran z jezičkom in jeziček tekoče strani (ime, barva; prazno ime ga odstrani).
  // Iskanje po rokopisu (ideja 15, j 3. 12. 2026, kartica »Haiku, vsem v limitu«): rokopis strani se prepiše (Haiku na
  // strežniku, v mesečni meji AI) enkrat na spremenjeno stran, ko je shranjena in je učenec ni spreminjal vsaj MIRUJE_MS
  // (ne med pisanjem). Pregled vsakih 30 s in ob odprtju iskanja. Prepis je samo za iskanje. Ena stran naenkrat; samo
  // za branje, brez povezave ali pri porabljeni meji AI se nič ne pošlje (do naslednjega odprtja zvezka).
  const MIRUJE_MS = 60_000;
  // Profil, mlajši od 15 let, dobi prepis šele, ko ga starš vklopi v zavihku Račun (server/zvezek.js, j 9. 12. 2026).
  let prepisDovoljen = data.prepis !== false;
  const prepisi = new Map(); // id strani → { razlicica, besedilo }
  const spremenjena = new WeakMap(); // stran → čas zadnje spremembe na tej napravi
  let prepisiNalozeni = null;
  let poPrepisu = null; // odprto iskanje: osveži zadetke
  const naloziPrepise = () => {
    if (navigator.onLine === false) return Promise.resolve(); // brez povezave: znova ob naslednjem pregledu
    return (prepisiNalozeni ||= shramba
      .prepisi(zid)
      .then((r) => {
        for (const p of r?.prepisi || []) prepisi.set(p.sid, p);
        poPrepisu?.();
      })
      .catch(() => {
        prepisiNalozeni = null;
      }));
  };
  const vrstaPrepisov = [];
  let prepisujem = false;
  let prepisStop = false;
  const zavrnjena = new WeakMap(); // stran → različica, ki jo je strežnik zavrnil (409 spremenjena, 404 izbrisana)
  const zaPrepis = (st) =>
    !samoBranje &&
    prepisDovoljen &&
    !prepisStop &&
    koren.isConnected &&
    strani.includes(st) &&
    potezPeresa(st) >= MIN_POTEZ &&
    st.razlicica > 0 &&
    prepisi.get(st.id)?.razlicica !== st.razlicica &&
    zavrnjena.get(st) !== st.razlicica &&
    shramba.shranjena(st.id) &&
    Date.now() - (spremenjena.get(st) || 0) >= MIRUJE_MS;
  // slika samo rokopisa (bel list brez kvadratkov, označevalnik pod črnilom), kot jo vidi učenec
  function slikaRokopisa(st) {
    const cv = document.createElement("canvas");
    // tabla (ideja 44): pomanjšana na 1600 točk po daljši stranici (model sliko tako ali tako pomanjša; manj kot 2 MB)
    const [W, H] = mereStrani(st);
    const m = Math.min(1, 1600 / Math.max(W, H));
    [cv.width, cv.height] = [Math.round(W * m), Math.round(H * m)];
    // vedno v barvah, kot je zapisano (način E-papir je le prikaz na tej napravi)
    // in na svetlem papirju (temni papir je le prikaz na tej napravi, prepis bere svetlo stran)
    const ep = jeEpapir();
    const pp = papirZdaj();
    nastaviEpapir(false);
    nastaviPapir("bel");
    try {
      // trakovi bi prekrili rokopis (iskanje bere tudi skrito rešitev)
      const g = cv.getContext("2d");
      g.scale(m, m);
      risiStran(g, { ...st, predloga: "prazno", poteze: st.poteze.filter((s) => s.o !== "trak") }, 1);
    } finally {
      nastaviEpapir(ep);
      nastaviPapir(pp);
    }
    const url = cv.toDataURL("image/jpeg", 0.85);
    cv.width = cv.height = 0;
    return url;
  }
  const pocakaj = (ms) => new Promise((ok) => setTimeout(ok, ms));
  // Prepis ene strani (vrsta za iskanje in bralnik, ideja 40): ena zahteva na stran naenkrat. true, ko je prepis te
  // različice znan; 429 »prevec« vrže (vrsta počaka in poskusi znova), druge napake ustavijo prepisovanje.
  const vTeku = new Map(); // stran → obljuba prepisa
  function prepisiStran(st) {
    if (vTeku.has(st)) return vTeku.get(st);
    // profil pod 15 let brez vklopa starša (#1401): rokopis ne gre AI, tudi za bralnik ne
    if (!prepisDovoljen) return Promise.resolve(false);
    const razlicica = st.razlicica;
    const pr = (async () => {
      try {
        const r = await shramba.prepisStrani(zid, st.id, razlicica, slikaRokopisa(st));
        if (r?.code === "mock") {
          prepisStop = true;
          return false;
        }
        if (typeof r?.besedilo !== "string") return false;
        // tudi prazen prepis (stran brez berljivega besedila): ta različica se ne pošlje znova
        prepisi.set(st.id, { sid: st.id, razlicica: r.razlicica, besedilo: r.besedilo });
        poPrepisu?.();
        return true;
      } catch (e) {
        if (e.code === "zvezek_prepis_izklopljen") {
          // starš je medtem izklopil: strežnik je prepise izbrisal, iskanje jih ne sme več najti
          prepisDovoljen = false;
          prepisi.clear();
          poPrepisu?.();
          return false;
        }
        if (e.status === 429 && e.code === "prevec") throw e;
        if ((e.status === 409 || e.status === 404) && !e.body?.taken) zavrnjena.set(st, razlicica); // ta različica ne gre znova
        else prepisStop = true; // zvezek prevzela druga naprava, meja AI, brez povezave, napaka strežnika
        return false;
      }
    })().finally(() => vTeku.delete(st));
    vTeku.set(st, pr);
    return pr;
  }
  async function prepisiVrsto() {
    if (prepisujem || samoBranje || !prepisDovoljen) return;
    prepisujem = true;
    try {
      await naloziPrepise();
      if (!prepisiNalozeni) return; // seznam prepisov ni znan (brez povezave): ne pošiljaj znova že prepisanih strani
      for (const st of strani) if (zaPrepis(st) && !vrstaPrepisov.includes(st)) vrstaPrepisov.push(st);
      while (vrstaPrepisov.length && !prepisStop) {
        const st = vrstaPrepisov.shift();
        if (!zaPrepis(st)) continue;
        try {
          await prepisiStran(st);
        } catch {
          // preveč v minuti: počakaj in nadaljuj
          vrstaPrepisov.unshift(st);
          await pocakaj(61_000);
        }
      }
    } finally {
      prepisujem = false;
    }
  }
  const pregledPrepisov = samoBranje ? 0 : setInterval(() => (koren.isConnected ? prepisiVrsto() : clearInterval(pregledPrepisov)), 30_000);
  const imenaOznak = Object.fromEntries(OZNAKE.map((v) => [v, imeOznake(v, t)])); // iskanje najde »ponovi« (funkcija 23)
  async function odpriKazalo() {
    const i = pogon.tekoca;
    const st = strani[i];
    let skok = null; // dotik strani v seznamu: najprej shrani urejeni jeziček, nato skoči
    let skokY = null; // oznaka zapisa (funkcija 23): mesto na strani
    const oznake = seznamOznak(strani).length ? htmlSeznamaOznak(strani, { esc, t, icon }) : "";
    const v = await okence(htmlKazala(strani, i, { esc, t, samoBranje, brezRokopisa: !prepisDovoljen, oznake }), {
      t,
      esc,
      potrdi: t(samoBranje ? "zv.close" : "zv.save"),
      brezPreklica: samoBranje,
      razred: "zv-okence-kazalo",
      ob: (d) => {
        d.addEventListener("click", (e) => {
          const b = e.target.closest("[data-zv-na-stran]");
          if (!b) return;
          skok = Number(b.dataset.zvNaStran);
          skokY = b.dataset.zvY != null ? Number(b.dataset.zvY) : null;
          d.querySelector("form").requestSubmit();
        });
        // iskanje (ideja 15): zadetki sproti (strani se normalizirajo enkrat, iskanje 120 ms po zadnji črki); Enter skoči
        // na prvi zadetek (ne shrani in ne zapre brez zadetka). Naloge na straneh se najdejo tudi po besedilu, ko se
        // njihove pole naložijo (pole, ki jih je stran že izrisala, so v pomnilniku).
        // izrezi označenih delov strani (kar je označeno, ne le številka strani)
        for (const cv of d.querySelectorAll("canvas[data-zv-izrez]")) {
          const [si, id] = cv.dataset.zvIzrez.split(":");
          const st = strani[Number(si)];
          const p = st?.predmeti.find((x) => x.id === id);
          if (p?.ob) narisiIzrez(cv, st, p.ob);
        }
        const q = d.querySelector("input[name=q]");
        const zadetki = d.querySelector(".zv-iskanje-zadetki");
        const stevilo = d.querySelector("[data-zv-stevilo]");
        const telo = d.querySelector(".zv-kazalo-telo");
        const naloge = new Map();
        let kaz = kazaloIskanja(strani, naloge, prepisi, imenaOznak);
        // rokopis: spremenjene strani se prepišejo v ozadju, zadetki se ob vsakem novem prepisu osvežijo
        poPrepisu = () => {
          if (!d.isConnected) return;
          kaz = kazaloIskanja(strani, naloge, prepisi, imenaOznak);
          if (q.value.trim()) poisci();
        };
        naloziPrepise();
        prepisiVrsto();
        let cakam = 0;
        const poisci = () => {
          clearTimeout(cakam);
          cakam = 0;
          const iscem = !!q.value.trim();
          zadetki.hidden = !iscem;
          telo.hidden = iscem;
          const z = iscem ? isci(kaz, q.value) : [];
          zadetki.innerHTML = iscem ? htmlZadetkov(z, { esc, t }) : "";
          stevilo.textContent = iscem ? t("zv.search.count", { n: z.length }) : "";
        };
        q?.addEventListener("input", () => {
          clearTimeout(cakam);
          cakam = setTimeout(poisci, 120);
        });
        const vnosi = new Set(strani.flatMap((st) => (st.predmeti || []).filter((p) => p.vrsta === "naloga").map((p) => p.vnos)));
        if (vnosi.size)
          Promise.all([naloziKatalog().catch(() => null), ...[...vnosi].map((v) => najdiNalogo(v).then((r) => r && [v, r], () => null))]).then(([papers, ...najdene]) => {
            for (const n of najdene)
              if (n) {
                const [v, { paper, tk }] = n;
                naloge.set(v, `${imeNaloge(tk, t)} ${oznakaPole(paper.id, papers)} ${povzetek([tk.intro, ...tk.parts.map((x) => x.text)].filter(Boolean).join(" "), 3000)}`);
              }
            if (naloge.size) poPrepisu?.();
          });
        q?.addEventListener("keydown", (e) => {
          if (e.key !== "Enter" || e.isComposing) return;
          e.preventDefault();
          if (cakam) poisci(); // Enter pred iztekom zamika: zadetki za vpisano besedilo
          zadetki.querySelector("[data-zv-na-stran]")?.click();
        });
      },
    });
    poPrepisu = null;
    if (v && !samoBranje && strani[i] === st) {
      const jz = cistJezicek({ ime: v.ime, b: Number(v.b) });
      if (JSON.stringify(jz) !== JSON.stringify(cistJezicek(st.jz))) {
        if (jz) st.jz = jz;
        else delete st.jz;
        shramba.shraniKasneje(zid, st);
        izrisiSlicice();
      }
    }
    if (skok !== null && koren.isConnected) pogon.pojdiNaStran(skok, skokY);
  }
  // Posnetek pisanja (ideja 20): tekoča stran se predvaja potezo za potezo; ob zaprtju se predvajanje ustavi.
  // Predstavitev (ideja 42): ena stran čez cel zaslon, laserski kazalec namesto pisanja (public/zvezek/predstavitev.js)
  let predstavitev = null;
  let zapiram = false; // zvezek se zapira: po predstavitvi nič ne odpiraj znova
  function predstavi() {
    if (predstavitev) return;
    plosca?.zapri();
    // izbor, okno povečave in lekcija bi ostali pod plastjo (izbor bi Delete še brisal)
    pogon.pocistiIzbor();
    okenceIzbora?.postavi(null);
    if (povecava) zapriPovecavo();
    const zLekcijo = !!lekcija;
    if (zLekcijo) preklopiLekcijo(false);
    predstavitev = zacniPredstavitev(koren, {
      pogon,
      n: () => strani.length,
      t,
      icon,
      esc,
      obKoncu: () => {
        predstavitev = null;
        if (zLekcijo && !zapiram) preklopiLekcijo(true);
      },
    });
  }
  async function odpriPosnetek() {
    const i = Math.max(0, pogon.tekoca);
    const st = strani[i];
    if (!st?.poteze.length) return D.toast(t("zv.replay.empty"));
    let pred = null;
    await okence(htmlPosnetka(i, { esc, t, icon, hitrost: privzetaHitrost(casovnica(st.poteze).skupaj) }), {
      t,
      esc,
      potrdi: t("zv.close"),
      brezPreklica: true,
      razred: "zv-okence-posnetek",
      ob: (d) => {
        // Velikost platna po prostoru, ki ostane okencu (največ višina zaslona − 24 točk): na nizkem zaslonu (telefon
        // ležeče) so gumbi ob platnu (zvezek.css), sicer pod njim; izmeri se, kar ni platno. Ob obratu zaslona se izmeri
        // znova (slika platna ostane, spremeni se le prikazana velikost).
        const oder = d.querySelector(".zv-posnetek-oder");
        const cv = d.querySelector("canvas");
        const mere = () => {
          cv.style.width = cv.style.height = "0px";
          const sd = getComputedStyle(d);
          const so = getComputedStyle(oder);
          const visina = Math.min(innerHeight, visualViewport?.height || innerHeight) - 24;
          const obStrani = getComputedStyle(d.querySelector("form")).display === "grid";
          const okvir = d.offsetHeight - d.clientHeight + parseFloat(sd.paddingTop) + parseFloat(sd.paddingBottom);
          const oderV = parseFloat(so.paddingTop) + parseFloat(so.paddingBottom);
          const ostalo = obStrani ? okvir + oderV : d.scrollHeight + d.offsetHeight - d.clientHeight;
          // ob strani: stolpec gumbov je najmanj 220 točk + razmik 12 (zvezek.css)
          const sirinaMax = obStrani ? d.clientWidth - parseFloat(sd.paddingLeft) - parseFloat(sd.paddingRight) - oderV - 232 : oder.clientWidth - oderV;
          const sirina = Math.floor(Math.max(120, Math.min(720, sirinaMax, ((visina - ostalo) * mereStrani(st)[0]) / mereStrani(st)[1])));
          cv.style.height = "";
          return sirina;
        };
        const sirina = mere();
        const obVelikosti = () => (cv.style.width = `${mere()}px`);
        addEventListener("resize", obVelikosti);
        visualViewport?.addEventListener("resize", obVelikosti);
        d.addEventListener("close", () => (removeEventListener("resize", obVelikosti), visualViewport?.removeEventListener("resize", obVelikosti)));
        const gumb = d.querySelector("[data-pn-igraj]");
        pred = ustvariPredvajalnik(cv, st, {
          sirina,
          celePoteze: jeEpapir(),
          obStanju: (igra, konec) => {
            gumb.classList.toggle("zv-pn-igra", igra);
            const o = t(igra ? "zv.replay.pause" : konec ? "zv.replay.again" : "zv.replay.play");
            gumb.setAttribute("aria-label", o);
            gumb.title = o;
            d.dataset.konec = konec ? "1" : "";
          },
        });
        d.addEventListener("click", (e) => {
          const b = e.target.closest("button");
          if (!b) return;
          if (b.hasAttribute("data-pn-igraj")) return b.classList.contains("zv-pn-igra") ? pred.ustavi() : pred.igraj();
          if (b.hasAttribute("data-pn-znova")) return pred.znova();
          if (b.hasAttribute("data-pn-konec")) return pred.doKonca();
          if (b.dataset.pnHitrost) {
            pred.nastaviHitrost(Number(b.dataset.pnHitrost));
            d.querySelectorAll("[data-pn-hitrost]").forEach((x) => x.setAttribute("aria-pressed", String(x === b)));
          }
        });
        // zmanjšano gibanje: posnetek se ne začne sam (učenec pritisne Predvajaj)
        if (!matchMedia("(prefers-reduced-motion: reduce)").matches) pred.igraj();
      },
    });
    pred?.unici();
  }
  // PDF in tisk (ideja 17): tekoča stran ali cel zvezek; Evklidovi zapisi le, če niso skriti.
  let tiskam = false; // ena priprava naenkrat (drugi klik med pripravo ne začne drugega tiska)
  async function izvozi() {
    if (tiskam) return;
    const i = Math.max(0, pogon.tekoca);
    const v = await okence(htmlIzvoza(i, strani.length, { esc, t }), { t, esc, potrdi: t("zv.print.go"), razred: "zv-okence-izvoz" });
    if (!v || !koren.isConnected) return;
    if (!globalThis.neZnaTiskati) await import("../ucbenik-priprava.js").catch(() => {});
    if (globalThis.neZnaTiskati?.(navigator.userAgent, typeof window.print === "function")) return D.toast(t("zv.print.unsupported"));
    tiskam = true;
    const gumb = koren.querySelector("[data-zv-tisk]");
    if (gumb) gumb.disabled = true;
    D.toast(t("zv.print.preparing"));
    try {
      const r = await natisni(v.obseg === "vse" ? strani : [strani[i]], { naslov: data.zvezek.naslov, ustvariPredmet, ...(skritiZapisi ? { vkljuci: (p) => p.vrsta === "tisk" } : {}), izrisi, aktivno: () => koren.isConnected });
      if (r?.nedokoncani) D.toast(t("zv.print.incomplete", { n: r.nedokoncani }));
    } finally {
      tiskam = false;
      if (gumb) gumb.disabled = false;
    }
  }
  // Gumb »Naloga« v traku strani: izbira pole in naloge, naloga se prilepi na vrh nove strani za tekočo.
  async function prilepiNalogo() {
    let papers;
    try {
      papers = urejenePole(await naloziKatalog());
    } catch (e) {
      return D.toast(napakaBesedilo({ mreza: true }));
    }
    if (!papers.length) return D.toast(t("zv.task.none"));
    const moznosti = papers.map((e) => `<option value="${esc(e.id)}">${esc(kratkaOznaka(e))}</option>`).join("");
    const html = `<h2>${esc(t("zv.task.pick"))}</h2>
      <label class="zv-polje"><span>${esc(t("zv.task.paper"))}</span><select name="pola" required>${moznosti}</select></label>
      <label class="zv-polje zv-n-izbira"><span>${esc(t("zv.task.task"))}</span><select name="naloga" required disabled><option value="">${esc(t("zv.task.loading"))}</option></select></label>`;
    const napolni = async (d) => {
      const pola = d.querySelector("[name=pola]"), naloga = d.querySelector("[name=naloga]");
      const id = pola.value;
      naloga.disabled = true;
      try {
        const paper = await naloziPolo(id);
        if (pola.value !== id) return;
        // »Naloga A3 · 1. pola – začetek besedila«
        naloga.innerHTML = paper.tasks
          .map((tk) => {
            const ime = [t("zv.task.title", { n: `${tk.section || ""}${tk.n}` }), tk.pola ? t("zv.task.pola", { n: tk.pola }) : ""].filter(Boolean).join(" · ");
            const zacetek = povzetek(tk.intro || tk.parts[0]?.text, 48);
            return `<option value="${esc(kljucNaloge(tk))}">${esc(zacetek ? `${ime} – ${zacetek}…` : ime)}</option>`;
          })
          .join("");
        naloga.disabled = false;
      } catch {
        if (pola.value !== id) return;
        naloga.innerHTML = `<option value="">${esc(t("zv.task.missing"))}</option>`;
      }
    };
    const v = await okence(html, { t, esc, potrdi: t("zv.task.insert"), ob: (d) => (d.querySelector("[name=pola]").addEventListener("change", () => napolni(d)), napolni(d)) });
    if (!v?.pola || !v.naloga) return;
    const vnos = `${v.pola}#${v.naloga}`;
    const r = await najdiNalogo(vnos).catch(() => null);
    if (!r) return D.toast(t("zv.task.missing"));
    await katex;
    await naVrhNoveStrani({ vrsta: "naloga", vnos }, htmlNaloge(r.paper, r.tk, { rich: bogato, esc, t, vir: oznakaPole(v.pola, papers), podobna: !samoBranje }));
  }
  // Naloga (ali naloga s fotografije) na vrhu nove strani za tekočo: mere po izrisu (html), predmet preverjen kot ob
  // branju s strežnika (stran, ki je strežnik ne sprejme, se ne bi več shranila).
  async function naVrhNoveStrani(predmet, html) {
    if (!koren.isConnected) return; // zvezek je že zaprt (okence je ostalo čez knjižnico)
    const mere = await mereNaloge(predmet.vrsta, html, strani[pogon.tekoca]?.predloga);
    const novo = predmetIzZapisa({ ...predmet, id: noviId(), x: ROB_NALOGE, y: ROB_NALOGE, w: FORMATI.a4[0] - 2 * ROB_NALOGE, ...mere, c: comma ? 1 : 0 });
    if (!novo) return D.toast(t(predmet.vrsta === "foto" ? "zv.photo.fail" : predmet.vrsta === "vaja" ? "zv.similar.fail" : "zv.task.missing"));
    const i = pogon.tekoca;
    // naloga je postavljena za A4 pokončno (funkcija 30): nova stran je taka, tudi v zvezku z drugo velikostjo
    await novaStranZa(i, [], [novo], undefined, "a4");
    pogon.pojdiNaStran(i + 1);
  }
  // Pola v zvezku (funkcija 13): prva naloga na prvo (prazno) stran, vsaka naslednja na novo stran za zadnjo. Meja
  // strani (strežnik) ustavi polnjenje z napako; že dodane naloge ostanejo.
  // Prva naloga gre na prazno prvo stran brez koraka zgodovine (Razveljavi je ne odstrani, kot nalog na novih straneh).
  // zc: začetek reševanja (minute od 1970), za porabljen čas ob oddaji.
  let polnimPolo = false;
  async function napolniPolo(vnosi) {
    polnimPolo = true;
    let dodanih = 0;
    try {
      const papers = await naloziKatalog().catch(() => null);
      await katex;
      const zc = Math.floor(Date.now() / 60000);
      for (const vnos of vnosi) {
        if (!koren.isConnected) return;
        const r = await najdiNalogo(vnos).catch(() => null);
        if (!r) continue;
        const html = htmlNaloge(r.paper, r.tk, { rich: bogato, esc, t, vir: oznakaPole(r.paper.id, papers), zaklenjeno: true, podobna: !samoBranje });
        const mere = await mereNaloge("naloga", html, strani.at(-1)?.predloga);
        const novo = predmetIzZapisa({ vrsta: "naloga", vnos, id: noviId(), x: ROB_NALOGE, y: ROB_NALOGE, w: FORMATI.a4[0] - 2 * ROB_NALOGE, ...mere, c: comma ? 1 : 0, pz: 1, zc });
        if (!novo || !koren.isConnected) continue;
        // prazna prva stran (učenec morda že piše: tedaj gre naloga na novo stran)
        const prva = !dodanih && strani.length === 1 && !strani[0].poteze.length && !strani[0].predmeti.length && !strani[0].format;
        try {
          if (prva) {
            strani[0].predmeti.push(novo);
            pogon.osveziPredmete(0);
            await shramba.shraniZdaj(zid, strani[0]);
          } else await novaStranZa(strani.length - 1, [], [novo], undefined, "a4");
        } catch (e) {
          c.napaka(e);
          break;
        }
        dodanih++;
      }
    } finally {
      polnimPolo = false;
      if (koren.isConnected) {
        oznaciPolo();
        pogon.pojdiNaStran(0);
        if (dodanih < vnosi.length)
          await okence(`<h2>${esc(t("zv.exam.new"))}</h2><p>${esc(t("zv.exam.partial", { a: dodanih, b: vnosi.length }))}</p>`, { t, esc, potrdi: t("zv.close"), brezPreklica: true });
      }
    }
  }
  // Med reševanjem pole (naloga z zaklenjenim točkovnikom) namig in inštruktor nista na voljo, kot na izpitu.
  const polaTece = () => strani.some((st) => st.predmeti.some((p) => p.vrsta === "naloga" && p.pz === 1));
  const oznaciPolo = () => koren.classList.toggle("zv-pola-tece", polaTece());
  // Skupaj točk oddane pole (pz 2) istega izpita v tem zvezku, za točkovnik.
  async function skupajPole(paperId) {
    const naloge = strani.flatMap((st) => st.predmeti.filter((p) => p.vrsta === "naloga" && p.pz === 2 && p.vnos.startsWith(`${paperId}#`)));
    let got = 0, max = 0;
    for (const p of naloge) {
      const r = await najdiNalogo(p.vnos).catch(() => null);
      if (!r) continue;
      const v = vsotaTock(r.tk, p.tocke || {});
      got += v.got;
      max += v.max;
    }
    return naloge.length > 1 ? { got, max } : null;
  }
  // »Oddaj polo«: po potrditvi se točkovnik odklene pri vseh nalogah pole v tem zvezku (vsaka stran je en korak
  // zgodovine; Razveljavi bi ga spet zaklenil).
  async function oddajPolo() {
    if (samoBranje) return D.toast(t("zv.readOnly"));
    if (polnimPolo) return D.toast(t("zv.exam.filling"));
    const ok = await okence(`<h2>${esc(t("zv.exam.submit"))}</h2><p>${esc(t("zv.exam.confirm"))}</p>`, { t, esc, potrdi: t("zv.exam.submit") });
    if (!ok) return;
    let zc = Infinity, prva = null;
    for (const st of strani)
      for (const p of [...st.predmeti])
        if (p.vrsta === "naloga" && p.pz === 1) {
          if (p.zc < zc) zc = p.zc;
          prva ||= p;
          pogon.zamenjajPredmet(p, { ...p, id: noviId(), pz: 2 });
        }
    oznaciPolo();
    // porabljen čas glede na dovoljenega (minute dela pole ali cele pole)
    let cas = "";
    const r = prva && (await najdiNalogo(prva.vnos).catch(() => null));
    if (r && Number.isFinite(zc)) {
      const deli = new Set(strani.flatMap((st) => st.predmeti.filter((p) => p.vrsta === "naloga" && p.pz === 2 && p.vnos.startsWith(`${r.paper.id}#`)).map((p) => p.vnos.split("#")[1].split("-")[0])));
      const dovoljeno = r.paper.polas?.length && deli.size === 1 ? r.paper.polas.find((x) => String(x.pola) === [...deli][0])?.minutes : r.paper.minutes;
      const porabljeno = Math.max(0, Math.floor(Date.now() / 60000) - zc);
      cas = dovoljeno ? t("zv.exam.time", { min: porabljeno, max: dovoljeno }) : "";
    }
    D.toast([t("zv.exam.done"), cas].filter(Boolean).join(" "));
  }
  // Fotografija naloge (ideja 13, j 3. 12. 2026): fotografija gre na branje kot kamera v Inštruktorju
  // (/scan/read-task, strežnik je ne shrani), učenec prepis pregleda, nato se prilepi na vrh nove strani.
  let izbiraFoto = null;
  let beremFoto = false; // eno branje naenkrat (vsako branje je plačan klic)
  const gumbFoto = (zaseden) => {
    const b = koren.querySelector("[data-zv-foto]");
    if (b) (b.disabled = zaseden), b.setAttribute("aria-busy", String(zaseden));
  };
  function prilepiFoto() {
    if (beremFoto) return D.toast(t("zv.photo.reading"));
    izbiraFoto ||= Object.assign(document.createElement("input"), { type: "file", accept: "image/*", hidden: true });
    izbiraFoto.value = "";
    izbiraFoto.onchange = () => {
      const f = izbiraFoto.files?.[0];
      if (!f || beremFoto) return;
      beremFoto = true;
      gumbFoto(true);
      preberiFoto(f)
        .catch((e) => c.napaka(e))
        .finally(() => ((beremFoto = false), gumbFoto(false)));
    };
    koren.append(izbiraFoto);
    izbiraFoto.click();
  }
  async function preberiFoto(datoteka) {
    let slika;
    try {
      slika = await pomanjsajFoto(datoteka);
    } catch {
      return D.toast(t("zv.photo.fail"));
    }
    D.toast(t("zv.photo.reading"));
    let r;
    try {
      const res = await fetch(`/api/students/${encodeURIComponent(D.getStudent()?.id)}/scan/read-task`, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ image: slika }) });
      r = await res.json().catch(() => ({}));
      if (!res.ok) return D.toast(napakaBranja(r, res.status));
      if (r.mock) return D.toast(t("zv.photo.unavailable"));
    } catch {
      return D.toast(napakaBesedilo({ mreza: true }));
    }
    if (!koren.isConnected) return; // učenec je med branjem zapustil zvezek
    const besedilo = popraviPrepis(r.text).slice(0, MAX_BESEDILA_FOTO).trim();
    if (!besedilo) return D.toast(t(r.unrelated ? "zv.photo.unrelated" : "zv.photo.fail"));
    const predmet = { vrsta: "foto", vnos: povzetek(besedilo) || t("zv.photo.title"), besedilo, ...(r.figure ? { sl: 1 } : {}) };
    await katex;
    const html = htmlFotoNaloge(predmet, { rich: bogato, esc, t });
    const ok = await okence(
      `<h2>${esc(t("zv.photo.check"))}</h2><p class="muted">${esc(t("zv.photo.checkHint"))}</p><div class="zv-foto-predogled zv-predmet" data-vrsta="foto">${html}</div>${r.more ? `<p class="zv-n-opomba">${esc(t("zv.photo.more"))}</p>` : ""}`,
      { t, esc, potrdi: t("zv.task.insert") },
    );
    if (ok) await naVrhNoveStrani(predmet, html);
  }
  // Mere naloge na strani: izris v nevidnem elementu iste širine, višina zaokrožena navzgor na cel kvadratek. Naloga,
  // daljša od strani, se pomanjša (m, v odstotkih, najmanj 30): izris v širšem stolpcu, pomanjšan na širino strani.
  async function mereNaloge(vrsta, html, predloga) {
    const [W, H] = FORMATI.a4; // naloge so na straneh A4 pokončno (naVrhNoveStrani)
    const w = W - 2 * ROB_NALOGE, najvec = H - 2 * ROB_NALOGE;
    const korak = korakPapirja(predloga);
    const el = document.createElement("div");
    el.className = "zv-predmet";
    el.dataset.vrsta = vrsta;
    Object.assign(el.style, { width: `${w}px`, visibility: "hidden", transform: "none" });
    platno.append(el);
    const naKaro = (v) => Math.max(2 * KARO, Math.ceil((v + KARO / 2) / KARO) * KARO);
    // izris kot na strani (pomanjšana v ovoju vMerilu), poravnan na vrstice papirja nove strani
    const izmeri = async (m) => {
      el.innerHTML = m ? vMerilu({ w, m }, html) : html;
      await document.fonts?.ready;
      await new Promise((ok) => requestAnimationFrame(ok));
      poravnajVrstice(el, { korak, y: ROB_NALOGE, m, crte: korak === CRTE });
      return naKaro(m ? (el.firstElementChild.offsetHeight * m) / 100 : el.offsetHeight);
    };
    let mere = { h: await izmeri(0) };
    for (let m = 95; mere.h > najvec && m >= 30; m -= 5) mere = { h: await izmeri(m), m };
    el.remove();
    return { ...mere, h: Math.min(najvec, mere.h) };
  }
  const podpisi = new WeakMap(); // stran → podpis prirejanj (spremenljivke na strani)
  const tockeGrafov = new WeakMap(); // graf → posebne točke na njem ({ k, px, py } v točkah okvirja), za dotik
  // Točke na grafu (ideja 7, j 3. 12. 2026): dotik ničle, presečišča ali teme jo označi s koordinatami, ponoven dotik
  // oznako odstrani (en korak zgodovine). Vrne true, ko je dotik zadel točko (pika se ne nariše).
  function dotikGrafa(i, p, x, y, r) {
    if (samoBranje) return false;
    let naj = null;
    let d = r;
    for (const t of tockeGrafov.get(p) || []) {
      const e = Math.hypot(t.px - x, t.py - y);
      if (e <= d) (d = e), (naj = t);
    }
    if (!naj) return false;
    const oz = p.oz?.includes(naj.k) ? p.oz.filter((k) => k !== naj.k) : [...(p.oz || []), naj.k].slice(-MAX_OZNAK);
    const { oz: _, ...brez } = p;
    pogon.zamenjajPredmet(p, { ...brez, id: noviId(), ...(oz.length ? { oz } : {}) });
    return true;
  }
  // Drsnik na grafu (ideja 6, j 3. 12. 2026): y = a·x² ima pod grafom drsnik za a; graf se riše sproti, spuščen
  // drsnik zapiše novo vrednost (en korak zgodovine). Korak 1/10000, prikaz na 2 decimalki (j 12. 11.).
  // drsniki parametrov grafa (ideja 6); pogled: drsnika zasuka in nagiba 3D ploskve (ideja 39), zapišeta p.r3
  function dodajDrsnike(el, p, parametri, narisi, { pogled = false } = {}) {
    const par = { ...parametri };
    const zapis = (v) => v.toFixed(2).replace(".", p.c !== 0 ? "," : ".").replace("-", "−");
    const ime = pogled ? (l) => t(l === "a" ? "zv.graph3d.turn" : "zv.graph3d.tilt") : (l) => l;
    const napis = (l, v) => (pogled ? `${ime(l)} ${String(Math.round(v)).replace("-", "−")}°` : `${l} = ${zapis(v)}`);
    const box = document.createElement("div");
    box.className = "zv-drsniki";
    box.innerHTML = Object.entries(par)
      .map(([l, v]) => {
        const meja = Math.max(10, Math.ceil(Math.abs(v) * 2));
        const [min, max, korak] = pogled ? (l === "a" ? [ZASUK.aMin, ZASUK.aMax, 1] : [ZASUK.eMin, ZASUK.eMax, 1]) : [-meja, meja, 0.0001];
        return `<label class="zv-drsnik"><span data-ime="${esc(l)}">${esc(napis(l, v))}</span><input type="range" data-par="${esc(l)}" min="${min}" max="${max}" step="${korak}" value="${v}" aria-label="${esc(pogled ? ime(l) : t("zv.slider", { ime: l }))}" aria-valuetext="${esc(napis(l, v))}"></label>`;
      })
      .join("");
    // dotik drsnika ne začne poteze na strani; dlan ob pisalu (iPad) pa drsnika ne premakne: gre na stran, kjer jo
    // pogon zavrne kot dlan
    const dlan = (e) => (e.type === "touchstart" || e.pointerType === "touch") && pogon.peroNedavno();
    let kazalec = false; // drsnik vleče kazalec (pisalo, prst, miška): vrednost se zapiše takoj ob spustu
    for (const d of ["pointerdown", "touchstart"])
      box.addEventListener(
        d,
        (e) => {
          if (dlan(e)) return e.preventDefault();
          if (d === "pointerdown") kazalec = true;
          e.stopPropagation();
        },
        { passive: false },
      );
    let risem = false;
    let znova = false;
    const narisiSproti = async () => {
      if (risem) return void (znova = true);
      risem = true;
      try {
        await narisi({ ...par });
      } catch {}
      risem = false;
      if (znova) (znova = false), narisiSproti();
    };
    box.addEventListener("input", (e) => {
      const l = e.target.dataset.par;
      if (!l) return;
      par[l] = Number(e.target.value);
      box.querySelector(`[data-ime="${CSS.escape(l)}"]`).textContent = napis(l, par[l]);
      e.target.setAttribute("aria-valuetext", napis(l, par[l]));
      narisiSproti();
    });
    // vrednost se zapiše (en korak zgodovine) ob spustu; s puščicami na tipkovnici, ko drsnik miruje (ne vsak pritisk)
    let zapisi = 0;
    // zapis predmeta nariše graf znova (nov element): drsnik s fokusom (tipkovnica) ga dobi nazaj v novem
    const zamenjaj = (nov) => {
      const fokus = box.contains(document.activeElement) ? document.activeElement.dataset.par : null;
      pogon.zamenjajPredmet(p, nov);
      if (!fokus) return;
      const konec = Date.now() + 3000;
      const najdi = () => {
        const x = platno.querySelector(`[data-pid="${CSS.escape(nov.id)}"] .zv-drsniki [data-par="${CSS.escape(fokus)}"]`);
        if (x) x.focus({ preventScroll: true });
        else if (Date.now() < konec) setTimeout(najdi, 50);
      };
      najdi();
    };
    const zapisi_ = () => {
      clearTimeout(zapisi);
      if (!el.isConnected) return;
      if (pogled) {
        const r3 = [Math.round(par.a), Math.round(par.e)];
        if (p.r3?.[0] === r3[0] && p.r3?.[1] === r3[1]) return;
        return zamenjaj({ ...p, id: noviId(), r3 });
      }
      const cist = Object.fromEntries(Object.entries(par).map(([l, v]) => [l, Math.round(v * 1e4) / 1e4]));
      if (Object.entries(cist).every(([l, v]) => p.par?.[l] === v)) return;
      zamenjaj({ ...p, id: noviId(), par: cist });
    };
    box.addEventListener("change", () => {
      clearTimeout(zapisi);
      if (kazalec) return (kazalec = false), zapisi_();
      zapisi = setTimeout(zapisi_, 600);
    });
    box.addEventListener("focusout", () => zapisi && zapisi_());
    // drsnik mora biti dosegljiv bralniku zaslona (role="img" bi ga skril); slika ima svoj opis
    el.setAttribute("role", "group");
    el.querySelector(":scope > canvas")?.setAttribute("role", "img");
    el.querySelector(":scope > canvas")?.setAttribute("aria-label", el.getAttribute("aria-label") || p.vnos);
    el.classList.add("zv-z-drsniki");
    el.append(box);
  }
  let okenceIzbora = null; // okence ob izboru; ustvari se po pogonu (pogon napolni oder na novo)
  let prilepiNa = null; // { i, x, y, okvir }: mesto za »Prilepi« (dotik z lasom na prazno mesto)
  // »Prilepi« izgine ob novi potezi, menjavi orodja, razveljavi in spremembi strani (mesto bi lahko kazalo drugam)
  const skrijLepljenje = () => {
    if (!prilepiNa) return;
    prilepiNa = null;
    if (!pogon?.izbor) okenceIzbora?.postavi(null);
  };
  platno.addEventListener("pointerdown", (e) => e.target.closest?.(".zv-izbor-okence") || skrijLepljenje(), true);
  const plosca = samoBranje ? null : ustvariPloscoPrepisa(koren, { t, esc, icon, izrisiTex, comma, multText });
  let radirkaOznPovedano = false;
  pogon = ustvariPogon(platno, {
    strani,
    samoBranje,
    ustvariPredmet,
    obIzbor: (iz) => {
      prilepiNa = null;
      // star izbor besedila na strani ne sme prevzeti Ctrl+C (kopira se izbrano z lasom)
      if (iz) getSelection()?.removeAllRanges();
      okenceIzbora?.postavi(iz ? pogon.naZaslonu(iz.i, iz.okvir) : null);
    },
    obKamera: () => {
      const iz = pogon?.izbor;
      if (iz) okenceIzbora?.postavi(pogon.naZaslonu(iz.i, iz.okvir));
      else if (prilepiNa) okenceIzbora?.postavi(pogon.naZaslonu(prilepiNa.i, prilepiNa.okvir), { prilepi: true });
    },
    // dotik z dvema ali tremi prsti (funkcija 6): kratko obvestilo in branje (tudi, ko ni česa razveljaviti)
    obKretnjaZgodovine: (kaj) => {
      const m = t({ razveljavi: "zv.fingers.undone", ponovi: "zv.fingers.redone", nicNazaj: "zv.fingers.noUndo", nicNaprej: "zv.fingers.noRedo" }[kaj]);
      D.toast(m); // obvestilo ima role=status in se samo prebere: brez dvojnega branja v zivoEl
      try {
        localStorage.setItem(PRSTI_NAMIG_KEY, "1"); // kretnjo pozna: namiga ob gumbu ne potrebuje
      } catch {}
    },
    // radirka samo za označevalnik (funkcija 29): poteza radirke je zadela le črnilo; obvestilo enkrat ob odprtju zvezka
    obRadirkaOzn: () => {
      if (radirkaOznPovedano) return;
      radirkaOznPovedano = true;
      D.toast(t("zv.eraser.hlOnly"));
    },
    // trak (funkcija 3): prvi narisan trak na napravi pove, da ga dotik odpre; odprtje in zaprtje se prebereta
    obTrak: (dogodek) => {
      if (dogodek === "nov") {
        try {
          if (localStorage.getItem(TRAK_NAMIG_KEY)) return;
          localStorage.setItem(TRAK_NAMIG_KEY, "1");
        } catch {}
        return D.toast(t("zv.tape.hint"));
      }
      if (zivoEl) zivoEl.textContent = t(dogodek === "odprt" ? "zv.tape.shown" : "zv.tape.hidden");
    },
    // dotik z lasom na prazno mesto: »Prilepi«, ko je kaj kopirano (funkcija 1)
    obPrazenDotik: (i, x, y) => {
      if (samoBranje || !pogon.imaOdlozisce()) return void ((prilepiNa = null), okenceIzbora?.postavi(null));
      prilepiNa = { i, x, y, okvir: { x0: x, y0: y, x1: x, y1: y, w: 0, h: 0 } };
      okenceIzbora?.postavi(pogon.naZaslonu(i, prilepiNa.okvir), { prilepi: true });
    },
    obPredmet: (i, p) => urediPredmet(p),
    obDotikGrafa: dotikGrafa,
    nastavitve: () => orodja.nastavitve(),
    obSpremembi: (st) => {
      // spremenjeno prirejanje (a = 5): računi in grafi strani se izračunajo znova
      const podpis = podpisPrirejanj(st.predmeti);
      if ((podpisi.get(st) ?? "[]") !== podpis) pogon?.osveziPredmete(strani.indexOf(st));
      podpisi.set(st, podpis);
      steviloPotez();
      osveziSlicico(st);
      povecava?.osvezi();
      if (!samoBranje) shramba.shraniKasneje(zid, st);
      spremenjena.set(st, Date.now()); // prepis rokopisa šele, ko stran miruje (ideja 15)
    },
    obStrani: (i) => {
      if (prilepiNa && prilepiNa.i !== i) skrijLepljenje();
      oznaciTekoco(i);
    },
    obZgodovini: () => {
      skrijLepljenje();
      orodja.zgodovina(pogon?.lahkoRazveljavi(), pogon?.lahkoPonovi());
    },
    obDvojniDotik: () => orodja.preklopiRadirko(),
    obPokaziPredmete: () => orodja.pokaziEvklida(),
  });
  for (const st of strani) podpisi.set(st, podpisPrirejanj(st.predmeti));
  // Okno za povečavo (funkcija 17): spodaj na platnu; zapis gre v okvir na strani (povecava.js).
  // Lekcija ob zvezku (funkcija 18): levo (na telefonu zgoraj) Evklidova lekcija, desno zvezek (lekcija.js).
  // viden gumb lekcije: v glavi ali (ozek telefon) gumb pripomočkov, ker je gumb v okencu skrit
  const gumbLekcije = () => [koren.querySelector("[data-zv-lekcija]"), koren.querySelector("[data-prip]")].find((g) => g?.offsetParent);
  function preklopiLekcijo(da) {
    const ovoj = koren.querySelector(".zv-platno-ovoj");
    if (da && !lekcija) {
      lekcija = ustvariLekcijo(ovoj, { rich: bogato, esc, t, icon, zacetna: D.odprtaLekcija?.() || null, obZapri: () => (preklopiLekcijo(false), gumbLekcije()?.focus({ preventScroll: true })) });
      katex.then(() => lekcija?.osvezi());
    } else if (!da && lekcija) {
      lekcija.unici();
      lekcija = null;
    }
    ovoj.classList.toggle("zv-z-lekcijo", !!lekcija);
    koren.querySelector("[data-zv-lekcija]")?.setAttribute("aria-pressed", String(!!lekcija));
    orodja?.osvezi();
    return !!lekcija;
  }
  // zapri (gumb v oknu ali stran okvirja izbrisana): fokus z izginulega gumba nazaj na gumb okna (ali pripomočkov)
  function zapriPovecavo() {
    const vOknu = !document.activeElement || document.activeElement === document.body || povecava?.el.contains(document.activeElement);
    preklopiPovecavo(false);
    orodja.osvezi();
    if (!vOknu) return;
    const g = koren.querySelector("[data-povecava]");
    (g?.offsetParent ? g : koren.querySelector("[data-prip]"))?.focus({ preventScroll: true });
  }
  function preklopiPovecavo(da) {
    if (da && !povecava && !samoBranje) {
      povecava = ustvariPovecavo(koren.querySelector(".zv-platno-ovoj"), { pogon, strani, nastavitve: () => orodja.nastavitve(), t, esc, icon, obZapri: zapriPovecavo, obSporocilo: (m) => D.toast(m) });
      orodja.nastaviOrodje("pero");
    } else if (!da && povecava) {
      povecava.unici();
      povecava = null;
    }
    return !!povecava;
  }
  if (!samoBranje) okenceIzbora = ustvariOkenceIzbora(platno, { t, esc, icon, obIzberi: (namen) => izberi(namen), obUredi: urediIzbor, obOznaci: oznaci, obPovezi: povezi });
  // izklop (funkcija 5): brez »Izračunaj« ob izboru (branje bi bilo zaman); graf, tabela, skica ostanejo
  if (nacinRezultata === "izklop") platno.querySelectorAll('.zv-izbor-okence [data-namen="racun"]').forEach((b) => (b.hidden = true));

  // Urejanje izbora z lasom (funkcija 1 iz seznama 50): barva, kopiraj, izreži, izbriši, prilepi. Premik in povečava
  // gresta z vlekom na strani (stran.js). Vse gre v zgodovino (Razveljavi, Ponovi).
  function urediIzbor(dejanje, barva = null) {
    if (samoBranje) return;
    if (dejanje === "prilepi") {
      const na = prilepiNa ?? { i: pogon.tekoca, x: null, y: null };
      prilepiNa = null;
      okenceIzbora?.postavi(null);
      const st = strani[na.i];
      if (!st) return;
      if (st.poteze.length + pogon.steviloOdlozisca() > MAX_POTEZ) return D.toast(t("zv.sel.full"));
      if (pogon.prilepi(na.i, na.x, na.y)) fokusUredi();
      return;
    }
    if (!pogon.izbor) return;
    if (dejanje === "barva" && barva) (pogon.izborPobarvaj(barva), fokusUredi(`[data-barva-izbora="${barva}"]`));
    else if (dejanje === "zapolni") {
      // polnilo (funkcija 21): le sklenjeni ravni liki (zadrži za ravno); drugače namig, kako lik narediti
      if (pogon.izborZapolni()) fokusUredi('[data-uredi="zapolni"]');
      else D.toast(t("zv.sel.fillNone"));
    }
    else if (dejanje === "diagram") {
      // uredi diagram (ideja 43): skica postane ravne oblike, puščice pripete na like; Razveljavi vrne skico
      const n = pogon.izborDiagram();
      if (n > 0) {
        D.toast(t("zv.sel.diagramDone"));
        if (pogon.izbor) fokusUredi('[data-uredi="diagram"]');
        else koren.querySelector('[data-orodje="laso"]')?.focus();
      } else D.toast(t(n < 0 ? "zv.sel.diagramTidy" : "zv.sel.diagramNone"));
    }
    else if (dejanje === "element") shraniKotElement().catch((err) => D.toast(napakaBesedilo(err)));
    else if (dejanje === "kopiraj") {
      pogon.izborKopiraj();
      D.toast(t("zv.sel.copied"));
    } else if (dejanje === "izrezi" || dejanje === "izbrisi") {
      const vOkencu = platno.querySelector(".zv-izbor-okence")?.contains(document.activeElement);
      if (dejanje === "izrezi") pogon.izborKopiraj();
      pogon.izborIzbrisi();
      // okence se skrije: fokus na laso (tipkovnica ne izgubi mesta)
      if (vOkencu) koren.querySelector('[data-orodje="laso"]')?.focus();
    }
  }
  // Oznaka zapisa (funkcija 23): značka nad izborom; ista oznaka na istem mestu se ne podvoji.
  let merilo = null; // širina besedila značke (700 12px, kot v zvezek.css)
  const sirinaBesedila = (ime) => {
    merilo ||= document.createElement("canvas").getContext("2d");
    merilo.font = "700 12px system-ui, sans-serif";
    return sirinaZnacke(ime, (s) => merilo.measureText(s).width);
  };
  const sirinaOznake = (v) => sirinaBesedila(imeOznake(v, t));
  // Ovire za značko: poteze in Evklidovi zapisi na strani (račun in korak ocenjeno po dolžini zapisa)
  function ovireNaStrani(stran) {
    const out = [];
    for (const s of stran.poteze) {
      const b = s.okvir;
      if (b) out.push({ x0: b.x0 - 2, y0: b.y0 - 2, x1: b.x1 + 2, y1: b.y1 + 2 });
    }
    for (const p of stran.predmeti || []) {
      if (p.vrsta === "oznaka") out.push({ x0: p.x, y0: p.y - p.v / 2, x1: p.x + sirinaOznake(p.vnos), y1: p.y + p.v / 2 });
      else if (p.vrsta === "povezava") out.push({ x0: p.x, y0: p.y - p.v / 2, x1: p.x + Math.min(MAX_W_POVEZAVE, sirinaBesedila(imePovezave(p, strani, { t }))), y1: p.y + p.v / 2 });
      else if (Number.isFinite(p.w) && Number.isFinite(p.h)) out.push({ x0: p.x, y0: p.y, x1: p.x + p.w, y1: p.y + p.h });
      else if (Number.isFinite(p.v)) out.push({ x0: p.x, y0: p.y - p.v, x1: p.x + Math.max(60, String(p.vnos).length * p.v * 0.6), y1: p.y + p.v });
    }
    return out;
  }
  function oznaci(oz) {
    const iz = pogon.izbor;
    if (samoBranje || !iz || !jeOznaka(oz)) return;
    const stran = strani[iz.i];
    if (!stran) return;
    const vOkencu = platno.querySelector(".zv-izbor-okence")?.contains(document.activeElement);
    pogon.pocistiIzbor();
    if (vOkencu) koren.querySelector('[data-orodje="laso"]')?.focus();
    const ob = [iz.okvir.x0, iz.okvir.y0, iz.okvir.x1, iz.okvir.y1].map((n) => Math.round(n * 10) / 10);
    if (stran.predmeti.some((p) => p.vrsta === "oznaka" && p.vnos === oz && p.ob?.every((v, k) => Math.abs(v - ob[k]) < 12))) return D.toast(t("zv.tag.already", { ime: imeOznake(oz, t) }));
    if (stran.predmeti.length >= MAX_PREDMETOV) return D.toast(t("zv.err.predmeti"));
    // značka na prosto mesto ob izboru (ne čez zapis nad njim ali čez druge značke)
    const mesto = mestoOznake(iz.okvir, { w: sirinaOznake(oz), ovire: ovireNaStrani(stran), sirina: mereStrani(stran)[0], visina: mereStrani(stran)[1] });
    pogon.dodajPredmet(iz.i, { vrsta: "oznaka", id: noviId(), vnos: oz, c: comma ? 1 : 0, ...mesto });
    D.toast(t("zv.tag.done", { ime: imeOznake(oz, t) }));
  }
  // Povezava (funkcija 24): izbor dobi značko, ki skoči na izbrano stran zvezka ali odpre lekcijo
  async function povezi() {
    const iz = pogon.izbor;
    if (samoBranje || !iz) return;
    const stran = strani[iz.i];
    if (!stran) return;
    if (stran.predmeti.length >= MAX_PREDMETOV) return D.toast(t("zv.err.predmeti"));
    // izbor ostane, dokler učenec ne izbere cilja (Zapri ga pusti za drugo dejanje)
    let izbran = null;
    let cakam = 0;
    await okence(htmlPovezovanja(strani, iz.i, { esc, t, icon }), {
      t,
      esc,
      potrdi: t("zv.close"),
      brezPreklica: true,
      razred: "zv-okence-povezava",
      ob: (d) => {
        const vnos = d.querySelector("input[name=lq]");
        const zadetki = d.querySelector(".zv-pov-lekcije");
        let st = 0;
        const isci = async () => {
          clearTimeout(cakam);
          const q = vnos.value.trim();
          const moj = ++st;
          if (q.length < 2) return void (zadetki.innerHTML = "");
          let r = null;
          try {
            const res = await fetch(`/api/textbook/search?q=${encodeURIComponent(q)}`);
            r = await jsonAliNic(res, null);
          } catch {}
          if (moj === st && d.isConnected) zadetki.innerHTML = htmlLekcijZaPovezavo(r, { esc, t, icon });
        };
        vnos.addEventListener("input", () => {
          clearTimeout(cakam);
          cakam = setTimeout(isci, 250);
        });
        vnos.addEventListener("keydown", (e) => {
          if (e.key === "Enter" && !e.isComposing) (e.preventDefault(), isci());
        });
        d.addEventListener("click", (e) => {
          const b = e.target.closest("[data-zv-cilj]");
          if (!b || !jeCilj(b.dataset.zvCilj)) return;
          izbran = { cilj: b.dataset.zvCilj, ime: b.dataset.zvIme || "" };
          d.close();
        });
      },
    });
    clearTimeout(cakam);
    const i = strani.indexOf(stran);
    if (!izbran || i < 0) return;
    if (pogon.izbor === iz) {
      pogon.pocistiIzbor();
      koren.querySelector('[data-orodje="laso"]')?.focus();
    }
    const ob = [iz.okvir.x0, iz.okvir.y0, iz.okvir.x1, iz.okvir.y1].map((n) => Math.round(n * 10) / 10);
    if (stran.predmeti.some((p) => p.vrsta === "povezava" && p.cilj === izbran.cilj && p.ob?.every((v, k) => Math.abs(v - ob[k]) < 12))) return D.toast(t("zv.link.already"));
    if (stran.predmeti.length >= MAX_PREDMETOV) return D.toast(t("zv.err.predmeti"));
    const p = { vrsta: "povezava", id: noviId(), vnos: izbran.ime.replace(/[\u0000-\u001f\u007f]/g, " ").trim().slice(0, MAX_VNOS) || "→", c: comma ? 1 : 0, cilj: izbran.cilj };
    const mesto = mestoOznake(iz.okvir, { w: Math.min(MAX_W_POVEZAVE, sirinaBesedila(imePovezave(p, strani, { t }))), ovire: ovireNaStrani(stran), sirina: mereStrani(stran)[0], visina: mereStrani(stran)[1] });
    pogon.dodajPredmet(i, { ...p, ...mesto });
    D.toast(t("zv.link.done"));
  }
  function sledi(p) {
    const v = vrstaCilja(p.cilj);
    if (v === "stran") {
      const i = strani.findIndex((st) => String(st.id) === idCilja(p.cilj));
      if (i < 0) return D.toast(t("zv.link.goneToast"));
      const sTipkovnico = !document.activeElement || document.activeElement === document.body || document.activeElement.closest?.("[data-zv-povezava]");
      pogon.pojdiNaStran(i);
      // tipkovnica: fokus na sličico ciljne strani (značka z izvorne strani lahko izgine iz pogleda)
      if (sTipkovnico) koren.querySelector(`.zv-slicica[data-i="${i}"]`)?.focus({ preventScroll: true });
      return;
    }
    if (v === "lekcija") {
      preklopiLekcijo(true);
      lekcija?.odpri(idCilja(p.cilj)).then((r) => r === "ni" && D.toast(t("zv.link.lessonGone")));
    }
  }
  // Fokus ostane v okencu izbora (po barvi ali lepljenju se okence postavi znova).
  const fokusUredi = (sel = '[data-uredi="kopiraj"]') => {
    if (platno.contains(document.activeElement) || document.activeElement === document.body) platno.querySelector(`.zv-izbor-okence ${sel}`)?.focus({ preventScroll: true });
  };
  izrisiSlicice();
  steviloPotez();

  // Laso → »Izračunaj« ali »Nariši graf«: slika izbora gre na branje, plošča pokaže popravljiv prepis; potrjen prepis
  // postane živ predmet ob zapisu (rezultat desno ali pod njim, graf pod njim).
  async function izberi(namen) {
    const iz = pogon.izbor;
    pogon.pocistiIzbor();
    if (!namen || !iz || !plosca) return;
    const stran = strani[iz.i]; // med branjem se lahko strani premaknejo (nova stran, spor): predmet gre na to stran
    if (!zmoreIzbor(iz.poteze).length) return;
    if ((namen === "vprasaj" || namen === "namig" || namen === "latex") && polaTece()) return D.toast(t("zv.exam.noHelp")); // kot na izpitu
    if (namen === "vprasaj") return vprasaj(iz, stran); // na stran ne doda ničesar: meja predmetov ne velja
    if (namen !== "latex" && stran.predmeti.length >= MAX_PREDMETOV) return D.toast(t("zv.err.predmeti")); // kopiranje ne doda predmeta
    const sid = D.getStudent()?.id;
    if (!sid) return;
    const beri = (image) =>
      preberi(sid, image, { comma }).then(
        (r) => (currentLang() === "sl" || r.text ? r : { ...r, message: t("zv.readFail") }),
        (e) => {
          throw new Error(e?.mreza ? t("off.noConnection") : currentLang() === "sl" && e?.message ? e.message : t("zv.readFail"));
        },
      );
    if (namen === "korak") return preveriKorak(iz, stran, beri);
    if (namen === "namig") return dajNamig(iz, stran, sid);
    const image = slikaIzbora(iz.poteze);
    if (!image) return;
    const berem = beri(image);
    // spremenljivke na mestu, kamor pride zapis (desno od izbora, v njegovi vrstici)
    const vars = await spremenljivkeNa(stran.predmeti, { x: iz.okvir.x1 + 12, y: (iz.okvir.y0 + iz.okvir.y1) / 2, v: visinaPisave(iz.okvir.h) }).catch(() => ({}));
    // pretvori v tiskano (funkcija 31) le, ko je na strani še prostor za predmet
    const { dejanje, vnos, rad, izracun } = await plosca.odpri({ namen, berem, vars, rezultat: nacinRezultata, tisk: stran.predmeti.length < MAX_PREDMETOV });
    const i = strani.indexOf(stran);
    if (!dejanje || !vnos || i < 0) return;
    // med branjem se je stran lahko napolnila (Kopiraj zapis pa predmeta nikoli ne doda)
    if (stran.predmeti.length >= MAX_PREDMETOV) return D.toast(t("zv.err.predmeti"));
    const ok = iz.okvir;
    const st = stolpecStrani(ok, stran); // del strani (naloge | stranski računi), v katerem ostane Evklidov zapis
    const osnova = { id: noviId(), vnos, c: comma ? 1 : 0, ...(rad ? { k: 1 } : {}) };
    if (dejanje === "tisk") return natisniZapis(iz, i, osnova);
    if (dejanje === "racun" && nacinRezultata === "izklop") return;
    if (dejanje === "skica") return preveriSkico(iz, stran, sid, { vnos, rad, vars });
    if (dejanje === "tabela") {
      const tab = await novaTabela(ok, stran, st, { vnos, rad, vars });
      if (tab) pogon.dodajPredmet(i, { vrsta: "tabela", ...osnova, ...tab });
      else D.toast(t("zv.table.none"));
    } else if (dejanje === "graf") {
      // graf ostane v delu strani, kjer je zapis; v ožjem stolpcu (stranski računi) je manjši, na celih kvadratkih
      const { w, h } = velikostGrafa(st);
      const m = grafNaKaro(mestoGrafa(ok, { w, h, W: st.x1, H: st.H, x0: st.x0 }), stran.predloga, { W: st.x1, H: st.H, x0: st.x0 });
      // parametri grafa (y = a·x²): drsnik na grafu, začetna vrednost iz predogleda
      pogon.dodajPredmet(i, { vrsta: "graf", ...osnova, ...m, ...(izracun?.parametri ? { par: izracun.parametri } : {}) });
    } else {
      // velikost po višini ene vrstice učenčevega zapisa (sistem v dveh vrsticah ne da dvojne velikosti)
      const hv = visinaVrstice(iz.poteze) || ok.h;
      const v0 = visinaPisave(hv);
      let v = v0;
      const prostor = st.x1 - st.x0 - 24;
      // karo: vsak znak v svoj kvadratek (evklid.js celiceIzTex), širina je natančna. Visok n kvadratkov kot
      // učenčeva vrstica: znaki enako visoki kot učenčevi (vrstica do 1,25 kvadratka en, do 2,1 dva, sicer trije;
      // števke so pri n = 1, 2, 3 visoke ≈ 0,85, 1,3, 2,2 kvadratka). Dolg rezultat se prelomi v vrstice stolpca
      // (izrisiRacun); manjši je le, ko že en del (x₁ = …) ne gre v stolpec.
      const celice = vrstaPapirja(stran.predloga) === "karo" && izracun?.rez ? celiceIzTex(izracun.rez) : null;
      let sirina = 0;
      if (celice) {
        let n = hv < 1.25 * KARO ? 1 : hv < 2.1 * KARO ? 2 : 3;
        // ulomek pri treh kvadratkih bi bil čez šest; pri dveh je v eni vrstici (mereCelic pol), kot pišemo
        if (n === 3 && imaUlomek(celice)) n = 2;
        const del = (n) => najdaljsiDel(celice, mereCelic(n).ozko) * mereCelic(n).cw;
        while (n > 1 && del(n) > prostor) n--;
        if (del(n) <= prostor) {
          v = n * 0.8 * KARO;
          const cela = sirinaCelic(celice, mereCelic(n).ozko) * mereCelic(n).cw;
          // desno od zapisa, ko gre tja vsaj najdaljši del (preostanek se prelomi v vrstice pod njim)
          // na celih kvadratkih in en kvadratek manj, da rezultatNaCrto ne zamakne rezultata v zapis
          const desno = Math.floor((st.x1 - 24 - ok.x1) / KARO) * KARO - KARO;
          sirina = cela <= desno ? cela : del(n) <= desno ? desno : Math.min(prostor, cela);
        }
      }
      if (!sirina) {
        // v vrstici predloge kot učenčev zapis (karo: cele kvadratke, črte: na črti); velikost pisave določi predloga
        const fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
        // širina rezultata pred izrisom ni znana: ocena iz zapisa rezultata (pozneje se ne premakne, da ne skače);
        // pisava roke je 1,32-krat večja (zvezek.css): ≈ 0,66 velikosti na znak
        const znakov = String(izracun?.rez || vnos).replace(/\\[a-z]+|[{}^_]/gi, "").length;
        sirina = Math.min(prostor, fs * 0.66 * Math.max(3, znakov));
      }
      const m = mestoRezultata(ok, sirina, { W: st.x1, H: st.H, x0: st.x0, vrstica: hv });
      // črta kara iz učenčevega zapisa (v0); nižji kvadratki za dolg rezultat spremenijo le velikost
      const r = rezultatNaCrto({ x: m.x, y: m.y, v: v0 }, stran.predloga, { sirina, W: st.x1, H: st.H, x0: st.x0 });
      const fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
      if (fs !== r.v) Object.assign(r, { y: r.y + 0.32 * (r.v - fs), v: fs });
      pogon.dodajPredmet(i, { vrsta: "racun", ...osnova, ...r, ...(nacinRezultata === "predlagaj" ? { sk: 1 } : {}) });
    }
    orodja.nastaviOrodje("pero");
  }
  // Pretvori (funkcija 31): rokopis (poteze peresa izbora) zamenja natisnjen zapis na istem mestu, v barvi črnila, ki
  // ga ima največ potez, velik kot vrstica rokopisa. Več vrstic (prepis »a; b«, toliko delov kot vrstic rokopisa) ostane
  // v več vrsticah, vsaka na svojem mestu (ne kot sistem v zavitem oklepaju). Razveljavi vrne rokopis.
  // Poteze, ki jih med branjem ni več ali so spremenjene (premik, barva, radirka, druga naprava), ostanejo: če ni
  // nobene, se ne zgodi nič (zapis bi bil čez spremenjen rokopis).
  let tiskPovedano = false;
  function natisniZapis(iz, i, osnova) {
    const st = strani[i];
    const peresa = iz.poteze.filter((s) => s.o === "pero" && st?.poteze.includes(s));
    if (!peresa.length) return void D.toast(t("zv.typeset.changed"));
    if (st.predmeti.length >= MAX_PREDMETOV) return void D.toast(t("zv.err.predmeti"));
    const stetje = new Map();
    for (const s of peresa) stetje.set(s.b, (stetje.get(s.b) || 0) + 1);
    const b = [...stetje].sort((a, c) => c[1] - a[1]).map(([b]) => b).find(pravaBarvaTiska) || "modra";
    const z1 = (v) => Math.round(v * 10) / 10;
    // velikost: ena vrstica rokopisa (visinaVrstice); ulomek z razmikom okoli črte vsaj pol višine vrstice
    const zapis = (poteze, vnos, id) => {
      const ok = okvirIzbora(poteze);
      const v = Math.round(Math.max(14, Math.min(120, Math.max((visinaVrstice(poteze) || ok.h) * 0.9, ok.h / 2))));
      return { vrsta: "tisk", ...osnova, id, vnos, x: z1(ok.x0), y: z1((ok.y0 + ok.y1) / 2), v, b };
    };
    const deli = osnova.vnos.split(";").map((d) => d.trim()).filter(Boolean);
    const vrstice = deli.length > 1 ? vrsticeIzbora(peresa) : [];
    const ps = deli.length > 1 && vrstice.length === deli.length && st.predmeti.length + deli.length <= MAX_PREDMETOV ? deli.map((d, k) => zapis(vrstice[k], d, k ? noviId() : osnova.id)) : [zapis(peresa, osnova.vnos, osnova.id)];
    pogon.zamenjajPotezeSPredmetom(i, peresa, ps);
    steviloPotez();
    orodja.nastaviOrodje("pero");
    // fokus na pero (plošča in okence izbora sta zaprta, pero je spet izbrano); sporočilo enkrat (prvič obvestilo, sicer le bralnik zaslona)
    koren.querySelector('[data-orodje="pero"]')?.focus({ preventScroll: true });
    if (!tiskPovedano) (tiskPovedano = true), D.toast(t("zv.typeset.done"));
    else if (zivoEl) zivoEl.textContent = t("zv.typeset.done");
  }
  // Tabela vrednosti (ideja 8, j 3. 12. 2026): pod zapisom, na kvadratkih, v delu strani zapisa; x iz okna, ki bi ga
  // izbral graf (lepi koraki okoli ničel in temena), y izračuna kalkulator. Vrne { x, y, w, h, xs, s0 } ali null.
  async function novaTabela(ok, stran, st, { vnos, rad, vars, c = comma ? 1 : 0 }) {
    const vr = await tabelaVrednosti(vnos, { comma: c !== 0, rad, vars }).catch(() => null);
    if (!vr) return null;
    const m = await mereTabeleNaStrani(vr, { predloga: stran.predloga, sirina: st.x1 - st.x0 - 24, c });
    const mesto = grafNaKaro(mestoGrafa(ok, { w: m.w, h: m.h, W: st.x1, H: st.H, x0: st.x0 }), stran.predloga, { W: st.x1, H: st.H, x0: st.x0 });
    return { ...mesto, xs: m.xs, s0: m.s0 };
  }
  // »Preveri korak« (ideja 1) in »Preveri izpeljavo« (ideja 2): izbor sta dve ali več vrstic; vse se preberejo, učenec
  // jih lahko popravi, Evklid zapiše kljukico ali križec desno od vsake vrstice, ki je zanesljivo presojen korak iz
  // prejšnje (evklid.js presodiKorak; brez sodbe ostane vrstica brez oznake).
  async function preveriKorak(iz, stran, beri) {
    const vrstice = vrsticeIzbora(iz.poteze.filter((s) => s.o === "pero"));
    if (vrstice.length < 2) return D.toast(t("zv.step.twoLines"));
    if (vrstice.length > MAX_VRSTIC_IZPELJAVE) return D.toast(t("zv.step.tooMany"));
    const slike = vrstice.map((v) => slikaIzbora(v));
    if (slike.some((s) => !s)) return;
    const { dejanje, vrstice: besedila, rad, sodbe } = await plosca.odpriKorak({ berem: slike.map(beri) });
    const i = strani.indexOf(stran);
    if (dejanje !== "korak" || i < 0) return;
    const novi = [];
    let izpuscene = 0;
    let poln = false;
    const zOceno = []; // vrstice, ki so dobile oceno (le iz teh nastanejo kartice)
    for (let k = 1; k < vrstice.length; k++) {
      const sodba = sodbe?.[k - 1];
      if (!sodba || !besedila[k - 1] || !besedila[k]) continue;
      if (stran.predmeti.length + novi.length >= MAX_PREDMETOV) {
        poln = true;
        continue;
      }
      const m = mestoOcene(okvirIzbora(vrstice[k]), stran, sodba, { zadnja: k === vrstice.length - 1 });
      if (!m) {
        izpuscene++;
        continue;
      }
      zOceno.push(k);
      novi.push({ vrsta: "korak", id: noviId(), vnos: besedila[k], pred: besedila[k - 1], c: comma ? 1 : 0, ...(rad ? { k: 1 } : {}), ...m });
    }
    pogon.dodajPredmete(i, novi);
    if (poln) D.toast(t("zv.err.predmeti"));
    else if (izpuscene) D.toast(t("zv.step.noRoom"));
    orodja.nastaviOrodje("pero");
    karticeIzNapak(besedila, sodbe, zOceno, { tiho: poln || izpuscene > 0 });
  }
  // Kartice iz napak (ideja 19): vsak korak, ki ga Evklid na strani označi kot napačen (narobe ali izgubljena rešitev;
  // »dodatne« je dovoljen korak s kljukico), gre v ponavljanje (kartice, vir »zvezek«, sklop »Zvezek« brez imena zvezka, ker topic ni šifriran); isti korak
  // drugič ne (strežnik zavrne dvojnik). Razveljavitev ocene kartice ne izbriše (učenec jo lahko izbriše med karticami).
  // Brez povezave se kartica ne zapiše (ocena na strani ostane).
  const NAPAKE = new Set(["narobe", "izgubljene"]);
  // zapis kalkulatorja kot koda (* _ ^ niso markdown, $ ni formula), vrstica do 110 znakov (sprednja stran do 300)
  const koda = (x) => {
    const s = String(x).replace(/`/g, "'").replace(/\$/g, "＄").replace(/\\\(/g, "(");
    return `\`${s.length > 110 ? `${s.slice(0, 109)}…` : s}\``;
  };
  async function karticeIzNapak(besedila, sodbe, vrstice, { tiho = false } = {}) {
    let dodane = 0;
    for (const k of vrstice) {
      const sodba = sodbe?.[k - 1];
      if (!NAPAKE.has(sodba) || !besedila[k - 1] || !besedila[k]) continue;
      try {
        const res = await fetch(`/api/students/${encodeURIComponent(D.getStudent()?.id)}/flashcards`, {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ source: "zvezek", topic: t("zv.title"), front: t("zv.card.front", { pred: koda(besedila[k - 1]), vnos: koda(besedila[k]) }), back: `${t(`zv.step.${sodba}`)} ${t("zv.card.back")}` }),
        });
        if (res.status === 201) dodane++;
      } catch {}
    }
    // opozorilo o prostoru (prej) ostane vidno
    if (dodane && !tiho && koren.isConnected) D.toast(t("zv.card.added"));
  }
  // »Vprašaj inštruktorja« (funkcija 10): izrez obkroženega zapisa gre kot slika v klepet z vpisanim začetkom
  // vprašanja; pošlje ga učenec sam (šteje v običajno mejo Inštruktorja, nič dodatnega). Namig da le kratko smer na
  // strani, tu je pravi pogovor. »Nazaj na: …« v klepetu vrne na isto stran zvezka.
  function vprasaj(iz, stran) {
    if (!D.askTutor) return;
    const image = slikaIzbora(iz.poteze.filter((s) => s.o === "pero"), { mreza: vrstaPapirja(stran.predloga) === "karo" ? KARO : 0 });
    if (!image) return;
    const cilj = { ucenec: D.getStudent()?.id, zid, sid: stran.id };
    pogon.pocistiIzbor?.();
    D.askTutor({ text: t("zv.ask.text"), image, oznaka: data.zvezek.naslov, vrni: () => (vrniNa = cilj) });
  }
  // »Namig v robu« (ideja 3, kartica j »Haiku, vsem v limitu«): slika obkroženega zapisa → en kratek namig (strežnik,
  // Haiku), Evklid ga z zeleno pripiše desno od zapisa (rob) ali pod njim. Ni rešitev, le smer naslednjega koraka.
  async function dajNamig(iz, stran, sid) {
    const image = slikaIzbora(iz.poteze.filter((s) => s.o === "pero"));
    if (!image) return;
    D.toast(t("zv.hint.wait"));
    let r;
    try {
      // jezik, v katerem vmesnik res teče (sr → hr, fr → en), kot nizi Zvezka
      r = await zahtevajNamig(sid, image, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl" });
    } catch (e) {
      return D.toast(e?.mreza ? t("off.noConnection") : e?.code === "prevec" ? t("zv.hint.tooMany") : currentLang() === "sl" && e?.message ? e.message : t("zv.hint.off"));
    }
    if (!r.namig) return D.toast(t(r.code === "mock" ? "zv.hint.off" : "zv.hint.none"));
    const i = strani.indexOf(stran);
    if (i < 0 || stran.predmeti.length >= MAX_PREDMETOV) return;
    pogon.dodajPredmet(i, { vrsta: "namig", id: noviId(), vnos: r.namig, c: comma ? 1 : 0, ...mestoNamiga(iz.okvir, stran, r.namig) });
  }
  // Preveri mojo skico (ideja 9, j 3. 12. 2026): učenec obkroži skico grafa z zapisom funkcije; Evklid prebere funkcijo
  // (učenec jo potrdi), kalkulator izračuna lastnosti pravega grafa (ničle, teme …), model presodi, ali se skica ujema.
  // Ocena gre v rob kot namig (✓ ali ✗ in en stavek).
  // Slika ima svetle kvadratke zvezka (merilo skice brez številk na oseh); prepis bere sliko brez njih.
  async function preveriSkico(iz, stran, sid, { vnos, rad, vars }) {
    const lastnosti = await lastnostiGrafa(vnos, { rad, vars }).catch(() => null);
    if (!lastnosti) return D.toast(t("zv.sketch.none"));
    const slika = slikaIzbora(iz.poteze, { mreza: vrstaPapirja(stran.predloga) === "karo" ? KARO : 0 });
    if (!slika) return;
    D.toast(t("zv.sketch.wait"));
    let r;
    try {
      r = await zahtevajSkico(sid, slika, { jezik: uiChain(currentLang()).find((c) => LIVE_UI_LANGUAGES.includes(c)) || "sl", vnos, lastnosti });
    } catch (e) {
      return D.toast(e?.mreza ? t("off.noConnection") : e?.code === "prevec" ? t("zv.sketch.tooMany") : t("zv.sketch.off"));
    }
    if (!r.ocena) return D.toast(t(r.code === "mock" ? "zv.sketch.off" : "zv.sketch.none"));
    const i = strani.indexOf(stran);
    if (i < 0 || stran.predmeti.length >= MAX_PREDMETOV) return;
    const besedilo = `${r.ocena === "prav" ? "✓" : "✗"} ${r.opis}`;
    pogon.dodajPredmet(i, { vrsta: "namig", id: noviId(), vnos: besedilo, c: comma ? 1 : 0, ...mestoNamiga(iz.okvir, stran, besedilo) });
    orodja.nastaviOrodje("pero");
  }
  // Kam gre namig: desno od zapisa, ko je tam vsaj 160 točk prostora (učiteljev rob), sicer pod zapisom (ali nad njim);
  // v vrsticah predloge, v delu strani, kjer je zapis.
  function mestoNamiga(ok, stran, besedilo) {
    const st = stolpecStrani(ok, stran);
    const korak = vrstaPapirja(stran.predloga) === "karo" ? KARO : vrstaPapirja(stran.predloga) === "crte" ? CRTE : 0;
    const v = vrstaPapirja(stran.predloga) === "karo" ? Math.round(KARO * 0.9) : vrstaPapirja(stran.predloga) === "crte" ? Math.round(0.7 * CRTE) : 18;
    const lh = korak || Math.round(v * 1.25);
    const naMrezo = (x) => (vrstaPapirja(stran.predloga) === "karo" ? Math.ceil(x / KARO) * KARO : x);
    const xd = naMrezo(ok.x1 + 12);
    const desno = st.x1 - 12 - xd;
    // pisava roke ≈ 0,5 velikosti na znak
    const visina = (w) => Math.ceil((besedilo.length * 0.5 * v) / Math.max(40, w - v)) * lh + 4;
    let x, y, w;
    if (desno >= 160) {
      w = Math.min(desno, 300);
      x = xd;
      y = ok.y0;
    } else {
      w = Math.min(st.x1 - st.x0 - 24, 340);
      ({ x, y } = mestoGrafa(ok, { w, h: visina(w), W: st.x1, H: st.H, x0: st.x0 }));
      x = Math.max(naMrezo(x), naMrezo(st.x0 + 12));
    }
    // vrh na črti predloge, ves namig na strani
    if (korak) y = Math.round(y / korak) * korak;
    // ves namig na strani; ob dnu strani vrh na zadnji črti predloge, ki še gre
    const dno = st.H - visina(w);
    if (y > dno) y = korak ? Math.floor(dno / korak) * korak : dno;
    y = Math.max(0, y);
    return { x, y, v, w };
  }
  // Kam gre ocena koraka: desno od vrstice (ok) v njenem delu strani, kot rezultat računa; pod vrstico samo pri zadnji
  // vrstici (pod vmesno je naslednja vrstica izpeljave). Vmesna vrstica brez prostora desno: null (ocena se ne zapiše,
  // da ne pokrije zapisa).
  function mestoOcene(ok, stran, sodba, { zadnja = true } = {}) {
    const st = stolpecStrani(ok, stran);
    // širina: znak (1,4 em) in morebitna opomba (0,85 em), pisava roke ≈ 0,66 velikosti na znak (zvezek.css);
    // znak ne zavija, zato manjša pisava, ko ne gre v prostor
    const opomba = sodba === "dodatne" || sodba === "izgubljene" ? t(`zv.step.mark.${sodba}`) : "";
    const sirinaPri = (fs) => fs * (1.4 * 0.7 + (opomba ? 0.85 * 0.66 * (opomba.length + 1) : 0));
    // vmesna vrstica: le prostor desno od nje (od prve navpične črte kara za njo)
    const xDesno = vrstaPapirja(stran.predloga) === "karo" ? Math.ceil((ok.x1 + 12) / KARO) * KARO : ok.x1 + 12;
    const prostor = zadnja ? st.x1 - st.x0 - 24 : st.x1 - 12 - xDesno;
    let v = visinaPisave(ok.h);
    let fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
    while (sirinaPri(fs) > prostor && v > 14) {
      v = Math.max(14, Math.min(v - 0.8 * KARO, (v * prostor) / Math.max(1, sirinaPri(fs))));
      fs = rezultatNaCrto({ x: 0, y: 0, v }, stran.predloga).v;
    }
    // črte imajo eno velikost pisave: če ocena še vedno ne gre v prostor, manjša pisava na isti osnovnici
    const fs2 = sirinaPri(fs) > prostor ? Math.floor((fs * prostor) / sirinaPri(fs)) : fs;
    if (fs2 < 12) return null;
    const sirina = sirinaPri(fs2);
    let mesto;
    if (zadnja) {
      const opt = { W: st.x1, H: st.H, x0: st.x0, vrstica: ok.h };
      mesto = mestoRezultata(ok, sirina, opt);
      // desno od vrstice samo, ko gre tja tudi poravnano na kvadratek (sicer bi se zamaknil v zapis): drugače pod njo
      if (mesto.x > ok.x1 && xDesno + sirina > st.x1 - 12) mesto = mestoRezultata({ ...ok, x1: st.x1 }, sirina, opt);
    } else mesto = { x: xDesno, y: (ok.y0 + ok.y1) / 2 };
    const m = rezultatNaCrto({ x: mesto.x, y: mesto.y, v }, stran.predloga, { sirina, W: st.x1, H: st.H, x0: st.x0 });
    if (fs2 !== m.v && fs2 < m.v) Object.assign(m, { y: m.y + 0.32 * (m.v - fs2), v: fs2 });
    return m;
  }
  // Dotik predmeta z lasom: prepis se odpre za urejanje (zamenjaj, spremeni v graf ali račun, odstrani).
  async function urediPredmet(p) {
    // skrit rezultat (funkcija 5): dotik ga pokaže (Razveljavi ga spet skrije)
    // V branju (brez pisanja) se pokaže le na tej napravi, do zaprtja zvezka (nič se ne shrani).
    if (p.vrsta === "racun" && p.sk === 1 && samoBranje) {
      if (odkritiVBranju.has(p.id)) return;
      odkritiVBranju.add(p.id);
      return pogon.osveziPredmete(strani.findIndex((st) => st.predmeti?.includes(p)));
    }
    if (p.vrsta === "racun" && p.sk === 1) {
      const { sk, ...pokazan } = p;
      if (zivoEl) zivoEl.textContent = t("zv.result.shown");
      return pogon.zamenjajPredmet(p, pokazan);
    }
    if (p.vrsta === "oznaka") return D.toast(t("zv.tag.remove")); // oznaka zapisa (funkcija 23): zbriše jo radirka
    if (p.vrsta === "povezava") return; // povezava (funkcija 24): dotik gumba ji sledi, zbriše jo radirka
    if (!plosca || p.vrsta === "namig" || p.vrsta === "naloga" || p.vrsta === "foto" || p.vrsta === "vaja") return; // namig se zbriše z radirko (Razveljavi ga vrne)
    if (p.vrsta === "korak") {
      const { dejanje, vrstice: [prej, potem] = [], rad } = await plosca.odpriKorak({ vrstice: [p.pred, p.vnos], obstojec: p, comma: p.c !== 0, rad: p.k === 1 });
      if (dejanje === "odstrani") return pogon.odstraniPredmet(p);
      if (dejanje !== "korak" || (prej === p.pred && potem === p.vnos && rad === (p.k === 1))) return;
      const { k, ...brez } = p;
      return pogon.zamenjajPredmet(p, { ...brez, ...(rad ? { k: 1 } : {}), id: noviId(), pred: prej, vnos: potem });
    }
    // natisnjen zapis (funkcija 31): popravi zapis ali ga odstrani (Razveljavi vrne tudi rokopis)
    if (p.vrsta === "tisk") {
      const { dejanje, vnos, rad } = await plosca.odpri({ namen: "tisk", vnos: p.vnos, obstojec: p, comma: p.c !== 0, rad: p.k === 1 });
      if (dejanje === "odstrani") return pogon.odstraniPredmet(p);
      if (dejanje !== "tisk" || !vnos || (vnos === p.vnos && rad === (p.k === 1))) return;
      const { k, ...brez } = p;
      return pogon.zamenjajPredmet(p, { ...brez, ...(rad ? { k: 1 } : {}), id: noviId(), vnos });
    }
    // Zapis predmeta se bere v svojem decimalnem ločilu (c) in kotih (k), ne v trenutnih nastavitvah naprave.
    const vars = await spremenljivkeNa(strani.find((st) => st.predmeti?.includes(p))?.predmeti, p).catch(() => ({}));
    const { dejanje, vnos, rad, izracun } = await plosca.odpri({ namen: p.vrsta, vnos: p.vnos, obstojec: p, comma: p.c !== 0, rad: p.k === 1, vars, rezultat: nacinRezultata });
    // parametri grafa: nov zapis ima svoje (ista črka obdrži vrednost drsnika)
    const parZa = (stari) => {
      const nov = (dejanje === "graf" || dejanje === "tabela") && izracun?.parametri ? Object.fromEntries(Object.entries(izracun.parametri).map(([l, v]) => [l, Number.isFinite(stari?.[l]) ? stari[l] : v])) : null;
      return nov ? { par: nov } : {};
    };
    if (!dejanje) return;
    if (dejanje === "odstrani") return pogon.odstraniPredmet(p);
    if (!vnos) return;
    // nastavitev zvezka velja tudi ob urejanju (funkcija 5): brez novega rezultata ali skrit
    if (dejanje === "racun" && nacinRezultata === "izklop") return;
    const skrij = dejanje === "racun" && nacinRezultata === "predlagaj" ? { sk: 1 } : {};
    const kot = rad ? { k: 1 } : {};
    // Račun ↔ graf ↔ tabela na istem mestu zapisa.
    const ok = p.vrsta === "graf" || p.vrsta === "tabela" ? { x0: p.x, x1: p.x + 40, y0: p.y - 30, y1: p.y - 12, w: 40, h: 18 } : { x0: p.x, x1: p.x, y0: p.y - p.v / 2, y1: p.y + p.v / 2, w: 0, h: p.v };
    const stran = strani.find((st) => st.predmeti?.includes(p));
    if (dejanje === "tabela") {
      if (p.vrsta === "tabela" && vnos === p.vnos && rad === (p.k === 1)) return;
      // nov zapis: nove vrednosti x in mere (ista črka obdrži vrednost drsnika)
      const tab = stran && (await novaTabela(ok, stran, stolpecStrani(ok, stran), { vnos, rad, vars, c: p.c }));
      if (tab) pogon.zamenjajPredmet(p, { vrsta: "tabela", id: noviId(), vnos, c: p.c, ...kot, ...tab });
      else D.toast(t("zv.table.none"));
      return;
    }
    if (dejanje === p.vrsta) {
      if (vnos !== p.vnos || rad !== (p.k === 1)) {
        // označene točke (oz) veljajo za staro krivuljo: nov zapis jih nima
        const { k, par, oz, ...brez } = p;
        pogon.zamenjajPredmet(p, { ...brez, ...kot, ...skrij, id: noviId(), vnos, ...parZa(par) });
      }
      return;
    }
    const osnova = { id: noviId(), vnos, c: p.c, ...kot };
    const predloga = stran?.predloga;
    // ostane v svojem delu strani (delitev strani), kot ob novem zapisu (izberi)
    const st = stolpecStrani(ok, stran);
    if (dejanje === "graf") {
      const { w, h } = velikostGrafa(st);
      pogon.zamenjajPredmet(p, { vrsta: "graf", ...osnova, ...grafNaKaro(mestoGrafa(ok, { w, h, W: st.x1, H: st.H, x0: st.x0 }), predloga, { W: st.x1, H: st.H, x0: st.x0 }), ...parZa(null) });
    } else pogon.zamenjajPredmet(p, { vrsta: "racun", ...osnova, ...skrij, ...rezultatNaCrto({ x: p.x, y: p.y, v: visinaPisave(40) }, predloga, { W: st.x1, H: st.H, x0: st.x0 }) });
  }

  // Nova stran z dano vsebino za stranjo i (gumb »Nova stran« ali spor različic).
  // format: velikost nove strani (funkcija 30); brez: kot stran i
  async function novaStranZa(i, poteze = [], predmeti = [], predloga = naslednjiPapir(strani[i]?.predloga), format) {
    const za = strani[i];
    const { stran } = await shramba.novaStran(zid, { za: za?.id, predloga, format });
    const st = { ...stranIzStreznika(stran), poteze, predmeti };
    pogon.dodajStran(st, i + 1);
    izrisiSlicice();
    steviloPotez();
    if (poteze.length || predmeti.length) await shramba.shraniZdaj(zid, st);
    return st;
  }
  koren.addEventListener("click", async (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    try {
      if (b.hasAttribute("data-zv-nazaj")) return vrniSe ? vrniSe() : await knjiznica();
      if (b.hasAttribute("data-zv-stanje")) {
        const { s: st, koda } = stanjeZdaj;
        if (st !== "error" && st !== "offline") return;
        // v košu (druga naprava): ponovni poskus ne pomaga, pove le, kako zvezek ali stran vrniti
        const vKosu = koda === "zvezek_v_kosu" || koda === "zvezek_stran_v_kosu";
        const zakaj = st === "offline" ? t("zv.why.offline") : koda === "taken" ? t("zv.why.taken") : vKosu ? t(`zv.err.${koda}`) : [koda && SL[`zv.err.${koda}`] ? t(`zv.err.${koda}`) : "", t("zv.why.error")].filter(Boolean).join(" ");
        if (vKosu) await okence(`<h2>${esc(t("zv.notSaved"))}</h2><p>${esc(zakaj)}</p>`, { t, esc, potrdi: t("zv.close"), brezPreklica: true });
        else if (await okence(`<h2>${esc(t(st === "offline" ? "zv.offline" : "zv.notSaved"))}</h2><p>${esc(zakaj)}</p>`, { t, esc, potrdi: t("zv.retry"), preklici: t("zv.close") })) shramba.poskusiZnova();
        return;
      }
      if (b.classList.contains("zv-slicica")) {
        const i = Number(b.dataset.i);
        if (dolgPritisk) return void (dolgPritisk = false); // klik po dolgem pritisku: možnosti so že odprte
        // dotik sličice tekoče strani, ko je pogled na njenem vrhu, odpre možnosti strani (funkcija 9); sicer skok na vrh
        // (dvojni dotik druge sličice ne odpre možnosti: drugi dotik v 400 ms po skoku se prezre)
        const zdaj = performance.now();
        if (i === pogon.tekoca && zdaj - zadnjiSkok < 400) return;
        if (!samoBranje && i === pogon.tekoca && pogon.naVrhuStrani(i)) return await moznostiStrani(i);
        zadnjiSkok = zdaj;
        return pogon.pojdiNaStran(i);
      }
      if (b.hasAttribute("data-zv-naloga")) return await prilepiNalogo();
      if (b.hasAttribute("data-zv-kazalo")) return await odpriKazalo();
      if (b.hasAttribute("data-zv-lekcija")) return preklopiLekcijo(!lekcija);
      if (b.hasAttribute("data-zv-tisk")) return await izvozi();
      if (b.hasAttribute("data-zv-posnetek")) return await odpriPosnetek();
      if (b.hasAttribute("data-zv-predstavi")) return predstavi();
      if (b.dataset.zvNaStran !== undefined) return pogon.pojdiNaStran(Number(b.dataset.zvNaStran));
      if (b.hasAttribute("data-zv-foto")) return prilepiFoto();
      if (b.hasAttribute("data-zv-nova")) {
        await novaStranZa(pogon.tekoca);
        return pogon.pojdiNaStran(pogon.tekoca + 1);
      }
      if (b.hasAttribute("data-zv-nova-papir")) {
        // nova stran z izbranim papirjem (funkcija 8): privzeto kot na tej strani
        // in velikostjo strani (funkcija 30): privzeto kot ta stran
        const tek = strani[pogon.tekoca]?.predloga || "karo";
        const v = await okence(`<h2>${esc(t("zv.addPage"))}</h2>${izbiraPapirja(tek, { t, esc })}${izbiraFormata(strani[pogon.tekoca]?.format || "a4", { t, esc })}`, {
          t,
          esc,
          potrdi: t("zv.addPage"),
          razred: "zv-nova-stran",
          ob: (d) => (poveziFormat(d), d.querySelector("input[name=predloga]:checked")?.focus()),
        });
        if (!v) return b.focus();
        await novaStranZa(pogon.tekoca, [], [], v.predloga, IMENA_FORMATOV.includes(v.format) ? v.format : undefined);
        return pogon.pojdiNaStran(pogon.tekoca + 1);
      }
      if (b.hasAttribute("data-zv-brisi-stran")) {
        if (brisemStran) return; // drugi dotik med brisanjem
        const i = pogon.tekoca;
        if (strani.length <= 1) return D.toast(t("zv.err.zvezek_zadnja"));
        if (!(await okence(`<p>${esc(t("zv.deletePageAsk", { i: i + 1 }))}</p>`, { t, esc, potrdi: t("zv.delete"), nevarno: true }))) return;
        const id = strani[i].id;
        brisemStran = true;
        try {
          await shramba.izbrisiStran(zid, id);
        } finally {
          brisemStran = false;
        }
        // med čakanjem je lahko učenec dodal stran: odstrani tisto z istim id
        const j = strani.findIndex((x) => x.id === id);
        if (j >= 0) pogon.odstraniStran(j);
        izrisiSlicice();
        steviloPotez();
        D.toast(t("zv.trash.movedPage"));
      }
    } catch (err) {
      c.napaka(err);
    }
  });
  // Tipkovnica (računalnik, tablica s tipkovnico): Ctrl/⌘+Z, Ctrl/⌘+Shift+Z ali Ctrl+Y.
  // Izbor z lasom: Delete ali Backspace izbriše, Ctrl/⌘+C kopira, Ctrl/⌘+X izreže, Ctrl/⌘+V prilepi (na tekočo stran).
  const tipke = (e) => {
    if (samoBranje || e.target.closest?.("input, textarea, dialog, [contenteditable]")) return;
    if ((e.key === "Delete" || e.key === "Backspace") && !e.ctrlKey && !e.metaKey && !e.altKey && pogon.izbor) return void (e.preventDefault(), urediIzbor("izbrisi"));
    if (!(e.ctrlKey || e.metaKey) || e.altKey) return;
    const k = e.key.toLowerCase();
    if (k === "z" && !e.shiftKey) (e.preventDefault(), pogon.razveljavi());
    else if ((k === "z" && e.shiftKey) || k === "y") (e.preventDefault(), pogon.ponovi());
    // označeno besedilo (npr. Evklidov rezultat) se kopira kot v brskalniku
    else if ((k === "c" || k === "x") && (!pogon.izbor || !(getSelection()?.isCollapsed ?? true))) return;
    else if (k === "c") (e.preventDefault(), urediIzbor("kopiraj"));
    else if (k === "x") (e.preventDefault(), urediIzbor("izrezi"));
    else if (k === "v" && pogon.imaOdlozisce()) (e.preventDefault(), urediIzbor("prilepi"));
  };
  document.addEventListener("keydown", tipke);
  const odhod = () => shramba.izprazni();
  const ponujeno = new WeakSet();
  addEventListener("pagehide", odhod);

  urejevalnik = {
    // Stanje v glavi: ikona (na telefonu samo ikona) in kratko besedilo; ob »Ni shranjeno« in »Na napravi« dotik pove
    // razlog in ponudi »Poskusi znova«.
    stanje(s, koda) {
      if (!stanjeEl) return;
      stanjeZdaj = { s, koda };
      const besedilo = t(s === "error" ? "zv.notSaved" : s === "offline" ? "zv.offline" : s === "saving" ? "zv.saving" : "zv.saved");
      stanjeEl.dataset.stanje = s;
      stanjeEl.querySelector(".zv-stanje-ikona").innerHTML = icon(s === "error" ? "info" : s === "offline" ? "wifi-off" : s === "saving" ? "refresh-cw" : "circle-check");
      stanjeEl.querySelector(".zv-stanje-txt").textContent = besedilo;
      stanjeEl.setAttribute("aria-label", besedilo);
      if (zivoEl.textContent !== besedilo) zivoEl.textContent = besedilo;
    },
    // Strežnik ima novejšo različico strani: njegova ostane, učenčeva postane nova stran za njo (obe kopiji).
    // Kopija na napravi se pozabi šele, ko je nova stran ustvarjena in njena vsebina zapisana (strežnik ali naprava).
    async spor(z, st, vsebina) {
      if (z !== zid) return false;
      const i = strani.indexOf(st);
      if (i < 0) return false;
      // kopija brez jezička: jeziček ostane na strežnikovi strani (dva enaka jezička bi zmedla kazalo)
      await novaStranZa(i, vsebina.poteze.map(izZapisa), predmetiIz(vsebina, strani[i]?.format), strani[i]?.predloga); // isti papir kot zapis
      await shramba.pozabiNaNapravi(zid, st.id);
      const sveze = (await shramba.odpri(zid).catch(() => null))?.strani.find((s) => s.id === st.id);
      if (sveze && strani.indexOf(st) >= 0) pogon.zamenjajStran(strani.indexOf(st), stranIzStreznika(sveze));
      izrisiSlicice();
      steviloPotez();
      D.toast(t("zv.conflict"));
      return true;
    },
    // Stran je polna (meja strežnika): ponudi novo stran (enkrat na stran, dokler je zvezek odprt).
    async polno(z, st) {
      if (z !== zid || ponujeno.has(st) || strani.indexOf(st) < 0) return;
      ponujeno.add(st);
      if (!(await okence(`<p>${esc(t("zv.err.zvezek_stran_velika"))}</p>`, { t, esc, potrdi: t("zv.addPage") }))) return;
      try {
        await novaStranZa(strani.indexOf(st));
        pogon.pojdiNaStran(strani.indexOf(st) + 1);
      } catch (e) {
        c.napaka(e);
      }
    },
    async zapri() {
      zapiram = true;
      predstavitev?.konec();
      temaOpazovalec.disconnect();
      lekcija?.unici();
      lekcija = null;
      povecava?.unici();
      povecava = null;
      plosca?.zapri();
      okenceIzbora?.unici();
      document.removeEventListener("keydown", tipke);
      removeEventListener("pagehide", odhod);
      pogon.unici();
      orodja.unici();
      pospraviTisk();
      clearInterval(pregledPrepisov);
      uporabiEpapir(false);
      await shramba.izprazni();
      shramba.pozabiOdprte();
    },
  };
  urejevalnik.stanje("saved");
  // Neshranjeno z naprave gre zdaj na strežnik; spori postanejo nove strani.
  for (const st of strani) if (st.izNaprave) shramba.shraniKasneje(zid, st);
  for (const { st, vsebina } of spori) await urejevalnik.spor(zid, st, vsebina).catch(() => {});
  // vrnitev iz klepeta (funkcija 10): na stran, s katere je bilo vprašanje
  const k = naStran == null ? -1 : strani.findIndex((x) => x.id === naStran);
  if (k > 0) pogon.pojdiNaStran(k);
  koren.querySelector(".zv-naslov").focus({ preventScroll: true });
  // hitri zapisek (funkcija 27): prazna zadnja stran se uporabi, sicer nova na koncu (meja strani: ostane zadnja)
  if (hitri) {
    const zadnja = strani.length - 1;
    const polna = zadnja >= 0 && (strani[zadnja].poteze.length || strani[zadnja].predmeti.length);
    if (hitri === "nova" && (polna || zadnja < 0)) {
      try {
        await novaStranZa(zadnja);
      } catch (e) {
        D.toast(napakaBesedilo(e));
      }
    }
    if (strani.length > 1) pogon.pojdiNaStran(strani.length - 1);
  }
  oznaciPolo();
  if (pola) await napolniPolo(pola);
}
