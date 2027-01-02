# Koordinacija: niti, lastništvo, dovoljenja

Kdo kaj dela, kdo je lastnik katerih datotek in kaj sme nit sama. Velja za vse niti obeh profilov (j, 1. 12. 2026).

| Kaj iščeš | Kje (edini vir) |
|---|---|
| kaj je j naročil in velja zdaj | [`docs/wiki/Navodila.md`](wiki/Navodila.md) |
| kako se sprememba pregleda | [`docs/pregled.md`](pregled.md) |
| agenti, modeli, poraba, predaja niti | [`docs/token-rules.md`](token-rules.md) |
| kako j odloča in kako napisati kartico (B1–B42) | `.claude/skills/kako-odloca-j/SKILL.md` |
| pogoji pilota in ročni koraki j | [`docs/pilot-pripravljenost.md`](pilot-pripravljenost.md) |
| vse odločitve z razlogi, viri in zamenjavami (ADR) | [`docs/wiki/Odlocitve.md`](wiki/Odlocitve.md) |
| živo stanje: kdo kaj dela, naslednji korak, blokade, kaj čaka j | [`docs/wiki/spomin/TRENUTNO-STANJE.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/TRENUTNO-STANJE.md) na veji `review/chatgpt-audit` (samodejno iz delovnih zapisov niti) |
| najave med profiloma, navodila j pred združitvijo ADR | [`docs/koordinacija-stanje.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md) na isti veji |
| odprte ugotovitve AUDIT | [`docs/revizija/register.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md) na isti veji |

[#539](https://github.com/jakobskerbis/Evklid/issues/539) je dnevnik in prostor za predajo, ne vir stanja.

## 1. Pred delom

1. Poženi `node scripts/spomin.mjs zacni "<ime niti>"`: nove in spremenjene odločitve, tvoj delovni zapis, blokade in
   začasne zapore združitev (razdelek »zapora« v `docs/koordinacija-stanje.md` na živi veji). Pred **vsako** združitvijo ga
   poženi še enkrat.
2. Preveri lastnika datotek, ki jih boš spremenil (§3), in odprte PR za isto področje.
3. Če je možen spor, najavi prevzem v živem delu (datoteke, veja, PR).
4. Delaj na svoji veji in v svojem worktree. Ena veja naenkrat na pisca.

**Vsak ukaz j dobijo vsi profili** (j, 30. 12. 2026: »Naj vsak mij ukaz dobjo vsi profili«; da gre za trajna navodila in
odločitve, ne posamezna opravila, je razlaga koordinatorja). Nit, ki dobi trajno navodilo ali odločitev j, ga **takoj**
zapiše z `node scripts/spomin.mjs odlocitev`: zapis je v hipu viden obema profiloma. Posamezna opravila se ne
prepisujejo, da jih dva profila ne delata dvakrat.

Najdbo v tujem področju pošlji lastniku: kalkulator in preverjanje v register (naslednji prosti AUDIT ID), UI v
[`docs/NACRT-UX-UI.md`](NACRT-UX-UI.md) §3 (UX-1xx), drugo v živi del.

**Commit v živi del ali register ni objava.** Objava je komentar na #539 in vse, kar gre ljudem; to potrdi j.

## 2. Niti

Profil je račun Claude, nit je seja. Delo profila B je 2. 12. 2026 prevzel profil A (j); kar je j pozneje dal profilu B, je v tabeli.
Ime niti je natanko tako kot v delovnem zapisu; v oklepaju je ime, pod katerim jo poznajo starejši dokumenti.

| Profil | Nit | Odgovornost |
|---|---|---|
| A | Prevzemi delo profila B | (koordinator A) vse, kar je prej vodil koordinator B |
| A | Vzpostavi trajni projektni spomin Evklida | register odločitev, delovni zapisi, pravila in wiki (`docs/wiki/`, `scripts/spomin*`, `scripts/wiki*`) |
| A | Vzpostavi revizijski PR za ChatGPT | register AUDIT, recenzije, popravki najdb brez svoje niti |
| A | Popravi napake v kalkulatorju (AUDIT-271–276, 301) | (»Prevzemi kalkulator«) kalkulator in preverjanje odgovorov, nočna matrika |
| A | Naredi skener zanesljiv | skener |
| A | Naredi zvezek, ki bere in riše natančno | Zvezek |
| A | Priklopi ChatGPT-jevo jedro k sodbi SymPy | (»Priklopi jedro k sodbi SymPy«) jedro (`server/preverjanje/jedro/*`, `lean/`), dokazi Lean |
| A | Izboljšaj 3D modele laboratorija in atlasa | fotografski laboratorij in atlas telesa |
| A | Popravi nezanesljive teste v CI | CI in nestabilni testi |
| A | Prevedi cel Evklid v angleščino | prevod vsega v angleščino (`docs/prevodi.md`) |
| A | Naredi wiki za razvoj Evklida | tedenski pregled izboljšav, wiki na telefonu |
| B | Koordinator B | 3D svet, fakultetne lekcije, zvestoba matematičnega jedra (j, 8., 22. in 24. 12.) |

**Področja, katerih nit je končana** (stanje 30. 12. 2026). Pred spremembo vprašaj koordinatorja A; nova nit prevzame vse, kar je v §3 pod
starim imenom:

| Področje | Prejšnja nit |
|---|---|
| poziv in logika pogovora, meritve zlatega nabora, blok RACUN | Dvigni kakovost AI-inštruktorja na 8,8 |
| sodba SymPy v klepetu (`server/preverjanje/*`) | Povečaj pokritost matematičnega preverjanja |
| strežnik, kopije, prijave, transakcije (odprtih je pet PR, ki mirujejo) | Dokončaj modularizacijo in varnost strežnika |
| model znanja (stikala `EVKLID_PONAVLJANJE_NAPREJ`, `EVKLID_MOJE_NAPAKE`, `EVKLID_ZNANJE`) | Kritično oceni prenovo v Evklid 2.0 |
| 150 meril (`docs/kakovost/`) | Dvigni celoten Evklid na 9,5 |
| `docs/pilot-pripravljenost.md`, začetek pilota | Preveri pripravljenost za zaprt pilot |
| UI/UX: videz, postavitev, navigacija, dostopnost (j, 29. 12. 2026: »Ui/ux ima profil a«) | Izboljšaj UI/UX po celem Evklidu |
| odstopanja telefona in tablice od računalnika | Izboljšaj Evklid na telefonu in tablici |

Nova nit se vpiše sem s PR; ko konča, gre njeno področje v drugo tabelo.

## 3. Lastništvo datotek

Lastnik datoteko spreminja sam. Druga nit samo po najavi v živem delu in odgovoru lastnika.

| Datoteke | Lastnik |
|---|---|
| `public/graph/*`, `public/vnos-formul.js`, `public/predogled-vnosa.js`, `server/practice/check.js`, `server/live-check.js`, `server/sodba-koraka.js`, `server/lesson-math.js` | Prevzemi kalkulator |
| postavitev, navigacija, dostopnost, `public/*.css` razen `public/graph.css`, `public/okna.js`, `public/index.html`, `public/tipkovnica*.js`, `scripts/posnetki-naprave.cjs`, `docs/NACRT-UX-UI.md` | Izboljšaj UI/UX po celem Evklidu (profil A) |
| `public/zvezek/*`, `server/zvezek.js`, `test/zvezek-*.test.js` | Naredi zvezek, ki bere in riše natančno |
| `public/scan/*`, `server/scan.js` | Naredi skener zanesljiv |
| `server/racun.js`, `prompts/system_prompt.md` | Dvigni kakovost AI-inštruktorja na 8,8 |
| `server/cas.js` | profil A, preverjanje (potrdi) |
| `docs/revizija/register.md` | Vzpostavi revizijski PR za ChatGPT; vsak sme dodati vrstico |
| `docs/pilot-pripravljenost.md` | Preveri pripravljenost za zaprt pilot |
| `docs/kakovost/*`, `scripts/meritve/merila-150.mjs` | Dvigni celoten Evklid na 9,5; vsaka nit sme popraviti »Status« in »Povezano« svojih meril |
| `content/prevodi/*`, `server/prevodi/*`, `scripts/prevodi/*`, `server/jedro/strani-en.js`, `server/jedro/prevodi-strezi.js`, `server/vsebina/prevod-prikaza.js`, `docs/prevodi.md` | Prevedi cel Evklid v angleščino; kdor spremeni slovensko lekcijo, posodobi tudi njen prevod |
| `public/i18n/*` | vsak dodaja svoje ključe, samo v 6 živih jezikih |

**Skupne datoteke** (`server/app.js`, `server/db.js`, `public/i18n/sl.js`, `public/account.js`, `public/scan/solvecore.js` (last skenerja, uporablja jo tudi kalkulator),
`server/cas/worker.py`, `.github/workflows/*`): pred spremembo najava v živem delu z imeni funkcij. Manjše spremembe
na koncu datoteke ali v svoji funkciji. Kdor združi drugi, posodobi svojo vejo.

## 4. Kaj nit sme sama in kaj potrebuje j

**Stalno dovoljenje (B1c; j, 2. 1. 2027, kartica »Razširjeni seznam (1–6)«, [ADR-000168](wiki/odlocitve/ADR-000168.md); velja pred
starejšimi pravili).** Seznam je napisal koordinator, j ga je izbral.

Brez kartice nit popravi in združi:

1. napake v kodi, teste, hitrost, dokumentacijo in matematične dokaze;
2. vse najdbe revizij iz teh skupin (kartice »Popravim N napak?« ni več);
3. očitne napake v obstoječih lekcijah, nalogah in prevodih: tipkarske, slovnične, napačen rezultat ali enota;
4. majhne napake videza (prekrivanje, odrezano besedilo, neberljiv gumb); slog ostane enak;
5. nove naloge in prevode v obstoječem slogu za teme, ki že obstajajo;
6. varnostne popravke, ki samo zaprejo luknjo in ničesar ne spremenijo za učenca.

Kartica j ostane vedno za:

- nov videz, nove funkcije in nove lekcije;
- navodila AI-inštruktorju;
- cene, plačila in vse, kar stane;
- osebne podatke in brisanje podatkov;
- vse, kar gre k ljudem ali v javnost.

Pogoji so povsod isti: neodvisni pregledi po [`docs/pregled.md`](pregled.md) (število pregledov se ni spremenilo, vsebina jih
ima tri), vse najdbe popravljene, CI popolnoma zelen, pri napaki v kodi regresijski test (§8), nočna objava, dnevna meja porabe
(številke so v navodilih projekta, ne tu). V opisu PR napiši skupino (npr. »B1c, skupina 4«). O združenem dobi j kratek povzetek.

**Kje je meja** (razlaga koordinatorja in vzdrževalca spomina, ne beseda j; ob dvomu kartica):

- Prejšnja ožja pravila j ostanejo: lekcije za **fiziko na UL FMF** brez kartice (ADR-000155), zamrznjena področja in jeziki
  (ADR-000095), besedila za stisko in nujno pomoč (ADR-000027), pravna besedila (ADR-000041), lastnik kalkulatorja (§3).
- Kalkulator in preverjanje: popravek napake vrne že dogovorjeno sodbo in gre brez kartice; **novo ali drugačno pravilo** sodbe
  (kaj šteje za pravilno) je nova funkcija.
- 3D, laboratorij in skice: popravek napake gre brez kartice; nov ali predelan model, slika ali skica je nov videz.
- Dokumentacija: popravki in zapisi brez kartice; **novo ali spremenjeno pravilo j** potrebuje njegov dokaz (§11).
- Varnost: če popravek spremeni prijavo, račune, pravice ali to, kar se hrani o uporabniku, ostane na kartici.

PR z oznako NE ZDRUŽI v naslovu (med njimi #646 in #934) se ne združi brez izrecne odločitve j. Prej (B1b, 30. 12. 2026, kartica
»Limit in manj kartic«, ADR-000144) je šel brez kartice samo preverjen popravek kode.

**Pravilo B1a** (j, 1. 12. 2026, dobesedno): »Izboljšave učinkovitosti in hitrosti ne potrebujejo dodatne odobritve j,
če ne spreminjajo funkcionalnosti. Še vedno so obvezni: ustrezni neodvisni pregledi, popolnoma zelen CI, dokazljiva
meritev pred spremembo in po njej, ohranjena ali izboljšana pokritost testov, nespremenjeno vedenje aplikacije.
Odobritev j ostane obvezna za spremembe funkcionalnosti, matematičnih sodb, sistemskega poziva inštruktorja,
uporabniške izkušnje, cen, plačil, računov, osebnih podatkov in varnosti. Ob dvomu zahtevaj odobritev.« (Kjer se razlikuje
od novejšega B1c zgoraj, velja B1c.)

- Primeri: hitrejši testi in CI, zagon, nalaganje, manj računanja ali prenosa, manj žetonov agentov (ne v pozivu
  inštruktorja in ne stroški AI učencev).
- Predlogi niti, ki jih j še ni potrdil (ob dvomu kartica): meritev prej in potem je v opisu PR; pri kalkulatorju,
  preverjanju in skenerju »nespremenjeno vedenje« pomeni enake izide na `test/fixtures/preverjanje/`, zapis za
  zapisom; naenkrat je odprt en sam PR na poziv.

## 5. Kartice za j

Oblika in vsebina: skill `kako-odloca-j` §d. Kartica, ki čaka, je v živem delu (»Čaka j«); po odločitvi jo nit odstrani
in odločitev zapiše v PR. Od j zahtevaj samo tisto, kar vidi samo on (Render, Stripe, prave naprave, zasebna poročila).

## 6. Prednostni red do pilota (j, 1. 12. 2026)

1. varnost, izguba podatkov, kritične napake;
2. ugotovitve P0 in P1;
3. matematična pravilnost in preprečevanje napačnih potrditev;
4. inštruktor in pedagogika;
5. pot člana pilota;
6. prave naprave;
7. stabilnost, hitrost, stroški;
8. drobnarije.

Brez novih večjih funkcij in brez dela na zamrznjenih področjih brez j ([Navodila](wiki/Navodila.md)). Neizpolnjenih
pogojev ne prikrivaj in prioritet ne znižuj zaradi datuma.

## 7. Rast kode

Pred spremembo preveri, ali funkcija ali skupni modul že obstaja (`docs/zemljevid-kode.md`, `grep`), ali podvajaš
matematično logiko (`docs/preverjanje.md`) in ali dodajaš nepotrebno odvisnost. Brez obsežnih prepisov. Nov modul pove
v PR, kaj nadomesti (`docs/pregled.md`, »Code scope rule«).

## 8. Kdaj je naloga zaključena

- PR in commit z opisom;
- dokaz delovanja (meritev, posnetek, izpis ukaza), ne le zelen CI;
- testi, za popravek regresijski test z oznako (npr. `AUDIT-123`);
- neodvisni pregledi po `docs/pregled.md`;
- zapisane znane omejitve;
- stanje objave (združeno, objavljeno na evklid.app, preverjeno v živo ali ne).

Ugotovitev P1 se zapre šele po preizkusu v živo (`docs/pilot-pripravljenost.md` §3).

## 9. Poročilo za j

Na dokazih, ne na številu commitov: kaj je dokončano, kaj poteka in kaj je blokirano; katere kartice čakajo; kako se je
spremenila kakovost (meritve z n) in ali je pilot bližje; tri največja tveganja.

## 10. Živi del, delovni zapisi in nedosegljiva nit

- Živi del je veja `review/chatgpt-audit`. Vsaka nit ima tam svoj delovni zapis `docs/wiki/spomin/niti/<nit>.md` in ga
  shranjuje z `node scripts/spomin.mjs zapisi "<nit>" …` (ukaz sam naredi commit in push, brez worktreeja; hkratni zapisi
  dveh niti se ne prepišejo). Pregledi (`TRENUTNO-STANJE.md`, `AKTIVNE-NALOGE.md`, `BLOKADE.md`, `ODPRTE-ODLOCITVE.md`)
  nastanejo iz zapisov samodejno.
- `docs/koordinacija-stanje.md` ostane za najave med profiloma. Stanja PR, CI in štetij P0–P3 ne prepisuj.
- Zapis dejavne niti, starejši od 48 ur, je označen kot zastarel in ne velja kot stanje.
- Končana nit: `--stanje KONČANA`; zapis se prestavi v `niti/arhiv/`, nič se ne izbriše.
- **Predaja:** zapis je zastarel **in** nit v 24 urah ni odgovorila. Koordinator pripravi predajo iz delovnega zapisa
  (`docs/token-rules.md` §4). Prevzem tuje datoteke ali PR potrdi j.

## 11. Projektni spomin: kdo skrbi zanj

Trajno naročilo j, 30. 12. 2026. Vsaka nit zapiše svoje odločitve in delo. Koordinator skrbi za celovitost in ob menjavi
prevzame tudi to odgovornost. Pregled stanja profila B po naročilu j (30. 12.) trajno vzdržuje koordinator B, z istimi orodji.
Postopek (sproti, dnevno, tedensko, mesečno) in kaj teče samodejno:
[`docs/wiki/spomin/VZDRZEVANJE.md`](wiki/spomin/VZDRZEVANJE.md).
