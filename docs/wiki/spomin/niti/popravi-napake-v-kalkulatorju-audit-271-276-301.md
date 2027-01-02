---
nit: Popravi napake v kalkulatorju (AUDIT-271–276, 301)
stanje: PREMOR
profil: A
podrocje: kalkulator in preverjanje odgovorov
veja: claude/project-thread-nlvj2s-n455
commit: "67cb132d5990"
pr: ["1683", "1699", "1703", "1709", "1711", "1712", "1721", "1757", "1762", "1766"]
zacetek: 2026-12-30
posodobljeno: 2027-01-02T11:51Z
prebral: 2027-01-02T12:10Z
---
# Popravi napake v kalkulatorju (AUDIT-271–276, 301)

## Naročilo

j, 30. 12. 2026, kartica niti revizije »Popravi resni in srednje«: AUDIT-338 (P1), nato 340–349 in 351; prej odobreno 273, 322, 324, 325, 329, 301. Majhne najdbe (skupina 367) niso odobrene.

## Zdaj

Paket Pro, novo delo ustavljeno. Čakam, da revizijska nit združi #1764; nato uskladim #1766 (AUDIT-455, pregled PASS) z main, zelen CI, združim. AUDIT-466–468 po navodilu revizijske niti 11:49 UTC ostanejo v registru.

## Naslednji korak

AUDIT-467: veja claude/project-thread-nlvj2s-n467 (d0b81779a, brez PR): Taylor napačni ±∞ 29 → 7 od 120. Pregled FAIL s should-fix: 100+x^(-0.2) v 0+ zdaj NaN (prava ∞); predlog realno r>=1.2 in Number.isFinite(d[m-1]), test 100+x^(-0.2). Nadaljuj šele, ko j konča paket Pro.

## Neizvedeno in znane napake

- 2027-01-01 15:07Z: register (obstoječe): poenostavi(sqrt(x^2-1)) pogoj x ≥ −1, x ≥ 1; (√(1−x²)+x)/(…) napačno območje; inverz([[1/(sqrt(x)+1);0];[0;1]]) še x ≠ 1
- 2026-12-31 16:36Z: register: sqrt(x−1)=−1e-8 da x≈1 (meja plavajoče vejice); t(1).inv(1e-300) napačen (betaI podkoračitev)
- 2026-12-30 07:22Z: AUDIT-275 kvartična regresija pri x ~ 10⁸³ (koeficienti pod obsegom plavajoče vejice) ostane v registru kot skrajni rob
- 2026-12-30 05:09Z: AUDIT-340, 344, 346, 347, 348, 351 v enem PR (v delu); 341, 342, 343, 345, 349; 273 ostanek, 322, 324, 329; 325; 301 ostanek

## Odobritve

- 2027-01-02 08:08Z: j 2. 1. 2027 07:13 UTC kartica »Popravi vseh 34« (prek niti revizije)
- 2026-12-30 05:09Z: j, 30. 12. 2026 03:26 UTC: #1683 »Združi, ko je CI zelen«; popravki kode po pravilu B1b (ADR-000144)

## Opravljeno

- 2027-01-02 11:51Z: #1762 (AUDIT-461–463) združen b146475d
- 2027-01-02 08:26Z: #1757 združen 5ba1eaea
- 2027-01-01 15:07Z: 1. 1. 2027 15.08 UTC: #1748 (AUDIT-409, 410, 413, 414, 419; j »Popravi vseh 16« 1. 1. 14.26 UTC) združen 98ae83e1; pregled FAIL (3) popravljen, potrditev našla frac≈1 (popravljeno)
- 2026-12-31 16:36Z: 31. 12. 16.37 UTC: #1742 (AUDIT-273 ostanek, 301 ostanek, 322, 324, 325, 329; j »Popravi vseh deset« in »Popravi vseh pet« 24. 12.) združen 5c9531a6; pregled FAIL (3) popravljen, potrditev PASS
- 2026-12-31 09:50Z: 31. 12. 09.51 UTC: #1736 (AUDIT-391, 393, 395, 397, 399; j »Popravi vseh deset«) združen 6a663888
- 2026-12-31 09:20Z: 31. 12.: #1736 odprt (AUDIT-391, 393, 395, 397, 399; j »Popravi vseh deset« 08.49 UTC); pregled FAIL popravljen, potrditev PASS
- 2026-12-30 21:35Z: 30. 12. 21.36 UTC: #1721 (AUDIT-384, 385, 386; j »Popravi vseh osem«) združen 248b0f85
- 2026-12-30 21:20Z: 30. 12.: #1716 (AUDIT-378) združen 8e3db9e5
- 2026-12-30 11:32Z: 30. 12. 11.32 UTC: #1716 (AUDIT-378, j »Popravi vse« 10.36) združen 8e3db9e5
- 2026-12-30 08:52Z: 30. 12. 08.52 UTC: #1712 (ostanek AUDIT-323, odvod-preverba.js) združen
- 2026-12-30 08:22Z: 30. 12. 08.23 UTC: #1711 (ostanek AUDIT-327, primerjava za številom v Vadnici) združen e9b8ef06; pregled Opus PASS, A/B 536.942 odgovorov 0 razlik, CI zelen
- 2026-12-30 07:39Z: #1709 združen 30. 12. ~07:40 UTC (070dd099): AUDIT-340–349, 351
- 2026-12-30 07:24Z: rešeno (blokade): 2026-12-30 05:09Z: vrsta združitev: pred njo #1697 in #1695
- 2026-12-30 07:22Z: #1704 združen 30. 12. 06:13 UTC (600c72d6): AUDIT-338, 274 ostanek, 327; #1683, #1699, #1703 zaprti
- 2026-12-30 05:09Z: #1673, #1676, #1680 združeni

## Testi

- 2027-01-01 15:07Z: 1. 1.: kalkulator 806/0, ostali prizadeti 377/0, Vadnica A/B 652.001 odgovorov 0 razlik; CI zelen
- 2026-12-31 16:36Z: 31. 12.: kalkulator 801/0, preverjanje 466/0, ostali prizadeti 242/0; CI zelen
- 2026-12-30 08:43Z: kalkulator 786/0; vogali 191: staro 79 sprejetih → 0; gladke 1540: zavrnjenih 271 → 2; reševalnik ~1,7× počasnejši (59→104 ms)

## Ugotovitve

- 2026-12-30 05:09Z: Začetni zapis naredila nit projektnega spomina 30. 12. 2026 iz seznama opravil te niti in odprtih PR; lastnik ga ob prvem delu preveri in dopolni.

## Neshranjene spremembe

Delovna mapa je čista.
