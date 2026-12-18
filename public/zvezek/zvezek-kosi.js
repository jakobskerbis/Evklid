// Tabla iz kosov v urejevalniku (korak 9 neskončne table, načrt tabla-iz-kosov-nacrt.md §3, PR 5): stran s kosi: 1
// (server/zvezek-kosi.js; odprtje zvezka vrne glavo in kazalo kosov, zvezek.js stranIzStreznika: kazalo) se ne shrani
// cela (shramba.js), ampak po kosih (shramba-kosi.js). Druge strani ostanejo, kot so bile.
//
// - shramba: ovoj shrambe strani za urejevalnik (zvezek.js ur.shramba): shraniKasneje, shraniZdaj, shranjena, izprazni,
//   poskusiZnova, izbrisiStran, kopirajStran in obnoviRazlicico na tabli iz kosov gredo prek shrambe kosov, vse drugo
//   (in vse na drugih straneh) ostane shramba.js. Shramba kosov je ena na profil (kot shramba.js), nastane ob prvi
//   tabli iz kosov in se zapre ob menjavi profila (zapriShramboKosov).
// - Nalaganje po vidnem delu: poKameri (pogon obKamera, ob vsakem izrisu) enkrat na sliko (requestAnimationFrame)
//   odpre tablo vsake strani s kosi (kopije kosov z naprave se vrnejo) in naloži manjkajoče vidne kose in en obroč
//   (kosi.js vidniKosi iz kazala in okna kamere v točkah strani).
// - Meja pomnilnika: naloženih kosov je največ MAX_CISTIH; nad njo se odložijo (shramba-kosi.js odlozi) najdlje
//   nerabljeni, a nikoli potreben kos (vidni del z obročem), umazan kos (odlozi ga ne vzame, zato le, ko je tabla
//   shranjena), kos s potezo ali predmetom iz zgodovine (razveljavi in ponovi bi sicer delala na potezah, ki jih ni) in
//   kos z izbranimi potezami. Odložen kos ostane v kazalu z okvirjem črnila, da se ob vrnitvi naloži znova. Meja se
//   preveri ob vsakem tiku, ko se konča zadnje nalaganje in ko je shramba kosov spet shranjena (pospravi).
// - Od daleč (več kot MAX_CISTIH kosov z vidnim črnilom, npr. »Pokaži celo tablo«) se ne naloži nič novega: naloženi
//   kosi ostanejo, nenaloženi se pokažejo kot okvirji črnila iz kazala (stran-risanje.js risiObriseKosov, PR 6).
// - Cela tabla (PR 6, kosi-vse.js): naloziVse(st, { budget, obNapredku }) vrne { stran, neberljivih }: kopijo strani s
//   črnilom vseh kosov (tisk in PDF, posnetek, prepis rokopisa) in število neberljivih kosov; stran v urejevalniku ostane pod mejo pomnilnika. zaSlicico(st): kopija s
//   NAJ_SLICICA najgostejšimi kosi za sličico (manjkajoči se naložijo v ozadju, nato ur.osveziSlicico).
// - Stanje v glavi združi obe shrambi (skupnoStanje: napaka > ni povezave > shranjujem > shranjeno). Po sporu (409)
//   se tabla nariše znova in obvestilo pove, da so spremembe združene (SPOR_ZDRUZI; false: tvoja različica gre na
//   novo stran kot pri celi strani).
// - Vklop (PR 7, načrt §4): nova neskončna tabla je takoj tabla iz kosov (shramba.js novaStran in ustvari s kosi: 1);
//   tabla v enem zapisu se pretvori ob prvem zapisu (vKose, shramba-kosi.js pretvori), spor ob pretvorbi gre na novo
//   stran.
import { ustvariShramboKosov, beri } from "./shramba-kosi.js";
import { vidniKosi, kosPoteze, kljuc, izKljuca, razdeli, zapisKosa, zapisPoteze, zapisPredmeta } from "./kosi.js";
import { KOS, kljucKosa, okvir, obseg } from "./poteza.js";
import { NapakaZvezka } from "./shramba.js";
import { naloziVse, izberiKose, preberiKose, sestavi, okvirjiNenalozenih, steviloVidnih, NAJ_SLICICA } from "./kosi-vse.js";
import { obrisiKosov } from "./stran-risanje.js";

export const MAX_CISTIH = 24;
// Spor na tabli iz kosov (409: druga naprava je medtem spremenila iste kose): true = spremembe obeh naprav se združijo v
// isto tablo (obvestilo zv.chunks.merged); false = kot spor cele strani, tvoja različica (naloženi del table) postane
// nova stran za njo (zv.conflict). Odločitev j (kartica): priporočeno združevanje.
export const SPOR_ZDRUZI = true;
const ZAMIK_SLICICE = 1000; // ms po nalaganju vidnih kosov, preden sličica prebere svoje kose
const RED = ["saved", "saving", "offline", "error"];
const stanja = { cela: ["saved", null], kosi: ["saved", null] };
// Stanje obeh shramb (vir "cela" ali "kosi"): vrne [stanje, koda] tiste, ki je slabša.
export function skupnoStanje(vir, s, koda = null) {
  stanja[vir] = [s, koda ?? null];
  return RED.indexOf(stanja.kosi[0]) > RED.indexOf(stanja.cela[0]) ? stanja.kosi : stanja.cela;
}

let skupna = null; // { sid, s: shramba kosov, cilj: urejevalnik, ki dobi obStanju, obZdruzeno, obPolno }
function shrambaZa(studentId) {
  if (skupna?.sid === studentId) return skupna;
  zapriShramboKosov();
  const g = { sid: studentId, cilj: null };
  g.s = ustvariShramboKosov(studentId, {
    obStanju: (s, koda) => {
      const z = skupnoStanje("kosi", s, koda);
      g.cilj?.stanje(...z);
    },
    obZdruzeno: (...a) => g.cilj?.obZdruzeno(...a),
    obPolno: (...a) => g.cilj?.obPolno(...a),
    zdruzi: SPOR_ZDRUZI,
    obSporu: (...a) => g.cilj?.obSporu(...a),
  });
  return (skupna = g);
}
// Menjava profila (zvezek.js showZvezek): shramba kosov prejšnjega profila se zapre.
export function zapriShramboKosov() {
  skupna?.s.zapri();
  skupna = null;
  stanja.kosi = ["saved", null];
}

// Okno kamere v točkah strani i [x0, y0, x1, y1] ali null, ko strani ni na zaslonu.
function oknoStrani(pogon, i, st) {
  const z = pogon.naZaslonu(i, { x0: 0, y0: 0, w: 1, h: 1 });
  const s = z.w;
  if (!(s > 0)) return null;
  const x0 = -z.x / s, y0 = -z.y / s, x1 = x0 + z.vw / s, y1 = y0 + z.vh / s;
  const [X0, Y0, X1, Y1] = obseg(st);
  return x1 < X0 || x0 > X1 || y1 < Y0 || y0 > Y1 ? null : [x0, y0, x1, y1];
}
// Vnos kazala [kx, ky, razlicica, velikost, bx0, by0, bx1, by1, n] iz kosa v pomnilniku (razdeli) ali null (prazen).
function vnosKazala(k, kos, prej) {
  if (!kos || (!kos.poteze.length && !kos.predmeti.length)) return null;
  let x0 = Infinity, y0 = Infinity, x1 = -Infinity, y1 = -Infinity;
  const dodaj = (a, b, c, d) => ((x0 = Math.min(x0, a)), (y0 = Math.min(y0, b)), (x1 = Math.max(x1, c)), (y1 = Math.max(y1, d)));
  for (const s of kos.poteze) {
    const o = s.okvir || okvir(s.pts);
    dodaj(o.x0, o.y0, o.x1, o.y1);
  }
  for (const p of kos.predmeti) dodaj(p.x, p.y, p.x + (p.w || 0), p.y + (p.h || 0));
  const [kx, ky] = izKljuca(k);
  return [kx, ky, prej?.[2] ?? 0, prej?.[3] ?? 0, Math.floor(x0), Math.floor(y0), Math.ceil(x1), Math.ceil(y1), kos.poteze.length];
}

// Kosi osnove za pretvorbo (shramba-kosi.js odpriTablo pretvori): vsebina strežnika ob nalaganju table v enem zapisu
// (zvezek.js stranIzStreznika: osnovaTable), razdeljena na kose kot vsebina v pomnilniku.
function osnovaPretvorbe(st) {
  const o = st.osnovaTable;
  const osnova = new Map();
  for (const [k, kos] of razdeli(o.poteze, o.predmeti)) {
    const z = zapisKosa(kos);
    if (z) osnova.set(k, z.niz);
  }
  return { razlicica: o.razlicica, osnova };
}
// Vsebina strani v pomnilniku kot zapis cele strani (za spor: zvezek.js spor naredi iz nje novo stran).
const zapisCele = (st) => ({ v: 1, ob: obseg(st), poteze: st.poteze.map((s) => zapisPoteze(s).z), predmeti: (st.predmeti || []).map((p) => zapisPredmeta(p)?.z).filter(Boolean) });

// ur: urejevalnik (zvezek.js: pogon, strani, zid, koren, D, t, napakaBesedilo, izrisiSlicice, steviloPotez).
// cela: shramba strani (shramba.js); stanje(s, koda): stanje v glavi; polno(zid, stran): stran je polna;
// spor(zid, stran, vsebina): tvoja različica kot nova stran za stranjo (zvezek.js spor), vrne true, ko je nastala.
export function ustvariKoseZvezka(ur, { cela, studentId, stanje = () => {}, polno = () => {}, spor = async () => false }) {
  const tabele = new Map(); // stran → { sid, kazalo: Map ključ → vnos, rabljen: Map ključ → tik, nalaga: Set, odpiranje }
  const koncane = new WeakSet(); // strani, katerih tabla je zaprta za vedno (izbrisana, vrnjena različica)
  const polniKosi = new Set(); // "sid:k": obvestilo o polnem kosu enkrat
  const vSporu = new Set(); // strani, katerih različica gre na novo stran (obSporu)
  const pisanjeCele = new Map(); // stran med pretvorbo → zadnji zapis kopije cele strani na napravo
  let g = null; // skupna shramba kosov (shrambaZa), ob prvi tabli iz kosov
  let tik = 0, raf = 0, nalaganje = 0, konec = false;
  const jeKosi = (st) => st?.kosi === 1;
  // shranjuje se prek shrambe kosov: tabla iz kosov ali tabla, katere pretvorba je bila zavrnjena (nepretvorjena) in jo
  // tabla kosov poskusi znova
  const poKosih = (st) => jeKosi(st) || (!!st?.osnovaTable && tabele.has(st));
  const stranZ = (sid) => ur.strani.find((s) => s.id === sid);
  const cilj = {
    // shramba kosov je spet shranjena: meja pomnilnika velja takoj (preden glava pokaže »shranjeno«)
    stanje: (s, koda) => {
      if (s === "saved") pospravi();
      stanje(s, koda);
    },
    obZdruzeno(zid, st, kljuci, { spor = false } = {}) {
      const t = tabele.get(st);
      if (zid !== ur.zid || !t) return;
      for (const k of kljuci) t.rabljen.set(k, tik);
      osvezi(st, spor);
      if (spor) ur.D.toast(ur.t("zv.chunks.merged"));
    },
    // spor brez združevanja (pretvorba ali SPOR_ZDRUZI false): tvoja različica postane nova stran (zvezek.js spor;
    // ta pokliče pozabiNaNapravi, ki tablo te strani pozabi, nato stran zamenja s strežnikovo). Ne uspe: tabla spet
    // pošilja (nov 409 in nov poskus ob naslednji spremembi).
    async obSporu(zid, st) {
      if (zid !== ur.zid || !tabele.has(st) || vSporu.has(st)) return;
      vSporu.add(st);
      let ok = false;
      try {
        ok = await spor(zid, st, zapisCele(st));
      } catch {}
      vSporu.delete(st);
      if (!ok) g?.s.koncajSpor(st.id);
      // nova stran je nastala, strežnikove pa ni bilo mogoče naložiti: tabla te strani se odpre znova (spremembe se ne
      // izgubijo; ob naslednjem zapisu se združijo ali gredo znova na novo stran). Spor pretvorbe: osnova je zastarela
      // (z njo bi vsak naslednji zapis znova dal spor in novo kopijo cele table), zato se tabla odpre brez pretvorbe;
      // če strežnik table še ni pretvoril, zapis zavrne (zvezek_ni_kosi: odpri zvezek znova)
      else if (ur.strani.includes(st)) {
        if (st.osnovaTable) {
          delete st.osnovaTable;
          st.kosi = 1;
          st.kazalo ||= [];
        }
        koncane.delete(st);
      }
    },
    // poln kos (k), polna stran (k null) ali (kopije zaprte table, st null) koda: zvezki polni ali strani ni več; vsako
    // obvestilo enkrat na stran. Kopije zaprtih tabel so lahko iz drugega zvezka (koda velja za vse) in imajo id zvezka
    // iz ključa na napravi (niz).
    obPolno(zid, st, k, sid = st?.id, koda = null) {
      const id = `${sid}:${koda || k}`;
      if (koda) return void (!polniKosi.has(id) && (polniKosi.add(id), ur.D.toast(ur.napakaBesedilo({ code: koda }))));
      if (String(zid) !== String(ur.zid)) return;
      if (k == null) return st && polno(zid, st);
      if (polniKosi.has(id)) return;
      polniKosi.add(id);
      ur.D.toast(ur.t("zv.err.zvezek_kos_velik"));
    },
  };
  const sk = () => {
    if (!g) {
      g = shrambaZa(studentId);
      g.cilj = cilj;
    }
    return g.s;
  };
  // za preizkuse: koliko kosov je naloženih in koliko nalaganj teče
  function oznaci() {
    const koren = ur.koren;
    if (!koren || !g) return;
    let n = 0;
    for (const t of tabele.values()) for (const k of t.rabljen.keys()) if (g.s.nalozen(t.sid, k)) n++;
    koren.dataset.kosiNalozeni = String(n);
    koren.dataset.kosiNalaganje = String(nalaganje);
  }
  // nove poteze v strani (naloženi ali združeni kosi): okvir, okvirji nenaloženih kosov, izris, število potez; sličice
  // le po sporu
  function osvezi(st, slicice = false) {
    for (const s of st.poteze) s.okvir ||= okvir(s.pts);
    const t = tabele.get(st);
    if (t && g) obrisiKosov.set(st, okvirjiNenalozenih(t.kazalo, (k) => g.s.nalozen(t.sid, k)));
    ur.pogon?.narisi();
    ur.steviloPotez?.();
    if (slicice) ur.izrisiSlicice?.();
    oznaci();
  }

  function odpriTablo(st) {
    const t = { sid: st.id, kazalo: new Map((st.kazalo || []).map((v) => [kljuc(v[0], v[1]), v])), rabljen: new Map(), nalaga: new Set() };
    tabele.set(st, t);
    t.odpiranje = sk()
      .odpriTablo(ur.zid, st, { kazalo: st.kazalo || [], pretvori: st.osnovaTable ? { ...osnovaPretvorbe(st), obPretvorjeno: pretvorjena, obZavrnjeno: nepretvorjena } : null })
      .then(() => osvezi(st))
      .catch(() => {});
    return t;
  }
  // Nova stran z istim id (urejevalnik jo zamenja: različica, spor): stara tabla gre iz tabel (shramba-kosi.js
  // odpriTablo jo zapre in shrani, nato odpre tablo nove strani), sicer bi se shranjevala stara stran. Stara stran, ki
  // je ni več v urejevalniku, ne prevzame table nove.
  function tablaZa(st) {
    const t = tabele.get(st);
    if (t || koncane.has(st)) return t || null;
    const iste = [...tabele].filter(([, x]) => x.sid === st.id);
    if (iste.length && !ur.strani.includes(st)) return null;
    for (const [s] of iste) {
      tabele.delete(s);
      koncane.add(s);
    }
    return odpriTablo(st);
  }

  // Kosi, ki ostanejo v pomnilniku, četudi niso potrebni: poteze in predmeti iz zgodovine strani in izbor.
  function drzani(st) {
    const out = new Set();
    const dodaj = (x) => {
      if (x?.pts) out.add(kljuc(...kosPoteze(x)));
      else if (Number.isFinite(x?.x) && Number.isFinite(x?.y)) out.add(kljuc(...kljucKosa(x.x, x.y)));
    };
    for (const v of ur.pogon.zgodovinaStrani?.(st) || []) {
      for (const x of v.dodane || []) dodaj(x);
      for (const [, x] of v.odstranjene || []) dodaj(x);
      for (const par of v.zamenjane || []) par.forEach(dodaj);
      for (const x of v.pDodani || []) dodaj(x);
      for (const [, x] of v.pOdstranjeni || []) dodaj(x);
    }
    const iz = ur.pogon.izbor;
    if (iz && ur.strani[iz.i] === st) for (const x of iz.poteze || []) dodaj(x);
    return out;
  }

  // Nad mejo odloži najdlje nerabljene kose (ne potrebnih v tem tiku, ne držanih), med enako starimi najprej
  // najbolj oddaljene od okna; le shranjena tabla (umazanih ne). Kliče se ob vsakem tiku, ko se konča zadnje nalaganje
  // in ko je shramba spet shranjena (pospravi), zato je meja dosežena, ko je tabla shranjena in nič se ne nalaga.
  // Dragi shranjena (razdeli vse poteze) šele, ko so kandidati.
  function odlozi(st, t, okno) {
    if (st.osnovaTable) return; // med pretvorbo ostanejo vsi kosi (na strežniku jih še ni)
    const s = g.s;
    const nalozeni = [...t.rabljen.keys()].filter((k) => s.nalozen(t.sid, k));
    if (nalozeni.length <= MAX_CISTIH) return;
    let kandidati = nalozeni.filter((k) => t.rabljen.get(k) < tik);
    if (!kandidati.length) return;
    const drzi = drzani(st);
    kandidati = kandidati.filter((k) => !drzi.has(k));
    if (!kandidati.length || !s.shranjena(t.sid)) return;
    const cx = (okno[0] + okno[2]) / 2 / KOS - 0.5, cy = (okno[1] + okno[3]) / 2 / KOS - 0.5;
    const dalec = (k) => {
      const [kx, ky] = izKljuca(k);
      return Math.max(Math.abs(kx - cx), Math.abs(ky - cy));
    };
    kandidati.sort((a, b) => t.rabljen.get(a) - t.rabljen.get(b) || dalec(b) - dalec(a));
    const kosi = razdeli(st.poteze, st.predmeti || []);
    const ven = s.odlozi(t.sid, kandidati.slice(0, nalozeni.length - MAX_CISTIH));
    for (const k of ven) {
      const v = vnosKazala(k, kosi.get(k), t.kazalo.get(k));
      v ? t.kazalo.set(k, v) : t.kazalo.delete(k);
      t.rabljen.delete(k);
    }
    if (ven.length) osvezi(st);
  }
  // meja na vseh odprtih tablah z zadnjim oknom (ko se nič ne nalaga; sicer jo uveljavi konec nalaganja); kliče se tudi
  // iz obStanju shrambe kosov, zato napaka (tabla se je medtem zaprla) ne sme ven
  function pospravi() {
    if (konec || !g || nalaganje) return;
    for (const [st, t] of tabele)
      try {
        if (t.okno) odlozi(st, t, t.okno);
      } catch {}
  }

  function nalozi(st, t, okno) {
    const s = g.s;
    t.okno = okno;
    // od daleč (pregled cele table): nič novega, naloženi vidni kosi ostanejo
    const dalec = steviloVidnih(t.kazalo, okno) > MAX_CISTIH;
    const kljuci = vidniKosi([...t.kazalo.values()], okno).filter((k) => !dalec || s.nalozen(t.sid, k));
    // potrebni: vidni in obroč; tudi kosi v celicah ob oknu, ki jih v kazalu ni (nov kos te naprave, ko je shranjen)
    const [cx0, cy0, cx1, cy1] = okno.map((v) => Math.floor(v / KOS));
    for (const k of kljuci) t.rabljen.set(k, tik);
    if ((cx1 - cx0 + 3) * (cy1 - cy0 + 3) <= 1024)
      for (let kx = cx0 - 1; kx <= cx1 + 1; kx++) for (let ky = cy0 - 1; ky <= cy1 + 1; ky++) if (s.nalozen(t.sid, kljuc(kx, ky))) t.rabljen.set(kljuc(kx, ky), tik);
    const manjkajo = kljuci.filter((k) => !s.nalozen(t.sid, k) && !t.nalaga.has(k));
    if (manjkajo.length) {
      for (const k of manjkajo) t.nalaga.add(k);
      nalaganje++;
      oznaci();
      const tik0 = tik;
      t.odpiranje
        .then(() => (tabele.get(st) === t ? s.nalozi(t.sid, manjkajo) : []))
        .then(
          (nove) => {
            t.napaka = false;
            if (!nove.length || tabele.get(st) !== t) return;
            // kos, ki ga zadnji tik ni več potreboval, ostane star (meja ob koncu nalaganja ga lahko odloži)
            for (const k of nove) t.rabljen.set(k, Math.max(t.rabljen.get(k) ?? 0, tik0));
            osvezi(st);
          },
          (e) => {
            // brez povezave: nov poskus ob naslednjem premiku; obvestilo enkrat
            if (!t.napaka && !konec) ur.D.toast(ur.napakaBesedilo(e));
            t.napaka = true;
          },
        )
        .finally(() => {
          for (const k of manjkajo) t.nalaga.delete(k);
          nalaganje--;
          // meja takoj ob koncu nalaganja (ne šele ob naslednjem tiku): preizkusi in pomnilnik vidijo stanje po meji
          if (!nalaganje) pospravi();
          oznaci();
        });
    }
    odlozi(st, t, okno);
  }

  function korak() {
    raf = 0;
    const pogon = ur.pogon;
    if (!pogon || konec) return;
    tik++;
    // strani, ki jih ni več (zamenjane z drugo različico, spor): tabla se zapre (kopije ostanejo na napravi)
    for (const [st, t] of [...tabele]) {
      if (ur.strani.includes(st)) continue;
      tabele.delete(st);
      koncane.add(st);
      g?.s.zapriTablo(t.sid);
    }
    ur.strani.forEach((st, i) => {
      if (!jeKosi(st)) return;
      const t = tablaZa(st);
      const okno = t && oknoStrani(pogon, i, st);
      if (okno) nalozi(st, t, okno);
    });
  }
  // pogon obKamera: ob vsakem izrisu (premik, povečava, nova stran); delo enkrat na sliko
  function poKameri() {
    if (!raf && !konec && ur.strani.some(jeKosi)) raf = requestAnimationFrame(korak);
  }

  // Cela tabla (kosi-vse.js naloziVse): { stran, neberljivih }; stran je kopija s črnilom vseh kosov (ali budget
  // najgostejših), druge strani: st. Zaprta tabla (urejevalnik se zapira, stran zamenjana ali izbrisana) vrže: kopija bi
  // imela le naložene kose.
  const preberi = (st) => (kljuci) => beri(`/api/students/${studentId}/zvezek/${ur.zid}/strani/${st.id}/kosi`, kljuci);
  const zaprta = () => new NapakaZvezka(0, { code: "zvezek_tabla_zaprta" });
  async function naloziVseStrani(st, { budget = Infinity, obNapredku = () => {} } = {}) {
    if (!jeKosi(st)) return { stran: st, neberljivih: 0 };
    const t = konec ? null : tablaZa(st);
    if (!t) throw zaprta();
    await t.odpiranje;
    if (konec || tabele.get(st) !== t) throw zaprta();
    const s = sk();
    const r = await naloziVse(st, { kazalo: t.kazalo, nalozen: (k) => s.nalozen(t.sid, k), neberljiv: (k) => s.neberljiv(t.sid, k), preberi: preberi(st), budget, obNapredku });
    return { stran: r.stran, neberljivih: r.neberljivih };
  }
  // Sličica table iz kosov: NAJ_SLICICA najgostejših kosov (sinhrono, iz pomnilnika in prebranih); manjkajoči se
  // preberejo v ozadju (enkrat, po napaki čez 15 s), nato ur.osveziSlicico(st). Prebrani kosi sličic so skupaj največ
  // MAX_CISTIH (najdlje nerabljene sličice jih izgubijo; njihova slika ostane narisana).
  const slicice = new Map(); // stran → { kopija, prebrani: Map ključ → kos, tece, napakaOb }
  // sličica ne zavira odprtja: bere šele, ko se vidni kosi naložijo (ZAMIK_SLICICE brez nalaganja, največ ~10 s)
  const pocakajVidne = async () => {
    for (let i = 0; i < 10 && !konec && (!i || nalaganje); i++) await new Promise((ok) => setTimeout(ok, ZAMIK_SLICICE));
    if (konec) throw new Error("zaprto");
  };
  function zaSlicico(st) {
    const t = jeKosi(st) && !konec ? tablaZa(st) : null;
    if (!t) return st;
    const s = sk(), nalozen = (k) => s.nalozen(t.sid, k);
    const c = slicice.get(st) || { kopija: null, prebrani: new Map(), tece: null, napakaOb: 0 };
    slicice.delete(st);
    slicice.set(st, c);
    const izbrani = izberiKose(t.kazalo, razdeli(st.poteze, st.predmeti || []), NAJ_SLICICA);
    for (const k of [...c.prebrani.keys()]) if (!izbrani.includes(k) || nalozen(k)) c.prebrani.delete(k);
    const manjka = izbrani.filter((k) => t.kazalo.has(k) && !nalozen(k) && !c.prebrani.has(k));
    if (manjka.length && !c.tece && Date.now() - c.napakaOb > 15_000)
      c.tece = t.odpiranje
        .then(pocakajVidne)
        .then(() => preberiKose(manjka.filter((k) => !nalozen(k)), preberi(st), { out: c.prebrani }))
        .then(
          () => !konec && ur.strani.includes(st) && ur.osveziSlicico?.(st),
          () => (c.napakaOb = Date.now()),
        )
        .finally(() => (c.tece = null));
    let n = 0;
    for (const x of [...slicice.values()].reverse()) if ((n += x.prebrani.size) > MAX_CISTIH && x !== c) (x.prebrani.clear(), (x.kopija = null));
    const nova = sestavi(st, izbrani, { nalozen, prebrani: c.prebrani });
    // ista kopija: sličica predpomni izris po istovetnosti strani (stran-risanje.js narisiSlicico)
    c.kopija = c.kopija ? Object.assign(c.kopija, nova) : nova;
    return c.kopija;
  }

  // Zadnje stanje table iz kosov na strežniku (kopija, različica): najprej shrani, sicer napaka kot shramba.js.
  async function shraniPred(zid, st) {
    const s = sk();
    const t = tablaZa(st);
    await t?.odpiranje;
    await s.shraniZdaj(zid, st).catch(() => {});
    if (!s.shranjena(st.id)) {
      const koda = stanja.kosi[1];
      throw new NapakaZvezka(0, { code: koda }, !koda);
    }
  }
  function zapriTablo(st) {
    const t = tabele.get(st);
    tabele.delete(st);
    koncane.add(st);
    return t && g ? g.s.zapriTablo(t.sid) : Promise.resolve();
  }

  // Pretvorba (načrt §4): neskončna tabla v enem zapisu (z osnovo, zvezek.js stranIzStreznika) se ob prvem zapisu
  // shrani kot tabla iz kosov; prvi PUT …/kosi ima pretvori (strežnik prej shrani različico). Do uspeha ostane kopija
  // cele strani na napravi (shramba.js naNapravo; kopij kosov še ni), potem jo zamenjajo kopije kosov (obPretvorjeno).
  // Zavrnjena pretvorba (npr. 413 zvezek_poln) pusti tablo v enem zapisu (nepretvorjena: st spet brez kosi, tabla kosov
  // ostane odprta) in jo poskusi znova ob naslednji spremembi.
  function vKose(st) {
    if (jeKosi(st)) return true;
    if (st?.format !== "neskoncna" || !st.osnovaTable) return false;
    st.kosi = 1;
    st.kazalo = [];
    return true;
  }
  function nepretvorjena(zid, st) {
    if (!st.osnovaTable) return;
    delete st.kosi;
    delete st.kazalo;
  }
  // tabla v enem zapisu je pretvorjena: kopija cele strani na napravi ni več potrebna (kosi imajo svoje kopije); tudi
  // ko se urejevalnik zapira (zadnji zapis ob zapiranju table)
  async function pretvorjena(zid, st) {
    delete st.osnovaTable;
    st.kosi = 1; // tudi po zavrnjeni pretvorbi (nepretvorjena), ki je uspela ob shraniPred ali izbrisiStran
    st.kazalo ||= [];
    await pisanjeCele.get(st);
    pisanjeCele.delete(st);
    await cela.pozabiNaNapravi(zid, st.id).catch(() => {});
  }
  function kopijaCele(zid, st) {
    if (!st.osnovaTable) return;
    const p = (pisanjeCele.get(st) || Promise.resolve()).then(() => cela.naNapravo(zid, st)).catch(() => {});
    pisanjeCele.set(st, p);
  }

  const shramba = Object.create(cela);
  Object.assign(shramba, {
    shraniKasneje(zid, st) {
      if (!vKose(st)) return cela.shraniKasneje(zid, st);
      kopijaCele(zid, st);
      if (tablaZa(st)) sk().shraniKasneje(zid, st);
    },
    async shraniZdaj(zid, st) {
      if (!vKose(st)) return cela.shraniZdaj(zid, st);
      kopijaCele(zid, st);
      const t = tablaZa(st);
      if (!t) return;
      await t.odpiranje;
      return sk().shraniZdaj(zid, st);
    },
    shranjena: (sid) => (poKosih(stranZ(sid)) ? !g || g.s.shranjena(sid) : cela.shranjena(sid)),
    // odhod (pagehide): kosi s keepalive (shramba-kosi.js posljiObOdhodu)
    izprazni: ({ odhod = false } = {}) => Promise.all([cela.izprazni(), g && (odhod ? g.s.posljiObOdhodu() : g.s.izprazni())]),
    poskusiZnova() {
      cela.poskusiZnova();
      g?.s.poskusiZnova();
    },
    // spor (obSporu): tvoja različica je na novi strani, tabla te strani se pozabi (s kopijami kosov), preden jo
    // urejevalnik zamenja s strežnikovo
    async pozabiNaNapravi(zid, sid) {
      const st = stranZ(sid);
      if (vSporu.has(st)) {
        tabele.delete(st);
        koncane.add(st);
        await g?.s.pozabiTablo(zid, sid);
      }
      return cela.pozabiNaNapravi(zid, sid);
    },
    async izbrisiStran(zid, sid) {
      const st = stranZ(sid);
      if (!poKosih(st)) return cela.izbrisiStran(zid, sid);
      await sk().shraniZdaj(zid, st).catch(() => {});
      const r = await cela.izbrisiStran(zid, sid);
      tabele.delete(st);
      koncane.add(st);
      await g.s.pozabiTablo(zid, sid); // kopije kosov na napravi šele, ko je stran v košu
      return r;
    },
    async kopirajStran(zid, sid, v = null) {
      const st = stranZ(sid);
      if (poKosih(st)) await shraniPred(zid, st);
      return cela.kopirajStran(zid, sid, v);
    },
    async obnoviRazlicico(zid, st, rid) {
      if (!poKosih(st)) return cela.obnoviRazlicico(zid, st, rid);
      await shraniPred(zid, st);
      const r = await cela.obnoviRazlicico(zid, st, rid);
      await zapriTablo(st); // vrnjena stran (urejevalnik jo zamenja) dobi novo tablo
      return r;
    },
    // zapiranje urejevalnika: table se zaprejo (zadnje stanje gre na strežnik ali ostane na napravi)
    async pozabiOdprte() {
      cela.pozabiOdprte();
      konec = true;
      slicice.clear();
      cancelAnimationFrame(raf);
      raf = 0;
      if (g?.cilj === cilj) g.cilj = null;
      await Promise.all([...tabele.keys()].map(zapriTablo));
    },
  });
  return { shramba, poKameri, naloziVse: naloziVseStrani, zaSlicico };
}
