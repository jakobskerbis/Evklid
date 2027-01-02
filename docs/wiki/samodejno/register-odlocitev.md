# Register odločitev po področjih

Povezava odločitev ↔ napaka ↔ PR ↔ izvedba. Odobreno, združeno, objavljeno in preverjeno so štiri različna stanja. Nazaj na [Domov](../Domov.md).

> [!info] Samodejna stran, ne urejaj je ročno
> Vir: 168 zapisov v `docs/wiki/odlocitve/`, zadnja sprememba zapisa 2027-01-02 08:38 UTC, odtis virov `b6c5a45300`.
> Skript `scripts/spomin/dokumenti.mjs`; znova: `node scripts/spomin.mjs ustvari`.

## Odločanje in združevanje (26)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000168](../odlocitve/ADR-000168.md) Stalno dovoljenje: šest vrst sprememb gre brez kartice | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000155](../odlocitve/ADR-000155.md) Lekcije za fiziko na UL FMF se združijo brez kartice | VELJAVNO | PRAVILO DELA | [#1700](https://github.com/jakobskerbis/Evklid/pull/1700) |  |
| [ADR-000148](../odlocitve/ADR-000148.md) Predlog ali razlaga nista odobritev | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000147](../odlocitve/ADR-000147.md) Za rutinsko dokumentiranje ni kartic | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000145](../odlocitve/ADR-000145.md) Vsak ukaz j dobijo vsi profili | VELJAVNO | PRAVILO DELA | [#1698](https://github.com/jakobskerbis/Evklid/pull/1698) | `docs/koordinacija.md`, `scripts/spomin.mjs` |
| [ADR-000144](../odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice | VELJAVNO | PRAVILO DELA | [#1698](https://github.com/jakobskerbis/Evklid/pull/1698) | `docs/koordinacija.md`, `CLAUDE.md` |
| [ADR-000141](../odlocitve/ADR-000141.md) UI/UX ima profil A | VELJAVNO | PRAVILO DELA |  | `docs/koordinacija.md` |
| [ADR-000125](../odlocitve/ADR-000125.md) Izboljšave v kodi samo zapisane v wikiju, združitev na kartici | NADOMEŠČENO | PRAVILO DELA | [#1611](https://github.com/jakobskerbis/Evklid/pull/1611) |  |
| [ADR-000097](../odlocitve/ADR-000097.md) Profil A prevzame delo profila B | VELJAVNO | PRAVILO DELA |  | `docs/koordinacija.md` |
| [ADR-000089](../odlocitve/ADR-000089.md) Ena nit za UI/UX (profil B) | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000088](../odlocitve/ADR-000088.md) Vsako področje ima enega lastnika | VELJAVNO | PRAVILO DELA | [#1288](https://github.com/jakobskerbis/Evklid/pull/1288) | `docs/koordinacija.md` |
| [ADR-000087](../odlocitve/ADR-000087.md) Pred nalogo preveri, kaj delajo drugi | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000086](../odlocitve/ADR-000086.md) Nit svoj PR takoj spremlja | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000085](../odlocitve/ADR-000085.md) Pospešitve brez spremembe vedenja ne potrebujejo kartice (B1a) | VELJAVNO | PRAVILO DELA |  | `docs/koordinacija.md` |
| [ADR-000084](../odlocitve/ADR-000084.md) O delu niti vpraša ta nit na svoji kartici | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000083](../odlocitve/ADR-000083.md) Vsaka odločitev gre na kartico | VELJAVNO | PRAVILO DELA |  | `.claude/skills/kako-odloca-j/SKILL.md` |
| [ADR-000076](../odlocitve/ADR-000076.md) Predlog večje spremembe ima 9 polj | VELJAVNO | PRAVILO DELA |  | `docs/wiki/predloge/Nacrt.md` |
| [ADR-000068](../odlocitve/ADR-000068.md) Odobren načrt ni odobrena koda; odobrena koda ni odobrena združitev | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000067](../odlocitve/ADR-000067.md) #539 je dnevnik; objava tam je javna | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000058](../odlocitve/ADR-000058.md) Ena koordinacijska nit na profil prejme vse odločitve | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000057](../odlocitve/ADR-000057.md) Nič se ne združi v main brez kartice j | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000056](../odlocitve/ADR-000056.md) Združitev kalkulatorja samo na kartici j | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000054](../odlocitve/ADR-000054.md) Kalkulator in preverjanje odgovorov ima eno nit | VELJAVNO | PRAVILO DELA |  | `docs/koordinacija.md` |
| [ADR-000049](../odlocitve/ADR-000049.md) Predlogi novih funkcij iz klepeta ostanejo zasebni in čakajo j | VELJAVNO | OBJAVLJENO | [#894](https://github.com/jakobskerbis/Evklid/pull/894) | `docs/prijave-samodejno.md` |
| [ADR-000030](../odlocitve/ADR-000030.md) Nič ljudem ali v javnost brez j; ključe vpiše j sam | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000029](../odlocitve/ADR-000029.md) Nit sme navaden PR združiti sama po enem pregledu | NADOMEŠČENO | PRAVILO DELA |  |  |

## Kakovost in pregledi (16)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000162](../odlocitve/ADR-000162.md) Popraviti šest najslabših testov in zastoje pri namestitvi brskalnikov v CI | VELJAVNO | ZDRUŽENO | [#1702](https://github.com/jakobskerbis/Evklid/pull/1702) | `scripts/ci/namesti-brskalnike.sh` |
| [ADR-000161](../odlocitve/ADR-000161.md) Najdbo P0 ali P1 zapre neodvisen pregledovalec, ne ChatGPT | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000122](../odlocitve/ADR-000122.md) Napaka s posnetka je naročilo popravka | VELJAVNO | PRAVILO DELA |  | `.claude/skills/napaka-s-posnetka/SKILL.md` |
| [ADR-000117](../odlocitve/ADR-000117.md) Vlogo neodvisnega recenzenta prevzame nov AI | ČAKA NA ODOBRITEV | NEPREVERJENO |  |  |
| [ADR-000115](../odlocitve/ADR-000115.md) Načrt dviga Evklida na 9,5: prvih deset nalog | VELJAVNO | V IZVEDBI | [#1452](https://github.com/jakobskerbis/Evklid/pull/1452) | `docs/kakovost/README.md`, `docs/kakovost/register-150.csv` |
| [ADR-000105](../odlocitve/ADR-000105.md) ChatGPT je recenzent, ne avtor; njegov pregled ni obvezen | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000090](../odlocitve/ADR-000090.md) Vsak popravek ima regresijski test; zelen CI ni dokaz pravilnosti | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000157](../odlocitve/ADR-000157.md) V preglede vključi tudi človeške strokovnjake | VELJAVNO | NEPREVERJENO |  |  |
| [ADR-000156](../odlocitve/ADR-000156.md) Meri tudi pokritost, nepreverjene trditve in lažne alarme; neodvisen nabor za biologijo | VELJAVNO | NEPREVERJENO |  |  |
| [ADR-000080](../odlocitve/ADR-000080.md) Register napak se redno usklajuje z GitHubom | VELJAVNO | ZDRUŽENO |  | `.github/workflows/revizija-stanje.yml` |
| [ADR-000075](../odlocitve/ADR-000075.md) Lean: 2 pregleda, za varovala 4 | VELJAVNO | PRAVILO DELA |  | `docs/lean.md` |
| [ADR-000051](../odlocitve/ADR-000051.md) ChatGPT kot revizor, njegove najdbe v register | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000026](../odlocitve/ADR-000026.md) CI teče ob vsakem PR | VELJAVNO | PREVERJENO V PRODUKCIJI | [#480](https://github.com/jakobskerbis/Evklid/pull/480) | `.github/workflows/testi.yml` |
| [ADR-000020](../odlocitve/ADR-000020.md) Majhen popravek ima en pregled | VELJAVNO | PRAVILO DELA |  | `docs/pregled.md` |
| [ADR-000003](../odlocitve/ADR-000003.md) Kakovost pred porabo žetonov | VELJAVNO | PRAVILO DELA |  | `docs/token-rules.md` |
| [ADR-000002](../odlocitve/ADR-000002.md) Vsaka stvar v aplikaciji je trikrat pregledana | VELJAVNO | PRAVILO DELA | [#138](https://github.com/jakobskerbis/Evklid/pull/138) | `docs/pregled.md` |

## Matematika in preverjanje (16)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000153](../odlocitve/ADR-000153.md) Vadnica: ali »7/20« velja kot končni številski odgovor | ČAKA NA ODOBRITEV | NI ZAČETO |  | `docs/preverjanje/enotna-semantika.md` |
| [ADR-000152](../odlocitve/ADR-000152.md) 2E-5, kadar je E definirana spremenljivka | ČAKA NA ODOBRITEV | NI ZAČETO |  | `docs/preverjanje/enotna-semantika.md` |
| [ADR-000151](../odlocitve/ADR-000151.md) 0⁰: vrednost 1 ali nedefinirano | ČAKA NA ODOBRITEV | NI ZAČETO |  | `docs/preverjanje/enotna-semantika.md` |
| [ADR-000132](../odlocitve/ADR-000132.md) Decimalke so točna števila; vse veje in območje štejejo | VELJAVNO | ZDRUŽENO | [#1650](https://github.com/jakobskerbis/Evklid/pull/1650), AUDIT-283, AUDIT-303 | `test/skener/scan-najdbe-539.test.js` |
| [ADR-000128](../odlocitve/ADR-000128.md) Vmesni rezultati se ne zaokrožujejo | VELJAVNO | ZDRUŽENO | [#1606](https://github.com/jakobskerbis/Evklid/pull/1606), AUDIT-267 |  |
| [ADR-000127](../odlocitve/ADR-000127.md) Jedro je druga kontrola ob SymPy; ob neskladju se vzdrži | VELJAVNO | ZDRUŽENO | [#1424](https://github.com/jakobskerbis/Evklid/pull/1424), [#1617](https://github.com/jakobskerbis/Evklid/pull/1617) | `server/preverjanje/sodba-cas.js`, `docs/lean.md` |
| [ADR-000123](../odlocitve/ADR-000123.md) Štiri stopnje preverjanja: Preverjeno, Delno preverjeno, Ni preverjeno, Napačno | VELJAVNO | OBJAVLJENO | [#1582](https://github.com/jakobskerbis/Evklid/pull/1582) | `docs/preverjanje.md`, `public/preverjanje/statusi.js` |
| [ADR-000118](../odlocitve/ADR-000118.md) Odgovor, združljiv z zaokroženimi podatki naloge, je pravilen | VELJAVNO | OBJAVLJENO | [#1566](https://github.com/jakobskerbis/Evklid/pull/1566), [#1570](https://github.com/jakobskerbis/Evklid/pull/1570) | `docs/preverjanje/enotna-semantika.md`, `test/fixtures/semantika/primeri.json` |
| [ADR-000116](../odlocitve/ADR-000116.md) Sodbe s kodo v klepetu so privzeto vklopljene | VELJAVNO | OBJAVLJENO | [#1384](https://github.com/jakobskerbis/Evklid/pull/1384), [#1421](https://github.com/jakobskerbis/Evklid/pull/1421), [#1502](https://github.com/jakobskerbis/Evklid/pull/1502), [#1516](https://github.com/jakobskerbis/Evklid/pull/1516) | `server/preverjanje/sodba-cas.js` |
| [ADR-000104](../odlocitve/ADR-000104.md) Jedro prevzameta profila A in B, ChatGPT ga ne piše več | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000079](../odlocitve/ADR-000079.md) Navedek Lean sme biti v razlagi kviza, nikoli v vprašanju | VELJAVNO | PRAVILO DELA |  | `docs/lean.md` |
| [ADR-000065](../odlocitve/ADR-000065.md) Strojno preverjeno ni strokovno pregledano | VELJAVNO | OBJAVLJENO | [#1116](https://github.com/jakobskerbis/Evklid/pull/1116) | `server/vsebina/oznake-vsebine.js` |
| [ADR-000062](../odlocitve/ADR-000062.md) Enoten sistem: AI razloži, matematika preveri, Lean dokaže | VELJAVNO | OBJAVLJENO |  | `docs/preverjanje.md`, `docs/lean.md`, `public/preverjanje/statusi.js` +2 |
| [ADR-000061](../odlocitve/ADR-000061.md) Štirje statusi: formalno dokazano, računsko preverjeno, nepreverjeno, ni uspelo | NADOMEŠČENO | ZDRUŽENO |  |  |
| [ADR-000016](../odlocitve/ADR-000016.md) Inštruktor nikoli ne potrdi napačnega in ne zavrne pravilnega | VELJAVNO | OBJAVLJENO |  | `server/live-check.js`, `server/sodba-koraka.js` |
| [ADR-000011](../odlocitve/ADR-000011.md) Pravilnost preverja koda, ne samo model | VELJAVNO | OBJAVLJENO |  | `server/live-check.js`, `docs/preverjanje-s-kodo.md` |

## Inštruktor (13)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000149](../odlocitve/ADR-000149.md) Aplikacija ostane na modelu 5.5 do meritve v januarju | VELJAVNO | NI ZAČETO |  |  |
| [ADR-000114](../odlocitve/ADR-000114.md) Ponavljanje naprej še ni vklopljeno | VELJAVNO | BLOKIRANO |  |  |
| [ADR-000110](../odlocitve/ADR-000110.md) Namigi v2 ostanejo izklopljeni | VELJAVNO | BLOKIRANO | [#1403](https://github.com/jakobskerbis/Evklid/pull/1403) |  |
| [ADR-000092](../odlocitve/ADR-000092.md) Sprememba poziva: dva pregleda, 3 zagoni prej in 3 potem, kartica | VELJAVNO | PRAVILO DELA | [#1252](https://github.com/jakobskerbis/Evklid/pull/1252) | `docs/zlati-nabor.md` |
| [ADR-000081](../odlocitve/ADR-000081.md) Inštruktor največ 50 besed, izjemoma več | VELJAVNO | OBJAVLJENO | [#1218](https://github.com/jakobskerbis/Evklid/pull/1218) | `prompts/system_prompt.md` |
| [ADR-000071](../odlocitve/ADR-000071.md) Inštruktor predlaga pot, učenec izbere | VELJAVNO | OBJAVLJENO |  | `prompts/system_prompt.md` |
| [ADR-000050](../odlocitve/ADR-000050.md) Sprememba poziva: en zagon meritve | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000045](../odlocitve/ADR-000045.md) Osnovna šola ima enak pregled odgovorov kot srednja | VELJAVNO | OBJAVLJENO |  | `docs/stroski-ai.md` |
| [ADR-000027](../odlocitve/ADR-000027.md) Besedila za stisko in nujno pomoč napiše ali potrdi j | VELJAVNO | OBJAVLJENO |  | `server/instruktor/nujno.js` |
| [ADR-000024](../odlocitve/ADR-000024.md) Šibke točke se zbirajo od povsod | VELJAVNO | OBJAVLJENO | [#437](https://github.com/jakobskerbis/Evklid/pull/437) | `docs/sibke-tocke.md` |
| [ADR-000014](../odlocitve/ADR-000014.md) Shranjeni odgovori inštruktorja morajo biti dovoljkrat pregledani | VELJAVNO | OBJAVLJENO | [#163](https://github.com/jakobskerbis/Evklid/pull/163) | `server/instruktor/verify.js` |
| [ADR-000008](../odlocitve/ADR-000008.md) »Razloži podrobneje« najprej s cenejšim modelom | VELJAVNO | OBJAVLJENO |  | `docs/stroski-ai.md` |
| [ADR-000006](../odlocitve/ADR-000006.md) Inštruktor začne z ničelnim predznanjem, znano skrajša | VELJAVNO | OBJAVLJENO | [#82](https://github.com/jakobskerbis/Evklid/pull/82) | `prompts/system_prompt.md` |

## Vsebina (11)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000154](../odlocitve/ADR-000154.md) Fakultetne lekcije: najprej vsa fizika na UL FMF | VELJAVNO | V IZVEDBI | [#1700](https://github.com/jakobskerbis/Evklid/pull/1700) | `docs/fakultetne-lekcije-navodila.md` |
| [ADR-000142](../odlocitve/ADR-000142.md) Vsaka tema ima referenčni material v učbeniku | VELJAVNO | V IZVEDBI | [#1692](https://github.com/jakobskerbis/Evklid/pull/1692) | `server/vsebina/references.js` |
| [ADR-000140](../odlocitve/ADR-000140.md) Fakultetne lekcije: 237 tem iz vsaj 5 programov (po fiziki UL FMF) | VELJAVNO | V IZVEDBI | [#1685](https://github.com/jakobskerbis/Evklid/pull/1685), [#1688](https://github.com/jakobskerbis/Evklid/pull/1688) | `docs/fakultetne-lekcije-navodila.md` |
| [ADR-000135](../odlocitve/ADR-000135.md) Lekcije z ilustracijami in interaktivnimi skicami | VELJAVNO | ZDRUŽENO | [#1630](https://github.com/jakobskerbis/Evklid/pull/1630) | `content/lessons/README.md`, `public/skice-lekcij/` |
| [ADR-000078](../odlocitve/ADR-000078.md) »Podobna naloga« samo iz iste šole | VELJAVNO | OBJAVLJENO | [#1153](https://github.com/jakobskerbis/Evklid/pull/1153), [#1479](https://github.com/jakobskerbis/Evklid/pull/1479) | `docs/odpri.md` |
| [ADR-000063](../odlocitve/ADR-000063.md) Vsa matematika je izrisana s KaTeX | VELJAVNO | OBJAVLJENO | [#1118](https://github.com/jakobskerbis/Evklid/pull/1118) |  |
| [ADR-000053](../odlocitve/ADR-000053.md) Prevodi samo v 6 živih jezikih | VELJAVNO | OBJAVLJENO | [#995](https://github.com/jakobskerbis/Evklid/pull/995) | `public/i18n/languages.js` |
| [ADR-000010](../odlocitve/ADR-000010.md) Brez dobesednih nalog RIC | VELJAVNO | OBJAVLJENO |  | `server/izpiti/our-papers.js` |
| [ADR-000009](../odlocitve/ADR-000009.md) Besedila v aplikaciji so brez nerodnih izrazov | VELJAVNO | PRAVILO DELA |  | `docs/besedila.md` |
| [ADR-000007](../odlocitve/ADR-000007.md) Lekcije se po obliki ne ponavljajo | VELJAVNO | PRAVILO DELA |  | `docs/kakovost.md`, `scripts/vsebina/lesson-brief.js` |
| [ADR-000004](../odlocitve/ADR-000004.md) Lekcije pišeta in pregledujeta samo Opus ali Fable | VELJAVNO | PRAVILO DELA |  | `docs/token-rules.md`, `scripts/vsebina/lesson-brief.js` |

## Videz in uporaba (15)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000163](../odlocitve/ADR-000163.md) Nov videz sloga Čist: »Globina« s 3D ikonami | VELJAVNO | OBJAVLJENO | [#1714](https://github.com/jakobskerbis/Evklid/pull/1714) |  |
| [ADR-000139](../odlocitve/ADR-000139.md) Sedanji videz in navigacija ostaneta | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000138](../odlocitve/ADR-000138.md) Nova navigacijska ureditev s petimi mesti | ZAVRNJENO | PRAVILO DELA |  |  |
| [ADR-000137](../odlocitve/ADR-000137.md) Nov videz »Elementi« | ZAVRNJENO | PRAVILO DELA | [#1658](https://github.com/jakobskerbis/Evklid/pull/1658) |  |
| [ADR-000133](../odlocitve/ADR-000133.md) Privzeta hitrost izpisa inštruktorja | VELJAVNO | ZDRUŽENO |  | `docs/NACRT-UX-UI.md` |
| [ADR-000113](../odlocitve/ADR-000113.md) Ležeč iPad ima postavitev računalnika | VELJAVNO | OBJAVLJENO | [#1483](https://github.com/jakobskerbis/Evklid/pull/1483) | `docs/oblikovanje.md` |
| [ADR-000082](../odlocitve/ADR-000082.md) Kalkulator: radiani s π, enote, iskanje orodij | VELJAVNO | OBJAVLJENO | [#1205](https://github.com/jakobskerbis/Evklid/pull/1205) | `public/graph/sci-info.js` |
| [ADR-000040](../odlocitve/ADR-000040.md) Vsak klik odpre takoj | VELJAVNO | OBJAVLJENO |  |  |
| [ADR-000038](../odlocitve/ADR-000038.md) Drsniki: korak 1/10.000, prikaz na 2 decimalki | VELJAVNO | OBJAVLJENO |  | `docs/oblikovanje.md` |
| [ADR-000037](../odlocitve/ADR-000037.md) Nič se ne pomika vstran in ni drobnih drsnikov | VELJAVNO | OBJAVLJENO | [#743](https://github.com/jakobskerbis/Evklid/pull/743), [#1209](https://github.com/jakobskerbis/Evklid/pull/1209) | `docs/oblikovanje.md` |
| [ADR-000028](../odlocitve/ADR-000028.md) Aplikacija se odpre na zadnjem zaslonu | VELJAVNO | OBJAVLJENO |  |  |
| [ADR-000021](../odlocitve/ADR-000021.md) Kar zna splet, zna tudi aplikacija | VELJAVNO | OBJAVLJENO | [#302](https://github.com/jakobskerbis/Evklid/pull/302) | `docs/mobilna-aplikacija.md` |
| [ADR-000017](../odlocitve/ADR-000017.md) Na dotik samo Evklidova tipkovnica | VELJAVNO | OBJAVLJENO |  | `docs/oblikovanje.md`, `public/tipkovnica.js` |
| [ADR-000013](../odlocitve/ADR-000013.md) Prijava samo enkrat | VELJAVNO | OBJAVLJENO | [#225](https://github.com/jakobskerbis/Evklid/pull/225), [#234](https://github.com/jakobskerbis/Evklid/pull/234) |  |
| [ADR-000005](../odlocitve/ADR-000005.md) Evklid nima načina brez računa | VELJAVNO | OBJAVLJENO |  | `server/accounts/guest.js` |

## Objava (6)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000167](../odlocitve/ADR-000167.md) Prevod v angleščino gre na evklid.app takoj po združitvi, brez čakanja na noč | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000112](../odlocitve/ADR-000112.md) Koordinator B objavlja takoj po zelenih testih | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000111](../odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro | VELJAVNO | PREVERJENO V PRODUKCIJI | [#1139](https://github.com/jakobskerbis/Evklid/pull/1139) | `scripts/render-objava.js`, `.github/workflows/render-posodobitev.yml`, `docs/posodobitve.md` |
| [ADR-000159](../odlocitve/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev | VELJAVNO | NEPREVERJENO |  | `docs/objava.md` |
| [ADR-000052](../odlocitve/ADR-000052.md) Objava takoj po zelenih testih | NADOMEŠČENO | ZDRUŽENO | [#957](https://github.com/jakobskerbis/Evklid/pull/957) |  |
| [ADR-000048](../odlocitve/ADR-000048.md) Objava ponoči | NADOMEŠČENO | ZDRUŽENO | [#862](https://github.com/jakobskerbis/Evklid/pull/862) |  |

## Denar in stroški (8)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000150](../odlocitve/ADR-000150.md) Brezplačni paket je brez oglasov | VELJAVNO | NEPREVERJENO |  |  |
| [ADR-000096](../odlocitve/ADR-000096.md) Marža po pravilih A in B | VELJAVNO | ZDRUŽENO |  | `server/accounts/plans.js`, `docs/marza-in-sp.md`, `test/placila/stopnje-cene.test.js` |
| [ADR-000077](../odlocitve/ADR-000077.md) Cene v evrih za vse, dokler ni zanesljivega vira države | VELJAVNO | ZDRUŽENO | [#1141](https://github.com/jakobskerbis/Evklid/pull/1141) | `docs/marza-in-sp.md` |
| [ADR-000031](../odlocitve/ADR-000031.md) Brez j se ne porabi denar; plačana meritev ima trdo mejo | VELJAVNO | ZDRUŽENO | [#1136](https://github.com/jakobskerbis/Evklid/pull/1136), [#1356](https://github.com/jakobskerbis/Evklid/pull/1356), [#1406](https://github.com/jakobskerbis/Evklid/pull/1406) | `docs/meritve/README.md`, `.github/workflows/meri.yml` |
| [ADR-000025](../odlocitve/ADR-000025.md) Marža vedno vsaj 75 % | NADOMEŠČENO | ZDRUŽENO | [#462](https://github.com/jakobskerbis/Evklid/pull/462) | `server/poraba/meje-ai.js` |
| [ADR-000023](../odlocitve/ADR-000023.md) Garancija »Boljša ocena ali vrnemo denar«: vklop odloči j | POSKUSNO | ZDRUŽENO | [#365](https://github.com/jakobskerbis/Evklid/pull/365) | `server/placila/garancija.js` |
| [ADR-000022](../odlocitve/ADR-000022.md) Brez mikrotransakcij | VELJAVNO | ZDRUŽENO | [#448](https://github.com/jakobskerbis/Evklid/pull/448) | `server/placila/krediti.js` |
| [ADR-000015](../odlocitve/ADR-000015.md) Samo odprta orodja, nič vezanega na enega ponudnika | VELJAVNO | PRAVILO DELA |  |  |

## Pilot (8)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000130](../odlocitve/ADR-000130.md) Član pilota najprej reši preizkus znanja sam | VELJAVNO | ZDRUŽENO |  | `docs/NACRT-UX-UI.md` |
| [ADR-000107](../odlocitve/ADR-000107.md) Pilot in plačane meritve počakajo, da je AI spet na voljo (januar) | VELJAVNO | BLOKIRANO |  |  |
| [ADR-000093](../odlocitve/ADR-000093.md) Konec pilota 31. 1. 2027 | VELJAVNO | ZDRUŽENO | [#1256](https://github.com/jakobskerbis/Evklid/pull/1256) | `docs/pilot-pripravljenost.md` |
| [ADR-000160](../odlocitve/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine | VELJAVNO | NEPREVERJENO |  |  |
| [ADR-000074](../odlocitve/ADR-000074.md) Pilot se ne začne, dokler je odprta P0 ali P1 | VELJAVNO | PRAVILO DELA |  | `docs/pilot-pripravljenost.md` |
| [ADR-000060](../odlocitve/ADR-000060.md) Zaprt pilot samo s polnoletnimi kandidati za maturo | VELJAVNO | ZDRUŽENO | [#1121](https://github.com/jakobskerbis/Evklid/pull/1121) | `docs/pilot-pripravljenost.md` |
| [ADR-000036](../odlocitve/ADR-000036.md) Konec pilota 15. 12. 2026 | NADOMEŠČENO | ZDRUŽENO |  |  |
| [ADR-000035](../odlocitve/ADR-000035.md) Pilot s 4. letnikom | NADOMEŠČENO | BLOKIRANO |  |  |

## Poročanje (6)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000099](../odlocitve/ADR-000099.md) Videi za omrežja so pravi posnetki Evklida | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000098](../odlocitve/ADR-000098.md) Pri vsaki meritvi piše, kaj je boljše | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000091](../odlocitve/ADR-000091.md) Dokazi, ne domneve; povej, česa nisi preveril | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000072](../odlocitve/ADR-000072.md) Meritve z n, imenovalcem in 95-% intervalom | VELJAVNO | PRAVILO DELA |  | `docs/meritve/README.md` |
| [ADR-000039](../odlocitve/ADR-000039.md) Posnetki so priloženi neposredno v niti | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000032](../odlocitve/ADR-000032.md) Poročila so slovenska, kratka in preprosta | VELJAVNO | PRAVILO DELA |  |  |

## Zasebnost in varnost (10)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000134](../odlocitve/ADR-000134.md) Soglasje ob profilu ostane slovensko, s prevodom za razumevanje | VELJAVNO | ZDRUŽENO |  | `docs/NACRT-UX-UI.md` |
| [ADR-000106](../odlocitve/ADR-000106.md) Glas in prepis pod 15 let samo z dovoljenjem starša | VELJAVNO | ZDRUŽENO | [#564](https://github.com/jakobskerbis/Evklid/pull/564), [#1401](https://github.com/jakobskerbis/Evklid/pull/1401) | `docs/mladoletni.md` |
| [ADR-000158](../odlocitve/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo | VELJAVNO | NEPREVERJENO |  |  |
| [ADR-000070](../odlocitve/ADR-000070.md) Metrike samo anonimne ali psevdonimizirane | VELJAVNO | ZDRUŽENO |  |  |
| [ADR-000064](../odlocitve/ADR-000064.md) Starši obveščeni o stiski samo pri otroku pod 15 let | VELJAVNO | ZDRUŽENO | [#1033](https://github.com/jakobskerbis/Evklid/pull/1033) | `server/instruktor/stiska-obvestilo.js`, `docs/mladoletni.md` |
| [ADR-000047](../odlocitve/ADR-000047.md) Skrite naloge meritev so šifrirane, ključ ima samo j | VELJAVNO | ZDRUŽENO | [#878](https://github.com/jakobskerbis/Evklid/pull/878), [#1149](https://github.com/jakobskerbis/Evklid/pull/1149) |  |
| [ADR-000043](../odlocitve/ADR-000043.md) Roki hrambe podatkov | VELJAVNO | ZDRUŽENO |  | `server/varnost/zasebnost.js` |
| [ADR-000042](../odlocitve/ADR-000042.md) Ime otroka nikoli k ponudniku AI | VELJAVNO | OBJAVLJENO |  | `docs/varnost-podatkov.md` |
| [ADR-000041](../odlocitve/ADR-000041.md) Pravna besedila so osnutki do pregleda pravnika | VELJAVNO | OBJAVLJENO |  | `server/jedro/vidnost.js` |
| [ADR-000034](../odlocitve/ADR-000034.md) Zapiski učenca se shranijo samo na izrecno izbiro | VELJAVNO | OBJAVLJENO | [#563](https://github.com/jakobskerbis/Evklid/pull/563) | `server/orodja/zapiski.js` |

## Prednost in zamrznitve (13)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000164](../odlocitve/ADR-000164.md) Prevod celega Evklida v angleščino je prednostna naloga | VELJAVNO | V IZVEDBI |  |  |
| [ADR-000136](../odlocitve/ADR-000136.md) Laboratorij je odmrznjen za boljše modele | VELJAVNO | V IZVEDBI | [#994](https://github.com/jakobskerbis/Evklid/pull/994), [#1669](https://github.com/jakobskerbis/Evklid/pull/1669) | `docs/laboratorij.md` |
| [ADR-000131](../odlocitve/ADR-000131.md) Oko in možgani se zgradijo na novo | VELJAVNO | NEPREVERJENO |  | `docs/3d.md` |
| [ADR-000126](../odlocitve/ADR-000126.md) 3D svet je odmrznjen | VELJAVNO | V IZVEDBI |  | `docs/3d.md` |
| [ADR-000108](../odlocitve/ADR-000108.md) Zvezek je na voljo vsem uporabnikom | VELJAVNO | OBJAVLJENO | [#1280](https://github.com/jakobskerbis/Evklid/pull/1280), [#1401](https://github.com/jakobskerbis/Evklid/pull/1401), [#1402](https://github.com/jakobskerbis/Evklid/pull/1402) | `server/zvezek.js` |
| [ADR-000101](../odlocitve/ADR-000101.md) Lean je odmrznjen | VELJAVNO | V IZVEDBI |  | `docs/lean.md`, `lean/` |
| [ADR-000100](../odlocitve/ADR-000100.md) Dnevnik v Zvezku (inštruktor odgovarja v zvezku) je ustavljen | VELJAVNO | BLOKIRANO | [#1367](https://github.com/jakobskerbis/Evklid/pull/1367) |  |
| [ADR-000095](../odlocitve/ADR-000095.md) Zamrznjena področja | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000094](../odlocitve/ADR-000094.md) Prednostna področja | VELJAVNO | PRAVILO DELA |  | `docs/koordinacija.md` |
| [ADR-000073](../odlocitve/ADR-000073.md) Kakovost obstoječega pred novimi funkcijami | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000059](../odlocitve/ADR-000059.md) Vse zadržano delo odmrznjeno | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000033](../odlocitve/ADR-000033.md) 3D j pogleda šele pri oceni vsaj 9,5 | VELJAVNO | PRAVILO DELA |  | `docs/3d.md` |
| [ADR-000012](../odlocitve/ADR-000012.md) Tedenske igre po glasovih, gradnja po izbiri j | NADOMEŠČENO | BLOKIRANO |  | `docs/igre-tedensko.md` |

## Razvojna orodja (15)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000166](../odlocitve/ADR-000166.md) Samo 30. 12. 2026: omejitev na 2 pomočnika ne velja v nobeni niti | PREKLICANO | PRAVILO DELA |  |  |
| [ADR-000165](../odlocitve/ADR-000165.md) Za prevod v angleščino omejitev pomočnikov ne velja | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000146](../odlocitve/ADR-000146.md) Trajni projektni spomin in samodejno vzdrževanje wikija | VELJAVNO | V IZVEDBI |  | `scripts/spomin.mjs`, `docs/wiki/spomin/ZACNI-TUKAJ.md`, `docs/wiki/spomin/VZDRZEVANJE.md` |
| [ADR-000143](../odlocitve/ADR-000143.md) Največ 2 pomočnika naenkrat na nit | VELJAVNO | PRAVILO DELA |  | `docs/token-rules.md`, `CLAUDE.md` |
| [ADR-000129](../odlocitve/ADR-000129.md) Niti: privzeto Sonnet 5.6, Opus 5.6 za zahtevno | VELJAVNO | PRAVILO DELA |  | `docs/token-rules.md` |
| [ADR-000124](../odlocitve/ADR-000124.md) Brez omejitve števila pomočnikov | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000121](../odlocitve/ADR-000121.md) Nočni preizkus z navideznimi datumi | VELJAVNO | ZDRUŽENO | [#1576](https://github.com/jakobskerbis/Evklid/pull/1576) | `.github/workflows/datumi-nocni.yml` |
| [ADR-000120](../odlocitve/ADR-000120.md) Tedenski pregled izboljšav delovnega toka | VELJAVNO | OBJAVLJENO |  | `docs/wiki/Procesi.md` |
| [ADR-000119](../odlocitve/ADR-000119.md) Wiki za razvoj v Obsidianu in na spletu | VELJAVNO | OBJAVLJENO | [#1573](https://github.com/jakobskerbis/Evklid/pull/1573) | `docs/wiki/Domov.md`, `scripts/wiki-splet.mjs` |
| [ADR-000103](../odlocitve/ADR-000103.md) Sonnet samo za mehansko delo | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000102](../odlocitve/ADR-000102.md) Največ en pomočnik naenkrat | NADOMEŠČENO | PRAVILO DELA |  |  |
| [ADR-000069](../odlocitve/ADR-000069.md) Nit, ki čaka na j, konča potezo | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000066](../odlocitve/ADR-000066.md) Hkratno urejanje: ena veja, en pisec | VELJAVNO | PRAVILO DELA |  |  |
| [ADR-000019](../odlocitve/ADR-000019.md) Velika nit se preda novi niti z zapisom | VELJAVNO | PRAVILO DELA |  | `docs/token-rules.md` |
| [ADR-000018](../odlocitve/ADR-000018.md) Zunaj lekcij največ 2 pomočnika na nit | NADOMEŠČENO | PRAVILO DELA |  |  |

## Koda in zgradba (5)

| Odločitev | Stanje | Izvedba | PR in napake | Kje v kodi in dokumentih |
|---|---|---|---|---|
| [ADR-000109](../odlocitve/ADR-000109.md) Koda po mapah, datoteka največ 1.500 vrstic | VELJAVNO | ZDRUŽENO | [#1409](https://github.com/jakobskerbis/Evklid/pull/1409), [#1419](https://github.com/jakobskerbis/Evklid/pull/1419) | `scripts/premakni.mjs`, `test/skripte/velikost-datotek.test.js` |
| [ADR-000055](../odlocitve/ADR-000055.md) Priprava iz zapiskov nadgradi obstoječo Pripravo na test | VELJAVNO | OBJAVLJENO | [#1086](https://github.com/jakobskerbis/Evklid/pull/1086) | `docs/priprava.md` |
| [ADR-000046](../odlocitve/ADR-000046.md) PR z novim modulom pove, kaj nadomesti | VELJAVNO | PRAVILO DELA |  | `docs/pregled.md`, `scripts/zemljevid-kode.mjs` |
| [ADR-000044](../odlocitve/ADR-000044.md) Funkcije s stroškom ali tveganjem so privzeto izklopljene | VELJAVNO | PRAVILO DELA |  | `docs/wiki/samodejno/stikala.md` |
| [ADR-000001](../odlocitve/ADR-000001.md) Aplikacija se imenuje Evklid | VELJAVNO | OBJAVLJENO | [#140](https://github.com/jakobskerbis/Evklid/pull/140) | `brand.json`, `scripts/preimenuj.js`, `test/accounts/ime.test.js` |

## Odprte odločitve

- [ADR-000117](../odlocitve/ADR-000117.md) Vlogo neodvisnega recenzenta prevzame nov AI (ČAKA NA ODOBRITEV, lastnik koordinator)
- [ADR-000151](../odlocitve/ADR-000151.md) 0⁰: vrednost 1 ali nedefinirano (ČAKA NA ODOBRITEV, lastnik preverjanje (profil A))
- [ADR-000152](../odlocitve/ADR-000152.md) 2E-5, kadar je E definirana spremenljivka (ČAKA NA ODOBRITEV, lastnik preverjanje (profil A))
- [ADR-000153](../odlocitve/ADR-000153.md) Vadnica: ali »7/20« velja kot končni številski odgovor (ČAKA NA ODOBRITEV, lastnik preverjanje (profil A))

## Zaporedja nadomestitev

- [ADR-000012](../odlocitve/ADR-000012.md) Tedenske igre po glasovih, gradnja po izbiri j → [ADR-000095](../odlocitve/ADR-000095.md) Zamrznjena področja
- [ADR-000018](../odlocitve/ADR-000018.md) Zunaj lekcij največ 2 pomočnika na nit → [ADR-000102](../odlocitve/ADR-000102.md) Največ en pomočnik naenkrat
- [ADR-000025](../odlocitve/ADR-000025.md) Marža vedno vsaj 75 % → [ADR-000096](../odlocitve/ADR-000096.md) Marža po pravilih A in B
- [ADR-000029](../odlocitve/ADR-000029.md) Nit sme navaden PR združiti sama po enem pregledu → [ADR-000057](../odlocitve/ADR-000057.md) Nič se ne združi v main brez kartice j
- [ADR-000035](../odlocitve/ADR-000035.md) Pilot s 4. letnikom → [ADR-000060](../odlocitve/ADR-000060.md) Zaprt pilot samo s polnoletnimi kandidati za maturo
- [ADR-000036](../odlocitve/ADR-000036.md) Konec pilota 15. 12. 2026 → [ADR-000093](../odlocitve/ADR-000093.md) Konec pilota 31. 1. 2027
- [ADR-000048](../odlocitve/ADR-000048.md) Objava ponoči → [ADR-000052](../odlocitve/ADR-000052.md) Objava takoj po zelenih testih
- [ADR-000050](../odlocitve/ADR-000050.md) Sprememba poziva: en zagon meritve → [ADR-000092](../odlocitve/ADR-000092.md) Sprememba poziva: dva pregleda, 3 zagoni prej in 3 potem, kartica
- [ADR-000051](../odlocitve/ADR-000051.md) ChatGPT kot revizor, njegove najdbe v register → [ADR-000105](../odlocitve/ADR-000105.md) ChatGPT je recenzent, ne avtor; njegov pregled ni obvezen
- [ADR-000052](../odlocitve/ADR-000052.md) Objava takoj po zelenih testih → [ADR-000111](../odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro
- [ADR-000056](../odlocitve/ADR-000056.md) Združitev kalkulatorja samo na kartici j → [ADR-000144](../odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice
- [ADR-000057](../odlocitve/ADR-000057.md) Nič se ne združi v main brez kartice j → [ADR-000144](../odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice
- [ADR-000058](../odlocitve/ADR-000058.md) Ena koordinacijska nit na profil prejme vse odločitve → [ADR-000084](../odlocitve/ADR-000084.md) O delu niti vpraša ta nit na svoji kartici
- [ADR-000059](../odlocitve/ADR-000059.md) Vse zadržano delo odmrznjeno → [ADR-000095](../odlocitve/ADR-000095.md) Zamrznjena področja
- [ADR-000061](../odlocitve/ADR-000061.md) Štirje statusi: formalno dokazano, računsko preverjeno, nepreverjeno, ni uspelo → [ADR-000123](../odlocitve/ADR-000123.md) Štiri stopnje preverjanja: Preverjeno, Delno preverjeno, Ni preverjeno, Napačno
- [ADR-000089](../odlocitve/ADR-000089.md) Ena nit za UI/UX (profil B) → [ADR-000141](../odlocitve/ADR-000141.md) UI/UX ima profil A
- [ADR-000102](../odlocitve/ADR-000102.md) Največ en pomočnik naenkrat → [ADR-000124](../odlocitve/ADR-000124.md) Brez omejitve števila pomočnikov
- [ADR-000103](../odlocitve/ADR-000103.md) Sonnet samo za mehansko delo → [ADR-000129](../odlocitve/ADR-000129.md) Niti: privzeto Sonnet 5.6, Opus 5.6 za zahtevno
- [ADR-000112](../odlocitve/ADR-000112.md) Koordinator B objavlja takoj po zelenih testih → [ADR-000111](../odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro
- [ADR-000124](../odlocitve/ADR-000124.md) Brez omejitve števila pomočnikov → [ADR-000143](../odlocitve/ADR-000143.md) Največ 2 pomočnika naenkrat na nit
- [ADR-000125](../odlocitve/ADR-000125.md) Izboljšave v kodi samo zapisane v wikiju, združitev na kartici → [ADR-000144](../odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice

## Kaj je treba še preveriti

Veljavne odločitve, pri katerih potrditev ali izvedba nima dokaza:

- [ADR-000084](../odlocitve/ADR-000084.md) O delu niti vpraša ta nit na svoji kartici: potrditev
- [ADR-000131](../odlocitve/ADR-000131.md) Oko in možgani se zgradijo na novo: izvedba
- [ADR-000150](../odlocitve/ADR-000150.md) Brezplačni paket je brez oglasov: potrditev in izvedba
- [ADR-000156](../odlocitve/ADR-000156.md) Meri tudi pokritost, nepreverjene trditve in lažne alarme; neodvisen nabor za biologijo: izvedba
- [ADR-000157](../odlocitve/ADR-000157.md) V preglede vključi tudi človeške strokovnjake: izvedba
- [ADR-000158](../odlocitve/ADR-000158.md) Zunanji varnostni pregled pred javno komercialno objavo: izvedba
- [ADR-000159](../odlocitve/ADR-000159.md) Postopno uvajanje v produkcijo in hitra vrnitev: izvedba
- [ADR-000160](../odlocitve/ADR-000160.md) Druga faza pilota: možnost primerjalne skupine: izvedba

## Kdaj odločitev znova presoditi

- 5. 1. 2027: [ADR-000107](../odlocitve/ADR-000107.md) Pilot in plačane meritve počakajo, da je AI spet na voljo (januar)
- 10. 1. 2027: [ADR-000149](../odlocitve/ADR-000149.md) Aplikacija ostane na modelu 5.5 do meritve v januarju
- 13. 1. 2027: [ADR-000146](../odlocitve/ADR-000146.md) Trajni projektni spomin in samodejno vzdrževanje wikija
- 15. 1. 2027: [ADR-000093](../odlocitve/ADR-000093.md) Konec pilota 31. 1. 2027
- 15. 1. 2027: [ADR-000110](../odlocitve/ADR-000110.md) Namigi v2 ostanejo izklopljeni
- 15. 1. 2027: [ADR-000114](../odlocitve/ADR-000114.md) Ponavljanje naprej še ni vklopljeno
- 20. 1. 2027: [ADR-000116](../odlocitve/ADR-000116.md) Sodbe s kodo v klepetu so privzeto vklopljene
