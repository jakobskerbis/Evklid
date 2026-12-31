---
nit: Popravi nezanesljive teste v CI
stanje: DEJAVNA
profil: A
podrocje: CI, testi
veja: claude/project-thread-vz5jiw
commit: "532274239cf6"
pr: ["1702", "1723", "1740"]
zacetek: 2026-12-30
posodobljeno: 2026-12-31T12:09Z
prebral: 2026-12-31T01:42Z
---
# Popravi nezanesljive teste v CI

## Naročilo

Odpravi nezanesljive teste in počasno namestitev brskalnikov v CI

## Zdaj

#1740 (test sw-mesanje brez razhroščevalnika na service workerju, AUDIT-390) pregledan, najdbe popravljene, čaka zelen CI

## Naslednji korak

Ko je zelen: squash #1740, SHA sporoči niti revizijskega PR. 6. 1. 2027 ponovi meritev ponovitev testov na PR-jih po #1702 (cilj pod 10 %, manjše je boljše; izhodišče 54 %)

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
