# Objava Evklida na spletu (Render)

Aplikacija je pripravljena za Render. Datoteka `render.yaml` vse nastavi sama: strežnik v Frankfurtu, Node 22 in trajni disk za bazo učencev (podatki ostanejo ob vsaki posodobitvi).

Strošek: paket Starter ≈ 7 $/mesec + disk 1 GB ≈ 0,25 $/mesec. Brezplačni paket ne pride v poštev, ker nima trajnega diska (baza bi se izbrisala ob vsakem zagonu).

## Koraki (približno 10 minut)

1. Prijavi se na <https://render.com> z GitHub računom.
2. Klikni **New → Blueprint** in izberi repozitorij `jakobskerbis/evklid`.
3. Render prebere `render.yaml` in prosi za vrednosti, ki jih ne sme poznati nihče drug. Vpiši jih tam (nikoli v klepet):
   - `ANTHROPIC_API_KEY` – iz <https://console.anthropic.com> → API Keys.
   - `EVKLID_PASSWORD` – začasno skupno geslo, samo brez računov (z `EVKLID_ACCOUNTS=1` ne velja; `EVKLID_GATE=1` ga obdrži).
   - `EVKLID_BASE_URL` – javni naslov aplikacije (`https://evklid.app`; dokler domena ni povezana, naslov storitve, npr. `https://evklid.onrender.com`). Brez njega strežnik v produkciji v povezave v e-pošti in plačilih vpiše `https://evklid.app` (nikoli glave zahteve, SRV-001) in ob zagonu opozori.
   - `EVKLID_ADMIN_EMAILS` – tvoj e-naslov.
   - `EVKLID_ZVEZEK_VSEM` – `1` (privzeto v `render.yaml`, j 9. 12. 2026): Zvezek vidijo vsi računi s potrjenim e-naslovom; `0` = velja samo seznam spodaj.
   - `EVKLID_ZVEZEK_EMAILS` – neobvezno: potrjeni e-naslovi, ki vidijo Zvezek (`server/zvezek.js`); prazno ob `EVKLID_ZVEZEK_VSEM=0` = Zvezek je izklopljen za vse.
   - `EVKLID_VAJA_PO_RAZLAGI` – `1` (v `render.yaml`, j 10. 12. 2026): gumb »Podobna naloga« po razlagi inštruktorja (`server/instruktor/vaja-po-razlagi.js`); `0` ga skrije.
   - `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`, `RESEND_API_KEY`, `RESEND_FROM` – lahko pustiš prazno; brez njih plačila niso vklopljena, e-pošta pa se le izpiše v dnevnik.
4. Klikni **Apply**. Po nekaj minutah je aplikacija na naslovu `https://evklid….onrender.com`.
5. Vsaka sprememba, ki pride v `main`, se objavi sama ponoči med 3. in 5. uro po Ljubljani, `[nujno]` takoj (docs/posodobitve.md).

## Pred javno objavo (obvezno)

- **Uporaba brez registracije** je odstranjena (2026-10-29), nastavitev `EVKLID_GUEST` ni več potrebna.

## Po prvem zagonu

- **Potrditev e-naslova brez e-pošte:** dokler `RESEND_API_KEY` ni nastavljen, Evklid ne pošilja e-pošte, povezava za potrditev pa se zaradi varnosti pokaže samo na računalniku, kjer teče strežnik. Registriraj se na spletnem naslovu, nato v Render → evklid → **Shell** poženi `node scripts/potrdi-racun.js tvoj@naslov.si` in osveži stran. Naslov iz `EVKLID_ADMIN_EMAILS` je po potrditvi skrbniški.
- **Node:** `NODE_VERSION` mora biti vsaj 22.16 (`DatabaseSync.isTransaction`, varne transakcije; `package.json` engines je en vir resnice). `render.yaml` nastavi `22`, kar na Renderju pomeni zadnjo različico 22.x. Strežnik ob zagonu različico preveri in se pri starejši ustavi z jasnim sporočilom.

- **Stripe webhook:** v Stripe → Developers → Webhooks dodaj `https://<tvoj-naslov>/api/stripe/webhook`, nato skopiraj `whsec_…` v Render → Environment → `STRIPE_WEBHOOK_SECRET`.
- **Lastna domena (npr. evklid.si):** Render → Settings → Custom Domains; pri registrarju dodaj CNAME, ki ga pokaže Render. Nato posodobi `EVKLID_BASE_URL`.
- **Razlage in učbenik:** enkrat poženi generiranje (v Render → Shell):
  `node scripts/vsebina/generate-explanations.js --yes` in `node scripts/vsebina/generate-lessons.js --yes --model claude-sonnet-5-5`.

## PDF učbenika (izdelan vnaprej)

PDF razreda, poglavja in celega predmeta se ne izdela več na telefonu. Ob vsaki spremembi lekcij ga izdela GitHub (Actions → **PDF učbenika**, `.github/workflows/ucbenik-pdf.yml`, brezplačno), vsakega samodejno pregleda (število lekcij, prazne strani, formule, pisave, kazalo, noga, prelomi strani, velikost) in objavi kot datoteke izdaje [`ucbenik-pdf`](https://github.com/jakobskerbis/evklid/releases/tag/ucbenik-pdf) (ne v zgodovini gita). Strežnik jih 20 s po zagonu in nato vsake pol ure (prve 3 ure vsakih 5 minut, dokler nima vseh) prenese v `/var/data/ucbenik-pdf` in streže na `/ucbenik-pdf/<pot>`; telefon datoteko samo prenese.

- Nastaviti ni treba ničesar, tudi nobene skrivnosti. Poraba diska: ~100 MB (meja `EVKLID_PDF_MB`, privzeto 300; bazi in kopijam vedno ostane vsaj 250 MB, sicer se PDF-ji ne prenesejo).
- **Pristnost:** delovni tok kazalo (`kazalo.json`, v njem SHA-256 vsakega PDF-ja) opremi s potrdilom o izvoru (GitHub artifact attestation, `kazalo.potrdilo.json`). Strežnik sprejme kazalo samo, če potrdilo dokazuje, da ga je izdal delovni tok `ucbenik-pdf.yml` tega repozitorija na veji `main` (`server/vsebina/pdf-potrdilo.js`), in vsak preneseni PDF primerja s SHA-256 iz kazala. Zamenjane datoteke izdaje brez takega potrdila strežnik zavrne in ostane pri prejšnjih oziroma pri tisku v brskalniku. Sigstorjeva overitelja sta pripeta v kodi (veljavna do 2031); če ju Sigstore zamenja prej, `pdfUcbenika.napaka` pokaže »potrdilo o izvoru …« in PDF-ji gredo na rezervo, dokler se potrdili v `server/vsebina/pdf-potrdilo.js` ne posodobita.
- Če PDF-ja še ni, je starejši od lekcij ali ni prestal pregleda, gumb sam odpre prejšnjo pot (tisk v brskalniku, »Pripravljam učbenik …«). Enako velja za posamezno lekcijo, list formul, celo matematiko OŠ/SŠ (preveč lekcij za en PDF) in fakultetne učbenike.
- Stanje: `https://evklid.app/healthz/stanje` → `pdfUcbenika` (`datotek`, `veljavnih`, `predvidenih`, `napaka`). Po združitvi sprememb lekcij GitHub izdela nove PDF-je v ~15 minutah; strežnik med tem obdrži prejšnje, ki še ustrezajo njegovim lekcijam.
- Ročno: Actions → PDF učbenika → **Run workflow** (polje »samo« za posamezne, npr. `MAT-OS-8`). Lokalno: `node scripts/vsebina/ucbenik-pdf.cjs --out /tmp/pdf --samo MAT-OS-8` (potrebuje Playwright, `pdftoppm` in `qpdf`).
- Izklop: `EVKLID_PDF=0` (vse gre spet prek tiska v brskalniku). Drug vir: `EVKLID_PDF_URL` (in `EVKLID_PDF_REF`, če potrdila izdaja druga veja), druga mapa: `EVKLID_PDF_DIR`.
- Besedilo lekcij je brezplačno in javno (repozitorij je javen, `/ucbenik` je brez prijave), zato so datoteke izdaje javne. Strežnik jih vseeno streže sam, za istim skupnim geslom kot `/ucbenik`, kadar je vklopljeno.

## Omejitve stroškov AI (že nastavljene)

- `EVKLID_STUDENT_MONTHLY_USD=1.5` – največ 1,5 $ na učenca na mesec (nastavitev v `render.yaml`; brez nje velja 3 $ iz kode). Naročnika ta meja
  ne ustavi: nad zajamčenim delom paketa odgovarja hitrejši model, trda meja je v `server/poraba/meje-ai.js` ([marža](marza-in-sp.md) §0).
- `EVKLID_FREE_DAILY_QUESTIONS=10` – brezplačni paket: 10 vprašanj na dan.
- `EVKLID_FREE_POOL_USD=10` – brezplačni paket: vsi brezplačni učenci skupaj porabijo največ 10 $ (≈ 8,7 €) na mesec, nato do 1. v mesecu samo Vadnica in lekcije.
- `EVKLID_FREE_STUDENT_USD=0.2` – brezplačni paket: največ 0,2 $ na brezplačnega učenca na mesec.
- `EVKLID_UNVERIFIED_DAY_USD=0.2` – vsi računi z nepotrjenim e-naslovom (in gostje) skupaj: največ 0,2 $ na dan (≈ 400 vprašanj s Haikujem), znotraj mesečne meje brezplačnih; nato do polnoči samo Vadnica in lekcije (»potrdi e-naslov«).
- `EVKLID_MONTHLY_BUDGET_USD=200` (`render.yaml`) – opozorilo v dnevniku pri 80 % porabe.
- Ciljna meritev natančnosti po spremembi lekcij ali prompta **ne teče več na strežniku** (16. 11. 2026: strežnik in meritev
  skupaj sta presegla 512 MB paketa Starter in Render je strežnik ponovno zagnal). Teče v GitHubu ob vsaki združitvi v main,
  ki spremeni lekcije ali prompt: `.github/workflows/meritev-po-objavi.yml` (koda `scripts/meritve/meritev-po-objavi.mjs`,
  `server/pilot/meritev-po-objavi.js`). Največ 1 $ na zagon, 15 $ na teden (ISO, UTC; šteje le samodejne meritve v GitHubu, ročne meritve na Renderju ali
  računalniku ne), en zagon na commit; brez sprememb ni zagona. Enkrat na teden tek brez sprememb ohrani stanje
  (0 $), da GitHub predpomnilnika ne izbriše.
  Uspešen zagon ni nujno meritev: »ni izmerjeno« pomeni, da ni bil ocenjen noben odgovor (npr. na računu AI ni dobroimetja).
  Take lekcije ostanejo v povzetku na seznamu »Čaka na meritev« (AUDIT-382). Same se ne izmerijo; Actions > Meritev po
  objavi > Run workflow z izbiro »cakajoce« izmeri do 4 naenkrat v istih mejah stroška (vsak tak zagon odobri j).
  Potrebuje skrivnost `ANTHROPIC_API_KEY` v GitHubu (Settings > Secrets and variables > Actions). Izid: Actions > Meritev po
  objavi > zagon (povzetek in artefakt z dnevnikom). Spremenljivko `EVKLID_MERITEV_PO_OBJAVI` v Render → Environment lahko izbrišeš;
  strežnik je ne bere več. `/api/admin/meritev-po-objavi` kaže le še staro zgodovino s strežnika.

Vse lahko spremeniš v Render → Environment.

**Šifriranje podatkov:** nastavi tudi `EVKLID_DATA_KEY` (navodila v [varnost-podatkov.md](varnost-podatkov.md)).

## Glas za ustno spraševanje (storitev evklid-glas)

Evklid bere vprašanja ustnega spraševanja na glas z odprtim slovenskim glasom Piper (glas »artur«, CC BY 4.0), ker
glas naprave slovenščino pozna skoraj samo v Edgu. Glas ustvari ločena zasebna storitev `evklid-glas` iz
`render.yaml` (Python, `glas/streznik.py`, Starter ≈ 7 $ na mesec; j 19. 11. 2026). Nastane ob sinhronizaciji
Blueprinta (Render → Blueprints → evklid → **Manual Sync**, če se ne pojavi sama). Glavni strežnik jo najde prek
`EVKLID_GLAS_URL` (`fromService`, ime:vrata). Brez nje Evklid uporabi glas naprave kot prej. Sinhronizacija
Blueprinta, ki doda spremenljivko, lahko glavni strežnik takoj znova objavi, zato jo zaženi v nočnem oknu objav
(03:00–05:00, scripts/render-objava.js). Preverjanje:
v Render Shell glavnega strežnika `curl -s http://$EVKLID_GLAS_URL/healthz` vrne `ok`.

## Vrnitev na starejšo objavo (Rollback)

- **Tabla iz kosov (korak 9 neskončne table):** ko je objavljena (nove neskončne table so takoj v kosih, stare se pretvorijo ob prvem zapisu), se strežnika ne vrača na objavo pred njo. Napako popravi nova objava (naprej), ne vrnitev. Starejši strežnik kosov ne pozna: v vrstici strani (`zvezek_strani`) vidi le glavo s praznimi seznami, zato se tabla iz kosov pokaže prazna, kosi pa ostanejo v `zvezek_kosi`. Zapis cele strani prepiše le glavo (kosi ostanejo, a jih ne vidi). Menjava ključa na starejšem strežniku kosov v `zvezek_kosi` ne šifrira znova (po odstranitvi starega ključa bi bili neberljivi), podvoji in kopiraj strani pa kopirata le glavo (kopija je prazna). Vrnitev med objavami s korakom 9 je varna.

## Varnostna kopija

Render → Disks naredi dnevni posnetek diska samodejno (hrani se 7 dni).

Poleg tega Evklid sam naredi kopijo baze **enkrat na dan** (prvič 2 minuti po zagonu; datum je v času UTC) v `/var/data/kopije/evklid-LLLL-MM-DD.db` in hrani zadnjih 7 (`server/varnost/kopije.js`). Ko zmanjkuje prostora na disku, najprej pobriše najstarejše kopije. Taka kopija pomaga, ko je pokvarjena samo baza (napaka v posodobitvi, pomotoma izbrisani podatki), posnetek diska pa, ko odpove cel disk. Stanje: `https://evklid.app/healthz/stanje` → `kopije` (`zadnja`, `kopij`, `napaka`, `obnovaCaka`). `EVKLID_BACKUPS=0` kopije izklopi.

Vsako noč (med 4.30 in 8.00 po ljubljanskem času) strežnik sam naredi isti preizkus obnove kot `--preveri` (spodaj) na najnovejši dnevni kopiji, v ločeni niti, in preveri, ali je kopija današnja ter (če je nastavljena) tudi zunaj strežnika (`server/varnost/kopije-preveri.js`). Ob napaki zapiše vrstico `[evklid] NAPAKA: preizkus varnostne kopije ni uspel: …` in pošlje en e-mail na dan naslovom iz `EVKLID_ADMIN_EMAILS` (prek Resend); ob uspehu nič. Stanje: `/healthz/stanje` → `preverjanjeKopij` (`datum`, `ok`, `obnovaOblak`). `EVKLID_KOPIJE_PREVERI=0` preizkus izklopi.

Preizkus preveri tudi tuje ključe (`PRAGMA foreign_key_check`): napaka je kršitev v kopiji, ki je v bazi ni. Ko je nastavljena kopija zunaj strežnika, enkrat na 28 dni (in prvo noč po objavi) najnovejšo kopijo iz shrambe prenese in po kosih odšifrira v začasno mapo, jo preveri enako kot dnevno in pobriše (poskusna obnova, I-03); prej preveri, da je prostora vsaj za velikost kopije in 64 MB. Neuspela se ponovi naslednjo noč. Datum zadnje uspešne je `preverjanjeKopij.obnovaOblak`; če je starejši od 31 dni, `/healthz/alarm` javi `kopije` in Straža pade. Ročno isto: `--oblak-prenesi LLLL-MM-DD`, nato `--preveri LLLL-MM-DD-0000`.

V Render → evklid → **Shell**:

| Ukaz | Kaj naredi |
|---|---|
| `node scripts/obnovi-kopijo.js` | seznam kopij; pove tudi, če obnova čaka |
| `node scripts/obnovi-kopijo.js --zdaj` | dodatna kopija takoj (npr. pred tvegano spremembo); obstoječih ne prepiše, ročne se hranijo 3 |
| `node scripts/obnovi-kopijo.js --preveri` | **preizkus obnove** brez spreminjanja: kopija je cela, tuji ključi držijo, pogovori se dajo prebrati s sedanjim ključem, števila vrstic |
| `node scripts/obnovi-kopijo.js 2026-11-04` | pripravi obnovo iz te kopije. V naslednji uri: Manual Deploy → **Restart service**. Pozneje ne velja več. |
| `node scripts/obnovi-kopijo.js --preklici` | prekliče pripravljeno obnovo |
| `node scripts/obnovi-kopijo.js --razveljavi` | po obnovi: pripravi vrnitev na bazo izpred obnove (hrani se 14 dni), nato Restart service |

Obnova izgubi vse, kar se je zgodilo po kopiji. Pogovori v kopiji so šifrirani z `EVKLID_DATA_KEY`, zato mora ključ ostati isti (docs/varnost-podatkov.md). Kopije so na istem disku kot baza; ob odpovedi diska pomagata posnetek diska v Render → Disks in kopija zunaj Renderja (spodaj).

### Kopija zunaj Renderja (Cloudflare R2)

Če odpove cel Render (ne samo disk), pomaga kopija drugje. Strežnik najnovejšo dnevno kopijo 10 minut po zagonu in nato vsako uro, ko je nova, **zašifrira** (AES-256-GCM, ključ izpeljan iz `EVKLID_DATA_KEY`) in naloži v Cloudflare R2; kopije, starejše od 30 dni, pobriše (`server/varnost/kopije-oblak.js`). Brez `EVKLID_DATA_KEY` ne naloži ničesar. Stanje: `https://evklid.app/healthz/stanje` → `kopijeZunaj` (`zadnja`, `napaka`).

Nastavitev (enkrat):
1. Cloudflare → **R2 Object Storage** → **Create bucket**: ime `evklid-kopije`, Location **Specify jurisdiction → European Union**. Prvih 10 GB je brezplačnih; ob prvem vklopu R2 Cloudflare zahteva plačilno kartico (**Add R2 subscription**).
   V vedru še **Settings → Object lifecycle rules → Add rule**: Delete objects after **30 days** (varovalka, če nalaganje dlje ne bi delovalo).
2. R2 → **Manage API tokens** → **Create API token**: Permission **Object Read & Write**, Specify bucket **evklid-kopije**, TTL Forever. Kopiraj **Access Key ID**, **Secret Access Key** in endpoint pod **European Union (EU)** (`https://<račun>.eu.r2.cloudflarestorage.com`; ne privzetega brez `.eu`, ki vedra v EU ne najde). Ključa se prikažeta samo enkrat; endpoint je tudi v vedru pod **Settings → S3 API**.
3. Render → evklid → **Environment**: `EVKLID_KOPIJE_S3_URL` (endpoint brez `/evklid-kopije` na koncu), `EVKLID_KOPIJE_S3_BUCKET=evklid-kopije`, `EVKLID_KOPIJE_S3_KEY_ID`, `EVKLID_KOPIJE_S3_SECRET`, nato **Save, rebuild, and deploy**.
4. Preizkus v Render → **Shell**: `node scripts/obnovi-kopijo.js --oblak-zdaj` (mora pisati »Naložena kopija …«), nato `node scripts/obnovi-kopijo.js --oblak` (seznam).

Obnova od zunaj (npr. na novem strežniku z istim `EVKLID_DATA_KEY`): `node scripts/obnovi-kopijo.js --oblak-prenesi 2026-11-04` prenese, odšifrira in preveri kopijo ter jo shrani kot lokalno `2026-11-04-0000`; naprej kot zgoraj (`--preveri 2026-11-04-0000`, nato `node scripts/obnovi-kopijo.js 2026-11-04-0000` in Restart service). Brez `EVKLID_DATA_KEY` (ali starega ključa v `EVKLID_DATA_KEYS_OLD`) se kopije od zunaj ne da odpreti, zato ključ hrani tudi v upravitelju gesel.

### Vaja obnove (enkrat pred pilotom, nato enkrat na mesec)

Cel postopek obnove z izmerjenimi časi (tudi na novem strežniku): [obnova.md](obnova.md).

1. `node scripts/obnovi-kopijo.js --zdaj`, nato `node scripts/obnovi-kopijo.js --preveri`: mora pisati »OBNOVA BI USPELA«.
2. Prava vaja (ko nihče ne uporablja Evklida; kar se vpiše med vajo, se izgubi): `node scripts/obnovi-kopijo.js <datum ročne kopije iz 1. koraka>`, Restart service, preveri prijavo in profil, nato `--razveljavi` in še en Restart service.
