# Evklid kot aplikacija na telefonu

Evklid je spletna aplikacija, ki jo uporabnik namesti na začetni zaslon (PWA). Ne potrebuje
trgovine z aplikacijami: dobi svojo ikono, odpre se čez cel zaslon brez vrstice brskalnika in
deluje tudi brez povezave (shranjene naloge, učbenik, kalkulator).

Poleg tega ima Evklid pravo aplikacijo za iPhone, iPad in Android (mapa `mobile/`): glej
[mobilna-aplikacija.md](mobilna-aplikacija.md).

## Kako jo uporabnik namesti

Aplikacija to ponudi sama: kartica »Evklid kot aplikacija« na Učni poti (lahko jo skrije za
3 tedne), vrstica »Namesti aplikacijo« pod zavihkom Jaz in kartica v Nastavitvah. V že nameščeni
aplikaciji se ne pokažejo.

| Naprava | Kaj se zgodi ob dotiku |
|---|---|
| Android (Chrome, Edge, Samsung Internet) | Odpre se okno »Namesti« s posnetki zaslona; ena potrditev. |
| iPhone, iPad (Safari, Chrome) | Trije koraki: Deli → Dodaj na začetni zaslon → Dodaj. Apple drugače ne dovoli. |
| Odprto v Instagramu, Messengerju … | Navodilo, naj stran najprej odpre v brskalniku. |
| Računalnik (Chrome, Edge) | Okno »Namesti Evklid«; aplikacija se odpre v svojem oknu. |

Na iPhonu ima nameščena aplikacija svoje piškotke, zato se mora uporabnik ob prvem odprtju
morda še enkrat prijaviti (to piše tudi v navodilih).

## Kaj še zna

- Dolg pritisk na ikono (Android, računalnik): bližnjice Učna pot, Inštruktor, Učbenik, Kalkulator
  (`/?pogled=chat` …).
- Tipka Nazaj (Android, nameščena aplikacija, APK, brskalnik) gre po plasteh (`public/app.js` → `backStep`):
  najprej zapre okno, meni ali Evklidovo tipkovnico (tudi ploščo funkcij ali konstant, meni vrstice grafa in
  povečan graf v kalkulatorju), nato podstran (iz lekcije na seznam lekcij, iz 3D modela v 3D svet, iz Nastavitev
  ali Kalkulatorja na telefonu na Jaz), sicer na Učno pot. Na Učni poti sta za izhod potrebna dva pritiska
  (ob prvem obvestilo »Še enkrat pritisni Nazaj za izhod.«). Zgodovina ima tri zapise in se ne nabira.
- Aplikacija se odpre na zadnjem zaslonu (tudi odprta tema ali lekcija Učbenika); na Učno pot samo, če je od
  zadnjega obiska minilo več kot 12 ur. Odločitev pade pred prvim izrisom (`public/zacetek.js` v `<head>`,
  zapis `evklid.zadnji-zaslon`), zato Učna pot ne utripne.
- Hiter zagon (j 10. 11. 2026): ob odprtju se takoj pokaže posnetek zadnjega zaslona (`evklid.zadnji-posnetek`:
  HTML pogleda istega profila, star največ 12 ur; `public/posnetek.js` ob skritju strani), brez
  posnetka okostje. Klepet (in okno nujne pomoči) posnetka nima, ob odprtju v klepetu je okostje (j 10. 11. 2026,
  `public/zasebnost.html` §5). Posnetek drugega jezika (`g`) ali druge različice aplikacije (`r`, `meta evklid-app`)
  ne velja. Posnetek je samo slika (`main[data-posnetek]`, inert, za pravimi pogledi); pravi pogled se
  pripravi neviden pod njim in ga zamenja v istem izrisu (`pinSnapshot`, `finishStart`). Klici zagona (nastavitve,
  stanje računa, profili, pogovori) stečejo že v `<head>` (`evklidZacetek.vnaprej`; klic, ki še teče, app.js prevzame, brez prekinitve). Zasebnost (pregled
  #560): posnetek se pokaže takoj le, če lokalno stanje potrjuje isti račun (`evklid.offline.owner` kot ob
  shranjevanju) in isti odklenjen profil (seznam profilov na napravi brez `locked`). `locked` je stanje strežnika
  (geslo profila, odklep na napravo, `server/accounts/profile-lock.js`); ločenega PIN-a staršev ni. Ker zaklep
  profila z geslom lahko spremeni druga naprava (novo geslo, »Odjavi vse druge naprave«), ima tak profil (z: 1)
  najprej okostje, posnetek šele po odgovoru `/api/students` (brez povezave po seznamu na napravi). Zaklenjen
  profil in profil, ki mora nastaviti geslo, posnetka nimata. Posnetek izgine ob odjavi, menjavi računa
  (osebni ključ), menjavi profila (`dropOtherShot`), zaklepu (`openProfileLock`, tudi 423) in izbrisu profila; po odjavi ali med zaklepom se do naslednje izbire
  profila ne zapiše znova (`lahkoShrani`/`znova`). Ob polnem pomnilniku `offline.js write` najprej pobriše posnetek. HTML
  gre ob shranjevanju skozi DOMPurify, ob odprtju skozi `ociscen()` (`<template>`, brez skriptov, dogodkov in
  naslovov drugih izvorov). Vstopna stran čaka
  omrežje največ 1 s (`public/sw.js`), nato shranjena kopija iste različice. APK drži zagonski zaslon do sporočila
  »izris« (`mobile/src/app/web.tsx`). Brez utripa ob odprtju (j 16. 11. 2026): ikone vstopne strani pošlje
  strežnik že izrisane (`server/jedro/vstopna-stran.js withIcons`, `svg[data-zg]`; ob zgodovinskem slogu skrite do ikon
  obdobja, `html[data-ikone]`), posnetek nosi tudi besedila zgornje vrstice (`hd`: poraba, XP, dnevi, cilj,
  začetnica, ime; `pozabi()` jih vrne), stran se do razčlenjene spodnje vrstice ne izriše po kosih
  (`html[data-zacetek-lupina]`, varovalo 3 s), samodejna osvežitev po objavi (`reloadIfNewer`) pa enkrat dovoli posnetek
  prejšnje različice (`sessionStorage evklid.posnetek-prenos`), da se pokaže isti zaslon namesto okostja. Meri korak `tel-zagon` v `scripts/preveri-aplikacijo.cjs` (nad 1,5 s opozorilo, napaka nad 5 s ali če posnetek ni
  prva vsebina).
- `public/zacetek.js` po delih (komentarji so tu, ker datoteka šteje v proračun prvega odprtja): `izberi` (zadnji
  pogled ≤ 12 ur, zapis iz prihodnosti ne velja), `konec` (oznaki `data-zacetek`, `data-zacetek-pod` in posnetek
  izginejo v istem izrisu; varovalo 8 s, ob okostju Učne poti 20 s), `pozabi` (posnetek → okostje, izbris ključa, `lahkoShrani()` false do
  `znova()`), `lokalnoOdklenjen`/`seznamOdklenjen` (isti lastnik naprave, profil na seznamu brez `locked` in
  `needs_password`), `ociscen` (drugo čiščenje v `<template>`: brez nevarnih elementov, `on…`, `srcdoc`, `srcset`,
  tujih naslovov in `url()` v slogu), `posnetekZa` (isti profil, pogled, lekcija, tema, jezik, ≤ 12 ur; klepet nikoli),
  `koLupina` (ko je razčlenjena spodnja vrstica; prej ob vsaki spremembi), `pokazi` (najprej pred prvi pogled, nato
  pred `#tabbar`; različica `r` se preveri ob vstavitvi, ker je `meta` na koncu `<head>`; `nadgradi` za profil z
  geslom po `/api/students`), `vnaprejZacni`/`vnaprej` (GET, 15 s, enkrat, brez roka; neuspeh → `null`; najprej
  `seme`: začetni podatki strežnika, kopija za vsak klic, 60 s ali do prvega klica, ki ni GET), `zacetni` (prebere in
  odstrani `#evklid-zacetni`), okostje Učne poti (`zo-pot`, iste višine kot pravi pogled), na koncu sporočilo »izris« za APK.
- Začetni podatki za prijavljenega (j 19. 11. 2026, `docs/meritve/prijavljen-mobilno-2026-11-19.md`): ob navigaciji
  brskalnika (`Sec-Fetch-Dest: document`, `Sec-Fetch-Mode: navigate`, piškotek `sm_session`, ne `X-App-Client`)
  strežnik iste odgovore API, kot bi jih app.js zahteval ob odprtju Učne poti (račun, nastavitve, profili; pri enem
  odklenjenem profilu še pogovori, pot, XP, načini, urnik …), dobi z notranjimi klici GET skozi celo aplikacijo
  (`server/jedro/zacetni-podatki.js`, ista prijava in preverjanja, rok 1,5 s na klic) in jih vstavi v
  `<script type="application/json" id="evklid-zacetni">` (`<>&` U+2028 U+2029 ubeženi). Taka stran ima
  `Cache-Control: no-store`, `Vary: Cookie` in nima ETag (je ne shrani noben predpomnilnik, tudi service worker ne);
  zahteva service workerja ob namestitvi dobi navadno stran. Slogi zaslonov, ki jih Učna pot ne uporablja
  (`SEJA_POZNEJE`), so v `<template data-evklid-slogi>` do konca zagona (`withSessionStyles`); skener, zbirke in lige
  (`ZASLONI_POZNEJE`) app.js naloži po zagonu (`lenModul`, `zasloniPozneje`). Pasici sta znani iz `/api/config`.
  Izklop: `EVKLID_ZACETNI_PODATKI=0`. Test `test/jedro/zacetni-podatki.test.js`.
- Vstopna stran iz predpomnilnika (N-08b, j 26. 11. 2026): kopija različice service workerja se odpre takoj
  (`public/sw.js entryPage`), omrežje jo preveri v ozadju po 3 s (`revalidateEntry`: osebna stran se prekine ob glavah,
  javna z oznako različice se shrani, nova različica pobriše stare kopije, 401 prijave z geslom ali preusmeritev
  (stara povezava tunela → lastna domena) pobriše kopijo; rok 15 s,
  `ENTRY_ROK`). Povezava s skupnim geslom (`/?geslo=`) gre vedno na strežnik. Prej je čakala omrežje do 1 s.
- Skrčene datoteke JS (N-08c, j 26. 11. 2026): `server/jedro/skrci.js` (esbuild `minifyWhitespace` + `minifySyntax`, imena
  ostanejo) pred stiskanjem v `server/jedro/compress.js`, samo `public/` (ne vendor, ne `sw.js`). Vklop na produkciji in v
  `scripts/preveri-aplikacijo.cjs`, izklop `EVKLID_SKRCI=0`. Prenos prvega odprtja ~27 % manjši. Test `test/jedro/skrci.test.js`.
- Sestavljen `/app.js` (j 10. 12. 2026, »Razdeli, strežnik jo sestavi«): izvorna koda je v `public/app.js` in delih
  `public/aplikacija/*.js`, strežnik pa pošlje en modul (`server/jedro/sestava-app.js`, enkrat ob zagonu in znova le ob
  spremembi dela; skrčen in stisnjen kot druge datoteke). Brez delov v `modulepreload` in lenih odvisnostih. Ob napaki
  sestave gredo deli posebej kot prej (opozorilo v dnevniku); izklop `EVKLID_SESTAVA=0`. Test `test/jedro/app-sestava.test.js`.
- Ponovni obisk prijavljenega (N-08, 25. 11. 2026): service worker postreže shranjeno vstopno stran (brez začetnih
  podatkov, ker je osebna stran `no-store`), zato `zacetek.js` (`vnaprejPaket`, samo ko stran nadzira service worker,
  podatkov v strani ni in je bila naprava že prijavljena, `evklid.racun`; brez računov ni klica) iste podatke zahteva v enem klicu `GET /api/zacetni-podatki` (`zacetniPodatkiKlic`: isti
  `zberi` kot za stran; samo `Sec-Fetch-Site: same-origin` ali brez, ne navigacija, ne `X-App-Client`, ne predhodno
  nalaganje, piškotka seje in naprave; `no-store`, brez ETag; brez podatkov 204). Klic app.js za naslov iz paketa
  (`PAKET`) počaka paket; česar v paketu ni, gre na strežnik. Neuspeh paketa (204, napaka, star strežnik) → isti štirje
  klici kot prej; sprememba (klic, ki ni GET) pred odgovorom paket zavrže. Vsebina naslednjih tem z Učne poti
  (`kliki.js temeVnaprej`) je prenos v ozadju (`ozadje`), ki ga `finishStart` ne čaka. Meritev (telefon, CPU 4×,
  Slow 4G, strežnik 0,5 CPU): app.js pripravljen ob ponovnem obisku 4,7 → 3,3 s. Testi `test/jedro/zacetek-paket.test.js`,
  `test/jedro/pot-zagon.test.js`, `test/jedro/zacetni-podatki.test.js`.
- Pristajalna stran takoj (j 19. 11. 2026, zunanji pregled »LCP ~18 s na počasnem 4G«): obiskovalec brez seje
  (brez piškotka `sm_session`, ne aplikacija `EvklidApp/`, računi vklopljeni) dobi pristajalno stran že v HTML
  (`server/jedro/pristajalna-takoj.js landingPage`, `server/jedro/vstopna-stran.js withLanding`): isti izris kot v brskalniku
  (`public/pristajalna.js landingHtml(t, …)`, cene kot `/api/account/prices`), v jeziku, ki ga izbere brskalnik
  (`detectLanguage` prve oznake `Accept-Language`; srbska latinica ne), skrita v `<main id="view-auth" hidden
  data-vnaprej>`. `zacetek.js` (`pristajalnaVelja`) jo pokaže pred prvim izrisom (`html[data-pristajalna]`, videti kot
  `body.auth-mode`) samo, ko bi jo pokazal tudi app.js: brez sidra, poizvedba le `utm_*`/`fbclid`/`gclid`/`vir`, na
  napravi ni `evklid.racun`, `studentId`, `evklid_gost`, posnetka ali lastnika, prva oznaka `navigator.languages` je
  ista kot na strežniku, shranjen jezik isti, ne angleščina v pasu Europe/Ljubljana (`homeLanguage`). Pasici
  »Preizkusni način« in »Testna različica« pokaže takoj (`data-mock`, `data-tn`). V tej različici strani so moduli
  (`modulepreload`) v `<template id="evklid-moduli">`, slogi za druge zaslone (vsi za `account.css`) (razen `touch.css`: pravila za
  zgornjo vrstico na tablicah) pa v `<template data-evklid-slogi>` na svojem mestu (zamenja se z njimi, vrstni red ostane;
  v strani brez pristajalne že med razčlenjevanjem glave), pisavi pristajalne strani pa imata `preload`: ob pokazani strani jih `zacetek.js` vklopi po prvem izrisu
  (`evklidZacetek.poIzrisu`: `first-contentful-paint`, varovalo 3 s; `zagon.js` šele nato začne module), sicer
  takoj (`brezPristajalne`), stran pa ostane skrita do konca teh slogov (`html[data-zacetek-slogi]`, varovalo 8 s). Če
  `zacetek.js` ne teče, jih vklopi `zagon.js`. `account.js renderLanding` stran prevzame brez ponovnega izrisa
  (`sameMarkup`; animacija pogovora se ne ponovi), vsak drug zaslon jo umakne (`endPrerenderedLanding` v `authMode`
  in po `initAccount`). Moduli vstopne strani imajo `fetchpriority="low"` (ne tekmujejo s slogi). Izklop za primerjavo:
  `EVKLID_PRISTAJALNA_TAKOJ=0`. Meritev (Lighthouse 12, telefon, počasen 4G, lokalno): LCP 10,7 → 2,8 s (simulirano),
  21 → 2,2 s (pravo upočasnjevanje); test `test/jedro/pristajalna-takoj.test.js`.
- Obiskovalec hitreje do obrazca, brez odvečnih prenosov (meritev hitrosti 21. 11. 2026, primerjava z Astra AI): slovenska
  pristajalna stran nosi jedro besedil (`withSlJedro`, kot stran prijavljenega) namesto `modulepreload` celega slovarja; ob
  sidru `#registracija`, `#prijava` ali `#pozabljeno-geslo` `zacetek.js` (`obrazecObiskovalca`) stran skrije do obrazca (prej
  ~0,6 s okostje Učne poti) in sloge drugih zaslonov vklopi šele v `konec` (za obrazcem; varovalo 8 s; `.small` za namig je v
  `account.css`). Zasloni, igre, orodja kalkulatorja in cel slovar (`zasloniPozneje`, ~90 modulov, ~0,8 MB) se obiskovalcu
  prenesejo šele, ko začne izpolnjevati obrazec (`focusin`/`pointerdown` v `#view-auth form`), ali po prijavi za prvim
  izrisom Učne poti (`app.js cakajObiskovalca`, `obiskovalecKonec`). Service worker ob prvem obisku shrani prenesene
  datoteke iz predpomnilnika brskalnika (`fetch(u, { cache: "force-cache" })`), brez ponovne zahteve za vsako.
- Obrazec pred aplikacijo (meritev 21. 11. 2026: gumb »Ustvari račun« je čakal ~50 modulov `app.js`): strežnik da module
  obrazca (`OBRAZEC` v `server/jedro/vstopna-stran.js`: `zagon.js`, `account.js` z odvisnostmi, 18 datotek) na začetek seznama
  `modulepreload`. Ko `zacetek.js` (`obrazecObiskovalca`) obrazec dovoli (brez poizvedbe razen oznak vira, brez lastnika
  naprave), nastavi `evklidZacetek.obrazec`; `zagon.js` po jeziku uvozi `account.js` in `obrazecVnaprej` izriše obrazec,
  pokaže pasici in stran. `initAccount` ga v `route` prevzame brez ponovnega izrisa (vpisano in fokus ostaneta);
  `continueFlow` po prijavi ali registraciji počaka konec `initAccount` (`onReady` iz `app.js`; če ta v 15 s ne začne,
  stran naloži znova), gumb za oddajo je ta čas zaseden (`busy`, brez druge registracije). Cel slovar (`/i18n.js`,
  `/i18n/sl.js`, drugi jeziki brez jedra) je takoj za moduli obrazca (nemščina 3,1 → 1,8 s na telefonu). Lokalno (HTTP/1.1 kot meritev
  iz ZDA, 5 hladnih zagonov, mediana): računalnik s 150 ms zakasnitve 2,42 → 1,16 s, telefon (9 Mbit/s, 170 ms, CPU 4×)
  3,19 → 1,51 s; test `test/accounts/registracija-takoj.test.js`.
- Obrazec s pristajalne strani (27. 11. 2026, cilj prvi obisk ≤ 2,5 s): dotik »Začni brezplačno« ali »Prijava« (navadni sidri
  `#registracija`, `#prijava`) je prej čakal `app.js` in ~60 modulov. `zagon.js` (`obrazecSPristajalne`) na strani z
  `html[data-pristajalna]` ob sidru obrazca (tudi, če se ga je obiskovalec dotaknil še pred skriptom) nastavi
  `evklidZacetek.obrazec` in z `account.js obrazecVnaprej` izriše obrazec kot na `/#registracija` (isti izris do piksla,
  `app.js` ga prevzame brez ponovnega izrisa). Slogi za druge zaslone se na pristajalni strani ne vklopijo takoj po prvem izrisu,
  ampak ko so moduli obrazca tu (`zagon.js` po uvozu `account.js` pokliče `evklidZacetek.slogi`; varovalo 3 s, sicer v
  `konec`): prej so jim na počasni povezavi vzeli ~0,7 s. Meritev `scripts/meritve/hitrost-prvi-obisk.cjs` (z računi, kot v
  produkciji; `docs/meritve/prvi-obisk-2026-11-27.md`); test `test/accounts/registracija-takoj.test.js`. Dotik sidra, ko `app.js` že teče,
  a `renderLanding` še čaka cene (do 1,5 s): `renderLanding` izriše obrazec sidra (prej prazen zaslon, napaka že na `main`).
- Opis aplikacije (`/manifest.webmanifest`) je v jeziku vmesnika (`server/jedro/webapp.js`).
- Posnetki zaslona za okno »Namesti« so v `public/icons/screen-*.png`; ob večji spremembi videza
  jih je dobro posneti znova (telefon 390 × 844 pri 2×, računalnik 1440 × 900).

Namestitev deluje samo na naslovu `https://…` (evklid.app, ngrok, Cloudflare, Render) ali `http://localhost`.

## Naslov evklid.app

Na računalniku z aplikacijo teče tunel Cloudflare kot storitev Windows (namestitev iz nadzorne plošče
Cloudflare: Zero Trust → Networks → Tunnels → ukaz `cloudflared service install …`; javni naslov
`evklid.app` → `http://localhost:3000`). Storitev se zažene sama ob prižigu računalnika, žeton je v
njej in ne v `.env`. `scripts/telefon.js` storitev zazna (`sc query cloudflared`), preveri, da
`https://evklid.app/manifest.webmanifest` vrne Evklid, in pokaže ta naslov namesto naslova ngrok. Če se ne
odpre, izpiše, kaj preveriti, in odpre ngrok ali začasno povezavo. Domena je v `brand.json`
(`domain`), drug naslov se nastavi z `EVKLID_JAVNI_NASLOV` v `.env` (`0` izklopi).

Aplikacija, nameščena z naslova ngrok, je za telefon druga aplikacija: odpri `https://evklid.app`,
se prijavi in jo znova dodaj na začetni zaslon (napredek je na strežniku, zato se nič ne izgubi);
staro ikono lahko izbrišeš.

## Pozneje: v trgovini Google Play in App Store

Ni nujno, a nekateri starši aplikacijo iščejo v trgovini. Oboje zahteva stalni naslov, ki deluje
tudi, ko je računalnik ugasnjen (npr. Render, glej `docs/objava/objava.md`).

1. **Google Play (priporočeno najprej).** Isto aplikacijo zapakiramo kot »Trusted Web Activity«
   (orodje PWABuilder ali Bubblewrap), brez nove kode. Potrebno: razvijalski račun Google Play
   (enkratno 25 $), ime paketa (npr. `si.evklid.app`) in prstni odtis podpisnega ključa. Ta dva
   vpišemo v `.env`:

   ```
   ANDROID_PACKAGE=si.evklid.app
   ANDROID_SHA256=AB:CD:…
   ```

   Strežnik ju objavi na `/.well-known/assetlinks.json`, da Android aplikacijo odpre brez vrstice
   brskalnika. Posodobitve gredo samodejno s strežnika, nove različice v trgovino niso potrebne.
2. **App Store.** Ovoj s Capacitorjem. Potrebno: Apple Developer (99 $ na leto) in Mac za
   gradnjo. Apple zavrne aplikacije, ki so samo spletna stran v okvirju, zato bi prej dodali
   kaj, kar zna samo telefon (npr. obvestila za ponavljanje). Do takrat je na iPhonu najboljša pot
   »Dodaj na začetni zaslon«.
