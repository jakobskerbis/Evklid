---
izvirnik: 1ec16c5d93b2
stanje: preverjeno
demo: ph
avtor: AI
---

## Zakaj se tega učimo

In 1909 the Danish chemist Søren Sørensen was working in the laboratory of the Carlsberg brewery in Copenhagen. He was studying enzymes, substances that speed up reactions in living things and in brewing beer. He noticed that an enzyme works well only at a certain acidity of the solution.

He had to write down the acidity precisely. At that time it was expressed with tiny numbers such as $0.0000001$, which are awkward to read and compare. So Sørensen introduced a short number: **pH**. Instead of the long decimal number he simply wrote $7$, because the one in $0.0000001$ stands in the seventh decimal place.

Today you meet pH everywhere. The label of the bottled water you buy on a trip often gives the pH. Agricultural experts draw maps of soil acidity so that they know where each plant will thrive.

## Razlaga

**1. A tempting but wrong picture.** Because we write pH as a number, it seems to work like a mark or a temperature: “A bigger number means more acid; pH $4$ is twice as acidic as pH $2$.” Both ideas are wrong. Let us correct them one by one.

**2. First correction: the direction of the scale.** pH is a number that tells you how acidic or basic an aqueous solution is. It usually has values from $0$ to $14$:

- $\mathrm{pH} < 7$: the solution is **acidic**,
- $\mathrm{pH} = 7$: the solution is **neutral** (e.g. pure water),
- $\mathrm{pH} > 7$: the solution is **basic** (alkaline).

The lower the pH, the more acidic the solution. The higher the pH, the more basic it is.

:::premisli
A classmate says: “$0$ points means no points, so a solution with $\mathrm{pH} = 0$ contains no acid.” Is he right? Why?
---
Just the opposite: $\mathrm{pH} = 0$ is a very acidic solution. The number $0$ does not mean “nothing” but the far left end of the scale, where the acidity is greatest.
:::

**3. Second correction: every step is a factor of ten.** Acidity depends on how many **oxonium ions** $\mathrm{H_3O^+}$ there are in the same volume of solution. These are the ions that form from acids in water (in simplified form we also write them as hydrogen ions $\mathrm{H^+}$). The more there are, the lower the pH.

The scale is **logarithmic**: when the pH falls by $1$, there are ten times more oxonium ions. It is similar with banknotes for €$1$, €$10$ and €$100$: each one is worth ten times more than the one before, not just one unit more.

| pH | Type | Oxonium ions compared with pH 7 |
|---|---|---|
| $7$ | neutral | $1$ times |
| $6$ | slightly acidic | $10$ times more |
| $5$ | acidic | $100$ times more |
| $4$ | acidic | $1000$ times more |
| $3$ | strongly acidic | $10\,000$ times more |

So a solution with $\mathrm{pH} = 3$ is ten times more acidic than a solution with $\mathrm{pH} = 4$ and a hundred times more acidic than a solution with $\mathrm{pH} = 5$. On the basic side the same holds in the opposite direction: each step up means ten times fewer oxonium ions.

In the simulation below (“pH scale”), set the slider to $3$, then to $5$. Watch the value of $[\mathrm{H_3O^+}]$ in the readout under the buttons: the exponent changes from $-3$ to $-5$. Since $10^{-3} = 0.001$ and $10^{-5} = 0.00001$, this means a hundred times fewer ions.

**4. How we measure pH.**

- **Universal indicator paper**: we dip it into the solution, it changes colour, and we compare the colour with the colour chart on the packaging. Red and orange mean acidic, green neutral, blue and violet basic. We get an approximate value, accurate to a whole unit or worse.
- **Red cabbage juice**: a home indicator. In an acidic solution it is red to pink, in a neutral one purple, in a basic one blue, green and, when very basic, yellow.
- **pH meter**: an electronic device with an electrode that measures the pH and shows it as a number, to one decimal place or more precisely. Before measuring we calibrate it with solutions of known pH.
- **Individual indicators** (e.g. litmus, phenolphthalein) do not show the pH value but only the range. Litmus is red in an acidic solution and blue in a basic one. Phenolphthalein is colourless in acidic and neutral solutions and pinkish violet in a basic one.

**5. Everyday examples (approximate values).**

| Substance | Approximate pH |
|---|---|
| stomach juice | about $1.5$–$3$ |
| lemon juice | about $2$ |
| vinegar | about $3$ |
| coffee | about $5$ |
| pure water | $7$ |
| blood | about $7.4$ |
| soap | about $9$–$10$ |
| household bleach | about $12$–$13$ |

The values are only a guide, since they vary with the product and the concentration.

**6. Why pH matters.** Many processes work only in a narrow pH range, just like Sørensen's enzymes. Blood has a pH between about $7.35$ and $7.45$; even a small deviation is dangerous. Skin is slightly acidic, so skin care products are often adapted to this. In a swimming pool the pH is kept slightly above $7$ so that the water does not irritate the eyes. Fish do not survive in water that is too acidic.

Soil has its own pH too. On the map of soil acidity, soils on limestone, of which there is a lot in Slovenia, are often neutral to slightly basic. On other rocks and in peaty ground they are often acidic. Blueberries thrive in acidic soil, around $\mathrm{pH} = 5$.

:::premisli
You dilute lemon juice with $\mathrm{pH} = 2$ strongly with water. Predict: does the pH go up or down? Can it rise above $7$ if you keep adding water?
---
The pH goes up, because there are fewer oxonium ions in the same volume. It approaches $7$ but does not go above $7$: adding water does not turn an acidic solution into a basic one.
:::

**7. Caution.** Very acidic (pH close to $0$) and very basic (pH close to $14$) solutions are corrosive. We work with them only with safety goggles and gloves.

## Rešeni primeri

### Example 1 (easier): samples from a trip

On a school trip you measure the pH of three samples: spring water has $\mathrm{pH} = 7.8$, sparkling mineral water $\mathrm{pH} = 5.5$, and orange juice $\mathrm{pH} = 3.5$. Arrange them from the most acidic to the most basic and say for each whether it is acidic, neutral or basic.

**Podatki:** spring $\mathrm{pH} = 7.8$, mineral water $\mathrm{pH} = 5.5$, orange juice $\mathrm{pH} = 3.5$
**Iščemo:** the order by acidity and the type of each sample

:::formula
$\mathrm{pH} < 7$: acidic; $\mathrm{pH} = 7$: neutral; $\mathrm{pH} > 7$: basic. A lower pH means more acidic.
:::

**Rešitev:**

1. We arrange the values from smallest to largest, because a lower pH means more acidic: $3.5 < 5.5 < 7.8$.
2. Orange juice: $3.5 < 7$, so it is **acidic**.
3. Mineral water: $5.5 < 7$, so it is **slightly acidic**. It is acidic because of the dissolved carbon dioxide that makes the bubbles.
4. Spring water: $7.8 > 7$, so it is **slightly basic**.
5. Answer: from the most acidic to the most basic they are orange juice, mineral water and spring water.

### Example 2: two fields on the soil map

Two fields are marked on a map of soil acidity. The first has $\mathrm{pH} = 5$, the second $\mathrm{pH} = 7$. Which soil is more acidic, and how many times more oxonium ions are there in its soil solution?

**Podatki:** $\mathrm{pH_1} = 5$, $\mathrm{pH_2} = 7$
**Iščemo:** which soil is more acidic and how many times more oxonium ions it has

:::formula
A lower pH means more acidic. Each pH unit means $10$ times more oxonium ions.
:::

**Rešitev:**

1. The first field has the lower pH, so its soil is more acidic.
2. The difference in pH is $7 - 5 = 2$ units.
3. Each unit means a factor of $10$, so the difference is $10 \cdot 10 = 100$.
4. Warning: not “twice”, although the difference is only $2$. The scale is logarithmic.
5. Answer: the soil in the first field is more acidic; it contains a hundred times more oxonium ions than the soil in the second.

### Example 3 (harder): a lake after acid rain

A lake has $\mathrm{pH} = 6$. After a period of acid rain its water contains ten times more oxonium ions. What is the new pH? What would it be if there were a hundred times more ions than at the start?

**Podatki:** initial $\mathrm{pH} = 6$; $10$ times more oxonium ions; second possibility $100$ times more
**Iščemo:** the new pH in both cases

:::formula
$10$ times more oxonium ions $\rightarrow$ the pH falls by $1$. $100$ times more $\rightarrow$ the pH falls by $2$.
:::

**Rešitev:**

1. More oxonium ions means more acidic, so the pH falls.
2. Ten times more ions is one step on the scale: $6 - 1 = 5$. The lake now has $\mathrm{pH} = 5$, which already harms many species of fish.
3. A hundred times more ions: how many steps is that, and what is the pH? Calculate it yourself, then check.

:::premisli
What is the pH of the lake if there are a hundred times more oxonium ions than at $\mathrm{pH} = 6$?
---
$100 = 10 \cdot 10$, which is two steps. The new pH is $6 - 2 = 4$.
:::

## Pogoste napake

- **Bigger number, more acid.** Wrong reasoning: “pH $10$ is greater than pH $3$, so it is more acidic.” The scale runs the other way. Correction: a lower pH means more acidic, a higher pH more basic.
- **Linear thinking.** Wrong: “pH $2$ and pH $4$ differ by $2$, so the difference is twofold.” Each unit means a factor of $10$. Correction: two units are $10 \cdot 10 = 100$ times.
- **pH 0 means “no acid”.** Zero on the scale is not an empty container but the extreme acidic end. The neutral value is $7$.
- **With enough water an acid becomes basic.** Dilution only brings the pH closer to $7$. Correction: an acidic solution becomes basic only if you add a base.
- **Indicator paper is as precise as a pH meter.** You compare the colour with a chart, so you get only an approximate value. For tenths you need a pH meter.

## Povzetek

- pH tells you how acidic or basic an aqueous solution is; it usually has values from $0$ to $14$. It was introduced by Søren Sørensen in 1909.
- $\mathrm{pH} < 7$ acidic, $\mathrm{pH} = 7$ neutral, $\mathrm{pH} > 7$ basic. A lower pH means more acidic.
- A change in pH of $1$ means a tenfold change in the number of oxonium ions $\mathrm{H_3O^+}$ in the same volume; a change of $2$ a hundredfold one.
- We measure pH with universal indicator paper or red cabbage juice (approximately) or with a pH meter (more precisely).
- Dilution with water only brings the pH closer to $7$.
- Importance: blood about $7.4$, slightly acidic skin, swimming pools, fish in lakes, plants in soil. Very acidic and very basic solutions are corrosive.

## Drugače: Kot zgodba

In the 1930s lemon growers in California had to check the acidity of lemon juice quickly. Colour indicators were not good enough for them, because it was hard to read the colour reliably in the juice. So the chemist Arnold Beckman built them an electronic device that showed the acidity with a pointer on a scale.

Today's pH meter developed from this device. The story shows two ways of measuring that you use too. The colour of an indicator is quick and cheap but approximate. An electronic measurement gives a precise number, but you have to calibrate it first.

So Sørensen gave acidity a number, and Beckman a device that measures this number.

## Drugače: Korak za korakom s številkami

Task: determine what kind of solution it is, and compare two solutions.

| Solution | pH | Comparison with $7$ | Type |
|---|---|---|---|
| X | $1$ | $1 < 7$ | very acidic |
| Y | $6$ | $6 < 7$ | slightly acidic |
| Z | $7$ | $7 = 7$ | neutral |
| W | $13$ | $13 > 7$ | very basic |

Comparing X and Y:

1. Difference: $6 - 1 = 5$ pH units.
2. Each unit means a factor of $10$, so $10 \cdot 10 \cdot 10 \cdot 10 \cdot 10 = 100\,000$.
3. Solution X has $100\,000$ times more oxonium ions than Y.

This comparison shows why a solution with $\mathrm{pH} = 1$ is so much more dangerous than a solution with $\mathrm{pH} = 6$, although the numbers seem close.

## Drugače: Bolj natančno

pH is defined by the amount concentration of oxonium ions:

$$\mathrm{pH} = -\log\, c(\mathrm{H_3O^+})$$

where $c(\mathrm{H_3O^+})$ is expressed in $\mathrm{mol/L}$. For pure water at $25\,^\circ\mathrm{C}$ we have $c(\mathrm{H_3O^+}) = 10^{-7}\,\mathrm{mol/L}$, so $\mathrm{pH} = 7$.

If $c(\mathrm{H_3O^+}) = 10^{-3}\,\mathrm{mol/L}$, then $\mathrm{pH} = 3$. If $c(\mathrm{H_3O^+}) = 10^{-5}\,\mathrm{mol/L}$, then $\mathrm{pH} = 5$. The ratio of the concentrations is $\dfrac{10^{-3}}{10^{-5}} = 100$, which confirms the hundredfold difference.

Note: in Year 8 of primary school we do not formally calculate with logarithms; what matters is the idea that one step on the scale means a tenfold change in concentration. The value $\mathrm{pH} = 7$ for a neutral solution holds at $25\,^\circ\mathrm{C}$.

## Preveri se

? Which value does not belong with the other three?
- $\mathrm{pH} = 2$
~ $2$ is indeed the most acidic value, but it is still acidic, just like $4.5$ and $6$.
- $\mathrm{pH} = 6$
~ $6$ is close to $7$, but it is still below $7$, so it is acidic like the other two.
+ $\mathrm{pH} = 8$
- $\mathrm{pH} = 4.5$
~ A value that is not a whole number is quite normal. $4.5 < 7$, so it is acidic.
> The values $2$, $4.5$ and $6$ are below $7$, so they are acidic. Only $8$ is above $7$, so it is basic.

? Solution A has $\mathrm{pH} = 2$ and solution B has $\mathrm{pH} = 5$. How many times more oxonium ions are there in A than in the same volume of B?
- $3$ times
~ That is the difference of the numbers. Each pH unit is a factor of $10$, not $1$.
- $30$ times
~ Here the factor $10$ has been multiplied by $3$. Three steps are $10 \cdot 10 \cdot 10$.
+ $1000$ times
> The difference is $5 - 2 = 3$ units, so there are $10 \cdot 10 \cdot 10 = 1000$ times more oxonium ions in A.

? We dilute vinegar with $\mathrm{pH} = 3$ strongly with water. What happens to the pH?
- It goes down, because we have added liquid.
~ With water there are fewer oxonium ions in the same volume, so the solution is less acidic and the pH is higher.
+ It goes up towards $7$ but stays below $7$.
- It goes above $7$, the solution becomes basic.
~ Water is neutral. Without an added base the pH does not go above $7$.
> A diluted acid is less acidic, so the pH rises. It approaches the pH of water, $7$, but does not go above it.

? A student compares solutions with $\mathrm{pH} = 4$ and $\mathrm{pH} = 6$. (1) The difference is $6 - 4 = 2$. (2) A higher pH means more acidic, so the solution with pH $6$ is more acidic. (3) Two units mean $10 \cdot 10 = 100$ times. Which step is wrong?
- step (1)
~ The difference is calculated correctly: $6 - 4 = 2$.
+ step (2)
- step (3)
~ Two units are indeed a factor of $100$. The mistake is in the direction of the scale.
- none
~ One of the steps reverses the direction of the scale.
> A lower pH means more acidic, so it is the solution with $\mathrm{pH} = 4$ that is a hundred times more acidic.

? On a trip you buy bottled water. The label says $\mathrm{pH} = 7.8$. What does this mean?
- The water is strongly basic and corrosive.
~ Solutions close to $14$ are corrosive. $7.8$ is only slightly above the neutral value.
- The water is acidic, because the pH is below $14$.
~ The boundary between acidic and basic is $7$, not $14$.
+ The water is slightly basic and suitable for drinking.
> $7.8 > 7$, so the water is slightly basic. A lot of spring water has such a value; drinking water usually has a pH between about $6.5$ and $9.5$.

:::simboli
\mathrm{pH} | pH value (a measure of the acidity of a solution) | \mathrm{pH} = -\log\, c(\mathrm{H_3O^+}) | – | below 7 acidic, 7 neutral, above 7 basic
c | amount concentration of oxonium ions | | mol/L | $c(\mathrm{H_3O^+})$; in pure water $10^{-7}$ mol/L
:::
