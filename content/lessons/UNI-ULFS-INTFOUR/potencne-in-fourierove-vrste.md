---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Izpitna naloga, ki je zdaj še ne moreš rešiti v celoti: *Tranzistorsko stikalo napaja navitje motorja. Milisekundo ga priključi na $24\,\mathrm{V}$, naslednjo milisekundo na $0\,\mathrm{V}$, in tako naprej. (a) Kolikšna je povprečna napetost? (b) Kolikšni sta amplitudi nihanj s frekvenco $500\,\mathrm{Hz}$ in $1500\,\mathrm{Hz}$, ki se skrivata v tej napetosti? (c) Katero vrednost da vrsta natanko ob preklopu? (d) Zakaj vsota prvih nekaj členov preseže $24\,\mathrm{V}$, čeprav napetost tega nikoli ne stori?*

Točko (a) uganeš. Za (b) moraš periodično funkcijo razstaviti na sinuse, za (c) in (d) pa moraš vedeti, **v kakšnem smislu** neskončna vsota funkcij sploh konvergira. Isto vprašanje se pojavi, ko finančnik sešteje neskončno mnogo prihodnjih plačil, ko fizik opiše zven strune ali ko program računa $e^x$ s končno mnogo členi.

Spodaj gradimo v majhnih korakih: najprej konvergenca zaporedij in vrst funkcij, nato potenčne vrste, nazadnje Fourierove. Vsak korak sproti preizkusi kratko vprašanje. Odgovor na nalogo s stikalom te čaka v 10. koraku razlage. Potrebuješ limito, številske vrste, odvod in integracijo po delih.

## Razlaga

**1. Konvergenca po točkah.** Vzemimo funkcije $f_n(x) = x^n$ na intervalu $[0, 1]$. Pri vsakem fiksnem $x < 1$ gre $x^n \to 0$, pri $x = 1$ pa je vrednost ves čas $1$. Limitna funkcija je torej $0$ na $[0, 1)$ in $1$ v točki $1$. Vse $f_n$ so zvezne, limita pa ima skok.

**Definicija.** Zaporedje $f_n$ na množici $D$ konvergira k $f$ **po točkah**, če za vsak $x \in D$ in vsak $\varepsilon > 0$ obstaja $N$, da je $|f_n(x) - f(x)| < \varepsilon$ za vse $n \ge N$. Število $N$ sme biti odvisno od $\varepsilon$ in od $x$.

*Hitri preizkus: kateri $n$ zadošča za $x^n < 0{,}1$ pri $x = 0{,}5$?* Že $n = 4$, saj je $0{,}5^4 = 0{,}0625$. Pri $x = 0{,}99$ jih potrebuješ $230$. Bliže ko si točki $1$, dlje čakaš.

**2. Enakomerna konvergenca.** Prav to čakanje brez skupne meje je izvor skoka. Zato zahtevamo več.

**Definicija.** Zaporedje $f_n$ konvergira k $f$ na $D$ **enakomerno**, če za vsak $\varepsilon > 0$ obstaja $N$, neodvisen od $x$, da je $|f_n(x) - f(x)| < \varepsilon$ za vse $n \ge N$ in vse $x \in D$. Enakovreden pogoj je

$$\sup_{x \in D}|f_n(x) - f(x)| \to 0.$$

Vrsta $\sum u_n(x)$ konvergira enakomerno, če enakomerno konvergira zaporedje njenih delnih vsot $s_N(x)$. V sliki: okoli grafa $f$ narišeš pas širine $2\varepsilon$ in od nekega $N$ naprej v njem ležijo **celi** grafi $f_n$.

*Hitri preizkus: ali $x^n$ enakomerno konvergira na $[0; 0{,}9]$?* Da: supremum je $0{,}9^n \to 0$. Na $[0, 1)$ ne, ker je supremum pri vsakem $n$ enak $1$.

**3. Kaj z enakomernostjo pridobimo.**

**Izrek (zveznost limite).** Če so $f_n$ zvezne na $D$ in konvergirajo k $f$ enakomerno, je $f$ zvezna na $D$.

**Dokaz.** Naj bo $a \in D$ in $\varepsilon > 0$. Izberemo $n$, da je $|f_n - f| < \frac{\varepsilon}{3}$ na vsem $D$. Ker je $f_n$ zvezna, obstaja $\delta$, da je $|f_n(x) - f_n(a)| < \frac{\varepsilon}{3}$ za $|x - a| < \delta$. Razliko $|f(x) - f(a)|$ ocenimo s tremi deli: $|f(x) - f_n(x)|$, $|f_n(x) - f_n(a)|$ in $|f_n(a) - f(a)|$. Vsak je manjši od $\frac{\varepsilon}{3}$, po trikotniški neenakosti je zato $|f(x) - f(a)| < \varepsilon$. $\square$

**Izrek (členoma).** Naj bodo $u_n$ zvezne na $[a, b]$.

- Če $\sum u_n$ konvergira enakomerno, jo smemo na $[a, b]$ integrirati členoma: $\int_a^b \sum u_n\,dx = \sum \int_a^b u_n\,dx$.
- Če so $u_n$ zvezno odvedljive, $\sum u_n$ konvergira vsaj v eni točki in $\sum u_n'$ konvergira **enakomerno**, smemo vrsto odvajati členoma.

**Dokaz.** Naj bo $s$ vsota in $s_N$ delna vsota. Po prejšnjem izreku je $s$ zvezna, torej integrabilna. Razlika integralov $s$ in $s_N$ je po velikosti največ $(b - a)\sup|s - s_N|$ in gre proti $0$; to je prva točka. Pri drugi označimo $g = \sum u_n'$, ki je zvezna, in izberemo točko $\xi$, v kateri vrsta $\sum u_n$ konvergira. Po prvi točki je $\int_\xi^x g\,dt = \sum\left(u_n(x) - u_n(\xi)\right)$. Ker konvergira $\sum u_n(\xi)$, konvergira tudi $\sum u_n(x)$ pri vsakem $x \in [a, b]$, in sicer k $s(x) = s(\xi) + \int_\xi^x g\,dt$. Ker je $g$ zvezna, je $s' = g$. $\square$

Pogoj pri odvodu velja za vrsto odvodov, ne za prvotno vrsto. Funkcije $\frac{\sin nx}{n}$ gredo enakomerno proti $0$, njihovi odvodi $\cos nx$ pa ne gredo nikamor.

**4. Preprosto merilo.** Supremuma ostanka navadno ne znamo izračunati, znamo pa oceniti posamezen člen.

**Izrek (Weierstrassov kriterij).** Če je $|u_n(x)| \le M_n$ za vse $x \in D$ in vse $n$ ter številska vrsta $\sum M_n$ konvergira, potem $\sum u_n(x)$ konvergira na $D$ absolutno in enakomerno.

**Dokaz.** Po primerjalnem kriteriju vrsta pri vsakem $x$ absolutno konvergira k neki vsoti $s(x)$. Za ostanek velja

$$|s(x) - s_N(x)| \le \sum_{n > N}|u_n(x)| \le \sum_{n > N} M_n.$$

Desna stran ni odvisna od $x$ in gre proti $0$, ker je ostanek konvergentne vrste. $\square$

*Hitri preizkus: ali $\sum \frac{\cos nx}{n^2}$ konvergira enakomerno na $\mathbb{R}$?* Da, z $M_n = \frac{1}{n^2}$. Pri $\sum \frac{\sin nx}{n}$ kriterij odpove, ker $\sum \frac1n$ divergira; to samo po sebi še ne dokaže, da enakomerne konvergence ni.

**5. Potenčna vrsta in njen polmer.**

**Definicija.** **Potenčna vrsta** s središčem $x_0$ in koeficienti $c_n$ je $\sum_{n=0}^\infty c_n(x - x_0)^n$.

**Izrek (konvergenčni polmer).** Za vsako potenčno vrsto obstaja natanko en $R \in [0, \infty]$, da vrsta absolutno konvergira za $|x - x_0| < R$ in divergira za $|x - x_0| > R$. Na vsakem $[x_0 - r, x_0 + r]$ z $0 < r < R$ konvergira enakomerno. V krajiščih $x_0 \pm R$ izrek ne pove ničesar.

**Dokaz.** Naj vrsta konvergira v točki $x_1 \ne x_0$ in označimo $\rho = |x_1 - x_0|$. Členi konvergentne vrste so omejeni, $|c_n|\rho^n \le K$. Za $|x - x_0| \le r < \rho$ je zato

$$|c_n(x - x_0)^n| \le |c_n|\rho^n\left(\frac{r}{\rho}\right)^n \le K\left(\frac{r}{\rho}\right)^n.$$

Geometrijska vrsta na desni konvergira, po Weierstrassovem kriteriju je torej konvergenca na $[x_0 - r, x_0 + r]$ absolutna in enakomerna. Za $R$ vzamemo supremum vseh takih $\rho$ (oziroma $0$, če vrsta konvergira samo v središču). Konvergenca v točki zunaj $R$ bi po istem sklepu dala večji supremum, kar je protislovje. $\square$

Če obstaja limita (tudi enaka $\infty$), polmer izračunaš tako:

$$R = \lim_{n \to \infty}\left|\frac{c_n}{c_{n+1}}\right|$$

Zgled: $\sum_{n=1}^\infty \frac{(x - 2)^n}{n\,3^n}$. Tu je $R = \lim \frac{(n+1)3^{n+1}}{n\,3^n} = 3$, odprti interval je $(-1, 5)$. Krajišči preveriš **posebej**: pri $x = 5$ nastane harmonična vrsta $\sum \frac1n$, ki divergira; pri $x = -1$ alternirajoča $\sum \frac{(-1)^n}{n}$, ki konvergira. Konvergenčno območje je $[-1, 5)$.

**6. S potenčno vrsto računamo kot s polinomom.** Znotraj konvergenčnega intervala jo smemo odvajati in integrirati členoma, polmer pa ostane enak. (Polmer vrste odvodov je isti, ker $\sqrt[n]{n} \to 1$; nato uporabimo izrek iz 3. koraka na manjšem zaprtem intervalu.) Iz geometrijske vrste zato takoj dobiš nove:

$$\frac{1}{1 - x} = \sum_{n=0}^\infty x^n \;\Rightarrow\; \frac{1}{(1 - x)^2} = \sum_{n=1}^\infty n x^{n-1}, \qquad |x| < 1.$$

Hkrati je $c_n = \frac{f^{(n)}(x_0)}{n!}$, torej je vsaka potenčna vrsta Taylorjeva vrsta svoje vsote.

:::premisli
Vrsta $\sum x^n$ in njena odvajana vrsta $\sum n x^{n-1}$ imata isti polmer $1$. Integrirana vrsta $\sum \frac{x^{n+1}}{n+1}$ prav tako, a se v točki $x = -1$ obnaša drugače kot prvotna. Kako in zakaj to ni v nasprotju z izrekom?
---
Pri $x = -1$ vrsta $\sum (-1)^n$ divergira (členi ne gredo proti $0$), integrirana pa je alternirajoča harmonična in konvergira. Izrek o členskem integriranju ohranja **polmer**, o krajiščih pa ne govori. Deljenje z $n + 1$ člene ravno dovolj zmanjša, da se krajišče lahko »popravi«.
:::

**7. Zakaj sinusi in kosinusi.** Potenčna vrsta dobro opiše gladko funkcijo blizu ene točke. Napetost stikala ni gladka, je pa periodična, zato so naravni gradniki nihanja s periodo $T$. Pišemo $\omega_0 = \frac{2\pi}{T}$ (**osnovna krožna frekvenca**); člen s krožno frekvenco $n\omega_0$ imenujemo **$n$-ti harmonik**. Ključ je **ortogonalnost**: integral produkta dveh različnih funkcij iz družine $1, \cos n\omega_0 t, \sin n\omega_0 t$ čez eno periodo je $0$, medtem ko je

$$\int_0^T \cos^2 n\omega_0 t\,dt = \int_0^T \sin^2 n\omega_0 t\,dt = \frac{T}{2}, \quad n \ge 1.$$

To sledi iz formul za produkt, na primer: $2\sin\alpha\sin\beta$ je enako razliki $\cos(\alpha - \beta) - \cos(\alpha + \beta)$. Integral kosinusa čez celo število nihajev je nič.

**8. Koeficienti.**

**Izpeljava.** Naj bo

$$f(t) = \frac{a_0}{2} + \sum_{n=1}^\infty \left(a_n\cos n\omega_0 t + b_n\sin n\omega_0 t\right)$$

in naj vrsta konvergira enakomerno. Pomnožimo z $\sin m\omega_0 t$ (enakomernost se ohrani, ker je sinus omejen) in integriramo členoma čez periodo. Zaradi ortogonalnosti preživi en sam člen: $\int_0^T f\sin m\omega_0 t\,dt = b_m\frac{T}{2}$. Enako gre s kosinusi. Od tod **Fourierovi koeficienti**:

$$a_n = \frac{2}{T}\int_0^T f(t)\cos n\omega_0 t\,dt$$

$$b_n = \frac{2}{T}\int_0^T f(t)\sin n\omega_0 t\,dt$$

**Definicija.** **Fourierova vrsta** integrabilne $T$-periodične funkcije $f$ je vrsta s temi koeficienti. Definirana je vedno; ali konvergira k $f$, je ločeno vprašanje. Integriraš lahko čez katerokoli celo periodo.

Dve bližnjici: soda funkcija ima vse $b_n = 0$, liha vse $a_n = 0$. Člen $\frac{a_0}{2}$ je **povprečje** funkcije. *Hitri preizkus: kolikšno je povprečje napetosti stikala?* Polovico časa $24\,\mathrm{V}$, polovico $0$, torej $12\,\mathrm{V}$.

**Kompleksni zapis.** Z Eulerjevo formulo $e^{i\varphi} = \cos\varphi + i\sin\varphi$ se vrsta skrči v $\sum_{n=-\infty}^\infty \gamma_n e^{in\omega_0 t}$, kjer je

$$\gamma_n = \frac1T\int_0^T f(t)e^{-in\omega_0 t}\,dt.$$

Za $n \ge 1$ je $\gamma_n = \frac{a_n - ib_n}{2}$. Ta oblika vodi naravnost k Fourierovi transformaciji.

**9. Kdaj in kam vrsta konvergira.** Funkcija je **odsekoma gladka**, če na periodi z izjemo končno mnogo točk obstaja zvezen odvod, v izjemnih točkah pa imata $f$ in $f'$ končni levo in desno limito.

**Izrek (Dirichlet).** Fourierova vrsta $T$-periodične odsekoma gladke funkcije konvergira v vsaki točki $t$, in sicer k

$$\frac{f(t^-) + f(t^+)}{2}.$$

Kjer je $f$ zvezna, je vsota enaka $f(t)$; v skoku je vsota **sredina skoka**.

**Izrek (enakomerna konvergenca).** Če je $f$ poleg tega **zvezna** na vsem $\mathbb{R}$, njena Fourierova vrsta konvergira absolutno in enakomerno.

**Dokaz.** Naj bosta $a_n'$, $b_n'$ koeficienta odvoda $f'$. Integracija po delih (robni členi odpadejo, ker je $f$ zvezna in periodična) da $|a_n| = \frac{|b_n'|}{n\omega_0}$ in $|b_n| = \frac{|a_n'|}{n\omega_0}$. Ker je $2xy \le x^2 + y^2$, velja

$$|a_n| + |b_n| \le \frac{1}{n^2\omega_0^2} + \frac{a_n'^2 + b_n'^2}{2}.$$

Vrsta na desni konvergira: prvi del je $\sum\frac{1}{n^2}$, drugi po Besslovi neenakosti (spodaj). Sledi Weierstrassov kriterij; vsota je po Dirichletu $f$. $\square$

Besslova neenakost pravi, da je vsota kvadratov koeficientov omejena z »energijo« funkcije. Za odsekoma zvezne funkcije velja celo enačaj, **Parsevalova enakost**:

$$\frac{2}{T}\int_0^T f(t)^2\,dt = \frac{a_0^2}{2} + \sum_{n=1}^\infty\left(a_n^2 + b_n^2\right)$$

Gladkost se torej prebere iz hitrosti, s katero koeficienti padajo:

| Funkcija | $a_n$, $b_n$ | Enakomerna? |
|---|---|---|
| skok | kot $\frac1n$ | ne |
| oglišče | kot $\frac{1}{n^2}$ | da |
| zvezen $f'$ | vsaj kot $\frac{1}{n^3}$ | da, tudi $f'$ |

:::premisli
Delne vsote Fourierove vrste so zvezne funkcije. Kaj iz izreka v 3. koraku takoj sledi za napetost stikala, še preden izračunaš en sam koeficient?
---
Limita je nezvezna, zato konvergenca **ne more** biti enakomerna. Če bi bila, bi bila vsota zveznih funkcij zvezna. V bližini preklopa zato pri vsaki delni vsoti ostane napaka, ki je ne odpraviš z dodajanjem členov.
:::

**10. Odgovor na izpitno nalogo.** Perioda je $T = 2\,\mathrm{ms}$, $\omega_0 = 1000\pi\,\mathrm{s^{-1}}$, napetost je $u = U = 24\,\mathrm{V}$ na prvi polovici periode in $0$ na drugi. Odstopanje od povprečja, $u - 12$, je liha funkcija ($12$ po preklopu navzgor, $-12$ pred njim), zato so vsi $a_n$ z $n \ge 1$ enaki $0$. Za sinuse velja

$$b_n = \frac{2U}{T}\int_0^{T/2}\sin n\omega_0 t\,dt = \frac{U}{n\pi}\left(1 - (-1)^n\right).$$

Sodi harmoniki izginejo, lihi imajo $b_n = \frac{2U}{n\pi}$:

$$u(t) = 12 + \frac{48}{\pi}\sum_{n\ \text{lih}}\frac{\sin n\omega_0 t}{n}$$

(a) Povprečje je $12\,\mathrm{V}$. (b) Pri $500\,\mathrm{Hz}$ je amplituda $\frac{48}{\pi} = 15{,}3\,\mathrm{V}$, pri $1500\,\mathrm{Hz}$ pa $\frac{16}{\pi} = 5{,}09\,\mathrm{V}$. (c) Ob preklopu so vsi sinusi $0$, vrsta da $12\,\mathrm{V}$, sredino skoka. (d) Zaradi neenakomerne konvergence delne vsote ob skoku »prestrelijo«. To je **Gibbsov pojav**: vrh se z več členi približuje preklopu, njegova višina pa ostane pri približno $9\,\%$ skoka, tu okoli $26{,}1\,\mathrm{V}$.

:::risba graf
opis: Napetost stikala, ki je 24 V med 0 in 1 ms ter 0 V med 1 in 2 ms (siva črtkana), in delna vsota Fourierove vrste (modra) z izbranim številom lihih harmonikov: {N}. V aplikaciji število harmonikov spreminjaš z drsnikom. Vrh ob preklopu ostaja nad 24 V.
x: 0 .. 2 | 0,5 | t [ms]
y: -4 .. 28 | 4 | u [V]
drsnik: N | 1 .. 6 | 1 | 3 | število lihih harmonikov
črta: 0; 24 -> 1; 24 -> 1; 0 -> 2; 0 | siva črtkano
f: 12 + 48/pi*(sin(pi*x) + min(1; max(0; N-1))*sin(3*pi*x)/3 + min(1; max(0; N-2))*sin(5*pi*x)/5 + min(1; max(0; N-3))*sin(7*pi*x)/7 + min(1; max(0; N-4))*sin(9*pi*x)/9 + min(1; max(0; N-5))*sin(11*pi*x)/11) | modra
točka: 1; 12 | sredina skoka | desno
podnapis: Delna vsota s številom lihih harmonikov N = {N}
:::

Premikaj drsnik in glej dve mesti hkrati: sredino ravnega dela, kjer se valovanje umirja, in vrh tik ob preklopu, ki se zoži, a ne zniža pod $26\,\mathrm{V}$.

V naslednji skici ločiš obe vrsti konvergence. Najprej izberi točko in povečuj število harmonikov, dokler napaka v njej ne pade v pas. Nato točko približaj preklopu in poglej, koliko harmonikov zdaj potrebuješ. Nazadnje preklopi na dvig odmikača (dela stroja, ki odpira ventil; Primer 3). Ta funkcija je zvezna in ima oglišče. Poišči $N$, pri katerem je v pasu cel graf.

:::skica enakomernost/pas
opis: Interaktivna skica. Okoli napetosti stikala 24 V in 0 V je pas s polovično širino 1 V, vanj rišemo delno vsoto s tremi lihimi harmoniki. V izbrani točki 0,2 ms je napaka 1,8 V in z več harmoniki pade v pas, največja napaka blizu preklopa pa ostane 12 V. Pri zveznem dvigu odmikača od 15 harmonikov naprej v pasu 0,25 mm leži cel graf. Učenec spreminja število harmonikov, točko in funkcijo.
:::

**11. Ko periode ni: Fourierova transformacija.** Če stikalo vklopi samo enkrat, se napetost ne ponavlja. Tak sunek si predstavljamo kot periodično funkcijo, ki ji perioda $T$ raste čez vse meje. Razmik med harmoniki $\omega_0 = \frac{2\pi}{T}$ se tedaj krči, namesto posameznih frekvenc dobimo zvezen spekter, vsota preide v integral.

**Definicija.** **Fourierova transformacija** absolutno integrabilne funkcije $f$ na $\mathbb{R}$ (to pomeni $\int_{-\infty}^\infty|f(t)|\,dt < \infty$) je

$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt.$$

**Izrek (obratna formula).** Če je $f$ absolutno integrabilna in na vsakem končnem intervalu odsekoma gladka, je

$$\frac{f(t^-) + f(t^+)}{2} = \frac{1}{2\pi}\lim_{W \to \infty}\int_{-W}^W F(\omega)e^{i\omega t}\,d\omega.$$

To je Dirichletov izrek brez periode: tudi tu v skoku dobimo sredino.

Zgled: en sam sunek $24\,\mathrm{V}$, dolg $t_0 = 1\,\mathrm{ms}$. Za $\omega \ne 0$ je $F(\omega) = U\frac{1 - e^{-i\omega t_0}}{i\omega}$, zato je

$$|F(\omega)| = \frac{2U}{|\omega|}\left|\sin\frac{\omega t_0}{2}\right|.$$

Pri $\omega = 1000\pi\,\mathrm{s^{-1}}$ je to $\frac{48}{1000\pi} = 0{,}0153\,\mathrm{V\,s}$. Kompleksni koeficient periodične napetosti pri isti frekvenci je po velikosti $\frac{b_1}{2} = 7{,}64\,\mathrm{V}$, kar je natanko $\frac{1}{T}|F(\omega_0)|$. Splošno velja $\gamma_n = \frac{1}{T}F(n\omega_0)$, če je $F$ transformacija ene same periode (zunaj nje vzamemo $0$): koeficienti vrste so njene vrednosti, vzete na razdalji $\omega_0$, pomnožene z $\frac1T = \frac{\omega_0}{2\pi}$. Od tod faktor $\frac{1}{2\pi}$ v obratni formuli.

## Rešeni primeri

### Primer 1 (lažji): sedanja vrednost rastoče rente

Pokojninski sklad obljubi večno rento: ob koncu prvega leta izplača $100\,€$, ob koncu drugega $200\,€$, ob koncu $n$-tega $100n\,€$. Letna obrestna mera je $5\,\%$. Sedanja vrednost izplačila je znesek, ki bi ga morali vložiti danes, da bi z obrestmi zrasel v to izplačilo; izplačilo čez $n$ let zato pomnožimo z $x^n$, kjer je $x = \frac{1}{1{,}05}$. Ali je skupna sedanja vrednost končna in kolikšna je?

**Podatki:** izplačila $100n\,€$ za $n = 1, 2, 3, \dots$, obrestna mera $5\,\%$, $x = \frac{1}{1{,}05}$
**Iščemo:** konvergenčni polmer vrste $\sum n x^n$ in vsoto $S = 100\sum_{n=1}^\infty n x^n$

:::formula
$R = \lim\left|\frac{c_n}{c_{n+1}}\right|$; $\sum_{n=1}^\infty n x^{n-1} = \frac{1}{(1-x)^2}$ za $|x| < 1$
:::

**Rešitev:**

1. Koeficienti so $c_n = n$, zato je $R = \lim \frac{n}{n+1} = 1$.
2. Naš $x = \frac{1}{1{,}05} \approx 0{,}952$ leži znotraj konvergenčnega intervala, vsota je končna.
3. Odvajano geometrijsko vrsto pomnožimo z $x$, da se potenca ujame: $\sum_{n=1}^\infty n x^n = \frac{x}{(1 - x)^2}$.
4. Ulomek razširimo z $1{,}05^2$, ker se tako znebimo dvojnega ulomka: $\frac{x}{(1-x)^2} = \frac{1{,}05}{(1{,}05 - 1)^2}$.
5. Vstavimo: $\frac{1{,}05}{0{,}05^2} = 420$, torej $S = 100 \cdot 420 = 42000\,€$.
6. Odgovor: čeprav izplačila rastejo čez vse meje, je njihova skupna sedanja vrednost $42\,000\,€$. Pri obrestni meri $0\,\%$ bi bil $x = 1$, krajišče intervala, in vsota ne bi bila končna.

### Primer 2: temperatura v hranilniku toplote

Hranilnik tople vode se med odvzemom enakomerno ohlaja: $\vartheta(t) = 62 - 2t$ (v $\mathrm{°C}$, $t$ v urah) za $0 < t < 6$. Nato ga toplotna črpalka zelo hitro segreje nazaj na $62\,\mathrm{°C}$ in cikel se ponovi. Razvij temperaturo v Fourierovo vrsto in povej, katero vrednost da vrsta ob $t = 0$.

**Podatki:** $\vartheta(t) = 62 - 2t$ za $0 < t < 6$, perioda $T = 6\,\mathrm{h}$, $\omega_0 = \frac{\pi}{3}\,\mathrm{h^{-1}}$
**Iščemo:** koeficiente $a_0$, $a_n$, $b_n$ in vsoto vrste pri $t = 0$

:::formula
$a_n = \frac2T\int_0^T \vartheta\cos n\omega_0 t\,dt$; $b_n = \frac2T\int_0^T \vartheta\sin n\omega_0 t\,dt$; v skoku je vsota $\frac{\vartheta(t^-) + \vartheta(t^+)}{2}$
:::

**Rešitev:**

1. Povprečje linearne funkcije je sredina med krajnima vrednostma: $\frac{a_0}{2} = \frac{62 + 50}{2} = 56$.
2. Odstopanje $\vartheta - 56 = 6 - 2t$ je liho glede na sredino periode $t = 3$. Kosinusi $\cos n\omega_0 t$ so glede nanjo sodi, zato je $a_n = 0$ za $n \ge 1$.
3. Konstanta k $b_n$ ne prispeva, ostane $b_n = \frac{2}{6}\int_0^6 (-2t)\sin n\omega_0 t\,dt$.
4. Po delih: robni člen je $-\frac{t\cos n\omega_0 t}{n\omega_0}$ med $0$ in $6$, preostali integral kosinusa čez cele periode pa je $0$. Zato je $\int_0^6 t\sin n\omega_0 t\,dt = -\frac{6}{n\omega_0}$, kar je $-\frac{18}{n\pi}$.
5. Sledi $b_n = -\frac23 \cdot \left(-\frac{18}{n\pi}\right) = \frac{12}{n\pi}$.
6. Vrsta:

   $$\vartheta(t) = 56 + \frac{12}{\pi}\sum_{n=1}^\infty \frac{1}{n}\sin\frac{n\pi t}{3}$$

   Prvi harmonik ima amplitudo $\frac{12}{\pi} = 3{,}82\,\mathrm{°C}$.
7. Ob $t = 0$ temperatura skoči s $50$ na $62\,\mathrm{°C}$. Vsota vrste je $\frac{50 + 62}{2} = 56\,\mathrm{°C}$.
8. Odgovor: vrsta ima samo sinuse z amplitudami $\frac{12}{n\pi}\,\mathrm{°C}$; ob dogrevanju da $56\,\mathrm{°C}$, čeprav gre temperatura skozi to vrednost le za hip. Koeficienti padajo kot $\frac1n$, kot se za skok spodobi.

### Primer 3 (težji): dvig odmikača

Odmikač je plošča z oblikovanim robom na vrteči se gredi; rob med vrtenjem dviga ventil. Pri zasuku $\varphi$ je dvig $h(\varphi) = 9\left(\frac{\varphi}{\pi}\right)^2$ v milimetrih za $-\pi \le \varphi \le \pi$, naprej se periodično ponavlja. (a) Razvij $h$ v Fourierovo vrsto. (b) Dokaži, da konvergira enakomerno. (c) Koliko harmonikov zagotovo zadošča, da je napaka povsod največ $0{,}01\,\mathrm{mm}$? (d) Iz vrste izračunaj $\sum_{n=1}^\infty \frac{1}{n^2}$.

**Podatki:** $h(\varphi) = 9\left(\frac{\varphi}{\pi}\right)^2\,\mathrm{mm}$ na $[-\pi, \pi]$, perioda $2\pi$, dopustna napaka $0{,}01\,\mathrm{mm}$
**Iščemo:** Fourierovo vrsto, dokaz enakomernosti, število harmonikov $N$ in vsoto $\sum\frac{1}{n^2}$

:::formula
$a_n = \frac{2}{\pi}\int_0^\pi h\cos n\varphi\,d\varphi$ (soda funkcija); $|u_n| \le M_n$, $\sum M_n < \infty$; $\sum_{n > N}\frac{1}{n^2} < \frac1N$
:::

**Rešitev:**

1. Funkcija je soda, zato je $b_n = 0$. Povprečje: $\frac{a_0}{2} = \frac{1}{\pi}\int_0^\pi \frac{9\varphi^2}{\pi^2}\,d\varphi = 3$.
2. Dvakrat po delih: $\int_0^\pi \varphi^2\cos n\varphi\,d\varphi = \frac{2\pi(-1)^n}{n^2}$. Pri prvem koraku robni člen odpade zaradi $\sin n\pi = 0$, pri drugem ostane $\cos n\pi = (-1)^n$.
3. Skupaj je

   $$a_n = \frac{2}{\pi} \cdot \frac{9}{\pi^2} \cdot \frac{2\pi(-1)^n}{n^2} = \frac{36(-1)^n}{\pi^2n^2}$$

4. (a) Dvig je $h = 3 + \frac{36}{\pi^2}\sum \frac{(-1)^n}{n^2}\cos n\varphi$, kjer seštevamo od $n = 1$; prvi harmonik ima amplitudo $\frac{36}{\pi^2} = 3{,}65\,\mathrm{mm}$.
5. (b) Velja

   $$\left|\frac{36(-1)^n}{\pi^2n^2}\cos n\varphi\right| \le \frac{36}{\pi^2n^2} = M_n$$

   in $\sum M_n$ konvergira. Po Weierstrassovem kriteriju je konvergenca enakomerna na $\mathbb{R}$. Ker je $h$ zvezna in odsekoma gladka, je vsota povsod $h$.
6. (c) Ker je $\frac{1}{n^2} < \frac{1}{n-1} - \frac1n$, se pri seštevanju od $N + 1$ naprej sosednji členi pokrajšajo in ostane $\sum_{n > N}\frac{1}{n^2} < \frac1N$. Ostanek po $N$ členih je največ $\frac{36}{\pi^2}\sum_{n > N}\frac{1}{n^2} < \frac{36}{\pi^2N}$. Pogoj $\frac{36}{\pi^2N} \le 0{,}01$ da $N \ge \frac{3600}{\pi^2} = 364{,}8$, torej $N = 365$.
7. (d) V točki $\varphi = \pi$ je $\cos n\pi = (-1)^n$, predznaka se pokrajšata: $9 = 3 + \frac{36}{\pi^2}\sum\frac{1}{n^2}$.
8. Od tod $\sum_{n=1}^\infty\frac{1}{n^2} = \frac{6\pi^2}{36} = \frac{\pi^2}{6}$.
9. Odgovor: vrsta iz 4. koraka konvergira enakomerno, $365$ harmonikov zagotovi natančnost $0{,}01\,\mathrm{mm}$ pri vsakem zasuku, vsota obratnih kvadratov je $\frac{\pi^2}{6}$. Počasno padanje $\frac{1}{n^2}$ izda oglišče dviga pri $\varphi = \pi$, kjer bi ventil v stroju sunkovito spremenil smer gibanja.

### Primer 4 – zdaj ti: ubrana struna

Struno dolžine $l$ na sredini odmaknemo za $4\,\mathrm{mm}$ in spustimo. Začetna oblika je trikotnik: od konca do sredine odmik raste enakomerno, nato enako pada. Struna je na koncih vpeta, zato obliko liho nadaljujemo s periodo $2l$ in razvijemo po sinusih $\sin\frac{n\pi x}{l}$. Kolikšni sta amplitudi osnovnega nihanja ($n = 1$) in tretjega harmonika?

**Podatki:** višina trikotnika $H = 4\,\mathrm{mm}$ na sredini, vpeta konca, perioda razširitve $2l$
**Iščemo:** $b_1$ in $b_3$

:::formula
$b_n = \frac{2}{l}\int_0^l y(x)\sin\frac{n\pi x}{l}\,dx$; za trikotnik $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$
:::

**Rešitev:**

1. Liha razširitev ima samo sinuse; integral čez periodo $2l$ je dvakratnik integrala od $0$ do $l$.
2. Trikotnik je simetričen glede na sredino. Pri sodih $n$ je sinus glede na sredino lih, zato so sodi koeficienti $0$.
3. Pri lihih $n$ integriramo $y = \frac{2Hx}{l}$ od $0$ do $\frac{l}{2}$ in rezultat podvojimo. Po delih dobimo $b_n = \frac{8H}{\pi^2n^2}\sin\frac{n\pi}{2}$.
4. Vstavi $n = 1$ in $n = 3$ ter primerjaj velikosti.

:::premisli
Koliko sta $b_1$ in $b_3$ v milimetrih in kaj pomeni predznak?
---
$b_1 = \frac{32}{\pi^2} = 3{,}24\,\mathrm{mm}$ in $b_3 = -\frac{32}{9\pi^2} = -0{,}360\,\mathrm{mm}$. Tretji harmonik je devetkrat manjši od osnovnega. Na sredini strune je $\sin\frac{3\pi}{2} = -1$, zato negativni koeficient tam da odmik navzgor: tretji harmonik se prišteje k osnovnemu in izostri vrh trikotnika.
:::

## Pogoste napake

- **»V vsaki točki konvergira, torej konvergira enakomerno.«** Študent preveri limito pri fiksnem $x$ in se ustavi. Pri $x^n$ na $[0, 1)$ je limita v vsaki točki $0$, supremum napake pa ves čas $1$. Vedno oceni $\sup|f_n - f|$, torej najslabši $x$ pri danem $n$.
- **Krajišča brez preverjanja.** Iz $R = 3$ in središča $2$ sledi samo odprti interval $(-1, 5)$. Kvocientni kriterij da v krajiščih $1$ in ne odloči ničesar. Vsako krajišče vstavi in obravnavaj kot številsko vrsto.
- **V skoku vrsta »vzame« vrednost funkcije.** Vrsta sploh ne ve, kako smo definirali $f$ v eni sami točki, saj ena točka integrala ne spremeni. Vsota je sredina med levo in desno limito.
- **Pozabljena polovica pri $a_0$.** Formula z $\frac2T$ da pri $n = 0$ dvakratnik povprečja. V vrsti zato stoji $\frac{a_0}{2}$. Preveri: konstantni člen mora ležati med najmanjšo in največjo vrednostjo funkcije.
- **Napačna perioda.** Koeficientov s $\frac1\pi$ in $\cos nx$ ne smeš uporabiti pri periodi $6\,\mathrm{h}$. Najprej zapiši $T$ in $\omega_0 = \frac{2\pi}{T}$, šele nato integriraj.

## Povzetek

- **Enakomerna konvergenca**: $\sup_{x}|f_n(x) - f(x)| \to 0$; en $N$ velja za vse $x$. Limita zveznih funkcij je potem zvezna.
- **Weierstrassov kriterij**: iz $|u_n(x)| \le M_n$ in $\sum M_n < \infty$ sledi absolutna in enakomerna konvergenca.
- **Konvergenčni polmer** potenčne vrste, če limita obstaja:

$$R = \lim\left|\frac{c_n}{c_{n+1}}\right|$$

- **Krajišči** $x_0 \pm R$ preverimo posebej; znotraj intervala odvajamo in integriramo členoma.
- **Fourierova koeficienta** za periodo $T$ in $\omega_0 = \frac{2\pi}{T}$:

$$a_n = \frac2T\int_0^T f\cos n\omega_0 t\,dt$$

$$b_n = \frac2T\int_0^T f\sin n\omega_0 t\,dt$$

- **Dirichletov izrek**: pri odsekoma gladki funkciji je vsota $\frac{f(t^-) + f(t^+)}{2}$.
- **Gladkost**: skok da koeficiente $\frac1n$ in Gibbsov pojav, oglišče $\frac{1}{n^2}$ in enakomerno konvergenco.
- **Fourierova transformacija** $F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt$ prevzame vlogo koeficientov, kadar funkcija ni periodična.

## Za izpit

Znati moraš povedati:

- definiciji konvergence po točkah in enakomerne konvergence ter razliko v vrstnem redu izbire $N$ in $x$,
- izrek o zveznosti enakomerne limite in Weierstrassov kriterij, oba z dokazom,
- izrek o konvergenčnem polmeru z dokazom (primerjava z geometrijsko vrsto),
- izpeljavo Fourierovih koeficientov iz ortogonalnosti in vlogo enakomerne konvergence v njej,
- Dirichletov izrek s pogoji in vrednostjo v skoku,
- izrek o enakomerni konvergenci Fourierove vrste zvezne odsekoma gladke funkcije ter Parsevalovo enakost,
- definicijo Fourierove transformacije in njeno zvezo s kompleksnimi koeficienti.

### Naloga 1

Navitje motorja iz uvoda ima upornost $R_0 = 2\,\Omega$ in induktivnost $L = 4\,\mathrm{mH}$. Tok ustreza enačbi $L\,i' + R_0 i = u(t)$, kjer je $u$ napetost stikala ($24\,\mathrm{V}$ eno milisekundo, $0$ naslednjo). (a) S Fourierovo vrsto določi periodični (ustaljeni) tok. (b) Izračunaj povprečni tok ter amplitudi pri $500\,\mathrm{Hz}$ in $1500\,\mathrm{Hz}$. (c) Dokaži, da vrsta za tok konvergira enakomerno, in pojasni, kaj to pove o toku ob preklopu.

**Rešitev:**

1. Iz razlage: $u = 12 + \sum_{n\ \text{lih}} \frac{48}{n\pi}\sin n\omega_0 t$, $\omega_0 = 1000\pi\,\mathrm{s^{-1}}$.
2. Enačba je linearna, zato odziv na vsak člen poiščemo posebej. Na konstantnih $12\,\mathrm{V}$ je odziv $\frac{12}{2} = 6\,\mathrm{A}$.
3. Za desno stran $\sin n\omega_0 t$ vzamemo nastavek $\alpha\sin n\omega_0 t + \beta\cos n\omega_0 t$. Primerjava koeficientov da $R_0\alpha - n\omega_0L\beta = 1$ in $R_0\beta + n\omega_0L\alpha = 0$.
4. Rešitev sistema: $\alpha = \frac{R_0}{Z_n^2}$, $\beta = -\frac{n\omega_0L}{Z_n^2}$, kjer je $Z_n = \sqrt{R_0^2 + (n\omega_0L)^2}$. Amplituda odziva je $\sqrt{\alpha^2 + \beta^2} = \frac{1}{Z_n}$.
5. (a) Tok je $i(t) = 6 + \sum_{n\ \text{lih}} \frac{48}{n\pi}\,w_n(t)$, kjer je $w_n = \frac{R_0\sin n\omega_0 t - n\omega_0L\cos n\omega_0 t}{Z_n^2}$.
6. (b) Za $L = 0{,}004\,\mathrm{H}$ je $\omega_0L = 12{,}57\,\Omega$, zato je

   $$Z_1 = \sqrt{2^2 + 12{,}57^2} = 12{,}7\,\Omega$$

   in

   $$Z_3 = \sqrt{2^2 + 37{,}70^2} = 37{,}8\,\Omega$$

7. Amplitudi: $I_1 = \frac{15{,}28}{12{,}72} = 1{,}20\,\mathrm{A}$ in $I_3 = \frac{5{,}093}{37{,}75} = 0{,}135\,\mathrm{A}$. Povprečni tok je $6\,\mathrm{A}$.
8. (c) Ker je $Z_n \ge n\omega_0L$, so členi po velikosti največ $\frac{48}{\pi\omega_0L} \cdot \frac{1}{n^2}$. Po Weierstrassovem kriteriju konvergira vrsta za $i$ enakomerno, njena vsota je zvezna.
9. Vrsta odvodov ima člene reda $\frac1n$ in ne konvergira enakomerno na okolici preklopa. Enakost $L\,i' + R_0i = u$ zato velja členoma na odsekih med preklopi, kjer je $u$ zvezna.
10. Odgovor: tok niha okoli $6\,\mathrm{A}$ in ob preklopu nima skoka, ima pa oglišče. Navitje tretji harmonik v primerjavi s prvim oslabi še trikrat bolj, zato razmerje amplitud naraste s $3$ na $8{,}9$. Tuljava deluje kot filter.

### Naloga 2

Funkcijo $f(x) = x(\pi - x)$ na $[0, \pi]$ razvij v sinusno vrsto (liha razširitev s periodo $2\pi$). S pomočjo vrste izračunaj $S_3 = \sum_{k=1}^\infty \frac{(-1)^{k+1}}{(2k-1)^3}$ in $S_6 = \sum_{k=1}^\infty \frac{1}{(2k-1)^6}$.

**Rešitev:**

1. $b_n = \frac{2}{\pi}\int_0^\pi x(\pi - x)\sin nx\,dx$.
2. Prvič po delih: robni člen je $0$, ker je $f(0) = f(\pi) = 0$. Ostane $\frac1n\int_0^\pi (\pi - 2x)\cos nx\,dx$.
3. Drugič po delih: robni člen je $0$, ker je $\sin 0 = \sin n\pi = 0$. Ostane $\frac{2}{n^2}\int_0^\pi \sin nx\,dx$, kar je $\frac{2}{n^2} \cdot \frac{1 - (-1)^n}{n}$.
4. $b_n = \frac{4\left(1 - (-1)^n\right)}{\pi n^3}$, torej $\frac{8}{\pi n^3}$ za lihe $n$ in $0$ za sode.
5. Razširitev je zvezna in odsekoma gladka, zato je vsota povsod $f$: $x(\pi - x) = \frac{8}{\pi}\sum_{k=1}^\infty \frac{\sin(2k-1)x}{(2k-1)^3}$ na $[0, \pi]$.
6. Vstavimo $x = \frac{\pi}{2}$, kjer je $\sin\frac{(2k-1)\pi}{2} = (-1)^{k+1}$: $\frac{\pi^2}{4} = \frac{8}{\pi}S_3$, torej $S_3 = \frac{\pi^3}{32} \approx 0{,}969$.
7. Parsevalova enakost za liho funkcijo: $\frac{2}{\pi}\int_0^\pi x^2(\pi - x)^2\,dx = \sum b_n^2$.
8. Integrand je $\pi^2x^2 - 2\pi x^3 + x^4$, integral pa $\frac{\pi^5}{3} - \frac{\pi^5}{2} + \frac{\pi^5}{5} = \frac{\pi^5}{30}$. Leva stran je $\frac{\pi^4}{15}$.
9. Desna stran je $\frac{64}{\pi^2}S_6$, zato $S_6 = \frac{\pi^6}{960} \approx 1{,}0014$.
10. Odgovor: $S_3 = \frac{\pi^3}{32}$, $S_6 = \frac{\pi^6}{960}$. Obe vrednosti sta smiselni: prvi člen je $1$, drugi prispeva $-\frac{1}{27}$ oziroma $\frac{1}{729}$.

### Naloga 3

Programer v knjižnici računa $\frac{1}{1 - x}$ kot delno vsoto $s_N(x) = \sum_{n=0}^N x^n$ z vnaprej določenim številom členov. (a) Natančno navedi in dokaži Weierstrassov kriterij. (b) Utemelji, ali obstaja $N$, ki zagotovi napako pod $10^{-3}$ za vse $x \in [0; 0{,}5]$, in najmanjši tak $N$ poišči. (c) Utemelji, ali tak $N$ obstaja za vse $x \in [0, 1)$.

**Rešitev:**

1. (a) Če je $|u_n(x)| \le M_n$ za vse $x \in D$, vse $n$, in $\sum M_n$ konvergira, potem $\sum u_n$ na $D$ konvergira absolutno in enakomerno.
2. Dokaz: pri vsakem $x$ je vrsta absolutno konvergentna po primerjalnem kriteriju; $s(x)$ naj bo njena vsota. Za vsak $x \in D$ je $|s(x) - s_N(x)| \le \sum_{n > N} M_n$. Za $\varepsilon > 0$ izberemo $N_0$, da je $\sum_{n > N_0}M_n < \varepsilon$. Isti $N_0$ velja za vse $x \in D$, kar je definicija enakomerne konvergence.
3. (b) Na $[0; 0{,}5]$ je $x^n \le 0{,}5^n = M_n$ in $\sum M_n = 2$. Kriterij zagotovi, da skupni $N$ obstaja.
4. Napaka je natanko $\frac{1}{1 - x} - s_N(x) = \frac{x^{N+1}}{1 - x}$ in z $x$ narašča. Največja je pri $x = 0{,}5$: $\frac{0{,}5^{N+1}}{0{,}5} = 0{,}5^N$.
5. $0{,}5^9 = 0{,}001953$ je preveč, $0{,}5^{10} = 0{,}000977$ zadošča. Najmanjši je $N = 10$.
6. (c) Na $[0, 1)$ gre napaka $\frac{x^{N+1}}{1 - x} \to \infty$, ko $x \to 1^-$, pri vsakem fiksnem $N$. Supremum napake je neskončen, zato tak $N$ ne obstaja.
7. Odgovor: na $[0; 0{,}5]$ zadošča $N = 10$; na $[0, 1)$ noben $N$. Vrsta tam konvergira po točkah, a ne enakomerno, zato mora program pri $x$ blizu $1$ uporabiti drugo metodo.

## Drugače: Na sliki

Predstavljaj si graf limitne funkcije kot cesto in okoli nje pas širine $2\varepsilon$. Enakomerna konvergenca pomeni, da od nekega $N$ dalje vsak graf $s_N$ po vsej dolžini ostane v pasu. Pri konvergenci po točkah v vsakem kraju ceste nekoč pride v pas, a noben $N$ ne ustreza celi cesti hkrati.

Spodaj so grafi $x^2$, $x^6$ in $x^{20}$ s pasom višine $0{,}2$ nad ničlo.

:::risba graf
opis: Grafi funkcij x², x⁶ in x²⁰ na intervalu od 0 do 1 ter vodoravna črtkana meja pri 0,2. Višji ko je eksponent, dlje graf ostane pod mejo, a vsak jo pred točko 1 preseže in konča v točki (1, 1).
x: 0 .. 1 | 0,2 | x
y: 0 .. 1 | 0,2 | y
f: x^2 | modra
f: x^6 | zelena
f: x^20 | oranžna debelo
črta: 0; 0,2 -> 1; 0,2 | siva črtkano
napis: 0,45; 0,28 | x^2 | levo
napis: 0,75; 0,3 | x^6 | levo
napis: 0,9; 0,08 | x^20 | levo
:::

Vsak graf pred točko $1$ zapusti pas. Mesto izstopa se pomika v desno, izgine pa nikoli. Ista slika pojasni Gibbsov vrh: tudi ta se ob skoku stiska v vedno ožji prostor, ne da bi se znižal. Če odrežeš okolico težavne točke, na primer ostaneš na $[0; 0{,}9]$, postane konvergenca enakomerna.

## Drugače: Uporaba v stroki

- **Močnostna elektronika.** Razsmerniki sončnih elektrarn in pogoni motorjev napetost sestavljajo iz pravokotnih sunkov. Harmoniki grejejo navitja in motijo omrežje, zato načrtovalec izračuna $b_n$ in izbere trenutke preklopov ali tuljavo, ki jih oslabi.
- **Strojništvo.** Sila neuravnoteženega ali batnega stroja je periodična. Če se kateri od harmonikov $n\omega_0$ približa lastni frekvenci konstrukcije, ta zaniha, čeprav je osnovna frekvenca varno daleč.
- **Energetika.** Dnevno porabo električne energije opišejo povprečje ter harmoniki s periodami $24\,\mathrm{h}$, $12\,\mathrm{h}$ in $8\,\mathrm{h}$; nekaj koeficientov nadomesti dolgo tabelo in pomaga pri napovedi.
- **Finančna matematika.** Potenčna vrsta, katere koeficient $c_n$ je verjetnost $n$ škodnih dogodkov, je rodovna funkcija. Njen odvod pri $x = 1$ da pričakovano število dogodkov, če vrsta tam konvergira.
- **Numerično računanje.** Knjižnice argument najprej prevedejo na majhen interval, kjer ena sama ocena ostanka zagotovi natančnost za vse vhode.

## Drugače: Bolj natančno

**Cauchy-Hadamardova formula.** Polmer vedno obstaja, tudi če limita kvocientov ne: $\frac1R = \limsup\sqrt[n]{|c_n|}$, z dogovorom $\frac10 = \infty$ in $\frac1\infty = 0$. Pri $\sum 2^nx^{2n}$ manjkajo lihe potence in kvocientov sploh ne moremo zapisati; formula da $\frac1R = \sqrt2$.

**Kompleksni pogled.** Funkcija $\frac{1}{1 + x^2}$ je gladka na vsem $\mathbb{R}$, njena vrsta okoli $0$ pa ima polmer le $1$. Razlog sta točki $\pm i$ v kompleksni ravnini, kjer je imenovalec nič: polmer je razdalja od središča do najbližje singularnosti.

**Abelov izrek.** Če potenčna vrsta konvergira še v krajišču, je njena vsota tam z ustrezne strani zvezna. Zato smemo v $\ln(1 + x) = x - \frac{x^2}{2} + \dots$ vstaviti $x = 1$ in dobimo $\ln 2$.

**Konvergenca v povprečju.** Delna vsota $s_N$ Fourierove vrste je med vsemi trigonometričnimi polinomi stopnje $N$ najboljši približek v smislu $\int_0^T|f - s_N|^2\,dt$; je pravokotna projekcija na končno razsežen prostor. Parsevalova enakost pove, da gre ta napaka proti $0$ za vsako funkcijo z integrabilnim kvadratom, torej tudi za napetost stikala, čeprav supremum napake ob skoku ne gre proti $0$. Zveznost sama pa za konvergenco po točkah ne zadošča: obstajajo zvezne periodične funkcije, katerih Fourierova vrsta v kakšni točki divergira.

## Preveri se

? Graf kaže eno periodo napetosti na izhodu digitalnega vezja, ki se nato periodično ponavlja. Katero vrednost v voltih da njena Fourierova vrsta v trenutku $t = 2\,\mathrm{ms}$?
:::risba graf
opis: Napetost v odvisnosti od časa v milisekundah. Od 0 do 2 ms je stalna 1 V, v trenutku 2 ms skoči na 5 V in je do 4 ms stalna.
x: 0 .. 4 | 1 | t [ms]
y: 0 .. 6 | 1 | u [V]
črta: 0; 1 -> 2; 1 | modra debelo
črta: 2; 5 -> 4; 5 | modra debelo
črta: 2; 1 -> 2; 5 | siva črtkano
:::
= 3 | 0
~ 5 | To je desna limita. Vrsta v skoku ne izbere ene strani, ampak da sredino.
~ 1 | To je leva limita. Vrsta v skoku upošteva obe strani enako.
~ 4 | To je velikost skoka $5 - 1$, ne sredina med vrednostma.
> Po Dirichletovem izreku je vsota v skoku $\frac{1 + 5}{2} = 3\,\mathrm{V}$.

? Napetost na kondenzatorju po času $t$ pade na delež $e^{-t/\tau}$. Oceni ta delež pri $t = 0{,}2\tau$ s prvimi tremi členi potenčne vrste za $e^{x}$. Vpiši decimalno število na dve decimalki.
= 0,82 | 0,005
~ 0,80 | Vzel si samo dva člena, $1 - 0{,}2$. Tretji člen prispeva še $\frac{0{,}2^2}{2}$.
~ 1,22 | Vstavil si $x = 0{,}2$ namesto $x = -0{,}2$; delež bi rasel.
~ 0,84 | Pozabil si na $2!$ v imenovalcu tretjega člena.
> $e^{-0{,}2} \approx 1 - 0{,}2 + \frac{0{,}2^2}{2} = 0{,}82$. Natančna vrednost je $0{,}8187$.

? Zakaj Fourierova vrsta pravokotne napetosti ne more konvergirati enakomerno?
- Ker koeficienti ne gredo proti $0$.
~ Gredo, in sicer kot $\frac1n$. Težava je v tem, da padajo prepočasi.
+ Ker so delne vsote zvezne, limitna funkcija pa ima skok.
- Ker v točki skoka vrsta divergira.
~ V skoku konvergira, in to k sredini skoka. Konvergenca po točkah velja povsod.
- Ker periodična funkcija nikoli nima enakomerno konvergentne vrste.
~ Dvig odmikača iz Primera 3 je periodičen, njegova vrsta pa konvergira enakomerno.
> Enakomerna limita zveznih funkcij je zvezna. Limita s skokom zato izključuje enakomerno konvergenco.

? Potenčna vrsta ima konvergenčno območje natanko $[1, 5)$. Katera je lahko?
- $\sum_{n=1}^\infty \frac{(x - 3)^n}{2^n}$
~ Središče in polmer sta prava, a pri $x = 1$ dobimo $\sum(-1)^n$, ki divergira. Območje je $(1, 5)$.
+ $\sum_{n=1}^\infty \frac{(x - 3)^n}{n\,2^n}$
- $\sum_{n=1}^\infty \frac{(x - 3)^n}{n^2\,2^n}$
~ Pri $x = 5$ nastane $\sum\frac{1}{n^2}$, ki konvergira. Območje vsebuje obe krajišči.
- $\sum_{n=1}^\infty \frac{(x + 3)^n}{n\,2^n}$
~ Središče te vrste je $-3$, ne $3$. Predznak v oklepaju je obrnjen.
> Središče je $3$, polmer $2$. Pri $x = 5$ je vrsta harmonična (divergira), pri $x = 1$ alternirajoča harmonična (konvergira).

? Inženir analizira štiri periodične signale naprav. Razvrsti jih od tistega, ki mu harmoniki padajo najpočasneje, do tistega, ki mu padajo najhitreje.
1. pravokotna napetost stikala (skoki)
2. trikotni tok skozi navitje (zvezen, z oglišči)
3. pomik iz samih zlepljenih parabol, kot $x(\pi - x)$ z liho razširitvijo (zvezen tudi odvod)
4. čisti sinusni zvok glasbenih vilic
> Skok da $\frac1n$, oglišče $\frac{1}{n^2}$, skok šele v drugem odvodu $\frac{1}{n^3}$. Čisti sinus ima en sam harmonik, vsi nadaljnji koeficienti so $0$.

:::simboli
f | funkcija, ki jo razvijamo; limitna funkcija | |
f_n | $n$-ta funkcija zaporedja | |
u_n | $n$-ti člen vrste funkcij | |
x | spremenljivka; v Primeru 1 diskontni faktor | |
t | čas | | s
D | množica, na kateri opazujemo konvergenco | |
s | vsota vrste | |
s_N | delna vsota | s_N = \sum_{n \le N} u_n | | vsota členov do $N$
N | število členov ali meja za indeks | |
n, m | naravna indeksa | |
a, b | točki na osi (krajišči intervala) | |
\varepsilon | dopustna napaka | | | poljubno majhna, pozitivna
M_n | zgornja meja za velikost $n$-tega člena | | | neodvisna od $x$
K | zgornja meja členov konvergentne vrste | |
c_n | koeficient potenčne vrste | c_n = \frac{f^{(n)}(x_0)}{n!} |
c_{n+1} | naslednji koeficient potenčne vrste | |
x_0 | središče potenčne vrste | |
R_0 | upornost navitja | | Ω
L | induktivnost navitja | | H
Z_n, Z_1, Z_3 | impedanca navitja pri $n$-tem harmoniku | Z_n = \sqrt{R_0^2 + (n\omega_0L)^2} | Ω
w_n | delež $n$-tega harmonika v toku | |
\alpha, \beta | koeficienta nastavka v Nalogi 1; kota v formuli za produkt | |
r | polmer manjšega zaprtega intervala | | | $0 < r < R$
\rho | razdalja točke konvergence od središča | \rho = \lvert x_1 - x_0 \rvert |
R | konvergenčni polmer | R = \lim\left\lvert\frac{c_n}{c_{n+1}}\right\rvert |
T | perioda | T = \frac{2\pi}{\omega_0} | s
\omega_0 | osnovna krožna frekvenca | \omega_0 = \frac{2\pi}{T} | s^{-1}
a_0 | dvakratnik povprečja funkcije | a_0 = \frac2T\int_0^T f\,dt |
a_n | Fourierov koeficient pri kosinusu | |
b_n | Fourierov koeficient pri sinusu | |
a_n', b_n' | Fourierova koeficienta odvoda | |
\gamma_n | kompleksni Fourierov koeficient | \gamma_n = \frac{a_n - ib_n}{2} | | za $n \ge 1$
F | Fourierova transformacija funkcije $f$ | F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt | | enota $f$ krat sekunda
\omega | krožna frekvenca | | s^{-1}
t_0 | dolžina enega sunka | | s | tu $1\,\mathrm{ms}$
W | meja integracije po frekvenci | | s^{-1}
g | vsota vrste odvodov | |
\xi | točka, v kateri vrsta konvergira | |
u | napetost stikala | | V
U | napetost vira | | V | tu $24\,\mathrm{V}$
\vartheta | temperatura v hranilniku | | °C
h | dvig odmikača | | mm
\varphi | zasuk odmikača | | rad
H | odmik strune na sredini | | mm
l | dolžina strune | | m
y | odmik strune | | mm
S | sedanja vrednost rente | | €
\pi | število pi | | | $\pi \approx 3{,}14$
e | Eulerjevo število | | | $e \approx 2{,}718$
i | imaginarna enota; v Nalogi 1 tok | | | $i^2 = -1$
d | oznaka diferenciala v integralu | |
:::

<<RACUN
enako: 1.05/0.05^2 | 420
enako: 100*420 | 42000
odvod: 1/(1-x) | x | 1/(1-x)^2
limita: n/(n+1) | n | oo | 1
limita: (n+1)*3^(n+1)/(n*3^n) | n | oo | 3
vrednost: 48/pi | 15.28
vrednost: 16/pi | 5.093
integral: (62-2*t)/6 | t | 0 | 6 | 56
integral: (62-2*t)*sin(pi*t/3)/3 | t | 0 | 6 | 12/pi
vrednost: 12/pi | 3.82
integral: 9*x^2/pi^3 | x | 0 | pi | 3
integral: x^2*cos(x) | x | 0 | pi | -2*pi
integral: x^2*cos(2*x) | x | 0 | pi | pi/2
vrednost: 36/pi^2 | 3.65
vrednost: 3600/pi^2 | 364.8
vrednost: 32/pi^2 | 3.24
vrednost: 32/(9*pi^2) | 0.360
vrednost: sqrt(4+(4*pi)^2) | 12.72
vrednost: sqrt(4+(12*pi)^2) | 37.75
vrednost: 48/pi/sqrt(4+(4*pi)^2) | 1.20
vrednost: 16/pi/sqrt(4+(12*pi)^2) | 0.135
integral: x*(pi-x)*sin(x) | x | 0 | pi | 4
integral: x^2*(pi-x)^2 | x | 0 | pi | pi^5/30
vrednost: pi^3/32 | 0.969
vrednost: pi^6/960 | 1.0014
vrednost: 0.5^9 | 0.001953
vrednost: 0.5^10 | 0.000977
enako: 1-0.2+0.2^2/2 | 0.82
vrednost: 48/(1000*pi) | 0.0153
vrednost: 24/pi | 7.64
vrednost: 0.01528/0.002 | 7.64
>>
