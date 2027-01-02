# Neodvisni nabor inštruktorja (K-06, K-16)

Načrt dviga kakovosti po reviziji (j odobril 26. 11. 2026), poglavji 7 in 8: nabor z vnaprej določenimi
odgovori, ki jih ni napisal sistem, ki ga merimo. Merila: MAT 2.000 (K-06a), FIZ in KEM 1.000 (K-06b), BIO ≥ 500
(K-16); v vsakem ≥ 30 % nalog iz uradnih virov z uradnimi rešitvami; 20 % skrit kontrolni del; 0 referenčnih
odgovorov iz inštruktorja. Zelen test ni strokovna potrditev: pove le, da sestava ustreza pravilom spodaj.

## Viri

| vir | odgovor | v repozitoriju |
|---|---|---|
| Splošna matura RIC 2021–2026 (MAT OR in VR, FIZ, KEM, BIO) in NPZ MAT 6. in 9. razred 2022–2026 (pole in navodila za ocenjevanje z ric.si) | uradna navodila za ocenjevanje | samo šifrirano (© Državni izpitni center, vse pravice pridržane) |
| Generatorji nalog Vadnice (slovenske poti OŠ 6.–9., SŠ 1.–4., tekmovanja; brez EXB, IN, UNI) | izračuna koda generatorja | (generator, tema, raven, seme), odgovor in prstni odtis besedila; besedilo se ob zagonu ustvari znova |
| Napačne rešitve iz generatorjev (MAT 400, FIZ/KEM 200) | pravilen odgovor iz kode, vrsta napake iz generatorja | kot zgoraj, z učenčevim napačnim rezultatom |

Prepis uradnih nalog: Opus po pravilih v zasebni mapi projekta (`k06-nabor/OBLIKA-PREPISA.md`): vsaka podnaloga je
postavka z odgovorom, prepisanim iz navodil za ocenjevanje. Ena postavka ima lahko več delov odgovora (podvprašanja
brez lastne oznake) ali odgovor v besedilu (`tip: besedilo`), ki ga mora oceniti ocenjevalec. Postavka, za katero
navodila nimajo jasnega odgovora, ali pa je odgovor razbran iz risbe, izpeljan ali je sam risba (`odgovor_negotov`), ne
gre v nabor (prepisovalec ne rešuje sam). Naloge s sliko imajo besedilni opis slike in oznako `slika` (`ne`, `opisana`,
`nujna`); `sestava.json` jih šteje v `uradne_po_sliki`, poročilo meritve pa jih mora poročati posebej.

## Sestava (različica 1, 26. 11. 2026)

| nabor | postavk | uradnih (delež) | uradni viri | iz generatorjev | od tega napačne rešitve | skritih | tem |
|---|---|---|---|---|---|---|---|
| MAT (K-06a) | 2.000 | 652 (32,6 %) | matura OR 295 (2021–2026), VR 71 (2023–2026, samo del C); NPZ 6. r. 139, NPZ 9. r. 147 (2022–2026) | 1.348 | 400 | 408 | 208 |
| FIZ in KEM (K-06b) | 1.000 | 367 (36,7 %) | matura FIZ 2025 (2 roka), KEM 2024–2025 (3 roki) | 633 | 200 | 205 | 183 |
| BIO (K-16) | 500 | 201 (40,2 %) | matura BIO 2023 in 2025 | 299 | 0 | 103 | 93 |

Prepisanih je 34 izpitnih rokov (58 pol) in 1.369 postavk. 98 jih ni v naboru (odgovor razbran iz risbe ali izmerjen
na sliki, odgovor je risba, ali pa je opis slike izdal odgovor), 49 je ponovljenih delov B mature VR (enaki kot pri
OR istega roka), 2 sta ponovitvi iz drugega leta (RIC je nalogo ponovil): ostane 1.220. Podrobna sestava po ravni,
vrsti, viru in sliki je v `sestava.json`. Prepis je na vzorcu 83 postavk preveril drug model iste družine (Claude
Fable, prepisoval je Claude Opus; poročilo `docs/meritve/prepis-nabora-instruktorja-2026-11-26.md`): 0 napak v
besedilu, 2 napaki v odgovoru in 1 opis slike, ki je izdal odgovor. Popravljene so samo postavke iz vzorca; v
preostalem naboru je pričakovanih okoli 30 podobnih napak v odgovoru (glej poročilo).

## Skriti kontrolni del

V vsakem sloju (nabor × uradno ali generator) gre v skriti del toliko celih skupin, da je skritih vsaj 20 % postavk.
Skupina je uradna naloga z vsemi podnalogami ali cel generator, zato skrite naloge niso različice razvojnih. Vrstni
red skupin določi HMAC-SHA256 s podključem iz `NABOR_KLJUC`, semena nalog iz generatorjev pa drug podključ.
Skriti del se uporablja samo za poročila ob izdaji, nikoli za izboljšave poziva ali kode.

Kaj je res skrito:
- Uradne skrite naloge: brez ključa ni mogoče ugotoviti, katere so (javni so samo števci, ne id-ji razvojnih nalog).
- Naloge iz generatorjev: brez ključa ni mogoče ponoviti skritih nalog (seme), ugotoviti pa se da, kateri
  generatorji so skriti: v naboru so vsi primerni generatorji, javna koda in javni razvojni del pa pokažeta, kateri
  manjkajo. Skriti del iz generatorjev zato varuje pred prilagajanjem na konkretne naloge, ne na cel generator; glavna
  kontrola so skrite uradne naloge.
- Kdor ima ključ, lahko odšifrira tudi skriti del. Da ga ne uporablja za izboljšave, je dogovor, ne tehnična zapora.

## Datoteke (`test/fixtures/instruktor-nabor/`)

- `sestava.json`: objavljena sestava (po predmetu, viru, vrsti, ravni, število tem) in sha256 vseh treh delov.
- `razvoj-generatorji.json`: razvojni del iz generatorjev (javen), s prstnim odtisom besedila vsake naloge.
- `razvoj-uradno.enc`: razvojni del uradnih nalog, AES-256-GCM (`scripts/meritve/preizkus3-sifra.mjs`), ključ `NABOR_KLJUC`.
- `skrito.enc`: skriti kontrolni del (uradne in generatorske postavke), isti ključ.

Ključ `NABOR_KLJUC` (32 bajtov base64) je v zasebni mapi projekta, ne v repozitoriju. Za meritev v GitHub Actions ga
j doda kot skrivnost repozitorija (enako kot `PREIZKUS3_KLJUC`); do tedaj meritve tečejo lokalno.

## Gradnja in preverjanje

```
NABOR_KLJUC=… node scripts/meritve/nabor-instruktorja.mjs --uradno <mapa s prepisi> --izhod test/fixtures/instruktor-nabor
node --test test/skripte/nabor-instruktorja.test.js          # brez ključa: sestava, ponovljivost, glave šifer
NABOR_KLJUC=… node --test test/skripte/nabor-instruktorja.test.js   # še sha256 in uradni odgovori
NABOR_KLJUC=… node scripts/meritve/nabor-instruktorja.mjs --odsifriraj <vhod.enc> /tmp/<izhod>.json   # nikoli v repozitorij
```

Test brez ključa ponovi vse javne naloge iz generatorjev in primerja besedilo (prstni odtis) ter odgovor. Če kdo
spremeni generator tako, da isto seme da drugo nalogo, test pade. Popravek je ponovna gradnja, za katero sta potrebna
ključ in zasebni prepisi (mapa projekta `k06-nabor/`), zato jo naredi seja, ki ima dostop do mape projekta.

Izjema (22. 12. 2026): če se spremeni samo besedilo javne naloge (slovnica, dopisan pogoj) in ostane shranjeni odgovor
isti, zadošča `node scripts/meritve/nabor-instruktorja.mjs --osvezi-odtise <generator,…>` (brez ključa). Ukaz zavrne
naloge z drugačnim shranjenim odgovorom in generatorje, ki niso našteti. Pri izbirnih nalogah je shranjen le indeks
pravilne možnosti, zato drugačnih podatkov z isto številko ali drugačnih možnosti ne opazi: pred osvežitvijo primerjaj
nalogo pred spremembo in po njej. Skritega dela brez ključa ni mogoče preveriti: pred naslednjo meritvijo primerjaj odtise
in odgovore skritih nalog iz generatorjev s trenutno kodo in ga po potrebi zgradi znova. 22. 12. 2026 so se spremenili
generatorji FIZ in KEM (popravki besedil). Podatki ali odgovor so se lahko spremenili pri `tek-fiz-trki`,
`dod-kem-ss-kisline-in-baze`, `dod-kem-ss-sibke-kisline-in-baze`, `dod-kem-ss-titracija`, `dod-kem-ss-4-kemijsko-racunanje`,
`dod-kem-ss-4-splosna-ponovitev`, `dod-os-elektricni-naboj`, `dod-fiz-ss-kineticna-teorija`, `ionska-vez-druge`,
`exi-fiz-alternating-current`, `gim-ph-dop`, `tek-kem-ph`, `uni-ph` in `exk-ph`. Od 22. 12. 2026 predlog s/z pred številom
popravi `server/practice/predlog.js` pri vseh slovenskih generatorjih (samo besedilo). 23. 12. 2026 (AUDIT-277, 279, 302) so
se podatki ali zahtevana natančnost lahko spremenili pri `dod-kem-ss-1-topnost-raztopin`, `ploscina-trikotnika`,
`bio-piramida`, `bio-populacije`, `exk-mole`, `exi-fiz-electric-power`, `exi-bio-ecology-calc`, `gim-plinska-dop` in
`dod-fiz-ss-plinska-enacba`; samo besedilo pri `tek-delo-hitrost`, `tek-fiz-graf-gibanja`, `exi-mat-solids`, `exi-mat-gst`,
`dod-kem-ss-plini`, `tek-fiz-plin`, `tek-fiz-energija-izkoristek`, `dod-mat-os-kocka-kvader`, `mat-ss4-matura-bernoulli`
in nalogah o oblikah energije.
Isti dan se je zaradi oblike ob številu (AUDIT-318) pri 69 generatorjih spremenilo samo besedilo; podatki in odgovori so
isti, v javnem delu je osveženih 12 odtisov računskih nalog. Popravek zadnjih korakov rešitve (AUDIT-312) besedila in
odgovora ne spremeni. Generatorji z novim besedilom:
`bio-dna`, `bio-piramida`, `bio-populacije`, `deljivost`, `dod-fiz-ss-gravitacija`, `dod-fiz-ss-krozenje`,
`dod-fiz-ss-razpolovni-cas`, `dod-fiz-ss-transformator`, `dod-fiz-ss-zvok-jakost`, `dod-kem-ss-4-organska-ponovitev`,
`dod-kem-ss-4-splosna-ponovitev`, `dod-kem-ss-galvanski-cleni-in-elektroliza`,
`dod-kem-ss-ogljikovi-hidrati-lipidi-beljakovine`, `dod-kem-ss-ogljikovodiki`, `dod-mat-os-aritmeticna-sredina`,
`dod-mat-os-enacbe-besedilne`, `dod-mat-os-geometrijski-pojmi`, `dod-mat-os-kombinatorika`, `dod-mat-os-krog-kroznica`,
`dod-mat-os-racunanje-s-koti`, `dod-mat-os-razmerje`, `dod-mat-os-ulomek-del-celote`, `dod-mat-os-ulomki-besedilne`,
`dod-mat-os-veckratniki-delitelji`, `dod-mat-os-velika-stevila`, `dod-mat-ss12-deljivost`,
`dod-mat-ss12-kvadratna-funkcija`, `dod-mat-ss12-podatki`, `dod-mat-ss12-sistemi`,
`dod-mat-ss34-elipsa-hiperbola-parabola`, `dod-mat-ss34-kombinatorika`, `dod-mat-ss34-mesane-maturitetne-naloge`,
`dod-mat-ss34-obrestni-racun`, `dod-os-alkani-alkeni-alkini`, `dod-os-beljakovine`, `dod-os-elektricni-tok-napetost`,
`dod-os-mascobe`, `dod-os-nafta-zemeljski-plin`, `dod-os-nebo-in-osoncje`, `energija-druge`, `ex-binomial`,
`exi-bio-biotech-calc`, `exi-fiz-electric-power`, `exi-mat-3d-plane`, `gim-kombinatorika-dop`,
`mat-ss4-matura-pogojna-verjetnost`, `mat-ss4-matura-verjetnost`, `nsd-nsv`, `odstotki`, `odstotki-druge`,
`ogljikovi-hidrati-druge`, `tek-bijekcije`, `tek-diofant-os`, `tek-dirichlet-os`, `tek-fermi`, `tek-fiz-elektrika-dom`,
`tek-fiz-gravitacija`, `tek-grafi`, `tek-igre-vzigalice`, `tek-kem-redoks`, `tek-poti-liki`, `tek-prestevanje`,
`tek-razporeditve`, `uni-binomska`, `uni-kombinatorika`, `uni-razpad`, `vrz-em-valovanje`, `vrz-proznost` in `vrz-zvezde`.
23. 12. 2026 (AUDIT-320) se je spremenil sprejeti odgovor pri `odstotki` in `mat-ss4-matura-anuitete` (natančna polovica centa se
zaokroži navzgor, redka semena) ter podatki in odgovor pri `telesa-druge` (piramida 20, 24, 26 namesto 10, 24, 26).
Pri `odstotki` ima vrsta »Koliko je p % od c« ob necelih centih še novo besedilo (»Rezultat zaokroži na cente.«, AUDIT-279). V javnem delu
ni nobene take naloge, zato odtisov ni bilo treba osvežiti; skriti del pred meritvijo primerjaj kot zgoraj.
2. 1. 2027 (AUDIT-426, 427, 430, 443, 447) so se podatki lahko spremenili pri `dod-mat-os-vrste-stirikotnikov` (samo nemogoč trapez),
`dod-mat-os-velika-stevila` (samo dve enaki števili) in `premo-sorazmerje` (vrsta sorazmerja po temi; postavki s semenoma
774302 in 843755 sta nalogi o premem sorazmerju, zato imata zdaj to temo), samo besedilo pa še pri `dod-mat-os-vrste-stirikotnikov`
in `mat-ss1-matura-linearne-neenacbe`.

## Pravila za meritev inštruktorja (pred prvo meritvijo)

Meritev na tem naboru (ločen PR, plačljivi klici v mesečni meji 60 $) mora:
- naloge dati inštruktorju kot prosto besedilo, nikoli prek toka vaje v aplikaciji (tam bi lahko videl odgovor);
- konstante, ki so pri postavki samo v opombi (list konstant), dodati v besedilo naloge;
- vnaprej določiti točkovanje postavk z več deli odgovora (vse ali nič ali po delih) in ocenjevalca za odgovore v
  besedilu (če je model, to povedati); točke za risbo izpustiti in to navesti;
- ločeno poročati: po vrsti (`izbirna` s popravkom za ugibanje, `racun`, `izraz`, `opis`), po sliki (`ne`, `opisana`,
  `nujna`), po letu (starejše pole so verjetno v učnih podatkih modela) ter napačne rešitve (`napaka`: drugo opravilo,
  prepoznati napako) nikoli skupaj z reševanjem;
- ločiti matematično pravilnost od izpitne oblike (npr. zahtevan zapis na stotine): navodila RIC ocenjujejo obe;
- pred tem ločiti uradne oblike odgovora od oblik, ki jih je dodal prepisovalec, in pregledati vse opise slik
  (ali izdajo odgovor); obe vrsti napak sta se pokazali v vzorcu.

## Omejitve

- Naloge iz generatorjev je napisal isti razvojni proces kot Vadnico (avtor Claude); neodvisen je le odgovor (koda,
  ne inštruktor). Neodvisen preračun s SymPy je naloga PV-10. Del uradnih nalog je zato glavno merilo.
- Uradne naloge so iz mature (SŠ) in NPZ MAT (OŠ 6. in 9. razred); OŠ FIZ, KEM in BIO ter tekmovanja DMFA/ZOTKS pokrivajo
  samo generatorji.
- Prepis je naredil model; vzorec prepisov (83 postavk) je s polo primerjal drug model iste družine, ne človek.
  Človeški pregled vzorca je j premaknil na čas po prvem plačilu.
- Temo in raven uradnih postavk ter črke možnosti pri NPZ je določil prepisovalec; v `sestava.json` so pomešane z
  oznakami generatorjev.
- Napačne rešitve in njihove razlage (`napaka`) so iz generatorjev, torej od istega avtorja kot naloge.
