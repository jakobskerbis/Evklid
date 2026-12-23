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

// Širina značke v točkah strani (ikona, besedilo, rob); meri(besedilo) = širina besedila v pisavi značke (700 12px),
// brez nje ocena.
export const sirinaZnacke = (ime, meri = null) => Math.ceil((meri ? meri(ime) : ime.length * 7.4) + 12 + 4 + 16 + 4);

// Mesto značke širine w za izbor z okvirjem ok (točke strani), ki ne prekrije ovir (okvirji potez in drugih predmetov,
// [{ x0, y0, x1, y1 }]): nad izborom (desno od značk, ki so tam že), levo ob prvi vrstici, desno ob njej, pod izborom.
// Brez prostega mesta gre nad izbor. ob = označeni del strani (izrez v kazalu, premik z izborom).
// obseg: [x0, y0, x1, y1] strani (privzeto [0, 0, sirina, visina]; neskončna tabla ima lahko negativno izhodišče).
export function mestoOznake(ok, { w = 100, ovire = [], sirina = 800, visina = 1120, obseg = [0, 0, sirina, visina] } = {}) {
  const v = V_OZNAKE;
  const z = (n) => Math.round(n * 10) / 10;
  const [X0, Y0, X1, Y1] = obseg;
  const prosto = (x, y) =>
    x >= X0 + 2 && x + w <= X1 - 2 && y - v / 2 >= Y0 + 2 && y + v / 2 <= Y1 - 2 && !ovire.some((o) => x < o.x1 - 1 && x + w > o.x0 + 1 && y - v / 2 < o.y1 - 1 && y + v / 2 > o.y0 + 1);
  // v vrstici y od x naprej: prvo prosto mesto desno od ovir, ki ga zaprejo (do desnega roba izbora)
  const vVrstici = (x, y, doX) => {
    for (let k = 0; k < 12 && x <= doX; k++) {
      if (prosto(x, y)) return x;
      const ovira = ovire.find((o) => x < o.x1 - 1 && x + w > o.x0 + 1 && y - v / 2 < o.y1 - 1 && y + v / 2 > o.y0 + 1);
      if (!ovira) return null; // rob strani
      x = ovira.x1 + 4;
    }
    return null;
  };
  const x0 = Math.max(X0 + 2, ok.x0);
  const doX = Math.max(x0, ok.x1 + 60); // druga značka gre nad izbor desno od prve, tudi malo čez rob izbora
  const nad = ok.y0 - v / 2 - 3;
  const pod = ok.y1 + v / 2 + 3;
  const prva = ok.y0 + v / 2;
  let m = null;
  let x = vVrstici(x0, nad, doX);
  if (x != null) m = { x, y: nad };
  else if (prosto(ok.x0 - w - 6, prva)) m = { x: ok.x0 - w - 6, y: prva };
  else if (prosto(ok.x1 + 6, prva)) m = { x: ok.x1 + 6, y: prva };
  else if ((x = vVrstici(x0, pod, doX)) != null) m = { x, y: pod };
  else m = { x: Math.min(x0, X1 - w - 2), y: nad >= Y0 + v / 2 + 2 ? nad : pod };
  return { x: z(m.x), y: z(m.y), v, ob: [z(ok.x0), z(ok.y0), z(ok.x1), z(ok.y1)] };
}

// Oznake in povezave (funkcija 24), ki gredo z izborom (premik, povečava, brisanje): njihov označeni del je v okvirju
// izbora.
export const vIzboru = (p, ok, rob = 8) => (p.vrsta === "oznaka" || p.vrsta === "povezava") && Array.isArray(p.ob) && p.ob[0] >= ok.x0 - rob && p.ob[1] >= ok.y0 - rob && p.ob[2] <= ok.x1 + rob && p.ob[3] <= ok.y1 + rob;
// Oznaka p po preslikavi okvirja izbora iz ok v nov (premik in povečava): značka in označeni del z njim.
export function premakniOznako(p, ok, nov) {
  const kx = (nov.x1 - nov.x0) / Math.max(1e-6, ok.x1 - ok.x0), ky = (nov.y1 - nov.y0) / Math.max(1e-6, ok.y1 - ok.y0);
  const X = (x) => Math.round((nov.x0 + (x - ok.x0) * kx) * 10) / 10, Y = (y) => Math.round((nov.y0 + (y - ok.y0) * ky) * 10) / 10;
  // značka ostane enako velika: premakne se njen levi rob in sredina glede na označeni del
  const dx = X(p.ob[0]) - p.ob[0], dy = Y(p.ob[1]) - p.ob[1];
  return { ...p, x: Math.round((p.x + dx) * 10) / 10, y: Math.round((p.y + dy) * 10) / 10, ob: [X(p.ob[0]), Y(p.ob[1]), X(p.ob[2]), Y(p.ob[3])] };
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
        .map((o) => `<li><button type="button" class="zv-kazalo-vnos zv-oznaka-vnos" data-zv-na-stran="${o.i}" data-zv-y="${Math.round(Math.min(o.p.y, o.p.ob?.[1] ?? o.p.y))}" aria-label="${esc(`${imeOznake(v, t)}, ${t("zv.tab.page", { n: o.i + 1 })}`)}">${o.p.ob ? `<canvas class="zv-oznaka-izrez" data-zv-izrez="${o.i}:${esc(o.p.id)}" aria-hidden="true"></canvas>` : `<span class="zv-kazalo-ime">${esc(imeOznake(v, t))}</span>`}<span class="zv-kazalo-st">${esc(t("zv.tab.page", { n: o.i + 1 }))}</span></button></li>`)
        .join("")}</ol></div>`;
    })
    .join("");
}
