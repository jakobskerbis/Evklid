#!/usr/bin/env node
// Trajni projektni spomin (j, 30. 12. 2026): odločitve, delovni zapisi niti in samodejni pregledi. Navodila za uporabo:
// docs/wiki/spomin/ZACNI-TUKAJ.md. Brez odvisnosti, brez AI in brez stroškov; piše samo na živo vejo in v delovno mapo.
import path from "node:path";
import { parseArgs } from "node:util";
import { fileURLToPath } from "node:url";
import { STANJA, IZVEDBE, TEME, ZAVEZUJE, NEPREVERJENO, razdelki, datumSl, zdajUtc, slug } from "./spomin/format.mjs";
import * as adr from "./spomin/odlocitve.mjs";
import * as niti from "./spomin/niti.mjs";
import { VEJA, ref, beri, obstajaRef } from "./spomin/ziva-veja.mjs";

const KOREN = process.env.SPOMIN_KOREN || path.join(path.dirname(fileURLToPath(import.meta.url)), "..");
const [ukaz, ...ostalo] = process.argv.slice(2);
const beseda = (n) => ({ type: "string", multiple: n });
const izpisi = (...v) => console.log(v.join("\n"));
class Napaka extends Error {}
// `| head` zapre izhod: ukaz mora vseeno do konca (zapis, lokalna datoteka, pregledi).
process.stdout.on("error", (e) => { if (e.code !== "EPIPE") throw e; });

const POMOC = `Projektni spomin Evklida

  zacni "<nit>"                 ob začetku in po vsaki kompakciji: spremenjene odločitve, tvoj zapis, blokade, kaj čaka j
  zapisi "<nit>" [možnosti]     shrani delovni zapis na živo vejo (--stanje ${niti.STANJA_NITI.join(" | ")})
      zamenja:  --narocilo --merila --obseg --zdaj --naslednji --profil --podrocje --rok
      doda:     --opravljeno --test --poskus --odobritev --navodilo --ugotovitev --caka --blokada --vprasanje --odprto --pr --adr
      za drugo nit: --veja <njena veja> (sicer se zapiše stanje tvoje delovne mape)
      zapre:    --reseno "<del besedila>" (premakne iz Čaka j, Blokade, Vprašanja ali Neizvedeno med Opravljeno)
  odlocitev "<naslov>" [možnosti]  nova odločitev; številko ADR dodeli živa veja, datoteka gre v tvoj naslednji PR
      nujno:    --tema --podrocje --odlocitev --razlog --vir --potrdil (j | koordinator | nit | nihče | ${NEPREVERJENO}) --odobritev "<dokaz>"
      po želji: --navodilo "<kako naj piše v Navodilih>" --stanje --izvedba --kontekst --moznosti --posledice --preverjanje --razlaga
                --nadomesca ADR-… --izjema-od --povezane --pr --issue --commit --datoteka --dokaz D… --pravilo B… --kljuc --velja-od --pregled-ob
                --lastnik --predlagal
      stanja:   ${STANJA.join(", ")}
      izvedba:  ${IZVEDBE.join(", ")}
      teme:     ${TEME.join("; ")}
  popravi ADR-000012 [--stanje --izvedba --pr --commit --issue --datoteka --navodilo --odobritev --potrdil --pregled-ob]
      odločitvi, ki jo je potrdil j, stanje ali navodilo spremeniš samo z --odobritev "<nov dokaz>"
      --iz-datoteke: popravljen naslov, navedek ali besedilo v tvoji datoteki ADR postane različica za vse (nikoli ne popravljaj brez tega)
  prevzemi [ADR-000012 …]       čakajoče odločitve z žive veje v tvojo mapo, da gredo v tvoj PR (tudi ob sporu v Gitu)
  spremembe [--od 2026-12-30]   odločitve, spremenjene od datuma
  isci "<besede>" [--stanje --tema --lastnik --od --do --vse]
  ustvari                       znova sestavi Navodila, Odločitve, register in zavrnjene rešitve
  preveri [--strogo] [--json]   napake (ustavijo CI) in sumi (samo opozorilo)
  osvezi                        živi pregledi (teče samodejno v .github/workflows/spomin.yml)

Repozitorij je javen: ključev, gesel, e-naslovov in osebnih podatkov ukaz ne sprejme.`;

const neuspeh = (izid) => { throw new Napaka(`NI TRAJNO SHRANJENO: ${izid.napaka}\nZapis ne obstaja nikjer drugje. Poskusi znova; če GitHub ni dosegljiv ali je pisanje zavrnjeno, to povej v niti in zapis prenesi v PR.`); };
const potrdi = (izid, kaj) => izpisi(`TRAJNO SHRANJENO: ${kaj} (${VEJA} ${izid.commit.slice(0, 10)}${izid.brezSprememb ? ", brez sprememb" : ""})${izid.potrjeno === false ? "\nOpomba: push je sprejet, branja nazaj pa ni bilo mogoče potrditi." : ""}`);

const vrsticaAdr = (z) => `- ${z.id} [${z.meta.stanje}; ${z.meta.izvedba}] ${z.meta.navodilo || z.meta.naslov} (velja od ${datumSl(z.meta.velja_od)}, potrdil ${z.meta.potrdil}${z.izvor === "čaka na PR" ? ", še ni na main" : ""})${z.meta.razlaga ? `\n    razlaga koordinatorja, ne beseda j: ${z.meta.razlaga}` : ""}${(z.meta.nadomesca || []).length && ZAVEZUJE.includes(z.meta.stanje) ? `\n    nadomešča ${z.meta.nadomesca.join(", ")} (ta ne velja več, tudi če Navodila na main še pravijo drugače)` : ""}${z.meta.stanje === "NADOMEŠČENO" ? `\n    nadomešča jo ${(z.meta.nadomescena_z || []).join(", ")}` : ""}`;

// Po vsakem zapisu osveži žive preglede. Zapis sam je takrat že shranjen, zato neuspeh ni napaka (popravi ga naslednji zagon).
async function preglede() {
  if (process.env.SPOMIN_BREZ_PREGLEDOV) return; // testi: preglede naredi izrecni `osvezi`
  try { const { osvezi } = await import("./spomin/zivo.mjs"); const i = await osvezi(KOREN); if (!i.ok) throw new Error(i.napaka); }
  catch (e) { izpisi(`Opomba: živi pregledi niso osveženi (${e.message.split("\n")[0]}); naredi jih naslednji zapis ali samodejni tok.`); }
}

const NAJVEC_IZPIS = 40;
const PREKRIVANJE_MIN = 15; // zapis, narejen tik pred branjem in poslan tik po njem, se pokaže še enkrat namesto nikoli

const UKAZI = {
  async zacni(args) {
    const ime = args[0];
    if (!ime) throw new Napaka('Manjka ime niti: node scripts/spomin.mjs zacni "<ime niti>"');
    const zacetek = zdajUtc();
    const { odlocitve, opozorila } = adr.vse(KOREN);
    for (const o of opozorila) izpisi(`OPOZORILO: ${o}. Izpis je morda star.`);
    const z = niti.najdiNit(KOREN, ime);
    // Nit brez zabeleženega branja (zapis je ravno nastal ali ga je naredil kdo drug) vidi vse od dneva svojega začetka.
    // (Dan prej: prvo branje je bilo morda še pred polnočjo.)
    const prebral = z && (z.meta.prebral || new Date(Date.parse(`${z.meta.zacetek || "2026-12-30"}T00:00Z`) - 864e5).toISOString());
    const od = z ? new Date(Date.parse(prebral) - PREKRIVANJE_MIN * 6e4).toISOString().slice(0, 16) + "Z" : null;
    if (z) {
      if (z.arhiv) izpisi("OPOZORILO: ta nit je bila zaključena (KONČANA, zapis je v arhivu). Nadaljuj samo, če je prišlo novo naročilo; prvi zapis jo znova odpre.");
      izpisi(`=== TVOJ DELOVNI ZAPIS (${z.pot}, ${z.meta.posodobljeno}) ===`, z.telo.trim(), `Veja ${z.meta.veja} na ${z.meta.commit}; PR ${[].concat(z.meta.pr || []).join(", ") || "ni"}.`);
      if (niti.zastarela(z)) izpisi(`OPOZORILO: zapis je star več kot ${niti.ZASTARI_UR} ur; najprej preveri dejansko stanje.`);
    } else {
      izpisi(`=== NOVA NIT: zapisa »${ime}« še ni ===`, `Najprej preberi docs/wiki/spomin/ZACNI-TUKAJ.md in docs/wiki/Navodila.md, nato ga ustvari: node scripts/spomin.mjs zapisi "${ime}" --narocilo "…" --zdaj "…" --naslednji "…"`);
      const podobni = niti.vseNiti(KOREN).filter((x) => slug(x.meta.nit).split("-").some((b) => b.length > 5 && slug(ime).includes(b)));
      if (podobni.length) izpisi("Podobni zapisi (je tvoja nit naslednica?):", ...podobni.map((x) => `- ${x.meta.nit} (${x.meta.stanje}): ${x.pot}`));
    }
    const nove = odlocitve.filter((x) => (od ? x.meta.spremenjeno > od : x.izvor === "čaka na PR"));
    izpisi("", od ? `=== ODLOČITVE, SPREMENJENE OD TVOJEGA ZADNJEGA BRANJA (${od}): ${nove.length} ===` : `=== ODLOČITVE, KI ŠE NISO NA MAIN: ${nove.length} (vse veljavne: docs/wiki/Navodila.md) ===`, ...(nove.length > NAJVEC_IZPIS ? [`Preveč za izpis (selitev ali dolga odsotnost): preberi docs/wiki/Navodila.md v celoti. Zadnjih ${NAJVEC_IZPIS}:`] : []), ...[...nove].sort((a, b) => b.meta.spremenjeno.localeCompare(a.meta.spremenjeno) || b.id.localeCompare(a.id)).slice(0, NAJVEC_IZPIS).map(vrsticaAdr));
    const stanje = obstajaRef(KOREN, ref(VEJA)) ? [beri(KOREN, ref(VEJA), "docs/wiki/spomin/BLOKADE.md"), beri(KOREN, ref(VEJA), "docs/wiki/spomin/ODPRTE-ODLOCITVE.md")] : [];
    for (const s of stanje.filter(Boolean)) izpisi("", s.replace(/^> .*\n/gm, "").trim().slice(0, 3500));
    const zapore = (obstajaRef(KOREN, ref(VEJA)) && beri(KOREN, ref(VEJA), "docs/koordinacija-stanje.md") || "").split(/^(?=## )/m).filter((s) => /^## .*(zapor|zamrz|nujno)/i.test(s));
    if (zapore.length) izpisi("", "=== VELJA ZDAJ ZA VSE NITI (docs/koordinacija-stanje.md na živi veji) ===", ...zapore.map((s) => s.trim().slice(0, 2000)));
    const g = niti.stanjeGita(KOREN);
    izpisi("", "=== DEJANSKO STANJE ===", `Veja ${g.veja} na ${g.commit}; necommitanih datotek ${g.spremenjene.length}${g.spremenjene.length ? `: ${g.spremenjene.slice(0, 20).join(", ")}` : ""}; ${Number.isNaN(g.neposlani) ? "veja nima oddaljene veje" : `neposlanih commitov ${g.neposlani}`}.`);
    if (z && z.meta.commit && !g.commit.startsWith(z.meta.commit.slice(0, 10))) izpisi(`RAZLIKA: zapis pozna commit ${z.meta.commit}, tu je ${g.commit}. Pred delom ugotovi, zakaj.`);
    if (z) { const i = niti.prebrano(KOREN, ime, zacetek); if (!i.ok) izpisi(`OPOZORILO: branje ni zabeleženo (${i.napaka}); iste odločitve se bodo pokazale znova.`); }
  },

  async zapisi(args) {
    const kljuci = [...niti.RAZDELKI.map(([, , k]) => k).filter((k) => k !== "neshranjeno"), "stanje", "profil", "podrocje", "lastnik", "rok", "pr", "adr", "reseno", "veja"];
    const { values, positionals } = parseArgs({ args, allowPositionals: true, options: Object.fromEntries(kljuci.map((k) => [k, beseda(true)])) });
    const [ime] = positionals;
    if (!ime || !Object.keys(values).length) throw new Napaka(POMOC);
    if (positionals.length > 1) throw new Napaka(`Odvečna beseda »${positionals[1]}«: je besedilo v narekovajih?`);
    const i = niti.zapisi(KOREN, ime, { ...values });
    if (!i.ok) neuspeh(i);
    potrdi(i, i.rezultat.pot);
    for (const n of i.rezultat.neujeto) izpisi(`OPOZORILO: --reseno »${n}« ne ustreza nobeni odprti vrstici.`);
    const g = niti.stanjeGita(KOREN);
    if (!values.veja && g.spremenjene.length) izpisi(`Pozor: ${g.spremenjene.length} datotek ni v commitu. Zapisana so samo njihova imena, vsebina ne.`);
    await preglede();
  },

  async odlocitev(args) {
    const eno = ["tema", "podrocje", "odlocitev", "razlog", "vir", "potrdil", "odobritev", "navodilo", "stanje", "izvedba", "kontekst", "moznosti", "posledice", "preverjanje", "razlaga", "kljuc", "velja-od", "pregled-ob", "lastnik", "predlagal"];
    const vec = { nadomesca: "nadomesca", "izjema-od": "izjema_od", povezane: "povezane", pr: "pr", issue: "issues", commit: "commiti", datoteka: "datoteke", dokaz: "dokazi", pravilo: "pravila" };
    const { values: v, positionals } = parseArgs({ args, allowPositionals: true, options: { ...Object.fromEntries(eno.map((k) => [k, beseda(false)])), ...Object.fromEntries(Object.keys(vec).map((k) => [k, beseda(true)])) } });
    const manjka = ["tema", "podrocje", "odlocitev", "razlog", "vir", "potrdil", "odobritev"].filter((k) => !v[k]);
    if (positionals.length !== 1 || manjka.length) throw new Napaka(`${manjka.length ? `Manjka: ${manjka.map((k) => `--${k}`).join(", ")}. Česar ne veš, zapiši kot ${NEPREVERJENO}; ne ugibaj.\n\n` : ""}${POMOC}`);
    v.potrdil = { nihce: "nihče", nepreverjeno: NEPREVERJENO }[slug(v.potrdil)] || v.potrdil;
    if (!adr.POTRDIL.includes(v.potrdil)) throw new Napaka(`--potrdil je lahko samo: ${adr.POTRDIL.join(", ")}. Kdo natanko in s čim, napiši v --odobritev.`);
    // Brez dokazane potrditve nova odločitev ne zavezuje nikogar.
    if (v.potrdil === NEPREVERJENO) { if (v.stanje && ZAVEZUJE.includes(v.stanje)) throw new Napaka(`Potrditev je ${NEPREVERJENO}, zato stanje ne more biti ${v.stanje}: zapiši predlog (--potrdil nihče) ali najdi dokaz.`); v.potrdil = "nihče"; }
    const danes = zdajUtc().slice(0, 10);
    const polna = Boolean(v.kontekst && v.moznosti && v.posledice && v.preverjanje);
    const meta = {
      naslov: positionals[0], vrsta: polna ? "polna" : "kratka", stanje: v.stanje || (v.potrdil === "nihče" ? "ČAKA NA ODOBRITEV" : "VELJAVNO"), izvedba: v.izvedba || "NI ZAČETO", tema: v.tema, podrocje: v.podrocje,
      nastalo: danes, velja_od: v["velja-od"] || danes, lastnik: v.lastnik || "koordinator", predlagal: v.predlagal || (v.potrdil === "nit" ? "nit" : NEPREVERJENO), potrdil: v.potrdil, odobritev: v.odobritev, vir: v.vir,
      kljuc: v.kljuc, navodilo: v.navodilo, razlaga: v.razlaga, pregled_ob: v["pregled-ob"],
    };
    for (const [k, polje] of Object.entries(vec)) if (v[k]) meta[polje] = v[k].map((x) => x.replace(/^#/, ""));
    const i = adr.nova(KOREN, meta, { Kontekst: v.kontekst, "Odločitev": v.odlocitev, Razlog: v.razlog, "Možnosti, ki niso bile izbrane": v.moznosti, "Koristi, tveganja in posledice": v.posledice, Preverjanje: v.preverjanje });
    if (!i.ok) neuspeh(i);
    potrdi(i, `${i.rezultat.id} »${meta.naslov}«`);
    await UKAZI.ustvari();
    await preglede();
    izpisi(`Vidna je vsem nitim. V svoj naslednji PR dodaj ${adr.MAPA}/${i.rezultat.id}.md in osvežene strani wikija.`);
  },

  async popravi(args) {
    const polja = { stanje: "stanje", izvedba: "izvedba", navodilo: "navodilo", odobritev: "odobritev", potrdil: "potrdil", "pregled-ob": "pregled_ob" };
    const sez = { pr: "pr", commit: "commiti", issue: "issues", datoteka: "datoteke", povezane: "povezane", nadomescena: "nadomescena_z" };
    const { values: v, positionals } = parseArgs({ args, allowPositionals: true, options: { ...Object.fromEntries(Object.keys(polja).map((k) => [k, beseda(false)])), ...Object.fromEntries(Object.keys(sez).map((k) => [k, beseda(true)])), "iz-datoteke": { type: "boolean" } } });
    if (!/^ADR-\d{6}$/.test(positionals[0] || "") || !Object.keys(v).length) throw new Napaka(POMOC);
    const s = {};
    for (const [k, p] of Object.entries(polja)) if (v[k]) s[p] = v[k];
    for (const [k, p] of Object.entries(sez)) if (v[k]) s[p] = v[k].map((x) => x.replace(/^#/, ""));
    const i = adr.popravi(KOREN, positionals[0], s, { izDatoteke: v["iz-datoteke"] });
    if (!i.ok) neuspeh(i);
    potrdi(i, positionals[0]);
    await UKAZI.ustvari();
    await preglede();
  },

  async prevzemi(args) {
    const i = adr.prevzemiCakajoce(KOREN, args);
    if (!i.ok) neuspeh(i);
    const { zapisani, obdrzani } = i.rezultat;
    for (const x of zapisani) adr.zapisiLokalno(KOREN, x.id, x.besedilo);
    izpisi(`V delovno mapo zapisanih: ${zapisani.length}${zapisani.length ? ` (${zapisani.map((x) => x.id).join(", ")})` : ""}${obdrzani.length ? `; tvoja različica že vsebuje vse: ${obdrzani.join(", ")}` : ""}. Dodaj jih v svoj PR.`);
    await UKAZI.ustvari();
  },

  async spremembe(args) {
    const { values } = parseArgs({ args, options: { od: beseda(false) } });
    const od = values.od || new Date(Date.now() - 7 * 864e5).toISOString().slice(0, 10);
    const s = adr.vse(KOREN).odlocitve.filter((z) => z.meta.spremenjeno >= od).sort((a, b) => b.meta.spremenjeno.localeCompare(a.meta.spremenjeno));
    izpisi(`Odločitve, spremenjene od ${od}: ${s.length}`, ...s.map(vrsticaAdr));
  },

  async isci(args) {
    const { values: v, positionals } = parseArgs({ args, allowPositionals: true, options: { stanje: beseda(false), tema: beseda(false), lastnik: beseda(false), od: beseda(false), do: beseda(false), vse: { type: "boolean" } } });
    const besede = slug(positionals.join(" ")).split("-").filter(Boolean);
    const s = adr.vse(KOREN, { sveze: false }).odlocitve.filter((z) => {
      const t = slug2(`${z.id} ${Object.values(z.meta).flat().join(" ")} ${z.telo}`);
      return besede.every((b) => t.includes(b)) && (v.stanje ? z.meta.stanje === v.stanje.toUpperCase() : v.vse || ZAVEZUJE.includes(z.meta.stanje) || besede.length) && (!v.tema || z.meta.tema.toLowerCase().includes(v.tema.toLowerCase())) && (!v.lastnik || z.meta.lastnik.toLowerCase().includes(v.lastnik.toLowerCase())) && (!v.od || z.meta.velja_od >= v.od) && (!v.do || z.meta.velja_od <= v.do);
    });
    izpisi(`Zadetkov: ${s.length}`, ...s.map((z) => `${vrsticaAdr(z)}${s.length <= 5 ? `\n    zakaj: ${(razdelki(z.telo).get("Razlog") || "").replace(/\s+/g, " ").slice(0, 300)}\n    ${z.pot}` : ""}`));
  },

  async ustvari() {
    const { ustvari } = await import("./spomin/dokumenti.mjs");
    const { popravljeno, izid } = ustvari(KOREN);
    if (popravljeno) izpisi(`${popravljeno} odločitev označenih kot NADOMEŠČENO.`);
    izpisi(...izid.map((x) => `${x.pot}${x.enako ? " (brez sprememb)" : ": osveženo"}`));
  },

  async preveri(args) {
    const { values: v } = parseArgs({ args, options: { strogo: { type: "boolean" }, json: { type: "boolean" } } });
    const { preveri } = await import("./spomin/preveri.mjs");
    const r = await preveri(KOREN);
    if (v.json) izpisi(JSON.stringify(r, null, 1));
    else izpisi(`Odločitev: ${r.odlocitev}. Napak: ${r.napake.length} (manjše je boljše, cilj 0). Sumov: ${r.sumi.length} (samo opozorilo).`, ...r.napake.map((x) => `NAPAKA ${x}`), ...r.sumi.map((x) => `SUM ${x}`));
    if (r.napake.length || (v.strogo && r.sumi.length)) process.exitCode = 1;
  },

  async osvezi() {
    const { osvezi } = await import("./spomin/zivo.mjs");
    const i = await osvezi(KOREN);
    if (!i.ok) neuspeh(i);
    izpisi(i.brezSprememb ? "Živi pregledi so sveži, brez commita." : `Osveženo: ${i.rezultat.strani.join(", ")} (${i.commit.slice(0, 10)})`);
  },

  async kljuka() { const { kljuka } = await import("./spomin/kljuka.mjs"); kljuka(KOREN); },
};
const slug2 = (t) => t.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

try {
  if (!UKAZI[ukaz]) { izpisi(POMOC); if (ukaz && !/^(--?)?(pomoc|help|h)$/.test(ukaz)) process.exitCode = 2; }
  else await UKAZI[ukaz](ostalo);
} catch (e) {
  const nev = /^NEVELJAVNO\n/.test(e.message);
  if (!(e instanceof Napaka) && !nev && e.code !== "ERR_PARSE_ARGS_UNKNOWN_OPTION" && e.code !== "ERR_PARSE_ARGS_INVALID_OPTION_VALUE") console.error(e.stack);
  else console.error(nev ? `NI SHRANJENO, zapis ni veljaven:\n${e.message.slice(11)}` : e.message);
  process.exitCode = 2;
}
