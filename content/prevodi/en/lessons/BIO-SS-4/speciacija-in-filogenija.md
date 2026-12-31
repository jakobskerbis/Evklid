---
izvirnik: 8ff9cefe6ed0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the class chat Jan sends a photo of a mule and adds: “The horse and the donkey are the same species. Otherwise they couldn't have offspring together.”

Jan is only half right. Offspring do result, but a mule is almost always sterile, so horse genes do not flow permanently into donkeys. This is precisely the criterion by which biologists tell species apart.

It is similar with an app that two teams develop separately. At first the two versions still exchange files; after a few years one can no longer read the other's format. In this way one species becomes two: this is **speciation**. And from the differences between present-day species we can work out who is closer to whom and when they split: this is **phylogeny**.

## Razlaga

**1. Microevolution and speciation.** In population genetics we followed how allele frequencies change in *one* population with a shared gene pool. In speciation, however, the gene pool splits into two, between which genes no longer flow.

A **biological species** is a group of populations whose individuals interbreed in nature and have fertile offspring. They are separated from other species by **isolating barriers** (reproductive isolation).

**2. Geographic or ecological isolation.** The split begins in one of two ways.

In **geographic isolation** a population is divided by a physical obstacle: a mountain range, a river, a strait. Different selection and genetic drift act on each side, so the two populations slowly diverge. This is **allopatric speciation**; this is how Darwin's finches arose on the Galápagos Islands.

In **ecological isolation** there is no obstacle: the two populations live in the same area but use a different host or different food. This is **sympatric speciation**. In North America the fly *Rhagoletis pomonella* used to lay its eggs in hawthorn fruit, but some of the flies moved to introduced apple trees. The flies mate on their own fruit, and apples ripen a few weeks earlier than hawthorn, so apple flies and hawthorn flies rarely meet.

So the difference lies in *where* the obstacle is: in geographic isolation it is in space, in ecological isolation in the way of life.

**3. Barriers before and after fertilisation.** When two populations differ enough, they are separated by barriers. We divide these by one question: does a zygote form at all?

| Barrier | When it acts | Example |
|---|---|---|
| ecological (habitat) | before fertilisation | apple fly and hawthorn fly |
| temporal | before fertilisation | two frogs that spawn in different months |
| behavioural | before fertilisation | a different song or courtship dance |
| mechanical | before fertilisation | the genitals do not fit together |
| gametic | before fertilisation | the sperm does not recognise the egg (sea urchins) |
| hybrid does not survive | after fertilisation | the embryo dies |
| hybrid is sterile | after fertilisation | mule, liger |
| hybrid breakdown | after fertilisation | the offspring of hybrids are weak |

**Prezygotic barriers** (before fertilisation) prevent the formation of a zygote. **Postzygotic barriers** (after fertilisation) act when the zygote already exists. The result is the same for both: the genes do not mix.

:::premisli
A horse has $2n = 64$ chromosomes, a donkey $2n = 62$. How many does a mule have, and why can it not form normal sex cells?
---
A mule gets $32$ chromosomes from the horse and $31$ from the donkey, $32 + 31 = 63$ in total. The chromosomes of horse and donkey are not true homologous pairs, so they cannot pair properly in meiosis and the gametes get the wrong sets of chromosomes.
:::

**4. Cladogram or pedigree.** In a pedigree from genetics there are individual people, with named parents above their children. A **cladogram** is similar in shape but different in content:

- at the ends of the branches are species or groups, never individual organisms;
- ancestors are not drawn as known organisms; each is a **node**, a point where a branch splits;
- a node is the common ancestor of all the branches that grow from it.

Groups are united by **shared derived traits**: novelties of a common ancestor inherited by all its descendants (feathers in birds, hair in mammals). A trait that all organisms have (DNA) does not help, because it does not distinguish any group from the others.

You read relatedness from the nodes: closer relatives have a more recent common ancestor. The order of the branch ends tells you nothing, because branches can be rotated around a node.

**5. Three domains instead of two groups.** For a long time cells were divided into prokaryotes (without a nucleus) and eukaryotes. In 1977 Carl Woese compared the rRNA sequence of the small subunit of the ribosome, which every cell has, and showed that prokaryotes are two very different groups. This gave rise to the three **domains**: bacteria (true bacteria or eubacteria), archaea and eukaryotes.

| Trait | Bacteria | Archaea | Eukaryotes |
|---|---|---|---|
| nucleus | no | no | yes |
| peptidoglycan in the wall | yes | no | no |
| bond in membrane lipids | ester | ether | ester |
| histones on DNA | no | in many | yes |

In their genes for transcription and translation, archaea are closer to eukaryotes than to bacteria:

:::risba skica
opis: A cladogram of the three domains. From node 1 at the bottom two branches split off: a branch to bacteria on the left and a branch that splits into archaea and eukaryotes at node 2. Node 2 is more recent and lies higher.
območje: 0; 0 .. 10; 6,2
enota: 30
črta: 3,5; 0,4 -> 3,5; 1 | modra
črta: 3,5; 1 -> 1,5; 5 | modra
črta: 3,5; 1 -> 8,5; 5 | modra
črta: 6; 3 -> 5; 5 | modra
točka: 3,5; 1 | node 1 | desno
točka: 6; 3 | node 2 | desno
napis: 1,5; 5,2 | Bacteria | nad
napis: 5; 5,2 | Archaea | nad
napis: 8,5; 5,2 | Eukaryotes | nad
podnapis: Node 2 is the common ancestor of archaea and eukaryotes.
:::

So archaea are not “special bacteria”. They do not live only in hot springs: methanogenic archaea are also found in a cow's rumen and in your gut.

In the simulation below, “Three domains”, place the methanogens from marshes first and notice that they do not belong to bacteria, even though they have no nucleus. In “Barriers between species” ask for each example: has a zygote formed?

**6. The molecular clock alongside fossils.** There are few fossils of known age, but every present-day species has DNA. After a split, each species accumulates its own, mostly neutral mutations at an approximately constant rate. More differences in the same gene mean an older split.

We measure the rate of the clock on a pair of species dated by a fossil ($d_0$ differences in time $t_0$):

$$r = \frac{d_0}{t_0}$$

For another pair with $d$ differences, the time since the split is:

$$t = \frac{d}{r}$$

We measure time in **Ma** (million years). The clock ticks randomly, so it gives only an estimate. For old splits we use slow genes (rRNA), for recent ones fast genes (mitochondrial DNA).

:::premisli
A researcher has the sequences of the same gene in three present-day species, but no dated fossil. What can she conclude about the splits from the differences, and what can she not?
---
The differences alone tell only which split is older and by what factor. To convert numbers of differences into years we need the rate $r$, and this is known only from a pair of known age, that is, from a fossil.
:::

## Rešeni primeri

### Example 1: which barrier? (easier)

An ornithologist who identifies birds by their song with a phone app collects four descriptions:
a) Two populations of warblers live in the same forest, but the females of one do not respond to the song of the males of the other.
b) Two species of frog live in the same pond; one spawns in March, the other in May.
c) A lion and a tigress in a zoo have a liger; male ligers are sterile.
d) Two populations of lizards are separated by a strait, so they do not meet.

**Podatki:** four descriptions a), b), c) and d)
**Iščemo:** the type of isolation or barrier for each description

:::formula
No zygote forms → prezygotic. The hybrid dies or is sterile → postzygotic. An obstacle in space → geographic isolation.
:::

**Rešitev:**

1. a) They meet but do not recognise each other: a **behavioural, prezygotic** barrier.
2. b) They live together, but not at the same time: a **temporal, prezygotic** barrier.
3. c) The hybrid forms and survives but is sterile: a **postzygotic** barrier.
4. d) **Geographic isolation.** We do not know whether they are already two species: if they still bred and had fertile offspring after coming into contact, they would be the same species.
5. Answer: a) and b) are prezygotic barriers, c) is postzygotic, d) is geographic isolation, which may only later lead to new species.

### Example 2: a clock from a sequencer

Using a sequencer the size of a phone connected to a laptop, researchers read the same gene, $2000$ nucleotides long, in frogs of species A, B and C. A and B differ at $40$ sites and, according to fossils, split $10\,\mathrm{Ma}$ ago. A and C differ at $100$ sites. When did A and C split?

**Podatki:** gene length $2000$ nucleotides, $d_0 = 40$, $t_0 = 10\,\mathrm{Ma}$, $d = 100$
**Iščemo:** the time $t$ since A and C split

:::formula
$r = \dfrac{d_0}{t_0}$, then $t = \dfrac{d}{r}$
:::

**Rešitev:**

1. We calibrate the clock on a pair of known age: $r = \dfrac{40}{10} = 4$ differences per million years.
2. Since every million years brings $4$ differences, $t = \dfrac{100}{4} = 25$, so $25\,\mathrm{Ma}$.
3. Check: $\dfrac{40}{2000} \cdot 100 = 2$ and $\dfrac{100}{2000} \cdot 100 = 5$ per cent; $2.5$ times more differences means a time $2.5$ times longer.
4. Answer: A and C split approximately $25$ million years ago.

### Example 3: a cladogram from differences (harder)

In a gene $1000$ nucleotides long, the differences between wolf, fox, cat and lion were counted. Fossils show that the wolf and the fox split $12\,\mathrm{Ma}$ ago. Draw the cladogram and estimate the ages of the other two nodes.

| Pair | Differences |
|---|---|
| wolf – fox | 24 |
| cat – lion | 20 |
| wolf or fox with cat or lion (4 pairs) | 92 |

**Podatki:** gene length $1000$ nucleotides, $d_0 = 24$ (wolf – fox), $t_0 = 12\,\mathrm{Ma}$, $d_1 = 20$ (cat – lion), $d_2 = 92$ (between the dog family and the cat family)
**Iščemo:** the shape of the cladogram, the age of the cat – lion node and of the dogs – cats node

:::formula
The sister pair has the fewest differences. Then $r = \dfrac{d_0}{t_0}$ and $t = \dfrac{d}{r}$.
:::

**Rešitev:**

1. The cat and the lion have the fewest differences ($20$), so they are sister species with one node.
2. The wolf and the fox ($24$) are the other sister pair.
3. All four pairs between the two groups have $92$ differences, so the oldest node joins the two pairs: (wolf, fox) and (cat, lion).
4. Rate of the clock: $r = \dfrac{24}{12} = 2$ differences per million years.
5. Cat – lion node: $t_1 = \dfrac{20}{2} = 10$, so $10\,\mathrm{Ma}$.
6. Calculate the age of the oldest node yourself.

:::premisli
When did the dog branch and the cat branch split?
---
$t_2 = \dfrac{92}{2} = 46$, so approximately $46$ million years ago. The cladogram has two more recent nodes ($12\,\mathrm{Ma}$ and $10\,\mathrm{Ma}$) and one old one ($46\,\mathrm{Ma}$).
:::

## Pogoste napake

- **“If they have offspring, they are the same species.”** The criterion is *fertile* offspring in nature; a mule is sterile. Correction: ask yourself whether the hybrid passes its genes on.
- **“Two separated populations are already two species.”** Geographic separation is only the beginning. Correction: they are two species when the barriers remain even on renewed contact.
- **“Neighbouring branch ends are the closest relatives.”** Branches can be rotated around a node, so being neighbours in the picture means nothing. Correction: look for the most recent common node.
- **“Archaea are a kind of bacteria because they have no nucleus.”** The absence of a nucleus is an old trait, not a shared novelty. Correction: we distinguish domains by rRNA sequence, by which archaea are closer to us.
- **“Time is differences times rate.”** Anyone who swaps the roles gets $t = d \cdot r$ or $t = \dfrac{d}{t_0}$ (wrong). Correction: divide the differences by the rate, $t = \dfrac{d}{r}$.

## Povzetek

- Biological species: populations that interbreed in nature and have fertile offspring.
- Speciation: the gene pool splits. Geographic isolation (a physical obstacle) leads to allopatric speciation, ecological isolation (a different environment in the same area) to sympatric speciation.
- Prezygotic barriers (e.g. temporal, behavioural) prevent the formation of a zygote; postzygotic ones (the hybrid dies or is sterile) act after it. The mule ($63$ chromosomes) is sterile.
- Cladogram: a node is a common ancestor; you read relatedness from the most recent common node; groups are defined by shared derived traits.
- Molecular clock: $r = \dfrac{d_0}{t_0}$ from a fossil, then $t = \dfrac{d}{r}$; it gives an estimate.
- Three domains (Woese, rRNA): bacteria, archaea, eukaryotes; archaea are closer to eukaryotes.

## Drugače: Na sliki

We draw the cladogram from Example 3 so that height means time: the ends of the branches are today, and older nodes are lower.

:::risba skica
opis: A cladogram of the wolf, fox, cat and lion with time. The wolf and the fox join at a node 12 million years ago, the cat and the lion 10 million years ago, and the two groups join at the bottom 46 million years ago.
območje: 0; 0 .. 10; 6,2
enota: 30
črta: 1,5; 5 -> 1,5; 3,9 -> 3,5; 3,9 -> 3,5; 5 | modra
črta: 6,5; 5 -> 6,5; 4,1 -> 8,5; 4,1 -> 8,5; 5 | oranžna
črta: 2,5; 3,9 -> 2,5; 0,8 -> 7,5; 0,8 -> 7,5; 4,1 | siva
črta: 5; 0,8 -> 5; 0,3 | siva
napis: 1,5; 5,2 | wolf | nad
napis: 3,5; 5,2 | fox | nad
napis: 6,5; 5,2 | cat | nad
napis: 8,5; 5,2 | lion | nad
napis: 2,6; 3,4 | 12 Ma | desno
napis: 7,6; 3,6 | 10 Ma | desno
napis: 5; 0,9 | 46 Ma | nad
:::

The two short forks at the top are recent splits, the long join at the bottom is old. If you rotate the wolf – fox fork, nothing changes: the node stays at the same height.

## Drugače: Iz vsakdanjega življenja

Languages evolve like species. Proto-Slavic gave rise to Slovenian, Croatian, Czech and others. The speakers were separated by mountains and distances (geographic isolation), and in each group the words changed in their own way.

- As long as two speakers understand each other, they are the “same species”; when they no longer do, the barrier is complete.
- Shared novelties in words, like shared derived traits, tell us which languages are closer to each other.
- From the number of replaced basic words linguists estimate when two languages split. They calibrate this “clock” with old written records, as biologists do with fossils.

## Preveri se

? Which statement about the three domains is correct?
- Archaea are a special group of bacteria, because like bacteria they have no nucleus.
~ The absence of a nucleus is an old trait that they share, not a shared novelty. By rRNA archaea are closer to eukaryotes.
+ By rRNA sequence and histones, archaea are closer to eukaryotes than to bacteria.
- The division into three domains is based on whether a cell has a nucleus.
~ By the nucleus we distinguish only prokaryotes and eukaryotes. Woese defined the domains by rRNA sequence.
> Archaea and eukaryotes have a more recent common ancestor than archaea and bacteria.

? According to fossils, species A and B split $8\,\mathrm{Ma}$ ago, and they differ at $32$ sites in a gene. A and C differ at $60$ sites in the same gene. When did A and C split?
- $480\,\mathrm{Ma}$ ago
~ This is $60 \cdot 8$: you multiplied the differences by the time.
- $7.5\,\mathrm{Ma}$ ago
~ This is $\dfrac{60}{8}$: you divided the differences by the time instead of by the rate of the clock.
+ $15\,\mathrm{Ma}$ ago
- $240\,\mathrm{Ma}$ ago
~ This is $60 \cdot 4$: you calculated the rate correctly, but multiplied the differences by it instead of dividing.
> $r = \dfrac{32}{8} = 4$ differences per million years, $t = \dfrac{60}{4} = 15$, so $15\,\mathrm{Ma}$.

? Žiga writes about the cladogram of the three domains: “Bacteria are drawn right next to archaea, so bacteria and archaea are each other's closest relatives.” Where is the mistake?
- There is no mistake; neighbouring branches in the picture are the closest relatives.
~ Branches can be rotated around a node. Being neighbours in the picture does not tell you about relatedness.
+ Relatedness is read from the most recent common node, not from which branch ends are neighbours.
- The mistake is in the picture: archaea should be drawn as the ancestors of eukaryotes.
~ In a cladogram all present-day groups are at the ends of the branches. Ancestors are nodes, not present-day groups.
> Archaea and eukaryotes share node 2, which is more recent than node 1, so they are closer to each other than archaea and bacteria are.

? How do prezygotic barriers differ from postzygotic ones?
- Prezygotic ones act only in plants, postzygotic ones in animals.
~ Both kinds of barrier occur in plants and in animals. We tell them apart by the zygote.
+ Prezygotic ones prevent the formation of a zygote; postzygotic ones act when the zygote already exists.
- With postzygotic barriers the offspring is fertile, so genes flow.
~ Just the opposite: the hybrid dies or is sterile.
> The dividing line is fertilisation: temporal, behavioural, mechanical and gametic barriers act before it, hybrid sterility after it.

? In Lake Victoria the females of one species of cichlid fish choose red males, the females of another blue ones. When the water became murky and the colours could not be seen, fish of the two species began to mate with each other and had fertile offspring. What had separated them before?
- geographic isolation
~ They live in the same lake; there was no obstacle in space.
+ a behavioural prezygotic barrier: choosing a mate by colour
- hybrid sterility
~ The offspring are fertile, so there was no postzygotic barrier.
> Only mate choice separated them; when the murky water removed this barrier, the genes mixed again.

<<RACUN
vrednost: 32+31 | 63
vrednost: 40/10 | 4
vrednost: 100/4 | 25
vrednost: 40/2000*100 | 2
vrednost: 100/2000*100 | 5
vrednost: 24/12 | 2
vrednost: 20/2 | 10
vrednost: 92/2 | 46
vrednost: 32/8 | 4
vrednost: 60/4 | 15
>>

:::simboli
r | rate of the molecular clock (differences per million years) | r = \frac{d_0}{t_0} | Ma^{-1} | we calibrate it with a fossil
d_0 | number of differences in a pair of known age | | – | in the same gene
t_0 | time of the split, known from a fossil | | Ma |
d, d_1, d_2 | number of differences between species | | – | in the same gene
t, t_1, t_2 | time since the species split | t = \frac{d}{r} | Ma | an estimate, not an exact date
:::
