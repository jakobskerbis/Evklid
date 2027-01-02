---
izvirnik: d3f83e9aba7f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Nina is a physiotherapist at a football club. In November three players have festering wounds on their knees after falls on the artificial turf. The doctor prescribes an antibiotic that last year cleared such infections within a few days. This time it does not help. Swabs reveal the bacterium *Staphylococcus aureus*, resistant to methicillin (MRSA).

The team captain is convinced: “The bacteria have got used to the antibiotic, just as we get used to physical effort.” Nina has to decide what to do about the towels, the ice bath tubs and the shared ointments. If the captain is right, it would be enough to change the antibiotic. If he is not, the problem lies in *which* bacteria have survived in the changing room.

The answer is given by evolution through natural selection. The same explanation also shows how new species arise and how we draw family trees from DNA sequences. All further biology of diversity rests on this.

## Razlaga

**The captain's explanation.** It sounds reasonable. An athlete's muscles grow stronger with training, so perhaps each bacterium “grew stronger” in the presence of the antibiotic. Such a view is called the inheritance of acquired characteristics (after Lamarck). The trouble lies in the inheritance. A marathon runner's son is not born fitter because his father trained. From the chapter on Mendel you know that what is inherited is the alleles in DNA, not the changes a body acquires during its lifetime.

**What really happened.** Even before the treatment, the bacterial population contained a handful of cells with a heritable variant that makes the antibiotic ineffective against them. It arose by chance: by a mutation during DNA replication or by taking up a gene from another bacterium. It would have arisen without the antibiotic too. The antibiotic killed the susceptible cells, while the resistant ones went on dividing. No bacterium changed. What changed was the **proportion** of resistant cells in the population.

**Natural selection.** The process described is **natural selection**. It operates when three things hold at the same time:

1. **Variation.** The individuals in a population differ from one another.
2. **Heritability.** Some of the differences are encoded in genes and pass to the offspring.
3. **Differential reproductive success.** In a given environment, some variants have more fertile offspring than others.

If all three hold, the frequency of favourable alleles increases from generation to generation. **Evolution** is exactly this: a change in allele frequencies in a population over generations. It is the population that evolves, not the individual. Allele frequencies are changed by natural selection, genetic drift (chance in small populations), mutations and gene flow.

**The Hardy–Weinberg law.** To know when a population is changing, we need something to compare it with. Let an autosomal gene in a diploid population have alleles $A$ and $a$ with frequencies $p$ and $q = 1 - p$ (the frequency is the proportion of an allele among all copies of the gene in the population), equal in both sexes. Let the population be very large, with discrete generations and random mating, and without mutation, gene flow or selection. Then $p$ and $q$ do not change from generation to generation, and after just one generation the genotype frequencies are $AA : Aa : aa = p^2 : 2pq : q^2$.

Proof: with random mating, gametes unite at random. Since there is no selection and each parental allele passes into a gamete with equal probability (meiosis), a gamete carries $A$ with probability $p$. An offspring is $AA$ with probability $p \cdot p = p^2$, $aa$ with $q^2$, and $Aa$ with $2pq$ ($A$ from the mother and $a$ from the father, or the other way round). The frequency of $A$ among the offspring is $p^2 + \tfrac12 \cdot 2pq = p(p + q) = p$. If genotypes in nature deviate from these ratios, one of the conditions does not hold.

**Fitness is not being fit.** The measure that decides is **biological fitness**: how many fertile offspring the carrier of a variant leaves compared with others. More precisely: the **absolute fitness** $W$ is the mean number of fertile offspring per individual with a given variant in one generation, and the **relative fitness** is $w = W/W_\mathrm{max}$, so that the most successful variant has $w = 1$. A weak but fast-dividing bacterium can have a higher fitness than a strong one that divides slowly. Fitness always depends on the environment. Without the antibiotic, resistance often brings no benefit and even has a cost.

**The selection equation.** Let a population of haploid organisms (bacteria) with discrete generations contain two variants: a resistant one with proportion $p$ and constant relative fitness $w_R$, and a susceptible one with proportion $q = 1 - p$ and constant fitness $w_S$; there are no new mutations. Then

$$p' = \frac{p\,w_R}{\bar w}, \qquad \bar w = p\,w_R + q\,w_S,$$

$$\frac{p_t}{q_t} = \frac{p_0}{q_0}\left(\frac{w_R}{w_S}\right)^t.$$

Derivation: of $N$ cells, $pN$ are resistant and leave $pN\,W_R$ offspring, while the susceptible ones leave $qN\,W_S$. The proportion of resistant cells among the offspring is $\dfrac{pW_R}{pW_R + qW_S}$; we divide the numerator and the denominator by $W_\mathrm{max}$. In the same way $q' = q\,w_S/\bar w$, so $\dfrac{p'}{q'} = \dfrac{p}{q} \cdot \dfrac{w_R}{w_S}$: each generation multiplies the ratio by $w_R/w_S$, and after $t$ generations this has happened $t$ times. If $w_R > w_S$, the ratio grows geometrically; if the inequality is reversed, it falls.

:::premisli
The captain predicts: “Once the antibiotic is gone, the bacteria will lose the habit.” The club stops using the antibiotic, and the resistant strains divide a little more slowly than the susceptible ones. What will really happen to the proportion of resistant cells after a few months, and why?
---
The proportion will slowly fall. Without the antibiotic, the susceptible cells have a higher fitness because they divide faster. Selection is not directed “forwards”, but always towards whatever leaves more offspring in the current environment.
:::

**From population to species.** A biological **species** is a group of populations whose individuals can interbreed and have fertile offspring. It is separated from other species by **reproductive isolation**. The concept applies only to organisms that reproduce sexually; bacteria and fossils are classified by sequences or structure. There are two kinds of barriers:

| Barrier | When it acts | Example |
|---|---|---|
| prezygotic | before fertilisation | different mating season, different courtship |
| postzygotic | after fertilisation | the offspring dies or is sterile (mule) |

The process by which new species arise is **speciation**. The most common type is **allopatric**: a physical barrier (a mountain range, a sea, a river) divides a population. There is no longer any gene flow between the two parts. Mutations, selection and chance (genetic drift) take each of them its own way. After enough generations, individuals from the two parts can no longer interbreed successfully when they meet again.

In **sympatric** speciation there is no barrier. In plants a common route is **polyploidy**. An error in meiosis produces a diploid gamete ($2n$). Two such gametes give rise to a tetraploid plant ($4n$). It is fertile with itself, but with the parent species it produces triploid ($3n$) offspring.

:::premisli
Why are triploid offspring almost always sterile? Use meiosis to help you.
---
In meiosis I homologous chromosomes pair up. With three copies of each chromosome, one is left without a partner and goes to one side at random. The gametes receive an unbalanced number of chromosomes and most of them are incapable of fertilisation. The tetraploid and the diploid are therefore separate species within a single generation.
:::

**Phylogeny.** Since all species descend from common ancestors, we draw their relatedness as a **phylogenetic tree**. The tips of the branches are present-day species. Each **node** is the common ancestor of the species that descend from it. The root is the most recent common ancestor of all the species on the tree (the oldest node).

:::risba skica
opis: Phylogenetic tree of four species, with the root on the left and the branch tips on the right. From the root one branch goes straight to the rhinoceros and the other to a node from which the horse and one more node branch off. From this youngest node come the zebra and the donkey. Branch lengths are not to scale.
območje: 0; 0 .. 10; 5
črta: 1; 1,875 -> 2; 1,875
črta: 2; 1 -> 2; 2,75
črta: 2; 1 -> 7; 1
črta: 2; 2,75 -> 3,5; 2,75
črta: 3,5; 2 -> 3,5; 3,5
črta: 3,5; 2 -> 7; 2
črta: 3,5; 3,5 -> 5; 3,5
črta: 5; 3 -> 5; 4
črta: 5; 3 -> 7; 3
črta: 5; 4 -> 7; 4
točka: 2; 1,875 | root | nad levo
točka: 3,5; 2,75 | | nad levo
točka: 5; 3,5 | | nad levo
napis: 7,2; 4 | zebra | desno
napis: 7,2; 3 | donkey | desno
napis: 7,2; 2 | horse | desno
napis: 7,2; 1 | rhinoceros | desno
podnapis: The nodes (dots) are common ancestors; the zebra and the donkey have the youngest one.
:::

You read relatedness from the nodes, not from the order of the tips. The zebra and the donkey have the most recent common ancestor, so they are the closest relatives. You can rotate a branch at a node (draw the donkey above the zebra) and the tree stays the same. A group that comprises an ancestor and *all* of its descendants is a **clade** (a monophyletic group). A group with an ancestor and only some of its descendants is **paraphyletic** (reptiles without birds).

Today we draw trees mainly from DNA sequences. More differences mean a longer time since the split. If the differences accumulate at a roughly constant rate, we speak of a **molecular clock**: the distance is proportional to the time since the common ancestor. More precisely: let changes accumulate in both lineages at a constant rate $r$ per site per year. Then the expected number of differences in a segment with $L$ sites is $d = 2rLt$, where $t$ is the time since the split. The factor $2$ is there because the differences accumulate in both lineages from the common ancestor onwards. The relation holds as long as there are few differences compared with $L$ (no repeated changes at the same site). From a pair with a known time $t_\text{ref}$ (a fossil) it follows that $t = t_\text{ref} \cdot \dfrac{d}{d_\text{ref}}$, since $2rL$ cancels.

From a table of distances, assuming a molecular clock, we build the tree by the **UPGMA** method: (1) join the pair with the smallest distance $d$ and place the node at height $d/2$; (2) the distance of the new group to any other is the average of the distances of all its members; (3) repeat until only one group is left.

## Rešeni primeri

### Example 1 (easier): towels in the changing room

On a towel in the changing room there are $1\,000\,000$ staphylococcus cells. Of these, $0.1\,\%$ are resistant to the antibiotic. The antibiotic kills $99.9\,\%$ of the susceptible cells but none of the resistant ones. What proportion of the surviving cells is resistant?

**Podatki:** $N = 1\,000\,000$ cells, proportion of resistant cells before treatment $0.1\,\%$, the antibiotic kills $99.9\,\%$ of the susceptible and $0\,\%$ of the resistant cells
**Iščemo:** the proportion of resistant cells among the survivors

:::formula
$\text{proportion of resistant cells} = \dfrac{N_\text{res}}{N_\text{res} + N_\text{sus}}$, counting only the survivors
:::

**Rešitev:**

1. The resistant cells are $0.1\,\%$ of $1\,000\,000$, so $1000$ cells. All of them survive, because the antibiotic does not affect them.
2. The number of susceptible cells is $1\,000\,000 - 1000 = 999\,000$.
3. Of these, $0.1\,\%$ survive: $999\,000 \cdot 0.001 = 999$.
4. The total number of survivors is $1000 + 999 = 1999$.
5. Proportion of resistant cells: $\dfrac{1000}{1999} \approx 0.500$.
6. Answer: after a single treatment the proportion of resistant cells has risen from $0.1\,\%$ to about $50\,\%$, although not a single cell has changed.

### Example 2: selection over generations

At a low concentration of the antibiotic every resistant cell survives and reproduces, but only half of the susceptible ones do. The relative fitness of the resistant cells is therefore $w_R = 1$ and that of the susceptible ones $w_S = 0.5$. At the start the proportion of resistant cells is $p_0 = 0.1$. What is it after two generations?

**Podatki:** $w_R = 1$, $w_S = 0.5$, $p_0 = 0.1$, number of generations $2$
**Iščemo:** the proportion of resistant cells $p_2$

:::formula
$p' = \dfrac{p \cdot w_R}{p \cdot w_R + (1 - p) \cdot w_S}$
:::

**Rešitev:**

1. The numerator is the proportion of resistant cells weighted by fitness. The denominator is the mean fitness of the population, so that the proportions add up to $1$.
2. First generation: $p_1 = \dfrac{0.1}{0.1 + 0.9 \cdot 0.5} = \dfrac{0.1}{0.55} \approx 0.182$.
3. Second generation: $p_2 = \dfrac{0.182}{0.182 + 0.818 \cdot 0.5} = \dfrac{0.182}{0.591} \approx 0.308$.
4. Answer: after two generations about $31\,\%$ of the cells are resistant. In just two generations the proportion has roughly tripled.

### Example 3 (harder): a tree from differences and the molecular clock

In a DNA segment with $L = 1200$ sites, the differences between four species were counted (rounded data for practice): zebra–donkey $4$, horse–zebra $8$, horse–donkey $10$, rhinoceros–zebra $110$, rhinoceros–donkey $112$, rhinoceros–horse $114$. According to fossils, the split between the rhinoceros and horse lineages is $56$ million years old. Use the UPGMA method to draw the tree, estimate the time of the zebra–donkey split and of the split of the horse from these two, and calculate the rate of change $r$ per site per year.

**Podatki:** $d(\text{Z}, \text{D}) = 4$, $d(\text{H}, \text{Z}) = 8$, $d(\text{H}, \text{D}) = 10$, $d(\text{R}, \text{Z}) = 110$, $d(\text{R}, \text{D}) = 112$, $d(\text{R}, \text{H}) = 114$; $L = 1200$; $t_\text{ref} = 56$ million years for the split between the rhinoceros and horse lineages
**Iščemo:** the shape of the tree, the times of the splits and the rate $r$

:::formula
UPGMA: join the closest pair; the new distances are averages. Molecular clock: $t = t_\text{ref} \cdot \dfrac{d}{d_\text{ref}}$, $\quad r = \dfrac{d}{2Lt}$
:::

**Rešitev:**

1. The smallest distance is $4$, so we join the zebra and the donkey at the first node. They have the most recent common ancestor.
2. New distances to the group {Z, D}: horse $\dfrac{8 + 10}{2} = 9$, rhinoceros $\dfrac{110 + 112}{2} = 111$.
3. The smallest is now $9$, so the horse joins the pair. The distance of the rhinoceros to {Z, D, H} is the average of all three: $\dfrac{110 + 112 + 114}{3} = 112$.
4. The rhinoceros is the outgroup and attaches at the root. The tree is ((zebra, donkey), horse), rhinoceros, as in the explanation.
5. Calibration: $112$ differences correspond to $56$ million years, so $0.5$ million years per difference.
6. Zebra–donkey: $t = 56 \cdot \dfrac{4}{112} = 2$ million years; the horse from these two: $t = 56 \cdot \dfrac{9}{112} = 4.5$ million years.
7. Rate: $r = \dfrac{112}{2 \cdot 1200 \cdot 56 \cdot 10^6} \approx 8.3 \cdot 10^{-10}$ per site per year; the factor $2$ because the differences accumulate in both lineages.
8. Answer: the tree has the shape ((zebra, donkey), horse), rhinoceros. The zebra and the donkey split about $2$ million years ago, the horse about $4.5$ million years ago; the rate of change is around $8 \cdot 10^{-10}$ per site per year.

### Example 4: your turn

After the treatment, the proportion of resistant cells in the changing room is $p = 0.5$. The club stops using the antibiotic. Without it, the resistant cells have fitness $w_R = 0.8$ and the susceptible ones $w_S = 1$. What will the proportion of resistant cells be in the next generation?

**Podatki:** $p = 0.5$, $w_R = 0.8$, $w_S = 1$
**Iščemo:** the proportion of resistant cells $p'$

:::formula
$p' = \dfrac{p \cdot w_R}{p \cdot w_R + (1 - p) \cdot w_S}$
:::

**Rešitev:**

1. Numerator: $0.5 \cdot 0.8 = 0.4$.
2. Calculate the denominator and the quotient yourself, then check:

:::premisli
What is $p'$? Does the proportion rise or fall?
---
The denominator is $0.4 + 0.5 \cdot 1 = 0.9$, so $p' = \dfrac{0.4}{0.9} \approx 0.444$. The proportion falls, because in an environment without the antibiotic the fitness of the resistant cells is lower.
:::

## Pogoste napake

- **“An organism changes because it has to.”** The student thinks that the antibiotic triggers resistance in the bacterium. Mutations arise at random, regardless of the organism's needs. The environment does not order them; it only selects among the existing ones. Correct: the variant existed before, and selection increased its proportion.
- **“The individual evolves.”** A bacterium that has survived is the same as before. It is the composition of the population that changes. Correct: evolution is a change in allele frequencies in a population over generations.
- **“Survival of the strongest.”** Fitness is not strength or endurance, but the number of fertile offspring in a given environment. Correct: ask who leaves more offspring, not who is stronger.
- **Reading a tree by the order of the tips.** Two species drawn next to each other are not necessarily the closest relatives. Correct: find the most recent common node.
- **“Humans descend from chimpanzees.”** Present-day species are at the tips of the branches, not on the trunk. Correct: humans and chimpanzees have a common ancestor that was neither one nor the other.

## Povzetek

- Natural selection operates when there is variation, heritability and differential reproductive success.
- Evolution is a change in allele frequencies in a population; an individual does not evolve, and acquired characteristics are not inherited.
- Biological fitness is the relative number of fertile offspring and depends on the environment.
- A species is a group of populations that interbreed and produce fertile offspring; it is separated by reproductive isolation (prezygotic and postzygotic barriers).
- Speciation is allopatric (separation by a barrier) or sympatric (e.g. polyploidy in plants).
- We read a phylogenetic tree by its nodes (common ancestors); a clade is an ancestor with all its descendants; the molecular clock converts the number of differences into time.

## Za izpit

You must be able to state:

- the definition of evolution, the three conditions for natural selection, and absolute and relative fitness;
- the Hardy–Weinberg law with all its conditions, and its proof;
- the derivation of $p' = p\,w_R/\bar w$ and of the law $\dfrac{p_t}{q_t} = \dfrac{p_0}{q_0}\left(\dfrac{w_R}{w_S}\right)^t$ with the assumptions;
- the definition of a biological species, prezygotic and postzygotic barriers, allopatric and sympatric speciation, and why a triploid is sterile;
- how to read a tree, what a clade is, the UPGMA method and the molecular clock $d = 2rLt$.

### Task 1

At the start of treatment the proportion of resistant bacteria is $p_0 = 0.001$. In the presence of the antibiotic, $w_R = 1$ and $w_S = 0.5$. (a) After how many generations does the proportion of resistant bacteria first exceed $0.99$? (b) When the proportion is $0.99$, the antibiotic is withdrawn; without it, $w_R = 0.8$ and $w_S = 1$. After how many generations does the proportion fall below $0.10$? (c) Justify why resistance arises faster than it disappears.

**Rešitev:**

1. We work with the ratio $R = p/q$, which is multiplied by $w_R/w_S$ in each generation. Start: $R_0 = \dfrac{0.001}{0.999} \approx 1.001 \cdot 10^{-3}$; target: $\dfrac{0.99}{0.01} = 99$.
2. (a) The condition $R_0 \cdot 2^t > 99$ gives $2^t > \dfrac{99}{1.001 \cdot 10^{-3}} \approx 98\,900$, so $t > \log_2 98\,900 \approx 16.6$.
3. Check: after $16$ generations $R \approx 65.6$ and $p \approx 0.985$, and after $17$ generations $R \approx 131$ and $p \approx 0.992$. It first exceeds $0.99$ after $17$ generations.
4. (b) Start $R = 99$, target $\dfrac{0.10}{0.90} \approx 0.111$, factor per generation $\dfrac{0.8}{1} = 0.8$.
5. The condition $99 \cdot 0.8^t < 0.111$ gives $0.8^t < \dfrac{1}{891}$, so $t > \dfrac{\ln 891}{-\ln 0.8} = \dfrac{6.792}{0.2231} \approx 30.4$.
6. Check: after $30$ generations $p \approx 0.109$, and after $31$ generations $p \approx 0.089$. It falls below $0.10$ after $31$ generations.
7. (c) The speed is determined by the logarithm of the factor: $\ln 2 \approx 0.69$ versus $|\ln 0.8| \approx 0.22$. The antibiotic is a strong selective agent, while the cost of resistance is small.
8. Answer: resistant bacteria take over within $17$ generations, while a fall below $10\,\%$ takes $31$ generations, because selection against resistance is about three times weaker than selection for it.

### Task 2

State the Hardy–Weinberg law precisely with all its conditions and prove it. In a large population, $16\,\%$ of individuals have the recessive phenotype $aa$. Justify under what assumption you can calculate the proportion of heterozygotes, and calculate it.

**Rešitev:**

1. Let an autosomal gene in a diploid population have alleles $A$ and $a$ with frequencies $p$ and $q = 1 - p$, equal in both sexes. Let the population be very large, with discrete generations and random mating, and without mutation, gene flow or selection. Then $p$ and $q$ are constant and the genotypes are in the ratio $p^2 : 2pq : q^2$.
2. Proof: gametes unite at random; since there is no selection and each parental allele passes into a gamete with equal probability, a gamete carries $A$ with probability $p$. Therefore $P(AA) = p^2$, $P(aa) = q^2$, $P(Aa) = 2pq$ (two ways).
3. Frequency of $A$ in the offspring: $p^2 + \tfrac12 \cdot 2pq = p(p + q) = p$, so it does not change.
4. We cannot distinguish the phenotypes of $AA$ and $Aa$, so we cannot count the heterozygotes. We assume that the population meets the conditions of the law; then $q^2 = 0.16$.
5. $q = \sqrt{0.16} = 0.4$, $p = 1 - 0.4 = 0.6$.
6. Heterozygotes: $2pq = 2 \cdot 0.6 \cdot 0.4 = 0.48$.
7. Answer: at Hardy–Weinberg equilibrium the proportion of heterozygotes is $48\,\%$; without this assumption nothing can be concluded from the proportion of $aa$ alone.

## Drugače: Kot zgodba

Imagine a league with $100$ teams that do not train. At the end of the season each team from the better half founds two new ones with the same tactics and rare random changes; the worse half disbands. After a few seasons the tactics that succeed under these rules prevail. No team has changed; what has changed is the composition of the league.

If the league splits into two regions with different rules, after a long time the teams can no longer play against each other: this is speciation. The family tree of which team founded which is a phylogenetic tree.

## Drugače: Uporaba v stroki

- **Medicine.** Hospitals run antibiotic stewardship programmes: targeted treatment that is as short as possible reduces the selection of resistant strains.
- **Biotechnology.** In directed evolution an enzyme is mutated at random and the best variants are selected in several rounds (Nobel Prize in Chemistry 2018).
- **Epidemiology.** Phylogenetic trees are drawn from the sequences of viral genomes, and the molecular clock is used to estimate when a new variant appeared.

## Drugače: Korak za korakom s številkami

Example 2 with the ratio $\dfrac{p}{1-p}$ instead of generation by generation:

1. At the start: $\dfrac{0.1}{0.9} \approx 0.111$.
2. Each generation multiplies it by $\dfrac{w_R}{w_S} = 2$; after two: $0.111 \cdot 4 \approx 0.444$.
3. Back to a proportion: $p = \dfrac{0.444}{1 + 0.444} \approx 0.308$, the same as in Example 2.

## Drugače: Bolj natančno

The law $\dfrac{p_t}{q_t} = \dfrac{p_0}{q_0}\left(\dfrac{w_R}{w_S}\right)^t$ from the explanation holds for haploid organisms. In diploids, fitness is tied to the genotype ($AA$, $Aa$, $aa$), so selection against a recessive allele is very slow once the allele is rare: it mostly hides in heterozygotes. If $aa$ is lethal and the others are equally successful, then under random mating $q' = \dfrac{q}{1 + q}$, and after $t$ generations $q_t = \dfrac{q_0}{1 + t\,q_0}$: selection takes as many as $100$ generations to halve a frequency of $0.01$.

## Preveri se

? Which of the conditions listed is **not** necessary for natural selection to operate?
- Individuals differ from one another.
~ Without variation, selection has nothing to choose from, so this condition is essential.
- The differences are at least partly heritable.
~ If the differences are not inherited, the parents' success does not pass to the offspring and allele frequencies do not change.
+ The organism needs a change in order to survive.
- Some variants have more fertile offspring.
~ Differential reproductive success is the very core of selection.
> An organism's need does not cause mutations. Selection acts on variation that already exists.

? The proportion of resistant bacteria is $p = 0.2$. The fitness of the resistant ones is $w_R = 1$ and that of the susceptible ones $w_S = 0.6$. What is the proportion of resistant bacteria in the next generation?
- $0.2$
~ The proportion changes, because the two groups have different fitness.
- $0.333$
~ This is $0.2 / 0.6$. The denominator must be the mean fitness $0.2 \cdot 1 + 0.8 \cdot 0.6$.
+ $0.294$
- $0.385$
~ Here the proportion of susceptible bacteria that die ($0.4$) was used instead of the proportion that survive ($0.6$).
> $p' = \dfrac{0.2}{0.2 + 0.8 \cdot 0.6} = \dfrac{0.2}{0.68} \approx 0.294$.

? A river changes its course and splits a population of beetles into two parts. Why can two species arise after a long time?
- Because water directly changes the beetles' genes.
~ The environment does not write mutations. It only affects which variants reproduce more successfully.
+ Because there is no gene flow between the two parts, so mutations, selection and chance change each part in its own way.
- Because the beetles on each bank adapt during their lifetime and pass this on to their offspring.
~ Acquired characteristics are not inherited; what changes is the allele frequencies in the population.
> This is allopatric speciation: separated populations accumulate differences until reproductive isolation arises.

? On a tree, A and B join at node X, C and D at node Y, and X and Y at the root. The tips are drawn in the order A, B, C, D. A student reasons: (1) B and C are drawn next to each other; (2) therefore B and C are the closest relatives; (3) A and D have a common ancestor only at the root. Which step is wrong?
- Step (1)
~ This is only a description of the picture and it is correct.
+ Step (2)
- Step (3)
~ A comes from X and D from Y, so their most recent common ancestor really is the root.
> We read relatedness from the most recent common node. B and C meet only at the root, while B and A meet already at X.

? For ten years the grass on a golf course was sprayed with the same herbicide against weeds. Now annual meadow grass no longer withers after spraying. Which explanation is best?
- The meadow grass gradually got used to the herbicide, as an athlete gets used to physical effort.
~ This is the inheritance of acquired characteristics. The resistant plants existed before and were selected by the herbicide.
+ Every year the herbicide killed the susceptible plants, the resistant ones reproduced and their proportion increased.
- The herbicide caused mutations for resistance in the plants.
~ Mutations arise at random, not because the plant needs them.
> The same mechanism as with MRSA in the changing room: the same selective agent increases the proportion of resistant individuals every year.

:::simboli
p_t | proportion of resistant cells after t generations | | – |
q_t | proportion of susceptible cells after t generations | q_t = 1 - p_t | – |
p_0 | initial proportion of resistant cells | | – |
q | proportion of susceptible cells or the frequency of allele a | q = 1 - p | – |
\bar w | mean fitness of the population | \bar w = p\,w_R + q\,w_S | – |
r | rate of change per site per year | r = \dfrac{d}{2Lt} | 1/year |
L | number of sites in the DNA segment compared | | – |
q_0 | initial proportion of susceptible cells | q_0 = 1 - p_0 | – |
w_R | relative fitness of the resistant cells | | – | the most successful have 1
w_S | relative fitness of the susceptible cells | | – |
t | number of generations | | – | for the molecular clock, the time since the split in millions of years
N_\text{res} | number of surviving resistant cells | | – |
N_\text{sus} | number of surviving susceptible cells | | – |
p | proportion of resistant cells in this generation or the frequency of allele A | | – |
p' | proportion of resistant cells in the next generation | p' = \dfrac{p \cdot w_R}{p \cdot w_R + (1 - p) \cdot w_S} | – |
t_\text{ref} | known time since the split for the reference pair | | million years |
d | genetic distance between species | | – | number of differences in the sequence
d_\text{ref} | genetic distance of the reference pair | | – |
:::
