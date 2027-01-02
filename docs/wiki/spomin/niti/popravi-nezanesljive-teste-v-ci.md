---
nit: Popravi nezanesljive teste v CI
stanje: PREMOR
profil: A
podrocje: CI, testi
veja: claude/project-thread-vz5jiw
commit: "56ba838f4532"
pr: ["1702", "1723", "1740"]
zacetek: 2026-12-30
posodobljeno: 2027-01-02T07:47Z
prebral: 2027-01-02T07:14Z
---
# Popravi nezanesljive teste v CI

## Naročilo

Odpravi nezanesljive teste in počasno namestitev brskalnikov v CI

## Zdaj

AUDIT-431: #1751 je združen 2. 1. 2027 (main 56ba838f4), pregled opravljen, tri P3 popravljene, 21 preizkusov zelenih. Isti izpad: prej 26 napak v 124 s, zdaj 1 v okoli 14 s (manjše je boljše). Vzrok prvotnega klika v WebKitu (#1744) NEPREVERJENO; ob naslednjem padcu bosta v dnevniku izbirnik in ovira. Odprtih PR-jev ta nit nima.

## Naslednji korak

6. 1. 2027 ob 9:00 ponovi meritev ponovitev testov na PR-jih, združenih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %), poglej nočne teke WebKita (#1744), izid zapiši v docs/wiki/Preizkusi.md.

## Neizvedeno in znane napake

- 2026-12-30 05:09Z: audit-271-sodi-poli.test.js je enkrat padel v CI (vzrok neznan, lastnik kalkulator)

## Opravljeno

- 2026-12-31 12:09Z: rešeno (neizvedeno in znane napake): 2026-12-31 01:42Z: jedro/sw-mesanje »nov zavihek in osvežitev« je 30. 12. enkrat potekel (page.reload 10 s), vzrok neznan; ob ponovitvi išči pravo obvisenje service workerja
- 2026-12-31 02:05Z: #1723 združen, CI na 150a8850 zelen brez ponovitve
- 2026-12-30 07:23Z: rešeno (blokade): 2026-12-30 05:09Z: vrsta združitev: pred njo #1697, #1695, #1703
- 2026-12-30 07:23Z: #1702 združen

## Testi

- 2026-12-31 01:42Z: #1723 na 25514a57: vseh 21 preverjanj CI zelenih brez ponovitve; z umetno zakasnitvijo stare različice padejo, nove uspejo

## Ugotovitve

- 2026-12-31 12:09Z: Zastoj osvežitve med menjavo service workerja se pokaže samo s pripetim razhroščevalnikom (6 od 11), brez njega 0 od 392; Safari ni preverjen
- 2026-12-31 01:42Z: geslo-racuna in povabi-brskalnik: vzrok v čakanju testa, ne v aplikaciji; najdba v aplikaciji (drugi tap na Račun zapre obrazec za geslo) je UX-199
- 2026-12-30 05:09Z: Začetni zapis naredila nit projektnega spomina 30. 12. 2026 iz seznama opravil te niti in odprtih PR; lastnik ga ob prvem delu preveri in dopolni.

## Neshranjene spremembe

Delovna mapa je čista.
