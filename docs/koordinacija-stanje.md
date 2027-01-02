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

## Nujno za vse niti obeh profilov: začasno varčno delo (od 2. 1. 2027 do preklica j, ADR-000169)

Naenkrat dela ena nit. Samo dokončanje odprtih PR in nujne napake. Nove najdbe revizij se samo zapišejo v register, popravljajo
se pozneje. Največ en pomočnik, za obvezni pregled. Celotno besedilo: navodila projekta, razdelek »Začasno«.

## Zapore in vrstni red združitev (koordinator, 2. 1. 2027, 9.34 UTC)

Združeni: #1752, #1755, #1759, #1763. Na vrsti: **#1761 (Zvezek)** → #1762 (kalkulator) → angleški prevod → #1756 → #1760 →
#1764 (revizija, drobne najdbe). Vsaka vmesna združitev vsem drugim ponovi teste, zato počakaj, da ti prejšnja nit sporoči združitev, šele nato
uskladi z `main`, združi in obvesti naslednjo.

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
