# Koordinacija: nadzorna plošča

Ta plošča pove, kdo kaj dela, kdo je lastnik katerih datotek in po katerih pravilih delamo.
Velja za vse niti obeh profilov (A in B). Naročil jo je j 1. 12. 2026.

Plošča ima dva dela:
- **STALNI del** je ta datoteka na `main`. Spreminja se s PR, redko.
- **ŽIVI del** je [`docs/koordinacija-stanje.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md)
  na veji `review/chatgpt-audit`. Tam so naloge, odprti PR, blokade, odločitve, ki čakajo j, štetja P0–P3, pilot in meritve.

Komentarji v [#539](https://github.com/jakobskerbis/Evklid/issues/539) so dnevnik in prostor za predajo, ne vir stanja.
Kadar se #539 in plošča razlikujeta, velja novejši zapis; koordinator ploščo popravi.

---

# STALNI DEL

## 1. Pred delom (vsaka nit, vsakič)

1. Preberi to ploščo, živi del in zadnjih 5 komentarjev #539.
2. Preveri lastništvo datotek, ki jih boš spremenil (razdelek 3).
3. Preveri odprte PR za isto področje:
   `gh api "repos/jakobskerbis/evklid/pulls?state=open&per_page=100" -q '.[]|"\(.number) \(.head.ref) \(.title)"'`.
4. Če je možen spor, najavi prevzem v #539 (katere datoteke, veja, PR). Pisanje na #539 potrdi j (skill `kako-odloca-j`, B36).
5. Delaj na svoji veji in v svojem worktree. Ena veja naenkrat na pisca.

Brez uskladitve nobena nit ne spreminja datotek druge aktivne niti. Najdbo pošlji lastniku:
za kalkulator in preverjanje v register (`docs/revizija/register.md`, naslednji prosti AUDIT ID), za UI v
`docs/NACRT-UX-UI.md` §3 (UX-1xx), drugače v #539.

## 2. Niti

Profil je račun Claude, nit je seja. »potrdi« pomeni, da zapis ni preverjen in ga potrdi koordinator tega profila.

| Profil | Nit | Odgovornost |
|---|---|---|
| B | Koordinator profila B – odločitve za j | kartice za j, register revizije, živi del plošče, meritve inštruktorja, pilot (`docs/pilot-pripravljenost.md`), skener 1. 12. (AUDIT-106), blok RACUN (AUDIT-118) |
| B | Kalkulator (profil B) | kalkulator in preverjanje odgovorov (CLAUDE.md), ugotovitve AUDIT kalkulatorja, AUDIT-105 tudi v `public/scan/solvecore.js` |
| B | UI in UX izboljšave | videz, postavitev, telefon in iPad, dostopnost, `docs/NACRT-UX-UI.md` |
| B | Evklid razvoja in stabilizacija | proces meritev poziva (#1252, `docs/zlati-nabor.md`), pravila starost in stiska v pozivu |
| B | Skrajšaj čas testov | hitrost CI; končana 1. 12. (#1247). Nestabilni testi gredo zdaj lastniku testa |
| A | Prevzemi delo profila B (koordinator A) | potrdi |
| A | Naredi skener zanesljiv | skener (`public/scan/*`, `server/scan.js`); potrdi, glej živi del »čaka j« |
| A | Matematično preverjanje (PV-*) | `server/cas.js`, `server/cas/worker.py`, `docs/preverjanje.md`, nabor trditev; potrdi |
| A | Lean (L2, L3, L5) | zamrznjeno 1. 12. (skill B30); osnutki #1172, #1195, #1198 |

Nova nit se vpiše sem s PR. Končana nit ostane v tabeli do naslednjega čiščenja plošče.

## 3. Lastništvo datotek

Lastnik datoteke jo spreminja sam. Druga nit jo spremeni samo po najavi v #539 in odgovoru lastnika.

| Datoteke | Lastnik | Vir |
|---|---|---|
| `public/graph/*`, `public/vnos-formul.js`, `public/predogled-vnosa.js`, `server/practice/check.js`, `server/live-check.js`, `server/sodba-koraka.js`, `server/lesson-math.js` | Kalkulator (profil B) | CLAUDE.md (#1244) |
| `public/*.css` razen `public/graph.css`, `public/okna.js`, `public/index.html`, `public/tipkovnica*.js`, navigacija, `scripts/posnetki-naprave.cjs`, `docs/NACRT-UX-UI.md` | UI in UX izboljšave | #539 (7309255848), PR #1243 (vrstica v CLAUDE.md, čaka j) |
| `prompts/system_prompt.md` | en odprt PR naenkrat, za vse niti; meritev po `docs/zlati-nabor.md` | j 1. 12. (#1252) |
| `server/racun.js` (blok RACUN) | koordinator B | register AUDIT-118 (kartica j 1. 12.) |
| `public/scan/*`, `server/scan.js` | profil A (skener); 1. 12. izjemoma B | register AUDIT-127–129; #539 (7305023510); potrdi |
| `server/cas.js`, `server/cas/worker.py` | profil A (preverjanje) | #539 (7186210981, 7223952316); potrdi |
| `public/i18n/*` | vsak dodaja svoje ključe, samo v 6 živih jezikih | CLAUDE.md |
| `docs/revizija/register.md` | koordinator B; vsak sme dodati vrstico | register README |
| `docs/pilot-pripravljenost.md` | koordinator B | #1258 |

**Skupne datoteke** (`server/app.js`, `server/db.js`, `public/i18n/sl.js`, `public/account.js`, `public/scan/solvecore.js`,
`server/cas/worker.py`, `.github/workflows/*`): pred spremembo napoved v #539 z imeni funkcij. Manjše spremembe na
koncu datoteke ali v svoji funkciji. Kdor združi drugi, posodobi svojo vejo.

## 4. Kaj nit sme sama in kaj potrebuje j

**Sama (pravilo j 1. 12. 2026, B1a, [#539](https://github.com/jakobskerbis/Evklid/issues/539#issuecomment-7309255848)):**
izboljšava hitrosti ali učinkovitosti, ki funkcionalnosti ne spremeni. Primeri: hitrejši testi in CI, zagon,
nalaganje, manj računanja ali prenosa, manjši svežnji, manj žetonov. Pogoji ostanejo:
- neodvisni pregledi po `docs/pregled.md`;
- popolnoma zelen CI;
- meritev prej in potem v opisu PR (čas, velikost, število klicev);
- pokritost s testi ostane enaka ali boljša;
- vedenje ostane enako. Pri kalkulatorju, preverjanju odgovorov in skenerju: enaki izidi na referenčnih naborih, zapis za zapisom.

**Odobritev j (kartica) ostane obvezna za:**
- funkcionalnost in matematične sodbe (»pravilno«, »napačno«, »preverjeno«);
- sistemski poziv inštruktorja in vse, kar gre modelu;
- uporabniško izkušnjo (besedilo, postavitev, vrstni red, kar uporabnik vidi);
- cene, plačila, stroške AI, račune in osebne podatke;
- varnost in mladoletne;
- vsako združitev, ki ni B1a, in vsako objavo besedila na GitHubu.

Ob dvomu: kartica. Podrobnosti in dokazi: skill `.claude/skills/kako-odloca-j/` (PR #1259).

## 5. Kartice za j

- Povezane odločitve združi v eno kartico (največ 4 vprašanja). Vsako odločitev pošlji takoj, ko obstaja.
- Vsaka kartica pove: problem; zakaj je pomemben; možnosti; priporočilo (prvo); tveganja; kaj se zgodi ob odobritvi in kaj ob zavrnitvi.
- Od j ne zahtevaj podatkov, ki jih dobiš sam (GitHub, register, testi, meritve, dnevniki delovnih tokov).
  Vprašaj samo za tisto, kar vidi samo j (Render, Stripe, prave naprave, zasebna poročila).
- Kartica, ki čaka, je v živem delu (»Čaka j«). Ko j odloči, jo nit odstrani in odločitev zapiše v PR ali #539.

## 6. Prioritete do pilota (10. 12. 2026)

1. varnost, izguba podatkov, kritične napake;
2. ugotovitve P0 in P1;
3. matematična pravilnost in preprečevanje napačnih potrditev;
4. inštruktor in pedagogika;
5. pot člana pilota;
6. prave naprave;
7. stabilnost, hitrost, stroški;
8. drobnarije.

Brez novih večjih funkcij brez j. Zamrznjena področja (skill B30) ostanejo zamrznjena. Neizpolnjenih pogojev ne
prikrivaj in prioritet ne znižuj zaradi datuma. Pilot se ne začne, dokler je odprta P0 ali P1 (pravilo g10,
`docs/pilot-pripravljenost.md`).

## 7. Rast kode

Pred spremembo preveri:
- ali že obstaja funkcija z istim namenom ali skupni modul (`docs/zemljevid-kode.md`, `grep`);
- ali se podvaja matematična logika (en razčlenjevalnik, en pomen »preverjeno«, `docs/preverjanje.md`);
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

Če nit ne odgovori v #539 ali je ustavljena, koordinator njenega profila pripravi predajo v #539 ali v
`/mnt/project-files/predaja/` (`docs/token-rules.md` §4): opravljeno; odprti PR; nedokončano; tveganja.
Prevzem tuje datoteke ali PR potrdi j.

## 11. Veljavne odločitve in pravila

| Pravilo | Kje |
|---|---|
| Trije pregledi, majhen popravek 1 + 1 | `docs/pregled.md` |
| Kakovost pred žetoni, model, predaja niti | `docs/token-rules.md` |
| Kalkulator: ena seja; prevodi: 6 živih jezikov | `CLAUDE.md` |
| B1a: hitrost in učinkovitost brez odobritve | [#539, 1. 12.](https://github.com/jakobskerbis/Evklid/issues/539#issuecomment-7309255848) |
| Kako odloča j (B1–B42) | `.claude/skills/kako-odloca-j/` (PR #1259) |
| Pogoji pilota, g10, ročni koraki j | `docs/pilot-pripravljenost.md` |
| Revizija ChatGPT: vloge in statusi | `docs/revizija/README.md` na `review/chatgpt-audit` |
| Merjenje poziva: 3 zagoni pred, 3 po | `docs/zlati-nabor.md` (#1252) |
| Objave: od 10. 12. ponoči 3–5 h | `docs/posodobitve.md` |
| Matematični statusi in »preverjeno« | `docs/preverjanje.md` |

---

# ŽIVI DEL

Živi del je **ena datoteka** [`docs/koordinacija-stanje.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md)
na veji `review/chatgpt-audit`, kjer živi tudi register. Vsebuje:
- naloge v teku in vrsto združevanja;
- odprte PR s stanjem pregledov in CI;
- blokade z razlogi;
- odločitve, ki čakajo j;
- štetja P0–P3 iz registra (samo števila in ID, brez opisov);
- pripravljenost na pilot;
- zadnje meritve kakovosti.

**Kako se posodablja brez sporov:**
- Vsak profil ima v datoteki svoj razdelek in ureja samo svojega. Skupni razdelek (štetja, pilot) ureja koordinator B.
- Koordinator profila posodobi svoj razdelek ob vsakem večjem dogodku: združitev, nov PR, kartica j, nova P0 ali P1, meritev.
- Commit gre neposredno na `review/chatgpt-audit` z `[skip ci]`, kot pri registru:
  `git fetch origin review/chatgpt-audit && git rebase origin/review/chatgpt-audit` pred `git push`.
  Ker profila urejata različne vrstice, git spoji sam.
- Na `main` ne gre commit za vsako spremembo stanja.
- Štetja iz registra:
  ```
  git show origin/review/chatgpt-audit:docs/revizija/register.md | node -e 'const c={};for(const l of require("fs").readFileSync(0,"utf8").split("\n")){if(!/^\| AUDIT-\d/.test(l))continue;const f=l.split(/(?<!\\)\|/).map(s=>s.trim());const k=f[2]+" "+f[f.length-5];c[k]=(c[k]||0)+1}console.log(c)'
  ```
  Razlike registra z GitHubom: `node scripts/revizija-stanje.mjs --github`.
