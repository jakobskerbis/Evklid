---
izvirnik: e8fd536f0911
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two everyday situations.

**A gift box.** A shop offers a build-your-own box. The products are sorted into 23 categories, with two equivalent products in each: dark or milk chocolate, green or black tea, and so on. Exactly one product from each category goes into the box. There are $2^{23}$ different boxes, which is more than 8 million. Two customers almost never leave with the same one.

**A shared present.** Ana and Bor buy a present for €$46$. Each brings half, €$23$. If each of them brought the full amount, there would be €$92$ on the counter, twice as much as needed.

The two situations look different, but the same idea is hidden in both: **each side brings only half, but puts that half together by choice.** In this way the total stays right, while the number of combinations is enormous.

This is exactly what your body does when it makes sex cells. A body cell has 46 chromosomes, that is, 23 pairs. The egg cell and the sperm each receive 23 chromosomes, one from each pair. The zygote has 46 again. The division that makes this possible is **meiosis**.

## Razlaga

**First, a concrete example.** Take a cell with only four chromosomes: two long ones and two short ones. One long and one short one come from the mother, the other two from the father. Two chromosomes of the same length with the same genes in the same places are **homologous chromosomes** (homologues). A cell with two sets of chromosomes is **diploid**, written $2n = 4$. A cell with one set is **haploid**, $n = 2$.

**Step 1: replication.** As before mitosis, the DNA is replicated in S phase. Each chromosome now has two identical **sister chromatids**, joined at the centromere. There are still 4 chromosomes, but 8 chromatids.

**Step 2: the homologues find each other.** In prophase I the long maternal and the long paternal chromosome join closely side by side (**synapsis**). The short ones do the same. Two **bivalents** form; each has four chromatids, so it is also called a tetrad. This does not happen in mitosis.

**Step 3: crossing over.** While the homologues are joined, **non-sister chromatids** (one maternal, one paternal) exchange corresponding segments. Under the microscope the place of exchange is visible as a cross, a **chiasma**. This process is called **crossing over**. After it, a chromatid is a mixture of maternal and paternal alleles.

**Step 4: meiosis I.** In metaphase I it is the *bivalents* that line up in the equatorial plane, not individual chromosomes. In anaphase I the homologues move apart, while the sister chromatids stay together. Each daughter cell receives one long and one short chromosome. It has 2 chromosomes, each with two chromatids.

:::premisli
After meiosis I a cell has 2 chromosomes, but each still has two chromatids. Is it haploid or diploid? Predict, then read on.
---
Haploid, $n = 2$. We count chromosomes by centromeres, not by chromatids. The cell has only one chromosome from each homologous pair, that is, one set.
:::

**Step 5: meiosis II.** Without another DNA replication, a division follows that looks like mitosis: in anaphase II the sister chromatids separate. Two cells become four. Each has 2 chromosomes with one chromatid.

**Overview in a table.** $C$ is the amount of DNA in one haploid set with one chromatid.

| State of the cell | Chromosomes | Chromatids per chromosome | DNA |
|---|---|---|---|
| G1 before meiosis | 4 | 1 | 2C |
| prophase I (after S) | 4 | 2 | 4C |
| after meiosis I | 2 | 2 | 2C |
| after meiosis II | 2 | 1 | 1C |

**Generalisation 1: reduction.** The number of chromosomes falls in meiosis I, when the homologues separate. Meiosis I is therefore a **reductional division**: $2n$ becomes $n$. Meiosis II does not change the number of chromosomes, it only separates chromatids; we call it an **equational division**. In humans $2n = 46$, and the gametes have $n = 23$.

**Generalisation 2: independent assortment.** In metaphase I each bivalent is oriented at random: the maternal homologue can be on one side or the other. The orientation of one bivalent does not affect another. With two pairs, two arrangements are possible in metaphase I, and each gives two kinds of gamete. Altogether that makes $2^2 = 4$ different combinations of chromosomes in the gametes. With $n$ pairs there are $2^n$ combinations. This is the gift box from the introduction: a category is a homologous pair, a product is the maternal or the paternal chromosome.

:::premisli
Why would crossing over between *sister* chromatids be useless for diversity?
---
Sister chromatids are formed by replication of the same DNA molecule, so they are identical. Exchanging identical segments does not create a new combination of alleles. Only an exchange between a maternal and a paternal chromatid brings something new.
:::

**Generalisation 3: recombination.** Gametes differ for two reasons. The first is the independent assortment of whole chromosomes. The second is crossing over, which shuffles alleles *within* a chromosome. Together these are called **recombination**. A third source of diversity is fertilisation: a random gamete from one parent meets a random gamete from the other.

**Importance for sexual reproduction.** Meiosis solves two problems. Without reduction, the number of chromosomes would double in every generation, as if Ana and Bor had both brought the full amount. And thanks to recombination the offspring are genetically different, which allows a population to adapt to diseases and environmental change.

## Rešeni primeri

### Example 1: counting through the phases

The fruit fly has $2n = 8$ in its body cells. How many chromosomes and how many chromatids does one cell have after meiosis I, and how many does one cell have after meiosis II?

**Podatki:** $2n = 8$; the division is meiosis
**Iščemo:** the number of chromosomes and chromatids after meiosis I and after meiosis II

:::formula
Meiosis I: $2n \to n$, each chromosome has 2 chromatids.
Meiosis II: $n \to n$, each chromosome has 1 chromatid.
:::

**Rešitev:**

1. Haploid number: $n = \dfrac{8}{2} = 4$, because in meiosis I the homologues separate.
2. After meiosis I: 4 chromosomes, each with two chromatids, so $4 \cdot 2 = 8$ chromatids.
3. After meiosis II the sister chromatids have separated, so 4 chromosomes with one chromatid each remain: 4 chromatids.
4. Answer: after meiosis I the cell has 4 chromosomes and 8 chromatids, after meiosis II 4 chromosomes and 4 chromatids.

### Example 2: from the gift box to gametes

A shop puts together boxes from 4 categories, each with two products, and one from each category goes into the box. How many different boxes are there? How many genetically different gametes can a fruit fly ($n = 4$) and a human ($n = 23$) form through independent assortment? Ignore crossing over.

**Podatki:** 4 categories of 2 products each; fly $n = 4$; human $n = 23$; no crossing over
**Iščemo:** the number of boxes and the number of chromosome combinations in the gametes

:::formula
Number of combinations $= 2^n$, where $n$ is the number of pairs.
:::

**Rešitev:**

1. Boxes: in each category there are 2 choices, and the choices are independent, so they multiply: $2 \cdot 2 \cdot 2 \cdot 2 = 16$.
2. Fly: 4 homologous pairs, each oriented in 2 ways in metaphase I: $2^4 = 16$ combinations.
3. Human: $2^{23} = 8388608$ combinations.
4. Answer: there are 16 boxes, the fly forms 16 different combinations, and a human more than 8.3 million. With crossing over there are in reality many more.

### Example 3: from the number of combinations back to chromosomes

In a certain species of fish, a female can form $4096$ different combinations of chromosomes in her eggs through independent assortment of homologues alone. How many chromosomes does her body cell have? How many bivalents and how many chromatids are there in a cell in metaphase I?

**Podatki:** number of combinations $= 4096$; no crossing over
**Iščemo:** $2n$, the number of bivalents and chromatids in metaphase I

:::formula
$2^n = 4096$; in metaphase I there are $n$ bivalents, each with 4 chromatids.
:::

**Rešitev:**

1. We look for the exponent: $2^{12} = 4096$, so $n = 12$.
2. A body cell is diploid: $2n = 2 \cdot 12 = 24$ chromosomes.
3. In metaphase I each homologous pair is one bivalent: 12 bivalents.
4. The DNA has already been replicated, and each of the 24 chromosomes has 2 chromatids: $24 \cdot 2 = 48$ chromatids.
5. Answer: a body cell has 24 chromosomes; in metaphase I there are 12 bivalents and 48 chromatids.

### Example 4: now it's your turn

A human cell in G1 phase contains $6.4\,\mathrm{pg}$ of DNA. How much DNA is there in the cell in prophase I, how much in a cell after meiosis I, and how much in a sperm?

**Podatki:** DNA in G1 $= 6.4\,\mathrm{pg}$ (this is $2C$)
**Iščemo:** the DNA in prophase I, after meiosis I and in the gamete

:::formula
S phase: $2C \to 4C$; meiosis I: $4C \to 2C$; meiosis II: $2C \to 1C$
:::

**Rešitev:**

1. In S phase the DNA doubles: $2 \cdot 6.4 = 12.8$, that is $12.8\,\mathrm{pg}$ in prophase I.
2. Meiosis I divides this amount between two cells: $\dfrac{12.8}{2} = 6.4$, that is $6.4\,\mathrm{pg}$.
3. Meiosis II follows without a new S phase. Do the last step yourself:

:::premisli
How much DNA does a sperm have?
---
$\dfrac{6.4\,\mathrm{pg}}{2} = 3.2\,\mathrm{pg}$, which is $1C$, half the amount in a G1 cell. After fertilisation the zygote again has $6.4\,\mathrm{pg}$.
:::

## Pogoste napake

- **“Meiosis is like mitosis, only twice in a row.”** Anyone who thinks this separates the sister chromatids in anaphase I. In fact, in anaphase I it is the homologous chromosomes that move apart, while the chromatids stay together. That is why the number of chromosomes is already halved in meiosis I.
- **Counting chromatids instead of chromosomes.** After meiosis I a cell with $4$ chromosomes shows $8$ chromatids, so some people declare it diploid. Count chromosomes by centromeres; what matters is whether there is one or both from each pair.
- **“Before meiosis II the DNA is replicated again.”** No: there is no S phase between meiosis I and II. This is exactly why we get from $4C$ to $1C$ and not back to $2C$.
- **“Crossing over takes place between sister chromatids.”** These are identical, so an exchange would change nothing. Recombination comes from an exchange between non-sister chromatids of homologous chromosomes.
- **“The four cells from the same meiosis are identical.”** Because of crossing over and the random orientation of bivalents, the gametes differ, even if they come from the same cell.

## Povzetek

- From one diploid cell ($2n$) meiosis gives four haploid ones ($n$); the DNA is replicated only once, while the cell divides twice.
- Meiosis I is reductional: the homologous chromosomes separate. Meiosis II is equational: the sister chromatids separate.
- In prophase I the homologues join into a bivalent; crossing over (chiasmata) takes place between non-sister chromatids.
- Recombination = independent assortment of bivalents ($2^n$ combinations) + crossing over. In humans $2^{23} \approx 8.4 \cdot 10^6$ combinations even without crossing over.
- Importance: a constant number of chromosomes from generation to generation and genetic diversity of the offspring.

## Za izpit

You need to be able to state:
- the definitions: homologous chromosomes, sister and non-sister chromatids, bivalent (tetrad), synapsis, chiasma, diploid and haploid cell;
- the course of meiosis phase by phase, with the number of chromosomes and chromatids and the amount of DNA ($2C \to 4C \to 2C \to 1C$);
- why meiosis I is a reductional and meiosis II an equational division, and how meiosis I differs from mitosis;
- both sources of recombination: the independent assortment of bivalents ($2^n$ combinations, condition: no crossing over) and crossing over between non-sister chromatids;
- the importance of meiosis for sexual reproduction: a constant number of chromosomes and genetic diversity;
- what nondisjunction is and what gametes result if it happens in meiosis I or in meiosis II.

### Task 1

A plant has $2n = 14$ in its body cells, and a cell in G1 phase contains $16.6\,\mathrm{pg}$ of DNA. (a) How many bivalents and chromatids and how much DNA does a cell have in metaphase I, and how many chromosomes and chromatids and how much DNA does a cell have in metaphase II? (b) How many different combinations of chromosomes in the gametes does independent assortment give (ignore crossing over)? What is the probability that a gamete receives all $7$ chromosomes that the plant inherited from its mother? How many different combinations of chromosomes are possible in the zygote if the plant is fertilised by another plant of the same species (all the chromosomes of both parents differ from each other)? (c) In one meiosis one homologous pair does not separate in anaphase I, while meiosis II proceeds correctly. How many chromosomes does each of the four gametes have? What changes if meiosis I proceeds correctly but in anaphase II the sister chromatids of one chromosome fail to separate in one of the two cells?

**Rešitev:**

1. Haploid number: $n = \frac{14}{2} = 7$. In metaphase I each homologous pair is one bivalent: $7$ bivalents.
2. The DNA has been replicated, and each of the $14$ chromosomes has $2$ chromatids: $14 \cdot 2 = 28$ chromatids. DNA: $2 \cdot 16.6 = 33.2\,\mathrm{pg}$ ($4C$).
3. Meiosis I separates the homologues. A cell in metaphase II has $7$ chromosomes, each with $2$ chromatids: $7 \cdot 2 = 14$ chromatids. DNA: $\frac{33.2}{2} = 16.6\,\mathrm{pg}$ ($2C$), even though the cell is haploid.
4. (b) Each of the $7$ bivalents is oriented in one of $2$ ways, independently of the others: $2^7 = 128$ combinations.
5. All the combinations are equally likely, and exactly one has only maternal chromosomes: $\frac{1}{128} \approx 0.0078$, which is less than $1\,\%$.
6. At fertilisation one of the $128$ combinations in the egg cell meets one of the $128$ in the male gamete of the other plant: $128 \cdot 128 = 16384$ combinations.
7. (c) Nondisjunction in anaphase I: one cell receives $7 + 1 = 8$ chromosomes, the other $7 - 1 = 6$. Meiosis II separates only chromatids, so gametes with $8$, $8$, $6$ and $6$ chromosomes are formed; none is normal.
8. Nondisjunction in anaphase II in one cell: this cell gives gametes with $8$ and $6$ chromosomes, and the other cell two normal ones with $7$. The gametes have $8$, $6$, $7$ and $7$ chromosomes.
9. Answer: metaphase I: $7$ bivalents, $28$ chromatids, $33.2\,\mathrm{pg}$; metaphase II: $7$ chromosomes, $14$ chromatids, $16.6\,\mathrm{pg}$. There are $128$ combinations in the gametes, the probability of only maternal chromosomes is $\frac{1}{128}$, and there are $16384$ combinations in the zygote. An error in meiosis I spoils all four gametes ($8$, $8$, $6$, $6$), an error in meiosis II only two ($8$, $6$, $7$, $7$).

### Task 2

State precisely how meiosis I differs from mitosis, and explain why meiosis I is a reductional and meiosis II an equational division. In your answer explain the role of chiasmata, kinetochores and cohesin.

**Rešitev:**

1. Prophase: in meiosis I the homologues join into a bivalent (synapsis, synaptonemal complex), and crossing over takes place between non-sister chromatids. In mitosis the homologues do not pair and there is no crossing over.
2. Metaphase: in meiosis I the bivalents are in the equatorial plane, in mitosis the individual chromosomes.
3. Kinetochores: in meiosis I the kinetochores of sister chromatids face the same pole, so the spindle pulls the whole chromosome. In mitosis they face opposite poles.
4. Chiasmata hold the homologues together until anaphase I and give the spindle the correct tension; without them the bivalent would not be oriented correctly.
5. Anaphase: in anaphase I cohesin is degraded only along the arms, so the chiasmata are released and the homologues move apart. At the centromere cohesin is protected by shugoshin, and the sister chromatids stay together. In mitosis cohesin is degraded completely and the sister chromatids separate.
6. Reductional division: after meiosis I each cell has only one chromosome (one centromere) from each pair, so $2n$ becomes $n$. We count chromosomes by centromeres, so the cell is haploid even though each chromosome still has two chromatids.
7. Equational division: in anaphase II the cohesin at the centromere is degraded and the sister chromatids separate. A cell with $n$ chromosomes gives two cells with $n$ chromosomes; only the number of chromatids per chromosome (from $2$ to $1$) and the amount of DNA (from $2C$ to $1C$) change.
8. Conclusion: the daughter cells of mitosis are genetically identical to the parent cell, whereas the cells after meiosis I are haploid and, because of crossing over and the random orientation of bivalents, different from each other.

### Task 3

A male has the alleles $A$ and $B$ on one homologous chromosome and the alleles $a$ and $b$ on the other (the genes lie on the same chromosome). (a) Explain, with reasons, which four sperm are formed from one meiosis without crossing over between the genes and which from a meiosis with one crossover between them. (b) One crossover between the genes takes place in $40\,\%$ of meioses, and in the others there is none. How many sperm of each kind do you expect among $1000$ sperm? (c) Explain whether crossing over would change the outcome in a male with the alleles $A$, $B$ on both homologues.

**Rešitev:**

1. After S phase the bivalent has four chromatids: two $AB$ (sisters) and two $ab$ (sisters).
2. (a) Without crossing over, meiosis I separates the homologues and meiosis II the sister chromatids: the sperm $AB$, $AB$, $ab$, $ab$ are formed, only the parental combinations.
3. In a single crossover only two of the four chromatids exchange a segment, one maternal and one paternal. These become $Ab$ and $aB$, while the other two remain $AB$ and $ab$. Such a meiosis gives the sperm $AB$, $Ab$, $aB$, $ab$: half are recombinant.
4. (b) Recombinants are half of the sperm from $40\,\%$ of meioses: $0.40 \cdot 0.5 = 0.20$, which is $20\,\%$.
5. Among $1000$ sperm: $0.20 \cdot 1000 = 200$ recombinants, $\frac{200}{2} = 100$ each of the kinds $Ab$ and $aB$.
6. There are $1000 - 200 = 800$ parental ones, $\frac{800}{2} = 400$ each of the kinds $AB$ and $ab$.
7. (c) No. In such a male all four chromatids have the alleles $A$ and $B$, so an exchange of corresponding segments gives $AB$ again. Crossing over creates new combinations only if the homologues differ in both genes; for the same reason an exchange between sister chromatids has no effect.
8. Answer: without crossing over $2\,AB + 2\,ab$, with one crossover $AB$, $Ab$, $aB$, $ab$; among $1000$ sperm we expect $400\,AB$, $400\,ab$, $100\,Ab$ and $100\,aB$. The proportion of recombinant gametes is half the proportion of meioses with a crossover.

## Drugače: Z analogijo

Imagine a wardrobe with 23 pairs of gloves. In each pair one glove is from your grandmother and one from your grandfather; both are for the same hand and of the same cut, and they differ in colour.

1. **S phase:** you photocopy each glove, and the copy stays clipped to the original (sister chromatids).
2. **Prophase I:** you lay the two gloves of the same pair on top of each other and swap small pieces of their patterns (crossing over). Now your grandmother's glove also has some of your grandfather's stripes.
3. **Meiosis I:** from each pair you put one clipped set in the left box and the other in the right one. Which goes to the left is decided by tossing a coin, separately for each pair.
4. **Meiosis II:** in each box you unclip the sets and divide the original and the copy between two smaller boxes.

In the end you have four boxes with 23 gloves in each, one from every pair. No two boxes are necessarily the same. The analogy has a limit: after crossing over the copy and the original are no longer completely identical, because only one of them swapped a piece.

## Drugače: Bolj natančno

**Prophase I** is long and is divided into leptotene (the chromosomes begin to condense), zygotene (the homologues begin to join), pachytene (synapsis is complete, crossing over takes place), diplotene (the homologues move apart, chiasmata are visible) and diakinesis. The homologues are held together by the **synaptonemal complex**, a protein “zip”.

**Why do the homologues move apart in meiosis I?** The kinetochores of sister chromatids (the places where the spindle attaches) face the same pole. **Cohesin**, the protein that holds sister chromatids together, is degraded along the arms in anaphase I, but at the centromere it is protected by the protein shugoshin. Until anaphase I the chiasmata hold the homologues together and ensure the correct tension on the spindle. At the centromere cohesin is degraded only in anaphase II.

**Errors.** If the homologues in anaphase I or the sister chromatids in anaphase II do not separate (**nondisjunction**), gametes with $n + 1$ and $n - 1$ chromosomes are formed. The zygote is then **aneuploid**: it has the wrong number of chromosomes, e.g. trisomy 21 in Down syndrome.

**Sex and organisms.** Spermatogenesis produces four sperm. Oogenesis produces one egg cell and polar bodies; in humans the primary oocyte halts in prophase I before birth and completes meiosis I only just before ovulation. In plants meiosis gives not gametes but spores; the gametes are formed later by mitosis in the gametophyte.

## Preveri se

? On a slide from prophase I you see two homologous chromosomes closely joined, with two places where chromatids cross. What do we call these places?
- centromere
~ The centromere joins the sister chromatids of the same chromosome; the crossing between homologues is a different place.
+ chiasma
- kinetochore
~ The kinetochore is a protein structure to which the spindle attaches, not a place of exchange.
- bivalent
~ A bivalent is the whole pair of homologues together; the question asks about the place of crossing on it.
> A chiasma is the visible sign of crossing over: there two non-sister chromatids have exchanged segments.

? Which order of events in meiosis is correct?
- pairing of homologues → DNA replication → separation of sister chromatids → separation of homologues
~ The DNA is replicated before meiosis (S phase), and the homologues separate before the chromatids, not after them.
+ DNA replication → pairing of homologues and crossing over → separation of homologues → separation of sister chromatids
- DNA replication → separation of sister chromatids → pairing of homologues → separation of homologues
~ This is the “meiosis I = mitosis” way of thinking. In meiosis I the homologues move apart, the chromatids only in meiosis II.
> First S phase, in prophase I synapsis and crossing over, in anaphase I the separation of homologues, and in anaphase II the separation of sister chromatids.

? What happens if one pair of homologous chromosomes does not separate in anaphase I?
- Nothing, meiosis II corrects the error because it separates chromatids.
~ Meiosis II separates sister chromatids, but it cannot move a whole chromosome to another cell.
- All the gametes have one chromosome fewer.
~ The chromosome does not vanish: both homologues go to the same cell, so some gametes have one too many.
+ Half the gametes have one chromosome too many ($n + 1$), and half have one too few ($n - 1$).
> This is nondisjunction. After fertilisation a gamete with $n + 1$ gives a trisomy (e.g. trisomy 21), and a gamete with $n - 1$ a monosomy.

? Maize has $2n = 20$. How many chromosomes and chromatids does a cell have after meiosis I?
- 20 chromosomes and 40 chromatids
~ This is the case in prophase I; in meiosis I the homologues separate and the number of chromosomes is halved.
+ 10 chromosomes and 20 chromatids
- 10 chromosomes and 10 chromatids
~ This is the case only after meiosis II. After meiosis I each chromosome still has two sister chromatids.
> Meiosis I is reductional: $n = 10$, each chromosome has 2 chromatids, $20$ chromatids in total.

? A cell in G1 contains $10\,\mathrm{pg}$ of DNA. How much DNA does a cell in prophase II have?
- $5\,\mathrm{pg}$
~ This is the amount in a gamete after meiosis II. In prophase II the chromatids have not yet separated.
- $20\,\mathrm{pg}$
~ This is how much a cell in prophase I has. Meiosis I has already divided this amount between two cells.
+ $10\,\mathrm{pg}$
> S phase: $10 \to 20\,\mathrm{pg}$; meiosis I: $20 \to 10\,\mathrm{pg}$. A cell in prophase II has $10\,\mathrm{pg}$ ($2C$), even though it is haploid.

:::simboli
n | number of chromosomes in a haploid set | | – | a diploid cell has 2n chromosomes
C | amount of DNA in one haploid set | | pg | with one chromatid per chromosome
:::
