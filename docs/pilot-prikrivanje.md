# Prikrivanje majhnih skupin v poročilu pilota (AUDIT-247)

Poročilo o preizkusu znanja (`server/pilot/pilot-ucinek.js` `impactReport`) vidi samo skrbnik (Račun → »Pilot: naloge članov«, API `/api/admin/pilot-naloge`, izvoz Markdown `pilotTasksMarkdown`). Skrbnik pozna udeležence, zato poročilo ne sme pokazati skupine, manjše od praga (`PRAG` = 5), niti posredno.

## Kaj je bilo narobe

»Končali prvega« (`nPre`) in »končali oba« (`nPaired`) sta bila nad pragom natančna. Njuna razlika je natančna vsota odpadli + še lahko končajo + okno skrajšano s koncem članstva. Primer ChatGPT (20. 12. 2026): `nPre` 6, `nPaired` 5, odpadli »< 5«, drugi dve 0 → odpadel je natanko en udeleženec. Sistematičen izračun (spodaj) je na prejšnji različici našel 2.841 takih izračunljivih skritih vrednosti.

## Primerjava rešitev

| | Koraki pri `nPre`/`nPaired` (izbrano) | Samo vsota treh kategorij |
|---|---|---|
| Zapre primer 6 − 5 | da | ne: vsota je še vedno `nPre − nPaired`, pri natančnih številih natančna |
| Razlikovanje osipa in konca pilota (AUDIT-246) | ostane | izgubi se |
| Povprečja, interval, imenovalci | nespremenjeni (zaprti paketi) | nespremenjeni |
| Kaj izgubimo | natančno število končanih (zdaj »10+«) | delitev osipa |

Samo vsota ne odpravi napake, zato smo izbrali korake.

## Pravila zdaj (`flowPublic`, `flowShown`)

1. Začeli, končali prvega in končali oba so v korakih po pragu: 0, »< 5«, »5+«, »10+« …
2. Odpadli, čakajo in skrajšano okno so v korakih. Če je katera neprazna in pod pragom, so vse tri samo »< 5« ali »≥ 5«, tudi prazne. Sicer bi število nepraznih dalo spodnjo mejo vsote, ki se lahko ujame z zgornjo mejo. Primer: par 1, odpadli 1, čakajo 1, skrajšano 5 in obe obliki pod paketom (največ 8) → vse natančno.
3. Dokler je prvega končalo manj kot prag, so končali oba in vse tri kategorije »< 5«, tudi ničle.
4. Povprečja, razlika, 95-% interval, po obliki, po vrstnem redu, po sklopih in izid po konceptu so kot prej samo iz zaprtih paketov po 5 (`shownPre`, `shownPaired`, `byForm`, `byOrder`, `concept`). Imenovalci se niso spremenili.

## Preverjanje

`test/pilot/pilot-prikrivanje-poteka.test.js` pregleda vse kombinacije do 14 končanih na obliko:

- pare;
- začete brez konca;
- vsako delitev osipa na tri kategorije.

Javni podpis sestavljajo:

- začeli;
- končali prvega;
- končali oba;
- trojica osipa;
- velikosti zaprtih paketov po obliki (pred in pari).

Za vsak podpis mora imeti vsaka vrednost, ki ni prikazana kot 0, vsaj dve možni pravi vrednosti. Preverjamo podpise, kjer sta »začeli« in »končali prvega« pod 15, ker meje zanke ne obrežejo teh podpisov. Isti test preveri JSON (API) in izvoz Markdown. Spletni pogled izpiše ista polja kot JSON.

## Kaj ostane mogoče (znane omejitve)

- **Prehodi med zaporednimi poročili.** Ko vrednost preskoči korak (»5+« → »10+«, 0 → »< 5«, »< 5« → 0), skrbnik ve, da se je med poročiloma vsaj en udeleženec premaknil. Če ve še, kdo je kdaj začel, lahko prehod včasih pripiše osebi. To odpravi samo redkejše osveževanje, ne prikaz.
- **»Vsaj dve možnosti« ni prag 5.** Skrita vrednost je lahko zožena, na primer na 1 ali 2, ni pa natančna.
- **Prikazana ničla.** Kadar nobena kategorija ni pod pragom, je prazna kategorija prikazana kot 0. To pove, da nihče ni v njej, ne pa, kdo je.
- **Zunanje znanje.** Pred koncem pilota je »okno skrajšano« vedno 0, po njem je »čakajo« običajno 0 (razen šolskih licenc). Test tega znanja ne dodaja. Pravilo 2 ga večinoma pokrije, ker ničle ob majhni skupini niso vidne.
- **Natančna števila v paketih.** `shownPre`, `shownPaired`, `byForm.n`, `allSkip`, štetja pomoči in kandidati po konceptu so natančni, a samo znotraj zaprtih paketov po 5 in se spremenijo le s celim paketom (pregledi #1123, #1188).
- **Povabljeni** so natančni. To je število članov pilota, ki ga skrbnik že pozna.
- Drugi deli poročila (skeniranje, ankete, deli aplikacije) imajo svoja pravila praga. Ta test jih ne pokriva.
