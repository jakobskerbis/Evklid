#!/usr/bin/env node
// Obhod digitalnega razreda: AI uporabniki iz različnih perspektiv (uporabniki.js) v pravem brskalniku
// preizkusijo vsako funkcijo Evklida (funkcije.js); samodejna preverjanja dostopnosti in videza tečejo na vsakem
// zaslonu; ocenjevalec UX napiše oceno, težave in predloge; poročilo jih zbere po funkcijah.
//
//   node sim/obhod/run.js                        vsi uporabniki, njihove funkcije (prek naročnine Claude)
//   node sim/obhod/run.js --uporabniki ana,marko  samo izbrani
//   node sim/obhod/run.js --funkcije ucbenik,kalkulator   samo izbrane funkcije (ali področje, npr. orodja)
//   node sim/obhod/run.js --skripta               brez modela: pot do vsake funkcije in samodejna preverjanja
//   node sim/obhod/run.js --primerjaj sim-results/obhod-referenca
// Vse možnosti: node sim/obhod/run.js --pomoc
import "../../server/env.js";
import fs from "node:fs";
import path from "node:path";
import { parseArgs } from "node:util";
import { FUNKCIJE, findFunkcije, PODROCJA } from "./funkcije.js";
import { UPORABNIKI, findUporabniki, perspektiva } from "./uporabniki.js";
import { startServer, launchBrowser, openPage, pripraviRacun, pocasnaPovezava, snapshot, posnetek, izvedi, pojdiPoPoti, fokusViden, settle } from "./brskalnik.js";
import { preveriZaslon, kljucZaslona, axeSource } from "./preverjanja.js";
import { naslednjiKorak, oceniFunkcijo, povzemi, elementIzDrevesa } from "./agent.js";
import { hasCredentials, setEngine, defaultEngine } from "../llm.js";
import { hasClaude } from "../cli.js";
import { povzetekObhoda, primerjajObhod, markdownObhod, htmlObhod, dnevnikMarkdown, sprotiMarkdown } from "./porocilo.js";

const HELP = `Obhod digitalnega razreda – AI uporabniki preizkusijo vse funkcije Evklida

Možnosti:
  --uporabniki <id,id|all>   kateri uporabniki (privzeto all; glej --seznam)
  --funkcije <id,id|all>     katere funkcije ali področja (privzeto vse, ki jih ima uporabnik; glej --funkcije-seznam)
  --vse-funkcije             vsak uporabnik poskusi vse funkcije svoje vloge, ne le svojega izbora (dolgo)
  --koraki <n>               največ dejanj na funkcijo (privzeto 14)
  --vzporedno <n>            hkratnih uporabnikov (privzeto 3)
  --url <naslov>             preizkusi tekočo aplikacijo (npr. ngrok) namesto lokalnega preizkusnega strežnika
  --pravi-ai                 lokalni strežnik s pravim AI inštruktorjem (ANTHROPIC_API_KEY, stane); privzeto preizkusni način
  --motor cli|api            cli = prek Claude Code (naročnina, privzeto), api = Claude API s ključem
  --model <id>               model uporabnika (privzeto claude-opus-5-5)
  --effort <raven>           razmislek uporabnika (privzeto low)
  --model-ocenjevalca <id>   privzeto claude-opus-5-5
  --effort-ocenjevalca <r>   privzeto high
  --brez-slik                ocenjevalec brez posnetkov zaslona (ceneje)
  --brez-ocene               brez ocenjevalca in povzetka (samo koraki in samodejna preverjanja)
  --skripta                  brez modela: suhi obhod po poteh iz kataloga, samodejna preverjanja, brez ocen
  --izhod <mapa>             privzeto sim-results/obhod-<datum-čas>
  --primerjaj <mapa>         primerjaj z rezultati.json prejšnjega obhoda
  Sproti: vsaka pregledana funkcija se takoj zapiše v <izhod>/sproti.md in sproti/<funkcija>.md.
  --seznam                   izpiši uporabnike in končaj
  --funkcije-seznam          izpiši katalog funkcij in končaj
  --pomoc                    ta pomoč

Potrebuje Playwright (npm install --no-save playwright@1.63.0 axe-core in npx playwright install chromium);
namesto prenesenega Chromiuma lahko SIM_CHROME=<pot do Chroma>. axe-core ni obvezen (brez njega tečejo lastna preverjanja).`;

const stamp = () => new Date().toISOString().replace(/[:T]/g, "-").slice(0, 16);

async function pool(items, n, fn) {
  const out = new Array(items.length);
  let next = 0;
  await Promise.all(
    Array.from({ length: Math.max(1, Math.min(n, items.length)) }, async () => {
      while (next < items.length) {
        const i = next++;
        out[i] = await fn(items[i], i);
      }
    }),
  );
  return out;
}

/** Funkcije, ki jih poskusi uporabnik: njegov izbor ali (z --vse) vse za njegovo vlogo in stopnjo. */
export function funkcijeZa(u, izbor, vse = false) {
  const stopnja = u.profil?.[0] === "UNIVERZA" ? "UNI" : u.profil?.[0] === "SREDNJA_SOLA" ? "SS" : "OS";
  const lastne = vse ? FUNKCIJE.filter((f) => f.vloge.includes(u.vloga) && (!f.stopnje || f.stopnje.includes(stopnja))) : u.funkcije.map((id) => FUNKCIJE.find((f) => f.id === id)).filter(Boolean);
  return izbor ? lastne.filter((f) => izbor.includes(f)) : lastne;
}

/**
 * Obhod ene funkcije z enim uporabnikom. Z modelom (agent) ali brez (suhi obhod po poti iz kataloga).
 */
export async function obhodFunkcije({ page: stran, u, f, agent, maxKoraki, dir, videno, novaStran = null, log = () => {} }) {
  // Suhi obhod: funkcija za neprijavljenega obiskovalca v novem oknu brez prijave (pripravljen uporabnik je prijavljen).
  const loceno = !agent && f.odjavljen && novaStran;
  const page = loceno ? await novaStran() : stran;
  const rez = { funkcija: f.id, uporabnik: u.id, koraki: [], najdbe: [], dogodki: [], slike: [], dosezeno: false, konec: "", cost: 0 };
  const zacetekDogodkov = page.dogodki.length;
  const tipkovnica = !!u.dostopnost?.tipkovnica;
  const slikaj = !u.dostopnost?.bralnik;
  const casi = [];
  const preveri = async (snap) => {
    const k = kljucZaslona(snap);
    if (videno.has(k)) return;
    videno.add(k);
    for (const n of await preveriZaslon(page, u)) rez.najdbe.push({ ...n, zaslon: snap.pogled || snap.url });
    if (slikaj && rez.slike.length < 3) {
      const file = await posnetek(page, path.join(dir, `${f.id}-${rez.slike.length + 1}.png`));
      if (file) rez.slike.push(file);
    }
  };
  const jeVidno = async () => !f.vidno || (await page.locator(f.vidno).locator("visible=true").count().catch(() => 0)) > 0;
  const ctx = page.context();
  try {
    if (!agent) {
      rez.dosezeno = await pojdiPoPoti(page, f);
      if (f.brezPovezave) await ctx.setOffline(true), await page.reload().catch(() => {}), await settle(page, 800);
      await preveri(await snapshot(page));
      rez.konec = rez.dosezeno ? "pot dosežena" : "pot ni dosežena";
    } else {
      await page.goto(page.base + "/").catch(() => {});
      await settle(page, 800);
      if (f.brezPovezave) await ctx.setOffline(true);
      let opomba = f.brezPovezave ? "Povezava z internetom je pravkar izginila (letalski način)." : "";
      for (let i = 1; i <= maxKoraki; i++) {
        const snap = await snapshot(page);
        await preveri(snap);
        if (await jeVidno()) rez.dosezeno = true;
        let d;
        try {
          d = await naslednjiKorak({ u, f, snap, koraki: rez.koraki, i, max: maxKoraki, opomba, model: agent.model, effort: agent.effort });
        } catch (e) {
          rez.konec = `napaka modela: ${e.message.slice(0, 160)}`;
          break;
        }
        rez.cost += d.cost;
        const korak = { i, url: snap.url, pogled: snap.pogled, misel: d.misel, dejanje: d.dejanje, ref: d.ref, besedilo: d.besedilo, element: elementIzDrevesa(snap.drevo, d.ref), opazke: d.opazke || [], ok: true, sporocilo: "" };
        rez.koraki.push(korak);
        log(`${u.ime} · ${f.id} · ${i}: ${d.dejanje}${korak.element ? ` ${korak.element}` : ""}${d.besedilo ? ` »${d.besedilo.slice(0, 40)}«` : ""}`);
        if (d.dejanje === "koncano" || d.dejanje === "obupam") {
          rez.konec = d.dejanje === "koncano" ? "uporabnik je končal" : "uporabnik je obupal";
          break;
        }
        const t0 = Date.now();
        const r = await izvedi(page, u, d);
        casi.push(Date.now() - t0);
        korak.ok = r.ok;
        korak.sporocilo = r.opis;
        korak.ms = casi.at(-1);
        opomba = r.ok ? "" : `Prejšnje dejanje ni uspelo: ${r.opis}`;
        // Uporabnik s tipkovnico: ali je fokus po Tab viden (WCAG 2.4.7)?
        if (tipkovnica && d.dejanje === "tipka" && /Tab/.test(d.besedilo)) {
          const fv = await fokusViden(page);
          if (!fv.ok) rez.najdbe.push({ id: "fokus-neviden", vir: "evklid-sim", resnost: "visoka", opis: "Element s fokusom nima vidnega obrisa.", primeri: [fv.ime], stevilo: 1, wcag: "2.4.7", zaslon: snap.pogled || snap.url });
        }
        if (i === maxKoraki) rez.konec = "zmanjkalo korakov";
      }
      if (!rez.konec) rez.konec = "zmanjkalo korakov";
      if (await jeVidno()) rez.dosezeno = true;
      if (slikaj) {
        const file = await posnetek(page, path.join(dir, `${f.id}-konec.png`));
        if (file) rez.slike.push(file);
      }
    }
  } catch (e) {
    rez.konec = `napaka obhoda: ${e.message.split("\n")[0].slice(0, 160)}`;
  } finally {
    if (f.brezPovezave) await ctx.setOffline(false).catch(() => {});
  }
  rez.dogodki = page.dogodki.slice(loceno ? 0 : zacetekDogodkov);
  if (loceno) await page.context().close().catch(() => {});
  rez.casKoraka = casi.length ? Math.round(casi.reduce((a, b) => a + b, 0) / casi.length) : 0;
  rez.najdaljse = casi.length ? Math.max(...casi) : 0;
  // Združi iste najdbe (isti id na več zaslonih te funkcije).
  const po = new Map();
  for (const n of rez.najdbe) {
    const k = n.id;
    const prej = po.get(k);
    if (!prej) po.set(k, { ...n, zasloni: [n.zaslon] });
    else {
      prej.stevilo += n.stevilo;
      if (!prej.zasloni.includes(n.zaslon)) prej.zasloni.push(n.zaslon);
      for (const p of n.primeri) if (prej.primeri.length < 5 && !prej.primeri.includes(p)) prej.primeri.push(p);
    }
  }
  rez.najdbe = [...po.values()].map(({ zaslon, ...n }) => n);
  if (rez.casKoraka > 3000) rez.najdbe.push({ id: "pocasno", vir: "evklid-sim", resnost: "srednja", opis: `Dejanja trajajo povprečno ${rez.casKoraka} ms (najdlje ${rez.najdaljse} ms).`, primeri: [], stevilo: 1, zasloni: [] });
  return rez;
}

export async function main(argv = process.argv.slice(2)) {
  const { values: o } = parseArgs({
    args: argv,
    options: {
      uporabniki: { type: "string", default: "all" },
      funkcije: { type: "string" },
      "vse-funkcije": { type: "boolean", default: false },
      koraki: { type: "string", default: "14" },
      vzporedno: { type: "string", default: "3" },
      url: { type: "string" },
      "pravi-ai": { type: "boolean", default: false },
      motor: { type: "string" },
      model: { type: "string", default: "claude-opus-5-5" },
      effort: { type: "string", default: "low" },
      "model-ocenjevalca": { type: "string", default: "claude-opus-5-5" },
      "effort-ocenjevalca": { type: "string", default: "high" },
      "brez-slik": { type: "boolean", default: false },
      "brez-ocene": { type: "boolean", default: false },
      skripta: { type: "boolean", default: false },
      izhod: { type: "string" },
      primerjaj: { type: "string" },
      seznam: { type: "boolean", default: false },
      "funkcije-seznam": { type: "boolean", default: false },
      pomoc: { type: "boolean", default: false },
    },
  });
  if (o.pomoc) return console.log(HELP);
  if (o.seznam) {
    for (const u of UPORABNIKI) console.log(`${u.id.padEnd(20)} ${u.ime}, ${u.starost}, ${u.vloga} (${perspektiva(u)}): ${u.funkcije.join(", ")}`);
    return;
  }
  if (o["funkcije-seznam"]) {
    for (const [k, ime] of Object.entries(PODROCJA)) {
      console.log(`\n${k}: ${ime}`);
      for (const f of FUNKCIJE.filter((x) => x.podrocje === k)) console.log(`  ${f.id.padEnd(24)} ${f.novo ? "NOVO " : "     "}${f.ime}`);
    }
    return;
  }

  let agent = null;
  if (!o.skripta) {
    const engine = o.motor || defaultEngine();
    if (!engine) console.warn("Ni Claude Code in ne ANTHROPIC_API_KEY: suhi obhod brez modela (--skripta).");
    else {
      if (engine === "cli" && !hasClaude()) throw new Error("--motor cli: Claude Code (ukaz `claude`) ni nameščen ali ni v PATH.");
      if (engine === "api" && !hasCredentials()) throw new Error("--motor api: manjka ANTHROPIC_API_KEY.");
      setEngine(engine);
      agent = { engine, model: o.model, effort: o.effort };
    }
  }
  const oceni = agent && !o["brez-ocene"];
  const izbor = o.funkcije ? findFunkcije(o.funkcije) : null;
  const uporabniki = findUporabniki(o.uporabniki);
  const opravila = uporabniki.map((u) => ({ u, fs: funkcijeZa(u, izbor, o["vse-funkcije"]) })).filter((x) => x.fs.length);
  if (!opravila.length) throw new Error("Nobeden od izbranih uporabnikov nima izbranih funkcij (poskusi --vse-funkcije).");
  const out = path.resolve(o.izhod || path.join("sim-results", `obhod-${stamp()}`));
  fs.mkdirSync(path.join(out, "dnevniki"), { recursive: true });
  fs.mkdirSync(path.join(out, "sproti"), { recursive: true });
  const maxKoraki = Math.max(1, Math.min(Number(o.koraki) || 14, 40));

  const srv = o.url ? { base: o.url.replace(/\/$/, ""), stop: () => {}, mock: null } : await startServer({ pravAi: o["pravi-ai"] });
  const browser = await launchBrowser();
  const started = new Date().toISOString();
  const stFunkcij = opravila.reduce((a, x) => a + x.fs.length, 0);
  console.log(`Aplikacija: ${srv.base}${srv.mock ? " (preizkusni način, AI odgovori so nadomestni)" : ""}
Uporabniki: ${opravila.length} · preizkusov funkcij: ${stFunkcij} · ${agent ? `model ${agent.model} (${agent.engine}), do ${maxKoraki} dejanj` : "suhi obhod brez modela"}${oceni ? ` · ocenjevalec ${o["model-ocenjevalca"]}` : ""}
axe-core: ${axeSource() ? "da" : "ne (samo lastna preverjanja)"} → ${out}\n`);

  let n = 0;
  const poUporabnikih = await pool(opravila, Number(o.vzporedno) || 3, async ({ u, fs: funkcije }) => {
    const dir = path.join(out, "posnetki", u.id);
    fs.mkdirSync(dir, { recursive: true });
    const page = await openPage(browser, u, srv.base);
    page.posta = srv.posta || null;
    const videno = new Set();
    const rezultati = [];
    const email = `obhod-${u.id}-${Date.now().toString(36)}@primer.si`;
    const geslo = "Evklid-obhod-2027";
    u.racun = { email, geslo };
    // Napačno geslo in preverjanje pred potrditvijo uporabnik lahko sproži namenoma.
    page.dovoli = [/^401 \/api\/auth\/login$/, /^403 \/api\/students$/];
    // Suhi obhod nima modela, ki bi se sam registriral: račun in profil pripravi skripta vsem.
    if ((u.zacetek === "profil" || !agent) && !o.url) {
      try {
        await pripraviRacun(page, u, { email, geslo, posta: srv.posta });
      } catch (e) {
        console.error(`✗ ${u.ime}: priprava računa ni uspela (${e.message.split("\n")[0]})`);
        rezultati.push({ funkcija: "priprava-racuna", uporabnik: u.id, koraki: [], najdbe: [], dogodki: page.dogodki.slice(), slike: [], dosezeno: false, konec: `priprava računa ni uspela: ${e.message.split("\n")[0].slice(0, 160)}`, cost: 0 });
      }
    } else await page.goto(srv.base + "/").catch(() => {});
    // 3G šele zdaj: priprava računa ni del preizkusa, na počasni povezavi pa se obrazec med izpolnjevanjem izriše znova.
    await pocasnaPovezava(page);
    page.dovoli = [/^401 \/api\/auth\/login$/, /^403 \/api\/students$/];
    for (const f of funkcije) {
      const rez = await obhodFunkcije({ page, u, f, agent, maxKoraki, dir, videno, novaStran: async () => {
        const p = await openPage(browser, u, srv.base);
        await pocasnaPovezava(p);
        return p;
      }, log: (m) => console.log(`  ${m}`) });
      if (oceni && (rez.koraki.length || rez.najdbe.length)) {
        try {
          rez.ocena = await oceniFunkcijo({ u, f, rezultat: rez, model: o["model-ocenjevalca"], effort: o["effort-ocenjevalca"], slike: o["brez-slik"] ? [] : rez.slike, mock: srv.mock });
          rez.cost += rez.ocena.cost;
        } catch (e) {
          console.error(`✗ ocena ${u.ime} · ${f.id}: ${e.message.slice(0, 160)}`);
        }
      }
      rez.slike = rez.slike.map((s) => path.relative(out, s));
      rezultati.push(rez);
      n++;
      // Sproti: vsaka pregledana funkcija takoj v sproti/<funkcija>.md (dopolni se z vsakim uporabnikom) in v sproti.md.
      const sp = sprotiMarkdown(u, rez);
      fs.appendFileSync(path.join(out, "sproti", `${f.id}.md`), sp + "\n");
      fs.appendFileSync(path.join(out, "sproti.md"), sp + "\n");
      console.log(`✓ [${n}/${stFunkcij}] ${u.ime} · ${f.ime}: ${rez.konec}${rez.dosezeno ? "" : " (cilj ni bil viden)"}${rez.ocena ? ` · ${rez.ocena.ocena}/5, težav ${rez.ocena.tezave.length}` : ""} · najdb ${rez.najdbe.length}`);
    }
    await page.context().close().catch(() => {});
    fs.writeFileSync(path.join(out, "dnevniki", `${u.id}.md`), dnevnikMarkdown(u, rezultati));
    return rezultati;
  });
  await browser.close();
  srv.stop();

  const rezultati = poUporabnikih.flat();
  let povzetek = null;
  if (oceni) {
    try {
      povzetek = await povzemi({ rezultati: rezultati.map((r) => ({ ...r, uporabnik: r.uporabnik })), model: o["model-ocenjevalca"], effort: o["effort-ocenjevalca"] });
    } catch (e) {
      console.error(`✗ povzetek: ${e.message.slice(0, 160)}`);
    }
  }
  const summary = povzetekObhoda(rezultati, {
    zacetek: started,
    konec: new Date().toISOString(),
    aplikacija: o.url ? o.url : srv.mock ? "lokalni preizkusni strežnik (AI nadomestni)" : "lokalni strežnik s pravim AI",
    model: agent ? `${agent.model} (${agent.engine})` : "brez modela (suhi obhod)",
    ocenjevalec: oceni ? o["model-ocenjevalca"] : "brez",
    axe: !!axeSource(),
    uporabniki: opravila.map(({ u }) => ({ id: u.id, ime: u.ime, starost: u.starost, vloga: u.vloga, perspektiva: perspektiva(u) })),
    povzetekAi: povzetek,
  });
  let base = null;
  if (o.primerjaj) {
    try {
      base = JSON.parse(fs.readFileSync(path.resolve(o.primerjaj, "rezultati.json"), "utf8"));
    } catch (e) {
      console.warn(`Primerjava ni mogoča (${e.message}).`);
    }
  }
  const cmp = primerjajObhod(summary, base);
  fs.writeFileSync(path.join(out, "rezultati.json"), JSON.stringify({ ...summary, primerjava: cmp, rezultati }, null, 2));
  fs.writeFileSync(path.join(out, "porocilo.md"), markdownObhod(summary, cmp));
  fs.writeFileSync(path.join(out, "porocilo.html"), htmlObhod(summary, cmp, rezultati));
  console.log(`\nFunkcij: ${summary.funkcije.length} · doseženih: ${summary.dosezenih} · povprečna ocena: ${summary.povprecnaOcena ?? "–"} · najdb dostopnosti: ${summary.dostopnost.length}`);
  console.log(`Poročilo: ${path.join(out, "porocilo.html")}`);
  return { summary, rezultati, out };
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(new URL(import.meta.url).pathname)) {
  main().catch((err) => {
    console.error(err);
    process.exit(1);
  });
}
