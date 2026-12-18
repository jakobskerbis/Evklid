// Zvezek, del urejevalnika (iz zvezek.js odpriZvezek): točke na grafu (ideja 7) in drsniki parametrov ter pogleda
// (ideja 6, ideja 39). Stanje urejevalnika pride prek ur (getterji v zvezek.js).
import { MAX_OZNAK, noviId } from "./evklid.js";
import { ZASUK } from "./ploskev.js";

export function ustvariDrsnike(ur) {
  // Točke na grafu (ideja 7, j 3. 12. 2026): dotik ničle, presečišča ali teme jo označi s koordinatami, ponoven dotik
  // oznako odstrani (en korak zgodovine). Vrne true, ko je dotik zadel točko (pika se ne nariše).
  function dotikGrafa(i, p, x, y, r) {
    if (ur.samoBranje) return false;
    let naj = null;
    let d = r;
    for (const t of ur.tockeGrafov.get(p) || []) {
      const e = Math.hypot(t.px - x, t.py - y);
      if (e <= d) (d = e), (naj = t);
    }
    if (!naj) return false;
    const oz = p.oz?.includes(naj.k) ? p.oz.filter((k) => k !== naj.k) : [...(p.oz || []), naj.k].slice(-MAX_OZNAK);
    const { oz: _, ...brez } = p;
    ur.pogon.zamenjajPredmet(p, { ...brez, id: noviId(), ...(oz.length ? { oz } : {}) });
    return true;
  }
  // Drsnik na grafu (ideja 6, j 3. 12. 2026): y = a·x² ima pod grafom drsnik za a; graf se riše sproti, spuščen
  // drsnik zapiše novo vrednost (en korak zgodovine). Korak 1/10000, prikaz na 2 decimalki (j 12. 11.).
  // drsniki parametrov grafa (ideja 6); pogled: drsnika zasuka in nagiba 3D ploskve (ideja 39), zapišeta p.r3
  function dodajDrsnike(el, p, parametri, narisi, { pogled = false } = {}) {
    const par = { ...parametri };
    const zapis = (v) => v.toFixed(2).replace(".", p.c !== 0 ? "," : ".").replace("-", "−");
    const ime = pogled ? (l) => ur.t(l === "a" ? "zv.graph3d.turn" : "zv.graph3d.tilt") : (l) => l;
    const napis = (l, v) => (pogled ? `${ime(l)} ${String(Math.round(v)).replace("-", "−")}°` : `${l} = ${zapis(v)}`);
    const box = document.createElement("div");
    box.className = "zv-drsniki";
    box.innerHTML = Object.entries(par)
      .map(([l, v]) => {
        const meja = Math.max(10, Math.ceil(Math.abs(v) * 2));
        const [min, max, korak] = pogled ? (l === "a" ? [ZASUK.aMin, ZASUK.aMax, 1] : [ZASUK.eMin, ZASUK.eMax, 1]) : [-meja, meja, 0.0001];
        return `<label class="zv-drsnik"><span data-ime="${ur.esc(l)}">${ur.esc(napis(l, v))}</span><input type="range" data-par="${ur.esc(l)}" min="${min}" max="${max}" step="${korak}" value="${v}" aria-label="${ur.esc(pogled ? ime(l) : ur.t("zv.slider", { ime: l }))}" aria-valuetext="${ur.esc(napis(l, v))}"></label>`;
      })
      .join("");
    // dotik drsnika ne začne poteze na strani; dlan ob pisalu (iPad) pa drsnika ne premakne: gre na stran, kjer jo
    // pogon zavrne kot dlan
    const dlan = (e) => (e.type === "touchstart" || e.pointerType === "touch") && ur.pogon.peroNedavno();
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
      ur.pogon.zamenjajPredmet(p, nov);
      if (!fokus) return;
      const konec = Date.now() + 3000;
      const najdi = () => {
        const x = ur.platno.querySelector(`[data-pid="${CSS.escape(nov.id)}"] .zv-drsniki [data-par="${CSS.escape(fokus)}"]`);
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
  return { dotikGrafa, dodajDrsnike };
}
