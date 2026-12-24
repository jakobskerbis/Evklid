# Varnost podatkov učencev

Kratek pregled za j in za prihodnje niti. Upravljavec podatkov je j (polnoleten), Evklid pa obdeluje
podatke učencev, med njimi mladoletnih (GDPR, ZVOP-2). Ob incidentu (vdor, izguba ključa, napačen
odgovor, ki je zakrožil): [krizni-nacrt.md](krizni-nacrt.md).

## Kaj je zaščiteno in kako

| Kaj | Zaščita | Koda |
|---|---|---|
| Pogovori (besedilo, fotografije nalog), naslovi in sprotni povzetki pogovorov, prijave napak, mnenja testerjev, urniki, kartice | šifrirano v bazi (AES-256-GCM) | `server/varnost/crypto-polje.js`, `server/varnost/zasebnost.js` |
| Veliki šifrirani zapisi (namenjeno potezam zvezka; pisanje vklopi nit Zvezka) | stisnjeno, nato šifrirano (`sealStisnjeno`: deflate, AES-256-GCM, zapis `enc1:<id>:!…`, razširitev največ 2 MB); berljivo z istim `unseal`, menjava ključa ohrani stiskanje | `server/varnost/crypto-polje.js` |
| Urnik v poročilu rasti (točka 8, 19. 11. 2026) | skrbniško poročilo (`/api/admin/rast`, samo skrbnik) iz urnika prebere le datum in vrsto dogodkov vrste test in vrne samo vsote (koliko testov, pred koliko jih je bil učenec aktiven); posameznega učenca, dogodka ali datuma ne pokaže. Pri filtru na šolo z enim ali dvema učencema so vsote blizu podatkom posameznika, zato se jih ne deli naprej | `server/pilot/rast.js` (`vedenjeReport`) |
| Prijave napak na javni strani (točka 47, 19. 11. 2026) | /zakaj-evklid pokaže samo dve števili: koliko prijav napak (odgovori inštruktorja in koraki lekcij) je bilo in koliko jih je rešenih (zaprtih); brez besedil, učencev, predmetov ali datumov. Skrbnikove prijave iz klepeta ne štejejo. Osvežitev največ vsakih 10 minut | `server/jedro/vidnost.js` (`reportStats`) |
| Gesla računov in profilov | scrypt (N = 2^17, r = 8, p = 1); stari zapisi se ob prijavi tiho zamenjajo | `server/accounts/auth.js` |
| Seje | v bazi le zgoščena vrednost žetona; piškotek HttpOnly, SameSite=Lax, Secure prek https | `server/accounts/auth.js` |
| Ugibanje gesel | omejitve: e-naslov + IP (10 / 15 min), e-naslov (30 / uro), IP (100 / 15 min), profil in račun (30 / uro), izbris računa | `server/accounts/index.js` |
| E-naslov še ni potrjen (#747) | učenje z lastnim profilom takoj (brezplačni paket, kvota omrežja kot pri nekdanjih gostih, IPv6 /56, skupna dnevna meja vseh nepotrjenih `EVKLID_UNVERIFIED_DAY_USD`), profil za otroka in drugi profil, plačila (`/api/billing/*`), izvoz, gesla profilov, aktivacijska koda (shrani se ob registraciji, porabi ob potrditvi; koda vabila v pilot, vpisana v Računu ali na `/vabilo`, se prav tako samo shrani in porabi ob potrditvi, AUDIT-138), poročilo na e-pošto, pridružitev razredu, šoli, skupini prijateljev in kvizu ter prenos profila šele po potrditvi (403 `verify`; šolska licenca za tak profil ne velja); ponovno pošiljanje povezave: račun 3 / 15 min, omrežje 10 / 15 min (429 `retry_after`). **Prevzem naslova** (»Računa nisem ustvaril jaz«, novo geslo prek e-pošte, prijava z Apple na nepotrjen račun): profili iz časa pred potrditvijo in shranjena koda se izbrišejo kot pri izbrisu računa (`dropPreConfirm`, dnevnik `unverified_takeover_cleared`), koda vabila v pilot odpade (`dropPilotInvite`, dnevnik `pilot_invite_rejected`), poraba ostane šteta za omrežje. Zaslon novega gesla in »Računa nisem ustvaril jaz« to pove pred shranjevanjem in ponudi preklic (AUDIT-135): ob odprtju povezave `{ token, check: true }` na isto pot vrne samo z veljavnim žetonom število profilov in da/ne za shranjeno kodo, brez imen, in ničesar ne spremeni. Nepotrjen račun s profilom se izbriše po 30 dneh brez dejavnosti (`server/varnost/zasebnost.js`). | `server/accounts/index.js` (`UNVERIFIED_BLOCKED`) |
| Ugibanje kod vabila v pilot (`/api/vabilo`) | IP (10 / 15 min), vse napačne kode skupaj (200 / uro); registracija s kodo z omrežja nad dnevno mejo računov (`/api/auth/register`, ki veljavno kodo spusti mimo meje) največ 10 napačnih, poteklih ali porabljenih kod na omrežje na dan (veljavne ne štejejo, da se razred z enega šolskega Wi-Fi registrira v eni uri; po 10 napačnih tudi veljavna ne obide meje; ob neveljavnem obrazcu enak odgovor za veljavno in napačno kodo) in z eno kodo največ 3 registracije mimo meje na dan, izidi te poti niso v dnevniku dostopov; prijavljen račun s kodo v Računu ali z gumbom »Pridruži se pilotu« na `/vabilo` (`/api/account/promo`, AUDIT-138): isti omejevalnik IP in skupni kot `/api/vabilo` (en števec za obe poti) in meja računa 10 napačnih ali porabljenih kod / 15 min, član pilota kode ne porabi, izidi v dnevniku dostopov (`pilot_invite_*`, tudi `pilot_invite_removed`: račun, ki ga je skrbnik odstranil ali mu je bila koda umaknjena, se s kodo ne vrne); koda samo v telesu POST (ne v naslovu in dnevnikih), odgovor samo da/ne (in »porabljena«), seznama kod ne vrne nič; v bazi samo zgoščena koda na računu in porabljene kode (`pilot_vabila`, ob izbrisu računa brez povezave na račun), izidi v dnevniku dostopov (`pilot_invite_*`) | `server/accounts/vabila.js`, `server/accounts/vabila-kode.js` |
| Brskalnik | varnostne glave (helmet): CSP brez vrinjenih skript, HSTS, nosniff, COOP, Permissions-Policy (kamera, mikrofon in senzorji le za Evklid; lokacija, plačila in USB izklopljeni), API brez predpomnjenja | `server/app.js` |
| Moji zapiski (`zapiski`: naslov, prepis rokopisa, prilepljeno besedilo samo z izbiro »To so moji zapiski – shrani«) | šifrirano v bazi (brez `EVKLID_DATA_KEY` se prepis ne shrani); fotografija se ne shrani, prepis tiskanih strani tudi ne; sklop kartic (`flashcards.topic`, nešifriran) je ime teme ali »Zapiski«, nikoli naslov; izbris posameznega zapiska izbriše tudi njegove kartice (`flashcards.zapisek_id`, ON DELETE CASCADE); v izvozu pod `other.zapiski` | `server/orodja/zapiski.js`, `server/varnost/crypto-polje.js` |
| Zvezek (`zvezki`: ime zvezka; `zvezek_strani`: poteze strani; od 9. 12. 2026 vidna vsem računom s potrjenim e-naslovom (`EVKLID_ZVEZEK_VSEM=1`; prej samo seznamu `EVKLID_ZVEZEK_EMAILS`)) | šifrirano v bazi (`seal`, v `SEALED`); meja strani in velikosti na profil; izbris profila pobriše oba (ON DELETE CASCADE); izbrisan zvezek ali stran (in njen shranjen prepis v `zvezek_prepisi`) ostane 30 dni v košu (stolpec `izbrisan`), nato ga čiščenje (ob zagonu in vsakih 6 ur) izbriše za vedno, torej najdlje 30 dni in 6 ur; »Izbriši za vedno« in »Izprazni koš« izbrišeta takoj; v izvozu pod `other.zvezki` in `other.zvezek_strani` (poteze kot JSON); na napravi samo vrsta neshranjenih strani v IndexedDB `evklid-zvezek`, ki jo `clearPrivate` izbriše (izbris profila: `clearProfile` pobriše strani tega profila); kopija na napravi se izbriše šele, ko jo strežnik sprejme | `server/zvezek.js`, `public/zvezek/shramba.js` |
| Oznaka dogodka učenja (`events.flag`: stiska `distress`, nevarna vsebina, poskus vrivanja, tema zunaj predmetov, zavrnjena fotografija; j 18. 11. 2026, pregled #846) | šifrirano v bazi razen `none`, pred šifriranjem dopolnjeno na 12 znakov (iz baze se po vsebini ali dolžini ne vidi, katera oznaka je stiska); ob stiski se tema dogodka ne shrani (`topic`, `topic_id` = NULL); varnostni odgovor se ne shrani v `answer_cache` (ne ob `flag=distress`, ne ob zadetku lokalnega zaznavalnika ali pregleda B); Napredek, izvoz in `najdi-sporocilo.js` jo odšifrirajo | `server/varnost/crypto-polje.js` (`sealFlag`, `SEALED`), `server/db.js`, `server/app.js` |
| Pregled oznake (`events.pregled`: vrsta varnostnega okna ob stiski, `pregledano_ob`, kdo je pregledal; čakajoča obvestila v `kv.stiska_obvestilo`) | šifrirano; zapisan ob vsaki oznaki razen `none` in dopolnjen na 96 znakov, da se po prisotnosti ali dolžini ne vidi, katera oznaka je stiska; rok hrambe kot oznaka (90 dni). E-mail skrbniku (in neobveznemu namestniku) nima imena, vsebine, sporočila ali id-jev. Stran skrbnika `/api/admin/stiske` pokaže čas, vrsto, stopnjo, številko profila in kodo sporočila (za `scripts/najdi-sporocilo.js`, ki na strežniku pokaže pogovor okoli sporočila); »Označi kot pregledano« se zapiše v dnevnik dostopov (`stiska_pregledano`) | `server/instruktor/stiska-obvestilo.js`, `server/varnost/crypto-polje.js` (`sealPregled`) |
| Fotografije, ki niso učno gradivo | inštruktor jih zavrne (`flag=photo`), strežnik sliko takoj izbriše; skeniranje jih zavrne | `prompts/system_prompt.md`, `server/scan.js` |
| Ime učenca pri ponudniku AI (Anthropic, j 18. 11. 2026) | model v sistemskem promptu dobi oznako `{{IME}}`, ne imena; strežnik jo zamenja z imenom samo v besedilu za učenca (tok, končno besedilo, gumbi z izbirami). Zgodovina za API in `answer_cache` hranita oznako; stari odgovori in povzetki z imenom se pred klicem zamaskirajo (cele besede; sklonjene oblike iz časa pred spremembo ostanejo). **Kar učenec sam napiše** (»Ime mi je …«, ime na fotografiji naloge), gre k modelu, kot je: to je njegovo sporočilo, ne spreminjamo ga. Zapiski: model ime na sliki zamenja z [ime]. Namesto imena gre k modelu samo slovnični spol (nastavitev »Kako naj ti inštruktor piše« ali uganjen iz imena; neznan → model se izogiba spolnim oblikam). Tedensko poročilo modela ne kliče. Test `test/varnost/zasebnost-ime-ai.test.js` | `server/varnost/ime-oznaka.js`, `server/instruktor/prompt.js` |
| Dnevniki strežnika | brez e-naslovov, besedil pogovorov, žetonov in teles zahtev | |
| Ustni izpit (`ustno_seje.stanje`: ocene z navedki učenčevih besed) | šifrirano v bazi, ob menjavi ključa znova zašifrirano (`SEALED`, K-13) | `server/orodja/ustno-api.js`, `server/varnost/crypto-polje.js` |
| Števci varnostnega pregleda sporočil (`kv` `nujno_stevci`; j 18. 11. 2026) in pozna okna | samo števila po dnevih (rok, napaka ponudnika, ponovitve, pozni zadetki, nepregledano), brez besedila, učenca, pogovora in časa zadetka; šifrirano (brez ključa berljivo), vsak dan ima vse ključe, zato zadetek zapisa ne spremeni po obliki ali dolžini; 60 dni. Javno (`/healthz/stanje`) samo rok, napaka in nepregledano, zadetki samo skrbniku (`/api/usage`). Pozno okno, ki čaka na naslednji odgovor učencu, je samo v pomnilniku (vrsta okna, največ 1 uro) in se v bazo ne zapiše; ob izbrisu profila se pobriše | `server/instruktor/nujno.js`, `server/app.js` |
| Odvisnosti | Dependabot (npm tedensko, GitHub Actions mesečno) | `.github/dependabot.yml` |

Nešifrirano ostane, kar baza potrebuje za iskanje ali ni osebno: ime (vzdevek) učenca (iskanje podvojenih
profilov), e-naslov starša (prijava), `answer_cache` (skupni preverjeni odgovori brez imen), `knowledge_items`
(le oznake nagrad), napredek in naloge iz Vadnice. Učitelji vidijo samo naloge in napredek, nikoli pogovorov.

## Ključ za šifriranje (EVKLID_DATA_KEY)

- **Nov ključ:** `node scripts/kljuc-podatkov.js` izpiše naključni ključ (32 bajtov, base64).
- **Kje živi:** samo v Render → evklid → Environment kot `EVKLID_DATA_KEY`. Ne v repozitoriju, ne v e-pošti, ne v klepetu.
- **Kopija:** shrani ga v upravitelj gesel (npr. 1Password, Bitwarden). **Brez ključa so pogovori, urniki in kartice v bazi
  za vedno neberljivi** (tudi iz varnostne kopije diska). Aplikacija namesto njih pokaže »Tega besedila ni mogoče prebrati«.
- **Prvi vklop:** ob naslednjem zagonu strežnik v ozadju zašifrira vse obstoječe vrstice (po paketih, aplikacija med tem deluje).
- **Preverjanje:** v Render → Shell `node scripts/kljuc-podatkov.js --preveri` izpiše, koliko vrstic je šifriranih,
  nešifriranih in neberljivih.
- **Brez ključa** (lokalno, testi) se podatki shranjujejo nešifrirani; v produkciji (Render, https ali
  `NODE_ENV=production`) se strežnik brez ključa ne zažene, razen z `EVKLID_ALLOW_PLAINTEXT=1` (spodaj »Spremenljivke okolja«). Datoteka `povratne-informacije.json` se s ključem ne piše več
  (mnenja so v bazi; `node scripts/povzetek-povratnih.js` jih prebere od tam).

### Menjava ključa

1. Ustvari nov ključ (`node scripts/kljuc-podatkov.js`) in ga shrani v upravitelj gesel.
2. V Render nastavi `EVKLID_DATA_KEY=<nov>` in `EVKLID_DATA_KEYS_OLD=star:<prejšnji>` (več starih: z vejico).
3. Ob zagonu strežnik vse vrstice znova zašifrira z novim ključem.
4. Ko `--preveri` ne pokaže več vrstic »s starim ključem«, `EVKLID_DATA_KEYS_OLD` odstrani. Stari ključ hrani še
   toliko časa, kolikor se hranijo varnostne kopije: 7 dni na disku (ročne do 22 dni), 30 dni zunaj Renderja (kopije zunaj so
   šifrirane s ključem, izpeljanim iz `EVKLID_DATA_KEY`; brez starega ključa se jih ne da odpreti).

Ključ zamenjaj takoj, če je kdaj prišel v napačne roke (in sledi kriznemu načrtu).

## Roki hrambe

Vse vrednosti so v `server/varnost/zasebnost.js` (`RETENTION`); čiščenje teče ob zagonu in nato enkrat na dan.

| Podatek | Rok |
|---|---|
| Fotografije nalog v pogovorih | 7 dni (`EVKLID_IMAGE_DAYS`); nato opomba namesto slike, besedilo ostane |
| Fotografija, ki ni učno gradivo | se ne shrani |
| Fotografija zapiskov (Moji zapiski) | se ne shrani; prepis rokopisa (in prilepljeno besedilo z izbiro »shrani«) ostane, dokler ga učenec ne izbriše ali ne izbriše profila; prilepljeno besedilo brez izbire se zavrže takoj po izdelavi kartic |
| Priprava na test iz zapiskov (`priprave`, `priprava_viri`, `priprava_izvirniki`; še brez vmesnika) | izbris kadar koli (takoj, z viri in izvirniki); samodejno 30 dni po datumu testa, brez datuma 30 dni po zadnji uporabi priprave, nov datum začne nov rok (`server/priprava/ciscenje.js`, dnevno čiščenje). Naslov in ime datoteke šifrirana, izvirnik (fotografija, PDF, Word, PowerPoint, prilepljeno besedilo) šifriran binarno; brez `EVKLID_DATA_KEY` se izvirnik ne sprejme. Izvirniki ne gredo v varnostne kopije (`server/varnost/kopije.js`) in ne v izvoz (izvoz ima pripravo in metapodatke virov; izvirnik lastnik prenese posamično). Izbris priprave, vira, profila in računa s `secure_delete`; posnetek diska pri Renderju (7 dni) ima živo bazo z izvirniki. Obnova iz kopije vrne posamič izbrisane priprave brez izvirnikov (naslov, imena datotek), kot pri drugih vsebinah; izbrisi profilov in računov se ponovijo. Menjava ključa izvirnike zašifrira znova (`encryptionSteps`, `--preveri` jih šteje). Meje: datoteka 15 MB (fotografija 10 MB), 20 virov na pripravo, 20 priprav in 50 MB na profil, 100 MB vseh izvirnikov na strežniku (`EVKLID_PRIPRAVA_PROSTOR_MB`), eno nalaganje naenkrat na profil |
| Potekle seje in odklepi profilov | izbrisani takoj po poteku |
| Števci omejitev poskusov (`omejitve`: prijava, gesla, kode, registracije, e-pošta; REV-SRV-007) | samo ključ kot HMAC (skrivnost iz `EVKLID_DATA_KEY`, kot naslovi IP v dnevniku dostopov; brez e-naslova ali IP), začetek okna in število; izbrisani ob poteku okna (15 min do 24 ur), ob uspešni prijavi ali ko jih izrine meja 20.000 na omejevalnik; v varnostne kopije ne gredo (`server/accounts/auth.js` `Throttle`, `server/varnost/kopije.js`) |
| Dnevnik e-pošte (preprečuje dvojna sporočila) | 1 leto; obvestilo o neaktivnem računu 760 dni (do izbrisa) |
| Oznake dogodkov (`events.flag` razen `none`, tudi stiska) | 90 dni (`RETENTION.flagDays`); nato `none`, dogodek učenja ostane. Brez ključa se nič ne briše; neberljiva oznaka (manjka stari ključ) ostane in se v dnevniku samo prešteje. Stare nešifrirane oznake ostanejo v varnostnih kopijah do njihovega poteka (največ 30 dni); varnostni odgovori z `flag=distress`, shranjeni v `answer_cache` pred tem popravkom, se izbrišejo ob prvem dnevnem čiščenju (`purgeCachedDistress`); tisti s `flag=none`, ob katerih je stisko našel samo lokalni zaznavalnik ali pregled B, iz besedila niso prepoznavni in ostanejo do roka predpomnilnika (30 dni) |
| Potrjen račun brez dejavnosti (samo z `EVKLID_NEAKTIVNI=1`) | obvestilo po 12 mesecih (mladoletnim s »ti«), izbris po 24 mesecih, nikoli brez poslanega obvestila in najprej 30 dni po njem; šolski računi izvzeti; docs/izbris-izvoz.md »Neaktivni računi« |
| Dnevnik obvestil na telefon | 90 dni |
| Predpomnjen splošen odgovor inštruktorja (`answer_cache`, brez imena učenca) | 30 dni |
| Ročna varnostna kopija baze (`obnovi-kopijo.js --zdaj`) | zadnje 3, največ 22 dni (`server/varnost/kopije.js`; + 7 dni posnetka diska = 30); dnevne 7 dni; baza pred obnovo 14 dni |
| Dnevnik dostopov | 1 leto |
| Plačilo Stripa, ki ga ni mogoče pripisati računu (`kv` `stripe_unmatched:*`: id-ji Stripa, znesek, razlog, `parent_uid`; brez e-naslova) | 365 dni, nato izbris (`server/varnost/zasebnost.js` `runRetention`) |
| Račun brez potrjenega e-naslova, brez profilov, plačil in seje | 30 dni |
| Gostje brez seje | 30 dni (`server/accounts/guest.js`) |
| Pogovori, napredek | dokler jih uporabnik ne izbriše ali izbriše računa |

## Dnevnik dostopov

Tabela `audit_log` beleži prijave (uspešne in neuspešne), odjave, zahteve in ponastavitve gesla, izvoz in izbris računa,
nastavitev gesla profila in napačne odklepe, dejanja skrbnika (šole, licence, aktivacijske kode), izvoz razreda (učitelj)
in izvoz za šolo. Naslov IP ni shranjen, le zgoščena vrednost (HMAC s skrivnostjo strežnika): enaki vrednosti pomenita isti
naslov. Ob izbrisu računa vrstice ostanejo brez povezave na račun. Branje: `node scripts/dnevnik-dostopov.js [e-naslov]`.

## Naprava, izvoz in izbris (2026-11-06)

- **Service worker** (`public/sw.js`) shrani samo javne odgovore API (teme, lekcije `/api/lesson`, poti, programi, viri, formule, učbenik, pole) in nikoli odgovora z `Cache-Control: private` ali `no-store`. Profili, pogovori, napredek, račun in šola gredo samo prek omrežja. Stari predpomnilnik z vsemi odgovori (`…-api`) se ob novi različici pobriše.
- **Lekcije brez povezave**: osebna pot `/api/students/:id/lesson` (test predznanja, paket) se ne shrani; ob ogledu lekcije service worker shrani javno kopijo `/api/lesson?id=` (samo besedilo, brez učenčevih polj), ki jo učbenik brez povezave odpre.
- **Brez povezave** se aplikacija odpre z očiščenimi nastavitvami (`/api/config` brez skrbniških zastavic), seznamom profilov (id, ime, nastavitve) in paketom vaj v `localStorage` (`public/offline.js`); pogovorov brez povezave ni.
- **Osebni podatki na napravi** (`PRIVATE_KEYS` v `public/offline.js`): `evklid.offline.*` (paketi, vrsta, profili, lastnik, zadnje znano stanje prvega preizkusa znanja člana pilota za kartico na Učni poti), `scan.*`, `work.*`, `graph.*`, `sci.*`, `goalSeen.*`, `schedule*`, `ours.*`, `levelup.*`, `sim.*` (začeta poskusna pola na čas; izraz `SIM_KEYS`, tudi v izvozu podatkov in ob izbrisu profila), `lab.meritve.*` (meritve v laboratoriju, tudi v izvozu podatkov in ob izbrisu profila), `teacherClasses` (učiteljev ključ razreda!), `evklid_invite_name`, `evklid_koda`, `evklid_ref`, `evklid.vabilo` (koda vabila v pilot), `studentId`. Nastavitve videza ostanejo.
- **Kdaj se naprava pobriše** (`clearPrivate`): odjava (tudi z zaklenjenega profila), izbris računa, vsak drug konec seje (iztek, »Odjavi vse druge naprave«, odjava drugje: `initAccount` in `route()` ob `!logged_in`, kadar je naprava imela lastnika) in prijava v drug račun (`checkOwner`; tudi prva prijava po namestitvi, kadar so na napravi podatki brez znanega lastnika). Izbris profila pobriše njegove ključe (`clearProfile`). Neposlani odgovori vaj gredo pred odjavo na strežnik (največ 6 s, nato se odjava nadaljuje).
- **Izvoz vseh podatkov** (zavihek Račun): profili, pogovori, prijave napak (vseh vrst), mnenja, kartice (tudi nepreverjene), igre in urnik ter vse ostale tabele z vrsticami računa ali profilov (`other`, `server/varnost/zasebnost.js` `exportOtherTables`: `student_id`, `parent_id`, lastnik razreda, kupec in prejemnik darila, priporočila, ustanovitelj šole, avtor naloge razreda), brez gesel, žetonov (tudi `store_account_token`) in zgoščenih vrednosti; šifrirano odšifrirano. Podatki z naprave (`device`: zgodovina skenerja, neposlani odgovori, kalkulator, zapis postopka) samo za profile tega računa. **Ni v izvozu**: fotografije nalog iz pogovorov (`messages.api_content`, hranijo se 7 dni; izvoz ima le oznako `has_image`).
- **Izbris profila ali računa**: vse tabele profila se izbrišejo prek tujih ključev; mnenja (`feedback`), dnevnik obvestil (`push_log`), članstvo učitelja v šoli (`school_teachers`) in učiteljevi razredi (`classes` z `owner_parent_id`, s člani, oznakami in nalogami) prek sprožilcev; `schools.created_by` in `class_assignments.created_by` postaneta NULL. Kopija mnenj v JSON (brez šifriranja) se po izbrisu prepiše. Ostanejo samo zapisi, ki jih zahteva zakon ali obračun, brez povezave na račun: plačila in soglasja plačnika (`billing_consents` z `payer_email`, `store_subscriptions`, `guarantees`, `podari_fund`), darila (`gifts`), poraba AI brez profila (`usage`) in dnevnik dostopov (1 leto). Tako piše tudi `public/zasebnost.html` §5.
- **Predpomnilnik odgovorov** (`answer_cache`, P3): ime učenca se zamenja z `{{IME}}` kot cela beseda (`giu`). Če ime ostane kot začetek besede (sklonjena oblika »Jakobu«, »Lanom«, »Ani«), se odgovor za druge učence ne shrani.
- **Vaje brez povezave** (P2): sinhronizacija sprejme samo naloge, ki jih je strežnik izdal (`offline_issued`, 14 dni). Vse štejejo v napredek, XP (in s tem lige) pa samo prvih 10 na dan (`RULES.offlineXpPerDay`, kot dnevni sklop). Največ 8 paketov na dan na profil (`offline_packs`).

## Spremenljivke okolja

- `EVKLID_DATA_KEY` – ključ za šifriranje (obvezno na javnem strežniku: v produkciji, tj. `RENDER`, `NODE_ENV=production`
  ali `EVKLID_BASE_URL` s https, se strežnik brez njega ne zažene; `/healthz/stanje` → `sifriranje`, Straža pade ob `false`).
- `EVKLID_ALLOW_PLAINTEXT=1` – samo izrecna izjema: produkcija brez ključa se vseeno zažene (podatki nešifrirani).
- `EVKLID_DATA_KEYS_OLD` – stari ključi med menjavo (`id:ključ,id:ključ`).
- `EVKLID_IMAGE_DAYS` – koliko dni ostanejo fotografije nalog (privzeto 7).
