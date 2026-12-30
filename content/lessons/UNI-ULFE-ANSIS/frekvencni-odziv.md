---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Razsmernik sončne elektrarne ima na izhodu filter iz tuljave in kondenzatorja. Ta naj prepusti omrežnih $50\,\mathrm{Hz}$ in zaduši motnje stikal. Pri enosmerni napetosti je izhod enak vhodu, statično ojačenje je torej $1$. Kaj pa pride ven, če na vhod priključimo sinusno napetost z amplitudo $1{,}00\,\mathrm{V}$? Vrednosti v tabeli niso izmerjene, izračunane so za filter in breme iz Primera 2:

| Frekvenca | Izhod | Faza |
|---|---|---|
| $50\,\mathrm{Hz}$ | $1{,}00\,\mathrm{V}$ | $-0{,}7^\circ$ |
| $250\,\mathrm{Hz}$ | $1{,}05\,\mathrm{V}$ | $-3{,}8^\circ$ |
| $1150\,\mathrm{Hz}$ | $3{,}42\,\mathrm{V}$ | $-98{,}7^\circ$ |
| $20\,\mathrm{kHz}$ | $0{,}0032\,\mathrm{V}$ | $-179{,}1^\circ$ |

Motnje pri $20\,\mathrm{kHz}$ filter res zmanjša več kot tristokrat. Pri $1150\,\mathrm{Hz}$ pa naredi nekaj, česar iz statičnega ojačenja ne moreš napovedati: napetost *poveča* za več kot trikrat. To je ravno $23$-kratnik omrežne frekvence, tak višji harmonik pa v omrežje oddajajo na primer trifazni šestpulzni usmerniki.

Eno samo število sistema torej ne opiše. Potrebujemo sliko, ki za vsako frekvenco pove, koliko sistem ojači in koliko zakasni. Iz iste slike boš prebral tudi, ali bo regulacijska zanka stabilna.

## Razlaga

### Kaj se zgodi s sinusom

Začnimo s preprostejšim filtrom: upor $R = 1{,}6\,\mathrm{k\Omega}$ in kondenzator $C = 1{,}0\,\mathrm{\mu F}$, izhod je napetost na kondenzatorju. Njegova časovna konstanta je $T = RC = 1{,}6\,\mathrm{ms}$, prenosna funkcija $G(s) = 1/(Ts + 1)$. Na vhodu je spet sinus z amplitudo $1\,\mathrm{V}$.

| Frekvenca | Amplituda (V) | Faza |
|---|---|---|
| $10\,\mathrm{Hz}$ | $0{,}995$ | $-5{,}7^\circ$ |
| $100\,\mathrm{Hz}$ | $0{,}705$ | $-45{,}2^\circ$ |
| $1\,\mathrm{kHz}$ | $0{,}0990$ | $-84{,}3^\circ$ |
| $10\,\mathrm{kHz}$ | $0{,}00995$ | $-89{,}4^\circ$ |

Tudi te vrednosti so izračunane, vsaka vrstica za svojo frekvenco in za čas, ko prehodni pojav že mine. Trije vzorci so opazni. Izhod je v vseh vrsticah sinus z *isto* frekvenco kot vhod. Pri nizkih frekvencah filter skoraj ne spremeni ničesar. Pri visokih desetkrat večja frekvenca pomeni desetkrat manjšo amplitudo. Meja med obema območjema je pri približno $100\,\mathrm{Hz}$.

Od kod ta števila? Vstavimo v prenosno funkcijo $s = \mathrm{j}\omega$, kjer je $\omega = 2\pi f$ krožna frekvenca vhoda. Za $f = 100\,\mathrm{Hz}$ je $\omega T \approx 1{,}005$. Kompleksno število $1/(1 + 1{,}005\,\mathrm{j})$ ima absolutno vrednost $0{,}705$ in argument $-45{,}2^\circ$. To je natanko druga vrstica tabele.

**Izrek (o frekvenčnem odzivu).** Naj bo $G$ pravilna racionalna prenosna funkcija z realnimi koeficienti in naj imajo **vsi njeni poli negativen realni del**. Na vhod damo $u(t) = U\cos\omega t$ za $t \ge 0$. Ko prehodni pojav izzveni, je izhod

$$y(t) = |G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi),$$

kjer je $\varphi = \arg G(\mathrm{j}\omega)$.

**Dokaz.** Vzemimo najprej kompleksni vhod $Ue^{\mathrm{j}\omega t}$ s transformiranko $U/(s - \mathrm{j}\omega)$. Izhod razcepimo na parcialne ulomke:

$$G(s)\,\frac{U}{s - \mathrm{j}\omega} = \frac{G(\mathrm{j}\omega)\,U}{s - \mathrm{j}\omega} + Y_p(s).$$

Koeficient pri prvem ulomku dobimo z množenjem s $s - \mathrm{j}\omega$ in vstavljanjem $s = \mathrm{j}\omega$; to smemo, ker $\mathrm{j}\omega$ ni pol $G$. Ostanek $Y_p$ ima samo pole funkcije $G$. V času so to členi $t^ke^{pt}$ z $\operatorname{Re} p < 0$, ki zamrejo. Ostane $G(\mathrm{j}\omega)Ue^{\mathrm{j}\omega t}$. Koeficienti $G$ so realni, zato realnemu delu vhoda pripada realni del izhoda, ta pa je $|G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi)$. ∎

**Definicija.** Funkcija $\omega \mapsto G(\mathrm{j}\omega)$ je **frekvenčni odziv** sistema. Njena absolutna vrednost je **amplitudni**, argument pa **fazni** odziv. Negativna faza pomeni, da izhod zaostaja; zaostanku $\varphi$ v radianih ustreza časovni zamik $|\varphi|/\omega$.

:::premisli
Sistem s prenosno funkcijo $G(s) = \dfrac{1}{s - 1}$ ima $|G(\mathrm{j}\omega)| = \dfrac{1}{\sqrt{1 + \omega^2}}$, enako kot stabilen $\dfrac{1}{s + 1}$. Ali bi z meritvijo s sinusnim vhodom dobil isti amplitudni graf?
---
Ne. Pol $s = 1$ v odzivu praviloma pusti člen z $e^{t}$, ki raste in sinus kmalu preglasi. $G(\mathrm{j}\omega)$ lahko izračunaš, ustaljenega sinusa pa ne izmeriš. Izrek o frekvenčnem odzivu velja le, če imajo vsi poli negativen realni del; ta pogoj ni formalnost. Nestabilne naprave zato merijo v stabilni zaprti zanki.
:::

### Bodejev diagram: množenje postane seštevanje

Amplitude segajo čez več velikostnih redov, zato jih zapišemo logaritemsko. **Decibel** je

$$|G|_{\mathrm{dB}} = 20\log_{10}|G|.$$

Faktor $10$ je $20\,\mathrm{dB}$, faktor $2$ približno $6\,\mathrm{dB}$, faktor $1/\sqrt{2}$ približno $-3\,\mathrm{dB}$. Če ima $G$ enoto, število velja glede na izbrano enoto.

**Definicija.** **Bodejev diagram** sestavljata dva grafa z logaritemsko osjo $\omega$: amplitudni odziv v decibelih in fazni odziv v stopinjah. Desetkratna sprememba frekvence je **dekada**.

Za $G = 1/(1 + \mathrm{j}\omega T)$ je

$$|G|_{\mathrm{dB}} = -10\log_{10}\left(1 + \omega^2T^2\right).$$

Vzorec iz tabele zdaj postane račun. Pri $\omega T \ll 1$ dobimo $0\,\mathrm{dB}$. Pri $\omega T \gg 1$ dobimo $-20\log_{10}\omega T$, premico z naklonom $-20\,\mathrm{dB}$ na dekado. To sta **asimptoti**, ki se sekata pri **lomni frekvenci** $\omega = 1/T$. Tam je tudi napaka asimptot največja, $3\,\mathrm{dB}$. Faza $-\arctan\omega T$ gre od $0^\circ$ prek $-45^\circ$ proti $-90^\circ$.

:::risba graf
opis: Amplitudni del Bodejevega diagrama sistema prvega reda. Asimptota je vodoravna pri 0 dB do lomne frekvence, nato pada za 20 dB na dekado. Prava krivulja je pri lomni frekvenci 3 dB pod stičiščem asimptot, drugod se jima hitro približa.
x: -2 .. 2 | 1 | ωT
y: -45 .. 10 | 10 | dB
višina: 210
oznake: ne
oznakay: -40 | −40
oznakay: -30 | −30
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -2; 0 -> 0; 0 -> 2; -40 | siva črtkano
f: -10*log(1 + 10^(2*x)) | modra debelo
točka: 0; -3,01 | −3 dB | levo pod
napis: 1,5; -34 | −20 dB/dek. | levo
podnapis: Prvi red: krivulja in asimptoti
:::

:::risba graf
opis: Fazni del Bodejevega diagrama sistema prvega reda. Faza je pri nizkih frekvencah blizu 0 stopinj, pri lomni frekvenci −45 stopinj, pri visokih se približa −90 stopinjam.
x: -2 .. 2 | 1 | ωT
y: -100 .. 10 | 45 | faza [°]
višina: 170
oznake: ne
oznakay: 0 | 0
oznakay: -45 | −45
oznakay: -90 | −90
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -2; -90 -> 2; -90 | siva črtkano
f: -180/pi*atan(10^x) | oranžna debelo
točka: 0; -45 | −45° | nad desno
podnapis: Prvi red: faza
:::

Prava moč diagrama je v sestavljanju. Pri produktu $G = G_1G_2$ se absolutni vrednosti množita, argumenta pa seštejeta. V Bodejevem diagramu se zato *oba* grafa seštejeta. Dovolj je poznati nekaj gradnikov ($K > 0$, $T > 0$):

| Gradnik | Naklon (dB/dek.) | Faza |
|---|---|---|
| $K$ | $0$ | $0^\circ$ |
| $\frac{1}{s}$ | $-20$ | $-90^\circ$ |
| $\frac{1}{Ts + 1}$ | $0 \to -20$ | $0^\circ \to -90^\circ$ |
| $Ts + 1$ | $0 \to +20$ | $0^\circ \to 90^\circ$ |

**Postopek.** (1) Vse faktorje zapiši v obliki $Ts + 1$, da je ojačenje $K$ ločeno. (2) Uredi lomne frekvence $1/T$. (3) Nariši začetno asimptoto: $K$ ali, če je v imenovalcu $s$, premico $K/\omega$. (4) Pri vsakem polu naklon zmanjšaj za $20\,\mathrm{dB}$ na dekado, pri vsaki ničli povečaj. (5) Faze seštej računsko.

**Definicija.** **Pasovna širina** $\omega_b$ sistema, ki prepušča nizke frekvence ($G(0) \neq 0$), je najmanjša krožna frekvenca, pri kateri amplitudni odziv pade na $|G(0)|/\sqrt{2}$, torej za približno $3\,\mathrm{dB}$.

Pri prvem redu je $\omega_b = 1/T$. Hiter sistem ima torej veliko pasovno širino. Čas vzpona od $10\,\%$ do $90\,\%$ končne vrednosti je tam $T\ln 9 \approx 2{,}2/\omega_b$.

### Resonanca

Filter razsmernika je drugega reda, zapišemo ga z lastno frekvenco $\omega_0$ in razmernikom dušenja $\zeta$:

$$G(s) = \frac{\omega_0^2}{s^2 + 2\zeta\omega_0s + \omega_0^2}$$

Z oznako $x = \omega/\omega_0$ je

$$|G(\mathrm{j}\omega)| = \frac{1}{\sqrt{(1 - x^2)^2 + 4\zeta^2x^2}}.$$

**Izpeljava vrha.** Izraz pod korenom je kvadratna funkcija spremenljivke $x^2$, z najmanjšo vrednostjo pri $x^2 = 1 - 2\zeta^2$. Ta je pri pozitivni frekvenci samo, če je $\zeta < 1/\sqrt{2}$. Tedaj ima amplitudni odziv **resonančni vrh** pri $\omega_r = \omega_0\sqrt{1 - 2\zeta^2}$ z višino

$$M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}.$$

Pri $\zeta \ge 1/\sqrt{2}$ amplituda s frekvenco le pada. Visoko nad $\omega_0$ je naklon $-40\,\mathrm{dB}$ na dekado, faza pa gre od $0^\circ$ prek $-90^\circ$ (natanko pri $\omega_0$) proti $-180^\circ$.

:::risba graf
opis: Amplitudni odziv sistema drugega reda v odvisnosti od razmerja frekvenc na logaritemski osi pri razmerniku dušenja {z}. Pri majhnem dušenju ima krivulja blizu lastne frekvence visok vrh, nato pada za 40 dB na dekado. V aplikaciji se razmernik dušenja spreminja z drsnikom.
x: -1 .. 1 | 1 | ω/ω₀
y: -45 .. 25 | 10 | dB
višina: 250
oznake: ne
oznakay: -40 | −40
oznakay: -30 | −30
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
drsnik: z | 0,06 .. 1 | 0,02 | 0,14 | razmernik dušenja ζ
črta: -1; 0 -> 0; 0 -> 1; -40 | siva črtkano
f: -10*log((1 - 10^(2*x))^2 + 4*z^2*10^(2*x)) | modra debelo
podnapis: Drugi red pri ζ = {z}
:::

V aplikaciji povečuj $\zeta$, dokler vrh ne izgine. Asimptoti sta ves čas isti, zato blizu lastne frekvence nista dober približek, če je dušenje majhno.

### Nyquistov diagram: ena krivulja namesto dveh grafov

**Definicija.** **Nyquistov diagram** je krivulja, ki jo v kompleksni ravnini opiše točka $G(\mathrm{j}\omega)$, ko gre $\omega$ od $0$ do $\infty$. Razdalja od izhodišča je amplitudni odziv, kot od pozitivne realne osi pa faza. Popolno krivuljo dobimo, če dodamo še negativne $\omega$; ta del je zrcalna slika čez realno os.

**Trditev.** Nyquistova krivulja za $G = \dfrac{K}{Ts + 1}$, $K > 0$, je polkrog s središčem $K/2$ in polmerom $K/2$ v spodnji polravnini.

**Dokaz.** Izračunamo razdaljo do točke $K/2$:

$$G - \frac{K}{2} = \frac{K}{2} \cdot \frac{1 - \mathrm{j}\omega T}{1 + \mathrm{j}\omega T}.$$

Števec in imenovalec drugega ulomka sta konjugirana, zato je njegova absolutna vrednost $1$. Vse točke so od $K/2$ oddaljene za $K/2$. Imaginarni del $G$ je za $\omega > 0$ negativen. Začetek je pri $K$, konec v izhodišču. ∎

Frekvence na krivulji ni videti, zato jo pri pomembnih točkah pripišemo.

### Ali bo zaprta zanka stabilna?

Največjo korist prinese diagram **odprte zanke** $L(s)$, to je produkta vseh prenosnih funkcij v krogu negativne povratne zveze. Zaprta zanka ima pole tam, kjer je $1 + L(s) = 0$.

Vzemimo frekvenco, pri kateri $L$ zakasni za $180^\circ$. Tam se signal vrne obrnjen, odštevanje v povratni zvezi pa ga še enkrat obrne: vrne se v isti fazi. Če je pri tem $|L| = 1$, nihanje vzdržuje samo sebe. V Nyquistovem diagramu je to točka $-1$.

**Izrek (Nyquistov kriterij, stabilna odprta zanka).** Naj gre $L(\mathrm{j}\omega) \to 0$ pri $\omega \to \infty$, naj $L$ nima polov z $\operatorname{Re}s \ge 0$ in naj se pri zapisu $L$ noben nestabilen pol ne okrajša. Zaprta zanka je stabilna natanko tedaj, ko popolna Nyquistova krivulja $L(\mathrm{j}\omega)$, $-\infty < \omega < \infty$, točke $-1$ ne obkroži in ne gre skoznjo.

Kriterij velja tudi za $L$ s poli v izhodišču, če pot po imaginarni osi pol obide po majhnem polkrogu na desni, in za $L$ s faktorjem mrtvega časa $e^{-s\tau}$. Skica dokaza je v razdelku »Bolj natančno«.

:::risba graf
opis: Nyquistova diagrama odprte zanke z integratorjem in dvema časovnima konstantama. Krivulja za K = 15 seka negativno realno os pri −0,25, desno od točke −1. Krivulja za K = 75 jo seka pri −1,25, levo od točke −1.
x: -3 .. 0,8 | 1 | Re
y: -1,8 .. 0,6 | 1 | Im
enako: da
črta: -1,305; -1,682 -> -1,244; -1,461 -> -1,185; -1,272 -> -1,127; -1,111 -> -1,070; -0,972 -> -0,963; -0,747 -> -0,865; -0,577 -> -0,777; -0,446 -> -0,698; -0,345 -> -0,627; -0,266 -> -0,564; -0,204 -> -0,459; -0,117 -> -0,376; -0,061 -> -0,310; -0,026 -> -0,250; 0 -> -0,183; 0,021 -> -0,132; 0,029 -> -0,085; 0,031 -> -0,047; 0,026 -> -0,020; 0,017 -> -0,004; 0,006 -> 0; 0 | modra debelo
črta: -2,972; -1,166 -> -2,819; -1,020 -> -2,541; -0,776 -> -2,293; -0,583 -> -2,074; -0,429 -> -1,879; -0,306 -> -1,706; -0,208 -> -1,552; -0,129 -> -1,414; -0,066 -> -1,250; 0 -> -1,082; 0,057 -> -0,913; 0,103 -> -0,775; 0,131 -> -0,613; 0,152 -> -0,456; 0,157 -> -0,323; 0,148 -> -0,195; 0,122 -> -0,100; 0,086 -> -0,039; 0,048 -> -0,009; 0,018 -> 0; 0 | rdeča črtkano
točka: -1; 0 | −1 | pod | debelo
napis: -0,85; -1,5 | K = 15 | sredina
napis: -2,4; -0,3 | K = 75 | sredina
podnapis: L(s) = K / (s (0,1s + 1)(0,02s + 1))
:::

Ne zanima nas samo, ali je zanka stabilna, ampak tudi, kako daleč je od roba.

**Definicija.** **Prehodna frekvenca** $\omega_c$ je tista, pri kateri je $|L(\mathrm{j}\omega_c)| = 1$. **Fazna rezerva** je $\varphi_m = 180^\circ + \arg L(\mathrm{j}\omega_c)$. Naj bo pri $\omega_\pi$ faza enaka $-180^\circ$. **Amplitudna rezerva** je

$$g_m = \frac{1}{|L(\mathrm{j}\omega_\pi)|}.$$

Če za $L$ veljajo pogoji kriterija (dovoljen je en pol v izhodišču), je ojačenje pozitivno, amplituda in faza pa s frekvenco zvezno padata in prehodna frekvenca obstaja, je zaprta zanka stabilna natanko tedaj, ko je $\varphi_m > 0$. Tedaj $g_m$ pove, kolikokrat lahko povečaš ojačenje do meje. Fazna rezerva v radianih, deljena z $\omega_c$, je največja dodatna zakasnitev, ki jo zanka še prenese.

:::premisli
V regulacijski zanki zamenjaš senzor z enako občutljivim, ki isti signal pošlje z zakasnitvijo. Statično ojačenje je nespremenjeno. Zakaj lahko zanka vseeno zaniha?
---
Zakasnitev $\tau$ amplitude ne spremeni, fazi pa odšteje $\omega\tau$. Prehodna frekvenca $\omega_c$, pri kateri je amplituda odprte zanke $L$ enaka $1$, zato ostane ista, fazna rezerva se zmanjša za $\omega_c\tau$. Ko pade na nič, je $L(\mathrm{j}\omega_c) = -1$ in zanka niha. Pri enaki fazni rezervi velja: čim višja je $\omega_c$, tem manj zakasnitve zanka prenese.
:::

Poskusi na skici. V njej je zanka z zgornje slike, ki krmili nagib lopatice vetrnice (računa jo Primer 3), senzorju pa lahko dodaš zakasnitev. Najprej napovej: katera krivulja Bodejevega diagrama se bo premaknila in pri kolikšni zakasnitvi bo zanka s $K = 15$ postala nestabilna? Fazno rezervo in prehodno frekvenco prebereš pod skico, zakasnitev do meje pa izračunaj sam. Nato zakasnitev vrni na nič, povečuj ojačenje do meje in primerjaj, kako se obakrat spremeni Nyquistova krivulja.

:::skica rezerve-zanke/lopatica
opis: Interaktivna skica. Učenec spreminja ojačenje K od 3 do 75 in zakasnitev senzorja od 0 do 80 ms; Bodejev in Nyquistov diagram odprte zanke ter odziv zaprte zanke na skok se spreminjajo hkrati. Na začetku je K = 15 brez zakasnitve: amplitudna rezerva je 4, fazna 32,7 stopinje. Pri K = 60 gre krivulja skozi točko −1 in nihanje ne zamre. Pri K = 15 zanka prenese približno 55,6 ms zakasnitve, pri 56 ms nihanje že raste.
:::

## Rešeni primeri

### Primer 1 (lažji): filter pred merilnikom napetosti

Merilnik omrežne napetosti ima pred pretvornikom RC-filter z $R = 1{,}0\,\mathrm{k\Omega}$ in $C = 0{,}33\,\mathrm{\mu F}$. Na vhodu je koristni signal z amplitudo $3{,}00\,\mathrm{V}$ pri $50\,\mathrm{Hz}$ in motnja z amplitudo $0{,}20\,\mathrm{V}$ pri $10\,\mathrm{kHz}$. Določi amplitudi na izhodu ter časovni zamik koristnega signala. Pretvornik filtra ne obremenjuje.

**Podatki:** $R = 1{,}0\,\mathrm{k\Omega}$; $C = 0{,}33\,\mathrm{\mu F}$; $3{,}00\,\mathrm{V}$ pri $f_1 = 50\,\mathrm{Hz}$; $0{,}20\,\mathrm{V}$ pri $f_2 = 10\,\mathrm{kHz}$
**Iščemo:** amplitudi $Y_1$ in $Y_2$, zamik $\Delta t$

:::formula
$|G| = \dfrac{1}{\sqrt{1 + (\omega T)^2}}$, $\quad \varphi = -\arctan\omega T$, $\quad T = RC$
:::

**Rešitev:**

1. Časovna konstanta je $T = 1{,}0 \cdot 10^3 \cdot 0{,}33 \cdot 10^{-6} = 3{,}3 \cdot 10^{-4}$ (v sekundah). Sistem je linearen, zato vsako frekvenco obravnavamo posebej.
2. Pri $50\,\mathrm{Hz}$ je $\omega T = 2\pi \cdot 50 \cdot 3{,}3 \cdot 10^{-4} \approx 0{,}1037$ in $|G| = 1/\sqrt{1 + 0{,}1037^2} \approx 0{,}9947$. Izhod: $Y_1 = 3{,}00 \cdot 0{,}9947 \approx 2{,}98$ (v voltih).
3. Pri $10\,\mathrm{kHz}$ je $\omega T \approx 20{,}73$ in $|G| = 1/\sqrt{1 + 20{,}73^2} \approx 0{,}0482$, to je približno $-26\,\mathrm{dB}$. Izhod: $Y_2 = 0{,}20 \cdot 0{,}0482 = 0{,}00964$ (v voltih).
4. Faza pri $50\,\mathrm{Hz}$ je $-\arctan 0{,}1037 \approx -0{,}1033$ (v radianih), kar je $-5{,}9^\circ$. Zamik je $\Delta t = 0{,}1033/(2\pi \cdot 50) \approx 3{,}29 \cdot 10^{-4}$ (v sekundah).
5. Odgovor: koristni signal ostane $2{,}98\,\mathrm{V}$, motnja pade na $9{,}6\,\mathrm{mV}$. Cena je zaostanek $0{,}33\,\mathrm{ms}$. Pri merjenju delovne moči ga je treba upoštevati, ker je odvisna od faze med napetostjo in tokom.

### Primer 2: izhodni filter razsmernika

Filter iz uvoda ima $L = 2{,}0\,\mathrm{mH}$ in $C = 10\,\mathrm{\mu F}$, vzporedno s kondenzatorjem je breme $R = 50\,\Omega$. Prenosna funkcija od napetosti razsmernika do napetosti bremena je $G(s) = \dfrac{1}{LCs^2 + \frac{L}{R}s + 1}$. (a) Določi $\omega_0$, $\zeta$ ter frekvenco in višino resonančnega vrha. (b) Koliko filter oslabi motnjo pri $20\,\mathrm{kHz}$? (c) Pri katerih bremenih vrha ni?

**Podatki:** $L = 2{,}0\,\mathrm{mH}$, $C = 10\,\mathrm{\mu F}$, $R = 50\,\Omega$, $f = 20\,\mathrm{kHz}$
**Iščemo:** $\omega_0$, $\zeta$, $f_r$, $M_r$, $|G|$ pri $20\,\mathrm{kHz}$, pogoj za $R$

:::formula
$\omega_0 = \dfrac{1}{\sqrt{LC}}$, $\quad \zeta = \dfrac{1}{2R}\sqrt{\dfrac{L}{C}}$, $\quad \omega_r = \omega_0\sqrt{1 - 2\zeta^2}$, $\quad M_r = \dfrac{1}{2\zeta\sqrt{1 - \zeta^2}}$
:::

**Rešitev:**

1. (a) $LC = 2{,}0 \cdot 10^{-8}\,\mathrm{s^2}$, zato je $\omega_0 \approx 7071\,\mathrm{s^{-1}}$ oziroma $1125\,\mathrm{Hz}$.
2. Iz primerjave členov pri $s$ sledi $2\zeta/\omega_0 = L/R$. Ker je $\sqrt{L/C} = \sqrt{200} \approx 14{,}14$ (v ohmih), je $\zeta = 14{,}14/100 \approx 0{,}141$ in $\zeta^2 = 0{,}02$.
3. Vrh je pri $\omega_r = 7071\sqrt{1 - 0{,}04} \approx 6928\,\mathrm{s^{-1}}$, torej pri $f_r \approx 1103\,\mathrm{Hz}$.
4. Višina: $M_r = \dfrac{1}{2\sqrt{0{,}02 \cdot 0{,}98}} \approx 3{,}57$ oziroma $20\log_{10}3{,}57 \approx 11{,}1\,\mathrm{dB}$. Vrednost $3{,}42$ pri $1150\,\mathrm{Hz}$ iz uvoda je na desnem boku tega vrha.
5. (b) Pri $20\,\mathrm{kHz}$ je $x = 125\,664/7071 \approx 17{,}77$. Dušenje je tam zanemarljivo: $|G| \approx 1/(17{,}77^2 - 1) \approx 0{,}00318$, to je $-50\,\mathrm{dB}$.
6. (c) Vrha ni, če je $\zeta \ge 1/\sqrt{2}$. To pomeni $R \le \dfrac{1}{\sqrt{2}}\sqrt{\dfrac{L}{C}} = 10\,\Omega$.
7. Odgovor: filter ima resonanco pri $1{,}10\,\mathrm{kHz}$ z ojačenjem $3{,}6$, motnjo stikal oslabi za $50\,\mathrm{dB}$. Močno breme ($R \le 10\,\Omega$) resonanco zaduši, pri majhnem bremenu pa jo je treba dušiti drugače, na primer z zaporedno vezavo upora in kondenzatorja vzporedno s filtrskim kondenzatorjem ali z regulacijo.

### Primer 3 (izpitna raven): nagib lopatice vetrnice

Zanka za nastavljanje kota lopatice ima odprto prenosno funkcijo $L(s) = \dfrac{K}{s(0{,}1s + 1)(0{,}02s + 1)}$ (čas v sekundah) in enotsko negativno povratno zvezo. (a) Skiciraj asimptote amplitudnega diagrama pri $K = 15$. (b) Določi amplitudno in fazno rezervo ter presodi stabilnost. (c) Izračunaj $K$, pri katerem je fazna rezerva $45^\circ$.

**Podatki:** $T_1 = 0{,}1\,\mathrm{s}$, $T_2 = 0{,}02\,\mathrm{s}$, pol v $0$, $K = 15\,\mathrm{s^{-1}}$
**Iščemo:** asimptote, $g_m$, $\varphi_m$, $K$ za $\varphi_m = 45^\circ$

:::formula
$\arg L = -90^\circ - \arctan\omega T_1 - \arctan\omega T_2$, $\quad |L| = \dfrac{K}{\omega\sqrt{1 + (\omega T_1)^2}\sqrt{1 + (\omega T_2)^2}}$
:::

**Rešitev:**

1. (a) Lomni frekvenci sta $1/0{,}1 = 10$ in $1/0{,}02 = 50$ (v $\mathrm{s^{-1}}$). Začetna asimptota $15/\omega$ ima naklon $-20\,\mathrm{dB}$ na dekado in bi prečkala $0\,\mathrm{dB}$ pri $\omega = 15$. Po $\omega = 10$ je naklon $-40$, po $\omega = 50$ pa $-60\,\mathrm{dB}$ na dekado.
2. Pri $\omega = 10$ je asimptota pri $20\log_{10}1{,}5 \approx 3{,}5\,\mathrm{dB}$, prava krivulja približno $3\,\mathrm{dB}$ niže. Prehodna frekvenca bo torej malo nad $10\,\mathrm{s^{-1}}$.
3. (b) Faza $-180^\circ$ zahteva $\arctan 0{,}1\omega + \arctan 0{,}02\omega = 90^\circ$. Vsota dveh takih kotov je $90^\circ$, ko je produkt njunih tangensov $1$: $0{,}1\omega \cdot 0{,}02\omega = 0{,}002\omega^2 = 1$, torej $\omega_\pi = \sqrt{500} \approx 22{,}4\,\mathrm{s^{-1}}$.
4. Tam je $\omega\sqrt{1 + 5}\sqrt{1 + 0{,}2} = \sqrt{500 \cdot 6 \cdot 1{,}2} = 60$. Zato je $|L| = 15/60 = 0{,}25$ in $g_m = 4$, približno $12\,\mathrm{dB}$.
5. Prehodno frekvenco poiščemo s poskušanjem iz pogoja $\omega\sqrt{1 + 0{,}01\omega^2}\sqrt{1 + 0{,}0004\omega^2} = 15$: $\omega_c \approx 10{,}26\,\mathrm{s^{-1}}$.
6. Faza je tam $-90^\circ - 45{,}7^\circ - 11{,}6^\circ = -147{,}3^\circ$, torej $\varphi_m \approx 32{,}7^\circ$. Amplituda in faza s frekvenco padata, fazna rezerva je pozitivna, zanka je stabilna.
7. (c) Rezerva $45^\circ$ pomeni $\arctan 0{,}1\omega + \arctan 0{,}02\omega = 45^\circ$. Adicijski izrek za tangens da $\dfrac{0{,}12\omega}{1 - 0{,}002\omega^2} = 1$, torej $0{,}002\omega^2 + 0{,}12\omega - 1 = 0$ in $\omega_c \approx 7{,}417\,\mathrm{s^{-1}}$.
8. Pogoj $|L| = 1$ določi $K$. Korena sta $\sqrt{1 + 0{,}7417^2} \approx 1{,}245$ in $\sqrt{1 + 0{,}1483^2} \approx 1{,}011$, zato je $K = 7{,}417 \cdot 1{,}245 \cdot 1{,}011 \approx 9{,}34$ (v $\mathrm{s^{-1}}$).
9. Odgovor: pri $K = 15$ je zanka stabilna z $g_m = 4$ in $\varphi_m \approx 33^\circ$, na meji stabilnosti bi bila pri $K = 60$. Za fazno rezervo $45^\circ$ ojačenje zmanjšamo na približno $9{,}3$.

### Primer 4 – zdaj ti: od meritve do prenosne funkcije

Na hidravličnem ventilu za krmiljenje turbine so izmerili amplitudni odziv. Pri nizkih frekvencah je $20\,\mathrm{dB}$. Asimptota se pri $50\,\mathrm{s^{-1}}$ prelomi na $-20\,\mathrm{dB}$ na dekado, pri $800\,\mathrm{s^{-1}}$ na $-40\,\mathrm{dB}$ na dekado. Predpostavimo pozitivno ojačenje, stabilen sistem brez ničel in brez mrtvega časa. Zapiši $G(s)$ in napovej amplitudni in fazni odziv pri $200\,\mathrm{s^{-1}}$.

**Podatki:** začetna raven $20\,\mathrm{dB}$, lomni frekvenci $50\,\mathrm{s^{-1}}$ in $800\,\mathrm{s^{-1}}$
**Iščemo:** $G(s)$, $|G|$ in $\varphi$ pri $\omega = 200\,\mathrm{s^{-1}}$

:::formula
$G(s) = \dfrac{K}{(T_1s + 1)(T_2s + 1)}$, $\quad T_i = \dfrac{1}{\omega_i}$
:::

**Rešitev:**

1. Raven $20\,\mathrm{dB}$ pomeni $K = 10^{20/20} = 10$.
2. Vsak prelom za $-20\,\mathrm{dB}$ na dekado je en realen pol: $T_1 = 1/50$ in $T_2 = 1/800$ (v sekundah).
3. Naprej sam: vstavi $\omega = 200\,\mathrm{s^{-1}}$. Koliko se od prave vrednosti razlikuje asimptota?

:::premisli
Sistem $G(s) = \dfrac{10}{(s/50 + 1)(s/800 + 1)}$ dobi sinus s krožno frekvenco $200\,\mathrm{s^{-1}}$. Kolikšna sta ojačenje in faza?
---
Velja $\omega T_1 = 200/50 = 4$ in $\omega T_2 = 200/800 = 0{,}25$. Ojačenje je $\frac{10}{\sqrt{17}\sqrt{1{,}0625}} = \frac{40}{17} \approx 2{,}35$ oziroma $7{,}4\,\mathrm{dB}$. Asimptota da $20 - 20\log_{10}4 \approx 8{,}0\,\mathrm{dB}$, le pol decibela več. Faza je $-\arctan 4 - \arctan 0{,}25 = -90^\circ$, natanko, ker je $4 \cdot 0{,}25 = 1$. Napoved faze je tudi preizkus: če izmeriš precej večji zaostanek, model ni popoln; naprava ima morda mrtvi čas ali ničlo v desni polravnini.
:::

## Pogoste napake

- **Hertzi namesto radianov na sekundo.** V $G(\mathrm{j}\omega)$ sodi $\omega = 2\pi f$. Kdor za $50\,\mathrm{Hz}$ vstavi $50$, lomno frekvenco zgreši za faktor $6{,}28$.
- **$10\log$ namesto $20\log$.** Faktor $10$ velja za razmerje moči. Moč je sorazmerna s kvadratom amplitude, zato je pri amplitudah faktor $20$. Upad na $0{,}707$ amplitude je $-3\,\mathrm{dB}$, ne $-1{,}5\,\mathrm{dB}$.
- **Seštevanje absolutnih vrednosti pri vsoti.** Pravilo o seštevanju grafov velja za *produkt* sistemov. Pri vzporedni vezavi je treba sešteti kompleksni števili, šele nato izračunati absolutno vrednost.
- **Rezervi, prebrani iz diagrama zaprte zanke.** Fazna in amplitudna rezerva sta definirani z odprto zanko $L$. V diagramu $L/(1 + L)$ prehod čez $0\,\mathrm{dB}$ pomeni nekaj drugega.
- **»Faza pod $-180^\circ$ pomeni nestabilnost.«** Pomembna je amplituda pri $\omega_\pi$. V Primeru 3 gre faza proti $-270^\circ$, a je zanka pri $K = 15$ stabilna, ker je tam $|L|$ že $0{,}25$.

## Povzetek

- **Frekvenčni odziv** stabilnega sistema je $G(\mathrm{j}\omega)$: sinus ostane sinus z isto frekvenco:

$$y(t) = |G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi)$$

- **Bodejev diagram** kaže amplitudo v decibelih in fazo na logaritemski osi; pri zaporedni vezavi se grafi seštejejo.
- **Prvi red** se prelomi pri $1/T$: $-3\,\mathrm{dB}$, $-45^\circ$, nato $-20\,\mathrm{dB}$ na dekado.
- **Pasovna širina** je frekvenca, pri kateri amplituda pade za $3\,\mathrm{dB}$ glede na $G(0)$.
- **Resonančni vrh** ima drugi red pri $\zeta < 1/\sqrt{2}$:

$$M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}$$

- **Nyquistov diagram** je krivulja $G(\mathrm{j}\omega)$ v kompleksni ravnini.
- **Nyquistov kriterij:** če je odprta zanka stabilna, je zaprta stabilna natanko tedaj, ko popolna krivulja točke $-1$ ne obkroži in ne gre skoznjo.
- **Rezervi** merita oddaljenost od meje: fazna pri $|L| = 1$, amplitudna pri fazi $-180^\circ$.

## Za izpit

Znati moraš povedati:

- izrek o frekvenčnem odzivu s pogojem o polih in njegov dokaz;
- definicijo decibela, Bodejevega diagrama in pasovne širine;
- izpeljavo asimptot sistema prvega reda in resonančnega vrha sistema drugega reda;
- definicijo Nyquistovega diagrama in dokaz, da je pri prvem redu polkrog;
- Nyquistov kriterij za stabilno odprto zanko z vsemi pogoji;
- definiciji fazne in amplitudne rezerve ter njun pomen.

### Naloga 1

V toplotni postaji ventil krmili grelnik, senzor pa je nekaj metrov naprej po cevi, zato temperaturo zazna z zamudo. Odprta zanka je $L(s) = \dfrac{Ke^{-10s}}{60s + 1}$ (čas v sekundah, $K > 0$), povratna zveza je negativna. (a) Zakaj Hurwitzevega kriterija ne moreš uporabiti neposredno, Nyquistovega pa? (b) Določi največji $K$, pri katerem je zanka še stabilna, in periodo nihanja na meji. (c) Izberemo $K = 5$. Izračunaj fazno rezervo in dodatno zakasnitev, ki jo zanka še prenese. (d) Kolikšen delež skoka želene vrednosti ostane kot trajna napaka?

**Rešitev:**

1. (a) Enačba $60s + 1 + Ke^{-10s} = 0$ ni polinomska, Hurwitzev kriterij pa velja za polinome. Nyquistov kriterij potrebuje le krivuljo $L(\mathrm{j}\omega)$. Odprta zanka je stabilna in $|L| \to 0$, zato pogoji držijo.
2. (b) Mrtvi čas ima absolutno vrednost $1$ in fazo $-10\omega$ (v radianih). Pogoj za fazo $-\pi$ je enačba $10\omega + \arctan 60\omega = \pi$.
3. S poskušanjem dobimo $\omega_\pi \approx 0{,}1670\,\mathrm{s^{-1}}$. Preizkus: $1{,}670 + \arctan 10{,}02 \approx 1{,}670 + 1{,}471 = 3{,}141$.
4. Na meji je $K = \sqrt{1 + (60\omega_\pi)^2} = \sqrt{1 + 10{,}02^2} \approx 10{,}07$. Perioda je $2\pi/0{,}1670 \approx 37{,}6\,\mathrm{s}$.
5. (c) Pri $K = 5$ iz $|L| = 1$ sledi $60\omega_c = \sqrt{25 - 1} \approx 4{,}899$, torej $\omega_c \approx 0{,}08165\,\mathrm{s^{-1}}$.
6. Faza: mrtvi čas prispeva $-0{,}8165\,\mathrm{rad} \approx -46{,}8^\circ$, časovna konstanta $-\arctan 4{,}899 \approx -78{,}5^\circ$. Fazna rezerva je $180^\circ - 46{,}8^\circ - 78{,}5^\circ = 54{,}7^\circ$, oziroma z več decimalkami $54{,}8^\circ \approx 0{,}956\,\mathrm{rad}$.
7. Dodatna zakasnitev: $0{,}956/0{,}08165 \approx 11{,}7\,\mathrm{s}$.
8. (d) Zanka je stabilna, zato smemo uporabiti izrek o končni vrednosti: napaka je $\dfrac{1}{1 + L(0)} = \dfrac{1}{1 + 5} \approx 0{,}167$.
9. Odgovor: zanka je stabilna za $0 < K < 10{,}07$, na meji niha s periodo približno $38\,\mathrm{s}$. Pri $K = 5$ je fazna rezerva $54{,}8^\circ$, zakasnitev se sme povečati še za približno $11{,}7\,\mathrm{s}$. Trajna napaka je $16{,}7\,\%$ skoka; odpravil bi jo integrirni člen, ki pa fazi vzame dodatnih do $90^\circ$.

### Naloga 2

Ena stopnja ojačevalnika signala s tokovnega senzorja ima prenosno funkcijo $A(s) = 10 \cdot \dfrac{s/\omega_1}{1 + s/\omega_1} \cdot \dfrac{1}{1 + s/\omega_2}$ z mejnima frekvencama $f_1 = 20\,\mathrm{Hz}$ in $f_2 = 20\,\mathrm{kHz}$. Vežemo dve enaki stopnji zaporedno; druga prve ne obremenjuje. (a) Opiši asimptote amplitudnega diagrama ene stopnje. (b) Pri kateri frekvenci je faza ene stopnje nič in kolikšno je tam ojačenje? (c) Določi spodnjo in zgornjo frekvenco, pri katerih ojačenje dveh stopenj pade za $3\,\mathrm{dB}$. (d) Celoten ojačevalnik zapremo v negativno povratno zvezo z enotskim ojačenjem. Oceni fazno rezervo pri zgornji prehodni frekvenci.

**Rešitev:**

1. (a) Do $20\,\mathrm{Hz}$ asimptota narašča za $20\,\mathrm{dB}$ na dekado, med $20\,\mathrm{Hz}$ in $20\,\mathrm{kHz}$ je pri $20\,\mathrm{dB}$, nato pada za $20\,\mathrm{dB}$ na dekado.
2. (b) Ulomek preuredimo v $A(\mathrm{j}\omega) = \dfrac{10}{1 + \frac{\omega_1}{\omega_2} + \mathrm{j}\left(\frac{\omega}{\omega_2} - \frac{\omega_1}{\omega}\right)}$. Faza je nič, ko je $\omega^2 = \omega_1\omega_2$, torej pri $f = \sqrt{20 \cdot 20\,000} \approx 632\,\mathrm{Hz}$. Tam je ojačenje $10/1{,}001 \approx 9{,}99$; to je tudi največja vrednost.
3. (c) Mejni frekvenci sta tisočkrat narazen, zato pri vsaki upoštevamo le bližnji pol. Zgoraj mora biti $\dfrac{1}{1 + (f/f_2)^2} = \dfrac{1}{\sqrt{2}}$, ker se amplitudi stopenj množita.
4. Sledi $f/f_2 = \sqrt{\sqrt{2} - 1} \approx 0{,}6436$. Zgornja meja je $0{,}6436 \cdot 20 \approx 12{,}9$ (v $\mathrm{kHz}$), spodnja po istem sklepu $20/0{,}6436 \approx 31{,}1$ (v $\mathrm{Hz}$).
5. (d) Ojačenje dveh stopenj je visoko nad $f_1$ približno $100/\left(1 + (f/f_2)^2\right)$. Vrednost $1$ doseže pri $(f/f_2)^2 = 99$, torej pri $f \approx 199\,\mathrm{kHz}$.
6. Faza je tam $-2\arctan\sqrt{99} \approx -168{,}5^\circ$, fazna rezerva približno $11{,}5^\circ$.
7. Odgovor: dve stopnji dasta $40\,\mathrm{dB}$ ojačenja, a ožji pas, približno od $31\,\mathrm{Hz}$ do $12{,}9\,\mathrm{kHz}$. V enotski povratni zvezi bi fazna rezerva okoli $11^\circ$ pomenila močno nihajoč odziv; že majhen dodaten zaostanek bi jo izničil.

### Naloga 3

a) Natančno navedi izrek o frekvenčnem odzivu in ga dokaži. b) Dokaži, da je Nyquistova krivulja za $G(s) = K/(Ts + 1)$, $K, T > 0$, polkrog, in z njo utemelji, da je zaprta zanka s tako odprto zanko stabilna za vsak $K > 0$. c) Ali enako velja za $L(s) = K/(Ts + 1)^3$?

**Rešitev:**

1. a) Izrek: če je $G$ pravilna racionalna funkcija z realnimi koeficienti in imajo vsi poli negativen realni del, je ustaljeni odziv na $U\cos\omega t$ enak $|G(\mathrm{j}\omega)|\,U\cos(\omega t + \arg G(\mathrm{j}\omega))$.
2. Dokaz: za vhod $Ue^{\mathrm{j}\omega t}$ je izhod $\dfrac{G(s)U}{s - \mathrm{j}\omega}$. Parcialni ulomek pri $\mathrm{j}\omega$ ima koeficient $G(\mathrm{j}\omega)U$, drugi členi pripadajo polom $G$ in zamrejo. Realni del da trditev, ker ima $G$ realne koeficiente.
3. b) Iz $G - \dfrac{K}{2} = \dfrac{K}{2} \cdot \dfrac{1 - \mathrm{j}\omega T}{1 + \mathrm{j}\omega T}$ sledi, da so točke od $K/2$ oddaljene za $K/2$. Za $\omega > 0$ je $\operatorname{Im}G < 0$, zato je to spodnji polkrog.
4. Popolna krivulja je krožnica od $0$ do $K$ na realni osi. V celoti leži v polravnini $\operatorname{Re} \ge 0$, zato točke $-1$ ne more obkrožiti. Odprta zanka je stabilna, torej je po Nyquistovem kriteriju zaprta stabilna za vsak $K > 0$. Preizkus: pol $-(1 + K)/T$ je negativen.
5. c) Ne. Faza $-3\arctan\omega T$ doseže $-180^\circ$ pri $\omega T = \sqrt{3}$. Tam je $|L| = K/(1 + 3)^{3/2} = K/8$. Amplituda in faza padata, zato je zanka stabilna natanko za $K < 8$. Tretji pol prinese dovolj zaostanka, da krivulja prečka negativno realno os.

## Drugače: Korak za korakom s številkami

Narišimo asimptotni Bodejev diagram za $G(s) = \dfrac{50(s + 2)}{s(s + 10)}$ samo s svinčnikom.

1. **Oblika z enicami.** Iz števca izpostavimo $2$, iz imenovalca $10$: $G(s) = \dfrac{10\,(0{,}5s + 1)}{s\,(0{,}1s + 1)}$. Ojačenje je $10$, ne $50$.
2. **Lomi.** Ničla pri $2$, pol pri $10$ (v $\mathrm{s^{-1}}$).
3. **Začetek.** Pri $\omega = 0{,}1$ je $10/0{,}1 = 100$, to je $40\,\mathrm{dB}$. Naklon je $-20\,\mathrm{dB}$ na dekado.
4. **Do ničle.** Pri $\omega = 2$ je asimptota $10/2 = 5$, približno $14\,\mathrm{dB}$. Ničla naklon popravi na $0$.
5. **Do pola.** Do $\omega = 10$ ostanemo na $14\,\mathrm{dB}$, nato spet $-20\,\mathrm{dB}$ na dekado. Faktor $5$ do vrednosti $1$ porabimo do $\omega = 50$: tam je $0\,\mathrm{dB}$.
6. **Popravek.** Pri $\omega = 2$ je prava vrednost $5\sqrt{2}/\sqrt{1{,}04} \approx 6{,}93$, približno $16{,}8\,\mathrm{dB}$: ničla doda $3\,\mathrm{dB}$, bližnji pol odšteje $0{,}2$.
7. **Faza.** Pri $\omega = 2$ je $-90^\circ + 45^\circ - 11{,}3^\circ = -56{,}3^\circ$.

:::risba graf
opis: Asimptotni amplitudni diagram za izračunani primer. Od 40 dB pri frekvenci 0,1 pada do 14 dB pri 2, je vodoraven do 10 in nato pada, skozi 0 dB gre pri 50.
x: -1 .. 2 | 1 | ω [s⁻¹]
y: -10 .. 45 | 10 | dB
višina: 210
oznake: ne
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakay: 30 | 30
oznakay: 40 | 40
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -1; 40 -> 0,301; 13,98 -> 1; 13,98 -> 2; -6,02 | siva črtkano
f: 20 - 20*x + 10*log(1 + 0,25*10^(2*x)) - 10*log(1 + 0,01*10^(2*x)) | modra debelo
točka: 0,301; 13,98 | ničla | pod
točka: 1; 13,98 | pol | nad desno
točka: 1,699; 0 | 50 | pod levo
podnapis: Asimptote (črtkano) in prava krivulja
:::

## Drugače: Uporaba v stroki

**Elektronika.** Podatkovni list operacijskega ojačevalnika običajno vsebuje Bodejev diagram ojačenja brez povratne zveze. Pri ojačevalnikih, ki so kompenzirani z enim prevladujočim polom, je v območju naklona $-20\,\mathrm{dB}$ na dekado produkt ojačenja in frekvence stalen. Pri neinvertirajoči vezavi zato desetkrat večje ojačenje pomeni približno desetkrat ožji pas.

**Energetika.** Pri načrtovanju priključitve elektrarne na omrežje lahko izračunajo ali izmerijo, kako je impedanca odvisna od frekvence. Vrhovi kažejo resonance med kabli, transformatorji in filtri. Če pade višji harmonik na tak vrh, lahko napetost tega harmonika močno naraste, čeprav je njegov izvor majhen.

**Strojništvo in mehatronika.** Servopogon obdelovalnega stroja nastavijo tako, da ima zanka zadostno fazno rezervo. Pri tem pazijo na prožnost vretena in vodil: mehanska resonanca nad prehodno frekvenco lahko amplitudo spet dvigne nad $0\,\mathrm{dB}$. Pomaga ozek filter, ki amplitudo pri tej frekvenci zmanjša.

**Meritev v praksi.** Namesto posameznih sinusov pogosto uporabijo signal z naraščajočo frekvenco ali šum in odziv izračunajo s Fourierovo transformacijo. Iz izmerjenega diagrama nato določijo model, kot v Primeru 4.

## Drugače: Bolj natančno

**Od kod Nyquistov kriterij.** Princip argumenta pravi: če funkcija $F$ na sklenjeni krivulji nima ničel in polov, v notranjosti pa je povsod razen v morebitnih polih odvedljiva, je število obhodov slike $F$ okoli izhodišča enako razliki $Z - P$ (ničle minus poli v notranjosti, šteti z večkratnostjo), v isti smeri, kot obhodimo krivuljo.

Vzamemo $F(s) = 1 + L(s)$ in krivuljo, ki obsega desno polravnino: imaginarno os in velik polkrog. Ničle $F$ v notranjosti so nestabilni poli zaprte zanke, poli $F$ so nestabilni poli odprte zanke. Na velikem polkrogu je $L \approx 0$. Obhodi $F$ okoli $0$ so obhodi $L$ okoli $-1$. V smeri urnega kazalca je zato

$$N = Z - P.$$

Zaprta zanka je stabilna natanko tedaj, ko je $Z = 0$. Pri stabilni odprti zanki, $P = 0$, to pomeni $N = 0$, kar je izrek iz razlage. Pri nestabilni odprti zanki pa krivulja točko $-1$ *mora* obkrožiti, in sicer $P$-krat v nasprotni smeri. Za $L = 2/(s - 1)$ je $P = 1$. Krivulja je krožnica od $-2$ do $0$, ki $-1$ enkrat obkroži v nasprotni smeri urnega kazalca, zato je $N = -1$ in $Z = 0$. Zaprta zanka ima res pol $-1$.

**Amplituda in faza nista neodvisni.** Če je sistem stabilen, brez ničel v desni polravnini in brez mrtvega časa ter ima pozitivno ojačenje, amplitudni odziv enolično določa faznega. Tak sistem je **minimalnofazen**. V območju, kjer je naklon dovolj daleč na obe strani stalen, $-20n\,\mathrm{dB}$ na dekado, je faza približno $-90^\circ n$. Faktor mrtvega časa $e^{-s\tau}$ in ulomek $\dfrac{1 - Ts}{1 + Ts}$ imata amplitudo $1$ pri vseh frekvencah, fazo pa znižata. Zato samo iz amplitudnega diagrama stabilnosti zanke v splošnem ne moreš presoditi.

## Preveri se

? Na sliki je amplitudni odziv ojačevalnika. Na vhodu je sinus z amplitudo $3{,}0\,\mathrm{V}$ in krožno frekvenco $1000\,\mathrm{s^{-1}}$. Kolikšna je amplituda na izhodu v voltih?
:::risba graf
opis: Asimptotni amplitudni diagram. Do krožne frekvence 10 je raven 26 dB, nato pada za 20 dB na dekado: pri 100 je 6 dB, pri 1000 je −14 dB.
x: 0 .. 3,3 | 1 | ω [s⁻¹]
y: -24 .. 34 | 10 | dB
višina: 230
oznake: ne
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakay: 30 | 30
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakax: 3 | 1000
črta: 0; 26 -> 1; 26 -> 3,3; -20 | modra debelo
točka: 1; 26 | 26 dB | nad desno
točka: 2; 6 | 6 dB | desno
točka: 3; -14 | −14 dB | levo
:::
= 0,60 | 0,03
~ 15 | Spregledal si minus: −14 dB pomeni oslabitev, ne ojačenja.
~ 60 | Uporabil si raven pri nizkih frekvencah, 26 dB, torej ojačenje 20.
~ 0,12 | Decibele si delil z 10 namesto z 20; to velja za razmerje moči.
> Pri $1000\,\mathrm{s^{-1}}$ je $-14\,\mathrm{dB}$, zato je ojačenje $10^{-14/20} \approx 0{,}20$ in amplituda $0{,}60\,\mathrm{V}$.

? Zanka servomotorja ima prehodno frekvenco $\omega_c = 20\,\mathrm{s^{-1}}$ in fazno rezervo $40^\circ$. Oceni največjo dodatno zakasnitev v milisekundah, preden zanka postane nestabilna.
= 35 | 1
~ 2000 | Kot si pustil v stopinjah; pred deljenjem ga pretvori v radiane.
~ 122 | Od 180° si odštel rezervo; zakasnitev sme porabiti samo rezervo.
~ 50 | Izračunal si $1/\omega_c$, fazne rezerve pa nisi upošteval.
> $40^\circ \approx 0{,}698\,\mathrm{rad}$, zato je $\tau = 0{,}698/20 \approx 0{,}035\,\mathrm{s}$.

? Zakaj v izreku o frekvenčnem odzivu zahtevamo, da imajo vsi poli $G$ negativen realni del?
- Ker sicer $G(\mathrm{j}\omega)$ ne obstaja pri nobeni frekvenci.
~ Obstaja povsod, kjer $\mathrm{j}\omega$ ni pol; pri $1/(s - 1)$ celo za vse $\omega$.
- Ker bi se sicer spremenila frekvenca vsiljenega dela odziva.
~ Vsiljeni del ima pri linearnem časovno nespremenljivem sistemu isto frekvenco kot vhod, tudi če je kak pol v desni polravnini.
+ Ker le tedaj prehodni pojav izzveni pri vsaki frekvenci in vsaki začetni fazi vhodnega sinusa.
- Ker decibele lahko računamo samo pri stabilnih sistemih.
~ Logaritem absolutne vrednosti lahko izračunamo tudi pri nestabilnem sistemu, le meriti ga tako ne moremo.
> Členi $t^ke^{pt}$ zamrejo natanko tedaj, ko je $\operatorname{Re}p < 0$.

? Meritev stabilnega sistema prvega reda: pri zelo nizkih frekvencah je ojačenje $4$, pri $\omega = 30\,\mathrm{s^{-1}}$ je ojačenje $2{,}83$ in faza $-45^\circ$. Kateri sistem je to?
- $\dfrac{4}{30s + 1}$
~ Lomna frekvenca je obratna vrednost časovne konstante; ta sistem se prelomi pri $1/30\,\mathrm{s^{-1}}$.
+ $\dfrac{120}{s + 30}$
- $\dfrac{4}{s + 30}$
~ Statično ojačenje tega sistema je $4/30$, ne $4$.
- $\dfrac{2{,}83}{s/30 + 1}$
~ Vrednost $2{,}83$ je že za $3\,\mathrm{dB}$ zmanjšana; v števec sodi ojačenje pri nizkih frekvencah.
> Faza $-45^\circ$ določa $1/T = 30\,\mathrm{s^{-1}}$. Sistem $\dfrac{4}{s/30 + 1}$ je isto kot $\dfrac{120}{s + 30}$.

? Mikrofon na prireditvi zajame zvok lastnega zvočnika in iz ozvočenja se zasliši pisk pri eni sami frekvenci. Tehnik zniža ojačenje in pisk izgine. Kaj se je zgodilo v jeziku zanke?
- Pri znižanem ojačenju se je zakasnitev zvoka zmanjšala.
~ Zakasnitev določata razdalja in hitrost zvoka; gumb za ojačenje je ne spremeni.
+ Pri frekvenci, kjer se zvok vrne v isti fazi, je ojačenje v krogu padlo pod $1$.
- Pasovna širina zvočnika se je zožila, zato piska ni več mogel predvajati.
~ Ojačenje dvigne ali spusti ves amplitudni diagram, oblike in s tem pasu zvočnika ne spremeni.
- Fazni odziv se je pri vseh frekvencah premaknil za $180^\circ$.
~ Pozitiven faktor ojačenja faze ne spremeni.
> Nihanje se vzdržuje, če se signal po enem krogu vrne v isti fazi in ne manjši. Ko je pri takih frekvencah ojačenje v krogu pod $1$, pisk zamre.

:::simboli
G | prenosna funkcija | | | za $s = \mathrm{j}\omega$ frekvenčni odziv
G_1, G_2 | prenosni funkciji zaporednih blokov | |
s | kompleksna spremenljivka | | s^{-1}
\mathrm{j} | imaginarna enota | |
\omega | krožna frekvenca vhoda | \omega = 2\pi f | s^{-1}
f | frekvenca | | Hz
t | čas | | s
U | amplituda vhoda | | | enota vhodne količine
u | vhod | |
y | izhod | |
\varphi | fazni odziv | \varphi = \arg G(\mathrm{j}\omega) | rad | negativen pomeni zaostanek
Y_p | del izhoda s poli funkcije $G$ | | | v času zamre
T | časovna konstanta | | s
T_1, T_2, T_i | časovne konstante | | s
\omega_i | lomna frekvenca | \omega_i = \frac{1}{T_i} | s^{-1}
R | upornost | | \Omega
C | kapacitivnost | | F
L | odprta zanka, v Primeru 2 induktivnost | | | induktivnost v H
K | ojačenje | |
\omega_0 | lastna krožna frekvenca | | s^{-1}
\zeta | razmernik dušenja | | –
x | razmerje frekvenc | x = \frac{\omega}{\omega_0} | –
\omega_r | frekvenca resonančnega vrha | \omega_r = \omega_0\sqrt{1 - 2\zeta^2} | s^{-1}
M_r | višina resonančnega vrha | M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}} | –
\omega_c | prehodna frekvenca | | s^{-1} | tam je amplituda odprte zanke $1$
\omega_\pi | frekvenca s fazo $-180^\circ$ | | s^{-1}
g_m | amplitudna rezerva | g_m = \frac{1}{\lvert L(\mathrm{j}\omega_\pi)\rvert} | –
\varphi_m | fazna rezerva | \varphi_m = 180^\circ + \arg L(\mathrm{j}\omega_c) | °
\tau | zakasnitev, mrtvi čas | | s
\omega_b | pasovna širina | | s^{-1} | tam amplituda pade za $3\,\mathrm{dB}$
N | število obhodov okoli $-1$ | N = Z - P | – | v smeri urnega kazalca
Z | število nestabilnih polov zaprte zanke | | –
P | število nestabilnih polov odprte zanke | | –
:::

<<RACUN
vrednost: 1/sqrt((1-(2*pi*50)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*50)^2) | 1.0019
vrednost: 1/sqrt((1-(2*pi*250)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*250)^2) | 1.0496
vrednost: 1/sqrt((1-(2*pi*1150)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*1150)^2) | 3.420
vrednost: 1/sqrt((1-(2*pi*20000)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*20000)^2) | 0.003176
vrednost: 1/sqrt(1+(2*pi*100*0.0016)^2) | 0.7052
vrednost: 1/sqrt(1+(2*pi*1000*0.0016)^2) | 0.09898
vrednost: ln(9) | 2.197
vrednost: 1/sqrt(1+(2*pi*50*0.00033)^2) | 0.99467
vrednost: 0.2/sqrt(1+(2*pi*10000*0.00033)^2) | 0.009635
vrednost: atan(2*pi*50*0.00033)/(2*pi*50) | 0.0003288
vrednost: 1/sqrt(2*10^(-8)) | 7071.07
vrednost: sqrt(200)/100 | 0.1414
vrednost: sqrt(0.96/(2*10^(-8)))/(2*pi) | 1102.66
vrednost: 1/(2*sqrt(0.02*0.98)) | 3.571
vrednost: 20*ln(1/(2*sqrt(0.02*0.98)))/ln(10) | 11.06
enako: sqrt(200)/sqrt(2) | 10
enako: sqrt(500*6*1.2) | 60
vrednost: 10.2574*sqrt(1+0.01*10.2574^2)*sqrt(1+0.0004*10.2574^2) | 15.00
vrednost: 90-atan(1.02574)*180/pi-atan(0.205148)*180/pi | 32.68
vrednost: (-0.12+sqrt(0.0224))/0.004 | 7.4166
vrednost: 7.4166*sqrt(1+0.74166^2)*sqrt(1+0.148332^2) | 9.335
enako: 10/(sqrt(17)*sqrt(1.0625)) | 40/17
vrednost: 20*ln(40/17)/ln(10) | 7.432
vrednost: 10*0.167025+atan(60*0.167025) | 3.1416
vrednost: sqrt(1+(60*0.167025)^2) | 10.07
vrednost: 2*pi/0.167025 | 37.62
vrednost: 180-(sqrt(24)/6+atan(sqrt(24)))*180/pi | 54.76
vrednost: (pi-sqrt(24)/6-atan(sqrt(24)))*60/sqrt(24) | 11.70
vrednost: sqrt(20*20000) | 632.46
vrednost: 10/1.001 | 9.990
vrednost: sqrt(sqrt(2)-1) | 0.6436
vrednost: 20*sqrt(sqrt(2)-1) | 12.87
vrednost: 20/sqrt(sqrt(2)-1) | 31.08
vrednost: 20*sqrt(99) | 199.0
vrednost: 180-2*atan(sqrt(99))*180/pi | 11.48
enako: (1+3)^(3/2) | 8
vrednost: 5*sqrt(2)/sqrt(1.04) | 6.934
vrednost: -90+45-atan(0.2)*180/pi | -56.31
vrednost: 3*10^(-14/20) | 0.5986
vrednost: 40*pi/180/20 | 0.03491
vrednost: 4/sqrt(2) | 2.828
resi: 1+2/(s-1)=0 | s | -1
>>
