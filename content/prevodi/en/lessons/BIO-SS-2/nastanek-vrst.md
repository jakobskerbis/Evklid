---
izvirnik: 53e46205a9ef
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

While making vegetable soup, a classmate points to the worktop: “Broccoli, cauliflower, kale and kohlrabi are four different species. They look completely different, after all!” It sounds convincing. But all four plants are one and the same species, wild cabbage (*Brassica oleracea*). By **artificial selection**, farmers bred different varieties from the same ancestor: in broccoli they selected for flower buds, in kohlrabi for a thickened stem. These varieties still pollinate one another and produce seeds that germinate.

So what decides whether two organisms are the same species? Evidently not appearance. The answer also explains how one species becomes two and why a banana has no seeds.

## Razlaga

**1. Four pairs under the magnifying glass.** Look at the table and find what the pairs that are one species have in common.

| Pair | Appearance | Mating in nature | Offspring |
|---|---|---|---|
| broccoli and cauliflower | very different | yes | fertile |
| chiffchaff and willow warbler | almost identical | no (different song) | none |
| horse and donkey | similar | no, only when kept by humans | mule, infertile |
| German shepherd and dachshund | very different | yes | fertile |

Broccoli and cauliflower are one species, and so are the two dogs. The two warblers, which differ only in their song, are two species, and so are the horse and the donkey.

The pattern is clear: what decides is whether individuals in nature produce **fertile offspring**. This is the **biological definition of a species**: a species is a group of populations whose individuals mate with one another in nature and have fertile offspring. They are **reproductively isolated** from other species, which means that genes do not mix between species.

:::premisli
A lion and a tiger in a zoo can have a cub. Why do we still count them as two species? Think about why the definition says “in nature”.
---
In nature they almost never mate: they live in different environments and behave differently. In nature the barriers between them are enough to keep the genes from mixing. In the zoo, humans have removed the barriers.
:::

The definition has a limit. In bacteria and other organisms that reproduce asexually, and in fossils, we cannot check mating, so we tell species apart by structure and DNA.

**2. Barriers between species.** Reproductive isolation is maintained by **barriers**. We divide them according to the moment of fertilisation, when the two sex cells join to form a **zygote**.

| When | Barrier | Example |
|---|---|---|
| before fertilisation | geographical | two populations are separated by a canyon or the sea |
| before fertilisation | temporal | two species of frog mate in different months |
| before fertilisation | behavioural | fireflies with different flashing patterns |
| before fertilisation | mechanical | the sex organs or flowers do not fit together |
| after fertilisation | infertile or weak hybrids | mule |

In the simulation “Barriers between species” below, sort the examples into groups. Notice which barrier is the only one that acts after fertilisation.

**3. Speciation.** **Speciation** is the formation of a new species. The most common path is **allopatric** (geographical) speciation:

:::risba skica
opis: Two populations of the same species are separated by a river. On the left is population A, on the right population B. There is no gene flow between them.
območje: 0; 0 .. 10; 5
enota: 30
pravokotnik: 0,5; 0,5 .. 4,3; 4,5 | zelena
pravokotnik: 5,7; 0,5 .. 9,5; 4,5 | oranžna
pravokotnik: 4,6; 0 .. 5,4; 5 | modra polno
napis: 2,4; 2,5 | population A | sredina
napis: 7,6; 2,5 | population B | sredina
napis: 5; 2,5 | river | sredina
:::

1. A barrier (a river, a mountain range, the sea) divides the population into two parts. The **gene flow** between them stops.
2. In each part different mutations arise, a different natural selection acts, and there is **genetic drift** (random changes in gene frequency, stronger in a small population). The two **gene pools**, that is, all the genes of each population, differ more and more.
3. After many generations they no longer mate even if they meet again, or they have infertile offspring. Two species have formed.

:::premisli
The squirrels on the two sides of a canyon have developed separately for thousands of years. The canyon is filled in and the two populations meet. What would you have to observe to say that they are already two species? And what happens to the differences between the populations if the young of mixed pairs have fertile offspring of their own?
---
That individuals from the different populations do not mate, or that their offspring are infertile or weak. If they have fertile offspring, they are still one species and gene flow will mix them again.
:::

**Sympatric** speciation takes place in the same area, without a geographical barrier. In plants it often takes place through **polyploidy**: an individual arises with more than two sets of chromosomes. Such an individual is reproductively isolated from its parents in a single step.

For the calculations you need three symbols. A **set** of chromosomes is one complete collection, $x$ chromosomes. A body cell has $2n$ chromosomes, and a sex cell (**gamete**) after meiosis has half as many, $n$. In an ordinary diploid species, $2n = 2 \cdot x$. A polyploid has more sets: $2n = k \cdot x$, where $k$ is the number of sets. Meiosis works only if every chromosome has a partner.

**4. Adaptive radiation.** In a new environment with unused food sources, one species can quickly give rise to several. On the Galápagos Islands, more than a dozen species of finch arose from one ancestor. The beak of each is adapted to its food: for hard seeds it is thick and strong like a nutcracker, for insects it is thin like tweezers.

**5. Adaptations.** An **adaptation** is a characteristic that increases an individual's chances of surviving and reproducing in its environment. It can be in structure (a beak), in the working of the body (venom) or in behaviour (migration). It arises through natural selection: a mutation randomly brings a new characteristic, individuals with it leave more offspring, and so it becomes more and more common in the population.

A kitchen example is the chilli. The substance **capsaicin** burns mammals, which grind up the seeds. Birds hardly sense it, swallow the seeds whole and spread them. Plants with capsaicin therefore left more offspring. The plant did not “want” to burn; selection kept what worked.

**6. Extinction.** A species **becomes extinct** when its last individual dies. The great majority of species that have ever lived are extinct. Usually they die out one by one: the environment changes faster than the population adapts, a competitor displaces them, or genetic drift impoverishes a small population. From time to time there have been **mass extinctions**; about $66$ million years ago this is how the dinosaurs died out, except for the ancestors of birds. Today humans speed up extinction by destroying habitats and by hunting (the dodo).

## Rešeni primeri

### Example 1: why a mule is infertile

A horse has $64$ chromosomes in its body cells, a donkey $62$. How many chromosomes does a mule, the hybrid of a mare and a donkey, have? Why is it infertile?

**Podatki:** $2n_{\mathrm{horse}} = 64$, $2n_{\mathrm{donkey}} = 62$
**Iščemo:** the number of chromosomes of the mule $2n_{\mathrm{mule}}$ and the reason for its infertility

:::formula
Each parent gives a gamete with half its chromosomes: $n = \dfrac{2n}{2}$. The mule gets $2n_{\mathrm{mule}} = n_{\mathrm{horse}} + n_{\mathrm{donkey}}$.
:::

**Rešitev:**

1. Gamete of the mare: $\dfrac{64}{2} = 32$ chromosomes, because meiosis halves the number.
2. Gamete of the donkey: $\dfrac{62}{2} = 31$ chromosomes.
3. Mule: $32 + 31 = 63$ chromosomes.
4. $63$ is an odd number, and besides, the horse and donkey chromosomes are different. In meiosis they cannot all arrange themselves into pairs, so the mule does not make working gametes.
5. Answer: the mule has $63$ chromosomes and is infertile. That is why the horse and the donkey are two species (a barrier after fertilisation).

### Example 2: bread from a new species

Bread wheat arose in the fields. Farmers grew emmer wheat with $28$ chromosomes, and a wild grass with $14$ chromosomes grew beside the fields. The hybrid was infertile until an error in cell division doubled its number of chromosomes. How many chromosomes did the hybrid have and how many does bread wheat have? Is it a new species?

**Podatki:** $2n_{\mathrm{emmer}} = 28$, $2n_{\mathrm{grass}} = 14$, the number of chromosomes of the hybrid doubles
**Iščemo:** the chromosomes of the hybrid, the chromosomes of bread wheat, whether it is a new species

:::formula
$2n_{\mathrm{hybrid}} = n_{\mathrm{emmer}} + n_{\mathrm{grass}}$, after doubling $2n_{\mathrm{wheat}} = 2 \cdot 2n_{\mathrm{hybrid}}$
:::

**Rešitev:**

1. Gametes: $\dfrac{28}{2} = 14$ and $\dfrac{14}{2} = 7$ chromosomes.
2. Hybrid: $14 + 7 = 21$ chromosomes. The grass chromosomes have no partners among the emmer chromosomes, so it is infertile.
3. After doubling: $2 \cdot 21 = 42$ chromosomes. Now every chromosome has its own copy as a partner, and meiosis works.
4. Checking isolation: a bread wheat gamete ($21$) and an emmer gamete ($14$) give $21 + 14 = 35$ chromosomes. Such offspring are mostly infertile.
5. Answer: the hybrid had $21$ chromosomes, bread wheat has $42$. It is reproductively isolated from emmer, so it is a new species, formed sympatrically through polyploidy.

### Example 3: a banana without seeds

A banana from the shop has $33$ chromosomes in its body cells and is triploid (it has $3$ sets). How many chromosomes are there in one set? How many does a wild diploid banana have? Why does the cultivated banana have no seeds?

**Podatki:** $2n = 33$, $k = 3$ sets, the wild banana is diploid ($k = 2$)
**Iščemo:** $x$, the number of chromosomes of the wild banana, the reason for the absence of seeds

:::formula
$2n = k \cdot x$, so $x = \dfrac{2n}{k}$
:::

**Rešitev:**

1. One set: $x = \dfrac{33}{3} = 11$ chromosomes.
2. The wild banana has two sets: $2 \cdot 11 = 22$ chromosomes.
3. Meiosis would have to split $33$ chromosomes into two equal halves: $\dfrac{33}{2} = 16.5$. This is not a whole number. Of three identical chromosomes, two go into one cell and one into the other, so the gametes have the wrong number of chromosomes.
4. Answer: a set has $11$ chromosomes, the wild banana $22$. The cultivated banana makes almost no working gametes, so it has no seeds; it is propagated by shoots.

### Example 4: your turn

The garden strawberry is octoploid: it has $8$ sets and $56$ chromosomes. How many chromosomes are there in one set and how many in its gamete?

**Podatki:** $2n = 56$, $k = 8$
**Iščemo:** $x$ and $n$

:::formula
$x = \dfrac{2n}{k}$, $n = \dfrac{2n}{2}$
:::

**Rešitev:**

1. You get a set by dividing all the chromosomes into $8$ equal parts.
2. A gamete gets half of all the chromosomes.
3. Calculate it yourself, then check:

:::premisli
What is $x$ and what is $n$? Can a strawberry be fertile?
---
$x = \dfrac{56}{8} = 7$, $n = \dfrac{56}{2} = 28$. The number of sets is even and every chromosome has a partner, so meiosis works and the strawberry has seeds (the little dots on its surface).
:::

## Pogoste napake

- **“A different appearance means a different species.”** Broccoli and cauliflower look different, while the two warblers look almost the same. Appearance does not decide. What decides is whether individuals in nature produce fertile offspring.
- **“If they mate and have young, they are the same species.”** The mule proves that this is not so. The offspring must be **fertile**, otherwise the genes are not passed on.
- **Adding the whole $2n$ for a hybrid.** Each parent gives a gamete with $n$ chromosomes, not all of its $2n$. Emmer and the grass give a hybrid with $21$ chromosomes, not with $42$.
- **“An adaptation arises because the organism needs it.”** An organism does not choose its characteristics. Mutations are random; selection only keeps those that help it to survive and reproduce.
- **“Extinction is always the work of humans.”** Most species became extinct before there were humans; today humans are speeding extinction up.

## Povzetek

- Biological species: populations whose individuals mate in nature and have fertile offspring; they are reproductively isolated from other species.
- Barriers before fertilisation: geographical, temporal, behavioural, mechanical. After fertilisation: infertile or weak hybrids (mule, $63$ chromosomes).
- Speciation is the formation of a new species. Allopatric: a geographical barrier stops gene flow. Sympatric: in the same area, in plants often through polyploidy (bread wheat, $42$ chromosomes).
- A hybrid gets $n = \dfrac{2n}{2}$ chromosomes from each parent; an odd number of sets (banana) means infertility.
- Adaptive radiation: several species from one ancestor in a new environment (Darwin's finches).
- An adaptation is a characteristic that increases survival and reproduction; it arises through random mutations and natural selection.
- Extinction: the last individual dies. Most species are extinct; there have been several mass extinctions; today humans are speeding it up.

## Drugače: Korak za korakom s številkami

You solve every calculation about hybrids and polyploids in the same four steps.

1. Write down $2n$ for each parent.
2. Halve it: the gamete has $n = \dfrac{2n}{2}$.
3. Add the gametes of the two parents: this is $2n$ of the hybrid.
4. Check the pairs. If the chromosomes do not have partners, because they come from different species or because the number of sets is odd, meiosis does not work and the hybrid is infertile.

| Hybrid | Gametes | $2n$ | Fertility |
|---|---|---|---|
| horse × donkey | $32 + 31$ | $63$ | no |
| emmer × grass | $14 + 7$ | $21$ | no |
| wheat × wheat | $21 + 21$ | $42$ | yes |

The last row is bread wheat: after doubling, every chromosome has a partner, so it is fertile, but with either parent species it mostly has no fertile offspring.

## Drugače: Kot zgodba

Once upon a time, a single population of squirrels lived across a plateau. A river began to carve a deep canyon and the squirrels could not cross it. Two groups formed.

On one side the squirrels with darker fur survived better, on the other side different mutations were kept. Nobody planned anything; in each generation, those that were doing better simply left more offspring.

Thousands of generations passed and the two gene pools drifted apart. If, on meeting, the squirrels no longer mated or had infertile young, two species would have formed from one. A story like this really is happening at the Grand Canyon in America: the two squirrels there are still subspecies today, on the way to becoming two new species.

## Preveri se

? Which statement about a biological species is true?
- Individuals are the same species if they look similar enough.
~ Appearance does not decide: broccoli and cauliflower are one species, while the chiffchaff and the willow warbler are two, although they are almost identical.
+ Individuals are the same species if they mate in nature and have fertile offspring.
- Individuals are the same species if they can mate and have young.
~ A horse and a donkey have a mule, which is infertile. The offspring must be fertile.
> The biological definition requires fertile offspring in nature: only then are genes passed on and mixed in a common gene pool.

? A horse has $64$ chromosomes, a Grevy's zebra $46$. How many chromosomes does their hybrid (zebroid) have?
- $110$
~ This is $64 + 46$: you added the whole $2n$. Each parent gives only a gamete with half its chromosomes.
- $18$
~ This is the difference $64 - 46$. The hybrid gets chromosomes from both parents, so we add the gametes.
+ $55$
- $64$
~ The hybrid does not get all the chromosomes of one parent, but half from each.
> Gametes: $\dfrac{64}{2} = 32$ and $\dfrac{46}{2} = 23$, the hybrid has $32 + 23 = 55$ chromosomes. The odd number and the different chromosomes make it infertile.

? A student solves a problem: “1. Emmer has $28$ chromosomes, the grass $14$. 2. The hybrid has $28 + 14 = 42$ chromosomes. 3. Because the number is even, it is a fertile new species.” Where is the first mistake?
- In step 1: the data are wrong.
~ The data are correct: emmer has $28$ and the wild grass $14$ chromosomes.
+ In step 2: the student should have added the gametes, $14 + 7 = 21$.
- In step 3: an even number never means fertility.
~ An even number alone really does not guarantee fertility, but “never” is not true: bread wheat with $42$ chromosomes is fertile. The first mistake is already in step 2.
> The hybrid gets a gamete with $n$ chromosomes from each parent. It has $21$ of them and is infertile; it has $42$ only after the doubling that makes bread wheat.

? What distinguishes allopatric speciation from sympatric speciation?
- In allopatric speciation a new species forms in one step, in sympatric speciation gradually.
~ More often it is exactly the other way round: polyploidy (sympatric) can work in one step, while allopatric speciation takes many generations.
+ In allopatric speciation the populations are separated by a geographical barrier, in sympatric speciation the new species forms in the same area.
- Allopatric speciation applies to plants, sympatric to animals.
~ Both paths are known in plants and in animals; it is just that polyploidy is especially common in plants.
> Allopatric speciation: a barrier stops gene flow and the gene pools drift apart. Sympatric: without a barrier, e.g. through polyploidy, which immediately isolates the hybrid from its parents.

? Birds eat hot chillies without any trouble, while mammals avoid them. Which explanation is biologically correct?
- The plants began to make capsaicin because they wanted to drive mammals away.
~ Plants have no intentions. Mutations are random, and selection keeps what works.
- Birds got used to the burning because they have been eating chillies for a long time.
~ What an individual has got used to is not inherited. The birds' insensitivity is an inherited characteristic.
+ Plants with capsaicin left more offspring because their seeds were spread by birds and not ground up by mammals.
> Capsaicin is an adaptation: a characteristic that increased reproduction. Birds swallow the seeds whole and spread them, so plants with capsaicin became widespread.

:::simboli
n | number of chromosomes in a gamete (half of a body cell) | | – | a body cell has $2n$
x | number of chromosomes in one set | x = \dfrac{2n}{k} | – | $11$ in the banana
k | number of sets of chromosomes | k = \dfrac{2n}{x} | – | $3$ in the banana, $8$ in the strawberry
n_{\mathrm{mule}} | half the number of chromosomes of the mule | n_{\mathrm{mule}} = \dfrac{n_{\mathrm{horse}} + n_{\mathrm{donkey}}}{2} | – | the mule has $2n = 63$
n_{\mathrm{horse}} | chromosomes in a horse gamete | | – | the horse has $2n = 64$
n_{\mathrm{donkey}} | chromosomes in a donkey gamete | | – | the donkey has $2n = 62$
n_{\mathrm{hybrid}} | half the number of chromosomes of the hybrid | n_{\mathrm{hybrid}} = \dfrac{n_{\mathrm{emmer}} + n_{\mathrm{grass}}}{2} | – | the hybrid has $2n = 21$
n_{\mathrm{emmer}} | chromosomes in an emmer gamete | | – | $14$
n_{\mathrm{grass}} | chromosomes in a wild grass gamete | | – | $7$
n_{\mathrm{wheat}} | half the number of chromosomes of bread wheat | n_{\mathrm{wheat}} = 2 \cdot n_{\mathrm{hybrid}} | – | the wheat has $2n = 42$
:::

<<RACUN
vrednost: 64/2 + 62/2 | 63
vrednost: 28/2 + 14/2 | 21
vrednost: 2*21 | 42
vrednost: 21 + 14 | 35
vrednost: 33/3 | 11
vrednost: 2*11 | 22
vrednost: 33/2 | 16.5
vrednost: 56/8 | 7
vrednost: 56/2 | 28
vrednost: 64/2 + 46/2 | 55
>>
