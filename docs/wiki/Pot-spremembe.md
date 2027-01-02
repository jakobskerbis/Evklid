---
razdelek: Kako delamo
opis: Pot vsake spremembe od ideje do evklid.app
aliases: [Pot spremembe, Od ideje do objave, Združitev]
tags: [wiki/kako-delamo]
---
# Pot spremembe: od ideje do evklid.app

[Domov](Domov.md) › Kako delamo

> [!summary] Na kratko
> Lastnik področja → svoja veja → PR → zelen CI → dva neodvisna pregleda (majhen popravek: en) → **tvoja kartica**
> (pri šestih vrstah iz stalnega dovoljenja in pri pospešitvah je ni) → združitev v `main` → objava ponoči → preverjanje v živo.

Vsaka sprememba gre po isti poti. Podrobnosti: [Koordinacija](../koordinacija.md) in [Pregled](../pregled.md).

## Shema

```mermaid
flowchart TD
  A["Ideja ali naročilo j"] --> B{"Lastnik področja?"}
  B -->|da| C["Lastniška nit ali zapis v register"]
  B -->|ne| D["Nova nit"]
  C --> E["Svoja veja claude/…"]
  D --> E
  E --> F["PR: kaj, zakaj, kako preizkušeno"]
  F --> G["Prehod 1: zelen CI"]
  G --> H["Prehoda 2 in 3: neodvisna pregledovalca"]
  H --> P{"Vrsta iz stalnega dovoljenja<br/>ali pospešitev?"}
  P -->|da| J
  P -->|"ne: nov videz, nova funkcija ali lekcija, cene, ljudje …"| I{"Kartica j: združi?"}
  I -->|da| J["Združitev v main"]
  I -->|ne| E
  J --> K["Objava na Render ponoči 3–5 h"]
  K --> L["Preverjanje v živo na evklid.app"]
```

## Koraki

1. **Kdo dela.** Najprej preveri, ali področje že ima lastnika (razdelek 3 v [Koordinaciji](../koordinacija.md)).
   Kalkulator, UI/UX, Zvezek, skener in inštruktor imajo vsak svojo nit. Najdbo za tuje področje zapiši v register
   ali lastniku, ne popravljaj sam.
2. **Veja.** Vsaka sprememba ima svojo vejo in majhen PR. Pred začetkom sveža različica `main`.
3. **PR.** Opis pove, kaj se spremeni, zakaj in kako je preizkušeno. Nov modul pove, kaj nadomesti. Popravek ima
   regresijski test (z oznako, npr. `AUDIT-123`).
4. **Prehod 1: CI.** Testi (8 delov), klik čez vso aplikacijo na računalniku in telefonu (`preveri`), iskanje hroščev,
   tipi, lekcije. Vse zeleno; ponovni poskus testa ni »čisto zeleno«.
5. **Prehoda 2 in 3.** Dva ločena pregledovalca (agenta), ki nista pisala spremembe. Majhen popravek (do ~50 vrstic,
   nič o denarju, stroških AI, računih, osebnih podatkih, pozivu ali vsebini): en pregledovalec.
6. **Kartica j ali ne.** Od 2. 1. 2027 nit sama združi šest vrst sprememb (B1c): napake v kodi, najdbe revizij,
   očitne napake v vsebini, majhne napake videza, nove naloge in prevode za obstoječe teme, neopazne varnostne popravke. Kartico
   potrebuje nov videz, nova funkcija ali lekcija, navodila inštruktorju, denar, osebni podatki in vse, kar gre k ljudem. Cel
   seznam: [Koordinacija](../koordinacija.md) §4. V dvomu kartica.
7. **Objava.** Od 10. 12. 2026 se `main` objavi ponoči med 3. in 5. uro; nujni popravki (`[nujno]`) takoj. Vrnitev na
   prejšnjo različico je en klik ([Posodobitve](../posodobitve.md)).
8. **Preverjeno v živo.** Zelen CI ni dokaz za produkcijo; pri resnih napakah (P1) je potreben preizkus na evklid.app.

Kdaj je naloga res končana: [Koordinacija](../koordinacija.md) §8.

## Glej tudi

- [Koordinacija](../koordinacija.md)
- [Procesi](Procesi.md): večje stvari v več korakih
- [Recepti](Recepti.md): ukazi za teste in stanje CI
