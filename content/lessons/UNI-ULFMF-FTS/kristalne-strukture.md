---
stanje: osnutek
avtor: AI
---

## Zakaj se tega učimo

Silicijevo rezino prekrijejo z masko, v njej pustijo primerno zasukana kvadratna okenca in jo potopijo v vročo raztopino $\mathrm{KOH}$. Pod vsakim okencem nastane jamica s štirimi ravnimi stenami. Naklon sten je pri vseh enak: $54{,}7^\circ$. Če isti kristal razrežejo pod drugim kotom, dobijo z enako raztopino in primerno obrnjeno masko žlebove z *navpičnimi* stenami.

Kemija raztopine tega kota ne pojasni. V kapljevini ni nobene posebne smeri. Kot je lahko skrit le v razporedu atomov.

Isti postopek uporabljajo pri sončnih celicah: drobne piramide na površini zmanjšajo odboj svetlobe. V Primeru 2 bomo kot izračunali le iz tega, da je mreža silicija kubična in da se najpočasneje raztapljajo ravnine, pravokotne na telesne diagonale kocke.

## Razlaga

### Mreža in baza

**Definicija.** Naj bodo $\vec a_1, \vec a_2, \vec a_3$ vektorji, ki ne ležijo v isti ravnini. **Kristalna (Bravaisova) mreža** je množica točk

$$\vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$$

kjer so $n_1, n_2, n_3$ cela števila. **Baza** je skupina atomov, ki jo enako postavimo k vsaki mrežni točki. Mreža in baza skupaj dasta **kristalno strukturo**.

Iz definicije sledi preprost preizkus: iz vsake mrežne točke je pogled na mrežo enak, tudi po *smeri*. Atomi v kristalu ga ne prestanejo vselej. V satju, kakršno tvorijo ogljikovi atomi v grafenu, so okolice vseh atomov enako oblikovane, a pri polovici zasukane:

:::risba skica
opis: Del satja iz šesterokotnikov. Modri atomi imajo sosede desno, levo zgoraj in levo spodaj, oranžni pa levo, desno zgoraj in desno spodaj. Označen je romb s stranicama od modrega do modrega atoma; v njem sta en modri in en oranžni atom.
območje: -0,4; -2 .. 6,4; 2
enota: 43
lik: 1,50; 0,87 -> 3,00; 0,00 -> 4,50; 0,87 -> 3,00; 1,73 | zelena ozadje
črta: 0,00; -1,73 -> 1,00; -1,73 | siva
črta: 0,00; 0,00 -> 1,00; 0,00 | siva
črta: 1,50; -0,87 -> 2,50; -0,87 | siva
črta: 1,50; -0,87 -> 1,00; 0,00 | siva
črta: 1,50; -0,87 -> 1,00; -1,73 | siva
črta: 3,00; -1,73 -> 4,00; -1,73 | siva
črta: 3,00; -1,73 -> 2,50; -0,87 | siva
črta: 0,00; 1,73 -> 1,00; 1,73 | siva
črta: 1,50; 0,87 -> 2,50; 0,87 | siva
črta: 1,50; 0,87 -> 1,00; 1,73 | siva
črta: 1,50; 0,87 -> 1,00; 0,00 | siva
črta: 3,00; 0,00 -> 4,00; 0,00 | siva
črta: 3,00; 0,00 -> 2,50; 0,87 | siva
črta: 3,00; 0,00 -> 2,50; -0,87 | siva
črta: 4,50; -0,87 -> 5,50; -0,87 | siva
črta: 4,50; -0,87 -> 4,00; 0,00 | siva
črta: 4,50; -0,87 -> 4,00; -1,73 | siva
črta: 6,00; -1,73 -> 5,50; -0,87 | siva
črta: 3,00; 1,73 -> 4,00; 1,73 | siva
črta: 3,00; 1,73 -> 2,50; 0,87 | siva
črta: 4,50; 0,87 -> 5,50; 0,87 | siva
črta: 4,50; 0,87 -> 4,00; 1,73 | siva
črta: 4,50; 0,87 -> 4,00; 0,00 | siva
črta: 6,00; 0,00 -> 5,50; 0,87 | siva
črta: 6,00; 0,00 -> 5,50; -0,87 | siva
črta: 6,00; 1,73 -> 5,50; 0,87 | siva
krog: 0,00; -1,73 | 0,16 | modra polno
krog: 0,00; 0,00 | 0,16 | modra polno
krog: 0,00; 1,73 | 0,16 | modra polno
krog: 1,50; -0,87 | 0,16 | modra polno
krog: 1,50; 0,87 | 0,16 | modra polno
krog: 3,00; -1,73 | 0,16 | modra polno
krog: 3,00; 0,00 | 0,16 | modra polno
krog: 3,00; 1,73 | 0,16 | modra polno
krog: 4,50; -0,87 | 0,16 | modra polno
krog: 4,50; 0,87 | 0,16 | modra polno
krog: 6,00; -1,73 | 0,16 | modra polno
krog: 6,00; 0,00 | 0,16 | modra polno
krog: 6,00; 1,73 | 0,16 | modra polno
krog: 1,00; -1,73 | 0,16 | oranžna polno
krog: 1,00; 0,00 | 0,16 | oranžna polno
krog: 1,00; 1,73 | 0,16 | oranžna polno
krog: 2,50; -0,87 | 0,16 | oranžna polno
krog: 2,50; 0,87 | 0,16 | oranžna polno
krog: 4,00; -1,73 | 0,16 | oranžna polno
krog: 4,00; 0,00 | 0,16 | oranžna polno
krog: 4,00; 1,73 | 0,16 | oranžna polno
krog: 5,50; -0,87 | 0,16 | oranžna polno
krog: 5,50; 0,87 | 0,16 | oranžna polno
črta: 1,50; 0,87 -> 3,00; 0,00 -> 4,50; 0,87 -> 3,00; 1,73 -> 1,50; 0,87 | zelena debelo
podnapis: Satje: mreža ima v bazi dva atoma (modrega in oranžnega)
:::

Mrežne točke so zato le modri atomi (ali le oranžni), baza pa ima dva atoma.

*Preizkus:* v $\mathrm{CsCl}$ je en ion v ogliščih kocke, drugi v središču. Je mreža telesno centrirana? Ne: iona sta različna. Mreža je preprosta kubična, baza je par ionov.

### Osnovna celica

**Definicija.** **Primitivna celica** je del prostora, ki s premiki za vse mrežne vektorje prostor zapolni brez prekrivanja in vrzeli. Vsebuje natanko eno mrežno točko. **Običajna** (konvencionalna) celica je večja, izberemo jo zato, ker pokaže simetrijo.

Primitivno celico lahko izberemo na mnogo načinov, vse pa imajo isto prostornino, saj na vsako mrežno točko pride enak delež prostora:

$$V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert$$

V ploskovno centrirani kubični mreži (fcc) z robom kocke $a$ izberemo vektorje od oglišča do središč treh ploskev, $\frac{a}{2}(0, 1, 1)$, $\frac{a}{2}(1, 0, 1)$ in $\frac{a}{2}(1, 1, 0)$. Mešani produkt da $V_0 = \frac{a^3}{4}$. Kocka ima torej štiri mrežne točke, kot da štetje oglišč in ploskev: $8 \cdot \frac{1}{8} + 6 \cdot \frac{1}{2} = 4$.

Posebna primitivna celica, ki simetrijo *ohrani*, je **Wigner-Seitzova**: vse točke, ki so izbrani mrežni točki bližje kot kateri koli drugi. Omejujejo jo ravnine, ki razpolavljajo zveznice s sosedami.

### Sedem sistemov in prepovedana petica

Mreže po simetriji razvrstimo v **sedem kristalnih sistemov**, z dodatnimi točkami v središču ali na ploskvah pa **štirinajst Bravaisovih mrež**:

| sistem | robovi | koti |
|---|---|---|
| kubični | $a = b = c$ | vsi $90^\circ$ |
| tetragonalni | $a = b \ne c$ | vsi $90^\circ$ |
| ortorombski | različni | vsi $90^\circ$ |
| heksagonalni | $a = b \ne c$ | $90^\circ, 90^\circ, 120^\circ$ |
| trigonalni | $a = b = c$ | enaki, ne $90^\circ$ |
| monoklinski | različni | dva $90^\circ$ |
| triklinski | različni | različni |

Znak $\ne$ tu pomeni, da simetrija enakosti ne zahteva. Trigonalni sistem je opisan z romboedrsko celico; trigonalni kristali imajo lahko tudi heksagonalno mrežo. Mrež je po vrstah tabele $3 + 2 + 4 + 1 + 1 + 2 + 1 = 14$.

**Izrek.** Če zasuk za kot $\frac{360^\circ}{n}$ tridimenzionalno mrežo preslika vase, je $n$ lahko le $1$, $2$, $3$, $4$ ali $6$.

**Dokaz.** Zasuk vsakega od $\vec a_1, \vec a_2, \vec a_3$ preslika v mrežni vektor, torej v celoštevilsko kombinacijo istih treh. Matrika zasuka v tej bazi ima zato cela števila in celo sled. Sled je v vsaki bazi enaka; v pravokotni z osjo $z$ vzdolž osi zasuka je $1 + 2\cos\varphi$. Zato je $2\cos\varphi$ celo število: $-2$, $-1$, $0$, $1$ ali $2$. Pripadajoči koti so $180^\circ$, $120^\circ$, $90^\circ$, $60^\circ$ in $360^\circ$. $\blacksquare$

*Preizkus:* petkratna os? $2\cos 72^\circ \approx 0{,}618$ ni celo število.

### Kako gosto so atomi zloženi

**Gostota zloga** $f$ je delež prostornine, ki ga zasedejo enake krogle, ko se najbližje dotikajo. Izpeljave za kovine poznaš iz lekcij o kristalni zgradbi: poiščeš smer dotika in izraziš polmer $r$ z $a$.

| zlog | atomov / sosedov | $f$ |
|---|---|---|
| sc | $1$ / $6$ | $0{,}52$ |
| bcc | $2$ / $8$ | $0{,}68$ |
| fcc | $4$ / $12$ | $0{,}74$ |
| diamant | $8$ / $4$ | $0{,}34$ |

Atome štejemo v kocki z robom $a$; sc je preprosta kubična, bcc telesno in fcc ploskovno centrirana struktura. Točne vrednosti so po vrsti $\frac{\pi}{6}$, $\frac{\pi\sqrt3}{8}$, $\frac{\pi}{3\sqrt2}$ in $\frac{\pi\sqrt3}{16}$.

Nova je **diamantna struktura**, v kateri kristalizirata silicij in germanij: mreža fcc z dvema atomoma v bazi, v $(0, 0, 0)$ in v $\frac{a}{4}(1, 1, 1)$. Najbližja soseda sta narazen $\frac{a\sqrt3}{4} = 2r$. Od tod $r = \frac{a\sqrt3}{8}$ in

$$f = \frac{8 \cdot \frac{4}{3}\pi r^3}{a^3} = \frac{\pi\sqrt3}{16}$$

Zlog je redek, ker število sosedov določajo štiri usmerjene vezi in ne težnja po gostem pakiranju. Če sta atoma v bazi različna, na primer $\mathrm{Ga}$ in $\mathrm{As}$, dobimo strukturo **sfalerita**.

Heksagonalni gosti zlog (hcp) ima enak $f$ kot fcc, a ni Bravaisova mreža: v bazi ima dva atoma. Za krogle v dotiku je $\frac{c}{a} = \sqrt{\frac{8}{3}} \approx 1{,}633$.

### Smeri in ravnine

**Definicija.** **Smer** $[uvw]$ je smer vektorja $u\vec a + v\vec b + w\vec c$ z najmanjšimi celimi števili. **Millerjevi indeksi** $(hkl)$ družine vzporednih ravnin so najmanjša cela števila v razmerju obratnih vrednosti odsekov, ki jih ravnina zunaj izhodišča odreže na oseh, merjenih v enotah $a$, $b$, $c$. Odseku v neskončnosti pripada $0$. Minus pišemo nad številko: $[1\bar10]$.

Vse po simetriji enakovredne smeri označimo z $\langle uvw\rangle$, ravnine z $\{hkl\}$.

:::risba skica
opis: Tri kocke z vrisanimi ravninami. V prvi je osenčena ploskev, obrnjena proti gledalcu, ravnina (100). V drugi gre ravnina (110) po diagonali skozi dva navpična robova, levo spredaj in desno zadaj. V tretji ravnina (111) seka tri oglišča, sosednja izhodišču, in je enakostranični trikotnik.
območje: -0,5; -0,75 .. 4,65; 1,15
enota: 58
lik: -0,40; -0,30 -> 0,60; -0,30 -> 0,60; 0,70 -> -0,40; 0,70 | modra polno
črta: 0,00; 0,00 -> 0,00; 1,00 | siva črtkano
črta: 0,00; 0,00 -> 1,00; 0,00 | siva črtkano
črta: 0,00; 0,00 -> -0,40; -0,30 | siva črtkano
črta: 0,00; 1,00 -> 1,00; 1,00 | siva
črta: 0,00; 1,00 -> -0,40; 0,70 | siva
črta: 1,00; 0,00 -> 1,00; 1,00 | siva
črta: 1,00; 0,00 -> 0,60; -0,30 | siva
črta: 1,00; 1,00 -> 0,60; 0,70 | siva
črta: -0,40; -0,30 -> -0,40; 0,70 | siva
črta: -0,40; -0,30 -> 0,60; -0,30 | siva
črta: -0,40; 0,70 -> 0,60; 0,70 | siva
črta: 0,60; -0,30 -> 0,60; 0,70 | siva
napis: 0,30; -0,55 | (100) | sredina
lik: 1,35; -0,30 -> 2,75; 0,00 -> 2,75; 1,00 -> 1,35; 0,70 | modra polno
črta: 1,75; 0,00 -> 1,75; 1,00 | siva črtkano
črta: 1,75; 0,00 -> 2,75; 0,00 | siva črtkano
črta: 1,75; 0,00 -> 1,35; -0,30 | siva črtkano
črta: 1,75; 1,00 -> 2,75; 1,00 | siva
črta: 1,75; 1,00 -> 1,35; 0,70 | siva
črta: 2,75; 0,00 -> 2,75; 1,00 | siva
črta: 2,75; 0,00 -> 2,35; -0,30 | siva
črta: 2,75; 1,00 -> 2,35; 0,70 | siva
črta: 1,35; -0,30 -> 1,35; 0,70 | siva
črta: 1,35; -0,30 -> 2,35; -0,30 | siva
črta: 1,35; 0,70 -> 2,35; 0,70 | siva
črta: 2,35; -0,30 -> 2,35; 0,70 | siva
napis: 2,05; -0,55 | (110) | sredina
lik: 3,10; -0,30 -> 4,50; 0,00 -> 3,50; 1,00 | modra polno
črta: 3,50; 0,00 -> 3,50; 1,00 | siva črtkano
črta: 3,50; 0,00 -> 4,50; 0,00 | siva črtkano
črta: 3,50; 0,00 -> 3,10; -0,30 | siva črtkano
črta: 3,50; 1,00 -> 4,50; 1,00 | siva
črta: 3,50; 1,00 -> 3,10; 0,70 | siva
črta: 4,50; 0,00 -> 4,50; 1,00 | siva
črta: 4,50; 0,00 -> 4,10; -0,30 | siva
črta: 4,50; 1,00 -> 4,10; 0,70 | siva
črta: 3,10; -0,30 -> 3,10; 0,70 | siva
črta: 3,10; -0,30 -> 4,10; -0,30 | siva
črta: 3,10; 0,70 -> 4,10; 0,70 | siva
črta: 4,10; -0,30 -> 4,10; 0,70 | siva
napis: 3,80; -0,55 | (111) | sredina
podnapis: Izhodišče je zadaj spodaj levo, os x proti gledalcu, y desno, z navzgor
:::

*Preizkus:* ravnina seka osi pri $a$, $2a$ in je vzporedna s tretjo. Obratne vrednosti so $1$, $\frac{1}{2}$, $0$, indeksi $(210)$.

**Izrek.** V *kubičnem* kristalu je smer $[hkl]$ pravokotna na ravnine $(hkl)$. Razmik med sosednjima ravninama družine, narisane skozi oglišča kock, je

$$d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$$

**Dokaz.** Ravnina z odseki $\frac{a}{h}$, $\frac{a}{k}$, $\frac{a}{l}$ ima enačbo $hx + ky + lz = a$. V pravokotnih koordinatah je njena normala $(h, k, l)$, to je smer $[hkl]$. V ogliščih kock je $hx + ky + lz$ celoštevilski večkratnik $a$, zato gre sosednja ravnina družine skozi izhodišče. Razdalja od njega je $\frac{a}{\sqrt{h^2 + k^2 + l^2}}$. $\blacksquare$

Kot med ravninama je zato kot med normalama:

$$\cos\alpha = \frac{h_1h_2 + k_1k_2 + l_1l_2}{\sqrt{h_1^2 + k_1^2 + l_1^2}\,\sqrt{h_2^2 + k_2^2 + l_2^2}}$$

V centriranih mrežah so lahko med temi ravninami še druge, enako zasedene z atomi; v fcc so plasti $(100)$ razmaknjene $\frac{a}{2}$. V drugih sistemih izrek o pravokotnosti v splošnem ne velja. V heksagonalnem pogosto pišemo štiri indekse $(hkil)$ z $i = -(h + k)$, da se enakovredne ravnine tudi po številkah prepoznajo.

### Zasuči ravnino

Izberi, kje ravnina seka osi kocke, in napovej njene indekse. Začni s tremi končnimi odseki, nato enega prestavi v neskončnost in nazadnje enega na negativno stran osi. Po vsaki napovedi primerjaj odseke, njihove obratne vrednosti in indekse.

:::skica ravnine-in-odseki/odseki
opis: Interaktivna skica. Kocka z osmi x, y in z; učenec premika odseke ravnine na oseh in napove Millerjeve indekse. Pri odsekih 1, ena polovica in 1 so indeksi 1, 2, 1. Pri odsekih 1, neskončno in ena polovica so 1, 0, 2. Pri odsekih 1, minus 1 in 2 so 2, minus 2, 1, razmik med sosednjima ravninama družine je tretjina roba. V kocki se pokažejo še vzporedne ravnine z istimi indeksi in smer, pravokotna nanje.
:::

Koti med ravninami odločajo o obliki vdolbin v siliciju. Raztopina $\mathrm{KOH}$ ravnine $\{111\}$ raztaplja mnogo počasneje od drugih, zato ostanejo kot stene. Najprej poišči kot med $\{111\}$ in površino, šele nato napovej globino. Odprtina v maski je široka $160\,\mathrm{\mu m}$, račun za drugo širino je v Primeru 2.

:::skica ravnine-in-odseki/jedkanje
opis: Interaktivna skica. Prerez silicijeve rezine z odprtino v maski, široko 160 mikrometrov. Na rezini s površino (100) so stene nagnjene za 54,7 stopinje in se srečajo 113 mikrometrov globoko; tam se jedkanje skoraj ustavi. Na rezini (110) sta steni primerno obrnjenega žleba navpični, dno gre naprej do 150 mikrometrov. Učenec globino najprej napove.
:::

:::premisli
Atomi v ravnini $(111)$ mreže fcc so gosteje posejani kot v ravnini $(100)$. Kaj lahko brez računa poveš o razmikih med plastmi in zakaj?
---
Prostorska gostota atomov je ena sama. Enaka je ploskovni gostoti, deljeni z razmikom med plastmi, ne glede na izbrano družino. Gosteje zasedene plasti morajo zato biti bolj narazen. V fcc je med plastmi $(111)$ razmik $\frac{a}{\sqrt3} \approx 0{,}58a$, med plastmi $(100)$ pa $0{,}50a$.
:::

### Od kristala do pločevine: teksture

Kos kovine je navadno **polikristal**, sestavljen iz mnogo zrn. Če so zrna obrnjena naključno, so lastnosti v povprečju v vseh smereh enake. Če so njihove smeri razporejene neenakomerno, ima snov **teksturo**. Za valjano pločevino uporabljamo zapis $\{hkl\}\langle uvw\rangle$, ki pomeni: ravnine $\{hkl\}$ so vzporedne s pločevino, smeri $\langle uvw\rangle$ kažejo v smeri valjanja.

Koliko je to pomembno, pokaže železo. Njegovi kristali se najlaže namagnetijo vzdolž robov kocke, v smereh $\langle100\rangle$. Monokristal, magneten vzdolž takega roba, se nasiti že v polju pod $100\,\mathrm{A/m}$. Za polikristal z zrni v vseh smereh je potrebnih približno $2 \cdot 10^5\,\mathrm{A/m}$, saj je treba magnetizacijo v zrnih zasukati stran od lahkih smeri. V jedru transformatorja je magnetno polje vzdolž pločevine. Ugodna je zato tekstura, pri kateri rob kocke kaže v tej smeri.

### Ionski kristal: energija iz geometrije

V $\mathrm{NaCl}$ sta mreža fcc in baza iz iona $\mathrm{Na^+}$ v $(0, 0, 0)$ ter $\mathrm{Cl^-}$ v $\frac{a}{2}(1, 0, 0)$. Najmanjša razdalja med ionoma je $r_0 = \frac{a}{2}$. En ion ima $6$ nasprotnih sosedov pri $r_0$, $12$ enakih pri $r_0\sqrt2$, $8$ nasprotnih pri $r_0\sqrt3$ in tako dalje. Električna energija na ionski par je

$$E_{\mathrm{el}} = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r}$$

$$\alpha = 6 - \frac{12}{\sqrt2} + \frac{8}{\sqrt3} - \frac{6}{2} + \dots$$

**Definicija.** Število $\alpha$ je **Madelungova konstanta**. Odvisna je le od *geometrije* strukture:

| struktura | sosedov | $\alpha$ |
|---|---|---|
| $\mathrm{CsCl}$ | $8$ | $1{,}763$ |
| $\mathrm{NaCl}$ | $6$ | $1{,}748$ |
| sfalerit | $4$ | $1{,}638$ |

Ker je $\alpha > 1$, je par v kristalu vezan močneje kot osamljen par pri enaki razdalji. Vrste ne smemo seštevati po naraščajoči razdalji: delne vsote $6$; $-2{,}49$; $2{,}13$; $-0{,}87$ se ne umirijo (glej »Bolj natančno«).

Iona se ne približata poljubno, ker se elektronski oblaki odbijajo. **Bornov model** odboj opiše s členom $\frac{B}{r^n}$:

$$E(r) = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r} + \frac{B}{r^n}$$

V ravnovesju je $E'(r_0) = 0$, torej $B = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{r_0^{n-1}}{n}$. Vstavimo:

$$E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right)$$

:::risba graf
opis: Energija na ionski par v natrijevem kloridu v odvisnosti od najmanjše razdalje med ionoma. Pri majhnih razdaljah strmo pada, minimum minus 7,8 elektronvolta ima pri 0,282 nanometra, nato počasi raste proti nič. Črtkana krivulja je sama električna energija, ki pri isti razdalji doseže minus 8,9 elektronvolta.
x: 0,2 .. 0,8 | 0,1 | r (nm)
y: -11 .. 3 | 2 | energija (eV)
f: -2,5165/x+0,0000606/x^7,78 | modra debelo | 0,207 .. 0,8
f: -2,5165/x | siva črtkano | 0,23 .. 0,8
točka: 0,282; -7,78 | (0,282; −7,78) | desno pod
podnapis: Polna črta: privlak in odboj, črtkana: le privlak
:::

Odboj torej pobere le približno osmino električne energije, čeprav prav on določi razdaljo.

:::premisli
Struktura $\mathrm{CsCl}$ ima večjo Madelungovo konstanto kot struktura $\mathrm{NaCl}$. Zakaj kuhinjska sol kljub temu ne kristalizira v njej?
---
Primerjati smemo energiji pri *njunih* ravnovesnih razdaljah. V strukturi $\mathrm{CsCl}$ se ion odriva z osmimi sosedi namesto s šestimi, zato je ravnovesna razdalja večja. Če je odboj sorazmeren s številom sosedov in $n = 8$, je $\lvert E_0\rvert$ sorazmerna z $\alpha^{8/7}/z^{1/7}$, kjer je $z$ število sosedov. Za strukturo $\mathrm{NaCl}$ je približno $3\,\%$ večja. Razlika je majhna, zato izpuščeni prispevki pri drugih soleh lahko odločijo drugače.
:::

## Rešeni primeri

V primerih so $N_A = 6{,}02214 \cdot 10^{23}\,\mathrm{mol^{-1}}$ in $\frac{e_0^2}{4\pi\varepsilon_0} = 1{,}43996\,\mathrm{eV\,nm} = 2{,}30708 \cdot 10^{-28}\,\mathrm{J\,m}$.

### Primer 1 (lažji): silicij v številkah

Rob običajne celice silicija je $543{,}102\,\mathrm{pm}$, molska masa $28{,}085\,\mathrm{g/mol}$. Izračunaj število atomov v kubičnem metru, gostoto in razdaljo med najbližjima atomoma.

**Podatki:** $a = 5{,}43102 \cdot 10^{-10}\,\mathrm m$, $M = 0{,}028085\,\mathrm{kg/mol}$, diamantna struktura
**Iščemo:** $n_a$, $\varrho$, $d$

:::formula
$n_a = \dfrac{8}{a^3}$, $\quad \varrho = \dfrac{n_aM}{N_A}$, $\quad d = \dfrac{a\sqrt3}{4}$
:::

**Rešitev:**

1. V kocki so $4$ mrežne točke, vsaka ima $2$ atoma, skupaj $8$.
2. $n_a = \dfrac{8}{(5{,}43102 \cdot 10^{-10})^3} \approx 4{,}994 \cdot 10^{28}$ (v $\mathrm{m^{-3}}$).
3. $\varrho = \dfrac{4{,}994 \cdot 10^{28} \cdot 0{,}028085}{6{,}02214 \cdot 10^{23}} \approx 2329$ (v $\mathrm{kg/m^3}$).
4. $d = \dfrac{543{,}102 \cdot \sqrt3}{4} \approx 235{,}2$ (v $\mathrm{pm}$).
5. Odgovor: $5{,}0 \cdot 10^{28}$ atomov na kubični meter, gostota $2{,}33\,\mathrm{g/cm^3}$, enako kot v tabelah, in razdalja $235\,\mathrm{pm}$.

### Primer 2: skrivnost kota $54{,}7^\circ$

Raztopina $\mathrm{KOH}$ silicij pri ravninah $\{100\}$ razjeda do $400$-krat hitreje kot pri $\{111\}$. (a) Kolikšen je naklon sten jamice na rezini s površino $(100)$? (b) Kako globoka je jamica, ko se stene pod kvadratnim okencem s stranico $100\,\mathrm{\mu m}$ (izmišljen podatek) srečajo? Stranice okenca so vzporedne s smermi $\langle110\rangle$, v katerih ravnine $\{111\}$ sekajo površino. (c) Zakaj so na rezini $(110)$ mogoče navpične stene?

**Podatki:** površina $(100)$ oziroma $(110)$, stene $\{111\}$, $w = 100\,\mathrm{\mu m}$
**Iščemo:** kot $\alpha$, globina $t$

:::formula
$\cos\alpha = \dfrac{h_1h_2 + k_1k_2 + l_1l_2}{\sqrt{h_1^2 + k_1^2 + l_1^2}\,\sqrt{h_2^2 + k_2^2 + l_2^2}}$
:::

**Rešitev:**

1. V vdolbini hitre ravnine izginejo, ostanejo najpočasnejše. Stene so $\{111\}$.
2. (a) $\cos\alpha = \dfrac{1 \cdot 1 + 0 \cdot 1 + 0 \cdot 1}{1 \cdot \sqrt3} = \dfrac{1}{\sqrt3}$, zato $\alpha \approx 54{,}7^\circ$. Ravnine $(111)$, $(1\bar11)$, $(11\bar1)$ in $(1\bar1\bar1)$ dajo isti kot: od tod štiri enake stene.
3. (b) Nasprotni steni se srečata pod sredino okenca, $\tan\alpha = \sqrt2$:
   $$t = \frac{w}{2}\tan\alpha = \frac{100\,\mathrm{\mu m}}{2} \cdot \sqrt2 \approx 70{,}7\,\mathrm{\mu m}$$
4. (c) Za $(110)$ in $(1\bar11)$ je števec $1 \cdot 1 + 1 \cdot (-1) + 0 \cdot 1 = 0$, kot je $90^\circ$.
5. Odgovor: $54{,}7^\circ$, globina $71\,\mathrm{\mu m}$; pri rezini $(110)$ sta dve družini $\{111\}$ pravokotni na površino. Mrežni parameter se je pokrajšal: kot je lastnost kubične simetrije, ne silicija.

### Primer 3 (izpitna raven): vezava natrijevega klorida

$\mathrm{NaCl}$ ima $r_0 = 0{,}2820\,\mathrm{nm}$ in stisljivostni modul $K = 24{,}0\,\mathrm{GPa}$. (a) Izrazi $K$ z Bornovim modelom. (b) Določi eksponent $n$. (c) Izračunaj energijo na par in na mol. (d) Primerjaj z izmerjeno.

**Podatki:** $r_0 = 2{,}820 \cdot 10^{-10}\,\mathrm m$, $K = 2{,}40 \cdot 10^{10}\,\mathrm{Pa}$, $\alpha = 1{,}7476$
**Iščemo:** $n$, $E_0$

:::formula
$K = V\,\dfrac{\mathrm d^2E}{\mathrm dV^2}$, $\quad E_0 = -\alpha\,\dfrac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \dfrac{1}{n}\right)$
:::

**Rešitev:**

1. (a) V kocki s prostornino $8r^3$ so štirje pari, na par pride $V = 2r^3$ in $\frac{\mathrm dV}{\mathrm dr} = 6r^2$. V ravnovesju je $E'(r_0) = 0$, zato $\frac{\mathrm d^2E}{\mathrm dV^2} = \frac{E''(r_0)}{(6r_0^2)^2}$.
2. Dvakratni odvod da $E''(r_0) = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{n - 1}{r_0^3}$, zato
   $$K = \frac{\alpha e_0^2}{4\pi\varepsilon_0}\cdot\frac{n - 1}{18\,r_0^4}$$
3. (b) $18Kr_0^4 \approx 2{,}732 \cdot 10^{-27}\,\mathrm{J\,m}$ in $\frac{\alpha e_0^2}{4\pi\varepsilon_0} \approx 4{,}032 \cdot 10^{-28}\,\mathrm{J\,m}$, zato je $n - 1 = \dfrac{2{,}732 \cdot 10^{-27}}{4{,}032 \cdot 10^{-28}} \approx 6{,}78$ in $n \approx 7{,}78$.
4. (c) Privlak: $\dfrac{1{,}7476 \cdot 1{,}43996}{0{,}2820} \approx 8{,}924$ (v $\mathrm{eV}$).
   $$E_0 = -8{,}924 \cdot \left(1 - \frac{1}{7{,}78}\right) \approx -7{,}78\,\mathrm{eV}$$
5. Na mol je to $7{,}78 \cdot 96{,}485 \approx 751$ (v $\mathrm{kJ/mol}$).
6. (d) Neposredno je ne merimo, dobimo jo iz krožnega procesa. Kristal razstavimo na elementa ($411{,}1$), natrij uparimo ($107{,}5$) in ioniziramo ($495{,}8$), iz molekul klora naredimo atome ($121{,}3$) in jim dodamo elektron ($-348{,}6$). Podatki so v $\mathrm{kJ/mol}$ pri $298\,\mathrm K$ (NIST):
   $$411{,}1 + 107{,}5 + 495{,}8 + 121{,}3 - 348{,}6 \approx 787$$
7. To je *entalpija*. Vsebuje delo, ki ga pri stalnem tlaku opravita dva mola nastalega plina ionov, približno $5\,\mathrm{kJ/mol}$. *Energija* je zato približno $782\,\mathrm{kJ/mol}$, naš model je $4\,\%$ nižji. Med drugim je izpustil van der Waalsov privlak, ki vezavo poveča, in ničelno nihanje, ki jo zmanjša. V učbenikih najdeš tudi $764$ ali $769\,\mathrm{kJ/mol}$. Tolikšne razlike prehod med energijo in entalpijo ne pojasni, zato preveri, iz katerih podatkov je vrednost izračunana.
8. Odgovor: $n \approx 7{,}8$, vezavna energija $7{,}8\,\mathrm{eV}$ na par ali $751\,\mathrm{kJ/mol}$.

### Primer 4 – zdaj ti: pločevina za transformator

Železova pločevina ima teksturo z ravninami $(110)$ vzporedno s pločevino in smerjo $[001]$ vzdolž valjanja. Gostota anizotropijske energije je $w_a = K_1(\alpha_1^2\alpha_2^2 + \alpha_2^2\alpha_3^2 + \alpha_3^2\alpha_1^2)$ z $K_1 = 4{,}8 \cdot 10^4\,\mathrm{J/m^3}$; $\alpha_i$ so kosinusi kotov med magnetizacijo in robovi kocke. Primerjaj magnetizacijo v smereh $[001]$, $[1\bar10]$ in $[1\bar11]$.

**Podatki:** smeri, $K_1 = 4{,}8 \cdot 10^4\,\mathrm{J/m^3}$
**Iščemo:** kot proti smeri valjanja in $w_a$

:::formula
$\alpha_1 = \dfrac{u}{\sqrt{u^2 + v^2 + w^2}}$ in podobno za $\alpha_2$, $\alpha_3$
:::

**Rešitev:**

1. Vse tri smeri ležijo v pločevini, saj je skalarni produkt z normalo $[110]$ nič: $0$; $1 - 1$; $1 - 1$.
2. Kot med $[1\bar11]$ in $[001]$: $\cos\alpha = \dfrac{1}{\sqrt3}$, torej $54{,}7^\circ$. Smer $[1\bar10]$ je na $[001]$ pravokotna.
3. Naprej sam: za vsako smer zapiši tri kosinuse in izračunaj $w_a$.

:::premisli
Anizotropijska energija železa je $K_1(\alpha_1^2\alpha_2^2 + \alpha_2^2\alpha_3^2 + \alpha_3^2\alpha_1^2)$, $K_1 = 4{,}8 \cdot 10^4\,\mathrm{J/m^3}$. Kolikšna je pri magnetizaciji v smereh $[001]$, $[1\bar10]$ in $[1\bar11]$? V kateri smeri naj teče magnetni pretok?
---
$[001]$: kosinusi $0, 0, 1$, energija $0$. $[1\bar10]$: $\frac{1}{\sqrt2}, -\frac{1}{\sqrt2}, 0$, energija $\frac{K_1}{4} = 1{,}2 \cdot 10^4\,\mathrm{J/m^3}$. $[1\bar11]$: vsi po velikosti $\frac{1}{\sqrt3}$, energija $3 \cdot \frac{K_1}{9} = 1{,}6 \cdot 10^4\,\mathrm{J/m^3}$. Pretok naj teče vzdolž valjanja, to je $[001]$. Najbolj neugodna smer ni pravokotna, temveč pod kotom $54{,}7^\circ$.
:::

## Pogoste napake

- **»Vsak atom je mrežna točka.«** Mrežna točka zastopa celo bazo. V diamantni strukturi sta na eno točko dva atoma, v hcp prav tako.
- **Indeksi kar iz odsekov.** Ravnina z odsekoma $a$ in $2a$ ni $(120)$. Najprej vzemi obratne vrednosti: $(210)$.
- **$[hkl] \perp (hkl)$ povsod.** Velja v kubičnem sistemu. V tetragonalnem $[101]$ v splošnem ni pravokotna na $(101)$, ker sta $a$ in $c$ različna.
- **$d_{hkl}$ kot razmik med plastmi atomov.** V centriranih mrežah in pri večji bazi so lahko plasti gostejše.
- **Madelungova konstanta le s sosedi.** Prvi sosedi dajo $6$, prava vrednost je $1{,}748$. Električna sila je dolgega dosega, zato štejejo tudi oddaljeni ioni.

## Povzetek

- **Struktura = mreža + baza.** Pogled iz vsake mrežne točke je enak, tudi po smeri.
- **Primitivna celica** vsebuje eno mrežno točko:

$$V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert$$

- **Simetrija:** sedem sistemov, štirinajst mrež; mogoče so osi reda $1$, $2$, $3$, $4$ in $6$.
- **Gostota zloga:** fcc in hcp $0{,}74$, bcc $0{,}68$, diamant $0{,}34$.
- **Millerjevi indeksi** so obratne vrednosti odsekov. V kubičnem kristalu je $[hkl]$ normala na $(hkl)$ in

$$d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}}$$

- **Tekstura** $\{hkl\}\langle uvw\rangle$ opiše prednostno usmerjenost zrn.
- **Ionski kristal:** geometrijo zajame $\alpha$, odboj eksponent $n$:

$$E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right)$$

## Za izpit

Znati moraš povedati:

- definicije mreže, baze, primitivne in Wigner-Seitzove celice, s primerom, ko atomi niso mreža;
- dokaz, da petkratne osi ni;
- gostoto zloga za kubične strukture in diamant;
- definicijo Millerjevih indeksov, izpeljavo $d_{hkl}$ in kota med ravninama;
- kaj pomeni tekstura $\{hkl\}\langle uvw\rangle$;
- pomen Madelungove konstante in izpeljavo $E_0$ v Bornovem modelu.

### Naloga 1

Baker ima mrežo fcc z $a = 361{,}5\,\mathrm{pm}$ in en atom v bazi. (a) Zapiši primitivne vektorje, njihovo dolžino, medsebojni kot in prostornino celice. (b) Izračunaj ploskovno gostoto atomov v ravninah $(100)$, $(110)$ in $(111)$. (c) Določi razmike med sosednjimi plastmi atomov v vseh treh družinah.

**Rešitev:**

1. (a) $\vec a_1 = \frac{a}{2}(0, 1, 1)$, $\vec a_2 = \frac{a}{2}(1, 0, 1)$, $\vec a_3 = \frac{a}{2}(1, 1, 0)$. Dolžina je $\dfrac{361{,}5}{\sqrt2} \approx 255{,}6$ (v $\mathrm{pm}$), kosinus kota $\frac{a^2/4}{a^2/2} = \frac{1}{2}$, kot $60^\circ$. $V_0 = \dfrac{0{,}3615^3}{4} \approx 0{,}011810$ (v $\mathrm{nm^3}$).
2. (b) $(100)$: kvadrat $a^2$ ima $4 \cdot \frac{1}{4} + 1 = 2$ atoma, $\sigma = \dfrac{2}{0{,}3615^2} \approx 15{,}30$ (v $\mathrm{nm^{-2}}$).
3. $(110)$: pravokotnik $a \times a\sqrt2$ ima $4 \cdot \frac{1}{4} + 2 \cdot \frac{1}{2} = 2$ atoma, $\sigma = \dfrac{2}{\sqrt2 \cdot 0{,}3615^2} \approx 10{,}82$ (v $\mathrm{nm^{-2}}$).
4. $(111)$: enakostranični trikotnik s stranico $a\sqrt2$ in ploščino $\frac{\sqrt3}{2}a^2$ ima $3 \cdot \frac{1}{6} + 3 \cdot \frac{1}{2} = 2$ atoma, $\sigma = \dfrac{4}{\sqrt3 \cdot 0{,}3615^2} \approx 17{,}67$ (v $\mathrm{nm^{-2}}$).
5. (c) Prostorska gostota je $\frac{1}{V_0} \approx 84{,}67\,\mathrm{nm^{-3}}$ in enaka $\frac{\sigma}{d}$. Zato je $d_{100} = \dfrac{15{,}30}{84{,}67} \approx 0{,}181$, $d_{110} = \dfrac{10{,}82}{84{,}67} \approx 0{,}128$ in $d_{111} = \dfrac{17{,}67}{84{,}67} \approx 0{,}209$ (v $\mathrm{nm}$).
6. Odgovor: najgosteje so zasedene plasti $(111)$ in so tudi najbolj narazen. Formula $\frac{a}{\sqrt{h^2 + k^2 + l^2}}$ se ujema le pri $(111)$; pri $(100)$ in $(110)$ je med ravninami skozi oglišča še ena plast, zato je razmik pol manjši.

### Naloga 2

Enorazsežen ionski kristal je veriga izmeničnih ionov z naboji $\pm e_0$ in razmikom $r$. (a) Izračunaj Madelungovo konstanto. (b) Za $n = 8$ in $r_0 = 0{,}280\,\mathrm{nm}$ (izmišljena podatka) izračunaj energijo na par. (c) Kako se spremenita $r_0$ in $E_0$, če naboja podvojimo, odbojni člen pa ostane enak?

**Rešitev:**

1. (a) Ion ima na vsaki razdalji $jr$ dva soseda, naboj se izmenjuje: $\alpha = 2\left(1 - \frac{1}{2} + \frac{1}{3} - \dots\right) = 2\ln 2 \approx 1{,}3863$.
2. (b) $E_0 = -\dfrac{1{,}3863 \cdot 1{,}43996}{0{,}280} \cdot \dfrac{7}{8} \approx -6{,}24$ (v $\mathrm{eV}$).
3. (c) Naj bo $C$ faktor pri $-\frac{1}{r}$. Iz $E' = 0$ sledi $r_0^{n-1} = \frac{nB}{C}$. Pri dvojnih nabojih je $C$ štirikrat večji, zato se $r_0$ pomnoži s $4^{-1/7} \approx 0{,}820$ in postane $0{,}230\,\mathrm{nm}$.
4. Energija $\frac{C}{r_0}\left(1 - \frac{1}{n}\right)$ se pomnoži s $4 \cdot 4^{1/7} = 4^{8/7} \approx 4{,}88$ in postane približno $-30{,}4\,\mathrm{eV}$.
5. Odgovor: $\alpha = 2\ln 2$, $E_0 = -6{,}24\,\mathrm{eV}$; pri dvojnih nabojih je razdalja za $18\,\%$ manjša, vezava skoraj petkrat močnejša.

### Naloga 3

a) Definiraj Bravaisovo mrežo in primitivno celico. b) Dokaži, da mreža ne more imeti petkratne osi. c) Utemelji, ali drži: »Heksagonalni gosti zlog in ploskovno centrirana struktura sta obe Bravaisovi mreži, saj imata enako gostoto zloga in enako število sosedov.«

**Rešitev:**

1. a) Mreža je množica vseh $n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3$ s celimi $n_i$ in nekomplanarnimi vektorji. Primitivna celica s premiki za mrežne vektorje prostor zapolni brez prekrivanja; vsebuje eno točko.
2. b) V bazi mrežnih vektorjev ima matrika zasuka, ki mrežo preslika vase, cela števila, zato je njena sled cela. Sled je neodvisna od baze in enaka $1 + 2\cos\varphi$. Za $\varphi = 72^\circ$ je $2\cos\varphi \approx 0{,}618$. Protislovje.
3. c) Ne drži. Gostota in število sosedov o tem ne odločata. V hcp vektor od atoma v plasti A do soseda v plasti B ni mrežni: če ga dodamo še enkrat, pridemo v naslednjo plast A na mesto, kjer atoma ni. Zaporedje je ABAB, vektor pa bi zahteval ABC. Hcp je heksagonalna mreža z dvema atomoma v bazi, fcc z zaporedjem ABCABC pa res je Bravaisova mreža.

## Drugače: Na sliki

Prerez jamice v siliciju s površino $(100)$, pravokotno na rob okenca. Odprtina je široka $2$ enoti, jamica je globoka $\sqrt2$ enote:

:::risba skica
opis: Prerez silicijeve rezine. Na vrhu sta levo in desno maska, med njima okence široko 2 enoti. Pod njim je jamica v obliki črke V s stenama, nagnjenima za 54,7 stopinje proti površini; steni sta ravnini (111), dno je 1,41 enote pod površino.
območje: -2,3; -2,2 .. 2,3; 0,7
enota: 66
lik: -2,2; 0 -> -1; 0 -> 0; -1,414 -> 1; 0 -> 2,2; 0 -> 2,2; -2,1 -> -2,2; -2,1 | modra ozadje
pravokotnik: -2,2; 0 .. -1; 0,14 | siva polno
pravokotnik: 1; 0 .. 2,2; 0,14 | siva polno
črta: -1; 0 -> 0; -1,414 -> 1; 0 | oranžna debelo
črta: -1; 0 -> 1; 0 | siva črtkano
črta: 0; 0 -> 0; -1,414 | siva črtkano
napis: -0,5; -0,2 | 54,7° | sredina
napis: 0,06; -0,5 | √2 | desno
napis: 1; -1 | (111) | sredina
napis: 0; 0,4 | 2 | sredina
podnapis: Jamica na rezini (100): počasne ravnine ostanejo
:::

Predstavljaj si oktaeder iz osmih ravnin $\{111\}$, ki stoji na oglišču. Jamica je odtis njegove spodnje polovice. Višina te polovice v primerjavi s polovico stranice kvadrata je $\sqrt2 : 1$, naklon torej $\arctan\sqrt2$. Oktaeder na rezini $(110)$ leži na robu; štiri njegove ploskve so tedaj navpične.

## Drugače: Bolj natančno

**Kako sešteti vrsto za $\alpha$.** Vsota po kroglah se ne umiri, ker imajo krogle neuravnotežen naboj. Seštevajmo po kockah okrog izbranega iona, ione na ploskvi štejemo s polovico, na robu s četrtino, v oglišču z osmino. Vsaka kocka je tedaj električno nevtralna. Prva da

$$\alpha_1 = \frac{6}{2} - \frac{12}{4\sqrt2} + \frac{8}{8\sqrt3} \approx 1{,}456$$

Druga že $1{,}752$, tretja $1{,}747$.

**Zakaj ravno štirinajst mrež.** V sistem lahko dodamo točke v središče celice ali na ploskve, če s tem simetrije ne pokvarimo. Včasih ne dobimo nič novega. Tetragonalna celica s točkama na *vseh* ploskvah je enaka telesno centrirani tetragonalni z manjšo osnovnico, zasukano za $45^\circ$. V kubičnem sistemu taka zamenjava kocke ne da, zato sta fcc in bcc različni mreži.

**Kaj ostane za naprej.** Ravnine $(hkl)$ določajo, pod katerimi koti kristal uklanja rentgenske žarke. O tem govori lekcija o rentgenski difrakciji.

## Drugače: Uporaba v stroki

**Sončne celice.** Po jedkanju v vročem $\mathrm{KOH}$ polirano silicijevo rezino pokrijejo piramide z osnovnico okrog mikrometra in odboj pade približno na tretjino prejšnjega. Žarek, ki se odbije od ene stene, zadene še sosednjo.

**Mikromehanika.** Ravnine $\{111\}$ delujejo kot vgrajeno merilo: naklon sten določi kristal, končno globino jamice pa širina okenca. Ko se stene srečajo, trajanje jedkanja skoraj ni več pomembno, zato so žlebovi natančni. Na rezinah $(110)$ naredijo utore z navpičnimi stenami.

## Preveri se

? Slika kaže presek kubičnega kristala z ravnino $xy$. Odebeljena črta je sled ravnine, vzporedne z osjo $z$. Kakšni so njeni Millerjevi indeksi?
:::risba skica
opis: Koordinatni osi x in y z mrežo, katere korak je a. Odebeljena ravna črta seka os x pri polovici a in os y pri a.
območje: -0,5; -0,5 .. 2,4; 2,3
enota: 80
mreža: da
puščica: 0; 0 -> 2,2; 0 | | desno | siva
puščica: 0; 0 -> 0; 2,1 | | desno | siva
črta: 0,5; 0 -> 0; 1 | modra debelo
točka: 0,5; 0 | a/2 | pod
točka: 0; 1 | a | levo
napis: 2,2; -0,25 | x | sredina
napis: -0,25; 2,1 | y | sredina
:::
- $(120)$
~ Uporabil si odseka ½ in 1, pomnožena z 2. Vzeti je treba obratne vrednosti.
+ $(210)$
- $(211)$
~ Ravnina je vzporedna z osjo z, odsek je v neskončnosti in tretji indeks 0.
- $(110)$
~ Tako bi bilo pri enakih odsekih na obeh oseh.
> Odseka sta $\frac{1}{2}$ in $1$, obratni vrednosti $2$ in $1$, tretji indeks je $0$.

? Približno koliko atomov je v silicijevi kocki z robom $5{,}0\,\mathrm{nm}$? Rob celice je $0{,}543\,\mathrm{nm}$.
= 6250 | 5900 do 6500
~ 3125 | V celici si štel 4 atome kot pri fcc. Baza diamantne strukture ima dva atoma, skupaj jih je 8.
~ 781 | To je število običajnih celic. V vsaki je 8 atomov.
~ 1560 | Štel si 2 atoma na celico, toliko jih je v primitivni. Kocka z robom a jih ima 8.
> $8 \cdot \left(\frac{5{,}0}{0{,}543}\right)^3 \approx 6250$.

? Zakaj atomi v grafenu ne tvorijo Bravaisove mreže?
- Ker ima vsak atom le tri sosede, mreža pa jih mora imeti vsaj šest.
~ Kvadratna mreža ima štiri najbližje sosede in je Bravaisova. Število sosedov ni merilo.
- Ker so šesterokotniki prazni in celica prostora ne zapolni.
~ Celica z dvema atomoma ravnino zapolni. Celica ni dolžna imeti atoma v sredini.
+ Ker je okolica polovice atomov zasukana glede na okolico drugih.
- Ker šestkratna os v mreži ni dovoljena.
~ Šestkratna os je dovoljena; prepovedana je petkratna.
> Vektor od modrega do sosednjega oranžnega atoma, dodan še enkrat, pripelje v prazno sredino šesterokotnika. Zato ni mrežni vektor.

? Aluminij ima kubično celico z robom $404\,\mathrm{pm}$, gostoto $2{,}70\,\mathrm{g/cm^3}$ in molsko maso $26{,}98\,\mathrm{g/mol}$. Koliko atomov je v celici?
= 4 | 0,05
~ 2 | Toliko jih ima bcc. Tak kristal bi imel pri tem robu pol manjšo gostoto.
~ 1 | Toliko jih ima preprosta kubična celica. Izračunaj maso celice in jo deli z maso atoma.
~ 8 | Toliko jih ima diamantna struktura; gostota bi bila dvakrat tolikšna.
> $\frac{\varrho a^3N_A}{M} = \frac{2{,}70 \cdot (4{,}04 \cdot 10^{-8})^3 \cdot 6{,}022 \cdot 10^{23}}{26{,}98} \approx 3{,}97$, torej $4$: celica fcc. Drobna razlika je od zaokroženih podatkov.

? Magnetni pretok v kraku transformatorja teče v smeri valjanja železove pločevine. Lahke smeri železa so $\langle100\rangle$. Katera tekstura je najugodnejša?
- $\{100\}\langle011\rangle$
~ Ravnina pločevine vsebuje robova kocke, a smer valjanja je med njima, 45° od vsakega.
+ $\{110\}\langle001\rangle$
- $\{111\}\langle11\bar2\rangle$
~ Smer valjanja je 35° od najbližjega roba kocke; v ravnini {111} ni nobenega roba kocke.
- naključna usmerjenost
~ Zrna so obrnjena v vse smeri, magnetizacijo je treba v večini zasukati stran od lahke smeri.
> Drugi del zapisa je smer valjanja. Le pri $\langle001\rangle$ kaže vzdolž pretoka rob kocke.

:::simboli
\vec R | mrežni vektor | \vec R = n_1\vec a_1 + n_2\vec a_2 + n_3\vec a_3 | m
\vec a_1, \vec a_2, \vec a_3 | osnovni vektorji mreže | | m
n_1, n_2, n_3 | cela števila | | –
V_0 | prostornina primitivne celice | V_0 = \lvert\vec a_1\cdot(\vec a_2\times\vec a_3)\rvert | m^3
a, b, c | robovi običajne celice (mrežni parametri) | | m
f | gostota zloga | f = \frac{8 \cdot \frac{4}{3}\pi r^3}{a^3} | – | zapisano za diamantno strukturo
r | polmer krogle; pri ionih najmanjša razdalja | | m
r_0 | ravnovesna razdalja med ionoma | | m
h, k, l, h_1, k_1, l_1, h_2, k_2, l_2 | Millerjevi indeksi ravnine | | –
u, v, w | indeksi smeri; $w$ v Primeru 2 tudi širina okenca | | –
d_{hkl} | razmik ravnin | d_{hkl} = \frac{a}{\sqrt{h^2 + k^2 + l^2}} | m
d | razdalja med sosednjima atomoma | d = \frac{a\sqrt3}{4} | m
\alpha | Madelungova konstanta; pri ravninah kot | | –
\alpha_1, \alpha_2, \alpha_3 | kosinusi smeri magnetizacije; $\alpha_1$ tudi prvi približek vsote | | –
K_1 | anizotropijska konstanta železa | | J/m^3
E, E_{\mathrm{el}} | energija na ionski par | E = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r} + \frac{B}{r^n} | J
E_0 | energija v ravnovesju | E_0 = -\alpha\,\frac{e_0^2}{4\pi\varepsilon_0r_0}\left(1 - \frac{1}{n}\right) | J
B | konstanta odbojnega člena | | J\,m^n
n | eksponent odboja | | –
K | stisljivostni modul | K = V\,\frac{\mathrm d^2E}{\mathrm dV^2} | Pa
V | prostornina na ionski par | V = 2r^3 | m^3
n_a | številska gostota atomov | n_a = \frac{8}{a^3} | m^{-3}
\varrho | gostota snovi | \varrho = \frac{n_aM}{N_A} | kg/m^3
M | molska masa | | kg/mol
t | globina jamice | t = \frac{w}{2}\tan\alpha | m
\sigma | ploskovna gostota atomov | | m^{-2}
e_0 | osnovni naboj | | A\,s
\varepsilon_0 | influenčna konstanta | | A\,s/(V\,m)
N_A | Avogadrova konstanta | | mol^{-1}
:::

<<RACUN
vrednost: pi/6 | 0.5236
vrednost: pi*sqrt(3)/8 | 0.6802
vrednost: pi/(3*sqrt(2)) | 0.7405
vrednost: pi*sqrt(3)/16 | 0.3401
enako: 8*4/3*pi*(a*sqrt(3)/8)^3/a^3 | pi*sqrt(3)/16
vrednost: sqrt(8/3) | 1.633
vrednost: 2*cos(72*pi/180) | 0.618
vrednost: 8/5.43102^3 | 0.04994
vrednost: 4.994*0.028085/6.02214*10^5 | 2329.0
vrednost: 543.102*sqrt(3)/4 | 235.17
vrednost: acos(1/sqrt(3))*180/pi | 54.736
vrednost: 100/2*sqrt(2) | 70.71
vrednost: 6-12/sqrt(2) | -2.485
vrednost: 6-12/sqrt(2)+8/sqrt(3) | 2.1335
vrednost: 6-12/sqrt(2)+8/sqrt(3)-3 | -0.8665
vrednost: 18*2.40*10^10*(2.820*10^(-10))^4/(1.7476*2.30708*10^(-28)) | 6.776
vrednost: 1.7476*1.43996/0.2820 | 8.9237
vrednost: 8.924*(1-1/7.78) | 7.777
vrednost: 7.78*96.485 | 750.65
vrednost: 5.13908*96.485 | 495.84
vrednost: 3.6127*96.485 | 348.57
vrednost: 411.1+107.5+495.8+121.3-348.6 | 787.1
vrednost: 2*8.31446*298.15/1000 | 4.958
vrednost: 1-751/782 | 0.0396
vrednost: 2.5165*0.282^6.78/7.78*10^5 | 6.0605
vrednost: 48000/3 | 16000
vrednost: 48000/4 | 12000
vrednost: 361.5/sqrt(2) | 255.62
vrednost: 0.3615^3/4*1000 | 11.810
vrednost: 2/0.3615^2 | 15.304
vrednost: 2/(sqrt(2)*0.3615^2) | 10.822
vrednost: 4/(sqrt(3)*0.3615^2) | 17.672
vrednost: 4/0.3615^3 | 84.671
vrednost: 15.30/84.67 | 0.1807
vrednost: 10.82/84.67 | 0.1278
vrednost: 17.67/84.67 | 0.2087
vrednost: 2*ln(2)*1.43996/0.280*7/8 | 6.238
vrednost: 4^(-1/7) | 0.82034
vrednost: 4^(8/7) | 4.8761
vrednost: 6.238*4.8761 | 30.417
vrednost: 6/2-12/(4*sqrt(2))+8/(8*sqrt(3)) | 1.4560
vrednost: 1.7476^(8/7)/6^(1/7)/(1.763^(8/7)/8^(1/7)) | 1.0317
vrednost: 8*(5/0.543)^3 | 6245.98
vrednost: 2.70*4.04^3*0.6022/26.98 | 3.974
odvod: -C/r+B/r^n | r | C/r^2-n*B/r^(n+1)
>>
