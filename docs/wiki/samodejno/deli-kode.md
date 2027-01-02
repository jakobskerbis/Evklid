# Deli kode in lastniki

> Samodejno ustvarjeno z `node scripts/wiki.mjs` (2027-01-02, izhodiščni commit 67cb132d59); vir: mape `server/`, `public/`, lastniki iz [Koordinacije](../../koordinacija.md) §3. Ne urejaj ročno. Nazaj na [Domov](../Domov.md).

Kje je kaj in koga vprašati. Brez lastnika = pravila za skupne datoteke. Vsaka datoteka posebej: [Zemljevid kode](../../zemljevid-kode.md); razlaga: [Zgradba](../Zgradba.md).

## server/

| Del | Datotek | Vrstic | Glavna datoteka | Lastnik |
|---|---:|---:|---|---|
| `server/accounts/` | 37 | 10337 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/server/accounts/index.js) Starševski računi, soglasja, naročnine (Stripe), priporočila in tedenska poročila (Resend). | – |
| `server/ (vrh mape)` | 16 | 10522 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/server/index.js) Prvi uvoz: prestar Node ustavi zagon z jasnim sporočilom (REV-SRV-004, server/proces/razlicica-node.js). | Prevzemi kalkulator; Naredi zvezek, ki bere in riše natančno; Naredi skener zanesljiv; Dvigni kakovost AI-inštruktorja na 8,8; profil A, preverjanje (potrdi) |
| `server/igre/` | 7 | 2030 | [leagues.js](https://github.com/jakobskerbis/Evklid/blob/main/server/igre/leagues.js) Tedenske lige in razredne/prijateljske lestvice. | – |
| `server/instruktor/` | 29 | 5640 | [claude.js](https://github.com/jakobskerbis/Evklid/blob/main/server/instruktor/claude.js) Klic Claude API (pretakanje), izbira modela, strošek, preizkusni način. | – |
| `server/izpiti/` | 15 | 6846 | [exam-data.js](https://github.com/jakobskerbis/Evklid/blob/main/server/izpiti/exam-data.js) Priprave na izpite po državah (podatki). Izpiti po regijah so v exam-data-si.js (NPZ, matura), | – |
| `server/jedro/` | 24 | 3560 | [vidnost.js](https://github.com/jakobskerbis/Evklid/blob/main/server/jedro/vidnost.js) Vidnost v iskalnikih in pri pomočnikih AI (j 2026-11-10): Google AI je evklid.app zamenjal s tujimi projekti | Prevedi cel Evklid v angleščino; kdor spremeni slovensko lekcijo, posodobi tudi njen prevod |
| `server/mobile/` | 12 | 1570 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/server/mobile/index.js) Strežniški del mobilne aplikacije (mobile/): prijava brez piškotkov, prijava z Apple, | – |
| `server/napredek/` | 6 | 2610 | [progress.js](https://github.com/jakobskerbis/Evklid/blob/main/server/napredek/progress.js) Napredovanje: prilagodljiva težavnost, obvladanje tem, odklepanje sklopov, | – |
| `server/orodja/` | 11 | 3740 | [ustno.js](https://github.com/jakobskerbis/Evklid/blob/main/server/orodja/ustno.js) Ustno spraševanje (»Vprašaj me«, korak 1 predloga; j potrdil 10. 11. 2026 z vsemi priporočili). | – |
| `server/pilot/` | 12 | 4188 | [pilot-naloge.js](https://github.com/jakobskerbis/Evklid/blob/main/server/pilot/pilot-naloge.js) Naloge za člane pilota (j 2026-11-06): »Pomagaj izboljšati Evklid« v zavihku Jaz. | – |
| `server/placila/` | 9 | 2104 | [odstop.js](https://github.com/jakobskerbis/Evklid/blob/main/server/placila/odstop.js) Funkcija za odstop od pogodbe (ZVPot-1A, nov 138.a člen; Direktiva (EU) 2023/2673, člen 11a Direktive 2011/83/EU). | – |
| `server/poraba/` | 8 | 1812 | [usage.js](https://github.com/jakobskerbis/Evklid/blob/main/server/poraba/usage.js) Poraba AI: beleženje žetonov in stroška, dnevne omejitve, mesečni proračun. | – |
| `server/practice/` | 64 | 93633 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/server/practice/index.js) Register generatorjev in ustvarjanje nalog. | Prevzemi kalkulator |
| `server/preverjanje/` | 38 | 11790 | [sodba-cas.js](https://github.com/jakobskerbis/Evklid/blob/main/server/preverjanje/sodba-cas.js) Sodba učenčevega koraka s SymPy (naročilo j, 6. 12. 2026: »čim več matematičnih sodb naj temelji na neodvisnem, | – |
| `server/prevodi/` | 11 | 1276 | [pretvornik.js](https://github.com/jakobskerbis/Evklid/blob/main/server/prevodi/pretvornik.js) Prevod besedil v izvorni kodi JS (naročilo j, 30. 12. 2026: »Naj bo prevod vsega v angleščino prioriteta«). | Prevedi cel Evklid v angleščino; kdor spremeni slovensko lekcijo, posodobi tudi njen prevod |
| `server/priprava/` | 12 | 3375 | [poti.js](https://github.com/jakobskerbis/Evklid/blob/main/server/priprava/poti.js) Poti priprave na test iz zapiskov (docs/priprava.md, PR 2a): seznam, nova, ena, sprememba in izbris priprave ter | – |
| `server/proces/` | 3 | 161 | [opravila.js](https://github.com/jakobskerbis/Evklid/blob/main/server/proces/opravila.js) Opravila strežnika, ki morajo končati pred zaustavitvijo (REV-SRV-001; server/jedro/zaustavitev.js). | – |
| `server/varnost/` | 8 | 2382 | [kopije.js](https://github.com/jakobskerbis/Evklid/blob/main/server/varnost/kopije.js) Dnevne varnostne kopije baze in obnova iz kopije (docs/objava.md → »Varnostna kopija«). | – |
| `server/vsebina/` | 23 | 61567 | [university-extra.js](https://github.com/jakobskerbis/Evklid/blob/main/server/vsebina/university-extra.js) Dodatne naravoslovne fakultete in strokovni predmeti. | Prevedi cel Evklid v angleščino; kdor spremeni slovensko lekcijo, posodobi tudi njen prevod |

## public/

| Del | Datotek | Vrstic | Glavna datoteka | Lastnik |
|---|---:|---:|---|---|
| `public/3d/` | 111 | 51046 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/public/3d/modeli/celice/index.js)  | – |
| `public/ (vrh mape)` | 161 | 46519 | [app.js](https://github.com/jakobskerbis/Evklid/blob/main/public/app.js) Evklid – odjemalec (brez ogrodja). | Prevzemi kalkulator |
| `public/ai-oznaka/` | 3 | 184 | [ai-oznaka.js](https://github.com/jakobskerbis/Evklid/blob/main/public/ai-oznaka/ai-oznaka.js) Oznaka »pogovarjaš se z umetno inteligenco, ne s človekom« (EU AI Act, čl. 50(1); j 18. 11. 2026). | – |
| `public/games/` | 44 | 31841 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/public/games/index.js) Razdelek IGRE: mreža pisanih ploščic (kot na portalih z igrami), filtri po področjih in vrstah, | – |
| `public/graph/` | 61 | 32303 | [math.js](https://github.com/jakobskerbis/Evklid/blob/main/public/graph/math.js) Grafični kalkulator – jedro: branje izrazov, računanje, odvodi in zapis v TeX. | Prevzemi kalkulator |
| `public/i18n/` | 3 | 5595 | [sl.js](https://github.com/jakobskerbis/Evklid/blob/main/public/i18n/sl.js) Izvirna (slovenska) besedila vmesnika. Prevodi so v public/i18n/ui/<koda>.json z istimi ključi. | vsak dodaja svoje ključe, samo v 6 živih jezikih |
| `public/mat/` | 2 | 635 | [govor.js](https://github.com/jakobskerbis/Evklid/blob/main/public/mat/govor.js) Izgovor formul za bralnike zaslona (K-11, j 26. 11. 2026: »Da, v ločenem PR«). | – |
| `public/mikroskop/` | 20 | 8801 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/public/mikroskop/preparati/index.js) Seznam preparatov mikroskopa (docs/mikroskop.md): id → datoteka in izvoz. Datoteka s senčilnikom se naloži šele ob | – |
| `public/naloga-pole/` | 2 | 242 | [klepet.js](https://github.com/jakobskerbis/Evklid/blob/main/public/naloga-pole/klepet.js) Naloga iz pretekle pole, omenjena v klepetu (j 19. 11. 2026: »naj učenec napiše številko naloge, raven in predmet in | – |
| `public/preverjanje/` | 2 | 205 | [trditev.js](https://github.com/jakobskerbis/Evklid/blob/main/public/preverjanje/trditev.js) Zapis matematične trditve, skupen vsem delom Evklida (docs/preverjanje.md, PV-01). Vsak vir (inštruktor, skener, | – |
| `public/priprava/` | 3 | 1134 | [priprava.js](https://github.com/jakobskerbis/Evklid/blob/main/public/priprava/priprava.js) Vmesnik priprave na test (docs/priprava.md, PR 7; makete potrdil j 25. 11. 2026): ena učna izkušnja od testa do | – |
| `public/scan/` | 17 | 8587 | [solvecore.js](https://github.com/jakobskerbis/Evklid/blob/main/public/scan/solvecore.js) Skeniranje nalog – reševalnik po korakih (brez AI, brez DOM; teče tudi v Node in v mobilni aplikaciji). | Naredi skener zanesljiv |
| `public/sim/` | 96 | 39923 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/public/sim/index.js) Seznam simulacij: id → [datoteka, ime izvožene funkcije]. | – |
| `public/skice-lekcij/` | 62 | 15785 | [skica.js](https://github.com/jakobskerbis/Evklid/blob/main/public/skice-lekcij/nihanje/skica.js) Interaktivne skice lekcije o dušenem in vsiljenem nihanju. Predloge (HTML in SVG) so v slike.html, slog v slog.css. | – |
| `public/skice/` | 46 | 3738 | [index.js](https://github.com/jakobskerbis/Evklid/blob/main/public/skice/index.js) Katera kartica lista s formulami ima skico: ključ »<list>\|<ime kartice>« (ime kot v content/formulas/*.md). | – |
| `public/ustno/` | 3 | 836 | [ustno.js](https://github.com/jakobskerbis/Evklid/blob/main/public/ustno/ustno.js) Ustno spraševanje »Vprašaj me« (server/orodja/ustno-api.js). Naloži se šele ob odprtju (ni del prvega odprtja). | – |
| `public/zapiski/` | 3 | 814 | [zapiski.js](https://github.com/jakobskerbis/Evklid/blob/main/public/zapiski/zapiski.js) »Moji zapiski« (korak 1): do 5 fotografij ali prilepljeno besedilo → učenec preveri prepis → snov z učne poti | – |
| `public/zvezek/` | 47 | 16176 | [stran.js](https://github.com/jakobskerbis/Evklid/blob/main/public/zvezek/stran.js) Zvezek: risalni pogon (strani, poteze, povečava in premik, pisalo in prst, radirka, »zadrži za ravno«, ravnilo, | Naredi zvezek, ki bere in riše natančno |
