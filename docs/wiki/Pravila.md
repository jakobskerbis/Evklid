---
razdelek: Kako delamo
opis: Stalna pravila razvoja – odločanje, kakovost, lastništvo, koda
aliases: [Pravila razvoja, Pravila, Lastništvo]
tags: [wiki/kako-delamo]
---
# Pravila razvoja

[Domov](Domov.md) › Kako delamo

> [!summary] Na kratko
> - Povzetek stalnih pravil za delo na kodi, s povezavo na vir. **Vir ima vedno prednost**: če se razlikujeta, velja
>   vir in to stran popravi.
> - Kaj od j-jevih navodil velja zdaj (in kaj je zamenjano): [Tvoja veljavna navodila](Navodila.md).

## Odločanje

- **Odločitve so j-jeve.** Vsaka odločitev gre j kot kartica z možnostmi in priporočilom (največ 4 vprašanja, eno
  področje na vprašanje). Vir: [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) B1–B3.
- **Združitev v `main` samo na kartici j.** Izjema B1a: čista pospešitev ali pocenitev, ki ne spremeni vedenja
  (še vedno pregledi, zelen CI, meritev prej in potem). Vir: [Koordinacija](../koordinacija.md) §4.
- **Vedno kartica j** za: funkcionalnost, matematične sodbe, poziv inštruktorja, uporabniško izkušnjo, cene, plačila,
  račune, osebne podatke in varnost. Ob dvomu vprašaj.
- **Nič ljudem brez j**: objave, sporočila, e-pošta, komentarji na #539.

## Kakovost

- **Trije pregledi** vsake spremembe; majhen popravek 1 + 1. Vir: [Pregled](../pregled.md).
- **Vsak popravek ima regresijski test.** Zelen CI ni dokaz matematične ali pedagoške pravilnosti.
- **Kakovost pred porabo**: varčuj pri odvečnem branju in dolgih odgovorih, nikoli pri vsebini. Vir:
  [Token rules](../token-rules.md).
- **Lekcije pišeta in pregledujeta samo Opus ali Fable**, nikoli Sonnet. Oblika in preverjanje lekcij:
  [content/lessons/README.md](https://github.com/jakobskerbis/Evklid/blob/main/content/lessons/README.md).
- **En pomen »preverjeno«** in skupni statusi preverjanja. Delno preverjanje ni dokaz celote. Vir:
  [Preverjanje](../preverjanje.md).
- **Meritve** povedo, ali je večje ali manjše boljše in kakšen je cilj; navedejo število primerov (n), imenovalec in
  95-% interval (B41).

## Lastništvo

Eno področje, en lastnik. Lastnik datoteke jo spreminja sam; druga nit pošlje najdbo lastniku.

- **Kalkulator in preverjanje odgovorov** (`public/graph/*`, `server/practice/check.js`, `server/live-check.js`,
  `server/sodba-koraka.js`, `server/lesson-math.js` …): najdba v register revizije (naslednji prosti AUDIT).
- **UI/UX** (`public/*.css` razen `graph.css`, `public/index.html`, `public/okna.js`, navigacija, dostopnost): vrstica
  UX-1xx v [Načrtu UX/UI](../NACRT-UX-UI.md) §3.
- **Zvezek, skener, inštruktor** (`server/racun.js`): lastniška nit iz [Koordinacije](../koordinacija.md) §3.
- **Matematično jedro** (`lean/`): zvestoba in povezava z aplikacijo: koordinator; Lean: profil A
  ([Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) B34).

Skupne datoteke (`server/app.js`, `server/db.js`, `public/i18n/sl.js` …): pred spremembo najava v živem delu
koordinacije. Celotna tabela: [Koordinacija](../koordinacija.md) §3.

## Koda in datoteke

- **Mape:** testi v `test/<področje>/`, pomočniki v `test/pomocniki/`, podatki v `test/fixtures/`. Nov test k testom
  istega področja.
- **Premik datotek** samo z `node scripts/premakni.mjs <od> <do>` (popravi vse poti in noče premikati tujih datotek).
- **Velikost:** nova datoteka kode ima največ 1500 vrstic; velike datoteke s seznama ne smejo rasti. Novo kodo daj v
  nov modul ob veliki datoteki.
- **Ime aplikacije** samo iz `brand.json`. Besede »Evklid« v matematiki (Evklidov algoritem) nikoli ne zamenjuj
  množično.
- **Prevodi:** nove ali spremenjene besede samo v 6 živih jezikih (sl, en, de, hr, it, hu); ostali so zamrznjeni.
- **Besedila v aplikaciji:** [Besedila](../besedila.md). **Videz:** [Oblikovanje](../oblikovanje.md).

## Prednostni red

Kakovost, zanesljivost in vrednost obstoječega pred novimi funkcijami. Zamrznjeno razen popravkov (dokler j ne
odloči drugače): mednarodni izpiti, zamrznjeni jeziki, aplikacija Expo, 3D, atlas, mikroskop, laboratorij, igre.
Vir: [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) B29–B31.

## Glej tudi

- [Tvoja veljavna navodila](Navodila.md)
- [Pot spremembe](Pot-spremembe.md)
- [Koordinacija](../koordinacija.md)
