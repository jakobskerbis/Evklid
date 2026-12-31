---
razdelek: Projektni spomin
opis: Kar smo se naučili in bi nova nit sicer odkrivala znova
aliases: [Pomembne ugotovitve, Pasti]
tags: [wiki/spomin]
---
# Pomembne ugotovitve

[Domov](../Domov.md) › Projektni spomin

> [!summary] Na kratko
> - Trajne ugotovitve in pasti, ki so nas že stale časa. Odločitve so v [registru](../Odlocitve.md), napake v registru AUDIT.
> - Nova ugotovitev: najprej v delovni zapis (`--ugotovitev`), ob koncu niti sem, če bo koristila tudi drugim.

## Preverjanje matematike

- Najdražja napaka je **napačno potrjena** trditev. Testi, ki pokrivajo samo znane primere, je ne pokažejo; pomagajo naključni in robni
  vnosi (naključno 0,0001|x|, 1000x + |x|, 10¹¹ + x so podrli prvo oceno odvoda, #1680).
- SymPy lahko »drži« odloči s preizkusom v točkah. Zato worker vrne `how`; samo `symbolic` je dokaz ([Preverjanje](../../preverjanje.md)).
- Lean dokaže natanko to, kar je zapisano. Napačen prevod je napačna trditev, protislovne predpostavke dokažejo karkoli: zato `example` ob
  vsaki predpostavki in pregled zvestobe ([Lean](../../lean.md)).
- Vseh 12 mest, ki presojajo odgovor, mora imeti isto semantiko (132 primerov v `test/fixtures/semantika/primeri.json`, cilj 0 neskladij).
- Sprememba jedra (`server/preverjanje/jedro/`) lahko podre skener: poženi tudi `test/skener/*`.

## CI in združevanje

- `main` zahteva usklajeno vejo in se hitro premika: tik pred združitvijo uskladi in združi takoj, ko je zeleno. Po »squash« naložene veje trčijo.
- Zelen CI s ponovitvijo ni čist: `annotations_count > 0` pomeni nestabilen test ([Pregled](../../pregled.md)).
- **Združeno ni objavljeno.** Objava je ponoči; resnica je `razlicica` na [healthz/stanje](https://evklid.app/healthz/stanje); živi pregled TRENUTNO-STANJE jo prebere sam.
- Vzporedni worktreeji si delijo `git stash`: ne uporabljaj ga. Nov vsebnik potrebuje `npm ci`; stari worktreeji in `/tmp` izginejo.

## Baza, objava in vmesnik

- Baza se ohrani med objavami: vsaka sprememba sheme potrebuje selitev v `server/db.js`.
- iPad je dolgo kazal star 3D zaradi predpomnilnika knjižnice (#1206); sprememba knjižnice potrebuje novo ime ali različico.
- Sprememba barv v `server/vsebina/textbook-print.js` znova zgradi vse PDF.
- `node scripts/slike/build-icons.js` spremeni oblike nekaterih ikon: izida ne dodaj na slepo.

## Delo z agenti

- Dve niti brez dogovora sta 1. 12. 2026 popravljali isto (#1243, #1245) in plačali isto meritev. Najprej [Koordinacija](../../koordinacija.md).
- Odgovor »Vse« na kartico z nasprotujočimi si možnostmi je nit napačno razumela kot odobritev združitve (D197). Možnosti na kartici naj se izključujejo.
- Tehnična kartica dobi odgovor »kaj to pomeni« (D141): vprašanje napiši za neprogramerja.
- Kljuke in nastavitve iz repozitorija v nitih projekta ne veljajo, v samostojnih sejah pa ([Vzdrževanje](VZDRZEVANJE.md)).

## Glej tudi

- [Zavrnjene rešitve](ZAVRNJENE-RESITVE.md)
- [Začni tukaj](ZACNI-TUKAJ.md)
- [Preizkusi](../Preizkusi.md)
