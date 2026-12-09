# Koordinacija: nadzorna plošča

Ta plošča pove, kdo kaj dela, kdo je lastnik katerih datotek in po katerih pravilih delamo.
Velja za vse niti obeh profilov (A in B). Naročil jo je j (j, 1. 12. 2026, naročilo koordinacije v seji koordinatorja B).

Plošča ima dva dela:
- **STALNI del** je ta datoteka na `main`. Spreminja se s PR, redko.
- **ŽIVI del** je [`docs/koordinacija-stanje.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md)
  na veji `review/chatgpt-audit`. Tam so najave, naloge, odločitve j, blokade in ukazi za sveže stanje PR, CI in P0–P3.

Komentarji v [#539](https://github.com/jakobskerbis/Evklid/issues/539) so dnevnik in prostor za predajo, ne vir stanja.

---

# STALNI DEL

## 1. Pred delom (vsaka nit, vsakič)

1. Preberi to ploščo, živi del in zadnjih 5 komentarjev #539.
2. Preveri lastništvo datotek, ki jih boš spremenil (razdelek 3).
3. Preveri odprte PR za isto področje (ukaz v živem delu).
4. Če je možen spor, najavi prevzem v živem delu, v razdelku svojega profila (datoteke, veja, PR).
5. Delaj na svoji veji in v svojem worktree. Ena veja naenkrat na pisca.

Brez uskladitve nobena nit ne spreminja datotek druge aktivne niti. Najdbo pošlji lastniku:
za kalkulator in preverjanje v register (`docs/revizija/register.md`, naslednji prosti AUDIT ID), za UI v
`docs/NACRT-UX-UI.md` §3 (UX-1xx), drugače v živi del.

**Commit v živi del ali register ni objava.** Objava je komentar na #539 in vse, kar gre ljudem; to potrdi j
(skill `kako-odloca-j` §a.1).

## 2. Niti

Profil je račun Claude, nit je seja. »potrdi« pomeni, da zapis ni preverjen in ga potrdi koordinator tega profila.

| Profil | Nit | Odgovornost |
|---|---|---|
| B | Koordinator profila B – odločitve za j | kartice za j, register revizije, živi del plošče, meritve inštruktorja, pilot (`docs/pilot-pripravljenost.md`), skener 1. 12. (AUDIT-106), blok RACUN (AUDIT-118) |
| B | Kalkulator (profil B) | kalkulator in preverjanje odgovorov (CLAUDE.md), ugotovitve AUDIT kalkulatorja, AUDIT-105 tudi v `public/scan/solvecore.js` |
| B | UI in UX izboljšave | videz, postavitev, telefon in iPad, dostopnost, `docs/NACRT-UX-UI.md`; Zvezek (#1280, viden samo za `EVKLID_ZVEZEK_EMAILS`, j: izjema od zamrznitve); veje `ccr-78afd36a-h0f54g-*` (#1243, #1271, #1280, #1282–#1287) |
| B | Evklid razvoja in stabilizacija | proces meritev poziva (#1252, `docs/instruktor/zlati-nabor.md`), pravila starost in stiska v pozivu |
| B | Skrajšaj čas testov | hitrost CI; končana 1. 12. (#1247). Nestabilni testi gredo lastniku testa |
| A | Prevzemi delo profila B (koordinator A) | potrdi |
| A | Naredi skener zanesljiv | skener (`public/scan/*`, `server/scan.js`); 1. 12. ga je delal koordinator B; potrdi |
| A | Matematično preverjanje (PV-*) | `server/cas.js`, `docs/instruktor/preverjanje.md`, nabor trditev; potrdi |
| A | Lean (L2, L3, L5) in Lean dokazi matematičnega jedra | odmrznjeno 7. 12. (j); jedro (`lean/`) od 8. 12. skupaj s koordinatorjem B (pregled zvestobe, povezava z aplikacijo); ChatGPT samo neobvezni recenzent; osnutki #1172, #1195, #1198 |

Nova nit se vpiše sem s PR. Končana nit ostane v tabeli do naslednjega čiščenja plošče.

## 3. Lastništvo datotek

Lastnik datoteke jo spreminja sam. Druga nit jo spremeni samo po najavi v živem delu in odgovoru lastnika.

| Datoteke | Lastnik | Vir |
|---|---|---|
| `public/graph/*`, `public/vnos-formul.js`, `public/predogled-vnosa.js`, `server/practice/check.js`, `server/live-check.js`, `server/sodba-koraka.js`, `server/lesson-math.js` | Kalkulator (profil B) | CLAUDE.md (#1244) |
| postavitev, `public/*.css` razen `public/graph.css`, `public/okna.js`, `public/index.html`, navigacija, dostopnost, `scripts/posnetki-naprave.cjs` | UI in UX izboljšave | vrstica za CLAUDE.md v PR #1243 (čaka j) |
| `public/tipkovnica*.js`, `docs/NACRT-UX-UI.md` | UI in UX izboljšave; potrdi | #1243 ju spreminja; v vrstici za CLAUDE.md nista |
| Zvezek: `public/zvezek/*`, `server/zvezek.js`, `test/zvezek-*.test.js` | UI in UX izboljšave; potrdi | #1280 (nove datoteke) |
| `server/racun.js` (blok RACUN) | koordinator B | register AUDIT-118 (kartica j 1. 12.) |
| `public/scan/*`, `server/scan.js` | nit A »Naredi skener zanesljiv«; 1. 12. koordinator B | register AUDIT-127–129; potrdi |
| `server/cas.js` | profil A (preverjanje); potrdi | iz najav v #539, ne iz odločitve |
| `docs/revizija/register.md` | koordinator B zapira vrstice; vsak sme dodati vrstico | `docs/pilot-pripravljenost.md` §2; CLAUDE.md (kalkulator) |
| `docs/pilot-pripravljenost.md` | koordinator B | #1258 |
| `public/i18n/*` | vsak dodaja svoje ključe, samo v 6 živih jezikih | CLAUDE.md |

**`prompts/system_prompt.md`:** vsaka sprememba se meri s tremi zagoni zlatega nabora pred njo in tremi po njej
(j, #1252, `docs/instruktor/zlati-nabor.md`). Predlog niti (j ga ni potrdil): naenkrat je odprt en sam PR na poziv.

**Skupne datoteke** (`server/app.js`, `server/db.js`, `public/i18n/sl.js`, `public/racun/account.js`, `public/scan/solvecore.js`,
`server/cas/worker.py`, `.github/workflows/*`): pred spremembo najava v živem delu z imeni funkcij. Manjše spremembe
na koncu datoteke ali v svoji funkciji. Kdor združi drugi, posodobi svojo vejo.

## 4. Kaj nit sme sama in kaj potrebuje j

**Pravilo j (B1a).** j, 1. 12. 2026, naročilo koordinacije v seji koordinatorja B, dobesedno:
»Izboljšave učinkovitosti in hitrosti ne potrebujejo dodatne odobritve j, če ne spreminjajo funkcionalnosti.
Še vedno so obvezni: ustrezni neodvisni pregledi, popolnoma zelen CI, dokazljiva meritev pred spremembo in po njej,
ohranjena ali izboljšana pokritost testov, nespremenjeno vedenje aplikacije. Odobritev j ostane obvezna za
spremembe funkcionalnosti, matematičnih sodb, sistemskega poziva inštruktorja, uporabniške izkušnje, cen, plačil,
računov, osebnih podatkov in varnosti. Ob dvomu zahtevaj odobritev.«
Prej, istega dne, na [#539](https://github.com/jakobskerbis/Evklid/issues/539#issuecomment-7309255848):
»Za izboljšave v efficienci in hitrosti ne potrebujejo odobritve, če ne bistveno spremeni funkcionalnosti.«
**Velja novejše besedilo iz naročila koordinacije**, ki je strožje: »ne spreminjajo«, ne »ne bistveno spremeni«.

Primeri: hitrejši testi in CI, zagon, nalaganje, manj računanja ali prenosa, manjši svežnji, manj žetonov
(ne v pozivu inštruktorja in ne stroški AI učencev).

**Predlogi niti, ki jih j ni izrekel** (ob dvomu kartica):
- meritev prej in potem (čas, velikost, število klicev) je v opisu PR;
- »nespremenjeno vedenje« pri kalkulatorju, preverjanju odgovorov in skenerju pomeni enake izide na referenčnih
  naborih (`test/fixtures/preverjanje/` in obstoječi testi), zapis za zapisom;
- lastništvo datotek velja tudi za B1a (to sicer zahteva CLAUDE.md).

**Kalkulator:** CLAUDE.md zanj zahteva kartico j za vsako združitev. Ta ostane, dokler j ne potrdi, da je čista
pospešitev z enakimi izidi na referenčnih naborih ne potrebuje (živi del, »Čaka j«).

**Kartica j** ostane obvezna tudi za vsako združitev, ki ni B1a, in za vsako objavo (razdelek 1).
Podrobnosti in dokazi: skill `.claude/skills/kako-odloca-j/SKILL.md`.

## 5. Kartice za j

- Povezane odločitve združi v eno kartico (največ 4 vprašanja). Vsako odločitev pošlji takoj, ko obstaja.
- Vsaka kartica pove: problem; zakaj je pomemben; možnosti; priporočilo (prvo); tveganja; kaj se zgodi ob odobritvi in kaj ob zavrnitvi.
- Od j ne zahtevaj podatkov, ki jih dobiš sam (GitHub, register, testi, meritve, dnevniki delovnih tokov).
  Vprašaj samo za tisto, kar vidi samo j (Render, Stripe, prave naprave, zasebna poročila).
- Kartica, ki čaka, je v živem delu (»Čaka j«). Ko j odloči, jo nit odstrani in odločitev zapiše v PR ali živi del.

## 6. Prioritete do pilota (10. 12. 2026)

Vir: j, 1. 12. 2026, naročilo koordinacije v seji koordinatorja B.

1. varnost, izguba podatkov, kritične napake;
2. ugotovitve P0 in P1;
3. matematična pravilnost in preprečevanje napačnih potrditev;
4. inštruktor in pedagogika;
5. pot člana pilota;
6. prave naprave;
7. stabilnost, hitrost, stroški;
8. drobnarije.

Brez novih večjih funkcij brez j. Zamrznjena področja (skill B30) ostanejo zamrznjena. Neizpolnjenih pogojev ne
prikrivaj in prioritet ne znižuj zaradi datuma. Pilot se ne začne, dokler je odprta resna napaka P0 ali P1
(skill B27, j 26. 11.); pogoji pilota so v `docs/pilot-pripravljenost.md`.

## 7. Rast kode

Pred spremembo preveri:
- ali že obstaja funkcija z istim namenom ali skupni modul (`docs/zemljevid-kode.md`, `grep`);
- ali se podvaja matematična logika (en razčlenjevalnik, en pomen »preverjeno«, `docs/instruktor/preverjanje.md`);
- ali dodajaš nepotrebno odvisnost;
- ali kompleksnost raste brez koristi.

Brez obsežnih prepisov. Nov modul pove v PR, kaj nadomesti (`docs/pregled.md`, »Code scope rule«).

## 8. Kdaj je naloga zaključena

Naloga je zaključena, ko ima:
- PR in commit z opisom;
- dokaz delovanja (meritev, posnetek, izpis ukaza), ne le zelen CI;
- teste, za popravek regresijski test z oznako (npr. `AUDIT-123`);
- neodvisne preglede po `docs/pregled.md`;
- zapisane znane omejitve;
- stanje objave (združeno, objavljeno na evklid.app, preverjeno v živo ali ne).

Zelen CI ni dokaz za produkcijo. Ugotovitev v registru ni zaprta, dokler niso izpolnjeni njeni pogoji
(pri P1 preizkus v živo, `docs/pilot-pripravljenost.md` §3).

## 9. Poročilo za j

Na dokazih, ne na številu commitov. Vsebina:
- kaj je dokončano, kaj poteka, kaj je blokirano;
- katere odločitve čakajo j (kartice);
- kako se je spremenila kakovost (meritve z n) in ali je pilot bližje;
- tri največja tveganja.

## 10. Nedosegljiva nit

Predaja se sproži, ko je razdelek profila v živem delu starejši od 24 ur **in** nit ni odgovorila na sporočilo
v 24 urah. Prazen razdelek ob uvedbi plošče (profil A) predaje ne sproži. Takrat koordinator njenega profila (ali
drugega profila, če tudi ta ne odgovori) pripravi predajo v živem delu ali v `/mnt/project-files/predaja/`
(`docs/token-rules.md` §4): opravljeno; odprti PR; nedokončano; tveganja. Prevzem tuje datoteke ali PR potrdi j.

## 11. Veljavne odločitve in pravila

| Pravilo | Kje |
|---|---|
| Trije pregledi, majhen popravek 1 + 1 | `docs/pregled.md` |
| Kakovost pred žetoni, model, predaja niti | `docs/token-rules.md` |
| Kalkulator: ena seja; prevodi: 6 živih jezikov | `CLAUDE.md` |
| B1a, prioritete do pilota, merila zaključka, poročilo, rast kode | j, 1. 12. 2026, naročilo koordinacije v seji koordinatorja B; [#539](https://github.com/jakobskerbis/Evklid/issues/539#issuecomment-7309255848) |
| Kako odloča j (B1–B42) | `.claude/skills/kako-odloca-j/SKILL.md` |
| Pogoji pilota, ročni koraki j | `docs/pilot-pripravljenost.md` |
| Revizija ChatGPT: vloge in statusi | `docs/revizija/README.md` na `review/chatgpt-audit` |
| Merjenje poziva: 3 zagoni pred, 3 po | `docs/instruktor/zlati-nabor.md` (#1252) |
| Objave: od 10. 12. ponoči 3–5 h | `docs/objava/posodobitve.md` |
| Matematični statusi in »preverjeno« | `docs/instruktor/preverjanje.md` |

---

# ŽIVI DEL

Živi del je **ena datoteka** [`docs/koordinacija-stanje.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md)
na veji `review/chatgpt-audit`, kjer živi tudi register. Vsebuje samo, česar GitHub sam ne pove:
- najave prevzema in skupnih datotek;
- naloge v teku, vrsto združevanja in odvisnosti;
- odločitve, ki čakajo j, in odločitve j po PR;
- blokade z razlogi;
- odprte P1 po ID, pilot in zadnje meritve kakovosti.

Stanja PR, CI in štetij P0–P3 ne prepisuj ročno: zastari v manj kot uri. Živi del ima ukaze, ki ga dajo sveže.

**Kako se posodablja brez sporov:**
- Vsak profil ima svoj razdelek in ureja samo svojega. Skupni razdelek (P1, pilot, meritve) ureja koordinator B.
- Vsak razdelek ima vrstico »Posodobljeno: datum, ura«. Razdelek, starejši od 24 ur, ne velja kot stanje; predaja po razdelku 10.
- Koordinator profila posodobi svoj razdelek ob vsakem večjem dogodku: združitev, nov PR, kartica j, nova P0 ali P1, meritev.
- Commit gre neposredno na `review/chatgpt-audit` z `[skip ci]`, kot pri registru:
  `git fetch origin review/chatgpt-audit && git rebase origin/review/chatgpt-audit` pred `git push`.
  Ker profila urejata različne vrstice, git spoji sam.
- Na `main` ne gre commit za vsako spremembo stanja.
