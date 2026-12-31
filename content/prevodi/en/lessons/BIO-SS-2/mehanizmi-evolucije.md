---
izvirnik: c01ae09e6404
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An antibiotic does not make a single bacterium resistant. And yet, after treatment with an antibiotic, there are often more resistant bacteria in the body than before it. It sounds like a contradiction: the medicine kills bacteria, but it causes the bacteria to become “stronger”.

That is why a doctor does not prescribe an antibiotic unless it is needed (it does not work at all on the viruses that cause colds) and warns you that you must finish the prescribed treatment, even if you feel better. Infections with resistant bacteria are now one of the biggest problems in hospitals.

One idea resolves the contradiction: **evolution does not change an individual but the composition of a population.** Once you understand how this composition changes, you also understand resistance, dog breeding and why some hereditary diseases persist for centuries.

## Razlaga

**A tempting but wrong explanation.** Most people would say: “Bacteria get used to the antibiotic, just as we get used to the cold.” According to this explanation, the antibiotic would trigger a change in the bacterium, and this change would be passed on to its offspring. Lamarck already thought this way at the beginning of the 19th century: characteristics acquired during life were supposed to be inherited.

The explanation is wrong because a change in the body does not change the DNA. The muscles you build by training are not passed on to your children. We will put together the correct picture in five steps.

:::premisli
If the “getting used to it” explanation were right, what would you expect: are there already resistant bacteria in a population of bacteria that has never met the antibiotic?
---
According to the “getting used to it” explanation there would be none. But experiments (e.g. Lederberg's in 1952) showed that resistant bacteria exist beforehand. The antibiotic does not create them, it only reveals them and lets them survive.
:::

**1. Variation.** A **population** consists of individuals of the same species that live in the same area and reproduce with one another. The individuals in it are not identical: they differ in height, blood group and sensitivity to medicines. These differences are called **variation**. Without it evolution cannot take place, because there is nothing for nature to “choose” between.

**2. Mutations and recombination.** Different forms of the same gene are called **alleles**. New alleles arise through **mutations**, random changes in DNA, such as errors during replication. A mutation arises regardless of whether it would benefit the organism. Most are neutral or harmful; a rare one is beneficial, and even then only under certain conditions.

**Recombination** does not create new alleles but shuffles existing ones into new combinations. In sexual reproduction this happens in three ways: in crossing over during meiosis, in the random distribution of chromosomes into sex cells (gametes), and in random fertilisation. That is why brothers and sisters are not identical. Bacteria reproduce asexually, but they can exchange pieces of DNA (plasmids), including those with alleles for resistance.

**3. Natural selection acts on the phenotype.** The **genotype** is the set of alleles in an individual, and the **phenotype** is its expressed characteristics. An antibiotic does not “see” DNA; it acts on proteins and the cell wall, that is, on the phenotype. Those whose phenotype works better in the given environment survive and reproduce. This is called **natural selection**.

Because selection sees only the phenotype, a **recessive** allele (expressed only if the individual has two copies of it) can hide in **heterozygotes** (individuals with two different alleles), who are healthy. Selection therefore removes it very slowly.

**4. The gene pool.** The **gene pool** is all the alleles of all the individuals in a population. We describe it by **allele frequency**: what fraction of all the alleles of a gene is a particular allele. **Evolution is a change in the allele frequencies in the gene pool from generation to generation.** An individual does not evolve, a population does.

**5. Factors that change the gene pool:**

| Factor | What it does | Example from medicine |
|---|---|---|
| mutation | adds a new allele | a bacterium gains an allele for an enzyme that breaks down penicillin |
| natural selection | increases the fraction of alleles with a better phenotype | the antibiotic kills sensitive bacteria, resistant ones remain |
| migration | movements bring in or carry away alleles (gene flow) | a patient carries resistant bacteria to another hospital |
| genetic drift | randomly changes the frequency in a small population | after strong treatment only a handful of bacteria survive, not necessarily the best ones |

The simulation “Gene pool: drift and selection” below shows the frequency $p$ of allele A through the generations. Choose $N = 20$ and press “10 generations” a few times, then do the same with $N = 1000$. Before you press, predict in which population $p$ will jump about more randomly, and check your prediction. Then turn on selection against aa and watch how slowly the fraction of allele a falls once it becomes rare.

**Artificial selection.** When a human decides who reproduces, we speak of **artificial selection**. This is how dog breeds arose from the wolf, and broccoli, cauliflower and kale from wild cabbage. The mechanism is the same as in natural selection, only the “selector” is different. Antibiotic resistance is actually natural selection triggered by humans: we are the ones who brought the antibiotic into the environment.

**Resistance** does not appear only in bacteria. Insects become resistant to insecticides, HIV viruses to antiviral medicines, and cancer cells to chemotherapy. The same is true everywhere: in a varied population a few survive the medicine, and these then multiply.

:::premisli
Why do doctors treat HIV infection with a combination of three medicines at once and not with one?
---
Resistance to each medicine requires a different mutation. If, say, one virus in $10$ million has a mutation for one medicine, the probability that one virus has all three at once is $10^{-7} \cdot 10^{-7} \cdot 10^{-7} = 10^{-21}$. There is practically no such virus in the body, so selection has nothing to select.
:::

## Rešeni primeri

### Example 1: frequency of the allele for digesting milk

The ability of adults to digest lactose is determined by the dominant allele L; people with the genotype ll do not digest lactose as adults. In a sample of $100$ people, $36$ are LL, $48$ are Ll and $16$ are ll. What is the frequency of allele L?

**Podatki:** $100$ people: $36$ LL, $48$ Ll, $16$ ll; each person has two alleles of this gene
**Iščemo:** the frequency of allele L, $p$

:::formula
$p = \dfrac{\text{number of L alleles}}{\text{number of all alleles}}$
:::

**Rešitev:**

1. There are twice as many alleles as people, because each person has two: $2 \cdot 100 = 200$.
2. A homozygote LL (two identical alleles) contributes two L alleles, a heterozygote one: $2 \cdot 36 + 48 = 120$.
3. $p = \dfrac{120}{200} = 0.6$.
4. Answer: the frequency of allele L is $0.6$ ($60\,\%$ of the alleles in the gene pool).

### Example 2: how resistant bacteria take over

In infected tissue there are a billion ($10^9$) bacteria. One bacterium in $10$ million has the allele for resistance. The antibiotic kills all the sensitive ones, while the resistant ones divide in two every $30$ minutes. How many resistant bacteria are there before treatment and how many are there after $5$ hours?

**Podatki:** $N = 10^9$ bacteria, fraction of resistant bacteria $\dfrac{1}{10^7}$, division time $30\,\mathrm{min}$, time $5\,\mathrm{h}$
**Iščemo:** the number of resistant bacteria before treatment and after $5\,\mathrm{h}$

:::formula
$N_\mathrm{res} = N \cdot \text{fraction}$, then $N_\mathrm{after} = N_\mathrm{res} \cdot 2^n$, where $n$ is the number of divisions
:::

**Rešitev:**

1. Before treatment: $\dfrac{10^9}{10^7} = 100$ resistant bacteria. This is only $0.00001\,\%$ of the population.
2. Number of divisions: $5\,\mathrm{h} = 300\,\mathrm{min}$, $\dfrac{300}{30} = 10$, because the number doubles every $30$ minutes.
3. After $5$ hours: $100 \cdot 2^{10} = 102\,400$ bacteria.
4. Answer: before treatment there were $100$ resistant bacteria; after $5$ hours there are $102\,400$ and all of them are resistant. The antibiotic did not create a single new one, it only changed the composition of the population.

### Example 3: why a recessive disease does not disappear

In a population of $1000$ people, $810$ are AA, $180$ are Aa and $10$ are aa. The genotype aa causes a severe recessive disease; before the development of medicine, patients did not have children. What is the frequency of allele a, what fraction of the a alleles is hidden in healthy heterozygotes, and what would the frequency of a be if aa people had no offspring?

**Podatki:** $810$ AA, $180$ Aa, $10$ aa ($1000$ people in total); aa have no offspring
**Iščemo:** the frequency $q$ of allele a before selection, the fraction of a alleles in heterozygotes, and $q$ after selection

:::formula
$q = \dfrac{\text{number of a alleles}}{\text{number of all alleles}}$
:::

**Rešitev:**

1. The a alleles: each Aa has one, each aa two: $180 + 2 \cdot 10 = 200$. There are $2 \cdot 1000 = 2000$ alleles in total, so $q = \dfrac{200}{2000} = 0.1$.
2. The heterozygotes hold $\dfrac{180}{200} = 0.9$, that is $90\,\%$ of all the a alleles. These people are healthy, so selection does not “see” them.
3. Selection removes only the $10$ patients. That leaves $990$ people and $180$ a alleles. Calculate the new frequency yourself.

:::premisli
What is the new frequency $q$, and what does it tell you about the speed of selection?
---
There are $2 \cdot 990 = 1980$ alleles in total, so $q = \dfrac{180}{1980} \approx 0.091$. The frequency falls only from $0.1$ to approximately $0.091$: selection acts on the phenotype, but most of the a alleles are hidden in healthy carriers.
:::

## Pogoste napake

- **“Bacteria get used to the antibiotic.”** Tempting, because the body also gets used to exertion. But an antibiotic does not change a bacterium's DNA. The resistant bacteria existed beforehand (mutation), and the antibiotic just killed the others.
- **“The patient becomes resistant.”** It is the bacterium that is resistant to the antibiotic, not the person. A person who often takes antibiotics carries more resistant bacteria, but their body has not changed.
- **“A mutation arises when the organism needs it.”** Mutations are random with respect to needs. One can be beneficial only by chance, because the environment changes (an antibiotic arrives).
- **“Natural selection quickly removes all harmful alleles.”** Selection acts on the phenotype. Recessive alleles hide in healthy heterozygotes, so they stay in the gene pool for a long time, as Example 3 shows.
- **“Evolution happens to an individual.”** An individual has the same alleles all their life. What changes is the allele frequency in the population from generation to generation.

## Povzetek

- Variation (differences between individuals) is a condition for evolution.
- Mutations are the only source of new alleles and are random; recombination (crossing over, distribution of chromosomes, fertilisation) shuffles existing alleles.
- Natural selection acts on the phenotype; recessive alleles hide in heterozygotes.
- The gene pool is all the alleles of a population; evolution is a change in allele frequencies.
- The gene pool is changed by mutations, natural selection, migration (gene flow) and genetic drift (chance in small populations).
- Artificial selection: a human does the choosing (breeds, cultivars). Antibiotic resistance is selection triggered by humans: the medicine does not create resistant bacteria but kills the sensitive ones.

## Drugače: Kot zgodba

In 1928 Alexander Fleming discovered penicillin, and in the 1940s penicillin saved thousands of wounded people. When he received the Nobel Prize in 1945, he gave a warning: anyone who takes too little penicillin will breed bacteria that survive it.

Imagine Maja with tonsillitis. A billion bacteria live in her throat. Almost all of them are sensitive to penicillin, but because of a mutation long ago, a few hundred have an allele for an enzyme that breaks penicillin down. Maja starts taking the tablets. Sensitive bacteria die in their thousands. After three days she feels well and puts the tablets away in a drawer.

Who is left? The most resistant ones. They no longer have competitors for food and space, so they multiply quickly. When the infection returns, the population in Maja's throat is different: most of the bacteria are resistant. Maja has not changed, and her bacteria have not “learned” anything either. What has changed is the composition of the population.

When Maja sneezes in the waiting room, some of these bacteria pass to other people. This is migration: alleles for resistance enter a new gene pool.

## Drugače: Korak za korakom s številkami

We start with $1000$ sensitive and $10$ resistant bacteria. Every day the antibiotic kills $90\,\%$ of the sensitive ones and none of the resistant ones. The survivors double by the next day.

| Day | Sensitive | Resistant | Fraction of resistant |
|---|---|---|---|
| 0 | $1000$ | $10$ | $\approx 1\,\%$ |
| 1 | $200$ | $20$ | $\approx 9\,\%$ |
| 2 | $40$ | $40$ | $50\,\%$ |
| 3 | $8$ | $80$ | $\approx 91\,\%$ |

Calculation for day 1: $10\,\%$ of $1000$ sensitive bacteria remain, which is $100$, and they double to $200$. The resistant ones simply double: $10 \cdot 2 = 20$. Fraction: $\dfrac{20}{220} \approx 0.09$.

What does the table tell us? Each day there are only twice as many resistant bacteria, but their fraction jumps from $1\,\%$ to $91\,\%$. If you stop the treatment on the second day, half the bacteria are already resistant and the sensitive ones have not been completely killed. The model is simplified: in the body, the immune system usually removes the handful of remaining bacteria. But the main point holds: every antibiotic treatment is selection in favour of resistant bacteria, so we take antibiotics only when they are really needed, and in the way they are prescribed.

## Preveri se

? A biologist says: “In the gene pool of this mosquito population, the frequency of the allele for insecticide resistance has increased.” What is a gene pool?
- The genes of one mosquito that survived the spraying.
~ One individual has only two alleles of each gene. The gene pool refers to the whole population.
+ All the alleles of all the individuals in a population.
- All the mosquitoes that are resistant to the insecticide.
~ This is part of the population, not its alleles. The gene pool also includes the alleles of sensitive individuals.
> The gene pool is all the alleles of all the individuals in a population. Evolution is a change in the allele frequencies in it.

? Which sequence correctly describes how a resistant population of bacteria arises?
- antibiotic → bacteria change → resistant ones multiply
~ This is Lamarck's explanation. An antibiotic does not change DNA; resistant alleles have to exist beforehand.
+ random mutation → antibiotic kills the sensitive ones → resistant ones multiply
- resistant ones multiply → random mutation → antibiotic kills the sensitive ones
~ Resistant bacteria cannot take over before the allele for resistance exists at all (mutation) and before selection removes their competitors.
> First an allele arises through a random mutation, then selection (the antibiotic) lets the resistant ones survive, and these multiply and change the composition of the population.

? Tomaž stops taking an antibiotic after two days because he feels better. What happens to the population of bacteria in his throat?
- The bacteria learn that the antibiotic cannot kill them.
~ Bacteria do not learn, and the antibiotic does not change their DNA. What changes is which ones survive.
- The patient becomes resistant to the antibiotic and it will not help him next time.
~ It is the bacteria that are resistant, not the patient. The patient's body does not adapt to the antibiotic.
+ The most resistant bacteria survive and multiply, so the fraction of resistant bacteria in the population increases.
> Interrupted treatment kills only the most sensitive ones. The survivors have fewer competitors, so their fraction increases.

? In a sample of $100$ people, $49$ are BB, $42$ are Bb and $9$ are bb. What is the frequency of allele B?
- $0.49$
~ This is only the fraction of BB people. You have to count alleles: each Bb also has one B allele.
- $0.91$
~ This is the fraction of people who have at least one B. You have to count alleles, not people.
+ $0.7$
> There are $2 \cdot 49 + 42 = 140$ B alleles and $200$ alleles in total, so $p = \dfrac{140}{200} = 0.7$.

? After treatment, $20$ resistant bacteria remain, which divide in two every $20$ minutes. How many are there after $160$ minutes?
- $320$
~ This is $20 \cdot 8 \cdot 2$: you have confused $2^8$ with $2 \cdot 8$. At each of the $8$ divisions the number doubles, so the factor is $2^8 = 256$.
- $3200$
~ This is $20 \cdot 160$: time is not the number of divisions. First calculate how many times the bacteria divide.
+ $5120$
> There are $\dfrac{160}{20} = 8$ divisions, so $20 \cdot 2^8 = 20 \cdot 256 = 5120$.

:::simboli
p | frequency of allele L | p = \dfrac{\text{number of L alleles}}{\text{number of all alleles}} | – | in the simulation, the frequency of allele A; between 0 and 1
q | frequency of allele a | q = \dfrac{\text{number of a alleles}}{\text{number of all alleles}} | – | between 0 and 1
N | number of bacteria in the population | | – | in the simulation, the population size
N_{\mathrm{res}} | number of resistant bacteria at the start | N_\mathrm{res} = N \cdot \text{fraction} | –
N_{\mathrm{after}} | number of resistant bacteria after multiplying | N_\mathrm{after} = N_\mathrm{res} \cdot 2^n | –
n | number of divisions | | – | one division doubles the number of bacteria
:::
