---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

V trgovini z računalniško opremo kupiš pomnilniški modul. Prodajalec ti ga da v srebrnkasti vrečki in opozori: »Ne odpiraj je, dokler se ne dotakneš ohišja računalnika. Iskra, ki je niti ne začutiš, lahko čip uniči.« Vrečka ima tanko kovinsko plast, zato prevaja.

Tu nekaj ne gre skupaj: če prevodno vrečko primeš z naelektreno roko, bi moral naboj steči po njej do čipa. Zakaj torej prevodna vrečka, ne plastična?

Odgovor preseneti: **prav zato, ker se naboj po kovini prosto premika**, je v zaprti kovinski lupini polje nič.

## Razlaga

**1. En račun za začetek.** Naboja $e_1 = +4\,\mathrm{nAs}$ in $e_2 = -4\,\mathrm{nAs}$ sta $6\,\mathrm{cm}$ narazen. Kolikšna je jakost polja v točki M na sredini? Vsak naboj je od M oddaljen $3\,\mathrm{cm}$, zato vsak po formuli za točkasti naboj ustvari polje

$$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0{,}03^2}\,\mathrm{N/As}$$

$$E_1 = 4 \cdot 10^4\,\mathrm{N/As}$$

Še smeri: polje pozitivnega naboja kaže stran od njega, proti $e_2$; polje negativnega kaže proti njemu, spet proti $e_2$. Puščici se seštejeta, zato je v M jakost $8 \cdot 10^4\,\mathrm{N/As}$, od pozitivnega proti negativnemu naboju.

:::premisli
Naj bo tudi drugi naboj pozitiven, $e_2 = +4\,\mathrm{nAs}$. Napovej jakost polja v M.
---
Nič. Vsak naboj še vedno da $4 \cdot 10^4\,\mathrm{N/As}$, a polje drugega zdaj kaže stran od njega, proti $e_1$. Puščici sta enako dolgi in nasprotni, zato se izničita.
:::

**2. Polje več nabojev (posebno znanje, pola 2).** Vsak naboj ustvari svoje polje, kot da drugih ni. Polje v točki je **vektorska vsota** prispevkov (**načelo superpozicije**):

$$\vec{E} = \vec{E}_1 + \vec{E}_2 + \ldots$$

Velja, ker se sile seštevajo kot vektorji. Na zveznici nabojev ležijo vse puščice na isti premici in jih seštevaš s predznaki, kot v M. Zunaj zveznice uporabiš komponente:

1. velikost vsakega prispevka: $E_i = e_i/(4\pi\varepsilon_0 r_i^2)$;
2. smer: stran od pozitivnega, proti negativnemu naboju;
3. puščico razstavi na komponenti $x$ in $y$ s predznakom;
4. posebej seštej komponente $x$ in posebej $y$;
5. velikost vsote po Pitagorovem izreku:

$$E = \sqrt{E_x^2 + E_y^2}$$

:::risba skica
opis: Naboj +4 nAs v točki A levo in naboj −4 nAs v točki B desno, 6 cm narazen. Točka P leži 4 cm nad sredino med njima, od vsakega naboja 5 cm. Iz P kaže puščica E₁ poševno navzgor desno, stran od A, in enako dolga puščica E₂ poševno navzdol desno, proti B. Črtkani črti dopolnita paralelogram; njegova diagonala je debela puščica E vodoravno v desno, vzporedno z AB.
območje: -4; -1 .. 4; 6,4
črta: -3; 0 -> 0; 4 | siva črtkano
črta: 3; 0 -> 0; 4 | siva črtkano
krog: -3; 0 | 0,3 | oranžna
napis: -3; 0 | + | sredina | debelo
krog: 3; 0 | 0,3 | modra
napis: 3; 0 | − | sredina | debelo
napis: -3; -0,4 | A | pod
napis: 3; -0,4 | B | pod
točka: 0; 4 | P | levo
puščica: 0; 4 -> 1,2; 5,6 | E_1 | nad | oranžna
puščica: 0; 4 -> 1,2; 2,4 | E_2 | pod | modra
črta: 1,2; 5,6 -> 2,4; 4 | siva črtkano
črta: 1,2; 2,4 -> 2,4; 4 | siva črtkano
puščica: 0; 4 -> 2,4; 4 | | | debelo
napis: 2,6; 4 | E | desno
podnapis: Navpični komponenti E₁ in E₂ se izničita, vodoravni se seštejeta.
:::

Številke za to sliko izračunamo v Primeru 2. V simulaciji spodaj »Polje dveh nabojev« izberi »+ in +« in poišči točko, kjer puščica sile na preizkusni naboj izgine.

**3. Polje nabite plošče (posebno znanje, pola 2).** Naboj naj bo enakomerno razporejen po veliki plošči. Vsak delček ima par, simetričen glede na pravokotnico iz točke na ploščo; njuna prispevka vzporedno s ploščo se izničita. Zato silnice izhajajo iz plošče pravokotno, vzporedno med seboj in na obe strani.

Iz lekcije Električno polje veš, da je jakost sorazmerna z gostoto silnic in da iz naboja $e$ izhaja »$e/\varepsilon_0$ silnic«. Pri kondenzatorju so vse šle skozi ploščino $S$ med ploščama. Ena plošča jih pošlje na obe strani, skozi skupno ploščino $2S$:

$$E = \frac{e}{2\varepsilon_0 S}$$

Razdalje v formuli ni: vzporedne silnice se ne razmikajo, zato polje ne slabi, dokler je točka blizu plošče v primerjavi z njeno velikostjo.

:::risba skica
opis: Navpična pozitivno nabita plošča na sredini. Na vsaki strani sta dve puščici stran od plošče, ena blizu in ena daleč, vse enako dolge in označene E.
območje: 0; 0 .. 8; 5
črta: 4; 0,4 -> 4; 4,6 | oranžna debelo
napis: 4; 0,9 | + | sredina | debelo
napis: 4; 2,5 | + | sredina | debelo
napis: 4; 4,1 | + | sredina | debelo
puščica: 4,3; 3,3 -> 5,5; 3,3 | E | nad | modra
puščica: 6,3; 1,7 -> 7,5; 1,7 | E | nad | modra
puščica: 3,7; 3,3 -> 2,5; 3,3 | E | nad | modra
puščica: 1,7; 1,7 -> 0,5; 1,7 | E | nad | modra
podnapis: Blizu plošče in dlje od nje je polje enako: polje razsežne plošče je homogeno.
:::

Vzemi **dve vzporedni plošči** z nabojema $+e$ in $-e$. Polje pozitivne kaže stran od nje, polje negativne proti njej. Med ploščama kažeta v isto smer in se seštejeta v $e/(\varepsilon_0 S)$, formulo kondenzatorja. Zunaj sta nasprotni in se izničita.

:::risba skica
opis: Pozitivna plošča levo, negativna desno. Zgornja vrsta puščic je polje E₁ pozitivne plošče: levo od nje kaže v levo, med ploščama in desno v desno. Srednja vrsta je polje E₂ negativne plošče: levo in med ploščama kaže v desno, desno od negativne plošče v levo. Spodaj je vsota: zunaj plošč E = 0, med ploščama dvakrat daljša puščica v desno.
območje: 0; 0 .. 10; 6
črta: 3; 0,6 -> 3; 5,4 | debelo
črta: 7; 0,6 -> 7; 5,4 | debelo
napis: 3; 5,7 | + | sredina | debelo
napis: 7; 5,7 | − | sredina | debelo
puščica: 2,6; 4,6 -> 1; 4,6 | E_1 | nad | oranžna
puščica: 3,4; 4,6 -> 5; 4,6 | E_1 | nad | oranžna
puščica: 7,4; 4,6 -> 9; 4,6 | E_1 | nad | oranžna
puščica: 1; 3,4 -> 2,6; 3,4 | E_2 | nad | modra
puščica: 3,4; 3,4 -> 5; 3,4 | E_2 | nad | modra
puščica: 9; 3,4 -> 7,4; 3,4 | E_2 | nad | modra
napis: 1,5; 1,6 | E = 0 | sredina
puščica: 3,4; 1,6 -> 6,6; 1,6 | E | nad | debelo
napis: 8,5; 1,6 | E = 0 | sredina
podnapis: Med ploščama se polji seštejeta, zunaj se izničita.
:::

**4. Ekvipotencialne ploskve (posebno znanje, pola 2).** Na **ekvipotencialni ploskvi** imajo vse točke enako napetost proti izbrani ničli. Med dvema njenima točkama je napetost nič, zato polje pri premiku naboja po ploskvi ne opravi dela: $A_e = eU = 0$. Sila pa deluje; delo je nič le, če je sila pravokotna na vsak premik po ploskvi. Zato so **silnice povsod pravokotne na ekvipotencialne ploskve.**

V homogenem polju so ploskve ravnine, vzporedne s ploščama. Ker je $U = Ed$, so pri enakih korakih napetosti enako razmaknjene.

:::risba skica
opis: Dve navpični plošči, leva pozitivna z 12 V proti desni, desna negativna z 0 V. Zgoraj in spodaj vodoravni silnici v desno. Tri navpične črtkane črte so ekvipotencialne ploskve z 9 V, 6 V in 3 V. Ob srednji kaže debela puščica navzgor: premik po ploskvi, pri katerem polje ne opravi dela.
območje: 0; 0 .. 8; 5,6
črta: 1; 0,4 -> 1; 4,6 | debelo
črta: 7; 0,4 -> 7; 4,6 | debelo
puščica: 1,1; 0,8 -> 6,9; 0,8 | | | modra
puščica: 1,1; 4,2 -> 6,9; 4,2 | | | modra
črta: 2,5; 0,4 -> 2,5; 4,6 | siva črtkano
črta: 4; 0,4 -> 4; 4,6 | siva črtkano
črta: 5,5; 0,4 -> 5,5; 4,6 | siva črtkano
puščica: 4; 1,6 -> 4; 3,4 | A_e = 0 | desno | oranžna debelo
napis: 1; 5,1 | (+) 12 V | sredina
napis: 2,5; 5,1 | 9 V | sredina
napis: 4; 5,1 | 6 V | sredina
napis: 5,5; 5,1 | 3 V | sredina
napis: 7; 5,1 | (−) 0 V | sredina
podnapis: Ekvipotencialne ravnine so pravokotne na silnice; pri premiku po njih polje ne opravi dela.
:::

Pri točkastem naboju so silnice žarki, zato so ploskve **krogle** s središčem v naboju. Premik po krogli je pravokoten na silo vzdolž polmera. Blizu naboja so krogle gostejše: polje je tam močnejše, zato isti korak napetosti $U \approx E\,\Delta r$ dosežeš na krajši razdalji.

:::risba skica
opis: Pozitiven točkasti naboj v sredini, iz njega osem silnic navzven. Okoli njega trije črtkani krogi s polmeri R, R/2 in R/3: ekvipotencialne ploskve v prerezu. Napetost med sosednjima krogoma je enaka, zato so krogi bliže naboju gostejši. Silnice sekajo kroge pravokotno.
območje: -3,4; -3,4 .. 3,4; 3,4
črta: 3; 0 -> 2,95; 0,52 -> 2,82; 1,03 -> 2,6; 1,5 -> 2,3; 1,93 -> 1,93; 2,3 -> 1,5; 2,6 -> 1,03; 2,82 -> 0,52; 2,95 -> 0; 3 -> -0,52; 2,95 -> -1,03; 2,82 -> -1,5; 2,6 -> -1,93; 2,3 -> -2,3; 1,93 -> -2,6; 1,5 -> -2,82; 1,03 -> -2,95; 0,52 -> -3; 0 -> -2,95; -0,52 -> -2,82; -1,03 -> -2,6; -1,5 -> -2,3; -1,93 -> -1,93; -2,3 -> -1,5; -2,6 -> -1,03; -2,82 -> -0,52; -2,95 -> 0; -3 -> 0,52; -2,95 -> 1,03; -2,82 -> 1,5; -2,6 -> 1,93; -2,3 -> 2,3; -1,93 -> 2,6; -1,5 -> 2,82; -1,03 -> 2,95; -0,52 -> 3; 0 | siva črtkano
črta: 1,5; 0 -> 1,48; 0,26 -> 1,41; 0,51 -> 1,3; 0,75 -> 1,15; 0,96 -> 0,96; 1,15 -> 0,75; 1,3 -> 0,51; 1,41 -> 0,26; 1,48 -> 0; 1,5 -> -0,26; 1,48 -> -0,51; 1,41 -> -0,75; 1,3 -> -0,96; 1,15 -> -1,15; 0,96 -> -1,3; 0,75 -> -1,41; 0,51 -> -1,48; 0,26 -> -1,5; 0 -> -1,48; -0,26 -> -1,41; -0,51 -> -1,3; -0,75 -> -1,15; -0,96 -> -0,96; -1,15 -> -0,75; -1,3 -> -0,51; -1,41 -> -0,26; -1,48 -> 0; -1,5 -> 0,26; -1,48 -> 0,51; -1,41 -> 0,75; -1,3 -> 0,96; -1,15 -> 1,15; -0,96 -> 1,3; -0,75 -> 1,41; -0,51 -> 1,48; -0,26 -> 1,5; 0 | siva črtkano
črta: 1; 0 -> 0,97; 0,26 -> 0,87; 0,5 -> 0,71; 0,71 -> 0,5; 0,87 -> 0,26; 0,97 -> 0; 1 -> -0,26; 0,97 -> -0,5; 0,87 -> -0,71; 0,71 -> -0,87; 0,5 -> -0,97; 0,26 -> -1; 0 -> -0,97; -0,26 -> -0,87; -0,5 -> -0,71; -0,71 -> -0,5; -0,87 -> -0,26; -0,97 -> 0; -1 -> 0,26; -0,97 -> 0,5; -0,87 -> 0,71; -0,71 -> 0,87; -0,5 -> 0,97; -0,26 -> 1; 0 | siva črtkano
puščica: 0,35; 0 -> 3,3; 0 | | | modra
puščica: 0,25; 0,25 -> 2,33; 2,33 | | | modra
puščica: 0; 0,35 -> 0; 3,3 | | | modra
puščica: -0,25; 0,25 -> -2,33; 2,33 | | | modra
puščica: -0,35; 0 -> -3,3; 0 | | | modra
puščica: -0,25; -0,25 -> -2,33; -2,33 | | | modra
puščica: 0; -0,35 -> 0; -3,3 | | | modra
puščica: 0,25; -0,25 -> 2,33; -2,33 | | | modra
napis: 0; 0 | + | sredina | debelo
napis: 2,77; 1,15 | R | desno
napis: 1,39; -0,57 | R/2 | desno
napis: -0,92; 0,38 | R/3 | levo
podnapis: Ekvipotencialne ploskve točkastega naboja so krogle; silnice jih sekajo pravokotno.
:::

V simulaciji spodaj »3D: Ekvipotencialne ploskve točkastega naboja« zavrti pogled in preveri, da so ploskve krogle. Povečaj naboj: oblika ostane, napetost med sosednjima ploskvama (v izpisu $\Delta V$) raste.

**5. Prevodniki in izolatorji.** V kovini vsak atom odda enega ali dva zunanja elektrona v skupno »morje«. Ti **prosti elektroni** se gibljejo po vsem kosu, ioni ostanejo na svojih mestih. Snov s prostimi nosilci naboja je **prevodnik**. Odvečni naboj se v njem odbija sam s seboj in se razmakne, kolikor se le more: **zbere se na površini**.

V **izolatorju** (plastika, steklo, suh zrak) so elektroni vezani na atome, zato naboj ostane, kjer je nastal. V polju se elektronski oblak vsake molekule malo premakne, polarne molekule (voda) se zasučejo. Molekule postanejo drobni **dipoli** (en konec rahlo pozitiven, drugi negativen). Na površini izolatorja ob nabitem telesu se zato pojavi tanka plast nasprotnega naboja, na nasprotni površini istoimenskega. To je **polarizacija dielektrika**; polje v njem oslabi, a ne na nič. Nabit glavnik zato privlači koščke papirja: nasprotni naboj je glavniku bližje kot istoimenski.

**6. Influenca v kovini.** Nevtralnemu kosu kovine približaš pozitivno palico. Prosti elektroni se pomaknejo proti palici: bližnja stran postane negativna, oddaljena, kjer elektroni manjkajo, pozitivna. S palice ne preide nič, kovina ostane nevtralna. To je **influenca**; po njej ima ime influenčna konstanta $\varepsilon_0$.

Tako ločena, **inducirana** naboja ustvarita polje, ki v kovini kaže nasprotno od zunanjega. Elektroni tečejo, dokler se polji ne izničita, sicer bi nanje še delovala sila. V ravnovesju (nastopi v hipu) velja:

- **v notranjosti prevodnika je $E = 0$;**
- odvečni in inducirani naboj sta le na površini;
- med dvema točkama prevodnika ni napetosti, zato je površina ekvipotencialna ploskev in silnice so pravokotne nanjo.

:::risba skica
opis: Levo pozitivno nabita palica, desno nevtralen kovinski kvader. Na njegovi levi strani, bližji palici, so trije minusi, na desni trije plusi. Iz palice gredo tri silnice do leve ploskve kvadra, iz desne ploskve tri silnice naprej v desno. V kvadru piše E = 0.
območje: 0; 0 .. 10; 5
pravokotnik: 0,4; 0,8 .. 1,4; 4,2 | oranžna
napis: 0,9; 1,5 | + | sredina | debelo
napis: 0,9; 2,5 | + | sredina | debelo
napis: 0,9; 3,5 | + | sredina | debelo
napis: 0,9; 4,6 | palica | sredina
pravokotnik: 4; 0,8 .. 8; 4,2 | siva
napis: 4,35; 1,5 | − | sredina | debelo
napis: 4,35; 2,5 | − | sredina | debelo
napis: 4,35; 3,5 | − | sredina | debelo
napis: 7,65; 1,5 | + | sredina | debelo
napis: 7,65; 2,5 | + | sredina | debelo
napis: 7,65; 3,5 | + | sredina | debelo
napis: 6; 2,5 | E = 0 | sredina
napis: 6; 4,6 | kovina | sredina
puščica: 1,5; 1,5 -> 3,9; 1,5 | | | modra
puščica: 1,5; 2,5 -> 3,9; 2,5 | | | modra
puščica: 1,5; 3,5 -> 3,9; 3,5 | | | modra
puščica: 8,1; 1,5 -> 9,7; 1,5 | | | modra
puščica: 8,1; 2,5 -> 9,7; 2,5 | | | modra
puščica: 8,1; 3,5 -> 9,7; 3,5 | | | modra
podnapis: Prosti elektroni so se premaknili proti palici; v kovini se zunanje in inducirano polje izničita.
:::

Tudi v votlini kovine je polje nič, če v njej ni nabojev. Zaprta kovinska lupina ali gosta mreža je **Faradayeva kletka**. Uganka iz uvoda je rešena: naboj z roke ostane na zunanji strani vrečke, do čipa njegovo polje ne seže. Enako te med nevihto ščiti karoserija avtomobila.

**7. Elektroskop** pokaže, ali ima telo naboj. Navpičen kovinski drog ima na vrhu gumb, spodaj dva lahka lističa; v ohišju ga drži izolator.

- **Z dotikom:** nabita palica se dotakne gumba, del naboja se razporedi po kovini do lističev. Lističa imata naboj istega predznaka kot palica, se odbijata in ostaneta razprta.
- **Z influenco:** palico le približaš. Pozitivna palica pritegne elektrone v gumb, lističa ostaneta pozitivna in se razmakneta. Ko palico umakneš, se sesedeta.

Trajno ga z influenco nabiješ tako, da se ob približani palici s prstom dotakneš gumba in ga tako **ozemljiš** (povežeš s tlemi): iz telesa pritečejo elektroni, ki jih privlači palica, in lističa se sesedeta. Umakneš prst, nato palico. Dodatni elektroni ostanejo, razporedijo se tudi po lističih, ki se spet razmakneta: elektroskop je nabit **nasprotno** od palice. Razmik lističev pove, koliko naboja je na njih, ne pa predznaka.

:::risba skica
opis: Elektroskop v ohišju: zgoraj kovinski gumb, iz njega navpični drog skozi pokrov, spodaj dva razmaknjena lističa. Levo od gumba je pozitivno nabita palica, ki se ga ne dotika. Na gumbu je minus, na obeh lističih plus.
območje: 0; 0 .. 8; 7
pravokotnik: 3,2; 0,2 .. 6,8; 4 | siva
pravokotnik: 0,3; 5,1 .. 3,6; 5,7 | oranžna
napis: 0,9; 5,4 | + | sredina | debelo
napis: 1,9; 5,4 | + | sredina | debelo
napis: 2,9; 5,4 | + | sredina | debelo
napis: 1,95; 5,9 | nabita palica | nad
krog: 5; 5,4 | 0,45 | siva
napis: 5; 5,4 | − | sredina | debelo
napis: 5,6; 5,4 | gumb | desno
črta: 5; 4,95 -> 5; 1,8 | debelo
črta: 5; 1,8 -> 4,2; 0,6 | debelo
črta: 5; 1,8 -> 5,8; 0,6 | debelo
napis: 4,1; 1,4 | + | sredina | debelo
napis: 5,9; 1,4 | + | sredina | debelo
napis: 6,1; 2,6 | lističa | sredina
podnapis: Elektroni so se premaknili v gumb; lističa sta ostala pozitivna in se odbijata.
:::

:::premisli
Gumbu nevtralnega elektroskopa približaš negativno palico, ne da bi se ga dotaknila. Kaj naredita lističa in kakšen naboj imata?
---
Razmakneta se in sta negativna. Palica odrine proste elektrone iz gumba navzdol, gumb je pozitiven. Ko palico umakneš, se lističa sesedeta.
:::

## Rešeni primeri

### Primer 1: točka na zveznici

Kroglica A ima naboj $+8\,\mathrm{nAs}$, kroglica B naboj $-2\,\mathrm{nAs}$, $10\,\mathrm{cm}$ desno od A. Kolikšna je jakost polja v točki P na zveznici, $5\,\mathrm{cm}$ desno od B, in kam kaže?

**Podatki:** $e_1 = 8 \cdot 10^{-9}\,\mathrm{As}$ (pozitiven), $e_2 = 2 \cdot 10^{-9}\,\mathrm{As}$ (negativen), $\overline{AB} = 10\,\mathrm{cm}$, $\overline{BP} = 5\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** jakost polja $E$ v P in njeno smer

:::formula
$$E_i = \frac{e_i}{4\pi\varepsilon_0 r_i^2}$$

Na zveznici: $E_x = E_{1x} + E_{2x}$
:::

**Rešitev:**

1. Razdalji do P: $r_1 = 0{,}15\,\mathrm{m}$ (to je $10\,\mathrm{cm} + 5\,\mathrm{cm}$) in $r_2 = 0{,}05\,\mathrm{m}$.
2. A je pozitiven, zato $E_1$ kaže stran od A, v desno:

   $$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{8 \cdot 10^{-9}}{0{,}15^2}$$

   $$E_1 = 3200\,\mathrm{N/As}$$
3. B je negativen, zato $E_2$ kaže proti B, v levo:

   $$E_2 = 9{,}0 \cdot 10^9 \cdot \frac{2 \cdot 10^{-9}}{0{,}05^2}$$

   $$E_2 = 7200\,\mathrm{N/As}$$
4. Os $x$ v desno, seštejemo s predznaki: $E_x = 3200 - 7200 = -4000$, v $\mathrm{N/As}$.
5. Odgovor: v P je $4{,}0 \cdot 10^3\,\mathrm{N/As}$, v levo, proti nabojema. Prevlada bližji B, čeprav ima štirikrat manjši naboj, ker razdalja nastopa s kvadratom.

### Primer 2: točka zunaj zveznice

Naboja iz razdelka 1, $e_1 = +4\,\mathrm{nAs}$ v A in $e_2 = -4\,\mathrm{nAs}$ v B, sta $6\,\mathrm{cm}$ narazen. Točka P leži $4\,\mathrm{cm}$ nad sredino AB (slika v razdelku 2). Kolikšna je jakost polja v P?

**Podatki:** $e_1 = 4 \cdot 10^{-9}\,\mathrm{As}$ (pozitiven), $e_2 = 4 \cdot 10^{-9}\,\mathrm{As}$ (negativen), $\overline{AB} = 6\,\mathrm{cm}$, $h = 4\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** velikost in smer jakosti polja $E$ v P

:::formula
$$r = \sqrt{(\overline{AB}/2)^2 + h^2}$$

$$E_i = \frac{e_i}{4\pi\varepsilon_0 r^2}$$

$$E = \sqrt{E_x^2 + E_y^2}$$
:::

**Rešitev:**

1. Izhodišče v sredini AB, os $x$ v desno, $y$ navzgor: A $(-3; 0)$, B $(3; 0)$, P $(0; 4)$, v centimetrih.
2. Razdalja do obeh nabojev:

   $$r = \sqrt{3^2 + 4^2}\,\mathrm{cm} = 5\,\mathrm{cm}$$
3. Naboja sta enako velika in enako oddaljena, zato $E_1 = E_2$:

   $$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0{,}05^2}$$

   $$E_1 = 14400\,\mathrm{N/As}$$
4. $E_1$ kaže od A proti P: na $5\,\mathrm{cm}$ poti $3\,\mathrm{cm}$ desno in $4\,\mathrm{cm}$ gor, zato deleža $3/5$ in $4/5$: $E_{1x} = 14400 \cdot 0{,}6 = 8640$, $E_{1y} = 14400 \cdot 0{,}8 = 11520$, v $\mathrm{N/As}$.
5. $E_2$ kaže od P proti B, $3$ desno in $4$ dol: $E_{2x} = 8640\,\mathrm{N/As}$, $E_{2y} = -11520\,\mathrm{N/As}$.
6. Vsota: $E_x = 8640 + 8640 = 17280$, $E_y = 11520 - 11520 = 0$, zato $E = 17280\,\mathrm{N/As}$.
7. Odgovor: jakost v P je približno $1{,}7 \cdot 10^4\,\mathrm{N/As}$, vzporedno z AB, od pozitivnega proti negativnemu naboju.

### Primer 3: folija iz trgovine

Pri prekrivanju pohištva ločiš dve zlepljeni plasti folije velikosti $2{,}0\,\mathrm{m} \times 1{,}5\,\mathrm{m}$. Vsaka dobi naboj $0{,}50\,\mu\mathrm{As}$, ena pozitivnega, druga negativnega, enakomerno razporejen. Kolikšna je jakost ob sredini ene plasti, ko je druga daleč? Kolikšni sta jakost in napetost, ko plasti držiš vzporedno $4{,}0\,\mathrm{cm}$ narazen?

**Podatki:** $a = 2{,}0\,\mathrm{m}$, $b = 1{,}5\,\mathrm{m}$, $e = 5{,}0 \cdot 10^{-7}\,\mathrm{As}$ (na vsaki plasti), $d = 0{,}040\,\mathrm{m}$, $\varepsilon_0 = 8{,}85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$
**Iščemo:** jakost $E_1$ ene plasti, jakost $E$ med plastema in zunaj, napetost $U$

:::formula
$$E_1 = \frac{e}{2\varepsilon_0 S}$$

Med plastema $E = e/(\varepsilon_0 S)$, napetost $U = E d$.
:::

**Rešitev:**

1. Ploščina: $S = 2{,}0\,\mathrm{m} \cdot 1{,}5\,\mathrm{m} = 3{,}0\,\mathrm{m^2}$.
2. Ena plast, polje na obeh straneh pravokotno na folijo:

   $$E_1 = \frac{5{,}0 \cdot 10^{-7}}{2 \cdot 8{,}85 \cdot 10^{-12} \cdot 3{,}0}$$

   $$E_1 \approx 9{,}4 \cdot 10^3\,\mathrm{V/m}$$

   Formula velja, ker je folija velika v primerjavi z razdaljo do točke.
3. Plasti skupaj: med njima se polji seštejeta, $E = 2E_1 \approx 1{,}88 \cdot 10^4\,\mathrm{V/m}$; zunaj je $E = 0$.
4. Polje med plastema je homogeno:

   $$U = 1{,}88 \cdot 10^4\,\mathrm{V/m} \cdot 0{,}040\,\mathrm{m}$$

   $$U \approx 750\,\mathrm{V}$$
5. Odgovor: ena plast ima ob sredini okoli $9{,}4 \cdot 10^3\,\mathrm{V/m}$, med plastema okoli $1{,}9 \cdot 10^4\,\mathrm{V/m}$, zunaj nič, napetost okoli $750\,\mathrm{V}$.

### Primer 4 – zdaj ti

Postavitev iz Primera 2, le da je zdaj $e_2 = +4\,\mathrm{nAs}$. Kolikšna je jakost polja v P in kam kaže?

**Podatki:** $e_1 = e_2 = 4 \cdot 10^{-9}\,\mathrm{As}$ (oba pozitivna), $\overline{AB} = 6\,\mathrm{cm}$, $h = 4\,\mathrm{cm}$, $1/(4\pi\varepsilon_0) = 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$
**Iščemo:** velikost in smer jakosti polja $E$ v P

:::formula
$$E_i = \frac{e_i}{4\pi\varepsilon_0 r^2}$$

$$E = \sqrt{E_x^2 + E_y^2}$$
:::

**Rešitev:**

1. Kot v Primeru 2: $E_1 = E_2 = 14400\,\mathrm{N/As}$, $E_{1x} = 8640\,\mathrm{N/As}$, $E_{1y} = 11520\,\mathrm{N/As}$.
2. $E_2$ zdaj kaže od B proti P: $3$ levo in $4$ gor. Zapiši komponenti, ju seštej s komponentama $E_1$ in izračunaj velikost.

:::premisli
Koliko je $E$ in kam kaže?
---
$E_{2x} = -8640\,\mathrm{N/As}$, $E_{2y} = 11520\,\mathrm{N/As}$. Zato $E_x = 0$ in $E_y = 23040\,\mathrm{N/As}$: jakost je približno $2{,}3 \cdot 10^4\,\mathrm{N/As}$, navpično navzgor, stran od obeh nabojev.
:::

## Pogoste napake

- **Jakosti seštevaš kot števili.** »$14400 + 14400 = 28800\,\mathrm{N/As}$.« Vsota dveh enako dolgih puščic je lahko karkoli med nič in dvakratnikom. Najprej nariši smeri, nato seštej komponente.
- **Smer iz predznaka v formuli.** Na sredini med $+e$ in $-e$ učenec odšteje in dobi nič, čeprav kažeta obe polji proti negativnemu naboju. Velikost računaj z velikostjo naboja, smer določi s skico.
- **Ena plošča kot kondenzator.** Za eno ploščo napiše $e/(\varepsilon_0 S)$ ali misli, da polje pada z razdaljo. Ena plošča pošilja silnice na obe strani, zato $e/(2\varepsilon_0 S)$, ne glede na razdaljo.
- **Influenca kot prenos naboja.** Pri influenci nič ne preide; elektroni se le prerazporedijo in kovina ostane nevtralna. Naboj dobi šele, če jo med influenco povežeš s tlemi.
- **Na ekvipotencialni ploskvi ni sile.** Sila deluje, le pravokotno na ploskev, zato pri premiku po njej ne opravi dela.

## Povzetek

- **Polje več nabojev** je vektorska vsota prispevkov; zunaj zveznice seštevaš komponente:
$$E = \sqrt{E_x^2 + E_y^2}$$
- **Razsežna nabita plošča:** homogeno polje na obeh straneh, neodvisno od razdalje:
$$E = \frac{e}{2\varepsilon_0 S}$$
- **Dve nasprotno nabiti plošči:** med njima $E = e/(\varepsilon_0 S)$, zunaj nič.
- **Ekvipotencialne ploskve** so pravokotne na silnice, po njih polje ne opravi dela: v homogenem polju ravnine, okoli točkastega naboja krogle.
- **Prevodnik** ima proste elektrone, odvečni naboj je na površini; **izolator** se v polju polarizira.
- **Influenca:** elektroni se prerazporedijo, dokler v kovini ni $E = 0$ (Faradayeva kletka).
- **Elektroskop** z dotikom dobi naboj istega predznaka kot palica, z influenco in ozemljitvijo nasprotnega.

## Drugače: Z analogijo

**Kad z vodo.** Prosti elektroni so kot voda v plitvi kadi. Ko kad nagneš, voda steče k nižjemu robu in se tam nabere, dokler gladina spet ni vodoravna. Nagib je zunanje polje, nakopičena voda inducirani naboj, vodoravna gladina ravnovesje brez polja v kovini.

**Strop trgovine.** Ena žarnica na dvakratni razdalji osvetli štirikrat šibkeje, kot polje točkastega naboja. V veliki trgovini pa so svetilke po vsem stropu. Ko z listom papirja splezaš po lestvi bliže stropu, je list osvetljen skoraj enako: svetilke nad tabo so bliže, oddaljene pa svetijo nanj vse bolj s strani. Tako je ob nabiti plošči.

## Drugače: Bolj natančno

**Polmeri $R$, $R/2$, $R/3$** (dodatna razlaga; v nalogah te lekcije je ne potrebuješ). Polje z razdaljo slabi, zato $U = Ed$ tu ne zadošča; račun z integralom da napetost med točko na razdalji $r$ od točkastega naboja in zelo oddaljeno točko $e/(4\pi\varepsilon_0 r)$. Na kroglah $R$, $R/2$ in $R/3$ je ta napetost sorazmerna z $1/R$, $2/R$ in $3/R$, zato so koraki med sosednjima kroglama enaki.

## Preveri se

? Prodajalec pravi, da je vrečka za pomnilnik »prevodna«. Kaj to pomeni za njeno kovinsko plast?
+ V njej so prosti elektroni, ki se lahko premikajo po vsej plasti.
- Kovina ima več elektronov kot plastika.
~ Elektrone ima vsaka snov. Razlika je, ali so vezani na atome ali prosti.
- Naboj ostane tam, kjer se vrečke dotakne roka.
~ Tako se obnaša izolator. Na prevodniku se naboj razporedi po površini.
- V kovini ni nabojev, zato skozi njo polje ne more.
~ Kovina je polna ionov in prostih elektronov. Ščiti prav zato, ker se elektroni premaknejo.
> Prevodnik ima proste nosilce naboja; v kovini so to elektroni, ki niso vezani na posamezen atom.

? Nevtralno kovinsko kroglo postaviš v homogeno polje kondenzatorja in počakaš, da se naboji umirijo. Kaj velja?
- Polje v krogli je enako zunanjemu.
~ Prosti elektroni se v polju premaknejo, njihovo polje zunanje polje v krogli izniči.
- Krogla dobi negativen naboj s plošče.
~ Krogla se plošč ne dotika. Pri influenci se elektroni le prerazporedijo.
+ Stran proti pozitivni plošči je negativna, nasprotna pozitivna; v krogli je polje nič.
- V krogli je polje močnejše od zunanjega.
~ Polje induciranih nabojev v krogli kaže nasprotno od zunanjega, zato ga izniči.
> Elektroni se premikajo, dokler je v kovini kakršno koli polje. V ravnovesju je v kovini $E = 0$, krogla ostane nevtralna.

? Elektroskop želiš trajno naelektriti z influenco s pozitivno palico. Razvrsti korake.
1. Palico približaš gumbu, ne da bi se ga dotaknila.
2. S prstom se dotakneš gumba.
3. Prst umakneš z gumba.
4. Palico odmakneš.
> Prek prsta pritečejo elektroni, ki jih privlači palica. Prst umakneš pred palico, sicer bi elektroni odtekli. Elektroskop je na koncu negativen.

? Na sliki so silnice pozitivnega točkastega naboja in dve ekvipotencialni ploskvi (črtkana kroga). Pri katerem premiku preizkusnega naboja polje ne opravi dela?
:::risba skica
opis: Pozitiven naboj v sredini, iz njega šest silnic navzven. Okoli njega dva črtkana kroga, večji in manjši. Točki A in B sta na večjem krogu, A desno zgoraj, B levo zgoraj. Točka C je na manjšem krogu na isti silnici kot A. Točka D je na manjšem krogu navpično pod nabojem.
območje: -3; -3 .. 3; 3
črta: 2,4; 0 -> 2,36; 0,42 -> 2,26; 0,82 -> 2,08; 1,2 -> 1,84; 1,54 -> 1,54; 1,84 -> 1,2; 2,08 -> 0,82; 2,26 -> 0,42; 2,36 -> 0; 2,4 -> -0,42; 2,36 -> -0,82; 2,26 -> -1,2; 2,08 -> -1,54; 1,84 -> -1,84; 1,54 -> -2,08; 1,2 -> -2,26; 0,82 -> -2,36; 0,42 -> -2,4; 0 -> -2,36; -0,42 -> -2,26; -0,82 -> -2,08; -1,2 -> -1,84; -1,54 -> -1,54; -1,84 -> -1,2; -2,08 -> -0,82; -2,26 -> -0,42; -2,36 -> 0; -2,4 -> 0,42; -2,36 -> 0,82; -2,26 -> 1,2; -2,08 -> 1,54; -1,84 -> 1,84; -1,54 -> 2,08; -1,2 -> 2,26; -0,82 -> 2,36; -0,42 -> 2,4; 0 | siva črtkano
črta: 1,2; 0 -> 1,16; 0,31 -> 1,04; 0,6 -> 0,85; 0,85 -> 0,6; 1,04 -> 0,31; 1,16 -> 0; 1,2 -> -0,31; 1,16 -> -0,6; 1,04 -> -0,85; 0,85 -> -1,04; 0,6 -> -1,16; 0,31 -> -1,2; 0 -> -1,16; -0,31 -> -1,04; -0,6 -> -0,85; -0,85 -> -0,6; -1,04 -> -0,31; -1,16 -> 0; -1,2 -> 0,31; -1,16 -> 0,6; -1,04 -> 0,85; -0,85 -> 1,04; -0,6 -> 1,16; -0,31 -> 1,2; 0 | siva črtkano
puščica: 0,3; 0,18 -> 2,51; 1,45 | | | modra
puščica: 0; 0,35 -> 0; 2,9 | | | modra
puščica: -0,3; 0,18 -> -2,51; 1,45 | | | modra
puščica: -0,3; -0,18 -> -2,51; -1,45 | | | modra
puščica: 0; -0,35 -> 0; -2,9 | | | modra
puščica: 0,3; -0,18 -> 2,51; -1,45 | | | modra
napis: 0; 0 | + | sredina | debelo
točka: 2,08; 1,2 | A | pod desno
točka: -2,08; 1,2 | B | pod levo
točka: 1,04; 0,6 | C | pod desno
točka: 0; -1,2 | D | levo
:::
+ iz A v B
- iz A v C
~ A in C sta na isti silnici, premik je vzporeden s silo. C je na drugi ekvipotencialni ploskvi, zato polje opravi delo.
- iz B v D
~ B in D sta na različnih krogih, med njima je napetost.
- pri nobenem, ker na naboj ves čas deluje sila
~ Sila deluje, a delo je nič, kadar sta začetek in konec na isti ekvipotencialni ploskvi.
> A in B sta na isti ekvipotencialni ploskvi, zato je $U = 0$ in $A_e = eU = 0$, ne glede na pot.

? Naboja $+2\,\mathrm{nAs}$ in $-2\,\mathrm{nAs}$ sta $4\,\mathrm{cm}$ narazen. Kolikšna je jakost polja na sredini med njima? Vpiši v $\mathrm{kN/As}$.
= 90 kN/As | 1
~ 0 | Polji si odštel. Na sredini obe kažeta proti negativnemu naboju, zato se seštejeta.
~ 45 | To je polje enega naboja; prištej še drugo, ki kaže v isto smer.
~ 22,5 | Vzel si razdaljo $4\,\mathrm{cm}$, do sredine je le $2\,\mathrm{cm}$.
~ 90000 | To je jakost v $\mathrm{N/As}$; pretvori v $\mathrm{kN/As}$.
> Vsak naboj da $9{,}0 \cdot 10^9 \cdot 2 \cdot 10^{-9}/0{,}02^2\,\mathrm{N/As} = 45\,\mathrm{kN/As}$, obe polji v isto smer: skupaj $90\,\mathrm{kN/As}$.

? Velika ravna plošča s ploščino $0{,}50\,\mathrm{m^2}$ ima enakomerno razporejen naboj $1{,}77 \cdot 10^{-8}\,\mathrm{As}$. Kolikšna je jakost polja blizu njene sredine? Vpiši v $\mathrm{V/m}$.
= 2000 V/m | 20
~ 4000 | To je $e/(\varepsilon_0 S)$, polje kondenzatorja. Ena plošča pošilja silnice na obe strani, zato je polje pol manjše.
> $E = \frac{1{,}77 \cdot 10^{-8}}{2 \cdot 8{,}85 \cdot 10^{-12} \cdot 0{,}50}\,\mathrm{V/m} = 2000\,\mathrm{V/m}$.

:::simboli
E | jakost električnega polja | E = \frac{F}{e} | N/As | enako V/m
\vec{E} | vektor jakosti polja | | N/As | vsota prispevkov vseh nabojev
\vec{E}_1, \vec{E}_2 | prispevka posameznih nabojev | | N/As
E_1, E_2, E_i | jakost polja posameznega naboja ali plošče | | N/As
E_x, E_y | komponenti jakosti polja | | N/As
E_{1x}, E_{2x} | komponenti $x$ prispevkov | | N/As | s predznakom
e | naboj | | As | na plošči ali plasti folije
e_1, e_2, e_i | naboji, ki ustvarjajo polje | | As
r, r_i | razdalja od naboja do točke | | m
\varepsilon_0 | influenčna konstanta | | As/(V\,m) | $8{,}85 \cdot 10^{-12}$
S | ploščina plošče | | m^2
h | oddaljenost točke P od sredine daljice AB | | m
A, B | legi nabojev | | | $\overline{AB}$ je razdalja med njima
U | napetost | U = E d | V
d | razmik med ploščama | | m
:::

<<RACUN
vrednost: 9*10^9*4*10^-9/0.03^2 | 40000
vrednost: 9*10^9*8*10^-9/0.15^2 | 3200
vrednost: 9*10^9*2*10^-9/0.05^2 | 7200
vrednost: 3200-7200 | -4000
vrednost: sqrt(3^2+4^2) | 5
vrednost: 36/0.0025 | 14400
vrednost: 14400*0.6 | 8640
vrednost: 14400*0.8 | 11520
vrednost: 2*8640 | 17280
vrednost: 2*11520 | 23040
vrednost: 500000/(2*8.85*3) | 9416.2
vrednost: 500000/(8.85*3) | 18832.4
vrednost: 18832*0.04 | 753.3
vrednost: 9*10^9*2*10^-9/0.02^2 | 45000
vrednost: 2*9*10^9*2*10^-9/0.02^2 | 90000
vrednost: 2*9*10^9*2*10^-9/0.04^2 | 22500
vrednost: 1.77*10^-8/(2*8.85*10^-12*0.5) | 2000
vrednost: 1.77*10^-8/(8.85*10^-12*0.5) | 4000
>>
