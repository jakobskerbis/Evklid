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
      if (ZAVEZUJE.includes(t.meta.stanje)) { t.meta.stanje = "NADOMEŠČENO"; t.meta.nadomescena_z = [...new Set([...(t.meta.nadomescena_z || []), z.id])]; t.meta.spremenjeno = casPo(t.meta.spremenjeno, String(z.meta.spremenjeno)); }
    }
  }
  return vsi;
}

// Ali različica na main vsebuje vse iz čakajoče različice (tedaj se čakajoča sme umakniti)? Isti čas in ista številka nista
// dovolj: vsebina mora biti enaka. Novejša na main sme imeti samo VEČ povezav (PR, commiti …) ali biti medtem nadomeščena.
const PODATKI = ["pr", "issues", "commiti", "datoteke", "povezane", "nadomesca", "nadomescena_z", "izjema_od", "dokazi", "pravila"];
const SLED = ["spremenjeno", "stanje", "aliases", "tags", ...PODATKI];
const enakoBistvo = (a, b) => { const bistvo = (z) => JSON.stringify([Object.entries(z.meta).filter(([k, v]) => !SLED.includes(k) && v !== "").sort(), z.telo.trim()]); return bistvo(a) === bistvo(b); };
export function pokriva(main, caka) {
  if (!main) return false;
  if (main.besedilo.trim() === caka.besedilo.trim()) return true;
  return String(main.meta.spremenjeno) > String(caka.meta.spremenjeno) && enakoBistvo(main, caka)
    && [caka.meta.stanje, "NADOMEŠČENO"].includes(main.meta.stanje) && PODATKI.every((k) => (caka.meta[k] || []).every((x) => (main.meta[k] || []).includes(x)));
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

// Besedilo, ki samo pove, da odobritve (še) ni. »Brez …« in »Predlog …« sta dokaz, če sledi navedek j ali kartica.
const niDokaz = (t) => /^(še\s+)?(ni|nič|nic|nihče|nihce|čaka|caka|nepreverjeno)(?!\p{L})/iu.test(t.trim()) || (/^(še\s+)?(brez|predlog|predlagano)(?!\p{L})/iu.test(t.trim()) && !/»|kartic|sporočil/i.test(t));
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
  if (jeJ(m.potrdil) && (!m.odobritev || niDokaz(m.odobritev))) n.push(`${z.pot}: potrdil j, a brez dokaza odobritve (potrdil naj bo ${NEPREVERJENO})`);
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
    for (const k of ["nadomesca", "nadomescena_z", "izjema_od", "povezane"]) for (const c of m[k] || []) if (!po.has(c)) n.push(`${m.id}: ${k} kaže na neobstoječ ${c} (če čaka na živi veji: node scripts/spomin.mjs prevzemi ${c})`);
    for (const c of m.nadomesca || []) {
      const t = po.get(c);
      if (!t || !ZAVEZUJE.concat("NADOMEŠČENO", "PREKLICANO").includes(m.stanje)) continue;
      if (!smeNadomestiti(m, t.meta)) { n.push(`${m.id} (potrdil ${m.potrdil}) ne more nadomestiti ${c}, ki jo je potrdil j`); continue; }
      if (ZAVEZUJE.includes(t.meta.stanje)) n.push(`${m.id} nadomešča ${c}, ta pa je še ${t.meta.stanje}`);
      if (!(t.meta.nadomescena_z || []).includes(m.id)) n.push(`${c}: manjka nadomescena_z ${m.id}`);
    }
    for (const c of m.izjema_od || []) if (ZAVEZUJE.includes(m.stanje) && po.has(c) && !smeNadomestiti(m, po.get(c).meta)) n.push(`${m.id} (potrdil ${m.potrdil}) ne more biti izjema od ${c}, ki jo je potrdil j`);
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
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo, stare: spremljevalci(koren, vsi, z) } };
  }, ({ id }) => `Spomin: ${id} ${meta.naslov}`);
  if (izid.ok) for (const x of [izid.rezultat, ...izid.rezultat.stare]) zapisiLokalno(koren, x.id, x.besedilo);
  return izid;
}

export function zapisiLokalno(koren, id, besedilo) {
  fs.mkdirSync(path.join(koren, MAPA), { recursive: true });
  fs.writeFileSync(path.join(koren, MAPA, `${id}.md`), besedilo);
}
// Kaj mora poleg spremenjenega zapisa v isti PR: odločitve, ki jih je nadomestil (iz najnovejše različice, ne iz lokalne
// kopije), in tiste, na katere kaže, pa jih v tej mapi še ni (sicer bi PR padel na »neobstoječ ADR«).
function spremljevalci(koren, vsi, z) {
  const prej = new Map(vsi.map((x) => [x.id, x])), doma = new Set(lokalne(koren).map((x) => x.id)), out = new Map();
  const po = prekrij([...vsi.filter((x) => x.id !== z.id), z]);
  for (const x of po) if (x.id !== z.id && prej.get(x.id)?.meta.stanje !== x.meta.stanje) out.set(x.id, sestavi({ ...x.meta, spremenjeno: casPo(prej.get(x.id).meta.spremenjeno) }, x.telo));
  const vrsta = [z];
  while (vrsta.length) { const x = vrsta.pop(); for (const k of ["nadomesca", "nadomescena_z", "izjema_od", "povezane"]) for (const c of x.meta[k] || []) { const t = po.find((y) => y.id === c); if (t && !doma.has(c)) { doma.add(c); if (!out.has(c)) out.set(c, t.besedilo); vrsta.push(t); } } }
  return [...out].map(([id, besedilo]) => ({ id, besedilo }));
}

// Odobritev se ne podeduje in se ne zaobide: pri odločitvi, ki jo je (ali naj bi jo) potrdil j, spremembo pomena nosi nov
// dokaz; j-jeve potrditve ni mogoče znižati, zavezujoče stanje pa zahteva nekoga, ki ga je potrdil.
function preveriOdobritev(id, prej, po, novDokaz) {
  const n = [];
  if (jeJ(prej.potrdil) && !jeJ(po.potrdil)) n.push(`${id}: potrdil j, tega ni mogoče spremeniti v »${po.potrdil}« (za drugačno odločitev zapiši novo)`);
  if ((jeJ(prej.potrdil) || jeJ(po.potrdil)) && !novDokaz) for (const k of ["potrdil", "stanje", "navodilo"]) if ((prej[k] || "") !== (po[k] || "")) n.push(`${id}: sprememba polja ${k} pri odločitvi, ki jo potrdi j, zahteva --odobritev "<kartica ali besede j, ki to imenujejo>"`);
  if (ZAVEZUJE.includes(po.stanje) && !["j", "koordinator", "nit"].includes(po.potrdil) && !(ZAVEZUJE.includes(prej.stanje) && prej.potrdil === po.potrdil)) n.push(`${id}: ${po.stanje} brez dokazane potrditve (potrdil ${po.potrdil})`);
  if (ZAVEZUJE.includes(po.stanje) && !ZAVEZUJE.includes(prej.stanje) && niDokaz(po.odobritev || "")) n.push(`${id}: ${po.stanje}, polje odobritev pa pravi »${po.odobritev}«`);
  return n;
}

// Sprememba obstoječe odločitve (stanje, izvedba, PR, commit …): nova različica gre v cakajo/ in v lokalno datoteko.
// izDatoteke: popravljeno besedilo lokalne datoteke (naslov, navedek, telo) postane najnovejša različica za vse.
export function popravi(koren, id, sprememba, { izDatoteke = false } = {}) {
  const izid = zapisiNaVejo(koren, (konica) => {
    const { vsi, ponovi } = znane(koren, konica);
    if (ponovi) return { ponovi };
    const tuje = prekrij(izVeje(koren, ref(GLAVNA), MAPA, "main"), izVeje(koren, konica, CAKAJO, "čaka na PR"));
    const z = (izDatoteke && tuje.find((x) => x.id === id)) || vsi.find((x) => x.id === id);
    if (!z) throw new Error(`NEVELJAVNO\n${id} ne obstaja`);
    let osnova = z;
    if (izDatoteke) {
      osnova = lokalne(koren).find((x) => x.id === id);
      if (!osnova || osnova.brezGlave || /^<{7} /m.test(osnova.besedilo)) throw new Error(`NEVELJAVNO\n${id}: lokalne datoteke ni ali ima oznake spora (najprej prevzemi ${id})`);
      if (String(osnova.meta.spremenjeno) < String(z.meta.spremenjeno)) throw new Error(`NEVELJAVNO\n${id}: lokalna datoteka je starejša od skupne (${z.meta.spremenjeno}); poženi prevzemi ${id} in popravi znova`);
      osnova = { ...osnova, meta: { ...osnova.meta } };
      for (const k of PODATKI) { const u = [...new Set([...(z.meta[k] || []), ...(osnova.meta[k] || [])])]; if (u.length) osnova.meta[k] = u; }
    }
    const meta = { ...osnova.meta, spremenjeno: casPo([z, osnova].map((x) => String(x.meta.spremenjeno)).sort().at(-1)) };
    for (const [k, v] of Object.entries(sprememba)) meta[k] = Array.isArray(v) ? [...new Set([...(meta[k] || []), ...v])] : v;
    const novDokaz = Boolean(sprememba.odobritev);
    if (novDokaz && jeJ(z.meta.potrdil) && !sprememba.odobritev.includes(z.meta.odobritev)) meta.odobritev = `${sprememba.odobritev}; prej: ${z.meta.odobritev}`;
    const besedilo = sestavi(meta, osnova.telo);
    const nov = zapis(`${MAPA}/${id}.md`, besedilo, "čaka na PR");
    const napake = [...preveriOdobritev(id, z.meta, meta, novDokaz), ...napakeZapisa(nov)];
    if (!napake.length) napake.push(...noveNapake(vsi, vsi.map((x) => (x.id === id ? nov : x))).filter((x) => !/manjka nadomescena_z/.test(x)));
    if (napake.length) throw new Error(`NEVELJAVNO\n${napake.join("\n")}`);
    return { spremembe: new Map([[`${CAKAJO}/${id}.md`, besedilo]]), rezultat: { id, besedilo, stare: spremljevalci(koren, vsi, nov) } };
  }, () => `Spomin: ${id} ${[...Object.keys(sprememba), izDatoteke && "besedilo"].filter(Boolean).join(", ")}`);
  if (izid.ok) for (const x of [izid.rezultat, ...izid.rezultat.stare]) zapisiLokalno(koren, x.id, x.besedilo);
  return izid;
}

// Prepiše čakajoče zapise v delovno mapo, da gredo v ta PR (spremembe niti brez svojega PR in reševanje sporov v Gitu). Če je
// main novejši, a mu manjka podatek iz čakalnice, se povezave združijo, združena različica pa gre tudi nazaj v čakalnico:
// po združitvi PR sta enaki in se zapis umakne. Ročno popravljene lokalne datoteke ne prepiše.
export function prevzemiCakajoce(koren, idji = []) {
  return zapisiNaVejo(koren, (konica) => {
    const f = prevzemi(koren, GLAVNA);
    if (!f.ok) return { ponovi: `veje ${GLAVNA} ni mogoče prebrati: ${f.napaka}` };
    const poId = (l) => new Map(l.map((z) => [z.id, z]));
    const main = poId(izVeje(koren, ref(GLAVNA), MAPA, "main")), cakajo = poId(izVeje(koren, konica, CAKAJO, "čaka na PR")), doma = poId(lokalne(koren));
    const manjka = idji.filter((id) => !main.has(id) && !cakajo.has(id));
    if (manjka.length) throw new Error(`NEVELJAVNO\nni na main in ne čaka: ${manjka.join(", ")}`);
    const spremembe = new Map(), zapisani = [], obdrzani = [];
    for (const id of idji.length ? idji : cakajo.keys()) {
      const m = main.get(id), c = cakajo.get(id), l = doma.get(id);
      const z = prekrij([m, c].filter(Boolean))[0];
      let besedilo = sestavi(z.meta, z.telo);
      const unija = (k) => [...new Set([...(m?.meta[k] || []), ...(c?.meta[k] || [])])];
      if (m && c && !pokriva(m, c) && (m.meta.spremenjeno >= c.meta.spremenjeno || PODATKI.some((k) => unija(k).length > (z.meta[k] || []).length))) {
        for (const k of PODATKI) if (unija(k).length) z.meta[k] = unija(k);
        z.meta.spremenjeno = casPo([m, c].map((x) => String(x.meta.spremenjeno)).sort().at(-1), "");
        besedilo = sestavi(z.meta, z.telo);
        spremembe.set(`${CAKAJO}/${id}.md`, besedilo);
      }
      if (l && !/^<{7} /m.test(l.besedilo) && l.besedilo.trim() !== besedilo.trim() && ![m, c].some((x) => x?.besedilo.trim() === l.besedilo.trim()) && String(l.meta.spremenjeno) >= String(z.meta.spremenjeno)) {
        if (c && pokriva(l, c)) { obdrzani.push(id); continue; }
        throw new Error(`NEVELJAVNO\n${id}: v tvoji mapi je ročno popravljena različica. Shrani jo za vse s \`popravi ${id} --iz-datoteke\` ali jo zavrzi z git in poženi znova.`);
      }
      zapisani.push({ id, besedilo });
    }
    return { spremembe, rezultat: { zapisani, obdrzani } };
  }, () => "Spomin: združene različice odločitev");
}
