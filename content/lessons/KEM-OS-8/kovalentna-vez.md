---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Pred tekmo napolniš nogometno žogo z zrakom, med tekmo piješ vodo iz bidona. Plin v žogi in tekočina v bidonu sta si na videz čisto različna. Zrak je večinoma iz dušika in kisika, voda je spojina vodika in kisika.

Vendar imata skupno skrivnost. Če bi ju povečal milijardokrat, ne bi našel ionov kot v kuhinjski soli. Našel bi majhne skupine atomov, ki se gibljejo kot celota: v žogi pare atomov $\mathrm{N_2}$ in $\mathrm{O_2}$, v bidonu trojice $\mathrm{H_2O}$. Vsi ti atomi so **nekovine**. Kaj jih drži skupaj, če nobeden ne odda elektrona?

Odgovor je kovalentna vez. Iz nje so zgrajeni voda, kisik, ogljikov dioksid, sladkor in večina snovi v tvojem telesu. Ko jo razumeš, znaš narisati molekulo in iz risbe razbrati, koliko vezi ima vsak atom.

## Razlaga

**1. Mamljiva, a napačna misel.** Pri ionski vezi kovina odda elektrone nekovini. Zato se ponuja misel, da tudi med dvema atomoma klora eden odda elektron, drugi pa ga sprejme. Preverimo. Atom klora ima razporeditev $2, 8, 7$, torej $7$ zunanjih elektronov. Če atom A odda en elektron atomu B, ima B osem zunanjih elektronov, A pa le še šest. A je zdaj od polne lupine dlje kot prej. Poleg tega bi oba atoma elektron rada *sprejela*, nobeden ga noče oddati. Taka »podaja« se ne izide.

**2. Popravek: elektrona si delita.** Vsak atom klora prispeva en elektron. Ta dva elektrona tvorita **skupni** ali **vezni elektronski par**. Par je med jedroma in pripada obema atomoma hkrati. Vsak atom zdaj šteje svojih šest drugih zunanjih elektronov in oba elektrona skupnega para: $6 + 2 = 8$. Oba imata polno zunanjo lupino, tako kot žlahtni plin argon.

To je **kovalentna vez**: vez med atomoma, ki ju drži skupaj skupni elektronski par. Nastane med atomi nekovin. Pozitivni jedri obeh atomov privlačita isti negativni par, zato atoma ne moreta narazen.

Primerjava z igriščem: pri ionski vezi en igralec žogo *poda* drugemu in je nima več. Pri kovalentni vezi oba igralca hkrati držita isto žogo.

:::premisli
Atom vodika ima en sam elektron. Napovej: koliko skupnih parov tvorita dva atoma vodika in koliko elektronov nato šteje vsak?
---
En skupni par. Vsak atom šteje $2$ elektrona, toliko kot helij. Lupina K je z dvema elektronoma polna, zato vodik ne potrebuje osmih.
:::

**3. Molekula.** Skupina atomov, povezanih s kovalentnimi vezmi, je **molekula**. Molekula se giblje kot celota in je najmanjši delec snovi, kot sta kisik ali voda. Če so v molekuli atomi istega elementa ($\mathrm{H_2}$, $\mathrm{Cl_2}$, $\mathrm{O_2}$, $\mathrm{N_2}$), je snov element. Če so v njej atomi različnih elementov ($\mathrm{H_2O}$, $\mathrm{HCl}$, $\mathrm{CO_2}$), je snov spojina.

Ionska spojina molekul nima, je kristal iz ionov. Snovi iz molekul imajo pogosto nizko tališče in vrelišče: kisik in dušik sta pri sobni temperaturi plina, voda je tekočina.

**4. Lewisova formula.** Molekulo narišemo z **Lewisovo formulo**. Okoli znaka elementa narišemo pike za zunanje elektrone. Vezni par zapišemo s črtico med znakoma. Pare, ki niso v vezi, zapišemo z dvema pikama in jim rečemo **nevezni** ali prosti elektronski pari. Molekula klora:

```
  ··   ··
 :Cl – Cl:
  ··   ··
```

Vsak atom klora ima eno črtico (en vezni par) in tri nevezne pare. Preštej elektrone ob enem atomu: $1 \cdot 2 + 3 \cdot 2 = 8$.

**5. Koliko vezi tvori atom?** Atom tvori toliko vezi, kolikor elektronov mu manjka do osmih (vodiku do dveh):

$$v = 8 - z$$

Tu je $v$ število vezi, $z$ pa število zunanjih elektronov; pravilo velja za $z \ge 4$. Za vodik velja $v = 2 - z$.

| Atom | $z$ | $v$ | Primer |
|---|---|---|---|
| H | 1 | 1 | $\mathrm{H_2}$, $\mathrm{HCl}$ |
| Cl | 7 | 1 | $\mathrm{Cl_2}$ |
| O | 6 | 2 | $\mathrm{H_2O}$, $\mathrm{O_2}$ |
| N | 5 | 3 | $\mathrm{NH_3}$, $\mathrm{N_2}$ |
| C | 4 | 4 | $\mathrm{CH_4}$, $\mathrm{CO_2}$ |

Dva atoma si lahko delita tudi dva ali tri pare. Ena črtica je **enojna vez**, dve črtici sta **dvojna vez**, tri črtice **trojna vez**.

:::premisli
Zakaj atoma kisika v molekuli $\mathrm{O_2}$ ne moreta biti povezana le z enojno vezjo?
---
Pri enojni vezi vsak kisik prispeva en elektron v par, pet jih obdrži. Šteje $5 + 2 = 7$ elektronov, en manjka. Zato si delita še en par: dvojna vez. Vsak kisik ima tedaj dva nevezna para in dva vezna: $4 + 4 = 8$.
:::

**6. Simulacija spodaj.** V simulaciji »Kovalentna vez« približaj dva atoma in opazuj, kako iz dveh posameznih elektronov nastane skupni par. V simulaciji »3D: Molekule s kovalentno vezjo« zavrti molekulo vode in poišči nevezna para na kisiku. Opazi, da molekula vode ni ravna, ampak upognjena. Lewisova formula oblike ne pokaže, pove le, kateri atomi so povezani in kje so pari.

## Rešeni primeri

### Primer 1: voda v bidonu

Nariši Lewisovo formulo molekule vode $\mathrm{H_2O}$ in preveri, ali imajo vsi atomi polno zunanjo lupino.

**Podatki:** formula $\mathrm{H_2O}$; vodik je v 1. skupini, $z = 1$; kisik je v 16. skupini, $z = 6$
**Iščemo:** Lewisovo formulo in število elektronov ob vsakem atomu

:::formula
$v = 8 - z$, za vodik $v = 2 - z$; vezni par je črtica, nevezni par sta dve piki
:::

**Rešitev:**

1. Kisik tvori $v = 8 - 6 = 2$ vezi, vsak vodik $v = 2 - 1 = 1$ vez. Kisik je zato v sredini, vodika sta ob njem.
2. Za vezi kisik porabi dva od šestih elektronov. Ostanejo mu štirje, to sta dva nevezna para.
3. Narišemo:

```
     ··
  H – O – H
     ··
```

4. Preverimo kisik (dva vezna in dva nevezna para): $2 \cdot 2 + 2 \cdot 2 = 8$. Vsak vodik ima en vezni par, torej $2$ elektrona.
5. Odgovor: kisik je z enojnima vezema povezan z dvema vodikoma in ima še dva nevezna para; vsi atomi imajo polno zunanjo lupino.

### Primer 2: dišeče soli dvigovalcev uteži

Dvigovalci uteži pred dvigom včasih povohajo dišeče soli, ki sproščajo oster plin amonijak $\mathrm{NH_3}$. Nariši Lewisovo formulo amonijaka. Koliko veznih in koliko neveznih parov ima atom dušika?

**Podatki:** formula $\mathrm{NH_3}$; dušik je v 15. skupini, $z = 5$; vodik $z = 1$
**Iščemo:** Lewisovo formulo ter število veznih in neveznih parov ob dušiku

:::formula
$v = 8 - z$; elektroni, ki ne gredo v vez, tvorijo nevezne pare
:::

**Rešitev:**

1. Dušik tvori $v = 8 - 5 = 3$ vezi. Vsaka gre do enega vodika, kar se ujema s tremi vodiki v formuli.
2. Za tri vezi dušik porabi tri elektrone. Ostaneta $5 - 3 = 2$ elektrona, to je en nevezni par.
3. Narišemo:

```
     ··
  H – N – H
      |
      H
```

4. Preverimo dušik: $3 \cdot 2 + 1 \cdot 2 = 8$.
5. Odgovor: dušik ima tri vezne pare (tri enojne vezi) in en nevezni par.

### Primer 3: jeklenka za kolesarsko zračnico

Kolesarji nosijo s seboj majhno jeklenko z ogljikovim dioksidom $\mathrm{CO_2}$, s katero v nekaj sekundah napolnijo zračnico. Ogljik je v sredini molekule. Nariši Lewisovo formulo in ugotovi, kakšni sta vezi v molekuli.

**Podatki:** formula $\mathrm{CO_2}$, ogljik v sredini; ogljik je v 14. skupini, $z = 4$; kisik $z = 6$
**Iščemo:** Lewisovo formulo in vrsto vezi

:::formula
$v = 8 - z$; vsaka črtica je en skupni par, dvojna vez šteje kot dve vezi
:::

**Rešitev:**

1. Ogljik tvori $v = 8 - 4 = 4$ vezi, vsak kisik $v = 8 - 6 = 2$ vezi.
2. Ogljik ima le dva soseda. Da bi imel štiri vezi, mora z vsakim kisikom deliti dva para. Tako ima tudi vsak kisik svoji dve vezi.
3. Vsak kisik za dvojno vez porabi dva elektrona. Ostanejo mu štirje, torej dva nevezna para.
4. Narišemo:

```
 ··      ··
 O = C = O
 ··      ··
```

5. Preverimo ogljik: $2 \cdot 4 = 8$. Preverimo kisik: $4 + 2 \cdot 2 = 8$.
6. Odgovor: v molekuli $\mathrm{CO_2}$ sta dve dvojni vezi; ogljik nima neveznih parov, vsak kisik ima dva.

### Primer 4: zdaj ti – dušik v dirkalnih pnevmatikah

Pnevmatike dirkalnikov formule 1 polnijo z dušikom $\mathrm{N_2}$ namesto z zrakom. Kakšna vez povezuje atoma dušika?

**Podatki:** formula $\mathrm{N_2}$; dušik je v 15. skupini, $z = 5$
**Iščemo:** vrsto vezi in Lewisovo formulo

:::formula
$v = 8 - z$; vse vezi gredo do edinega soseda
:::

**Rešitev:**

1. Vsak atom dušika tvori $v = 8 - 5 = 3$ vezi.
2. Atoma imata le drug drugega za soseda, zato morata vse svoje vezi tvoriti med sabo.
3. Dokončaj sam: koliko parov si delita, koliko neveznih parov ostane vsakemu in kako je videti Lewisova formula?

:::premisli
Koliko neveznih parov ostane vsakemu atomu dušika v $\mathrm{N_2}$ in kako to preveriš z oktetom?
---
Trojna vez: atoma si delita tri pare. Vsakemu atomu ostaneta $5 - 3 = 2$ elektrona, to je en nevezni par. Formula: ${:}\mathrm{N}{\equiv}\mathrm{N}{:}$ (vsako dvopičje je en nevezni par). Preverba: trije vezni in en nevezni par so $4$ pari, $3 \cdot 2 + 1 \cdot 2 = 8$ elektronov.
:::

## Pogoste napake

- **»Eden vedno odda, drugi sprejme.«** Učenec ionsko vez prenese na vse spojine in nariše $\mathrm{H^+}$ in $\mathrm{O^{2-}}$ v vodi. Med dvema nekovinama noben atom ne odda elektronov rad, oba bi jih sprejela. Pravilno: nekovini si elektrone **delita** v skupnih parih.
- **Vezni par šteje samo enemu atomu.** Učenec misli, da ima kisik v vodi le $6$ elektronov, ker je »dva dal stran«. Skupni par pripada obema atomoma. Pravilno: vsak atom šteje oba elektrona vsakega svojega veznega para.
- **Pozabljeni nevezni pari.** Narisan je le $\mathrm{H{-}O{-}H}$ brez pik, kisik pa ima tako na risbi le $4$ elektrone. Pravilno: na koncu preštej elektrone ob vsakem atomu; manjkajoče dopiši kot nevezne pare.
- **Vodik z dvema vezema ali z osmimi elektroni.** Vodik ima samo lupino K, ki je polna z $2$ elektronoma. Pravilno: vodik ima vedno natanko eno vez in nobenega neveznega para, zato je vedno na robu molekule.
- **Indeks 2 pomeni dvojno vez.** Učenec iz $\mathrm{N_2}$ sklepa na dvojno vez. Indeks pove le, da sta v molekuli dva atoma. Pravilno: vrsto vezi določi $v = 8 - z$; v $\mathrm{N_2}$ je vez trojna, v $\mathrm{H_2}$ enojna.

## Povzetek

- Kovalentna vez je skupni (vezni) elektronski par med atomoma; nastane med nekovinami.
- Skupni par pripada obema atomoma; vsak ga šteje v svoj oktet (vodik v svoj par dveh).
- Molekula je skupina atomov, povezanih s kovalentnimi vezmi; molekule elementov ($\mathrm{O_2}$) in spojin ($\mathrm{H_2O}$).
- Število vezi atoma: $v = 8 - z$, kjer je $z$ število zunanjih elektronov (vodik: $v = 2 - 1 = 1$): H in Cl $1$, O $2$, N $3$, C $4$.
- Lewisova formula: vezni par je črtica, nevezni par ena oznaka (dve piki ali »:«); enojna, dvojna ($\mathrm{O_2}$, $\mathrm{CO_2}$) in trojna vez.
- Preverba ob vsakem atomu: vezni in nevezni pari so skupaj $4$ pari, to je $8$ elektronov (vodik: $1$ par, $2$ elektrona). C, N, O, F so v 2. periodi: lupina L sprejme največ $8$ elektronov, zato atom nikoli nima več kot $4$ parov.
- $\mathrm{N_2}$: dušik (2. perioda, 15. skupina, $z = 5$) tvori $3$ vezi; edini sosed je drugi dušik, zato so vse tri med njima: trojna vez. Ostaneta mu $5 - 3 = 2$ elektrona, to je $1$ nevezni par: ${:}\mathrm{N}{\equiv}\mathrm{N}{:}$. Ob vsakem atomu: $3 + 1 = 4$ pari, $3 \cdot 2 + 1 \cdot 2 = 8$ elektronov.
- Snovi iz molekul imajo pogosto nizko tališče in vrelišče.

## Drugače: Kot zgodba

Na igrišču stojita dva atoma klora, Klemen in Klara. Vsak ima sedem zunanjih elektronov in vsak bi rad imel osem. Klemen predlaga: »Daj mi enega svojega.« Klara se smeji: »Potem bi imela jaz šest. Raje ti daj meni.« Tako bi lahko stala do večera.

Tedaj pride trener in reče: »Vsak naj da en elektron na sredo. Ta par bo vajin skupni.« Zdaj Klemen šteje svojih šest in še dva na sredi, kar je osem. Klara šteje enako, tudi osem. Nihče ni ničesar izgubil.

Ker oba držita isti par, ne moreta narazen. Postala sta molekula $\mathrm{Cl_2}$. Ko na igrišče prideta dva atoma dušika, ki jima manjkajo po trije elektroni, trener reče: »Vidva bosta na sredo dala po tri.« Nastane trojna vez.

## Drugače: Korak za korakom s številkami

Postopek za Lewisovo formulo na primeru metana $\mathrm{CH_4}$ (glavne sestavine zemeljskega plina):

1. Zunanji elektroni: C $z = 4$, H $z = 1$.
2. Vezi: C $v = 8 - 4 = 4$, H $v = 2 - 1 = 1$.
3. V sredino gre atom z največ vezmi, ogljik. Štirje vodiki se vežejo nanj, vsak z eno črtico.
4. Ogljik za vezi porabi vse štiri elektrone: $4 - 4 = 0$, nevezni pari ne ostanejo.
5. Preverba ogljika: $4 \cdot 2 = 8$. Vsak vodik: $2$.
6. Vseh zunanjih elektronov v molekuli je $4 + 4 \cdot 1 = 8$, to so ravno štirje vezni pari.

:::risba molekula
opis: Strukturna formula metana: atom ogljika C v sredini, nanj so s po eno črtico (enojno vezjo) vezani štirje atomi vodika H, zgoraj, spodaj, levo in desno.
---
      H
      |
  H – C – H
      |
      H
:::

## Preveri se

? Med tekom piješ vodo iz bidona. Kaj drži skupaj atom kisika in atoma vodika v molekuli vode?
- Privlak med ioni $\mathrm{H^+}$ in $\mathrm{O^{2-}}$.
~ Ione tvorita kovina in nekovina. Vodik in kisik sta nekovini, zato ionov ne tvorita.
+ Skupni elektronski pari med kisikom in vodikoma.
- Kisik odda elektrone vodikoma.
~ Kisik ima šest zunanjih elektronov in bi jih raje sprejel, kot oddal. Elektrone si delita.
> V vodi sta dve kovalentni vezi: kisik si z vsakim vodikom deli en elektronski par.

? Razvrsti molekule po številu skupnih elektronskih parov med atomoma, od najmanj do največ: $\mathrm{N_2}$, $\mathrm{H_2}$, $\mathrm{O_2}$.
- $\mathrm{H_2} < \mathrm{N_2} < \mathrm{O_2}$
~ Več zunanjih elektronov ne pomeni več vezi. Šteje, koliko jih manjka do osmih: dušiku tri.
- Vse imajo enako, ker sta v vsaki dva atoma.
~ Indeks pove število atomov, ne vrste vezi. Vez določi $v = 8 - z$.
+ $\mathrm{H_2} < \mathrm{O_2} < \mathrm{N_2}$
> Vodik tvori $1$ vez, kisik $8 - 6 = 2$, dušik $8 - 5 = 3$: enojna, dvojna in trojna vez.

? Kaj bi se zgodilo, če bi v molekuli klora en atom drugemu oddal elektron?
- Oba atoma bi imela osem zunanjih elektronov.
~ Osem bi jih imel le atom, ki elektron sprejme. Atom, ki ga odda, bi jih imel šest.
+ En atom bi imel osem zunanjih elektronov, drugi le šest, zato to ni ugodno.
- Nastala bi trdna ionska spojina s klorom.
~ Ionska vez nastane med kovino in nekovino. Klor nima kovinskega partnerja, ki bi rad oddal elektron.
> Pri oddaji bi se en atom od polne lupine oddaljil. S skupnim parom oba štejeta $6 + 2 = 8$.

? Koliko neveznih (prostih) elektronskih parov je v Lewisovi formuli molekule vode?
- $0$
~ Tako dobiš, če narišeš le črtice. Kisik pa ima po dveh vezeh še štiri elektrone.
+ $2$
- $4$
~ Prešteti so vsi pari ob kisiku. Dva od njih sta vezna (črtici do vodikov).
> Kisik ima $6$ zunanjih elektronov, dva porabi za vezi, ostanejo $4$: dva nevezna para.

? Koliko zunanjih elektronov je skupaj v vseh atomih molekule $\mathrm{CO_2}$?
- $10$
~ Prištet je le en atom kisika. V molekuli sta dva.
+ $16$
- $24$
~ To so trije okteti, $3 \cdot 8$. Elektroni v skupnih parih bi bili šteti dvakrat.
> Ogljik ima $4$, vsak kisik $6$: $4 + 2 \cdot 6 = 16$. To je osem parov: štirje vezni in štirje nevezni.

:::simboli
v | število vezi atoma | v = 8 - z | – | za vodik $v = 2 - z$
z | število zunanjih elektronov | | – | iz skupine periodnega sistema
:::
