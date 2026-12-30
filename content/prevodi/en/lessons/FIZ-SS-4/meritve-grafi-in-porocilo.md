---
izvirnik: 8725d81c7cc2
stanje: preverjeno
demo: lab-nihalo
avtor: AI
---

## Zakaj se tega učimo

Nika would like to study physiotherapy. On work experience at a health centre she heard a physiotherapist say: “When you walk, your leg swings like a pendulum. That is why children with short legs take quick, small steps.” At home she thought of the Matura practical that awaits her: with a simple pendulum she has to measure the gravitational acceleration $g$.

Nika's previous report came back with comments: “A result without an error is not a result. The points on a graph are not joined with a zigzag line. Where is the conclusion?” She has two weeks left until the Matura. She needs three things: to calculate with errors, to draw a graph from which something can be calculated, and to write a report of the kind required by the “measurement” question in the Matura.

## Razlaga

**Nika's table.** Nika changed the length of the pendulum $l$ and used a stopwatch to measure the time of ten oscillations $t_{10}$. From it she calculated the period $T = t_{10}/10$:

| $l$ [m] | $t_{10}$ [s] | $T$ [s] | $T^2$ [s²] |
|---|---|---|---|
| 0,20 | 9,0 | 0,90 | 0,81 |
| 0,40 | 12,7 | 1,27 | 1,61 |
| 0,60 | 15,5 | 1,55 | 2,40 |
| 0,80 | 17,9 | 1,79 | 3,20 |
| 1,00 | 20,1 | 2,01 | 4,04 |

The stopwatch is started and stopped by hand, so the error in the time is about $0.2\,\mathrm{s}$. Because this error is spread over ten oscillations, the error in the period is only $0.02\,\mathrm{s}$.

In the simulation below (“Laboratory: period and gravitational acceleration”) set five lengths and for each measure the time of ten oscillations. See how well your table agrees with Nika's.

**The difference between two measurements.** Nika obtained the length $80\,\mathrm{cm}$ indirectly. The hook from which the string hangs is $182.0\,\mathrm{cm}$ above the floor, and the centre of the ball is at $102.0\,\mathrm{cm}$. She measured both heights to $\pm 0.2\,\mathrm{cm}$. How uncertain is the difference?

The worst case tells you everything. If the hook is really at its highest ($182.2$) and the ball at its lowest ($101.8$), then $l = 80.4\,\mathrm{cm}$. In the opposite case $l = 79.6\,\mathrm{cm}$. On a number line:

:::risba premica
opis: A number line from 79.5 to 80.5 centimetres. The interval from 79.6 to 80.4 is marked, with its centre at 80.0. The interval is 0.8 cm wide, so 0.4 cm on each side.
od: 79,5
do: 80,5
korak: 0,1
oznake: 0,5
interval: 79,6 .. 80,4 | l = (80.0 ± 0.4) cm
točka: 80 | 80,0
:::

The errors **added up**, even though we subtracted the heights. This holds for a sum and for a difference: the **absolute error** of the result (the error in the units of the quantity, here $0.4\,\mathrm{cm}$) is the sum of the absolute errors. For $x = a + b$ or $x = a - b$ it is

$$\Delta x = \Delta a + \Delta b$$

**A product shown on a rectangle.** The area of a rectangle is the product of its sides $a \cdot b$. If each side is a little longer, the area increases by two thin strips:

:::risba skica
opis: A rectangle with sides a (horizontal) and b (vertical). On the right is a narrow strip of width Δa and height b, at the top a narrow strip of height Δb and length a, and in the top right corner a tiny square Δa times Δb.
območje: 0; 0 .. 10; 5
enota: 30
pravokotnik: 1; 0,8 .. 7; 3,8 | modra
pravokotnik: 7; 0,8 .. 7,8; 3,8 | oranžna ozadje
pravokotnik: 1; 3,8 .. 7; 4,4 | zelena ozadje
pravokotnik: 7; 3,8 .. 7,8; 4,4 | siva
napis: 4; 0,4 | a | sredina
napis: 0,6; 2,3 | b | sredina
napis: 8,5; 2,3 | Δa · b | desno
napis: 4; 2,3 | a · b | sredina
napis: 4; 4,75 | a · Δb | sredina
:::

The right-hand strip has the area $\Delta a \cdot b$, the top one $a \cdot \Delta b$; the small square in the corner is negligible for small errors. Divide both strips by the area $a \cdot b$ and you get the fraction by which the area increases: $\Delta a / a + \Delta b / b$. So for a product and a quotient the **relative** errors $\delta = \Delta x / x$ add up. For $x = a \cdot b$ or $x = a / b$ it is

$$\delta_x = \delta_a + \delta_b$$

A square is a product of two equal factors: $T^2 = T \cdot T$. The relative error of a square is therefore doubled, and that of a cube tripled. For a power $x = a^n$ it is

$$\delta_x = n\,\delta_a$$

The gravitational acceleration from a pendulum is $g = 4\pi^2 l / T^2$, so $\delta_g = \delta_l + 2\,\delta_T$. The number $4\pi^2$ is exact and contributes no error.

:::premisli
Nika has $\delta_l = 0.5\,\%$ and $\delta_T = 1.1\,\%$. She can either buy a better metre rule or measure the time of twenty oscillations instead of ten. Which reduces the error in $g$ more?
---
The time. The period is squared in the formula, so it contributes $2 \cdot 1.1\,\% = 2.2\,\%$, the length only $0.5\,\%$. With twenty oscillations $\delta_T$ is halved and $\delta_g$ falls from $2.7\,\%$ to about $1.6\,\%$. A better metre rule would save at most half a percentage point.
:::

**Graph: from points to a straight line.** Nika plots $T^2$ against $l$:

:::risba graf
opis: Graph of the square of the period against the length of the pendulum. Five measured points: (0.2; 0.81), (0.4; 1.61), (0.6; 2.40), (0.8; 3.20) and (1.0; 4.04), each with a short vertical error bar. The line of best fit, with a gradient of 4.02, passes through the origin and between the points. Points A (0.10; 0.40) and B (0.95; 3.82) are marked on the line.
x: 0 .. 1,1 | 0,1 | l [m]
y: 0 .. 4,5 | 0,5 | T^2 [s^2]
f: 4,02*x | modra | 0 .. 1,1
črta: 0,2; 0,774 -> 0,2; 0,846 | debelo
črta: 0,4; 1,562 -> 0,4; 1,664 | debelo
črta: 0,6; 2,341 -> 0,6; 2,465 | debelo
črta: 0,8; 3,132 -> 0,8; 3,276 | debelo
črta: 1,0; 3,960 -> 1,0; 4,120 | debelo
točka: 0,2; 0,81 | | desno | oranžna
točka: 0,4; 1,61 | | desno | oranžna
točka: 0,6; 2,40 | | desno | oranžna
točka: 0,8; 3,20 | | desno | oranžna
točka: 1,0; 4,04 | | desno | oranžna
točka: 0,10; 0,40 | A | nad levo
točka: 0,95; 3,82 | B | nad levo
:::

The rules an examiner checks:

- **Axes.** The quantity you change ($l$) goes on the horizontal axis, the one you measure ($T^2$) on the vertical axis. Next to each axis are its name and unit.
- **Scale.** Round steps (1, 2 or 5 units per square); the graph takes up at least half a page.
- **Errors.** Each point gets a vertical bar $\pm \Delta(T^2)$. For Nika they are short, about $\pm 0.04$ to $\pm 0.08\,\mathrm{s^2}$.
- **Line of best fit.** You do not join the points. You draw the line with a ruler so that there are about as many points above it as below it and it passes through as many error bars as possible. If the physics says it passes through the origin, then let it.
- **Gradient.** You choose two points **on the line**, as far apart as possible (not measured points), and calculate $k = \Delta y / \Delta x$ with the units of the axes.

**Why $T^2$ and not $T$?** The points of $T$ against $l$ lie on a curve, because $T = 2\pi\sqrt{l/g}$. You cannot read a gradient off a curve. If you square both sides, you get the pendulum equation

$$T^2 = \frac{4\pi^2}{g}\,l$$

The relationship is directly proportional and the graph is a straight line with the gradient $k = 4\pi^2/g$. This is called **linearisation**. From the gradient you get

$$g = \frac{4\pi^2}{k}$$

You do the same with inverse proportion. In a syringe with a sealed tip the air pressure is inversely proportional to the volume, $p \cdot V$ is constant. The graph of $p$ against $V$ is a curve, but the graph of $p$ against $1/V$ is a straight line through the origin.

:::premisli
A classmate measured the length from the hook to the top of the ball, not to its centre. What will his line of $T^2$ against $l$ look like?
---
All his lengths are too short by the radius of the ball $r$. The true relationship is $T^2 = k(l + r)$, so the line crosses the vertical axis above the origin, at $k \cdot r$. The gradient, and therefore $g$, stays correct; the shift tells you that there is a systematic error in the measurement.
:::

**Reading values from the graph.** The line also holds between the measured points. For what length is $T = 1.5\,\mathrm{s}$? You calculate $T^2 = 2.25\,\mathrm{s^2}$, go along from the vertical axis to the line and down to the horizontal axis: $l \approx 0.56\,\mathrm{m}$. Far outside the measured range (for example at $l = 5\,\mathrm{m}$) you are only extending the graph and the reading is less reliable.

**The report for the Matura.** The examiner looks for seven parts in this order:

1. **Aim**: what you are measuring (“To measure $g$ with a simple pendulum.”).
2. **Equipment** with its precision: metre rule ($\pm 0.2\,\mathrm{cm}$), stopwatch.
3. **Method**: a sketch and short steps, including why you measure ten oscillations.
4. **Table of measurements** with units in the header.
5. **Graph** following the rules above.
6. **Calculation with the error**: gradient, $g$, $\Delta g$; the result as $(g \pm \Delta g)$ unit.
7. **Conclusion**: you compare the result with the expected value ($9.81\,\mathrm{m/s^2}$) and say what the largest source of error is.

## Rešeni primeri

### Example 1: how much has he grown

A nurse measured a boy at $148.5\,\mathrm{cm}$ last year and $153.0\,\mathrm{cm}$ this year, both times with an error of $\pm 0.2\,\mathrm{cm}$. How much has he grown and what is the relative error of the growth?

**Podatki:** $h_1 = (148.5 \pm 0.2)\,\mathrm{cm}$; $h_2 = (153.0 \pm 0.2)\,\mathrm{cm}$
**Iščemo:** the growth $r$ with its error $\Delta r$ and the relative error $\delta_r$

:::formula
$r = h_2 - h_1$; $\Delta r = \Delta h_1 + \Delta h_2$; $\delta_r = \dfrac{\Delta r}{r}$
:::

**Rešitev:**

1. $r = 153.0 - 148.5 = 4.5$ (in cm).
2. For a difference the absolute errors add up: $\Delta r = 0.2 + 0.2 = 0.4$ (in cm).
3. The relative error, about $9\,\%$:

   $$\delta_r = \frac{0.4}{4.5} \approx 0.089$$
4. Answer: the boy has grown by $(4.5 \pm 0.4)\,\mathrm{cm}$. Each height has a relative error of only $0.13\,\%$, but the growth has $9\,\%$: the difference between two similar numbers is uncertain.

### Example 2: body mass index

The body mass index (BMI, symbol ITM in the formulas) is the mass divided by the square of the height. A patient has a mass of $(64.0 \pm 0.5)\,\mathrm{kg}$ and a height of $(1.72 \pm 0.01)\,\mathrm{m}$. Calculate her BMI with its error.

**Podatki:** $m = 64.0\,\mathrm{kg}$; $\Delta m = 0.5\,\mathrm{kg}$; $h = 1.72\,\mathrm{m}$; $\Delta h = 0.01\,\mathrm{m}$
**Iščemo:** $\mathrm{ITM}$ and $\Delta\mathrm{ITM}$

:::formula
$\mathrm{ITM} = \dfrac{m}{h^2}$; $\delta_\mathrm{ITM} = \delta_m + 2\,\delta_h$; $\Delta\mathrm{ITM} = \delta_\mathrm{ITM} \cdot \mathrm{ITM}$
:::

**Rešitev:**

1. The value in $\mathrm{kg/m^2}$:

   $$\mathrm{ITM} = \frac{64.0}{1.72^2} \approx 21.63$$

2. The relative errors, $0.78\,\%$ and $0.58\,\%$:

   $$\delta_m = \frac{0.5}{64.0} \approx 0.0078$$

   $$\delta_h = \frac{0.01}{1.72} \approx 0.0058$$
3. The height is squared, so it counts twice:

   $$\delta_\mathrm{ITM} = 0.78\,\% + 2 \cdot 0.58\,\%$$

   $$\delta_\mathrm{ITM} = 1.94\,\%$$

4. The absolute error, rounded to one digit $0.4$:

   $$\Delta\mathrm{ITM} = 0.0194 \cdot 21.63$$

   $$\Delta\mathrm{ITM} \approx 0.42$$
5. Answer: $\mathrm{ITM} = (21.6 \pm 0.4)\,\mathrm{kg/m^2}$. The error in the height contributes more than the error in the mass, because the height is squared.

### Example 3: gravitational acceleration from a graph

Use Nika's graph to determine the gravitational acceleration. Then read off what the period of a pendulum with a length of $0.50\,\mathrm{m}$ would be.

**Podatki:** points on the line $A(0.10\,\mathrm{m}, 0.40\,\mathrm{s^2})$ and $B(0.95\,\mathrm{m}, 3.82\,\mathrm{s^2})$; $l = 0.50\,\mathrm{m}$
**Iščemo:** the gradient $k$, the gravitational acceleration $g$, the period $T$ at $l = 0.50\,\mathrm{m}$

:::formula
$k = (T_B^2 - T_A^2)/(l_B - l_A)$; $g = 4\pi^2/k$; $T^2 = k \cdot l$
:::

**Rešitev:**

1. The points are on the line and far apart, so the gradient (in $\mathrm{s^2/m}$) is precise:

   $$k = \frac{3.82 - 0.40}{0.95 - 0.10} \approx 4.02$$

2. The gravitational acceleration in $\mathrm{m/s^2}$:

   $$g = \frac{4\pi^2}{4.02} \approx 9.82$$
3. At $l = 0.50\,\mathrm{m}$, from the graph or from the line: $T^2 = 4.02 \cdot 0.50 = 2.01$ (in $\mathrm{s^2}$).
4. $T = \sqrt{2.01} \approx 1.42$ (v s).
5. Answer: $g \approx 9.82\,\mathrm{m/s^2}$, which agrees well with the expected value; a pendulum of length $0.50\,\mathrm{m}$ has a period of $1.42\,\mathrm{s}$.

### Example 4: your turn

From just one measurement, $l = (0.800 \pm 0.004)\,\mathrm{m}$ and $T = (1.79 \pm 0.02)\,\mathrm{s}$, calculate $g$ with its error.

**Podatki:** $l = 0.800\,\mathrm{m}$; $\Delta l = 0.004\,\mathrm{m}$; $T = 1.79\,\mathrm{s}$; $\Delta T = 0.02\,\mathrm{s}$
**Iščemo:** $g$ and $\Delta g$

:::formula
$g = 4\pi^2 l/T^2$; $\delta_g = \delta_l + 2\,\delta_T$; $\Delta g = \delta_g \cdot g$
:::

**Rešitev:**

1. The gravitational acceleration in $\mathrm{m/s^2}$:

   $$g = \frac{4\pi^2 \cdot 0.800}{1.79^2} \approx 9.857$$

2. The relative errors, $0.5\,\%$ and $1.12\,\%$:

   $$\delta_l = \frac{0.004}{0.800} = 0.005$$

   $$\delta_T = \frac{0.02}{1.79} \approx 0.0112$$
3. Calculate $\delta_g$ and $\Delta g$ and write down the result, then check:

:::premisli
What is $\delta_g$ and how do you write $g$?
---
$$\delta_g = 0.5\,\% + 2 \cdot 1.12\,\%$$

$$\delta_g = 2.74\,\%$$

$$\Delta g = 0.0274 \cdot 9.857 \approx 0.27$$

Rounded, $\Delta g = 0.3\,\mathrm{m/s^2}$. Result: $g = (9.9 \pm 0.3)\,\mathrm{m/s^2}$. The graph in Example 3 gave a value closer to the expected one because it takes all five measurements into account.
:::

## Pogoste napake

- **You subtract the errors for a difference.** “$0.2 - 0.2 = 0$, so the growth is exactly $4.5\,\mathrm{cm}$.” Errors do not know in which direction they deviate; in the worst case they add up. For a sum and for a difference the absolute errors always add up.
- **You forget the exponent.** $\delta_g = \delta_l + \delta_T$ is too little, because $T$ is squared. For a power you multiply the relative error by the exponent.
- **You join the points.** A zigzag line or a straight line through the first and last points is not the line of best fit. That line passes among all the points.
- **Gradient from squares or measured points.** You calculate the gradient from the values on the axes and with units ($\mathrm{s^2/m}$), using two distant points on the line.
- **Too many digits.** $g = (9.857 \pm 0.2696)\,\mathrm{m/s^2}$ pretends to a precision that is not there. Round the error to one significant figure and the result to the same decimal place: $(9.9 \pm 0.3)\,\mathrm{m/s^2}$.

## Povzetek

- **Sum or difference**: the absolute errors add up, $\Delta x = \Delta a + \Delta b$.
- **Product or quotient** (small errors): the relative errors add up, $\delta_x = \delta_a + \delta_b$.
- **Power** $a^n$ (small errors): the relative error is $n\,\delta_a$; for the pendulum $\delta_g = \delta_l + 2\,\delta_T$.
- **Graph**: the independent quantity on the horizontal axis, a round scale, error bars, a line of best fit (you do not join the points).
- **Gradient** from two distant points on the line, with units; pendulum: $k = 4\pi^2/g$.
- **Linearisation**: you plot $T^2$ against $l$, or $p$ against $1/V$, to get a straight line.
- **Report**: aim, equipment, method, table, graph, calculation with the error, conclusion.

## Drugače: Z analogijo

Think of errors as **deviations in pieces of furniture**. If you stack two cupboards on top of each other and the height of each is known to $\pm 1\,\mathrm{cm}$, the total height is uncertain by $\pm 2\,\mathrm{cm}$. If you stand one cupboard on the floor and hang the other above it, the gap between them is also uncertain by $\pm 2\,\mathrm{cm}$: subtraction does not erase the uncertainty.

For a product, think of **prices in per cent**. If you buy $5\,\%$ more of goods that are $3\,\%$ dearer, you pay about $8\,\%$ more. Percentages add up in multiplication, just like relative errors. A square is a purchase in which the quantity and the price increase by the same percentage: you pay twice as many per cent more.

## Drugače: Iz vsakdanjega življenja

In a surgery, errors are an everyday matter. The scales read to $0.1\,\mathrm{kg}$, the thermometer to $0.1\,\mathrm{^\circ C}$. A doctor often calculates a child's dose of syrup as $10\,\mathrm{mg}$ per kilogram of mass: the dose is a product, so its relative error is at least as large as that of the weighing.

You know the graph too: the growth curve in a child's health record is a graph of height against age. The paediatrician does not join the last two dots with a ruler and does not extend the line to 30 years. She looks at the whole trend, as you look at the line of best fit.

## Preveri se

? Put the parts of a laboratory report in the correct order.
1. Aim: what we are measuring
2. Equipment with the precision of the measuring instruments
3. Method with a sketch
4. Table of measurements
5. Graph and calculation with the error
6. Conclusion: comparison and the main source of error
> First you say what you are measuring and with what, then how; next come the data, their processing and, at the end, an assessment of the result.

? Three rules for calculating with errors are correct and one does not belong. Which one?
- For a sum the absolute errors add up.
~ This rule is correct: in addition the worst cases of both measurements combine.
- For a quotient the relative errors add up.
~ This rule is correct: for a quotient the relative errors add up too, as for a product.
- For a square the relative error doubles.
~ This is correct: a square is a product of two equal factors, so the same relative error is added twice.
+ For a difference the absolute errors are subtracted.
> For a difference the absolute errors add up as well. The growth $(4.5 \pm 0.4)\,\mathrm{cm}$ from Example 1 is not accurate to $0$.

? Nika measures the time of ten oscillations and divides it by $10$, instead of measuring a single oscillation. What is the consequence?
- The error in the period increases, because an error is added at every oscillation.
~ The error is caused by the hand at the start and end of the measurement, not by each oscillation separately; there is only one measurement.
+ The error in the period decreases to a tenth, because the error of the stopwatch is spread over ten oscillations.
- The period comes out ten times larger, so $g$ is wrong.
~ Because she divides the time by $10$, she gets the period of one oscillation; she just must not forget to divide.
- Nothing changes, since the stopwatch is the same.
~ The error of the stopwatch is indeed the same, but it is now spread over a time ten times longer.
> $\Delta T = \Delta t_{10}/10 = 0.02\,\mathrm{s}$; the relative error of the time is ten times smaller.

? Luka has drawn a graph of $T^2$ against $l$ and the line of best fit. Read the gradient off the graph and calculate the gravitational acceleration (in $\mathrm{m/s^2}$).
:::risba graf
opis: Graph of the square of the period against length. The line passes through the origin and through the point on the line (0.8; 3.2). The measured points lie close to the line: (0.2; 0.83), (0.4; 1.58), (0.6; 2.43).
x: 0 .. 1 | 0,1 | l [m]
y: 0 .. 4 | 0,5 | T^2 [s^2]
f: 4*x | modra | 0 .. 1
točka: 0,2; 0,83 | | desno | oranžna
točka: 0,4; 1,58 | | desno | oranžna
točka: 0,6; 2,43 | | desno | oranžna
točka: 0,8; 3,2 | (0,8; 3,2) | levo
:::
= 9.87 m/s² | 0.05
~ 4 | This is the gradient $k$ in $\mathrm{s^2/m}$. The gravitational acceleration is $g = \dfrac{4\pi^2}{k}$.
~ 158 | You multiplied $4\pi^2 \cdot k$. The gradient is $\dfrac{4\pi^2}{g}$, so $g = \dfrac{4\pi^2}{k}$.
~ 0.25 | This is $\dfrac{1}{k}$; the factor $4\pi^2$ is missing.
> $k = \dfrac{3.2\,\mathrm{s^2}}{0.8\,\mathrm{m}} = 4.0\,\mathrm{s^2/m}$, $g = \dfrac{4\pi^2}{4.0} \approx 9.87\,\mathrm{m/s^2}$.

? Ana measured $l = (0.500 \pm 0.002)\,\mathrm{m}$ and $T = (1.42 \pm 0.02)\,\mathrm{s}$ and obtained $g \approx 9.79\,\mathrm{m/s^2}$. She calculated the error like this. **Step 1:** $\delta_l = 0.002/0.500 = 0.4\,\%$. **Step 2:** $\delta_T = 0.02/1.42 \approx 1.4\,\%$. **Step 3:** $\delta_g = \delta_l + \delta_T = 1.8\,\%$. **Step 4:** $\Delta g = 0.018 \cdot 9.79\,\mathrm{m/s^2} \approx 0.2\,\mathrm{m/s^2}$. Which step is wrong?
- Step 1.
~ The relative error of the length is correct: the absolute error divided by the measured value.
- Step 2.
~ $\delta_T$ is correct too; the mistake lies in how Ana uses it afterwards.
+ Step 3.
- Step 4.
~ Step 4 correctly converts the relative error into an absolute one; it is wrong only because $\delta_g$ is wrong.
> $T$ is squared in the formula, so $\delta_g = 0.4\,\% + 2 \cdot 1.4\,\% = 3.2\,\%$ and $\Delta g \approx 0.3\,\mathrm{m/s^2}$.

:::simboli
l | length of the pendulum | | m | from the point of suspension to the centre of the ball
t_{10} | time of ten oscillations | | s |
T | period | T = \frac{t_{10}}{10} | s |
g | gravitational acceleration | g = \frac{4\pi^2 l}{T^2} | m/s^2 |
x | calculated quantity | | | result from $a$ and $b$
a, b | measured quantities | | |
\Delta x | absolute error of the result | | | same unit as $x$
\Delta a, \Delta b | absolute errors of the measured quantities | | |
\delta_x | relative error of the result | \delta_x = \frac{\Delta x}{x} | – | usually in per cent
\delta_a, \delta_b | relative errors of the measured quantities | | – |
n | exponent | | – |
\delta_g | relative error of the gravitational acceleration | \delta_g = \delta_l + 2\,\delta_T | – |
\delta_l | relative error of the length | \delta_l = \frac{\Delta l}{l} | – |
\delta_T | relative error of the period | \delta_T = \frac{\Delta T}{T} | – |
\Delta g | absolute error of the gravitational acceleration | \Delta g = \delta_g \cdot g | m/s^2 |
\Delta l | absolute error of the length | | m |
\Delta T | absolute error of the period | | s |
k | gradient of the line $T^2(l)$ | k = \frac{4\pi^2}{g} | s^2/m |
T_A, T_B | period at points A and B on the line | | s | on the graph we read $T_A^2$ and $T_B^2$
l_A, l_B | lengths at points A and B on the line | | m |
r | growth (difference in height) | r = h_2 - h_1 | cm |
h_1, h_2 | height last year and this year | | cm |
\Delta r | absolute error of the growth | \Delta r = \Delta h_1 + \Delta h_2 | cm |
\Delta h_1, \Delta h_2 | absolute errors of the heights | | cm |
\delta_r | relative error of the growth | \delta_r = \frac{\Delta r}{r} | – |
\mathrm{ITM} | body mass index | \mathrm{ITM} = \frac{m}{h^2} | kg/m^2 |
m | mass of the patient | | kg |
h | height of the patient | | m |
\delta_\mathrm{ITM} | relative error of the BMI | \delta_\mathrm{ITM} = \delta_m + 2\,\delta_h | – |
\delta_m | relative error of the mass | \delta_m = \frac{\Delta m}{m} | – |
\delta_h | relative error of the height | \delta_h = \frac{\Delta h}{h} | – |
\Delta\mathrm{ITM} | absolute error of the BMI | \Delta\mathrm{ITM} = \delta_\mathrm{ITM} \cdot \mathrm{ITM} | kg/m^2 |
:::

<<RACUN
vrednost: 182.0-102.0 | 80
vrednost: 0.2+0.2 | 0.4
vrednost: 153.0-148.5 | 4.5
vrednost: 0.4/4.5 | 0.089
vrednost: 0.2/153*100 | 0.13
vrednost: 64.0/1.72^2 | 21.63
vrednost: 0.5/64.0*100 | 0.78
vrednost: 0.01/1.72*100 | 0.58
vrednost: 0.78+2*0.58 | 1.94
vrednost: 0.0194*21.63 | 0.42
vrednost: (3.82-0.40)/(0.95-0.10) | 4.02
vrednost: 4*pi^2/4.02 | 9.82
vrednost: 4.02*0.50 | 2.01
vrednost: sqrt(2.01) | 1.42
vrednost: 2.25/4.02 | 0.56
vrednost: 4*pi^2*0.800/1.79^2 | 9.857
vrednost: 0.004/0.800*100 | 0.5
vrednost: 0.02/1.79*100 | 1.12
vrednost: 0.5+2*1.12 | 2.74
vrednost: 0.0274*9.857 | 0.27
vrednost: 0.2/10 | 0.02
vrednost: 3.2/0.8 | 4
vrednost: 4*pi^2/4.0 | 9.87
vrednost: 4*pi^2*4 | 157.9
vrednost: 4*pi^2*0.500/1.42^2 | 9.79
vrednost: 0.002/0.500*100 | 0.4
vrednost: 0.02/1.42*100 | 1.41
vrednost: 0.4+2*1.4 | 3.2
vrednost: 0.018*9.79 | 0.176
vrednost: 0.032*9.79 | 0.313
>>
