---
razdelek: Začetek
opis: Katera navodila j veljajo zdaj in katera so zamenjana
aliases: [Tvoja veljavna navodila, Veljavna navodila, Navodila j]
tags: [wiki/zacetek]
---
# Tvoja veljavna navodila

[Domov](Domov.md) › Začetek

> [!summary] Na kratko
> - **127** navodil, ki **veljajo zdaj**, po temah, z datumom in povezavo na odločitev (zakaj, kdo je potrdil, dokaz).
> - Zamenjana navodila so na dnu pod »Ne velja več«; pri vsakem piše, s čim so zamenjana.
> - Kjer odločitev vsebuje tudi **razlago koordinatorja**, je ta napisana ločeno in ni beseda j.
> - Oznake **B…** kažejo na podrobnosti v [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) (§b).

> [!info] Samodejna stran, ne urejaj je ročno
> Vir: 168 zapisov v `docs/wiki/odlocitve/`, zadnja sprememba zapisa 2027-01-02 08:38 UTC, odtis virov `b6c5a45300`.
> Skript `scripts/spomin/dokumenti.mjs`; znova: `node scripts/spomin.mjs ustvari`.

Kronika vseh odločitev je v [Odločitvah](Odlocitve.md), neznane besede (PR, CI, zlati nabor …) so v [Slovarju](Slovar.md). Repozitorij je
javen, zato tu ni navodil o osebnih stvareh, zneskih porabe in Claudovih omejitvah.

## Odločanje in združevanje

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Brez kartice: napake v kodi, testi, hitrost, dokumentacija in matematični dokazi; najdbe revizij iz teh skupin; očitne napake v obstoječih lekcijah, nalogah in prevodih; majhne napake videza brez spremembe sloga; nove naloge in prevodi v obstoječem slogu za obstoječe teme; varnostni popravki, ki samo zaprejo luknjo in za učenca ničesar ne spremenijo. Kartica vedno: nov videz, nove funkcije, nove lekcije, navodila inštruktorju, cene, plačila in stroški, osebni podatki in brisanje podatkov, vse, kar gre k ljudem ali v javnost. Povsod ostanejo neodvisen pregled, zeleni testi, nočna objava in dnevna meja porabe *Razlaga koordinatorja (ne beseda j):* Seznam je napisal koordinator, j ga je izbral. Prejšnja ožja pravila j ostanejo: lekcije fizike UL FMF brez kartice (ADR-000155), zamrznjena področja (ADR-000095), besedila za stisko (ADR-000027), pravna besedila (ADR-000041), lastnik kalkulatorja (ADR-000054); nova pravila sodbe (kaj šteje za pravilno) so nova funkcija. V dvomu kartica. | 2. 1. 2027 | [ADR-000168](odlocitve/ADR-000168.md), [B1c](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Lekcije za fiziko na UL FMF se po vseh pregledih in ob zelenem CI združijo brez kartice (samo lekcije, njihove skice in viri; za vse drugo glej ADR-000168) | 30. 12. 2026 | [ADR-000155](odlocitve/ADR-000155.md) |
| Novejši predlog ne razveljavi starejše potrjene odločitve; razlaga koordinatorja ni tvoje navodilo brez dokaza; kjer dokaza ni, piše NEPREVERJENO *Razlaga koordinatorja (ne beseda j):* kratek »ja« ali »vse« niti ne štejejo za odobritev združitve, če stvar ni imenovana (sklep iz D197) | 30. 12. 2026 | [ADR-000148](odlocitve/ADR-000148.md) |
| Za rutinsko dokumentiranje ne dobivaš kartic; obveščen si samo o pomembnem | 30. 12. 2026 | [ADR-000147](odlocitve/ADR-000147.md) |
| Vsak tvoj ukaz dobijo vse niti obeh profilov: nit ga takoj zapiše v register odločitev, vsaka nit pa ob začetku prebere spremembe *Razlaga koordinatorja (ne beseda j):* velja za trajna navodila in odločitve, ne za posamezna opravila, da jih dva profila ne delata dvakrat. | 30. 12. 2026 | [ADR-000145](odlocitve/ADR-000145.md) |
| Preverjen popravek kode (neodvisen pregled, vse najdbe popravljene, CI popolnoma zelen) nit združi sama; katere vrste še in kaj ostane na tvoji kartici, pove ADR-000168. PR z oznako NE ZDRUŽI (tudi #646 in #934) se nikoli ne združi brez tebe *Razlaga koordinatorja (ne beseda j):* Do 2. 1. 2027 so na kartici ostali videz, vsebina, nove funkcije, poziv inštruktorja, osebni podatki, računi in varnost; zdaj meje določa ADR-000168. Popravki kalkulatorja in preverjanja so brez kartice, nova funkcija kalkulatorja na kartici. | 30. 12. 2026 | [ADR-000144](odlocitve/ADR-000144.md), [B1b](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| UI/UX (videz, postavitev, navigacija, dostopnost) vodi ena nit profila A *Razlaga koordinatorja (ne beseda j):* nit »Izboljšaj UI/UX po celem Evklidu« je končana; do nove lastnice najdbe in vprašanja sprejema koordinator A | 29. 12. 2026 | [ADR-000141](odlocitve/ADR-000141.md), [B34](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsako področje ima enega lastnika; drugi mu pošljejo najdbo | 1. 12. 2026 | [ADR-000088](odlocitve/ADR-000088.md), [B34](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Pred nalogo preveri, na čem delajo druge niti; ne podvajaj opravljenega dela in obstoječih funkcij | 1. 12. 2026 | [ADR-000087](odlocitve/ADR-000087.md), [B40](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsak PR, ki ga nit odpre, takoj spremlja (CI, komentarji) in sproti popravlja, brez vprašanja | 1. 12. 2026 | [ADR-000086](odlocitve/ADR-000086.md), [B4](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Sprememba, ki samo pospeši ali poceni in ne spremeni delovanja, gre brez kartice: pregledi, popolnoma zelen CI, meritev prej in potem, enaka ali boljša pokritost s testi *Razlaga koordinatorja (ne beseda j):* »ne bistveno« iz sporočila j niti berejo strožje: delovanje se ne sme spremeniti nič; tako je zapisano tudi v dobesednem besedilu v koordinaciji §4 | 1. 12. 2026 | [ADR-000085](odlocitve/ADR-000085.md), [B1a](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| O svojem delu te vpraša nit, ki ga dela, na svoji kartici; koordinator daje pregled **Potrditev: NEPREVERJENO** | 1. 12. 2026 | [ADR-000084](odlocitve/ADR-000084.md), [B33](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsako odločitev dobiš takoj, ko obstaja, na kartici ali kot oštevilčen seznam, s priporočilom; največ 4 vprašanja, ena tema na vprašanje. Združitve so na kartici, razen šestih vrst iz stalnega dovoljenja (ADR-000168), čistih pospešitev in lekcij fizike UL FMF | 1. 12. 2026 | [ADR-000083](odlocitve/ADR-000083.md), [B2](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md), [B3](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Predlog večje spremembe pove: stanje, pomanjkljivost, rešitev, datoteke, vrednost, zahtevnost, merljivi kriteriji, regresijski testi, prednost | 26. 11. 2026 | [ADR-000076](odlocitve/ADR-000076.md), [B42](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Odobritev načrta, kode, združitve in objave so štiri ločene stvari: ena ne pomeni druge. Velja tam, kjer je tvoja odobritev potrebna (izjeme: stalno dovoljenje ADR-000168, čista pospešitev in lekcije fizike UL FMF) | 25. 11. 2026 | [ADR-000068](odlocitve/ADR-000068.md), [B11](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Na #539 gre samo komentar, ki si ga potrdil, z nogo »Generated by Claude Code« | 25. 11. 2026 | [ADR-000067](odlocitve/ADR-000067.md), [B36](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Kalkulator in preverjanje odgovorov spreminja samo njegova nit; drugi pošljejo najdbo v register AUDIT | 24. 11. 2026 | [ADR-000054](odlocitve/ADR-000054.md), [B34](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Prijave napak pregleda Claude in pripravi popravke; predlog nove funkcije se nikoli ne izdela brez tvojega »da« | 20. 11. 2026 | [ADR-000049](odlocitve/ADR-000049.md) |
| Nič ne gre k ljudem ali v javnost brez tvoje potrditve (e-pošta, vabila, objave, komentarji na #539); ključe in skrivnosti vpišeš sam | 10. 11. 2026 | [ADR-000030](odlocitve/ADR-000030.md), [B1](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md), [B11](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md), [B22](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Kakovost in pregledi

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Posnetek zaslona z napako pomeni naročilo popravka do odprtega PR: najprej ponovitev, preizkus na telefonu in računalniku, P0/P1 v živo. Ne velja za varnost, tuje področje, poziv, vsebino, denar in osebne podatke *Razlaga koordinatorja (ne beseda j):* po objavi je pri P0/P1 preizkus v živo obvezen; potrditev ChatGPT je zaželena, a po ADR-000105 ni pogoj | 21. 12. 2026 | [ADR-000122](odlocitve/ADR-000122.md) |
| Kakovost se meri s 150 merili (`docs/kakovost/`); cilj 9,5; vsaka združitev in vklop po pravilih kartic | 10. 12. 2026 | [ADR-000115](odlocitve/ADR-000115.md) |
| ChatGPT je recenzent, ne avtor; njegova recenzija ni obvezna in ne šteje kot pregled | 8. 12. 2026 | [ADR-000105](odlocitve/ADR-000105.md), [B37](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsak popravek ima regresijski test; zelen CI ni dokaz matematične ali pedagoške pravilnosti | 1. 12. 2026 | [ADR-000090](odlocitve/ADR-000090.md), [B8](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| V preglede vključi neodvisne človeške strokovnjake, ne samo AI-agentov *Razlaga koordinatorja (ne beseda j):* kje je človeški pregled obvezen, vir ne pove (NEPREVERJENO); združitev popravka kode po ADR-000144 nanj ne čaka | 26. 11. 2026 | [ADR-000157](odlocitve/ADR-000157.md) |
| Poleg nič napačnih potrditev meri pokritost preverjanja, delež nepreverjenih trditev, zaznavanje napak in lažne alarme; biologija dobi neodvisen testni nabor | 26. 11. 2026 | [ADR-000156](odlocitve/ADR-000156.md) |
| Register napak (AUDIT) se redno usklajuje z dejanskim stanjem na GitHubu | 26. 11. 2026 | [ADR-000080](odlocitve/ADR-000080.md) |
| Navaden PR za Lean ima 2 pregleda (zvestoba in napad); `lean.yml`, orodja, varovala in pot do prikaza dokazov 4 | 26. 11. 2026 | [ADR-000075](odlocitve/ADR-000075.md), [B7](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Testi tečejo ob vsakem PR; zelen CI je prvi prehod pregleda, nov push ustavi star zagon, veja mora biti pred združitvijo usklajena z `main` | 6. 11. 2026 | [ADR-000026](odlocitve/ADR-000026.md), [B9](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Majhen popravek (do ~50 vrstic, nič od denarja, AI, računov, osebnih podatkov, poziva in vsebine): samodejni prehod in en pregledovalec | 4. 11. 2026 | [ADR-000020](odlocitve/ADR-000020.md), [B6](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Kakovost pred porabo: varčuje se samo tam, kjer kakovost ostane enaka; pregledi, preračuni in deli lekcij se ne krajšajo | 29. 10. 2026 | [ADR-000003](odlocitve/ADR-000003.md) |
| Vsaka sprememba trikrat pregledana: samodejni prehod in dva neodvisna pregledovalca. Denar, stroški AI, računi, osebni podatki, poziv inštruktorja in vsebina imajo vedno dva pregledovalca | 29. 10. 2026 | [ADR-000002](odlocitve/ADR-000002.md), [B6](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Matematika in preverjanje

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Decimalke v nalogi so točna števila; definicijsko območje se bere pred okrajšanjem; sistem z neskončno rešitvami mora pokriti vse veje; divergentni integral je »ne obstaja« ali ∞; znak ≠ se bere pravilno | 23. 12. 2026 | [ADR-000132](odlocitve/ADR-000132.md) |
| V rešitvah nalog se zaokroži samo končni rezultat, ne vmesni *Razlaga koordinatorja (ne beseda j):* da velja za vse generatorje in ne samo za popust, je posplošitev. | 22. 12. 2026 | [ADR-000128](odlocitve/ADR-000128.md) |
| Matematično jedro je druga kontrola ob SymPy v klepetu; ob neskladju sistem ne sodi *Razlaga koordinatorja (ne beseda j):* v Leanu so dokazana splošna pravila, na katera se jedro opira; koda jedra in uporaba pravila na konkretnem odgovoru nista formalno dokazani (docs/preverjanje.md) | 22. 12. 2026 | [ADR-000127](odlocitve/ADR-000127.md) |
| Učenec in poročila poznajo samo štiri stopnje: Preverjeno (program je dokazal vse), Delno preverjeno (del ali samo s števili), Ni preverjeno, Napačno | 21. 12. 2026 | [ADR-000123](odlocitve/ADR-000123.md), [B19](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Odgovor, ki je združljiv z zaokroženimi podatki naloge, velja za pravilnega | 20. 12. 2026 | [ADR-000118](odlocitve/ADR-000118.md) |
| Navedek dokaza Lean sme biti razlaga pravilnega odgovora kviza, nikoli vprašanje | 26. 11. 2026 | [ADR-000079](odlocitve/ADR-000079.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Strojno preverjena vsebina se jasno loči od strokovno pregledane; samodejni pregled ni nikoli prikazan kot odobritev strokovnjaka | 25. 11. 2026 | [ADR-000065](odlocitve/ADR-000065.md), [B19](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| »Preverjeno« ima en skupen pomen v vsem Evklidu; status ni nikoli močnejši od dokaza | 25. 11. 2026 | [ADR-000062](odlocitve/ADR-000062.md), [B19](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Inštruktor nikoli ne potrdi napačnega koraka in ne zavrne pravilnega; ob dvomu se vzdrži | 1. 11. 2026 | [ADR-000016](odlocitve/ADR-000016.md), [B20](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Kjer gre, pravilnost preveri program; model samo, če je potrebno | 30. 10. 2026 | [ADR-000011](odlocitve/ADR-000011.md), [B20](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Inštruktor

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Aplikacija ostane na sedanjem modelu; Sonnet 5.6 se januarja izmeri z zlatim naborom, zamenjavo odločiš na ločeni kartici | 30. 12. 2026 | [ADR-000149](odlocitve/ADR-000149.md) |
| Sprememba poziva inštruktorja: dva pregleda, meritev z zlatim naborom (3 zagoni prej in 3 potem) in tvoja kartica | 1. 12. 2026 | [ADR-000092](odlocitve/ADR-000092.md), [B16](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Inštruktor: največ 50 besed, izjemoma 150, skrajno 300; daljše samo s stikalom »Podrobna razlaga« | 27. 11. 2026 | [ADR-000081](odlocitve/ADR-000081.md), [B18](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Inštruktor predlaga pot, izbere učenec; vedno sme dobiti neposreden odgovor, vodeno razlago ali namige | 26. 11. 2026 | [ADR-000071](odlocitve/ADR-000071.md), [B18](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Osnovna šola ima enak pregled odgovorov z zmogljivejšim modelom kot srednja | 18. 11. 2026 | [ADR-000045](odlocitve/ADR-000045.md) |
| Besedila za stisko in nujno pomoč napišeš ali potrdiš ti | 6. 11. 2026 | [ADR-000027](odlocitve/ADR-000027.md), [B17](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Šibke točke učenca se zbirajo povsod, kjer rešuje naloge | 4. 11. 2026 | [ADR-000024](odlocitve/ADR-000024.md) |
| Odgovor inštruktorja se sme shraniti in ponovno uporabiti samo, če je dovoljkrat pregledan za točnost | 30. 10. 2026 | [ADR-000014](odlocitve/ADR-000014.md) |
| »Razloži podrobneje« je vedno na voljo; najprej cenejši model, zmogljivejši ob drugi prošnji | 29. 10. 2026 | [ADR-000008](odlocitve/ADR-000008.md) |
| Inštruktor predvideva ničelno predznanje teme; kar učenec pokaže, da zna, skrajša na opomnik | 29. 10. 2026 | [ADR-000006](odlocitve/ADR-000006.md), [B18](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Vsebina

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Fakultetne lekcije: najprej vsa fizika na UL FMF (88 tem); vsaka fakultetna tema ima referenčni material v učbeniku | 29. 12. 2026 | [ADR-000154](odlocitve/ADR-000154.md) |
| Vsaka tema ima v učbeniku tudi referenčni material | 29. 12. 2026 | [ADR-000142](odlocitve/ADR-000142.md) |
| Fakultetne lekcije: 237 tem, ki so v vsaj 5 programih (na vrsti po fiziki UL FMF); raven vsaj kot sedanje, dokazi Lean in skice sproti, primeri iz stroke študentov; piše jih koordinator B, vsaka nova lekcija na kartici (izjema: fizika UL FMF) | 24. 12. 2026 | [ADR-000140](odlocitve/ADR-000140.md) |
| Lekcije dobijo več ilustracij in interaktivnih skic; najprej Nihanje in Lipidi, vsaka združitev na tvoji kartici (popravki s stalnega dovoljenja ADR-000168 brez nje) | 23. 12. 2026 | [ADR-000135](odlocitve/ADR-000135.md) |
| »Podobna naloga« je samo iz iste šole (ponovitev nižjega letnika iste šole da, osnovna šola za dijaka ne) | 26. 11. 2026 | [ADR-000078](odlocitve/ADR-000078.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsa matematika je izrisana (KaTeX), nikoli surov zapis | 25. 11. 2026 | [ADR-000063](odlocitve/ADR-000063.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Novi ali spremenjeni prevodi samo v 6 živih jezikih (sl, en, de, hr, it, hu); drugi so zamrznjeni, dokler jih ne odmrzneš | 24. 11. 2026 | [ADR-000053](odlocitve/ADR-000053.md), [B32](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Naloge pol NPZ in mature se ne prepisujejo dobesedno; vzame se samo struktura | 30. 10. 2026 | [ADR-000010](odlocitve/ADR-000010.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Besedila v aplikaciji so naravna in brez nerodnih izrazov (Besedila) | 30. 10. 2026 | [ADR-000009](odlocitve/ADR-000009.md) |
| Lekcije imajo raznoliko obliko in niso monotone; brez slik iz znakov | 29. 10. 2026 | [ADR-000007](odlocitve/ADR-000007.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Lekcije in drugo vsebino pišeta in pregledujeta samo Opus ali Fable, nikoli Sonnet ali Haiku | 29. 10. 2026 | [ADR-000004](odlocitve/ADR-000004.md), [B21](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Videz in uporaba

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Nova ikona na ploščici (.ic) potrebuje 3D sliko (docs/oblikovanje.md »Globina«); kartice in gumbi brez lastnih senc. | 30. 12. 2026 | [ADR-000163](odlocitve/ADR-000163.md) |
| Sedanja navigacija ostane; videz sloga Čist je »Globina« (ADR-000163) *Razlaga koordinatorja (ne beseda j):* zavrnjenih predlogov (»Elementi«, pet mest) niti ne predlagajo znova brez prošnje j | 24. 12. 2026 | [ADR-000139](odlocitve/ADR-000139.md) |
| Ležeč iPad in večji zasloni na dotik imajo postavitev računalnika | 10. 12. 2026 | [ADR-000113](odlocitve/ADR-000113.md) |
| Kalkulator kaže ničle periodičnih funkcij s π (ne v stopinjah), označi radiane, računa z enotami in ima iskanje po formulah in orodjih, urejenih po predmetih | 28. 11. 2026 | [ADR-000082](odlocitve/ADR-000082.md) |
| Vsak klik odpre takoj, razen kjer to ni mogoče | 15. 11. 2026 | [ADR-000040](odlocitve/ADR-000040.md), [B32](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Drsniki vrednosti: korak 1/10.000, prikaz na 2 decimalki, cela števila samo, kjer je treba | 12. 11. 2026 | [ADR-000038](odlocitve/ADR-000038.md) |
| Nič se ne pomika vstran: formula se prilagodi širini zaslona (najprej se pomanjša, nato zloži v več vrstic); brez malih drsnikov s puščicama ▲▼ | 12. 11. 2026 | [ADR-000037](odlocitve/ADR-000037.md), [B32](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Aplikacija se odpre na zadnjem zaslonu; na Učno pot samo po več kot 12 urah | 8. 11. 2026 | [ADR-000028](odlocitve/ADR-000028.md) |
| Vse platforme imajo enak videz in delovanje; kar zna splet, zna aplikacija | 4. 11. 2026 | [ADR-000021](odlocitve/ADR-000021.md), [B32](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Na zaslonih na dotik samo Evklidova tipkovnica; sistemska samo pri prijavi | 1. 11. 2026 | [ADR-000017](odlocitve/ADR-000017.md) |
| Uporabnik se prijavi samo enkrat; zaslon za izbiro profila samo pri več profilih | 30. 10. 2026 | [ADR-000013](odlocitve/ADR-000013.md) |

## Objava

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Prevod v angleščino se objavi takoj po združitvi; vse drugo ponoči *Razlaga koordinatorja (ne beseda j):* Da »takoj« velja samo za prevod v angleščino in pomeni izjemo od nočne objave, je razlaga koordinatorja iz prejšnjih treh sporočil j; prav tako oznaka [nujno] in združevanje delov v čim manj objav. | 30. 12. 2026 | [ADR-000167](odlocitve/ADR-000167.md) |
| Objava samo ponoči med 3. in 5. uro (Ljubljana), za vse niti obeh profilov; `[nujno]` in ročni zagon takoj; vrnitev na prejšnjo različico z enim klikom | 10. 12. 2026 | [ADR-000111](odlocitve/ADR-000111.md), [B10](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Produkcijske spremembe se uvajajo postopno, z možnostjo hitre vrnitve na prejšnjo različico *Razlaga koordinatorja (ne beseda j):* združljivo z eno nočno objavo (ADR-000111) – postopnost dajejo stikala, ki so privzeto izklopljena (ADR-000044), vrnitev pa postopek v docs/objava.md | 26. 11. 2026 | [ADR-000159](odlocitve/ADR-000159.md) |

## Denar in stroški

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Brezplačni paket je brez oglasov **Potrditev: NEPREVERJENO** | NEPREVERJENO | [ADR-000150](odlocitve/ADR-000150.md) |
| Marža po dveh pravilih: A = najslabša bruto marža enote vsakega paketa vsaj 69,4 % z vsemi stroški in DDV; B = čisti dobiček vsaj 20 % prihodkov pri vsaj 500 plačnikih | 2. 12. 2026 | [ADR-000096](odlocitve/ADR-000096.md), [B13](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsi vidijo cene v evrih, dokler država kupca ni zanesljivo znana | 26. 11. 2026 | [ADR-000077](odlocitve/ADR-000077.md) |
| Brez tebe se ne porabi noben denar; vsaka plačana meritev ima trdo mejo in poročilo o ceni | 10. 11. 2026 | [ADR-000031](odlocitve/ADR-000031.md), [B14](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Brez mikrotransakcij; cene se spremenijo samo na tvoji kartici | 4. 11. 2026 | [ADR-000022](odlocitve/ADR-000022.md), [B13](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Samo odprta orodja in licence, nič, kar bi Evklid privezalo na enega ponudnika | 31. 10. 2026 | [ADR-000015](odlocitve/ADR-000015.md) |

## Pilot

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Član pilota najprej potrdi e-naslov in reši začetni preizkus brez pomoči; ni zid (»Pozneje« pelje naprej); v pilotu ni ponudb in nakupov, strošek AI kriješ ti | 23. 12. 2026 | [ADR-000130](odlocitve/ADR-000130.md), [B28](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Plačane meritve in začetek pilota počakajo, da je AI spet na voljo (predvidoma januarja) | 9. 12. 2026 | [ADR-000107](odlocitve/ADR-000107.md) |
| Konec pilota 31. 1. 2027 | 1. 12. 2026 | [ADR-000093](odlocitve/ADR-000093.md), [B26](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Za drugo fazo pilota pripravi možnost primerjalne skupine | 26. 11. 2026 | [ADR-000160](odlocitve/ADR-000160.md) |
| Pilot se ne začne, dokler je odprta resna napaka (P0 ali P1) | 26. 11. 2026 | [ADR-000074](odlocitve/ADR-000074.md), [B27](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Zaprt pilot samo s polnoletnimi kandidati za maturo | 25. 11. 2026 | [ADR-000060](odlocitve/ADR-000060.md), [B25](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Poročanje

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Videi za omrežja so vedno pravi posnetki Evklida in njegovih funkcij | 3. 12. 2026 | [ADR-000099](odlocitve/ADR-000099.md) |
| Pri vsaki meritvi piše »večje je boljše«, »manjše je boljše« ali pričakovana vrednost, in cilj | 3. 12. 2026 | [ADR-000098](odlocitve/ADR-000098.md) |
| Dokazi, ne domneve; povej, česa nisi preveril; načrtovano ni dokončano | 1. 12. 2026 | [ADR-000091](odlocitve/ADR-000091.md), [B40](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Meritve imajo velikost vzorca, imenovalec in 95-% interval | 26. 11. 2026 | [ADR-000072](odlocitve/ADR-000072.md), [B41](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Posnetki zaslona so vedno priloženi neposredno v sporočilu v niti | 12. 11. 2026 | [ADR-000039](odlocitve/ADR-000039.md) |
| Piši slovensko, kratko in preprosto; j ni programer | 10. 11. 2026 | [ADR-000032](odlocitve/ADR-000032.md), [B39](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Zasebnost in varnost

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Mikrofon in prepis zvezka za iskanje sta pod 15 let izklopljena, dokler ju ne vklopi starš | 9. 12. 2026 | [ADR-000106](odlocitve/ADR-000106.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Zunanji varnostni pregled je pogoj pred javno komercialno objavo | 26. 11. 2026 | [ADR-000158](odlocitve/ADR-000158.md) |
| Meritve uporabe so samo anonimne ali psevdonimizirane, po GDPR in s posebnim varstvom mladoletnih | 26. 11. 2026 | [ADR-000070](odlocitve/ADR-000070.md), [B23](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Obvestilo staršem o stiski samo pri otroku, mlajšem od 15 let, in samo za izbrane vrste | 25. 11. 2026 | [ADR-000064](odlocitve/ADR-000064.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Skrite naloge meritev so v repozitoriju samo šifrirane; ključ ima samo j | 19. 11. 2026 | [ADR-000047](odlocitve/ADR-000047.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Roki hrambe: šola brez pogodbe 2 leti po zadnjem stiku, s pogodbo 10 let; nakup 5 let; dogodki 90 dni; izvirniki priprave na test do 30 dni po testu | 18. 11. 2026 | [ADR-000043](odlocitve/ADR-000043.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Ime otroka nikoli k ponudniku AI | 18. 11. 2026 | [ADR-000042](odlocitve/ADR-000042.md), [B18](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Pravna besedila so do pregleda pravnika označena kot osnutek in niso v iskalnikih; o spremembah zasebnosti uporabnike obvesti obvestilo v aplikaciji | 16. 11. 2026 | [ADR-000041](odlocitve/ADR-000041.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Besedilo zapiskov se shrani samo, če učenec to izrecno izbere | 10. 11. 2026 | [ADR-000034](odlocitve/ADR-000034.md), [B24](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Prednost in zamrznitve

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Prevod celega Evklida v angleščino je prednostna naloga; vsebino (tudi lekcije) po pregledu združi in objavi nit za prevod *Razlaga koordinatorja (ne beseda j):* Obseg »vse« = cela aplikacija za učenca je razlaga koordinatorja. | 30. 12. 2026 | [ADR-000164](odlocitve/ADR-000164.md) |
| Laboratorij se nadaljuje po načrtu boljših modelov (organi v 15 lekcij, pet fotografskih poskusov); vsaka združitev na tvoji kartici (popravki s stalnega dovoljenja ADR-000168 brez nje) | 24. 12. 2026 | [ADR-000136](odlocitve/ADR-000136.md), [B30](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| 3D svet, atlas in mikroskop: najprej najšibkejši modeli, cilj čim večja natančnost; vsaka združitev na tvoji kartici (popravki s stalnega dovoljenja ADR-000168 brez nje) | 22. 12. 2026 | [ADR-000126](odlocitve/ADR-000126.md), [B30](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Zvezek je na voljo vsem uporabnikom (izjema od zamrznitve) | 9. 12. 2026 | [ADR-000108](odlocitve/ADR-000108.md) |
| Lean se nadaljuje za vse dele Evklida, kjer je smiselno: najprej lekcije matematike, nato fakulteta, fizika in kemija | 7. 12. 2026 | [ADR-000101](odlocitve/ADR-000101.md), [B30](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Zamrznjeno razen popravkov napak: mednarodni izpiti, 26 jezikov, aplikacija Expo, igre. Odpre jih samo tvoja nova odločitev, nič se ne briše | 1. 12. 2026 | [ADR-000095](odlocitve/ADR-000095.md), [B30](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Prednost: inštruktor, matematična pravilnost, kalkulator, Vadnica, matura, UX na telefonu, računalniku in iPadu | 1. 12. 2026 | [ADR-000094](odlocitve/ADR-000094.md), [B31](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Kakovost, zanesljivost in povezanost obstoječega pred novimi funkcijami; novega vmesnika ne dodajaj, izboljšaj obstoječega | 26. 11. 2026 | [ADR-000073](odlocitve/ADR-000073.md), [B29](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md), [B32](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| 3D modele vidiš šele, ko jih dva ocenjevalca ocenita vsaj z 9,5 od 10; odprte licence, najprej popravki, nato prikaz *Razlaga koordinatorja (ne beseda j):* od 22. 12. 2026 j na karticah potrjuje tudi vmesne kroge pod 9,5 (#1625 z oceno 8,7, #1637 z 8,6), zato mu niti pokažejo tudi te; 9,5 ostaja cilj | 10. 11. 2026 | [ADR-000033](odlocitve/ADR-000033.md) |

## Razvojna orodja

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Za prevod v angleščino omejitev na 2 pomočnika ne velja; drugod ostane | 30. 12. 2026 | [ADR-000165](odlocitve/ADR-000165.md) |
| Vsaka trajna odločitev se zapiše takoj, z razlogom, virom in potrditvijo; stanje dela sproti in pred kompakcijo ali predajo. Naloga ni končana, dokler niso posodobljeni dokumentacija, odločitve, dokazi in zapis dela. Velja za vse niti, pomočnike in prihodnje koordinatorje *Razlaga koordinatorja (ne beseda j):* koordinator B po ločenem naročilu j (30. 12.) trajno vzdržuje pregled stanja profila B; orodja in register so skupni in jih gradi nit projektnega spomina | 30. 12. 2026 | [ADR-000146](odlocitve/ADR-000146.md) |
| Največ 2 pomočnika (agenta) naenkrat na nit, tudi pri lekcijah | 29. 12. 2026 | [ADR-000143](odlocitve/ADR-000143.md), [B15d](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Privzeto Sonnet 5.6; Opus 5.6 za 3D, lekcije in drugo vsebino ter preglede. Modeli, ki jih kliče aplikacija, se s tem ne spremenijo *Razlaga koordinatorja (ne beseda j):* matematike j ob tem ni omenil; ostane pri Opusu po pravilu s 7. 12. (D206) | 22. 12. 2026 | [ADR-000129](odlocitve/ADR-000129.md), [B15c](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Vsako noč tečejo testi brez brskalnika z navideznimi datumi (konec februarja, silvestrovo, novo leto, premik ure) | 20. 12. 2026 | [ADR-000121](odlocitve/ADR-000121.md) |
| Vsak ponedeljek zjutraj največ 3 predlogi izboljšav delovnega toka, vsak na kartici | 20. 12. 2026 | [ADR-000120](odlocitve/ADR-000120.md) |
| Wiki za razvoj je mapa `docs/` (Obsidian, telefon, iPad, splet) | 20. 12. 2026 | [ADR-000119](odlocitve/ADR-000119.md) |
| Ko nit čaka nate, konča potezo in stanja ne preverja v zanki | 25. 11. 2026 | [ADR-000069](odlocitve/ADR-000069.md), [B5](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Kodo na veji piše en agent naenkrat; vzporedno samo pregledovalci, razen če izrecno naročiš več piscev | 25. 11. 2026 | [ADR-000066](odlocitve/ADR-000066.md), [B35](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Nit z več kot ~200 tisoč žetoni konteksta napiše predajo in nadaljuje v novi niti | 3. 11. 2026 | [ADR-000019](odlocitve/ADR-000019.md), [B38](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Koda in zgradba

| Navodilo | Velja od | Odločitev |
|---|---|---|
| Koda je v mapah po področjih; nova datoteka ima največ 1.500 vrstic, velike ne smejo rasti | 9. 12. 2026 | [ADR-000109](odlocitve/ADR-000109.md) |
| Priprava na test iz zapiskov je nadgradnja obstoječe Priprave na test, ne nov razdelek | 24. 11. 2026 | [ADR-000055](odlocitve/ADR-000055.md) |
| PR z novim modulom pove, kaj nadomesti ali zakaj nič ne more; zemljevid kode se osveži vsak mesec | 19. 11. 2026 | [ADR-000046](odlocitve/ADR-000046.md), [B12](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |
| Nova funkcija s stroškom ali tveganjem je za stikalom `EVKLID_*`, privzeto izklopljena; vklop odločiš ti po meritvi | 18. 11. 2026 | [ADR-000044](odlocitve/ADR-000044.md) |
| Aplikacija se imenuje Evklid; ime pride iz `brand.json`, stara imena samo v združljivostni kodi | 29. 10. 2026 | [ADR-000001](odlocitve/ADR-000001.md) |

## Ne velja več

| Prej | Zamenjano z |
|---|---|
| [ADR-000166](odlocitve/ADR-000166.md) Samo 30. 12. 2026: omejitev na 2 pomočnika ne velja v nobeni niti (30. 12. 2026) | preklicano brez naslednice |
| [ADR-000125](odlocitve/ADR-000125.md) Izboljšave v kodi samo zapisane v wikiju, združitev na kartici (22. 12. 2026) | [ADR-000144](odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice (30. 12. 2026) |
| [ADR-000124](odlocitve/ADR-000124.md) Brez omejitve števila pomočnikov (21. 12. 2026) | [ADR-000143](odlocitve/ADR-000143.md) Največ 2 pomočnika naenkrat na nit (29. 12. 2026) |
| [ADR-000112](odlocitve/ADR-000112.md) Koordinator B objavlja takoj po zelenih testih (10. 12. 2026) | [ADR-000111](odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro (10. 12. 2026) |
| [ADR-000103](odlocitve/ADR-000103.md) Sonnet samo za mehansko delo (7. 12. 2026) | [ADR-000129](odlocitve/ADR-000129.md) Niti: privzeto Sonnet 5.6, Opus 5.6 za zahtevno (22. 12. 2026) |
| [ADR-000102](odlocitve/ADR-000102.md) Največ en pomočnik naenkrat (7. 12. 2026) | [ADR-000124](odlocitve/ADR-000124.md) Brez omejitve števila pomočnikov (21. 12. 2026) |
| [ADR-000089](odlocitve/ADR-000089.md) Ena nit za UI/UX (profil B) (1. 12. 2026) | [ADR-000141](odlocitve/ADR-000141.md) UI/UX ima profil A (29. 12. 2026) |
| [ADR-000061](odlocitve/ADR-000061.md) Štirje statusi: formalno dokazano, računsko preverjeno, nepreverjeno, ni uspelo (25. 11. 2026) | [ADR-000123](odlocitve/ADR-000123.md) Štiri stopnje preverjanja: Preverjeno, Delno preverjeno, Ni preverjeno, Napačno (21. 12. 2026) |
| [ADR-000059](odlocitve/ADR-000059.md) Vse zadržano delo odmrznjeno (25. 11. 2026) | [ADR-000095](odlocitve/ADR-000095.md) Zamrznjena področja (1. 12. 2026) |
| [ADR-000058](odlocitve/ADR-000058.md) Ena koordinacijska nit na profil prejme vse odločitve (25. 11. 2026) | [ADR-000084](odlocitve/ADR-000084.md) O delu niti vpraša ta nit na svoji kartici (1. 12. 2026) |
| [ADR-000057](odlocitve/ADR-000057.md) Nič se ne združi v main brez kartice j (25. 11. 2026) | [ADR-000144](odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice (30. 12. 2026) |
| [ADR-000056](odlocitve/ADR-000056.md) Združitev kalkulatorja samo na kartici j (25. 11. 2026) | [ADR-000144](odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice (30. 12. 2026) |
| [ADR-000052](odlocitve/ADR-000052.md) Objava takoj po zelenih testih (24. 11. 2026) | [ADR-000111](odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro (10. 12. 2026) |
| [ADR-000051](odlocitve/ADR-000051.md) ChatGPT kot revizor, njegove najdbe v register (23. 11. 2026) | [ADR-000105](odlocitve/ADR-000105.md) ChatGPT je recenzent, ne avtor; njegov pregled ni obvezen (8. 12. 2026) |
| [ADR-000050](odlocitve/ADR-000050.md) Sprememba poziva: en zagon meritve (21. 11. 2026) | [ADR-000092](odlocitve/ADR-000092.md) Sprememba poziva: dva pregleda, 3 zagoni prej in 3 potem, kartica (1. 12. 2026) |
| [ADR-000048](odlocitve/ADR-000048.md) Objava ponoči (19. 11. 2026) | [ADR-000052](odlocitve/ADR-000052.md) Objava takoj po zelenih testih (24. 11. 2026) |
| [ADR-000036](odlocitve/ADR-000036.md) Konec pilota 15. 12. 2026 (11. 11. 2026) | [ADR-000093](odlocitve/ADR-000093.md) Konec pilota 31. 1. 2027 (1. 12. 2026) |
| [ADR-000035](odlocitve/ADR-000035.md) Pilot s 4. letnikom (11. 11. 2026) | [ADR-000060](odlocitve/ADR-000060.md) Zaprt pilot samo s polnoletnimi kandidati za maturo (25. 11. 2026) |
| [ADR-000029](odlocitve/ADR-000029.md) Nit sme navaden PR združiti sama po enem pregledu (10. 11. 2026) | [ADR-000057](odlocitve/ADR-000057.md) Nič se ne združi v main brez kartice j (25. 11. 2026) |
| [ADR-000025](odlocitve/ADR-000025.md) Marža vedno vsaj 75 % (6. 11. 2026) | [ADR-000096](odlocitve/ADR-000096.md) Marža po pravilih A in B (2. 12. 2026) |
| [ADR-000018](odlocitve/ADR-000018.md) Zunaj lekcij največ 2 pomočnika na nit (3. 11. 2026) | [ADR-000102](odlocitve/ADR-000102.md) Največ en pomočnik naenkrat (7. 12. 2026) |
| [ADR-000012](odlocitve/ADR-000012.md) Tedenske igre po glasovih, gradnja po izbiri j (30. 10. 2026) | [ADR-000095](odlocitve/ADR-000095.md) Zamrznjena področja (1. 12. 2026) |

## Kako se ta stran posodablja

Nit odločitev zapiše z `node scripts/spomin.mjs odlocitev` ([kako](spomin/ZACNI-TUKAJ.md)); ta stran in [Odločitve](Odlocitve.md)
nastaneta samodejno. CI ne spusti PR, v katerem sta zastareli.

## Glej tudi

- [Koordinacija](../koordinacija.md): lastništvo datotek in kaj sme nit sama
- [Odločitve](Odlocitve.md): kdaj je bilo kaj odločeno in zakaj
- [Zavrnjene rešitve](spomin/ZAVRNJENE-RESITVE.md): kaj smo že poskusili ali zavrnili
- [Pot spremembe](Pot-spremembe.md): kje v poti spremembe pride tvoja kartica
