---
izvirnik: c60fdc71a9f3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Under favourable conditions a single *Escherichia coli* bacterium divides every $20$ minutes. If it kept dividing like this without stopping, approximately $2.2 \cdot 10^{43}$ cells would form in two days. Since one cell weighs about $10^{-15}\,\mathrm{kg}$, together they would have a mass of $2.2 \cdot 10^{28}\,\mathrm{kg}$. This is almost $4000$ times the mass of the Earth.

And yet the sandwich that you forget in your backpack on a two-day trip does not become a planet. The calculation is correct. What is wrong is the assumption that growth never stops.

Once you know how fast and for how long microbes grow, you can estimate how long food on a journey in a hot car is still safe, when to take a sample from a bioreactor and how long a culture will need to reach the desired density. For this you need three tools: the growth curve, the generation time and the right medium.

## Razlaga

**A tempting wrong idea: growth as an odometer.** A car at constant speed adds the same number of kilometres every hour. Many people imagine bacteria in the same way. We start with $1000$ cells and after $20$ minutes there are $2000$. “Every $20$ minutes $1000$ are added,” they would say, and expect $4000$ cells after one hour.

This is wrong. Bacteria reproduce by **binary fission**: a cell doubles its DNA, grows and divides into two identical daughter cells. So after $20$ minutes it is not the original $1000$ cells that divide, but all $2000$. In equal time steps the number does not increase by the same amount but by the same **factor**:

| Time [min] | Adding (wrong) | Doubling (correct) |
|---|---|---|
| $0$ | $1000$ | $1000$ |
| $20$ | $2000$ | $2000$ |
| $40$ | $3000$ | $4000$ |
| $60$ | $4000$ | $8000$ |
| $120$ | $7000$ | $64\,000$ |

After two hours the difference is already ninefold. This kind of increase is called **exponential growth**.

:::premisli
How many cells do you predict after $3$ hours if the sample from the table keeps doubling every $20$ minutes?
---
$3$ hours are $9$ doublings, so there are $1000 \cdot 2^9 = 512\,000$ cells. By adding you would get only $10\,000$.
:::

**Generation time.** Let a population grow exponentially. The **generation time** (doubling time) $g$ is the time in which the number of cells doubles; in the exponential phase it is constant. If growth lasts for a time $t$, there are $n = t/g$ **generations**.

**Proposition.** Let a culture have $N_0$ cells at time $0$, and let every cell during the time $t$ divide by binary fission with a constant generation time $g$, with none of them dying. Then

$$N = N_0 \cdot 2^n, \qquad n = \frac{t}{g}.$$

*Derivation.* In each generation two cells arise from every cell, so $N_k = 2N_{k-1}$. After $n$ generations $N_n = 2 \cdot 2 \cdots 2 \cdot N_0 = 2^n N_0$. The cells in a culture do not divide simultaneously, so the number grows continuously at a constant specific rate and doubles in every interval of length $g$; the equation therefore also holds for non-integer $n = t/g$.

Often we know $N_0$ and $N$ and are looking for $g$. We then take the logarithm of the equation to base ten ($\log = \log_{10}$, so $\log 2 \approx 0.301$): $\log N = \log N_0 + n \log 2$, hence

$$n = \frac{\log N - \log N_0}{\log 2}, \qquad g = \frac{t}{n}$$

The same equation tells us that in the exponential phase the graph of $\log N$ against $t$ is a line with gradient $\log 2 / g$. Growth is often described by the **specific growth rate** $\mu$: $N = N_0\,e^{\mu t}$. Since at $t = g$ the number is $2N_0$, we have $e^{\mu g} = 2$ and therefore $\mu = \dfrac{\ln 2}{g}$.

The generation time is a property of the species and the conditions, not of the size of the population. *E. coli* at $37\,^\circ\mathrm{C}$ in a rich medium needs about $20$ minutes, *Staphylococcus aureus* about $30$ minutes, *Mycobacterium tuberculosis* more than $12$ hours.

**A second wrong idea: growth without end.** This was exactly the mistake in the calculation with the mass of the Earth. In a **batch culture** (a closed flask or test tube with medium to which we add nothing and from which we remove nothing) growth proceeds in four phases. If we plot $\log N$ against time, we get a **growth curve**. It resembles the elevation profile of a cycling stage: flat ground, a steep climb, a plateau and a descent.

:::risba skica
opis: Growth curve in a batch culture. The vertical axis is log N, the horizontal axis is time t. The curve has four sections: in the lag phase it is horizontal, in the exponential phase it is a straight line that rises steeply, in the stationary phase it is horizontal again but higher, and in the death phase it falls. Dashed vertical lines separate the phases.
območje: 0; -0,6 .. 14; 8
puščica: 1; 1 -> 1; 7,5
napis: 1,2; 7,5 | log N | desno
puščica: 1; 1 -> 13,5; 1
napis: 13,5; 1,1 | t | nad
črta: 4; 1 -> 4; 7 | siva črtkano
črta: 7; 1 -> 7; 7 | siva črtkano
črta: 10; 1 -> 10; 7 | siva črtkano
črta: 1; 2,5 -> 4; 2,5 -> 7; 6 -> 10; 6 -> 13; 3 | modra debelo
napis: 2,5; 0,5 | lag | sredina
napis: 5,5; -0,2 | exponential | sredina
napis: 8,5; 0,5 | stationary | sredina
napis: 11,5; -0,2 | death | sredina
:::

On a logarithmic axis an equal step upwards means an equal factor, for example a tenfold increase. Exponential growth multiplies the number by the same factor in equal times, so there it is a straight line.

1. **Lag phase (the flat ground).** The number of cells hardly changes. But the cells are not asleep: they make the enzymes and ribosomes that they need in the new medium, and they grow. The lag phase is longer if the cells are old, damaged or from the fridge, or if the new medium is different from the previous one. The duration of the lag phase $t_\mathrm{lag}$ is read off as the time at which the line of the exponential phase, extended backwards, crosses the horizontal line $\log N_0$.
2. **Exponential phase (the climb).** The cells divide with a generation time that is constant and the shortest for these conditions. On a logarithmic axis this is a straight line. Only here does $N = N_0 \cdot 2^n$ hold. The cells are at their most uniform and most sensitive to antibiotics that act on growing cells, for example penicillin.
3. **Stationary phase (the plateau).** The nutrients are running out, and waste products such as acids accumulate. The number of living cells stays constant because division and death balance each other, or because the cells stop dividing.
4. **Death phase (the descent).** There are fewer and fewer living cells, and their number often decreases exponentially. A few cells usually survive for a very long time.

:::premisli
The only limitation in the medium is glucose. What do you predict for the curve if we add twice as much glucose: what happens to the gradient in the exponential phase, and what to the height of the plateau?
---
The gradient stays the same, because the generation time depends on the species and the conditions, not on the food supply. But the plateau is higher, at approximately twice the cell density, because the food is enough for one more generation.
:::

**Media.** A **culture medium** is a mixture of water and nutrients in which we grow microorganisms in the laboratory. It must contain a source of carbon, nitrogen and energy, minerals and a suitable pH. We classify media by three criteria:

| Criterion | Types | Example |
|---|---|---|
| Consistency | liquid, semi-solid, solid | nutrient broth; medium with $1.5\,\%$ agar |
| Composition | complex (undefined), synthetic (defined) | peptone and yeast extract; glucose and known salts |
| Purpose | selective, differential, enrichment | MacConkey agar; blood agar |

**Agar** is a polysaccharide from red algae. It melts at about $85\,^\circ\mathrm{C}$ and sets at about $40\,^\circ\mathrm{C}$. Most microbes do not break it down, so it is only a gelling agent, not food. A semi-solid medium has less agar (about $0.5\,\%$); in it we can see whether bacteria are motile.

A **selective** medium inhibits the growth of some groups and allows others to grow. A **differential** medium makes it possible to distinguish different microbes by the appearance of their colonies. MacConkey agar is both: bile salts and crystal violet inhibit Gram-positive bacteria, while lactose with an indicator colours the colonies of those that ferment lactose. An **enrichment** medium is liquid and speeds up the growth of the microbe we are looking for so that it outgrows the others; selenite broth, for example, enriches salmonellae in a sample of faeces or food.

On a solid medium a visible **colony** grows from a single cell. This is why we can count living cells: if we plate $0.1\,\mathrm{mL}$ of the $10^{-5}$ dilution and $87$ colonies grow, there are $870$ living cells per millilitre in the dilution. The sample was diluted $10^{5}$-fold, so it contained $870 \cdot 10^{5} = 8.7 \cdot 10^{7}$ colony-forming units (CFU) per millilitre.

In general: if we plate a volume $V$ from a dilution with factor $D$ (e.g. $D = 10^{-5}$) and $K$ colonies grow, the concentration in the sample is $\dfrac{K}{V \cdot D}$ CFU/mL. The result is valid only if each colony originates from one cell or one group of cells (hence the unit CFU, not “cells”) and if there are enough colonies for the statistics but not so many that they merge; we usually count plates with $30$ to $300$ colonies.

## Rešeni primeri

### Example 1: how many cells after two hours

A culture of *E. coli* is in the exponential phase with a generation time of $20\,\mathrm{min}$. At the start it contains $500$ cells. How many cells are there after $2$ hours?

**Podatki:** $N_0 = 500$, $g = 20\,\mathrm{min}$, $t = 2\,\mathrm{h} = 120\,\mathrm{min}$
**Iščemo:** the number of cells $N$

:::formula
$n = \dfrac{t}{g}$, $N = N_0 \cdot 2^n$
:::

**Rešitev:**

1. Number of generations: $n = \dfrac{120\,\mathrm{min}}{20\,\mathrm{min}} = 6$.
2. The cells double in each generation: $2^6 = 64$.
3. $N = 500 \cdot 64 = 32\,000$.
4. Answer: after two hours there are $32\,000$ cells in the culture.

### Example 2: the generation time from two measurements

At $8.00$ there were $2.0 \cdot 10^{4}$ cells per millilitre in a culture, and at $12.00$ there were $1.28 \cdot 10^{6}$ cells per millilitre. The culture was in the exponential phase the whole time. What is the generation time?

**Podatki:** $N_0 = 2.0 \cdot 10^{4}\,\mathrm{mL^{-1}}$, $N = 1.28 \cdot 10^{6}\,\mathrm{mL^{-1}}$, $t = 4\,\mathrm{h} = 240\,\mathrm{min}$
**Iščemo:** the generation time $g$

:::formula
$n = \dfrac{\log N - \log N_0}{\log 2}$, $g = \dfrac{t}{n}$
:::

**Rešitev:**

1. Logarithms: $\log N \approx 6.107$ and $\log N_0 \approx 4.301$.
2. Difference: $6.107 - 4.301 = 1.806$.
3. Number of generations: $n = \dfrac{1.806}{0.301} \approx 6$.
4. Check without logarithms: $\dfrac{1.28 \cdot 10^{6}}{2.0 \cdot 10^{4}} = 64 = 2^6$, so there really are $6$ doublings.
5. $g = \dfrac{240\,\mathrm{min}}{6} = 40\,\mathrm{min}$.
6. Answer: the generation time is $40\,\mathrm{min}$.

### Example 3: a sandwich on the way to the seaside

The drive from home to the seaside takes $4.5\,\mathrm{h}$. A sandwich is lying in the hot car at about $35\,^\circ\mathrm{C}$. On departure it has $200$ cells of *S. aureus* per gram. The bacteria spend the first hour in the lag phase and then grow with a generation time of $30\,\mathrm{min}$. How many cells per gram are there on the sandwich on arrival? How many would you wrongly calculate if you overlooked the lag phase? At approximately $10^{5}$ cells per gram *S. aureus* can already produce so much enterotoxin that the food is no longer safe. How long after departure, at the latest, must the sandwich be eaten or chilled?

**Podatki:** $N_0 = 200\,\mathrm{g^{-1}}$, $t_\mathrm{total} = 4.5\,\mathrm{h}$, $t_\mathrm{lag} = 1\,\mathrm{h}$, $g = 30\,\mathrm{min}$, limit $N_\mathrm{limit} = 10^{5}\,\mathrm{g^{-1}}$
**Iščemo:** the number of cells $N$ on arrival, the wrong estimate without the lag phase and the time $t_\mathrm{limit}$ at which the number reaches the limit

:::formula
$t_\mathrm{exp} = t_\mathrm{total} - t_\mathrm{lag}$, $n = \dfrac{t_\mathrm{exp}}{g}$, $N = N_0 \cdot 2^n$
$t_\mathrm{limit} = t_\mathrm{lag} + g \cdot \dfrac{\log N_\mathrm{limit} - \log N_0}{\log 2}$
:::

**Rešitev:**

1. Time of exponential growth: $4.5\,\mathrm{h} - 1\,\mathrm{h} = 3.5\,\mathrm{h} = 210\,\mathrm{min}$. The number does not change in the lag phase, so we subtract this time.
2. Number of generations: $n = \dfrac{210\,\mathrm{min}}{30\,\mathrm{min}} = 7$.
3. $N = 200 \cdot 2^7 = 200 \cdot 128 = 25\,600$.
4. Without the lag phase: $n = \dfrac{270\,\mathrm{min}}{30\,\mathrm{min}} = 9$ and $N = 200 \cdot 2^9 = 102\,400$, which is four times too many.
5. Comparison with the limit: $25\,600 < 10^{5}$, but the wrong estimate $102\,400$ is above the limit. Here the lag phase changes the conclusion, not just the numbers.
6. The reverse question: how many generations to the limit? $n = \dfrac{\log 10^{5} - \log 200}{\log 2} = \dfrac{5 - 2.301}{0.301} \approx 8.97$.
7. Time of exponential growth to the limit: $8.97 \cdot 30\,\mathrm{min} \approx 269\,\mathrm{min}$; we add the lag phase, because the number does not change during it: $t_\mathrm{limit} \approx 60 + 269 = 329\,\mathrm{min} \approx 5.5\,\mathrm{h}$.
8. Answer: on arrival there are approximately $25\,600$ cells per gram on the sandwich, which is still below the limit. If you overlook the lag phase, you get $102\,400$ cells per gram. The bacteria would reach the limit approximately $5.5\,\mathrm{h}$ after departure, so after arrival only about an hour is left for safe consumption.

On the way home growth does not start again with a lag phase, because the cells are already in the exponential phase. That is why the sandwich is even riskier on the return journey.

### Example 4: your turn

We inoculate a medium with $10^{3}$ cells per millilitre. The culture grows exponentially with $g = 25\,\mathrm{min}$. How long does it take to reach $10^{9}$ cells per millilitre?

**Podatki:** $N_0 = 10^{3}\,\mathrm{mL^{-1}}$, $N = 10^{9}\,\mathrm{mL^{-1}}$, $g = 25\,\mathrm{min}$
**Iščemo:** the time $t$

:::formula
$n = \dfrac{\log N - \log N_0}{\log 2}$, $t = n \cdot g$
:::

**Rešitev:**

1. The logarithms are round numbers: $\log N - \log N_0 = 9 - 3 = 6$.
2. Calculate the number of generations yourself, and from it the time, then check:

:::premisli
What is $n$ and what is $t$?
---
$n = \dfrac{6}{0.301} \approx 19.9$ generations, so $t \approx 19.9 \cdot 25\,\mathrm{min} \approx 498\,\mathrm{min}$, which is approximately $8.3\,\mathrm{h}$.
:::

## Pogoste napake

Most mistakes come from treating exponential growth as linear or as endless.

- **Adding instead of multiplying.** “In $20$ minutes $1000$ were added, so every $20$ minutes there are $1000$ more.” Wrong, because the new cells divide too. In each generation the number is multiplied by $2$: $N = N_0 \cdot 2^n$.
- **The number of generations is simply the ratio.** “There are $64$ times as many cells, so $64$ generations have passed.” The ratio is $2^n$, not $n$. From $64 = 2^6$ it follows that there were $6$ generations; in general $n = \dfrac{\log N - \log N_0}{\log 2}$.
- **The lag phase means dead or dormant cells.** The cells are very active at this time: they make enzymes and ribosomes. The number does not increase because they are not dividing yet.
- **The formula holds for the whole curve.** $N = N_0 \cdot 2^{t/g}$ describes only the exponential phase. Subtract the lag phase before it; after it comes the plateau.
- **Agar is food for bacteria.** Agar is only a gelling agent that most microbes do not break down. The nutrients are peptone, extracts, sugars and salts.

## Povzetek

- Bacteria divide by binary fission, so their number grows exponentially: $N = N_0 \cdot 2^n$, $n = t/g$.
- The generation time $g$ is the doubling time; we calculate it from $n = \dfrac{\log N - \log N_0}{\log 2}$ and $g = t/n$. It depends on the species and the conditions.
- Growth curve in a batch culture ($\log N$ against $t$): lag phase (adaptation), exponential phase (constant $g$), stationary phase (nutrients used up, balance), death phase.
- Media: liquid, semi-solid, solid (agar as a gelling agent); complex or synthetic; selective, differential, enrichment.
- On a solid medium a colony grows from a single cell, so we can count living cells (CFU/mL).

## Za izpit

You should be able to state:

- the precise definition of generation time and the conditions under which $N = N_0 \cdot 2^{t/g}$ holds (exponential phase, all cells divide with a constant $g$, no death), and the derivation of this equation;
- the derivation of $n = (\log N - \log N_0)/\log 2$ and $\mu = \ln 2 / g$, and why the exponential phase is a line on the graph of $\log N$ against $t$;
- the four phases of the growth curve of a batch culture with the cause of each, and how to read the duration of the lag phase from the graph;
- the classification of media by consistency, composition and purpose, with an example of each type;
- the calculation of CFU/mL from a colony count and the conditions under which the count is valid.

### Task 1

At $6.00$ we inoculate a flask of medium so that it contains $2.0 \cdot 10^{5}$ CFU/mL. At $9.00$ we dilute a sample to $10^{-4}$, plate $0.1\,\mathrm{mL}$ and count $52$ colonies the next day. At $12.00$ we dilute a sample to $10^{-6}$, plate $0.1\,\mathrm{mL}$ and count $133$ colonies. Between $9.00$ and $12.00$ the culture is in the exponential phase. Calculate the concentration of cells at both times, the generation time, the specific growth rate $\mu$ and the duration of the lag phase.

**Rešitev:**

1. At $9.00$: $N_1 = \dfrac{52}{0.1 \cdot 10^{-4}} = 5.2 \cdot 10^{6}$ CFU/mL.
2. At $12.00$: $N_2 = \dfrac{133}{0.1 \cdot 10^{-6}} = 1.33 \cdot 10^{9}$ CFU/mL. Both plates have between $30$ and $300$ colonies, so both counts are valid.
3. Number of generations: $\log N_2 - \log N_1 \approx 9.124 - 6.716 = 2.408$, $n = \dfrac{2.408}{0.301} \approx 8.0$. Check: $N_2/N_1 \approx 256 = 2^{8}$.
4. Generation time: $g = \dfrac{180\,\mathrm{min}}{8} = 22.5\,\mathrm{min}$, that is, $0.375\,\mathrm{h}$.
5. $\mu = \dfrac{\ln 2}{g} = \dfrac{0.693}{0.375\,\mathrm{h}} \approx 1.85\,\mathrm{h^{-1}}$.
6. Lag phase: the line of the exponential phase, extended backwards, reaches $N_0 = 2.0 \cdot 10^{5}$ this many generations before $9.00$: $n_0 = \dfrac{\log (5.2 \cdot 10^{6}) - \log (2.0 \cdot 10^{5})}{\log 2} = \dfrac{1.415}{0.301} \approx 4.70$.
7. This is $4.70 \cdot 22.5 \approx 106\,\mathrm{min}$ of exponential growth. From inoculation to $9.00$, $180\,\mathrm{min}$ passed, so $t_\mathrm{lag} \approx 180 - 106 = 74\,\mathrm{min}$.
8. Answer: at $9.00$ there were $5.2 \cdot 10^{6}$ and at $12.00$ there were $1.33 \cdot 10^{9}$ CFU/mL; the generation time is $22.5\,\mathrm{min}$, $\mu \approx 1.85\,\mathrm{h^{-1}}$, and the lag phase lasted approximately $74\,\mathrm{min}$ (a little over an hour).

### Task 2

State precisely the conditions under which $N = N_0 \cdot 2^{t/g}$ holds, and derive the equation. Prove that in the exponential phase the graph of $\log N$ against $t$ is a line, and derive the relationship $\mu = \ln 2 / g$. Decide, with justification, whether doubling the initial concentration of the limiting nutrient changes the gradient of the exponential phase and the height of the stationary phase.

**Rešitev:**

1. Conditions: the culture is in the exponential phase; every cell divides by binary fission with a constant generation time $g$; the cells do not die; the nutrients are in excess.
2. Derivation: after each generation there are twice as many cells, $N_k = 2N_{k-1}$, so after $n$ generations $N = 2^n N_0$; since $n = t/g$, we have $N = N_0 \cdot 2^{t/g}$.
3. You take logarithms: $\log N = \log N_0 + \dfrac{\log 2}{g}\,t$. This is a linear function of $t$, that is, a line with gradient $\log 2/g$ and y-intercept $\log N_0$.
4. The form $N = N_0\,e^{\mu t}$ must give $2N_0$ at $t = g$: $e^{\mu g} = 2$, so $\mu g = \ln 2$ and $\mu = \ln 2/g$.
5. Gradient: by the Monod equation the specific growth rate depends on the concentration of the limiting nutrient $S$ as $\mu = \mu_\mathrm{max}\,S/(K_S + S)$, where $\mu_\mathrm{max}$ is the maximum specific growth rate and $K_S$ is the concentration at which $\mu = \mu_\mathrm{max}/2$. In the exponential phase $S \gg K_S$ even at the original amount, so $\mu \approx \mu_\mathrm{max}$ and doubling $S$ does not change the gradient.
6. Plateau: the final density is proportional to the limiting nutrient consumed (a constant biomass yield per unit of nutrient), so with twice the amount it is approximately twice as high, provided that the nutrient remains limiting (nothing else runs out first); on a logarithmic axis it rises by $\log 2 \approx 0.3$.
7. Answer: the gradient stays the same, while the stationary phase is at approximately twice the cell density.

## Drugače: Kot zgodba

Ela the cell had been lying in a test tube in the fridge all week. One morning a laboratory technician transfers her to a warm, fresh medium. Ela does not divide at once. First she has to prepare for the new place: she makes enzymes for the nutrients she finds here and builds new ribosomes. This is her lag phase.

Then she divides. Her two daughters divide after the same length of time, and so do their daughters. The family doubles like clockwork, every $20$ minutes. This is the exponential phase.

After a few hours the flask is crowded. Food is running out and the water is turning acidic. Some cells are still dividing, others die, and the number settles. This is the stationary phase.

In the end there are more dead cells than new ones. The number of living cells falls, but a few descendants hold on for a long time. If one of them were transferred to a fresh medium, the story would begin again.

## Drugače: Korak za korakom s številkami

This is how you calculate growth when $g$ is given:

1. Convert the times to the same units (all to minutes).
2. Subtract the lag phase, if it is given.
3. Calculate $n = t/g$.
4. Calculate $2^n$. It helps to know that $2^{10} = 1024$, which is approximately $10^{3}$.
5. Multiply by $N_0$.

This is how you calculate $g$ when two measurements are given:

1. Check that both measurements are in the exponential phase.
2. Calculate $\log N - \log N_0$.
3. Divide by $\log 2 = 0.301$; you get $n$.
4. Calculate $g = t/n$.

An example of the second procedure is Example 2: the ratio is $64 = 2^6$, so $n = 6$ and $g = 240 : 6 = 40\,\mathrm{min}$.

## Drugače: Uporaba v stroki

- **Bioprocesses.** The inoculum for a fermenter is taken from a culture in the exponential phase so that the lag phase is short. From $g$ we calculate when the culture will reach the density for induction or harvest.
- **Food microbiology.** The shelf life of food and the time it may spend outside the fridge are estimated with predictive growth models: the lag phase and $g$ at a given temperature.
- **Quality control.** The number of microbes in water, food and medicines is determined by counting colonies (CFU/mL or CFU/g) on selective media.

## Drugače: Bolj natančno

Exponential growth is often written with the natural logarithm: $N = N_0 \, e^{\mu t}$, where $\mu$ is the **specific growth rate**. Since the number doubles in the time $g$, we have $\mu = \dfrac{\ln 2}{g}$. For $g = 20\,\mathrm{min}$ this gives $\mu \approx 2.1\,\mathrm{h^{-1}}$.

The growth rate depends on the concentration of the limiting nutrient $S$ (the Monod equation): $\mu = \mu_\mathrm{max} \dfrac{S}{K_S + S}$. When $S$ is large, $\mu \approx \mu_\mathrm{max}$, so in the exponential phase the food supply does not affect the gradient.

In a **continuous culture** (an open culture, in a chemostat) we constantly supply fresh medium and remove an equal volume. In this way we keep the culture in the exponential phase for a long time, with a growth rate determined by the inflow rate.

## Preveri se

? A laboratory technician adds bile salts and crystal violet to a medium so that only Gram-negative bacteria grow on the plate. What kind of medium is this?
+ selective
- differential
~ A differential medium distinguishes microbes by the appearance of their colonies but does not inhibit growth. Here the additives inhibit Gram-positive bacteria.
- enrichment
~ An enrichment medium is liquid and speeds up the growth of the microbe we are looking for; here others are being inhibited on a plate.
- synthetic
~ Synthetic only tells you that the composition is exactly known. It says nothing about what grows.
> A selective medium inhibits the growth of some groups. Bile salts and crystal violet inhibit Gram-positive bacteria.

? What is the correct order of the phases of the growth curve in a batch culture?
- exponential, lag, stationary, death
~ In a new medium the cells first adapt. Exponential growth comes only after the lag phase.
+ lag, exponential, stationary, death
- lag, exponential, death, stationary
~ When the nutrients run out, the number first settles. It starts to fall only later.
> First adaptation, then doubling with a constant $g$, then a plateau when the nutrients run out, and finally a decline in living cells.

? What happens if we transfer cells in the middle of the exponential phase to a fresh, identical medium at the same temperature?
- A long lag phase occurs again, just as after the first inoculation.
~ The lag phase is long when the cells have to adapt. Here the enzymes for this medium have already been made.
+ The cells go on growing exponentially, with almost no lag phase.
- The culture enters the stationary phase at once.
~ The stationary phase occurs when the nutrients run out. In a fresh medium there are enough of them.
> The cells are already adapted to this medium, so there is hardly any lag phase and growth continues with the same $g$.

? A culture of $100$ cells grows exponentially with $g = 15\,\mathrm{min}$. How many cells are there after $1$ hour?
- $500$
~ This is adding: $100 + 4 \cdot 100$. The cells double in each generation, so we multiply.
- $800$
~ This is $100 \cdot 4 \cdot 2$. The number of generations goes into the exponent: $2^4$, not $4 \cdot 2$.
+ $1600$
> $n = \dfrac{60\,\mathrm{min}}{15\,\mathrm{min}} = 4$, $N = 100 \cdot 2^4 = 1600$.

? The number of cells in the exponential phase increases from $10^{4}$ to $8 \cdot 10^{4}$ in $90$ minutes. What is the generation time?
- $11.25\,\mathrm{min}$
~ You get this if you divide the time by the ratio $8$. The ratio is $2^n$, so there are only $3$ generations.
+ $30\,\mathrm{min}$
- $90\,\mathrm{min}$
~ In $90$ minutes the number did not just double, it increased $8$-fold; that is three doublings.
> The ratio is $8 = 2^3$, so $n = 3$ and $g = \dfrac{90\,\mathrm{min}}{3} = 30\,\mathrm{min}$.

:::simboli
N | number of cells after time t | N = N_0 \cdot 2^n | – |
N_0 | initial number of cells | | – |
n | number of generations | n = \dfrac{t}{g} | – | holds only in the exponential phase
g | generation time | g = \dfrac{t}{n} | min | time in which the number of cells doubles
t | growth time | t = n \cdot g | min |
t_\mathrm{exp} | duration of the exponential phase | t_\mathrm{exp} = t_\mathrm{total} - t_\mathrm{lag} | h |
t_\mathrm{total} | total culture time | | h |
t_\mathrm{lag} | duration of the adaptation phase (lag phase) | | h | the cells do not divide during this time
\mu | specific growth rate | \mu = \dfrac{\ln 2}{g} | h^{-1} |
N_\mathrm{limit} | limiting number of cells | | g^{-1} |
t_\mathrm{limit} | time at which the number reaches the limit | t_\mathrm{limit} = t_\mathrm{lag} + g \cdot \dfrac{\log N_\mathrm{limit} - \log N_0}{\log 2} | min |
:::
