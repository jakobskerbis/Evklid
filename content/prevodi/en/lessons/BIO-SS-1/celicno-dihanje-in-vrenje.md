---
izvirnik: 91ed63c87193
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the International Space Station each astronaut uses around $0.84\,\text{kg}$ of oxygen a day. Some of it is brought from Earth, some is obtained from water by the equipment on board. Without a constant supply the crew would soon run out of oxygen.

You notice this in yourself too. When you run $400\,\text{m}$ in just over a minute in PE, your heart beats more than $180$ times a minute, your thighs start to burn, and afterwards you breathe deeply for a few more minutes. When you walk around the same track, none of this happens.

Where does all this oxygen go? And how does a muscle keep working at all when the blood does not bring it oxygen fast enough? The answer is two pathways for breaking down glucose: **cellular respiration**, which needs oxygen, and **fermentation**, which does not. Both pathways give the cell ATP, which you know as an energy carrier, but in very different amounts.

## Razlaga

**Burning and respiration: the same equation, a different route.** A piece of sugar on a spoon over a flame catches fire. It turns into carbon dioxide and water, and the energy is released all at once, as heat and light. In your cells glucose breaks down into the same substances:

$$\mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2} \rightarrow 6\,\mathrm{CO_2} + 6\,\mathrm{H_2O}$$

The difference is in the route. In a cell the breakdown runs in more than twenty small steps. Each step is controlled by its own enzyme, at $37\,^\circ\text{C}$ and without a flame. About a third of the energy is captured in ATP; the rest becomes heat, which maintains body temperature. This kind of breakdown using oxygen is called **cellular respiration** or **aerobic respiration**.

From the masses of the atoms we can calculate how much of each substance takes part: $180\,\text{g}$ of glucose uses $192\,\text{g}$ of oxygen, and $264\,\text{g}$ of carbon dioxide and $108\,\text{g}$ of water are formed. On the left the total is $180 + 192 = 372\,\text{g}$, on the right $264 + 108 = 372\,\text{g}$: mass is conserved.

:::premisli
The carbon atom in the $\mathrm{CO_2}$ you breathe out: does it come from the oxygen you breathed in or from glucose?
---
From glucose. A molecule of $\mathrm{O_2}$ contains no carbon at all. The oxygen from the air ends up in water, and the carbon from food in the $\mathrm{CO_2}$ you breathe out.
:::

**Stage 1: glycolysis, in the cytoplasm.** Glucose has a chain of six carbon atoms. **Glycolysis** splits it in the cytoplasm into two molecules of **pyruvate**, each with three carbon atoms. In doing so the cell first invests $2$ ATP and then gains $4$ ATP, so the net gain is $2$ ATP. Glucose also gives up hydrogen in the process. It is accepted by the carrier $\mathrm{NAD^+}$, which becomes $\mathrm{NADH}$. Glycolysis does not need oxygen. It takes place in almost all cells, including bacteria.

**Where the pathways part.** Glycolysis is the same for respiration and for fermentation. What happens to the pyruvate depends on whether there is enough oxygen in the cell.

**With oxygen: into the mitochondrion.** Pyruvate enters the mitochondrion. In the **matrix**, the interior of the mitochondrion, the **Krebs cycle** breaks it down to $\mathrm{CO_2}$. This is the carbon dioxide you breathe out. The hydrogen that is split off is again accepted by $\mathrm{NAD^+}$, forming $\mathrm{NADH}$.

The real “power station” is on the **inner membrane**. This is folded into many folds, **cristae**, so it has a large surface area within a small mitochondrion. On it lies the **respiratory chain**: $\mathrm{NADH}$ gives up its hydrogen, and its energy drives the enzyme **ATP synthase**, which assembles ATP from ADP and phosphate. At the end of the chain the hydrogen combines with oxygen to form water. **So oxygen is the final acceptor of hydrogen.** Without it the chain stops, like a conveyor belt from which nobody is taking the products.

The total yield of respiration is **around $30$ ATP per molecule of glucose**: $2$ from glycolysis, $2$ from the Krebs cycle, the rest from the respiratory chain. Older textbooks give $36$ to $38$; today we know that the realistic figure is somewhat lower.

**Without oxygen: fermentation, we stay in the cytoplasm.** A cell has only a little $\mathrm{NAD^+}$. When all of it has turned into $\mathrm{NADH}$, glycolysis has nowhere to pass its hydrogen and stops. **Fermentation** solves this: pyruvate itself accepts the hydrogen from $\mathrm{NADH}$, and $\mathrm{NAD^+}$ is free again. Depending on the organism, one of two things is formed:

- **lactic acid fermentation**: pyruvate becomes **lactic acid** (lactate). This is what muscles do in a sprint, and bacteria in yoghurt or sauerkraut.
- **alcoholic fermentation**: pyruvate breaks down into **ethanol** and $\mathrm{CO_2}$. This is what yeast does in dough, wine and beer.

The overall equations, first for lactic acid fermentation, then for alcoholic fermentation:

$$\mathrm{C_6H_{12}O_6} \rightarrow 2\,\mathrm{C_3H_6O_3}$$

$$\mathrm{C_6H_{12}O_6} \rightarrow 2\,\mathrm{C_2H_5OH} + 2\,\mathrm{CO_2}$$

In alcoholic fermentation, $180\,\text{g}$ of glucose gives $92\,\text{g}$ of ethanol and $88\,\text{g}$ of $\mathrm{CO_2}$. The step from pyruvate to ethanol gives no ATP. The whole gain is the $2$ ATP from glycolysis.

| | Respiration | Lactic acid fermentation | Alcoholic fermentation |
|---|---|---|---|
| Oxygen | needed | not needed | not needed |
| Where | cytoplasm, mitochondrion | cytoplasm | cytoplasm |
| Products | $\mathrm{CO_2}$, water | lactic acid | ethanol, $\mathrm{CO_2}$ |
| ATP per glucose | around $30$ | $2$ | $2$ |

In the simulation below (“Glycolysis, respiration and fermentation”) you sort statements among four processes. Start with the card “only 2 ATP per molecule of glucose, without oxygen”. Notice that it belongs to glycolysis, not to fermentation: fermentation itself makes no ATP, it only allows glycolysis to keep going.

:::premisli
Yeast in a closed bottle of sugar solution first uses up all the oxygen. Predict what then happens to its sugar consumption if the yeast is to keep getting the same amount of ATP.
---
Sugar consumption rises sharply, about $15$ times ($30 : 2$), because each glucose now yields only $2$ ATP. Ethanol starts to build up in the solution, while $\mathrm{CO_2}$ continues to be produced.
:::

The same happens in your thighs over $400\,\text{m}$. The muscles use ATP faster than the blood brings oxygen, so some of the pyruvate becomes lactic acid. After the run the liver uses oxygen to convert it back into glucose, which is why you are out of breath for a few more minutes.

## Rešeni primeri

### Example 1: a sprint without oxygen

During the last metres of a sprint a muscle cell breaks down $120$ molecules of glucose by lactic acid fermentation. How much ATP does it gain, and how many molecules of lactic acid are formed?

**Podatki:** $N_\mathrm{g} = 120$ molecules of glucose, lactic acid fermentation: $2$ ATP and $2$ molecules of lactic acid per glucose
**Iščemo:** the number of ATP molecules $N_\mathrm{ATP}$ and the number of lactic acid molecules

:::formula
$N_\mathrm{ATP} = 2 \cdot N_\mathrm{g}$
:::

**Rešitev:**

1. Each glucose gives a net $2$ ATP in glycolysis; the second step of fermentation adds no ATP: $N_\mathrm{ATP} = 2 \cdot 120 = 240$.
2. Each glucose gives two pyruvates, and each of them becomes one lactic acid: $2 \cdot 120 = 240$ molecules.
3. Answer: the cell gains $240$ ATP, and $240$ molecules of lactic acid are formed.

### Example 2: oxygen on the space station

An astronaut uses $0.84\,\text{kg}$ of oxygen a day. Suppose that it is used to break down glucose only. How much glucose is broken down in this way, and how much $\mathrm{CO_2}$ must the equipment on the station remove from the air every day?

**Podatki:** $m_{\mathrm{O_2}} = 0.84\,\text{kg}$ per day; in respiration $180\,\text{g}$ of glucose uses $192\,\text{g}$ of oxygen and gives $264\,\text{g}$ of $\mathrm{CO_2}$
**Iščemo:** the masses $m_\mathrm{g}$ and $m_{\mathrm{CO_2}}$ per day

:::formula
The masses are in a constant ratio: $m_\mathrm{g} = m_{\mathrm{O_2}} \cdot \dfrac{180}{192}$ and $m_{\mathrm{CO_2}} = m_{\mathrm{O_2}} \cdot \dfrac{264}{192}$
:::

**Rešitev:**

1. The equation for respiration holds for any amount, so the masses are proportional.
2. Glucose: $m_\mathrm{g} = 0.84 \cdot \dfrac{180}{192} = 0.7875\,\text{kg}$, around $0.79\,\text{kg}$.
3. Carbon dioxide: $m_{\mathrm{CO_2}} = 0.84 \cdot \dfrac{264}{192} = 1.155\,\text{kg}$, around $1.2\,\text{kg}$.
4. Answer: the astronaut breaks down around $0.79\,\text{kg}$ of glucose, and the equipment must remove around $1.2\,\text{kg}$ of $\mathrm{CO_2}$ a day. The measured value is slightly lower, around $1\,\text{kg}$, because besides glucose the body also breaks down fats.

### Example 3: how many times more sugar

In the next second a cell needs $900$ molecules of ATP. How many molecules of glucose does it use if it has enough oxygen, and how many if it does not? How many times more glucose does it use without oxygen?

**Podatki:** $N_\mathrm{ATP} = 900$; by respiration around $30$ ATP per glucose, by fermentation $2$ ATP per glucose
**Iščemo:** $N_\mathrm{g}$ in both cases and the ratio between them

:::formula
$N_\mathrm{g} = \dfrac{N_\mathrm{ATP}}{\text{ATP per glucose}}$
:::

**Rešitev:**

1. By respiration: $N_\mathrm{g} = \dfrac{900}{30} = 30$ molecules of glucose.
2. Without oxygen each glucose gives only $2$ ATP. Calculate this step and the ratio yourself, then check:

:::premisli
How much glucose does the cell use by fermentation, and how many times more is this than by respiration?
---
$N_\mathrm{g} = \dfrac{900}{2} = 450$ molecules of glucose. This is $\dfrac{450}{30} = 15$ times more. That is why yeast in dough quickly eats up the sugar, and why muscles quickly exhaust their store in a sprint.
:::

## Pogoste napake

- **“Cellular respiration is breathing with the lungs.”** The lungs only exchange gases: the blood brings oxygen to the cells and carries $\mathrm{CO_2}$ away. Cellular respiration is the breakdown of glucose in every cell, mostly in the mitochondria.
- **“In respiration oxygen turns into $\mathrm{CO_2}$.”** There is no carbon in oxygen, so $\mathrm{CO_2}$ cannot be formed from it. The carbon comes from glucose, while the oxygen becomes water at the end of the respiratory chain.
- **“In fermentation ATP is formed when pyruvate becomes lactic acid or ethanol.”** This step gives no ATP. All $2$ ATP are formed in glycolysis; fermentation only regenerates $\mathrm{NAD^+}$ so that glycolysis does not come to a halt.
- **“Glycolysis takes place in the mitochondrion.”** Glycolysis runs in the cytoplasm and is therefore possible even in bacteria, which have no mitochondria. Only pyruvate enters the mitochondrion.
- **“Plants do not respire because they have photosynthesis.”** Almost all eukaryotic cells have mitochondria, including plant cells. A plant respires all the time, day and night.

## Povzetek

- Cellular (aerobic) respiration: $\mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2} \rightarrow 6\,\mathrm{CO_2} + 6\,\mathrm{H_2O}$, in steps with enzymes, around $30$ ATP per glucose.
- Glycolysis in the cytoplasm: glucose → $2$ pyruvate, net $2$ ATP and $\mathrm{NADH}$, without oxygen.
- In the mitochondrion: the Krebs cycle in the matrix releases $\mathrm{CO_2}$; the respiratory chain on the inner membrane makes most of the ATP, oxygen accepts hydrogen and water is formed.
- Fermentation without oxygen regenerates $\mathrm{NAD^+}$: lactic acid fermentation (muscles, yoghurt) gives lactic acid, alcoholic fermentation (yeast) gives ethanol and $\mathrm{CO_2}$. Only $2$ ATP per glucose.
- The carbon in the $\mathrm{CO_2}$ we breathe out comes from glucose; the oxygen from the air ends up in water.

## Drugače: Na sliki

Follow the path of one molecule of glucose from top to bottom. The important part is the fork below pyruvate.

:::risba skica
opis: The path of glucose in a cell. At the top is glucose with 6 carbon atoms. A downward arrow represents glycolysis, which gives 2 ATP. This produces 2 pyruvates with 3 carbon atoms. From here one arrow goes left, with oxygen, into a box labelled mitochondrion: CO₂ and water are formed and around 28 more ATP. The other arrow goes right, without oxygen, into a box labelled fermentation: lactic acid or ethanol and CO₂ are formed, with 0 additional ATP.
območje: 0; 0 .. 10; 8
enota: 30
napis: 5; 7,5 | glucose (6 C) | sredina | debelo
puščica: 5; 7 -> 5; 5,9
napis: 5,2; 6,45 | glycolysis: 2 ATP | desno
napis: 5; 5,4 | 2 pyruvate (3 C) | sredina | debelo
puščica: 4,4; 5 -> 2,5; 3,7
napis: 3,2; 4,6 | with oxygen | levo
puščica: 5,6; 5 -> 7,5; 3,7
napis: 6,8; 4,6 | without oxygen | desno
pravokotnik: 0,3; 1,1 .. 4,7; 3,6 | modra
napis: 2,5; 3,1 | mitochondrion | sredina | modra
napis: 2,5; 2,3 | CO_2 + H_2O | sredina
napis: 2,5; 1,5 | + around 28 ATP | sredina
pravokotnik: 5,3; 0,3 .. 9,7; 3,6 | oranžna
napis: 7,5; 3,1 | fermentation | sredina | oranžna
napis: 7,5; 2,3 | lactic acid | sredina
napis: 7,5; 1,5 | or ethanol + CO_2 | sredina
napis: 7,5; 0,7 | + 0 ATP | sredina
:::

The left path is long but profitable, the right one short but poor. Both begin with the same arrow, glycolysis. That is why a cell can switch between them when the oxygen supply changes.

## Drugače: Iz vsakdanjega življenja

- **Leavened dough.** Yeast breaks down the sugar from the flour. $\mathrm{CO_2}$ puffs up the dough, and the ethanol evaporates during baking. That is why bread is not alcoholic, yet the dough rises.
- **Yoghurt and sauerkraut.** Lactic acid bacteria make lactic acid. This lowers the pH, so most other bacteria cannot reproduce and the food does not go off.
- **Sprint and marathon.** Over $400\,\text{m}$ the muscles partly switch to fermentation: a lot of power for a short time, then a burning feeling. A marathon runner runs more slowly in order to stay with respiration. This gives $15$ times more ATP from each glucose, and the runner can keep going for several hours.
- **Wine.** Grape must in a closed barrel bubbles because of $\mathrm{CO_2}$. As the yeast has no oxygen, ethanol builds up in the must.

## Preveri se

? Which assignment of locations is correct?
- glycolysis: mitochondrion; Krebs cycle: matrix; respiratory chain: inner membrane
~ Glycolysis runs in the cytoplasm, even in bacteria, which have no mitochondria. Only pyruvate enters the mitochondrion.
+ glycolysis: cytoplasm; Krebs cycle: matrix; respiratory chain: inner membrane
- glycolysis: cytoplasm; Krebs cycle: inner membrane; respiratory chain: matrix
~ You swapped the locations. The respiratory chain needs a membrane with a large surface area, so it lies on the folded inner membrane.
- all three stages: mitochondrion
~ Only the Krebs cycle and the respiratory chain need the mitochondrion. Glycolysis is in the cytoplasm.
> Glycolysis in the cytoplasm splits glucose, the Krebs cycle in the matrix releases $\mathrm{CO_2}$, and the respiratory chain on the inner membrane makes most of the ATP.

? Why does yeast without oxygen convert pyruvate into ethanol, even though it gains no ATP from this?
- Because most of the ATP is formed in this step.
~ This step gives no ATP. The whole gain from fermentation is the $2$ ATP from glycolysis.
+ To regenerate $\mathrm{NAD^+}$, otherwise glycolysis would stop.
- Because it needs ethanol as food.
~ Ethanol is a waste product that yeast excretes. If too much of it builds up, it even poisons the yeast.
- Because ethanol gives oxygen for the respiratory chain.
~ Ethanol does not release oxygen. The oxygen would have to come from the surroundings, but there is none here.
> Glycolysis needs $\mathrm{NAD^+}$ to accept hydrogen. When pyruvate takes over the hydrogen from $\mathrm{NADH}$, $\mathrm{NAD^+}$ is free again and glycolysis carries on.

? A cell uses around $10$ million ATP per second. Estimate how many molecules of glucose it breaks down per second if it has enough oxygen.
- around $5$ million
~ You get this if you use $2$ ATP per glucose, as in fermentation. With oxygen the cell gains around $30$ ATP.
+ around $300\,000$
- around $300$ million
~ You multiplied by $30$ instead of dividing. Because each glucose gives a lot of ATP, you need less glucose than ATP.
- around $30$
~ The number is far too small. You lost some zeros when dividing $10\,000\,000 : 30$.
> $\dfrac{10\,000\,000}{30} \approx 330\,000$, that is, around $300\,000$ molecules of glucose per second.

? The yeast in a dough produced $4.4\,\text{g}$ of $\mathrm{CO_2}$ by alcoholic fermentation. How much glucose did it break down? ($180\,\text{g}$ of glucose gives $92\,\text{g}$ of ethanol and $88\,\text{g}$ of $\mathrm{CO_2}$.)
- $3\,\text{g}$
~ You used the ratio from respiration ($180\,\text{g}$ of glucose : $264\,\text{g}$ of $\mathrm{CO_2}$). Without oxygen the equation for fermentation applies.
- $2.2\,\text{g}$
~ You turned the ratio upside down. There is more glucose than $\mathrm{CO_2}$, because ethanol is formed from it too.
+ $9\,\text{g}$
- $4.4\,\text{g}$
~ The mass of glucose is not equal to the mass of $\mathrm{CO_2}$: part of the glucose ends up in ethanol.
> From the equation for fermentation: $4.4\,\text{g} \cdot \dfrac{180}{88} = 9\,\text{g}$ of glucose. At the same time $4.6\,\text{g}$ of ethanol was formed as well.

? The crucian carp, a relative of the common carp, survives the winter under a frozen pond, where there is almost no oxygen for several weeks. During this time its muscles make ethanol, which it excretes through its gills. What is taking place in these muscles?
- aerobic respiration in the mitochondria
~ Without oxygen the respiratory chain stops, because oxygen accepts hydrogen at its end.
- lactic acid fermentation, as in human muscle
~ That produces lactic acid, not ethanol. The product tells you which fermentation is taking place.
+ glycolysis and alcoholic fermentation, $2$ ATP per glucose
- photosynthesis, which gives oxygen for respiration
~ Animal cells have no chloroplasts, and under the ice there is also too little light for photosynthesis.
> Ethanol (and $\mathrm{CO_2}$) is formed in alcoholic fermentation. This is how the muscles of the crucian carp regenerate $\mathrm{NAD^+}$ and gain $2$ ATP per glucose from glycolysis.

<<RACUN
kemija: C6H12O6 + 6 O2 -> 6 CO2 + 6 H2O
kemija: C6H12O6 -> 2 C3H6O3
kemija: C6H12O6 -> 2 C2H5OH + 2 CO2
vrednost: 6*12+12*1+6*16 | 180
vrednost: 180+192 | 264+108
vrednost: 2*120 | 240
vrednost: 0.84*180/192 | 0.7875
vrednost: 0.84*264/192 | 1.155
vrednost: 900/30 | 30
vrednost: 900/2 | 450
vrednost: 450/30 | 15
vrednost: 10000000/30 | 333333.33
vrednost: 4.4*180/88 | 9
vrednost: 4.4*92/88 | 4.6
>>

:::simboli
N_\mathrm{g} | number of glucose molecules | | – |
N_\mathrm{ATP} | number of ATP molecules | | – |
m_{\mathrm{O_2}} | mass of oxygen used | | kg | per day
m_\mathrm{g} | mass of glucose broken down | m_\mathrm{g} = m_{\mathrm{O_2}} \cdot \frac{180}{192} | kg | in respiration
m_{\mathrm{CO_2}} | mass of carbon dioxide formed | m_{\mathrm{CO_2}} = m_{\mathrm{O_2}} \cdot \frac{264}{192} | kg | in respiration
:::
