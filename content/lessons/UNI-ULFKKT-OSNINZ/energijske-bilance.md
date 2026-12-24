---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

»Kisik v omrežju polnilnice plinov ima $20\,^\circ\mathrm{C}$. Če z njim hitro napolnimo prazno, toplotno izolirano jeklenko, bo imel tudi v njej $20\,^\circ\mathrm{C}$. Od kod pa naj bi prišla toplota?« Tako je med pripravo na izpit sklepal kolega in nihče mu ni znal ugovarjati.

Sklep zveni trdno, a je napačen, in to krepko: brez izgub bi se plin segrel na skoraj $140\,^\circ\mathrm{C}$. Napaka ni v številkah. Kolega je uporabil energijski zakon, ki velja za **zaprt** sistem, jeklenka med polnjenjem pa je **odprt**. Skozi ventil ne prihaja samo snov z energijo, ampak tudi delo.

Isti račun potrebujemo za pasterizator v mlekarni, za uparjalnik v tovarni zdravil in za parno turbino. Izpeljali ga bomo iz razlike med obema sistemoma in z njim razsodili spor.

## Razlaga

### Dva sistema drug ob drugem

Vzemimo sok, ki ga segrevamo v zaprti steklenici, in sok, ki teče skozi pasterizator.

| | steklenica | pasterizator |
|---|---|---|
| vrsta sistema | zaprt | odprt |
| snov čez mejo | ne | da |
| energija čez mejo | toplota, delo | toplota, delo **in tok snovi** |
| po segrevanju | temperatura raste s časom | temperatura na izstopu je stalna |

**Definicija.** **Zaprti sistem** z okolico izmenjuje energijo, snovi pa ne. **Odprti sistem** izmenjuje oboje. **Stacionarno stanje** odprtega sistema pomeni, da se nobena količina v njem s časom ne spreminja, čeprav snov in energija skozenj tečeta.

Za zaprt mirujoč sistem zakon že poznaš: notranja energija $U$ se spremeni za prejeto toploto in prejeto delo,

$$\Delta U = Q + W.$$

Pri toku štejemo raje na sekundo. **Toplotni tok** $\Phi$ je prejeta toplota na časovno enoto, **moč** $P$ prejeto delo na časovno enoto. Oba sta pozitivna, kadar ju sistem **prejme**. Enota obeh je vat.

### Kaj prinese kilogram snovi

Kilogram snovi, ki vstopi, prinese svojo notranjo energijo $u$, kinetično energijo $v^2/2$ in potencialno energijo $gz$. Pri zaprtem sistemu se seznam konča. Pri odprtem manjka še ena postavka.

:::risba skica
opis: Cev, ki vodi v napravo na desni. V cevi je osenčen odsek snovi z dolžino L in prerezom S. Za njim je snov, ki nanj pritiska s silo pS v desno in ga potiska v napravo skozi črtkano mejo sistema.
območje: 0; 0 .. 12; 5
črta: 0,3; 1,5 -> 8; 1,5 | debelo
črta: 0,3; 3 -> 8; 3 | debelo
pravokotnik: 4; 1,5 .. 7; 3 | modra debelo
črta: 8; 0,3 -> 8; 4,6 | siva črtkano
pravokotnik: 8; 0,8 .. 11,5; 3,8 | modra debelo
napis: 9,75; 2,3 | naprava | sredina
puščica: 0,8; 2 -> 3,9; 2 | sila pS | nad | oranžna
puščica: 4; 1 -> 7; 1
napis: 5,5; 0,9 | dolžina L | pod
napis: 5,5; 3,1 | prerez S | nad
napis: 7,8; 4,4 | meja | levo
podnapis: Snov v cevi potiska odsek pred seboj v napravo
:::

Snov v cevi ne vstopi sama od sebe. Za njo je druga snov, ki jo pri tlaku $p$ potiska s silo $pS$. Ko odsek dolžine $L$ prečka mejo, sistem prejme delo $pSL = pV_\mathrm{ods}$, kjer je $V_\mathrm{ods}$ prostornina odseka. Na kilogram je to $p/\rho$, ker ima kilogram prostornino $1/\rho$. Imenujemo ga **pretočno delo**. Na izstopu mora sistem snov sam izriniti in tako delo odda.

Notranja energija in pretočno delo prideta vedno skupaj, zato ju združimo.

**Definicija.** **Specifična entalpija** je

$$h = u + \frac{p}{\rho}.$$

**Entalpijski tok** (entalpija toka) skozi prerez je $\dot H = \dot m h$, z enoto vat.

Dobiček je velik: kdor pri odprtem sistemu uporabi $h$ namesto $u$, je pretočno delo že upošteval in ga ne sme prišteti še enkrat.

:::premisli
Kilogram zraka segrejemo za $10\,\mathrm{K}$: prvič v togi zaprti posodi, drugič med pretokom skozi cev pri stalnem tlaku. Bo toplota obakrat enaka? Če ne, kdaj je je treba več in kam gre razlika?
---
Več je je treba v cevi: približno $10{,}05\,\mathrm{kJ}$ namesto $7{,}18\,\mathrm{kJ}$. Zrak se v cevi pri segrevanju razširi, zato je delo, s katerim izrinemo toplejši zrak, večje od dela, s katerim je hladen vstopil. V togi posodi gre vsa toplota v notranjo energijo. Prvi primer opiše $c_V$, drugi $c_p$.
:::

### Energijska bilanca odprtega sistema

**Izrek.** Naj bodo na vsakem vstopu in izstopu tlak, temperatura in hitrost enakomerni po prerezu. Potem za energijo $E$ v sistemu velja

$$\frac{\mathrm{d}E}{\mathrm{d}t} = \Phi + P + \sum_{\mathrm{vst}} \dot m\,e - \sum_{\mathrm{izst}} \dot m\,e, \qquad e = h + \frac{v^2}{2} + gz,$$

kjer je $P$ prejeta moč brez pretočnega dela (mešalo, črpalka, električni grelec v sistemu). V stacionarnem stanju je leva stran $0$.

**Izpeljava.** Zaprti sistem, za katerega že imamo zakon, naj bo snov, ki je ob času $t$ v napravi, skupaj z odsekom $\mathrm{d}m_1$, ki bo v času $\mathrm{d}t$ vstopil.

1. Po času $\mathrm{d}t$ je odsek $\mathrm{d}m_1$ v napravi, odsek $\mathrm{d}m_2$ pa je izstopil. Energija opazovane snovi se je spremenila za $\mathrm{d}E + \mathrm{d}m_2\,e'_2 - \mathrm{d}m_1\,e'_1$, kjer je $e'$ energija kilograma brez pretočnega dela:

   $$e' = u + \frac{v^2}{2} + gz$$

2. Prejela je toploto $\Phi\,\mathrm{d}t$, delo $P\,\mathrm{d}t$ in pretočno delo $\mathrm{d}m_1\,p_1/\rho_1 - \mathrm{d}m_2\,p_2/\rho_2$.
3. Oboje izenačimo in člena $p/\rho$ prestavimo k notranjima energijama. Povsod se pojavi $u + p/\rho = h$.
4. Delimo z $\mathrm{d}t$ in upoštevamo $\dot m = \mathrm{d}m/\mathrm{d}t$. Pri več tokovih člene seštejemo. ∎

Koliko pomenijo posamezni členi? Kilogram vode za segretje za $1\,\mathrm{K}$ potrebuje $4180\,\mathrm{J}$. Hitrost $10\,\mathrm{m/s}$ mu prinese le $50\,\mathrm{J}$, dvig za $10\,\mathrm{m}$ pa $98\,\mathrm{J}$. V grelnikih, mešalnikih in reaktorjih zato kinetično in potencialno energijo navadno zanemarimo. Stacionarna bilanca se skrči na

$$\Phi + P = \sum_{\mathrm{izst}} \dot m h - \sum_{\mathrm{vst}} \dot m h.$$

V turbinah in šobah, kjer hitrosti dosežejo sto metrov na sekundo in več, kinetičnega člena ne smemo izpustiti brez preizkusa.

### Od kod dobimo entalpijo

Notranje energije in entalpije ne poznamo absolutno. Izberemo **referenčno stanje**, kjer zapišemo $h = 0$, na primer tekočo vodo pri $0\,^\circ\mathrm{C}$. V bilanci se izbira izniči, če je za isto snov v **vseh** tokovih enaka in se masa ohranja.

| Sprememba | $\Delta h$ | Pogoj |
|---|---|---|
| segrevanje | $c_p\,\Delta T$ | stalen $c_p$ in tlak (idealni plin: poljuben tlak) |
| izparevanje | $h_\mathrm{izp}$ | stalna $p$ in $T$ |
| tlak v tekočini | $\Delta p/\rho$ | nestisljiva, stalna $T$ |

Zadnja vrstica je majhna: $\Delta p = 2\,\mathrm{bar}$ v vodi pomeni $200\,\mathrm{J/kg}$, manj kot segretje za $0{,}05\,\mathrm{K}$. Izparevanje je nasprotno ogromno. Pri $100\,^\circ\mathrm{C}$ zahteva $2257\,\mathrm{kJ/kg}$, petkrat več kot segrevanje vode od $0\,^\circ\mathrm{C}$ do vrelišča.

Za paro vrednosti beremo iz **parnih tabel**. Te že imajo svoje referenčno stanje (tekoča voda pri približno $0\,^\circ\mathrm{C}$), zato mora biti tudi entalpija vode računana od tam.

**Kemijska reakcija.** Če snovi reagirajo, izberemo za referenco vse snovi pri $25\,^\circ\mathrm{C}$ in v bilanco dodamo reakcijsko entalpijo $\Delta H_\mathrm{r}$ (negativna je za eksotermne reakcije):

$$\Phi + P = \dot\xi\,\Delta H_\mathrm{r} + \sum_{\mathrm{izst}} \dot n\,C_p\,(T - T_0) - \sum_{\mathrm{vst}} \dot n\,C_p\,(T - T_0)$$

Tu je $\dot\xi$ hitrost napredovanja reakcije iz snovnih bilanc, $C_p$ molska toplotna kapaciteta in $T_0 = 25\,^\circ\mathrm{C}$. Členi z $\dot n$ računajo pot od vstopa do reference in od nje do izstopa. To smemo, ker je entalpija funkcija stanja.

### Trije pogosti posebni primeri

- **Mešalnik** brez izgub in brez dela: $\sum_{\mathrm{vst}} \dot m h = \sum_{\mathrm{izst}} \dot m h$. Pri enaki snovi s stalnim $c_p$ je končna temperatura tehtano povprečje, kot delež v snovni bilanci.
- **Dušilni ventil**: ni gibljivih delov in ni časa za prenos toplote, zato je $h_1 = h_2$. Entalpija idealnega plina je odvisna samo od temperature, zato se ta pri dušenju ne spremeni.
- **Črpalka, kompresor, turbina** brez toplotnih izgub: $P = \dot m\,(h_2 - h_1 + (v_2^2 - v_1^2)/2)$. Pri turbini je $P < 0$, delo oddaja.

### Razsodba o jeklenki

:::premisli
Kolegovo vprašanje je bilo dobro: od kod toplota, če je jeklenka izolirana? Odgovori mu s pretočnim delom. Nato premisli, ali bi se plin segrel tudi, če bi imela jeklenka na drugi strani odprt izhod in bi skoznjo enakomerno tekel.
---
Toplota ne pride od nikoder, pride delo. Plin v omrežju je vsak kilogram potisnil skozi ventil z delom $p/\rho$. Iz jeklenke ne izstopa nič, zato se to delo nikjer ne vrne. Ostane v plinu kot notranja energija in ga segreje. Pri enakomernem pretoku se idealni plin ne bi segrel: na izstopu bi prav toliko pretočnega dela oddal, kot pri dušilnem ventilu.
:::

Preverimo z računom. Jeklenka **ni** v stacionarnem stanju, zato potrebujemo celo bilanco.

**Trditev.** Prazno togo posodo brez toplotnih izgub polnimo iz omrežja z idealnim plinom s stalno temperaturo $T_1$. Kinetično energijo zanemarimo, $c_p$ in $c_V$ sta stalna. Temperatura plina v posodi je tedaj $T_2 = \kappa T_1$, kjer je $\kappa = c_p/c_V$ in sta temperaturi v kelvinih.

**Dokaz.** Ker je $\Phi = 0$, $P = 0$ in izstopa ni, ostane $\mathrm{d}U/\mathrm{d}t = \dot m h_1$. Entalpija $h_1$ je stalna, na začetku je posoda prazna, zato je po vstopu mase $m$ notranja energija $U = m h_1$. Na kilogram je $u_2 = h_1$: **notranja** energija v posodi je enaka **entalpiji** v omrežju. Za idealni plin je $u = c_V T$ in $h = c_p T$, od koder sledi $c_V T_2 = c_p T_1$. ∎

Za kisik je $\kappa \approx 1{,}40$, zato $T_2 = 1{,}40 \cdot 293\,\mathrm{K} \approx 410\,\mathrm{K}$, približno $137\,^\circ\mathrm{C}$. Prava jeklenka se segreje precej manj, ker plin medtem greje težko kovinsko steno. Pojav je kljub temu tako izrazit, da jeklenke s kisikom polnijo počasi.

V dokazu se je masa $m$ krajšala. Kaj to pomeni za temperaturo med polnjenjem? Napovej, nato na skici potisni v jeklenko še preostali plin in zamenjaj kisik z argonom.

:::skica polnjenje-jeklenke/polnjenje
opis: Interaktivna skica. Prazno izolirano jeklenko s prostornino 10 L polnimo s kisikom iz omrežja pri 10 bar in 20 °C. Bat v cevi ponazarja plin, ki potiska. Na začetku je vstopila polovica plina: tlak v jeklenki je 5 bar, temperatura 137 °C; plin je prinesel 8,9 kJ notranje energije in 3,6 kJ pretočnega dela. Učenec spreminja vstopljeni delež od 0 do 100 % in plin (kisik, argon, ogljikov dioksid). Temperatura je med polnjenjem ves čas ista, 137 °C pri kisiku, 216 °C pri argonu in 105 °C pri ogljikovem dioksidu; raste le tlak.
:::

### Postopek

(1) Nariši sistem z mejo in napiši snovno bilanco. (2) Presodi: zaprt ali odprt, stacionaren ali ne. (3) Izberi eno referenčno stanje. (4) Prečrtaj člene, ki so nič ali zanemarljivi, in povej zakaj. (5) Izračunaj neznanko. (6) Preveri predznak: ali naprava res prejema oziroma oddaja toploto?

## Rešeni primeri

### Primer 1 (lažji): grelnik gojišča

V majhnem bioreaktorju raste redka kultura bakterij, ki sama sprošča malo toplote. Zgoščeno gojišče dobiva iz hladilnice. Pretočni grelnik ga mora s $4\,^\circ\mathrm{C}$ segreti na $37\,^\circ\mathrm{C}$ pri pretoku $100\,\mathrm{mL/min}$. Gostota gojišča je $1060\,\mathrm{kg/m^3}$, specifična toplota $3{,}6\,\mathrm{kJ/(kg\,K)}$. Kolikšen toplotni tok mora prejeti gojišče?

**Podatki:** $\dot V = 100\,\mathrm{mL/min}$, $\rho = 1060\,\mathrm{kg/m^3}$, $c_p = 3{,}6\,\mathrm{kJ/(kg\,K)}$, $T_1 = 4\,^\circ\mathrm{C}$, $T_2 = 37\,^\circ\mathrm{C}$
**Iščemo:** toplotni tok $\Phi$

:::formula
$\dot m = \rho\dot V$, $\Phi = \dot m c_p\,(T_2 - T_1)$
:::

**Rešitev:**

1. Sistem je cevka v grelniku. Je odprt in stacionaren, dela ni, zato je $\Phi = \dot m\,(h_2 - h_1)$.
2. $100\,\mathrm{mL}$ gojišča ima maso $0{,}106\,\mathrm{kg}$ in priteče v $60\,\mathrm{s}$:

   $$\dot m = 0{,}106/60\,\mathrm{kg/s} \approx 1{,}767 \cdot 10^{-3}\,\mathrm{kg/s}$$

3. Specifično toploto vstavimo v $\mathrm{J/(kg\,K)}$, razlika temperatur je $33\,\mathrm{K}$:

   $$\Phi = 1{,}767 \cdot 10^{-3} \cdot 3600 \cdot 33\,\mathrm{W} \approx 210\,\mathrm{W}$$

4. Odgovor: gojišče mora prejeti $210\,\mathrm{W}$. Brez grelnika bi moral enak toplotni tok dodatno dovajati plašč bioreaktorja, sicer bi se kultura ohlajala.

### Primer 2: segrevanje vode za čiščenje z vbrizgom pare

V obratu za sterilna zdravila posode perejo z vodo pri $80\,^\circ\mathrm{C}$. Pripravijo jo tako, da v $0{,}500\,\mathrm{kg/s}$ vode z $20\,^\circ\mathrm{C}$ vbrizgavajo nasičeno paro pri $3\,\mathrm{bar}$ z entalpijo $2725\,\mathrm{kJ/kg}$. Mešalnik je izoliran, za vodo je $c_p = 4{,}18\,\mathrm{kJ/(kg\,K)}$. Koliko pare potrebujemo?

**Podatki:** $\dot m_1 = 0{,}500\,\mathrm{kg/s}$, $T_1 = 20\,^\circ\mathrm{C}$, $T_2 = 80\,^\circ\mathrm{C}$, $h_p = 2725\,\mathrm{kJ/kg}$, $c_p = 4{,}18\,\mathrm{kJ/(kg\,K)}$
**Iščemo:** tok pare $\dot m_p$

:::formula
$\dot m_2 = \dot m_1 + \dot m_p$, $\dot m_1h_1 + \dot m_ph_p = \dot m_2h_2$
:::

**Rešitev:**

1. Tabela za paro ima referenco pri $0\,^\circ\mathrm{C}$, zato od tam računamo tudi vodo: $h_1 = 4{,}18 \cdot 20 = 83{,}6\,\mathrm{kJ/kg}$, $h_2 = 4{,}18 \cdot 80 = 334{,}4\,\mathrm{kJ/kg}$.
2. Para se v vodi utekočini in poveča njen tok. Snovno bilanco vstavimo v energijsko:

   $$\dot m_1h_1 + \dot m_ph_p = (\dot m_1 + \dot m_p)\,h_2$$

3. Izrazimo tok pare:

   $$\dot m_p = \dot m_1\,\frac{h_2 - h_1}{h_p - h_2}$$

4. Vstavimo razliki entalpij:

   $$\dot m_p = 0{,}500 \cdot 250{,}8/2390{,}6 \approx 0{,}0525\,\mathrm{kg/s}$$

5. Odgovor: potrebujemo $0{,}0525\,\mathrm{kg/s}$ pare, izteka pa $0{,}552\,\mathrm{kg/s}$ vode. Vsak kilogram pare segreje skoraj deset kilogramov vode.

### Primer 3 (težji): zgoščevanje raztopine učinkovine

Vodno raztopino učinkovine, občutljive na toploto, zgoščujemo v podtlaku, kjer voda vre pri $60\,^\circ\mathrm{C}$. Dotok je $0{,}400\,\mathrm{kg/s}$ s $5{,}0\,\%$ učinkovine pri $25\,^\circ\mathrm{C}$, koncentrat ima $20{,}0\,\%$ in izstopa pri $60\,^\circ\mathrm{C}$. Tudi para izstopa pri $60\,^\circ\mathrm{C}$; njena entalpija je $2609\,\mathrm{kJ/kg}$. Specifični toploti sta $4{,}00\,\mathrm{kJ/(kg\,K)}$ za dotok in $3{,}60\,\mathrm{kJ/(kg\,K)}$ za koncentrat, toploto redčenja zanemarimo. Grelna para kondenzira in odda $2201\,\mathrm{kJ/kg}$. V okolico se izgubi $5{,}0\,\%$ te toplote.
a) Koliko grelne pare potrebujemo?
b) Paro iz uparjalnika v hladilniku utekočinimo in ohladimo na $40\,^\circ\mathrm{C}$. Koliko hladilne vode potrebujemo, če se sme segreti s $15\,^\circ\mathrm{C}$ na $30\,^\circ\mathrm{C}$?

**Podatki:** $F = 0{,}400\,\mathrm{kg/s}$, $w_F = 0{,}050$, $w_K = 0{,}200$, $T_F = 25\,^\circ\mathrm{C}$, $T_K = 60\,^\circ\mathrm{C}$, $h_V = 2609\,\mathrm{kJ/kg}$, $c_F = 4{,}00\,\mathrm{kJ/(kg\,K)}$, $c_K = 3{,}60\,\mathrm{kJ/(kg\,K)}$, $h_\mathrm{izp} = 2201\,\mathrm{kJ/kg}$, izgube $5{,}0\,\%$, kondenzat $40\,^\circ\mathrm{C}$, hladilna voda $15\,^\circ\mathrm{C} \to 30\,^\circ\mathrm{C}$, $c_p = 4{,}18\,\mathrm{kJ/(kg\,K)}$
**Iščemo:** grelno paro $S$ in hladilno vodo $\dot m_h$

:::formula
$F w_F = K w_K$, $F = K + V$, $\Phi = K h_K + V h_V - F h_F$
:::

**Rešitev:**

1. Najprej snov. Učinkovina je vezna sestavina:

   $$K = 0{,}400 \cdot 0{,}050/0{,}200 = 0{,}100\,\mathrm{kg/s}$$

   Ostalo odpari, zato $V = 0{,}300\,\mathrm{kg/s}$.
2. Entalpije od $0\,^\circ\mathrm{C}$: $h_F = 4{,}00 \cdot 25 = 100\,\mathrm{kJ/kg}$, $h_K = 3{,}60 \cdot 60 = 216\,\mathrm{kJ/kg}$, $h_V = 2609\,\mathrm{kJ/kg}$.
3. a) Raztopina prejme toplotni tok (v $\mathrm{kW}$)

   $$\Phi = 0{,}100 \cdot 216 + 0{,}300 \cdot 2609 - 0{,}400 \cdot 100 = 764{,}3.$$

   Skoraj vse gre za izparevanje.
4. Raztopina dobi le $95\,\%$ toplote grelne pare. Para mora zato oddati $764{,}3/0{,}950 \approx 804{,}5\,\mathrm{kW}$:

   $$S = 804{,}5/2201 \approx 0{,}366\,\mathrm{kg/s}$$

5. b) Nov sistem je hladilnik, le stran s paro. Ta odda

   $$\Phi_h = 0{,}300 \cdot (2609 - 4{,}18 \cdot 40) \approx 732{,}5\,\mathrm{kW}.$$

6. Hladilna voda sprejme isto in se segreje za $15\,\mathrm{K}$:

   $$\dot m_h = 732{,}5/(4{,}18 \cdot 15) \approx 11{,}7\,\mathrm{kg/s}$$

7. Odgovor: potrebujemo $0{,}366\,\mathrm{kg/s}$ grelne pare in $11{,}7\,\mathrm{kg/s}$ hladilne vode. Za kilogram odparjene vode porabimo $1{,}22\,\mathrm{kg}$ pare, skoraj vso njeno energijo pa odnese hladilna voda. Zato v industriji paro iz enega uparjalnika uporabijo za ogrevanje naslednjega.

### Primer 4 – zdaj ti: hlajenje bioreaktorja

V bioreaktorju s prostornino $2{,}0\,\mathrm{m^3}$ glive izdelujejo antibiotik in pri tem sproščajo $6{,}0\,\mathrm{kW}$ toplote na kubični meter. Mešalo dovaja $4{,}0\,\mathrm{kW}$. V okolico in z izstopnim plinom odide $1{,}0\,\mathrm{kW}$. Temperatura brozge mora ostati $28\,^\circ\mathrm{C}$. Hladilna voda v plašču se segreje z $10\,^\circ\mathrm{C}$ na $16\,^\circ\mathrm{C}$, $c_p = 4{,}18\,\mathrm{kJ/(kg\,K)}$. Kolikšen pretok potrebujemo?

**Podatki:** $V = 2{,}0\,\mathrm{m^3}$, toplota presnove $6{,}0\,\mathrm{kW/m^3}$, $P = 4{,}0\,\mathrm{kW}$, izgube $1{,}0\,\mathrm{kW}$, $T_1 = 10\,^\circ\mathrm{C}$, $T_2 = 16\,^\circ\mathrm{C}$, $c_p = 4{,}18\,\mathrm{kJ/(kg\,K)}$
**Iščemo:** tok hladilne vode $\dot m$

:::formula
$\dot m c_p\,(T_2 - T_1) = \Phi_\mathrm{presnova} + P - \Phi_\mathrm{izgube}$
:::

**Rešitev:**

1. Sistem je bioreaktor s plaščem. Temperatura brozge je stalna, zato se energija v njem ne kopiči.
2. Presnova sprošča $2{,}0 \cdot 6{,}0 = 12\,\mathrm{kW}$.
3. Zdaj ti: določi toploto, ki jo mora odnesti voda, in njen pretok.

:::premisli
Kolikšen je pretok? Zakaj je mešalo v bilanci, čeprav ni grelec?
---
Voda mora odnesti $12 + 4 - 1 = 15\,\mathrm{kW}$, zato

$$\dot m = 15/(4{,}18 \cdot 6) \approx 0{,}60\,\mathrm{kg/s}.$$

Mešalo poganja brozgo, trenje v njej pa vse to delo pretvori v notranjo energijo.
:::

## Pogoste napake

- **Zakon za zaprti sistem pri toku.** Kdor v odprtem sistemu piše $\Phi = \dot m\,\Delta u$, izpusti pretočno delo. Pri plinih je napaka velika (pri zraku $c_p$ presega $c_V$ za $40\,\%$), pri tekočinah skoraj neopazna, zato se napačna navada pri njih ne izda.
- **Pretočno delo, šteto dvakrat.** Entalpija ga že vsebuje. V $P$ sodi samo delo, ki gre čez mejo mimo tokov: gred, elektrika.
- **Dve referenci v eni bilanci.** Če entalpijo pare vzamemo iz tabel, entalpijo vode pa štejemo od $20\,^\circ\mathrm{C}$, razlika nima pomena.
- **Pozabljena snovna bilanca.** Pri vbrizgu pare izteka več vode, kot je priteče. Energijska bilanca z enakima tokovoma je napačna že pred prvim številom.
- **»Stacionarno« razumemo kot »brez spremembe temperature«.** V stacionarnem grelniku je izstop toplejši od vstopa. S časom se ne spreminja temperatura na **istem mestu**.

## Povzetek

- **Zaprti sistem** izmenjuje samo energijo, **odprti** tudi snov.
- **Specifična entalpija** združi notranjo energijo in pretočno delo:

$$h = u + \frac{p}{\rho}$$

- **Entalpijski tok** je $\dot H = \dot m h$, enota je vat.
- **Stacionarna bilanca** brez kinetične in potencialne energije:

$$\Phi + P = \sum_{\mathrm{izst}} \dot m h - \sum_{\mathrm{vst}} \dot m h$$

- $\Phi$ in $P$ sta pozitivna, kadar ju sistem prejme.
- **Referenčno stanje** mora biti za isto snov v vseh tokovih isto.
- Pri segrevanju je $\Delta h = c_p\,\Delta T$, pri izparevanju $h_\mathrm{izp}$.
- **Dušenje** ohranja entalpijo: $h_1 = h_2$.
- Vrstni red: najprej **snovna** bilanca (tokovi), nato entalpije, nazadnje energijska bilanca.

## Za izpit

Znati moraš povedati:

- definicije zaprtega, odprtega in stacionarnega sistema;
- kaj je pretočno delo in kako iz njega nastane entalpija;
- energijsko bilanco odprtega sistema s pogoji in njeno izpeljavo iz zakona za zaprti sistem;
- vlogo referenčnega stanja in kdaj se v bilanci izniči;
- poenostavitve za mešalnik, dušilni ventil, kompresor in turbino;
- dokaz, da je pri polnjenju prazne izolirane posode $T_2 = \kappa T_1$.

### Naloga 1: parni kotel na zemeljski plin

Kotel v mlekarni daje $0{,}200\,\mathrm{kg/s}$ nasičene pare z $h = 2725\,\mathrm{kJ/kg}$ iz napajalne vode z $h = 334{,}4\,\mathrm{kJ/kg}$. Kurimo metan z $20\,\%$ prebitkom zraka ($21\,\%$ $\mathrm{O_2}$, $79\,\%$ $\mathrm{N_2}$), metan in zrak vstopata pri $25\,^\circ\mathrm{C}$. Poteka $\mathrm{CH_4} + 2\,\mathrm{O_2} \to \mathrm{CO_2} + 2\,\mathrm{H_2O}(g)$ z $\Delta H_\mathrm{r} = -802{,}3\,\mathrm{kJ/mol}$, zgorevanje je popolno. Dimni plini izstopajo pri $200\,^\circ\mathrm{C}$. Povprečne $C_p$ v $\mathrm{J/(mol\,K)}$ so: $\mathrm{CO_2}$ $40{,}6$; $\mathrm{H_2O}(g)$ $34{,}3$; $\mathrm{O_2}$ $30{,}2$; $\mathrm{N_2}$ $29{,}3$. Skozi stene kotla se izgubi $5{,}0\,\%$ sproščene toplote.
a) Določi porabo metana in izkoristek kotla.
b) Koliko goriva prihranimo, če dimne pline z napajalno vodo ohladimo na $110\,^\circ\mathrm{C}$ (voda ostane v plinastem stanju)? Stanje vode pred napravo za izrabo toplote je isto.

**Rešitev:**

1. Osnova je $1\,\mathrm{mol}$ metana. Dovedenega kisika je $1{,}2 \cdot 2 = 2{,}4\,\mathrm{mol}$, dušika $2{,}4 \cdot 79/21 \approx 9{,}029\,\mathrm{mol}$.
2. Dimni plini: $1\,\mathrm{mol}$ $\mathrm{CO_2}$, $2\,\mathrm{mol}$ $\mathrm{H_2O}$, $0{,}4\,\mathrm{mol}$ $\mathrm{O_2}$ in $9{,}029\,\mathrm{mol}$ $\mathrm{N_2}$.
3. Njihova skupna toplotna kapaciteta (v $\mathrm{J/K}$) je vsota prispevkov $\mathrm{CO_2}$, vode, kisika in dušika:

   $$C = 40{,}6 + 2 \cdot 34{,}3 + 0{,}4 \cdot 30{,}2 + 9{,}029 \cdot 29{,}3 \approx 385{,}8$$

4. a) Vstopna tokova sta pri referenčni temperaturi in prispevata $0$. Dimni plini so $175\,\mathrm{K}$ nad njo in odnesejo $0{,}3858 \cdot 175 \approx 67{,}5\,\mathrm{kJ}$, stene $0{,}050 \cdot 802{,}3 \approx 40{,}1\,\mathrm{kJ}$.
5. Vodi na mol metana ostane (v $\mathrm{kJ}$)

   $$Q = 802{,}3 - 67{,}5 - 40{,}1 = 694{,}7.$$

   Izkoristek je $694{,}7/802{,}3 \approx 0{,}866$.
6. Voda potrebuje toplotni tok

   $$\Phi = 0{,}200 \cdot (2725 - 334{,}4) \approx 478{,}1\,\mathrm{kW},$$

   zato je poraba $478{,}1/694{,}7 \approx 0{,}688\,\mathrm{mol/s}$, kar je $11{,}0\,\mathrm{g/s}$.
7. b) Dimni plini zdaj odnesejo $0{,}3858 \cdot 85 \approx 32{,}8\,\mathrm{kJ}$, vodi ostane $729{,}4\,\mathrm{kJ}$ na mol. Poraba je $478{,}1/729{,}4 \approx 0{,}655\,\mathrm{mol/s}$.
8. Odgovor: kotel porabi $11{,}0\,\mathrm{g/s}$ metana z izkoristkom $86{,}6\,\%$; hlajenje dimnih plinov prihrani $4{,}8\,\%$ goriva.

### Naloga 2: parna turbina

V turbino vstopa $2{,}00\,\mathrm{kg/s}$ pare z $h_1 = 3214\,\mathrm{kJ/kg}$ in hitrostjo $40\,\mathrm{m/s}$, izstopa z $h_2 = 2600\,\mathrm{kJ/kg}$ in $150\,\mathrm{m/s}$. V okolico oddaja $30\,\mathrm{kW}$ toplote. Določi moč na gredi in preveri, ali smemo kinetično energijo zanemariti.

**Rešitev:**

1. Turbina je odprt stacionaren sistem, višini vstopa in izstopa sta enaki:

   $$\Phi + P = \dot m\,(h_2 - h_1 + \frac{v_2^2 - v_1^2}{2})$$

2. Entalpijski člen: $2600 - 3214 = -614\,\mathrm{kJ/kg}$.
3. Kinetični člen:

   $$\frac{150^2 - 40^2}{2} = 10\,450\,\mathrm{J/kg}$$

   To je $10{,}45\,\mathrm{kJ/kg}$. Paziti moramo na pretvorbo v $\mathrm{kJ}$.
4. Turbina toploto oddaja, zato je $\Phi = -30\,\mathrm{kW}$ in

   $$P = 2{,}00 \cdot (-614 + 10{,}45) + 30 \approx -1177\,\mathrm{kW}.$$

5. Odgovor: turbina oddaja $1{,}18\,\mathrm{MW}$. Brez kinetičnega člena bi dobili $1198\,\mathrm{kW}$, slaba $2\,\%$ preveč; za oceno je to sprejemljivo, za natančen račun ne.

### Naloga 3: teorija

Natančno navedi energijsko bilanco odprtega sistema v stacionarnem stanju z enim vstopom in enim izstopom ter jo izpelji iz zakona za zaprti sistem. Nato dokaži, da se idealnemu plinu v izoliranem dušilnem ventilu temperatura ne spremeni.

**Rešitev:**

1. Pogoji: stacionarno stanje, enakomerne lastnosti po prerezu vstopa in izstopa, $P$ ne vključuje pretočnega dela. Trditev: $\Phi + P = \dot m\,(e_2 - e_1)$, kjer je $e = h + v^2/2 + gz$.
2. Opazujemo snov v napravi skupaj z odsekom $\mathrm{d}m$, ki bo v času $\mathrm{d}t$ vstopil. V stacionarnem stanju v istem času enak $\mathrm{d}m$ izstopi, energija v napravi pa je na koncu ista.
3. Energija kilograma brez pretočnega dela je $e' = u + v^2/2 + gz$. Energija opazovane snovi se spremeni za $\mathrm{d}m\,(e'_2 - e'_1)$.
4. Prejela je toploto $\Phi\,\mathrm{d}t$, delo $P\,\mathrm{d}t$ in pretočno delo $\mathrm{d}m\,(p_1/\rho_1 - p_2/\rho_2)$. Izenačimo, združimo $u + p/\rho = h$ in delimo z $\mathrm{d}t$.
5. Ventil: izoliran je, zato $\Phi = 0$; gredi ni, zato $P = 0$; višini sta enaki, sprememba kinetične energije je zanemarljiva. Ostane $h_1 = h_2$.
6. Za idealni plin je $p/\rho = RT/M$ ($R$ je plinska konstanta, $M$ molska masa), $u$ pa je odvisna samo od $T$. Zato je tudi $h$ funkcija same $T$. Ker je $c_p > 0$, je ta funkcija strogo naraščajoča, in iz $h_1 = h_2$ sledi $T_1 = T_2$. ∎

## Drugače: Na sliki

Uparjalnik iz Primera 3 narišimo s stolpci. Prva dva sta energijska tokova, ki vstopata, drugi trije izstopajo (kilovati, referenca voda pri $0\,^\circ\mathrm{C}$).

:::risba stolpci
opis: Pet stolpcev z energijskimi tokovi uparjalnika v kW. Vstopata grelna para z 805 kW in dotok s 40 kW. Izstopajo para iz raztopine s 783 kW, koncentrat z 22 kW in izgube s 40 kW. Vsoti sta enaki, 845 kW.
stolpec: grelna para | 805
stolpec: dotok | 40
stolpec: para | 783
stolpec: koncentrat | 22
stolpec: izgube | 40
os: tok [kW]
korak: 200
:::

Bilanca trdi, da sta skupni višini vstopnih in izstopnih stolpcev enaki: $805 + 40 = 845$ in $783 + 22 + 40 = 845$. Slika takoj pokaže, kje je denar: v obeh visokih stolpcih, torej v pari. Boljša izolacija bi prihranila največ $40\,\mathrm{kW}$, ponovna uporaba pare pa skoraj dvajsetkrat toliko.

Če izbereš drugo referenco, se višine stolpcev s tokovi snovi spremenijo, enakost vsot pa ostane.

## Drugače: Uporaba v stroki

- **Tehniška varnost.** Iz energijske bilance reaktorja z eksotermno reakcijo ocenijo, kako hitro bi temperatura naraščala, če hlajenje odpove, in koliko časa ostane za ukrepanje.
- **Farmacija.** Pri sušenju granulata za tablete iz vlage in temperature zraka na izstopu sproti računajo, koliko vode je še v zrnih.
- **Biotehnologija.** V velikih bioreaktorjih hlajenje omeji hitrost rasti: toplota presnove raste s prostornino, hladilna površina plašča pa počasneje.
- **Živilstvo.** Pasterizator dotekajoče mleko greje z iztekajočim. Entalpija, ki bi odtekla, se tako vrne v postopek.
- **Metalurgija in energetika.** Z bilanco peči določijo, koliko goriva prihrani predgrevanje zraka z dimnimi plini. Pri kompresorjih iz izmerjenih temperatur ocenijo moč na gredi.

## Preveri se

? Katera trditev o odprtem sistemu v stacionarnem stanju je pravilna?
- Toplotni tok v sistem mora biti nič, sicer bi se temperatura spreminjala.
~ Prejeto toploto sproti odnaša iztekajoča snov, zato se temperatura na istem mestu ne spreminja.
- Temperatura na izstopu je enaka temperaturi na vstopu.
~ Stacionarno pomeni stalno v času, ne enako na vseh mestih. Grelnik ima toplejši izstop.
+ Energija v sistemu se s časom ne spreminja, čeprav skozenj teče.
- Entalpijska tokova na vstopu in izstopu sta vedno enaka.
~ To velja le, če sta $\Phi$ in $P$ skupaj nič, na primer v dušilnem ventilu.
> V stacionarnem stanju je $\mathrm{d}E/\mathrm{d}t = 0$: kar priteče, tudi odteče.

? Pretočni grelnik pred fermentorjem segreva $500\,\mathrm{mL/min}$ razredčenega gojišča s $15\,^\circ\mathrm{C}$ na $37\,^\circ\mathrm{C}$. Gostota je $1{,}00\,\mathrm{kg/L}$, $c_p = 4180\,\mathrm{J/(kg\,K)}$. Kolikšno moč v vatih mora prejeti gojišče?
= 766 W | 5
~ 45980 | Pretok je na minuto; moč potrebuje kilograme na sekundo, deli s $60$.
~ 1289 | Uporabil si končno temperaturo $37$ namesto razlike $22\,\mathrm{K}$.
~ 0,766 | To je vrednost v kilovatih; vprašanje sprašuje po vatih.
> $\Phi = (0{,}500/60) \cdot 4180 \cdot 22 \approx 766\,\mathrm{W}$.

? Kompresor za prezračevanje bioreaktorja stiska $0{,}020\,\mathrm{kg/s}$ zraka, ki se pri tem segreje z $20\,^\circ\mathrm{C}$ na $120\,^\circ\mathrm{C}$. Izgub ni. Študent zapiše: (1) sistem je odprt in stacionaren; (2) $\Phi = 0$; (3) $P = \dot m c_V\,\Delta T = 0{,}020 \cdot 718 \cdot 100 = 1436\,\mathrm{W}$. Kje je napaka?
- v koraku 1
~ Zrak ves čas teče skozi kompresor in tokovi so stalni, zato korak drži.
- v koraku 2
~ Besedilo pove, da izgub ni. Zrak se segreje zaradi dela, ne zaradi toplote.
+ v koraku 3, ker mora stati $c_p$ namesto $c_V$
- napake ni
~ Račun s $c_V$ upošteva samo notranjo energijo in izpusti pretočno delo.
> V odprtem sistemu je $P = \dot m\,\Delta h = \dot m c_p\,\Delta T$. S $c_p = 1005\,\mathrm{J/(kg\,K)}$ dobimo $2010\,\mathrm{W}$.

? Graf kaže entalpijo vode pri $1\,\mathrm{bar}$. Primerjaj gram pare in gram vrele vode, oba pri $100\,^\circ\mathrm{C}$, ki se na koži ohladita na $37\,^\circ\mathrm{C}$. Kolikokrat več energije odda para?
:::risba graf
opis: Entalpija vode v kJ/kg v odvisnosti od temperature pri tlaku 1 bar. Od 0 °C do 100 °C raste po premici od 0 do približno 420; pri 37 °C je približno 155. Pri 100 °C navpično skoči na približno 2680, nato počasi raste.
x: 0 .. 140 | 20 | T [°C]
y: 0 .. 3000 | 500 | h [kJ/kg]
črta: 0; 0 -> 100; 418 -> 100; 2676 -> 140; 2756 | modra debelo
točka: 37; 155 | 37 °C | nad
točka: 100; 418 | vrela voda | levo nad
točka: 100; 2676 | para | levo
:::
- enako, ker imata isto temperaturo
~ Temperatura je enaka, entalpija pa ne: para je na grafu precej višje.
- približno dvakrat
~ Na grafu odčitaj padec do $155\,\mathrm{kJ/kg}$ za obe točki in ju deli.
+ približno desetkrat
- približno stokrat
~ Padca sta okoli $2500$ in $260\,\mathrm{kJ/kg}$; razmerje je bliže deset.
> Para odda $2676 - 155 = 2521\,\mathrm{kJ/kg}$, voda $418 - 155 = 263\,\mathrm{kJ/kg}$. Zato so opekline s paro hujše.

? Grelnik pred gniliščem čistilne naprave deluje z največjo močjo in segreva blato z $21\,^\circ\mathrm{C}$ na $37\,^\circ\mathrm{C}$. Upravljavec pretok podvoji, moč ostane ista. S kolikšno temperaturo blato zdaj izstopa?
- $37\,^\circ\mathrm{C}$, ker moči ni spremenila
~ Ista moč se zdaj porazdeli na dvakrat toliko blata.
- $18{,}5\,^\circ\mathrm{C}$
~ Razpolovil si temperaturo namesto temperaturne razlike; blato ne more izstopiti hladnejše, kot je vstopilo.
+ $29\,^\circ\mathrm{C}$
- $53\,^\circ\mathrm{C}$
~ Pretok in segretje sta pri isti moči obratno sorazmerna, ne premo.
> Iz $\Phi = \dot m c_p\,\Delta T$ sledi, da se razlika $16\,\mathrm{K}$ razpolovi na $8\,\mathrm{K}$: $21 + 8 = 29\,^\circ\mathrm{C}$.

:::simboli
U | notranja energija sistema | \Delta U = Q + W | J
\Delta U | sprememba notranje energije | \Delta U = Q + W | J
Q | prejeta toplota | | J
W | prejeto delo | | J
\Phi | prejeti toplotni tok | \Phi = \dot m\,(h_2 - h_1) - P | W | pozitiven, kadar ga sistem prejme
P | prejeta moč brez pretočnega dela | | W | gred, električni grelec
E | energija v sistemu | | J
c_V | specifična toplota pri stalni prostornini | | J/(kg\,K)
\kappa | razmerje specifičnih toplot | \kappa = \frac{c_p}{c_V} | –
h_\mathrm{izp} | specifična izparilna entalpija | | J/kg
e' | energija kilograma brez pretočnega dela | e' = u + \frac{v^2}{2} + gz | J/kg
e | energija kilograma toka | e = h + \frac{v^2}{2} + gz | J/kg
h, h_1, h_2 | specifična entalpija | h = u + \frac{p}{\rho} | J/kg
u | specifična notranja energija | u = h - \frac{p}{\rho} | J/kg
p | tlak | | Pa
\rho | gostota | \rho = \frac{m}{V} | kg/m^3
v | hitrost toka | | m/s
g | težni pospešek | | m/s^2
z | višina | | m
t | čas | | s
\dot H | entalpijski tok | \dot H = \dot m h | W
\dot m, \dot m_1, \dot m_2, \dot m_p, \dot m_h | masni tok | \dot m = \rho\dot V | kg/s | p: para, h: hladilna voda
\dot V | prostorninski tok | \dot V = \frac{\dot m}{\rho} | m^3/s
c_p | specifična toplota pri stalnem tlaku | c_p = \frac{\Delta h}{\Delta T} | J/(kg\,K)
T, T_1, T_2 | temperatura | | ^\circ C | pri plinih v kelvinih
T_0 | referenčna temperatura | | ^\circ C | $25\,^\circ\mathrm{C}$
\dot\xi | hitrost napredovanja reakcije | | mol/s
\Delta H_\mathrm{r} | reakcijska entalpija | | J/mol | negativna pri eksotermni reakciji
\dot n | množinski tok | | mol/s
C_p | molska toplotna kapaciteta | | J/(mol\,K)
C | toplotna kapaciteta dimnih plinov na mol metana | | J/K
h_p | specifična entalpija pare | | J/kg
\Phi_h | toplotni tok, ki ga odda para v hladilniku | | W
F | dotok | F = K + V | kg/s
K | tok koncentrata | K = F\,\frac{w_F}{w_K} | kg/s
V | tok odparjene vode | V = F - K | kg/s | v Primeru 4: prostornina
w_F, w_K | masni delež učinkovine | | –
S | tok grelne pare | S = \frac{\Phi}{0{,}95\,h_\mathrm{izp}} | kg/s
c_F, c_K | specifična toplota dotoka in koncentrata | | J/(kg\,K)
h_F, h_K, h_V | entalpija dotoka, koncentrata in pare | | J/kg
\Phi_\mathrm{presnova} | toplota, ki jo sprošča presnova, na sekundo | | W
\Phi_\mathrm{izgube} | toplotne izgube na sekundo | | W
:::

<<RACUN
vrednost: 0.1*1.06/60*3600*33 | 209.9
resi: 0.5*83.6+x*2725=(0.5+x)*334.4 | x | 0.0525
vrednost: 0.1*216+0.3*2609-0.4*100 | 764.3
vrednost: 764.3/0.95/2201 | 0.366
vrednost: 0.3*(2609-4.18*40)/(4.18*15) | 11.7
vrednost: 15/(4.18*6) | 0.60
vrednost: 1.4*293.15 | 410
kemija: CH4 + 2 O2 -> CO2 + 2 H2O
vrednost: 40.6+2*34.3+0.4*30.2+2.4*79/21*29.3 | 385.8
vrednost: 0.2*(2725-334.4)/694.7 | 0.688
vrednost: 1-694.7/729.4 | 0.048
vrednost: 2*(-614+10.45)+30 | -1177
vrednost: 0.5/60*4180*22 | 766.3
vrednost: 0.02*1005*100 | 2010
vrednost: (2676-155)/(418-155) | 9.6
vrednost: 21+(37-21)/2 | 29
>>
