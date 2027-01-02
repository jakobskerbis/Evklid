---
izvirnik: 746b6ba38419
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A four-digit PIN on a phone has $10^4 = 10\,000$ possibilities, and a six-digit one already has a million. Nature has a similar “code”: every sperm cell gets its own selection of chromosomes. How many different selections can one man make? Fewer than there are six-digit PINs? More than there are people in Slovenia? Or even more than there are stars in our galaxy?

The answer lies in the division that produces the sex cells. It is called **meiosis**. Without it, every generation would have twice as many chromosomes as the one before, and brothers and sisters would not be so different. It matters for space flight too: Japanese researchers stored freeze-dried mouse sperm on the International Space Station for almost six years and then used it on Earth to raise healthy pups.

## Razlaga

**1. First observation: what if the number were not halved?** A human body cell has $46$ chromosomes. Suppose the sperm cell and the egg cell had that many as well. At fertilisation their nuclei fuse, so a child would have $46 + 46 = 92$ chromosomes, a grandchild $92 + 92 = 184$, and a great-grandchild twice as many again. The pattern is clear: the number would double with every generation.

Since it does not, a sex cell must have **half** the chromosomes. A body cell has its chromosomes in pairs (homologous chromosomes, one from the mother and one from the father). Such a cell is called **diploid**, and we write $2n = 46$. A sex cell has only one chromosome from each pair: it is **haploid**, $n = 23$. The division that turns a diploid cell into haploid ones is **meiosis**.

**2. Second observation: how many different sex cells?** From each pair, one chromosome goes into the sex cell, the maternal or the paternal one, and this happens at random. Let us count a few cases. We mark the maternal chromosomes with capital letters and the paternal ones with small letters.

| Pairs in the cell | Possible sex cells | Number |
|---|---|---|
| 1 (Aa) | A, a | $2$ |
| 2 (Aa, Bb) | AB, Ab, aB, ab | $4$ |
| 3 (Aa, Bb, Cc) | ABC, ABc, AbC, Abc, aBC, aBc, abC, abc | $8$ |

Each new pair doubles the number. The rule: with $n$ pairs there are

$$K = 2^n$$

different possible combinations of chromosomes. This is called the **independent assortment** of homologous chromosomes.

:::premisli
A human has $23$ pairs. First estimate without calculating: are there more or fewer combinations than six-digit PINs? Hint: $2^{10}$ is about a thousand. Then calculate.
---
Estimate: $2^{20}$ is about a million, and the three extra pairs make it eight times larger still. $2^{23} = 8\,388\,608$, so more than $8$ million. That is eight times more than the million six-digit PINs and four times the population of Slovenia.
:::

**3. The course of meiosis.** Before meiosis, the DNA is replicated in S phase, just as before mitosis. Each chromosome then has two sister chromatids. Two divisions follow, and between them the DNA is not replicated again.

**Meiosis I** separates the homologous chromosomes.

- Prophase I: the homologous chromosomes line up tightly side by side. This is where **crossing over** can occur: chromatids of different chromosomes of the pair (non-sister chromatids) break at the same place and exchange the broken-off parts. The chromosome then carries some of the maternal and some of the paternal alleles.
- Metaphase I: the pairs line up in the middle of the cell. Which way round each pair faces is random: this is the source of the independent assortment in point 2.
- Anaphase I: the homologous chromosomes move to opposite poles. The sister chromatids stay together.
- Telophase I: two cells form with $23$ chromosomes each, and every chromosome still has two chromatids.

**Meiosis II** proceeds like mitosis: the sister chromatids move apart. Two cells become four haploid cells, and each chromosome has one chromatid.

In the simulation below, “3D: Meiosis with crossing over”, pause the animation in prophase I and find the place where the chromatids exchange a part. Notice that after meiosis II all four cells are different.

**4. Comparison with mitosis.**

| Feature | Mitosis | Meiosis |
|---|---|---|
| nuclear divisions | one | two |
| produces | 2 cells | 4 cells |
| chromosomes | $2n$, as before | $n$, half |
| DNA of the daughter cells | identical to the parent cell | all different |
| crossing over | no | yes, in prophase I |
| purpose | growth, tissue renewal | sex cells |

**5. Fertilisation.** In a man, meiosis turns one cell into four sperm cells (spermatozoa). A sperm cell is small and mobile. In a woman, one cell gives one large egg cell with a food store; the rest goes into small polar bodies, which break down. At **fertilisation** the haploid nuclei fuse: $n + n = 2n$. This gives a **zygote** with $46$ chromosomes, from which a new body develops by mitosis.

Each parent contributes one of more than $8$ million combinations, so the number of combinations for the zygote is

$$2^{23} \cdot 2^{23} = 2^{46}$$

$2^{46} \approx 7.0 \cdot 10^{13}$. Our galaxy is estimated to have $100$ to $400$ billion stars, so there are at least a hundred times more combinations. Crossing over increases the number greatly again.

:::premisli
A brother and sister have the same parents, yet they can be quite different. Why? Who is the exception?
---
Each of them came from a different sperm cell and a different egg cell. Because of independent assortment and crossing over, these carry different combinations of alleles, and which sperm cell fertilises the egg cell is a matter of chance. The exception is identical twins: they come from one zygote that splits into two embryos, so they have the same DNA.
:::

**6. Cloning.** In **asexual reproduction** there is no meiosis and no fertilisation. The offspring arise by mitosis and have the same DNA as the parent. Such individuals are called **clones**. Clones include strawberries from runners (stolons), plants from cuttings, bacteria after division and identical twins.

A clone can also be made artificially. In 1996 scientists took the nucleus from a cell of a sheep's udder and inserted it into the egg cell of another sheep, from which they had removed its own nucleus. The cell began to divide like a zygote, and a third sheep carried the embryo to term. The result was **Dolly** the sheep, with the same nuclear DNA as the sheep that gave the udder cell.

## Rešeni primeri

### Example 1: fruit flies in orbit

Fruit flies were bred on a space station to see how weightlessness affects development. Their body cells have $2n = 8$ chromosomes. How many chromosomes are there in their egg cell, how many in the zygote, and how many different combinations of chromosomes can an egg cell have (without crossing over)?

**Podatki:** $2n = 8$ chromosomes in a body cell
**Iščemo:** the number of chromosomes in the egg cell and in the zygote, the number of combinations $K$

:::formula
A sex cell gets one chromosome from each pair, the zygote $n + n$. The number of combinations is
$$K = 2^n$$
:::

**Rešitev:**

1. $8$ chromosomes make $\dfrac{8}{2} = 4$ pairs, so the egg cell has $n = 4$ chromosomes.
2. The zygote gets $4$ from the mother and $4$ from the father: $4 + 4 = 8$, the same as a body cell.
3. The number of combinations is $K = 2^4 = 16$, because for each of the $4$ pairs there is a choice between two chromosomes.
4. Answer: the egg cell has $4$ chromosomes and the zygote $8$, and there can be $16$ egg cells with different combinations.

### Example 2: chromosomes and DNA through meiosis

A cell in an ovary is in G1 phase. It has $46$ chromosomes and about $6\,\mathrm{pg}$ of DNA ($1\,\mathrm{pg} = 10^{-12}\,\mathrm{g}$). How many chromosomes, how many chromatids and how much DNA does the cell have after S phase, after meiosis I and after meiosis II?

**Podatki:** $46$ chromosomes with one chromatid each, $6\,\mathrm{pg}$ of DNA in G1 phase
**Iščemo:** chromosomes, chromatids and DNA at three stages

:::formula
In S phase the DNA doubles, while the number of chromosomes stays the same. Meiosis I separates the homologous chromosomes (half as many chromosomes), meiosis II the sister chromatids (half as many chromatids). Each division halves the amount of DNA in the cell.
:::

**Rešitev:**

1. After S phase: there are still $46$ chromosomes, each with two chromatids, so $2 \cdot 46 = 92$ chromatids. The DNA amounts to $2 \cdot 6 = 12\,\mathrm{pg}$.
2. After meiosis I: each cell gets one chromosome of each pair, $\dfrac{46}{2} = 23$ chromosomes, but each still has two chromatids, so $46$ chromatids. The DNA amounts to $\dfrac{12}{2} = 6\,\mathrm{pg}$.
3. After meiosis II: the chromatids separate, and the cell has $23$ chromosomes and $23$ chromatids. The DNA amounts to $\dfrac{6}{2} = 3\,\mathrm{pg}$.
4. Answer: after S phase $46$ chromosomes, $92$ chromatids, $12\,\mathrm{pg}$; after meiosis I $23$, $46$, $6\,\mathrm{pg}$; after meiosis II $23$, $23$, $3\,\mathrm{pg}$. The egg cell has half as much DNA as a body cell in G1.

### Example 3: rice on the Chinese station

On the Chinese space station, rice was grown from seed to new seed. A geneticist calculates that a rice plant can make $4096$ different combinations of chromosomes in its pollen grains (without crossing over). How many chromosomes does rice have in its body cells?

**Podatki:** $K = 4096$ combinations
**Iščemo:** the number of chromosomes $2n$ in a body cell

:::formula
$$K = 2^n$$
A body cell has $2n$ chromosomes.
:::

**Rešitev:**

1. We are looking for the $n$ for which $2^n = 4096$. We keep doubling: $2$, $4$, $8$, … and check that $2^{12} = 4096$. So there are $n = 12$ pairs.
2. A body cell has both members of every pair: $2 \cdot 12 = 24$ chromosomes.
3. Answer: rice has $24$ chromosomes in its body cells and $12$ in its pollen grains.

### Example 4: your turn

Let us return to the fruit fly ($2n = 8$). How many different combinations of chromosomes can a zygote of one pair of parents have, without crossing over?

**Podatki:** $2n = 8$, so $n = 4$; each parent contributes one sex cell
**Iščemo:** the number of combinations $Z$ in the zygote

:::formula
$$K = 2^n$$
$$Z = K \cdot K$$
:::

**Rešitev:**

1. Each parent makes $K = 2^4 = 16$ different sex cells.
2. Any sperm cell can meet any egg cell. Work out $Z$ yourself, then check:

:::premisli
What is $Z$?
---
$Z = 16 \cdot 16 = 256$ combinations (that is $2^8$). Even with just four pairs of chromosomes there are many offspring with different combinations.
:::

## Pogoste napake

- **“Meiosis is mitosis done twice.”** Before meiosis the DNA is replicated only once. In meiosis I it is the homologous chromosomes that move apart, not the chromatids, so the number of chromosomes is halved. Only meiosis II is like mitosis.
- **“A haploid cell has $23$ pairs of chromosomes.”** No, it has $23$ single chromosomes, one from each pair. It is the diploid cell that has $23$ pairs.
- **“After meiosis I the cell has $46$ chromosomes, because that is how many I can see.”** You are counting chromatids. There are as many chromosomes as there are centromeres (the narrow part that holds the sister chromatids together): $23$, each with two chromatids.
- **“Crossing over takes place between sister chromatids.”** Sister chromatids are identical, so an exchange would change nothing. Crossing over takes place between non-sister chromatids of homologous chromosomes.
- **“A clone is completely identical to the donor.”** The nuclear DNA is identical, but the phenotype also depends on the environment. The first cloned cat had a different coat pattern from the cat it was cloned from.

## Povzetek

- Body cells are diploid ($2n$, in humans $46$), sex cells are haploid ($n = 23$). Meiosis halves the number of chromosomes.
- Before meiosis the DNA is replicated once, then two divisions follow. Meiosis I separates the homologous chromosomes, meiosis II the sister chromatids. The result is four genetically different haploid cells.
- Crossing over in prophase I: non-sister chromatids of homologous chromosomes exchange parts.
- Independent assortment gives $2^n$ combinations (in humans $2^{23}$, more than $8$ million).
- Fertilisation: $n + n = 2n$, a zygote forms. The variety among offspring comes from independent assortment, crossing over and random fertilisation.
- Mitosis: one division, two identical diploid cells. Meiosis: two divisions, four different haploid cells.
- Clones arise asexually and have the same DNA; artificial cloning works by nuclear transfer (Dolly the sheep).

## Drugače: Korak za korakom s številkami

Let us follow one cell in a testis.

1. G1 phase: $46$ chromosomes, each with one chromatid.
2. S phase: the DNA is replicated. Still $46$ chromosomes, but $92$ chromatids.
3. Prophase I: $23$ pairs line up together, and crossing over happens in places.
4. End of meiosis I: $2$ cells, each with $23$ chromosomes of two chromatids ($46$ chromatids).
5. End of meiosis II: $4$ cells, each with $23$ chromosomes of one chromatid.
6. Each cell grows into a sperm cell: $4$ sperm cells from one cell.
7. Fertilisation: $23$ from the sperm cell and $23$ from the egg cell give a zygote with $46$ chromosomes.

Sanity check: at the end the number of chromosomes is again $46$, as at the start. If your count gives $92$ or $11.5$, you have mixed up chromosomes and chromatids.

## Drugače: Kot zgodba

Two copies of chromosome 7 live inside your father. He got one from his mother, your grandmother, and the other from his father, your grandfather. All his life they have been together in every cell, yet they have never met.

When a cell in the testis prepares for meiosis, both are replicated, and in prophase I they embrace tightly for the first time. During the embrace they swap a few pieces: your grandmother's carries off some of your grandfather's alleles, and your grandfather's some of your grandmother's.

In anaphase I the spindle pulls them apart, each to its own pole. Whether your grandmother's goes left or right is decided by chance, just as for the other $22$ pairs. In meiosis II their chromatids separate as well. So each of the four sperm cells carries a different mixture of your grandmother and grandfather.

Years ago, one of those sperm cells reached your mother's egg cell. That is why you carry a chromosome 7 that nobody before you ever had.

## Preveri se

? Which line correctly describes a human egg cell?
- diploid, $46$ chromosomes
~ $46$ chromosomes is what a body cell has. An egg cell forms by meiosis, which halves the number.
- haploid, $23$ pairs of chromosomes
~ $23$ pairs is $46$ chromosomes. A haploid cell has only one chromosome from each pair.
+ haploid, $23$ chromosomes
- diploid, $23$ chromosomes
~ A cell with $23$ chromosomes has only one from each pair, so it is haploid, not diploid.
> An egg cell is haploid: $n = 23$ chromosomes, one from each homologous pair.

? Why does the number of chromosomes not double from generation to generation?
- Because half of the chromosomes are destroyed at fertilisation.
~ Nothing is destroyed at fertilisation: the two nuclei fuse and the chromosomes add up.
+ Because meiosis makes haploid sex cells, and at fertilisation $n + n = 2n$.
- Because mitosis halves the number of chromosomes.
~ Mitosis keeps the number of chromosomes the same. It is meiosis that halves it.
> Sex cells have $23$ chromosomes, together $46$ again. Without meiosis the next generation would have $92$.

? A cell has $23$ chromosomes, each made of two sister chromatids. Where is it in the development of sex cells?
- It has just formed by mitosis.
~ After mitosis a human cell has $46$ chromosomes.
+ After meiosis I, before meiosis II.
- It is a zygote.
~ A zygote forms from two haploid cells and has $46$ chromosomes.
- It is a mature sperm cell.
~ A mature sperm cell is already past meiosis II, so each chromosome has only one chromatid.
> Meiosis I halves the number of chromosomes, but the chromatids do not separate until meiosis II.

? A cat has $2n = 38$. Roughly how many different combinations of chromosomes are possible in its egg cells, without crossing over?
- about $20$
~ $19$ is the number of pairs, not the number of combinations. Each pair doubles the combinations.
+ about half a million
- about $275$ billion
~ That is $2^{38}$. The exponent is the number of pairs $n = 19$, not $2n$.
- about $360$
~ $19^2 = 361$. The rule is $2^n$, not $n^2$.
> $K = 2^{19} = 524\,288$, which is about half a million.

? At a future base on Mars, potatoes would be grown from tubers, not from seeds. Why could one new fungal disease destroy the whole crop?
- Because there is no meiosis on Mars.
~ Meiosis does not depend on the planet. When growing from tubers there simply is none.
- Because tubers are haploid and therefore weaker.
~ A tuber forms by mitosis and has the same number of chromosomes as the plant.
+ Because plants from tubers are clones with identical genes, so every one of them may be equally susceptible.
- Because growing from tubers causes crossing over in every plant.
~ Crossing over is part of meiosis. Tubers form asexually, without it.
> Tubers form asexually by mitosis, so all the plants are clones. In plants grown from seeds, meiosis and fertilisation would give varied offspring, and some of them might be resistant.

<<RACUN
vrednost: 10^4 | 10000
vrednost: 46+46 | 92
vrednost: 92+92 | 184
vrednost: 2^23 | 8388608
vrednost: 2^23*2^23 | 2^46
vrednost: 2^46 | 70368744177664
vrednost: 8/2 | 4
vrednost: 2^4 | 16
vrednost: 2*46 | 92
vrednost: 2*6 | 12
vrednost: 46/2 | 23
vrednost: 12/2 | 6
vrednost: 6/2 | 3
resi: 2^n=4096 | n | 12
vrednost: 2*12 | 24
vrednost: 16*16 | 256
vrednost: 2^19 | 524288
>>

:::simboli
K | number of chromosome combinations in a sex cell | K = 2^n | – | without crossing over
n | number of chromosomes in a haploid cell (pairs in a diploid one) | | – | in humans $n = 23$
Z | number of chromosome combinations in the zygote | Z = K \cdot K | – | one sex cell from each parent
:::
