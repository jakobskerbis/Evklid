---
izvirnik: ba780fe8c005
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Your phone may have $128\,\mathrm{GB}$ of storage. The DNA record in just one of your cells has about $6.2$ billion base pairs. If you write each base pair with two bits, you get $6.2 \cdot 2 = 12.4$ billion bits, which is approximately $1.55\,\mathrm{GB}$. It would fit on the phone more than $80$ times.

This “file” is carried by almost every one of the body's roughly $37$ trillion cells, which all arose from one fertilised egg cell. Just $45$ doublings would give $2^{45} \approx 3.5 \cdot 10^{13}$ cells. So why is one cell a neuron and another a red blood cell?

Think of a building site for a house. Every worker gets the full set of plans, but the bricklayer reads the plan of the walls and the electrician the plan of the wiring. The plans are the same; the reading is different. Who on the building site of the body decides who will be what? What happens when someone builds without regard to the plan (cancer), how is a copy made (a clone), and how do we find a misprint in the plan (genetic diagnostics)?

## Razlaga

**1. Same genes, different reading.** A bacterium switches on the lac operon (a group of bacterial genes for breaking down lactose) when there is lactose in the environment. Human cells also switch genes on, but differently:

| | Lac operon (bacterium) | Differentiation (human) |
|---|---|---|
| trigger | lactose in the environment | signals from neighbouring cells, hormones |
| duration | only as long as there is lactose | permanent; passed on to daughter cells |
| extent | three genes of one operon | thousands of genes at once |
| DNA | stays the same | stays the same |

**Differentiation** is the process in which a cell becomes specialised: it permanently switches on one set of genes and silences others. The switching on is carried out by **transcription factors**: proteins that bind to DNA and trigger transcription of a gene. Silenced genes remain in dense chromatin, and methyl groups are attached to the DNA. These marks are copied at division, so the daughter of a liver cell is again a liver cell.

:::premisli
Neurons and muscle cells have the insulin gene too. Why is insulin made only by beta cells in the pancreas?
---
Only beta cells have the transcription factors that switch the insulin gene on. Elsewhere the gene is silenced but unchanged.
:::

**2. Stem cells.** The opposite of differentiated cells are **stem cells**: they are not specialised, they divide, and they give rise to different types of cell.

| Cell | What it can become | Example |
|---|---|---|
| totipotent | all cells of the body and the placenta | zygote, cells of the first divisions |
| pluripotent | all cells of the body, not the placenta | embryonic stem cells |
| multipotent | cells of one group of tissues | blood-forming stem cells of the bone marrow |
| differentiated | only cells of the same kind, if it divides at all | neuron, red blood cell |

**Embryonic stem cells** come from the inner cell mass of the blastocyst, an early embryo. Blood-forming stem cells are transplanted to treat leukaemia; the HLA tissue antigens must match.

**3. Sex determination.** Humans have $22$ pairs of **autosomes** and one pair of **sex chromosomes**: XX in women, XY in men. The Y chromosome carries the **SRY** gene. Its protein is a transcription factor that, around the seventh week of development, directs the precursor of the sex glands to become testes. These produce testosterone. Without the SRY gene, ovaries develop. Since every egg cell has an X, while half of the sperm have an X and half a Y, the sex of the child is determined by the sperm.

**4. Sex-linked inheritance.** With ABO, every child gets one allele from each parent. With genes on the X chromosome, however, a son gets Y from his father and his only X from his mother. So in a son a single recessive allele on X is enough to determine the trait. This is how **haemophilia** (a bleeding disorder) and **red-green colour blindness** are inherited. We write the allele as a label on the X chromosome: $X^D$ (normal vision) and $X^d$ (colour blindness). A woman who is $X^DX^d$ sees normally but is a **carrier**.

:::premisli
The father is colour-blind, the mother has two normal alleles. Can their son inherit colour blindness from his father? And in whom in the family can the father's allele $X^d$ show up again? Make a prediction, then check.
---
No. A son gets Y from his father, not X. Daughters, however, get the father's $X^d$ and are carriers; colour blindness can show up in their sons.
:::

**5. Cancer.** In homeostasis the body keeps its state within limits by means of a feedback loop; the number of cells in a tissue is regulated too. A cancer cell no longer obeys this control.

| Normal cell | Cancer cell |
|---|---|
| divides on a signal | divides without a signal |
| stops on contact with its neighbours | grows into heaps, over its neighbours |
| triggers apoptosis (cell death) when its DNA is damaged | avoids apoptosis |
| stays in its own tissue | forms secondary tumours (metastases) |

**Proto-oncogenes** are like an accelerator: they promote division. Mutation turns them into **oncogenes**, and the accelerator gets stuck. **Tumour suppressor genes** (for example p53, BRCA1) are like a brake: they stop division or trigger apoptosis; usually both copies have to fail.

Cancer arises only when several such mutations accumulate in the same cell, which is why it is more common in old age. Most of them arise in body cells (UV light, tobacco smoke, some viruses such as HPV) and are not inherited. Only a mutation in the germ cells, from which egg cells and sperm develop, is passed on to offspring. Someone who inherits a faulty BRCA1 has one step already taken.

**6. Clones.** A **clone** has the same genes as another individual. In sexual reproduction every child gets a new mixture of its parents' genes. Identical twins are natural clones: they are identical to each other, but not to either parent.

With **nuclear transfer**, on the other hand, we copy an existing adult: the nucleus of a body cell is transferred into an egg cell without a nucleus, and the embryo is carried by a surrogate mother. This is how the sheep Dolly was made in 1996 from the nucleus of an udder cell. She proved that a differentiated cell keeps all its genes. A clone is not a perfect copy: the mitochondrial DNA comes from the egg donor, and the environment also shapes development. Cloning humans is banned in Slovenia and in most countries.

**7. Genetic diagnostics.** We check blood group (antigens) or colour vision by phenotype. A vision test cannot tell a carrier $X^DX^d$ from $X^DX^D$. Genetic diagnostics, however, reads the DNA, that is, the genotype. A **karyotype** shows the number and shape of chromosomes (trisomy 21 in Down syndrome). **PCR** amplifies a chosen section of DNA, and **sequencing** reads its sequence. It is used before birth (amniotic fluid, chorionic villi, fetal DNA from the mother's blood), in newborns, to find carriers and to assess risk (BRCA1). The result is explained by a genetic counsellor, because it raises ethical questions: who may know about it, and what if the disease cannot be treated?

In the simulation below, “Sex-linked inheritance”, choose a carrier mother and a healthy father (the simulation labels the alleles $X^B$ and $X^b$ instead of $X^D$ and $X^d$). Notice that the trait shows up only in sons.

## Rešeni primeri

### Example 1 (easier): after three daughters

A family has three daughters. What is the probability that the fourth child will be a son?

**Podatki:** three daughters already born; mother XX, father XY
**Iščemo:** the probability $P$ that the fourth child will be a son

:::formula
$P(\text{son}) = \dfrac{\text{number of sperm with Y}}{\text{number of all sperm}}$
:::

**Rešitev:**

1. Every egg cell carries an X, so it cannot determine the sex.
2. In meiosis X and Y go into different sperm, so half of the sperm carry Y.
3. Each fertilisation is independent: sperm do not “know” about the previous daughters.
4. $P(\text{son}) = \frac{1}{2} = 0.5$.
5. Answer: the probability of a son is $50\,\%$. Before the first birth the probability of four daughters was $\left(\frac{1}{2}\right)^4 = \frac{1}{16}$, but three daughters are already a fact.

### Example 2: the house painter who cannot tell red from green

Luka, a house painter, is colour-blind, so when mixing paints he relies on the codes on the buckets. Both his parents see normally. What is the probability that his parents' next son will also be colour-blind? And their next daughter?

**Podatki:** Luka $X^dY$; mother and father see normally; the allele $d$ is recessive and on the X chromosome
**Iščemo:** the probability of colour blindness in a son and in a daughter

:::formula
A son gets X from his mother and Y from his father; a daughter gets X from both. Probability $= \dfrac{\text{favourable cells}}{\text{all cells}}$ among the sons or the daughters.
:::

**Rešitev:**

1. Luka got his $X^d$ from his mother, since his father gave him Y. Because his mother sees normally, she is $X^DX^d$.
2. His father sees normally, so he is $X^DY$.
3. The cross (rows: egg cells, columns: sperm):

| ♀ \ ♂ | $X^D$ | $Y$ |
|---|---|---|
| $X^D$ | $X^DX^D$ (daughter) | $X^DY$ (son) |
| $X^d$ | $X^DX^d$ (daughter) | $X^dY$ (son, colour-blind) |

4. Of the two possible sons, one is colour-blind: probability $\frac{1}{2}$.
5. No daughter is $X^dX^d$: colour blindness $0$, a carrier with probability $\frac{1}{2}$.
6. Answer: the next son is colour-blind with probability $50\,\%$; a daughter cannot be colour-blind.

### Example 3 (harder): the bricklayer who never stops building

A cancer cell is like a bricklayer who never stops building. Suppose the number of cancer cells doubles every $100$ days. A tumour with about $10^9$ cells (approximately $1\,\mathrm{cm^3}$) can already be detected. How much time has passed from the first cancer cell to such a tumour? How long does it then take to grow to $10^{12}$ cells (about $1\,\mathrm{kg}$)?

**Podatki:** $t_d = 100\,\mathrm{days}$, $N_1 = 10^9$, $N_2 = 10^{12}$, starting with $1$ cell
**Iščemo:** the time $t_1$ to $N_1$ and the time $t_2$ from $N_1$ to $N_2$

:::formula
After $n$ doublings from one cell: $N = 2^n$, so $n = \log_2 N$; time $t = n \cdot t_d$
:::

**Rešitev:**

1. Number of doublings to $10^9$ cells: $n_1 = \log_2 10^9 \approx 29.9$, so about $30$.
2. Time: $t_1 = 30 \cdot 100 = 3000$ days, which is approximately $8.2$ years.
3. From $10^9$ to $10^{12}$ the number of cells increases $1000$ times. Since $2^{10} = 1024$, that is about $10$ doublings.
4. Time: $t_2 = 10 \cdot 100 = 1000$ days, approximately $2.7$ years.
5. Why does this matter? Three quarters of the tumour's life ($30$ of $40$ doublings) pass unnoticed.
6. Answer: it takes about $8$ years to reach $1\,\mathrm{cm^3}$, but only a little under $3$ more years to reach $1\,\mathrm{kg}$. (The model is simplified: some cells die, and the rate of division changes.)

### Example 4: your turn – Luka's children

Luka ($X^dY$) has children with a partner who does not have the allele $d$ ($X^DX^D$). What is the probability of colour blindness in their sons, and what is the probability that a daughter is a carrier?

**Podatki:** father $X^dY$, mother $X^DX^D$
**Iščemo:** the probability of colour blindness in a son; the probability that a daughter is a carrier

:::formula
A son gets X from his mother, a daughter gets X from both parents.
:::

**Rešitev:**

1. The mother always gives $X^D$.
2. The father gives $Y$ to sons and $X^d$ to daughters.
3. Put together the genotypes of a son and a daughter and answer.

:::premisli
What are the genotypes of a son and a daughter?
---
A son is $X^DY$, so the probability of colour blindness is $0$. A daughter is always $X^DX^d$: she sees normally but is a carrier with probability $1$ ($100\,\%$).
:::

## Pogoste napake

- **“A specialised cell throws away the genes it does not need.”** Then Dolly could not have been made from an udder cell. The genes stay; they are only silenced.
- **“After three daughters a son is more likely.”** A sperm cell has no memory; each fertilisation is independent, and the probability of a son is always $\frac{1}{2}$.
- **“A son inherits colour blindness or haemophilia from his father.”** A son gets Y from his father, so he gets an X-linked trait from his mother.
- **“One mutation is enough for cancer, and it is always inherited.”** Usually several mutations in the accelerator and the brake accumulate in the same cell, mostly in body cells. We can inherit only a greater risk.
- **“A clone is a perfect copy, in looks and character too.”** The mitochondrial DNA comes from the egg donor, and the environment shapes each individual separately. The first cloned cat even had different patches on her coat from the cat she was cloned from.

## Povzetek

- All cells of the body have the same genes; differentiation is the permanent switching on of some genes and silencing of others.
- Stem cells: totipotent (zygote), pluripotent (embryonic stem cells), multipotent (blood-forming); differentiated cells are specialised.
- Sex: XX or XY; the SRY gene on Y directs development towards testes; the sex is determined by the sperm, and the probability of a son is $\frac{1}{2}$.
- Genes on X: a son gets his only X from his mother, so haemophilia and colour blindness are more common in men; a woman $X^DX^d$ is a carrier.
- Cancer: several mutations in proto-oncogenes (accelerator) and tumour suppressor genes (brake); mostly in body cells.
- A clone has the same nuclear genes; Dolly proves that a differentiated cell keeps all its genes.
- Genetic diagnostics (karyotype, PCR, sequencing) reads the genotype, so it also finds carriers.

## Drugače: Na sliki

:::risba skica
opis: A tree of cell development from top to bottom. At the top is the zygote, totipotent. An arrow leads to the embryonic stem cells, which are pluripotent. From them three arrows lead to three multipotent stem cells: blood, nerve and muscle. From each one an arrow leads to a differentiated cell: from the blood stem cell to a red blood cell, from the nerve stem cell to a neuron, from the muscle stem cell to a muscle fibre.
območje: 0; 0 .. 9; 8
enota: 30
napis: 4,5; 7,5 | zygote – totipotent | sredina | debelo
puščica: 4,5; 7,1 -> 4,5; 6,4
napis: 4,5; 6 | embryonic stem cells – pluripotent | sredina
puščica: 4,5; 5,6 -> 1,5; 4,4
puščica: 4,5; 5,6 -> 4,5; 4,4
puščica: 4,5; 5,6 -> 7,5; 4,4
napis: 1,5; 4 | blood | sredina
napis: 4,5; 4 | nerve | sredina
napis: 7,5; 4 | muscle | sredina
napis: 4,5; 3,4 | stem cells – multipotent | sredina | siva
puščica: 1,5; 3 -> 1,5; 2
puščica: 4,5; 3 -> 4,5; 2
puščica: 7,5; 3 -> 7,5; 2
napis: 1,5; 1,6 | red blood cell | sredina
napis: 4,5; 1,6 | neuron | sredina
napis: 7,5; 1,6 | muscle fibre | sredina
napis: 4,5; 0,7 | differentiated cells | sredina | siva
:::

From top to bottom the possibilities narrow, but the DNA stays the same; it is the switched-on genes that differ. In nuclear transfer we return the nucleus of a cell from the bottom to the top.

## Drugače: Iz vsakdanjega življenja

- **Differentiation:** the electrician has all the plans but opens only the folder with the wiring; the others are closed, not thrown away.
- **Stem cells:** an apprentice can still train as a bricklayer or a carpenter, but a master tiler does not become an electrician overnight.
- **Sex determination:** the SRY gene is a switch that selects one of two versions of the plan.
- **Cancer:** the bricklayer's accelerator has got stuck (oncogene) and his brake has failed (tumour suppressor gene), so he builds right over the windows.
- **Clone:** you put up a second house from the same plans; the location and the weather make it different.
- **Genetic diagnostics:** an inspection of the plans that finds a misprint before the wall collapses.

## Preveri se

? Which row of the table “cell → what it can become” is correct?
- zygote → only cells of the body, not the placenta
~ This is true of pluripotent cells. The zygote is totipotent and gives rise to the placenta too.
+ embryonic stem cells → all types of body cell
- blood-forming stem cell → neurons and muscle cells too
~ A blood-forming stem cell is multipotent: it gives rise only to blood cells.
- neuron → muscle cells too, if needed
~ A neuron is differentiated; its genes remain, but it does not become another type of cell.
> Embryonic stem cells are pluripotent: they give rise to all cells of the body, but not to the placenta.

? Estimate: approximately how many successive doublings does one cell need to produce $10^{12}$ cells?
- $12$
~ $12$ is the exponent of ten; each doubling only doubles the number.
+ about $40$
- about $5 \cdot 10^{11}$
~ It would be so if each doubling added two cells. The number is multiplied by $2$.
- about $1000$
~ Already $2^{10} \approx 1000$; $1000$ doublings would give far more cells.
> $2^{10} \approx 10^3$, so $10^{12} = (10^3)^4 \approx 2^{40}$. More precisely $\log_2 10^{12} \approx 39.9$.

? Why do older people get cancer more often?
- Because cancer is inherited and the inherited genes are expressed only in old age.
~ Most mutations for cancer arise in body cells and are not inherited.
+ Because several mutations have to accumulate in the same cell, which takes many years.
- Because a single mutation needs decades to be expressed.
~ One mutation is usually not enough: both the accelerator and the brake have to fail.
> Over the years there are more divisions and more contact with UV light or tobacco, so mutations in accelerators and brakes accumulate.

? A son has haemophilia, but his parents are healthy. From whom did he get the haemophilia allele?
+ from his mother, who is a carrier
- from his father
~ The father gave his son the Y chromosome; the haemophilia allele is on X.
- one allele from each parent
~ This is how genes on autosomes are inherited (ABO). A son has only one X.
> A son gets his only X from his mother. Since she is healthy, she has one normal and one faulty allele: she is a carrier.

? A cat is being cloned: the nucleus of a skin cell from cat A is transferred into an egg cell without a nucleus from cat B, and the kitten develops in cat C. Which statement is correct?
- The kitten has half of its genes from A and half from B.
~ That is the case in sexual reproduction; egg cell B has no nucleus.
+ The nuclear genes are from cat A, but the mitochondrial DNA is from cat B.
- The kitten is genetically completely identical to cat A, in the mitochondria too.
~ Mitochondria are in the cytoplasm of the egg cell, which is from cat B.
- The kitten resembles cat C, because it developed in her.
~ A surrogate mother gives the embryo food and an environment, not genes.
> The nucleus, and so almost all the genes, is from A; the mitochondria are contributed by the egg cell of cat B.

<<RACUN
vrednost: 6.2*2 | 12.4
vrednost: 6.2*10^9*2/8 | 1.55*10^9
vrednost: 2^45 | 35184372088832
vrednost: 1/2 | 0.5
vrednost: (1/2)^4 | 1/16
vrednost: log(10^9, 2) | 29.897
vrednost: 30*100 | 3000
vrednost: 3000/365 | 8.2
vrednost: 2^10 | 1024
vrednost: 10*100 | 1000
vrednost: 1000/365 | 2.7
vrednost: log(10^12, 2) | 39.86
>>

:::simboli
P | probability | | – | a number between $0$ and $1$
N | number of cells | N = 2^n | –
n | number of doublings | n = \log_2 N | –
t | growth time | t = n \cdot t_d | day
t_d | time of one doubling | | day
:::
