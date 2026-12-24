---
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Tole bi lahko bilo prvo vprašanje na izpitu. Trije vzorci bakterijske kulture imajo izmerjeno optično gostoto (OD), spodaj je še začetek gena. Kaj izpiše program?

```python
od = [0.42, 0.15, 0.87]
druga = od
tretja = od[:]
od.sort()
dna = "atg"
dna.upper()
print(druga[0], tretja[0], dna)
```

Spremenljivk `druga` in `tretja` do izpisa nihče ne omeni več, pa se ena od njiju vseeno spremeni. Niz `dna` dobi ukaz za velike črke, a ga na videz presliši. Napiši svojo napoved na list; v Primeru 4 jo boš preveril.

Zaporedja podatkov so povsod: baze v DNA, odčitki spektrofotometra, vzorci napetosti. Python jih hrani v **seznamih** in **nizih**.

## Razlaga

### Staro in novo: niz ob seznamu

Niz že poznaš: `"ATGGC"` je pet znakov v določenem vrstnem redu. Seznam je zaporedje v oglatih oklepajih, le da so v njem lahko poljubne vrednosti: `[0.42, 0.15, 0.87]`, tudi mešane ali spet seznami.

**Definicija.** *Niz* (tip `str`) je končno zaporedje znakov. *Seznam* (tip `list`) je končno zaporedje poljubnih vrednosti, ki jim rečemo **elementi**. Število elementov je **dolžina** $n$, vrne jo `len(s)`. Prazna sta `""` in `[]`.

Oba stikaš s `+`, ponavljaš z `*` in preiskuješ z `in`:

| | Niz | Seznam |
|---|---|---|
| `+` | `"AT" + "G"` | `[1, 2] + [3]` |
| `*` | `"A" * 3` | `[0] * 3` |
| `in` | `"TG" in "ATG"` | `2 in [1, 2]` |

Rezultati so po vrsti `"ATG"` in `[1, 2, 3]`, `"AAA"` in `[0, 0, 0]`, nazadnje obakrat `True`. Pozor: `in` pri nizu išče podniz, pri seznamu en sam element.

### Indeksi

**Pravilo.** Element na mestu $i$ dobiš s `s[i]`. Prvi ima indeks $0$, zadnji $n - 1$. Negativni indeks šteje od konca: `s[-k]` je isto kot `s[n - k]` za $1 \le k \le n$. Vsak indeks zunaj $-n, \dots, n - 1$ sproži napako `IndexError`.

:::risba skica
opis: Pet predalov z znaki niza ATGGC. Nad predali so indeksi 0, 1, 2, 3, 4, pod njimi negativni indeksi −5, −4, −3, −2, −1. Posebej označeni so srednji predali z indeksi 1, 2 in 3, torej TGG, rezina s[1:4].
območje: -1,7; -0,8 .. 5,2; 1,8
enota: 42
pravokotnik: 0; 0 .. 1; 1
pravokotnik: 1; 0 .. 2; 1 | modra
pravokotnik: 2; 0 .. 3; 1 | modra
pravokotnik: 3; 0 .. 4; 1 | modra
pravokotnik: 4; 0 .. 5; 1
napis: 0,5; 0,5 | A | sredina
napis: 1,5; 0,5 | T | sredina
napis: 2,5; 0,5 | G | sredina
napis: 3,5; 0,5 | G | sredina
napis: 4,5; 0,5 | C | sredina
napis: 0,5; 1,35 | 0 | sredina
napis: 1,5; 1,35 | 1 | sredina
napis: 2,5; 1,35 | 2 | sredina
napis: 3,5; 1,35 | 3 | sredina
napis: 4,5; 1,35 | 4 | sredina
napis: 0,5; -0,4 | −5 | sredina
napis: 1,5; -0,4 | −4 | sredina
napis: 2,5; -0,4 | −3 | sredina
napis: 3,5; -0,4 | −2 | sredina
napis: 4,5; -0,4 | −1 | sredina
napis: -0,9; 1,35 | indeks | sredina
napis: -0,9; -0,4 | od konca | sredina
podnapis: Niz s = "ATGGC"; srednji trije predali so rezina s[1:4]
:::

Za `s = "ATGGC"` je torej `s[0]` enako `"A"`, `s[-1]` enako `"C"`, `s[5]` pa napaka: šestega predala ni. Pri seznamu seznamov indeksiraš dvakrat: `m[1][2]` je tretji element druge vrstice.

### Rezine

Indeks vrne en element, **rezina** pa novo zaporedje istega tipa.

**Definicija.** Naj bo $0 \le a \le b \le n$. Rezina `s[a:b]` vsebuje elemente z indeksi $a, a + 1, \dots, b - 1$. Začetek je vključen, konec ni, enako kot pri `range(a, b)`. Dolžina rezine je zato $b - a$.

Izpuščeni meji pomenita začetek oziroma konec: `s[:2]` je `"AT"`, `s[2:]` je `"GGC"`. Tretje število je korak: `s[::2]` vzame vsak drugi znak (`"AGC"`), `s[::-1]` pa zaporedje obrne (`"CGGTA"`). Negativni meji se najprej prišteje $n$, zato je `s[-2:]` zadnji par, `"GC"`.

:::premisli
Klic `s[7]` pri `s = "ATGGC"` sproži napako. Kaj pričakuješ od `s[2:7]` in kaj od `s[7:9]`? Napovej, nato poženi.
---
Napake ni. Python meje rezine prireže na območje od $0$ do $n$: `s[2:7]` je `"GGC"`, `s[7:9]` pa prazen niz `""`. Indeks zahteva določen element, zato mora ta obstajati; rezina vrne, kar je med mejama, tudi nič. Prekratka rezina te zato ne opozori na napako v podatkih.
:::

Meji si predstavljaj kot reza **med** predali: rez $a$ je levo od predala $a$, rez $b$ levo od predala $b$. Napovej, kaj ostane med njima, če zamenjata vrstni red ($a > b$) in če $b$ potisneš čez konec niza. Nato ju premakni.

:::skica rezina/meji
opis: Interaktivna skica. Niz ATGGC v petih predalih in reza a = 1 in b = 4 med predali; med njima je rezina s[1:4], torej TGG, dolžine 3. Učenec reza premika od 0 do 7: čez konec Python mejo prireže na 5, pri a, ki ni manjši od b, je rezina prazna.
:::

**Trditev.** Za vsak $k$ z $0 \le k \le n$ velja `s[:k] + s[k:] == s`.

**Dokaz.** Prva rezina ima elemente z indeksi $0, \dots, k - 1$, druga $k, \dots, n - 1$. Vsak indeks se pojavi natanko enkrat in vrstni red ostane. $\square$ Prav zato je izključena desna meja priročna: sosednji rezini se stikata brez prekrivanja.

### Spremenljivo proti nespremenljivemu

Doslej sta bila tipa skoraj dvojčka. Ločita se tu:

```python
od = [0.42, 0.15, 0.87]
od[1] = 0.51          # od je zdaj [0.42, 0.51, 0.87]
dna = "ATGGC"
# dna[1] = "C"        # TypeError
dna = dna[:1] + "C" + dna[2:]   # nov niz "ACGGC"
```

Seznam je **spremenljiv**: element lahko zamenjaš v istem objektu. Niz je **nespremenljiv**: »popravek« vedno pomeni nov niz.

Prirejanje `druga = od` seznama **ne prepiše**. Ime je le nalepka, zato po tej vrstici dve imeni kažeta na isti seznam in sprememba prek enega je vidna prek drugega. Pravo kopijo naredi rezina `od[:]` ali `od.copy()`. Kopija je plitva: elementi, ki so sami seznami, ostanejo skupni.

### Metode

**Metoda** je ukaz, ki pripada vrednosti; pokličeš jo s piko: `od.append(0.33)`. Isto ločevanje določa, kako metode delujejo:

| | Niz | Seznam |
|---|---|---|
| učinek | nov niz | spremeni seznam |
| vrne | rezultat | `None` |
| raba | `t = s.upper()` | `a.sort()` |

Tako delujejo tudi `append`, `insert`, `remove` in `reverse`; izjema je `pop`, ki seznam spremeni in vrne odstranjeni element. Metode `count`, `index` in `copy` seznam le preberejo in vrnejo rezultat.

Najpogostejše metode nizov: `upper`, `lower`, `replace(staro, novo)`, `strip` (odreže presledke in prelome na robovih), `find(podniz)` (prvi indeks ali $-1$), `split(ločilo)` (niz v seznam nizov) in `ločilo.join(seznam)` (obratno).

Pri seznamih `append(x)` doda na konec, `insert(i, x)` pred mesto $i$, `pop(i)` odstrani element na mestu $i$ (brez argumenta zadnjega), `remove(x)` pa prvo pojavitev. Metodi `count(x)` in `index(x)` imata oba tipa. Nov urejen seznam brez spremembe starega da funkcija `sorted(a)`.

```python
zapis = "0.42;0.15;0.87"
deli = zapis.split(";")      # ['0.42', '0.15', '0.87']
print("-".join(["ATG", "GCA"]))   # ATG-GCA
```

Elementi v `deli` so še nizi; za računanje potrebuješ `float`.

### Iteracija

Po zaporedju se sprehodiš na tri načine. Izbereš jih po tem, ali potrebuješ element, mesto ali oboje:

```python
for b in "ATG":              # elementi
    print(b)
for i in range(len(od)):     # mesta; seznam lahko spreminjaš
    od[i] = od[i] * 2
for i, x in enumerate(od):   # oboje
    print(i, x)
```

V prvi obliki prirejanje `x = x * 2` seznama ne bi spremenilo: `x` je le nalepka na elementu.

:::premisli
Iz seznama želiš odstraniti soda števila:

`a = [2, 4, 5, 6]`, nato `for x in a:` in v telesu `if x % 2 == 0: a.remove(x)`.

Kaj ostane v `a`?
---
Ostane `[4, 5]`. Zanka si zapomni **mesto**, ne elementa. Ko odstrani $2$, se vsi premaknejo v levo; $4$ pride na mesto $0$, zanka pa nadaljuje na mestu $1$ in jo preskoči. Med sprehodom seznama ne krajšaj: gradi nov seznam z `append` ali se sprehajaj po kopiji `a[:]`.
:::

### Iskanje

**Zaporedno iskanje** pregleda elemente po vrsti in se ustavi pri prvem ujemanju:

```python
a = [120, 200, 310, 450, 780]
x = 450
mesto = -1
for i in range(len(a)):
    if a[i] == x:
        mesto = i
        break
print(mesto)    # 3
```

Deluje na vsakem seznamu in v najslabšem primeru opravi $n$ primerjav. Če je seznam **urejen naraščajoče**, gre bistveno hitreje. **Dvojiško iskanje** (bisekcija) pogleda srednji element in zavrže polovico:

```python
L, D = 0, len(a) - 1
mesto = -1
while L <= D:
    s = (L + D) // 2
    if a[s] == x:
        mesto = s
        break
    if a[s] < x:
        L = s + 1
    else:
        D = s - 1
print(mesto)    # 3
```

*Invarianta* je lastnost, ki ostane resnična po vsakem obhodu zanke. Tu se glasi: če je `x` v seznamu, je na enem od mest od `L` do `D`. Ko je `a[s] < x`, so zaradi urejenosti premajhni tudi vsi levo od `s`, zato jih smemo izpustiti; drugi primer je simetričen. Zanka naredi največ $\lfloor \log_2 n\rfloor + 1$ obhodov (dokaz je v Nalogi 2).

### Urejanje z izbiranjem

Kako bi po velikosti zložil epruvete? Poiščeš najmanjšo in jo daš na prvo mesto, med preostalimi spet najmanjšo na drugo in tako naprej.

```python
a = [5, 3, 8, 1]
n = len(a)
for i in range(n - 1):
    m = i                          # mesto najmanjšega doslej
    for j in range(i + 1, n):
        if a[j] < a[m]:
            m = j
    a[i], a[m] = a[m], a[i]        # zamenjava
print(a)    # [1, 3, 5, 8]
```

Zadnja vrstica telesa najprej izračuna obe desni vrednosti in ju šele nato priredi, zato pomožna spremenljivka ni potrebna. Seznam gre skozi stanja `[1, 3, 8, 5]`, `[1, 3, 8, 5]`, `[1, 3, 5, 8]`.

**Trditev.** Za elemente, ki so med seboj primerljivi, je seznam po koncu urejen naraščajoče. Opravljenih je $\frac{n(n - 1)}{2}$ primerjav elementov.

**Dokaz.** Invarianta: po obhodu s števcem $i$ so na mestih $0, \dots, i$ najmanjši elementi seznama, urejeni naraščajoče. V obhodu $i$ notranja zanka najde najmanjšega med elementi na mestih $i, \dots, n - 1$. Ta ni manjši od prejšnjih, ker so bili ti že prej izbrani kot najmanjši; ko pride na mesto $i$, trditev velja tudi za $i$. Zamenjava elemente le premeša, zato se noben ne izgubi. Po obhodu $n - 2$ je urejenih prvih $n - 1$ mest, zadnji element pa je največji. Notranja zanka naredi po vrsti $n - 1, n - 2, \dots, 1$ primerjav, njihova vsota je $\frac{n(n-1)}{2}$. $\square$

Dvakrat daljši seznam zato pomeni približno štirikrat več dela. V praksi uporabiš hitrejši `a.sort()`.

## Rešeni primeri

### Primer 1 (lažji): beremo gen

Dan je niz `dna = "ATGGCATTCTAA"`. Določi dolžino, zadnjo bazo, drugi kodon (trojico baz), zadnji kodon in obrnjeno zaporedje.

**Podatki:** `dna = "ATGGCATTCTAA"`, kodon ima $3$ baze
**Iščemo:** `len(dna)`, zadnji znak, drugi in zadnji kodon, obrnjen niz

:::formula
kodon s številko $k$ ($k = 0, 1, \dots$) je `dna[3*k : 3*k + 3]`; obrnjeno `dna[::-1]`
:::

**Rešitev:**

1. Znakov je $12$, zato so indeksi od $0$ do $11$.
2. Zadnja baza: `dna[-1]` je `"A"`, isto kot `dna[11]`.
3. Drugi kodon ima $k = 1$, ker štejemo od $0$: `dna[3:6]` je `"GCA"`. Dolžina je $6 - 3 = 3$.
4. Zadnji kodon: `dna[-3:]` je `"TAA"`.
5. Obrnjeno: `dna[::-1]` je `"AATCTTACGGTA"`.
6. Odgovor: dolžina $12$, zadnja baza A, kodona GCA in TAA, obrnjeni niz AATCTTACGGTA.

### Primer 2: delež GC in kodoni

Za isti niz izračunaj delež baz G in C v odstotkih ter zaporedje razreži v seznam kodonov. Na katerem mestu v seznamu je `TAA`, stop kodon (trojica, ki konča zapis za beljakovino)?

**Podatki:** `dna = "ATGGCATTCTAA"`, $n = 12$
**Iščemo:** delež GC, seznam kodonov, mesto `"TAA"`

:::formula
delež $= \dfrac{n_G + n_C}{n} \cdot 100\,\%$; začetki kodonov `range(0, len(dna) - 2, 3)`
:::

**Rešitev:**

1. Štetje opravi metoda `count`, razrez pa zanka po začetkih kodonov:

```python
dna = "ATGGCATTCTAA"
gc = (dna.count("G") + dna.count("C")) / len(dna) * 100
kodoni = []
for i in range(0, len(dna) - 2, 3):
    kodoni.append(dna[i:i + 3])
print(round(gc, 1), kodoni, kodoni.index("TAA"))
```

2. G je na mestih $2$ in $3$, C na $4$ in $8$, torej $n_G + n_C = 2 + 2 = 4$.
3. Delež je $4/12 \cdot 100\,\% \approx 33{,}3\,\%$.
4. Vrednosti `i` so $0, 3, 6, 9$. Meja `len(dna) - 2` poskrbi, da pri dolžini, ki ni deljiva s $3$, ne dobimo nepopolnega kodona: rezina bi ga tiho vrnila.
5. Odgovor: program izpiše `33.3 ['ATG', 'GCA', 'TTC', 'TAA'] 3`; stop kodon je na mestu $3$.

### Primer 3 (težji): rangiranje kultur

Čitalnik mikroplošč vrne en sam niz `"K1:0.42;K2:0.87;K3:0.15;K4:0.66;K5:0.31"`. Večja OD pomeni gostejšo kulturo. Brez `sort` in `sorted` uredi kulture po padajoči OD, izpiši najgostejši dve in mediano (srednjo vrednost urejenega seznama) ter povej, koliko primerjav OD opravi urejanje.

**Podatki:** pet zapisov `ime:OD`, ločenih s `;`, vrednosti $0{,}42$; $0{,}87$; $0{,}15$; $0{,}66$; $0{,}31$
**Iščemo:** imeni najgostejših dveh, mediano, število primerjav

:::formula
`split(";")`, nato `split(":")`; urejanje z izbiranjem **največjega**; mediana pri lihem $n$ je element na mestu $\frac{n - 1}{2}$; primerjav je $\frac{n(n-1)}{2}$
:::

**Rešitev:**

1. Razčlenimo v dva vzporedna seznama; `float` je nujen, sicer bi primerjali besedila:

```python
zapis = "K1:0.42;K2:0.87;K3:0.15;K4:0.66;K5:0.31"
imena = []
od = []
for del_zapisa in zapis.split(";"):
    polji = del_zapisa.split(":")
    imena.append(polji[0])
    od.append(float(polji[1]))

n = len(od)
primerjav = 0
for i in range(n - 1):
    m = i
    for j in range(i + 1, n):
        primerjav += 1
        if od[j] > od[m]:
            m = j
    od[i], od[m] = od[m], od[i]
    imena[i], imena[m] = imena[m], imena[i]
print(imena[:2], od[n // 2], primerjav)
```

2. Za padajoči red je v pogoju `>`. Imena zamenjamo skupaj z vrednostmi, sicer bi se ločila od svojih meritev.
3. V vsaki vrstici je en obhod zunanje zanke (zamenjani mesti in seznam po njem):

| Mesti | `od` po zamenjavi |
|---|---|
| $0$, $1$ | `[0.87, 0.42, 0.15, 0.66, 0.31]` |
| $1$, $3$ | `[0.87, 0.66, 0.15, 0.42, 0.31]` |
| $2$, $3$ | `[0.87, 0.66, 0.42, 0.15, 0.31]` |
| $3$, $4$ | `[0.87, 0.66, 0.42, 0.31, 0.15]` |

4. Imena so na koncu `['K2', 'K4', 'K1', 'K5', 'K3']`.
5. Mediana je na mestu $(5 - 1)/2 = 2$: vrednost $0{,}42$.
6. Primerjav je $5 \cdot 4/2 = 10$.
7. Odgovor: izpis je `['K2', 'K4'] 0.42 10`.

### Primer 4 – zdaj ti: vprašanje z začetka

Vrni se k izpitnemu vprašanju: `od = [0.42, 0.15, 0.87]`, `druga = od`, `tretja = od[:]`, `od.sort()`, `dna = "atg"`, `dna.upper()`. Kaj izpiše `print(druga[0], tretja[0], dna)`?

**Podatki:** seznam `[0.42, 0.15, 0.87]`, niz `"atg"`, zgornjih šest ukazov
**Iščemo:** izpis

:::formula
`b = a` je drugo ime za isti seznam; `a[:]` je nov seznam; metoda niza vrne nov niz
:::

**Rešitev:**

1. Seznama sta dva: prvi ima imeni `od` in `druga`, drugi `tretja`.
2. `od.sort()` uredi prvega v `[0.15, 0.42, 0.87]`.
3. Zdaj ti: kaj torej vidi vsako od treh imen v `print`?

:::premisli
Zapiši izpis in ga primerjaj s svojo napovedjo.
---
`druga[0]` je $0{,}15$ (isti, urejeni seznam), `tretja[0]` je $0{,}42$ (kopija pred urejanjem). `dna.upper()` je izračunal `"ATG"`, a rezultata nismo shranili, zato `dna` ostane `"atg"`. Izpis: `0.15 0.42 atg`.
:::

## Pogoste napake

- **»Zadnji element je `s[len(s)]`.«** Štetje se začne pri $0$, zato je zadnji indeks $n - 1$. Uporabi `s[-1]`.
- **»`s[1:4]` vsebuje tudi mesto 4.«** Desna meja ni vključena; dolžina je $4 - 1 = 3$.
- **`a = a.sort()`.** Metoda uredi seznam in vrne `None`, zato s prirejanjem seznam izgubiš. Piši `a.sort()` ali `a = sorted(a)`.
- **`s.replace("T", "U")` brez prirejanja.** Niz je nespremenljiv; rezultat shrani: `s = s.replace("T", "U")`.
- **»`b = a` naredi kopijo.«** Naredi le drugo ime. Za ločen seznam uporabi `a[:]`.

## Povzetek

- **Indeksi** tečejo od $0$ do $n - 1$; `s[-1]` je zadnji element, indeks zunaj območja je `IndexError`.
- **Rezina** `s[a:b]` vzame mesta od $a$ do $b - 1$, je nova in ima pri $0 \le a \le b \le n$ dolžino $b - a$; `s[::-1]` zaporedje obrne.
- **Seznam** je spremenljiv, **niz** nespremenljiv.
- **Prirejanje** `b = a` je drugo ime za isti seznam; plitvo kopijo da `a[:]`.
- **Metode** nizov vrnejo nov niz; `sort` in `append` spremenita seznam in vrneta `None`.
- **Iteracija** po elementih, po mestih (`range(len(a))`) ali po obojem (`enumerate`); med njo seznama ne krajšaj.
- **Zaporedno iskanje** opravi do $n$ primerjav, **dvojiško** v urejenem seznamu do $\lfloor \log_2 n\rfloor + 1$ obhodov.
- **Urejanje z izbiranjem** opravi $\frac{n(n-1)}{2}$ primerjav.

## Za izpit

Znati moraš povedati:

- definicijo seznama, niza, indeksa in rezine ter dolžino rezine;
- razliko med spremenljivim in nespremenljivim tipom ter med drugim imenom in kopijo;
- katere metode vrnejo rezultat in katere spremenijo objekt;
- zaporedno in dvojiško iskanje, s pogojem urejenosti in invarianto;
- urejanje z izbiranjem z dokazom pravilnosti in številom primerjav.

### Naloga 1

Dva laboratorija sta dolžine istega nabora DNA-fragmentov (v baznih parih) oddala že urejene: `a = [120, 310, 450, 900]` in `b = [200, 310, 780]`. (a) Napiši program, ki ju z enim sprehodom zlije v urejen seznam `c`, brez `sort` in `sorted`. (b) Zapiši potek in število primerjav elementov. (c) Utemelji, da za neprazna seznama dolžin $n$ in $m$ primerjav nikoli ni več kot $n + m - 1$.

**Rešitev:**

1. (a) Najmanjši še neporabljeni element je vedno na začetku enega od ostankov, zato primerjamo le ta dva:

```python
a = [120, 310, 450, 900]
b = [200, 310, 780]
c = []
i = j = 0
while i < len(a) and j < len(b):
    if a[i] <= b[j]:
        c.append(a[i])
        i += 1
    else:
        c.append(b[j])
        j += 1
c = c + a[i:] + b[j:]
print(c)
```

2. (b) Primerjave: $120 \le 200$ → $120$; $310 > 200$ → $200$; $310 \le 310$ → $310$ iz `a`; $450 > 310$ → $310$ iz `b`; $450 \le 780$ → $450$; $900 > 780$ → $780$. Seznam `b` je porabljen, zanka se konča po $6$ primerjavah.
3. Rezina `a[3:]` prispeva še $900$, `b[3:]` je prazna.
4. Izpis: `[120, 200, 310, 310, 450, 780, 900]`.
5. (c) Vsaka primerjava doda v `c` natanko en element. Tik pred zadnjo primerjavo imata oba ostanka še vsaj po en element, dodamo pa enega. Vsaj en element zato pride v `c` brez primerjave, primerjav je največ $n + m - 1$. Tu je $4 + 3 - 1 = 6$, meja je dosežena.

### Naloga 2

Natančno navedi, kaj mora veljati za seznam, da smeš uporabiti dvojiško iskanje. Dokaži, da se zanka pri dolžini $n \ge 1$ izvede največ $(\lfloor \log_2 n\rfloor + 1)$-krat. Koliko obhodov je to za $n = 1000$?

**Rešitev:**

1. Pogoj: elementi so primerljivi in seznam je urejen naraščajoče (dovoljeni so enaki). Brez tega sklep »levo od `s` so vsi premajhni« ne velja.
2. Naj bo $r = D - L + 1$ število še možnih mest pred obhodom, $r \ge 1$. Če se iskanje v tem obhodu ne konča, ostanejo le mesta levo ali le mesta desno od $s = \lfloor (L + D)/2\rfloor$.
3. Levo je $s - L = \lfloor (r - 1)/2\rfloor$ mest, desno $D - s = \lfloor r/2\rfloor$. Ostane jih torej največ $\lfloor r/2\rfloor$.
4. Na začetku je $r = n$, po $t$ neuspešnih obhodih je torej $r \le n/2^t$.
5. Obhod s številko $t + 1$ se izvede le, če je $r \ge 1$, torej $2^t \le n$ oziroma $t \le \log_2 n$. Največji tak cel $t$ je $\lfloor \log_2 n\rfloor$, zato je obhodov največ $\lfloor \log_2 n\rfloor + 1$. $\square$
6. Za $n = 1000$ je $2^9 = 512 \le 1000 < 1024 = 2^{10}$, zato največ $9 + 1 = 10$ obhodov.

### Naloga 3

Kaj izpiše program? Utemelji vsak del izpisa in popravi prvo vrstico tako, da bosta vrstici tabele `m` neodvisni.

```python
m = [[0] * 3] * 2
m[0][1] = 5
r = m[:]
r[1] = [7, 7, 7]
s = "0,5;1,2"
d = s.split(";")
d[0] = d[0].replace(",", ".")
print(m, r, s, d)
```

**Rešitev:**

1. `[[0] * 3] * 2` ponovi **isti** notranji seznam, ne naredi dveh. Zato `m[0][1] = 5` vidimo v obeh vrsticah: `[[0, 5, 0], [0, 5, 0]]`.
2. `r = m[:]` je nov zunanji seznam z istima notranjima. Prirejanje `r[1] = …` zamenja element v `r`, `m` pa ostane; `r` je `[[0, 5, 0], [7, 7, 7]]`.
3. `split` in `replace` vrneta nove vrednosti, `s` se ne spremeni. V seznamu `d` smo zamenjali le prvi element: `['0.5', '1,2']`.
4. Izpis: `[[0, 5, 0], [0, 5, 0]] [[0, 5, 0], [7, 7, 7]] 0,5;1,2 ['0.5', '1,2']`.
5. Popravek: v vsakem obhodu ustvarimo novo vrstico.

```python
m = []
for i in range(2):
    m.append([0] * 3)
```

## Drugače: Na sliki

Imena so nalepke, seznami škatle:

:::risba skica
opis: Levo so tri imena: od, druga in tretja. Puščici od imen od in druga kažeta na isto zgornjo škatlo z vrednostmi 0,15; 0,42; 0,87. Puščica od imena tretja kaže na ločeno spodnjo škatlo z vrednostmi 0,42; 0,15; 0,87.
območje: -1,2; -0,3 .. 6,2; 4,2
enota: 39
pravokotnik: 2,4; 2,3 .. 6; 3,3 | modra
pravokotnik: 2,4; 0 .. 6; 1 | oranžna
napis: -0,2; 3,6 | od | sredina
napis: -0,2; 2 | druga | sredina
napis: -0,2; 0,5 | tretja | sredina
puščica: 0,6; 3,6 -> 2,3; 3 | | nad | siva
puščica: 0,6; 2 -> 2,3; 2,6 | | pod | siva
puščica: 0,6; 0,5 -> 2,3; 0,5 | | pod | siva
napis: 4,2; 2,8 | 0,15; 0,42; 0,87 | sredina
napis: 4,2; 0,5 | 0,42; 0,15; 0,87 | sredina
podnapis: Stanje po ukazu od.sort()
:::

- `druga = od` nalepi drugo ime na obstoječo škatlo.
- `tretja = od[:]` naredi novo škatlo in vanjo prepiše vsebino.
- `od.sort()` premeša vsebino zgornje škatle, zato to vidita obe njeni imeni.
- `od = [1, 2]` bi prestavil le nalepko `od`; `druga` bi ostala na stari škatli.

## Drugače: Uporaba v stroki

**Bioinformatika.** Zaporedja v zapisu FASTA so nizi, razdeljeni v vrstice. Program vsako vrstico očisti s `strip`, dele shrani z `append` in jih združi z `"".join(deli)`. Podnize dolžine $k$ (*k-mere*) dobi z rezinami `dna[i:i + k]`; v nizu dolžine $n \ge k$ jih je $n - k + 1$.

**Obdelava signalov.** Vzorci napetosti so seznam števil. Šum zgladi drseče povprečje: povprečje rezine petih vzorcev, ki jo premikamo za eno mesto.

**Laboratorijska avtomatizacija.** Mikroplošča z $96$ jamicami je seznam $8$ vrstic po $12$ vrednosti; jamica C5 je `plosca[2][4]`.

## Preveri se

? Stolpci kažejo seznam `a` (mesta od 0 do 4). Poženemo prvi obhod (`i = 0`) naraščajočega urejanja z izbiranjem. Kakšen je `a` po njem?
:::risba stolpci
opis: Pet stolpcev, elementi seznama a: na mestu 0 je 5, na mestu 1 je 3, na mestu 2 je 8, na mestu 3 je 1, na mestu 4 je 4.
stolpec: a[0] | 5
stolpec: a[1] | 3
stolpec: a[2] | 8
stolpec: a[3] | 1
stolpec: a[4] | 4
os: vrednost
korak: 1
:::
- `[1, 5, 3, 8, 4]`
~ Najmanjšega si vrinil na začetek in druge premaknil. Algoritem dva elementa zamenja: $5$ gre na mesto $3$.
- `[3, 5, 8, 1, 4]`
~ Zamenjal si s prvim manjšim, ki si ga srečal. Notranja zanka pregleda vse in si zapomni najmanjšega.
+ `[1, 3, 8, 5, 4]`
- `[1, 3, 4, 5, 8]`
~ To je seznam po koncu urejanja. En obhod na pravo mesto zanesljivo postavi le en element.
> Najmanjša vrednost $1$ je na mestu $3$; zamenja se s $5$ na mestu $0$, drugi trije ostanejo.

? Urejen seznam ima milijon oznak genov. Oceni, največ koliko obhodov naredi dvojiško iskanje.
= 20 | 1
~ 1000000 | Toliko primerjav potrebuje zaporedno iskanje v najslabšem primeru; dvojiško vsakič zavrže polovico.
~ 500000 | To je polovica seznama, kar ostane po prvem obhodu, ne število obhodov.
~ 6 | Uporabil si desetiški logaritem; seznam se vsakič razpolovi, zato je osnova $2$.
> Ker je $2^{10} \approx 10^3$, je $10^6 \approx 2^{20}$. Natančno: $\lfloor \log_2 10^6\rfloor + 1 = 19 + 1 = 20$.

? Po ukazih `rna = "AUG"` in `rna.replace("U", "T")` je `rna` še vedno `"AUG"`. Zakaj?
- Ker `replace` deluje le na seznamih.
~ Ravno obratno: `replace` je metoda nizov, seznam je nima.
+ Ker je niz nespremenljiv: metoda vrne nov niz, ki ga nismo shranili.
- Ker `replace` zamenja le prvo pojavitev, ta pa je na mestu 1.
~ `replace` zamenja vse pojavitve; mesto pri tem nima vloge.
- Ker metoda vrne `None`.
~ To velja za `sort` in `append` pri seznamih. `replace` vrne niz `"ATG"`.
> Pravilno je `rna = rna.replace("U", "T")`.

? Z rezino niza `s = "GATTACA"` želiš dobiti `"TTA"`. Katera je prava?
- `s[3:5]`
~ Štel si od $1$. Mesti $3$ in $4$ sta `"TA"`.
- `s[2:4]`
~ Desno mejo si štel za vključeno; dobiš le `"TT"`.
+ `s[2:5]`
- `s[-4:-1]`
~ To so mesta $3$, $4$, $5$, torej `"TAC"`.
> `"TTA"` je na mestih $2$, $3$ in $4$; konec ni vključen, zato je meja $5$.

? Program meri napetost: `u = [3.2, 3.4, 3.1]`, `varnostna = u`, `u.append(3.3)`, `u.pop(0)`, `u.append(3.5)`. Koliko je `len(varnostna)`?
= 4
~ 3 | Vrstica `varnostna = u` ni kopija; ime kaže na isti seznam, ki se je spremenil.
~ 5 | Pozabil si, da `pop(0)` en element odstrani.
> Obe imeni kažeta na isti seznam: $3 + 1 - 1 + 1 = 4$ elementi. Varnostna kopija bi bila `u[:]`.

:::simboli
n | dolžina zaporedja | | | vrne jo `len`
n_G | število baz G | | – |
n_C | število baz C | | – |
k | celo število: številka kodona, mesto reza ali dolžina podniza | | | kodone štejemo od 0
a | začetna meja rezine | | | vključena
b | končna meja rezine | | | ni vključena
i | indeks (mesto) | | | od 0 do $n - 1$
:::

<<RACUN
vrednost: 4/12*100 | 33.3
enako: 5*4/2 | 10
enako: (5-1)/2 | 2
enako: 4+3-1 | 6
enako: 2^9 | 512
enako: 2^10 | 1024
enako: 3+1-1+1 | 4
enako: 2^19 | 524288
enako: 2^20 | 1048576
>>
