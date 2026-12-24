---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

*Tovarna porablja $800\,\mathrm{kW}$ pri $\cos\varphi = 0{,}80$ (induktivno). Dobavitelj zaračuna vso jalovo energijo nad mejo, ki ustreza $\cos\varphi = 0{,}95$. Kupujejo še kompresor, katerega motor bo jemal $200\,\mathrm{kW}$. Ali lahko z izbiro motorja odpravijo doplačilo, ne da bi kupili kondenzatorje? Kako velik mora biti motor in kako ga morajo vzbujati?*

S tem, kar veš o asinhronskem motorju, odgovora ni. Asinhronski motor jalovo moč vedno porablja, zato bi račun še povečal. Sinhronski motor pa lahko opravi isto mehansko delo in hkrati jalovo moč oddaja. Kako je to mogoče, pokaže ena sama skica: kazalčni diagram. Nalogo rešimo v Primeru 3.

Ista skica opiše tudi generatorje v hidroelektrarnah in termoelektrarnah. Operater jo potrebuje, ko odloča, koliko delovne in koliko jalove moči naj da stroj, da bo obratovanje varno in poceni.

## Razlaga

### Isti stator, drugačen rotor

Stator sinhronskega stroja je tak kot pri asinhronskem: trifazno navitje, ki s trifaznimi tokovi ustvari vrtilno magnetno polje s sinhronsko vrtilno frekvenco $n_s = f/p$. Vsa razlika je v rotorju.

| Lastnost | Asinhronski | Sinhronski |
|---|---|---|
| Polje rotorja | od induciranih tokov | od enosmernega toka ali trajnih magnetov |
| Vrtilna frekvenca | odvisna od navora | natanko $n_s$ |
| Jalova moč | samo porablja | porablja ali oddaja |
| Zagon na omrežju | sam | potrebuje pomoč |

**Definicija.** **Sinhronski stroj** je izmenični stroj, katerega rotor se v ustaljenem stanju vrti enako hitro kot vrtilno polje statorja:

$$n = n_s = \frac{f}{p}$$

Rotorsko navitje, po katerem teče enosmerni **vzbujalni tok** $I_v$, imenujemo vzbujalno navitje. Rotor hitrih turbogeneratorjev ($p = 1$ ali $2$) je valjast. Počasni hidrogeneratorji imajo veliko polov, ki štrlijo iz rotorja (**izraženi poli**).

### Od transformatorja do inducirane napetosti

V transformatorju pretok niha v času. Tu je pretok pola $\Phi$ stalen, vendar se pol vrti mimo navitja. Za navitje je učinek enak: sklopljeni pretok faze se spreminja sinusno.

**Izpeljava.** Faza ima $N$ zaporednih ovojev. Ker so razporejeni po več utorih, njihov skupni učinek zmanjša **faktor navitja** $k_n < 1$. Sklopljeni pretok je $\Psi = N k_n\Phi\cos\omega t$. Amplituda njegovega odvoda je $\omega N k_n\Phi$, efektivna vrednost pa

$$E = \frac{2\pi f N k_n\Phi}{\sqrt 2} \approx 4{,}44\,f N k_n\Phi$$

Pri stalni vrtilni frekvenci je $E$ odvisna samo od pretoka, torej od vzbujalnega toka. Dokler železo ni nasičeno, velja $E \propto I_v$. Napetost $E$ bi izmerili na odprtih sponkah.

### Kaj doda bremenski tok

Ko po statorju teče tok $I$, tudi ta ustvari vrtilno polje. Vrti se sinhrono z rotorjem in se sešteje z njegovim poljem. Vpliv statorskega polja je **reakcija kotve**. V linearnem stroju ga zapišemo kot padec napetosti, ki je sorazmeren s tokom in ga prehiteva za $90^\circ$. Prištejemo ji še stresanje statorja in obe skupaj opišemo z eno **sinhronsko reaktanco** $X_s$.

Od tu naprej privzamemo naslednje **predpostavke**: ustaljeno simetrično stanje, sinusne količine, valjast rotor, nenasičeno železo ($X_s$ je stalna) in zanemarljiva upornost statorja. Vse napetosti v enačbah so fazne.

Pri generatorju štejemo tok pozitivno, ko teče iz stroja v omrežje. Pri motorju ga štejemo pozitivno, ko teče v stroj. Napetostni enačbi sta

$$\underline E = \underline U + jX_s\underline I \quad \text{(generator)}$$

$$\underline U = \underline E + jX_s\underline I \quad \text{(motor)}$$

Primerjaj z enosmernim strojem: tam je $E = U + RI$ oziroma $U = E + RI$. Oblika je ista, le da se zdaj napetosti seštevajo kot kazalci in da se namesto na upornosti razlika pojavi na reaktanci.

### Kazalčni diagram

**Definicija.** **Kolesni kot** $\delta$ je kot, za katerega kazalec $\underline E$ prehiteva kazalec napetosti na sponkah $\underline U$.

Diagram generatorja narišemo v štirih korakih:

1. $\underline U$ položimo na vodoravno os.
2. Narišemo $\underline I$ pod faznim kotom $\varphi$. Pri induktivnem bremenu zaostaja, torej kaže navzdol.
3. Na konec $\underline U$ pripnemo $jX_s\underline I$, ki je pravokoten na tok in ga prehiteva.
4. Od izhodišča do konca narišemo $\underline E$.

:::risba skica
opis: Kazalčni diagram generatorja v kilovoltih. Napetost U je vodoravna, dolga 6,06. Tok I zaostaja za 37 stopinj. Od konca U gre padec na sinhronski reaktanci, pravokoten na tok, do točke 10,02 in 5,28. Kazalec E sega od izhodišča do te točke, dolg je 11,33 in prehiteva U za 27,8 stopinje.
območje: -0,5; -3,4 .. 11,5; 6,4
puščica: 0; 0 -> 6,06; 0 | U | pod | modra debelo
puščica: 0; 0 -> 3,2; -2,4 | I | pod | oranžna
puščica: 6,06; 0 -> 10,02; 5,28 | jXₛI | desno | zelena
puščica: 0; 0 -> 10,02; 5,28 | E | nad levo | rdeča debelo
napis: 2,6; 0,6 | δ | sredina
napis: 1,9; -0,6 | φ | sredina
podnapis: Generator z induktivnim bremenom (podatki iz Primera 2, napetosti v kV)
:::

Iz diagrama odčitamo komponenti $\underline E$. Padec $X_sI$ je pravokoten na tok, zato je njegov vodoravni del $X_sI\sin\varphi$, navpični pa $X_sI\cos\varphi$:

$$E\cos\delta = U + X_sI\sin\varphi$$

$$E\sin\delta = X_sI\cos\varphi$$

Pri motorju velja $\underline E = \underline U - jX_s\underline I$. Kazalec $\underline E$ zdaj zaostaja za $\underline U$, zato je $\delta < 0$. Pri generatorju pogonski stroj rotor potiska pred skupno polje, pri motorju ga breme zadržuje za njim.

:::premisli
Generator nespremenjene napetosti $U$ najprej napaja induktivno, nato pa kapacitivno breme z enako velikim tokom. V katerem primeru potrebuje večji vzbujalni tok? Nariši oba diagrama, preden odgovoriš.
---
Pri induktivnem. Tok zaostaja, zato ima $jX_s\underline I$ komponento v smeri $\underline U$ in $E$ je velika. Pri kapacitivnem toku je ta komponenta obrnjena nasproti $\underline U$, zato zadošča manjša $E$.
:::

### Moč in kolesni kot

**Izrek.** Pri zgornjih predpostavkah oddaja sinhronski stroj v omrežje delovno in jalovo moč

$$P = \frac{3EU}{X_s}\sin\delta$$

$$Q = \frac{3U(E\cos\delta - U)}{X_s}$$

**Dokaz.** Izberemo $\underline U = U$ in $\underline E = E(\cos\delta + j\sin\delta)$. Iz napetostne enačbe generatorja je

$$\underline I = \frac{\underline E - U}{jX_s} = \frac{E\sin\delta - j(E\cos\delta - U)}{X_s}$$

Navidezna moč treh faz je $\underline S = 3\underline U\,\underline I^*$. S konjugiranim tokom dobimo

$$\underline S = \frac{3U}{X_s}\left[E\sin\delta + j(E\cos\delta - U)\right]$$

Realni del je $P$, imaginarni $Q$. $\blacksquare$

Formuli veljata tudi za motor: pri $\delta < 0$ je $P < 0$, torej stroj delovno moč sprejema. Pazi: pri asinhronskem stroju smo delovno moč šteli obratno, pozitivno za motor. Na diagramu ju kar odčitaš. Navpična komponenta $\underline E$ je merilo za $P$, vodoravna razlika do $\underline U$ pa za $Q$.

Ker smo upornost statorja zanemarili, je elektromagnetni navor $M = P/\Omega_s$ z $\Omega_s = 2\pi n_s$. Največja moč nastopi pri $\delta = 90^\circ$:

$$P_{\max} = \frac{3EU}{X_s}$$

**Stabilnost.** Naj generator teče pri $\delta < 90^\circ$. Če rotor za hip prehiti ravnovesno lego, $\delta$ in električna moč narasteta; večji zavorni navor ga vrne nazaj. Pri $\delta > 90^\circ$ električna moč ob prehitevanju pada, rotor pospešuje naprej in stroj **izpade iz sinhronizma**. Pogoj statične stabilnosti je torej $\mathrm{d}P/\mathrm{d}\delta > 0$. V praksi ostane rezerva, nazivni kolesni kot je precej manjši od $90^\circ$.

Pri preobremenitvi se torej asinhronski motor najprej opazno upočasni, sinhronski pa vrti natanko enako hitro vse do meje, potem pa izpade.

### Obratovanje na togem omrežju

**Definicija.** **Togo omrežje** je omrežje, ki mu posamezen stroj ne more opazno spremeniti niti napetosti niti frekvence: $U$ in $f$ sta stalni.

Generator, ki sam napaja otok, z navorom turbine določa frekvenco in z vzbujanjem napetost. Na togem omrežju sta obe že določeni. Isti ročici zato dobita drug pomen:

- **Navor turbine določa delovno moč.** Če ga povečamo, rotor za hip pospeši, $\delta$ naraste in ustali se pri večji $P$. Vrtilna frekvenca je potem spet $n_s$.
- **Vzbujanje določa jalovo moč.** Delovna moč se ob tem ne spremeni, ker je turbina še vedno ista.

Iz drugega pravila sledi uporabna zveza. Pri stalni $P$ je $E\sin\delta = PX_s/(3U)$ stalna, zato se konec kazalca $\underline E$ ob spremembi vzbujanja premika po vodoravni premici. Ločimo dve stanji:

- **nadvzbujen** stroj, $E\cos\delta > U$: jalovo moč oddaja ($Q > 0$);
- **podvzbujen** stroj, $E\cos\delta < U$: jalovo moč porablja ($Q < 0$).

Izraza veljata enako za generator in motor. Nadvzbujen motor je za omrežje videti kot kondenzator, ki povrhu še opravlja delo.

Preizkusi obe ročici. Najprej zmanjšaj samo vzbujanje, nato povečaj samo moč turbine; na koncu daj moči negativen predznak, da stroj postane motor. Tok je v skici vedno narisan iz stroja v omrežje, zato se takrat obrne v levo.

:::skica sinhronski/rocici
opis: Interaktivna skica. Kazalčni diagram generatorja 20 MVA na togem omrežju: U je 6,06 kV, E 11,33 kV, kolesni kot 27,8 stopinje, moč 16 MW, jalova moč 12 Mvar, tok 1100 A. Drsnika spreminjata moč turbine in vzbujanje. Pri stalni moči se konec kazalca E premika po vodoravnici, pri stalnem vzbujanju po krožnem loku. Če lok vodoravnice ne doseže, stroj izpade.
:::

:::premisli
Napoved: motor poganja stalno breme, vzbujalni tok pa počasi povečujemo od zelo majhnega do zelo velikega. Kako se spreminja statorski tok?
---
Najprej pada, doseže najmanjšo vrednost in nato raste. Delovna komponenta toka je ves čas enaka. Jalova komponenta se od porabe zmanjša na nič (takrat je $\cos\varphi = 1$ in tok najmanjši), nato zraste v drugo smer. Graf ima obliko črke V.
:::

### Sinhronizacija in zagon

Generator smemo priključiti na omrežje, ko je razlika napetosti na odprtem stikalu približno nič. Zato zahtevamo **štiri pogoje**: enako zaporedje faz, enako efektivno vrednost napetosti, enako frekvenco in enako fazno lego. Sicer steče velik izravnalni tok, gred pa dobi navorni sunek.

Motorja ne moremo preprosto priklopiti. Polje pri $50\,\mathrm{Hz}$ in $p = 1$ naredi en obrat v $20\,\mathrm{ms}$. Mirujoči rotor zato dobiva izmenični navor s frekvenco $50\,\mathrm{Hz}$, katerega povprečje je nič. Rešitvi sta dve. V polove vgradimo kratkostično kletko, kakršno ima asinhronski rotor. Z njo motor steče kot asinhronski; blizu $n_s$ vklopimo vzbujanje in rotor **skoči v sinhronizem**. Druga pot je frekvenčni pretvornik, ki frekvenco zvezno dviga od nič. Ista kletka med obratovanjem duši nihanje rotorja.

## Rešeni primeri

### Primer 1 (lažji): hidrogenerator

Generator rečne elektrarne daje $50\,\mathrm{Hz}$ in se vrti s $125\,\mathrm{min^{-1}}$. Faza ima $96$ zaporednih ovojev, faktor navitja je $0{,}92$, pretok pola $0{,}30\,\mathrm{Wb}$. Koliko polov ima rotor in kolikšna je medfazna napetost v praznem teku pri vezavi zvezda?

**Podatki:** $f = 50\,\mathrm{Hz}$, $n = 125\,\mathrm{min^{-1}}$, $N = 96$, $k_n = 0{,}92$, $\Phi = 0{,}30\,\mathrm{Wb}$
**Iščemo:** število polov $2p$, medfazna napetost $E_L$

:::formula
$$p = \frac{f}{n}$$

$$E = \frac{2\pi}{\sqrt 2}\,f N k_n\Phi$$

$$E_L = \sqrt 3\,E$$
:::

**Rešitev:**

1. V sekundi naredi rotor $125/60 \approx 2{,}083$ obrata, zato je $p = 50 \cdot 60/125 = 24$. Rotor ima $48$ polov.
2. Fazna napetost:
$$E = \frac{2\pi}{\sqrt 2} \cdot 50 \cdot 96 \cdot 0{,}92 \cdot 0{,}30 \approx 5886\,\mathrm{V}$$
3. V vezavi zvezda je medfazna napetost $\sqrt 3$-krat večja: $E_L = \sqrt 3 \cdot 5886 \approx 10\,195\,\mathrm{V}$.
4. Odgovor: rotor ima $48$ polov, napetost praznega teka je približno $10{,}2\,\mathrm{kV}$.

### Primer 2: generator pri nazivni obremenitvi

Trifazni generator $20\,\mathrm{MVA}$; $10{,}5\,\mathrm{kV}$ (medfazno, zvezda) ima $X_s = 6{,}0\,\mathrm{\Omega}$. Oddaja nazivno navidezno moč pri $\cos\varphi = 0{,}80$ induktivno. Izračunaj $E$, $\delta$ in največjo moč pri tem vzbujanju.

**Podatki:** $S = 20\,\mathrm{MVA}$, $U_L = 10{,}5\,\mathrm{kV}$, $X_s = 6{,}0\,\mathrm{\Omega}$, $\cos\varphi = 0{,}80$ ind.
**Iščemo:** $E$, $\delta$, $P_{\max}$

:::formula
$$E\cos\delta = U + X_s I\sin\varphi$$

$$E\sin\delta = X_s I\cos\varphi$$

$$P_{\max} = \frac{3EU}{X_s}$$
:::

**Rešitev:**

1. Fazna napetost in tok:
$$U = \frac{10\,500}{\sqrt 3} \approx 6062\,\mathrm{V}$$
$$I = \frac{20 \cdot 10^6}{3 \cdot 6062} \approx 1100\,\mathrm{A}$$
2. Padec na reaktanci:
$$X_s I = 6{,}0 \cdot 1099{,}7 \approx 6598\,\mathrm{V}$$
3. Vodoravna komponenta, ker je $\sin\varphi = 0{,}60$:
$$E\cos\delta = 6062 + 6598 \cdot 0{,}60 \approx 10\,021\,\mathrm{V}$$
4. Navpična komponenta:
$$E\sin\delta = 6598 \cdot 0{,}80 \approx 5279\,\mathrm{V}$$
5. Inducirana napetost:
$$E = \sqrt{10\,021^2 + 5279^2} \approx 11\,326\,\mathrm{V}$$
6. Kolesni kot: $\tan\delta = 5279/10\,021 \approx 0{,}527$, torej $\delta \approx 27{,}8^\circ$.
7. Največja moč:
$$P_{\max} = \frac{3 \cdot 11\,326 \cdot 6062}{6{,}0} \approx 34{,}3 \cdot 10^6\,\mathrm{W}$$
8. Odgovor: fazna $E \approx 11{,}3\,\mathrm{kV}$, $\delta \approx 27{,}8^\circ$, $P_{\max} \approx 34{,}3\,\mathrm{MW}$. Generator oddaja $16\,\mathrm{MW}$, zato ima do meje stabilnosti več kot dvakratno rezervo. Pri tem je $E$ kar $1{,}87$-krat večja od $U$, zato ob nenadni razbremenitvi regulator hitro zmanjša vzbujanje.

### Primer 3 (težji): tovarna z začetka lekcije

Tovarna porablja $800\,\mathrm{kW}$ pri $\cos\varphi = 0{,}80$ ind. Novi kompresor jemlje $200\,\mathrm{kW}$. Skupni faktor moči mora biti $0{,}95$. (a) Kolikšno jalovo moč mora oddajati sinhronski motor in kolikšna je njegova navidezna moč? (b) Motor je priključen na $6{,}0\,\mathrm{kV}$ (zvezda), $X_s = 100\,\mathrm{\Omega}$. Izračunaj $E$ in $\delta$. (c) Kolikšno bi bilo mesečno doplačilo z asinhronskim motorjem s $\cos\varphi = 0{,}85$, če tovarna dela $500\,\mathrm{h}$ na mesec, presežna jalova energija pa stane $0{,}01$ € za $\mathrm{kvar\,h}$ (cena je izbrana za nalogo)?

**Podatki:** $P_t = 800\,\mathrm{kW}$, $\cos\varphi_t = 0{,}80$, $P_m = 200\,\mathrm{kW}$, zahtevani $\cos\varphi = 0{,}95$; $U_L = 6{,}0\,\mathrm{kV}$; $X_s = 100\,\mathrm{\Omega}$; $500\,\mathrm{h}$; $0{,}01$ €/(kvar h)
**Iščemo:** $Q_m$, $S_m$, $E$, $\delta$, doplačilo

:::formula
$$Q = P\tan\varphi$$

$$S = \sqrt{P^2 + Q^2}$$

$$E\cos\delta = U + \frac{Q_m X_s}{3U}$$

$$E\sin\delta = -\frac{P_m X_s}{3U}$$
:::

**Rešitev:**

1. Tovarna porablja $Q_t = 800 \cdot 0{,}75 = 600\,\mathrm{kvar}$, ker je $\tan\varphi_t = 0{,}60/0{,}80 = 0{,}75$.
2. Skupna delovna moč bo $1000\,\mathrm{kW}$. Pri $\cos\varphi = 0{,}95$ je $\tan\varphi \approx 0{,}3287$, zato je dovoljena jalova moč $1000 \cdot 0{,}3287 = 328{,}7\,\mathrm{kvar}$.
3. Razliko odda motor:
$$Q_m = 600 - 328{,}7 = 271{,}3\,\mathrm{kvar}$$
4. Navidezna moč motorja:
$$S_m = \sqrt{200^2 + 271{,}3^2} \approx 337\,\mathrm{kVA}$$
5. (b) Fazna napetost je $U = 6000/\sqrt 3 \approx 3464\,\mathrm{V}$. Komponenti $\underline E$ dobimo iz izreka o moči. Motor delovno moč sprejema, zato vstavimo $P = -P_m$; jalovo oddaja, zato je $Q = Q_m$:
$$E\cos\delta = 3464 + \frac{271\,300 \cdot 100}{3 \cdot 3464} \approx 6075\,\mathrm{V}$$
$$E\sin\delta = -\frac{200\,000 \cdot 100}{3 \cdot 3464} \approx -1925\,\mathrm{V}$$
6. Velikost je
$$E = \sqrt{6075^2 + 1925^2} \approx 6373\,\mathrm{V}$$
Kot je $\delta \approx -17{,}6^\circ$. Minus pove, da $\underline E$ zaostaja, kot mora pri motorju.
7. (c) Asinhronski motor bi porabil še
$$200 \cdot 0{,}6197 \approx 123{,}9\,\mathrm{kvar}$$
Presežek bi bil
$$600 + 123{,}9 - 328{,}7 = 395{,}2\,\mathrm{kvar}$$
8. Doplačilo je $395{,}2 \cdot 500 \cdot 0{,}01 = 1976$ € na mesec.
9. Odgovor: da, doplačilo lahko odpravijo. Potrebujejo motor za približno $337\,\mathrm{kVA}$, nadvzbujen na $E \approx 1{,}84\,U$. Za čisto delovno moč bi zadoščalo $200\,\mathrm{kVA}$, zato je pri odločitvi treba prihranek $1976$ € na mesec primerjati z višjo ceno večjega motorja in s ceno kondenzatorjev.

### Primer 4 – zdaj ti: manj vzbujanja

Generator iz Primera 2 je na togem omrežju. Turbina ostane pri $16\,\mathrm{MW}$, vzbujanje pa zmanjšamo tako, da se $E$ zmanjša za $20\,\%$. Kolikšna sta novi kolesni kot in jalova moč?

**Podatki:** $P = 16\,\mathrm{MW}$, $U = 6062\,\mathrm{V}$, $X_s = 6{,}0\,\mathrm{\Omega}$, $E = 11\,326\,\mathrm{V}$, $E\sin\delta = 5279\,\mathrm{V}$, $E' = 0{,}80\,E$
**Iščemo:** $\delta'$, $Q'$

:::formula
$$E'\sin\delta' = E\sin\delta$$

$$Q' = \frac{3U(E'\cos\delta' - U)}{X_s}$$
:::

**Rešitev:**

1. Nova napetost: $E' = 0{,}80 \cdot 11\,326 \approx 9061\,\mathrm{V}$.
2. Delovna moč je ista, zato je ista tudi navpična komponenta: $\sin\delta' = 5279/9061 \approx 0{,}5826$.
3. Izračunaj še kot in jalovo moč.

:::premisli
Kolikšna sta $\delta'$ in $Q'$? Pred spremembo je generator oddajal $12\,\mathrm{Mvar}$.
---
$\delta' \approx 35{,}6^\circ$, zato je $E'\cos\delta' \approx 7365\,\mathrm{V}$ in

$$Q' = \frac{3 \cdot 6062 \cdot (7365 - 6062)}{6{,}0} \approx 3{,}95 \cdot 10^6\,\mathrm{var}$$

Jalova moč pade z $12$ na približno $3{,}95\,\mathrm{Mvar}$, delovna ostane $16\,\mathrm{MW}$. Kot naraste, rezerva stabilnosti se zmanjša.
:::

## Pogoste napake

- **»Večji vzbujalni tok da več delovne moči.«** Večja $E$ res nastopa v formuli za $P$, vendar se hkrati zmanjša $\delta$. Delovno moč določa turbina oziroma breme.
- **»Obremenjen sinhronski motor se malo upočasni.«** To je navada iz asinhronskega stroja. V ustaljenem stanju se spremeni samo kolesni kot, vrtilna frekvenca ostane $n_s$.
- **»$E$ in $U$ se razlikujeta za $X_s I$.«** Velikosti ne smeš odštevati, ker so to kazalci pod različnimi koti. Seštej posebej vodoravne in navpične komponente.
- **Medfazna napetost v fazni formuli.** V $P = 3EU\sin\delta/X_s$ sta $E$ in $U$ fazni. Če vstaviš medfazni, faktor $3$ odpade.
- **Preklopljen predznak kota pri motorju.** Pri motorju $\underline E$ zaostaja za $\underline U$. Če narišeš prehitevanje, si narisal generator.

## Povzetek

- **Sinhronski stroj** se vrti natanko z $n_s = f/p$, neodvisno od obremenitve.
- Inducirano napetost $E$ nastavljamo z vzbujalnim tokom.
- Generator: $\underline E = \underline U + jX_s\underline I$.
- Motor: $\underline U = \underline E + jX_s\underline I$.
- **Kolesni kot** $\delta$ je kot med $\underline E$ in $\underline U$: pri generatorju $\underline E$ prehiteva ($\delta > 0$), pri motorju zaostaja ($\delta < 0$).
- Oddana delovna moč:

$$P = \frac{3EU}{X_s}\sin\delta$$

- Oddana jalova moč:

$$Q = \frac{3U(E\cos\delta - U)}{X_s}$$

- Meja statične stabilnosti je pri $\delta = 90^\circ$.
- Na togem omrežju **navor** določa delovno moč, **vzbujanje** pa jalovo.
- **Nadvzbujen** stroj jalovo moč oddaja, **podvzbujen** jo porablja.
- Pred priklopom generatorja se morajo ujemati zaporedje faz, napetost, frekvenca in fazna lega.

## Za izpit

Znati moraš povedati:

- razliko med sinhronskim in asinhronskim strojem v rotorju, vrtilni frekvenci in jalovi moči;
- izpeljavo inducirane napetosti $E = \sqrt 2\,\pi f N k_n\Phi$;
- kaj zajema sinhronska reaktanca in s katerimi predpostavkami velja nadomestno vezje;
- kazalčni diagram generatorja in motorja, nadvzbujenega in podvzbujenega;
- dokaz formul za $P$ in $Q$ ter pogoj statične stabilnosti;
- pogoje sinhronizacije in načina zagona motorja.

### Naloga 1

Turbogenerator $125\,\mathrm{MVA}$; $13{,}8\,\mathrm{kV}$ (zvezda), $X_s = 2{,}4\,\mathrm{\Omega}$, obratuje na togem omrežju z nazivno navidezno močjo pri $\cos\varphi = 0{,}80$ ind. (a) Izračunaj $E$ in $\delta$. (b) Turbini povečamo moč na $120\,\mathrm{MW}$, vzbujanja ne spremenimo. Določi $\delta$, $Q$ in presodi, ali je obratovanje trajno dopustno. (c) Pri $100\,\mathrm{MW}$ vzbujanje zmanjšujemo. Pri kateri $E$ stroj izpade iz sinhronizma in kolikšna je tik pred tem jalova moč?

**Rešitev:**

1. Fazna napetost: $U = 13\,800/\sqrt 3 \approx 7967\,\mathrm{V}$. Moči: $P = 125 \cdot 0{,}80 = 100\,\mathrm{MW}$ in $Q = 125 \cdot 0{,}60 = 75\,\mathrm{Mvar}$.
2. Komponenti iz formul za moč:
$$E\sin\delta = \frac{100 \cdot 10^6 \cdot 2{,}4}{3 \cdot 7967} \approx 10\,041\,\mathrm{V}$$
$$E\cos\delta = 7967 + \frac{75 \cdot 10^6 \cdot 2{,}4}{3 \cdot 7967} \approx 15\,498\,\mathrm{V}$$
3. (a) Velikost in kot:
$$E = \sqrt{10\,041^2 + 15\,498^2} \approx 18\,466\,\mathrm{V}$$
$$\delta = \arctan\frac{10\,041}{15\,498} \approx 32{,}9^\circ$$
4. (b) $E$ ostane, navpična komponenta naraste sorazmerno z močjo na
$$1{,}2 \cdot 10\,041 \approx 12\,049\,\mathrm{V}$$
Od tod je
$$\sin\delta = \frac{12\,049}{18\,466} \approx 0{,}6525$$
in $\delta \approx 40{,}7^\circ$.
5. Vodoravna komponenta je $18\,466 \cdot \cos 40{,}7^\circ \approx 13\,994\,\mathrm{V}$. Jalova moč:
$$Q = \frac{3 \cdot 7967 \cdot (13\,994 - 7967)}{2{,}4} \approx 60 \cdot 10^6\,\mathrm{var}$$
6. Navidezna moč je
$$S = \sqrt{120^2 + 60^2} \approx 134\,\mathrm{MVA}$$
To presega $125\,\mathrm{MVA}$, statorsko navitje bi se pregrevalo, zato trajno obratovanje ni dopustno. Pri $120\,\mathrm{MW}$ sme biti $Q$ največ $\sqrt{125^2 - 120^2} = 35\,\mathrm{Mvar}$, torej moramo vzbujanje zmanjšati.
7. (c) $E\sin\delta = 10\,041\,\mathrm{V}$ mora ostati. Najmanjša možna $E$ je pri $\sin\delta = 1$: $E_{\min} \approx 10\,041\,\mathrm{V}$.
8. Pri $\delta = 90^\circ$ je $E\cos\delta = 0$, zato je
$$Q = -\frac{3U^2}{X_s} = -\frac{13\,800^2}{2{,}4} \approx -79{,}4 \cdot 10^6\,\mathrm{var}$$
9. Odgovor: (a) $18{,}5\,\mathrm{kV}$ in $32{,}9^\circ$; (b) $40{,}7^\circ$ in $60\,\mathrm{Mvar}$, stroj je preobremenjen; (c) pri $E \approx 10{,}0\,\mathrm{kV}$, ko bi porabljal $79\,\mathrm{Mvar}$.

### Naloga 2

Sinhronski motor teče brez bremena; izgube zanemari. Dokaži, da je za $E > U$ za omrežje enakovreden trifaznemu kondenzatorju, in izpelji njegovo kapacitivnost na fazo. Izračunaj kapacitivnost in jalovo moč za $U = 3464\,\mathrm{V}$, $E = 1{,}3\,U$, $X_s = 100\,\mathrm{\Omega}$, $f = 50\,\mathrm{Hz}$. Kaj se zgodi pri $E < U$?

**Rešitev:**

1. Brez bremena in izgub je $P = 0$, zato iz izreka o moči $\sin\delta = 0$. Stabilna rešitev je $\delta = 0$: $\underline E$ in $\underline U$ sta v fazi.
2. Tok, ki teče v stroj, je iz enačbe motorja
$$\underline I = \frac{U - E}{jX_s} = j\,\frac{E - U}{X_s}$$
3. Pri $E > U$ tok prehiteva napetost za $90^\circ$. Tako se obnaša kondenzator, za katerega je $\underline I = j\omega C\,\underline U$.
4. Izenačimo toka:
$$C = \frac{E - U}{\omega X_s U}$$
5. Številke:
$$C = \frac{0{,}3}{314{,}2 \cdot 100} \approx 9{,}55 \cdot 10^{-6}\,\mathrm{F}$$
6. Tok je $I = 0{,}3 \cdot 3464/100 \approx 10{,}39\,\mathrm{A}$. Oddana jalova moč:
$$Q = 3 \cdot 3464 \cdot 10{,}39 \approx 108 \cdot 10^3\,\mathrm{var}$$
7. Pri $E < U$ tok zamenja predznak in zaostaja za $90^\circ$. Stroj se obnaša kot tuljava in jalovo moč porablja. Pri $E = U$ toka ni.

## Drugače: Na sliki

Motor iz Primera 3 ima diagram, ki je navidez zrcalna slika generatorjevega. $\underline E$ leži pod vodoravnico, tok pa prehiteva napetost.

:::risba skica
opis: Kazalčni diagram nadvzbujenega motorja v kilovoltih. Napetost U je vodoravna, dolga 3,46. Tok I prehiteva U za 54 stopinj. Kazalec E sega do točke 6,07 in minus 1,92, dolg je 6,37 in zaostaja za U za 17,6 stopinje. Od konca E do konca U gre padec na sinhronski reaktanci.
območje: -0,5; -3 .. 7,5; 3
puščica: 0; 0 -> 3,46; 0 | U | nad | modra debelo
puščica: 0; 0 -> 1,48; 2,01 | I | levo | oranžna
puščica: 0; 0 -> 6,07; -1,92 | E | pod | rdeča debelo
puščica: 6,07; -1,92 -> 3,46; 0 | jXₛI | nad desno | zelena
podnapis: Nadvzbujen motor: tok prehiteva napetost, E zaostaja (napetosti v kV)
:::

Naslednja slika pokaže, kako se tok istega stroja spreminja z vzbujanjem. Tok in napetost sta podana kot razmerji glede na nazivni vrednosti, sinhronska reaktanca je $1{,}2$. Levo od najnižje točke je stroj podvzbujen, desno nadvzbujen.

:::risba graf
opis: V-krivulji: statorski tok v odvisnosti od inducirane napetosti E. Pri delovni moči 0,5 ima krivulja najmanjši tok 0,5 pri E približno 1,17. V praznem teku je najmanjši tok 0 pri E enaki 1. Levo in desno od minimuma tok narašča.
x: 0 .. 2,2 | 0,5 | E/U
y: 0 .. 1,2 | 0,2 | I
f: sqrt(0,25+((sqrt(x^2-0,36)-1)/1,2)^2) | modra debelo | 0,605 .. 2,1
f: abs(x-1)/1,2 | siva črtkano | 0,1 .. 2,1
točka: 1,166; 0,5 | cos φ = 1 | pod
podnapis: V-krivulji: polna pri moči 0,5, črtkana v praznem teku
:::

Polna krivulja se na levi konča: tam je $\delta = -90^\circ$ in motor izpade.

## Drugače: Uporaba v stroki

- **Elektrarne.** V termoelektrarnah, jedrskih elektrarnah in večjih hidroelektrarnah so generatorji praviloma sinhronski. Vrteče se mase dajejo omrežju vztrajnost, ki upočasni spremembe frekvence ob izpadih.
- **Sinhronski kompenzator.** To je sinhronski stroj brez mehanskega bremena, ki uravnava jalovo moč in napetost. Ponovno ga nameščajo v omrežjih z veliko sončnimi in vetrnimi elektrarnami, ker doda tudi vztrajnost in kratkostično moč.
- **Servopogoni in električna vozila.** Motorji s trajnimi magneti ne potrebujejo vzbujalnega toka, zato nimajo izgub v vzbujalnem navitju, in dosegajo velik navor na enoto mase. Pretvornik iz izmerjene ali ocenjene lege rotorja določa tok, zato iz sinhronizma ne izpadejo tako kot motor na togem omrežju.
- **Stroški velikih pogonov.** Pri velikih kompresorjih in mlinih, ki tečejo večino leta, lahko izkoristek in jalova moč odtehtata višjo nabavno ceno. Zato je tam sinhronski motor pogosta izbira.

## Preveri se

? Na kazalčnem diagramu sta fazni napetosti $\underline U$ in $\underline E$ sinhronskega stroja. V katerem stanju je stroj?
:::risba skica
opis: Kazalec U je vodoraven in dolg 6 enot. Kazalec E sega od izhodišča do točke 4,5 in 3, torej leži nad U, njegova vodoravna komponenta 4,5 je krajša od U.
območje: -0,5; -1 .. 7; 4
puščica: 0; 0 -> 6; 0 | U | pod | modra debelo
puščica: 0; 0 -> 4,5; 3 | E | nad levo | rdeča debelo
črta: 4,5; 3 -> 4,5; 0 | siva črtkano
:::
- Nadvzbujen generator.
~ Generator je pravilno, vendar je $E\cos\delta = 4{,}5$ manj od $U = 6$, zato jalove moči ne oddaja.
+ Podvzbujen generator.
- Nadvzbujen motor.
~ Pri motorju bi $\underline E$ zaostajal, torej ležal pod $\underline U$. Tudi vodoravna komponenta je premajhna.
- Podvzbujen motor.
~ Podvzbujenost je pravilna, vendar $\underline E$ prehiteva $\underline U$, zato stroj delovno moč oddaja.
> $\underline E$ prehiteva, torej $P > 0$ (generator). Ker je $E\cos\delta < U$, je $Q < 0$: stroj jalovo moč porablja.

? Generator ima pri danem vzbujanju $P_{\max} = 30\,\mathrm{MW}$ in oddaja $12\,\mathrm{MW}$. Oceni kolesni kot v stopinjah.
= 23,6 | 1
~ 66,4 | Uporabil si kosinus. Delovna moč je sorazmerna s $\sin\delta$.
~ 36 | Razmerje $0{,}4$ si pomnožil z $90^\circ$. Zveza med močjo in kotom ni linearna.
> $\sin\delta = 12/30 = 0{,}4$, stabilna rešitev je $\delta \approx 23{,}6^\circ$.

? Zakaj sinhronski motor brez kletke in brez pretvornika ne steče, ko ga priključimo na omrežje $50\,\mathrm{Hz}$?
- Ker stator brez vrtenja rotorja ne ustvari vrtilnega polja.
~ Vrtilno polje ustvarijo trifazni tokovi statorja, tudi če rotor miruje.
- Ker je ob vklopu tok premajhen.
~ Tok je velik. Težava je v smeri navora, ne v velikosti toka.
+ Ker se polje vrti mimo mirujočega rotorja in navor hitro menja smer, njegovo povprečje je nič.
- Ker je ob vklopu slip enak nič.
~ Pri mirujočem rotorju je slip $1$. Rotor s stalnim poljem pa potrebuje prav slip nič, da navor ostane iste smeri.
> Povprečni navor je različen od nič le, kadar se rotor in polje vrtita enako hitro. Vztrajnost rotorju prepreči, da bi v delu periode dosegel polno hitrost.

? Generator na togem omrežju s fazno napetostjo $6{,}0\,\mathrm{kV}$ oddaja samo delovno moč ($Q = 0$) pri $\delta = 30^\circ$. Kolikšna je njegova fazna inducirana napetost $E$ v kilovoltih?
= 6,93 | 0,05
~ 5,20 | Napetost $U$ si pomnožil s $\cos 30^\circ$. Pogoj $Q = 0$ pomeni $E\cos\delta = U$, torej je treba deliti.
~ 12,0 | Delil si s $\sin 30^\circ$. Sinus nastopa pri delovni moči, pogoj $Q = 0$ pa vsebuje kosinus.
~ 6,0 | $E = U$ da $Q = 0$ samo pri $\delta = 0$. Pri obremenjenem stroju mora biti $E$ večja.
> $Q = 0$ zahteva $E\cos\delta = U$, zato $E = 6{,}0/\cos 30^\circ \approx 6{,}93\,\mathrm{kV}$.

? En sam sinhronski generator napaja otok, na katerem so le grelniki s stalno upornostjo. Napetostni regulator drži napetost stalno. Turbini povečamo navor. Kaj se zgodi najprej?
- Frekvenca ostane $50\,\mathrm{Hz}$, poveča se oddana delovna moč.
~ Tako je na togem omrežju. Na otoku ni drugih strojev, ki bi držali frekvenco, grelniki pa pri isti napetosti jemljejo isto moč.
+ Frekvenca začne naraščati, ker presežek moči pospešuje rotor.
- Frekvenca ostane enaka, generator začne oddajati jalovo moč.
~ Jalovo moč določajo porabniki; grelniki je ne potrebujejo.
- Generator izpade iz sinhronizma z omrežjem.
~ Drugega vira, s katerim bi moral biti sinhroniziran, ni.
> Moč porabnikov se pri stalni napetosti ne spremeni, moč turbine pa naraste. Razlika pospešuje vrteče se mase, s tem raste frekvenca $f = pn$.

:::simboli
n | vrtilna frekvenca rotorja | n = \frac{f}{p} | s^{-1} | pogosto v vrtljajih na minuto
n_s | sinhronska vrtilna frekvenca | n_s = \frac{f}{p} | s^{-1}
f | frekvenca omrežja | | Hz
p | število polovih parov | | –
\Omega_s | sinhronska kotna hitrost | \Omega_s = 2\pi n_s | s^{-1}
\omega | krožna frekvenca | \omega = 2\pi f | s^{-1}
t | čas | | s
I_v | vzbujalni tok | | A | enosmerni tok rotorja
\Phi | magnetni pretok pola | | Wb
\Psi | sklopljeni pretok faze | \Psi = N k_n\Phi\cos\omega t | Wb
N | število zaporednih ovojev faze | | –
k_n | faktor navitja | | – | manjši od 1
E | fazna inducirana napetost | E = \sqrt 2\,\pi f N k_n\Phi | V | nastavljamo jo z vzbujanjem
E' | inducirana napetost po spremembi vzbujanja | | V
E_L | medfazna inducirana napetost | E_L = \sqrt 3\,E | V
E_{\min} | najmanjša inducirana napetost za dano moč | | V
U | fazna napetost na sponkah | | V
U_L | medfazna napetost | U_L = \sqrt 3\,U | V
I | statorski tok | | A
j | imaginarna enota | j^2 = -1 | –
X_s | sinhronska reaktanca | | \Omega | reakcija kotve in stresanje
\delta | kolesni kot | | rad | kot med $\underline E$ in $\underline U$
\delta' | kolesni kot po spremembi vzbujanja | | rad
\varphi | fazni kot med napetostjo in tokom | | rad
\varphi_t | fazni kot obstoječe porabe | | rad
P | oddana delovna moč | P = \frac{3EU}{X_s}\sin\delta | W
P_{\max} | največja moč pri danem vzbujanju | P_{\max} = \frac{3EU}{X_s} | W
P_t, P_m | delovna moč tovarne in motorja | | W
Q, Q' | oddana jalova moč | Q = \frac{3U(E\cos\delta - U)}{X_s} | var
Q_t, Q_m | jalova moč tovarne in motorja | | var
S | navidezna moč | S = \sqrt{P^2 + Q^2} | V\,A
S_m | navidezna moč motorja | | V\,A
M | elektromagnetni navor | M = \frac{P}{\Omega_s} | N\,m
C | nadomestna kapacitivnost faze | C = \frac{E - U}{\omega X_s U} | F
:::

<<RACUN
vrednost: 50*60/125 | 24
vrednost: 2*pi/sqrt(2)*50*96*0.92*0.30 | 5885.9
vrednost: sqrt(10021^2+5279^2)/1000 | 11.33
vrednost: 3*11.326*6.062/6 | 34.3
vrednost: 600-1000*sqrt(1-0.95^2)/0.95 | 271.3
vrednost: sqrt(200^2+271.3^2) | 337.1
vrednost: (3464.1+271300*100/(3*3464.1))/1000 | 6.075
vrednost: sqrt(6.075^2+1.925^2) | 6.373
vrednost: 395.2*500*0.01 | 1976
vrednost: 3*6.0622*(7.3648-6.0622)/6 | 3.95
vrednost: sqrt(10.041^2+15.498^2) | 18.47
vrednost: sqrt(125^2-120^2) | 35
vrednost: 13.8^2/2.4 | 79.35
vrednost: 0.3/(2*pi*50*100)*10^6 | 9.55
vrednost: 6/cos(pi/6) | 6.93
>>
