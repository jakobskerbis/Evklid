---
izvirnik: 9804c036f790
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a handful of lentils or mung beans from the kitchen cupboard and soak them in water overnight. In the morning divide them between two plates with wet cotton wool. Put one plate on the windowsill and the other in a dark cupboard.

After five days compare the sprouts. Those from the window are green and sturdy. Those from the cupboard are pale yellow, thin and even longer. All the seeds are from the same bag and of the same variety, so they have the same instructions for leaf colour. The difference was made by light.

The puzzle from history is $160$ years old. In a monastery garden the monk Gregor Mendel crossed peas with yellow seeds and peas with green seeds. All the offspring had yellow seeds. But when he crossed these offspring with each other, green seeds appeared again among their seeds. Where had the green seeds been hiding for a whole generation?

Together, the sprouts and the peas show what genes decide about a plant, an animal or a person, and what the environment decides. Plant breeders use the same rules to develop new varieties of maize and tomatoes.

## Razlaga

**Gene and allele.** From the previous lesson you know that a gene is a section of DNA with the instructions for one protein. You also know that the chromosomes in body cells come in pairs: one chromosome of each pair is from the mother, the other from the father. So every gene is in the cell twice, at the same place on both chromosomes of the pair.

These two copies are not necessarily identical. Versions of the same gene are called **alleles**. The difference: the gene tells you *which trait* the instructions are about (the colour of a pea seed), the allele tells you *what* the instructions say (yellow or green).

**Homozygote and heterozygote.** We label alleles with letters, for example $A$ and $a$. An individual with two identical alleles ($AA$ or $aa$) is a **homozygote**. An individual with two different alleles ($Aa$) is a **heterozygote**.

**Dominant and recessive alleles.** What seeds does the heterozygote $Aa$ have? In peas they are yellow. An allele that shows even if it is present only once is **dominant**. We write it with a capital letter. An allele that shows only if the individual has it twice is **recessive** (hidden); we write it with a small letter. In peas the allele for yellow seeds, $A$, is dominant and the allele for green seeds, $a$, is recessive.

An important point: in a heterozygote the recessive allele does not disappear. It is in every cell; only its effect cannot be seen.

:::premisli
There is a yellow pea seed on a plate. Can you tell which alleles it has just by looking? What about a green seed?
---
Not for the yellow one: it can be $AA$ or $Aa$, since the dominant allele masks the recessive one. But a green seed is definitely $aa$, because the recessive trait shows only when there are two recessive alleles.
:::

**Genotype and phenotype.** The **genotype** is the record of the alleles that an individual has (for example $Aa$). The **phenotype** is the trait that we see or measure (a yellow seed). Two different genotypes can have the same phenotype:

| Genotype | Type | Phenotype |
|---|---|---|
| $AA$ | homozygote | yellow seed |
| $Aa$ | heterozygote | yellow seed |
| $aa$ | homozygote | green seed |

**Sex cells carry one allele.** Recall the difference between the two kinds of division. In mitosis a new cell gets both chromosomes of each pair, so both alleles. In meiosis only one chromosome of each pair goes into a sex cell, so only **one** allele does too. A plant $AA$ makes only sex cells with $A$. A plant $Aa$ makes half of its cells with $A$ and half with $a$. At fertilisation the alleles from two sex cells join into a pair again.

**Crosses.** In a **cross** we deliberately pollinate or mate two parents with known traits and observe the offspring. We label the parents $\mathrm{P}$, their offspring $\mathrm{F_1}$, and the offspring of $\mathrm{F_1}$ are labelled $\mathrm{F_2}$. We write all the possibilities in a **Punnett square**: the sex cells of one parent in a row, those of the other in a column, and their pairs in the boxes. For two heterozygotes $Aa \times Aa$:

|  | $A$ | $a$ |
|---|---|---|
| $A$ | $AA$ | $Aa$ |
| $a$ | $Aa$ | $aa$ |

Each box represents a quarter of the offspring. The genotypes are in the ratio $AA : Aa : aa = 1 : 2 : 1$, and the phenotypes in the ratio yellow : green $= 3 : 1$. In $\mathrm{F_2}$ Mendel counted $6022$ yellow and $2001$ green seeds, which is $\dfrac{6022}{2001} \approx 3.01$ yellow seeds for every green one.

In the simulation below (“Crosses: the Punnett square”) set both parents to $Aa$ and observe how many of the four boxes show the recessive phenotype. Then change one parent to $aa$: the share of recessive offspring rises to a half.

:::premisli
All the $\mathrm{F_1}$ plants had yellow seeds. Why did green seeds come back in $\mathrm{F_2}$?
---
The $\mathrm{F_1}$ plants were heterozygotes $Aa$. The allele $a$ was hidden in them, not lost. Half of their sex cells carry it; when two such cells meet, $aa$ is formed and the seed is green.
:::

**Incomplete dominance.** For some traits neither allele is dominant. If we cross four o'clock plants with red flowers and ones with white flowers, all the offspring are pink. In $\mathrm{F_2}$ we get red, pink and white flowers in the ratio $1 : 2 : 1$. Here the phenotype gives away the genotype: only a heterozygote has pink flowers. Try it out in the simulation “Incomplete dominance”.

**The effect of the environment.** Remember the sprouts from the window and from the cupboard: same genotype, different phenotype. The phenotype arises from the genotype *and* the environment (light, food, temperature, water). Changes caused by the environment are not inherited. A pale sprout that you move from the cupboard to the window turns green in a few days. When it grows up and makes seeds, green plants grow from them in the light.

## Rešeni primeri

### Example 1: the first generation

Mendel crossed a homozygous pea plant with yellow seeds ($AA$) and a plant with green seeds ($aa$). What are the $\mathrm{F_1}$ offspring like?

**Podatki:** parent 1: $AA$ (yellow seeds), parent 2: $aa$ (green seeds); $A$ dominant over $a$
**Iščemo:** the genotype and phenotype of the $\mathrm{F_1}$ offspring

:::formula
Each offspring gets one allele from each parent: $AA \times aa$
:::

**Rešitev:**

1. Parent $AA$ makes only sex cells with $A$, parent $aa$ only with $a$, because one allele goes into each sex cell.
2. So each offspring gets $A$ and $a$: genotype $Aa$.
3. Because $A$ is dominant, the seeds are yellow.
4. Answer: all the $\mathrm{F_1}$ offspring are heterozygotes $Aa$ with yellow seeds.

### Example 2: the second generation

We pollinate the $\mathrm{F_1}$ plants ($Aa$) with each other and get $400$ seeds. How many seeds of each genotype and phenotype do we expect?

**Podatki:** parents $Aa \times Aa$, number of seeds $N = 400$
**Iščemo:** the expected number of seeds $AA$, $Aa$, $aa$ and of yellow and green seeds

:::formula
Expected number: $N_g = \dfrac{k}{4} \cdot N$, where $k$ is the number of boxes in the Punnett square with the chosen genotype
:::

**Rešitev:**

1. Each parent makes sex cells $A$ and $a$. The Punnett square (above in the explanation) gives the boxes $AA$, $Aa$, $Aa$, $aa$.
2. Genotype $AA$ has one box: $\dfrac{1}{4} \cdot 400 = 100$.
3. Genotype $Aa$ has two boxes: $\dfrac{2}{4} \cdot 400 = 200$.
4. Genotype $aa$ has one box: $\dfrac{1}{4} \cdot 400 = 100$.
5. Seeds $AA$ and $Aa$ are yellow: $100 + 200 = 300$. Only seeds $aa$ are green: $100$.
6. Answer: we expect $100$ seeds $AA$, $200$ seeds $Aa$ and $100$ seeds $aa$, so $300$ yellow and $100$ green.

### Example 3: counting the kernels on a corn cob

In maize the allele for a smooth, starchy kernel ($S$) is dominant over the allele for a wrinkled, sweet kernel ($s$). Each kernel on the cob is a separate offspring. On one cob we count $412$ smooth and $136$ wrinkled kernels. What were the genotypes of the parents? How many of the smooth kernels are likely to be heterozygous?

**Podatki:** $412$ smooth kernels, $136$ wrinkled kernels; $S$ dominant over $s$
**Iščemo:** the genotypes of the parents and the expected number of heterozygotes among the smooth kernels

:::formula
Only the cross $Ss \times Ss$ gives the phenotype ratio $3 : 1$; among the offspring with the dominant phenotype, $\dfrac{2}{3}$ are heterozygotes.
:::

**Rešitev:**

1. Phenotype ratio: $\dfrac{412}{136} \approx 3.03$, so approximately $3 : 1$.
2. We check the other possibilities. With $SS \times$ anything, all the kernels would be smooth. With $Ss \times ss$ the ratio would be $1 : 1$. With $ss \times ss$ they would all be wrinkled. That leaves $Ss \times Ss$.
3. Check: there are $412 + 136 = 548$ kernels; with $Ss \times Ss$ we would expect $\dfrac{1}{4} \cdot 548 = 137$ wrinkled ones, and we counted $136$.
4. Among the smooth kernels there are the boxes $SS$, $Ss$, $Ss$: two out of three are heterozygous.
5. $\dfrac{2}{3} \cdot 412 \approx 275$.
6. Answer: both parents were heterozygotes $Ss$; among the smooth kernels there are probably about $275$ heterozygotes.

### Example 4 – your turn: tomatoes from the garden

In tomatoes the allele for red fruit ($R$) is dominant over the allele for yellow fruit ($r$). A gardener has a plant with red fruit and does not know whether it is $RR$ or $Rr$. She pollinates it with pollen from a plant with yellow fruit. $24$ plants grow from the seeds: $12$ with red and $12$ with yellow fruit. What is the genotype of the red plant?

**Podatki:** red plant $R\_$ (second allele unknown), yellow plant $rr$; $24$ offspring: $12$ red, $12$ yellow
**Iščemo:** the genotype of the red plant

:::formula
A cross with the recessive homozygote $rr$: the offspring show which sex cells the unknown parent makes.
:::

**Rešitev:**

1. The yellow plant $rr$ gives all the offspring the allele $r$.
2. If the red plant were $RR$, all the offspring would be $Rr$, that is, red. There would be no yellow offspring.
3. Work it out yourself: which genotype does the red plant have, and what ratio would the Punnett square predict?

:::premisli
What is the genotype of the red plant, and does $12 : 12$ agree with the prediction?
---
The red plant is $Rr$. The Punnett square $Rr \times rr$ has two boxes $Rr$ (red fruit) and two boxes $rr$ (yellow fruit), a ratio of $1 : 1$. We expect $\dfrac{24}{2} = 12$ red and $12$ yellow, which agrees exactly.
:::

## Pogoste napake

- **“The dominant allele is better or more common.”** Dominant means only that it shows even as a single copy. It does not tell you whether the trait is useful or common.
- **“The recessive allele is lost in a heterozygote.”** It stays in every cell, and half of the sex cells carry it. That is why a recessive trait can appear in the grandchildren, like the green seeds in $\mathrm{F_2}$.
- **“The ratio 3 : 1 means that exactly three out of four offspring are yellow.”** The ratio is a prediction for a large number of offspring; with four seeds they may all be yellow.
- **“I can always tell the genotype from the phenotype.”** Only for a recessive trait (and with incomplete dominance). Both a homozygote and a heterozygote can have the dominant phenotype; only a cross with a recessive homozygote shows the difference.
- **“What a plant acquires during its life is inherited by its offspring.”** The environment changes the phenotype, not the alleles in the sex cells. In a sunny place, the seed of a small plant from the shade grows into a plant of normal size.

## Povzetek

- A gene is the instructions for a trait; an allele is one version of these instructions. A body cell has every gene twice, one allele from each parent.
- A homozygote has identical alleles ($AA$, $aa$), a heterozygote different ones ($Aa$).
- A dominant allele shows even when present once, a recessive one only in the pair $aa$; in a heterozygote the recessive allele is hidden, not lost.
- The genotype is the record of the alleles, the phenotype is the visible trait. The phenotype depends on the genotype and the environment; changes caused by the environment are not inherited.
- A sex cell carries one allele of each gene. The Punnett square shows the offspring of a cross: $AA \times aa$ gives only $Aa$, $Aa \times Aa$ gives $1 : 2 : 1$ by genotype and $3 : 1$ by phenotype, $Aa \times aa$ gives $1 : 1$.
- With incomplete dominance neither allele is dominant (red × white = pink).

## Drugače: Na sliki

:::risba skica
opis: Three pairs of chromosomes. At the same place on both chromosomes there is a band with an allele. The left pair has allele A on both chromosomes and is labelled AA, homozygote. The middle pair has A on one chromosome and a on the other and is labelled Aa, heterozygote. The right pair has a on both and is labelled aa, homozygote.
območje: 0; 0 .. 12; 7
enota: 25
pravokotnik: 1,3; 2 .. 1,9; 6 | siva
pravokotnik: 2,5; 2 .. 3,1; 6 | siva
pravokotnik: 1,3; 3,8 .. 1,9; 4,3 | oranžna polno
pravokotnik: 2,5; 3,8 .. 3,1; 4,3 | oranžna polno
napis: 1,1; 4,05 | A | levo | debelo
napis: 3,3; 4,05 | A | desno | debelo
napis: 2,2; 1,3 | AA | sredina | debelo
napis: 2,2; 0,5 | homozygote | sredina
pravokotnik: 5,3; 2 .. 5,9; 6 | siva
pravokotnik: 6,5; 2 .. 7,1; 6 | siva
pravokotnik: 5,3; 3,8 .. 5,9; 4,3 | oranžna polno
pravokotnik: 6,5; 3,8 .. 7,1; 4,3 | modra polno
napis: 5,1; 4,05 | A | levo | debelo
napis: 7,3; 4,05 | a | desno | debelo
napis: 6,2; 1,3 | Aa | sredina | debelo
napis: 6,2; 0,5 | heterozygote | sredina
pravokotnik: 9,3; 2 .. 9,9; 6 | siva
pravokotnik: 10,5; 2 .. 11,1; 6 | siva
pravokotnik: 9,3; 3,8 .. 9,9; 4,3 | modra polno
pravokotnik: 10,5; 3,8 .. 11,1; 4,3 | modra polno
napis: 9,1; 4,05 | a | levo | debelo
napis: 11,3; 4,05 | a | desno | debelo
napis: 10,2; 1,3 | aa | sredina | debelo
napis: 10,2; 0,5 | homozygote | sredina
podnapis: The two alleles are at the same place on both chromosomes of the pair: one chromosome is from the mother, the other from the father.
:::

A pair of chromosomes is like two copies of the same book, one from mum and one from dad. On the same page of both are the instructions for seed colour. Identical pages mean a homozygote, different ones a heterozygote. The middle plant has yellow seeds, because the dominant $A$ shows.

In meiosis only one chromosome from each pair goes into a sex cell. The left pair can pass on only $A$, the right one only $a$, and the middle one sometimes $A$ and sometimes $a$. This is where the half in the Punnett square comes from.

## Drugače: Iz vsakdanjega življenja

Imagine that every cook gets two cards with a recipe for the same sauce, one from mum and one from dad. The sauce recipe is the **gene**, the version on the card is the **allele**.

- One card says “add chilli”, the other “no chilli”. The sauce is hot: the “with chilli” allele is **dominant**.
- A mild sauce is made only if both cards say “no chilli”. This allele is **recessive**.
- A cook with the cards “with chilli” and “no chilli” (a heterozygote) cooks hot sauce, but can pass on the “no chilli” card to a child. If the child gets the same card from the other parent too, the child cooks mild sauce.

The combination of cards is the **genotype**, the taste of the sauce on the plate is the **phenotype**. And every cook knows one more thing: with the same recipe, the sauce burns if the cooker is too hot. This is **the effect of the environment**. But a burnt sauce does not change the cards that the cook passes on.

## Preveri se

? Which boxes does the Punnett square for the cross $Aa \times aa$ have?
- one $AA$, two $Aa$, one $aa$
~ That is the cross $Aa \times Aa$. Parent $aa$ makes only sex cells with $a$, so $AA$ cannot be formed.
+ two $Aa$ and two $aa$
- all four boxes $Aa$
~ That is the cross $AA \times aa$. The heterozygote $Aa$ also passes on the allele $a$, so $aa$ is formed too.
- only $aa$ in all four boxes
~ A heterozygote is not the same as a recessive homozygote: half of its sex cells carry $A$.
> Parent $Aa$ passes on $A$ or $a$, parent $aa$ only $a$. Two boxes are $Aa$ and two are $aa$: a ratio of $1 : 1$.

? We pollinate $\mathrm{F_1}$ pea plants ($Aa$) with each other and get $200$ seeds. How many green seeds do you expect? Enter the number.
= 50
~ 0 | The allele $a$ was not lost in $\mathrm{F_1}$, only hidden. When two sex cells with $a$ meet, a green seed is formed.
~ 100 | Half ($\dfrac{2}{4}$) are heterozygotes $Aa$, which have yellow seeds. Only the $aa$ seeds are green, one quarter.
~ 150 | This is the number of yellow seeds ($AA$ and $Aa$, three quarters). The green ones are recessive, one quarter.
> Only the $aa$ seeds are green: $\dfrac{1}{4} \cdot 200 = 50$.

? Why does the heterozygote $Aa$ have yellow seeds, even though it has an allele for green?
- Because the allele $a$ was lost at fertilisation.
~ The allele $a$ is in every cell of the heterozygote, which passes it on to half of its sex cells.
- Because yellow is more common in nature.
~ Dominant does not mean common. It only tells you which trait shows in a heterozygote.
+ Because the dominant allele $A$ masks the effect of the recessive allele $a$.
- Because the seeds turn yellow in the sun.
~ Here the colour of a pea seed is determined by the genotype, not the sun.
> In a heterozygote the dominant allele shows. The recessive one remains, but shows only in the pair $aa$.

? In tomatoes red fruit ($R$) is dominant over yellow ($r$). Half of the offspring of two plants have red fruit and half have yellow fruit. What were the genotypes of the parents?
- both heterozygotes, $Rr \times Rr$
~ Two heterozygotes give the ratio $3 : 1$, not $1 : 1$.
- a red homozygote and a yellow plant, $RR \times rr$
~ Parent $RR$ gives $R$ to all the offspring, so all the fruit would be red.
+ a heterozygote and a yellow plant, $Rr \times rr$
- both with yellow fruit, $rr \times rr$
~ Parents $rr$ have only the allele $r$, so all the fruit would be yellow.
> The heterozygote passes on $R$ or $r$, the recessive homozygote only $r$: half of the offspring are $Rr$ (red fruit), half $rr$ (yellow fruit).

? Potato tubers of one variety have the same genes, because they grow from parts of the same plant. Small tubers grew in a shady field and large ones in a sunny field. The following year we plant the small tubers from the shade in the sunny field. What do we expect?
- Small tubers again, because they inherited the small size.
~ The small size was caused by the environment (shade). Changes caused by the environment are not inherited.
- A quarter small and three quarters large.
~ The ratio $3 : 1$ applies to crosses between heterozygotes. There is no cross here; all the tubers have the same genotype.
+ Large tubers, as in the sunny field.
- Medium-sized tubers, because the traits of the two fields mix.
~ There is no cross between two parents here. What decides is the field in which the tubers grow.
> The genotype is the same and only the environment has changed, so the tubers will be large.

:::simboli
A | dominant allele for yellow pea seeds | | –
a | recessive allele for green pea seeds | | –
N | number of all the offspring | | –
N_g | expected number of offspring with the chosen genotype | N_g = \dfrac{k}{4} \cdot N | –
k | number of boxes in the Punnett square with the chosen genotype | | – | from $0$ to $4$
S | dominant allele for a smooth, starchy maize kernel | | –
s | recessive allele for a wrinkled, sweet maize kernel | | –
R | dominant allele for red tomato fruit | | –
r | recessive allele for yellow tomato fruit | | –
:::

<<RACUN
vrednost: 6022/2001 | 3.01
vrednost: 400/4 | 100
vrednost: 2*400/4 | 200
vrednost: 100+200 | 300
vrednost: 412/136 | 3.03
vrednost: 412+136 | 548
vrednost: 548/4 | 137
vrednost: 2/3*412 | 274.67
vrednost: 24/2 | 12
vrednost: 200/4 | 50
vrednost: 2*200/4 | 100
vrednost: 3*200/4 | 150
>>
