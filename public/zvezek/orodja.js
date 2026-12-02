// Zvezek: vrstica orodij (pero, označevalnik, radirka, ravnilo, barve, debeline, razveljavi in ponovi).
// Izbira orodja ostane na napravi (localStorage evklid.zvezek.orodja; ni osebni podatek).
import { PERO_BARVE, UCENCEVE_BARVE, OZN_BARVA } from "./poteza.js";

const KLJUC = "evklid.zvezek.orodja";
// Lucide nima označevalnika v naboru aplikacije (public/icons.js): majhna lastna risba v istem slogu.
const OZN_IKONA = `<svg class="i" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 11-6 6v3h9l3-3"/><path d="m22 12-4.6 4.6a2 2 0 0 1-2.8 0l-5.2-5.2a2 2 0 0 1 0-2.8L14 4"/></svg>`;

function preberi() {
  try {
    const v = JSON.parse(localStorage.getItem(KLJUC) || "{}");
    return {
      orodje: ["pero", "oznacevalec", "radirka"].includes(v.orodje) ? v.orodje : "pero",
      barva: UCENCEVE_BARVE.includes(v.barva) ? v.barva : "modra",
      debelina: v.debelina === 1 ? 1 : 0,
    };
  } catch {
    return { orodje: "pero", barva: "modra", debelina: 0 };
  }
}

// el: orodja in barve; elZ: razveljavi in ponovi (v glavi, da vrstica orodij na telefonu ostane v eni vrsti).
export function ustvariOrodja(el, elZ, { t, icon, esc, samoBranje, obRazveljavi, obPonovi, obRavnilo }) {
  const st = preberi();
  let ravnilo = false;
  const shrani = () => {
    try {
      localStorage.setItem(KLJUC, JSON.stringify(st));
    } catch {}
  };
  const gumb = (attrs, vsebina, oznaka) => `<button type="button" class="zv-gumb" ${attrs} aria-label="${esc(oznaka)}" title="${esc(oznaka)}">${vsebina}</button>`;
  el.innerHTML = samoBranje
    ? ""
    : `<div class="zv-skupina" role="group" aria-label="${esc(t("zv.tools"))}">
        ${gumb('data-orodje="pero"', icon("pencil"), t("zv.pen"))}
        ${gumb('data-orodje="oznacevalec"', OZN_IKONA, t("zv.highlighter"))}
        ${gumb('data-orodje="radirka"', icon("eraser"), t("zv.eraser"))}
        ${gumb("data-ravnilo", icon("ruler"), t("zv.ruler"))}
      </div>
      <button type="button" class="zv-gumb zv-slog-gumb" data-slog aria-expanded="false" aria-controls="zv-slog" aria-label="${esc(t("zv.style"))}" title="${esc(t("zv.style"))}"><span class="zv-pika"></span><span class="zv-crta"></span></button>
      <div class="zv-slog" id="zv-slog">
        <div class="zv-skupina zv-barve" role="group" aria-label="${esc(t("zv.style"))}">
          ${UCENCEVE_BARVE.map((b) => gumb(`data-barva="${b}"`, `<span class="zv-pika" style="background:${PERO_BARVE[b]}"></span>`, t(`zv.ink.${b}`))).join("")}
        </div>
        <div class="zv-skupina" role="group">
          ${gumb('data-debelina="0"', '<span class="zv-crta zv-crta-0"></span>', t("zv.thin"))}
          ${gumb('data-debelina="1"', '<span class="zv-crta zv-crta-1"></span>', t("zv.thick"))}
        </div>
      </div>`;
  elZ.innerHTML = samoBranje
    ? ""
    : `${gumb("data-razveljavi disabled", icon("undo-2"), t("zv.undo"))}${gumb("data-ponovi disabled", `<span class="zv-zrcali">${icon("undo-2")}</span>`, t("zv.redo"))}`;
  const osvezi = () => {
    el.querySelectorAll("[data-orodje]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.orodje === st.orodje)));
    el.querySelectorAll("[data-barva]").forEach((b) => b.setAttribute("aria-pressed", String(b.dataset.barva === st.barva)));
    el.querySelectorAll("[data-debelina]").forEach((b) => b.setAttribute("aria-pressed", String(Number(b.dataset.debelina) === st.debelina)));
    el.querySelector("[data-ravnilo]")?.setAttribute("aria-pressed", String(ravnilo));
    el.querySelector(".zv-barve")?.toggleAttribute("hidden", st.orodje !== "pero");
    // Telefon: barva in debelina sta pod enim gumbom (zv-slog-gumb kaže trenutno izbiro, okence zv-slog izbiro).
    const sg = el.querySelector("[data-slog]");
    if (sg) {
      sg.querySelector(".zv-pika").style.background = st.orodje === "oznacevalec" ? OZN_BARVA : PERO_BARVE[st.barva];
      sg.querySelector(".zv-crta").className = `zv-crta zv-crta-${st.debelina}`;
    }
  };
  const odpriSlog = (da) => {
    el.classList.toggle("zv-slog-odprt", da);
    el.querySelector("[data-slog]")?.setAttribute("aria-expanded", String(da));
  };
  // Dotik zunaj okenca ga zapre.
  const zunaj = (e) => el.classList.contains("zv-slog-odprt") && !e.target.closest?.(".zv-slog, [data-slog]") && odpriSlog(false);
  document.addEventListener("pointerdown", zunaj, true);
  const klik = (e) => {
    const b = e.target.closest("button");
    if (!b) return;
    if (b.hasAttribute("data-slog")) return odpriSlog(!el.classList.contains("zv-slog-odprt"));
    if (b.dataset.barva || b.dataset.debelina) odpriSlog(false);
    if (b.dataset.orodje) st.orodje = b.dataset.orodje;
    else if (b.dataset.barva) (st.barva = b.dataset.barva), (st.orodje = "pero");
    else if (b.dataset.debelina) st.debelina = Number(b.dataset.debelina);
    else if (b.hasAttribute("data-razveljavi")) return obRazveljavi();
    else if (b.hasAttribute("data-ponovi")) return obPonovi();
    else if (b.hasAttribute("data-ravnilo")) ravnilo = obRavnilo();
    shrani();
    osvezi();
  };
  el.addEventListener("click", klik);
  elZ.addEventListener("click", klik);
  osvezi();
  return {
    nastavitve: () => ({ orodje: st.orodje, barva: st.barva, debelina: st.debelina }),
    zgodovina(lahkoR, lahkoP) {
      const r = elZ.querySelector("[data-razveljavi]");
      const p = elZ.querySelector("[data-ponovi]");
      if (r) r.disabled = !lahkoR;
      if (p) p.disabled = !lahkoP;
    },
    unici: () => document.removeEventListener("pointerdown", zunaj, true),
    // Dvojni dotik s prstom: pero ↔ radirka.
    preklopiRadirko() {
      st.orodje = st.orodje === "radirka" ? "pero" : "radirka";
      shrani();
      osvezi();
    },
  };
}
