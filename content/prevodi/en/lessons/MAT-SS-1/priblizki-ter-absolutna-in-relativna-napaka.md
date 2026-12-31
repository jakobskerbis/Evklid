---
izvirnik: 4a0131c53954
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An app on your phone tells you that it is $4.0\,\mathrm{km}$ from the car park to the mountain hut. The sign at the hut says $4.3\,\mathrm{km}$. On the same day the navigation for the drive from Gorenjska (the Alpine north-west of Slovenia) to the sea shows $105\,\mathrm{km}$, while the counter in the car shows $105.3\,\mathrm{km}$ at the end.

Both times the phone was wrong by $0.3\,\mathrm{km}$. But was the error equally bad? On a hike $300\,\mathrm{m}$ of extra walking is a noticeable difference, while on the drive to the sea almost nobody notices it.

The numbers we calculate with in the real world are almost always **approximations**: readings of a thermometer, a rain gauge, a tape measure or a stopwatch. So we must be able to say two things: by how much an approximation can be wrong, and whether this error is large or small. In this topic we build up these two things step by step, and at the end we also estimate how errors carry over into a sum, a difference, a product and a quotient.

## Razlaga

**1. Approximation and rounding to decimal places.** Irrational numbers such as $\sqrt{2}$ and $\pi$ cannot be written out to the end, since their decimal form is infinite and non-recurring. So we take a **finite decimal approximation** and write $\approx$.

We round by looking at the first digit that we drop. If it is $0$, $1$, $2$, $3$ or $4$, we leave the last digit we keep as it is. If it is $5$ or more, we increase it by $1$.

For $\sqrt{2} = 1.41421\ldots$ and $\pi = 3.14159\ldots$ we get:

| decimal places | $\sqrt{2}$ | $\pi$ |
|---|---|---|
| $1$ | $1.4$ | $3.1$ |
| $2$ | $1.41$ | $3.14$ |
| $3$ | $1.414$ | $3.142$ |

For $\pi$ to three decimal places the dropped digit is $5$, so the $1$ increases to $2$.

*A one-line check:* round $2.71828$ to two decimal places. Solution: $2.72$, because the dropped digit is $8$.

**2. Rounding to place values.** We round large numbers to tens, hundreds or thousands. Triglav, the highest mountain in Slovenia, is $2864\,\mathrm{m}$ high. To the nearest hundred this is $2900\,\mathrm{m}$, to the nearest thousand $3000\,\mathrm{m}$. We fill the places cut off with zeros so that the number keeps its size: $29$ would be wrong.

We always round from the **original** number, never in several steps. The number $2.449$ to one decimal place is $2.4$. If you first round to $2.45$ and then once more, you get the wrong result $2.5$.

*A one-line check:* what is $2864$ to the nearest ten? Solution: $2860$.

**3. Absolute error.** Let $x$ be the exact value and $\bar{x}$ its approximation. The **absolute error** is the distance between them on the number line:

$$\Delta x = |\bar{x} - x|$$

For $\pi \approx 3.14$ we have $\Delta x = |3.14 - 3.14159\ldots| \approx 0.0016$. When rounding to two decimal places the absolute error never exceeds $0.005$, and to one decimal place it never exceeds $0.05$: this is half a unit of the last decimal place kept.

In a measurement we do not know the exact value. Then $\Delta x$ is the **error bound**, determined by the measuring instrument (e.g. half of the smallest division). Writing $h = (42 \pm 1)\,\mathrm{cm}$ for the depth of the snow cover means that the exact value lies in the interval $[41, 43]$:

:::risba premica
opis: A number line from 40 to 44 centimetres. The measured value 42 is marked with a dot. The interval from 41 to 43 is coloured: the exact value lies there. From 42 to each endpoint is 1 centimetre, which is the absolute error.
od: 40
do: 44
korak: 1
interval: 41 .. 43 | exact value
točka: 42 | measured
:::

The absolute error has the same unit as the quantity.

*A one-line check:* in which interval is the exact value if $t = (12.0 \pm 0.2)\,\mathrm{s}$? Solution: $[11.8,\ 12.2]$.

In the simulation below (“Place values and rounding”) round the initial number $3\,405\,127$ to thousands and then to ten thousands. The digit to the right of the chosen place decides, so you get $3\,405\,000$ and $3\,410\,000$. Also calculate the absolute errors of both approximations: $127$ and $4873$.

**4. Relative error.** Let us return to the phone. The absolute error is $0.3\,\mathrm{km}$ both times, but for the hut this is a large part of the distance and for the sea a small one. This proportion is the **relative error**:

$$\delta x = \frac{\Delta x}{|x|}$$

Since we do not know the exact $x$ in a measurement, we simply divide by the approximation $|\bar{x}|$; the difference is negligible. The relative error has no unit, and we often write it as a percentage (we multiply by $100\,\%$).

For the hut it is $\dfrac{0.3}{4.3} \approx 7.0\,\%$, for the sea $\dfrac{0.3}{105.3} \approx 0.28\,\%$. Now the difference can be seen in the numbers.

:::premisli
You measure a bird's feather as $(18.0 \pm 0.5)\,\mathrm{cm}$ and a tree as $(24.0 \pm 0.5)\,\mathrm{m}$. Which measurement would you trust more? Predict, then check with the relative error.
---
The measurement of the tree. The absolute error is smaller for the feather ($0.5\,\mathrm{cm}$ against $0.5\,\mathrm{m}$), but the relative error is larger: $\dfrac{0.5}{18} \approx 2.8\,\%$ against $\dfrac{0.5}{24} \approx 2.1\,\%$. We compare accuracy with the relative error.
:::

**5. The error of a sum and a difference.** At two measuring sites $x = (12 \pm 1)\,\mathrm{mm}$ and $y = (8 \pm 1)\,\mathrm{mm}$ of rain fell. In the worst case both errors happen in the same direction, so the **absolute errors are added**:

$$\Delta(x + y) \le \Delta x + \Delta y \qquad \Delta(x - y) \le \Delta x + \Delta y$$

With a difference the errors are *added* too: the smallest $x$ and the largest $y$ give the smallest difference. The sum is $(20 \pm 2)\,\mathrm{mm}$.

*A one-line check:* what is $(30 \pm 0.5)\,\mathrm{m} - (10 \pm 0.5)\,\mathrm{m}$? Solution: $(20 \pm 1)\,\mathrm{m}$.

**6. The error of a product and a quotient.** A meadow is a rectangle with sides $a = (40 \pm 0.5)\,\mathrm{m}$ and $b = (25 \pm 0.5)\,\mathrm{m}$. The area is $S = 1000\,\mathrm{m^2}$. Here we cannot add the absolute errors: $0.5\,\mathrm{m} + 0.5\,\mathrm{m}$ is in metres, while the area is in square metres. With a product and a quotient the **relative errors are approximately added**:

$$\delta(x \cdot y) \approx \delta x + \delta y \qquad \delta\!\left(\frac{x}{y}\right) \approx \delta x + \delta y$$

The rule is an **estimate**, not an exact equality. Let us check it on the meadow in both ways:

- exactly: lower limit $39.5 \cdot 24.5 = 967.75$, upper limit $40.5 \cdot 25.5 = 1032.75$, the error of $S$ is up to $32.75\,\mathrm{m^2}$;
- estimate: lower limit $1000 - 32.5 = 967.5$, upper limit $1000 + 32.5 = 1032.5$, the error of $S$ is $32.5\,\mathrm{m^2}$.

Estimate: $\delta a + \delta b = \dfrac{0.5}{40} + \dfrac{0.5}{25} = 0.0325$, that is, $3.25\,\%$ of $1000\,\mathrm{m^2}$, which is $32.5\,\mathrm{m^2}$. The exact limit is $1032.75 - 1000 = 32.75\,\mathrm{m^2}$. The difference $0.25\,\mathrm{m^2}$ is exactly $0.5 \cdot 0.5$, a small corner that the estimate leaves out (see the section “In a picture”).

:::premisli
Suppose that only the side $a$ was measured $0.5\,\mathrm{m}$ too short. Predict: by how many square metres is the area wrong? What does this tell you about adding absolute errors for a product?
---
By a whole strip $b \cdot \Delta a = 25 \cdot 0.5 = 12.5\,\mathrm{m^2}$, not just by $0.5$. In a sum the two data have the same unit and their errors are added directly. In a product each error is also multiplied by the other data item, and the units do not match. The relative error has no unit and tells us what proportion changes, so we can add it.
:::

A typical example of a quotient is speed $v = \dfrac{s}{t}$: the relative error of the speed is approximately the sum of the relative errors of the distance and the time. So with speed it does not matter which data item has the larger absolute error, but which has the larger relative error.

## Rešeni primeri

### Example 1 (easier): the height of Triglav

Triglav is $2864\,\mathrm{m}$ high. A tourist leaflet rounds this to the nearest hundred, a children's book to the nearest thousand. Calculate both absolute and relative errors.

**Podatki:** exact value $x = 2864\,\mathrm{m}$; the approximations to the nearest hundred and to the nearest thousand
**Iščemo:** $\Delta x$ and $\delta x$ for both approximations

:::formula
$\Delta x = |\bar{x} - x|$, $\quad \delta x = \dfrac{\Delta x}{|x|}$
:::

**Rešitev:**

1. To the nearest hundred: the dropped tens digit is $6$, so $\bar{x} = 2900\,\mathrm{m}$.
2. $\Delta x = |2900 - 2864| = 36\,\mathrm{m}$, because we are measuring the distance between the numbers.
3. $\delta x = \dfrac{36}{2864} \approx 0.013 = 1.3\,\%$.
4. To the nearest thousand: $\bar{x} = 3000\,\mathrm{m}$, $\Delta x = 136\,\mathrm{m}$, $\delta x = \dfrac{136}{2864} \approx 4.7\,\%$.
5. Answer: the leaflet is wrong by $36\,\mathrm{m}$ ($1.3\,\%$), the book by $136\,\mathrm{m}$ ($4.7\,\%$).

### Example 2: how much snow melted

Yesterday a meteorologist measured a snow cover of $h_1 = (42 \pm 1)\,\mathrm{cm}$, today $h_2 = (35 \pm 1)\,\mathrm{cm}$. How much snow melted, and how accurately do we know this?

**Podatki:** $h_1 = 42\,\mathrm{cm}$, $\Delta h_1 = 1\,\mathrm{cm}$, $h_2 = 35\,\mathrm{cm}$, $\Delta h_2 = 1\,\mathrm{cm}$
**Iščemo:** the difference $d = h_1 - h_2$, its absolute error $\Delta d$ and relative error $\delta d$

:::formula
$\Delta(h_1 - h_2) \le \Delta h_1 + \Delta h_2$, $\quad \delta d = \dfrac{\Delta d}{d}$
:::

**Rešitev:**

1. $d = 42 - 35 = 7\,\mathrm{cm}$.
2. With a difference the absolute errors are added: $\Delta d = 1 + 1 = 2\,\mathrm{cm}$.
3. $\delta d = \dfrac{2}{7} \approx 0.29 = 29\,\%$.
4. For comparison: each measurement on its own has only $\dfrac{1}{42} \approx 2.4\,\%$ and $\dfrac{1}{35} \approx 2.9\,\%$ respectively.
5. Answer: $(7 \pm 2)\,\mathrm{cm}$ of snow melted. The relative error of the difference is almost $30\,\%$, because we subtracted two similar numbers.

### Example 3 (harder): the speed of a stream

To measure the speed of a stream, Nika drops a leaf into the water. The leaf floats $s = (50 \pm 0.5)\,\mathrm{m}$ in a time of $t = (40 \pm 1)\,\mathrm{s}$.
a) Estimate the speed and its error.
b) How accurately would she have to measure the time for the relative error of the speed to be at most $2\,\%$?

**Podatki:** $s = 50\,\mathrm{m}$, $\Delta s = 0.5\,\mathrm{m}$, $t = 40\,\mathrm{s}$, $\Delta t = 1\,\mathrm{s}$; target $\delta v \le 2\,\%$
**Iščemo:** $v$, $\delta v$, $\Delta v$; the largest permitted $\Delta t$

:::formula
$v = \dfrac{s}{t}$, $\quad \delta v \approx \delta s + \delta t$, $\quad \Delta v \approx \delta v \cdot v$
:::

**Rešitev:**

1. $v = \dfrac{50}{40} = 1.25\,\mathrm{m/s}$.
2. $\delta s = \dfrac{0.5}{50} = 0.01 = 1\,\%$ and $\delta t = \dfrac{1}{40} = 0.025 = 2.5\,\%$.
3. Quotient: we add the relative errors, $\delta v \approx 1\,\% + 2.5\,\% = 3.5\,\%$.
4. $\Delta v \approx 0.035 \cdot 1.25 \approx 0.044\,\mathrm{m/s}$, so $v \approx (1.25 \pm 0.04)\,\mathrm{m/s}$.
5. b) The distance stays the same, $\delta s = 1\,\%$, so at most $2\,\% - 1\,\% = 1\,\%$ remains for the time.
6. $\Delta t \le 0.01 \cdot 40 = 0.4\,\mathrm{s}$.
7. Answer: the stream flows at a speed of approximately $(1.25 \pm 0.04)\,\mathrm{m/s}$. The larger part of the error comes from the time; for $2\,\%$ she would have to measure the time to an accuracy of $0.4\,\mathrm{s}$.

### Example 4: now it's your turn

A field of sunflowers is a rectangle with sides $(120 \pm 1)\,\mathrm{m}$ and $(80 \pm 1)\,\mathrm{m}$. Estimate the area and its absolute error.

**Podatki:** $a = 120\,\mathrm{m}$, $\Delta a = 1\,\mathrm{m}$, $b = 80\,\mathrm{m}$, $\Delta b = 1\,\mathrm{m}$
**Iščemo:** $S$, $\delta S$ and $\Delta S$

:::formula
$S = a \cdot b$, $\quad \delta S \approx \delta a + \delta b$, $\quad \Delta S \approx \delta S \cdot S$
:::

**Rešitev:**

1. $S = 120 \cdot 80 = 9600\,\mathrm{m^2}$.
2. $\delta a = \dfrac{1}{120}$ and $\delta b = \dfrac{1}{80}$.
3. Add the relative errors and calculate $\Delta S$, then check:

:::premisli
What are $\delta S$ and $\Delta S$?
---
$\delta S \approx \dfrac{1}{120} + \dfrac{1}{80} \approx 0.021 = 2.1\,\%$ and $\Delta S \approx 9600 \cdot \left(\dfrac{1}{120} + \dfrac{1}{80}\right) = 200\,\mathrm{m^2}$. The area is $(9600 \pm 200)\,\mathrm{m^2}$. The exact limits are $119 \cdot 79 = 9401$ and $121 \cdot 81 = 9801$, which agrees well with the estimate.
:::

## Pogoste napake

- **With a difference I subtract the errors.** “$(42 \pm 1) - (35 \pm 1) = 7 \pm 0$.” Wrong, because the first measurement can be wrong upwards and the second downwards. Correction: add the absolute errors with a difference too, $\Delta d = 2\,\mathrm{cm}$.
- **With a product I add the absolute errors.** “The area of the meadow has an error of $0.5 + 0.5 = 1\,\mathrm{m^2}$.” Wrong: metres and square metres cannot be added, and the error of a side is multiplied by the other side. Correction: add the relative errors, then multiply by $S$.
- **With a sum I add the relative errors.** For $(12 \pm 1) + (8 \pm 1)$ you get $\dfrac{1}{12} + \dfrac{1}{8} \approx 21\,\%$ instead of the correct $\dfrac{2}{20} = 10\,\%$. Correction: sum and difference → absolute errors; product and quotient → relative errors.
- **A small absolute error means an accurate measurement.** A feather with an error of $0.5\,\mathrm{cm}$ is measured less accurately than a tree with an error of $0.5\,\mathrm{m}$. Correction: compare accuracy with the relative error.
- **Rounding in several steps.** $2.449 \to 2.45 \to 2.5$ is wrong. Correction: always round from the original number, $2.449 \approx 2.4$.

## Povzetek

- We write an **approximation** with $\approx$.
- We round according to the first dropped digit: $0$–$4$ down, $5$–$9$ up.
- We always round from the original number.
- When rounding to place values, we replace the places cut off with zeros.

The **absolute error** has the unit of the quantity:

$$\Delta x = |\bar{x} - x|$$

- In a measurement $\Delta x$ is the error bound.
- $x = \bar{x} \pm \Delta x$ means the interval $[\bar{x} - \Delta x, \bar{x} + \Delta x]$.

The **relative error** has no unit and is often given as a percentage:

$$\delta x = \dfrac{\Delta x}{|x|} \approx \dfrac{\Delta x}{|\bar{x}|}$$

- We compare accuracy with the relative error.

| calculation | we add |
|:-:|:-:|
| $a \pm b$ | the absolute errors |
| $a \cdot b$, $a : b$ | the relative errors |

- The difference of similar numbers has a large relative error.
- With a product and a quotient the sum of the relative errors is only an estimate; the exact limit is slightly larger.

## Ponovitev

**Formule**
- $\Delta x = |\bar{x} - x|$, $x = \bar{x} \pm \Delta x$ (learn by heart)
- $\delta x = \frac{\Delta x}{|x|} \approx \frac{\Delta x}{|\bar{x}|}$ (learn by heart)
- $\Delta(x \pm y) \le \Delta x + \Delta y$ (learn by heart)
- $\delta(x \cdot y) \approx \delta x + \delta y$, $\delta\left(\frac{x}{y}\right) \approx \delta x + \delta y$ (learn by heart)

**Postopek**
1. Write the data as $\bar{x} \pm \Delta x$.
2. With a sum or difference add the absolute errors.
3. With a product or quotient calculate the relative errors and add them.
4. Multiply the relative error by the result to get the absolute error.
5. Round in one step, from the original number.

**Pazi na**
- With a difference add the errors, never subtract them.
- With a product do not add the absolute errors but the relative ones.
- Compare the accuracy of measurements with the relative error, not the absolute one.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Round the fraction $\dfrac{2}{3}$ to two decimal places. Calculate the absolute error of this approximation (write it as a fraction) and the relative error as a percentage.

**Rešitev:**

1. $\dfrac{2}{3} = 0.666\ldots$; the first dropped digit is $6$, so the approximation is $\bar{x} = 0.67$.
2. $\Delta x = \left|0.67 - \dfrac{2}{3}\right| = \left|\dfrac{67}{100} - \dfrac{2}{3}\right| = \left|\dfrac{201 - 200}{300}\right| = \dfrac{1}{300}$.
3. $\delta x = \dfrac{\Delta x}{|x|} = \dfrac{1}{300} : \dfrac{2}{3} = \dfrac{1}{300} \cdot \dfrac{3}{2} = \dfrac{1}{200} = 0.005 = 0.5\,\%$.
4. Answer: $\dfrac{2}{3} \approx 0.67$, the absolute error is $\dfrac{1}{300}$, the relative error $0.5\,\%$.

**Točkovanje:** 1 mark for the approximation $0.67$; 1 mark for the absolute error $\dfrac{1}{300}$; 1 mark for the relative error $0.5\,\%$.

### Question 2: shorter structured question, 6 marks, Paper 2 (with calculator)

A rectangular wooden board has measured sides $a = (2.40 \pm 0.01)\,\mathrm{m}$ and $b = (0.85 \pm 0.01)\,\mathrm{m}$, and its mass is $m = (30.6 \pm 0.2)\,\mathrm{kg}$. Round the absolute errors to two decimal places; write the relative errors as percentages and round them to two decimal places.

a) Calculate the perimeter $o$ of the board and its absolute error $\Delta o$. (2 marks)
b) Calculate the area $S$ of the board and estimate its relative error $\delta S$ and absolute error $\Delta S$. (2 marks)
c) Calculate the mass of one square metre of the board $q = \dfrac{m}{S}$ and estimate its relative error $\delta q$ and absolute error $\Delta q$. (2 marks)

**Rešitev:**

1. a) $o = 2a + 2b = 2 \cdot 2.40 + 2 \cdot 0.85 = 6.50\,\mathrm{m}$.
2. a) The perimeter is the sum of four measured lengths $a + a + b + b$, so the absolute errors are added: $\Delta o = 0.01 \cdot 4 = 0.04\,\mathrm{m}$. So $o = (6.50 \pm 0.04)\,\mathrm{m}$.
3. b) $S = 2.40 \cdot 0.85 = 2.04\,\mathrm{m^2}$.
4. b) $\delta a = \dfrac{0.01}{2.40} \approx 0.004167$ and $\delta b = \dfrac{0.01}{0.85} \approx 0.011765$. With a product the relative errors are added: $\delta S \approx 0.015931 \approx 1.59\,\%$.
5. b) $\Delta S \approx \delta S \cdot S \approx 0.015931 \cdot 2.04 \approx 0.0325\,\mathrm{m^2}$, rounded $0.03\,\mathrm{m^2}$.
6. c) $q = \dfrac{30.6}{2.04} = 15\,\mathrm{kg/m^2}$.
7. c) $\delta m = \dfrac{0.2}{30.6} \approx 0.006536$. With a quotient the relative errors are added: $\delta q \approx \delta m + \delta S \approx 0.006536 + 0.015931 = 0.022467 \approx 2.25\,\%$.
8. c) $\Delta q \approx \delta q \cdot q \approx 0.022467 \cdot 15 \approx 0.337\,\mathrm{kg/m^2}$, rounded $0.34\,\mathrm{kg/m^2}$.
9. Answer: $o = (6.50 \pm 0.04)\,\mathrm{m}$; $S = 2.04\,\mathrm{m^2}$, $\delta S \approx 1.59\,\%$, $\Delta S \approx 0.03\,\mathrm{m^2}$; $q = 15\,\mathrm{kg/m^2}$, $\delta q \approx 2.25\,\%$, $\Delta q \approx 0.34\,\mathrm{kg/m^2}$.

**Točkovanje:** a) 1 mark for $o = 6.50\,\mathrm{m}$; 1 mark for $\Delta o = 0.04\,\mathrm{m}$ (adding the absolute errors). b) 1 mark for $\delta S \approx 1.59\,\%$ (adding the relative errors); 1 mark for $S = 2.04\,\mathrm{m^2}$ and $\Delta S \approx 0.03\,\mathrm{m^2}$. c) 1 mark for $q = 15\,\mathrm{kg/m^2}$ and $\delta q \approx 2.25\,\%$; 1 mark for $\Delta q \approx 0.34\,\mathrm{kg/m^2}$.

### Oral question 1

:::premisli
What are the absolute and relative errors of an approximation, and why do we compare the accuracy of two measurements with the relative error?
---
The absolute error is the distance between the approximation and the exact value, $\Delta x = |\bar{x} - x|$, and has the unit of the quantity. The relative error is the ratio $\delta x = \dfrac{\Delta x}{|x|}$, which in a measurement we calculate with the approximation $|\bar{x}|$. The relative error has no unit, and we often write it as a percentage. The same absolute error is a large proportion of a small quantity and a small proportion of a large one. So we compare accuracy with the relative error, which tells us what proportion of the quantity the error represents.
:::

### Oral question 2

:::premisli
Justify why the absolute errors are added for both the sum and the difference of two measured quantities.
---
The exact values lie in the intervals $[\bar{x} - \Delta x, \bar{x} + \Delta x]$ and $[\bar{y} - \Delta y, \bar{y} + \Delta y]$. The sum is largest when both data are at the upper limit, and smallest when both are at the lower limit, so it differs from $\bar{x} + \bar{y}$ by at most $\Delta x + \Delta y$. The difference $x - y$ is largest when $x$ is at the upper limit and $y$ at the lower, and smallest in the opposite case, so its error is also at most $\Delta x + \Delta y$. With a difference the errors are not subtracted, because the measurements can be wrong in opposite directions.
:::

### Oral question 3

:::premisli
Derive why the relative error of the product of two data is approximately equal to the sum of their relative errors.
---
We write the largest values of the data as $a(1 + \delta a)$ and $b(1 + \delta b)$. Their product is $ab(1 + \delta a + \delta b + \delta a\,\delta b)$, so the relative error of the product is $\delta a + \delta b + \delta a\,\delta b$. For small relative errors the product $\delta a\,\delta b$ is negligibly small. So $\delta(a \cdot b) \approx \delta a + \delta b$.
:::

## Drugače: Na sliki

Let us draw the meadow with sides $a$ and $b$ together with the strips by which it can be extended if the sides were measured too short:

:::risba skica
opis: The large rectangle a times b is the basic area. To the right of it is a narrow strip of width Δa and height b, above it a narrow strip of height Δb and length a, and in the top right corner a small square Δa times Δb.
območje: -1; -1 .. 13; 8
enota: 22
pravokotnik: 0; 0 .. 8; 5 | modra
pravokotnik: 8; 0 .. 9; 5 | oranžna
pravokotnik: 0; 5 .. 8; 6 | oranžna
pravokotnik: 8; 5 .. 9; 6 | rdeča
napis: 4; 2,5 | a · b | sredina | debelo
napis: 9,2; 2,5 | b · Δa | desno
napis: 4; 6,2 | a · Δb | nad
napis: 9,2; 6,2 | Δa · Δb | desno
napis: 4; -0,3 | a | pod
napis: -0,3; 2,5 | b | levo
:::

- The strip on the right has the area $b \cdot \Delta a$. Divided by $ab$ this is $\dfrac{\Delta a}{a} = \delta a$.
- The strip at the top has the area $a \cdot \Delta b$. Divided by $ab$ this is $\delta b$.
- The corner $\Delta a \cdot \Delta b$ is very small and the estimate leaves it out. That is why $\delta S \approx \delta a + \delta b$ is only an approximate rule.

For the meadow the corner is $0.5 \cdot 0.5 = 0.25\,\mathrm{m^2}$: exactly the difference between $32.75$ and $32.5$.

## Drugače: Bolj natančno

Let us write the largest possible values with the relative errors: $a(1 + \delta a)$ and $b(1 + \delta b)$. Their product is

$$ab(1 + \delta a)(1 + \delta b) = ab(1 + \delta a + \delta b + \delta a\,\delta b)$$

So the relative error of the product is $\delta a + \delta b + \delta a\,\delta b$. If $\delta a$ and $\delta b$ are a few per cent, their product is only a few thousandths or less, so we neglect it.

For a quotient the largest value is $\dfrac{x(1 + \delta x)}{y(1 - \delta y)}$. For small $\delta y$ we have $\dfrac{1}{1 - \delta y} \approx 1 + \delta y$ (e.g. $\dfrac{1}{0.98} = 1.0204\ldots$), so again $\delta \approx \delta x + \delta y$.

For the relative error we should divide by the exact value $|x|$, which we do not know. If $\delta x$ is small, the difference between $\dfrac{\Delta x}{|x|}$ and $\dfrac{\Delta x}{|\bar{x}|}$ is much smaller still than the error itself, so dividing by the approximation is good enough.

## Preveri se

? The length of a lizard was measured and the result shown on a number line. What is the absolute error of the measurement?
:::risba premica
opis: A number line from 12 to 13 centimetres in steps of 0.1. The dot at 12.4 is the measured value. The coloured interval from 12.2 to 12.6 is the interval in which the exact length lies.
od: 12
do: 13
korak: 0,1
interval: 12,2 .. 12,6 | exact length
točka: 12,4 | measured
:::
- $0.4\,\mathrm{cm}$
~ This is the length of the whole interval. The absolute error is the distance from the measured value to an endpoint, that is, half of it.
+ $0.2\,\mathrm{cm}$
- $12.6\,\mathrm{cm}$
~ This is the upper limit of the exact value, not the error. The error is the difference $12.6 - 12.4$.
> The interval $[12.2,\ 12.6]$ has its centre at $12.4$, and it is $0.2\,\mathrm{cm}$ to each endpoint: $\ell = (12.4 \pm 0.2)\,\mathrm{cm}$.

? Why do we add the relative errors of the sides for the area of a rectangle, and not the absolute ones?
- Because the relative error is always smaller than the absolute error.
~ This is not true and is not the reason: $\delta x$ has no unit, while $\Delta x$ has the unit of the quantity, so we do not compare them at all.
- Because with a product the errors are subtracted.
~ In the worst case errors always increase; they are never subtracted.
+ Because the error of one side is multiplied by the other side, while the proportion of the change (the relative error) is approximately added.
> The strip along the side $a$ has the area $b \cdot \Delta a$, which is the proportion $\delta a$ of the area. The same holds for the other side, so $\delta S \approx \delta a + \delta b$.

? (no calculator) Two rain gauges measured $(17 \pm 1)\,\mathrm{mm}$ and $(8 \pm 1)\,\mathrm{mm}$ of rain. Estimate the relative error of the sum as a percentage.
= 8 % | 0
~ 18 | You added the relative errors $\dfrac{1}{17} + \dfrac{1}{8}$. With a sum the absolute errors are added: $\dfrac{2}{25}$.
~ 4 | You took the error of only one rain gauge. The absolute errors add up to $2\,\mathrm{mm}$.
> The sum is $(25 \pm 2)\,\mathrm{mm}$, the relative error $\dfrac{2}{25} = \dfrac{8}{100} = 8\,\%$.

? The area of a square pond is estimated with a relative error of $4\,\%$. What was the largest relative error in measuring the side (as a percentage)?
= 2 % | 0.1
~ 4 | The area is $a \cdot a$, so the relative error of the side counts twice: $\delta S \approx 2\,\delta a$.
~ 8 | You doubled the error, but the path is the reverse: from $\delta S$ you get $\delta a$ by dividing by $2$.
> $\delta S \approx \delta a + \delta a = 2\,\delta a = 4\,\%$, so $\delta a \approx 2\,\%$.

? A weather station measures temperature with an error of $\pm 0.1\,^\circ\mathrm{C}$. In the morning it shows $12.3\,^\circ\mathrm{C}$, at noon $12.8\,^\circ\mathrm{C}$. What can we reliably say about how much it has warmed up?
- $(0.5 \pm 0)\,^\circ\mathrm{C}$, because the errors are subtracted when subtracting.
~ In the morning the thermometer could have been wrong upwards, and at noon downwards. With a difference the absolute errors are added.
- $(0.5 \pm 0.1)\,^\circ\mathrm{C}$, because the thermometer has an error of $0.1\,^\circ\mathrm{C}$.
~ The error occurs in each of the two measurements, so it counts twice.
+ $(0.5 \pm 0.2)\,^\circ\mathrm{C}$; the relative error of the difference is as much as $40\,\%$.
> $\Delta = 0.1 + 0.1 = 0.2\,^\circ\mathrm{C}$ and $\dfrac{0.2}{0.5} = 40\,\%$. The difference of two similar measurements is much less accurate than each of them separately.

<<RACUN
vrednost: abs(3.14-pi) | 0.0016
vrednost: 0.3/4.3*100 | 7.0
vrednost: 0.3/105.3*100 | 0.28
vrednost: 2900-2864 | 36
vrednost: 36/2864*100 | 1.3
vrednost: 136/2864*100 | 4.7
vrednost: 2/7 | 0.29
vrednost: 1/42*100 | 2.4
vrednost: 0.5/40+0.5/25 | 0.0325
vrednost: 40.5*25.5 | 1032.75
vrednost: 39.5*24.5 | 967.75
vrednost: 0.5/50+1/40 | 0.035
vrednost: 0.035*1.25 | 0.044
vrednost: 0.01*40 | 0.4
vrednost: 9600*(1/120+1/80) | 200
vrednost: 2/20*100 | 10
vrednost: 2/25*100 | 8
vrednost: 0.5/24*100 | 2.1
vrednost: 0.5/18*100 | 2.8
vrednost: 0.2/0.5*100 | 40
vrednost: 25*0.5 | 12.5
enako: abs(67/100-2/3) | 1/300
enako: (1/300)/(2/3) | 1/200
vrednost: 1/200*100 | 0.5
vrednost: 2*2.40+2*0.85 | 6.50
vrednost: 4*0.01 | 0.04
vrednost: 2.40*0.85 | 2.04
vrednost: 0.01/2.40 | 0.004167
vrednost: 0.01/0.85 | 0.011765
vrednost: 0.01/2.40+0.01/0.85 | 0.015931
vrednost: (0.01/2.40+0.01/0.85)*100 | 1.59
vrednost: (0.01/2.40+0.01/0.85)*2.04 | 0.0325
vrednost: 30.6/2.04 | 15
vrednost: 0.2/30.6 | 0.006536
vrednost: 0.2/30.6+0.01/2.40+0.01/0.85 | 0.022467
vrednost: (0.2/30.6+0.01/2.40+0.01/0.85)*100 | 2.25
vrednost: (0.2/30.6+0.01/2.40+0.01/0.85)*15 | 0.337
vrednost: (0.2/30.6+0.01/2.40+0.01/0.85)*15 | 0.34
>>

:::simboli
x | exact value | | | also the first data item in a sum and a product
\bar{x} | approximation | | |
\Delta x | absolute error | \Delta x = \lvert \bar{x} - x \rvert | | the same unit as $x$
\delta | relative error (in front of the symbol of a quantity: $\delta x$, $\delta a$, $\delta S$, $\delta v$) | \delta x = \frac{\Delta x}{\lvert x \rvert} | – | often as a percentage
y | second data item | | |
\Delta y | absolute error of the second data item | | |
a | length of the rectangle | | m |
b | width of the rectangle | | m |
\Delta a | absolute error of the length | | m |
\Delta b | absolute error of the width | | m |
S | area of the rectangle | S = a \cdot b | m^2 |
\Delta S | absolute error of the area | \Delta S \approx \delta S \cdot S | m^2 |
h_1, h_2 | depth of the snow cover yesterday and today | | cm |
\Delta h_1, \Delta h_2 | absolute errors of the depths | | cm |
d | difference of the depths (melted snow) | d = h_1 - h_2 | cm |
\Delta d | absolute error of the difference | \Delta d = \Delta h_1 + \Delta h_2 | cm |
v | speed of the stream | v = \frac{s}{t} | m/s |
s | distance travelled by the leaf | | m |
t | time | | s |
\Delta s | absolute error of the distance | | m |
\Delta t | absolute error of the time | | s |
\Delta v | absolute error of the speed | \Delta v \approx \delta v \cdot v | m/s |
o | perimeter of the rectangle | o = 2a + 2b | m |
\Delta o | absolute error of the perimeter | | m |
m | mass of the board | | kg |
q | mass of one square metre of the board | q = \frac{m}{S} | kg/m^2 |
\Delta q | absolute error of the mass of a square metre | \Delta q \approx \delta q \cdot q | kg/m^2 |
:::
