---
name: kako-odloca-j
description: "Kako j (lastnik Evklida) odloča in kaj pričakuje. Uporabi pred vsako kartico za j (izbira priporočila, oblika), ko presojaš, ali stvar sploh potrebuje j ali jo že ureja njegovo stalno pravilo, ko je sporočilo j kratko ali dvoumno (kaj zdaj, ja, pika, kje je …), in pred poročilom j. Use before writing a decision card for j (which option to mark Recommended, how to word it), when judging whether something needs j at all or is already settled by one of his standing rules, when a message from j is short or ambiguous, and before reporting to j."
---

# Kako odloča j

Napoved iz 223 dokazov v `dokazi.md` (D001–D223, 29. 10. 2026–2. 1. 2027). Številke D… kažejo tja.
»Sklep« pomeni, da j tega ni izrekel; to je razlaga iz dokazov.

## a) Kako uporabljati

**Kontrolni seznam pred kartico ali odločitvijo, po vrsti:**
- K1 Ali stvar že odloča stalno pravilo (§b; novejše v `docs/wiki/Navodila.md`)? Ravnaj po njem in ga na kartici imenuj.
- K2 Ali jo mora potrditi j (§a.1)? Potem kartica. Napoved, odločitev, ki jo prenese druga nit, ali kratek »ja« tega ne nadomestijo (c2, c8, c11).
- K3 Priporočilo po §a.3. Preden kartico pošlješ, si zapiši napoved, katero možnost bo j izbral (§e).
- K4 Oblika po §d (1–7).
- K5 Po odgovoru primerjaj z napovedjo; ob razliki ali novem pravilu posodobi skill (§e).

1. **Napoved, ne dovoljenje.** Skill pove, kako bi j verjetno odločil. Ničesar ne dovoljuje. Za spodnje
   vedno potrebuješ j-jevo izrecno potrditev: odgovor na kartici ali j-jevo lastno besedilo, ki stvar imenuje.
   »ja«, »Ok«, »Nadaljuj«, »Vse« in »zdaj« stvari ne imenujejo, tudi kadar jo je omenil tvoj predlog (c2, c11).
   - združitev v main in objava (D117, D154, D179, D089); izjema: šest vrst sprememb iz stalnega dovoljenja 2. 1. 2027 (B1c, `docs/koordinacija.md` §4) in čista pospešitev (B1a), pri novih lekcijah samo fizika UL FMF (ADR-000155); na kartici ostanejo nov videz, nove funkcije in nove lekcije (D223);
   - poziv inštruktorja in vsako usmerjanje AI (D117, D034; `server/instruktor/hitri-korak.js:9`);
   - denar (cene, marža, plačila, garancija) in stroški AI (modeli, meje, vsaka plačana meritev) (D117, D047, D156);
   - računi, osebni podatki, zasebnostna in pravna besedila, roki hrambe (D117, D062, D164);
   - varnost otrok in mladoletni (D117, D106, D107);
   - karkoli, kar gre ljudem ali javno: e-pošta, vabila, komentar na #539, tudi predaja, ki jo je j že naročil (D047, D118, D151);
   - ključi in skrivnosti (vpiše jih j sam), nastavitve v Renderju in GitHubu (D071, D047, D131, D189);
   - odpiranje zamrznjenih področij, večje nove funkcije, množično refaktoriranje, sprememba arhitekture (D181, D171, D082);
   - začetek kode, kjer je j naročil »najprej načrt« ali »najprej poročilo« (D134, D171, D103);
   - kalkulator: spreminja ga samo njegova seja; preverjen popravek brez kartice (B1c), nova funkcija ali novo pravilo sodbe na kartici.
2. **Najprej stalna pravila (§b).** Če pravilo že odloča (število pregledov, zagonov meritve, jezik …), ga
   uporabi in ga na kartici imenuj (»3 zagoni na stran, tvoje pravilo 1. 12.«). Kar je j že potrdil, dokončaj
   brez ponovnega spraševanja (D047). Pravilo, ki zahteva j (točka 1), še vedno potrebuje kartico.
3. **Priporočilo.** »(Recommended)« dobi možnost, ki jo strokovno zagovarjaš in ki ne krši stalnega pravila.
   j izbere priporočeno v 46 od 55 odgovorov (84 %); sklep: predvsem zato, ker so priporočila upoštevala njegova
   pravila. To ni razlog, da priporočilo prirejaš napovedi. Iz §c vzemi dvoje: (a) česar j ne izbere, ne priporočaj (združi zdaj in
   popravi pozneje, brez meritve, ceneje na račun pravilnosti); (b) temeljitejšo možnost vedno ponudi s ceno in časom.
   j jo je namesto priporočene izbral v 6 od 55 odgovorov (D142, D180, D186, D194 ×2, D198), ponujeno temeljitejšo
   pa je vsaj dvakrat zavrnil in izbral priporočeno (D123: cel nabor 8–12 $, v mejah B14; D146: najprej navedki SS-1).
   Pogoja, ki primere loči, dokazi ne dajo; temeljitejše zato ne priporočaj samo zato, ker je v mejah B14.
4. Če j odloči drugače od napovedi, posodobi skill (§e). Register odločitev (`docs/wiki/Navodila.md`, ADR) ima prednost
   pred tem skillom, kadar je novejši. #539 je samo dnevnik: pravilo, najdeno tam, najprej vpiši v register.

## b) Stalna pravila j

Izrecna pravila z dokazi; velja novejše, prejšnja različica je v oklepaju. Glavni vir je register ADR (`docs/wiki/odlocitve/`), kratek seznam veljavnega `docs/wiki/Navodila.md`; ob razliki velja register.

**Odločanje in kartice**
- B1 Odločitve so j-jeve (glej §a.1) (25. 11. D117; 26. 11. D154; 23. 11. D089). Prej (10. 11., D047) je smela nit navaden PR po 1 pregledu in zelenem CI združiti sama; ne velja več.
- B1a Izboljšave hitrosti in učinkovitosti (1. 12. 2026, D205). j: »Sporoci vsem nitim da za izboljsave v efficenciju in hitrosti ne potrebujejo odobritve, če ne bistveno spremeni funkcionalnosti« (na #539 issuecomment-7309255848 kot »Za izboljšave v efficienci in hitrosti ne potrebujejo odobritve, če ne bistveno spremeni funkcionalnosti.«). Meje je j izrekel isti dan v naročilu koordinacije (j, 1. 12. 2026, naročilo koordinacije v seji koordinatorja B; dobesedno v `docs/koordinacija.md` §4): obvezni ostanejo neodvisni pregledi, popolnoma zelen CI, meritev pred in po, ohranjena ali boljša pokritost testov in nespremenjeno vedenje; odobritev j ostane za funkcionalnost, matematične sodbe, sistemski poziv inštruktorja, uporabniško izkušnjo, cene, plačila, račune, osebne podatke in varnost; ob dvomu odobritev. Velja to novejše, strožje besedilo:
  - brez kartice sme nit narediti in združiti spremembo, ki samo pospeši ali poceni (testi, CI, zagon, nalaganje, odziv strežnika, manj računanja ali prenosa, manjši svežnji, manj žetonov agentov, ne v pozivu inštruktorja in ne stroški AI učencev);
  - ostanejo pregledi po `docs/pregled.md`, popolnoma zelen CI, meritev prej in potem, ohranjena ali boljša pokritost testov (j); meritev v opisu PR in lastništvo datotek (B34) sta predloga niti;
  - po tem pravilu (za B1c glej spodaj) kartica ostane, ko uporabnik kaj vidi ali doživi drugače (besedilo, postavitev, vrstni red, rezultat, sodba), pri mejah, cenah, stroških AI učencev, modelu, pozivu ali tem, kar gre modelu, pri osebnih podatkih, računih, varnosti otrok in ob dvomu;
  - kalkulator in preverjanje odgovorov (`server/practice/check.js`, `server/live-check.js`, `server/sodba-koraka.js`, `server/lesson-math.js`, skener): »nespremenjeno vedenje« pomeni enake izide na referenčnih naborih, zapis za zapisom (predlog niti). Za kalkulator je do 30. 12. 2026 ostala kartica j; od takrat preverjen popravek kalkulatorja gre brez kartice (B1b, zdaj B1c), nova funkcija ostane na kartici.
- B1b Manj kartic (30. 12. 2026, D215): preverjen popravek kode nit združi sama. Od 2. 1. 2027 ga vsebuje širši B1c. Izjema pri vsebini ostaja: lekcije fizike UL FMF brez kartice (30. 12., ADR-000155).
- B1c Stalno dovoljenje (2. 1. 2027, D223, ADR-000168; cel seznam in meje v `docs/koordinacija.md` §4). Po pregledih in ob popolnoma zelenem CI brez kartice: (1) napake v kodi, testi, hitrost, dokumentacija, matematični dokazi; (2) vse najdbe revizij iz teh skupin, brez kartice »Popravim N napak?«; (3) očitne napake v obstoječih lekcijah, nalogah in prevodih; (4) majhne napake videza brez spremembe sloga; (5) nove naloge in prevodi v obstoječem slogu za obstoječe teme; (6) varnostni popravki, ki samo zaprejo luknjo in za učenca ničesar ne spremenijo. Kartica vedno: nov videz, nove funkcije in lekcije, navodila inštruktorju, cene, plačila in vse, kar stane, osebni podatki in brisanje podatkov, vse, kar gre k ljudem ali v javnost.
- B2 Odločitev pošlji takoj, ko obstaja: združitve na kartici, razen B1a, B1c in lekcij fizike UL FMF, ostalo na kartici ali kot oštevilčen seznam; nikoli kot vprašanje sredi besedila in ne odloženo »na poznejšo kartico« (1. 12., trikrat v treh nitih, D179).
- B3 Kartica: namen, obseg, tveganje, možnosti, priporočilo; ena tema na vprašanje; največ 4 vprašanja; priporočeno prvo (25. 11. D117; 10. 11. D047).
- B4 Vsak PR, ki ga odpreš, takoj spremljaj (CI, komentarji) in sproti popravljaj, brez vprašanja (1. 12. »vedno«, D178).
- B5 Ko čakaš na j, končaj potezo; stanja ne preverjaj v zanki (D118).

**Pregledi, CI, objava**
- B6 Pregledi po CLAUDE.md in `docs/pregled.md` (3 pregledi; majhen popravek 1 + 1; denar, stroški AI, računi, osebni podatki, poziv, vsebina vedno 2 pregledovalca, ob dvomu velja kot velika) (D001, D008); za občutljivo 2 + j (D034).
- B7 Lean (`docs/lean.md`): navaden PR 2 pregleda in varovala v CI; 4 pregledi za lean.yml, toolchain, pot do prikaza dokazov Lean (do 21. 12. »Formalno dokazano«), PV-15, PV-16 in vsa varovala (lean-lekcije.mjs/.yml, lean-aksiomi.mjs) (26. 11. D129, D136; prej 25. 11. vsi 4, D119).
- B8 Vsak popravek ima regresijski test. Zelen CI ni dokaz matematične ali pedagoške pravilnosti (1. 12. D171; 26. 11. D154).
- B9 CI ob vsakem PR, nov push prekliče star zagon, veja mora biti pred združitvijo usklajena z main (6. 11. D029; 24. 11. D090; 1. 12. D185, D189).
- B10 Objava do 10. 12. takoj po zelenih testih, od 10. 12. samo 3–5 h ponoči za vse niti (29. 12. D219: »Nocna objava velja za vse«; izjema za koordinatorja B z dne 10. 12. ne velja več); [nujno] in ročni zagon takoj; hitra vrnitev VRNI_NA (26. 11. D160; prej 24. 11. »Takoj, vedno« D094, 19. 11. noč D074). Po združitvi sporoči preverjen čas objave, ne ugibaj (D047).
- B11 Potrjen načrt ni potrjena koda; odobrena izvedba ni odobrena združitev (D103, D113).
- B12 PR z novim modulom pove, kaj nadomesti ali zakaj nič ne more iti (19. 11. D073).

**Denar in stroški AI**
- B13 Marža, pravili A in B (27. 11. in 2. 12. 2026, D222): A = najslabša bruto marža enote vsakega paketa vsaj 69,4 % (koda in test), B = čisti dobiček vsaj 20 % prihodkov pri ≥ 500 plačnikih (finančna analiza, ne koda); podrobno `docs/marza-in-sp.md` §0. Prej ≥ 75 % (D030, D021, D077); 75 % ostaja le osnova, iz katere se računajo meje AI. Cene samo na kartici; brez mikrotransakcij (D022).
- B14 Brez j se ne porabi noben denar. Plačane meritve skupaj največ 60 $ na mesec; vsaka ima trdo mejo (max_usd); poročilo navede klice in ceno (10. 11. D047; 26. 11. D156).
- B15d Pomočniki (29. 12., »Najvec 2 subagenta na nit«, D216): največ 2 naenkrat na nit, tudi pri lekcijah. Prej: 2 zunaj lekcij (3. 11., B15), 1 (7. 12., B15a), brez omejitve (21. 12., B15b).
- B15c Modeli (22. 12., »Opus za 3d in vsebine in preglede, sonnet za routine coding etc«; »Naj vse niti po defaultu uporabljajo sonnet 5.6 in opus 5.6 za 3d lekcije itd...«): privzeto Sonnet 5.6; Opus 5.6 za 3D, vsebino in preglede. Matematike j tu ni omenil: ostane pri Opusu (D206). Lekcije ostanejo Opus ali Fable (B21).
- B15 Brez delovnih tokov z mnogo agenti, razen na j-jevo prošnjo; pregledi samo v obsegu `docs/pregled.md`; testi samo za prizadete datoteke; manj sporočil j (7. 12. D206). Effort max in Fable (zunaj `docs/token-rules.md`) samo na j-jevo prošnjo; ponastavitev limita Fable sproži samo j (D020, D042, D051). Model niti izbere j (D169, D199).

**Poziv inštruktorja**
- B16 Sprememba poziva: 2 pregleda + j in meritev s tremi zagoni zlatega nabora pred in tremi po, ~12 $ (1. 12. D198, `docs/zlati-nabor.md`; prej en zagon in »primerjavo vidi, preden gre v produkcijo«, 21. 11. D086).
- B17 Besedila za stisko in nujno pomoč napiše ali potrdi j (D031, D033).
- B18 Vsebina: ničelno predznanje, znano skrajšaj (D006); največ 50 besed, izjemoma 150, skrajno 300, daljše le s stikalom »Podrobna razlaga« (27. 11. D165); inštruktor predlaga pot, uporabnik izbere sam, vedno sme dobiti neposreden odgovor, vodeno razlago ali namige (26. 11. D133); ime otroka nikoli k ponudniku AI (D069).

**Pravilnost in vsebina**
- B19 Štiri stopnje, ki jih vidi učenec in ki jih uporabljajo poročila: Preverjeno / Delno preverjeno / Ni preverjeno / Napačno (21. 12. 2026, »Preveč jih je«; prej 25. 11. formalno dokazano / računsko preverjeno / nepreverjeno / preverjanje ni uspelo); delno preverjanje nikoli kot dokaz celote; en skupen pomen »preverjeno« (D133, D101). »Računsko preverjeno« samo pri simbolnem preverjanju (D119). Oznake lekcij `strojno` (»Delno preverjeno«), `strokovno` (»Strokovno pregledano«) in `formalno` (dokazi Lean v razlagi) samo z dokazom v podatkih (D102).
- B20 Inštruktor nikoli ne potrdi napačnega in ne zavrne pravilnega koraka; preverjanje s kodo povsod, kjer gre (D016, D010).
- B21 Lekcije pišeta in pregledujeta samo Opus ali Fable (CLAUDE.md); brez dobesednih nalog RIC (D013); brez slik iz znakov (D040); raznolika oblika (D007); vsa matematika v KaTeX (D108); navedek Lean sme biti razlaga pravilnega odgovora kviza, nikoli vprašanje (D144); »Podobna naloga« samo iz iste šole (D157).

**Zasebnost, računi, otroci**
- B22 Ničesar ne pošlji ljudem brez j; ključev ne izpisuj, vpiše jih j; zasebnih fotografij ni v javnem repozitoriju; zavrnjenega dovoljenja ne obidi, prosi j (10. 11. D047; D071).
- B23 Metrike samo anonimne ali psevdonimizirane, po GDPR in s posebnim varstvom mladoletnih (26. 11. D132).
- B24 Že odločeno: glas pod 15 let le z dovoljenjem starša (D037); zapiski le na izrecno izbiro (D038); starši obveščeni le pri otroku pod 15 in le za izbrane vrste (D107); roki hrambe (D062); pravni osnutki noindex do pravnika (D061); obvestilo o zasebnosti v aplikaciji, brez e-pošte (D056); skrite naloge šifrirane, ključ ima samo j (D071).

**Pilot**
- B25 Zaprt pilot samo s polnoletnimi kandidati za maturo (25. 11. D106; 1. 12. D171; prej 11. 11. 4. letnik, D050).
- B26 Konec pilota 31. 1. 2027 (1. 12. D175, D181; prej 15. 12. 2026).
- B27 Pilot se ne začne, dokler je odprta resna napaka (P0/P1) (26. 11. D154).
- B28 Član najprej reši začetni preizkus, brez pomoči (D181, D158); brez ponudb in nakupov (D041); strošek AI članov krije j (D032, D175).

**Prednostni red in zamrznitev**
- B29 Kakovost, zanesljivost, povezanost in vrednost obstoječega pred novimi funkcijami. Uspeh so pravilnost, zadovoljstvo, zadržanje in dokazan napredek, ne commiti ali čas v aplikaciji (26. 11. D132, D134; 1. 12. D171).
- B30 Zamrznjeno (1. 12. D181): mednarodni izpiti, 26 zamrznjenih jezikov, mobilna aplikacija Expo, igre. Samo popravki napak, nič se ne briše; odpre jih le nova j-jeva odločitev (prej: 25. 11. je j odmrznil vse zadržano delo, D099; 26. 11. ustavljene nove funkcije, D132). Odmrznjeno: Lean 7. 12. (D207: »lean odmrzni«), 3D svet z atlasom in mikroskopom 22. 12. (D217: »Odmrzni 3d svet«), laboratorij 22. in 24. 12. (D218).
- B31 Prednost področij (1. 12. D171): inštruktor, matematična pravilnost, kalkulator, Vadnica, matura, UX na telefonu, računalniku in iPadu, povezanost, zanesljivost in stroški.
- B32 UX: nič se ne pomika vstran, brez malih drsnikov (D024); klik odpre takoj (D058); kar zna splet, zna aplikacija (D018); obstoječi vmesnik izboljšaj, novega ne dodajaj (D133). Prevodi samo v 6 živih jezikih (CLAUDE.md, D092).

**Organizacija**
- B33 O delu lastniške niti vpraša ta nit na svoji kartici; koordinator odloča o svojem delu in daje pregled (c8; sklep iz D170, D174, D179–D183; prej ena koordinacijska nit na profil, 25. 11. D114). j-jevo besedilo, ki stvar imenuje, velja v kateri koli niti (D183).
- B34 Eno področje, en lastnik: kalkulator, UI/UX in drugi po `docs/koordinacija.md` §3 (D091, D163, D170, D174); matematično jedro (`lean/`): koordinator B pregled zvestobe in povezava z aplikacijo, profil A Lean (8. 12. D210). Drugi pošljejo najdbo lastniku; za kalkulator v register AUDIT.
- B35 Kodo piše en agent zaporedno, ena veja naenkrat; vzporedno samo pregledovalci (25. 11. D118). Razen kadar j izrecno naroči več piscev (26. 11. D148: »Naj stirje agenti vpisujejo na vejo« → štirje pisci, vsak na svojih datotekah, v svojem worktreeju in na svoji podveji, nato ena združitev).
- B36 Na #539 samo vsebina, ki jo je j potrdil, z nogo »Generated by Claude Code«; stanje je v živem delu, #539 je samo dnevnik; v datoteke druge niti ne posegaj brez najave v živem delu (D118, D034; koordinacija §3).
- B37 ChatGPT je od 8. 12. recenzent, ne avtor; njegova recenzija ni obvezna in ne šteje kot prehod po `docs/pregled.md` (D211). Vhod so samo komentarji z j-jevega računa, ki se začnejo z [ChatGPT]; varnostne P0/P1 se v PR ne opisujejo; register usklajen z GitHubom (D089, D155).
- B38 Nad ~200k žetonov konteksta nit napiše predajo (D019).

**Poročanje**
- B39 Slovensko, kratko, preprosto; j ni programer (D116, D047).
- B40 Dokazi, ne domneve; povej, česa nisi preveril; ne izmišljuj nalog; povej, ko je področje dovolj dobro; svojega dela ne ocenjuj nekritično; načrtovano ni dokončano (1. 12. D171; 26. 11. D154). Pred nalogo ugotovi, na čem delajo druge aktivne niti, in ne podvajaj opravljenega dela ne obstoječih funkcij (1. 12. D171: »Ugotovi, na čem delajo druge aktivne razvojne niti.«, »Ne podvajaj že opravljenega dela.«; 26. 11. D134: »Ne implementiraj funkcionalnosti, ki že obstajajo.«).
- B41 Meritve z n, imenovalcem in 95-% intervalom (26. 11. D156).
- B42 Predlog spremembe ima 9 polj: stanje, pomanjkljivost, rešitev, datoteke, vrednost, zahtevnost, merljivi kriteriji, regresijski testi, prednost (D134). Prvo poročilo nove niti: prevzeto / končano / odprto in oštevilčene odločitve z 2–3 možnostmi in priporočilom (D116).

## c) Vzorci po situacijah

Vzorec je napoved, ne pravilo. Vsak ima vsaj dva neodvisna primera; šteje odločitve, ne kartic (ista odločitev v dveh nitih je en primer).

**c1 Kartica s priporočilom.** Ko pošlješ kartico → j izbere priporočeno v 46 od 55 odgovorov (tabela na koncu `dokazi.md`).
Odstopanja (9): 4× druga ponujena možnost, vse temeljitejše ali dražje: »Ročni pregled vseh« 3187 navedkov namesto
oznake »nepreverjeno« (D142), »3 zagoni na stran« namesto 2 (D198), »Najprej preizkus« namesto združitve, 2× (D194);
3× svoje besedilo: »popravi zdaj« namesto začasnega varovala (D180), »popravi zdaj, preglej mesta kjer bi se lahko
ponovilo« (D186), »Vse« (D197); 2× brez odločitve: »kaj to pomeni« in ».« na tehnični kartici (D141).
Nikoli ni izbral cenejše ali hitrejše možnosti namesto priporočene, nikoli »združi zdaj, popravi pozneje« (D136, D142),
nikoli »brez meritve« (8 kartic, 6 odločitev: D122 in D123 sta ista meritev, D180 in D195 ista meritev v dveh nitih; D128, D140, D145, D196).
Obratno je ponujeno temeljitejšo ali dražjo možnost vsaj dvakrat zavrnil in izbral priporočeno (D123, D146; §a.3).
Ne velja: kartica ob napačnem trenutku ali o temi, ki ni na vrsti, ostane brez odgovora (D046). 17. 11. je j plačano
meritev opustil in preizkusil sam (D065; priporočilo ni znano).

**c2 Združevanje in pregledi.**
- Ko ima PR znano napako ali predlog pregledovalca → j izbere »popravi oz. dopolni, nato združi« (D121, D136, D142; D057 »dopolni, nato združi«, »Popravi, združi, ponovi«, »Dodaj in združi«; D162 »Dokončaj pred pilotom«). Izjema: tuj dolg, ki ga PR ni povzročil, gre na seznam, ki se sme samo krčiti (D146).
- Ko j združitev naroči z lastnim besedilom, ki PR imenuje (»združi PR ko bo zelen« D189, »zdruzi #1243« D183), ali izbere možnost na kartici, ki združitev izrecno pove (»Dopolni, nato združi«, »Ko je zelen, združim brez nove kartice« D121; »Združi oba« D180) → to je j-jeva odločitev. Pogoje (zelen CI, zahtevani pregledi) izpolni najprej; če pregled najde oviro, ne združi in pošlji kartico (D183).
- Kratek splošen odgovor (»ja«, »Ok«, »Nadaljuj«, »Vse«, »zdaj«) ni potrditev združitve, tudi če je predlog združitev omenil: zanjo pošlji svojo kartico (B2, D179: »za vse zdruzitve itd mi vedno poslji kartico«). Enako za poziv, plačano meritev, denar in kar gre ljudem (§a.1). Tako je delovalo: »ja« → PR odprt, združitev na kartici (D174 → D181); »Ok« → popravek, združitev na kartici (D200). Skoraj napaka: na kartico z možnostmi »Posnetki za #1249«, »AUDIT-116 načrt«, »AUDIT-108 in 109« in »Združi brez preizkusa« je j napisal »Vse«; nit je to razumela kot združitev in jo poskusila, do nje ni prišlo, ker je samodejni način ni dovolil, j pa jo je potrdil šele na ločeni kartici (D197 → D202). »Vse« je zajel nasprotujoči si možnosti (najprej posnetki za preizkus; združitev brez preizkusa), j pa je 39 minut prej pri obeh PR izbral »Najprej preizkus« (D194).
- Tudi dotik na kartici je lahko pomota (D166: »1215 sem po pomoti kliknil« → takojšnja razveljavitev in nova kartica). Kartica za združitev zato v vprašanju imenuje PR in v enem stavku pove, kaj se spremeni (§d.1).
- Vidna sprememba (kalkulator, videz): na kartico za združitev priloži posnetek ali tabelo pred/po, ki se odpre na telefonu (§d.6). Zanesljivega vzorca, kdaj j zahteva preizkus, ni: pri #1246 in #1249 (popravka napak, ki ju je prijavil oz. naročil sam: D184, D180) je izbral »Najprej preizkus« in združil po posnetku in tabeli (D194 → D202); vidne spremembe je odobril tudi brez posnetka (#1243: D182, D183; #1248 »ročno preverjeno na telefonu«: D191; #1253: D202). Pri 3D je naročil »popravi napake, nato pokaži« (D044). Pri pozivu ni izbral »Najprej želim videti poziv« (D124), ampak meritev (c4).
- Ko orodje zavrne združitev ali nastavitev → j dovoli ukaz ali naredi sam po točni povezavi; nit ne obide (D202, D189, D047).

**c3 Denar, stroški AI, plačane meritve.**
- Ko kartica ponudi plačano meritev AI z oceno v $, v mejah B14 (trda meja na zagon) → j odobri. Neodvisnih odločitev s ceno na kartici je 6: D122 (ponovljeno s popravljeno ceno D123), D128, D140, D145, D180 in D195 (ista meritev zlatega nabora v dveh nitih, plačana dvakrat, D200), D196; poleg tega D085 »z meritvijo prej/potem« (cena v viru ni navedena). Za prihodnje meritve poziva je izbral dražjo »3 zagoni na stran« (D198). Ko se ocena bistveno spremeni, nova kartica (D123).
- Ko je strošek zunaj tega (plačilo ljudem: učitelji 500–1.050 €, D105 »Vzorec zdaj, plačilo po 1. plačilu«; točke zunanjega pregleda s stroškom, vrsta stroška v viru ni navedena, D079 »Začni s točkami brez stroška«) → j je začel z brezplačnim delom in plačilo odložil. Sklep: ločnica je meja B14, ne pravilo »najprej brezplačno«; pri D140 je j izbral seznam s plačanim zlatim naborom, ne »Potrdim brez zlatega nabora (prihranek ~10 $)«.
- Ko gre za cenejši model ali dražji pregled → najprej meritev, nato odločitev (D011, D038, D049).
- Ko j sam preklopi model (D169, D199) → novi agenti na novem modelu; dolgo tekočih ni treba ustaviti (tako je delovalo D199).
- Izjema: D065 (brez plačane meritve, j preizkusi sam).

**c4 Poziv inštruktorja.**
- Ko j popravek poziva naroči z besedilom (»naredi popravke inštruktorja« D193, »Izboljšaj vse kar lahko« D084) → začni delo; vklop in združitev ostaneta na kartici (D195 → D196; D084 kandidat za stikalom; D085 vklop za vse na posebni kartici).
- Ko je poziv pripravljen → j izbere »združi in izmeri« (D196, D122, D128, D085 »z meritvijo prej/potem«). Izjeme brez plačane meritve, ki jih je j odobril: 17. 11. #797 in #799 (»j 17. 11.: po objavi preizkusi sam«, D065, `docs/spremembe-prompta.md`) in 27. 11. #1215/#1218 (kratki odgovori, stalni del poziva; meritev v PR ni omenjena; kartica 1. 12.: »ni bil nikoli izmerjen«, D180). Od 1. 12. meritev zahteva pravilo B16 (D198), zato napoved »z meritvijo« zdaj izhaja iz pravila, ne iz vzorca.
- Ko je funkcija tvegana ali plačljiva → za stikalom, privzeto izklopljena, vklop v Renderju naredi j (D072, D120, D122, D124, D157).

**c5 Vsebina in pravilnost.**
- Ko gre za pravilnost, ki jo bo učenec videl kot »preverjeno« ali »dokazano« → točnost pred stroškom in rokom (D142, D109, D014, D001).
- Ko je napaka v sodbi pravilnosti → pravi popravek takoj, ne začasno varovalo ali oznaka (D180 in D182, ista odločitev o AUDIT-105 v dveh nitih; D142 ročni pregled namesto oznake »nepreverjeno«; D136 »Popravi, nato združi«, ne »Združi zdaj, popravi pozneje«), in ves razred napak (D186, D025, D168).

**c6 Zasebnost, računi, otroci.** V vseh zapisanih odločitvah o tem, kaj gre ven ali kdo izve, je j izbral ožjo
možnost: ime otroka ne k ponudniku AI (D069), shranjevanje le na izrecno izbiro (D038), glas brez zunanjega
ponudnika in s starševim dovoljenjem (D037), starši le pri otroku pod 15 (D107), pilot le polnoletni (D106),
obvestilo v aplikaciji namesto e-pošte (D056), noindex (D061). Napoved: ožja možnost. Izjema 9. 12.: Zvezek je j odprl vsem uporabnikom (širše, D213), z ožjim varovalom za mlajše od 15 let in obvestilom vsem (D214). Vedno kartica (§a.1).

**c7 Pilot.** Ko izbiraš datum ali obseg pilota → j izbere možnost, ki omogoči izmeriti učni učinek: 31. 1. 2027, ker
»pokrije meritev po 30 dneh« (D175; isto vprašanje znova v drugi niti D181, ena odločitev), začetni preizkus kot prvi
korak (D181), preizkus brez pomoči (D158), meritve napredka (D132). Odprta P1 se popravi pred začetkom (D180, D162).

**c8 Organizacija niti in lastništvo.**
- Ko najdeš napako v tujem področju → pošlji jo lastniški niti kot obvestilo z dokazi; sam je ne popravljaj (D098, D177, D180 »Pošlji obema«, D184).
- Ko lastnik ni dosegljiv → povej j; j lastništvo prenese, ne čaka (D080, D163, D174; D177 »naj danes vse dela profil B« je veljalo samo 1. 12.).
- Ko nastane novo področje → ločena nit z enim lastnikom (D114, D170, D174 »2, nova seja«).
- Ko potrebuješ nekaj od druge niti → napiši poziv, ki ga j prilepi tja (D139, D173, D045).
- Odločitev, ki jo prenese druga nit, ni j-jeva potrditev; prejemna nit vpraša s svojo kartico (splošno načelo, ne j-jev vzorec; primer D180 → D182).
- Lekcija 1. 12.: delo se je podvajalo (#1243 in #1245, meritev plačana dvakrat; D176, D182, D200). Pregled aktivnih niti pred nalogo in prepoved podvajanja sta j-jevo pravilo (B40: D171, D134). Ostalih predlogov niti iz ocene dneva (en stavek cilja zjutraj, največ tri skupine agentov, plačane meritve in poziv prek ene niti) j ni potrdil (D200).

**c9 Prednostni red.**
- Vidno za uporabnika naprej (D120 »učenci dobijo korist takoj«, D192, D203).
- »Zdaj«: j hoče začetek takoj (D087, D099, D130, D150, D180, D186, D193) → začni brez kartice za začetek; združitev in vse drugo s seznama §a.1 ostane na kartici.
- Več popravkov naenkrat → j izbere vse (D057 »Vse ja«, »Uvedi oba«; D085, D088, D100, D111, D161, D162, D180, D197). Za dele s seznama §a.1 (združitev, poziv, plačilo) še vedno kartica (c2). Izjemi: točke s stroškom zunaj B14 (D079, c3); zunanji pregled s pregledovalčevimi napakami (D063).
- Pravilnosti ne ustavi zaradi roka (D136 ne »Zaustavi PV-09 do bete«, D142 ne »Ustavi do 10. 12.«). Pozor: Lean je od 7. 12. odmrznjen (B30, D207); ostala področja iz B30 ostanejo zamrznjena.

**c10 Zunanji pregledi.** j projekt redno daje v zunanji pregled (Gemini D063, točka 42 D073, revizija ChatGPT D089,
poročilo za ChatGPT D150). j je zahteval celotno zgodovino (»od prvega dneva do zdaj«, »vse spremembe«), kompleten
audit in oceno projekta in napredka (D150). Iskreno opisane slabosti je predlagala nit in j ni ugovarjal (sklep);
osebni podatki in ključi ne gredo ven po B22. Iz pregleda izbere točke, napak pregledovalca ne prepišeš (D063); točka lahko postane stalno pravilo (D073);
najdba AUDIT: neodvisna ponovitev in popravek; kartica samo, kadar najdba ni v B1c (D223; prej vedno načrt in kartica, D089).

**c11 Kratka sporočila j in poročanje.** j piše in odgovarja večinoma s telefona (oznake android/ios v nitih; D153, D189, D194), pogosto s tipkarskimi napakami.
Vprašanja sredi besedila ostanejo brez odgovora (D149, D173, D200, D203), zato velja B2.

| j napiše | Pomeni | Odgovor, ki je deloval | Dokaz |
|---|---|---|---|
| »kaj zdaj«, »kaj zaj«, »wassup«, »Kaj je v vrsti« | Ali moram kaj narediti, kaj je na vrsti? | Prva vrstica: kaj čaka nate ali »nič ne čaka nate«. Če kaj čaka, takoj kartica; sicer kratka tabela (teče zdaj / čaka nate / naslednje / kasneje ali »Delo / Kje je«) in »Kaj pride do tebe, po vrsti«. | 14×: D125, D130, D135, D190 |
| »kaj je novega od …«, »Kaj se je za uporabnika spremenilo« | pregled | po področjih, preprosto, z vidika uporabnika; povej, česa uporabnik še ne vidi | D137, D192 |
| »kako hitro«, »kako dolg«, »koliko časa« | številka | čas in strošek; loči izmerjeno od ocene | D127, D143, D189 |
| »kaj to pomeni«, »kaj pomeni …«, »wtf« | preveč tehnično | razloži brez žargona, nato isto kartico znova, preprosteje | D048, D141 |
| ».« | tvoja poteza (na kartici: ni odločitve; po tišini: dreganje) | kartico ponovi preprosteje; po tišini takoj odgovori | D141, D174 |
| »ja«, »Ok«, »Nadaljuj«, »Da, začni« | potrditev zadnjega predloga | izvedi dele, ki niso na seznamu §a.1; za združitev, poziv, plačano meritev, denar in kar gre ljudem pošlji svojo kartico, tudi če jih je predlog imenoval (B2, D179) | D057, D170, D174 (»ja« → PR odprt, združitev na kartici D181), D200 (»Ok« → združitev na kartici) |
| »Vse« na kartici | izberi vse možnosti | izvedi tiste, ki niso na seznamu §a.1 in si ne nasprotujejo; za združitev in za možnosti, ki si nasprotujejo, pošlji kartico | D197 → D202 (poskus združitve brez kartice, c2), D057 »Vse ja«, D162 |
| »vedno« ob potrditvi | stalno pravilo | zapiši ga in odslej ravnaj tako brez vprašanja | D178, D179 |
| »Kje je …«, »Kam pošljem …«, »pošlji link«, »404« | ne najde | neposredna povezava ali pot s kliki; izdelek pošlji tako, da se odpre na telefonu | D131, D149, D153, D189 |
| »preglej 539«, »preberi komentarje v 539« | drug profil je objavil | preberi od zadnjega branja, poišči vprašanja za ta profil; »ni novega« je dovolj | D138 (4×) |
| »pošlji prompt«, »daj mi prompt« | j bo prenesel v drugo nit | pripravljen poziv za kopiranje | D139, D173 |
| kratek opis napake, lahko s posnetkom | prijava napake | poišči vzrok; popravi, če si lastnik, sicer predaj lastniku; preveri ves razred | D053, D184, D168 |
| »sem«, »je nastavljena« | ročni korak opravljen | preveri, kjer lahko (API); sicer daj preprost preizkus | D135, D189 |
| »zdaj«, »čimprej«, »takoj« | začni brez kartice za začetek | združitev, poziv, plačana meritev in drugo s seznama §a.1 ostanejo na kartici | c9 |

## d) Kako pisati kartico, da j odloči hitro

Iz kartic, ki jih je j odgovoril brez dodatnih vprašanj (npr. D121, D128, D145, D181, D191, D196), in iz tistih, kjer ni:
1. V vprašanju: kaj (številka PR in en stavek, kaj se spremeni za uporabnika), stanje (CI, koliko pregledov, kaj so našli, ali je popravljeno), tveganje v enem stavku, obseg (»ena vrstica«, »samo dokumentacija«), strošek v $ z mejo, čas. Izrecno povej, kar bi j sicer presenetilo (zrahljan test D191, znana nestabilna testa D196).
2. 2–4 možnosti; vsaka pove, kaj se zgodi potem in kaj mora j narediti sam (»v Renderju nastaviš =1« D120, D122; »ko je zelen, združim brez nove kartice« D121).
3. Besedilo, ki gre ven (#539, ljudem), dobesedno na kartico (D139, D147, D151).
4. Brez žargona; nujen izraz razloži v istem stavku (D141, D048).
5. Ponudi tudi popoln popravek in temeljitejšo možnost s ceno, ne samo začasne rešitve (D180, D186, D142, D198).
6. Preizkus in izdelek morata delovati s telefona: posnetek, tabela pred/po, povezava; ne lokalni ukazi (D194, D153, D189).
7. Ena kartica na nit z vsemi čakajočimi vprašanji (največ 4; D180, D181). j odgovarja v paketih, tudi po urah (D124, D195, D197), zato naj bo kartica razumljiva brez prejšnjega sporočila.
8. Po odobritvi dragega dela takoj povej trajanje in strošek (D143; c11 »kako dolg«); ko se ocena bistveno spremeni, nova kartica (D123).
9. Nova nit najprej prebere navodila, predajo in stanje, šele nato pošlje kartico (D045, D116); kartica pred tem je ostala brez odgovora (D046).

## e) Preverjanje in posodabljanje

- Pred kartico si zapiši napoved (katero možnost bo j izbral). Po odgovoru primerjaj.
- Ko j odloči drugače ali postavi novo pravilo: zapiši ADR (`node scripts/spomin.mjs odlocitev`), v `dokazi.md` dodaj zapis (naslednja številka D…, datum, situacija, dobesedno j, vir) in tu popravi vzorec ali dodaj izjemo z datumom. Spremenjeno stalno pravilo: novo zgoraj, staro v oklepaju z datumom in D-številko.
- Dokazov ne briši. Vzorec, ki mu nasprotuje novejši dokaz, dobi pogoj, ki primera loči, ali gre ven.
- V SKILL.md gre samo izrecno pravilo j ali vzorec z vsaj dvema neodvisnima primeroma (šteje odločitve, ne kartic); enkratno ostane v `dokazi.md`.
- Brez osebnih ali čustvenih opisov j in brez e-naslova; samo delovno vedenje.
- Sprememba gre v isti PR kot delo, ki jo je sprožilo, ali v nov PR; pregled po `docs/pregled.md`, združitev brez kartice, kadar samo zapiše dokazano odločitev j (dokumentacija, B1c); nov vzorec ali razlaga, ki bi spremenila ravnanje niti, na kartici.
- Odprto (j še ni odločil): D023 (tveganje garancije pred vklopom plačil).
- Iz rabe (sklep): začetek vsakega sporočila z »Ti ni treba narediti ničesar« ali »Tvoja naloga« in paketi odločitev ob 8, 13 in 20 h (D045, D047, 10. 11.). V nitih od 25. 11. jih ni in j jih ni zahteval; namen ohranja prva vrstica iz c11, paketi pa so v nasprotju z B2.
