---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V vakuumski komori na ploščico iz kremena nanašajo tanko kovinsko plast. Ploščica med tem niha in njena frekvenca počasi pada. Iz padca določijo maso plasti, tudi če je debela le nekaj atomov. Frekvenca pove več, če kovina pade na sredino ploščice, kjer je nihanje močno, in skoraj nič, če pade ob rob, kjer ploščica miruje.

V drugem laboratoriju z atomi merijo čas. Stene okrog njih imajo sobno temperaturo in sevajo. Šibko električno polje tega sevanja malenkost premakne nivoje atoma, zato je treba uro popraviti.

Na videz imata poskusa malo skupnega. V obeh pa poznamo rešitev *brez* motnje: nihanje čiste ploščice, stanja osamljenega atoma. Zanima nas, za koliko majhna motnja premakne lastno vrednost. Odgovor ima v obeh primerih enako zgradbo: motnjo povprečimo s **kvadratom nemotene funkcije**.

To je več kot bližnjica. Natančno rešljivih problemov je v kvantni mehaniki malo: jama, oscilator, vodik in še nekaj podobnih. Že helij z dvema elektronoma ni med njimi.

## Razlaga

### Slika z dvema nivojema

Začnimo z najmanjšim zgledom. Sistem ima stanji z energijama $E_1 < E_2$, razmik je $\Delta = E_2 - E_1$. Motnja stanji poveže z realnim številom $w$, samih energij pa neposredno ne spremeni:

$$H = \begin{pmatrix}E_1 & w\\ w & E_2\end{pmatrix}$$

Preden računamo, ugibajmo. V skici nastavi $\Delta$ in $w$, napovej premik zgornjega nivoja in vklopi motnjo. Začni pri $\Delta = 8$ in $w = 3$. Nato $w$ razpolovi: ali se razpolovi tudi premik? Potem postavi $\Delta = 0$. Bo premik zdaj večji ali manjši od $w$? Ob natančnem premiku skica pokaže približka: prvi red je prispevek, sorazmeren z $w$, drugi red z $w^2$. Od kod prideta, izpeljemo v naslednjih razdelkih.

:::skica odriv-nivojev/odriv
opis: Interaktivna skica. Dva nivoja z razmikom Δ povezuje matrični element w, energije so v meV. Učenec nastavi Δ od 0 do 8 in w od 0 do 4, povleče napovedani premik in vklopi motnjo. Pri Δ = 8 in w = 3 se nivoja odrineta za 1,00, drugi red da 1,13. Pri pol manjšem w je premik 0,27, torej malo več kot četrtina. Pri Δ = 6 in w = 4 je premik 2,00, drugi red da 2,67 in je za tretjino previsok. Pri enakih nivojih in w = 1,5 je premik natanko 1,50, drugi red pa bi delil z nič.
:::

Lastni vrednosti matrike $H$ znamo izračunati natančno:

$$E_\pm = \frac{E_1 + E_2}{2} \pm \sqrt{\frac{\Delta^2}{4} + w^2}$$

Na sliki je izhodišče energije na sredini med nivojema.

:::risba graf
opis: Energiji dveh povezanih nivojev v odvisnosti od velikosti motnje. Brez motnje sta pri −0,5 in 0,5. Polni krivulji se z motnjo razmikata, pri vrednosti 1 sta pri −1,12 in 1,12. Črtkani paraboli sta približek; do vrednosti približno 0,3 se skoraj pokrivata s polnima krivuljama, pri 1 sta že pri −1,5 in 1,5.
x: 0 .. 1,1 | 0,2 | w/Δ
y: -1,8 .. 1,8 | 0,5 | energija/Δ
f: sqrt(0,25+x^2) | modra debelo
f: -sqrt(0,25+x^2) | modra debelo
f: 0,5+x^2 | oranžna črtkano
f: -0,5-x^2 | oranžna črtkano
napis: 0,72; 0,62 | natančno | sredina
napis: 0,62; 1,3 | približek | sredina
podnapis: Nivoja se odrivata
:::

Na njej so že skoraj vse misli te lekcije.

- **Nivoja se odrivata.** Spodnji gre dol, zgornji gor.
- **Majhna motnja deluje kvadratno.** Če je $\lvert w\rvert \ll \Delta$, korenu vzamemo prva člena vrste in dobimo premik $\mp w^2/\Delta$. Odločilno je razmerje $w/\Delta$, ne velikost $w$ sama.
- **Pri enakih nivojih deluje linearno.** Če je $\Delta = 0$, je premik $\pm w$. Lastna vektorja sta takrat $\frac{1}{\sqrt 2}(1, \pm1)$: stanji sta popolnoma pomešani, ne glede na to, kako majhen je $w$.

Zadnji alineji zahtevata različna računa. Najprej vzemimo **nedegeneriran** nivo: pripada mu eno samo stanje in od drugih je ločen. **Degeneriran** nivo, ki ima pri isti energiji več stanj, pride na vrsto pozneje.

### Red za redom: nedegeneriran nivo

Hamiltonov operator razdelimo na del, ki ga znamo rešiti, in **motnjo** (perturbacijo) $\hat W$. Oba sta hermitska in neodvisna od časa. Red velikosti štejemo z brezrazsežnim številom $\lambda$, na koncu postavimo $\lambda = 1$:

$$\hat H = \hat H_0 + \lambda\hat W$$

$$\hat H_0\,\psi_n^{(0)} = E_n^{(0)}\psi_n^{(0)}$$

Nemotene funkcije naj bodo ortonormirane in popolne. Motnjo opišejo **matrični elementi**

$$W_{kn} = \int\psi_k^{(0)*}\,\hat W\,\psi_n^{(0)}\,\mathrm dV$$

**Izrek.** Naj bo $E_n^{(0)}$ diskreten in nedegeneriran nivo. Prva popravka energije in prvi popravek funkcije so

$$E_n^{(1)} = W_{nn}$$

$$\psi_n^{(1)} = \sum_{k\ne n}\frac{W_{kn}}{E_n^{(0)} - E_k^{(0)}}\,\psi_k^{(0)}$$

$$E_n^{(2)} = \sum_{k\ne n}\frac{\lvert W_{kn}\rvert^2}{E_n^{(0)} - E_k^{(0)}}$$

Če ima $\hat H_0$ tudi zvezni spekter, vsota vključuje še integral po njem.

**Izpeljava.** Energijo in funkcijo zapišemo kot potenčni vrsti v $\lambda$:

$$E_n = E_n^{(0)} + \lambda E_n^{(1)} + \lambda^2E_n^{(2)} + \dots$$

$$\psi_n = \psi_n^{(0)} + \lambda\psi_n^{(1)} + \dots$$

Normo izberemo tako, da popravki ne vsebujejo $\psi_n^{(0)}$, torej so nanjo ortogonalni.

1. *Izenačimo člene z $\lambda$* v enačbi $\hat H\psi_n = E_n\psi_n$:
   $$(\hat H_0 - E_n^{(0)})\,\psi_n^{(1)} = (E_n^{(1)} - \hat W)\,\psi_n^{(0)}$$
2. *Množimo s $\psi_n^{(0)*}$ in integriramo.* Leva stran je nič, ker $\hat H_0$ zaradi hermitskosti prenesemo na levo funkcijo. Ostane $E_n^{(1)} = W_{nn}$.
3. *Množimo s $\psi_k^{(0)*}$, $k \ne n$.* Dobimo $(E_k^{(0)} - E_n^{(0)})\,c_k = -W_{kn}$, kjer je $c_k$ koeficient pri $\psi_k^{(0)}$. Deliti smemo, ker je nivo nedegeneriran. Sledi formula za $\psi_n^{(1)}$.
4. *Členi z $\lambda^2$*, množeni s $\psi_n^{(0)*}$ in integrirani, dajo
   $$E_n^{(2)} = \int\psi_n^{(0)*}\,\hat W\,\psi_n^{(1)}\,\mathrm dV = \sum_{k\ne n}W_{nk}\,c_k$$
   Ker je $W_{nk} = W_{kn}^*$, je izpeljava končana. $\blacksquare$

Prvi popravek energije je torej povprečje motnje v *nemotenem* stanju. Spremembe funkcije za to ne potrebujemo. Drugi popravek jo upošteva. Vsako stanje nad $n$ nivo potisne navzdol, vsako pod njim navzgor. Pri **osnovnem stanju** so vsi imenovalci negativni, zato je $E_0^{(2)} \le 0$.

### Kdaj računu smemo verjeti

Praktični pogoj je, da je primes drugih stanj majhna:

$$\lvert W_{kn}\rvert \ll \lvert E_n^{(0)} - E_k^{(0)}\rvert$$

za vsa stanja, ki opazno prispevajo. Zadošča za oceno, matematično jamstvo za konvergenco pa ni. Če je $\hat W$ omejen operator, vrsta pri dovolj majhnem $\lambda$ konvergira. Pri neomejenih motnjah lahko odpove, čeprav je prvih nekaj členov odličnih. Zgled je člen $x^4$ pri oscilatorju: vrsta za energijo ne konvergira pri nobenem $\lambda > 0$, pri majhnem $\lambda$ pa prvi členi vseeno dajo zelo dober približek. Taka vrsta je **asimptotska**.

Preizkusimo formule tam, kjer poznamo natančen odgovor. Oscilatorju z maso $\mu$, krožno frekvenco $\omega$ in dolžino $b = \sqrt{\hbar/(\mu\omega)}$ dodamo dve motnji.

*Konstantna sila $F$*, $\hat W = -Fx$. Prvi red je nič, ker je $\langle x\rangle = 0$. V drugem redu $x$ poveže le sosednja nivoja, z $\lvert x_{n\pm1,n}\rvert^2 = \frac{b^2}{2}(n + 1)$ oziroma $\frac{b^2}{2}n$:

$$E_n^{(2)} = \frac{F^2b^2}{2\hbar\omega}\left[n - (n + 1)\right] = -\frac{F^2}{2\mu\omega^2}$$

Z dopolnitvijo do kvadrata dobimo natanko isto; višjih popravkov ni.

*Sprememba konstante vzmeti* $k \to k(1 + \varepsilon)$. Natančno je $E_n = \hbar\omega(n + \frac{1}{2})\sqrt{1 + \varepsilon}$. Prva popravka se ujemata z razvojem korena, $\frac{\varepsilon}{2} - \frac{\varepsilon^2}{8}$. Pri $\varepsilon = 0{,}2$ je natančni faktor $1{,}0954$, prvi red da $1{,}1$, drugi $1{,}095$.

:::premisli
Prvi popravek energije osnovnega stanja je povprečje motnje v nemotenem stanju, $E_0^{(0)} + W_{00}$. Zakaj ta približek nikoli ni pod pravo energijo osnovnega stanja, tudi če motnja ni majhna?
---
$E_0^{(0)} + W_{00}$ je povprečje *celotnega* operatorja $\hat H$ v nemotenem osnovnem stanju. Povprečje energije v kateremkoli stanju je sestavljeno iz mogočih izidov meritve, najmanjši med njimi pa je prava energija osnovnega stanja. Povprečje ne more biti manjše od najmanjšega izida. Za vzbujena stanja ta sklep v splošnem ne velja.
:::

### Anharmonična vez

Prava vez ni natanko parabola. Dodajmo naslednja člena Taylorjeve vrste, $\hat W = \gamma x^3 + \beta x^4$.

*Četrta potenca* prispeva že v prvem redu. Lego izrazimo z operatorjema za spust in dvig iz lekcije o harmonskem oscilatorju, $x = \frac{b}{\sqrt 2}(\hat a + \hat a^\dagger)$. Od tod sledi $\langle x^4\rangle = \int\lvert x^2\psi_n\rvert^2\,\mathrm dx = \frac{3b^4}{4}(2n^2 + 2n + 1)$, torej

$$E_n^{(1)} = \frac{3\beta b^4}{4}\,(2n^2 + 2n + 1)$$

*Tretja potenca* je liha funkcija, $\psi_n^2$ pa soda, zato je njen prvi red nič. Drugi red ni nič, ker $x^3$ poveže $n$ z $n \pm 1$ in $n \pm 3$:

$$E_n^{(2)} = -\frac{\gamma^2b^6}{8\hbar\omega}\,(30n^2 + 30n + 11)$$

Za $n = 0$ to hitro preverimo: $x^3\psi_0 = \frac{b^3}{2\sqrt 2}(3\psi_1 + \sqrt 6\,\psi_3)$, zato je vsota $-\frac{\gamma^2b^6}{8\hbar\omega}\left(9 + \frac{6}{3}\right)$.

Člena $\gamma x^3$ in $\beta x^4$ spadata skupaj. Pri vezi z globino $D_e$ sta *oba* prispevka reda $(\hbar\omega)^2/D_e$, zato drugega reda pri $x^3$ ne smemo izpustiti, če upoštevamo prvega pri $x^4$. V Nalogi 1 iz njiju sestavimo znane Morsejeve nivoje.

### Degeneriran nivo: najprej izberi pravo bazo

Naj ima nivo $E^{(0)}$ več stanj, $\varphi_1, \dots, \varphi_g$. Formula z imenovalci odpove. Odpove pa tudi izhodišče: katero izmed enakovrednih stanj sploh je »nemoteno«? Vsaka linearna kombinacija je enako dobra. Majhna motnja med njimi izbere.

**Izrek.** Prvi popravki energije degeneriranega nivoja so lastne vrednosti matrike

$$W_{ij} = \int\varphi_i^*\,\hat W\,\varphi_j\,\mathrm dV$$

z $i, j = 1, \dots, g$. Njeni lastni vektorji povedo, v katere kombinacije preidejo motena stanja, ko gre motnja proti nič; če je lastna vrednost večkratna, izbira znotraj nje v tem redu ostane odprta.

**Izpeljava.** Vzamemo $\psi^{(0)} = \sum_ja_j\varphi_j$ z neznanimi $a_j$. Enačbo prvega reda množimo s $\varphi_i^*$ in integriramo. Leva stran je spet nič, ostane $\sum_jW_{ij}a_j = E^{(1)}a_i$. To je enačba za lastne vrednosti. $\blacksquare$

**Bližnjica.** Če hermitski operator $\hat A$ komutira s $\hat H_0$ in $\hat W$ in imajo $\varphi_i$ različne njegove lastne vrednosti, so vsi elementi $W_{ij}$ z $i \ne j$ nič. Baza je že prava. Zgled je atom v magnetnem polju. V šibkem polju bolj šteje sklopitev spina s tirom (razdelek Fina struktura vodika), zato začnemo s stanji z določeno celotno vrtilno količino, torej s kvantnima številoma $J$ in $M_J$. V zelo močnem polju prevlada polje in prava baza so stanja z določenima $m$ in $m_s$ (Paschen-Backov pojav). Vmes diagonaliziramo oba prispevka skupaj.

**Zgled: helij v $1\mathrm s\,2\mathrm s$.** Prvi elektron je v $1\mathrm s$ in drugi v $2\mathrm s$ ali obratno. Brez odboja med elektronoma imata razporeditvi enako energijo. Stanja $1\mathrm s\,2\mathrm p$ so v tem približku pri isti energiji, vendar imajo drugačno vrtilno količino in jih odboj s tema dvema ne poveže. Odboj da matriko

$$W = \begin{pmatrix}J_c & K\\ K & J_c\end{pmatrix}$$

$J_c$ je povprečni odboj dveh oblakov, $K$ **izmenjalni integral**. Lastni vrednosti sta $J_c \pm K$. Simetrična krajevna kombinacija dobi $J_c + K$ in ima zaradi Paulijevega načela spin $0$ (singlet), antisimetrična $J_c - K$ s spinom $1$ (triplet). Ker je $K > 0$, je triplet nižje. Meritev da razmik $0{,}796\,\mathrm{eV}$, račun z nespremenjenimi orbitalami $\mathrm{He^+}$ pa $2K \approx 2{,}39\,\mathrm{eV}$. Vrstni red je pravi, številka trikrat prevelika: odboj tu ni majhna motnja.

### Atom v električnem polju

Homogeno polje $\mathcal E$ v smeri $z$ prispeva $\hat W = e_0\mathcal Ez$, kjer je $e_0$ osnovni naboj in $z$ koordinata elektrona glede na jedro.

*Osnovno stanje vodika.* $\lvert\psi_{1\mathrm s}\rvert^2$ je soda, $z$ liha, zato je prvi red nič. Ostane drugi, **kvadratni Starkov pojav**:

$$\Delta E = -\frac{1}{2}\alpha\mathcal E^2$$

Število $\alpha$ je **polarizabilnost**. Polje najprej premakne oblak in ustvari dipolni moment $\alpha\mathcal E$, šele nato nanj deluje; od tod kvadrat in polovica. Za vodik je mogoče drugi red izračunati natančno (razdelek Bolj natančno):

$$\alpha = \frac{9}{2}\cdot4\pi\varepsilon_0a^3 \approx 7{,}42 \cdot 10^{-41}\,\mathrm{C\,m^2/V}$$

Količina $\alpha/(4\pi\varepsilon_0)$ ima enoto prostornine in je tu reda velikosti prostornine atoma. Polarizabilnost določa lomni količnik plinov in privlak med nevtralnimi atomi.

*Prvi vzbujeni nivo.* Stanja $2\mathrm s$, $2\mathrm p_x$, $2\mathrm p_y$ in $2\mathrm p_z$ imajo v tem približku isto energijo. Od vseh elementov matrike sta neničelna le tista med $2\mathrm s$ in $2\mathrm p_z$, z vrednostjo $-3e_0\mathcal Ea$. Premiki so $\pm3e_0\mathcal Ea$ in dvakrat $0$: **linearni Starkov pojav**.

:::risba skica
opis: Prvi vzbujeni nivo vodika v električnem polju. Levo je brez polja ena črta s štirimi stanji. Desno so v polju tri: zgornja je dvignjena za 3eEa, na srednji ostaneta dve stanji, spodnja je znižana za 3eEa.
območje: 0; -1,9 .. 7; 2,1
enota: 43
črta: 0,4; 0 -> 2,4; 0 | modra debelo
črta: 4; 1,2 -> 5,4; 1,2 | oranžna debelo
črta: 4; 0 -> 5,4; 0 | modra debelo
črta: 4; -1,2 -> 5,4; -1,2 | oranžna debelo
črta: 2,4; 0 -> 4; 1,2 | siva črtkano
črta: 2,4; 0 -> 4; 0 | siva črtkano
črta: 2,4; 0 -> 4; -1,2 | siva črtkano
napis: 1,4; 0,35 | 4 stanja | sredina
napis: 4,7; 1,55 | 1 stanje | sredina
napis: 4,7; 0,35 | 2 stanji | sredina
napis: 4,7; -0,85 | 1 stanje | sredina
napis: 6,2; 1,2 | +3eℰa | sredina
napis: 6,2; 0 | 0 | sredina
napis: 6,2; -1,2 | −3eℰa | sredina
napis: 1,4; -0,45 | brez polja | sredina
napis: 4,7; -1,65 | v polju | sredina
podnapis: Vodik, n = 2
:::

Stanji $\frac{1}{\sqrt 2}(\psi_{2\mathrm s} \mp \psi_{2\mathrm p_z})$ imata oblak ves čas na eni strani jedra. Taki kombinaciji obstajata tudi brez polja; polje ju le izbere. V drugih atomih $\mathrm s$ in $\mathrm p$ nimata iste energije, zato je premik pri šibkem polju kvadraten.

Strogo vzeto atom v homogenem polju nima vezanih stanj: dovolj daleč je potencialna energija nižja in elektron lahko pobegne s tuneliranjem. Pri poljih, mnogo manjših od $5 \cdot 10^{11}\,\mathrm{V/m}$, je za osnovno stanje čas do pobega izjemno dolg.

### Fina struktura vodika

Schrödingerjeva enačba zanemari relativnost. Merilo je konstanta fine strukture $\alpha_{\mathrm{fs}} = \frac{e_0^2}{4\pi\varepsilon_0\hbar c} \approx \frac{1}{137{,}036}$, približno razmerje med hitrostjo elektrona in svetlobe. Popravki reda $\alpha_{\mathrm{fs}}^2$ so trije:

- kinetična energija ni natanko $\frac{p^2}{2m_e}$; naslednji člen je $-\frac{p^4}{8m_e^3c^2}$;
- spin se sklaplja s tirom, $\hat W_{LS} = \frac{e_0^2}{8\pi\varepsilon_0m_e^2c^2}\,\frac{1}{r^3}\,\hat{\vec L}\cdot\hat{\vec S}$;
- **Darwinov člen** premakne le stanja $\mathrm s$, ki imajo v jedru neničelno gostoto.

Nivo je degeneriran, zato je prvi korak izbira baze. $\hat{\vec L}\cdot\hat{\vec S}$ ne komutira z $\hat L_z$ in $\hat S_z$, komutira pa s celotno vrtilno količino. Prava so stanja z določenimi $l$, $j$ in $m_j$. Vsota vseh treh prvih popravkov je

$$\Delta E_{nj} = -hcR_\infty\,\frac{\alpha_{\mathrm{fs}}^2}{n^4}\left(\frac{n}{j + \frac{1}{2}} - \frac{3}{4}\right)$$

Popravek je odvisen le od $n$ in $j$. Preverimo ga pri $2\mathrm p$, kjer je razlika med $j = \frac{3}{2}$ in $j = \frac{1}{2}$ vsa iz sklopitve s spinom. Skalarni produkt ima vrednosti $\frac{\hbar^2}{2}$ in $-\hbar^2$, povprečje $\left\langle\frac{1}{r^3}\right\rangle$ je $\frac{1}{24a^3}$, od koder sledi

$$E_{2,3/2} - E_{2,1/2} = \frac{\alpha_{\mathrm{fs}}^2}{16}\,hcR_\infty \approx 4{,}53 \cdot 10^{-5}\,\mathrm{eV}$$

To je $0{,}3652\,\mathrm{cm^{-1}}$, izmerjeno je $0{,}3659\,\mathrm{cm^{-1}}$. Meritev pokaže še, da $2\mathrm s_{1/2}$ in $2\mathrm p_{1/2}$ nista čisto enaka: razmik $1058\,\mathrm{MHz}$ (**Lambov premik**) razloži šele kvantna elektrodinamika. Spin protona doda še drobnejšo **hiperfino** strukturo.

### Kadar motnja ni majhna: variacijska metoda

**Izrek.** Za vsako normirano dopustno funkcijo $\phi$ je

$$\int\phi^*\hat H\phi\,\mathrm dV \ge E_0$$

kjer je $E_0$ energija osnovnega stanja.

**Dokaz.** Razvijemo $\phi = \sum_kc_k\psi_k$ po lastnih funkcijah *celotnega* operatorja $\hat H$. Integral je $\sum_k\lvert c_k\rvert^2E_k \ge E_0\sum_k\lvert c_k\rvert^2 = E_0$. Pri zveznem delu spektra vsoto nadomesti integral. $\blacksquare$

Majhne motnje izrek ne potrebuje. Izberemo družino funkcij s parametrom in poiščemo najnižje povprečje. Kakršnakoli je izbira, rezultat ni pod pravo energijo.

**Helij.** Naboj jedra je $Z = 2$. Kot $\hat H_0$ vzamemo elektrona, ki se ne čutita, kot motnjo njun odboj. V enotah $hcR_\infty = 13{,}606\,\mathrm{eV}$ je

$$E_0^{(0)} + W_{00} = -2Z^2 + \frac{5}{4}Z$$

Prvi člen sta dva elektrona z energijo $-Z^2$, drugi je povprečni odboj (izračunan v razdelku Bolj natančno). Za helij je to $-5{,}5$ enote ali $-74{,}83\,\mathrm{eV}$. Izmerjena energija, potrebna za odvzem obeh elektronov, je $79{,}01\,\mathrm{eV}$. Napaka je le $5\,\%$, čeprav odboj ($34\,\mathrm{eV}$) gotovo ni majhen.

Vsak elektron drugemu zasloni del jedra. Zato poskusimo z orbitalama $1\mathrm s$, ki imata namesto $Z$ prosti naboj $\zeta$. Vsak elektron prispeva kinetično energijo $\zeta^2$ in privlak jedra $-2Z\zeta$, odboj med njima je $\frac{5}{4}\zeta$. Skupaj:

$$E(\zeta) = 2\zeta^2 - 4Z\zeta + \frac{5}{4}\zeta$$

Odvod je nič pri $\zeta = Z - \frac{5}{16}$, minimum pa je

$$E_{\min} = -2\left(Z - \tfrac{5}{16}\right)^2$$

Premakni drsnik in poišči dno. Kaj pomeni, da je levo od $2$?

:::risba graf
opis: Energija helija v odvisnosti od poskusnega naboja. Krivulja je parabola z dnom pri 1,69 in energijo −77,5 elektronvolta. Pri naboju 2 je na krivulji −74,8. Pod dnom je črtkana izmerjena vrednost −79,0. V aplikaciji točko premikaš z drsnikom; izbrani naboj {z} da {27,2114*z*z-91,8385*z:.1} elektronvolta.
x: 1 .. 2,4 | 0,2 | ζ
y: -82 .. -62 | 4 | energija (eV)
drsnik: z | 1,2 .. 2,2 | 0,05 | 2 | poskusni naboj
f: 13,6057*(2*x^2-6,75*x) | modra debelo
črta: 1; -79,005 -> 2,4; -79,005 | siva črtkano
točka: z; 13,6057*(2*z^2-6,75*z) | | nad | oranžna
napis: 1,7; -66 | {27,2114*z*z-91,8385*z:.1} eV | sredina | oranžna
napis: 1,4; -80,5 | izmerjeno −79,0 | sredina
podnapis: Poskusni naboj {z:.2}
:::

Najboljši naboj je $\frac{27}{16} \approx 1{,}69$. Energija je $-77{,}49\,\mathrm{eV}$, napaka pade na $1{,}9\,\%$. Preostanek je **korelacija**: elektrona se drug drugemu izmikata, česar zmnožek dveh orbital ne opiše v celoti.

:::premisli
Za ion $\mathrm{H^-}$ ($Z = 1$, dva elektrona) variacijski račun z enim nabojem $\zeta$ da $-12{,}86\,\mathrm{eV}$. Vodikov atom in prost elektron imata skupaj $-13{,}60\,\mathrm{eV}$. Ali smo dokazali, da $\mathrm{H^-}$ ne obstaja?
---
Nismo. Variacijska metoda da le *zgornjo* mejo: prava energija je lahko nižja od $-12{,}86\,\mathrm{eV}$, tudi nižja od $-13{,}60\,\mathrm{eV}$. V resnici je $-14{,}35\,\mathrm{eV}$, ion obstaja in je vezan z $0{,}75\,\mathrm{eV}$. Preprosta poskusna funkcija za ta sklep ne zadošča. Če bi račun dal energijo *pod* $-13{,}60\,\mathrm{eV}$, bi bil obstoj dokazan.
:::

### Motnja, odvisna od časa

Zdaj motnjo ob $t = 0$ vklopimo. Vprašanje ni več, za koliko se nivo premakne, temveč s kolikšno verjetnostjo sistem *preide* iz začetnega stanja $i$ v končno $f$. Rešitev razvijemo po nemotenih stacionarnih stanjih:

$$\psi(t) = \sum_kc_k(t)\,\mathrm e^{-\mathrm iE_kt/\hbar}\,\psi_k^{(0)}$$

Vstavimo jo v časovno Schrödingerjevo enačbo in projiciramo na $\psi_f^{(0)}$. Dobimo natančen sistem enačb

$$\mathrm i\hbar\,\frac{\mathrm dc_f}{\mathrm dt} = \sum_kW_{fk}(t)\,\mathrm e^{\mathrm i\omega_{fk}t}\,c_k$$

z $\omega_{fk} = \frac{E_f - E_k}{\hbar}$. V prvem redu na desni postavimo $c_i = 1$, druge na nič. To je upravičeno, dokler je verjetnost prehoda mnogo manjša od $1$.

Za motnjo, ki je po vklopu konstantna, integriramo in kvadriramo:

$$P_{i\to f} = \frac{\lvert W_{fi}\rvert^2}{\hbar^2}\,\frac{\sin^2(\omega_{fi}t/2)}{(\omega_{fi}/2)^2}$$

V aplikaciji podaljšaj čas in opazuj višino in širino vrha.

:::risba graf
opis: Verjetnost prehoda v odvisnosti od razlike energij pri času {t} v dogovorjenih enotah. Osrednji vrh ima višino {t*t} in ničli pri ±{1/t:.2}. Ko čas raste, vrh raste s kvadratom časa in se oži obratno sorazmerno s časom.
x: -2 .. 2 | 0,5 | razlika energij
y: 0 .. 10 | 2 | verjetnost
drsnik: t | 1 .. 3 | 0,5 | 1 | čas
f: (sin(pi*x*t)/(pi*x))^2 | modra debelo | -2 .. -0,003
f: (sin(pi*x*t)/(pi*x))^2 | modra debelo | 0,003 .. 2
podnapis: Čas {t}, višina vrha {t*t}
:::

Višina raste s $t^2$, širina pada kot $1/t$, ploščina zato raste s $t$. Če je končnih stanj gosto in jih je na enoto energije $\rho(E)$, seštejemo verjetnosti. Uporabimo $\int_{-\infty}^{\infty}\frac{\sin^2(\omega t/2)}{(\omega/2)^2}\,\mathrm d\omega = 2\pi t$ in dobimo verjetnost prehoda na časovno enoto.

**Fermijevo zlato pravilo.**

$$\Gamma = \frac{2\pi}{\hbar}\,\lvert W_{fi}\rvert^2\,\rho(E_f)$$

pri $E_f = E_i$. Pogoji:

1. končna stanja so **zvezna ali zelo gosta**: v širini vrha, približno $h/t$, jih je mnogo;
2. čas je dovolj dolg, da se v tej širini $\lvert W_{fi}\rvert^2\rho$ skoraj ne spremeni;
3. čas je dovolj kratek, da je $\Gamma t \ll 1$.

Za motnjo $2\hat W\cos\omega t$ velja isto pri $E_f = E_i + \hbar\omega$ (absorpcija) in $E_f = E_i - \hbar\omega$ (spodbujena emisija). Med dvema *samima* ostrima nivojema pravilo ne velja: tam v resonanci verjetnost niha, kot smo videli v lekciji o spinu.

Če preštejemo stanja fotona v praznem prostoru, zlato pravilo da pogostost spontanega dipolnega sevanja:

$$A = \frac{e_0^2\,\omega^3}{3\pi\varepsilon_0\hbar c^3}\,\lvert\vec r_{fi}\rvert^2$$

Od tod izbirna pravila iz prejšnjih lekcij: če je $\vec r_{fi} = 0$, tega sevanja v prvem redu ni. Vzbujeno stanje razpada kot $\mathrm e^{-At}$; ta zakon velja tudi, ko $At$ ni več majhen, a potrebuje natančnejšo izpeljavo.

## Rešeni primeri

V primerih so $hcR_\infty = 13{,}6057\,\mathrm{eV}$, $a = 0{,}052918\,\mathrm{nm}$ in $1\,\mathrm{eV} \leftrightarrow 8065{,}54\,\mathrm{cm^{-1}}$.

### Primer 1 (lažji): tanka plast v kvantni jami

Elektron v polprevodniški plasti, debeli $10{,}0\,\mathrm{nm}$, obravnavamo kot delec v neskončni jami z $E_1 = 56{,}12\,\mathrm{meV}$. Pri rasti kristala natanko na sredini nastane plast druge sestave, debela $0{,}50\,\mathrm{nm}$, v kateri je potencialna energija višja za $40\,\mathrm{meV}$ (izmišljeni podatki). Za koliko se v prvem redu premakneta $E_1$ in $E_2$ in za koliko energija prehoda med njima? Je prvi red upravičen?

**Podatki:** $L = 10{,}0\,\mathrm{nm}$, $d = 0{,}50\,\mathrm{nm}$, $V_0 = 40\,\mathrm{meV}$, $E_1 = 56{,}12\,\mathrm{meV}$, $E_n = n^2E_1$
**Iščemo:** $E_1^{(1)}$, $E_2^{(1)}$, sprememba prehoda

:::formula
$E_n^{(1)} = V_0\displaystyle\int_{(L-d)/2}^{(L+d)/2}\frac{2}{L}\sin^2\frac{n\pi x}{L}\,\mathrm dx = V_0\left[\frac{d}{L} - \frac{(-1)^n}{n\pi}\sin\frac{n\pi d}{L}\right]$
:::

**Rešitev:**

1. Razmerje je $d/L = 0{,}050$. Za $n = 1$ je oklepaj $0{,}050 + \frac{1}{\pi}\sin(0{,}050\pi) \approx 0{,}050 + 0{,}0498 = 0{,}0998$, premik je $3{,}99\,\mathrm{meV}$.
2. Za $n = 2$ je oklepaj $0{,}050 - \frac{1}{2\pi}\sin(0{,}100\pi) \approx 0{,}00082$, premik je $0{,}033\,\mathrm{meV}$. Gostota ima na sredini ničlo, zato elektron plasti skoraj ne zazna.
3. Prehod je bil $3 \cdot 56{,}12 = 168{,}4\,\mathrm{meV}$. Zmanjša se za $3{,}99 - 0{,}03 = 3{,}96\,\mathrm{meV}$.
4. Pogoj: stanje $n = 1$ je zaradi simetrije povezano z $n = 3, 5, \dots$ Matrični element z $n = 3$ je po velikosti $3{,}96\,\mathrm{meV}$, razmik $8E_1 = 449\,\mathrm{meV}$. Razmerje je $0{,}009$.
5. Odgovor: nivoja se dvigneta za $3{,}99$ in $0{,}03\,\mathrm{meV}$, prehod se premakne na $164{,}4\,\mathrm{meV}$. Prvi red je dober: drugi bi $E_1$ znižal še za $0{,}06\,\mathrm{meV}$. Tako kot pri kremenovi ploščici šteje kvadrat funkcije *na mestu* motnje.

### Primer 2: vodik med ploščama

Atomi vodika so v homogenem polju $1{,}00 \cdot 10^7\,\mathrm{V/m}$. (a) Kako se razcepi nivo $n = 2$? (b) Za koliko se premakne osnovno stanje? (c) Smemo fino strukturo ($0{,}37\,\mathrm{cm^{-1}}$) zanemariti in druge nivoje $n$ izpustiti?

**Podatki:** $\mathcal E = 1{,}00 \cdot 10^7\,\mathrm{V/m}$, $a = 5{,}2918 \cdot 10^{-11}\,\mathrm m$, $\alpha = 7{,}42 \cdot 10^{-41}\,\mathrm{C\,m^2/V}$, $e_0 = 1{,}6022 \cdot 10^{-19}\,\mathrm C$
**Iščemo:** premiki

:::formula
$\Delta E_{n=2} = 0,\ \pm3e_0\mathcal Ea$, $\quad \Delta E_{1\mathrm s} = -\frac{1}{2}\alpha\mathcal E^2$
:::

**Rešitev:**

1. (a) V elektronvoltih naboj odpade: $3 \cdot 10^7 \cdot 5{,}2918 \cdot 10^{-11} \approx 1{,}588 \cdot 10^{-3}$, torej $\pm1{,}59\,\mathrm{meV}$ ali $\pm12{,}8\,\mathrm{cm^{-1}}$.
2. (b) $\frac{1}{2} \cdot 7{,}42 \cdot 10^{-41} \cdot 10^{14} = 3{,}71 \cdot 10^{-27}$ (v joulih), kar je $2{,}3 \cdot 10^{-8}\,\mathrm{eV}$.
3. (c) Linearni premik je $35$-krat večji od fine strukture in približno tisočkrat manjši od razmika do $n = 3$, ki je $1{,}89\,\mathrm{eV}$. Oba pogoja sta izpolnjena.
4. Odgovor: nivo $n = 2$ se razcepi na tri, razmaknjene po $12{,}8\,\mathrm{cm^{-1}}$; osnovno stanje se zniža za $2{,}3 \cdot 10^{-8}\,\mathrm{eV}$, približno $70\,000$-krat manj. Degeneracija omogoči linearni odziv. Pri približno $3 \cdot 10^5\,\mathrm{V/m}$ je linearni premik enako velik kot fina struktura; pri takem in šibkejšem polju bi morali $2\mathrm s_{1/2}$, $2\mathrm p_{1/2}$ in $2\mathrm p_{3/2}$ obravnavati skupaj s fino strukturo.

### Primer 3 (izpitna raven): dva elektrona, trije približki

Za $\mathrm{He}$ in $\mathrm{Li^+}$ izračunaj energijo osnovnega stanja (a) brez odboja, (b) v prvem redu, (c) variacijsko. (d) Iz (c) napovej prvo ionizacijsko energijo helija. (e) Pri katerem ionu je račun boljši in zakaj? Izmerjeni energiji sta $-79{,}005$ in $-198{,}094\,\mathrm{eV}$, prva ionizacijska energija helija je $24{,}587\,\mathrm{eV}$.

**Podatki:** $Z = 2$ in $Z = 3$, $hcR_\infty = 13{,}6057\,\mathrm{eV}$
**Iščemo:** energije, $E_{\mathrm i}$, relativne napake

:::formula
$E = \left(-2Z^2 + \frac{5}{4}Z\right)hcR_\infty$, $\quad E_{\min} = -2\left(Z - \frac{5}{16}\right)^2hcR_\infty$
:::

**Rešitev:**

1. (a) $-2 \cdot 4 \cdot 13{,}6057 \approx -108{,}85$ in $-2 \cdot 9 \cdot 13{,}6057 \approx -244{,}90$ (v $\mathrm{eV}$).
2. (b) $-5{,}5 \cdot 13{,}6057 \approx -74{,}83$ in $-14{,}25 \cdot 13{,}6057 \approx -193{,}88$ (v $\mathrm{eV}$).
3. (c) $-2 \cdot 1{,}6875^2 \cdot 13{,}6057 \approx -77{,}49$ in $-2 \cdot 2{,}6875^2 \cdot 13{,}6057 \approx -196{,}54$ (v $\mathrm{eV}$).
4. (d) $\mathrm{He^+}$ ima natančno energijo $-4 \cdot 13{,}6057 \approx -54{,}42\,\mathrm{eV}$. Napoved je $77{,}49 - 54{,}42 = 23{,}07$ (v $\mathrm{eV}$), izmerjeno $24{,}59\,\mathrm{eV}$. Pri celotni energiji je napaka $1{,}9\,\%$, pri tej razliki pa $6\,\%$.
5. (e) Napake prvega reda so $5{,}3\,\%$ in $2{,}1\,\%$, variacijske $1{,}9\,\%$ in $0{,}8\,\%$:

   | približek (eV) | $\mathrm{He}$ | $\mathrm{Li^+}$ |
   |---|---|---|
   | brez odboja | $-108{,}85$ | $-244{,}90$ |
   | prvi red | $-74{,}83$ | $-193{,}88$ |
   | variacijsko | $-77{,}49$ | $-196{,}54$ |
   | izmerjeno | $-79{,}01$ | $-198{,}09$ |

6. Odgovor: račun je boljši pri $\mathrm{Li^+}$. Odboj raste sorazmerno z $Z$, privlak jedra z $Z^2$, zato je motnja relativno manjša. Pri obeh sta približka (b) in (c) nad izmerjeno vrednostjo, kot zahteva variacijski izrek. Približek (a) ni povprečje pravega $\hat H$, zato zanj izrek ne velja in je lahko pod njo.

### Primer 4 – zdaj ti: koliko časa sveti $2\mathrm p$

Izračunaj povprečni življenjski čas stanja $2\mathrm p_z$ v vodiku. Matrični element z osnovnim stanjem je $\lvert z_{fi}\rvert^2 = \frac{2^{15}}{3^{10}}\,a^2$, elementa za $x$ in $y$ sta nič.

**Podatki:** $\lvert z_{fi}\rvert^2 = 0{,}5549\,a^2$, $\Delta E = \frac{3}{4} \cdot 13{,}6057\,\mathrm{eV}$, $\hbar = 6{,}5821 \cdot 10^{-16}\,\mathrm{eV\,s}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$, $\frac{e_0^2}{4\pi\varepsilon_0\hbar c} = 0{,}0072974$
**Iščemo:** $\tau = 1/A$

:::formula
$A = \dfrac{4\alpha_{\mathrm{fs}}\,\omega^3}{3c^2}\,\lvert z_{fi}\rvert^2$
:::

**Rešitev:**

1. Formula je zgornji izraz za $A$, v katerem smo $e_0^2/(\varepsilon_0\hbar c)$ nadomestili s $4\pi\alpha_{\mathrm{fs}}$.
2. $\omega = \dfrac{10{,}2043}{6{,}5821 \cdot 10^{-16}} \approx 1{,}5503 \cdot 10^{16}$ (v $\mathrm{s^{-1}}$).
3. $\lvert z_{fi}\rvert^2 = 0{,}5549 \cdot (5{,}2918 \cdot 10^{-11})^2 \approx 1{,}554 \cdot 10^{-21}$ (v $\mathrm{m^2}$).
4. Naprej sam: izračunaj $A$ in $\tau$. Preveri še, ali je razpad počasen v primerjavi z nihanjem svetlobe.

:::premisli
Prehod $2\mathrm p \to 1\mathrm s$ v vodiku ima $\omega = 1{,}5503 \cdot 10^{16}\,\mathrm{s^{-1}}$ in $\lvert z_{fi}\rvert^2 = 1{,}554 \cdot 10^{-21}\,\mathrm{m^2}$. Kolikšna sta pogostost sevanja $A = \frac{4\alpha_{\mathrm{fs}}\omega^3}{3c^2}\lvert z_{fi}\rvert^2$ in življenjski čas? Koliko nihajev svetlobe gre v ta čas?
---
$A \approx 6{,}27 \cdot 10^8\,\mathrm{s^{-1}}$ in $\tau \approx 1{,}60\,\mathrm{ns}$. V tem času svetloba zaniha $\omega\tau/(2\pi) \approx 3{,}9 \cdot 10^6$-krat. Sklopitev atoma s sevanjem je torej res šibka motnja in raba zlatega pravila je upravičena. Vsa tri stanja $2\mathrm p$ imajo enak čas, saj smer osi nima posebnega pomena.
:::

## Pogoste napake

- **»Motnja je majhna, ker je majhna njena številka v joulih.«** Primerjamo jo z razmikom nivojev, ki jih povezuje. Pri degeneriranem nivoju je razmik nič in že poljubno šibka motnja stanja popolnoma pomeša.
- **Formula z imenovalci pri degeneraciji.** Če sta $E_n^{(0)}$ in $E_k^{(0)}$ enaka in $W_{kn} \ne 0$, dobimo deljenje z nič. Najprej diagonaliziramo matriko motnje znotraj nivoja.
- **»Prvi red je nič, torej se energija ne spremeni.«** Pri $x^3$ in pri osnovnem stanju v električnem polju je prvi red nič zaradi parnosti, drugi pa ne.
- **»Drugi red vsak nivo zniža.«** To je zanesljivo le za osnovno stanje. Stanja *pod* nivojem ga potisnejo navzgor.
- **»Variacijski rezultat je pod izmerjenim, torej je še boljši.«** Pri pravem $\hat H$ to ni mogoče. Tak rezultat pomeni napako v računu, nenatančen $\hat H$ ali funkcijo, ki ne izpolnjuje pogojev (denimo Paulijevega načela).
- **Zlato pravilo za dva ostra nivoja.** Brez gostote končnih stanj konstantne pogostosti ni; verjetnost niha.

## Povzetek

- **Motnja** je majhna, če je $\lvert W_{kn}\rvert \ll \lvert E_n^{(0)} - E_k^{(0)}\rvert$.
- **Nedegeneriran nivo:**

$$E_n^{(1)} = W_{nn}$$

$$E_n^{(2)} = \sum_{k\ne n}\frac{\lvert W_{kn}\rvert^2}{E_n^{(0)} - E_k^{(0)}}$$

- **Osnovno stanje** drugi red zniža ali pusti enako.
- **Degeneriran nivo:** popravki so lastne vrednosti matrike $W_{ij}$ znotraj nivoja.
- **Stark:** $1\mathrm s$ se odzove kvadratno, $n = 2$ v vodiku linearno.
- **Fina struktura** vodika je odvisna od $n$ in $j$, reda $\alpha_{\mathrm{fs}}^2$.
- **Variacijski izrek:** povprečje $\hat H$ ni pod $E_0$. Helij: $-77{,}5\,\mathrm{eV}$, izmerjeno $-79{,}0\,\mathrm{eV}$.
- **Zlato pravilo** za goste končne nivoje in $\Gamma t \ll 1$:

$$\Gamma = \frac{2\pi}{\hbar}\lvert W_{fi}\rvert^2\rho(E_f)$$

## Za izpit

Znati moraš povedati:

- izpeljavo prvih dveh redov za nedegeneriran nivo in mesto, kjer uporabimo nedegeneriranost;
- pogoj uporabnosti in razliko med konvergentno in asimptotsko vrsto;
- izrek za degeneriran nivo z izpeljavo, izbiro prave baze in linearni Starkov pojav;
- zakaj $x^3$ prispeva šele v drugem redu;
- tri prispevke k fini strukturi in njihov red velikosti;
- variacijski izrek z dokazom in račun za helij;
- pot do zlatega pravila in njegove tri pogoje.

### Naloga 1

Morsejeva krivulja je $V = D_e(1 - \mathrm e^{-ux})^2$ z $u > 0$. (a) Razvij jo do $x^4$ in določi $k$, $\gamma$ in $\beta$. (b) V najnižjem neničelnem redu izračunaj popravke nivojev in pokaži, da je njihova vsota $-\frac{(\hbar\omega)^2}{4D_e}(n + \frac{1}{2})^2$. (c) Za vodikov klorid z $\hbar\omega/(hc) = 2990\,\mathrm{cm^{-1}}$ in $D_e/(hc) = 42\,981\,\mathrm{cm^{-1}}$ (vrednost je prilagojena razmikom najnižjih nihajnih nivojev, prava globina krivulje je manjša) izračunaj osnovni prehod. (d) Kakšen bi bil popravek nivoja $n = 0$, če bi pozabil na člen $x^3$?

**Rešitev:**

1. (a) Z $\mathrm e^{-ux} = 1 - ux + \frac{u^2x^2}{2} - \frac{u^3x^3}{6} + \dots$ in kvadriranjem dobimo
   $$\frac{V}{D_e} = u^2x^2 - u^3x^3 + \tfrac{7}{12}u^4x^4 - \dots$$
   Zato je $k = 2D_eu^2$, $\gamma = -D_eu^3$, $\beta = \frac{7}{12}D_eu^4$.
2. Dolžina oscilatorja: $b^2 = \dfrac{\hbar\omega}{k} = \dfrac{\hbar\omega}{2D_eu^2}$.
3. (b) Prvi red člena $x^4$:
   $$\frac{3}{4} \cdot \frac{7}{12}\,D_eu^4 \cdot \frac{(\hbar\omega)^2}{4D_e^2u^4}\,(2n^2 + 2n + 1) = \frac{(\hbar\omega)^2}{64D_e}\,(14n^2 + 14n + 7)$$
4. Drugi red člena $x^3$:
   $$-\frac{D_e^2u^6}{8\hbar\omega} \cdot \frac{(\hbar\omega)^3}{8D_e^3u^6}\,(30n^2 + 30n + 11) = -\frac{(\hbar\omega)^2}{64D_e}\,(30n^2 + 30n + 11)$$
5. Vsota je $-\frac{(\hbar\omega)^2}{64D_e}(16n^2 + 16n + 4)$. Ker je $16n^2 + 16n + 4 = 16(n + \frac{1}{2})^2$, je trditev dokazana. To je celo natančen rezultat za Morsejevo krivuljo: višji redi se uničijo.
6. (c) $\dfrac{2990^2}{4 \cdot 42\,981} \approx 52{,}0$. Prehod $0 \to 1$ je $2990 - 52{,}0 \cdot (2{,}25 - 0{,}25) = 2886$ (v $\mathrm{cm^{-1}}$), kar se ujema z izmerjeno črto.
7. (d) Ostalo bi $+\frac{7(\hbar\omega)^2}{64D_e} \approx +22{,}8\,\mathrm{cm^{-1}}$ namesto pravilnih $-13{,}0\,\mathrm{cm^{-1}}$. Še predznak bi bil napačen.
8. Odgovor: popravka $x^3$ in $x^4$ sta istega reda in ju je treba šteti skupaj; osnovni prehod je pri $2886\,\mathrm{cm^{-1}}$.

### Naloga 2

Polarizabilnost vodika v osnovnem stanju oceni, ne da bi seštel neskončno vrsto. (a) Zapiši drugi popravek energije v polju $\mathcal E$. (b) Samo s členom $2\mathrm p_z$ poišči spodnjo mejo za $\alpha$. (c) Iz popolnosti nemotenih stanj izpelji $\sum_{k\ne1}\lvert z_{k1}\rvert^2 = a^2$ in poišči zgornjo mejo. (d) Primerjaj z natančno vrednostjo $4{,}5 \cdot 4\pi\varepsilon_0a^3$. Uporabi $\frac{e_0^2}{4\pi\varepsilon_0a} = 2hcR_\infty$, $\lvert z_{2\mathrm p,1\mathrm s}\rvert^2 = 0{,}5549\,a^2$ in $\langle r^2\rangle = 3a^2$ v $1\mathrm s$.

**Rešitev:**

1. (a) $\Delta E = -e_0^2\mathcal E^2\displaystyle\sum_{k\ne1}\frac{\lvert z_{k1}\rvert^2}{E_k - E_1}$. Primerjava z $-\frac{1}{2}\alpha\mathcal E^2$ da
   $$\alpha = 2e_0^2\sum_{k\ne1}\frac{\lvert z_{k1}\rvert^2}{E_k - E_1}$$
2. Vsi členi so pozitivni, tudi tisti iz zveznega spektra. Vsak delni seštevek je zato spodnja meja.
3. (b) $E_2 - E_1 = \frac{3}{4}hcR_\infty = \frac{3}{8} \cdot \frac{e_0^2}{4\pi\varepsilon_0a}$, zato je
   $$\alpha \ge \frac{2 \cdot 0{,}5549}{3/8} \cdot 4\pi\varepsilon_0a^3 \approx 2{,}96 \cdot 4\pi\varepsilon_0a^3$$
4. (c) $z\psi_{1\mathrm s}$ razvijemo po popolnem sistemu; integral njenega kvadrata je $\sum_k\lvert z_{k1}\rvert^2 = \langle z^2\rangle$. Člen $k = 1$ je $\langle z\rangle^2 = 0$. Zaradi krogelne simetrije je $\langle z^2\rangle = \frac{1}{3}\langle r^2\rangle = a^2$.
5. Vsi imenovalci so vsaj $E_2 - E_1$. Če jih nadomestimo z najmanjšim, vsoto kvečjemu povečamo:
   $$\alpha \le \frac{2}{3/8} \cdot 4\pi\varepsilon_0a^3 \approx 5{,}33 \cdot 4\pi\varepsilon_0a^3$$
6. Odgovor: $2{,}96 < \alpha/(4\pi\varepsilon_0a^3) < 5{,}33$, natančna vrednost $4{,}5$ je vmes. Samo stanje $2\mathrm p$ da $66\,\%$ polarizabilnosti; višja stanja in ionizirani del niso zanemarljivi.

### Naloga 3

a) Natančno navedi izrek o prvem in drugem popravku energije in ga izpelji. b) Dokaži, da je energija osnovnega stanja v prvem redu zgornja meja. c) Utemelji, ali drži: »Ker je atom vodika v stanju $2\mathrm s$ krogelno simetričen, se njegova energija v šibkem električnem polju v prvem redu ne spremeni.« Fino strukturo zanemari. d) Utemelji, ali drži: »Fermijevo zlato pravilo velja pri poljubno dolgem času, saj pogostost ni odvisna od časa.«

**Rešitev:**

1. a) Pogoji: $\hat H_0$ in $\hat W$ sta hermitska in neodvisna od časa, nivo $n$ je diskreten in nedegeneriran, nemotene funkcije so ortonormirane in popolne. Popravka sta $W_{nn}$ in $\sum_{k\ne n}\lvert W_{kn}\rvert^2/(E_n^{(0)} - E_k^{(0)})$. Izpeljava: vrsti v $\lambda$, izenačitev koeficientov, projekcija prvega reda na $\psi_n^{(0)}$ in $\psi_k^{(0)}$, projekcija drugega reda na $\psi_n^{(0)}$.
2. b) $E_0^{(0)} + W_{00} = \int\psi_0^{(0)*}(\hat H_0 + \hat W)\psi_0^{(0)}\,\mathrm dV$ je povprečje $\hat H$ v normiranem stanju. Po variacijskem izreku ni manjše od prave energije $E_0$.
3. c) Ne drži. Diagonalni element je res nič, vendar je nivo $n = 2$ degeneriran. Element med $2\mathrm s$ in $2\mathrm p_z$ je $-3e_0\mathcal Ea \ne 0$. Prvi popravki so lastne vrednosti matrike, torej $\pm3e_0\mathcal Ea$, in $2\mathrm s$ sploh ni pravo izhodiščno stanje.
4. d) Ne drži. Izpeljano je v prvem redu, ki zahteva $\Gamma t \ll 1$; sicer bi verjetnost presegla $1$. Tudi prekratek čas ni dober, ker vrh takrat zajame energije, pri katerih sta matrični element in gostota stanj že drugačna. Pri daljših časih v številnih primerih velja eksponentni zakon z isto $\Gamma$, vendar to zahteva dodatno izpeljavo.

## Drugače: Z analogijo

Na mizi je igrača: dve enaki nihali, povezani s šibko vzmetjo. Če odmakneš eno, se energija počasi preseli v drugo in nazaj, ne glede na to, kako šibka je vzmet. Zares »svoji« nihanji sistema nista »levo niha« in »desno niha«, temveč »obe skupaj« in »vsako v svojo smer«. Pri šibki vzmeti je razmik njunih frekvenc sorazmeren z njeno jakostjo. To je **degeneriran** primer.

Zdaj eno nihalo skrajšaj, da ima precej višjo frekvenco. Ista šibka vzmet zdaj skoraj nič ne prenese. Levo nihalo niha skoraj samo, desno se komaj zgane. Frekvenci se premakneta le malo, spodnja malo navzdol in zgornja malo navzgor. To je **nedegeneriran** primer.

| nihali | stanja |
|---|---|
| razlika frekvenc | razmik $\Delta$ |
| jakost vzmeti | povezava $w$ |
| »skupaj«, »vsaksebi« | pravi kombinaciji |

Primerjava ima mejo. Vzmet pri pravih nihalih malo spremeni tudi vsako frekvenco posebej (diagonalni element), kar v tabeli manjka. Kvadrat amplitude pri nihalu je merilo za energijo, v kvantni mehaniki pa verjetnost.

## Drugače: Uporaba v stroki

**Optične ure.** Sevanje sten pri $300\,\mathrm K$ ima povprečno polje približno $830\,\mathrm{V/m}$. Starkov premik urinega prehoda je sorazmeren z razliko polarizabilnosti obeh stanj. Povprečni kvadrat polja raste s četrto potenco temperature. Za popravek ure je zato treba poznati temperaturo sten; če absolutno temperaturo prepolovimo, se premik zmanjša približno $16$-krat.

**Računska kemija.** Izhodišče številnih programov je variacijski izračun z enim samim razporedom elektronov po orbitalah (metoda Hartree-Fock). Korelacijo nato dodajo s perturbacijsko teorijo drugega reda; metoda se imenuje MP2. Njena napoved ni povprečje $\hat H$ v poskusnem stanju, zato ni nujno zgornja meja. Kadar imajo zasedene in prazne orbitale skoraj enako energijo, lahko odpove iz razloga, ki ga poznaš: imenovalci so premajhni.

**Bližnja infrardeča spektroskopija.** Vlago v žitu, tabletah in zemlji merijo z višjimi toni in kombinacijskimi trakovi nihanj $\mathrm{O{-}H}$. V harmonskem približku in pri linearnem dipolnem momentu bi bili prepovedani; vidimo jih zaradi anharmoničnosti in nelinearnega dipola.

**Privlak med molekulami.** Dva nevtralna atoma na razdalji $R$ povezuje drugi red: trenutni dipol enega inducira dipol v drugem. Energija je sorazmerna z $-1/R^6$ in približno s produktom polarizabilnosti. Od tod vrelišča žlahtnih plinov, ki od helija do ksenona naraščajo.

**Polprevodniški laserji in detektorji.** Absorpcijo svetlobe v plasteh izračunajo z zlatim pravilom. Debelina plasti določi nivoje in gostoto stanj, majhne napake pri rasti pa obravnavajo kot v Primeru 1.

## Drugače: Bolj natančno

**Drugi red brez vsote.** Vrsto lahko obidemo, če enačbo prvega reda rešimo neposredno. Merimo v dolžinah $a$, energijah $\frac{e_0^2}{4\pi\varepsilon_0a}$ in polju $\frac{e_0}{4\pi\varepsilon_0a^2}$. Za $\hat W = \mathcal Ez$ reši enačbo

$$\left(\hat H_0 + \tfrac{1}{2}\right)\psi^{(1)} = -\mathcal Ez\,\psi_{1\mathrm s}$$

funkcija

$$\psi^{(1)} = -\mathcal E\,z\left(1 + \tfrac{r}{2}\right)\psi_{1\mathrm s}$$

O tem se prepričamo z vstavljanjem. Drugi red je potem

$$E^{(2)} = -\mathcal E^2\left\langle z^2\left(1 + \tfrac{r}{2}\right)\right\rangle$$

Zaradi simetrije je $\langle z^2\rangle = \frac{1}{3}\langle r^2\rangle = 1$ in $\langle z^2r\rangle = \frac{1}{3}\langle r^3\rangle = \frac{5}{2}$, zato je $E^{(2)} = -\frac{9}{4}\mathcal E^2$ in $\alpha = \frac{9}{2}$.

**Odboj v heliju.** Oblak elektrona v $1\mathrm s$ z nabojem $\zeta$ ustvari na razdalji $r$ potencialno energijo drugega elektrona $\frac{1}{r}\left[1 - (1 + \zeta r)\,\mathrm e^{-2\zeta r}\right]$. Povprečimo jo po drugem oblaku:

$$W_{00} = 4\zeta^3\int_0^\infty r\left[1 - (1 + \zeta r)\,\mathrm e^{-2\zeta r}\right]\mathrm e^{-2\zeta r}\,\mathrm dr$$

$$W_{00} = 4\zeta\left(\frac{1}{4} - \frac{1}{16} - \frac{1}{32}\right) = \frac{5}{8}\zeta$$

Enota tu je $2hcR_\infty$, zato v enotah $hcR_\infty$ stoji $\frac{5}{4}\zeta$.

**Pogoj na nivo, ne na operator.** Postopek za degeneriran nivo potrebujemo tudi, kadar energije niso natanko enake. Zahteva ga že skupina nivojev, ki so si bližje od velikosti motnje: matriko $\hat H_0 + \hat W$ diagonaliziramo znotraj skupine, oddaljene nivoje pa dodamo v drugem redu.

**Kaj pove $\hbar/\tau$.** Stanje s pogostostjo razpada $\Gamma$ nima ostre energije: črta ima Lorentzevo obliko s širino $\hbar\Gamma$ na polovični višini, če je spodnje stanje stabilno. Za $2\mathrm p$ v vodiku je to $4{,}1 \cdot 10^{-7}\,\mathrm{eV}$, precej manj od fine strukture.

**Kaj sledi.** Natančnejše račune helija, Augerjev pojav, intenzitete in polarizacijo posameznih črt ter sipanje obravnavajo nadaljnji predmeti; orodje je isto.

## Preveri se

? V dvodimenzionalni kvadratni škatli ima prvi vzbujeni nivo dve stanji z isto energijo. Dodamo šibko motnjo $\hat W$. Kaj je prvi popravek energije?
- $W_{11}$ in $W_{22}$ v poljubno izbrani bazi obeh stanj.
~ To je prav le, če je element med stanjema nič. V poljubni bazi v splošnem ni.
+ Lastni vrednosti matrike $2 \times 2$ z elementi motnje med obema stanjema.
- $\lvert W_{12}\rvert^2$, deljeno z razliko energij obeh stanj.
~ Razlika energij je nič; formula drugega reda tu ne velja.
- Nič, ker se premika zaradi enakih energij uničita.
~ Uniči se lahko vsota premikov, ne pa vsak od njiju.
> Motnja sama izbere pravi kombinaciji stanj. V *tej* bazi je prvi red spet povprečje motnje.

? Graf (izmišljeni podatki) kaže energiji dveh nivojev, ki ju spreminjamo z zunanjim poljem. Brez medsebojne povezave bi se premici sekali. Kolikšna je absolutna vrednost matričnega elementa med stanjema, v $\mathrm{meV}$?
:::risba graf
opis: Dva nivoja v odvisnosti od polja. Krivulji se približata in spet razideta. Pri polju 5 sta najbližje: spodnja je pri 7, zgornja pri 13 milielektronvoltov. Črtkani premici se tam sekata pri 10.
x: 0 .. 10 | 1 | polje
y: 0 .. 20 | 2 | energija (meV)
f: 10+sqrt((x-5)^2+9) | modra debelo
f: 10-sqrt((x-5)^2+9) | oranžna debelo
f: x+5 | siva črtkano
f: 15-x | siva črtkano
:::
= 3 | 0,1
~ 6 | To je najmanjši razmik med nivojema; vsak se od križišča odmakne za polovico.
~ 7 | Prebral si energijo spodnjega nivoja, ne odmika od križišča.
~ 9 | Pri enakih nivojih je premik enak w, ne njegovemu kvadratu.
> V križišču sta nemotena nivoja enaka, zato sta natančna pri $10 \pm w$. Razmik $6\,\mathrm{meV}$ je $2w$.

? Razvrsti štiri vrednosti za energijo osnovnega stanja helija od najvišje do najnižje.
1. odboj med elektronoma v prvem redu
2. variacijski račun z enim prostim nabojem
3. izmerjena vrednost
4. račun brez odboja med elektronoma
> $-74{,}8$; $-77{,}5$; $-79{,}0$ in $-108{,}8\,\mathrm{eV}$. Prvi dve vrednosti sta povprečji pravega Hamiltonovega operatorja in zato nad izmerjeno. Zadnja to ni.

? Atom vodika v osnovnem stanju je v šibkem homogenem električnem polju. Kaj se zgodi s premikom njegove energije, če polje podvojimo?
- Podvoji se.
~ Linearen je premik nivoja n = 2, kjer so stanja degenerirana. Osnovno stanje ima prvi red nič.
+ Poveča se na štirikratnik in ostane negativen.
- Ostane nič, ker je oblak krogelno simetričen.
~ Prvi red je nič, polje pa oblak deformira. To zajame drugi red.
- Poveča se na štirikratnik, energija pa se zviša.
~ Pri osnovnem stanju so vsi imenovalci drugega reda negativni, zato se energija zniža.
> $\Delta E = -\frac{1}{2}\alpha\mathcal E^2$.

? Variacijski račun za ion $\mathrm{Be^{2+}}$ ($Z = 4$, dva elektrona) uporabi en prosti naboj $\zeta$. Kolikšna je napovedana energija v elektronvoltih? Vzemi $hcR_\infty = 13{,}6057\,\mathrm{eV}$ in zaokroži na eno decimalko.
= -370,0 | 0,3
~ -367,4 | To je prvi red z nabojem 4. Prosti naboj energijo še zniža.
~ -435,4 | Izpustil si odboj med elektronoma.
~ -185,0 | Upošteval si le en elektron; energija je −2(Z − 5/16)² enot.
> $\zeta = 4 - 0{,}3125 = 3{,}6875$, zato je $E = -2 \cdot 3{,}6875^2 \cdot 13{,}6057 \approx -370{,}0\,\mathrm{eV}$.

:::simboli
\hat H | Hamiltonov operator | \hat H = \hat H_0 + \lambda\hat W | J
H | matrika Hamiltonovega operatorja | | J
\hat H_0 | nemoteni Hamiltonov operator | | J
\hat W | motnja | | J
W | matrika motnje | | J
W_{kn}, W_{nk}, W_{fi}, W_{fk}, W_{ij}, W_{nn} | matrični element motnje | W_{kn} = \int\psi_k^{(0)*}\hat W\psi_n^{(0)}\,\mathrm dV | J
W_{00} | povprečje motnje v osnovnem stanju | | J
\lambda | brezrazsežni števec reda | | –
w | matrični element med dvema nivojema | | J
E_1, E_2 | energiji dveh nivojev | | J
E_\pm | natančni energiji dveh nivojev | | J
E_n | energija n-tega nivoja | | J | zgoraj (0): nemotena, (1), (2): popravka
E_0 | energija osnovnega stanja | | J
E_k | energija k-tega stanja | | J | zgoraj (0): nemotena
E_i, E_f | energija začetnega in končnega stanja | | J
E_{\min} | najnižja vrednost v izbrani družini funkcij | | J
E_{2,3/2}, E_{2,1/2} | nivoja 2p z različnim j | | J
E | energija | | J | pisani $\mathcal E$: jakost električnega polja
\psi_n | lastna funkcija | | m^{-3/2} | zgoraj (0): nemotena, (1): prvi popravek
\psi_{1\mathrm s} | osnovno stanje vodika | | m^{-3/2}
\psi | valovna funkcija | | m^{-3/2}
\varphi_i, \varphi_j | stanja degeneriranega nivoja | | m^{-3/2}
\phi | poskusna funkcija | | m^{-3/2}
c_k, c_f | koeficient v razvoju po stanjih | | –
b | dolžina oscilatorja | b = \sqrt{\frac{\hbar}{\mu\omega}} | m
\omega | krožna frekvenca | | s^{-1}
\omega_{fi}, \omega_{fk} | krožna frekvenca prehoda | \omega_{fi} = \frac{E_f - E_i}{\hbar} | s^{-1}
\mu | reducirana masa | | kg
F | konstantna sila | | N
\gamma | koeficient pri $x^3$ | | J/m^3
\beta | koeficient pri $x^4$ | | J/m^4
D_e | globina Morsejeve krivulje | | J
u | parameter Morsejeve krivulje | | m^{-1}
J_c | povprečni odboj dveh oblakov | | J
K | izmenjalni integral | | J
\alpha | polarizabilnost | \alpha = 18\pi\varepsilon_0a^3 | C\,m^2/V
\alpha_{\mathrm{fs}} | konstanta fine strukture | \alpha_{\mathrm{fs}} = \frac{e_0^2}{4\pi\varepsilon_0\hbar c} | –
\Delta E | premik energije | | J
\Delta E_{1\mathrm s}, \Delta E_{n=2} | Starkov premik nivoja | | J
\Delta E_{nj} | popravek fine strukture | | J
a | Bohrov polmer (za vodik) | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
R_\infty | Rydbergova konstanta | | m^{-1}
e_0 | osnovni naboj | | C
\varepsilon_0 | influenčna konstanta | | A\,s/(V\,m)
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
n | kvantno število nivoja | | –
j | kvantno število celotne vrtilne količine | | –
Z | vrstno število jedra | | –
\zeta | poskusni naboj | \zeta = Z - \frac{5}{16} | –
P_{i\to f} | verjetnost prehoda | | –
\Gamma | verjetnost prehoda na časovno enoto | \Gamma = \frac{2\pi}{\hbar}\lvert W_{fi}\rvert^2\rho(E_f) | s^{-1}
\rho | gostota končnih stanj | | J^{-1}
A | pogostost spontanega sevanja | A = \frac{1}{\tau} | s^{-1}
\vec r_{fi}, z_{fi} | matrični element lege | | m
z_{k1} | matrični element koordinate z | | m
z | koordinata v smeri polja | | m
r | razdalja od jedra | | m
x | lega | | m
t | čas | | s
L | širina jame | | m
d | debelina plasti | | m | pokončen: znak za odvajanje
V_0 | višina motnje | | J
V | potencialna energija ali prostornina | |
e | osnova naravnih logaritmov | | –
i | imaginarna enota | | – | ležeč: začetno stanje
k | zaporedna številka stanja | | –
:::

<<RACUN
vrednost: sqrt(1.2) | 1.0954
vrednost: 1.1-0.2^2/8 | 1.095
vrednost: 40*(0.05+sin(pi*0.05)/pi) | 3.99
vrednost: 40*(0.05-sin(2*pi*0.05)/(2*pi)) | 0.0327
vrednost: 3*56.12-3.9918+0.0327 | 164.4
vrednost: 3.96/(8*56.12) | 0.0088
vrednost: 3*10^7*5.29177*10^(-11)*1000 | 1.5875
vrednost: 1.58753*8.06554 | 12.80
vrednost: 4.5*4*pi*8.8541878*10^(-12)*(5.29177*10^(-11))^3*10^41 | 7.42
vrednost: 0.5*7.42*10^(-41)*10^14/(1.602177*10^(-19))*10^8 | 2.316
vrednost: 1.5875*10^(-3)/(2.3154*10^(-8)) | 68563
vrednost: 5/36*13.6057 | 1.890
vrednost: 0.3652/8065.544/(3*5.29177*10^(-11))/10^5 | 2.85
vrednost: sqrt(4*5.67037*10^(-8)*300^4/(2.99792*10^8*8.8541878*10^(-12))) | 832
vrednost: 13.605693/(16*137.035999^2)*10^5 | 4.528
vrednost: 13.605693/(16*137.035999^2)*8065.544 | 0.3652
vrednost: 82259.2850-82258.9191 | 0.3659
vrednost: -5.5*13.6057 | -74.83
vrednost: -14.25*13.6057 | -193.88
vrednost: -2*1.6875^2*13.6057 | -77.49
vrednost: -2*2.6875^2*13.6057 | -196.54
vrednost: -2*0.6875^2*13.6057 | -12.86
vrednost: 24.587389+54.417766 | 79.005
vrednost: 75.640097+122.454359 | 198.094
vrednost: 77.4887-54.4228 | 23.07
vrednost: (79.005-74.831)/79.005*100 | 5.28
vrednost: (79.005-77.489)/79.005*100 | 1.92
vrednost: 2*64/729*13.6057 | 2.389
vrednost: (166277.4376-159855.9718)/8065.544 | 0.796
vrednost: 2^15/3^10 | 0.5549
vrednost: 0.75*13.6057/(6.5821*10^(-16))/10^16 | 1.5503
vrednost: 4*0.0072974*(1.5503*10^16)^3/(3*(2.99792*10^8)^2)*1.554*10^(-21)/10^8 | 6.27
vrednost: 10/6.268 | 1.595
vrednost: 1.5503*10^16*1.595*10^(-9)/(2*pi)/10^6 | 3.94
vrednost: 6.5821*10^(-16)*6.268*10^8*10^7 | 4.126
vrednost: 2990^2/(4*42981) | 52.0
vrednost: 7*2990^2/(64*42981) | 22.75
vrednost: 2990-2*52 | 2886
enako: (14*n^2+14*n+7)-(30*n^2+30*n+11) | -16*(n+1/2)^2
vrednost: 2*0.5549/(3/8) | 2.96
vrednost: 2/(3/8) | 5.333
vrednost: 2.96/4.5 | 0.658
enako: 4*(1/4-1/16-1/32) | 5/8
vrednost: -2*3.6875^2*13.6057 | -370.0
vrednost: (-2*16+5)*13.6057 | -367.35
>>
