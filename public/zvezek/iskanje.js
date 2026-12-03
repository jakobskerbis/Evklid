// Iskanje po zvezku (ideja 15, j 3. 12. 2026): v okencu Kazalo. Išče po jezičkih, Evklidovih zapisih (računi, grafi,
// koraki, namigi, tabele), nalogah na strani in prepisih nalog s fotografij; stran ustreza, ko vsebuje vse besede
// iskanja (brez razlike med velikimi in malimi črkami ter s strešicami ali brez: »enacba« najde »enačba«).
import { povzetek } from "./naloga.js";

export const normaliziraj = (s) =>
  String(s ?? "")
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/\s+/g, " ")
    .trim();

// Besedila ene strani: [{ vir, besedilo }] (vir: jeziček, vrsta zapisa).
export function besedilaStrani(st) {
  const out = [];
  if (st.jz?.ime) out.push({ vir: "jz", besedilo: st.jz.ime });
  for (const p of st.predmeti || []) {
    if (p.vrsta === "foto") out.push({ vir: "foto", besedilo: povzetek(p.besedilo, 3000) });
    else if (p.vrsta === "naloga") out.push({ vir: "naloga", besedilo: String(p.vnos).split("#").join(" ") });
    else if (p.vrsta === "korak") out.push({ vir: "korak", besedilo: `${p.pred} ⇒ ${p.vnos}` });
    else if (p.vnos) out.push({ vir: p.vrsta, besedilo: String(p.vnos) });
  }
  return out;
}

// Odlomek okoli prve najdene besede (do n znakov).
function odlomek(besedilo, beseda, n = 70) {
  const norm = normaliziraj(besedilo);
  const s = String(besedilo).replace(/\s+/g, " ").trim();
  const i = Math.max(0, norm.indexOf(beseda));
  const od = Math.max(0, i - Math.floor((n - beseda.length) / 2));
  return `${od > 0 ? "…" : ""}${s.slice(od, od + n)}${od + n < s.length ? "…" : ""}`;
}

// Zadetki: strani, ki vsebujejo vse besede; za vsako do 3 odlomki (vir in besedilo).
export function isci(strani, q) {
  const besede = normaliziraj(q).split(" ").filter(Boolean);
  if (!besede.length) return [];
  const zadetki = [];
  strani.forEach((st, i) => {
    const bes = besedilaStrani(st);
    const vse = normaliziraj(bes.map((b) => b.besedilo).join(" "));
    if (!besede.every((b) => vse.includes(b))) return;
    const odl = bes.filter((b) => besede.some((w) => normaliziraj(b.besedilo).includes(w))).slice(0, 3);
    zadetki.push({ i, odlomki: odl.map((b) => ({ vir: b.vir, besedilo: odlomek(b.besedilo, besede.find((w) => normaliziraj(b.besedilo).includes(w))) })) });
  });
  return zadetki;
}

export function htmlZadetkov(zadetki, { esc, t }) {
  if (!zadetki.length) return `<p class="muted">${esc(t("zv.search.none"))}</p>`;
  return `<ol class="zv-kazalo zv-zadetki">${zadetki
    .map(
      (z) =>
        `<li><button type="button" class="zv-kazalo-vnos zv-zadetek" data-zv-na-stran="${z.i}"><span class="zv-kazalo-st">${esc(t("zv.tab.page", { n: z.i + 1 }))}</span><span class="zv-zadetek-odl">${z.odlomki
          .map((o) => `<span><b>${esc(t(`zv.search.src.${o.vir}`))}</b> ${esc(o.besedilo)}</span>`)
          .join("")}</span></button></li>`,
    )
    .join("")}</ol>`;
}
