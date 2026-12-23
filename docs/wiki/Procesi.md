---
razdelek: Kako delamo
opis: Načrtovanje in izpeljava večjih stvari, knjižnica procesov, samodejna pomoč
aliases: [Procesi, Načrtovanje, Razvojni procesi]
tags: [wiki/kako-delamo]
---
# Načrtovanje in izpeljava razvojnih procesov

[Domov](Domov.md) › Kako delamo

> [!summary] Na kratko
> - Večja stvar gre skozi faze: ideja → (preizkus) → načrt → **kartica** → izvedba → preverjanje → **kartica** →
>   objava → zaključek.
> - Spodaj so življenjski cikel, pravila načrtovanja, knjižnica procesov, ki jih že uporabljamo, in kar teče samo.

## Življenjski cikel

```mermaid
flowchart LR
  I["Ideja"] --> P["Preizkus<br/>(po želji)"]
  I --> N["Načrt"]
  P --> N
  N --> K{"Kartica j:<br/>potrdi načrt?"}
  K -->|da| X["Izvedba<br/>niti, veje, PR"]
  K -->|popravi| N
  X --> V["Preverjanje<br/>testi, pregledi, meritve"]
  V --> Z{"Kartica j:<br/>združi?"}
  Z -->|da| O["Objava in<br/>preverjanje v živo"]
  O --> R["Zaključek:<br/>kaj smo se naučili"]
```

| Faza | Kdo | Kaj nastane |
|---|---|---|
| **Ideja** | j ali Claude | stavek ali stran iz predloge [Ideja](predloge/Ideja.md) |
| **Preizkus** | Claude, j odloči | izid primerjave v [Preizkusih](Preizkusi.md) |
| **Načrt** | Claude | načrt po predlogi [Načrt](predloge/Nacrt.md): cilj, merilo uspeha, koraki, tveganja |
| **Odobritev načrta** | j | kartica; potrjen načrt še ni potrjena koda (B11) |
| **Izvedba** | niti Claude | ena veja in majhen PR na korak; vsak korak ima lastnika |
| **Preverjanje** | CI, dva pregledovalca | dokaz: testi, posnetki, meritve z n ([Pregled](../pregled.md)) |
| **Združitev in objava** | j na kartici | `main`, ponoči na evklid.app ([Pot spremembe](Pot-spremembe.md)) |
| **Zaključek** | Claude | kratek zapis: kaj je doseženo, merilo prej in potem, kaj ostane |

## Kako načrtujemo

- **Ena stran na načrt**, po predlogi [Načrt](predloge/Nacrt.md). Večji načrti so dokument Claude, ta stran pa
  ima povezavo nanj.
- **Merilo uspeha vnaprej**: številka, smer (večje ali manjše je boljše) in cilj, izmerjena pred začetkom.
- **Koraki so majhni**: vsak je en PR, ki ga je mogoče pregledati in vrniti. Korak ima lastnika (nit) in stanje
  (čaka, v teku, pregled, združeno, preverjeno v živo).
- **Odločitve j so zbrane**: kartica z največ 4 vprašanji, vsako s priporočilom.
- **Načrt se ne prepisuje na skrivaj**: sprememba obsega je nova kartica.
- Kje je trenutno stanje izvedbe: [Stanje](Stanje.md) (živi del koordinacije, PR, CI).

## Knjižnica procesov

### Nova funkcija ali sprememba

[Pot spremembe](Pot-spremembe.md): lastnik področja, veja, PR, CI, dva pregleda (majhen popravek enega), kartica,
objava ponoči, preverjanje v živo.

### Popravek napake

Iz posnetka zaslona v projektu Evklid: spretnost [Napaka s posnetka](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/napaka-s-posnetka/SKILL.md) izpelje spodnje korake.

1. Napaka dobi oznako v registru (AUDIT-…) in resnost P0–P3 ([Slovar](Slovar.md)).
2. Najprej **regresijski test**, ki napako pokaže, nato popravek.
3. PR z oznako v opisu, pregledi, kartica.
4. P0 in P1: po objavi preizkus v živo na evklid.app; ugotovitev se zapre šele takrat.
5. Nujen popravek: `[nujno]` na začetku naslova PR, objava takoj po zelenih testih ([Posodobitve](../posodobitve.md)).

### Nova lekcija

Pisec (Opus ali Fable) → pregledovalec → bralec »z očmi učenca«, vsaka lekcija trikrat. Navodila za vsako vlogo da
`node scripts/vsebina/lesson-brief.js`, oblika in številski koraki se preverijo s
`node scripts/vsebina/check-lesson.js`. Podrobno: [Token rules](../token-rules.md) §2–3b.

### Sprememba poziva inštruktorja

Meritev z zlatim naborom: trije zagoni pred spremembo in trije po njej, ista merila. Sprememba gre naprej samo, če ni
slabša v nobenem merilu. Dva pregleda in kartica j. Podrobno: [Zlati nabor](../zlati-nabor.md),
[Spremembe poziva](../spremembe-prompta.md).

### Objava in vrnitev

Objava ponoči med 3. in 5. uro, `[nujno]` takoj. Če nova različica ne dela prav: GitHub → Actions → Render → Run
workflow s poljem »vrni_na« (SHA zadnje dobre različice). Podrobno: [Posodobitve](../posodobitve.md).

### Preizkus pred odločitvijo

[Preizkusi](Preizkusi.md): vprašanje, pristopi, merilo, način in cena; izid v seznam preizkusov; odločitev na kartici.

## Samodejna pomoč pri razvoju

Kar teče samo, brez j (tedenski pregled od 21. 12. 2026, nočni preizkus datumov od združitve #1576):

- **Tedenski pregled izboljšav** (vsak ponedeljek zjutraj): Claude pregleda delo tedna (niti, PR, zapiske) in
  predlaga največ 3 izboljšave delovnega toka (spretnost, orodje, povezava). Vsako potrdi j na kartici.
- **Nočni preizkus z navideznimi datumi** (vsako noč ob 23.47 UTC): vsi testi brez brskalnika (strežnik, baza,
  pravila) na koncu februarja, na silvestrovo, ob novem letu in ob premiku ure. Rdeč je samo ob pravi napaki zaradi datuma ([Recepti](Recepti.md)).
- **Nočna matrika** (vsako noč): kalkulator v treh brskalnikih, vse lekcije, klik skozi aplikacijo.
- **Stanje CI** (na zahtevo): `node scripts/ci-stanje.mjs <PR>` loči padec od preklica in pokaže nestabilne teste.
- **Wiki na telefonu** (vsako uro): repozitorij `evklid-wiki` prevzame mapo `docs/` iz Evklida ([Obsidian](Obsidian.md)).

**Spretnosti (skills)** so navodila, ki jih Claude naloži sam, ko delo ustreza opisu. V repozitoriju je
[Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) in
[Napaka s posnetka](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/napaka-s-posnetka/SKILL.md)
(posnetek zaslona z napako ali sporočilo »Napaka: …« → popravek in kartica); druge
(npr. usklajevanje vej, pot od kartice do združitve) shrani j v svoj račun s kartice v niti.

## Glej tudi

- [Pot spremembe](Pot-spremembe.md)
- [Preizkusi](Preizkusi.md)
- [Predloga Načrt](predloge/Nacrt.md)
- [Stanje](Stanje.md)
