---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Pilotiraš kapsulo $400\,\mathrm{km}$ nad Zemljo. Na isti krožnici, $10\,\mathrm{km}$ pred tabo, leti postaja. Za hip vžgeš motor in hitrost povečaš za $5\,\mathrm{m/s}$, naravnost proti njej. Napovej, kje boš po enem obhodu.

Izračun da neprijeten odgovor: približno $83\,\mathrm{km}$ **bolj zadaj** kot prej. Podobno težavo je imela leta 1965 posadka plovila Gemini 4. Raketni stopnji se je skušala približati s potiski proti njej, a ji ni uspelo; nekaj težav je povzročila tudi stopnja sama, ki je izpuščala gorivo.

Drug prizor, kemijski laboratorij. V masnem spektrometru z orbitalno pastjo kroži ion okoli tanke elektrode, ki ga ves čas privlači. Nanjo ne pade, čeprav ga nič ne podpira.

Kapsula in ion imata skupno zgradbo: sila kaže proti središču in vrtilna količina se ohranja. Pri ionu to velja za gibanje pravokotno na elektrodo, nihanje vzdolž nje obravnavamo posebej. To zadošča, da gibanje v prostoru prevedemo na gibanje ene same točke po premici.

## Razlaga

### Dve telesi, eno gibanje

Telesi z masama $m_1$ in $m_2$ delujeta drugo na drugo s silo vzdolž zveznice, ki je odvisna le od razdalje. Zunanjih sil ni. Potencialna energija je $V(r)$, kjer je $\mathbf r = \mathbf r_1 - \mathbf r_2$. Šest koordinat zamenjamo z lego težišča $\mathbf R$ in z $\mathbf r$:

$$\mathbf r_1 = \mathbf R + \frac{m_2}{M}\mathbf r$$

$$\mathbf r_2 = \mathbf R - \frac{m_1}{M}\mathbf r$$

Skupna masa je $M = m_1 + m_2$. V kinetični energiji se mešana člena z $\dot{\mathbf R}\cdot\dot{\mathbf r}$ uničita, pri $\dot{\mathbf r}^2$ pa ostane $\frac{1}{2}\cdot\frac{m_1m_2^2 + m_2m_1^2}{M^2} = \frac{1}{2}\cdot\frac{m_1m_2}{M}$. Zato je

$$L = \tfrac{1}{2}M\dot{\mathbf R}^2 + \tfrac{1}{2}\mu\dot{\mathbf r}^2 - V(r)$$

**Definicija.** $\mu = \dfrac{m_1m_2}{m_1 + m_2}$ je **reducirana masa**.

Koordinate težišča so ciklične, zato se težišče giblje premo enakomerno. Ostane eno »telo« z maso $\mu$ v polju $V(r)$ okoli mirujočega središča. Če je eno telo mnogo težje, je $\mu$ skoraj enaka masi lažjega in središče skoraj sovpada s težjim telesom.

### Gibanje v ravnini in ploščine

**Definicija.** Sila je **centralna**, če kaže vzdolž zveznice s središčem. Tu jo opisuje $V(r)$, zato je njena radialna komponenta $F_r = -\frac{\mathrm dV}{\mathrm dr}$.

**Izrek.** Pri gibanju pod vplivom centralne sile se vrtilna količina $\boldsymbol\Gamma = \mu\,\mathbf r\times\dot{\mathbf r}$ ohranja, gibanje poteka v ravnini (ali na premici), zveznica pa v enakih časih opiše enake ploščine.

**Dokaz.** $\dot{\boldsymbol\Gamma} = \mu\,\dot{\mathbf r}\times\dot{\mathbf r} + \mathbf r\times\mathbf F = \mathbf 0$, ker je $\mathbf F$ vzporedna z $\mathbf r$. Pri $\boldsymbol\Gamma \neq \mathbf 0$ je $\mathbf r$ ves čas pravokoten na stalni vektor $\boldsymbol\Gamma$, torej v stalni ravnini; pri $\boldsymbol\Gamma = \mathbf 0$ je hitrost vzporedna z $\mathbf r$ in gibanje je premo. V polarnih koordinatah je velikost $\Gamma = \mu r^2\dot\varphi$. V času $\mathrm dt$ zveznica opiše trikotnik s ploščino $\frac{1}{2}r^2\,\mathrm d\varphi$, zato je

$$\frac{\mathrm dA}{\mathrm dt} = \frac{\Gamma}{2\mu}$$

$\blacksquare$

To je **drugi Keplerjev zakon**. Velja za vsako centralno silo, ne le za gravitacijo.

### Efektivna potencialna energija

V ravnini je $L = \frac{1}{2}\mu(\dot r^2 + r^2\dot\varphi^2) - V(r)$. Kot $\varphi$ je cikličen, njegov impulz je $\Gamma$. Tudi energija se ohranja; $\dot\varphi$ v njej izrazimo z $\Gamma$:

$$E = \tfrac{1}{2}\mu\dot r^2 + V_{\mathrm{ef}}(r)$$

$$V_{\mathrm{ef}}(r) = V(r) + \frac{\Gamma^2}{2\mu r^2}$$

To je energija točke, ki se giblje samo po premici $r > 0$. Dodatni člen je **centrifugalni zid**: majhna razdalja pri dani $\Gamma$ zahteva veliko prečno hitrost in s tem veliko energijo.

Pri gravitaciji je $V = -\dfrac{k}{r}$ s $k = Gm_1m_2 = GM\mu$. Graf je v enotah, v katerih je $k = 1$ in $\Gamma_0^2/\mu = 1$ za izbrano vrtilno količino $\Gamma_0$.

:::risba graf
opis: Efektivna potencialna energija za privlačno silo z 1/r² pri razmerju Γ²/Γ₀² = {p} in vodoravna črta energije E = {h}. Krivulja pri majhnih r strmo pade z neskončnosti, ima eno dolino in se od spodaj približuje nič. Pri začetnih vrednostih 1 in −0,3 črta energije krivuljo seka pri r približno 0,61 in 2,72; med tema razdaljama se telo giblje.
x: 0,2 .. 6 | 1 | r
y: -1 .. 0,8 | 0,2 | energija
drsnik: p | 0,5 .. 2 | 0,1 | 1 | kvadrat vrtilne količine, Γ²/Γ₀²
drsnik: h | -0,6 .. 0,4 | 0,05 | -0,3 | energija E
f: p/(2*x^2) - 1/x | modra debelo
f: h | oranžna črtkano
podnapis: Telo je lahko le tam, kjer je krivulja pod črto energije
:::

Telo je lahko le tam, kjer je $V_{\mathrm{ef}} \le E$. Kjer se črta in krivulja sekata, je $\dot r = 0$: razdalja doseže skrajno vrednost. V aplikaciji dvigni drsnik energije nad nič in poglej, kam izgine zunanje obračališče. Tabela velja za $\Gamma \neq 0$.

| energija | obračališča | gibanje |
|---|---|---|
| dno doline | $r$ stalen | krožnica |
| med dnom in $0$ | dve | vezano |
| $0$ ali več | eno | pobegne |

:::premisli
Privlačna sila z $V = -k/r$ telesa z vrtilno količino $\Gamma \neq 0$ ne more potegniti v točkasto središče. Ali to velja tudi za privlačno silo z $V = -C/r^3$, $C > 0$?
---
Ne. Centrifugalni člen raste kot $1/r^2$. Pri $-k/r$ blizu središča prevlada in zapre pot. Člen $-C/r^3$ pa je pri dovolj majhnih $r$ močnejši od njega, zato ima $V_{\mathrm{ef}}$ hrib namesto zidu. Telo, ki je že znotraj hriba in se giblje navznoter ali ima dovolj energije, da ga preskoči, pade v središče.
:::

### Kakšna je oblika tira

Časa se znebimo. Uvedemo $u = 1/r$ in računamo $u(\varphi)$. Iz $\dot\varphi = \Gamma u^2/\mu$ sledi

$$\dot r = -\frac{1}{u^2}\frac{\mathrm du}{\mathrm d\varphi}\dot\varphi = -\frac{\Gamma}{\mu}\frac{\mathrm du}{\mathrm d\varphi}$$

$$\ddot r = -\frac{\Gamma^2u^2}{\mu^2}\frac{\mathrm d^2u}{\mathrm d\varphi^2}$$

Vstavimo v Lagrangeovo enačbo $\mu\ddot r - \mu r\dot\varphi^2 = F_r$ in dobimo **enačbo tira** (Binetovo enačbo), ki velja za vsako centralno silo pri $\Gamma \neq 0$:

$$\frac{\mathrm d^2u}{\mathrm d\varphi^2} + u = -\frac{\mu F_r}{\Gamma^2u^2}$$

Pri gravitaciji je $F_r = -ku^2$. Desna stran postane konstanta $\mu k/\Gamma^2$, enačba pa je enačba nihala s premaknjenim ravnovesjem. Rešitev je $u = \frac{\mu k}{\Gamma^2} + B\cos(\varphi - \varphi_0)$ z $B \ge 0$.

Kot merimo od točke, ki je središču najbližja (**pericenter**), zato je $\varphi_0 = 0$. Označimo še $p = \frac{\Gamma^2}{\mu k}$ in $\varepsilon = Bp$. Potem je $u = \frac{1}{p}(1 + \varepsilon\cos\varphi)$ oziroma

$$r = \frac{p}{1 + \varepsilon\cos\varphi}$$

To je **stožnica** z goriščem v središču, $\varepsilon \ge 0$ je njena **ekscentričnost**. Prepoznamo jo v kartezičnih koordinatah: ker je $x = r\cos\varphi$, je $r = p - \varepsilon x$ in zato $x^2 + y^2 = (p - \varepsilon x)^2$. Pri $\varepsilon < 1$ člene z $x$ dopolnimo do popolnega kvadrata in dobimo elipso s polosema

$$a = \frac{p}{1 - \varepsilon^2}$$

$$b = a\sqrt{1 - \varepsilon^2} = \sqrt{ap}$$

**Prvi Keplerjev zakon:** vezano telo se giblje po elipsi, privlačno središče je v enem od gorišč. Skrajni razdalji sta $r_p = a(1 - \varepsilon)$ v pericentru in $r_a = a(1 + \varepsilon)$ v **apocentru**.

### Energija določi vrsto stožnice

V pericentru je $\dot r = 0$ in $r = p/(1 + \varepsilon)$, zato je $E = V_{\mathrm{ef}}(r) = \frac{\Gamma^2}{2\mu r^2} - \frac{k}{r}$. Vstavimo še $\Gamma^2/\mu = kp$:

$$E = \frac{kp}{2}\cdot\frac{(1 + \varepsilon)^2}{p^2} - \frac{k(1 + \varepsilon)}{p}$$

$$E = -\frac{k}{2p}(1 - \varepsilon^2)$$

Od tod dobimo ekscentričnost in, za elipso, še zvezo z veliko polosjo:

$$\varepsilon = \sqrt{1 + \frac{2E\Gamma^2}{\mu k^2}}$$

$$E = -\frac{k}{2a}$$

| ekscentričnost | energija | tir |
|---|---|---|
| $\varepsilon = 0$ | $E = -\frac{\mu k^2}{2\Gamma^2}$ | krožnica |
| $0 < \varepsilon < 1$ | $E < 0$ | elipsa |
| $\varepsilon = 1$ | $E = 0$ | parabola |
| $\varepsilon > 1$ | $E > 0$ | hiperbola |

Energija elipse je odvisna **samo od velike polosi**, ne od njene sploščenosti. Na grafu telo v točki $(1; 0)$ poženemo pravokotno na zveznico s hitrostjo, ki je $s$-kratnik hitrosti kroženja $v_k = \sqrt{GM/r}$. Napovej, pri katerem $s$ se tir odpre, nato premakni drsnik.

:::risba graf
opis: Tir telesa, ki ga v točki (1; 0) poženemo navpično s hitrostjo, enako {s}-kratniku hitrosti kroženja. Središče sile je v izhodišču. Pri 1 je tir krožnica, pri začetni vrednosti 1,2 elipsa, ki na levi sega do približno −2,57. Pri 0,8 je elipsa manjša od krožnice, od korena iz 2, približno 1,41, naprej je tir odprt.
x: -4 .. 2 | 1 | x
y: -3 .. 3 | 1 | y
enako: da
drsnik: s | 0,8 .. 1,6 | 0,05 | 1,2 | hitrost v enotah hitrosti kroženja
f: sqrt((s^2 - (s^2 - 1)*x)^2 - x^2) | modra debelo
f: -sqrt((s^2 - (s^2 - 1)*x)^2 - x^2) | modra debelo
črta: -s^2/(2 - s^2) + 0,1; s*sqrt(0,1*(2 - 0,1*(2 - s^2))) -> -s^2/(2 - s^2) + 0,05; s*sqrt(0,05*(2 - 0,05*(2 - s^2))) -> -s^2/(2 - s^2) + 0,015; s*sqrt(0,015*(2 - 0,015*(2 - s^2))) -> -s^2/(2 - s^2); 0 -> -s^2/(2 - s^2) + 0,015; -s*sqrt(0,015*(2 - 0,015*(2 - s^2))) -> -s^2/(2 - s^2) + 0,05; -s*sqrt(0,05*(2 - 0,05*(2 - s^2))) -> -s^2/(2 - s^2) + 0,1; -s*sqrt(0,1*(2 - 0,1*(2 - s^2))) | modra debelo
točka: 0; 0 | središče | pod
točka: 1; 0 | start | nad desno | oranžna
podnapis: Tir pri začetni hitrosti {s} · hitrost kroženja
:::

Meja je $s = \sqrt 2$: ubežna hitrost je $\sqrt 2$-kratnik hitrosti kroženja na isti razdalji.

### Hitrost in obhodni čas

Energijo zapišemo z relativno hitrostjo $v$ in delimo z $\mu$. Ker je $k/\mu = GM$, dobimo zvezo med hitrostjo in razdaljo:

$$v^2 = GM\left(\frac{2}{r} - \frac{1}{a}\right)$$

Pri paraboli člen z $a$ odpade, pri hiperboli je $-1/a$ zamenjan s $+1/a_h$, kjer je $a_h = k/(2E)$.

**Izrek (tretji Keplerjev zakon).** Za eliptični tir dveh teles s skupno maso $M$ je

$$T^2 = \frac{4\pi^2a^3}{GM}$$

**Dokaz.** Ploščina elipse je $\pi ab$, ploščinska hitrost $\Gamma/(2\mu)$, zato je $T = 2\pi\mu ab/\Gamma$. Vstavimo $b^2 = ap$ in $\Gamma^2 = \mu kp$: $T^2 = 4\pi^2\mu a^3/k$. Upoštevamo še $k = GM\mu$. $\blacksquare$

Pri tem je $a$ velika polos *relativnega* tira. Razmerje $a^3/T^2$ je za vse planete enako le približno, ker je v $M$ poleg Sončeve tudi masa planeta; pri Jupitru je to slaba tisočina.

Preizkusi zakon na lovu iz uvoda: kapsula je $10\,\mathrm{km}$ za postajo. Izberi potisk naprej ali zaviranje in najprej napovej, kje glede na postajo bo po enem obhodu. Potem poišči še spremembo hitrosti, pri kateri postajo ujame.

:::skica lov-na-postajo/obhod
opis: Interaktivna skica. Kapsula in postaja sta na isti krožnici 400 km nad Zemljo, kapsula 10 km zadaj. Učenec izbere spremembo hitrosti od −6 do 6 m/s, na začetku +3 m/s, napove razdaljo po enem obhodu in vžge motor. Levo je slika novega tira, na kateri je učinek povečan 100-krat, desno pot kapsule, gledana s postaje, v pravem merilu. Pri +5 m/s kapsula zaostane za dodatnih 83,47 km, pri zaviranju za 5 m/s pridobi 83,14 km, pri zaviranju za 0,6 m/s je po enem obhodu ob postaji.
:::

:::premisli
Kapsula kroži okoli Zemlje in s kratkim potiskom naprej poveča hitrost. Zakaj se kljub temu na mesto potiska vrne pozneje, kot bi se brez potiska?
---
Na mestu potiska je hitrost večja, razdalja pa enaka, zato je energija večja in velika polos daljša. Obhodni čas raste kot $a^{3/2}$. Kapsula je hitrejša le blizu pericentra, kjer je potisnila. Potem se dvigne nad krožnico, tam potuje počasneje in po daljši poti.
:::

### Ali krožnica preživi motnjo

Naj bo $f(r) = -F_r = \frac{\mathrm dV}{\mathrm dr}$ velikost privlačne sile. Krožnica s polmerom $r_0$ zahteva $V_{\mathrm{ef}}'(r_0) = 0$, torej

$$f(r_0) = \frac{\Gamma^2}{\mu r_0^3}$$

Drugi odvod je $V_{\mathrm{ef}}'' = f' + \frac{3\Gamma^2}{\mu r^4}$. Z zgornjim pogojem dobimo

$$V_{\mathrm{ef}}''(r_0) = f'(r_0) + \frac{3f(r_0)}{r_0}$$

**Izrek.** Če je $f'(r_0) + \frac{3f(r_0)}{r_0} > 0$, je krožnica **stabilna**: po majhni motnji razdalja niha okoli ravnovesne vrednosti s krožno frekvenco $\omega_r$, kjer je $\mu\omega_r^2 = V_{\mathrm{ef}}''(r_0)$. Če je izraz negativen, je krožnica nestabilna.

**Dokaz.** Odvod energije po času da enačbo $\mu\ddot r = -V_{\mathrm{ef}}'(r)$. Blizu $r_0$ je $V_{\mathrm{ef}}'(r) \approx V_{\mathrm{ef}}''(r_0)\,(r - r_0)$, ker je $V_{\mathrm{ef}}'(r_0) = 0$. Za odmik $r - r_0$ je to pri pozitivnem $V_{\mathrm{ef}}''(r_0)$ enačba nihanja, pri negativnem pa odmik v splošnem eksponentno raste. $\blacksquare$

Obhodna krožna frekvenca zadošča $\mu\omega_\varphi^2 = f(r_0)/r_0$. Za potenčno silo $f = Cr^n$, $C > 0$, je $f' = nf/r$ in

$$\omega_r^2 = (3 + n)\,\omega_\varphi^2$$

Krožnice so stabilne pri $n > -3$. Pri gravitaciji ($n = -2$) sta frekvenci enaki: razdalja zaniha natanko enkrat na obhod in tir se sklene. Pri $n = 1$ (vzmet) zaniha dvakrat. Pri $n = -1$ je razmerje $\sqrt 2$ in rahlo moten tir se v splošnem ne sklene.

## Rešeni primeri

V primerih so $GM_S = 1{,}32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$ za Sonce, $GM_Z = 3{,}98600 \cdot 10^{14}\,\mathrm{m^3/s^2}$ za Zemljo in astronomska enota $1\,\mathrm{a.\,e.} = 149\,597\,870\,700\,\mathrm m$, ki je po dogovoru iz leta 2012 točna.

### Primer 1 (lažji): Halleyjev komet

Tir Halleyjevega kometa ima veliko polos $a = 17{,}93\,\mathrm{a.\,e.}$ in ekscentričnost $\varepsilon = 0{,}9679$. Izračunaj skrajni razdalji od Sonca, hitrosti v njiju in obhodni čas. Masa kometa je proti Sončevi zanemarljiva.

**Podatki:** $a = 17{,}93\,\mathrm{a.\,e.}$, $\varepsilon = 0{,}9679$, $GM_S = 1{,}32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$
**Iščemo:** $r_p$, $r_a$, $v_p$, $v_a$, $T$

:::formula
$v_p = \sqrt{\dfrac{GM}{a}\cdot\dfrac{1 + \varepsilon}{1 - \varepsilon}}$, $\quad v_a = v_p\,\dfrac{1 - \varepsilon}{1 + \varepsilon}$
:::

**Rešitev:**

1. Razdalji: $r_p = 17{,}93 \cdot 0{,}0321 \approx 0{,}576$ in $r_a = 17{,}93 \cdot 1{,}9679 \approx 35{,}28$ (v $\mathrm{a.\,e.}$). Komet pride bliže Soncu kot Venera in seže dlje od Neptuna.
2. Formulo za $v_p$ dobimo, če v $v^2 = GM(2/r - 1/a)$ vstavimo $r = a(1 - \varepsilon)$.
3. Velika polos je $17{,}93 \cdot 1{,}49598 \cdot 10^{11} \approx 2{,}6823 \cdot 10^{12}$ (v metrih), zato je $\sqrt{GM_S/a} \approx 7{,}034\,\mathrm{km/s}$.
4. Hitrost v pericentru: $7{,}034 \cdot \sqrt{1{,}9679/0{,}0321} \approx 55{,}1$ (v $\mathrm{km/s}$).
5. V skrajnih legah je hitrost pravokotna na zveznico, zato ohranitev $\Gamma$ da $r_pv_p = r_av_a$ in $v_a \approx 0{,}898\,\mathrm{km/s}$.
6. Obhodni čas v letih: za Zemljo je $a = 1\,\mathrm{a.\,e.}$ in $T = 1$ leto, zato je $T = 17{,}93^{3/2} \approx 75{,}9$.
7. Odgovor: komet je od Sonca oddaljen od $0{,}576$ do $35{,}28$ astronomske enote, njegova hitrost je med $55{,}1$ in $0{,}90\,\mathrm{km/s}$, obhod traja približno $75{,}9$ leta. Dejanski razmiki med prehodi se od tega razlikujejo za nekaj let, ker komet motijo planeti.

### Primer 2: kako ujeti postajo

Postaja in kapsula sta na isti krožnici $400\,\mathrm{km}$ nad Zemljo, kapsula $10\,\mathrm{km}$ zadaj. Polmer Zemlje je $6378{,}1\,\mathrm{km}$. (a) Kapsula s kratkim potiskom naprej poveča hitrost za $5{,}0\,\mathrm{m/s}$. Za koliko je po enem svojem obhodu dodatno zaostala? (b) Kaj mora narediti, da bo po enem obhodu ob postaji?

**Podatki:** $r_0 = 6778{,}1\,\mathrm{km}$, $GM_Z = 3{,}98600 \cdot 10^{14}\,\mathrm{m^3/s^2}$, $\Delta v = 5{,}0\,\mathrm{m/s}$, zaostanek $D = 10\,\mathrm{km}$
**Iščemo:** dodatni zaostanek $D'$, potrebna sprememba hitrosti

:::formula
$v_k = \sqrt{\dfrac{GM}{r_0}}$, $\quad \dfrac{\Delta T}{T} \approx \dfrac{3\Delta v}{v_k}$ za $\Delta v \ll v_k$
:::

**Rešitev:**

1. Hitrost kroženja je $v_k \approx 7{,}669\,\mathrm{km/s}$, obhodni čas $T = 2\pi r_0/v_k \approx 5554\,\mathrm{s}$.
2. Zveza za spremembo časa: razdalja se med potiskom ne spremeni, zato diferenciranje $v^2 = GM(2/r - 1/a)$ da $2v\,\mathrm dv = GM\,\mathrm da/a^2$. Pri krožnici je $GM = v_k^2a$, torej $\frac{\mathrm da}{a} = \frac{2\,\mathrm dv}{v_k}$. Iz $T \propto a^{3/2}$ sledi $\frac{\mathrm dT}{T} = \frac{3}{2}\cdot\frac{\mathrm da}{a}$.
3. (a) $\Delta T = 3 \cdot 5554 \cdot 5{,}0/7669 \approx 10{,}9$ (v sekundah). Točen račun z novo polosjo da enako na desetinko sekunde.
4. Kapsula se vrne na mesto potiska $10{,}9\,\mathrm{s}$ pozneje. Postaja medtem naredi dodatnih $7{,}669 \cdot 10{,}88 \approx 83$ (v kilometrih).
5. (b) Postaja je $10\,\mathrm{km}$ spredaj, zato pride na mesto potiska malo prej, kot mine čas $T$. Obhod kapsule mora biti *krajši* za $10/7{,}669 \approx 1{,}304$ (v sekundah). Potrebna sprememba je $\Delta v = -\dfrac{7669 \cdot 1{,}304}{3 \cdot 5554} \approx -0{,}60$ (v $\mathrm{m/s}$).
6. Odgovor: po potisku naprej je kapsula še $83\,\mathrm{km}$ bolj zadaj, skupaj $93\,\mathrm{km}$. Da postajo ujame, mora **zavreti** za $0{,}60\,\mathrm{m/s}$; spusti se na nižji, krajši tir. Ob srečanju mora hitrost spet povečati za $0{,}60\,\mathrm{m/s}$, sicer jo prehiti.

### Primer 3 (izpitna raven): zvezda, ki stehta črno luknjo

Zvezda S2 kroži okoli črne luknje v središču Galaksije z obhodnim časom $16{,}05$ leta. Njen tir ima ekscentričnost $0{,}8844$, velika polos pa se z razdalje $8277$ parsekov vidi pod kotom $0{,}1250''$. (a) Določi maso črne luknje v Sončevih masah. (b) Kako blizu ji zvezda pride in s kolikšno hitrostjo? (c) Raziskovalci so leta 2018 objavili hitrost v pericentru približno $7650\,\mathrm{km/s}$, takrat ocenjena razdalja je bila $8122$ parsekov. Ali se rezultata ujemata? Masa zvezde je zanemarljiva.

**Podatki:** $T = 16{,}05$ leta, $\varepsilon = 0{,}8844$, kot $\alpha = 0{,}1250''$, razdalja $R_0 = 8277\,\mathrm{pc}$
**Iščemo:** $M$, $r_p$, $v_p$

:::formula
$\dfrac{M}{M_S} = \dfrac{a^3}{T^2}$ ($a$ v $\mathrm{a.\,e.}$, $T$ v letih), $\quad v_p = \dfrac{2\pi a}{T}\sqrt{\dfrac{1 + \varepsilon}{1 - \varepsilon}}$
:::

**Rešitev:**

1. Parsek je razdalja, s katere se astronomska enota vidi pod kotom $1''$. Zato je $a = 0{,}1250 \cdot 8277 \approx 1034{,}6$ (v $\mathrm{a.\,e.}$).
2. (a) Tretji Keplerjev zakon delimo z enačbo za Zemljo in Sonce. Masa je $\dfrac{1034{,}6^3}{16{,}05^2} \approx 4{,}30 \cdot 10^6$ Sončevih mas.
3. (b) Pericenter: $r_p = 1034{,}6 \cdot (1 - 0{,}8844) \approx 120$ (v $\mathrm{a.\,e.}$), približno štirikrat dlje, kot je Neptun od Sonca.
4. Formulo za $v_p$ dobimo iz tiste v Primeru 1, če $\sqrt{GM/a}$ zapišemo kot $2\pi a/T$. Leto ima $3{,}15576 \cdot 10^7\,\mathrm{s}$, zato je $\dfrac{2\pi a}{T} \approx 1{,}920 \cdot 10^3\,\mathrm{km/s}$.
5. Koren je $\sqrt{1{,}8844/0{,}1156} \approx 4{,}037$. Hitrost v pericentru je $v_p \approx 7{,}75 \cdot 10^3\,\mathrm{km/s}$, to je $2{,}6\,\%$ svetlobne.
6. (c) Iz opazovanj neposredno dobimo kot in čas, zato je izračunana hitrost sorazmerna z razdaljo $R_0$. Pri takratni oceni je $7{,}752 \cdot 8122/8277 \approx 7{,}61$ (v $10^3\,\mathrm{km/s}$).
7. Odgovor: masa je $4{,}30 \cdot 10^6$ Sončevih mas, zvezda pride na $120$ astronomskih enot in ima tam približno $7750\,\mathrm{km/s}$. Od objavljene vrednosti se razlikuje predvsem zaradi novejše, večje ocene razdalje; preostanek je pod $1\,\%$.

### Primer 4 – zdaj ti: obiskovalec od drugod

Objekt 'Oumuamua je leta 2017 priletel iz medzvezdnega prostora. Daleč od Sonca je imel hitrost $v_\infty = 26{,}33\,\mathrm{km/s}$, v periheliju (pericentru pri Soncu) je bil oddaljen $0{,}2559\,\mathrm{a.\,e.}$ Določi ekscentričnost, hitrost v periheliju in kot, za katerega je Sonce zasukalo smer njegovega gibanja. Negravitacijske vplive zanemari.

**Podatki:** $v_\infty = 26{,}33\,\mathrm{km/s}$, $r_p = 0{,}2559\,\mathrm{a.\,e.} = 3{,}8282 \cdot 10^{10}\,\mathrm{m}$, $GM_S = 1{,}32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$
**Iščemo:** $\varepsilon$, $v_p$, odklonski kot $\delta$

:::formula
$\varepsilon = 1 + \dfrac{r_pv_\infty^2}{GM}$, $\quad v_p^2 = v_\infty^2 + \dfrac{2GM}{r_p}$, $\quad \sin\dfrac{\delta}{2} = \dfrac{1}{\varepsilon}$
:::

**Rešitev:**

1. Daleč od Sonca je $V = 0$, zato je $E = \frac{1}{2}\mu v_\infty^2 > 0$: tir je hiperbola. Iz $E = \frac{k}{2p}(\varepsilon^2 - 1)$ in $r_p = p/(1 + \varepsilon)$ sledi $E = \frac{k(\varepsilon - 1)}{2r_p}$, od tod prva formula.
2. Druga je ohranitev energije med neskončnostjo in perihelijem.
3. Tir se odpre v smeri, kjer je $1 + \varepsilon\cos\varphi = 0$. Kot med asimptoto in smerjo perihelija je $\varphi_\infty$ s $\cos\varphi_\infty = -1/\varepsilon$, odklon pa $\delta = 2\varphi_\infty - 180^\circ$. Zato je $\sin\frac{\delta}{2} = -\cos\varphi_\infty = \frac{1}{\varepsilon}$, tretja formula.
4. Naprej sam: vstavi števila in presodi, ali je objekt v periheliju hitrejši od Halleyjevega kometa.

:::premisli
Objekt 'Oumuamua je priletel iz medzvezdnega prostora. Daleč od Sonca je imel hitrost $v_\infty = 26{,}33\,\mathrm{km/s}$, šel je mimo Sonca na najmanjši razdalji $3{,}8282 \cdot 10^{10}\,\mathrm m$; za Sonce je $GM = 1{,}32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$. Kolikšni so ekscentričnost tira, hitrost v periheliju in odklonski kot?
---
Ulomek $r_pv_\infty^2/(GM)$ je $\dfrac{2{,}654 \cdot 10^{19}}{1{,}32712 \cdot 10^{20}} \approx 0{,}200$, zato je $\varepsilon \approx 1{,}200$; objavljena vrednost je $1{,}2011$. Hitrost je $v_p = \sqrt{26{,}33^2 + 83{,}27^2} \approx 87{,}3\,\mathrm{km/s}$, kjer je $83{,}27\,\mathrm{km/s}$ ubežna hitrost na tej razdalji. Odklon je $\delta = 2\arcsin(1/1{,}200) \approx 112{,}9^\circ$. Od Halleyjevega kometa (v periheliju $55{,}1\,\mathrm{km/s}$) je hitrejši, glavni razlog je manjša razdalja od Sonca.
:::

## Pogoste napake

- **$\dot\varphi$, vstavljena v $L$.** Kdor v $L$ zamenja $\dot\varphi$ z $\Gamma/(\mu r^2)$, dobi v »efektivni potencialni energiji« člen $-\frac{\Gamma^2}{2\mu r^2}$ z napačnim predznakom. Pri odvodu $\frac{\partial L}{\partial r}$ mora biti stalna $\dot\varphi$, ne $\Gamma$. Vstavljaj v *enačbo gibanja* ali v *energijo*.
- **»Potisk naprej pomeni, da prej prispem.«** Na ravni cesti je res tako. Na tiru potisk naprej poveča energijo, s tem veliko polos in obhodni čas. Za lovljenje na isti krožnici je treba najprej zavreti.
- **»V pericentru je $\mu v^2/r = f$, ker je hitrost pravokotna na zveznico.«** Ta pogoj velja na krožnici, kjer je $\ddot r = 0$. V pericentru elipse je hitrost večja od krožilne, zato se telo od tam naprej oddaljuje.
- **Razdalja namesto velike polosi.** V tretji Keplerjev zakon sodi $a$, povprečje skrajnih razdalj $\frac{1}{2}(r_p + r_a)$, ne trenutna razdalja in ne pericenter.
- **»Vsak vezan tir je elipsa.«** Elipsa z goriščem v središču je posledica sile z $1/r^2$. Pri drugih centralnih silah se vezan tir v splošnem ne sklene.

## Povzetek

- **Redukcija:** relativno gibanje dveh teles je gibanje ene točke z reducirano maso $\mu = \frac{m_1m_2}{m_1 + m_2}$.
- **Vrtilna količina** se pri centralni sili ohranja: gibanje je ravninsko, ploščinska hitrost je $\Gamma/(2\mu)$.
- **Efektivna potencialna energija** določi obračališča:

$$V_{\mathrm{ef}} = V + \frac{\Gamma^2}{2\mu r^2}$$

- **Tir** pri $V = -k/r$ je stožnica z goriščem v središču:

$$r = \frac{p}{1 + \varepsilon\cos\varphi}$$

- **Energija** elipse je odvisna le od velike polosi, $E = -\frac{k}{2a}$.
- **Tretji Keplerjev zakon:**

$$T^2 = \frac{4\pi^2a^3}{GM}$$

- **Krožnica je stabilna**, če je $f'(r_0) + \frac{3f(r_0)}{r_0} > 0$; pri $f = Cr^n$ je to $n > -3$.

## Za izpit

Znati moraš povedati:

- redukcijo problema dveh teles in pomen reducirane mase;
- zakaj je gibanje v centralnem polju ravninsko in od kod drugi Keplerjev zakon;
- definicijo efektivne potencialne energije in kako z grafa prebereš vrsto gibanja;
- izpeljavo enačbe tira in njene rešitve za silo z $1/r^2$;
- zveze med $E$, $\Gamma$, $\varepsilon$ in $a$ ter izpeljavo tretjega Keplerjevega zakona;
- pogoj stabilnosti krožnice z izpeljavo.

### Naloga 1

Splošna teorija relativnosti gibanje planeta okoli Sonca v prvem približku opiše tako, da potencialni energiji $-k/r$ doda člen $-\dfrac{GM\Gamma^2}{c^2\mu r^3}$. (a) Zapiši enačbo tira. (b) S poskusno rešitvijo $u = \frac{1}{p}\left[1 + \varepsilon\cos\big((1 - \sigma)\varphi\big)\right]$, $\sigma \ll 1$, poišči zasuk perihelija na obhod. (c) Izračunaj zasuk za Merkur v kotnih sekundah na stoletje: $a = 57{,}909 \cdot 10^6\,\mathrm{km}$, $\varepsilon = 0{,}2056$, obhodni čas $87{,}969$ dneva, $GM = 1{,}32712 \cdot 10^{20}\,\mathrm{m^3/s^2}$, $c = 2{,}99792 \cdot 10^8\,\mathrm{m/s}$, stoletje ima $36\,525$ dni.

**Rešitev:**

1. (a) Radialna sila je $F_r = -\dfrac{\mathrm dV}{\mathrm dr} = -ku^2 - \dfrac{3GM\Gamma^2}{c^2\mu}u^4$. V Binetovi enačbi dobimo
   $$\frac{\mathrm d^2u}{\mathrm d\varphi^2} + u = \frac{\mu k}{\Gamma^2} + \frac{3GM}{c^2}u^2$$
2. (b) Zadnji člen je majhen, zato vanj vstavimo Newtonovo rešitev $u = \frac{1}{p}(1 + \varepsilon\cos\varphi)$. Kvadrat da konstanto, člen z $2\varepsilon\cos\varphi$ in člen z $\varepsilon^2\cos^2\varphi$. Prvi in zadnji tir le malenkost popačita, ker z njim nista v resonanci. Srednji je resonančen in se nabira iz obhoda v obhod.
3. Na levi da poskusna rešitev pri $\cos$ koeficient $\frac{\varepsilon}{p}\left[1 - (1 - \sigma)^2\right] \approx \frac{2\sigma\varepsilon}{p}$. Izenačimo ga s $\frac{3GM}{c^2}\cdot\frac{2\varepsilon}{p^2}$ in dobimo $\sigma = \dfrac{3GM}{c^2p}$.
4. Zaporedna perihelija loči kot $\dfrac{2\pi}{1 - \sigma} \approx 2\pi + 2\pi\sigma$. Zasuk na obhod je
   $$\Delta\varphi = \frac{6\pi GM}{c^2a(1 - \varepsilon^2)}$$
5. (c) Parameter je $p = 5{,}7909 \cdot 10^{10} \cdot (1 - 0{,}2056^2) \approx 5{,}546 \cdot 10^{10}$ (v metrih), $GM/c^2 \approx 1477\,\mathrm m$.
6. Zasuk na obhod je $\Delta\varphi \approx 5{,}02 \cdot 10^{-7}\,\mathrm{rad}$, to je $0{,}1035''$.
7. V stoletju je $36\,525/87{,}969 \approx 415{,}2$ obhoda, skupaj $415{,}2 \cdot 0{,}10351 \approx 42{,}98$ (v kotnih sekundah).
8. Odgovor: perihelij se zaradi tega člena zasuče za približno $43''$ na stoletje, v smeri kroženja. Toliko ostane nepojasnjenega, ko od izmerjenega zasuka odštejemo vplive drugih planetov.

### Naloga 2

Delec z maso $\mu$ se giblje v zasenčenem privlačnem polju $V(r) = -\dfrac{k}{r}\,\mathrm e^{-r/\lambda}$, $k > 0$, $\lambda > 0$. (a) Pri katerih polmerih so krožnice stabilne? (b) Krožnico s polmerom $r_0 = \lambda/2$ malo zmotimo. Kolikšen kot loči zaporedna pericentra? (c) Ali se pericenter pomika v smeri kroženja ali nasproti?

**Rešitev:**

1. (a) Velikost sile je $f = \dfrac{\mathrm dV}{\mathrm dr} = \dfrac{k}{r^2}\left(1 + \dfrac{r}{\lambda}\right)\mathrm e^{-r/\lambda}$. Je pozitivna, zato krožnica obstaja pri vsakem polmeru.
2. Označimo $z = r/\lambda$. Z logaritemskim odvodom je $\dfrac{rf'}{f} = -2 + \dfrac{z}{1 + z} - z = -2 - \dfrac{z^2}{1 + z}$.
3. Pogoj stabilnosti delimo s pozitivnim $f/r$: $3 + \dfrac{rf'}{f} = \dfrac{1 + z - z^2}{1 + z} > 0$.
4. Števec je pozitiven za $z < \dfrac{1 + \sqrt 5}{2} \approx 1{,}618$.
5. (b) Levi izraz je hkrati razmerje $\omega_r^2/\omega_\varphi^2$. Pri $z = 0{,}5$ je $1{,}25/1{,}5 \approx 0{,}8333$.
6. Med zaporednima pericentroma mine čas $2\pi/\omega_r$, delec se v njem zasuče za $360^\circ\cdot\omega_\varphi/\omega_r = 360^\circ/\sqrt{0{,}8333} \approx 394{,}4^\circ$.
7. (c) Kot je večji od $360^\circ$, zato se pericenter vsakič pomakne za $34{,}4^\circ$ v smeri kroženja.
8. Odgovor: krožnice so stabilne za $r_0 < 1{,}618\lambda$; pri $r_0 = \lambda/2$ sta pericentra $394{,}4^\circ$ narazen. Pri $r_0 \ll \lambda$ se vrnemo k $360^\circ$, h Keplerjevemu primeru.

### Naloga 3

a) Izpelji enačbo tira za centralno silo in jo reši za $F_r = -k/r^2$. b) Iz ploščinske hitrosti izpelji tretji Keplerjev zakon in povej, katera masa v njem nastopa. c) Utemelji, ali drži: »Dve telesi z enako veliko polosjo okoli iste zvezde imata enako energijo na enoto mase in enak obhodni čas, tudi če je en tir krog, drugi pa zelo sploščena elipsa.« Masi teles sta zanemarljivi.

**Rešitev:**

1. a) Iz $\Gamma = \mu r^2\dot\varphi$ in $u = 1/r$ sledi $\dot r = -\frac{\Gamma}{\mu}u'$ in $\ddot r = -\frac{\Gamma^2}{\mu^2}u^2u''$, kjer črtica pomeni odvod po $\varphi$.
2. Enačba $\mu\ddot r - \mu r\dot\varphi^2 = F_r$ preide v $-\frac{\Gamma^2}{\mu}u^2(u'' + u) = F_r$. Pri $F_r = -ku^2$ je $u'' + u = \mu k/\Gamma^2$.
3. Partikularna rešitev je konstanta, homogena $B\cos(\varphi - \varphi_0)$. S $p = \Gamma^2/(\mu k)$ in $\varepsilon = Bp$ je $r = p/(1 + \varepsilon\cos(\varphi - \varphi_0))$.
4. b) $\pi ab = \frac{\Gamma}{2\mu}T$. Z $b^2 = ap$ in $\Gamma^2 = \mu kp$ je $T^2 = 4\pi^2\mu a^3/k$. Pri $k = Gm_1m_2$ in $\mu = m_1m_2/(m_1 + m_2)$ je $k/\mu = G(m_1 + m_2)$: nastopa vsota obeh mas.
5. c) Trditev drži. Energija na enoto mase je $-GM/(2a)$, obhodni čas $2\pi\sqrt{a^3/(GM)}$; ekscentričnost v nobenem ne nastopa. Razlikujeta se v vrtilni količini: $\Gamma = \mu\sqrt{GMa(1 - \varepsilon^2)}$ je pri dani polosi in masi največja za krog.

## Drugače: Na sliki

Namesto lege rišimo **hitrost**. Vse vektorje hitrosti narišemo iz iste točke in opazujemo, kaj opiše njihova konica (**hodograf**).

Radialna hitrost je $\dot r = \frac{k\varepsilon}{\Gamma}\sin\varphi$, prečna $r\dot\varphi = \frac{k}{\Gamma}(1 + \varepsilon\cos\varphi)$. V kartezičnih komponentah dobimo

$$v_x = -\frac{k}{\Gamma}\sin\varphi$$

$$v_y = \frac{k}{\Gamma}(\cos\varphi + \varepsilon)$$

To je **krožnica** s polmerom $k/\Gamma$, katere središče je za $\varepsilon k/\Gamma$ odmaknjeno od izhodišča. Tir je sploščen, hodograf pa popolnoma okrogel.

:::risba skica
opis: Hodograf za ekscentričnost 0,5. Krožnica s polmerom 1 (v enotah k/Γ) ima središče C pol enote nad izhodiščem O. Puščica od O navzgor do vrha krožnice, dolga 1,5, je hitrost v pericentru; puščica od O navzdol, dolga 0,5, je hitrost v apocentru. Tretja puščica kaže levo in je hitrost pri kotu 90 stopinj.
območje: -1,9; -1 .. 1,9; 1,95
enota: 80
krog: 0; 0,5 | 1 | modra debelo
puščica: 0; 0 -> 0; 1,5 | pericenter | desno | oranžna
puščica: 0; 0 -> 0; -0,5 | apocenter | desno | zelena
puščica: 0; 0 -> -1; 0,5 |  | sredina | rdeča
napis: -1,45; 0,5 | φ = 90° | sredina
točka: 0; 0 | O | desno
točka: 0; 0,5 | C | desno
podnapis: Konica vektorja hitrosti potuje po krožnici
:::

S slike preberemo skoraj vse. Pri $\varepsilon < 1$ je izhodišče znotraj krožnice, zato hitrost med obhodom kaže zaporedoma v vse smeri: telo obkroži središče in se vrne. Razmerje hitrosti v pericentru in apocentru je $(1 + \varepsilon) : (1 - \varepsilon)$, pri $\varepsilon = 0{,}5$ torej $3 : 1$. Pri $\varepsilon = 1$ leži izhodišče na krožnici: telo v neskončnosti obstane. Pri $\varepsilon > 1$ je izhodišče zunaj, telo prepotuje samo lok med tangentama iz izhodišča. Dolžina tangente je $v_\infty = \frac{k}{\Gamma}\sqrt{\varepsilon^2 - 1}$, kot med njima pa določi odklon.

## Drugače: Uporaba v stroki

**Masna spektrometrija.** V orbitalni pasti na ion proti osi deluje sila, sorazmerna z $\frac{R_m^2}{r} - r$, kjer je $R_m$ stalnica naprave. Pogoj $f' + 3f/r > 0$ da $\frac{2R_m^2}{r^2} - 4 > 0$, torej so krožnice stabilne pri $r < R_m/\sqrt 2$. Zato ioni krožijo dovolj blizu srednje elektrode. Maso razberejo iz nihanja vzdolž osi, katerega frekvenca je odvisna od razmerja med nabojem in maso.

**Astronomija.** Primer 3 je zgled tehtanja: iz tira in obhodnega časa sledi vsota mas. Enako tehtajo dvojne zvezde, planete z lunami in zvezde s planeti.

**Vesoljska tehnika.** Srečanje v tirnici načrtujejo z razlikami obhodnih časov, kot v Primeru 2. Prehod med krožnicama po pol elipse, ki se dotika obeh (Hohmannov prehod), zahteva dva potiska, oba izračunamo iz zveze za $v^2$.

**Jedrska fizika.** Pri odbojni sili ima $k$ nasproten predznak; vsi tiri z $\Gamma \neq 0$ so hiperbole. Zvezo med odklonom delca alfa in razdaljo, na kateri bi šel mimo jedra brez sile, je uporabil Rutherford in iz porazdelitve odklonov sklepal, da je pozitivni naboj atoma zbran v majhnem jedru.

## Drugače: Bolj natančno

**Skrita ohranjena količina.** Poleg $E$ in $\boldsymbol\Gamma$ se pri sili z $1/r^2$ ohranja še vektor (**Laplace-Runge-Lenzov vektor**)

$$\mathbf K = \mu\dot{\mathbf r}\times\boldsymbol\Gamma - \mu k\frac{\mathbf r}{r}$$

Odvod prvega člena je $\mathbf F\times\boldsymbol\Gamma = -\frac{k}{r^3}\,\mathbf r\times\left(\mu\mathbf r\times\dot{\mathbf r}\right)$. Po pravilu za dvojni vektorski produkt je to $\mu k\left(\frac{\dot{\mathbf r}}{r} - \frac{\dot r\,\mathbf r}{r^2}\right)$, kar je ravno odvod drugega člena brez predznaka. Razlika je nič.

Skalarni produkt z $\mathbf r$ da $Kr\cos\varphi = \Gamma^2 - \mu kr$, torej enačbo tira brez reševanja diferencialne enačbe. Vektor kaže proti pericentru in ima velikost $K = \mu k\varepsilon$. Ker se ne vrti, se ne vrti niti elipsa. Majhen dodatek k sili ga praviloma počasi zavrti; to je zasuk perihelija iz Naloge 1.

**Bertrandov izrek.** Med centralnimi silami s potencialno energijo $V(r)$ so *vsi* vezani tiri sklenjeni le pri dveh: $V = -k/r$ in $V = \frac{1}{2}Kr^2$ s pozitivnima konstantama. Prvi korak dokaza že poznamo. Razmerje $\omega_r/\omega_\varphi$ mora biti racionalno in zaradi zveznosti enako pri vseh polmerih, zato je $rf'/f$ konstanta in sila potenčna, $3 + n = q^2$ z racionalnim $q$. Šele račun za večje odmike izloči vse razen $n = -2$ in $n = 1$. Pri vzmeti je središče elipse, ne gorišče, v izhodišču.

**Lega ob danem času.** Enačba tira pove, kje telo gre, ne kdaj. Pri elipsi uvedemo pomožni kot $\psi$ z $r = a(1 - \varepsilon\cos\psi)$. Čas od pericentra določa **Keplerjeva enačba**

$$\frac{2\pi t}{T} = \psi - \varepsilon\sin\psi$$

ki je za $\psi$ pri $0 < \varepsilon < 1$ ne znamo rešiti z elementarnimi funkcijami, zato jo rešujemo numerično.

## Preveri se

? Študent pravi: »Telo z vrtilno količino $\Gamma \neq 0$ se giblje v centralnem polju $V(r)$.« Kaj od naštetega zanj velja ne glede na obliko $V(r)$?
- Vezan tir je elipsa.
~ To zagotavlja na primer sila z $1/r^2$; pri drugih silah se vezan tir v splošnem niti ne sklene.
- Kotna hitrost je stalna.
~ Stalen je produkt $r^2\dot\varphi$. Kotna hitrost se spreminja, če se spreminja razdalja.
+ Zveznica s središčem v enakih časih opiše enake ploščine.
- V središče ne more pasti.
~ Pri dovolj močnem privlaku blizu središča, na primer $V = -C/r^3$, centrifugalni člen ne zadošča.
> Ploščinska hitrost je $\Gamma/(2\mu)$, vrtilna količina pa se ohranja pri vsaki centralni sili.

? Telesa z enako maso in enako vrtilno količino se gibljejo okoli iste zvezde. Razvrsti tire od najnižje do najvišje energije.
1. krožnica
2. elipsa z $\varepsilon = 0{,}3$
3. elipsa z $\varepsilon = 0{,}9$
4. parabola
5. hiperbola
> Pri dani $\Gamma$ je $E = -\frac{\mu k^2}{2\Gamma^2}(1 - \varepsilon^2)$, zato energija raste z ekscentričnostjo. Krožnica je na dnu doline.

? Satelit kroži nizko nad ozračjem. Nato začne delovati zelo šibek upor redkega zraka, zato se tir počasi krči in ostaja skoraj krožen. Kaj se dogaja s hitrostjo satelita?
- Zmanjšuje se, ker ga upor zavira.
~ Upor res jemlje energijo. Toda satelit se pri tem spušča in gravitacija opravi dvakrat toliko dela, kot ga vzame upor.
- Ostaja enaka, ker je tir ves čas krožen.
~ Hitrost kroženja je $\sqrt{GM/r}$ in je odvisna od polmera.
+ Povečuje se, ker je na manjšem polmeru hitrost kroženja večja.
> Celotna energija je $E = -\frac{k}{2r}$, kinetična pa $+\frac{k}{2r}$. Ko $r$ pada, celotna energija pada, kinetična raste.

? Graf kaže efektivno potencialno energijo za silo z $1/r^2$ in energijo telesa. Z grafa odčitaj skrajni razdalji in izračunaj ekscentričnost tira.
:::risba graf
opis: Efektivna potencialna energija v odvisnosti od razdalje r. Krivulja strmo pade, ima dolino pri r = 1,6 in se nato počasi dviga proti nič. Vodoravna črta energije pri −0,2 jo seka natanko pri r = 1 in r = 4.
x: 0 .. 6 | 1 | r
y: -0,4 .. 0,4 | 0,1 | energija
f: 0,8/x^2 - 1/x | modra debelo | 0,5 .. 6
f: -0,2 | oranžna črtkano
:::
= 0,60 | 0,01
~ 0,75 | Izračunal si $1 - r_p/r_a$; v imenovalcu mora biti vsota skrajnih razdalj.
~ 0,25 | To je razmerje $r_p/r_a$, ne ekscentričnost.
~ 4 | To je razmerje skrajnih razdalj; ekscentričnost elipse je manjša od 1.
> $\varepsilon = \dfrac{r_a - r_p}{r_a + r_p} = \dfrac{4 - 1}{4 + 1} = 0{,}60$.

? Delec kroži v polju, kjer je privlačna sila sorazmerna z $1/r$. Krožnico rahlo zmotimo. Kolikšen kot, v stopinjah, opiše delec med zaporednima pericentroma?
= 254,6 | 0,6
~ 360 | To velja za silo z $1/r^2$, kjer sta obe frekvenci enaki.
~ 509,1 | Razmerje frekvenc si obrnil: razdalja niha hitreje, kot delec kroži, zato je kot manjši od 360°.
~ 180 | Frekvenci sta v razmerju $\sqrt 2$, ne $2$; pozabil si na koren.
> $n = -1$, zato je $\omega_r = \sqrt 2\,\omega_\varphi$ in kot je $360^\circ/\sqrt 2 \approx 254{,}6^\circ$.

:::simboli
m_1, m_2 | masi teles | | kg
M | skupna masa teles | M = m_1 + m_2 | kg
M_S | masa Sonca | | kg
\mu | reducirana masa | \mu = \frac{m_1m_2}{m_1 + m_2} | kg
G | gravitacijska konstanta | | N\,m^2/kg^2
r_1, r_2 | krajevna vektorja teles | | m
r | razdalja med telesoma | | m | krepko: vektor od drugega telesa k prvemu
R | lega težišča | | m
\dot r | radialna hitrost | | m/s | krepko: vektor relativne hitrosti
\ddot r | drugi časovni odvod razdalje | | m/s^2
L | Lagrangeova funkcija | L = T - V | J
V | potencialna energija | | J
V_{\mathrm{ef}} | efektivna potencialna energija | V_{\mathrm{ef}} = V + \frac{\Gamma^2}{2\mu r^2} | J
V_{\mathrm{ef}}'' | drugi odvod efektivne potencialne energije po $r$ | | N/m
E | celotna energija relativnega gibanja | | J
\Gamma | vrtilna količina | \Gamma = \mu r^2\dot\varphi | kg\,m^2/s
k | konstanta privlačne sile | k = Gm_1m_2 | J\,m
A | ploščina, ki jo opiše zveznica | | m^2
t | čas | | s
\varphi | polarni kot, merjen od pericentra | | rad
\dot\varphi | kotna hitrost | | rad/s
\varphi_\infty | kot med pericentrom in asimptoto | \cos\varphi_\infty = -\frac{1}{\varepsilon} | rad
u | obratna vrednost razdalje | u = \frac{1}{r} | m^{-1}
F_r | radialna komponenta sile | | N | negativna pri privlaku
F | centralna sila | | N
f | velikost privlačne sile | f = -F_r | N
f' | odvod sile po razdalji | | N/m
p | parameter stožnice | p = \frac{\Gamma^2}{\mu k} | m
\varepsilon | ekscentričnost | | –
a | velika polos | a = \frac{p}{1 - \varepsilon^2} | m
b | mala polos | b = \sqrt{ap} | m
x, y | koordinati v ravnini tira | | m
r_p | razdalja v pericentru | r_p = a(1 - \varepsilon) | m
r_a | razdalja v apocentru | r_a = a(1 + \varepsilon) | m
r_0 | polmer krožnice | | m
v | relativna hitrost | | m/s
v_k | hitrost kroženja | v_k = \sqrt{\frac{GM}{r}} | m/s
v_p | hitrost v pericentru | | m/s
v_a | hitrost v apocentru | | m/s
v_\infty | hitrost daleč od središča | | m/s
v_x, v_y | komponenti hitrosti | | m/s
\Delta v | sprememba hitrosti ob potisku | | m/s
T | obhodni čas | T = 2\pi\sqrt{\frac{a^3}{GM}} | s
\Delta T | sprememba obhodnega časa | | s
\delta | odklonski kot | | rad
\omega_r | krožna frekvenca nihanja razdalje | | s^{-1}
\omega_\varphi | krožna frekvenca kroženja | | s^{-1}
n | eksponent v potenčni sili | | –
C | konstanta potenčne sile | |
c | hitrost svetlobe | | m/s
\Delta\varphi | zasuk perihelija na obhod | | rad
K | Laplace-Runge-Lenzov vektor | | kg^2\,m^3/s^2 | v Bertrandovem izreku konstanta vzmeti
\psi | pomožni kot v Keplerjevi enačbi | | rad
d | znak za odvajanje | | | $\frac{\mathrm d}{\mathrm dt}$: odvod po času
:::

<<RACUN
vrednost: 17.93*(1-0.9679) | 0.5756
vrednost: 17.93*(1+0.9679) | 35.284
vrednost: sqrt(1.32712*10^20/(17.93*1.49597870700*10^11))/1000 | 7.034
vrednost: 7.034*sqrt(1.9679/0.0321) | 55.07
vrednost: 7.034*sqrt(0.0321/1.9679) | 0.8984
vrednost: 17.93^1.5 | 75.92
vrednost: sqrt(3.986*10^14/6778100)/1000 | 7.6686
vrednost: 2*pi*6778.1/7.6686 | 5553.6
vrednost: 3*5553.6*5/7668.6 | 10.86
vrednost: 7.6686*10.884 | 83.47
vrednost: 7668.6*(10/7.6686)/(3*5553.6) | 0.6002
vrednost: 0.125*8277 | 1034.6
vrednost: 1034.6^3/16.05^2/10^6 | 4.299
vrednost: 1034.6*(1-0.8844) | 119.6
vrednost: 2*pi*1034.6*1.495978707*10^8/(16.05*3.15576*10^7) | 1920.0
vrednost: sqrt(1.8844/0.1156) | 4.037
vrednost: 1920.0*4.0375 | 7752
vrednost: 7.752*8122/8277 | 7.607
vrednost: 1+3.8282*10^10*26330^2/(1.32712*10^20) | 1.200
vrednost: sqrt(2*1.32712*10^20/(3.8282*10^10))/1000 | 83.27
vrednost: sqrt(26.33^2+83.27^2) | 87.33
vrednost: 2*asin(1/1.2)*180/pi | 112.9
vrednost: 57.909*(1-0.2056^2) | 55.461
vrednost: 1.32712*10^20/(2.99792*10^8)^2 | 1476.6
vrednost: 6*pi*1476.6/(5.5461*10^10)*10^7 | 5.0185
vrednost: 5.0186*10^(-7)*180*3600/pi | 0.10352
vrednost: 36525/87.969 | 415.2
vrednost: 415.2*0.10351 | 42.98
resi: 1+z-z^2=0 | z | (1+sqrt(5))/2, (1-sqrt(5))/2
vrednost: (1+0.5-0.25)/1.5 | 0.8333
vrednost: 360/sqrt(1.25/1.5) | 394.4
odvod: -exp(-x/2)/x | x | exp(-x/2)*(1/x^2+1/(2*x))
resi: 0.8/r^2-1/r=-0.2 | r | 1, 4
enako: (4-1)/(4+1) | 0.6
vrednost: 360/sqrt(2) | 254.6
resi: 1/(2*r^2)-1/r=-0.3 | r | (1-sqrt(0.4))/0.6, (1+sqrt(0.4))/0.6
>>
