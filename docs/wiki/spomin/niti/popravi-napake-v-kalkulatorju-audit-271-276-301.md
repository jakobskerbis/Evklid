---
nit: Popravi napake v kalkulatorju (AUDIT-271–276, 301)
stanje: DEJAVNA
profil: A
podrocje: kalkulator in preverjanje odgovorov
veja: claude/project-thread-nlvj2s-c327b
commit: a2640a6d9bd6
pr: ["1683", "1699", "1703", "#1709", "#1711 združen e9b8ef06"]
zacetek: 2026-12-30
posodobljeno: 2026-12-30T08:22Z
prebral: 2026-12-30T08:22Z
---
# Popravi napake v kalkulatorju (AUDIT-271–276, 301)

## Naročilo

j, 30. 12. 2026, kartica niti revizije »Popravi resni in srednje«: AUDIT-338 (P1), nato 340–349 in 351; prej odobreno 273, 322, 324, 325, 329, 301. Majhne najdbe (skupina 367) niso odobrene.

## Zdaj

ostanek AUDIT-323 (odvod v točki v znanstvenem kalkulatorju) s cenejšo potjo

## Naslednji korak

AUDIT-273 ostanek, 322, 324, 329, 325, 301 ostanek

## Neizvedeno in znane napake

- 2026-12-30 07:22Z: AUDIT-275 kvartična regresija pri x ~ 10⁸³ (koeficienti pod obsegom plavajoče vejice) ostane v registru kot skrajni rob
- 2026-12-30 05:09Z: AUDIT-340, 344, 346, 347, 348, 351 v enem PR (v delu); 341, 342, 343, 345, 349; 273 ostanek, 322, 324, 329; 325; 301 ostanek

## Odobritve

- 2026-12-30 05:09Z: j, 30. 12. 2026 03:26 UTC: #1683 »Združi, ko je CI zelen«; popravki kode po pravilu B1b (ADR-000144)

## Opravljeno

- 2026-12-30 08:22Z: 30. 12. 08.23 UTC: #1711 (ostanek AUDIT-327, primerjava za številom v Vadnici) združen e9b8ef06; pregled Opus PASS, A/B 536.942 odgovorov 0 razlik, CI zelen
- 2026-12-30 07:39Z: #1709 združen 30. 12. ~07:40 UTC (070dd099): AUDIT-340–349, 351
- 2026-12-30 07:24Z: rešeno (blokade): 2026-12-30 05:09Z: vrsta združitev: pred njo #1697 in #1695
- 2026-12-30 07:22Z: #1704 združen 30. 12. 06:13 UTC (600c72d6): AUDIT-338, 274 ostanek, 327; #1683, #1699, #1703 zaprti
- 2026-12-30 05:09Z: #1673, #1676, #1680 združeni

## Ugotovitve

- 2026-12-30 05:09Z: Začetni zapis naredila nit projektnega spomina 30. 12. 2026 iz seznama opravil te niti in odprtih PR; lastnik ga ob prvem delu preveri in dopolni.

## Neshranjene spremembe

Delovna mapa je čista.
