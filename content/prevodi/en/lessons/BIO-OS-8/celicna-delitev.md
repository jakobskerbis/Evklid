---
izvirnik: 3ca325088f9a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

During break your classmate Jan said: “A baby and an adult have the same number of cells. When you grow, your cells just swell up, like little balloons.” It sounds logical, but it is wrong.

Think of a wall that a bricklayer is extending. The wall does not grow because the bricks get bigger. The bricklayer adds new bricks, each the same size as the ones before. Your body grows in a similar way: there are more and more cells, but each individual cell stays small. New cells are formed by **cell division**.

By the end you will be able to explain to Jan why a cell cannot grow for ever, how it makes a copy of its instructions and how a whole body develops from one single cell.

## Razlaga

We build up the topic step by step, like a house: first the foundations, then each floor separately. After every step there is a short question to check your understanding.

**Step 1: the cell grows.** A young cell takes in substances through its membrane and makes new parts from them: proteins, membranes, mitochondria. As it does so, it gets bigger. We call this phase **cell growth**.

*Preveri:* Through which part of the cell do the substances for growth enter? *(Through the cell membrane.)*

**Step 2: the limit of growth.** A cell that becomes too big has a problem. Everything it needs (oxygen, glucose) has to come in through the membrane, that is, through its surface. How much it uses, however, depends on the volume of its interior. As the cell grows, its volume increases faster than its surface area.

A carpenter would check this with a wooden cube with edge $a$. Its surface area and volume are:

$$P = 6 \cdot a^2$$

$$V = a^3$$

If you double the edge, the surface area becomes four times as large, but the volume eight times as large. Each cubic centimetre of the interior gets half as much surface. That is why a cell that has reached a certain size divides into two smaller ones instead.

:::premisli
Suppose a cell grew so that its diameter tripled. What do you predict: would the supply to its interior be better or worse than before, and why?
---
Worse. The surface area would become $9$ times as large ($3 \cdot 3$), but the volume $27$ times as large ($3 \cdot 3 \cdot 3$). Each unit of volume would get only a third of the previous surface, so substances would not reach the middle fast enough.
:::

**Step 3: DNA replication.** The nucleus contains **DNA**, the instructions for how the cell works. It is stored in **chromosomes**, thread-like structures made of DNA: each chromosome is one long DNA molecule. A human body cell has $46$ chromosomes. Before the cell divides, it makes an exact copy of all its DNA. Each chromosome then has two identical copies (two DNA molecules) joined at the middle, so it looks like the letter X.

*Preveri:* How many copies of its DNA does each chromosome have just before division? *(Two identical ones.)*

**Step 4: mitosis.** **Mitosis** is a division in which one cell produces two cells with the same DNA. The original cell is called the parent cell and the new ones the daughter cells. It takes place in several steps:

1. The chromosomes condense and become visible under the microscope. The nuclear envelope breaks down.
2. The chromosomes line up in a row in the middle of the cell.
3. The two copies of each chromosome separate and move to opposite ends of the cell.
4. A new nucleus forms around each group of chromosomes.
5. Finally the cytoplasm divides. In animal cells the membrane pinches in at the middle; in plant cells a new cell wall grows across the middle.

Each daughter cell gets one copy of every chromosome, so again $46$. Both have the same DNA as the parent cell.

In the simulation below, “What happens when a cell divides”, sort the events into three groups: growth before division, mitosis and after division. Notice which group DNA replication belongs to.

:::premisli
Why does the DNA have to be copied before the cell divides? What would happen if the chromosomes were simply split into two halves?
---
Each daughter cell would get only $23$ chromosomes, that is, half the instructions. It would lack the instructions for many substances, so it would not work properly. Because the DNA is copied first, each cell gets the complete record.
:::

**Step 5: from one cell to a whole body.** Your life began with one single cell, a **fertilised egg cell**. It divided into two, each of these again into two, and so on. The number of cells doubles in each round of divisions:

| Round of divisions $n$ | Number of cells $N$ |
|---|---|
| 0 | 1 |
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 16 |

We write the pattern as

$$N = 2^n$$

*Preveri:* How many cells are formed from one cell after $3$ rounds of divisions? *(Eight.)*

Later the cells no longer all divide at the same time. They gradually become different: some become muscle cells, others nerve cells or skin cells. The next lesson is about this.

**Step 6: growth and renewal of tissues.** Many cells divide in adults too. The skin is constantly renewed: dead cells fall off and new ones form in the lower layers. When you cut yourself, the cells at the edge of the wound divide and close it. A bone knits together after a fracture. In plants, cells divide fastest in the tips of roots and shoots, so that is where they grow in length. Some cells, however, hardly divide at all any more, for example most nerve cells.

*Preveri:* Where in an onion root would you look for cells in mitosis? *(In the root tip.)*

## Rešeni primeri

### Example 1: onion chromosomes

A cell from the tip of an onion root has $16$ chromosomes. How many DNA molecules are in the nucleus just before mitosis, and how many chromosomes does each daughter cell get?

**Podatki:** number of chromosomes $k = 16$; the DNA is copied before division
**Iščemo:** the number of DNA molecules $D$ just before mitosis and the number of chromosomes in a daughter cell

:::formula
Before mitosis each chromosome has two copies: $D = 2 \cdot k$. Each daughter cell gets one copy of every chromosome.
:::

**Rešitev:**

1. Before mitosis each chromosome has two copies, because the DNA has been copied: $D = 2 \cdot 16 = 32$.
2. During mitosis the two copies of each chromosome separate, so each daughter cell gets $16$ chromosomes.
3. Answer: just before mitosis there are $32$ DNA molecules in the nucleus, and each daughter cell has $16$ chromosomes, the same as the parent cell.

### Example 2: a wooden cube as a model of a cell

In the workshop you make two models of a cell: a wooden cube with edge $2\,\mathrm{cm}$ and a cube with edge $4\,\mathrm{cm}$. For each cube, how much surface is there for every $1\,\mathrm{cm^3}$ of volume?

**Podatki:** edge of the small cube $a_1 = 2\,\mathrm{cm}$, edge of the large cube $a_2 = 4\,\mathrm{cm}$
**Iščemo:** the ratio $\dfrac{P}{V}$ for both cubes

:::formula
$P = 6 \cdot a^2$, $V = a^3$, then $\dfrac{P}{V}$
:::

**Rešitev:**

1. Small cube, surface area: $P_1 = 6 \cdot 2^2 = 24$, so $24\,\mathrm{cm^2}$.
2. Small cube, volume: $V_1 = 2^3 = 8$, so $8\,\mathrm{cm^3}$.
3. Ratio: $\dfrac{24}{8} = 3$. For every $\mathrm{cm^3}$ there is $3\,\mathrm{cm^2}$ of surface.
4. Large cube: $P_2 = 6 \cdot 4^2 = 96$ ($\mathrm{cm^2}$) and $V_2 = 4^3 = 64$ ($\mathrm{cm^3}$).
5. Ratio: $\dfrac{96}{64} = 1.5$. For every $\mathrm{cm^3}$ there is only $1.5\,\mathrm{cm^2}$ of surface.
6. Answer: the small cube has $3\,\mathrm{cm^2}$ of surface for every $1\,\mathrm{cm^3}$, and the large one $1.5\,\mathrm{cm^2}$. The larger model has half as much surface per unit of volume, so a large cell would find it harder to supply its interior.

### Example 3: from a fertilised egg cell to a ball of cells

Suppose the cells of an early embryo all divide at the same time, every $20$ hours. After how many rounds of divisions are there at least $100$ cells for the first time? How long does this take?

**Podatki:** start $1$ cell; time for one division $T = 20\,\mathrm{h}$; required number of cells at least $100$
**Iščemo:** the number of rounds $n$ and the total time $t$

:::formula
$N = 2^n$, then $t = n \cdot T$
:::

**Rešitev:**

1. The number of cells doubles in each round, so we calculate powers of $2$; we do not add.
2. After $6$ rounds: $2^6 = 64$. That is still less than $100$.
3. Now it's your turn: calculate how many cells there are after the next round, and then the total time.

:::premisli
How many cells are there after $7$ rounds, and how many hours and roughly how many days does this take?
---
$2^7 = 128$, which is at least $100$ for the first time. Time: $t = 7 \cdot 20\,\mathrm{h} = 140\,\mathrm{h}$, which is about $5.8$ days ($140 : 24$), so just under $6$ days.
:::

## Pogoste napake

- **“We grow because our cells swell up.”** This is what Jan thought. A cell can grow only to a certain size, because a cell that is too big has too little surface for its volume. The body grows mainly because there are more and more cells. The cells of an elephant and a mouse are about the same size; the elephant just has many more of them.
- **“During division the chromosomes are halved, so a daughter cell has half the DNA.”** Step 3 has been forgotten. The DNA is copied before mitosis, so each daughter cell has the complete record: a human cell has $46$ chromosomes, not $23$.
- **“After $5$ divisions there are $10$ cells.”** Anyone who calculates $2 \cdot 5$ imagines that only two new cells are formed each time. In fact every cell divides, so the number doubles: $2^5 = 32$.
- **“The daughter cells are different from the parent cell.”** Mitosis produces two cells with the same DNA. Mitosis does not bring new characteristics, only more identical cells.
- **“All cells divide equally fast all the time.”** Skin cells divide often, but most nerve cells almost never. That is why skin heals quickly, but nerve damage heals with difficulty.

## Povzetek

- An organism grows because its cells divide; each individual cell stays small.
- A cell grows first. A cell that is too big has too little surface for its volume, so it divides.
- Before division the DNA is copied: each chromosome has two identical copies.
- Mitosis: the chromosomes line up in the middle, the copies separate to opposite ends, two nuclei form, then two daughter cells with the same DNA as the parent cell (in humans $46$ chromosomes each).
- A body develops from a fertilised egg cell; after $n$ rounds of divisions there are $N = 2^n$ cells.
- Tissues grow and are renewed by mitosis (skin, wound healing, bones, root tips). Most nerve cells no longer divide.

## Drugače: Na sliki

:::risba skica
opis: Three stages of division, from left to right. On the left is one cell with a nucleus containing two chromosomes. In the middle is a cell in which two copied chromosomes shaped like the letter X lie in a horizontal row across the middle. On the right are two smaller daughter cells, each with a nucleus with two chromosomes. There are arrows between the stages.
območje: 0; -1 .. 12; 5
enota: 24
krog: 2; 2,5 | 1,6 | modra
krog: 2; 2,5 | 0,8 | siva črtkano
črta: 1,7; 2,2 -> 1,7; 2,8 | oranžna debelo
črta: 2,3; 2,2 -> 2,3; 2,8 | oranžna debelo
puščica: 3,8; 2,5 -> 4,2; 2,5 | | nad | puščica
krog: 6; 2,5 | 1,6 | modra
črta: 5,2; 2,25 -> 5,6; 2,75 | oranžna debelo
črta: 5,2; 2,75 -> 5,6; 2,25 | oranžna debelo
črta: 6,4; 2,25 -> 6,8; 2,75 | oranžna debelo
črta: 6,4; 2,75 -> 6,8; 2,25 | oranžna debelo
puščica: 7,8; 2,5 -> 8,6; 2,5 | | nad | puščica
krog: 10; 3,6 | 0,9 | modra
krog: 10; 3,6 | 0,45 | siva črtkano
črta: 9,85; 3,4 -> 9,85; 3,8 | oranžna debelo
črta: 10,15; 3,4 -> 10,15; 3,8 | oranžna debelo
krog: 10; 1,4 | 0,9 | modra
krog: 10; 1,4 | 0,45 | siva črtkano
črta: 9,85; 1,2 -> 9,85; 1,6 | oranžna debelo
črta: 10,15; 1,2 -> 10,15; 1,6 | oranžna debelo
napis: 2; -0,5 | 1. DNA ×2 | sredina
napis: 6; -0,5 | 2. in the middle | sredina
napis: 10; -0,5 | 3. two cells | sredina
podnapis: Mitosis in three pictures: the cell copies its DNA, the copied chromosomes are in the middle, two identical daughter cells are formed.
:::

Follow the chromosomes from left to right. In the middle each chromosome is shaped like the letter X: these are two identical copies, joined at the middle. When the copies separate, one goes into the upper cell and the other into the lower one. That is why each cell on the right again has the same number of chromosomes as the cell on the left.

A building crew that splits up to work on two sites does something similar: before it splits, it photocopies the complete plan of the house. Each half of the crew takes away one whole copy, not half a plan.

## Drugače: Bolj natančno

The time between two divisions is called **interphase**. During it the cell grows and copies its DNA. Together with mitosis it makes up the **cell cycle**.

The two copies of a chromosome are called **sister chromatids**. They are joined at a point called the centromere. Biologists divide mitosis into four phases:

- **prophase**: the chromosomes condense, the nuclear envelope breaks down, the mitotic spindle of protein fibres forms;
- **metaphase**: the chromosomes line up in a plane in the middle of the cell;
- **anaphase**: the spindle fibres pull the sister chromatids to opposite poles;
- **telophase**: two new nuclei form, then the cytoplasm divides.

You can remember the order by the first syllables: pro, meta, ana, telo.

The rule $N = 2^n$ holds only as long as all the cells divide at the same time. In reality the cells soon begin to divide at different rates, and some stop dividing. Still, it is interesting: $2^{45}$ is about $35\,000$ billion, which is already more than the number of cells in an adult human (around $30\,000$ billion).

## Preveri se

? Which statement about mitosis is true?
- The daughter cells each have half the DNA of the parent cell.
~ The DNA is copied before mitosis, so each daughter cell gets the complete record, not half of it.
+ The daughter cells have the same DNA as the parent cell.
- Mitosis produces cells with new characteristics.
~ Mitosis makes identical copies. It does not bring new characteristics.
- Mitosis takes place only in plants.
~ Mitosis takes place in animals, plants and fungi, for example in the skin or in a root tip.
> Because the DNA is copied and the two copies of each chromosome are shared out, the daughter cells are genetically identical to the parent cell.

? A cell in a culture medium divides every $12$ hours. All the new cells divide in the same way. How many cells come from one cell after $2$ days?
= 16
~ 8 | That is $2 \cdot 4$. The number of cells doubles in each round, so you calculate $2^4$, not $2 \cdot 4$.
~ 4 | $4$ is the number of rounds of divisions ($48 : 12$), not the number of cells.
~ 32 | That would be after $5$ rounds. In $48$ hours there are only $4$ rounds of $12$ hours.
> $2$ days are $48\,\mathrm{h}$, which is $48 : 12 = 4$ rounds. Number of cells: $2^4 = 16$.

? Lana wrote: “A human cell has $46$ chromosomes. In mitosis they are split into two halves, so each daughter cell has $23$ chromosomes.” Where is the mistake?
- A human cell does not have $46$ chromosomes.
~ A human body cell really does have $46$ chromosomes; the mistake is in the second part.
+ She forgot that the DNA is copied before mitosis, so each daughter cell has $46$ chromosomes.
- A daughter cell gets $92$ chromosomes.
~ There are $92$ DNA molecules in the cell just before mitosis. They are shared between two cells, $46$ in each.
> Before mitosis each of the $46$ chromosomes has two copies. In mitosis one copy goes into each cell, so each daughter cell again has $46$ chromosomes.

? Compare a cell just before mitosis and a daughter cell just after mitosis. What is true of the amount of DNA?
- Both have the same amount of DNA, because the amount of DNA does not change during division.
~ The kind of instructions is the same, but the amount is not: before mitosis all the DNA has been doubled.
+ The cell before mitosis has twice as much DNA as a daughter cell after mitosis.
- The daughter cell has twice as much DNA because it is new.
~ A new cell gets only one copy of each chromosome. It is the cell before division that has two copies.
> Before mitosis the DNA is doubled. During mitosis this doubled DNA is shared between two cells, so each has half of what the cell had just before division.

? While working with wood you graze the skin on your palm. Two weeks later the wound is gone. What happened?
- The existing cells near the wound got bigger and covered it.
~ A cell cannot grow for ever, because one that is too big has too little surface for its volume. The wound is closed by new cells.
+ The cells at the edge of the wound divided by mitosis and formed new skin cells with the same DNA.
- The wound was closed by nerve cells from the skin.
~ Most nerve cells do not divide. The wound is closed by skin cells, which divide often.
> Wound healing is tissue growth: skin cells divide by mitosis, and the new cells are identical to the old ones and fill in the damage.

<<RACUN
vrednost: 2*16 | 32
vrednost: 6*2^2 | 24
vrednost: 2^3 | 8
vrednost: 24/8 | 3
vrednost: 6*4^2 | 96
vrednost: 4^3 | 64
vrednost: 96/64 | 1.5
vrednost: 2^6 | 64
vrednost: 2^7 | 128
vrednost: 7*20 | 140
vrednost: 140/24 | 5.8
vrednost: 48/12 | 4
vrednost: 2^4 | 16
vrednost: 2^5 | 32
vrednost: 46*2 | 92
>>

:::simboli
N | number of cells | N = 2^n | – | holds when all the cells divide at the same time
n | number of rounds of divisions | | –
a | edge of the cube (model of a cell) | | cm
P | surface area of the cube | P = 6 \cdot a^2 | cm^2
V | volume of the cube | V = a^3 | cm^3
D | number of DNA molecules before mitosis | D = 2 \cdot k | –
k | number of chromosomes | | –
t | total time of the divisions | t = n \cdot T | h
T | time of one round of divisions | | h
:::
