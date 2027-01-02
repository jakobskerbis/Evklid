---
nit: Vzpostavi trajni projektni spomin Evklida
stanje: DEJAVNA
profil: A
podrocje: projektni spomin, wiki, pravila dela
veja: claude/project-thread-movcnb
commit: c50105106b35
pr: ["1705", "1738", "1759"]
adr: [ADR-000169]
zacetek: 2026-12-30
posodobljeno: 2027-01-02T10:59Z
prebral: 2027-01-02T10:58Z
---
# Vzpostavi trajni projektni spomin Evklida

## Naročilo

j, 30. 12. 2026, 04.40 UTC (14 točk): trajni projektni spomin in samodejno vzdrževanje wikija za oba profila; izvesti, ne samo načrtovati; stalna odgovornost.

## Merila uspeha

Preizkus popolne izgube konteksta: 100 % kritičnih navodil, aktivnih nalog, sledljivih veljavnih odločitev in mej odobritev; 0 izgubljenih odločitev, izmišljenih odobritev, nasprotujočih si pravil, pokvarjenih povezav in ponovljenega dela.

## Obseg in meje

Dovoljeno: CLAUDE.md, docs/koordinacija.md, token-rules, pregled, docs/wiki/**, scripts/wiki*.mjs, scripts/spomin*, skill kako-odloca-j, nov delovni tok. Ne spreminja produkcijske aplikacije, brez plačljivih storitev, brez novih dostopnih pravic, brez kartic za rutino. En PR; združitev predvidoma na kartici j.

## Zdaj

#1759 združen (c50105106), vrsta predana Zvezku (#1761), spletni wiki osvežen

## Naslednji korak

Četrtek 7. 1. 2027: pregled; v varčnem načinu (ADR-000169) samo najnujnejše, prevzemi ADR-000169; brez drugega novega dela

## Navodila j v tej niti

- 2027-01-02 10:48Z: j, 2. 1. 2027 10.46 UTC: prilagodi porabo (ADR-000169): brez novega dela, največ en pomočnik
- 2027-01-02 08:39Z: j, kartica 2. 1. 2027 08.32 UTC: »Razširjeni seznam (1–6)« (ADR-000168)

## Odobritve

- 2026-12-30 06:15Z: j, kartica 30. 12. 2026 06:15 UTC »Da, združi« (#1705 po vrsti in ob zelenih testih, zapri #1689, objavi wiki)
- 2026-12-30 04:55Z: j, 30. 12. 2026: naročilo dovoljuje implementacijo v repozitoriju in wikiju; ne dovoljuje sprememb produkcije, plačljivih storitev, novih dostopnih pravic

## Opravljeno

- 2027-01-02 10:59Z: #1759 združen in wiki objavljen iz c50105106
- 2027-01-02 08:39Z: ADR-000168 v registru, plošča in README revizije usklajena; neodvisen pregled, 4 najdbe P2 popravljene
- 2026-12-31 11:13Z: #1738 združen, wiki objavljen iz b84e8305e
- 2026-12-31 09:58Z: tedenski pregled 31. 12.: dodano manjkajoče navodilo j (ADR-167), 4 zastareli zapisi niti popravljeni
- 2026-12-30 07:24Z: združitev #1705, zaprtje #1689, objava wikija 1798615364-ca84, arhiv table, koordinator obveščen
- 2026-12-30 06:15Z: rešeno (čaka j): 2026-12-30 06:14Z: kartica 30. 12.: združitev #1705 (nov tok s pravico pisanja), zapre se #1689
- 2026-12-30 06:14Z: tedensko opravilo v tej niti (četrtek 10.47); koordinator obveščen
- 2026-12-30 06:02Z: pečat odločitev, primerjava z main v CI, popolne verige nadomestitev, najdbi CodeQL
- 2026-12-30 05:47Z: drugi krog preizkusa izgube pogovorov: 17/20 v celoti, 4/4 prekinitve
- 2026-12-30 05:35Z: dva neodvisna pregleda (koda: 5 P1, vsebina: 2 P1), vse najdbe P1 in P2 popravljene; ADR-000154 do 160 dodani
- 2026-12-30 05:07Z: rešeno (neizvedeno in znane napake): 2026-12-30 04:55Z: Neodvisna pregleda, PR, preizkus izgube konteksta, objava spletnega wikija, popravek spomina projekta o številu pomočnikov
- 2026-12-30 05:07Z: rešeno (neizvedeno in znane napake): 2026-12-30 05:07Z: Dva neodvisna pregleda, PR s kartico (nov tok ima contents: write), preizkus izgube pogovorov, objava spletnega wikija
- 2026-12-30 05:07Z: Faze 3-7 v osnovi: 150 ADR (preslikanih 69 + 42 starih vrstic, 0 izgubljenih), strani spomina, živi pregledi, kljuke, tok spomin.yml, 4 nove samodejne strani
- 2026-12-30 04:55Z: Fazi 1 in 2: pravila usklajena, #1689 vključen (commit 6a9893b9)
- 2026-12-30 04:55Z: Orodje scripts/spomin.mjs in moduli

## Testi

- 2026-12-31 09:58Z: spomin 15/15, varovalke 12/12, odobritve 12/12, wiki in velikost 16/16; neodvisen pregled: koda PASS, besedili ADR-166 in 167 popravljeni
- 2026-12-30 06:14Z: spomin 38/38 na 2ef7b9b22; CI 9d64d32bb zelen
- 2026-12-30 06:02Z: spomin 15/15, varovalke 11/11, odobritve 11/11, wiki+velikost+ime 28/28 na 9d64d32bb
- 2026-12-30 05:47Z: spomin 15/15, varovalke 11/11, odobritve 7/7, wiki+ime+velikost 29/29 na 05121f28
- 2026-12-30 05:35Z: spomin.test 15/15, spomin-varovalke.test 14/14, wiki in ime 29/29 (30. 12., commit popravkov)
- 2026-12-30 05:07Z: test/skripte/spomin.test.js: 15/15 zelenih
- 2026-12-30 04:55Z: wiki*.test.js in ime.test.js: 14/14 in 13/13 zeleni (po npm ci)

## Ugotovitve

- 2026-12-30 06:02Z: nit revizije je popravila register.md in revizija/README.md (d4714fa0f)
- 2026-12-30 04:55Z: Kljuke repozitorija se v nitih projekta ne naložijo (uradna dokumentacija); delujejo v lokalnem CLI in samostojni seji. Zato CLAUDE.md + ukaz zacni.

## Neshranjene spremembe

Delovna mapa je čista.
