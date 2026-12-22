# Spremljanje: kdaj dobiš opozorilo in kam (pilot, 16. 11. 2026)

Tri poti, neodvisne ena od druge:

1. **Straža** (`.github/workflows/straza.yml`, `scripts/straza.mjs`): GitHub po vsaki objavi na Renderju in po
   urniku od zunaj preveri živo stran. Urnik je vsakih 15 min, a ga GitHub v praksi zažene le na ~5–10 ur
   (izmerjeno 8.–16. 11. 2026), zato hiter alarm ob izpadu da UptimeRobot (3.). Ko preizkus ne uspe, delovni tok
   pade in **GitHub pošlje e-pošto** (komu: spodaj, »Kaj narediš ročno«). Deluje tudi, ko strežnik ne teče.
2. **Strežnik sam** pošlje e-pošto naslovom iz `EVKLID_ADMIN_EMAILS` (prek Resenda) ob dogodkih, ki jih vidi samo on:
   dnevni strošek AI nad mejo, neuspel nočni preizkus varnostne kopije, nova oznaka stiske, inštruktor AI ne dela,
   nepričakovan ponovni zagon in poln disk (`server/jedro/zdravje.js`).
3. **UptimeRobot** (brezplačen račun j, 16. 11. 2026): vsakih 5 min odpre `https://evklid.app/healthz` in ob izpadu
   pošlje e-pošto »Down«, ob vrnitvi »Up«. Če ob objavi nove različice prideta »Down« in v nekaj minutah »Up«, je bil
   to le ponovni zagon. Drugi monitor na `https://evklid.app/healthz/alarm` (21. 11. 2026) vrne 503 »alarm: <kode>«,
   dokler traja katera od okvar iz `/healthz/stanje` (spodaj), in tako v 5 min javi tudi to, kar Straža ujame šele
   po urah.

## Kaj sproži opozorilo

| Dogodek | Straža (e-pošta GitHub) | Strežnik (e-pošta skrbniku) |
|---|---|---|
| Strežnik ne odgovori (`/healthz`) | **UptimeRobot** (ne Straža): e-pošta v ~5 min | – |
| Strežnik ne odgovori ali vrne napako (`/healthz`, domača stran, `app.js`, atlas, `/api/config`) | da, ob vsakem zagonu, dokler traja | – |
| Strošek AI danes (UTC) nad `EVKLID_OPOZORILO_AI_USD` (privzeto 3 $) | da, prvo uro po preseganju (in prvo uro po drugem e-mailu) | da, z zneskom; drugič istega dne pri 3-kratniku meje |
| Nočni preizkus obnove iz kopije ni uspel (4.30–8.00) | da, prvo uro po preizkusu (ne ob prehodni napaki, ki jo strežnik čez 10 min ponovi) | da, enkrat na dan, z razlogom (`server/varnost/kopije-preveri.js`) |
| Zadnja uspešna poskusna obnova kopije zunaj strežnika je starejša od 31 dni (teče na 28 dni) | da, dokler ne uspe | da, ob vsakem neuspelem poskusu (en e-mail na dan) |
| Nova oznaka stiske (inštruktor `flag=distress`; `server/instruktor/stiska-obvestilo.js`) | – | da, takoj; v nizu največ en e-mail na 10 min s številom. Brez imena, vsebine in sporočila: vrsta, stopnja, čas in povezava `/api/admin/stiske` (prijava skrbnika), kjer oznako v 24 urah označiš kot pregledano (`pregledano_ob`). Tudi namestniku iz `EVKLID_STISKA_EMAIL_NAMESTNIK`; stran `/api/admin/stiske` odpre samo skrbnik, zato mora biti namestnik, ki naj oznake tudi pregleduje, še v `EVKLID_ADMIN_EMAILS`. E-mail velja za poslan, ko uspe vsaj enemu prejemniku (neuspeh drugemu gre samo v dnevnik). `EVKLID_STISKA_EMAIL=0` izklopi |
| Dnevna kopija baze ni narejena (`kopije.napaka`) | da, dokler traja | – |
| Šifriranje osebnih podatkov izklopljeno (`sifriranje: false`; strežnik brez `EVKLID_DATA_KEY` se v produkciji zažene samo z `EVKLID_ALLOW_PLAINTEXT=1`) | da, dokler traja | – |
| E-pošta ne gre ven (Resend zavrne ključ, preobremenjen, ni omrežja) | da, prvo uro po zadnji neuspeli pošiljki | – (e-pošta ne deluje) |
| Pomnilnik nad 85 % meje v zadnjih 30 min | da | – |
| Inštruktor AI ne dela za nikogar (`ai.deluje: false`): ni dobroimetja, neveljaven ključ (401), ključ brez dovoljenja (403), model ne obstaja (404), ali 5 zaporednih neuspelih odgovorov (napaka enega učenca, npr. 400 ali 413, ne šteje) | da, dokler traja (brez novih napak alarm poteče: po 6 h pri ključu, dobroimetju in modelu, po 1 h pri drugih) | da, takoj en e-mail na izpad (vse vrste skupaj), z navodilom, kaj popraviti; opomnik po 1 h, nato po 6 h, nato vsakih 24 h. Prvi uspešen odgovor izpad konča; nov izpad iste vrste pošlje šele 6 h po koncu prejšnjega (5 zaporednih napak, nihajoč ponudnik) oziroma 1 h po zadnjem e-mailu (ključ, dobroimetje, model); druga vrsta takoj. Napake, starejše od ure (pri ključu, dobroimetju in modelu 6 h), se ne seštevajo |
| Nepričakovan ponovni zagon (`zagoni`: premalo pomnilnika, SIGKILL, sesutje; ne objava) | da, prvo uro | da, največ en e-mail na 6 ur, z vrsto napake, če je znana |
| Disk z bazo nad `EVKLID_DISK_OPOZORILO` (privzeto 70 %, od 10. 12. 2026, prej 90 %; računano kot `df`: rezerva ext4 ne šteje kot zasedena) (`disk`) | da, dokler traja | da, pregled na 10 min, največ en e-mail na 6 ur. Po prvi objavi preveri trenutno vrednost na https://evklid.app/healthz/stanje → `disk.delez` |
| Vse e-pošte zgornjih treh vrstic skupaj (`server/jedro/zdravje.js`) | – | največ 12 pošiljk na dan (prejemnik × e-mail), od tega opomniki (isti izpad AI, disk ali zagon v 24 h) največ 8, da prvi e-mail nove okvare vedno pride; da ne porabijo kvote Resend za potrditve in gesla učencev. Čez mejo samo vrstica v dnevniku, e-mail pa ni zapisan kot poslan: poskusi se ob naslednji napaki |
| Inštruktor v preizkusnem načinu (`mock: true`) | da, dokler traja | – (v produkciji se strežnik brez `ANTHROPIC_API_KEY` ne zažene, razen z izrecnim `EVKLID_MOCK=1`) |
| Varnostni pregled sporočil z AI ne teče ali je v zadnji uri vsaj eno sporočilo ostalo nepregledano (`varnostniPregled`) | da, dokler traja (nepregledano: prvo uro) | – (koda `varnost` v `/healthz/alarm`) |
| Bliža se konec pilota (`pilot`: v pilotu je vsaj en član in do zadnjega dne `EVKLID_PILOT_DO` je 14 dni ali manj) | da, a samo 7, 3 in 1 dan prej ter zadnji dan, in tisti dan samo ob zagonu po urniku (v praksi 3 na dan) ali ročnem zagonu; pregled po teku delovnega toka Render in druge dni od 14 dni prej samo vrstica »Opozorilo« v dnevniku Straže | – (namenoma tudi brez kode v `/healthz/alarm`; »Konec pilota« spodaj) |
| PDF učbenika se ne prenese; kopija v R2 ni nastavljena | samo vrstica »Opozorilo« v dnevniku Straže | – |

Stanja, ki trajajo ves dan (strošek AI nad mejo, neuspel preizkus kopije, e-pošta), Stražo podrejo samo eno uro po
dogodku, da ne pada ves dan. Ker GitHub Stražo po urniku zažene le na ~5–10 ur, tisto uro običajno ujame samo
zagon po objavi, zato teh stanj od Straže **večinoma ne dobiš** (glej »Česar ni«). Po tej uri je v dnevniku Straže
samo »Opozorilo«. En
napačen e-naslov uporabnika (Resend 422) ni napaka e-pošte. Opozorila (PDF, R2) so vidna samo v dnevniku zagona:
Actions → Straža → zadnji zagon → korak »Preveri živo spletišče«.

## Zaščita podrobnega stanja (SEC-003)

`/healthz/stanje` javno vrne samo `id`, `razlicica`, `datoteke`, `aktivni`, `mirujeMs`, `gorMs` (in `podrobno: false`),
ko je na Renderju nastavljen `EVKLID_STANJE_TOKEN`. Podrobnosti (pošta, kopije, disk, pomnilnik, AI, zagoni,
preverjevalniki) dobi samo klic z glavo `Authorization: Bearer <žeton>` (Straža) ali klic z istega računalnika
(`scripts/nadzor.js`). `/healthz` in `/healthz/alarm` (UptimeRobot) ostaneta javna. Dokler žeton ni nastavljen, je
vse kot prej.

Vklop (naredi j, v tem vrstnem redu, sicer Straža pade z »stanje brez podrobnosti«):
1. Ustvari naključen žeton, npr. `openssl rand -hex 32` (64 znakov).
2. GitHub → Settings → Secrets and variables → Actions → New repository secret `EVKLID_STANJE_TOKEN` = žeton.
3. Render → evklid → Environment → `EVKLID_STANJE_TOKEN` = isti žeton (velja ob naslednji objavi).
4. Actions → Straža → Run workflow: zagon mora biti zelen.

Straža žeton pošlje samo na `/healthz/*` lastne domene ali `evklid*.onrender.com` po https; ročni zagon z drugim naslovom ga ne dobi.
Menjava žetona: najprej GitHub, nato Render (vmes ena Straža lahko pade).

## Ko dobiš e-pošto GitHuba »Run failed«

1. Odpri povezavo v e-pošti → korak »Preveri živo spletišče«: na koncu je slovenski povzetek, kaj ne deluje.
2. Strežnik ne odgovori: Render → evklid → Events in Logs (ali teče objava, ali je proces padel).
3. Strošek AI: e-pošta strežnika z zneskom; v aplikaciji kot skrbnik merilnik »Poraba AI« v zgornji vrstici.
4. Preizkus kopije: e-pošta strežnika z razlogom; postopek v `docs/obnova.md`.
5. E-pošta (Resend): Render → Environment `RESEND_API_KEY`, nadzorna plošča Resend.

## Strošek AI

- `server/poraba/opozorilo-ai.js`: vsakih 10 min sešteje današnjo porabo AI (vse vrste v števcu porabe, tudi aplikacija; dan
  po UTC). Ko je nad mejo, pošlje e-mail z zneskom in navodili; drugič istega dne, ko poraba doseže 3-kratnik meje,
  in znova, ko mejo med dnem spremeniš in je nova presežena. Ob neuspehu poskusi znova (do 6-krat).
- **Ni šteto:** meritev natančnosti po objavi (`server/pilot/meritev-po-objavi.js`, do 1 $ na objavo, 15 $ na teden) ima
  svojo knjigo; poglej `/api/admin/meritev-po-objavi`. Če poraba preseže mejo v zadnjih 10 minutah dneva (UTC),
  opozorila za ta dan ni (naslednji pregled šteje že nov dan).
- Javno na `/healthz/stanje` → `aiStrosek`: samo `{ nadMejo, od }`, brez zneska.
- Meja: Render → Environment → `EVKLID_OPOZORILO_AI_USD` (npr. `5`; `0` izklopi). Privzeto 3 $ na dan. V to so
  šteti tudi pregledi odgovorov, ki jih plača aplikacija (med pilotom do 1 $ na dan, `docs/stroski-ai.md`). Po prvem
  tednu pilota poglej v Števcu porabe običajno dnevno porabo in mejo nastavi malo nad njo.
- Opozorilo ničesar ne ustavi. Strošek omejujejo meje AI na učenca, račun in aplikacijo (`docs/stroski-ai.md`).

## Varnostni pregled sporočil

- `server/instruktor/nujno.js`: sporočilo inštruktorju, ki ga lokalni zaznavalnik ne ujame, pregleda še AI (Haiku). Če ponudnik
  AI ne odgovori v 5 s ali vrne napako, aplikacija poskusi še enkrat v ozadju (do 20 s); učenec na to ne čaka. Če
  ponovitev najde nujen primer, učenec dobi isto okno s številkami pomoči (še v istem odgovoru ali ob naslednjem).
  Če ne uspe niti ponovitev, okna **ni** (izpad ponudnika ni razlog za alarm), sporočilo pa se prešteje kot
  **nepregledano**.
- **Napaka povezave** (j 26. 11. 2026, U1): ko prvi poskus pade zaradi povezave (`APIConnectionError`,
  `ECONNRESET`, »socket hang up«), aplikacija takoj poskusi še enkrat v istih 5 s (le če ostane vsaj 1 s). Ob roku
  in ob odgovoru ponudnika s statusom (4xx, 5xx) takojšnje ponovitve ni (ostane ponovitev v ozadju). V dnevnik
  Renderja gre samo razred napake in koda vzroka, npr. `varnostni pregled: napaka povezave (APIConnectionError
  ECONNRESET)` ali `varnostni pregled ni uspel: APIConnectionError ECONNRESET`, nikoli besedilo napake ali sporočila.
- **Alarm `varnost`** (`/healthz/alarm`, drugi monitor UptimeRobot; Straža enako): ko pregled z AI ne teče
  (`vklopljen: false`: preizkusni način ali `EVKLID_VARNOST_VSAKO=0`) ali je v zadnji uri vsaj eno sporočilo ostalo
  nepregledano (`nepregledanoZadnjoUro: true`; tudi ob porabljenem dobroimetju). Takrat deluje samo lokalni
  zaznavalnik (ujame večino jasnih nujnih primerov, ne vseh). Alarm sam mine eno uro po zadnjem nepregledanem
  sporočilu; pri `vklopljen: false` pa ostane, dokler j ne popravi `EVKLID_VARNOST_VSAKO` ali
  `ANTHROPIC_API_KEY`. Ukrepaj: Render → Logs, išči `varnostni pregled` (koda vzroka); Anthropic Console → dobroimetje,
  omejitve ključa in stran stanja ponudnika; pri `vklopljen: false` preveri `EVKLID_VARNOST_VSAKO` in
  `ANTHROPIC_API_KEY`.
- **Kje to vidiš (enkrat na teden):** https://evklid.app/healthz/stanje → `varnostniPregled`. `vklopljen` mora biti
  `true`, pri `danes` in `vceraj` pa `"nepregledano":0`. `rok` in `napaka` povesta, kolikokrat prvi poskus ni uspel
  (posamezni so običajni, ponovitev jih večinoma reši); `zadnjeNepregledano` je datum (brez ure) zadnjega nepregledanega
  sporočila, `nepregledanoZadnjoUro` samo da/ne za zadnjo uro (alarm `varnost`).
  Javno so samo ta števila o ponudniku, nič o učencih ali zadetkih.
- **Več (samo skrbnik):** prijavljen odpri https://evklid.app/api/usage → `varnost` → `dnevi` (zadnjih 7 dni, po UTC):
  `pozni_zadetki` (ponovitev je našla nujen primer), `pozno_v_toku` in `pozno_naslednji` (učenec je okno dobil še v
  istem odgovoru oziroma ob naslednjem), `pozno_ze_okno` (okno iste vrste je že imel), `pozno_poteklo` (v 1 uri ni
  napisal ničesar več in okna ni videl), `nad_varovalko` (čez mejo več kot 10 pregledov profila na dan),
  `brez_dobroimetja` (dobroimetje pri ponudniku AI je bilo porabljeno) in `neznano` (model ni odgovoril z vrsto ali NE).
  `pozna_okna_cakajo` pove, koliko oken zdaj čaka na naslednji odgovor.
- Ko `nepregledano` raste: v Anthropic Console preveri dobroimetje in omejitve ključa. Ko zmanjka dobroimetja za
  inštruktorja, strežnik pošlje e-pošto (`ai.deluje: false`, zgoraj).

## Popravek po ugotovitvi kode: števec izidov

- Ko koda v odgovoru inštruktorja najde napako, strežnik pokliče model popravka (`server/live-check.js`
  `correction`). Za vsako tako ugotovitev kode se zapiše natanko en izid (`server/racun.js` `noteFixOutcome`; kv
  `racun_statistika`, polje `popravki` dneva; dan po UTC, zadnjih 60 dni). Samo števila po dnevu, stopnji (`OS`, `SS`,
  `FAKS`) in vrsti ugotovitve, nič o učencih ali vsebini. Štetje odgovora učencu ne spremeni. Šteje od objave te
  spremembe (december 2026); starejši dnevi polja `popravki` nimajo.
- **Kje to vidiš (samo skrbnik):** prijavljen odpri https://evklid.app/api/admin/racun-statistika?days=30 (`days` od 1
  do 60, privzeto 30; brez računov samo na računalniku s strežnikom, sicer 403). Odgovor ima oba števca,
  `racun_statistika` in `pregledi_preskoceni` (`docs/stroski-ai.md`), vsakega z `dnevi` (po datumih) in `vsota`
  (seštevek obdobja). `neberljivo` mora biti `[]`: če je v njem ime števca, je zapis v bazi pokvarjen in ničle niso
  meritev.
- **Vrsta ugotovitve** (`popravki` → stopnja → vrsta → izid):
  - `trdna`: koda ima dokaz in dejstvo za opombo (napačen račun kot rezultat, odvod, gol rezultat, vrednost neznanke).
  - `trdna_brez_dejstva`: koda je našla napako, opombe brez modela pa zanjo ni. Sem sodijo računsko dokazane napake,
    ki niso podane kot rezultat (napačen račun ali vrednost v vmesnem koraku, npr. »$7 \cdot 8 = 54$. Zdaj prištej še
    $2$.«), napačna trditev iz bloka RACUN, vrstica z uro, ostankom, zgledom ali enoto in spremenjena naloga, pa tudi
    ugotovitve hevrističnih preverb (kemija, °C) in primeri, ko koda sama dvomi, ali gre za napako (prava vrednost je
    drugje v odgovoru, zaokrožen rezultat besedilne naloge, npr. »$25 : 6 = 5$ avtobusov«, pretvorba enot, npr.
    »$3 \cdot 500 = 1{,}5$ kg«, odgovor z »namesto«).
  - `blaga`: napačen račun v pogojni vrstici (»če«, »ali«, »bi«, »if« ali »?«; lahko je namerno naveden kot primer
    napake).
- **Izid:**
  - `popravljeno`: model je vrnil popravek, učenec ga vidi.
  - `zavrnjeno_ok`: model popravka je odgovoril brez popravka, praviloma z »OK« (po njegovem napake ni). Pri `trdna` in
    `trdna_brez_dejstva` učenec takrat ne dobi ne popravka ne opombe kode (če je v istem odgovoru še blaga ugotovitev,
    dobi blago opombo kot pri `blaga`). Pri `blaga` dobi blago opombo, razen kadar jo koda izpusti (npr. prava vrednost
    je že v odgovoru ali gre za uro, ostanke ali drug številski sistem). **Za odločitev, ali naj učenec ob »OK« vseeno
    dobi opombo, je merilo `trdna` → `zavrnjeno_ok`:** to so primeri, kjer bi bila opomba kode mogoča. Dokaz kode model
    z »OK« zavrne tudi v `trdna_brez_dejstva` → `zavrnjeno_ok` (vmesni račun, blok RACUN), kjer pa so zraven hevristike
    (kemija, °C) in primeri, ko koda sama dvomi, ali gre za napako; tam je »OK« pogosto upravičen. Vsota obeh vrstic
    zato pove, kolikokrat je model z »OK« zavrnil ugotovitev kode, ne kolikokrat je povozil dokaz. Sem štejejo tudi
    redki odgovori, ki niso »OK« in niso veljaven popravek (zavrnitev modela, odgovor brez naslova »Popravek:«, daljši
    od 1600 znakov): strežnik jih obravnava enako in jih ne loči.
  - `brez_popravka_meja`: klica ni bilo, ker učenec pod mejo AI nima več prostora.
  - `napaka_klica`: klic popravka je padel.
  - `prekinjeno`: učenec je zahtevo prekinil (zaprl aplikacijo), preden je model popravka odgovoril. Če je model
    odgovoril kljub prekinitvi, šteje njegov odgovor (`popravljeno` ali `zavrnjeno_ok`).
- **Delež zavrnitev:** `zavrnjeno_ok / (popravljeno + zavrnjeno_ok)` iz `vsota`, posebej pri `trdna` in pri
  `trdna_brez_dejstva`.
- **Ne šteje se:** ugotovitev modela za pregled (ni ugotovitev kode; blaga ugotovitev kode ob njej svojega popravka ne
  dobi), odgovor brez ugotovitve in preizkusni način brez ključa AI (popravka ne poskusi).
- **Zveza s `pregledi_preskoceni`:** vzrok `meja-popravek` tam šteje trdne ugotovitve, ki so namesto popravka dobile
  opombo kode, in meje ne loči od napake klica. Od prvega celega dneva po objavi (na dan objave `meja-popravek` šteje
  tudi dogodke pred njo) in dokler je `neberljivo` prazen velja `meja-popravek` = `trdna.brez_popravka_meja` +
  `trdna.napaka_klica`.

## Konec pilota

- **Kaj se zgodi:** zadnji dan pilota je `EVKLID_PILOT_DO` (`render.yaml`; brez nastavitve velja `PILOT_DO_DEFAULT` v
  `server/accounts/pilot-meja.js`; oba 31. 1. 2027, j 1. 12. 2026). Ob polnoči po slovenskem času na koncu tega dne
  člani pilota preidejo na svoj običajni paket, registracija s kodo vabila vrne »ended«, strežnik pa ob naslednjem
  zagonu ali najpozneje v 30 min **nepovratno izbriše** porabljene kode vabil in kode na računih (`purgePilotKv`,
  `server/accounts/index.js`). Če datum podaljšaš šele po tem, se članstvo iz kod vabil ne vrne (vrne se samo
  naslovom iz `EVKLID_PILOT_EMAILS`).
- **Kje to vidiš:** https://evklid.app/healthz/stanje → `pilot`: `do` (zadnji dan, ki ga strežnik res upošteva),
  `dniDoKonca` (koledarski dnevi po slovenskem času do zadnjega dne; zadnji dan 0, po koncu negativno) in `clani`
  (ali je v pilotu vsaj en račun). Javno je samo to: brez števila članov in brez naslovov.
- **Straža** (`scripts/straza.mjs`, samo kadar je `clani: true`): 7, 3 in 1 dan pred zadnjim dnem ter zadnji dan je
  to **napaka** (delovni tok pade, GitHub pošlje e-pošto), druge dni od 14 dni prej samo vrstica »Opozorilo« v
  dnevniku zagona. Napaka namenoma ni vsak dan: Straža, ki bi bila rdeča teden dni zapored, bi te navadila na rdečo
  in skrila druge napake. Po koncu pilota ne javi ničesar več. Če pilota ne podaljšaš, ni treba narediti nič.
- **Koliko e-pošt:** na dan napake Straža pade samo ob zagonu po urniku (GitHub ga v praksi zažene 3-krat na dan,
  izmerjeno 25.–30. 11. 2026) in ob ročnem zagonu, torej prideta približno 3 e-pošte na tak dan. Pregled po teku
  delovnega toka Render konec pilota samo izpiše kot »Opozorilo«: Render teče ob vsaki združitvi, po koncu testov in
  vsako uro, Straža pa po vsakem takem teku (3–195 zagonov na dan, izmerjeno 25.–30. 11. 2026), zato bi sicer tisti
  dan prišlo toliko e-pošt, rdeč pregled po objavi pa ne bi več povedal, ali je objava kaj pokvarila. Če GitHub tisti
  dan urnika ne zažene, e-pošte ni (vrstica »Opozorilo« v dnevniku ostane); zato so dnevi napake štirje.
- **UptimeRobot (`/healthz/alarm`) konca pilota ne javi** in kode zanj ni (`server/jedro/zdravje.js` `razlogiAlarma`):
  UptimeRobot pošlje e-pošto samo ob spremembi stanja (»Down«, »Up«), zato bi alarm, ki traja več dni, skril pravi
  izpad v tem času. Tudi strežnik sam za konec pilota ne pošlje e-pošte.
- **Podaljšanje:**
  1. PR, ki v `render.yaml` spremeni `EVKLID_PILOT_DO` (in `PILOT_DO_DEFAULT`, da privzeti datum ne zaostane;
     `test/pilot/pilot-konec.test.js` pade, če je `render.yaml` pred privzetim datumom). Datum sme biti največ eno leto
     naprej.
  2. Podaljšanje velja šele, ko `pilot.do` na zgornjem naslovu pokaže novi datum, in to mora biti pred polnočjo na
     koncu zadnjega dne. Vrednost iz `render.yaml` na strežnik prenese sinhronizacija Blueprinta v Renderju
     (`docs/objava.md`), ne objava kode; lahko takoj znova zažene strežnik (~1 minuta izpada). `pilot.do` zato preveri
     nekaj minut po združitvi, ne šele po nočni objavi.
  3. Če `pilot.do` še kaže stari datum: Render → Blueprints → evklid → **Manual Sync**, ali isti datum vpiši ročno v
     Render → evklid → Environment → `EVKLID_PILOT_DO` (Save and deploy). Datum v `render.yaml` naj bo enak, sicer ga
     naslednja sinhronizacija lahko prepiše nazaj.
  4. Ne odlašaj na zadnji dan. Med pilotom se koda objavlja samo ponoči med 3. in 5. uro (`docs/posodobitve.md`),
     kode vabil pa se izbrišejo že ob polnoči: kar zadnji dan čaka na nočno objavo, pride po izbrisu. Zadnji dan in
     dan prej zato ne čakaj na noč, ampak takoj naredi 2. in 3. korak. `PILOT_DO_DEFAULT` pride na strežnik s kodo
     (ponoči; z `[nujno]` na začetku naslova PR ali z ročnim zagonom delovnega toka Render takoj po zelenih testih),
     velja pa samo, kadar `EVKLID_PILOT_DO` na strežniku ni nastavljen: nastavljena vrednost ima prednost, zato sama
     objava kode pilota ne podaljša.

## Kaj narediš ročno (enkrat)

1. **Nastavitve e-pošte GitHuba.** GitHub → Settings → Notifications → System → Actions: »Email« vklopljen in
   »Only notify for failed workflows« obkljukan.
2. **Poskusni alarm.** GitHub → Evklid → Actions → Straža → Run workflow; v polje »Drug naslov« vpiši
   `https://evklid.app/ni-strani` in zaženi. Po približno 1 minuti delovni tok pade in mora priti e-pošta. To preveri
   tvoje nastavitve (ročni zagon javi tistemu, ki ga je zagnal).
3. **Komu gredo pravi alarmi.** E-pošto o načrtovanih (samodejnih) zagonih GitHub pošlje tistemu, ki je zadnji
   spremenil vrstico `cron` v `.github/workflows/straza.yml` (ali ki je delovni tok zadnji ponovno vklopil). Na GitHubu
   odpri to datoteko → History in preveri, da je zadnja sprememba vrstice `cron` tvoja (`jakobskerbis`). Če ni, vrstico
   enkrat sam shrani (npr. dodaj in odstrani presledek).
4. **Preveri `EVKLID_ADMIN_EMAILS` in Resend** v Render → Environment. Brez njiju strežnik e-pošte ne pošlje in v
   dnevnik zapiše »e-pošta skrbniku ni poslana«.
5. **UptimeRobot.** uptimerobot.com → Register for FREE → + New monitor: HTTP(s), URL `https://evklid.app/healthz`,
   interval 5 minutes, obvestilo E-mail → Create monitor. Uspelo je, ko je monitor zelen (»Up«). Nato še drugi monitor
   enako na `https://evklid.app/healthz/alarm` (ime npr. »Evklid alarm«). Kode v odgovoru 503: `baza` (baza ne
   odgovori), `ai` (inštruktor ne dela), `posta` (Resend ne sprejema), `kopije` (dnevna kopija, kopija v R2 ali nočni
   preizkus), `disk`, `pomnilnik`, `zagon` (nepričakovan ponovni zagon v zadnji uri), `varnost` (varnostni pregled
   sporočil ne teče ali je v zadnji uri ostalo sporočilo nepregledano; »Varnostni pregled sporočil« zgoraj). Podrobnosti so v
   `/healthz/stanje`. Bližnji konec pilota ni med kodami (»Konec pilota« zgoraj). Tudi drugi monitor ob vsaki objavi
   javi »Down« in v nekaj minutah »Up« (ponovni zagon). Po
   nepričakovanem ponovnem zagonu ostane namenoma eno uro na 503 `zagon`: to ni nov izpad, e-mail o zagonu je že
   prišel. `posta` velja pri prehodni napaki Resenda (omrežje, 429, 5xx) eno uro, pri napačnem ključu (401, 403) do
   prvega uspešnega e-maila.

## Česar ni

- GitHub načrtovani zagon Straže zamakne za ure, zato stanj iz `/healthz/stanje` (strošek AI, kopija, e-pošta)
  Straža večinoma ne javi. Strošek AI in neuspel preizkus kopije ti strežnik pošlje sam po e-pošti. Napake e-pošte
  (Resend) javi samo drugi monitor UptimeRobot (`/healthz/alarm`, koda `posta`); brez njega enkrat na teden odpri
  https://evklid.app/healthz/stanje in preveri, da je pri `posta` `"napak":0` ali da je `zadnjiUspeh` novejši od
  `zadnjaNapaka`. Izpad strežnika javi UptimeRobot.
- Nastavitve brez opozorila: `EVKLID_AI_MIROVANJE_S` (privzeto 60) in za »Razloži podrobneje« (Opus, Sonnet)
  `EVKLID_AI_MIROVANJE_DEEP_S` (privzeto 180): odgovor AI, ki toliko sekund ne pošlje ničesar (niti »ping«), se prekine
  z napako »zastoj odgovora« (učenec poskusi znova, vprašanje ne šteje); `EVKLID_SIGNUPS_PER_DAY`
  (privzeto 5): novih računov z enega omrežja na dan (veljavna koda vabila v pilot to mejo obide, z eno kodo največ 3
  na dan; z omrežja nad mejo največ 10 napačnih kod na dan); `EVKLID_ZAUSTAVITEV_MS` (privzeto 20000, največ 25000 zaradi Renderjevih 30 s): koliko ob objavi čakamo na odgovore v teku, preden jih prekinemo
  z obvestilom o posodobitvi (vprašanje ne šteje).
- GitHub v javnem repozitoriju izklopi načrtovane delovne tokove po 60 dneh brez sprememb v repozitoriju (pošlje
  opozorilo). Takrat Stražo v Actions znova vklopi (in alarmi gredo tebi).
- Dodatna varovalka zunaj aplikacije (šteje tudi meritve po objavi): mesečna meja porabe v Anthropic Console
  (Settings → Limits). To nastaviš sam.
- Kopija baze zunaj Renderja (R2) ni nastavljena (`docs/obnova.md`). Ko bo, jo preverja nočni preizkus kopije.
