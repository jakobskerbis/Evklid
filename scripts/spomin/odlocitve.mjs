// Register odločitev (ADR): docs/wiki/odlocitve/ADR-000001.md. Datoteka nosi samo številko, zato dve veji z isto številko
// v Gitu trčita in se nobena ne izgubi tiho. Številko dodeli živa veja: zapis gre najprej v docs/wiki/spomin/cakajo/ na
// živi veji (takoj viden vsem nitim), ista datoteka pa v PR niti. Ko pride na main, jo opravilo `osvezi` iz cakajo/ umakne.
import fs from "node:fs";
import path from "node:path";
import { OBVEZNA, STANJA, IZVEDBE, VRSTE, TEME, ZAVEZUJE, RAZDELKI_ADR, NEPREVERJENO, razcleni, sestavi, razdelki, zdajUtc, tajno } from "./format.mjs";
import { VEJA, GLAVNA, beriMapo, ref, zapisiNaVejo, prevzemi, obstajaRef } from "./ziva-veja.mjs";

export const MAPA = "docs/wiki/odlocitve";
export const CAKAJO = "docs/wiki/spomin/cakajo";
const IME = /^ADR-\d{6}\.md$/;
const idIzPoti = (p) => path.posix.basename(p, ".md");
export const stevilka = (id) => Number(String(id).slice(4));
export const idIz = (n) => `ADR-${String(n).padStart(6, "0")}`;

const zapis = (pot, besedilo, izvor) => ({ pot, id: idIzPoti(pot), izvor, besedilo, ...razcleni(besedilo) });

export function lokalne(koren) {
  const d = path.join(koren, MAPA);
  if (!fs.existsSync(d)) return [];
  return fs.readdirSync(d).filter((f) => IME.test(f)).sort().map((f) => zapis(`${MAPA}/${f}`, fs.readFileSync(path.join(d, f), "utf8"), "lokalno"));
}
export const izVeje = (koren, r, mapa, izvor) => [...beriMapo(koren, r, mapa, /\/ADR-\d{6}\.md$/)].map(([p, b]) => zapis(p, b, izvor));

// Novejši zapis iste odločitve velja (spremenjeno ima minuto). Nadomestitev iz še nezdruženega zapisa velja takoj.
export function prekrij(...skupine) {
  const po = new Map();
  for (const z of skupine.flat()) {
    const prej = po.get(z.id);
    if (!prej || String(z.meta.spremenjeno || "") > String(prej.meta.spremenjeno || "")) po.set(z.id, z);
  }
  const vsi = [...po.values()].map((z) => ({ ...z, meta: { ...z.meta } })).sort((a, b) => stevilka(a.id) - stevilka(b.id));
  const poId = new Map(vsi.map((z) => [z.id, z]));
  for (const z of vsi) {
    if (!ZAVEZUJE.includes(z.meta.stanje)) continue;
    for (const s of z.meta.nadomesca || []) {
      const t = poId.get(s);
      if (!t) continue;
      if (ZAVEZUJE.includes(t.meta.stanje)) { t.meta.stanje = "NADOMEŠČENO"; t.meta.nadomescena_z = [...new Set([...(t.meta.nadomescena_z || []), z.id])]; if (String(z.meta.spremenjeno) > String(t.meta.spremenjeno)) t.meta.spremenjeno = z.meta.spremenjeno; }
    }
  }
  return vsi;
}

// Vse, kar je znano zdaj: main + čakajoče na živi veji + lokalne (moja veja).
export function vse(koren, { sveze = true } = {}) {
  const opozorila = [];
  if (sveze) for (const v of [GLAVNA, VEJA]) { const f = prevzemi(koren, v); if (!f.ok) opozorila.push(`veje ${v} ni bilo mogoče osvežiti (${f.napaka.slice(0, 120)})`); }
  const m = obstajaRef(koren, ref(GLAVNA)) ? izVeje(koren, ref(GLAVNA), MAPA, "main") : [];
  const c = obstajaRef(koren, ref(VEJA)) ? izVeje(koren, ref(VEJA), CAKAJO, "čaka na PR") : [];
  return { odlocitve: prekrij(m, c, lokalne(koren)), main: m, cakajo: c, opozorila };
}

export function teloAdr(r = {}) {
  return RAZDELKI_ADR.filter((k) => r[k]).map((k) => `## ${k}\n\n${r[k]}`).join("\n\n");
}
export function sestaviAdr(meta, r) {
  const m = { ...meta, aliases: meta.aliases?.length ? meta.aliases : [`${meta.id} ${meta.naslov}`], tags: meta.tags?.length ? meta.tags : ["odlocitev"] };
  return sestavi(m, `# ${meta.id}: ${meta.naslov}\n\n${teloAdr(r)}`);
}

// Napake enega zapisa, ki jih je mogoče strojno dokazati.
export function napakeZapisa(z) {
  const n = [];
  const m = z.meta;
  if (z.brezGlave) return [`${z.pot}: manjka glava YAML`];
  if (m.id !== z.id) n.push(`${z.pot}: id »${m.id}« ni enak imenu datoteke`);
  for (const k of OBVEZNA) if (!m[k] || (Array.isArray(m[k]) && !m[k].length)) n.push(`${z.pot}: manjka polje ${k}${k === "vir" ? " (odločitev brez vira)" : ""}`);
  if (m.stanje && !STANJA.includes(m.stanje)) n.push(`${z.pot}: neveljavno stanje »${m.stanje}«`);
  if (m.izvedba && !IZVEDBE.includes(m.izvedba)) n.push(`${z.pot}: neveljavna izvedba »${m.izvedba}«`);
  if (m.vrsta && !VRSTE.includes(m.vrsta)) n.push(`${z.pot}: neveljavna vrsta »${m.vrsta}«`);
  if (m.tema && !TEME.includes(m.tema)) n.push(`${z.pot}: neznana tema »${m.tema}«`);
  for (const k of ["nastalo", "velja_od"]) if (m[k] && m[k] !== NEPREVERJENO && !/^\d{4}-\d{2}-\d{2}$/.test(m[k])) n.push(`${z.pot}: ${k} ni datum LLLL-MM-DD`);
  if (m.spremenjeno && !/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}Z$/.test(m.spremenjeno)) n.push(`${z.pot}: spremenjeno ni čas LLLL-MM-DDTHH:MMZ`);
  if (m.pregled_ob && !/^\d{4}-\d{2}-\d{2}$/.test(m.pregled_ob)) n.push(`${z.pot}: pregled_ob ni datum`);
  // Predlog ni odobritev in razlaga koordinatorja ni navodilo j.
  if (["PREDLAGANO", "ČAKA NA ODOBRITEV"].includes(m.stanje) && m.potrdil && m.potrdil !== "nihče") n.push(`${z.pot}: ${m.stanje}, a potrdil »${m.potrdil}« (predlog ni odobritev: potrdil mora biti »nihče«)`);
  if (ZAVEZUJE.includes(m.stanje) && m.potrdil === "nihče") n.push(`${z.pot}: ${m.stanje} brez potrditve`);
  if (/^j\b/.test(m.potrdil || "") && (!m.odobritev || m.odobritev === NEPREVERJENO || m.odobritev === "ni")) n.push(`${z.pot}: potrdil j, a brez dokaza odobritve (potrdil naj bo ${NEPREVERJENO})`);
  if (m.stanje === "NADOMEŠČENO" && !(m.nadomescena_z || []).length) n.push(`${z.pot}: NADOMEŠČENO brez nadomescena_z`);
  const r = razdelki(z.telo);
  for (const k of m.vrsta === "polna" ? RAZDELKI_ADR : ["Odločitev", "Razlog"]) if (!r.get(k)) n.push(`${z.pot}: manjka razdelek »${k}«`);
  for (const t of tajno(z.besedilo)) n.push(`${z.pot}: vsebuje ${t} (repozitorij je javen)`);
  return n;
}

// Napake med zapisi: podvojene številke, nadomestitve, krogi, dve veljavni odločitvi z istim ključem.
export function napakeRegistra(odlocitve) {
  const n = [];
  const po = new Map();
  for (const z of odlocitve) { if (po.has(z.meta.id)) n.push(`podvojen ${z.meta.id}: ${po.get(z.meta.id).pot} in ${z.pot}`); po.set(z.meta.id, z); }
  const kljuci = new Map();
  for (const z of odlocitve) {
    const m = z.meta;
    for (const k of ["nadomesca", "nadomescena_z", "izjema_od", "povezane"]) for (const c of m[k] || []) if (!po.has(c)) n.push(`${m.id}: ${k} kaže na neobstoječ ${c}`);
    for (const c of m.nadomesca || []) {
      const t = po.get(c);
      if (!t || !ZAVEZUJE.concat("NADOMEŠČENO", "PREKLICANO").includes(m.stanje)) continue;
      if (ZAVEZUJE.includes(t.meta.stanje)) n.push(`${m.id} nadomešča ${c}, ta pa je še ${t.meta.stanje}`);
      if (!(t.meta.nadomescena_z || []).includes(m.id)) n.push(`${c}: manjka nadomescena_z ${m.id}`);
    }
    for (const c of m.nadomescena_z || []) if (po.has(c) && !(po.get(c).meta.nadomesca || []).includes(m.id)) n.push(`${c}: manjka nadomesca ${m.id}`);
    if (m.kljuc && ZAVEZUJE.includes(m.stanje)) { if (kljuci.has(m.kljuc)) n.push(`dve veljavni odločitvi za »${m.kljuc}«: ${kljuci.get(m.kljuc)} in ${m.id} (ena mora biti NADOMEŠČENO ali izjema z drugim ključem)`); else kljuci.set(m.kljuc, m.id); }
  }
  const barva = new Map();
  const obisci = (id, pot) => {
    if (barva.get(id) === 2 || !po.has(id)) return;
    if (barva.get(id) === 1) { n.push(`krog nadomestitev: ${[...pot.slice(pot.indexOf(id)), id].join(" → ")}`); return; }
    barva.set(id, 1);
    for (const c of po.get(id).meta.nadomesca || []) obisci(c, [...pot, id]);
    barva.set(id, 2);
  };
  for (const id of po.keys()) obisci(id, []);
  return [...new Set(n)];
}

function naslednjaStevilka(koren, konica) {
  const idji = [...lokalne(koren).map((z) => z.id), ...izVeje(koren, ref(GLAVNA), MAPA, "").map((z) => z.id), ...izVeje(koren, konica, CAKAJO, "").map((z) => z.id)];
  return Math.max(0, ...idji.map(stevilka)) + 1;
}

// Nova odločitev: številka in zapis na živi veji sta eno dejanje (push), šele nato nastane lokalna datoteka.
export function nova(koren, meta, r, { kdo = "" } = {}) {
  if (!prevzemi(koren, GLAVNA).ok && !obstajaRef(koren, ref(GLAVNA))) return { ok: false, napaka: `veje ${GLAVNA} ni mogoče prebrati` };
  const cas = zdajUtc();
  let napake = [];
  const izid = zapisiNaVejo(koren, (konica) => {
    const id = idIz(naslednjaStevilka(koren, konica));
    const besedilo = sestaviAdr({ ...meta, id, spremenjeno: cas }, r);
    napake = napakeZapisa(zapis(`${MAPA}/${id}.md`, besedilo, ""));
    const znane = new Map(prekrij(izVeje(koren, ref(GLAVNA), MAPA, ""), izVeje(koren, konica, CAKAJO, ""), lokalne(koren)).map((z) => [z.id, z]));
    for (const k of ["nadomesca", "izjema_od", "povezane"]) for (const c of meta[k] || []) if (!znane.has(c)) napake.push(`${k}: ${c} ne obstaja`);
    if (meta.kljuc && ZAVEZUJE.includes(meta.stanje)) for (const z of znane.values()) if (z.meta.kljuc === meta.kljuc && ZAVEZUJE.includes(z.meta.stanje) && !(meta.nadomesca || []).includes(z.id)) napake.push(`za »${meta.kljuc}« že velja ${z.id} (${z.meta.naslov}): dodaj --nadomesca ${z.id} ali izberi drug ključ`);
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo } };
  }, ({ id }) => `Spomin: ${id} ${meta.naslov}${kdo ? ` (${kdo})` : ""}`);
  if (!izid.ok) return izid;
  zapisiLokalno(koren, izid.rezultat.id, izid.rezultat.besedilo);
  for (const s of meta.nadomesca || []) oznaciNadomesceno(koren, s, izid.rezultat.id, cas);
  return izid;
}

export function zapisiLokalno(koren, id, besedilo) {
  fs.mkdirSync(path.join(koren, MAPA), { recursive: true });
  fs.writeFileSync(path.join(koren, MAPA, `${id}.md`), besedilo);
}
export function oznaciNadomesceno(koren, stari, novi, cas) {
  const pot = path.join(koren, MAPA, `${stari}.md`);
  if (!fs.existsSync(pot)) return false;
  const { meta, telo } = razcleni(fs.readFileSync(pot, "utf8"));
  meta.nadomescena_z = [...new Set([...(meta.nadomescena_z || []), novi])];
  if (ZAVEZUJE.includes(meta.stanje)) meta.stanje = "NADOMEŠČENO";
  meta.spremenjeno = cas;
  fs.writeFileSync(pot, sestavi(meta, telo));
  return true;
}

// Sprememba obstoječe odločitve (stanje, izvedba, PR, commit …): nova različica gre v cakajo/ in v lokalno datoteko.
export function popravi(koren, id, sprememba, { kdo = "" } = {}) {
  const cas = zdajUtc();
  const izid = zapisiNaVejo(koren, (konica) => {
    const z = prekrij(izVeje(koren, ref(GLAVNA), MAPA, ""), izVeje(koren, konica, CAKAJO, ""), lokalne(koren)).find((x) => x.id === id);
    if (!z) throw new Error(`NEVELJAVNO\n${id} ne obstaja`);
    const meta = { ...z.meta, spremenjeno: cas };
    for (const [k, v] of Object.entries(sprememba)) meta[k] = Array.isArray(v) ? [...new Set([...(meta[k] || []), ...v])] : v;
    const besedilo = sestavi(meta, z.telo);
    const napake = napakeZapisa(zapis(`${MAPA}/${id}.md`, besedilo, ""));
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo } };
  }, () => `Spomin: ${id} ${Object.keys(sprememba).join(", ")}${kdo ? ` (${kdo})` : ""}`);
  if (izid.ok) zapisiLokalno(koren, id, izid.rezultat.besedilo);
  return izid;
}
