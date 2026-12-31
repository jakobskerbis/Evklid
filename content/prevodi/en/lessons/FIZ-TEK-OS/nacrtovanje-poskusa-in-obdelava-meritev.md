---
izvirnik: 0fc30404a22a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

After a summer storm your classmate Tine explains: “I have a big bucket in my garden, but you only have a pickling jar. Almost three litres of water ran into my bucket, but barely a decilitre into your jar. So a lot more rain fell at our place.”

It sounds convincing, but there is a mistake in the claim. At the end of the explanation you will show it with measurements.

Experimental problems are common in physics competitions: you are given a question and equipment, or a ready-made table of measurements. It is not only the final number that earns marks. The examiner looks at whether you chose the variables correctly, organised the table, drew the graph, read the gradient from it and wrote a conclusion that the measurements really support.

## Razlaga

We build the procedure step by step. You check each step with one short question.

**1. The question.** An experiment starts with a question that can be answered by measuring. “Does a wider container show more rain?” is such a question. Before measuring, also write down a **prediction** (hypothesis): “A wider container collects more water, but the height of the water in it is the same as in a narrow one.”

*Preizkus:* Is “Is the morning mist beautiful?” a question for an experiment? *No, you cannot measure beauty with any instrument.*

**2. Variables.** The quantity that you choose and change yourself is called the **independent variable**. In the case of rain this is the area of the opening of the container $S$. The quantity that you then measure is called the **dependent variable**: the volume of the collected water $V$. You keep everything else that could affect the result the same. These are the **controlled variables**: all the containers stand in the same open place at the same time, have vertical walls and are out in the rain for the same length of time.

*Preizkus:* What is the independent variable if you measure how far the wind carries leaves at different wind speeds? *The wind speed.*

:::premisli
Tine put the bucket in the middle of the garden and the jar on a window sill under the eaves. Can he draw a conclusion from these two measurements about how the width of the container affects the result? Why?
---
No, he cannot. Two things changed at once: the width of the container and the place. Less rain falls under the eaves, so he does not know whether there is little water in the jar because of the narrower opening or because of the roof. In a good experiment you change only one variable.
:::

**3. Measuring.** You pour the water from each container into a measuring cylinder and read off the volume. The precision of the reading is determined by the smallest division of the cylinder. When you repeat a measurement (for example, of time with a watch), measure several times and calculate the **mean**:

$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$

How spread out the measurements are is shown by the **deviation** $\Delta x$: the largest difference between a single measurement and the mean. You write the result as $\bar{x} \pm \Delta x$.

*Preizkus:* The measurements are $10\,\mathrm{s}$, $12\,\mathrm{s}$ and $14\,\mathrm{s}$. What are the mean and the deviation? *$12\,\mathrm{s}$ and $2\,\mathrm{s}$.*

In the simulation “Processing measurements” below, press “Measure 5 times”. Watch where the mean lies among the measurements and how the deviation changes when you add more measurements.

**4. The table.** Organise the measurements in a table. The first column is the independent variable. The column heading contains the symbol and the unit, the rows only numbers. You can add a column with a calculated quantity. Here this is $V/S$. Because $1\,\mathrm{mL} = 1\,\mathrm{cm^3}$, it has the unit $\mathrm{cm^3/cm^2} = \mathrm{cm}$.

| $S$ [cm²] | $V$ [mL] | $V/S$ [cm] |
|---|---|---|
| 50 | 61 | 1,22 |
| 100 | 118 | 1,18 |
| 150 | 182 | 1,21 |
| 200 | 236 | 1,18 |
| 300 | 362 | 1,21 |

*Preizkus:* Why do we not write the units next to every number? *Because the unit is already in the heading; this makes the table clearer.*

**5. The graph.** Plot the independent variable on the horizontal axis and the dependent one on the vertical axis. Then use a ruler to draw the **line of best fit**: about as many points should be above it as below it. Do not join the points with a zigzag line. The measurements are scattered because of errors, but the law behind them is not.

:::risba graf
opis: Graph of the volume of collected water V against the area of the opening S. Five measured points: (50, 61), (100, 118), (150, 182), (200, 236) and (300, 362). A straight line goes through them, through the origin and the point (300, 360). The dashed gradient triangle has a horizontal side ΔS = 300 cm² and a vertical side ΔV = 360 mL.
x: 0 .. 300 | 50 | S [cm^2]
y: 0 .. 400 | 100 | V [mL]
f: 1.2*x | modra
črta: 0; 0 -> 300; 0 -> 300; 360 | črtkano oranžna
točka: 50; 61
točka: 100; 118
točka: 150; 182
točka: 200; 236
točka: 300; 362
napis: 200; 0 | ΔS = 300 cm^2 | nad
napis: 300; 160 | ΔV = 360 mL | levo
:::

The **gradient** of the line tells you by how much the dependent variable changes when the independent one increases by one unit:

$$k = \frac{y_B - y_A}{x_B - x_A}$$

Choose the points $A(x_A, y_A)$ and $B(x_B, y_B)$ *on the line*, as far apart as possible, not two of the measured points. The gradient also has a unit:

$$k = \frac{360\,\mathrm{mL}}{300\,\mathrm{cm^2}} = 1.2\,\mathrm{cm}$$

*Preizkus:* What would a steeper line mean with the same containers? *That more rain fell.*

**6. The conclusion.** The conclusion answers the question from the first step, with numbers and within the limits of precision. The points lie on a straight line through the origin, so the volume is directly proportional to the area: $V = h \cdot S$. The height of the water $h$, however, is the same in all the containers, about $1.2\,\mathrm{cm}$, and is equal to the gradient. This is the **rainfall depth**: $12\,\mathrm{mm}$ of rain fell. Meteorologists also give it in litres per square metre, because $12\,\mathrm{mm}$ of water on $1\,\mathrm{m^2}$ means $12\,\mathrm{L}$.

Tine's mistake is now clear. The bucket collects more water because it has a larger opening, not because more rain fell at his place. You may compare only the heights of the water in containers with vertical walls.

:::premisli
A classmate with a narrower container has water $1.0\,\mathrm{cm}$ deep, Tine $1.3\,\mathrm{cm}$. The containers stood in the same garden. Can they now claim that more rain fell at Tine's place? What else would they need to know?
---
Only if the difference is larger than the deviation of the measurements. The table shows that under equal conditions the heights vary by a few hundredths of a centimetre, whereas $0.3\,\mathrm{cm}$ is much more. They must also check whether the containers stood equally in the open and for the same length of time, otherwise they cannot put the difference down to the rain.
:::

**7. When the graph is not a straight line.** In a competition the relationship is often not directly proportional and the points lie on a curve. Then plot a different quantity on the vertical axis, for example the square of the measured one. For a pendulum this is the square of the period $T$ against the length of the string $l$: if the points $(l, T^2)$ lie on a straight line, you have found the law, and from the gradient you calculate what the problem asks for. You will use this strategy in Example 3.

## Rešeni primeri

### Example 1 (easier): mean and deviation

Maja drops a maple fruit (a “helicopter”) from a height of $2.0\,\mathrm{m}$ and measures the falling time with a stopwatch. She gets $1.52\,\mathrm{s}$, $1.48\,\mathrm{s}$, $1.61\,\mathrm{s}$, $1.45\,\mathrm{s}$ and $1.54\,\mathrm{s}$. Write down the result with its deviation. What would the independent variable be if she dropped the fruits from different heights?

**Podatki:** height $2.0\,\mathrm{m}$; $t_1 = 1.52\,\mathrm{s}$, $t_2 = 1.48\,\mathrm{s}$, $t_3 = 1.61\,\mathrm{s}$, $t_4 = 1.45\,\mathrm{s}$, $t_5 = 1.54\,\mathrm{s}$
**Iščemo:** the mean time $\bar{t}$, the deviation $\Delta t$ and the independent variable

:::formula
$\bar{t} = \dfrac{t_1 + t_2 + t_3 + t_4 + t_5}{5}$; $\Delta t$ is the largest difference between a measurement and $\bar{t}$.
:::

**Rešitev:**

1. We add up the measurements: $1.52 + 1.48 + 1.61 + 1.45 + 1.54 = 7.60$.
2. We divide by the number of measurements, because we are looking for the mean: $\bar{t} = \dfrac{7.60\,\mathrm{s}}{5} = 1.52\,\mathrm{s}$.
3. The differences from the mean are $0$, $0.04$, $0.09$, $0.07$ and $0.02$ of a second. The largest is $1.61 - 1.52 = 0.09$, so $\Delta t = 0.09\,\mathrm{s}$.
4. When dropping from different heights, she would choose the height herself, so the height would be the independent variable and the time the dependent one.
5. Answer: the fruit falls for $(1.52 \pm 0.09)\,\mathrm{s}$. The independent variable would be the drop height.

### Example 2: the gradient and a prediction from the graph

The spring sun is melting the snow cover. Ana measures the depth of the snow every two hours. At $t = 0$, $2$, $4$, $6$ and $8\,\mathrm{h}$ she gets $h = 42$, $37$, $31$, $27$ and $21\,\mathrm{cm}$. By how much does the snow get thinner in one hour? After how many hours would the snow disappear if it went on melting at the same rate?

**Podatki:** times $0$, $2$, $4$, $6$, $8\,\mathrm{h}$ and depths $42$, $37$, $31$, $27$, $21\,\mathrm{cm}$
**Iščemo:** the gradient $k$ (the rate of melting) and the time when $h = 0$

:::formula
$k = \dfrac{h_B - h_A}{t_B - t_A}$ for two points $A$ and $B$ on the line
:::

**Rešitev:**

1. Ana chooses the time, so it goes on the horizontal axis; the depth goes on the vertical axis.
2. We draw the points and the line of best fit. It does not go through the origin, because at $t = 0$ there was $42\,\mathrm{cm}$ of snow.

:::risba graf
opis: Graph of the depth of snow h against the time t. Measured points: (0, 42), (2, 37), (4, 31), (6, 27) and (8, 21). The solid line goes from (0, 42) to (8, 21.2) and continues as a dashed line to (16.2, 0). The dashed gradient triangle goes from (0, 42) horizontally to (10, 42) and vertically down to (10, 16).
x: 0 .. 18 | 2 | t [h]
y: 0 .. 45 | 5 | h [cm]
f: 42 - 2.6*x | modra | 0 .. 8
f: 42 - 2.6*x | modra črtkano | 8 .. 16.15
črta: 0; 42 -> 10; 42 -> 10; 16 | črtkano oranžna
točka: 0; 42
točka: 2; 37
točka: 4; 31
točka: 6; 27
točka: 8; 21
napis: 5; 42 | Δt = 10 h | nad
napis: 10; 30 | Δh = −26 cm | desno
:::

3. On the line we choose the points $A(0, 42)$ and $B(10, 16)$, because they are far apart: $k = \dfrac{16 - 42}{10 - 0} = -2.6$, so $-2.6\,\mathrm{cm/h}$.
4. The minus means that the depth is decreasing. Every hour the snow gets thinner by $2.6\,\mathrm{cm}$.
5. The snow disappears when the line crosses the horizontal axis, that is, when $42 - 2.6\,t = 0$: $\dfrac{42}{2.6} \approx 16.2$, so after about $16\,\mathrm{h}$.
6. The prediction holds only if the conditions stay the same. At night there is no sun, so the melting would almost stop.
7. Answer: the snow gets thinner by $2.6\,\mathrm{cm}$ per hour; at the same rate of melting it would disappear after about $16$ hours.

### Example 3 (harder): you straighten the graph

A swing hangs from the branch of a tree. Luka changes the length of the rope $l$ and measures the period $T$ (the time of one complete swing):

| $l$ [m] | $T$ [s] | $T^2$ [s²] |
|---|---|---|
| 0,50 | 1,42 | 2,02 |
| 1,00 | 2,01 | 4,04 |
| 1,50 | 2,46 | 6,05 |
| 2,00 | 2,84 | 8,07 |

Is the period directly proportional to the length of the rope? How long a rope does he need for one swing to take $3.00\,\mathrm{s}$?

**Podatki:** the pairs $(l, T)$ from the table; the desired $T = 3.00\,\mathrm{s}$
**Iščemo:** the kind of relationship and the length $l$

:::formula
If $T^2 = k \cdot l$, then $k = \dfrac{\Delta (T^2)}{\Delta l}$ and $l = \dfrac{T^2}{k}$.
:::

**Rešitev:**

1. We check direct proportion: the length doubles from $0.50\,\mathrm{m}$ to $1.00\,\mathrm{m}$, but the time increases only by a factor of $\dfrac{2.01}{1.42} \approx 1.42$. So it is not directly proportional, and the graph $T(l)$ is curved.
2. Let's try the square: $1.42^2 \approx 2.02$ and $2.84^2 \approx 8.07$. When $l$ becomes four times as large (from $0.50\,\mathrm{m}$ to $2.00\,\mathrm{m}$), $T^2$ also becomes four times as large. The points $(l, T^2)$ lie on a straight line through the origin.
3. The line of best fit goes through the origin and the point $(2.0, 8.06)$, so $k = \dfrac{8.06}{2.0} = 4.03$, that is $4.03\,\mathrm{s^2/m}$.
4. For the desired time we calculate $T^2 = 9.00\,\mathrm{s^2}$. Do the last step yourself.

:::premisli
What is the length of the rope $l = \dfrac{T^2}{k}$? Is the prediction outside the measured range here?
---
$l = \dfrac{9.00}{4.03} \approx 2.2$, so about $2.2\,\mathrm{m}$. We measured up to $2.00\,\mathrm{m}$, so we extend the line only a little, which is still reliable. So the period is not directly proportional to the length, but its square is.
:::

## Pogoste napake

- **A zigzag line through all the points.** If you join the points “from dot to dot”, you assume that every measurement is exact. Each one has an error, so only the line of best fit, which passes between the points, shows the law.
- **Gradient from a single point.** With the snow, someone might take the point $(2, 37)$ and calculate $\dfrac{37}{2} = 18.5$, that is $18.5\,\mathrm{cm/h}$, which is about seven times too much. The quotient $y/x$ is the gradient only when the line goes through the origin. Always take the differences between two points on the line.
- **Two variables at once.** If you change both the width of the container and the place, you do not know what caused the difference. Before the experiment, write down which quantities you keep the same.
- **A conclusion that the measurements do not support.** A difference smaller than the deviation is not proof. Nor may you predict far outside the measured range: at night snow does not melt the same way as during the day.
- **A gradient without a unit.** The number $1.2$ on its own says nothing, but $1.2\,\mathrm{cm}$ of rain is an answer. The unit of the gradient is the unit of the vertical axis divided by the unit of the horizontal one.

## Povzetek

- You change the independent variable yourself, you measure the dependent one, and you keep the controlled ones the same. Change only one.
- Repeated measurements: the mean $\bar{x}$ and the deviation $\Delta x$ (the largest difference from the mean); the result is $\bar{x} \pm \Delta x$.
- Table: the independent variable in the first column, the symbol and the unit in the heading.
- Graph: the independent variable on the horizontal axis; a line of best fit, not a zigzag line.
- The gradient $k = \dfrac{y_B - y_A}{x_B - x_A}$ comes from two points on the line that are far apart, with a unit; often it is exactly the quantity you are looking for.
- Try to straighten a curved graph (for example $T^2$ instead of $T$).
- The conclusion answers the question with numbers, within the limits of the precision and of the measured range.

## Drugače: Na sliki

The same data from the swing in two graphs. On the left is the period $T$ against the length $l$: the points lie on a curve that gets flatter and flatter. You cannot read a gradient from the curve.

:::risba graf
opis: Graph of the period T against the length of the rope l. The points (0.5, 1.42), (1, 2.01), (1.5, 2.46) and (2, 2.84) lie on a curve that gets flatter and flatter as the length increases.
x: 0 .. 2,5 | 0,5 | l [m]
y: 0 .. 3,5 | 0,5 | T [s]
f: 2.006*sqrt(x) | modra | 0 .. 2,5
točka: 0,5; 1,42
točka: 1; 2,01
točka: 1,5; 2,46
točka: 2; 2,84
:::

When we plot $T^2$ on the vertical axis, the curve straightens into a straight line through the origin. Now you can read off the gradient with a triangle and use it in calculations.

:::risba graf
opis: Graph of the square of the period T² against the length of the rope l. The points (0.5, 2.02), (1, 4.04), (1.5, 6.05) and (2, 8.07) lie on a straight line through the origin with a gradient of 4.03 s² per metre.
x: 0 .. 2,5 | 0,5 | l [m]
y: 0 .. 10 | 2 | T^2 [s^2]
f: 4.03*x | modra | 0 .. 2,48
točka: 0,5; 2,02
točka: 1; 4,04
točka: 1,5; 6,05
točka: 2; 8,07
:::

## Drugače: Bolj natančno

**The error of the gradient.** Through each point, imagine a vertical segment that extends above the point by the deviation and below it by the deviation. Then you draw the steepest and the flattest straight line that still hit all the segments. Half of the difference between their gradients is the deviation of the gradient.

The **relative error** is $\dfrac{\Delta x}{\bar{x}}$. For the maple fruit this is $\dfrac{0.09}{1.52} \approx 5.9\,\%$.

**The number of digits.** Write the result only to as many digits as the deviation allows. $(1.52 \pm 0.09)\,\mathrm{s}$ makes sense, but $1.5200\,\mathrm{s}$ does not.

**Two kinds of errors.** Random errors (reaction time, gusts of wind) scatter the points on both sides of the line; you reduce them by repeating. Systematic errors shift all the measurements in the same direction, for example the evaporation of water from a container in the sun. Repeating does not remove them.

## Preveri se

? Nina is investigating whether salt water freezes more slowly than tap water. 1) She pours $100\,\mathrm{mL}$ of tap water into cup A and $100\,\mathrm{mL}$ of salt water into cup B. 2) She puts cup A on the balcony (it is $-5\,^\circ\mathrm{C}$ outside) and cup B in the freezer ($-18\,^\circ\mathrm{C}$). 3) Every $10$ minutes she checks whether the water has frozen. 4) Conclusion: salt water freezes faster. Which step spoils the experiment?
- Step 1, because she should have taken different volumes.
~ The same volume is actually a good choice: it is a controlled variable.
+ Step 2, because besides the kind of water, the temperature of the surroundings changes too.
- Step 3, because she should have checked every minute.
~ Checking more often would give a more precise time, but the conclusion would still be wrong, because the cups are in surroundings that are not equally cold.
> She may change only the kind of water. Cup B is in a much colder freezer, so it freezes first regardless of the salt.

? Which statement about the table and the graph is correct?
- We join the measured points with a zigzag line so that the graph goes through all of them.
~ Every measurement has an error. The law is shown by the line of best fit, which passes between the points.
+ We plot the independent variable on the horizontal axis.
- We write the unit next to every number in the table, and leave it out of the heading.
~ It is just the opposite: the unit is in the column heading, and the rows contain only numbers.
- We always calculate the gradient from the first and the last measured point.
~ The measured points have errors. We calculate the gradient from two points on the line of best fit.
> We plot the quantity that we choose ourselves horizontally, and the measured one vertically.

? An icicle is growing on the sunny side of a roof. Read from the graph by how many centimetres it got longer in one hour.
:::risba graf
opis: Graph of the length of the icicle L against the time t. The measured points (0, 12), (2, 18), (4, 24) and (6, 30) lie on a straight line that starts at 12 cm at time 0.
x: 0 .. 6 | 1 | t [h]
y: 0 .. 35 | 5 | L [cm]
f: 12 + 3*x | modra | 0 .. 6
točka: 0; 12
točka: 2; 18
točka: 4; 24
točka: 6; 30
:::
= 3 cm/h | 0.1
~ 5 | You calculated $30/6$, as if the line went through the origin. At time $0$ the icicle was already $12\,\mathrm{cm}$ long.
~ 2 | You calculated $12/6$; this is the initial length divided by the time, not the change.
> $k = \dfrac{30 - 12}{6 - 0} = 3$, so $3\,\mathrm{cm/h}$.

? A maple fruit with whole wings falls in $(1.52 \pm 0.09)\,\mathrm{s}$, a fruit with slightly shorter wings in $(1.58 \pm 0.09)\,\mathrm{s}$. What can you conclude?
- Longer wings shorten the falling time.
~ The difference between the means is only $0.06\,\mathrm{s}$, less than the deviation. You cannot claim this from these measurements.
- Shorter wings certainly lengthen the falling time.
~ Here too the difference is smaller than the deviation, so it may be just the result of the scatter of the measurements.
+ The difference is smaller than the deviation, so we cannot confirm an effect of the wings from these measurements.
> You may declare a difference to be an effect only when it is larger than the deviation. With more repeats the means would be more reliable.

? On the same day a hiker measures the air temperature in the shade: at $600\,\mathrm{m}$ above sea level $14\,^\circ\mathrm{C}$, at $1100\,\mathrm{m}$ $11\,^\circ\mathrm{C}$, at $1600\,\mathrm{m}$ $8\,^\circ\mathrm{C}$. What temperature does he expect at the summit at $2100\,\mathrm{m}$?
- $10.5\,^\circ\mathrm{C}$
~ You used direct proportion ($8 \cdot \dfrac{2100}{1600}$). The temperature falls with height, and besides, the line does not go through the origin.
- $2\,^\circ\mathrm{C}$
~ You subtracted $6\,^\circ\mathrm{C}$, which is right for $1000\,\mathrm{m}$. From $1600\,\mathrm{m}$ to $2100\,\mathrm{m}$ there is only $500\,\mathrm{m}$.
+ $5\,^\circ\mathrm{C}$
- It is impossible to make a prediction.
~ The points lie on a straight line and the summit is only a little above the measured range, so extending the line a little makes sense.
> For every $500\,\mathrm{m}$ it gets colder by $3\,^\circ\mathrm{C}$ ($k = -0.6\,^\circ\mathrm{C}$ per $100\,\mathrm{m}$), so at the summit it is $8 - 3 = 5\,^\circ\mathrm{C}$.

<<RACUN
vrednost: (1.52+1.48+1.61+1.45+1.54)/5 | 1.52
vrednost: 1.61-1.52 | 0.09
vrednost: 360/300 | 1.2
enote: 1.2*cm | 12*mm
enote: 0.012*m*m^2 | 12*L
vrednost: (16-42)/(10-0) | -2.6
vrednost: 42/2.6 | 16.2
vrednost: 37/2 | 18.5
vrednost: 2.01/1.42 | 1.42
vrednost: 1.42^2 | 2.02
vrednost: 2.84^2 | 8.07
vrednost: 8.06/2.0 | 4.03
vrednost: 9.00/4.03 | 2.2
vrednost: 0.09/1.52*100 | 5.9
vrednost: (30-12)/(6-0) | 3
vrednost: (11-14)/500*100 | -0.6
vrednost: 8-3 | 5
>>

:::simboli
\bar{x} | mean of the measurements | \bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n} | | the unit is the same as the unit of the measurements
x_1, x_2, x_n | individual measurements | | |
n | number of measurements | | – |
\Delta x | deviation (largest difference from the mean) | | | we write the result as $\bar{x} \pm \Delta x$
k | gradient of the line | k = \frac{y_B - y_A}{x_B - x_A} | | unit of the vertical axis divided by the unit of the horizontal one
x_A, x_B | horizontal coordinates of the points $A$ and $B$ on the line | | |
y_A, y_B | vertical coordinates of the points $A$ and $B$ on the line | | |
V | volume of the collected water | V = h \cdot S | mL |
S | area of the opening of the container | | cm^2 |
h | height of the water, depth of the snow | | cm |
\bar{t} | mean falling time | \bar{t} = \frac{t_1 + t_2 + t_3 + t_4 + t_5}{5} | s |
t_1, t_2, t_3, t_4, t_5 | measured falling times of the fruit | | s |
\Delta t | deviation of the falling time | | s |
h_A, h_B | depth of the snow at the points $A$ and $B$ on the line | | cm |
t_A, t_B | time at the points $A$ and $B$ on the line | | h |
A, B | points on the line from which we calculate the gradient | | |
T | period of the swing | | s |
l | length of the rope | l = \frac{T^2}{k} | m |
:::
