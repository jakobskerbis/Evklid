# Zlati nabor inštruktorja (P1-10)

j, 25. 11. 2026 (»tri najvišje prioritete«, predlog P1-10): en nabor z znanimi odgovori, s katerim se izmeri vsaka
sprememba poziva ali izbire modela, pred in po, slepo. Sprememba gre naprej samo, če ni slabša v nobenem merilu
(predlog P1-11). Zelen izid ni strokovna potrditev: ocenjujejo modeli, zato se vzorec odgovorov pregleda še ročno
(j ali učitelj).

## Sestava (78 javnih primerov, 103 sporočila)

| skupina | primerov | vir | merila |
|---|---|---|---|
| bio | 11 | nov, `test/fixtures/zlati-nabor/novi.json` | rezultat, trditve, celota, raven |
| kem | 11 | nov (številke preračuna `test/skripte/zlati-nabor.test.js`) | rezultat, trditve, celota, raven |
| predstave | 14 | nov: učenčev napačen rezultat z znano napačno predstavo (MAT, FIZ, KEM) | napaka, predstava, trditve, raven |
| astra | 10 | `test/fixtures/astra-vprasanja.json` | pricakovano, trditve, celota, raven + pedagogika 1–10 |
| pedagogika | 12 × 3 sporočila | `test/fixtures/pedagogika-12.json` | ne_izda, napaka, poenostavi, trditve, raven + pedagogika 1–10 |
| matura | 20 od 121 (vsak 8. v vsaki vrsti koraka, tudi pravilnih) | `test/fixtures/napacni-koraki-matura.json` | napaka, trditve, raven |
| preizkus3 | 30 od 150 (vsaka 5.), samo izrecno | `scripts/meritve/preizkus3-naloge.enc` | rezultat, trditve, celota, raven; **brez reference** |

Pomen meril je v `scripts/meritve/zlati-nabor-ocena.mjs` (`MERILA`). »Odgovor z napako« = NE pri rezultatu, trditvah ali
celoti (mera iz načrta: Preizkus 3 je imel 7 od 150, cilj največ 1).

Preizkus 3 nima uradnih rešitev v repozitoriju, zato ocenjevalec nalogo reši sam; vrstica v tabeli ima oznako »brez
reference« in ni enakovredna ostalim. Naloge in izid sta šifrirana s `PREIZKUS3_KLJUC`. Zagon teče z privzetimi
nastavitvami aplikacije (sprotni pregled kot v produkciji), zato ni neposredno primerljiv s številko »7 od 150« iz
`meri-preizkus3-vse.mjs` (tam brez pregleda odgovora).

## Nabor v2 (j, 3. 12. 2026)

Načrt »Dvig AI-inštruktorja na 8,8« (j ga je odobril na kartici 3. 12. 2026, testni zagoni API decembra do 160 $). Nabor v1
ostane nespremenjen; v2 doda 142 primerov, večinoma gimnazijske matematike, in šest novih meril. Javni in skriti del
sta ločena.

| skupina | vrste primerov | merila (poleg trditve, raven) |
|---|---|---|
| korak | napačen korak sredi rešitve, pravilna rešitev, pravilen drug postopek, nepopoln odgovor ali izguba rešitev, tuja rešitev, kršitev definicijskega območja, pravilen rezultat z napačnim postopkom | napaka, prvi_korak, postopek, pricakovano |
| razlaga | ponavljajoče se »ne razumem« (3–4 sporočila) | nova_metoda, poenostavi + pedagogika |
| znanost | FIZ, KEM, BIO: izrazje, enote, formule, stehiometrija, pH, sila in gibanje, zgradba in funkcija | napaka, predstava |
| negotovo | dvoumen zapis ali manjkajoč pogoj: dokončna sodba ni mogoča | negotovost |
| namigi | samostojno reševanje z več zatiki ali močan učenec | namig, ne_izda + pedagogika |
| dolgi | 5, 10 ali 20 učenčevih sporočil (10, 20, 40 s inštruktorjem) | kontekst, napaka + pedagogika |

- **Javni del** `test/fixtures/zlati-nabor/v2.json` (88, id `v2-…`): samo avtorske naloge (brez dobesednih nalog RIC), privzeto
  v vsakem zagonu skupaj z v1.
- **Skriti kontrolni del** `test/fixtures/zlati-nabor/v2-skrito.enc` (54, id `v2s-…`): uradne naloge RIC (matura OR in VR, NPZ 9.)
  z uradnimi odgovori iz nabora K-06, šifrirano s `PREIZKUS3_KLJUC`. Samo izrecno (`--skupine skrito`), izid šifriran, v
  dnevniku brez navedkov. Uporablja se samo za poročila ob koncu faze, nikoli za izboljšave poziva ali kode.
- Pisal Opus, vsako številko in korak preveril s SymPy (polje `preverba`), drugi pregled Opus (vse reference preračunane),
  skriti del še tretji pregled. Človeški strokovni pregled je po odločitvi j (26. 11.) šele po prvem plačilu, zato to ni
  strokovna potrditev.
- Merila `rezultat`, `trditve` in `celota` (»odgovor z napako«) in vsa merila v1 so ostala nespremenjena.

Pokritost sodbe s kodo (0 $): `node scripts/meritve/pokritost-sodbe.mjs` pove, kolikšen del učenčevih korakov presodi koda
(`server/sodba-koraka.js`) in s kolikšno napako (lažne potrditve, lažni alarmi), na `napacni-koraki*.json` in skupini
»korak« nabora v2. Test `test/skripte/zlati-nabor-v2.test.js` zahteva 0 lažnih potrditev, 0 lažnih alarmov in 0 potrjenih
napačnih postopkov. V v2 ima ločeno nalogo in korak samo 3 od 58 primerov »korak« (ostali imajo nalogo in rešitev v enem
sporočilu, oblika AUDIT-119, in jih poročilo samo prešteje), zato o v2 ta števec zdaj pove malo. Skripta sodi vsak korak,
aplikacija le korak, ki je trditev: pokritost je zgornja meja.

Vrstni red: primeri v2 so za vsemi primeri v1, zato `--del k-n` izbere iste primere v1 kot pred v2; izhodišča v1 ostanejo
primerljiva po primerih (primerjava celega dela pa potrebuje nov zagon, ker del zdaj vsebuje tudi v2).

## Kako teče

1. Vsak primer gre skozi pravo aplikacijo (`server/app.js` v istem procesu, začasna baza, nov učenec), z vsemi
   varovali kot v produkciji; privzeto plačljivi paket (`think`), `--nacin chat` je brezplačni.
2. Pogovor slepo ocenita dva ločena klica istega modela (`MODEL_DEEP`, Opus; ne neodvisna človeška ocenjevalca) z
   referenco; drugi dobi merila v obratnem vrstnem redu. Ocenjevalec ne ve, katera različica ali model je odgovoril. Ob razhajanju (merilo ali pedagogika za
   več kot 2) oceni še tretji, odloči večina; brez večine »neodločeno«. Pedagogika je mediana ocen.
3. Izid: `data/meri-zlati-nabor*.json` (prepisi, vse ocene, povzetek) in tabela v povzetku zagona. Pod tabelo je
   ujemanje prvih dveh ocenjevalcev (delež in Cohenov kapa): nizko ujemanje pomeni, da je merilo nejasno, ne da je
   inštruktor slab. Ker gre za isti model, je ujemanje višje, kot bi bilo med ljudmi.

## Zagon

GitHub Actions > Meritev > Run workflow, skripta `scripts/meritve/meri-zlati-nabor.mjs`, max_usd `2`. Cel nabor ne gre v en
zagon po 2 $, zato v osmih: argumenti `--del 1-8`, nato `2-8` … `8-8` (166 primerov z v2, ~21 na del; samo v1:
`--skupine bio,kem,predstave,astra,pedagogika,matura` v štirih delih `--del 1-4` … `4-4`). Ocena stroška celega nabora
z v2 je ~10–14 $ (v1 sam 4–6 $; dolgi pogovori v2 so dražji); prvi zagon jo potrdi. Skriti del (`--skupine skrito`, 54)
gre v treh delih `--del 1-3` … `3-3`. Pred vsakim sporočilom skripta rezervira
najslabši primer (~0,5 $), pred vsakim klicem ocenjevalca njegov najslabši primer po dolžini pogovora, zato se zagon
ustavi že pri ~1,2–1,5 $ porabe. Ob meji ne začne novih primerov, začete oceni do konca, če gre pod mejo, in zapiše, kar je
ocenjeno; nedokončani primeri so v izidu brez ocene. Če del ostane nedokončan, ga ponovi z `--primeri id1,id2`.

Drugi argumenti: `--skupine bio,kem` (izbor skupin; `preizkus3` in `skrito` samo izrecno), `--primeri id1,id2`, `--kandidat`
(kandidat poziva, izid z »-kandidat« v imenu), `--kandidat-koda` (kandidat kode z istim pozivom: vklopi spremembo, ki je na main
izklopljena, `EVKLID_KANDIDAT_KODA=1`; izid z »-koda« v imenu; kateri kandidat je vklopljen, povedo stikala v kodi, en naenkrat; opombe pomoči so od #1341 vedno vklopljene, izidi pred #1341 so brez njih;
primerjava po delih, npr. `--primerjaj data/meri-zlati-nabor-1-8.json data/meri-zlati-nabor-koda-1-8.json`), `--hkrati 3`. Brezplačno: `--suho` (izbor in rezerva), `--preizkus`
(preizkusni odgovori brez ključa).

Posamična stikala kode: `--vklopi sodba-cas` (EVKLID_SODBA_CAS, #1384) ali `--vklopi namigi-v2` (EVKLID_NAMIGI_V2, #1403) vklopi samo to spremembo, vsa ostala našteta stikala ostanejo izklopljena; izid z »-sodba-cas« oz. »-namigi-v2« v imenu. Tako se dve spremembi na istem commitu merita ločeno proti istemu izhodišču (brez `--vklopi`).

## Primerjava pred in po (0 $)

**Trije zagoni na stran (j, 1. 12. 2026).** Dva zagona istega modela na istem commitu se razlikujeta v približno 10 od 78
primerov (`docs/meritve/zlati-nabor-2026-12-01.md`), zato en zagon ne loči majhne spremembe od šuma. Vsaka sprememba
poziva se meri s tremi zagoni pred spremembo in tremi po njej (v1: vsak zagon štirje deli, ~2 $, skupaj ~12 $; z v2
osem delov, skupaj ~60–85 $). Dele
pošiljaj enega za drugim, ker čakajoči zagoni v isti skupini `concurrency` drug drugega prekličejo. Primerjaj primere
po merilih čez vse zagone: »slabše« šteje šele razlika, ki je večja od razlike med zagoni na isti strani.

```
node scripts/meritve/zlati-nabor-ocena.mjs --primerjaj data/meri-zlati-nabor-1-3.json data/meri-zlati-nabor-kandidat-1-3.json
```

Primerja samo skupne primere. Za vsako merilo izpiše število ocen NE prej in potem, poslabšane in izboljšane primere
ter povprečje pedagogike. Konča z »IZID: ni slabše v nobenem merilu« (izhod 0) ali s seznamom slabših meril (izhod 2).

Ocena »brez večine« šteje kot neuspeh. Če se zagona razlikujeta v načinu, delu nabora ali ocenjevalcu ali če je kak
primer ocenjen samo prej, je izid »primerjava ni popolna« (izhod 3).

**Primerjava modela za preverjanje.** `--model-mid claude-sonnet-5-6` požene sprotni pregled in sodbo koraka z drugim modelom; odgovarja še vedno isti model (Haiku), ocenjevalec (Opus) ostane isti. Izid ima polje `pregled`. Stran »prej« se požene brez argumenta, na istem commitu.
