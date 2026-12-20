# Preizkusi: testno območje

Tukaj s Claudom preizkušaš različne pristope, **preden** kaj pride v Evklid. Preizkus nikoli ne spremeni aplikacije
na evklid.app: teče na ločeni veji, v preizkusnem načinu ali kot prototip. Nazaj na [Domov](Domov.md).

## Kako začneš preizkus

1. V projektu napiši Claudu: **»Preizkusi …«** in povej, kaj te zanima. Primer: »Preizkusi, ali so namigi boljši
   kot kratka vprašanja ali kot primer z rešitvijo.«
2. Claude odpre nit in zapiše preizkus po predlogi [Preizkus](predloge/Preizkus.md): vprašanje, pristope A, B (in
   C), merilo, način in ceno. Če stane denar, najprej pošlje kartico.
3. Claude preizkus izvede po načinu iz spodnje tabele in pokaže rezultat s posnetki ali številkami.
4. Ti odločiš na kartici: **uvedi** (gre po [Poti spremembe](Pot-spremembe.md)), **preizkusi še** ali **opusti**.
5. Preizkus se vpiše v [seznam](#seznam-preizkusov), tudi neuspešen. Neuspešen preizkus je prav tako dragocen.

## Načini preizkušanja

| Način | Kaj | Cena | Kdaj ga izbereš |
|---|---|---|---|
| **Prototip** | samostojna stran (Artifact), ki jo odpreš na iPadu ali računalniku in klikaš | 0 $ | videz, nov zaslon, nov potek (primer: prototip platna) |
| **Testna veja** | sprememba kode na ločeni veji z osnutkom PR (CI teče ob PR), posnetki zaslonov; nikoli se ne združi brez kartice | 0 $ | delovanje, hitrost, nova funkcija v pravi kodi |
| **Preizkusni način** | Evklid brez ključa API (`npm run dev`): vse razen pravega AI | 0 $ | vmesnik, Vadnica, kalkulator, poti brez inštruktorja |
| **Meritev brez API** | prava pot aplikacije z nadomestnim inštruktorjem (`scripts/meritve/meri-brez-api.mjs`) | 0 $ | preverjanje odgovorov, varovala, sodba koraka |
| **Primerjava A/B na naborih** | isti nabor nalog skozi dva pristopa, ista merila (`scripts/meritve/`, [Zlati nabor](../zlati-nabor.md)) | plačljivo (API) | poziv, model, način razlage |
| **Digitalni razred** | simulirani učenci se pogovarjajo z inštruktorjem, ocenjevalec oceni ([sim/](https://github.com/jakobskerbis/Evklid/tree/main/sim)) | naročnina Claude in malo API (okoli 0,03 $ na razred) | pedagogika, ton, potek pogovora |

Plačljiv preizkus ima vedno trdo zgornjo mejo cene in tvojo kartico (B14 v
[Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md)).

## Pravila testnega območja

- **Ločeno od aplikacije.** Ločena veja z osnutkom PR, prototip ali preizkusni način. Nič ne gre v `main` brez kartice.
- **Primerjava je poštena.** Vsi pristopi na istem naboru, z istim merilom, po možnosti slepo. Vnaprej zapisano, kaj
  šteje za uspeh (večje ali manjše je boljše, cilj).
- **Rezultat z dokazom.** Številke z n, posnetki zaslonov ali izpis ukaza. »Izgleda bolje« ni rezultat.
- **Zapiši tudi neuspeh.** Kar ni delovalo, se ne poskusi znova brez novega razloga.
- **Lastnik področja ostane.** Preizkus na kalkulatorju, Zvezku ali UI teče v dogovoru z lastniško nitjo ([Pravila](Pravila.md)).

## Seznam preizkusov

Od najnovejšega. Nov preizkus doda Claude s PR (vrstica na vrh).

| Datum | Preizkus | Način | Izid |
|---|---|---|---|
| 17. 12. 2026 | Ves Evklid kot ena neskončna tabla (prototip platna, Artifact) | prototip | izdelan; naslednji korak odločiš ti |
| 10. 12. 2026 | Meritev inštruktorja brez kredita API | meritev brez API | uvedeno: ponovljiva meritev za 0 $ ([izid](../meritve/instruktor-brez-api-2026-12-10.md)) |
| 27. 11. 2026 | Priprava na test: Evklid ob drugem AI-orodju na 10 kompletih zapiskov, slepo | A/B na naboru | zapisano v [meritvi K-10](../meritve/k10-astra-2026-11-27.md) |
| 4. 11. 2026 | Haiku, Sonnet in Haiku z razmislekom za inštruktorja | A/B na naboru | uvedeno: za srednjo šolo Haiku z več razmisleka ([Stroški AI](../stroski-ai.md)) |
