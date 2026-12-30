// Register odločitev (ADR): docs/wiki/odlocitve/ADR-000001.md. Datoteka nosi samo številko, zato dve veji z isto številko
// v Gitu trčita in se nobena ne izgubi tiho. Številko dodeli živa veja: zapis gre najprej v docs/wiki/spomin/cakajo/ na
// živi veji (takoj viden vsem nitim), ista datoteka pa v PR niti. Ko pride na main, jo opravilo `osvezi` iz cakajo/ umakne.
import fs from "node:fs";
import path from "node:path";
import { OBVEZNA, STANJA, IZVEDBE, VRSTE, TEME, ZAVEZUJE, RAZDELKI_ADR, NEPREVERJENO, razcleni, sestavi, razdelki, zdajUtc, casPo, ocisti, tajno } from "./format.mjs";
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
  return fs.readdirSync(d).filter((f) => IME.test(f)).sort().map((f) => zapis(`${MAPA}/${f}`, fs.readFileSync(path.join(d, f), "utf8").replace(/\r\n/g, "\n"), "lokalno"));
}
export const izVeje = (koren, r, mapa, izvor) => [...beriMapo(koren, r, mapa, /\/ADR-\d{6}\.md$/)].map(([p, b]) => zapis(p, b, izvor));

export const jeJ = (p) => /^j\b/.test(p || "");
// Nadomestitev odločitve, ki jo je potrdil j, velja samo, če jo je potrdil j.
// (Zapisi izpred registra, 30. 12. 2026, ohranijo zgodovinsko zaporedje; njihova potrditev je označena NEPREVERJENO.)
const smeNadomestiti = (nova, stara) => !jeJ(stara.potrdil) || jeJ(nova.potrdil) || (nova.potrdil === NEPREVERJENO && String(nova.nastalo) < "2026-12-30");

// Novejši zapis iste odločitve velja; ob enakem času tisti na živi veji (tja piše orodje, lokalna kopija je lahko stara).
// Nadomestitev iz še nezdruženega zapisa velja takoj in ostane, tudi ko je nadomeščena še naslednica.
export function prekrij(...skupine) {
  const po = new Map();
  for (const z of skupine.flat()) {
    const prej = po.get(z.id);
    const a = String(z.meta.spremenjeno || ""), b = String(prej?.meta.spremenjeno || "");
    if (!prej || a > b || (a === b && z.izvor === "čaka na PR")) po.set(z.id, z);
  }
  const vsi = [...po.values()].map((z) => ({ ...z, meta: { ...z.meta } })).sort((a, b) => stevilka(a.id) - stevilka(b.id));
  const poId = new Map(vsi.map((z) => [z.id, z]));
  for (const z of vsi) {
    if (![...ZAVEZUJE, "NADOMEŠČENO", "PREKLICANO"].includes(z.meta.stanje)) continue;
    for (const s of z.meta.nadomesca || []) {
      const t = poId.get(s);
      if (!t || !smeNadomestiti(z.meta, t.meta)) continue;
      if (ZAVEZUJE.includes(t.meta.stanje)) { t.meta.stanje = "NADOMEŠČENO"; t.meta.nadomescena_z = [...new Set([...(t.meta.nadomescena_z || []), z.id])]; if (String(z.meta.spremenjeno) > String(t.meta.spremenjeno)) t.meta.spremenjeno = z.meta.spremenjeno; }
    }
  }
  return vsi;
}

// Ali različica na main vsebuje vse iz čakajoče različice (tedaj se čakajoča sme umakniti)? Isti čas in ista številka nista
// dovolj: vsebina mora biti enaka ali pa novejša različica na main ne sme pogrešati nobenega podatka.
const PODATKI = ["pr", "issues", "commiti", "datoteke", "povezane", "nadomesca", "nadomescena_z", "izjema_od", "dokazi"];
export function pokriva(main, caka) {
  if (!main || main.meta.naslov !== caka.meta.naslov) return false;
  if (main.besedilo.trim() === caka.besedilo.trim()) return true;
  return String(main.meta.spremenjeno) > String(caka.meta.spremenjeno) && String(main.meta.odobritev).includes(String(caka.meta.odobritev))
    && PODATKI.every((k) => (caka.meta[k] || []).every((x) => (main.meta[k] || []).includes(x)));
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

export const POTRDIL = ["j", "koordinator", "nit", "nihče", NEPREVERJENO];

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
  if (m.potrdil && !POTRDIL.includes(m.potrdil)) n.push(`${z.pot}: potrdil »${m.potrdil}« ni dovoljen (${POTRDIL.join(", ")})`);
  if (jeJ(m.potrdil) && (!m.odobritev || /^(ni|nič|nic|brez|čaka|caka|predlog|predlagano|neprever)\p{L}*(?!\p{L})/iu.test(m.odobritev))) n.push(`${z.pot}: potrdil j, a brez dokaza odobritve (potrdil naj bo ${NEPREVERJENO})`);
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
      if (!smeNadomestiti(m, t.meta)) { n.push(`${m.id} (potrdil ${m.potrdil}) ne more nadomestiti ${c}, ki jo je potrdil j`); continue; }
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

// Stanje ob enem poskusu zapisa. Vrstni red je pomemben: živa veja je že prebrana (konica), main se prebere ZA njo. Zapis, ki
// se medtem umakne iz čakalnice, je tako zagotovo na main in njegova številka se ne dodeli še enkrat.
function znane(koren, konica) {
  const f = prevzemi(koren, GLAVNA);
  if (!f.ok) return { ponovi: `veje ${GLAVNA} ni mogoče prebrati: ${f.napaka}` };
  return { vsi: prekrij(izVeje(koren, ref(GLAVNA), MAPA, "main"), izVeje(koren, konica, CAKAJO, "čaka na PR"), lokalne(koren)) };
}
// Samo napake, ki jih je prinesla ta sprememba (starih ni kriv, kdor zdaj piše).
const noveNapake = (prej, po) => { const s = new Set(napakeRegistra(prej)); return napakeRegistra(prekrij(po)).filter((x) => !s.has(x)); };

// Nova odločitev: številka in zapis na živi veji sta eno dejanje (push), šele nato nastane lokalna datoteka.
export function nova(koren, meta, r) {
  const telo = Object.fromEntries(Object.entries(r).filter(([, v]) => v).map(([k, v]) => [k, ocisti(v)]));
  const izid = zapisiNaVejo(koren, (konica) => {
    const { vsi, ponovi } = znane(koren, konica);
    if (ponovi) return { ponovi };
    const po = new Map(vsi.map((z) => [z.id, z]));
    const id = idIz(Math.max(0, ...vsi.map((z) => stevilka(z.id))) + 1);
    const cas = zdajUtc();
    const besedilo = sestaviAdr({ ...meta, id, spremenjeno: cas }, telo);
    const z = zapis(`${MAPA}/${id}.md`, besedilo, "čaka na PR");
    const napake = napakeZapisa(z);
    for (const k of ["nadomesca", "izjema_od", "povezane"]) for (const c of meta[k] || []) if (!po.has(c)) napake.push(`${k}: ${c} ne obstaja`);
    if (meta.kljuc && ZAVEZUJE.includes(meta.stanje)) for (const x of vsi) if (x.meta.kljuc === meta.kljuc && ZAVEZUJE.includes(x.meta.stanje) && !(meta.nadomesca || []).includes(x.id)) napake.push(`za »${meta.kljuc}« že velja ${x.id} (${x.meta.naslov}): dodaj --nadomesca ${x.id} ali izberi drug ključ`);
    if (!napake.length) napake.push(...noveNapake(vsi, [...vsi, z]).filter((x) => !/manjka nadomescena_z/.test(x)));
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    // Nadomeščene gredo v isti PR v najnovejši različici, tudi če same še čakajo na svoj PR.
    const stare = ZAVEZUJE.includes(meta.stanje) ? (meta.nadomesca || []).map((s) => po.get(s)).map((t) => ({ id: t.id, besedilo: nadomesceno(t, id, cas) })) : [];
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo, stare } };
  }, ({ id }) => `Spomin: ${id} ${meta.naslov}`);
  if (izid.ok) for (const x of [izid.rezultat, ...izid.rezultat.stare]) zapisiLokalno(koren, x.id, x.besedilo);
  return izid;
}

export function zapisiLokalno(koren, id, besedilo) {
  fs.mkdirSync(path.join(koren, MAPA), { recursive: true });
  fs.writeFileSync(path.join(koren, MAPA, `${id}.md`), besedilo);
}
function nadomesceno(z, novi, cas) {
  const meta = { ...z.meta, nadomescena_z: [...new Set([...(z.meta.nadomescena_z || []), novi])], spremenjeno: casPo(z.meta.spremenjeno, cas) };
  if (ZAVEZUJE.includes(meta.stanje)) meta.stanje = "NADOMEŠČENO";
  return sestavi(meta, z.telo);
}

// Sprememba obstoječe odločitve (stanje, izvedba, PR, commit …): nova različica gre v cakajo/ in v lokalno datoteko.
export function popravi(koren, id, sprememba) {
  const izid = zapisiNaVejo(koren, (konica) => {
    const { vsi, ponovi } = znane(koren, konica);
    if (ponovi) return { ponovi };
    const z = vsi.find((x) => x.id === id);
    if (!z) throw new Error(`NEVELJAVNO\n${id} ne obstaja`);
    // Odobritev se ne podeduje: kdor odločitev pripiše j ali spremeni stanje odločitve, ki jo je potrdil j, navede nov dokaz.
    const postaneJ = jeJ(sprememba.potrdil) && !jeJ(z.meta.potrdil);
    const drugoStanje = sprememba.stanje && sprememba.stanje !== z.meta.stanje && jeJ(sprememba.potrdil || z.meta.potrdil);
    if ((postaneJ || drugoStanje) && !sprememba.odobritev) throw new Error(`NEVELJAVNO\n${id}: ${postaneJ ? "potrdil j" : "novo stanje odločitve, ki jo je potrdil j,"} zahteva --odobritev "<kartica ali besede j, ki to imenujejo>"`);
    const meta = { ...z.meta, spremenjeno: casPo(z.meta.spremenjeno) };
    for (const [k, v] of Object.entries(sprememba)) meta[k] = Array.isArray(v) ? [...new Set([...(meta[k] || []), ...v])] : v;
    if (sprememba.odobritev && jeJ(z.meta.potrdil) && !sprememba.odobritev.includes(z.meta.odobritev)) meta.odobritev = `${sprememba.odobritev}; prej: ${z.meta.odobritev}`;
    const besedilo = sestavi(meta, z.telo);
    const nov = zapis(`${MAPA}/${id}.md`, besedilo, "čaka na PR");
    const napake = napakeZapisa(nov);
    if (!napake.length) napake.push(...noveNapake(vsi, vsi.map((x) => (x.id === id ? nov : x))));
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo } };
  }, () => `Spomin: ${id} ${Object.keys(sprememba).join(", ")}`);
  if (izid.ok) zapisiLokalno(koren, id, izid.rezultat.besedilo);
  return izid;
}

// Prepiše čakajoče zapise v delovno mapo, da gredo v ta PR (spremembe niti brez svojega PR in reševanje sporov v Gitu).
// Če je main novejši, a mu manjka podatek iz čakalnice, se podatka združita.
export function prevzemiCakajoce(koren, idji = []) {
  for (const v of [VEJA, GLAVNA]) { const f = prevzemi(koren, v); if (!f.ok) return { ok: false, napaka: `veje ${v} ni mogoče prebrati: ${f.napaka}` }; }
  const main = new Map(izVeje(koren, ref(GLAVNA), MAPA, "main").map((z) => [z.id, z]));
  const cakajo = new Map(izVeje(koren, ref(VEJA), CAKAJO, "čaka na PR").map((z) => [z.id, z]));
  const manjka = idji.filter((id) => !main.has(id) && !cakajo.has(id));
  if (manjka.length) return { ok: false, napaka: `ni na main in ne čaka: ${manjka.join(", ")}` };
  const zapisani = [];
  for (const id of idji.length ? idji : cakajo.keys()) {
    const m = main.get(id), c = cakajo.get(id);
    const z = prekrij([m, c].filter(Boolean))[0];
    if (m && c && !pokriva(m, c)) {
      for (const k of PODATKI) { const s = [...new Set([...(m.meta[k] || []), ...(c.meta[k] || [])])]; if (s.length) z.meta[k] = s; }
      if (!String(z.meta.odobritev).includes(String(c.meta.odobritev))) z.meta.odobritev = `${z.meta.odobritev}; tudi: ${c.meta.odobritev}`;
      z.meta.spremenjeno = casPo([m, c].map((x) => String(x.meta.spremenjeno)).sort().at(-1), "");
    }
    zapisiLokalno(koren, id, sestavi(z.meta, z.telo));
    zapisani.push(id);
  }
  return { ok: true, zapisani };
}
