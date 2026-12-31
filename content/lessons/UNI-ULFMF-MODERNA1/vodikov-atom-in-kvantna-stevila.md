---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Radijski teleskop, uglašen na $5009\,\mathrm{MHz}$, v oblakih vročega plina med zvezdami zazna vodikove atome, ki so skoraj tako veliki kot bakterije. Elektron je v njih v povprečju oddaljen več kot $0{,}6\,\mathrm{\mu m}$ od protona, več tisočkrat dlje kot v osnovnem stanju. V zraku tak atom ne bi mogel obstajati: v krogli s tem polmerom je pri sobnih pogojih več kot dvajset milijonov molekul.

Isti proton in isti elektron oddajata tudi ultravijolično svetlobo pri $122\,\mathrm{nm}$ in rdečo pri $656\,\mathrm{nm}$. Vse te črte, od radijskih do ultravijoličnih, opiše ena formula z dvema celima številoma. Po istem vzorcu ročni rentgenski analizator loči baker od cinka in v odpadni elektroniki ali v tleh poišče svinec.

Kaj cela števila pomenijo in kakšen je atom, ki ga opisujejo?

## Razlaga

### Slika, ki pove skoraj vse: nivojska shema

Atom ima samo določene energije. Pri prehodu med dvema odda ali sprejme foton z energijo, ki je enaka razliki. Vodikove energije nariši kot police: višina je energija, puščica navzdol je izsevani foton.

:::risba skica
opis: Nivojska shema vodika v elektronvoltih. Nivo n = 1 je pri −13,60, n = 2 pri −3,40, n = 3 pri −1,51, n = 4 pri −0,85, meja ionizacije pri 0. Nad 0 je zvezno območje prostega elektrona. Tri puščice Lymanove serije se končajo na n = 1, dve puščici Balmerjeve na n = 2, ena puščica Paschenove na n = 3.
območje: 0; -14,6 .. 13; 1,6
enota: 23
pravokotnik: 2,6; 0 .. 11,2; 0,9 | siva ozadje
napis: 6,9; 0,45 | prost elektron | sredina
črta: 2,6; 0 -> 11,2; 0 | siva črtkano
črta: 2,6; -0,85 -> 11,2; -0,85 | debelo
črta: 2,6; -1,51 -> 11,2; -1,51 | debelo
črta: 2,6; -3,4 -> 11,2; -3,4 | debelo
črta: 2,6; -13,6 -> 11,2; -13,6 | debelo
napis: 1,2; 0,25 | 0 eV | sredina
napis: 1,2; -0,65 | −0,85 | sredina
napis: 1,2; -1,6 | −1,51 | sredina
napis: 1,2; -3,4 | −3,40 | sredina
napis: 1,2; -13,6 | −13,60 | sredina
napis: 12,1; -0,65 | n = 4 | sredina
napis: 12,1; -1,6 | n = 3 | sredina
napis: 12,1; -3,4 | n = 2 | sredina
napis: 12,1; -13,6 | n = 1 | sredina
puščica: 3,4; -3,4 -> 3,4; -13,5 | | desno | modra
puščica: 4,4; -1,51 -> 4,4; -13,5 | | desno | modra
puščica: 5,4; -0,85 -> 5,4; -13,5 | | desno | modra
puščica: 7,3; -1,51 -> 7,3; -3,35 | | desno | oranžna
puščica: 8,3; -0,85 -> 8,3; -3,35 | | desno | oranžna
puščica: 10,2; -0,85 -> 10,2; -1,46 | | desno | zelena
napis: 7,3; -9 | Lyman | sredina
napis: 7,8; -4,3 | Balmer | sredina
napis: 10; -2,4 | Paschen | sredina
podnapis: Vodikovi nivoji in začetki treh serij
:::

Police se proti vrhu zgoščajo. Prehodi z istim spodnjim nivojem sestavljajo **serijo**:

| serija | prva črta | meja |
|---|---|---|
| Lyman, $n_1 = 1$ | $121{,}57$ | $91{,}18$ |
| Balmer, $n_1 = 2$ | $656{,}5$ | $364{,}71$ |
| Paschen, $n_1 = 3$ | $1875{,}6$ | $820{,}6$ |

To so valovne dolžine v vakuumu, v nanometrih; $n_1$ je spodnji nivo. Prva pripada najmanjšemu skoku, meja pa prehodu z roba, kjer je elektron komaj še vezan. Štiri močne Balmerjeve črte so v vidnem delu spektra. V zraku jih izmerimo pri $656{,}279$; $486{,}135$; $434{,}047$ in $410{,}173\,\mathrm{nm}$.

Zakaj podatek o zraku? Zrak svetlobo malo upočasni. Frekvenca ostane enaka, valovna dolžina pa je v vidnem delu približno $1{,}0003$-krat krajša. Atlasi spektrov zato za vidno svetlobo pogosto navajajo vrednosti v zraku.

### Od črt k formuli

Balmer je leta 1885 vidne črte zapisal z eno formulo, Rydberg jo je posplošil. Pri prehodu z nivoja $n_2$ na $n_1 < n_2$ je

$$\frac{1}{\lambda} = R_{\mathrm H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

$$R_{\mathrm H} = 109\,677{,}58\,\mathrm{cm^{-1}}$$

Količina $1/\lambda$ je **valovno število**. Spektroskopiki ga merijo v $\mathrm{cm^{-1}}$ in ga uporabljajo kar kot energijo, saj je $E = hc/\lambda$:

$$1\,\mathrm{eV} \;\leftrightarrow\; 8065{,}54\,\mathrm{cm^{-1}}$$

Pomembnejši od samih številk je zapis: vsaka črta je *razlika dveh členov* oblike $R_{\mathrm H}/n^2$. Če poznaš člene, poznaš vse črte. Bohr je leta 1913 v njih prepoznal energije atoma.

### Bohrov model: kaj zadene in kje odpove

Bohr je predpostavil, da elektron kroži le po tirih, na katerih ne seva, in da je vrtilna količina na njih cel mnogokratnik $\hbar$.

**Izpeljava.** Naj bo naboj jedra $Ze_0$ in $\mu$ reducirana masa: z njo namesto mase elektrona $m_e$ upoštevamo, da se malo giblje tudi jedro. Centripetalno silo daje električni privlak, drugi pogoj je Bohrov:

$$\frac{\mu v^2}{r} = \frac{Ze_0^2}{4\pi\varepsilon_0r^2}$$

$$\mu vr = n\hbar$$

Iz druge enačbe izrazimo $v$ in ga vstavimo v prvo:

$$r_n = \frac{n^2}{Z}\,a$$

$$a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2}$$

Kinetična energija je polovica velikosti potencialne, skupna energija je zato $-\frac{Ze_0^2}{8\pi\varepsilon_0r_n}$. $\blacksquare$

$$E_n = -hcR_\infty\,\frac{\mu}{m_e}\,\frac{Z^2}{n^2}$$

Tu je $hcR_\infty = 13{,}60569\,\mathrm{eV}$ in $\frac{\mu}{m_e} = \frac{1}{1 + m_e/M}$, kjer je $M$ masa jedra. Pri vodiku je $\frac{\mu}{m_e} = 0{,}999456$, osnovno stanje pa je pri $-13{,}598\,\mathrm{eV}$. Dolžina $a$ je $52{,}95\,\mathrm{pm}$; za neskončno težko jedro je to Bohrov polmer $a_0 = 52{,}918\,\mathrm{pm}$.

| kaj | Bohr | meritev |
|---|---|---|
| energije $\mathrm H$, $\mathrm{He^+}$ | prave | enake |
| $L$ pri $n = 1$ | $\hbar$ | $0$ |
| oblika pri $n = 1$ | obroč | krogla |
| jakosti črt | ne da | merljive |
| energija $\mathrm{He}$ | zgrešena | $24{,}6\,\mathrm{eV}$ |

»Enake« pomeni do drobnih popravkov, v zadnji vrstici je izmerjena ionizacijska energija. Kvantna mehanika se z meritvami ujema tudi v ostalih vrsticah; pri heliju in težjih atomih računa s približki.

Model je bil odločilen korak, ne pa pomanjšana slika atoma. Energije zadene, ker je $1/n^2$ posebnost privlaka $1/r$. Pri drugem elektronu ta posebnost izgine in z njo ujemanje.

### Štiri števila namesto tira

Schrödingerjeva enačba tira ne pozna. Njene rešitve za vodik so valovne funkcije $\psi_{nlm}$; izpeljava je v lekciji *Vrtilna količina in vodikov atom*. Tu potrebujemo izid.

**Definicija.** **Orbitala** je valovna funkcija enega elektrona, odvisna od kraja. Pri vodiku jo določajo tri kvantna števila, skupaj s spinom štiri:

| število | vrednosti | določa |
|---|---|---|
| glavno $n$ | $1, 2, \dots$ | energijo |
| tirno $l$ | $0, \dots, n - 1$ | velikost $L$ |
| magnetno $m$ | $-l, \dots, l$ | $L_z = m\hbar$ |
| spinsko $m_s$ | $\pm\frac{1}{2}$ | $S_z = m_s\hbar$ |

$L_z$ in $S_z$ sta projekciji tirne vrtilne količine in spina na izbrano os. Velikost tirne vrtilne količine je

$$L = \sqrt{l(l + 1)}\,\hbar$$

Namesto $l = 0, 1, 2, 3$ pišemo črke $\mathrm s$, $\mathrm p$, $\mathrm d$, $\mathrm f$. Oznaka $3\mathrm d$ torej pomeni $n = 3$, $l = 2$.

**Izrek.** Nivo $n$ ima $2n^2$ stanj.

**Dokaz.** Pri danem $l$ je $2l + 1$ vrednosti $m$, zato je $\sum_{l=0}^{n-1}(2l + 1) = n^2$ (vsota prvih $n$ lihih števil). Spin število podvoji. $\blacksquare$

Da ima vseh $2n^2$ stanj isto energijo, velja le približno. Sklopitev spina s tirom in relativistični popravki nivoje v vodiku razmaknejo za nekaj stotisočink elektronvolta ali manj. To je **fina struktura**.

### Oblika orbital

Orbitala je zmnožek radialnega in kotnega dela. Kotni del pove, v katerih smereh je valovna funkcija velika. Na sliki je razdalja od središča do roba sorazmerna z njegovo absolutno vrednostjo v tej smeri, znaka $+$ in $-$ sta predznaka funkcije.

:::risba skica
opis: Štirje polarni diagrami kotnega dela v navpični ravnini. Orbitala s je krog s predznakom plus. Orbitala p z ima zgoraj krog s plusom in spodaj krog z minusom. Orbitala d z² ima dva velika režnja s plusom vzdolž osi z in manjša režnja z minusom ob strani. Orbitala d xz ima štiri režnje med osema z izmeničnimi predznaki.
območje: 0; 0 .. 12; 13
enota: 24
krog: 3,00; 10,00 | 1,2 | modra ozadje
puščica: 3,00; 7,90 -> 3,00; 12,40 | | desno | siva
napis: 3,45; 12,30 | z | sredina
napis: 3,50; 10,00 | + | sredina
napis: 3,00; 7,40 | s | sredina
krog: 9,00; 10,90 | 0,9 | modra ozadje
krog: 9,00; 9,10 | 0,9 | oranžna ozadje
puščica: 9,00; 7,90 -> 9,00; 12,40 | | desno | siva
napis: 9,45; 12,30 | z | sredina
napis: 9,40; 10,90 | + | sredina
napis: 9,40; 9,10 | − | sredina
napis: 9,00; 7,40 | p_z | sredina
lik: 3,00; 3,60 -> 2,75; 3,82 -> 2,56; 4,11 -> 2,44; 4,43 -> 2,40; 4,75 -> 2,46; 5,05 -> 2,59; 5,29 -> 2,78; 5,45 -> 3,00; 5,50 -> 3,22; 5,45 -> 3,41; 5,29 -> 3,54; 5,05 -> 3,60; 4,75 -> 3,56; 4,43 -> 3,44; 4,11 -> 3,25; 3,82 -> 3,00; 3,60 | modra ozadje
lik: 3,00; 3,60 -> 3,25; 3,38 -> 3,44; 3,09 -> 3,56; 2,77 -> 3,60; 2,45 -> 3,54; 2,15 -> 3,41; 1,91 -> 3,22; 1,75 -> 3,00; 1,70 -> 2,78; 1,75 -> 2,59; 1,91 -> 2,46; 2,15 -> 2,40; 2,45 -> 2,44; 2,77 -> 2,56; 3,09 -> 2,75; 3,38 -> 3,00; 3,60 | modra ozadje
lik: 3,00; 3,60 -> 3,17; 3,70 -> 3,34; 3,77 -> 3,51; 3,81 -> 3,66; 3,81 -> 3,78; 3,78 -> 3,87; 3,74 -> 3,93; 3,67 -> 3,95; 3,60 -> 3,93; 3,53 -> 3,87; 3,46 -> 3,78; 3,42 -> 3,66; 3,39 -> 3,51; 3,39 -> 3,34; 3,43 -> 3,17; 3,50 -> 3,00; 3,60 | oranžna ozadje
lik: 3,00; 3,60 -> 2,83; 3,50 -> 2,66; 3,43 -> 2,49; 3,39 -> 2,34; 3,39 -> 2,22; 3,42 -> 2,13; 3,46 -> 2,07; 3,53 -> 2,05; 3,60 -> 2,07; 3,67 -> 2,13; 3,74 -> 2,22; 3,78 -> 2,34; 3,81 -> 2,49; 3,81 -> 2,66; 3,77 -> 2,83; 3,70 -> 3,00; 3,60 | oranžna ozadje
puščica: 3,00; 1,50 -> 3,00; 6,00 | | desno | siva
napis: 3,45; 5,90 | z | sredina
napis: 3,30; 4,80 | + | sredina
napis: 3,30; 2,40 | + | sredina
napis: 3,60; 3,60 | − | sredina
napis: 2,40; 3,60 | − | sredina
napis: 3,00; 0,70 | d_{z²} | sredina
lik: 9,00; 3,60 -> 9,03; 3,95 -> 9,13; 4,28 -> 9,29; 4,56 -> 9,49; 4,78 -> 9,71; 4,92 -> 9,92; 4,98 -> 10,12; 4,96 -> 10,27; 4,87 -> 10,36; 4,72 -> 10,38; 4,52 -> 10,32; 4,31 -> 10,18; 4,09 -> 9,96; 3,89 -> 9,68; 3,73 -> 9,35; 3,63 -> 9,00; 3,60 | modra ozadje
lik: 9,00; 3,60 -> 9,35; 3,57 -> 9,68; 3,47 -> 9,96; 3,31 -> 10,18; 3,11 -> 10,32; 2,89 -> 10,38; 2,68 -> 10,36; 2,48 -> 10,27; 2,33 -> 10,12; 2,24 -> 9,92; 2,22 -> 9,71; 2,28 -> 9,49; 2,42 -> 9,29; 2,64 -> 9,13; 2,92 -> 9,03; 3,25 -> 9,00; 3,60 | oranžna ozadje
lik: 9,00; 3,60 -> 8,97; 3,25 -> 8,87; 2,92 -> 8,71; 2,64 -> 8,51; 2,42 -> 8,29; 2,28 -> 8,08; 2,22 -> 7,88; 2,24 -> 7,73; 2,33 -> 7,64; 2,48 -> 7,62; 2,68 -> 7,68; 2,89 -> 7,82; 3,11 -> 8,04; 3,31 -> 8,32; 3,47 -> 8,65; 3,57 -> 9,00; 3,60 | modra ozadje
lik: 9,00; 3,60 -> 8,65; 3,63 -> 8,32; 3,73 -> 8,04; 3,89 -> 7,82; 4,09 -> 7,68; 4,31 -> 7,62; 4,52 -> 7,64; 4,72 -> 7,73; 4,87 -> 7,88; 4,96 -> 8,08; 4,98 -> 8,29; 4,92 -> 8,51; 4,78 -> 8,71; 4,56 -> 8,87; 4,28 -> 8,97; 3,95 -> 9,00; 3,60 | oranžna ozadje
puščica: 9,00; 1,50 -> 9,00; 6,00 | | desno | siva
napis: 9,45; 5,90 | z | sredina
napis: 9,74; 4,34 | + | sredina
napis: 9,74; 2,86 | − | sredina
napis: 8,26; 2,86 | + | sredina
napis: 8,26; 4,34 | − | sredina
napis: 9,00; 0,70 | d_{xz} | sredina
podnapis: Kotni del: odvisnost od smeri, ne oblika atoma
:::

Kjer funkcija menja predznak, je njena vrednost nič. Taka ploskev je **vozel**. Pri $\mathrm p_z$ je to ravnina $xy$, pri $\mathrm d_{xz}$ sta to dve ravnini, pri $\mathrm d_{z^2}$ dva stožca. Orbitale na sliki so realne funkcije; take imajo $l$ kotnih vozlov. Radialni del ima še $n - l - 1$ **radialnih vozlov**, to so krogle okrog jedra. Vsota je pri vsaki orbitali $n - 1$: več vozlov, višja energija.

V tabeli kvantnih števil nastopa $m$, v kemiji pa oznake $x$, $y$, $z$. Orbitala $\mathrm p_z$ je stanje z $m = 0$. Orbitali $\mathrm p_x$ in $\mathrm p_y$ sta enakovredni kombinaciji stanj z $m = 1$ in $m = -1$ in nimata določenega $m$. Oba nabora sta enako pravilna, dokler nobena smer ni posebna.

### Kako daleč od jedra

Verjetnost, da je elektron na razdalji med $r$ in $r + \mathrm dr$, je $P(r)\,\mathrm dr$, kjer je $P(r) = r^2\lvert R(r)\rvert^2$ **radialna gostota** in $R$ radialni del. Poglej tri orbitale z istim $n = 3$ in torej isto energijo:

:::risba graf
opis: Radialna verjetnostna gostota za n = 3. Krivulja 3d ima en vrh pri 9. Krivulja 3p ima manjši vrh pri 3, ničlo pri 6 in velik vrh pri 12. Krivulja 3s ima majhna vrhova pri 0,74 in 4,2, ničli pri 1,9 in 7,1 ter velik vrh pri 13,1. Glavni vrhovi so visoki približno 0,10 do 0,11.
x: 0 .. 26 | 2 | r/a
y: 0 .. 0,12 | 0,02 | P(r) · a
f: 0,148148*x^2*(1-2*x/3+2*x^2/27)^2*exp(-2*x/3) | modra debelo
f: 0,014632*x^4*(1-x/6)^2*exp(-2*x/3) | oranžna debelo
f: 0,0000812883*x^6*exp(-2*x/3) | zelena črtkano
napis: 7; 0,107 | 3d | sredina
napis: 2,7; 0,05 | 3p | sredina
napis: 17,6; 0,085 | 3s | sredina
podnapis: Tri orbitale z isto energijo v vodiku
:::

- Vrhov je $n - l$, vozlov med njimi $n - l - 1$.
- Pri največjem dovoljenem $l = n - 1$ je vrh en sam, in sicer pri $n^2a/Z$. Bohrovi polmeri se torej vrnejo, vendar le kot vrhovi porazdelitve in le pri teh stanjih.
- Povprečje je $\langle r\rangle = \frac{a}{2Z}\left[3n^2 - l(l + 1)\right]$. Atom z naraščajočim $n$ raste približno kot $n^2$.

:::premisli
Glavni vrh orbitale $3\mathrm s$ je pri $13\,a$, vrh orbitale $3\mathrm d$ pri $9\,a$. Kateri elektron prej najdeš *zelo blizu* jedra, denimo bliže kot $a \approx 53\,\mathrm{pm}$?
---
Elektron v $3\mathrm s$. Orbitala $3\mathrm s$ ima majhen notranji vrh pri $0{,}74\,a$; verjetnost za $r < a$ je približno $1\,\%$. Pri $3\mathrm p$ je $0{,}13\,\%$, pri $3\mathrm d$ manj kot $0{,}001\,\%$, ker funkcija ob jedru raste kot $r^l$. V vodiku to na energijo (brez fine strukture) ne vpliva. V atomih z več elektroni pa odloča: kdor pride bliže jedru, čuti večji del njegovega naboja.
:::

### Kaj slika orbitale pokaže in česa ne

Orbitalo navadno narišemo s ploskvijo, znotraj katere je izbrani delež verjetnosti. V skici izberi $n$, $l$ in $m$ ter napovej, koliko vozlov ima orbitala in kakšni so. Začni s $3\mathrm p_z$, nato premakni ploskev z $90$ na $99\,\%$. Na koncu primerjaj $3\mathrm s$, $3\mathrm p$ in $3\mathrm d$: kje so ničle $P(r)$ in koliko je kotnih vozlov?

:::skica vozli-orbitale/orbitala
opis: Interaktivna skica. Prerez vodikove orbitale skozi jedro in radialna gostota P(r), na začetku za 3p z z m = 0. Učenec izbere n od 1 do 4, l od 0 do 2 in m ter napove število krogelnih in kotnih vozlov. Pri 3p sta krogelni vozel pri razdalji 6 a in kotni vozel v ravnini xy. Ploskev z 90 odstotki verjetnosti sega do 20,7 a, z 99 odstotki do 26,5 a, povprečna razdalja 12,5 a in energija −1,51 eV pa ostaneta enaki.
:::

**Pokaže**, v katerih smereh in na katerih razdaljah je verjetnost velika, kje so vozli in kakšen predznak ima funkcija. Od predznakov je odvisno, ali se funkciji sosednjih atomov pri prekrivanju ojačita ali oslabita.

**Ne pokaže** pa:

- *Meje atoma.* Orbitala sega poljubno daleč. Ploskev na slikah je izbrana, na primer tako, da je znotraj $90\,\%$ verjetnosti. Druga izbira da drugo velikost. Delež je dogovor za risanje, ne definicija orbitale.
- *Gibanja.* Oblak ni sled hitrega elektrona. V stacionarnem stanju je $\lvert\psi\rvert^2$ stalen.
- *Smeri vsakega atoma.* Prost atom v stanju z $l = 1$ sam od sebe nima izbrane osi $z$. Vsota $\lvert\psi\rvert^2$ po vseh $m$ je krogelno simetrična.

Od kod potem svetloba? Med prehodom je stanje superpozicija obeh stacionarnih. Njuni fazi tečeta različno hitro, zato gostota in z njo dipolni moment nihata s frekvenco $(E_2 - E_1)/h$, prav s frekvenco izsevane svetlobe. Dipolni moment je lahko od nič različen le, če velja **izbirno pravilo**

$$\Delta l = \pm1$$

$$\Delta m = 0, \pm1$$

Zato $2\mathrm p \to 1\mathrm s$ močno sveti, $2\mathrm s \to 1\mathrm s$ pa ne.

### Večji naboj: ioni in rentgenske črte

V ionih z enim elektronom ($\mathrm{He^+}$, $\mathrm{Li^{2+}}$) energije rastejo z $Z^2$, razdalje se krčijo z $1/Z$. Črta $2 \to 1$ v $\mathrm{He^+}$ je tako pri $30{,}4\,\mathrm{nm}$ namesto pri $121{,}6\,\mathrm{nm}$.

Kaj pa nevtralen težek atom? Če hiter elektron ali foton iz njega izbije elektron z $n = 1$, luknjo zapolni eden od zunanjih. Pri tem lahko nastane foton, ki je rentgenski, ker je notranji elektron vezan mnogo močneje. (Energijo lahko namesto fotona odnese drug elektron.) Prehod z $n = 2$ na $n = 1$ imenujemo **črta $\mathrm K_\alpha$**. Moseley je leta 1913 ugotovil, da koren njene frekvence z vrstnim številom raste skoraj premo:

$$h\nu \approx \frac{3}{4}\,hcR_\infty\,(Z - 1)^2$$

:::risba graf
opis: Moseleyeva premica. Na vodoravni osi je vrstno število, na navpični koren energije črte K alfa v kiloelektronvoltih. Premica seka vodoravno os pri 1. Izmerjene točke so Al 13 pri 1,22, Fe 26 pri 2,53, Cu 29 pri 2,84, Mo 42 pri 4,18, Ag 47 pri 4,71 in W 74 pri 7,70. Točka za volfram je opazno nad premico, ki da 7,37.
x: 0 .. 80 | 10 | Z
y: 0 .. 8 | 1 | √(E / keV)
f: 0,101016*(x-1) | siva | 1 .. 80
točka: 13; 1,219 | Al | nad levo | modra
točka: 26; 2,531 | Fe | nad levo | modra
točka: 29; 2,837 | Cu | desno | modra
točka: 42; 4,181 | Mo | nad levo | modra
točka: 47; 4,708 | Ag | desno | modra
točka: 74; 7,702 | W | nad levo | modra
podnapis: Črta je formula, točke so meritve
:::

Faktor $\frac{3}{4}$ je $\frac{1}{1^2} - \frac{1}{2^2}$, tako kot pri vodiku. Formula je približek. Pri bakru se zmoti za $0{,}6\,\%$, pri volframu za $8\,\%$, ker tam relativistični popravki niso več majhni.

Pomen je bil velik: vrstno število je postalo merljiva količina, naboj jedra. Kobalt ($Z = 27$) stoji v periodnem sistemu pred nikljem ($Z = 28$), čeprav ima večjo povprečno atomsko maso. Rentgenske črte so pokazale, da je tak vrstni red pravilen.

:::premisli
V Moseleyevi formuli za $\mathrm K_\alpha$ stoji $(Z - 1)^2$ in ne $Z^2$. Kateri elektron je kriv za enico?
---
Lupina $n = 1$ sprejme dva elektrona. Eden je izbit, drugi je ostal. Elektron, ki pada z $n = 2$, zato čuti naboj jedra, zmanjšan približno za en osnovni naboj. Razlaga je poenostavljena in enica ni natančna konstanta: odboj z drugimi elektroni in relativistični popravki jo malo spremenijo. Pri prehodih na $n = 2$ je zaslanjajočih elektronov več in odštevek je mnogo večji.
:::

### Črte v magnetnem polju

Elektronu s tirno vrtilno količino pripada magnetni moment, v smeri polja velik $-\mu_Bm$. Tu je $\mu_B = \frac{e_0\hbar}{2m_e}$ Bohrov magneton. V polju $B$ vzdolž osi $z$ se energija spremeni za

$$\Delta E = \mu_BmB$$

Nivo $l$ se razcepi na $2l + 1$ enako razmaknjenih podnivojev. Od tod ime *magnetno* kvantno število.

:::risba skica
opis: Zeemanov razcep prehoda z nivoja p na nivo s. Brez polja je ena črta. V polju se nivo p razcepi na tri podnivoje z m = 1, 0 in −1, nivo s ostane en sam. Trije prehodi imajo tri različne energije.
območje: 0; 0 .. 12; 8
enota: 24
črta: 0,6; 6 -> 3,4; 6 | debelo
črta: 0,6; 1,2 -> 3,4; 1,2 | debelo
puščica: 2; 6 -> 2; 1,3 | | desno | siva
črta: 3,4; 6 -> 5; 7 | siva črtkano
črta: 3,4; 6 -> 5; 6 | siva črtkano
črta: 3,4; 6 -> 5; 5 | siva črtkano
črta: 3,4; 1,2 -> 5; 1,2 | siva črtkano
črta: 5; 7 -> 9,4; 7 | debelo
črta: 5; 6 -> 9,4; 6 | debelo
črta: 5; 5 -> 9,4; 5 | debelo
črta: 5; 1,2 -> 9,4; 1,2 | debelo
puščica: 6; 7 -> 6; 1,3 | | desno | modra
puščica: 7,2; 6 -> 7,2; 1,3 | | desno | oranžna
puščica: 8,4; 5 -> 8,4; 1,3 | | desno | zelena
napis: 10,8; 7 | m = 1 | sredina
napis: 10,8; 6 | m = 0 | sredina
napis: 10,8; 5 | m = −1 | sredina
napis: 10,8; 1,2 | m = 0 | sredina
napis: 2; 0,4 | brez polja | sredina
napis: 7,2; 0,4 | v polju B | sredina
podnapis: Ena črta postane trojica
:::

Ker je dovoljen le $\Delta m = 0, \pm1$, nastanejo **tri črte** z razmikom

$$\Delta\nu = \frac{\mu_BB}{h}$$

To je $14{,}0\,\mathrm{GHz}$ na teslo, ne glede na barvo črte in na $l$. Vse tri vidimo, če gledamo pravokotno na polje; vzdolž polja srednje ni. Razcepu pravimo **normalni Zeemanov pojav**. Tak je pri prehodih, pri katerih je skupni spin v obeh stanjih nič, na primer pri rdeči kadmijevi črti. Pri vodiku in natriju se v običajnih poljih vmeša še spin in vzorec je bogatejši. O tem govori naslednja lekcija.

## Rešeni primeri

V primerih so $hc = 1239{,}842\,\mathrm{eV\,nm}$, $R_{\mathrm H} = 109\,677{,}58\,\mathrm{cm^{-1}}$, $hcR_\infty = 13{,}60569\,\mathrm{eV}$, $a = 52{,}95\,\mathrm{pm}$, $\mu_B/h = 13{,}9962\,\mathrm{GHz/T}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$.

### Primer 1 (lažji): katera črta je to

V vodikovi svetilki izmerimo v zraku črto pri $486{,}135\,\mathrm{nm}$. Lomni količnik zraka je $1{,}000279$. Kolikšna je energija fotona in med katerima nivojema poteka prehod, če se konča na $n_1 = 2$?

**Podatki:** $\lambda_{\mathrm{zrak}} = 486{,}135\,\mathrm{nm}$, lomni količnik $1{,}000279$, $n_1 = 2$
**Iščemo:** $E$, $n_2$

:::formula
$\lambda = 1{,}000279\,\lambda_{\mathrm{zrak}}$, $\quad E = \dfrac{hc}{\lambda}$, $\quad \dfrac{R_{\mathrm H}}{n_2^2} = \dfrac{R_{\mathrm H}}{n_1^2} - \dfrac{1}{\lambda}$
:::

**Rešitev:**

1. Formula velja za vakuum, zato najprej preračunamo: $1{,}000279 \cdot 486{,}135 \approx 486{,}271$ (v $\mathrm{nm}$).
2. Energija: $\dfrac{1239{,}842}{486{,}271} \approx 2{,}550$ (v $\mathrm{eV}$).
3. Valovno število: $\dfrac{10^7}{486{,}271} \approx 20\,564{,}7$ (v $\mathrm{cm^{-1}}$).
4. Spodnji člen je $\dfrac{109\,677{,}58}{4} \approx 27\,419{,}4$. Zgornji je razlika: $27\,419{,}4 - 20\,564{,}7 = 6854{,}7$.
5. $n_2^2 = \dfrac{109\,677{,}58}{6854{,}7} \approx 16{,}00$, torej $n_2 = 4$.
6. Odgovor: foton ima $2{,}55\,\mathrm{eV}$, prehod je $4 \to 2$. Da je izid skoraj natanko celo število, je močna potrditev.

### Primer 2: atom, velik kot bakterija

Teleskop opazuje prehod vodika $110 \to 109$. (a) Kolikšni sta frekvenca in valovna dolžina? (b) Kolikšen je polmer $n^2a$ pri $n = 110$ in kolikšna energija zadošča za ionizacijo? (c) V istem oblaku je helij, ki mu en elektron kroži daleč zunaj iona $\mathrm{He^+}$. Zakaj je njegova črta skoraj pri isti frekvenci in za koliko je premaknjena?

**Podatki:** $n_1 = 109$, $n_2 = 110$, $\mu/m_e = 0{,}9994557$ za $\mathrm H$ in $0{,}9998629$ za $\mathrm{He}$
**Iščemo:** $\nu$, $\lambda$, $r$, $E_{\mathrm i}$, $\Delta\nu$

:::formula
$\nu = cR_{\mathrm H}\left(\dfrac{1}{n_1^2} - \dfrac{1}{n_2^2}\right)$, $\quad r = n^2a$, $\quad E_{\mathrm i} = \dfrac{13{,}598\,\mathrm{eV}}{n^2}$
:::

**Rešitev:**

1. (a) Razlika členov je $\dfrac{1}{109^2} - \dfrac{1}{110^2} = \dfrac{219}{11881 \cdot 12100} \approx 1{,}52337 \cdot 10^{-6}$.
2. $cR_{\mathrm H} = 2{,}99792 \cdot 10^{10} \cdot 109\,677{,}58 \approx 3{,}28805 \cdot 10^{15}$ (v $\mathrm{Hz}$), zato je $\nu \approx 5{,}0089 \cdot 10^9\,\mathrm{Hz}$ in $\lambda \approx 5{,}985\,\mathrm{cm}$.
3. (b) $r = 12100 \cdot 52{,}95\,\mathrm{pm} \approx 0{,}641\,\mathrm{\mu m}$, premer torej $1{,}3\,\mathrm{\mu m}$.
4. $E_{\mathrm i} = \dfrac{13{,}598}{12100} \approx 1{,}12 \cdot 10^{-3}$ (v $\mathrm{eV}$).
5. (c) Oddaljeni elektron čuti jedro z nabojem $2e_0$ in notranji elektron skupaj, torej naboj $+e_0$ kot pri vodiku. Razlika ostane v reducirani masi: $\dfrac{0{,}9998629}{0{,}9994557} \approx 1{,}000407$.
6. Premik je $4{,}07 \cdot 10^{-4} \cdot 5008{,}9 \approx 2{,}04$ (v $\mathrm{MHz}$), helijeva črta je višje.
7. Odgovor: frekvenca je $5009\,\mathrm{MHz}$, atom meri približno $1{,}3\,\mathrm{\mu m}$, za ionizacijo zadošča tisočinka elektronvolta. Zato tak atom preživi le v zelo redkem plinu. Helijeva črta je $2{,}04\,\mathrm{MHz}$ višje; iz razmerja jakosti ocenijo delež helija.

### Primer 3 (izpitna raven): kaj je v odpadni elektroniki

Rentgenski analizator osvetli kontakt iz odpadne elektronike in zazna črte $\mathrm K_\alpha$ pri $7{,}48$; $8{,}05$ in $8{,}64\,\mathrm{keV}$. (a) Kateri elementi so to? (b) Kolikšna je valovna dolžina druge črte? (c) Elektron $1\mathrm s$ je v teh elementih vezan z $8{,}33$; $8{,}98$ in $9{,}66\,\mathrm{keV}$. Katere od črt dobimo pri napetosti rentgenske cevi $9{,}2\,\mathrm{kV}$? (d) Spajka da črto pri $25{,}27\,\mathrm{keV}$. Moseleyeva formula napove antimon ($Z = 51$), v resnici je kositer ($Z = 50$). Od kod napaka in kako se ji izogneš?

**Podatki:** energije črt in vezavne energije v besedilu, $\frac{3}{4}hcR_\infty = 10{,}2043\,\mathrm{eV}$
**Iščemo:** $Z$, $\lambda$, vidne črte, vzrok napake

:::formula
$Z \approx 1 + \sqrt{\dfrac{h\nu}{10{,}2043\,\mathrm{eV}}}$, $\quad \lambda = \dfrac{hc}{h\nu}$
:::

**Rešitev:**

1. (a) $\sqrt{7480/10{,}2043} \approx 27{,}07$, $\sqrt{8050/10{,}2043} \approx 28{,}09$, $\sqrt{8640/10{,}2043} \approx 29{,}10$. Prištejemo $1$ in zaokrožimo: $Z = 28$, $29$, $30$. To so nikelj, baker in cink.
2. (b) $\lambda = \dfrac{1239{,}842}{8050} \approx 0{,}1540$ (v $\mathrm{nm}$).
3. (c) Za črto mora najprej nastati luknja v $n = 1$. Energija same črte ne zadošča: elektron $1\mathrm s$ moramo spraviti *iz atoma*, ne le do $n = 2$, ki je zaseden. Fotoni iz cevi imajo največ $9{,}2\,\mathrm{keV}$, kar je dovolj za nikelj in baker, za cink pa ne.
4. (d) $\sqrt{25\,270/10{,}2043} \approx 49{,}76$, torej $Z \approx 50{,}8$. Pri $Z = 50$ formula da $10{,}2043 \cdot 49^2 \approx 24\,501$ (v $\mathrm{eV}$), kar je $3\,\%$ manj od meritve. Relativistični popravki z $Z$ rastejo in energijo povečajo.
5. Odgovor: kontakt vsebuje nikelj, baker in cink (na primer ponikljana medenina), pri $9{,}2\,\mathrm{kV}$ cinkove črte ni. Pri težjih elementih črte primerjamo z *izmerjenimi* tabelami ali umerimo na znani črti; formula razloži vzorec, za določanje elementa pa ni dovolj natančna.

### Primer 4 – zdaj ti: rdeča kadmijeva črta v magnetu

Kadmijeva črta pri $643{,}847\,\mathrm{nm}$ kaže normalni Zeemanov pojav. Svetilka je v polju $1{,}20\,\mathrm T$. Kolikšen je razmik sosednjih črt v frekvenci in v valovni dolžini? Kolikšno ločljivost $\lambda/\Delta\lambda$ potrebuje spektrometer?

**Podatki:** $\lambda = 643{,}847\,\mathrm{nm}$, $B = 1{,}20\,\mathrm T$
**Iščemo:** $\Delta\nu$, $\Delta\lambda$, $\lambda/\Delta\lambda$

:::formula
$\Delta\nu = \dfrac{\mu_BB}{h}$, $\quad \dfrac{\Delta\lambda}{\lambda} = \dfrac{\Delta\nu}{\nu}$, $\quad \nu = \dfrac{c}{\lambda}$
:::

**Rešitev:**

1. $\Delta\nu = 13{,}9962 \cdot 1{,}20 \approx 16{,}80$ (v $\mathrm{GHz}$).
2. Naprej sam: izračunaj $\nu$, razmerje in $\Delta\lambda$.

:::premisli
Kadmijeva črta pri $643{,}847\,\mathrm{nm}$ se v polju $1{,}20\,\mathrm T$ razcepi na tri z razmikom $16{,}80\,\mathrm{GHz}$. Kolikšna sta razmik v valovni dolžini in potrebna ločljivost?
---
$\nu = 2{,}99792 \cdot 10^8/(643{,}847 \cdot 10^{-9}) \approx 4{,}656 \cdot 10^{14}$ (v $\mathrm{Hz}$). Ločljivost je $4{,}656 \cdot 10^{14}/(1{,}680 \cdot 10^{10}) \approx 2{,}77 \cdot 10^4$, razmik pa $643{,}847/27\,700 \approx 0{,}0232$ (v $\mathrm{nm}$). To presega preproste šolske spektrometre, zato v praktikumu uporabijo interferometer.
:::

## Pogoste napake

- **»Orbitala je prostor, v katerem je elektron z verjetnostjo $90\,\%$.«** Orbitala je valovna funkcija. Ploskev z izbranim deležem je le način, kako jo narišemo.
- **»Črta v spektru je nivo.«** Črta je *razlika* dveh nivojev. Pri $-3{,}40\,\mathrm{eV}$ ni nobene črte s $3{,}40\,\mathrm{eV}$, razen meje Balmerjeve serije.
- **Nivoji navzgor redkejši.** V formuli je $1/n^2$, zato se razmiki proti vrhu manjšajo. Najdaljše valovne dolžine dajo prehodi med sosednjima visokima nivojema.
- **»Za $\mathrm K_\alpha$ zadošča energija črte.«** Nivo $n = 2$ je v težkem atomu zaseden. Elektron $1\mathrm s$ mora ven, kar zahteva več.
- **Bohrov tir pri $n = 1$ kot dokaz za $L = \hbar$.** Ujemanje energij ne potrdi predpostavke. V osnovnem stanju je $l = 0$ in $L = 0$.

## Povzetek

- **Spektralna črta** je razlika dveh nivojev:

$$\frac{1}{\lambda} = R_{\mathrm H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right)$$

- **Serije:** Lyman ($n_1 = 1$, UV), Balmer ($2$, vidna in UV), Paschen ($3$, IR).
- **Bohrov model** pravilno da energije ionov z enim elektronom, ne pa vrtilne količine in oblike.
- **Kvantna števila:** $n$ energija, $l$ velikost $L$, $m$ projekcija, $m_s$ spin; nivo ima $2n^2$ stanj.
- **Orbitala** je valovna funkcija; ima $l$ kotnih in $n - l - 1$ radialnih vozlov.
- **Velikost** raste kot $n^2/Z$, energija kot $Z^2/n^2$.
- **Moseley:** $h\nu \approx \frac{3}{4}hcR_\infty(Z - 1)^2$ za $\mathrm K_\alpha$.
- **Normalni Zeemanov pojav:** tri črte z razmikom $\mu_BB/h$, to je $14{,}0\,\mathrm{GHz/T}$.

## Za izpit

Znati moraš povedati:

- izpeljavo Bohrovih polmerov in energij ter vsaj tri mesta, kjer model odpove;
- nivojsko shemo vodika s tremi serijami in njihovimi mejami;
- pomen in dovoljene vrednosti $n$, $l$, $m$, $m_s$ ter dokaz za $2n^2$ stanj;
- definicijo orbitale, število kotnih in radialnih vozlov;
- Moseleyevo formulo, izvor faktorja $\frac{3}{4}$ in odštevka $1$;
- nastanek trojice v magnetnem polju in pogoj, pri katerem velja.

### Naloga 1

Skozi redek atomarni vodik v osnovnem stanju gre curek elektronov s kinetično energijo $12{,}5\,\mathrm{eV}$. (a) Katere črte vodik izseva? Izračunaj valovne dolžine v vakuumu. (b) Atom je vzbujen v $3\mathrm d$. Katere fotone odda, če upoštevamo samo električne dipolne prehode? Kaj pa atom v $3\mathrm p$? (c) V vročih zvezdah opazijo črto iona $\mathrm{He^+}$ za prehod $4 \to 3$. Kolikšna je njena valovna dolžina in najmanj koliko energije mora prejeti $\mathrm{He^+}$ v osnovnem stanju, da jo lahko odda? Za $\mathrm H$ je $E_1 = -13{,}5983\,\mathrm{eV}$, za $\mathrm{He^+}$ je $E_1 = -54{,}415\,\mathrm{eV}$. Odriv atomov zanemari.

**Rešitev:**

1. (a) Za vzbuditev iz $n = 1$ je potrebno $13{,}5983 \cdot \frac{3}{4} \approx 10{,}199$ do $n = 2$; $13{,}5983 \cdot \frac{8}{9} \approx 12{,}087$ do $n = 3$ in $13{,}5983 \cdot \frac{15}{16} \approx 12{,}748$ do $n = 4$ (v $\mathrm{eV}$). Elektron sme oddati del energije, zato sta dosegljiva $n = 2$ in $n = 3$.
2. Iz $n = 3$ in $n = 2$ so mogoči prehodi $3 \to 1$, $2 \to 1$, $3 \to 2$:
   $$\lambda_{31} = \frac{1239{,}842}{12{,}0874} \approx 102{,}57\,\mathrm{nm}$$
   $$\lambda_{21} = \frac{1239{,}842}{10{,}1987} \approx 121{,}57\,\mathrm{nm}$$
   $$\lambda_{32} = \frac{1239{,}842}{1{,}8887} \approx 656{,}5\,\mathrm{nm}$$
3. (b) Iz $3\mathrm d$ ($l = 2$) dovoljuje $\Delta l = \pm1$ le stanje $2\mathrm p$, od tam $1\mathrm s$. Atom odda natanko dva fotona, pri $656{,}5$ in $121{,}57\,\mathrm{nm}$.
4. Iz $3\mathrm p$ gre v $1\mathrm s$ (en foton, $102{,}57\,\mathrm{nm}$) ali v $2\mathrm s$ ($656{,}5\,\mathrm{nm}$). V $2\mathrm s$ se ustavi, ker stanja $\mathrm p$, ki bi bilo občutno nižje, ni. Tam počaka na trk ali na mnogo počasnejši prehod z dvema fotonoma.
5. (c) $\Delta E = 54{,}415\left(\frac{1}{9} - \frac{1}{16}\right) \approx 2{,}6452$ (v $\mathrm{eV}$) in $\lambda = \dfrac{1239{,}842}{2{,}6452} \approx 468{,}7$ (v $\mathrm{nm}$).
6. Najprej mora priti v $n = 4$: $54{,}415 \cdot \frac{15}{16} \approx 51{,}01$ (v $\mathrm{eV}$).
7. Odgovor: vodik odda črte pri $102{,}57$; $121{,}57$ in $656{,}5\,\mathrm{nm}$. Modra črta $\mathrm{He^+}$ pri $468{,}7\,\mathrm{nm}$ zahteva vzbuditev s $51\,\mathrm{eV}$ ali zajetje elektrona na $\mathrm{He^{2+}}$. Zato jo povezujemo z zelo vročim plinom.

### Naloga 2

Stanje z $l = n - 1$ v vodiku ima radialno gostoto $P(r) = Cr^{2n}\mathrm e^{-2r/(na)}$. (a) Poišči vrh. (b) Izračunaj $\langle r\rangle$ in standardni odklon $\sigma_r$. (c) Kolikšno je razmerje $\sigma_r/\langle r\rangle$ pri $n = 1$ in $n = 110$? (d) Primerjaj frekvenco prehoda $110 \to 109$ ($5{,}009\,\mathrm{GHz}$) s frekvenco kroženja po Bohrovem tiru, $\nu_{\mathrm{kr}} = 2cR_{\mathrm H}/n^3$, pri $n = 110$ in $n = 109$. Vzemi $cR_{\mathrm H} = 3{,}28805 \cdot 10^{15}\,\mathrm{Hz}$ in $\int_0^\infty x^k\mathrm e^{-x}\,\mathrm dx = k!$

**Rešitev:**

1. (a) $\frac{P'}{P} = \frac{2n}{r} - \frac{2}{na}$ je nič pri $r = n^2a$, kar je Bohrov polmer.
2. (b) Z $x = \frac{2r}{na}$ je gostota sorazmerna z $x^{2n}\mathrm e^{-x}$. Povprečji sta $\langle x\rangle = \frac{(2n + 1)!}{(2n)!} = 2n + 1$ in $\langle x^2\rangle = (2n + 2)(2n + 1)$.
3. Sledi $\langle r\rangle = \frac{na}{2}(2n + 1)$. Varianca $x$ je $(2n + 1)(2n + 2 - 2n - 1) = 2n + 1$, zato je
   $$\sigma_r = \frac{na}{2}\sqrt{2n + 1}$$
4. (c) Razmerje je $\frac{1}{\sqrt{2n + 1}}$: pri $n = 1$ je $\frac{1}{\sqrt 3} \approx 0{,}577$, pri $n = 110$ pa $\frac{1}{\sqrt{221}} \approx 0{,}0673$.
5. (d) $\dfrac{2 \cdot 3{,}28805 \cdot 10^{15}}{110^3} \approx 4{,}941 \cdot 10^9$ in $\dfrac{2 \cdot 3{,}28805 \cdot 10^{15}}{109^3} \approx 5{,}078 \cdot 10^9$ (v $\mathrm{Hz}$). Frekvenca prehoda je med njima.
6. Odgovor: pri velikem $n$ je elektron v takem stanju v ozki lupini okrog Bohrovega polmera, sevanje pa ima približno frekvenco kroženja. Pri $n = 1$ je porazdelitev široka in slika tira nima smisla. Temu, da se pri velikih kvantnih številih izidi približajo klasičnim, pravimo **korespondenčno načelo**.

### Naloga 3

a) Izpelji Bohrove energije za ion z nabojem jedra $Ze_0$ in enim elektronom. Predpostavki natančno navedi. b) Dokaži, da ima nivo $n$ skupaj $2n^2$ stanj. c) Naštej kvantna števila vseh stanj $3\mathrm p$ in povej, koliko kotnih in radialnih vozlov ima orbitala. d) Utemelji, ali drži: »Model, ki pravilno napove vse energije vodika, pravilno opiše tudi gibanje elektrona.«

**Rešitev:**

1. a) Predpostavki: elektron kroži pod vplivom električne sile in na dovoljenih tirih ne seva; vrtilna količina je $\mu vr = n\hbar$. Iz $\mu v^2r = \frac{Ze_0^2}{4\pi\varepsilon_0}$ in $\mu vr = n\hbar$ z deljenjem dobimo $v = \frac{Ze_0^2}{4\pi\varepsilon_0n\hbar}$.
2. Skupna energija je $\frac{1}{2}\mu v^2 - \mu v^2 = -\frac{1}{2}\mu v^2$, torej
   $$E_n = -\frac{\mu Z^2e_0^4}{2(4\pi\varepsilon_0)^2\hbar^2}\,\frac{1}{n^2}$$
3. b) Za $l = 0, \dots, n - 1$ je vsota $\sum(2l + 1) = n(n - 1) + n = n^2$, spin da faktor $2$.
4. c) $n = 3$, $l = 1$, $m \in \{-1, 0, 1\}$, $m_s = \pm\frac{1}{2}$: šest stanj. Kotni vozel je eden, radialnih je $3 - 1 - 1 = 1$.
5. d) Ne drži. Bohrov model da $L = \hbar$ v osnovnem stanju, medtem ko je $L = 0$; napove ploščat atom, izmerjena porazdelitev pa je krogelno simetrična. Ista množica energij lahko sledi iz različnih predpostavk. Model presojamo po vseh napovedih, ne le po eni.

## Drugače: Z analogijo

Opna bobna lahko niha na veliko načinov. Pri osnovnem se cela dviga in spušča. Pri višjih na njej nastanejo črte, ki mirujejo: nekatere so premeri, druge krogi. Vsak način ima svojo frekvenco in ga označita dve celi števili, število premerov in število krogov.

Orbitale so trirazsežna različica istega:

| boben | atom |
|---|---|
| mirujoči premer | kotni vozel |
| mirujoči krog | radialni vozel |
| rob opne miruje | funkcija v neskončnosti pade na nič |
| frekvenca načina | energija stanja |

Cela števila torej ne pridejo iz kakega posebnega ukaza elektronu, temveč iz robnih pogojev: samo nekateri vzorci se »iztečejo«.

Kje analogija odpove? Opna se res premika in odmik v vsaki točki vidimo. Valovne funkcije ne vidimo; merljiv je $\lvert\psi\rvert^2$ kot verjetnost. Bobnove frekvence tudi niso v razmerjih $1/n^2$ in dva načina z enako vsoto premerov in krogov imata različni frekvenci. Ta enakost je posebnost privlaka $1/r$.

## Drugače: Uporaba v stroki

**Kontrola elektronike.** Evropska direktiva 2011/65/EU za električno in elektronsko opremo dovoljuje v homogenem materialu največ $0{,}1\,\%$ svinca (masni delež), z navedenimi izjemami. Za hiter pregled uporabijo rentgensko fluorescenco, kot v Primeru 3. Pri svincu opazujejo črte pri $10{,}55$ in $12{,}61\,\mathrm{keV}$, ki nastanejo s prehodi na $n = 2$. Prva skoraj sovpada z arzenovo $\mathrm K_\alpha$ pri $10{,}54\,\mathrm{keV}$, zato svinec ob morebitnem arzenu določijo po drugi.

**Onesnažena tla.** Isti ročni aparat na terenu pokaže, kje je v zemlji preveč svinca ali cinka. Vzorce, ki so blizu mejne vrednosti, preverijo še v laboratoriju.

**Radijska astronomija.** Radijski valovi gredo skozi medzvezdni prah, ki vidno svetlobo zakrije. S črtami, kot je $110 \to 109$, določajo hitrosti in temperature oblakov ioniziranega vodika v oddaljenih delih Galaksije.

**Senzorji polja.** Atomi rubidija ali cezija z enim elektronom pri velikem $n$ so izjemno občutljivi na električno polje, ker je naboj razmaknjen. Z laserji jih pripravijo v stekleni celici in iz razcepa ali premika črt merijo mikrovalovna polja.

**Polprevodniki.** Elektron, vezan na primesni atom fosforja v siliciju, ima nivoje, podobne vodikovim. Kristal privlak zasloni in efektivna masa je manjša, zato je vezavna energija le nekaj deset milielektronvoltov. Pri sobni temperaturi in zmerni koncentraciji so take primesi zato večinoma ionizirane.

## Preveri se

? Kaj je orbitala $2\mathrm p_z$ vodikovega atoma?
- Tir v obliki osmice, po katerem elektron kroži okrog jedra.
~ Tirov v stacionarnih stanjih ni. Oblika kaže velikost funkcije, ne poti.
- Območje, v katerem se elektron po definiciji nahaja z verjetnostjo 90 %.
~ Delež 90 % je dogovor za risanje ploskve. Funkcija sega tudi čez njo.
+ Valovna funkcija elektrona z $n = 2$, $l = 1$, $m = 0$.
- Porazdelitev, ki jo dobimo s seštevanjem vseh treh stanj z $l = 1$.
~ Vsota gostot po vseh treh m je krogelno simetrična in nima oblike p.
> Orbitala je funkcija kraja. Kvadrat njene absolutne vrednosti je verjetnostna gostota.

? Razvrsti prehode od najdaljše do najkrajše valovne dolžine.
1. vodik, $110 \to 109$
2. vodik, $4 \to 3$
3. vodik, $3 \to 2$
4. vodik, $2 \to 1$
5. baker, $\mathrm K_\alpha$
> Približno $6\,\mathrm{cm}$; $1{,}9\,\mathrm{\mu m}$; $656\,\mathrm{nm}$; $122\,\mathrm{nm}$ in $0{,}15\,\mathrm{nm}$.

? Kaj se zgodi s črto $\mathrm K_\alpha$ bakra ($8{,}05\,\mathrm{keV}$), če napetost rentgenske cevi z $20\,\mathrm{kV}$ znižamo na $8{,}5\,\mathrm{kV}$? Elektron $1\mathrm s$ je v bakru vezan z $8{,}98\,\mathrm{keV}$.
- Premakne se k nižji energiji.
~ Lego črte določajo nivoji bakra, ne napetost cevi.
- Ostane, ker je $8{,}5\,\mathrm{keV}$ več od energije črte.
~ Luknja nastane šele, ko elektron 1s zapusti atom. Za to je potrebnih 8,98 keV.
+ Izgine, ker se luknje v lupini $n = 1$ ne morejo več narediti.
- Razcepi se na tri črte.
~ Trojica nastane v magnetnem polju, ne zaradi nižje napetosti.
> Nivo $n = 2$ je zaseden, zato elektrona $1\mathrm s$ ne moremo spraviti le do tja.

? Na nivojski shemi vodika je narisan prehod. Kolikšna je valovna dolžina izsevane svetlobe v vakuumu, v nanometrih? Vzemi $hc = 1239{,}8\,\mathrm{eV\,nm}$.
:::risba skica
opis: Nivojska shema vodika v elektronvoltih z nivoji −3,40; −1,51 in −0,54. Puščica kaže z nivoja −0,54 na nivo −3,40.
območje: 0; -5 .. 12; 0,6
enota: 24
črta: 2,8; -0,54 -> 10; -0,54 | debelo
črta: 2,8; -1,51 -> 10; -1,51 | debelo
črta: 2,8; -3,4 -> 10; -3,4 | debelo
napis: 1,3; -0,54 | −0,544 | sredina
napis: 1,3; -1,51 | −1,511 | sredina
napis: 1,3; -3,4 | −3,400 | sredina
napis: 11; -0,54 | n = 5 | sredina
napis: 11; -1,51 | n = 3 | sredina
napis: 11; -3,4 | n = 2 | sredina
puščica: 6,4; -0,54 -> 6,4; -3,3 | | desno | modra
napis: 6,4; -4,5 | energije v eV | sredina
:::
= 434 | 1,5
~ 365 | Računal si z energijo spodnjega nivoja 3,40 eV. Foton dobi razliko nivojev.
~ 2279 | Računal si z energijo zgornjega nivoja. Potrebna je razlika.
~ 656 | To je prehod 3 → 2; puščica se začne pri n = 5.
> $\Delta E = 3{,}400 - 0{,}544 = 2{,}856$ (v $\mathrm{eV}$) in $\lambda = 1239{,}8/2{,}856 \approx 434$ (v $\mathrm{nm}$), vijolična črta.

? Analizator izmeri črto $\mathrm K_\alpha$ pri $17{,}48\,\mathrm{keV}$. Kolikšno je po Moseleyevi formuli vrstno število elementa, zaokroženo na celo število? Vzemi $hcR_\infty = 13{,}606\,\mathrm{eV}$.
= 42
~ 41 | Koren da Z − 1. Prišteti moraš še zaslanjanje drugega elektrona 1s.
~ 37 | Izpustil si faktor 3/4 za prehod z n = 2 na n = 1.
~ 36 | Izpustil si faktor 3/4 in odštevek 1.
> $\sqrt{17\,480/10{,}2045} \approx 41{,}4$, zato je $Z \approx 42{,}4$. Element je molibden.

:::simboli
\lambda | valovna dolžina v vakuumu | \lambda = \frac{c}{\nu} | m
\lambda_{\mathrm{zrak}} | valovna dolžina v zraku | | m
\lambda_{31}, \lambda_{21}, \lambda_{32} | valovne dolžine prehodov med nivoji v indeksu | | m
R_{\mathrm H} | Rydbergova konstanta za vodik | R_{\mathrm H} = R_\infty\frac{\mu}{m_e} | cm^{-1}
R_\infty | Rydbergova konstanta za neskončno težko jedro | | m^{-1}
n | glavno kvantno število | | –
n_1, n_2 | glavni kvantni števili spodnjega in zgornjega nivoja | | –
l | tirno kvantno število | | –
m | magnetno kvantno število | | –
m_s | spinsko kvantno število | | –
\Delta l | sprememba tirnega kvantnega števila | | –
\Delta m | sprememba magnetnega kvantnega števila | | –
E | energija fotona | E = \frac{hc}{\lambda} | eV
E_n | energija n-tega nivoja | E_n = -hcR_\infty\frac{\mu}{m_e}\frac{Z^2}{n^2} | eV
E_{\mathrm i} | ionizacijska energija | | eV
\Delta E | sprememba ali razlika energije | | eV
L | velikost tirne vrtilne količine | L = \sqrt{l(l + 1)}\,\hbar | J\,s
\mu | reducirana masa | \mu = \frac{m_eM}{m_e + M} | kg
m_e | masa elektrona | | kg
M | masa jedra | | kg
v | hitrost na Bohrovem tiru | | m/s
r | razdalja od jedra | | m
r_n | polmer n-tega Bohrovega tira | r_n = \frac{n^2}{Z}a | m
a | dolžina, po kateri merimo atom | a = \frac{4\pi\varepsilon_0\hbar^2}{\mu e_0^2} | m
Z | vrstno število | | –
e_0 | osnovni naboj | | C
\varepsilon_0 | influenčna konstanta | | A\,s\,V^{-1}\,m^{-1}
\hbar | reducirana Planckova konstanta | \hbar = \frac{h}{2\pi} | J\,s
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
\nu | frekvenca | \nu = \frac{c}{\lambda} | s^{-1}
\Delta\nu | razmik frekvenc | \Delta\nu = \frac{\mu_BB}{h} | s^{-1}
\Delta\lambda | razmik valovnih dolžin | | m
\mu_B | Bohrov magneton | \mu_B = \frac{e_0\hbar}{2m_e} | J/T
B | gostota magnetnega polja | | T
P | radialna verjetnostna gostota | P = r^2\lvert R\rvert^2 | m^{-1}
R | radialni del valovne funkcije | | m^{-3/2}
\sigma_r | standardni odklon razdalje | | m
:::

<<RACUN
vrednost: 4/3*pi*0.6287^3*25 | 26.0
vrednost: 1.000279*486.135 | 486.271
vrednost: 1239.842/486.271 | 2.5497
vrednost: 10^7/486.271 | 20564.7
vrednost: 109677.58/4 | 27419.4
vrednost: 109677.58/6854.7 | 16.0
vrednost: 10^7/109677.58 | 91.176
vrednost: 4*10^7/109677.58 | 364.705
vrednost: 9*10^7/109677.58 | 820.59
vrednost: 4*10^7/(3*109677.58) | 121.568
vrednost: 36*10^7/(5*109677.58) | 656.470
vrednost: 144*10^7/(7*109677.58) | 1875.63
vrednost: 121.568/4 | 30.39
enako: 1/109^2-1/110^2 | 219/(11881*12100)
vrednost: 219/(11881*12100)*10^6 | 1.52337
vrednost: 2.99792458*1.0967758 | 3.288051
vrednost: 3.288051*1.52337 | 5.00892
vrednost: 29.9792/5.00892 | 5.985
vrednost: 12100*52.95/10^6 | 0.6407
vrednost: 13.598/12.100 | 1.1238
vrednost: 0.9998629/0.9994557 | 1.000407
vrednost: 0.000407*5008.9 | 2.039
vrednost: sqrt(7480/10.2043) | 27.07
vrednost: sqrt(8050/10.2043) | 28.09
vrednost: sqrt(8640/10.2043) | 29.10
vrednost: sqrt(25270/10.2043) | 49.76
vrednost: 10.2043*49^2 | 24500.5
vrednost: 1239.842/8050 | 0.15402
vrednost: 13.9962*1.2 | 16.795
vrednost: 299792.458/643.847 | 465.627
vrednost: 465627/16.795 | 27724
vrednost: 643.847/27724 | 0.02322
vrednost: 13.5983*3/4 | 10.1987
vrednost: 13.5983*8/9 | 12.0874
vrednost: 13.5983*15/16 | 12.7484
vrednost: 1239.842/12.0874 | 102.573
vrednost: 1239.842/10.1987 | 121.569
vrednost: 1239.842/(13.5983*5/36) | 656.47
vrednost: 54.415*(1/9-1/16) | 2.64517
vrednost: 1239.842/2.64517 | 468.72
vrednost: 54.415*15/16 | 51.014
odvod: x^(2*3)*exp(-2*x/3) | x | (6/x-2/3)*x^6*exp(-2*x/3)
enako: (2*n+2)*(2*n+1)-(2*n+1)^2 | 2*n+1
vrednost: 1/sqrt(221) | 0.06727
vrednost: 2*3.28805*10^6/110^3 | 4.9407
vrednost: 2*3.28805*10^6/109^3 | 5.0780
vrednost: 1239.8/2.856 | 434.1
vrednost: 1+sqrt(17480/(0.75*13.606)) | 42.39
vrednost: 10.2043*28^2/8047.82 | 0.9941
vrednost: 10.2043*73^2/59318 | 0.9167
vrednost: sqrt(10.2043/1000) | 0.101016
integral: 4*x^2*exp(-2*x) | x | 0 | oo | 1
>>
