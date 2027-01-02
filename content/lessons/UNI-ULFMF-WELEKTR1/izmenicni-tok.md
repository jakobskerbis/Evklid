---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V hali za elektrolizo meriš temperaturo kopeli. Senzor daje majhno, počasi spremenljivo napetost, nanjo pa se zaradi omrežnih naprav v bližini naloži motnja s $50\,\mathrm{Hz}$. Med senzor in merilnik vežeš upor in kondenzator. Motnja se zmanjša na $0{,}71$ prejšnje vrednosti. Premalo, zato za prvi filter takoj priključiš še enega, popolnoma enakega.

Koliko motnje ostane? Ugibaj, preden bereš naprej.

Mikaven račun je $0{,}71 \cdot 0{,}71 = 0{,}50$. Meritev pokaže $0{,}33$. Filtra sta brezhibna, merilnik tudi. Napačno je množenje. (Prizor je izmišljen, razmerja so izračunana.) Zakaj je tako, boš izračunal v Primeru 4. Potrebuješ le Kirchhoffova zakona, Theveninov izrek in eno kompleksno število za vsak element.

## Razlaga

### Poišči vzorec

Skozi element teče tok $i(t) = i_0\cos\omega t$, $\omega = 2\pi f$. Napetost je v vseh spodnjih primerih spet kosinus z *isto* frekvenco. Spremenita se le razmerje amplitud $u_0/i_0$ in zamik.

| $f$ | $1{,}0\,\mathrm{\mu F}$ | $10\,\mathrm{mH}$ |
|---|---|---|
| $50\,\mathrm{Hz}$ | $3183\,\Omega$ | $3{,}14\,\Omega$ |
| $500\,\mathrm{Hz}$ | $318\,\Omega$ | $31{,}4\,\Omega$ |
| $5\,\mathrm{kHz}$ | $31{,}8\,\Omega$ | $314\,\Omega$ |
| napetost glede na tok | $-90^\circ$ | $+90^\circ$ |

Vrednosti so izračunane za idealna elementa. Pri kondenzatorju je stalen *produkt* razmerja in frekvence, pri tuljavi *količnik*. Zamik se s frekvenco ne spreminja. Oboje sledi iz ene same lastnosti: odvod kosinusa je kosinus, pomnožen z $\omega$ in zamaknjen za četrt periode. Iščemo zapis, v katerem sta obe spremembi eno samo množenje.

### Kompleksna amplituda

**Dogovor.** V vsej lekciji pišemo časovno odvisnost kot $\mathrm e^{+\mathrm j\omega t}$, $\mathrm j^2 = -1$. Faza $\varphi$ v $\cos(\omega t + \varphi)$ je pozitivna, če signal *prehiteva*. Amplituda je vrh nihanja, ne efektivna vrednost.

**Definicija.** Signalu $x(t) = x_0\cos(\omega t + \varphi)$ pripada **kompleksna amplituda** (kazalec) $X = x_0\,\mathrm e^{\mathrm j\varphi}$, tako da je

$$x(t) = \operatorname{Re}\left(X\,\mathrm e^{\mathrm j\omega t}\right)$$

Dolžina kazalca je amplituda, kot je faza. Odvajanje po času pomeni množenje $X$ z $\mathrm j\omega$: dolžina se pomnoži z $\omega$, kazalec se zavrti za $+90^\circ$.

**Izrek.** V linearnem vezju s stalnimi elementi naj vsi viri nihajo z isto $\omega$ in naj lastni odziv vezja (brez virov) zamre. Po dolgem času nihajo vse napetosti in tokovi z $\omega$, njihove kompleksne amplitude pa ustrezajo istim enačbam vezja, v katerih $\frac{\mathrm d}{\mathrm dt}$ nadomestimo z $\mathrm j\omega$.

**Dokaz.** Enačbe vezja so linearne z realnimi koeficienti. Zato smemo namesto z $x_0\cos(\omega t + \varphi)$ računati s kompleksnim virom $X\,\mathrm e^{\mathrm j\omega t}$: realni del rešitve je rešitev za realni del vira. Nastavek $X\,\mathrm e^{\mathrm j\omega t}$ v vsakem členu pusti skupni faktor $\mathrm e^{\mathrm j\omega t}$, ki ga krajšamo, in ostanejo algebrske enačbe. Te imajo natanko eno rešitev: če bi jih brez virov rešila neničelna amplituda, bi vezje samo nihalo kot $\mathrm e^{\mathrm j\omega t}$ in lastni odziv ne bi zamrl. Vsaka druga rešitev se razlikuje za lastni odziv, ta pa zamre. $\blacksquare$

Lastni odziv vezja RC zamre kot $\mathrm e^{-t/\tau}$. »Po dolgem času« torej pomeni po več $\tau$ iz prejšnje lekcije.

Pri *produktih* zapis odpove, ker realni del produkta ni produkt realnih delov. Povprečna moč ni realni del $UI$, temveč

$$\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$$

Zvezdica pomeni konjugirano vrednost. Izpeljava je v Nalogi 3, delovna in jalova moč pa v lekciji *Moč v izmeničnih vezjih*.

### Impedanca

**Definicija.** **Impedanca** elementa je razmerje kompleksnih amplitud napetosti in toka:

$$Z = \frac{U}{I}$$

$|Z|$ je razmerje amplitud, $\arg Z = \varphi_u - \varphi_i$ je kot, za katerega napetost prehiteva tok. Iz $u = Ri$, $i = C\dot u$ in $u = L\dot i$ dobimo

$$Z_R = R, \qquad Z_C = \frac{1}{\mathrm j\omega C} = -\frac{\mathrm j}{\omega C}, \qquad Z_L = \mathrm j\omega L$$

To je celotna tabela z začetka v treh izrazih. Kompleksne amplitude ustrezajo Kirchhoffovima zakonoma, zato veljajo vsa pravila za upore: zaporedne impedance seštejemo, pri vzporednih seštejemo obratne vrednosti, delilnik je delilnik. Tudi Theveninov izrek velja, z $U_\mathrm{Th}$ in $Z_\mathrm{Th}$ pri dani frekvenci, če ima vezje pri tej frekvenci in pri vsakem toku bremena eno samo rešitev.

*Preizkus:* $R = 100\,\Omega$ zaporedno s kondenzatorjem, ki ima pri dani $\omega$ vrednost $Z_C = -100\,\mathrm j\,\Omega$? $Z = 100 - 100\,\mathrm j$, $|Z| \approx 141\,\Omega$, napetost za tokom zaostaja $45^\circ$.

:::premisli
Na zaporedna elementa priključimo izmenično napetost z amplitudo $5\,\mathrm V$. Na prvem izmerimo amplitudo $3\,\mathrm V$, na drugem $4\,\mathrm V$. Kaj lahko poveš o njiju? Ali bi bila lahko oba kondenzatorja?
---
Kazalca imata dolžini $3$ in $4$, vsota $5$, zato oklepata pravi kot. Primer sta upor in kondenzator ali upor in tuljava. Dva idealna kondenzatorja imata napetosti v fazi in amplitudi bi dali $7\,\mathrm V$. Meritev pove samo to, da je med kazalcema kot $90^\circ$, ne pa, kaj je v škatlah.
:::

### Filter je delilnik z impedancami

**Definicija.** **Prenosna funkcija** vezja je razmerje kompleksnih amplitud izhoda in vhoda, $H(\omega) = U_2/U_1$. $|H|$ pove, kolikšen del amplitude pride skozi, $\arg H$, za koliko izhod prehiteva vhod; negativen kot pomeni zaostanek.

Upor in kondenzator zaporedno, $\tau = RC$. Na kondenzatorju dobimo **nizkoprepustni**, na uporu **visokoprepustni** filter:

$$H_n = \frac{Z_C}{R + Z_C} = \frac{1}{1 + \mathrm j\omega\tau}$$

$$H_v = \frac{R}{R + Z_C} = \frac{\mathrm j\omega\tau}{1 + \mathrm j\omega\tau}$$

$$|H_n| = \frac{1}{\sqrt{1 + \omega^2\tau^2}}, \qquad \arg H_n = -\arctan\omega\tau$$

**Definicija.** **Mejna frekvenca** filtra prvega reda je tista, pri kateri je $|H| = 1/\sqrt 2$ največje vrednosti:

$$\omega_m = \frac{1}{\tau}, \qquad f_m = \frac{1}{2\pi\tau}$$

:::risba graf
opis: Absolutna vrednost prenosne funkcije v odvisnosti od omega tau, vodoravna os je logaritemska od 0,01 do 100. Nizkoprepustni filter, polna črta, je pri nizkih frekvencah 1 in pade proti 0. Visokoprepustni, črtkano, je njegovo zrcalo. Sekata se pri omega tau enako 1 in vrednosti 0,71.
x: -2 .. 2 | 1 | ωτ
y: 0 .. 1,1 | 0,2 | razmerje amplitud
oznake: ne
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakay: 0 | 0
oznakay: 0,5 | 0,5
oznakay: 1 | 1
f: 1/sqrt(1 + 10^(2*x)) | modra debelo
f: 10^x/sqrt(1 + 10^(2*x)) | oranžna črtkano
točka: 0; 0,707 | 0,71 | desno
podnapis: Polno nizkoprepustni, črtkano visokoprepustni filter
:::

Prehod je položen. Desetkrat nad mejno frekvenco nizkoprepustni filter prepusti še desetino amplitude, daleč nad njo $|H| \approx \frac{1}{\omega\tau}$. Pogosto pišemo decibele, $20\log_{10}|H|$; faktor $\frac{1}{\sqrt 2}$ je približno $-3\,\mathrm{dB}$. Kako iz tega nastane Bodejev diagram, pove lekcija *Frekvenčni odziv*.

Ista časovna konstanta torej določa odziv na preklop *in* mejno frekvenco. Filter, ki povpreči hitre motnje, je zato tudi počasen: močnejše glajenje pri dani frekvenci plačamo z daljšim čakanjem.

### Kdaj smemo filtre množiti

Priključimo na izhod filtra breme $Z_b$. Po Theveninu je filter vir $H_nU_1$ z notranjo impedanco $Z_\mathrm{Th}$, ki je vzporedna vezava $R$ in $Z_C$. Zato je

$$H = H_n\,\frac{Z_b}{Z_\mathrm{Th} + Z_b}, \qquad Z_\mathrm{Th} = \frac{R}{1 + \mathrm j\omega\tau}$$

Množiti prenosni funkciji $H_1H_2$ smemo (približno) le, če je vhodna impedanca druge stopnje mnogo večja od izhodne impedance prve. V uganki sta enakega reda velikosti. Pogosti rešitvi sta druga stopnja z mnogo večjim $R$ in manjšim $C$ ali vmesni ojačevalnik z veliko vhodno impedanco.

Vrnimo se k uganki. Posamezen filter prepusti $0{,}71$ amplitude. V skici najprej dela prvi, nato mu priključimo drugega. Pred vsakim poskusom napovej izid:

- Filtra sta enaka, na izhodu ostane $0{,}33$. Kolikšna je tedaj amplituda *med* filtroma?
- Drugi stopnji $k$-krat povečamo $R$ in $k$-krat zmanjšamo $C$, zato je njena impedanca $k$-krat večja. Kolikšen mora biti $k$, da izhod zaokroženo doseže $0{,}50$?
- Med enaka filtra vstavimo ojačevalnik z ojačenjem $1$. Koliko ostane na izhodu?

:::skica dva-filtra/filtra
opis: Interaktivna skica. Dva filtra RC zapored pri omega RC enako 1; graf kaže osem period vhoda, napetosti med filtroma in izhoda. Prvi filter sam prepusti 0,71 amplitude. Ko mu priključimo enakega, napetost med njima pade na 0,47, na izhodu ostane 0,33 in ne 0,50. Učenec veča impedanco druge stopnje: pri desetkratni je izhod 0,48, pri petdesetkratni se zaokroži na 0,50. Z idealnim vmesnim ojačevalnikom je izhod 0,50.
:::

### Resonanca: ozek filter

Vežimo zaporedno $L$, $C$ in $R$, izhod naj bo na uporu. Tuljavina $\mathrm j\omega L$ in kondenzatorjeva $-\frac{\mathrm j}{\omega C}$ imata nasprotna predznaka in se pri eni frekvenci izničita:

$$\omega_0 = \frac{1}{\sqrt{LC}}$$

Z oznako $Q = \frac{\omega_0L}{R}$ (**kvaliteta**) je

$$H = \frac{R}{R + \mathrm j\left(\omega L - \frac{1}{\omega C}\right)} = \frac{1}{1 + \mathrm jQ\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)}$$

:::risba graf
opis: Absolutna vrednost prenosne funkcije zaporednega kroga v odvisnosti od razmerja frekvence in resonančne frekvence, pri kvaliteti {q}. Vrh z vrednostjo 1 je pri razmerju 1. Vodoravna črta je pri 0,71; krivulja je nad njo v pasu širine približno {1/q:.2}.
x: 0,5 .. 1,5 | 0,25 | ω/ω₀
y: 0 .. 1,1 | 0,2 | razmerje amplitud
drsnik: q | 2 .. 50 | 2 | 10 | kvaliteta Q
črta: 0,5; 0,707 -> 1,5; 0,707 | siva črtkano
f: 1/sqrt(1 + q^2*(x - 1/x)^2) | modra debelo
podnapis: Kvaliteta Q = {q}, relativna širina 1/Q = {1/q:.2}
:::

Med frekvencama, kjer je $|H| = \frac{1}{\sqrt 2}$, je pas širine

$$\Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$$

Dokaz in napetosti na elementih (pri resonanci $Q$-krat vhodna) so v lekciji *Resonanca*. Fizika zanima še nekaj: kako se isti krog obnaša, ko vir izklopimo. Enačba $L\ddot q + R\dot q + \frac{q}{C} = 0$ za naboj $q$ ima pri $Q > \frac{1}{2}$ rešitve, ki nihajo in pojemajo kot $\mathrm e^{-Rt/(2L)}$. Energija je sorazmerna s kvadratom amplitude. Če gledamo njeno povprečje čez nihaj, zato pri velikem $Q$ pojema kot $\mathrm e^{-t/\tau_E}$ s časom

$$\tau_E = \frac{L}{R}, \qquad \Delta\omega\,\tau_E = 1$$

Pazi, kateri čas je to: *amplituda* pojema kot $\mathrm e^{-t/(2\tau_E)}$, torej z dvakrat daljšim časom $2L/R$. Zanjo je produkt s širino $2$, ne $1$.

Ozka črta pomeni dolgo zvonjenje. Tako lahko $Q$ izmeriš dvakrat: iz širine krivulje ali iz pojemanja po izklopu. Enako zvezo med širino in življenjskim časom srečaš pri naravni širini spektralnih črt.

:::premisli
Zelo ozek resonančni filter je uglašen na frekvenco signala. Signal vklopimo. Zakaj amplitude na izhodu ne smeš odčitati takoj? Je kriva slaba izdelava filtra?
---
Ozek pas $\Delta\omega$ pomeni velik $Q$ in zato dolgo pojemanje, $\tau_E = 1/\Delta\omega$. Tudi ob vklopu se nihanje šele vzpostavlja, amplituda s časom $2\tau_E$. Dokler ne mine več takih časov, izhod ne kaže ustaljene vrednosti. To ni pomanjkljivost elementov, saj velja za vsak tak krog.
:::

## Rešeni primeri

Podatki v primerih so izmišljeni, a mogoči.

### Primer 1 (lažji): odstrani enosmerni del

Senzor tresljajev na črpalki daje stalnih $12\,\mathrm V$, na katere je naložen signal z amplitudo $20\,\mathrm{mV}$ in frekvenco $5{,}0\,\mathrm{Hz}$. Prek kondenzatorja $1{,}0\,\mathrm{\mu F}$ ga vežemo na vhod z upornostjo $10\,\mathrm{k\Omega}$. Kolikšna sta amplituda in faza na vhodu? Kaj pa pri vhodni upornosti $1{,}0\,\mathrm{M\Omega}$?

**Podatki:** $C = 1{,}0\,\mathrm{\mu F}$, $R = 10\,\mathrm{k\Omega}$ ali $1{,}0\,\mathrm{M\Omega}$, $f = 5{,}0\,\mathrm{Hz}$, $u_1 = 20\,\mathrm{mV}$
**Iščemo:** amplitudo $u_2$ in fazo

:::formula
$H_v = \dfrac{\mathrm j\omega\tau}{1 + \mathrm j\omega\tau}$, $\quad |H_v| = \dfrac{\omega\tau}{\sqrt{1 + \omega^2\tau^2}}$, $\quad \arg H_v = 90^\circ - \arctan\omega\tau$
:::

**Rešitev:**

1. Izhod je na uporu, to je visokoprepustni filter. Stalni del ima $\omega = 0$ in ne pride skozi.
2. $\omega\tau = 2\pi \cdot 5{,}0 \cdot 0{,}010 \approx 0{,}314$.
3. $|H_v| = \dfrac{0{,}314}{\sqrt{1 + 0{,}314^2}} \approx 0{,}300$, zato je amplituda $20 \cdot 0{,}300 = 6{,}0$ (v $\mathrm{mV}$).
4. Faza je $90^\circ - 17{,}4^\circ \approx 72{,}6^\circ$: izhod prehiteva.
5. Pri $1{,}0\,\mathrm{M\Omega}$ je $\omega\tau \approx 31{,}4$ in $|H_v| \approx 0{,}9995$.
6. Odgovor: $6{,}0\,\mathrm{mV}$, izhod prehiteva za $73^\circ$; pri večji vhodni upornosti signal ostane skoraj nespremenjen. Isti kondenzator je z enim merilnikom primeren, z drugim ne.

### Primer 2: motnja 50 Hz in cena glajenja

Filter z $R = 10\,\mathrm{k\Omega}$ naj amplitudo motnje $50\,\mathrm{Hz}$ zmanjša na stotino. (a) Določi $C$. (b) Kako dolgo po skoku temperature počakaš, da odčitek odstopa manj kot $1\,\%$ skoka? Senzor naj bo sam mnogo hitrejši. (c) Merilnik ima vhodno upornost $100\,\mathrm{k\Omega}$. Kaj se spremeni pri stalnem signalu in kaj pri $50\,\mathrm{Hz}$?

**Podatki:** $R = 10\,\mathrm{k\Omega}$, $f = 50\,\mathrm{Hz}$, $|H_n| = 0{,}010$, $R_b = 100\,\mathrm{k\Omega}$
**Iščemo:** $C$, čas čakanja, $|H|$ z bremenom

:::formula
$|H_n| = \dfrac{1}{\sqrt{1 + \omega^2\tau^2}}$, $\quad$ z bremenom $\tau_b = \dfrac{RR_b}{R + R_b}\,C$
:::

**Rešitev:**

1. (a) $\omega\tau = \sqrt{100^2 - 1} \approx 100$, zato $\tau = \dfrac{100}{2\pi \cdot 50} \approx 0{,}318$ (v $\mathrm s$) in $C = \dfrac{0{,}318}{10^4} \approx 3{,}2 \cdot 10^{-5}$ (v $\mathrm F$).
2. (b) $t = \tau\ln 100 = 0{,}318 \cdot 4{,}605 \approx 1{,}47$ (v $\mathrm s$).
3. (c) Pri stalnem signalu je kondenzator prekinitev in ostane delilnik: $\dfrac{100}{110} \approx 0{,}909$.
4. Pri $50\,\mathrm{Hz}$ je $H = \dfrac{1}{1 + \frac{R}{R_b} + \mathrm j\omega RC}$, torej $|H| = \dfrac{1}{\sqrt{1{,}1^2 + 100^2}} \approx 0{,}0100$.
5. Odgovor: $32\,\mathrm{\mu F}$ in približno $1{,}5\,\mathrm s$. Merilnik zmanjša temperaturni signal za $9\,\%$, motnje pa skoraj ne spremeni, ker pri $50\,\mathrm{Hz}$ tok že tako teče skozi kondenzator. Razmerje signala in motnje se torej poslabša.

### Primer 3 (izpitna raven): kaj je v tuljavi

Induktivni senzor lege je tuljava. Zaporedno z njo vežemo znani upor $R_0 = 100\,\Omega$ in vir z amplitudo $5{,}00\,\mathrm V$ pri $1000\,\mathrm{Hz}$. Na $R_0$ je amplituda $2{,}00\,\mathrm V$ in napetost zaostaja za virom $53{,}13^\circ$. (a) Določi upornost $R_L$ in induktivnost $L$ tuljave. (b) Kolikšen zaporedni kondenzator postavi resonanco pri $1000\,\mathrm{Hz}$? (c) Kolikšni sta pri njej amplitudi toka in napetosti na kondenzatorju? (d) Kako široka je resonanca? (e) Aluminijast del pred senzorjem zmanjša $L$ za $2\,\%$ ($R_L$ naj se ne spremeni). Kaj se zgodi s fazo toka pri $1000\,\mathrm{Hz}$?

**Podatki:** $R_0 = 100\,\Omega$, vir $5{,}00\,\mathrm V$, na uporu $2{,}00\,\mathrm V$, zaostanek $53{,}13^\circ$, $f = 1000\,\mathrm{Hz}$
**Iščemo:** $R_L$, $L$, $C$, tok in napetost pri resonanci, $\Delta f$, spremembo faze

:::formula
$Z = \dfrac{U}{I} = R_0 + R_L + \mathrm j\omega L$, $\quad \omega_0 = \dfrac{1}{\sqrt{LC}}$, $\quad \Delta f = \dfrac{R}{2\pi L}$, kjer je $R = R_0 + R_L$
:::

**Rešitev:**

1. (a) Amplituda toka je $\dfrac{2{,}00}{100} = 0{,}0200$ (v $\mathrm A$), zato $|Z| = \dfrac{5{,}00}{0{,}0200} = 250$ (v $\Omega$). Tok zaostaja, torej napetost vira prehiteva tok: $\arg Z = +53{,}13^\circ$.
2. $\operatorname{Re}Z = 250 \cdot 0{,}600 = 150$ in $\operatorname{Im}Z = 250 \cdot 0{,}800 = 200$ (v $\Omega$). Zato je $R_L = 150 - 100 = 50$ (v $\Omega$) in $L = \dfrac{200}{2\pi \cdot 1000} \approx 0{,}0318$ (v $\mathrm H$).
3. (b) Kondenzator mora izničiti $+200\,\mathrm j\,\Omega$: $C = \dfrac{1}{2\pi \cdot 1000 \cdot 200} \approx 7{,}96 \cdot 10^{-7}$ (v $\mathrm F$).
4. (c) Ostane $150\,\Omega$: tok $\dfrac{5{,}00}{150} \approx 0{,}0333$ (v $\mathrm A$), na kondenzatorju $0{,}0333 \cdot 200 \approx 6{,}67$ (v $\mathrm V$), več kot na viru.
5. (d) $Q = \dfrac{200}{150} \approx 1{,}33$ in $\Delta f = \dfrac{1000}{1{,}33} \approx 750$ (v $\mathrm{Hz}$).
6. (e) Tuljavina pade na $196\,\Omega$, zato je $Z = 150 - 4\,\mathrm j$ (v $\Omega$). Tok prehiteva za $\arctan\dfrac{4}{150} \approx 1{,}5^\circ$, prej je bil v fazi z virom.
7. Odgovor: $50\,\Omega$ in $31{,}8\,\mathrm{mH}$; $0{,}80\,\mathrm{\mu F}$; $33\,\mathrm{mA}$ in $6{,}7\,\mathrm V$; $750\,\mathrm{Hz}$; faza se premakne z $0^\circ$ na $+1{,}5^\circ$. Amplituda toka se pri tem spremeni le za $0{,}04\,\%$. Ob resonanci je faza mnogo občutljivejša od amplitude.

### Primer 4 – zdaj ti: uganka z začetka

Dva enaka filtra RC sta vezana drug za drugim, brez ojačevalnika vmes. Pri frekvenci motnje je $\omega RC = 1$. Izmerjeno razmerje $0{,}33$ že poznaš. Zdaj ga izračunaj.

**Podatki:** $\omega RC = 1$, torej $Z_C = -\mathrm jR$ v obeh stopnjah
**Iščemo:** $|H|$ obeh stopenj skupaj

:::formula
$H = \dfrac{Z_p}{R + Z_p} \cdot \dfrac{Z_C}{R + Z_C}$, kjer je $Z_p$ vzporedna vezava prvega kondenzatorja in vhoda druge stopnje
:::

**Rešitev:**

1. Vhod druge stopnje je $R + Z_C = R(1 - \mathrm j)$. Prvi kondenzator $-\mathrm jR$ je vzporeden z njim:
   $$Z_p = R\,\frac{-\mathrm j(1 - \mathrm j)}{1 - 2\mathrm j} = R\,\frac{1 - 3\mathrm j}{5}$$
2. Napetost na prvem kondenzatorju glede na vhod: $\dfrac{1 - 3\mathrm j}{6 - 3\mathrm j} = \dfrac{1 - \mathrm j}{3}$. Njena velikost je $0{,}47$ in ne $0{,}71$: druga stopnja je prvo obremenila.
3. Naprej sam: pomnoži z drugo stopnjo.

:::premisli
Prva od dveh enakih stopenj RC pri $\omega RC = 1$ prepusti $\frac{1 - \mathrm j}{3}$ vhodne amplitude, ko je druga priključena. Kolikšen del pride do izhoda druge in s kakšno fazo? Koliko bi bilo z vmesnim ojačevalnikom, ki prve stopnje ne obremeni in ima ojačenje $1$?
---
Druga stopnja prispeva $\frac{1}{1 + \mathrm j} = \frac{1 - \mathrm j}{2}$. Skupaj je $\frac{(1 - \mathrm j)^2}{6} = -\frac{\mathrm j}{3}$: tretjina amplitude, zaostanek $90^\circ$. Z ojačevalnikom bi bilo $\left(\frac{1 - \mathrm j}{2}\right)^2 = -\frac{\mathrm j}{2}$, torej polovica z istim zaostankom.
:::

## Pogoste napake

- **Seštevanje amplitud.** $|U_1 + U_2|$ ni $|U_1| + |U_2|$, razen če sta napetosti v fazi. Seštej kompleksne amplitude, absolutno vrednost vzemi na koncu.
- **Množenje prenosnih funkcij priključenih stopenj.** Velja le, če druga prve ne obremeni.
- **»Filter prepusti vse do mejne frekvence, nad njo nič.«** Pri mejni frekvenci je amplituda že $0{,}71$, desetkrat višje pa še $0{,}10$.
- **Predznak faze.** Pri $\mathrm e^{+\mathrm j\omega t}$ je $Z_C = -\frac{\mathrm j}{\omega C}$. V knjigi z $\mathrm e^{-\mathrm i\omega t}$ je predznak nasproten. Dogovorov ne mešaj.
- **Kazalci za moč ali za različne frekvence.** Produkta amplitud ne smeš jemati kot moč, kazalcev z različnima $\omega$ pa ne sešteti v enega.

## Povzetek

- $x(t) = \operatorname{Re}(X\mathrm e^{\mathrm j\omega t})$; odvod po času je množenje z $\mathrm j\omega$. Pozitivna faza pomeni prehitevanje.
- **Impedance:** $R$, $\mathrm j\omega L$, $\frac{1}{\mathrm j\omega C}$. Zanje veljajo Kirchhoff, delilnik in Thevenin.
- **Filter RC:** mejna frekvenca

$$\omega_m = \frac{1}{RC}$$

- **Obremenitev:** stopnje množimo le pri veliki vhodni impedanci naslednje.
- **Zaporedna resonanca:**

$$\omega_0 = \frac{1}{\sqrt{LC}}, \qquad \Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$$

- Ozek pas pomeni dolg odziv: $\Delta\omega\,\tau_E = 1$.

## Za izpit

Znati moraš povedati:

- definicijo kompleksne amplitude z dogovorom o predznaku in izrek o zamenjavi odvoda z $\mathrm j\omega$, s pogoji;
- impedance treh elementov z izpeljavo;
- prenosni funkciji obeh filtrov RC, mejno frekvenco in obnašanje daleč od nje;
- vpliv bremena na filter;
- $H$ zaporednega kroga, pomen $Q$ in zvezo med širino in pojemanjem.

### Naloga 1

Debelino plasti med naparevanjem spremlja nihajoča kremenova ploščica. V nalogi jo blizu resonance opišemo z modelom: zaporedni krog $L = 40\,\mathrm{mH}$, $C = 25\,\mathrm{fF}$, $R = 20\,\Omega$ in njemu vzporedna kapacitivnost elektrod $C_0 = 5{,}0\,\mathrm{pF}$. (a) Izračunaj $\omega_0$, $f_0$, $Q$ in širino $\Delta f$ zaporednega kroga. (b) Kako dolgo pojema energija nihanja? (c) Pri kateri frekvenci nad $f_0$ se izničita tuljavina in *skupni* vpliv obeh kondenzatorjev (vzporedna resonanca)? $R$ zanemari. (d) Vzemimo, da plast ploščico enakomerno prekriva, se z njo giblje kot togo telo in je mnogo lažja od nje. V modelu tedaj deluje, kot da bi se ploščica malo zdebelila: $f_0$ se relativno zmanjša za toliko, za kolikor se relativno poveča masa na ploskev, ki je na začetku $88\,\mathrm{mg/cm^2}$. Kolikšna masa plasti zniža frekvenco za $500\,\mathrm{Hz}$? Kako debela je plast z gostoto $10\,\mathrm{g/cm^3}$? (Vsi podatki so izmišljeni.)

**Rešitev:**

1. (a) $LC = 0{,}040 \cdot 25 \cdot 10^{-15} = 1{,}0 \cdot 10^{-15}$ (v $\mathrm{s^2}$), zato $\omega_0 \approx 3{,}162 \cdot 10^7$ (v $\mathrm{s^{-1}}$) in $f_0 \approx 5{,}033\,\mathrm{MHz}$.
2. $Q = \dfrac{3{,}162 \cdot 10^7 \cdot 0{,}040}{20} \approx 6{,}3 \cdot 10^4$, $\Delta f = \dfrac{R}{2\pi L} = \dfrac{20}{2\pi \cdot 0{,}040} \approx 79{,}6$ (v $\mathrm{Hz}$).
3. (b) $\tau_E = \dfrac{0{,}040}{20} = 2{,}0 \cdot 10^{-3}$ (v $\mathrm s$), torej $6{,}3 \cdot 10^4$ radianov nihanja.
4. (c) Po zanki $L$, $C$, $C_0$ sta kondenzatorja zaporedna: $\frac{1}{C'} = \frac{1}{C} + \frac{1}{C_0}$. Zato je
   $$f_p = f_0\sqrt{1 + \frac{C}{C_0}} \approx f_0\left(1 + \frac{0{,}025}{2 \cdot 5{,}0}\right)$$
   Razlika je $5{,}033 \cdot 10^6 \cdot 0{,}0025 \approx 1{,}26 \cdot 10^4$ (v $\mathrm{Hz}$).
5. (d) Relativna sprememba je $\dfrac{500}{5{,}033 \cdot 10^6} \approx 9{,}93 \cdot 10^{-5}$. Masa plasti: $88 \cdot 9{,}93 \cdot 10^{-5} \approx 8{,}7 \cdot 10^{-3}$ (v $\mathrm{mg/cm^2}$).
6. Debelina: $\dfrac{8{,}7 \cdot 10^{-6}}{10} = 8{,}7 \cdot 10^{-7}$ (v $\mathrm{cm}$), to je $8{,}7\,\mathrm{nm}$.
7. Odgovor: $5{,}033\,\mathrm{MHz}$, $Q \approx 63\,000$, $80\,\mathrm{Hz}$; $2{,}0\,\mathrm{ms}$; $12{,}6\,\mathrm{kHz}$ nad $f_0$; $8{,}7\,\mathrm{\mu g/cm^2}$ oziroma $8{,}7\,\mathrm{nm}$. Premik $500\,\mathrm{Hz}$ je šest širin resonance, zato ga zlahka vidimo.

### Naloga 2

Zaporedno vežemo upor $R$ in kondenzator $C$, za njima pa vzporedno vezavo enakih $R$ in $C$, na kateri je izhod. (a) Izpelji $H(\omega)$. (b) Pri kateri frekvenci je $|H|$ največja, kolikšna je in kakšna je tedaj faza? (c) Določi mejni frekvenci, pri katerih $|H|$ pade na $\frac{1}{\sqrt 2}$ največje, in $Q$, če ga definiramo kot $\omega_0/\Delta\omega$. (d) Izračunaj vse za $R = 10\,\mathrm{k\Omega}$, $C = 3{,}3\,\mathrm{nF}$.

**Rešitev:**

1. (a) Naj bo $y = \omega RC$. Zaporedni del je $Z_1 = R\left(1 + \frac{1}{\mathrm jy}\right)$, vzporedni $Z_2 = \frac{R}{1 + \mathrm jy}$.
2. $H = \frac{Z_2}{Z_1 + Z_2} = \frac{1}{1 + Z_1/Z_2}$ in $\frac{Z_1}{Z_2} = \left(1 + \frac{1}{\mathrm jy}\right)(1 + \mathrm jy) = 2 + \mathrm j\left(y - \frac{1}{y}\right)$. Torej
   $$H = \frac{1}{3 + \mathrm j\left(y - \frac{1}{y}\right)}$$
3. (b) Imenovalec ima najmanjšo velikost, ko je imaginarni del nič: $y = 1$, $\omega_0 = \frac{1}{RC}$. Tam je $H = \frac{1}{3}$, faza je $0$.
4. (c) Pogoj je $\left|y - \frac{1}{y}\right| = 3$. Pozitivni rešitvi enačb $y^2 \pm 3y - 1 = 0$ sta
   $$y_{1,2} = \frac{\sqrt{13} \mp 3}{2} \approx 0{,}303;\ 3{,}303$$
   Razlika je $3$, zato je $\Delta\omega = \frac{3}{RC}$ in $Q = \frac{1}{3}$.
5. (d) $f_0 = \dfrac{1}{2\pi \cdot 10^4 \cdot 3{,}3 \cdot 10^{-9}} \approx 4823$ (v $\mathrm{Hz}$); mejni frekvenci $4823 \cdot 0{,}303 \approx 1{,}46 \cdot 10^3$ in $4823 \cdot 3{,}303 \approx 1{,}59 \cdot 10^4$ (v $\mathrm{Hz}$).
6. Odgovor: pasovni filter brez tuljave z vrhom $\frac{1}{3}$ pri $4{,}8\,\mathrm{kHz}$, od $1{,}5$ do $15{,}9\,\mathrm{kHz}$. Pas je zelo širok; ozkega dobimo na primer s tuljavo, mehanskim nihalnikom ali ojačevalnikom.

### Naloga 3

a) Izpelji impedanco kondenzatorja in povej, pri katerem dogovoru velja. b) Izpelji $\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$ in pokaži, da je za kondenzator nič. c) Utemelji, ali drži: »Če pri dani frekvenci nadomestimo celotno vezje z eno impedanco $Z = 50 + 50\,\mathrm j\,\Omega$, je to upor $50\,\Omega$ zaporedno s tuljavo.«

**Rešitev:**

1. a) $i = C\dot u$. Z $u = \operatorname{Re}(U\mathrm e^{\mathrm j\omega t})$ je $i = \operatorname{Re}(\mathrm j\omega CU\mathrm e^{\mathrm j\omega t})$, torej $I = \mathrm j\omega CU$ in $Z_C = \frac{1}{\mathrm j\omega C}$. Velja pri $\mathrm e^{+\mathrm j\omega t}$; pri $\mathrm e^{-\mathrm i\omega t}$ je $Z_C = \frac{\mathrm i}{\omega C}$.
2. b) Zapišimo $u = \frac{1}{2}(U\mathrm e^{\mathrm j\omega t} + U^*\mathrm e^{-\mathrm j\omega t})$ in enako $i$. V produktu $ui$ sta člena z $\mathrm e^{\pm2\mathrm j\omega t}$, katerih povprečje čez periodo je nič, in stalni člen $\frac{1}{4}(UI^* + U^*I) = \frac{1}{2}\operatorname{Re}(UI^*)$.
3. Pri kondenzatorju je $UI^* = U\,(\mathrm j\omega CU)^* = -\mathrm j\omega C|U|^2$, čisto imaginarno število, zato $\bar P = 0$.
4. c) Ne drži nujno. $Z$ pove le razmerje pri *tej* frekvenci. Isto vrednost ima vzporedna vezava upora $100\,\Omega$ in tuljave z $\omega L = 100\,\Omega$: $\frac{100 \cdot 100\,\mathrm j}{100 + 100\,\mathrm j} = 50 + 50\,\mathrm j$. Vezji ločimo z meritvijo pri drugi frekvenci: pri $\omega \to 0$ prvo gre proti $50\,\Omega$, drugo proti $0$.

## Drugače: Korak za korakom s številkami

Filter z $R = 1{,}0\,\mathrm{k\Omega}$ in $C = 100\,\mathrm{nF}$, vhod $10\cos\omega t$ v voltih, $\omega = 2{,}0 \cdot 10^4\,\mathrm{s^{-1}}$.

1. Impedanca kondenzatorja: $\dfrac{1}{\omega C} = \dfrac{1}{2{,}0 \cdot 10^4 \cdot 10^{-7}} = 500$, torej $Z_C = -500\,\mathrm j\,\Omega$.
2. Skupna impedanca: $Z = 1000 - 500\,\mathrm j$ (v $\Omega$).
3. Tok: $I = \dfrac{10}{1000 - 500\,\mathrm j}$. Ulomek razširimo s $1000 + 500\,\mathrm j$, imenovalec je $1000^2 + 500^2 = 1\,250\,000$. Dobimo $I = 8 + 4\,\mathrm j$ (v $\mathrm{mA}$).
4. Napetost na uporu: $U_R = 8 + 4\,\mathrm j$ (v $\mathrm V$).
5. Napetost na kondenzatorju: $-500\,\mathrm j \cdot (8 + 4\,\mathrm j)\,\mathrm{mA}$, torej $U_C = 2 - 4\,\mathrm j$ (v $\mathrm V$).
6. Preizkus: $U_R + U_C = 10$. Kirchhoff velja.
7. Amplitudi: $|U_R| = \sqrt{80} \approx 8{,}94$ in $|U_C| = \sqrt{20} \approx 4{,}47$ (v $\mathrm V$). Vsota amplitud je $13{,}4\,\mathrm V$ in ne $10\,\mathrm V$; kvadrata se seštejeta v $100$, ker sta kazalca pravokotna.
8. Nazaj v čas: $u_C(t) = 4{,}47\cos(\omega t - 63{,}4^\circ)$ v voltih, saj je $\arctan\frac{4}{2} \approx 63{,}4^\circ$.

:::risba skica
opis: Kazalci v kompleksni ravnini, enota volt. Vhodna napetost je vodoravna, od 0 do 10. Napetost na uporu gre od 0 do točke 8 + 4j. Od tam gre napetost na kondenzatorju, 2 − 4j, do konca vhodne napetosti. Kot pri točki 8 + 4j je pravi.
območje: -0,5; -1,4 .. 13; 4,8
puščica: 0; 0 -> 10; 0 | U_1 = 10 | pod | debelo zelena
puščica: 0; 0 -> 8; 4 | U_R = 8 + 4j | nad levo | debelo modra
puščica: 8; 4 -> 10; 0 | U_C = 2 − 4j | desno | debelo oranžna
pravikot: 8; 4 | 0; 0 | 10; 0
podnapis: Kazalca na uporu in kondenzatorju sta pravokotna.
:::

## Drugače: Bolj natančno

**Drugi dogovor.** Fizikalne knjige pogosto pišejo $\mathrm e^{-\mathrm i\omega t}$, ker se tako ravni val zapiše kot $\mathrm e^{\mathrm i(kx - \omega t)}$. Prevod je preprost: povsod zamenjaj $\mathrm j$ z $-\mathrm i$. Izmerljive količine, torej amplitude in časovni zamiki, so enake.

**Splošen signal.** Periodičen signal razstavimo na sinuse, vsakega pomnožimo s $H$ pri njegovi frekvenci in rezultate seštejemo v času. To smemo zaradi linearnosti. Filter obliko signala navadno spremeni, sinusa pa ne: v tem je posebnost sinusa.

**Preklop in frekvenca.** Odziv na vir $U\mathrm e^{\mathrm j\omega t}$ dobimo tudi iz integrala prejšnje lekcije. Spremenljivka $s = t - t'$ meri, koliko nazaj gledamo:

$$\int_0^\infty\mathrm e^{-\mathrm j\omega s}\,\mathrm e^{-s/\tau}\,\frac{\mathrm ds}{\tau} = \frac{1}{1 + \mathrm j\omega\tau}$$

Prenosna funkcija je torej Fourierova transformiranka spomina vezja. Vezje, ki na vhod odgovori šele *po* njem, ima zato povezana $|H|$ in $\arg H$; poljubno ju ne moremo izbrati.

**Blizu ostre resonance.** Za $|\omega - \omega_0| \ll \omega_0$ je $\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega} \approx \frac{2(\omega - \omega_0)}{\omega_0}$ in

$$|H|^2 \approx \frac{1}{1 + \left(\frac{2(\omega - \omega_0)}{\Delta\omega}\right)^2}$$

To je Lorentzova krivulja, ista kot za naravno širino spektralne črte. Faza gre skoznjo skoraj premo: $\arg H \approx -\frac{2(\omega - \omega_0)}{\Delta\omega}$. Pri kremenovi ploščici iz Naloge 1 premik $1\,\mathrm{Hz}$ spremeni fazo za $1{,}4^\circ$, amplitudo pa za manj kot promil.

## Drugače: Uporaba v stroki

**Jedrska magnetna resonanca.** Vzorec je v tuljavi, ki je del uglašenega kroga LC. Dva nastavljiva kondenzatorja določita resonančno frekvenco in poskrbita, da je impedanca kroga $50\,\Omega$, enaka kot pri priključenih napravah. Tako gre skoraj vsa moč vira v krog in visokofrekvenčno polje v tuljavi je močno.

**Merjenje šuma.** Pri merjenju toplotnega šuma upora signal potuje skozi ojačevalnik in pasovni filter, na primer od $1$ do $50\,\mathrm{kHz}$. Kapacitivnost kabla $C$ z uporom $R$ že sama deluje kot nizkoprepustni filter: kvadrat šumne napetosti pri frekvenci $f$ zmanjša za faktor $1 + (2\pi fRC)^2$. To je $1/|H_n|^2$ iz te lekcije.

**Iskanje kovin.** V nekaterih detektorjih kovin je tuljava del nihajnega kroga. Kovina v bližini lahko spremeni njeno induktivnost in s tem resonančno frekvenco, kot v Primeru 3.

## Preveri se

? Katera trditev o idealnem kondenzatorju v ustaljenem izmeničnem toku drži?
- Napetost prehiteva tok za $90^\circ$.
~ Tako je pri tuljavi. Kondenzator se mora najprej polniti, da napetost naraste.
+ Pri dvakrat višji frekvenci in isti amplitudi napetosti je amplituda toka dvakrat večja.
- Ker prevaja izmenični tok, se v njem povprečno sprošča toplota.
~ Napetost in tok sta zamaknjena za 90°, povprečna moč je nič.
- Njegova impedanca je $\frac{1}{\omega C}$ in jo prištejemo upornosti.
~ To je le velikost. Impedanca je −j/(ωC); z R se sešteje kot kompleksno število.
> $I = \mathrm j\omega CU$, zato je amplituda toka sorazmerna z $\omega$, tok pa prehiteva napetost.

? Z grafa pasovnega filtra (izmišljeni podatki) odčitaj kvaliteto $Q$. Črtkana črta je pri $\frac{1}{\sqrt 2}$ največje vrednosti.
:::risba graf
opis: Absolutna vrednost prenosne funkcije pasovnega filtra v odvisnosti od frekvence v kilohercih. Vrh z vrednostjo 1 je pri 10 kHz. Vodoravno črtkano črto pri 0,71 krivulja seka pri približno 9 in 11 kHz.
x: 6 .. 14 | 1 | f [kHz]
y: 0 .. 1,1 | 0,2 | razmerje amplitud
črta: 6; 0,707 -> 14; 0,707 | siva črtkano
f: 1/sqrt(1 + 25*(x/10 - 10/x)^2) | modra debelo
:::
= 5 | 4,5 do 5,5
~ 10 | Morda si vzel le polovico širine, od vrha do ene mejne frekvence. Šteje cel pas.
~ 0,2 | To je obratna vrednost, relativna širina.
~ 2 | To je širina v kilohercih. Z njo deli resonančno frekvenco.
> Pas je širok približno $11 - 9 = 2$ (v $\mathrm{kHz}$), zato $Q = \frac{f_0}{\Delta f} = \frac{10}{2} = 5$.

? Študent računa tok skozi $R = 300\,\Omega$ in $C$ zaporedno. Pri dani frekvenci je $\frac{1}{\omega C} = 400\,\Omega$, amplituda vira je $10\,\mathrm V$. Kje je napaka?
- Zapiše $Z_C = -400\,\mathrm j\,\Omega$.
~ Pri dogovoru e na +jωt je to prav.
- Zapiše $Z = 300 - 400\,\mathrm j\,\Omega$, ker sta elementa zaporedna.
~ Prav: zaporedne impedance se seštejejo kot kompleksna števila.
+ Zapiše $|Z| = 300 + 400 = 700\,\Omega$.
- Amplitudo toka izračuna kot amplitudo napetosti, deljeno z $|Z|$.
~ Ta korak je prav, če je |Z| pravilna.
> $|Z| = \sqrt{300^2 + 400^2} = 500\,\Omega$, amplituda toka je $20\,\mathrm{mA}$. Absolutna vrednost vsote ni vsota absolutnih vrednosti.

? Dva zaporedna kroga imata isto resonančno frekvenco, $Q_A = 20$ in $Q_B = 200$. Kako se razlikujeta?
- B ima širši pas in po izklopu hitreje utihne.
~ Obratno: večja kvaliteta pomeni manjše izgube na nihaj, zato ožji pas in daljše nihanje.
- B ima ožji pas in po izklopu hitreje utihne.
~ Prvi del je prav. A ozek pas in kratek čas ne gresta skupaj, produkt je stalen.
+ B ima desetkrat ožji pas in po izklopu niha desetkrat dlje.
- Pas je enak, razlikujeta se le v višini vrha.
~ Širina je ω₀/Q, zato ni enaka.
> $\Delta\omega = \omega_0/Q$ in $\tau_E = Q/\omega_0$, njun produkt je $1$.

? Tehtnica v tovarni ima signal, ki se spreminja počasneje kot $1\,\mathrm{Hz}$, na njem pa motnjo $50\,\mathrm{Hz}$. Izbereš filter RC z mejno frekvenco $5{,}0\,\mathrm{Hz}$. Kolikšen del amplitude motnje ostane? Vpiši kot decimalno število.
= 0,0995 | 0,002
~ 0,995 | To je delež pri visokoprepustnem filtru. Motnjo želiš zadušiti, izhod je na kondenzatorju.
~ 0,71 | Toliko ostane pri mejni frekvenci, 5 Hz, ne pri 50 Hz.
~ 0,02 | Razmerje 1 Hz proti 50 Hz ni pomembno. Vzemi razmerje motnje in mejne frekvence.
> $\omega\tau = \frac{f}{f_m} = 10$, zato $|H_n| = \frac{1}{\sqrt{1 + 100}} \approx 0{,}0995$. Signal pri $1\,\mathrm{Hz}$ ohrani $0{,}98$ amplitude.

:::simboli
u, u_1, u_2 | trenutna napetost; v Primeru 1 amplituda | | V
i | trenutni tok | | A
u_0, i_0 | amplituda napetosti, toka | |
U, U_1, U_2, U_R, U_C | kompleksna amplituda napetosti | | V
I | kompleksna amplituda toka | | A
x | poljuben signal | x(t) = \operatorname{Re}(X\,\mathrm e^{\mathrm j\omega t}) |
X | kompleksna amplituda signala | X = x_0\,\mathrm e^{\mathrm j\varphi} |
x_0 | amplituda signala | |
\varphi, \varphi_u, \varphi_i | faza | | rad | pozitivna pomeni prehitevanje
j | imaginarna enota | \mathrm j^2 = -1 | –
t, t' | čas | | s
\omega | krožna frekvenca | \omega = 2\pi f | s^{-1}
f | frekvenca | | Hz
f_m, \omega_m | mejna frekvenca | \omega_m = \frac{1}{\tau} |
\omega_0, f_0 | resonančna frekvenca | \omega_0 = \frac{1}{\sqrt{LC}} |
f_p | frekvenca vzporedne resonance | f_p = f_0\sqrt{1 + \frac{C}{C_0}} | Hz
\Delta\omega, \Delta f | širina pasu | \Delta\omega = \frac{\omega_0}{Q} |
\bar P | povprečna moč | \bar P = \frac{1}{2}\operatorname{Re}(UI^*) | W
Z | impedanca | Z = \frac{U}{I} | \Omega
Z_R, Z_C, Z_L | impedanca upora, kondenzatorja, tuljave | | \Omega
Z_b, Z_\mathrm{Th} | impedanca bremena, Theveninova impedanca | | \Omega
Z_1, Z_2 | impedanca zaporednega in vzporednega dela (Naloga 2) | | \Omega
Z_p | vzporedna vezava prvega kondenzatorja in druge stopnje | | \Omega
R, R_0, R_L, R_b | upornost: upora, znanega upora, tuljave, bremena | | \Omega
C, C_0, C' | kapacitivnost: kondenzatorja, elektrod, zaporedne vezave obeh | | F
q | naboj na kondenzatorju | | A\,s
L | induktivnost | | H
\tau, \tau_b | časovna konstanta, brez bremena in z njim | \tau = RC | s
\tau_E | čas pojemanja energije | \tau_E = \frac{L}{R} | s
H | prenosna funkcija | H = \frac{U_2}{U_1} | –
H_1, H_2 | prenosni funkciji prve in druge stopnje | | –
H_n, H_v | prenosna funkcija nizko- in visokoprepustnega filtra | | –
Q | kvaliteta | Q = \frac{\omega_0L}{R} | –
y, y_{1,2} | krožna frekvenca v enotah $1/(RC)$ | y = \omega RC | –
s | čas od delovanja vhoda do opazovanja | s = t - t' | s
e | osnova naravnih logaritmov | | –
d | znak za diferencial | |
\pi | razmerje obsega in premera kroga | | –
:::

<<RACUN
vrednost: 1/(2*pi*50*10^(-6)) | 3183.1
vrednost: 2*pi*50*0.01 | 3.1416
vrednost: 0.31416/sqrt(1+0.31416^2) | 0.2997
vrednost: 90-atan(0.31416)*180/pi | 72.56
vrednost: 31.416/sqrt(1+31.416^2) | 0.9995
vrednost: 100/(2*pi*50) | 0.3183
vrednost: 0.3183*ln(100) | 1.466
vrednost: 1/sqrt(1.1^2+100^2) | 0.0099994
vrednost: 200/(2*pi*1000) | 0.03183
vrednost: 1/(2*pi*1000*200)*10^6 | 0.7958
vrednost: 5/150*200 | 6.667
vrednost: 1000*150/200 | 750
vrednost: atan(4/150)*180/pi | 1.5275
vrednost: 150/sqrt(150^2+4^2) | 0.99964
vrednost: sqrt((1/3)^2+(1/3)^2) | 0.4714
vrednost: 1/(2*pi*sqrt(0.04*25*10^(-15)))/10^6 | 5.0329
vrednost: 1/sqrt(10^(-15))*0.04/20 | 63245.6
vrednost: 20/(2*pi*0.04) | 79.577
vrednost: 5.0329*10^6*0.0025 | 12582
vrednost: 500/(5.0329*10^6)*88 | 0.008742
vrednost: 1/(2*pi*10^4*3.3*10^(-9)) | 4822.9
resi: y^2-3*y-1=0 | y | (3+sqrt(13))/2, (3-sqrt(13))/2
vrednost: 4822.9*(sqrt(13)-3)/2 | 1460.3
vrednost: 4822.9*(sqrt(13)+3)/2 | 15929
vrednost: sqrt(8^2+4^2) | 8.944
vrednost: sqrt(2^2+4^2) | 4.472
vrednost: atan(2)*180/pi | 63.435
vrednost: atan(2/79.577)*180/pi | 1.44
vrednost: 1/sqrt(1+10^2) | 0.0995
vrednost: 1/sqrt(1+0.2^2) | 0.9806
vrednost: sqrt(300^2+400^2) | 500
>>
