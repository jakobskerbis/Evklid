---
nit: Vzpostavi revizijski PR za ChatGPT
stanje: DEJAVNA
profil: A
podrocje: register AUDIT, recenzije
veja: (ločen HEAD)
commit: b51602ca4438
pr: ["1697", "1696", "1701", "1708", "1715", "1718"]
zacetek: 2026-12-30
posodobljeno: 2026-12-31T11:06Z
prebral: 2026-12-31T09:19Z
---
# Vzpostavi revizijski PR za ChatGPT

## Naročilo

Vodi register najdb AUDIT (neodvisna revizija ChatGPT), vsako najdbo ponovi v kodi in popravi tiste, ki nimajo svoje niti. Pravila: docs/revizija/README.md na review/chatgpt-audit.

## Zdaj

Vseh deset napak iz kartice j 31. 12. (AUDIT-389, 391, 393–400) je združenih: #1732, #1734, #1735, #1736. V register so vpisane kot PRIPRAVLJENO. AUDIT-390 je znova odprt, preiskuje ga nit za nezanesljive teste.

## Naslednji korak

1. 1. po nočni objavi preveri 387, 389, 391 in 393–400 na evklid.app in jih zaključi v registru; preberi nove komentarje na #539 (po 8244037604) in #934 (po 8232332390). Nova, nenaročena: AUDIT-401 in 402.

## Neizvedeno in znane napake

- 2026-12-30 11:16Z: AUDIT-381 (P3, Zvezek: zapis 3e2 pred enoto) in ostanka 375 (naravoslovni pojmi v igrah) in 380 (več kot 300 čakajočih vaj): zapisani, niso naročeni
- 2026-12-30 05:09Z: ponovni pregled P1 001, 042, 058, 092, 105, 237, 271

## Opravljeno

- 2026-12-30 20:59Z: AUDIT-382 in 383 združena v #1718, 381 v #1719, 388 v #1720; 390 zavrnjen z dokazi
- 2026-12-30 11:16Z: rešeno (čaka j): 2026-12-30 05:09Z: AUDIT-377 (P3, surova formula med pisanjem): popravek ni naročen
- 2026-12-30 11:16Z: rešeno (čaka j): 2026-12-30 09:56Z: AUDIT-380 (vaje brez povezave ob odjavi) in majhne 375, 377, 378, 379: kartica poslana 30. 12.
- 2026-12-30 11:16Z: Združeno #1715 (a6a8306d): AUDIT-375, 377, 379, 380; j »Popravi vse« 30. 12.
- 2026-12-30 09:56Z: rešeno (čaka j): 2026-12-30 07:25Z: AUDIT-330 (ostanek): opozorilo ob odjavi, kadar prvi odgovor iz Učbenika še ni shranjen; kartica poslana 30. 12.
- 2026-12-30 09:56Z: Združeno #1713: odjava vpraša, preden izbriše neshranjen odgovor iz učbenika (AUDIT-330)
- 2026-12-30 07:56Z: Združeno: #1708 (ostanek 360), #1709 (340–349, 351, kalkulator)
- 2026-12-30 07:25Z: Ostanki po ponovnem pregledu ChatGPT ponovljeni: 360 v #1708, 326 v #1710 (skener), 323 pri kalkulatorju v ločenem PR, 275 zapisan kot skrajni rob
- 2026-12-30 07:25Z: Zapora združitev odstranjena, vrstni red zapisan na plošči
- 2026-12-30 07:25Z: Združeno 30. 12.: #1697 (357, 359, 360, 362, 363, 373), #1696 (249, 352, 365, 366), #1701 (353–356, 358, 361, 364); drugi niti: #1695 (326, 328, 337, 339, 350), #1704 (274, 327, 338)

## Ugotovitve

- 2026-12-30 05:09Z: Začetni zapis naredila nit projektnega spomina 30. 12. 2026 iz seznama opravil te niti in odprtih PR; lastnik ga ob prvem delu preveri in dopolni.

## Neshranjene spremembe

Delovna mapa je čista. Veja nima oddaljene veje: commiti so samo lokalni.
