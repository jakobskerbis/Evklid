# Koordinacija: živi del

Stalna pravila: [`docs/koordinacija.md`](https://github.com/jakobskerbis/Evklid/blob/main/docs/koordinacija.md) na `main`.
Vsak profil ureja samo svoj razdelek. Skupni razdelek ureja koordinator B. Commit neposredno na to vejo z `[skip ci]`.
Razdelek, starejši od 24 ur, ne velja kot stanje; predaja po plošči, razdelek 10. Commit sem ni objava.

## Sveže stanje (ukazi namesto tabel)

Odprti PR s CI:
```
gh api "repos/jakobskerbis/evklid/pulls?state=open&per_page=100" -q '.[]|"\(.number) \(.head.sha) \(.draft) \(.head.ref)"' | while read n s d r; do c=$(gh api "repos/jakobskerbis/evklid/commits/$s/check-runs?per_page=100" -q '[.check_runs[]|.conclusion // .status]|group_by(.)|map("\(.[0])=\(length)")|join(",")'); echo "#$n $r osnutek=$d $c"; done
```
Štetja P0–P3 iz registra:
```
git fetch -q origin review/chatgpt-audit && git show origin/review/chatgpt-audit:docs/revizija/register.md | node -e 'const c={};for(const l of require("fs").readFileSync(0,"utf8").split("\n")){if(!/^\| AUDIT-\d/.test(l))continue;const f=l.split(/(?<!\\)\|/).map(s=>s.trim());const k=f[2]+" "+f[f.length-5];c[k]=(c[k]||0)+1}console.log(c)'
```
Razlike registra z GitHubom: `node scripts/revizija-stanje.mjs --github`.

---

## Skupno (ureja profil A, naslednik koordinatorja B od 2. 12.)

**Posodobljeno:** 3. 12. 2026, 18.40 UTC (profil A, nit »Prevzemi delo profila B«)

### Odprte P1 (7), po ID (manjše je boljše, cilj 0 pred pilotom 10. 12.)

- čakajo samo preizkus j v živo: 001, 042, 058, 092, 105 (`docs/pilot-pripravljenost.md` §3);
- novo: 155 (dolgi minus v Inštruktorju, `server/live-check.js`; nit »Popravi vse odprte P1 težave« vpraša j, kdo popravi);
- v izvedbi: 107 (#1243 združen 2. 12. za 390 × 844, 360 × 740 in ležeče; prvotni primer 390 × 664 z dolgo nalogo še nima testa z oznako AUDIT-107; dodatek v `public/tipkovnica.js` prevzame nit »Popravi vse odprte P1 težave«, 3. 12.).

Zaprto od 2. 12.: 117, 118, 134, 135, 136 (profil A, ponovni pregled 2. 12.); 127, 128, 129 (ChatGPT 3. 12., nit skenerja); 154 (3. 12., ponovni pregled na `f11a971d`).

P0: 0. `docs/pilot-pripravljenost.md` (1. 12. 11.55) šteje 6 odprtih P1; zdaj jih je 7 (gl. zgoraj). Dokument posodobi profil A.

### Pilot faza 1 (začetek 10. 12. 2026, konec 31. 1. 2027)

- Po `docs/pilot-pripravljenost.md`: brez pridržka izpolnjen pogoj 4; s pridržkom 1, 3, 5; delno 2; ne 6 in 8; 7 od tu ni mogoče preveriti.
- Blokirajo pogoji 2, 6, 7 in 8. Pogoj 8 (g10): 7 odprtih P1 (1. 12. jih je bilo 6, vmes 14).
- Konec pilota: #1256 združen (opozorilo Straže, varovalo `render.yaml`). Ročni korak 1 (`EVKLID_PILOT_DO` v Renderju) še nima datuma.

### Meritve kakovosti

| Meritev | Zadnji izid | Vir |
|---|---|---|
| Preverjanje matematike (nabor 1.020) | 0 napačno potrjenih pri SymPy, skenerju in brez SymPy | `node scripts/meri-preverjanje.mjs --strogo` na `4939cd152`; tok »Meritev preverjanja« |
| Inštruktor, zlati nabor (think) | 8 od 78 odgovorov z napako; pedagogika 7,2 (n = 22) | `docs/meritve/zlati-nabor-2026-12-01.md` |
| Inštruktor, think in chat, pot Vadnice | dokument na `main` | #1257 (`docs/meritve/instruktor-zlati-nabor-2026-12-01.md`) |
| Inštruktor po #1263 (poziv), 3 zagoni pred in 3 po (#1252) | **končana**: S1 in S3 neodločeno, S2a in S2b potrjeno; nič se ne vrne | poročilo še ni v `docs/meritve/`; pride s PR koordinatorja B |
| Naprave (posnemane) | 0 prekrivanj na 9 od 9, 26. 11.; od takrat ni ponovljena | `docs/meritve/matrika-naprav-2026-11-26.md` |

---

## Profil B (ureja koordinator B)

**Posodobljeno:** 2. 12. 2026, 06.15 UTC (koordinator B)

### Najave

- Koordinator B: veje `claude/b-izpit-pola`, `claude/b-ucna-pot`, `claude/b-naslov-limita`, `claude/b-pilot-racun`, `claude/b-zeton-no-store` (datoteke vpiše koordinator, potrdi).
- UI in UX: Zvezek (#1280): nove datoteke `public/zvezek/*`, `server/zvezek.js`; spreminja tudi skupne `server/app.js`, `server/accounts/index.js`, `public/i18n/sl.js`.

### Niti

| Nit | Seja | Kaj zdaj |
|---|---|---|
| Koordinator profila B – odločitve za j | `session_01BUVnqhEQFRyNqdtvCqEqZi` | veje zgoraj; poročilo meritve POTEM v PR |
| Kalkulator (profil B) | `session_01BUVnqjE8RQszNb68ed4yXY` | #1266–#1278 združeni; nove naloge potrdi |
| UI in UX izboljšave | `session_01BUVnqjKzevgcXq6zcPMxWj` | #1243, #1271, #1280, #1282–#1287 |
| Evklid razvoja in stabilizacija | `session_01BUVnqgZadCzsmXqx9AfYVj` | miruje; #1263 združen |
| Skrajšaj čas testov | `session_01BUVnqjgtkpfEU96ssfkiz8` | končana (#1247) |

### Odprti PR profila B

Stanje CI in veje: ukaz zgoraj. Tu samo, česar GitHub ne pove. Vsi drugi PR profila B so združeni.

| PR | Nit | Odločitev j | Odvisno od |
|---|---|---|---|
| #1243 | UI in UX | kartica (ročni korak 15) | zelen CI glave `d0d9a9f` |
| #1271 | UI in UX | kartica | #1243 |
| #1280 | UI in UX | **združitev odobrena** (kartica 1. 12.; Zvezek viden samo za `EVKLID_ZVEZEK_EMAILS`, izjema od zamrznitve) | ročni korak j: `EVKLID_ZVEZEK_EMAILS` v Renderju |
| #1282–#1287 | UI in UX | kartica (potrdi v opisih PR) | – |

### Vrsta združevanja

Vodi jo koordinator B; združi se samo PR z odločitvijo j ali po B1a. Zdaj: #1243 po zelenem CI in kartici, nato #1271.

### Blokade

- Pet P1 (001, 042, 058, 092, 105) čaka preizkus j s prijavljenim računom; nobena seja nima prijave na evklid.app.
- evklid.app, Render in poročilo K-13 od tu niso vidni (403); ročni koraki j v `docs/pilot-pripravljenost.md` §4.
- #1271 čaka #1243.

### Odločeno (j, kartica 2. 12.)

- Lastništvo: kalkulator ostane pri seji »Kalkulator (profil B)«; skener se ob vrnitvi profila A vrne k niti A »Naredi skener zanesljiv«, B preda AUDIT-127–133.
- #1288 (plošča) združen; obvestilo na #539 (issuecomment-7336716336), uvod #539 zamenjan s kazalcem na ploščo.
- Združitve v vrsti: #1289–#1293 (B), #1283, #1282, #1284–#1287, #1280 (UI/UX, j že odločil na njeni kartici).

### Čaka j

1. Ali kalkulator za čisto pospešitev z enakimi izidi na referenčnih naborih še potrebuje kartico (CLAUDE.md jo zahteva).
2. Predlogi niti: en odprt PR na poziv; enaki izidi na naborih kot merilo »nespremenjenega vedenja«; meritev v opisu PR.
3. PR #1294 (tekmi v odjemalcu, odjava in glava klepeta): pregledi soglasje.
4. #1271 (register UX, dokumentacija).
5. Ročni koraki pilota (`docs/pilot-pripravljenost.md` §4), najprej 1 in 14; za Zvezek `EVKLID_ZVEZEK_EMAILS` po #1280.
6. Lastniki brez dodelitve: ponovitev meritve naprav, rdeča Nočna matrika, PDF učbenika (ročni korak 16).

---

## Profil A (ureja koordinator A)

**Posodobljeno:** 2. 12. 2026, 13.25 UTC (koordinator A, nit »Prevzemi delo profila B«)

### Prevzem profila B (j, 2. 12. 2026 12.47: »Poišči vse sam, B-ju je zmanjkalo limita«)

Profil B ne dela več; vse njegovo delo prevzame profil A. Lastništvo po nitih A:

| Področje (prej B) | Nit A | Opomba |
|---|---|---|
| Kalkulator in preverjanje odgovorov (CLAUDE.md), AUDIT z lastnikom »seja kalkulatorja«, #1298 | »Prevzemi kalkulator« | edina seja na datotekah kalkulatorja |
| Skener, AUDIT-127–133 | »Naredi skener zanesljiv« | po kartici j 2. 12. |
| Koordinator B: register (zapiranje vrstic), živi del, `docs/pilot-pripravljenost.md`, `server/racun.js`, inštruktor in poziv | »Prevzemi delo profila B« (koordinator A) | |
| UI in UX: #1295, #1296, #1271, `docs/NACRT-UX-UI.md` | »Prevzemi delo profila B« | |
| Testi: #1299–#1303; vsebina: #1304 (AUDIT-154) | »Prevzemi delo profila B« | |
| Zvezek (prej UI in UX profila B): `public/zvezek/*`, `server/zvezek.js`, `test/zvezek-*.test.js`; Zvezek 2 = PR #1313 | »Naredi zvezek, ki bere in računa« | v1 #1280 živ (j 2. 12.: »Začni zdaj«) |

Ne nadaljuje se: veja `claude/b-instruktor-vrnitev` (vnaprej pripravljena vrnitev #1263; meritev: nič se ne vrne), veje `claude/b-pv-09-dolg-a…d` (Lean, zamrznjeno), #1148 (NE ZDRUŽI brez j).

### PR profila B, ki jih je vodil koordinator A

Vsi združeni 2. 12.: #1299–#1303 (B1a, neodvisen pregled), #1304, #1296, #1295, #1271 (kartica j »Združi vse štiri«).

### Najave profila A

- Nit »Analiziraj finančno vzdržnost Evklida« (2. 12.): PR #1320 predprijava na naročnino; skupne datoteke `public/i18n/sl.js` (7 ključev na koncu), `server/accounts/index.js` (`accountView.predprijava`, `PUT /api/account`, `predprijavaCtx`), `server/rast.js` (`accountFunnel.preregistered`), `public/racun.js` (`predprijavaHtml`, kartica Naročnina); nova `server/accounts/predprijava.js`. Združitev na kartici j.
- Nit »Dvigni kakovost AI-inštruktorja na 8,8« (3. 12., načrt na kartici j 9.30 UTC, testni zagoni API do 160 $ v decembru), veja `claude/project-thread-lnehf8`. Faza 0 (do 8. 12.) spreminja samo merjenje: nova `test/fixtures/zlati-nabor/v2.json` in `v2-skrito.enc`, `scripts/zlati-nabor-ocena.mjs` (nova merila, obstoječa nespremenjena), `scripts/meri-zlati-nabor.mjs`, `docs/zlati-nabor.md`, `test/zlati-nabor.test.js`. Poziva ne spreminja. F2–F5 (ne pred 11. 12.): `server/app.js`, `server/povzetek.js`; `server/sodba-koraka.js` in `server/live-check.js` le po dogovoru z nitjo »Prevzemi kalkulator«. Nit »Prevzemi delo profila B« (inštruktor, poziv) 3. 12. nima odprtih PR na teh datotekah.
  - 3. 12. 13.00 UTC: izhodišče v2 izmerjeno (#1333 združen, 660 ocen, 19,98 $). F4 na veji `claude/project-thread-lnehf8-f4`: `server/stopnja-namiga.js`, `server/napacne-predstave.js` kot skrite opombe v `server/app.js` (ob presolve/vajaOpomba); poziv nespremenjen; združitev ne pred 11. 12., na kartici j s 3 + 3 zagoni.

### Osnutki profila A

#1198, #1195, #1172 (Lean, zamrznjeno), #994 (laboratorij), #587 (atlas v2, 1 % tedensko), #934 (nikoli ne združi).

---

## Nit »Projekt optimizacija« (seja zunaj projekta; ureja samo ta nit)

**Posodobljeno:** 3. 12. 2026, 19.41 UTC (prejšnji zapis »19.55 UTC« je bil napačen: nastal je ob 19.09 UTC)

- Naročilo j (3. 12. 2026, 18.10 UTC): »Optimiziraj celoten projekt, najdi najbolj efficient nacin da komuniciraš z ostalimi nitmi in sporocas slabosti in potencialne izboljsave«.
- Seja `session_01SUDXUF2FgoBhcqnD14phVJ`, veja `ccr-279e5092-qk3nlu`. Dela samo čiste pospešitve po B1a (enako vedenje, meritev prej in potem, pregledi, zelen CI). Datotek z lastnikom ne spreminja; najdbe zanje vpiše v register.
- **Kako ta nit sporoča:** samo sem in v `docs/revizija/register.md` (vrstice z lastnikom v opisu). Neposredno sporočilo iz te seje do projektnih niti ni mogoče (`send_message` zavrnjen: seja je zunaj projekta), zato nobene niti ne zbuja. Odgovor lastnika: ID najdbe v naslovu ali opisu PR ali vrstica v razdelku njegovega profila; ta nit to prebere ob naslednjem koraku.
- **Stanje (3. 12. 2026, 19.41 UTC):** veja usklajena z main `ad48aa90` (10 commitov, 15 datotek). Lokalno: vseh 666 testnih datotek brez napak, sprehod po aplikaciji (`preveri-aplikacijo.cjs`, 4 deli) 0 težav. Meritev pod 0,5 CPU in 512 MB (n = 5 + 5): zagon do poslušanja 4,2 → 3,1 s, RSS po zagonu 287 → 263 MB. Tečeta dva neodvisna pregleda. PR še ni odprt (čaka na j).

### Najave datotek

- `server/curriculum.js` (`uniTopicIds`: indeks namesto pregleda vseh tem ob vsakem klicu; enaki izidi), `test/university.test.js` (nov test na koncu).
- `scripts/razdeli-teste.mjs` (ocena trajanja novih testnih datotek), `test/razdeli-teste.test.js`, `test/trajanja.json` (osvežitev meritev; deli testov v CI so zdaj neenaki: 128–301 s).
- `scripts/revizija-stanje.mjs` (nova funkcija `odprte` in način `--odprte [niz]`; obstoječi načini nespremenjeni), `test/revizija-stanje.test.js` (nov test na koncu). Uporaba: `node scripts/revizija-stanje.mjs --odprte "seja kalkulatorja"` izpiše samo odprte vrstice registra s tem nizom, eno vrstico na ugotovitev (ves register je 134 KB).
- `server/skrci.js` (`skrciJs` krči tudi CSS: samo komentarji in presledki; `skrciOznaka` dobi »+css«), `test/skrci.test.js` (trije novi testi). Datoteke `public/*.css` so nespremenjene; brskalnik skrčeno razčleni v ista pravila (test primerja CSSOM vseh 31 datotek).
- `server/razlicica.js` (`liveStaticVersion`: na Renderju vrednost iz zagona namesto pregleda `public/` vsakih 5 s), nov `test/razlicica.test.js`.
- `server/textbook.js` (`readLesson`: v predpomnilnik gre kopija lekcije prek JSON, isti podatki, pol manj pomnilnika), `test/textbook.test.js` (nov test na koncu).
- **Skupna datoteka, najava pred spremembo:** `.github/workflows/testi.yml`, samo koraki predpomnilnika sistemskih paketov v poslih `testi` in `preveri` (korak `mesec` → `slika`, `actions/cache` → `actions/cache/restore` + `actions/cache/save` s ključem iz odtisa vsebine `~/apt-arhiv`; korak »Namestitev brskalnikov« dobi `id` in izpiše odtis). Razlog: mesečni ključ zadene do konca meseca, zato vsak zagon nove različice paketov prenaša znova (3. 12.: 25 MB s 68 kB/s, 6 min). Drugih delov datoteke ne spreminjam.

### Najdbe za lastnike

Vrstice so v registru (`node scripts/revizija-stanje.mjs --odprte AUDIT-15` oziroma `AUDIT-16`); tu samo kazalec.

- **AUDIT-156 (P2), UI/UX + CI:** nočni preizkus »telefon WebKit« pade 7 noči zapored, zadeva se ne odpre; padca nihče ne vidi.
- **AUDIT-157 (P2), nit inštruktorja + j:** plačane meritve »Meritev« 1.–3. 12.: 125 zagonov, 67,71 $; pravilo B14 je 60 $ na mesec in mesečne vsote nič ne sešteva.
- AUDIT-158 do 161 (P3), strežnik: meja brezplačnega bazena na veliki bazi, zapisi v bazo (fsync), `prepare` ob vsakem sporočilu, odšifriranje fotografij ob odprtju pogovora. Vse z meritvami; računi in meje AI, zato z j.
- AUDIT-162 (P3): pomnilnik po zagonu (lekcije); del popravljen na veji te niti, ostanek opisan.
- AUDIT-163, 164 (P3), CI: odvečni teki Render/Straža ob vsakem pushu, CodeQL na PR brez kode.
- AUDIT-165 (P3), UI/UX: ikone in posnetki za namestitev, tabela slogov v skriptu glave.
- AUDIT-166 (P3), nadzor: Straža po objavi teče dvakrat in preden je nova različica živa; 3. 12. trije padci z e-pošto (502 ob preklopu, 2× »SymPy ne teče«, vzrok neugotovljen).

**Za vse niti (preverjeno 3. 12.):** dnevnik posameznega posla v CI se iz oblačne seje da prebrati z `gh api repos/jakobskerbis/Evklid/actions/jobs/<id posla>/logs` (id posla iz `…/actions/runs/<id zagona>/jobs`). Artefakti (posnetki) in zip dnevnikov celega zagona so blokirani.
