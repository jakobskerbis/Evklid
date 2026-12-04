// Predstavitev in laserski kazalec (ideja 42): zvezek čez cel zaslon, ena stran naenkrat (prilegana zaslonu), brez
// orodij. Pisalo, prst ali miška rišejo laserski kazalec: rdeča sled, ki v trenutku zbledi in se ne shrani (na strani se
// nič ne spremeni). Naprej in nazaj: gumba, puščice, PageUp/PageDown in preslednica; Esc ali ✕ konča.

export const LASER = Object.freeze({ zbledi: 700, barva: "#ff2d2d" });

// Sled kazalca: točke s časom; vidne so tiste, mlajše od LASER.zbledi (prozornost pada s starostjo).
export function vidnaSled(tocke, zdaj, zbledi = LASER.zbledi) {
  return tocke.filter((t) => zdaj - t.cas < zbledi).map((t) => ({ ...t, alfa: 1 - (zdaj - t.cas) / zbledi }));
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
  plast.innerHTML = `<canvas class="zv-laser" aria-hidden="true"></canvas><div class="zv-predstavitev-gumbi"><button type="button" class="zv-gumb" data-pr="nazaj" aria-label="${esc(t("zv.present.prev"))}">${icon("chevron-left")}</button><span class="zv-predstavitev-stran" aria-live="polite"></span><button type="button" class="zv-gumb" data-pr="naprej" aria-label="${esc(t("zv.present.next"))}">${icon("chevron-right")}</button><button type="button" class="zv-gumb" data-pr="konec" aria-label="${esc(t("zv.present.end"))}">${icon("x")}</button></div>`;
  oder.parentElement.append(plast);
  const cv = plast.querySelector("canvas");
  const g = cv.getContext("2d");
  const stevec = plast.querySelector(".zv-predstavitev-stran");
  let i = Math.max(0, pogon.tekoca);
  const pokazi = () => {
    i = Math.max(0, Math.min(n() - 1, i));
    pogon.predstavi(i);
    stevec.textContent = t("zv.present.page", { i: i + 1, n: n() });
    plast.querySelector('[data-pr="nazaj"]').disabled = i === 0;
    plast.querySelector('[data-pr="naprej"]').disabled = i >= n() - 1;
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
    g.shadowColor = LASER.barva;
    g.shadowBlur = 12;
    for (let k = 1; k < vidne.length; k++) {
      const a = vidne[k - 1], b = vidne[k];
      if (b.cas - a.cas > 80 || b.poteza !== a.poteza) continue; // nova poteza: brez črte čez zaslon
      g.globalAlpha = b.alfa;
      g.strokeStyle = LASER.barva;
      g.lineWidth = 6;
      g.beginPath();
      g.moveTo(a.x, a.y);
      g.lineTo(b.x, b.y);
      g.stroke();
    }
    const zadnja = vidne[vidne.length - 1];
    if (zadnja && kazem) {
      g.globalAlpha = 1;
      g.fillStyle = LASER.barva;
      g.beginPath();
      g.arc(zadnja.x, zadnja.y, 7, 0, Math.PI * 2);
      g.fill();
    }
    g.globalAlpha = 1;
    if (tocke.length || kazem) raf = requestAnimationFrame(risi);
  };
  let kazem = false;
  let poteza = 0;
  const tocka = (e) => {
    const r = cv.getBoundingClientRect();
    tocke.push({ x: e.clientX - r.left, y: e.clientY - r.top, cas: performance.now(), poteza });
    if (!raf) raf = requestAnimationFrame(risi);
  };
  cv.addEventListener("pointerdown", (e) => {
    e.preventDefault();
    cv.setPointerCapture?.(e.pointerId);
    kazem = true;
    poteza++;
    tocka(e);
  });
  cv.addEventListener("pointermove", (e) => {
    if (!kazem && e.pointerType !== "mouse") return;
    for (const x of e.getCoalescedEvents?.() || [e]) tocka(x);
  });
  for (const d of ["pointerup", "pointercancel", "pointerleave"]) cv.addEventListener(d, () => (kazem = false));
  // brez pomika strani in povečave s prsti med predstavitvijo
  cv.addEventListener("touchstart", (e) => e.preventDefault(), { passive: false });
  cv.addEventListener("wheel", (e) => e.preventDefault(), { passive: false });
  const tipke = (e) => {
    const k = e.key;
    if (k === "Escape") return e.preventDefault(), e.stopPropagation(), konec();
    if (["ArrowRight", "ArrowDown", "PageDown", " "].includes(k)) (i++, pokazi());
    else if (["ArrowLeft", "ArrowUp", "PageUp"].includes(k)) (i--, pokazi());
    else if (k === "Home") ((i = 0), pokazi());
    else if (k === "End") ((i = n() - 1), pokazi());
    else return;
    e.preventDefault();
    e.stopPropagation();
  };
  document.addEventListener("keydown", tipke, true);
  plast.querySelector('[data-pr="nazaj"]').addEventListener("click", () => (i--, pokazi()));
  plast.querySelector('[data-pr="naprej"]').addEventListener("click", () => (i++, pokazi()));
  plast.querySelector('[data-pr="konec"]').addEventListener("click", () => konec());
  // čez cel zaslon, kjer gre (iPhone ne zna: tam zapolni okno); izhod iz celega zaslona konča predstavitev
  const preoblikuj = () => (velikost(), pokazi());
  const obIzhodu = () => {
    if (!document.fullscreenElement) konec();
    else preoblikuj();
  };
  addEventListener("resize", preoblikuj);
  let celZaslon = false;
  if (koren.requestFullscreen && !document.fullscreenElement) {
    koren
      .requestFullscreen({ navigationUI: "hide" })
      .then(() => {
        celZaslon = true;
        document.addEventListener("fullscreenchange", obIzhodu);
        preoblikuj();
      })
      .catch(() => {});
  }
  // velikost odra se spremeni (orodja skrita): prilagodi po izrisu
  requestAnimationFrame(preoblikuj);
  plast.querySelector('[data-pr="naprej"]').focus({ preventScroll: true });
  let koncano = false;
  function konec() {
    if (koncano) return;
    koncano = true;
    document.removeEventListener("keydown", tipke, true);
    document.removeEventListener("fullscreenchange", obIzhodu);
    removeEventListener("resize", preoblikuj);
    cancelAnimationFrame(raf);
    if (celZaslon && document.fullscreenElement) document.exitFullscreen?.().catch(() => {});
    plast.remove();
    koren.classList.remove("zv-predstavitev");
    pogon.predstavi(null);
    pogon.pojdiNaStran(i);
    prej?.focus?.({ preventScroll: true });
    obKoncu(i);
  }
  return { konec };
}
