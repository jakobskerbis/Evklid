# Jedro mature OR/VR – stabilizacija in načrt recenzije

Datum: 6. 12. 2026. Izhodišče 74ba81ed; popravki strogega prevoda in registra 0f6ed2ef. To je avtorski načrt in predpregled, ne neodvisna recenzija. PR #1386 ostane osnutek. Produkcijski status vseh pravil je izključen.

## Dokazljivo stanje
- 295 družin, 353 deklaracij, 433 referenčnih kandidatov; 17 področij.
- Štirje dodatni izreki so že imeli imena v katalogu, manjkali so njihovi formalni podpisi. Dodani so popolni podpisi; usklajen je STA-006 in popravljeni podpisi.
- Triaža vseh družin: 111 P1, 49 P2, 135 P3. To so razvojne prioritete tega sklopa, NE uradne ugotovitve P0–P3 celotne aplikacije in NE neodvisna recenzija.
- 80 opisov nakazuje morebitno vrzel (besedilni filter, lahko tudi lažni pozitivni/negativni izidi).
- 30 prednostnih družin ima avtorski predpregled podpisa in osnutek šolske pogodbe, 90 opisov testov; 25 novih konkretnih Lean primerov čaka prevod. Izrazna polja so nizi; polni AST, vse veje, dokaz preverjevalnika pogojev in testni izvajalnik še manjkajo.
- Katalog vsebuje kandidata POW-001 z dvema vsebinsko enakima deklaracijama (pow_001_zpow in dopolnitev_pow_001_celo_eksponenti); do analize odvisnosti ne briši imen. Število deklaracij ni število različnih matematičnih pravil.
- Število 34 vnosov s poljem prica pred tem sklopom ni število vseh veljavnih prič. 50 izvornih ukazov example prav tako ne dokazuje izpolnljivosti vseh predpostavk.

## Prednostni seznam
1. P0 kot zapora projekta: popoln strogi Lean CI, dovoljena množica aksiomov, neodvisna recenzija, brez samodejne produkcijske odobritve.
2. P1: NUM-013–018, ALG-012–018, POW-005–009/013, FUN-017/024–027/037/056–058, DER-006, INT-004. Izvirne domene, deljenje z 0, sprememba smeri neenačb, izgubljene/dodatne rešitve in popolnost periodičnih družin. Podpisi in veje se morajo ujemati s šolsko formulacijo.
3. P1: preostali numerični, logaritemski, trigonometrični, diferencialni, integralski in statistični pogoji; preglej tudi vse totalizirane operacije. Npr. STA-007/010 zahtevata neprazne podatke, uteži STA-003 potrebujejo šolsko domeno. SEQ-003 pri q=0 in n=1 ne sme zahtevati nedoločene šolske potence.
4. P2: geometrijske in verjetnostne identifikacije, ne zgolj algebra. Posebej GEO-003/014/016, SOL-001–014, XY-003, PRO-008–010, STA-004/009. Posplošitve polinomov, asimptot, parcialnih ulomkov in determinant.
5. P3: pregled preostalih pravil (vključno z logiko in množicami); odsotnost označene vrzeli ne pomeni pokritosti.
Za vseh 295 je prioriteta, signal in trenutni podpis v registru; 265 še nima avtorskega individualnega predpregleda. Vsak vnos potrebuje ločen pregled zvestobe viru in napad na predpostavke, vključno z dokazljivo izpolnljivostjo v praznem kontekstu.

## RIC
Referenca: predmetni izpitni katalog MAT, od pomladi 2026 do zamenjave, §4.1–4.17, §9.2: https://www.ric.si/mma/M-MAT-2026.pdf/2024082313042788/?m=1724411067
Primerjava kazala potrjuje istih 17 področij, ne vseh ciljev. Katalog RIC vključuje interpretacijo grafov, modeliranje, izpeljavo, uporabo orodij in statistične postopke; to niso avtomatsko izreki. Predlagane vrzeli za natančno mapiranje: sistemi kvadratnih neenačb, presečišča parabol, logaritemska lestvica, eksplicitna konstrukcija grafov in definicijskih območij, razvrščanje ničel/polov/lukenj, normalna porazdelitev, kvartili in interpretacija diagramov. Nekatere so delno pokrite z obstoječimi družinami; še ne dodajaj dvojnikov. Vsak cilj OR/VR mapiraj na enega ali več stabilnih ID, označi samo pedagoške cilje; ne prepisuj celotnega kataloga. Polna matrika ciljev še ni narejena.

## Šolska semantika
Najprej razčleni izvirni izraz brez krajšanja. Vodi domeno kot ločen dokazljiv predikat. Neznana predpostavka pomeni brez sodbe; napačna domena ni avtomatsko dokaz neresnične trditve. Deljenje z 0, realni koren negativnega števila, logaritem z neveljavno osnovo/argumentom, pol tan/cot, 0^0, negativni eksponent z ničelno osnovo, prazna statistika, ničelna vsota uteži, neobstoječ integral/limita, mešanje R in C: vsi potrebujejo izrecen pogoj. Množico rešitev preverjaj v prvotni domeni. Lokalne primitive na nepovezanih intervalih imajo ločene konstante.

## Namenski register
Izven produkcije: node lean/jedro-matura-vr-preveri.mjs. Dodatno --kandidati statično preveri imena v datotekah lekcij. To je kontrola natančnih podpisov in povezav ter zapora odobritev za osnutek, ne Lean-native preverjanje tipov, obstoja imen v okolju, matematične ekvivalence ali dokazljivosti pogojev. 12 namerno poškodovanih kopij registra mora biti zavrnjenih. Ni priklopa na skupni CI brez uskladitve. Pred produkcijo uvedi elaboriran AST, typed bindings, verzioniran digest izreka in dejansko izvedene teste, namesto opisov; status odobritve veži na SHA in dva neodvisna pregleda.

## Modularizacija
Predlog (po zelenem CI in uskladitvi uvoza z drugimi Lean vejami): loči LogikaMnozice, StevilaAlgebraPotence, Geometrija, VektorjiKoordinate, FunkcijeTrigonometrija, Stoznice, Zaporedja, OdvodiIntegrali in VerjetnostStatistika. Ohraniti namespace Evklid.Jedro.MaturaVR in vsa javna imena; dodati module z enakimi tipi ter primerjati seznam elaboriranih tipov in aksiomov pred/po. Odvisnosti naj potekajo od algebre in domen do aplikacij; ne dodaj ciklov. Meritev časa build pred/po, ne domnevna pospešitev. Ne spreminjaj dokazanih izrekov lekcij.

## Integracija z obstoječim sistemom
Uporabi public/preverjanje/trditev.js in sedem statusov iz docs/preverjanje.md, ne novih vzporednih statusov. Obstoječi PV-15/PV-16 že načrtuje strukturirane korake, izris iz njih in popravek prve napake. #1384 že razvija sodbo SymPy v klepetu. Naš register je vhod v ta sistem. Raven 1: deterministična domena/točna aritmetika; raven 2: simbolni motor in preverjena uporaba registriranega pravila; raven 3: Lean dokaz konkretne trditve z vsemi pogoji in popolnostjo. Dokazan splošni izrek ni dokaz implementacije ali konkretnega koraka. Uporabi samo obstoječi status, ki ga upravičuje konkretni dokaz. Neznan ali konfliktni izid brez pozitivne ali negativne sodbe. Prva integracija le za stikalom, v tihem načinu in po uskladitvi lastnika datotek. Zamrznitev do pilota, brez aktiviranja ali merge.

## Merjenje
Uporabi obstoječi nabor preverjanja (1.020 primerov po koordinacijskem poročilu), zlati nabor in neodvisne skrite maturitetne naloge, najprej preveri njihovo verzijo in prekrivanje. Načrt 1.000 novih ali obstoječih kakovostnih, dedupliciranih primerov: 250 domen/ulomkov/potenc/log, 220 algebra in popolnost rešitev, 150 trig/funkcije, 120 odvodi/integrali, 100 geometrija/vektorji, 70 zaporedja, 90 kombinatorika/verjetnost/statistika. Stratificiraj OR/VR ter pravilne/napačne/neodločljive korake, odloži skriti testni del pred razvojem. Primerjaj A–E na istih nalogah in modelnih nastavitvah, vsaj 3 ponovitve za stohastični model, slepa ocena pedagogike; poročaj po področjih z n in intervali negotovosti. Napačne potrditve štejejo le med dejansko potrjenimi in tudi glede na vse napačne; pokritost = upravičeno odločeni koraki/vsi koraki. Cilj 0 opaženih lažnih potrditev ni dokaz stopnje 0 v populaciji. Relativno zmanjšanje napak = (napake_B−napake_C)/napake_B, ob B=0 ni definirano. Beleži čas p50/p95, pomnilnik, tokene, klice in strošek. Meritev A–E še ni izvedena, brez novih plačljivih klicev ali posega v podatke učencev.

## Merila za predajo
Najprej zeleni CI, nato avtorski pregled vseh 295 in dopolnitev RIC matrike, dve neodvisni recenziji in formalne priče, pogodbe prvih 30 ter testni izvajalnik. Šele potem dogovor z lastniki za integracijo. Vsaka pot, ki kaže formalno dokazano, ima dodatne preglede po docs/lean.md. Ne spreminjaj skupnega CI ali drugih zamrznjenih vej. Zapisuj SHA, rezultate in omejitve v #1386 in #539.


## Nadaljevanje: AST vseh prvih 30 družin
Pripravljene so 30/30 tipizirane pogodbe s 61 vejami. Izveden je skupni izolirani preizkus funkcij offline pregledovalnika: 13956 izidov konkretnih kombinacij in mutiranih pravil, 54 strukturnih negativnih preizkusov, 0 odstopanj. Nabor je avtorski in sintetičen, ne skriti reprezentativni maturitetni nabor. Veje logaritmov in korenov imajo omejen eksaktni izvajalnik (racionalne vrednosti, popolni racionalni koreni, celoštevilske potence in logaritmi v omejenem območju). Splošni iracionalni, trigonometrični, funkcijski in diferencialni dokazi ostajajo brez sodbe. Kompleksna veja FUN-017, omejeni trigonometrični intervali, stopinje, izločanje dvojnikov in domene konkretnih simbolnih izrazov niso implementirani. Iz 61 vej je generiranih 61 Lean example trditev s pogoji in povezavo na obstoječi izrek; to so osnutki formalnega mostu, ki čakajo Lean CI, ne zaprte priče izpolnljivosti. Kontrola generira isti blok iz registra in zavrne manjkajoč ali zastarel most. Preveri z node lean/jedro-matura-vr-preveri.mjs in s strogim lake build. Niti izid racionalnega preizkusa niti uspešen most ne dokazuje pravilnosti parserja ali celotnega runtime preverjevalnika. 0 vsebinskih in runtime odobritev. Brez sprememb skupnega CI in brez integracije.

## Nadaljevanje 7. 12. 2026 – celoten avtorski predpregled podpisov

Izhodišče razvojne veje: `6d97b1a0cdbfbc816b76d3bde59292e6e22d3178`. Lastnik je sporočil, da je Codex dosegel limit, in naročil nadaljevanje. Koordinacija #539; priprava na ločeni veji, brez posegov v main, runtime, skupni CI ali produkcijo.

- 198 dodatnih družin ima individualni avtorski predpregled (110 FUN/SEQ/DER/INT, 88 GEO/SOL/VEC/XY/CON/COM/PRO/STA); za prejšnjih 30 prednostnih družin so dodani individualni vsebinski zapisi. Vseh 295 ima sedaj zapis ujemanja podpisa s kataloško trditvijo: 149 ustreza, 96 ustreza z opombo, 50 delno. To niso neodvisne potrditve ali zaključena matrika RIC. Ocene za nove dokazne dopolnitve niso zvišane do potrditve.
- 13 novih osnutkov izrekov v osmih družinah: FUN-012 (minimalnost, korenski obrazec razdalje), FUN-013 (drugi Cramerjev števec, oba singularna pivota in ničelna vrstica), FUN-020 (negativni koeficient pri dvojni ničli), FUN-037 (izvirna domena, ohranitev množice rešitev), FUN-050 (ekvivalentno domensko varovalo), STA-003 (meje tehtanega povprečja), STA-009 (obrnjeni kvartilni meji), SEQ-003 (ničelni količnik brez šolskega zapisa 0^0). Dodanih 13 konkretnih primerov uporabe; formalni prevod še ni izveden.
- 25. CI na `6d97b1a0`: Testi in CodeQL uspešni; Lean 47729691086 neuspešen zaradi izven dosega imen Tendsto/conj in napačnega vrstnega reda argumentov pri konkretnem primeru mestnega zapisa. Popravek ohrani matematične trditve, doda potrebne lokalne imenske prostore in popravi uporabo izreka.
- Izveden izolirani JS pregled funkcij iz obstoječega namenskega pregledovalnika (ne celotni Node CLI ali Lean): 295 družin, 381 deklaracij, 433 evidentiranih referenčnih kandidatov, 30 predlogov, nič strukturnih odstopanj; 55 pripravljenih prič, šest vej brez pogojev. Prejšnjih 14.162 izoliranih preizkusov brez odstopanj. Dodatno šest novih mutacij zapisa/povzetka predpregleda; 18/18 osnovnih negativnih kontrol registra je uspešnih. Imena 433 kandidatov v izvornih modulih niso bila ponovno preverjena.
- Zadnja polna formalna potrditev je bila pred dodatnimi 15 in 13 izreki; 381 je število osnutkov v registru, ne število na novo potrjenih dokazov. Lokalni Lean ni na voljo. Produkcijsko odobrenih pravil 0, neodvisno potrjenih družin 0.

### Nadaljnja prednostna vrata za integracijo

1. Strogi CI razširjene različice in ponovitev namenskega pregledovalnika v običajnem okolju Node.
2. Dve neodvisni recenziji (zvestoba viru in napad na pogoje), natančna RIC matrika, zapiranje ugotovljenih delnih izrekov. Prednost pred količino: izvirne domene, popolnost množice rešitev, neveljavne totalizirane operacije.
3. Za prvih 30 pravil dokazljivo ujemanje izreka, AST, parserja, vezave spremenljivk in preverjevalnika pogojev; pričakovana odpoved brez sodbe. Izvršljivost vseh vej ni dosežena s samim racionalnim izvajalnikom.
4. Izoliran predprodukcijski adapter na obstoječi infrastrukturi PV po uskladitvi lastništva. Ne uporabljaj statusa formalne potrditve za zgolj numerično ali simbolno testiranje. Brez vklopa za uporabnike.
5. Reprezentativni in skriti testi ter meritve A–E; brez prilagajanja referenčnih rešitev implementaciji. Odobritev lastnika in zahtevani pregledi pred merge/aktivacijo.

Ni mogoče pošteno izračunati odstotka celotne preostale integracije brez ocen zahtevnosti in meritev. Avtorski predpregled je konkretno zaključen, ne pa celotna vsebinska in produkcijska potrditev.

## Izolirani senčni adapter v1 – 7. 12. 2026
Izhodišče `4e86d416`: 27. CI je v celoti uspešen (Lean 47787695474, Testi 47787695464, CodeQL 47787695555). 381 deklaracij je formalno prevedenih na tem SHA; 0 produkcijsko odobrenih pravil in 0 neodvisno recenziranih družin.

`lean/jedro-matura-vr-adapter.mjs` uporablja obstoječi racionalni izvajalnik iz namenskega offline pregledovalnika (refaktor brez podvajanja). Iz zaupanja vredne lokalne kopije registra in izvora preveri ujemanje podpisov, AST-most in priče, nato sestavi omejeni nabor 13 vej iz 13 družin. Vhod je JSON zaprtega AST enakosti, ne uporabniški zapis RACUN, LaTeX ali AI-proza. Leva stran se mora strukturno ujemati s predlogo, vsi parametri morajo biti konkretni racionalni literali, desna stran je racionalni rezultat ali natančen instanciran obrazec. Kvadrat s potenco 2 je prepoznan pri dveh korenskih pravilih. Pogoji so preverjeni pred izračunom, oba dejanska operanda sta ponovno ovrednotena; nedefinirane in nepodprte trditve ostanejo brez sodbe. Omejitve velikosti vhoda, drevesa in literalov so del prototipa.

Adapter namenoma ne vrača dokazov PV (`dokazi: []`), ne nastavlja statusa učencu in ne uveljavlja formalne potrditve. Ni priključen v public/server ali k uporabniškemu toku. Nima dokazljive vezi med prikazanim besedilom in AST, ne rešuje simbolnih enačb, neenačb, trigonometričnih množic ali odvodov in ne preverja popolnosti rešitev. Ni splošni parser ali računski motor. Uporablja nespremenjene šolske pogoje, ne sklepa iz same formalne pravilnosti predloge.

Namenski test: `node lean/jedro-matura-vr-adapter.test.mjs`. Izveden izoliran JS preizkus istih funkcij (ne polni Node CLI ali skupni CI): 5138 primerov, 2485 pravilnih diagnostičnih potrditev, 2476 pravilnih diagnostičnih zavrnitev, 177 pravilnih izidov brez sodbe, 0 odstopanj; vseh 13 družin ima vsaj en odločeni primer. Vključuje sintetične mreže ulomkov z referenčnimi celoštevilskimi obrazci, ročne robne primere, nepravilne vhode in mutacijo registra. Ne gre za skriti reprezentativni maturitetni nabor. Obstoječe regresije so ponovno uspešno izvedene v izoliranem JS okolju po refaktorju. Naslednji korak: zanesljiva povezava z izvirnim zapisom, neodvisen pregled in meritev na resničnih korakih; vklop šele po odobritvi.
