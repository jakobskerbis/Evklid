// AI uporabnik v obhodu: model igra uporabnika (uporabniki.js) in korak za korakom poskuša doseči cilj funkcije
// (funkcije.js) v pravem brskalniku. Po vsaki funkciji ocenjevalec UX iz dnevnika korakov, samodejnih najdb in
// posnetkov zaslona napiše oceno, težave in predloge izboljšav. Na koncu povzetek predlogov čez vse funkcije.
import path from "node:path";
import { callJson } from "../llm.js";
import { perspektiva } from "./uporabniki.js";
import { PODROCJA } from "./funkcije.js";

export const DEJANJA = ["klik", "vpisi", "izberi", "tipka", "drsi", "nazaj", "pojdi", "posta", "pocakaj", "koncano", "obupam"];
export const VRSTE = ["napaka", "uporabnost", "dostopnost", "videz", "jezik", "vsebina", "hitrost", "zaupanje", "pohvala"];
export const RESNOSTI = ["kritično", "visoka", "srednja", "nizka"];

const KORAK = {
  type: "object",
  additionalProperties: false,
  required: ["misel", "dejanje", "ref", "besedilo", "opazke"],
  properties: {
    misel: { type: "string", description: "Kratka notranja misel uporabnika (1–2 stavka): kaj vidi, kaj pričakuje, kaj ga zmede." },
    dejanje: { type: "string", enum: DEJANJA },
    ref: { type: "string", description: "Oznaka elementa iz drevesa (npr. e12) pri klik, vpisi, izberi; sicer prazno." },
    besedilo: { type: "string", description: "Besedilo pri vpisi, možnost pri izberi, tipka pri tipka (Tab, Shift+Tab, Enter, Escape, ArrowDown, Space …), »gor«/»dol« pri drsi, pot pri pojdi; sicer prazno." },
    opazke: {
      type: "array",
      description: "0–2 opažanji na tem koraku (napaka, zmeda, nejasna beseda, slabo poimenovan gumb, počasnost, napačna matematika, nekaj lepo rešenega).",
      items: { type: "object", additionalProperties: false, required: ["vrsta", "opis"], properties: { vrsta: { type: "string", enum: VRSTE }, opis: { type: "string" } } },
    },
  },
};

const OCENA = {
  type: "object",
  additionalProperties: false,
  required: ["uspelo", "ocena", "vtis", "dobro", "tezave", "predlogi"],
  properties: {
    uspelo: { type: "string", enum: ["da", "delno", "ne"], description: "Ali je uporabnik dosegel cilj." },
    ocena: { type: "integer", description: "Skupna ocena funkcije iz te perspektive, 1–5 (5 = odlično, brez težav)." },
    vtis: { type: "string", description: "Vtis uporabnika v prvi osebi, v njegovem slogu (2–3 stavki)." },
    dobro: { type: "array", items: { type: "string" }, description: "Kaj deluje dobro (konkretno)." },
    tezave: {
      type: "array",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["resnost", "vrsta", "opis", "kje", "predlog"],
        properties: {
          resnost: { type: "string", enum: RESNOSTI },
          vrsta: { type: "string", enum: VRSTE.filter((v) => v !== "pohvala") },
          opis: { type: "string", description: "Kaj je narobe, z dokazom iz dnevnika ali posnetka." },
          kje: { type: "string", description: "Zaslon in element (ime gumba, polje, pogled)." },
          predlog: { type: "string", description: "Konkretna izboljšava (kaj spremeniti, ne le »izboljšaj«)." },
        },
      },
    },
    predlogi: { type: "array", items: { type: "string" }, description: "Druge ideje za izboljšavo funkcije iz te perspektive (največ 3)." },
  },
};

const POVZETEK = {
  type: "object",
  additionalProperties: false,
  required: ["povzetek", "predlogi"],
  properties: {
    povzetek: { type: "string", description: "3–5 stavkov: kako Evklid deluje za različne uporabnike, največje težave, kaj je dobro." },
    predlogi: {
      type: "array",
      description: "Do 25 predlogov izboljšav po prednosti (najprej kritično in tisto, kar prizadene največ uporabnikov).",
      items: {
        type: "object",
        additionalProperties: false,
        required: ["funkcija", "predlog", "zakaj", "kdo", "resnost", "trud"],
        properties: {
          funkcija: { type: "string", description: "id funkcije ali »splošno«." },
          predlog: { type: "string" },
          zakaj: { type: "string", description: "Dokaz: kateri uporabniki, kaj se je zgodilo." },
          kdo: { type: "array", items: { type: "string" }, description: "id-ji uporabnikov, ki jih zadeva." },
          resnost: { type: "string", enum: RESNOSTI },
          trud: { type: "string", enum: ["majhen", "srednji", "velik"] },
        },
      },
    },
  },
};

export function agentSystemPrompt(u) {
  const d = u.dostopnost || {};
  const kako = d.bralnik
    ? "Si slep uporabnik z bralnikom zaslona: zaslon poznaš SAMO iz drevesa dostopnosti spodaj (to ti prebere bralnik). Česar ni v drevesu ali nima imena, zate ne obstaja."
    : "Zaslon vidiš normalno; spodaj je opis tega, kar je na zaslonu (drevo dostopnosti z oznakami [ref=eN]). Slike, barve in postavitev iz drevesa niso razvidne: sklepaj iz imen in strukture.";
  const tipke = d.tipkovnica
    ? "Miške ne uporabljaš: premikaš se s tipko (Tab, Shift+Tab, puščice, Enter, preslednica, Escape). Dejanje »klik« ti ni na voljo; »vpisi« piše v polje, ki ima fokus ([active] v drevesu)."
    : u.naprava === "racunalnik"
      ? "Uporabljaš miško in tipkovnico."
      : `Uporabljaš zaslon na dotik (${u.naprava}); »klik« pomeni tap.`;
  return `Si igralec v simulaciji uporabnikov aplikacije Evklid (slovenski AI-inštruktor za matematiko, fiziko, kemijo in biologijo, od 6. razreda do fakultete). Simulacija išče, kaj je treba izboljšati, zato bodi čim bolj podoben resničnemu uporabniku, ne idealnemu preizkuševalcu.

## Kdo si
- ${u.ime}, ${u.starost} let, vloga: ${u.vloga}. ${u.opis}
- Izkušnje s tehnologijo: ${u.tehnika}/5. Naprava in okoliščine: ${perspektiva(u)}.
- Posebej si pozoren na: ${u.pomembno.join("; ")}.${u.racun ? `\n- Podatki za tvoj račun (uporabi jih pri registraciji in prijavi): e-naslov ${u.racun.email}, geslo ${u.racun.geslo}.` : ""}

## Kako vidiš in upravljaš
- ${kako}
- ${tipke}
- Ne poznaš notranjosti aplikacije, naslovov URL ali izbirnikov. Stvari iščeš, kot bi jih ti: po menijih, gumbih in besedilu. Dejanje »pojdi« uporabi le, če bi res vpisal naslov (npr. evklid.app/kalkulator s plakata).
- Vsak korak je eno dejanje. Po dejanju dobiš nov zaslon in sporočilo, ali je dejanje uspelo.
- »posta« odpre tvoj e-poštni nabiralnik (npr. za povezavo za potrditev e-naslova ali novo geslo); povezavo nato odpreš s »pojdi«.

## Pravila igre
1. Ostani v vlogi. Nikoli ne omenjaj, da si AI ali da gre za simulacijo (razen v polju »opazke«, ki je zapisnik za razvijalce).
2. Obnašaj se kot tvoj lik: mlajši in nestrpni ne berejo dolgih besedil in tapkajo po barvitih stvareh; starejši in manj vešči se izgubijo in iščejo besedo »Nazaj«. Ne najdeš hitreje, kot bi jo resničen uporabnik.
3. Preizkusi tudi robne primere, kot bi jih tvoj lik: napačen vnos, prazno polje, dvojni klik, tipka Nazaj, preklop sredi dela.
4. »koncano«: cilj je dosežen (ali si videl dovolj, da veš, da deluje). »obupam«: resničen uporabnik bi tu odnehal (ne najde, se zatakne, je jezen). Ne vztrajaj v nedogled.
5. V »opazke« zapiši, kar bi povedal razvijalcem: napako, zmedo, nerazumljivo besedo, gumb brez imena, dolgo čakanje, napačno matematiko, mešan jezik, pa tudi kaj lepo rešenega (vrsta »pohvala«). Bodi konkreten (ime gumba, besedilo).`;
}

const skrajsaj = (s, n) => (s.length > n ? s.slice(0, n) + "…" : s);

// Dnevnik prejšnjih korakov za poziv (brez starih dreves, da poziv ostane kratek).
const dnevnikKorakov = (koraki, n = 10) =>
  koraki
    .slice(-n)
    .map((k) => `${k.i}. [${k.pogled || k.url}] ${k.dejanje}${k.ref ? ` ${k.ref}` : ""}${k.besedilo ? ` »${skrajsaj(k.besedilo, 60)}«` : ""}${k.element ? ` (${k.element})` : ""} → ${k.ok ? "uspelo" : `NI USPELO: ${k.sporocilo}`}${k.misel ? ` · misel: ${skrajsaj(k.misel, 140)}` : ""}`)
    .join("\n");

export function korakPrompt({ f, snap, koraki, i, max, opomba }) {
  return `## Tvoj cilj zdaj
${f.cilj}

## Dosedanji koraki pri tem cilju
${koraki.length ? dnevnikKorakov(koraki) : "(začenjaš)"}
${opomba ? `\n## Sporočilo\n${opomba}\n` : ""}
## Zaslon (korak ${i} od največ ${max})
Naslov: ${snap.naslov || "–"} · naslov strani: ${snap.url} · odprt pogled: ${snap.pogled || "–"} · fokus: ${snap.fokus || "nič"}

${snap.drevo}

Izberi naslednje dejanje.`;
}

// Ime elementa iz drevesa za dnevnik (»button "Naprej"«).
export function elementIzDrevesa(drevo, ref) {
  if (!ref) return "";
  const line = drevo.split("\n").find((l) => l.includes(`[ref=${ref}]`));
  return line ? line.trim().replace(/^- /, "").replace(/\s*\[ref=e\d+\].*$/, "").slice(0, 80) : "";
}

/** En korak modela. Vrne odločitev po shemi KORAK in strošek. */
export async function naslednjiKorak({ u, f, snap, koraki, i, max, opomba, model, effort }) {
  const r = await callJson({ model, effort, system: agentSystemPrompt(u), messages: [{ role: "user", content: korakPrompt({ f, snap, koraki, i, max, opomba }) }], schema: KORAK, maxTokens: 4000 });
  return { ...r.data, cost: r.cost || 0 };
}

const OCENJEVALEC = `Si izkušen strokovnjak za uporabniško izkušnjo (UX), dostopnost (WCAG 2.2 AA) in izobraževalne aplikacije za otroke in mladostnike v Sloveniji. Opazoval si uporabnika pri delu z aplikacijo Evklid (slovenski AI-inštruktor za matematiko, fiziko, kemijo in biologijo). Iz dnevnika korakov, njegovih misli, samodejnih najdb in posnetkov zaslona napiši pošteno oceno ene funkcije iz njegove perspektive.

Pravila:
- Vsaka težava mora imeti dokaz v dnevniku, najdbah ali posnetku. Ne izmišljuj si.
- Loči težave aplikacije od težav simulacije (npr. model je kliknel narobe, drevo je bilo skrajšano): slednjih ne štej kot težave aplikacije.
- Resnost: kritično = uporabnik ne more naprej ali je ogrožen (varnost, zasebnost, napačna snov); visoka = večina takih uporabnikov obtiči ali odneha; srednja = ovira, a jo obide; nizka = kozmetika.
- Predlog je konkreten in izvedljiv (kaj spremeniti, kje), v slovenščini.
- AI odgovori inštruktorja so v preizkusnem načinu lahko nadomestni (»preizkusni način«): njihove vsebine ne ocenjuj, razen če je zagon s pravim AI.`;

/** Ocena ene funkcije po obhodu. */
export async function oceniFunkcijo({ u, f, rezultat, model, effort, slike = [], mock }) {
  const najdbe = rezultat.najdbe
    .slice(0, 25)
    .map((n) => `- [${n.resnost}] ${n.opis}${n.stevilo ? ` (${n.stevilo}×)` : ""}${n.primeri?.length ? `: ${n.primeri.slice(0, 3).join("; ")}` : ""}${n.wcag ? ` · WCAG ${n.wcag}` : ""}`)
    .join("\n");
  const dogodki = rezultat.dogodki.slice(0, 15).map((e) => `- ${e.vrsta}: ${e.opis} (${e.url})`).join("\n");
  const opazke = rezultat.koraki.flatMap((k) => (k.opazke || []).map((o) => `- korak ${k.i} [${o.vrsta}] ${o.opis}`)).join("\n");
  const prompt = `## Uporabnik
${u.ime}, ${u.starost} let, ${u.vloga}. ${u.opis}
Perspektiva: ${perspektiva(u)}. Pozoren na: ${u.pomembno.join("; ")}.

## Funkcija
${f.ime} (${PODROCJA[f.podrocje]}). Cilj uporabnika: ${f.cilj}
${mock ? "Zagon je v preizkusnem načinu: odgovori AI so nadomestni." : "Zagon s pravim AI inštruktorjem."}

## Dnevnik korakov (${rezultat.koraki.length}, konec: ${rezultat.konec})
${dnevnikKorakov(rezultat.koraki, 40) || "(brez korakov)"}

## Opažanja uporabnika med delom
${opazke || "(nič)"}

## Samodejne najdbe na zaslonih te funkcije (dostopnost, videz)
${najdbe || "(nič)"}

## Napake strani, konzole in strežnika
${dogodki || "(nič)"}

## Čas
Povprečno ${rezultat.casKoraka} ms na dejanje, najdlje ${rezultat.najdaljse} ms.${slike.length ? `\n\nPriloženi so posnetki zaslona (${slike.length}): ${slike.map((s) => path.basename(s)).join(", ")}.` : ""}`;
  const r = await callJson({ model, effort, system: OCENJEVALEC, messages: [{ role: "user", content: prompt }], schema: OCENA, slike });
  return { ...r.data, cost: r.cost || 0 };
}

/** Povzetek predlogov čez vse funkcije in uporabnike (prednostni seznam). */
export async function povzemi({ rezultati, model, effort }) {
  const vrstice = [];
  for (const r of rezultati) {
    if (!r.ocena) continue;
    for (const t of r.ocena.tezave) vrstice.push(`- ${r.funkcija} · ${r.uporabnik} · [${t.resnost}/${t.vrsta}] ${t.opis} → ${t.predlog}`);
    for (const p of r.ocena.predlogi) vrstice.push(`- ${r.funkcija} · ${r.uporabnik} · [predlog] ${p}`);
  }
  if (!vrstice.length) return null;
  const prompt = `Spodaj so težave in predlogi, ki so jih ocenjevalci zapisali po obhodu aplikacije Evklid z različnimi uporabniki (id funkcije · id uporabnika · [resnost/vrsta] opis → predlog). Združi podvojene, razvrsti po prednosti (resnost, število prizadetih perspektiv, trud) in napiši prednostni seznam izboljšav.

${vrstice.slice(0, 600).join("\n")}`;
  const r = await callJson({ model, effort, system: OCENJEVALEC, messages: [{ role: "user", content: prompt }], schema: POVZETEK });
  return { ...r.data, cost: r.cost || 0 };
}
