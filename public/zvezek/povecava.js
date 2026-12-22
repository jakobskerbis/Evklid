// Okno za povečavo (funkcija 17 iz seznama 50, kot v GoodNotes in Notability): spodaj na zaslonu je okno, v katerem
// učenec piše veliko (s prstom na telefonu), zapis pa gre drobno v okvir na strani (modri pravokotnik). Okvir je visok
// VISINA točk strani (3 kvadratki), širok kot okno; ko se poteza konča v desni četrtini okna, se okvir po kratkem
// premoru premakne za pol širine naprej, na koncu vrstice v novo vrstico, pod zadnjo na naslednjo stran. Puščici
// premakneta okvir, »Nova vrstica« gre na začetek naslednje; dotik strani postavi okvir tja.
// Vsaka poteza je en korak zgodovine (Razveljavi jo odstrani). Pero piše z izbrano barvo in debelino; označevalnik
// in trak ne (okno je za pisanje), radirka v oknu ni na voljo (na strani dela kot prej).
import { FORMATI, mereStrani, zgladi, razdeli, jeNeskoncna, obseg, OB_MAX } from "./poteza.js";
import { KARO } from "./oblike.js";
import { risiStran, risiPotezo } from "./stran.js";

export const VISINA = 3 * KARO; // višina okvirja na strani (točke)
export const ROB = KARO; // levi in desni rob vrstice na strani
export const DESNO = 0.75; // pisanje desno od tega dela okna premakne okvir naprej

// Mere strani i ([W, H], funkcija 30: velikost strani); pomožne funkcije spodaj privzeto vzamejo A4 pokončno.
// Neskončna tabla (načrt neskoncna-tabla-nacrt.md, priloga E): mere(i) vrne obseg [x0, y0, x1, y1] (lahko negativno
// izhodišče). Okvir tam piše v stolpcu širine A4 (STOLPEC) od mesta, kamor je bil postavljen (b.s0 levi rob stolpca);
// pod zadnjo vrsto obsega gre naprej navzdol (tabla zraste), ne na naslednjo stran.
const A4 = () => FORMATI.a4;
export const STOLPEC = FORMATI.a4[0];
const jeOb = (m) => m.length === 4;
// Najnižja vrsta na strani (višine H): okvir ostane na kvadratkih in na strani.
export const zadnjaVrsta = (h = VISINA, H = FORMATI.a4[1]) => Math.floor((H - h) / KARO) * KARO;
// Naslednji okvir (čisto, za preizkuse): naprej za pol širine (zadnji korak do desnega roba), čez desni rob na začetek
// naslednje vrstice; null, ko je stran polna (novaVrsta).
export function naprej(b, korak = b.w / 2, steviloStrani = Infinity, mere = A4) {
  const konec = (b.s0 != null ? b.s0 + STOLPEC : mere(b.i)[0]) - ROB - b.w;
  if (b.x < konec - 0.5) return { ...b, x: Math.min(konec, b.x + korak) };
  return novaVrsta(b, steviloStrani, mere);
}
export function nazaj(b, korak = b.w / 2) {
  return { ...b, x: Math.max(b.s0 != null ? b.s0 + ROB : ROB, b.x - korak) };
}
// Nova vrstica pod to; pod zadnjo vrsto na vrh naslednje strani (če obstaja), sicer null (stran je polna).
export function novaVrsta(b, steviloStrani = Infinity, mere = A4) {
  const y = b.y + b.h;
  // neskončna tabla: na začetek stolpca, pod obsegom naprej (tabla zraste) do OB_MAX
  if (b.s0 != null) return y + b.h <= OB_MAX ? { ...b, x: b.s0 + ROB, y } : null;
  if (y <= zadnjaVrsta(b.h, mere(b.i)[1])) return { ...b, x: ROB, y };
  if (b.i + 1 >= steviloStrani) return null;
  // naslednja stran je lahko ožja (funkcija 30): okvir ostane na njej; neskončna tabla: stolpec od levega roba obsega
  const m = mere(b.i + 1);
  if (jeOb(m)) return { ...b, i: b.i + 1, x: m[0] + ROB, y: m[1] + KARO, w: Math.min(b.w, STOLPEC - 2 * ROB), s0: m[0] };
  const { s0, ...brez } = b;
  return { ...brez, i: b.i + 1, x: ROB, y: KARO, w: Math.min(b.w, m[0] - 2 * ROB) };
}
// Okvir za okno velikosti (sirina × visina zaslonskih točk): višina VISINA, širina po razmerju okna (največ vrstica).
export function okvirZa(i, x, y, sirina, visina, mere = A4) {
  const m = mere(i);
  const f = visina / VISINA;
  if (jeOb(m)) {
    const w = Math.min(STOLPEC - 2 * ROB, sirina / f);
    const nx = Math.max(-OB_MAX + ROB, Math.min(OB_MAX - ROB - w, Math.round(x / KARO) * KARO));
    const ny = Math.max(-OB_MAX, Math.min(OB_MAX - VISINA, Math.round(y / KARO) * KARO));
    return { i, x: nx, y: ny, w, h: VISINA, f, s0: nx - ROB };
  }
  const [W, H] = m;
  const w = Math.min(W - 2 * ROB, sirina / f);
  const nx = Math.max(ROB, Math.min(W - ROB - w, Math.round(x / KARO) * KARO));
  const ny = Math.max(0, Math.min(zadnjaVrsta(VISINA, H), Math.round(y / KARO) * KARO));
  return { i, x: nx, y: ny, w, h: VISINA, f };
}

export function ustvariPovecavo(ovoj, { pogon, strani, nastavitve, t, esc, icon, obZapri = () => {}, obSporocilo = () => {} }) {
  const mere = (i) => (jeNeskoncna(strani[i]) ? obseg(strani[i]) : mereStrani(strani[i]));
  const el = document.createElement("div");
  el.className = "zv-povecava";
  el.setAttribute("role", "region");
  el.setAttribute("aria-label", t("zv.zoomWin"));
  const gumb = (a, ikona, oznaka) => `<button type="button" class="zv-gumb" ${a} aria-label="${esc(oznaka)}" title="${esc(oznaka)}">${ikona}</button>`;
  el.innerHTML = `<canvas class="zv-povecava-platno"></canvas>
    <div class="zv-povecava-gumbi">
      ${gumb("data-pv-nazaj", icon("arrow-left"), t("zv.zoomWin.back"))}
      ${gumb("data-pv-naprej", icon("arrow-right"), t("zv.zoomWin.next"))}
      ${gumb("data-pv-vrsta", icon("corner-down-left"), t("zv.zoomWin.line"))}
      ${gumb("data-pv-zapri", icon("x"), t("zv.zoomWin.close"))}
    </div>`;
  ovoj.append(el);
  const platno = el.querySelector("canvas");
  const c = platno.getContext("2d");
  let b = null, dpr = 1, cw = 1, ch = 1, poteza = null, premik = 0;
  // stran okvirja (predmet, ne številka): ob dodani, premaknjeni ali izbrisani strani okvir ostane na svoji strani
  let stran = null;
  // Dlan ob pisalu (kot na strani): ko je pisalo v oknu pisalo, prst v oknu ne piše; pisalo prekine potezo prsta.
  let pisaloVidel = false;
  // Pisanje v desni četrtini premakne okvir šele po kratkem premoru (znak iz več potez, ulomkova črta in imenovalec
  // ostanejo skupaj); nova poteza premik prekliče.
  const PREMOR_MS = 700;
  const prekliciPremik = () => (clearTimeout(premik), (premik = 0));
  // nov okvir ali obvestilo, ko je stran polna
  const pojdi = (nov) => {
    if (!nov) return obSporocilo(t("zv.zoomWin.pageEnd"));
    const druga = b && nov.i !== b.i;
    postavi(nov);
    // stran druge širine (funkcija 30): okvir spet tako širok, kot dovolita okno in ta stran
    if (druga) prilagodi();
  };

  function velikost() {
    const r = platno.getBoundingClientRect();
    cw = Math.max(1, r.width);
    ch = Math.max(1, r.height);
    dpr = Math.min(3, devicePixelRatio || 1);
    platno.width = Math.round(cw * dpr);
    platno.height = Math.round(ch * dpr);
  }
  // nov okvir iste lege za trenutno velikost okna (vrtenje zaslona, sprememba velikosti)
  function postavi(nov) {
    prekliciPremik();
    b = nov;
    stran = strani[b.i] || null;
    // neskončna tabla: okvir, ki sega čez obseg (nova vrsta pod spodnjim robom), razširi tablo (načrt, priloga E);
    // okvir v obsegu je ne (pisanje ob robu jo razširi kot poteza na strani)
    if (b.s0 != null) {
      const [X0, Y0, X1, Y1] = mere(b.i);
      if (b.x < X0 || b.y < Y0 || b.x + b.w > X1 || b.y + b.h > Y1) pogon.zrastiDo?.(b.i, { x0: b.x, y0: b.y, x1: b.x + b.w, y1: b.y + b.h });
    }
    el.dataset.okvir = `${b.i},${b.x},${b.y},${Math.round(b.w)},${b.h}`; // za preizkuse
    pogon.nastaviPovecavo(b, (i, x, y) => postavi(okvirZa(i, x - b.w / 2, y - b.h / 2, cw, ch, mere)));
    pogon.pokazi(b.i, b, el.offsetHeight);
    narisi();
  }
  // številka strani okvirja po spremembah seznama strani; false (in zapre), ko strani ni več
  function uskladi() {
    if (!b) return false;
    const i = strani.indexOf(stran);
    if (i < 0) return (obZapri(), false);
    if (i !== b.i) {
      b = { ...b, i };
      el.dataset.okvir = `${b.i},${b.x},${b.y},${Math.round(b.w)},${b.h}`;
      pogon.nastaviPovecavo(b);
    }
    return true;
  }
  function narisi() {
    c.setTransform(1, 0, 0, 1, 0, 0);
    c.clearRect(0, 0, platno.width, platno.height);
    const st = strani[b?.i];
    if (!st) return;
    c.setTransform(dpr * b.f, 0, 0, dpr * b.f, -b.x * b.f * dpr, -b.y * b.f * dpr);
    risiStran(c, st, 1 / b.f, { x0: b.x - 2, x1: b.x + b.w + 2, y0: b.y - 2, y1: b.y + b.h + 2, skrij: pogon.skrita });
    // meja »desno naprej«: tanka navpična črta
    c.save();
    c.strokeStyle = "rgba(37, 99, 235, 0.35)";
    c.lineWidth = 1 / b.f;
    c.setLineDash([4 / b.f, 4 / b.f]);
    c.beginPath();
    c.moveTo(b.x + b.w * DESNO, b.y);
    c.lineTo(b.x + b.w * DESNO, b.y + b.h);
    c.stroke();
    c.restore();
    if (poteza?.pts.length) {
      delete poteza._pot;
      risiPotezo(c, poteza);
    }
  }
  const vStran = (e) => {
    const r = platno.getBoundingClientRect();
    return [b.x + (e.clientX - r.left) / b.f, b.y + (e.clientY - r.top) / b.f];
  };
  // prst ne piše, ko je vklopljeno »samo pisalo« ali ko je bilo v oknu že pisalo (dlan na zaslonu)
  const lahkoPise = (e) => e.pointerType !== "touch" || (!pogon.samoPisalo && !pisaloVidel);
  platno.addEventListener("pointerdown", (e) => {
    if (e.pointerType === "pen") {
      pisaloVidel = true;
      // dlan je bila prej na oknu: njena poteza se zavrže, piše pisalo
      if (poteza?._tip === "touch") poteza = null;
    }
    if (!b || poteza || !lahkoPise(e) || (e.pointerType === "mouse" && e.button !== 0) || !uskladi()) return;
    e.preventDefault();
    prekliciPremik();
    try {
      platno.setPointerCapture(e.pointerId); // poteza ostane v oknu tudi, ko prst zdrsne čez rob
    } catch {}
    const n = nastavitve();
    poteza = { o: "pero", b: n.barva, d: n.orodje === "pero" ? n.debelina : 0, ...(n.orodje === "pero" && n.sirina ? { w: n.sirina } : {}), ...(n.orodje === "pero" && n.vrsta ? { k: n.vrsta } : {}), pts: [], _id: e.pointerId, _tip: e.pointerType };
    dodaj(e);
  });
  function dodaj(e) {
    for (const ev of e.getCoalescedEvents?.().length ? e.getCoalescedEvents() : [e]) {
      const [x, y] = vStran(ev);
      const p = poteza._tip === "pen" ? (ev.pressure > 0 ? ev.pressure : 0.5) : 0.5;
      const z = poteza.pts[poteza.pts.length - 1];
      if (z && Math.hypot(x - z[0], y - z[1]) < 0.15) continue;
      const g = zgladi(z, x, y, poteza._tip === "pen" ? 0.45 : 0.3);
      poteza.pts.push([g[0], g[1], p]);
    }
    narisi();
  }
  platno.addEventListener("pointermove", (e) => {
    if (poteza && e.pointerId === poteza._id) dodaj(e);
  });
  const konec = (e, preklici = false) => {
    if (!poteza || e.pointerId !== poteza._id) return;
    const s = poteza;
    poteza = null;
    const { _id, _tip, ...cista } = s;
    if (preklici || !cista.pts.length || !uskladi()) return narisi();
    if (!pogon.dodajPoteze(b.i, razdeli(cista))) return (narisi(), obSporocilo(t("zv.sel.full")));
    narisi();
    // konec poteze v desni četrtini okna: po premoru okvir pol širine naprej
    const [kx] = cista.pts[cista.pts.length - 1];
    if (kx > b.x + b.w * DESNO) premik = setTimeout(() => ((premik = 0), uskladi() && pojdi(naprej(b, b.w / 2, strani.length, mere))), PREMOR_MS);
    if (cakaVelikost) ((cakaVelikost = false), prilagodi());
  };
  platno.addEventListener("pointerup", (e) => konec(e));
  platno.addEventListener("pointercancel", (e) => konec(e, true));
  el.addEventListener("click", (e) => {
    const g = e.target.closest("button");
    if (g?.hasAttribute("data-pv-zapri")) return obZapri();
    if (!g || !uskladi()) return;
    if (g.hasAttribute("data-pv-nazaj")) postavi(nazaj(b));
    else if (g.hasAttribute("data-pv-naprej")) pojdi(naprej(b, b.w / 2, strani.length, mere));
    else if (g.hasAttribute("data-pv-vrsta")) pojdi(novaVrsta(b, strani.length, mere));
  });
  // Nova velikost okna (vrtenje, naslovna vrstica v Safariju): okvir obdrži lego, le širina se prilagodi. Med potezo
  // počaka do njenega konca (ena poteza, ena preslikava).
  let cakaVelikost = false;
  function prilagodi() {
    if (!uskladi()) return;
    velikost();
    const f = ch / VISINA;
    // stran: do desnega roba strani; neskončna tabla: v stolpcu okvirja
    const [levo, W] = b.s0 != null ? [b.s0, b.s0 + STOLPEC] : [0, mere(b.i)[0]];
    const w = Math.min(W - levo - 2 * ROB, cw / f);
    postavi({ ...b, f, w, x: Math.max(levo + ROB, Math.min(W - ROB - w, b.x)) });
  }
  const ro = new ResizeObserver(() => {
    if (!b) return;
    if (poteza) cakaVelikost = true;
    else prilagodi();
  });
  // začetek: okvir na vrhu vidnega dela strani
  velikost();
  const v = pogon.vidnoZgoraj();
  postavi(okvirZa(v.i, v.x, v.y, cw, ch, mere));
  ro.observe(platno);
  return {
    el,
    get okvir() {
      return b;
    },
    // po razveljavi, spremembi strani ali premiku drugje: znova izriši
    osvezi() {
      if (uskladi()) narisi();
    },
    unici() {
      prekliciPremik();
      ro.disconnect();
      pogon.nastaviPovecavo(null);
      el.remove();
    },
  };
}
