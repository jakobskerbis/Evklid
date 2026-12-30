---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Februarja 1922 sta Otto Stern in Walther Gerlach v Frankfurtu preverjala drzno napoved Bohrove teorije: da se vrtilna količina atoma v prostoru ne more obrniti kamorkoli. Curek srebrovih atomov sta poslala med pola magneta z močno nehomogenim poljem. Vsak atom je majhen magnet, zato ga tako polje odkloni. Klasično bi pričakovali razmazano liso, ker so magneti obrnjeni naključno. Na steklu sta zagledala *dve* ločeni sledi.

Izid sta imela za potrditev Bohra. V resnici se z vrtilno količino iz prejšnje lekcije ne ujema: ta ima $2l + 1$ projekcij, kar je vedno *liho* število. Dveh sledi z njo ni mogoče dobiti. Šele leta 1925 sta Uhlenbeck in Goudsmit elektronu pripisala lastno vrtilno količino, **spin**.

Danes isti pojav uporablja vsaka preiskava z magnetno resonanco. Z njim iščejo tudi podtalnico, pri čemer za magnet služi kar Zemlja.

## Razlaga

### Dve sledi in kaj je v njih

V polju, ki se spreminja predvsem v smeri $z$, na atom z magnetnim momentom $\vec\mu$ deluje sila $F_z = \mu_z\,\frac{\partial B_z}{\partial z}$. Odklon torej izmeri projekcijo $\mu_z$. Kateri izid pristane zgoraj, je odvisno od predznaka gradienta. Srebro je dobra izbira: atom je električno nevtralen, vrtilna količina zaradi gibanja elektronov okrog jedra je v osnovnem stanju nič in ostane magnetni moment enega nesparjenega elektrona.

:::risba skica
opis: Shema poskusa. Iz peči na levi pride vodoraven curek atomov, gre med pola magneta in se razcepi na dva enako močna curka. Zgornji zadene zaslon više, spodnji niže. Na sredini zaslona ni zadetkov.
območje: 0; 0 .. 12; 6
enota: 24
pravokotnik: 0,3; 2,4 .. 1,7; 3,6 | siva
napis: 1; 1,9 | peč | sredina
pravokotnik: 3,6; 3,9 .. 7; 4,9 | modra ozadje
pravokotnik: 3,6; 1,1 .. 7; 2,1 | oranžna ozadje
napis: 5,3; 5,4 | magnet | sredina
črta: 1,7; 3 -> 4; 3 | debelo
črta: 4; 3 -> 7; 3,3 -> 10,4; 4,3 | modra debelo
črta: 4; 3 -> 7; 2,7 -> 10,4; 1,7 | oranžna debelo
črta: 10,4; 0,8 -> 10,4; 5,2 | siva debelo
napis: 11,2; 4,3 | +ħ/2 | sredina
napis: 11,2; 1,7 | −ħ/2 | sredina
napis: 10,4; 5,6 | zaslon | sredina
podnapis: Stern-Gerlachov poskus
:::

Zgornji curek lahko pošljemo še skozi drug tak magnet, zasukan v drugo smer. Preden prebereš naprej, v skici napovej, kaj pokaže zaporedje $z$, $x$, $z$. Potem zadnjega obrni v smer $-z$ in napovej, kaj spremeni vmesni magnet. Na koncu sestavi svojo verigo.

:::skica veriga-analizatorjev/veriga
opis: Interaktivna skica. Atomi, izbrani v smeri +z, gredo posamič skozi verigo analizatorjev, ki prepustijo le izid plus vzdolž svoje osi. Učenec pred vsakim poskusom napove izid. V zaporedju z, x, z da zadnji analizator plus pri približno polovici atomov, ki pridejo do njega. Skozi en sam analizator v smeri −z ne pride noben atom, z vmesnim analizatorjem x približno četrtina. Šest analizatorjev v korakih po 30 stopinj prepusti približno 66 odstotkov, osemnajst v korakih po 10 stopinj približno 87. Ob izmerjenem deležu je izračunani. Učenec lahko analizatorje vstavlja, odstranjuje in vrti.
:::

Napravo, ki curek razdeli po smeri $z$, imenujmo **analizator** $z$. Še več pove zaporedje analizatorjev. Iz prvega vzamemo le zgornji curek in ga pošljemo v naslednjega:

| zaporedje | delež zgoraj na zadnjem |
|---|---|
| $z$, nato $z$ | $100\,\%$ |
| $z$, nato $x$ | $50\,\%$ |
| $z$, nato $x$, nato $z$ | $50\,\%$ |

Prva vrstica pokaže, da je izid ponovljiv. Tretja preseneti: atomi so bili glede na $z$ že izbrani, po meritvi $x$ pa od te izbire ne ostane nič. Projekciji na $z$ in $x$ nista hkrati določeni.

### Prostor z dvema razsežnostma

Projekcija spina na dano os ima dva mogoča izida, $+\frac{\hbar}{2}$ in $-\frac{\hbar}{2}$. Stanje zato opišeta dve kompleksni števili.

**Definicija.** Spinsko stanje delca s spinom $\frac{1}{2}$ je **spinor**

$$\chi = \begin{pmatrix}a\\ b\end{pmatrix} = a\,\chi_\uparrow + b\,\chi_\downarrow$$

$$\lvert a\rvert^2 + \lvert b\rvert^2 = 1$$

Pri meritvi $S_z$ je $\lvert a\rvert^2$ verjetnost za $+\frac{\hbar}{2}$, $\lvert b\rvert^2$ pa za $-\frac{\hbar}{2}$. Namesto integrala $\int\varphi^*\psi\,\mathrm dx$ imamo vsoto $\varphi^\dagger\chi$, kjer $\varphi^\dagger$ pomeni vrstico s konjugiranima komponentama. Pričakovana vrednost je $\langle A\rangle = \chi^\dagger\hat A\chi$. Skupni fazni faktor ničesar merljivega na samem delcu ne spremeni.

Če štejemo še gibanje, ima elektron dve valovni funkciji, $\psi_\uparrow(\vec r)$ in $\psi_\downarrow(\vec r)$. Tu nas zanima samo spin.

### Paulijeve matrike

Za spin zahtevamo iste komutatorje kot za vsako vrtilno količino: $[\hat S_x, \hat S_y] = \mathrm i\hbar\hat S_z$ in krožno naprej. Izrek o lestvici iz prejšnje lekcije je uporabil samo te komutatorje in dopustil tudi polcela števila. Dve projekciji pomenita $2s + 1 = 2$, torej $s = \frac{1}{2}$. Velikost je

$$\hat S^2 = \hbar^2s(s + 1) = \frac{3}{4}\hbar^2$$

Matrika $\hat S_z$ je diagonalna z $\pm\frac{\hbar}{2}$. Lestvična operatorja dasta $\hat S_+\chi_\downarrow = \hbar\chi_\uparrow$, $\hat S_-\chi_\uparrow = \hbar\chi_\downarrow$, v drugih dveh primerih nič. Iz $\hat S_x = \frac{1}{2}(\hat S_+ + \hat S_-)$ in $\hat S_y = \frac{1}{2\mathrm i}(\hat S_+ - \hat S_-)$ sledi $\hat S_j = \frac{\hbar}{2}\sigma_j$ s **Paulijevimi matrikami**

$$\sigma_x = \begin{pmatrix}0 & 1\\ 1 & 0\end{pmatrix}$$

$$\sigma_y = \begin{pmatrix}0 & -\mathrm i\\ \mathrm i & 0\end{pmatrix}$$

$$\sigma_z = \begin{pmatrix}1 & 0\\ 0 & -1\end{pmatrix}$$

Z množenjem preveriš njihove lastnosti:

- so hermitske, vsota diagonalnih členov (**sled**) je nič, lastni vrednosti sta $\pm1$;
- $\sigma_x^2 = \sigma_y^2 = \sigma_z^2 = 1$ (enotska matrika);
- $\sigma_x\sigma_y = \mathrm i\sigma_z = -\sigma_y\sigma_x$ in krožno naprej: različni matriki ob zamenjavi vrstnega reda spremenita predznak, pravimo, da **antikomutirata**.

**Spin ni vrtenje kroglice.** Polcelih projekcij gibanje v prostoru ne more dati, ker mora biti tam valovna funkcija po polnem krogu ista. Tudi številke ne gredo skupaj: enakomerna krogla z maso elektrona in polmerom $2{,}8\,\mathrm{fm}$ bi za vrtilno količino $\frac{\hbar}{2}$ na ekvatorju potrebovala približno $170$-kratno hitrost svetlobe. Kljub temu je spin prava vrtilna količina. Če v prosto obešeni železni palici obrnemo spine, se palica zavrti, ker se *skupna* vrtilna količina ohrani.

### Meritev vzdolž poljubne osi

Naj os določa enotski vektor $\vec n$ s kotoma $\vartheta$ (od osi $z$) in $\varphi$ (okrog nje). Projekciji spina nanj pripada $\frac{\hbar}{2}\sigma_n$, kjer je

$$\sigma_n = n_x\sigma_x + n_y\sigma_y + n_z\sigma_z = \begin{pmatrix}\cos\vartheta & \mathrm e^{-\mathrm i\varphi}\sin\vartheta\\ \mathrm e^{\mathrm i\varphi}\sin\vartheta & -\cos\vartheta\end{pmatrix}$$

**Izrek.** Lastni vrednosti $\sigma_n$ sta $\pm1$ za vsako os. K vrednosti $+1$ sodi spinor

$$\chi_{\vec n} = \begin{pmatrix}\cos\frac{\vartheta}{2}\\ \mathrm e^{\mathrm i\varphi}\sin\frac{\vartheta}{2}\end{pmatrix}$$

in v tem stanju je $\langle\vec S\rangle = \frac{\hbar}{2}\vec n$.

**Dokaz.** V $\sigma_n^2$ se mešani členi uničijo, ker matrike antikomutirajo, ostane $n_x^2 + n_y^2 + n_z^2 = 1$. Lastni vrednosti sta zato lahko le $\pm1$, in ker je njuna vsota (vsota diagonale) nič, nastopita obe. Zgornja komponenta $\sigma_n\chi_{\vec n}$ je $\cos\vartheta\cos\frac{\vartheta}{2} + \sin\vartheta\sin\frac{\vartheta}{2} = \cos\frac{\vartheta}{2}$, spodnja podobno. Za povprečja izračunamo $\langle\sigma_z\rangle = \cos^2\frac{\vartheta}{2} - \sin^2\frac{\vartheta}{2} = \cos\vartheta$ ter $\langle\sigma_x\rangle + \mathrm i\langle\sigma_y\rangle = 2a^*b = \mathrm e^{\mathrm i\varphi}\sin\vartheta$. $\blacksquare$

Vsak spinor lahko do skupne faze zapišemo v tej obliki. Za *vsako* stanje spina $\frac{1}{2}$, ki ga opiše en sam spinor, torej obstaja smer, v kateri je izid zanesljivo $+\frac{\hbar}{2}$. Če je delec pripravljen v smeri $z$ in merimo pod kotom $\vartheta$, je

$$P_+ = \cos^2\frac{\vartheta}{2}$$

$$P_- = \sin^2\frac{\vartheta}{2}$$

:::risba graf
opis: Verjetnost za izid plus v odvisnosti od kota med smerjo priprave in smerjo meritve. Krivulja pade z 1 pri 0 stopinjah prek 0,5 pri 90 na 0 pri 180 stopinjah. Izbrani kot je {t}, verjetnost je {(1+cos(t*pi/180))/2:.3}.
x: 0 .. 180 | 30 | kot (°)
y: 0 .. 1,1 | 0,25 | verjetnost
drsnik: t | 0 .. 180 | 5 | 60 | kot med osema v stopinjah
f: (cos(x*pi/360))^2 | modra debelo
točka: t; (cos(t*pi/360))^2 | | desno | oranžna
podnapis: Pri kotu {t}° je verjetnost {(1+cos(t*pi/180))/2:.3}
:::

:::premisli
Spin $\frac{1}{2}$ je pripravljen v smeri $+z$. Pri meritvi projekcije na os pod kotom $60^\circ$ glede na $z$ je povprečje izidov $\frac{\hbar}{2}\cos60^\circ = \frac{\hbar}{4}$. Kaj pokaže posamezna meritev in s kolikšno verjetnostjo?
---
Posamezna meritev da $+\frac{\hbar}{2}$ ali $-\frac{\hbar}{2}$, nikoli $\frac{\hbar}{4}$. Verjetnosti sta $\cos^230^\circ = \frac{3}{4}$ in $\frac{1}{4}$. Povprečje je $\frac{3}{4}\cdot\frac{\hbar}{2} - \frac{1}{4}\cdot\frac{\hbar}{2} = \frac{\hbar}{4}$, prav toliko kot klasična projekcija. S klasičnim magnetom se torej ujema povprečje, ne pa posamezni izid.
:::

### Zasuk za polni krog

Zasuk stanja za kot $\alpha$ okrog osi $\vec n$ opiše matrika $\mathrm e^{-\mathrm i\alpha\sigma_n/2}$. Ker je $\sigma_n^2 = 1$, se eksponentna vrsta razdeli na sode in lihe člene:

$$U = \cos\frac{\alpha}{2} - \mathrm i\,\sigma_n\sin\frac{\alpha}{2}$$

Vektor $\langle\vec S\rangle$ se zasuka za $\alpha$, spinor pa vsebuje *polovični* kot. Pri $\alpha = 360^\circ$ je $U = -1$: vsa povprečja so kot na začetku, spinor pa ima nasprotni predznak. Prvotni je šele po $720^\circ$.

Na posameznem delcu je predznak nemerljiva skupna faza. Če pa zavrtimo le enega od dveh delnih valov in ju združimo, se interferenca obrne. Leta 1975 sta to z nevtroni v interferometru izmerili dve skupini, Rauchova in Wernerjeva.

### Magnetni moment in precesija

Spinu pripada magnetni moment, sorazmeren z njim: $\vec\mu = \gamma\vec S$. Faktor $\gamma$ je **giromagnetno razmerje**. Pri elektronu ga pišemo

$$\gamma_e = -g_e\,\frac{e_0}{2m_e}$$

z **g-faktorjem** $g_e = 2{,}00232$. Za tirno gibanje je ustrezni faktor $1$; spin je pri isti vrtilni količini torej približno dvakrat močnejši magnet. Projekcija momenta elektrona je skoraj natanko en **Bohrov magneton** $\mu_B = \frac{e_0\hbar}{2m_e} = 9{,}27401 \cdot 10^{-24}\,\mathrm{J/T}$. Za protone v vodi je $\frac{\gamma}{2\pi} = 42{,}5764\,\mathrm{MHz/T}$.

V polju $B$ vzdolž osi $z$ je

$$\hat H = -\gamma B\hat S_z = -\frac{\hbar\omega_0}{2}\sigma_z$$

$$\omega_0 = \gamma B$$

Lastni stanji sta $\chi_\uparrow$ in $\chi_\downarrow$ z energijama $\mp\frac{1}{2}\hbar\omega_0$. Druga stanja se s časom spreminjajo: vsaka komponenta dobi svojo fazo,

$$\chi(t) = \begin{pmatrix}a\,\mathrm e^{\mathrm i\omega_0t/2}\\ b\,\mathrm e^{-\mathrm i\omega_0t/2}\end{pmatrix}$$

Verjetnosti za $S_z$ se ne spremenijo, produkt $a^*b$ pa dobi faktor $\mathrm e^{-\mathrm i\omega_0t}$. Vektor $\langle\vec S\rangle$ zato pri stalnem kotu $\vartheta$ kroži okrog polja s krožno frekvenco $\lvert\omega_0\rvert$. To je **Larmorjeva precesija**. Pri pozitivnem $\gamma$ kroži v negativni smeri glede na polje, pri elektronu v pozitivni. Frekvenca ni odvisna od kota.

### Resonanca

Spin, ki je ob $t = 0$ v stanju $\chi_\uparrow$, v stalnem polju tam ostane. Obrnemo ga s šibkim poljem $B_1$, pravokotnim na $B$, ki se vrti v smeri precesije s krožno frekvenco $\omega$. Naj bo $\omega_1 = \gamma B_1$ in $\gamma > 0$.

**Izpeljava.** V sistemu, ki se vrti skupaj s poljem $B_1$, to polje miruje. Precesija okrog $z$ ima v tem sistemu krožno frekvenco $\omega_0 - \omega$ namesto $\omega_0$, zato je Hamiltonov operator

$$\hat H' = -\frac{\hbar}{2}\left[(\omega_0 - \omega)\sigma_z + \omega_1\sigma_x\right] = -\frac{\hbar\Omega}{2}\sigma_n$$

$$\Omega = \sqrt{(\omega_0 - \omega)^2 + \omega_1^2}$$

To je precesija okrog nagnjene osi z $n_x = \omega_1/\Omega$. Iz formule za zasuk preberemo spodnjo komponento, $\mathrm i\,n_x\sin\frac{\Omega t}{2}$, in dobimo **Rabijevo formulo** za verjetnost obrata:

$$P_\downarrow = \frac{\omega_1^2}{\Omega^2}\,\sin^2\frac{\Omega t}{2}$$

$\blacksquare$

Ob **resonanci** $\omega = \omega_0$ se spin obrne popolnoma, pa naj bo $B_1$ še tako šibek; potrebuje le dovolj časa. To velja, dokler zanemarimo vračanje v ravnovesje (relaksacijo). Sunek z $\omega_1t = \pi$ imenujemo **sunek $\pi$**, sunek z $\omega_1t = \frac{\pi}{2}$ pa **sunek $\frac{\pi}{2}$**; ta spin zasuka v ravnino $xy$.

:::risba graf
opis: Verjetnost obrata v odvisnosti od odmika frekvence, merjenega v enotah omega 1, pri trajanju {t} sunka pi. Pri začetni vrednosti 1 je na sredini vrh z višino 1, prvi ničli sta pri odmiku približno 1,73 na vsaki strani, stranska vrhova sta nizka.
x: -6 .. 6 | 1 | (ω − ω₀)/ω₁
y: 0 .. 1,1 | 0,25 | verjetnost obrata
drsnik: t | 0,2 .. 3 | 0,2 | 1 | trajanje v enotah sunka π
f: (sin(pi*t*sqrt(1+x^2)/2))^2/(1+x^2) | modra debelo
podnapis: Trajanje: {t} sunka π
:::

Preizkusi, kaj se zgodi na sredini in kaj ob strani, ko trajanje podvojiš. Pri dvojnem trajanju je spin ob resonanci spet v začetnem stanju.

Po sunku $\frac{\pi}{2}$ se povprečni moment vrti v ravnini $xy$ in v tuljavi ob vzorcu inducira napetost s frekvenco $\omega_0$. To je signal **jedrske magnetne resonance** (NMR). Pri nesparjenih elektronih govorimo o **elektronski paramagnetni resonanci** (EPR). Elektroni v molekuli polje ob jedru malo zaslonijo, zato imajo enaka jedra na različnih mestih malo različne frekvence.

### Dva spina

Dva spina $\frac{1}{2}$ skupaj opišemo v prostoru s štirimi razsežnostmi; bazna stanja so $\uparrow\uparrow$, $\uparrow\downarrow$, $\downarrow\uparrow$, $\downarrow\downarrow$, pri čemer prva puščica pripada prvemu delcu. Skupni spin je $\hat{\vec S} = \hat{\vec S}_1 + \hat{\vec S}_2$. Operatorji različnih delcev komutirajo, zato za vsoto veljajo isti komutatorji in ista lestvica.

**Izrek.** Skupni spin dveh spinov $\frac{1}{2}$ je $S = 1$ (**triplet**, tri stanja) ali $S = 0$ (**singlet**, eno stanje).

**Dokaz.** Stanje $\uparrow\uparrow$ ima $M = 1$, največ, kar je mogoče, zato je vrh lestvice z $S = 1$. Nanj delujemo z $\hat S_- = \hat S_{1-} + \hat S_{2-}$; ta da $\hbar(\downarrow\uparrow + \uparrow\downarrow)$, z normiranjem

$$\chi_{1,0} = \frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$$

Naslednji korak da $\downarrow\downarrow$. Ostane eno stanje, ortogonalno na vsa tri:

$$\chi_{0,0} = \frac{1}{\sqrt 2}(\uparrow\downarrow - \downarrow\uparrow)$$

Ima $M = 0$, $\hat S_+$ in $\hat S_-$ pa ga preslikata v nič, zato je $S = 0$. $\blacksquare$

| stanje | $S, M$ | pri zamenjavi |
|---|---|---|
| $\uparrow\uparrow$ | $1, 1$ | enako |
| $\chi_{1,0}$ | $1, 0$ | enako |
| $\downarrow\downarrow$ | $1, -1$ | enako |
| $\chi_{0,0}$ | $0, 0$ | nasproten predznak |

Stanji z $M = 0$ se ločita le po predznaku, vendar sta različni: v singletu sta si izida *vzdolž katerekoli iste osi* nasprotna, v $\chi_{1,0}$ pa pri osi $x$ vedno enaka.

Energija dveh spinov je pogosto sorazmerna s skalarnim produktom $\hat{\vec S}_1\cdot\hat{\vec S}_2$. Iz $\hat S^2 = \hat S_1^2 + \hat S_2^2 + 2\hat{\vec S}_1\cdot\hat{\vec S}_2$ dobimo

$$\hat{\vec S}_1\cdot\hat{\vec S}_2 = \frac{\hbar^2}{2}\left[S(S + 1) - \frac{3}{2}\right]$$

torej $+\frac{\hbar^2}{4}$ v tripletu in $-\frac{3\hbar^2}{4}$ v singletu.

**Splošno pravilo.** Vrtilni količini $j_1$ in $j_2$ se sestavita v $J = \lvert j_1 - j_2\rvert, \dots, j_1 + j_2$ s korakom $1$, vsaka vrednost nastopi enkrat. Število stanj se ujema: $\sum_J(2J + 1) = (2j_1 + 1)(2j_2 + 1)$. Elektron z $l = 1$ in spinom $\frac{1}{2}$ ima tako $J = \frac{3}{2}$ ali $J = \frac{1}{2}$, skupaj $4 + 2 = 6$ stanj.

:::premisli
Dva spina $\frac{1}{2}$ sta v stanju $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$; puščici kažeta projekciji prvega in drugega na os $z$. Ker je pri vsaki meritvi vzdolž $z$ en spin gor in drugi dol, se zdi, da je skupni spin nič. Zakaj ni?
---
Nič je le projekcija na os $z$. Skupni spin je $S = 1$ z velikostjo $\sqrt 2\,\hbar$, tako kot pri vrtilni količini z $l = 1$ in $m = 0$. Če oba spina izmerimo vzdolž $x$, sta vedno enaka: stanje je v tej bazi, do faze, $\frac{1}{\sqrt 2}(\rightarrow\rightarrow - \leftarrow\leftarrow)$. Pri singletu bi bila nasprotna tudi vzdolž $x$.
:::

### Enaki delci

Elektronov ne moremo označiti in jim slediti. Zamenjava dveh zato ne sme spremeniti ničesar merljivega: valovna funkcija se pomnoži s faznim faktorjem. Dvakratna zamenjava vrne začetno funkcijo, zato je faktor lahko le $+1$ ali $-1$.

**Paulijevo načelo.** Celotna valovna funkcija enakih delcev s polcelim spinom (**fermionov**: elektroni, protoni, nevtroni) pri zamenjavi poljubnih dveh spremeni predznak. Pri delcih s celim spinom (**bozonih**) ostane enaka.

V nerelativistični kvantni mehaniki je to privzetek, potrjen s poskusi. Posledica: če bi bila dva neodvisna elektrona v istem stanju s krajem in spinom vred, bi bila antisimetrična funkcija $\psi_a(1)\psi_b(2) - \psi_b(1)\psi_a(2)$ nič. Eno krajevno stanje zato sprejme največ dva elektrona, in to v singletu.

Pri dveh elektronih se funkcija z določenim skupnim spinom razcepi na krajevni in spinski del:

- *singlet* (antisimetričen spin) zahteva simetričen krajevni del;
- *triplet* (simetričen spin) zahteva antisimetričen krajevni del, ki je pri $\vec r_1 = \vec r_2$ nič.

Kadar se krajevni funkciji prekrivata, sta si elektrona v tripletu zato praviloma bolj narazen kot v singletu iz istih dveh funkcij. Za jamo s širino $L$ in stanji $n = 1$, $n = 2$ da račun $\sqrt{\langle(x_1 - x_2)^2\rangle} \approx 0{,}41L$ v tripletu in $0{,}20L$ v singletu. Razlika ne izvira iz sile med spinoma, temveč iz simetrije. Ker se elektrona električno odbijata, imata stanji različni energiji. Temu pravimo **izmenjalna sklopitev**.

## Rešeni primeri

V primerih so $h = 6{,}62607 \cdot 10^{-34}\,\mathrm{J\,s}$, $k_B = 1{,}38065 \cdot 10^{-23}\,\mathrm{J/K}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$; za protone v vodi je $\frac{\gamma}{2\pi} = 42{,}5764\,\mathrm{MHz/T}$.

### Primer 1 (lažji): kam kaže spinor

Spin je v stanju $\chi = \frac{1}{5}\begin{pmatrix}3\\ 4\mathrm i\end{pmatrix}$. Kolikšne so verjetnosti za $+\frac{\hbar}{2}$ pri meritvi vzdolž osi $z$, $x$ in $y$? V katero smer kaže $\langle\vec S\rangle$?

**Podatki:** $a = 0{,}6$, $b = 0{,}8\mathrm i$
**Iščemo:** $P_+$ za tri osi, smer $\vec n$

:::formula
$\langle\sigma_x\rangle = 2\,\mathrm{Re}(a^*b)$, $\quad \langle\sigma_y\rangle = 2\,\mathrm{Im}(a^*b)$, $\quad \langle\sigma_z\rangle = \lvert a\rvert^2 - \lvert b\rvert^2$, $\quad P_+ = \dfrac{1 + \langle\sigma\rangle}{2}$
:::

**Rešitev:**

1. Vsota kvadratov je $0{,}36 + 0{,}64 = 1$, stanje je normirano.
2. Za os $z$ je $P_+ = 0{,}36$, ker je to kar $\lvert a\rvert^2$.
3. $a^*b = 0{,}48\mathrm i$, zato je $\langle\sigma_x\rangle = 0$ in $\langle\sigma_y\rangle = 0{,}96$. Izida sta $\pm1$, zato iz povprečja dobimo verjetnosti $P_+ = 0{,}50$ za $x$ in $P_+ = 0{,}98$ za $y$.
4. Smer je $\vec n = (0; 0{,}96; -0{,}28)$. Dolžina je $\sqrt{0{,}96^2 + 0{,}28^2} = 1$, kot mora biti.
5. Odgovor: verjetnosti so $36\,\%$ za $z$, $50\,\%$ za $x$ in $98\,\%$ za $y$. Spin kaže skoraj vzdolž osi $y$, $106^\circ$ od osi $z$.

### Primer 2: protoni pod zemljo in v tomografu

Pri iskanju podtalnice na tleh položijo zanko in s tokom vzbudijo protone v vodi, za polje $B$ pa poskrbi Zemlja. (a) Na danem kraju je polje $48{,}0\,\mathrm{\mu T}$ (izbrana vrednost). S katero frekvenco mora nihati tok? (b) Kolikšna je frekvenca v tomografu z $1{,}50\,\mathrm T$? (c) Za koliko je v tomografu pri $37\,\mathrm{^\circ C}$ v nižjem stanju več protonov kot v višjem? Izrazi z deležem vseh.

**Podatki:** $B = 48{,}0\,\mathrm{\mu T}$ in $1{,}50\,\mathrm T$, $T = 310{,}15\,\mathrm K$, $\gamma/(2\pi) = 42{,}5764\,\mathrm{MHz/T}$
**Iščemo:** $\nu$, $p$

:::formula
$\nu = \dfrac{\gamma}{2\pi}B$, $\quad p = \dfrac{N_\uparrow - N_\downarrow}{N_\uparrow + N_\downarrow} = \tanh\dfrac{h\nu}{2k_BT}$
:::

**Rešitev:**

1. (a) $\nu = 42{,}5764 \cdot 10^6 \cdot 48{,}0 \cdot 10^{-6} \approx 2044$ (v $\mathrm{Hz}$), v slišnem območju.
2. (b) $\nu = 42{,}5764 \cdot 1{,}50 \approx 63{,}86$ (v $\mathrm{MHz}$).
3. (c) Zasedenosti sta v razmerju $\mathrm e^{h\nu/(k_BT)}$, od tod formula s $\tanh$. Eksponent je zelo majhen:
   $$\frac{h\nu}{k_BT} = \frac{6{,}62607 \cdot 10^{-34} \cdot 6{,}386 \cdot 10^7}{1{,}38065 \cdot 10^{-23} \cdot 310{,}15} \approx 9{,}88 \cdot 10^{-6}$$
4. Pri tako majhnem argumentu je $\tanh u \approx u$, zato je $p \approx 4{,}94 \cdot 10^{-6}$.
5. Odgovor: frekvenci sta $2{,}04\,\mathrm{kHz}$ in $63{,}9\,\mathrm{MHz}$. Presežek je le približno $5$ na milijon protonov. Signal kljub temu zaznamo, ker je protonov ogromno: v kubičnem milimetru vode približno $6{,}6 \cdot 10^{19}$. V Zemljinem polju je presežek še približno $30\,000$-krat manjši, zato zanka zajame velike prostornine.

### Primer 3 (izpitna raven): sunek, ki izbere vodo

V tomografu s $\nu_0 = 63{,}86\,\mathrm{MHz}$ ima glavnina protonov v maščobi za $3{,}5\,\mathrm{ppm}$ nižjo frekvenco od protonov v vodi. Z vrtečim se poljem s stalno amplitudo, ki je v resonanci z vodo, želimo protone v vodi obrniti s sunkom $\pi$. Vsi so na začetku v stanju $\uparrow$, relaksacijo zanemarimo. (a) Kolikšen je razmik frekvenc $\Delta\nu$? (b) Sunek naj traja $1{,}00\,\mathrm{ms}$ in naj bo to za vodo sunek $\frac{\pi}{2}$. Kolikšno polje $B_1$ potrebujemo? (c) Za selektivni sunek $\pi$ zahtevamo, da so protoni v maščobi na koncu spet v stanju $\uparrow$. Kolikšna sta najmanjši čas in pripadajoči $B_1$?

**Podatki:** $\nu_0 = 63{,}86\,\mathrm{MHz}$, zamik $3{,}5 \cdot 10^{-6}$, $\gamma/(2\pi) = 42{,}5764\,\mathrm{MHz/T}$
**Iščemo:** $\Delta\nu$, $B_1$, $t$

:::formula
$P_\downarrow = \dfrac{\nu_1^2}{\nu_2^2}\,\sin^2(\pi\nu_2t)$, $\quad \nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2}$, $\quad \nu_1 = \dfrac{\gamma B_1}{2\pi}$
:::

**Rešitev:**

1. (a) $\Delta\nu = 3{,}5 \cdot 10^{-6} \cdot 63{,}86 \cdot 10^6 \approx 223{,}5$ (v $\mathrm{Hz}$).
2. (b) Sunek $\frac{\pi}{2}$ pomeni $2\pi\nu_1t = \frac{\pi}{2}$, torej $\nu_1 = \dfrac{1}{4t} = 250\,\mathrm{Hz}$ in $B_1 = \dfrac{250}{42{,}5764 \cdot 10^6} \approx 5{,}87 \cdot 10^{-6}$ (v teslah). To je približno dvestopetdesettisočkrat manj od glavnega polja.
3. (c) Za vodo je $\nu_1t = \frac{1}{2}$, da je sinus enak $1$. Za maščobo mora biti $\nu_2t$ celo število. Prvo, ki je večje od $\frac{1}{2}$, je $1$.
4. Zahtevi delimo: $\nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2} = 2\nu_1$, zato je $\nu_1 = \dfrac{\Delta\nu}{\sqrt 3} \approx 129{,}0\,\mathrm{Hz}$.
5. Čas je $t = \dfrac{1}{2 \cdot 129{,}0} \approx 3{,}87 \cdot 10^{-3}$ (v sekundah), polje pa $B_1 = \dfrac{129{,}0}{42{,}5764 \cdot 10^6} \approx 3{,}03 \cdot 10^{-6}$ (v teslah).
6. Odgovor: razmik je $224\,\mathrm{Hz}$, za sunek $\frac{\pi}{2}$ v eni milisekundi potrebujemo $5{,}87\,\mathrm{\mu T}$. Selektivni sunek $\pi$ traja vsaj $3{,}87\,\mathrm{ms}$ pri $3{,}03\,\mathrm{\mu T}$. Krajši in močnejši sunek $\pi$ te vrste bi delno obrnil tudi protone v maščobi.

### Primer 4 – zdaj ti: vodik v medzvezdnem oblaku

V osnovnem stanju vodika sta spina elektrona in protona sklopljena z energijo $\frac{A}{\hbar^2}\,\hat{\vec S}_1\cdot\hat{\vec S}_2$, $A > 0$. Prehod med tripletom in singletom ima frekvenco $1420{,}406\,\mathrm{MHz}$. Kolikšna je valovna dolžina? Kolikšno je pri $100\,\mathrm K$ v termičnem ravnovesju razmerje med številom atomov v tripletu in v singletu?

**Podatki:** $\nu = 1420{,}406\,\mathrm{MHz}$, $T = 100\,\mathrm K$
**Iščemo:** $\lambda$, $N_1/N_0$

:::formula
$\Delta E = A = h\nu$, $\quad \lambda = \dfrac{c}{\nu}$, $\quad \dfrac{N_1}{N_0} = 3\,\mathrm e^{-h\nu/(k_BT)}$
:::

**Rešitev:**

1. Energiji sta $\frac{A}{4}$ v tripletu in $-\frac{3A}{4}$ v singletu, razlika je natanko $A$. Triplet je višji.
2. Triplet ima tri stanja, singlet eno. Od tod faktor $3$ pred Boltzmannovim faktorjem.
3. Naprej sam: izračunaj $\lambda$ in razmerje.

:::premisli
Triplet osnovnega stanja vodika je za $h\nu$ z $\nu = 1420{,}406\,\mathrm{MHz}$ nad singletom; $h/k_B = 4{,}7992 \cdot 10^{-11}\,\mathrm{K\,s}$. Kolikšna je valovna dolžina prehoda in kolikšno je pri $100\,\mathrm K$ v ravnovesju razmerje števila atomov v tripletu in singletu?
---
$\lambda = 2{,}99792 \cdot 10^8/(1{,}420406 \cdot 10^9) \approx 0{,}2111$ (v metrih), torej $21\,\mathrm{cm}$. Eksponent je $4{,}7992 \cdot 10^{-11} \cdot 1{,}420406 \cdot 10^9/100 \approx 6{,}8 \cdot 10^{-4}$, zato je razmerje $3 \cdot 0{,}99932 \approx 2{,}998$. Skoraj tri četrtine atomov so v zgornjem stanju tudi v mrzlem oblaku, zato oblak seva. S to črto radijski teleskopi merijo razporeditev in gibanje vodika v galaksiji.
:::

## Pogoste napake

- **»Elektron je kroglica, ki se vrti okrog svoje osi.«** Polcele vrtilne količine vrtenje v prostoru ne da. Spin je lastnost delca kot masa in naboj; velikost $\sqrt{3}\,\hbar/2$ se ne more spremeniti, spremeni se le stanje, ki pove smer.
- **Kot namesto polovičnega kota.** Verjetnost je $\cos^2\frac{\vartheta}{2}$, ne $\cos^2\vartheta$. Preizkus: pri nasprotni smeri, $\vartheta = 180^\circ$, mora biti nič.
- **»Spin $x$ gor in spin $z$ gor sta neodvisni lastnosti.«** Stanje $x$ gor je superpozicija obeh stanj $z$. Ne gre za mešanico atomov, od katerih ima polovica $z$ gor: vzdolž $x$ da ta mešanica $50\,\%$, superpozicija pa $100\,\%$.
- **»Stanje $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$ ima $S = 0$.«** Nič je $M$. Singlet ima predznak minus.
- **»Paulijevo načelo je sila, ki odriva elektrone.«** Je zahteva za simetrijo valovne funkcije. Energijska razlika med singletom in tripletom izvira iz električnega odboja pri različnih razporeditvah.

## Povzetek

- **Spin $\frac{1}{2}$:** stanje je spinor z dvema komponentama, projekciji na vsako os sta $\pm\frac{\hbar}{2}$.
- **Paulijeve matrike:** $\hat S_j = \frac{\hbar}{2}\sigma_j$, $\sigma_j^2 = 1$, $\sigma_x\sigma_y = \mathrm i\sigma_z$.
- **Meritev pod kotom $\vartheta$:**

$$P_+ = \cos^2\frac{\vartheta}{2}$$

- **Zasuk** za $360^\circ$ spinorju spremeni predznak, povprečij ne.
- **Magnetni moment** $\vec\mu = \gamma\vec S$; spin elektrona ima $g_e \approx 2$.
- **Precesija** ima krožno frekvenco $\omega_0 = \gamma B$ (po velikosti), neodvisno od kota.
- **Resonanca:** ob $\omega = \omega_0$ sunek z $\omega_1t = \pi$ spin obrne popolnoma.
- **Dva spina** dasta triplet ($S = 1$, simetričen) in singlet ($S = 0$, antisimetričen).
- **Paulijevo načelo:** valovna funkcija enakih fermionov je antisimetrična.

## Za izpit

Znati moraš povedati:

- kaj v Stern-Gerlachovem poskusu pomenita dve sledi in kaj pokaže zaporedje $z$, $x$, $z$;
- Paulijeve matrike, njihovo izpeljavo iz lestvičnih operatorjev in lastnosti;
- lastne vrednosti in spinor za poljubno os ter verjetnost pod kotom $\vartheta$;
- izpeljavo Larmorjeve precesije in Rabijeve formule;
- izpeljavo tripleta in singleta ter vrednosti $\hat{\vec S}_1\cdot\hat{\vec S}_2$;
- Paulijevo načelo in posledico za dva elektrona.

### Naloga 1

V bakrovem(II) acetatu monohidratu sta v isti molekuli dva iona bakra, vsak z enim nesparjenim elektronom. Spina sta sklopljena z energijo $\frac{\mathcal J}{\hbar^2}\,\hat{\vec S}_1\cdot\hat{\vec S}_2$, kjer je $\mathcal J/(hc) = 293\,\mathrm{cm^{-1}}$ (vrednost iz meritev magnetne susceptibilnosti). Velja $k_B/(hc) = 0{,}695035\,\mathrm{cm^{-1}/K}$. (a) Poišči nivoje in degeneracije. (b) Kolikšen delež molekul je v tripletu pri $298{,}15\,\mathrm K$ in kolikšen pri $77\,\mathrm K$? (c) Dodamo homogeno polje $B$ v smeri $z$. Kako se nivoji spremenijo? (d) Pri katerem polju bi bilo najnižje stanje tripleta enako globoko kot singlet? V oceni vzemi $g = 2{,}00$ in $\mu_B/(hc) = 0{,}466864\,\mathrm{cm^{-1}/T}$.

**Rešitev:**

1. (a) Triplet ima energijo $+\frac{\mathcal J}{4}$ in degeneracijo $3$, singlet $-\frac{3\mathcal J}{4}$ in degeneracijo $1$. Razmik je $\mathcal J$, osnovno stanje je singlet.
2. (b) Z $x = \mathcal J/(k_BT)$ je delež v tripletu $\dfrac{3\,\mathrm e^{-x}}{1 + 3\,\mathrm e^{-x}}$.
3. Pri $298{,}15\,\mathrm K$ je $x = \dfrac{293}{0{,}695035 \cdot 298{,}15} \approx 1{,}414$, delež je $\dfrac{0{,}7296}{1{,}7296} \approx 0{,}422$.
4. Pri $77\,\mathrm K$ je $x \approx 5{,}475$ in delež približno $0{,}0124$.
5. (c) Polje deluje na skupni spin z energijo $g\mu_BBM$; z $\hat S^2$ in $\hat S_z$ ta člen komutira, zato lastna stanja ostanejo. Singlet in stanje $M = 0$ se ne premakneta, stanji $M = \pm1$ se premakneta za $\pm g\mu_BB$.
6. (d) Pogoj je $g\mu_BB = \mathcal J$, torej $B = \dfrac{293}{2{,}00 \cdot 0{,}466864} \approx 314\,\mathrm T$.
7. Odgovor: pri sobni temperaturi je v tripletu $42\,\%$ molekul, pri $77\,\mathrm K$ le $1{,}2\,\%$. Snov z ohlajanjem postaja skoraj nemagnetna, čeprav ima nesparjene elektrone. Polje $314\,\mathrm T$ daleč presega laboratorijske magnete s stalnim poljem.

### Naloga 2

(a) Curek atomov s spinom $\frac{1}{2}$ zapusti analizator $z$ v stanju $\uparrow$. Sledi mu $N$ analizatorjev, vsak zasukan za $180^\circ/N$ glede na prejšnjega, tako da je zadnji obrnjen v smer $-z$. Iz vsakega prepustimo le zgornji curek. Kolikšen delež pride skozi pri $N = 1$, $2$, $6$ in $18$ ter pri zelo velikem $N$? (b) Elektron je ob $t = 0$ v stanju $\uparrow$. Polje $1{,}00\,\mathrm{mT}$ leži v ravnini $xz$ pod kotom $45^\circ$ proti osema. Kolikšna je največja verjetnost, da ga najdemo v stanju $\downarrow$, in kdaj je prvič dosežena? Uporabi $\lvert\gamma_e\rvert/(2\pi) = 28{,}025\,\mathrm{GHz/T}$.

**Rešitev:**

1. (a) Na vsakem analizatorju je kot med smerjo stanja in osjo $\frac{\pi}{N}$, verjetnost prehoda je $\cos^2\frac{\pi}{2N}$. Dogodki si sledijo, zato se verjetnosti množijo:
   $$P = \left(\cos\frac{\pi}{2N}\right)^{2N}$$
2. Vrednosti so $0$; $0{,}250$; $0{,}660$ in $0{,}872$.
3. Pri velikem $N$ je $\cos u \approx 1 - \frac{u^2}{2}$, zato je $P \approx 1 - \dfrac{\pi^2}{4N}$, kar gre proti $1$.
4. (b) Spin precedira okrog osi $\vec n = \frac{1}{\sqrt 2}(1, 0, 1)$. Iz formule za zasuk je spodnja komponenta po velikosti $n_x\sin\frac{\omega_0t}{2}$, zato je
   $$P_\downarrow = \frac{1}{2}\sin^2\frac{\omega_0t}{2}$$
5. Frekvenca je $28{,}025\,\mathrm{MHz}$, obhodni čas $35{,}68\,\mathrm{ns}$. Največja vrednost $\frac{1}{2}$ je dosežena po polovici obhoda, pri $17{,}8\,\mathrm{ns}$.
6. Preizkus s sliko: zasuk za $180^\circ$ okrog osi na sredini med $z$ in $x$ preslika $z$ v $x$. Za spin v smeri $x$ je verjetnost za $\downarrow$ res $\frac{1}{2}$.
7. Odgovor: z enim samim analizatorjem ne pride skozi nič, z osemnajstimi $87\,\%$. Meritev torej stanja ne le prebere, temveč ga tudi spremeni: z dovolj gostimi koraki in izbiro izida ga zavrtimo iz $+z$ v $-z$. V delu (b) je največja verjetnost $50\,\%$, prvič po $17{,}8\,\mathrm{ns}$.

### Naloga 3

a) Dokaži, da za poljuben enotski vektor $\vec n$ velja $\sigma_n^2 = 1$, in iz tega izpelji lastne vrednosti projekcije spina. b) Izpelji vrednosti $\hat{\vec S}_1\cdot\hat{\vec S}_2$ v tripletu in singletu. c) Natančno navedi Paulijevo načelo in z njim pokaži, da sta dva elektrona v istem krajevnem stanju v singletu. d) Utemelji, ali drži: »Zasuk za $360^\circ$ spina ne spremeni, zato negativni predznak nima merljivih posledic.«

**Rešitev:**

1. a) $\sigma_n^2 = \sum_jn_j^2\sigma_j^2 + \sum_{j<k}n_jn_k(\sigma_j\sigma_k + \sigma_k\sigma_j)$. Prva vsota je $1$, druga nič, ker različni matriki antikomutirata.
2. Iz $\sigma_n\chi = \lambda\chi$ sledi $\lambda^2 = 1$. Sled matrike je nič in je vsota lastnih vrednosti, torej sta to $+1$ in $-1$. Projekciji sta $\pm\frac{\hbar}{2}$.
3. b) Skupni spin kvadriramo: $\hat S^2 = \hat S_1^2 + \hat S_2^2 + 2\hat{\vec S}_1\cdot\hat{\vec S}_2$, kjer sta prva dva člena po $\frac{3}{4}\hbar^2$. Pri $S = 1$ je $\frac{1}{2}\left(2 - \frac{3}{2}\right)\hbar^2 = \frac{1}{4}\hbar^2$, pri $S = 0$ pa $-\frac{3}{4}\hbar^2$.
4. c) Celotna valovna funkcija enakih fermionov pri zamenjavi dveh delcev, s krajem in spinom vred, spremeni predznak. Krajevni del $\psi_a(\vec r_1)\psi_a(\vec r_2)$ je simetričen, zato mora biti spinski antisimetričen. Med štirimi stanji dveh spinov je tak samo singlet.
5. d) Prvi del drži za povprečja na zasukanem delcu. Sklep pa ne drži: če zasukamo le en delni val, je vsota $\chi_1 + \chi_2$ po zasuku $\chi_1 - \chi_2$. Mešani člen v verjetnosti spremeni predznak, kar pokaže interferometer.

## Drugače: Z analogijo

Kdor pozna polarizirano svetlobo, pozna že skoraj ves račun. Polarizator prepusti delež $\cos^2\delta$ svetlobe, polarizirane pod kotom $\delta$. Tri lastnosti se ponovijo, »nič pri« pa pomeni kot, pri katerem skozi ne pride nič:

| | svetloba | spin $\frac{1}{2}$ |
|---|---|---|
| delež | $\cos^2\delta$ | $\cos^2\frac{\vartheta}{2}$ |
| nič pri | $90^\circ$ | $180^\circ$ |
| vmesni filter | odpre pot | odpre pot |

Med prekrižana polarizatorja vstavi tretjega pod kotom $45^\circ$. Od svetlobe, ki jo prepusti prvi, pride skozi oba naslednja $\frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$. Prav tolikšen delež atomov pride skozi analizator $x$ med nasprotnima analizatorjema $z$.

Od kod polovični kot? Linearni polarizaciji *gor* in *dol* sta ista polarizacija, saj val tako ali tako niha v obe smeri. Pri spinu sta gor in dol najbolj različni stanji. Nabor linearnih polarizacij je zato zbran v polovici kroga, spinske smeri v eni ravnini pa zavzamejo cel krog.

Kje analogija odpove: foton je bozon s spinom $1$ in brez mase, polarizator pa ga lahko absorbira. Analizator atome razdeli v dva curka in ne absorbira nobenega. Pri običajnem merjenju svetlobe štejemo veliko fotonov naenkrat, zato $\cos^2\delta$ vidimo kot gladko pojemanje svetlosti, pri atomih pa kot verjetnost za vsakega posebej.

## Drugače: Uporaba v stroki

**Določanje zgradbe molekul.** Zaslonjenost jeder z elektroni premakne resonance za nekaj milijonink. Pri protonih v organskih molekulah je razpon večinoma do približno $12\,\mathrm{ppm}$; iz lege črt kemik prebere, v kakšni okolici so vodikovi atomi. Sosednji spini črto še razcepijo, ker so lahko gor ali dol.

**Slikanje v medicini.** Polju dodajo gradient, zato je Larmorjeva frekvenca odvisna od kraja. Iz frekvenc in faz signala izračunajo sliko. Kontrast ne nastane le zaradi količine vode, temveč tudi zaradi hitrosti, s katero se spini v različnih tkivih vračajo v ravnovesje.

**Podtalnica in podnebje.** Meritev iz Primera 2 zazna vodo do globine nekaj deset metrov, v dobrih razmerah tudi čez sto metrov, brez vrtanja. Signal prihaja neposredno iz vodikovih jeder, zato loči vodo od suhe kamnine. Uporabljali so jo tudi pri iskanju vode v ledenikih in nezamrznjenih plasti med trajno zamrznjenimi tlemi.

**Radikali.** EPR zazna molekule z nesparjenim elektronom. Pri frekvenci $9{,}5\,\mathrm{GHz}$ je resonanca prostega elektrona pri $0{,}339\,\mathrm T$. Tako ugotavljajo dozo sevanja, ki so jo prejeli zobna sklenina ali fosili, in spremljajo radikale v kemijskih reakcijah.

**Kisik v ozračju.** Molekula $\mathrm{O_2}$ ima v osnovnem stanju dva nesparjena elektrona v tripletu, zato je paramagnetna. Spin tripleta je sklopljen z vrtenjem molekule; prehodi med tako nastalimi podnivoji pri približno $60\,\mathrm{GHz}$ satelitom omogočajo merjenje temperature zraka na različnih višinah.

## Drugače: Bolj natančno

**Splošni produkt.** Za vektorja $\vec a$ in $\vec b$ iz števil je

$$(\vec a\cdot\vec\sigma)(\vec b\cdot\vec\sigma) = \vec a\cdot\vec b + \mathrm i\,\vec\sigma\cdot(\vec a \times \vec b)$$

V tej eni zvezi so vse lastnosti Paulijevih matrik. Z enotsko matriko vred sestavljajo bazo: vsako hermitsko matriko velikosti $2 \times 2$ zapišemo kot $q + \vec w\cdot\vec\sigma$ z realnimi števili. Vsak sistem z dvema stanjema zato lahko računamo kot spin v navideznem polju.

**Prehod v vrteči se sistem.** Polje $B_1$, ki se vrti v negativni smeri, da

$$\hat H = -\frac{\hbar}{2}\left[\omega_0\sigma_z + \omega_1(\sigma_x\cos\omega t - \sigma_y\sin\omega t)\right]$$

Vstavimo $\chi = \mathrm e^{\mathrm i\omega t\sigma_z/2}\eta$. Odvod faktorja prispeva člen $+\frac{\hbar\omega}{2}\sigma_z$, zasuk okrog $z$ pa oklepaj spremeni v $\sigma_x$. Za $\eta$ ostane $\hat H'$ iz razlage. Rabijeva formula je za vrteče se polje natančna. V praksi $B_1$ niha v eni smeri; razstavimo ga na dve nasprotno vrteči se polji s polovično amplitudo. Tisto, ki se vrti napačno, je daleč od resonance in ga pri $\omega_1 \ll \omega_0$ zanemarimo.

**Povprečna razdalja enakih delcev.** Za normirani ortogonalni realni funkciji $\psi_a$ in $\psi_b$ je

$$\langle(x_1 - x_2)^2\rangle_\pm = \langle x^2\rangle_a + \langle x^2\rangle_b - 2\langle x\rangle_a\langle x\rangle_b \mp 2x_{ab}^2$$

kjer je $x_{ab} = \int\psi_ax\psi_b\,\mathrm dx$, zgornji predznak pa velja za simetrični krajevni del. Za jamo je $x_{ab} = -\frac{16L}{9\pi^2}$, znan iz uvodne lekcije. Če se funkciji nikjer ne prekrivata, je $x_{ab} = 0$ in razlike ni: elektrona v oddaljenih atomih smemo obravnavati kot ločena.

**Od kod zveza med spinom in simetrijo.** V relativistični kvantni teoriji polja sledi iz splošnih zahtev, med drugim iz tega, da vplivi ne potujejo hitreje od svetlobe in da ima energija spodnjo mejo.

## Preveri se

? Tri od naštetih stanj dveh spinov $\frac{1}{2}$ pripadajo istemu skupnemu spinu. Katero ne sodi zraven?
- $\uparrow\uparrow$
~ To je vrh tripleta, S = 1 in M = 1.
- $\frac{1}{\sqrt 2}(\uparrow\downarrow + \downarrow\uparrow)$
~ Projekcija je nič, skupni spin pa je 1: dobimo ga iz vrha z enim korakom navzdol.
+ $\frac{1}{\sqrt 2}(\uparrow\downarrow - \downarrow\uparrow)$
- $\downarrow\downarrow$
~ To je dno tripleta, S = 1 in M = −1.
> Stanje z minusom je singlet, $S = 0$. Edino pri zamenjavi delcev spremeni predznak.

? Protoni v vodi so v stalnem magnetnem polju, vrteče se polje $B_1$ je v resonanci. Graf kaže verjetnost, da je proton obrnjen. Kolikšno je $B_1$ v mikroteslah? Za protone je $\gamma/(2\pi) = 42{,}58\,\mathrm{MHz/T}$.
:::risba graf
opis: Verjetnost obrata v odvisnosti od časa v milisekundah. Krivulja začne pri nič, doseže 1 pri 2 milisekundah, spet nič pri 4, 1 pri 6 in nič pri 8 milisekundah.
x: 0 .. 9 | 1 | t (ms)
y: 0 .. 1,1 | 0,25 | verjetnost obrata
f: (sin(pi*x/4))^2 | modra debelo
:::
= 5,87 | 0,06
~ 11,7 | Čas do prvega obrata je polovica obhoda; cel obhod traja 4 ms.
~ 36,9 | Krožno frekvenco si delil z γ/(2π). Pri tem podatku sodi v račun frekvenca 250 Hz.
~ 2,94 | Obhodni čas si vzel 8 ms. Spin je spet v začetnem stanju že po 4 ms.
> Obhod traja $4\,\mathrm{ms}$, zato je $\nu_1 = 250\,\mathrm{Hz}$ in $B_1 = 250/(42{,}58 \cdot 10^6) \approx 5{,}87 \cdot 10^{-6}$ (v teslah).

? Srebrovi atomi v osnovnem stanju dajo v Stern-Gerlachovem poskusu dve sledi. Kaj je vzrok?
- Polovica atomov ima pozitiven, polovica negativen naboj.
~ Atomi so nevtralni; magnetno polje bi ione odklonilo tudi brez gradienta.
- Elektroni krožijo v dveh smereh okrog jedra, v pozitivni in negativni.
~ Tirna vrtilna količina je v osnovnem stanju nič; sicer pa bi dala liho število sledi.
- Magnet atome naključno zavrti, dokler niso vsi vzporedni ali nasprotni polju.
~ Klasični magnet bi v polju precediral pri stalnem kotu in dal zvezno porazdelitev odklonov.
+ Projekcija spina nesparjenega elektrona na smer gradienta ima samo dva mogoča izida.
> Dve sledi pomenita $2s + 1 = 2$, torej $s = \frac{1}{2}$.

? Spin je pripravljen v smeri $+z$. Študent računa verjetnost za $+\frac{\hbar}{2}$ vzdolž osi pod kotom $60^\circ$: »(1) Stanje v smeri osi je $\left(\cos\frac{\vartheta}{2}, \sin\frac{\vartheta}{2}\right)$. (2) Začetno stanje je $(1, 0)$. (3) Prekrivanje je $\cos\vartheta = 0{,}5$. (4) Verjetnost je kvadrat, $0{,}25$.« Kateri korak je napačen?
- Korak (1): v spinorju mora biti cel kot $\vartheta$.
~ Polovični kot je pravilen; pri 180° mora dati stanje (0, 1).
- Korak (2): stanje v smeri $+z$ je $(0, 1)$.
~ (1, 0) je spin gor, (0, 1) spin dol.
+ Korak (3): prekrivanje je $\cos\frac{\vartheta}{2}$.
- Korak (4): prekrivanja ne kvadriramo.
~ Verjetnost je kvadrat absolutne vrednosti prekrivanja.
> Pravilno je $\cos^230^\circ = 0{,}75$. Vrednost $0{,}5$ je povprečje $\langle\sigma_n\rangle$, ne prekrivanje.

? Razvrsti korake preprostega poskusa z jedrsko magnetno resonanco od prvega do zadnjega.
1. Vzorec postaviš v močno stalno polje; nižje stanje postane malo bolj zasedeno.
2. Na vzorcu v polju poiščeš Larmorjevo frekvenco protonov in nanjo nastaviš oddajnik.
3. Kratek sunek $\frac{\pi}{2}$ zasuka povprečni magnetni moment v ravnino, pravokotno na polje.
4. Po koncu sunka vrteči se moment v tuljavi inducira pojemajočo napetost.
5. S Fourierovo transformacijo iz napetosti dobiš spekter.
> Brez razlike v zasedenosti iz prvega koraka bi bil povprečni moment nič in sunek ne bi imel česa zasukati.

:::simboli
\vec S | vektor spina | | J\,s
\hat S_x, \hat S_y, \hat S_z, \hat S_j | operatorji komponent spina | \hat S_j = \frac{\hbar}{2}\sigma_j | J\,s
\hat S | operator spina | \hat S^2 = \hat S_x^2 + \hat S_y^2 + \hat S_z^2 | J\,s
\hat S_+, \hat S_- | operatorja zviševanja in zniževanja | \hat S_\pm = \hat S_x \pm \mathrm i\hat S_y | J\,s
s | kvantno število spina enega delca | | –
S | kvantno število skupnega spina | | –
M | kvantno število projekcije skupnega spina | | –
\chi | spinor | | –
\chi_\uparrow, \chi_\downarrow | spin gor in spin dol vzdolž osi z | | –
\chi_{\vec n} | spin gor vzdolž osi n | | –
\chi_{1,0} | tripletno stanje z $M = 0$ | | –
\chi_{0,0} | singlet | | –
a, b | komponenti spinorja | | –
\sigma_x, \sigma_y, \sigma_z | Paulijeve matrike | | –
\sigma_n | Paulijeva matrika za smer n | \sigma_n = n_x\sigma_x + n_y\sigma_y + n_z\sigma_z | –
\sigma | ena od Paulijevih matrik | | –
\vec\sigma | vektor Paulijevih matrik | | –
\vec n | enotski vektor osi | | –
n_x, n_y, n_z | komponente enotskega vektorja | | –
\vartheta | kot od osi z | | –
\varphi | kot okrog osi z | | –
\alpha | kot zasuka | | –
U | matrika zasuka | U = \mathrm e^{-\mathrm i\alpha\sigma_n/2} | –
P, P_+, P_-, P_\downarrow | verjetnost | | –
\vec\mu | magnetni moment | \vec\mu = \gamma\vec S | J/T
\mu_B | Bohrov magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
\gamma | giromagnetno razmerje | | s^{-1}\,T^{-1}
\gamma_e | giromagnetno razmerje elektrona | \gamma_e = -g_e\frac{e_0}{2m_e} | s^{-1}\,T^{-1}
g_e | g-faktor elektrona | | –
e_0 | osnovni naboj | | C
m_e | masa elektrona | | kg
B | gostota magnetnega polja | | T
B_1 | amplituda vrtečega se polja | | T
\omega_0 | Larmorjeva krožna frekvenca | \omega_0 = \gamma B | s^{-1}
\omega | krožna frekvenca vrtečega se polja | | s^{-1}
\omega_1 | hitrost obračanja ob resonanci | \omega_1 = \gamma B_1 | s^{-1}
\Omega | krožna frekvenca v vrtečem se sistemu | \Omega = \sqrt{(\omega_0 - \omega)^2 + \omega_1^2} | s^{-1}
\nu | frekvenca | \nu = \frac{\gamma B}{2\pi} | s^{-1}
\nu_1 | frekvenca obračanja ob resonanci | \nu_1 = \frac{\gamma B_1}{2\pi} | s^{-1}
\nu_2 | frekvenca obračanja ob odmiku od resonance | \nu_2 = \sqrt{\nu_1^2 + \Delta\nu^2} | s^{-1}
\Delta\nu | razmik frekvenc | | s^{-1}
\hat H | Hamiltonov operator | | J | s črtico: v vrtečem se sistemu
\Delta E | razlika energij | | J
A | sklopitvena konstanta spinov elektrona in protona | | J
p | presežek zasedenosti nižjega stanja | | –
N_\uparrow, N_\downarrow | števili jeder v obeh stanjih | | –
N_1, N_0 | števili atomov v tripletu in singletu | | –
N | število analizatorjev | | –
T | temperatura | | K
k_B | Boltzmannova konstanta | | J/K
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
\lambda | valovna dolžina | \lambda = \frac{c}{\nu} | m
t | čas | | s
x | lega | | m
x_1, x_2 | legi delcev | | m
x_{ab} | mešani integral lege | x_{ab} = \int\psi_ax\psi_b\,\mathrm dx | m
L | širina jame | | m
\vec a, \vec b | poljubna vektorja | |
i | imaginarna enota | | –
e | osnova naravnih logaritmov | | –
:::

<<RACUN
vrednost: 1.25*137.035999 | 171.3
vrednost: cos(pi/6)^2 | 0.75
enako: cos(x/2)^2-sin(x/2)^2 | cos(x)
enako: cos(x)*cos(x/2)+sin(x)*sin(x/2) | cos(x/2)
vrednost: 2*0.6*0.8 | 0.96
vrednost: 0.36-0.64 | -0.28
enako: (1+0.96)/2 | 0.98
vrednost: acos(-0.28)*180/pi | 106.26
vrednost: 42.576385*48 | 2043.7
vrednost: 42.576385*1.5 | 63.8646
vrednost: 6.62607*6.38646/(1.380649*310.15)*10^2 | 9.88
vrednost: 9.8824/2 | 4.94
vrednost: 1.5/(48*10^(-6)) | 31250
vrednost: 2*0.99333/18.0153*6.02214/10 | 0.0664
vrednost: 3.5*63.8646 | 223.5
vrednost: 250/42.576385 | 5.872
vrednost: 1.5/(5.8718*10^(-6)) | 255458
vrednost: 223.526/sqrt(3) | 129.05
vrednost: 1000/(2*129.053) | 3.874
vrednost: 129.053/42.576385 | 3.031
vrednost: 299.792458/1420.40575 | 0.21106
vrednost: 4.7992*1.420406/100*10^(-2)*10^4 | 6.8168
vrednost: 3*exp(-6.8169*10^(-4)) | 2.99796
vrednost: 293/(0.695035*298.15) | 1.4139
vrednost: 3*exp(-1.4139)/(1+3*exp(-1.4139)) | 0.4218
vrednost: 293/(0.695035*77) | 5.4748
vrednost: 3*exp(-5.4748)/(1+3*exp(-5.4748)) | 0.01242
vrednost: 293/(2*0.466864) | 313.8
vrednost: cos(pi/4)^4 | 0.25
vrednost: cos(pi/12)^12 | 0.6597
vrednost: cos(pi/36)^36 | 0.8718
vrednost: 1000/28.02495 | 35.68
vrednost: 1000/28.02495/2 | 17.84
vrednost: 6.62607015*9.5/(2.0023193*9.2740101) | 3.38984
vrednost: sqrt(2/3-5/(8*pi^2)-1/2-2*(16/(9*pi^2))^2) | 0.196
vrednost: sqrt(2/3-5/(8*pi^2)-1/2+2*(16/(9*pi^2))^2) | 0.410
enako: (2-3/2)/2 | 1/4
>>
