# Paket za ponovni pregled (ChatGPT), 10. 12. 2026

Nit »Dvigni celoten Evklid na 9,5« (I-76). Vse vrstice registra s statusom PRIPRAVLJENO na `main` `ed1158c0`: 68 vrstic (P1 8, P2 29, P3 31). Vsi PR popravkov so združeni. Za P1 je 10. 12. narejen še nadzorovan preizkus v živo (glej komentar vrstice v registru, posnetki v mapi projekta `zivi-preizkus-i05`).

Prosimo ChatGPT, naj za vsako vrstico potrdi ali zavrne popravek na `ed1158c0` (statično + test z oznako). Vrstice brez testa z oznako ali brez PR (13: AUDIT-047, AUDIT-052, AUDIT-120, AUDIT-122, AUDIT-157, AUDIT-174, AUDIT-111, AUDIT-115, AUDIT-123, AUDIT-124, AUDIT-125, AUDIT-133, AUDIT-170) potrebujejo ročni dokaz, preden se zaprejo. Status ZAKLJUČENO nastavi j (README §6).

Mera: vrstice v ponovnem pregledu, manjše je boljše, cilj 0 (merilo PRO-1).

| ID | P | Področje | PR popravka (squash) | Test z oznako na `main` |
|---|---|---|---|---|
| AUDIT-001 | P1 | Skener, preverjanje rešitev | #935 (`c1981de5`) | `test/preverjanje/racun.test.js`, `test/skener/scan-statusi.test.js` |
| AUDIT-042 | P1 | Klepet, preverjanje računa | #976 (`1a9706ca`) | `test/practice/branje-stevil-preverjanje.test.js` |
| AUDIT-058 | P1 | Inštruktor, preverjanje | #1179 (`23ef6c73`) | `test/skripte/revizija-stanje.test.js`, `test/vsebina/lesson-math.test.js` |
| AUDIT-092 | P1 | Klepet, sodba koraka | #1190 (`b7b9853d`) | `test/practice/dolgi-minus-naloga.test.js`, `test/preverjanje/sodba-koraka.test.js` |
| AUDIT-105 | P1 | Inštruktor in skener, mešana števila v nalogi | #1246 (`fb9bec8c`) | `test/practice/mesana-stevila.test.js`, `test/preverjanje/sodba-cas.test.js` |
| AUDIT-181 | P1 | Skener, vpisana naloga C(n,k), lažna potrditev | #1407 (`bdc49afa`) | `test/skener/scan-kombinatorika-cilj.test.js` |
| AUDIT-187 | P1 | Lokalni reševalnik solvecore (skener, inštruktor, kalkulator) | #1461 (`15525d78`), #1465 (`4114426a`), #1467 (`52d716b0`) | testi v #1461, #1465, #1467 |
| AUDIT-185 | P1 | Klepet, sodba kode proti odgovoru modela | #1449 (`?`) | `test/preverjanje/popravek-ob-meji.test.js` |
| AUDIT-014 | P2 | Grafični kalkulator, drsniki | #948 (`b50209ba`) | `test/kalkulator/drsnik-majhne.test.js` |
| AUDIT-031 | P2 | Kalkulator, enačbe | #968 (`f9d1e3ca`) | `test/skripte/revizija-stanje.test.js` |
| AUDIT-047 | P2 | Kalkulator, brisanje | #945 (`510a3634`), #970 (`817b67fe`) | **ni testa z oznako** |
| AUDIT-052 | P2 | Kalkulator, vnos | — | **ni testa z oznako** |
| AUDIT-061 | P2 | Inštruktor, preverjanje | #1179 (`23ef6c73`) | `test/vsebina/lesson-math.test.js` |
| AUDIT-062 | P2 | Inštruktor, preverjanje | #1179 (`23ef6c73`) | `test/vsebina/lesson-math.test.js` |
| AUDIT-063 | P2 | Inštruktor, preverjanje | #1197 (`cc80c86e`) | `test/preverjanje/live-check.test.js` |
| AUDIT-064 | P2 | Inštruktor, preverjanje | #1197 (`cc80c86e`), #1207 (`b0299b4b`) | `test/preverjanje/live-check.test.js`, `test/preverjanje/racun.test.js` |
| AUDIT-065 | P2 | Inštruktor, varnost | #1197 (`cc80c86e`) | `test/instruktor/ponarejene-oznake.test.js` |
| AUDIT-069 | P2 | Inštruktor, preverjanje | #1197 (`cc80c86e`) | `test/practice/kratki-odgovori.test.js`, `test/preverjanje/live-check.test.js` |
| AUDIT-084 | P2 | Kalkulator, vnos (skener) | #1180 (`26fa59d6`) | `test/kalkulator/predogled-vnosa.test.js`, `test/skener/scan-zapis-polja.test.js` |
| AUDIT-091 | P2 | Skener, preverjanje (s SymPy) | #1187 (`f7c15d37`), #1199 (`47de59b9`) | `test/skener/scan-funkcije.test.js`, `test/skener/scan-kombinatorika-cilj.test.js` |
| AUDIT-094 | P2 | Vadnica → inštruktor | #1184 (`fcc598be`), #1189 (`24b9c964`) | `test/instruktor/vaja-opomba.test.js`, `test/practice/pot-vadnice.test.js` |
| AUDIT-095 | P2 | Pilot, poročilo | #1188 (`1a1411ca`), #1200 (`585f33fa`) | `test/pilot/pilot-izid.test.js`, `test/pilot/pilot-tabele.test.js` |
| AUDIT-101 | P2 | Skener, preverjanje brez SymPy | #1194 (`5227f70c`), #1199 (`47de59b9`) | `test/skener/scan-funkcije.test.js`, `test/skener/scan-statusi.test.js` |
| AUDIT-102 | P2 | Kalkulator, okno »Piši« na telefonu ležeče | #1309 (`9cbbad00`) | `test/kalkulator/kalkulator-pisi.test.js`, `test/skripte/revizija-stanje.test.js` |
| AUDIT-106 | P2 | Skener, preverjanje s SymPy | #1262 (`a749cf8d`) | `test/skener/scan-statusi.test.js`, `test/skripte/revizija-stanje.test.js` |
| AUDIT-108 | P2 | Vadnica, preverjanje enot (`check.js`) | #1253 (`4939cd15`) | `test/practice/enota-izbira.test.js`, `test/preverjanje/sodbe-vadnice.test.js` |
| AUDIT-112 | P2 | Znanstveni kalkulator, premik kazalca | #1249 (`fb1b3b71`) | `test/kalkulator/brisanje-predlog.test.js`, `test/kalkulator/urejevalnik-matrika.test.js` |
| AUDIT-113 | P2 | Sodba koraka (`sodba-koraka.js`) | #1312 (`6b69c713`) | `test/preverjanje/sodba-koraka.test.js` |
| AUDIT-114 | P2 | Sodba koraka, TeX brez oklepajev | #1312 (`6b69c713`) | `test/preverjanje/sodba-koraka.test.js` |
| AUDIT-116 | P2 | Klepet, sodba koraka (`sodba-koraka.js`) | #1255 (`20825e11`) | `test/preverjanje/vmesni-racun.test.js` |
| AUDIT-120 | P2 | Opombe sodbe koraka | — | `test/preverjanje/opombe-vzorec.test.js` |
| AUDIT-122 | P2 | Popravek v odgovoru (vmesnik) | — | `test/instruktor/popravek-precrtan.test.js`, `test/napredek/pace.test.js` |
| AUDIT-137 | P2 | Učna pot, kartica Danes | #1290 (`05c6adb7`) | `test/napredek/pot-maturanta.test.js`, `test/napredek/progress.test.js` |
| AUDIT-138 | P2 | Račun, koda vabila | #1292 (`f694bbd1`) | `test/accounts/vabilo-racun.test.js` |
| AUDIT-139 | P2 | Pola na čas, nova različica | #1289 (`00dbd74a`) | `test/izpiti/pola-na-cas-osvezitev.test.js` |
| AUDIT-157 | P2 | Stroški, plačane meritve AI v GitHubu | #1356 (`7b6454e8`) | **ni testa z oznako** |
| AUDIT-174 | P2 | Kalkulator, dostopnost | — | `test/kalkulator/kalkulator-pisi.test.js` |
| AUDIT-029 | P3 | Kalkulator, kombinatorika | #966 (`6aa07117`) | `test/skripte/revizija-stanje.test.js` |
| AUDIT-039 | P3 | Kalkulator, označevanje | #973 (`0ce44a91`) | `test/kalkulator/izbira-predloge.test.js`, `test/kalkulator/urejevalnik-matrika.test.js` |
| AUDIT-056 | P3 | Grafični kalkulator, RTL | #1006 (`b654e6bc`) | `test/kalkulator/rtl-oznake-grafa.test.js` |
| AUDIT-057 | P3 | 3D graf, RTL | #1019 (`335e9279`) | `test/kalkulator/rtl-oznake-3d.test.js` |
| AUDIT-070 | P3 | Kalkulator, videz | #1309 (`9cbbad00`) | `test/kalkulator/integral-v-funkciji.test.js` |
| AUDIT-075 | P3 | Laboratorij, vodeni poskus | #1085 (`51c1c996`) | `test/laboratorij/laboratorij-vodeno.test.js` |
| AUDIT-077 | P3 | Infrastruktura, zagon | #1081 (`a9ec5077`) | `test/jedro/zaustavitev.test.js` |
| AUDIT-087 | P3 | Lekcije, preračun (lesson-math) | #1182 (`2275cc2f`) | `test/vsebina/lesson-math.test.js` |
| AUDIT-088 | P3 | Lekcije, preračun (lesson-math) | #1182 (`2275cc2f`) | `test/vsebina/lesson-math.test.js` |
| AUDIT-098 | P3 | Vnos, izris v polju (skener) | #1311 (`c894fe5e`) | `test/kalkulator/predogled-vnosa.test.js` |
| AUDIT-103 | P3 | PSE, molska masa (zaokrožitev) | #1309 (`9cbbad00`) | `test/kalkulator/pse-ioni.test.js`, `test/skripte/revizija-stanje.test.js` |
| AUDIT-104 | P3 | Znanstveni kalkulator, M(…) s koeficientom | #1309 (`9cbbad00`) | `test/kalkulator/formula-calc.test.js`, `test/skripte/revizija-stanje.test.js` |
| AUDIT-109 | P3 | Vadnica, sodbe (`check.js`) | #1253 (`4939cd15`) | `test/preverjanje/racunanje-zapis.test.js`, `test/preverjanje/sodbe-vadnice.test.js` |
| AUDIT-111 | P3 | Testi, nestabilnost | — | **ni testa z oznako** |
| AUDIT-115 | P3 | Znanstveni kalkulator, dotik in nestabilen test | — | `test/kalkulator/dotik-znaki.test.js` |
| AUDIT-123 | P3 | Preverjanje trditev v prozi | — | `test/vsebina/proza-trditve.test.js` |
| AUDIT-124 | P3 | presolve, uvodni stavek | — | `test/preverjanje/presolve-uvod.test.js` |
| AUDIT-125 | P3 | Opomba preverjenega računa, preprosto vprašanje | — | `test/preverjanje/opomba-preprosto.test.js` |
| AUDIT-133 | P3 | Skener, ceiling brez SymPy | — | `test/skener/ceiling.test.js` |
| AUDIT-140 | P3 | Inštruktor, naslov pogovora | #1291 (`34f594c6`) | `test/skener/skener-instruktor.test.js` |
| AUDIT-141 | P3 | Vsebina, rešitev limite | #1291 (`34f594c6`) | `test/practice/generators.test.js` |
| AUDIT-142 | P3 | Vaja, ponovitev zgleda | #1290 (`05c6adb7`) | `test/napredek/progress.test.js`, `test/practice/generators.test.js` |
| AUDIT-143 | P3 | Pilot, član samo prek seznama | #1292 (`f694bbd1`) | `test/pilot/pilot-seznam-clan.test.js` |
| AUDIT-146 | P3 | Testi, nestabilen preizkus potrditve | #1299 (`5fa2b559`) | `test/practice/potrditev-po-nalogi.test.js` |
| AUDIT-147 | P3 | Testi, laboratorij Ohm | #1300 (`f4706f64`) | `test/laboratorij/laboratorij-racun.test.js` |
| AUDIT-149 | P3 | Kalkulator, log10, log2 in vejica | #1309 (`9cbbad00`) | `test/kalkulator/argumenti.test.js` |
| AUDIT-150 | P3 | Testi, klepet zgodovina | #1296 (`c2994d3b`) | `test/instruktor/klepet-zgodovina.test.js` |
| AUDIT-151 | P3 | Testi, 3D WebGL | #1301 (`7cbbef15`) | `test/3d/3d-webgl.test.js` |
| AUDIT-152 | P3 | Testi, K-10 datum po UTC | #1302 (`8acb391a`) | `test/pomocniki/lazna-ura-pomoc.mjs`, `test/priprava/k10-nabor.test.js` |
| AUDIT-153 | P3 | Testi, skice okna | #1310 (`2596c192`) | `test/kalkulator/formule-ponovni-poskus.test.js`, `test/kalkulator/kalkulator-hitrost.test.js` |
| AUDIT-170 | P3 | CI, nestabilen test (kalkulator) | — | `test/preverjanje/live-check.test.js` |
