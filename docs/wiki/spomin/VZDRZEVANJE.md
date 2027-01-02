---
razdelek: Projektni spomin
opis: Kdo in kdaj skrbi za projektni spomin ter kaj teče samo
aliases: [Vzdrževanje spomina]
tags: [wiki/spomin]
---
# Vzdrževanje projektnega spomina

[Domov](../Domov.md) › Projektni spomin

> [!summary] Na kratko
> - Trajno naročilo j (30. 12. 2026). Vsaka nit zapiše svoje; **koordinator** odgovarja za celoto in to ob menjavi preda naprej.
> - Kar je mogoče, teče samo in brez stroškov. Kar ne teče samo, je spodaj našteto odkrito.
> - j ne dobiva kartic za rutinsko dokumentiranje.

## Kaj teče samo

| Kaj | Kdaj | Kje |
|---|---|---|
| pregledi na živi veji (stanje, naloge, blokade, odprte odločitve, opozorila) | vsake 3 ure, ob spremembi `docs/` ali `scripts/spomin*` na `main` in po vsakem vpisu niti | `.github/workflows/spomin.yml` |
| opozorila: zastarel zapis (48 ur), manjkajoč naslednji korak, združen PR brez posodobljene odločitve, odločitev predolgo brez PR | isti tok, stran OPOZORILA | `scripts/spomin/zivo.mjs` |
| številka ADR brez podvojitev in brez izgubljenih zapisov | ob vsakem vpisu | `scripts/spomin/ziva-veja.mjs` |
| Navodila, Odločitve, register, zavrnjene rešitve | ob vpisu; CI ustavi zastarele | `scripts/spomin/dokumenti.mjs` |
| preverjanje odločitev, nasprotij, povezav in skrivnosti | v CI vsakega PR | `test/skripte/spomin*.test.js` |
| primerjava registra napak z GitHubom | vsak dan | `.github/workflows/revizija-stanje.yml` |
| wiki na telefonu | vsako uro | repozitorij `evklid-wiki` |

## Kaj ne teče samo

- **Kljuke pred in po kompakciji** (`.claude/settings.json`) delujejo v lokalnem Claude Code in v samostojni seji v oblaku. V nitih
  **projekta** se kljuke repozitorija ne naložijo (uradna dokumentacija, preverjeno 30. 12. 2026). Tam varujeta samo pravilo v
  CLAUDE.md in redno shranjevanje. Če nit pravila ne upošteva, se izgubi vse po njenem zadnjem zapisu.
- **Presoja vsebine** (ali je odločitev prav zapisana, ali si dva dokumenta v resnici nasprotujeta) potrebuje človeka ali nit: tedenski in
  mesečni pregled.
- **Spletni wiki** objavi nit z orodjem za artefakte; delovni tok tega ne more.

## Koordinator

**Sproti:** pogovor j → ali je trajna odločitev? Nit, ki jo dobi, jo zapiše z `odlocitev`. Koordinator brez dostopa do repozitorija jo isti hip
pošlje niti projektnega spomina s priloženim sporočilom j. Nova nit dobi en stavek: »začni z `node scripts/spomin.mjs zacni`«.

**Koordinator B** po naročilu j (30. 12. 2026) enako skrbi za profil B: isti ukazi, isti register, zapisi niti profila B.

**Dnevno** (nekaj minut):
1. `node scripts/spomin.mjs spremembe --od <včeraj>`: ali so vse včerajšnje odločitve j zapisane in prav pripisane?
2. [OPOZORILA](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/wiki/spomin/OPOZORILA.md): zastarele zapise vrni lastnikom, pozabljene naloge dodeli.
3. Združeni PR: ali imajo povezane odločitve pravo izvedbo (`popravi ADR-… --izvedba …`)?
4. Zadnji zagon toka »Projektni spomin« je zelen.

**Tedensko:** `node scripts/spomin.mjs preveri` (tudi sumi), nasprotja med dokumenti, zastarele meritve in številke, odobreno in
neizvedeno, naloge brez lastnika, kakovost treh naključnih delovnih zapisov, `node scripts/wiki.mjs`, objava spletnega wikija.

**Mesečno:** `node scripts/zemljevid-kode.mjs`, preveliki dokumenti, arhiv končanih niti, ali so odločitve še smiselne (»Kdaj
odločitev znova presoditi« v [registru](../samodejno/register-odlocitev.md)), poenostavitve in **preizkus obnovljivosti**: sveža nit brez
pogovorov odgovori na vprašanja iz [preizkusa](../../meritve/projektni-spomin-2026-12-30.md). Večje je boljše, cilj 100 %.

j obvesti samo o izgubljeni odločitvi, nasprotju, ki ga mora razrešiti, ali preizkusu, ki ne uspe.

## Pravila zapisa odločitve

- **Beseda j** gre dobesedno v `odobritev`, **razlaga koordinatorja** v `razlaga`. Nikoli ne mešaj.
- `potrdil: j` samo z dokazom (kartica ali sporočilo). Predlog ali odločitev brez dokaza ima `potrdil: nihče` in stanje ČAKA NA ODOBRITEV;
  tako ne zavezuje nikogar. Orodje drugačnega vpisa ne sprejme.
- **Datotek ADR ne popravljaj ročno in pusti:** vsaka ima pečat (`odtis`). Napačen naslov ali navedek popravi v datoteki in shrani s
  `popravi ADR-… --iz-datoteke --odobritev "<pravi navedek>"`; brez tega CI javi »ročno spremenjena odločitev«.
- Odločitev, ki jo je potrdil j, lahko nadomesti ali prekliče samo nova odločitev, ki jo je potrdil j.
- Spremembo brez svojega PR (`popravi`, vpis koordinatorja) v `main` prinese `prevzemi`: tedensko nit projektnega spomina.
- **Stanje** (ali velja) in **izvedba** (ali je narejeno, združeno, objavljeno, preverjeno) sta ločeni.
- Stara odločitev se ne briše in ne prepisuje: nova jo nadomesti (`--nadomesca`).
- Odločitve z istim `kljuc` se izključujejo: veljavna je lahko samo ena, to preveri CI.
- Večja odločitev je polna (tudi kontekst, možnosti, posledice, preverjanje), manjša kratka.

## Spor pri združevanju

1. **Najprej poglej, ali je na `main` kdo ročno dopisal vrstico** v Navodila ali Odločitve (`git diff HEAD...origin/main -- docs/wiki/Navodila.md
   docs/wiki/Odlocitve.md`). Vsako tako vrstico zapiši z `odlocitev`, sicer jo naslednji korak izbriše.
2. Samodejnih strani (Navodila, Odločitve, register, zavrnjene) ne rešuj ročno: vzemi katero koli stran.
3. Spor v `ADR-….md` pomeni, da sta dve niti spremenili isto odločitev: `node scripts/spomin.mjs prevzemi ADR-…` združi podatke z `main` in z
   žive veje.
4. `node scripts/spomin.mjs ustvari`, nato `preveri` in commit.

## Uvajalno obdobje

Do **13. 1. 2027** CI ustavijo samo napake v registru odločitev, zastarele strani iz njega in pokvarjene povezave wikija. Pokvarjene
povezave in ukazi v drugih dokumentih so sum. Takrat nit projektnega spomina presodi, kateri sumi postanejo napake.

## Glej tudi

- [Začni tukaj](ZACNI-TUKAJ.md)
- [Procesi](../Procesi.md)
- [Koordinacija](../../koordinacija.md) §10–11
