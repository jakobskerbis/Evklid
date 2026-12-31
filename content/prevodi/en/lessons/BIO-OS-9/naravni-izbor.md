---
izvirnik: afc6fdd6bb27
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Find the Galápagos Islands on a map. They lie on the equator, about $1000\,\mathrm{km}$ west of South America. In $1835$ the ship Beagle sailed there with a young naturalist, Charles Darwin, on board. The birds he brought home revealed something unusual: finches from different islands have different beaks, thick ones for hard seeds or thin ones for insects.

The second story is closer to home: a doctor prescribes you an antibiotic for seven days because of a bacterial infection. After three days nothing hurts any more. Why must you take it to the end? And why do hospitals increasingly find bacteria that hardly any antibiotic can kill?

The same phenomenon lies behind both stories. Living things of the same species differ slightly, and the environment decides which of them will have offspring. Darwin called this **natural selection**.

## Razlaga

First one example from start to finish, then the rule we draw from it.

**Drought on the island.** A small island is home to $1200$ finches of the same species. $300$ birds have a thicker beak, $900$ a thinner one. One year it hardly rains at all. The soft seeds run out and only hard ones are left. A thick beak can crush them, a thin one barely can.

By the end of the drought $60\,\%$ of the birds with a thick beak survive, but only $10\,\%$ of those with a thin one:

- with a thick beak: $300 \cdot 0.6 = 180$,
- with a thin beak: $900 \cdot 0.1 = 90$,
- in total: $180 + 90 = 270$.

Before the drought $\dfrac{300}{1200} = 0.25$ of the birds had a thick beak, that is, a quarter of them. After the drought it is $\dfrac{180}{270} \approx 0.67$, that is, two thirds.

:::risba stolpci
opis: The number of finches before and after the drought. Before the drought, 300 with a thick beak and 900 with a thin beak. After the drought, 180 with a thick beak and 90 with a thin beak.
podnapis: Finches before and after the drought
os: number of birds
korak: 200
stolpec: thick, before | 300
stolpec: thin, before | 900
stolpec: thick, after | 180
stolpec: thin, after | 90
:::

This really happened: on the island of Daphne Major in $1977$, the biologists Peter and Rosemary Grant, a married couple, took measurements showing that it was mainly finches with thicker beaks that survived the drought.

:::premisli
What kind of beaks will the chicks that hatch after the drought have? Make a prediction and say why.
---
More chicks will have a thick beak than before the drought. Beak thickness is inherited, and most of the parents now have thick beaks.
:::

From this example we can read off the steps that apply to all living things.

**Step 1: genetic variation.** The birds differed even before the drought. Differences between individuals of the same species that are written in their genes are called **genetic variation**. Part of it comes from meiosis and fertilisation, which shuffle the alleles every time.

**Step 2: mutations.** But where do new alleles come from in the first place? They arise by **mutation**, a change in the base sequence of DNA. Example: through an error in DNA replication, the section ATGCCA changes into ATGTCA. Mutations arise at random, also because of UV light or radiation. Most have no effect or are harmful; a few are beneficial. A mutation does not arise because the organism needs it. In animals, only a mutation in a sex cell is inherited.

**Step 3: natural selection.** The drought did not create thick beaks; it only selected the birds that already had them. Natural selection operates when all of the following hold:

1. More offspring are born than can survive.
2. Individuals differ from one another.
3. The differences are inherited.
4. Individuals with a favourable characteristic survive more often and have more offspring.

The consequence: favourable alleles become more common from generation to generation. What changes is the **population**, all the individuals of the same species in one area, not a single bird.

**Step 4: adaptation.** An **adaptation** is an inherited characteristic that increases an individual's chance of surviving and having offspring in its environment. A thick beak is an adaptation to drought; the white winter fur of the mountain hare is an adaptation to snow. An adaptation holds for a particular environment: in a rainy year it may be the thin beak that is an advantage.

**Step 5: antibiotic resistance.** The same happens in bacteria, only faster, because they can divide every $20\,\mathrm{min}$. Among billions of bacteria, a few happen to have a mutation that means the antibiotic does not harm them. The antibiotic kills the susceptible ones and the resistant ones multiply. If you stop treatment too early, it is precisely the least susceptible ones that remain, so take antibiotics as the doctor instructs. They do not work against viruses, for example when you have a cold.

:::premisli
A classmate says: “The bacteria got used to the antibiotic, just as I get used to the cold water in the swimming pool.” Does this accurately describe what happened? How do the two cases differ?
---
No. An individual bacterium does not get used to it. The resistant bacteria had the mutation before treatment, by chance. The antibiotic merely killed off the susceptible ones, so the resistant ones remained and multiplied.
:::

**Step 6: geographic isolation.** The wind once carried a few finches from the mainland to the Galápagos. Their descendants spread to several islands with sea between them, so birds from different islands do not meet and do not mate. A sea, mountain range or river that separates parts of a population causes **geographic isolation**.

:::risba skica
opis: A schematic map, not to scale. On the left is the mainland of South America. An arrow about 1000 km long leads from the mainland to island A. Two shorter arrows lead from island A to islands B and C. On island A the finches have a thick beak, on island B a thin one, on island C a medium one.
območje: 0; 0 .. 12; 7
enota: 24
lik: 0,2; 0,5 -> 2,5; 0,5 -> 3; 3,5 -> 2,4; 6,5 -> 0,2; 6,5 | siva
napis: 1,4; 3,5 | mainland | sredina
puščica: 3,2; 4,2 -> 6,9; 4,9 | 1000 km | nad
krog: 8; 5 | 0,9 | zelena
napis: 8; 5 | A | sredina | debelo
napis: 8; 6,1 | thick | nad
krog: 10,6; 3 | 0,8 | zelena
napis: 10,6; 3 | B | sredina | debelo
napis: 10,6; 2 | thin | pod
krog: 7,6; 2,1 | 0,7 | zelena
napis: 7,6; 2,1 | C | sredina | debelo
napis: 7,6; 1,2 | medium | pod
puščica: 8,8; 4,5 -> 9,9; 3,5
puščica: 7,9; 4 -> 7,7; 2,9
:::

Different mutations arise on each island, and the environment selects differently. After many generations the populations from two islands differ so much that even if they meet again they can no longer mate, or they have infertile offspring. They are then two **species**. A species consists of individuals that mate with one another and have fertile offspring. This is how more than a dozen species of finch arose on the Galápagos from ancestors that came from the mainland.

In the simulation below, “Mutation, natural selection, isolation”, sort the examples into three groups. Look at whether the DNA changed, the environment did the selecting, or something separated the population.

## Rešeni primeri

### Example 1 (easier): resistant bacteria are already waiting

There are $2 \cdot 10^8$ bacteria in an inflamed throat. The mutation that makes a bacterium resistant to the antibiotic occurs by chance in about one bacterium in $10^7$. How many resistant bacteria are in the throat even before the first tablet?

**Podatki:** $N = 2 \cdot 10^8$, one resistant bacterium per $k = 10^7$ bacteria
**Iščemo:** the number of resistant bacteria $N_\mathrm{res}$

:::formula
$N_\mathrm{res} = \dfrac{N}{k}$
:::

**Rešitev:**

1. In every group of $10^7$ bacteria, one is resistant.
2. $N_\mathrm{res} = \dfrac{2 \cdot 10^8}{10^7} = 2 \cdot 10 = 20$.
3. The antibiotic kills the susceptible bacteria but does not work on these $20$.
4. Answer: even before treatment there are about $20$ resistant bacteria in the throat. The antibiotic did not create them.

### Example 2: the mountain hare and shorter winters

The mountain hare also lives in the Julian Alps. It turns white when the days get shorter, regardless of the snow. Suppose a hare is white for $170$ days a year. Because of warmer winters the snow comes later, and in its area it now lies for only $140$ days. A few hares in the population have a different allele and turn white $20$ days later. For how many days is a hare white on snow-free ground, for ordinary hares and for late hares? What will happen to the population?

**Podatki:** an ordinary hare is white for $170$ days, snow lies for $140$ days, late hares turn white $20$ days later
**Iščemo:** the days on snow-free ground for both types of hare and the change in the population

:::formula
days on snow-free ground = days with white fur − days with snow; the allele that increases an individual's chance of survival becomes more common in the population
:::

**Rešitev:**

1. An ordinary hare is white on snow-free ground for $170 - 140 = 30$ days. Predators quickly spot it there.
2. A late hare is white for $170 - 20 = 150$ days, so on snow-free ground for $150 - 140 = 10$ days.
3. Late hares are visible to predators for a third as many days, so more of them survive and have more young with the allele for turning white late.
4. Answer: an ordinary hare is white on snow-free ground for $30$ days, a late one for $10$ days. From generation to generation there will be more and more late hares. Without this allele there would simply be fewer and fewer hares, because selection only chooses among differences that already exist.

### Example 3 (harder): lizards that moved house

On a map of southern Dalmatia there are two small islands, Pod Kopište and Pod Mrčaru. In $1971$ researchers moved $5$ pairs of Italian wall lizards from the first to the second. After about $36$ years the lizards on Pod Mrčaru had larger heads and a stronger bite, and they ate far more plants, which are more plentiful there than insects. Assume that one lizard generation lasts about $1.2$ years. How many generations have passed, what explains the change, and has a new species arisen?

**Podatki:** $5$ pairs ($10$ lizards), time $t = 36$ years, one generation $T = 1.2$ years, more plant food on the new island
**Iščemo:** the number of generations $r$, an explanation of the change, an answer about the new species

:::formula
$r = \dfrac{t}{T}$; a new species arises when individuals from the separated populations can no longer mate and have fertile offspring
:::

**Rešitev:**

1. Number of generations: $r = \dfrac{36\,\mathrm{years}}{1.2\,\mathrm{years}} = 30$.
2. Plants are tough. Lizards with a larger head and a stronger bite could eat them more easily, so they had more offspring. This is natural selection.
3. The sea separates the lizards on Pod Mrčaru from the population on Pod Kopište. This is geographic isolation.
4. The two populations differ, but there is no evidence that they could no longer mate. That usually takes many more generations.
5. Answer: about $30$ generations have passed. The larger head is explained by natural selection with the new food. A new species has not yet arisen.

### Example 4: your turn – when you stop treatment

Continue Example 1. After two days of treatment only the resistant bacteria are left in the throat, say $20$. At that point the patient stops taking the antibiotic. The resistant bacteria divide every $20\,\mathrm{min}$. How many are there after $3$ hours?

**Podatki:** $N_0 = 20$, $t_\mathrm{d} = 20\,\mathrm{min}$, $t = 3\,\mathrm{h} = 180\,\mathrm{min}$
**Iščemo:** the number of bacteria $N$

:::formula
$n = \dfrac{t}{t_\mathrm{d}}$, then $N = N_0 \cdot 2^n$ (from the lesson on biotechnology)
:::

**Rešitev:**

1. Number of divisions: $n = \dfrac{180\,\mathrm{min}}{20\,\mathrm{min}} = 9$.
2. Nine doublings: $2^9 = 512$.
3. Calculate $N$ yourself and think about what it means for the treatment.

:::premisli
How many resistant bacteria are in the throat after $3$ hours? Will the same antibiotic help now?
---
$N = 20 \cdot 512 = 10\,240$. They are all descendants of resistant ones, so the same antibiotic will not work on them. The doctor will have to choose a different one.
:::

## Pogoste napake

- **“The giraffe stretched its neck, so its young had longer ones.”** What an individual acquires during its life is not inherited. Giraffes with longer necks were born that way and had offspring more often.
- **“Bacteria get used to the antibiotic”** or even **“I have become resistant to the antibiotic”**. It is bacteria that become resistant, not people. The resistant bacteria already had the mutation; the antibiotic only selected them.
- **“A mutation arises because the organism needs it.”** Mutations are random. Only afterwards does the environment select the few that are beneficial.
- **“In natural selection the strongest survives.”** The one that survives and has offspring is the one best suited to the environment. A late hare is not stronger, only less visible.
- **“An animal evolves into a new species during its life.”** It is the population that changes over generations; an individual has the same genes all its life.

## Povzetek

- Genetic variation: individuals of the same species differ in their alleles.
- A mutation is a random change in the base sequence of DNA and the source of new alleles. Most are neutral or harmful.
- Natural selection: more offspring than can survive; differences are inherited; individuals with a favourable characteristic have more offspring. Favourable alleles become more common in the population, not in an individual.
- An adaptation is an inherited characteristic that increases survival and the number of offspring in a particular environment (a thick beak in a drought, white fur on snow).
- Antibiotic resistance: bacteria with a random mutation survive treatment and multiply.
- Geographic isolation (sea, mountain range, river) separates populations. Over many generations they become so different that they can no longer mate: a new species arises (the finches on the Galápagos).

## Drugače: Z analogijo

**A sieve.** Shake sand with grains of different sizes through a sieve. The grains are the variation in the population, the sieve is the environment. The sieve does not make a new grain, it only selects among the existing ones; new grains come from mutations. If you change the sieve, for example a dry year for a rainy one, different grains pass through.

**Dialects.** Slovenia is small, yet it has more than $40$ dialects. Mountains once separated the valleys, so words changed in their own way in each of them. Someone from Prekmurje (in the far north-east) and someone from Primorska (in the west) find it hard to understand each other's dialect, although the language has the same origin. In species it is alleles that change instead of words. The comparison has a limit: you can learn a language, but not genes.

## Drugače: Bolj natančno

Biologists describe natural selection using **allele frequency**: what proportion of all the alleles of a given gene in the population is this particular allele. After the drought the frequency of alleles for a thick beak increased. It is not enough for an individual to survive: what counts is how many offspring it leaves.

When a new population is founded by only a few individuals, like the $10$ lizards on Pod Mrčaru, they carry only a small part of the alleles of the old population, so the new population is different even without selection. This is called the **founder effect**.

Bacteria can also pass resistance on to each other: the gene for it is often on a plasmid, which a bacterium hands to its neighbour, even one of a different species. That is why resistance spreads faster than through mutations alone.


## Preveri se

? The olm lives in the caves of the Karst. It has no working eyes, but it senses smells and vibrations in the water very well. Which of the following is an **adaptation** in the olm?
- That it learned to live in the dark and so its young are blind.
~ What an individual acquires or learns during its life is not inherited. An adaptation is an inherited characteristic.
- Any mutation in its DNA.
~ Most mutations have no effect or are harmful.
+ An inherited keen sense of smell, which it uses to find food in the dark.
- That the caves are separated from the rivers on the surface.
~ That is a feature of the environment which can cause geographic isolation. An adaptation is a characteristic of a living thing.
> An adaptation is an inherited characteristic that increases an individual's chance of survival and of having offspring in its environment. In complete darkness smell replaces sight.

? Put the steps in the formation of a new finch species in order from first to last.
1. The wind carries a few finches from the mainland to an island.
2. The birds spread to several islands, separated by the sea.
3. Different mutations arise on each island and the environment selects differently.
4. After many generations the populations on the islands differ greatly.
5. Birds from different islands can no longer mate and have fertile offspring.
> First isolation, then mutations and selection over many generations. A new species arises only when the two populations can no longer mate successfully.

? What happens if a patient with a bacterial infection stops taking the antibiotic too early, as soon as they feel better?
- Nothing, because all the bacteria are already dead by then.
~ There are fewer bacteria, but not zero. The least susceptible ones are left.
- The patient becomes resistant to the antibiotic.
~ It is bacteria that become resistant, not people.
- The bacteria get used to the antibiotic during treatment and mutate because of it.
~ Mutations are random. The antibiotic only selects bacteria that were resistant beforehand.
+ Mainly the most resistant bacteria survive and multiply, so the same antibiotic works less well next time.
> The antibiotic is the environment that does the selecting. If you stop too early, the least susceptible bacteria remain.

? On an island, volcanic ash has covered the ground with a dark layer. The bars show how many dark and light beetles there were before and after the summer, during which birds hunted them. What percentage of the beetles are dark after the summer?
:::risba stolpci
opis: The number of beetles on an island with dark ground. Before the summer, 200 dark and 600 light. After the summer, 180 dark and 300 light.
podnapis: Beetles before and after the summer
os: number of beetles
korak: 100
stolpec: dark, before | 200
stolpec: light, before | 600
stolpec: dark, after | 180
stolpec: light, after | 300
:::
= 37.5 % | 0.5
~ 25 | This is the proportion of dark beetles before the summer, $\dfrac{200}{800}$. The question asks about after the summer.
~ 62.5 | This is the percentage of light beetles after the summer. There are $180$ dark ones out of $480$.
~ 90 | This is the percentage of dark beetles that survived, $\dfrac{180}{200}$. You are looking for the proportion of dark beetles among all the beetles after the summer.
> After the summer there are $180 + 300 = 480$ beetles in total, of which the dark ones make up $\dfrac{180}{480} = 0.375$, that is, $37.5\,\%$ (previously $25\,\%$).

? There are $5 \cdot 10^8$ bacteria in a culture. By chance, one in a million ($10^6$) is resistant to the antibiotic. How many bacteria survive when we flood the culture with the antibiotic?
- $0$
~ The antibiotic kills only the susceptible ones. The resistant ones, which were already there, survive.
- $5 \cdot 10^8$
~ This would be true if all the bacteria had got used to the antibiotic. Only those with the mutation survive.
- $5 \cdot 10^{14}$
~ You multiplied instead of dividing. One in a million means that you divide the number by $10^6$.
+ $500$
> $\dfrac{5 \cdot 10^8}{10^6} = 5 \cdot 10^2 = 500$. All their descendants are resistant.

:::simboli
N_\mathrm{res} | number of resistant bacteria | N_\mathrm{res} = \dfrac{N}{k} | – |
N | number of bacteria | N = N_0 \cdot 2^n | – | in Example 1, all the bacteria in the throat
k | how many bacteria there are for each resistant one | | – |
N_0 | initial number of bacteria | | – |
n | number of divisions | n = \dfrac{t}{t_\mathrm{d}} | – |
t | time | | min | in Example 3, in years
t_\mathrm{d} | time for one division | | min |
r | number of generations | r = \dfrac{t}{T} | – |
T | length of one generation | | year |
:::

<<RACUN
vrednost: 300*0.6 | 180
vrednost: 900*0.1 | 90
vrednost: 180+90 | 270
vrednost: 300/1200 | 0.25
vrednost: 180/270 | 0.67
vrednost: 2*10^8/10^7 | 20
vrednost: 170-140 | 30
vrednost: 170-20 | 150
vrednost: 150-140 | 10
vrednost: 36/1.2 | 30
vrednost: 180/20 | 9
vrednost: 2^9 | 512
vrednost: 20*2^9 | 10240
vrednost: 180/480 | 0.375
vrednost: 200/800 | 0.25
vrednost: 300/480 | 0.625
vrednost: 180/200 | 0.9
vrednost: 5*10^8/10^6 | 500
>>
