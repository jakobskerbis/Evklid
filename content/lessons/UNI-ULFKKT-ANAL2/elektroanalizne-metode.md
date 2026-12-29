---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Uganka za začetek. Stekleno elektrodo za pH in referenčno elektrodo potopimo v pufer s $\mathrm{pH} = 4$. Par bi moral dati okoli $177\,\mathrm{mV}$. Namesto pH-metra vzamemo soliden ročni multimeter z notranjo upornostjo $10\,\mathrm{M\Omega}$ in odčitamo $8\,\mathrm{mV}$. Zamenjamo pufer, očistimo priključke, vzamemo drug multimeter istega tipa: spet $8\,\mathrm{mV}$. Elektroda je brezhibna, multimeter tudi. Kam je izginilo $95\,\%$ napetosti? Preden bereš naprej, poskusi odgovoriti z Ohmovim zakonom. Namig: steklena membrana ima upornost okoli $200\,\mathrm{M\Omega}$.

Kdor uganko reši, razume, zakaj je v pH-metru poseben ojačevalnik. Enako merilno verigo najdeš v elektrarni, kjer v napajalni vodi parnega kotla iščejo sled natrija, preden ta poškoduje turbino, v bolnišnici, kjer izmerijo natrij in kalij v krvi, in v laboratoriju za pitno vodo, kjer določajo fluorid. Pri vseh signal ni svetloba kot pri spektrometriji, ampak napetost, od nekaj milivoltov do nekaj sto milivoltov.

## Razlaga

Metodo sestavimo iz majhnih blokov. Večina se konča z vrstico **Preizkus**, s katero preveriš, ali blok drži.

### Blok 1: kaj sploh merimo

**Elektroanalizne metode** določajo snovi iz električnih količin v elektrokemijski celici.

| Metoda | Kaj merimo |
|---|---|
| potenciometrija | napetost |
| voltametrija | tok |
| kulometrija | naboj |
| konduktometrija | prevodnost |

Napetost pove aktivnost izbranega iona, tok koncentracijo snovi, ki na elektrodi reagira, naboj njeno množino, prevodnost pa skupno vsebnost ionov.

Pri voltametriji napetost vsiljujemo in jo spreminjamo; če je stalna, metodi rečemo **amperometrija**.

**Definicija.** **Potenciometrija** je merjenje napetosti med dvema elektrodama v razmerah, ko skozi celico teče zanemarljiv tok. **Merilna (indikatorska) elektroda** se odziva na analit, **referenčna** ima stalen potencial:

$$E = E_{\mathrm{mer}} - E_{\mathrm{ref}} + E_{\mathrm{d}}$$

$E_{\mathrm{d}}$ je **difuzijski potencial** na stiku vzorca z raztopino referenčne elektrode. Nastane, ker ioni skozi stik potujejo različno hitro.

Zakaj brez toka? Rešimo uganko. Membrana z upornostjo $R_\mathrm{m}$ in voltmeter z notranjo upornostjo $R_\mathrm{v}$ sta vezana zaporedno, torej sta delilnik napetosti:

$$U = E\,\frac{R_\mathrm{v}}{R_\mathrm{v} + R_\mathrm{m}}$$

Za multimeter: $177 \cdot 10/(10 + 200) = 8{,}4\,\mathrm{mV}$. Večina napetosti ostane na membrani. pH-meter ima zato vhodno upornost reda $10^{12}\,\Omega$ in napaka zaradi delilnika pade na okoli $0{,}02\,\%$. Tok bi poleg tega spreminjal sestavo ob elektrodah.

**Preizkus:** ali bi isti multimeter pravilno izmeril $1{,}5$-voltno baterijo z notranjo upornostjo pod $1\,\Omega$? (Da, saj je $R_\mathrm{v} \gg R_\mathrm{m}$.)

### Blok 2: referenčna elektroda

Najpogostejša je $\mathrm{Ag\,|\,AgCl(s)\,|\,KCl}$ s polreakcijo $\mathrm{AgCl + e^- \rightleftharpoons Ag + Cl^-}$. Njen potencial je pri $25\,^\circ\mathrm{C}$

$$E_{\mathrm{ref}} = E^\circ(\mathrm{AgCl/Ag}) - 0{,}0592\,\mathrm{V} \cdot \log a(\mathrm{Cl^-})$$

Aktivnost klorida v notranji raztopini je velika in praktično stalna, zato je stalen tudi potencial: $+0{,}197\,\mathrm{V}$ proti standardni vodikovi elektrodi za nasičeni $\mathrm{KCl}$. Podobno deluje kalomelova elektroda ($+0{,}241\,\mathrm{V}$). Za $\mathrm{KCl}$ se odločimo, ker sta iona $\mathrm{K^+}$ in $\mathrm{Cl^-}$ skoraj enako hitra in je $E_{\mathrm{d}}$ majhen.

**Preizkus:** iz elektrode pušča nekaj $\mathrm{KCl}$. Je smiselno z njo meriti sledove klorida? (Ne neposredno; uporabimo dvojni stik z drugim elektrolitom, npr. $\mathrm{KNO_3}$.)

### Blok 3: Nernstova enačba za merilno elektrodo

Za polreakcijo $\mathrm{ox} + z\,\mathrm{e^-} \rightleftharpoons \mathrm{red}$ v ravnotežju velja

$$E = E^\circ + \frac{RT}{zF}\ln\frac{a_\mathrm{ox}}{a_\mathrm{red}}$$

Kovinske elektrode so tri vrste, razlikujejo se po tem, kaj določa razmerje:

- **prva vrsta:** kovina v raztopini svojih ionov, $\mathrm{Ag\,|\,Ag^+}$, meri $a(\mathrm{Ag^+})$;
- **druga vrsta:** kovina s težko topno soljo, $\mathrm{Ag\,|\,AgCl}$, meri $a(\mathrm{Cl^-})$, ker klorid prek topnostnega produkta določa $a(\mathrm{Ag^+})$;
- **redoks elektroda:** inertna platina meri razmerje oblik v raztopini, npr. $\mathrm{Fe^{3+}/Fe^{2+}}$.

V enačbi je **aktivnost** $a_i = \gamma_i c_i/c^\circ$, kjer je $\gamma_i$ aktivnostni koeficient in $c^\circ = 1\,\mathrm{mol/L}$. Elektroda ne »šteje« vseh delcev analita, ampak se odziva na proste ione. Ker je $\gamma_i$ odvisen od **ionske moči** raztopine (mere za koncentracijo in naboj vseh ionov v njej), vzorcem in standardom dodamo enak prebitek inertnega elektrolita. Tedaj je $\gamma_i$ povsod približno enak, skrije se v konstanto in elektrodo smemo umeriti kar s koncentracijami.

**Preizkus:** platinasta žica je v raztopini, kjer je $a(\mathrm{Fe^{3+}}) = a(\mathrm{Fe^{2+}})$. Kolikšen je njen potencial? (Logaritem je $0$, torej $E^\circ = 0{,}77\,\mathrm{V}$.)

### Blok 4: ionoselektivna elektroda

**Definicija.** **Ionoselektivna elektroda** (ISE) je merilna elektroda z membrano, na kateri nastane razlika potencialov, odvisna predvsem od aktivnosti izbranega iona.

Elektroni pri tem ne prehajajo skozi membrano. V polimerni membrani izbrani ion veže **ionofor**, molekula, ki se mu prilega. Primeri membran:

| Membrana | Ion |
|---|---|
| posebno steklo | $\mathrm{H^+}$, $\mathrm{Na^+}$ |
| kristal $\mathrm{LaF_3}$, dopiran z $\mathrm{Eu^{2+}}$ | $\mathrm{F^-}$ |
| polimer z ionoforjem valinomicinom | $\mathrm{K^+}$ |

**Izrek.** Naj ion $i$ z nabojem $z_i$ (s predznakom) edini prehaja med raztopino in površino membrane, na obeh površinah naj bo ravnotežje, membrana pa v notranjosti in na obeh površinah enaka. Potem je razlika med notranjo raztopino in vzorcem

$$E_\mathrm{M} = \frac{RT}{z_iF}\ln\frac{a_i(\text{vzorec})}{a_i(\text{notri})}$$

**Dokaz.** Elektrokemijski potencial iona je vsota kemijskega potenciala in električnega dela $z_iF\varphi$. V ravnotežju je v raztopini in v membrani enak:

$$\mu_i^\circ + RT\ln a_i + z_iF\varphi = \mu_{i,\mathrm{m}} + z_iF\varphi_\mathrm{m}$$

Od tod je $\varphi_\mathrm{m} - \varphi = \text{konst.} + \frac{RT}{z_iF}\ln a_i$ na vsaki strani posebej, konstanta pa je na obeh enaka. Zapis za notranjo stran odštejemo od zapisa za vzorec: $\varphi_\mathrm{m}$ in konstanta odpadeta in ostane $\varphi_\text{notri} - \varphi_\text{vzorec} = E_\mathrm{M}$. $\blacksquare$

Notranja raztopina je stalna, zato se vsi stalni prispevki združijo v eno konstanto $K$:

$$E = K + S\log a_i$$

$$S = \frac{RT\ln 10}{z_iF}$$

**Naklon** $S$ je pri $25\,^\circ\mathrm{C}$ enak $59{,}2\,\mathrm{mV}/z_i$: za $\mathrm{Na^+}$ $+59{,}2$, za $\mathrm{Ca^{2+}}$ $+29{,}6$, za $\mathrm{F^-}$ $-59{,}2\,\mathrm{mV}$ na dekado aktivnosti. Za stekleno elektrodo je $\log a(\mathrm{H^+}) = -\mathrm{pH}$ in $E = K - 59{,}2\,\mathrm{mV} \cdot \mathrm{pH}$.

:::premisli
V vzorec, v katerem meriš fluorid, kane malo kisline in pH pade na $2$. Celotna koncentracija fluorida je enaka. Kam se premakne napetost fluoridne elektrode?
---
Navzgor. Pri $\mathrm{pH} = 2$ je večina fluorida v obliki $\mathrm{HF}$ ($\mathrm{p}K_\mathrm{a} \approx 3{,}2$), prostih ionov $\mathrm{F^-}$ je manj. Naklon je negativen, zato manjša aktivnost pomeni višjo napetost, elektroda pa bi pokazala premalo fluorida. Zato merimo v pufru s pH okoli $5$ do $5{,}5$.
:::

### Blok 5: selektivnost in meja zaznave

Noben »selektivni« material ni popoln. Vpliv motečega iona $j$ opiše **Nikolski-Eisenmanova enačba**; za iona z enakim nabojem je

$$E = K + S\log\left(a_i + k_{ij}a_j\right)$$

**Koeficient selektivnosti** $k_{ij}$ pove, kolikokrat močneje kot na $i$ se elektroda odziva na $j$. Za $k_{ij} = 10^{-3}$ je potrebna tisočkratna aktivnost motečega iona, da da enak prispevek kot analit. Koeficient je odvisen od pogojev merjenja, zato je ocena, ne naravna konstanta.

:::risba graf
opis: Umeritvena krivulja ionoselektivne elektrode za enovalentni kation. Vodoravno je log a od −7,5 do −1, navpično napetost v milivoltih. Pri velikih aktivnostih je premica z naklonom 59,2 mV na dekado. Pri majhnih se krivulja izravna pri vrednosti, ki jo določa moteči ion. Podaljška obeh ravnih delov se sekata pri log a = {d}, to je meja zaznave. Drsnik spreminja prispevek motečega iona.
x: -7,5 .. -1 | 1 | log a
y: -100 .. 400 | 100 | E / mV
drsnik: d | -6,5 .. -3 | 0,5 | -5 | log prispevka motečega iona
f: 400 + 59,2*x | siva črtkano
f: 400 + 59,2*d | siva črtkano
f: 400 + 59,2*log(10^x + 10^d) | modra debelo
točka: d; 400 + 59,2*d | meja zaznave | desno pod
podnapis: Prispevek motečega iona pri log a = {d}: pod to vrednostjo elektroda analita skoraj ne loči več
:::

**Meja zaznave** je aktivnost, pri kateri se sekata podaljška obeh ravnih delov krivulje. Povečaj prispevek motečega iona: položni del se dvigne in uporabno območje se skrajša.

**Preizkus:** kalijeva elektroda z $k = 10^{-4}$ za natrij je v serumu s $4\,\mathrm{mmol/L}$ $\mathrm{K^+}$ in $140\,\mathrm{mmol/L}$ $\mathrm{Na^+}$. Je natrij težava? (Prispeva kot $0{,}014\,\mathrm{mmol/L}$ kalija, to je $0{,}35\,\%$; običajno ne.)

### Blok 6: od milivoltov do koncentracije

Konstante $K$ ne izračunamo, ampak elektrodo **umerimo**. Tri poti:

1. **Umeritvena premica:** $E$ proti $\log c$ za standarde z enako ionsko močjo kot vzorec. Pri pH-metru zadoščata dva pufra, ki objameta vzorec.
2. **Standardni dodatek:** vzorcu dodamo znano množino analita in merimo spremembo napetosti. Ozadje vzorca ostane skoraj enako.
3. **Potenciometrična titracija:** elektroda samo pokaže, kje je skok; množino da poraba titranta. Zato je ta pot praviloma natančnejša od neposrednega odčitka.

Kako natančen je neposredni odčitek? Iz $a = 10^{(E-K)/S}$ sledi za majhno napako napetosti

$$\frac{\Delta a}{a} \approx \frac{\ln 10}{|S|}\,\Delta E$$

Pri $1\,\mathrm{mV}$ je to približno $3{,}9\,\%$ za enovalentni in $7{,}8\,\%$ za dvovalentni ion. Napaka je **relativna**, enaka pri veliki in majhni aktivnosti, dokler smo na ravnem delu krivulje.

Pri standardnem dodatku iz razlike dveh napetosti $K$ odpade, napaka pa je odvisna tudi od velikosti dodatka. V skici je vzorec zobne paste, ki jo boš računal v Primeru 3. Najprej premakni konstanto $K$ in primerjaj metodi, nato zmanjšaj dodatek in opazuj, kako se območje rezultata razširi.

:::skica standardni-dodatek/dodatek
opis: Interaktivna skica. Učenec spreminja premik konstante elektrode od −10 do +10 mV in dodatek standarda od 0,05 do 5 mL. Na začetku je premik 0, dodatek 1,00 mL, sprememba napetosti −31,9 mV, obe metodi dasta 1470 mg/kg fluorida. Pri premiku +10 mV umeritvena premica pokaže le 990 mg/kg, standardni dodatek še vedno 1470. Pri dodatku 0,10 mL se napetost spremeni le za 5,8 mV in napaka 1 mV da rezultat med 1230 in 1810 mg/kg.
:::

:::premisli
Naklon elektrode je sorazmeren s $T$. pH-meter ima temperaturno tipalo in naklon sam popravi. Umeril si ga pri $25\,^\circ\mathrm{C}$, zdaj meriš vročo kotlovno vodo pri $60\,^\circ\mathrm{C}$. Ali prikaže pH, ki bi ga ista voda imela pri $25\,^\circ\mathrm{C}$?
---
Ne. Popravek uredi le pretvorbo milivoltov v pH. Voda ima pri $60\,^\circ\mathrm{C}$ v resnici drugačen pH, ker se s temperaturo premaknejo protolitska ravnotežja, tudi ionski produkt vode. Zato ob rezultatu zapišemo temperaturo ali pa vzorec najprej ohladimo.
:::

## Rešeni primeri

### Primer 1 (lažji)

Živilski laboratorij spremlja kisanje jogurta. Steklena elektroda da pri $25\,^\circ\mathrm{C}$ v pufru $\mathrm{pH} = 7{,}00$ napetost $-1{,}5\,\mathrm{mV}$, v pufru $\mathrm{pH} = 4{,}01$ $+171{,}5\,\mathrm{mV}$, v jogurtu pri isti temperaturi $+143{,}0\,\mathrm{mV}$. Kolikšen je naklon v odstotkih teoretičnega in kolikšen je pH jogurta?

**Podatki:** $E_7 = -1{,}5\,\mathrm{mV}$, $E_4 = +171{,}5\,\mathrm{mV}$, $E_x = +143{,}0\,\mathrm{mV}$, pufra $7{,}00$ in $4{,}01$, teoretični naklon $-59{,}2\,\mathrm{mV}$ na enoto pH
**Iščemo:** naklon in $\mathrm{pH}_x$

:::formula
$S_\mathrm{pH} = \dfrac{E_7 - E_4}{7{,}00 - 4{,}01}, \qquad \mathrm{pH}_x = 7{,}00 + \dfrac{E_x - E_7}{S_\mathrm{pH}}$
:::

**Rešitev:**

1. $S_\mathrm{pH} = \dfrac{-1{,}5 - 171{,}5}{2{,}99} = -57{,}86\,\mathrm{mV}$ na enoto pH.
2. Delež teoretičnega: $57{,}86/59{,}2 = 0{,}977$, torej $97{,}7\,\%$. Elektroda je v dobrem stanju.
3. $\mathrm{pH}_x = 7{,}00 + \dfrac{143{,}0 + 1{,}5}{-57{,}86} = 4{,}50$ (uporabimo izmerjeni naklon, ne teoretičnega).
4. Odgovor: jogurt ima $\mathrm{pH} = 4{,}50$. Vrednost leži med pufroma, zato je umeritev ustrezna.

### Primer 2

Sanitarni inženir preverja fluorid v pitni vodi. $25{,}0\,\mathrm{mL}$ vode zmeša s $25{,}0\,\mathrm{mL}$ raztopine TISAB, enako naredi s standardoma. TISAB uravna pH na okoli $5{,}5$, poenoti ionsko moč in s kompleksantom sprosti fluorid iz spojin z $\mathrm{Al^{3+}}$ in $\mathrm{Fe^{3+}}$. Standard $1{,}00 \cdot 10^{-5}\,\mathrm{mol/L}$ da $152{,}0\,\mathrm{mV}$, standard $1{,}00 \cdot 10^{-4}\,\mathrm{mol/L}$ $94{,}0\,\mathrm{mV}$, vzorec $117{,}5\,\mathrm{mV}$ (koncentraciji sta pred mešanjem). Ali voda ustreza mejni vrednosti $1{,}5\,\mathrm{mg/L}$?

**Podatki:** $E_1 = 152{,}0\,\mathrm{mV}$ pri $c_1 = 1{,}00 \cdot 10^{-5}\,\mathrm{mol/L}$, $E_2 = 94{,}0\,\mathrm{mV}$ pri $c_2 = 1{,}00 \cdot 10^{-4}\,\mathrm{mol/L}$, $E_x = 117{,}5\,\mathrm{mV}$, $M(\mathrm{F}) = 19{,}00\,\mathrm{g/mol}$, enaka razredčitev s TISAB
**Iščemo:** $c_x$ in masno koncentracijo fluorida

:::formula
$S = \dfrac{E_2 - E_1}{\log c_2 - \log c_1}, \qquad \log c_x = \log c_2 + \dfrac{E_x - E_2}{S}$
:::

**Rešitev:**

1. Standarda sta natanko dekado narazen: $S = 94{,}0 - 152{,}0 = -58{,}0\,\mathrm{mV}$ (negativno, ker je analit anion).
2. $\log c_x = -4 + \dfrac{117{,}5 - 94{,}0}{-58{,}0} = -4{,}405$.
3. $c_x = 10^{-4{,}405} = 3{,}94 \cdot 10^{-5}\,\mathrm{mol/L}$. Razredčitve ne popravljamo, ker je bila pri standardih enaka.
4. Masna koncentracija: $3{,}94 \cdot 10^{-5} \cdot 19{,}00 \cdot 1000 = 0{,}75\,\mathrm{mg/L}$.
5. Odgovor: voda vsebuje približno $0{,}75\,\mathrm{mg/L}$ fluorida in ustreza meji.

### Primer 3 (izpitna raven)

Farmacevtsko podjetje preverja zobno pasto z natrijevim fluoridom, na kateri piše $1450\,\mathrm{mg/kg}$ fluorida. $0{,}2000\,\mathrm{g}$ paste razpustijo v TISAB in dopolnijo na $100{,}0\,\mathrm{mL}$; ves fluorid preide v raztopino. V $50{,}0\,\mathrm{mL}$ te raztopine potopijo elektrodi. Po dodatku $1{,}00\,\mathrm{mL}$ standarda $\mathrm{NaF}$ s koncentracijo $0{,}0200\,\mathrm{mol/L}$ napetost pade za $31{,}9\,\mathrm{mV}$. Naklon elektrode je $-58{,}5\,\mathrm{mV}$. Izpelji enačbo za standardni dodatek in izračunaj vsebnost fluorida.

**Podatki:** $m = 0{,}2000\,\mathrm{g}$, $V_b = 100{,}0\,\mathrm{mL}$, $V_x = 50{,}0\,\mathrm{mL}$, $V_s = 1{,}00\,\mathrm{mL}$, $c_s = 0{,}0200\,\mathrm{mol/L}$, $\Delta E = -31{,}9\,\mathrm{mV}$, $S = -58{,}5\,\mathrm{mV}$, $M(\mathrm{F}) = 19{,}00\,\mathrm{g/mol}$
**Iščemo:** $c_x$ in vsebnost fluorida v $\mathrm{mg/kg}$

:::formula
$\Delta E = S\log\dfrac{c_xV_x + c_sV_s}{c_x(V_x + V_s)}$
:::

**Rešitev:**

1. Pred dodatkom je $E_1 = K + S\log c_x$, po njem $E_2 = K + S\log\dfrac{c_xV_x + c_sV_s}{V_x + V_s}$. Pri odštevanju $K$ odpade, če se ionska moč ne spremeni; zato potrebujemo enačbo iz okvirčka.
2. Označimo $r = 10^{\Delta E/S}$: $r = 10^{31{,}9/58{,}5} = 3{,}51$.
3. Iz $r\,c_x(V_x + V_s) = c_xV_x + c_sV_s$ izrazimo

$$c_x = \frac{c_sV_s}{r(V_x + V_s) - V_x}$$

4. $c_x = \dfrac{0{,}0200 \cdot 1{,}00}{3{,}51 \cdot 51{,}0 - 50{,}0} = 1{,}55 \cdot 10^{-4}\,\mathrm{mol/L}$.
5. V bučki je $1{,}55 \cdot 10^{-4} \cdot 0{,}1000 \cdot 19{,}00 \cdot 1000 = 0{,}2945\,\mathrm{mg}$ fluorida.
6. Vsebnost: $0{,}2945/(0{,}2000 \cdot 10^{-3}) = 1{,}47 \cdot 10^3\,\mathrm{mg/kg}$.
7. Odgovor: pasta vsebuje okoli $1470\,\mathrm{mg/kg}$ fluorida, $1{,}5\,\%$ nad deklaracijo. Napaka $1\,\mathrm{mV}$ v $\Delta E$ bi rezultat spremenila za več kot $5\,\%$, zato se odstopanje od deklaracije skriva v negotovosti.

### Primer 4 – zdaj ti

V elektrarni v kondenzatu pare nadzorujejo natrij pri $1{,}0\,\mathrm{\mu g/L}$. Natrijeva steklena elektroda se na $\mathrm{H^+}$ odziva močneje kot na $\mathrm{Na^+}$: $k_{\mathrm{Na,H}} = 20$. Najmanj kolikšen mora biti pH vzorca, da ioni $\mathrm{H^+}$ k signalu prispevajo največ $5\,\%$ prispevka natrija?

**Podatki:** $\gamma(\mathrm{Na^+}) = 1{,}0\,\mathrm{\mu g/L}$, $M(\mathrm{Na}) = 22{,}99\,\mathrm{g/mol}$, $k_{\mathrm{Na,H}} = 20$, dovoljeni delež $0{,}05$; aktivnosti so enake koncentracijam (zelo razredčeno)
**Iščemo:** najmanjši pH

:::formula
$k_{\mathrm{Na,H}}\,a(\mathrm{H^+}) \le 0{,}05\,a(\mathrm{Na^+})$
:::

**Rešitev:**

1. $c(\mathrm{Na^+}) = 1{,}0 \cdot 10^{-6}/22{,}99 = 4{,}35 \cdot 10^{-8}\,\mathrm{mol/L}$.
2. Pogoj sledi iz oklepaja v Nikolski-Eisenmanovi enačbi: drugi člen mora biti majhen v primerjavi s prvim.
3. Izrazi $a(\mathrm{H^+})$ in izračunaj pH.

:::premisli
Natrijeva elektroda ima $k_{\mathrm{Na,H}} = 20$, v vzorcu je $4{,}35 \cdot 10^{-8}\,\mathrm{mol/L}$ $\mathrm{Na^+}$. Kolikšen je najmanjši pH, pri katerem $\mathrm{H^+}$ prispeva največ $5\,\%$ prispevka natrija, in kako ga dosežemo, ne da bi vzorec onesnažili z natrijem?
---
$a(\mathrm{H^+}) \le \dfrac{0{,}05 \cdot 4{,}35 \cdot 10^{-8}}{20} = 1{,}09 \cdot 10^{-10}$, zato je $\mathrm{pH} \ge 9{,}96$, torej okoli $10$.

Z $\mathrm{NaOH}$ tega ne smemo doseči, ker bi dodali analit. Vzorcu dodajajo hlapno bazo brez natrija, na primer amonijak ali diizopropilamin.
:::

## Pogoste napake

- **»Višja napetost pomeni več analita.«** Drži za katione. Pri fluoridu, kloridu in nitratu je naklon negativen, zato višja napetost pomeni manj aniona. Pred računom zapiši predznak $S$.
- **Naklon $59\,\mathrm{mV}$ za vsak ion.** Kdor pri $\mathrm{Ca^{2+}}$ računa z $59$ namesto $29{,}6\,\mathrm{mV}$, dobi le koren pravega razmerja aktivnosti.
- **Elektroda naj bi merila celotno koncentracijo.** Fluorid v $\mathrm{HF}$ ali v kompleksu z $\mathrm{Al^{3+}}$ zanjo ne obstaja. Zato TISAB ni »neka raztopina za redčenje«, ampak pogoj za pravilen rezultat.
- **Umerjanje samo z enim pufrom.** Ena točka popravi konstanto $K$, o naklonu ne pove ničesar. Postarana elektroda z naklonom $50\,\mathrm{mV}$ bo pri pufru kazala prav, drugod pa ne.
- **Temperaturna kompenzacija »popravi vse«.** Popravi naklon, ne pa resnične spremembe pH vzorca s temperaturo.

## Povzetek

- **Potenciometrija** meri napetost med merilno in referenčno elektrodo pri zanemarljivem toku.
- **Voltmeter** mora imeti mnogo večjo upornost od membrane.
- **Ionoselektivna elektroda** se odziva na aktivnost prostega iona:

$$E = K + S\log a_i$$

- **Naklon** pri $25\,^\circ\mathrm{C}$ je $S = 59{,}2\,\mathrm{mV}/z_i$, pri anionih negativen.
- **Moteči ion** (enak naboj) prispeva $k_{ij}a_j$:

$$E = K + S\log(a_i + k_{ij}a_j)$$

- **Kemija vzorca:** enaka ionska moč, ustrezen pH, brez kompleksov (TISAB pri fluoridu).
- **Določitev:** umeritvena premica, standardni dodatek ali titracija.
- **Napaka** $1\,\mathrm{mV}$ pomeni približno $4\,\%$ pri enovalentnem in $8\,\%$ pri dvovalentnem ionu.

## Za izpit

Znati moraš povedati:

- definicijo potenciometrije, merilne in referenčne elektrode ter vlogo difuzijskega potenciala;
- zakaj merimo brez toka in kolikšna mora biti upornost voltmetra;
- izpeljavo membranskega potenciala s pogoji in teoretični naklon;
- Nikolski-Eisenmanovo enačbo, pomen $k_{ij}$ in definicijo meje zaznave;
- kaj naredi TISAB in kdaj izberemo standardni dodatek ali titracijo;
- zvezo med napako napetosti in relativno napako aktivnosti.

### Naloga 1

Klinični analizator meri natrij z ionoselektivno elektrodo neposredno v plazmi. Kalibratorja z ionsko močjo plazme vsebujeta $100{,}0$ in $160{,}0\,\mathrm{mmol/L}$ $\mathrm{Na^+}$ in dasta $20{,}0$ oziroma $31{,}8\,\mathrm{mV}$, vzorec $30{,}3\,\mathrm{mV}$. a) Izračunaj naklon in koncentracijo $\mathrm{Na^+}$ v **vodi** plazme. b) V zdravi plazmi je voda $93\,\%$ prostornine, analizator zato rezultat preračuna na liter normalne plazme. Kaj izpiše? c) Vzorec je zelo masten in vsebuje le $80\,\%$ vode. Drug analizator odmeri znano prostornino plazme, jo močno razredči in izmeri skupno množino natrija na liter plazme. Kaj izpiše in kateri podatek je za bolnika pomembnejši? d) Kolikšno napako v b) povzroči napaka napetosti $0{,}2\,\mathrm{mV}$?

**Rešitev:**

1. a) $S = \dfrac{31{,}8 - 20{,}0}{\log(160{,}0/100{,}0)} = \dfrac{11{,}8}{0{,}2041} = 57{,}8\,\mathrm{mV}$, kar je blizu teoretičnih $59{,}2\,\mathrm{mV}$ pri $25\,^\circ\mathrm{C}$.
2. $\log\dfrac{c_x}{100{,}0} = \dfrac{30{,}3 - 20{,}0}{57{,}8} = 0{,}178$, zato je $c_x = 100{,}0 \cdot 10^{0{,}178} = 150{,}7\,\mathrm{mmol/L}$ vode.
3. b) $0{,}93 \cdot 150{,}7 = 140\,\mathrm{mmol/L}$, povsem običajna vrednost.
4. c) Na liter mastne plazme je le $0{,}80\,\mathrm{L}$ vode, zato je skupna koncentracija $0{,}80 \cdot 150{,}7 = 121\,\mathrm{mmol/L}$.
5. Drugi rezultat kaže navidezno pomanjkanje natrija (psevdohiponatriemija). Celice čutijo aktivnost v vodi plazme, ta pa je običajna, zato je pomembnejši neposredni rezultat. Metodi merita različni količini; nobena ni pokvarjena.
6. d) Faktor napake: $10^{0{,}2/57{,}8} = 1{,}008$, torej $0{,}8\,\%$ oziroma okoli $1{,}1\,\mathrm{mmol/L}$.
7. Odgovor: neposredna metoda izpiše $140$, posredna $121\,\mathrm{mmol/L}$. Že $0{,}2\,\mathrm{mV}$ pomeni $1{,}1\,\mathrm{mmol/L}$, zato se takšni analizatorji pogosto samodejno umerjajo.

### Naloga 2

a) Natančno navedi pogoje in izpelji enačbo za potencial ionoselektivne membrane. b) Iz nje izpelji naklon in ga izračunaj za $\mathrm{Ca^{2+}}$ pri $37\,^\circ\mathrm{C}$. c) Izpelji relativno napako aktivnosti zaradi majhne napake napetosti. d) Utemelji, ali drži: »Z razredčenjem vzorca se relativna napaka neposredne potenciometrije zmanjša.«

**Rešitev:**

1. a) Pogoji: skozi površino prehaja le ion $i$, na obeh površinah je ravnotežje, sestava membrane je na obeh površinah enaka, tok je zanemarljiv.
2. Iz enakosti elektrokemijskih potencialov: $\varphi_\mathrm{m} - \varphi = \text{konst.} + \dfrac{RT}{z_iF}\ln a_i$ za vzorec in za notranjo raztopino.
3. Odštejemo zapisa: $E_\mathrm{M} = \varphi_\text{notri} - \varphi_\text{vzorec} = \dfrac{RT}{z_iF}\ln\dfrac{a_i(\text{vzorec})}{a_i(\text{notri})}$.
4. b) Notranja aktivnost je stalna, $\ln a = \ln 10 \cdot \log a$, zato je $S = \dfrac{RT\ln 10}{z_iF}$.
5. Za $\mathrm{Ca^{2+}}$ pri $310{,}15\,\mathrm{K}$: $S = \dfrac{8{,}314 \cdot 310{,}15 \cdot 2{,}3026}{2 \cdot 96\,485} = 0{,}0308\,\mathrm{V}$, torej $30{,}8\,\mathrm{mV}$ na dekado.
6. c) $E = K + \dfrac{S}{\ln 10}\ln a$ odvajamo: $\mathrm{d}E = \dfrac{S}{\ln 10} \cdot \dfrac{\mathrm{d}a}{a}$, torej $\dfrac{\Delta a}{a} \approx \dfrac{\ln 10}{|S|}\,\Delta E$.
7. d) Ne drži. V izrazu ni aktivnosti, zato je na linearnem delu napaka pri dani $\Delta E$ enaka pred razredčenjem in po njem. Preveliko razredčenje celo škodi: približamo se meji zaznave, kjer se krivulja izravna in ista $\Delta E$ pomeni večjo napako.

### Naloga 3

V hladilni vodi elektrarne določajo klorid, ker pospešuje korozijo nerjavnega jekla. $100{,}0\,\mathrm{mL}$ vode titrirajo z $0{,}0200\,\mathrm{mol/L}$ $\mathrm{AgNO_3}$; merijo napetost srebrne elektrode proti $\mathrm{Ag/AgCl}$ z nasičenim $\mathrm{KCl}$ ($+0{,}197\,\mathrm{V}$) in dvojnim stikom. Ekvivalentna točka je pri $14{,}10\,\mathrm{mL}$. Podatki pri $25\,^\circ\mathrm{C}$: $E^\circ(\mathrm{Ag^+/Ag}) = +0{,}799\,\mathrm{V}$, $K_\mathrm{sp}(\mathrm{AgCl}) = 1{,}8 \cdot 10^{-10}$, $M(\mathrm{Cl}) = 35{,}45\,\mathrm{g/mol}$. Drugih ionov, ki bi z $\mathrm{Ag^+}$ tvorili oborino, ni; koncentracije vzemi za aktivnosti. a) Izračunaj masno koncentracijo klorida. b) Izračunaj napetost pri $7{,}05\,\mathrm{mL}$, v ekvivalentni točki in pri $15{,}10\,\mathrm{mL}$. c) Zakaj potrebujemo dvojni stik?

**Rešitev:**

1. a) $n(\mathrm{Cl^-}) = 0{,}0200 \cdot 14{,}10 = 0{,}282\,\mathrm{mmol}$ (razmerje $1 : 1$).
2. $\gamma = \dfrac{0{,}282 \cdot 35{,}45}{0{,}1000} = 100\,\mathrm{mg/L}$.
3. b) Napetost člena je $E = 0{,}799 + 0{,}0592\log[\mathrm{Ag^+}] - 0{,}197$ v voltih.
4. Pri $7{,}05\,\mathrm{mL}$ ostane polovica klorida v $107{,}05\,\mathrm{mL}$: $[\mathrm{Cl^-}] = 0{,}141/107{,}05 = 1{,}317 \cdot 10^{-3}\,\mathrm{mol/L}$.
5. $[\mathrm{Ag^+}] = \dfrac{1{,}8 \cdot 10^{-10}}{1{,}317 \cdot 10^{-3}} = 1{,}37 \cdot 10^{-7}\,\mathrm{mol/L}$, $E = 0{,}602 + 0{,}0592 \cdot (-6{,}864) = 0{,}196\,\mathrm{V}$.
6. V ekvivalentni točki je $[\mathrm{Ag^+}] = [\mathrm{Cl^-}] = \sqrt{1{,}8 \cdot 10^{-10}} = 1{,}34 \cdot 10^{-5}\,\mathrm{mol/L}$ in $E = 0{,}602 + 0{,}0592 \cdot (-4{,}872) = 0{,}314\,\mathrm{V}$.
7. Pri $15{,}10\,\mathrm{mL}$ je v prebitku $0{,}0200 \cdot 1{,}00 = 0{,}0200\,\mathrm{mmol}$ $\mathrm{Ag^+}$ v $115{,}1\,\mathrm{mL}$: $[\mathrm{Ag^+}] = 1{,}74 \cdot 10^{-4}\,\mathrm{mol/L}$, $E = 0{,}602 + 0{,}0592 \cdot (-3{,}760) = 0{,}379\,\mathrm{V}$.
8. c) $\mathrm{KCl}$ iz navadne referenčne elektrode bi uhajal v vzorec in porabljal titrant, na stiku pa bi se obarjal $\mathrm{AgCl}$. Zunanja raztopina dvojnega stika je zato $\mathrm{KNO_3}$.
9. Odgovor: voda vsebuje $100\,\mathrm{mg/L}$ klorida; napetosti so $0{,}196$; $0{,}314$ in $0{,}379\,\mathrm{V}$.

## Drugače: Na sliki

Merilna veriga od leve proti desni:

:::risba skica
opis: Merilna veriga za potenciometrijo. V čaši z vzorcem stojita dve cevasti elektrodi. Leva je merilna: spodaj jo zapira membrana, znotraj sta stalna raztopina in žica. Desna je referenčna: v njej sta stalna raztopina in žica, z vzorcem jo povezuje porozna frita. Obe žici vodita do voltmetra z zelo veliko upornostjo nad čašo.
območje: 0; 0 .. 16; 14,4
pravokotnik: 0,6; 0,6 .. 15,4; 5,6 | modra
črta: 0,6; 6,6 -> 0,6; 0,6 -> 15,4; 0,6 -> 15,4; 6,6
pravokotnik: 4; 2,6 .. 6; 10 | ozadje
pravokotnik: 10; 2,6 .. 12; 10 | ozadje
pravokotnik: 4; 2,1 .. 6; 2,7 | oranžna polno
pravokotnik: 10,7; 2,1 .. 11,3; 2,7 | siva polno
črta: 5; 4 -> 5; 12 -> 11; 12 -> 11; 4 | debelo
krog: 8; 12 | 1,1 | ozadje
napis: 8; 12 | mV | sredina
napis: 8; 13,8 | voltmeter | sredina
napis: 3,7; 9,5 | merilna | levo
napis: 3,7; 8,5 | elektroda | levo
napis: 12,3; 9,5 | referenčna | desno
napis: 12,3; 8,5 | elektroda | desno
napis: 8; 8,2 | stalni | sredina
napis: 8; 7,2 | raztopini | sredina
puščica: 6,5; 7,7 -> 5,3; 6,9
puščica: 9,5; 7,7 -> 10,7; 6,9
napis: 3,7; 2,4 | membrana | levo
napis: 12,3; 2,4 | frita | desno
napis: 8; 1,4 | vzorec | sredina
podnapis: Od vzorca je pri dobri meritvi odvisen skoraj samo potencial na zunanji strani membrane.
:::

Z merjenjem si pomagaj kot z lestvijo, na kateri je razdalja med klini stalna. En klin je ena dekada aktivnosti: pri enovalentnem kationu se s vsakim klinom napetost dvigne za $59\,\mathrm{mV}$, pri dvovalentnem le za $30\,\mathrm{mV}$. Pri anionih se spuščaš. Umeritev pove, na kateri višini stoji lestev (konstanta $K$) in kako daleč narazen so klini (naklon $S$). Spodaj se lestev konča v megli: pod mejo zaznave klini niso več ločeni.

## Drugače: Uporaba v stroki

**Energetika.** Natrij v pari opozori na vdor soli v kotel, še preden se naloži na lopaticah turbine. Izolacijsko olje transformatorja preverijo s kulometrično Karl Fischerjevo titracijo: jod nastaja z elektrolizo in reagira z vodo v razmerju $1 : 1$, zato je $m(\mathrm{H_2O}) = qM/(2F)$. Naboj $0{,}932\,\mathrm{C}$ za $4{,}35\,\mathrm{g}$ olja pomeni $87{,}0\,\mathrm{\mu g}$ vode, to je $20\,\mathrm{mg/kg}$. Umeritvene premice tu ni, ker merilo postane Faradayeva konstanta.

**Laboratorijska biomedicina.** Plinski analizatorji krvi z miniaturnimi elektrodami v nekaj minutah določijo pH, $\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{Cl^-}$ in ionizirani $\mathrm{Ca^{2+}}$. Prav prosti kalcij, ne vezani na beljakovine, je tisti, ki ga organizem uravnava, zato je odziv na aktivnost prednost.

**Okolje in sanitarno inženirstvo.** Nitratne in amonijeve elektrode sproti spremljajo čistilne naprave. Motita ju klorid oziroma kalij, zato rezultate redno primerjajo z laboratorijsko metodo.

**Farmacija in živilstvo.** pH določa obstojnost mnogih raztopin in varnost živil. Pri obarvanih ali motnih vzorcih potenciometrična titracija nadomesti barvni indikator, ki ga oko ne bi videlo.

## Drugače: Bolj natančno

**Aktivnostni koeficient.** Za ionsko moč $I_\mathrm{c}$ do približno $0{,}1\,\mathrm{mol/L}$ (v enačbi brez enote) ga v vodi pri $25\,^\circ\mathrm{C}$ oceni razširjena Debye-Hücklova enačba, tu v poenostavljeni Güntelbergovi obliki:

$$\log\gamma_i = -0{,}51\,z_i^2\,\frac{\sqrt{I_\mathrm{c}}}{1 + \sqrt{I_\mathrm{c}}}$$

Pri $I_\mathrm{c} = 0{,}10$ in $z_i = \pm 1$ dobimo $\gamma_i = 0{,}75$. Vzorec brez dodanega elektrolita, umerjen s standardi pri $I_\mathrm{c} = 0{,}10$, bi zato kazal do $33\,\%$ preveč.

**Kaj je izmerjeni pH.** Definicija $\mathrm{pH} = -\log a(\mathrm{H^+})$ vsebuje aktivnost enega samega iona, ki je termodinamsko ne moremo izmeriti neodvisno od drugih. Zato je praktična lestvica pH določena z dogovorjenimi vrednostmi standardnih pufrov.

**Različna naboja.** Če moteči ion nima enakega naboja kot analit, se Nikolski-Eisenmanova enačba običajno zapiše kot $E = K + S\log\left(a_i + k_{ij}a_j^{z_i/z_j}\right)$. Takšna oblika je približek in v prehodnem območju, kjer sta prispevka podobna, napove potencial slabše.

**Steklo.** Membrana steklene elektrode na površini tvori tanko hidratirano plast, v kateri se ioni $\mathrm{H^+}$ izmenjujejo z raztopino. Izsušena elektroda se zato odziva počasi. V močno bazičnih raztopinah z veliko $\mathrm{Na^+}$ pokaže prenizek pH (**alkalna napaka**): natrij prispeva po Nikolski-Eisenmanu, čeprav je $k_{\mathrm{H,Na}}$ izjemno majhen.

## Preveri se

? Katera trditev o potenciometriji z ionoselektivno elektrodo drži?
- Skozi celico mora teči dovolj velik tok, da je signal merljiv.
~ To velja za voltametrijo in amperometrijo. Tu tok signal pokvari, ker povzroči padec napetosti na membrani.
- Elektroda izmeri celotno koncentracijo elementa v vseh oblikah.
~ To je bližje atomski absorpcijski spektrometriji (AAS). Membrana se odziva na prosti ion; delež v kompleksih ali v nedisociirani kislini ostane neviden.
+ Pri stalni ionski moči je napetost linearna funkcija logaritma koncentracije prostega iona.
- Napetost je sorazmerna s koncentracijo, tako kot absorbanca.
~ Beer-Lambertov zakon je linearen v $c$, Nernstova enačba pa v $\log c$. Desetkrat večja koncentracija ne da desetkrat večje napetosti.
> $E = K + S\log a_i$. Pri stalni ionski moči je $a_i$ sorazmerna s $c_i$, zato je linearna tudi zveza z $\log c_i$, dokler smo nad mejo zaznave.

? $50{,}0\,\mathrm{mL}$ vode titriramo z $0{,}0200\,\mathrm{mol/L}$ $\mathrm{AgNO_3}$ ob srebrni elektrodi. Z grafa odčitaj ekvivalentno točko. Kolikšna je koncentracija klorida v vodi v $\mathrm{mol/L}$?
:::risba graf
opis: Titracijska krivulja. Vodoravno je prostornina titranta od 0 do 20 mL, navpično napetost v milivoltih. Krivulja do 10 mL počasi raste, najstrmejši skok ima pri 12 mL, nato se izravna.
x: 0 .. 20 | 2 | V / mL
y: 100 .. 500 | 100 | E / mV
f: 602 + 59,2*log(((0,02*x - 0,24)/(50 + x) + sqrt(((0,02*x - 0,24)/(50 + x))^2 + 7,2*10^(-10)))/2) | modra debelo
:::
= 0,0048 | 0,0002
~ 0,083 | Zamenjal si prostornini: množino srebra $0{,}0200 \cdot 12{,}0$ deliš s prostornino vzorca, ne obratno.
~ 0,02 | To je koncentracija titranta. Izračunaj množino klorida in jo deli s prostornino vzorca.
> Skok je najstrmejši pri $12{,}0\,\mathrm{mL}$. $n(\mathrm{Cl^-}) = 0{,}0200 \cdot 12{,}0 = 0{,}240\,\mathrm{mmol}$, $c = 0{,}240/50{,}0 = 0{,}0048\,\mathrm{mol/L}$.

? Študent meri $\mathrm{Ca^{2+}}$ pri $25\,^\circ\mathrm{C}$ s teoretičnim naklonom: »1. Napetost vzorca je $14{,}8\,\mathrm{mV}$ višja kot pri standardu $1{,}0 \cdot 10^{-3}\,\mathrm{mol/L}$. 2. $\log(c/c_s) = 14{,}8/59{,}2 = 0{,}25$. 3. $c = 10^{0{,}25} \cdot c_s = 1{,}8 \cdot 10^{-3}\,\mathrm{mol/L}$.« Kje je napaka?
- V 1. koraku: razliko bi moral odšteti obratno.
~ Kalcij je kation, zato višja napetost pomeni več iona. Predznak je pravilen.
+ V 2. koraku: naklon za ion z nabojem $+2$ je $29{,}6\,\mathrm{mV}$.
- V 3. koraku: namesto $10^x$ bi moral vzeti $e^x$.
~ Naklon $59{,}2\,\mathrm{mV}$ že velja za desetiški logaritem, zato je $10^x$ pravilna obratna funkcija.
> $\log(c/c_s) = 14{,}8/29{,}6 = 0{,}50$, torej $c = 3{,}2 \cdot 10^{-3}\,\mathrm{mol/L}$. Študentov rezultat je skoraj pol premajhen.

? Primerjaj teoretične naklone elektrod pri $25\,^\circ\mathrm{C}$ in jih razvrsti od najbolj pozitivnega do najbolj negativnega.
1. natrijeva, $\mathrm{Na^+}$
2. kalcijeva, $\mathrm{Ca^{2+}}$
3. sulfidna, $\mathrm{S^{2-}}$
4. fluoridna, $\mathrm{F^-}$
> $S = 59{,}2\,\mathrm{mV}/z_i$: $+59{,}2$; $+29{,}6$; $-29{,}6$; $-59{,}2\,\mathrm{mV}$.

? Vodovod preverja fluorid v vodi, ki vsebuje sledove aluminija po čiščenju z $\mathrm{Al^{3+}}$. Laborant je pozabil dodati TISAB vzorcu, standarda pa sta ga imela. Kaj je najverjetneje narobe z rezultatom, če upoštevamo samo vpliv aluminija?
- Previsok je, ker elektroda zazna tudi $\mathrm{Al^{3+}}$.
~ Membrana iz $\mathrm{LaF_3}$ se na $\mathrm{Al^{3+}}$ ne odziva tako. Aluminij moti posredno, ker veže fluorid.
- Nič, saj aluminij ni anion.
~ Moteči vpliv ni nujno odziv membrane. Snov lahko moti tudi tako, da analit odvzame iz proste oblike.
+ Prenizek je, ker je del fluorida vezan v komplekse z $\mathrm{Al^{3+}}$.
> Elektroda meri proste ione $\mathrm{F^-}$. Kompleksant v TISAB veže $\mathrm{Al^{3+}}$ in fluorid sprosti. Brez njega je prostega fluorida manj in odčitek prenizek.

<<RACUN
vrednost: 177*10/(10+200) | 8.4
vrednost: (-1.5-171.5)/2.99 | -57.86
vrednost: 7+(143+1.5)/(-57.86) | 4.50
vrednost: 10^(-4.405) | 3.94*10^(-5)
vrednost: 3.94*10^(-5)*19*1000 | 0.75
vrednost: 10^(31.9/58.5) | 3.51
vrednost: 0.02/(3.51*51-50) | 1.55*10^(-4)
vrednost: 1.55*10^(-4)*0.1*19*1000/0.0002 | 1472.5
vrednost: -ln(0.05*4.35*10^(-8)/20)/ln(10) | 9.96
vrednost: 10^(-6)/22.99 | 4.35*10^(-8)
vrednost: 11.8/(ln(1.6)/ln(10)) | 57.8
vrednost: 100*10^(10.3/57.8) | 150.7
vrednost: 0.93*150.7 | 140
vrednost: 0.80*150.7 | 121
vrednost: 0.0200*14.10*35.45/0.1 | 100
vrednost: 8.314*310.15*ln(10)/(2*96485) | 0.0308
vrednost: 0.0592*(-6.864)+0.602 | 0.196
vrednost: 0.0592*(-4.872)+0.602 | 0.314
vrednost: 0.0592*(-3.760)+0.602 | 0.379
vrednost: 0.932*18.015*1000000/(2*96485) | 87.0
vrednost: 0.02*12/50 | 0.0048
>>

:::simboli
E | napetost med merilno in referenčno elektrodo | E = K + S\log a_i | V | tudi potencial elektrode; E° standardni
E_{\mathrm{mer}} | potencial merilne elektrode | | V
E_{\mathrm{ref}} | potencial referenčne elektrode | | V | praktično stalen
E_{\mathrm{d}} | difuzijski potencial | | V
E_\mathrm{M} | membranski potencial | E_\mathrm{M} = \frac{RT}{z_iF}\ln\frac{a_i(\text{vzorec})}{a_i(\text{notri})} | V
\Delta E | sprememba oziroma napaka napetosti | | mV
E_1, E_2, E_4, E_7, E_x | izmerjene napetosti standardov in vzorca | | mV
U | napetost, ki jo pokaže voltmeter | U = E\frac{R_\mathrm{v}}{R_\mathrm{v} + R_\mathrm{m}} | V
R_\mathrm{v} | notranja upornost voltmetra | | \Omega
R_\mathrm{m} | upornost membrane | | \Omega
K | konstanta elektrode | | mV | določimo jo z umeritvijo
S | naklon elektrode | S = \frac{RT\ln 10}{z_iF} | mV | na dekado aktivnosti
S_\mathrm{pH} | naklon na enoto pH | | mV
a, a_i, a_j | aktivnost analita in motečega iona | a_i = \gamma_i\frac{c_i}{c^\circ} | –
\Delta a | napaka aktivnosti | | –
a_\mathrm{ox}, a_\mathrm{red} | aktivnost oksidirane in reducirane oblike | | –
\gamma_i | aktivnostni koeficient iona | | –
\gamma | masna koncentracija | | mg/L
k_{ij} | koeficient selektivnosti | | – | odziv na $j$ glede na $i$
k_{\mathrm{Na,H}} | koeficient selektivnosti natrijeve elektrode za $\mathrm{H^+}$ | | –
z | število elektronov v polreakciji | | –
z_i | naboj iona s predznakom | | –
F | Faradayeva konstanta | | C/mol | $96\,485$
R | splošna plinska konstanta | | J\,mol^{-1}\,K^{-1} | $8{,}314$
T | absolutna temperatura | | K
\mu_i | kemijski potencial iona v raztopini | | J/mol | μᵢ° standardni
\mu_{i,\mathrm{m}} | kemijski potencial iona v membrani | | J/mol
\varphi | električni potencial raztopine | | V
\varphi_\mathrm{m} | električni potencial membrane | | V
c_1, c_2 | koncentraciji standardov | | mol/L
c_x | koncentracija analita v vzorcu | | mol/L
c_s | koncentracija dodanega standarda | | mol/L
V_x | prostornina vzorca | | mL
V_s | prostornina dodanega standarda | | mL
V_b | prostornina bučke z raztopljeno pasto | | mL
m | masa vzorca | | g
M | molska masa | | g/mol
r | razmerje koncentracij po dodatku in pred njim | r = 10^{\Delta E/S} | –
\mathrm{pH}, \mathrm{pH}_x | pH raztopine, pH vzorca | \mathrm{pH} = -\log a(\mathrm{H^+}) | –
I_\mathrm{c} | ionska moč | | mol/L
:::
