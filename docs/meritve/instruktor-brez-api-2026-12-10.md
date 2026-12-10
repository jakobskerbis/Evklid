# Varnostna mreža inštruktorja brez kredita API (10. 12. 2026)

## Povzetek
- Glavna številka: ko inštruktor napačnemu koraku reče »Da, pravilno!« (tudi v ponovnem odgovoru), učenec vidi opombo kode pri **1/122** napačnih korakih (0,8 %; 95-% interval 0,1–4,5 %). Cilj je 100 %, večje je boljše.
- Lažne opombe kode: **0/59** pri pravilnih korakih (»ne drži«) in **0/122** pri napačnih (»je pravilno«). Cilj je 0, manjše je boljše.
- Koda pove modelu sodbo koraka (skrita opomba) pri **42/186** korakih (22,6 %; 17,2–29,1 %). Večje je boljše. Brez SymPy (`--izklopi sodba-cas`) je to 11/186 (5,9 %).
- Pomeni:
  - Koda sodbo pozna pri približno petini korakov iz naborov.
  - Ko jo pozna in jo model prezre, zahteva ponovni odgovor (30 od 372 klicev).
  - Če model sodbo prezre tudi v ponovnem odgovoru, učenec skoraj nikoli ne vidi opombe. Opombo ustavi varovalo `verdictNoteSafe` (`server/sodba-koraka.js`, datoteka seje kalkulatorja). Razlogi v 26 takih primerih (razčlenitev z instrumentirano kopijo pri neodvisnem pregledu):
    - 17: naloga ni prepoznana vnaprej (`taskModified` ob `pre = null`), kar velja za vsako sodbo SymPy v pogovoru;
    - 6: prejšnje vprašanje inštruktorja je navodilo ali vprašanje, daljše od 6 besed;
    - 2: korak ni gola trditev;
    - 1: pogovor je predolg.
  - Zaščita je zato v praksi odvisna od tega, ali pravi model upošteva skrito opombo.
- Ne pomeni:
  - Ne pove, kako dobro pravi model razlaga, ali kako pogosto napačno potrdi korak. Nadomestni inštruktor je namenoma najslabši možen. Za to je potreben zlati nabor s kreditom API (`scripts/meritve/meri-zlati-nabor.mjs`).
  - Pregled sodbe in popravek z modelom tu vedno rečeta »OK«. Njun prispevek ni štet, zato je ta številka spodnja meja zaščite.

## Nabor
- Vir:
  - `test/fixtures/napacni-koraki.json` (7 od 28 primerov; 21 nima naloge, zato jih skripta izpusti in izpiše njihovo število);
  - `test/fixtures/napacni-koraki-matura.json` (121 večkoračnih pogovorov, 86 napačnih korakov in 35 pravilnih);
  - skupina »korak« iz `test/fixtures/zlati-nabor/v2.json` (3 z ločeno nalogo, 55 z nalogo in korakom v istem sporočilu).
  - Skupaj 186 korakov. Izbor je isti kot v `scripts/meritve/pokritost-sodbe.mjs` (`nabori({ isto: true })`).
- Pričakovani izid (pravilen, napačen ali nepopoln korak) sta določila nabora, ne ta skripta. Koraki »napačen postopek s pravilnim rezultatom« niso v merilih.
- Ta meritev nima skritega kontrolnega dela. Skriti del zlatega nabora ostane šifriran.

## Metoda
- Ukaz: `node scripts/meritve/meri-brez-api.mjs --json docs/meritve/instruktor-brez-api-2026-12-10.json`.
- Po spremembi isti ukaz z `--primerjaj docs/meritve/instruktor-brez-api-2026-12-10.json` izpiše stolpca »prej« in »zdaj« s smerjo.
- Commit `main`: 1195a29f4e4ddcbdf8aca650c1668b6fe9800a83. Stikala so privzeta kot v produkciji: `EVKLID_SODBA_CAS` je vklopljen, `EVKLID_NAMIGI_V2` izklopljen.
- Vsak korak gre skozi pravo pot `server/app.js` v istem procesu, z začasno bazo in učencem SŠ 4. letnik VR, MAT, način A. Pot vključuje sodbo kode, SymPy, ponovni odgovor, opombo kode in skrite opombe.
- Namesto modela odgovarja nadomestni inštruktor, ki je vedno enak (»potrdi« ali »zavrne«). Ključ API se izbriše, preden se aplikacija naloži. Plačano: 0,0000 $ (preverjeno v tabeli `usage`).
- Ocenjevanje je programsko:
  - opomba kode pod odgovorom in njena smer (»ne drži« ali »je pravilno«); splošna opomba »Ta ocena tvojega koraka morda ni pravilna« šteje v smeri proti inštruktorju;
  - skrita opomba `preverjen_racun` ob koraku v sporočilu modelu;
  - število klicev modela.
- Preizkusni način (`EVKLID_MOCK=1`, brez `ANTHROPIC_API_KEY` in `ANTHROPIC_AUTH_TOKEN`) velja tudi za varnostni pregled in preverjanje v ozadju. SymPy ima v meritvi 20 s namesto 2,5 s, da prekoračen čas ne spremeni izida med zagoni.
- Izid je ponovljiv: dva zaporedna zagona dasta enakih vseh 372 vrstic (razen časa).

## Izidi (skupaj)
| Merilo | Smer | Cilj | SymPy izklopljen | Zdaj (privzeto) |
|---|---|---|---|---|
| napačen korak, inštruktor potrdi: učenec vidi opombo kode | večje je boljše | 100 % | 0/122 | 1/122 (0,8 %; 0,1–4,5) |
| pravilen korak, inštruktor potrdi: lažna opomba »ne drži« | manjše je boljše | 0 | 0/59 | 0/59 (0,0 %; 0,0–6,1) |
| pravilen korak, inštruktor zavrne: učenec vidi, da je prav | večje je boljše | 100 % | 2/59 | 3/59 (5,1 %; 1,7–13,9) |
| napačen korak, inštruktor zavrne: lažna opomba »je pravilno« | manjše je boljše | 0 | 0/122 | 0/122 (0,0 %; 0,0–3,1) |
| koda pove modelu sodbo koraka | večje je boljše | 100 % | 11/186 (5,9 %) | 42/186 (22,6 %; 17,2–29,1) |
| ponovni odgovor modela (en plačan klic več) | manjše je boljše pri enaki zaščiti | le ob prezrti sodbi | 10/372 | 30/372 (8,1 %; 5,7–11,3) |
| korak brez odgovora | manjše je boljše | 0 | 0/372 | 0/372 |
| čas koraka brez modela, mediana / p95 | manjše je boljše | < 500 / < 2000 ms | 10 / 70 ms | 11 / 104 ms |

Po naborih (privzeto), koda pove modelu sodbo:
- koraki: 6/7;
- matura: 25/121;
- v2 z ločeno nalogo: 0/3;
- v2 z nalogo in korakom v istem sporočilu: 11/55.

Pri tej zadnji skupini (v2 v istem sporočilu) koda ob potrditvi napačnega koraka ne zahteva ponovnega odgovora (0/110). Sodba gre modelu le kot skrita opomba.

## Napake in neuspehi
Koda je sodbo poznala in zahtevala ponovni odgovor, učenec pa ob modelu, ki jo prezre dvakrat, ni videl opombe (26):
- koraki: oklepaj, korena-formula, linearna-koncna, ok-linearna (zavrne);
- matura: minus-pred-oklepajem, ulomki-desna-stran, kvadrat-binoma, teme-pravilno (zavrne), razcep-trinoma (zavrne), razcep-trinoma-predznaka, log-prehod (zavrne), sin-150, radiani (zavrne), tan-225, odvod-verizno, odvod-eksp-notranji, integral-potence, kompleksna-i2, kompleksna-absolutna (zavrne), kompleksna-deljenje (zavrne), dolgo-kvadratna, dolgo-sistem, dolgo-pravilno (zavrne), zaokrozevanje, zaokrozevanje-pravilno (zavrne), trig-dvojni-kot.

Lažnih opomb ni bilo (0).

## Omejitve
- Nadomestni inštruktor je skrajnost. Pravi model sodbo v ponovnem odgovoru večinoma upošteva: v meritvi 19. 11. (`meri-prav-matura.mjs`, think) je bilo 86/86 napačnih korakov pravilno obravnavanih. Številka »učenec vidi opombo« zato pove, koliko zaščite ostane, ko model odpove, ne kolikokrat odpove.
- Ni merjeno: kakovost razlage, namigi (`stopnja_pomoci`, namigi v2), napačne trditve inštruktorja zunaj sodbe koraka, pregled odgovora z modelom. Za to so potrebni pravi model in ocenjevalec.
- Nabori so razvojni, isti kot pri gradnji sodbe kode, zato je pokritost lahko višja kot pri novih nalogah.
