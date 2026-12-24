---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Pakirna linija potrebuje nov pogon traku. Trak se po vsakem paketu ustavi in znova požene na $120\,\mathrm{rad/s}$, robot pa sme prijeti paket šele, ko se hitrost umiri. Na izbiro sta dva pogona:

- pogon A pri $1\,\mathrm{V}$ doseže $20\,\mathrm{rad/s}$ in stane $600$ evrov;
- pogon B pri $1\,\mathrm{V}$ doseže $10\,\mathrm{rad/s}$ in stane $1500$ evrov.

Sošolec odloči v nekaj sekundah: »Pogon A ima dvakrat večje ojačenje, torej bo dvakrat hitreje na pravi hitrosti. Pa še cenejši je.«

Prvi stavek je napačen, čeprav zveni prepričljivo. Ojačenje pove, *kje* se hitrost ustali, ne pa, *kdaj*. Drugi podatek se skriva v **prenosni funkciji** pogona. Iz nje prebereš, kako hitro se sistem odzove, ali pri tem zaniha in ali se sploh umiri. V Primeru 2 boš z njo izračunal celo, v koliko dneh se dražji pogon odplača. Isti zapis velja za bojler, električni filter, robotski sklep in anteno.

## Razlaga

### Izhodišče: element, ki se odzove takoj

Senzor pogosto opišeš z enim številom, z občutljivostjo oziroma **ojačenjem** $K$. Če je vhod $u$, je izhod

$$y = K u$$

Tak opis je **statičen**: izhod je v vsakem trenutku odvisen samo od vhoda v istem trenutku. Pri termometru, ki že dolgo stoji v prostoru, je to v redu. Pri motorju, ki ga pravkar vklopiš, pa ne: napetost skoči v hipu, hitrost pa ne more, ker ima rotor vztrajnost.

K temu preprostemu $K$ se bomo ves čas vračali in pri vsakem koraku vprašali, v čem se dinamični sistem od njega razlikuje.

### Prva razlika: izhod zamuja

Sistem, ki zamuja, opiše diferencialna enačba. Za hitrost motorja je dober približek enačba prvega reda:

$$T y'(t) + y(t) = K u(t)$$

Ko se hitrost ustali, je $y' = 0$ in ostane natanko stari statični opis $y = Ku$. Novi člen $T y'$ torej opiše samo prehod. Število $T > 0$ ima enoto sekunde in se imenuje **časovna konstanta**.

**Definicija.** Sistem z vhodom $u$ in izhodom $y$ je **linearen in časovno nespremenljiv** (LTI), če

- vhodu $c_1 u_1 + c_2 u_2$ pri ničelnem začetnem stanju pripada izhod $c_1 y_1 + c_2 y_2$ (superpozicija);
- zakasnjenemu vhodu $u(t - t_0)$ pripada enako zakasnjen izhod $y(t - t_0)$.

Linearna diferencialna enačba s konstantnimi koeficienti ima obe lastnosti. Enačba s členom $y^2$ nima prve, enačba s koeficientom, ki se s časom spreminja, nima druge.

### Druga razlika: namesto števila funkcija

Diferencialno enačbo bi radi zapisali tako preprosto kot $y = Ku$. To omogoči **Laplaceova transformacija**, ki funkciji časa $f(t)$, $t \ge 0$, priredi funkcijo spremenljivke $s$:

$$F(s) = \int_0^\infty e^{-st} f(t)\,dt$$

Spremenljivka $s$ je kompleksno število z enoto $\mathrm{s^{-1}}$. Potrebuješ samo tri pare:

| $f(t)$ | $F(s)$ |
|---|---|
| $1$ (enotina stopnica) | $\dfrac{1}{s}$ |
| $e^{pt}$ | $\dfrac{1}{s - p}$ |
| $t\,e^{pt}$ | $\dfrac{1}{(s - p)^2}$ |

in eno pravilo: odvod postane množenje s $s$.

**Izpeljava.** Z integracijo po delih dobimo

$$\int_0^\infty e^{-st} f'(t)\,dt = \left[e^{-st} f(t)\right]_0^\infty + s \int_0^\infty e^{-st} f(t)\,dt$$

Pri dovolj velikem realnem delu $s$ je vrednost na zgornji meji enaka nič, zato je transformiranka odvoda $sF(s) - f(0)$.

Uporabimo pravilo na enačbi motorja, ki na začetku miruje, $y(0) = 0$. Dobimo $T s\,Y(s) + Y(s) = K\,U(s)$, torej

$$Y(s) = \frac{K}{Ts + 1}\,U(s)$$

Zapis je spet »izhod je nekaj krat vhod«. Na mestu števila $K$ zdaj stoji funkcija.

**Definicija.** **Prenosna funkcija** LTI-sistema je razmerje Laplaceovih transformirank izhoda in vhoda **pri ničelnih začetnih pogojih**:

$$G(s) = \frac{Y(s)}{U(s)}$$

Enačbi

$$a_n y^{(n)} + \dots + a_0 y = b_m u^{(m)} + \dots + b_0 u$$

pripada ulomek dveh polinomov

$$G(s) = \frac{b_m s^m + \dots + b_1 s + b_0}{a_n s^n + \dots + a_1 s + a_0}$$

Prenosna funkcija je lastnost sistema. Od vhoda ni odvisna, čeprav vhod nastopa v definiciji: če $U$ podvojiš, se podvoji tudi $Y$. Stopnja imenovalca $n$ je **red** sistema (če v ulomku ni skupnih faktorjev). Za resnične naprave je $m \le n$; tedaj rečemo, da je $G$ **pravilna**.

### Tretja razlika: ojačenje pove kam, pol pove kako hitro

**Definicija.** Naj bo $G$ okrajšan ulomek. **Ničle** sistema so ničle števca, **poli** sistema pa ničle imenovalca. **Statično ojačenje** je $G(0)$, če $0$ ni pol.

Pri motorju je $G(0) = K$, edini pol pa je

$$p = -\frac{1}{T}$$

Da ločimo njuni vlogi, damo na vhod stopnico velikosti $u_0$: vhod ob $t = 0$ skoči z $0$ na $u_0$ in tam ostane, torej je $U(s) = u_0/s$. Izhod razcepimo na parcialna ulomka:

$$Y(s) = \frac{K u_0}{s(Ts + 1)}$$

$$Y(s) = K u_0\left(\frac{1}{s} - \frac{1}{s + 1/T}\right)$$

S tabelo preberemo **odziv na stopnico**:

$$y(t) = K u_0\left(1 - e^{-t/T}\right)$$

Ojačenje $K$ je zunaj oklepaja in samo raztegne graf navpično. Čas nastopa le v razmerju $t/T$. Zato velja za vsak sistem prvega reda ista tabela:

| $t$ | doseženi delež končne vrednosti |
|---|---|
| $T$ | $63{,}2\,\%$ |
| $2T$ | $86{,}5\,\%$ |
| $3T$ | $95{,}0\,\%$ |
| $4T$ | $98{,}2\,\%$ |

**Umiritveni čas** je čas, po katerem izhod ostane v dogovorjenem pasu okoli končne vrednosti, običajno $\pm 2\,\%$. Pri prvem redu je $T \ln 50 \approx 3{,}9\,T$, v praksi zaokroženo na $4T$.

Vrnimo se k pogonoma. Meritev pokaže $T_A = 0{,}4\,\mathrm{s}$ in $T_B = 0{,}1\,\mathrm{s}$. Pogon A dobi $6\,\mathrm{V}$, pogon B pa $12\,\mathrm{V}$, da oba končata pri $120\,\mathrm{rad/s}$.

:::risba graf
opis: Odziva pogonov na stopnico, čas od 0 do 2 sekund, hitrost od 0 do 140 radianov na sekundo. Obe krivulji se začneta v 0 in se približujeta 120. Krivulja pogona B s časovno konstanto 0,1 s je pri vrhu že po 0,4 s, krivulja pogona A s časovno konstanto 0,4 s šele po približno 1,6 s. Pri času ene časovne konstante sta obe pri 75,9.
x: 0 .. 2 | 0,4 | t [s]
y: 0 .. 140 | 20 | ω [rad/s]
višina: 260
črta: 0; 120 -> 2; 120 | črtkano siva
f: 120*(1-exp(-x/0,4)) | modra
f: 120*(1-exp(-x/0,1)) | oranžna debelo
točka: 0,1; 75,85 | T_B | desno | oranžna
točka: 0,4; 75,85 | T_A | desno | modra
napis: 0,5; 122 | pogon B | nad | oranžna
napis: 0,95; 100 | pogon A | desno | modra
podnapis: Enaka končna hitrost, različna časovna konstanta
:::

Pogon z manjšim ojačenjem je štirikrat hitrejši. Sošolčev sklep ne drži, ker je iz $K$ skušal prebrati nekaj, kar je zapisano v polu.

:::premisli
Pogonu A podvojiš napetost s $6\,\mathrm{V}$ na $12\,\mathrm{V}$. Kaj se zgodi s časom, v katerem doseže $95\,\%$ svoje nove končne hitrosti?
---
Nič, ostane približno $3T = 1{,}2\,\mathrm{s}$. Sistem je linearen: podvoji se cela krivulja, tudi njena končna vrednost. Pol $-1/T$ od vhoda ni odvisen. Hitreje bi dosegel le *staro* končno hitrost, a se pri njej ne bi ustavil.
:::

Kam gre izhod, včasih preberemo kar iz $Y(s)$, brez inverzne transformacije.

**Izrek (o končni vrednosti).** Če imajo vsi poli funkcije $sY(s)$ negativen realni del, potem limita obstaja in velja

$$\lim_{t \to \infty} y(t) = \lim_{s \to 0} s\,Y(s)$$

Za stopnico $U(s) = u_0/s$ in sistem s samimi poli v levi polravnini dobimo $y(\infty) = G(0)\,u_0$. Pogoja ne smeš izpustiti. Pri $G(s) = 1/(s - 1)$ bi formula dala $-u_0$, pravi odziv $u_0(e^t - 1)$ pa raste čez vse meje.

### Četrta razlika: poli so lahko kompleksni

En sam realen pol ne more zanihati. Sistem drugega reda, na primer masa na vzmeti z dušilnikom ali električni krog s tuljavo in kondenzatorjem, lahko. Zapišemo ga v standardni obliki

$$G(s) = \frac{K \omega_0^2}{s^2 + 2\zeta\omega_0 s + \omega_0^2}$$

kjer je $\omega_0 > 0$ **lastna krožna frekvenca** nedušenega sistema, $\zeta \ge 0$ pa **razmernik dušenja** (brez enote). Diskriminanta imenovalca je $4\omega_0^2(\zeta^2 - 1)$, zato o vrsti polov odloča $\zeta$:

| $\zeta$ | pola | odziv na stopnico |
|---|---|---|
| $\zeta > 1$ | različna realna | brez nihanja, počasen |
| $\zeta = 1$ | dvojni realni $-\omega_0$ | meja, najhitrejši brez prenihaja |
| $0 < \zeta < 1$ | konjugiran par | zaniha čez končno vrednost |
| $\zeta = 0$ | $\pm \mathrm{j}\omega_0$ | niha brez prenehanja |

Pri $0 < \zeta < 1$ pišemo pola kot

$$p_{1,2} = -\sigma \pm \mathrm{j}\omega_d$$

s $\sigma = \zeta\omega_0$ in $\omega_d = \omega_0\sqrt{1 - \zeta^2}$. Odziv na stopnico je

$$y(t) = K u_0\left[1 - e^{-\sigma t}\left(\cos\omega_d t + \frac{\sigma}{\omega_d}\sin\omega_d t\right)\right]$$

Realni del pola določa, kako hitro nihanje zamre, imaginarni pa, kako hitro niha.

**Izpeljava prenihaja.** Odvod odziva je

$$y'(t) = K u_0\,\frac{\omega_0^2}{\omega_d}\,e^{-\sigma t}\sin\omega_d t$$

Prvič po začetku je nič pri $\omega_d t = \pi$. Prvi in najvišji vrh je zato ob času

$$t_p = \frac{\pi}{\omega_d}$$

Tam je $\cos\pi = -1$ in $\sin\pi = 0$, zato izhod preseže končno vrednost za delež

$$M_p = e^{-\pi\sigma/\omega_d} = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$$

Temu deležu rečemo **prenihaj**. Odvisen je samo od $\zeta$. Umiritveni čas za pas $\pm 2\,\%$ ocenimo z ovojnico $e^{-\sigma t}$, torej približno s $4/\sigma$.

### Peta razlika: izhod lahko uide

Statični element z omejenim vhodom vedno da omejen izhod. Dinamični sistem tega ne zagotavlja.

**Definicija.** Sistem je **stabilen** (natančneje: vhodno-izhodno oziroma BIBO stabilen), če vsakemu omejenemu vhodu pri ničelnih začetnih pogojih pripada omejen izhod.

**Izrek.** Naj bo $G$ pravilna racionalna funkcija v okrajšani obliki. Sistem je stabilen natanko tedaj, ko imajo **vsi** poli negativen realni del.

**Dokaz.** Zapišimo $G(s) = c + G_1(s)$, kjer je $c$ konstanta, števec $G_1$ pa ima nižjo stopnjo od imenovalca. Konstanta na stabilnost ne vpliva. Naj bo $g(t)$ original funkcije $G_1$, torej funkcija časa s transformiranko $G_1$. Po razcepu na parcialne ulomke je $g$ vsota členov oblike $A\,t^k e^{pt}$, kjer je $p$ pol. Izhod je tedaj konvolucija

$$y(t) = c\,u(t) + \int_0^t g(\tau)\,u(t - \tau)\,d\tau$$

(⇐) Naj bo $\operatorname{Re} p < 0$ za vse pole. Potem $g$ eksponentno pojema in je integral $\int_0^\infty |g(\tau)|\,d\tau$ končen; njegovo vrednost označimo z $N$. Iz $|u| \le M$ sledi $|y(t)| \le |c|M + MN$, torej je izhod omejen.

(⇒) Pokažimo, da pol z $\operatorname{Re} p \ge 0$ stabilnost pokvari. Če je $\operatorname{Re} p > 0$, stopnica na vhodu tega pola ne odstrani in odziv vsebuje rastoči člen z $e^{pt}$. Če je $p = 0$, stopnica s svojim $1/s$ naredi vsaj dvojni pol in odziv vsebuje člen s $t$. Če je $p = \pm\mathrm{j}\omega$, naredi dvojni pol vhod $\sin\omega t$ in amplituda raste s $t$. V vseh treh primerih je vhod omejen, izhod pa ne. $\blacksquare$

:::risba skica
opis: Kompleksna ravnina polov. Navpična imaginarna os jo deli na levo in desno polovico. V levi polovici, označeni kot stabilno, so realni pol in konjugiran par. Na imaginarni osi je par polov, pri katerem nihanje ne zamre. V desni polovici, označeni kot nestabilno, je realni pol.
območje: -5; -3,6 .. 4,4; 3,8
pravokotnik: -5; -3 .. 0; 3 | zelena ozadje
puščica: -5; 0 -> 4; 0
puščica: 0; -3,4 -> 0; 3,6
napis: 3,8; -0,1 | Re s | pod
napis: 0,15; 3,4 | Im s | desno
točka: -3,6; 0 | zamre | nad | zelena
točka: -2; 1,9 | niha in zamre | nad | zelena
točka: -2; -1,9 | | pod | zelena
točka: 0; 1,3 | niha | desno | oranžna
točka: 0; -1,3 | niha | desno | oranžna
točka: 2; 0 | raste | nad | rdeča
napis: -2,6; -2,6 | STABILNO | sredina | debelo
napis: 2,2; -2,6 | NESTABILNO | sredina | debelo
podnapis: Lega polov določa vrsto odziva
:::

Polov ni treba vedno izračunati. Za polinom **drugega reda** $a_2 s^2 + a_1 s + a_0$ z $a_2 > 0$ velja: obe ničli imata negativen realni del natanko tedaj, ko sta $a_1 > 0$ in $a_0 > 0$. Vsota ničel je namreč $-a_1/a_2$, produkt pa $a_0/a_2$. Za polinom **tretjega reda** z $a_3 > 0$ pozitivni koeficienti niso dovolj; Hurwitzev kriterij zahteva, da so vsi pozitivni in hkrati

$$a_2 a_1 > a_3 a_0$$

### Šesta razlika: ojačenje je odvisno od frekvence

Statični element sinusno nihanje poveča $K$-krat, naj bo počasno ali hitro. Dinamični sistem hitremu nihanju težje sledi. Koliko, pove kar $G$, če vanjo vstavimo $s = \mathrm{j}\omega$.

**Izrek (o frekvenčnem odzivu).** Naj bo sistem s pravilno racionalno funkcijo $G$ stabilen in $u(t) = A\sin\omega t$. Ko prehodni pojav zamre, je izhod nihanje z **isto** frekvenco:

$$y(t) = A\,|G(\mathrm{j}\omega)|\,\sin(\omega t + \varphi)$$

$$\varphi = \arg G(\mathrm{j}\omega)$$

**Dokaz.** Vzemimo vhod $A e^{\mathrm{j}\omega t}$ s transformiranko $A/(s - \mathrm{j}\omega)$. Število $\mathrm{j}\omega$ ni pol $G$, zato je v razcepu $Y$ na parcialne ulomke natanko en člen s tem polom, $A\,G(\mathrm{j}\omega)/(s - \mathrm{j}\omega)$. Vsi drugi členi pripadajo polom $G$ z negativnim realnim delom in zamrejo. Ostane $A\,G(\mathrm{j}\omega)e^{\mathrm{j}\omega t} = A\,|G(\mathrm{j}\omega)|\,e^{\mathrm{j}(\omega t + \varphi)}$. Koeficienti sistema so realni, zato imaginarnemu delu vhoda, $A\sin\omega t$, pripada imaginarni del izhoda. $\blacksquare$

Funkcijo $G(\mathrm{j}\omega)$ imenujemo **frekvenčni odziv**. Na **Bodejevem diagramu** je frekvenca v logaritemskem merilu, ojačenje pa v decibelih, $20\log_{10}|G(\mathrm{j}\omega)|$; drugi del diagrama kaže fazo $\varphi$. Za prvi red dobimo

$$|G(\mathrm{j}\omega)| = \frac{K}{\sqrt{1 + \omega^2T^2}}$$

$$\varphi = -\arctan\omega T$$

Pri **lomni frekvenci** $\omega = 1/T$ amplituda pade na $1/\sqrt{2} \approx 0{,}707$ statične, to je za $3\,\mathrm{dB}$, izhod pa zaostaja za $45^\circ$. Daleč nad njo vsaka desetkrat višja frekvenca vzame še $20\,\mathrm{dB}$. Lomna frekvenca je kar oddaljenost pola od izhodišča: pogon A ima $2{,}5\,\mathrm{rad/s}$, pogon B $10\,\mathrm{rad/s}$. Graf kaže ojačenji pogonov glede na njuni statični, zato se obe krivulji začneta pri $0\,\mathrm{dB}$.

:::risba graf
opis: Amplitudni del Bodejevega diagrama za pogona A in B glede na statično ojačenje. Vodoravno je krožna frekvenca v logaritemskem merilu od 0,1 do 1000 radianov na sekundo, navpično decibeli od −60 do 10. Obe krivulji sta sprva pri 0. Pogon A se prelomi pri 2,5, pogon B pri 10 radianih na sekundo; tam sta obe pri −3 decibelih, nato padata za 20 decibelov na dekado.
x: -1 .. 3 | 1 | ω [rad/s]
y: -60 .. 10 | 10 | dB
višina: 280
oznake: ne
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakax: 3 | 1000
oznakay: 0 | 0
oznakay: -20 | −20
oznakay: -40 | −40
oznakay: -60 | −60
f: -10*log(1 + (0,4*10^x)^2) | modra
f: -10*log(1 + (0,1*10^x)^2) | oranžna debelo
točka: 0,39794; -3,0103 | 2,5 | pod | modra
točka: 1; -3,0103 | | nad | oranžna
napis: 1; 1 | 10 | nad | oranžna
napis: 1,3; -24 | pogon A | pod levo | modra
napis: 2; -19 | pogon B | desno | oranžna
podnapis: Hitrejši pogon sledi tudi višjim frekvencam
:::

Pri drugem redu brez ničel in z malo dušenja amplituda najprej naraste, preden pade. Imenovalec $|G(\mathrm{j}\omega)|$ je najmanjši pri $\omega^2 = \omega_0^2(1 - 2\zeta^2)$, če je $\zeta < 1/\sqrt{2}$. To je **resonanca**; vrh je $1/(2\zeta\sqrt{1 - \zeta^2})$-krat višji od statičnega ojačenja.

**Kaj delajo ničle?** Stabilnosti ne spremenijo, spremenijo pa obliko odziva. Če ima $G$ ničlo $\mathrm{j}\omega$, nihanja s to frekvenco sploh ne prepusti; tako deluje zaporni filter za omrežni brum. Realna ničla $z \ne 0$ prinese faktor $1 - s/z$, zato odzivu $y$ brez ničle prišteje $-y'(t)/z$. Ničla v levi polravnini odziv pospeši in lahko povzroči prenihaj tudi pri realnih polih, ničla v desni pa izhod najprej potisne v napačno smer.

### Kaj ostane enako: vezave blokov

Dva zaporedna statična elementa imata skupno ojačenje $K_1 K_2$. S prenosnimi funkcijami je enako, če drugi blok prvega ne obremenjuje:

- **zaporedno:** $Y = G_2 (G_1 U)$, zato je $G = G_1 G_2$;
- **vzporedno:** $Y = G_1 U + G_2 U$, zato je $G = G_1 + G_2$.

Takšne zveze rišemo z **bločnim diagramom**: blok množi signal s svojo prenosno funkcijo, krog signale sešteje ali odšteje, iz razcepišča gre isti signal v obe veji.

Nova je vezava, pri kateri se izhod vrne na vhod.

:::risba skica
opis: Bločni diagram negativne povratne zveze. Želena vrednost R vstopi v krog s plusom, iz njega gre razlika E v blok G, iz bloka izhod Y. Od izhoda se veja vrne skozi blok H v isti krog z minusom.
območje: -0,6; -0,3 .. 10,6; 4,3
krog: 2; 3 | 0,35
pravokotnik: 4; 2,4 .. 6; 3,6
pravokotnik: 4; 0,2 .. 6; 1,4
puščica: 0; 3 -> 1,65; 3
puščica: 2,35; 3 -> 4; 3
puščica: 6; 3 -> 10; 3
črta: 8; 3 -> 8; 0,8
puščica: 8; 0,8 -> 6; 0,8
črta: 4; 0,8 -> 2; 0,8
puščica: 2; 0,8 -> 2; 2,65
točka: 8; 3
napis: 0,4; 3,1 | R | nad
napis: 3,1; 3,1 | E | nad
napis: 9,2; 3,1 | Y | nad
napis: 5; 3 | G | sredina | debelo
napis: 5; 0,8 | H | sredina | debelo
napis: 1,5; 3,1 | + | nad
napis: 1,9; 2,2 | − | levo
podnapis: Negativna povratna zveza
:::

Naj bo $R$ želena vrednost, $E = R - HY$ razlika in $Y = GE$. Vstavimo in izrazimo $Y$: $(1 + GH)Y = GR$. **Negativna povratna zveza** ima torej prenosno funkcijo

$$\frac{Y(s)}{R(s)} = \frac{G(s)}{1 + G(s)H(s)}$$

Poli zaprte zanke so rešitve **karakteristične enačbe** $1 + GH = 0$, ne poli $G$. Povratna zveza zato lahko pole premakne: počasen sistem pohitri, neprevidna nastavitev pa stabilnega naredi nestabilnega.

:::premisli
Motor s prenosno funkcijo $20/(0{,}4s + 1)$ zapreš v povratno zvezo s $H = 1$ in ojačevalnikom $K_r = 0{,}15$ pred motorjem. Ali bo zanka hitrejša ali počasnejša od samega motorja? Napovej, nato izračunaj pol.
---
Hitrejša. Karakteristična enačba je $0{,}4s + 1 + 0{,}15 \cdot 20 = 0$, torej $0{,}4s + 4 = 0$ in $s = -10\,\mathrm{s^{-1}}$. Časovna konstanta pade z $0{,}4\,\mathrm{s}$ na $0{,}1\,\mathrm{s}$. Cena: potrebna je večja začetna napetost, statično ojačenje zanke pa je $3/4$, zato ostane trajna napaka.
:::

V resnični zanki zamujata tudi ojačevalnik in filter pred motorjem. Naj ima vsak časovno konstanto $0{,}1\,\mathrm{s}$. Želena hitrost skoči na $120\,\mathrm{rad/s}$, ti pa povečuješ $K_r$, da bi bil trak hitrejši in napaka manjša. Napovej, kaj se bo zgodilo s poli in odzivom, nato premakni drsnik in poišči $K_r$, pri katerem nihanje ne zamre več.

:::skica zanka/ojacenje
opis: Interaktivna skica. Levo so trije poli zaprte zanke v kompleksni ravnini, desno hitrost traku po skoku želene hitrosti na 120 rad/s. Učenec z drsnikom spreminja ojačenje regulatorja od 0,025 do 0,75. Pri začetnih 0,15 sta pola −2,67 ± 7,15 j in −17,15, hitrost zaniha in se ustali pri 90 rad/s. Pri večjem ojačenju je končna napaka manjša, par polov pa se pomika v desno; pri 0,625 pride na imaginarno os in nihanje ne zamre več, nad to vrednostjo narašča.
:::

Mejo napove Hurwitzev kriterij. Karakteristična enačba $(0{,}4s + 1)(0{,}1s + 1)^2 + 20K_r = 0$ je razvita

$$0{,}004s^3 + 0{,}09s^2 + 0{,}6s + 1 + 20K_r = 0$$

Pogoj $0{,}09 \cdot 0{,}6 > 0{,}004(1 + 20K_r)$ da $K_r < 0{,}625$. Isti $K_r = 0{,}15$, ki je zanko brez dodatnih zamud samo pohitril, zdaj povzroči nihanje. Zamude v zanki torej omejujejo, koliko ojačenja si lahko privoščiš.

## Rešeni primeri

### Primer 1: grelna posoda (energetika)

Posodo z vodo v kotlovnici segreva električni grelnik z močjo $P$. Voda in posoda imata toplotno kapaciteto $C = 210\,\mathrm{kJ/K}$ (toliko toplote ju segreje za $1\,\mathrm{K}$), skozi steno pa uhaja $h = 70\,\mathrm{W}$ toplotnega toka na vsak kelvin razlike do okolice. Za temperaturno razliko do okolice $\vartheta$ velja $C\vartheta' + h\vartheta = P$. Na začetku ima voda temperaturo okolice. Določi prenosno funkcijo od moči do $\vartheta$, pol, končno razliko pri $2800\,\mathrm{W}$ in čas, v katerem doseže $95\,\%$ te razlike.

**Podatki:** $C = 210\,000\,\mathrm{J/K}$, $h = 70\,\mathrm{W/K}$, $P_0 = 2800\,\mathrm{W}$, $\vartheta(0) = 0$
**Iščemo:** $G(s)$, pol $p$, $\vartheta(\infty)$, $t_{95}$

:::formula
$G(s) = \dfrac{K}{Ts + 1}$, $\quad \vartheta(t) = K P_0\left(1 - e^{-t/T}\right)$
:::

**Rešitev:**

1. Odvod nadomestimo z množenjem s $s$ in delimo s $h$, da dobimo standardno obliko:

   $$G(s) = \frac{1/h}{(C/h)s + 1}$$

2. Preberemo $K = 1/70 \approx 0{,}0143$ (v $\mathrm{K/W}$) in $T = 210000/70 = 3000$ (v sekundah, torej $50$ minut).
3. Pol je $p = -1/3000$ (v $\mathrm{s^{-1}}$). Je negativen, sistem je stabilen, zato smemo uporabiti izrek o končni vrednosti.
4. Končna razlika (v kelvinih):

   $$\vartheta(\infty) = G(0)\,P_0 = \frac{2800}{70} = 40$$

5. Iz $1 - e^{-t/T} = 0{,}95$ sledi $e^{-t/T} = 0{,}05$, torej je čas (v sekundah)

   $$t_{95} = T\ln 20 = 3000 \cdot \ln 20 \approx 8987$$

   To je pričakovanih $3T$.
6. Odgovor: voda se ustali $40\,\mathrm{K}$ nad okolico, $95\,\%$ te razlike doseže po približno $150$ minutah. Močnejši grelnik bi dal višjo končno temperaturo, časovna konstanta $50$ minut pa bi ostala.

### Primer 2: v koliko dneh se odplača hitrejši pol (proizvodnja)

Pogona iz uvoda imata prenosni funkciji $G_A(s) = 20/(0{,}4s + 1)$ in $G_B(s) = 10/(0{,}1s + 1)$ (hitrost v $\mathrm{rad/s}$, napetost v $\mathrm{V}$). Robot po vsakem zagonu čaka, da se hitrost ustali v pasu $2\,\%$ okoli $120\,\mathrm{rad/s}$. Linija naredi $2000$ zagonov na dan, sekunda čakanja stane $0{,}01$ evra. Pogon A stane $600$, pogon B $1500$ evrov. Kolikšni napetosti potrebujeta in po koliko delovnih dneh se razlika v ceni povrne?

**Podatki:** $K_A = 20$ in $K_B = 10$ (v $\mathrm{rad/(V\,s)}$), $T_A = 0{,}4\,\mathrm{s}$, $T_B = 0{,}1\,\mathrm{s}$, $\omega_k = 120\,\mathrm{rad/s}$, $2000$ zagonov na dan, $0{,}01$ evra na sekundo, ceni $600$ in $1500$ evrov
**Iščemo:** napetosti $u_A$, $u_B$ in število dni $n$

:::formula
$\omega_k = K u_0$, $\quad t_{2\%} = T\ln 50$
:::

**Rešitev:**

1. Napetosti: $u_A = 120/20 = 6$ in $u_B = 120/10 = 12$ (v voltih). Manjše ojačenje popravimo z večjo napetostjo.
2. Umiritvena časa iz $e^{-t/T} = 0{,}02$: $t_A = 0{,}4 \cdot \ln 50 \approx 1{,}565$ in $t_B = 0{,}1 \cdot \ln 50 \approx 0{,}391$ (v sekundah).
3. Pogon B prihrani pri zagonu $0{,}3 \cdot \ln 50 \approx 1{,}174$ sekunde, ker se odštejeta časovni konstanti.
4. Dnevni prihranek: $2000 \cdot 1{,}174 \cdot 0{,}01 = 23{,}48$ evra.
5. Razlika cen je $900$ evrov, zato je $n = 900/23{,}48 \approx 38{,}3$.
6. Odgovor: pogona potrebujeta $6\,\mathrm{V}$ in $12\,\mathrm{V}$; dražji pogon B se povrne v 39. delovnem dnevu. Pri linijah z malo zagoni bi bila odločitev lahko obratna.

### Primer 3: miza merilnega stroja (konstrukterstvo, izpitna raven)

Miza merilnega stroja z maso $m = 2\,\mathrm{kg}$ je pritrjena z upogibnimi vzmetmi s skupnim koeficientom $k = 4000\,\mathrm{N/m}$ in dušilnikom $d = 80\,\mathrm{N\,s/m}$. Vhod je sila $F$, izhod odmik $x$; na začetku miza miruje v ravnovesju. (a) Zapiši prenosno funkcijo, pola in razmernik dušenja. (b) Sila skoči na $20\,\mathrm{N}$. Izračunaj končni odmik, prenihaj, čas in višino prvega vrha ter zapiši $x(t)$. (c) Pri katerem $d$ bi bil odziv najhitrejši brez prenihaja?

**Podatki:** $m = 2\,\mathrm{kg}$, $k = 4000\,\mathrm{N/m}$, $d = 80\,\mathrm{N\,s/m}$, $F_0 = 20\,\mathrm{N}$, $x(0) = 0$, $x'(0) = 0$
**Iščemo:** $G(s)$, $p_{1,2}$, $\zeta$, $x(\infty)$, $M_p$, $t_p$, $x_{max}$, $x(t)$, kritični $d_k$

:::formula
$m x'' + d x' + k x = F$, $\quad M_p = e^{-\pi\sigma/\omega_d}$, $\quad t_p = \pi/\omega_d$
:::

**Rešitev:**

1. (a) Transformacija da $(2s^2 + 80s + 4000)X = F$, zato je

   $$G(s) = \frac{1}{2s^2 + 80s + 4000} = \frac{0{,}5}{s^2 + 40s + 2000}$$

2. Imenovalec dopolnimo do kvadrata:

   $$s^2 + 40s + 2000 = (s + 20)^2 + 1600$$

   Pola sta $p_{1,2} = -20 \pm 40\mathrm{j}$ (v $\mathrm{s^{-1}}$), torej $\sigma = 20$ in $\omega_d = 40$.
3. Lastna frekvenca je $\omega_0 = \sqrt{2000} \approx 44{,}72$, razmernik dušenja $\zeta = 20/44{,}72 \approx 0{,}447$. Ker je med $0$ in $1$, pričakujemo prenihaj.
4. (b) Sistem je stabilen, zato je končni odmik (v metrih)

   $$x(\infty) = G(0)\,F_0 = \frac{20}{4000} = 0{,}005$$

5. Prenihaj: $M_p = e^{-\pi \cdot 20/40} \approx 0{,}208$. Vrh je ob $t_p = \pi/40 \approx 0{,}0785$ sekunde.
6. Višina vrha: $x_{max} = 5 \cdot (1 + 0{,}208) = 6{,}04$ (v milimetrih).
7. V splošni odziv vstavimo $\sigma/\omega_d = 0{,}5$. V milimetrih je

   $$x(t) = 5\left[1 - e^{-20t}\left(\cos 40t + 0{,}5\sin 40t\right)\right]$$

8. (c) Brez prenihaja in najhitreje je pri $\zeta = 1$. Iz $d^2 = 4mk$ sledi $d_k = 2\sqrt{2 \cdot 4000} \approx 178{,}9$ (v $\mathrm{N\,s/m}$).
9. Odgovor: miza se ustali pri $5{,}0\,\mathrm{mm}$, prej pa po $0{,}079\,\mathrm{s}$ doseže $6{,}04\,\mathrm{mm}$ ($20{,}8\,\%$ prenihaja). Za odziv brez prenihaja bi potrebovali dušilnik s približno $179\,\mathrm{N\,s/m}$.

### Primer 4: robotski sklep, zdaj ti

Zasuk sklepa majhnega robota opisuje $G(s) = 4/(s(s + 8))$ (kot v $\mathrm{rad}$, napetost v $\mathrm{V}$). Pred motor postavimo ojačevalnik $K_r > 0$ in zanko zapremo s $H = 1$: napetost je sorazmerna z razliko med želenim in izmerjenim kotom. Prijemalo ne sme zanihati čez cilj, sicer trči v izdelek. Kolikšen $K_r$ da najhitrejši odziv brez prenihaja?

**Podatki:** $G(s) = 4/(s(s + 8))$, $H = 1$, regulator $K_r$
**Iščemo:** $K_r$ pri $\zeta = 1$ in pola zanke

:::formula
$1 + K_r G(s) = 0$
:::

**Rešitev:**

1. Motor sam ni stabilen: ima pol $s = 0$, saj se ob stalni napetosti vrti naprej in kot raste.
2. Karakteristična enačba zanke je $s(s + 8) + 4K_r = 0$, torej $s^2 + 8s + 4K_r = 0$. Oba koeficienta sta pozitivna, zato je zanka stabilna za vsak $K_r > 0$.
3. Naprej sam: zapiši pogoj za dvojni pol, izračunaj $K_r$ in pol. Kaj se zgodi pri dvakrat večjem $K_r$?

:::premisli
Kolikšna sta $K_r$ in dvojni pol?
---
Diskriminanta mora biti nič: $64 - 16K_r = 0$, torej $K_r = 4$ (v $\mathrm{V/rad}$). Dvojni pol je $s = -4\,\mathrm{s^{-1}}$. Pri $K_r = 8$ dobiš $s^2 + 8s + 32 = 0$ in $s = -4 \pm 4\mathrm{j}$: realni del ostane enak, zato ovojnica ne zamre nič hitreje, pojavi pa se prenihaj $e^{-\pi} \approx 4{,}3\,\%$.
:::

## Pogoste napake

- **»Večje ojačenje pomeni hitrejši sistem.«** Zamenjana sta $K$ in $T$. Pri višji krivulji se zdi, da se dviga hitreje, vendar ima tudi višji cilj. Hitrost odziva primerjaj po deležu končne vrednosti, torej po polih. (V povratni zvezi ojačenje na pole vpliva, a zato, ker spremeni karakteristično enačbo.)
- **Pol prebran z napačnim predznakom.** Imenovalec $s + 5$ ima ničlo $-5$, ne $5$. Kdor pozabi enačiti z nič, stabilen sistem razglasi za nestabilnega.
- **Izrek o končni vrednosti brez pogoja.** Formula pogosto vrne neko število tudi takrat, ko izhod pobegne v neskončnost. Najprej preveri pole, nato računaj limito.
- **»Vsi koeficienti so pozitivni, torej je stabilen.«** To zadošča samo do drugega reda. Polinom

  $$s^3 + s^2 + s + 6 = (s + 2)(s^2 - s + 3)$$

  ima same pozitivne koeficiente, a par ničel z realnim delom $0{,}5$.
- **Pol odprte zanke namesto zaprte.** Ko sistem zapreš v povratno zvezo, o stabilnosti odloča $1 + GH = 0$. Poli same $G$ povedo le, kako se je obnašal prej.

## Povzetek

- **Prenosna funkcija** je razmerje transformirank izhoda in vhoda pri ničelnih začetnih pogojih; odvod postane množenje s $s$:

$$G(s) = \frac{Y(s)}{U(s)}$$

- **Poli** so ničle imenovalca okrajšane $G$, **ničle** ničle števca.
- **Statično ojačenje** $G(0)$ pove, kje se stabilen sistem ustali.
- **Prvi red** ima pol $-1/T$; po času $T$ doseže $63\,\%$, po $4T$ $98\,\%$ končne vrednosti:

$$y(t) = K u_0\left(1 - e^{-t/T}\right)$$

- **Drugi red** s poloma $-\sigma \pm \mathrm{j}\omega_d$ zaniha. Prenihaj je

$$M_p = e^{-\pi\sigma/\omega_d}$$

- **Stabilnost:** sistem je stabilen natanko tedaj, ko imajo vsi poli negativen realni del.
- **Frekvenčni odziv:** stabilen sistem sinusni vhod pomnoži z $|G(\mathrm{j}\omega)|$ in ga fazno premakne za $\arg G(\mathrm{j}\omega)$.
- **Povratna zveza** pole premakne na rešitve enačbe $1 + GH = 0$.

## Za izpit

Znati moraš povedati:

- definicijo LTI-sistema in prenosne funkcije, vključno s pogojem o začetnih vrednostih;
- izpeljavo pravila za transformacijo odvoda in odziva sistema prvega reda na stopnico;
- pomen $K$, $T$, $\zeta$, $\omega_0$ ter zvezo med lego polov in obliko odziva;
- izpeljavo časa prvega vrha in prenihaja;
- izrek o končni vrednosti s pogojem in protiprimer, ko pogoj ne velja;
- definicijo stabilnosti in izrek o legi polov z dokazom;
- izrek o frekvenčnem odzivu, lomno frekvenco prvega reda ter vpliv ničel;
- bločni diagram povratne zveze z izpeljavo njene prenosne funkcije.

### Naloga 1

Velika satelitska antena se obrača z motorjem. Ob upoštevanju vztrajnosti antene in zakasnitve ojačevalnika je prenosna funkcija od krmilnega signala do kota $G(s) = 10/(s(s + 2)(s + 5))$ (čas v sekundah). Kot vodi proporcionalni regulator z ojačenjem $K_r > 0$ v zanki z enotsko negativno povratno zvezo. (a) Za katere $K_r$ je zanka stabilna? (b) S kolikšno krožno frekvenco niha antena na meji stabilnosti in kolikšna je perioda? (c) Večji $K_r$ pomeni hitrejše sledenje satelitu, nihanje pa izgubo signala. Določi največji $K_r$, pri katerem so vsi poli še realni, in vse tri pole pri njem. (d) Kolikšna je pri tem $K_r$ končna vrednost kota, če želeni kot skoči za $1^\circ$?

**Rešitev:**

1. (a) Karakteristična enačba: $s(s + 2)(s + 5) + 10K_r = 0$, torej $s^3 + 7s^2 + 10s + 10K_r = 0$.
2. Hurwitzev kriterij: vsi koeficienti so pozitivni za $K_r > 0$, drugi pogoj pa zahteva $7 \cdot 10 > 10K_r$. Zanka je stabilna za $0 < K_r < 7$.
3. (b) Pri $K_r = 7$ se polinom razstavi:

   $$s^3 + 7s^2 + 10s + 70 = (s + 7)(s^2 + 10)$$

   Pola na imaginarni osi sta $\pm\mathrm{j}\sqrt{10}$.
4. Krožna frekvenca je $\omega = \sqrt{10} \approx 3{,}16$ (v $\mathrm{rad/s}$), perioda $2\pi/\sqrt{10} \approx 1{,}99$ sekunde.
5. (c) Pri majhnem $K_r$ so vsi poli realni (pri $K_r = 0$ so $0$, $-2$ in $-5$). Z naraščanjem $K_r$ se prva dva približujeta in se združita v dvojni pol, nato postaneta kompleksna. V dvojnem polu je nič tudi odvod polinoma: $3s^2 + 14s + 10 = 0$.
6. Rešitev med $-2$ in $0$ je

   $$s_d = \frac{-14 + \sqrt{196 - 120}}{6} \approx -0{,}8804$$

   Druga rešitev, okoli $-3{,}79$, pripada negativnemu $K_r$ in odpade.
7. Iz karakteristične enačbe je

   $$K_r = -\frac{s_d(s_d + 2)(s_d + 5)}{10} \approx \frac{0{,}8804 \cdot 1{,}1196 \cdot 4{,}1196}{10} \approx 0{,}406$$

8. Vsota polov je $-7$, zato je tretji pol $-7 + 2 \cdot 0{,}8804 = -5{,}2392$.
9. (d) Zanka je stabilna in ima

   $$\frac{Y}{R} = \frac{10K_r}{s^3 + 7s^2 + 10s + 10K_r}$$

   Pri $s = 0$ je razmerje $1$, zato je končna vrednost enaka želeni.
10. Odgovor: stabilna je za $0 < K_r < 7$; na meji niha s $3{,}16\,\mathrm{rad/s}$ (perioda $1{,}99\,\mathrm{s}$); največji $K_r$ s samimi realnimi poli je približno $0{,}406$, poli so $-0{,}880$ (dvojni) in $-5{,}24$ (v $\mathrm{s^{-1}}$); kot se ustali pri $1^\circ$ brez trajne napake, ker ima antena z motorjem pol v $0$.

### Naloga 2

Natančno navedi definicijo BIBO stabilnosti in izrek, ki jo poveže s poli. Nato obravnavaj dve elektronski vezji, čas je v mikrosekundah: integrator z operacijskim ojačevalnikom, $G_1(s) = 1/s$, in krog iz tuljave in kondenzatorja brez izgub, pri katerem je izhod napetost na kondenzatorju, $G_2(s) = 9/(s^2 + 9)$. Za vsako vezje poišči omejeno vhodno napetost z neomejenim izhodom ali dokaži, da je ni. Zakaj meritev odziva na eno samo stopnico ne dokaže stabilnosti?

**Rešitev:**

1. Definicija: sistem je BIBO stabilen, če vsakemu omejenemu vhodu pri ničelnih začetnih pogojih pripada omejen izhod.
2. Izrek: sistem s pravilno racionalno prenosno funkcijo v okrajšani obliki je BIBO stabilen natanko tedaj, ko imajo vsi poli negativen realni del.
3. Integrator ima pol $0$, zato po izreku ni stabilen. Omejen vhod $u = 1$ da $Y = 1/s^2$, torej $y(t) = t$, kar ni omejeno.
4. Krog ima pola $\pm 3\mathrm{j}$ z realnim delom nič, zato tudi ni stabilen. Vhod mora zadeti njegovo lastno frekvenco: vzamemo $u(t) = \cos 3t$. Izhod mora rešiti $y'' + 9y = 9\cos 3t$.
5. Poskusimo $y(t) = \frac{3}{2}\,t\sin 3t$, za katero je $y(0) = 0$ in $y'(0) = 0$. Prvi odvod je $y' = \frac{3}{2}\sin 3t + \frac{9}{2}\,t\cos 3t$, drugi $y'' = 9\cos 3t - \frac{27}{2}\,t\sin 3t$.
6. Ker je $9y = \frac{27}{2}\,t\sin 3t$, se člena s $t$ uničita in ostane $y'' + 9y = 9\cos 3t$. Amplituda $\frac{3}{2}t$ raste čez vse meje (resonanca).
7. Na enotino stopnico pa se krog odzove z $y(t) = 1 - \cos 3t$, kar je omejeno.
8. Odgovor: nobeno od vezij ni stabilno. Odziv kroga na stopnico je omejen, čeprav krog ni stabilen; definicija zahteva omejen izhod za *vsak* omejen vhod, zato en poskus stabilnosti ne dokaže, lahko pa jo ovrže. V resnici napetost omejijo izgube v žici in napajanje ojačevalnika, česar model ne vsebuje.

### Naloga 3

Piezoelektrični pozicioner (keramika, ki se pod napetostjo raztegne) premika lečo v laserskem obdelovalnem sistemu. Obravnavamo ga kot sistem drugega reda brez ničel. Ob skoku napetosti z $0$ na $2\,\mathrm{V}$ se odmik ustali pri $8\,\mathrm{\mu m}$, prvi vrh $10\,\mathrm{\mu m}$ pa doseže po $0{,}050\,\mathrm{s}$. (a) Izpelji, kako iz prenihaja dobiš $\zeta$. (b) Določi $K$, $\zeta$, $\omega_0$ in $G(s)$. (c) Oceni umiritveni čas za pas $\pm 2\,\%$ in povej, ali naprava zmore $10$ pomikov na sekundo, če se mora po vsakem umiriti. (d) Napetost nato niha sinusno z amplitudo $2\,\mathrm{V}$ in krožno frekvenco $\omega_0$. S kolikšno amplitudo in s kolikšnim faznim zaostankom niha leča?

**Rešitev:**

1. (a) Iz $M_p = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$ z logaritmom in kvadriranjem dobimo $(\ln M_p)^2(1 - \zeta^2) = \pi^2\zeta^2$. Ker je $\ln M_p < 0$, je pozitivna rešitev

   $$\zeta = \frac{-\ln M_p}{\sqrt{\pi^2 + (\ln M_p)^2}}$$

2. (b) Ojačenje: $K = 8/2 = 4$ (v $\mathrm{\mu m/V}$).
3. Prenihaj: $M_p = (10 - 8)/8 = 0{,}25$, zato je

   $$\zeta = \frac{1{,}3863}{\sqrt{\pi^2 + 1{,}3863^2}} \approx 0{,}404$$

4. Iz časa vrha: $\omega_d = \pi/0{,}050 \approx 62{,}83$ (v $\mathrm{rad/s}$).
5. Realni del pola:

   $$\sigma = \frac{-\ln M_p}{t_p} = \frac{1{,}3863}{0{,}050} \approx 27{,}73$$

   Potem je

   $$\omega_0 = \sqrt{62{,}83^2 + 27{,}73^2} \approx 68{,}68$$

6. Imenovalec: $2\sigma \approx 55{,}5$ in $\omega_0^2 \approx 4717$, števec $K\omega_0^2 \approx 18\,870$. Prenosna funkcija je

   $$G(s) \approx \frac{18\,870}{s^2 + 55{,}5s + 4717}$$

7. (c) Umiritveni čas: približno $4/27{,}73 \approx 0{,}144$ sekunde.
8. (d) Pri $s = \mathrm{j}\omega_0$ se v imenovalcu $s^2$ in $\omega_0^2$ uničita:

   $$G(\mathrm{j}\omega_0) = \frac{K\omega_0^2}{2\zeta\omega_0 \cdot \mathrm{j}\omega_0} = \frac{K}{2\zeta\,\mathrm{j}}$$

   Absolutna vrednost je $4/(2 \cdot 0{,}404) \approx 4{,}95$ (v $\mathrm{\mu m/V}$), faza $-90^\circ$. Amplituda leče je $2 \cdot 4{,}95 = 9{,}9$ (v $\mathrm{\mu m}$).
9. Odgovor: $K = 4\,\mathrm{\mu m/V}$, $\zeta \approx 0{,}40$, $\omega_0 \approx 68{,}7\,\mathrm{rad/s}$. Za $10$ pomikov na sekundo bi smel pomik trajati največ $0{,}10\,\mathrm{s}$, naprava pa potrebuje okoli $0{,}14\,\mathrm{s}$, zato brez dodatnega dušenja ali regulacije ne zmore. Pri sinusni napetosti s frekvenco $\omega_0$ leča niha z amplitudo približno $9{,}9\,\mathrm{\mu m}$, več kot bi dala enaka stalna napetost, in zaostaja za četrt nihaja.

## Drugače: Na sliki

Predstavljaj si, da pol prijemaš s prstom in ga vlečeš po kompleksni ravnini. Odziv na stopnico se ob tem preoblikuje:

- proti **levi**: ovojnica zamre hitreje;
- proti **desni**: umirjanje se vleče, na imaginarni osi nihanje ne preneha več, desno od nje raste;
- **stran od realne osi**: nihljaji so gostejši, prenihaj višji.

:::risba graf
opis: Odziv na stopnico sistema s poloma z realnim delom −σ in imaginarnim delom ±ω. V aplikaciji se σ in ω spreminjata z drsnikoma; izbrano je σ = {a} in ω = {b}. Krivulja se začne v 0 in niha okoli končne vrednosti 1, prvi vrh je ob času {pi/b:.2} s.
x: 0 .. 5 | 1 | t [s]
y: 0 .. 2,4 | 0,4 | y
višina: 260
drsnik: a | -0,2 .. 3 | 0,1 | 1 | oddaljenost od imaginarne osi σ
drsnik: b | 1 .. 8 | 0,5 | 4 | imaginarni del ω
črta: 0; 1 -> 5; 1 | črtkano siva
f: 1 - exp(-a*x)*(cos(b*x) + a/b*sin(b*x)) | modra
točka: pi/b; 1 + exp(-a*pi/b) | vrh | nad desno | oranžna
podnapis: Pola −σ ± jω, izbrano σ = {a} in ω = {b}
:::

V aplikaciji najprej nastavi $\sigma = 0$: nihanje se ponavlja z nespremenjeno amplitudo. Nato $\sigma$ zmanjšaj pod nič; vsak naslednji vrh je višji, sistem je nestabilen. Nazadnje podvoji $\sigma$ in $\omega$ hkrati, z $1$ in $4$ na $2$ in $8$. Višina prvega vrha se ne spremeni, saj je odvisna samo od razmerja $\sigma/\omega$, vse skupaj pa se zgodi dvakrat hitreje.

## Drugače: Uporaba v stroki

**Procesna in energetska tehnika: preizkus s stopnico.** Inženir ob zagonu toplotne postaje pogosto nima enačb, ima pa ventil in zapisovalnik. Ventil odpre za nekaj odstotkov in posname temperaturo. Iz končne spremembe dobi $K$, iz časa do $63\,\%$ pa $T$. Tako nastane model, na katerem nastavi regulator, še preden tvega nihanje temperature v pravem omrežju.

**Mehatronika in robotika: katalogi motorjev.** Proizvajalci servomotorjev navajajo hitrostno konstanto in mehansko časovno konstanto. To sta $K$ in $T$ iz te lekcije. Druga velja za prazen motor; ko dodaš breme, se vztrajnost poveča in z njo $T$.

**Elektronika in komunikacije: filter.** Upor in kondenzator na vhodu merilnega vezja imata prenosno funkcijo $\dfrac{1}{RCs + 1}$. Časovna konstanta je $RC$: velika dobro zgladi šum, a signalu doda zamudo. Lomna frekvenca je $\dfrac{1}{RC}$. Isti pol torej določa, koliko motenj odstraniš in koliko hitrosti izgubiš.

**Proizvodnja: kje je optimum.** Počasen stroj je drag, ker čaka. Zelo hiter je drag, ker zahteva močnejši pogon, in tvegan, ker je bliže meji stabilnosti. Projektanti zato pogosto izberejo $\zeta$ okoli $0{,}7$: prenihaj je približno $4{,}6\,\%$, odziv pa hitrejši kot pri $\zeta = 1$.

**Meja modela.** Prenosna funkcija opisuje linearen sistem. Pravi ojačevalnik ima največjo napetost, ventil se ne more odpreti čez $100\,\%$. Ko signal zadene to mejo, superpozicija ne velja več in odziv je navadno počasnejši, kot napove $G(s)$.

## Preveri se

? Graf kaže hitrost motorja prvega reda po vklopu stalne napetosti ob času $0$. Odčitaj časovno konstanto $T$ v sekundah.
:::risba graf
opis: Hitrost motorja v odvisnosti od časa. Krivulja se začne v 0 in se približuje vodoravni črtkani črti pri 100. Skozi točko s hitrostjo 63,2 gre pri času 0,3 sekunde, pri času 0,9 sekunde je pri 95.
x: 0 .. 1,8 | 0,3 | t [s]
y: 0 .. 120 | 20 | ω [rad/s]
višina: 240
črta: 0; 100 -> 1,8; 100 | črtkano siva
f: 100*(1-exp(-x/0,3)) | modra
točka: 0,3; 63,21 | 63,2 | desno | oranžna
točka: 0,9; 95,02 | 95,0 | pod desno | oranžna
:::
= 0,3 s | 0,02
~ 0,9 | To je čas do $95\,\%$ končne vrednosti, torej $3T$.
~ 1,2 | To je približno umiritveni čas $4T$, ne časovna konstanta.
~ 0,15 | To je polovica prave vrednosti. Poišči čas, ko krivulja doseže $63{,}2\,\%$ končne vrednosti.
> Po času $T$ doseže sistem prvega reda $63{,}2\,\%$ končne vrednosti. Ta je $100\,\mathrm{rad/s}$, vrednost $63{,}2$ pa krivulja doseže pri $0{,}3\,\mathrm{s}$.

? Študent obravnava $G(s) = \dfrac{6}{s^2 - s + 3}$ pri enotini stopnici. (1) Transformiranka vhoda je $1/s$. (2) $sY(s) = G(s)$. (3) Limita pri $s \to 0$ je $6/3 = 2$. (4) Izhod se torej ustali pri $2$. Kje je napaka?
- V koraku 1: transformiranka enotine stopnice je $1$.
~ Vrednost $1$ ima transformiranka enotinega impulza. Za stopnico je $1/s$ pravilno.
- V koraku 3: limita je $6$.
~ Pri $s = 0$ v imenovalcu ostane $3$, zato je limita res $2$.
+ V koraku 4: pola imata pozitiven realni del, zato izrek o končni vrednosti ne velja.
- Napake ni.
~ Izračunano število je pravo le, če je sistem stabilen. Tu je koeficient pri $s$ negativen.
> Vsota polov je $1$, zato imata konjugirana pola realni del $0{,}5$. Odziv niha z rastočo amplitudo in končne vrednosti nima.

? Senzorja temperature imata prenosni funkciji $G_1(s) = \dfrac{50}{s + 2}$ in $G_2(s) = \dfrac{12}{s + 6}$ (izhod v $\mathrm{mV}$, vhod v $\mathrm{K}$, čas v sekundah). Oba hkrati potopimo v isto toplo vodo. Kaj velja?
- Prvi se umiri hitreje, ker ima večji števec.
~ Števec vpliva na višino odziva. O hitrosti odloča pol, ta pa je pri prvem bliže imaginarni osi.
- Prvi v ustaljenem stanju da $50\,\mathrm{mV}$ na kelvin.
~ Statično ojačenje je $G_1(0) = 50/2 = 25$, ne kar števec. Ulomek najprej izračunaj pri $s = 0$.
+ Prvi se ustali pri višji napetosti, drugi pa se umiri trikrat hitreje.
- Oba se umirita enako hitro, ker sta oba prvega reda.
~ Red je enak, pola $-2$ in $-6$ pa ne. Časovni konstanti sta $1/2$ in $1/6$ sekunde.
> Ojačenji sta $25$ in $2\,\mathrm{mV/K}$, časovni konstanti $0{,}5\,\mathrm{s}$ in $1/6\,\mathrm{s}$; razmerje časov je $3$.

? Senzor tlaka ima prenosno funkcijo $G(s) = \dfrac{5}{0{,}01s + 1}$ (izhod v $\mathrm{mV}$, vhod v $\mathrm{bar}$, čas v sekundah). Tlak niha sinusno z amplitudo $2\,\mathrm{bar}$ in krožno frekvenco $75\,\mathrm{rad/s}$. S kolikšno amplitudo v milivoltih niha izhod, ko prehodni pojav zamre?
= 8 mV | 0,05
~ 10 | To je $K \cdot 2$, kar velja za statični element. Pri $75\,\mathrm{rad/s}$ je $|G(\mathrm{j}\omega)|$ manjši od $K$.
~ 5,7 | Seštel si $1 + \omega T$. Realni in imaginarni del se seštejeta kot pravokotni komponenti: $\sqrt{1 + \omega^2T^2}$.
~ 6,4 | Pozabil si koren: deliti moraš z $\sqrt{1 + \omega^2T^2}$, ne z $1 + \omega^2T^2$.
~ 4 | To je $|G(\mathrm{j}\omega)|$. Pomnoži ga še z amplitudo vhoda.
> $\omega T = 0{,}75$, zato je $|G(\mathrm{j}\omega)| = \dfrac{5}{\sqrt{1 + 0{,}75^2}} = \dfrac{5}{1{,}25} = 4$ (v $\mathrm{mV/bar}$). Amplituda izhoda je $4 \cdot 2 = 8\,\mathrm{mV}$.

? Tehnik na pakirnem stroju povečuje ojačenje regulatorja, da bi skrajšal cikel. Trak je sprva hitrejši, nato začne nihati, na koncu nihanje narašča, dokler se stroj ne izklopi. Kaj se je zgodilo?
- Poli motorja so se premaknili, ker se je motor segrel.
~ Motor sam se ni bistveno spremenil. Nihanje se je pojavilo zaradi spremembe v regulatorju.
+ Par polov zaprte zanke je prešel v desno polovico kompleksne ravnine.
- Statično ojačenje je postalo tako veliko, da hitrost ne pozna meje.
~ Veliko statično ojačenje pomeni visoko končno vrednost, ne pa nihanja z rastočo amplitudo.
- Časovna konstanta motorja je postala prevelika.
~ Velika časovna konstanta pomeni počasen odziv brez nihanja. Tu se je dogajalo nasprotno.
> Poli zaprte zanke rešijo $1 + GH = 0$ in so odvisni od ojačenja regulatorja. Ko par preide imaginarno os, nihanje ne zamira več, ampak narašča.

<<RACUN
vrednost: 1-exp(-1) | 0.632
vrednost: 1-exp(-2) | 0.865
vrednost: 1-exp(-3) | 0.950
vrednost: 1-exp(-4) | 0.982
vrednost: ln(50) | 3.912
enako: 1/(s*(T*s+1)) | 1/s-1/(s+1/T)
resi: 0.4*s+4=0 | s | -10
vrednost: 210000/70 | 3000
vrednost: 2800/70 | 40
vrednost: 3000*ln(20) | 8987.2
vrednost: 0.4*ln(50) | 1.565
vrednost: 0.1*ln(50) | 0.391
vrednost: 0.3*ln(50) | 1.174
vrednost: 2000*1.174*0.01 | 23.48
vrednost: 900/23.48 | 38.3
enako: s^2+40*s+2000 | (s+20)^2+1600
vrednost: 20/sqrt(2000) | 0.447
vrednost: exp(-pi*20/40) | 0.208
vrednost: pi/40 | 0.0785
vrednost: 5*(1+exp(-pi/2)) | 6.04
vrednost: 2*sqrt(2*4000) | 178.9
resi: 64-16*k=0 | k | 4
vrednost: exp(-pi) | 0.0432
enako: (s+2)*(s^2-s+3) | s^3+s^2+s+6
enako: s*(s+2)*(s+5) | s^3+7*s^2+10*s
enako: (s+7)*(s^2+10) | s^3+7*s^2+10*s+70
vrednost: 2*pi/sqrt(10) | 1.99
vrednost: (-14+sqrt(76))/6 | -0.8804
vrednost: 0.8804*1.1196*4.1196/10 | 0.406
vrednost: -7+2*0.8804 | -5.2392
odvod: 3*t*sin(3*t)/2 | t | 3*sin(3*t)/2+9*t*cos(3*t)/2
odvod: 3*sin(3*t)/2+9*t*cos(3*t)/2 | t | 9*cos(3*t)-27*t*sin(3*t)/2
vrednost: 1.3863/sqrt(pi^2+1.3863^2) | 0.404
vrednost: pi/0.05 | 62.83
vrednost: 1.3863/0.05 | 27.73
vrednost: sqrt(62.83^2+27.73^2) | 68.68
vrednost: 4/27.73 | 0.144
vrednost: 4/(2*0.404) | 4.95
vrednost: 2*4.95 | 9.9
vrednost: 2*5/sqrt(1+(75*0.01)^2) | 8
vrednost: 1/sqrt(2) | 0.707
vrednost: -10*ln(2)/ln(10) | -3.01
enako: (0.4*s+1)*(0.1*s+1)^2 | 0.004*s^3+0.09*s^2+0.6*s+1
resi: 0.09*0.6-0.004*(1+20*k)=0 | k | 0.625
vrednost: exp(-pi*0.7/sqrt(1-0.49)) | 0.046
>>

:::simboli
u | vhod sistema | | | npr. napetost v $\mathrm{V}$
y | izhod sistema | | | npr. hitrost v $\mathrm{rad/s}$
K | statično ojačenje | K = G(0) | | enota izhoda na enoto vhoda
T | časovna konstanta | T = -\frac{1}{p} | s
t | čas | | s
\tau | integracijska spremenljivka (čas) | | s
s | kompleksna spremenljivka Laplaceove transformacije | | s^{-1}
f | funkcija časa | |
F | Laplaceova transformiranka funkcije $f$ (v Primeru 3 sila) | |
Y | transformiranka izhoda | Y(s) = G(s)\,U(s) |
U | transformiranka vhoda | |
G | prenosna funkcija | G(s) = \frac{Y(s)}{U(s)} |
H | prenosna funkcija povratne veje | |
R | transformiranka želene vrednosti | |
E | transformiranka razlike med želeno in izmerjeno vrednostjo | E = R - HY |
A | amplituda sinusnega vhoda (v dokazu stabilnosti koeficient) | | | enota vhoda
\omega | krožna frekvenca sinusnega vhoda (na grafih pogonov hitrost vrtenja) | | rad/s
\varphi | fazni premik izhoda | \varphi = \arg G(\mathrm{j}\omega) | rad
z | realna ničla prenosne funkcije | | s^{-1}
a_n, a_1, a_0, a_2, a_3 | koeficienti imenovalca | |
b_m, b_1, b_0 | koeficienti števca | |
n | red sistema (v Primeru 2 število dni) | | –
m | stopnja števca (v Primeru 3 masa) | |
u_0 | velikost stopnice na vhodu | | | npr. v $\mathrm{V}$
p | pol | | s^{-1}
p_{1,2} | pola sistema drugega reda | p_{1,2} = -\sigma \pm \mathrm{j}\omega_d | s^{-1}
\omega_0 | lastna krožna frekvenca | | rad/s
\zeta | razmernik dušenja | \zeta = \frac{\sigma}{\omega_0} | –
\sigma | hitrost zamiranja nihanja | \sigma = \zeta\omega_0 | s^{-1}
\omega_d | krožna frekvenca dušenega nihanja | \omega_d = \omega_0\sqrt{1 - \zeta^2} | rad/s
t_p | čas prvega vrha | t_p = \frac{\pi}{\omega_d} | s
M_p | prenihaj | M_p = e^{-\pi\sigma/\omega_d} | –
g | original funkcije $G_1$ (odziv na impulz) | |
e | osnova naravnega logaritma | | – | približno $2{,}718$
c | konstantni del prenosne funkcije | |
\mathrm{j} | imaginarna enota | \mathrm{j}^2 = -1 | –
\vartheta | temperaturna razlika do okolice | | K
P_0 | moč grelnika | | W
C | toplotna kapaciteta vode in posode | | J/K
h | toplotni tok skozi steno na kelvin razlike | | W/K
\omega_k | zahtevana končna hitrost | \omega_k = K u_0 | rad/s
t_{2\%} | umiritveni čas za pas $2\,\%$ | t_{2\%} = T\ln 50 | s
x | odmik mize | | m
d | koeficient dušenja dušilnika | | N\,s/m
k | koeficient vzmeti | | N/m
K_r | ojačenje regulatorja | |
:::
