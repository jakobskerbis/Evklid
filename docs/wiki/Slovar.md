---
razdelek: Začetek
opis: Izrazi, ki jih uporabljamo pri razvoju Evklida
aliases: [Slovar, Izrazi, Pojmi]
tags: [wiki/zacetek]
---
# Slovar

[Domov](Domov.md) › Začetek

Izrazi, ki jih uporabljamo pri razvoju Evklida, po skupinah. Iskanje po strani: v Obsidianu `Ctrl` + `F`, na telefonu meni strani → Find.

## Delo in sodelovanje

| Izraz | Pomen |
|---|---|
| **nit** | ena seja Claude, ki dela na eni nalogi (na primer »Prevzemi kalkulator«) |
| **koordinator** | Claude, ki se z j pogovarja v klepetu projekta in odpira niti |
| **profil A / B** | dva računa Claude, ki sta delala vzporedno; kdo zdaj vodi kaj: [Koordinacija](../koordinacija.md) §2 |
| **lastniška nit** | edina nit, ki sme spreminjati datoteke svojega področja ([Koordinacija](../koordinacija.md) §3) |
| **kartica** | vprašanje za j z možnostmi in priporočilom; j odloči z enim dotikom |
| **živi del** | `docs/koordinacija-stanje.md` na veji `review/chatgpt-audit`: kdo kaj dela zdaj ([Domov](Domov.md)) |
| **#539** | GitHub issue, dnevnik med profiloma |
| **PR** | pull request: predlagana sprememba kode, ki jo pregledamo, preden gre v `main` |
| **`main`** | glavna veja; kar je tu, gre ponoči na evklid.app |
| **veja** | ločena kopija kode za eno spremembo (`claude/…`) |
| **združitev** | PR gre v `main` (popravki s stalnega dovoljenja brez kartice, drugo na kartici j: [Koordinacija](../koordinacija.md) §4) |
| **objava** | nova različica `main` začne teči na Renderju (evklid.app) |
| **predaja** | zapis za novo nit, ko je stara predolga ([Token rules](../token-rules.md) §4) |
| **ADR** | zapis ene odločitve s stalno številko: kaj, zakaj, kdo jo je potrdil ([Odločitve](Odlocitve.md)) |
| **delovni zapis** | kaj nit dela, kaj je potrjeno in kaj je naslednji korak, da delo preživi izgubo pogovora ([Začni tukaj](spomin/ZACNI-TUKAJ.md)) |
| **kompakcija** | samodejno krajšanje dolgega pogovora; podrobnosti se pri tem lahko izgubijo |
| **worktree** | ločena delovna mapa istega repozitorija, da dve deli ne trčita |
| **squash** | združitev, pri kateri vsi commiti PR postanejo eden |
| **B1a, B1–B42** | stalna pravila j v [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) |

## Kakovost in pregledi

| Izraz | Pomen |
|---|---|
| **CI** | samodejni testi na GitHubu ob vsakem PR (testi, `preveri`, `hrosci`, `tipi`, `lekcije`) |
| **prehod 1, 2, 3** | trije pregledi: CI in dva neodvisna pregledovalca ([Pregled](../pregled.md)) |
| **regresijski test** | test, ki pade, če se ista napaka vrne |
| **AUDIT-123** | oznaka ugotovitve v registru revizije |
| **P0, P1, P2, P3** | resnost napake: P0 zdaj škoduje uporabnikom, P1 resna napaka v običajni rabi, P2 in P3 manjše |
| **register** | seznam vseh ugotovitev (`docs/revizija/register.md` na veji `review/chatgpt-audit`) |
| **zlati nabor** | stalen nabor nalog, na katerem merimo inštruktorja pred spremembo poziva in po njej ([Zlati nabor](../zlati-nabor.md)) |
| **150 meril** | register meril celotnega Evklida ([Kakovost](../kakovost/README.md)) |
| **preveri-aplikacijo** | skript, ki klikne čez vse zavihke na računalniku in telefonu in pade ob napaki |

## Matematika in preverjanje

| Izraz | Pomen |
|---|---|
| **SymPy** | knjižnica za simbolno računanje; preveri, ali je korak ali odgovor res pravilen |
| **Lean** | dokazovalnik: trditev velja, ker je dokazana ([Lean](../lean.md)) |
| **jedro** | skupna plast z Lean dokazanih matematičnih resnic, ki jo uporablja preverjanje |
| **stopnje preverjanja** | štiri imena, ki jih vidi učenec: Preverjeno (program je dokazal), Delno preverjeno (samo del ali samo s števili), Ni preverjeno, Napačno ([Preverjanje](../preverjanje.md)) |
| **statusi preverjanja** | sedem podrobnejših statusov za kodo in meritve; vsak spada v eno od štirih stopenj ([Preverjanje](../preverjanje.md)) |
| **sodba koraka** | odločitev strežnika, ali je učenčev korak pravilen, preden inštruktor reče »Prav« |
| **CAS** | računalniški algebrski sistem (pri nas SymPy) |

## Deli aplikacije

| Izraz | Pomen |
|---|---|
| **inštruktor** | AI-pogovor z učencem (Claude), poziv v `prompts/system_prompt.md` |
| **Vadnica** | naloge, ki jih sestavi koda, in preverjanje odgovorov |
| **Učna pot** | zaporedje tem po učnem načrtu |
| **Zvezek** | pisanje s pisalom ali prstom; Evklid prebere in odgovori v zvezku |
| **skener** | fotografija naloge, rešitev po korakih |
| **stikalo** | nastavitev `EVKLID_…`, ki vklopi ali izklopi del aplikacije ([Stikala](samodejno/stikala.md)) |
| **pilot** | zaprt preizkus s pravimi uporabniki ([Pilot](../pilot-pripravljenost.md)) |
| **PWA** | spletna aplikacija, ki se namesti na začetni zaslon ([Aplikacija](../aplikacija.md)) |
| **Render** | storitev, na kateri teče evklid.app |

## Glej tudi

- [Tvoja veljavna navodila](Navodila.md)
- [Pot spremembe](Pot-spremembe.md)
- [Zgradba](Zgradba.md)
