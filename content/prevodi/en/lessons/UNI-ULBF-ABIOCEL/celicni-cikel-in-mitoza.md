---
izvirnik: 09568c9b36cf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A cell culture laboratory is testing a new anti-cancer drug. Cancer cells are grown in two dishes: one with the drug and one without. After six hours the dish with the drug has almost the same number of cells as at the start, but under the microscope almost a third of its cells are round, with their chromosomes gathered in the middle. In the dish without the drug only a few per cent of the cells look like this. What did the drug do? And how can you work out, just from counting cells, how long a cell spends in each phase?

The answer lies in the cell cycle. Once you know its phases and checkpoints, you can calculate the duration of the phases from a single microscope slide and a single flow cytometer measurement, and from the proportion of cells in mitosis you can recognise where the drug stops the cycle.

## Razlaga

### 1. The cycle as a clock

**Definition.** The *cell cycle* is the sequence of events from the formation of a cell by division to its own division. We divide it into **interphase** (G1, S, G2) and **M phase** (mitosis and cytokinesis). The time of one full turn is the *generation time* $T$.

Imagine the cycle as a clock face. For a typical human cell in culture with $T = 24\,\mathrm{h}$, the phases are distributed roughly like this:

| phase | what happens | duration |
|---|---|---|
| G1 | cell growth | $\approx 11\,\mathrm{h}$ |
| S | DNA replication | $\approx 8\,\mathrm{h}$ |
| G2 | preparation | $\approx 4\,\mathrm{h}$ |
| M | division | $\approx 1\,\mathrm{h}$ |

In G1 the cell grows and makes proteins and organelles, in G2 it prepares for division, and M phase comprises mitosis and cytokinesis. On the clock mitosis is only a short segment, while interphase is almost the whole circle. This is why most cells on any slide are in interphase. Cells that no longer divide (neurons, most muscle cells) leave G1 for the resting phase **G0**. Liver cells are in G0, but return to the cycle when the liver is damaged.

What happens to the DNA? We denote the amount of DNA in the nucleus of a diploid cell in G1 by $2C$. In S phase each DNA molecule is replicated, so a cell in G2 has the amount $4C$. The number of chromosomes **does not change** in the process: after S phase a chromosome has two **sister chromatids**, held together by the protein complex **cohesin**. A human cell has $46$ chromosomes in both G1 and G2, but $46$ chromatids in G1 and $92$ in G2.

### 2. Mitosis in pictures

We describe mitosis with five successive pictures, as you see them in a light microscope.

1. **Prophase.** Chromatin condenses into visible chromosomes, each made of two chromatids. The centrosomes, duplicated in interphase, move apart towards the poles and the **mitotic spindle** of microtubules begins to grow between them.
2. **Prometaphase.** The nuclear envelope breaks down. At the centromere of each chromatid is a **kinetochore**, to which the spindle microtubules attach. Sister kinetochores attach to opposite poles.
3. **Metaphase.** The chromosomes line up in the **equatorial plane** in the middle of the cell. This is when the chromosomes are most condensed and easiest to count.
4. **Anaphase.** The enzyme **separase** cleaves cohesin. The sister chromatids separate and each becomes an independent chromosome. The kinetochore microtubules shorten and pull the chromosomes towards the poles (anaphase A), while the poles move apart (anaphase B).
5. **Telophase.** A new nuclear envelope forms around each of the two groups of chromosomes, the chromosomes decondense and the spindle disassembles.

**Cytokinesis** divides the cytoplasm. In an animal cell a **contractile ring** of actin and myosin II forms beneath the membrane in the plane of the former equator. The ring tightens like the drawstring of a bag, a **cleavage furrow** forms and the cell pinches in two. A plant cell has a rigid wall and cannot pinch. The microtubules between the nuclei form a **phragmoplast**, along which vesicles from the Golgi apparatus fuse. A **cell plate** forms and grows outwards from the middle until it fuses with the old wall.

:::premisli
A cell goes through mitosis, but cytokinesis does not take place. Predict what kind of cell you get and how many chromosomes it has.
---
You get one cell with two nuclei, each nucleus with the full diploid number of chromosomes ($46$ in humans). Such binucleate cells arise naturally, for example in the liver and in heart muscle.
:::

### 3. Checkpoints and what drives the cycle

The cycle is driven by **cyclin-dependent kinases** (CDKs). A kinase is active only when the appropriate **cyclin** binds to it. Cyclins are synthesised and degraded during the cycle, so kinase activity rises and falls in waves:

- cyclin D with CDK4/6 and cyclin E with CDK2 trigger the G1 → S transition;
- cyclin A with CDK2 drives S phase;
- cyclin B with CDK1 (the factor MPF) triggers entry into mitosis.

**Definition.** A *checkpoint* is a mechanism that stops the cycle until the condition for the next step is met.

| checkpoint | what it checks |
|---|---|
| G1/S (point R) | size, growth factors, DNA damage |
| G2/M | whether the DNA is replicated and undamaged |
| metaphase/anaphase | whether all the kinetochores are attached to the spindle |

At the **G1/S** checkpoint it is decided whether the cell will divide. Cyclin D-CDK4/6 phosphorylates the protein **Rb**, which then releases the transcription factor **E2F**. This switches on the genes for S phase. If the DNA is damaged, the protein **p53** accumulates and switches on the inhibitor **p21**. This inhibits the CDKs and the cycle halts until repair enzymes have repaired the damage.

At the **G2/M** checkpoint the cell checks whether all the DNA has been replicated and is undamaged. If not, CDK1 stays inhibited and the cell does not enter mitosis.

The **spindle checkpoint** (the metaphase-anaphase transition) is the most precise. Every kinetochore that is not correctly attached sends out a signal that inhibits the complex **APC/C**. When all are attached, APC/C tags with ubiquitin the separase inhibitor **securin** and cyclin B. Both are degraded in the proteasome: separase cleaves cohesin and anaphase begins, while the fall in cyclin B brings the cell out of mitosis. A single unattached kinetochore is enough to keep anaphase from starting.

:::premisli
The drugs called taxanes stabilise microtubules, so the spindle can neither shorten nor attach kinetochores properly. In which phase will cells accumulate, and why exactly there?
---
They will accumulate in mitosis, in metaphase or prometaphase. The spindle checkpoint detects incorrectly attached kinetochores and inhibits APC/C, so separase is not activated and anaphase does not start. This is the answer to the puzzle at the beginning: the drug stopped the cells in mitosis.
:::

### 4. From counting to time

How do we measure the duration of the phases if we cannot watch a cell for 24 hours? We make use of a **population**. In a culture that divides asynchronously, the proportion of cells in a given phase is approximately proportional to the duration of that phase. If $4\,\%$ of the cells are in mitosis, a cell spends about $4\,\%$ of the cycle in mitosis.

**Definition.** The *mitotic index* is the proportion of cells in mitosis:

$$I_\mathrm{M} = \frac{N_\mathrm{M}}{N}$$

We estimate the duration of a phase from

$$t_\mathrm{f} = f \cdot T$$

where $f$ is the proportion of cells in that phase. This is an approximation. In a growing culture there are more young cells than old ones, because each division produces two; a more accurate formula is in the section “More precisely”.

We obtain the generation time from the growth of the culture. If the cells are dividing, their number doubles every $T$:

$$N = N_0 \cdot 2^{t/T}$$

We measure the proportions of cells in G1, S and G2+M with a **flow cytometer**: we stain the DNA with a fluorescent dye that binds in proportion to the amount of DNA, and measure the brightness of each cell. The histogram has a peak at $2C$ (G1), a peak at $4C$ (G2 and M) and a plateau in between (S).

## Rešeni primeri

### Example 1: the mitotic index from a slide

On a stained slide of an onion root tip you count $1000$ cells, of which $42$ are in mitosis. The generation time of the cells is $24\,\mathrm{h}$. What is the mitotic index and how long does mitosis last?

**Podatki:** $N = 1000$, $N_\mathrm{M} = 42$, $T = 24\,\mathrm{h}$
**Iščemo:** the mitotic index $I_\mathrm{M}$ and the duration of mitosis $t_\mathrm{M}$

:::formula
$I_\mathrm{M} = \dfrac{N_\mathrm{M}}{N}$ and $t_\mathrm{M} = I_\mathrm{M} \cdot T$
:::

**Rešitev:**

1. $I_\mathrm{M} = \dfrac{42}{1000} = 0.042$, that is $4.2\,\%$.
2. $t_\mathrm{M} = 0.042 \cdot 24\,\mathrm{h} \approx 1.0\,\mathrm{h}$.
3. Answer: the mitotic index is $4.2\,\%$ and mitosis lasts about one hour. This is why you have to count many cells for a reliable index: among a hundred, only about four are in mitosis.

### Example 2: generation time from cell counts

You seed a culture with $2.0 \cdot 10^5$ cells. After $96\,\mathrm{h}$ an automated counter gives $3.2 \cdot 10^6$. What is the generation time?

**Podatki:** $N_0 = 2.0 \cdot 10^5$, $N = 3.2 \cdot 10^6$, $t = 96\,\mathrm{h}$
**Iščemo:** the generation time $T$

:::formula
$N = N_0 \cdot 2^{t/T}$, so $T = \dfrac{t}{\log_2 (N/N_0)}$
:::

**Rešitev:**

1. Ratio: $\dfrac{N}{N_0} = \dfrac{3.2 \cdot 10^6}{2.0 \cdot 10^5} = 16$.
2. Number of doublings: $\log_2 16 = 4$, because $2^4 = 16$.
3. $T = \dfrac{96\,\mathrm{h}}{4} = 24\,\mathrm{h}$.
4. Answer: the cells double every $24\,\mathrm{h}$. The calculation is valid if all the cells divide and none die.

### Example 3 (exam level): the duration of all phases and the effect of a drug

A culture grows from $1.0 \cdot 10^5$ to $8.0 \cdot 10^5$ cells in $72\,\mathrm{h}$. A flow cytometer measures $20\,000$ cells: $11\,000$ have $2C$, $3000$ have $4C$, and the rest are in between. On a slide the mitotic index is $4\,\%$. (a) Calculate the generation time and the durations of G1, S, G2 and M. (b) You add to the culture a drug that prevents the spindle from forming. Estimate what proportion of the cells will be in mitosis after $6\,\mathrm{h}$.

**Podatki:** $N_0 = 1.0 \cdot 10^5$, $N = 8.0 \cdot 10^5$, $t = 72\,\mathrm{h}$, $N_\mathrm{c} = 20\,000$, $N_{2C} = 11\,000$, $N_{4C} = 3000$, $I_\mathrm{M} = 0.04$, time with the drug $t_\mathrm{z} = 6\,\mathrm{h}$
**Iščemo:** $T$, $t_\mathrm{G1}$, $t_\mathrm{S}$, $t_\mathrm{G2}$, $t_\mathrm{M}$ and the proportion of cells in mitosis after $6\,\mathrm{h}$

:::formula
$T = \dfrac{t}{\log_2 (N/N_0)}$; $t_\mathrm{f} = f \cdot T$
:::

**Rešitev:**

1. Growth: $N/N_0 = 8$, which is $3$ doublings, so $T = 72\,\mathrm{h}/3 = 24\,\mathrm{h}$.
2. Proportions from the cytometer: G1 $= 11\,000/20\,000 = 0.55$; G2+M $= 3000/20\,000 = 0.15$; S $= 1 - 0.55 - 0.15 = 0.30$.
3. Durations: $t_\mathrm{G1} = 0.55 \cdot 24 = 13.2\,\mathrm{h}$; $t_\mathrm{S} = 0.30 \cdot 24 = 7.2\,\mathrm{h}$; G2 and M together $0.15 \cdot 24 = 3.6\,\mathrm{h}$.
4. The cytometer does not distinguish G2 from M, because both have $4C$. We separate out mitosis with the microscope: $t_\mathrm{M} = 0.04 \cdot 24 = 0.96\,\mathrm{h}$, so $t_\mathrm{G2} = 3.6 - 0.96 = 2.64\,\mathrm{h}$.
5. (b) Without a spindle, the spindle checkpoint stops the cells in mitosis and none leave it. In $6\,\mathrm{h}$ all the cells that were less than $6\,\mathrm{h}$ away from mitosis enter it: approximately $6/24 = 0.25$ of all cells. To these we add the $0.04$ that were already in mitosis.
6. Answer: $T = 24\,\mathrm{h}$; G1 lasts about $13.2\,\mathrm{h}$, S $7.2\,\mathrm{h}$, G2 $2.6\,\mathrm{h}$ and M about $1\,\mathrm{h}$. After $6\,\mathrm{h}$ with the drug about $29\,\%$ of the cells will be in mitosis. This is the picture from the opening puzzle.

### Example 4: your turn

For an experiment you need $1.0 \cdot 10^8$ cells, but you have $1.0 \cdot 10^6$. The generation time is $20\,\mathrm{h}$. How long must you grow the cells?

**Podatki:** $N_0 = 1.0 \cdot 10^6$, $N = 1.0 \cdot 10^8$, $T = 20\,\mathrm{h}$
**Iščemo:** the culture time $t$

:::formula
$t = T \cdot \log_2 \dfrac{N}{N_0}$
:::

**Rešitev:**

1. The ratio is $\dfrac{N}{N_0} = 100$.
2. Calculate the number of doublings and the time.

:::premisli
How many doublings are needed, and how many hours is that?
---
$\log_2 100 = \dfrac{\ln 100}{\ln 2} \approx 6.64$ doublings, so $t \approx 6.64 \cdot 20\,\mathrm{h} \approx 133\,\mathrm{h}$, which is about $5.5$ days.
:::

## Pogoste napake

- **“In S phase the number of chromosomes doubles.”** The DNA doubles, but there are still $46$ chromosomes; each now has two chromatids. The number of chromosomes doubles only in anaphase, when the chromatids separate.
- **“Interphase is rest.”** In interphase the cell grows, synthesises proteins, and duplicates its DNA and centrosome. Only a cell in G0 is resting, and even that carries out its task in the tissue.
- **“Mitosis and cell division are the same.”** Mitosis is the division of the nucleus, cytokinesis the division of the cytoplasm. Mitosis can take place without cytokinesis, producing a binucleate cell.
- **“The proportion of cells in a phase is the duration of the phase.”** The proportion has no unit; you get the duration only when you multiply it by the generation time. Even then it is only an approximation for an asynchronous culture.
- **“The chromatids separate because the spindle tears them apart.”** The spindle pulls, but the chromatids stay together until separase cleaves cohesin. Pulling without cleavage stops the cell in metaphase.

## Povzetek

- Cell cycle: G1 (growth), S (DNA replication, $2C \to 4C$), G2 (preparation), M (mitosis and cytokinesis). From G1 a cell can leave for G0.
- Mitosis: prophase, prometaphase (breakdown of the envelope, attachment to kinetochores), metaphase (equatorial plane), anaphase (separase cleaves cohesin, the chromatids move to the poles), telophase.
- Cytokinesis: in animals a contractile ring of actin and myosin, in plants a phragmoplast and cell plate.
- Drive: cyclins and CDKs. Checkpoints: G1/S (Rb, E2F, p53, p21), G2/M (replicated, undamaged DNA), spindle (all kinetochores attached, APC/C, securin, separase).
- Measurement: $I_\mathrm{M} = N_\mathrm{M}/N$, $t_\mathrm{f} \approx f T$, $N = N_0 \cdot 2^{t/T}$; a cytometer distinguishes $2C$, S and $4C$.

## Za izpit

You need to be able to state:

- the phases of the cell cycle and of mitosis in the correct order, with the events and the numbers of chromosomes and chromatids in each;
- how cytokinesis takes place in an animal and in a plant cell, and why the two differ;
- all three checkpoints: what they check and which molecules they use to stop the cycle;
- the roles of cohesin, separase, securin and APC/C in the transition to anaphase;
- how to calculate the duration of the phases from the mitotic index, culture growth and cytometry.

### Task 1

A culture grows from $5.0 \cdot 10^4$ to $4.0 \cdot 10^5$ cells in $66\,\mathrm{h}$. A cytometer shows $50\,\%$ of the cells in G1, $35\,\%$ in S and $15\,\%$ in G2+M, and the mitotic index is $5\,\%$. (a) Calculate the generation time and the durations of all four phases using the approximation $t_\mathrm{f} = f T$. (b) For the last phase of the cycle in a growing culture the exact relation is $t_\mathrm{M} = T \log_2 (1 + I_\mathrm{M})$. Calculate $t_\mathrm{M}$ in this way too, and state by what percentage the approximation is wrong.

**Rešitev:**

1. $N/N_0 = 8$, that is $3$ doublings and $T = 66/3 = 22\,\mathrm{h}$.
2. $t_\mathrm{G1} = 0.50 \cdot 22 = 11\,\mathrm{h}$, $t_\mathrm{S} = 0.35 \cdot 22 = 7.7\,\mathrm{h}$, G2+M $= 0.15 \cdot 22 = 3.3\,\mathrm{h}$.
3. $t_\mathrm{M} = 0.05 \cdot 22 = 1.1\,\mathrm{h}$, so $t_\mathrm{G2} = 3.3 - 1.1 = 2.2\,\mathrm{h}$.
4. (b) $t_\mathrm{M} = 22 \cdot \log_2 1.05 = 22 \cdot 0.0704 \approx 1.55\,\mathrm{h}$.
5. The approximation $1.1\,\mathrm{h}$ is too small by $1 - 1.1/1.55 \approx 0.29$, that is, by about $29\,\%$.
6. Answer: $T = 22\,\mathrm{h}$; G1 $11\,\mathrm{h}$, S $7.7\,\mathrm{h}$, G2 $2.2\,\mathrm{h}$, M $1.1\,\mathrm{h}$ by the approximation and $1.55\,\mathrm{h}$ exactly. The approximation underestimates the duration of the last phase, because in a growing culture there are fewer old cells than there would be with a uniform distribution.

### Task 2

Describe the spindle checkpoint precisely. Explain why the separation of sister chromatids is irreversible and why, before it, the cell must wait for the attachment of **all** the kinetochores and not just most of them.

**Rešitev:**

1. Unattached or incorrectly attached kinetochores send out a signal that inhibits APC/C together with its activator.
2. When all the kinetochores are attached and under tension towards opposite poles, the inhibition stops. APC/C tags securin and cyclin B with ubiquitin, and the proteasome degrades them.
3. Without securin, separase is active and cleaves cohesin. During mitosis the cell can no longer put cohesin back together, and protein degradation is irreversible: the separated chromatids cannot be joined again.
4. If the cell began anaphase with one unattached kinetochore, both chromatids of that chromosome could go to the same pole. One daughter cell would have one chromosome too many, the other one too few (**aneuploidy**). That is why a single unattached kinetochore is enough to keep anaphase from starting.
5. The fall in cyclin B also lowers the activity of CDK1 and makes telophase and cytokinesis possible.

### Task 3

A cell has the diploid number $2n = 8$ and, in G1, $3.0\,\mathrm{pg}$ of DNA in its nucleus. For G1, G2, metaphase, anaphase (the whole cell) and each daughter cell after cytokinesis, state the number of chromosomes, the number of chromatids and the amount of DNA.

**Rešitev:**

1. G1: $8$ chromosomes, $8$ chromatids, $3.0\,\mathrm{pg}$ ($2C$).
2. G2: the DNA has been replicated; there are still $8$ chromosomes, $16$ chromatids, DNA $6.0\,\mathrm{pg}$ ($4C$).
3. Metaphase: the same as G2, $8$ chromosomes with two chromatids each, $6.0\,\mathrm{pg}$.
4. Anaphase: the chromatids have separated and each is a chromosome: $16$ chromosomes, $16$ chromatids, still $6.0\,\mathrm{pg}$ in one cell.
5. Daughter cell: $8$ chromosomes, $8$ chromatids, $3.0\,\mathrm{pg}$, the same as the parent cell in G1.

## Drugače: Z analogijo

The cell cycle is like printing and binding a book in two copies.

- G1: the printing house buys paper and checks whether the order has been confirmed at all (point R).
- S: it prints every page twice and fastens the two copies together with a paper clip (cohesin).
- G2: an inspector checks that all the pages have been printed and are free of errors.
- Mitosis: each pair of pages is attached to two conveyor belts that run in opposite directions. Only when every single pair is attached to the belts does a worker cut all the clips at once (separase).
- Cytokinesis: the two piles are separated into two boxes.

If the worker cut the clips while one pair was still unattached, both copies of that page could end up in the same box. One book would have the page twice, and the other would not have it at all. This is aneuploidy.

## Drugače: Uporaba v stroki

- *Karyotyping.* In a genetics laboratory lymphocytes are stimulated to divide and colchicine is added, which prevents the spindle from forming. The cells halt in metaphase, where the chromosomes are most condensed, so they can be counted and arranged in a karyogram.
- *Oncology.* Pathologists stain for the protein Ki-67, which is present in all phases except G0. The proportion of stained nuclei tells them how fast a tumour is growing and influences the choice of treatment.
- *Drugs.* Taxanes and vinca alkaloids act on microtubules and stop cells in mitosis; CDK4/6 inhibitors stop cells in G1 and are used in some types of breast cancer. Side effects (hair loss, fewer blood cells) affect tissues in which cells divide rapidly.
- *Biotechnology.* In protein production in a bioreactor, the generation time of the cells is monitored in order to find out when the culture passes from growth to the phase in which the cells produce most.

## Drugače: Bolj natančno

In an asynchronous culture that is growing exponentially, the distribution of cells by age $a$ (the time since the last division) is decreasing: the number of cells of age $a$ is proportional to $2^{-a/T}$. There are twice as many new cells as cells just about to divide. The proportion of cells aged between $a_1$ and $a_2$ is therefore

$$f = 2^{1 - a_1/T} - 2^{1 - a_2/T}$$

For the last phase ($a_2 = T$, $a_1 = T - t_\mathrm{M}$) it follows that $f = 2^{t_\mathrm{M}/T} - 1$, so $t_\mathrm{M} = T \log_2 (1 + f)$. For small $f$ this is approximately $1.44 \cdot f T$, so the simple approximation $t = fT$ underestimates the last phase by about $30\,\%$ and overestimates the first phase, G1. In tissues where most cells do not divide, the deviations are even larger, because some of the cells are not moving through the cycle at all (growth fraction).

## Preveri se

? Estimate without a calculator: in an asynchronous culture with a generation time of $30\,\mathrm{h}$, $2\,\%$ of the cells are in mitosis. Roughly how long does mitosis last?
- About $2\,\mathrm{h}$.
~ A percentage is not a time: you must multiply the proportion of cells by the generation time.
+ About $0.6\,\mathrm{h}$, that is, just over half an hour.
- About $15\,\mathrm{h}$.
~ This is $30/2$: the generation time has been divided by the percentage instead of multiplied by the proportion $0.02$.
> $t_\mathrm{M} \approx 0.02 \cdot 30\,\mathrm{h} = 0.6\,\mathrm{h}$. The more accurate relation from the section “More precisely” gives $30\,\mathrm{h} \cdot \log_2 1.02 \approx 0.86\,\mathrm{h}$.

? A human cell in G1 has $46$ chromosomes. How many chromatids does the same cell have in metaphase of mitosis?
- $46$
~ This is the number of chromosomes; after S phase each chromosome has two chromatids.
- $23$
~ Half the number is characteristic of gametes after meiosis, not of mitosis.
+ $92$
> In S phase the DNA is replicated: $46$ chromosomes with $2$ chromatids each make $92$ chromatids.

? A cell has a defective p53 gene, and in addition radiation damages its DNA. What is most likely to happen?
- The cell stops in G1 until the damage has been repaired.
~ The arrest in G1 is the job of p53 and p21; without p53 it does not happen.
+ The cell continues the cycle and passes the damaged DNA on to its daughter cells.
- The cell enters anaphase immediately because the spindle checkpoint switches off.
~ The spindle checkpoint checks the attachment of kinetochores, not DNA damage, and does not depend on p53.
> Without p53, p21 is not switched on, the CDKs are not inhibited and the cell enters S phase despite the damage. The G2/M checkpoint may still hold it up for a short time, but without p53 this arrest does not last long enough. That is why p53 defects are common in cancer.

? To a culture with a generation time of $24\,\mathrm{h}$ you add a drug that stops cells in mitosis, and after $24\,\mathrm{h}$ you measure it with a flow cytometer. Which outcome (proportions of cells with $2C$, in between, and with $4C$) matches this culture?
- $2C$: $55\,\%$; in between: $30\,\%$; $4C$: $15\,\%$
~ This is an ordinary asynchronous culture without the drug, as in Example 3.
- $2C$: $90\,\%$; in between: $5\,\%$; $4C$: $5\,\%$
~ Accumulation at $2C$ means arrest in G1, for example with a CDK4/6 inhibitor.
+ $2C$: $5\,\%$; in between: $5\,\%$; $4C$: $90\,\%$
> Cells stopped in mitosis have replicated DNA ($4C$). Within one generation time almost every cell reaches mitosis and halts there.

? During chemotherapy with a taxane a patient loses his hair, but the skin on his hands does not change noticeably. Why the hair in particular?
- The taxane binds to the keratin in the hair.
~ The taxane acts on microtubules in dividing cells, not on keratin.
+ The cells in hair follicles divide very rapidly, so a drug that stops mitosis affects them most.
- Hair is made of dead cells, so the drug dissolves it more easily.
~ The hair shaft is indeed made of dead cells, but hair falls out because the division of living cells in the follicle stops.
> Drugs that stop mitosis affect all rapidly dividing tissues: hair follicles, bone marrow, the intestinal mucosa.

:::simboli
I_\mathrm{M} | mitotic index | I_\mathrm{M} = \frac{N_\mathrm{M}}{N} | –
N_\mathrm{M} | number of cells in mitosis | | –
N | number of cells | N = N_0 \cdot 2^{t/T} | –
N_0 | initial number of cells | | –
t_\mathrm{f} | duration of the phase | t_\mathrm{f} = f \cdot T | h
t_\mathrm{M} | duration of mitosis | t_\mathrm{M} = I_\mathrm{M} \cdot T | h
f | proportion of cells in the phase | | –
T | generation time | T = \frac{t}{\log_2 (N/N_0)} | h
t | growth time of the culture | t = T \cdot \log_2 \frac{N}{N_0} | h
a_1, a_2 | age of the cell at the beginning and end of the phase | | h | time since the last division
:::
