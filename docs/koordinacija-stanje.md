# Koordinacija: živi del

Tu je samo to, česar ne pove noben ukaz: vrstni red in zapore združitev ter najave skupnih datotek med nitmi.
Vse drugo ima svoj vir (od 30. 12. 2026, [#1705](https://github.com/jakobskerbis/Evklid/pull/1705)):

| Kaj | Kje |
|---|---|
| trajna navodila in odločitve j (tudi »velja za vse profile«) | register: `node scripts/spomin.mjs odlocitev …`, branje `node scripts/spomin.mjs zacni "<nit>"` |
| kaj dela katera nit, kaj čaka j, kaj blokira | [`docs/wiki/spomin/`](https://github.com/jakobskerbis/Evklid/tree/review/chatgpt-audit/docs/wiki/spomin) na tej veji (TRENUTNO-STANJE, AKTIVNE-NALOGE, BLOKADE, ODPRTE-ODLOCITVE) |
| napake in njihovo stanje | [`docs/revizija/register.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md), odprte: `node scripts/revizija-stanje.mjs --odprte` |
| stalna pravila in lastniki datotek | [`docs/koordinacija.md`](https://github.com/jakobskerbis/Evklid/blob/main/docs/koordinacija.md) na `main` |
| stanje PR in CI | `node scripts/ci-stanje.mjs <PR>` |

Commit neposredno na to vejo z `[skip ci]`. Najava, starejša od 14 dni, ne velja več. Prejšnja vsebina (do 30. 12. 2026) je v
[`docs/koordinacija-arhiv-2026-12.md`](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-arhiv-2026-12.md); ne velja kot stanje.

## Zapore in vrstni red združitev (2. 1. 2027, 09.35 UTC)

**Vrsta 2. 1. 2027 (potrdil koordinator):** #1752 (vsebuje tudi #1753), #1755, #1759, #1761, #1762, angleški prevod (AUDIT-456 do 458), #1756, #1760, #1763. Do združitve #1752 ne združujte ničesar drugega: testi trajajo okoli 30 minut, vsaka združitev vmes jih vsem ponovi. Kdor združi, javi naslednjemu. Samo `[nujno]` gre mimo vrste.

Starejše (30. 12. 2026):

#1705, #1708–#1713, #1715, #1716 in #1718–#1721 so združeni. Združeni so tudi #1717, #1732, #1734, #1735 in #1736. Zapor ni.

## Najave skupnih datotek

| Od | Nit | Datoteke | Do kdaj |
|---|---|---|---|
| 30. 12. 2026 | Vzpostavi trajni projektni spomin Evklida | `CLAUDE.md`, `docs/koordinacija.md`, `docs/wiki/**`, `scripts/spomin*`, `scripts/wiki*.mjs`: ta nit je stalni vzdrževalec; druge niti dodajajo odločitve in zapise samo z orodjem | stalno |

## Nujno za vse niti: novo stalno pravilo j (2. 1. 2027)

Brez kartice, po pregledih in ob zelenem CI: (1) napake v kodi, testi, hitrost, dokumentacija, matematični dokazi; (2) najdbe
revizij iz teh skupin; (3) očitne napake v obstoječih lekcijah, nalogah in prevodih; (4) majhne napake videza, isti slog; (5) nove
naloge in prevodi v obstoječem slogu za obstoječe teme; (6) varnostni popravki, ki za učenca ničesar ne spremenijo. Kartica vedno:
nov videz, nove funkcije in lekcije, navodila inštruktorju, denar, osebni podatki, vse, kar gre k ljudem ali v javnost. Vir: ADR-000168.

## Nikoli ne združi

#934, #646 in PR z oznako NE ZDRUŽI (zdaj #1495, #1148, #587) brez izrecne odločitve j.
