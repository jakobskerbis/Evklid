---
izvirnik: f42cabf2a076
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Open a satellite map of chlorophyll in the oceans. The clear, turquoise sea around the tropical islands where we go on holiday is dark blue on it: almost a desert. The murky, greenish water of the North Sea and the coast of Peru, by contrast, glows with life. How is this possible if the tropics get the most sunshine?

The answer lies in two rules that govern every ecosystem: energy flows through it in one direction only, while matter has to cycle. Anyone who understands them can explain why fishing grounds are where they are, how many lynxes can live in a forest and why meat burdens the environment more than grain.

## Razlaga

**A tempting idea.** The Sun gives energy, plants capture it, animals eat it, and when they die decomposers return it to the soil. Energy would then cycle just like matter, and more sunshine would mean more life. This picture is wrong in two places. We will correct it step by step, from the smallest level to the largest.

**Levels as zoom on a map.** Ecology studies the relationships between organisms and their environment. As with a digital map, we can look at them at different zoom levels:

| Level | What it covers | Example |
|---|---|---|
| population | individuals of the same species in the same area at the same time | all the chamois in the Julian Alps |
| community | all the populations in the same area | chamois, dwarf pine, eagles, fungi, bacteria |
| ecosystem | the community and the abiotic conditions (light, water, soil, temperature) | the high mountains of the Julian Alps |
| biosphere | all the ecosystems on Earth | |

**Population.** We describe it by its **size** $N$ (number of individuals) and **density** (individuals per unit area). If there is enough food and space, a population grows **exponentially**: in every equal time interval it increases by the same fraction. Such growth does not last long. As there are more and more individuals, food, hiding places and space run out. The largest size that the environment can sustain permanently is called the **carrying capacity** $K$. Growth that approaches it is **logistic**:

$$\frac{\mathrm{d}N}{\mathrm{d}t} = rN\left(1 - \frac{N}{K}\right)$$

Here $r$ is the intrinsic growth rate. For $r = 0.5$ per year and $K = 1000$:

| $N$ | $1 - N/K$ | $\mathrm{d}N/\mathrm{d}t$ [individuals/year] |
|---|---|---|
| $100$ | $0.9$ | $45$ |
| $500$ | $0.5$ | $125$ |
| $900$ | $0.1$ | $45$ |

:::premisli
What do you predict for $N = 1000$ and what for $N = 1200$?
---
At $N = K$ the bracket is $0$ and growth stops. At $N = 1200$ the bracket is negative, so the population declines back towards $K$. A population therefore does not grow until it has eaten all the food, but settles around the carrying capacity.
:::

**Community.** The populations in a community are linked. Species **compete** for the same resource, a **predator** hunts its prey, a **parasite** lives at the expense of its host, and in **mutualism** both species benefit (for example a fungus and roots in mycorrhiza). Who eats whom is shown by the **food web**. Every organism in it occupies a **trophic level**: producers (plants, algae, cyanobacteria), primary consumers (herbivores), secondary consumers (predators) and so on. The remains of all the levels are broken down by **decomposers**, mainly bacteria and fungi.

**Ecosystem and the first correction: energy flows, it does not cycle.** Through photosynthesis producers bind solar energy in organic substances. They use part of this energy themselves for respiration. What is left and is built into new biomass is **net primary production**. A herbivore gets only part of this energy: many plants remain uneaten, part of what is eaten is not digested, and most of what is digested is used for the herbivore's own respiration. The energy used for respiration finally turns into heat and leaves the ecosystem. It cannot be captured again.

On average, therefore, only about **10%** of the energy passes to the next trophic level. Shown as a pyramid:

:::risba skica
opis: An energy pyramid with four layers. At the bottom producers 100 000 kJ, above them herbivores 10 000 kJ, then predators 1 000 kJ and at the top the top predators 100 kJ, whose name is written above the apex. Each layer is narrower than the one below; the widths are not to scale.
območje: 0; 0 .. 10; 6,6
enota: 30
pravokotnik: 0,5; 0,3 .. 9,5; 1,5 | zelena
pravokotnik: 1,7; 1,6 .. 8,3; 2,8 | modra
pravokotnik: 2,6; 2,9 .. 7,4; 4,1 | oranžna
pravokotnik: 3,9; 4,2 .. 6,1; 5,4 | rdeča
napis: 5; 0,9 | producers: 100 000 kJ | sredina
napis: 5; 2,2 | herbivores: 10 000 kJ | sredina
napis: 5; 3,5 | predators: 1 000 kJ | sredina
napis: 5; 4,8 | 100 kJ | sredina
napis: 5; 6 | top predators | sredina
:::

After just three steps, at the fourth level, one thousandth is left. This is why food chains rarely have more than four or five links.

**The second correction: matter cycles, but it can stay locked away.** Atoms of carbon, nitrogen and phosphorus are not used up. Plants build the carbon from $\mathrm{CO_2}$ into sugars; the respiration of all organisms and decomposition return it to the air. Nitrogen from the air ($\mathrm{N_2}$) can be fixed only by certain bacteria, for example in the root nodules of legumes. Other bacteria convert it into nitrate, which plants take up, while denitrifying bacteria return it to the air. Without decomposers nutrients would accumulate in dead remains. Matter can also be locked away where producers cannot reach, for example deep below the surface.

:::premisli
Now go back to the map from the introduction. Why is a clear tropical sea almost a desert even though it gets the most sunshine?
---
There is enough energy, but nutrients are lacking, mainly nitrogen and phosphorus. Dead plankton sinks into the depths, and the warm surface layer does not mix with the cold, nutrient-rich deep water. Matter does not cycle back to the surface, so algae cannot grow. Off Peru winds bring up deep water with nutrients, so there is an abundance of life there.
:::

## Rešeni primeri

### Example 1: density from a map

Surveyors counted $45$ chamois in a certain area. On a hiking map with a scale of $1 : 25\,000$ this area measures approximately $8\,\mathrm{cm} \times 6\,\mathrm{cm}$. What is the population density?

**Podatki:** scale $1 : 25\,000$, on the map $8\,\mathrm{cm}$ and $6\,\mathrm{cm}$, $N = 45$
**Iščemo:** the population density in individuals per $\mathrm{km^2}$

:::formula
$\text{density} = \dfrac{N}{A}$
:::

**Rešitev:**

1. Lengths in reality: $8 \cdot 25\,000 = 200\,000\,\mathrm{cm} = 2\,\mathrm{km}$ and $6 \cdot 25\,000 = 150\,000\,\mathrm{cm} = 1.5\,\mathrm{km}$.
2. Area: $A = 2 \cdot 1.5 = 3\,\mathrm{km^2}$. The scale applies to lengths, so we first convert the sides and only then multiply.
3. Density: $\dfrac{45}{3} = 15$ chamois per $\mathrm{km^2}$.
4. Answer: the density is $15$ chamois per square kilometre.

### Example 2: capture, marking, recapture

We can almost never count all the individuals. In an area of $12\,\mathrm{km^2}$ in a national park, biologists capture and mark $60$ snow voles and release them. A week later they capture $45$ voles, of which $9$ are marked. Estimate the size and density of the population.

**Podatki:** marked $M = 60$, in the second catch $C = 45$, of which marked $R = 9$, area $A = 12\,\mathrm{km^2}$
**Iščemo:** the population size $N$ and the density

:::formula
$\dfrac{R}{C} = \dfrac{M}{N} \quad\Rightarrow\quad N = \dfrac{M \cdot C}{R}$
:::

**Rešitev:**

1. Let the fraction of marked animals in the second catch be equal to the fraction of marked animals in the whole population: $\dfrac{9}{45} = \dfrac{60}{N}$.
2. $N = \dfrac{60 \cdot 45}{9} = 300$.
3. Density: $\dfrac{300}{12} = 25$ voles per $\mathrm{km^2}$.
4. Answer: the population has approximately $300$ individuals and the density is $25$ per $\mathrm{km^2}$. The estimate is valid if the marked individuals mix well with the others and do not lose their marks.

### Example 3: grain or meat

A field yields edible grain with an energy of $7.3 \cdot 10^7\,\mathrm{kJ}$ per year. A person needs approximately $10\,000\,\mathrm{kJ}$ per day. How many people does the field feed for a whole year if they eat the grain? How many if the grain is fed to cattle and the people eat the meat? Assume that $10\,\%$ of the energy passes to the next trophic level.

**Podatki:** energy of the grain $7.3 \cdot 10^7\,\mathrm{kJ/year}$, requirement $10\,000\,\mathrm{kJ/day}$, transfer $10\,\%$, $1$ year $= 365$ days
**Iščemo:** the number of people in both cases

:::formula
$\text{number of people} = \dfrac{\text{energy that reaches people}}{\text{annual requirement of one person}}$
:::

**Rešitev:**

1. Annual requirement: $10\,000 \cdot 365 = 3\,650\,000\,\mathrm{kJ} = 3.65 \cdot 10^6\,\mathrm{kJ}$.
2. Grain: $\dfrac{7.3 \cdot 10^7}{3.65 \cdot 10^6} = 20$ people. Here the human is a primary consumer.
3. Meat: the human becomes a secondary consumer, with one more step in between. Work out the last two steps yourself.

:::premisli
How much energy reaches people through cattle and how many people does it feed?
---
$10\,\%$ of $7.3 \cdot 10^7\,\mathrm{kJ}$ is $7.3 \cdot 10^6\,\mathrm{kJ}$, which is enough for $\dfrac{7.3 \cdot 10^6}{3.65 \cdot 10^6} = 2$ people. With the same field we feed ten times fewer people.
:::

## Pogoste napake

**Energy cycles.** It is matter that cycles; energy flows in one direction and finally leaves the ecosystem as heat. An ecosystem therefore needs a constant supply of energy, as a rule from the Sun.

**“90% of the energy disappears.”** Energy does not disappear, since it is conserved. Organisms use most of it for respiration and this turns into heat, while part remains uneaten or undigested and goes to the decomposers. It is no longer available to the next level.

**Population and community are the same thing.** A population is one species, a community is all the species together. If you list different species in an area, you are talking about a community; if you add soil, water and climate, about an ecosystem.

**The quotient turned upside down in the recapture method.** From $\dfrac{R}{C} = \dfrac{M}{N}$ it follows that $N = \dfrac{M \cdot C}{R}$. Anyone who calculates $\dfrac{R \cdot C}{M}$ gets a number that is too small, often even smaller than the number of animals already marked, which is impossible.

## Povzetek

Levels: population (one species) → community (all species) → ecosystem (community + abiotic conditions) → biosphere.

- A population is described by its size $N$ and density; growth is exponential as long as there are no limits, then logistic up to the carrying capacity $K$: $\mathrm{d}N/\mathrm{d}t = rN(1 - N/K)$.
- We estimate the size by capture and recapture: $N = \dfrac{M \cdot C}{R}$.
- In a community there are competition, predation, parasitism and mutualism; the food web and trophic levels.
- Energy flows in one direction; at each step only about $10\,\%$ passes on, and the rest ends up as heat.
- Substances (C, N, P) cycle; decomposers return them to the producers. A lack of nutrients can limit life even where there is enough energy.

## Za izpit

You should be able to state:
- the definitions of population, community, ecosystem and biosphere and how each level differs from the previous one;
- the logistic equation $\mathrm{d}N/\mathrm{d}t = rN(1 - N/K)$, the meaning of $r$ and $K$ and what it predicts for $N < K$, $N = K$ and $N > K$;
- the estimate of population size by capture and recapture, $N = \dfrac{M \cdot C}{R}$, and the two conditions under which it is valid;
- the relationships in a community (competition, predation, parasitism, mutualism) and the trophic levels with decomposers;
- what net primary production is, why only about $10\,\%$ of the energy passes to the next trophic level and where the rest goes;
- the cycling of carbon and nitrogen with the role of bacteria, and why nutrients can limit production.

### Task 1

A lake is home to a population of perch with a carrying capacity of $K = 4000$ and an intrinsic growth rate of $r = 0.6$ per year. Biologists mark $120$ perch and release them. In the second catch there are $150$ perch, $12$ of them marked. (a) Estimate the population size. (b) What is the annual increase at this size according to the logistic equation? (c) Derive the size at which the increase is greatest, and calculate it. (d) Fishermen want to catch $450$ perch every year. At which population sizes is the increase equal to the catch, and what happens to the present population? (e) What happens with a catch of $650$ perch per year?

**Rešitev:**

1. Estimate of the size: $N = \dfrac{M \cdot C}{R} = \dfrac{120 \cdot 150}{12} = 1500$.
2. Increase: $1 - \dfrac{1500}{4000} = 0.625$, so $\dfrac{\mathrm{d}N}{\mathrm{d}t} = 0.6 \cdot 1500 \cdot 0.625 = 562.5$ individuals per year.
3. The increase as a function of the size is $f(N) = rN - \dfrac{r}{K}N^2$. The derivative $f'(N) = r - \dfrac{2r}{K}N$ is equal to $0$ at $N = \dfrac{K}{2}$; since $f''(N) = -\dfrac{2r}{K} < 0$, there is a maximum there.
4. The greatest increase: $N = \dfrac{4000}{2} = 2000$ and $f(2000) = 0.6 \cdot 2000 \cdot 0.5 = 600$ individuals per year, which is $\dfrac{rK}{4}$.
5. Equilibrium with the catch: $0.6 N\left(1 - \dfrac{N}{4000}\right) = 450$. After multiplying by $\dfrac{4000}{0.6}$ we get $N^2 - 4000N + 3\,000\,000 = 0$.
6. Discriminant: $4000^2 - 4 \cdot 3\,000\,000 = 4\,000\,000$, its square root is $2000$. The solutions are $N_1 = \dfrac{4000 - 2000}{2} = 1000$ and $N_2 = \dfrac{4000 + 2000}{2} = 3000$.
7. Between $1000$ and $3000$ the increase is greater than the catch, so the population grows; below $1000$ and above $3000$ it is smaller, so the population declines. The equilibrium at $3000$ is stable, the one at $1000$ unstable.
8. The present population ($1500$) has an increase of $562.5$, and the catch is $450$. The surplus is $562.5 - 450 = 112.5$ individuals per year, so the population grows and settles at $3000$.
9. A catch of $650$ exceeds the greatest increase $600$. The population declines at every size, and ever faster, until it collapses.
10. Answer: (a) $N \approx 1500$; (b) $562.5$ individuals per year; (c) greatest at $N = K/2 = 2000$, namely $600$ per year; (d) the equilibria are at $1000$ (unstable) and $3000$ (stable), and the present population settles at $3000$; (e) the population collapses. A sustained catch must not exceed $\dfrac{rK}{4}$, and the population must not fall below the unstable equilibrium.

### Task 2

State precisely the difference between the flow of energy and the cycling of matter in an ecosystem. Justify (a) why food chains rarely have more than four or five links and (b) why production can be low even where there is plenty of solar energy.

**Rešitev:**

1. Energy enters an ecosystem as light, and producers bind it in organic substances through photosynthesis. At every trophic level organisms use most of it for respiration, and this turns into heat, which leaves the ecosystem. The path is one-way, so an ecosystem needs a constant supply of energy.
2. Matter is not used up. Producers build atoms of carbon, nitrogen and phosphorus into biomass, consumers take them over with their food, and respiration and decomposers return them to the air, water and soil, where they are again available to producers.
3. (a) About $10\,\%$ of the energy passes to the next level, because part of the biomass remains uneaten, part of what is eaten remains undigested, and most of what is digested is used for respiration. There are four steps up to the fifth level, so $0.1^4 = 0.0001$ of the net primary production gets there, that is, one ten-thousandth.
4. Of the $100\,000\,\mathrm{kJ}$ at the producers, $100\,000 \cdot 0.0001 = 10\,\mathrm{kJ}$ is left at the fifth level. Such a small flow does not sustain a population large enough to persist, so as a rule there is no sixth link.
5. (b) To grow, producers need nutrients as well as energy, mainly nitrogen and phosphorus. If these do not return to where the light is, production is limited by matter, not by energy.
6. An example is the open tropical sea: dead plankton sinks, the warm surface layer does not mix with the deep water, and nutrients stay locked in the depths. Where deep water rises (the coast of Peru), production is high.
7. Conclusion: energy limits the length of chains because it is lost as heat at every step; nutrients limit the amount of production when their cycling is interrupted.

### Task 3

In a population that actually has $300$ voles, you mark $M = 60$ individuals. By the second catch one fifth of the marked ones lose their mark. The second catch contains $C = 50$ voles. (a) How many marked ones do you expect in the second catch, and what estimate of the size do you get? (b) Justify in which direction the loss of marks distorts the estimate and in which direction it would be distorted if marked animals tended to avoid the traps.

**Rešitev:**

1. $60 - \dfrac{60}{5} = 48$ individuals keep their mark.
2. The fraction of marked ones in the population is $\dfrac{48}{300} = 0.16$, so in the second catch we expect $R = 0.16 \cdot 50 = 8$ marked ones.
3. The estimate with the recorded $M = 60$: $N = \dfrac{60 \cdot 50}{8} = 375$.
4. Error: $\dfrac{375 - 300}{300} = 0.25$, the estimate is too large by $25\,\%$.
5. The loss of marks decreases $R$, which is in the denominator, so the estimate is too large. Without the loss we would expect $R = \dfrac{60 \cdot 50}{300} = 10$ and get $N = \dfrac{60 \cdot 50}{10} = 300$.
6. If marked animals avoid the traps, there are again too few marked ones in the second catch, $R$ is too small and the estimate too large. If they were more inclined to return to the trap, $R$ would be too large and the estimate too small.
7. Answer: (a) we expect $8$ marked ones and an estimate of $375$ instead of $300$; (b) the loss of marks and trap avoidance both give an estimate that is too large. The method is valid only if the marks are retained and every individual has the same probability of capture.

## Drugače: Kot zgodba

Let us follow two travellers who arrive in a mountain forest on the same morning.

The first is a carbon atom. In the air it is part of a molecule of $\mathrm{CO_2}$. A beech leaf captures it and builds it into sugar. In autumn a roe deer eats beech mast and the atom becomes part of its muscle. A lynx catches the deer and breathes the carbon atom out as $\mathrm{CO_2}$, which returns to the air. If the atom stayed in the lynx's carcass, fungi and bacteria would release it after a few months. The journey starts again. The atom has a return ticket.

The second traveller is a portion of energy from a ray of sunlight. The leaf captures it in the same sugar. The deer uses it as it runs across a clearing, and most of it leaves the deer's body as heat into the cold air. What is left passes into the lynx. The lynx uses it too and radiates it away. No one in the forest can capture the heat any more. The portion of energy has only a one-way ticket. That is why the Sun has to supply the forest anew every day.

## Drugače: Korak za korakom s številkami

How to check any task with an energy pyramid:

1. Find out at which trophic level the starting point is and at which the target. Producers are level 1, herbivores 2, predators 3.
2. Count the steps between them: from level 1 to level 4 there are three.
3. For each step multiply by $0.1$: $100\,000 \to 10\,000 \to 1000 \to 100\,\mathrm{kJ}$.
4. If you calculate backwards (how much the top needs), divide by $0.1$ for each step, that is, multiply by $10$.
5. Check that it makes sense: a higher level always has less energy than a lower one.

And for capture and recapture:

1. Write down $M$, $C$, $R$.
2. Set up the proportion of the fractions $\dfrac{R}{C} = \dfrac{M}{N}$.
3. Express $N = \dfrac{M \cdot C}{R}$.
4. Check: $N$ must be greater than $M$ and than $C$.

## Preveri se

? On a trip along the river Soča a guide points out “all the plants, animals, fungi and microbes along the river, together with the water, gravel, light and temperature”. Which ecological concept is the guide describing?
- population
~ A population is just one species. Here many species are listed.
- community
~ A community is only the living things. Since abiotic conditions are added as well, this is a higher level.
+ ecosystem
- biosphere
~ The biosphere covers all the ecosystems on Earth, not one stretch of a river.
> An ecosystem is the community of all organisms together with the abiotic environment with which they exchange matter and energy.

? Put the levels in order from the smallest to the largest.
- population → ecosystem → community → biosphere
~ An ecosystem contains a community, so the community is the smaller level.
+ individual → population → community → ecosystem → biosphere
- individual → community → population → ecosystem → biosphere
~ A community is made up of several populations, so the population is the smaller level.
> Each level contains the previous one: individuals form a population, populations a community, and a community with the abiotic environment an ecosystem.

? What happens in a forest if all the decomposers disappear from it?
- Nothing special, since the energy comes from the Sun.
~ The energy does come from the Sun, but plants also need the nutrients that decomposers return.
- Energy starts to accumulate in the soil and cycles back to the plants.
~ Energy does not cycle. It is matter in dead remains that would accumulate.
+ Nutrients stay locked in dead remains, plants run out of them and production declines.
> Decomposers complete the cycling of matter: they return nitrogen, phosphorus and carbon from remains to the soil and air.

? In a lake $30$ fish are marked and released. In the second catch there are $40$ fish, $6$ of them marked. What is the estimated size of the population?
- $8$
~ This is $\dfrac{R \cdot C}{M}$, the quotient upside down. The result cannot be smaller than the number of marked fish.
- $1200$
~ This is only $M \cdot C$. You also have to divide by the number of marked ones in the second catch.
+ $200$
- $76$
~ This is only the sum of all the numbers, not a proportion.
> $N = \dfrac{M \cdot C}{R} = \dfrac{30 \cdot 40}{6} = 200$.

? The producers in an ecosystem bind $50\,000\,\mathrm{kJ}$ of energy per year. How much of it reaches the tertiary consumers (4th trophic level) if $10\,\%$ passes to each level?
- $5000\,\mathrm{kJ}$
~ This is only one step (to the herbivores). There are three steps to the 4th level.
- $500\,\mathrm{kJ}$
~ These are the predators at the 3rd level. One more step is missing.
+ $50\,\mathrm{kJ}$
- $5\,\mathrm{kJ}$
~ You made one step too many: from level 1 to level 4 there are three steps, not four.
> $50\,000 \cdot 0.1 \cdot 0.1 \cdot 0.1 = 50\,\mathrm{kJ}$.

:::simboli
N | population size (number of individuals) | N = \dfrac{M \cdot C}{R} | – | in the capture and recapture method
t | time | | year
r | intrinsic growth rate | | 1/year
K | carrying capacity of the environment | | – | the largest population size that can be sustained permanently
A | area of the region | | km^2
M | number of marked individuals in the first catch | | –
C | number of individuals in the second catch | | –
R | number of marked individuals in the second catch | | –
:::
