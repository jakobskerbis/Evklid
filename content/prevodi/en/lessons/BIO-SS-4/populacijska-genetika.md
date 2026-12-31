---
izvirnik: cd9a977d5fa6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On your phone you have a playlist of $1000$ songs, $300$ of them rock songs. You turn on shuffle and listen all day. The order keeps changing, but the fraction of rock on the playlist stays $30\,\%$. On a short bus ride you hear only $10$ songs. Among them there may be just one rock song, or as many as six.

Now take a pack of cards and shuffle it. After shuffling, $13$ of the $52$ cards are still hearts. But when you deal five cards, a player may have no hearts or four.

Both examples hide the same idea. Shuffling changes the combinations but not the fractions in the whole pack. A small sample, however, can differ greatly from the whole. Exactly this happens with alleles in a population: meiosis and fertilisation shuffle them into new genotypes, but their fraction stays the same until something changes it. With this knowledge a doctor estimates how many people are carriers of a disease, and a conservationist whether a small population is endangered.

## Razlaga

**A bag of alleles.** A population is made up of individuals of the same species in the same area that breed with one another. Let us look at one gene with the alleles $A$ (dominant) and $a$ (recessive). Each individual has two alleles. If we tipped all the alleles of all the individuals into one bag, we would get the population's **gene pool**.

Take ten individuals:

| Genotype | Individuals | Alleles $A$ | Alleles $a$ |
|---|---|---|---|
| $AA$ | $5$ | $10$ | $0$ |
| $Aa$ | $4$ | $4$ | $4$ |
| $aa$ | $1$ | $0$ | $2$ |
| total | $10$ | $14$ | $6$ |

There are $20$ alleles in the bag, $14$ of them $A$ alleles. The fraction of the allele $A$ is $\frac{14}{20} = 0.7$, and the fraction of the allele $a$ is $\frac{6}{20} = 0.3$. We call these fractions the **allele frequencies**. The genotype frequency, on the other hand, is the fraction of individuals with a given genotype; for $AA$ here it is $\frac{5}{10} = 0.5$.

**The square of random mating.** Random mating is like drawing one allele blindly from a bag of eggs and one from a bag of sperm. Draw a square with side $1$. Divide the top side in the ratio $0.7 : 0.3$ for eggs, and the left side in the same way for sperm. The area of each field is the probability of that genotype in the offspring.

:::risba skica
opis: A square with side 1. At the top are eggs A with fraction 0.7 and a with fraction 0.3; on the left are sperm A and a with the same fractions. Fields: AA 0.49 top left, Aa 0.21 top right, Aa 0.21 bottom left, aa 0.09 bottom right.
območje: -2; -1 .. 11; 12
enota: 22
pravokotnik: 0; 3 .. 7; 10 | modra | ozadje
pravokotnik: 7; 3 .. 10; 10 | zelena | ozadje
pravokotnik: 0; 0 .. 7; 3 | zelena | ozadje
pravokotnik: 7; 0 .. 10; 3 | oranžna | ozadje
napis: 3,5; 11 | A (0,7) | sredina
napis: 8,5; 11 | a (0,3) | sredina
napis: -1; 6,5 | A | sredina
napis: -1; 1,5 | a | sredina
napis: 3,5; 6,5 | AA 0.49 | sredina | debelo
napis: 8,5; 6,5 | Aa 0.21 | sredina
napis: 3,5; 1,5 | Aa 0.21 | sredina
napis: 8,5; 1,5 | aa 0.09 | sredina
podnapis: Eggs at the top, sperm on the left; the area of a field is the genotype's fraction.
:::

From the picture we read: $49\,\%$ of the offspring are $AA$, $Aa$ appears twice with $21\,\%$, $42\,\%$ in total, and $aa$ makes up $9\,\%$. In our group of ten, $AA$ made up $50\,\%$, $Aa$ $40\,\%$ and $aa$ $10\,\%$, so almost the same.

:::premisli
A population has only $AA$ and $aa$ individuals, half of each, and no heterozygotes. What will the genotypes be after one generation of random mating? Make a prediction using the square.
---
Half of the alleles are $A$, so we divide the square in half: $25\,\%$ $AA$, $50\,\%$ $Aa$, $25\,\%$ $aa$. The genotypes changed greatly in one generation, but the allele frequency stayed $0.5$.
:::

**The rule.** In the offspring from the square we count the alleles again: in the $49\,\%$ $AA$ and in half of the $42\,\%$ $Aa$ there are $0.49 + 0.21 = 0.7$ alleles $A$. The frequency has not changed, and it will not change in the following generations either. Now let us write the picture in symbols. We denote the frequency of the allele $A$ by $p$ and of the allele $a$ by $q$:

$$p + q = 1$$

The frequencies of the genotypes $AA$, $Aa$ and $aa$ are $p^2$, $2pq$ and $q^2$, and their sum is $p^2 + 2pq + q^2 = (p + q)^2 = 1$, because $p + q = 1$.

This is **Hardy–Weinberg equilibrium**: in an ideal population the allele frequencies do not change from generation to generation, and after one generation of random mating the genotype frequencies are $p^2$, $2pq$, $q^2$. The equilibrium holds for any $p$, not only for $0.5$.

**Five conditions and five factors.** An ideal population is very large, mating is random, and there are no mutations, no migration and no natural selection. Each condition broken is an **evolutionary factor**: it changes the gene pool. Evolution is, after all, a change in allele frequencies in a population over generations.

| Factor | What it does | Example |
|---|---|---|
| mutations | bring new alleles, very slowly | a new allele for colour |
| natural selection | increases the fraction of alleles that improve survival and reproduction | bacterial resistance to an antibiotic |
| genetic drift | randomly changes $p$ in a small population | an island with $20$ individuals |
| gene flow | migration brings in or takes away alleles | immigrant wolves |
| non-random mating | more homozygotes; selective mating also changes allele frequencies | inbreeding, females choosing singers |

Genetic drift is like the bus ride with ten songs: in a small sample the deviation is large. Two special cases are the **founder effect** (a population is founded by a few individuals) and the **bottleneck** (a population shrinks because of a disaster).

In the simulation below, “Hardy–Weinberg equilibrium”, choose $N = 20$ and click “10 generations” a few times. Then choose $N = 1000$. Notice that $p$ fluctuates wildly in a small population and an allele can be lost, while in a large one it stays almost constant. Then also switch on selection against $aa$ and watch how slowly $q$ falls when the allele is rare.

:::premisli
Why does a harmful recessive allele not disappear, even if $aa$ individuals have no offspring? Use $q = 0.1$ to help you.
---
At $q = 0.1$, $aa$ makes up only $q^2 = 0.01$, but heterozygotes make up $2pq = 0.18$. So for every $100$ individuals there are $18$ heterozygotes with $18$ alleles $a$ and one $aa$ individual with $2$ alleles $a$. As many as $\frac{18}{20} = 0.9$ of the alleles $a$ are hidden in heterozygotes, on which selection does not act.
:::

**Acclimatisation and adaptation.** After three weeks at $4000\,\mathrm{m}$ a mountaineer makes more red blood cells. This is **acclimatisation**: the adjustment of an individual during its lifetime, without a change in genes. It is not inherited and disappears when the mountaineer returns to the valley. Tibetans, however, are born with an allele of the EPAS1 gene that helps them live at altitude without excessive thickening of the blood. This is **adaptation**: a heritable trait of a population that has spread by natural selection over many generations. Adaptation changes allele frequencies, acclimatisation does not.

## Rešeni primeri

### Example 1: allele frequencies in canaries

A breeding station for singing canaries has $500$ birds. The gene for feather colour has the alleles $A$ and $a$. There are $180$ genotypes $AA$, $240$ genotypes $Aa$ and $80$ genotypes $aa$. What are $p$ and $q$?

**Podatki:** $N = 500$, $N_{AA} = 180$, $N_{Aa} = 240$, $N_{aa} = 80$
**Iščemo:** the allele frequencies $p$ and $q$

:::formula
$p = \dfrac{2N_{AA} + N_{Aa}}{2N}$, $q = 1 - p$
:::

**Rešitev:**

1. The total number of alleles is $2N = 2 \cdot 500 = 1000$, because each bird has two.
2. Alleles $A$: a homozygote has two, a heterozygote one, so $2 \cdot 180 + 240 = 600$.
3. $p = \dfrac{600}{1000} = 0.6$.
4. $q = 1 - 0.6 = 0.4$.
5. Answer: $p = 0.6$ and $q = 0.4$.

### Example 2: how many people are carriers of deafness

Suppose that in a population in equilibrium one child in $2500$ is born deaf because of a recessive allele $a$ of the gene for a protein in the inner ear. What fraction of people are carriers ($Aa$)? How many carriers are there among $1000$ people at a concert?

**Podatki:** $q^2 = \frac{1}{2500}$, population in equilibrium, $1000$ people at the concert
**Iščemo:** the fraction of carriers $2pq$ and their number

:::formula
$q = \sqrt{q^2}$, $p = 1 - q$, fraction of heterozygotes $2pq$
:::

**Rešitev:**

1. Deaf people are $aa$ and their fraction is $q^2$, so $q = \sqrt{\dfrac{1}{2500}} = 0.02$.
2. $p = 1 - 0.02 = 0.98$.
3. $2pq = 2 \cdot 0.98 \cdot 0.02 = 0.0392$, which is approximately $3.9\,\%$.
4. Among $1000$ people at the concert: $0.0392 \cdot 1000 = 39.2$, about $39$ carriers.
5. Answer: approximately every 25th person is a carrier. Carriers hear well, but there are $\dfrac{0.0392}{0.0004} = 98$ times more of them than people who are deaf because of this allele (the fraction of deaf people is $q^2 = \frac{1}{2500} = 0.0004$).

### Example 3: an island with few heterozygotes

An island is home to $100$ chaffinches that sing the same song dialect. The gene for beak colour: $AA$ $70$, $Aa$ $20$, $aa$ $10$. Is the population in Hardy–Weinberg equilibrium? Which factor could explain the difference?

**Podatki:** $N = 100$, $N_{AA} = 70$, $N_{Aa} = 20$, $N_{aa} = 10$
**Iščemo:** the expected number of each genotype at equilibrium and a comparison with the observed number

:::formula
$p = \dfrac{2N_{AA} + N_{Aa}}{2N}$, expected: $p^2 N$, $2pq N$, $q^2 N$
:::

**Rešitev:**

1. Alleles $A$: $2 \cdot 70 + 20 = 160$ out of $200$, so $p = \dfrac{160}{200} = 0.8$ and $q = 0.2$.
2. Expected $AA$: $0.8^2 \cdot 100 = 64$.
3. Now calculate the expected $Aa$ and $aa$, compare with the observed numbers and draw a conclusion.

:::premisli
What are the expected numbers of $Aa$ and $aa$, and what does the comparison tell us?
---
$Aa$: $2 \cdot 0.8 \cdot 0.2 \cdot 100 = 32$, $aa$: $0.2^2 \cdot 100 = 4$. Only $20$ heterozygotes are observed, and more homozygotes than expected. The population is not in equilibrium. Such a pattern results from inbreeding, which is common on a small island; because the population is small, genetic drift is at work too.
:::

## Pogoste napake

- **The dominant allele is supposedly more common.** Dominance tells us only which allele is expressed in a heterozygote. Frequency is determined by evolutionary factors. The allele for polydactyly (six fingers) is dominant but rare.
- **You take the fraction of the phenotype as $q$.** The fraction of recessive phenotypes is $q^2$, not $q$. For $q^2 = 0.09$, $q = 0.3$, not $0.09$.
- **The factor $2$ forgotten for heterozygotes.** A heterozygote arises in two ways ($A$ from the mother or from the father), so it is $2pq$, not $pq$.
- **Alleles are counted as individuals.** Each individual has two alleles, so you divide by $2N$, while a heterozygote contributes only one allele $A$.
- **Acclimatisation is inherited.** A mountaineer's children do not get more red blood cells because their father climbed mountains. Acquired traits are not inherited; adaptation arises only by selection among heritable variants.

## Povzetek

- The gene pool is all the alleles of a population; $p$ and $q$ are the allele frequencies, $p + q = 1$.
- Allele frequency from the numbers of individuals: $p = \dfrac{2N_{AA} + N_{Aa}}{2N}$.
- Hardy–Weinberg equilibrium: in an ideal population $p$ and $q$ do not change; the genotypes are $p^2$, $2pq$, $q^2$.
- Conditions: a large population, random mating, no mutations, migration or selection.
- Evolutionary factors (violations of the conditions): mutations, natural selection, genetic drift (founder effect, bottleneck), gene flow, non-random mating.
- From the fraction of the recessive phenotype: $q = \sqrt{q^2}$; there are many more carriers $2pq$ than affected people, so selection removes a rare recessive allele slowly.
- Acclimatisation: a non-heritable adjustment of an individual. Adaptation: a heritable adjustment of a population by natural selection.

## Drugače: Z analogijo

Imagine a radio station that every week plays songs drawn at random from the previous week's songs. The playlist is the gene pool, a song is an allele.

- A **big station** plays $1000$ songs a week. The share of each genre stays almost the same: this is equilibrium.
- A **small station** plays $10$ songs. After a few weeks some genre disappears completely by chance: genetic drift.
- An **editor** who prefers to play pop is natural selection: the share of pop grows from week to week.
- **Songs brought in by a guest DJ** are gene flow.
- A **new cover** of an old song is a mutation: rare, but it brings something new.
- **If you always play songs paired with the same song**, the combinations change but not necessarily the share of genres: non-random mating.

The analogy has its limits: a song does not have two copies, but an individual has two alleles.

## Drugače: Iz vsakdanjega življenja

- A **suntan** after the summer is acclimatisation; it disappears in winter. The darker skin of populations in the tropics is an adaptation that protects against UV light.
- **Calluses on a guitarist's fingers** are acclimatisation. The guitarist's child does not have them at birth.
- **Milk in adults:** most adults around the world digest lactose poorly. In Europe, however, an allele has spread that keeps the enzyme lactase. This is an adaptation to keeping livestock.
- **Carriers:** in Europe cystic fibrosis occurs in approximately one in $2500$ newborns, while approximately every 25th European is a carrier. The calculation is the same as in Example 2.

## Preveri se

? After half a year of practice a guitarist has hard skin on his fingertips. What do we call such a response?
- adaptation
~ Adaptation is heritable and arises by selection in a population over generations. Hard skin develops during one person's life.
+ acclimatisation
- mutation
~ A mutation is a change in DNA. Hard skin develops without a change in genes.
> The adjustment of an individual during its lifetime without a change in genes is acclimatisation; children do not inherit it.

? Order the populations from the one in which genetic drift changes $p$ most strongly to the one in which it does so most weakly: $2000$, $20$ and $200$ individuals.
+ $20$, $200$, $2000$
- $2000$, $200$, $20$
~ More individuals does not mean more chance. In a large sample the deviations even out.
- all three equally, because chance is the same everywhere
~ Chance is everywhere, but its effect on the fraction is much larger in a small sample, as with the $10$ songs on the bus.
> The smaller the population, the more the sample of alleles for the next generation differs from the whole.

? What happens to $q$ if, in a large population with $q = 0.1$, $aa$ individuals have no offspring for several generations?
- $q$ falls to $0$ in the very next generation.
~ Selection removes only the alleles in $aa$. Most alleles $a$ are in heterozygotes, which do have offspring.
- $q$ does not change, because the population is large.
~ A large population rules out genetic drift, but not natural selection.
+ $q$ decreases, but slowly, because most alleles $a$ are in heterozygotes.
> At $q = 0.1$, $90\,\%$ of the alleles $a$ are in heterozygotes, so selection against $aa$ removes only a small part in each generation.

? In a population in equilibrium $9\,\%$ of individuals have the recessive phenotype. What fraction are heterozygotes?
- $0.21$
~ This is $pq$; you forgot the factor $2$, because a heterozygote arises in two ways.
- $0.09$
~ This is $q^2$, the fraction of recessive homozygotes, not of heterozygotes.
+ $0.42$
- $0.49$
~ This is $p^2$, the fraction of dominant homozygotes.
> $q = \sqrt{0.09} = 0.3$ and $p = 0.7$, so $2pq = 2 \cdot 0.7 \cdot 0.3 = 0.42$.

? In a population of $100$ individuals there are $50$ $AA$, $30$ $Aa$ and $20$ $aa$. What is the frequency of the allele $A$?
- $0.5$
~ This is the fraction of $AA$ individuals, not of alleles. Take into account the alleles $A$ in heterozygotes too.
- $0.8$
~ This is the fraction of individuals with at least one $A$. A heterozygote has only one allele $A$ out of two.
+ $0.65$
- $0.35$
~ This is $q$, the frequency of the allele $a$.
> $p = \dfrac{2 \cdot 50 + 30}{200} = \dfrac{130}{200} = 0.65$.

<<RACUN
vrednost: 14/20 | 0.7
vrednost: 0.7^2 | 0.49
vrednost: 2*0.7*0.3 | 0.42
vrednost: 0.3^2 | 0.09
vrednost: (2*180+240)/1000 | 0.6
vrednost: sqrt(1/2500) | 0.02
vrednost: 2*0.98*0.02 | 0.0392
vrednost: 0.0392*1000 | 39.2
vrednost: 0.0392/0.0004 | 98
vrednost: (2*70+20)/200 | 0.8
vrednost: 0.8^2*100 | 64
vrednost: 2*0.8*0.2*100 | 32
vrednost: 0.2^2*100 | 4
vrednost: 2*0.9*0.1 | 0.18
vrednost: 18/(18+2) | 0.9
vrednost: sqrt(0.09) | 0.3
vrednost: (2*50+30)/200 | 0.65
>>

:::simboli
p | frequency of the allele $A$ | p = 1 - q | – | a number between 0 and 1
q | frequency of the allele $a$ | q = 1 - p | – | a number between 0 and 1
N | number of individuals in the population | | –
N_{AA} | number of $AA$ individuals | | –
N_{Aa} | number of $Aa$ individuals | | –
N_{aa} | number of $aa$ individuals | | –
:::
