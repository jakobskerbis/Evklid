---
nit: Vzpostavi trajni projektni spomin Evklida
stanje: DEJAVNA
profil: A
podrocje: projektni spomin, wiki, pravila dela
veja: claude/project-thread-movcnb
commit: "33fe8f82dc7b"
zacetek: 2026-12-30
posodobljeno: 2026-12-30T05:03Z
prebral: 2026-12-30T05:03Z
---
# Vzpostavi trajni projektni spomin Evklida

## Naročilo

j, 30. 12. 2026, 04.40 UTC (14 točk): trajni projektni spomin in samodejno vzdrževanje wikija za oba profila; izvesti, ne samo načrtovati; stalna odgovornost.

## Merila uspeha

Preizkus popolne izgube konteksta: 100 % kritičnih navodil, aktivnih nalog, sledljivih veljavnih odločitev in mej odobritev; 0 izgubljenih odločitev, izmišljenih odobritev, nasprotujočih si pravil, pokvarjenih povezav in ponovljenega dela.

## Obseg in meje

Dovoljeno: CLAUDE.md, docs/koordinacija.md, token-rules, pregled, docs/wiki/**, scripts/wiki*.mjs, scripts/spomin*, skill kako-odloca-j, nov delovni tok. Ne spreminja produkcijske aplikacije, brez plačljivih storitev, brez novih dostopnih pravic, brez kartic za rutino. En PR; združitev predvidoma na kartici j.

## Zdaj

Faza 3: selitev vseh obstoječih navodil in odločitev v register ADR.

## Naslednji korak

Napiši selitveni skript (podatki o ~100 odločitvah iz Navodila.md, Odlocitve.md na origin/main, dokazi.md, B1–B42), poženi ustvari in preveri.

## Neizvedeno in znane napake

- 2026-12-30 04:55Z: Neodvisna pregleda, PR, preizkus izgube konteksta, objava spletnega wikija, popravek spomina projekta o številu pomočnikov

## Odobritve

- 2026-12-30 04:55Z: j, 30. 12. 2026: naročilo dovoljuje implementacijo v repozitoriju in wikiju; ne dovoljuje sprememb produkcije, plačljivih storitev, novih dostopnih pravic

## Opravljeno

- 2026-12-30 04:55Z: Fazi 1 in 2: pravila usklajena, #1689 vključen (commit 6a9893b9)
- 2026-12-30 04:55Z: Orodje scripts/spomin.mjs in moduli

## Testi

- 2026-12-30 04:55Z: wiki*.test.js in ime.test.js: 14/14 in 13/13 zeleni (po npm ci)

## Ugotovitve

- 2026-12-30 04:55Z: Kljuke repozitorija se v nitih projekta ne naložijo (uradna dokumentacija); delujejo v lokalnem CLI in samostojni seji. Zato CLAUDE.md + ukaz zacni.

## Neshranjene spremembe

5 datotek ni v commitu in jih izguba vsebnika izbriše: `docs/wiki/Navodila.md`, `docs/wiki/Odlocitve.md`, `docs/wiki/odlocitve/`, `docs/wiki/samodejno/register-odlocitev.md`, `docs/wiki/spomin/`
