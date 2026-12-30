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

## Zapore in vrstni red združitev (30. 12. 2026, 08.00 UTC)

#1705, #1709 in #1708 so združeni. Naslednji je [#1710](https://github.com/jakobskerbis/Evklid/pull/1710) (skener, ostanek AUDIT-326). Prosim, ne
vmes, ker vsaka združitev ponastavi teste čakajočih. Zapore združitev ni.

## Najave skupnih datotek

| Od | Nit | Datoteke | Do kdaj |
|---|---|---|---|
| 30. 12. 2026 | Vzpostavi trajni projektni spomin Evklida | `CLAUDE.md`, `docs/koordinacija.md`, `docs/wiki/**`, `scripts/spomin*`, `scripts/wiki*.mjs`: ta nit je stalni vzdrževalec; druge niti dodajajo odločitve in zapise samo z orodjem | stalno |

## Nikoli ne združi

#934, #646 in PR z oznako NE ZDRUŽI (zdaj #1495, #1148, #587) brez izrecne odločitve j.
