---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Obrat za infuzijske raztopine je imel onesnaženo vodo. Tehnolog je raztopino pretočil skozi filter s porami $0{,}22\,\mathrm{\mu m}$, ki zadrži bakterije. Test sterilnosti je bil brezhiben: v štirinajstih dneh ni zraslo nič. Kljub temu bi bolnik uro po infuziji dobil mrzlico in $39\,^\circ\mathrm{C}$.

Živega mikroba v steklenici ni. Kaj je torej sprožilo obrambo? Zapiši svojo domnevo, preden bereš naprej.

Uganko reši **prirojena imunost**. Ta ne preverja, ali je mikrob živ, temveč išče njegove molekule. Isti mehanizem razloži gnoj v rani in smrtno nevarno sepso.

## Razlaga

### 1. Kaj je prirojeno

**Definicija.** Prirojena imunost je obramba z receptorji, ki so v genomu zapisani v končni obliki. Deluje takoj ali v nekaj urah in se ob ponovnem stiku praviloma ne izboljša zaradi izbora specifičnih klonov.

| Lastnost | Prirojena | Pridobljena |
|---|---|---|
| receptorji | zarodno zapisani | nastanejo s preurejanjem genov |
| odziv | minute do ure | dnevi |
| klonski spomin | ne | da |
| celice | fagociti, mastociti, celice NK | limfociti B in T |

Prva ovira so epiteliji. Roževinasta plast kože, kisel pH, sluz, lizocim (cepi peptidoglikan) in **defenzini** (peptidi, ki luknjajo membrane) večino mikrobov ustavijo brez vnetja. Vse, kar sledi, se zgodi, ko ovira popusti.

### 2. Prepoznavanje vzorcev: receptorji PRR

Mikrob se hitro spreminja, receptor v genomu pa ne. Zato se splača prepoznavati le tisto, česar mikrob ne more opustiti.

**Definicija.** **PAMP** (z mikrobi povezan molekulski vzorec) je molekulska zgradba, ki je (1) skupna veliki skupini mikrobov, (2) zanje pomembna in (3) v zdravih gostiteljevih celicah odsotna ali na drugem mestu. **DAMP** je lastna molekula, ki se sprosti ali spremeni ob poškodbi, npr. zunajcelični ATP ali HMGB1. **PRR** je receptor za prepoznavanje vzorcev; veže PAMP ali DAMP.

| Receptor | Mesto | Vzorec |
|---|---|---|
| TLR4 (z MD-2) | površina | lipopolisaharid (LPS), po Gramu negativne bakterije |
| TLR2 s TLR1 ali TLR6 | površina | lipoproteini bakterij |
| TLR5 | površina | flagelin |
| TLR3, TLR7/8, TLR9 | endosom | dvoverižna RNA, enoverižna RNA, nemetilirani CpG v DNA |
| NOD1, NOD2 | citosol | delci peptidoglikana |
| RIG-I, cGAS | citosol | virusna RNA, DNA v citosolu |
| dektin-1 | površina | β-glukani gliv |

Poleg celičnih obstajajo **topni** receptorji v krvi: lektin, ki veže manozo (MBL), fikolini in C-reaktivni protein (CRP).

**Od vezave do odziva.** Dva TLR se ob vezavi združita v dimer. Adapter MyD88 (pri TLR3 namesto njega TRIF) sproži kinaze, te pa razgradnjo zaviralca IκB. Sproščeni dejavnik **NF-κB** vstopi v jedro in prižge gene za citokine TNF, IL-6 in pro-IL-1β. Virusna nukleinska kislina prek dejavnikov IRF sproži **interferone tipa I**, ki v sosednjih celicah zavrejo razmnoževanje virusov in okrepijo **celice NK**. Te ubijajo okužene celice, ki so izgubile molekule MHC razreda I.

IL-1β potrebuje še drugi signal: receptor NLRP3 zgradi **inflamasom**, ta aktivira kaspazo-1, ki odreže pro-IL-1β v delujočo obliko.

*Preizkus: je LPS mikrob? Ne, je molekula zunanje membrane. Ostane tudi po smrti bakterije in gre skozi filter.*

:::premisli
TLR9 prepozna DNA z nemetiliranimi zaporedji CpG in čaka v endosomu. Napovej, kaj bi se lahko zgodilo, če bi bil na površini celice.
---
Srečeval bi lastno DNA iz odmrlih celic. Tudi ta ima nekaj nemetiliranih CpG, zato bi grozilo vnetje brez okužbe in avtoimunost. V endosom pride predvsem DNA delcev, ki jih je celica požrla; tam jih kislina in encimi šele odprejo. Lega receptorja je del razlikovanja med svojim in tujim.
:::

### 3. Fagociti

**Definicija.** Fagocitoza je privzem delca, večjega od približno $0{,}5\,\mathrm{\mu m}$: celica ga s pomočjo aktinskega ogrodja objame z membrano. **Fagociti** so celice, specializirane zanjo:

- **makrofagi** živijo v tkivih, prvi opazijo vdor, izločajo citokine in počistijo ostanke;
- **nevtrofilci** krožijo v krvi, v tkivo pridejo prvi v velikem številu in po nekaj dneh odmrejo (gnoj);
- **monociti** iz krvi v tkivu dozorijo v makrofage ali dendritičnim podobne celice;
- **dendritične celice** požrejo malo, a antigen odnesejo v bezgavko in tako povežejo prirojeno imunost s pridobljeno.

Vsaka fagocitoza poteka v petih korakih:

1. **Kemotaksa:** celica sledi gradientu C5a, IL-8 ali bakterijskih formilnih peptidov.
2. **Vezava:** neposredno na PRR ali prek opsonina. **Opsonin** je molekula, ki prekrije delec in jo fagocit prepozna, npr. C3b (receptor CR1) in IgG (receptor Fc).
3. **Privzem:** psevdopodija se zlijeta, nastane **fagosom**.
4. **Zorenje:** fagosom se zlije z lizosomi v **fagolizosom**.
5. **Uboj in razgradnja.**

Orožje je dvojno. *Od kisika neodvisno* so lizocim, defenzini, proteaze in laktoferin, ki veže železo. *Od kisika odvisen* je **oksidativni izbruh**. Encim NADPH-oksidaza v membrani naredi superoksid, iz njega nastane vodikov peroksid, mieloperoksidaza pa iz peroksida in klorida hipoklorovo kislino:

$$\mathrm{NADPH + 2\,O_2 \to NADP^+ + 2\,O_2^{\cdot-} + H^+}$$

$$\mathrm{2\,O_2^{\cdot-} + 2\,H^+ \to H_2O_2 + O_2}$$

$$\mathrm{H_2O_2 + Cl^- + H^+ \to HOCl + H_2O}$$

Pri **kronični granulomatozni bolezni** NADPH-oksidaza ne deluje: fagociti mikrobe požrejo, nekaterih (npr. *S. aureus*, *Aspergillus*) pa ne ubijejo.

### 4. Koliko fagocitov je dovolj

Bakterije se delijo, fagociti jih pobirajo. Kdo zmaga?

**Izrek (kritična koncentracija).** Naj ima populacija $N$ bakterij stalno hitrost rasti $g > 0$, stalna koncentracija fagocitov naj bo $P$. Bakterije in fagociti so dobro premešani, fagociti niso nasičeni, zato je hitrost pobiranja $kPN$ s $k > 0$. Za $N(0) > 0$ se število bakterij zmanjšuje natanko tedaj, ko je $P > P_k$, kjer je

$$P_k = \frac{g}{k}$$

**Dokaz.** Bilanca je diferencialna enačba

$$\frac{dN}{dt} = (g - kP)\,N$$

Oklepaj $r = g - kP$ je po predpostavki konstanten, zato je rešitev $N(t) = N(0)\,e^{rt}$ in $N(t) > 0$. Funkcija pada natanko tedaj, ko je $r < 0$, torej ko je $P > g/k$. $\blacksquare$

Število bakterij $N(0)$ v pogoju ne nastopa: odloča *koncentracija fagocitov*, ne razmerje med njimi in bakterijami. Izrek odpove, ko je bakterij toliko, da so fagociti nasičeni.

Preveri napoved na skici: poišči koncentracijo, pri kateri se črta obrne navzdol, nato zmanjšaj začetno število bakterij in poglej, ali se meja premakne.

:::skica fagociti/okuzba
opis: Interaktivna skica s podatki Primera 3. Zgoraj je lestvica koncentracije nevtrofilcev z mejo 385 000 na mililiter, spodaj število bakterij v šestih urah v logaritemski lestvici. Na začetku je izbran bolnik s 150 000 nevtrofilci na mililiter in 100 000 bakterijami: bakterije se podvojijo v 147 minutah. Učenec spreminja koncentracijo nevtrofilcev in začetno število bakterij. Pri zdravem človeku s 4 milijoni nevtrofilcev na mililiter se število bakterij v 96 minutah zmanjša tisočkrat. Če je bakterij na začetku stokrat manj, se črta le premakne navzdol, meja pa ostane ista.
:::

*Preizkus: kaj se zgodi pri $P = P_k$? Rast in pobiranje se izravnata, $N$ ostane enak.*

### 5. Vnetje: kako fagociti pridejo na kraj

**Definicija.** Akutno vnetje je hiter odziv prekrvljenega tkiva na okužbo ali poškodbo, ki na mesto pripelje plazemske beljakovine in levkocite. Klasični znaki so rdečina, toplota, oteklina, bolečina in izguba funkcije.

**Citokini** so majhne signalne beljakovine, s katerimi se celice imunskega sistema sporazumevajo; **kemokini** so citokini, ki celice privabljajo. Sproščajo jih makrofagi, mastociti, v koži pa tudi keratinociti.

| Signal | Glavni učinek |
|---|---|
| histamin, prostaglandini | širjenje arteriol; histamin poveča prepustnost venul |
| TNF, IL-1β | aktivacija endotelija, vročina |
| IL-6 | jetra izdelajo beljakovine akutne faze (CRP) |
| IL-8 (CXCL8) | privabi nevtrofilce |
| IL-10, lipoksini | utišanje vnetja |

Histamin sprostijo mastociti. Razširjene arteriole dajo rdečino in toploto, uhajanje plazme oteklino, prostaglandini in bradikinin bolečino.

Nevtrofilec zapusti žilo v štirih korakih: **kotaljenje** po selektinih (šibke vezi), **aktivacija** s kemokinom, **trdna pritrditev** integrinov na ICAM-1 (beljakovino na površini endotelija) in **prehod** med endotelijskimi celicami.

Citokini delujejo tudi na daljavo. V hipotalamusu sprožijo nastanek prostaglandina E₂, ki zviša nastavljeno telesno temperaturo; zato ibuprofen vročino zniža. Če TNF preplavi ves krvni obtok, se žile razširijo povsod, tlak pade: to je pot v septični šok.

Vnetje se mora končati: nevtrofilci odmrejo z apoptozo, makrofagi jih požrejo in preklopijo na IL-10 ter celjenje. Kadar vzrok ostane, sledi kronično vnetje.

*Preizkus: ali vnetje zahteva mikrobe? Ne, dovolj so DAMP iz poškodovanih celic, npr. po opeklini.*

### 6. Komplement

**Definicija.** Komplement je sistem več kot 30 beljakovin plazme in membran; mnoge so neaktivni **zimogeni**, ki se aktivirajo z zaporednimi cepitvami. Tri poti vodijo do istega koraka: cepitve C3.

:::risba skica
opis: Shema komplementa od zgoraj navzdol. Zgoraj so tri poti: klasična (protitelo in C1q), lektinska (MBL in MASP) in alternativna (C3b in faktor B). Puščice vseh treh vodijo v C3-konvertazo, ki C3 cepi na C3a in C3b. Od tam vodijo tri puščice do učinkov: vnetje (C3a, C5a), opsonizacija (C3b) in pora MAC (C5b do C9).
območje: 0; 0 .. 20; 13
pravokotnik: 0,3; 10 .. 6,3; 12,6 | modra
pravokotnik: 7; 10 .. 13; 12,6 | modra
pravokotnik: 13,7; 10 .. 19,7; 12,6 | modra
napis: 3,3; 11,9 | klasična | sredina
napis: 3,3; 10,7 | IgG, C1q | sredina
napis: 10; 11,9 | lektinska | sredina
napis: 10; 10,7 | MBL, MASP | sredina
napis: 16,7; 11,9 | alternativna | sredina
napis: 16,7; 10,7 | C3b, B, D | sredina
puščica: 3,3; 10 -> 7; 8,1
puščica: 10; 10 -> 10; 8,1
puščica: 16,7; 10 -> 13; 8,1
pravokotnik: 5; 5,4 .. 15; 8 | oranžna
napis: 10; 7,3 | C3-konvertaza | sredina
napis: 10; 6,1 | C3 → C3a + C3b | sredina
puščica: 7; 5,4 -> 3,3; 3,1
puščica: 10; 5,4 -> 10; 3,1
puščica: 13; 5,4 -> 16,7; 3,1
pravokotnik: 0,3; 0,4 .. 6,3; 3 | zelena
pravokotnik: 7; 0,4 .. 13; 3 | zelena
pravokotnik: 13,7; 0,4 .. 19,7; 3 | zelena
napis: 3,3; 2,3 | vnetje | sredina
napis: 3,3; 1,1 | C3a, C5a | sredina
napis: 10; 2,3 | opsonizacija | sredina
napis: 10; 1,1 | C3b | sredina
napis: 16,7; 2,3 | pora MAC | sredina
napis: 16,7; 1,1 | C5b–C9 | sredina
:::

- **Klasična pot:** C1q se veže na IgM ali IgG na antigenu (tudi na CRP). Proteaza C1s cepi C4 in C2; nastane konvertaza C4b2b (v starejših učbenikih C4b2a).
- **Lektinska pot:** MBL ali fikolin prepozna mikrobne sladkorje, proteaza MASP-2 cepi ista C4 in C2.
- **Alternativna pot:** C3 v plazmi počasi hidrolizira sam od sebe. C3b na površini veže faktor B, faktor D ga cepi, nastane konvertaza C3bBb; stabilizira jo properdin.

Ob cepitvi se v C3b razkrije reaktivna **tioestrska vez**, ki se v delčku sekunde kovalentno veže na bližnjo površino ali pa hidrolizira. Učinek zato ostane tam, kjer se je začel. Vsak vezani C3b lahko postane del nove konvertaze: to je **ojačevalna zanka**.

Še en C3b spremeni C3-konvertazo v C5-konvertazo. C5b zbere C6, C7, C8 in več C9 v **kompleks, ki napade membrano (MAC)**. Ta naredi poro v bakterijah, posebno po Gramu negativnih; debel peptidoglikan po Gramu pozitivnih ga ustavi, zato proti njim šteje predvsem opsonizacija. C5a je najmočnejši kemoatraktant sistema.

Lastne celice varujejo **regulatorji**: DAF (CD55) razdira konvertaze, faktor H z encimom faktorjem I razgradi C3b, CD59 prepreči vgradnjo C9, C1-inhibitor ustavi C1.

:::premisli
Pri neki bolezni eritrociti zaradi mutacije v krvotvorni celici izgubijo DAF in CD59. Bakterij v krvi ni. Napovej, kaj se zgodi in od kod sploh pride C3b.
---
C3b nastaja stalno po alternativni poti, zaradi spontane hidrolize C3. Brez DAF se na eritrocitih kopičijo konvertaze, brez CD59 se zgradi MAC, zato eritrociti v žilah počijo in v urinu je hemoglobin. To je paroksizmalna nočna hemoglobinurija; zdravijo jo tudi s protitelesi proti C5.
:::

Zdaj je rešena tudi uganka iz uvoda. LPS odmrlih bakterij je šel skozi filter, v krvi ga je zaznal TLR4 na monocitih, NF-κB je prižgal TNF, IL-1β in IL-6, hipotalamus je dvignil temperaturo. Takim snovem pravimo **pirogeni**.

## Rešeni primeri

### Primer 1: ali serija sme iz obrata

Bolnik z maso $70\,\mathrm{kg}$ dobi v eni uri $500\,\mathrm{mL}$ infuzije. Meritev pokaže $0{,}25\,\mathrm{EU/mL}$ endotoksina (LPS; EU je enota njegove aktivnosti). Meja je $5\,\mathrm{EU}$ na kilogram na uro. Ali je serija varna in kolikšna koncentracija bi bila še dovoljena?

**Podatki:** $m = 70\,\mathrm{kg}$, $V = 500\,\mathrm{mL}$ v $1\,\mathrm{h}$, $c = 0{,}25\,\mathrm{EU/mL}$, meja $D_m = 5\,\mathrm{EU\,kg^{-1}\,h^{-1}}$
**Iščemo:** odmerek $D$ in mejno koncentracijo $c_m$

:::formula
$D = \dfrac{c\,V}{m\,t}$, $\quad c_m = \dfrac{D_m\,m\,t}{V}$
:::

**Rešitev:**

1. V eni uri bolnik prejme $0{,}25 \cdot 500 = 125\,\mathrm{EU}$.
2. Na kilogram: $125/70 \approx 1{,}8\,\mathrm{EU\,kg^{-1}\,h^{-1}}$, kar je manj od $5$.
3. Meja za to infuzijo:

   $$\dfrac{5 \cdot 70}{500} = 0{,}7\,\mathrm{EU/mL}$$

4. Odgovor: serija je pod mejo; dovoljeno bi bilo do $0{,}7\,\mathrm{EU/mL}$.

### Primer 2: sterilno, a nevarno

Onesnažena raztopina iz uvoda je imela $2{,}0 \cdot 10^5$ bakterij *E. coli* na mililiter. Vse so razpadle, filter je zadržal celične ostanke, LPS pa je v celoti prešel. Ena bakterija ima približno $2{,}0 \cdot 10^6$ molekul LPS z molsko maso okoli $10\,000\,\mathrm{g/mol}$; $1\,\mathrm{EU}$ ustreza približno $100\,\mathrm{pg}$. Koncentracija bakterij in popoln prehod LPS sta modelska podatka, število in masa molekul pa sta reda velikosti za *E. coli*. Kolikokrat je presežena meja $0{,}7\,\mathrm{EU/mL}$?

**Podatki:** $n_b = 2{,}0 \cdot 10^5\,\mathrm{mL^{-1}}$, $n_L = 2{,}0 \cdot 10^6$, $M = 10\,000\,\mathrm{g/mol}$, $1\,\mathrm{EU} \approx 100\,\mathrm{pg}$
**Iščemo:** koncentracijo endotoksina in razmerje z mejo

:::formula
$m_1 = \dfrac{n_L\,M}{N_A}$, $\quad \gamma = n_b\,m_1$
:::

**Rešitev:**

1. LPS ene bakterije:

   $$m_1 = \frac{2{,}0 \cdot 10^6 \cdot 10^4}{6{,}022 \cdot 10^{23}} \approx 3{,}32 \cdot 10^{-14}\,\mathrm{g}$$

   To je $33\,\mathrm{fg}$.
2. Na mililiter:

   $$\gamma = 2{,}0 \cdot 10^5 \cdot 3{,}32 \cdot 10^{-14} = 6{,}64 \cdot 10^{-9}\,\mathrm{g/mL}$$

   To je $6{,}64\,\mathrm{ng}$ oziroma $6640\,\mathrm{pg}$.
3. V enotah aktivnosti: $6640/100 = 66{,}4\,\mathrm{EU/mL}$.
4. Razmerje: $66{,}4/0{,}7 \approx 95$.
5. Odgovor: meja je presežena približno $95$-krat, čeprav ni nobene žive bakterije. Obrat mora endotoksin odstraniti posebej, npr. z destilacijo ali ultrafiltracijo.

### Primer 3: bolnik z malo nevtrofilci

Bakterija se v tkivu podvoji v $90\,\mathrm{min}$. Konstanta pobiranja je $k = 2{,}0 \cdot 10^{-8}\,\mathrm{mL\,min^{-1}}$ na nevtrofilec (izmerjeno v suspenziji zunaj telesa; vzamemo, da velja tudi v tkivu in da je tam nevtrofilcev toliko kot v krvi). (a) Izračunaj kritično koncentracijo. (b) Kaj se dogaja z okužbo pri bolniku po kemoterapiji s $P = 1{,}5 \cdot 10^5\,\mathrm{mL^{-1}}$? (c) V kolikšnem času zdrav človek s $P = 4{,}0 \cdot 10^6\,\mathrm{mL^{-1}}$ zmanjša število bakterij $1000$-krat?

**Podatki:** $t_2 = 90\,\mathrm{min}$, $k = 2{,}0 \cdot 10^{-8}\,\mathrm{mL\,min^{-1}}$, obe koncentraciji $P$
**Iščemo:** $P_k$; podvojitveni čas pri bolniku; čas za $1000$-kratno zmanjšanje

:::formula
$g = \dfrac{\ln 2}{t_2}$, $\quad P_k = \dfrac{g}{k}$, $\quad r = g - kP$
:::

**Rešitev:**

1. Hitrost rasti:

   $$g = \dfrac{\ln 2}{90} \approx 0{,}00770\,\mathrm{min^{-1}}$$

2. (a) Kritična koncentracija:

   $$P_k = \frac{0{,}00770}{2{,}0 \cdot 10^{-8}} = 3{,}85 \cdot 10^5\,\mathrm{mL^{-1}}$$
3. (b) Pobiranje in neto hitrost:

   $$kP = 2{,}0 \cdot 10^{-8} \cdot 1{,}5 \cdot 10^5 = 0{,}0030\,\mathrm{min^{-1}}$$

   $$r = 0{,}0077 - 0{,}0030 = 0{,}0047\,\mathrm{min^{-1}}$$

   Ker je $r > 0$, okužba raste, podvoji se v $(\ln 2)/0{,}0047 \approx 147\,\mathrm{min}$.
4. (c) Pri zdravem človeku:

   $$r = 0{,}0077 - 0{,}0800 = -0{,}0723\,\mathrm{min^{-1}}$$
5. Iz $e^{rt} = 1/1000$ sledi

   $$t = \dfrac{\ln 1000}{0{,}0723} \approx 96\,\mathrm{min}$$

6. Odgovor: kritična koncentracija je okoli $3{,}9 \cdot 10^5\,\mathrm{mL^{-1}}$. Bolnik je pod njo, zato fagociti okužbo le upočasnijo; zdrav človek jo počisti v dobri uri in pol. Model razloži, zakaj zdravniki pod približno $5 \cdot 10^5\,\mathrm{mL^{-1}}$ govorijo o hudi nevtropeniji.

### Primer 4: zdaj ti

Laboratorij meri dve celotni poti komplementa: CH50 (klasična pot do lize) in AH50 (alternativna pot do lize). Bolnica s ponavljajočimi se meningokoknimi okužbami ima oba testa enaka nič, koncentracija C3 pa je normalna in C3b na bakterijah nastaja. Kje je okvara?

**Podatki:** CH50 $= 0$, AH50 $= 0$, C3 normalen, opsonizacija poteka
**Iščemo:** manjkajoči del komplementa in razlago okužb

:::formula
Okvara samo CH50: C1, C4 ali C2. Okvara samo AH50: faktor B, D ali properdin. Okvara obeh: skupni del poti.
:::

**Rešitev:**

1. Oba testa sta nič, zato okvara ni v začetku ene same poti, ampak v skupnem delu: C3 ali C5–C9.
2. Nadaljuj z izločanjem in razloži, zakaj prav meningokok.

:::premisli
Katera od obeh skupin ostane in kaj bolnica še zmore, česa pa ne?
---
C3 deluje, zato manjka ena od komponent C5–C9 in MAC ne nastane. Opsonizacija s C3b ostane, zato je večina okužb pod nadzorom. *Neisseria* je po Gramu negativna in se fagocitozi dobro izmika, zato je zanjo liza z MAC ključna.
:::

## Pogoste napake

- **»Sterilno pomeni varno.«** Sklep izhaja iz tega, da so za bolezen krive le žive celice. PRR prepozna molekulo: LPS sproži vročino tudi brez bakterij. Preveriti je treba oboje, sterilnost in pirogene.
- **»PRR prepozna točno določeno vrsto bakterije.«** To je zamenjava s protitelesi. PRR veže vzorec, skupen celim skupinam mikrobov.
- **»Komplement deluje le s protitelesi.«** Protitelesa potrebuje večinoma klasična pot. Lektinska in alternativna stečeta brez njih.
- **»Glavna naloga komplementa je luknjanje.«** Okvara C3 je hujša od okvare C9, saj se izgubijo opsonizacija, večina vnetnih signalov in MAC hkrati.
- **»Vnetje je isto kot okužba.«** Sprožijo ga tudi DAMP; opeklina od sonca je vneta brez mikrobov.

## Povzetek

- **Prirojena imunost** je hitra, z zarodno zapisanimi receptorji in brez klonskega spomina.
- **PRR** vežejo PAMP (mikrobni vzorec) ali DAMP (znak poškodbe): TLR4 veže LPS, TLR9 DNA s CpG v endosomu.
- **Signal:** TLR, MyD88, NF-κB, nato TNF, IL-1β in IL-6; virusi sprožijo interferone tipa I.
- **Fagociti** so makrofagi, nevtrofilci, monociti in dendritične celice; ubijajo z encimi in oksidativnim izbruhom.
- **Kritična koncentracija:** okužba upada, ko je fagocitov več kot

$$P_k = \frac{g}{k}$$

- **Vnetje** pripelje plazmo in levkocite: kotaljenje, aktivacija, pritrditev, prehod.
- **Komplement** ima tri poti in skupno cepitev C3: C3b opsonizira, C3a in C5a sprožata vnetje, C5b–C9 je pora MAC.

## Za izpit

Znati moraš povedati:

- definicije: prirojena imunost, PAMP, DAMP, PRR, opsonin, citokin, akutno vnetje, zimogen;
- pet razredov PRR z mestom in vzorcem ter pot TLR4 do NF-κB;
- korake fagocitoze in reakcije oksidativnega izbruha;
- izrek o kritični koncentraciji fagocitov z vsemi predpostavkami in dokazom;
- znake vnetja z vzrokom ter štiri korake izstopa levkocita iz žile;
- tri poti komplementa, obe konvertazi, učinke in regulatorje.

### Naloga 1

Konvertaza C3bBb cepi C3 po Michaelis-Mentenovi enačbi s $k_{kat} = 1{,}8\,\mathrm{s^{-1}}$ in $K_M = 5{,}8\,\mathrm{\mu mol/L}$. V plazmi je $1{,}2\,\mathrm{g/L}$ C3 z molsko maso $185\,000\,\mathrm{g/mol}$. Konvertaza razpada eksponentno z razpolovnim časom $90\,\mathrm{s}$. (a) Koliko molekul C3 povprečno razcepi ena konvertaza? (b) Na bakterijo se veže $10\,\%$ nastalega C3b, polovica vezanega naredi novo konvertazo. Na lastni celici zaradi DAF in faktorja H konvertazo naredi le $5\,\%$ vezanega C3b, njen razpolovni čas pa je $9\,\mathrm{s}$. Za obe površini izračunaj, koliko novih konvertaz da ena (faktor $R$), in razloži izid. (c) Pri kateri koncentraciji C3 se zanka na bakteriji neha širiti? Podatki $k_{kat}$, $K_M$ in $90\,\mathrm{s}$ so blizu izmerjenim za čisto konvertazo; deleži vezanega C3b in $9\,\mathrm{s}$ so modelski podatki.

**Rešitev:**

1. Koncentracija:

   $$S = \frac{1{,}2}{185\,000} \approx 6{,}49 \cdot 10^{-6}\,\mathrm{mol/L}$$

   To je $6{,}49\,\mathrm{\mu mol/L}$.
2. Hitrost ene konvertaze:

   $$v = \dfrac{1{,}8 \cdot 6{,}49}{5{,}8 + 6{,}49} \approx 0{,}950\,\mathrm{s^{-1}}$$

3. Delež še delujočih konvertaz je $e^{-t/\tau}$, kjer je $\tau = 90/\ln 2 \approx 129{,}8\,\mathrm{s}$. Povprečno število cepitev je $\int_0^\infty v\,e^{-t/\tau}\,dt$, torej $v\tau$.
4. (a) $0{,}950 \cdot 129{,}8 \approx 123$ molekul C3.
5. (b) Bakterija: $R = 123 \cdot 0{,}10 \cdot 0{,}50 \approx 6{,}2$.
6. Lastna celica: življenjski čas je $10$-krat krajši, zato je cepitev le $12{,}3$:

   $$R = 12{,}3 \cdot 0{,}10 \cdot 0{,}05 \approx 0{,}062$$
7. Pri $R > 1$ število konvertaz raste kot $R^n$ (po štirih krogih na bakteriji z nezaokroženim $R$ že okoli $1450$), pri $R < 1$ zanka ugasne. Regulatorji torej ne preprečijo prvega C3b, ampak verižno širjenje.
8. (c) Meja $R = 1$ zahteva $v\tau = 1/(0{,}10 \cdot 0{,}50) = 20$ cepitev, torej $v = 20/129{,}8 \approx 0{,}154\,\mathrm{s^{-1}}$.
9. Iz Michaelis-Mentenove enačbe:

   $$S = \frac{0{,}154 \cdot 5{,}8}{1{,}8 - 0{,}154} \approx 0{,}54\,\mathrm{\mu mol/L}$$
10. Odgovor: (a) okoli $123$; (b) $6{,}2$ na bakteriji in $0{,}062$ na lastni celici; (c) pod približno $0{,}54\,\mathrm{\mu mol/L}$, to je $8\,\%$ običajne koncentracije.

### Naloga 2

Natančno definiraj PAMP in opsonin. Opiši verigo dogodkov od vstopa po Gramu negativne bakterije v kožo do njenega uboja v nevtrofilcu. Nato utemelji, v katerem koraku se veriga ustavi pri bolniku A, ki nima integrinov β₂ (CD18), in pri bolniku B brez delujoče NADPH-oksidaze, ter kako ju ločiš po krvni sliki in gnoju.

**Rešitev:**

1. PAMP je zgradba, skupna veliki skupini mikrobov, zanje pomembna in v zdravih gostiteljevih celicah odsotna ali na drugem mestu. Opsonin je molekula, ki prekrije delec in jo prepozna receptor fagocita.
2. LPS se veže na TLR4 tkivnega makrofaga, prek MyD88 se aktivira NF-κB, nastanejo TNF, IL-1β in IL-8. Alternativna pot hkrati prekrije bakterijo s C3b in sprosti C5a.
3. TNF in IL-1β na endoteliju izzoveta selektine in ICAM-1. Nevtrofilec se kotali, IL-8 aktivira integrine, ti se trdno vežejo na ICAM-1, celica preide steno in sledi C5a.
4. CR1 prepozna C3b, nastane fagosom, nato fagolizosom; NADPH-oksidaza, H₂O₂ in HOCl skupaj z encimi bakterijo ubijejo.
5. Bolnik A: kotaljenje poteka, trdne pritrditve ni. Nevtrofilci ostanejo v krvi, zato jih je v njej zelo veliko, v rani pa ni gnoja.
6. Bolnik B: nevtrofilci pridejo in požrejo, a nekaterih mikrobov ne ubijejo. Gnoj nastaja, telo okužbo obda z granulomi.
7. Odgovor: pri A odpove trdna pritrditev (veliko nevtrofilcev v krvi, brez gnoja), pri B uboj v fagolizosomu (gnoj in granulomi).

## Drugače: Na sliki

:::risba skica
opis: Prerez žile in tkiva. Zgoraj je kri, pod njo vrsta endotelijskih celic, spodaj tkivo z bakterijo. Nevtrofilec je narisan štirikrat od leve proti desni: 1 kotaljenje ob steni, 2 aktivacija, 3 trdna pritrditev ob steni, 4 prehod v tkivo med dvema celicama. Od četrtega položaja vodi puščica proti bakteriji, od koder prihaja C5a.
območje: 0; 0 .. 20; 11
napis: 2; 10,3 | kri | sredina
pravokotnik: 0,2; 5 .. 4,8; 5,9 | siva polno
pravokotnik: 5; 5 .. 9,6; 5,9 | siva polno
pravokotnik: 9,8; 5 .. 14,4; 5,9 | siva polno
pravokotnik: 16; 5 .. 19,8; 5,9 | siva polno
krog: 2,4; 7,2 | 1,1 | modra
krog: 7,2; 7,2 | 1,1 | modra
krog: 12; 7,1 | 1,1 | modra
krog: 15,2; 4 | 1,1 | modra
napis: 2,4; 7,2 | 1 | sredina
napis: 7,2; 7,2 | 2 | sredina
napis: 12; 7,1 | 3 | sredina
napis: 15,2; 4 | 4 | sredina
puščica: 3,7; 7,2 -> 5,9; 7,2
puščica: 8,5; 7,2 -> 10,7; 7,2
puščica: 13,1; 7 -> 15,2; 5,2
puščica: 14,1; 3,5 -> 9,2; 2
krog: 7,8; 1,7 | 0,9 | rdeča
napis: 4; 1,7 | bakterija | sredina
napis: 2; 4 | tkivo | sredina
podnapis: 1 kotaljenje (selektini), 2 aktivacija (IL-8), 3 trdna pritrditev (integrini), 4 prehod in kemotaksa (C5a)
:::

Sliko beri kot tok celic: vsak korak je pogoj za naslednjega. Brez selektinov plavajo mimo, brez integrinov se kotalijo in odplavajo.

## Drugače: Bolj natančno

**Nasičenje fagocitov.** En fagocit na uro požre omejeno število bakterij. Če je hitrost pobiranja $\dfrac{kPN}{1 + N/K}$, je pogoj za upad števila bakterij odvisen tudi od $N$:

$$P > \frac{g}{k}\left(1 + \frac{N}{K}\right)$$

Pri majhnem $N$ dobimo izrek iz razlage. Pri velikem odmerku pa okužba uide tudi pri številu fagocitov, ki bi majhen odmerek počistilo. Zato pomaga čiščenje rane: zmanjša $N$, ne da bi spremenilo $P$.

**Brez spomina, a ne brez sledi.** Po nekaterih dražljajih (npr. cepivu BCG) se monociti več mesecev odzivajo močneje zaradi epigenetskih sprememb. To je **trenirana imunost**: ni klonska in ni vezana na en antigen.

## Drugače: Uporaba v stroki

- **Farmacevtska proizvodnja.** Endotoksin v infuzijah in vodi za injekcije merijo s testom LAL, ki izkorišča prirojeno imunost ostvarja: izvleček njegovih krvnih celic se ob LPS strdi. Zamenjuje ga rekombinantni faktor C, ena od beljakovin iste kaskade. Steklovino pred polnjenjem segrevajo na okoli $250\,^\circ\mathrm{C}$, ker običajno avtoklaviranje LPS ne uniči zanesljivo.
- **Biotehnologija.** Beljakovina, pridobljena v *E. coli*, je po razbitju celic onesnažena z LPS. Odstranijo ga npr. z ionsko izmenjevalno kromatografijo, saj je močno negativno nabit.
- **Laboratorijska diagnostika.** CRP v krvi naraste v nekaj urah po začetku vnetja, zato z njim spremljajo potek bolezni in uspeh zdravljenja. Ob sumu na okvaro komplementa izmerijo CH50, AH50, C3 in C4.
- **Klinična medicina.** Ekulizumab, protitelo proti C5, zavre nastanek MAC pri paroksizmalni nočni hemoglobinuriji. Bolnika pred zdravljenjem praviloma cepijo proti meningokokom; razlog poznaš iz Primera 4.
- **Dermatologija in cepiva.** Imikvimod v kremi aktivira TLR7 in z vnetjem odstranjuje virusne bradavice in aktinične keratoze. Nekatera cepiva vsebujejo razstrupljen del LPS, ki prek TLR4 okrepi odziv.

## Preveri se

? Katera trditev o receptorjih PRR drži?
- Vsak makrofag ima PRR za en sam antigen.
~ To velja za receptor posameznega limfocita. Makrofag ima hkrati veliko vrst PRR.
+ PRR so zapisani v genomu v končni obliki in prepoznajo vzorce, skupne skupinam mikrobov.
- PRR se vežejo samo na žive mikrobe.
~ PRR veže molekulo. LPS mrtve bakterije sproži enak odziv.
- PRR so samo na površini celice.
~ TLR9 je v endosomu, NOD2 in cGAS sta v citosolu.
> Zarodno zapisani receptorji za skupne vzorce so razlog, da se odziv začne takoj.

? Graf kaže hitrost spreminjanja števila bakterij $r = g - kP$ v odvisnosti od koncentracije nevtrofilcev. V kolikšnem času (v minutah) se bakterije podvojijo pri bolniku z $2{,}5 \cdot 10^5$ nevtrofilci na mililiter?
:::risba graf
opis: Padajoča premica. Vodoravna os je koncentracija nevtrofilcev v sto tisoč na mililiter, navpična hitrost r v tisočinkah na minuto. Premica gre skozi točki (0; 10) in (5; 0) ter naprej pod os.
x: 0 .. 8 | 1 | P (10^5/mL)
y: -6 .. 12 | 2 | r (10^-3/min)
f: 10-2*x | modra debelo
točka: 0; 10
točka: 5; 0
:::
= 139 | 3
~ 69 | Vzel si vrednost pri $P = 0$, torej rast brez nevtrofilcev.
~ 200 | To je $1/r$; za podvojitev potrebuješ $\ln 2/r$.
> Z grafa: $r = 5 \cdot 10^{-3}\,\mathrm{min^{-1}}$, zato je $t = \dfrac{\ln 2}{0{,}005} \approx 139\,\mathrm{min}$. Bolnik je pod kritično koncentracijo $5 \cdot 10^5\,\mathrm{mL^{-1}}$.

? Študent opiše uboj bakterije. Kateri korak je napačen? (1) C3b se kovalentno veže na bakterijo. (2) Nevtrofilec C3b prepozna z receptorjem CR1. (3) Fagosom se zlije z lizosomi. (4) NADPH-oksidaza iz kisika in klorida naredi HOCl.
- korak 1
~ Pravilno: tioestrska vez v C3b se odpre in veže na površino.
- korak 2
~ Pravilno: C3b je opsonin, CR1 njegov receptor.
- korak 3
~ Pravilno: tako nastane fagolizosom.
+ korak 4
> NADPH-oksidaza naredi superoksid. HOCl nastane šele iz H₂O₂ in klorida z mieloperoksidazo.

? Primerjaj klasično in alternativno pot komplementa. Kaj je pravilno?
- Samo klasična pot pripelje do MAC.
~ Obe poti cepita C3 in nato C5, zato obe končata z MAC.
- Alternativna pot potrebuje protitelesa, klasična ne.
~ Ravno obratno: klasična se začne predvsem s C1q na protitelesu.
+ Začneta se različno, združita se pri cepitvi C3 in imata isti končni del.
- Klasična pot je del pridobljene imunosti, zato C3 ne uporablja.
~ Klasično pot pogosto sprožijo protitelesa, a tudi ona cepi C3.
> Različna sta sprožilec in sestava konvertaze (C4b2b ali C3bBb), C3 in C5–C9 pa so skupni.

? Po celem dnevu na soncu je koža pordela, topla in boleča, mikrobov v njej ni. Kaj je sprožilo vnetje?
- Skrita bakterijska okužba, saj brez mikrobov vnetja ni.
~ Vnetje ni isto kot okužba: sproži ga tudi poškodba tkiva.
- Protitelesa proti sončni svetlobi.
~ Svetloba ni antigen, odziv v nekaj urah pa je prehiter za nova protitelesa.
+ Poškodovani keratinociti sprostijo DAMP in citokine, ti razširijo žile.
- UV-žarki se neposredno vežejo na TLR4.
~ TLR4 veže molekule, npr. LPS. Žarki delujejo prek poškodbe celic.
> UV-svetloba poškoduje celice; DAMP, prostaglandini in citokini, kot sta IL-1 in TNF, povzročijo rdečino, toploto in bolečino.

:::simboli
N | število bakterij | N(t) = N(0)\,e^{rt} | –
t | čas | | min
g | hitrost rasti bakterij | g = \frac{\ln 2}{t_2} | min^{-1}
t_2 | podvojitveni čas bakterij | t_2 = \frac{\ln 2}{g} | min
k | konstanta pobiranja na en fagocit | | mL\,min^{-1}
P | koncentracija fagocitov | | mL^{-1}
P_k | kritična koncentracija fagocitov | P_k = \frac{g}{k} | mL^{-1}
R | število novih konvertaz na eno konvertazo | | – | nad 1 se zanka širi
S | koncentracija C3 | | \mu mol/L
v | hitrost cepitve C3 na eno konvertazo | v = \frac{k_{kat}\,S}{K_M + S} | s^{-1}
r | neto hitrost spreminjanja števila bakterij | r = g - kP | min^{-1} | negativna, ko okužba upada
K | število bakterij, pri katerem je pobiranje na pol nasičeno | | –
D | odmerek endotoksina na kilogram na uro | D = \frac{c\,V}{m\,t} | EU\,kg^{-1}\,h^{-1}
D_m | dovoljeni odmerek endotoksina | | EU\,kg^{-1}\,h^{-1}
c | koncentracija endotoksina | | EU/mL
c_m | dovoljena koncentracija endotoksina | c_m = \frac{D_m\,m\,t}{V} | EU/mL
V | prostornina infuzije | | mL
m | masa bolnika | | kg
m_1 | masa LPS ene bakterije | m_1 = \frac{n_L\,M}{N_A} | g
n_L | število molekul LPS na bakterijo | | –
n_b | število bakterij na mililiter | | mL^{-1}
M | molska masa LPS | | g/mol
N_A | Avogadrova konstanta | | mol^{-1}
\gamma | masna koncentracija LPS | \gamma = n_b\,m_1 | g/mL
:::

<<RACUN
vrednost: 0.25*500/70 | 1.8
vrednost: 5*70/500 | 0.7
vrednost: 2*10^6*10^4/(6.022*10^23) | 3.32*10^(-14)
vrednost: 2*10^5*3.32*10^(-14)/(100*10^(-12)) | 66.4
vrednost: 66.4/0.7 | 94.9
vrednost: ln(2)/90 | 0.00770
vrednost: ln(2)/90/(2*10^(-8)) | 3.85*10^5
vrednost: ln(2)/(0.0077-0.0030) | 147.5
vrednost: ln(1000)/0.0723 | 95.5
vrednost: 1.8*6.486/(5.8+6.486) | 0.950
vrednost: 0.950*90/ln(2) | 123.4
vrednost: 123*0.1*0.5 | 6.2
vrednost: 12.3*0.1*0.05 | 0.062
vrednost: 0.154*5.8/(1.8-0.154) | 0.54
vrednost: ln(2)/0.005 | 138.6
kemija: H2O2 + Cl^- + H^+ -> HClO + H2O
>>
