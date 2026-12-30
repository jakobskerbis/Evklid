# Trenutno stanje

> [!info] Samodejna stran, ne urejaj je ročno
> Kdo kaj dela, kaj čaka j in kaj ustavlja delo. Skript `scripts/spomin/zivo.mjs` (`node scripts/spomin.mjs osvezi`), `main` na `a996fc0555`. Vsebina nazadnje spremenjena: 2026-12-30 05:09 UTC.

- **Niti z zapisom:** 2, od tega zastarelih (dejavna, zapis starejši od 48 ur): 0 (manjše je boljše, cilj 0).
- **Čaka j:** 0. **Blokade:** 1. **Odprte napake P0/P1:** 0 / 9 (manjše je boljše, cilj 0).
- **Objava:** na evklid.app teče `400e7a4b9a07`. **Odprtih PR:** 32.

## Niti

| Nit | Stanje | Zdaj | Naslednji korak | Zapis |
|---|---|---|---|---|
| [Popravi napake v kalkulatorju (AUDIT-271–276, 301)](niti/popravi-napake-v-kalkulatorju-audit-271-276-301.md) | DEJAVNA | #1683 (AUDIT-274), #1699 (AUDIT-327) in #1703 (AUDIT-338) so pregledani in čakajo na vrsto združitev | Po združitvi #1697 in #1695 uskladi in združi najprej #1703 (AUDIT-338), nato #1683 in #1699; potem obvesti nit za nezanesljive teste (#1702) | 2026-12-30 05:09Z |
| [Vzpostavi trajni projektni spomin Evklida](niti/vzpostavi-trajni-projektni-spomin-evklida.md) | DEJAVNA | Faza 8: iskanje in filtri v spletnem wikiju, posodobitev Domov/Procesi/Zgradba | wiki-splet.mjs: skupina odlocitve + stran #odlocitve s filtri; nato začetni zapisi drugih dejavnih niti in preizkus izgube pogovorov | 2026-12-30 05:07Z |

## Zadnje odločitve

Podrobno: [aktivne naloge](AKTIVNE-NALOGE.md), [blokade](BLOKADE.md), [odprte odločitve](ODPRTE-ODLOCITVE.md), [opozorila](OPOZORILA.md); [veljavna navodila](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/Navodila.md), [začni tukaj](https://github.com/jakobskerbis/Evklid/blob/main/docs/wiki/spomin/ZACNI-TUKAJ.md).
