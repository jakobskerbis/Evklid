---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Prostovoljec leži v magnetu in dve minuti stiska ročaj dinamometra. Spektrometer medtem z jedrsko magnetno resonanco fosforja meri, koliko fosfatnih spojin je v mišici podlakti. Tipičen izid (kreatin je izračunan iz stalne vsote s fosfokreatinom):

| Spojina [mmol/L] | mirovanje | po naporu |
|---|---|---|
| ATP | $8{,}2$ | $8{,}2$ |
| fosfokreatin | $33$ | $17$ |
| kreatin | $9$ | $25$ |
| fosfat $\mathrm{P_i}$ | $4$ | $20$ |

Mišica je ves čas porabljala ATP, njegova koncentracija pa se ni premaknila. Izginil je fosfokreatin, ki ga krčenje neposredno ne porablja. Encimska kinetika pove, *kako hitro* encim dela. Ne pove pa, *v katero smer* reakcija teče in zakaj se ena spojina žrtvuje za drugo.

Za odgovor potrebujemo računovodstvo energije v celici. Isto računovodstvo uporabljajo tisti, ki ocenjujejo starost krvne konzerve, merijo sladkor v moštu, spremljajo tekmovalne konje ali vodijo čistilno napravo. Na koncu rešenih primerov se vrnemo k mišici.

## Razlaga

**1. Kam teče reakcija?** Encim fosfoglukomutaza povezuje dva sladkorna fosfata: glukoza-1-fosfat ⇌ glukoza-6-fosfat. V tri epruvete damo enak encim in različna začetna razmerja $Q$ = [glukoza-6-fosfat]/[glukoza-1-fosfat].

| Začetni $Q$ | Kaj opazimo | Smer |
|---|---|---|
| $1$ | glukoza-1-fosfat izginja | desno |
| $19$ | nič se ne spremeni | ravnotežje |
| $100$ | glukoza-1-fosfat nastaja | levo |

Encim je povsod isti, smer pa ne. V vseh treh epruvetah se razmerje na koncu ustavi pri $19$. Reakcija torej vedno teče proti **ravnotežni konstanti** $K' = 19$: desno, če je $Q < K'$, in levo, če je $Q > K'$.

**2. Vzorec dobi ime.** Oddaljenost od ravnotežja izrazimo z energijo.

**Definicija.** **Sprememba Gibbsove proste energije** $\Delta G$ je sprememba proste energije na mol pretvorbe pri danih koncentracijah. Pri stalni temperaturi in tlaku je $-\Delta G$ največje koristno delo, ki ga reakcija lahko opravi (dela zaradi spremembe prostornine ne štejemo).

**Izrek (smer reakcije).** Pri stalni temperaturi in tlaku ter brez dovedenega dela reakcija spontano teče v smeri, v kateri je $\Delta G < 0$. Pri $\Delta G = 0$ je v ravnotežju, pri $\Delta G > 0$ teče v obratno smer. Velja
$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

Reakcijo z $\Delta G < 0$ imenujemo **eksergona**, z $\Delta G > 0$ pa **endergona**.

**Definicija.** **Biokemijska standardna sprememba proste energije** $\Delta G^{\circ\prime}$ velja, ko so vse topljene snovi v koncentraciji $1\,\mathrm{mol/L}$, plini pri tlaku $1\,\mathrm{bar}$, pH pa je $7$. Aktivnosti vode in ionov $\mathrm{H^+}$ (pri pH $7$) sta že všteti v $\Delta G^{\circ\prime}$, zato ju v $Q$ ne pišemo. Koncentracije v $Q$ vedno vstavimo v $\mathrm{mol/L}$. Vrednosti v tabelah so navadno za $25\,^\circ\mathrm{C}$.

**Izpeljava.** V ravnotežju je $\Delta G = 0$ in $Q = K'$. Zato je $0 = \Delta G^{\circ\prime} + RT\ln K'$ oziroma
$$\Delta G^{\circ\prime} = -RT\ln K'$$

Za naš primer pri $298\,\mathrm{K}$ je $RT = 2{,}478\,\mathrm{kJ/mol}$ in
$$\Delta G^{\circ\prime} = -2{,}478 \cdot \ln 19 \approx -7{,}3\,\mathrm{kJ/mol}.$$
Pri $Q = 1$ je $\Delta G = -7{,}3$, pri $Q = 19$ je $0$ in pri $Q = 100$ je $+4{,}1\,\mathrm{kJ/mol}$. Predznak se ujema s tabelo.

:::risba graf
opis: Graf ΔG v kJ/mol v odvisnosti od desetiškega logaritma razmerja Q pri 298 K. Premica ima naklon 5,7 kJ/mol na desetiško enoto in pri Q = 1 vrednost {d} kJ/mol. Vodoravno os seka pri log Q = {-d/5,7:.2}, to je ravnotežje. V aplikaciji drsnik spreminja standardno vrednost.
x: -4 .. 6 | 2 | log Q
y: -40 .. 40 | 10 | ΔG [kJ/mol]
drsnik: d | -15 .. 5 | 0,1 | -7,3 | standardna sprememba proste energije v kJ/mol
f: d + 5,7*x
točka: 0; d | Q = 1 | pod desno
točka: -d/5,7; 0 | ravnotežje | nad levo
podnapis: Levo od ravnotežja teče reakcija naprej, desno od njega nazaj.
:::

Vsaka desetkratna sprememba $Q$ premakne $\Delta G$ za $5{,}7\,\mathrm{kJ/mol}$ (pri $37\,^\circ\mathrm{C}$ za $5{,}9$). Celica lahko torej s koncentracijami obrne reakcijo z zmerno pozitivno $\Delta G^{\circ\prime}$.

Encim na tej sliki ne spremeni ničesar. Zniža aktivacijsko energijo v obe smeri, zato se ravnotežje vzpostavi prej, a pri istem $K'$.

:::premisli
Reakcija ima $\Delta G^{\circ\prime} = +5\,\mathrm{kJ/mol}$, v celici pa vseeno teče naprej. Kako je to mogoče, če nihče ne dovaja energije?
---
Naslednji encim v poti produkt sproti porablja, zato je $Q$ majhen in $RT\ln Q$ dovolj negativen. Pri $37\,^\circ\mathrm{C}$ zadošča že, da je produkta desetkrat manj kot substrata: $5 - 5{,}9 < 0$. Smer določa $\Delta G$, ne $\Delta G^{\circ\prime}$.
:::

**3. ATP.** **Adenozin-5'-trifosfat** (ATP) je zgrajen iz adenina, riboze in treh fosfatnih skupin. Med njimi sta dve fosfoanhidridni vezi. Pri hidrolizi se odcepi končna skupina:
$$\mathrm{ATP + H_2O \to ADP + P_i}$$
z $\Delta G^{\circ\prime} = -30{,}5\,\mathrm{kJ/mol}$. Lahko se odcepita tudi dve hkrati: nastaneta AMP in pirofosfat ($\mathrm{PP_i}$), $\Delta G^{\circ\prime} = -45{,}6\,\mathrm{kJ/mol}$.

Od kod energija? Ne iz cepitve vezi, saj ta energijo vedno *porabi*. Produkti so stabilnejši od reaktantov, in to iz treh razlogov:

- negativni naboji v ATP (pri pH $7$ jih je med tri in štiri) se odbijajo, po hidrolizi se razmaknejo;
- prosti fosfat je resonančno bolj stabiliziran kot vezani;
- ADP in $\mathrm{P_i}$ sta bolje hidratirana.

ATP v vodi kljub temu ne razpade kar sam, ker je aktivacijska energija velika. Zato je uporaben: energijo odda šele, ko encim to dovoli.

**4. Lestvica fosfatov.** Primerjajmo več fosforiliranih spojin. Višina stolpca je energija, ki se pri hidrolizi sprosti v standardnih pogojih. Imenujemo jo **potencial za prenos fosfatne skupine**.

:::risba stolpci
opis: Stolpci sproščene standardne proste energije hidrolize v kJ/mol. Fosfoenolpiruvat (PEP) 61,9; 1,3-bisfosfoglicerat (BPG) 49,4; fosfokreatin (PCr) 43,1; ATP 30,5; glukoza-1-fosfat (G1P) 20,9; glukoza-6-fosfat (G6P) 13,8.
stolpec: PEP | 61,9
stolpec: BPG | 49,4
stolpec: PCr | 43,1
stolpec: ATP | 30,5
stolpec: G1P | 20,9
stolpec: G6P | 13,8
os: −ΔG°′ [kJ/mol]
korak: 10
podnapis: PEP fosfoenolpiruvat, BPG 1,3-bisfosfoglicerat, PCr fosfokreatin, G1P in G6P glukozna fosfata
:::

Pod standardnimi pogoji fosfat prehaja z višjega stolpca na nižjega. ATP je na sredini, in prav to je njegova prednost. Spojine nad njim fosfat oddajo na ADP, ATP pa ga odda spojinam pod seboj. Najvišja spojina bi znala samo dajati, najnižja samo sprejemati.

**5. ATP v celici.** Standardni pogoji so daleč od celice. V rdeči krvni celici je $[\mathrm{ATP}] = 2{,}25$, $[\mathrm{ADP}] = 0{,}25$ in $[\mathrm{P_i}] = 1{,}65\,\mathrm{mmol/L}$. Razmerje
$$Q = \frac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$$
je zato okoli $1{,}8 \cdot 10^{-4}$, ravnotežna konstanta hidrolize pa $K' \approx 2{,}2 \cdot 10^{5}$. Celica drži ATP približno devet velikostnih redov od ravnotežja. $\Delta G$ hidrolize je v njej okoli $-50$ do $-60\,\mathrm{kJ/mol}$, skoraj dvakrat več kot v standardnih pogojih. ATP torej ni »poln energije« sam po sebi: delo omogoča oddaljenost od ravnotežja.

**6. Sklopljene reakcije.** Preverimo tri encimske reakcije in primerjajmo izmerjeno $\Delta G^{\circ\prime}$ s tabelo hidroliz.

| Skupna reakcija | Delni vrednosti | Izmerjeno |
|---|---|---|
| glukoza + ATP → G6P + ADP | $+13{,}8$; $-30{,}5$ | $-16{,}7$ |
| PEP + ADP → piruvat + ATP | $-61{,}9$; $+30{,}5$ | $-31{,}4$ |
| fosfokreatin + ADP → kreatin + ATP | $-43{,}1$; $+30{,}5$ | $-12{,}6$ |

Izmerjena vrednost je vsakič vsota delnih. To ni naključje.

**Izrek (seštevanje).** Če je reakcija 3 vsota reakcij 1 in 2, ki potekajo pri isti temperaturi, je
$$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$$
$$K'_3 = K'_1 \cdot K'_2$$
Enako se seštejejo tudi dejanske vrednosti $\Delta G$.

**Dokaz.** Gibbsova prosta energija je funkcija stanja: njena sprememba je odvisna samo od začetnega in končnega stanja, ne od poti. Pretvorbo 3 lahko izvedemo prek pretvorb 1 in 2, zato se spremembi seštejeta. Vstavimo $\Delta G^{\circ\prime} = -RT\ln K'$ in delimo z $-RT$: $\ln K'_3 = \ln K'_1 + \ln K'_2 = \ln(K'_1 K'_2)$. Od tod $K'_3 = K'_1 K'_2$. ∎

**Definicija.** Reakciji sta **sklopljeni**, če ju povezuje skupni intermediat ali isti encimski mehanizem, tako da ena ne more poteči brez druge.

Izrek pove, koliko energije je na voljo, definicija pa, kdaj jo res izkoristimo. Heksokinaza fosfat prenese *neposredno* z ATP na glukozo.

:::premisli
V raztopino glukoze in fosfata dodamo ATP ter encim, ki ATP samo hidrolizira v ADP in $\mathrm{P_i}$. Heksokinaze ni. Ali bo nastal glukoza-6-fosfat, saj je vsota obeh $\Delta G^{\circ\prime}$ negativna?
---
Ne v merljivi količini. Vsota velja za skupno reakcijo, te pa tukaj ni, ker prenosa fosfata na glukozo nihče ne izvede. ATP razpade, raztopina se segreje. Energija se izkoristi le, če je hidroliza vgrajena v mehanizem.
:::

Koliko dela sklopljena reakcija zmore, je odvisno od vseh treh koncentracij v $Q$. V mišici kalcijeva črpalka z energijo enega ATP prenese dva iona $\mathrm{Ca^{2+}}$ iz citosola v membranski zbiralnik in za to v sproščeni mišici ($0{,}1\,\mathrm{\mu mol/L}$ v citosolu, $1\,\mathrm{mmol/L}$ v zbiralniku) potrebuje vsaj $47{,}5\,\mathrm{kJ/mol}$. Spreminjaj koncentracije in opazuj, kaj jo ustavi: pomanjkanje ATP ali bližina ravnotežja. Skica pove samo, ali je energije dovolj, ne pa, kako hitro črpalka dela.

:::skica atp-razmerje/crpalka
opis: Interaktivna skica kalcijeve črpalke v mišici pri 37 °C. Učenec spreminja koncentracije ATP, ADP in fosfata. Na začetku so 10; 0,02 in 5 mmol/L, ATP da 60,2 kJ/mol, črpalka jih potrebuje 47,5 in dela. Če je ATP desetkrat manj, da 54,2 kJ/mol in črpalka še dela. V standardnih pogojih, ko je vsega po 1 mol/L, da ATP le 30,5 kJ/mol in črpalka stoji.
:::

Včasih pot do cilja poganja odstranjevanje pirofosfata. Encim pirofosfataza ga razcepi v $2\,\mathrm{P_i}$ ($\Delta G^{\circ\prime} \approx -19\,\mathrm{kJ/mol}$) in s tem potegne prejšnjo reakcijo naprej. Tako celica aktivira maščobne kisline in gradi nukleinske kisline.

**7. Drugi tok energije: elektroni.** Pri oksidaciji hrane elektrone sprejmejo prenašalci, predvsem **NAD⁺**, ki preide v NADH. NADH absorbira svetlobo pri $340\,\mathrm{nm}$, NAD⁺ pa ne, zato prenos vidimo s spektrofotometrom. Pri pH $7$ zmešamo enake množine:

- NADH in piruvat (ob encimu): absorbanca pade, nastane laktat;
- NAD⁺ in laktat (ob istem encimu): absorbanca se skoraj ne spremeni;
- NADH in kisik (ob dihalni verigi): absorbanca pade praktično na nič.

Elektroni gredo rade volje z NADH na piruvat, nazaj pa ne. Vsak par oksidirane in reducirane oblike ima torej svojo »željo« po elektronih.

**Definicija.** **Standardni redukcijski potencial** $E^{\circ\prime}$ para je potencial polcelice s tem parom proti standardni vodikovi elektrodi, pri pH $7$ in enakih standardnih koncentracijah oksidirane in reducirane oblike. Bolj pozitiven $E^{\circ\prime}$ pomeni močnejšo težnjo po sprejemu elektronov.

:::risba skica
opis: Navpična lestvica standardnih redukcijskih potencialov pri pH 7, zgoraj najbolj negativni. Od zgoraj navzdol: vodikovi ioni in vodik −0,41 V; NAD⁺ in NADH −0,32 V; sulfat in sulfid −0,22 V; piruvat in laktat −0,19 V; ubikinon +0,05 V; citokrom c +0,25 V; nitrat in nitrit +0,42 V; kisik in voda +0,82 V. Puščica kaže, da elektroni tečejo navzdol, od negativnega k pozitivnemu.
območje: 0; 0 .. 330; 232
črta: 165; 8 -> 165; 214 | siva
točka: 165; 202 | H^+/H_2 −0,41 | levo
točka: 165; 188 | NAD^+/NADH −0,32 | desno
točka: 165; 173 | SO_4/HS^- −0,22 | levo
točka: 165; 167 | piruvat/laktat −0,19 | desno
točka: 165; 133 | ubikinon +0,05 | levo
točka: 165; 102 | citokrom c +0,25 | desno
točka: 165; 77 | nitrat/nitrit +0,42 | levo
točka: 165; 18 | O_2/H_2O +0,82 | desno
puščica: 25; 150 -> 25; 40 | | | oranžna
napis: 32; 28 | elektroni
napis: 165; 224 | potencial [V]
:::

**Pravilo.** V standardnih pogojih elektroni tečejo s para z bolj negativnim $E^{\circ\prime}$ na par z bolj pozitivnim. Pri padcu za $\Delta E^{\circ\prime}$ se sprosti energija
$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$
$$\Delta E^{\circ\prime} = E^{\circ\prime}_\text{akceptor} - E^{\circ\prime}_\text{donor}$$
kjer je $z$ število prenesenih elektronov in $F = 96\,485\,\mathrm{C/mol} = 96{,}5\,\mathrm{kJ/(mol\,V)}$ Faradayeva konstanta. Vrednost $E^{\circ\prime}$ za oba para vzamemo iz tabele redukcij in nobene ne množimo s koeficienti.

**Izpeljava.** Električno delo pri prenosu naboja $q$ čez napetost $\Delta E$ je $q\,\Delta E$. En mol pretvorbe prenese $z$ molov elektronov, torej naboj velikosti $zF$. Največje koristno delo je enako $-\Delta G$, zato je $-\Delta G = zF\,\Delta E$.

**8. Potencial v celici.** Tudi tu odločajo dejanske koncentracije. V $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$ vstavimo $\Delta G = -zF\,\Delta E$ in za posamezen par dobimo **Nernstovo enačbo**:
$$E = E^{\circ\prime} + \frac{RT}{zF}\ln\frac{[\mathrm{oks}]}{[\mathrm{red}]}$$

Pri $z = 2$ in $298\,\mathrm{K}$ desetkratna sprememba razmerja premakne potencial za $0{,}030\,\mathrm{V}$.

Celica to izrablja. NADH in NADPH se razlikujeta le za eno fosfatno skupino in imata skoraj enak $E^{\circ\prime}$ ($-0{,}32\,\mathrm{V}$). Par $\mathrm{NAD^+/NADH}$ je v citosolu pretežno oksidiran, zato *sprejema* elektrone iz hrane. Par $\mathrm{NADP^+/NADPH}$ je pretežno reduciran. Pri razmerju $1 : 100$ je njegov potencial $-0{,}32 - 2 \cdot 0{,}030 = -0{,}38\,\mathrm{V}$, zato *daje* elektrone za sintezo. En sam par obojega hkrati ne bi zmogel.

**9. Oba tokova se srečata.** Oksidacija NADH s kisikom sprosti okoli $219\,\mathrm{kJ/mol}$, sinteza ATP v celici pa zahteva okoli $50$. Celica en velik padec razdeli na več manjših in jih sklopi s sintezo ATP. Kako to izvede, je tema presnove.

## Rešeni primeri

### Primer 1: vrečka krvi v transfuzijskem centru

Laboratorij preverja koncentrat eritrocitov za transfuzijo. V sveži vrečki je v celicah $2{,}25\,\mathrm{mmol/L}$ ATP, $0{,}25\,\mathrm{mmol/L}$ ADP in $1{,}65\,\mathrm{mmol/L}$ fosfata. Po petih tednih hladne hrambe izmerijo $0{,}90$; $0{,}40$ in $6{,}0\,\mathrm{mmol/L}$. Koliko energije da mol ATP v eni in koliko v drugi, ko celice segrejemo na telesno temperaturo? Privzemi, da se koncentracije med segrevanjem še ne spremenijo in da so to proste, na beljakovine nevezane oblike.

**Podatki:** sveža: $2{,}25$; $0{,}25$; $1{,}65\,\mathrm{mmol/L}$; stara: $0{,}90$; $0{,}40$; $6{,}0\,\mathrm{mmol/L}$ (ATP; ADP; $\mathrm{P_i}$); $\Delta G^{\circ\prime} = -30{,}5\,\mathrm{kJ/mol}$ (vzamemo, da velja tudi pri $37\,^\circ\mathrm{C}$); $T = 310\,\mathrm{K}$, $R = 8{,}314\,\mathrm{J/(mol\,K)}$
**Iščemo:** $\Delta G$ hidrolize v obeh vrečkah

:::formula
$\Delta G = \Delta G^{\circ\prime} + RT\ln\dfrac{[\mathrm{ADP}][\mathrm{P_i}]}{[\mathrm{ATP}]}$, koncentracije v $\mathrm{mol/L}$
:::

**Rešitev:**

1. Izračun:
   $$RT = 8{,}314 \cdot 310\,\mathrm{J/mol} \approx 2{,}577\,\mathrm{kJ/mol};$$
   joule pretvorimo, ker je $\Delta G^{\circ\prime}$ v kilojoulih.
2. Sveža:
   $$Q = \dfrac{0{,}25 \cdot 10^{-3} \cdot 1{,}65 \cdot 10^{-3}}{2{,}25 \cdot 10^{-3}} \approx 1{,}83 \cdot 10^{-4}.$$
   V števcu sta dve koncentraciji, zato se faktor $10^{-3}$ ne pokrajša v celoti.
3. $\ln Q \approx -8{,}60$, torej
   $$\Delta G = -30{,}5 + 2{,}577 \cdot (-8{,}60) \approx -52{,}7\,\mathrm{kJ/mol}.$$
4. Stara: $Q \approx 2{,}67 \cdot 10^{-3}$, $\ln Q \approx -5{,}93$, torej
   $$\Delta G = -30{,}5 + 2{,}577 \cdot (-5{,}93) \approx -45{,}8\,\mathrm{kJ/mol}.$$
5. Odgovor: mol ATP da v sveži vrečki $52{,}7\,\mathrm{kJ}$, v stari $45{,}8\,\mathrm{kJ}$. ATP je v stari vrečki manj *in* vsak je vreden manj, zato imajo črpalke v membrani manj energijske rezerve za vzdrževanje gradientov ionov.

### Primer 2: glukoza v grozdnem moštu

Kletar pošlje mošt v živilski laboratorij. Glukozo določijo encimsko: heksokinaza jo pretvori v glukoza-6-fosfat (G6P), drugi encim G6P oksidira in pri tem nastane NADH, ki ga izmerijo pri $340\,\mathrm{nm}$. Razredčeni vzorec ima $0{,}050\,\mathrm{mmol/L}$ glukoze, reagent $1{,}00\,\mathrm{mmol/L}$ ATP. (a) Zakaj reagent vsebuje ATP in ne kar fosfata s koncentracijo $1\,\mathrm{mmol/L}$? (b) Kolikšen delež glukoze ostane nepretvorjen že po prvem koraku?

**Podatki:** glukoza + $\mathrm{P_i}$ → G6P: $+13{,}8\,\mathrm{kJ/mol}$; hidroliza ATP: $-30{,}5\,\mathrm{kJ/mol}$; $T = 298\,\mathrm{K}$, $RT = 2{,}478\,\mathrm{kJ/mol}$; $[\mathrm{P_i}] = 1{,}0 \cdot 10^{-3}\,\mathrm{mol/L}$; glukoza $0{,}050$, ATP $1{,}00\,\mathrm{mmol/L}$
**Iščemo:** ravnotežno razmerje [G6P]/[glukoza] s fosfatom; preostali delež glukoze z ATP

:::formula
$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2$, $\quad K' = e^{-\Delta G^{\circ\prime}/(RT)}$
:::

**Rešitev:**

1. S fosfatom: $K'_1 = e^{-13{,}8/2{,}478} \approx 3{,}8 \cdot 10^{-3}$.
2. Razmerje je
   $$K'_1 \cdot [\mathrm{P_i}] = 3{,}8 \cdot 10^{-3} \cdot 1{,}0 \cdot 10^{-3} = 3{,}8 \cdot 10^{-6}.$$
   Pretvorijo se le štiri molekule od milijona, zato drugi encim skoraj ne bi imel substrata.
3. Z ATP:
   $$\Delta G^{\circ\prime}_3 = 13{,}8 - 30{,}5 = -16{,}7\,\mathrm{kJ/mol}$$
   in $K'_3 = e^{16{,}7/2{,}478} \approx 845$.
4. Ker je $K'_3$ velika, privzamemo, da zreagira skoraj vsa glukoza: G6P in ADP po $0{,}050$, ATP $0{,}95\,\mathrm{mmol/L}$.
5. Preostala glukoza:
   $$\dfrac{[\mathrm{G6P}][\mathrm{ADP}]}{K'_3[\mathrm{ATP}]} = \dfrac{0{,}050 \cdot 0{,}050}{845 \cdot 0{,}95} \approx 3{,}1 \cdot 10^{-6}\,\mathrm{mmol/L}.$$
   Privzetek je bil upravičen.
6. Delež:
   $$\dfrac{3{,}1 \cdot 10^{-6}}{0{,}050} = 6{,}2 \cdot 10^{-5},$$
   torej $0{,}006\,\%$.
7. Odgovor: brez ATP glukoza praktično ne zreagira, z njim je ostane le okoli $0{,}006\,\%$. Drugi encim G6P še sproti odstranjuje, zato nastali NADH zanesljivo pove, koliko glukoze je bilo v moštu.

### Primer 3: konj po dirki

Veterinarka v mišici tekmovalnega konja izmeri razmerje laktat/piruvat: v mirovanju $10$, takoj po teku $50$. Laktat-dehidrogenaza v citosolu drži reakcijo

$$\mathrm{piruvat + NADH + H^+ \rightleftharpoons laktat + NAD^+}$$

blizu ravnotežja. (a) Izračunaj $\Delta G^{\circ\prime}$ in $K'$. (b) Oceni razmerje prostih $\mathrm{NAD^+/NADH}$ v citosolu pred tekom in po njem. (c) Kolikšen je potencial para $\mathrm{NAD^+/NADH}$ v obeh primerih in kaj to pove?

**Podatki:** $E^{\circ\prime}(\text{piruvat/laktat}) = -0{,}19\,\mathrm{V}$, $E^{\circ\prime}(\mathrm{NAD^+/NADH}) = -0{,}32\,\mathrm{V}$, $z = 2$, $F = 96{,}485\,\mathrm{kJ/(mol\,V)}$, $T = 298\,\mathrm{K}$, $RT = 2{,}478\,\mathrm{kJ/mol}$; laktat/piruvat $10$ in $50$, pH $7$
**Iščemo:** $\Delta G^{\circ\prime}$, $K'$, $[\mathrm{NAD^+}]/[\mathrm{NADH}]$ in $E$

:::formula
$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime} = -RT\ln K'$, $\quad E = E^{\circ\prime} + \dfrac{RT}{zF}\ln\dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}$
:::

**Rešitev:**

1. Piruvat elektrone sprejme, zato je akceptor:
   $$\Delta E^{\circ\prime} = -0{,}19 - (-0{,}32) = 0{,}13\,\mathrm{V}.$$
2. Izračun:
   $$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}13 \approx -25{,}1\,\mathrm{kJ/mol}.$$
3. $\ln K' = 25{,}09/2{,}478 \approx 10{,}13$, torej $K' \approx 2{,}5 \cdot 10^{4}$.
4. V ravnotežju je
   $$K' = \dfrac{[\text{laktat}]}{[\text{piruvat}]} \cdot \dfrac{[\mathrm{NAD^+}]}{[\mathrm{NADH}]}.$$
   Neznano razmerje je zato $K'$, deljen z laktat/piruvat.
5. Mirovanje: $2{,}5 \cdot 10^{4} : 10 = 2500$. Po teku: $2{,}5 \cdot 10^{4} : 50 = 500$.
6. Mirovanje:
   $$E = -0{,}32 + \dfrac{2{,}478}{2 \cdot 96{,}485}\ln 2500 \approx -0{,}22\,\mathrm{V}.$$
   Po teku:
   $$E = -0{,}32 + 0{,}01284 \cdot \ln 500 \approx -0{,}24\,\mathrm{V}.$$
7. Preizkus: v ravnotežju mora imeti par piruvat/laktat enak potencial. Res je
   $$-0{,}19 - 0{,}01284 \cdot \ln 10 \approx -0{,}22\,\mathrm{V}.$$
8. Odgovor: $\Delta G^{\circ\prime} \approx -25\,\mathrm{kJ/mol}$, $K' \approx 2{,}5 \cdot 10^{4}$. Razmerje $\mathrm{NAD^+/NADH}$ pade s približno $2500$ na $500$, potencial z $-0{,}22$ na $-0{,}24\,\mathrm{V}$. Citosol je po teku petkrat bolj reduciran, ker NADH nastaja hitreje, kot ga mitohondriji oksidirajo.

Ocena je občutljiva: iz neposredno izmerjene $K' \approx 9 \cdot 10^{3}$ dobimo za mirovanje okoli $900$. Razlika ustreza vsega $0{,}013\,\mathrm{V}$ v $\Delta E^{\circ\prime}$. Petkratni padec je neodvisen od izbire $K'$, zato je *sprememba* razmerja zanesljivejša od posamezne vrednosti. Velja pa le pri stalnem pH: med hudim naporom se mišica zakisa, $K'$ se poveča in dejanski padec je manjši.

### Primer 4: zdaj ti (mišica v magnetu)

Vrnimo se k meritvi iz uvoda. Kreatin-kinaza hitro vzpostavlja ravnotežje fosfokreatin + ADP ⇌ kreatin + ATP. Koliko prostega ADP je v mišici pred stiskanjem ročaja in po njem? Magnetna resonanca ga ne zazna, ker ga je premalo.

**Podatki:** $\Delta G^{\circ\prime} = -12{,}6\,\mathrm{kJ/mol}$, $RT = 2{,}478\,\mathrm{kJ/mol}$; mirovanje: ATP $8{,}2$, fosfokreatin (PCr) $33$, kreatin (Cr) $9\,\mathrm{mmol/L}$; po naporu: $8{,}2$; $17$; $25\,\mathrm{mmol/L}$
**Iščemo:** $[\mathrm{ADP}]$ pred naporom in po njem; razlago, zakaj ATP ostane stalen

:::formula
$K' = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}][\mathrm{ADP}]}$, $\quad [\mathrm{ADP}] = \dfrac{[\mathrm{Cr}][\mathrm{ATP}]}{[\mathrm{PCr}]\,K'}$
:::

**Rešitev:**

1. $K' = e^{12{,}6/2{,}478} \approx 162$; ravnotežje je močno na strani ATP.
2. Mirovanje:
   $$[\mathrm{ADP}] = \dfrac{9 \cdot 8{,}2}{33 \cdot 162} \approx 0{,}014\,\mathrm{mmol/L}.$$
3. Izračunaj vrednost po naporu in razloži meritev:

:::premisli
Koliko je ADP po naporu in zakaj je ATP ostal pri $8{,}2\,\mathrm{mmol/L}$?
---
$$[\mathrm{ADP}] = \dfrac{25 \cdot 8{,}2}{17 \cdot 162} \approx 0{,}074\,\mathrm{mmol/L},$$
približno petkrat več. ATP se je spremenil le za okoli $0{,}06\,\mathrm{mmol/L}$, kar je pod natančnostjo meritve. Porabljeni ATP se je sproti obnavljal: del v presnovi goriv, del iz fosfokreatina, ki stoji na lestvici višje. Fosfokreatina je izginilo $16\,\mathrm{mmol/L}$ in prav toliko je zraslo fosfata: s $4$ na $20$. Uvodna tabela je razložena.
:::

## Pogoste napake

- **»V vezeh ATP je shranjena energija, ki se ob cepitvi sprosti.«** Cepitev vsake vezi energijo porabi. Sprosti se zato, ker so produkti hidrolize bolj stabilni in jih je v celici malo. Govori o prenosu fosfata in o oddaljenosti od ravnotežja.
- **»Pozitivna $\Delta G^{\circ\prime}$ pomeni, da reakcija v celici ne teče.«** Ta vrednost velja le pri koncentracijah $1\,\mathrm{mol/L}$. Izračunaj $\Delta G$ z dejanskim $Q$ in glej njegov predznak.
- **Milimoli v $Q$.** Kdor pri hidrolizi ATP vstavi $\mathrm{mmol/L}$, dobi za $RT\ln 1000 \approx 17{,}8\,\mathrm{kJ/mol}$ preveč pozitiven rezultat. Enote se pokrajšajo samo, če je na obeh straneh enako število topljencev.
- **»ATP v bližini zadošča.«** Hidroliza ob strani da le toploto. Reakciji morata imeti skupni intermediat ali isti encim.
- **Množenje $E^{\circ\prime}$ s koeficienti.** Potencial je energija *na naboj* in se pri podvojitvi enačbe ne spremeni. Podvojita se $z$ in $\Delta G^{\circ\prime}$.

## Povzetek

- **Smer** reakcije določa predznak $\Delta G$: teče naprej, ko je $\Delta G < 0$ oziroma $Q < K'$.

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

- **Standardna vrednost** je drug zapis ravnotežne konstante:

$$\Delta G^{\circ\prime} = -RT\ln K'$$

- **Encim** pospeši pot do ravnotežja, $\Delta G$ in $K'$ pa ne spremeni.
- **ATP**: hidroliza ima $\Delta G^{\circ\prime} = -30{,}5\,\mathrm{kJ/mol}$, v celici okoli $-50$ do $-60\,\mathrm{kJ/mol}$.
- ATP je na **sredini** lestvice fosfatov, zato fosfat sprejema in oddaja.
- **Sklopljeni reakciji** povezuje skupni intermediat ali encim; $\Delta G$ se seštejejo, $K'$ se množijo.
- **Elektroni** tečejo k paru z bolj pozitivnim potencialom:

$$\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$$

- **Nernstova enačba** pove potencial pri dejanskem razmerju oblik.
- NAD⁺ v celici elektrone sprejema, NADPH jih daje za sinteze.

## Za izpit

Znati moraš povedati:

- definiciji $\Delta G$ in $\Delta G^{\circ\prime}$ s pogoji (koncentracije, pH, voda) ter izpeljavo $\Delta G^{\circ\prime} = -RT\ln K'$;
- tri razloge, zakaj je hidroliza ATP eksergona, in zakaj je ATP kljub temu obstojen;
- izrek o seštevanju z dokazom ter pogoj, da sta reakciji res sklopljeni;
- definicijo $E^{\circ\prime}$, pravilo o smeri elektronov in izpeljavo $\Delta G^{\circ\prime} = -zF\,\Delta E^{\circ\prime}$;
- Nernstovo enačbo in različni vlogi parov NAD in NADP.

### Naloga 1

Pri zapori koronarne arterije srčni mišici zmanjka kisika. V zdravi celici je ATP $10$, prostega ADP $0{,}05$ in $\mathrm{P_i}$ $1\,\mathrm{mmol/L}$; po nekaj minutah brez pretoka $5$; $0{,}20$ in $15\,\mathrm{mmol/L}$. Da se mišica sprosti, mora kalcijeva črpalka z energijo enega ATP prenesti dva iona $\mathrm{Ca^{2+}}$ iz citosola v sarkoplazemski retikulum (membranski zbiralnik kalcija), kjer je koncentracija $1\,\mathrm{mmol/L}$. Napetosti čez to membrano ni, zato je delo za prenos enega mola ionov $RT\ln(c_2/c_1)$. Računaj s $T = 310\,\mathrm{K}$. (a) Izračunaj $\Delta G$ hidrolize ATP v obeh stanjih. (b) Kolikšno je najnižje $c_1$ v citosolu, ki ga črpalka lahko doseže? (c) Sproščena mišica potrebuje $c_1 = 0{,}1\,\mathrm{\mu mol/L}$. Kaj sklepaš?

**Rešitev:**

1. $RT = 2{,}577\,\mathrm{kJ/mol}$. Zdrava celica:
   $$Q = \dfrac{0{,}05 \cdot 10^{-3} \cdot 1 \cdot 10^{-3}}{10 \cdot 10^{-3}} = 5 \cdot 10^{-6},$$
   $\ln Q \approx -12{,}21$.
2. Izračun:
   $$\Delta G = -30{,}5 - 2{,}577 \cdot 12{,}21 \approx -62{,}0\,\mathrm{kJ/mol}.$$
3. Brez pretoka:
   $$Q = \dfrac{0{,}20 \cdot 10^{-3} \cdot 15 \cdot 10^{-3}}{5 \cdot 10^{-3}} = 6 \cdot 10^{-4},$$
   $\ln Q \approx -7{,}42$, $\Delta G \approx -49{,}6\,\mathrm{kJ/mol}$.
4. Sklopitev: skupna $\Delta G$ je $2RT\ln(c_2/c_1) + \Delta G_\text{ATP}$. Črpalka se ustavi, ko je vsota nič, zato je
   $$\ln(c_2/c_1)_\text{max} = \dfrac{-\Delta G_\text{ATP}}{2RT}.$$
5. Zdrava celica:
   $$\dfrac{61{,}96}{5{,}155} \approx 12{,}02,$$
   razmerje $\approx 1{,}7 \cdot 10^{5}$, najnižje $c_1 \approx 0{,}006\,\mathrm{\mu mol/L}$.
6. Brez pretoka:
   $$\dfrac{49{,}62}{5{,}155} \approx 9{,}63,$$
   razmerje $\approx 1{,}5 \cdot 10^{4}$, najnižje $c_1 \approx 0{,}066\,\mathrm{\mu mol/L}$.
7. Za $0{,}1\,\mathrm{\mu mol/L}$ je potrebno razmerje $10^{4}$, torej $2 \cdot 2{,}577 \cdot \ln 10^{4} \approx 47{,}5\,\mathrm{kJ}$ na mol ATP.
8. Odgovor: na voljo je $62{,}0$ oziroma $49{,}6\,\mathrm{kJ/mol}$. V zdravem srcu je rezerve okoli $14{,}5\,\mathrm{kJ/mol}$, brez kisika le še okoli $2$. Polovica ATP je še v celici, pa črpalka dela tik ob meji. Srce se slabše sprošča, še preden ATP zmanjka. Odloča razmerje $[\mathrm{ATP}]/([\mathrm{ADP}][\mathrm{P_i}])$, ne količina ATP.

### Naloga 2

Natančno navedi, kdaj velja $\Delta G^{\circ\prime}$, izpelji zvezo z ravnotežno konstanto in dokaži, da se pri sklopitvi ravnotežni konstanti množita. Nato utemelji, ali lahko nov, boljši encim v bioreaktorju poveča *ravnotežni* izkoristek produkta.

**Rešitev:**

1. $\Delta G^{\circ\prime}$ velja za topljence s koncentracijo $1\,\mathrm{mol/L}$ pri pH $7$ in navedeni temperaturi (navadno $25\,^\circ\mathrm{C}$); aktivnosti vode in $\mathrm{H^+}$ sta všteti v vrednost.
2. $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$. V ravnotežju je $\Delta G = 0$ in $Q = K'$, od tod $\Delta G^{\circ\prime} = -RT\ln K'$.
3. $G$ je funkcija stanja, zato je
   $$\Delta G^{\circ\prime}_3 = \Delta G^{\circ\prime}_1 + \Delta G^{\circ\prime}_2.$$
   Vstavimo točko 2:
   $$-RT\ln K'_3 = -RT(\ln K'_1 + \ln K'_2),$$
   torej $K'_3 = K'_1 K'_2$.
4. Encim iz reakcije izide nespremenjen. Začetno in končno stanje sta ista, zato sta ista tudi $\Delta G^{\circ\prime}$ in $K'$.
5. Odgovor: ravnotežnega izkoristka encim ne poveča, le prej ga dosežemo. Izkoristek povečamo s presežkom cenejšega substrata, sprotnim odvzemanjem produkta ali sklopitvijo z eksergono reakcijo, npr. z obnavljanjem ATP iz PEP.

### Naloga 3

V blatu na dnu jezera bakterije oksidirajo organske snovi. Elektrone iz NADH najprej oddajajo kisiku, globlje, kjer ga zmanjka, nitratu ($\mathrm{NO_3^-}$ v $\mathrm{NO_2^-}$) in šele nato sulfatu, iz katerega nastane smrdeč sulfid. Dano: $E^{\circ\prime}$ za $\mathrm{NAD^+/NADH}$ $-0{,}32$; $\mathrm{O_2/H_2O}$ $+0{,}815$; $\mathrm{NO_3^-/NO_2^-}$ $+0{,}42$; $\mathrm{SO_4^{2-}/HS^-}$ $-0{,}22\,\mathrm{V}$. (a) Izračunaj $\Delta G^{\circ\prime}$ na mol NADH za vse tri. (b) Največ koliko molov ATP bi po teh standardnih vrednostih lahko nastalo, če jih sinteza v celici stane $50\,\mathrm{kJ/mol}$? (c) Razloži plasti v blatu in povej, zakaj upravljavec čistilne naprave v bazen za odstranjevanje nitrata ne sme vpihovati zraka.

**Rešitev:**

1. Vsak NADH odda dva elektrona, $z = 2$.
2. Kisik: $\Delta E^{\circ\prime} = 0{,}815 + 0{,}32 = 1{,}135\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 1{,}135 \approx -219\,\mathrm{kJ/mol}.$$
3. Nitrat: $\Delta E^{\circ\prime} = 0{,}42 + 0{,}32 = 0{,}74\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}74 \approx -143\,\mathrm{kJ/mol}.$$
4. Sulfat: $\Delta E^{\circ\prime} = -0{,}22 + 0{,}32 = 0{,}10\,\mathrm{V}$,
   $$\Delta G^{\circ\prime} = -2 \cdot 96{,}485 \cdot 0{,}10 \approx -19{,}3\,\mathrm{kJ/mol}.$$
5. Zgornja meja za ATP: $219/50 \approx 4{,}4$; $143/50 \approx 2{,}9$; $19{,}3/50 \approx 0{,}4$ mola na mol NADH. Pri sulfatu en NADH ne plača niti enega ATP; bakterija mora energijo več prenosov najprej zbrati, kar zmore z gradientom ionov čez membrano.
6. Plasti: kdor uporablja akceptor z bolj pozitivnim $E^{\circ\prime}$, dobi iz iste hrane več ATP, hitreje raste in tekmece izrine. Zato se akceptorji porabijo po vrsti od kisika prek nitrata do sulfata. Pri tem dejanski potenciali ob koncentracijah v blatu odstopajo od standardnih, vrstni red treh akceptorjev pa praviloma ostane.
7. Čistilna naprava: ob kisiku bi iste bakterije elektrone oddajale kisiku, ker je to energijsko ugodneje, nitrat pa bi ostal v vodi. Bazen zato mešajo brez zraka.

## Drugače: Korak za korakom s številkami

Postopek za vsako vprašanje »ali v teh pogojih teče«:

1. Zapiši enačbo in jo sestavi iz znanih delnih reakcij. Zgled iz biotehnologije: ATP v reaktorju obnavljamo s PEP, torej PEP + ADP → piruvat + ATP.
2. Seštej standardne vrednosti. Pri obrnjeni reakciji obrni predznak:
   $$-61{,}9 + 30{,}5 = -31{,}4\,\mathrm{kJ/mol}.$$
3. Izračunaj $K' = e^{31{,}4/2{,}478} \approx 3 \cdot 10^{5}$. Samo ta vrednost pove, kje se reakcija ustavi.
4. Zapiši $Q$ v $\mathrm{mol/L}$, brez vode in $\mathrm{H^+}$. V reaktorju je razmerje piruvat/PEP $10$ in ATP/ADP $100$, zato je $Q = 1000$.
5. Izračun:
   $$RT\ln Q = 2{,}478 \cdot \ln 1000 \approx 17{,}1\,\mathrm{kJ/mol}.$$
6. Izračun:
   $$\Delta G = -31{,}4 + 17{,}1 = -14{,}3\,\mathrm{kJ/mol}.$$
   Predznak je negativen, obnavljanje še teče.
7. Presodi: $Q = 1000$ je manj kot $3 \cdot 10^{5}$, kar pove isto brez logaritma.

Pri redoks reakcijah točko 2 zamenjaj z $\Delta E^{\circ\prime}$ in $-zF\,\Delta E^{\circ\prime}$, vse drugo ostane enako.

## Drugače: Uporaba v stroki

- **Diagnostika.** Veliko avtomatskih testov za glukozo, laktat ali aktivnost jetrnih encimov je sklopljena z nastankom ali porabo NADH in odčitana pri $340\,\mathrm{nm}$.
- **Higiena v živilstvu.** Bris površine zmešajo z encimom luciferazo in njenim substratom luciferinom. Reakcija porablja ATP in oddaja svetlobo. Več svetlobe pomeni več celic in ostankov hrane, rezultat je znan v pol minute.
- **Kozmetika in farmacija.** V serumih kombinirajo vitamina C in E. Radikal vitamina E ima višji potencial, zato ga vitamin C lahko obnovi z enim elektronom. Namesto vitamina E se porablja vitamin C, ta pa je v vodi občutljiv na zrak in svetlobo, zato je pomembna tudi embalaža.
- **Ekologija.** Redukcijski potencial prsti, izmerjen s platinsko elektrodo, nakaže, ali v močvirju poteka dihanje s kisikom, denitrifikacija ali nastajanje sulfida.

## Drugače: Bolj natančno

**Zakaj oznaka »pri pH 7« spremeni vrednosti.** Kemijski standard ima $[\mathrm{H^+}] = 1\,\mathrm{mol/L}$. Za par $\mathrm{2H^+/H_2}$ je tedaj $E^\circ = 0$. Pri pH $7$ Nernstova enačba da premik za $-0{,}0591 \cdot 7 \approx -0{,}41\,\mathrm{V}$. Premik dobijo le pari, pri katerih redukcija porabi protone; pri $\mathrm{NAD^+/NADH}$ (en $\mathrm{H^+}$ na dva elektrona) je pol manjši, pri citokromu $c$ ga skoraj ni.

**ATP in magnezij.** V celici je večina ATP vezana na $\mathrm{Mg^{2+}}$, večina encimov, ki ATP porabljajo, pa sprejme prav ta kompleks. $\Delta G^{\circ\prime}$ je zato odvisna tudi od koncentracije magnezija in ionske moči; v učbenikih najdeš vrednosti od $-30$ do $-36\,\mathrm{kJ/mol}$. Pri nalogah uporabi dano.

**Hitrost in ravnotežje sta povezana.** Pri elementarni reakciji je razmerje med tokom naprej $J_+$ in tokom nazaj $J_-$ enako
$$\frac{J_+}{J_-} = e^{-\Delta G/(RT)}$$
Pri $\Delta G = -5{,}9\,\mathrm{kJ/mol}$ in $37\,^\circ\mathrm{C}$ je tok naprej desetkrat večji. Pri vrednosti blizu nič sta tokova skoraj enaka, zato sprememba aktivnosti encima na neto tok skozi tak korak malo vpliva. Celica praviloma uravnava korake daleč od ravnotežja.

## Preveri se

? Graf kaže $\Delta G$ encimske reakcije v bioreaktorju pri različnih razmerjih $Q$ = [produkt]/[substrat]. Odčitaj, kje je ravnotežje, in vpiši ravnotežno konstanto $K'$.
:::risba graf
opis: Premica ΔG v kJ/mol v odvisnosti od log Q. Pri log Q = 0 je ΔG = −11,4. Vodoravno os seka pri log Q = 2.
x: -2 .. 5 | 1 | log Q
y: -30 .. 20 | 10 | ΔG [kJ/mol]
f: -11,4 + 5,7*x
točka: 0; -11,4
točka: 2; 0
:::
= 100 | 5
~ 2 | To je $\log K'$. Na osi je logaritem, zato je $K' = 10^2$.
~ -11,4 | To je $\Delta G^{\circ\prime}$, vrednost pri $Q = 1$. Ravnotežje je tam, kjer je $\Delta G = 0$.
~ 0,01 | Zamenjal si predznak logaritma. Premica seka os pri $+2$, ne pri $-2$.
> V ravnotežju je $\Delta G = 0$, kar je pri $\log Q = 2$, torej $K' = 10^2 = 100$. Do tega razmerja reakcija teče naprej.

? NADH ($-0{,}32\,\mathrm{V}$) odda dva elektrona, vsakega svoji molekuli citokroma $c$ ($+0{,}25\,\mathrm{V}$). Oceni $\Delta G^{\circ\prime}$ v kJ/mol, s predznakom.
= -110 | 3
~ 110 | Velikost je prava. Elektroni tečejo k bolj pozitivnemu potencialu, zato je reakcija eksergona in $\Delta G^{\circ\prime}$ negativna.
~ -55 | Računal si z enim elektronom. NADH odda dva.
~ 13,5 | Potenciala si seštel s predznakoma. Vzeti moraš razliko: akceptor minus donor.
> $\Delta E^{\circ\prime} = 0{,}25 - (-0{,}32) = 0{,}57\,\mathrm{V}$, zato je $\Delta G^{\circ\prime} = -2 \cdot 96{,}5 \cdot 0{,}57 \approx -110\,\mathrm{kJ/mol}$.

? Zakaj je za splošni prenašalec energije primeren ravno ATP in ne spojina z največjim potencialom za prenos fosfata?
- Ker ima ATP najmočnejše vezi in v njih shrani največ energije.
~ Energija ne pride iz vezi, ATP pa tudi ni na vrhu lestvice: PEP in fosfokreatin sta višje.
+ Ker je na sredini lestvice: ADP lahko fosfat sprejme od višjih spojin, ATP pa ga odda nižjim.
- Ker je v celici v ravnotežju z ADP in fosfatom, zato ga ne zmanjka.
~ V ravnotežju ATP ne bi mogel opraviti dela. Uporaben je, ker ga celica drži daleč od ravnotežja.
> Spojino z vrha lestvice bi celica težko obnavljala, ker ne bi imela darovalca z višjim potencialom.

? Iz neznane bakterije izoliraš štiri prenašalce elektronov. V standardnih pogojih C reducira A, A reducira B, B pa reducira D. Razvrsti jih od najbolj negativnega do najbolj pozitivnega $E^{\circ\prime}$.
1. prenašalec C
2. prenašalec A
3. prenašalec B
4. prenašalec D
> Kdor reducira, elektrone odda in ima bolj negativen potencial. Elektroni tečejo po vrsti C → A → B → D.

? Radikal vitamina E ima $E^{\circ\prime} \approx +0{,}50\,\mathrm{V}$, radikal vitamina C pa $+0{,}28\,\mathrm{V}$ (oba za sprejem enega elektrona). V kozmetičnem serumu sta oba vitamina. Kaj se zgodi, ko se vitamin E pri lovljenju radikalov oksidira?
- Vitamin E odda še en elektron vitaminu C.
~ Smer je obrnjena: elektron gre k višjemu potencialu, ta pa pripada radikalu vitamina E.
- Nič, ker sta oba potenciala pozitivna.
~ Predznak posameznega potenciala ni pomemben. Šteje razlika med njima, tu $0{,}22\,\mathrm{V}$.
+ Vitamin C mu odda elektron in ga obnovi, sam pa se oksidira.
> $\Delta E^{\circ\prime} = 0{,}50 - 0{,}28 = 0{,}22\,\mathrm{V}$ in $z = 1$, zato je $\Delta G^{\circ\prime} \approx -21\,\mathrm{kJ/mol}$. Vitamin C se porablja namesto vitamina E.

:::simboli
\Delta G | sprememba Gibbsove proste energije (z $^{\circ\prime}$: biokemijska standardna, pH 7) | \Delta G = \Delta G^{\circ\prime} + RT\ln Q | kJ/mol | indeksi 1, 2, 3 označujejo reakcije
Q | razmerje koncentracij produktov in reaktantov | | – | koncentracije v mol/L
K | ravnotežna konstanta (z $'$: pri pH 7) | K' = e^{-\Delta G^{\circ\prime}/(RT)} | – | indeksi 1, 2, 3 označujejo reakcije
R | splošna plinska konstanta | | J/(mol\,K)
T | temperatura | | K
c_1 | koncentracija iona v citosolu | | mol/L
c_2 | koncentracija iona v sarkoplazemskem retikulumu | | mol/L
E | redukcijski potencial (z $^{\circ\prime}$: standardni pri pH 7) | E = E^{\circ\prime} + \frac{RT}{zF}\ln\frac{[\mathrm{oks}]}{[\mathrm{red}]} | V
\Delta E | razlika potencialov akceptorja in donorja | | V | akceptor minus donor
z | število prenesenih elektronov | | –
F | Faradayeva konstanta | | C/mol
J_+ | tok reakcije naprej | | mol/(L\,s)
J_- | tok reakcije nazaj | | mol/(L\,s)
e | osnova naravnega logaritma | | –
:::

<<RACUN
vrednost: -2.478*ln(19) | -7.3
vrednost: 0.25*1.65/2.25*10^-3 | 1.83*10^-4
vrednost: -30.5+2.577*ln(1.8333*10^-4) | -52.7
vrednost: -30.5+2.577*ln(0.4*6/0.9*10^-3) | -45.8
vrednost: exp(16.7/2.478) | 844.97
vrednost: 0.05*0.05/(845*0.95) | 3.1*10^-6
vrednost: -2*96.485*0.13 | -25.1
vrednost: -0.32+2.478/(2*96.485)*ln(2500) | -0.22
vrednost: -0.32+2.478/(2*96.485)*ln(500) | -0.24
vrednost: exp(12.6/2.478) | 161.5
vrednost: 9*8.2/(33*162) | 0.014
vrednost: 25*8.2/(17*162) | 0.074
vrednost: -30.5+2.577*ln(5*10^-6) | -62.0
vrednost: -30.5+2.577*ln(6*10^-4) | -49.6
vrednost: 1000/exp(49.62/5.155) | 0.066
vrednost: 2*2.577*ln(10^4) | 47.5
vrednost: -2*96.485*1.135 | -219
vrednost: -2*96.485*0.74 | -143
vrednost: -2*96.485*0.10 | -19.3
vrednost: -31.4+2.478*ln(1000) | -14.3
vrednost: -2*96.485*0.57 | -110
>>
