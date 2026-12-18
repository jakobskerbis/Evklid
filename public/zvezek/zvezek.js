// Zvezek (1. različica, j 1. 12. 2026): samostojen del Evklida, beležnica s pisalom. Modul, besedila in slog se naložijo
// šele ob odprtju (app.js lenModul), samo ko je Zvezek računu odprt (server/zvezek.js, /api/account/status zvezek).
// Na napravi na dotik ali z znanim pisalom se piše; na računalniku je samo ogled.
//   knjiznica.js  seznam zvezkov      stran.js   risalni pogon        oblike.js  ravne oblike, karo, ravnilo
//   orodja.js     vrstica orodij      shramba.js strežnik in vrsta    poteza.js  zapis in obris poteze
//   evklid.js     most do kalkulatorja: branje, račun, graf     laso.js    izbor z lasom
//   prepis.js     okence izbora in plošča s popravljivim prepisom
//   zvezek-*.js   deli urejevalnika (odpriZvezek): bralnik, izbor, pola, predmet, ogled …; stanje dobijo prek ur
import { t as tg, currentLang } from "../i18n.js";
import { locale } from "../i18n-osnova.js";
import { izrisi } from "../mat/izris.js";
import { naloziKnjiznice, createRenderer } from "../rich.js";
import { paperLabel } from "../exam-papers.js";
import { uiChain, LIVE_UI_LANGUAGES } from "../i18n/languages.js";
import { icon } from "../icons.js";
import { zavrzi, jsonAliNic } from "../odgovor.js";
import SL from "./sl.js";
import { izZapisa, mereStrani, imenaFormatov, MAX_POTEZ, mejeVsebine, obsegVsebine, cistOb, obseg, jeNeskoncna, potrebenPf, izreziRokopisa, ROKOPIS_PX } from "./poteza.js";
import { ustvariPogon, narisiSlicico, pisaloZnano, risiStran, nastaviEpapir, jeEpapir, nastaviPapir, jePapirTemen, papirZdaj, BARVE_PAPIRJA } from "./stran.js";
import { ustvariOrodja } from "./orodja.js";
import { ustvariShrambo } from "./shramba.js";
import { prikaziKnjiznico, okence, izbiraPapirja, izbiraFormata, poveziFormat, neskoncnaVklopljena } from "./knjiznica.js";
import { podpisPrirejanj, noviId, predmetIzZapisa, MAX_VNOS, GRAF_W, GRAF_H, MAX_PREDMETOV } from "./evklid.js";
import { stolpec } from "./laso.js";
// stolpec strani (delitev) z višino strani H (funkcija 30: velikost strani); y0 zgornji rob. Neskončna tabla: ves
// obseg (lahko negativno izhodišče), brez stolpcev (načrt neskoncna-tabla-nacrt.md, priloga F).
const stolpecStrani = (ok, stran) => {
  if (jeNeskoncna(stran)) {
    const [X0, Y0, X1, Y1] = obseg(stran);
    return { x0: X0, x1: X1, y0: Y0, H: Y1 };
  }
  const [W, H] = mereStrani(stran);
  return { ...stolpec(ok, stran?.predloga, { W }), H, y0: 0 };
};
import { KARO, nastaviNapisePredlog, naslednjiPapir } from "./oblike.js";
import { ustvariOkenceIzbora, ustvariPloscoPrepisa } from "./prepis.js";
import { cistJezicek, kazalo, BARVE_JEZICKOV } from "./kazalo.js";
import { imePovezave, MAX_W_POVEZAVE, htmlPovezovanja, htmlLekcijZaPovezavo, vrstaCilja, idCilja, jeCilj } from "./povezave.js";
import { mestoOznake, sirinaZnacke, jeOznaka, imeOznake, OZNAKE } from "./oznake.js";
import { pospraviTisk } from "./tisk.js";
import { MIN_POTEZ, potezPeresa } from "./iskanje.js";
import { ustvariPovecavo } from "./povecava.js";
import { ustvariLekcijo } from "./lekcija.js";
import { naloziPolo, kljucNaloge } from "./naloga.js";
import { ustvariIzbire } from "./zvezek-izbire.js";
import { ustvariMoznostiStrani } from "./zvezek-moznosti.js";
import { ustvariBralnikStrani } from "./zvezek-bralnik.js";
import { ustvariPredmete } from "./zvezek-predmet.js";
import { ustvariOgled } from "./zvezek-ogled.js";
import { ustvariPolo } from "./zvezek-pola.js";
import { ustvariDrsnike } from "./zvezek-drsniki.js";
import { ustvariIzbor } from "./zvezek-izbor.js";
import { ustvariKoseZvezka, skupnoStanje, zapriShramboKosov } from "./zvezek-kosi.js";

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
    zapriShramboKosov(); // tabla iz kosov (zvezek-kosi.js): shramba kosov prejšnjega profila
    shramba = ustvariShrambo(sid, {
      obStanju: (s, koda) => urejevalnik?.stanje(...skupnoStanje("cela", s, koda)),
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

// v: vsebina s strežnika ali naprave (neskončna tabla ima v njej obseg ob, predmeti so lahko pri negativnih koordinatah)
const predmetiIz = (v, format) => (Array.isArray(v?.predmeti) ? v.predmeti.map((p) => predmetIzZapisa(p, mejeVsebine(format), obsegVsebine({ format, ob: v.ob }))).filter(Boolean) : []);
// Neskončna tabla v enem zapisu dobi osnovo za pretvorbo v kose (zvezek-kosi.js osnovaPretvorbe): vsebino strežnika,
// kot je bila ob nalaganju (poteze se ne spreminjajo na mestu, zato zadošča kopija seznama; predmeti se lahko, zato
// svoji).
const stranIzStreznika = (s) => {
  const st = { id: s.id, predloga: s.predloga, ...(s.format && s.format !== "a4" ? { format: s.format } : {}), ...(s.format === "neskoncna" ? { ob: obseg({ format: s.format, ob: s.vsebina?.ob }) } : {}), razlicica: s.razlicica, poteze: (s.vsebina?.poteze || []).map(izZapisa), predmeti: predmetiIz(s.vsebina, s.format), ...(cistJezicek(s.vsebina?.jz) ? { jz: cistJezicek(s.vsebina.jz) } : {}), ...(Array.isArray(s.kosi) ? { kosi: 1, kazalo: s.kosi } : {}) };
  if (s.format === "neskoncna" && !st.kosi) Object.defineProperty(st, "osnovaTable", { value: { razlicica: st.razlicica, poteze: st.poteze.slice(), predmeti: predmetiIz(structuredClone({ ob: s.vsebina?.ob, predmeti: s.vsebina?.predmeti }), s.format) }, configurable: true, writable: true });
  return st;
};
const shrambaStrani = () => shramba; // urejevalnik ima svoj ovoj (zvezek-kosi.js)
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
  // Deli urejevalnika so v svojih modulih (zvezek-*.js, razdelitev velikih datotek): stanje urejevalnika dobijo prek ur
  // (getterji in setterji, vedno trenutna vrednost), zato se obnašajo enako kot prej znotraj te funkcije.
  const ur = {
    get bogato() { return bogato; }, get bralnikStrani() { return bralnikStrani; }, get c() { return c; }, get comma() { return comma; },
    get D() { return D; }, get data() { return data; }, get dodajDrsnike() { return dodajDrsnike; }, get esc() { return esc; },
    get fokusUredi() { return fokusUredi; }, get imenaOznak() { return imenaOznak; }, get IZBIRE_PAPIRJA() { return IZBIRE_PAPIRJA; },
    get izbranPapir() { return izbranPapir; }, set izbranPapir(v) { izbranPapir = v; }, get izrisi() { return izrisi; },
    get izrisiSlicice() { return izrisiSlicice; }, get izrisiTex() { return izrisiTex; }, get karticeIzNapak() { return karticeIzNapak; },
    get katex() { return katex; }, get korakPapirja() { return korakPapirja; }, get koren() { return koren; }, get kratkaOznaka() { return kratkaOznaka; },
    get label() { return label; }, get lekcija() { return lekcija; }, get MATEMATIKA_BRALNIKA() { return MATEMATIKA_BRALNIKA; },
    get MAX_BESEDILA_FOTO() { return MAX_BESEDILA_FOTO; }, get multText() { return multText; }, get nacinRezultata() { return nacinRezultata; },
    get naloziKatalog() { return naloziKatalog; }, get naloziPrepise() { return naloziPrepise; }, get napakaBesedilo() { return napakaBesedilo; },
    get napakaBranja() { return napakaBranja; }, get naVrhNoveStrani() { return naVrhNoveStrani; }, get novaStranZa() { return novaStranZa; },
    get oddajPolo() { return oddajPolo; }, get odkritiVBranju() { return odkritiVBranju; }, get okenceIzbora() { return okenceIzbora; },
    get orodja() { return orodja; }, get ozadjeSlicic() { return ozadjeSlicic; }, get oznaciPolo() { return oznaciPolo; },
    get oznakaPole() { return oznakaPole; }, get PAPIR_KEY() { return PAPIR_KEY; }, get platno() { return platno; }, get plosca() { return plosca; },
    get pogon() { return pogon; }, get polaTece() { return polaTece; }, get pomanjsajFoto() { return pomanjsajFoto; },
    get poPrepisu() { return poPrepisu; }, set poPrepisu(v) { poPrepisu = v; }, get povecava() { return povecava; }, get predmetiIz() { return predmetiIz; },
    get predstavitev() { return predstavitev; }, set predstavitev(v) { predstavitev = v; }, get preklopiLekcijo() { return preklopiLekcijo; },
    get prepisDovoljen() { return prepisDovoljen; }, get prepisi() { return prepisi; }, get prepisiNalozeni() { return prepisiNalozeni; },
    get prepisiStran() { return prepisiStran; }, get prepisiVrsto() { return prepisiVrsto; }, get prepisStop() { return prepisStop; },
    get ROB_NALOGE() { return ROB_NALOGE; }, get samoBranje() { return samoBranje; }, get shramba() { return shramba; },
    get skritiZapisi() { return skritiZapisi; }, get skupajPole() { return skupajPole; }, get sledi() { return sledi; }, get slicice() { return slicice; },
    get steviloPotez() { return steviloPotez; }, get stolpecStrani() { return stolpecStrani; }, get strani() { return strani; },
    get stranIzStreznika() { return stranIzStreznika; }, get t() { return t; }, get tockeGrafov() { return tockeGrafov; },
    get uporabiPapir() { return uporabiPapir; }, get urejenePole() { return urejenePole; }, get ustvariPredmet() { return ustvariPredmet; },
    get velikostGrafa() { return velikostGrafa; }, get vMerilu() { return vMerilu; }, get vrniNa() { return vrniNa; }, set vrniNa(v) { vrniNa = v; },
    get zapiram() { return zapiram; }, get zapriPovecavo() { return zapriPovecavo; }, get zavrnjena() { return zavrnjena; }, get zid() { return zid; },
    get zivoEl() { return zivoEl; }, get naDotik() { return naDotik; }, get naloziVse() { return kosi.naloziVse; }, get osveziSlicico() { return osveziSlicico; },
  };
  // tabla iz kosov (zvezek-kosi.js): shranjevanje po kosih in nalaganje po vidnem delu; urejevalnik shranjuje prek ovoja
  const kosi = ustvariKoseZvezka(ur, { cela: shrambaStrani(), studentId: shrambaZa, stanje: (s, koda) => urejevalnik?.stanje(s, koda), polno: (...a) => urejevalnik?.polno(...a), spor: async (...a) => (urejevalnik ? urejevalnik.spor(...a) : false) });
  const shramba = kosi.shramba;
  const { izberiElement, shraniKotElement, izberiPapir, nastavitveZvezka } = ustvariIzbire(ur);
  const { moznostiStrani } = ustvariMoznostiStrani(ur);
  const { bralnikStrani } = ustvariBralnikStrani(ur);
  const { ustvariPredmet, korakPapirja, vMerilu } = ustvariPredmete(ur);
  const { odpriKazalo, predstavi, odpriPosnetek, izvozi } = ustvariOgled(ur);
  const { prilepiNalogo, naVrhNoveStrani, napolniPolo, skupajPole, oddajPolo, prilepiFoto } = ustvariPolo(ur);
  const { dotikGrafa, dodajDrsnike } = ustvariDrsnike(ur);
  const { izberi, urediPredmet } = ustvariIzbor(ur);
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
    // Kopija starejše aplikacije, ki formata strani ne pozna (pf: neskončna tabla 3, tabla 2, druge velikosti 1), je
    // obrezana na A4 meje: ne prepiše strani, ampak gre kot spor na novo stran (ideja 44: stara aplikacija bi sicer
    // obrezala tablo).
    const pozna = (l.vsebina?.pf || 0) >= potrebenPf(st.format, data.strani.find((s) => s.id === st.id)?.kosi);
    if (l.razlicica === st.razlicica && pozna) {
      // neskončna tabla: obseg s kopije (ista različica: kopija je novejša; neveljaven ostane strežnikov)
      if (st.format === "neskoncna" && cistOb(l.vsebina.ob)) st.ob = cistOb(l.vsebina.ob);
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
    // plasti (ideja 49): pomožne črte s svinčnikom skrij ali pokaži; obvestilo pove, koliko jih je in kako se vrnejo
    obSvincnik: (da) => {
      let r = pogon?.skrijSvincnik(da) ?? { skrito: false, n: 0 };
      if (r.skrito && !r.n) r = pogon.skrijSvincnik(false); // ni česa skriti: gumb ne ostane vklopljen
      povecava?.osvezi(); // okno za povečavo pokaže isto kot stran
      D.toast(t(r.skrito ? "zv.pencilHidden" : r.n ? "zv.pencilShown" : "zv.pencilNone", { paleta: t("zv.palette"), svincnik: t("zv.pen.svincnik") }));
      return r.skrito;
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
    // Nastavitve zvezka (j 5. 12. 2026): pisanje s pisalom, s prstom ali samodejno (ideja 18), le na napravi na dotik
    // (miška na računalniku tega ne potrebuje); stikalo neskončne table (načrt neskoncna-tabla-nacrt.md) na vsaki
    // napravi, ki piše (tudi računalnik z znanim pisalom). Računalnik z miško samo gleda: brez nastavitev.
    nastavitve: lahkoPise() ? { odpri: () => nastavitveZvezka().catch((err) => c.napaka(err)) } : null,
    papir: { odpri: () => izberiPapir().catch((err) => c.napaka(err)) },
    elementi: { odpri: () => izberiElement().catch((err) => c.napaka(err)) },
  });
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
    slicice.querySelectorAll("canvas").forEach((cv, i) => narisiSlicico(cv, kosi.zaSlicico(strani[i])));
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
  // Bralnik strani (ideja 40): besedilo strani v veliki pisavi (A− / A+, velikost ostane na napravi) in branje na glas
  // z govorom brskalnika v jeziku vmesnika. Besedilo je isto kot za iskanje (public/zvezek/iskanje.js besedilaStrani):
  // prepis rokopisa in Evklidovi zapisi. Rokopis te različice strani se prepiše takoj (učenec je branje zahteval), ne šele
  // po minuti mirovanja; prepis je isti kot za iskanje (ena slika na spremenjeno stran, v mesečni meji AI).
  const MATEMATIKA_BRALNIKA = new Set(["racun", "graf", "tabela", "tisk"]);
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
        if (cv) narisiSlicico(cv, kosi.zaSlicico(st));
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
  // slike samo rokopisa (bel list brez kvadratkov, označevalnik pod črnilom), kot jo vidi učenec: ena na stran, na
  // neskončni tabli ena na izrez (poteza.js izreziRokopisa, do NAJVEC_IZREZOV; vsak izrez je en klic AI)
  const slikeRokopisa = (st) => izreziRokopisa(st).map((izrez) => slikaRokopisa(st, izrez));
  function slikaRokopisa(st, [X0, Y0, X1, Y1]) {
    const cv = document.createElement("canvas");
    // tabla (ideja 44): pomanjšana na 1600 točk po daljši stranici (model sliko tako ali tako pomanjša; manj kot 2 MB)
    // neskončna tabla: izrez okvirja rokopisa, ne ves obseg
    const W = X1 - X0, H = Y1 - Y0;
    const m = Math.min(1, ROKOPIS_PX / Math.max(W, H));
    [cv.width, cv.height] = [Math.max(1, Math.round(W * m)), Math.max(1, Math.round(H * m))];
    // vedno v barvah, kot je zapisano (način E-papir je le prikaz na tej napravi)
    // in na svetlem papirju (temni papir je le prikaz na tej napravi, prepis bere svetlo stran)
    const ep = jeEpapir();
    const pp = papirZdaj();
    nastaviEpapir(false);
    nastaviPapir("bel");
    try {
      // trakovi bi prekrili rokopis (iskanje bere tudi skrito rešitev)
      const g = cv.getContext("2d");
      g.setTransform(m, 0, 0, m, -X0 * m, -Y0 * m);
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
        // tabla iz kosov: vsi kosi (zvezek-kosi.js naloziVse; izrezov ostane do NAJVEC_IZREZOV). Neberljiv kos: prepis bi
        // veljal za celo različico, a brez tega kosa; ta različica se ne prepiše (znova ob naslednjem odprtju zvezka).
        const cela = await kosi.naloziVse(st);
        if (cela.neberljivih) {
          zavrnjena.set(st, razlicica);
          return false;
        }
        const r = await shramba.prepisStrani(zid, st.id, razlicica, slikeRokopisa(cela.stran));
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
        if (e.code === "zvezek_tabla_zaprta") return false; // stran zamenjana ali zvezek se zapira (zvezek-kosi.js)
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
  // Predstavitev (ideja 42): ena stran čez cel zaslon, laserski kazalec namesto pisanja (public/zvezek/predstavitev.js)
  let predstavitev = null;
  let zapiram = false; // zvezek se zapira: po predstavitvi nič ne odpiraj znova
  // Med reševanjem pole (naloga z zaklenjenim točkovnikom) namig in inštruktor nista na voljo, kot na izpitu.
  const polaTece = () => strani.some((st) => st.predmeti.some((p) => p.vrsta === "naloga" && p.pz === 1));
  const oznaciPolo = () => koren.classList.toggle("zv-pola-tece", polaTece());
  const podpisi = new WeakMap(); // stran → podpis prirejanj (spremenljivke na strani)
  const tockeGrafov = new WeakMap(); // graf → posebne točke na njem ({ k, px, py } v točkah okvirja), za dotik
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
      kosi.poKameri();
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
    // neskončna tabla: poteza čez največji obseg ni sprejeta (stran.js zunajTable)
    obMejaTable: () => D.toast(t("zv.infinite.edge")),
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
    obPlast: () => (orodja.pokaziSvincnik(), D.toast(t("zv.pencilShown"))),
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
    else if (dejanje === "zravnaj") {
      // zravnaj rokopis (ideja 47): vrstice vodoravno in na črto; črke ostanejo učenčeve; Razveljavi vrne prejšnje
      if (pogon.izborZravnaj()) (D.toast(t("zv.sel.straightenDone")), fokusUredi('[data-uredi="zravnaj"]'));
      else D.toast(t("zv.sel.straightenNone"));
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
    const mesto = mestoOznake(iz.okvir, { w: sirinaOznake(oz), ovire: ovireNaStrani(stran), obseg: obseg(stran) });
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
    const mesto = mestoOznake(iz.okvir, { w: Math.min(MAX_W_POVEZAVE, sirinaBesedila(imePovezave(p, strani, { t }))), ovire: ovireNaStrani(stran), obseg: obseg(stran) });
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

  // Nova stran z dano vsebino za stranjo i (gumb »Nova stran« ali spor različic).
  // format: velikost nove strani (funkcija 30); brez: kot stran i
  // ob: obseg neskončne table (spor: kopija obdrži svojega, sicer bi strežnik vsebino zunaj začetnega zavrnil)
  async function novaStranZa(i, poteze = [], predmeti = [], predloga = naslednjiPapir(strani[i]?.predloga), format, ob) {
    const za = strani[i];
    const { stran } = await shramba.novaStran(zid, { za: za?.id, predloga, format });
    const st = { ...stranIzStreznika(stran), poteze, predmeti };
    if (st.format === "neskoncna" && cistOb(ob)) st.ob = cistOb(ob);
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
        await novaStranZa(pogon.tekoca, [], [], v.predloga, imenaFormatov(neskoncnaVklopljena()).includes(v.format) ? v.format : undefined);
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
  // Pogled s tipkovnico (načrt neskončne table, priloga D; tudi v ogledu): puščice premikajo (s Shift dlje), + in −
  // povečujeta. Le na neskončni tabli (navadna stran ostane kot prej: puščice drsijo kot v brskalniku) in le, ko je
  // fokus na telesu strani ali na odru zvezka; ne v polju, okencu, plošči prepisa ali izpeljave, traku sličic, oknu za
  // povečavo, plavajočem oknu, lekciji, kalkulatorju in ne na elementu z lastnimi puščicami (drsnik, seznam).
  const tipkePogleda = (e) => {
    if (e.ctrlKey || e.metaKey || e.altKey || e.defaultPrevented || e.isComposing) return false;
    if (!jeNeskoncna(strani[pogon.tekoca]) || !koren.isConnected || koren.closest("[hidden]")) return false;
    const cilj = e.target;
    if (cilj !== document.body && cilj !== document.documentElement && !cilj?.closest?.(".zv-platno, .zv-platno-ovoj")) return false;
    if (cilj?.closest?.("input, textarea, select, dialog, [contenteditable], [role=slider], [role=listbox], [role=menu], [role=radiogroup], [role=tablist], .zv-lekcija, .zv-prepis, .zv-izpeljava, .zv-slicice, .zv-trak, .zv-povecava, .in-okno")) return false;
    // odprto okno za povečavo, okence, plavajoče okno z zvezkom ali kalkulator: tipke so njihove
    if (koren.querySelector(".zv-povecava") || document.querySelector("dialog[open], #graph-overlay:not([hidden])") || koren.closest(".in-okno")) return false;
    const k = e.shiftKey ? 400 : 80;
    const premik = { ArrowLeft: [-k, 0], ArrowRight: [k, 0], ArrowUp: [0, -k], ArrowDown: [0, k] }[e.key];
    if (premik) pogon.premakniPogled(...premik);
    else if (e.key === "+" || e.key === "=") pogon.povecaj(1.25);
    else if (e.key === "-" || e.key === "_") pogon.povecaj(1 / 1.25);
    else return false;
    return true;
  };
  const tipke = (e) => {
    if (tipkePogleda(e)) return void e.preventDefault();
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
  const odhod = () => shramba.izprazni({ odhod: true });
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
      await novaStranZa(i, vsebina.poteze.map(izZapisa), predmetiIz(vsebina, strani[i]?.format), strani[i]?.predloga, undefined, vsebina.ob); // isti papir kot zapis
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
      await shramba.pozabiOdprte();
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
