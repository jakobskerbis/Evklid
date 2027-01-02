---
razdelek: Kako delamo
opis: Testno območje za preizkušanje pristopov s Claudom
aliases: [Preizkusi, Testno območje, Eksperimenti]
tags: [wiki/kako-delamo]
---
# Preizkusi: testno območje

[Domov](Domov.md) › Kako delamo

> [!summary] Na kratko
> - Tukaj s Claudom preizkušaš različne pristope, **preden** kaj pride v Evklid.
> - Preizkus nikoli ne spremeni aplikacije na evklid.app: teče na ločeni veji, v preizkusnem načinu ali kot prototip.
> - Začneš z besedami **»Preizkusi …«** v projektu.

## Kako začneš preizkus

1. V projektu napiši Claudu: **»Preizkusi …«** in povej, kaj te zanima. Primer: »Preizkusi, ali so namigi boljši
   kot kratka vprašanja ali kot primer z rešitvijo.«
2. Claude odpre nit in zapiše preizkus po predlogi [Preizkus](predloge/Preizkus.md): vprašanje, pristope A, B (in
   C), merilo, način in ceno. Če stane denar, najprej pošlje kartico.
3. Claude preizkus izvede po načinu iz spodnje tabele in pokaže rezultat s posnetki ali številkami.
4. Ti odločiš na kartici: **uvedi** (gre po [Poti spremembe](Pot-spremembe.md)), **preizkusi še** ali **opusti**.
5. Preizkus se vpiše v [seznam](#seznam-preizkusov), tudi neuspešen. Neuspešen preizkus je prav tako dragocen.

## Načini preizkušanja

### Prototip · 0 $

Samostojna stran (Artifact), ki jo odpreš na iPadu ali računalniku in klikaš.
**Kdaj:** videz, nov zaslon, nov potek (primer: prototip platna).

### Testna veja · 0 $

Sprememba kode na ločeni veji z osnutkom PR (CI teče ob PR) in posnetki zaslonov; preizkus se nikoli ne združi brez kartice.
**Kdaj:** delovanje, hitrost, nova funkcija v pravi kodi.

### Preizkusni način · 0 $

Evklid brez ključa API (`npm run dev`): vse razen pravega AI.
**Kdaj:** vmesnik, Vadnica, kalkulator, poti brez inštruktorja.

### Meritev brez API · 0 $

Prava pot aplikacije z nadomestnim inštruktorjem (`scripts/meritve/meri-brez-api.mjs`).
**Kdaj:** preverjanje odgovorov, varovala, sodba koraka.

### Primerjava A/B na naborih · plačljivo (API)

Isti nabor nalog skozi dva pristopa, ista merila (`scripts/meritve/`, [Zlati nabor](../zlati-nabor.md)).
**Kdaj:** poziv, model, način razlage.

### Digitalni razred · naročnina Claude in malo API (okoli 0,03 $ na razred)

Simulirani učenci se pogovarjajo z inštruktorjem, ocenjevalec oceni pogovor
([sim/](https://github.com/jakobskerbis/Evklid/tree/main/sim)).
**Kdaj:** pedagogika, ton, potek pogovora.

> [!important] Plačljiv preizkus
> Plačljiv preizkus ima vedno trdo zgornjo mejo cene in tvojo kartico (B14 v
> [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md)).

## Pravila testnega območja

- **Ločeno od aplikacije.** Ločena veja z osnutkom PR, prototip ali preizkusni način. Nič ne gre v `main` brez kartice.
- **Primerjava je poštena.** Vsi pristopi na istem naboru, z istim merilom, po možnosti slepo. Vnaprej zapisano, kaj
  šteje za uspeh (večje ali manjše je boljše, cilj).
- **Rezultat z dokazom.** Številke z n, posnetki zaslonov ali izpis ukaza. »Izgleda bolje« ni rezultat.
- **Zapiši tudi neuspeh.** Kar ni delovalo, se ne poskusi znova brez novega razloga.
- **Lastnik področja ostane.** Preizkus na kalkulatorju, Zvezku ali UI teče v dogovoru z lastniško nitjo ([Koordinacija](../koordinacija.md) §3).

## Seznam preizkusov

Od najnovejšega. Nov preizkus doda Claude s PR (vrstica na vrh).

| Datum | Preizkus | Način | Izid |
|---|---|---|---|
| 31. 12. 2026 | Ali osvežitev strani med menjavo service workerja res visi (test `sw-mesanje` je v CI dvakrat potekel, AUDIT-390) | 392 osvežitev v Chromiumu brez Playwrighta, od tega 270 med menjavo; ista zanka s pripetim razhroščevalnikom | zastoja brez razhroščevalnika nismo videli: 0 v 392, najdlje 2,1 s (manjše je boljše); pregled 0 v okoli 485, najdlje 4,2 s; vzorec med menjavo (0 v 270) izključi zastoje, pogostejše od okoli 1 %; z njim 6 zastojev v 11 osvežitvah med čakanjem. Test zdaj vodi brskalnik brez pripenjanja (`test/pomocniki/brskalnik-brez-nadzora.js`). Safari ni preverjen |
| 30. 12. 2026 | Tedenski pregled delovnega toka: nezanesljivi testi (54 % PR-jev, 51 od 95, je potrebovalo ponovitev testa, manjše je boljše, cilj pod 10 %) in zastoji pri namestitvi brskalnikov v CI | testna veja | uvedeno: vzroki odpravljeni v testih in v `scripts/ci/namesti-brskalnike.sh`; eden od testov je kazal pravo napako (prazen oblaček med čakanjem). Ponovna meritev po tednu dni |
| 17. 12. 2026 | Ves Evklid kot ena neskončna tabla (prototip platna, Artifact) | prototip | izdelan; naslednji korak odločiš ti |
| 10. 12. 2026 | Meritev inštruktorja brez kredita API | meritev brez API | uvedeno: ponovljiva meritev za 0 $ ([izid](../meritve/instruktor-brez-api-2026-12-10.md)) |
| 27. 11. 2026 | Priprava na test: Evklid ob drugem AI-orodju na 10 kompletih zapiskov, slepo | A/B na naboru | zapisano v [meritvi K-10](../meritve/k10-astra-2026-11-27.md) |
| 4. 11. 2026 | Haiku, Sonnet in Haiku z razmislekom za inštruktorja | A/B na naboru | uvedeno: za srednjo šolo Haiku z več razmisleka ([Stroški AI](../stroski-ai.md)) |

## Glej tudi

- [Procesi](Procesi.md)
- [Predloga Preizkus](predloge/Preizkus.md)
- [Zlati nabor](../zlati-nabor.md)
