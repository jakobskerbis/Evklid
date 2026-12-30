---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Wilhelm Weber in Rudolf Kohlrausch sta leta 1856 poročala o poskusu, v katerem sta razelektrila kondenzator skozi tuljavo ob magnetnici. Naboj sta določila dvakrat: iz električne sile in iz odklona magnetnice. Iz razmerja obeh meritev sledi število z enoto hitrosti, približno $3{,}11 \cdot 10^8\,\mathrm{m/s}$. Hitrost svetlobe, ki jo je leta 1849 z zobatim kolesom izmeril Fizeau, je bila približno $3{,}1 \cdot 10^8\,\mathrm{m/s}$.

Kako lahko kondenzator in magnetnica povesta, kako hitro potuje svetloba? V njunem poskusu ni bilo ne žarka ne zrcala.

Odgovor je našel Maxwell, ko je Amperov zakon dopolnil z enim samim členom. Brez njega zakon ni v skladu z ohranitvijo naboja, z njim pa enačbe napovejo valove. Z njimi danes merimo debelino ledenikov, s satelitov pa višino morja in vlago v zraku.

## Razlaga

### Ista zanka, dva odgovora

Vodnik s tokom $I$ polni ploščni kondenzator. Okoli vodnika si mislimo krožno zanko in računamo $\oint\vec B\cdot\mathrm d\vec l$. Na zanko lahko napnemo ploski krog, ki ga vodnik prebode, ali pa vrečo, ki gre med ploščama.

:::risba skica
opis: Prerez kondenzatorja z navpičnima ploščama. Od leve priteka tok po vodniku do leve plošče, od desne plošče odteka. Okoli levega vodnika je zanka, narisana kot ozka elipsa. Ploskev 1 je krog v zanki, ki ga vodnik prebode. Ploskev 2 je vreča z istim robom, ki objame levo ploščo in gre skozi režo, kjer tok ne teče, puščice pa kažejo električno polje od leve plošče proti desni.
območje: -3,3; -1,9 .. 3,3; 2,1
enota: 46
črta: -3,2; 0 -> -0,6; 0 | modra debelo
črta: 0,6; 0 -> 3,2; 0 | modra debelo
puščica: -3,1; 0,25 -> -2,5; 0,25 | I | nad | modra
puščica: 1,6; 0,25 -> 2,2; 0,25 | I | nad | modra
črta: -0,6; -1,1 -> -0,6; 1,1 | debelo
črta: 0,6; -1,1 -> 0,6; 1,1 | debelo
puščica: -0,55; 0,7 -> 0,5; 0,7 |  | nad | zelena
puščica: -0,55; 0 -> 0,5; 0 |  | nad | zelena
puščica: -0,55; -0,7 -> 0,5; -0,7 |  | nad | zelena
napis: 0,3; 0,33 | E | sredina | zelena
črta: -1,9; 0,8 -> -1,83; 0,69 -> -1,77; 0,4 -> -1,75; 0 -> -1,77; -0,4 -> -1,83; -0,69 -> -1,9; -0,8 -> -1,97; -0,69 -> -2,03; -0,4 -> -2,05; 0 -> -2,03; 0,4 -> -1,97; 0,69 -> -1,9; 0,8 | oranžna debelo
črta: -1,9; 0,8 -> -1,5; 1,1 -> -0,9; 1,35 -> -0,4; 1,35 -> -0,1; 1,1 -> 0; 0,6 -> 0; -0,6 -> -0,1; -1,1 -> -0,4; -1,35 -> -0,9; -1,35 -> -1,5; -1,1 -> -1,9; -0,8 | oranžna črtkano
napis: -2,2; 1,25 | ploskev 1 | sredina
napis: -0,4; 1,65 | ploskev 2 | sredina
podnapis: Obe ploskvi imata isti rob
:::

Skozi prvo ploskev teče tok $I$, skozi drugo ne teče nič. Zakon $\oint\vec B\cdot\mathrm d\vec l = \mu_0I$ da torej za isto zanko dva različna odgovora.

Napako poiščemo z divergenco. Iz $\nabla\times\vec B = \mu_0\vec j$ sledi $\nabla\cdot\vec j = 0$. Naboj pa se ohranja, kar pove **kontinuitetna enačba**

$$\nabla\cdot\vec j = -\frac{\partial\varrho}{\partial t}$$

kjer je $\varrho$ gostota naboja. Amperov zakon lahko torej velja le, če se gostota naboja s časom ne spreminja. Na ploščah kondenzatorja se.

**Izpeljava popravka.** Gaussov zakon $\varrho = \varepsilon_0\nabla\cdot\vec E$ vstavimo v kontinuitetno enačbo:

$$\nabla\cdot\left(\vec j + \varepsilon_0\frac{\partial\vec E}{\partial t}\right) = 0$$

Izraz v oklepaju je brez divergence tudi takrat, ko se naboj kopiči. Postavimo ga na mesto $\vec j$.

**Definicija.** $\vec j_D = \varepsilon_0\dfrac{\partial\vec E}{\partial t}$ je v praznem prostoru **gostota premikalnega toka**.

Ta tok ni gibanje naboja, ampak ima enak magnetni učinek. Med ploščama s ploščino $S$ je $E = Q/(\varepsilon_0S)$, zato je pri zanemarjenem robu premikalni tok $\varepsilon_0S\,\dot E = \dot Q = I$. Ploskvi se spet ujemata. Ohranitev naboja sama popravka ne določi enolično; da je ravno ta pravi, potrjujejo poskusi, najprej z obstojem valov.

Ploskev lahko od vodnika v režo premakneš tudi zvezno. V spodnji skici je zanka ožja od plošč, zato ploskev zajame le del električnega polja, njena stena pa seka levo ploščo. Najprej napovej, kolikšen premikalni tok gre skoznjo v reži. Nato povleci dno ploskve sem in tja ter spremeni polmer zanke. Kaj ostane ves čas enako in zakaj mora biti tako?

:::skica ploskev-v-rezo/tok
opis: Interaktivna skica. Po vodniku teče stalen tok 1,00 mA in polni kondenzator z okroglima ploščama s polmerom 30 mm. Zanka okoli levega vodnika miruje, učenec pa premika dno ploskve, napete nanjo, in spreminja polmer zanke od 10 do 40 mm, na začetku 15 mm. Graf kaže prevodni in premikalni tok skozi ploskev glede na lego dna. Ob vodniku je ves tok prevodni; v reži je pri polmeru 15 mm premikalnega 0,25 mA in prevodnega skozi steno 0,75 mA, pri 30 mm ali več je ves premikalni. Vsota je povsod 1,00 mA.
:::

### Štiri enačbe

**Maxwellove enačbe** v diferencialni obliki so

$$\nabla\cdot\vec E = \frac{\varrho}{\varepsilon_0}$$

$$\nabla\cdot\vec B = 0$$

$$\nabla\times\vec E = -\frac{\partial\vec B}{\partial t}$$

$$\nabla\times\vec B = \mu_0\vec j + \mu_0\varepsilon_0\frac{\partial\vec E}{\partial t}$$

Z Gaussovim izrekom (prvi dve) in Stokesovim izrekom (drugi dve) dobimo integralsko obliko za mirujoče ploskve in zanke:

$$\oint\vec E\cdot\mathrm d\vec a = \frac{Q}{\varepsilon_0}$$

$$\oint\vec B\cdot\mathrm d\vec a = 0$$

$$\oint\vec E\cdot\mathrm d\vec l = -\frac{\mathrm d}{\mathrm dt}\int\vec B\cdot\mathrm d\vec a$$

$$\oint\vec B\cdot\mathrm d\vec l = \mu_0I + \mu_0\varepsilon_0\frac{\mathrm d}{\mathrm dt}\int\vec E\cdot\mathrm d\vec a$$

$Q$ je naboj v zaprti ploskvi, $I$ tok skozi ploskev, napeto na zanko, $\mathrm d\vec a$ pa element ploskve (črko $\vec A$ potrebujemo za potencial).

| Enačba | Kaj pove |
|---|---|
| Gauss za $\vec E$ | silnice izvirajo iz naboja |
| Gauss za $\vec B$ | magnetnih nabojev ni |
| Faraday | spremenljiv $\vec B$ zavrtinči $\vec E$ |
| Ampere-Maxwell | tok in spremenljiv $\vec E$ zavrtinčita $\vec B$ |

**Izrek.** Če se naboj ohranja in enačbi z divergenco veljata ob začetnem času, ju enačbi z rotorjem ohranita ves čas.

**Dokaz.** Divergenca Faradayevega zakona da $\frac{\partial}{\partial t}(\nabla\cdot\vec B) = 0$. Divergenca četrte enačbe s kontinuitetno enačbo da $\frac{\partial}{\partial t}(\varepsilon_0\nabla\cdot\vec E - \varrho) = 0$. $\blacksquare$

Velja tudi obratno: iz prve in četrte enačbe kontinuitetna enačba sledi. Ohranitev naboja je vgrajena v teorijo.

:::premisli
Prevodna kroglica z nabojem stoji sama v slabo prevodni tekočini in se enakomerno na vse strani razelektruje. Tok teče radialno navzven. Kolikšno magnetno polje ustvarja?
---
Nobenega. Zaradi krogelne simetrije bi moral biti $\vec B$ radialen, radialno polje pa bi imelo pretok skozi kroglo, kar prepoveduje $\nabla\cdot\vec B = 0$. Tudi Ampere-Maxwellov zakon je izpolnjen. Kroglica izgublja naboj, zato polje $\vec E$ okoli nje s časom slabi. V tekočini s prevodnostjo $\sigma$ in dielektričnostjo $\varepsilon$ je zato premikalni tok $\varepsilon\,\partial\vec E/\partial t$ natanko nasproten prevodnemu toku $\sigma\vec E$.
:::

### Enačbe v snovi

Snov prispeva vezani naboj in vezani tok. Poleg $\nabla\times\vec M$ iz magnetizacije teče tok tudi, ko se spreminja električna polarizacija $\vec P$:

$$\varrho = \varrho_{\mathrm{pr}} - \nabla\cdot\vec P$$

$$\vec j = \vec j_{\mathrm{pr}} + \nabla\times\vec M + \frac{\partial\vec P}{\partial t}$$

Uvedemo $\vec D = \varepsilon_0\vec E + \vec P$ in $\vec H = \vec B/\mu_0 - \vec M$. Enačbi brez virov ostaneta enaki, drugi dve pa vsebujeta le proste vire:

$$\nabla\cdot\vec D = \varrho_{\mathrm{pr}}$$

$$\nabla\times\vec H = \vec j_{\mathrm{pr}} + \frac{\partial\vec D}{\partial t}$$

Manjkajo še lastnosti snovi. V linearni izotropni snovi brez zakasnitve odziva so $\vec D = \varepsilon\vec E$, $\vec B = \mu\vec H$ in $\vec j_{\mathrm{pr}} = \sigma\vec E$. Tu je $\varepsilon = \varepsilon_r\varepsilon_0$, $\mu = \mu_r\mu_0$, $\sigma$ pa **specifična prevodnost**.

### Robni pogoji

Integralske enačbe uporabimo na škatlici in zanki, ki segata čez mejo in ju stanjšamo proti nič. Pretoka $\vec B$ in $\vec D$ skozi tako zanko izgineta, ker sta polji omejeni. Normala $\hat n$ kaže iz snovi 1 v snov 2:

$$\hat n\cdot(\vec D_2 - \vec D_1) = \sigma_q$$

$$\hat n\cdot(\vec B_2 - \vec B_1) = 0$$

$$\hat n\times(\vec E_2 - \vec E_1) = 0$$

$$\hat n\times(\vec H_2 - \vec H_1) = \vec K$$

$\sigma_q$ je površinska gostota prostega naboja, $\vec K$ gostota prostega površinskega toka. V idealnem prevodniku spremenljivih polj ni. Zato je tik ob njem $\vec E$ pravokotno na površino, spremenljivi $\vec B$ pa vzporeden z njo.

### Valovna enačba

V homogeni neprevodni snovi brez prostih virov uporabimo rotor na Faradayevem zakonu:

$$\nabla\times(\nabla\times\vec E) = -\mu\frac{\partial}{\partial t}(\nabla\times\vec H) = -\mu\varepsilon\frac{\partial^2\vec E}{\partial t^2}$$

Leva stran je $\nabla(\nabla\cdot\vec E) - \nabla^2\vec E = -\nabla^2\vec E$. Dobimo valovno enačbo, enako velja za $\vec B$:

$$\nabla^2\vec E = \mu\varepsilon\frac{\partial^2\vec E}{\partial t^2}$$

Hitrost valovanja je $v = \dfrac{1}{\sqrt{\mu\varepsilon}}$, v praznem prostoru

$$c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$$

To je rešitev uganke iz uvoda. $\varepsilon_0$ izmerimo s silo med naboji, $\mu_0$ s silo med tokovi, hitrost svetlobe je njuna kombinacija. (Danes je $c$ po definiciji točna, zato določa zvezo med konstantama.) Brez premikalnega toka bi bila desna stran nič in valov ne bi bilo.

### Ravni val in polarizacija

Rešitev $\vec E = \vec E_0\cos(\vec k\cdot\vec r - \omega t)$ zahteva $\omega = vk$. Enačbi z divergenco povesta, da sta $\vec E$ in $\vec B$ pravokotna na $\vec k$. Faradayev zakon da

$$\vec B = \frac{1}{\omega}\vec k\times\vec E$$

Razmerje $E/H = Z = \sqrt{\mu/\varepsilon}$ je **valovna impedanca**, v praznem prostoru $Z_0 = 376{,}73\,\Omega$.

Pravokotno na $\vec k$ sta dve neodvisni smeri. Splošni val v smeri $z$ ima zato komponenti z različnima fazama:

$$E_x = E_1\cos(kz - \omega t)$$

$$E_y = E_2\cos(kz - \omega t + \phi)$$

Konica vektorja $\vec E$ na danem mestu opiše elipso. Pri $\phi = 0$ ali $180^\circ$ je to daljica (**linearna polarizacija**), pri $E_1 = E_2$ in $\phi = \pm90^\circ$ krožnica (**krožna polarizacija**).

:::risba graf
opis: Krivulja, ki jo pri enakih amplitudah opiše konica električnega polja, ko val potuje proti opazovalcu. V aplikaciji se z drsnikom spreminja fazna razlika φ; izbrana je {f} stopinj. Pri 0 je krivulja daljica po diagonali navzgor, pri 90 krožnica, pri 180 daljica po diagonali navzdol, vmes so elipse.
x: -1,5 .. 1,5 | 0,5 | E_x/E_1
y: -1,5 .. 1,5 | 0,5 | E_y/E_1
enako: da
drsnik: f | 0 .. 180 | 10 | 60 | fazna razlika φ v stopinjah
črta: cos(0*pi/180); cos((0 - f)*pi/180) -> cos(10*pi/180); cos((10 - f)*pi/180) -> cos(20*pi/180); cos((20 - f)*pi/180) -> cos(30*pi/180); cos((30 - f)*pi/180) -> cos(40*pi/180); cos((40 - f)*pi/180) -> cos(50*pi/180); cos((50 - f)*pi/180) -> cos(60*pi/180); cos((60 - f)*pi/180) -> cos(70*pi/180); cos((70 - f)*pi/180) -> cos(80*pi/180); cos((80 - f)*pi/180) -> cos(90*pi/180); cos((90 - f)*pi/180) -> cos(100*pi/180); cos((100 - f)*pi/180) -> cos(110*pi/180); cos((110 - f)*pi/180) -> cos(120*pi/180); cos((120 - f)*pi/180) -> cos(130*pi/180); cos((130 - f)*pi/180) -> cos(140*pi/180); cos((140 - f)*pi/180) -> cos(150*pi/180); cos((150 - f)*pi/180) -> cos(160*pi/180); cos((160 - f)*pi/180) -> cos(170*pi/180); cos((170 - f)*pi/180) -> cos(180*pi/180); cos((180 - f)*pi/180) -> cos(190*pi/180); cos((190 - f)*pi/180) -> cos(200*pi/180); cos((200 - f)*pi/180) -> cos(210*pi/180); cos((210 - f)*pi/180) -> cos(220*pi/180); cos((220 - f)*pi/180) -> cos(230*pi/180); cos((230 - f)*pi/180) -> cos(240*pi/180); cos((240 - f)*pi/180) -> cos(250*pi/180); cos((250 - f)*pi/180) -> cos(260*pi/180); cos((260 - f)*pi/180) -> cos(270*pi/180); cos((270 - f)*pi/180) -> cos(280*pi/180); cos((280 - f)*pi/180) -> cos(290*pi/180); cos((290 - f)*pi/180) -> cos(300*pi/180); cos((300 - f)*pi/180) -> cos(310*pi/180); cos((310 - f)*pi/180) -> cos(320*pi/180); cos((320 - f)*pi/180) -> cos(330*pi/180); cos((330 - f)*pi/180) -> cos(340*pi/180); cos((340 - f)*pi/180) -> cos(350*pi/180); cos((350 - f)*pi/180) -> cos(360*pi/180); cos((360 - f)*pi/180) | modra debelo
puščica: 0; 0 -> 1; cos(f*pi/180) |  | desno | oranžna
podnapis: Konica polja pri fazni razliki {f}° · puščica kaže polje ob času 0
:::

Pri $0 < \phi < 180^\circ$ se vektor na risbi vrti v nasprotni smeri urnega kazalca, če val gledamo, kako nam prihaja nasproti. Palec desne roke kaže v smeri širjenja, prsti v smeri vrtenja. V telekomunikacijah tak krožni val imenujejo desnosučen; v optiki je pogosta nasprotna raba, zato dogovor preveri.

### Energija: Poyntingov izrek

**Izrek.** V mirujoči linearni snovi s časovno stalnima $\varepsilon$ in $\mu$, ki se odziva brez zakasnitve, naj bo $w = \frac{1}{2}\vec E\cdot\vec D + \frac{1}{2}\vec H\cdot\vec B$ in $\vec S = \vec E\times\vec H$. Potem je

$$\frac{\partial w}{\partial t} + \nabla\cdot\vec S = -\vec j_{\mathrm{pr}}\cdot\vec E$$

**Dokaz.** Za poljubni polji velja $\nabla\cdot(\vec E\times\vec H) = \vec H\cdot(\nabla\times\vec E) - \vec E\cdot(\nabla\times\vec H)$. Vstavimo enačbi z rotorjem: desna stran je $-\vec H\cdot\frac{\partial\vec B}{\partial t} - \vec E\cdot\frac{\partial\vec D}{\partial t} - \vec j_{\mathrm{pr}}\cdot\vec E$. Zaradi linearnosti sta prva dva člena skupaj $-\frac{\partial w}{\partial t}$. $\blacksquare$

**Poyntingov vektor** $\vec S$ je gostota energijskega toka; v praznem prostoru je $\vec S = \frac{1}{\mu_0}\vec E\times\vec B$. Integral izreka po prostornini pove: moč, ki priteče skozi površino, je enaka prirastku energije polja in moči, ki jo polje oddaja prostim nabojem. V uporniku je slednja Joulova moč $\sigma E^2$ na prostornino.

Vrnimo se h kondenzatorju, ki se polni. Preden vklopiš tok, s pravilom za $\vec E\times\vec H$ napovej, od kod pride energija v prostor med ploščama. Nato tok obrni in napovej še enkrat.

:::skica ploskev-v-rezo/energija
opis: Interaktivna skica. Kondenzator z okroglima ploščama s polmerom 30 mm v razmiku 5,0 mm se s tokom 1,00 mA v 5 mikrosekundah napolni na 1 kV. Učenec napove smer energijskega toka in vklopi tok. Poyntingov vektor kaže s strani proti osi, moč skozi plašč enakomerno naraste od 0 do 1 W, energija polja do 2,50 mikrojoula. Ko učenec tok obrne, se obrneta magnetno polje in Poyntingov vektor, energija odteče skozi plašč navzven.
:::

### V prevodniku: vdorna globina

V snovi s prevodnostjo $\sigma$ četrta enačba vsebuje še $\sigma\vec E$. Za val $\mathrm e^{\mathrm i(kz - \omega t)}$ dobimo

$$k^2 = \mu\varepsilon\omega^2 + \mathrm i\mu\sigma\omega$$

Člena sta v razmerju premikalnega in prevodnega toka. V **dobrem prevodniku** je $\sigma \gg \omega\varepsilon$, zato prvi člen zanemarimo. Ker je $\sqrt{\mathrm i} = (1 + \mathrm i)/\sqrt2$, sledi $k = (1 + \mathrm i)/\delta$, kjer je

$$\delta = \sqrt{\frac{2}{\mu\sigma\omega}}$$

Val vsebuje faktor $\mathrm e^{-z/\delta}$. **Vdorna globina** $\delta$ je torej razdalja, na kateri amplituda pade na $1/\mathrm e$. $\vec E$ prehiteva $\vec H$ za $45^\circ$, razmerje amplitud pa je $\sqrt2R_s$ s **površinsko upornostjo** $R_s = 1/(\sigma\delta)$.

| Snov | Frekvenca | $\delta$ |
|---|---|---|
| baker | $50\,\mathrm{Hz}$ | $9{,}2\,\mathrm{mm}$ |
| baker | $10\,\mathrm{GHz}$ | $0{,}65\,\mathrm{\mu m}$ |
| morska voda | $100\,\mathrm{Hz}$ | $24\,\mathrm m$ |
| morska voda | $1\,\mathrm{MHz}$ | $0{,}24\,\mathrm m$ |

Vrednosti veljajo za $\sigma^{-1} = 1{,}678 \cdot 10^{-8}\,\mathrm{\Omega\,m}$ (baker, $20\,^\circ\mathrm C$) in $\sigma = 4{,}29\,\mathrm{S/m}$ (praktična slanost $35$, $15\,^\circ\mathrm C$).

:::premisli
Zakaj se v slani vodi radijski signal s frekvenco nekaj megahercev izgubi že v nekaj decimetrih, v mrzlem ledeniškem ledu pa radar iste frekvence seže globoko, čeprav imata obe snovi pretežno iste molekule?
---
Odloča prevodnost. V morski vodi se ioni prosto gibljejo, polje jih poganja in energija vala preide v Joulovo toploto. V ledu so molekule in ioni vezani v mreži, prevodnost je za več redov velikosti manjša, zato je $\sigma \ll \omega\varepsilon$. Tam formula za $\delta$ dobrega prevodnika sploh ne velja; val potuje počasneje kot v zraku, slabi pa le počasi.
:::

### Potenciala in umeritev

Iz $\nabla\cdot\vec B = 0$ sledi $\vec B = \nabla\times\vec A$. Faradayev zakon postane $\nabla\times\left(\vec E + \frac{\partial\vec A}{\partial t}\right) = 0$, zato je

$$\vec E = -\nabla\varphi - \frac{\partial\vec A}{\partial t}$$

Polji se ne spremenita pri umeritveni transformaciji s poljubno gladko $\chi(\vec r, t)$:

$$\vec A' = \vec A + \nabla\chi$$

$$\varphi' = \varphi - \frac{\partial\chi}{\partial t}$$

V **Lorenzovi umeritvi** $\nabla\cdot\vec A + \dfrac{1}{c^2}\dfrac{\partial\varphi}{\partial t} = 0$ se enačbi v praznem prostoru z viri razkleneta v dve valovni enačbi z viroma:

$$\nabla^2\varphi - \frac{1}{c^2}\frac{\partial^2\varphi}{\partial t^2} = -\frac{\varrho}{\varepsilon_0}$$

$$\nabla^2\vec A - \frac{1}{c^2}\frac{\partial^2\vec A}{\partial t^2} = -\mu_0\vec j$$

V **Coulombovi umeritvi** $\nabla\cdot\vec A = 0$ potencial $\varphi$ reši Poissonovo enačbo kot v elektrostatiki, enačba za $\vec A$ pa ima dodaten člen.

### Kdaj smemo valovanje pozabiti

Naj ima naprava velikost $\ell$ in deluje pri krožni frekvenci $\omega$. Če je $\ell \ll c/\omega$, polje prečka napravo, še preden se viri opazno spremenijo. To je **kvazistatični približek**. Kaj zanemarimo, je odvisno od naprave:

- **tokovna** (tuljave, transformatorji): premikalni tok zanemarimo, indukcijo ohranimo;
- **kapacitivna** (kondenzatorji, tipala): premikalni tok ohranimo, $\partial\vec B/\partial t$ v Faradayevem zakonu zanemarimo.

Popravki so reda $(\omega\ell/c)^2$, kar pokaže Naloga 2. V snovi namesto $c$ vzamemo hitrost v snovi, v prevodniku pa mora biti $\ell$ majhna tudi proti $\delta$, če naj bo polje po preseku enakomerno.

## Rešeni primeri

Uporabljamo $\varepsilon_0 = 8{,}8542 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$, $\mu_0 = 1{,}25664 \cdot 10^{-6}\,\mathrm{V\,s/(A\,m)}$ in $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$.

### Primer 1 (lažji): plošča pod nevihtnim oblakom

Vodoravna kovinska plošča s ploščino $0{,}25\,\mathrm{m^2}$ leži v ravnini tal in je prek merilnika toka ozemljena. Med bliskom se navpično električno polje nad njo v $0{,}30\,\mathrm{ms}$ enakomerno spremeni za $6{,}0\,\mathrm{kV/m}$ (izmišljena podatka). Kolikšna sta gostota premikalnega toka tik nad ploščo in tok skozi merilnik? Koliko naboja steče? Prevodnost zraka zanemari.

**Podatki:** $S = 0{,}25\,\mathrm{m^2}$, $\Delta E = 6{,}0\,\mathrm{kV/m}$, $\Delta t = 0{,}30\,\mathrm{ms}$
**Iščemo:** $j_D$, $I$, $\Delta Q$

:::formula
$j_D = \varepsilon_0\,\dfrac{\Delta E}{\Delta t}$, $\quad I = j_DS$, $\quad \Delta Q = I\,\Delta t$
:::

**Rešitev:**

1. Hitrost spreminjanja: $6000/(0{,}30 \cdot 10^{-3}) = 2{,}0 \cdot 10^7$ (v $\mathrm{V/(m\,s)}$).
2. Gostota premikalnega toka: $8{,}8542 \cdot 10^{-12} \cdot 2{,}0 \cdot 10^7 \approx 1{,}77 \cdot 10^{-4}$ (v $\mathrm{A/m^2}$).
3. V zraku teče le premikalni tok, v kovini le prevodni. Vsota obeh nima izvirov, zato je tok v dovodu $I = 1{,}77 \cdot 10^{-4} \cdot 0{,}25 \approx 4{,}4 \cdot 10^{-5}$ (v $\mathrm A$).
4. Naboj je $\Delta Q = 4{,}43 \cdot 10^{-5} \cdot 3{,}0 \cdot 10^{-4} \approx 1{,}3 \cdot 10^{-8}$ (v $\mathrm{A\,s}$). Enako da robni pogoj: $\sigma_q = \varepsilon_0E$ na površini prevodnika.
5. Odgovor: $j_D \approx 0{,}18\,\mathrm{mA/m^2}$, merilnik pokaže $44\,\mathrm{\mu A}$, steče $13\,\mathrm{nAs}$. S takimi ploščatimi antenami res zaznavajo spremembe polja ob strelah, čeprav se plošče ne dotakne noben naboj iz oblaka.

### Primer 2: signal navigacijskega satelita

Satelit oddaja pri $1575{,}42\,\mathrm{MHz}$ krožno polariziran val. Ob tleh naj bo povprečna gostota energijskega toka $1{,}0 \cdot 10^{-13}\,\mathrm{W/m^2}$ (zaokrožen, izmišljen podatek). (a) Izračunaj valovno dolžino in amplitudo komponent električnega polja. (b) Zapiši polje desnosučnega vala v smeri $z$. (c) Kolikšen del moči prejme antena, občutljiva samo na eno linearno polarizacijo?

**Podatki:** $\nu = 1575{,}42\,\mathrm{MHz}$, $\langle S\rangle = 1{,}0 \cdot 10^{-13}\,\mathrm{W/m^2}$, $Z_0 = 376{,}73\,\Omega$
**Iščemo:** $\lambda$, $E_0$, $\vec E(z, t)$, delež moči

:::formula
$\lambda = \dfrac{c}{\nu}$, $\quad \langle S\rangle = \dfrac{E_1^2 + E_2^2}{2Z_0}$
:::

**Rešitev:**

1. (a) Valovna dolžina: $\lambda = 2{,}99792 \cdot 10^8/(1575{,}42 \cdot 10^6) \approx 0{,}1903$ (v metrih).
2. Trenutna vrednost je $S = E^2/Z_0$. Komponenti sta pravokotni, zato se njuna kvadrata seštejeta, vsaka v povprečju prispeva polovico kvadrata amplitude.
3. Pri krožni polarizaciji je $E_1 = E_2 = E_0$, zato je $\langle S\rangle = E_0^2/Z_0$ in $E_0 = \sqrt{1{,}0 \cdot 10^{-13} \cdot 376{,}73} \approx 6{,}14 \cdot 10^{-6}$ (v $\mathrm{V/m}$).
4. (b) Pri $z = 0$ naj se vektor vrti od osi $x$ proti osi $y$: $E_x = E_0\cos\omega t$, $E_y = E_0\sin\omega t$. To da fazna razlika $\phi = 90^\circ$:
   $$E_x = E_0\cos(kz - \omega t)$$
   $$E_y = -E_0\sin(kz - \omega t)$$
5. (c) Vsaka linearna komponenta nosi polovico moči ne glede na zasuk antene.
6. Odgovor: $\lambda \approx 19{,}0\,\mathrm{cm}$, $E_0 \approx 6{,}1\,\mathrm{\mu V/m}$; linearna antena prejme polovico. Krožna polarizacija zagotovi, da sprejem ni odvisen od zasuka naprave okoli smeri žarka. Pri odboju od gladine se smer vrtenja glede na smer širjenja lahko obrne; to izkoriščajo merilniki, ki iz odbitega signala določajo višino vode.

### Primer 3 (izpitna raven): kam gre energija v tipalu vlage

Kapacitivno tipalo vlage v tleh ima vzporedni okrogli plošči s polmerom $R = 30\,\mathrm{mm}$ v razmiku $d = 5{,}0\,\mathrm{mm}$. Med njima je mokra zemlja z $\varepsilon_r = 20$ in $\sigma = 0{,}020\,\mathrm{S/m}$. Napetost je $u = U_0\cos\omega t$, $U_0 = 2{,}0\,\mathrm V$, frekvenca $10\,\mathrm{MHz}$. Podatki o tipalu in zemlji so izmišljeni. Robne pojave zanemari. (a) Določi amplitudi prevodnega in premikalnega toka ter magnetno poljsko jakost ob robu. (b) Zapiši energijsko bilanco. (c) Preveri, ali smemo magnetno energijo zanemariti.

**Podatki:** $R = 30\,\mathrm{mm}$, $d = 5{,}0\,\mathrm{mm}$, $\varepsilon_r = 20$, $\sigma = 0{,}020\,\mathrm{S/m}$, $U_0 = 2{,}0\,\mathrm V$, $\nu = 10\,\mathrm{MHz}$
**Iščemo:** amplitude tokov, $H(R)$, moč skozi plašč, razmerje energij

:::formula
$H(s) = \dfrac{s}{2}\left(\sigma E + \varepsilon\dfrac{\partial E}{\partial t}\right)$, $\quad P = \oint\vec S\cdot\mathrm d\vec a$
:::

**Rešitev:**

1. (a) Polje je $E = u/d$ z amplitudo $E_0 = 2{,}0/0{,}0050 = 400$ (v $\mathrm{V/m}$), ploščina $\pi R^2 \approx 2{,}827 \cdot 10^{-3}\,\mathrm{m^2}$.
2. Prevodni tok ima gostoto $0{,}020 \cdot 400 = 8{,}0$ (v $\mathrm{A/m^2}$) in amplitudo $22{,}6\,\mathrm{mA}$.
3. Za premikalni tok je $\omega\varepsilon = 2\pi \cdot 10^7 \cdot 20 \cdot 8{,}8542 \cdot 10^{-12} \approx 0{,}01113$ (v $\mathrm{S/m}$). Gostota je $4{,}45\,\mathrm{A/m^2}$, amplituda $12{,}6\,\mathrm{mA}$. Premikalni tok prehiteva prevodnega za četrt nihaja.
4. Amplituda skupnega toka je $\sqrt{22{,}6^2 + 12{,}6^2} \approx 25{,}9$ (v $\mathrm{mA}$). Integralska enačba za krožnico s polmerom $R$ da $H(R) = 0{,}0259/(2\pi \cdot 0{,}030) \approx 0{,}137$ (v $\mathrm{A/m}$).
5. (b) $\vec E$ kaže vzdolž osi, $\vec H$ obkroža os, zato je $\vec S$ **radialen**. Energija ne priteka skozi plošči, ampak skozi plašč. Tok skozi plašč navznoter je $E\,H(R)\cdot2\pi Rd$.
6. Vstavimo $H(R)$: moč je $\pi R^2d\left(\sigma E^2 + \varepsilon E\dfrac{\partial E}{\partial t}\right)$. Prvi člen je Joulova moč v prostornini $\pi R^2d$, drugi pa $\dfrac{\mathrm d}{\mathrm dt}\left(\frac{1}{2}\varepsilon E^2\cdot\pi R^2d\right)$. To je Poyntingov izrek brez magnetne energije.
7. V povprečju po nihaju drugi člen izgine. Vstopa $\frac{1}{2} \cdot 2{,}0 \cdot 22{,}62 \approx 22{,}6$ (v $\mathrm{mW}$) in vse se spremeni v toploto.
8. (c) Največja električna energija je $\frac{1}{2}\varepsilon E_0^2\pi R^2d \approx 2{,}00 \cdot 10^{-10}\,\mathrm J$. Med ploščama je $H = I_0s/(2\pi R^2)$; integral gostote $\frac{1}{2}\mu_0H^2$ po prostornini da največjo magnetno energijo $\dfrac{\mu_0I_0^2d}{16\pi} \approx 8{,}4 \cdot 10^{-14}\,\mathrm J$, kjer je $I_0 = 25{,}9\,\mathrm{mA}$.
9. Odgovor: skozi plašč priteka povprečno $22{,}6\,\mathrm{mW}$, kolikor znaša Joulova moč. Magnetna energija je približno $4 \cdot 10^{-4}$ električne, zato kvazistatični račun zadošča. Vlaga vpliva predvsem na premikalni tok, slanost pa na prevodnega.

### Primer 4 – zdaj ti: zveza pod morjem

Tipalo na morskem dnu, $100\,\mathrm m$ pod gladino, naj prejme radijski signal. Amplituda pri tipalu mora biti vsaj stotina vrednosti tik pod gladino. Kolikšna je najvišja dovoljena frekvenca? Vzemi $\sigma = 4{,}29\,\mathrm{S/m}$, $\varepsilon_r = 74$, $\mu = \mu_0$, in preveri, ali je voda pri tej frekvenci dober prevodnik.

**Podatki:** globina $h = 100\,\mathrm m$, dovoljeno razmerje amplitud $1/100$, $\sigma = 4{,}29\,\mathrm{S/m}$, $\varepsilon_r = 74$
**Iščemo:** najvišja frekvenca $\nu$, razmerje $\omega\varepsilon/\sigma$

:::formula
$\dfrac{E(h)}{E(0)} = \mathrm e^{-h/\delta}$, $\quad \nu = \dfrac{1}{\pi\mu_0\sigma\delta^2}$
:::

**Rešitev:**

1. Iz $\mathrm e^{-h/\delta} = 1/100$ sledi $\delta = h/\ln 100 = 100/4{,}605 \approx 21{,}7$ (v metrih).
2. Druga formula je $\delta = \sqrt{2/(\mu_0\sigma\omega)}$, rešena za $\nu = \omega/(2\pi)$. Velja le, če je $\omega\varepsilon \ll \sigma$.
3. Naprej sam: izračunaj frekvenco, nato preveri pogoj.

:::premisli
Radijski val potuje skozi $100\,\mathrm m$ morske vode ($\sigma = 4{,}29\,\mathrm{S/m}$, $\varepsilon_r = 74$, $\mu = \mu_0$). Na koncu poti mora biti njegova amplituda vsaj stotina začetne. Kolikšna je najvišja dovoljena frekvenca in ali je voda pri njej dober prevodnik?
---
Vdorna globina mora biti vsaj $21{,}71\,\mathrm m$. Iz $\nu = \dfrac{1}{\pi\mu_0\sigma\delta^2}$ sledi $\nu \approx 125\,\mathrm{Hz}$. Razmerje $\omega\varepsilon/\sigma$ je približno $1{,}2 \cdot 10^{-7}$, približek je odličen. Pri tako nizki frekvenci lahko prenesemo le zelo malo podatkov na sekundo, zato pod vodo za hitrejšo zvezo uporabljajo zvok ali kabel.
:::

## Pogoste napake

- **»Premikalni tok so elektroni, ki preskočijo režo.«** V praznem prostoru se ne giblje nič. $\varepsilon_0\,\partial\vec E/\partial t$ je sprememba polja, ki ima enak magnetni učinek kot tok. Joulove toplote v praznem prostoru ne povzroča.
- **»Med ploščama je $B$ nič, ker tam ni toka.«** Pri robu okroglih plošč je $B$ enak kot na isti razdalji od dolgega dovodnega vodnika, saj je premikalni tok med ploščama enak $I$.
- **»$\oint\vec E\cdot\mathrm d\vec l = 0$, ker ima $\vec E$ potencial.«** To velja v statiki. Pri spremenljivem $\vec B$ je $\vec E = -\nabla\varphi - \partial\vec A/\partial t$ in napetost med točkama je odvisna od poti.
- **»Val v snov vdre natanko do globine $\delta$.«** Na globini $\delta$ je amplituda še $37\,\%$ površinske, gostota energijskega toka pa $\mathrm e^{-2} \approx 13{,}5\,\%$.
- **Formula za $\delta$ pri vsaki frekvenci.** Velja za $\sigma \gg \omega\varepsilon$. Morska voda je pri $1\,\mathrm{MHz}$ dober prevodnik, pri nekaj gigahercih pa pogoj ne drži več.

## Povzetek

- **Premikalni tok** $\varepsilon_0\,\partial\vec E/\partial t$ uskladi Amperov zakon z ohranitvijo naboja.
- **Maxwellovi enačbi z rotorjem** v snovi:

$$\nabla\times\vec E = -\frac{\partial\vec B}{\partial t}$$

$$\nabla\times\vec H = \vec j_{\mathrm{pr}} + \frac{\partial\vec D}{\partial t}$$

- **Enačbi z divergenco:** $\nabla\cdot\vec D = \varrho_{\mathrm{pr}}$, $\nabla\cdot\vec B = 0$.
- **Meja:** zvezna sta tangencialni $\vec E$ in normalni $\vec B$; $\vec D$ in $\vec H$ skočita za površinski naboj in tok.
- **Valovanje** ima hitrost $\dfrac{1}{\sqrt{\mu\varepsilon}}$, v praznem prostoru $c$.
- **Polarizacijo** določita amplitudi in fazna razlika prečnih komponent.
- **Energija** teče z gostoto $\vec S = \vec E\times\vec H$:

$$\frac{\partial w}{\partial t} + \nabla\cdot\vec S = -\vec j_{\mathrm{pr}}\cdot\vec E$$

- **Dober prevodnik:** $\delta = \sqrt{\dfrac{2}{\mu\sigma\omega}}$.
- **Potenciala** nista enolična; umeritev polj ne spremeni.

## Za izpit

Znati moraš povedati:

- kako iz ohranitve naboja sledi premikalni tok;
- vse štiri enačbe v diferencialni in integralski obliki ter v snovi, s pomenom količin;
- izpeljavo robnih pogojev in valovne enačbe;
- kaj sta linearna in krožna polarizacija;
- Poyntingov izrek z dokazom;
- izpeljavo vdorne globine in pogoj za dober prevodnik;
- potenciala, umeritveno transformacijo, Lorenzovo in Coulombovo umeritev ter pogoj kvazistatičnega približka.

### Naloga 1

Ravni val s frekvenco $10\,\mathrm{GHz}$ in povprečno gostoto energijskega toka $1{,}0\,\mathrm{kW/m^2}$ pada iz praznega prostora pravokotno na debelo bakreno ploščo, $\sigma^{-1} = 1{,}678 \cdot 10^{-8}\,\mathrm{\Omega\,m}$. (a) Iz robnih pogojev določi amplitudo $H$ na površini v prvem približku. (b) Izpelji gostoto toka v bakru in Joulovo moč na ploščino. (c) Preveri rezultat s Poyntingovim vektorjem in izračunaj, kolikšen del moči plošča vpije.

**Rešitev:**

1. (a) V prvem približku je baker idealen prevodnik, zato mora biti na površini $E = 0$: odbiti val ima nasprotni $\vec E$. Smer širjenja je obrnjena, zato imata $\vec H$ vpadnega in odbitega vala **isto** smer in se seštejeta v $2H_0$.
2. Amplituda vpadnega vala: iz $\langle S\rangle = \frac{1}{2}Z_0H_0^2$ je $H_0 = \sqrt{2000/376{,}73} \approx 2{,}304$ (v $\mathrm{A/m}$). Na površini je $2H_0 \approx 4{,}61\,\mathrm{A/m}$; tangencialna $H$ je zvezna, zato velja to tudi v bakru tik pod površino.
3. (b) V bakru je $H_y = 2H_0\,\mathrm e^{-z/\delta}\cos\left(\frac{z}{\delta} - \omega t\right)$. Premikalni tok zanemarimo in iz $\vec j = \nabla\times\vec H$ dobimo $j_x = -\partial H_y/\partial z$. Z amplitudo na površini $j_0 = \dfrac{2\sqrt2H_0}{\delta}$ je
   $$j_x = j_0\,\mathrm e^{-z/\delta}\cos\left(\frac{z}{\delta} - \omega t - \frac{\pi}{4}\right)$$
4. Povprečna Joulova moč na prostornino je $\dfrac{1}{2\sigma}\cdot\dfrac{8H_0^2}{\delta^2}\,\mathrm e^{-2z/\delta}$. Integral po globini da faktor $\delta/2$, zato je moč na ploščino $\dfrac{2H_0^2}{\sigma\delta} = 2R_sH_0^2$.
5. Produkt $\pi\mu_0\nu$ je približno $3{,}948 \cdot 10^4$ (v osnovnih enotah). Vdorna globina: $\delta = \sqrt{1{,}678 \cdot 10^{-8}/(3{,}948 \cdot 10^4)} \approx 6{,}52 \cdot 10^{-7}$ (v metrih). Površinska upornost: $R_s = 1{,}678 \cdot 10^{-8}/(6{,}52 \cdot 10^{-7}) \approx 0{,}0257$ (v $\Omega$).
6. Moč: $2 \cdot 0{,}02574 \cdot 2{,}304^2 \approx 0{,}273$ (v $\mathrm{W/m^2}$).
7. (c) Na površini je $E_x = j_x/\sigma$ z amplitudo $2\sqrt2H_0R_s$ in prehiteva $H_y$ za $45^\circ$. Povprečje je $\langle S\rangle = \frac{1}{2}\cdot2\sqrt2H_0R_s\cdot2H_0\cos45^\circ = 2R_sH_0^2$, enako kot Joulova moč.
8. Vpiti delež je $\dfrac{2R_sH_0^2}{\frac{1}{2}Z_0H_0^2} = \dfrac{4R_s}{Z_0} \approx 2{,}7 \cdot 10^{-4}$.
9. Odgovor: na površini je $4{,}61\,\mathrm{A/m}$, plošča vpije $0{,}27\,\mathrm{W/m^2}$, to je $0{,}027\,\%$. Vsa toplota nastane praktično v nekaj mikrometrih. Ker je $R_s \ll Z_0$, je bil prvi približek upravičen.

### Naloga 2

V valjastem območju praznega prostora okoli osi $z$ je v prvem približku homogeno polje $\vec B = (0;\,0;\,B(t))$, ki ga ustvarja dolga tuljava zunaj območja. (a) Pokaži, da $\vec A = \frac{1}{2}B(t)\,(-y;\,x;\,0)$, $\varphi = 0$ opisuje to polje, in določi $\vec E$. (b) Poišči umeritveno funkcijo, ki $\vec A$ prevede v $(0;\,Bx;\,0)$, in preveri, da se $\vec E$ ne spremeni. (c) Ali so izpolnjene vse Maxwellove enačbe? Oceni popravek za $B = B_0\cos\omega t$ na razdalji $0{,}30\,\mathrm m$ od osi pri $50\,\mathrm{Hz}$ in pri $64\,\mathrm{MHz}$ (slikanje z magnetno resonanco v polju $1{,}5\,\mathrm T$).

**Rešitev:**

1. (a) Rotor: $\partial_xA_y - \partial_yA_x = \frac{B}{2} + \frac{B}{2} = B$. Električno polje je $\vec E = -\dfrac{\partial\vec A}{\partial t} = \frac{1}{2}\dot B\,(y;\,-x;\,0)$. Silnice so krožnice, velikost je $\frac{1}{2}\lvert\dot B\rvert s$, kjer je $s$ razdalja od osi.
2. (b) Veljati mora $\nabla\chi = \frac{1}{2}B\,(y;\,x;\,0)$, torej $\chi = \frac{1}{2}Bxy$ in $\varphi' = -\frac{1}{2}\dot Bxy$.
3. Preizkus: $-\nabla\varphi' = \frac{1}{2}\dot B\,(y;\,x;\,0)$, $-\partial\vec A'/\partial t = (0;\,-\dot Bx;\,0)$. Vsota je $\frac{1}{2}\dot B\,(y;\,-x;\,0)$, enako kot prej.
4. (c) Prve tri enačbe so izpolnjene. V četrti je $\nabla\times\vec B = 0$, premikalni tok pa ima velikost $\frac{1}{2}\varepsilon_0\lvert\ddot B\rvert s$. Izpolnjena je natanko le, če je $\ddot B = 0$.
5. Popravek $B_1(s)$ dobimo iz četrte enačbe. Za polje vzdolž osi je azimutna komponenta rotorja $-\dfrac{\mathrm dB_1}{\mathrm ds}$, premikalni tok pa ima azimutno komponento $-\frac{1}{2}\varepsilon_0\ddot Bs$. Sledi $\dfrac{\mathrm dB_1}{\mathrm ds} = \dfrac{\ddot Bs}{2c^2}$ in, če je na osi $B_1 = 0$, $B_1 = \dfrac{\ddot Bs^2}{4c^2}$.
6. Pri harmoničnem polju je $\dfrac{\lvert B_1\rvert}{\lvert B\rvert} = \left(\dfrac{\omega s}{2c}\right)^2$.
7. Pri $50\,\mathrm{Hz}$ je razmerje $\left(\dfrac{100\pi \cdot 0{,}30}{2 \cdot 2{,}99792 \cdot 10^8}\right)^2 \approx 2{,}5 \cdot 10^{-14}$.
8. Pri $64\,\mathrm{MHz}$ je $\left(\dfrac{2\pi \cdot 6{,}4 \cdot 10^7 \cdot 0{,}30}{2 \cdot 2{,}99792 \cdot 10^8}\right)^2 \approx 0{,}040$.
9. Odgovor: homogeno spremenljivo polje je kvazistatični približek. Pri omrežni frekvenci je odličen, pri $64\,\mathrm{MHz}$ v praznem prostoru zgreši že za $4\,\%$. V tkivu z veliko dielektričnostjo je valovna dolžina krajša in odstopanje še večje.

### Naloga 3

a) Zapiši Maxwellove enačbe v praznem prostoru z viri in iz njih izpelji kontinuitetno enačbo. b) Izpelji Poyntingov izrek za prazen prostor z viri. c) Utemelji, ali drži: »Če je v nekem območju ob vsakem času $\vec B = 0$, je $\vec E$ tam elektrostatično polje, ki se s časom ne spreminja.«

**Rešitev:**

1. a) Divergenca četrte enačbe: $0 = \mu_0\nabla\cdot\vec j + \mu_0\varepsilon_0\frac{\partial}{\partial t}\nabla\cdot\vec E$. S prvo enačbo je to $\nabla\cdot\vec j + \frac{\partial\varrho}{\partial t} = 0$.
2. b) Moč polja na naboje je $\vec j\cdot\vec E$, magnetna sila ne dela. Iz četrte enačbe je $\vec j = \frac{1}{\mu_0}\nabla\times\vec B - \varepsilon_0\frac{\partial\vec E}{\partial t}$.
3. Uporabimo $\vec E\cdot(\nabla\times\vec B) = \vec B\cdot(\nabla\times\vec E) - \nabla\cdot(\vec E\times\vec B)$ in Faradayev zakon. Dobimo $\vec j\cdot\vec E = -\frac{\partial}{\partial t}\left(\frac{\varepsilon_0E^2}{2} + \frac{B^2}{2\mu_0}\right) - \nabla\cdot\frac{\vec E\times\vec B}{\mu_0}$.
4. c) Prvi del drži delno: iz $\vec B = 0$ sledi $\nabla\times\vec E = 0$, zato lokalno obstaja potencial. Časovna stalnost pa ne sledi: četrta enačba da $\varepsilon_0\,\partial\vec E/\partial t = -\vec j$.
5. Protiprimer je krogelno simetrično razelektrevanje v prevodni tekočini: $\vec B = 0$, $\vec E$ pa s časom pojema. V območju brez tokov je $\vec E$ res stalen v času. Trditev kot celota ne drži.

## Drugače: Z analogijo

**Knjigovodstvo naboja.** Predstavljaj si skladišče z vhodom in izhodom. Dokler blaga v njem ni ne več ne manj, zadošča, da šteješ tovornjake: kolikor jih pride, toliko jih odide. To je stari Amperov zakon. Ko se zaloga polni, se računa ne ujemata več, razen če v knjige vpišeš še *prirastek zaloge*. Premikalni tok je ta postavka. Vsota »promet + prirastek zaloge« je povsod enaka, tudi tam, kjer se ne pelje noben tovornjak.

**Dva zobnika.** Faradayev zakon in četrta enačba sta kot zobnika, ki poganjata drug drugega. Sprememba $\vec B$ zavrtinči $\vec E$, sprememba $\vec E$ zavrtinči $\vec B$. V statiki se nobeden ne vrti in polji sta ločeni. Če odstraniš člen s premikalnim tokom, odstraniš enega od zobnikov in motnja se po praznem prostoru ne prenaša več.

**Meja analogije.** Zobnika se vrtita zaporedno, prvi požene drugega. Pri valu v praznem prostoru $\vec E$ ne nastane pred $\vec B$: polji se spreminjata hkrati in obe izvirata iz istih nabojev in tokov.

## Drugače: Uporaba v stroki

**Raziskave ledu in tal.** Radar oddaja kratek val v led in meri zakasnitev odmeva od skalne podlage. Z $\varepsilon_r \approx 3{,}17$ za led potuje val s hitrostjo $c/\sqrt{3{,}17} \approx 1{,}68 \cdot 10^8\,\mathrm{m/s}$; odmev po $10\,\mathrm{\mu s}$ pomeni približno $840\,\mathrm m$ ledu. V vlažni glini s prevodnimi raztopinami isti radar seže precej plitveje.

**Elektrotehnika.** Pri $50\,\mathrm{Hz}$ je vdorna globina v bakru $9{,}2\,\mathrm{mm}$, zato sredica zelo debelega vodnika malo prispeva k prevajanju. Pri višjih frekvencah vodnike delijo na tanke izolirane žice. Indukcijska peč isti pojav izkoristi: segreva tanko plast ob površini obdelovanca.

**Telekomunikacije.** Pri mikrovalovih teče tok po površini, zato dobro vodi tudi plastičen valovod s kovinsko prevleko, debelo nekaj vdornih globin. Če je naprava velika proti valovni dolžini, napetost in tok nista več enaka po vsej dolžini voda, treba je računati z valovi.

**Fizikalni laboratorij.** Kovinsko ohišje zaduši hitro spremenljiva zunanja polja, počasna magnetna polja pa gredo skozenj. Zato občutljive meritve proti omrežnemu brnenju poleg bakrene škatle potrebujejo še oklep iz snovi z velikim $\mu_r$.

## Drugače: Bolj natančno

**Kako hitro prevodnik izgubi prostorski naboj.** V homogeni snovi s stalnima $\varepsilon$ in $\sigma$ da kontinuitetna enačba $\frac{\partial\varrho_{\mathrm{pr}}}{\partial t} = -\frac{\sigma}{\varepsilon}\varrho_{\mathrm{pr}}$, torej

$$\varrho_{\mathrm{pr}}(t) = \varrho_{\mathrm{pr}}(0)\,\mathrm e^{-\sigma t/\varepsilon}$$

Za morsko vodo je $\varepsilon/\sigma \approx 1{,}5 \cdot 10^{-10}\,\mathrm s$. Pri kovinah bi račun dal čas okoli $10^{-19}\,\mathrm s$, ki pa nima pomena: krajši je od časa med trki elektronov, zato zveza $\vec j = \sigma\vec E$ s stalno $\sigma$ tam ne velja.

**Ali je Poyntingov vektor enoličen?** Izrek določa $\nabla\cdot\vec S$, zato bi lahko $\vec S$ prišteli rotor poljubnega polja. Pretok skozi *zaprto* ploskev se ne bi spremenil. Lokalno razlago podpira to, da je $\vec E\times\vec B/(\mu_0c^2)$ gostota gibalne količine polja.

**Takojšen potencial v Coulombovi umeritvi.** Potencial $\varphi$ v njej sledi trenutni razporeditvi naboja po vsem prostoru. To ne nasprotuje končni hitrosti svetlobe: potenciala nista merljiva, člen $-\partial\vec A/\partial t$ pa poskrbi, da se *polji* $\vec E$ in $\vec B$ zaradi spremembe vira spremenita šele z zakasnitvijo $r/c$.

## Preveri se

? Med ploščama kondenzatorja v praznem prostoru je polje $\vec E$, ki med polnjenjem narašča. Študentka zapiše $\varepsilon_0\,\partial\vec E/\partial t$. Kaj ta izraz opisuje?
- Gostoto toka elektronov, ki tečejo skozi režo.
~ V praznem prostoru med ploščama ni nabojev, ki bi tekli.
+ Gostoto premikalnega toka, ki ustvarja magnetno polje enako kot prevodni tok.
- Gostoto toka vezanih nabojev v snovi med ploščama.
~ Ta je $\partial\vec P/\partial t$ in v praznem prostoru je nič.
- Gostoto moči, ki se med ploščama spreminja v toploto.
~ Enota izraza je $\mathrm{A/m^2}$; toplota v praznem prostoru ne nastaja.
> Med ploščama ni nabojev, spremenljivo polje pa v četrti Maxwellovi enačbi nastopa na istem mestu kot $\vec j$.

? Razvrsti primere od najmanjše do največje vdorne globine.
1. baker pri $10\,\mathrm{GHz}$
2. baker pri $1\,\mathrm{MHz}$
3. baker pri $50\,\mathrm{Hz}$
4. morska voda pri $1\,\mathrm{MHz}$
5. morska voda pri $100\,\mathrm{Hz}$
> $\delta \propto 1/\sqrt{\sigma\omega}$. Po vrsti so globine $0{,}65\,\mathrm{\mu m}$; $65\,\mathrm{\mu m}$; $9{,}2\,\mathrm{mm}$; $0{,}24\,\mathrm m$ in $24\,\mathrm m$. Prevodnost bakra je več kot desetmilijonkrat večja od prevodnosti morske vode.

? Mikrovalovi padajo pravokotno na debelo kovinsko steno. Steno zamenjamo s kovino, ki ima štirikrat večjo prevodnost, frekvenca ostane enaka. Kaj se zgodi z vdorno globino in z močjo, ki jo stena vpije? Obe kovini sta dobra prevodnika z $\mu_r = 1$.
- Globina se razpolovi, vpita moč se podvoji.
~ Večja prevodnost zmanjša potrebno $E$ na površini. Pri danem površinskem toku je izgub manj, ne več.
+ Obe se razpolovita.
- Globina se zmanjša na četrtino, vpita moč se ne spremeni.
~ V formuli za $\delta$ je koren, zato je faktor $2$; vpita moč je sorazmerna z $R_s$ in se spremeni.
- Globina se podvoji, vpita moč se razpolovi.
~ V boljši prevodnik val vdre manj globoko.
> $\delta \propto \sigma^{-1/2}$ in $R_s = \dfrac{1}{\sigma\delta} \propto \sigma^{-1/2}$; vpiti delež je $4R_s/Z_0$.

? Graf kaže električno polje med ploščama kondenzatorja v praznem prostoru. Ploščina plošče je $0{,}010\,\mathrm{m^2}$, $\varepsilon_0 = 8{,}854 \cdot 10^{-12}\,\mathrm{A\,s/(V\,m)}$. Kolikšen tok teče po dovodnem vodniku ob času $2\,\mathrm{ms}$, v mikroamperih?
:::risba graf
opis: Električno polje v odvisnosti od časa. Do 1 ms je stalno 1, med 1 in 3 ms enakomerno naraste na 5, nato je stalno 5. Enota na navpični osi je sto tisoč voltov na meter.
x: 0 .. 5 | 1 | t (ms)
y: 0 .. 6 | 1 | E (10^5 V/m)
črta: 0; 1 -> 1; 1 -> 3; 5 -> 5; 5 | modra debelo
:::
= 17,7 | 0,3
~ 13,3 | Polje si delil s časom: $3 \cdot 10^5/2\,\mathrm{ms}$. Potrebuješ strmino grafa.
~ 0 | Tok je nič na vodoravnih delih grafa; pri $2\,\mathrm{ms}$ polje narašča.
~ 22,1 | Vzel si končno vrednost $5 \cdot 10^5$ namesto spremembe $4 \cdot 10^5$.
> Strmina je $4 \cdot 10^5/(2 \cdot 10^{-3}) = 2 \cdot 10^8$ (v $\mathrm{V/(m\,s)}$), tok $8{,}854 \cdot 10^{-12} \cdot 0{,}010 \cdot 2 \cdot 10^8 \approx 1{,}77 \cdot 10^{-5}$ (v $\mathrm A$).

? Vdorna globina v bakru je pri $50\,\mathrm{Hz}$ enaka $9{,}2\,\mathrm{mm}$. Kolikšna je pri $5\,\mathrm{kHz}$, v milimetrih?
= 0,92 mm | 0,01
~ 0,092 | Pozabil si na koren: $\delta \propto 1/\sqrt\nu$, ne $1/\nu$.
~ 92 | Zvezo si obrnil. Pri višji frekvenci je vdorna globina manjša.
~ 9,2 | Vdorna globina je odvisna od frekvence.
> Frekvenca je $100$-krat večja, koren je $10$, zato je $\delta = 9{,}2/10 = 0{,}92$ (v $\mathrm{mm}$).

:::simboli
\vec E | električna poljska jakost | \vec E = -\nabla\varphi - \frac{\partial\vec A}{\partial t} | V/m
E | velikost električne poljske jakosti | | V/m
\vec B | gostota magnetnega polja | \vec B = \nabla\times\vec A | T
\vec D | gostota električnega polja | \vec D = \varepsilon_0\vec E + \vec P | A\,s/m^2
\vec H | magnetna poljska jakost | \vec H = \frac{\vec B}{\mu_0} - \vec M | A/m
H | velikost magnetne poljske jakosti | | A/m
\vec P | električna polarizacija snovi | | A\,s/m^2
\vec M | magnetizacija | | A/m
\vec E_1, \vec E_2 | električni poljski jakosti na obeh straneh meje | | V/m
\vec B_1, \vec B_2 | gostoti magnetnega polja na obeh straneh meje | | T
\vec D_1, \vec D_2 | gostoti električnega polja na obeh straneh meje | | A\,s/m^2
\vec H_1, \vec H_2 | magnetni poljski jakosti na obeh straneh meje | | A/m
\varrho | gostota naboja | | A\,s/m^3
\varrho_{\mathrm{pr}} | gostota prostega naboja | | A\,s/m^3
\vec j | gostota toka | | A/m^2
\vec j_{\mathrm{pr}} | gostota prostega toka | \vec j_{\mathrm{pr}} = \sigma\vec E | A/m^2
j_D | gostota premikalnega toka | j_D = \varepsilon_0\frac{\partial E}{\partial t} | A/m^2
j_x | gostota toka v kovini | | A/m^2
j_0 | amplituda gostote toka na površini kovine | j_0 = \frac{2\sqrt2H_0}{\delta} | A/m^2
\sigma_q | površinska gostota prostega naboja | | A\,s/m^2
\vec K | gostota prostega površinskega toka | | A/m
\hat n | enotska normala iz snovi 1 v snov 2 | | –
Q | naboj v zaprti ploskvi | | A\,s
\Delta Q | naboj, ki steče skozi merilnik | | A\,s
I | tok | | A
S | ploščina plošče | | m^2 | pri energiji velikost Poyntingovega vektorja
\vec S | Poyntingov vektor | \vec S = \vec E\times\vec H | W/m^2
w | gostota energije polja | w = \frac{1}{2}\vec E\cdot\vec D + \frac{1}{2}\vec H\cdot\vec B | J/m^3
P | moč skozi ploskev | | W
\varepsilon_0 | influenčna konstanta | | A\,s/(V\,m)
\mu_0 | indukcijska konstanta | | V\,s/(A\,m)
\varepsilon | dielektričnost snovi | \varepsilon = \varepsilon_r\varepsilon_0 | A\,s/(V\,m)
\mu | permeabilnost snovi | \mu = \mu_r\mu_0 | V\,s/(A\,m)
\sigma | specifična prevodnost | | S/m
c | hitrost svetlobe v praznem prostoru | c = \frac{1}{\sqrt{\mu_0\varepsilon_0}} | m/s
\vec k | valovni vektor | | m^{-1}
k | valovno število | k = \frac{\omega}{v} | m^{-1} | v prevodniku kompleksno
\omega | krožna frekvenca | \omega = 2\pi\nu | s^{-1}
\nu | frekvenca | | Hz
\lambda | valovna dolžina | \lambda = \frac{c}{\nu} | m
Z_0 | valovna impedanca praznega prostora | Z_0 = \sqrt{\frac{\mu_0}{\varepsilon_0}} | \Omega
E_x, E_y | prečni komponenti električnega polja | | V/m
E_1, E_2 | amplitudi prečnih komponent | | V/m
E_0 | amplituda komponent krožno polariziranega vala | | V/m
H_0 | amplituda magnetne poljske jakosti vpadnega vala | | A/m
H_y | magnetna poljska jakost v kovini | | A/m
\phi | fazna razlika komponent | | °
\delta | vdorna globina | \delta = \sqrt{\frac{2}{\mu\sigma\omega}} | m
\vec A | vektorski potencial | \vec B = \nabla\times\vec A | T\,m
\varphi | električni potencial | | V
\chi | umeritvena funkcija | | T\,m^2
\vec a | element ploskve $\mathrm d\vec a$ | | m^2
\vec l | element poti $\mathrm d\vec l$ | | m
s | razdalja od osi | | m
z | lega v smeri širjenja | | m
h | globina pod gladino | | m
t | čas | | s
\Delta E | sprememba električnega polja | | V/m
\Delta t | trajanje spremembe | | s
d | znak za diferencial | | | v Primeru 3 razmik plošč
e | osnova naravnih logaritmov | | –
i | imaginarna enota | | –
:::

<<RACUN
vrednost: 1/sqrt(8.8541878188*10^(-12)*1.25663706127*10^(-6))/10^8 | 2.99792
vrednost: sqrt(1.25663706127*10^(-6)/(8.8541878188*10^(-12))) | 376.73
vrednost: 6000/(0.3*10^(-3))/10^7 | 2
vrednost: 8.8542*2*0.25 | 4.427
vrednost: 4.427*3/10 | 1.328
vrednost: 299.792/1575.42 | 0.19029
vrednost: sqrt(1.0*10^(-13)*376.73)*10^6 | 6.138
vrednost: pi*0.03^2*1000 | 2.8274
vrednost: 8*2.8274 | 22.62
vrednost: 2*pi*10^7*20*8.8542*10^(-12) | 0.011127
vrednost: 0.0111265*400*2.8274 | 12.584
vrednost: sqrt(22.619^2+12.584^2) | 25.884
vrednost: 0.025884/(2*pi*0.03) | 0.13732
vrednost: 1/2*20*8.8542*10^(-12)*400^2*pi*0.03^2*0.005*10^10 | 2.0028
vrednost: 1.25664*10^(-6)*0.025884^2*0.005/(16*pi)*10^14 | 8.375
vrednost: 8.375*10^(-14)/(2.0028*10^(-10))*10^4 | 4.182
vrednost: 100/ln(100) | 21.715
vrednost: 1/(pi*1.25664*10^(-6)*4.29*21.715^2) | 125.2
vrednost: 2*pi*125.2*74*8.8542*10^(-12)/4.29*10^7 | 1.2015
vrednost: sqrt(1.678*10^(-8)/(pi*50*1.25664*10^(-6)))*1000 | 9.220
vrednost: sqrt(1.678*10^(-8)/(pi*10^10*1.25664*10^(-6)))*10^7 | 6.5195
vrednost: sqrt(1/(pi*100*1.25664*10^(-6)*4.29)) | 24.30
vrednost: sqrt(1/(pi*10^6*1.25664*10^(-6)*4.29)) | 0.2430
vrednost: sqrt(2000/376.73) | 2.3041
vrednost: 1.678*10^(-8)/(6.5195*10^(-7)) | 0.025738
vrednost: 2*0.025738*2.3041^2 | 0.27328
vrednost: 4*0.025738/376.73*10^4 | 2.7328
integral: exp(-2*z) | z | 0 | oo | 1/2
odvod: B*x*y/2 | x | B*y/2
vrednost: (100*pi*0.3/(2*2.99792*10^8))^2*10^14 | 2.4708
vrednost: (2*pi*6.4*10^7*0.3/(2*2.99792*10^8))^2 | 0.04048
vrednost: 2.99792/sqrt(3.17) | 1.6838
vrednost: 1.6838*10^8*10*10^(-6)/2 | 841.9
vrednost: 74*8.8542*10^(-12)/4.29*10^10 | 1.527
vrednost: 8.854*0.01*2 | 0.17708
vrednost: exp(-2) | 0.1353
vrednost: 9.2/sqrt(5000/50) | 0.92
>>
