---
nit: Razširi digitalni razred na ves Evklid
stanje: DEJAVNA
profil: A
veja: claude/obhod-digitalni-razred
commit: b47f9647c2d7
pr: ["1756"]
zacetek: 2027-01-02
posodobljeno: 2027-01-02T08:42Z
---
# Razširi digitalni razred na ves Evklid

## Naročilo

j 2. 1. 2027: Posodobi digitalni razred, da preizkusi vse, kar je v Evklidu novega in obstoječega, iz čim več perspektiv; naj preizkusi vsako posamezno funkcijo in vrne predloge za izboljšave; tudi dostopnost in UI/UX.

## Zdaj

Ročni obhod: 10 uporabnikov pregledanih (Ana, Mojca, Jan, Vesna, Maja, Tadeja, Nina, Liam, Rok, Luka); najdbe poslane j in v /mnt/project-files/digitalni-razred/obhod-2027-01-02/rocni-obhod-najdbe.md; AUDIT-464 vpisan (afaa5e300).

## Naslednji korak

UX najdbe predati lastniku UX prek koordinatorja (NACRT-UX-UI §3); nadaljevati z nepregledanimi funkcijami in Franc/Eva/Žiga/Tjaša/Petra/Gal/Nik/Marko; PR #1756 čaka j; AI obhod na j-jevem PC.

## Neizvedeno in znane napake

- 2027-01-02 08:01Z: Pravi obhod z AI uporabniki (naročnina) na j-jevem PC še ni tekel; pregledi po docs/pregled.md

## Navodila j v tej niti

- 2027-01-02 08:01Z: j 2. 1. 2027: Naj preizkusi vsako posamezno funkcijo in vrne predloge za izboljšave; tudi dostopnost (UI/UX); pošiljaj sproti, ko pregledajo določeno funkcijo.

## Odobritve

- 2027-01-02 08:09Z: j 2. 1. 2027 08:08 UTC (kartica): prvi pravi obhod z AI uporabniki na j-jevem PC, vseh 18 uporabnikov, prek naročnine Claude.

## Opravljeno

- 2027-01-02 08:01Z: sim/obhod: katalog 64 funkcij, 18 uporabnikov, AI uporabnik v brskalniku, preverjanja dostopnosti, poročilo in sprotni zapis; suhi obhod 638 preizkusov v oblaku.

## Testi

- 2027-01-02 08:01Z: node --test test/instruktor/sim-obhod.test.js test/instruktor/sim.test.js: 12/12; suhi obhod --skripta --vse-funkcije: 63/64 funkcij, 0 napak strani

## Neshranjene spremembe

Delovna mapa je čista. Veja nima oddaljene veje: commiti so samo lokalni.
