---
izvirnik: 513e398b28ad
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Ana is going to Lisbon by train for three weeks. On the map the route is almost $3000\,\text{km}$ long. A basil plant and a rubber plant stay behind at home. Her neighbour advises her: “Put them in the dark cellar. It is cool there and the soil will not dry out.”

Ana is not convinced. A plant does not eat, and yet it grows. Where does it get the matter it is built from? From the soil? On a satellite map of Slovenia more than half of the area is green, because forest covers around $58\,\%$ of the country. All that wood must have been formed somewhere.

The answer is surprising: most of the dry mass of a plant comes from **carbon dioxide in the air**, and the energy for this is supplied by **light**. The process is called **photosynthesis**. Once you understand it, you will also be able to advise Ana where to put her pot plants.

## Razlaga

**A map of the chloroplast.** Photosynthesis takes place in **chloroplasts**. A single palisade cell of a leaf contains several dozen of them, each around $5\,\mu\text{m}$ long. Like the mitochondrion, the chloroplast has two membranes, which supports the endosymbiotic theory: both were once free-living bacteria that a larger cell took in. Read the drawing below as a map with two regions and roads between them.

:::risba skica
opis: The chloroplast as a map. The large rectangle is the chloroplast. On the left is a stack of four flattened sacs, thylakoids, piled into a granum. Light falls on it from the upper left. Water enters it from below, oxygen leaves downwards. On the right, in the fluid, the stroma, is a circle labelled Calvin cycle. CO₂ enters it from the upper right, glucose leaves downwards. An arrow labelled ATP and NADPH leads from the thylakoids to the cycle, and an arrow labelled ADP and NADP⁺ leads back.
območje: 0; 0 .. 10; 8
enota: 30
pravokotnik: 1; 1 .. 9; 7 | zelena
pravokotnik: 1,8; 2,4 .. 3,8; 2,8 | zelena
pravokotnik: 1,8; 3 .. 3,8; 3,4 | zelena
pravokotnik: 1,8; 3,6 .. 3,8; 4 | zelena
pravokotnik: 1,8; 4,2 .. 3,8; 4,6 | zelena
napis: 2,8; 5,1 | thylakoids (granum) | nad
puščica: 0,4; 7,3 -> 1,9; 4,9
napis: 0,5; 7,6 | light | desno
puščica: 2,2; 0,2 -> 2,2; 2,3
napis: 2; 0,6 | H_2O | levo
puščica: 3,4; 2,3 -> 3,4; 0,2
napis: 3,6; 0,6 | O_2 | desno
krog: 7; 3,8 | 1,3 | oranžna
napis: 7; 4,1 | Calvin | sredina
napis: 7; 3,5 | cycle | sredina
napis: 7; 6,3 | stroma | sredina
puščica: 4,1; 4,3 -> 5,7; 4,3
napis: 4,9; 4,6 | ATP, NADPH | nad
puščica: 5,7; 3,3 -> 4,1; 3,3
napis: 4,9; 3 | ADP, NADP^+ | pod
puščica: 9,7; 7,6 -> 8,1; 4,8
napis: 9,6; 7,6 | CO_2 | levo
puščica: 7; 2,5 -> 7; 0,2
napis: 7,2; 0,6 | glucose | desno
:::

On the left are the **thylakoids**, flattened membrane sacs piled up like coins. A stack is called a **granum**. On the right is the **stroma**, a thick fluid containing enzymes. The first part of photosynthesis takes place on the thylakoids, the second in the stroma. Two molecules travel along the “roads” between them; we will meet them below.

**Pigments: which light the leaf captures.** Embedded in the thylakoid membrane are the **photosynthetic pigments**: the green **chlorophylls a and b** and the yellow and orange **carotenoids**. Chlorophyll does not absorb all light equally, as shown by the line of wavelengths of visible light in nanometres ($\text{nm}$):

:::risba premica
opis: Visible light from 400 to 700 nanometres. From 400 to 500 nanometres is blue light, which chlorophyll absorbs strongly. From 500 to 600 is green, which chlorophyll mostly reflects. From 600 to 700 is red, which chlorophyll absorbs strongly.
od: 400
do: 700
korak: 50
oznake: 100
interval: 400 .. 500 | absorbs blue
interval: 500 .. 600 | reflects green
interval: 600 .. 700 | absorbs red
:::

Green light is reflected, which is why a leaf is green. In autumn chlorophyll breaks down and the carotenoids, which were in the leaf all along, show through: the leaves turn yellow.

:::premisli
We illuminate a plant with a lamp of wavelength $550\,\text{nm}$, with the same power as the $650\,\text{nm}$ lamp used before. Use the line to predict: will photosynthesis be faster, the same or slower?
---
Slower. Chlorophyll reflects a large part of the green light, so the leaf captures less energy. With the red lamp most of the light is absorbed.
:::

**Part one, on the thylakoids: the light reactions.** Chlorophyll absorbs light. The light's energy excites electrons in the chlorophyll, and these leave it and travel along the membrane. Chlorophyll replaces the lost electrons from **water**: water is split into oxygen, electrons and hydrogen ions. The oxygen leaves the cell as $\mathrm{O_2}$; for photosynthesis it is a by-product. The electrons and hydrogen are taken up by the carrier $\mathrm{NADP^+}$, which becomes **NADPH**. It is similar to $\mathrm{NADH}$ in cellular respiration. At the same time the enzyme ATP synthase in the same membrane assembles **ATP**.

In short: light and water give oxygen, ATP and NADPH.

**How we know that the oxygen comes from water.** In 1941 researchers grew algae in water in which the oxygen was labelled with the heavier isotope $^{18}\mathrm{O}$. In a second experiment they labelled the oxygen in $\mathrm{CO_2}$.

| Experiment | Labelled oxygen is in | $\mathrm{O_2}$ released |
|---|---|---|
| 1 | water | labelled |
| 2 | $\mathrm{CO_2}$ | not labelled |

So all the oxygen that plants release comes from water.

**Part two, in the stroma: fixing $\mathrm{CO_2}$.** In the stroma the **Calvin cycle** turns. The enzyme **rubisco** attaches $\mathrm{CO_2}$ from the air to a sugar with five carbon atoms. Rubisco is the most abundant protein on Earth. Using energy from ATP and hydrogen from NADPH, the cycle makes a sugar with three carbon atoms, from which the cell assembles glucose. For one glucose the cycle fixes $6$ molecules of $\mathrm{CO_2}$ and uses $18$ ATP and $12$ NADPH. The discharged ADP and $\mathrm{NADP^+}$ return to the thylakoids, where they are recharged.

From glucose the plant makes starch for storage, sucrose for transport around the plant and cellulose for cell walls. This is how wood and leaves are made from a gas.

:::premisli
The Calvin cycle does not need light directly. Why does it nevertheless soon stop in the dark?
---
Because in the dark the light reactions make no new ATP and NADPH. The cycle uses up what is left, and then it has no more energy and hydrogen for fixing $\mathrm{CO_2}$.
:::

The simulation below (“Light reactions and the Calvin cycle”) gives you cards with events, which you send to the thylakoids or to the stroma. Many people go wrong with the card “water is split and oxygen is released”: the oxygen is formed on the thylakoids, not where $\mathrm{CO_2}$ is fixed. In the 3D view of the thylakoid membrane you can also look at both parts in space.

**Only now the symbols.** We can condense everything on the map into one equation:

$$6\,\mathrm{CO_2} + 6\,\mathrm{H_2O} \xrightarrow{\text{light}} \mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2}$$

Mass balance: $264\,\text{g}$ of $\mathrm{CO_2}$ and $108\,\text{g}$ of water give $180\,\text{g}$ of glucose and $192\,\text{g}$ of oxygen. The equation is shortened. In $6$ molecules of water there are only $6$ oxygen atoms, but for $6\,\mathrm{O_2}$ we need $12$. In reality $12$ molecules of water are therefore split, and $6$ new ones are formed when $\mathrm{CO_2}$ is fixed. This is how all the oxygen can come from water.

The equation is the reverse of the equation for cellular respiration, but it takes place in a different organelle and with the energy flowing the opposite way: photosynthesis stores the energy of light in glucose, respiration releases it from glucose into ATP.

Now you can advise Ana. In a dark cellar photosynthesis stands still, while respiration in the mitochondria goes on night and day. For three weeks the plant uses up its store of starch and adds nothing. A bright place by a window is better, but not in scorching sun, with the soil well watered.

## Rešeni primeri

### Example 1: how much glucose from one portion of $\mathrm{CO_2}$

A cell of a basil leaf fixes $18$ molecules of $\mathrm{CO_2}$ in the Calvin cycle. How many molecules of glucose are formed, how much ATP and NADPH does the cycle use, and how many molecules of oxygen are released on the thylakoids in the process?

**Podatki:** $N_{\mathrm{CO_2}} = 18$; for one glucose: $6$ $\mathrm{CO_2}$, $18$ ATP, $12$ NADPH, and $6$ $\mathrm{O_2}$ are released
**Iščemo:** $N_\mathrm{g}$, the number of ATP, the number of NADPH and the number of $\mathrm{O_2}$ molecules

:::formula
$N_\mathrm{g} = \dfrac{N_{\mathrm{CO_2}}}{6}$, then $N_\mathrm{ATP} = 18 \cdot N_\mathrm{g}$ and $N_\mathrm{NADPH} = 12 \cdot N_\mathrm{g}$
:::

**Rešitev:**

1. Each glucose has $6$ carbon atoms, each of them from one $\mathrm{CO_2}$: $N_\mathrm{g} = \dfrac{18}{6} = 3$.
2. ATP: $N_\mathrm{ATP} = 18 \cdot 3 = 54$.
3. NADPH: $N_\mathrm{NADPH} = 12 \cdot 3 = 36$.
4. According to the equation, as much $\mathrm{O_2}$ is formed as $\mathrm{CO_2}$ is fixed: $6 \cdot 3 = 18$ molecules.
5. Answer: $3$ molecules of glucose are formed, the cycle uses $54$ ATP and $36$ NADPH, and $18$ molecules of oxygen are released.

### Example 2: a trip to the seaside

A family drives from Ljubljana to Piran, which is $120\,\text{km}$ away according to the map. The car emits $120\,\text{g}$ of $\mathrm{CO_2}$ per kilometre. How much glucose would plants have to make in order to fix all this $\mathrm{CO_2}$, and how much oxygen would they release in the process?

**Podatki:** $s = 120\,\text{km}$; $120\,\text{g}$ of $\mathrm{CO_2}$ per km; $264\,\text{g}$ of $\mathrm{CO_2}$ gives $180\,\text{g}$ of glucose and $192\,\text{g}$ of $\mathrm{O_2}$
**Iščemo:** $m_\mathrm{g}$ and $m_{\mathrm{O_2}}$

:::formula
$m_\mathrm{g} = m_{\mathrm{CO_2}} \cdot \dfrac{180}{264}$ and $m_{\mathrm{O_2}} = m_{\mathrm{CO_2}} \cdot \dfrac{192}{264}$
:::

**Rešitev:**

1. Emissions on the journey: $m_{\mathrm{CO_2}} = 120 \cdot 120 = 14\,400\,\text{g}$, which is $14.4\,\text{kg}$.
2. The masses in the equation are in a constant ratio, so: $m_\mathrm{g} = 14.4 \cdot \dfrac{180}{264} \approx 9.82\,\text{kg}$.
3. Oxygen: $m_{\mathrm{O_2}} = 14.4 \cdot \dfrac{192}{264} \approx 10.47\,\text{kg}$.
4. Answer: the plants would have to make around $9.8\,\text{kg}$ of glucose and would release around $10.5\,\text{kg}$ of oxygen.

### Example 3: a forest on the map

On a hiking map with a scale of $1 : 25\,000$ a forest is drawn as a rectangle measuring $4\,\text{cm} \times 2\,\text{cm}$. One hectare of this forest fixes around $8\,\text{t}$ of $\mathrm{CO_2}$ a year. How much oxygen does the forest release in one year?

**Podatki:** scale $1 : 25\,000$; $a_\mathrm{z} = 4\,\text{cm}$, $b_\mathrm{z} = 2\,\text{cm}$; $8\,\text{t}$ of $\mathrm{CO_2}$ per hectare per year; $264\,\text{g}$ of $\mathrm{CO_2}$ gives $192\,\text{g}$ of $\mathrm{O_2}$
**Iščemo:** $m_{\mathrm{O_2}}$ in one year

:::formula
$a = 25\,000 \cdot a_\mathrm{z}$, $P = a \cdot b$, then $m_{\mathrm{O_2}} = m_{\mathrm{CO_2}} \cdot \dfrac{192}{264}$
:::

**Rešitev:**

1. The real lengths: $a = 25\,000 \cdot 4 = 100\,000$, that is, $100\,000\,\text{cm}$ or $1\,\text{km}$. Similarly $b = 25\,000 \cdot 2 = 50\,000$, that is, $0.5\,\text{km}$.
2. The area: $P = 1 \cdot 0.5 = 0.5\,\text{km}^2$. One square kilometre has $100$ hectares, so the forest covers $50\,\text{ha}$.
3. Now calculate the $\mathrm{CO_2}$ fixed per year and the oxygen yourself, then check:

:::premisli
How much $\mathrm{CO_2}$ does the forest fix in one year, and how much oxygen does it release?
---
$m_{\mathrm{CO_2}} = 50 \cdot 8 = 400\,\text{t}$ per year. Oxygen: $m_{\mathrm{O_2}} = 400 \cdot \dfrac{192}{264} \approx 291\,\text{t}$ per year.
:::

## Pogoste napake

- **Oxygen from $\mathrm{CO_2}$.** Because $\mathrm{CO_2}$ has oxygen in its name, many people think that the plant “tears off” the carbon and lets the oxygen go. The experiment with labelled oxygen shows otherwise: all the $\mathrm{O_2}$ released comes from water. The carbon from $\mathrm{CO_2}$ is built into glucose.
- **Photosynthesis by day, respiration by night.** Plant cells have mitochondria and respire all the time. During the day photosynthesis simply masks respiration, so overall the plant gives off oxygen.
- **The Calvin cycle as a “dark reaction” that runs at night.** It is true that it does not absorb light, but it needs fresh ATP and NADPH from the light reactions. So it runs during the day and soon stops in the dark.
- **A leaf is green because it absorbs green light.** It is exactly the other way round: chlorophyll mostly reflects green light, which is why we see it. It absorbs blue and red.
- **A plant grows out of the soil.** It gets water and minerals from the ground, but most of its dry mass is carbon from $\mathrm{CO_2}$ in the air.

## Povzetek

- Photosynthesis takes place in chloroplasts: the light reactions on the thylakoid membranes, the fixing of $\mathrm{CO_2}$ (Calvin cycle) in the stroma.
- The pigments (chlorophylls a and b, carotenoids) absorb mainly blue and red light and reflect green.
- Light reactions: light excites the electrons of chlorophyll, water is split, $\mathrm{O_2}$ is released, and ATP and NADPH are formed.
- The oxygen that a plant releases comes from water, not from $\mathrm{CO_2}$.
- Calvin cycle: rubisco fixes $\mathrm{CO_2}$; ATP and NADPH are used to make sugar. For one glucose: $6$ $\mathrm{CO_2}$, $18$ ATP, $12$ NADPH.
- Equation: $6\,\mathrm{CO_2} + 6\,\mathrm{H_2O} \rightarrow \mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2}$; besides this, plants also respire all the time.

## Drugače: Z analogijo

Imagine a chloroplast as a company with two departments and a stock of rechargeable batteries.

- **The thylakoids are a solar power station.** Light on the roof drives the charging of batteries: empty ADP and $\mathrm{NADP^+}$ become full ATP and NADPH. To charge NADPH the power station needs electrons, which it gets from water. Oxygen is its “exhaust gas”.
- **The stroma is a factory.** With full batteries it assembles sugar from $\mathrm{CO_2}$, which is delivered from the air. It sends the empty batteries back for charging.
- **Night.** The power station stops, the factory works on for a while with the last full batteries, and then it stops too.

The comparison has its limits: real batteries wear out, whereas ATP and NADPH can be charged and discharged countless times.

## Drugače: Iz vsakdanjega življenja

- **Bubbles in an aquarium.** In sunlight a water plant gives off tiny bubbles of oxygen. When you darken the aquarium, there are fewer and fewer of them.
- **Autumn leaves.** When a tree breaks down its chlorophyll before winter, the yellow and orange carotenoids become visible.
- **A greenhouse.** Gardeners sometimes add $\mathrm{CO_2}$ to greenhouses with tomatoes. Rubisco then fixes it faster and there are more fruits.
- **A pale pot plant.** A plant in a dark hallway grows long and pale. Without light it does not make enough chlorophyll and sugar.

## Preveri se

? Which of the following does **not** take place on the thylakoid membrane?
- chlorophyll absorbs light
~ The pigments are embedded in the thylakoid membrane itself; that is where light is captured.
- water is split and oxygen is released
~ The splitting of water is part of the light reactions on the thylakoids. This is how chlorophyll gets new electrons.
- ATP and NADPH are formed
~ Both are formed in the light reactions on the thylakoid membrane.
+ rubisco fixes $\mathrm{CO_2}$ into sugar
> The fixing of $\mathrm{CO_2}$ by rubisco is part of the Calvin cycle, which takes place in the stroma. The other three statements describe the light reactions.

? We move a plant from a sunny shelf into complete darkness. What happens?
- Only the fixing of $\mathrm{CO_2}$ stops; the light reactions carry on.
~ It is precisely the light reactions that need light, so they stop first.
+ The light reactions stop immediately, the fixing of $\mathrm{CO_2}$ soon afterwards, when ATP and NADPH run out.
- The light reactions stop, but the Calvin cycle runs all night, because it is a “dark reaction”.
~ The Calvin cycle needs ATP and NADPH from the light reactions. When they run out, it stops.
- The plant also stops respiring.
~ Respiration in the mitochondria does not need light and carries on, even in the dark.
> Without light there is no new ATP and NADPH. The Calvin cycle uses up what is left and stops, while respiration carries on.

? Luka explains photosynthesis in four steps. Which step is wrong? (1) Chlorophyll absorbs red and blue light. (2) The energy of light splits $\mathrm{CO_2}$ and oxygen is released. (3) ATP and NADPH are formed. (4) In the stroma $\mathrm{CO_2}$ is fixed into sugar.
- step (1)
~ This step is right: chlorophyll absorbs mainly red and blue light and reflects green.
+ step (2)
- step (3)
~ This step is right: ATP and NADPH are formed in the light reactions.
- step (4)
~ This step is right: in the stroma rubisco fixes $\mathrm{CO_2}$ in the Calvin cycle.
> It is water that is split, not $\mathrm{CO_2}$. The experiment with labelled oxygen shows that all the $\mathrm{O_2}$ released comes from water.

? The Calvin cycle in a cell uses $72$ NADPH. How many molecules of $\mathrm{CO_2}$ has it fixed in doing so, and how much glucose can be formed? (For one glucose: $6$ $\mathrm{CO_2}$, $18$ ATP, $12$ NADPH.)
- $72$ molecules of $\mathrm{CO_2}$, $12$ molecules of glucose
~ For each $\mathrm{CO_2}$ fixed the cycle uses two NADPH, not one: $12$ NADPH for $6$ $\mathrm{CO_2}$.
- $24$ molecules of $\mathrm{CO_2}$, $4$ molecules of glucose
~ You divided by $18$, which is the number of ATP per glucose. For NADPH it is $12$ per glucose.
+ $36$ molecules of $\mathrm{CO_2}$, $6$ molecules of glucose
- $6$ molecules of $\mathrm{CO_2}$, $6$ molecules of glucose
~ The number of glucoses is right, but each one has $6$ carbon atoms, so it needs $6$ molecules of $\mathrm{CO_2}$.
> $\dfrac{72}{12} = 6$ molecules of glucose, and for each one the cycle fixes $6$ $\mathrm{CO_2}$: $6 \cdot 6 = 36$ molecules.

? In 1960 David Latimer sealed a plant in a large glass bottle. He opened it only once, in 1972, to water it, and the plant lived on for decades. What allowed it to survive?
- In a sealed bottle it does not respire, so it does not use anything up.
~ A plant respires all the time. It uses oxygen and sugar and gives off $\mathrm{CO_2}$.
- It gets the matter for growth from the soil, so it does not need $\mathrm{CO_2}$.
~ It gets water and minerals from the ground, but the carbon for sugar from $\mathrm{CO_2}$ in the air.
+ Light supplies the energy, while $\mathrm{CO_2}$, oxygen and water cycle between photosynthesis and the respiration of the plant and of decomposers.
- It gets oxygen by splitting $\mathrm{CO_2}$ from the air.
~ In photosynthesis oxygen is formed from water, not from $\mathrm{CO_2}$.
> The substances in the bottle are cycled: respiration returns $\mathrm{CO_2}$ and water, and photosynthesis turns them into sugar and oxygen. Only light comes in from outside.

<<RACUN
kemija: 6 CO2 + 6 H2O -> C6H12O6 + 6 O2
vrednost: 264+108 | 180+192
vrednost: 18/6 | 3
vrednost: 18*3 | 54
vrednost: 12*3 | 36
vrednost: 120*120 | 14400
vrednost: 14.4*180/264 | 9.82
vrednost: 14.4*192/264 | 10.47
vrednost: 25000*4 | 100000
vrednost: 1*0.5*100 | 50
vrednost: 50*8 | 400
vrednost: 400*192/264 | 290.91
vrednost: 72/12 | 6
vrednost: 6*6 | 36
vrednost: 72/18 | 4
>>

:::simboli
N_{\mathrm{CO_2}} | number of $\mathrm{CO_2}$ molecules fixed | | – |
N_\mathrm{g} | number of glucose molecules | N_\mathrm{g} = \frac{N_{\mathrm{CO_2}}}{6} | – |
N_\mathrm{ATP} | number of ATP molecules used | N_\mathrm{ATP} = 18 \cdot N_\mathrm{g} | – | in the Calvin cycle
N_\mathrm{NADPH} | number of NADPH molecules used | N_\mathrm{NADPH} = 12 \cdot N_\mathrm{g} | – | in the Calvin cycle
m_{\mathrm{CO_2}} | mass of carbon dioxide | | kg | in Example 3, in tonnes
m_\mathrm{g} | mass of glucose | m_\mathrm{g} = m_{\mathrm{CO_2}} \cdot \frac{180}{264} | kg |
m_{\mathrm{O_2}} | mass of oxygen released | m_{\mathrm{O_2}} = m_{\mathrm{CO_2}} \cdot \frac{192}{264} | kg | in Example 3, in tonnes
a_\mathrm{z}, b_\mathrm{z} | side lengths of the forest on the map | | cm |
a, b | real side lengths of the forest | a = 25\,000 \cdot a_\mathrm{z} | cm | converted to km in the example
P | area of the forest | P = a \cdot b | km^2 | $1\,\text{km}^2 = 100\,\text{ha}$
:::
