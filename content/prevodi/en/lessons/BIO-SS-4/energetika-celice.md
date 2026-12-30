---
izvirnik: ed2d5f7cf9b3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Why does an LED lamp for growing basil glow purple rather than white? It emits mainly blue and red light and only a little green. The buyer would have to pay for green light, but the plant would use little of it. And a second question: how does a sandwich costing $3$ euros give you enough energy to cycle $20\,\mathrm{km}$ in the afternoon?

Both questions lead to the same place: where does a cell get ATP, the currency with which it pays for all its work? In muscle and in a leaf it is made by the same machine, **ATP synthase**. It is driven by protons flowing through a membrane. In your muscles it sits in the membrane of the mitochondrion, in a basil leaf in the membrane of the chloroplast.

The same path of electrons along the membrane and protons through it also explains why we breathe oxygen, and when it pays a gardener to buy more light and when more $\mathrm{CO_2}$.

## Razlaga

### Wrong idea 1: “Energy from food goes straight into ATP”

It seems logical: glucose has energy, and the cell pours it into ATP. In glycolysis and the Krebs cycle some ATP is indeed made directly. But the cell makes the great majority of its ATP indirectly, in three steps:

1. **Electron transport.** Electrons from the breakdown of food are delivered by NADH and $\mathrm{FADH_2}$. The electrons travel along a chain of proteins in the inner membrane of the mitochondrion and give up some energy at each step. At the end they are accepted by oxygen, which combines with $\mathrm{H^+}$ to form water. That is why we breathe.
2. **Proton gradient.** The proteins of the chain use this energy to pump protons ($\mathrm{H^+}$) from the matrix (the interior of the mitochondrion) into the intermembrane space (between the inner and outer membranes). There is now more $\mathrm{H^+}$ on one side of the membrane than on the other.
3. **ATP synthase.** Protons flow down the gradient back into the matrix through ATP synthase. Part of this protein spins like a turbine in a hydroelectric power station and assembles ATP from ADP and phosphate.

So in between, the energy is stored as a difference in $\mathrm{H^+}$ concentration, much like water behind a dam.

How do we know that the gradient really is the intermediate step? In 1966 André Jagendorf and Ernest Uribe soaked thylakoids (the inner membranes of the chloroplast) in an acidic solution at pH 4 so that they filled with protons. Then, in the dark, they transferred them to a solution at pH 8 containing ADP and phosphate. The thylakoids made ATP without light and without electron transport. The gradient was enough.

:::premisli
Would the thylakoids in this experiment make ATP if they were transferred from the pH 4 solution to another solution at pH 4? Make a prediction and justify it.
---
No. Without a difference in $\mathrm{H^+}$ concentration between the interior and the surroundings, the protons have nowhere to flow, so ATP synthase does not spin. It is the difference that matters, not the acidity itself. This part of the experiment makes a good control group.
:::

### Wrong idea 2: “Plants have chloroplasts instead of mitochondria”

A plant cell has both. The chloroplast uses light to make ATP and NADPH, which it spends on fixing $\mathrm{CO_2}$ into sugar. The mitochondrion breaks this sugar down whenever the cell needs ATP, at night too. The two organelles work on the same principle. In the chloroplast the **lumen** is the space inside the thylakoid, and the **stroma** is the fluid around the thylakoids:

| | mitochondrion | chloroplast |
|---|---|---|
| energy source | electrons from food | light excites chlorophyll electrons |
| $\mathrm{H^+}$ accumulate | in the intermembrane space | in the thylakoid lumen |
| ATP is made | in the matrix | in the stroma |
| final electron acceptor | $\mathrm{O_2}$ (water forms) | $\mathrm{NADP^+}$ (NADPH forms) |

In the chloroplast, light excites a chlorophyll electron in a photosystem (a cluster of chlorophyll and proteins in the thylakoid membrane). The gap is filled by an electron from water: the water splits, oxygen is released and the protons stay in the lumen. The excited electrons travel along a chain in the thylakoid membrane that pumps even more $\mathrm{H^+}$ into the lumen. In the light the lumen has a pH of about 5 and the stroma about 8. Protons flow from the lumen through ATP synthase into the stroma, where the Calvin cycle uses the ATP.

One full turn of ATP synthase gives 3 ATP. In the spinach chloroplast the rotating ring has 14 subunits, so one turn needs 14 protons, one for each subunit. It makes more than a hundred such turns per second.

In the simulation below, “3D: Thylakoid membrane and ATP synthase”, use “Next” to go to ATP synthase. Watch on which side of the membrane there is more $\mathrm{H^+}$ and in which direction they flow.

### Wrong idea 3: “A leaf uses green light the most, since it is green”

Quite the opposite. A leaf is green because it reflects and transmits green light more than other colours, and it is this light that reaches our eyes. An **absorption spectrum** shows how much light of each wavelength a pigment absorbs. Chlorophyll a absorbs blue light (around $430\,\mathrm{nm}$) and red light (around $660\,\mathrm{nm}$) the most:

:::risba stolpci
opis: Approximate absorption of light by chlorophyll a at six wavelengths: 430 nm (blue) 100 %, 480 nm 5 %, 550 nm (green) 4 %, 620 nm 20 %, 660 nm (red) 80 %, 720 nm 2 %. The bars at blue and red are tall; the one at green is very low.
os: absorption (%)
korak: 20
stolpec: 430 nm | 100
stolpec: 480 nm | 5
stolpec: 550 nm | 4
stolpec: 620 nm | 20
stolpec: 660 nm | 80
stolpec: 720 nm | 2
:::

That is why grow lamps have mostly blue and red diodes. Carotenoids, the yellow and orange pigments, also absorb blue-green light and pass the energy on to chlorophyll.

:::premisli
You illuminate a plant only with green light at $550\,\mathrm{nm}$, just as brightly as before with red. What do you predict for the rate of photosynthesis, and why?
---
Photosynthesis will be slower. Chlorophyll absorbs green light the least, so there are fewer excited electrons, fewer $\mathrm{H^+}$ pumped, and less ATP and NADPH. But it does not stop: a whole leaf has several layers of cells and accessory pigments, so it still absorbs a considerable share of the green light and photosynthesis goes on, only more slowly than in red light.
:::

### Wrong idea 4: “More light always means faster photosynthesis”

Photosynthesis needs light, $\mathrm{CO_2}$ and a suitable temperature for the enzymes of the Calvin cycle all at the same time. The rate is set by the factor that is scarcest relative to what is needed: the **limiting factor**. If $\mathrm{CO_2}$ is in short supply, extra light does not help, because the Calvin cycle cannot fix more carbon. That is why gardeners supply $\mathrm{CO_2}$ to greenhouses (air contains about $420\,\mathrm{ppm}$ of it, that is $420$ particles per million; in a greenhouse up to about $1000\,\mathrm{ppm}$), but only when there is enough light.

You can calculate the percentage by which the rate has changed from the rate before ($v_1$) and after ($v_2$):

$$p = \frac{v_2 - v_1}{v_1} \cdot 100\,\%$$

### C3 and CAM: when to open the stomata

Most plants (wheat, beans, basil) are **C3 plants**. The enzyme RuBisCO fixes $\mathrm{CO_2}$ during the day; the first stable product has three carbon atoms, hence the name. The stomata have to be open during the day, so C3 plants lose a lot of water in the heat.

**CAM plants** (cacti, pineapple, stonecrops) open their stomata at night, when it is cooler and more humid. They fix $\mathrm{CO_2}$ into malic acid and store it in the vacuole. During the day their stomata are closed; they release $\mathrm{CO_2}$ from the acid, and the Calvin cycle fixes it into sugar using ATP and NADPH from the light reactions. In this way they lose roughly ten times less water for the same amount of $\mathrm{CO_2}$ fixed.

## Rešeni primeri

### Example 1 (easier): how many more protons are in the lumen

In the light the thylakoid lumen has pH $5$ and the stroma pH $8$. How many times higher is the $\mathrm{H^+}$ concentration in the lumen than in the stroma?

**Podatki:** $\mathrm{pH_l} = 5$ (lumen), $\mathrm{pH_s} = 8$ (stroma)
**Iščemo:** the ratio of concentrations $k$

:::formula
$[\mathrm{H^+}] = 10^{-\mathrm{pH}}\,\mathrm{mol/L}$, so $k = 10^{\mathrm{pH_s} - \mathrm{pH_l}}$
:::

**Rešitev:**

1. Lumen: $[\mathrm{H^+}] = 10^{-5}\,\mathrm{mol/L}$; stroma: $[\mathrm{H^+}] = 10^{-8}\,\mathrm{mol/L}$.
2. Difference: $\Delta \mathrm{pH} = 8 - 5 = 3$. A lower pH means more $\mathrm{H^+}$, so there are more protons in the lumen.
3. $k = 10^{3} = 1000$, because each pH unit means a tenfold difference in concentration.
4. Answer: the $\mathrm{H^+}$ concentration in the lumen is $1000$ times higher than in the stroma.

### Example 2: the exchange rate of ATP synthase

ATP synthase in the chloroplast works like a currency exchange: for one turn it takes in $14$ protons and pays out $3$ ATP. How many protons does one ATP “cost”? How many protons must flow through ATP synthase to make $30$ ATP?

**Podatki:** $14$ protons per turn, $3$ ATP per turn, $N_{\mathrm{ATP}} = 30$
**Iščemo:** the number of protons per ATP and the total number of protons $N_{\mathrm{H}}$

:::formula
$N_{\mathrm{H}} = \dfrac{14}{3} \cdot N_{\mathrm{ATP}}$
:::

**Rešitev:**

1. The price of one ATP: $\dfrac{14}{3} \approx 4.67$ protons, because one turn gives three ATP.
2. For $30$ ATP: $N_{\mathrm{H}} = \dfrac{14}{3} \cdot 30 = 140$.
3. Check using turns: $\dfrac{30}{3} = 10$ turns, each with $14$ protons, $10 \cdot 14 = 140$.
4. Answer: one ATP costs approximately $4.67$ protons; for $30$ ATP, $140$ protons must flow through ATP synthase.

### Example 3 (harder): what should the gardener buy

A gardener grows tomatoes in a greenhouse. He measured the rate of photosynthesis (release of oxygen in relative units) at two light intensities and two $\mathrm{CO_2}$ concentrations:

| light | $400\,\mathrm{ppm}$ $\mathrm{CO_2}$ | $800\,\mathrm{ppm}$ $\mathrm{CO_2}$ |
|---|---|---|
| dim (no lamps) | 10 | 10 |
| bright (with lamps) | 16 | 22 |

At the moment he has dim light and $400\,\mathrm{ppm}$ $\mathrm{CO_2}$. This year he has money for only one investment: lamps or cylinders of $\mathrm{CO_2}$. What should he buy, and by what percentage does the rate increase? What should he buy next year, when he already has the lamps?

**Podatki:** starting point: dim light and $400\,\mathrm{ppm}$ $\mathrm{CO_2}$; rates from the table: dim light $10$ (at $400\,\mathrm{ppm}$) and $10$ (at $800\,\mathrm{ppm}$), bright light $16$ (at $400\,\mathrm{ppm}$) and $22$ (at $800\,\mathrm{ppm}$)
**Iščemo:** the limiting factor this year and next year, and the relative increase $p$

:::formula
$p = \dfrac{v_2 - v_1}{v_1} \cdot 100\,\%$, where $v_1$ is the rate before the purchase and $v_2$ the rate after it
:::

**Rešitev:**

1. Only more $\mathrm{CO_2}$: the rate stays at $10$. In dim light the limiting factor is light, because the Calvin cycle does not have enough ATP and NADPH.
2. Only lamps: $p = \dfrac{16 - 10}{10} \cdot 100 = 60$, so $60\,\%$ faster. This year he should buy lamps.
3. With lamps there is enough light. Now $\mathrm{CO_2}$ is limiting, since adding it raises the rate from $16$ to $22$.
4. Calculate the relative increase in the second year yourself:

:::premisli
What is $p = \dfrac{22 - 16}{16} \cdot 100\,\%$?
---
$p = 37.5\,\%$. In the second year he should buy $\mathrm{CO_2}$. The increase is smaller than $60\,\%$ because it is calculated from a larger base ($16$ instead of $10$).
:::

## Pogoste napake

These misconceptions often appear in the Matura:

- **“The mitochondrion makes energy.”** Energy cannot be created. The mitochondrion converts the energy stored in food into the energy of ATP, and some is released as heat.
- **“ATP synthase pumps protons.”** They are pumped by the electron transport chain. ATP synthase lets protons back down the gradient and makes ATP as it does so: it is a turbine, not a pump.
- **“A leaf is green because it absorbs green light the most.”** We see the light that is reflected or transmitted. Chlorophyll absorbs green light the least.
- **“More light always speeds up photosynthesis.”** It helps only when light is the limiting factor. If $\mathrm{CO_2}$ is in short supply or it is too cold, extra lamps change nothing.
- **“CAM plants photosynthesise at night.”** At night they only fix $\mathrm{CO_2}$ into an acid. The Calvin cycle needs ATP and NADPH from the light reactions, so it runs during the day.

## Povzetek

- The mitochondrion and the chloroplast make ATP on the same principle: electron transport along a chain in the membrane → proton gradient → ATP synthase.
- In the mitochondrion electrons come from food and end up on oxygen (water); $\mathrm{H^+}$ accumulate in the intermembrane space, and ATP is made in the matrix.
- In the chloroplast light excites chlorophyll electrons and water splits (oxygen); $\mathrm{H^+}$ accumulate in the lumen (pH about 5), and ATP is made in the stroma (pH about 8).
- ATP synthase is a turbine: protons moving down the gradient make it spin; in the chloroplast $14$ protons per turn, $3$ ATP per turn.
- Chlorophyll absorbs mainly blue and red light and reflects green.
- The rate of photosynthesis is set by the limiting factor (light, $\mathrm{CO_2}$, temperature).
- C3 plants fix $\mathrm{CO_2}$ during the day; CAM plants open their stomata at night, store $\mathrm{CO_2}$ in an acid and save water.

## Drugače: Kot zgodba

A proton was born in the morning, when a ray of sunlight struck a basil leaf. A water molecule in a thylakoid gave two electrons to chlorophyll, and what was left of it was oxygen and two protons. Our proton stayed in the lumen, the narrow space inside the thylakoid.

It was crowded in there. The electrons ran on along the membrane, and the chains of proteins carried more and more protons into the lumen. Soon there were a thousand times more of them than outside, in the stroma. They were all pushing to get out, but the membrane would not let them through. The only door was ATP synthase.

Together with thirteen others, our proton squeezed through the rotating ring. The ring made one full turn, and on the other side three molecules of ATP were made. The proton landed in the stroma, where the Calvin cycle immediately used the ATP to build sugar.

In the evening a mitochondrion in the same cell broke down some of this sugar and pumped protons across its own membrane. The story repeated itself, except that at the end it was oxygen that picked up the electrons.

## Drugače: Korak za korakom s številkami

Follow the numbers for one ATP synthase in a chloroplast in the light:

1. Difference in pH: $8 - 5 = 3$, so there is $10^3 = 1000$ times more $\mathrm{H^+}$ in the lumen than in the stroma.
2. One turn: $14$ protons through the ring, $3$ ATP are made.
3. Say it turns $100$ times per second: $100 \cdot 14 = 1400$ protons per second.
4. ATP per second: $100 \cdot 3 = 300$.
5. In one hour: $300 \cdot 3600 = 1080000$ ATP from a single ATP synthase.

If the gradient disappears (for example in the dark), the ring stops and all these numbers fall to zero.

## Preveri se

? The packaging of a plant lamp says that it is “matched to the absorption spectrum of chlorophyll”. What is an absorption spectrum?
- The colours that a leaf reflects and that we therefore see.
~ It is just the opposite: we see reflected light, but the pigment has not absorbed it.
+ A display of how much light of each wavelength a pigment absorbs.
- A display of how much ATP is made in a leaf at each colour of light.
~ The spectrum measures the absorption of light by the pigment, not the yield of ATP.
> Chlorophyll a has absorption peaks in blue light (around $430\,\mathrm{nm}$) and red light (around $660\,\mathrm{nm}$), so the lamp emits mainly these two colours.

? At a constant $\mathrm{CO_2}$ concentration a gardener measures the rate of photosynthesis (in relative units) in dim, medium and bright light. Which set of measurements shows that in bright light, light is no longer the limiting factor?
- dim $8$, medium $14$, bright $20$
~ The highest final rate does not yet tell you that there is enough light. The rate rises with every addition of light, so light is still limiting.
+ dim $8$, medium $15$, bright $15$
- dim $8$, medium $10$, bright $12$
~ The rate is rising more slowly, but it is still rising. Light stops being limiting only when extra light no longer changes the rate.
> From medium to bright light the rate stays at $15$. Extra light no longer helps, so something else is now limiting, for example $\mathrm{CO_2}$ or temperature.

? The substance 2,4-dinitrophenol makes the inner membrane of the mitochondrion permeable to $\mathrm{H^+}$. What happens?
- Electron transport stops and oxygen is no longer used.
~ Electrons still flow to oxygen; the substance only opens a shortcut for protons.
- ATP is made faster because protons flow back faster.
~ The protons flow past ATP synthase, so they do not make it spin.
+ Electrons keep flowing, but protons escape past ATP synthase: little ATP is made, and the energy is released as heat.
> The gradient is lost as fast as it forms, so ATP synthase stands still. The mitochondrion still breaks down food and uses oxygen, but the energy is released as heat. That is why this substance is dangerous: it can cause life-threatening overheating of the body.

? The pH in the thylakoid lumen is $6$ and in the stroma $8$. How many times higher is the $\mathrm{H^+}$ concentration in the lumen?
- $2$
~ The difference in pH is not the ratio of concentrations. Each pH unit means a tenfold change.
- $1.33$
~ This is $8 : 6$. We do not divide pH values, because pH is a logarithmic scale.
+ $100$
- $0.01$
~ The ratio is upside down: a lower pH means more $\mathrm{H^+}$, so there are more protons in the lumen.
> $k = 10^{8 - 6} = 10^2 = 100$.

? ATP synthase in the chloroplast uses $14$ protons for one turn and makes $3$ ATP. $70$ protons have flowed through it. How many ATP were made?
- $5$
~ This is the number of turns. Each turn gives $3$ ATP, not one.
+ $15$
- $210$
~ This is $70 \cdot 3$, as if each proton gave $3$ ATP. It takes $14$ protons together to give three ATP.
- $70$
~ One proton does not give one ATP. $3$ ATP require $14$ protons.
> $\dfrac{70}{14} = 5$ turns, $5 \cdot 3 = 15$ ATP.

<<RACUN
vrednost: 10^(8-5) | 1000
vrednost: 14/3 | 4.67
vrednost: 14/3*30 | 140
vrednost: 30/3 | 10
vrednost: (16-10)/10*100 | 60
vrednost: (22-16)/16*100 | 37.5
vrednost: 100*14 | 1400
vrednost: 100*3 | 300
vrednost: 300*3600 | 1080000
vrednost: 10^(8-6) | 100
vrednost: 70/14*3 | 15
>>

:::simboli
\mathrm{pH} | pH of a solution | | – | a lower pH means more $\mathrm{H^+}$
\mathrm{pH_l} | pH in the thylakoid lumen | | –
\mathrm{pH_s} | pH in the stroma | | –
\Delta \mathrm{pH} | difference in pH between the stroma and the lumen | \Delta \mathrm{pH} = \mathrm{pH_s} - \mathrm{pH_l} | –
k | ratio of $\mathrm{H^+}$ concentrations in the lumen and the stroma | k = 10^{\mathrm{pH_s} - \mathrm{pH_l}} | –
N_{\mathrm{H}} | number of protons through ATP synthase | N_{\mathrm{H}} = \dfrac{14}{3} \cdot N_{\mathrm{ATP}} | – | applies to a chloroplast with $14$ ring subunits
N_{\mathrm{ATP}} | number of ATP molecules made | | –
p | relative increase in the rate of photosynthesis | p = \dfrac{v_2 - v_1}{v_1} \cdot 100\,\% | \%
v_1 | rate of photosynthesis before | | – | relative units
v_2 | rate of photosynthesis after | | – | relative units
:::
