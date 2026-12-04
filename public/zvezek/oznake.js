// Oznake zapisov (funkcija 23): učenec z lasom označi del strani kot »Ponovi«, »Vprašaj učitelja« ali »Pomembno«.
// Oznaka je živ predmet { vrsta: "oznaka", id, x, y, v, vnos, c, ob } (vnos = vrsta oznake, x levi rob, y sredina
// vrstice, v višina, ob = [x0, y0, x1, y1] označeni del strani za izrez v kazalu): značka nad levim zgornjim kotom
// izbora. Kazalo našteje vse označene zapise zvezka in skoči nanje, iskanje najde stran po imenu oznake. Radirka oznako zbriše kot namig (Razveljavi jo vrne).
export const OZNAKE = Object.freeze(["ponovi", "vprasaj", "pomembno"]);
export const BARVE_OZNAK = Object.freeze({ ponovi: "#E65100", vprasaj: "#7B1FA2", pomembno: "#C62828" });
export const IKONE_OZNAK = Object.freeze({ ponovi: "repeat", vprasaj: "circle-help", pomembno: "star" });
export const V_OZNAKE = 20; // višina značke v točkah strani
export const jeOznaka = (v) => OZNAKE.includes(v);
export const imeOznake = (v, t) => t(`zv.tag.${v}`);

// Mesto značke za izbor z okvirjem ok (točke strani): nad levim zgornjim kotom, ob vrhu strani pod izborom.
export function mestoOznake(ok, { sirina = 800 } = {}) {
  const x = Math.max(4, Math.min(sirina - 140, Math.round(ok.x0)));
  const nad = ok.y0 - V_OZNAKE / 2 - 4;
  const y = nad >= V_OZNAKE / 2 + 2 ? nad : ok.y1 + V_OZNAKE / 2 + 4;
  const z = (n) => Math.round(n * 10) / 10;
  return { x, y: z(y), v: V_OZNAKE, ob: [z(ok.x0), z(ok.y0), z(ok.x1), z(ok.y1)] };
}

// Vsi označeni zapisi zvezka po vrsti oznak in strani: [{ i, p }].
export function seznamOznak(strani) {
  const out = [];
  strani.forEach((st, i) => {
    for (const p of st.predmeti || []) if (p.vrsta === "oznaka" && jeOznaka(p.vnos)) out.push({ i, p });
  });
  return out.sort((a, b) => OZNAKE.indexOf(a.p.vnos) - OZNAKE.indexOf(b.p.vnos) || a.i - b.i || a.p.y - b.p.y);
}

// Značka na strani (element živega predmeta).
export function izrisiOznako(el, p, { t, icon }) {
  el.style.setProperty("--zv-oznaka", BARVE_OZNAK[p.vnos] || BARVE_OZNAK.pomembno);
  el.style.height = `${p.v || V_OZNAKE}px`;
  el.setAttribute("aria-label", t("zv.tag.label", { ime: imeOznake(p.vnos, t) }));
  el.innerHTML = `${icon(IKONE_OZNAK[p.vnos] || "flag")}<span>${t(`zv.tag.${p.vnos}`).replace(/[&<>"]/g, (c) => `&#${c.charCodeAt(0)};`)}</span>`;
}

// Seznam »Označeno« v kazalu: skupine po vrsti oznake, vsak vnos skoči na stran in mesto oznake.
export function htmlSeznamaOznak(strani, { esc, t, icon }) {
  const vse = seznamOznak(strani);
  if (!vse.length) return `<p class="muted">${esc(t("zv.tag.empty"))}</p>`;
  return OZNAKE.filter((v) => vse.some((o) => o.p.vnos === v))
    .map((v) => {
      const moje = vse.filter((o) => o.p.vnos === v);
      return `<div class="zv-oznake-skupina" style="--zv-oznaka:${BARVE_OZNAK[v]}"><h4>${icon(IKONE_OZNAK[v])}<span>${esc(imeOznake(v, t))}</span> <span class="muted">(${moje.length})</span></h4><ol class="zv-kazalo">${moje
        .map((o) => `<li><button type="button" class="zv-kazalo-vnos zv-oznaka-vnos" data-zv-na-stran="${o.i}" data-zv-y="${Math.round(o.p.y)}" aria-label="${esc(`${imeOznake(v, t)}, ${t("zv.tab.page", { n: o.i + 1 })}`)}">${o.p.ob ? `<canvas class="zv-oznaka-izrez" data-zv-izrez="${o.i}:${esc(o.p.id)}" aria-hidden="true"></canvas>` : `<span class="zv-kazalo-ime">${esc(imeOznake(v, t))}</span>`}<span class="zv-kazalo-st">${esc(t("zv.tab.page", { n: o.i + 1 }))}</span></button></li>`)
        .join("")}</ol></div>`;
    })
    .join("");
}
