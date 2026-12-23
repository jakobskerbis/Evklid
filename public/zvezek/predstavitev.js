// Predstavitev in laserski kazalec (ideja 42): zvezek čez cel zaslon, ena stran naenkrat (prilegana zaslonu), brez
// orodij. Pisalo, prst ali miška rišejo laserski kazalec: rdeča sled, ki v trenutku zbledi in se ne shrani (na strani se
// nič ne spremeni). Naprej in nazaj: gumba, puščice, PageUp/PageDown in preslednica; Esc ali ✕ konča. Druge tipke
// (Razveljavi, Izbriši, Prilepi …) med predstavitvijo ne pridejo do strani.
import { zadrziFokus } from "../fokus-okna.js";

export const LASER = Object.freeze({ zbledi: 700, barva: "#ff2d2d" });

// Sled kazalca: točke s časom; vidne so tiste, mlajše od LASER.zbledi (prozornost pada s starostjo).
export function vidnaSled(tocke, zdaj, zbledi = LASER.zbledi) {
  return tocke.filter((t) => zdaj - t.cas < zbledi).map((t) => ({ ...t, alfa: 1 - (zdaj - t.cas) / zbledi }));
}

// Daljice sledi: vsaka točka se poveže s prejšnjo točko ISTE poteze (dva prsta hkrati: točke se v seznamu izmenjujejo,
// AUDIT-231), ne s sosedom v seznamu; po premoru več kot 80 ms brez črte. Vrne [[a, b], …] in zadnjo točko vsake poteze.
export function daljiceSledi(vidne, premor = 80) {
  const zadnja = new Map();
  const daljice = [];
  for (const b of vidne) {
    const a = zadnja.get(b.poteza);
    if (a && b.cas - a.cas <= premor) daljice.push([a, b]);
    zadnja.set(b.poteza, b);
  }
  return { daljice, zadnja };
}

/**
 * koren: .zv-urejevalnik; pogon: stran.js (predstavi, tekoca, pojdiNaStran); n(): število strani; t, icon, esc.
 * Vrne { konec() }.
 */
export function zacniPredstavitev(koren, { pogon, n, t, icon, esc, obKoncu = () => {} }) {
  const oder = koren.querySelector(".zv-platno");
  const prej = document.activeElement;
  koren.classList.add("zv-predstavitev");
  const plast = document.createElement("div");
  plast.className = "zv-predstavitev-plast";
  plast.setAttribute("role", "dialog");
  plast.setAttribute("aria-modal", "true");
  plast.setAttribute("aria-label", t("zv.present.start"));
  plast.innerHTML = `<canvas class="zv-laser" aria-hidden="true"></canvas><div class="zv-predstavitev-gumbi"><button type="button" class="zv-gumb" data-pr="nazaj" aria-label="${esc(t("zv.present.prev"))}">${icon("chevron-left")}</button><span class="zv-predstavitev-stran" aria-live="polite"></span><button type="button" class="zv-gumb" data-pr="naprej" aria-label="${esc(t("zv.present.next"))}">${icon("chevron-right")}</button><button type="button" class="zv-gumb" data-pr="konec" aria-label="${esc(t("zv.present.end"))}">${icon("x")}</button></div>`;
  oder.parentElement.append(plast);
  const cv = plast.querySelector("canvas");
  const g = cv.getContext("2d");
  const stevec = plast.querySelector(".zv-predstavitev-stran");
  let i = Math.max(0, pogon.tekoca);
  let koncano = false;
  let prikazana = -1;
  const pokazi = () => {
    if (koncano) return;
    i = Math.max(0, Math.min(n() - 1, i));
    // nova stran: sled s prejšnje ne ostane (pregled #1515); »Naprej« na zadnji strani ne briše
    if (i !== prikazana && prikazana >= 0) pocistiSled();
    prikazana = i;
    pogon.predstavi(i);
    stevec.textContent = t("zv.present.page", { i: i + 1, n: n() });
    const a = document.activeElement;
    plast.querySelector('[data-pr="nazaj"]').disabled = i === 0;
    plast.querySelector('[data-pr="naprej"]').disabled = i >= n() - 1;
    // gumb s fokusom je postal onemogočen (prva ali zadnja stran): fokus na drugi gumb, ne na body
    if (a?.disabled && plast.contains(a)) (plast.querySelector(`[data-pr="${a.dataset.pr === "naprej" ? "nazaj" : "naprej"}"]:not([disabled])`) || plast.querySelector('[data-pr="konec"]')).focus({ preventScroll: true });
  };
  // laser: točke sledi v koordinatah zaslona, risanje le, dokler je kaj vidnega
  let tocke = [];
  let raf = 0;
  const velikost = () => {
    const r = cv.getBoundingClientRect();
    const dpr = Math.min(3, devicePixelRatio || 1);
    cv.width = Math.round(r.width * dpr);
    cv.height = Math.round(r.height * dpr);
    g.setTransform(dpr, 0, 0, dpr, 0, 0);
  };
  const risi = () => {
    raf = 0;
    const zdaj = performance.now();
    const vidne = vidnaSled(tocke, zdaj);
    tocke = tocke.filter((t) => zdaj - t.cas < LASER.zbledi);
    g.clearRect(0, 0, cv.width, cv.height);
    g.lineCap = "round";
    g.lineJoin = "round";
    // e-papir: črna sled brez sija in brez postopnega bledenja (zaslon se ne osvežuje 60-krat na sekundo)
    const ep = document.body.classList.contains("zv-epapir");
    const barva = ep ? "#000" : LASER.barva;
    g.shadowColor = barva;
    g.shadowBlur = ep ? 0 : 12;
    const { daljice, zadnja } = daljiceSledi(vidne);
    for (const [a, b] of daljice) {
      g.globalAlpha = ep ? 1 : b.alfa;
      g.strokeStyle = barva;
      g.lineWidth = 6;
      g.beginPath();
      g.moveTo(a.x, a.y);
      g.lineTo(b.x, b.y);
      g.stroke();
    }
    // pika na koncu vsake pritisnjene poteze (vsak prst svojo; miška brez pritiska je brez pike)
    g.globalAlpha = 1;
    g.fillStyle = barva;
    for (const k of aktivni.values()) {
      const z = zadnja.get(k);
      if (!z) continue;
      g.beginPath();
      g.arc(z.x, z.y, 7, 0, Math.PI * 2);
      g.fill();
    }
    g.globalAlpha = 1;
    // le dokler je kaj vidnega: mirujoče pritisnjeno pisalo ne vrti zanke (nov premik jo spet zažene)
    if (tocke.length) raf = requestAnimationFrame(risi);
  };
  function pocistiSled() {
    tocke = [];
    cancelAnimationFrame(raf);
    raf = 0;
    g.clearRect(0, 0, cv.width, cv.height);
    // poteza, ki teče, se na novi strani nadaljuje kot nova (brez črte s prejšnje strani)
    for (const k of aktivni.keys()) aktivni.set(k, ++poteza);
    if (miska) miska = ++poteza;
  }
  // vsak prst ali pisalo svoja poteza (dlan ob pisalu ne prekine sledi); dotiki prstov se med pisalom ne štejejo
  const aktivni = new Map(); // pointerId → številka poteze
  const prsti = new Set(); // pointerId pritisnjenih prstov (dlan pred pisalom, AUDIT-231)
  let poteza = 0;
  let pisalo = 0;
  let penGor = -Infinity; // zadnji dvig pisala: dotik tik za njim (1,5 s) je dlan (urejevalnik, stran.js, šteje od pritiska)
  const tocka = (e, k) => {
    const r = cv.getBoundingClientRect();
    tocke.push({ x: e.clientX - r.left, y: e.clientY - r.top, cas: performance.now(), poteza: k });
    if (!raf) raf = requestAnimationFrame(risi);
  };
  cv.addEventListener("pointerdown", (e) => {
    e.preventDefault();
    if (e.pointerType === "touch" && (pisalo || performance.now() - penGor < 1500)) return;
    if (e.pointerType === "pen") {
      pisalo++;
      // dlan je pristala pred pisalom: njena sled se zavrže in ne riše naprej (kot v urejevalniku, stran.js)
      for (const id of prsti) {
        tocke = tocke.filter((t) => t.poteza !== aktivni.get(id));
        aktivni.delete(id);
      }
      prsti.clear();
    }
    if (e.pointerType === "touch") prsti.add(e.pointerId);
    cv.setPointerCapture?.(e.pointerId);
    aktivni.set(e.pointerId, ++poteza);
    tocka(e, poteza);
  });
  let miska = 0;
  cv.addEventListener("pointermove", (e) => {
    let k = aktivni.get(e.pointerId);
    // miška brez pritiska tudi kaže (kot laserski kazalec na računalniku)
    if (k == null && e.pointerType === "mouse") k = miska ||= ++poteza;
    if (k == null) return;
    for (const x of e.getCoalescedEvents?.() || [e]) tocka(x, k);
  });
  for (const d of ["pointerup", "pointercancel", "pointerleave"])
    cv.addEventListener(d, (e) => {
      if (d === "pointerleave" && e.pointerType !== "mouse") return;
      prsti.delete(e.pointerId);
      if (aktivni.delete(e.pointerId) && e.pointerType === "pen") (pisalo = Math.max(0, pisalo - 1)), (penGor = performance.now());
      if (e.pointerType === "mouse") miska = 0;
    });
  // brez pomika strani in povečave s prsti med predstavitvijo
  cv.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  cv.addEventListener("wheel", (e) => e.preventDefault(), { passive: false });
  const tipke = (e) => {
    const k = e.key;
    // okno nad predstavitvijo (zaklep profila, »Profil je odprt drugje«): tipke so njegove (geslo)
    if (!plast.contains(e.target) && e.target?.closest?.('input, textarea, select, [contenteditable="true"], [role="dialog"], dialog')) return;
    if (k === "Escape") return e.preventDefault(), e.stopPropagation(), konec();
    // Tab (fokus ostane v plasti) in bližnjice brskalnika (Alt+←, ⌘+R …) gredo naprej; Enter na gumbu plasti ga pritisne
    // (✕ konča). Preslednica vedno naprej, ne glede na gumb s fokusom (kot v programih za predstavitve).
    if (k === "Tab" || e.altKey || e.ctrlKey || e.metaKey) {
      if (k !== "Tab") e.stopPropagation(); // ne do urejevalnika (Ctrl+Z, Ctrl+V …)
      return;
    }
    if (k === "Enter" && e.target?.closest?.(".zv-predstavitev-plast button")) return e.stopPropagation();
    if (["ArrowRight", "ArrowDown", "PageDown", " "].includes(k)) (i++, pokazi());
    else if (["ArrowLeft", "ArrowUp", "PageUp"].includes(k)) (i--, pokazi());
    else if (k === "Home") ((i = 0), pokazi());
    else if (k === "End") ((i = n() - 1), pokazi());
    // vse druge tipke (Delete, Backspace, črke …) ne pridejo do strani: na njej se nič ne spremeni
    e.preventDefault();
    e.stopPropagation();
  };
  document.addEventListener("keydown", tipke, true);
  // preslednica sproži gumb ob spustu tipke: na gumbu plasti ga ne sme (že je obrnila stran)
  const spust = (e) => e.key === " " && plast.contains(e.target) && (e.preventDefault(), e.stopPropagation());
  document.addEventListener("keyup", spust, true);
  plast.querySelector('[data-pr="nazaj"]').addEventListener("click", () => (i--, pokazi()));
  plast.querySelector('[data-pr="naprej"]').addEventListener("click", () => (i++, pokazi()));
  plast.querySelector('[data-pr="konec"]').addEventListener("click", () => konec());
  // čez cel zaslon, kjer gre (iPhone ne zna: tam zapolni okno); izhod iz celega zaslona konča predstavitev
  const preoblikuj = () => {
    if (koncano) return;
    velikost();
    pokazi();
  };
  const obIzhodu = () => {
    if (!document.fullscreenElement) konec();
    else preoblikuj();
  };
  addEventListener("resize", preoblikuj);
  // platno kazalca sledi svoji velikosti (iPhone ob obratu sproži resize prezgodaj)
  const opazovalec = typeof ResizeObserver === "function" ? new ResizeObserver(() => !koncano && velikost()) : null;
  opazovalec?.observe(cv);
  let celZaslon = false;
  const odjavi = [];
  if (koren.requestFullscreen && !document.fullscreenElement) {
    koren
      .requestFullscreen({ navigationUI: "hide" })
      .then(() => {
        // predstavitev se je končala, preden je brskalnik prešel na cel zaslon: nazaj iz celega zaslona
        if (koncano) return void (document.fullscreenElement && document.exitFullscreen?.().catch(() => {}));
        celZaslon = true;
        document.addEventListener("fullscreenchange", obIzhodu);
        preoblikuj();
      })
      .catch(() => {});
  } else if (koren.webkitRequestFullscreen && !document.webkitFullscreenElement) {
    // starejši Safari (iPad pred iPadOS 16.4): predpona, brez obljube
    koren.webkitRequestFullscreen();
    celZaslon = true;
    const obIzhoduW = () => (document.webkitFullscreenElement ? preoblikuj() : konec());
    document.addEventListener("webkitfullscreenchange", obIzhoduW);
    odjavi.push(() => {
      document.removeEventListener("webkitfullscreenchange", obIzhoduW);
      if (document.webkitFullscreenElement) document.webkitExitFullscreen?.();
    });
  }
  // velikost odra se spremeni (orodja skrita): prilagodi po izrisu
  const zacetniRaf = requestAnimationFrame(preoblikuj);
  pokazi();
  const sprostiFokus = zadrziFokus(plast, { zacetni: plast.querySelector('[data-pr="naprej"]:not([disabled])') || plast.querySelector('[data-pr="konec"]'), prej });
  function konec() {
    if (koncano) return;
    koncano = true;
    cancelAnimationFrame(zacetniRaf);
    document.removeEventListener("keydown", tipke, true);
    document.removeEventListener("keyup", spust, true);
    document.removeEventListener("fullscreenchange", obIzhodu);
    removeEventListener("resize", preoblikuj);
    cancelAnimationFrame(raf);
    opazovalec?.disconnect();
    for (const f of odjavi.splice(0)) f();
    plast.remove();
    koren.classList.remove("zv-predstavitev");
    // pogled se vrne šele po izhodu iz celega zaslona (✕): na končni velikosti okna, ne na velikosti celega zaslona
    const pogled = () => {
      pogon.predstavi(null);
      pogon.pojdiNaStran(i);
    };
    const izhod = celZaslon && document.fullscreenElement ? document.exitFullscreen?.() : null;
    if (izhod?.then) izhod.then(pogled, pogled);
    else pogled();
    sprostiFokus();
    obKoncu(i);
  }
  return { konec };
}
