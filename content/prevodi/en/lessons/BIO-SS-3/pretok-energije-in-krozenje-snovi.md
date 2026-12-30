---
izvirnik: 67b575df3b6d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the 1920s the young English zoologist Charles Elton took part in expeditions to the Arctic islands of Svalbard. Few species live there, so for almost every animal he wrote down what it eats and what eats it. He noticed that there are many small animals but few large ones, and asked himself: why are large predators so rare? His notes gave rise to the ideas of the food chain and the pyramid. Just over a decade later the American Raymond Lindeman measured how much energy there is at each step of the chain in a small lake, and backed up the answer with numbers.

A summer meadow can ask you the same question. In the evening you hear a concert: the chirping of grasshoppers, the croaking of frogs and, above them, birdsong. There are thousands of grasshoppers, a few dozen frogs, but only one stork. Every singer “pays” for its voice with energy from food. Where does this energy come from, and why is there so little of it for the stork?

## Razlaga

**1. The chain in a picture.** Let us start with a drawing of a meadow; read it from the bottom up.

:::risba skica
opis: The food chain of a meadow in four boxes from bottom to top: grass, grasshopper, frog, stork. Between the boxes there are upward arrows, from the food to the one that eats it. On the left are the labels level 1 to level 4. On the right is the label Sun with an arrow towards the grass.
območje: 0; 0 .. 12; 9,4
enota: 25
pravokotnik: 4,5; 0,4 .. 8,5; 1,6 | zelena
pravokotnik: 4,5; 2,8 .. 8,5; 4 | modra
pravokotnik: 4,5; 5,2 .. 8,5; 6,4 | oranžna
pravokotnik: 4,5; 7,6 .. 8,5; 8,8 | rdeča
napis: 6,5; 1 | grass | sredina
napis: 6,5; 3,4 | grasshopper | sredina
napis: 6,5; 5,8 | frog | sredina
napis: 6,5; 8,2 | stork | sredina
puščica: 6,5; 1,6 -> 6,5; 2,8
puščica: 6,5; 4 -> 6,5; 5,2
puščica: 6,5; 6,4 -> 6,5; 7,6
napis: 0,3; 1 | level 1 | desno
napis: 0,3; 3,4 | level 2 | desno
napis: 0,3; 5,8 | level 3 | desno
napis: 0,3; 8,2 | level 4 | desno
napis: 10,8; 3 | Sun | sredina | debelo
puščica: 10,6; 2,6 -> 8,5; 1,3
:::

This is a **food chain**: a sequence of organisms in which each one eats the one before it. The arrow points from the food to the one that eats it, that is, in the direction in which energy flows.

A position in the chain is a **trophic level**. At level 1 are the **producers**: plants, algae and cyanobacteria, which use photosynthesis to fix solar energy in organic substances. At level 2 are herbivores (primary consumers), and at levels 3 and 4 carnivores (secondary and tertiary consumers). **Decomposers**, bacteria and fungi, have a special role: they break down dead remains and droppings from all levels.

**2. From a chain to a web.** A frog does not eat only grasshoppers, but also flies and spiders. The stork also hunts mice, and birds feed on grasshoppers too. When you draw all these arrows, the chains interweave into a **food web**. The same species can be at several levels: a fox eating bilberries is a primary consumer, but when it eats a mouse it is a secondary consumer. A rich web is more stable, because when one prey species is scarce a predator switches to another.

**3. The pyramid in a picture.** At each level we add up how much energy there is in the bodies of the organisms, and stack the levels on top of one another.

:::risba skica
opis: An energy pyramid with four layers. At the bottom producers 10 000 kJ, above them herbivores 1 000 kJ, then carnivores 100 kJ and at the top the top predators 10 kJ, whose name is written above the apex. Each layer is narrower than the one below; the widths are not to scale.
območje: 0; 0 .. 10; 6,6
enota: 30
pravokotnik: 0,5; 0,3 .. 9,5; 1,5 | zelena
pravokotnik: 1,7; 1,6 .. 8,3; 2,8 | modra
pravokotnik: 2,6; 2,9 .. 7,4; 4,1 | oranžna
pravokotnik: 3,9; 4,2 .. 6,1; 5,4 | rdeča
napis: 5; 0,9 | producers: 10 000 kJ | sredina
napis: 5; 2,2 | herbivores: 1 000 kJ | sredina
napis: 5; 3,5 | carnivores: 100 kJ | sredina
napis: 5; 4,8 | 10 kJ | sredina
napis: 5; 6 | top predators | sredina
:::

Only **about $10\,\%$ of the energy** passes from one level to the next. This is the ten per cent rule. Where does the other $90\,\%$ go?

| Where the energy goes | Example from the meadow |
|---|---|
| cellular respiration, heat is released | a grasshopper's muscles warm up when it jumps |
| movement and calling | the grasshopper chirps, the frog croaks |
| inedible parts | roots, feathers, bones |
| droppings and dead remains | the decomposers get them |

The energy is not destroyed in the process; it is converted into heat, which flows away into the surroundings. Even the sound of a croaking frog is finally converted into heat in the air. For the next level this energy is lost.

:::premisli
Predict without the picture: what fraction of the producers' energy does level 4 get, and what fraction would a predator at level 5 get if it hunted the top predators? What does this tell you about how long a food chain can be?
---
4. Level 4 gets $0.1 \cdot 0.1 \cdot 0.1 = 0.001$, which is $0.1\,\%$. A fifth level would get only $0.01\,\%$, which is too little for a permanent population. That is why chains rarely have more than four or five links, and why large predators are rare.
:::

In the simulation below (Energy pyramid) move the slider “transfer to the next level” from $10\,\%$ to $5\,\%$. Watch how many times smaller the energy of the top predators becomes: not two times but eight times, because the smaller fraction is multiplied three times.

**4. Primary production.** All the energy in the pyramid comes from photosynthesis. The energy that producers fix in a given time on a given area is called **gross primary production**. Plants use part of this energy themselves for respiration. What remains in new leaves, stems and fruits is **net primary production**: only this is available to herbivores. Plants usually fix less than $1\,\%$ of the sunlight that falls on them.

Only now let us write everything with symbols. If $E_n$ is the energy at level $n$, the efficiency of transfer to the next level is

$$\eta = \frac{E_{n+1}}{E_n}$$

and is usually about $0.1$. With this efficiency, level $k$ has

$$E_k = E_1 \cdot 0.1^{k-1}$$

For production, $P_\mathrm{n} = P_\mathrm{b} - D$ holds, where $D$ is the energy that plants use for respiration.

**5. Matter cycles, energy does not.** Energy flows through an ecosystem in one direction: from the Sun through the levels to heat. Matter, however, returns.

| Process | Where the carbon goes | Who or what |
|---|---|---|
| photosynthesis | from the air into organic substances | plants, algae |
| feeding | from plants into animals | consumers |
| respiration | from organic substances into the air | all organisms |
| decomposition | from remains into the air and soil | bacteria, fungi |
| combustion | from wood and fossil fuels into the air | fire, people |

**The carbon cycle.** Through photosynthesis plants take carbon dioxide from the air and build it into sugars, and from these into wood, leaves and fruits. With food, carbon passes into animals. Plants, animals and decomposers return it to the air as $\mathrm{CO_2}$ through respiration. Some of the carbon dissolves in the oceans, and some has been stored for millions of years in coal, oil and natural gas. When we burn fossil fuels, we quickly return this old carbon to the atmosphere.

The wood of a violin or a guitar is carbon that a tree once took from the air. When the instrument rots or burns, the carbon returns to the atmosphere, while the energy leaves as heat.

**The water cycle.** Water cycles too, and it is driven by the Sun's heat.

| Process | What happens | Where |
|---|---|---|
| evaporation | water becomes water vapour | sea, lakes, soil |
| transpiration | plants release vapour through their stomata | leaves |
| condensation | vapour cools into droplets | clouds, dew |
| precipitation | rain and snow fall to the ground | everywhere |
| run-off | water flows into rivers or seeps into groundwater | soil, rivers |

:::premisli
Suppose the Sun went out, but the decomposers kept working and returning $\mathrm{CO_2}$ and minerals. Could a forest survive? Why?
---
No. Decomposers return matter, but not energy: at every step energy flows away as heat. Without new solar energy plants cannot make organic substances, and the whole pyramid collapses.
:::

## Rešeni primeri

### Example 1: how much a meadow fixes (easier)

In one year $4\,000\,000\,\mathrm{kJ}$ of solar energy falls on $1\,\mathrm{m^2}$ of meadow. The plants fix $0.5\,\%$ of this energy. They use $8\,000\,\mathrm{kJ}$ for their own respiration. What are the gross and net primary production?

**Podatki:** $E_\mathrm{S} = 4\,000\,000\,\mathrm{kJ}$, fraction fixed $0.5\,\% = 0.005$, $D = 8\,000\,\mathrm{kJ}$
**Iščemo:** gross primary production $P_\mathrm{b}$ and net primary production $P_\mathrm{n}$

:::formula
$P_\mathrm{b} = 0.005 \cdot E_\mathrm{S}$, then $P_\mathrm{n} = P_\mathrm{b} - D$
:::

**Rešitev:**

1. Convert the percentage into a decimal: $0.5\,\% = 0.005$.
2. $P_\mathrm{b} = 0.005 \cdot 4\,000\,000 = 20\,000\,\mathrm{kJ}$, which is all the energy the plants have fixed.
3. $P_\mathrm{n} = 20\,000 - 8\,000 = 12\,000\,\mathrm{kJ}$, because the plants use part of the energy themselves.
4. Answer: gross primary production is $20\,000\,\mathrm{kJ}$ and net primary production $12\,000\,\mathrm{kJ}$ per $\mathrm{m^2}$ in one year.

### Example 2: how many singers a meadow can feed

The net primary production of the meadow in Example 1 is $12\,000\,\mathrm{kJ}$. The chain is grass → grasshoppers → frogs → stork, and $10\,\%$ of the energy passes to each higher level. How much energy do the grasshoppers, the frogs and the stork get? What fraction of the energy in the grass reaches the stork?

**Podatki:** $E_1 = 12\,000\,\mathrm{kJ}$, $\eta = 0.1$, four levels
**Iščemo:** $E_2$, $E_3$, $E_4$ and the fraction $\dfrac{E_4}{E_1}$

:::formula
$E_{n+1} = \eta \cdot E_n$
:::

**Rešitev:**

1. Grasshoppers (level 2): $E_2 = 0.1 \cdot 12\,000 = 1\,200\,\mathrm{kJ}$.
2. Frogs (level 3): $E_3 = 0.1 \cdot 1\,200 = 120\,\mathrm{kJ}$.
3. Stork (level 4): $E_4 = 0.1 \cdot 120 = 12\,\mathrm{kJ}$.
4. Fraction: $\dfrac{12}{12\,000} = 0.001$, which is $0.1\,\%$.
5. A large part of the grasshoppers' energy goes on jumping and chirping, so the frogs do not get it.
6. Answer: the grasshoppers get $1\,200\,\mathrm{kJ}$, the frogs $120\,\mathrm{kJ}$ and the stork $12\,\mathrm{kJ}$, which is only $0.1\,\%$ of the energy in the grass. That is why there are many grasshoppers but few storks.

### Example 3: the carbon in a guitar (harder)

The body of a guitar is made of $2.0\,\mathrm{kg}$ of dry wood. Half the mass of dry wood is carbon. How much carbon dioxide did the tree take from the air to make this carbon? Where does the carbon go if we burn the guitar one day?

**Podatki:** $m_\mathrm{wood} = 2.0\,\mathrm{kg}$, mass fraction of carbon $w = 0.5$, $M_\mathrm{C} = 12\,\mathrm{g/mol}$, $M_{\mathrm{CO_2}} = 44\,\mathrm{g/mol}$
**Iščemo:** the mass $m_{\mathrm{CO_2}}$ and the path of the carbon after burning

:::formula
$m_\mathrm{C} = w \cdot m_\mathrm{wood}$, then $m_{\mathrm{CO_2}} = m_\mathrm{C} \cdot \dfrac{M_{\mathrm{CO_2}}}{M_\mathrm{C}}$
:::

**Rešitev:**

1. Mass of carbon: $m_\mathrm{C} = 0.5 \cdot 2.0 = 1.0\,\mathrm{kg}$.
2. Every carbon atom in the wood came from one molecule of $\mathrm{CO_2}$. A molecule of $\mathrm{CO_2}$ is $\dfrac{44}{12}$ times as heavy as a carbon atom, because it also has two oxygen atoms.
3. From here on you calculate yourself: first the mass of $\mathrm{CO_2}$, then the path of the carbon when it burns.

:::premisli
What is $m_{\mathrm{CO_2}}$? Where does the carbon go when we burn the guitar, and where does the energy of the fire come from?
---
$m_{\mathrm{CO_2}} = 1.0\,\mathrm{kg} \cdot \dfrac{44}{12} \approx 3.7\,\mathrm{kg}$. During burning the carbon combines with oxygen again to form $\mathrm{CO_2}$ and returns to the air, where a tree can take it up again. The energy of the fire is solar energy that the tree fixed by photosynthesis; it leaves as heat and does not return.
:::

## Pogoste napake

- **“Energy cycles like matter.”** Decomposers return carbon and minerals to plants, but not energy. At every level energy flows away as heat, so the Sun has to keep supplying it.
- **“$90\,\%$ of the energy disappears.”** Energy is not destroyed. It is converted into heat in respiration or stays in inedible parts and droppings, which decomposers use. It is only unavailable to the next level.
- **Arrow in the wrong direction.** The arrow does not show who hunts whom, but the flow of energy: from the grasshopper to the frog, not the other way round.
- **“Plants get their mass from the soil.”** Plants build most of their dry mass from $\mathrm{CO_2}$ from the air and from water. From the soil they get water and minerals.
- **“More individuals means more energy.”** If you count individuals instead of energy at each level, you get a pyramid of numbers. Thousands of caterpillars live on a single oak, so this pyramid can be upside down. An energy pyramid is always upright: the caterpillars have less energy than the oak.

## Povzetek

- Food chain: producers → herbivores → carnivores; the arrow shows the flow of energy. Chains interweave into a web. An energy pyramid is always upright, a pyramid of numbers can be inverted.
- A trophic level is a position in the chain. Decomposers (bacteria, fungi) break down remains from all levels.
- Gross primary production is the energy that producers fix by photosynthesis; net is what remains after the plants' respiration: $P_\mathrm{n} = P_\mathrm{b} - D$.
- About $10\,\%$ of the energy passes to the next level; the rest leaves as heat (respiration, movement, calling) or goes into inedible parts and droppings. That is why chains are short and large predators are rare.
- Energy flows in one direction, matter cycles. Carbon: photosynthesis fixes it from the air; respiration, decomposition and combustion return it.
- Water cycles through evaporation, transpiration, condensation, precipitation and run-off; it is driven by the Sun's heat.

## Drugače: Z analogijo

Imagine a band playing in the basement of a house with three upper floors. Suppose each ceiling lets through only a tenth of the sound energy, and the rest is converted into heat inside it. On the ground floor you still hear the music well, on the first floor quietly, on the second barely, on the third not at all. To the second floor, through three ceilings, comes $0.1 \cdot 0.1 \cdot 0.1 = 0.001$ of the sound energy, just as for the stork at level 4.

Energy in an ecosystem behaves in the same way: it flows in one direction, and at every level most of it is converted into heat and does not return. Matter, on the other hand, is like the band's instruments: after the concert they are packed away and used again the next evening. Carbon and water likewise return to the cycle again and again.

## Drugače: Iz vsakdanjega življenja

- **Compost in the garden:** peelings and leaves disappear in a few months. Decomposers break them down into $\mathrm{CO_2}$, water and minerals, which the vegetables use the following year.
- **Drying laundry and a misted glass:** water evaporates from the laundry, while on a cold glass vapour from the air condenses. These are two steps of the water cycle.

## Preveri se

? Which process does **not** return carbon to the atmosphere?
- respiration in animals
~ In respiration, cells break down sugar to $\mathrm{CO_2}$, which we breathe out into the air.
- burning wood
~ During burning, carbon from the wood combines with oxygen to form $\mathrm{CO_2}$, which goes into the air.
- decomposition of dead leaves
~ Decomposers break down the leaves and release $\mathrm{CO_2}$ in their own respiration.
+ photosynthesis
> Photosynthesis takes carbon out of the air and fixes it in organic substances; all three other processes return it.

? In the chain leaves → caterpillars → tits → sparrowhawk, the sparrowhawk needs $300\,\mathrm{kJ}$ of energy from the tits. How much energy must the leaves contain if $10\,\%$ passes to each level?
- $3\,000\,\mathrm{kJ}$
~ That is the energy of the tits. There are two more steps to the leaves, each again ten times more.
- $30\,000\,\mathrm{kJ}$
~ That is the energy of the caterpillars: one step is missing. There are three steps from the sparrowhawk to the leaves.
- $30\,\mathrm{kJ}$
~ Going down the pyramid there is more energy, not less: you have to divide by $0.1$, not multiply.
+ $300\,000\,\mathrm{kJ}$
> $E_1 = \dfrac{300}{0.1^3} = 300\,000\,\mathrm{kJ}$: tits $3\,000\,\mathrm{kJ}$, caterpillars $30\,000\,\mathrm{kJ}$, leaves $300\,000\,\mathrm{kJ}$.

? What happens in a forest from which all decomposers disappear?
+ Dead leaves and wood would pile up, and the plants would begin to run out of minerals.
- The plants would have more energy, because decomposers would no longer be using it up.
~ Plants get their energy from the Sun, not from decomposition. Decomposers return matter, but not energy.
- Nothing special, because decomposers are at the end of the chain and nobody eats them.
~ Decomposers are crucial precisely because they close the cycle of matter: without them, substances stay trapped in dead remains.
- There would be more carbon dioxide in the air.
~ There would be less of it, not more: decomposers return $\mathrm{CO_2}$ to the air through respiration.
> Decomposers break down dead matter into $\mathrm{CO_2}$, water and minerals. Without them, substances would be trapped in the remains and the cycle would stop.

? A student explained the flow of energy in four steps: (1) plants fix solar energy by photosynthesis; (2) herbivores get about $10\,\%$ of this energy; (3) the rest of the energy leaves as heat or stays in inedible parts and droppings; (4) decomposers return this energy to the plants, so energy cycles. Which step is wrong?
- step 1
~ Step 1 is correct: all the energy of the ecosystem comes from the Sun through photosynthesis.
- step 2
~ Step 2 is correct: this is the ten per cent rule.
- step 3
~ Step 3 is correct: energy is not destroyed, it is converted into heat or stays in the remains.
+ step 4
> Decomposers return matter, not energy. They use the energy they get from the remains for their own respiration and give it off as heat. Energy flows in one direction.

? Why can the same field feed about ten times as many people if they eat the grain as when the grain is fed to cattle and people eat the beef?
- Because beef has less energy per gram than grain.
~ Energy per gram does not explain the tenfold difference. The cause is the loss in passing to a higher level: cattle use most of the energy of the grain themselves.
+ Because cattle use most of the energy of the grain for respiration, movement and heat, while people at the higher level get only about $10\,\%$.
- Because the energy that the cattle do not use returns to the field and people cannot eat it.
~ Energy does not return to the field; only matter does. Energy leaves as heat.
> When we eat grain, we are at level 2. When we eat beef, we are at level 3 and get only about a tenth of the energy that the cattle ate.

:::simboli
\eta | efficiency of energy transfer to the next level | \eta = \frac{E_{n+1}}{E_n} | – | usually about $0.1$
E_n | energy at trophic level $n$ | | kJ
E_{n+1} | energy at the next higher level | E_{n+1} = \eta \cdot E_n | kJ
E_1 | energy of the producers (level 1) | | kJ
E_2, E_3, E_4 | energy of levels 2, 3 and 4 | | kJ
E_k | energy of level $k$ | E_k = E_1 \cdot 0.1^{k-1} | kJ | at an efficiency of $0.1$
k | number of the level | | –
E_\mathrm{S} | solar energy falling on the surface | | kJ
P_\mathrm{b} | gross primary production | | kJ
P_\mathrm{n} | net primary production | P_\mathrm{n} = P_\mathrm{b} - D | kJ
D | energy used by plants for respiration | | kJ
m_\mathrm{wood} | mass of dry wood | | kg
w | mass fraction of carbon in the wood | | –
m_\mathrm{C} | mass of carbon | m_\mathrm{C} = w \cdot m_\mathrm{wood} | kg
m_{\mathrm{CO_2}} | mass of carbon dioxide | m_{\mathrm{CO_2}} = m_\mathrm{C} \cdot \frac{M_{\mathrm{CO_2}}}{M_\mathrm{C}} | kg
M_\mathrm{C} | molar mass of carbon | | g/mol
M_{\mathrm{CO_2}} | molar mass of carbon dioxide | | g/mol
:::

<<RACUN
vrednost: 0.005*4000000 | 20000
vrednost: 20000-8000 | 12000
vrednost: 0.1*12000 | 1200
vrednost: 0.1*1200 | 120
vrednost: 0.1*120 | 12
vrednost: 12/12000 | 0.001
vrednost: 0.1^3 | 0.001
vrednost: 300/0.001 | 300000
vrednost: 0.5*2.0 | 1
vrednost: 1*44/12 | 3.7
molska: CO2 | 44.01
>>
