---
izvirnik: d046d884a779
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Before dawn, ornithologists set up microphones in five places near the same village: from a mown meadow to an old beech forest. On the recordings of the dawn chorus they count how many different species are singing.

You would expect the richest “concert” to be in the oldest, most developed forest. But that is not necessarily so: often most species sing in scrub, where shrubs, young trees and clearings are mixed. Even stranger: a recording with ten species can be less diverse than a recording with five.

How does a meadow turn into a forest by itself, and how do we measure diversity? With this knowledge conservationists decide which meadow to mow and which species are irreplaceable.

## Razlaga

**1. First let us solve the case.** The five recordings are like five photographs of the same place in different years: mowing stopped at a different time in each place. The data are rounded, for illustration:

| Years without mowing | What grows | Bird species |
|---|---|---|
| 0 | grasses and herbs | 5 |
| 10 | tall herbs, first shrubs | 12 |
| 30 | scrub, birches, pines | 20 |
| 80 | young mixed forest | 18 |
| 200 | old beech forest | 15 |

:::risba stolpci
opis: Bar chart of the number of bird species in five places: 0 years without mowing 5 species, 10 years 12 species, 30 years 20 species, 80 years 18 species, 200 years 15 species. The most species are at 30 years, in scrub.
os: bird species
korak: 5
stolpec: 0 years | 5
stolpec: 10 years | 12
stolpec: 30 years | 20
stolpec: 80 years | 18
stolpec: 200 years | 15
:::

The plants replace one another in a fixed order: grasses, shrubs, light-loving trees and finally beech. Each group changes the conditions (shade, soil, moisture) so that they suit the next one.

The number of bird species first rises quickly, because shrubs and trees add new storeys. Later it falls slightly, because the dense shade of the beeches suppresses the undergrowth and with it the birds of shrubs and clearings.

:::premisli
Five species sing in the meadow, 20 in the scrub. Why does the new “storey” of shrubs bring not just more birds of the same species as in the meadow, but more different species? Think of niches.
---
Shrubs add a new layer between the ground and the tree crowns: nesting sites, shelter from predators, berries and insects. A new layer means new niches, so more species can live together without driving each other out.
:::

**2. Generalisation: succession.** The gradual, directional change of a community in the same place is called **succession** (ecological succession). The species that are the first to colonise an empty or abandoned area are **pioneer species**. They grow fast, have many tiny seeds and tolerate strong sunlight.

- **Primary succession** begins on ground without soil and without life: bare rock after a glacier has retreated, solidified lava, a new quarry. The first are lichens and mosses, which slowly create soil.
- **Secondary succession** begins where the soil has remained but the community has been destroyed or changed: an abandoned meadow or field, a burnt area, a felled area. It is much faster, because the soil already contains seeds, roots and decomposers.

During succession the biomass grows and the soil becomes deeper. In the end a **climax community** forms: a relatively permanent community that suits the climate and soil of the place and, without disturbance, no longer changes significantly. The producers still fix a lot of energy, but almost all of it is used up by the respiration of the community. In most of Slovenia the climax is beech or mixed forest.

The climax is not necessarily the richest in species, as the table shows. It is, however, the most stable.

**3. Second case: ten species or five?** On two forest recordings 100 calls each (songs and calls) were counted.

- Forest A: 10 species; chaffinch 91 calls, each of the other 9 species 1 call.
- Forest B: 5 species, 20 calls each.

In forest A the chaffinch sings almost all the time, in forest B five species take turns. So diversity is not only the number of species (**species richness**), but also how evenly the species are represented (**evenness**).

Both are combined in **Simpson's diversity index** $D$. First, for each species we calculate its proportion:

$$p_i = \frac{n_i}{N}$$

Here $n_i$ is the number of calls of species $i$, and $N$ is the number of all calls. Then:

$$D = 1 - \left(p_1^2 + p_2^2 + \ldots + p_S^2\right)$$

$S$ is the number of species. $D$ tells us how likely it is that two randomly chosen calls belong to different species. It lies between 0 (a single species) and almost 1 (many equally common species).

Forest A: the proportions are $0.91$ and nine times $0.01$. Squares: $0.91^2 = 0.8281$, and nine times $0.01^2$ gives $0.0009$; the sum is $0.829$. So $D_A = 1 - 0.829 = 0.171$. Forest B: $D_B = 1 - 5 \cdot 0.2^2 = 0.8$. Despite having fewer species, forest B is much more diverse.

:::premisli
A sixth species moves into forest B and all six are equally common. Will $D$ be larger or smaller than $0.8$? Predict, then check.
---
Larger. Each species now has a proportion of $\frac{1}{6}$, so $D = 1 - 6 \cdot \left(\frac{1}{6}\right)^2 = \frac{5}{6} \approx 0.83$. More equally common species means a greater probability that two random calls come from different species.
:::

**4. Three levels of biodiversity.** **Biodiversity** (biological diversity) is the variety of life. We describe it at three levels:

- **Genetic diversity** is the variety of genes (alleles) within a species. Beeches are not genetically identical; some tolerate drought better, so in a dry summer or when a new disease appears part of the population survives. Small, isolated populations lose genetic diversity.
- **Species diversity** is the number of species and their evenness in an area. This is what we measured above.
- **Ecosystem diversity** is the variety of ecosystems in a landscape. A mosaic of meadows, hedgerows, forests and wetlands hosts more species than one large field, because each ecosystem has its own species.

In the simulations below, “Stages of succession” and “Levels of biodiversity”, sort the examples. Notice: differences between individuals of the same species (varieties, breeds) always belong to the genetic level.

**5. Keystone species.** Some species have a much greater effect on an ecosystem than you would expect from their numbers. These are **keystone species**. The black woodpecker is rare in a forest, but every year it excavates new holes in tree trunks. The old holes are used by the stock dove, Tengmalm's owl, bats and dormice, which cannot excavate them themselves. Without the woodpecker they are left without nesting sites, and several species disappear from the forest at once. Similarly, with its dams the beaver creates wetlands for frogs, fish and birds.

## Rešeni primeri

### Example 1 (easier): proportions in the scrub

On a short recording from the scrub (30 years without mowing) 40 calls were counted: blackcap 20, common whitethroat 10, yellowhammer 6, red-backed shrike 4. How many species are on the recording, and what proportion of the calls belongs to each species?

**Podatki:** $N = 40$ calls; blackcap $n_1 = 20$, common whitethroat $n_2 = 10$, yellowhammer $n_3 = 6$, red-backed shrike $n_4 = 4$
**Iščemo:** the number of species $S$ and the proportions $p_1$ to $p_4$

:::formula
$p_i = \dfrac{n_i}{N}$
:::

**Rešitev:**

1. There are as many species as there are different names: $S = 4$. This is the species richness.
2. $p_1 = \dfrac{20}{40} = 0.5$, because half the calls belong to the blackcap.
3. $p_2 = \dfrac{10}{40} = 0.25$; $p_3 = \dfrac{6}{40} = 0.15$; $p_4 = \dfrac{4}{40} = 0.1$.
4. We check: $0.5 + 0.25 + 0.15 + 0.1 = 1$, because we have included all the calls.
5. Answer: there are 4 species on the recording. Half the calls belong to the blackcap, a quarter to the common whitethroat, $15\,\%$ to the yellowhammer and $10\,\%$ to the red-backed shrike.

### Example 2: meadow or scrub?

In a mown meadow 30 calls were counted: skylark 24, quail 3, whinchat 3. Calculate Simpson's index for the meadow and for the scrub from Example 1. Which stage of succession is more diverse?

**Podatki:** meadow: $N = 30$, calls $24$, $3$, $3$. Scrub: proportions $0.5$, $0.25$, $0.15$, $0.1$ (from Example 1)
**Iščemo:** the index for the meadow $D_\mathrm{t}$ and for the scrub $D_\mathrm{g}$

:::formula
$p_i = \dfrac{n_i}{N}$, then $D = 1 - \left(p_1^2 + p_2^2 + \ldots + p_S^2\right)$
:::

**Rešitev:**

1. Proportions in the meadow: $\dfrac{24}{30} = 0.8$ and twice $\dfrac{3}{30} = 0.1$.
2. The sum of the squares is $0.64 + 0.01 + 0.01 = 0.66$, so $D_\mathrm{t} = 1 - 0.66 = 0.34$.
3. Scrub: the sum of the squares is $0.25 + 0.0625 + 0.0225 + 0.01 = 0.345$, so $D_\mathrm{g} = 1 - 0.345 = 0.655$.
4. Why the difference? The scrub has more species and more even proportions, while in the meadow the skylark dominates.
5. Answer: $D_\mathrm{t} = 0.34$ and $D_\mathrm{g} \approx 0.66$. The scrub, an intermediate stage of succession, is almost twice as diverse.

### Example 3 (harder): when the black woodpecker falls silent

In an old forest 40 calls were counted: chaffinch 16, robin 8, stock dove 8, black woodpecker 4, Tengmalm's owl 4. The stock dove and Tengmalm's owl nest almost only in old black woodpecker holes. After the old trees are felled the woodpecker disappears, and in time so do both hole-nesters. There are as many chaffinches and robins as before. What is Simpson's index before and after the felling?

**Podatki:** before the felling $N = 40$, calls $16$, $8$, $8$, $4$, $4$. After the felling the chaffinch ($16$) and the robin ($8$) remain
**Iščemo:** $D_\mathrm{before}$ and $D_\mathrm{after}$

:::formula
$p_i = \dfrac{n_i}{N}$ and $D = 1 - \left(p_1^2 + p_2^2 + \ldots + p_S^2\right)$, for each recording separately
:::

**Rešitev:**

1. Proportions before the felling: $0.4$, $0.2$, $0.2$, $0.1$, $0.1$.
2. $D_\mathrm{before} = 1 - (0.16 + 0.04 + 0.04 + 0.01 + 0.01) = 0.74$.
3. After the felling there are fewer calls in total: $N = 16 + 8 = 24$. The proportions are $\dfrac{16}{24} = \dfrac{2}{3}$ and $\dfrac{8}{24} = \dfrac{1}{3}$.
4. Calculate $D_\mathrm{after}$ yourself and compare it with $D_\mathrm{before}$.

:::premisli
What is $D_\mathrm{after}$, and what does the comparison tell us?
---
$D_\mathrm{after} = 1 - \left(\frac{4}{9} + \frac{1}{9}\right) = \frac{4}{9} \approx 0.44$. The diversity falls from $0.74$ to $0.44$. The woodpecker contributed only $10\,\%$ of the calls, but with it 3 of the 5 species disappear. That is why it is a keystone species.
:::

## Pogoste napake

- **“The climax has the most species.”** The climax is the most stable stage, not necessarily the richest; there are often most species in an intermediate stage. Correction: climax means a balance with climate and soil, not a peak in the number of species.
- **“More species means greater diversity.”** A forest with 10 species in which $91\,\%$ of the calls belong to the chaffinch is less diverse ($D = 0.171$) than a forest with 5 equally common species ($D = 0.8$). Correction: besides the number of species, take evenness into account.
- **“A keystone species is the most numerous one.”** The most common species is only the dominant one. A keystone species has a disproportionately large effect: the black woodpecker is rare, but several species depend on its holes. Correction: ask yourself what would happen to other species without it.
- **“Secondary succession begins on bare rock.”** On bare rock without soil, primary succession begins. Secondary succession begins on soil that has been preserved (an abandoned field, a burnt area) and is faster.
- **“The sum of the proportions already tells us the diversity.”** The proportions always add up to 1. For $D$, square them, add the squares and subtract the sum from 1.

## Povzetek

- Succession is the gradual, directional change of a community in the same place: pioneer species, intermediate stages, climax community.
- Primary succession begins without soil (bare rock, lava), secondary on soil that has been preserved (an abandoned meadow), and is faster.
- The climax is stable and suits the climate (in Slovenia mostly beech forest), but it is not necessarily the richest in species.
- Biodiversity has three levels: genetic (within a species), species (number of species and evenness) and ecosystem (variety of ecosystems).
- Simpson's index: $p_i = \dfrac{n_i}{N}$, $D = 1 - \left(p_1^2 + \ldots + p_S^2\right)$; between 0 and 1, larger means more diverse.
- A keystone species has a disproportionately large effect on an ecosystem (black woodpecker, beaver); with it several species disappear at once.

## Drugače: Z analogijo

Imagine an ecosystem as a musical ensemble that takes years to form.

- **Succession** is like an orchestra forming in an empty hall. First two drummers start to play, who need nothing (pioneers). Once there are stages and a sound system (soil, shade), wind and string instruments join in. In the end there is a permanent line-up (climax).
- **Species diversity** is the number of different instruments and how evenly they play. Ten instruments where only the drum plays almost all the time sound more monotonous than five that take turns.
- **Genetic diversity** is like a violin section with violins from different makers: if moisture puts some out of tune, the others still play.
- **Ecosystem diversity** is the different ensembles in one town: a symphony orchestra, a brass band, a choir and a jazz quartet.
- A **keystone species** is like the sound engineer: you hardly see them, but without them several instruments do not reach the audience.

The limit of the analogy: musicians are chosen by a conductor, species by nobody. The sequence arises by itself, because each stage changes the conditions for the next one.

## Drugače: Bolj natančno

- **Production and respiration.** In young stages the biomass of the community grows quickly. In the climax, gross primary production is almost equal to the respiration of all the organisms together (plants, animals, decomposers), so the biomass no longer grows.
- **Why the peak is in the middle.** In intermediate stages, species of open areas and of the forest live side by side; neither has yet taken over. The intermediate disturbance hypothesis says that moderate disturbance (occasional mowing, windthrow) maintains a mosaic of stages and the largest number of species. The exceptions are primeval forests with a lot of dead wood, which are very rich in fungi, beetles and hole-nesters.
- **The climax does not last for ever.** Fire, windthrow or an ice storm return succession to the beginning, so the landscape is a mosaic of stages.
- **Other measures.** Ecologists also use the Shannon index; both increase with the number of species and with evenness. Today programs automatically recognise species of birds, frogs and insects from sound recordings.

## Preveri se

? At the bottom of an abandoned quarry there is bare rock. The first to colonise it are lichens, which slowly create soil. What is this process called?
- secondary succession
~ Secondary succession begins on soil that has been preserved (an abandoned meadow, a burnt area). There is no soil on bare rock.
+ primary succession
- climax community
~ The climax is the final, stable stage of succession, not its beginning with lichens.
> Primary succession begins on ground without soil and without life. Lichens and mosses are the pioneers that prepare the soil for the next species.

? We stop mowing a meadow in the Slovenian hills. Which order of stages is correct?
- beech forest → birches and pines → shrubs → meadow
~ This is the sequence backwards. Succession begins with the meadow and ends with the climax.
- meadow → beech forest → birches and pines → shrubs
~ Beech needs shade and developed soil, which are prepared by the earlier stages, so it does not come straight after the meadow.
+ meadow → tall herbs and shrubs → birches and pines → beech forest
- meadow → shrubs → meadow → shrubs, without end
~ Without disturbance succession does not go in circles but runs in one direction, towards the climax. Only mowing or another intervention returns it to the beginning.
> Each stage changes the conditions for the next one. Light-loving birches and pines create shade in which beech germinates, the climax species of most of Slovenia.

? What happens in a forest if the black woodpecker, which is rare anyway, disappears from it?
- Almost nothing, because there are few woodpeckers and they do not affect the forest.
~ The number of individuals does not tell us the effect. A keystone species can be rare, yet other species depend on it.
+ Gradually the species that nest in its old holes also disappear, e.g. the stock dove and Tengmalm's owl.
- Diversity increases, because there is less competition in the forest.
~ Hole-nesters do not compete with the woodpecker but depend on its holes. When they disappear, there are fewer species and diversity falls.
> The black woodpecker is a keystone species: it excavates holes that other species cannot make themselves. With it several species disappear at once (Example 3).

? A recording has 10 calls: 6 by a chaffinch, 3 by a robin and 1 by a blackcap. What is Simpson's index $D$?
- $3$
~ That is the number of species (species richness), not the index. $D$ also takes the proportions into account and lies between 0 and 1.
- $0.46$
~ That is only the sum of the squares of the proportions. The index is 1 minus this sum.
+ $0.54$
- $1$
~ That is the sum of the proportions $0.6 + 0.3 + 0.1$, which is always 1. The proportions have to be squared first.
> The proportions are $0.6$, $0.3$, $0.1$. The sum of the squares is $0.36 + 0.09 + 0.01 = 0.46$, so $D = 1 - 0.46 = 0.54$.

? Forest A has 4 species with proportions $0.7$, $0.1$, $0.1$, $0.1$. Forest B has 3 equally common species. Which forest is more diverse according to Simpson's index?
- Forest A, because it has more species.
~ The number of species is not everything. In forest A one species dominates, so $D_A = 0.48$ is smaller.
+ Forest B, because $D_B \approx 0.67$ is larger than $D_A = 0.48$.
- Both equally, because the proportions in both forests add up to 1.
~ The sum of the proportions is always 1. The forests differ in the sum of the squares of the proportions.
> $D_A = 1 - (0.49 + 0.01 + 0.01 + 0.01) = 0.48$ and $D_B = 1 - 3 \cdot \left(\frac{1}{3}\right)^2 \approx 0.67$. The evenness in forest B outweighs having one species fewer.

<<RACUN
vrednost: 1-(0.91^2+9*0.01^2) | 0.171
vrednost: 1-5*0.2^2 | 0.8
vrednost: 1-6*(1/6)^2 | 0.83
vrednost: 20/40 | 0.5
vrednost: 10/40 | 0.25
vrednost: 6/40 | 0.15
vrednost: 4/40 | 0.1
vrednost: 24/30 | 0.8
vrednost: 1-(0.8^2+2*0.1^2) | 0.34
vrednost: 1-(0.5^2+0.25^2+0.15^2+0.1^2) | 0.655
vrednost: 1-(0.4^2+2*0.2^2+2*0.1^2) | 0.74
vrednost: 1-((16/24)^2+(8/24)^2) | 0.44
vrednost: 1-(0.6^2+0.3^2+0.1^2) | 0.54
vrednost: 1-(0.7^2+3*0.1^2) | 0.48
vrednost: 1-3*(1/3)^2 | 0.67
>>

:::simboli
p_i | proportion of species $i$ | p_i = \dfrac{n_i}{N} | – | between 0 and 1
p_1, p_2, p_S | proportions of the individual species | | – |
n_i | number of calls of species $i$ | | – |
N | number of all calls on the recording | | – |
D | Simpson's diversity index | D = 1 - \left(p_1^2 + p_2^2 + \ldots + p_S^2\right) | – | between 0 and 1; larger means more diverse
S | number of species (species richness) | | – |
:::
