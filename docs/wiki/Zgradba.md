---
razdelek: Evklid
opis: Iz katerih delov je Evklid in kje v kodi je kaj
aliases: [Zgradba, Zgradba Evklida, Arhitektura, Mape]
tags: [wiki/evklid]
---
# Zgradba Evklida

[Domov](Domov.md) › Evklid

> [!summary] Na kratko
> - Evklid je slovenski AI-inštruktor za matematiko, fiziko, kemijo in biologijo (OŠ, SŠ, matura, fakultete).
> - Je **spletna aplikacija** (PWA): isti vmesnik teče v brskalniku, na začetnem zaslonu telefona in v aplikaciji za
>   Android.
> - Strežnik Node 22, ena datoteka SQLite, gostovanje na Renderju (evklid.app).

Podroben seznam vseh datotek: [Zemljevid kode](../zemljevid-kode.md). Slikovni pregled: [Zemljevid](Zemljevid.canvas).

## Kako deli sodelujejo

```mermaid
flowchart LR
  U["Učenec: brskalnik, PWA, Android"] --> V["Vmesnik<br/>public/"]
  V -->|API| S["Strežnik Node 22<br/>server/"]
  S --> DB[("Baza SQLite<br/>data/evklid.db")]
  S -->|inštruktor| AI["Claude API"]
  S -->|preverjanje računov| SY["SymPy<br/>server/cas/worker.py"]
  SY -.->|dokazane trditve| L["Lean<br/>lean/"]
  C["Vsebina<br/>content/"] --> S
  P["Poziv inštruktorja<br/>prompts/"] --> S
  S --> E["E-pošta Resend"]
  S --> ST["Stripe, testni način"]
```

- **Gostovanje:** Render (Frankfurt), domena evklid.app. Cloudflare: DNS in šifrirane dnevne kopije baze zunaj Renderja
  (R2, [Obnova](../obnova.md)). Objava: [Posodobitve](../posodobitve.md).
- **Baza:** ena datoteka SQLite (`node:sqlite`); osebna polja so šifrirana ([Varnost podatkov](../varnost-podatkov.md)).
  Vsaka sprememba sheme potrebuje selitev v `server/db.js`, ker se baza ohrani.
- **Brez ključa API** teče v preizkusnem načinu (pripravljeni odgovori), zato testi ne stanejo nič.
- **Ime** je na enem mestu v `brand.json`; prejšnja imena so samo v združljivostni kodi (CLAUDE.md).

## Mape v repozitoriju

| Mapa | Kaj je v njej |
|---|---|
| `server/` | strežnik: API, računi, inštruktor, preverjanje, plačila, varnost |
| `public/` | vmesnik (HTML, CSS, JavaScript brez ogrodja), simulacije, 3D, kalkulator, skener, zvezek |
| `content/` | lekcije (Markdown), formule, gradiva, izpitne pole, viri ([Lekcije po poteh](samodejno/lekcije.md)) |
| `prompts/` | sistemski poziv inštruktorja (`system_prompt.md`); vsaka sprememba se meri ([Zlati nabor](../zlati-nabor.md)) |
| `lean/` | dokazi Lean in »jedro« matematičnih resnic ([Lean](../lean.md)) |
| `scripts/` | orodja: meritve, preverjanje vsebine, slike, objava, posodobitve |
| `test/` | okoli 800 testnih datotek po področjih ([Testi po področjih](samodejno/testi.md)) |
| `sim/` | digitalni razred: simulirani učenci se pogovarjajo z inštruktorjem, ocenjevalec oceni pogovor |
| `glas/` | glasovni strežnik (odprt slovenski glas Piper) za ustno spraševanje |
| `mobile/` | domača aplikacija Expo (zamrznjena, B30) |
| `docs/` | dokumentacija in ta wiki |

## Strežnik (`server/`)

| Mapa | Področje |
|---|---|
| `accounts/` | računi, prijava, profili, starost in soglasje staršev, šole, tedensko poročilo |
| `instruktor/` | klic modela, poziv, varnost učencev (stiska), odpiranje orodij iz klepeta |
| `preverjanje/` | sodba SymPy v klepetu, jedro, statusi preverjanja |
| `practice/` | Vadnica: generatorji nalog in preverjanje odgovorov (`check.js`, kalkulatorska nit) |
| `priprava/` | priprava na test in načrt učenja |
| `izpiti/` | matura, NPZ, tekmovanja, pretekle pole |
| `vsebina/` | učni načrti, učne poti, fakultetni predmeti, oznake vsebine |
| `napredek/` | napredek učenca, šibke točke, prehod v višji razred |
| `poraba/` | poraba AI, meje, vrsta čakanja |
| `placila/`, `accounts/billing.js` | paketi, Stripe, darila, garancija |
| `varnost/` | šifriranje polj, zasebnost, roki hrambe |
| `pilot/` | zaprt pilot: ankete, meritve |
| `igre/`, `orodja/` | igre z avatarjem, kotiček zanimanj in druga orodja |
| `jedro/` | jedro strežnika: poti aplikacije, stiskanje, zaustavitev |
| `cas/` | most do SymPy (`worker.py`) |
| `mobile/` | podpora aplikaciji za Android (APK, povezave) |
| `proces/` | različica Node in opravila ob zaustavitvi |

Ostanejo na vrhu (namerno): `app.js`, `index.js`, `db.js`, `env.js`, `brand.js` in datoteke z lastnikom (na primer
`live-check.js`, `sodba-koraka.js`, `lesson-math.js`, `scan.js`, `zvezek*.js`, `racun.js`).

## Vmesnik (`public/`)

| Mapa ali datoteka | Kaj |
|---|---|
| `index.html`, `app.js` | glavna stran (`index.html` ima lastnika UI/UX) in zagon vmesnika |
| `graph/` | kalkulator: grafični, znanstveni, orodja, PSE (lastnik: kalkulatorska nit) |
| `scan/` | skener nalog s fotografije (lastnik: nit skenerja) |
| `zvezek/` | zvezek za pisanje s pisalom (lastnik: nit Zvezka) |
| `sim/`, `skice/` | interaktivne simulacije in skice |
| `3d/`, `mikroskop/` | 3D svet, atlas telesa, mikroskop (zamrznjeno razen popravkov, B30) |
| `games/` | igre (zamrznjeno razen popravkov) |
| `i18n/` | prevodi; nove besede samo v 6 živih jezikih (sl, en, de, hr, it, hu) |
| `preverjanje/` | skupni statusi preverjanja za ves vmesnik |
| `priprava/`, `ustno/`, `zapiski/`, `naloga-pole/` | priprava na test, ustno spraševanje, zapiski, naloge iz pol |

## Skripti (`scripts/`)

| Mapa | Kaj |
|---|---|
| `vsebina/` | lekcije: preverjanje, navodila za pisce in pregledovalce, generatorji |
| `preverjanje/` | iskanje hroščev, preverjanje simulacij, gumbov na dotik |
| `meritve/` | meritve kakovosti inštruktorja, preverjanja, hitrosti |
| `slike/`, `atlas/`, `3d-ikone-drevo/`, `lab-foto/` | izdelava slik in 3D modelov |
| na vrhu | `preveri-aplikacijo.cjs` (klikne čez vso aplikacijo), `premakni.mjs`, `preimenuj.js`, `posodobitev.js`, `zemljevid-kode.mjs`, `wiki.mjs` |

## Kje je kaj (pogosta vprašanja)

| Iščem | Poglej |
|---|---|
| kaj reče inštruktor in zakaj | `prompts/system_prompt.md`, `server/instruktor/`, [Spremembe poziva](../spremembe-prompta.md) |
| ali je odgovor pravilen | [Preverjanje](../preverjanje.md), `server/practice/check.js`, `server/sodba-koraka.js`, `server/preverjanje/` |
| cene in paketi | `server/accounts/plans.js`, [Plačila](../placila-poti.md), [Marža](../marza-in-sp.md) |
| zasebnost in otroci | [Varnost podatkov](../varnost-podatkov.md), [Mladoletni](../mladoletni.md), [Izbris in izvoz](../izbris-izvoz.md) |
| hitrost | [Zmogljivost](../zmogljivost.md) |
| stikala, ki so izdelana in izklopljena | [Nastavitve in stikala](samodejno/stikala.md) |

## Glej tudi

- [Zemljevid](Zemljevid.canvas)
- [Zemljevid kode](../zemljevid-kode.md)
- [Slovar](Slovar.md): deli aplikacije
- [Stanje](Stanje.md)
