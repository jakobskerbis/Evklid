// Zvezek, del risalnega pogona (iz stran.js ustvariPogon): ravnilo, šestilo in kotomer na strani (premik, zasuk, postavitev
// in napis kota). Stanje pogona pride prek ur (getterji in setterji v stran.js).
import { pripniRazpon, pripniTocko, pripniKotRavnila, RAVNILO, KARO, SESTILO, MM, KOTOMER } from "./oblike.js";

export function ustvariPripomocke(ur) {
  // Ravnilo in kotomer s prsti: en prst premika, dva vrtita (pripne na 15°). Šestilo: prst na središču ga premakne
  // (na karu na presečišče), prst na ročaju spremeni razpon (na cel milimeter).
  function premakniRavnilo() {
    const v = ur.ravniloVlek, c = v.cilj;
    const z = ur.sredinaKretnje(v.ids);
    const p = v.prej;
    if (z.n !== p.n) return void (v.prej = { ...z, kot: koti(v.ids) });
    if (v.nacin === "razpon") {
      const [x, y] = ur.vSvet(z.cx, z.cy);
      c.r = pripniRazpon(Math.hypot(x - c.x, y - c.y));
    } else if (v.nacin === "sestilo") {
      v.surov.x += (z.cx - p.cx) / ur.kam.s;
      v.surov.y += (z.cy - p.cy) / ur.kam.s;
      const i = ur.stranPri(v.surov.x, v.surov.y);
      const na = i >= 0 && ur.naKaru(i);
      const [x, y] = na ? pripniTocko([v.surov.x - ur.ox(i), v.surov.y - ur.oy(i)]) : [v.surov.x, v.surov.y];
      [c.x, c.y] = na ? [x + ur.ox(i), y + ur.oy(i)] : [x, y];
    } else {
      c.x += (z.cx - p.cx) / ur.kam.s;
      c.y += (z.cy - p.cy) / ur.kam.s;
      if (z.n > 1) {
        const k = koti(v.ids);
        v.surovKot += k - p.kot;
        c.kot = pripniKotRavnila(v.surovKot);
        z.kot = k;
      }
    }
    v.prej = { ...z, kot: z.kot ?? p.kot };
    postaviRavnilo();
  }
  const koti = (ids) => {
    const [a, b] = ids.map((id) => ur.kazalci.get(id));
    return a && b ? Math.atan2(b.y - a.y, b.x - a.x) : 0;
  };
  function postaviRavnilo() {
    postaviSestilo();
    postaviKotomer();
    ur.ravniloEl.hidden = !ur.ravnilo;
    if (!ur.ravnilo) return;
    const s = ur.kam.s;
    const w = RAVNILO.dolzina * s, h = RAVNILO.sirina * s;
    const cx = (ur.ravnilo.x - ur.kam.x) * s, cy = (ur.ravnilo.y - ur.kam.y) * s;
    Object.assign(ur.ravniloEl.style, { width: `${w}px`, height: `${h}px`, transform: `translate(${cx - w / 2}px, ${cy - h / 2}px) rotate(${ur.ravnilo.kot}rad)` });
    const mm = (KARO / 5) * s;
    ur.ravniloEl.style.setProperty("--zv-mm", `${mm}px`); // 1 mm na zaslonu (oznake na ravnilu)
    ur.ravniloEl.style.setProperty("--zv-mal", `${mm < 3 ? mm * 5 : mm}px`); // pri majhni povečavi samo pol centimetra

  }
  function postaviSestilo() {
    ur.sestiloEl.hidden = !ur.sestilo;
    if (!ur.sestilo) return;
    const s = ur.kam.s, r = ur.sestilo.r, rob = SESTILO.rob / s; // ročaj ostane dosegljiv tudi pri majhni povečavi
    const w = 2 * (r + rob) * s;
    const cx = (ur.sestilo.x - ur.kam.x) * s, cy = (ur.sestilo.y - ur.kam.y) * s;
    Object.assign(ur.sestiloEl.style, { width: `${w}px`, height: `${w}px`, transform: `translate(${cx - w / 2}px, ${cy - w / 2}px)` });
    const cm = (r / (10 * MM)).toFixed(1).replace(".", ur.decVejica ? "," : ".");
    if (ur.sestiloEl.dataset.r !== `${r},${s}`) {
      ur.sestiloEl.dataset.r = `${r},${s}`;
      const m = r + rob, k = rob * 0.45;
      ur.sestiloEl.innerHTML = `<svg viewBox="${-m} ${-m} ${2 * m} ${2 * m}" aria-hidden="true">
        <circle class="zv-s-krog" r="${r}" vector-effect="non-scaling-stroke"/>
        <line class="zv-s-krak" x1="0" y1="0" x2="${r}" y2="0" vector-effect="non-scaling-stroke"/>
        <circle class="zv-s-sredisce" r="${k * 0.5}"/><circle class="zv-s-rocaj" cx="${r}" r="${k}"/>
      </svg><span class="zv-s-razpon" style="left:${50 + (r / 2 / m) * 50}%">${cm} cm</span>`;
    }
    ur.sestiloEl.dataset.razpon = cm;
  }
  function postaviKotomer() {
    ur.kotomerEl.hidden = !ur.kotomer;
    if (!ur.kotomer) return;
    const s = ur.kam.s, m = KOTOMER.r + ur.ROB_KOTOMERA;
    const cx = (ur.kotomer.x - ur.kam.x) * s, cy = (ur.kotomer.y - ur.kam.y) * s;
    Object.assign(ur.kotomerEl.style, {
      width: `${2 * m * s}px`,
      height: `${(m + ur.ROB_KOTOMERA) * s}px`,
      transformOrigin: `${m * s}px ${m * s}px`,
      transform: `translate(${cx - m * s}px, ${cy - m * s}px) rotate(${ur.kotomer.kot}rad)`,
    });
  }
  // Med risanjem iz središča kotomera: stopinje ob konici kotomera (na papirju jih učenec prebere s skale).
  function pokaziKot(st) {
    const el = ur.kotomerEl.querySelector(".zv-k-kot");
    el.hidden = st === null;
    if (st !== null) el.textContent = `${st}°`;
    // oznaka se vrti s kotomerom: obrnjen kotomer (spodaj navzgor) jo obrne nazaj pokonci
    const k = (((ur.kotomer?.kot || 0) % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
    el.style.transform = `translateX(-50%)${k > Math.PI / 2 && k < (3 * Math.PI) / 2 ? " rotate(180deg)" : ""}`;
    ur.kotomerEl.dataset.kot = st ?? "";
  }
  return { premakniRavnilo, koti, postaviRavnilo, pokaziKot };
}
