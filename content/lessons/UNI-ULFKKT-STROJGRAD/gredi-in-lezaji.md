---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Statistika Lieblein in Zelen sta leta 1956 obdelala preskuse krogličnih ležajev do odpovedi. Iz njunega članka izhaja niz 23 trajanj, ki ga učbeniki pogosto navajajo. Enaki ležaji so tekli pod enako obremenitvijo; diagram kaže, koliko milijonov vrtljajev so zdržali:

:::risba stolpci
opis: Stolpčni diagram trajanja 23 enakih krogličnih ležajev v milijonih vrtljajev. Od 0 do 25: 1 ležaj, od 25 do 50: 6, od 50 do 75: 8, od 75 do 100: 3, od 100 do 125: 2, od 125 do 150: 2, od 150 do 175: 1.
stolpec: 0–25 | 1
stolpec: 25–50 | 6
stolpec: 50–75 | 8
stolpec: 75–100 | 3
stolpec: 100–125 | 2
stolpec: 125–150 | 2
stolpec: 150–175 | 1
os: število ležajev
korak: 2
podnapis: Vodoravno: vrtljaji do poškodbe, v milijonih
:::

Prvi je odpovedal po $17{,}9$ milijona vrtljajev, zadnji po $173{,}4$ milijona, skoraj desetkrat pozneje. Primerjava napetosti z mejo tečenja tega ne pojasni: ležaji so bili enaki, obremenitev enaka, in nobeden ni odpovedal takoj. (Skupina je imela 25 ležajev, dva so izločili. Poznejši pregled podatkov je pokazal, da tudi med 23 zapisanimi niso vsi odpovedali zaradi utrujanja. Za naš namen zadošča velik raztros.)

Podobno se vede gred. Pogonska gred tračnega transporterja lahko brezhibno teče mesece, nato pa se zlomi, čeprav je bila napetost ves čas pod mejo tečenja. Zato potrebujemo dve novi orodji: dimenzioniranje gredi, ki se *vrti*, in napoved *življenjske dobe* ležaja.

## Razlaga

### 1. Kaj nosi gred in kaj ležaj

**Definicija.** **Gred** se vrti in prenaša navor, zato je obremenjena na torzijo in navadno še na upogib. **Os** le podpira vrteče se dele in navora ne prenaša; obremenjena je na upogib. **Ležaj** podpira gred ali os in ji pusti, da se vrti. Prenaša **radialno** silo $F_\mathrm{r}$ (pravokotno na os) in **aksialno** silo $F_\mathrm{a}$ (vzdolž nje).

Gred ima navadno dva ležaja. **Fiksni** jo drži tudi v vzdolžni smeri, **prosti** pa ji dovoli majhen vzdolžni pomik.

*Preverba:* jeklena gred med ležajema meri $300\,\mathrm{mm}$ in se segreje za $40\,\mathrm{K}$. Zakaj dva fiksna ležaja nista dobra zamisel? *Odgovor:* jeklo ima temperaturni koeficient $12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, zato se gred podaljša za približno $0{,}14\,\mathrm{mm}$. Če se nima kam premakniti, ležaja aksialno preobremeni.

### 2. Notranje obremenitve vzdolž gredi

Ležaja obravnavamo kot podpori nosilca. Iz ravnovesja dobimo reakciji, nato narišemo diagram upogibnega momenta $M$ in diagram navora $T$. Sila zobnika ali jermenice leži na eni sami točki, navor pa teče od sklopke do mesta, kjer ga odvzamemo:

:::risba skica
opis: Zgoraj gred v ležajih A in B, levo sklopka, med ležajema zobnik C s silo F navzdol. Pod njo diagram upogibnega momenta: nič v A, največ pri C, nič v B. Spodaj diagram navora: stalen od sklopke do C, nato nič.
območje: 0; 0 .. 12; 9
enota: 25
črta: 0,8; 7,2 -> 11; 7,2 | debelo
napis: 0,9; 7,9 | sklopka | desno
lik: 3; 7,1 -> 2,6; 6,5 -> 3,4; 6,5 | modra | zaprto
lik: 10; 7,1 -> 9,6; 6,5 -> 10,4; 6,5 | modra | zaprto
napis: 3; 6,1 | A | sredina
napis: 10; 6,1 | B | sredina
puščica: 5,5; 8,7 -> 5,5; 7,3 | F | desno | rdeča
napis: 5,5; 6,7 | C | sredina
črta: 0,8; 3,6 -> 11; 3,6 | siva
črta: 3; 3,6 -> 5,5; 5,3 -> 10; 3,6 | modra debelo
napis: 0,9; 4,6 | M | desno
črta: 0,8; 0,8 -> 11; 0,8 | siva
črta: 0,8; 2 -> 5,5; 2 -> 5,5; 0,8 | oranžna debelo
napis: 7; 1,6 | T | sredina
:::

Če sile delujejo v dveh pravokotnih ravninah, izračunamo momenta $M_y$ in $M_z$ posebej. Pri okroglem prerezu ju smemo sestaviti:

$$M = \sqrt{M_y^2 + M_z^2}$$

*Preverba:* kateri prerez na sliki je najbolj ogrožen? *Odgovor:* C, tik na strani sklopke. Tam je $M$ največji in $T$ še prisoten.

### 3. Dve napetosti v isti točki

Na površini polne okrogle gredi s premerom $d$ delujeta hkrati upogibna in strižna napetost:

$$\sigma = \frac{32M}{\pi d^3}, \qquad \tau = \frac{16T}{\pi d^3}$$

Neposredno ju ne seštejemo, ker delujeta v različnih smereh. Primerjalna napetost pove, kateri enoosni nateg bi bil za material enako nevaren. Za žilava jekla uporabljamo hipotezo največje oblikovne deformacijske energije (von Mises).

**Izpeljava.** Pri ravninskem napetostnem stanju je po tej hipotezi

$$\begin{aligned}\sigma_\mathrm{p}^2 &= \sigma_1^2 - \sigma_1\sigma_2 + \sigma_2^2 \\ &= (\sigma_1 + \sigma_2)^2 - 3\sigma_1\sigma_2\end{aligned}$$

Glavni napetosti sta

$$\sigma_{1,2} = \frac{\sigma}{2} \pm \sqrt{\frac{\sigma^2}{4} + \tau^2}$$

Njuna vsota je $\sigma$, zmnožek pa $-\tau^2$. Sledi

$$\sigma_\mathrm{p} = \sqrt{\sigma^2 + 3\tau^2}$$

*Preverba:* kolikšna je $\sigma_\mathrm{p}$ pri čisti torziji? *Odgovor:* $\sqrt{3}\,\tau$. Jeklo torej pri strigu steče že pri približno $0{,}58$ meje tečenja za nateg.

### 4. Gred se vrti: utrujanje

:::premisli
Rotor visi na vodoravni gredi in njegova teža ves čas kaže navzdol. Opazuj točko na površini gredi. Kako se njena upogibna napetost spreminja med enim vrtljajem?
---
Ko je točka zgoraj, je v tlaku, pol vrtljaja pozneje spodaj v nategu, vmes gre dvakrat skozi nič. Napetost niha med $-\sigma$ in $+\sigma$, čeprav se sila ne spreminja. Pri $1500\,\mathrm{min^{-1}}$ je to $90\,000$ ciklov na uro.
:::

Preveri odgovor na skici: zavrti gred za cel vrtljaj in opazuj obe napetosti v označeni točki. Nato poskusi še s silo, ki se vrti skupaj z gredjo.

:::skica vrteca-gred/tocka
opis: Interaktivna skica prereza gredi s premerom 25 mm, upogibnim momentom 60 N m in navorom 80 N m. Učenec vrti gred in opazuje označeno točko na površini. Na začetku je točka zgoraj, upogibna napetost je −39,1 MPa (tlak). Če sila miruje, napetost v enem vrtljaju zaniha do +39,1 MPa in nazaj. Če se sila vrti z gredjo, ostane −39,1 MPa. Strižna napetost je ves čas 26,1 MPa.
:::

Takšni obremenitvi rečemo **izmenična**. Ob zarezi ali napaki na površini začne rasti drobna razpoka in po mnogo ciklih se gred zlomi. To je **utrujanje**. Za jeklo je merilo **trajna dinamična trdnost** $\sigma_\mathrm{D}$: amplituda izmenične napetosti, ki jo gladek preskušanec prenese praktično neomejeno mnogokrat. Je precej nižja od meje tečenja.

Dopustna napetost zato vsebuje tudi obliko in površino gredi:

$$\sigma_\mathrm{dop} = \frac{\sigma_\mathrm{D}\,b_1 b_2}{\beta_\mathrm{k}\,\nu}$$

Pri tem $b_1 \le 1$ upošteva velikost, $b_2 \le 1$ hrapavost površine, $\beta_\mathrm{k} \ge 1$ zarezni učinek (utor za moznik, stopnica, krčni nased), $\nu$ pa je varnost.

Navor je pri enakomernem pogonu stalen, zato utruja manj kot izmenični upogib. To zajame **razmerje napora** $\alpha_0$, s katerim pomnožimo $\tau$. Za konstrukcijska jekla vzamemo približno $\alpha_0 = 0{,}7$, če je upogib izmeničen in navor stalen, ter $\alpha_0 = 1$, če sta izmenična oba.

**Izrek (primerjalni moment).** Naj bo gred polna in okrogla, material žilav in linearno elastičen, vpliv prečne sile zanemarljiv. Trdnostni pogoj $\sqrt{\sigma^2 + 3(\alpha_0\tau)^2} \le \sigma_\mathrm{dop}$ je tedaj enakovreden pogoju

$$d \ge \sqrt[3]{\frac{32\,M_\mathrm{p}}{\pi\,\sigma_\mathrm{dop}}}$$

kjer je

$$M_\mathrm{p} = \sqrt{M^2 + 0{,}75\,(\alpha_0 T)^2}$$

**Dokaz.** Vstavimo $\sigma = 32M/(\pi d^3)$ in $\tau = 16T/(\pi d^3) = \frac{1}{2} \cdot 32T/(\pi d^3)$. Skupni faktor $32/(\pi d^3)$ izpostavimo iz korena; ob $T^2$ ostane $3 \cdot \frac{1}{4} = 0{,}75$. Dobimo $32M_\mathrm{p}/(\pi d^3) \le \sigma_\mathrm{dop}$ in izrazimo $d$. $\square$

*Preverba:* za koliko se poveča potrebni $d$, če se $M_\mathrm{p}$ podvoji? *Odgovor:* za faktor $\sqrt[3]{2} \approx 1{,}26$, torej za četrtino.

### 5. Trdna gred je lahko še vedno premehka

Poleg trdnosti preverimo **poves**, nagib v ležajih in zasuk. Zanje odločata modula $E$ in $G$, ki sta pri vseh jeklih skoraj enaka. Boljše jeklo zato povesa ne zmanjša, večji premer pa ga ($I \propto d^4$).

Gred z rotorjem mase $m$ in upogibno togostjo $c$ ima **kritično hitrost** $\omega_\mathrm{kr} = \sqrt{c/m}$ (masa gredi je zanemarjena). Pri njej se tudi majhna neuravnoteženost okrepi v močne vibracije. Obratovalna hitrost mora biti dovolj stran od nje; nekatere centrifuge jo ob zagonu hitro prevozijo in tečejo nad njo.

### 6. Vrste ležajev

| Ležaj | Prenaša | Primer rabe |
|---|---|---|
| kroglični | radialno in zmerno aksialno | elektromotor, črpalka |
| valjčni | veliko radialno | gonilo |
| aksialni | samo aksialno | nosilec navpične gredi |
| drsni | radialno, tiho, tudi sunke | kompresor, počasni zgibi |

Prvi trije so **kotalni**: med obročema se kotalijo telesa. V **drsnem** ležaju gred drsi v puši; pri dovolj veliki hitrosti jo nosi oljni film. Osnovni preizkus drsnega ležaja je povprečni tlak na projekcijo ploskve, $\bar p = F_\mathrm{r}/(d\,b) \le p_\mathrm{dop}$, kjer je $b$ širina. Pri suhem ali mešanem drsenju omejimo tudi zmnožek $\bar p\,v$, ki določa segrevanje.

*Preverba:* sila $2000\,\mathrm{N}$ deluje na pušo $40 \times 40\,\mathrm{mm}$. Kolikšen je $\bar p$? *Odgovor:* ploskev meri $1600\,\mathrm{mm^2}$, zato je $\bar p = 1{,}25\,\mathrm{MPa}$.

### 7. Življenjska doba kotalnega ležaja

Na stiku kroglice in obroča se napetost ob vsakem prehodu pojavi in izgine. Po mnogo prehodih se iz tekalne površine odlušči košček kovine. Trenutek je pri vsakem ležaju drugačen.

:::premisli
Vrni se k preskusu 23 ležajev. Najkrajša trajanja so bila $17{,}9$; $28{,}9$; $33{,}0$; $41{,}5$ milijona vrtljajev, povprečje približno $72$ milijonov. Katero število bi zapisal v katalog, če naj kupec z veliko verjetnostjo ne ostane brez delujočega ležaja?
---
Povprečje ni primerno, ker več kot polovica ležajev odpove prej. Če sprejmemo desetino odpovedi (približno 2 od 23), je smiselna vrednost okoli $30$ milijonov. Po istem načelu je dogovorjena katalogna vrednost: do nje sme odpovedati desetina ležajev.
:::

**Definicija.** **Nazivna doba** $L_{10}$ je število vrtljajev (v milijonih), ki ga doseže ali preseže $90\,\%$ velike skupine enakih ležajev v enakih razmerah. **Dinamična nosilnost** $C$ je stalna obremenitev, pri kateri je $L_{10}$ enaka 1 milijon vrtljajev.

Preskusi kažejo potenčno odvisnost od obremenitve. **Enačba nazivne dobe** (ISO 281) je

$$L_{10} = \left(\frac{C}{P}\right)^{p}$$

z eksponentom $p = 3$ za kroglične in $p = 10/3$ za valjčne ležaje. $P$ je **ekvivalentna dinamična obremenitev**: čista radialna sila, ki bi dala enako dobo kot dejanski sili:

$$P = X F_\mathrm{r} + Y F_\mathrm{a}$$

Faktorja $X$ in $Y$ sta v katalogu. Pri krogličnem ležaju z majhno aksialno silo ($F_\mathrm{a}/F_\mathrm{r} \le e$, kjer je mejna vrednost $e$ prav tako iz kataloga) velja kar $P = F_\mathrm{r}$. Pri vrtilni frekvenci $n$ v $\mathrm{min^{-1}}$ je doba v urah

$$L_{10\mathrm{h}} = \frac{10^6\,L_{10}}{60\,n}$$

Enačba velja za pravilno vgrajen in mazan ležaj pri zmerni obremenitvi. Za večjo zanesljivost množimo s faktorjem $a_1$. Po ISO 281:2007 je pri $95\,\%$ enak $0{,}64$, pri $99\,\%$ pa $0{,}25$; izdaja iz leta 1990 in starejši katalogi navajajo $0{,}62$ in $0{,}21$. Vpliv maziva in čistoče zajame faktor $a_\mathrm{ISO}$.

Če se ležaj ne vrti ali se vrti zelo počasi, odločajo trajne vtisnine. Takrat preverimo **statično nosilnost** $C_0$ z varnostjo $S_0 = C_0/P_0$, kjer je $P_0$ ekvivalentna statična obremenitev.

**Spremenljiva obremenitev.** Ležaj opravi $u_i$ vrtljajev pri obremenitvi $P_i$. Po Palmgren–Minerjevem pravilu porabi pri tem delež dobe $u_i/N_i$, kjer je $N_i = 10^6(C/P_i)^p$. Iščemo stalno $P$, ki pri istih skupnih vrtljajih porabi enak delež:

$$\frac{P^p\sum_i u_i}{10^6\,C^p} = \sum_i \frac{u_i\,P_i^p}{10^6\,C^p}$$

Po krajšanju ostane

$$P = \left(\frac{\sum_i u_i P_i^p}{\sum_i u_i}\right)^{1/p}$$

## Rešeni primeri

### Primer 1: preizkus gredi mešalnika

Gred industrijskega mešalnika ima na ogroženem mestu premer $25\,\mathrm{mm}$. Tam sta $M = 60\,\mathrm{N\,m}$ in $T = 80\,\mathrm{N\,m}$. Navor je stalen, upogib izmeničen. Ali je $\sigma_\mathrm{dop} = 55\,\mathrm{MPa}$ (zarezni učinek in varnost sta že upoštevana) presežena?

**Podatki:** $d = 25\,\mathrm{mm}$, $M = 60\,000\,\mathrm{N\,mm}$, $T = 80\,000\,\mathrm{N\,mm}$, $\alpha_0 = 0{,}7$, $\sigma_\mathrm{dop} = 55\,\mathrm{MPa}$
**Iščemo:** primerjalno napetost $\sigma_\mathrm{p}$

:::formula
$$\sigma = \frac{32M}{\pi d^3}, \qquad \tau = \frac{16T}{\pi d^3}$$

$$\sigma_\mathrm{p} = \sqrt{\sigma^2 + 3(\alpha_0\tau)^2}$$
:::

**Rešitev:**

1. Upogib:

   $$\sigma = \frac{32 \cdot 60\,000}{\pi \cdot 25^3}\,\mathrm{MPa} = 39{,}1\,\mathrm{MPa}$$

2. Torzija:

   $$\tau = \frac{16 \cdot 80\,000}{\pi \cdot 25^3}\,\mathrm{MPa} = 26{,}1\,\mathrm{MPa}$$

3. Obe delujeta na površini, zato ju sestavimo:

   $$\sigma_\mathrm{p} = \sqrt{39{,}1^2 + 3 \cdot (0{,}7 \cdot 26{,}1)^2}\,\mathrm{MPa} = 50{,}3\,\mathrm{MPa}$$

4. Odgovor: $50{,}3\,\mathrm{MPa} < 55\,\mathrm{MPa}$, gred ustreza. Navaden seštevek bi dal $65{,}2\,\mathrm{MPa}$ in napačen sklep.

### Primer 2: ležaj brusilnega stroja

Kroglični ležaj z $C = 14{,}0\,\mathrm{kN}$ (vrednost, izbrana za zgled) nosi v brusilnem stroju radialno silo $0{,}70\,\mathrm{kN}$ pri $4000\,\mathrm{min^{-1}}$. Aksialna sila je zanemarljiva. Koliko ur je nazivna doba in koliko, če zahtevamo $95$-odstotno zanesljivost?

**Podatki:** $C = 14{,}0\,\mathrm{kN}$, $F_\mathrm{r} = 0{,}70\,\mathrm{kN}$, $F_\mathrm{a} \approx 0$, $n = 4000\,\mathrm{min^{-1}}$, $p = 3$, $a_1 = 0{,}64$
**Iščemo:** $L_{10\mathrm{h}}$ in $L_{5\mathrm{h}}$ (doba, do katere odpove $5\,\%$ ležajev)

:::formula
$$L_{10} = \left(\frac{C}{P}\right)^p, \qquad L_{10\mathrm{h}} = \frac{10^6 L_{10}}{60n}$$

$$L_{5\mathrm{h}} = a_1 L_{10\mathrm{h}}$$
:::

**Rešitev:**

1. Brez aksialne sile je $P = F_\mathrm{r} = 0{,}70\,\mathrm{kN}$.
2. Doba v milijonih vrtljajev:

   $$L_{10} = \left(\frac{14{,}0}{0{,}70}\right)^3 = 20^3 = 8000$$

3. V urah:

   $$L_{10\mathrm{h}} = \frac{8000 \cdot 10^6}{60 \cdot 4000}\,\mathrm{h} = 33\,300\,\mathrm{h}$$

4. Pri $95\,\%$ pomnožimo z $a_1$:

   $$L_{5\mathrm{h}} = 0{,}64 \cdot 33\,300\,\mathrm{h} \approx 21\,300\,\mathrm{h}$$

5. Odgovor: nazivna doba je približno $33\,300$ ur, pri višji zanesljivosti pa le še $21\,300$ ur.

### Primer 3: pogon tračnega transporterja

Elektromotor prek sklopke poganja jekleno gred z močjo $2{,}2\,\mathrm{kW}$ pri $300\,\mathrm{min^{-1}}$. Ležaja A in B sta $240\,\mathrm{mm}$ narazen. Zobnik C z razdelnim premerom $100\,\mathrm{mm}$ je $80\,\mathrm{mm}$ od A, sklopka je na strani A. Na zobnik delujeta obodna sila $F_\mathrm{t}$ in pravokotno nanjo radialna sila $F_\mathrm{t}\tan 20^\circ$. Določi premer gredi pri C ($\sigma_\mathrm{dop} = 50\,\mathrm{MPa}$). Ali je na mestu ležaja A dovolj $25\,\mathrm{mm}$? Izberi še ležaj A za najmanj $20\,000\,\mathrm{h}$; za premer $25\,\mathrm{mm}$ so na voljo kroglični ležaji s $C = 4{,}4$; $11{,}9$ in $14{,}8\,\mathrm{kN}$.

**Podatki:** $P_\mathrm{m} = 2200\,\mathrm{W}$, $n = 300\,\mathrm{min^{-1}} = 5\,\mathrm{s^{-1}}$, $l = 240\,\mathrm{mm}$, $a = 80\,\mathrm{mm}$, $d_\mathrm{z} = 100\,\mathrm{mm}$, $\sigma_\mathrm{dop} = 50\,\mathrm{MPa}$, $\alpha_0 = 0{,}7$, $L_{10\mathrm{h}} \ge 20\,000\,\mathrm{h}$
**Iščemo:** premer $d$ pri C, preizkus pri A, potrebno $C$ ležaja

:::formula
$$T = \frac{P_\mathrm{m}}{2\pi n}, \qquad M_\mathrm{p} = \sqrt{M^2 + 0{,}75(\alpha_0 T)^2}$$

$$d \ge \sqrt[3]{\frac{32M_\mathrm{p}}{\pi\sigma_\mathrm{dop}}}, \qquad C \ge P\,L_{10}^{1/p}$$
:::

**Rešitev:**

1. Navor:

   $$T = \frac{2200}{2\pi \cdot 5}\,\mathrm{N\,m} = 70{,}0\,\mathrm{N\,m}$$

2. Obodna sila deluje na ročici $50\,\mathrm{mm}$:

   $$F_\mathrm{t} = \frac{70{,}0}{0{,}050}\,\mathrm{N} = 1400\,\mathrm{N}$$

   Radialna sila je

   $$F_\mathrm{t}\tan 20^\circ = 510\,\mathrm{N}$$

3. Rezultanta, ki upogiba gred:

   $$F = \sqrt{1400^2 + 510^2}\,\mathrm{N} = 1490\,\mathrm{N}$$

4. Reakciji:

   $$F_A = F\,\frac{l - a}{l} = 1490 \cdot \frac{160}{240}\,\mathrm{N} = 993\,\mathrm{N}$$

   Preostanek nosi B: $F_B = 497\,\mathrm{N}$.
5. Moment pri C:

   $$M = 993 \cdot 0{,}080\,\mathrm{N\,m} = 79{,}4\,\mathrm{N\,m}$$

6. Primerjalni moment pri C:

   $$M_\mathrm{p} = \sqrt{79{,}4^2 + 0{,}75 \cdot (0{,}7 \cdot 70{,}0)^2}\,\mathrm{N\,m} = 90{,}0\,\mathrm{N\,m}$$

7. Potrebni premer:

   $$d \ge \sqrt[3]{\frac{32 \cdot 90\,000}{\pi \cdot 50}}\,\mathrm{mm} = 26{,}4\,\mathrm{mm}$$

   Izberemo $30\,\mathrm{mm}$.
8. V ležaju A je $M = 0$, navor pa je še prisoten. Zato je

   $$M_\mathrm{p} = \sqrt{0{,}75} \cdot 0{,}7 \cdot 70{,}0\,\mathrm{N\,m} = 42{,}4\,\mathrm{N\,m}$$

   in $d \ge 20{,}5\,\mathrm{mm}$. Premer $25\,\mathrm{mm}$ zadošča.
9. Zahtevani vrtljaji v milijonih:

   $$L_{10} = \frac{60 \cdot 300 \cdot 20\,000}{10^6} = 360$$

10. Potrebna nosilnost ležaja A pri $P = F_A$:

    $$C \ge 993 \cdot \sqrt[3]{360}\,\mathrm{N} = 7060\,\mathrm{N}$$

11. Odgovor: gred ima pri C premer $30\,\mathrm{mm}$, pri ležaju $25\,\mathrm{mm}$. Izberemo ležaj s $C = 11{,}9\,\mathrm{kN}$; ležaj s $4{,}4\,\mathrm{kN}$ je prešibek.

### Primer 4: zdaj ti

Rotor črpalke za hladilno tekočino obremenjuje kroglični ležaj z $F_\mathrm{r} = 1{,}2\,\mathrm{kN}$ in $F_\mathrm{a} = 0{,}60\,\mathrm{kN}$ pri $1500\,\mathrm{min^{-1}}$. Iz kataloga preberemo $C = 14{,}8\,\mathrm{kN}$, $e = 0{,}28$, za $F_\mathrm{a}/F_\mathrm{r} > e$ pa $X = 0{,}56$ in $Y = 1{,}55$. Kolikšna je nazivna doba v urah?

**Podatki:** $F_\mathrm{r} = 1{,}2\,\mathrm{kN}$, $F_\mathrm{a} = 0{,}60\,\mathrm{kN}$, $n = 1500\,\mathrm{min^{-1}}$, $C = 14{,}8\,\mathrm{kN}$, $e = 0{,}28$, $X = 0{,}56$, $Y = 1{,}55$, $p = 3$
**Iščemo:** $L_{10\mathrm{h}}$

:::formula
$$P = XF_\mathrm{r} + YF_\mathrm{a}$$

$$L_{10\mathrm{h}} = \frac{10^6}{60n}\left(\frac{C}{P}\right)^3$$
:::

**Rešitev:**

1. Razmerje $F_\mathrm{a}/F_\mathrm{r} = 0{,}50$ je večje od $e$, zato aksialne sile ne smemo zanemariti.
2. Ekvivalentna obremenitev:

   $$P = (0{,}56 \cdot 1{,}2 + 1{,}55 \cdot 0{,}60)\,\mathrm{kN} = 1{,}60\,\mathrm{kN}$$

3. Izračunaj $L_{10}$ in $L_{10\mathrm{h}}$. Računaj z nezaokroženo vrednostjo $P = 1{,}602\,\mathrm{kN}$, ker se napaka zaokroževanja pri kubu približno potroji:

:::premisli
Koliko ur zdrži ležaj in koliko bi dobil, če bi aksialno silo spregledal?
---
$L_{10} = (14{,}8/1{,}602)^3 \approx 788$ milijonov vrtljajev, zato je

$$L_{10\mathrm{h}} = \frac{788 \cdot 10^6}{60 \cdot 1500}\,\mathrm{h} \approx 8760\,\mathrm{h}$$

Brez aksialne sile bi dobil približno $20\,800\,\mathrm{h}$, več kot dvakrat preveč.
:::

## Pogoste napake

- **Seštevanje $\sigma + \tau$.** Napetosti delujeta v različnih smereh. Sestavi ju s primerjalno napetostjo; pred $\tau^2$ stoji faktor 3, v $M_\mathrm{p}$ pa $0{,}75$.
- **»Sila je stalna, zato je napetost stalna.«** To velja za mirujočo gred. Vrteča se gred ima ob stalni sili izmenično upogibno napetost, zato odloča trajna dinamična trdnost, ne meja tečenja.
- **$L_{10}$ kot zagotovljena doba.** Do $L_{10}$ odpove približno $10\,\%$ ležajev. Posamezen ležaj lahko odpove prej ali zdrži mnogo dlje.
- **Pozabljena šestdesetica.** Pri $n$ v $\mathrm{min^{-1}}$ je ura $60n$ vrtljajev. Brez faktorja 60 dobiš 60-krat predolgo dobo.
- **Močnejše jeklo proti povesu.** $E$ je pri vseh jeklih približno enak. Poves zmanjšajo večji premer, krajša razdalja med ležajema ali drugačna podpora.

## Povzetek

- **Gred** prenaša navor in upogib, **os** le upogib; fiksni ležaj jo drži vzdolžno, prosti dopušča raztezek.
- Napetosti sestavimo v primerjalni moment ($\alpha_0 \approx 0{,}7$ pri stalnem navoru in izmeničnem upogibu):

$$M_\mathrm{p} = \sqrt{M^2 + 0{,}75(\alpha_0 T)^2}$$

- Najmanjši premer polne gredi:

$$d \ge \sqrt[3]{\frac{32M_\mathrm{p}}{\pi\sigma_\mathrm{dop}}}$$

- Vrteča se gred se **utruja**; $\sigma_\mathrm{dop}$ upošteva velikost, površino, zareze in varnost.
- **Nazivna doba** $L_{10}$ (milijoni vrtljajev) je doba, ki jo doseže $90\,\%$ ležajev:

$$L_{10} = \left(\frac{C}{P}\right)^p$$

- Eksponent $p$ je $3$ za kroglične in $10/3$ za valjčne ležaje; $P = XF_\mathrm{r} + YF_\mathrm{a}$.
- Doba v urah: $L_{10\mathrm{h}} = 10^6L_{10}/(60n)$, $n$ v $\mathrm{min^{-1}}$.

## Za izpit

Znati moraš povedati:

- razliko med gredjo in osjo, fiksnim in prostim, kotalnim in drsnim ležajem;
- izpeljavo $\sigma_\mathrm{p} = \sqrt{\sigma^2 + 3\tau^2}$ in primerjalnega momenta s predpostavkami;
- zakaj se vrteča gred utruja in kaj pomenijo $\sigma_\mathrm{D}$, $\beta_\mathrm{k}$, $b_1$, $b_2$ in $\alpha_0$;
- definiciji $L_{10}$ in $C$, enačbo nazivne dobe in njene omejitve;
- izpeljavo ekvivalentne obremenitve pri spremenljivem obratovanju.

### Naloga 1

Izpelji enačbo za najmanjši premer polne okrogle gredi, ki prenaša upogibni moment $M$ in navor $T$. Navedi predpostavke in pojasni $\alpha_0$. Nato utemelji, ali drži: »Če gred iz navadnega jekla zamenjamo z enako debelo iz jekla z dvakrat večjo trdnostjo, se bo pod isto silo pol manj upognila.«

**Rešitev:**

1. Predpostavke: poln okrogel prerez, linearno elastičen žilav material, vpliv prečne sile je zanemarljiv, velja hipoteza oblikovne deformacijske energije.
2. Na površini sta $\sigma = 32M/(\pi d^3)$ in $\tau = 16T/(\pi d^3)$, glavni napetosti pa $\sigma/2 \pm \sqrt{\sigma^2/4 + \tau^2}$.
3. Njuna vsota je $\sigma$, zmnožek $-\tau^2$, zato je $\sigma_\mathrm{p}^2 = \sigma^2 + 3\tau^2$.
4. $\alpha_0$ popravi $\tau$, ker se navor in upogib časovno različno spreminjata in zato material različno utrujata: približno $0{,}7$ pri stalnem navoru, $1$ pri izmeničnem.
5. Vstavimo in izpostavimo $32/(\pi d^3)$:

   $$\sigma_\mathrm{p} = \frac{32}{\pi d^3}\sqrt{M^2 + 0{,}75(\alpha_0T)^2}$$

6. Iz $\sigma_\mathrm{p} \le \sigma_\mathrm{dop}$ sledi $d \ge \sqrt[3]{32M_\mathrm{p}/(\pi\sigma_\mathrm{dop})}$. $\square$
7. Trditev ne drži. Poves je obratno sorazmeren z $EI$; $I$ je enak, $E$ pa je pri obeh jeklih približno $210\,\mathrm{GPa}$. Poves ostane praktično enak.

### Naloga 2

Rotor laboratorijske centrifuge je pritrjen na previsni konec navpične gredi, $50\,\mathrm{mm}$ nad ležajem A. Ležaj B je $120\,\mathrm{mm}$ pod A. Rotor se vrti z $12\,000\,\mathrm{min^{-1}}$. Uporabnik napačno razporedi epruvete, tako da ostane neuravnotežena masa $10\,\mathrm{g}$ na polmeru $90\,\mathrm{mm}$. (a) Izračunaj silo zaradi neuravnoteženosti in reakciji ležajev. (b) Določi premer gredi pri $\sigma_\mathrm{dop} = 60\,\mathrm{MPa}$; navor je zanemarljiv. (c) Tako naloženih je $10\,\%$ vrtljajev, pri drugih $90\,\%$ je sila desetkrat manjša. Kolikšna je $L_{10\mathrm{h}}$ krogličnega ležaja A s $C = 14{,}8\,\mathrm{kN}$? Kolikšen delež dobe porabi slabo naložen rotor? Aksialne sile in togosti ne upoštevaj.

**Rešitev:**

1. (a) Kotna hitrost je

   $$\omega = \frac{2\pi \cdot 12\,000}{60}\,\mathrm{s^{-1}} = 1257\,\mathrm{s^{-1}}$$

   Sila:

   $$F = 0{,}010 \cdot 0{,}090 \cdot 1256{,}6^2\,\mathrm{N} = 1421\,\mathrm{N}$$

2. Momenti okoli B:

   $$F_A = F \cdot \frac{120 + 50}{120} = 2013\,\mathrm{N}$$

   Momenti okoli A:

   $$F_B = F \cdot \frac{50}{120} = 592\,\mathrm{N}$$

   Sila $F_B$ kaže v nasprotno smer kot $F_A$. Ležaj A nosi več od same sile.
3. (b) Največji moment je v ležaju A:

   $$M = 1421 \cdot 50\,\mathrm{N\,mm} = 71\,050\,\mathrm{N\,mm}$$

4. Premer:

   $$d \ge \sqrt[3]{\frac{32 \cdot 71\,050}{\pi \cdot 60}}\,\mathrm{mm} = 22{,}9\,\mathrm{mm}$$

   Izberemo $25\,\mathrm{mm}$.
5. (c) Obremenitvi ležaja A sta $2013\,\mathrm{N}$ (delež $0{,}10$) in $201{,}3\,\mathrm{N}$ (delež $0{,}90$). Ekvivalentna je

   $$P = \sqrt[3]{0{,}10 \cdot 2013^3 + 0{,}90 \cdot 201{,}3^3}\,\mathrm{N} = 937\,\mathrm{N}$$

6. $L_{10} = (14\,800/937)^3 \approx 3940$ milijonov vrtljajev, zato je

   $$L_{10\mathrm{h}} = \frac{3940 \cdot 10^6}{60 \cdot 12\,000}\,\mathrm{h} \approx 5470\,\mathrm{h}$$

7. Porabljeni deleži so sorazmerni z $u_iP_i^3$, torej $0{,}10 \cdot 1$ proti $0{,}90 \cdot 0{,}001$. Slabo naložen rotor porabi $0{,}10/0{,}1009 \approx 99\,\%$ dobe.
8. Odgovor: $F = 1421\,\mathrm{N}$, $F_A = 2013\,\mathrm{N}$, $F_B = 592\,\mathrm{N}$, gred $25\,\mathrm{mm}$, doba približno $5470\,\mathrm{h}$. Desetina vrtljajev porabi skoraj vso dobo, zato je uravnoteženje epruvet pomembnejše od večjega ležaja.

## Drugače: Uporaba v stroki

- **Varnost pri delu.** Številne laboratorijske centrifuge imajo zaznavanje neuravnoteženosti, ki rotor ustavi. S tem varujejo osebje, gred in ležaje.
- **Vzdrževanje po stanju.** Poškodba na obroču ali kroglici povzroča ponavljajoče se udarce. V spektru vibracij se pokažejo pri značilnih frekvencah, zato okvaro odkrijejo pred zastojem.
- **Mehatronika in robotika.** V zglobih robotov pogosto uporabljajo ležaje s prednapetjem. To odpravi zračnost in poveča togost, prevelika prednapetost pa zviša trenje in skrajša dobo.
- **Stroji za živila in zdravila.** Mazivo ležaja ne sme priti v izdelek. Zato ležaje, kjer je mogoče, postavijo zunaj območja izdelka in gred tesnijo, kjer je stik mogoč, pa uporabijo maziva, primerna za živila.
- **Konstruiranje strojev.** Stopnice na gredi zaokrožijo z dovolj velikim polmerom in utore odmaknejo od njih, ker se utrujenostne razpoke najraje začnejo ob zarezah.

## Drugače: Na sliki

Predstavljaj si gred v prerezu kot številčnico ure, sila pa jo upogiba tako, da je spodaj nateg. Sledi označeni točki na obodu:

| Lega točke | Upogib | Torzija |
|---|---|---|
| 12 (zgoraj) | $-\sigma$ (tlak) | $\tau$ |
| 3 | $0$ | $\tau$ |
| 6 (spodaj) | $+\sigma$ (nateg) | $\tau$ |
| 9 | $0$ | $\tau$ |

Upogibna napetost torej v enem vrtljaju opiše cel val, torzijska pa je vodoravna črta. Zdaj postane jasno, zakaj $\alpha_0$ zmanjša le vpliv navora.

Pri neuravnoteženem rotorju iz Naloge 2 je slika obrnjena: sila se vrti skupaj z gredjo. Ista točka ostane ves čas na natezni strani in njena upogibna napetost niha le malo. Neuravnotežena sila zato bolj ogroža ležaje in ohišje, ki čutijo vrtečo se obremenitev.

## Drugače: Bolj natančno

Raztros dob dobro opiše **Weibullova porazdelitev**. Verjetnost, da ležaj preživi $L$, je

$$S(L) = \exp\left[-\left(\frac{L}{\theta}\right)^{\beta}\right]$$

kjer je $\theta$ značilna doba, $\beta$ pa oblikovni parameter. Iz $S(L_{10}) = 0{,}90$ izločimo $\theta$ in dobimo faktor zanesljivosti:

$$a_1 = \frac{L}{L_{10}} = \left(\frac{\ln S}{\ln 0{,}90}\right)^{1/\beta}$$

Z $\beta = 1{,}5$ je pri $S = 0{,}95$ faktor $0{,}62$, pri $S = 0{,}99$ pa $0{,}21$. To sta vrednosti iz izdaje ISO 281:1990. Izdaja 2007 izhaja iz triparametrične Weibullove porazdelitve, ki upošteva še najmanjšo dobo brez odpovedi; zato sta faktorja $0{,}64$ in $0{,}25$ nekoliko večja. Pri $S = 0{,}50$ je po gornji enačbi $a_1 = 3{,}5$: mediana je pri takem $\beta$ kar $3{,}5$-krat daljša od nazivne dobe.

Naprava z več ležaji je manj zanesljiva od vsakega posebej. Če so odpovedi neodvisne in ima vsak pri dobi $L$ verjetnost preživetja $S_i$, je za celoto $S = S_1S_2\cdots$. Dva ležaja, ki obratujeta natanko do svoje $L_{10}$, oba preživita z verjetnostjo $0{,}90^2 = 0{,}81$.

## Preveri se

? Graf kaže upogibni moment $M$ in navor $T$ vzdolž gredi. Odčitaj vrednosti v najbolj obremenjenem prerezu in izračunaj primerjalni moment pri $\alpha_0 = 1$ (v $\mathrm{N\,m}$).
:::risba graf
opis: Graf momentov vzdolž gredi od 0 do 300 mm. Upogibni moment M raste od 0 pri 0 mm do 48 N m pri 120 mm in nato pada na 0 pri 300 mm. Navor T je 40 N m od 0 do 120 mm, nato 0.
x: 0 .. 300 | 60 | x [mm]
y: 0 .. 60 | 10 | N m
črta: 0; 0 -> 120; 48 -> 300; 0 | modra debelo
črta: 0; 40 -> 120; 40 -> 120; 0 | oranžna črtkano
točka: 120; 48 | 48 | nad
napis: 220; 26 | M | desno
napis: 40; 44 | T = 40 | nad
:::
= 59,2 N m | 0,5
~ 88 | Momentov ne smemo sešteti, ker povzročata napetosti v različnih smereh.
~ 62,5 | Pozabil si faktor 0,75 pred kvadratom navora.
~ 48 | Upošteval si le upogib, navor pa pri 120 mm še deluje.
> Pri $x = 120\,\mathrm{mm}$ je $M_\mathrm{p} = \sqrt{48^2 + 0{,}75 \cdot 40^2}\,\mathrm{N\,m} = 59{,}2\,\mathrm{N\,m}$.

? Kroglični ležaj ima pri dani sili nazivno dobo $10\,000\,\mathrm{h}$. Oceni dobo v urah, če se sila poveča za $20\,\%$, vrtilna frekvenca pa ostane enaka.
= 5800 h | 150
~ 8330 | Doba ni obratno sorazmerna s silo, ampak z njenim kubom.
~ 8000 | Za 20 % večja sila ne pomeni za 20 % krajše dobe; odvisnost je potenčna.
~ 17280 | Pomnožil si z $1{,}2^3$ namesto delil. Večja sila dobo skrajša.
> $10\,000/1{,}2^3 \approx 5790\,\mathrm{h}$: petina več sile vzame dobri dve petini dobe.

? Zakaj vrtečo se gred, ki jo upogiba stalna teža rotorja, dimenzioniramo na trajno dinamično trdnost?
- Ker se z vrtenjem teža rotorja poveča.
~ Teža je neodvisna od vrtenja. Spreminja se lega točke gredi glede na silo.
+ Ker vsaka točka površine v vsakem vrtljaju preide iz tlaka v nateg in nazaj.
- Ker je meja tečenja vrtečega se jekla nižja kot pri mirujočem.
~ Meja tečenja je lastnost materiala in od vrtenja ni odvisna. Vzrok je ponavljanje napetosti.
> Stalna sila v vrteči se gredi povzroči izmenično upogibno napetost, ta pa utrujanje.

? Kroglični ležaj mora pri $P = 2{,}0\,\mathrm{kN}$ in $1000\,\mathrm{min^{-1}}$ doseči $L_{10\mathrm{h}} = 12\,000\,\mathrm{h}$. Kolikšno dinamično nosilnost potrebuje?
- približno $4{,}6\,\mathrm{kN}$
~ Tu manjka faktor 60: ura ima $60n$ vrtljajev, zato je $L_{10} = 720$, ne 12.
- približno $14{,}4\,\mathrm{kN}$
~ Uporabljen je eksponent $10/3$, ki velja za valjčne ležaje.
+ približno $17{,}9\,\mathrm{kN}$
> $L_{10} = 60 \cdot 1000 \cdot 12\,000/10^6 = 720$ in $C = 2{,}0 \cdot \sqrt[3]{720}\,\mathrm{kN} \approx 17{,}9\,\mathrm{kN}$.

? V proizvodni liniji je 200 enakih servopogonov, v vsakem je en ležaj z $L_{10\mathrm{h}} = 15\,000\,\mathrm{h}$. Vsi obratujejo v računskih razmerah. Kaj lahko vzdrževalec pričakuje do $15\,000$ ur?
- Vsi ležaji še delujejo, odpovedovati začnejo po $15\,000$ urah.
~ $L_{10\mathrm{h}}$ ni zajamčena najkrajša doba. Nekaj ležajev odpove prej.
- Odpove približno polovica ležajev.
~ To bi veljalo za mediano. Nazivna doba je krajša od nje.
+ Odpove približno 20 ležajev, zato jih je pametno zamenjati prej.
- Odpove približno 180 ležajev.
~ Obrnjeno: $90\,\%$ ležajev to dobo doseže ali preseže.
> $L_{10}$ pomeni $10\,\%$ odpovedi: $0{,}10 \cdot 200 = 20$. Kjer odpoved ogrozi ljudi, izberemo višjo zanesljivost ali zgodnejšo zamenjavo.

<<RACUN
vrednost: 173.4/17.88 | 9.7
vrednost: 12*10^-6*300*40 | 0.144
vrednost: 32*60000/(pi*25^3) | 39.1
vrednost: 16*80000/(pi*25^3) | 26.1
vrednost: sqrt(39.11^2+3*(0.7*26.08)^2) | 50.3
vrednost: 8000*10^6/(60*4000) | 3.33*10^4
vrednost: 0.64*33333 | 2.13*10^4
vrednost: 2200/(2*pi*5) | 70.0
vrednost: 1400*tan(pi/9) | 509.6
vrednost: sqrt(1400^2+510^2) | 1490
vrednost: 1490*160/240 | 993.3
vrednost: sqrt(79.4^2+0.75*(0.7*70)^2) | 90.0
vrednost: (32*90000/(pi*50))^(1/3) | 26.4
vrednost: (32*42400/(pi*50))^(1/3) | 20.5
vrednost: 993*360^(1/3) | 7.06*10^3
vrednost: 0.56*1.2+1.55*0.6 | 1.602
vrednost: (14.8/1.602)^3 | 788
vrednost: (14.8/1.602)^3*10^6/(60*1500) | 8.76*10^3
vrednost: (14.8/1.2)^3*10^6/(60*1500) | 2.08*10^4
vrednost: 0.01*0.09*(2*pi*200)^2 | 1.42*10^3
vrednost: 1421*170/120 | 2013.1
vrednost: 1421*50/120 | 592.1
vrednost: (32*71050/(pi*60))^(1/3) | 22.9
vrednost: (0.1*2013^3+0.9*201.3^3)^(1/3) | 937
vrednost: (14800/937.2)^3 | 3.94*10^3
vrednost: 3938*10^6/(60*12000) | 5.47*10^3
vrednost: sqrt(48^2+0.75*40^2) | 59.2
vrednost: 2*720^(1/3) | 17.9
vrednost: (ln(0.95)/ln(0.9))^(1/1.5) | 0.62
vrednost: (ln(0.99)/ln(0.9))^(1/1.5) | 0.21
vrednost: (ln(0.5)/ln(0.9))^(1/1.5) | 3.5
>>

:::simboli
F_\mathrm{r} | radialna sila na ležaj | | N |
F_\mathrm{a} | aksialna sila na ležaj | | N |
M | upogibni moment | M = \sqrt{M_y^2 + M_z^2} | N\,m | v računih N mm
T | navor | T = \frac{P_\mathrm{m}}{2\pi n} | N\,m |
d | premer gredi | | mm |
\sigma | upogibna napetost na površini | \sigma = \frac{32M}{\pi d^3} | MPa |
\tau | strižna napetost na površini | \tau = \frac{16T}{\pi d^3} | MPa |
\sigma_\mathrm{p} | primerjalna napetost | \sigma_\mathrm{p} = \sqrt{\sigma^2 + 3(\alpha_0\tau)^2} | MPa |
\sigma_{1,2} | glavni napetosti | | MPa |
\sigma_\mathrm{dop} | dopustna napetost | \sigma_\mathrm{dop} = \frac{\sigma_\mathrm{D}\,b_1 b_2}{\beta_\mathrm{k}\,\nu} | MPa |
\sigma_\mathrm{D} | trajna dinamična trdnost | | MPa |
b_1 | faktor velikosti | | – |
b_2 | faktor hrapavosti površine | | – |
\beta_\mathrm{k} | faktor zareznega učinka | | – |
\nu | varnost | | – |
\alpha_0 | razmerje napora | | – | približno 0,7 pri stalnem navoru
M_\mathrm{p} | primerjalni moment | M_\mathrm{p} = \sqrt{M^2 + 0{,}75\,(\alpha_0 T)^2} | N\,m |
L_{10} | nazivna doba | L_{10} = \left(\frac{C}{P}\right)^{p} | | v milijonih vrtljajev
L_{10\mathrm{h}} | nazivna doba v urah | L_{10\mathrm{h}} = \frac{10^6\,L_{10}}{60\,n} | h |
L_{5\mathrm{h}} | doba pri $95\,\%$ zanesljivosti | L_{5\mathrm{h}} = a_1 L_{10\mathrm{h}} | h |
C | dinamična nosilnost ležaja | | kN |
P, P_i | ekvivalentna dinamična obremenitev | P = X F_\mathrm{r} + Y F_\mathrm{a} | kN |
p | eksponent dobe | | – | 3 kroglični, 10/3 valjčni
X | radialni faktor | | – | iz kataloga
Y | aksialni faktor | | – | iz kataloga
e | mejno razmerje $F_\mathrm{a}/F_\mathrm{r}$ | | – | iz kataloga
n | vrtilna frekvenca | | min^{-1} |
a_1 | faktor zanesljivosti | | – |
u_i | število vrtljajev pri obremenitvi $P_i$ | | – |
P_\mathrm{m} | moč na gredi | | W |
l | razdalja med ležajema | | mm |
a | razdalja sile od ležaja A | | mm |
\omega | kotna hitrost | \omega = 2\pi n | s^{-1} | $n$ v $\mathrm{s^{-1}}$
F | sila, ki upogiba gred | | N |
i | zaporedna številka obratovalnega stanja | | – |
S | verjetnost preživetja | | – |
L | doba ležaja | | | v milijonih vrtljajev
\theta | značilna doba | | | v milijonih vrtljajev
\beta | oblikovni parameter Weibullove porazdelitve | | – |
:::
