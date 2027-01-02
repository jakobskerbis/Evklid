# Prevod Evklida v angleščino

Naročilo j, 30. 12. 2026 (`docs/wiki/odlocitve/ADR-000164.md`): vse, kar vidi učenec, naj bo tudi v angleščini. Nit
»Prevedi cel Evklid v angleščino«. Slovenščina je edini vir; angleščina iz nje nastane in slovenski prikaz ostane, kot je bil.
Angleščina je britanska, decimalno ločilo je pika.

## Kdo dobi angleško vsebino

- Vmesnik v angleščini → lekcije, naloge, simulacije in sporočila v angleščini. Nemščina, hrvaščina, italijanščina in
  madžarščina imajo preveden vmesnik, učna vsebina pa ostane slovenska (`contentLanguage` v `public/i18n/languages.js`).
- Vrstni red pri klicih API: `?lang=`, glava `X-Evklid-Jezik`, nastavitev učenca, slovenščina. Javne strani: `?l=en`, sicer
  jezik brskalnika.
- Kar še ni prevedeno, se pokaže v slovenščini. Nič ne pade in nič ne izgine.

## Deli

| Kaj | Kje je prevod | Kako zaživi | Orodje |
|---|---|---|---|
| vmesnik | `public/i18n/ui/en.json` | `t("ključ")` | ročno, vseh 6 živih jezikov |
| lekcije, listi s formulami, gradiva | `content/prevodi/en/<lessons, formulas, gradiva>/…md` | strežnik izbere datoteko (`server/vsebina/prevod-prikaza.js`) | `scripts/prevodi/lekcije.mjs` |
| besedila v kodi: naloge, simulacije, laboratorij, 3D, igre | `server/prevodi/en/koda/<pot>.json` | modul se ob strežbi prevede (`server/prevodi/pretvornik.js`, `moduli.js`; v brskalniku `X.js?l=en`) | `scripts/prevodi/koda.mjs` |
| slike in skice lekcij, podatki 3D (organi, atlas, viri) | `server/prevodi/en/koda/public/<pot>.html.json`, `….json.json` | datoteka se ob strežbi prevede (`server/prevodi/html.js`; v brskalniku `X.html?l=en`, `X.json?l=en`, naslov da `public/i18n-podatki.js`); tisk: `server/vsebina/skice.js` | `scripts/prevodi/skice.mjs` (slike) |
| imena predmetov, sklopov, tem, fakultet | `server/vsebina/imena-tem/en.json`, `en-faks.json` | `imeEn()` v `server/prevodi/imena.js` | `scripts/prevodi/imena.mjs` |
| sporočila strežnika, e-pošta | `server/prevodi/en/sporocila.json`, `posta.json` | na izhodu odgovora JSON (`server/prevodi/sporocila.js`) | ročno |
| javne strani | `server/prevodi/en/strani.json` | `server/jedro/strani-en.js` | `scripts/prevodi/strani.mjs` |

Kratke slovenske besede v formulah (indeksi `\text{tr}`, `\text{izk}`) prevede `server/vsebina/besede-formul.js`.
Imena spojin in izotopov, ki jih generator sestavi iz kosov (`heks` + `an`, `cezija-137`), prevede `server/prevodi/imena-spojin.js`.

## Pravilnost

- Lekcija: prevajalec dobi samo besedilo, formule in risbe so oznake `⟦k⟧`. Orodje zavrne prevod, v katerem manjka formula,
  število ali vrstica. Skladnja lekcije (`**Podatki:**`, naslovi razdelkov) ostane v datoteki slovenska in se prevede ob prikazu.
- Naloga: o pravilnosti vedno odloči slovenska naloga istega semena. Če se angleška razlikuje v številih ali odgovoru, učenec
  dobi slovensko, strežnik pa to zapiše v dnevnik. `node scripts/prevodi/koda.mjs preveri 20` primerja vse generatorje.
- Naloga ni nikoli mešana: če v angleškem besedilu ostane slovenska beseda, učenec dobi celo nalogo v slovenščini.
  `node scripts/prevodi/mesane-naloge.mjs` izpiše take naloge z razlogom in sumljive besede; cilj je nič.
- Beseda z dvema pomenoma v istem modulu: ključ s sosedo iz seznama ali druge veje pogoja (`"pet|sob": "Fri"`, `"Ne|Da": "No"`).
  Beseda, ki pomeni drugo v drugem modulu, sodi v slovar svojega modula; skupne kratke besede so v `server/prevodi/en/besede.json`.
- Angleški odgovor ima decimalno piko (`32.480`), vejice tisočic (`1,234.5`) veljajo; decimalna vejica velja tudi. Zapis uredi
  `preveriOdgovor` (`public/enote-izbira.js`), preden odgovor dobi `check.js`.
- Prevod odgovora JSON gre samo v polja s seznama `server/prevodi/polja.js`. Besedilo uporabnika (ime profila, naslov
  pogovora, zapiski), izvoz podatkov in soglasja se ne prevajajo.
- Pogoji, zasebnost, garancija in soglasja: velja slovensko besedilo, prevod je v pomoč. V bazo se shrani slovensko,
  tako ga vrne API in tako stoji v potrdilu o nakupu (angleški prevod je pod njim, z oznako).

## Pomnilnik in zagon

Angleški generatorji nalog (~20 MB kopice) se naložijo šele ob prvi zahtevi angleškega učenca (`server/practice/naloge-en-leno.js`). Po
zagonu ločen proces samo pripravi prevedeno kodo na disku (`/tmp/evklid-prevod-<uid>`), da prvo nalaganje traja ~0,5 s.

## Ko spremeniš slovensko besedilo

1. **Lekcija:** angleška datoteka nosi v glavi odtis izvirnika (`izvirnik:`). `node scripts/prevodi/lekcije.mjs stanje` izpiše
   manjkajoče in zastarele. Zastarel prevod se pokaže naprej, zato ga posodobi v istem PR.
   `izloci <izvor.md> <izhod.txt>`, prevedi vrstice `št|besedilo`, `sestavi <izvor.md> <prevod.txt>`.
2. **Koda (naloge, simulacije):** `node scripts/prevodi/koda.mjs stanje`, nato `izloci` in `sestavi`. Nov niz brez prevoda se
   pokaže slovensko.
   Koda, ki **bere** besedilo z zaslona (vodeni in maturitetni poskusi, poudarki v dnevniku), primerja s
   `kotNaZaslonu("…")` (`public/sim/kot-na-zaslonu.js`) ali z regularnim izrazom; oba imata v slovarju svoj angleški par
   (ključ izraza se začne z `/`). Enako zapiši kratice, ki so v slovenščini ena črka: strani neba `kotNaZaslonu("S V J Z")`.
   Preverja `test/jezik/koda-bere-zaslon.test.js`.
3. **Slika ali skica lekcije:** `node scripts/prevodi/skice.mjs stanje`, `sestavi <paket> <datoteka>`, nato `tisk`; opisi
   v `organi-3d/*.json`, `viri.json` in `atlas-imena.json`: dopolni slovar ob njih. Preverja `test/jezik/podatki-en.test.js`.
4. **Sporočilo strežnika:** dodaj vrstico v `sporocila.json`; `⟨1⟩` je mesto za vrednost. Če ni v polju
   `error`, dodaj polje v `server/prevodi/polja.js`.
5. **Javna stran:** `node scripts/prevodi/strani.mjs` pokaže, kaj manjka; test `test/jezik/strani-en.test.js` pade, če manjka.
6. **Naša pola** (`content/exam-papers`): `node scripts/prevodi/pole.mjs stanje`, nato `izloci <id> <izhod.txt>`, prevedi, `sestavi <id>
   <prevod.txt>`. Če manjka eno samo besedilo, dobi učenec celo polo v slovenščini. Preverja `test/izpiti/pole-en.test.js`.
7. **Ime teme ali predmeta:** `node scripts/prevodi/imena.mjs stanje`.

Pravila za prevajalca: `scripts/prevodi/NAVODILA.md` (lekcije) in `scripts/prevodi/NAVODILA-KODA.md` (koda). Prevaja in pregleda
Opus ali Fable; plačanih klicev API ni.

## Kaj je še slovensko

- posamezna besedila v kodi, ki jih našteje `koda.mjs stanje` (večinoma oznake, ne besedilo za učenca),
- ustni izpit z AI (`ustno.js`), deljeni kvizi in naloge pilota, opisi redkejših delov v 3D atlasu (raven 3 v `public/3d/atlas-imena.json`; angleški učenec vidi ime brez opisa),
- izpitne pole RIC, naslovi slovenskih in hrvaških del pod »Referenčni material« (opisi so angleški), imena izdelkov v Stripu, predračun, skrbniški zasloni.
