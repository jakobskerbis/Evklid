---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Študentka v kemijskem laboratoriju preizkuša difraktometer. V držalo natrese silicijev prah, nastavi bakrovo črto $\mathrm K_{\alpha1}$ z valovno dolžino $154{,}06\,\mathrm{pm}$ in izračuna, kje naj se pojavi prvi vrh. Kocka silicija ima rob $543{,}1\,\mathrm{pm}$. Ploskve kock so torej $543{,}1\,\mathrm{pm}$ narazen in po Braggovem zakonu bi moral biti vrh pri $16{,}3^\circ$.

Tam ni ničesar. Prvi vrh se pojavi šele pri $28{,}4^\circ$.

Naprava dela pravilno, zavaja predstava o ravninah kot zrcalih. Ta pove le, kje vrh *sme* biti. Ali tam res je, odločijo atomi. Predstavo bomo popravili in silicijev posnetek razložili do konca.

## Razlaga

### Kaj zrcala povedo prav

Rentgenska svetloba z valovno dolžino $\lambda$ pada na kristal. Obravnavamo **elastično sipanje**: sipani val ima enako valovno dolžino kot vpadni. Kot $\theta$ merimo *od ravnine*, ne od pravokotnice kot v optiki.

:::risba skica
opis: Dve vodoravni vrsti atomov, razmaknjeni za d. Dva vzporedna žarka padata z leve pod kotom theta proti ravninama in se odbijeta v desno pod enakim kotom. Spodnji žarek ima dodatno pot iz dveh enakih odebeljenih odsekov, pred spodnjim atomom in za njim; vsak je dolg d krat sinus theta.
območje: -2,9; -1,75 .. 2,9; 1,75
enota: 50
črta: -2,8; 0 -> 2,8; 0 | siva
črta: -2,8; -1 -> 2,8; -1 | siva
krog: -2; 0 | 0,1 | siva polno
krog: 0; 0 | 0,1 | siva polno
krog: 2; 0 | 0,1 | siva polno
krog: -2; -1 | 0,1 | siva polno
krog: 0; -1 | 0,1 | siva polno
krog: 2; -1 | 0,1 | siva polno
puščica: -2,6; 1,5 -> 0; 0 | | desno | modra
puščica: 0; 0 -> 2,6; 1,5 | | desno | modra
puščica: -2,6; 0,5 -> 0; -1 | | desno | modra
puščica: 0; -1 -> 2,6; 0,5 | | desno | modra
črta: 0; 0 -> -0,433; -0,75 | siva črtkano
črta: 0; 0 -> 0,433; -0,75 | siva črtkano
črta: -0,433; -0,75 -> 0; -1 -> 0,433; -0,75 | oranžna debelo
črta: -2,45; 0 -> -2,45; -1 | siva črtkano
napis: -2,55; -0,5 | d | levo
črta: 0; 0 -> 0; -1 | siva črtkano
napis: -1,25; 0,25 | θ | sredina
napis: 0; -1,45 | 2 d sin θ | sredina
podnapis: Odebeljeno: dodatna pot spodnjega žarka
:::

**Izrek (Braggov zakon).** Valova, ki se elastično sipljeta na sosednjih ravninah družine z razmikom $d$ in izhajata pod enakim kotom $\theta$, kot vpadeta, sta v fazi natanko tedaj, ko je

$$2d\sin\theta = n\lambda, \qquad n = 1, 2, 3, \dots$$

**Izpeljava.** Spodnji žarek opravi daljšo pot. Pravokotnici z zgornjega atoma na spodnji žarek odrežeta dva odseka z dolžino $d\sin\theta$. Skupna razlika poti je $2d\sin\theta$. Valova sta v fazi natanko tedaj, ko je ta razlika večkratnik valovne dolžine. $\blacksquare$

Ker je $\sin\theta \le 1$, vrha ni, če je $\lambda > 2d$. Detektor meri kot med podaljškom vpadnega in odbitim žarkom, to je $2\theta$.

Od pravega zrcala se kristal loči. Zrcalo odbija pri *vsakem* kotu, kristal le pri nekaterih. Zakon tudi ne pove nič o *jakosti* vrha.

:::premisli
Zakaj rdeče svetlobe z $\lambda = 650\,\mathrm{nm}$, na primer iz laserskega kazalnika, noben razmik med ravninami atomov v siliciju ne more ojačati pod Braggovim kotom?
---
Največji razmik med mrežnimi ravninami je manjši od nanometra. Razlika poti $2d\sin\theta$ je zato kvečjemu približno nanometer, kar je mnogo manj od valovne dolžine. Za difrakcijo mora biti $\lambda \le 2d$, torej kvečjemu reda velikosti razdalje med atomi.
:::

### Popravek: sipajo atomi

Sipajo elektroni, zbrani okrog atomov. Vsak delček prostornine postane izvor šibkega valovanja, mi pa seštejemo vse prispevke. Naj bo $\vec k$ valovni vektor vpadnega, $\vec k'$ sipanega vala. Elastičnost pomeni $\lvert\vec k'\rvert = \lvert\vec k\rvert = \frac{2\pi}{\lambda}$. Dela elektronskega oblaka, oddaljena za $\vec r$, dasta valova s fazno razliko $\Delta\vec k\cdot\vec r$, kjer je $\Delta\vec k = \vec k' - \vec k$. Amplituda daleč od kristala je zato sorazmerna z

$$A(\Delta\vec k) = \int n_e(\vec r)\,\mathrm e^{-\mathrm i\,\Delta\vec k\cdot\vec r}\,\mathrm dV$$

kjer je $n_e$ številska gostota elektronov. Merimo jakost $I \propto \lvert A\rvert^2$. Amplituda je Fourierova transformacija gostote elektronov.

Računamo v **kinematičnem približku**: vsak val se siplje največ enkrat, vpadni val pa v kristalu skoraj ne oslabi. Dober je za majhna zrna, za velike popolne kristale pa ne.

### Recipročna mreža

Gostota $n_e$ se ponovi pri vsakem premiku za mrežni vektor $\vec R$. Prispevki vseh celic se ojačajo, ko je $\mathrm e^{-\mathrm i\,\Delta\vec k\cdot\vec R} = 1$ za *vsak* $\vec R$.

**Definicija.** **Recipročna mreža** je množica vseh vektorjev $\vec G$, za katere je

$$\mathrm e^{\mathrm i\vec G\cdot\vec R} = 1 \quad \text{za vsak mrežni vektor } \vec R$$

**Izrek.** Recipročno mrežo sestavljajo natanko vektorji $\vec G = h\vec b_1 + k\vec b_2 + l\vec b_3$ s celimi $h, k, l$, kjer je

$$\vec b_1 = \frac{2\pi}{V_0}\,\vec a_2\times\vec a_3$$

in ciklično za $\vec b_2$ in $\vec b_3$; $V_0 = \vec a_1\cdot(\vec a_2\times\vec a_3)$.

**Dokaz.** Iz definicije vektorskega produkta sledi $\vec a_i\cdot\vec b_j = 2\pi$ za $i = j$ in $0$ sicer. Vektorji $\vec b_j$ niso v isti ravnini, zato vsak vektor zapišemo kot $\vec G = h\vec b_1 + k\vec b_2 + l\vec b_3$ z realnimi koeficienti. Za $\vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$ je $\vec G\cdot\vec R = 2\pi(hn_1 + kn_2 + ln_3)$. To je večkratnik $2\pi$ za vse cele $n_i$ natanko tedaj, ko so $h, k, l$ cela števila. $\blacksquare$

Za preprosto kubično mrežo je $\vec b_1 = \frac{2\pi}{a}\hat x$ in podobno za drugi dve osi: recipročna mreža je spet kubična. Mreži fcc pripada recipročna bcc in obratno (Naloga 2).

Če običajno celico uporabimo namesto primitivne, s temi formulami dobimo tudi točke, ki recipročni mreži ne pripadajo. Izloči jih strukturni faktor, ki ga bomo srečali kmalu.

**Izrek.** Vektor $\vec G_{hkl}$ je pravokoten na ravnine $(hkl)$. Razmik med sosednjima ravninama družine je

$$d_{hkl} = \frac{2\pi}{\lvert\vec G_{hkl}\rvert}$$

**Dokaz.** Ravnina $(hkl)$, najbližja izhodišču, seka osi pri $\frac{\vec a_1}{h}$, $\frac{\vec a_2}{k}$, $\frac{\vec a_3}{l}$. Za vse tri točke je $\vec G\cdot\vec r = 2\pi$, zato leže v ravnini $\vec G\cdot\vec r = 2\pi$ z normalo $\vec G$. Njena razdalja od izhodišča je $\frac{2\pi}{\lvert\vec G\rvert}$, skozi izhodišče pa gre sosednja ravnina družine, narisane skozi vsa oglišča celic. Če je kateri od indeksov $0$, je ravnina z ustrezno osjo vzporedna in sklep ostane enak. $\blacksquare$

Za razliko od zveze iz prejšnje lekcije velja to v *vsakem* kristalnem sistemu.

### Lauejev pogoj je Braggov zakon

**Izrek.** V kristalu z zelo mnogo celicami se prispevki vseh celic ojačajo natanko tedaj, ko je razlika valovnih vektorjev vektor recipročne mreže (**Lauejev pogoj**):

$$\Delta\vec k = \vec G$$

Pri elastičnem sipanju in $\vec G \ne 0$ je to enakovredno Braggovemu zakonu za ravnine, pravokotne na $\vec G$.

**Dokaz.** Prvi del je definicija recipročne mreže. Za drugi del narišemo enakokraki trikotnik iz $\vec k$, $\vec k'$ in $\vec G$. Kot med $\vec k$ in $\vec k'$ je $2\theta$, zato je $\lvert\vec G\rvert = 2\cdot\frac{2\pi}{\lambda}\sin\theta$. Dolžina $\vec G$ je $n$-kratnik najkrajšega recipročnega vektorja v tej smeri, $\frac{2\pi n}{d}$. Izenačimo in dobimo $2d\sin\theta = n\lambda$. Simetrala kota med $\vec k$ in $\vec k'$ je vzporedna z ravninami, zato je »odbojni« kot enak vpadnemu. Vsi koraki veljajo tudi v obratni smeri. $\blacksquare$

Red $n$ navadno skrijemo v indekse: drugi red na $(111)$ zapišemo kot odboj $222$. Tedaj je vedno $2d_{hkl}\sin\theta = \lambda$.

**Ewaldova krogla** je Lauejev pogoj na sliki. Vektor $\vec k$ narišemo tako, da se konča v izhodišču recipročne mreže, in okrog njegovega začetka kroglo s polmerom $\lvert\vec k\rvert$ (v ravninskem prerezu krožnico). Ojačanje dobimo za vsako točko mreže, ki leži na njej.

:::risba skica
opis: Kvadratna recipročna mreža. Krožnica s središčem S gre skozi izhodišče mreže 0 in še skozi eno mrežno točko G, dve mesti levo in eno navzgor. Vektor k kaže od S do izhodišča, vektor k' od S do točke G, vektor G od izhodišča do točke G. Druge točke niso na krožnici.
območje: -3,4; -1,7 .. 1,5; 1,8
enota: 60
krog: -3; -1 | 0,05 | siva polno
krog: -2; -1 | 0,05 | siva polno
krog: -1; -1 | 0,05 | siva polno
krog: 0; -1 | 0,05 | siva polno
krog: 1; -1 | 0,05 | siva polno
krog: -3; 0 | 0,05 | siva polno
krog: -2; 0 | 0,05 | siva polno
krog: -1; 0 | 0,05 | siva polno
krog: 0; 0 | 0,07 | modra polno
krog: 1; 0 | 0,05 | siva polno
krog: -3; 1 | 0,05 | siva polno
krog: -2; 1 | 0,07 | oranžna polno
krog: -1; 1 | 0,05 | siva polno
krog: 0; 1 | 0,05 | siva polno
krog: 1; 1 | 0,05 | siva polno
krog: -1,1; 0,3 | 1,14 | siva
puščica: -1,1; 0,3 -> 0; 0 | | desno | modra
puščica: -1,1; 0,3 -> -2; 1 | | desno | modra
puščica: 0; 0 -> -2; 1 | | desno | oranžna debelo
napis: -0,45; -0,1 | k | sredina
napis: -1,75; 0,5 | k' | sredina
napis: -0,7; 0,62 | G | sredina
napis: 0,2; -0,2 | 0 | sredina
napis: -1,15; 0,05 | S | sredina
podnapis: Ewaldova krožnica v ravninskem prerezu
:::

Pri naključno izbranem $\vec k$ na krogli navadno ni nobene točke razen izhodišča. Zato moramo nekaj spreminjati:

| metoda | vzorec | spreminjamo |
|---|---|---|
| Lauejeva | monokristal | $\lambda$ |
| vrtilna | monokristal | njegovo smer |
| praškovna | drobna zrna | smer zrn |

Pri Lauejevi metodi kristal miruje, svetloba pa vsebuje zvezen pas valovnih dolžin.

Pri prahu so med zrni zastopane vse smeri. Točka $\vec G$ se zato razleze po površini krogle s polmerom $\lvert\vec G\rvert$. Uklonjeni žarki tvorijo stožce; plašč vsakega oklepa s podaljškom vpadnega žarka kot $2\theta$.

### Strukturni faktor: kateri vrhovi res so

Lauejev pogoj izvira iz mreže. Kaj naredi baza? Integral čez eno celico razdelimo na atome. Atom $j$ leži v $x_j\vec a_1 + y_j\vec a_2 + z_j\vec a_3$.

**Definicija.** **Strukturni faktor** odboja $hkl$ je

$$F_{hkl} = \sum_j f_j\,\mathrm e^{-2\pi\mathrm i(hx_j + ky_j + lz_j)}$$

$f_j$ je **atomski sipalni faktor**, Fourierova transformacija elektronskega oblaka atoma. Pri $\theta = 0$ je enak številu elektronov, z večjim $\frac{\sin\theta}{\lambda}$ praviloma pada. Jakost vrha je sorazmerna z $\lvert F_{hkl}\rvert^2$; nanjo vplivajo še število enakovrednih ravnin, kot in nihanje atomov.

Vsak člen vsote si predstavljaj kot puščico v kompleksni ravnini: dolga je $f_j$, zasukana za $-2\pi(hx_j + ky_j + lz_j)$. Atomi so v fazi, ko kažejo puščice v isto smer.

V skici so modri atomi na točkah mreže fcc, zeleni pa premaknjeni po diagonali kocke: za četrtino pri siliciju, na sredino pri kuhinjski soli. Zgled je odboj $100$, kjer se puščice izničijo. Za vsak kristal najprej napovej, katere črte izginejo, nato seštej puščice. Kristal lahko sestaviš tudi sam: premakni zeleni atom ali spremeni število elektronov.

:::skica puscice-atomov/odboji
opis: Interaktivna skica. Kocka z modrimi atomi na točkah mreže fcc in zelenimi, premaknjenimi po telesni diagonali. Pri vsakem odboju se osem puščic sešteje v strukturni faktor; učenec napove, katere črte praškovnega posnetka izginejo. Pri siliciju izgine 200, pri 111 in 311 ostane polovica največje vrednosti. Pri NaCl z 10 in 18 elektroni ne izgine nobena od črt 111, 200, 220 in 311, lihi dve pa imata le 0,08 največje vrednosti. Pri KCl z dvakrat po 18 elektroni izgineta 111 in 311. Višine so kvadrati strukturnega faktorja, ne izmerjene jakosti.
:::

Pravila za pogoste strukture izpeljemo enako. Vzemimo običajno kocko in en atom na mrežno točko:

- **bcc**, atoma v $(0, 0, 0)$ in $\left(\frac{1}{2}, \frac{1}{2}, \frac{1}{2}\right)$: $F = f\left(1 + (-1)^{h+k+l}\right)$. Ostanejo odboji s *sodo* vsoto $h + k + l$.
- **fcc**: $\frac{F}{f} = 1 + (-1)^{k+l} + (-1)^{h+l} + (-1)^{h+k}$. Ostanejo odboji, pri katerih so indeksi vsi sodi ali vsi lihi. Tedaj je $F = 4f$.
- **diamant** je fcc z dodatnim atomom v $\left(\frac{1}{4}, \frac{1}{4}, \frac{1}{4}\right)$. Vsota za fcc se pomnoži z $1 + \mathrm e^{-\mathrm i\pi(h+k+l)/2}$. Ta je $0$, ko so indeksi sodi in je $\frac{h+k+l}{2}$ liho.

Silicij ima diamantno strukturo. Odboj $100$ odpade, ker indeksi niso iste parnosti: val s ploskev kock izniči val z atomov na pol poti. Odboj $200$ odpade zaradi baze. Prvi, ki ostane, je $111$.

:::risba graf
opis: Silicijev prah v bakrovi svetlobi. Sive črtkane črte so vsi koti do 60 stopinj, ki jih za kocko z robom 543,1 pikometra dovoli Braggov zakon: 16,3; 23,1; 28,4; 33,0; 37,0; 40,7; 47,3; 50,4; 53,3; 56,1 in 58,9 stopinje. Le pri 28,4; 47,3 in 56,1 stoji visoka črta z indeksi 111, 220 in 311.
x: 10 .. 60 | 10 | 2θ (°)
y: 0 .. 1,3 | 1 | shematsko
oznake: ne
oznakax: 10 | 10
oznakax: 20 | 20
oznakax: 30 | 30
oznakax: 40 | 40
oznakax: 50 | 50
oznakax: 60 | 60
črta: 16,31; 0 -> 16,31; 0,35 | siva črtkano
črta: 23,14; 0 -> 23,14; 0,35 | siva črtkano
črta: 32,96; 0 -> 32,96; 0,35 | siva črtkano
črta: 36,98; 0 -> 36,98; 0,35 | siva črtkano
črta: 40,66; 0 -> 40,66; 0,35 | siva črtkano
črta: 50,36; 0 -> 50,36; 0,35 | siva črtkano
črta: 53,30; 0 -> 53,30; 0,35 | siva črtkano
črta: 58,86; 0 -> 58,86; 0,35 | siva črtkano
črta: 28,44; 0 -> 28,44; 1 | modra debelo
črta: 47,30; 0 -> 47,30; 1 | modra debelo
črta: 56,12; 0 -> 56,12; 1 | modra debelo
napis: 28,44; 1,12 | 111 | sredina
napis: 47,30; 1,12 | 220 | sredina
napis: 56,12; 1,12 | 311 | sredina
podnapis: Črtkano dovoli Braggov zakon, polno preživi strukturni faktor; višine niso jakosti
:::

:::premisli
Kristal $\mathrm{KCl}$ ima enako strukturo kot $\mathrm{NaCl}$, iona $\mathrm{K^+}$ in $\mathrm{Cl^-}$ imata oba po $18$ elektronov. Prah posnamemo dvakrat z enako valovno dolžino: z rentgensko svetlobo in s curkom nevtronov. Tudi nevtroni se vedejo kot valovanje, v tem kristalu pa se sipljejo na *jedrih*. Formula za $F_{hkl}$ ostane enaka, le $f_j$ je zdaj amplituda sipanja na jedru in ni povezan s številom elektronov. Pri kloru je približno $2{,}6$-krat tolikšna kot pri kaliju, predznak je enak. Ali se legi vrhov $111$ in $200$ med posnetkoma razlikujeta? V katerem posnetku je $111$ bolj opazen?
---
Legi sta enaki: določata ju mreža in valovna dolžina, ne to, kaj valove siplje. Jakosti nista enaki. Pri lihih indeksih se prispevka obeh vrst atomov odštejeta, pri sodih seštejeta. Za rentgensko svetlobo sta skoraj enaka, zato $111$ skoraj izgine. Za nevtrone ostane $\lvert F_{111}\rvert^2 : \lvert F_{200}\rvert^2 \approx \left(\frac{2{,}6 - 1}{2{,}6 + 1}\right)^2 \approx 0{,}2$, zato je $111$ v nevtronskem posnetku dobro viden.
:::

## Rešeni primeri

Kjer ni zapisano drugače, je $\lambda = 154{,}059\,\mathrm{pm}$ (bakrova črta $\mathrm K_{\alpha1}$).

### Primer 1 (lažji): preizkus difraktometra s silicijem

Silicij ima $a = 543{,}102\,\mathrm{pm}$. Kje so prvi trije vrhovi in kolikšen je razmik $d_{220}$?

**Podatki:** $a = 543{,}102\,\mathrm{pm}$, $\lambda = 154{,}059\,\mathrm{pm}$, odboji $111$, $220$, $311$
**Iščemo:** $d_{hkl}$ in $2\theta$

:::formula
$d_{hkl} = \dfrac{a}{\sqrt{h^2 + k^2 + l^2}}$, $\quad \sin\theta = \dfrac{\lambda}{2d_{hkl}}$
:::

**Rešitev:**

1. Vsote kvadratov indeksov so $3$, $8$ in $11$. Razmiki so
   $$d_{111} = \frac{543{,}102}{\sqrt3} \approx 313{,}56$$
   $$d_{220} = \frac{543{,}102}{\sqrt8} \approx 192{,}02$$
   $$d_{311} = \frac{543{,}102}{\sqrt{11}} \approx 163{,}75$$
   vse v $\mathrm{pm}$.
2. $\sin\theta_{111} = \dfrac{154{,}059}{2 \cdot 313{,}56} \approx 0{,}24566$, zato $\theta \approx 14{,}22^\circ$ in $2\theta \approx 28{,}44^\circ$.
3. Enako dobimo $\sin\theta_{220} \approx 0{,}40116$ in $\sin\theta_{311} \approx 0{,}47041$.
4. Odgovor: vrhovi so pri $28{,}44^\circ$; $47{,}30^\circ$ in $56{,}12^\circ$, razmik $d_{220}$ je $192{,}0\,\mathrm{pm}$.

### Primer 2: neznan kovinski prah

Kemičarka dobi prah kovine s kubično mrežo in enim atomom na mrežno točko. Prvi štirje vrhovi so pri $2\theta = 43{,}3^\circ$; $50{,}4^\circ$; $74{,}1^\circ$ in $89{,}9^\circ$ (izmišljena meritev). Določi mrežo in rob kocke.

**Podatki:** štirje koti, $\lambda = 154{,}059\,\mathrm{pm}$
**Iščemo:** vrsta mreže, $a$

:::formula
$\sin^2\theta = \dfrac{\lambda^2}{4a^2}\left(h^2 + k^2 + l^2\right)$
:::

**Rešitev:**

1. Uporabimo $\theta$, ne $2\theta$. Vrednosti $\sin^2\theta$ so po vrsti $0{,}1361$; $0{,}1813$; $0{,}3630$; $0{,}4991$.
2. Količniki s prvo so $1$; $1{,}332$; $2{,}667$; $3{,}667$. To je $3 : 4 : 8 : 11$.
3. Vsote kvadratov $3, 4, 8, 11$ pripadajo odbojem $111$, $200$, $220$, $311$. Indeksi so iste parnosti: mreža je fcc. Diamantna struktura odpade, ker odboja $200$ nima.
4. Rob računamo iz zadnjega vrha, kjer napaka kota najmanj škodi:
   $$a = \frac{154{,}059 \cdot \sqrt{11}}{2 \cdot 0{,}7065} \approx 361{,}6$$
5. Odgovor: mreža je fcc, $a \approx 361{,}6\,\mathrm{pm}$. To se ujema z bakrom ($361{,}5\,\mathrm{pm}$).

### Primer 3 (izpitna raven): kuhinjska sol

$\mathrm{NaCl}$ ima mrežo fcc z $\mathrm{Na^+}$ v $(0, 0, 0)$ in $\mathrm{Cl^-}$ v $\left(\frac{1}{2}, 0, 0\right)$, $a = 564{,}0\,\mathrm{pm}$. (a) Izpelji $F_{hkl}$. (b) Kje so prvi trije vrhovi? (c) Oceni razmerje $\lvert F_{111}\rvert^2 : \lvert F_{200}\rvert^2$ tako, da sipalna faktorja nadomestiš s številom elektronov.

**Podatki:** $f_+ \approx 10$, $f_- \approx 18$, $a = 564{,}0\,\mathrm{pm}$
**Iščemo:** $F_{hkl}$, koti, razmerje

:::formula
$F_{hkl} = \sum_j f_j\,\mathrm e^{-2\pi\mathrm i(hx_j + ky_j + lz_j)}$
:::

**Rešitev:**

1. (a) Štirje ioni $\mathrm{Na^+}$ dajo vsoto za fcc. Kloridni ioni so vsi premaknjeni za $\frac{1}{2}\vec a_1$, kar doda faktor $\mathrm e^{-\mathrm i\pi h} = (-1)^h$.
2. Če indeksi niso iste parnosti, je $F = 0$. Pri vseh sodih je $F = 4(f_+ + f_-)$, pri vseh lihih $F = 4(f_+ - f_-)$.
3. (b) Dovoljeni so $111$, $200$, $220$. Za $111$ je $\sin\theta = \dfrac{154{,}059 \cdot \sqrt3}{2 \cdot 564{,}0} \approx 0{,}2366$. Pri drugih dveh $\sqrt3$ nadomestita $\sqrt4$ in $\sqrt8$: $0{,}2732$ in $0{,}3863$. Koti $2\theta$ so $27{,}4^\circ$; $31{,}7^\circ$; $45{,}4^\circ$.
4. (c) $\dfrac{\lvert F_{111}\rvert^2}{\lvert F_{200}\rvert^2} \approx \left(\dfrac{18 - 10}{18 + 10}\right)^2 \approx 0{,}082$.
5. Odgovor: odboj $111$ je mnogo šibkejši. Razmerje je le ocena: sipalna faktorja s kotom padata, vsak po svoje, in v izmerjeni jakosti so še drugi faktorji.

### Primer 4 – zdaj ti: zakaj se vrhovi cepijo

Bakrova cev ob $\mathrm K_{\alpha1}$ oddaja še $\mathrm K_{\alpha2}$ z valovno dolžino $154{,}443\,\mathrm{pm}$. Za koliko se v siliciju razmakneta vrhova obeh črt pri odboju $111$ in za koliko pri $533$ ($\theta = 68{,}44^\circ$)?

**Podatki:** $\lambda_1 = 154{,}059\,\mathrm{pm}$, $\lambda_2 = 154{,}443\,\mathrm{pm}$, $\theta_{111} = 14{,}22^\circ$
**Iščemo:** $\Delta(2\theta)$

:::formula
$\Delta(2\theta) = 2\tan\theta\,\dfrac{\Delta\lambda}{\lambda}$ (v radianih)
:::

**Rešitev:**

1. Braggov zakon pri stalnem $d$ diferenciramo: $2d\cos\theta\,\Delta\theta = \Delta\lambda$. Delimo z $2d\sin\theta = \lambda$ in dobimo zgornjo formulo.
2. $\dfrac{\Delta\lambda}{\lambda} = \dfrac{0{,}384}{154{,}059} \approx 0{,}00249$.
3. Naprej sam: izračunaj razmika v stopinjah in povej, kje bosta vrhova ločena, če so široki $0{,}1^\circ$.

:::premisli
Bakrovi črti $\mathrm K_{\alpha1}$ in $\mathrm K_{\alpha2}$ imata relativno razliko valovnih dolžin $0{,}00249$. Kolikšen je razmik njunih vrhov pri $\theta = 14{,}22^\circ$ in kolikšen pri $\theta = 68{,}44^\circ$? Kje ju ločimo, če so vrhovi široki $0{,}1^\circ$?
---
Pri $14{,}22^\circ$: $2 \cdot 0{,}2534 \cdot 0{,}00249 \approx 0{,}00126\,\mathrm{rad} \approx 0{,}07^\circ$, vrhova se zlijeta. Pri $68{,}44^\circ$: $2 \cdot 2{,}531 \cdot 0{,}00249 \approx 0{,}0126\,\mathrm{rad} \approx 0{,}72^\circ$, vrhova sta jasno ločena. Ker $\tan\theta$ raste, so visoki koti tudi najboljši za natančno merjenje razmikov.
:::

## Pogoste napake

- **V Braggov zakon vstaviš $2\theta$.** Os na posnetku kaže kot med podaljškom vpadnega in uklonjenim žarkom. Najprej ga razpolovi.
- **»Izpolnjen Braggov pogoj pomeni vrh.«** Pogoj je potreben, ne zadosten. Pri silicijevem odboju $100$ je izpolnjen, a je $F = 0$.
- **Kot od pravokotnice.** V optiki je navada taka, pri Braggu se $\theta$ meri od ravnine. Zamenjava da $\cos\theta$ namesto $\sin\theta$.
- **»Diamantna struktura je fcc, torej ima odboje fcc.«** Mreža določi, kje je odboj lahko, baza ga lahko še izbriše: $200$ in $222$ v tem modelu manjkata.
- **»Recipročna mreža je nekje v kristalu.«** Njene točke so valovni vektorji z enoto $\mathrm{m^{-1}}$. Če se kristal raztegne, se recipročna mreža *skrči*.

## Povzetek

- **Braggov zakon** pove, kje vrh lahko je; $\theta$ merimo od ravnine:

$$2d\sin\theta = n\lambda$$

- **Recipročna mreža** so vektorji z $\mathrm e^{\mathrm i\vec G\cdot\vec R} = 1$:

$$\vec b_1 = \frac{2\pi}{V_0}\,\vec a_2\times\vec a_3$$

- **Smer in razmik:** $\vec G_{hkl}$ je pravokoten na $(hkl)$ in

$$d_{hkl} = \frac{2\pi}{\lvert\vec G_{hkl}\rvert}$$

- **Lauejev pogoj** $\Delta\vec k = \vec G$ je pri elastičnem sipanju enakovreden Braggovemu zakonu; na sliki ga pokaže Ewaldova krogla.
- **Strukturni faktor** pove, ali vrh res je:

$$F_{hkl} = \sum_j f_j\,\mathrm e^{-2\pi\mathrm i(hx_j + ky_j + lz_j)}$$

Če je na vsakem mestu enak atom, so dovoljeni odboji:

| struktura | dovoljeni odboji |
|---|---|
| bcc | $h + k + l$ sodo |
| fcc | vsi sodi ali vsi lihi |
| diamant | vsi lihi ali vsi sodi z vsoto $4m$ |

## Za izpit

Znati moraš povedati:

- Braggov zakon s pogoji in izpeljavo;
- definicijo recipročne mreže, formule za $\vec b_i$ in dokaz, da to res je recipročna mreža;
- dokaz, da je $\vec G_{hkl}$ pravokoten na $(hkl)$ in $d_{hkl} = 2\pi/\lvert\vec G_{hkl}\rvert$;
- enakovrednost Lauejevega in Braggovega pogoja, Ewaldovo konstrukcijo;
- izpeljavo izbirnih pravil za bcc, fcc in diamant;
- kaj spreminjamo pri Lauejevi, vrtilni in praškovni metodi.

### Naloga 1

Prah elementa s kubično mrežo in enim atomom na mrežno točko ima gostoto $7{,}86\,\mathrm{g/cm^3}$. Z bakrovo svetlobo ($154{,}06\,\mathrm{pm}$) vidimo natanko šest vrhov: $44{,}7^\circ$; $65{,}0^\circ$; $82{,}3^\circ$; $98{,}9^\circ$; $116{,}3^\circ$ in $137{,}2^\circ$ (izmišljena meritev). (a) Kateri mreži prideta v poštev? (b) Izračunaj rob za vsako. (c) Z gostoto odloči, katera je prava. (d) Kako bi odločil brez gostote, z molibdenovo svetlobo ($70{,}93\,\mathrm{pm}$)?

**Rešitev:**

1. (a) Količniki $\sin^2\theta$ s prvim so $1$; $2{,}00$; $2{,}99$; $3{,}99$; $4{,}99$; $5{,}99$. Zaporedje $1 : 2 : 3 : 4 : 5 : 6$ dasta preprosta kubična mreža (vsote kvadratov $1$ do $6$) in bcc (sode vsote $2$ do $12$).
2. (b) Zadnji vrh ima $\sin68{,}6^\circ \approx 0{,}9311$. Za preprosto kubično: $a = \dfrac{154{,}06 \cdot \sqrt6}{2 \cdot 0{,}9311} \approx 202{,}6$ (v $\mathrm{pm}$).
3. Za bcc: $a = \dfrac{154{,}06 \cdot \sqrt{12}}{2 \cdot 0{,}9311} \approx 286{,}6$ (v $\mathrm{pm}$).
4. (c) Molska masa je $M = \dfrac{\varrho a^3N_A}{Z}$, kjer je $Z$ število atomov v kocki. Preprosta kubična ($Z = 1$) da $39{,}4\,\mathrm{g/mol}$, bcc ($Z = 2$) pa $55{,}7\,\mathrm{g/mol}$.
5. Druga vrednost se ujema z železom ($55{,}85\,\mathrm{g/mol}$). Blizu $39{,}4$ so kalij z gostoto le $0{,}86\,\mathrm{g/cm^3}$, kalcij z $1{,}55\,\mathrm{g/cm^3}$ in argon, ki je pri sobnih pogojih plin. Mreža je bcc.
6. (d) Sedma vrstica loči mreži: vsote $7$ ni mogoče zapisati s tremi kvadrati, vsota $14$ pa je odboj $321$. Pri bakrovi svetlobi bi moral biti $\sin\theta = \dfrac{154{,}06 \cdot \sqrt{14}}{2 \cdot 286{,}6} \approx 1{,}006$, kar ni mogoče. Z molibdenovo je $\sin\theta \approx 0{,}463$ in vrh pri $2\theta \approx 55{,}2^\circ$.
7. Odgovor: bcc z $a \approx 286{,}6\,\mathrm{pm}$, železo.

### Naloga 2

(a) Pokaži, da je recipročna mreža k fcc z robom $a$ telesno centrirana, in določi rob njene kocke. (b) Kolikšna je prostornina primitivne celice recipročne mreže, izražena z $V_0$? (c) Za baker ($a = 361{,}5\,\mathrm{pm}$) izračunaj najkrajši $\vec G$ in največjo valovno dolžino, pri kateri je difrakcija še mogoča.

**Rešitev:**

1. (a) Vzemimo $\vec a_1 = \frac{a}{2}(0, 1, 1)$, $\vec a_2 = \frac{a}{2}(1, 0, 1)$, $\vec a_3 = \frac{a}{2}(1, 1, 0)$, $V_0 = \frac{a^3}{4}$.
2. $\vec a_2\times\vec a_3 = \frac{a^2}{4}(-1, 1, 1)$, zato je $\vec b_1 = \frac{2\pi}{a}(-1, 1, 1)$. Ciklično $\vec b_2 = \frac{2\pi}{a}(1, -1, 1)$ in $\vec b_3 = \frac{2\pi}{a}(1, 1, -1)$.
3. To so vektorji od oglišča do središč kock z robom $\frac{4\pi}{a}$, torej primitivni vektorji mreže bcc. $\blacksquare$
4. (b) Recipročna kocka ima dve točki, zato na eno pride $\frac{1}{2}\left(\frac{4\pi}{a}\right)^3 = \frac{32\pi^3}{a^3}$. Z $V_0 = \frac{a^3}{4}$ je to $\frac{(2\pi)^3}{V_0}$.
5. (c) $\lvert\vec b_1\rvert = \dfrac{2\pi\sqrt3}{0{,}3615} \approx 30{,}10$ (v $\mathrm{nm^{-1}}$).
6. Ewaldova krogla mora doseči točko $\vec G$, zato je $2\lvert\vec k\rvert \ge \lvert\vec G\rvert$ in $\lambda \le \dfrac{4\pi}{30{,}10} \approx 0{,}417$ (v $\mathrm{nm}$).
7. Odgovor: najkrajši $\vec G$ meri $30{,}1\,\mathrm{nm^{-1}}$ in pripada ravninam $(111)$; nad $417\,\mathrm{pm}$ difrakcije ni.

### Naloga 3

a) Izpelji, kako široka je interferenčna črta zrna z $N$ vzporednimi ravninami. b) Silicijev vrh $111$ pri $2\theta = 28{,}44^\circ$ je po odštetem vplivu naprave na polovici višine širok $0{,}50^\circ$ (izmišljena meritev). Oceni velikost zrn. c) Utemelji, ali drži: »Čim več ravnin sodeluje, tem širši je vrh.«

**Rešitev:**

1. a) Fazna razlika sosednjih ravnin je $\varphi = \frac{4\pi d\sin\theta}{\lambda}$. Vsota geometrijske vrste z $N$ členi da jakost, sorazmerno z
   $$\frac{\sin^2(N\varphi/2)}{\sin^2(\varphi/2)}$$
2. Vrh je pri $\varphi = 2\pi n$, prva ničla pa pri $\varphi = 2\pi n + \frac{2\pi}{N}$. Iz $\Delta\varphi = \frac{4\pi d\cos\theta}{\lambda}\,\Delta\theta$ sledi $\Delta\theta = \frac{\lambda}{2Nd\cos\theta}$.
3. Širina vrha, merjena z $2\theta$, je približno $\beta = 2\Delta\theta$. Z debelino zrna $L = Nd$ je
   $$\beta \approx \frac{\lambda}{L\cos\theta}$$
   To je razdalja od vrha do prve ničle. Širina na polovici višine je pri velikem $N$ $0{,}89$-krat tolikšna; z oblikami zrn se ta faktor nekoliko spreminja. Za oceno vzamemo $1$.
4. b) $\beta = 0{,}50^\circ \approx 0{,}00873\,\mathrm{rad}$, $\cos14{,}22^\circ \approx 0{,}9694$. Zato $L \approx \dfrac{0{,}15406}{0{,}00873 \cdot 0{,}9694} \approx 18{,}2$ (v $\mathrm{nm}$), to je $58$ ravnin $(111)$.
5. c) Ne drži. Širina je obratno sorazmerna z $N$: več ravnin da ožji in višji vrh. Vrednost $18\,\mathrm{nm}$ je ocena: s faktorjem $0{,}89$ bi dobili $16\,\mathrm{nm}$, vrh pa širijo tudi neenakomerne napetosti v zrnih.

## Drugače: Uporaba v stroki

**Monokromator.** Kristal, postavljen pod izbranim kotom, iz svetlobe rentgenske cevi izloči ozek pas okrog izbrane valovne dolžine $\lambda$. Pod istim kotom lahko pridejo skozi še višji redi, $\frac{\lambda}{2}$, $\frac{\lambda}{3}$ in tako dalje.

**Usmerjanje kristalov.** Z Lauejevo metodo določijo, kako je monokristal obrnjen. Lega peg pove smeri ravnin; valovna dolžina posamezne pege ni znana, zato mrežnega parametra iz kotov ne dobijo.

**Zgradba velikih molekul.** S kristali beljakovin, na primer lizocima iz jajčnega beljaka, posnamejo vzorec peg in iz njega sklepajo o zgradbi molekule. Tudi pri odkritju dvojne vijačnice DNA leta 1953 so bili odločilni rentgenski posnetki iz raziskav Rosalind Franklin. Ker detektor izmeri $\lvert F\rvert^2$ in ne faze, gostote elektronov ni mogoče izračunati neposredno. To je **fazni problem**.

## Drugače: Korak za korakom s številkami

Zakaj je vrh tako oster? Vzemimo $N$ ravnin. Val z vsake naslednje ravnine naj bo zakasnjen za $1 + \varepsilon$ valovne dolžine. Pri $\varepsilon = 0$ so vsi v fazi in vsota amplitud je $N$.

1. Naj bo napaka majhna, $\varepsilon = 0{,}001$. Pri $10$ ravninah zadnja zaostane za stotinko nihaja. Vsota je $10{,}0$, kot da napake ni.
2. Pri $100$ ravninah se zamik nabere na desetino nihaja. Vsota je $98{,}4$ od $100$.
3. Pri $1000$ ravninah se nabere na cel nihaj. Prva ravnina je v nasprotni fazi s petsto prvo, druga s petsto drugo in tako dalje. Vsota je $0$.

| $\varepsilon$ | $10$ ravnin | $1000$ ravnin |
|---|---|---|
| $0$ | $10$ | $1000$ |
| $0{,}001$ | $10{,}0$ | $0$ |
| $0{,}01$ | $9{,}8$ | $0$ |
| $0{,}1$ | $0$ | $0$ |

Enako seštevanje razloži manjkajoči odboj $200$ v siliciju. Osem atomov v kocki ima višine $0$, $\frac{1}{2}$, $\frac{1}{4}$ in $\frac{3}{4}$ roba, na vsaki dva. Pri drugem redu na ploskvah kock so zamiki $0$, $1$, $\frac{1}{2}$ in $1\frac{1}{2}$ nihaja: štirje atomi so v fazi, štirje v nasprotni. Vsota je nič.

## Preveri se

? Kovina ima mrežo fcc z enim atomom na mrežno točko. Kateri od naštetih odbojev v njenem posnetku *manjka*?
- $111$
~ Vsi indeksi so lihi, zato se valovi vseh štirih atomov v kocki seštejejo.
- $200$
~ Vsi indeksi so sodi (0 je sodo število). Manjkal bi v diamantni strukturi, ki ima v bazi dva atoma.
+ $210$
- $311$
~ Vsi indeksi so lihi, odboj je dovoljen.
> V $210$ so sodi in lihi indeksi pomešani: $F = f(1 - 1 + 1 - 1) = 0$.

? Difraktometer s svetlobo $\lambda = 154{,}06\,\mathrm{pm}$ pokaže vrh prvega reda pri $2\theta = 38{,}0^\circ$ (izmišljena meritev). Kolikšen je razmik ravnin v $\mathrm{pm}$?
= 236,6 | 0,5
~ 125,1 | V sinus si vstavil ves izmerjeni kot. Na osi je 2θ, torej je θ = 19,0°.
~ 473,2 | Pozabil si faktor 2: dodatna pot nastane pred ravnino in za njo.
~ 81,5 | Uporabil si kosinus. Kot θ merimo od ravnine, ne od pravokotnice.
> $d = \frac{154{,}06}{2\sin19{,}0^\circ} \approx 236{,}6\,\mathrm{pm}$.

? Graf kaže tri vrhove istega kovinskega prahu pred spremembo (polna črta) in po njej (črtkana). Naprava in svetloba sta enaki, premik je zaradi preglednosti pretiran. Kaj je najverjetnejši vzrok?
:::risba graf
opis: Dva posnetka z enakima zaporedjema treh vrhov. Polna črta ima vrhove pri 43,3; 50,4 in 74,1 stopinje, črtkana pri 42,9; 49,9 in 73,3 stopinje. Vsi črtkani vrhovi so pri manjših kotih, največji je premik pri zadnjem.
x: 40 .. 78 | 5 | 2θ (°)
y: 0 .. 1,2 | 0,5 | jakost (poljubna enota)
f: exp(-((x-43,32)/0,35)^2)+0,5*exp(-((x-50,45)/0,35)^2)+0,3*exp(-((x-74,13)/0,35)^2) | modra debelo | 40 .. 78
f: exp(-((x-42,87)/0,35)^2)+0,5*exp(-((x-49,92)/0,35)^2)+0,3*exp(-((x-73,27)/0,35)^2) | oranžna črtkano | 40 .. 78
podnapis: Polno pred spremembo, črtkano po njej
:::
- Zrna v prahu so se zdrobila na manjše kose.
~ Manjša zrna vrhove razširijo, njihove lege pa ne premaknejo.
- Mreža je iz fcc prešla v bcc.
~ Druga mreža ima drugo zaporedje vrhov. Tu je enako, le premaknjeno.
+ Prah se je segrel in kristali so se raztegnili.
- Prah so stisnili z velikim tlakom.
~ Manjši razmik ravnin pomeni večji sinus: vrhovi bi se premaknili k večjim kotom.
> Večji $d$ pomeni manjši $\sin\theta$. Premik raste s kotom, ker je $\Delta\theta = -\tan\theta\,\frac{\Delta d}{d}$.

? Študent je prah z enim atomom na mrežno točko obdelal takole. V katerem koraku je napaka?
- Korak 1: »Vrednosti $\sin^2\theta$ so v razmerju $3 : 4 : 8 : 11$.«
~ Za to razmerje je treba uporabiti θ, in to je naredil.
- Korak 2: »To so vsote kvadratov odbojev $111$, $200$, $220$ in $311$, mreža je fcc.«
~ Drži: indeksi so vsi lihi ali vsi sodi.
- Korak 3: »Prvi vrh ima $h^2 + k^2 + l^2 = 3$.«
~ Drži: $1 + 1 + 1 = 3$.
+ Korak 4: »Zato je $a = \frac{\lambda\sqrt3}{\sin\theta_{111}}$.«
> Iz $\lambda = 2d\sin\theta$ in $d = \frac{a}{\sqrt3}$ sledi $a = \frac{\lambda\sqrt3}{2\sin\theta_{111}}$. Njegov rob je dvakrat prevelik.

? Razvrsti korake, s katerimi iz praškovnega posnetka določiš rob kubične celice.
1. Odčitaj lege vrhov in jih razpolovi, da dobiš $\theta$.
2. Izračunaj $\sin^2\theta$ in količnike s prvo vrednostjo.
3. Količnikom poišči cela števila $h^2 + k^2 + l^2$ in določi mrežo.
4. Vsakemu vrhu pripiši indekse.
5. Iz vrha pri velikem kotu izračunaj $a$.
> Rob lahko izračunaš šele, ko veš, kateri indeksi pripadajo vrhu.

:::simboli
\lambda, \lambda_1, \lambda_2 | valovna dolžina rentgenske svetlobe | | m
\theta | Braggov kot, merjen od ravnine | \sin\theta = \frac{\lambda}{2d} | – | detektor meri $2\theta$
d, d_{hkl} | razmik sosednjih ravnin družine | d_{hkl} = \frac{2\pi}{\lvert\vec G_{hkl}\rvert} | m
d_{111}, d_{220}, d_{311} | razmiki posameznih družin | d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}} | m | v kubičnem kristalu
n | red odboja | | –
\vec k | valovni vektor vpadnega vala ($\vec k'$ sipanega) | \lvert\vec k\rvert = \frac{2\pi}{\lambda} | m^{-1}
A | amplituda sipanega vala | | | v poljubnih enotah
n_e | številska gostota elektronov | | m^{-3}
\vec r | lega v kristalu | | m
V | prostornina | | m^3
\vec R | mrežni vektor | \vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3 | m
\vec G, \vec G_{hkl} | vektor recipročne mreže | \vec G = h\vec b_1 + k\vec b_2 + l\vec b_3 | m^{-1}
\vec a_1, \vec a_2, \vec a_3 | osnovni vektorji mreže | | m
\vec b_1, \vec b_2, \vec b_3 | osnovni vektorji recipročne mreže | \vec b_1 = \frac{2\pi}{V_0}\,\vec a_2\times\vec a_3 | m^{-1}
V_0 | prostornina primitivne celice | V_0 = \vec a_1\cdot(\vec a_2\times\vec a_3) | m^3
h, k, l | Millerjevi indeksi odboja | | –
F_{hkl}, F_{111}, F_{200} | strukturni faktor | F_{hkl} = \sum_j f_j\,\mathrm e^{-2\pi\mathrm i(hx_j + ky_j + lz_j)} | –
f_j, f_+, f_- | atomski (ionski) sipalni faktor | | – | pri $\theta = 0$ število elektronov
x_j, y_j, z_j | lega atoma v enotah robov celice | | –
j | zaporedna številka atoma v bazi | | –
a | rob kubične celice | | m
n_1, n_2, n_3 | cela števila | | –
e | osnova naravnih logaritmov | | –
i | imaginarna enota | | – | $\mathrm i^2 = -1$
\Delta\lambda | razlika valovnih dolžin | \Delta\lambda = \lambda_2 - \lambda_1 | m
\Delta\theta | razlika Braggovih kotov | \Delta\theta = \tan\theta\,\frac{\Delta\lambda}{\lambda} | rad
\varphi | fazna razlika sosednjih ravnin | \varphi = \frac{4\pi d\sin\theta}{\lambda} | rad
N | število ravnin v zrnu | | –
\beta | širina vrha v $2\theta$ | \beta \approx \frac{\lambda}{L\cos\theta} | rad
L | debelina zrna | L = Nd | m
\varepsilon | napaka zakasnitve v valovnih dolžinah | | –
M | molska masa | M = \frac{\varrho a^3N_A}{Z} | kg/mol
\varrho | gostota | | kg/m^3
Z | število atomov v kocki | | –
N_A | Avogadrova konstanta | | mol^{-1}
:::

<<RACUN
vrednost: 2*asin(154.059/(2*543.102))*180/pi | 16.308
vrednost: 543.102/sqrt(3) | 313.56
vrednost: 543.102/sqrt(8) | 192.0156
vrednost: 543.102/sqrt(11) | 163.751
vrednost: 2*asin(154.059*sqrt(3)/(2*543.102))*180/pi | 28.442
vrednost: 2*asin(154.059*sqrt(8)/(2*543.102))*180/pi | 47.302
vrednost: 2*asin(154.059*sqrt(11)/(2*543.102))*180/pi | 56.121
vrednost: 2*asin(154.059*sqrt(2)/(2*543.102))*180/pi | 23.14
vrednost: 2*asin(154.059*2/(2*543.102))*180/pi | 32.96
vrednost: 2*asin(154.059*sqrt(5)/(2*543.102))*180/pi | 36.98
vrednost: 2*asin(154.059*sqrt(6)/(2*543.102))*180/pi | 40.66
vrednost: 2*asin(154.059*3/(2*543.102))*180/pi | 50.36
vrednost: 2*asin(154.059*sqrt(10)/(2*543.102))*180/pi | 53.30
vrednost: 2*asin(154.059*sqrt(12)/(2*543.102))*180/pi | 58.86
vrednost: sin(21.65*pi/180)^2 | 0.13611
vrednost: sin(25.2*pi/180)^2 | 0.18129
vrednost: sin(37.05*pi/180)^2 | 0.36302
vrednost: sin(44.95*pi/180)^2 | 0.49913
vrednost: 0.49913/0.13611 | 3.667
vrednost: 154.059*sqrt(11)/(2*0.7065) | 361.61
vrednost: 2*asin(154.059*sqrt(3)/(2*564.0))*180/pi | 27.367
vrednost: 2*asin(154.059*sqrt(4)/(2*564.0))*180/pi | 31.704
vrednost: 2*asin(154.059*sqrt(8)/(2*564.0))*180/pi | 45.449
vrednost: (8/28)^2 | 0.0816
vrednost: ((2.6-1)/(2.6+1))^2 | 0.1975
vrednost: asin(154.059*sqrt(43)/(2*543.102))*180/pi | 68.444
vrednost: 2*tan(14.22*pi/180)*0.00249*180/pi | 0.0723
vrednost: 2*tan(68.44*pi/180)*0.00249*180/pi | 0.7222
vrednost: sin(68.6*pi/180)^2/sin(22.35*pi/180)^2 | 5.995
vrednost: 154.06*sqrt(6)/(2*sin(68.6*pi/180)) | 202.656
vrednost: 154.06*sqrt(12)/(2*sin(68.6*pi/180)) | 286.599
vrednost: 7.86*2.86599^3*0.602214/2 | 55.714
vrednost: 7.86*2.02656^3*0.602214 | 39.396
vrednost: 154.06*sqrt(14)/(2*286.6) | 1.00565
vrednost: 2*asin(70.93*sqrt(14)/(2*286.6))*180/pi | 55.163
enako: (4*pi/a)^3/2 | (2*pi)^3/(a^3/4)
vrednost: 2*pi*sqrt(3)/0.3615 | 30.105
vrednost: 4*pi/30.105 | 0.41742
vrednost: 0.15406/(0.5*pi/180*cos(14.22*pi/180)) | 18.212
vrednost: 18.21/0.31356 | 58.07
vrednost: 0.886*18.21 | 16.13
vrednost: 2*asin(154.059*sqrt(13)/(2*543.102))*180/pi | 61.51
vrednost: sin(100*pi*0.001)/sin(pi*0.001) | 98.3633
vrednost: sin(10*pi*0.01)/sin(pi*0.01) | 9.838
vrednost: 154.06/(2*sin(19*pi/180)) | 236.60
vrednost: 154.06/(2*sin(38*pi/180)) | 125.12
vrednost: 154.06/(2*cos(19*pi/180)) | 81.469
odvod: 2*d*sin(t) | t | 2*d*cos(t)
>>
