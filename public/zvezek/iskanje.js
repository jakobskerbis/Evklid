// Iskanje po zvezku (ideja 15, j 3. 12. 2026): v okencu Kazalo. Išče po jezičkih, Evklidovih zapisih (računi, grafi,
// koraki, namigi, tabele), nalogah na strani in prepisih nalog s fotografij; stran ustreza, ko vsebuje vse besede
// iskanja (brez razlike med velikimi in malimi črkami ter s strešicami ali brez: »enacba« najde »enačba«).
import { povzetek } from "./naloga.js";

const OZNAKE = /[\u0300-\u036f]/g;
export const normaliziraj = (s) =>
  String(s ?? "")
    .normalize("NFD")
    .replace(OZNAKE, "")
    .toLowerCase()
    .replace(/\s+/g, " ")
    .trim();

// Besedila ene strani: [{ vir, besedilo }] (vir: jeziček, vrsta zapisa). naloge: Map vnos → besedilo naloge (oznaka
// pole in naloge ter besedilo, ko je pola že naložena); brez nje se naloga najde po oznaki pole. rokopis: Map id strani →
// { besedilo } (prepis rokopisa, Haiku na strežniku; ideja 15).
// Rokopis za prepis: poteze peresa brez ravnih črt; stran z manj kot MIN_POTEZ se ne pošlje in njen stari prepis se ne išče.
export const MIN_POTEZ = 3;
export const potezPeresa = (st) => (st.poteze || []).filter((s) => s.o === "pero" && !s.r).length;
// oznake: imena oznak zapisov v jeziku vmesnika ({ ponovi: "Ponovi" …}, funkcija 23)
export function besedilaStrani(st, naloge = null, rokopis = null, oznake = null) {
  const out = [];
  if (st.jz?.ime) out.push({ vir: "jz", besedilo: st.jz.ime });
  // prepis rokopisa velja, dokler je na strani dovolj rokopisa za prepis (zbrisano do 1–2 potez: stari prepis se ne išče)
  const r = st.id != null && potezPeresa(st) >= MIN_POTEZ && rokopis?.get(st.id)?.besedilo;
  if (r) out.push({ vir: "rokopis", besedilo: r });
  for (const p of st.predmeti || []) {
    if (p.vrsta === "foto" || p.vrsta === "vaja")
      out.push({ vir: p.vrsta, besedilo: povzetek(p.besedilo, 3000) });
    else if (p.vrsta === "naloga")
      out.push({
        vir: "naloga",
        besedilo: naloge?.get(p.vnos) || String(p.vnos).split("#").join(" "),
      });
    else if (p.vrsta === "oznaka")
      out.push({ vir: "oznaka", besedilo: oznake?.[p.vnos] || p.vnos });
    else if (p.vrsta === "povezava") {
      // povezava (funkcija 24): le lekcija po imenu; ime strani (zaporedna številka) se spreminja
      if (String(p.cilj).startsWith("l:")) out.push({ vir: "povezava", besedilo: String(p.vnos) });
    } else if (p.vrsta === "korak")
      out.push({ vir: "korak", besedilo: `${p.pred} ⇒ ${p.vnos}` });
    else if (p.vnos) out.push({ vir: p.vrsta, besedilo: String(p.vnos) });
  }
  return out;
}

// Besedilo v eni vrstici in njegova normalizirana oblika z mestom vsakega znaka v izvirniku (odlomek se izreže na
// pravem mestu tudi, ko normalizacija spremeni dolžino, npr. »č« kot c + strešica).
function zNormo(besedilo) {
  const s = String(besedilo).normalize("NFC").replace(/\s+/g, " ").trim();
  let norm = "";
  const mesto = [];
  for (let i = 0; i < s.length; ) {
    const z = String.fromCodePoint(s.codePointAt(i));
    const n = z.normalize("NFD").replace(OZNAKE, "").toLowerCase();
    for (let k = 0; k < n.length; k++) mesto.push(i);
    norm += n;
    i += z.length;
  }
  mesto.push(s.length);
  return { vir: "", s, norm, mesto };
}

// Kazalo za iskanje: vsaka stran normalizirana enkrat (ob odprtju okenca), ne ob vsaki črki.
export function kazaloIskanja(strani, naloge = null, rokopis = null, oznake = null) {
  return strani.map((st) => {
    const deli = besedilaStrani(st, naloge, rokopis, oznake).map((b) => ({
      ...zNormo(b.besedilo),
      vir: b.vir,
    }));
    return { deli, vse: deli.map((d) => d.norm).join(" ") };
  });
}

// Odlomek okoli prve najdene besede (do n znakov izvirnika).
function odlomek(d, beseda, n = 70) {
  const j = Math.max(0, d.norm.indexOf(beseda));
  const i = d.mesto[j];
  const konec = d.mesto[Math.min(d.mesto.length - 1, j + beseda.length)];
  const od = Math.max(0, Math.min(i, i - Math.floor((n - (konec - i)) / 2)));
  const s = d.s;
  return `${od > 0 ? "…" : ""}${s.slice(od, od + Math.max(n, konec - od))}${od + Math.max(n, konec - od) < s.length ? "…" : ""}`;
}

// Zadetki: strani, ki vsebujejo vse besede; za vsako do 3 odlomki (vir in besedilo). Prvi argument je seznam strani
// ali že pripravljeno kazalo (kazaloIskanja).
export function isci(strani, q, { naloge = null, rokopis = null, oznake = null } = {}) {
  const besede = normaliziraj(q).split(" ").filter(Boolean);
  if (!besede.length) return [];
  const kaz = strani[0]?.deli ? strani : kazaloIskanja(strani, naloge, rokopis, oznake);
  const zadetki = [];
  kaz.forEach((st, i) => {
    if (!st.deli || !besede.every((b) => st.vse.includes(b))) return;
    const odl = [];
    for (const d of st.deli) {
      const w = besede.find((b) => d.norm.includes(b));
      if (w) odl.push({ vir: d.vir, besedilo: odlomek(d, w) });
      if (odl.length === 3) break;
    }
    zadetki.push({ i, odlomki: odl });
  });
  return zadetki;
}

export function htmlZadetkov(zadetki, { esc, t }) {
  if (!zadetki.length)
    return `<p class="muted">${esc(t("zv.search.none"))}</p>`;
  return `<ol class="zv-kazalo zv-zadetki">${zadetki
    .map(
      (z) =>
        `<li><button type="button" class="zv-kazalo-vnos zv-zadetek" data-zv-na-stran="${z.i}"><span class="zv-kazalo-st">${esc(t("zv.tab.page", { n: z.i + 1 }))}</span><span class="zv-zadetek-odl">${z.odlomki
          .map(
            (o) =>
              `<span><b>${esc(t(`zv.search.src.${o.vir}`))}</b> ${esc(o.besedilo)}</span>`,
          )
          .join("")}</span></button></li>`,
    )
    .join("")}</ol>`;
}
