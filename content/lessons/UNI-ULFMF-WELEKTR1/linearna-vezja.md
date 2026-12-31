---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Prvi telegrafski kabel čez Atlantik je v petdesetih letih 19. stoletja deloval približno tri tedne. Za pozdrav kraljice Viktorije ameriškemu predsedniku, dolg 98 besed, je potreboval skoraj ves dan. Oster sunek na eni strani se je na drugi pokazal kot počasno, razlezeno naraščanje. Na ameriški strani je signale z občutljivim merilnikom spremljal William Thomson, poznejši lord Kelvin. Na britanski strani je bil samouk prepričan, da je napetost premajhna, in jo je zviševal. Pri $2000\,\mathrm V$ je kabel odpovedal.

Zakaj večja napetost sunka ne naredi ostrejšega? Kaj sploh določa, kako hitro se vezje odzove? Danes enako vprašanje srečaš v laboratoriju, ko vzorec z veliko upornostjo priključiš na merilnik z metrom kabla.

## Razlaga

### Najprej en primer: vzorec na kablu

Upornost tankega filma merimo z virom $U_0 = 10\,\mathrm V$ in znanim uporom $R_1 = 20\,\mathrm{M\Omega}$. Film ima $R_2 = 30\,\mathrm{M\Omega}$, kabel do idealnega voltmetra pa kapacitivnost $C = 250\,\mathrm{pF}$ (izmišljeni podatki). Ob $t = 0$ sklenemo stikalo, kabel je prej prazen.

:::risba skica
opis: Vezje z virom U₀ levo. Od njegovega plusa vodi stikalo in upor R₁ do vozlišča A. Med A in spodnjim vodnikom sta vzporedno upor R₂ (film) in kondenzator C (kabel). Merimo napetost u na kondenzatorju.
območje: 0; 0 .. 16; 7,6
črta: 2; 4,2 -> 2; 6 -> 2,8; 6
črta: 2,8; 6 -> 4; 6,7
črta: 4,2; 6 -> 5; 6
črta: 7,4; 6 -> 13; 6 -> 13; 3,8
črta: 13; 3,2 -> 13; 1 -> 2; 1 -> 2; 2,8
črta: 9,5; 6 -> 9,5; 4,5
črta: 9,5; 2,5 -> 9,5; 1
krog: 2; 3,5 | 0,7
pravokotnik: 5; 5,6 .. 7,4; 6,4
pravokotnik: 9,1; 2,5 .. 9,9; 4,5
črta: 12,2; 3,8 -> 13,8; 3,8 | debelo
črta: 12,2; 3,2 -> 13,8; 3,2 | debelo
točka: 9,5; 6 | A | nad
točka: 9,5; 1
napis: 1,5; 4,6 | + | levo
napis: 2,9; 3,5 | U_0 | desno
napis: 6,2; 6,5 | R_1 | nad
napis: 8,9; 3,5 | R_2 | levo
napis: 14; 3,5 | C | desno
podnapis: Film R₂ in kapacitivnost kabla C sta vzporedna.
:::

Skozi $R_1$ priteče v vozlišče A tok $\frac{U_0 - u}{R_1}$. Del odteče skozi film, del polni kabel:

$$\frac{U_0 - u}{R_1} = \frac{u}{R_2} + C\,\frac{\mathrm du}{\mathrm dt}$$

Zberimo člene z $u$ in enačbo delimo z $\frac{1}{R_1} + \frac{1}{R_2}$:

$$\frac{R_1R_2}{R_1 + R_2}\,C\,\frac{\mathrm du}{\mathrm dt} = \frac{R_2}{R_1 + R_2}\,U_0 - u$$

Pred odvodom je $12\,\mathrm{M\Omega} \cdot 250\,\mathrm{pF} = 3{,}0\,\mathrm{ms}$, na desni $6{,}0\,\mathrm V - u$. Kabel ne »vidi« treh ločenih elementov. Zanj je vse skupaj en vir s $6{,}0\,\mathrm V$ in en upor z $12\,\mathrm{M\Omega}$. Napetost se iz $0$ približuje $6{,}0\,\mathrm V$ s časovno konstanto $3{,}0\,\mathrm{ms}$.

:::risba graf
opis: Napetost na kablu po sklenitvi stikala, pri filmu z upornostjo {r} megaohmov. Krivulja se začne pri 0 in se približuje končni napetosti {10*r/(20+r):.2} V, narisani črtkano. Časovna konstanta je {5*r/(20+r):.2} ms.
x: 0 .. 20 | 5 | t [ms]
y: 0 .. 10 | 2 | u [V]
drsnik: r | 10 .. 80 | 10 | 30 | upornost filma v megaohmih
črta: 0; 10*r/(20+r) -> 20; 10*r/(20+r) | siva črtkano
f: 10*r/(20+r)*(1 - exp(-x*(20+r)/(5*r))) | modra debelo
točka: 5*r/(20+r); 10*r/(20+r)*0,632 | τ | desno | oranžna
podnapis: Film {r} MΩ: končna napetost {10*r/(20+r):.2} V, τ = {5*r/(20+r):.2} ms
:::

V aplikaciji povečaj upornost filma. Kaj se zgodi s končno napetostjo in kaj s časom?

### Kirchhoffova zakona in njuna meja

Za vsak element izberemo smer toka; $u$ merimo od sponke, kjer tok vstopi, do sponke, kjer izstopi. Tedaj velja

$$u_R = Ri, \qquad i_C = C\,\frac{\mathrm du_C}{\mathrm dt}, \qquad u_L = L\,\frac{\mathrm di_L}{\mathrm dt}$$

in $p = ui$ je moč, ki jo element *prejme*.

- **Zakon o tokovih:** vsota tokov, ki pritečejo v vozlišče, je nič.
- **Zakon o napetostih:** vsota napetosti po sklenjeni zanki je nič.

Zakona sta model, ne splošna resnica. Prvi zahteva, da se naboj v vozlišču ne nabira: ves nakopičeni naboj pripišemo kondenzatorjem. Drugi zahteva, da se magnetni pretok skozi zanko spreminja le znotraj elementov, ki jih opišemo kot tuljave. Oboje je dober približek, če skozi zanke ne sega spremenljivo zunanje magnetno polje, vezje je majhno in signal počasen: čas potovanja signala čez vezje mora biti mnogo krajši od časa, v katerem se signal spremeni. Že svetloba v praznem prostoru potrebuje za meter $3{,}3\,\mathrm{ns}$. Pri nanosekundnih sunkih meter kabla ni več en kondenzator.

Kako iz zakonov dobiš enačbe za večje vezje, je v lekciji *Metode analize vezij*.

### Theveninov izrek

**Definicija.** Vezje je **linearno**, če ga sestavljajo elementi z linearno zvezo med $u$ in $i$ (upor, kondenzator, tuljava) in neodvisni viri. Tu najprej vzemimo samo upore in vire.

**Izrek (Thevenin).** Vezje iz uporov s pozitivno upornostjo in neodvisnih virov ima dve sponki in pri vsakem toku skoznju natanko eno rešitev. Tedaj se navzven obnaša kot en vir napetosti $U_\mathrm{Th}$ z zaporednim uporom $R_\mathrm{Th}$:

$$U = U_\mathrm{Th} - R_\mathrm{Th}I$$

$I$ je tok, ki ga breme jemlje s sponk. $U_\mathrm{Th}$ je napetost odprtih sponk, $R_\mathrm{Th}$ upornost med sponkama pri izklopljenih virih (napetostni kratko sklenjeni, tokovni prekinjeni). *Breme* sme biti poljubno, tudi nelinearno.

**Dokaz** za običajni primer, ko ima vsak napetostni vir svoj zaporedni upor. Tak vir zapišemo kot tokovni vir z vzporednim uporom. Zakon o tokovih v vseh vozliščih je sistem $GV = s$. $V$ so potenciali glede na eno od sponk, $G$ vsebuje prevodnosti, $s$ tokove virov. Vsota

$$V^{\mathsf T}GV = \sum_{\text{upori}}\frac{(\Delta V)^2}{R}$$

je pozitivna, čim kakšen potencial ni nič (vsa vozlišča naj bodo z upori povezana s to sponko). Zato je $G$ obrnljiva in $V = G^{-1}s$. Potenciali so linearni v tokovih virov, in to je **superpozicija**. Breme na drugi sponki doda v $s$ člen $-I$. Napetost sponk je zato stalni del brez $I$ minus $I$, pomnožen s številom, ki je odvisno samo od uporov. Pri $I = 0$ preberemo $U_\mathrm{Th}$, pri izklopljenih virih $R_\mathrm{Th}$. $\blacksquare$

Izrek ne pove nič o tem, kaj se dogaja *znotraj* škatle; toplota v njej ni toplota na $R_\mathrm{Th}$. Krmiljeni viri, Nortonova oblika in največja moč so v lekciji *Theveninov in Nortonov nadomestni vir*. Za laboratorij je najpomembnejše to: neznani škatli izmeriš dve točki premice $U(I)$ in jo poznaš.

:::premisli
Vzorec s kablom merimo z voltmetrom, ki ima notranjo upornost $10\,\mathrm{M\Omega}$. Prej je bil voltmeter idealen, škatla $6{,}0\,\mathrm V$ in $12\,\mathrm{M\Omega}$. Kako se spremenita končna napetost in čas odziva? Zakaj obe količini za isti faktor?
---
Voltmeter je vzporeden $R_\mathrm{Th}$, zato je skupna upornost $\frac{12 \cdot 10}{22} \approx 5{,}5\,\mathrm{M\Omega}$. Končna napetost je $6{,}0 \cdot \frac{10}{22} \approx 2{,}7\,\mathrm V$, časovna konstanta $1{,}4\,\mathrm{ms}$. Tok kratkega stika škatle se ne spremeni, napetost je ta tok krat upornost. Od iste upornosti je odvisen $\tau$. Meritev je hitrejša, a narobe.
:::

### Kaj se ne more spremeniti v hipu

Če so tokovi in napetosti končni, sta zvezni napetost na kondenzatorju in tok skozi tuljavo: skok $u_C$ bi zahteval neskončen tok, skok $i_L$ neskončno napetost. Drugače povedano, energiji $\frac{1}{2}Cu_C^2$ in $\frac{1}{2}Li_L^2$ potrebujeta čas. *Drugi* tokovi in napetosti smejo skočiti.

Pogoj odpove v modelu brez upora. Če idealni vir priključimo naravnost na prazen kondenzator ali sklenemo dva različno nabita kondenzatorja, model napove neskončen tok in skok $u_C$. Tok tuljave skoči, če mu z idealnim stikalom prekinemo vsako pot. V pravem vezju tak skok zgladijo upornost žic, iskra ali druge majhne lastnosti, ki jih je model izpustil.

| | Kondenzator | Tuljava |
|---|---|---|
| zvezna količina | $u_C$ | $i_L$ |
| tik po preklopu | vir napetosti $u_C(0)$ | vir toka $i_L(0)$ |
| ustaljeno, stalni viri | prekinitev, $i_C = 0$ | kratek stik, $u_L = 0$ |
| časovna konstanta | $R_\mathrm{Th}C$ | $L/R_\mathrm{Th}$ |

### Pravilo treh števil

**Izrek.** Vezje naj vsebuje upore, za $t > 0$ stalne vire in *en sam* kondenzator ali eno samo tuljavo, ki od drugod vidi $U_\mathrm{Th}$ in $0 < R_\mathrm{Th} < \infty$. Tedaj ima vsaka napetost in vsak tok obliko

$$x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$$

z isto časovno konstanto

$$\tau = R_\mathrm{Th}C \quad\text{ali}\quad \tau = \frac{L}{R_\mathrm{Th}}$$

$x_0$ je vrednost *tik po* preklopu, $x_\infty$ po dolgem času.

**Dokaz.** Vse razen kondenzatorja nadomestimo po Theveninu: $U_\mathrm{Th} = R_\mathrm{Th}C\,\dot u_C + u_C$. Razlika $y = u_C - U_\mathrm{Th}$ ustreza $\dot y = -y/\tau$, torej $y = y(0)\,\mathrm e^{-t/\tau}$. Pri tuljavi je $U_\mathrm{Th} = R_\mathrm{Th}i_L + L\,\dot i_L$ in sklep je enak. Kondenzator zdaj v mislih nadomestimo z virom napetosti $u_C(t)$, tuljavo z virom toka $i_L(t)$. Po superpoziciji je vsaka druga količina oblike $a + b\,u_C$ oziroma $a + b\,i_L$, zato ima isto obliko in isti $\tau$. $\blacksquare$

Za čas, ko $x$ doseže dano vrednost, izraz obrnemo:

$$t = \tau\ln\frac{x_0 - x_\infty}{x - x_\infty}$$

*Preizkus:* polovica poti traja $\tau\ln 2 \approx 0{,}69\,\tau$, pot do $1\,\%$ razlike $\tau\ln 100 \approx 4{,}6\,\tau$.

Preizkusi pravilo na filmu iz prvega zgleda ($6{,}0\,\mathrm V$, $3{,}0\,\mathrm{ms}$). Kabel naj ima $100\,\mathrm{pF}$ na meter, $250\,\mathrm{pF}$ torej pomeni $2{,}5\,\mathrm m$. Vsakič spremenimo eno samo stvar. Preden skleneš stikalo, napovej končno napetost in $\tau$, čas do $63\,\%$ končne:

- Vir ima $20\,\mathrm V$ namesto $10\,\mathrm V$.
- Film ima $80\,\mathrm{M\Omega}$ namesto $30\,\mathrm{M\Omega}$.
- Kabel je dolg $5{,}0\,\mathrm m$ namesto $2{,}5\,\mathrm m$.

:::skica film-na-kablu/kabel
opis: Interaktivna skica. Vir, upor 20 megaohmov, film in kabel s 100 pF na meter; graf kaže napetost na kablu po sklenitvi stikala. Izhodišče je 10 V, film 30 megaohmov in 2,5 m kabla: končna napetost 6,0 V, časovna konstanta 3,0 ms. Učenec napove obe števili. Pri viru 20 V dobimo 12 V in spet 3,0 ms, pri filmu 80 megaohmov 8,0 V in 4,0 ms, pri 5 m kabla 6,0 V in 6,0 ms. Kabel je en kondenzator brez upornosti žice, zato je časovna konstanta premo sorazmerna z dolžino.
:::

**Nazaj h kablu čez Atlantik.** V skici upornost žice v kablu nič ne pomeni, ker so ob njej megaohmi. Pri telegrafskem kablu šteje prav ona. Modelirajmo ga čim bolj grobo, z enim uporom $R$ in enim kondenzatorjem $C$. V $\tau = RC$ napetosti vira ni. Dvakrat večja napetost vse vrednosti podvoji, *oblike* odziva pa ne spremeni. Pri dvakrat daljšem kablu sta dvakrat večja $R$ in $C$, zato je $\tau$ štirikrat večji. Pomagajo debelejša žica pri enako debeli izolaciji, debelejša izolacija ali krajši kabel. Višja napetost oblike odziva ne spremeni.

:::premisli
Zakaj velika upornost odziv kondenzatorja upočasni, odziv tuljave pa pospeši?
---
Kondenzator se izprazni, ko naboj odteče. Velik upor pri dani napetosti dovoli le majhen tok, zato to traja dolgo. Tuljava mora oddati energijo $\frac{1}{2}Li^2$. Pri danem toku je moč na uporu $Ri^2$, velik upor zato porabi energijo hitreje. V prvem primeru je na začetku dana napetost, v drugem tok.
:::

## Rešeni primeri

Vsi podatki v primerih so izmišljeni, a mogoči.

### Primer 1 (lažji): neznana škatla

Merilni modul za raztezke jeklenega nosilca ima dva izhoda. Idealni voltmeter na odprtih sponkah pokaže $4{,}50\,\mathrm V$. Z bremenom $1{,}00\,\mathrm{k\Omega}$ napetost pade na $3{,}60\,\mathrm V$. Kolikšna je napetost z bremenom $500\,\Omega$? S kolikšno časovno konstanto se na izhod odzove kondenzator $2{,}0\,\mathrm{\mu F}$ brez drugega bremena?

**Podatki:** $U_\mathrm{Th} = 4{,}50\,\mathrm V$, $U = 3{,}60\,\mathrm V$ pri $R = 1{,}00\,\mathrm{k\Omega}$, $C = 2{,}0\,\mathrm{\mu F}$
**Iščemo:** $R_\mathrm{Th}$, $U$ pri $500\,\Omega$, $\tau$

:::formula
$R_\mathrm{Th} = \dfrac{U_\mathrm{Th} - U}{I}$, $\quad \tau = R_\mathrm{Th}C$
:::

**Rešitev:**

1. Tok pri meritvi z bremenom: $I = \dfrac{3{,}60}{1{,}00} = 3{,}60$ (v $\mathrm{mA}$).
2. Na notranji upornosti ostane razlika napetosti: $R_\mathrm{Th} = \dfrac{4{,}50 - 3{,}60}{3{,}60} = 0{,}250$ (v $\mathrm{k\Omega}$).
3. Z bremenom $500\,\Omega$ dobimo delilnik: $U = 4{,}50 \cdot \dfrac{500}{750} = 3{,}00$ (v $\mathrm V$).
4. $\tau = 250 \cdot 2{,}0 \cdot 10^{-6} = 5{,}0 \cdot 10^{-4}$ (v $\mathrm s$).
5. Odgovor: škatla je $4{,}50\,\mathrm V$ z $250\,\Omega$; napetost z bremenom je $3{,}00\,\mathrm V$, $\tau = 0{,}50\,\mathrm{ms}$. Notranjosti nam ni bilo treba odpreti.

### Primer 2: hitra ustavitev magneta

Superprevodni magnet za meritve materialov ima $L = 2{,}0\,\mathrm H$ in tok $100\,\mathrm A$. Med sponki je vezan zunanji upor $R = 0{,}50\,\Omega$. Zaščita zazna napako in odklopi napajalnik. Upornost navitja zanemarimo. Kolikšni sta začetna napetost na uporu in energija, ki jo mora sprejeti? Kdaj tok pade pod $5{,}0\,\mathrm A$? Kaj se spremeni pri $R = 2{,}0\,\Omega$?

**Podatki:** $L = 2{,}0\,\mathrm H$, $i_0 = 100\,\mathrm A$, $R = 0{,}50\,\Omega$ ali $2{,}0\,\Omega$
**Iščemo:** $U_0$, $W$, $t$ do $5{,}0\,\mathrm A$

:::formula
$i(t) = i_0\,\mathrm e^{-t/\tau}$, $\quad \tau = \dfrac{L}{R}$, $\quad W = \dfrac{1}{2}Li_0^2$
:::

**Rešitev:**

1. Tok tuljave je zvezen. Ko napajalnik odpade, vseh $100\,\mathrm A$ steče skozi upor: $U_0 = 0{,}50 \cdot 100 = 50$ (v $\mathrm V$).
2. Energija polja: $W = \dfrac{1}{2} \cdot 2{,}0 \cdot 100^2 = 1{,}0 \cdot 10^4$ (v $\mathrm J$).
3. $\tau = \dfrac{2{,}0}{0{,}50} = 4{,}0$ (v $\mathrm s$), zato $t = 4{,}0 \cdot \ln 20 \approx 12{,}0$ (v $\mathrm s$).
4. Pri $2{,}0\,\Omega$ je začetna napetost $200\,\mathrm V$, $\tau = 1{,}0\,\mathrm s$ in čas $3{,}0\,\mathrm s$. Energija je enaka.
5. Odgovor: $50\,\mathrm V$, $10\,\mathrm{kJ}$, $12\,\mathrm s$. Hitrejša ustavitev stane višjo napetost: produkt $U_0\tau = Li_0$ je stalen, tu $200\,\mathrm{V\,s}$.

### Primer 3 (izpitna raven): dva preklopa

Vir $U_0 = 12\,\mathrm V$ je prek stikala in $R_1 = 6{,}0\,\mathrm{k\Omega}$ vezan na vozlišče A. Med A in maso je $R_2 = 12\,\mathrm{k\Omega}$. Iz A vodi še $R_3 = 4{,}0\,\mathrm{k\Omega}$ do praznega kondenzatorja $C = 0{,}50\,\mathrm{\mu F}$, vezanega na maso. Stikalo sklenemo ob $t = 0$ in odpremo ob $t_1 = 4{,}0\,\mathrm{ms}$. (a) Kolikšna je $u_C$ ob $t_1$? (b) Kolikšen je tok skozi $R_2$ tik pred odprtjem in tik po njem? (c) Kdaj pade $u_C$ na $1{,}0\,\mathrm V$? (d) Koliko toplote po odprtju nastane v $R_2$?

**Podatki:** $U_0 = 12\,\mathrm V$, $R_1 = 6{,}0\,\mathrm{k\Omega}$, $R_2 = 12\,\mathrm{k\Omega}$, $R_3 = 4{,}0\,\mathrm{k\Omega}$, $C = 0{,}50\,\mathrm{\mu F}$, $t_1 = 4{,}0\,\mathrm{ms}$
**Iščemo:** $u_C(t_1)$, tok $i_2$ pred preklopom in po njem, čas, toplota $W_2$

:::formula
$U_\mathrm{Th} = U_0\,\dfrac{R_2}{R_1 + R_2}$, $\quad R_\mathrm{Th} = R_3 + \dfrac{R_1R_2}{R_1 + R_2}$, $\quad x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$
:::

**Rešitev:**

1. (a) Kondenzator vidi $U_\mathrm{Th} = 12 \cdot \dfrac{12}{18} = 8{,}0$ (v $\mathrm V$) in $R_\mathrm{Th} = 4{,}0 + \dfrac{6{,}0 \cdot 12}{18} = 8{,}0$ (v $\mathrm{k\Omega}$).
2. $\tau_1 = 8{,}0 \cdot 0{,}50 = 4{,}0$ (v $\mathrm{ms}$), torej ravno $t_1$: $u_C(t_1) = 8{,}0\,(1 - \mathrm e^{-1}) \approx 5{,}06$ (v $\mathrm V$).
3. (b) Tik pred odprtjem v kondenzator teče $\dfrac{8{,}0 - 5{,}057}{8{,}0} \approx 0{,}368$ (v $\mathrm{mA}$). Potencial A je za padec na $R_3$ višji od $u_C$: $5{,}057 + 4{,}0 \cdot 0{,}368 \approx 6{,}53$ (v $\mathrm V$). Zato je $i_2 = \dfrac{6{,}53}{12} \approx 0{,}544$ (v $\mathrm{mA}$).
4. Tik po odprtju je $u_C$ enaka, vir pa odklopljen. Kondenzator žene tok skozi $R_3$ in $R_2$ zaporedno: $i_2 = \dfrac{5{,}057}{16} \approx 0{,}316$ (v $\mathrm{mA}$). Tok skozi upor *skoči*, napetost kondenzatorja ne.
5. (c) Nova časovna konstanta je $\tau_2 = 16 \cdot 0{,}50 = 8{,}0$ (v $\mathrm{ms}$). Od $t_1$ preteče $8{,}0 \cdot \ln 5{,}057 \approx 13{,}0$ (v $\mathrm{ms}$), torej je $t \approx 17{,}0\,\mathrm{ms}$.
6. (d) Kondenzator odda $\dfrac{1}{2} \cdot 0{,}50 \cdot 5{,}057^2 \approx 6{,}39$ (v $\mathrm{\mu J}$). Skozi $R_2$ in $R_3$ teče isti tok, zato je delež $R_2$ enak $\dfrac{12}{16}$: $W_2 = 6{,}39 \cdot 0{,}75 \approx 4{,}8$ (v $\mathrm{\mu J}$).
7. Odgovor: $5{,}06\,\mathrm V$; $0{,}544\,\mathrm{mA}$ in $0{,}316\,\mathrm{mA}$; $17{,}0\,\mathrm{ms}$; $4{,}8\,\mathrm{\mu J}$.

### Primer 4 – zdaj ti: zelo velika upornost

Upornost izolacijskega filma je tako velika, da toka ne izmerimo neposredno. Vzporedno s filmom vežemo dober kondenzator $C = 1{,}00\,\mathrm{nF}$ in voltmeter z notranjo upornostjo $R_V = 10{,}0\,\mathrm{G\Omega}$, vse nabijemo na $5{,}0\,\mathrm V$ in vir odklopimo. Po $8{,}0\,\mathrm s$ ostane $2{,}0\,\mathrm V$. Kolikšna je upornost filma $R_x$?

**Podatki:** $C = 1{,}00\,\mathrm{nF}$, $R_V = 10{,}0\,\mathrm{G\Omega}$, $u_0 = 5{,}0\,\mathrm V$, $u = 2{,}0\,\mathrm V$, $t = 8{,}0\,\mathrm s$
**Iščemo:** $R_x$

:::formula
$\tau = \dfrac{t}{\ln(u_0/u)}$, $\quad \dfrac{1}{R} = \dfrac{1}{R_x} + \dfrac{1}{R_V}$
:::

**Rešitev:**

1. $\tau = \dfrac{8{,}0}{\ln 2{,}5} \approx 8{,}73$ (v $\mathrm s$).
2. Skupna upornost, prek katere se kondenzator prazni: $R = \dfrac{\tau}{C} \approx 8{,}73\,\mathrm{G\Omega}$.
3. Naprej sam: izloči upornost voltmetra. Premisli še, ali je meritev zanesljiva.

:::premisli
Film in voltmeter z $10{,}0\,\mathrm{G\Omega}$ sta vezana vzporedno in imata skupaj $8{,}73\,\mathrm{G\Omega}$. Kolikšna je upornost filma? Zakaj je ta rezultat občutljiv na majhno napako časa?
---
$\frac{1}{R_x} = \frac{1}{8{,}73} - \frac{1}{10{,}0} \approx 0{,}0145\,\mathrm{(G\Omega)^{-1}}$, zato je $R_x \approx 69\,\mathrm{G\Omega}$. Odštevamo skoraj enaki števili. Če bi bila skupna upornost za $1\,\%$ večja, bi dobili $75\,\mathrm{G\Omega}$, torej skoraj desetino več. Naboj večinoma odteče skozi voltmeter; za tak film potrebujemo merilnik z mnogo večjo upornostjo.
:::

## Pogoste napake

- **Za $\tau$ vzamem kar upor ob viru.** Pomembno je, kaj vidi *kondenzator* ob izklopljenih virih. V prvem zgledu sta $R_1$ in $R_2$ zanj vzporedna, čeprav je $R_1$ narisan zaporedno z virom.
- **Vse količine so ob preklopu zvezne.** Zvezni sta $u_C$ in $i_L$. Tok skozi upor lahko skoči, kot v Primeru 3; zato $x_0$ vzemi *po* preklopu.
- **»Večja napetost vezje pospeši.«** Hitrost v voltih na sekundo je res večja, čas do danega deleža končne vrednosti pa enak.
- **Pri tuljavi $\tau = RL$.** Enota $\mathrm{\Omega\,H}$ ni sekunda. Prava je $\mathrm H/\Omega = \mathrm s$.
- **Ob odklopu tuljave tok takoj izgine.** Tok si mora poiskati pot. Brez vzporednega upora ali drugega elementa napetost zraste, dokler stikalo ne prebije.

## Povzetek

- **Kirchhoffova zakona** veljata v modelu elementov: naboj se nabira le v kondenzatorjih, pretok se spreminja le v tuljavah, signal je počasen glede na čas potovanja čez vezje.
- **Thevenin:** uporovno vezje z viri je na sponkah $U = U_\mathrm{Th} - R_\mathrm{Th}I$.
- **Zvezni** sta $u_C$ in $i_L$.
- **Pravilo treh števil** (začetna, končna, $\tau$) za en kondenzator ali eno tuljavo:

$$x(t) = x_\infty + (x_0 - x_\infty)\,\mathrm e^{-t/\tau}$$

- $\tau = R_\mathrm{Th}C$ ali $\tau = L/R_\mathrm{Th}$; od napetosti vira ni odvisna.
- Ustaljeno pri stalnih virih: kondenzator je prekinitev, tuljava kratek stik.

## Za izpit

Znati moraš povedati:

- oba Kirchhoffova zakona in pogoje, pod katerimi veljata;
- superpozicijo in Theveninov izrek z dokazom ter pomen $U_\mathrm{Th}$ in $R_\mathrm{Th}$;
- kateri količini sta zvezni in zakaj;
- izpeljavo pravila treh števil za RC in RL;
- kam gre energija kondenzatorja oziroma tuljave po preklopu.

### Naloga 1

Generator daje periodično napetost: polovico periode, $t_h$, je $10\,\mathrm V$, drugo polovico $0$; prek $0\,\mathrm V$ je kratko sklenjen in nima notranje upornosti. Priključen je na delilnik $R_1 = R_2 = 20\,\mathrm{k\Omega}$, vzporedno z $R_2$ je $C = 0{,}10\,\mathrm{\mu F}$. (a) Kakšno napetost in upornost vidi kondenzator? (b) Izpelji največjo in najmanjšo $u_C$ v ustaljenem nihanju in ju izračunaj pri $t_h = 1{,}0\,\mathrm{ms}$. (c) Kolikšni sta povprečje in razpon $u_C$ pri $t_h = 20\,\mathrm{\mu s}$? Kaj vezje tedaj dela?

**Rešitev:**

1. (a) $U_\mathrm{Th}$ je izmenoma $5{,}0\,\mathrm V$ in $0$, $R_\mathrm{Th} = 10\,\mathrm{k\Omega}$ v obeh polovicah. Zato je $\tau = 10^4 \cdot 10^{-7} = 1{,}0 \cdot 10^{-3}$ (v $\mathrm s$).
2. (b) V ustaljenem nihanju se vsaka perioda začne pri isti najmanjši vrednosti $u_-$. Z oznako $q = \mathrm e^{-t_h/\tau}$ je na koncu polnjenja $u_+ = U_\mathrm{Th} + (u_- - U_\mathrm{Th})\,q$, na koncu praznjenja $u_- = u_+q$.
3. Vstavimo drugo v prvo: $u_+(1 - q^2) = U_\mathrm{Th}(1 - q)$, torej
   $$u_+ = \frac{U_\mathrm{Th}}{1 + q}, \qquad u_- = \frac{U_\mathrm{Th}\,q}{1 + q}$$
4. Pri $t_h = \tau$ je $q = \mathrm e^{-1}$: $u_+ = \dfrac{5{,}0}{1 + 0{,}3679} \approx 3{,}66$ (v $\mathrm V$) in $u_- = 3{,}655 \cdot 0{,}3679 \approx 1{,}34$ (v $\mathrm V$).
5. (c) Povprečje $u_C$ v ustaljenem nihanju je povprečje $U_\mathrm{Th}$, torej $2{,}5\,\mathrm V$: povprečen tok v kondenzator je nič, sicer bi se naboj kopičil. Razpon je
   $$u_+ - u_- = U_\mathrm{Th}\,\frac{1 - q}{1 + q} \approx U_\mathrm{Th}\,\frac{t_h}{2\tau} = 5{,}0 \cdot \frac{0{,}020}{2 \cdot 1{,}0} = 0{,}050\,\mathrm V$$
6. Odgovor: $3{,}66$ in $1{,}34\,\mathrm V$; pri hitrem preklapljanju $2{,}5\,\mathrm V$ z valovitostjo $50\,\mathrm{mV}$. Vezje *povpreči* signal, krajši od $\tau$.

### Naloga 2

Elektromagnet ($L = 0{,}40\,\mathrm H$, upornost navitja $R_L = 4{,}0\,\Omega$) napaja vir $20\,\mathrm V$ z notranjo upornostjo $1{,}0\,\Omega$ prek stikala. Navitju je vzporedno vezan zaščitni upor $R_p = 36\,\Omega$. (a) Kolikšen je ustaljeni tok navitja? (b) S kolikšno časovno konstanto se vzpostavi? (c) Stikalo odpremo. Kolikšna je največja napetost na $R_p$ in kakšen je njen predznak glede na prejšnjo? (d) Kdaj je tok $1\,\%$ začetnega? (e) Koliko energije polja se sprosti v $R_p$? (f) Kaj bi bilo s točko (c), če bi $R_p$ izpustili?

**Rešitev:**

1. (a) Ustaljeno je tuljava kratek stik, ostane $R_L$. Vzporedna upornost: $\dfrac{36 \cdot 4{,}0}{40} = 3{,}6$ (v $\Omega$), napetost na njej $20 \cdot \dfrac{3{,}6}{4{,}6} \approx 15{,}65$ (v $\mathrm V$). Tok navitja: $i_0 = \dfrac{15{,}65}{4{,}0} \approx 3{,}91$ (v $\mathrm A$).
2. (b) Tuljava vidi $R_L$ zaporedno z vzporedno vezavo notranje upornosti in $R_p$: $R_\mathrm{Th} = 4{,}0 + \dfrac{1{,}0 \cdot 36}{37} \approx 4{,}97$ (v $\Omega$), $\tau_1 = \dfrac{0{,}40}{4{,}97} \approx 0{,}080$ (v $\mathrm s$).
3. (c) Tok tuljave je zvezen in se zdaj sklene skozi $R_p$: $3{,}913 \cdot 36 \approx 141$ (v $\mathrm V$). Skozi $R_p$ teče v *nasprotno* smer kot prej, zato je predznak nasproten.
4. (d) $\tau_2 = \dfrac{0{,}40}{40} = 0{,}010$ (v $\mathrm s$), $t = 0{,}010 \cdot \ln 100 \approx 0{,}046$ (v $\mathrm s$).
5. (e) $W = \dfrac{1}{2} \cdot 0{,}40 \cdot 3{,}913^2 \approx 3{,}06$ (v $\mathrm J$). Tok skozi $R_p$ in $R_L$ je isti, zato v $R_p$ nastane $3{,}06 \cdot \dfrac{36}{40} \approx 2{,}76$ (v $\mathrm J$).
6. (f) Brez $R_p$ model napove neomejeno napetost. V resnici tok nadaljuje skozi iskro v stikalu ali prek kapacitivnosti med ovoji.
7. Odgovor: $3{,}91\,\mathrm A$; $80\,\mathrm{ms}$; $141\,\mathrm V$ z nasprotnim predznakom, sedemkrat več od napetosti vira; $46\,\mathrm{ms}$; $2{,}76\,\mathrm J$.

### Naloga 3

a) Navedi Theveninov izrek s pogoji in ga dokaži. b) Dokaži pravilo treh števil za tuljavo. c) Utemelji, ali drži: »Prazen kondenzator v vezju z uporovnim delilnikom in enim stalnim virom hitreje doseže $90\,\%$ končne napetosti, če napetost vira podvojimo.« d) Ali izrek o pravilu treh števil velja za vezje z dvema kondenzatorjema?

**Rešitev:**

1. a) Izrek in pogoji so v Razlagi. Jedro dokaza: $GV = s$, $V^{\mathsf T}GV > 0$ za $V \ne 0$, zato $V = G^{-1}s$. Odvisnost od toka bremena je linearna: $U = U_\mathrm{Th} - R_\mathrm{Th}I$.
2. b) $U_\mathrm{Th} = R_\mathrm{Th}i + L\dot i$. Z $i_\infty = U_\mathrm{Th}/R_\mathrm{Th}$ in $y = i - i_\infty$ je $\dot y = -\frac{R_\mathrm{Th}}{L}y$, zato $i = i_\infty + (i_0 - i_\infty)\,\mathrm e^{-t/\tau}$, $\tau = L/R_\mathrm{Th}$. Druge količine so oblike $a + bi$.
3. c) Ne drži. Čas do deleža $0{,}9$ je $\tau\ln 10$ in $\tau = R_\mathrm{Th}C$ ne vsebuje napetosti vira. Podvojita se napetost v vsakem trenutku in končna napetost, delež ostane isti. Določeno napetost *v voltih* pa vezje res doseže prej.
4. d) Splošno ne. Dva neodvisna kondenzatorja dasta sistem dveh enačb in navadno vsoto dveh eksponentnih členov. Izjema sta na primer vzporedna kondenzatorja, ki sta za vezje en sam.

## Drugače: Z analogijo

Mislimo si dve posodi z vodo. Visoka cisterna s stalno gladino je vir. Skozi cev, zatlačeno s peskom, se polni ozek valj.

- **Napetost** je višina gladine, **naboj** prostornina vode v valju, **kapacitivnost** presek valja.
- **Upor** je cev s peskom: pretok je sorazmeren z razliko gladin.
- **Časovna konstanta:** širok valj in gosta cev pomenita počasno polnjenje. Bolj ko sta gladini blizu, počasnejši je tok. Od tod eksponentni zaključek.
- **Dvakrat višja cisterna** požene dvakrat večji pretok, a mora valj napolniti dvakrat više. Čas do danega deleža je isti: to je zgodba telegrafskega kabla.
- **Tuljava** je dolga cev brez peska, v kateri teče voda. Voda ima vztrajnost. Če ventil na koncu hipoma zapreš, tlak zraste, kot napetost ob odklopu elektromagneta.

Kje primerjava odpove: naboja sta dveh predznakov, zato kondenzator nima »dna«, in pesek je dober zgled za upor le pri počasnem toku, ko je pretok sorazmeren z razliko tlakov.

## Drugače: Bolj natančno

**Poljuben vhod.** Naj ima vir spremenljivo napetost $U_\mathrm{Th}(t)$. Vsak kratek odsek $\mathrm dt'$ pusti na kondenzatorju prispevek, ki potem pojema. Po superpoziciji je po dolgem času

$$u_C(t) = \int_{-\infty}^{t}U_\mathrm{Th}(t')\,\mathrm e^{-(t - t')/\tau}\,\frac{\mathrm dt'}{\tau}$$

Kondenzator si torej zapomni zadnjih nekaj $\tau$. Če je signal počasen, mu $u_C$ sledi. Če je hiter, dobimo povprečje, kot v Nalogi 1. Na uporu ostane razlika; pri počasnem signalu je približno $\tau\,\frac{\mathrm dU_\mathrm{Th}}{\mathrm dt}$, vezje torej *odvaja*. Kaj to pomeni za sinusne signale, pove naslednja lekcija.

**Pravi kabel.** Upornost in kapacitivnost sta porazdeljeni po dolžini. Naj bosta $R'$ in $C'$ na meter; induktivnost in puščanje zanemarimo. Na odseku $\mathrm dx$ je $\frac{\partial u}{\partial x} = -R'i$ in $\frac{\partial i}{\partial x} = -C'\frac{\partial u}{\partial t}$, skupaj

$$\frac{\partial u}{\partial t} = \frac{1}{R'C'}\,\frac{\partial^2u}{\partial x^2}$$

To je difuzijska enačba, ista kot za prevajanje toplote. Značilni čas na razdalji $\ell$ je $R'C'\ell^2$, zato sunek ne potuje, temveč se razleze. Kvadrat dolžine, ki smo ga dobili z enim uporom in enim kondenzatorjem, ostane.

**En reaktivni element, en eksponent.** Število neodvisnih začetnih napetosti kondenzatorjev in tokov tuljav je red diferencialne enačbe. Kondenzator skupaj s tuljavo da red dva in s tem možnost nihanja.

## Drugače: Uporaba v stroki

**Superprevodni magneti.** Če del navitja izgubi superprevodnost, se tam sprošča toplota. Pri velikih magnetih zato pogosto uporabijo zaščito »zaznaj in izprazni«: na sponke je vezan zunanji upor, ki prevzame večino energije polja. Račun je Primer 2: tok pojema s časovno konstanto $L/R$, vroča točka se greje le kratek čas, omejitev pa je napetost na sponkah.

**Merjenje Boltzmannove konstante.** Iz drobne šumne napetosti upora lahko določimo $k_B$. V študentski različici poskusa mora meritev upoštevati kapacitivnost stikalne škatle, kablov in vhoda predojačevalnika; vhod sam prispeva $25\,\mathrm{pF}$. Z uporom sestavlja vezje RC kot naš film na kablu in zmanjša izmerjeno napetost. Študenti jo izmerijo posebej, v enaki postavitvi kot pri poskusu.

## Preveri se

? Štirim škatlam izmerimo napetost na sponkah pri tokovih bremena $0$; $1$ in $2\,\mathrm{mA}$ (izmišljeni podatki). Katera *ne more* biti iz samih uporov in stalnih neodvisnih virov?
- $6{,}0$; $5{,}0$; $4{,}0\,\mathrm V$
~ Napetost pada enakomerno, 1 V na miliamper. To je vir 6 V z 1 kΩ.
- $9{,}0$; $6{,}0$; $3{,}0\,\mathrm V$
~ Strm, a enakomeren padec pomeni le večjo notranjo upornost, 3 kΩ.
+ $5{,}0$; $4{,}5$; $3{,}5\,\mathrm V$
- $2{,}0$; $2{,}0$; $2{,}0\,\mathrm V$
~ Vodoravna premica je tudi premica: idealni vir z notranjo upornostjo nič.
> Linearna škatla da premico $U = U_\mathrm{Th} - R_\mathrm{Th}I$. Pri tretji je prvi padec $0{,}5\,\mathrm V$, drugi $1{,}0\,\mathrm V$, torej v njej je nelinearen element.

? Graf kaže napetost na kondenzatorju po preklopu (izmišljeni podatki). Začne se pri $2\,\mathrm V$ in se približuje $10\,\mathrm V$. Odčitaj časovno konstanto v milisekundah.
:::risba graf
opis: Napetost na kondenzatorju v odvisnosti od časa. Ob času 0 je 2 V, pri 2 ms približno 5,9 V, pri 4 ms približno 7,9 V, pri 8 ms približno 9,4 V, nato se približuje 10 V.
x: 0 .. 16 | 2 | t [ms]
y: 0 .. 11 | 1 | u [V]
črta: 0; 10 -> 16; 10 | siva črtkano
f: 10 - 8*exp(-x/3) | modra debelo
:::
= 3 ms | 2,7 do 3,3
~ 2,1 | To je čas do polovice poti (6 V). Do časovne konstante manjka še del: po τ je opravljenih 63 % poti.
~ 2,3 | Tu je napetost 6,3 V, torej 63 % končne vrednosti. Krivulja pa začne pri 2 V: po τ je opravljenih 63 % poti, napetost je 2 + 0,63 · 8 V.
~ 4 | Tu je napetost že skoraj 8 V, opravljenih je 74 % poti. Po τ je napetost 2 + 0,63 · 8 V, torej približno 7 V.
> Po času $\tau$ je opravljenih $63\,\%$ poti od $2$ do $10\,\mathrm V$: $2 + 0{,}632 \cdot 8 \approx 7{,}06\,\mathrm V$. To vrednost krivulja doseže pri $3\,\mathrm{ms}$.

? Superprevodni magnet praznimo skozi zunanji upor. Upornost tega upora podvojimo, začetni tok ostane enak. Kaj se zgodi?
- Začetna napetost ostane enaka, praznjenje traja dvakrat dlje.
~ Tako bi bilo pri kondenzatorju z dano napetostjo. Pri tuljavi je dan tok.
+ Začetna napetost se podvoji, časovna konstanta se razpolovi, sproščena energija ostane enaka.
- Začetna napetost se podvoji in sprosti se dvakrat več energije.
~ Energija je bila shranjena v polju, ½Li², in ni odvisna od upora.
- Začetni tok skozi upor se razpolovi, ker je upor večji.
~ Tok tuljave je zvezen: tik po preklopu teče skozi upor ves začetni tok.
> $U_0 = Ri_0$ in $\tau = L/R$. Njun produkt $Li_0$ je stalen.

? Vir $U_0$ je prek $R_1$ vezan na vzporedno vezavo $R_2$ in $C$. Študent išče $u_C(t)$ po sklenitvi stikala. Kateri korak je napačen?
- Kondenzator je bil prazen, zato je $u_C(0) = 0$.
~ To je prav: napetost na kondenzatorju je zvezna.
- Po dolgem času skozi $C$ ne teče tok, zato je $u_C(\infty) = U_0\frac{R_2}{R_1 + R_2}$.
~ To je prav: ostane navaden delilnik.
+ Naboj priteče skozi $R_1$ in $R_2$, zato je $\tau = (R_1 + R_2)C$.
- Napetost ima obliko $u_C(\infty)\,(1 - \mathrm e^{-t/\tau})$.
~ Oblika je prava. Napačna je vrednost τ iz drugega koraka.
> Ob izklopljenem viru sta $R_1$ in $R_2$ za kondenzator vzporedna: $\tau = \frac{R_1R_2}{R_1 + R_2}\,C$.

? Razvrsti korake, s katerimi po preklopu določiš tok skozi upor v vezju z enim kondenzatorjem.
1. Iz razmer pred preklopom določi napetost na kondenzatorju.
2. Kondenzator nadomesti z virom te napetosti in izračunaj tok skozi upor tik po preklopu.
3. Temu začetnemu toku dodaj še tok po dolgem času (kondenzator prekinjen) in časovno konstanto (viri izklopljeni).
4. Vsa tri števila vstavi v eksponentni izraz.
5. Iz dobljenega izraza izračunaj tok ob iskanem času.
> Zvezna je $u_C$, zato je treba začeti pri njej. Tok skozi upor lahko ob preklopu skoči; njegovo začetno vrednost dobiš šele iz $u_C$.

:::simboli
U_0 | napetost vira; pri tuljavi začetna napetost na uporu | | V
U_\mathrm{Th} | Theveninova napetost (odprte sponke) | | V
R_\mathrm{Th} | Theveninova upornost (viri izklopljeni) | | \Omega
U | napetost na sponkah | U = U_\mathrm{Th} - R_\mathrm{Th}I | V
I | tok bremena | | A
u, u_C | trenutna napetost na kondenzatorju | | V
u_R, u_L | napetost na uporu, na tuljavi | | V
u_0 | začetna napetost | | V
u_+, u_- | največja in najmanjša napetost v ustaljenem nihanju | | V
i, i_L | trenutni tok (skozi tuljavo) | | A
p | moč, ki jo element prejme | p = ui | W
i_C | tok v kondenzator | i_C = C\,\frac{\mathrm du_C}{\mathrm dt} | A
i_0 | začetni tok | | A
R, R_1, R_2, R_3 | upornost | | \Omega
R_x, R_V | upornost filma, voltmetra | | \Omega
C | kapacitivnost | | F
L | induktivnost | | H
\tau | časovna konstanta | \tau = R_\mathrm{Th}C | s | pri tuljavi $L/R_\mathrm{Th}$
t, t' | čas | | s
t_h | trajanje polovice periode | | s
q | faktor pojemanja v polovici periode | q = \mathrm e^{-t_h/\tau} | –
x, x_0, x_\infty | poljuben tok ali napetost: v času $t$, tik po preklopu, po dolgem času | | | pri kablu je $x$ lega
W | energija polja | W = \frac{1}{2}Li_0^2 | J
G | matrika prevodnosti vozlišč | | \Omega^{-1}
V | potenciali vozlišč | V = G^{-1}s | V
\Delta V | razlika potencialov na uporu | | V
s | tokovi virov v vozlišča | | A
T | znak za transponiranje | |
R', C' | upornost in kapacitivnost na meter kabla | | | $\Omega/\mathrm m$ in $\mathrm{F/m}$
e | osnova naravnih logaritmov | | –
d | znak za diferencial | |
:::

<<RACUN
vrednost: 20*30/50*0.25 | 3
vrednost: 12*10/22 | 5.4545
vrednost: 6*10/22 | 2.727
vrednost: 12*10/22*0.25 | 1.3636
vrednost: 4.5*500/750 | 3
vrednost: (4.5-3.6)/3.6 | 0.25
vrednost: 4*ln(20) | 11.98
vrednost: 2*100^2/2 | 10000
vrednost: 8*(1-exp(-1)) | 5.057
vrednost: (5.057+4*0.3679)/12 | 0.544
vrednost: 5.057/16 | 0.316
vrednost: 4+8*ln(5.057) | 16.97
vrednost: 0.25*5.057^2*0.75 | 4.795
vrednost: 8/ln(2.5) | 8.731
vrednost: 1/(1/8.7309-1/10) | 68.8
vrednost: 1/(1/(8.7309*1.01)-1/10) | 74.62
vrednost: 5/(1+exp(-1)) | 3.655
vrednost: 5*exp(-1)/(1+exp(-1)) | 1.345
vrednost: 5*(1-exp(-0.02))/(1+exp(-0.02)) | 0.05
vrednost: 20*3.6/4.6/4 | 3.913
vrednost: 0.4/(4+36/37) | 0.0804
vrednost: 3.913*36 | 140.9
vrednost: 0.01*ln(100) | 0.0461
vrednost: 0.2*3.913^2*36/40 | 2.756
vrednost: 2+8*(1-exp(-1)) | 7.057
enako: 5*(1-q^2)/(1+q) | 5*(1-q)
odvod: a+(b-a)*exp(-t/k) | t | -(b-a)*exp(-t/k)/k
integral: exp(-(t-s)/k)/k | s | 0 | t | 1-exp(-t/k)
>>
