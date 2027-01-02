// Iskanje v atlasu telesa (atlas.js) in po delih telesa v zbirki /3d (stran.js): posamezne strukture, celi organi in
// skupine (srce, možgani, kolenski sklep …: skupine iz poti atlas-strukture.json, imena iz atlas-imena.json) ter plasti
// (koža, mišice). Vsakdanje besede, ki jih imena nimajo (koleno, kolk, želodec → želodčni …), so v SOPOMENKE.
import { poisci, vBesede } from "./iskanje.js";
import { imeSkupine, imeStrukture } from "./atlas-imena.js";
import { naslovPodatkov } from "../i18n-podatki.js";
import { t, currentLang } from "/i18n.js";

// Anatomsko (angleško) osnovno ime strukture ali skupine → besede, po katerih naj se tudi najde.
export const SOPOMENKE = {
  Heart: "srčna mišica kardio",
  Eyeball: "oko očesno",
  Mesentery: "oporek mezenterij tanko črevo",
  Brain: "glava velikih možganov encefalon",
  Ear: "sluh ušesa",
  "Knee joint": "koleno kolena",
  "Hip joint": "kolk kolka boki",
  "Hip bone": "kolk medenica črevnica sramnica sednica",
  "Elbow joint": "komolec komolca",
  "Ankle joint": "gleženj gležnja skočni",
  "Glenohumeral joint": "rama ramenski ramena",
  "Joints of hand": "roka zapestje",
  "Bones of upper limb": "roka roke okončina",
  "Bones of lower limb": "noga noge okončina",
  "Bones of foot": "stopalo",
  "Vertebral column": "hrbet",
  "Thoracic skeleton": "rebra prsi",
  Cranium: "glava",
  Femur: "stegno noga",
  Tibia: "golen piščal noga",
  Fibula: "noga",
  Humerus: "nadlaket roka",
  Radius: "podlaket roka",
  Ulna: "podlaket roka",
  Scapula: "rama",
  Clavicle: "rama",
  Mandible: "čeljust",
  Maxilla: "čeljust",
  Patella: "koleno",
  Sacrum: "medenica hrbtenica",
  Coccyx: "medenica hrbtenica rep",
  Kidney: "ledvici ledvična",
  Stomach: "želodčni",
  Lungs: "pljučni dihanje",
  Pancreas: "pankreas",
  "Vermiform appendix": "apendiks",
  "Ascending colon": "slepo črevo cekum cecum caecum",
  Oesophagus: "ezofagus",
  "Palatine tonsil": "tonzila tonzile mandlji",
  "Urinary bladder": "mehur",
  "Thyroid gland": "golša",
  "Calcaneal tendon": "ahilova peta",
  Calcaneus: "peta petna",
  "Gluteus maximus muscle": "zadnjica rit",
  "Rectus abdominis muscle": "trebušnjaki trebuh",
  "Biceps brachii muscle": "roka",
  Diaphragm: "dihanje trebušna",
  "Spinal nerves": "živci",
  "Mammary gland": "dojka dojke prsi",
  "Mammary glands": "dojka dojke prsi",
};
// Skupine, ki jih učenec šteje k celemu organu, v poti pa so posebej.
const DODAJ = { Heart: ["Arteries of heart", "Cardiac veins"] };
// Celote, ki v poti nimajo svoje skupine.
export const CELOTE = [
  { id: "medenica", sistem: "okostje", ime: "Pelvis", sl: "medenica", la: "Pelvis", deli: ["Hip bone", "Sacrum", "Coccyx"], kljucne: "kolk boki",
    opis: "Kostni obroč iz kolčnic, križnice in trtice, ki povezuje hrbtenico z nogama in varuje organe v medenici." },
];

const osnova = (g) => g.replace(/\.(l|r)$/, "");
export const PRED_SKUPINO = "skupina:";
export const PRED_PLASTJO = "plast:";

// Seznam vsega, kar se da najti: { id, vrsta: "del" | "skupina" | "plast", prikaz, la, opis, sistem, raven, r, ids? }.
// strukture: vrstice atlas-strukture.json (in ženske, zenski: true); sloji: id-ji plasti; imeSloja(id): prevedeno ime plasti.
export function kazaloAtlasa(strukture, imena, { jezik = "sl", sloji = [], imeSloja = (id) => id } = {}) {
  const out = [];
  const dodaj = (v, ime, im, kljucne) => {
    // naslov: ime v jeziku vmesnika in slovensko ime; drugo: latinsko in angleško anatomsko ime
    v.polja = [
      { besede: vBesede(`${jezik === "sl" ? v.prikaz : ""} ${im?.sl || ""}`), teza: 3 },
      ...(jezik === "sl" ? [] : [{ besede: vBesede(v.prikaz), teza: 3, brezKorena: true }]),
      { besede: vBesede(kljucne), teza: 2.5 },
      { besede: vBesede(`${im?.la || ""} ${ime}`), teza: 2, brezKorena: true },
    ];
    v.cela = [v.prikaz, im?.sl, im?.la, ime].filter(Boolean).map((x) => vBesede(x).join(" "));
    out.push(v);
  };
  const skupine = new Map();
  const poImenu = new Map(); // osnovno ime skupine → ključi
  const imaDel = new Set();
  for (const r of strukture) {
    const im = imena[r.ime] || null;
    dodaj({ id: r.id, vrsta: "del", prikaz: imeStrukture(r, im, jezik), la: im?.la || "", sistem: r.sistem, raven: im?.raven || (r.r >= 0.07 ? 1 : r.r >= 0.028 ? 2 : 3), r: r.r, zenski: !!r.zenski }, r.ime, im, SOPOMENKE[r.ime]);
    imaDel.add(`${r.sistem}/${r.ime}`);
    r.pot.slice(1).forEach((g, i) => {
      const k = `${r.sistem}/${r.pot.slice(1, i + 2).join("/")}`;
      if (!skupine.has(k)) {
        skupine.set(k, { g, sistem: r.sistem, ids: [], zenski: true });
        const o = `${r.sistem}/${osnova(g)}`;
        poImenu.set(o, [...(poImenu.get(o) || []), k]);
      }
      const s = skupine.get(k);
      s.ids.push(r.id);
      if (!r.zenski) s.zenski = false;
    });
  }
  for (const [k, s] of skupine) {
    const o = osnova(s.g);
    if (s.ids.length < 2 || imaDel.has(`${s.sistem}/${o}`)) continue; // en sam del ali del z istim imenom: ta zadostuje
    const im = imena[o] || null;
    const ids = [...s.ids];
    for (const d of DODAJ[o] || []) for (const kd of poImenu.get(`${s.sistem}/${d}`) || []) ids.push(...skupine.get(kd).ids);
    dodaj({ id: PRED_SKUPINO + k, vrsta: "skupina", prikaz: imeSkupine(s.g, imena, jezik), la: im?.la || "", opis: im?.opis || "", sistem: s.sistem, raven: im?.raven || 2, r: 1, ids, zenski: s.zenski }, o, im, SOPOMENKE[o]);
  }
  for (const c of CELOTE) {
    const ids = strukture.filter((r) => r.sistem === c.sistem && c.deli.includes(r.ime)).map((r) => r.id);
    if (ids.length > 1) dodaj({ id: PRED_SKUPINO + c.id, vrsta: "skupina", prikaz: imeStrukture({ ime: c.ime }, c, jezik), la: c.la, opis: c.opis, sistem: c.sistem, raven: 1, r: 1, ids, zenski: false }, c.ime, c, c.kljucne);
  }
  for (const id of sloji) dodaj({ id: PRED_PLASTJO + id, vrsta: "plast", prikaz: imeSloja(id), la: "", sistem: id, raven: 1, r: 2 }, "", null, "");
  return out;
}

// Zadetki iskanja q po vrsti: popolno ujemanje celega imena, nato ocena besed, celi organi pred deli, večji pred manjšimi.
export function isciAtlas(kazalo, q, { sredina = true } = {}) {
  const cel = vBesede(q).join(" ");
  if (cel.length < 2) return [];
  return poisci(kazalo, q, (v) => v.polja, {
    dodatek: (v) => (v.cela.includes(cel) ? 20 : 0) + (v.vrsta !== "del" ? 1.5 : 0) + (v.raven === 1 ? 1 : 0),
    razvrsti: (a, b) => a.raven - b.raven || b.r - a.r,
    sredina,
  });
}

// Kazalo za zbirko /3d (stran.js), brez atlasa: isti podatki, ki jih atlas potem dobi iz predpomnilnika.
export async function naloziKazalo() {
  const beri = async (f, pot = (g, m) => new URL(g, m)) => {
    const r = await fetch(pot(f, import.meta.url));
    if (!r.ok) throw new Error(String(r.status));
    return r.json();
  };
  const [strukture, imena, zenski] = await Promise.all([beri("./atlas-strukture.json"), beri("./atlas-imena.json", naslovPodatkov), beri("./atlas-zenski.json").catch(() => null)]);
  for (const r of zenski?.strukture || []) strukture.push({ ...r, zenski: true });
  return kazaloAtlasa(strukture, imena, { jezik: currentLang(), sloji: ["koza", "misice", "okostje", "sklepi", "organi", "zile", "zivcevje", "limfni"], imeSloja: (id) => t(`a3.l.${id}`) });
}

// Izbrana skupina (atlas.js izberi): vrstica za kartico, vidni deli in krogla okoli njih za kader. vidniDel(id) → del ali false.
export function sestaviSkupino(THREE, v, vidniDel) {
  const deli = (v?.ids || []).map(vidniDel).filter(Boolean);
  if (!deli.length) return null;
  const b = new THREE.Box3();
  for (const x of deli) b.union(x.geo.boundingBox.clone().applyMatrix4(x.m));
  const k = b.getBoundingSphere(new THREE.Sphere());
  const pot = v.id.slice(PRED_SKUPINO.length).split("/").slice(0, -1);
  return { r: { id: v.id, prikaz: v.prikaz, la: v.la, im: { opis: v.opis }, sistem: v.sistem, pot, ids: v.ids }, deli, krogla: [k.center, Math.max(0.03, k.radius)] };
}
