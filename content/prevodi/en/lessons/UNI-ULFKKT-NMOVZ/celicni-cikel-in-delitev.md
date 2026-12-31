---
izvirnik: 616531f65abf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Every year the same statement turns up in mid-term tests: “Meiosis is just mitosis that happens twice in a row.” It sounds convincing, since both divisions have a prophase, metaphase, anaphase and telophase.

Let us test the statement with a number. A human cell has $46$ chromosomes. Mitosis gives two cells with $46$ chromosomes each. Another mitosis of each daughter cell would give four cells, again with $46$ chromosomes each. But an egg cell and a sperm cell have $23$ each. So something does not add up.

Before division a cell doubles its DNA, checks the copies and distributes them. When the controls fail, cells with the wrong number of chromosomes or with errors in their DNA arise: the beginning of many tumours and the cause of trisomies such as Down syndrome.

## Razlaga

**Starting point: what is divided.** A chromosome is one long DNA double helix with proteins. In a human body (somatic) cell the chromosomes come in pairs: one chromosome from the mother, one from the father. Two such chromosomes are called **homologous chromosomes**. They carry the same genes but may carry different alleles. A cell with two sets is **diploid** ($2n = 46$), and a cell with one set is **haploid** ($n = 23$).

**The cell cycle.** A cell spends most of its time in **interphase**. This has three parts:

- **G1**: the cell grows, expresses genes and “decides” whether it will divide;
- **S**: DNA replication; every chromosome gets a copy;
- **G2**: the cell checks the replicated DNA and prepares for division.

After S phase every chromosome consists of two identical DNA molecules, the **sister chromatids**. They are held together by a protein ring, **cohesin**, most tightly at the **centromere**. The number of chromosomes does not change in S phase; only the amount of DNA doubles. The amount of DNA in a haploid set is denoted by $c$, so a cell has $2c$ in G1 and $4c$ in G2.

**The counting rule.** A chromosome is one DNA molecule with proteins or, after S phase, two sister chromatids joined at the centromere. We therefore count chromosomes by their centromeres: the number of chromosomes increases only when the sister chromatids separate. The table for humans ($2n = 46$) already mentions the phases of mitosis and meiosis that we explain below; come back to it once you have met them.

| Stage | Chromosomes | Chromatids | DNA |
|---|---|---|---|
| G1 | $2n = 46$ | $46$ | $2c$ |
| G2, metaphase of mitosis or metaphase I | $46$ | $92$ | $4c$ |
| anaphase of mitosis (whole cell) | $92$ | $92$ | $4c$ |
| after meiosis I (e.g. metaphase II) | $n = 23$ | $46$ | $2c$ |
| after meiosis II | $23$ | $23$ | $c$ |

Interphase is followed by **M phase**: the division of the nucleus (mitosis or meiosis) and the division of the cytoplasm (**cytokinesis**).

**Mitosis: a copy identical to the original.** Mitosis turns one diploid cell into two identical diploid cells.

1. *Prophase*: the chromosomes condense, and the **spindle** of microtubules begins to grow from the centrosomes.
2. *Prometaphase*: the nuclear envelope breaks down, and the microtubules attach to the **kinetochores**, protein plates on the centromeres. Each sister chromatid has its own kinetochore.
3. *Metaphase*: all the chromosomes line up in the equatorial plane. The sister chromatids are attached to opposite poles.
4. *Anaphase*: the enzyme separase cuts the cohesin. The sister chromatids separate and become independent chromosomes.
5. *Telophase and cytokinesis*: a nucleus forms around each group of chromosomes, and the cell divides.

:::premisli
Suppose a cell skipped S phase and entered mitosis. What would the daughter cells get?
---
The chromosomes would have no sister chromatids, so there would be nothing for the spindle to separate evenly. The cells would get random, incomplete DNA. That is why the G2/M checkpoint requires completed replication.
:::

**Meiosis: built from its differences from mitosis.** Meiosis takes place in germ-line cells and gives four haploid cells from one diploid cell. It is preceded by one S phase and consists of two divisions with no replication in between. It differs from mitosis in four respects:

1. **Pairing of homologous chromosomes.** In prophase I the homologous chromosomes align precisely along their whole length (synapsis). This forms a **bivalent**: two chromosomes, four chromatids. In mitosis the homologues do not pair.
2. **Crossing-over.** The cell exchanges pieces of DNA between non-sister chromatids of the homologues. We see the site of exchange as a **chiasma**. After this the chromatids are a mixture of maternal and paternal alleles.
3. **Meiosis I separates homologues, not sister chromatids.** In metaphase I it is the bivalents that are at the equator. The kinetochores of both sister chromatids of one chromosome face the same pole. In anaphase I one homologue goes to one pole and the other to the other. Separase cuts only the cohesin on the arms (this releases the chiasmata), while the cohesin at the centromere remains, because it is protected by the protein shugoshin. The chromosomes therefore still have two chromatids each. After meiosis I the cell is already haploid: $23$ chromosomes, but $46$ chromatids.
4. **Meiosis II is similar to mitosis, but without an S phase.** Only now do the sister chromatids separate. This gives four cells with $n$ chromosomes and $c$ of DNA.

The orientation of each bivalent in metaphase I is random. Every gamete therefore gets its own combination of maternal and paternal chromosomes (independent assortment).

**Proposition.** Let a cell have $n$ pairs of homologous chromosomes, and let each bivalent in metaphase I orient itself independently of the others, with equal probability to one side or the other. Then, without crossing-over, $2^n$ different gametes can form, each with probability $(1/2)^n$.

*Proof.* From each pair either the maternal or the paternal homologue goes into the gamete: $2$ possibilities. The choices are independent, so by the product rule the numbers of possibilities and the probabilities multiply: $2 \cdot 2 \cdots 2 = 2^n$ and $(1/2)^n$. Since a zygote forms from two independent gametes, the number of different zygotes for two parents is $2^n \cdot 2^n = 4^n$.

A comparison in one place:

| Property | Mitosis | Meiosis |
|---|---|---|
| Where | body cells | germ-line cells |
| Divisions after S phase | one | two |
| What separates in anaphase | sister chromatids | I: homologues, II: chromatids |
| Result | 2 identical cells, $2n$ | 4 different cells, $n$ |

So the statement from the introduction is not true: two mitoses would require two S phases and would give four diploid copies.

:::premisli
A classmate claims: “Every division halves the number of chromosomes, because one cell becomes two.” For DNA this is true ($4c \to 2c \to c$). But why does only meiosis I halve the number of chromosomes, and meiosis II does not?
---
Because in anaphase I the homologous chromosomes go to different poles: each cell gets only one of the pair. In meiosis II the sister chromatids separate, which preserves the number of chromosomes (as in mitosis) but halves the amount of DNA from $2c$ to $c$.
:::

**Checkpoints: the cell's building inspectors.** The transitions between phases are driven by **cyclin-dependent kinases** (CDKs). These are enzymes that phosphorylate target proteins, but they are active only when the appropriate cyclin is bound to them. The concentration of cyclins rises and falls during the cycle because the cell synthesises them and then degrades them. A checkpoint is a mechanism that holds back the activation of the next step until a condition is met.

- **G1/S (the restriction point)**: is the cell large enough, does it have growth factors, is the DNA undamaged? If there is damage, the protein **p53** is stabilised and triggers transcription of the gene for the CDK inhibitor p21. The cycle stops so that the DNA can be repaired; if the repair fails, p53 triggers apoptosis.
- **G2/M**: is all the DNA replicated and free of breaks? Only then is the complex of CDK1 with cyclin B activated, which starts mitosis.
- **The spindle checkpoint (metaphase → anaphase)**: is every kinetochore attached and under tension? A single unattached kinetochore sends out a signal that inhibits the APC/C complex (which marks proteins for degradation). As long as APC/C is inhibited, securin, the inhibitor of separase, is not degraded and separase cannot cut the cohesin.

Mutations in the gene for p53 are common in tumours. An error in the separation of chromosomes in meiosis (**nondisjunction**) gives a gamete with $n + 1$ or $n - 1$ chromosomes (**aneuploidy**); after fertilisation this leads, for example, to trisomy 21. If the homologues fail to separate in meiosis I, all four gametes are aneuploid; if the sister chromatids fail to separate in meiosis II in one of the cells, only two are aneuploid.

**Duration of the phases.** The proportion of cells in mitosis is the **mitotic index** $N_{\mathrm{M}}/N$. If a culture is unsynchronised and the cells are evenly distributed over the cycle, the proportion of cells in a phase is equal to the proportion of time that the phase takes up in a cycle of length $T$: $t_{\mathrm{phase}} \approx \dfrac{N_{\mathrm{phase}}}{N} \cdot T$. This is because every cell passes through all the phases in the time $T$.

## Rešeni primeri

### Example 1 (easier): counting through the cycle

A human cell in G1 has $46$ chromosomes and $6.4\,\mathrm{pg}$ of DNA. How many chromosomes, how many chromatids and how much DNA does it have in G2, and how many and how much does each daughter cell have after mitosis?

**Podatki:** $2n = 46$, mass of DNA in G1 $m_{\mathrm{G1}} = 6.4\,\mathrm{pg}$
**Iščemo:** the number of chromosomes, the number of chromatids and the mass of DNA in G2 and after mitosis

:::formula
S phase: chromosomes stay the same, chromatids and DNA $\times 2$. Mitosis: each daughter cell gets one chromatid from each pair of sister chromatids.
:::

**Rešitev:**

1. In G1 every chromosome has one chromatid: $46$ chromosomes, $46$ chromatids.
2. In S phase the DNA doubles, not the number of chromosomes, so in G2: $46$ chromosomes, $46 \cdot 2 = 92$ chromatids.
3. Mass of DNA in G2: $6.4 \cdot 2 = 12.8$, that is, $12.8\,\mathrm{pg}$.
4. In anaphase the chromatids separate, and each pole gets $92 / 2 = 46$ chromosomes with one chromatid.
5. Answer: in G2 the cell has $46$ chromosomes, $92$ chromatids and $12.8\,\mathrm{pg}$ of DNA; each daughter cell again has $46$ chromosomes, $46$ chromatids and $6.4\,\mathrm{pg}$ of DNA.

### Example 2: how many different sets of plans

In metaphase I each bivalent randomly “chooses” which homologue goes into which cell, as if for each of the $23$ floors of a building we were choosing between the plans of two architects. How many different gametes can form in humans through independent assortment alone? And how many in the fruit fly with $2n = 8$?

**Podatki:** human $n = 23$ pairs, fruit fly $2n = 8$, each pair has $2$ possibilities
**Iščemo:** the number of different combinations of chromosomes in a gamete

:::formula
Number of combinations $= 2^n$
:::

**Rešitev:**

1. Each pair orients itself independently of the others, so we multiply the possibilities: $2 \cdot 2 \cdot \ldots \cdot 2 = 2^n$.
2. Human: $2^{23} = 8\,388\,608$.
3. Fruit fly: $n = 8 / 2 = 4$, so $2^4 = 16$.
4. Answer: a human can make $8\,388\,608$ different gametes, a fruit fly $16$. Crossing-over adds many more new combinations to this.

### Example 3 (harder): how long the phases of the cycle last

In an unsynchronised culture of human cells the number of cells increases from $1.0 \cdot 10^{5}$ to $8.0 \cdot 10^{5}$ in $66\,\mathrm{h}$; all the cells divide. On a slide you count $400$ cells: $20$ of them are in mitosis; of the rest, $180$ have a DNA content of $2c$ (G1), $120$ are labelled after a short pulse of EdU (a thymidine analogue) (S), and the others have $4c$ (G2). Estimate the length of the cycle and the duration of all four phases.

**Podatki:** $t = 66\,\mathrm{h}$, ratio of cell numbers $8.0 \cdot 10^{5} / 1.0 \cdot 10^{5}$, $N = 400$, $N_{\mathrm{M}} = 20$, $N_{\mathrm{G1}} = 180$, $N_{\mathrm{S}} = 120$
**Iščemo:** the length of the cycle $T$ and $t_{\mathrm{G1}}$, $t_{\mathrm{S}}$, $t_{\mathrm{G2}}$ and $t_{\mathrm{M}}$

:::formula
$\dfrac{N_t}{N_0} = 2^{t/T}$, $\quad t_{\mathrm{phase}} \approx \dfrac{N_{\mathrm{phase}}}{N} \cdot T$
:::

**Rešitev:**

1. In one cycle each cell divides into two, so the length of the cycle is equal to the doubling time of the population. The ratio $8.0 \cdot 10^{5} / 1.0 \cdot 10^{5} = 8 = 2^3$ means $3$ cycles, so $T = 66 / 3 = 22\,\mathrm{h}$.
2. The cells are unsynchronised, so the proportion of cells in a phase is approximately equal to the proportion of time taken by the phase. Mitosis: $20 / 400 = 0.05$, so $t_{\mathrm{M}} \approx 0.05 \cdot 22 = 1.1$, that is, $1.1\,\mathrm{h}$.
3. G1: $180 / 400 \cdot 22 = 9.9$, that is, $9.9\,\mathrm{h}$.
4. S: EdU is incorporated only into DNA that is being replicated: $120 / 400 \cdot 22 = 6.6$, that is, $6.6\,\mathrm{h}$.
5. G2: $400 - 20 - 180 - 120 = 80$ cells, $80 / 400 \cdot 22 = 4.4$, that is, $4.4\,\mathrm{h}$.
6. Check: $1.1 + 9.9 + 6.6 + 4.4 = 22$, which is exactly $T$.
7. Answer: the cycle lasts $22\,\mathrm{h}$; G1 about $9.9\,\mathrm{h}$, S about $6.6\,\mathrm{h}$, G2 about $4.4\,\mathrm{h}$ and mitosis about $1.1\,\mathrm{h}$.

In a growing culture there are more young cells (every division gives two), so the estimate for the late phases is too short; more precisely $t_{\mathrm{M}} = T \log_2 (1 + N_{\mathrm{M}}/N)$, about $1.5\,\mathrm{h}$.

### Example 4: your turn

The tomato has $2n = 24$. How many chromosomes and chromatids are there in a cell in anaphase of mitosis (counting the whole cell, before cytokinesis), and how many in one cell in metaphase II?

**Podatki:** $2n = 24$, phase 1: anaphase of mitosis, phase 2: metaphase II
**Iščemo:** the number of chromosomes and chromatids in both phases

:::formula
A separated sister chromatid counts as an independent chromosome. Meiosis I halves the number of chromosomes, but the chromatids stay joined.
:::

**Rešitev:**

1. After S phase the cell has $24$ chromosomes and $24 \cdot 2 = 48$ chromatids.
2. In anaphase of mitosis the sister chromatids separate. How many chromosomes are there in the cell now?
3. After meiosis I each cell gets only one homologue from each pair. How many chromosomes and chromatids are there in metaphase II?

:::premisli
Work out both phases, then check.
---
Anaphase of mitosis: $48$ chromosomes with one chromatid, $48$ chromatids in total (each chromatid has become a chromosome). Metaphase II: $24 / 2 = 12$ chromosomes, each with two chromatids, $24$ chromatids in total.
:::

## Pogoste napake

- **“Meiosis is double mitosis.”** Because the phases are the same, meiosis looks like a repetition. But two mitoses would need two S phases and would not halve the chromosomes. Correct: one S phase, meiosis I separates homologues, meiosis II sister chromatids.
- **“DNA doubles in mitosis.”** Because the chromosomes are seen doubled during mitosis, students think that this is where they double. DNA doubles in S phase of interphase; in mitosis the copies are only distributed.
- **Counting chromatids as chromosomes.** For G2 of a human cell a student writes “$92$ chromosomes”. We count chromosomes by their centromeres; there are more of them only when the chromatids separate in anaphase.
- **“Homologous chromosomes are sister chromatids.”** Both are “pairs”, so they get confused. Sister chromatids are identical copies from S phase; homologues are chromosomes from the two parents with different alleles.
- **“A checkpoint repairs the error.”** A checkpoint itself repairs nothing. It only stops the cycle (by inhibiting CDK or APC/C) to give the repair systems time, or triggers apoptosis.

## Povzetek

- Cell cycle: G1 → S (DNA replication) → G2 → M (nuclear division and cytokinesis).
- After S phase a chromosome has two sister chromatids held together by cohesin; the number of chromosomes stays the same, the DNA doubles ($2c \to 4c$).
- Mitosis: separase cuts the cohesin, the sister chromatids separate; two identical diploid cells form.
- Meiosis: one S phase, two divisions. Meiosis I (pairing, crossing-over, separation of homologues) halves the number of chromosomes; meiosis II separates sister chromatids. Four different haploid cells form; independent assortment gives $2^n$ combinations.
- The G1/S, G2/M and spindle checkpoints hold back the cycle through CDKs with cyclins, p53 and APC/C until the condition is met.
- Failure of the checkpoints leads to tumours, an error in meiosis to aneuploidy (e.g. trisomy 21).

## Za izpit

You should be able to state:

- precise definitions: chromosome (counting by centromeres), sister chromatids, homologous chromosomes, diploid and haploid cell, $n$ and $c$;
- the number of chromosomes and chromatids and the amount of DNA in each phase of mitosis and meiosis (the table in the explanation);
- four differences between meiosis and mitosis, and why meiosis I halves the number of chromosomes but meiosis II does not;
- the proposition on $2^n$ combinations with its proof, and the consequences of nondisjunction in meiosis I and meiosis II;
- the molecular mechanism of the G1/S (p53, p21), G2/M (CDK1 with cyclin B) and spindle (APC/C, securin, separase, cohesin) checkpoints.

### Task 1

Rye has $2n = 14$, and a cell in G1 contains approximately $16\,\mathrm{pg}$ of DNA. (a) How many chromosomes and chromatids and how much DNA are there in G2, in anaphase I (the whole cell), in one cell in metaphase II and in one cell after meiosis II? (b) How many combinations of chromosomes does independent assortment give, and what is the probability that a product of meiosis gets all the maternal chromosomes (without crossing-over)? (c) How many chromosomes do the four cells after meiosis have if one pair of homologues fails to separate in anaphase I, and how many if the sister chromatids fail to separate in anaphase II in one cell?

**Rešitev:**

1. The haploid number is $n = 14/2 = 7$, $2c = 16\,\mathrm{pg}$, so $c = 8\,\mathrm{pg}$.
2. G2: S phase doubles the DNA, not the chromosomes: $14$ chromosomes, $14 \cdot 2 = 28$ chromatids, $4c = 32\,\mathrm{pg}$.
3. Anaphase I: the homologues separate, not the chromatids, so the cell still has $14$ chromosomes, $28$ chromatids and $32\,\mathrm{pg}$.
4. Metaphase II: one homologue from each pair, $7$ chromosomes with two chromatids, $14$ chromatids and $2c = 16\,\mathrm{pg}$.
5. After meiosis II: $7$ chromosomes, $7$ chromatids, $c = 8\,\mathrm{pg}$.
6. Combinations: $2^7 = 128$; the probability that all the maternal homologues go into the same cell: $(1/2)^7 = 1/128 \approx 0.0078$.
7. Nondisjunction in anaphase I: both homologues go into the same cell ($8$ versus $6$ chromosomes); meiosis II proceeds normally, so this gives two cells with $n + 1 = 8$ and two with $n - 1 = 6$ chromosomes.
8. Nondisjunction in anaphase II: the unaffected cell gives two cells with $7$ chromosomes, the affected one gives one with $8$ and one with $6$.
9. Answer: G2 $14$/$28$/$32\,\mathrm{pg}$, anaphase I $14$/$28$/$32\,\mathrm{pg}$, metaphase II $7$/$14$/$16\,\mathrm{pg}$, after meiosis II $7$/$7$/$8\,\mathrm{pg}$; $128$ combinations, probability $1/128$; nondisjunction in meiosis I gives $8, 8, 6, 6$ chromosomes, and in meiosis II $7, 7, 8, 6$.

### Task 2

Explain why in anaphase I the homologous chromosomes separate while the sister chromatids stay together, and why meiosis I therefore halves the number of chromosomes but meiosis II does not. Then describe how the spindle checkpoint prevents anaphase as long as at least one kinetochore is still unattached.

**Rešitev:**

1. In prophase I the homologues pair up into a bivalent; they are held together by chiasmata and by the cohesin on the chromatid arms.
2. In metaphase I the kinetochores of the sister chromatids face the same pole, while the homologues face opposite poles.
3. In anaphase I separase cuts the cohesin on the arms; this releases the chiasmata, and the homologues travel to opposite poles. The cohesin at the centromere is protected by shugoshin, so the sister chromatids stay together.
4. Each daughter cell gets one chromosome from each pair: the number of chromosomes falls from $2n$ to $n$.
5. There is no S phase before meiosis II; the kinetochores of the sister chromatids face opposite poles, separase cuts the centromeric cohesin and each cell gets one chromatid, so the number of chromosomes stays $n$, while the DNA falls from $2c$ to $c$.
6. The spindle checkpoint: an unattached kinetochore sends out a signal that inhibits APC/C. As long as APC/C is inhibited, it does not mark securin and cyclin B for degradation in the proteasome.
7. Securin stays bound to separase, so separase cannot cut the cohesin and the sister chromatids stay together; the cell remains in metaphase.
8. When all the kinetochores are attached and under tension, APC/C is activated, securin is degraded, separase cuts the cohesin and anaphase begins. Since protein degradation is irreversible, the start of anaphase is irreversible too.

## Drugače: Na sliki

Draw the maternal chromosome with a thick line and the paternal one with a thin line; after S phase each is an “X”.

Mitosis, in metaphase:

:::risba skica
opis: Metaphase of mitosis. The spindle poles are on the left and right, and in the middle is the vertical dashed equatorial plane. On it are two X-shaped chromosomes, one above the other: the upper one, maternal, is drawn thick, and the lower one, paternal, thin. From each chromosome arrows point to both poles: the sister chromatids go to opposite poles.
območje: 0; 0 .. 12; 6
črta: 6; 0,95 -> 6; 5,05 | siva črtkano
točka: 1; 3 | pole | levo
točka: 11; 3 | pole | desno
črta: 5,6; 3,7 -> 6,4; 4,9 | modra debelo
črta: 5,6; 4,9 -> 6,4; 3,7 | modra debelo
črta: 5,6; 1,1 -> 6,4; 2,3 | oranžna
črta: 5,6; 2,3 -> 6,4; 1,1 | oranžna
puščica: 5,3; 4,2 -> 1,4; 3,2
puščica: 6,7; 4,2 -> 10,6; 3,2
puščica: 5,3; 1,8 -> 1,4; 2,8
puščica: 6,7; 1,8 -> 10,6; 2,8
napis: 6; 5,1 | maternal (thick) | nad | modra
napis: 6; 0,9 | paternal (thin) | pod | oranžna
:::

Each pole gets one thick and one thin line.

Meiosis I, in metaphase I:

:::risba skica
opis: Metaphase I of meiosis. The spindle poles are on the left and right, and in the middle is the vertical dashed equatorial plane. The X-shaped homologous chromosomes lie next to each other, each on its own side of the plane: the thick maternal one on the left, the thin paternal one on the right. From the maternal one a single arrow points to the left pole, from the paternal one a single arrow points to the right pole: each chromosome goes whole to its own pole.
območje: 0; 0 .. 12; 6
črta: 6; 0,4 -> 6; 5,6 | siva črtkano
točka: 1; 3 | pole | levo
točka: 11; 3 | pole | desno
črta: 4,8; 2,4 -> 5,6; 3,6 | modra debelo
črta: 4,8; 3,6 -> 5,6; 2,4 | modra debelo
črta: 6,4; 2,4 -> 7,2; 3,6 | oranžna
črta: 6,4; 3,6 -> 7,2; 2,4 | oranžna
puščica: 4,5; 3 -> 1,4; 3
puščica: 7,5; 3 -> 10,6; 3
napis: 5,2; 3,8 | maternal (thick) | nad levo | modra
napis: 6,8; 2,2 | paternal (thin) | pod desno | oranžna
:::

A whole thick “X” goes to one pole and a whole thin one to the other; in meiosis II the “X” comes apart as in mitosis.

## Drugače: Uporaba v stroki

- **Karyotyping.** Colchicine inhibits the spindle, and the cells remain in metaphase with condensed chromosomes; this is how trisomies are recognised in prenatal diagnosis.
- **Flow cytometry.** After staining the DNA we distinguish cells with $2c$ (G1), intermediate (S) and $4c$ (G2/M) content, and from the proportions we estimate the duration of the phases, as in Example 3.
- **Anticancer drugs.** Paclitaxel (Taxol) and the vinca alkaloids act on the microtubules of the spindle, while CDK4/6 inhibitors stop the cycle before the G1/S restriction point.
- **Plant breeding.** Breeders use colchicine to double the number of chromosomes and obtain polyploid varieties.

## Preveri se

? Which statement about the cell cycle is correct?
- DNA doubles in prophase of mitosis, when the chromosomes become visible.
~ In prophase the chromosomes are already doubled; they become visible because they condense. DNA doubles in S phase.
+ In G2 every chromosome has two sister chromatids, but the number of chromosomes is the same as in G1.
- The G1/S checkpoint itself repairs damaged DNA.
~ The checkpoint only stops the cycle (e.g. p53 → p21 inhibits CDK); DNA is repaired by repair enzymes.
- Meiosis I separates sister chromatids, and meiosis II homologous chromosomes.
~ The order is the reverse: homologues separate in meiosis I, sister chromatids in meiosis II.
> S phase doubles the DNA, not the chromosomes: in G2 there are $46$ chromosomes with two chromatids each.

? A dog has $2n = 78$. How many chromatids are there in a cell in metaphase I?
- $78$
~ This is the number of chromosomes. After S phase each has two chromatids.
- $39$
~ This is the number of chromosomes after meiosis I. In metaphase I the cell has not divided yet.
+ $156$
- $312$
~ This would be so after two S phases. Before meiosis the DNA doubles only once.
> In metaphase I there are $78$ chromosomes (in $39$ bivalents), each with two chromatids: $78 \cdot 2 = 156$.

? A student solved a problem: “Human cell in G2: $92$ chromosomes. After meiosis I: $46$ chromosomes. After meiosis II: $23$ chromosomes.” Where is the mistake?
- The only mistake is in the last line: after meiosis II there are $11.5$.
~ Meiosis II separates sister chromatids and does not reduce the number of chromosomes; there is no such thing as half a chromosome.
+ In the very first line: in G2 there are $46$ chromosomes with $92$ chromatids, and after meiosis I there are $23$ chromosomes.
- There is no mistake; every division halves the number of chromosomes.
~ Only meiosis I halves the number of chromosomes; meiosis II preserves it and halves only the DNA.
> The student counted chromatids as chromosomes. Correct: G2 $46$, after meiosis I $23$, after meiosis II $23$ chromosomes (with one chromatid).

? What do anaphase of mitosis and anaphase II of meiosis have in common that anaphase I does not?
- In both of them homologous chromosomes separate.
~ Homologues separate precisely in anaphase I, which is the exception.
- Both of them produce diploid cells.
~ After meiosis II the cells are haploid; diploid cells form only in mitosis.
+ In both of them separase cuts the cohesin at the centromere and the sister chromatids separate.
> In anaphase I the cohesin at the centromere is protected, so the sister chromatids stay together; they separate only in anaphase II, just as in mitosis.

? Taxol (paclitaxel) stabilises microtubules, so the spindle does not work properly. Why do cancer cells treated with Taxol stop in mitosis?
- Because Taxol inhibits DNA replication in S phase.
~ Taxol acts on microtubules, not on DNA polymerase; the cells do reach mitosis.
+ Because the kinetochores are not properly attached and under tension, so the spindle checkpoint inhibits APC/C and anaphase does not begin.
- Because p53 detects DNA damage and stops the cycle in G1.
~ That is the G1/S checkpoint; Taxol does not damage DNA, and the cells stop in metaphase.
> Until all the kinetochores are properly attached, the signal of the spindle checkpoint inhibits APC/C; securin is not degraded, separase stays inactive and the cell remains in metaphase.

:::simboli
n | number of chromosomes in one set (haploid number) | | – | in humans n = 23, a diploid cell has 2n
t_{\mathrm{phase}} | duration of a phase of the cell cycle | t_{\mathrm{phase}} \approx \dfrac{N_{\mathrm{phase}}}{N} \cdot T | h |
N_{\mathrm{phase}} | number of cells in this phase | | – |
N | number of all cells counted | | – |
T | duration of the whole cell cycle | | h |
t | observation time of the growth of the culture | | h |
N_t | number of cells after time t | N_t = N_0 \cdot 2^{t/T} | – |
N_0 | initial number of cells | | – |
N_{\mathrm{M}} | number of cells in mitosis | | – | the mitotic index is N_M/N
c | amount of DNA in a haploid set | | pg |
:::
