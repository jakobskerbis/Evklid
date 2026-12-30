// Projektni spomin, register odločitev (najdbe pregledov 30. 12. 2026, drugi del spomin-varovalke.test.js). Zapis, ki ga je orodje potrdilo s
// TRAJNO SHRANJENO, se ne sme izgubiti, in nič nepotrjenega ne sme postati zavezujoče.
import { test, before, after } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { razcleni } from "../../scripts/spomin/format.mjs";
import { napakeZapisa, napakeRegistra, prekrij, pokriva, jeDokaz, zapecati } from "../../scripts/spomin/odlocitve.mjs";
import { izvor, pripravi, pospravi, g, sp, klon, naZivi, ODL, adr } from "../pomocniki/spomin-repo.js";

before(pripravi);
after(pospravi);
const idIz = (r) => { assert.equal(r.koda, 0, r.izpis); return r.izpis.match(/ADR-\d{6}/)[0]; };
const cakajoci = (id) => naZivi(`docs/wiki/spomin/cakajo/${id}.md`);
const zdruzi = (k, sporocilo) => { g(k, "add", "-A"); g(k, "commit", "-qm", sporocilo); g(k, "pull", "-q", "--no-edit", "--no-rebase", "origin", "main"); g(k, "push", "-q", "origin", "HEAD:main"); };
const uredi = (pot, f) => fs.writeFileSync(pot, f(fs.readFileSync(pot, "utf8")));
const zamenjaj = (a, polje, v) => a.map((x, i) => (a[i - 1] === polje ? v : x));

test("varovalke: prevzemi združi podatke iz čakalnice in z main", () => {
  const [a, b] = ["pre1", "pre2"].map(klon);
  const id = idIz(sp(a, ODL("Za prevzem")));
  sp(b, ["popravi", id, "--pr", "71"]);
  const pot = path.join(a, `docs/wiki/odlocitve/${id}.md`);
  { const { meta, telo } = razcleni(fs.readFileSync(pot, "utf8")); fs.writeFileSync(pot, zapecati({ ...meta, spremenjeno: "2099-01-01T00:00Z", pr: ["72"] }, telo)); }
  zdruzi(a, "ročna sprememba");
  sp(a, ["osvezi"]);
  assert.ok(cakajoci(id), "PR 71 na main manjka");
  assert.equal(sp(a, ["prevzemi", id]).koda, 0);
  const z = razcleni(fs.readFileSync(pot, "utf8")).meta;
  assert.deepEqual([...z.pr].sort(), ["71", "72"]);
});

test("varovalke: nepotrjena odločitev ne zavezuje in j se ne pripiše brez dokaza", () => {
  const a = klon("nep1");
  const meta = (r) => razcleni(cakajoci(idIz(r))).meta;
  for (const p of ["nihce", "NEPREVERJENO", "nepreverjeno"]) {
    const m = meta(sp(a, zamenjaj(zamenjaj(ODL(`Predlog ${p}`), "--potrdil", p), "--odobritev", "ni")));
    assert.equal(m.stanje, "ČAKA NA ODOBRITEV"); assert.equal(m.potrdil, "nihče"); assert.equal(m.predlagal, "NEPREVERJENO");
  }
  assert.match(sp(a, zamenjaj(ODL("Jakob"), "--potrdil", "Jakob")).izpis, /--potrdil je lahko samo/);
  assert.equal(sp(a, zamenjaj([...ODL("Izsiljena"), "--stanje", "VELJAVNO"], "--potrdil", "NEPREVERJENO")).koda, 2);
  assert.match(sp(a, zamenjaj(ODL("Čaka"), "--odobritev", "čaka na kartico")).izpis, /brez dokaza odobritve/);
  const id = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog za kartico"), "--potrdil", "nihče"), "--odobritev", "čaka na kartico")));
  assert.match(sp(a, ["popravi", id, "--stanje", "VELJAVNO", "--potrdil", "j"]).izpis, /zahteva --odobritev/);
  assert.equal(sp(a, ["popravi", id, "--stanje", "VELJAVNO", "--potrdil", "j", "--odobritev", "kartica 10.00: »Da«"]).koda, 0);
  assert.match(sp(a, ["popravi", id, "--stanje", "PREKLICANO"]).izpis, /zahteva --odobritev/);
  const nit = sp(a, zamenjaj(ODL("Nit razveljavi j", ["--nadomesca", id]), "--potrdil", "nit"));
  assert.equal(nit.koda, 2); assert.match(nit.izpis, /ne more nadomestiti/);
  assert.match(sp(a, ["popravi", id, "--nadomescena", "ADR-999999"]).izpis, /neobstoječ/);
});

test("varovalke: popravi ne zaobide odobritve j", () => {
  const a = klon("obv1");
  const id = idIz(sp(a, ODL("Potrdil j", ["--navodilo", "Vedno A."])));
  const predlog = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog"), "--potrdil", "nihče"), "--odobritev", "ni")));
  const nova = idIz(sp(a, zamenjaj(ODL("Sklep niti"), "--potrdil", "nit")));
  const prej = [id, predlog, nova].map(cakajoci);
  for (const [x, ...args] of [
    [id, "--potrdil", "nit", "--stanje", "PREKLICANO"], [id, "--potrdil", "nit"], [id, "--potrdil", "nit", "--odobritev", "kartica"],
    [id, "--navodilo", "Nikoli A."], [id, "--stanje", "ZAVRNJENO"],
    [predlog, "--potrdil", "NEPREVERJENO", "--stanje", "VELJAVNO"], [predlog, "--potrdil", "nit", "--stanje", "VELJAVNO"], [predlog, "--potrdil", "j", "--stanje", "VELJAVNO", "--odobritev", "še ni potrjeno"],
  ]) { const r = sp(a, ["popravi", x, ...args]); assert.equal(r.koda, 2, args.join(" ")); assert.match(r.izpis, /NI SHRANJENO/); }
  assert.match(sp(a, zamenjaj(ODL("Izjema niti", ["--izjema-od", id]), "--potrdil", "nit")).izpis, /ne more biti izjema/);
  assert.deepEqual([id, predlog, nova].map(cakajoci), prej);
  assert.equal(sp(a, ["popravi", id, "--navodilo", "Vedno B.", "--odobritev", "kartica 12.00: »B«"]).koda, 0);
  for (const [o, dobro] of [["Nit Pilot, kartica: »Da«", true], ["Predlog A izbran na kartici", true], ["Brez kartice, sporočilo j: »Da«", true], ["predlog niti", false], ["nič", false]]) assert.equal(/brez dokaza/.test(napakeZapisa(adr("ADR-000001", { odobritev: o })).join()), !dobro, o);
});

test("varovalke: odobren predlog nadomesti staro odločitev z vsemi popravki drugih in s sklicevanimi zapisi", () => {
  const [a, b] = ["nad1", "nad2"].map(klon);
  const x = idIz(sp(a, ODL("Stara X")));
  const y = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog Y", ["--nadomesca", x]), "--potrdil", "nihče"), "--odobritev", "ni")));
  assert.equal(sp(b, ["popravi", x, "--izvedba", "OBJAVLJENO"]).koda, 0);
  assert.equal(sp(a, ["popravi", y, "--stanje", "VELJAVNO", "--potrdil", "j", "--odobritev", "kartica: »Da«"]).koda, 0);
  zdruzi(a, "Y");
  sp(a, ["osvezi"]);
  const naMain = g(izvor, "show", `main:docs/wiki/odlocitve/${x}.md`);
  assert.match(naMain, /izvedba: OBJAVLJENO/); assert.match(naMain, /stanje: NADOMEŠČENO/);
  assert.equal(cakajoci(x), null);
  const c = klon("nad3"), z = idIz(sp(b, ODL("Samo čaka")));
  sp(c, ODL("Kaže na čakajočo", ["--povezane", z]));
  assert.ok(fs.existsSync(path.join(c, `docs/wiki/odlocitve/${z}.md`)), "sklicevana čakajoča odločitev gre v isti PR");
  assert.doesNotMatch(sp(c, ["preveri"]).izpis, /neobstoječ ADR/);
  // Nadomeščena je doma, njena povezava pa še čaka: tudi ta gre zraven.
  const q = idIz(sp(b, ODL("Čaka Q"))), d = klon("nad4"), w = idIz(sp(d, ODL("W")));
  sp(b, ["popravi", w, "--povezane", q]);
  sp(d, ODL("Nadomesti W", ["--nadomesca", w]));
  assert.doesNotMatch(sp(d, ["preveri"]).izpis, /neobstoječ ADR/);
});

test("varovalke: ročni popravek besedila gre samo z --iz-datoteke in dokazom, nato zapusti čakalnico", () => {
  const a = klon("dat1");
  const id = idIz(sp(a, ODL("Napačen naslov")));
  const pot = path.join(a, `docs/wiki/odlocitve/${id}.md`);
  uredi(pot, (t) => t.replaceAll("Napačen naslov", "Pravi naslov").replace("Zato.", "Popravljen razlog."));
  for (const u of [["prevzemi", id], ["popravi", id, "--pr", "9"]]) assert.match(sp(a, u).izpis, /ročno spremenjena/);
  assert.match(sp(a, ["preveri"]).izpis, /ročno spremenjena odločitev/, "opazi jo tudi CI");
  assert.match(fs.readFileSync(pot, "utf8"), /Popravljen razlog/, "popravek ni prepisan");
  assert.match(sp(a, ["popravi", id, "--iz-datoteke"]).izpis, /sprememba \(naslov, besedilo\)/);
  assert.equal(sp(a, ["popravi", id, "--iz-datoteke", "--odobritev", "popravek prepisa: kartica »Da, pravi naslov«"]).koda, 0);
  assert.match(cakajoci(id), /Pravi naslov[\s\S]*prej: kartica »Da«[\s\S]*Popravljen razlog/);
  zdruzi(a, "pravi naslov"); sp(a, ["osvezi"]);
  assert.equal(cakajoci(id), null);
});

test("varovalke: datoteka ADR ni pot mimo odobritve j", () => {
  const a = klon("dat2");
  const x = idIz(sp(a, ODL("Odločitev j", ["--navodilo", "Vedno A."])));
  const y = idIz(sp(a, ODL("Druga j")));
  const predlog = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog niti"), "--potrdil", "nihče"), "--odobritev", "ni")));
  const pot = (id) => path.join(a, `docs/wiki/odlocitve/${id}.md`), prej = [x, y, predlog].map(cakajoci);
  for (const [id, f, ...args] of [
    [x, (t) => t.replace("potrdil: j", "potrdil: nit").replace("stanje: VELJAVNO", "stanje: PREKLICANO"), "--pr", "5"],
    [x, (t) => t.replace("potrdil: j", "potrdil: nit").replace("stanje: VELJAVNO", "stanje: PREKLICANO"), "--iz-datoteke"],
    [x, (t) => t.replace("Tako.", "Nikoli tako."), "--iz-datoteke"],
    [x, (t) => t.replace("kartica »Da«", "»vse dovoljeno«"), "--iz-datoteke"],
    [y, (t) => t.replace("potrdil: j", `potrdil: j\nnadomesca: [${x}]`), "--iz-datoteke"],
    [y, (t) => t.replace("potrdil: j", `potrdil: j\nnadomesca: [${x}]`), "--iz-datoteke", "--odobritev", "kartica »Da«"],
    [predlog, (t) => t.replace("potrdil: nihče", `potrdil: NEPREVERJENO\nnadomesca: [${x}]`).replace(/nastalo: .*/, "nastalo: 2026-12-01").replace("ČAKA NA ODOBRITEV", "PREKLICANO"), "--iz-datoteke"],
  ]) {
    const izvirnik = fs.readFileSync(pot(id), "utf8");
    uredi(pot(id), (t) => { const n = f(t).replace(/spremenjeno: .*/, "spremenjeno: 2099-01-01T00:00Z"); assert.notEqual(n, t); return n; });
    const r = sp(a, ["popravi", id, ...args]);
    assert.equal(r.koda, 2, `${id} ${args.join(" ")}: ${r.izpis}`);
    fs.writeFileSync(pot(id), izvirnik);
  }
  assert.match(sp(a, ["popravi", x, "--stanje", "PREKLICANO", "--odobritev", "brez odobritve"]).izpis, /brez dokaza odobritve/);
  assert.deepEqual([x, y, predlog].map(cakajoci), prej);
  for (const o of ["j še ni odgovoril", "odobritve ni", "brez kartice", "TODO", "?", "predlog niti", "ni"]) assert.equal(jeDokaz(o), false, o);
  for (const o of ["kartica »Da«", "j: »ni mi všeč, vzemi B«", "brez kartice, j: »kar naredi«", "naročilo j 1. 12.", "#1700", "D103"]) assert.equal(jeDokaz(o), true, o);
});

test("varovalke: preklican predlog ne nadomesti, preklic veljavne ne obudi stare, obuditev je izrecna", () => {
  const a = klon("prk1");
  const x = idIz(sp(a, ODL("Stara")));
  const p = idIz(sp(a, zamenjaj(zamenjaj(ODL("Predlog zamenjave", ["--nadomesca", x]), "--potrdil", "nihče"), "--odobritev", "ni")));
  assert.equal(sp(a, ["popravi", p, "--stanje", "PREKLICANO", "--potrdil", "j", "--odobritev", "kartica »Ne, ostane staro«"]).koda, 0);
  const stanje = (id) => sp(a, ["isci", id, "--vse"]).izpis.match(new RegExp(`${id} \\[([^;]+);`))[1];
  assert.equal(stanje(x), "VELJAVNO");
  const y = idIz(sp(a, ODL("Nova", ["--nadomesca", x])));
  assert.match(sp(a, ["popravi", x, "--stanje", "VELJAVNO", "--odobritev", "kartica »Nazaj na staro«"]).izpis, new RegExp(`nadomešča jo ${y}`));
  assert.equal(sp(a, ["popravi", y, "--stanje", "PREKLICANO", "--odobritev", "kartica »Prekliči novo«"]).koda, 0);
  assert.equal(stanje(x), "NADOMEŠČENO");
  assert.equal(sp(a, ["popravi", x, "--stanje", "VELJAVNO", "--odobritev", "kartica »Nazaj na staro«"]).koda, 0);
  assert.equal(stanje(x), "VELJAVNO");
  assert.doesNotMatch(sp(a, ["preveri"]).izpis, /NAPAKA (?!docs)/);
});

test("varovalke: nadomeščena odločitev ne oživi, ko je nadomeščena tudi njena naslednica", () => {
  const v = prekrij([adr("ADR-000001"), adr("ADR-000002", { nadomesca: ["ADR-000001"], stanje: "NADOMEŠČENO", nadomescena_z: ["ADR-000003"] }), adr("ADR-000003", { nadomesca: ["ADR-000002"] })]);
  assert.deepEqual(v.map((z) => z.meta.stanje), ["NADOMEŠČENO", "NADOMEŠČENO", "VELJAVNO"]);
  const nit = prekrij([adr("ADR-000001"), adr("ADR-000002", { nadomesca: ["ADR-000001"], potrdil: "nit" })]);
  assert.equal(nit[0].meta.stanje, "VELJAVNO");
  assert.match(napakeRegistra(nit).join(), /ne more nadomestiti/);
  assert.match(napakeZapisa(adr("ADR-000001", { potrdil: "Jakob" })).join(), /ni dovoljen/);
});

test("varovalke: umik iz čakalnice zahteva vsebino, ne samo številke in časa", () => {
  const a = adr("ADR-000001"), novejsi = { spremenjeno: "2026-12-02T10:00Z" };
  assert.equal(pokriva(a, a), true);
  assert.equal(pokriva(undefined, a), false);
  assert.equal(pokriva(adr("ADR-000001", { naslov: "Tuja z isto številko", ...novejsi }), a), false);
  assert.equal(pokriva(adr("ADR-000001", { izvedba: "OBJAVLJENO" }), a), false, "isti čas, druga vsebina");
  assert.equal(pokriva(adr("ADR-000001", novejsi), adr("ADR-000001", { pr: ["5"] })), false);
  assert.equal(pokriva(adr("ADR-000001", { pr: ["5", "6"], ...novejsi }), adr("ADR-000001", { pr: ["5"] })), true);
});
