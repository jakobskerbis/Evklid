# Prikrivanje majhnih skupin v poročilu pilota (AUDIT-247)

Poročilo o preizkusu znanja (`server/pilot/pilot-ucinek.js` `impactReport`) vidi samo skrbnik (Račun → »Pilot: naloge članov«, API `/api/admin/pilot-naloge`, izvoz Markdown `pilotTasksMarkdown`). Skrbnik pozna udeležence. Zato poročilo ne sme pokazati skupine z 1 do 4 člani (prag `PRAG` = 5), niti tako, da bi se dala izračunati iz drugih številk.

## Kaj je bilo narobe

»Končali prvega« (`nPre`) in »končali oba« (`nPaired`) sta bila nad pragom natančna. Njuna razlika je natančna vsota treh skupin: odpadli, še lahko končajo in okno skrajšano s koncem članstva.

Primer ChatGPT (20. 12. 2026):

- `nPre` 6, `nPaired` 5;
- odpadli »< 5«, drugi dve skupini 0;
- iz tega sledi, da je odpadel natanko en udeleženec.

Prvi popravek je uvedel samo korake. Neodvisni pregled je našel še dve poti:

1. **Zgornja meja iz paketov.** Primer: 10 + 10 končanih prvega in prazna paketa parov (parov največ 8). Osipa je tako vsaj 12, kar je ravno 3 × 4, zato je bila vsaka skupina natanko 4.
2. **Število povabljenih.** Na primer povabljenih 6 in »5+« pari.

Izčrpen preizkus je pokazal še tretjo pot:

3. **Izbira prikaza.** Kadar je bila 0 vidna le ob odsotnosti majhne skupine, je sam prikaz »< 5« izdal, da je neka skupina neprazna.

## Primerjava rešitev

| | Koraki pri `nPre`/`nPaired` (izbrano) | Samo vsota treh skupin |
|---|---|---|
| Zapre primer 6 − 5 | da | ne: vsota je `nPre − nPaired`, pri natančnih številih natančna |
| Razlikovanje osipa in konca pilota (AUDIT-246) | ostane, kadar je varno | izgubi se vedno |
| Povprečja, interval, imenovalci | nespremenjeni (zaprti paketi) | nespremenjeni |

Sama vsota napake ne odpravi. Zato so števila v korakih, potek pa ima še varnostno preverbo (spodaj).

## Pravila zdaj (`server/pilot/pilot-prikrivanje.js`)

1. **Koraki.** Začeli, končali prvega in končali oba so v korakih po pragu: 0, »< 5«, »5+«, »10+« …
2. **Skupine osipa.** Odpadli, čakajo in skrajšano okno se od praga naprej kažejo v korakih. Pod pragom so vedno »< 5«, vključno z 0, ne glede na druge vrednosti.
3. **Malo končanih.** Dokler je prvega končalo manj kot prag (to je javno), so tudi pari »< 5«, vključno z 0.
4. **Stopnje prikaza.** Prikaz ima štiri stopnje:
   - 0: vse;
   - 1: brez delitve osipa;
   - 2: še brez parov;
   - 3: nič.

   Skrite vrednosti so »–«, stopnja je v `flowLevel`.
5. **Varnostna preverba stopnje.** Stopnja je varna, če pri njenem prikazu nobena majhna skupina nima samo ene možne vrednosti. To se preveri prek vseh svetov, ki so skladni s prikazom, in z vsem, kar skrbnik vidi ali ve:
   - koraki;
   - velikosti zaprtih paketov po obliki;
   - povabljeni;
   - brez šolskih licenc je pred koncem pilota skrajšanih 0, po njem čakajočih 0.

   Preverjene skupine so:
   - končali prvega;
   - končali oba;
   - njuna razlika;
   - začeli;
   - začeli brez konca;
   - niso začeli;
   - tri skupine osipa.

   Izjema je cela skupina (nihče ni začel, nihče ni končal prvega), tako kot 0 drugje.
6. **Izbira stopnje ne izda ničesar.** Odločitev med stopnjama 0 in 1 je odvisna samo od tega, kar pokaže stopnja 1. Odločitev med 1 in 2 je odvisna samo od stopnje 2. Stopnja 3 je odvisna samo od povabljenih in paketov. Podrobnejša stopnja se izbere le, če je varna v vseh svetovih s tem prikazom.
7. **Statistika se ne spremeni.** Povprečja, razlika, 95-% interval, delitve po obliki, vrstnem redu in sklopih ter izid po konceptu so kot prej samo iz zaprtih paketov po 5 (`shownPre`, `shownPaired`, `byForm`, `byOrder`, `concept`). Imenovalci se niso spremenili.

**Povabljeni** so trenutni člani pilota in vsi, ki so začeli preizkus, tudi če niso več člani (npr. po izteku šolske licence; `pilot-naloge.js` `invitedCount`). Tako je število vedno zgornja meja začetih. Samo trenutni člani bi bili lahko manj kot začeti in preverba bi spregledala pravo stanje (drugi neodvisni pregled).

Čas prvega klica: do 60 udeležencev 0,02–0,1 s. Pri 400 je od 0,5 do 5 s, ker čas raste s številom nedokončanih. Ponovni klic z istim prikazom je takoj (predpomnilnik). Pilot ima do 50 udeležencev; za večje skupine je treba preverbo pospešiti.

## Preverjanje

`test/pilot/pilot-prikrivanje-poteka.test.js` pregleda vse kombinacije do 9 končanih prvega na obliko:

- pare;
- vsako delitev osipa;
- povabljene: neznani ali 3, 6, 11, 16 (vedno vsaj toliko kot začetih, kot v poročilu);
- začete: od končanih do povabljenih;
- čas: pred koncem pilota ali po njem, z šolskimi licencami ali brez.

Za vsak javni podpis (izhod, paketi, povabljeni, čas, šola) zahteva, da ima vsaka majhna skupina vsaj dve možni vrednosti. Pri 4,7 milijona svetov je izračunljivih 0. Prva različica jih je imela 2.841. Primeri iz pregleda in primer ChatGPT so preverjeni posebej. Isti test preveri JSON (API) in izvoz Markdown. Spletni pogled izpiše ista polja kot JSON.

## Kaj ostane mogoče (znane omejitve)

- **Prehodi med zaporednimi poročili.** Ko vrednost preskoči korak ali stopnjo (»5+« → »10+«, »< 5« → »5+«, stopnja 0 → 1), skrbnik ve, da se je med poročiloma vsaj en udeleženec premaknil. Če ve, kdo je kdaj začel, lahko prehod včasih pripiše osebi. To odpravi samo redkejše osveževanje.
- **»Vsaj dve možnosti« ni prag 5.** Skrita vrednost je lahko zožena, na primer na 0 ali 1, ni pa natančna.
- **Izčrpno preverjeno je samo do 9 na obliko.** Večje vrednosti varuje ista preverba (pravilo 5). Enkratni preizkus do 14 na obliko je opisan v PR-ju.
- **Natančna števila v paketih.** `shownPre`, `shownPaired`, `byForm.n`, `allSkip`, štetja pomoči in kandidati po konceptu so natančni, a samo znotraj zaprtih paketov po 5 in se spremenijo le s celim paketom (pregledi #1123, #1188). Preverba jih upošteva kot velikosti paketov.
- **Dodatno znanje.** Če skrbnik ve več, kot je zgoraj naštetega (npr. da je določen učenec gotovo končal), lahko sklepa več.
- Drugi deli poročila (skeniranje, ankete, deli aplikacije) imajo svoja pravila praga in niso del te preverbe.
