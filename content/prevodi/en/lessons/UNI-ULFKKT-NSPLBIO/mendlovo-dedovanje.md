---
izvirnik: dccb12b271ab
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Between $1856$ and $1863$, in the monastery garden in Brno, Gregor Mendel grew tens of thousands of pea plants. When he crossed plants with round seeds and plants with wrinkled seeds, all the seeds of the offspring were round. When these plants self-pollinated, he obtained $5474$ round and $1850$ wrinkled seeds. The explanation widespread at the time, that the parents' traits blend like paints, fails to explain two things: in the first generation there were no “half-wrinkled” seeds, and in the second the wrinkled seeds came back unchanged, in a ratio of almost exactly $3 : 1$. From these numbers Mendel inferred hereditary “particles” that do not blend. The same reasoning underlies today's plant breeding in seed companies, which sell hybrid seed of maize, tomatoes and sunflowers, and genetic counselling.

## Razlaga

### Block 1: gene, allele, genotype

**Definition.** A **gene** is the hereditary unit for a trait (in peas, for seed shape). An **allele** is one of the variants of a gene ($R$ for round, $r$ for wrinkled). For each gene, every diploid organism has **two** alleles, one from the mother and one from the father. The **genotype** is the pair of alleles ($RR$, $Rr$, $rr$), and the **phenotype** is the observable trait (round or wrinkled).

An organism with two identical alleles ($RR$ or $rr$) is a **homozygote**; one with two different alleles ($Rr$) is a **heterozygote**. An allele is **dominant** if it is expressed even in a heterozygote; a **recessive** allele shows only in a homozygote. The dominant allele is written with a capital letter.

*Preveri:* can a plant with wrinkled seeds have the genotype $Rr$? (No: wrinkled is recessive, so the plant is $rr$.)

### Block 2: the law of segregation

**Theorem (Mendel's first law, the law of segregation).** Let the gene be autosomal (not on a sex chromosome) and let all sex cells and all offspring have equal chances of survival. Then the two alleles of a parent separate when sex cells (gametes) form: each gamete receives exactly one of them, each with probability $\tfrac{1}{2}$. At fertilisation the gametes unite at random.

Today we know why: the alleles lie on homologous chromosomes, which are distributed into different cells in meiosis. You will learn about meiosis in more detail in the lesson on the cell cycle.

A **Punnett square** is a table with the gametes of one parent in the row, the gametes of the other in the column, and the genotypes of the offspring in the cells. The cross $Rr \times Rr$:

| | $R$ | $r$ |
|---|---|---|
| $R$ | $RR$ | $Rr$ |
| $r$ | $Rr$ | $rr$ |

Each cell has probability $\tfrac{1}{4}$. The genotypes are in the ratio $RR : Rr : rr = 1 : 2 : 1$, and the phenotypes round : wrinkled $= 3 : 1$, because $RR$ and $Rr$ are both round.

**Naming the generations.** The parents are the P generation, their offspring F1, and the offspring of F1 crossed among themselves F2. A cross of two pure lines ($RR \times rr$) gives a uniform F1 ($Rr$), while F2 segregates $3 : 1$.

:::premisli
Why did wrinkled seeds appear unchanged in F2, although there were none in F1? What would “blending” of traits predict?
---
In F1 the allele $r$ was present, only hidden next to the dominant $R$. Because it does not blend with $R$, it passes unchanged into half of the gametes; two such gametes give $rr$ with probability $\tfrac{1}{4}$. Blending would give an intermediate form in F1 and again only intermediate forms in F2, with no return of wrinkled seeds.
:::

### Block 3: the test cross

A round phenotype can be $RR$ or $Rr$. The genotype is revealed by a **test cross**: we cross the individual with a recessive homozygote $rr$. The latter gives only $r$ gametes, so the phenotype of the offspring directly shows which allele the tested individual contributed.

- $RR \times rr$: all offspring $Rr$, round.
- $Rr \times rr$: half $Rr$, half $rr$, ratio $1 : 1$.

*Preveri:* among $40$ offspring of a test cross, $19$ are wrinkled. What is the tested individual? ($Rr$, since $RR$ would give only round ones.)

### Block 4: the law of independent assortment

**Theorem (Mendel's second law).** Let two genes be on different chromosomes (or so far apart that they are inherited independently) and let the conditions of the first law hold. Then the alleles of one gene are distributed into gametes independently of the alleles of the other gene. The dihybrid $RrYy$ gives four kinds of gametes $RY$, $Ry$, $rY$, $ry$, each with probability $\tfrac{1}{4}$.

*Derivation of the ratio $9 : 3 : 3 : 1$.* In the cross $RrYy \times RrYy$ the probability of the dominant phenotype for each gene is $\tfrac{3}{4}$ and of the recessive one $\tfrac{1}{4}$. Because the genes are independent, the probabilities multiply (**the product rule**):

- both dominant: $\tfrac{3}{4} \cdot \tfrac{3}{4} = \tfrac{9}{16}$;
- the first dominant, the second recessive: $\tfrac{3}{16}$, and the other way round $\tfrac{3}{16}$;
- both recessive: $\tfrac{1}{16}$.

A $4 \times 4$ table gives the same, but the product rule is quicker and also works for three or more genes.

### Block 5: when the ratio is not 3 : 1

Mendel's laws hold here too; only the relationship between the alleles is different.

- **Incomplete dominance:** the heterozygote has an intermediate phenotype. In snapdragons (*Antirrhinum*) red × white gives a pink F1; F2 is red : pink : white $= 1 : 2 : 1$, so the phenotypes match the genotypes.
- **Codominance:** the heterozygote expresses both alleles at once. Blood group AB has both antigens on its red blood cells; the allele $i$ (group O) is recessive to both.
- **Lethal alleles:** in mice the allele for yellow coat is dominant with respect to colour, but in a homozygote it is lethal before birth. Yellow × yellow gives yellow : non-yellow $= 2 : 1$, because the quarter that would be homozygotes is missing.

*Preveri:* the parents have blood groups A ($I^Ai$) and B ($I^Bi$). Which groups can their children have? (A, B, AB and O, each with probability $\tfrac{1}{4}$.)

### Block 6: pedigrees

In humans we do not choose the crosses, so we read inheritance from a **pedigree**: a square is a male, a circle a female, a filled symbol a person with the trait, a horizontal line a marriage and a vertical line leads to the offspring.

:::risba skica
opis: A pedigree with two generations. Generation I contains the healthy parents: the father (empty square) and the mother (empty circle), connected by a horizontal line. From it a vertical line leads to three children in generation II: an affected son (filled square), a healthy daughter (empty circle) and a healthy son (empty square).
območje: 0; 0,8 .. 8; 5,2
napis: 0,6; 4 | I | sredina | debelo
napis: 0,6; 2 | II | sredina | debelo
pravokotnik: 2,6; 3,6 .. 3,4; 4,4
krog: 5; 4 | 0,4
črta: 3,4; 4 -> 4,6; 4
napis: 4; 4,6 | healthy parents | nad
črta: 4; 4 -> 4; 2,4
črta: 2; 3 -> 6; 3
črta: 2; 3 -> 2; 2,4
črta: 6; 3 -> 6; 2,4
pravokotnik: 1,6; 1,6 .. 2,4; 2,4 | polno
krog: 4; 2 | 0,4
pravokotnik: 5,6; 1,6 .. 6,4; 2,4
napis: 2; 1,5 | affected son | pod
napis: 4; 1,5 | healthy daughter | pod
napis: 6; 1,5 | healthy son | pod
:::

Typical patterns:

- **Autosomal recessive:** affected children of healthy parents, the trait skips generations, both sexes affected equally often. The healthy parents of an affected child are both $Aa$.
- **Autosomal dominant:** every affected person has an affected parent, the trait does not skip generations; an affected heterozygote with a healthy partner has an affected child with probability $\tfrac{1}{2}$.
- **X-linked recessive** (colour blindness, haemophilia): mostly affected males, who get the trait from a healthy carrier mother; never from father to son, because a son gets the Y chromosome from his father.

**Conditional probability in a pedigree.** The healthy brother of the affected child in the picture is $AA$ or $Aa$. From the Punnett square $Aa \times Aa$ we exclude $aa$ (we know he is healthy); what remains is $AA$, $Aa$, $Aa$, so he is a carrier with probability $\tfrac{2}{3}$, not $\tfrac{1}{2}$.

:::premisli
Why can a son not inherit X-linked colour blindness from his father, while a daughter can?
---
A son gets the Y chromosome from his father and the X chromosome from his mother. A daughter gets her father's X, so every daughter of a colour-blind father inherits the allele; she is colour-blind if she also gets the allele from her mother.
:::

### Block 7: do the data fit the ratio?

Real numbers are never exactly $3 : 1$. Whether the deviation is due to chance is assessed by the **chi-squared** test. For each class of offspring we compare the observed number $O$ with the expected number $E$:

$$\chi^2 = \sum \frac{(O - E)^2}{E}.$$

The number of degrees of freedom is the number of classes minus one. For $1$ degree of freedom the critical value at the significance level $0.05$ is $3.84$, and for $3$ degrees of freedom it is $7.81$. If $\chi^2$ is smaller than the critical value, the deviation can be attributed to chance and we do not reject the hypothesis.

*Preveri:* in Mendel's data $5474 : 1850$ the expected numbers are $5493$ and $1831$. Is $\chi^2$ greater or less than $1$? (Less: $\chi^2 \approx 0.26$.)

## Rešeni primeri

### Example 1 (easier)

A seed company grows tomatoes. Red fruit ($R$) is dominant over yellow ($r$). Two heterozygous plants are crossed with each other and $400$ seeds are sown. How many seedlings do we expect to have red fruit and how many yellow? How would we find out which red seedlings are pure lines?

**Podatki:** parents $Rr \times Rr$, $R$ (red) dominant over $r$ (yellow), $n = 400$ seedlings
**Iščemo:** the expected number of red and yellow seedlings, a procedure for finding pure lines

:::formula
$Rr \times Rr$: phenotypes $3 : 1$; test cross with $rr$
:::

**Rešitev:**

1. Each parent gives gametes $R$ and $r$ with probability $\tfrac{1}{2}$, so $P(rr) = \tfrac{1}{2} \cdot \tfrac{1}{2} = \tfrac{1}{4}$.
2. Yellow: $400 \cdot \tfrac{1}{4} = 100$; red: $400 - 100 = 300$.
3. Among the red ones, one third are $RR$ and two thirds $Rr$. We cross each red plant with a yellow one ($rr$).
4. Answer: we expect around $300$ red and $100$ yellow seedlings. The pure lines are those red plants that give only red offspring in the test cross.

### Example 2

A company sells seed of snapdragons with pink flowers. The colour shows incomplete dominance: $C^RC^R$ red, $C^RC^W$ pink, $C^WC^W$ white. A gardener saves seed from her pink plants and sows it: $240$ plants grow. How many red, pink and white ones are expected? How must the company produce the seed so that all the plants are pink?

**Podatki:** incomplete dominance, $C^RC^R$ red, $C^RC^W$ pink, $C^WC^W$ white; cross pink × pink, $n = 240$
**Iščemo:** the expected number of plants of each colour, a method of producing pink seed

:::formula
pink × pink (heterozygotes): $1 : 2 : 1$; each genotype has its own phenotype
:::

**Rešitev:**

1. A pink parent is a heterozygote. The Punnett square gives $C^RC^R : C^RC^W : C^WC^W = 1 : 2 : 1$.
2. With incomplete dominance each genotype has its own phenotype, so the ratio of colours is the same.
3. Red: $240/4 = 60$; pink: $240/2 = 120$; white: $60$.
4. All the offspring are pink only in the cross $C^RC^R \times C^WC^W$, because each gets one allele from each parent.
5. Answer: we expect $60$ red, $120$ pink and $60$ white plants. Every year the company must again cross a red and a white pure line; that is why hybrid seed is bought every year.

### Example 3 (harder)

Mendel crossed pure lines with round yellow ($RRYY$) and wrinkled green seeds ($rryy$). He self-pollinated the F1 plants and in F2 obtained $315$ round yellow, $108$ round green, $101$ wrinkled yellow and $32$ wrinkled green seeds. a) Do the data fit the ratio $9 : 3 : 3 : 1$ (significance level $0.05$)? b) What is the probability that a randomly chosen round yellow F2 plant is a double heterozygote? c) What would a test cross of such a plant give?

**Podatki:** F2: $315$ round yellow, $108$ round green, $101$ wrinkled yellow, $32$ wrinkled green; $R$ round, $Y$ yellow, both dominant; critical value of $\chi^2$ for $3$ degrees of freedom $7.81$
**Iščemo:** $\chi^2$ and the conclusion, $P(RrYy \mid$ round yellow$)$, the outcome of the test cross

:::formula
$\chi^2 = \sum \dfrac{(O - E)^2}{E}$; the product rule for independent genes
:::

**Rešitev:**

1. Total: $315 + 108 + 101 + 32 = 556$ seeds.
2. Expected numbers: $556 \cdot \tfrac{9}{16} = 312.75$; $556 \cdot \tfrac{3}{16} = 104.25$ (twice); $556 \cdot \tfrac{1}{16} = 34.75$.
3. Contributions: round yellow $2.25^2/312.75 \approx 0.016$; round green $3.75^2/104.25 \approx 0.135$; wrinkled yellow $3.25^2/104.25 \approx 0.101$; wrinkled green $2.75^2/34.75 \approx 0.218$.
4. $\chi^2 \approx 0.47$. There are four classes, so there are $3$ degrees of freedom; $0.47 < 7.81$.
5. b) Among the $9$ round yellow combinations the ratio for each gene is $RR : Rr = 1 : 2$, so $P(Rr) = \tfrac{2}{3}$ and $P(Yy) = \tfrac{2}{3}$.
6. The genes are independent: $P(RrYy) = \tfrac{2}{3} \cdot \tfrac{2}{3} = \tfrac{4}{9}$.
7. c) $RrYy \times rryy$: the tested plant gives four kinds of gametes equally often, while $rryy$ gives only $ry$.
8. Answer: $\chi^2 \approx 0.47$ is far below the critical value, so we attribute the deviation to chance; the data are consistent with independent assortment. A round yellow plant is a double heterozygote with probability $\tfrac{4}{9}$; its test cross gives round yellow, round green, wrinkled yellow and wrinkled green seeds in the ratio $1 : 1 : 1 : 1$.

### Example 4: your turn

Albinism is autosomal recessive. Two healthy parents have a son with albinism and a healthy daughter. The daughter marries a healthy man whose genetic test shows that he is a carrier ($Aa$). What is the probability that their first child will have albinism?

**Podatki:** autosomal recessive inheritance; the daughter's parents are healthy, her brother has albinism; the daughter is healthy; husband $Aa$
**Iščemo:** the probability that the first child is $aa$

:::formula
$P(\text{daughter } Aa) = \tfrac{2}{3}$; $P(aa \mid Aa \times Aa) = \tfrac{1}{4}$
:::

**Rešitev:**

1. The son with albinism is $aa$, so both healthy parents are $Aa$.
2. The daughter is healthy: out of $AA$, $Aa$, $Aa$ she is a carrier with probability $\tfrac{2}{3}$.
3. Finish it yourself: when will the child have albinism, and how do you combine the probabilities?

:::premisli
What is the probability?
---
The child has albinism only if the daughter is $Aa$ and at the same time both parents pass on the allele $a$: $P = \tfrac{2}{3} \cdot \tfrac{1}{4} = \tfrac{1}{6}$. A common mistake is $\tfrac{1}{4}$, as if it were certain that the daughter is a carrier.
:::

## Pogoste napake

- **A ratio as a guarantee.** “They have three healthy children, so the fourth will certainly be affected.” The probability $\tfrac{1}{4}$ holds for each child separately; previous children do not affect it, because fertilisations are independent.
- **$\tfrac{1}{2}$ instead of $\tfrac{2}{3}$.** For a healthy sibling of an affected child we know that they are not $aa$. Three equally likely outcomes remain, two of which are $Aa$.
- **Dominant means common.** Dominance only tells us which allele is expressed in a heterozygote. Polydactyly is dominant and rare; blood group O is recessive and common.
- **Adding instead of multiplying.** For “both events at once” with independent genes we multiply probabilities ($\tfrac{3}{4} \cdot \tfrac{3}{4}$); for “one or the other, mutually exclusive” we add them.
- **Passing an X-linked trait from father to son.** A son gets the Y chromosome from his father, so a colour-blind father cannot pass the allele to his son.

## Povzetek

- A gene has alleles; a diploid organism has two; the genotype ($RR$, $Rr$, $rr$) determines the phenotype.
- First law: the alleles separate into gametes, each with probability $\tfrac{1}{2}$; $Rr \times Rr$ gives $1 : 2 : 1$ and $3 : 1$.
- A test cross with $rr$ reveals the genotype: $1 : 1$ means a heterozygote.
- Second law: genes on different chromosomes assort independently; a dihybrid gives $9 : 3 : 3 : 1$, and the probabilities multiply.
- Incomplete dominance $1 : 2 : 1$, codominance (AB), lethal allele $2 : 1$.
- Pedigrees: AR skips generations, AD does not, X-linked recessive affects mostly males, with no father-to-son transmission; a healthy sibling of an affected person is a carrier with probability $\tfrac{2}{3}$.
- The test $\chi^2 = \sum (O - E)^2/E$ with degrees of freedom equal to the number of classes minus one.

## Za izpit

You must be able to state:

- the definitions of gene, allele, genotype, phenotype, homozygote, heterozygote, dominance and recessiveness;
- both of Mendel's laws with their conditions and the derivation of the ratios $3 : 1$, $1 : 2 : 1$ and $9 : 3 : 3 : 1$;
- why Mendel's data refute blending inheritance;
- incomplete dominance, codominance and lethal alleles, each with an example and a ratio;
- how to recognise AR, AD and X-linked recessive inheritance in a pedigree and how to calculate conditional probabilities.

### Task 1

A woman with normal colour vision and normal pigmentation has a colour-blind father; her brother has albinism, while both her parents are pigmented. She marries a man with normal vision who is a carrier of albinism. Colour blindness is X-linked recessive ($X^b$), albinism is autosomal recessive ($a$); the genes are inherited independently. a) What is the probability that their first child will be a colour-blind son with normal pigmentation? b) What is the probability that their first child will have neither trait? c) Can a daughter be colour-blind?

**Rešitev:**

1. Vision: the woman has $X^b$ from her father and sees normally, so she is $X^BX^b$. The husband is $X^BY$.
2. $X^BX^b \times X^BY$: offspring $X^BX^B$, $X^BX^b$, $X^BY$, $X^bY$, each with $\tfrac{1}{4}$. Colour-blind son: $\tfrac{1}{4}$ (out of all children).
3. Pigmentation: as the healthy sister of a brother with albinism, the woman is $Aa$ with probability $\tfrac{2}{3}$; the husband is $Aa$. $P(aa) = \tfrac{2}{3} \cdot \tfrac{1}{4} = \tfrac{1}{6}$, $P(\text{pigmented}) = \tfrac{5}{6}$.
4. a) Independent genes: $\tfrac{1}{4} \cdot \tfrac{5}{6} = \tfrac{5}{24} \approx 0.21$.
5. b) Normal vision: $\tfrac{3}{4}$; neither trait: $\tfrac{3}{4} \cdot \tfrac{5}{6} = \tfrac{15}{24} = \tfrac{5}{8}$.
6. c) A daughter gets $X^B$ from her father, so in this family she cannot be colour-blind (she can be a carrier, with probability $\tfrac{1}{2}$ among daughters).
7. Answer: a) $\tfrac{5}{24}$; b) $\tfrac{5}{8}$; c) no.

### Task 2

State Mendel's second law precisely, with its conditions. Derive the phenotype ratio in the cross $AaBbCc \times AaBbCc$ for the class “all three dominant” and “all three recessive”. Justify why the ratio $9 : 3 : 3 : 1$ does not hold for genes that lie close together on the same chromosome.

**Rešitev:**

1. The law: if two genes lie on different chromosomes and the conditions of the first law hold (equal survival of gametes and offspring), the alleles of one gene are distributed into gametes independently of the alleles of the other.
2. For each gene $P(\text{dominant phenotype}) = \tfrac{3}{4}$, $P(\text{recessive}) = \tfrac{1}{4}$.
3. Independence: $P(\text{all three dominant}) = \left(\tfrac{3}{4}\right)^3 = \tfrac{27}{64}$.
4. $P(\text{all three recessive}) = \left(\tfrac{1}{4}\right)^3 = \tfrac{1}{64}$.
5. Genes close together on the same chromosome are inherited together: alleles that are on the same chromosome mostly go into the same gamete. Gametes $AB$ and $ab$ (for the dihybrid $AB/ab$) are more frequent than $Ab$ and $aB$, which arise only by crossing over. The independence condition does not hold, so the probabilities must not be multiplied.
6. Answer: $\tfrac{27}{64}$ and $\tfrac{1}{64}$; for linked genes the segregation depends on the frequency of crossing over and does not give $9 : 3 : 3 : 1$.

## Drugače: Na sliki

You can draw a dihybrid cross as a **tree** instead of a $4 \times 4$ table:

:::risba skica
opis: Probability tree for a dihybrid cross. The first branching is shape: round with 3/4 and wrinkled with 1/4. Each branch splits by colour: yellow with 3/4 and green with 1/4. Proportions at the ends of the branches: round yellow 9/16, round green 3/16, wrinkled yellow 3/16, wrinkled green 1/16.
območje: 0; 0 .. 13; 6,6
napis: 2,5; 6,1 | shape | sredina | debelo
napis: 6,2; 6,1 | colour | sredina | debelo
napis: 12,9; 6,1 | proportion | levo | debelo
črta: 0,5; 3 -> 4,5; 4,6
črta: 0,5; 3 -> 4,5; 1,4
napis: 0,3; 4,6 | round 3/4 | nad desno
napis: 0,3; 1,4 | wrinkled 1/4 | pod desno
črta: 4,5; 4,6 -> 7,3; 5,25
črta: 4,5; 4,6 -> 7,3; 3,75
črta: 4,5; 1,4 -> 7,3; 2,25
črta: 4,5; 1,4 -> 7,3; 0,75
točka: 0,5; 3
točka: 4,5; 4,6
točka: 4,5; 1,4
napis: 7,5; 5,25 | yellow 3/4 | desno
napis: 7,5; 3,75 | green 1/4 | desno
napis: 7,5; 2,25 | yellow 3/4 | desno
napis: 7,5; 0,75 | green 1/4 | desno
napis: 12,9; 5,25 | 9/16 | levo
napis: 12,9; 3,75 | 3/16 | levo
napis: 12,9; 2,25 | 3/16 | levo
napis: 12,9; 0,75 | 1/16 | levo
:::

Each path through the tree is one class; its proportion is the product of the probabilities along the branches. The tree grows quickly: for three genes it has $8$ final branches, while a table would have $64$ cells.

## Drugače: Uporaba v stroki

**Hybrid seed.** Seed companies maintain homozygous maize lines and cross them every year; F1 is uniform and vigorous. Seed that a farmer produces himself is F2 and segregates, so he does not use it for sowing.

**Genetic counselling.** For cystic fibrosis or phenylketonuria, the counsellor calculates the probability of being a carrier from the pedigree (often $\tfrac{2}{3}$) and then updates it with the result of a genetic test.

**Animal breeding.** In pedigree dogs and cattle, pedigrees and test crosses are used to detect carriers of recessive diseases before an animal is included in breeding.

## Drugače: Bolj natančno

**Epistasis.** An allele of one gene can mask the expression of another. In Labradors the gene $B$ determines black or brown colour, while the gene $E$ determines whether the pigment is deposited in the coat at all; $ee$ is yellow regardless of $B$. The cross $BbEe \times BbEe$ gives black : brown : yellow $= 9 : 3 : 4$. The ratio is a modified $9 : 3 : 3 : 1$, so the law of independent assortment still holds.

**Complementary genes.** When a trait requires dominant alleles of two genes (two enzymes of the same metabolic pathway), we get $9 : 7$.

**What the $\chi^2$ test does not tell us.** A small $\chi^2$ does not prove the hypothesis; it only says that the data do not reject it. For small samples (fewer than $5$ expected in a class) the test is not reliable.

## Preveri se

? Which Punnett square corresponds to a cross that gives two phenotypes in the ratio $1 : 1$?
- one cell $AA$, two $Aa$, one $aa$
~ This is $Aa \times Aa$: three cells have the dominant phenotype and one the recessive, so $3 : 1$.
+ two cells $Aa$ and two $aa$
- all four cells $Aa$
~ This is $AA \times aa$: all the offspring are heterozygotes with the same phenotype.
> This is the test cross $Aa \times aa$: half $Aa$, half $aa$.

? From the dihybrid cross $AaBb \times AaBb$ we grow $1000$ plants. Approximately how many of them will have both recessive phenotypes?
- around $250$
~ $\tfrac{1}{4}$ holds for one gene; for both at once we multiply the probabilities.
+ around $60$
- around $190$
~ $\tfrac{3}{16}$ is the proportion of a class with one dominant and one recessive phenotype.
> $1000 \cdot \tfrac{1}{16} \approx 63$.

? Why is the F1 from a cross of two pure lines ($RR \times rr$) uniform?
- Because the parents' alleles blend into an intermediate form.
~ The alleles do not blend: in F2 wrinkled seeds return unchanged.
+ Because each offspring gets one $R$ and one $r$, so all are $Rr$.
- Because the recessive allele disappears in F1.
~ The allele $r$ remains in F1, only hidden; in F2 it shows again in $\tfrac{1}{4}$ of the offspring.
> Each homozygote gives only one kind of gamete, so the genotype of the offspring is always $Rr$.

? When a plant with red flowers is crossed with a plant with white flowers, half of the offspring are red and half white. Red is dominant. What were the parents?
- both parents homozygotes, $RR \times rr$
~ This would give only red offspring $Rr$.
- both parents heterozygotes, $Rr \times Rr$
~ This would give the ratio $3 : 1$; besides, a white plant cannot be $Rr$.
+ a heterozygote and a recessive homozygote, $Rr \times rr$
> The white plant is $rr$; half of the offspring being white means that the red parent passed on the allele $r$ in half of its gametes.

? In mice we cross yellow with yellow. Among the offspring $2/3$ are yellow and $1/3$ grey. Which explanation is correct?
- Yellow is recessive.
~ If yellow were recessive, yellow × yellow would give only yellow offspring.
- There are two genes for colour and they are inherited independently.
~ Two independent genes give ratios with $16$ in the denominator, not $2 : 1$.
+ The yellow allele is dominant for colour, but the homozygote is not viable.
> In $Yy \times Yy$ the quarter $YY$ is missing; what remains is $Yy : yy = 2 : 1$.

:::simboli
\chi | chi-squared (test statistic) | \chi^2 = \sum \frac{(O - E)^2}{E} | – | compared with the critical value from a table
O | observed number of offspring in a class | | –
E | expected number of offspring in a class | | – | total number times the proportion of the class
P | probability | | – | a number between 0 and 1
n | number of offspring | | –
R, r | alleles for seed shape (round, wrinkled) or fruit colour | | | capital letter: dominant allele
Y, y | alleles for seed colour (yellow, green) or coat colour in mice | | | $Y$ dominant
A, a | dominant and recessive allele | | | in albinism $a$ is recessive
:::
