---
razdelek: Projektni spomin
opis: Prva stran za vsako novo nit in za nadaljevanje po izgubi pogovora
aliases: [Začni tukaj, Projektni spomin]
tags: [wiki/spomin]
---
# Začni tukaj

[Domov](../Domov.md) › Projektni spomin

> [!summary] Na kratko
> - Evklid se mora dati nadaljevati, tudi če izginejo **vsi pogovori**. Zato je vse pomembno v repozitoriju.
> - Nova nit ali nadaljevanje po kompakciji: en ukaz, `node scripts/spomin.mjs zacni "<ime niti>"`.
> - Povzetek pogovora, predlog ali sporočilo druge niti **ni** vir in **ni** odobritev.

## Kaj je Evklid

Evklid ([evklid.app](https://evklid.app)) je slovenski AI-inštruktor za matematiko, fiziko, kemijo in biologijo, od 6. razreda do
fakultete. Uporabniki so učenci, dijaki, študenti in starši; plačil in pilota še ni. Lastnik je **j**: ni programer, piše
slovensko in odloča na karticah. Kodo pišejo niti Claude na dveh računih (**profil A** in **profil B**), ki se vidita **samo** prek tega
repozitorija. Zgradba: strežnik Node 22 in ena datoteka SQLite na Renderju, vmesnik brez ogrodja ([Zgradba](../Zgradba.md)).
Načelo matematike: **AI razloži, matematika preveri, Lean dokaže** ([Preverjanje](../../preverjanje.md),
[skupna pravila sodb](../../preverjanje/enotna-semantika.md)).

## Začetek dela in vrnitev po kompakciji

1. `CLAUDE.md` (naloži se sam), nato `node scripts/spomin.mjs zacni "<ime niti>"`. Izpiše odločitve, spremenjene od tvojega
   zadnjega branja, tvoj delovni zapis, blokade, kaj čaka j in dejansko stanje Gita.
2. Nova nit prebere še [veljavna navodila](../Navodila.md) in [Koordinacijo](../../koordinacija.md) (lastniki, meje).
3. Primerjaj zapis z resničnim stanjem: `git status`, veja, odprti PR, CI. Razlike najprej razreši.
4. Nadaljuj pri **naslednjem koraku** iz zapisa. Ne ponavljaj opravljenega in j ne sprašuj znova za odobritev, ki je zapisana z
   dokazom. Če dokaza ni, odobritve ni.

## Med delom

| Kdaj | Ukaz |
|---|---|
| j da trajno navodilo ali odločitev | `node scripts/spomin.mjs odlocitev "<naslov>" …` **takoj**, pred delom, ki je od nje odvisno |
| nov ukaz j, končan korak, najdba, neuspel poskus, test, sprememba PR | `node scripts/spomin.mjs zapisi "<nit>" --opravljeno "…" --zdaj "…" --naslednji "…"` |
| odločitev je združena, objavljena ali preverjena | `node scripts/spomin.mjs popravi ADR-… --izvedba "ZDRUŽENO" --pr 123` |
| kaj smo o tem že odločili ali zavrnili | `node scripts/spomin.mjs isci "marža"` ali [Zavrnjene rešitve](ZAVRNJENE-RESITVE.md) |
| pred PR | `node scripts/spomin.mjs ustvari` in `node scripts/spomin.mjs preveri` |

Zapis je trajen samo, ko ukaz izpiše **TRAJNO SHRANJENO** (potrdi ga GitHub). Datoteka v `/tmp` ali v delovni mapi ni trajen
spomin: vsebnik niti izgine.

## Pred kompakcijo, predajo ali koncem

- [ ] zadnja navodila j so zapisana (`--navodilo`, dobesedno), odločitve imajo ADR
- [ ] odobritve so zapisane z obsegom in mejo (`--odobritev`)
- [ ] delo je v commitu in poslano; kar ni, je našteto v zapisu (ukaz to naredi sam)
- [ ] testi z izidom (`--test`) in tisti, ki **niso** tekli (`--odprto`)
- [ ] PR, CI, pregledi in blokade (`--pr`, `--blokada`), neuspeli poskusi (`--poskus`), najdbe, ki še niso popravljene (`--odprto`)
- [ ] natančen naslednji korak (`--naslednji`); ukaz je izpisal TRAJNO SHRANJENO

Končana nit: `--stanje KONČANA`; zapis se prestavi v arhiv, nič se ne izbriše.

## Kje je kaj

| Vprašanje | Edini vir |
|---|---|
| kaj velja zdaj | [Navodila](../Navodila.md) (samodejno) |
| kdaj, zakaj, kdo je potrdil, kaj je zamenjalo | [Odločitve](../Odlocitve.md) in `docs/wiki/odlocitve/ADR-….md` |
| kje je izvedeno in ali je objavljeno | [Register odločitev](../samodejno/register-odlocitev.md) |
| kaj smo že poskusili ali zavrnili | [Zavrnjene rešitve](ZAVRNJENE-RESITVE.md), [Pomembne ugotovitve](POMEMBNE-UGOTOVITVE.md) |
| kdo kaj dela **zdaj** in kaj je naslednji korak | [Trenutno stanje](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/TRENUTNO-STANJE.md), [Aktivne naloge](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/AKTIVNE-NALOGE.md) (živa veja) |
| kaj čaka j, kaj ustavlja delo in pilot | [Odprte odločitve](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/ODPRTE-ODLOCITVE.md), [Blokade](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/BLOKADE.md) |
| delovni zapisi niti | [mapa niti](https://github.com/jakobskerbis/Evklid/tree/review/chatgpt-audit/docs/wiki/spomin/niti) (živa veja) |
| lastniki datotek, prednostni red, predaja niti | [Koordinacija](../../koordinacija.md) §2–3, §6, §10 |
| napake (AUDIT, P0–P3) | [register](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md) |
| kakovost, meritve | [Kakovost](../../kakovost/README.md), [Meritve](../../meritve/README.md) |
| kdo in kdaj vzdržuje ta spomin | [Vzdrževanje](VZDRZEVANJE.md) |

**Živa veja** je `review/chatgpt-audit` (PR #934, nikoli se ne združi). Tam je vse, kar se spreminja vsako uro; na `main` je, kar velja.

## Kaj ne sme v zapis

Repozitorij je **javen**. Nikoli: gesla, ključi, žetoni, osebni podatki in besedila učencev, zasebne stvari j, zaupne poslovne
številke, podrobnosti neodpravljene varnostne luknje. Zapiši varen povzetek (»podrobnosti v zasebnem poročilu«). Ukaz zapis z
očitnim ključem, e-naslovom ali telefonsko številko zavrne; za vse drugo odgovarja nit.

## Glej tudi

- [Tvoja veljavna navodila](../Navodila.md)
- [Vzdrževanje](VZDRZEVANJE.md)
- [Pot spremembe](../Pot-spremembe.md)
