---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V laboratorijski sušilnik smo dali $2{,}50\,\mathrm{kg}$ kristalov, mokrih od acetona. Aceton je predstavljal $20\,\%$ mase. Iz sušilnika smo vzeli kristale, ki imajo le še $1{,}0\,\%$ acetona, v hladni pasti za hlape pa se je nabralo $0{,}31\,\mathrm{kg}$ tekočine. Je s sušilnikom vse v redu?

Tehtnica pri vratih in svinčnik zadoščata za odgovor. Nekje manjka $0{,}17\,\mathrm{kg}$ acetona, kar je približno $70\,\mathrm{L}$ vnetljivih hlapov v prostoru. Mesta puščanja ne poznamo, koliko pušča, pa smo izračunali.

Račun, ki to zmore, je **snovna bilanca**. Z njo se začne načrtovanje vsake naprave, od čistilne naprave do pražilne peči, in z njo se konča iskanje napak v njej.

## Razlaga

### Najprej slika

Okrog sušilnika v mislih narišemo zaprto črto. Zanima nas samo, kaj jo prečka.

:::risba skica
opis: Sušilnik je pravokotnik, okrog njega je črtkana meja sistema. Z leve vstopa 2,50 kg mokrih kristalov z 20 % acetona. Na desni izstopajo suhi kristali z 1,0 % acetona, njihova masa je neznana, m₂. Navzgor izstopajo hlapi acetona, njihova masa je neznana, m₃.
območje: 0; 0 .. 12; 6
pravokotnik: 4,3; 1,3 .. 7,7; 3,3 | modra debelo
napis: 6; 2,3 | sušilnik | sredina
pravokotnik: 3,5; 0,6 .. 8,5; 4 | siva črtkano
napis: 3,6; 0,3 | meja sistema | desno
puščica: 0,3; 2,3 -> 4,3; 2,3
napis: 1,8; 2,9 | 2,50 kg | nad
napis: 1,8; 2,2 | 20 % acetona | pod
puščica: 7,7; 2,3 -> 11,7; 2,3
napis: 10,2; 2,9 | m_2 = ? | nad
napis: 10,2; 2,2 | 1,0 % acetona | pod
puščica: 6; 3,3 -> 6; 5,3 | hlapi m_3 = ? | desno
podnapis: Procesna shema sušilnika z mejo sistema
:::

S slike preberemo tabelo. Vrstica je sestavina, stolpec je tok čez mejo:

| | vstop | kristali | hlapi |
|---|---|---|---|
| suha snov | $2{,}00\,\mathrm{kg}$ | $0{,}99\,m_2$ | $0$ |
| aceton | $0{,}50\,\mathrm{kg}$ | $0{,}01\,m_2$ | $m_3$ |
| skupaj | $2{,}50\,\mathrm{kg}$ | $m_2$ | $m_3$ |

Suha snov gre lahko samo v en izstop, zato vrstica zanjo takoj da $m_2 = 2{,}00/0{,}99 \approx 2{,}020\,\mathrm{kg}$. Iz zadnje vrstice sledi $m_3 = 2{,}50 - 2{,}02 = 0{,}48\,\mathrm{kg}$. Past je ujela $0{,}31\,\mathrm{kg}$ hlapov; razlika je pobegnila.

Sestavini, ki vsa preide iz enega toka v en sam drug tok, rečemo **vezna sestavina**. Kadar obstaja, začnemo pri njej.

### Iz slike v enačbo

**Definicija.** **Sistem** je del prostora znotraj izbrane sklenjene meje. **Tok** je snov, ki mejo prečka. **Masni tok** $\dot m$ je masa na časovno enoto ($\mathrm{kg/s}$), **množinski tok** $\dot n$ množina na časovno enoto ($\mathrm{mol/s}$). **Masni delež** sestavine $i$ je $w_i = m_i/m$, **množinski delež** $x_i = n_i/n$. V vsakem toku je vsota deležev enaka $1$.

**Splošna bilanca.** Za vsako sestavino $i$ in vsak sistem velja

kopičenje = vstop − izstop + nastajanje − poraba.

$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_{\mathrm{vst}} \dot m\,w_i - \sum_{\mathrm{izst}} \dot m\,w_i + R_i$$

Člen $R_i$ združuje nastajanje in porabo: pove, koliko kilogramov sestavine na sekundo nastane v kemijskih reakcijah (negativen je za reaktante).

Trije izrazi povedo, kdaj kateri člen odpade:

- **Stacionarno stanje**: nobena količina v sistemu se s časom ne spreminja, zato ni kopičenja.
- **Kontinuirni proces** ima stalne tokove; po zagonu navadno doseže stacionarno stanje.
- **Šaržni proces**: snov damo noter, počakamo in jo vzamemo ven. Bilanco napišemo za maso na začetku in na koncu, kot pri sušilniku.

**Izrek.** V sistemu brez jedrskih reakcij je $\sum_i R_i = 0$. V stacionarnem stanju zato velja celotna bilanca $\sum_{\mathrm{vst}} \dot m = \sum_{\mathrm{izst}} \dot m$, tudi kadar v sistemu potekajo kemijske reakcije. Če reakcij ni, je za vsako sestavino posebej

$$\sum_{\mathrm{vst}} \dot m\,w_i = \sum_{\mathrm{izst}} \dot m\,w_i.$$

**Dokaz.** Kemijska reakcija atome samo prerazporedi, zato masa produktov, ki nastanejo, ustreza masi porabljenih reaktantov: $\sum_i R_i = 0$. Seštejmo bilance vseh sestavin. Ker je v vsakem toku $\sum_i w_i = 1$, ostane $\mathrm{d}m/\mathrm{d}t = \sum_{\mathrm{vst}} \dot m - \sum_{\mathrm{izst}} \dot m$. V stacionarnem stanju je leva stran $0$. Druga trditev je splošna bilanca z $\mathrm{d}m_i/\mathrm{d}t = 0$ in $R_i = 0$. ∎

Dokaz pove še nekaj uporabnega. Celotna bilanca je **vsota** bilanc sestavin. Pri $N$ sestavinah imamo zato za eno napravo brez reakcije največ $N$ neodvisnih enačb, ne $N + 1$. Preostala enačba služi za preizkus.

Za množino take splošne zveze ni: iz $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$ se vidi, da iz štirih molov nastaneta dva. Ohranjajo se masa in atomi vsakega elementa, skupna množina pa ne nujno.

### Mešanje tokov

:::premisli
V čašo nalijemo $3\,\mathrm{kg}$ raztopine z $10\,\%$ soli in $1\,\mathrm{kg}$ raztopine s $50\,\%$ soli. Kje na premici med $10\,\%$ in $50\,\%$ bo mešanica: na sredini, bliže $10\,\%$ ali bliže $50\,\%$? Poskusi uganiti točno mesto.
---
Bliže $10\,\%$, ker je te raztopine več. Soli je $0{,}3 + 0{,}5 = 0{,}8\,\mathrm{kg}$ v $4\,\mathrm{kg}$, torej $20\,\%$. To je na četrtini poti od $10\,\%$ do $50\,\%$, močnejša raztopina pa ima ravno četrtino mase.
:::

Dva tokova z deležema $w_1$ in $w_2$ naj se brez reakcije združita v tok $\dot m = \dot m_1 + \dot m_2$. Bilanca sestavine da

$$w = \frac{\dot m_1 w_1 + \dot m_2 w_2}{\dot m_1 + \dot m_2}.$$

To je tehtano povprečje, zato $w$ vedno leži med $w_1$ in $w_2$. Če enačbo preuredimo v $\dot m_1 (w - w_1) = \dot m_2 (w_2 - w)$, dobimo **pravilo vzvoda**

$$\frac{\dot m_1}{\dot m_2} = \frac{w_2 - w}{w - w_1}.$$

Beri ga kot gugalnico: podprta je v $w$, tokova sedita v $w_1$ in $w_2$, težji sedi bliže podpori. Enako velja za množinske deleže z množinami. Za prostornine ne velja nujno, ker se prostornine pri mešanju ne ohranjajo (etanol in voda se skrčita).

### Ko poteka reakcija: stopnja pretvorbe

Pri reakcijah računamo z množinami. Za reakcijo s stehiometričnimi koeficienti $\nu_i$ (reaktanti negativno, produkti pozitivno) se vse množine spremenijo usklajeno:

$$\dot n_i = \dot n_{i,0} + \nu_i\,\dot\xi$$

Količina $\dot\xi$ je **hitrost napredovanja reakcije** v $\mathrm{mol/s}$ in je za vse sestavine ista.

**Definicija.** **Stopnja pretvorbe** (konverzija) reaktanta $\mathrm{A}$ je delež dovedenega reaktanta, ki se porabi:

$$X = \frac{\dot n_{\mathrm{A},0} - \dot n_{\mathrm{A}}}{\dot n_{\mathrm{A},0}}$$

Navajamo jo za **omejujoči reaktant**, ki bi se pri popolni reakciji porabil prvi. **Prebitek** drugega reaktanta je delež, za katerega ga dovedemo več, kot ga zahteva popolna pretvorba omejujočega. Če potekajo še stranske reakcije, potrebujemo tudi **selektivnost**: delež porabljenega reaktanta, ki je dal želeni produkt. **Izkoristek** je zmnožek stopnje pretvorbe in selektivnosti.

### Recikel

Veliko reakcij se ustavi, ko je pretvorjena šele četrtina reaktanta. Ostanka ne zavržemo, ampak ga ločimo od produkta in vrnemo pred reaktor.

:::risba skica
opis: Shema z reciklom. Svež dotok F vstopi v mešalno točko M, od tam gre tok N v reaktor in nato v ločilnik. Iz ločilnika desno izstopa produkt. Nepretvorjeni reaktant gre navzdol in nazaj proti mešalni točki kot recikel. Iz recikla se spodaj odcepi izpust. Črtkana meja obkroža vse naprave; prečkajo jo samo dotok, produkt in izpust.
območje: 0; 0 .. 14; 7
pravokotnik: 1,5; 1,5 .. 12; 6,4 | siva črtkano
puščica: 0; 5 -> 2,4; 5
napis: 0,7; 5,1 | F | nad
krog: 2,8; 5 | 0,4 | modra
napis: 2,8; 5 | M | sredina
puščica: 3,2; 5 -> 4,8; 5 | N | nad
pravokotnik: 4,8; 4,3 .. 7,2; 5,7 | modra debelo
napis: 6; 5 | reaktor | sredina
puščica: 7,2; 5 -> 8,6; 5
pravokotnik: 8,6; 4,3 .. 11,2; 5,7 | modra debelo
napis: 9,9; 5 | ločilnik | sredina
puščica: 11,2; 5 -> 13,9; 5
napis: 13,05; 5,1 | produkt | nad
črta: 9,9; 4,3 -> 9,9; 2,4 -> 2,8; 2,4 | oranžna debelo
črta: 2,8; 2,4 -> 2,8; 4,6 | oranžna debelo puščica
napis: 5; 2,5 | recikel | nad
črta: 7,5; 2,4 -> 7,5; 0,4 | oranžna debelo puščica
napis: 7,7; 0,8 | izpust | desno
podnapis: Reaktor z reciklom in izpustom
:::

Pri tej shemi lahko mejo narišemo na več načinov. Okrog **celotne naprave** recikla sploh ne vidimo, ker meje ne prečka. Okrog **mešalne točke** ga vidimo kot vstop. Spretnost pri bilancah je v izbiri meje, ki prereže čim manj neznanih tokov.

Zato ločimo dve stopnji pretvorbe. **Enoprehodna** $X$ se nanaša na tok $N$, ki vstopi v reaktor, **skupna** $X_\mathrm{s}$ na svež dotok $F$.

:::premisli
V enem prehodu skozi reaktor se pretvori $25\,\%$ reaktanta. Ločilnik je popoln, ves nepretvorjeni reaktant vrnemo, izpusta ni in dotok je čist. Kolikšen delež svežega reaktanta na koncu postane produkt? Kolikokrat večji od svežega dotoka je tok skozi reaktor?
---
Ves, $100\,\%$. V stacionarnem stanju se reaktant ne kopiči, izstopa zanj pa ni, zato se mora v napravi porabiti natanko toliko, kolikor ga priteče. Ker je porabljena četrtina toka $N$ enaka $F$, je $N = 4F$. Popolno pretvorbo plačamo z večjim reaktorjem in črpalkami.
:::

**Izrek.** Naj v stacionarnem stanju edini svež dotok reaktanta $\mathrm{A}$ znaša $F$. Reaktor pretvori delež $X$ toka $N$, $0 < X \le 1$, delež $r$ nepretvorjenega reaktanta, $0 \le r \le 1$, pa se vrne na vstop. Tedaj je

$$X_\mathrm{s} = \frac{X}{1 - r(1 - X)}.$$

**Dokaz.** Iz reaktorja izstopa $(1 - X)N$ reaktanta, vrne se $r(1 - X)N$. Bilanca mešalne točke je $N = F + r(1 - X)N$, zato $N = F/(1 - r(1 - X))$; imenovalec je vsaj $X > 0$. Porabi se $XN$, in ker je $X_\mathrm{s} = XN/F$, formula sledi. ∎

Vrnimo se k dotoku iz prakse, ki ni čist. Vsebuje **inert**, snov, ki ne reagira. Če gre v celoti v recikel, zanj ni izhoda in se v napravi nabira, dokler ne izrine reaktantov. Zato del recikla ves čas odvajamo kot **izpust** (angl. *purge*). V stacionarnem stanju skozenj odteče natanko toliko inerta, kolikor ga priteče s svežim dotokom. Z izpustom izgubimo tudi nekaj reaktanta: majhen izpust pomeni malo izgub in veliko inerta v reaktorju, velik izpust obratno.

Skica kaže tako napravo za sintezo metanola; računali jo bomo v Primeru 3. Napovej, kaj se zgodi z metanom in z izgubami $\mathrm{CO}$, če izpust pripreš na polovico, nato poskusi. Pri vsaki meji preveri še, ali se bilanca izide.

:::skica recikel/izpust
opis: Interaktivna skica. Naprava za metanol dobi 100 kmol/h svežega plina: 32 CO, 64 vodika in 4 metana, ki ne reagira. V enem prehodu reagira 20 % CO. Na začetku gre v izpust 8,1 % plina iz ločilnika: v reaktor teče 412 kmol/h plina z 12 % metana, recikel je 312, izpust 27,5 in metanola nastane 24,2 kmol/h, skupna pretvorba je 75,6 %. Učenec spreminja delež izpusta in izbira mejo: celotna naprava, mešalna točka ali reaktor. Pri izpustu 4 % je metana v reaktorju 19,5 %, skupna pretvorba pa 86,2 %.
:::

Sorodna rešitev je **obvod** (angl. *bypass*): del toka napravo preskoči in se ji pridruži šele za njo. Z njim natančno nastavimo končno sestavo.

### Postopek

(1) Nariši shemo in vpiši vse znane tokove in sestave. (2) Izberi **osnovo**, na primer $100\,\mathrm{kg}$ dotoka ali eno uro obratovanja. (3) Izberi mejo in preštej neznanke ter neodvisne bilance. (4) Začni pri vezni sestavini ali pri celotni napravi, šele nato reži notranje tokove. (5) Rezultat preizkusi z bilanco, ki je še nisi uporabil.

## Rešeni primeri

### Primer 1 (lažji): razkužilo iz dveh zalog

V laboratoriju potrebujemo $5{,}00\,\mathrm{kg}$ raztopine s $70{,}0\,\%$ etanola (masni delež). Na voljo sta $96{,}0$-odstotni etanol in regenerirana raztopina s $30{,}0\,\%$ etanola. Koliko katere odtehtamo?

**Podatki:** $m = 5{,}00\,\mathrm{kg}$, $w = 0{,}700$, $w_1 = 0{,}960$, $w_2 = 0{,}300$
**Iščemo:** masi $m_1$ in $m_2$

:::formula
$m_1 + m_2 = m$, $m_1w_1 + m_2w_2 = mw$
:::

**Rešitev:**

1. V mešanici mora biti $5{,}00 \cdot 0{,}700 = 3{,}50\,\mathrm{kg}$ etanola.
2. Iz celotne bilance je $m_2 = 5{,}00 - m_1$. Vstavimo v bilanco etanola:

   $$0{,}960\,m_1 + 0{,}300\,(5{,}00 - m_1) = 3{,}50$$

3. Izrazimo močnejšo raztopino, šibkejša je razlika do celote:

   $$m_1 = (3{,}50 - 1{,}50)/0{,}660 \approx 3{,}03\,\mathrm{kg}$$

   $$m_2 \approx 1{,}97\,\mathrm{kg}$$

4. Preizkus z vodo, ki je še nismo uporabili:

   $$m_\mathrm{voda} = 0{,}040 \cdot 3{,}03 + 0{,}700 \cdot 1{,}97 \approx 1{,}50\,\mathrm{kg}$$

   To je res $30\,\%$ od $5{,}00\,\mathrm{kg}$.
5. Odgovor: odtehtamo $3{,}03\,\mathrm{kg}$ močnejše in $1{,}97\,\mathrm{kg}$ šibkejše raztopine.

### Primer 2: zgoščevanje soka z obvodom

Jabolčni sok z $12{,}0\,\%$ suhe snovi zgoščujemo na $42{,}0\,\%$. Uparjalnik bi ob tem izgubil arome, zato del svežega soka pošljemo po obvodu mimo njega in ga na koncu primešamo koncentratu s $60{,}0\,\%$ suhe snovi. Dotok je $1000\,\mathrm{kg/h}$. Določi tok izdelka, odparjeno vodo in obvod.

**Podatki:** $F = 1000\,\mathrm{kg/h}$, $w_F = 0{,}120$, koncentrat iz uparjalnika $w_K = 0{,}600$, izdelek $w_P = 0{,}420$
**Iščemo:** izdelek $P$, vodo $V$, obvod $B$

:::formula
$F w_F = P w_P$, $F = P + V$, $B w_F + K w_K = P w_P$, $B + K = P$
:::

**Rešitev:**

1. Meja okrog celotne naprave: prečkajo jo le dotok, izdelek in vodna para. Suha snov je vezna sestavina:

   $$P = 1000 \cdot 0{,}120/0{,}420 \approx 285{,}7\,\mathrm{kg/h}$$

2. Razlika do dotoka je odparjena voda:

   $$V = 1000 - 285{,}7 = 714{,}3\,\mathrm{kg/h}$$

3. Meja okrog točke mešanja, da obvod prerežemo. Vstavimo $K = P - B$:

   $$0{,}120\,B + 0{,}600\,(285{,}7 - B) = 120$$

4. Izrazimo obvod:

   $$B = (0{,}600 \cdot 285{,}7 - 120)/0{,}480 \approx 107\,\mathrm{kg/h}$$

5. Preizkus z uparjalnikom: vanj teče $893\,\mathrm{kg/h}$ soka s $107\,\mathrm{kg/h}$ suhe snovi, iz njega $K \approx 178{,}6\,\mathrm{kg/h}$; delež je $107{,}1/178{,}6 \approx 0{,}600$.
6. Odgovor: dobimo $286\,\mathrm{kg/h}$ izdelka, odparimo $714\,\mathrm{kg/h}$ vode, po obvodu teče $107\,\mathrm{kg/h}$, slabih $11\,\%$ soka.

### Primer 3 (težji): sinteza metanola z reciklom in izpustom

Metanol nastaja po reakciji $\mathrm{CO} + 2\,\mathrm{H_2} \to \mathrm{CH_3OH}$. Svež plin ($100\,\mathrm{kmol/h}$) vsebuje $32\,\%$ $\mathrm{CO}$, $64\,\%$ $\mathrm{H_2}$ in $4\,\%$ metana, ki je inerten (množinski deleži). V enem prehodu se pretvori $20\,\%$ $\mathrm{CO}$. Ves metanol izločimo s kondenzacijo, preostali plin vračamo, del pa izpuščamo. Na vstopu v reaktor sme biti največ $12\,\%$ metana. Določi izpust, proizvodnjo metanola, recikel in skupno stopnjo pretvorbe $\mathrm{CO}$, če obratujemo na tej meji.

**Podatki:** $F = 100\,\mathrm{kmol/h}$, $x_{\mathrm{CO}} = 0{,}32$, $x_{\mathrm{H_2}} = 0{,}64$, $x_{\mathrm{CH_4}} = 0{,}04$, $X = 0{,}20$, delež metana na vstopu v reaktor $0{,}12$
**Iščemo:** izpust $P$, metanol, recikel $R$, $X_\mathrm{s}$

:::formula
$pM = 4$, $N = 32 + (1 - p)(1 - X)N$; $p$ je delež plina iz ločilnika, ki gre v izpust, $N$ in $M$ sta toka $\mathrm{CO}$ in metana na vstopu v reaktor
:::

**Rešitev:**

1. Vodik je v svežem plinu in pri porabi v razmerju $2 : 1$ s $\mathrm{CO}$, zato je tako razmerje povsod. Na vstopu v reaktor so $N$ kmol/h $\mathrm{CO}$, $2N$ vodika in $M$ metana.
2. Omejitev: $M = 0{,}12\,(3N + M)$, torej $M = 0{,}36N/0{,}88 \approx 0{,}4091N$.
3. Metan lahko napravo zapusti le skozi izpust: $pM = 4$, zato $pN = 4/0{,}4091 \approx 9{,}778$.
4. Bilanca $\mathrm{CO}$ v mešalni točki:

   $$N = 32 + 0{,}80N - 0{,}80\,pN$$

   Vstavimo $pN$ in preuredimo:

   $$0{,}20N = 32 - 7{,}822 = 24{,}178$$
5. Sledi $N \approx 120{,}9\,\mathrm{kmol/h}$, $M \approx 49{,}5\,\mathrm{kmol/h}$ in $p \approx 0{,}0809$.
6. Izpust: $7{,}82$ $\mathrm{CO}$, $15{,}64$ $\mathrm{H_2}$ in $4{,}00$ metana, skupaj $P \approx 27{,}5\,\mathrm{kmol/h}$.
7. Metanola nastane $XN = 24{,}2\,\mathrm{kmol/h}$, zato $X_\mathrm{s} = 24{,}18/32 \approx 0{,}756$.
8. Iz ločilnika pride $80\,\%$ $\mathrm{CO}$ in vodika ter ves metan: $0{,}80 \cdot 3N = 2{,}4N$ in $M$, skupaj $339{,}6\,\mathrm{kmol/h}$. Recikel je ta plin brez izpusta:

   $$R = 339{,}6 - 27{,}5 = 312{,}1\,\mathrm{kmol/h}$$

9. Preizkus z maso: vstopi $1089{,}5\,\mathrm{kg/h}$, izstopita $774{,}7\,\mathrm{kg/h}$ metanola in $314{,}8\,\mathrm{kg/h}$ izpusta. Vsota se ujema.
10. Odgovor: izpuščamo $27{,}5\,\mathrm{kmol/h}$, vračamo $312\,\mathrm{kmol/h}$ in dobimo $24{,}2\,\mathrm{kmol/h}$ metanola. Recikel dvigne pretvorbo z $20\,\%$ na $75{,}6\,\%$.

### Primer 4 – zdaj ti: blato na čistilni napravi

Centrifuga na čistilni napravi dobi $500\,\mathrm{kg/h}$ blata z $2{,}0\,\%$ suhe snovi. Pogača ima $25\,\%$ suhe snovi, voda, ki odteka, pa $0{,}10\,\%$. Koliko pogače nastane in kolikšen delež suhe snovi zajame centrifuga?

**Podatki:** $F = 500\,\mathrm{kg/h}$, $w_F = 0{,}020$, $w_C = 0{,}25$, $w_V = 0{,}0010$
**Iščemo:** tok pogače $C$ in delež zajete suhe snovi

:::formula
$F = C + V$, $F w_F = C w_C + V w_V$
:::

**Rešitev:**

1. Suhe snovi priteče $500 \cdot 0{,}020 = 10{,}0\,\mathrm{kg/h}$. Gre v oba izstopa, zato vezne sestavine tu ni in potrebujemo obe enačbi.
2. V bilanco suhe snovi vstavimo $V = 500 - C$:

   $$10{,}0 = 0{,}25\,C + 0{,}0010\,(500 - C)$$

3. Zdaj ti: izračunaj $C$ in delež zajete suhe snovi.

:::premisli
Kolikšna sta tok pogače in delež zajete suhe snovi?
---
$C = 9{,}5/0{,}249 \approx 38{,}2\,\mathrm{kg/h}$. V pogači je $0{,}25 \cdot 38{,}15 \approx 9{,}54\,\mathrm{kg/h}$ suhe snovi, torej je zajame $95{,}4\,\%$. Preostalih $0{,}46\,\mathrm{kg/h}$ odteče z vodo.
:::

## Pogoste napake

- **Odstotke množimo z napačnim tokom.** Izdelek s $10\,\%$ vlage ne vsebuje $10\,\%$ vode glede na **začetno** maso. Delež se vedno nanaša na maso toka, v katerem ga merimo. Vlage ne odštevamo v odstotnih točkah, ampak računamo prek suhe snovi.
- **Ohranjanje skupne množine.** Ker se masa ohranja, se zdi samoumevno, da se tudi množina. Pri reakciji se ohranjajo le masa in atomi, zato skupnih molov na vstopu in izstopu ne izenačimo.
- **Zamenjava obeh stopenj pretvorbe.** Enoprehodno pretvorbo množimo s tokom **v reaktor**, skupno s svežim dotokom. Kdor pomnoži $X$ s $F$, podceni proizvodnjo.
- **Recikel v bilanci celotne naprave.** Tok, ki meje ne prečka, v bilanco ne sodi. Če ga prištejemo, ga štejemo dvakrat.
- **Ena enačba preveč.** Celotna bilanca in bilance vseh sestavin niso neodvisne. Sistem na videz ima dovolj enačb, pri reševanju pa ostane $0 = 0$.

## Povzetek

- **Splošna bilanca**: kopičenje = vstop − izstop + nastajanje − poraba.
- **Stacionarno stanje** nima kopičenja; masa na vstopu je enaka masi na izstopu tudi pri kemijski reakciji.
- Pri $N$ sestavinah brez reakcije je največ $N$ **neodvisnih bilanc**.
- **Mešanje** da tehtano povprečje:

$$w = \frac{\dot m_1 w_1 + \dot m_2 w_2}{\dot m_1 + \dot m_2}$$

- **Stopnja pretvorbe** je porabljeni delež dovedenega reaktanta:

$$X = \frac{\dot n_{\mathrm{A},0} - \dot n_{\mathrm{A}}}{\dot n_{\mathrm{A},0}}$$

- **Recikel** poveča skupno pretvorbo ($r$ je vrnjeni delež nepretvorjenega reaktanta):

$$X_\mathrm{s} = \frac{X}{1 - r(1 - X)}$$

- **Izpust** odvaja inert; v stacionarnem stanju ga odteče toliko, kolikor ga priteče.

## Za izpit

Znati moraš povedati:

- splošno bilanco z vsemi členi in pogoji, pri katerih posamezni člen odpade;
- zakaj je celotna masna bilanca veljavna tudi pri reakciji in koliko bilanc je neodvisnih;
- izpeljavo formule za mešanje in pravila vzvoda;
- definicije stopnje pretvorbe, selektivnosti, izkoristka in prebitka;
- izpeljavo zveze med enoprehodno in skupno stopnjo pretvorbe;
- vlogo recikla, izpusta in obvoda.

### Naloga 1: dehidrogenacija propana

Propen pridobivamo z reakcijo $\mathrm{C_3H_8} \to \mathrm{C_3H_6} + \mathrm{H_2}$, stranska reakcija je $\mathrm{C_3H_8} \to \mathrm{C_2H_4} + \mathrm{CH_4}$. Enoprehodna pretvorba propana je $40\,\%$, selektivnost za propen $90\,\%$. Ločilnik vrne v reaktor $95\,\%$ nepretvorjenega propana, z njim pa žal tudi $2{,}0\,\%$ propena iz iztoka reaktorja. Vračeni propen v reaktorju ne reagira. Svež dotok je čist propan, izpusta ni. Proizvesti želimo $100\,\mathrm{kmol/h}$ propena. Določi tok propana v reaktor, svež dotok, recikel, skupno pretvorbo in sestavo plina, ki zapušča napravo.

**Rešitev:**

1. Naj bo $N$ tok propana v reaktor. Porabi se $0{,}40N$; od tega da $0{,}90 \cdot 0{,}40N = 0{,}36N$ propen in $0{,}04N$ stranska produkta.
2. Bilanca propena za celotno napravo v stacionarnem stanju: kar nastane, izstopi. Zato $0{,}36N = 100$ in $N \approx 277{,}8\,\mathrm{kmol/h}$. Vračeni propen tu ne nastopa, ker meje ne prečka.
3. Nepretvorjenega propana je $0{,}60N$, vrne se $0{,}95 \cdot 0{,}60N = 0{,}57N$. Bilanca mešalne točke da svež dotok:

   $$F = N - 0{,}57N = 0{,}43N \approx 119{,}4\,\mathrm{kmol/h}$$

4. V reciklu je propana $0{,}57N \approx 158{,}3\,\mathrm{kmol/h}$. Tok propena $G$ v njem dobimo iz $G = 0{,}020\,(G + 100)$, torej $G = 2{,}0/0{,}98 \approx 2{,}04\,\mathrm{kmol/h}$. Recikel je skupaj $160{,}4\,\mathrm{kmol/h}$.
5. Porabi se $0{,}40N$, dovedemo $0{,}43N$, zato je skupna pretvorba

   $$X_\mathrm{s} = 0{,}40/0{,}43 \approx 0{,}930.$$

   Izrek da isto:

   $$X_\mathrm{s} = \frac{0{,}40}{1 - 0{,}95 \cdot 0{,}60} \approx 0{,}930$$
6. Napravo zapustijo: propan, ki se ne vrne ($0{,}60N - 0{,}57N$), $0{,}03N \approx 8{,}33$, propen $100$, vodik $100$, eten $11{,}11$ in metan $11{,}11$, skupaj $230{,}6\,\mathrm{kmol/h}$.
7. Preizkus z ogljikom (v $\mathrm{kmol/h}$), najprej vstop, nato izstop:

   $$n_\mathrm{vst} = 3 \cdot 119{,}44 \approx 358{,}3$$

   $$n_\mathrm{izst} = 3 \cdot (8{,}33 + 100) + 2 \cdot 11{,}11 + 11{,}11 \approx 358{,}3$$

8. Odgovor: v reaktor teče $278\,\mathrm{kmol/h}$ propana, svežega potrebujemo $119\,\mathrm{kmol/h}$, recikel je $160\,\mathrm{kmol/h}$, skupna pretvorba $93{,}0\,\%$. Množina na izstopu je skoraj dvakrat večja od vstopne, masa pa enaka.

### Naloga 2: praženje cinkovega sulfida

Pražilna peč dobi na uro $1000\,\mathrm{kg}$ koncentrata z $80{,}0\,\%$ $\mathrm{ZnS}$ ($97{,}44\,\mathrm{kg/kmol}$), ostalo je inertna jalovina. Poteka $2\,\mathrm{ZnS} + 3\,\mathrm{O_2} \to 2\,\mathrm{ZnO} + 2\,\mathrm{SO_2}$, pretvorba je $95{,}0\,\%$. Zrak ($21\,\%$ $\mathrm{O_2}$, $79\,\%$ $\mathrm{N_2}$) dovajamo s $40\,\%$ prebitkom. Določi množinski delež $\mathrm{SO_2}$ v plinu in maso praženca. ($M(\mathrm{ZnO}) = 81{,}38\,\mathrm{kg/kmol}$)

**Rešitev:**

1. Osnova je ena ura. Koncentrat vsebuje $800\,\mathrm{kg}$ $\mathrm{ZnS}$:

   $$n(\mathrm{ZnS}) = 800/97{,}44 \approx 8{,}210\,\mathrm{kmol}$$

   Reagira $0{,}950 \cdot 8{,}210 \approx 7{,}800\,\mathrm{kmol}$.
2. Prebitek se nanaša na **popolno** pretvorbo: potrebnega in dovedenega kisika je

   $$n_\mathrm{potr} = 1{,}5 \cdot 8{,}210 \approx 12{,}32\,\mathrm{kmol}$$

   $$n_\mathrm{dov} = 1{,}40 \cdot 12{,}315 \approx 17{,}24\,\mathrm{kmol}$$

   Z njim pride dušik:

   $$n(\mathrm{N_2}) = 17{,}24 \cdot 0{,}79/0{,}21 \approx 64{,}86\,\mathrm{kmol}$$
3. V plinu so $\mathrm{SO_2}$: $7{,}80$; $\mathrm{O_2}$: $17{,}24 - 1{,}5 \cdot 7{,}80 = 5{,}54$; $\mathrm{N_2}$: $64{,}86$; skupaj $78{,}20\,\mathrm{kmol}$.
4. Delež $\mathrm{SO_2}$ je $7{,}80/78{,}20 \approx 0{,}0997$.
5. Praženec: $\mathrm{ZnO}$ $7{,}800 \cdot 81{,}38 \approx 634{,}7\,\mathrm{kg}$, nepretvorjeni $\mathrm{ZnS}$ $0{,}050 \cdot 800 = 40\,\mathrm{kg}$ in jalovina $200\,\mathrm{kg}$.
6. Odgovor: plin vsebuje $10{,}0\,\%$ $\mathrm{SO_2}$, dovolj za proizvodnjo žveplove kisline; praženca je $875\,\mathrm{kg}$.

### Naloga 3: teorija

Izpelji zvezo med $X$ in $X_\mathrm{s}$ pri reciklu ter navedi pogoje. Nato utemelji: če svež dotok vsebuje inert, ki ves ostaja v reciklu, in izpusta ni, stacionarno stanje ne obstaja.

**Rešitev:**

1. Pogoji: stacionarno stanje, svež dotok $F$ je edini vir reaktanta, reaktor pretvori delež $X$ vstopnega toka $N$ ($0 < X \le 1$), vrne se delež $r$ nepretvorjenega.
2. Bilanca mešalne točke: $N = F + r(1 - X)N$, od koder $N = F/(1 - r(1 - X))$.
3. Porabi se $XN$, zato

   $$X_\mathrm{s} = \frac{XN}{F} = \frac{X}{1 - r(1 - X)}.$$

4. Za inert $\mathrm{I}$ napišemo splošno bilanco celotne naprave. Ne nastaja in se ne porablja, izstopa zanj ni: $\mathrm{d}n_\mathrm{I}/\mathrm{d}t = F_\mathrm{I}$, kjer je $F_\mathrm{I}$ njegov dotok.
5. Ker je $F_\mathrm{I} > 0$, množina inerta v napravi ves čas enakomerno narašča. V stacionarnem stanju bi morala biti konstantna, kar je protislovje. Stacionarno stanje je mogoče šele, ko inert dobi izhod.

## Drugače: Z analogijo

Predstavljaj si vajalnico s hodnikom. Vsako uro pride $20$ študentov, vaja pa v enem poskusu uspe le vsakemu četrtemu. Kdor je ne opravi, gre po stranskem hodniku nazaj na začetek vrste.

- Ko se stanje ustali, mora vsako uro oditi $20$ študentov. V vrsti jih je zato na uro $80$: $20$ novih in $60$ ponavljalcev. Ponavljalci so **recikel**.
- Vratar pri vhodu v stavbo ponavljalcev ne opazi. Šteje le $20$ noter in $20$ ven, kot bilanca **celotne naprave**.
- Včasih zaide v vrsto kdo, ki vaje sploh ne dela in samo kroži. To je **inert**. Če ga nihče ne pospremi ven, jih je v vrsti vsako uro več. Redar, ki ves čas odslavlja majhen del vrste, je **izpust**; z zgubljenimi obiskovalci odslovi tudi kakšnega pravega študenta.

Analogija odpove pri reakcijah: študent ostane en študent, molekule pa se združujejo in razpadajo, zato se njihovo število spreminja.

## Drugače: Uporaba v stroki

- **Biotehnologija.** Iz bilance ogljika v bioreaktorju (sladkor noter; biomasa, produkt in $\mathrm{CO_2}$ ven) sproti ocenijo, koliko sladkorja gre v produkt. Merijo le izstopni plin.
- **Živilstvo.** Suha snov je vezna sestavina pri sušenju, zgoščevanju in soljenju. Tehnolog z njo napove maso sira ali suhega sadja iz ene serije.
- **Okolje.** Na čistilni napravi vračajo aktivno blato v prezračevalni bazen (recikel), presežek pa odvzemajo (izpust). Razmerje določa, kako dolgo mikrobi ostanejo v sistemu.
- **Metalurgija.** V pretaljenem odpadnem jeklu se nabira baker, ki ga peč ne odstrani. Obnaša se kot inert v reciklu, zato odpadku dodajajo surovo železo.
- **Laboratorij.** Pred poročilom o izkoristku sinteze seštejejo mase vseh frakcij. Če bilanca ni sklenjena na nekaj odstotkov, izkoristku ne zaupajo.

## Preveri se

? V stacionarno delujočem reaktorju poteka $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$. Tri od naštetih količin so na vstopu in izstopu enake, ena ne. Katera je vsiljivka?
- skupni masni tok
~ Masa se pri kemijski reakciji ohranja, zato sta masna toka enaka.
- množinski tok vodikovih atomov, vezanih v vse snovi
~ Reakcija atome samo prerazporedi; vsak element se ohranja.
+ skupni množinski tok vseh snovi
- masni tok inertnega argona
~ Argon ne nastaja in se ne porablja, zato ga izstopi toliko, kolikor vstopi.
> Iz $4$ molov reaktantov nastaneta $2$ mola produkta, zato skupna množina pada. Ohranjajo se masa in atomi.

? Uparjalnik na sliki obratuje stacionarno, v pari ni soli. Koliko kilogramov pare na uro odhaja?
:::risba skica
opis: Uparjalnik je pravokotnik. Z leve vstopa 1000 kg/h raztopine s 5 % soli. Na desni izstopa koncentrat s 25 % soli, tok ni znan. Navzgor izstopa para, tok ni znan.
območje: 0; 0 .. 12; 5
pravokotnik: 4,3; 0,8 .. 7,7; 2,8 | modra debelo
napis: 6; 1,8 | uparjalnik | sredina
puščica: 0,3; 1,8 -> 4,3; 1,8
napis: 2; 1,9 | 1000 kg/h | nad
napis: 2; 1,7 | 5 % soli | pod
puščica: 7,7; 1,8 -> 11,7; 1,8
napis: 9,9; 1,9 | koncentrat | nad
napis: 9,9; 1,7 | 25 % soli | pod
puščica: 6; 2,8 -> 6; 4,6 | para = ? | desno
:::
= 800 kg/h | 1
~ 200 | To je tok koncentrata: $1000 \cdot 0{,}05/0{,}25$. Para je razlika do dotoka.
~ 950 | To je vsa voda v dotoku, vendar je del ostane v koncentratu.
~ 750 | Odstotkov soli ne smeš odšteti od celote; najprej z bilanco soli določi koncentrat.
> Sol je vezna sestavina: koncentrata je $50/0{,}25 = 200\,\mathrm{kg/h}$, pare zato $1000 - 200 = 800\,\mathrm{kg/h}$.

? Naprava z reciklom in izpustom predeluje plin z malo argona. Operater ventil izpusta nekoliko pripre, dotok ostane enak. Kaj se zgodi, ko se vzpostavi novo stacionarno stanje?
- Skozi izpust odteka manj argona kot prej, v reaktorju ga je enako.
~ Potem bi ga priteklo več, kot ga odteče, in stanje ne bi bilo stacionarno.
+ Skozi izpust odteka enako argona kot prej, njegov delež v reciklu pa je večji.
- Delež argona v reciklu se zmanjša, ker ga manj zapusti napravo.
~ Ravno obratno: če ga nekaj časa odteka manj, se v napravi nabere.
- Nič, ker argon ne reagira.
~ Prav zato, ker ne reagira, je izpust zanj edini izhod in odprtost ventila določa njegov delež.
> Argona mora odteči toliko, kolikor ga priteče. Pri manjšem toku izpusta je to mogoče le, če je v njem delež argona večji.

? Stisnjen kazein (mlečna beljakovina) z maso $100\,\mathrm{kg}$ in $50\,\%$ vlage sušimo do $10\,\%$ vlage. Študent računa: (1) suhe snovi je $50\,\mathrm{kg}$; (2) po sušenju je vode $10\,\%$ od $100\,\mathrm{kg}$, torej $10\,\mathrm{kg}$; (3) odparimo razliko obeh mas vode. Kje je napaka?
- v koraku 1
~ Ta je pravilen: druga polovica mase je suha snov.
+ v koraku 2
- v koraku 3
~ Zamisel je pravilna: odparjena voda je res razlika med začetno in končno vodo.
- napake ni
~ Preveri delež v izdelku: $10\,\mathrm{kg}$ vode v $60\,\mathrm{kg}$ kazeina je skoraj $17\,\%$, ne $10\,\%$.
> Delež $10\,\%$ se nanaša na maso posušenega kazeina: $50/0{,}90 \approx 55{,}6\,\mathrm{kg}$. V njem je $5{,}6\,\mathrm{kg}$ vode, odparimo je $44{,}4\,\mathrm{kg}$.

? Razvrsti korake pri reševanju naloge z reciklom v smiseln vrstni red.
1. Narišem shemo in vpišem znane tokove in sestave.
2. Izberem osnovo za račun.
3. Napišem bilance za celotno napravo in določim tokove, ki prečkajo njeno mejo.
4. Prerežem recikel z mejo okrog mešalne točke in izračunam notranje tokove.
5. Rezultat preizkusim z bilanco, ki je še nisem uporabil.
> Bilanca celotne naprave recikla ne vsebuje, zato ima manj neznank. Notranji tokovi pridejo na vrsto šele, ko so zunanji znani.

:::simboli
\dot m, \dot m_1, \dot m_2 | masni tok | \dot m = \frac{m}{t} | kg/s
m, m_1, m_2 | masa | | kg
m_i | masa sestavine $i$ v sistemu | m_i = m\,w_i | kg
w, w_1, w_2 | masni delež sestavine | w = \frac{m_i}{m} | –
w_i | masni delež sestavine $i$ | w_i = \frac{m_i}{m} | –
n, n_i | množina | | kmol
n_\mathrm{vst}, n_\mathrm{izst} | tok ogljika na vstopu in izstopu | | kmol/h
n_\mathrm{potr}, n_\mathrm{dov} | potrebna in dovedena množina kisika | | kmol
R_i | hitrost nastajanja sestavine v reakcijah | | kg/s | za reaktante negativna
t | čas | | s
\dot n_i, \dot n_{i,0} | množinski tok sestavine $i$ | \dot n_i = \dot n_{i,0} + \nu_i\,\dot\xi | mol/s | indeks 0: na vstopu
\nu_i | stehiometrični koeficient | | – | za reaktante negativen
\dot\xi | hitrost napredovanja reakcije | \dot\xi = \frac{\dot n_i - \dot n_{i,0}}{\nu_i} | mol/s
\dot n_{\mathrm{A}}, \dot n_{\mathrm{A},0} | množinski tok reaktanta A | | mol/s | indeks 0: na vstopu
X | stopnja pretvorbe (v enem prehodu) | X = \frac{\dot n_{\mathrm{A},0} - \dot n_{\mathrm{A}}}{\dot n_{\mathrm{A},0}} | –
X_\mathrm{s} | skupna stopnja pretvorbe | X_\mathrm{s} = \frac{X}{1 - r(1 - X)} | –
r | vrnjeni delež nepretvorjenega reaktanta | | – | med 0 in 1
F | svež dotok | | kg/h
N | tok reaktanta na vstopu v reaktor | N = \frac{F}{1 - r(1 - X)} | kmol/h
M | tok metana na vstopu v reaktor | | kmol/h
p | delež plina, ki gre v izpust | | –
P | tok izdelka | P = \frac{F w_F}{w_P} | kg/h | v Primeru 3: izpust
V | tok odstranjene vode | V = F - P | kg/h
R | recikel | | kmol/h
B | obvod | | kg/h
K | koncentrat iz uparjalnika | K = P - B | kg/h
C | tok pogače | | kg/h
w_F, w_P, w_K, w_C, w_V | masni delež suhe snovi v toku | | – | indeks pove, kateri tok
:::

<<RACUN
vrednost: 2.00/0.99 | 2.020
resi: x+y=5, 0.96*x+0.3*y=3.5 | x, y | x=3.03, y=1.97
vrednost: 1000*0.12/0.42 | 285.7
resi: 0.12*x+0.6*(285.714286-x)=120 | x | 107.14
kemija: CO + 2 H2 -> CH3OH
resi: 0.2*x=32-0.8*4/(0.36/0.88) | x | 120.89
vrednost: 0.2*120.889/32 | 0.756
resi: 0.25*x+0.001*(500-x)=10 | x | 38.15
kemija: C3H8 -> C3H6 + H2
kemija: C3H8 -> C2H4 + CH4
vrednost: 0.43*100/0.36 | 119.4
vrednost: 0.4/(1-0.95*0.6) | 0.930
kemija: 2 ZnS + 3 O2 -> 2 ZnO + 2 SO2
molska: ZnS | 97.44
vrednost: 1000-1000*0.05/0.25 | 800
vrednost: 50-(50/0.9-50) | 44.4
>>
