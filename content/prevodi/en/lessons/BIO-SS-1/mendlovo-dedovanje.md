---
izvirnik: 6a7daa6658ca
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Scene one: a school band is rehearsing in the gym. When the drummer hits at full power, you cannot hear the flute, although the flautist is playing the whole time. The drums fall silent and the flute's melody is back, unchanged.

Scene two: Ana and Luka are musicians, and both have excellent hearing. Their daughter is born deaf. The doctor explains that this is one of the common forms of congenital deafness. Both parents carry the same altered version of a gene (an allele), but in them it goes unnoticed.

At first sight the two scenes have nothing in common. Yet in both of them, something that was covered up was not lost. In inheritance this is an allele that hides in one generation and shows itself in the next. Once you know the rules by which parents pass on alleles, you can calculate in advance how likely it is that a child, a calf or a seedling in the garden will have a trait.

## Razlaga

**1. A tempting idea: inheritance as mixing paint.** Just over $150$ years ago almost all naturalists thought that the parents' traits blend in the offspring, as red and white paint blend into pink. According to this idea, every trait would be diluted from generation to generation. Two hearing parents could only have a hearing child. The idea sounds reasonable, but experiments do not support it.

**2. Mendel's pea experiment.** Gregor Mendel crossed peas in a monastery garden in Brno. He took plants with purple flowers, which for generations had given only purple offspring, and pollinated them with pollen from plants with white flowers. The parents are called the parental generation **P**, and their offspring the first generation **F₁**. All the F₁ offspring had purple flowers. The white colour had apparently vanished.

He then let the F₁ plants pollinate themselves. In the second generation, **F₂**, he counted $705$ purple and $224$ white plants. The white colour had come back, just as white as in the grandparents, in roughly every fourth plant. Blending cannot explain this: you cannot get pure white back out of mixed paint.

**3. The correction: alleles are separate units.** Mendel concluded that each trait is determined by two hereditary factors. Today we call them alleles. The allele $V$ gives purple flowers, the allele $v$ white ones.

The notation for both of a plant's alleles, for example $Vv$, is its **genotype**, and the visible trait (flower colour) is its **phenotype**. A plant with two identical alleles ($VV$ or $vv$) is a **homozygote**, a plant with two different ones ($Vv$) is a **heterozygote**.

The allele $V$ is **dominant**: in the heterozygote $Vv$ it masks $v$, just as the drum masks the flute. The allele $v$ is **recessive** (hidden): it shows only in the homozygote $vv$. In a heterozygote the two alleles do not blend and do not change.

In meiosis the homologous chromosomes separate. So each sex cell (**gamete**) gets only one allele of each gene. A $Vv$ plant makes half its gametes with $V$ and half with $v$. This is the **law of segregation**, the law of the separation of alleles.

**4. The Punnett square.** Along the top edge we write the gametes of one parent, along the left edge the gametes of the other. In each box we combine the allele from the row with the one from the column. For the cross $Vv \times Vv$ (F₁ with F₁):

| gametes | $V$ | $v$ |
|---|---|---|
| $V$ | $VV$ | $Vv$ |
| $v$ | $Vv$ | $vv$ |

All four boxes are equally likely. We read off the proportion, or probability, by counting boxes:

$$p = \frac{k}{m}$$

Here $k$ is the number of boxes with the trait we want and $m$ the number of all boxes. The genotype $VV$ is in one box, $Vv$ in two and $vv$ in one: the genotype ratio is $1 : 2 : 1$. The purple phenotype is in three boxes, the white one in one: the phenotype ratio is $3 : 1$. Mendel's $705 : 224$ is very close, since $705$ is roughly three times $224$.

:::premisli
You pick a purple-flowered plant at random from F₂. What is the probability that it is a heterozygote $Vv$? Make a prediction before you look.
---
$\frac{2}{3}$, not $\frac{2}{4}$. You have already ruled out the white plants, so only three boxes remain: one $VV$ and two $Vv$. So $m = 3$ and $k = 2$.
:::

**5. The test cross.** You cannot tell by eye whether a purple plant is $VV$ or $Vv$. So you cross it with a white one, $vv$. If all the offspring are purple, it was $VV$. If about half are white, it was $Vv$: the boxes $Vv$ and $vv$ are in the ratio $1 : 1$.

**6. Two traits at once.** Mendel also followed the seeds: their colour (yellow $A$, green $a$) and their shape (round $B$, wrinkled $b$). Such a cross is called **dihybrid**, while a cross with one trait is **monohybrid**. The two genes lie on different chromosomes. In meiosis the chromosomes assort independently, so the heterozygote $AaBb$ makes four equally common gametes: $AB$, $Ab$, $aB$ and $ab$. In general, $n$ heterozygous genes give $2^n$ kinds of gametes.

For $AaBb \times AaBb$ the Punnett square has $4 \cdot 4 = 16$ boxes. It is quicker to treat each gene separately and multiply the probabilities. We may do this because the two genes are inherited independently: the allele for colour does not affect which allele for shape ends up in the gamete.

$$p = p_1 \cdot p_2$$

Yellow colour has probability $\frac{3}{4}$, and round shape also $\frac{3}{4}$. This gives:

| seed phenotype | alleles needed | proportion |
|---|---|---|
| yellow, round | at least one $A$, at least one $B$ | $\frac{9}{16}$ |
| yellow, wrinkled | at least one $A$, $bb$ | $\frac{3}{16}$ |
| green, round | $aa$, at least one $B$ | $\frac{3}{16}$ |
| green, wrinkled | $aa$, $bb$ | $\frac{1}{16}$ |

The ratio is $9 : 3 : 3 : 1$. Mendel counted $315$; $101$; $108$ and $32$ seeds in this order. In the simulation below, “Dihybrid cross”, choose $AaBb$ for both parents and count the boxes with no capital letter. Notice that there is only one such box out of $16$.

**7. Incomplete dominance.** In the four o'clock flower, a red plant $RR$ and a white one $rr$ give only pink offspring $Rr$. Here the small letter does not mean a hidden allele: neither allele is dominant. One allele $R$ makes less red pigment than two, so the flower is paler. This kind of inheritance is called **incomplete dominance** or intermediate inheritance.

It looks like mixing paint. But the cross $Rr \times Rr$ gives red, pink and white flowers in the ratio $1 : 2 : 1$. Red and white come back pure, so here too the alleles have not blended. Since each genotype has its own phenotype, the phenotype ratio equals the genotype ratio.

:::premisli
You pollinate a pink four o'clock ($Rr$) with pollen from a white one ($rr$). What flowers do you expect, and in what ratio?
---
Half pink and half white, $1 : 1$. The white plant gives only $r$ gametes, so the offspring cannot get two $R$ alleles. There will be no red flowers.
:::

## Rešeni primeri

### Example 1: Two choir singers

Neja and Matic sing in a choir, and both can hear. A genetic test has shown that both are carriers of an allele for congenital deafness: their genotype is $Ss$. The allele $S$ (hearing) is dominant, the allele $s$ recessive. What is the probability that their child will be deaf? And that the child will be a hearing carrier?

**Podatki:** mother $Ss$, father $Ss$; $S$ dominant (hearing), $s$ recessive (deafness)
**Iščemo:** the probability $p$ of the genotype $ss$ and of the genotype $Ss$

:::formula
A $2 \times 2$ Punnett square, then $p = \dfrac{k}{m}$
:::

**Rešitev:**

1. Gametes: each parent gives $S$ or $s$, each in half of the cases (law of segregation).
2. The square has $m = 4$ equally likely boxes: $SS$, $Ss$, $Ss$, $ss$.
3. Only an $ss$ child is deaf, which is one box: $p = \frac{1}{4} = 0.25$.
4. A hearing carrier is $Ss$, which is in two boxes: $p = \frac{2}{4} = 0.5$.
5. Answer: the child will be deaf with a probability of $25\,\%$ and a hearing carrier with a probability of $50\,\%$.

### Example 2: Four o'clocks on the balcony

A gardener has crossed two pink four o'clocks. She grew $80$ plants from the seeds. How many plants with red, pink and white flowers can she expect?

**Podatki:** parents $Rr \times Rr$ (both pink), incomplete dominance, $N = 80$ offspring
**Iščemo:** the expected number $E$ of plants of each colour

:::formula
$E = p \cdot N$
:::

**Rešitev:**

1. Each parent gives gametes $R$ and $r$ in the ratio $1 : 1$.
2. The square gives $RR$, $Rr$, $Rr$, $rr$. Because dominance is incomplete, each genotype has its own colour.
3. Red ($RR$): $E = \frac{1}{4} \cdot 80 = 20$.
4. Pink ($Rr$, two boxes): $E = \frac{1}{2} \cdot 80 = 40$.
5. White ($rr$): $E = \frac{1}{4} \cdot 80 = 20$.
6. Check: $20 + 40 + 20 = 80$, all the plants are accounted for.
7. Answer: she expects about $20$ red, $40$ pink and $20$ white ones. The actual number will differ a little, because the ratio is a matter of probability.

### Example 3: How many green round seeds?

Mendel grew F₁ plants with the genotype $AaBb$ and let them pollinate themselves. He obtained $556$ seeds. How many green round seeds would we expect? Compare with Mendel's count: $108$.

**Podatki:** $AaBb \times AaBb$; $A$ yellow, $a$ green, $B$ round, $b$ wrinkled; $N = 556$ seeds; $108$ green round ones counted
**Iščemo:** the expected number of green round seeds $E$

:::formula
$p = p_1 \cdot p_2$, then $E = p \cdot N$
:::

**Rešitev:**

1. The genes are on different chromosomes, so we treat each one separately.
2. Colour, $Aa \times Aa$: only $aa$ is green, so $p_1 = \frac{1}{4}$.
3. Shape, $Bb \times Bb$: $BB$ or $Bb$ is round, so $p_2 = \frac{3}{4}$.
4. Both traits at once: $p = \frac{1}{4} \cdot \frac{3}{4} = \frac{3}{16}$.
5. Expected number: $E = \frac{3}{16} \cdot 556 = 104.25$, so about $104$ seeds.
6. Answer: we expect about $104$ green round seeds. Mendel counted $108$, which agrees nicely.

### Example 4: your turn

You cross a yellow round plant $AaBb$ with a green wrinkled one $aabb$ and get $200$ seeds. How many green wrinkled seeds do you expect?

**Podatki:** $AaBb \times aabb$; $A$ yellow, $a$ green, $B$ round, $b$ wrinkled; $N = 200$ seeds
**Iščemo:** the expected number of green wrinkled seeds $E$

:::formula
$p = p_1 \cdot p_2$, then $E = p \cdot N$
:::

**Rešitev:**

1. The plant $aabb$ gives only $ab$ gametes, so the offspring is determined by the gamete of the other parent.
2. Colour, $Aa \times aa$: green is $aa$, so $p_1 = \frac{1}{2}$.
3. Shape, $Bb \times bb$: wrinkled is $bb$, so $p_2 = \frac{1}{2}$.
4. Work out $p$ and $E$ yourself, then check:

:::premisli
What are $p$ and $E$?
---
$p = \frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$ and $E = \frac{1}{4} \cdot 200 = 50$. All four kinds of seed are equally common; the ratio is $1 : 1 : 1 : 1$.
:::

## Pogoste napake

- **“The dominant allele is more common.”** A student reasons: if an allele is dominant, most people have it. But dominance only tells you which allele shows in a heterozygote. The allele for six fingers on a hand is dominant, yet very rare. The ratio $3 : 1$ holds only for the offspring of two heterozygotes.
- **A gamete with two alleles of the same gene.** Someone writes $Aa$ or $AaBb$ on the edge of the square. A gamete is haploid, so it has one allele of each gene: $AaBb$ gives $AB$, $Ab$, $aB$, $ab$, never $Aa$.
- **The phenotype ratio instead of the genotype ratio.** For $Ss \times Ss$ a student says that $\frac{3}{4}$ are heterozygotes, because “three boxes can hear”. But those three boxes include $SS$ too. The heterozygote is in two boxes out of four, so $\frac{1}{2}$.
- **“The first child is deaf, so the next three will hear.”** The ratio $3 : 1$ is not a timetable. Gametes form afresh for each child, so the probability for every child is again $\frac{1}{4}$. A family with four deaf children is also possible, just rare.
- **“Pink flowers prove blending.”** In incomplete dominance the heterozygote is intermediate, but the alleles stay unchanged. The proof is F₂, where red and white come back pure.

## Povzetek

- A trait is determined by two alleles, which do not blend in the offspring; each gamete gets one allele of each gene (law of segregation).
- A dominant allele shows even in a heterozygote, a recessive one only in a homozygote.
- Punnett square: gametes on the edges, offspring in the boxes, the proportion is $p = \frac{k}{m}$; the expected number is $E = p \cdot N$.
- Monohybrid cross $Aa \times Aa$: genotypes $1 : 2 : 1$, phenotypes $3 : 1$. Test cross $Aa \times aa$: $1 : 1$.
- Dihybrid cross $AaBb \times AaBb$: genes on different chromosomes are inherited independently, $p = p_1 \cdot p_2$, phenotypes $9 : 3 : 3 : 1$.
- Incomplete dominance: the heterozygote is intermediate (pink four o'clock), and phenotypes and genotypes are in the ratio $1 : 2 : 1$.
- The ratios are probabilities; each offspring is a new, independent event.

## Drugače: Kot zgodba

Let us follow one allele $s$ through three generations of a musical family.

Grandfather Jože played the accordion and had good hearing. His cells carried one allele $s$, but he did not know it, because $S$ masked it. When sex cells formed in his body, the allele $s$ ended up in half of them. One of those cells gave life to his daughter Ana.

Ana sang in a choir and could hear too. She was also $Ss$. The allele $s$ had not changed in her at all; it had not been “diluted” or weakened. It was waiting.

Ana met Luka, a drummer. By chance, Luka also carried one $s$. For each of their children, one gamete came from each parent: perhaps with $S$, perhaps with $s$. When the alleles $s$ and $s$ met, a girl was born who cannot hear. The allele that had not shown itself for two generations had been there all along.

When Ana and Luka have their next child, the story starts from the beginning: again one gamete from each of them, again a probability of $\frac{1}{4}$ for deafness.

## Drugače: Korak za korakom s številkami

Let us take the cross $Ss \times ss$ and then $AaBb \times AaBb$.

1. **Write down the parents' genotypes.** $Ss$ and $ss$.
2. **Write down the gametes.** $Ss$ gives $S$ and $s$; $ss$ gives only $s$.
3. **Fill in the square.** The boxes are $Ss$, $Ss$, $ss$, $ss$, so $m = 4$.
4. **Count.** Deaf, $ss$: $k = 2$, so $p = \frac{2}{4} = 0.5$.
5. **Multiply by the number of offspring.** If several such families have $N = 10$ children altogether, the expected number of deaf children is $E = 0.5 \cdot 10 = 5$.

With two genes, repeat steps 2 to 4 for each gene separately, then multiply:

1. Yellow for $Aa \times Aa$: $p_1 = \frac{3}{4}$. Round for $Bb \times Bb$: $p_2 = \frac{3}{4}$.
2. Yellow and round at once: $p = \frac{3}{4} \cdot \frac{3}{4} = \frac{9}{16}$.
3. Green and wrinkled: $p = \frac{1}{4} \cdot \frac{1}{4} = \frac{1}{16}$.
4. Check: $\frac{9}{16} + \frac{3}{16} + \frac{3}{16} + \frac{1}{16} = 1$.

## Preveri se

? In the four o'clock flower, the plant $RR$ has red flowers, $rr$ white ones and $Rr$ pink ones. What is this kind of inheritance called?
- blending of hereditary traits
~ Blending does not explain why pure red and pure white come back in F₂. The alleles stay unchanged.
+ incomplete dominance
- recessive inheritance of the white colour
~ If the allele for white were recessive, the plant $Rr$ would be red like $RR$. The pink colour shows that neither allele is dominant.
- dihybrid cross
~ A dihybrid cross follows two genes at once. Here there is one gene with two alleles.
> In incomplete dominance the heterozygote is intermediate, so each genotype has its own phenotype.

? We cross $AaBb \times AaBb$ ($A$ yellow, $B$ round). Put the phenotypes yellow round, green round and green wrinkled in order from the most common to the rarest.
+ yellow round, green round, green wrinkled
- green wrinkled, green round, yellow round
~ The phenotype with both recessive traits is the rarest, because it needs $aa$ and $bb$ at once: $\frac{1}{16}$.
- green round, yellow round, green wrinkled
~ Green round needs the recessive $aa$ with probability $\frac{1}{4}$, so it is only $\frac{3}{16}$. Yellow round ($\frac{9}{16}$) is more common.
- all three are equally common
~ Equal proportions $1 : 1 : 1 : 1$ come from a test cross with $aabb$, not from crossing two dihybrids.
> The proportions are $\frac{9}{16}$, $\frac{3}{16}$ and $\frac{1}{16}$, because $p = p_1 \cdot p_2$.

? What happens if you cross a purple pea plant $Vv$ with a white one $vv$?
- All the offspring will be purple.
~ That would be so if the purple plant were $VV$. A heterozygote passes the allele $v$ to half of its offspring.
+ About half of the offspring will be purple and half white.
- About a quarter of the offspring will be white.
~ A quarter are white in the cross $Vv \times Vv$. Here the other parent gives only $v$, so half are white.
- The offspring will be light purple.
~ In peas the purple colour is completely dominant; the heterozygote is not intermediate.
> The gametes $V$ and $v$ meet the gamete $v$: $Vv$ and $vv$ in the ratio $1 : 1$. This test cross lets you recognise a heterozygote.

? You cross two $Vv$ plants and get $400$ seeds. How many heterozygotes $Vv$ do you expect?
- $100$
~ That is a quarter, the proportion of one box. The heterozygote is in two boxes out of four.
+ $200$
- $300$
~ That is the number of purple plants (the phenotype). They include the homozygotes $VV$ as well.
- $267$
~ That is $\frac{2}{3}$ of $400$. The proportion $\frac{2}{3}$ holds only among the purple plants, but the question counts all the offspring.
> $p = \frac{2}{4} = \frac{1}{2}$, so $E = \frac{1}{2} \cdot 400 = 200$.

? Ana and Luka (both $Ss$) have a deaf daughter. What is the probability that their second child will also be deaf?
- $0$, because the “deaf quarter” has already been born
~ The ratio $3 : 1$ is not a timetable. The gametes for the second child form afresh.
+ $\frac{1}{4}$
- $\frac{1}{16}$
~ $\frac{1}{4} \cdot \frac{1}{4}$ is the probability that both children are deaf, as seen before the first birth. The first child has already been born.
- $\frac{3}{4}$
~ That is the probability that the child will hear, not that it will be deaf.
> Each child is an independent event: $p = \frac{1}{4}$ regardless of the previous children.

<<RACUN
vrednost: 1/4 | 0.25
vrednost: 2/4 | 0.5
vrednost: 80/4 | 20
vrednost: 80/2 | 40
vrednost: 20+40+20 | 80
vrednost: 1/4*3/4 | 3/16
vrednost: 3/16*556 | 104.25
vrednost: 1/2*1/2 | 1/4
vrednost: 1/4*200 | 50
vrednost: 3/4*3/4 | 9/16
vrednost: 1/4*1/4 | 1/16
vrednost: 9/16+3/16+3/16+1/16 | 1
vrednost: 1/2*400 | 200
vrednost: 2^2 | 4
vrednost: 4*4 | 16
vrednost: 0.5*10 | 5
>>

:::simboli
p | probability (proportion) of offspring with the trait | p = \dfrac{k}{m} | – | a number between 0 and 1
k | number of boxes with the trait we want | | –
m | number of all equally likely boxes that we consider | | – | usually the whole Punnett square
p_1, p_2 | probability of the trait of the first and of the second gene | | –
E | expected number of offspring with the trait | E = p \cdot N | –
N | number of all offspring | | –
:::
