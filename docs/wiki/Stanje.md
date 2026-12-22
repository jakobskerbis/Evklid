---
razdelek: Evklid
opis: Kje je živo stanje dela (wiki ga ne prepisuje)
aliases: [Stanje, Trenutno stanje, Kje je stanje]
tags: [wiki/evklid]
---
# Kje je trenutno stanje

[Domov](Domov.md) › Evklid

> [!warning] Wiki ne prepisuje stanja
> Stanje dela zastari v nekaj urah, zato ga ta stran ne hrani. Pove samo, **kje** je živo.

## Kje je kaj

| Kaj | Kje |
|---|---|
| kdo kaj dela, najave, kartice, ki čakajo j, blokade | [živi del koordinacije](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md) (veja `review/chatgpt-audit`) |
| odprte napake in ugotovitve (AUDIT, P0–P3) | [register revizije](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md) |
| odprti PR | [GitHub: Pull requests](https://github.com/jakobskerbis/Evklid/pulls) |
| ali so testi zeleni | [GitHub: Actions](https://github.com/jakobskerbis/Evklid/actions) |
| katera različica teče na evklid.app | [evklid.app/healthz/stanje](https://evklid.app/healthz/stanje) (polje `razlicica` = commit v `main`) |
| pogoji za pilot | [Pilot](../pilot-pripravljenost.md) |
| merila kakovosti (150 meril) | [Kakovost](../kakovost/README.md) |
| zadnje meritve | [Meritve](../meritve/README.md) |
| dnevnik med profiloma | [#539](https://github.com/jakobskerbis/Evklid/issues/539) (dnevnik, ne vir stanja) |

## Za Claude

Pred delom preberi [Koordinacijo](../koordinacija.md) in živi del (CLAUDE.md). Stanja PR in CI ne prepisuj
ročno: ukazi za sveže stanje so v živem delu.

## Glej tudi

- [Pot spremembe](Pot-spremembe.md)
- [Procesi](Procesi.md)
- [Recepti](Recepti.md): stanje CI z ukazom
