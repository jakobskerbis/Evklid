---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Najpogostejša beljakovina v zelenih listih, in verjetno ena najpogostejših na Zemlji, je slab encim. Rubisko v sekundi predela le nekaj molekul $\mathrm{CO_2}$, medtem ko mnogi encimi predelajo več sto ali tisoč molekul substrata. Poleg tega se moti: pri zmerni temperaturi približno pri vsaki peti reakciji namesto $\mathrm{CO_2}$ zagrabi $\mathrm{O_2}$. Rastlina nato porabi energijo, da napako popravi, in pri tem del že vezanega ogljika izgubi.

V vročinskem valu je napak še več, zato pšenica raste slabše, čeprav ima svetlobe na pretek in vode v tleh še dovolj. Koruza na sosednji njivi isto vročino prenaša precej bolje. Kako list sploh plača vezavo ogljika in zakaj je račun na vroč dan višji?

## Razlaga

### En primer: list v eni sekundi

Kvadratni meter pšeničnega lista naj v sekundi veže $24\,\mathrm{\mu mol}$ $\mathrm{CO_2}$. Zmoto z $\mathrm{O_2}$ za zdaj zanemarimo. Sledimo ogljiku v **stromi**, tekočini v notranjosti kloroplasta.

1. **Karboksilacija.** Encim **rubisko** pripne $\mathrm{CO_2}$ na sladkor s petimi ogljiki, ribulozo-1,5-bisfosfat (**RuBP**). Produkt s šestimi C takoj razpade na dve molekuli 3-fosfoglicerata (**3-PGA**, 3 C). Iz 24 nastane 48 µmol 3-PGA.
2. **Redukcija.** Vsak 3-PGA najprej dobi fosfat od ATP, nato elektrona od NADPH. Nastane gliceraldehid-3-fosfat (**G3P**), trioza-fosfat. Poraba: 48 µmol ATP in 48 µmol NADPH.
3. **Regeneracija.** Od 48 µmol G3P jih gre 40 nazaj v 24 µmol RuBP (ogljik se ujema: $40 \cdot 3 = 24 \cdot 5$). Vsak nastali RuBP stane še en ATP, skupaj 24 µmol.

Za izvoz ostane 8 µmol G3P s skupaj 24 µmol C, natanko toliko, kot ga je vstopilo. Račun za sekundo: 72 µmol ATP in 48 µmol NADPH.

### Splošno: Calvinov cikel

Deljenje s 24 da ceno ene vezave, ki ni odvisna od velikosti lista:

| Faza | ATP na $\mathrm{CO_2}$ | NADPH na $\mathrm{CO_2}$ |
|---|---|---|
| karboksilacija | 0 | 0 |
| redukcija 3-PGA | 2 | 2 |
| regeneracija RuBP | 1 | 0 |
| **skupaj** | **3** | **2** |

**Calvinov cikel** (Calvin-Bensonov, cikel C3) je krožna pot, v kateri se $\mathrm{CO_2}$ veže na RuBP, nastali 3-PGA reducira do trioza-fosfata, RuBP pa obnovi. Za eno triozo za izvoz so potrebni trije obrati (3 $\mathrm{CO_2}$, 9 ATP, 6 NADPH), za ogljik ene glukoze šest (18 ATP, 12 NADPH).

Rastlinam, pri katerih je prvi stabilni produkt vezave 3-PGA s tremi ogljiki, pravimo **rastline C3**. Take so pšenica, riž, krompir in naša drevesa. Trioza-fosfat gre v škrob v stromi ali pa v izmenjavi za fosfat zapusti kloroplast in v citosolu nastane saharoza, ki potuje po floemu.

:::premisli
Osvetljenim algam v hipu ugasnemo luč, $\mathrm{CO_2}$ ostane na voljo. Kaj se v prvih sekundah zgodi s količinama 3-PGA in RuBP?
---
3-PGA se nakopiči, RuBP upade. Rubisko še nekaj časa veže $\mathrm{CO_2}$ in porablja RuBP, zmanjka pa ATP in NADPH, zato se 3-PGA ne reducira in RuBP se ne obnavlja. Če luč pustimo in odvzamemo $\mathrm{CO_2}$, je obratno: RuBP se nabira, 3-PGA upade. Tako so prepoznali vrstni red v ciklu.
:::

### Od kod ATP in NADPH: svetlobne reakcije

Oba nastaneta ob **tilakoidah**, sploščenih membranskih mešičkih v stromi. Njihova notranjost je **lumen**. **Svetlobne reakcije** so prenos elektronov z vode na $\mathrm{NADP^+}$, ki ga poganja svetloba, in z njim sklopljena sinteza ATP.

**Lovljenje svetlobe.** Klorofila *a* in *b* absorbirata predvsem modro in rdečo svetlobo, karotenoidi modro. Stotine teh pigmentov v **antenah** prenašajo vzbujenost do **reakcijskega središča**. Tam poseben par klorofilov *a* elektron zares odda sosednji molekuli. To je **ločitev naboja**, trenutek, ko svetlobna energija postane kemijska. Fotosistem II (PS II) ima središče P680, fotosistem I (PS I) pa P700; številki sta valovni dolžini absorpcijskega vrha v nm.

Pot elektronov nariše **shema Z**. Višje pomeni bolj negativen redoks potencial, torej več energije elektrona.

:::risba skica
opis: Shema Z. Elektron gre z vode (+0,8 V) na P680 (+1,2 V), svetloba ga dvigne na P680* (−0,7 V), nato pada prek plastokinona PQ (0 V), citokromskega kompleksa b6f (+0,3 V) in plastocianina PC (+0,4 V) na P700 (+0,45 V). Druga svetloba ga dvigne na P700* (−1,3 V), od tam pada na feredoksin Fd (−0,4 V) in NADP⁺ (−0,3 V).
območje: -0,2; -2 .. 8; 2,1
enota: 36
puščica: 0,5; -0,8 -> 1,5; -1,15 | | nad | modra
puščica: 1,7; -1,1 -> 1,7; 0,6 | svetloba | levo | oranžna debelo
puščica: 1,8; 0,65 -> 2,7; 0,1 | | nad | modra
puščica: 2,9; -0,05 -> 3,6; -0,28 | | nad | modra
puščica: 3,8; -0,32 -> 4,5; -0,4 | | nad | modra
puščica: 4,7; -0,4 -> 5,4; -0,45 | | nad | modra
puščica: 5,6; -0,4 -> 5,6; 1,2 | svetloba | levo | oranžna debelo
puščica: 5,7; 1,25 -> 6,5; 0,5 | | nad | modra
puščica: 6,7; 0,4 -> 7,4; 0,3 | | nad | modra
napis: 0,35; -1,2 | H₂O | sredina
napis: 1,7; -1,5 | P680 | sredina
napis: 1,7; 0,95 | P680* | sredina
napis: 2,9; 0,4 | PQ | sredina
napis: 3,6; -0,7 | b₆f | sredina
napis: 4,6; -0,8 | PC | sredina
napis: 5,7; -0,85 | P700 | sredina
napis: 5,6; 1,6 | P700* | sredina
napis: 6,8; 0,75 | Fd | sredina
napis: 7,45; -0,1 | NADP⁺ | sredina
podnapis: Shema Z: višje pomeni bolj negativen redoks potencial (višine so približne)
:::

Sledimo elektronu:

1. **PS II.** Vzbujeni P680* odda elektron. Ostane $\mathrm{P680^+}$, najmočnejši biološki oksidant, in potegne elektron iz vode prek manganovega središča $\mathrm{Mn_4CaO_5}$. Razpad vode v lumnu sprosti kisik:
$$\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$$
2. **Med fotosistemoma.** Elektrona prevzame **plastokinon**, odda ju **citokromskemu kompleksu b₆f**, ta pa plastocianinu. Pri tem se protoni prečrpajo iz strome v lumen.
3. **PS I.** Druga vzbuditev elektron dvigne dovolj visoko, da prek feredoksina reducira $\mathrm{NADP^+}$ v NADPH (v stromi).

En elektron torej potrebuje dva fotona, po enega v vsakem fotosistemu. Celotna bilanca **linearnega toka** je

$$\mathrm{2\,H_2O + 2\,NADP^+ \rightarrow O_2 + 2\,NADPH + 2\,H^+}$$

in stane vsaj 8 fotonov. Kisik izvira iz vode, ne iz $\mathrm{CO_2}$; to so potrdili z označenim izotopom $\mathrm{^{18}O}$.

**Kako nastane ATP.** Pri razpadu vode in delu kompleksa b₆f se na 4 elektrone (torej na 8 fotonov) v lumnu nabere približno 12 protonov. Lumen postane kisel (pH okoli 6), stroma bazična (pH okoli 8). Protoni se vračajo skozi **ATP-sintazo**, ki pri tem vrti rotor in v stromi sintetizira ATP. To je **fotofosforilacija**. Kloroplastna sintaza porabi okoli 14 protonov za 3 ATP, zato 8 fotonov da

$$n(\mathrm{ATP}) \approx \frac{12 \cdot 3}{14} \approx 2{,}6$$

Calvinov cikel na 2 NADPH potrebuje 3 ATP, torej malo zmanjka. Razliko pokrije predvsem **ciklični tok**: elektron s feredoksina se vrne na plastokinon in skozi b₆f nazaj v PS I. Nastane ATP, ne pa NADPH ali $\mathrm{O_2}$. Zato list v resnici porabi več kot 8 fotonov na $\mathrm{CO_2}$.

### Kaj omejuje fotosintezo

List hkrati diha. **Neto fotosinteza** $A$ je vezava $\mathrm{CO_2}$, zmanjšana za sproščeni $\mathrm{CO_2}$. V temi je zato negativna. **Svetlobna kompenzacijska točka** je osvetljenost, pri kateri je $A = 0$. Pri šibki svetlobi $A$ narašča premo, ker omejuje dotok fotonov; pri močni se krivulja izravna, ker omejujeta rubisko in dotok $\mathrm{CO_2}$ skozi listne reže.

Presežna vzbujenost bi pri močnem soncu poškodovala PS II. List jo zato delno odda kot toploto, pri čemer sodelujejo karotenoidi (ksantofilski cikel).

Svetloba nadzira tudi Calvinov cikel. Osvetljena stroma ima višji pH in več $\mathrm{Mg^{2+}}$, kar aktivira rubisko, feredoksin pa prek male beljakovine tioredoksina vklopi več encimov cikla. Rubisko odpira še pomožna beljakovina, rubisko-aktivaza, ki je občutljiva na vročino.

### Napaka rubiska: fotorespiracija

Vrnimo se k listu. Aktivno mesto rubiska slabo loči $\mathrm{CO_2}$ in $\mathrm{O_2}$, zato molekuli tekmujeta za isti RuBP. Ob **oksigenaciji** nastaneta en 3-PGA in en 2-fosfoglikolat (2 C), ki v Calvinovem ciklu ni uporaben.

**Fotorespiracija** je pot, ki se začne z oksigenacijo RuBP, porabi $\mathrm{O_2}$ in energijo, sprosti $\mathrm{CO_2}$ ter iz dveh fosfoglikolatov reši en 3-PGA. Teče skozi tri organele:

| Organel | Kaj se zgodi |
|---|---|
| kloroplast | 2-fosfoglikolat → glikolat |
| peroksisom | glikolat → glioksilat → glicin; nastane $\mathrm{H_2O_2}$, ki ga razgradi katalaza |
| mitohondrij | 2 glicina → serin + $\mathrm{CO_2}$ + $\mathrm{NH_3}$ |
| peroksisom, nato kloroplast | serin → glicerat → 3-PGA; $\mathrm{NH_3}$ se ponovno veže |

Štirje ogljiki dveh fosfoglikolatov se razdelijo: trije pristanejo v 3-PGA, eden v $\mathrm{CO_2}$: rešene so tri četrtine. Na **dve** oksigenaciji se sprosti **en** $\mathrm{CO_2}$. Če je $V_c$ hitrost karboksilacije, $V_o$ hitrost oksigenacije in $R_d$ mitohondrijsko dihanje na svetlobi, je

$$A = V_c - 0{,}5\,V_o - R_d$$

Kolikokrat se rubisko zmoti, pove razmerje

$$\varphi = \frac{V_o}{V_c} = \frac{1}{S} \cdot \frac{[\mathrm{O_2}]}{[\mathrm{CO_2}]}$$

kjer je $S$ **specifičnost** rubiska. Pri 25 °C vzemimo $S = 100$, $[\mathrm{O_2}] = 250\,\mathrm{\mu mol/L}$ in $[\mathrm{CO_2}] = 10\,\mathrm{\mu mol/L}$ ob encimu. Dobimo $\varphi = 0{,}25$: na štiri pravilne reakcije ena napačna.

Oksigenacija ni zastonj. Predelava produktov in obnova RuBP stane približno 3,5 ATP in 2 NADPH na oksigenacijo. Splošna cena je zato

$$V_{\mathrm{ATP}} = 3V_c + 3{,}5V_o$$
$$V_{\mathrm{NADPH}} = 2V_c + 2V_o$$

Na vroč in suh dan se $\varphi$ poveča iz treh razlogov: specifičnost $S$ s temperaturo pada, topnost $\mathrm{CO_2}$ se zmanjša bolj kot topnost $\mathrm{O_2}$, rastlina pa pripre reže, da varčuje z vodo, in $\mathrm{CO_2}$ v listu upade. Fotorespiracija ni povsem nekoristna: reši večino ogljika, odstrani strupeni 2-fosfoglikolat in porabi odvečno energijo, ko $\mathrm{CO_2}$ primanjkuje.

### Dva načina, kako rubisku dostaviti več ogljikovega dioksida

**Rastline C4** (koruza, sirek, proso, sladkorni trs) delo razdelijo **prostorsko**. V celicah mezofila encim **PEP-karboksilaza** veže ogljik kot $\mathrm{HCO_3^-}$ na fosfoenolpiruvat (PEP). Nastane oksaloacetat s štirimi C, iz njega malat ali aspartat. Ta potuje v celice **žilnega ovoja**, tam odda $\mathrm{CO_2}$ in ob rubisku ga je približno desetkrat več. PEP-karboksilaza $\mathrm{O_2}$ ne veže. Obnova PEP stane 2 ekvivalenta ATP na $\mathrm{CO_2}$, skupaj torej 5 ATP in 2 NADPH. Razporeditvi celic v dveh vencih okoli žile rečemo **venčasta (kranz) anatomija**.

**Rastline CAM** (opuncija, ananas, homulica) isto delo razdelijo **časovno**. Ponoči odprejo reže in s PEP-karboksilazo kopičijo jabolčno kislino v vakuoli. Podnevi reže zaprejo, iz malata sprostijo $\mathrm{CO_2}$ in ga na svetlobi vežejo v Calvinovem ciklu. Z vodo ravnajo najbolj varčno, rastejo pa praviloma počasi, ker kapaciteta vakuole omejuje dnevno zalogo ogljika.

| | C3 | C4 | CAM |
|---|---|---|---|
| prvi encim | rubisko | PEP-karboksilaza | PEP-karboksilaza (ponoči) |
| ločitev | ni je | prostorska | časovna |
| izguba s fotorespiracijo | znatna | zelo majhna | majhna |

Calvinov cikel in rubisko imajo **vse tri** skupine; C4 in CAM sta dodani črpalki, ne nadomestili.

Kdaj se črpalka C4 izplača? Napovej: ali koruza na vroč dan porabi manj ATP kot pšenica že zaradi same vročine ali šele, ko pšenica pripre reže? Najprej preklopi na 38 °C, nato zmanjšuj $\mathrm{CO_2}$ ob rubisku. Skica računa po enačbah za $\varphi$, $A$ (brez $R_d$) in $V_{\mathrm{ATP}}$.

:::skica fotorespiracija/cena-napake
opis: Interaktivna skica. Rubisko pšenice pri 25 °C in 10 µmol/L ogljikovega dioksida: od 100 reakcij je 20 napačnih, razmerje oksigenacij in karboksilacij je 0,25, obdržani ogljikov dioksid stane 4,4 ATP, pri koruzi 5 ATP. Učenec izbere 25 ali 38 °C in spreminja koncentracijo ogljikovega dioksida ob rubisku. Pri 38 °C in 10 µmol/L pšenica s 4,8 ATP še porabi manj, pri 7,5 µmol/L pa stane 5,5 ATP. Meja je pri razmerju ena tretjina.
:::

:::premisli
Zakaj koruza kljub črpalki ne izpodrine pšenice in trav C3 na hladnih, oblačnih severnih travnikih?
---
Pri nizki temperaturi je $\varphi$ majhen, zato črpalka prepreči malo škode, njena cena 2 ATP na $\mathrm{CO_2}$ pa ostane. V šibki svetlobi je ATP ravno tisto, česar primanjkuje. Prednost C4 se pokaže v toploti in močni svetlobi ter ob pomanjkanju vode.
:::

## Rešeni primeri

### Primer 1: izkoristek z rdečo svetlobo

Za vezavo enega $\mathrm{CO_2}$ je potrebnih vsaj 8 fotonov. Kolikšen največji delež energije rdeče svetlobe z valovno dolžino 680 nm se lahko shrani v glukozi, če je njena prosta entalpija glede na $\mathrm{CO_2}$ in vodo $2870\,\mathrm{kJ/mol}$?

**Podatki:** $\lambda = 680\,\mathrm{nm}$, 8 fotonov na $\mathrm{CO_2}$, $\Delta G = 2870\,\mathrm{kJ/mol}$, $h = 6{,}626 \cdot 10^{-34}\,\mathrm{J\,s}$, $c = 2{,}998 \cdot 10^{8}\,\mathrm{m/s}$, $N_A = 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}}$
**Iščemo:** izkoristek $\eta$

:::formula
$E_m = \dfrac{N_A\,h\,c}{\lambda}$, $\eta = \dfrac{\Delta G}{n\,E_m}$
:::

**Rešitev:**

1. Energija enega mola fotonov je $E_m \approx 176\,\mathrm{kJ/mol}$ (valovno dolžino vstavimo v metrih).
2. Glukoza ima 6 atomov C, zato potrebujemo $n = 6 \cdot 8 = 48$ molov fotonov na mol.
3. Vložena energija je $48 \cdot 176 = 8448\,\mathrm{kJ}$.
4. $\eta = \frac{2870}{8448} \approx 0{,}34$.
5. Odgovor: največ okoli $34\,\%$. Na njivi se v biomaso shrani le nekaj odstotkov sončne energije, ker del svetlobe ni uporaben, del se odbije, izgube pa prispevajo še zasičenje, fotorespiracija in dihanje.

### Primer 2: list z zmoto rubiska

V pšeničnem listu je $V_c = 40$, $V_o = 10$ in $R_d = 1$ (vse v $\mathrm{\mu mol\,m^{-2}\,s^{-1}}$). Izračunaj neto fotosintezo ter porabo ATP in NADPH. Za koliko odstotkov je poraba ATP večja, kot če oksigenacije ne bi bilo?

**Podatki:** $V_c = 40$, $V_o = 10$, $R_d = 1$
**Iščemo:** $A$, $V_{\mathrm{ATP}}$, $V_{\mathrm{NADPH}}$, povečanje porabe ATP

:::formula
$A = V_c - 0{,}5V_o - R_d$, $V_{\mathrm{ATP}} = 3V_c + 3{,}5V_o$, $V_{\mathrm{NADPH}} = 2V_c + 2V_o$
:::

**Rešitev:**

1. Fotorespiracija sprosti pol $\mathrm{CO_2}$ na oksigenacijo: $0{,}5 \cdot 10 = 5$.
2. $A = 40 - 5 - 1 = 34$.
3. Porabi sta
$$V_{\mathrm{ATP}} = 3 \cdot 40 + 3{,}5 \cdot 10 = 155$$
$$V_{\mathrm{NADPH}} = 80 + 20 = 100$$
4. Brez oksigenacije bi 40 karboksilacij stalo 120 ATP. Razmerje je $\frac{155}{120} \approx 1{,}29$.
5. Odgovor: neto fotosinteza je $34\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$. List porabi $29\,\%$ več ATP, hkrati pa obdrži manj ogljika: izguba je dvojna.

### Primer 3: pšenica ali koruza v vročinskem valu

Pri 25 °C je ob rubisku pšenice $\varphi = 0{,}25$. Na dan z 38 °C je $S = 70$, $[\mathrm{O_2}] = 210\,\mathrm{\mu mol/L}$, zaradi priprtih rež pa $[\mathrm{CO_2}] = 7{,}5\,\mathrm{\mu mol/L}$. (a) Izračunaj $\varphi$ na vroč dan. (b) Izrazi porabo ATP na obdržani $\mathrm{CO_2}$ (brez $R_d$) s $\varphi$ in jo izračunaj za oba dneva. (c) Koruza porabi 5 ATP, oksigenacijo pri njej zanemarimo. Pri katerem $\varphi$ sta po porabi ATP izenačeni?

**Podatki:** $S = 70$, $[\mathrm{O_2}] = 210$, $[\mathrm{CO_2}] = 7{,}5$ (µmol/L), za C4 5 ATP na $\mathrm{CO_2}$
**Iščemo:** $\varphi$, poraba $a$ (ATP na obdržani $\mathrm{CO_2}$) in mejni $\varphi$

:::formula
$\varphi = \dfrac{[\mathrm{O_2}]}{S\,[\mathrm{CO_2}]}$, $a = \dfrac{3V_c + 3{,}5V_o}{V_c - 0{,}5V_o}$
:::

**Rešitev:**

1. (a) $\varphi = \frac{210}{70 \cdot 7{,}5} = 0{,}40$.
2. (b) Števec in imenovalec delimo z $V_c$, da ostane samo razmerje: $a = \frac{3 + 3{,}5\varphi}{1 - 0{,}5\varphi}$.
3. Pri 25 °C: $a = \frac{3{,}875}{0{,}875} \approx 4{,}4$. Na vroč dan: $a = \frac{4{,}4}{0{,}8} = 5{,}5$.
4. (c) Enačba $\frac{3 + 3{,}5\varphi}{1 - 0{,}5\varphi} = 5$ da $3 + 3{,}5\varphi = 5 - 2{,}5\varphi$, torej $6\varphi = 2$ in $\varphi = \frac{1}{3}$.
5. Odgovor: pri zmerni temperaturi je po ATP cenejša pšenica (4,4 proti 5), v vročini koruza (5 proti 5,5). Prag je $\varphi = \frac{1}{3}$. Ker fotorespiracija porablja tudi NADPH, se skupni račun fotonov v prid C4 obrne že pri nekoliko manjšem $\varphi$.

### Primer 4: zdaj ti – od elektronov do ogljika

V listu C3 teče linearni tok $160\,\mathrm{\mu mol}$ elektronov na $\mathrm{m^2}$ in sekundo. Ves NADPH porabita Calvinov cikel in fotorespiracija, $\varphi = 0{,}25$, $R_d = 2\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$. Koliko $\mathrm{O_2}$ sprosti PS II in kolikšna je neto fotosinteza?

**Podatki:** tok elektronov $J = 160$, $\varphi = 0{,}25$, $R_d = 2$ (µmol m⁻² s⁻¹)
**Iščemo:** sproščanje $\mathrm{O_2}$, $V_c$, $A$

:::formula
4 elektroni na $\mathrm{O_2}$, 2 elektrona na NADPH; $V_{\mathrm{NADPH}} = 2V_c(1 + \varphi)$; $A = V_c(1 - 0{,}5\varphi) - R_d$
:::

**Rešitev:**

1. Sproščeni $\mathrm{O_2}$: $\frac{160}{4} = 40\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$.
2. Nastane $\frac{160}{2} = 80\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$ NADPH.
3. Dokončaj sam:

:::premisli
Kolikšna sta $V_c$ in $A$?
---
$$V_c = \frac{80}{2 \cdot 1{,}25} = 32$$
$$A = 32 \cdot 0{,}875 - 2 = 26$$
Obe vrednosti sta v $\mathrm{\mu mol\,m^{-2}\,s^{-1}}$. Od 40, kolikor bi omogočil tok elektronov brez oksigenacije in dihanja, ostane 26.
:::

## Pogoste napake

- **»Kisik nastane iz ogljikovega dioksida.«** V zbirni enačbi je $\mathrm{CO_2}$ res edini plin na levi. Toda $\mathrm{O_2}$ nastane že pri oksidaciji vode v PS II, še preden $\mathrm{CO_2}$ vstopi v cikel.
- **»Calvinov cikel je temotna reakcija, zato teče ponoči.«** Neposredno res ne potrebuje fotonov, potrebuje pa sproti nastala ATP in NADPH ter encime, ki jih vključi svetloba. V temi se v nekaj minutah ustavi.
- **»Fotorespiracija je dihanje, ki daje ATP.«** Ime zavaja: porablja $\mathrm{O_2}$ in sprošča $\mathrm{CO_2}$, a ATP porablja. Začne jo rubisko, ne glikoliza.
- **»Ena oksigenacija sprosti en $\mathrm{CO_2}$.«** Za en $\mathrm{CO_2}$ sta potrebna dva glicina, torej dve oksigenaciji. Od tod faktor $0{,}5$.
- **»Rastline C4 nimajo Calvinovega cikla.«** Imajo ga, v celicah žilnega ovoja. Pot C4 je samo dostava $\mathrm{CO_2}$; brez rubiska iz malata ne bi nastal sladkor.

## Povzetek

- **Svetlobne reakcije** v tilakoidah dajo $\mathrm{O_2}$ (iz vode), NADPH in protonski gradient za ATP. Linearni tok potrebuje 8 fotonov na $\mathrm{O_2}$.
- **Ciklični tok** ob PS I da samo dodatni ATP.
- **Calvinov cikel** v stromi: karboksilacija, redukcija, regeneracija RuBP. Cena na $\mathrm{CO_2}$ je 3 ATP in 2 NADPH.
- **Fotorespiracija** se začne z oksigenacijo RuBP; dve oksigenaciji sprostita en $\mathrm{CO_2}$:
$$A = V_c - 0{,}5\,V_o - R_d$$
- **Delež napak** raste z vročino in zaprtimi režami:
$$\varphi = \frac{[\mathrm{O_2}]}{S\,[\mathrm{CO_2}]}$$
- **C4** loči vezavo prostorsko, **CAM** časovno; obe zmanjšata fotorespiracijo in izgubo vode.

## Za izpit

Znati moraš povedati:

- pot elektrona po shemi Z, mesta sproščanja $\mathrm{O_2}$ in prenosa protonov;
- razliko med linearnim in cikličnim tokom po produktih;
- tri faze Calvinovega cikla z bilanco ogljika, ATP in NADPH;
- definicijo fotorespiracije, tri organele in izpeljavo faktorja $0{,}5$;
- zakaj vročina in suša povečata $\varphi$;
- primerjavo C3, C4 in CAM: encim, kraj, čas, cena.

### Naloga 1

Za rubisko rastline C3 pri 25 °C velja $S = 100$, $V_{\max} = 100\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$, konstanti za $\mathrm{CO_2}$ in $\mathrm{O_2}$ sta $K_c = 10$ in $K_o = 400\,\mathrm{\mu mol/L}$. Kisik je kompetitivni zaviralec karboksilacije, $[\mathrm{O_2}] = 250\,\mathrm{\mu mol/L}$. (a) Izpelji koncentracijo $\mathrm{CO_2}$, pri kateri fotorespiracija sprosti ravno toliko $\mathrm{CO_2}$, kot se ga veže ($R_d$ zanemari), in jo izračunaj. (b) Za koliko odstotkov se poveča $A$, če se $[\mathrm{CO_2}]$ ob rubisku zaradi višje koncentracije v ozračju poveča z 10 na $14\,\mathrm{\mu mol/L}$? (c) Zakaj se bo koruza na isto spremembo odzvala precej manj?

**Rešitev:**

1. (a) Pogoj je $V_c = 0{,}5V_o$, torej $\varphi = 2$. Iz $\frac{[\mathrm{O_2}]}{S\,[\mathrm{CO_2}]} = 2$ sledi
$$\Gamma^* = \frac{[\mathrm{O_2}]}{2S}$$
$$\Gamma^* = \frac{250}{200} = 1{,}25\,\mathrm{\mu mol/L}$$
2. (b) Kompetitivni zaviralec poveča navidezno konstanto:
$$K' = K_c\left(1 + \frac{[\mathrm{O_2}]}{K_o}\right)$$
$$K' = 10 \cdot 1{,}625 = 16{,}25\,\mathrm{\mu mol/L}$$
3. Pri 10 µmol/L: $V_c = \frac{100 \cdot 10}{10 + 16{,}25} \approx 38{,}1$ in $\varphi = 0{,}25$, zato $A = 38{,}1 \cdot 0{,}875 \approx 33{,}3$.
4. Pri 14 µmol/L: $V_c = \frac{100 \cdot 14}{14 + 16{,}25} \approx 46{,}3$ in $\varphi = \frac{250}{1400} \approx 0{,}179$, zato $A = 46{,}3 \cdot 0{,}911 \approx 42{,}1$.
5. $\frac{42{,}1}{33{,}3} \approx 1{,}26$: neto vezava se poveča za približno $26\,\%$. Prispevata oba učinka, hitrejša karboksilacija in manjši delež oksigenacije.
6. (c) V žilnem ovoju koruze je $\mathrm{CO_2}$ že skoraj nasičen in oksigenacije skoraj ni, zato dodatni $\mathrm{CO_2}$ rubiska ne pospeši bistveno. Posredno koristi ob suši, ker lahko rastlina bolj pripre reže.
7. Račun velja, dokler omejuje rubisko. Če omejuje svetloba ali dušik, je povečanje manjše.

### Naloga 2

Izoliranim osvetljenim tilakoidam z dovolj $\mathrm{NADP^+}$, ADP in fosfata dodamo (a) herbicid diuron (DCMU), ki v PS II blokira prenos elektronov na plastokinon, (b) razklopnik, ki protone prosto prepušča skozi membrano. Za vsak poskus utemelji, kaj se zgodi s sproščanjem $\mathrm{O_2}$ ter z nastajanjem NADPH in ATP. Kaj se spremeni, če pri (a) dodamo umetni donor, ki elektrone daje PS I?

**Rešitev:**

1. (a) PS II elektronov ne more oddajati naprej, zato se ločitev naboja ne more ponavljati in oksidacija vode se ustavi: $\mathrm{O_2}$ se ne sprošča.
2. Elektroni iz vode ne pridejo do PS I, zato tudi NADPH ne nastaja. Linearna sinteza ATP se ustavi; ob dodanem feredoksinu lahko nekaj ATP še nastane s cikličnim tokom, ker ta PS II ne potrebuje.
3. (b) Gradient protonov izgine, ATP-sintaza nima pogona: ATP ne nastaja.
4. Prenos elektronov teče naprej. Celo pospeši se, ker visoka koncentracija protonov v lumnu ne zavira več kompleksa b₆f. Sproščanje $\mathrm{O_2}$ in nastajanje NADPH se nadaljujeta.
5. Umetni donor obide zaporo: PS I spet reducira $\mathrm{NADP^+}$ in NADPH nastaja, $\mathrm{O_2}$ pa še vedno ne, saj voda ni več vir elektronov.
6. Poskusa skupaj pokažeta, da je sinteza ATP s prenosom elektronov povezana samo prek protonskega gradienta.

## Drugače: Z analogijo

Kloroplast je delavnica z elektrarno. Elektrarna (tilakoide) polni dve vrsti baterij, ATP in NADPH, odpadek je kisik. V delavnici (stroma) delavec rubisko sestavlja izdelke iz dostavljenih delov.

Delavec je počasen in kratkoviden: s traku občasno vzame napačen del ($\mathrm{O_2}$). Napačen izdelek roma skozi tri oddelke popravljalnice, vrnejo ga, a z manjkajočim koščkom. To je fotorespiracija. V vročini se dostavna vrata (reže) priprejo in na traku je pravih delov manj, zato je napak več.

C4 zaposli vratarja z dobrim vidom, ki prave dele pobira spredaj in jih nosi v zaprto sobo k delavcu. Vratar stane 2 bateriji ATP na del. CAM dele pobira ponoči, ko so vrata lahko odprta brez škode, in jih čez dan porabi za zaprtimi vrati.

Meja primerjave: baterije v kloroplastu niso zaloga. ATP in NADPH zadoščata za nekaj sekund, zato delavnica ob izpadu elektrarne hitro obstane.

## Drugače: Uporaba v stroki

- **Pridelava v rastlinjakih.** Paradižnik in kumara sta rastlini C3, zato jima v zaprtem rastlinjaku dovajajo dodatni $\mathrm{CO_2}$. Rubisko dela hitreje in se redkeje zmoti. Pri rastlinah C4 je učinek precej manjši.
- **Varstvo rastlin.** Herbicid terbutilazin v PS II zasede mesto plastokinona in ustavi tok elektronov, podobno kot diuron v Nalogi 2. Koruza ga prenese, ker ga v listih hitro razgradi, mnogi pleveli pa ga ne.
- **Biotehnologija.** V tobak so vgradili krajšo pot, ki glikolat predela kar v kloroplastu. V poljskih poskusih (objava leta 2019) so imele najboljše take rastline za petino do četrtino več biomase. Ali enako velja za pridelek žit, še preverjajo.
- **Ekologija in varstvo narave.** PEP-karboksilaza težji izotop $\mathrm{^{13}C}$ zavrača manj kot rubisko, zato ga je v rastlinah C4 več kot v C3. Razlika se prenese v tkiva živali: iz dlake ali kosti lahko biolog oceni, ali se je žival hranila s koruzo ali z rastlinami C3.

## Drugače: Bolj natančno

**Energija elektronov.** Med vodo ($+0{,}82\,\mathrm{V}$) in $\mathrm{NADP^+}$ ($-0{,}32\,\mathrm{V}$) je pri pH 7 razlika $1{,}14\,\mathrm{V}$. Za dva elektrona je potrebna prosta energija

$$\Delta G = n F\,\Delta E = 2 \cdot 96{,}5 \cdot 1{,}14 \approx 220\,\mathrm{kJ/mol}$$

Štirje moli rdečih fotonov, ki jih porabita, prinesejo okoli $700\,\mathrm{kJ}$. Del razlike se shrani v protonskem gradientu, preostanek je cena za to, da elektron ne pade nazaj.

**Zakaj ravno 3,5 ATP.** Ena oksigenacija da 1 3-PGA neposredno in $0{,}5$ iz fotorespiracije. Redukcija 1,5 3-PGA stane 1,5 ATP in 1,5 NADPH, obnova RuBP 1 ATP, fosforilacija glicerata $0{,}5$ ATP, ponovna vezava $\mathrm{NH_3}$ pa $0{,}5$ ATP in elektrona, enakovredna $0{,}5$ NADPH. Vsota je $3{,}5$ ATP in 2 NADPH.

**Dve omejitvi.** Farquharjev model računa $A$ kot manjšo od dveh vrednosti: ene omeji rubisko (malo $\mathrm{CO_2}$), druge obnova RuBP (malo svetlobe). S tem modelom napovedujejo, kako bodo gozdovi in posevki vezali ogljik v toplejšem ozračju z več $\mathrm{CO_2}$.

## Preveri se

? Raziskovalka algam ponudi vodo, označeno z izotopom $\mathrm{^{18}O}$, in navaden $\mathrm{CO_2}$. Kje se bo oznaka pojavila zaradi svetlobnih reakcij?
- V 3-PGA, ker voda vstopi v Calvinov cikel.
~ Voda se v cikel sicer vključuje, vendar to ni del svetlobnih reakcij. Te vodo oksidirajo v PS II.
+ V sproščenem $\mathrm{O_2}$.
- V $\mathrm{CO_2}$, ki se sprosti s fotorespiracijo.
~ Ta $\mathrm{CO_2}$ nastane iz glicina v mitohondriju, ne v svetlobnih reakcijah.
- Nikjer, ker kisik nastane iz $\mathrm{CO_2}$.
~ To je napačna predstava iz zbirne enačbe. $\mathrm{CO_2}$ se v svetlobnih reakcijah sploh ne porablja.
> Manganovo središče PS II oksidira dve molekuli vode v en $\mathrm{O_2}$, zato sproščeni kisik nosi oznako vode.

? Razvrsti prenašalce v vrstni red, v katerem jih pri linearnem toku obišče elektron.
1. voda
2. P680 (PS II)
3. plastokinon
4. citokromski kompleks b₆f
5. P700 (PS I)
6. feredoksin
> Elektron gre iz vode v PS II, prek plastokinona in b₆f (ter plastocianina) v PS I, nato prek feredoksina na $\mathrm{NADP^+}$.

? Pšenico in koruzo pri 30 °C in močni svetlobi prestavimo iz navadnega zraka (21 % $\mathrm{O_2}$) v zrak z 2 % $\mathrm{O_2}$, $\mathrm{CO_2}$ ostane enak. Kaj se zgodi z neto fotosintezo?
- Pri obeh upade, ker rastlini zmanjka kisika za dihanje.
~ Mitohondrijem zadošča že zelo malo kisika, poleg tega ga list na svetlobi sam sprošča.
+ Pri pšenici se izrazito poveča, pri koruzi se skoraj ne spremeni.
- Pri obeh se enako poveča, ker imata isti encim rubisko.
~ Rubisko res imata obe, vendar ga pri koruzi obdaja veliko $\mathrm{CO_2}$, zato oksigenacije že prej skoraj ni bilo.
- Pri koruzi se izrazito poveča, pri pšenici ne.
~ Zamenjal si skupini: fotorespiracija bremeni C3 (pšenico).
> Manj $\mathrm{O_2}$ zmanjša $\varphi$. Koristi to le rastlini, ki s fotorespiracijo veliko izgublja, torej C3.

? Graf kaže neto fotosintezo lista (v $\mathrm{\mu mol\,m^{-2}\,s^{-1}}$) glede na osvetljenost. Dihanje je pri vseh osvetljenostih enako kot v temi. Kolikšna je celotna (bruto) vezava $\mathrm{CO_2}$ na izravnanem delu krivulje?
:::risba graf
opis: Svetlobna krivulja lista. V temi je neto fotosinteza −2, krivulja nato narašča, seka ničlo pri osvetljenosti okoli 22 in se pri veliki osvetljenosti izravna pri 22.
x: 0 .. 2000 | 500 | osvetljenost
y: -4 .. 26 | 2 | A
f: 24*(1-exp(-x/250))-2 | modra debelo
črta: 0; 22 -> 2000; 22 | siva črtkano
točka: 0; -2 | −2 | desno
:::
= 24 | 0,5
~ 22 | To je neto vrednost. List hkrati izdiha 2, zato veže več.
~ 20 | Dihanje si odštel. Neto vrednost ga že vsebuje kot izgubo, zato ga za bruto prišteješ.
> V temi odčitamo dihanje 2, na izravnanem delu neto 22. Bruto vezava je $22 + 2 = 24$.

? Za list velja $V_c = 50$ in $V_o = 20\,\mathrm{\mu mol\,m^{-2}\,s^{-1}}$, dihanje $R_d$ zanemari. Kolikšna je neto vezava $\mathrm{CO_2}$ v $\mathrm{\mu mol\,m^{-2}\,s^{-1}}$?
= 40 | 0,1
~ 30 | Odštel si vse oksigenacije. En $\mathrm{CO_2}$ se sprosti na dve oksigenaciji.
~ 50 | To je samo karboksilacija, brez izgube s fotorespiracijo.
~ 60 | Fotorespiracija $\mathrm{CO_2}$ sprošča, zato izgubo odštejemo.
> $A = 50 - 0{,}5 \cdot 20 = 40$. Petina vezanega ogljika se izgubi.

:::simboli
A | neto fotosinteza | A = V_c - 0{,}5V_o - R_d | \mu mol\,m^{-2}\,s^{-1}
V_c | hitrost karboksilacije | | \mu mol\,m^{-2}\,s^{-1}
V_o | hitrost oksigenacije | | \mu mol\,m^{-2}\,s^{-1}
R_d | mitohondrijsko dihanje na svetlobi | | \mu mol\,m^{-2}\,s^{-1}
\varphi | razmerje oksigenacije in karboksilacije | \varphi = \frac{V_o}{V_c} | –
S | specifičnost rubiska | S = \frac{V_c\,[\mathrm{O_2}]}{V_o\,[\mathrm{CO_2}]} | –
V_{\mathrm{ATP}} | poraba ATP | V_{\mathrm{ATP}} = 3V_c + 3{,}5V_o | \mu mol\,m^{-2}\,s^{-1}
V_{\mathrm{NADPH}} | poraba NADPH | V_{\mathrm{NADPH}} = 2V_c + 2V_o | \mu mol\,m^{-2}\,s^{-1}
a | poraba ATP na obdržani $\mathrm{CO_2}$ | a = \frac{3 + 3{,}5\varphi}{1 - 0{,}5\varphi} | –
n | množina ali število delcev | | mol | v formuli za $\Delta G$ število elektronov
E_m | energija mola fotonov | E_m = \frac{N_A h c}{\lambda} | kJ/mol
N_A | Avogadrova konstanta | | mol^{-1}
h | Planckova konstanta | | J\,s
c | hitrost svetlobe | | m/s
\lambda | valovna dolžina | | nm
\eta | izkoristek | \eta = \frac{\Delta G}{n E_m} | –
\Delta G | sprememba proste entalpije | | kJ/mol
\Delta E | razlika redoks potencialov | | V
F | Faradayeva konstanta | | kC/mol
J | linearni tok elektronov | | \mu mol\,m^{-2}\,s^{-1}
\Gamma | kompenzacijska koncentracija $\mathrm{CO_2}$ brez dihanja | \Gamma^* = \frac{[\mathrm{O_2}]}{2S} | \mu mol/L
V_{\max} | največja hitrost karboksilacije | | \mu mol\,m^{-2}\,s^{-1}
K_c, K_o | konstanti rubiska za $\mathrm{CO_2}$ in $\mathrm{O_2}$ | | \mu mol/L
K' | navidezna konstanta ob prisotnem $\mathrm{O_2}$ | K' = K_c\left(1 + \frac{[\mathrm{O_2}]}{K_o}\right) | \mu mol/L
\mathrm{NADPH} | reducirani prenašalec elektronov | |
\mathrm{ATP} | adenozintrifosfat | |
:::

<<RACUN
kemija: 6 CO2 + 6 H2O -> C6H12O6 + 6 O2
vrednost: 24*3 | 72
vrednost: 12*3/14 | 2.6
vrednost: 6.022*10^23*6.626*10^(-34)*2.998*10^8/(680*10^(-9))/1000 | 176
vrednost: 2870/8448 | 0.34
vrednost: 250/(100*10) | 0.25
vrednost: 40-0.5*10-1 | 34
vrednost: 3*40+3.5*10 | 155
vrednost: 155/120 | 1.29
vrednost: 210/(70*7.5) | 0.40
vrednost: (3+3.5*0.25)/(1-0.5*0.25) | 4.4
vrednost: (3+3.5*0.4)/(1-0.5*0.4) | 5.5
resi: 3+3.5*x=5*(1-0.5*x) | x | 1/3
vrednost: 80/(2*1.25) | 32
vrednost: 32*0.875-2 | 26
vrednost: 250/(2*100) | 1.25
vrednost: 100*10/26.25*0.875 | 33.3
vrednost: 100*14/30.25*(1-0.5*250/1400) | 42.1
vrednost: 42.1/33.3 | 1.26
vrednost: 2*96.5*1.14 | 220.0
vrednost: 1.5+1+0.5+0.5 | 3.5
vrednost: 22+2 | 24
vrednost: 50-0.5*20 | 40
>>
