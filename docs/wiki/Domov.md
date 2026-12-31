---
razdelek: Začetek
opis: Začetna stran wikija za razvoj Evklida
aliases: [Domov, Začetek, Wiki]
tags: [wiki/zacetek]
---
# Evklid: wiki za razvoj

Ta wiki na enem mestu pove, **kako je Evklid zgrajen, po katerih pravilih ga razvijamo, kaj je že odločeno in kje
najdeš trenutno stanje**. Namenjen je j in vsaki niti Claude, ki začne delati na Evklidu.

> [!tip] Kje začeti
> - Kaj od tvojih navodil velja zdaj: **[Tvoja veljavna navodila](Navodila.md)**
> - Kdo kaj dela, kaj čaka nate in kaj ustavlja delo: **[Trenutno stanje](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/TRENUTNO-STANJE.md)**
> - Nova nit ali nadaljevanje dela: **[Začni tukaj](spomin/ZACNI-TUKAJ.md)**
> - Kako sta Evklid in njegova koda sestavljena: **[Zgradba](Zgradba.md)** in **[Zemljevid](Zemljevid.canvas)**
> - Kako gre ideja do evklid.app: **[Pot spremembe](Pot-spremembe.md)**
> - Neznana beseda: **[Slovar](Slovar.md)**

## Začetek

| Stran | Kaj izveš |
|---|---|
| [Tvoja veljavna navodila](Navodila.md) | kaj od tega, kar je j naročil, velja **zdaj** (zamenjano posebej) |
| [Slovar](Slovar.md) | izrazi: nit, kartica, PR, CI, AUDIT, P1, jedro, SymPy, Lean … |
| [Wiki v Obsidianu](Obsidian.md) | kako wiki odpreš na računalniku, telefonu in iPadu |

## Projektni spomin

Vse pomembno mora ostati, tudi če izginejo vsi pogovori (tvoje trajno naročilo, 30. 12. 2026).

| Vprašanje | Stran |
|---|---|
| Kaj velja, kdaj, zakaj, kdo je potrdil, kaj je zamenjalo? | [Navodila](Navodila.md), [Odločitve](Odlocitve.md) |
| Kje je izvedeno; je samo odobreno, združeno ali objavljeno? | [Register odločitev](samodejno/register-odlocitev.md) |
| Kaj smo že poskusili ali zavrnili? | [Zavrnjene rešitve](spomin/ZAVRNJENE-RESITVE.md), [Pomembne ugotovitve](spomin/POMEMBNE-UGOTOVITVE.md) |
| Kdo vzdržuje spomin in kaj teče samo? | [Vzdrževanje](spomin/VZDRZEVANJE.md) |

## Kako delamo

| Stran | Kaj izveš |
|---|---|
| [Pot spremembe](Pot-spremembe.md) | od ideje do evklid.app: veja, PR, testi, pregledi, kartica, objava |
| [Koordinacija](../koordinacija.md) | niti, lastništvo datotek, kaj sme nit sama in kaj potrdi j |
| [Procesi](Procesi.md) | načrtovanje in izpeljava večjih stvari, kje je kateri postopek, samodejna pomoč |
| [Preizkusi](Preizkusi.md) | testno območje: s Claudom preizkusiš več pristopov, preden kaj pride v Evklid |
| [Recepti](Recepti.md) | ukazi za pogosta opravila (zagon, testi, lekcije, premik datotek) |

## Evklid

| Stran | Kaj izveš |
|---|---|
| [Zgradba](Zgradba.md) | iz katerih delov je Evklid in kje v kodi je kaj |
| [Zemljevid](Zemljevid.canvas) | platno z vsemi deli Evklida in povezavami nanje |

## Kje je živo stanje

Stanje dela zastari v nekaj urah, zato ga wiki ne prepisuje. Tu je samo, **kje** je živo.

| Kaj | Kje |
|---|---|
| kdo kaj dela in naslednji korak | [Trenutno stanje](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/TRENUTNO-STANJE.md), [Aktivne naloge](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/AKTIVNE-NALOGE.md) (samodejno, veja `review/chatgpt-audit`) |
| kaj čaka j; kaj ustavlja delo in pilot | [Odprte odločitve](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/ODPRTE-ODLOCITVE.md), [Blokade](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/BLOKADE.md) |
| najave med profiloma | [živi del koordinacije](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/koordinacija-stanje.md) |
| odprte napake in ugotovitve (AUDIT, P0–P3) | [register revizije](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/register.md) |
| odprti PR | [GitHub: Pull requests](https://github.com/jakobskerbis/Evklid/pulls) |
| ali so testi zeleni | [GitHub: Actions](https://github.com/jakobskerbis/Evklid/actions) |
| katera različica teče na evklid.app | [evklid.app/healthz/stanje](https://evklid.app/healthz/stanje) (polje `razlicica` = commit v `main`) |
| pogoji za pilot | [Pilot](../pilot-pripravljenost.md) |
| merila kakovosti (150 meril) | [Kakovost](../kakovost/README.md) |
| zadnje meritve | [Meritve](../meritve/README.md) |
| dnevnik med profiloma | [#539](https://github.com/jakobskerbis/Evklid/issues/539) (dnevnik, ne vir stanja) |

## Zgodovina

| Stran | Kaj izveš |
|---|---|
| [Odločitve](Odlocitve.md) | kronika vseh odločitev z datumi in stanjem |
| [Zgodovina](Zgodovina.md) | kako je Evklid nastajal: številke in mejniki od prvega PR |

## Samodejni seznami

Te strani sestavi `node scripts/wiki.mjs` iz repozitorija; na vrhu piše, iz katerega dne in commita so.

- [Vsi dokumenti](samodejno/dokumenti.md): vsak dokument v `docs/` z naslovom in prvim stavkom.
- [Nastavitve in stikala](samodejno/stikala.md): vsa imena `EVKLID_…` in kje v kodi so.
- [Testi po področjih](samodejno/testi.md): koliko testov ima vsako področje in koliko časa tečejo.
- [Lekcije po poteh](samodejno/lekcije.md): koliko lekcij ima vsak predmet in razred.
- [Pokritost učnih načrtov](samodejno/pokritost.md): koliko tem ima lekcijo in vaje.
- [Merila kakovosti](samodejno/merila.md): vseh 150 meril s ciljem in stanjem.
- [Deli kode in lastniki](samodejno/deli-kode.md): kje je kaj in koga vprašati.
- [Delovni tokovi](samodejno/tokovi.md): kaj teče samo, kdaj in s kakšno pravico.

## Tvoj prostor

- **[Moji zapiski](zapiski/README.md)**: mapa za tvoje zapiske. Nova stran v Obsidianu gre sem in ob posodobitvi
  ostane.
- **Predloge:** [Ideja](predloge/Ideja.md), [Preizkus](predloge/Preizkus.md), [Načrt](predloge/Nacrt.md),
  [Odločitev](predloge/Odlocitev.md), [Napaka](predloge/Napaka.md). V Obsidianu: ukaz »Templates: Insert template«.

## Najpomembnejši dokumenti

Wiki povzema, podrobnosti so v dokumentih v mapi `docs/`:

- [Pregled](../pregled.md): trije pregledi vsake spremembe.
- [Token rules](../token-rules.md): kakovost pred porabo, kako delajo agenti.
- [Preverjanje](../preverjanje.md): kaj pomeni »preverjeno« in skupni statusi matematike.
- [Posodobitve](../posodobitve.md): kako se Evklid posodablja na računalniku in na Renderju.
- [Oblikovanje](../oblikovanje.md) in [Načrt UX/UI](../NACRT-UX-UI.md): videz in uporabniška izkušnja.
- [Zemljevid kode](../zemljevid-kode.md): vsaka datoteka kode z opisom.
- Zunaj mape `docs/`: [CLAUDE.md](https://github.com/jakobskerbis/Evklid/blob/main/CLAUDE.md) (pravila za Claude) in
  [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) (B1–B42).

## Kako je wiki urejen

- **Vsako pravilo ima en vir.** Kaj j naroča: [Navodila](Navodila.md). Kdo česa ne sme spreminjati in kaj potrdi j:
  [Koordinacija](../koordinacija.md). Pregledi: [Pregled](../pregled.md). Agenti in poraba:
  [Token rules](../token-rules.md). Drugje je samo povezava, ne prepis.
- Vsaka stran ima na vrhu **pot** (Domov › razdelek), kratek povzetek in na dnu **Glej tudi**.
- Povezave so navadne povezave Markdown z relativno potjo, zato delujejo v Obsidianu, na GitHubu in na spletni
  strani za iPad.
- Wiki je mapa `docs/` v javnem repozitoriju: tu ni nič zasebnega.
