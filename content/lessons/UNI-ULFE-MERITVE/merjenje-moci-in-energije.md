---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Konec 19. stoletja so prva mestna podjetja začela prodajati elektriko in naletela na nenavadno težavo: kako stranki zaračunati nekaj, česar ne vidiš in ne moreš stehtati? Edison je pri enosmernem omrežju snov vendarle tehtal. Njegov števec je bil elektrokemijski: tok je med dvema elektrodama prenašal cink, uslužbenec pa je vsak mesec izmeril spremembo mase. Ker je bila napetost stalna, je masa cinka zadoščala za račun.

Ko so omrežja prešla na izmenični tok, je ta rešitev odpovedala. Tok v eni polperiodi cink nanese, v drugi ga vrne, zato je sprememba mase praktično nič, čeprav žarnice svetijo. Podjetja so potrebovala napravo, ki tok v vsakem trenutku *pomnoži* z napetostjo in rezultat sešteva. Tako je nastal indukcijski števec z vrtečim se kolutom, ki je na stenah hiš zdržal več kot stoletje.

Danes z istim merjenjem ugotavljamo, koliko elektrike porabi toplotna črpalka, koliko je odda sončna elektrarna in koliko izpustov je s tem povezanih. Da številki zaupaš, moraš vedeti, kaj inštrument množi, kam ga priključiš in kdaj te zavede.

## Razlaga

### Slika 1: moč, ki utripa

Na omrežje priključimo breme, pri katerem tok zaostaja za napetostjo za $\varphi = 60^\circ$. Produkt efektivnih vrednosti $U$ in $I$ naj bo $1000\,\mathrm{VA}$. V vsakem trenutku pomnožimo napetost in tok in narišemo rezultat:

:::risba graf
opis: Trenutna moč v odvisnosti od časa, od 0 do 20 milisekund. Krivulja niha okoli vodoravne črtkane črte pri 500 vatih z amplitudo 1000, torej od −500 do 1500 vatov, in ima v 20 milisekundah dve periodi. Del krivulje je pod ničlo.
x: 0 .. 20 | 5 | t [ms]
y: -800 .. 1800 | 400 | p [W]
višina: 270
črta: 0; 500 -> 20; 500 | črtkano oranžna
f: 500 - 1000*cos(2*pi*x/10 - pi/3) | modra
napis: 9; 520 | povprečje 500 W | nad | oranžna
podnapis: Trenutna moč pri faznem kotu 60 stopinj
:::

Na sliki so tri stvari, ki določajo vse merjenje moči:

- krivulja niha **dvakrat hitreje** od napetosti: v eni periodi $20\,\mathrm{ms}$ ima dva vrhova;
- nekaj časa je **negativna**: takrat breme energijo vrača v omrežje;
- njeno **povprečje** ($500\,\mathrm{W}$) je pol manjše od produkta $UI = 1000\,\mathrm{VA}$.

Števec, ki bi samo množil odčitka voltmetra in ampermetra, bi tukaj zaračunal dvakrat preveč.

**Definicija.** **Trenutna moč** je $p(t) = u(t)\,i(t)$. **Delovna moč** $P$ je njeno povprečje čez periodo $T$:

$$P = \frac{1}{T}\int_0^T u(t)\,i(t)\,dt$$

Enota je vat ($\mathrm{W}$). **Navidezna moč** je $S = UI$, kjer sta $U$ in $I$ efektivni vrednosti; enota je voltamper ($\mathrm{VA}$). Razmerje $P/S$ se imenuje **faktor moči**.

**Izpeljava za sinusni veličini.** Napetost je $u = \sqrt{2}\,U\sin\omega t$, tok pa $i = \sqrt{2}\,I\sin(\omega t - \varphi)$. Produkt sinusov je polovica razlike kosinusov (kosinus razlike kotov minus kosinus vsote):

$$\begin{aligned}2\sin\omega t\,&\sin(\omega t - \varphi) \\ &= \cos\varphi - \cos(2\omega t - \varphi)\end{aligned}$$

Zato je

$$p(t) = UI\cos\varphi - UI\cos(2\omega t - \varphi)$$

Drugi člen niha z dvojno frekvenco in ima povprečje nič. Ostane

$$P = UI\cos\varphi$$

**Jalova moč** $Q = UI\sin\varphi$ (enota $\mathrm{var}$) je amplituda tistega dela trenutne moči, ki med virom in bremenom samo niha in ima povprečje nič. Za sinusne veličine velja $S^2 = P^2 + Q^2$, faktor moči pa je enak $\cos\varphi$.

### Slika 2: tabela vzorcev

Usmernik, ki napaja velik omrežni usmerjevalnik v podatkovnem centru, ne jemlje sinusnega toka. Kondenzator v njem se polni samo ob vrhu napetosti, zato tok teče v kratkih sunkih. Digitalni merilnik moči v eni periodi odčita osem parov vzorcev:

| $k$ | $u_k$ [V] | $i_k$ [A] | $u_k i_k$ [W] |
|---|---|---|---|
| 1 | 124 | 0 | 0 |
| 2 | 300 | 2 | 600 |
| 3 | 300 | 2 | 600 |
| 4 | 124 | 0 | 0 |
| 5 | −124 | 0 | 0 |
| 6 | −300 | −2 | 600 |
| 7 | −300 | −2 | 600 |
| 8 | −124 | 0 | 0 |

Povprečje zadnjega stolpca je $2400/8 = 300\,\mathrm{W}$. Splošno merilnik izračuna

$$P = \frac{1}{N}\sum_{k=1}^{N} u_k i_k$$

kjer vzorci pokrivajo **celo število period**. Iz istih vzorcev dobi efektivni vrednosti $U = 229{,}5\,\mathrm{V}$ in $I = 1{,}414\,\mathrm{A}$. Navidezna moč je okoli $325\,\mathrm{VA}$, faktor moči $0{,}92$. Pri tem tok sploh ni zamaknjen: faktor moči pokvari njegova **oblika**. Zato formula $P = UI\cos\varphi$ velja le za sinusne veličine, povprečje produkta pa vedno.

Ozka konica zahteva dovolj hitro vzorčenje. Osem vzorcev je dovolj za tabelo, pravi merilnik jih vzame na stotine v periodi.

### Slika 3: inštrument s štirimi priključki

**Vatmeter** ima dva merilna dela. **Tokovna veja** ima majhno upornost in je vezana zaporedno z bremenom. **Napetostna veja** ima veliko upornost in je vezana vzporedno. En konec vsake veje je označen z zvezdico.

:::risba skica
opis: Vezava vatmetra v enofazni krog. Od priključka L vodi zgornji vodnik skozi tokovno vejo vatmetra do bremena, spodnji vodnik N se vrne. Napetostna veja povezuje zgornji vodnik za tokovno vejo in spodnji vodnik. Z zvezdico sta označena začetek tokovne veje na strani omrežja in zgornji konec napetostne veje.
območje: 0; 0 .. 9; 5
točka: 0,6; 4 | L | nad
točka: 0,6; 0,6 | N | nad
črta: 0,6; 4 -> 2; 4
pravokotnik: 2; 3,6 .. 3,8; 4,4 | modra
napis: 2,9; 4,45 | tokovna veja | nad | modra
napis: 1,75; 4,05 | * | nad | debelo
črta: 3,8; 4 -> 7,6; 4 -> 7,6; 3
pravokotnik: 7,2; 1,6 .. 8; 3
napis: 7,05; 2,3 | breme | levo
črta: 7,6; 1,6 -> 7,6; 0,6 -> 0,6; 0,6
točka: 4,8; 4 | | nad
črta: 4,8; 4 -> 4,8; 3 | oranžna
pravokotnik: 4,4; 1,6 .. 5,2; 3 | oranžna
napis: 4,25; 2,3 | napetostna veja | levo | oranžna
napis: 5; 3,2 | * | desno | debelo
črta: 4,8; 1,6 -> 4,8; 0,6 | oranžna
točka: 4,8; 0,6 | | pod
podnapis: Tokovna veja zaporedno, napetostna vzporedno
:::

Pri elektrodinamičnem vatmetru teče skozi mirujočo tuljavo tok bremena, skozi vrtljivo pa tok, sorazmeren z napetostjo. Navor je sorazmeren s produktom obeh, kazalec pa je prepočasen, da bi sledil utripanju, in pokaže povprečje. Vatmeter torej računa isto kot prejšnja tabela.

**Konstanta vatmetra** pove, koliko vatov pomeni en razdelek. Pri območjih $U_n$ in $I_n$ ter skali z $N_d$ razdelki je

$$k_W = \frac{U_n I_n}{N_d}$$

(če ima inštrument nazivni faktor moči, manjši od $1$, produkt pomnožimo še z njim). Moč je odklon krat konstanta: $P = k_W\,\alpha$.

Iz slike sledijo tri pravila:

- **Območji izbereš po $U$ in $I$, ne po moči.** Pri majhnem $\cos\varphi$ je odklon majhen, čeprav je tokovna veja že preobremenjena. Zato ob vatmetru priključiš še ampermeter in voltmeter.
- **Zvezdici pravilno.** Zvezdica tokovne veje gleda proti omrežju, zvezdica napetostne je na istem vodniku kot tokovna veja. Če eno vejo obrneš, se odklonu zamenja predznak.
- **Merilnik porablja.** Pri vezavi s slike teče skozi tokovno vejo tudi tok napetostne veje, zato inštrument pokaže za $U^2/R_V$ preveč. Če napetostno vejo priključiš pred tokovno, pokaže preveč za $I^2 R_A$. Pri tem je $R_V$ upornost napetostne, $R_A$ pa upornost tokovne veje. Popravek je pomemben pri majhnih močeh, na primer pri porabi naprave v pripravljenosti.

:::premisli
Na vatmeter z območjema $300\,\mathrm{V}$ in $5\,\mathrm{A}$ priključiš tuljavo s $\cos\varphi = 0{,}1$, ki je na napetosti $230\,\mathrm{V}$. Kazalec kaže komaj desetino skale. Oceni tok skozi tuljavo. Smeš preklopiti na tokovno območje $1\,\mathrm{A}$, da bo odčitek natančnejši?
---
Najprej poglej ampermeter. Pri $230\,\mathrm{V}$ in desetini polnega odklona ($150\,\mathrm{W}$) je tok $150/(230 \cdot 0{,}1) \approx 6{,}5\,\mathrm{A}$. Tokovna veja je že zdaj preobremenjena, na nižjem območju bi jo poškodoval. Majhen odklon ne pomeni majhnega toka.
:::

### Slika 4: tri faze, tri vrata

Trifazni sistem ima fazne vodnike L1, L2 in L3, lahko pa tudi nevtralni vodnik N. Napetost faze proti N je **fazna napetost** $U_f$, med dvema fazama je **medfazna napetost** $U_L$. V simetričnem omrežju je $U_L = \sqrt{3}\,U_f$ (v nizkonapetostnem omrežju $230\,\mathrm{V}$ in $400\,\mathrm{V}$). Skupna moč je vsota moči vseh faz. Koliko vatmetrov ($n_W$) potrebuješ pri danem številu vodnikov, pove preglednica:

| vodi, breme | $n_W$ | moč |
|---|---|---|
| 4, poljubno | 3 | vsota treh |
| 4, simetrično | 1 | $3P_1$ |
| 3, poljubno | 2 | vsota dveh |

**Simetrično** je breme, pri katerem so vsi fazni tokovi enako veliki in enako zamaknjeni. Takrat pri sinusnih veličinah velja $P = 3U_f I\cos\varphi$, kjer je $\varphi$ kot med *fazno* napetostjo in tokom iste faze, oziroma

$$P = \sqrt{3}\,U_L I\cos\varphi$$

Zadnja vrstica preglednice preseneti: tri faze, vatmetra pa samo dva. Razlog je splošen.

**Izrek (Blondel).** Moč, ki se prenaša po $N$ vodnikih, izmerimo z $N - 1$ vatmetri. Njihove tokovne veje so v $N - 1$ različnih vodnikih, vse napetostne veje pa merijo proti preostalemu vodniku. Skupna moč je algebrska vsota odčitkov, ne glede na simetrijo in obliko signalov.

**Dokaz.** Naj bodo $v_k$ potenciali vodnikov glede na poljubno referenčno točko in $i_k$ tokovi proti bremenu. Trenutna moč je $p = v_1 i_1 + \dots + v_N i_N$. Po Kirchhoffovem zakonu je $i_1 + \dots + i_N = 0$, saj ima breme samo teh $N$ priključkov. Zato lahko odštejemo $v_N(i_1 + \dots + i_N) = 0$ in dobimo

$$\begin{aligned}p = {}&(v_1 - v_N)i_1 + \dots \\ &+ (v_{N-1} - v_N)i_{N-1}\end{aligned}$$

Člen z $i_N$ je izginil, ker je njegova napetost $v_N - v_N = 0$. Vsak preostali člen je produkt, ki ga povpreči en vatmeter. $\blacksquare$

### Slika 5: Aronova vezava

V sistemu brez N vežemo tokovni veji v L1 in L3, napetostni veji pa obe proti L2. To je **Aronova vezava** oziroma metoda dveh vatmetrov.

:::risba skica
opis: Aronova vezava. Trije vodniki L1, L2 in L3 vodijo z leve do trifaznega bremena na desni. Vatmeter W1 je v vodniku L1, vatmeter W3 v vodniku L3. Od vsakega gre napetostna veja do vodnika L2.
območje: 0; 0 .. 9; 6
točka: 0,6; 5 | L1 | nad
točka: 0,6; 3 | L2 | nad
točka: 0,6; 1 | L3 | nad
črta: 0,6; 5 -> 2,3; 5
črta: 3,7; 5 -> 6,8; 5
črta: 0,6; 3 -> 6,8; 3
črta: 0,6; 1 -> 2,3; 1
črta: 3,7; 1 -> 6,8; 1
krog: 3; 5 | 0,7 | modra
napis: 3; 5 | W1 | sredina | debelo
krog: 3; 1 | 0,7 | oranžna
napis: 3; 1 | W3 | sredina | debelo
črta: 3; 4,3 -> 3; 3 | modra
črta: 3; 1,7 -> 3; 3 | oranžna
točka: 3; 3 | | nad
napis: 3,15; 3,7 | u_12 | desno | modra
napis: 3,15; 2,3 | u_32 | desno | oranžna
pravokotnik: 6,8; 0,5 .. 8,6; 5,5
napis: 7,7; 3 | breme | sredina
podnapis: Vatmetra v L1 in L3, skupna točka je L2
:::

Kaj kaže vsak vatmeter pri simetričnem bremenu, preberemo s kazalčnega diagrama. Vse tri fazne napetosti so med seboj zamaknjene za $120^\circ$, tokova pa zaostajata za svojima napetostma za $\varphi$ (na sliki $20^\circ$).

:::risba skica
opis: Kazalčni diagram. Fazna napetost U₁ kaže navpično navzgor, U₂ desno navzdol, U₃ levo navzdol. Medfazna napetost U₁₂ prehiteva U₁ za 30 stopinj, U₃₂ kaže vodoravno v levo in zaostaja za U₃ za 30 stopinj. Tok I₁ zaostaja za U₁ za 20 stopinj, tok I₃ za U₃ za 20 stopinj. Kot med U₁₂ in I₁ je 50 stopinj, med U₃₂ in I₃ 10 stopinj.
območje: -4,2; -2 .. 3; 3,8
puščica: 0; 0 -> 0; 2 | | | modra
napis: 0; 2,1 | U_1 | nad | modra
puščica: 0; 0 -> 1,732; -1 | | | modra
napis: 1,8; -1,05 | U_2 | pod | modra
puščica: 0; 0 -> -1,732; -1 | | | modra
napis: -1,8; -1,05 | U_3 | pod | modra
puščica: 0; 0 -> -1,732; 3 | | | siva
napis: -1,8; 3 | U_12 | levo
puščica: 0; 0 -> -3,464; 0 | | | siva
napis: -3,3; 0,08 | U_32 | nad
puščica: 0; 0 -> 0,513; 1,41 | | | oranžna debelo
napis: 0,58; 1,45 | I_1 | desno | oranžna
puščica: 0; 0 -> -1,477; -0,26 | | | oranžna debelo
napis: -1,6; -0,3 | I_3 | levo | oranžna
podnapis: Kota 30° + φ in 30° − φ pri φ = 20°
:::

Kazalec $U_{12}$ **prehiteva** $U_1$ za $30^\circ$, zato je kot do $I_1$ enak $\varphi + 30^\circ$. Kazalec $U_{32}$ za $U_3$ **zaostaja** za $30^\circ$, zato je kot do $I_3$ enak $\varphi - 30^\circ$. Odčitka sta

$$P_1 = U_L I\cos(\varphi + 30^\circ)$$

$$P_3 = U_L I\cos(\varphi - 30^\circ)$$

Vsota da $2\cos\varphi\cos 30^\circ = \sqrt{3}\cos\varphi$, torej res

$$P_1 + P_3 = \sqrt{3}\,U_L I\cos\varphi$$

Razlika $P_3 - P_1 = U_L I\sin\varphi$ pa vsebuje jalovo moč. Za **simetrično** breme, sinusne veličine in fazno zaporedje L1, L2, L3 velja

$$Q = \sqrt{3}\,(P_3 - P_1)$$

Tako se odčitka spreminjata s faznim kotom (v enotah $U_L I$):

| $\varphi$ | $P_1$ | $P_3$ | opomba |
|---|---|---|---|
| $0^\circ$ | 0,866 | 0,866 | enaka |
| $30^\circ$ | 0,5 | 1 | 1 : 2 |
| $60^\circ$ | 0 | 0,866 | en je nič |
| $90^\circ$ | −0,5 | 0,5 | vsota nič |

Pri $\varphi > 60^\circ$ je en odčitek negativen. To ni okvara: vsota je algebrska, zato ga odšteješ.

Na skici zavrti tok od $0^\circ$ do $90^\circ$ in opazuj kot med $U_{12}$ in $I_1$. Ko doseže $90^\circ$, prvi vatmeter kaže nič, nato gre pod ničlo, seštevek pa ostane prava moč.

:::skica aronova-vezava/vatmetra
opis: Interaktivna skica. Učenec na kazalčnem diagramu vrti tokova in spreminja fazni kot, ob njem se premikata kazalca obeh vatmetrov (400 V, 5 A). Na začetku je kot 20 stopinj, odčitka sta 1286 W in 1970 W. Pri 60 stopinjah prvi vatmeter kaže 0, pri 70 stopinjah −347 W, drugi 1532 W. Vsota s predznakom je vedno enaka pravi moči, pri 70 stopinjah 1185 W.
:::

:::premisli
Aronovo vezavo uporabiš v omrežju, kjer je priključen tudi N in po njem teče tok. Zakaj vsota dveh vatmetrov v splošnem ni več prava moč?
---
Po N teče tok, torej $i_1 + i_2 + i_3 \neq 0$ in dokaz odpove. Vodniki so štirje, izrek zato zahteva tri vatmetre. Če je breme simetrično in so tokovi sinusni, je tok v N nič in vsota je slučajno spet prava.
:::

### Slika 6: od moči k energiji

**Električno delo** oziroma energija je ploščina pod grafom moči:

$$W = \int_0^{t} P(\tau)\,d\tau$$

Pri stalni moči je to $W = Pt$. Trgovska enota je kilovatna ura: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3{,}6\,\mathrm{MJ}$.

**Števec električne energije** je vatmeter, ki sešteva. Pri indukcijskem je hitrost koluta sorazmerna z močjo, zato število vrtljajev pove energijo. Elektronski pomnoži vzorce in ob vsakem določenem koščku energije utripne z lučko. Podatek na ohišju je **konstanta števca** $c$, na primer $1000\,\mathrm{imp/kWh}$. Če v času $t$ prešteješ $n$ impulzov, je

$$W = \frac{n}{c}$$

$$P = \frac{n}{c\,t}$$

Čas mora biti v urah, če želiš kilovate. Tako vsak števec v hiši postane vatmeter.

Pri velikih tokovih pred inštrument vežemo **merilne transformatorje**, ki tok ali napetost zmanjšajo v znanem razmerju. Odčitek moči ali energije pomnožimo s prestavama:

$$P = k_U k_I P_m$$

Transformator tok tudi malenkost zamakne. Temu zamiku rečemo **kotni pogrešek** $\delta$. Vatmeter zato namesto kota $\varphi$ vidi $\varphi - \delta$, kar najbolj moti pri majhnem faktorju moči (izpeljava je v 3. izpitni nalogi).

## Rešeni primeri

### Primer 1: toplotna črpalka na enofaznem omrežju (energetika)

Vatmeter ima izbrani območji $300\,\mathrm{V}$ in $5\,\mathrm{A}$, skala ima $150$ razdelkov. Pri toplotni črpalki za sanitarno vodo kaže $84$ razdelkov, voltmeter $230\,\mathrm{V}$, ampermeter $4{,}60\,\mathrm{A}$. Izračunaj delovno, navidezno in jalovo moč ter faktor moči. Kolikšna je največja dopustna napaka odčitka, če je razred točnosti $0{,}5$ (meja pogreška je $0{,}5\,\%$ polnega odklona)?

**Podatki:** $U_n = 300\,\mathrm{V}$, $I_n = 5\,\mathrm{A}$, $N_d = 150$, $\alpha = 84$, $U = 230\,\mathrm{V}$, $I = 4{,}60\,\mathrm{A}$, razred $0{,}5$
**Iščemo:** $P$, $S$, $Q$, $\cos\varphi$, mejni pogrešek $\Delta P$

:::formula
$P = k_W\,\alpha$, $\quad k_W = \dfrac{U_n I_n}{N_d}$, $\quad S = UI$, $\quad Q = \sqrt{S^2 - P^2}$
:::

**Rešitev:**

1. Konstanta: $k_W = 300 \cdot 5/150 = 10$ vatov na razdelek.
2. Delovna moč: $P = 10 \cdot 84 = 840$ vatov.
3. Navidezna moč: $S = 230 \cdot 4{,}60 = 1058$ voltamperov.
4. Faktor moči: $\cos\varphi = 840/1058 \approx 0{,}794$.
5. Jalova moč pri sinusnih veličinah: $Q = \sqrt{1058^2 - 840^2} \approx 643$ varov.
6. Polni odklon pomeni $1500\,\mathrm{W}$, zato je $\Delta P = 0{,}005 \cdot 1500 = 7{,}5$ vata, kar je $7{,}5/840 \approx 0{,}0089$ odčitka.
7. Odgovor: $P = 840\,\mathrm{W}$, $S = 1058\,\mathrm{VA}$, $Q \approx 643\,\mathrm{var}$, $\cos\varphi \approx 0{,}79$. Mejni pogrešek je $7{,}5\,\mathrm{W}$ oziroma $0{,}9\,\%$ izmerjene vrednosti; pri manjšem odklonu bi bil relativno večji.

### Primer 2: sončna elektrarna in števec z lučko (okolje)

Na števcu oddane energije s konstanto $1000\,\mathrm{imp/kWh}$ izmeriš, da od prvega do šestindvajsetega utripa, torej v $25$ razmikih, mine $60{,}0\,\mathrm{s}$. Kolikšno moč oddaja sončna elektrarna? Koliko energije odda v $6\,\mathrm{h}$ pri tej moči in koliko izpustov $\mathrm{CO_2}$ to prihrani, če računamo $0{,}25\,\mathrm{kg}$ na kilovatno uro? Za koliko se moč lahko zmoti, če čas izmeriš na $0{,}3\,\mathrm{s}$ natančno?

**Podatki:** $c = 1000\,\mathrm{imp/kWh}$, $n = 25$, $t = 60{,}0\,\mathrm{s}$, $\Delta t = 0{,}3\,\mathrm{s}$, trajanje $6\,\mathrm{h}$; $0{,}25\,\mathrm{kg/kWh}$
**Iščemo:** moč $P$, energijo $W$, prihranek mase $\mathrm{CO_2}$, relativni pogrešek

:::formula
$P = \dfrac{n}{c\,t}$, $\quad W = Pt$
:::

**Rešitev:**

1. Energija v času merjenja: $25/1000 = 0{,}025$ kilovatne ure.
2. Čas v urah: $60/3600 = 1/60$ ure.
3. Moč: $P = 0{,}025 \cdot 60 = 1{,}5$ kilovata.
4. Energija v šestih urah: $W = 1{,}5 \cdot 6 = 9$ kilovatnih ur, kar je $9 \cdot 3{,}6 = 32{,}4$ megajoula.
5. Prihranek: $9 \cdot 0{,}25 = 2{,}25$ kilograma.
6. $P$ je obratno sorazmeren s časom, zato je relativni pogrešek enak kot pri času: $0{,}3/60 = 0{,}005$.
7. Odgovor: elektrarna oddaja $1{,}5\,\mathrm{kW}$ (na $0{,}5\,\%$ natančno zaradi merjenja časa), v šestih urah odda $9\,\mathrm{kWh}$ in prihrani $2{,}25\,\mathrm{kg}$ $\mathrm{CO_2}$. Štejemo razmike med utripi, ne utripov: teh je eden več.

### Primer 3: črpalka na čistilni napravi (avtomatika, izpitna raven)

Črpalko na čistilni napravi poganja simetričen trifazni motor na omrežju $400\,\mathrm{V}$ brez nevtralnega vodnika. V Aronovi vezavi (tokovni veji v L1 in L3) kaže prvi vatmeter $1{,}20\,\mathrm{kW}$, drugi $4{,}80\,\mathrm{kW}$. (a) Izračunaj $P$, $Q$, $\cos\varphi$ in tok. (b) Kolikšno jalovo moč morajo dati kondenzatorji, da bo faktor moči $0{,}95$, in kolikšen bo tok? (c) Na kolikšen delež se zmanjšajo izgube v dovodnem kablu? (d) Koliko bosta potem kazala vatmetra?

**Podatki:** $U_L = 400\,\mathrm{V}$, $P_1 = 1{,}20\,\mathrm{kW}$, $P_3 = 4{,}80\,\mathrm{kW}$, simetrično breme, ciljni $\cos\varphi' = 0{,}95$
**Iščemo:** $P$, $Q$, $\cos\varphi$, $I$, $Q_C$, $I'$, delež izgub, nova odčitka $P_1'$ in $P_3'$

:::formula
$P = P_1 + P_3$, $\quad Q = \sqrt{3}\,(P_3 - P_1)$, $\quad I = \dfrac{P}{\sqrt{3}\,U_L\cos\varphi}$
:::

**Rešitev:**

1. (a) Moč: $P = 1{,}20 + 4{,}80 = 6{,}00$ kilovata.
2. Jalova moč: $Q = \sqrt{3} \cdot 3{,}60 \approx 6{,}235$ kilovara.
3. Navidezna moč: $S = \sqrt{P^2 + Q^2}$, torej $\sqrt{6{,}00^2 + 6{,}235^2} \approx 8{,}653$ kilovoltampera, zato je $\cos\varphi = 6{,}00/8{,}653 \approx 0{,}693$.
4. Tok: $I = 8653/(\sqrt{3} \cdot 400) \approx 12{,}49$ ampera.
5. (b) Pri $\cos\varphi' = 0{,}95$ je $\tan\varphi' \approx 0{,}3287$ in dovoljena jalova moč $6{,}00 \cdot 0{,}3287 \approx 1{,}972$ kilovara.
6. Kondenzatorji dajo razliko: $Q_C = 6{,}235 - 1{,}972 = 4{,}263$ kilovara. Delovna moč motorja se ne spremeni.
7. Novi tok: $I' = 6000/(\sqrt{3} \cdot 400 \cdot 0{,}95)$, kar je $9{,}12$ ampera.
8. (c) Izgube so sorazmerne s kvadratom toka: $(9{,}12/12{,}49)^2 \approx 0{,}533$.
9. (d) Vsota ostane $6{,}00\,\mathrm{kW}$, razlika postane $1{,}972/\sqrt{3} \approx 1{,}139$ kilovata. Polovična vsota in razlika dasta $(6{,}00 + 1{,}139)/2 \approx 3{,}57$ za $P_3'$ in $(6{,}00 - 1{,}139)/2 \approx 2{,}43$ za $P_1'$ (v kilovatih).
10. Odgovor: motor jemlje $6{,}00\,\mathrm{kW}$ in $6{,}24\,\mathrm{kvar}$ pri $\cos\varphi \approx 0{,}69$ in $12{,}5\,\mathrm{A}$. S kondenzatorji za $4{,}26\,\mathrm{kvar}$ tok pade na $9{,}1\,\mathrm{A}$, izgube v kablu na $53\,\%$, vatmetra pa pokažeta $2{,}43\,\mathrm{kW}$ in $3{,}57\,\mathrm{kW}$.

### Primer 4: vreteno v prostem teku, zdaj ti (mehatronika)

Motor vretena obdelovalnega stroja se vrti brez obdelovanca. Medfazna napetost je $400\,\mathrm{V}$, tok $5{,}0\,\mathrm{A}$, fazni kot $70^\circ$; nevtralnega vodnika ni. Kaj pokažeta vatmetra v Aronovi vezavi in kolikšna je moč?

**Podatki:** $U_L = 400\,\mathrm{V}$, $I = 5{,}0\,\mathrm{A}$, $\varphi = 70^\circ$
**Iščemo:** $P_1$, $P_3$, $P$

:::formula
$P_1 = U_L I\cos(\varphi + 30^\circ)$, $\quad P_3 = U_L I\cos(\varphi - 30^\circ)$
:::

**Rešitev:**

1. Skupni faktor: $U_L I = 400 \cdot 5{,}0 = 2000$ voltamperov.
2. Kota sta $70^\circ + 30^\circ = 100^\circ$ in $70^\circ - 30^\circ = 40^\circ$. Prvi je večji od $90^\circ$, zato pričakujemo negativen odčitek.
3. Izračunaj odčitka in vsoto, nato rezultat preveri s formulo $\sqrt{3}\,U_L I\cos\varphi$.

:::premisli
Kolikšni so $P_1$, $P_3$ in $P$?
---
$P_1 = 2000\cos 100^\circ$, kar je $-347\,\mathrm{W}$, in $P_3 = 2000\cos 40^\circ$, kar je $1532\,\mathrm{W}$. Moč je $P \approx 1185\,\mathrm{W}$. Preizkus: $\sqrt{3} \cdot 2000 \cdot \cos 70^\circ \approx 1185\,\mathrm{W}$. Kdor negativni predznak spregleda, dobi $1879\,\mathrm{W}$, skoraj $60\,\%$ preveč.
:::

## Pogoste napake

- **»Moč je kar $UI$.«** Odčitka voltmetra in ampermetra dasta navidezno moč. Fazni zamik in oblika toka jima ostaneta skrita. Delovno moč pokaže samo inštrument, ki množi trenutni vrednosti.
- **Območje vatmetra po odklonu.** Majhen odklon zapelje v nižje območje. Tokovno vejo pa segreva tok, ne moč, zato vedno najprej preveri $U$ in $I$.
- **Negativni odčitek obrnjen v pozitivnega.** Pri $\varphi > 60^\circ$ en vatmeter v Aronovi vezavi res kaže nazaj. Priključka smeš obrniti, da odčitaš velikost, a to vrednost nato *odšteješ*.
- **Jalova moč iz dveh vatmetrov pri vsakem bremenu.** Vsota odčitkov velja vedno, kadar so vodniki trije. Formula $Q = \sqrt{3}(P_3 - P_1)$ pa je izpeljana iz enakih tokov in enakih kotov, zato pri nesimetričnem bremenu odpove.
- **Mešanje $\mathrm{kW}$ in $\mathrm{kWh}$.** »Črpalka porabi $2\,\mathrm{kW}$ na dan« nima pomena. Kilovat pove, kako hitro teče energija, kilovatna ura, koliko se je nabere.

## Povzetek

- **Delovna moč** je povprečje trenutne moči; pri sinusnih veličinah velja

$$P = UI\cos\varphi$$

- **Vatmeter** ima tokovno vejo zaporedno, napetostno vzporedno. Območji izbereš po $U$ in $I$.
- **Blondelov izrek:** za $N$ vodnikov zadošča $N - 1$ vatmetrov.
- **Simetrično** trifazno breme:

$$P = \sqrt{3}\,U_L I\cos\varphi$$

- **Aronova vezava** (trije vodniki): $P = P_1 + P_3$ algebrsko, za vsako breme. Samo pri simetričnem velja

$$Q = \sqrt{3}\,(P_3 - P_1)$$

- **Energija** je nabrana moč: $1\,\mathrm{kWh} = 3{,}6\,\mathrm{MJ}$. Iz $n$ impulzov števca s konstanto $c$ dobiš

$$P = \frac{n}{c\,t}$$

- **Merilni transformatorji:** odčitek pomnoži s prestavama $k_U k_I$.

## Za izpit

Znati moraš povedati:

- definicije trenutne, delovne, navidezne in jalove moči ter izpeljavo $P = UI\cos\varphi$;
- zgradbo in vezavo vatmetra, njegovo konstanto, pomen zvezdic in popravek zaradi lastne porabe;
- Blondelov izrek s pogoji in dokazom;
- izpeljavo odčitkov v Aronovi vezavi s kazalčnim diagramom ter enačbi za $P$ in $Q$ z njunima pogojema;
- delovanje števca, pomen njegove konstante in vpliv kotnega pogreška tokovnega transformatorja.

### Naloga 1

V delavnici za toplotno obdelavo kovin so na trivodno omrežje z medfazno napetostjo $400\,\mathrm{V}$ in zaporedjem faz L1, L2, L3 priključeni grelnik z upornostjo $80\,\Omega$ med L1 in L2 ter dušilka (tuljava za omejevanje toka) z reaktanco $100\,\Omega$ in zanemarljivo upornostjo med L2 in L3. Vatmetra imata tokovni veji v L1 in L2, napetostni proti L3. (a) Izračunaj oba odčitka in skupno moč. (b) Preveri moč neposredno na porabnikih in pokaži, da bi formula z razliko odčitkov dala napačno jalovo moč. (c) Za vatmetroma je števec s konstanto $500\,\mathrm{imp/kWh}$, ki v $178\,\mathrm{s}$ naredi $50$ impulzov. Njegov dopustni pogrešek je $1\,\%$, vatmetra pa imata mejni pogrešek po $8\,\mathrm{W}$. Ali smeš trditi, da števec ne ustreza?

**Rešitev:**

1. (a) Kot nič izberemo pri $\underline U_{12} = 400\,\mathrm{V}\angle 0^\circ$. Potem je $\underline U_{23} = 400\,\mathrm{V}\angle{-120^\circ}$ in $\underline U_{31} = 400\,\mathrm{V}\angle 120^\circ$, zato je $\underline U_{13} = 400\,\mathrm{V}\angle{-60^\circ}$.
2. Tok grelnika je v fazi z $\underline U_{12}$ in ima velikost $400/80 = 5$ amperov. To je tok v L1: $\underline I_1 = 5\,\mathrm{A}\angle 0^\circ$.
3. Tok dušilke ima velikost $400/100 = 4$ ampere in zaostaja za $\underline U_{23}$ za $90^\circ$: $\underline I_{23} = 4\,\mathrm{A}\angle{-210^\circ}$.
4. Prvi vatmeter: kot med $\underline U_{13}$ in $\underline I_1$ je $60^\circ$, zato je $P_1 = 400 \cdot 5 \cdot 0{,}5 = 1000$ vatov.
5. Drugi vatmeter meri $\underline U_{23}$ in tok $\underline I_2 = \underline I_{23} - \underline I_1$. Prispevek dušilke je nič (kot $90^\circ$). Prispevek grelnika je $-400 \cdot 5 \cdot \cos 120^\circ = 1000$ vatov.
6. Skupna moč: $P = 1000 + 1000 = 2000$ vatov.
7. (b) Moč porablja samo grelnik: $400^2/80 = 2000$ vatov. Ujema se.
8. Razlika odčitkov je nič, zato bi formula za simetrično breme dala $Q = 0$. Resnična jalova moč dušilke je $400^2/100 = 1600$ varov. Formula tu ne velja, ker breme ni simetrično.
9. (c) Števec izmeri $50/500 = 0{,}1$ kilovatne ure v $178\,\mathrm{s}$, kar ustreza moči $0{,}1 \cdot 3600/178 \approx 2{,}022$ kilovata. Odstopanje je približno $22\,\mathrm{W}$ oziroma $1{,}1\,\%$.
10. Prava moč je zaradi vatmetrov znana le na $\pm 16\,\mathrm{W}$, torej je med $1984\,\mathrm{W}$ in $2016\,\mathrm{W}$. Glede na $2016\,\mathrm{W}$ je pogrešek števca samo okoli $0{,}3\,\%$.
11. Odgovor: vatmetra kažeta po $1000\,\mathrm{W}$, skupna moč je $2000\,\mathrm{W}$, jalova moč pa $1600\,\mathrm{var}$ in ne nič. Neustreznosti števca s to meritvijo ne moreš dokazati, čeprav izmerjeno odstopanje presega $1\,\%$; potrebuješ točnejši referenčni merilnik.

### Naloga 2

Natančno navedi Blondelov izrek in ga dokaži za tri vodnike. Nato za simetrično breme izpelji odčitka v Aronovi vezavi ter enačbo za $\tan\varphi$ iz obeh odčitkov. Utemelji, ali izrek velja tudi, kadar trifazni frekvenčni pretvornik (elektronska naprava za spreminjanje hitrosti motorja) iz omrežja po treh vodnikih (brez N) jemlje nesinusne tokove.

**Rešitev:**

1. Izrek: moč, ki se bremenu dovaja po $N$ vodnikih, je algebrska vsota odčitkov $N - 1$ vatmetrov, če so tokovne veje v $N - 1$ vodnikih, napetostne pa vse proti preostalemu vodniku.
2. Dokaz za tri vodnike: $p = v_1 i_1 + v_2 i_2 + v_3 i_3$. Ker je $i_2 = -i_1 - i_3$, dobimo $p = (v_1 - v_2)i_1 + (v_3 - v_2)i_3$.
3. Povprečimo čez periodo. Prvi člen da odčitek vatmetra v L1, drugi odčitek vatmetra v L3.
4. Pri simetričnem bremenu $\underline U_{12}$ prehiteva $\underline U_1$ za $30^\circ$, tok $\underline I_1$ pa zaostaja za $\varphi$. Kot med njima je $\varphi + 30^\circ$, zato je $P_1 = U_L I\cos(\varphi + 30^\circ)$.
5. Podobno $\underline U_{32}$ zaostaja za $\underline U_3$ za $30^\circ$, zato je $P_3 = U_L I\cos(\varphi - 30^\circ)$.
6. Adicijska izreka dasta vsoto $P_3 + P_1 = \sqrt{3}\,U_L I\cos\varphi$. Razlika vsebuje faktor $2\sin 30^\circ = 1$, zato je $P_3 - P_1 = U_L I\sin\varphi$.
7. Delimo: $\tan\varphi = \sqrt{3}\,\dfrac{P_3 - P_1}{P_3 + P_1}$.
8. Odgovor o pretvorniku: izrek velja, ker dokaz uporablja le Kirchhoffov zakon za trenutne vrednosti in nikjer sinusne oblike. Enačba za $\tan\varphi$ pa ne velja, ker je izpeljana iz kazalcev, torej za sinusne veličine in simetrično breme. Vatmetra morata imeti tudi dovolj široko frekvenčno območje.

### Naloga 3

Indukcijska talilna peč (kovino talijo tokovi, ki jih inducira tuljava) jemlje velik tok, zato moč ene faze merimo prek tokovnega transformatorja s prestavo $200/5$. Sekundarni tok zaradi magnetilnega toka jedra **prehiteva** pravi tok za kotni pogrešek $\delta = 0{,}50^\circ$; prestava je točna. (a) Izpelji približek za relativni pogrešek izmerjene moči. (b) Napetost je $230\,\mathrm{V}$, sekundarni tok $4{,}00\,\mathrm{A}$, pravi faktor moči $0{,}50$. Izračunaj pravo in izmerjeno moč ter relativni pogrešek. (c) Kolikšen bi bil pogrešek pri faktorju moči $0{,}10$ in kolikšen pri $0{,}95$? Kaj sledi za mesto meritve?

**Rešitev:**

1. (a) Vatmeter vidi kot $\varphi - \delta$ namesto $\varphi$, zato je izmerjena moč $P' = UI\cos(\varphi - \delta)$.
2. Kosinus razlike je $\cos\varphi\cos\delta + \sin\varphi\sin\delta$. Delimo s $\cos\varphi$: $\dfrac{P'}{P} = \cos\delta + \tan\varphi\sin\delta$.
3. Za majhen $\delta$ v radianih je $\cos\delta \approx 1$ in $\sin\delta \approx \delta$. Relativni pogrešek je $e \approx \delta\tan\varphi$.
4. (b) Prestava je $k_I = 200/5 = 40$, pravi tok $40 \cdot 4{,}00 = 160$ amperov.
5. Prava moč: $P = 230 \cdot 160 \cdot 0{,}50 = 18400$ vatov.
6. Pravi kot je $60^\circ$, izmerjeni $59{,}5^\circ$. Izmerjena moč: $P' = 36800\cos 59{,}5^\circ$, kar je $18677$ vatov.
7. Vatmeter kaže $18677 - 18400 = 277$ vatov preveč, relativno $277/18400 \approx 0{,}0151$. Približek da enako: $\delta = 0{,}008727$ in $0{,}008727 \cdot \sqrt{3} \approx 0{,}0151$.
8. (c) Pri faktorju moči $0{,}10$ je $\tan\varphi \approx 9{,}95$ in pogrešek $0{,}008727 \cdot 9{,}95 \approx 0{,}0868$. Pri $0{,}95$ je $\tan\varphi \approx 0{,}3287$ in pogrešek $0{,}008727 \cdot 0{,}3287 \approx 0{,}0029$.
9. Odgovor: izmerjena moč je $18{,}68\,\mathrm{kW}$ namesto $18{,}40\,\mathrm{kW}$ ($+1{,}5\,\%$). Pri faktorju moči $0{,}10$ bi isti transformator dal $+8{,}7\,\%$, pri $0{,}95$ le $+0{,}3\,\%$. Moč zato raje merimo na mestu, kjer je jalova moč že kompenzirana, ali pa uporabimo transformator z manjšim kotnim pogreškom.

## Drugače: Z analogijo

**Čoln na vrvi.** Človek hodi po bregu in z vrvjo vleče čoln po kanalu. Vrv je pod kotom, zato k gibanju prispeva samo del sile v smeri kanala. Sila na vrvi je kot tok, hitrost čolna kot napetost, kot vrvi kot $\varphi$:

- sila krat hitrost brez upoštevanja kota je *navidezna* moč;
- del sile v smeri gibanja krat hitrost je *delovna* moč;
- prečni del vrv napenja, čolna pa ne poganja, kot *jalova* moč obremenjuje vodnike.

Dinamometer na vrvi in merilnik hitrosti sama ne povesta, koliko dela opravi vlečna sila. Manjka jima kot, in prav tega vatmeter upošteva.

**Dvorana s tremi vrati.** Dvorana je polna in nihče ne more ostati na hodniku: kolikor ljudi vstopi, toliko jih mora izstopiti. Če na dveh vratih šteješ, koliko ljudi gre noter in koliko ven, tretjih ni treba nadzorovati, saj njihovo število dobiš iz vsote nič. Enako je z vodniki L1, L2 in L3: tretji tok ni nov podatek. Ko odpreš še četrta vrata (nevtralni vodnik), dva števca nista več dovolj.

Obe primerjavi imata mejo. Kot vrvi je prostorski, $\varphi$ pa je časovni zamik; in ljudje ne vstopajo $50$-krat na sekundo izmenično noter in ven.

## Drugače: Uporaba v stroki

**Močnostna elektrotehnika.** Pri odjemalcu, priključenem na srednjo napetost (na primer $20\,\mathrm{kV}$), števec nikoli ne vidi pravih veličin. Dobi tok največ nekaj amperov iz tokovnega transformatorja in $100\,\mathrm{V}$ iz napetostnega. Obračun je pravilen samo, če so prestavi, zaporedje faz in smeri tokov pravilno vpisani. Zamenjana priključka enega transformatorja povzročita, da se ena faza odšteva namesto prišteva.

**Avtomatika in mehatronika.** Frekvenčni pretvornik moč motorja izračuna iz vzorcev in jo pošlje krmilniku. Nenaden padec moči črpalke pogosto pomeni, da teče na suho, počasno naraščanje pa obrabo ležajev. Merjenje moči je tako poceni nadzor stanja stroja.

**Elektronika.** Poraba naprave v pripravljenosti je lahko manjša od $0{,}5\,\mathrm{W}$, tok pa teče v ozkih konicah. Tu odloča vezava: napetostna veja z upornostjo $1\,\mathrm{M\Omega}$ pri $230\,\mathrm{V}$ porabi $0{,}053\,\mathrm{W}$, kar je že desetina merjene vrednosti. Zato jo priključijo pred tokovno vejo ali njeno porabo odštejejo.

**Komunikacije in podatkovni centri.** Učinkovitost podatkovnega centra opisujejo z razmerjem med celotno porabljeno energijo in energijo, ki jo dobi računalniška oprema. Za eno samo številko potrebujejo sočasne meritve na stotinah odcepov, zato imajo napajalne letve vgrajene števce.

## Preveri se

? Tri od naštetih meritev dajo pravo skupno delovno moč, ena je v splošnem ne. Katera je vsiljivka?
- Trije vatmetri v štirivodnem sistemu, nesimetrično breme.
~ Za štiri vodnike izrek zahteva prav tri vatmetre. Meritev je pravilna.
- Dva vatmetra v trivodnem sistemu, nesimetrično breme.
~ Pri treh vodnikih zadoščata dva, simetrija ni pogoj. Pravilno.
+ Dva vatmetra v štirivodnem sistemu, nesimetrično breme.
- En vatmeter v štirivodnem sistemu, simetrično breme, odčitek krat tri.
~ Pri simetričnem bremenu imajo vse faze enako moč, zato je množenje s tri pravilno.
> V štirivodnem sistemu po N teče tok, zato vsota faznih tokov ni nič. Dva vatmetra dela moči ne zajameta.

? Osciloskop z množenjem kanalov kaže trenutno moč bremena. Kolikšna je delovna moč v vatih?
:::risba graf
opis: Trenutna moč v odvisnosti od časa, od 0 do 20 milisekund. Krivulja niha sinusno med najmanjšo vrednostjo −200 vatov in največjo 1000 vatov, dvakrat v 20 milisekundah.
x: 0 .. 20 | 5 | t [ms]
y: -400 .. 1200 | 200 | p [W]
višina: 260
f: 400 - 600*cos(2*pi*x/10 - 0,841) | modra
črta: 0; 1000 -> 20; 1000 | črtkano siva
črta: 0; -200 -> 20; -200 | črtkano siva
:::
= 400 W | 10
~ 1000 | To je največja trenutna moč. Delovna moč je povprečje krivulje.
~ 600 | To je amplituda nihanja, torej navidezna moč $UI$ (v $\mathrm{VA}$).
~ 500 | To je polovica največje vrednosti. Upoštevati moraš še, da se krivulja spusti pod ničlo.
> Sinusna krivulja niha simetrično okoli povprečja: $P = \dfrac{1000 + (-200)}{2} = 400\,\mathrm{W}$.

? Ob simetričnem motorju črpalke vključimo kondenzatorje, ki izničijo večino jalove moči. Tok v dovodu pade. Kaj se zgodi z odčitkoma v Aronovi vezavi na dovodu?
- Oba se zmanjšata, ker je tok manjši.
~ Manjši tok spremlja manjši fazni kot. Delovna moč motorja je ista, zato vsota ne more pasti.
+ Vsota ostane enaka, odčitka pa se zbližata.
- Vsota se zmanjša, razlika ostane enaka.
~ Ravno obratno: razlika je sorazmerna z jalovo močjo, vsota pa z delovno.
- Nič, ker vatmetra jalove moči ne zaznata.
~ Vsota je res neodvisna od $Q$, vsak posamezni odčitek pa ni: v njem je kot $\varphi \pm 30^\circ$.
> $P_1 + P_3 = P$ se ne spremeni, $P_3 - P_1 = Q/\sqrt{3}$ pa se zmanjša.

? Študent iz števca s konstanto $800\,\mathrm{imp/kWh}$ računa moč grelnika, ki v $90\,\mathrm{s}$ naredi $40$ impulzov. (1) $W = 40/800 = 0{,}05\,\mathrm{kWh}$. (2) $t = 90/3600 = 0{,}025\,\mathrm{h}$. (3) $P = W \cdot t = 0{,}00125\,\mathrm{kW}$. (4) Grelnik ima torej $1{,}25\,\mathrm{W}$. Kateri korak je napačen?
- Korak 1: energija je $800/40 = 20\,\mathrm{kWh}$.
~ Konstanta pove, koliko impulzov je v eni kilovatni uri, zato impulze delimo z njo.
- Korak 2: časa ni treba pretvarjati.
~ Energija je v kilovatnih urah, zato mora biti čas v urah. Pretvorba je pravilna.
+ Korak 3: energijo je treba deliti s časom.
- Korak 4: $0{,}00125\,\mathrm{kW}$ je $12{,}5\,\mathrm{W}$.
~ Pretvorba $0{,}00125 \cdot 1000 = 1{,}25$ je pravilna, napaka je nastala prej.
> $P = W/t = 0{,}05/0{,}025 = 2\,\mathrm{kW}$, kar je za grelnik smiselna vrednost.

? Vatmeter s kazalcem moraš priključiti na neznan motor. Razvrsti korake v pravilni vrstni red.
1. Izklopi napajanje in preveri, da napetosti ni.
2. Izberi območji po največji pričakovani napetosti in toku.
3. Poveži tokovno vejo zaporedno in napetostno vzporedno; zvezdici obrni po pravilu.
4. Vklopi napajanje in z voltmetrom in ampermetrom preveri, da območji nista preseženi.
5. Odčitaj odklon in ga pomnoži s konstanto vatmetra.
> Vežeš vedno brez napetosti. Območja določita $U$ in $I$; preobremenitve na samem odklonu vatmetra ne vidiš, zato jo preveriš z dodatnima merilnikoma, še preden odčitaš moč.

<<RACUN
vrednost: 1000*cos(pi/3) | 500
vrednost: 2400/8 | 300
vrednost: sqrt((2*124^2+2*300^2)/4) | 229.5
vrednost: sqrt(4*2^2/8) | 1.414
vrednost: 229.5*1.414 | 324.5
vrednost: 300/324.5 | 0.92
vrednost: 150/(230*0.1) | 6.5
vrednost: cos(pi/6) | 0.866
enako: cos(x+pi/6)+cos(x-pi/6) | sqrt(3)*cos(x)
enako: cos(x-pi/6)-cos(x+pi/6) | sin(x)
enote: 1*kW*h | 3.6*MJ
vrednost: 300*5/150 | 10
vrednost: 230*4.6 | 1058
vrednost: 840/1058 | 0.794
vrednost: sqrt(1058^2-840^2) | 643.2
vrednost: 7.5/840 | 0.0089
vrednost: 25/1000*60 | 1.5
vrednost: 1.5*6*3.6 | 32.4
vrednost: 9*0.25 | 2.25
vrednost: sqrt(3)*3.6 | 6.235
vrednost: sqrt(36+6.235^2) | 8.653
vrednost: 6/8.653 | 0.693
vrednost: 8653/(sqrt(3)*400) | 12.49
vrednost: 6*0.3287 | 1.972
vrednost: 6.235-1.972 | 4.263
vrednost: 6000/(sqrt(3)*400*0.95) | 9.12
vrednost: (9.12/12.49)^2 | 0.533
vrednost: 1.972/sqrt(3) | 1.139
vrednost: (6+1.139)/2 | 3.57
vrednost: (6-1.139)/2 | 2.43
vrednost: 2000*cos(100*pi/180) | -347.3
vrednost: 2000*cos(40*pi/180) | 1532.1
vrednost: sqrt(3)*2000*cos(70*pi/180) | 1184.8
vrednost: 400*5*cos(pi/3) | 1000
vrednost: 400^2/80 | 2000
vrednost: 400^2/100 | 1600
vrednost: 0.1*3600/178 | 2.022
vrednost: 230*160*cos(59.5*pi/180) | 18677.4
vrednost: 0.5*pi/180*sqrt(3) | 0.0151
vrednost: 0.008727*9.95 | 0.0868
vrednost: 0.008727*0.3287 | 0.0029
vrednost: 230^2/10^6 | 0.053
vrednost: 0.05/0.025 | 2
>>

:::simboli
u | trenutna napetost | u = \sqrt{2}\,U\sin\omega t | V
i | trenutni tok | i = \sqrt{2}\,I\sin(\omega t - \varphi) | A
p | trenutna moč | p = u\,i | W
P | delovna moč | P = UI\cos\varphi | W | formula velja za enofazno sinusno breme
S | navidezna moč | S = UI | VA
Q | jalova moč | Q = UI\sin\varphi | var | formula velja za enofazno sinusno breme
U | efektivna napetost | | V
I | efektivni tok | | A
T | perioda | T = \frac{2\pi}{\omega} | s
t | čas | | s
d | znak diferenciala (majhna sprememba) | | –
\tau | integracijska spremenljivka (čas) | | s
\varphi | fazni kot med napetostjo in tokom | | ^\circ
\omega | krožna frekvenca | \omega = \frac{2\pi}{T} | rad/s
N | število vzorcev oziroma število vodnikov | | –
u_k | vzorec napetosti | | V
i_k | vzorec toka oziroma tok $k$-tega vodnika | | A
k | zaporedna številka | | –
k_W | konstanta vatmetra | k_W = \frac{U_n I_n}{N_d} | W | na razdelek
U_n | napetostno območje | | V
I_n | tokovno območje | | A
N_d | število razdelkov skale | | –
\alpha | odklon v razdelkih | \alpha = \frac{P}{k_W} | –
U_L | medfazna napetost | U_L = \sqrt{3}\,U_f | V
U_f | fazna napetost | | V
R_V | upornost napetostne veje vatmetra | | \Omega
R_A | upornost tokovne veje vatmetra | | \Omega
v_1, v_{N-1}, v_N | potenciali vodnikov | | V
i_1, i_{N-1} | trenutni tokovi vodnikov | | A
P_1 | odčitek vatmetra v L1 | P_1 = U_L I\cos(\varphi + 30^\circ) | W
P_3 | odčitek vatmetra v L3 | P_3 = U_L I\cos(\varphi - 30^\circ) | W
W | električna energija (delo) | W = \frac{n}{c} | kWh
n | število impulzov | | –
c | konstanta števca | | imp/kWh
k_U | prestava napetostnega transformatorja | | –
k_I | prestava tokovnega transformatorja | | –
\delta | kotni pogrešek tokovnega transformatorja | | ^\circ
e | relativni pogrešek izmerjene moči | e \approx \delta\tan\varphi | –
n_W | potrebno število vatmetrov | | –
P_m | odčitana moč na sekundarni strani | | W
:::
