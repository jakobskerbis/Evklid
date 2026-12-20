# Evklid: wiki za razvoj

Ta wiki na enem mestu pove, **kako je Evklid zgrajen, po katerih pravilih ga razvijamo, kaj je že odločeno in kje
najdeš trenutno stanje**. Namenjen je j in vsaki niti Claude, ki začne delati na Evklidu.

Wiki je mapa `docs/` v repozitoriju. V Obsidianu jo odpreš kot trezor (vault), na GitHubu pa so iste strani
navadne datoteke Markdown. Kako ga odpreš na računalniku ali iPadu: [Obsidian](Obsidian.md).

## Začni tukaj

| Stran | Kaj izveš |
|---|---|
| [Zgradba](Zgradba.md) | iz katerih delov je Evklid in kje v kodi je kaj |
| [Pot spremembe](Pot-spremembe.md) | kako gre ideja do evklid.app: veja, PR, testi, pregledi, kartica, objava |
| [Pravila](Pravila.md) | stalna pravila razvoja in kdo je lastnik česa |
| [Tvoja veljavna navodila](Navodila.md) | kaj od tega, kar je j naročil, velja **zdaj** (zamenjano posebej) |
| [Odločitve](Odlocitve.md) | kronika večjih odločitev j z datumi |
| [Preizkusi](Preizkusi.md) | testno območje: s Claudom preizkusiš več pristopov, preden kaj pride v Evklid |
| [Procesi](Procesi.md) | načrtovanje in izpeljava: življenjski cikel, predloga za načrt, knjižnica procesov |
| [Stanje](Stanje.md) | kje je **živo** stanje dela (wiki ga ne prepisuje, ker bi zastarelo) |
| [Zgodovina](Zgodovina.md) | kako je Evklid nastajal: številke in mejniki od prvega PR |
| [Slovar](Slovar.md) | izrazi, ki jih uporabljamo: nit, kartica, AUDIT, P1, jedro, SymPy, Lean … |
| [Recepti](Recepti.md) | ukazi za pogosta opravila (zagon, testi, lekcije, premik datotek) |

## Samodejni seznami

Te strani sestavi skript `node scripts/wiki.mjs` iz repozitorija, zato ne zastarijo, dokler jih kdo občasno
znova ustvari.

- [Vsi dokumenti](samodejno/dokumenti.md): vsak dokument v `docs/` z naslovom in prvim stavkom.
- [Nastavitve in stikala](samodejno/stikala.md): vsa imena `EVKLID_…` in kje v kodi so.
- [Testi po področjih](samodejno/testi.md): koliko testov ima vsako področje in koliko časa tečejo.
- [Lekcije po poteh](samodejno/lekcije.md): koliko lekcij ima vsak predmet in razred.

## Pomagala v Obsidianu

- **[Zemljevid](Zemljevid.canvas)**: platno z vsemi deli Evklida in povezavami nanje (v Obsidianu ga odpreš s klikom).
- **Predloge** [Ideja](predloge/Ideja.md), [Preizkus](predloge/Preizkus.md), [Načrt](predloge/Nacrt.md),
  [Odločitev](predloge/Odlocitev.md), [Napaka](predloge/Napaka.md): v Obsidianu
  ukaz »Templates: Insert template« (`Ctrl` + `P`).
- **[Zapiski](zapiski/README.md)**: mapa za tvoje lastne zapiske. Nova stran v Obsidianu gre sem.

## Najpomembnejši dokumenti

- [Koordinacija](../koordinacija.md): niti, lastništvo datotek in pravila sodelovanja.
- [Pregled](../pregled.md): trije pregledi vsake spremembe.
- [Token rules](../token-rules.md): kakovost pred porabo, kako delajo agenti.
- [Preverjanje](../preverjanje.md): kaj pomeni »preverjeno« in skupni statusi matematike.
- [Posodobitve](../posodobitve.md): kako se Evklid posodablja na računalniku in na Renderju.
- [Oblikovanje](../oblikovanje.md) in [Načrt UX/UI](../NACRT-UX-UI.md): videz in uporabniška izkušnja.
- [Zemljevid kode](../zemljevid-kode.md): vsaka datoteka kode z opisom.
- Zunaj mape `docs/`: [CLAUDE.md](https://github.com/jakobskerbis/Evklid/blob/main/CLAUDE.md) (pravila za Claude) in
  [Kako odloča j](https://github.com/jakobskerbis/Evklid/blob/main/.claude/skills/kako-odloca-j/SKILL.md) (B1–B42).
