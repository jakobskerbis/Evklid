# Izbris računa in izvoz podatkov: kaj je preverjeno (pilot, 15. 11. 2026)

Test `test/accounts/izbris-vse.test.js` ne zaupa seznamu tabel. Vzame **vse** tabele v bazi (108 ob pisanju) in v vsako, ki ima
stolpec računa ali profila (ali kaže na tabelo z njim, npr. povzetek pogovora), vpiše vrstico tega računa, v `kv` pa
ključe računa in profilov (meja AI, plačila, pilot, števec varnostnih pregledov). Pravi podatki pridejo prek API (registracija, dva profila,
pogovor s sporočili, urnik), ostalo neposredno v bazo. Nato račun ali profil izbriše prek API in pregleda vse tabele
ter ključe `kv`. Nova tabela, ki je izbris ne pobriše ali je izvoz ne vsebuje, test podre. Podrobno o zaščiti
podatkov: [varnost-podatkov.md](varnost-podatkov.md).

## Izbris računa (`DELETE /api/account`)

Po izbrisu v nobeni tabeli ni vrstice, ki bi kazala na račun ali njegove profile ali vsebovala njihov e-naslov, ime ali
besedilo, razen spodnjih. Drug račun ostane nedotaknjen (test to preveri). Kopija mnenj na disku (`data/povratne-informacije.json`,
samo brez šifrirnega ključa) se prepiše brez podatkov računa.

Ostane brez povezave na račun (stolpci računa so `NULL`):

| Tabela | Zakaj |
|---|---|
| `billing_consents` | soglasje plačnika z e-naslovom: dokaz o soglasju ob nakupu |
| `gifts`, `podari_fund`, `referral_rewards`, `store_subscriptions` | zapis plačila za vračilo in obračun |
| `guarantees` | garancija: e-naslov samo zgoščen, 10 let (zasebnost.html §5) |
| `audit_log` | dnevnik dostopov, 1 leto |
| `answer_cache` | splošen odgovor inštruktorja brez imena učenca, deljen med učenci (uporabi se in hrani 30 dni) |
| `pilot_mnenja_prenehalo` | naključna oznaka mnenja, da skrbnik umakne objavo |
| `pilot_vabila` | porabljena koda vabila v pilot (samo zgoščena koda in čas, `parent_id` = `NULL`) do konca pilota (`EVKLID_PILOT_DO`), potem se izbriše: izbris in nova registracija ne dasta novega članstva |
| `schools`, `class_assignments` | šola in naloga v razredu drugega učitelja ostaneta, avtor postane `NULL` |
| `ai_school_use` | poraba AI, ki je šla pod mejo šole, ostane šoli (`student_id` = `NULL`) |
| `school_licences`, `school_orders` | licenca in naročilo šole ostaneta s šolo (podatki šole, ne računa) |

Ostane in še kaže na id: `ai_holds` (rezervacija klica v teku; pobriše jo konec klica ali ponovni zagon) in
`guest_invites.created_by` (povabilo ustvari skrbnik aplikacije).

Ista pot (`server/accounts/izbris.js` `eraseAccount`/`eraseProfiles`) velja še za (#747, pregled 2):
- **samodejni izbris nepotrjenega računa** (`server/varnost/zasebnost.js` `deleteStaleUnverified`): brez profilov 30 dni po
  registraciji brez veljavne seje (kot prej); s profili 30 dni brez dejavnosti (vprašanja, dogodki učenja, točke,
  odprtje profila na napravi), seja tu ne šteje;
- **prevzem nepotrjenega računa** (»Računa nisem ustvaril jaz«, novo geslo prek e-pošte, prijava z Apple): izbrišejo se
  samo profili in shranjena aktivacijska koda, račun ostane lastniku naslova.
V vseh primerih poraba ostane šteta za omrežje (`guest_spent`).

## Neaktivni računi (j 18. 11. 2026; privzeto izklopljeno)

Vklop: `EVKLID_NEAKTIVNI=1` v Render → Environment (v `render.yaml` zakomentirano; j vklopi po posvetu s pravnikom).
Koda: `server/accounts/neaktivni.js`, test `test/accounts/neaktivni.test.js`. Teče enkrat na dan po 10.00 (Ljubljana).

- **Dejavnost:** prijava (nova seja), vsak klic API s sejo (`parents.last_active_at`, enkrat na dan; tudi v izvozu),
  vprašanja, dogodki učenja, točke, rezultati vaj, iger in orodij (`skill_results`) in odprtje profila na napravi (tudi
  otrokova uporaba na računu starša).
- **12 mesecev brez dejavnosti:** eno kratko servisno e-sporočilo v slovenščini na e-naslov imetnika računa (»Evklid:
  ali še uporabljate svoj račun?«, povezava za prijavo in za izbris v zavihku Račun, datum izbrisa, noga z
  upravljavcem in opombo, da sporočilo ni oglasno). Za isto obdobje mirovanja nikoli dvakrat (`email_log`
  `neaktivni`, period = dan zadnje dejavnosti; zapis ostane 760 dni). Če pošiljanje ne uspe, nov poskus naslednji dan.
- **Mladoletni imetnik** (račun zase, mlajši od 18 let) in račun brez datuma rojstva, ki je samo »Zame« ali nima
  profilov (starost neznana), dobita isto
  obvestilo s »ti« in enak rok. Tihega izbrisa ni (vprašanje za pravnika (a)). Profili otrok nimajo e-naslova;
  sporočilo gre vedno samo imetniku računa.
- **24 mesecev brez dejavnosti** in vsaj 30 dni po poslanem obvestilu: izbris po isti poti kot `DELETE /api/account`
  (`eraseAccount`, zapis pilota). V transakciji izbrisa se mirovanje preveri znova (prijava med tekom izbris ustavi)
  in se zapiše v dnevnik dostopov (`inactive_deleted`, en zapis na račun, nato brez povezave na račun). Brez poslanega
  obvestila ni izbrisa.
- **Izvzeti:** gostje in nepotrjeni računi (svoji roki zgoraj), skrbniki, plačana ali podarjena doba (naročnina,
  koda, darilo, bonus), preostanek kredita AI, veljaven paket (`passes`) in **šolski računi v celoti** (učitelji,
  ustanovitelji šol, lastniki razredov; tudi po poteku licence): zanje velja pogodba o obdelavi s šolo (vprašanje (f)).
- **Brez Resenda** (`RESEND_API_KEY`) ne gre nobeno obvestilo in ni nobenega izbrisa.
- **Poročilo brez dejanj** (skrbnik): `GET /api/admin/neaktivni` → `{ vklopljeno, eposta, obvestilo,
  obvestiloMladoletnim, izbris, cakaRok }` (samo števila, brez e-naslovov).
- **Kopije:** izbrisan račun ostane v varnostnih kopijah do njihovega poteka (spodaj, največ 30 dni); obnova iz
  kopije ga ne vrne (seznam izbrisov, spodaj »Varnostne kopije«).
- **Stranka v Stripu** se po izbrisu računa (tudi neaktivnega) izbriše v ozadju (`DELETE /v1/customers/…`); napaka
  izbrisa računa ne ustavi, v dnevnik gresta samo koda napake in številka izbrisanega računa (brez e-naslova in id-ja
  stranke; stranko najdeš v Stripu po metapodatku `parent_id`). Plačila, vračila, spori in računi (invoices, z imenom
  in e-naslovom kupca ob izdaji, za davčno hrambo) ostanejo v Stripu, vezani na plačilo, ne na stranko, zato ročno
  vračilo po izbrisu še gre. Stranka ostane, če ima račun odprt odstop od pogodbe ali zahtevek garancije brez odločitve (vračilo še ni končano; v dnevniku je
  vrstica s številko odstopa ali zahtevka, skrbnik stranko izbriše ročno po zaključku) ali jo uporablja še drug račun.

## Izbris profila (`DELETE /api/students/:id`)

Od profila ne ostane nič, račun in drugi profil ostaneta cela. Pri računu ostanejo: poraba kredita (`ai_credit_use`),
garancija, mesečno število strani zapiskov (`zapiski_strani`; vse s `student_id` = `NULL`), dnevnik dodajanja in
brisanja profilov (`profile_changes`, omejitev zlorab) in povezava za odpiranje aplikacije (`app_links`, poteče v 1 dnevu).
Test preveri, da poraba kredita, garancija in strani zapiskov ostanejo računu in ne kažejo več na profil.

## Izvoz (`POST /api/account/export`)

Zvezek (`zvezki`, `zvezek_strani`, server/zvezek.js): obe tabeli imata `student_id … ON DELETE CASCADE`, zato ju izbris
profila in računa pobriše; izvoz ju zajame samodejno (`exportOtherTables`), šifrirano odšifrira (poteze strani kot JSON).
Koš (funkcija 4): izbrisan zvezek ali stran in njen prepis ostane 30 dni (`izbrisan`), čiščenje ob zagonu in vsakih
6 ur ga nato izbriše za vedno (najdlje 30 dni in 6 ur); v izvozu je zraven s časom `izbrisan`.
Test: `test/zvezek-streznik.test.js` in splošni `test/accounts/izbris-vse.test.js`.

Za vsako tabelo z vrsticami računa ali profila je vsaj ena njena vrednost v izvozu; e-naslov, imena profilov, besedilo
pogovora in urnik so v njem. Namenoma ni v izvozu (varnost): seje, gesla profilov, odklepi naprav, povezave za plačilo,
kode za prevzem in potrditve skrbnika. Gesla in žetoni niso v izvozu (test to preveri). Tudi zgoščena koda vabila v
pilot (`parents.pilot_invite_hash`, HMAC s strežniško skrivnostjo) namenoma ni v izvozu; čas porabe (`pilot_invite_at`)
je. Vrstica porabljene kode v `pilot_vabila` (zgoščena koda, račun, čas) se ne izvozi: vsebuje samo zgoščeno kodo, čas
porabe je že v `pilot_invite_at`; po koncu pilota se izbriše (#751, #819). Fotografije nalog iz pogovorov
niso v izvozu (hranijo se 7 dni, varnost-podatkov.md).

## Varnostne kopije

Izbrisani podatki ostanejo v kopijah, dokler kopije ne potečejo:

- dnevna kopija na disku: 7 dni;
- posnetek diska pri Renderju: 7 dni;
- šifrirana kopija v R2 (nastavljena 17. 11. 2026, vedro v EU s pravilom »izbriši po 30 dneh«): 30 dni (`EVKLID_KOPIJE_OBLAK_DNI`);
- **ročne kopije** (`obnovi-kopijo.js --zdaj`, tudi prenesene iz R2): zadnje 3, nobena pa ne starejša od 22 dni
  (22 + 7 dni posnetka diska + 1 dan do čiščenja = 30). Pobriše jih dnevna kopija, ročna kopija, zagon strežnika ali
  dnevno čiščenje po rokih hrambe (tudi z `EVKLID_BACKUPS=0`);
- **baza pred obnovo** (`<baza>.pred-obnovo-*`, za razveljavitev obnove): 14 dni (+ 7 dni posnetka diska).

**Seznam izbrisov** (`<mapa baze>/<ime>-izbrisi.json`, `server/varnost/kopije.js`, `server/accounts/izbris.js`): vsak izbris
računa ali profila (tudi samodejni) zapiše id in čas nastanka vrstice (`created_at`) ter čas izbrisa, brez e-naslova,
imena ali vsebine. Datoteka je zunaj baze, zato je obnova baze ne vrne nazaj. Ob vsakem zagonu, preden strežnik sprejme
zahteve, se izbrisi ponovijo za vrstice, ki so spet v bazi (vse poti obnove: `obnovi-kopijo.js`, `--razveljavi`, kopija
iz R2, posnetek diska). Ujemati se morata id in `created_at`, zato nov račun ali profil s ponovno uporabljenim id-jem
ostane (tudi z istim e-naslovom). Seznam gre šifriran tudi v R2 (`kopije/<ime>-izbrisi.json.enc`, v največ 1 uri po
izbrisu) in se ob zagonu ter vsako uro združi z lokalnim, da velja tudi po izgubi diska. Hrani se 45 dni (najstarejša
kopija 30 dni + rezerva); starejše zapise pobriše dnevno čiščenje po rokih hrambe (`pocistiStare`). Gostje po 30 dneh
se ne zapišejo: po obnovi jih isto dnevno čiščenje izbriše znova.

## Najdbe (zapisano 15. 11. 2026)

Popravljeno 16. 11. 2026 (j je izbral »vse v bazi«; test vsake je v oklepaju):

1. Ročne varnostne kopije so imele samo omejitev števila: zdaj se pobrišejo po 22 dneh (`server/varnost/kopije.js`
   `MANUAL_MAX_DAYS`, `pocistiStare`), tudi z `EVKLID_BACKUPS=0`; tudi baza pred obnovo se zdaj briše v dnevnem
   čiščenju, ne samo ob zagonu (`test/varnost/kopije.test.js`).
2. Knjiga porabe AI šole (`ai_school_use`) je obdržala id izbrisanega profila: sprožilec ob izbrisu profila ga nastavi
   na `NULL`, ob zagonu enkrat še za prej izbrisane (`server/db.js`; `test/accounts/izbris-vse.test.js`).
3. Ena pokvarjena vrstica je skrila ves razdelek `pilot` v izvozu: vsak del je zdaj posebej, pokvarjen seznam težav
   gre v izvoz kot besedilo (`test/pilot/pilot-naloge.test.js`).
4. Predpomnjeni odgovori (`answer_cache`) se po 30 dneh izbrišejo v dnevnem čiščenju (`server/varnost/zasebnost.js`
   `RETENTION.answerCacheDays`; `test/varnost/varnost.test.js`).
5. Dnevni števec varnostnih pregledov (`kv` `varnost_<dan>_<profil>`) se izbriše s profilom (`server/db.js`;
   `test/accounts/izbris-vse.test.js`).

Odprto:

6. `public/zasebnost.html` §5 ne omenja, da po izbrisu ostanejo (brez povezave na račun) predpomnjeni odgovori,
   nagrade za priporočilo, šola in naloge v razredu drugega učitelja. Besedilo je za drug profil; zapisano za j.
   Seznam izbrisov (45 dni, posnetek diska, šifrirana kopija v R2) in izbris stranke v Stripu §5 opisuje od 21. 11. 2026.

Zunaj baze (pregled 3; test jih ne vidi):

7. **Datoteke z mnenji na disku.** `scripts/povzetek-povratnih.js` piše `data/povratne-informacije-povzetek.md` z
   imeni in besedili mnenj; izbris ga ne prepiše. `data/povratne-informacije.json` se z nastavljenim `EVKLID_DATA_KEY`
   ne piše več; če je na disku nastal prej, ostane nešifriran. Na Renderju preveri, ali datoteki obstajata, in ju
   pobriši. Tudi samodejni čiščenji (gost po 30 dneh, nepotrjen račun) kopije mnenj ne prepišeta.
8. ~~Obnova iz kopije vrne izbrisane račune.~~ Zaprto 20. 11. 2026: seznam izbrisov zunaj baze (zgoraj »Varnostne
   kopije«), ob zagonu se izbrisi ponovijo (`test/varnost/obnova-izbris.test.js`).
9. ~~Stranka v Stripu ostane.~~ Zaprto 20. 11. 2026: po izbrisu računa se izbriše tudi stranka v Stripu, razen ob
   odprtem odstopu od pogodbe ali zahtevku garancije brez odločitve (zgoraj »Izbris računa«; `test/placila/stripe-poti.test.js`).
10. **R2:** kopije, starejše od 30 dni, se brišejo samo ob uspešnem nalaganju; če nalaganje odpove, ostanejo. Kopija,
    prenesena iz R2 (`--oblak-prenesi`), je ročna kopija in spada pod točko 1 (ker ima datum izvirne kopije, se lahko
    pobriše že naslednji dan; pred obnovo jo po potrebi prenesi znova). Rok 30 dni nima rezerve: kopija se pobriše ob
    prvem nalaganju po 30 dneh; če nalaganje odpove, kopijo po 30 dneh izbriše pravilo vedra (j potrdil 17. 11. 2026). Predlog:
    privzeto 28 dni (`EVKLID_KOPIJE_OBLAK_DNI`).
11. **Resend** hrani poslana sporočila (tudi ime otroka v opomniku cilja in tedenskem poročilu) po svojih pravilih;
    brez nastavljenega Resenda gre zadeva sporočila v dnevnik Renderja.
