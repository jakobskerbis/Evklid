---
razdelek: Zgodovina
opis: Kako je Evklid nastajal – številke in mejniki
aliases: [Zgodovina, Mejniki, Zgodovina Evklida]
tags: [wiki/zgodovina]
---
# Zgodovina

[Domov](Domov.md) › Zgodovina

> [!summary] Na kratko
> - V 55 dneh (27. 10.–20. 12. 2026) **1.560 PR**, od tega 1.473 združenih.
> - Spodaj so številke iz GitHuba, mejniki in kaj se je pri delu ponavljalo.

Odločitve, ki so iz tega nastale, so v [Odločitvah](Odlocitve.md).

## V številkah

| Kaj | Število |
|---|---|
| PR skupaj (27. 10.–20. 12. 2026) | 1.560 |
| združenih | 1.473 |
| zaprtih brez združitve (večinoma predelani ali nadomeščeni) | 59 |
| PR oktobra (27.–31. 10.) / novembra / decembra (do 20. 12.) | 250 / 975 / 335 |
| največ združitev v enem dnevu (4. 11. 2026) | 169 |
| popravki iz neodvisne revizije (naslov `AUDIT-…`) | 178 |
| PR o lekcijah | 159 |

Številke so posnetek 20. 12. 2026; današnje odprte in združene PR kaže [GitHub](https://github.com/jakobskerbis/Evklid/pulls).

## Mejniki

| Datum | Kaj | PR |
|---|---|---|
| 27. 10. 2026 | Prvi PR: tedenske lige, razredne kode, starševski računi in naročnine | #1, #2 |
| 28. 10. 2026 | Jeziki vmesnika, grafični kalkulator | #40, #53 |
| 29. 10. 2026 | Ime Evklid (`brand.json`); pravilo treh pregledov | #140, [Pregled](../pregled.md) |
| 30. 10. 2026 | Skener nalog, plačila v preizkusnem načinu, prva objava na Renderju | #165, #167 |
| 4. 11. 2026 | Simbolno računanje v kalkulatorju (CAS); najbolj delaven dan | #361 |
| 6. 11. 2026 | CI ob vsakem PR | [Pregled](../pregled.md) |
| 23.–25. 11. 2026 | Neodvisna revizija (register `AUDIT`), enoten sistem matematičnega preverjanja, skener s petimi statusi | #934, #1089 |
| 25. 11. 2026 | 3D modeli stisnjeni (88 → 59 MB) | #1068 |
| 1. 12. 2026 | Test pred objavo 70–90 % krajši; koordinacijska plošča niti | #1247, [Koordinacija](../koordinacija.md) |
| 2. 12. 2026 | Zvezek: beležnica s pisalom (najprej samo za j) | #1280 |
| 9. 12. 2026 | Koda razdeljena v mape po področjih (prvi del: orodje za premik in varovalo uvozov), nato meja velikosti datotek | #1409 in naslednji |
| 10. 12. 2026 | Objave samo ponoči | [Posodobitve](../posodobitve.md) |
| 16. 12. 2026 | Ležeč iPad dobi postavitev kot računalnik | #1483 |
| 17. 12. 2026 | Enotna matematična semantika: skupna pravila in preizkus, ki primerja vse dele aplikacije (131 primerov) | #1532 |
| 20. 12. 2026 | Wiki za razvoj (Obsidian in iPad), orodje za stanje CI, nočni preizkus z navideznimi datumi | #1573, #1576 |
| 30. 12. 2026 | Trajni projektni spomin: register odločitev, delovni zapisi niti, samodejni pregledi | [Začni tukaj](spomin/ZACNI-TUKAJ.md) |

## Kaj se je ponavljalo

Iz pregleda vse zgodovine 20. 12. 2026 (odslej ga vsak ponedeljek ponovi tedenski pregled izboljšav, [Procesi](Procesi.md)):

- **Popravki revizije** so največja vrsta dela (178 PR). Postopek je v `docs/revizija/README.md` na veji
  `review/chatgpt-audit`.
- **Napake z datumi:** main je bil dvakrat rdeč zaradi testov, ki padejo samo na določen dan (27. in 30. 11.). Od
  združitve #1576 (načrtovano pred 31. 12.) jih lovi nočni preizkus z navideznimi datumi ([Recepti](Recepti.md)).
- **Usklajevanje vej** po združitvi in ob premiku main: zanj je bila 20. 12. predlagana spretnost »evklid-uskladi-vejo«.
- **Predelano delo:** 59 zaprtih PR, večinoma stari PR drugega profila, ki so bili predelani. Zdaj to ureja
  [Koordinacija](../koordinacija.md).

## Glej tudi

- [Odločitve](Odlocitve.md)
- [Procesi](Procesi.md): tedenski pregled izboljšav
- [Zgradba](Zgradba.md)
