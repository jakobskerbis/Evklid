---
izvirnik: 6cb21cac2afa
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In recent years, a few thousand more people have died in Slovenia each year than have been born. And yet there are more of us today than ten years ago. How is that possible?

At first it seems that there must be a mistake in the statistics. There is not. It is much like Tina's bank account: with a job alongside school she earns €$150$ a month and spends €$180$. Even so, she has more money every month, because her grandma transfers €$50$ to her each month. The balance changes by $150 - 180 + 50 = 20$ euros. The balance is affected not only by earnings and spending but also by transfers from elsewhere and transfers to elsewhere.

It is the same with populations. The number of individuals is affected by four flows, not just births and deaths. If you can read them, you understand the growth of cities, bark beetle outbreaks, the decline of fish stocks and also why the state worries about pensions.

## Razlaga

**Four flows.** Imagine a population (individuals of one species in the same place) as a box that individuals enter and leave:

:::risba skica
opis: A rectangle in the middle represents a population of N individuals. Two arrows point into it from the left: plus birth rate (R) and plus immigration (P). Two arrows point out of it to the right: minus death rate (S) and minus emigration (O).
območje: 0; 0 .. 10; 6
enota: 30
pravokotnik: 3,5; 1,5 .. 6,5; 4,5 | modra
napis: 5; 3 | population N | sredina | debelo
puščica: 0,3; 4,2 -> 3,5; 3,7 | + birth rate R | nad | zelena
puščica: 0,3; 1,8 -> 3,5; 2,3 | + immigration P | pod | zelena
puščica: 6,5; 3,7 -> 9,7; 4,2 | − death rate S | nad | rdeča
puščica: 6,5; 2,3 -> 9,7; 1,8 | − emigration O | pod | rdeča
:::

The **birth rate** tells us how many new individuals are born (hatch, germinate) in the population in a given time. The **death rate** tells us how many die in that time. **Immigration** is the arrival of individuals from other populations, **emigration** their departure. Birth rate and immigration increase the population; death rate and emigration decrease it.

The difference between births and deaths is called the **natural increase**. In Slovenia it is negative, but more people immigrate than emigrate, so the total number grows. This is the solution to the puzzle in the introduction.

**Number or proportion?** In two forests roe deer were counted for one year:

| Population | Individuals | Births | Births per individual |
|---|---|---|---|
| forest A | $2000$ | $300$ | $0.15$ |
| forest B | $400$ | $100$ | $0.25$ |

More fawns are born in forest A, but the birth rate is higher in forest B. That is why we usually give birth and death rates as a proportion: per individual or per $1000$ individuals per year.

**Density.** From the lesson on the ecosystem you know that density tells us how many individuals there are per unit of space. If a shop aquarium with $120\,\mathrm{L}$ of water contains $60$ guppies, the density is $0.5$ guppies per litre. Density changes with all four flows. At high density there is more competition for food and space, and more disease, so the birth rate falls and the death rate rises.

**Age structure.** We can divide a population into three age groups: young (not yet reproducing), mature (reproducing) and old (no longer reproducing). If we draw the groups as horizontal bars, with the young at the bottom and the old at the top, we get an **age pyramid**. Examples of proportions:

| Pyramid | Young | Mature | Old |
|---|---|---|---|
| growing | $45\,\%$ | $40\,\%$ | $15\,\%$ |
| stable | $30\,\%$ | $45\,\%$ | $25\,\%$ |
| declining | $15\,\%$ | $45\,\%$ | $40\,\%$ |

A growing pyramid has a wide base, a stable one is bell-shaped, and a declining one has a narrow base. Today's young are tomorrow's parents: a wide base predicts growth, a narrow one decline.

:::premisli
When a new pond is opened, $200$ young carp are released into it, all of the same age. What does the age pyramid look like, and how will the number of fish change in the first few years?
---
The pyramid is just a single bottom bar: all the fish are young. In the first few years no fish are born and only a few die, so the number falls slightly. When the young fish mature, the birth rate jumps and the population starts to grow rapidly.
:::

**Population growth.** The graph shows how the number changes over the years:

:::risba graf
opis: Two population growth curves, both starting at 10 individuals. The dashed J-curve without limits grows faster and faster and exceeds 480 individuals at 7 years. The solid S-curve with limited resources at first grows almost the same as J, then rapidly, then slows down and approaches the carrying capacity K = 500 individuals, which is a horizontal dashed line.
x: 0 .. 15 | 5 | time (years)
y: 0 .. 600 | 100 | number of individuals N
črta: 0; 500 -> 15; 500 | siva črtkano
napis: 1; 500 | K = 500 | nad | siva
f: 10*2^(0.8*x) | rdeča črtkano | 0 .. 7,3
f: 500/(1+49*2^(-0.8*x)) | modra debelo | 0 .. 15
napis: 5,3; 300 | J | levo | rdeča
napis: 10; 420 | S | desno | modra
podnapis: J-curve (no limits) and S-curve (limited resources)
:::

If food and space do not run out, the population increases every year by the **same proportion**, not by the same number. This gives a J-shaped curve: **exponential growth**. This is how bacteria grow in a fresh nutrient solution, or rabbits brought to an island without predators.

In nature, resources sooner or later become limited. As density increases, competition intensifies, growth slows down and the curve bends into an S shape: **logistic growth**. The largest number of individuals that the environment can support permanently is the **carrying capacity** $K$ (of the environment).

Try this in the simulation “Population growth” below. First check that limited resources are switched on and that the growth rate per individual is $r = 0.4$ (we explain the symbol $r$ precisely at the end of the explanation). Then move the carrying capacity from $500$ to $1000$ and watch: the curve has the same shape, but it levels off higher.

**Fluctuation.** At the carrying capacity, reproduction does not stop. Births and deaths merely balance out, and the number fluctuates up and down. A cold winter, a dry summer or a fire affects a population regardless of its density. Diseases, competition and predators, however, act more strongly the denser the population is.

Predator and prey often fluctuate together: in Canada the numbers of hares and lynxes rise and fall in cycles of about $10$ years, with the lynx lagging behind the hare.

:::premisli
Why does the number of lynxes peak only a year or two after the hare peak, and not at the same time?
---
Lynxes need time to reproduce when food is plentiful and for their young to grow up. By the time there are most lynxes, they have already greatly reduced the hares, so the number of lynxes soon starts to fall too.
:::

**Symbols at the end.** We write the change in the number of individuals over some time using births $R$, deaths $S$, immigrants $P$ and emigrants $O$:

$$\Delta N = R - S + P - O$$

The birth rate per individual is $b = \dfrac{R}{N}$, the death rate per individual $m = \dfrac{S}{N}$. Their difference is the growth rate per individual $r$:

$$r = b - m$$

For exponential growth without migration, after $t$ years we have:

$$N_t = N_0 \cdot (1 + r)^{t}$$

This formula is the same as for compound interest in a bank: every year interest is also calculated on last year's interest.

## Rešeni primeri

### Example 1 (easier): guppies in a shop

On Monday the display aquarium in a pet shop contains $60$ guppies. By the following Monday $18$ are born, $6$ die, customers buy $25$, and the supplier brings $10$ new ones. How many guppies are in the aquarium after a week? What is the natural increase?

**Podatki:** $N_0 = 60$, $R = 18$, $S = 6$, $O = 25$ (sold), $P = 10$ (delivery)
**Iščemo:** the number of guppies after one week and the natural increase

:::formula
$\Delta N = R - S + P - O$; the natural increase is $R - S$
:::

**Rešitev:**

1. The guppies that are sold leave the population, so they count as emigration; the delivery is immigration.
2. $\Delta N = 18 - 6 + 10 - 25 = -3$.
3. After a week: $N = 60 - 3 = 57$.
4. Natural increase: $18 - 6 = 12$, so it is positive.
5. Answer: there are $57$ guppies in the aquarium. The natural increase is $+12$, but the population still declines, because more leave than arrive.

### Example 2: rabbits on an island

On an island without predators there are $400$ rabbits. In one year $240$ are born and $80$ die. The rabbits cannot leave the island and none arrive. Calculate the birth rate, death rate and growth rate per individual. How many rabbits will there be in $3$ years if $r$ stays the same?

**Podatki:** $N_0 = 400$, $R = 240$, $S = 80$, $P = O = 0$, $t = 3$ years
**Iščemo:** $b$, $m$, $r$ and $N_3$

:::formula
$b = \dfrac{R}{N}$, $m = \dfrac{S}{N}$, $r = b - m$, then $N_t = N_0 \cdot (1 + r)^{t}$
:::

**Rešitev:**

1. Birth rate: $b = \dfrac{240}{400} = 0.6$ per individual per year.
2. Death rate: $m = \dfrac{80}{400} = 0.2$ per individual per year.
3. Growth rate: $r = 0.6 - 0.2 = 0.4$; the population increases by $40\,\%$ a year.
4. After one year $400 \cdot 1.4 = 560$, after two $560 \cdot 1.4 = 784$.
5. After three: $N_3 = 400 \cdot 1.4^{3} = 1097.6$, which we round to $1098$.
6. Answer: the birth rate is $0.6$, the death rate $0.2$ and the growth rate $0.4$ per individual per year; in $3$ years there will be about $1098$ rabbits on the island, almost three times as many as now.

### Example 3 (harder): how many guppies to sell?

Another shop wants to keep a constant $80$ guppies in its aquarium. The aquarium is big enough for at most $100$ fish. Every week $16$ are born, $4$ die, and the supplier brings $10$. How many guppies must the shop sell per week? How many will there be in $4$ weeks if it sells only $15$ a week, and what will happen?

**Podatki:** $N_0 = 80$, $R = 16$, $S = 4$, $P = 10$ per week; $K = 100$; in the second part $O = 15$ per week, $t = 4$ weeks
**Iščemo:** the emigration $O$ needed for a constant number; the number after $4$ weeks

:::formula
The population is constant if $\Delta N = 0$, that is $O = R - S + P$
:::

**Rešitev:**

1. For a constant number we must have $\Delta N = 0$.
2. $O = 16 - 4 + 10 = 22$: the shop must sell $22$ guppies a week.
3. If it sells only $15$: $\Delta N = 16 - 4 + 10 - 15 = 7$ per week.
4. Your turn: calculate the number after $4$ weeks (if all the numbers stay the same) and compare it with $K$.

:::premisli
How many guppies would there be in $4$ weeks, and what will really happen?
---
$80 + 4 \cdot 7 = 108$, which is more than the carrying capacity of $100$. The number will not grow like this: when the density is too high, oxygen and space run out, and the fish are stressed and ill. The death rate rises, the birth rate falls, and the number settles at or below $100$, while the shop loses money on the dead fish.
:::

## Pogoste napake

- **“If more are born than die, the population grows.”** You are forgetting migration. In Example 1 the natural increase is $+12$, but the population falls by $3$. Always add up all four flows.
- **“The birth rate is higher where more individuals are born.”** The number of births also depends on the size of the population. Compare the proportion per individual: forest B has a birth rate of $0.25$, forest A only $0.15$, even though more fawns are born in A.
- **“Exponential growth means that the same number of individuals is added every year.”** That is linear growth. In exponential growth it is the *proportion* that is the same, so the increase gets larger from year to year, like interest on interest.
- **“At the carrying capacity reproduction stops.”** Individuals are still born and still die, only in equal numbers. The number fluctuates around $K$.
- **“A wide base of the pyramid means an old population.”** The youngest are at the bottom. A wide base means many young individuals and future growth.

## Povzetek

- The number of individuals is affected by birth rate and immigration (which increase it) and by death rate and emigration (which decrease it): $\Delta N = R - S + P - O$.
- The natural increase is $R - S$; a population can grow even when it is negative, if there is enough immigration.
- We compare birth and death rates per individual: $b = \dfrac{R}{N}$, $m = \dfrac{S}{N}$, $r = b - m$.
- Density is the number of individuals per unit of space; at high density competition and disease reduce growth.
- Age pyramid: wide base (growth), bell (stable), narrow base (decline).
- Without limits, exponential growth (J-curve, $N_t = N_0 (1 + r)^{t}$); with limited resources, logistic growth (S-curve) up to the carrying capacity $K$, around which the number fluctuates.

## Drugače: Z analogijo

A population is like a bath full of water. The water level is the number of individuals. The tap above the bath is the birth rate, the plughole is the death rate. At the side there are two more pipes: one brings in water from the neighbouring bath (immigration), the other takes it away (emigration). The level rises if more water flows in overall than flows out, no matter through which pipe.

The S-curve is a bath with an overflow opening near the rim. When the water is low, the level rises quickly. The closer it is to the rim, the more water drains through the overflow, and the level stops just beside it. The rim of the bath is the carrying capacity $K$. The analogy has its limit: water does not “reproduce” by itself, so the tap does not run faster when there is more water. In living populations this is exactly the reason for exponential growth.

## Drugače: Iz vsakdanjega življenja

**Pensions.** Slovenia's age pyramid has a narrower base than middle: few children are born, but the generations born after the Second World War and in the 1970s are large. When these generations retire, there are relatively fewer and fewer employed people paying contributions, and more pensioners. That is why the state is discussing a higher retirement age and encouraging the immigration of workers.

**Bark beetle.** After ice storms and gales, many fallen spruces lie in Slovenian forests. For the bark beetle this means almost unlimited food, so for a few years its population grows almost exponentially. When the fallen trees are taken away or used up by the beetles, the growth stops and the number falls.

**Mice and beech mast.** In years when beeches produce a heavy crop of nuts, forest mice have plenty of food, and the following year there are exceptionally many of them. Ticks, which feed on mice, multiply along with them.

## Preveri se

? A pet shop sells $25$ guppies from its display aquarium. Which process is this for the guppy population in this aquarium?
- death rate
~ The fish that are sold do not die; they only leave this population.
- immigration
~ It is immigration for the customer's aquarium at home. From the point of view of the shop aquarium, the fish leave.
+ emigration
- negative birth rate
~ The birth rate counts only newborn individuals and cannot be negative.
> Individuals that leave a population without dying count as emigration.

? Which sequence describes the growth of a population with limited resources (S-curve)?
- fast growth, slow growth, slowing down, fluctuation around $K$
~ At the start there are few individuals, so there are also few new ones: growth is slow at first.
+ slow growth, fast growth, slowing down, fluctuation around $K$
- slow growth, fast growth, fluctuation around $K$, fast growth again
~ At the carrying capacity there is no room for new fast growth; competition holds it back.
- slow growth, fast growth, slowing down, the population dies out
~ At $K$ births and deaths balance out; the population does not die out.
> At first there are few individuals, then growth speeds up, and as the density rises competition slows it down until the number fluctuates around $K$.

? What will happen in the coming decades to a population whose age pyramid has a narrow base and a wide middle, if there is no immigration?
- It will grow rapidly.
~ Rapid growth is predicted by a wide base, that is, by many young individuals.
- It will stay the same.
~ In a stable population there are enough young to replace their parents; here there are too few.
+ It will decline.
> There are few young, so in later years there will be fewer parents and fewer births, while the mature generations will grow old.

? There are $1200$ roe deer in a forest. In a year $90$ are born, $110$ die, $40$ immigrate and $25$ emigrate. How many roe deer are in the forest at the end of the year?
- $1180$
~ You considered only births and deaths. Add the immigrants as well and subtract the emigrants.
+ $1195$
- $1165$
~ You swapped immigration and emigration: add those that arrive and subtract those that leave.
- $1465$
~ You added all four flows. Death rate and emigration decrease the population.
> $\Delta N = 90 - 110 + 40 - 25 = -5$, so $1200 - 5 = 1195$ roe deer.

? A population has $200$ individuals and a growth rate of $r = 0.1$ per year, with no migration. How many individuals does it have after $2$ years?
- $220$
~ This is the number after one year. Repeat the calculation for the second year.
- $240$
~ You added $20$ twice, as if the growth were linear. In the second year it grows from $220$, not from $200$.
+ $242$
> $N_2 = 200 \cdot 1.1^{2} = 242$: first year $+20$, second year $+22$.

:::simboli
\Delta N | change in the number of individuals | \Delta N = R - S + P - O | –
R | number of births | | –
S | number of deaths | | –
P | number of immigrants | | –
O | number of emigrants | | –
N | number of individuals in the population | | –
b | birth rate per individual | b = \frac{R}{N} | – | per year
m | death rate per individual | m = \frac{S}{N} | – | per year
r | growth rate per individual | r = b - m | – | per year
N_0 | initial number of individuals | | –
N_t | number of individuals after $t$ years | N_t = N_0 \cdot (1 + r)^{t} | –
N_3 | number of rabbits after three years | | –
t | time | | years
K | carrying capacity | | – | the largest number of individuals the environment can support permanently
:::

<<RACUN
vrednost: 150-180+50 | 20
vrednost: 60/120 | 0.5
vrednost: 300/2000 | 0.15
vrednost: 100/400 | 0.25
vrednost: 18-6+10-25 | -3
vrednost: 60-3 | 57
vrednost: 18-6 | 12
vrednost: 240/400 | 0.6
vrednost: 80/400 | 0.2
vrednost: 0.6-0.2 | 0.4
vrednost: 400*1.4^2 | 784
vrednost: 400*1.4^3 | 1097.6
vrednost: 16-4+10 | 22
vrednost: 80+4*(16-4+10-15) | 108
vrednost: 1200+90-110+40-25 | 1195
vrednost: 200*1.1^2 | 242
>>
