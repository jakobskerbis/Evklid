---
izvirnik: 5eb0967ac249
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Suppose we weigh a baby on simple scales that are precise to $50\,\text{g}$. Mum steps onto old analogue bathroom scales with half-kilogram divisions. Which measurement is more precise?

At first glance weighing the baby seems more precise, since $50\,\text{g}$ is ten times less than $500\,\text{g}$. And yet when Mum is weighed the error **as a share** is two times smaller. The baby has a mass of $4\,\text{kg}$, so $50\,\text{g}$ is as much as about $1.3\,\%$ of its mass. Mum has a mass of $80\,\text{kg}$, and half a kilogram is only about $0.6\,\%$ of her mass.

No measurement is perfectly exact. A doctor who measures body temperature must know whether the difference between $37.2\,^\circ\text{C}$ and $37.4\,^\circ\text{C}$ is real or only caused by the thermometer. That is why we learn two measures of error and how to write down a result honestly.

## Razlaga

**Where errors come from.** A nurse measures the height of the same boy five times. Each time she gets a slightly different number. Her view of the scale is not quite perpendicular, the boy stands up a little straighter once, his hair gets pressed down. The body also changes by itself: in the morning we are taller than in the evening, adults by about $1\,\text{cm}$ on average. We call this kind of error a **measurement error**. It is not a mistake but the unavoidable uncertainty of every measurement.

**Measurements on a number line.** We draw the five measured heights as dots on a number line:

:::risba premica
opis: A number line of height in centimetres from 172.0 to 173.0. The dots are five measurements: 172.1, 172.3, 172.5, 172.6 and 172.8 cm. The mean, 172.46 cm, is marked with an open circle. The thick band reaches from 172.10 to 172.82 cm and covers all the dots.
od: 172
do: 173
korak: 0,1
oznake: ne
oznaka: 172 | 172,0
oznaka: 173 | 173,0
oznaka: 172,46 | x̄ = 172,46
točka: 172,46 | | oranžna prazna
interval: 172,1 .. 172,82 | | siva
točka: 172,1
točka: 172,3
točka: 172,5
točka: 172,6
točka: 172,8
podnapis: Height in centimetres.
:::

The dots are at $172.1$; $172.3$; $172.5$; $172.6$ and $172.8\,\text{cm}$.

The dots are scattered around the middle. The middle is marked by an open circle labelled “x̄ = 172.46”, just to the left of the dot $172.5$: this is the **mean** $\bar{x}$, the sum of all the measurements divided by their number $n$. The mean is our best estimate of the true value.

**The width of the band.** The thick grey band covers all the dots. On each side it reaches as far from the mean as the largest deviation of any measurement from the mean. This deviation is the **absolute error** $\Delta x$. It has the same unit as the measured quantity, here centimetres. The true height most probably lies within this band. We take the largest deviation so that the band covers all the measurements and we are on the safe side. Some textbooks take the average deviation; the band is then narrower (here $0.2\,\text{cm}$ instead of $0.4\,\text{cm}$), but the form of the result stays the same.

The picture below shows the same five measurements in order. The horizontal dashed line is the mean $172.46\,\text{cm}$, and the grey band reaches $0.36\,\text{cm}$ above and below it. In the app, move the slider for the fifth measurement. Notice two things. If you move it by $0.5\,\text{cm}$ (to $173.1\,\text{cm}$), the mean moves by only a fifth of that, by $0.1\,\text{cm}$. At first the band widens slowly, but once the fifth measurement becomes the furthest one (above about $173.0\,\text{cm}$), it widens quickly: at $173.4\,\text{cm}$ the error is $0.78\,\text{cm}$, more than twice as large. So a single bad measurement greatly increases the error.

:::risba graf
opis: Five height measurements as points in order: 172.3 cm, 172.8 cm, 172.5 cm, 172.1 cm and a fifth measurement, which is now {p:.1} cm (in the app you change it with a slider). The horizontal dashed line is the mean {13794/100+p/5:.2} cm. The grey band reaches up and down from the mean by the absolute error {(7/20+abs(6902-40*p)/200+abs(80*p-13794)/100+abs(7/20+abs(6902-40*p)/200-abs(80*p-13794)/100))/2:.2} cm and covers all the points.
x: 0 .. 6 | 1 | measurement
y: 171 .. 174 | 0,5 | h (cm)
drsnik: p | 171,6 .. 173,4 | 0,1 | 172,6 | fifth measurement in centimetres
pravokotnik: 0,5; 13794/100+p/5-(7/20+abs(6902-40*p)/200+abs(80*p-13794)/100+abs(7/20+abs(6902-40*p)/200-abs(80*p-13794)/100))/2 .. 5,5; 13794/100+p/5+(7/20+abs(6902-40*p)/200+abs(80*p-13794)/100+abs(7/20+abs(6902-40*p)/200-abs(80*p-13794)/100))/2 | siva
črta: 0,5; 13794/100+p/5 -> 5,5; 13794/100+p/5 | oranžna črtkano
točka: 1; 172,3
točka: 2; 172,8
točka: 3; 172,5
točka: 4; 172,1
točka: 5; p | 5. | levo
podnapis: Fifth measurement {p:.1} cm: mean {13794/100+p/5:.2} cm, absolute error {(7/20+abs(6902-40*p)/200+abs(80*p-13794)/100+abs(7/20+abs(6902-40*p)/200-abs(80*p-13794)/100))/2:.2} cm.
:::

And what if we get the same number five times, or measure only once? Then we cannot get the band from the scatter of the dots. For the absolute error we take the **smallest division of the instrument**: for a thermometer with divisions of $0.1\,^\circ\text{C}$ this is $0.1\,^\circ\text{C}$. The general rule: the absolute error is the largest deviation from the mean, but **never smaller than the smallest division** of the instrument. For instruments with a scale some textbooks take half a division; at school you will meet both rules.

**Random and systematic errors.** So far the errors have been random: too much one time, too little the next, so they partly cancel out in the mean. It is different with scales that always show $0.3\,\text{kg}$ too much. Such a **systematic error** shifts all the measurements in the same direction, so the mean does not remove it. We discover it only by comparing with another instrument or with a weight of known mass. The mean is the best estimate only for random errors.

:::premisli
Suppose the nurse measured the height ten more times with the same instrument. Would the band around the mean be narrower, wider or about the same?
---
About the same, if anything slightly wider. The band shows how much the individual measurements differ, and this depends on the instrument and on the way of measuring, not on the number of measurements. Because the error is the largest deviation from the mean, new measurements often widen it a little, but it does not become much narrower. More measurements make the **mean** more reliable, but only a more precise instrument gives a narrower band.
:::

**Writing the result.** We write the result as the mean and the absolute error in brackets, with the unit outside:

$$h = (172.5 \pm 0.4)\,\text{cm}$$

The rules for writing it:

- We round the absolute error to **one significant figure**, so we keep only the first non-zero digit (e.g. $0.36 \to 0.4$). Why only one? The error itself is only an estimate, perhaps off by a third, so its second digit is not reliable. Some textbooks keep two figures when the first digit is $1$ ($0.14$ stays $0.14$), because rounding to $0.1$ would reduce the error by almost a third.
- We round the mean to **the same decimal place** as the error ($172.46 \to 172.5$).
- More decimal places than this have no meaning: if the error already reaches into the tenths, the hundredths are merely random.

**Comparing as shares.** For the baby and Mum we did not compare grams but shares. We divide the absolute error by the measured value and get the **relative error** $\delta$:

$$\delta = \frac{\Delta x}{\bar{x}}$$

The relative error has no unit, because the units cancel. We usually write it as a percentage, rounded to one or two significant figures. It tells us how precise a measurement is: the smaller it is, the better the measurement.

| measurement | $\Delta x$ | $\bar{x}$ | $\delta$ |
|---|---|---|---|
| baby on the scales | $0.05\,\text{kg}$ | $4\,\text{kg}$ | $1.3\,\%$ |
| Mum on the scales | $0.5\,\text{kg}$ | $80\,\text{kg}$ | $0.6\,\%$ |
| baby's head circumference | $0.1\,\text{cm}$ | $35\,\text{cm}$ | $0.3\,\%$ |

The relative error describes the measurement, not the instrument: the same scales give a smaller relative error for a larger mass. A tape measure measures length and the scales measure mass, but we can still compare the measurements: measuring the head circumference has the smallest relative error. This is exactly why the relative error is useful: with it we compare the precision of different quantities.

**When the relative error makes no sense.** A share makes sense only for a quantity with a true zero: $0\,\text{kg}$ means that there is no mass. For temperature in degrees Celsius the zero is chosen arbitrarily (the freezing point of water). An error of $0.1\,^\circ\text{C}$ would be “$0.3\,\%$” at $37\,^\circ\text{C}$, but as much as “$20\,\%$” at $0.5\,^\circ\text{C}$, although the thermometer measures equally well. So for body temperature we compare absolute errors. A thermometer precise to a tenth gives $(37.2 \pm 0.1)\,^\circ\text{C}$ and $(37.4 \pm 0.1)\,^\circ\text{C}$: the bands from $37.1$ to $37.3$ and from $37.3$ to $37.5$ only just touch. The difference is therefore barely detectable; only a more precise thermometer would separate them reliably.

:::premisli
With the same ruler (divisions of $1\,\text{mm}$) we measure the length of a finger and the length of a thigh bone. For which measurement is the relative error smaller? Why?
---
For the thigh bone. The absolute error is $1\,\text{mm}$ for both, but the thigh bone is much longer. The same millimetre is a smaller share of a long bone.
:::

In the simulation “Measurement error and the mean” below, measure the same object ten times with a centimetre ruler, then ten times with a millimetre ruler. Compare the relative errors and watch how the band around the mean gets narrower.

## Rešeni primeri

### Example 1: one measurement of body mass

At the surgery a boy is weighed on digital scales that are precise to $0.1\,\text{kg}$. They show $63.8\,\text{kg}$. Write down the result and calculate the relative error.

**Podatki:** $m = 63.8\,\text{kg}$ (one measurement), smallest division $0.1\,\text{kg}$
**Iščemo:** the written result and the relative error $\delta$

:::formula
For one measurement $\Delta m$ is the smallest division; $\delta = \dfrac{\Delta m}{m}$
:::

**Rešitev:**

1. There is only one measurement, so the absolute error is simply the division: $\Delta m = 0.1\,\text{kg}$.
2. The result: $m = (63.8 \pm 0.1)\,\text{kg}$. Mass has a true zero, so a share makes sense.
3. The relative error: $\delta = \dfrac{0.1\,\text{kg}}{63.8\,\text{kg}} \approx 0.0016 \approx 0.16\,\%$.
4. Answer: $m = (63.8 \pm 0.1)\,\text{kg}$, the relative error is approximately $0.16\,\%$.

### Example 2: five measurements of height

A nurse measures a boy's height five times: $172.3\,\text{cm}$; $172.8\,\text{cm}$; $172.5\,\text{cm}$; $172.1\,\text{cm}$ and $172.6\,\text{cm}$. Write down the result and calculate the relative error.

**Podatki:** $h_1 = 172.3\,\text{cm}$, $h_2 = 172.8\,\text{cm}$, $h_3 = 172.5\,\text{cm}$, $h_4 = 172.1\,\text{cm}$, $h_5 = 172.6\,\text{cm}$
**Iščemo:** the result in the form $h = (\bar{h} \pm \Delta h)$ and the relative error $\delta$

:::formula
$\bar{h} = \dfrac{h_1 + h_2 + \dots + h_5}{5}$, $\Delta h$ = largest deviation from $\bar{h}$, $\delta = \dfrac{\Delta h}{\bar{h}}$
:::

**Rešitev:**

1. The sum of the measurements is $862.3\,\text{cm}$, so $\bar{h} = \dfrac{862.3\,\text{cm}}{5} = 172.46\,\text{cm}$.
2. The two extreme measurements deviate the most: $172.46 - 172.1 = 0.36$ and $172.8 - 172.46 = 0.34$. The larger deviation is $0.36\,\text{cm}$.
3. We round the error to one significant figure: $\Delta h = 0.4\,\text{cm}$. So we round the mean to tenths: $\bar{h} = 172.5\,\text{cm}$.
4. The relative error: $\delta = \dfrac{0.4\,\text{cm}}{172.5\,\text{cm}} \approx 0.0023 \approx 0.2\,\%$.
5. Answer: the boy's height is $h = (172.5 \pm 0.4)\,\text{cm}$, the relative error is about $0.2\,\%$.

### Example 3: which dose is too small for the syringe

An ordinary $5$-millilitre syringe has divisions of $0.2\,\text{ml}$. The doctor requires the relative error of the dose to be at most $5\,\%$. What is the smallest dose that we may still measure out with this syringe? Is it suitable for a dose of $0.5\,\text{ml}$? And what about a $1$-millilitre syringe with divisions of $0.01\,\text{ml}$?

**Podatki:** $\Delta V = 0.2\,\text{ml}$ ($5$-ml syringe), division of the $1$-ml syringe $0.01\,\text{ml}$, largest permitted $\delta = 5\,\% = 0.05$, dose $V_2 = 0.5\,\text{ml}$
**Iščemo:** the smallest dose $V_\text{min}$ and the relative error at $V_2$ for both syringes

:::formula
$\delta = \dfrac{\Delta V}{V}$, rearranged $V_\text{min} = \dfrac{\Delta V}{\delta}$
:::

**Rešitev:**

1. We are looking for the volume at which the relative error is exactly $5\,\%$, so we rearrange the equation: $V_\text{min} = \dfrac{\Delta V}{\delta}$.
2. $V_\text{min} = \dfrac{0.2\,\text{ml}}{0.05} = 4\,\text{ml}$. For larger doses the error is an even smaller share.
3. For $V_2 = 0.5\,\text{ml}$ with the $5$-ml syringe: $\delta = \dfrac{\Delta V}{V_2} = \dfrac{0.2\,\text{ml}}{0.5\,\text{ml}} = 0.4 = 40\,\%$, which is eight times too much.
4. With the $1$-ml syringe: $\delta = \dfrac{0.01\,\text{ml}}{0.5\,\text{ml}} = 0.02 = 2\,\%$, which is below the limit, because the division is twenty times smaller.
5. Answer: with the $5$-ml syringe we may measure out at least $4\,\text{ml}$. It is not suitable for $0.5\,\text{ml}$, but the $1$-ml syringe is.

The graph shows the relative error against the dose for the $5$-ml syringe. The curve falls because we divide the same division by an ever larger dose. It crosses the dashed $5\,\%$ limit at $4\,\text{ml}$; at $0.5\,\text{ml}$ the point is high up, at $40\,\%$. In the app, move the slider for the syringe division towards $0.01\,\text{ml}$ and watch how the intersection with the limit slides to the left.

:::risba graf
opis: A graph of the relative error δ in per cent against the dose V in millilitres for a syringe with divisions of {d} ml. The curve falls as the dose increases. The horizontal dashed line is the permitted limit of 5 %. The curve crosses it at {20*d:.2} ml. The point at a dose of 0.5 ml has a relative error of {200*d:.1} %.
x: 0 .. 6 | 1 | V (ml)
y: 0 .. 45 | 10 | δ (%)
drsnik: d | 0,01 .. 0,2 | 0,005 | 0,2 | syringe division in millilitres
f: 100*d/x | modra | 0,1 .. 5,2
črta: 0; 5 -> 6; 5 | oranžna črtkano
napis: 6; 5 | limit 5 % | nad levo | oranžna
točka: 20*d; 5 | | | oranžna
točka: 0,5; 200*d | {200*d:.1} % | nad desno
podnapis: Division {d} ml: 5 % limit at {20*d:.2} ml, at 0.5 ml the error is {200*d:.1} %.
:::

:::premisli
What is the largest division for which the point at $0.5\,\text{ml}$ falls exactly on the $5\,\%$ limit? Predict it, then check with the slider.
---
$\Delta V = 0.05 \cdot 0.5\,\text{ml} = 0.025\,\text{ml}$. Any syringe with divisions of $0.025\,\text{ml}$ or less is fine enough, so the $1$-ml syringe with $0.01\,\text{ml}$ is suitable.
:::

### Example 4: your turn

We often count the pulse for only $15\,\text{s}$ and multiply the number by $4$. We count $18$ beats. When counting we can be off by one beat, because we do not know whether we started on a beat or just after it. Write down the pulse rate per minute with its absolute error and calculate the relative error.

**Podatki:** $N = 18$ beats in $15\,\text{s}$, $\Delta N = 1$ beat
**Iščemo:** the pulse rate $f$ per minute, its absolute error $\Delta f$ and the relative error $\delta$

:::formula
A minute has four quarters: $f = 4N$ and $\Delta f = 4\,\Delta N$; $\delta = \dfrac{\Delta f}{f}$
:::

**Rešitev:**

1. Pulse rate per minute: $f = 4 \cdot 18 = 72$ beats per minute.
2. We multiply the measured number by $4$, so its uncertainty is also multiplied by $4$: from $17$ to $19$ beats becomes from $68$ to $76$ per minute, so $\Delta f = 4 \cdot 1 = 4$ beats per minute.
3. Write down the result and calculate the relative error yourself, then check:

:::premisli
What is the result, and how large is the relative error?
---
$f = (72 \pm 4)$ beats per minute, $\delta = \dfrac{4}{72} \approx 0.056 \approx 6\,\%$. You get the same from $\dfrac{1}{18}$: multiplying by $4$ does not change the relative error. If we counted for a whole minute, the error would be only one beat out of $72$, approximately $1.4\,\%$.
:::

## Pogoste napake

- **“More decimal places are more precise.”** The calculator displays $172.46$, so some people write $(172.46 \pm 0.36)\,\text{cm}$. The hundredths have no meaning here, since the error already reaches into the tenths. Round the error to one significant figure and the mean to the same decimal place.
- **Comparing absolute errors.** “$50\,\text{g}$ is less than $0.5\,\text{kg}$, so the baby was weighed more precisely.” The absolute error alone does not tell you how good a measurement is, because it does not compare it with the size of the quantity. Use the relative error for comparisons.
- **Upside-down fraction or forgotten per cent.** For $\Delta V = 5\,\text{ml}$ and $V = 250\,\text{ml}$ some people calculate $\dfrac{250}{5} = 50$ or write $0.02\,\%$. The correct result is $\dfrac{5}{250} = 0.02 = 2\,\%$: the error goes on top, and for per cent we multiply by $100$.
- **Range instead of deviation.** Some people take the difference between the largest and the smallest measurement as the absolute error. That is the width of the whole band, but the error reaches only from the mean to the further edge, so it is less than the whole range.
- **“A careful measurer has no error.”** Even when you get the same number several times, the error is at least one division of the instrument. The instrument itself already limits the precision.

## Povzetek

- Every measurement has a measurement error: because of the instrument, the reading and changes in the body being measured.
- For several measurements the best estimate is the mean $\bar{x}$; the absolute error $\Delta x$ is the largest deviation of a measurement from the mean.
- For one measurement (or identical measurements) $\Delta x$ is the smallest division of the instrument.
- The result: $x = (\bar{x} \pm \Delta x)$ unit; $\Delta x$ to one significant figure, $\bar{x}$ to the same decimal place.
- The relative error $\delta = \dfrac{\Delta x}{\bar{x}}$ has no unit and is usually given in per cent; with it we compare the precision of different measurements.
- The absolute error has the unit of the quantity; the same absolute error for a larger quantity means a smaller relative error.

## Drugače: Z analogijo

Imagine measurements as darts thrown at a target. Each throw lands in a slightly different place, but the darts gather around some point.

- The middle of the group of darts is the **mean**.
- The circle that covers all the darts has a radius equal to the **absolute error**.
- The size of the target is the size of the measured quantity $\bar{x}$: a small target is a small quantity.
- The ratio of the radius of the circle to the radius of the target is the **relative error**.

Note: in physics a target is often also used to illustrate the difference between accuracy and precision. Here we are only interested in how large the radius of the circle of hits is compared with the radius of the target.

:::risba skica
opis: Two targets with the same group of five hits. The left target has a radius of 4 cm, the right one 10 cm. On both, an orange circle with a radius of 2 cm, labelled Δx, surrounds the hits. On the left target the circle reaches to half the radius of the target, on the right one only to a fifth.
območje: -1; -2 .. 29; 21
enota: 10
krog: 4; 10,5 | 4 | siva
krog: 18,5; 10,5 | 10 | siva
krog: 4,5; 10,2 | 2 | oranžna
krog: 19; 10,2 | 2 | oranžna
napis: 4,5; 12,6 | Δx | nad
napis: 19; 12,6 | Δx | nad
točka: 5,1; 11
točka: 3,5; 11,6
točka: 5,9; 9,6
točka: 4,9; 9
točka: 3,3; 9,6
točka: 19,6; 11
točka: 18; 11,6
točka: 20,4; 9,6
točka: 19,4; 9
točka: 17,8; 9,6
napis: 4; -1 | radius 4 cm | sredina
napis: 18,5; -1 | radius 10 cm | sredina
podnapis: The circle of hits has a radius of 2 cm on both targets: on the left this is half the radius of the target, on the right a fifth.
:::

A circle with a radius of $2\,\text{cm}$ is huge on a target with a radius of $4\,\text{cm}$ (half the radius), but small on a target with a radius of $10\,\text{cm}$ (a fifth of the radius). It was the same with the baby and Mum: Mum's error in grams was larger, but the target (her mass) was larger still.

A better thrower (a more precise instrument) draws a smaller circle. A longer series of throws does not shrink the circle; it only determines the middle of the group more reliably.

## Drugače: Iz vsakdanjega življenja

When you open a map on your phone, it draws a pale circle around your dot. This circle is the absolute error of the position, for example $\pm 10\,\text{m}$.

- If you are looking for the entrance to the health centre, $10\,\text{m}$ is a lot: you may be on the wrong side of the building.
- If you are driving $100\,\text{km}$ to the seaside, $10\,\text{m}$ is negligible: it is only $0.01\,\%$ of the journey.

The absolute error is the same in both cases, but the relative error is very different. That is why it matters what we are measuring and how large the quantity is.

## Preveri se

? A medical record says: “body height $(158 \pm 1)\,\text{cm}$”. What does $1\,\text{cm}$ mean?
- The relative error, which is $1\,\%$.
~ The relative error has no unit and here it would be $\dfrac{1}{158} \approx 0.6\,\%$. The number with the unit cm is the absolute error.
+ The absolute error: the true height is most probably between $157\,\text{cm}$ and $159\,\text{cm}$.
- That the nurse made a mistake of $1\,\text{cm}$ when measuring.
~ A measurement error is not a mistake. It is the unavoidable uncertainty of a measurement, which an honest record always states.
> The number after $\pm$ with a unit is the absolute error. It tells you how far the true value may be from the recorded value.

? Put the measurements in order from the most precise (smallest relative error) to the least precise.
1. height of an adult $(180 \pm 1)\,\text{cm}$
2. length of a newborn baby $(50.0 \pm 0.5)\,\text{cm}$
3. mass of a tablet $(500 \pm 10)\,\text{mg}$
4. dose of syrup $(5.0 \pm 0.2)\,\text{ml}$
> Relative errors: adult approximately $0.6\,\%$, newborn $1\,\%$, tablet $2\,\%$, syrup $4\,\%$. We must not order them by absolute error ($1\,\text{cm}$; $0.5\,\text{cm}$; $10\,\text{mg}$; $0.2\,\text{ml}$): the units are different and the size of the quantity matters.

? The nurse rewrites the boy's height $(172.5 \pm 0.4)\,\text{cm}$ in metres. What happens to the relative error?
- It becomes a hundred times smaller, because the number after $\pm$ is now $0.004$.
~ In metres the absolute error is indeed written with a number a hundred times smaller, but so is the mean. The quotient stays the same.
- The absolute error stays $0.4$, but the relative error increases.
~ The absolute error has a unit: $0.4\,\text{cm} = 0.004\,\text{m}$. When you convert, its number changes too.
+ It stays the same, approximately $0.2\,\%$.
> $\delta = \dfrac{0.004\,\text{m}}{1.725\,\text{m}} = \dfrac{0.4\,\text{cm}}{172.5\,\text{cm}} \approx 0.2\,\%$. The relative error has no unit, so converting does not change it.

? The number line shows three measurements of the length of an arm in centimetres. Read them off and enter the absolute error.
:::risba premica
opis: A number line from 61.0 to 62.0 cm with divisions of 0.1 cm. Only the two ends are labelled. Three dots are at 61.2, 61.4 and 61.9 cm.
od: 61
do: 62
korak: 0,1
oznake: ne
oznaka: 61 | 61,0
oznaka: 62 | 62,0
točka: 61,2
točka: 61,4
točka: 61,9
podnapis: Length of the arm in centimetres.
:::
= 0.4 cm | 0.02
~ 0.7 | That is the range between the two extreme measurements. The error reaches only from the mean $61.5\,\text{cm}$ to the furthest measurement.
~ 0.3 | That is the deviation of the measurement $61.2\,\text{cm}$. The measurement $61.9\,\text{cm}$ deviates more from the mean, by $0.4\,\text{cm}$.
~ 0.1 | That is the division of the instrument, which is only the lower limit of the error. Here the measurements deviate more from the mean, so the error is larger.
> The mean is $\dfrac{61.2 + 61.4 + 61.9}{3}\,\text{cm} = 61.5\,\text{cm}$. The largest deviation is that of $61.9\,\text{cm}$: $\Delta x = 0.4\,\text{cm}$, the result $(61.5 \pm 0.4)\,\text{cm}$.

? The graph shows the relative error of a $5$-ml syringe with divisions of $0.2\,\text{ml}$. At what dose is the relative error $10\,\%$? Read it from the graph and check by calculation.
:::risba graf
opis: A graph of the relative error δ in per cent against the dose V in millilitres for a syringe with divisions of 0.2 ml. The curve falls as the dose increases. The horizontal dashed line marks 10 %. The curve crosses it at 2 ml.
x: 0 .. 6 | 1 | V (ml)
y: 0 .. 45 | 10 | δ (%)
f: 20/x | modra | 0,45 .. 5,2
črta: 0; 10 -> 6; 10 | oranžna črtkano
napis: 6; 10 | 10 % | nad levo | oranžna
podnapis: Division 0.2 ml.
:::
= 2 ml | 0.1
~ 0.02 | You did not convert the per cent: $\dfrac{0.2}{10} = 0.02$. The correct value is $10\,\% = 0.1$.
~ 0.5 | That is the upside-down fraction $\dfrac{0.1}{0.2}$. The dose is $\dfrac{\Delta V}{\delta}$.
~ 10 | That is the relative error in per cent, which you read on the vertical axis. You read the dose on the horizontal axis.
> The curve crosses the $10\,\%$ line at $2\,\text{ml}$. Calculation: $V = \dfrac{\Delta V}{\delta} = \dfrac{0.2\,\text{ml}}{0.1} = 2\,\text{ml}$.

? A nurse measures a baby's head circumference three times. The calculator gives a mean of $35.733\,\text{cm}$, and the largest deviation is $0.27\,\text{cm}$. Which way of writing the result is correct?
+ $(35.7 \pm 0.3)\,\text{cm}$
- $(35.733 \pm 0.27)\,\text{cm}$
~ More decimal places are not more precise. We round the error to one significant figure ($0.3$) and the mean to tenths.
- $(35.73 \pm 0.3)\,\text{cm}$
~ The error reaches into the tenths, so the hundredths of the mean have no meaning. Round the mean to the same decimal place as the error.
- $(36 \pm 0.3)\,\text{cm}$
~ Rounded too much: the error is in tenths, so we write the mean to tenths too.
> Error $0.27 \to 0.3$ (one significant figure), mean $35.733 \to 35.7$ (the same decimal place).

<<RACUN
vrednost: 0.05/4 | 0.0125
vrednost: 0.5/80 | 0.00625
vrednost: 0.1/35 | 0.0029
vrednost: 0.1/0.5 | 0.2
vrednost: 0.1/63.8 | 0.0016
vrednost: 0.2/0.1 | 2
vrednost: (172.3+172.8+172.5+172.1+172.6)/5 | 172.46
vrednost: 172.46-172.1 | 0.36
vrednost: 172.8-172.46 | 0.34
vrednost: 0.4/172.5 | 0.0023
vrednost: (689.7+173.4)/5 | 172.62
vrednost: 173.4-172.62 | 0.78
vrednost: 0.2/0.05 | 4
vrednost: 0.2/0.5 | 0.4
vrednost: 0.01/0.5 | 0.02
vrednost: 0.05*0.5 | 0.025
vrednost: 1/180 | 0.0056
vrednost: 0.5/50 | 0.01
vrednost: 10/500 | 0.02
vrednost: 0.2/5 | 0.04
vrednost: 0.004/1.725 | 0.0023
vrednost: 4*18 | 72
vrednost: 4/72 | 0.056
vrednost: 1/72 | 0.014
vrednost: 1/158 | 0.006
vrednost: (61.2+61.4+61.9)/3 | 61.5
vrednost: 61.9-61.5 | 0.4
vrednost: 5/250 | 0.02
>>

:::simboli
\delta | relative error | \delta = \frac{\Delta x}{\bar{x}} | – | often in per cent
x | measured quantity
\bar{x} | mean of the measurements | \bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}
n | number of measurements | | –
\Delta x | absolute error | | | largest deviation from the mean, at least the smallest division of the instrument
m | measured body mass | | kg
\Delta m | absolute error of the mass | | kg | for one measurement the smallest division
h | body height | | cm | we write the result as $h = (\bar{h} \pm \Delta h)$
\bar{h} | mean of the height measurements | \bar{h} = \dfrac{h_1 + h_2 + \dots + h_5}{5} | cm
h_1, h_2, h_3, h_4, h_5 | individual height measurements | | cm
\Delta h | absolute error of the height | | cm | largest deviation from $\bar{h}$
V | measured-out volume | | ml
V_\text{min} | smallest permitted dose | V_\text{min} = \dfrac{\Delta V}{\delta} | ml
V_2 | dose $0.5\,\text{ml}$ | | ml
\Delta V | absolute error of the volume | | ml | smallest division of the syringe
f | heart rate per minute | f = 4N | /min
\Delta f | absolute error of the pulse rate | \Delta f = 4\,\Delta N | /min
N | number of beats in 15 s | | –
\Delta N | absolute error of the count | | – | one beat
:::
