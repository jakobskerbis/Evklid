---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Študentka pri vajah prečisti kalijev nitrat s prekristalizacijo. V vroči raztopini z maso $500\,\mathrm{g}$ je bilo $45\,\%$ $\mathrm{KNO_3}$, torej $225\,\mathrm{g}$. Raztopino ohladi na $20\,^\circ\mathrm{C}$, kristale odfiltrira, posuši in stehta: $121\,\mathrm{g}$. Kam je izginilo $104\,\mathrm{g}$ soli? Je razlila raztopino, je pustila kristale v čaši ali je tak rezultat pričakovan?

Odgovor da knjigovodstvo snovi. Kar je v postopek vstopilo, je iz njega izstopilo ali v njem ostalo, razen če se je pri reakciji spremenilo v drugo snov. Z istim računom tehnolog v sokarni določi, koliko vode je treba izpariti, varnostna inženirka oceni koncentracijo hlapov v delavnici, inženir v kotlovnici pa iz sestave dimnih plinov izračuna presežek zraka.

## Razlaga

### Najprej slika, nato bilanca

Prekristalizacijo narišemo kot škatlo. Kaj se v njej natančno dogaja, za zdaj ni pomembno; zanima nas, kaj prečka njen rob.

:::risba skica
opis: Bilančna shema prekristalizacije. V škatlo »hlajenje in filtracija« z leve vstopa 500 g raztopine s 45 % KNO₃. Desno zgoraj izstopajo kristali z maso K, desno spodaj matična lužnica z maso L. Črtkana črta okoli škatle je meja sistema.
območje: 0; 0 .. 330; 170
pravokotnik: 125; 50 .. 205; 110 | modra
napis: 165; 88 | hlajenje in
napis: 165; 70 | filtracija
puščica: 5; 80 -> 125; 80
napis: 50; 94 | 500 g
napis: 50; 64 | 45 % KNO₃
puščica: 205; 100 -> 325; 100
napis: 275; 114 | kristali K
puščica: 205; 60 -> 325; 60
napis: 275; 74 | lužnica L
črta: 105; 30 -> 225; 30 -> 225; 135 -> 105; 135 -> 105; 30 | siva črtkano
napis: 165; 150 | meja sistema
:::

Pri $20\,^\circ\mathrm{C}$ se v $100\,\mathrm{g}$ vode raztopi približno $31{,}6\,\mathrm{g}$ $\mathrm{KNO_3}$. Če se ravnotežje vzpostavi, voda ne izhlapi in so kristali suhi, lahko tabelo izpolnimo vrstico za vrstico (mase v gramih):

| Tok | voda | $\mathrm{KNO_3}$ |
|---|---|---|
| vroča raztopina | $275$ | $225$ |
| matična lužnica | $275$ | $86{,}9$ |
| kristali | $0$ | $138{,}1$ |

Vsa voda konča v lužnici in s seboj zadrži $275 \cdot 0{,}316 \approx 86{,}9\,\mathrm{g}$ soli. Kristalov je zato lahko največ $225 - 86{,}9 = 138{,}1\,\mathrm{g}$. Od »izgubljenih« $104\,\mathrm{g}$ jih je $86{,}9$ pričakovano v lužnici, pojasniti je treba le še razliko $17{,}1\,\mathrm{g}$: spiranje kristalov, ostanek na stenah čaše, prekratko hlajenje. Bilanca torej ni le račun, je tudi orodje za iskanje izgub.

### Sistem in splošna bilanca

**Definicija.** **Sistem** je del prostora, ki ga zamejimo z izbrano **mejo**. **Tok** je snov, ki mejo prečka; opišemo ga z masnim tokom $\dot m$ (kg/s) ali množinskim tokom $\dot n$ (mol/s) in s sestavo. **Masni delež** sestavine $i$ v toku je $w_i = \dot m_i/\dot m$, **množinski delež** pa $y_i = \dot n_i/\dot n$. V vsakem toku je vsota vseh deležev enaka $1$.

**Splošna bilanca sestavine.** Masa sestavine $i$ v sistemu se spreminja zaradi vtoka, iztoka in reakcije:

$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i.$$

Člen na levi je **akumulacija** (kopičenje). Člen $r_i$ je masa sestavine, ki v časovni enoti nastane z reakcijami, zmanjšana za porabljeno; za reaktant je negativen, za produkt pozitiven, za snov, ki ne reagira, enak nič.

**Definicija.** **Stacionarno stanje** je stanje, v katerem se količine v sistemu ne spreminjajo s časom; akumulacija je $0$. Proces je **kontinuiren**, če snov ves čas doteka in odteka, in **šaržen**, če med potekom ne prečka meje. Pri šaržnem procesu isto bilanco zapišemo za celoten časovni interval: končno = začetno + nastalo − porabljeno. Kontinuiren proces ni nujno stacionaren: med zagonom se količine v napravi še spreminjajo.

Kateri člen odpade, je odvisno od tega, kaj štejemo:

| Kaj štejemo | Člen reakcije |
|---|---|
| skupna masa | nič |
| atomi elementa | nič |
| posamezna snov | iz stehiometrije |

Prvi vrstici veljata, če ni jedrskih reakcij.

Skupno število molov v tabeli namerno manjka. Pri $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$ iz štirih molov nastaneta dva, masa pa ostane enaka.

### Koliko enačb imamo v resnici

**Izrek.** V sistemu z $N$ sestavinami je bilanca skupne mase vsota $N$ bilanc sestavin. Od teh $N + 1$ enačb jih je zato neodvisnih največ $N$.

**Dokaz.** Seštejemo bilance vseh sestavin. V vsakem toku je $\sum_i \dot m_i = \dot m\sum_i w_i = \dot m$. Reakcije maso samo prerazporejajo med snovmi, zato je $\sum_i r_i = 0$. Ostane

$$\frac{\mathrm{d}m}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m - \sum_\mathrm{izst}\dot m,$$

kar je bilanca skupne mase. Ta enačba torej ne prinese nove informacije; z njo lahko nadomestimo eno od bilanc sestavin ali preverimo rezultat. ∎

**Prostostne stopnje.** Pred računanjem preštejemo: število neznank minus število neodvisnih enačb (bilance, vsote deležev in dodatni podatki, na primer topnost ali razmerje tokov). Če je razlika $0$ in si enačbe ne nasprotujejo, je linearni bilančni sistem rešljiv z eno rešitvijo. Če je pozitivna, podatek manjka; če je negativna, jih je preveč in se lahko tudi izključujejo.

**Osnova za račun.** Pri linearnih bilancah vsi tokovi rastejo sorazmerno, sestave pa ostanejo enake. Kadar noben tok ni predpisan, si zato izberemo priročno osnovo, na primer $100\,\mathrm{mol}$ ali $1000\,\mathrm{kg/h}$, in rezultat na koncu preračunamo.

### Mešanje in pravilo vzvoda

V mešalnik tečeta tokova $\dot m_1$ in $\dot m_2$ z masnima deležema iste sestavine $w_1 < w_2$, izteka zmes z deležem $w$. Naj bo stanje stacionarno in naj sestavina ne reagira.

**Izpeljava.** Skupna bilanca je $\dot m = \dot m_1 + \dot m_2$, bilanca sestavine pa $\dot m_1w_1 + \dot m_2w_2 = \dot mw$. Vstavimo prvo v drugo in uredimo:

$$\dot m_1\,(w - w_1) = \dot m_2\,(w_2 - w).$$

To je **pravilo vzvoda**: tokova sta v obratnem razmerju z razdaljama njunih deležev do deleža zmesi. Ker sta oba tokova pozitivna, je $w_1 < w < w_2$; z mešanjem dveh raztopin ne dobiš bolj koncentrirane od močnejše. Na številski premici za redčenje $93{,}8$-odstotnega etanola z vodo na $62{,}4\,\%$:

:::risba premica
opis: Številska premica masnega deleža etanola v odstotkih od 0 do 100. Voda je pri 0, zmes pri 62,4 in koncentrirani etanol pri 93,8. Razdalja od vode do zmesi je 62,4, od zmesi do etanola 31,4.
od: 0
do: 100
korak: 20
točka: 0 | voda
točka: 62,4 | zmes
točka: 93,8 | etanol
interval: 0 .. 62,4 | 62,4
interval: 62,4 .. 93,8 | 31,4
:::

Razdalja do vode je približno dvakrat daljša, zato potrebujemo približno dvakrat več etanola kot vode. Daljši krak pripada *nasprotnemu* toku.

Isto pravilo velja, kadar se tok z deležem $w$ *razdeli* na tokova z deležema $w_1$ in $w_2$: bilanci sta enaki, le puščice so obrnjene.

Seštevamo mase, ne prostornin. Etanol in voda se pri mešanju skrčita, zato je prostornina zmesi manjša od vsote. Prostornine se seštejejo pri idealnih zmeseh, na primer pri idealnih plinih z istim tlakom in temperaturo.

### Reakcija: doseg in stopnja pretvorbe

Za reakcijo s stehiometrijskimi koeficienti $\nu_i$ (reaktanti negativni, produkti pozitivni) vse množine opiše ena neznanka, **doseg reakcije** $\dot\xi$ (mol/s):

$$\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\,\dot\xi.$$

**Definicija.** **Stopnja pretvorbe** reaktanta A je delež vstopnega reaktanta, ki je reagiral:

$$X = \frac{\dot n_{A,\mathrm{vst}} - \dot n_{A,\mathrm{izst}}}{\dot n_{A,\mathrm{vst}}}.$$

Navadno jo podamo za **omejujoči reaktant**, to je tistega, ki bi ga pri popolni reakciji najprej zmanjkalo. Pretvorba ne pove, v kaj se je A spremenil. Če tečejo stranske reakcije, potrebujemo še **izkoristek**: množino želenega produkta, deljeno z množino, ki bi nastala, če bi ves dovedeni omejujoči reaktant reagiral po želeni reakciji.

### Recikel in izpust

V mnogih reaktorjih v enem prehodu reagira le del surovine. Nezreagirano ločimo od produkta in vrnemo na začetek; ta povratni tok je **recikel**.

:::risba skica
opis: Proces z reciklom. Svež tok vstopa z leve v točko mešanja, od tam gre v reaktor in nato v ločevanje. Iz ločevanja desno izstopa produkt, spodaj pa se nezreagirana snov vrača kot recikel v točko mešanja. Iz recikla se navzdol odcepi majhen tok, izpust. Črtkana meja celotnega procesa seka samo svež tok, produkt in izpust, recikla ne.
območje: 0; 0 .. 345; 190
puščica: 3; 120 -> 52; 120
napis: 16; 134 | svež
krog: 60; 120 | 8
puščica: 68; 120 -> 108; 120
pravokotnik: 108; 98 .. 172; 142 | modra
napis: 140; 120 | reaktor
puščica: 172; 120 -> 205; 120
pravokotnik: 205; 98 .. 283; 142 | zelena
napis: 244; 120 | ločevanje
puščica: 283; 120 -> 342; 120
napis: 321; 134 | produkt
črta: 244; 98 -> 244; 55 -> 60; 55
puščica: 60; 55 -> 60; 112
napis: 105; 68 | recikel
puščica: 185; 55 -> 185; 6
napis: 193; 16 | izpust | desno
črta: 34; 32 -> 291; 32 -> 291; 160 -> 34; 160 -> 34; 32 | siva črtkano
napis: 164; 174 | meja celotnega procesa
:::

Isti proces lahko zamejimo na več načinov. Meja okoli celote recikla ne seka, zato v skupni bilanci ne nastopa. Meja okoli reaktorja, ločevanja ali točke mešanja ga pokaže. Od tod dve različni pretvorbi: **pretvorba v enem prehodu** $X$ (glede na vstop v *reaktor*) in **skupna pretvorba** $X_\mathrm{sk}$ (glede na *svež tok*).

**Izrek.** Svež tok $\dot n_0$ vsebuje reaktant A, recikel vrne delež $\varphi$ nezreagiranega A, pretvorba v enem prehodu je $X > 0$. V stacionarnem stanju je

$$X_\mathrm{sk} = \frac{X}{1 - \varphi\,(1 - X)}.$$

**Dokaz.** Naj v reaktor vstopa $\dot n_1$ reaktanta A. Iz njega ga izstopi $(1 - X)\dot n_1$, vrne se ga $\varphi(1 - X)\dot n_1$. Bilanca A v točki mešanja je $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$, torej $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$. V reaktorju na časovno enoto reagira $X\dot n_1$. To delimo z $\dot n_0$ in dobimo trditev. ∎

:::risba graf
opis: Skupna pretvorba v odvisnosti od deleža φ nezreagirane snovi, ki se vrne v reaktor. Krivulja se začne pri pretvorbi v enem prehodu X = {p} in pri popolnem reciklu φ = 1 doseže 1. Pri majhnem X je dolgo položna in se strmo dvigne šele blizu φ = 1. V aplikaciji se X spreminja z drsnikom.
x: 0 .. 1 | 0,2 | φ
y: 0 .. 1,1 | 0,2 | skupna pretvorba
drsnik: p | 0,05 .. 0,95 | 0,05 | 0,25 | pretvorba v enem prehodu X
f: p/(1-x*(1-p)) | modra debelo
točka: 0; p | brez recikla | desno pod
točka: 1; 1 | popoln recikel | levo nad
podnapis: Skupna pretvorba pri X = {p}
:::

V aplikaciji premakni $X$ na $0{,}05$: velik del koristi recikla se pokaže šele, ko se vrne skoraj vsa nezreagirana snov.

:::premisli
Recikel v skupni bilanci ne nastopa. Ali je torej vseeno, ali je velik ali majhen?
---
Ni vseeno. Skupna bilanca pove, koliko surovine porabimo in koliko produkta dobimo, ne pa, kako veliki so tokovi v notranjosti. Ti določajo velikost reaktorja, cevi in črpalk ter porabo energije za ločevanje. Pri $X = 0{,}05$ in popolnem reciklu ($\varphi = 1$, zato $\dot n_1 = \dot n_0/X$) skozi reaktor teče dvajsetkrat toliko reaktanta A, kot ga je v svežem toku.
:::

Kaj pa, če surovina vsebuje nekaj **inerta**, snovi, ki ne reagira? Če inert ne izstopa niti s produktom niti drugje, se v zanki kopiči in stacionarno stanje ne obstaja. Zato del recikla odvajamo; ta tok je **izpust** (angl. *purge*). Ko je izpust edina pot iz procesa, je v stacionarnem stanju

$$\dot n_0\,y_0 = \dot n_{\mathrm{izp}}\,y_\mathrm{izp},$$

kjer sta $y_0$ in $y_\mathrm{izp}$ množinska deleža inerta v svežem toku in v izpustu.

Skica kaže zanko za sintezo amonijaka, v katero z $100\,\mathrm{kmol/h}$ svežega plina priteka $1\,\mathrm{kmol/h}$ argona (računsko jo obravnava Primer 3). Najprej zapri izpust in opazuj argon, recikel in skupno pretvorbo. Nato nastavi izpust na $4\,\mathrm{kmol/h}$ in pritiskaj »Še 100 obhodov«, dokler skica ne sporoči, da je zanka ustaljena. Koliko argona takrat odteka z izpustom?

:::skica zanka-z-izpustom/amonijak
opis: Interaktivna skica zanke za sintezo amonijaka. Na začetku je izpust 8 kmol/h, v reciklu je 12,5 % argona, recikel je 307 kmol/h, skupna pretvorba dušika 92,9 %. Učenec z zapornico spreminja izpust od 0 do 20 kmol/h in opazuje, kako se delež argona po obhodih spreminja. Pri zaprtem izpustu delež raste in se ne ustali.
:::

Pri zaprtem izpustu se skupna pretvorba približa $100\,\%$, a argona je po $100$ obhodih v reciklu že skoraj tretjina in še narašča. Pri izpustu $4\,\mathrm{kmol/h}$ se delež ustali pri $1/4 = 25\,\%$: šele tedaj z izpustom odteče toliko argona, kot ga priteče.

### Postopek

(1) Nariši shemo in vsak tok označi s količino in sestavo; neznane označi s črkami. (2) Izberi osnovo. (3) Zapiši reakcije in dodatne podatke. (4) Preštej neznanke in neodvisne enačbe. (5) Začni pri meji z najmanj neznankami; pri reciklu je to pogosto celoten proces. (6) Preveri z enačbo, ki je še nisi uporabil.

## Rešeni primeri

### Primer 1 (lažji)

V laboratoriju potrebujejo $2{,}00\,\mathrm{kg}$ razkužila z masnim deležem etanola $62{,}4\,\%$ (to je približno $70$ prostorninskih odstotkov). Na voljo imajo etanol z masnim deležem $93{,}8\,\%$ in čisto vodo. Koliko katerega naj natehtajo?

**Podatki:** $m = 2{,}00\,\mathrm{kg}$, $w = 0{,}624$, $w_2 = 0{,}938$ (etanol), $w_1 = 0$ (voda)
**Iščemo:** maso etanola $m_2$ in maso vode $m_1$

:::formula
$m_1w_1 + m_2w_2 = mw$, $m_1 + m_2 = m$
:::

**Rešitev:**

1. Neznanki sta dve, neodvisni bilanci tudi dve (etanol in skupna masa), zato je naloga določena.
2. Voda etanola ne vsebuje, zato bilanca etanola vsebuje eno samo neznanko:
   $$m_2 = \frac{2{,}00 \cdot 0{,}624}{0{,}938}\,\mathrm{kg} \approx 1{,}33\,\mathrm{kg}$$
3. Skupna bilanca: $m_1 = 2{,}00\,\mathrm{kg} - 1{,}33\,\mathrm{kg} = 0{,}67\,\mathrm{kg}$.
4. Kontrola s pravilom vzvoda: $62{,}4/31{,}4 \approx 1{,}99$, kar se ujema z $1{,}33/0{,}67 \approx 1{,}99$.
5. Odgovor: natehtajo približno $1{,}33\,\mathrm{kg}$ etanola in $0{,}67\,\mathrm{kg}$ vode. Prostornina zmesi bo zaradi krčenja za okoli $60\,\mathrm{mL}$ manjša od vsote prostornin, masa pa natanko $2{,}00\,\mathrm{kg}$.

### Primer 2

Jabolčni sok z $12\,\%$ topne suhe snovi zgoščujejo pri $1000\,\mathrm{kg/h}$ na $42\,\%$. Da ohranijo nekaj arome, del soka speljejo mimo uparjalnika (**obtok**). Uparjalnik preostanek zgosti na $58\,\%$, nato oba tokova zmešajo. Koliko vode izparijo in kolikšen je obtok? Aroma, ki izhlapi, je po masi zanemarljiva.

**Podatki:** $\dot m_F = 1000\,\mathrm{kg/h}$, $w_F = 0{,}12$, $w_P = 0{,}42$, $w_K = 0{,}58$ (za uparjalnikom)
**Iščemo:** tok vodne pare $\dot m_V$, obtok $\dot m_O$

:::formula
$\dot m_Fw_F = \dot m_Pw_P$, $\dot m_F = \dot m_P + \dot m_V$, $\dot m_V = \dot m_E\left(1 - \dfrac{w_F}{w_K}\right)$
:::

**Rešitev:**

1. Meja okoli celotnega procesa: suha snov izstopa samo s produktom, zato
   $$\dot m_P = \frac{1000 \cdot 0{,}12}{0{,}42}\,\mathrm{kg/h} \approx 285{,}7\,\mathrm{kg/h}$$
2. Izparjena voda: $\dot m_V = 1000 - 285{,}7 = 714{,}3\,\mathrm{kg/h}$.
3. Meja okoli uparjalnika: z vstopom $\dot m_E$ iz njega izteče $\dot m_Ew_F/w_K$ koncentrata, razlika je para. Zato je
   $$\dot m_E = \frac{714{,}3}{1 - 0{,}12/0{,}58}\,\mathrm{kg/h} \approx 900{,}6\,\mathrm{kg/h}$$
4. Obtok: $\dot m_O = 1000 - 900{,}6 = 99{,}4\,\mathrm{kg/h}$.
5. Kontrola v točki mešanja: koncentrata je $900{,}6 \cdot 0{,}12/0{,}58 \approx 186{,}3\,\mathrm{kg/h}$, skupaj z obtokom $186{,}3 + 99{,}4 = 285{,}7\,\mathrm{kg/h}$.
6. Odgovor: izpariti je treba približno $714\,\mathrm{kg/h}$ vode, mimo uparjalnika teče približno $99\,\mathrm{kg/h}$ soka. Pri danem dotoku soka določata količino izparjene vode začetni in končni delež suhe snovi, obtok nanjo ne vpliva.

### Primer 3 (težji)

V zanko za sintezo amonijaka, $\mathrm{N_2} + 3\,\mathrm{H_2} \to 2\,\mathrm{NH_3}$, doteka $100\,\mathrm{kmol/h}$ svežega plina z $24{,}75\,\%$ $\mathrm{N_2}$, $74{,}25\,\%$ $\mathrm{H_2}$ in $1{,}00\,\%$ $\mathrm{Ar}$ (množinski odstotki). Pretvorba dušika v enem prehodu je $25\,\%$. Za reaktorjem se ves amonijak utekočini in odteče; plini se v njem po predpostavki ne raztapljajo. Preostali plin se vrača, del pa odteka kot izpust. V reciklu in izpustu sme biti $12{,}5\,\%$ argona. Izračunaj izpust, proizvodnjo amonijaka, skupno pretvorbo dušika in tok recikla.

**Podatki:** $\dot n_0 = 100\,\mathrm{kmol/h}$, $y_0(\mathrm{Ar}) = 0{,}0100$, $y_\mathrm{izp}(\mathrm{Ar}) = 0{,}125$, $X = 0{,}25$, svež $\mathrm{N_2}$ $24{,}75\,\mathrm{kmol/h}$, svež $\mathrm{H_2}$ $74{,}25\,\mathrm{kmol/h}$
**Iščemo:** $\dot n_{\mathrm{izp}}$, $\dot n(\mathrm{NH_3})$, $X_\mathrm{sk}$, tok recikla $\dot n_R$

:::formula
$\dot n_0y_0 = \dot n_{\mathrm{izp}}y_\mathrm{izp}$, $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$, $X = \dfrac{\dot\xi}{\dot n_1(\mathrm{N_2})}$
:::

**Rešitev:**

1. Celoten proces, argon: izstopa samo z izpustom.
   $$\dot n_{\mathrm{izp}} = \frac{100 \cdot 0{,}0100}{0{,}125}\,\mathrm{kmol/h} = 8{,}00\,\mathrm{kmol/h}$$
2. Sveža $\mathrm{N_2}$ in $\mathrm{H_2}$ sta v razmerju $1 : 3$, v istem razmerju reagirata, zato je razmerje $1 : 3$ tudi povsod v zanki. V izpustu je $8{,}00 - 1{,}00 = 7{,}00\,\mathrm{kmol/h}$ reaktantov, od tega četrtina dušika: $7{,}00/4 = 1{,}75\,\mathrm{kmol/h}$.
3. Dušik, ki reagira v celotnem procesu: $\dot\xi = 24{,}75 - 1{,}75 = 23{,}00\,\mathrm{kmol/h}$. Amonijaka nastane $2 \cdot 23{,}00 = 46{,}0\,\mathrm{kmol/h}$.
4. Skupna pretvorba: $X_\mathrm{sk} = 23{,}00/24{,}75 \approx 0{,}929$.
5. V reaktor mora vstopati toliko dušika, da ga četrtina znaša $23{,}00\,\mathrm{kmol/h}$: $\dot n_1(\mathrm{N_2}) = 23{,}00/0{,}25 = 92{,}0\,\mathrm{kmol/h}$.
6. Iz reaktorja izstopi $92{,}0 - 23{,}0 = 69{,}0\,\mathrm{kmol/h}$ dušika. Po odcepu izpusta se ga vrne $69{,}0 - 1{,}75 = 67{,}25\,\mathrm{kmol/h}$.
7. Delež dušika v reciklu je enak kot v izpustu, $0{,}875/4 = 0{,}21875$, zato je
   $$\dot n_R = \frac{67{,}25}{0{,}21875}\,\mathrm{kmol/h} \approx 307\,\mathrm{kmol/h}$$
8. Kontrola: vrne se delež $\varphi = 67{,}25/69{,}0 \approx 0{,}9746$ nezreagiranega dušika. Izrek o reciklu da
   $$X_\mathrm{sk} = \frac{0{,}25}{1 - 0{,}9746 \cdot 0{,}75} \approx 0{,}929$$
9. Odgovor: izpust je $8{,}00\,\mathrm{kmol/h}$, amonijaka nastane $46{,}0\,\mathrm{kmol/h}$ (približno $783\,\mathrm{kg/h}$), skupna pretvorba dušika je $92{,}9\,\%$ pri samo $25\,\%$ v enem prehodu, recikel pa je približno trikrat večji od svežega toka.

:::premisli
Če bi v zanki dovolili $25\,\%$ argona, bi bil izpust pol manjši in skupna pretvorba približno $97\,\%$. Zakaj obrat tega ne naredi kar brez pomisleka?
---
Argon redči reaktanta. Pri istem skupnem tlaku sta delna tlaka dušika in vodika nižja, zato sta nižji tudi hitrost sinteze in ravnotežna pretvorba. Kompresor poleg tega po zanki poganja več plina, ki ne reagira. Primeren izpust je kompromis med izgubo surovine in stroški zanke.
:::

### Primer 4 – zdaj ti

V kontinuirni fermentor priteka $1000\,\mathrm{kg/h}$ raztopine z $15{,}0\,\%$ glukoze. Kvasovke je $90\,\%$ pretvorijo v etanol: $\mathrm{C_6H_{12}O_6} \to 2\,\mathrm{C_2H_5OH} + 2\,\mathrm{CO_2}$. Rast biomase in stranske produkte zanemari; ves $\mathrm{CO_2}$ odide kot suh plin. Kolikšen je masni delež etanola v iztoku tekočine?

**Podatki:** $\dot m_F = 1000\,\mathrm{kg/h}$, $w_F = 0{,}150$, $X = 0{,}90$, $M(\text{glukoza}) = 180{,}16\,\mathrm{g/mol}$, $M(\text{etanol}) = 46{,}07\,\mathrm{g/mol}$, $M(\mathrm{CO_2}) = 44{,}01\,\mathrm{g/mol}$
**Iščemo:** masni delež etanola $w_e$

:::formula
$\dot\xi = \dfrac{X\,\dot m_Fw_F}{M(\text{glukoza})}$, $w_e = \dfrac{\dot m_e}{\dot m_F - \dot m(\mathrm{CO_2})}$
:::

**Rešitev:**

1. Reagira $0{,}90 \cdot 150 = 135\,\mathrm{kg/h}$ glukoze.
2. Doseg reakcije: $\dot\xi = 135/180{,}16\,\mathrm{kmol/h} \approx 0{,}7493\,\mathrm{kmol/h}$.
3. Etanola nastane $2 \cdot 0{,}7493 \cdot 46{,}07 \approx 69{,}0\,\mathrm{kg/h}$.
4. Zdaj ti: izračunaj tok $\mathrm{CO_2}$, tok tekočine in delež etanola.

:::premisli
Kolikšen je $w_e$? Zakaj ne smeš deliti z $1000\,\mathrm{kg/h}$?
---
$\mathrm{CO_2}$: $2 \cdot 0{,}7493 \cdot 44{,}01 \approx 66{,}0\,\mathrm{kg/h}$. Tekočine odteka $1000 - 66{,}0 = 934{,}0\,\mathrm{kg/h}$, zato je $w_e = 69{,}0/934{,}0 \approx 0{,}0739 = 7{,}4\,\%$. Skupna masa se ohranja, a del mase odide kot plin; tekočine je manj, kot je priteče.
:::

## Pogoste napake

- **Ohranjanje molov.** Sklep »v stacionarnem stanju je molov na izstopu toliko kot na vstopu« drži samo, če se pri reakciji skupno število molov ne spremeni ali če reakcije ni. Ohranjajo se masa in atomi elementov. Za posamezno snov dodaj člen $\nu_i\dot\xi$.
- **Seštevanje deležev ali povprečenje.** Zmes $1\,\mathrm{kg}$ z deležem $10\,\%$ in $3\,\mathrm{kg}$ z deležem $50\,\%$ nima deleža $30\,\%$, temveč $(0{,}1 + 1{,}5)/4 = 40\,\%$. Navadno povprečje velja le pri enakih masah; sešteješ mase sestavine, ne deležev.
- **Ena enačba preveč.** Kdor za dve sestavini zapiše tri bilance in računa s tremi neznankami, dobi $0 = 0$. Tretja je vsota prvih dveh; tretjo neznanko določi šele dodaten podatek.
- **Zamenjani pretvorbi.** Pretvorba v enem prehodu se nanaša na vstop v reaktor, skupna na svež tok. V Primeru 3 sta $25\,\%$ in $92{,}9\,\%$; obe sta pravilni, a odgovarjata na različni vprašanji.
- **Izpust brez reaktantov.** Izpust ima isto sestavo kot recikel, iz katerega ga odcepimo. Z inertom zato izgubimo tudi nekaj surovine.

## Povzetek

- **Splošna bilanca:** akumulacija = vtok − iztok + nastanek − poraba.

$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i$$

- **Stacionarno stanje** pomeni, da je akumulacija nič.
- Brez jedrskih reakcij se **ohranjajo** masa in atomi, število molov pa ne nujno.
- Za $N$ sestavin je **neodvisnih** največ $N$ bilanc.
- **Mešanje** sledi pravilu vzvoda:

$$\dot m_1(w - w_1) = \dot m_2(w_2 - w)$$

- **Stopnja pretvorbe** je delež vstopnega reaktanta, ki je reagiral.
- **Recikel** poveča skupno pretvorbo; $\varphi$ je vrnjeni delež nezreagiranega:

$$X_\mathrm{sk} = \frac{X}{1 - \varphi(1 - X)}$$

- **Izpust** odvaja inert, ki bi se sicer v zanki kopičil.

## Za izpit

Znati moraš povedati:

- definicije sistema, stacionarnega stanja, masnega in množinskega deleža;
- splošno bilanco sestavine s pomenom vsakega člena in za katere količine odpade člen reakcije;
- izrek o številu neodvisnih bilanc z dokazom;
- izpeljavo pravila vzvoda in pogoj $w_1 < w < w_2$;
- definicijo stopnje pretvorbe ter razliko med pretvorbo v enem prehodu in skupno;
- izpeljavo skupne pretvorbe pri reciklu in zakaj je pri inertu potreben izpust.

### Naloga 1

Kalijev nitrat pridobivajo iz $6000\,\mathrm{kg/h}$ raztopine z $18{,}0\,\%$ $\mathrm{KNO_3}$. Tej primešajo recikel in zmes v uparjalniku zgostijo na $55{,}0\,\%$. Vroča raztopina teče v kristalizator, ki ga hladijo na $20\,^\circ\mathrm{C}$. Iz njega izstopajo vlažni kristali s skupno $4{,}0\,\%$ vode in matična lužnica s $24{,}0\,\%$ $\mathrm{KNO_3}$, ki se vsa vrača. Izračunaj tok vlažnih kristalov, izparjeno vodo, recikel in delež $\mathrm{KNO_3}$ na vstopu v uparjalnik. Za koliko odstotkov je proizvodnja večja kot brez recikla, če matično lužnico zavržemo?

**Rešitev:**

1. Celoten proces, $\mathrm{KNO_3}$: vstopi $6000 \cdot 0{,}180 = 1080\,\mathrm{kg/h}$, izstopi samo s kristali, ki ga vsebujejo $96{,}0\,\%$. Zato je $\dot m_K = 1080/0{,}960 = 1125\,\mathrm{kg/h}$.
2. Celoten proces, skupna masa: $\dot m_V = 6000 - 1125 = 4875\,\mathrm{kg/h}$ izparjene vode.
3. Kristalizator: vstopa $\dot m_K + \dot m_R$, bilanca $\mathrm{KNO_3}$ je $0{,}550(\dot m_K + \dot m_R) = 0{,}960\,\dot m_K + 0{,}240\,\dot m_R$. Od tod
   $$\dot m_R = \frac{0{,}960 - 0{,}550}{0{,}550 - 0{,}240} \cdot 1125\,\mathrm{kg/h} \approx 1488\,\mathrm{kg/h}$$
4. V uparjalnik vstopa $6000 + 1488 = 7488\,\mathrm{kg/h}$ z deležem
   $$w = \frac{1080 + 0{,}240 \cdot 1488}{7488} \approx 0{,}192$$
5. Kontrola: iz uparjalnika izteka $7488 - 4875 = 2613\,\mathrm{kg/h}$, v kristalizator vstopa $1125 + 1488 = 2613\,\mathrm{kg/h}$.
6. Brez recikla v kristalizator teče $1080/0{,}550 \approx 1963{,}6\,\mathrm{kg/h}$. Po pravilu vzvoda je kristalov
   $$\dot m_{K,0} = 1963{,}6 \cdot \frac{0{,}550 - 0{,}240}{0{,}960 - 0{,}240}\,\mathrm{kg/h} \approx 845{,}5\,\mathrm{kg/h}$$
7. Razmerje: $1125/845{,}5 \approx 1{,}33$.
8. Odgovor: kristalov je $1125\,\mathrm{kg/h}$, izpari se $4875\,\mathrm{kg/h}$ vode, recikel je približno $1490\,\mathrm{kg/h}$, v uparjalnik vstopa $19{,}2$-odstotna raztopina. Recikel proizvodnjo poveča za približno $33\,\%$. Če bi surovina vsebovala topne nečistoče, bi zanka potrebovala še izpust.

### Naloga 2

a) Dokaži, da bilanca skupne mase ne prinese nove informacije, če so zapisane bilance vseh sestavin. b) Utemelji, ali drži: »V stacionarnem reaktorju je skupni množinski tok na izstopu enak kot na vstopu.« c) Izpelji skupno pretvorbo pri reciklu in utemelji, kaj se zgodi v zanki, če je recikel popoln, svež tok pa vsebuje inert.

**Rešitev:**

1. a) Seštejemo $\mathrm{d}m_i/\mathrm{d}t = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i$ po vseh $i$. Vsota mas sestavin je skupna masa, v vsakem toku in v sistemu. Ker reakcije maso ohranjajo, je $\sum_i r_i = 0$. Dobimo bilanco skupne mase, ki je torej linearna kombinacija drugih.
2. b) V splošnem ne drži. Vsota zvez $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$ da
   $$\dot n_{\mathrm{izst}} = \dot n_{\mathrm{vst}} + \dot\xi\sum_i\nu_i.$$
   Pri eni reakciji z $\dot\xi \neq 0$ sta tokova enaka natanko tedaj, ko je $\sum\nu_i = 0$, na primer pri $\mathrm{CO} + \mathrm{H_2O} \to \mathrm{CO_2} + \mathrm{H_2}$. Pri sintezi amonijaka je $\sum\nu_i = -2$, zato se množinski tok zmanjša. Stacionarnost pomeni le, da se količine v reaktorju ne spreminjajo s časom.
3. c) Bilanca reaktanta v točki mešanja: $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$. Zato je $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$ in $X_\mathrm{sk} = X\dot n_1/\dot n_0 = X/[1 - \varphi(1 - X)]$. Pri $\varphi = 1$ in $X > 0$ je $X_\mathrm{sk} = 1$.
4. Za inert pri popolnem reciklu brez drugega iztoka ostane $\mathrm{d}n_I/\mathrm{d}t = \dot n_0y_0 > 0$. Množina inerta v zanki enakomerno narašča, stacionarnega stanja ni. Potreben je izpust, zato je $\varphi < 1$ in skupna pretvorba manjša od $1$.

### Naloga 3

Industrijski gorilnik kuri metan z zrakom ($21\,\%$ $\mathrm{O_2}$, $79\,\%$ $\mathrm{N_2}$ po množini). Zgorevanje je popolno. Analizator v suhih dimnih plinih (brez vodne pare) izmeri $5{,}0\,\%$ $\mathrm{O_2}$. Izračunaj presežek zraka in množinska deleža $\mathrm{CO_2}$ in $\mathrm{N_2}$ v suhih plinih. Kolikšen je delež vodne pare v vlažnih plinih, če se nič ne kondenzira?

**Rešitev:**

1. Osnova: $1\,\mathrm{mol}$ $\mathrm{CH_4}$. Reakcija $\mathrm{CH_4} + 2\,\mathrm{O_2} \to \mathrm{CO_2} + 2\,\mathrm{H_2O}$. Neznanka je množina dovedenega kisika $a$ (v molih).
2. Suhi plini: $1$ mol $\mathrm{CO_2}$, $a - 2$ mol $\mathrm{O_2}$ in $\frac{79}{21}a$ mol $\mathrm{N_2}$. Skupaj $\frac{100}{21}a - 1$ mol.
3. Pogoj analizatorja: enačba $a - 2 = 0{,}050\left(\frac{100}{21}a - 1\right)$ da $a = 1{,}95/(1 - 5/21) \approx 2{,}559$.
4. Presežek zraka: $(2{,}559 - 2)/2 \approx 0{,}28$.
5. Suhih plinov je $\frac{100}{21}a - 1 = 12{,}1875 - 1 = 11{,}1875\,\mathrm{mol}$, od tega dušika $\frac{79}{21}a \approx 9{,}628\,\mathrm{mol}$. Delež $\mathrm{CO_2}$: $1/11{,}1875 \approx 0{,}0894$; delež $\mathrm{N_2}$: $9{,}628/11{,}1875 \approx 0{,}861$.
6. Kontrola: $8{,}94\,\% + 5{,}00\,\% + 86{,}06\,\% = 100\,\%$.
7. Vlažnih plinov je $11{,}1875 + 2 = 13{,}1875\,\mathrm{mol}$, vodne pare $2/13{,}1875 \approx 0{,}152$.
8. Odgovor: presežek zraka je približno $28\,\%$; suhi plini vsebujejo $8{,}9\,\%$ $\mathrm{CO_2}$ in $86{,}1\,\%$ $\mathrm{N_2}$, vlažni $15{,}2\,\%$ vodne pare. Prevelik presežek zraka pomeni, da kurimo tudi za segrevanje odvečnega plina.

## Drugače: Z analogijo

**Bančni račun.** Sprememba stanja na računu je enaka prilivom, zmanjšanim za odlive. Če vsak mesec prejmeš in porabiš enako, je stanje »stacionarno«, čeprav denar ves čas teče. Sestavine so različne valute. Reakcija je menjalnica: evrov je manj, dolarjev več; število bankovcev se lahko spremeni, vrednost (masa) pa pri menjavi brez provizije ostane enaka.

**Izposoja koles.** Mesto vsak dan kupi $5$ novih koles, vsak dan se jih toliko tudi trajno pokvari. Po ulicah pa jih vsak dan kroži $200$, ker se zvečer vračajo na postaje. Nakup in odpis sta svež tok in poraba, vračanje je recikel. Kdor gleda le mestni proračun, vidi pet koles; kdor načrtuje postaje, potrebuje prostor za dvesto.

Kje analogija odpove: denar lahko natisnejo, mase pa brez jedrskih reakcij ni mogoče ustvariti.

## Drugače: Uporaba v stroki

**Tehniška varnost.** V delavnici izhlapeva topilo s tokom $\dot m_g$, prezračevanje dovaja čist zrak s prostorninskim tokom $\dot V$. Če je zrak v prostoru dobro premešan, je v stacionarnem stanju koncentracija hlapov $c = \dot m_g/\dot V$. Prostornina prostora vanjo ne vstopa; vpliva le na to, kako hitro se to stanje vzpostavi. Ob viru je koncentracija lahko precej višja od povprečne, zato hlape po možnosti zajamemo že pri viru.

**Biotehnologija.** V kemostatu s prostornino $V$ in pretokom $\dot V$ celice rastejo s specifično hitrostjo $\mu$. Če je dotok sterilen, vsebina premešana in odmiranje zanemarljivo, je bilanca biomase s koncentracijo $c_X$ v stacionarnem stanju $0 = -\dot Vc_X + \mu c_XV$. Od tod $\mu = \dot V/V$: hitrost rasti celic nastavimo kar s črpalko. Če razmerje $\dot V/V$ preseže največjo specifično hitrost rasti, se celice izperejo.

**Inženirstvo materialov.** Talilec meša odpadno medenino s čistim bakrom, da zadene predpisani delež cinka. Zlitina je zmes tokov po pravilu vzvoda; popraviti mora še za cink, ki med taljenjem delno izhlapi. Nečistoče, ki jih pri taljenju ne odstranimo, se z večkratnim recikliranjem kopičijo, zato odpadku dodajajo primarno kovino.

**Strojništvo in gospodarsko inženirstvo.** Sesalni zrak kompresorja, hladilno mazivo in odrezki pri struženju imajo svoje bilance. Razlika med kupljeno in vgrajeno maso materiala pokaže izmet; ko bilanca po delovnih mestih ni zaključena, vemo, kje iskati.

## Drugače: Bolj natančno

**Nestacionarna bilanca.** Laboratorij ima prostornino $V = 75\,\mathrm{m^3}$, v njem izhlapeva $\dot m_g = 90\,\mathrm{g/h}$ topila. Prezračevanje dovaja $\dot V = 300\,\mathrm{m^3/h}$ čistega zraka, enako količino odvaja. Pri popolnem mešanju je

$$V\frac{\mathrm{d}c}{\mathrm{d}t} = \dot m_g - \dot Vc.$$

Z začetnim pogojem $c(0) = 0$ je rešitev

$$c(t) = \frac{\dot m_g}{\dot V}\left(1 - \mathrm{e}^{-\dot Vt/V}\right).$$

Časovna konstanta je $V/\dot V = 75/300 = 0{,}25\,\mathrm{h}$, torej $15$ minut. Po treh časovnih konstantah ($45$ minut) je doseženih približno $95\,\%$ končne koncentracije $0{,}30\,\mathrm{g/m^3}$.

:::risba graf
opis: Koncentracija hlapov v laboratoriju v odvisnosti od časa v minutah, pri prezračevanju {q} m³/h. Krivulja se začne pri 0, sprva strmo raste in se približuje stacionarni vrednosti {90000/q:.0} mg/m³, ki je narisana črtkano. V aplikaciji se pretok zraka spreminja z drsnikom: večji pretok da nižjo in hitreje doseženo končno vrednost.
x: 0 .. 90 | 15 | čas [min]
y: 0 .. 700 | 100 | c [mg/m³]
drsnik: q | 150 .. 600 | 50 | 300 | pretok zraka v m³/h
f: 90000/q*(1-exp(-q*x/4500)) | modra debelo
f: 90000/q | siva črtkano
podnapis: Koncentracija hlapov pri pretoku zraka {q} m³/h
:::

**Atomske bilance.** Pri več hkratnih reakcijah, katerih poteka ne poznamo (zgorevanje z nastankom $\mathrm{CO}$, uplinjanje biomase), zapišemo bilance elementov. Neodvisnih je toliko, kolikor je rang matrike s številom atomov vsakega elementa v vsaki snovi; ta je kvečjemu enak številu elementov, lahko pa je manjši.

**Merske napake.** Izmerjeni tokovi imajo napake, zato se bilance merjenega obrata skoraj nikoli ne ujemajo na zadnjo decimalko. Če je meritev več, kot jih potrebujemo, jih z metodo najmanjših kvadratov popravimo tako, da bilancam zadostijo (*usklajevanje podatkov*); velik popravek pri enem merilniku nakaže njegovo okvaro ali puščanje.

## Preveri se

? V stacionarnem reaktorju poteka $2\,\mathrm{SO_2} + \mathrm{O_2} \to 2\,\mathrm{SO_3}$. Katera od naštetih količin je vsiljivka, ker na izstopu *ni* enaka kot na vstopu?
- skupni masni tok
~ Masa se pri kemijski reakciji ohranja, v stacionarnem stanju pa se v reaktorju tudi ne kopiči. Vstop in izstop sta enaka.
- množinski tok atomov žvepla
~ Atomi žvepla samo preidejo iz $\mathrm{SO_2}$ v $\mathrm{SO_3}$; njihovo število se ne spremeni.
+ skupni množinski tok vseh molekul
- množinski tok atomov kisika
~ Kisik je v $\mathrm{O_2}$, $\mathrm{SO_2}$ in $\mathrm{SO_3}$. Molekul $\mathrm{O_2}$ je manj, vseh atomov kisika skupaj pa enako.
> Iz treh molov plina nastaneta dva, $\sum\nu_i = -1$, zato se skupni množinski tok zmanjša. Ohranjajo se masa in atomi vsakega elementa.

? Shema kaže stacionarno destilacijo zmesi etanola in vode; $w$ je masni delež etanola. Kolikšen je masni tok destilata?
:::risba skica
opis: Destilacijska kolona. Z leve vstopa 1000 kg/h zmesi z masnim deležem etanola 0,40. Zgoraj desno izstopa destilat z deležem 0,90, spodaj desno ostanek z deležem 0,10.
območje: 0; 0 .. 330; 170
pravokotnik: 130; 15 .. 195; 155 | modra
napis: 162; 85 | kolona
puščica: 5; 85 -> 130; 85
napis: 62; 99 | 1000 kg/h
napis: 62; 69 | w = 0,40
puščica: 195; 130 -> 325; 130
napis: 260; 144 | destilat
napis: 260; 114 | w = 0,90
puščica: 195; 40 -> 325; 40
napis: 260; 54 | ostanek
napis: 260; 24 | w = 0,10
:::
= 375 kg/h | 1
~ 444 | Predpostavil si, da gre ves etanol v destilat ($400/0{,}90$). Nekaj ga odteče z ostankom, kjer je $w = 0{,}10$.
~ 625 | To je tok ostanka. Pri pravilu vzvoda pripada destilatu razdalja od vstopa do ostanka: $0{,}40 - 0{,}10$.
~ 500 | Tokova nista nujno enaka; vstopni delež $0{,}40$ je bliže ostanku ($0{,}10$) kot destilatu ($0{,}90$), zato je ostanka več.
> Bilanca etanola: $400 = 0{,}90\,\dot m_D + 0{,}10(1000 - \dot m_D)$, torej $\dot m_D = 300/0{,}80 = 375\,\mathrm{kg/h}$.

? V zanki s popolnim ločevanjem produkta operater popolnoma zapre izpust, svež plin pa vsebuje $1\,\%$ argona in priteka naprej. Kaj se zgodi najprej?
- Nič posebnega: skupna pretvorba se poveča in zanka ostane v stacionarnem stanju.
~ Reaktant se res ne izgublja več z izpustom, toda argon nima več izhoda. Stacionarno stanje za argon zato ne obstaja.
+ Argon se kopiči, njegov delež v zanki narašča in reaktanta sta vse bolj razredčena.
- Argona v reciklu je manj, ker ga nič več ne odcepimo.
~ Izpust je argon odvajal iz procesa. Ko ga zapremo, argon ostane v zanki in ga je vse več.
- Argon začne reagirati, ker je njegova koncentracija previsoka.
~ Argon je v teh razmerah inerten ne glede na koncentracijo; ne porablja se, zato ga lahko odstrani le iztok.
> Bilanca argona brez iztoka je $\mathrm{d}n/\mathrm{d}t = \dot n_0y_0 > 0$. Delež inerta raste, hitrost sinteze pa zaradi nižjih delnih tlakov pada.

? V reaktor priteka $100\,\mathrm{mol/s}$ A in $20\,\mathrm{mol/s}$ dušika kot inerta. Poteka $\mathrm{A} \to 2\,\mathrm{B}$, pretvorba je $40\,\%$. Študent zapiše štiri korake. Kateri je napačen?
- 1. korak: reagira $40\,\mathrm{mol/s}$ A.
~ Pretvorba je delež vstopnega A: $0{,}40 \cdot 100 = 40\,\mathrm{mol/s}$. Dušika v osnovo pravilno ni vključil.
- 2. korak: izstopa $60\,\mathrm{mol/s}$ A.
~ To drži: $100 - 40 = 60\,\mathrm{mol/s}$ A ne reagira.
- 3. korak: nastane $80\,\mathrm{mol/s}$ B.
~ Iz vsakega mola A nastaneta dva mola B, zato je $2 \cdot 40 = 80\,\mathrm{mol/s}$ pravilno.
+ 4. korak: ker je stanje stacionarno, je skupni iztok $120\,\mathrm{mol/s}$.
> Iztok je $60 + 80 + 20 = 160\,\mathrm{mol/s}$. Pri reakciji je $\sum\nu_i = +1$, zato se množinski tok poveča za $\dot\xi = 40\,\mathrm{mol/s}$. Stacionarnost ne pomeni ohranjanja molov.

? Razvrsti korake reševanja snovne bilance procesa z reciklom v smiseln vrstni red, kot ga priporoča lekcija.
1. Nariši shemo in označi vse tokove s količinami in sestavami.
2. Izberi osnovo za račun.
3. Preštej neznanke in neodvisne enačbe.
4. Reši bilance za mejo okoli celotnega procesa.
5. Iz bilanc reaktorja ali točke mešanja izračunaj recikel.
6. Rezultat preveri z bilanco, ki je še nisi uporabil.
> Brez sheme ne veš, katere neznanke imaš, in brez štetja ne veš, ali je naloga določena. Skupna meja recikla ne seka in ima zato pogosto najmanj neznank; recikel pokaže šele notranja meja.

<<RACUN
vrednost: 275*0.316 | 86.9
vrednost: 225-86.9 | 138.1
vrednost: 104-86.9 | 17.1
resi: 0.938*x=2*0.624 | x | 1.3305
vrednost: 2-1.3305 | 0.6695
vrednost: 1000*0.12/0.42 | 285.7
vrednost: 714.286/(1-0.12/0.58) | 900.6
vrednost: 1000-900.62 | 99.38
kemija: N2 + 3 H2 -> 2 NH3
vrednost: 100*0.01/0.125 | 8
vrednost: 23/24.75 | 0.929
vrednost: 67.25/0.21875 | 307.4
vrednost: 0.25/(1-67.25/69*0.75) | 0.9293
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
molska: C6H12O6 | 180.16
vrednost: 2*135/180.16*46.07 | 69.04
vrednost: 1000-2*135/180.16*44.01 | 934.04
vrednost: 69.04/934.04 | 0.0739
resi: 0.55*(1125+x)=0.96*1125+0.24*x | x | 1487.9
vrednost: 1080/0.55*(0.55-0.24)/(0.96-0.24) | 845.5
vrednost: 1125/845.45 | 1.331
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
resi: a-2=0.05*(100*a/21-1) | a | 2.559375
vrednost: 1/11.1875 | 0.0894
vrednost: 2/13.1875 | 0.1517
resi: 400=0.9*d+0.1*(1000-d) | d | 375
vrednost: 60+80+20 | 160
vrednost: 1-exp(-3) | 0.950
>>

:::simboli
m | masa | | kg
m_i | masa sestavine $i$ v sistemu | | kg
t | čas | | s
N | število sestavin | | –
\dot m | masni tok | | kg/s | tudi kg/h
\dot m_i | masni tok sestavine $i$ | \dot m_i = w_i\,\dot m | kg/s
\dot n | množinski tok | | mol/s | tudi kmol/h
\dot n_i | množinski tok sestavine $i$ | \dot n_i = y_i\,\dot n | mol/s
i | zaporedna številka sestavine | | –
r_i | masa sestavine $i$, ki nastane z reakcijami v časovni enoti | | kg/s | negativna, če se porablja
w, w_i | masni delež | w_i = \frac{\dot m_i}{\dot m} | –
y_i | množinski delež | y_i = \frac{\dot n_i}{\dot n} | –
w_1, w_2 | masna deleža sestavine v vstopnih tokovih | | –
m_1, m_2 | masi zmešanih raztopin | | kg
\dot m_1, \dot m_2 | masna tokova v mešalnik | | kg/s
\nu_i | stehiometrijski koeficient | | – | reaktanti negativni, produkti pozitivni
\dot\xi | doseg reakcije na časovno enoto | \dot\xi = \frac{\dot n_{i,\mathrm{izst}} - \dot n_{i,\mathrm{vst}}}{\nu_i} | mol/s
\dot n_{i,\mathrm{vst}}, \dot n_{i,\mathrm{izst}} | množinski tok sestavine $i$ na vstopu in izstopu | | mol/s
\dot n_{A,\mathrm{vst}}, \dot n_{A,\mathrm{izst}} | množinski tok reaktanta A na vstopu in izstopu | | mol/s
\dot n_{\mathrm{vst}}, \dot n_{\mathrm{izst}} | skupni množinski tok na vstopu in izstopu | | mol/s
X | stopnja pretvorbe (v enem prehodu) | X = \frac{\dot n_{A,\mathrm{vst}} - \dot n_{A,\mathrm{izst}}}{\dot n_{A,\mathrm{vst}}} | –
X_\mathrm{sk} | skupna pretvorba glede na svež tok | X_\mathrm{sk} = \frac{X}{1 - \varphi(1 - X)} | –
\varphi | delež nezreagiranega reaktanta, ki se vrne | | –
\dot n_0 | svež tok | | mol/s
\dot n_1 | tok reaktanta v reaktor | | mol/s
\dot n_R | tok recikla | | mol/s
\dot n_{\mathrm{izp}} | tok izpusta | | mol/s
y_0 | množinski delež inerta v svežem toku | | –
y_\mathrm{izp} | množinski delež inerta v izpustu | | –
\dot m_F | tok surovine | | kg/h
\dot m_P | tok produkta | | kg/h
\dot m_V | tok izparjene vode | | kg/h
\dot m_E | tok v uparjalnik | | kg/h
\dot m_O | obtok mimo uparjalnika | | kg/h
\dot m_K | tok vlažnih kristalov | | kg/h
\dot m_{K,0} | tok kristalov brez recikla | | kg/h
\dot m_R | masni tok recikla | | kg/h
\dot m_D | masni tok destilata | | kg/h
\dot m_e | masni tok etanola | | kg/h
w_F | delež v surovini | | –
w_P | delež v produktu | | –
w_K | delež za uparjalnikom | | –
w_e | masni delež etanola | | –
M | molska masa | | g/mol
c | koncentracija hlapov | | g/m^3
V | prostornina prostora ali posode | | m^3
\dot V | prostorninski tok | | m^3/s | tudi m³/h
\dot m_g | masni tok izhlapelega topila | | g/h
\mu | specifična hitrost rasti celic | \mu = \frac{\dot V}{V} | h^{-1} | zveza velja za kemostat v stacionarnem stanju
c_X | koncentracija biomase | | g/L
a | množina dovedenega kisika na 1 mol metana | | mol
:::
