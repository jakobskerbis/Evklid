---
nit: Vzpostavi trajni projektni spomin Evklida
stanje: DEJAVNA
profil: A
podrocje: projektni spomin, wiki, pravila dela
veja: claude/project-thread-movcnb
commit: ec4ea760e317
zacetek: 2026-12-30
posodobljeno: 2026-12-30T05:07Z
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

Faza 8: iskanje in filtri v spletnem wikiju, posodobitev Domov/Procesi/Zgradba

## Naslednji korak

wiki-splet.mjs: skupina odlocitve + stran #odlocitve s filtri; nato začetni zapisi drugih dejavnih niti in preizkus izgube pogovorov

## Odobritve

- 2026-12-30 04:55Z: j, 30. 12. 2026: naročilo dovoljuje implementacijo v repozitoriju in wikiju; ne dovoljuje sprememb produkcije, plačljivih storitev, novih dostopnih pravic

## Opravljeno

- 2026-12-30 05:07Z: rešeno (neizvedeno in znane napake): 2026-12-30 04:55Z: Neodvisna pregleda, PR, preizkus izgube konteksta, objava spletnega wikija, popravek spomina projekta o številu pomočnikov
- 2026-12-30 05:07Z: rešeno (neizvedeno in znane napake): 2026-12-30 05:07Z: Dva neodvisna pregleda, PR s kartico (nov tok ima contents: write), preizkus izgube pogovorov, objava spletnega wikija
- 2026-12-30 05:07Z: Faze 3-7 v osnovi: 150 ADR (preslikanih 69 + 42 starih vrstic, 0 izgubljenih), strani spomina, živi pregledi, kljuke, tok spomin.yml, 4 nove samodejne strani
- 2026-12-30 04:55Z: Fazi 1 in 2: pravila usklajena, #1689 vključen (commit 6a9893b9)
- 2026-12-30 04:55Z: Orodje scripts/spomin.mjs in moduli

## Testi

- 2026-12-30 05:07Z: test/skripte/spomin.test.js: 15/15 zelenih
- 2026-12-30 04:55Z: wiki*.test.js in ime.test.js: 14/14 in 13/13 zeleni (po npm ci)

## Ugotovitve

- 2026-12-30 04:55Z: Kljuke repozitorija se v nitih projekta ne naložijo (uradna dokumentacija); delujejo v lokalnem CLI in samostojni seji. Zato CLAUDE.md + ukaz zacni.

## Neshranjene spremembe

Delovna mapa je čista.
