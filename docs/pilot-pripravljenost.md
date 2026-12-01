# Pripravljeno za pilot: seznam z dokazi (16. 11. 2026)

Zaprt pilot z 10–20 uporabniki (od 15. 11. 2026 do vključno 31. 1. 2027; konec podaljšan z odločitvijo j 1. 12. 2026,
da se 14-dnevna meritev pred in po izide; `EVKLID_PILOT_DO` v `render.yaml`). Naročilo j, 15. 11. 2026: samo zanesljivost, varnost in
plačila, brez novih funkcij. Vsak korak ima svoj PR, teste, ki tečejo v CI ob vsaki spremembi, in dva pregleda.

**Povzetek:** vseh 6 tehničnih korakov je narejenih in združenih v `main`. Odprto ostane to, kar mora j narediti ročno
(spodaj, »Kaj narediš ročno«), in znane omejitve, ki za pilot niso ovira (spodaj, »Znano, a ne popravljeno«).

## Koraki in dokazi

| Korak | PR | Kaj dokazuje | Test v CI | Dokumentacija |
|---|---|---|---|---|
| 1. Iskalnik napak v CI | #734 | Podvojeni ključi v kodi in prevodih ustavijo PR; popravljeni `games.wishThanks` in `has_password` | posel `hrosci` (`scripts/najdi-hrosce.mjs`) | `docs/pregled.md` |
| 2. Vaja obnove iz kopije | #740 | Sveža namestitev se obnovi iz lokalne in iz šifrirane zunanje kopije; prijava, profil in šifriran pogovor delujejo | `test/vaja-obnove.test.js` | `docs/obnova.md` (vaja sama traja 21 s; prava obnova na Renderju ~5 min iz kopije na disku, ~20–30 min iz R2) |
| 3. Meja stroška AI | #744, #748 | Vzporedni klici ne presežejo meje stroška (dva profila hkrati, skupni delež Družine); 30 hkratnih vprašanj ne preseže dnevne meje vprašanj; rezerva pokrije najdražji odgovor; dodan ali izbrisan profil ne ponastavi klicev v teku | `test/meja-ai-napad.test.js`, `test/meja-ai-nov-profil.test.js` | opisi v testih in PR #744, #748; meje: `docs/stroski-ai.md` |
| 4. Plačila Stripe (testni način) | #749 | Naročnina: nakup, podaljšanje, neuspelo plačilo, preklic, vračilo, spor. Paket pred testom, dokup in darilna koda: nakup, vračilo, spor. Podpisani webhooki, dvojni dogodki | `test/stripe-poti.test.js` in drugi testi plačil (preglednica v `docs/placila-poti.md`) | `docs/placila-poti.md` |
| 5. Izbris in izvoz računa | #758, #763 | Po izbrisu računa ali profila v nobeni od 108 tabel in v `kv` ne ostane nič, kar kaže nanj; izvoz vsebuje vsako tabelo z vrsticami računa; ročne kopije največ 22 dni | `test/izbris-vse.test.js`, `test/kopije.test.js`, `test/varnost.test.js`, `test/pilot-naloge.test.js` | `docs/izbris-izvoz.md`, `docs/varnost-podatkov.md` |
| 6. Spremljanje in opozorila | #767 | Straža od zunaj po vsaki objavi in po urniku (GitHub ga zažene na ~5–10 ur), UptimeRobot vsakih 5 min; e-pošta skrbniku ob dnevnem strošku AI nad mejo in ob neuspelem preizkusu kopije | `test/opozorilo-ai.test.js`, `test/kopije-preveri.test.js` | `docs/spremljanje.md` |

Vsi testi tečejo v delovnem toku **Testi** (`.github/workflows/testi.yml`, posli `testi`, `preveri`, `hrosci`) ob
vsakem PR in vsaki spremembi `main`. Zadnji zagon na `main` pred tem dokumentom: uspešen (Actions → Testi).

### Stanje na živo (https://evklid.app/healthz/stanje, 16. 11. 2026 ob 10.20 UTC)

| Polje | Vrednost | Pomen |
|---|---|---|
| `kopije` | zadnja 2026-11-16, 7 kopij, `napaka: false` | dnevna kopija baze teče |
| `preverjanjeKopij` | 2026-11-16, `ok: true` | nočni preizkus obnove iz kopije je uspel |
| `posta` | `nastavljena: true`, 0 napak | e-pošta (Resend) je nastavljena |
| `aiStrosek` | `nadMejo: false` | opozorilo o strošku AI teče, danes pod mejo |
| `pomnilnik` | 276 MB od 512 MB (največ 62 % v 30 min) | dovolj prostora |
| `kopijeZunaj` | 17. 11.: `zadnja: 2026-11-17`, `napaka: false` | šifrirana kopija zunaj Renderja (R2) teče; vedro v EU s pravilom 30 dni (j potrdil 17. 11. 2026) |

Straža (Actions → Straža) je v zadnjih zagonih uspešna, tudi po objavi #767.

Kako preveriš sam: odpri https://evklid.app/healthz/stanje v brskalniku ali poglej zadnji zagon Straže na GitHubu
(korak »Preveri živo spletišče« na koncu izpiše povzetek po slovensko).

## Prvi korak člana: preizkus znanja (1. 12. 2026)

Prvi preizkus znanja (`server/pilot-ucinek.js`, 12 nalog iz kataloga mature) je edina meritev učnega učinka, zato ga
član reši, preden začne vaditi (odločitev j 1. 12. 2026). Stran vabila ga navede kot prvo prošnjo, uvodno obvestilo
po potrditvi e-naslova vodi naravnost k njemu (»Začni preizkus«), na zaslonu »Pomagaj izboljšati Evklid« pa je
njegova kartica na vrhu, dokler ni končan (`public/pilot-vrstni-red.js`, `test/pilot-vrstni-red.test.js`).
Članom, ki so uvodno obvestilo že zaprli, se obvestilo ne pokaže znova; prvi preizkus vidijo na vrhu zaslona v Jaz.

## Kaj narediš ročno (pred prvim povabilom ali v prvem tednu)

| # | Kaj | Kje | Zakaj | Podrobno |
|---|---|---|---|---|
| 1 | ~~Nastavi kopijo baze zunaj Renderja (R2)~~ narejeno 17. 11. 2026 (vedro v EU, pravilo 30 dni) | Cloudflare R2 + Render → Environment | Ob izgubi cele storitve ali računa na Renderju ostane kopija v R2 | `docs/obnova.md` |
| 1a | Vaja obnove na Renderju (enkrat pred pilotom, nato enkrat na mesec), ko nihče ne uporablja Evklida | Render → Shell | Preveri, da obnova deluje na pravem strežniku | `docs/obnova.md` → Vaja |
| 2 | Različica API webhooka Stripe `2024-06-20` | Stripe → Developers → Webhooks → endpoint | Z novejšo vračilo naročnine ne zniža meje AI | `docs/placila-poti.md` |
| 3 | En ročni testni nakup (kartice 4242…, 4000…0341, preklic, vračilo) | Stripe testni način + aplikacija | Preveri prave ključe in webhook; vsak dogodek mora dobiti 200 | `docs/placila-poti.md` |
| 4 | E-pošta GitHuba za neuspele delovne tokove: »Email« vklopljen, »Only notify for failed workflows« obkljukan | GitHub → Settings → Notifications → System → Actions | Brez tega Straža pade tiho | `docs/spremljanje.md` |
| 5 | Poskusni alarm (Run workflow z `https://evklid.app/ni-strani`) | GitHub → Actions → Straža | Preveri, da e-pošta res pride | `docs/spremljanje.md` |
| 6 | Zadnja sprememba vrstice `cron` v `straza.yml` mora biti tvoja | GitHub → straza.yml → History | Samodejni alarmi gredo tistemu, ki jo je zadnji spremenil | `docs/spremljanje.md` |
| 7 | Preveri `EVKLID_ADMIN_EMAILS` in Resend (`RESEND_API_KEY`) | Render → Environment | Sicer strežnik e-pošte o strošku AI, kopiji in oznaki stiske (#856) ne pošlje | `docs/spremljanje.md` |
| 8 | Pobriši `data/povratne-informacije-povzetek.md` in `data/povratne-informacije.json`, če obstajata | Render → Shell | Lahko vsebujeta imena in mnenja, izbris računa ju ne doseže | `docs/izbris-izvoz.md` (7) |
| 8a | Zunanji nadzor UptimeRobot na `https://evklid.app/healthz`, vsakih 5 min, e-pošta | uptimerobot.com (brezplačen račun) | Stražo GitHub zažene le na nekaj ur; izpad mora priti v minutah | `docs/spremljanje.md` |
| 9 | Mesečna meja porabe | Anthropic Console → Settings → Limits | Varovalka zunaj aplikacije (šteje tudi meritve po objavi) | `docs/spremljanje.md` |
| 10 | Po prvem tednu nastavi `EVKLID_OPOZORILO_AI_USD` malo nad običajno dnevno porabo | Render → Environment | Privzetih 3 $ je ocena | `docs/spremljanje.md` |

Ko so 1–8 narejene (z 1a in 8a), je Evklid z vidika tehnike pripravljen za povabila. 9 in 10 sta priporočeni.

## Znano, a ne popravljeno

Za pilot nobena ni ovira; vse so zapisane, da se odloči j.

**Varnost podatkov in zasebnost**
- `public/zasebnost.html` §5 ne omenja, kaj po izbrisu ostane brez povezave na račun (predpomnjeni odgovori,
  nagrade za priporočilo, šola, naloge v razredu drugega učitelja). Besedilo je za drug profil (`docs/izbris-izvoz.md` 6).
- Obnova iz kopije vrne račune, izbrisane po datumu kopije. Po obnovi ročno ponovi zahteve za izbris iz tega obdobja
  (`docs/izbris-izvoz.md` 8) in v Stripe → Developers → Events znova pošlji dogodke od časa kopije (`docs/obnova.md`).
- Stranka v Stripu (e-naslov, ime) ostane po izbrisu računa (`docs/izbris-izvoz.md` 9).
- R2 (nastavljen 17. 11. 2026): rok 30 dni v kodi nima rezerve, varovalka je pravilo vedra »izbriši po 30 dneh«; predlog 28 dni v kodi (`docs/izbris-izvoz.md` 10).
- Resend hrani poslana sporočila po svojih pravilih (`docs/izbris-izvoz.md` 11).

**Plačila** (`docs/placila-poti.md`)
- Dobljen spor (sredstva vrnjena) ni obdelan: skrbnik dostop vrne ročno.
- Delno vračilo dokupa odvzame cel paket kredita.

**Meja AI** (iz pregledov PR #744 in #748)
- Gost ob registraciji in konec paketa sredi klica lahko enkrat presežeta brezplačno mejo za znesek klicev v teku
  (centi; obstajalo že prej).
- Obnova rezervacij po ponovnem zagonu (`recoverHolds`) preskoči izbrisane profile.
- Strošek meritve po objavi ni v opozorilu o strošku AI; ima svojo mejo (`server/meritev-po-objavi.js`).

**Spremljanje** (`docs/spremljanje.md`, »Česar ni«)
- GitHub zagon Straže po urniku zamakne za ure: izpad javi UptimeRobot, strošek AI in kopijo strežnik po e-pošti,
  napako e-pošte pa nihče (enkrat na teden poglej `posta` v `/healthz/stanje`).
- Po 60 dneh brez sprememb v repozitoriju GitHub Stražo izklopi; takrat jo znova vklopi.

**Repozitorij**
- Povezava `node_modules`, ki je bila v `main` od #475, je odstranjena (#769).
