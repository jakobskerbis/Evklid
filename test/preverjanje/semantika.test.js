// Enotna matematična semantika (docs/preverjanje/enotna-semantika.md, brief j 17. 12. 2026, točka 5): regresijski nabor
// test/fixtures/semantika/primeri.json skozi vse izvedbe (scripts/preverjanje/semantika-diff.mjs).
// Vsak par primer × izvedba, ki ni na seznamu znanih napak (znane-napake.json), se mora ujemati s specifikacijo ali se
// vzdržati (»ne« ni dovoljen). Znane napake tečejo kot todo; test pade, ko katera začne veljati (»da«), da se seznam
// krči s popravki; pade tudi, ko se znana napaka le še vzdrži (seznam posodobi). Izjema adapterja ni vzdržana sodba.
// Brez SymPy (worker ni na voljo) izvedbe sympy, klepet in klepet-prvo izpustimo, kot drugi testi.
import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { zazeni, PRIMERI, pricakovanRezultat, primerjajRacun, razcleni, izracunaj, tocno, resitveIzBesedila, IZVEDBE } from "../../scripts/preverjanje/semantika-diff.mjs";

const ZNANE = JSON.parse(readFileSync(new URL("../fixtures/semantika/znane-napake.json", import.meta.url), "utf8")).napake;
const { primeri: NABOR } = JSON.parse(readFileSync(PRIMERI, "utf8"));
const kljuc = (primer, izvedba) => `${primer}|${izvedba}`;
const znane = new Map(ZNANE.map((z) => [kljuc(z.primer, z.izvedba), z]));
const por = await zazeni();

test("nabor: enolični id, vsa polja specifikacije, vsi primeri iz briefa", () => {
  const ids = NABOR.map((p) => p.id);
  assert.equal(new Set(ids).size, ids.length);
  for (const p of NABOR) {
    for (const k of ["id", "podrocje", "vrsta", "domena", "pricakovano", "enakovredni", "pricakovana_sodba", "vir", "prioriteta"]) assert.ok(k in p, `${p.id}: manjka ${k}`);
    assert.match(p.prioriteta, /^P[0-3]$/);
    assert.ok(["R", "C", "naloga"].includes(p.domena), p.id);
    for (const s of p.pricakovana_sodba) assert.ok(["pravilno", "napačno", "brez sodbe"].includes(s.sodba), `${p.id}: ${s.sodba}`);
  }
  const vhodi = new Set(NABOR.map((p) => p.vhod));
  for (const v of ["(-1)^(1/10^13)", "(-1)^(333333333333/10^12)", "(-8)^(1/3)", "(i-i)^(-1)", "0^(-1)", "i^1000000000000", "i^9007199254740991", "1/x = 10^16", "1/(x^2 - 4) = 10^13", "1/(x - 1000) = 10^30", "arccot(-1)", "cos(x) = 0", "tan(x)^2 = 1", "0,7·0,5", "(25·3,4 + 23·4,2)/48", "2E-5·x"]) {
    assert.ok(vhodi.has(v), `manjka primer iz briefa: ${v}`);
  }
  assert.ok(NABOR.length >= 120, `primerov ${NABOR.length}`);
});

test("referenčni izračun: točni ulomki ločijo rešitev od pola, družine na [0, 2π)", () => {
  assert.notDeepEqual(tocno(razcleni("1000 + 10^(-30)")), tocno(razcleni("1000")));
  assert.deepEqual(tocno(razcleni("0,35")), [7n, 20n]);
  const v = izracunaj("3π/4");
  assert.ok(Math.abs(v[0] - (3 * Math.PI) / 4) < 1e-15);
  const mi = izracunaj("-i");
  assert.ok(mi[0] === 0 && mi[1] === -1);
  const p = pricakovanRezultat(NABOR.find((x) => x.vhod === "tan(x)^2 = 1"));
  assert.equal(p.vs.length, 4);
  assert.equal(resitveIzBesedila("x = ±√2 ali x = 3").length, 3);
  // izpis izključene točke ni rešitev, tudi ko je v plavajoči vejici enak rešitvi
  const pol = pricakovanRezultat(NABOR.find((x) => x.vhod === "1/(x - 1000) = 10^30"));
  assert.equal(primerjajRacun(pol, { t: "resitve", vs: [{ v: [1000, 0] }] }).izid, "ne");
  assert.equal(primerjajRacun(pol, { t: "resitve", vs: [{ v: [1000, 0], q: tocno(razcleni("1000 + 10^(-30)")) }] }).izid, "da");
});

test("seznam znanih napak se nanaša na obstoječe primere in izvedbe", () => {
  const ids = new Set(NABOR.map((p) => p.id));
  const izv = new Set(IZVEDBE.map((i) => i.id));
  for (const z of ZNANE) {
    assert.ok(ids.has(z.primer), z.primer);
    assert.ok(izv.has(z.izvedba), z.izvedba);
    assert.ok(z.razlog, `${z.primer} ${z.izvedba}: manjka razlog`);
  }
  assert.equal(znane.size, ZNANE.length, "podvojen vnos");
});

test("izvedbe, ki niso na seznamu znanih napak, se ne motijo", () => {
  const nove = [];
  for (const r of por.primeri) {
    for (const [id, x] of Object.entries(r.rezultati)) {
      if (x.izid === "ne" && !znane.has(kljuc(r.id, id))) nove.push(`${r.id} ${id}: ${x.dejansko} (pričakovano ${r.pricakovano})`);
    }
  }
  assert.deepEqual(nove, [], "nove napake (ali dopolni specifikacijo, ali popravi izvedbo)");
});

test("znana napaka, ki se zdaj vzdrži (»ne« → »vzdrzan«), mora s seznama ali dobi nov razlog", () => {
  const vzdrzane = [];
  for (const r of por.primeri) {
    for (const [id, x] of Object.entries(r.rezultati)) if (x.izid === "vzdrzan" && znane.has(kljuc(r.id, id))) vzdrzane.push(`${r.id} ${id}: ${x.dejansko}`);
  }
  assert.deepEqual(vzdrzane, [], "izvedba se zdaj vzdrži: posodobi test/fixtures/semantika/znane-napake.json (odstrani vnos)");
});

test("adapterji in izvedbe ne vržejo izjeme (izjema ni vzdržana sodba)", () => {
  const izjeme = [];
  for (const r of por.primeri) for (const [id, x] of Object.entries(r.rezultati)) if (x.izid === "izjema") izjeme.push(`${r.id} ${id}: ${x.dejansko}${x.sodbe ? ` ${JSON.stringify(x.sodbe.filter((s) => s.izid === "izjema"))}` : ""}`);
  assert.deepEqual(izjeme, []);
  for (const s of Object.values(por.povzetek.po_izvedbah)) assert.equal(s.izjema, 0);
});

test("klepet sodi kot produkcija v dveh sporočilih: trditev o polu najprej sodi stepVerdict (SEM-105, SEM-132)", { skip: por.povzetek.sympy ? false : "SymPy ni na voljo" }, () => {
  for (const id of ["SEM-105", "SEM-132"]) {
    const pol = por.primeri.find((p) => p.id === id).rezultati.klepet.sodbe.find((s) => s.pricakovano === "napačno");
    assert.notEqual(pol.dejansko, "brez sodbe", `${id}: ${JSON.stringify(pol)}`);
    assert.match(pol.opomba, /^stepVerdict/, `${id}: ${JSON.stringify(pol)}`);
  }
});

test("znana napaka, ki zdaj velja, mora s seznama", () => {
  const popravljene = [];
  for (const r of por.primeri) {
    for (const [id, x] of Object.entries(r.rezultati)) if (x.izid === "da" && znane.has(kljuc(r.id, id))) popravljene.push(`${r.id} ${id}`);
  }
  assert.deepEqual(popravljene, [], "odstrani jih iz test/fixtures/semantika/znane-napake.json");
});

for (const z of ZNANE) {
  const r = por.primeri.find((p) => p.id === z.primer);
  const x = r?.rezultati[z.izvedba];
  const tece = x && x.izid !== "na";
  test(`znana napaka ${z.primer} ${z.izvedba}`, { todo: tece ? z.razlog : false, skip: tece ? false : "izvedba ni tekla (SymPy ni na voljo)" }, () => {
    assert.notEqual(x.izid, "ne", `${x.dejansko}`);
  });
}

test("izvedba teče v manj kot dveh minutah", () => {
  assert.ok(por.povzetek.trajanje_ms < 120_000, `${por.povzetek.trajanje_ms} ms`);
});
