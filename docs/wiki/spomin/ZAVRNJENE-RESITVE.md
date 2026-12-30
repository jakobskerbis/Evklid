---
razdelek: Projektni spomin
opis: Kaj smo že poskusili ali zavrnili in zakaj
aliases: [Zavrnjene rešitve]
tags: [wiki/spomin]
---
# Zavrnjene rešitve

[Domov](../Domov.md) › [Projektni spomin](ZACNI-TUKAJ.md)

> [!summary] Na kratko
> - Preden predlagaš novo rešitev, poglej, ali je bila že zavrnjena in zakaj.
> - Ponovno odpiranje je dovoljeno, če se je spremenil razlog; to v predlogu povej.

> [!info] Samodejna stran, ne urejaj je ročno
> Vir: 150 zapisov v `docs/wiki/odlocitve/`, zadnja sprememba zapisa 2026-12-30 05:00 UTC, odtis virov `dda7fb753c`.
> Skript `scripts/spomin/dokumenti.mjs`; znova: `node scripts/spomin.mjs ustvari`.

## Odločanje in združevanje

- **[ADR-000083](../odlocitve/ADR-000083.md) Vsaka odločitev gre na kartico** (1. 12. 2026, VELJAVNO): Vprašanje v besedilu poročila: j nanj praviloma ne odgovori.
- **[ADR-000125](../odlocitve/ADR-000125.md) Izboljšave v kodi samo zapisane v wikiju, združitev na kartici** (22. 12. 2026, NADOMEŠČENO): »Trajno pravilo za vse niti«: na kartici ni bilo izbrano.
- **[ADR-000144](../odlocitve/ADR-000144.md) Manj kartic: preverjen popravek kode se združi brez kartice** (30. 12. 2026, VELJAVNO): Vsaka združitev na kartici (25. 11.); kalkulator samo na kartici (25. 11.); izboljšave v kodi samo zapisane v wikiju (22. 12.).

## Kakovost in pregledi

- **[ADR-000003](../odlocitve/ADR-000003.md) Kakovost pred porabo žetonov** (29. 10. 2026, VELJAVNO): Krajše lekcije, opustitev drugega pregleda ali cenejši model za vsebino: izrecno prepovedano.
- **[ADR-000020](../odlocitve/ADR-000020.md) Majhen popravek ima en pregled** (4. 11. 2026, VELJAVNO): En pregled za vse: krši pravilo treh pregledov in je bil na kartici 25. 11. zavrnjen (D120).
- **[ADR-000075](../odlocitve/ADR-000075.md) Lean: 2 pregleda, za varovala 4** (26. 11. 2026, VELJAVNO): 4 pregledi za vse (25. 11.): predrago; 2 za vse: premalo za varovala.

## Matematika in preverjanje

- **[ADR-000011](../odlocitve/ADR-000011.md) Pravilnost preverja koda, ne samo model** (30. 10. 2026, VELJAVNO): Zanašanje na model (Haiku) brez računske kontrole: zavrnjeno.
- **[ADR-000062](../odlocitve/ADR-000062.md) Enoten sistem: AI razloži, matematika preveri, Lean dokaže** (25. 11. 2026, VELJAVNO): Svoj pomen v vsakem modulu: opuščeno. Integrali, limite in enote v Leanu: ostanejo pri SymPy, kjer jih ta računa zanesljivo.
- **[ADR-000104](../odlocitve/ADR-000104.md) Jedro prevzameta profila A in B, ChatGPT ga ne piše več** (8. 12. 2026, VELJAVNO): Začetek po pilotu (priporočeno): j je izbral »Takoj«.
- **[ADR-000116](../odlocitve/ADR-000116.md) Sodbe s kodo v klepetu so privzeto vklopljene** (16. 12. 2026, VELJAVNO): Vklop pred popravkom: j je izbral »Najprej popravi, nato vklopi«.
- **[ADR-000123](../odlocitve/ADR-000123.md) Štiri stopnje preverjanja: Preverjeno, Delno preverjeno, Ni preverjeno, Napačno** (21. 12. 2026, VELJAVNO): Podrobna imena za učenca (formalno dokazano, računsko preverjeno …): opuščeno 21. 12.
- **[ADR-000127](../odlocitve/ADR-000127.md) Jedro je druga kontrola ob SymPy; ob neskladju se vzdrži** (22. 12. 2026, VELJAVNO): Samo SymPy (brez druge kontrole); obstoječe jedro brez prilagoditve (ocena 5/10, 9. 12.).

## Inštruktor

- **[ADR-000081](../odlocitve/ADR-000081.md) Inštruktor največ 50 besed, izjemoma več** (27. 11. 2026, VELJAVNO): #1215 (prva izvedba) je bil po pomoti potrjen in vrnjen (#1217).
- **[ADR-000092](../odlocitve/ADR-000092.md) Sprememba poziva: dva pregleda, 3 zagoni prej in 3 potem, kartica** (1. 12. 2026, VELJAVNO): 2 zagona na stran (~8 $, priporočeno) in en zagon (21. 11.): j je izbral 3.
- **[ADR-000110](../odlocitve/ADR-000110.md) Namigi v2 ostanejo izklopljeni** (9. 12. 2026, ZAVRNJENO): zavrnjeno: Delna meritev: napačnih sodb 6 → 17 od 108 (manjše je boljše). »Vklopi kljub temu«.
- **[ADR-000114](../odlocitve/ADR-000114.md) Ponavljanje naprej še ni vklopljeno** (10. 12. 2026, ZAVRNJENO): zavrnjeno: NEPREVERJENO: vir razloga ne navaja.

## Vsebina

- **[ADR-000010](../odlocitve/ADR-000010.md) Brez dobesednih nalog RIC** (30. 10. 2026, VELJAVNO): Dobesedne naloge iz preteklih pol: zavrnjeno zaradi avtorskih pravic.
- **[ADR-000053](../odlocitve/ADR-000053.md) Prevodi samo v 6 živih jezikih** (24. 11. 2026, VELJAVNO): Vseh 32 jezikov ob vsaki spremembi: opuščeno.
- **[ADR-000135](../odlocitve/ADR-000135.md) Lekcije z ilustracijami in interaktivnimi skicami** (23. 12. 2026, VELJAVNO): Lekcije brez skic; tretja lekcija Heron (ni odobrena).

## Videz in uporaba

- **[ADR-000021](../odlocitve/ADR-000021.md) Kar zna splet, zna tudi aplikacija** (4. 11. 2026, VELJAVNO): Ločen domač vmesnik Expo: zamrznjen.
- **[ADR-000037](../odlocitve/ADR-000037.md) Nič se ne pomika vstran in ni drobnih drsnikov** (12. 11. 2026, VELJAVNO): Vodoravni drsnik pri dolgih formulah: »never use scrollbars like that again«.
- **[ADR-000137](../odlocitve/ADR-000137.md) Nov videz »Elementi«** (24. 12. 2026, ZAVRNJENO): zavrnjeno: j razloga ni navedel. Videz »Elementi« (ravne barve, ostri robovi, druga pisava).
- **[ADR-000138](../odlocitve/ADR-000138.md) Nova navigacijska ureditev s petimi mesti** (24. 12. 2026, ZAVRNJENO): zavrnjeno: j razloga ni navedel. Pet mest (Danes, Teme, Inštruktor, Matura, Jaz) z orodji ob nalogi.

## Objava

- **[ADR-000111](../odlocitve/ADR-000111.md) Objava samo ponoči med 3. in 5. uro** (10. 12. 2026, VELJAVNO): Objava takoj po zelenih testih (24. 11.) in izjema za koordinatorja B (10. 12.): obe odpravljeni.

## Denar in stroški

- **[ADR-000022](../odlocitve/ADR-000022.md) Brez mikrotransakcij** (4. 11. 2026, VELJAVNO): Poljuben znesek dokupa in 30-dnevni paket: ukinjena.
- **[ADR-000096](../odlocitve/ADR-000096.md) Marža po pravilih A in B** (2. 12. 2026, VELJAVNO): Prag 70 %: 11 mej AI bi bilo treba znižati za največ 0,1 $; prag 69,5 %: po DDV na Stripe Billing ne drži; »≥ 75 % brez DDV« kot dotlej; »≥ 65 % v najslabšem primeru«.

## Pilot

- **[ADR-000060](../odlocitve/ADR-000060.md) Zaprt pilot samo s polnoletnimi kandidati za maturo** (25. 11. 2026, VELJAVNO): Mladoletni v pilotu: šele po pravnem pregledu.
- **[ADR-000093](../odlocitve/ADR-000093.md) Konec pilota 31. 1. 2027** (1. 12. 2026, VELJAVNO): 15. 1., 28. 2. in »Pusti 15. 12.«.

## Poročanje

- **[ADR-000032](../odlocitve/ADR-000032.md) Poročila so slovenska, kratka in preprosta** (10. 11. 2026, VELJAVNO): Kartica v tehničnem jeziku: j ni mogel odločiti (D141).

## Zasebnost in varnost

- **[ADR-000047](../odlocitve/ADR-000047.md) Skrite naloge meritev so šifrirane, ključ ima samo j** (19. 11. 2026, VELJAVNO): Zasebna objava ali korak z ročnim vpisom: »Raje brez tega koraka«.

## Prednost in zamrznitve

- **[ADR-000108](../odlocitve/ADR-000108.md) Zvezek je na voljo vsem uporabnikom** (9. 12. 2026, VELJAVNO): »Vsem članom pilota« in »Samo seznam v Renderju« (priporočilo niti pred pilotom).
- **[ADR-000131](../odlocitve/ADR-000131.md) Oko in možgani se zgradijo na novo** (23. 12. 2026, VELJAVNO): Nadaljnji popravki starih mrež: poskušeno dvakrat, brez izboljšanja.

## Razvojna orodja

- **[ADR-000119](../odlocitve/ADR-000119.md) Wiki za razvoj v Obsidianu in na spletu** (20. 12. 2026, VELJAVNO): Spletna stran brez finančnih in kriznih dokumentov: j je izbral »Vse, kot zdaj«.
- **[ADR-000129](../odlocitve/ADR-000129.md) Niti: privzeto Sonnet 5.6, Opus 5.6 za zahtevno** (22. 12. 2026, VELJAVNO): Sonnet samo za mehansko delo (7. 12.).
- **[ADR-000143](../odlocitve/ADR-000143.md) Največ 2 pomočnika naenkrat na nit** (29. 12. 2026, VELJAVNO): Brez omejitve (21. 12.), en pomočnik (7. 12.), čim več za fakultetne lekcije (24. 12.).
- **[ADR-000146](../odlocitve/ADR-000146.md) Trajni projektni spomin in samodejno vzdrževanje wikija** (30. 12. 2026, VELJAVNO): Pogovori in zasebni spomin projekta kot edini vir: profil B jih ne vidi. Skupna datoteka z vsemi odločitvami: hkratni vpisi trčijo. Plačljiva storitev ali samodejni AI: brez odobritve j ni dovoljeno.

## Glej tudi

- [Odločitve](../Odlocitve.md)
- [Pomembne ugotovitve](POMEMBNE-UGOTOVITVE.md)
