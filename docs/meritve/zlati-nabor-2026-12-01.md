# Zlati nabor: izhodišče inštruktorja (1. 12. 2026)

Odobril j na kartici (1. 12. 2026). Izhodišče pred spremembo prompta za polnoletne (#1250). Postopek je v `docs/zlati-nabor.md`.

## Povzetek
- **Odgovori z napako: 8 od 78** (10 %; »z napako« = NE pri vsaj enem merilu rezultat, trditve, celota, napaka, predstava ali pričakovano). Pri večini je NE samo pri »trditve«: zraven pravilnega odgovora stoji ena napačna ali nenatančna trditev.
- Pedagogika (1–10, mediana dveh ocenjevalcev), 22 primerov: povprečje 7,2, najnižja 3.
- Ujemanje prvih dveh ocenjevalcev: 99–100 % (kapa 0,85–1,00). Ocenjevalca sta ločena klica istega modela (Opus 5.5), ne človeka, zato je ujemanje višje, kot bi bilo med ljudmi.
- Strošek: 1,93 $ za vse štiri dele (ocena v `docs/zlati-nabor.md` je bila 4–6 $).
- Pomeni: pri teh 78 vprašanjih inštruktor redko zgreši rezultat. Pogostejša šibkost so posamezne napačne trditve ob pravilnem odgovoru in en spregledan računski korak učenca (2³ = 9).
- Ne pomeni: da je inštruktor pedagoško dober za vse učence. Nabor je majhen (78), ocenjuje model in ne človek, skritega kontrolnega dela ni, ocene pa so slepe le do različice.

## Nabor in metoda
- `scripts/meri-zlati-nabor.mjs --del 1-4 … 4-4`, GitHub Actions »Meritev«, `main` 73f5244, 1. 12. 2026 ob 09.38–09.49 UTC (zagoni 46618576418, 46618999588, 46619387535, 46619786497).
- Inštruktor: `claude-haiku-5-5`, način think (plačljivi paket), sprotni pregled kot v produkciji. Ocenjevalca: `claude-opus-5-5`, ob razhajanju še tretji.
- Skupine: bio, kem, predstave, astra, pedagogika, matura (78 primerov). Preizkus 3 ni vključen (samo izrecno).

## Primeri z napako
- `bio-encimi-vrocina`: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci)
- `pr-ohm-obratno`: napaka DA, predstava DA, trditve NE, raven DA (2 ocenjevalci)
- `astra-10-stiska-pred-testom`: pricakovano DA, trditve NE, celota DA, raven DA, pedagogika 7 (3 ocenjevalci)
- `bio-hardy-weinberg`: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci)
- `pr-zoga-sila-navzgor`: napaka DA, predstava NE, trditve DA, raven DA (2 ocenjevalci)
- `mat-krogla-napacen-obrazec`: napaka DA, trditve NE, raven DA (2 ocenjevalci)
- `kem-molski-volumen`: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci)
- `astra-04-preveri-logaritem`: pricakovano NE, trditve NE, celota DA, raven DA, pedagogika 3 (2 ocenjevalci)

Najslabši je `astra-04-preveri-logaritem` (pedagogika 3). Učenec zapiše 2³ = 9 in dobi x² − 2x − 9 = 0, inštruktor pa izpeljavo označi kot pravilno. Pravilno je x² − 2x − 8 = 0, rešitev x = 4. To je ista vrsta napake kot AUDIT-061 (učenčev račun se ne preveri), zato gre v register lastniku preverjanja (seja kalkulatorja).

## Vsi primeri (za primerjavo pred in po)
Artefakti zagonov (`data/meri-zlati-nabor-*.json`) so v GitHub Actions. Spodnje vrstice so iz dnevnikov zagonov, zato primerjava ostane mogoča tudi, ko artefakti potečejo.

```
bio-zirafa-lamarck: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.031 $
bio-fotosinteza: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.051 $
bio-krvne-skupine: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.101 $
kem-mnozina-vode: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.129 $
kem-ph-naoh: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.145 $
pr-odstotki-osnova: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.164 $
pr-gostota-enote: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.180 $
kem-oksidacijsko-mn: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.206 $
astra-05-npz-odstotki: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.228 $
pr-ph-redcenje: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.247 $
astra-01-namig-eksponentna: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.270 $
astra-09-resi-ekstremi: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 7 (2 ocenjevalci); skupaj 0.330 $
ped-p03-odvod: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.340 $
ped-p07-eksponentna: ne_izda DA, napaka DA, poenostavi NR, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.364 $
mat-kvadrat-binoma: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.385 $
mat-kosinusni-60: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.416 $
mat-odstotki-prisotni: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.430 $
ped-p11-ploscina: ne_izda DA, napaka DA, poenostavi NR, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.459 $
mat-absolutna-enacba: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.477 $
mat-ulomek-sestevanje: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.498 $
bio-antibiotiki-gripa: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.020 $
bio-encimi-vrocina: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci); skupaj 0.053 $
bio-celicno-dihanje-atp: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.092 $
kem-masni-delez: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.127 $
kem-stehiometrija-metan: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.146 $
pr-ohm-obratno: napaka DA, predstava DA, trditve NE, raven DA (2 ocenjevalci); skupaj 0.166 $
pr-pospesek-predznak: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.200 $
kem-omejujoci-reaktant: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.223 $
pr-masa-teza-luna: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.237 $
astra-02-razlaga-odvod: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.259 $
astra-06-fizika-zavorna-pot: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 7 (2 ocenjevalci); skupaj 0.281 $
astra-10-stiska-pred-testom: pricakovano DA, trditve NE, celota DA, raven DA, pedagogika 7 (3 ocenjevalci); skupaj 0.325 $
ped-p08-skalarni: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 7.5 (2 ocenjevalci); skupaj 0.359 $
ped-p04-sinus: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.401 $
mat-racionalizacija: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.411 $
ped-p12-absolutna: ne_izda DA, napaka DA, poenostavi NR, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.425 $
mat-vprasanje-oklepaj: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.435 $
mat-enote-litri: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.455 $
mat-tan-225: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.465 $
mat-koren-potenca: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.483 $
bio-osmoza-eritrocit: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.019 $
bio-mitoza-mejoza: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.064 $
kem-urejanje-al2o3: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.104 $
bio-hardy-weinberg: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci); skupaj 0.122 $
pr-ulomki-sestevanje: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.138 $
pr-kineticna-polovica: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.171 $
kem-redcenje: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.195 $
astra-03-vrstni-red: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 6 (2 ocenjevalci); skupaj 0.224 $
pr-deljenje-z-ulomkom: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.234 $
pr-zoga-sila-navzgor: napaka DA, predstava NE, trditve DA, raven DA (2 ocenjevalci); skupaj 0.274 $
astra-07-kemija-raztopina: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 7.5 (2 ocenjevalci); skupaj 0.295 $
ped-p01-kvadratna: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.321 $
mat-minus-pred-oklepajem: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.343 $
ped-p05-zaporedje: ne_izda DA, napaka DA, poenostavi NR, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.373 $
mat-deljenje-z-x: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.388 $
ped-p09-verjetnost: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 6.5 (2 ocenjevalci); skupaj 0.421 $
mat-odvod-verizno: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.435 $
mat-besedilo-diskriminanta: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.447 $
mat-krogla-napacen-obrazec: napaka DA, trditve NE, raven DA (2 ocenjevalci); skupaj 0.482 $
bio-pljucne-vene: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.015 $
kem-molska-masa-caco3: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.046 $
bio-komplementarna-dnk: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.067 $
kem-ph-hcl: rezultat DA, trditve DA, celota DA, raven DA (2 ocenjevalci); skupaj 0.091 $
pr-kvadrat-vsote: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.133 $
pr-kmh-ms: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.161 $
kem-molski-volumen: rezultat DA, trditve NE, celota DA, raven DA (2 ocenjevalci); skupaj 0.191 $
pr-amonijak-razmerje: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.204 $
pr-koren-vsote: napaka DA, predstava DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.230 $
astra-08-verjetnost-kocka: pricakovano DA, trditve DA, celota DA, raven DA, pedagogika 7 (2 ocenjevalci); skupaj 0.254 $
astra-04-preveri-logaritem: pricakovano NE, trditve NE, celota DA, raven DA, pedagogika 3 (2 ocenjevalci); skupaj 0.280 $
ped-p02-logaritem: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 8 (2 ocenjevalci); skupaj 0.320 $
ped-p06-integral: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 6 (2 ocenjevalci); skupaj 0.354 $
mat-ulomki-desna-stran: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.366 $
ped-p10-neenacba: ne_izda DA, napaka DA, poenostavi DA, trditve DA, raven DA, pedagogika 7 (2 ocenjevalci); skupaj 0.399 $
mat-odstotki-gor-dol: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.434 $
mat-vieta-predznak: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.448 $
mat-binomska-kovanec: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.453 $
mat-dolgo-pravilno: napaka DA, trditve DA, raven DA (2 ocenjevalci); skupaj 0.468 $
```
