---
razdelek: Kako delamo
opis: Ukazi za pogosta opravila pri razvoju
aliases: [Recepti, Ukazi]
tags: [wiki/kako-delamo]
---
# Recepti: ukazi za pogosta opravila

[Domov](Domov.md) › Kako delamo

Ukazi se poženejo v mapi Evklida (ukazna vrstica). Večino jih poganja Claude; ti jih ne potrebuješ, razen
dvoklikov pri zagonu.

## Zagon

| Kaj | Ukaz |
|---|---|
| zagon brez ukazne vrstice (Windows) | dvakrat klikni `zagon-windows.bat` |
| posodobi na najnovejšo različico | dvakrat klikni `posodobi-windows.bat` |
| razvojni zagon brez ključa API | `npm run dev` (preizkusni način) |
| navaden zagon | `npm start` → http://localhost:3000 |

Nastavitve okolja: [README](https://github.com/jakobskerbis/Evklid/blob/main/README.md#nastavitve-okolja) in
[Nastavitve in stikala](samodejno/stikala.md).

## Testi in preverjanje

| Kaj | Ukaz |
|---|---|
| en test | `node --test test/<področje>/<ime>.test.js` |
| vsi testi (dolgo; navadno samo v CI) | `npm test` |
| klik čez vso aplikacijo | `node scripts/preveri-aplikacijo.cjs` |
| iskanje hroščev (podvojeni ključi) | `node scripts/preverjanje/najdi-hrosce.mjs` |
| testi brez brskalnika z navideznim datumom (vsako noč v CI: konec februarja, silvestrovo, novo leto, premik ure) | `node scripts/preverjanje/navidezni-datumi.mjs`; ročno: Actions → Nočni datumi → Run workflow |
| stanje CI za PR ali commit (loči padec od preklica, pokaže nestabilne teste) | `node scripts/ci-stanje.mjs <PR \| SHA>` ([Pregled](../pregled.md)) |

## Lekcije

| Kaj | Ukaz |
|---|---|
| preveri lekcije (tudi preračuna številske korake) | `node scripts/vsebina/check-lesson.js -q <datoteke>` |
| navodila za pisca, pregledovalca, bralca | `node scripts/vsebina/lesson-brief.js [--review\|--read] <id>` |
| tema lekcije brez branja velikih datotek | `node scripts/vsebina/lesson-topic.js <id>` |

## Datoteke in koda

| Kaj | Ukaz |
|---|---|
| premakni datoteko (popravi vse poti) | `node scripts/premakni.mjs <od> <do>` |
| preimenuj aplikacijo | `node scripts/preimenuj.js <Ime>` |
| zemljevid kode (vsak 1. v mesecu) | `node scripts/zemljevid-kode.mjs` |
| osveži samodejne strani wikija | `node scripts/wiki.mjs` |

## Wiki

- Nova ročna stran gre v `docs/wiki/`, povezave v obliki `[besedilo](pot.md)`, z relativno potjo (delujejo v
  Obsidianu in na GitHubu). Test `test/skripte/wiki.test.js` preveri, da vse povezave wikija vodijo na obstoječe
  datoteke.
- Samodejne strani (`docs/wiki/samodejno/`) se ne urejajo ročno: osveži jih `node scripts/wiki.mjs`, najbolje ob
  mesečnem zemljevidu kode.

## Glej tudi

- [Pot spremembe](Pot-spremembe.md)
- [Zgradba](Zgradba.md)
- [Nastavitve in stikala](samodejno/stikala.md)
