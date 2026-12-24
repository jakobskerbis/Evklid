---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Leta 1891 so na elektrotehniški razstavi v Frankfurtu svetile žarnice, ki jih je napajala hidroelektrarna v Lauffnu, oddaljena približno $175\,\mathrm{km}$. Prenos je bil trifazen, zato je bilo treba na začetku tri napetosti zvišati, na koncu pa spet znižati. To zmorejo trije ločeni transformatorji, Mihail Dolivo-Dobrovolski pa je že leta 1889 patentiral boljšo rešitev: navitja vseh treh faz na skupnem jedru.

Danes tak transformator napaja tudi večje porabnike, na primer proizvodno halo z motorji, robotskimi celicami in električnimi pečmi. Ko hala dobi nove stroje, enega transformatorja zmanjka in zraven postavijo drugega. Ali ju smemo kar povezati? Odgovor je na napisnih ploščicah, v oznakah, kot je $\mathrm{Dyn5}$, in v številki z odstotki. Kdor ju spregleda, lahko ob vklopu povzroči tok, enakovreden kratkemu stiku.

## Razlaga

### Zakaj prestava ni kar razmerje ovojev

Pri enofaznem transformatorju je v prostem teku razmerje napetosti enako razmerju ovojev, $\frac{U_1}{U_2} = \frac{N_1}{N_2}$. Pri trifaznem to velja za **navitji na istem stebru jedra**. Podatek na ploščici pa je napetost med priključki, medfazna napetost, in ta je odvisna od vezave.

:::premisli
Transformator ima na fazo $N_1 = 5000$ in $N_2 = 100$ ovojev. Visokonapetostna navitja so vezana v trikot, nizkonapetostna v zvezdo. Na visoki strani je $20\,\mathrm{kV}$ medfazno. Kolikšna je medfazna napetost na nizki strani?
---
Ne $400\,\mathrm{V}$, temveč $693\,\mathrm{V}$. Navitje v trikotu dobi polnih $20\,\mathrm{kV}$, zato je na nizkonapetostnem navitju $20\,\mathrm{kV}/50 = 400\,\mathrm{V}$. To je fazna napetost zvezde, medfazna je $\sqrt3$-krat večja.
:::

### Tri faze na enem jedru

Pri simetričnih sinusnih napetostih so magnetni pretoki v stebrih enako veliki in zamaknjeni za $120^\circ$. Njihova vsota je v vsakem trenutku nič:

$$\Phi_A + \Phi_B + \Phi_C = 0$$

Trije enofazni transformatorji bi potrebovali tri povratne poti za pretok. Ker je vsota nič, povratnega stebra sploh ni treba: **tristebrno jedro** ima za vsako fazo en steber, vse tri pa na obeh koncih povezuje jarem. Prihranimo železo in izgube. Cena je občutljivost: če se pojavi pretok, ki je v vseh treh stebrih *enak* (ničelna komponenta), se mora zapreti skozi zrak in kotel.

### Vezave navitij

Začetki in konci treh navitij se povežejo na tri načine:

- **zvezda** (Y, y): konci so spojeni v nevtralno točko, napetost navitja je $\frac{U_L}{\sqrt3}$, tok navitja je enak linijskemu;
- **trikot** (D, d): navitja so sklenjena v krog, napetost navitja je $U_L$, tok navitja je $\frac{I_L}{\sqrt3}$;
- **cikcak** (z): navitje vsake faze je razdeljeno na dve polovici na *različnih* stebrih, ki sta vezani nasprotno.

Tu sta $U_L$ medfazna napetost in $I_L$ linijski tok. **Oznaka vezave** ima veliko črko za visokonapetostno (VN) stran, malo za nizkonapetostno (NN), črko N oziroma n, če je nevtralna točka izpeljana, in na koncu urni indeks.

**Definicija.** **Prestava** $p$ je razmerje medfaznih napetosti VN in NN strani v prostem teku: $p = \frac{U_{1L}}{U_{2L}}$.

**Izpeljava prestav.** Na vsakem stebru je $\frac{U_{1n}}{U_{2n}} = \frac{N_1}{N_2}$, kjer indeks $n$ pomeni navitje. Pri Dy je $U_{1n} = U_{1L}$ in $U_{2L} = \sqrt3\,U_{2n}$, zato

$$p_{Dy} = \frac{N_1}{\sqrt3\,N_2}$$

Pri Yd je obratno $U_{1L} = \sqrt3\,U_{1n}$ in $U_{2L} = U_{2n}$. Pri cikcaku ima polovica navitja napetost $\frac{U_{2n}}{2}$. Razlika dveh enakih kazalcev pod kotom $120^\circ$ je $\sqrt3$-krat daljša od enega, zato je fazna napetost $\frac{\sqrt3}{2}U_{2n}$, medfazna pa $\frac32U_{2n}$.

| Vezava | Prestava $p$ | Urni indeks |
|---|---|---|
| Yy, Dd | $\frac{N_1}{N_2}$ | sod |
| Dy | $\frac{N_1}{\sqrt3\,N_2}$ | lih |
| Yd | $\frac{\sqrt3\,N_1}{N_2}$ | lih |
| Yz | $\frac{2N_1}{\sqrt3\,N_2}$ | lih |

Cikcak da pri istem številu ovojev le $\frac{\sqrt3}{2}$ fazne napetosti zvezde. Za enako napetost potrebuje $\frac{2}{\sqrt3} \approx 1{,}155$-krat več ovojev, torej $15{,}5\,\%$ več.

### Urni indeks

Vezava premakne tudi fazo. Kazalec fazne napetosti VN strani postavimo na uri na $12$. Kazalec **istoimenske** fazne napetosti NN strani pokaže uro.

**Definicija.** **Urni indeks** je kot, za katerega fazna napetost NN strani *zaostaja* za istoimensko fazno napetostjo VN strani, deljen s $30^\circ$. Pri trikotu vzamemo napetost proti navideznemu zvezdišču.

:::risba skica
opis: Ura s kazalcema transformatorja Dyn5. Dolgi kazalec visokonapetostne fazne napetosti kaže na 12, krajši kazalec nizkonapetostne napetosti kaže na 5. Kot med njima, merjen v smeri urnega kazalca, je 150 stopinj.
območje: -3,6; -3,3 .. 3,6; 3,3
krog: 0; 0 | 2,5 | siva
napis: 0; 2,85 | 12 | sredina
napis: 2,85; 0 | 3 | sredina
napis: 1,425; -2,468 | 5 | sredina
napis: 0; -2,85 | 6 | sredina
napis: -2,85; 0 | 9 | sredina
puščica: 0; 0 -> 0; 2,3 | U_A | levo | modra
puščica: 0; 0 -> 0,85; -1,472 | U_a | desno | oranžna
napis: 0,5; 0,5 | 150° | desno
podnapis: Dyn5: nizka stran zaostaja za 5 · 30° = 150°
:::

**Izrek.** Pri simetričnem napajanju je urni indeks vezav Yy in Dd sod, vezav Dy in Yd pa lih.

**Dokaz.** Napetosti navitij na istem stebru sta v fazi ali, če začetek in konec enega navitja zamenjamo, v protifazi. Protifaza doda $180^\circ$, torej $6$ ur. Drugačno poimenovanje priključkov (ciklično) doda večkratnik $120^\circ$, torej $4$ ure. Obe spremembi ohranita parnost, zato zadošča en primer vsake vezave. Pri Yy in Dd so navitja na obeh straneh vezana enako, zato je zamik lahko $0$. Pri Dy je navitje faze A priključeno na medfazno napetost

$$\underline U_A - \underline U_B = \sqrt3\,\underline U_A\,e^{j30^\circ}$$

Kazalec NN faze je z njo v fazi in prehiteva $\underline U_A$ za $30^\circ$, torej zaostaja za $330^\circ$: indeks $11$. Pri Yd je razmislek enak z zamenjanima stranema. $\blacksquare$

Če pri tej vezavi NN navitja obrnemo, dobimo $11 + 6 = 17$, kar je na uri $5$. Tako nastane $\mathrm{Dyn5}$. Podobna sklepa za cikcak sta: Yz ima lih indeks, Dz sodega.

### Nesimetrična obremenitev in izbira vezave v omrežju

V omrežju je veliko enofaznih porabnikov, zato teče tok $I$ tudi po nevtralnem vodniku. Naj bo obremenjena samo ena NN faza.

- **Yyn.** Na obremenjenem stebru je magnetna napetost $N_2I$. Na VN strani nevtralnega vodnika ni, vsota tokov je nič, zato je ne more izravnati po stebrih. Na vsakem ostane $\frac13N_2I$ v isti smeri. Nastane enak pretok v vseh stebrih, nevtralna točka se premakne in fazne napetosti postanejo neenake.
- **Dyn.** VN navitje istega stebra dobi tok $\frac{N_2}{N_1}I$ neposredno iz dveh linijskih vodnikov. Ravnotežje je doseženo na vsakem stebru posebej.
- **Yzn.** Tok nevtralnega vodnika teče skozi polovici na dveh stebrih v nasprotnih smereh. Vsota po stebrih je nič, zato jo zvezda na VN strani lahko izravna.

Trikot ima še eno vlogo. Tretji harmoniki magnetilnega toka so v vseh fazah sočasni in v trikotu krožijo, namesto da bi popačili napetost. Od tod izbira vezave:

| Mesto | Primerna vezava | Razlog |
|---|---|---|
| generator – prenos | YNd | ozemljitev VN, trikot pri generatorju |
| $20/0{,}4$ kV | Dyn5 | nesimetrija, nevtralni vodnik |
| $20/0{,}4$ kV, druga možnost | Yzn5 | nesimetrija; v zvezdi ima VN navitje manj ovojev iz debelejše žice |

### Kratkostična napetost

**Definicija.** NN priključke kratko sklenemo in VN napetost povečujemo, dokler ne teče nazivni tok. Tako dobljena napetost, izražena z deležem nazivne, je **relativna kratkostična napetost** $u_k$.

Če zanemarimo magnetilni tok, je transformator za vsako fazo le impedanca $Z_k$. Pri nazivni navidezni moči $S_n = \sqrt3\,U_nI_n$ je

$$Z_k = u_k\,\frac{U_n}{\sqrt3\,I_n} = u_k\,\frac{U_n^2}{S_n}$$

Pri polni obremenitvi je padec na $Z_k$ enak $u_k$ nazivne napetosti. Ob kratkem stiku na NN sponkah in togem omrežju pa teče

$$I_k = \frac{I_n}{u_k}$$

### Paralelno obratovanje

Transformatorja obratujeta **paralelno**, če sta na VN in na NN strani priključena na skupne zbiralke. Zahtevamo dvoje: v prostem teku med njima ne sme teči tok, obremenitev pa naj se razdeli sorazmerno z nazivnima močema. Od tod pogoji:

1. **enak urni indeks** in isto zaporedje faz;
2. **enaki nazivni napetosti** oziroma prestavi, ker že majhna razlika požene izravnalni tok;
3. **približno enaki $u_k$**, sicer je eden polno obremenjen prej kot drugi;
4. **razmerje nazivnih moči** največ okoli $3 : 1$ (strožja priporočila: $2 : 1$), da sta tudi kota impedanc podobna.

**Izravnalni tok.** Naj se NN napetosti v prostem teku razlikujeta za $\delta U_n$. V zanki, ki jo sestavljata transformatorja, omejujeta tok samo $Z_{k1}$ in $Z_{k2}$. Vsota impedanc je

$$Z_{k1} + Z_{k2} = \frac{U_n}{\sqrt3}\left(\frac{u_{k1}}{I_{n1}} + \frac{u_{k2}}{I_{n2}}\right)$$

Z njo delimo fazno napetost $\delta\frac{U_n}{\sqrt3}$ in dobimo

$$I_{iz} = \frac{\delta}{\frac{u_{k1}}{I_{n1}} + \frac{u_{k2}}{I_{n2}}}$$

Enačba velja pri enakih kotih impedanc. Ker je $u_k$ le nekaj odstotkov, že majhen $\delta$ povzroči velik tok.

:::premisli
Enaka transformatorja z $u_k = 4\,\%$ imata isto prestavo, a eden indeks $5$ in drugi $11$. Kolikokratnik nazivnega toka bi stekel ob povezavi NN strani?
---
Kazalca sta v protifazi, zato je razlika napetosti enaka dvakratni fazni: $\delta = 2$. Dobimo $\frac{2}{0{,}04 + 0{,}04} = 25$ nazivnih tokov, enako kot pri kratkem stiku na sponkah vsakega od njiju. Enaka prestava torej ne zadošča.
:::

Kaj pa, če se indeksa razlikujeta le za eno uro? Oceni tok, nato premakni drsnik na $4$ ali $6$.

:::skica urni-indeks/povezava
opis: Interaktivna skica. Dva enaka transformatorja 400 kVA, 20/0,4 kV, kratkostična napetost 4 odstotke, nevtralni točki sta povezani. Prvi ima urni indeks 5, drugemu ga učenec spreminja od 0 do 11, na začetku je 11. Levo sta kazalca faznih napetosti na uri in razlika med njima, desno njuna časovna poteka. Na začetku je razlika 462 V, izravnalni tok pa 25-kratnik nazivnega (14,4 kA). Že pri razliki ene ure je razlika 120 V in tok 6,5-kratnik nazivnega, samo pri indeksu 5 toka ni.
:::

**Izrek (delitev obremenitve).** Naj imajo paralelni transformatorji enako prestavo, enak urni indeks, enake kote kratkostičnih impedanc in zanemarljiv magnetilni tok. Pri skupni obremenitvi $S$ prevzame $i$-ti transformator

$$S_i = S\cdot\frac{S_{ni}/u_{ki}}{\sum_m S_{nm}/u_{km}}$$

**Dokaz.** Vsi so med istimi zbiralkami, zato je padec $\Delta\underline U = \underline Z_{ki}\underline I_i$ pri vseh enak. Ker imajo impedance enak kot, so tokovi v fazi in se njihove velikosti seštevajo. Velja $I_i = \frac{\Delta U}{Z_{ki}}$ in $Z_{ki} = u_{ki}\frac{U_n^2}{S_{ni}}$, torej je $I_i$ sorazmeren s $\frac{S_{ni}}{u_{ki}}$. Pri isti napetosti so moči v istem razmerju kot tokovi, vsota pa je $S$. $\blacksquare$

Relativna obremenitev $\frac{S_i}{S_{ni}}$ je zato obratno sorazmerna z $u_{ki}$. **Prvi doseže polno obremenitev tisti z najmanjšo $u_k$**, zato brez preobremenitve dobimo največ

$$S_{max} = u_{k,min}\sum_m\frac{S_{nm}}{u_{km}}$$

:::risba graf
opis: Padec napetosti v odstotkih v odvisnosti od obremenitve dveh transformatorjev po 400 kilovoltamperov. Prvi s kratkostično napetostjo 4 odstotke doseže pri 400 kVA padec 4 odstotke, drugi s 6 odstotki pri 400 kVA padec 6 odstotkov. Skupna črtkana raven 4 odstotke seka prvo premico pri 400, drugo pri 267 kVA.
x: 0 .. 500 | 100 | S [kVA]
y: 0 .. 7 | 1 | padec [%]
f: 0,01*x | modra | 0 .. 400
f: 0,015*x | oranžna | 0 .. 400
črta: 0; 4 -> 440; 4 | siva črtkano
črta: 266,7; 4 -> 266,7; 0 | siva črtkano
črta: 400; 4 -> 400; 0 | siva črtkano
točka: 400; 4 | T1 (4 %) | nad
točka: 266,7; 4 | T2 (6 %) | nad levo
podnapis: Enak padec: 400 + 267 = 667 kVA, ne 800 kVA
:::

## Rešeni primeri

### Primer 1: transformator proizvodne hale

Proizvodno halo napaja transformator Dyn5 z nazivno močjo $400\,\mathrm{kVA}$ in napetostma $20/0{,}4\,\mathrm{kV}$. NN navitje ima $24$ ovojev na fazo. Določi nazivna linijska tokova, tok v VN navitju in število njegovih ovojev.

**Podatki:** $S_n = 400\,\mathrm{kVA}$, $U_{1L} = 20\,\mathrm{kV}$, $U_{2L} = 0{,}4\,\mathrm{kV}$, $N_2 = 24$, vezava Dyn5
**Iščemo:** $I_{1L}$, $I_{2L}$, tok VN navitja $I_{1n}$, $N_1$

:::formula
$$I_L = \frac{S_n}{\sqrt3\,U_L}$$

$$N_1 = \sqrt3\,p\,N_2$$
:::

**Rešitev:**

1. $I_{1L} = \frac{400\,\mathrm{kVA}}{\sqrt3 \cdot 20\,\mathrm{kV}} = 11{,}5\,\mathrm{A}$.
2. $I_{2L} = \frac{400\,\mathrm{kVA}}{\sqrt3 \cdot 0{,}4\,\mathrm{kV}} = 577\,\mathrm{A}$.
3. VN stran je v trikotu, zato je v navitju tok $\sqrt3$-krat manjši: $I_{1n} = \frac{11{,}55\,\mathrm{A}}{\sqrt3} = 6{,}67\,\mathrm{A}$.
4. Prestava je $p = \frac{20}{0{,}4} = 50$, zato $N_1 = \sqrt3 \cdot 50 \cdot 24 \approx 2078$.
5. Preizkus: VN navitje ima $20\,\mathrm{kV}$, NN navitje pa $\frac{24}{2078} \cdot 20\,000\,\mathrm{V} = 231\,\mathrm{V}$. To je fazna napetost pri $400\,\mathrm{V}$ medfazno.
6. Odgovor: tokova sta $11{,}5\,\mathrm{A}$ in $577\,\mathrm{A}$, v VN navitju teče $6{,}67\,\mathrm{A}$, ovojev ima $2078$.

### Primer 2: preklop peči iz trikota v zvezdo

Električno peč za žarjenje kovinskih delov napaja transformator $400/40\,\mathrm{V}$, vezan Dy. Grelniki so trije po $0{,}50\,\Omega$ v zvezdi. Za vzdrževanje temperature VN navitja preklopimo v zvezdo, omrežje ostane $400\,\mathrm{V}$. Kako se spremenijo napetost, moč in parnost urnega indeksa?

**Podatki:** $U_{1L} = 400\,\mathrm{V}$, $U_{2L} = 40\,\mathrm{V}$ pri Dy, $R = 0{,}50\,\Omega$ na fazo
**Iščemo:** $\frac{N_1}{N_2}$, novo napetost $U_{2L}'$, moči $P$ in $P'$, parnost indeksa

:::formula
Vezava Dy, vezava Yy in grelniki v zvezdi:

$$\frac{N_1}{N_2} = \sqrt3\,p$$

$$U_{2L}' = U_{1L}\frac{N_2}{N_1}$$

$$P = \frac{U_{2L}^2}{R}$$
:::

**Rešitev:**

1. Pri Dy je $p = 10$, zato $\frac{N_1}{N_2} = \sqrt3 \cdot 10 = 17{,}3$. Ovoji se s preklopom ne spremenijo.
2. Pri Yy je prestava enaka razmerju ovojev: $U_{2L}' = \frac{400\,\mathrm{V}}{17{,}32} = 23{,}1\,\mathrm{V}$.
3. Moč pred preklopom: $P = \frac{40^2}{0{,}50}\,\mathrm{W} = 3200\,\mathrm{W}$, kar je $3 \cdot \frac{U_f^2}{R}$ s fazno napetostjo $U_f = \frac{U_{2L}}{\sqrt3}$.
4. Napetost se zmanjša $\sqrt3$-krat, moč pa trikrat: $P' = \frac{3200}{3}\,\mathrm{W} = 1067\,\mathrm{W}$.
5. Indeks je bil lih (Dy), zdaj je sod (Yy).
6. Odgovor: napetost pade na $23{,}1\,\mathrm{V}$, moč na $1{,}07\,\mathrm{kW}$. Med preklopom se spremeni tudi faza, zato transformator takrat ne sme biti paralelno povezan z drugim.

### Primer 3: dva transformatorja, ena obremenitev (izpitna raven)

Proizvodni hali dodajo drugi transformator. Oba sta Dyn5, $20/0{,}4\,\mathrm{kV}$. Prvi ima $400\,\mathrm{kVA}$ in $u_k = 4\,\%$, drugi $630\,\mathrm{kVA}$ in $u_k = 6\,\%$. Kota kratkostičnih impedanc sta enaka. (a) Kako si razdelita $900\,\mathrm{kVA}$? (b) Koliko smeta prenašati skupaj? (c) Kolikšen delež skupne nazivne moči je to?

**Podatki:** $S_{n1} = 400\,\mathrm{kVA}$, $u_{k1} = 0{,}04$, $S_{n2} = 630\,\mathrm{kVA}$, $u_{k2} = 0{,}06$, $S = 900\,\mathrm{kVA}$
**Iščemo:** $S_1$, $S_2$, $S_{max}$, izkoriščenost

:::formula
$$S_i = S\cdot\frac{S_{ni}/u_{ki}}{\sum_m S_{nm}/u_{km}}$$

$$S_{max} = u_{k,min}\sum_m\frac{S_{nm}}{u_{km}}$$
:::

**Rešitev:**

1. $\frac{S_{n1}}{u_{k1}} = \frac{400}{0{,}04} = 10\,000\,\mathrm{kVA}$ in $\frac{S_{n2}}{u_{k2}} = \frac{630}{0{,}06} = 10\,500\,\mathrm{kVA}$, vsota je $20\,500\,\mathrm{kVA}$.
2. (a) $S_1 = 900 \cdot \frac{10\,000}{20\,500} = 439\,\mathrm{kVA}$ in $S_2 = 900 \cdot \frac{10\,500}{20\,500} = 461\,\mathrm{kVA}$.
3. Relativno: $\frac{439}{400} = 1{,}098$ in $\frac{461}{630} = 0{,}732$. Prvi je preobremenjen za $9{,}8\,\%$, čeprav je skupna moč pod vsoto nazivnih.
4. (b) Omejuje prvi, ker ima manjšo $u_k$:

   $$S_{max} = 0{,}04 \cdot 20\,500\,\mathrm{kVA} = 820\,\mathrm{kVA}$$

5. (c) $\frac{820}{400 + 630} = 0{,}796$. Petina zmogljivosti ostane neizkoriščena, ker pogoj o približno enakih $u_k$ ni izpolnjen.
6. Odgovor: delita si $439$ in $461\,\mathrm{kVA}$, kar je za prvega preveč. Skupaj smeta trajno prenašati $820\,\mathrm{kVA}$, to je $79{,}6\,\%$ vsote nazivnih moči.

### Primer 4: ali odklopnik zdrži, zdaj ti

Zbiralke iz primera 3 ščiti odklopnik, ki varno prekine kratkostični tok do $25\,\mathrm{kA}$. VN omrežje je togo. Ali zadošča, ko obratujeta oba transformatorja?

**Podatki:** $S_{n1} = 400\,\mathrm{kVA}$, $u_{k1} = 0{,}04$, $S_{n2} = 630\,\mathrm{kVA}$, $u_{k2} = 0{,}06$, $U_{2L} = 400\,\mathrm{V}$, meja $25\,\mathrm{kA}$
**Iščemo:** skupni kratkostični tok na NN zbiralkah

:::formula
$$I_k = \frac{I_n}{u_k}$$

$$I_n = \frac{S_n}{\sqrt3\,U_{2L}}$$
:::

**Rešitev:**

1. Nazivna tokova sta $I_{n1} = 577\,\mathrm{A}$ in $I_{n2} = \frac{630\,\mathrm{kVA}}{\sqrt3 \cdot 0{,}4\,\mathrm{kV}} = 909\,\mathrm{A}$.
2. Prvi prispeva $I_{k1} = \frac{577{,}4\,\mathrm{A}}{0{,}04} = 14{,}4\,\mathrm{kA}$.
3. Drugi del in sklep naredi sam.

:::premisli
Kolikšen je skupni tok in ali odklopnik zadošča?
---
$I_{k2} = \frac{909{,}3\,\mathrm{A}}{0{,}06} = 15{,}2\,\mathrm{kA}$. Pri enakih kotih impedanc se tokova seštejeta: $14{,}4 + 15{,}2 = 29{,}6\,\mathrm{kA}$. Odklopnik ne zadošča, čeprav bi za vsak transformator posebej. Paralelna vezava zmanjša impedanco in poveča kratkostični tok.
:::

## Pogoste napake

- **»Prestava je vedno $\frac{N_1}{N_2}$.«** Razmerje ovojev velja za navitji na istem stebru. Pri Dy, Yd in Yz moraš med napetostjo navitja in medfazno upoštevati še faktor vezave.
- **»Indeks 5 pomeni, da NN napetost prehiteva za $150^\circ$.«** Kazalci se vrtijo v nasprotni smeri urnega kazalca, ura pa šteje v smeri urnega kazalca. NN napetost zato *zaostaja*.
- **»Večji transformator prevzame sorazmerno več.«** To velja le pri enakih $u_k$. Sicer je relativno bolj obremenjen tisti z manjšo $u_k$.
- **»Skupaj zmoreta vsoto nazivnih moči.«** V primeru 3 smeta le $820$ od $1030\,\mathrm{kVA}$, ker prvi doseže mejo prej.
- **»Enaka napetost na ploščici zadošča za povezavo.«** Voltmeter na vsakem posebej pokaže $400\,\mathrm{V}$ tudi pri indeksih $5$ in $0$. Meriti moraš *med* istoimenskima priključkoma obeh.

## Povzetek

- **Prestava** $p$ je razmerje medfaznih napetosti; razmerje ovojev velja za navitji na istem stebru.

$$p_{Dy} = \frac{N_1}{\sqrt3\,N_2}$$

- **Urni indeks** krat $30^\circ$ je zaostajanje NN napetosti. Yy in Dd imata sodega, Dy in Yd lihega.
- **Dyn in Yzn** preneseta nesimetrično obremenitev, Yyn slabo.
- **Kratkostična napetost** $u_k$ določa padec napetosti in kratkostični tok.
- **Paralelno** povežemo transformatorje z enakim indeksom, enakima napetostma, podobnima $u_k$ in razmerjem moči do okoli $3 : 1$.
- **Delitev obremenitve** je sorazmerna s $\frac{S_n}{u_k}$; prvi je poln tisti z najmanjšo $u_k$:

$$S_{max} = u_{k,min}\sum_m\frac{S_{nm}}{u_{km}}$$

## Za izpit

Znati moraš povedati:

- zakaj zadošča tristebrno jedro in kaj je pri tem težava ničelnega pretoka;
- prestave vezav Yy, Dy, Yd in Yz z izpeljavo;
- definicijo urnega indeksa in dokaz, da je pri Dy lih;
- zakaj Dyn in Yzn preneseta enofazno obremenitev, Yyn pa ne;
- pogoje za paralelno obratovanje in posledico kršitve vsakega;
- izrek o delitvi obremenitve z vsemi predpostavkami in dokazom.

### Naloga 1

Transformatorja iz primera 3 sta zaradi različnih odcepov na VN navitju v prostem teku na NN strani pri $410\,\mathrm{V}$ (prvi, $400\,\mathrm{kVA}$, $4\,\%$) in $400\,\mathrm{V}$ (drugi, $630\,\mathrm{kVA}$, $6\,\%$). Kratkostični impedanci imej za čisto induktivni, tokove računaj z nazivno napetostjo $400\,\mathrm{V}$. (a) Določi izravnalni tok v prostem teku. (b) Skupna obremenitev je $800\,\mathrm{kVA}$ pri $\cos\varphi = 1$. Ali je kateri transformator preobremenjen? (c) Kaj bi bilo pri enakih odcepih?

**Rešitev:**

1. (a) $\delta = \frac{410 - 400}{400} = 0{,}025$, nazivna tokova sta $577{,}4\,\mathrm{A}$ in $909{,}3\,\mathrm{A}$.
2. Imenovalec (v $\mathrm{A^{-1}}$):

   $$\frac{0{,}04}{577{,}4} + \frac{0{,}06}{909{,}3} = 1{,}3526 \cdot 10^{-4}$$

3. $I_{iz} = \frac{0{,}025}{1{,}3526 \cdot 10^{-4}}\,\mathrm{A} = 184{,}8\,\mathrm{A}$. To je $32\,\%$ nazivnega toka prvega, čeprav porabnika ni.
4. (b) Skupni tok: $I = \frac{800\,\mathrm{kVA}}{\sqrt3 \cdot 0{,}4\,\mathrm{kV}} = 1154{,}7\,\mathrm{A}$. Po izreku o delitvi gre na prvega $1154{,}7 \cdot \frac{100}{205} = 563{,}3\,\mathrm{A}$, na drugega $591{,}4\,\mathrm{A}$.
5. Vezje je linearno, zato izravnalni tok prištejemo kot kazalec. Impedanca zanke je induktivna, zato je ta tok jalov. Majhen kot med napetostjo prostega teka in napetostjo pod obremenitvijo (okoli $2^\circ$) zanemarimo, torej je pravokoten na bremenskega:

   $$I_1 = \sqrt{563{,}3^2 + 184{,}8^2} = 592{,}8\,\mathrm{A}$$

   $$I_2 = \sqrt{591{,}4^2 + 184{,}8^2} = 619{,}6\,\mathrm{A}$$

6. Relativno: $\frac{592{,}8}{577{,}4} = 1{,}027$ in $\frac{619{,}6}{909{,}3} = 0{,}681$.
7. (c) Brez izravnalnega toka bi bil prvi obremenjen $\frac{563{,}3}{577{,}4} = 0{,}976$.
8. Odgovor: zaradi razlike $2{,}5\,\%$ teče izravnalni tok $185\,\mathrm{A}$ in prvi je preobremenjen za $2{,}7\,\%$. Z enakima odcepoma bi bila oba pod nazivno močjo.

### Naloga 2

K transformatorju Dyn5 ($400\,\mathrm{kVA}$, $20/0{,}4\,\mathrm{kV}$, $u_k = 4\,\%$) dobavijo drugega z istimi podatki, a z vezavo Yyn0. (a) Kolikšna napetost je med istoimenskima NN priključkoma, če sta nevtralni točki povezani? (b) Kolikšen tok bi stekel ob povezavi? (c) Utemelji, ali težavo reši drugačen vrstni red priključkov ali obrat navitij. (d) Predlagaj ustrezno vezavo.

**Rešitev:**

1. (a) Kazalca imata dolžino $U_f = \frac{400}{\sqrt3}\,\mathrm{V} = 230{,}9\,\mathrm{V}$ in sta razmaknjena za $150^\circ$. Razlika je

   $$\Delta U = 2U_f\sin75^\circ = 446\,\mathrm{V}$$

2. (b) $\delta = \frac{\Delta U}{U_f} = 1{,}932$, zato $I_{iz} = \frac{1{,}932}{0{,}04 + 0{,}04}I_n = 24{,}1\,I_n$.
3. Z $I_n = 577{,}4\,\mathrm{A}$ je to $13{,}9\,\mathrm{kA}$, praktično kratek stik.
4. (c) Ciklična zamenjava oznak na eni strani indeks spremeni za $4$ ali $8$, obrat NN navitij za $6$. Če hkrati zamenjamo po dve fazi na VN in NN strani, se zaostajanje spremeni v prehitevanje in $n$ v $12 - n$. Vse tri spremembe ohranijo parnost.
5. Indeks $0$ je sod, $5$ pa lih, zato z zunanjo prevezavo ne prideta skupaj.
6. (d) Odgovor: potreben je transformator z indeksom $5$, na primer Dyn5 ali Yzn5, z enakimi napetostmi in podobno $u_k$.

### Naloga 3

(a) Natančno navedi izrek o delitvi obremenitve in povej, kaj se zgodi s skupno zmogljivostjo, če kota impedanc nista enaka. (b) Za vezavo Dz izpelji prestavo in dokaži, da je urni indeks sod.

**Rešitev:**

1. (a) Predpostavke: enaka prestava, enak indeks, enaki koti $\underline Z_k$, zanemarljiv magnetilni tok. Tedaj je $S_i$ sorazmeren s $\frac{S_{ni}}{u_{ki}}$.
2. Če kota nista enaka, tokova nista v fazi. Velikost vsote kazalcev je manjša od vsote velikosti, zato je skupna zmogljivost manjša.
3. (b) VN navitja so na napetostih $\underline U_{AB}$, $\underline U_{BC}$, $\underline U_{CA}$. Polovica NN navitja ima $\frac{N_2}{2}$ ovojev. Fazo a sestavimo iz polovice na prvem in nasprotno vezane polovice na drugem stebru:

   $$\underline U_a = \frac{N_2}{2N_1}\left(\underline U_{AB} - \underline U_{BC}\right)$$

4. V oklepaju je $\underline U_A - 2\underline U_B + \underline U_C$. Ker je $\underline U_A + \underline U_B + \underline U_C = 0$, ostane $-3\underline U_B$.
5. Velikost: $U_a = \frac{3N_2}{2N_1}\cdot\frac{U_{1L}}{\sqrt3}$, medfazno $\sqrt3$-krat več:

   $$p_{Dz} = \frac{U_{1L}}{U_{2L}} = \frac{2N_1}{3N_2}$$

6. Kazalec $-\underline U_B$ prehiteva $\underline U_A$ za $60^\circ$ ($\underline U_B$ zaostaja za $120^\circ$, minus doda $180^\circ$). Zaostajanje je $300^\circ$, indeks $10$, torej sod.
7. Druge izvedbe (obrat, ciklična zamenjava, drugi steber za odštevanje) dajo prav tako smer $\pm$ ene od faznih napetosti, torej večkratnik $60^\circ$. Indeks je vedno sod. $\blacksquare$

## Drugače: Uporaba v stroki

- **Distribucija.** V transformatorskih postajah $20/0{,}4\,\mathrm{kV}$ je pogosta vezava Dyn5, ker gospodinjstva faz ne obremenjujejo enako.
- **Elektroliza in pogoni.** Usmerniški transformator ima lahko dve sekundarni navitji, eno v zvezdi in drugo v trikotu. Zamik $30^\circ$ iz dveh šestpulznih usmernikov naredi dvanajstpulznega: enosmerna napetost je bolj gladka, v omrežju pa se izničita peti in sedmi harmonik toka.
- **Elektrarne.** Blok transformator ima na strani generatorja trikot, na visokonapetostni strani zvezdo, ki jo je mogoče ozemljiti.
- **Zaščita.** Diferencialna zaščita primerja tokova obeh strani. Upoštevati mora prestavo in urni indeks, sicer bi zdrav transformator odklopila.
- **Zanesljivost.** Dva paralelna transformatorja omogočata vzdrževanje enega brez popolnega izpada, zato pa morajo naprave prenesti večji kratkostični tok.

## Drugače: Korak za korakom s številkami

Trije transformatorji $20/0{,}4\,\mathrm{kV}$, vsi Dyn5. Koliko smejo prenašati skupaj?

| $S_n$ [kVA] | $u_k$ [%] | $S_n/u_k$ [kVA na %] |
|---|---|---|
| 250 | 4 | 62,5 |
| 400 | 4 | 100 |
| 630 | 6 | 105 |

1. **Seštej zadnji stolpec.** $62{,}5 + 100 + 105 = 267{,}5\,\mathrm{kVA}$ na odstotek padca.
2. **Poišči najmanjšo $u_k$.** To je $4\,\%$. Toliko odstotkov skupnega padca si smemo privoščiti.
3. **Pomnoži.** $S_{max} = 4 \cdot 267{,}5 = 1070\,\mathrm{kVA}$.
4. **Razdeli.** Pri padcu $4\,\%$ nosijo $250$, $400$ in $4 \cdot 105 = 420\,\mathrm{kVA}$.
5. **Preveri.** $250 + 400 + 420 = 1070\,\mathrm{kVA}$. Prva dva sta polna, tretji je obremenjen $\frac{420}{630} = 66{,}7\,\%$.
6. **Primerjaj.** Vsota nazivnih moči je $1280\,\mathrm{kVA}$, neizkoriščenih ostane $210\,\mathrm{kVA}$.

## Preveri se

? Za paralelno obratovanje iščemo par transformatorju Dyn5 $20/0{,}4\,\mathrm{kV}$ z močjo $400\,\mathrm{kVA}$ in $u_k = 4\,\%$. Vsi kandidati imajo napetosti $20/0{,}4\,\mathrm{kV}$. Kateri **ne** ustreza?
- Dyn5, $630\,\mathrm{kVA}$, $u_k = 4\,\%$
~ Ustreza: enak indeks in enaka $u_k$, razmerje moči je pod $3 : 1$. Nazivni moči nista nujno enaki.
- Yzn5, $250\,\mathrm{kVA}$, $u_k = 4\,\%$
~ Ustreza: vezava je druga, urni indeks pa enak, zato sta napetosti v fazi.
+ Yyn0, $400\,\mathrm{kVA}$, $u_k = 4\,\%$
- Dyn5, $250\,\mathrm{kVA}$, $u_k = 4\,\%$
~ Ustreza: razmerje moči je $1{,}6 : 1$, drugi podatki so enaki.
> Pri indeksih $5$ in $0$ sta napetosti zamaknjeni za $150^\circ$. Ob povezavi steče tok, primerljiv s kratkostičnim.

? Risba kaže kazalca istoimenskih faznih napetosti transformatorja: $U_A$ na visokonapetostni, $U_a$ na nizkonapetostni strani. Kazalci se vrtijo v nasprotni smeri urnega kazalca. Kolikšen je urni indeks?
:::risba skica
opis: Kazalca iz skupnega izhodišča. Kazalec visokonapetostne napetosti kaže navpično navzgor. Krajši kazalec nizkonapetostne napetosti kaže navzdol in malo v levo, 30 stopinj od navpičnice navzdol.
območje: -2,6; -2,4 .. 2,6; 2,6
črta: 0; 0 -> 0; -2,1 | siva črtkano
puščica: 0; 0 -> 0; 2,2 | U_A | desno | modra
puščica: 0; 0 -> -0,9; -1,559 | U_a | levo | oranžna
napis: 0,1; -1,5 | 30° | desno
:::
= 7 | 0
~ 5 | Kot si meril v nasprotni smeri urnega kazalca. Indeks šteje zaostajanje, torej v smeri urnega kazalca od $U_A$.
~ 210 | To je kot v stopinjah. Deliti ga moraš s $30^\circ$.
~ 1 | Meril si od navpičnice navzdol namesto od kazalca $U_A$.
> V smeri urnega kazalca je od $U_A$ do $U_a$ kot $180^\circ + 30^\circ = 210^\circ$, indeks je $210/30 = 7$.

? Paralelno obratujeta transformatorja z enakima nazivnima močema in $u_k = 4\,\%$ ter $6\,\%$. Zakaj je prvi bolj obremenjen?
- Ker ima višjo napetost prostega teka.
~ Napetosti prostega teka sta enaki, $u_k$ ne pove ničesar o prestavi.
+ Ker je padec napetosti na obeh enak, prvi pa ima manjšo impedanco.
- Ker ima večje izgube in zato vleče več toka.
~ Tok se deli po impedancah med skupnimi zbiralkami, ne po izgubah.
- Ker je na njem večji padec napetosti.
~ Padca sta enaka, saj sta oba med istimi zbiralkami.
> Iz $Z_{k1}I_1 = Z_{k2}I_2$ sledi $\frac{I_1}{I_2} = \frac{6}{4} = 1{,}5$.

? Študent računa razmerje ovojev transformatorja Yd5, $110/20\,\mathrm{kV}$. Kateri je **prvi** napačni korak?
- 1. korak: VN navitje je v zvezdi, zato je njegova napetost $\frac{110}{\sqrt3} = 63{,}5\,\mathrm{kV}$.
~ Pravilno: v zvezdi ima navitje fazno napetost.
+ 2. korak: NN navitje je v trikotu, zato je njegova napetost $\frac{20}{\sqrt3} = 11{,}5\,\mathrm{kV}$.
- 3. korak: razmerje ovojev je razmerje napetosti navitij na istem stebru, torej $\frac{63{,}5}{11{,}5} = 5{,}5$.
~ Pravilo je pravo in deljenje tudi. Rezultat je napačen samo zaradi podatka iz prejšnjega koraka.
> V trikotu ima navitje polno medfazno napetost $20\,\mathrm{kV}$. Pravilno razmerje je $\frac{63{,}5}{20} = 3{,}18$.

? Drugi transformator prvič povezujemo paralelno s prvim, ki že obratuje. Razvrsti korake od prvega do zadnjega.
1. Primerjaj napisni ploščici: napetosti, urni indeks, $u_k$ in moči.
2. V breznapetostnem stanju nastavi enaka odcepa.
3. Vklopi VN stran drugega, NN odklopnik pusti odprt.
4. Pri povezanih nevtralnih točkah izmeri napetosti med istoimenskimi NN priključki; biti morajo skoraj nič.
5. Vklopi NN odklopnik.
6. Izmeri tokova in preveri delitev obremenitve.
> Napačen indeks ali odcep moraš odkriti pred zaprtjem NN odklopnika. Potem bi izravnalni tok že tekel.

<<RACUN
vrednost: 20000/50*sqrt(3) | 692.8
vrednost: 2/sqrt(3) | 1.155
vrednost: 2/(0.04+0.04) | 25
vrednost: 400/(sqrt(3)*20) | 11.55
vrednost: 400/(sqrt(3)*0.4) | 577.4
vrednost: 400/60 | 6.67
vrednost: sqrt(3)*50*24 | 2078.5
vrednost: 24/2078*20000 | 230.99
vrednost: 400/(10*sqrt(3)) | 23.09
vrednost: 40^2/0.5 | 3200
vrednost: 3200/3 | 1066.7
vrednost: 900*10000/20500 | 439.0
vrednost: 900*10500/20500 | 461.0
vrednost: 0.04*20500 | 820
vrednost: 820/1030 | 0.796
vrednost: 630/(sqrt(3)*0.4) | 909.3
vrednost: 577.35/0.04+909.33/0.06 | 29589
vrednost: 0.025/(0.04/577.35+0.06/909.33) | 184.8
vrednost: 800/(sqrt(3)*0.4)*100/205 | 563.3
vrednost: sqrt(563.27^2+184.82^2) | 592.8
vrednost: sqrt(591.43^2+184.82^2) | 619.6
vrednost: 592.8/577.35 | 1.027
vrednost: 2*400/sqrt(3)*sin(75*pi/180) | 446.1
vrednost: 2*sin(75*pi/180)/0.08 | 24.15
vrednost: 24.148*577.35 | 13942
enako: a-2*b+(-a-b) | -3*b
vrednost: 4*(62.5+100+105) | 1070
vrednost: 110/sqrt(3)/20 | 3.18
>>

:::simboli
p | prestava | p = \frac{U_{1L}}{U_{2L}} | – | razmerje medfaznih napetosti
p_{Dy} | prestava vezave Dy | p_{Dy} = \frac{N_1}{\sqrt3\,N_2} | –
p_{Dz} | prestava vezave Dz | p_{Dz} = \frac{2N_1}{3N_2} | –
N_1 | število ovojev na fazo, visoka stran | | –
N_2 | število ovojev na fazo, nizka stran | | –
\Phi_A, \Phi_B, \Phi_C | magnetni pretoki v stebrih | | Wb
U_A, U_B | kazalca faznih napetosti visoke strani | | V
U_a | kazalec fazne napetosti nizke strani | | V
U_{AB}, U_{BC} | kazalca medfaznih napetosti visoke strani | | V
e | osnova naravnega logaritma | | –
j | imaginarna enota | j^2 = -1 | –
U_L | medfazna napetost | | V
U_{1L}, U_{2L} | medfazni napetosti visoke in nizke strani | | V
U_{2L}' | medfazna napetost po preklopu | | V
U_f | fazna napetost | U_f = \frac{U_L}{\sqrt3} | V
U_n | nazivna medfazna napetost | | V
\Delta U | razlika napetosti | | V
I_L | linijski tok | I_L = \frac{S_n}{\sqrt3\,U_L} | A
I_n | nazivni tok | I_n = \frac{S_n}{\sqrt3\,U_n} | A
I_{n1}, I_{n2} | nazivna tokova transformatorjev | | A
I_1, I_2 | tokova prvega in drugega transformatorja | | A
I_k | kratkostični tok | I_k = \frac{I_n}{u_k} | A
I_{iz} | izravnalni tok | | A
Z_k | kratkostična impedanca na fazo | Z_k = u_k\,\frac{U_n^2}{S_n} | \Omega
Z_{k1}, Z_{k2} | kratkostični impedanci obeh transformatorjev | | \Omega
u_k | relativna kratkostična napetost | | – | na ploščici v odstotkih
u_{k1}, u_{k2}, u_{ki}, u_{km} | kratkostične napetosti posameznih transformatorjev | | –
u_{k,min} | najmanjša kratkostična napetost | | –
\delta | relativna razlika napetosti | | –
S_n | nazivna navidezna moč | S_n = \sqrt3\,U_nI_n | VA
S | skupna obremenitev | | VA
S_i | obremenitev $i$-tega transformatorja | | VA
S_{ni}, S_{nm} | nazivne moči posameznih transformatorjev | | VA
S_{max} | največja skupna obremenitev | | VA
i, m | zaporedna številka transformatorja | | –
P | moč grelnikov | P = \frac{U_{2L}^2}{R} | W
R | upornost grelnika ene faze | | \Omega
:::
