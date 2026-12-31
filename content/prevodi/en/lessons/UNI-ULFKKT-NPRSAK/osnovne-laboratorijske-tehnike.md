---
izvirnik: 864a542d79c0
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a storm, scoop up a glass of cloudy water from a puddle. Weigh an empty glass on a kitchen scale. Then use a measuring jug to pour $200\,\mathrm{mL}$ of water into it and weigh the glass again. The difference will be somewhere between $190$ and $210\,\mathrm{g}$, although $200\,\mathrm{mL}$ of water has a mass of almost exactly $200\,\mathrm{g}$.

Strain the cloudy water through a coffee filter. It runs through clear. Is it clean now? Put a drop on a dark plate and wait for it to evaporate. A white ring is left behind.

At home, an experiment like this answers two questions only roughly: how accurate the measurement was and what a filter holds back. In the laboratory you need an accurate answer. Every practical starts with weighing, measuring out a liquid, filtering or purifying a solid. An error in these steps carries over into all the later calculations with solutions and in stoichiometry.

## Razlaga

For each technique you have a simpler relative at home or in nature. You learn it fastest from the differences between the two.

**Weighing: kitchen scale versus analytical balance.** A kitchen scale shows whole grams. In the laboratory there are two kinds of balance:

| Balance | last decimal place | when |
|---|---|---|
| kitchen scale | $1\,\mathrm{g}$ | not used in the laboratory |
| top-pan balance | $0.01\,\mathrm{g}$ | larger quantities, recrystallisation |
| analytical balance | $0.0001\,\mathrm{g}$ | preparing standard solutions, analyses |

What does not matter in cooking does matter with an analytical balance. It stands on a solid bench and has a closed glass enclosure, because even a draught disturbs it. A spirit level shows whether it is horizontal. We never tip substances directly onto the pan, but onto a weighing boat or a watch glass. First we **tare** the empty container: the balance shows zero and then displays only the mass of the substance.

**Resolution and relative uncertainty.** The smallest change in mass that the balance still displays (one unit of the last decimal place, e.g. $0.0001\,\mathrm{g}$) is its **resolution** $d$. For the uncertainty of a single reading we take the safe estimate $\Delta m = d$. The **relative uncertainty** is $\delta = \dfrac{\Delta m}{m}$, usually as a percentage. Let the permitted relative uncertainty be $\delta_\mathrm{max}$. Then a balance with resolution $d$ is good enough if and only if $m \geq \dfrac{d}{\delta_\mathrm{max}}$, since $\dfrac{d}{m} \leq \delta_\mathrm{max}$ is equivalent to this inequality. The limit $d/\delta_\mathrm{max}$ is called the **minimum weight** of the balance.

In **weighing by difference** we weigh a closed weighing bottle (a small glass bottle with a lid) containing the substance, tip some of the substance into the flask and weigh the bottle again. The mass of the sample is the difference between the two readings. In this way we avoid trouble with a substance that sticks to the weighing boat or absorbs moisture from the air. We write down all the decimal places shown by the balance: $0.2500\,\mathrm{g}$ means something different from $0.25\,\mathrm{g}$.

**Uncertainty of a difference.** Let $m_1$ and $m_2$ be readings, each with an uncertainty $\Delta m$. Then the uncertainty of the difference $m = m_2 - m_1$ is at most $2\Delta m$. Proof: the true values lie in $[m_2 - \Delta m,\ m_2 + \Delta m]$ and $[m_1 - \Delta m,\ m_1 + \Delta m]$. The largest possible difference is $(m_2 + \Delta m) - (m_1 - \Delta m) = m + 2\Delta m$, the smallest $m - 2\Delta m$. If the two errors are random and independent, the probable uncertainty is smaller, $\sqrt{2}\,\Delta m$. In weighing by difference the relative uncertainty is therefore $\dfrac{2d}{m}$.

:::premisli
You take a porcelain crucible out of the drying oven and place it on the analytical balance while it is still warm. Predict: will the displayed mass be too large or too small?
---
Too small. A warm crucible heats the air around it; the air rises and pulls the crucible slightly upwards. The reading keeps changing as it cools. So we first cool the crucible in a desiccator, a closed vessel with a drying agent, where it does not absorb moisture from the air.
:::

**Measuring volume: measuring jug versus glassware.** A kitchen measuring jug has marks every $50\,\mathrm{mL}$. Laboratory glassware differs in how accurately it is calibrated:

| Vessel | purpose | approximate accuracy |
|---|---|---|
| beaker, conical flask | estimating volume, mixing | about $5\,\%$ |
| measuring cylinder | quick measuring out | about $0.5\,\%$ |
| volumetric flask | an exact volume of a solution | about $0.1\,\%$ |
| volumetric pipette, burette | an exactly delivered volume of liquid | about $0.1\,\%$ |

An important difference is the direction of calibration. A volumetric flask is calibrated **to contain** (marked “In”): when you fill it to the mark, it *contains* exactly $250.0\,\mathrm{mL}$. A pipette is calibrated **to deliver** (“Ex”): it *delivers* exactly its volume, while a small drop stays in the tip and we do not blow it out. We fill a pipette with a pipette controller or a pipette bulb, never by mouth.

**Calibration by weighing.** Let $m$ be the mass of water delivered by the pipette and $\rho(T)$ the density of water at its temperature $T$. Then the delivered volume is $V = \dfrac{m}{\rho(T)}$. Since $\rho(20\,^\circ\mathrm{C}) = 0.9982\,\mathrm{g/mL}$, the volume in millilitres is about $0.2\,\%$ greater than the mass in grams. That is as much as the permitted error of a class A volumetric pipette for $10\,\mathrm{mL}$ ($\pm 0.02\,\mathrm{mL}$), so we must not round the density to $1\,\mathrm{g/mL}$. In the most accurate calibration we also add a correction for the buoyancy of air (about $0.1\,\%$).

In a narrow tube the surface of water curves downwards. This curve is called the **meniscus**. We read the bottom of the meniscus, and the eye must be level with the mark. If you look from above, the reading on a measuring cylinder is too large, and when filling to the mark you pour in too little; this is **parallax**. With dark solutions, such as potassium permanganate, the bottom cannot be seen, so we read the top edge.

Glassware is calibrated at $20\,^\circ\mathrm{C}$; a hot liquid in a volumetric flask gives the wrong volume.

**Filtration: coffee filter versus filter paper.** Filtration separates a solid from a liquid. The solid that stays on the filter is the **precipitate**; the liquid that runs through is the **filtrate**. As with coffee, dissolved substances pass through. That is why the filtrate from the puddle was clear but not pure: the white ring on the plate was dissolved salts. Soil does the same with rainwater. Sand holds back the particles, while dissolved minerals reach the groundwater and mineral water.

In the laboratory we choose one of two ways:

- **Gravity filtration.** A glass funnel, filter paper, the liquid flows because of its weight. Fluted paper has a larger area and filters faster; we use it when we need the filtrate. We use smoothly folded paper when we are collecting the precipitate.
- **Suction (vacuum) filtration.** A Büchner funnel with a flat paper on a suction flask, which we connect to a water aspirator. The reduced pressure pulls the liquid through. It is fast, and the precipitate is left almost dry. This is how we collect crystals.

In gravity filtration the paper ends $1\,\mathrm{cm}$ below the rim of the funnel, and we moisten it so that it sticks. We pour the liquid down a glass rod, and its level stays below the edge of the paper. The tip of the funnel touches the wall of the beaker so that the filtrate does not splash. Filter papers differ in pore size: for a fine precipitate we need a denser one, which filters more slowly.

**Recrystallisation: salt pans versus laboratory.** In salt pans seawater evaporates in the sun and salt crystallises. Evaporation, however, does not purify: whatever is in the brine stays among the crystals. **Recrystallisation** is a method of purifying a solid that uses a different property: the solubility of most substances increases strongly with temperature.

The steps:

1. We dissolve the impure substance in the smallest possible amount of hot solvent.
2. We filter the hot solution to remove insoluble impurities.
3. We cool the filtrate slowly, first to room temperature, then in an ice bath. The solubility falls and the pure substance crystallises. The impurities, of which there is little, stay dissolved in the **mother liquor**.
4. We filter off the crystals with suction and rinse them with a little ice-cold solvent.
5. We dry the crystals, weigh them and calculate the yield.

Slow cooling gives larger and purer crystals. It is similar in nature: quartz crystals in rock cavities grew very slowly, so they are large and transparent.

Not every substance is suitable. The solubility of potassium nitrate increases from $31.6\,\mathrm{g}$ per $100\,\mathrm{g}$ of water at $20\,^\circ\mathrm{C}$ to $169\,\mathrm{g}$ at $80\,^\circ\mathrm{C}$. The solubility of sodium chloride, however, is $35.9\,\mathrm{g}$ at $20\,^\circ\mathrm{C}$ and only $39.2\,\mathrm{g}$ at $100\,^\circ\mathrm{C}$. That is why we obtain sea salt by evaporation, not by cooling.

**Solubility and maximum yield.** The **solubility** $S(T)$ is the mass of a substance that dissolves at temperature $T$ in $100\,\mathrm{g}$ of solvent when the solution is saturated. The **yield** of a recrystallisation is $\eta = \dfrac{m_\mathrm{crystals}}{m_0}$, where $m_0$ is the mass of the pure substance in the sample.

*Maximum yield.* Let a substance of mass $m_0$ be dissolved in the smallest amount of solvent at $T_1$ and cooled to $T_2 < T_1$; suppose that the impurities do not change its solubility and that equilibrium is reached at $T_2$ (without supersaturation). Then

$$\eta_\mathrm{max} = 1 - \frac{S(T_2)}{S(T_1)}.$$

Derivation: the smallest mass of solvent is $m_\mathrm{v} = \dfrac{m_0}{S(T_1)} \cdot 100\,\mathrm{g}$. At $T_2$ the amount that stays dissolved is $\dfrac{S(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v} = m_0\dfrac{S(T_2)}{S(T_1)}$. The difference crystallises, $m_0\left(1 - \dfrac{S(T_2)}{S(T_1)}\right)$; we divide by $m_0$. The yield does not depend on the mass of the sample, only on the ratio of the solubilities: for $\mathrm{KNO_3}$ between $80$ and $20\,^\circ\mathrm{C}$ it is $1 - \dfrac{31.6}{169} \approx 0.81$, for $\mathrm{NaCl}$ between $100$ and $20\,^\circ\mathrm{C}$ only $1 - \dfrac{35.9}{39.2} \approx 0.084$. The actual yield is smaller (more solvent, losses in rinsing and transfer). An impurity with mass $m_\mathrm{n}$ and solubility $S_\mathrm{n}$ stays in the mother liquor if $m_\mathrm{n} \leq \dfrac{S_\mathrm{n}(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v}$.

:::premisli
A classmate dissolves the substance in much more hot solvent than necessary, “to be sure that everything dissolves”. What happens during cooling, and why does he get few crystals?
---
On cooling, the solution does not become saturated at all, or only slightly. Little of the substance crystallises, and most stays in the mother liquor. The yield is small.
:::

## Rešeni primeri

### Example 1: which balance is good enough?

After a hailstorm you want to weigh a hailstone with a mass of about $3\,\mathrm{g}$, with a relative uncertainty of at most $1\,\%$. Available are a kitchen scale (last decimal place $1\,\mathrm{g}$), a top-pan balance ($0.01\,\mathrm{g}$) and an analytical balance ($0.0001\,\mathrm{g}$).

**Podatki:** $m \approx 3\,\mathrm{g}$, last decimal places of the three balances ($1\,\mathrm{g}$; $0.01\,\mathrm{g}$; $0.0001\,\mathrm{g}$), permitted at most $1\,\%$
**Iščemo:** the relative uncertainty for each balance and the most suitable balance

:::formula
Relative uncertainty $= \dfrac{\Delta m}{m} \cdot 100\,\%$, where $\Delta m$ is the last decimal place of the balance
:::

**Rešitev:**

1. Kitchen scale: $\dfrac{1}{3} \cdot 100\,\% \approx 33\,\%$. Far too much.
2. Top-pan balance: $\dfrac{0.01}{3} \cdot 100\,\% \approx 0.33\,\%$. Less than $1\,\%$.
3. Analytical balance: $\dfrac{0.0001}{3} \cdot 100\,\% \approx 0.0033\,\%$. More accurate than necessary, and the hailstone would melt during the slow weighing in the closed chamber.
4. Answer: the top-pan balance is good enough, with a relative uncertainty of about $0.33\,\%$.

### Example 2: checking a pipette by weighing

We check a $10\,\mathrm{mL}$ volumetric pipette by delivering distilled water into a weighed beaker. The empty beaker has a mass of $48.1237\,\mathrm{g}$, with water $58.0989\,\mathrm{g}$. The water is at $20\,^\circ\mathrm{C}$ and has a density of $0.9982\,\mathrm{g/mL}$. How much water did the pipette really deliver?

**Podatki:** $m_1 = 48.1237\,\mathrm{g}$, $m_2 = 58.0989\,\mathrm{g}$, $\rho = 0.9982\,\mathrm{g/mL}$, nominal volume $10\,\mathrm{mL}$
**Iščemo:** the actual volume $V$

:::formula
$m = m_2 - m_1$, $\quad V = \dfrac{m}{\rho}$
:::

**Rešitev:**

1. The mass of the water is the difference between the two weighings: $58.0989 - 48.1237 = 9.9752$, so $m = 9.9752\,\mathrm{g}$.
2. We get the volume from the density. The density is not exactly $1\,\mathrm{g/mL}$, so we divide: $V = \dfrac{9.9752\,\mathrm{g}}{0.9982\,\mathrm{g/mL}} \approx 9.993\,\mathrm{mL}$.
3. The deviation from the nominal volume is $0.007\,\mathrm{mL}$, which is less than $0.1\,\%$.
4. Answer: the pipette delivers $9.993\,\mathrm{mL}$ and is satisfactory.

### Example 3: recrystallisation of potassium nitrate

We have $50\,\mathrm{g}$ of impure potassium nitrate, containing $45\,\mathrm{g}$ of $\mathrm{KNO_3}$ and $5\,\mathrm{g}$ of $\mathrm{NaCl}$. We dissolve it in the smallest necessary amount of water at $80\,^\circ\mathrm{C}$ and cool it to $20\,^\circ\mathrm{C}$. (a) How much pure $\mathrm{KNO_3}$ do we get, and what is the yield? (b) Does the $\mathrm{NaCl}$ stay in solution, and at most how much of it may the sample contain for it still to stay there? (c) What would the yield be if we needlessly used $20\,\%$ more water? Assume that the salts do not affect each other's solubility.

**Podatki:** $m(\mathrm{KNO_3}) = 45\,\mathrm{g}$, $m(\mathrm{NaCl}) = 5\,\mathrm{g}$; solubility of $\mathrm{KNO_3}$: $169\,\mathrm{g}$ per $100\,\mathrm{g}$ of water at $80\,^\circ\mathrm{C}$ and $31.6\,\mathrm{g}$ per $100\,\mathrm{g}$ of water at $20\,^\circ\mathrm{C}$; solubility of $\mathrm{NaCl}$ at $20\,^\circ\mathrm{C}$: $35.9\,\mathrm{g}$ per $100\,\mathrm{g}$ of water; in (c) $1.20$ times as much water
**Iščemo:** the mass of the crystals, the yield, the largest permissible mass of $\mathrm{NaCl}$ and the yield with more water

:::formula
Mass of water: $m_\mathrm{v} = \dfrac{m(\mathrm{KNO_3})}{169} \cdot 100\,\mathrm{g}$; stays dissolved: $\dfrac{31.6}{100} \cdot m_\mathrm{v}$; yield $= \dfrac{m_\mathrm{crystals}}{45\,\mathrm{g}} \cdot 100\,\%$
:::

**Rešitev:**

1. The smallest amount of water that dissolves all the nitrate at $80\,^\circ\mathrm{C}$: $m_\mathrm{v} = \dfrac{45}{169} \cdot 100\,\mathrm{g} \approx 26.6\,\mathrm{g}$.
2. At $20\,^\circ\mathrm{C}$ the amount that stays dissolved: $0.316 \cdot 26.6 \approx 8.4$, so $8.4\,\mathrm{g}$ of $\mathrm{KNO_3}$.
3. The amount that crystallises: $45 - 8.4 = 36.6$, so $36.6\,\mathrm{g}$.
4. Yield: $\dfrac{36.6}{45} \cdot 100\,\% \approx 81\,\%$. The theorem on the maximum yield gives the same: $1 - \dfrac{31.6}{169} \approx 0.81$.
5. In $26.6\,\mathrm{g}$ of water at $20\,^\circ\mathrm{C}$, up to $0.359 \cdot 26.63 \approx 9.6\,\mathrm{g}$ of $\mathrm{NaCl}$ dissolves. We have only $5\,\mathrm{g}$ of it, so it stays dissolved in the mother liquor. This also answers the reverse question: the sample may contain at most about $9.6\,\mathrm{g}$ of $\mathrm{NaCl}$.
6. (c) The amount of water is $1.20 \cdot 26.6 \approx 31.9\,\mathrm{g}$. The amount that stays dissolved is $0.316 \cdot 31.9 \approx 10.1\,\mathrm{g}$ of $\mathrm{KNO_3}$, and $45 - 10.1 = 34.9\,\mathrm{g}$ crystallises.
7. Yield: $\dfrac{34.9}{45} \cdot 100\,\% \approx 78\,\%$. Every gram of excess water keeps $0.316\,\mathrm{g}$ of the product in the mother liquor.
8. Answer: we get about $36.6\,\mathrm{g}$ of pure $\mathrm{KNO_3}$ with a yield of $81\,\%$; the $\mathrm{NaCl}$ stays in solution as long as there is no more than about $9.6\,\mathrm{g}$ of it; with $20\,\%$ more water the yield falls to about $78\,\%$.

### Example 4: your turn – how much did it rain?

A rain gauge has a collecting opening with an area of $200\,\mathrm{cm^2}$. After a downpour we pour the water from the collector into a measuring cylinder, which shows $150\,\mathrm{mL}$. How many millimetres of rain fell?

**Podatki:** $A = 200\,\mathrm{cm^2}$, $V = 150\,\mathrm{mL}$
**Iščemo:** the depth of rainfall $h$ in millimetres

:::formula
$h = \dfrac{V}{A}$
:::

**Rešitev:**

1. A measuring cylinder is accurate enough; a beaker would give an error of about $5\,\%$.
2. We make the units consistent: $150\,\mathrm{mL} = 150\,\mathrm{cm^3}$.
3. Calculate $h$ in centimetres and convert it into millimetres.

:::premisli
How many millimetres of rain fell?
---
$h = \dfrac{150\,\mathrm{cm^3}}{200\,\mathrm{cm^2}} = 0.75\,\mathrm{cm} = 7.5\,\mathrm{mm}$. This is $7.5$ litres of water per square metre.
:::

## Pogoste napake

- **A warm object on the balance.** Anyone who weighs a crucible that is still warm gets too small a mass, because warm air pulls the crucible upwards. Correct: cool it in a desiccator to room temperature.
- **Reading from above or at the top edge.** An eye above the mark gives parallax: the reading is too large, and when filling to the mark you pour in too little. With colourless solutions read the bottom of the meniscus, with your eye level with the mark.
- **An accurate volume with a beaker.** The marks on a beaker and a conical flask are only for estimating; the error is about $5\,\%$. For an accurate volume take a pipette, a burette or a volumetric flask.
- **Blowing out the last drop.** A volumetric pipette is calibrated to deliver with a drop left in the tip. If you blow it out, you deliver too much.
- **“A clear filtrate is pure.”** A filter holds back only undissolved particles. Dissolved salts pass through, as the white ring on the plate showed.
- **Too much solvent or rapid cooling in recrystallisation.** Too much solvent reduces the yield, and rapid cooling in ice gives tiny crystals that trap impurities. Dissolve in the smallest amount of hot solvent and cool slowly.

## Povzetek

- Balances: kitchen scale $1\,\mathrm{g}$, top-pan balance $0.01\,\mathrm{g}$, analytical balance $0.0001\,\mathrm{g}$. Tare, weigh in a weighing boat, never weigh warm objects; weighing by difference for sensitive substances.
- Accurate volume: volumetric flask (“In”, contains), pipette and burette (“Ex”, deliver). A beaker and a conical flask are only for estimating. Read the bottom of the meniscus with your eye level with the mark, at $20\,^\circ\mathrm{C}$.
- Filtration separates solid from liquid; dissolved substances pass through. Gravity filtration for the filtrate, suction filtration (Büchner funnel) for precipitates and crystals.
- Recrystallisation: dissolve in the least hot solvent, filter hot, cool slowly, filter off with suction, rinse with a little cold solvent, dry. It works if the solubility increases strongly with temperature; the impurities stay in the mother liquor.
- The yield of a recrystallisation is always below $100\,\%$, because some of the substance stays dissolved.

## Za izpit

You must be able to state:

- the definition of resolution, relative uncertainty and minimum weight, and the condition $m \geq d/\delta_\mathrm{max}$;
- the proof that the uncertainty of the difference of two readings is at most $2\Delta m$;
- the difference between “In” and “Ex” calibration, correct reading of the meniscus, and calibration of a pipette by weighing $V = m/\rho(T)$;
- the definition of solubility and yield, the theorem $\eta_\mathrm{max} = 1 - S(T_2)/S(T_1)$ with its conditions and derivation, and the condition for an impurity to stay in the mother liquor;
- the steps of recrystallisation and the reason for each (hot filtration, slow cooling, rinsing with cold solvent).

### Problem 1

A sample contains $52.0\,\mathrm{g}$ of $\mathrm{KNO_3}$ and $8.0\,\mathrm{g}$ of $\mathrm{NaCl}$. At $80\,^\circ\mathrm{C}$ you dissolve it in water, using $10\,\%$ more than the smallest necessary amount (so that it does not crystallise during the hot filtration), and cool it to $20\,^\circ\mathrm{C}$. We rinse the crystals with $5.0\,\mathrm{g}$ of water at $0\,^\circ\mathrm{C}$, which becomes saturated with $\mathrm{KNO_3}$ in the process. Solubilities per $100\,\mathrm{g}$ of water: $\mathrm{KNO_3}$ $169\,\mathrm{g}$ ($80\,^\circ\mathrm{C}$), $31.6\,\mathrm{g}$ ($20\,^\circ\mathrm{C}$), $13.3\,\mathrm{g}$ ($0\,^\circ\mathrm{C}$); $\mathrm{NaCl}$ $35.9\,\mathrm{g}$ ($20\,^\circ\mathrm{C}$). The salts do not affect each other's solubility. (a) How much pure $\mathrm{KNO_3}$ do you get, and what is the yield? (b) You evaporate the mother liquor to half of its water and cool it to $20\,^\circ\mathrm{C}$ again. How much $\mathrm{KNO_3}$ crystallises in the second crop, and is this crop pure?

**Rešitev:**

1. Smallest amount of water: $\dfrac{52.0}{169} \cdot 100\,\mathrm{g} \approx 30.8\,\mathrm{g}$; with $10\,\%$ more it is $m_\mathrm{v} = 1.10 \cdot 30.77 \approx 33.8\,\mathrm{g}$.
2. At $20\,^\circ\mathrm{C}$, $0.316 \cdot 33.8 \approx 10.7\,\mathrm{g}$ of $\mathrm{KNO_3}$ stays dissolved, so $52.0 - 10.7 = 41.3\,\mathrm{g}$ crystallises.
3. $\mathrm{NaCl}$: in $33.8\,\mathrm{g}$ of water up to $0.359 \cdot 33.8 \approx 12.1\,\mathrm{g}$ of it dissolves, and we have $8.0\,\mathrm{g}$, so the first crop stays pure.
4. Rinsing: the saturated water at $0\,^\circ\mathrm{C}$ carries away $0.133 \cdot 5.0 \approx 0.67\,\mathrm{g}$ of crystals. This leaves $41.3 - 0.67 \approx 40.6\,\mathrm{g}$.
5. Yield: $\dfrac{40.6}{52.0} \cdot 100\,\% \approx 78\,\%$ (the maximum possible would be $81\,\%$).
6. (b) The mother liquor contains $10.7\,\mathrm{g}$ of $\mathrm{KNO_3}$ and $8.0\,\mathrm{g}$ of $\mathrm{NaCl}$ in $\dfrac{33.8}{2} \approx 16.9\,\mathrm{g}$ of water.
7. At $20\,^\circ\mathrm{C}$, $0.316 \cdot 16.92 \approx 5.35\,\mathrm{g}$ of $\mathrm{KNO_3}$ stays dissolved; $10.70 - 5.35 \approx 5.3\,\mathrm{g}$ crystallises (exactly half, because there is half as much water).
8. $\mathrm{NaCl}$ dissolves only up to $0.359 \cdot 16.9 \approx 6.1\,\mathrm{g}$, so $8.0 - 6.1 \approx 1.9\,\mathrm{g}$ of $\mathrm{NaCl}$ crystallises as well.
9. Answer: the first crop gives about $40.6\,\mathrm{g}$ of pure $\mathrm{KNO_3}$ with a yield of $78\,\%$. The second crop has about $5.3\,\mathrm{g}$ of $\mathrm{KNO_3}$, but about $1.9\,\mathrm{g}$ of $\mathrm{NaCl}$ crystallises with it, so it is not pure and has to be recrystallised again.

### Problem 2

Define precisely the solubility and the yield of a recrystallisation. State the conditions and derive the expression for the maximum yield. Justify whether it makes sense to purify $\mathrm{NaCl}$ by recrystallisation from water if its solubility is $39.2\,\mathrm{g}$ per $100\,\mathrm{g}$ of water at $100\,^\circ\mathrm{C}$ and $35.9\,\mathrm{g}$ at $20\,^\circ\mathrm{C}$.

**Rešitev:**

1. The solubility $S(T)$ is the mass of a substance that dissolves at temperature $T$ in $100\,\mathrm{g}$ of solvent up to saturation. The yield is $\eta = m_\mathrm{crystals}/m_0$.
2. Conditions: we dissolve a substance of mass $m_0$ in the smallest amount of solvent at $T_1$ (the solution is just saturated at $T_1$), cool it to $T_2 < T_1$, the impurities do not affect the solubility, and equilibrium is reached.
3. Mass of the solvent: $m_\mathrm{v} = \dfrac{m_0}{S(T_1)} \cdot 100\,\mathrm{g}$.
4. At $T_2$ the amount that stays dissolved is $\dfrac{S(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v} = m_0\dfrac{S(T_2)}{S(T_1)}$.
5. The amount that crystallises is $m_0 - m_0\dfrac{S(T_2)}{S(T_1)}$, so $\eta_\mathrm{max} = 1 - \dfrac{S(T_2)}{S(T_1)}$.
6. For $\mathrm{NaCl}$: $\eta_\mathrm{max} = 1 - \dfrac{35.9}{39.2} \approx 0.084$.
7. Answer: no. Even in the ideal case we get only about $8\,\%$ of the salt, because the solubility of $\mathrm{NaCl}$ hardly changes with temperature. We separate the salt from the solution by evaporating the solvent, and we stop before the impurities start to come out of solution.

## Drugače: Na sliki

Suction filtration from top to bottom:

:::risba skica
opis: Suction filtration from top to bottom. At the top is a Büchner funnel, with a flat filter paper lying on its base. The stem of the funnel passes through a rubber seal into the neck of the suction flask, where the filtrate collects. The side arm of the flask is connected by tubing to a water aspirator.
območje: 0; 0 .. 24; 12
lik: 5; 7,5 -> 5; 6 -> 2; 1 -> 10; 1 -> 7; 6 -> 7; 7,5 | ozadje zaprto
lik: 2; 1 -> 10; 1 -> 9,1; 2,5 -> 2,9; 2,5 | modra
pravokotnik: 5,6; 5 .. 6,4; 9,5 | ozadje
pravokotnik: 4,8; 7,5 .. 7,2; 8,2 | siva
pravokotnik: 3; 9,5 .. 9; 11,5 | ozadje
črta: 3,2; 9,7 -> 8,8; 9,7 | debelo oranžna
črta: 7; 6,4 -> 14,6; 6,4 | debelo
pravokotnik: 14,6; 5,4 .. 23,6; 7,4 | ozadje
napis: 19,1; 6,4 | water aspirator | sredina
napis: 11; 6,2 | tubing | pod
napis: 9,4; 11,2 | Büchner funnel | desno
napis: 9,4; 9,9 | flat filter paper | desno
napis: 7,6; 8,3 | rubber seal | desno
napis: 9,6; 3,6 | suction flask | desno
napis: 6; 1,7 | filtrate | sredina
:::

The paper covers the holes of the Büchner funnel but does not reach up its walls; we moisten it so that it is sucked down. At the end we first disconnect the tubing and then turn off the water, otherwise water is drawn into the flask.

The meniscus is like a shallow bowl: with your eye level with the mark, the mark touches its base.

## Drugače: Uporaba v stroki

- **Weighing.** Pharmaceutical laboratories determine a minimum weight for each balance (pharmacopoeia limit $0.10\,\%$) and check the balance every day with certified weights.
- **Volume.** Pipettes and burettes are regularly calibrated by weighing water according to an ISO standard, as in Example 2.
- **Filtration.** Solutions for injection that cannot withstand autoclaving are sterilised by filtration through a membrane with $0.22\,\mu\mathrm{m}$ pores.
- **Recrystallisation.** It is the final stage in purifying active pharmaceutical ingredients; the conditions determine the purity and the crystal form (polymorph), on which the solubility of the ingredient depends.

## Preveri se

? In which task is the vessel chosen and used correctly?
- beaker: I measure out exactly $25.00\,\mathrm{mL}$ of a sample
~ The marks on a beaker are only for estimating; the error is about $5\,\%$.
+ volumetric flask: I prepare exactly $250.0\,\mathrm{mL}$ of a solution
- volumetric pipette: after delivering the liquid I blow out the last drop
~ A pipette is calibrated to deliver with a drop left in the tip. By blowing it out you deliver too much.
- measuring cylinder: it delivers exactly as much as a pipette
~ A measuring cylinder is about five times less accurate than a pipette; it is for quick, not accurate, measuring out.
> A volumetric flask is calibrated to contain: filled to the mark, it contains exactly the nominal volume.

? You dissolve $39.2\,\mathrm{g}$ of $\mathrm{NaCl}$ in $100\,\mathrm{g}$ of boiling water and cool the solution to $20\,^\circ\mathrm{C}$, where the solubility is $35.9\,\mathrm{g}$ per $100\,\mathrm{g}$ of water. Approximately how much salt crystallises?
- about $36\,\mathrm{g}$
~ $35.9\,\mathrm{g}$ is the amount that *stays dissolved*, not the amount that crystallises.
+ about $3\,\mathrm{g}$
- almost all of it, about $39\,\mathrm{g}$
~ Cooling does not bring all of the substance out of solution; only the difference between the solubilities comes out.
> Only the difference $39.2 - 35.9 = 3.3\,\mathrm{g}$ comes out of solution. That is why we do not purify table salt by recrystallisation from water but obtain it by evaporation.

? Why do we rinse the crystals on the Büchner funnel with a little ice-cold solvent and not with warm solvent?
- Because cold solvent evaporates faster and the crystals are dry sooner.
~ Cold solvent evaporates more slowly than warm solvent; the reason is solubility.
+ Because the fewest crystals dissolve in cold solvent, while the impurities are still rinsed off their surface.
- Because warm solvent breaks the crystals into tiny pieces.
~ Warm solvent dissolves the crystals, it does not break them. We would lose some of the product.
> Solubility is lowest at a low temperature. We rinse the mother liquor off the surface while losing as few crystals as possible.

? You check a $25\,\mathrm{mL}$ pipette by weighing water at $20\,^\circ\mathrm{C}$ ($\rho = 0.9982\,\mathrm{g/mL}$). What mass of water must it deliver if it is accurate?
- $25.00\,\mathrm{g}$
~ That holds only if the density of water is exactly $1\,\mathrm{g/mL}$. At $20\,^\circ\mathrm{C}$ it is slightly smaller.
- $25.05\,\mathrm{g}$
~ Here you divided the volume by the density. The mass is the product: $m = \rho V$.
+ $24.96\,\mathrm{g}$
> $m = \rho V = 0.9982\,\mathrm{g/mL} \cdot 25.00\,\mathrm{mL} \approx 24.96\,\mathrm{g}$.

? A mixture contains copper(II) sulfate pentahydrate, some sand and a little soluble impurity. Which procedure gives pure copper(II) sulfate pentahydrate?
- Dissolve in hot water, cool the solution and then filter.
~ The sand would end up on the filter together with the crystals. Insoluble particles are removed by hot filtration before cooling.
- Dissolve in cold water, filter and evaporate the filtrate to dryness.
~ You remove the sand, but on evaporation to dryness the soluble impurity stays among the crystals, as in salt pans.
+ Dissolve in as little hot water as possible, filter hot, cool the filtrate slowly and filter off the crystals with suction.
> Hot filtration removes the sand, cooling brings out the copper(II) sulfate pentahydrate, and the soluble impurity stays in the mother liquor.

:::simboli
\Delta m | uncertainty of weighing (last decimal place of the balance) | | g |
m | mass weighed | m = m_2 - m_1 | g | in calibrating a pipette, the mass of the water delivered
m_2 | mass of the vessel with water | | g |
m_1 | mass of the empty vessel | | g |
V | volume | V = \dfrac{m}{\rho} | mL |
\rho | density of water | | g/mL | 0.9982 g/mL at 20 °C
m_\mathrm{v} | mass of water for dissolving | | g | at 80 °C, 169 g of KNO₃ dissolves in 100 g of water
m_\mathrm{crystals} | mass of the crystals formed | | g |
d | resolution of the balance (last decimal place) | | g |
\delta | relative uncertainty | \delta = \dfrac{\Delta m}{m} | – | minimum weight d/δ_max
S | solubility at temperature T | | g na 100 g topila | S(T₁), S(T₂), S_n for an impurity
T_1 | temperature of dissolving | | °C |
T_2 | final temperature of cooling | | °C |
m_0 | mass of the pure substance in the sample | | g |
\eta | yield | \eta = \dfrac{m_\mathrm{crystals}}{m_0} | – |
\eta_\mathrm{max} | maximum yield of a recrystallisation | \eta_\mathrm{max} = 1 - \dfrac{S(T_2)}{S(T_1)} | – |
m_\mathrm{n} | mass of the impurity | | g |
h | depth of rainfall | h = \dfrac{V}{A} | mm |
A | area of the opening of the rain gauge | | cm^2 |
:::
