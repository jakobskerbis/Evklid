---
izvirnik: 8fd9def9a4c3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The astronomy club is waiting on the school playground for the International Space Station (ISS). In the evening sky it appears as a bright dot gliding uniformly past the stars. Five pupils with stopwatches on their phones measure how long it takes to get from the top of the chimney to the bell tower. They get five different times.

Žan is convinced: “If everyone measured correctly, we would get the same number. One measurement is right, the rest of you made a mistake. Mine is right, because I'm the quickest.”

Is Žan right? And which number should the club write in its observation log? Everyone who measures needs the answer: an astronomer measuring the position of a planet, a doctor measuring blood pressure, and you when you measure the length of a pendulum in a practical.

## Razlaga

**What they measured.** They all measured the same pass, so the same time. The results:

| Pupil | Time $t$ [s] | Deviation from $42.1\,\text{s}$ [s] |
|---|---|---|
| Ana | $41.8$ | $-0.3$ |
| Žan | $42.4$ | $+0.3$ |
| Maja | $42.1$ | $0$ |
| Tim | $41.6$ | $-0.5$ |
| Lea | $42.6$ | $+0.5$ |

The third column tells you how far each time is above or below $42.1\,\text{s}$; you will find out where this number comes from a little further down. First notice three things. All the measurements are close to $42\,\text{s}$, none is very far away. Some are above the middle, some below it. The deviations upwards and downwards are similar in size; if we add them up, we get $0$.

**Why the measurements differ.** Nobody “made a mistake”. The difference between the measured and the true value is the **measurement error**. Every measurement has one, yours too. With a stopwatch it arises like this: everyone presses a little early or a little late, because a person needs time to notice the dot by the chimney and move a finger. One time you are too quick, another time too slow. This kind of error is called a **random error**: it is different in every measurement, sometimes it increases the result, sometimes it decreases it.

:::premisli
Žan claims that his measurement, $42.4\,\text{s}$, is the right one. What would he have to compare it with to prove this? Can he do so at all?
---
Nobody knows the true value, because Žan's stopwatch and his finger are not perfect either. His $42.4\,\text{s}$ is just one of five equally good measurements, all scattered around some middle value.
:::

**The mean.** Because errors upwards and downwards mostly cancel out, the best approximation to the true value is the middle of all the measurements. It is called the **mean** and we denote it by $\bar{t}$ (read “t bar”). We add up all the measurements and divide the sum by the number of measurements $n$:

$$\bar{t} = \frac{t_1 + t_2 + \dots + t_n}{n}$$

For the club: $\bar{t} = \dfrac{210.5\,\text{s}}{5} = 42.1\,\text{s}$.

**A picture on a number line.** We draw the measurements as dots:

:::risba premica
opis: A number line for time in seconds from 41.5 to 42.7. The dots are measurements: Tim 41.6, Ana 41.8, Maja 42.1, Žan 42.4, Lea 42.6. Maja's measurement is equal to the mean of 42.1 s.
od: 41,5
do: 42,7
korak: 0,1
oznake: ne
oznaka: 41,6 | 41,6
oznaka: 41,8 | 41,8
oznaka: 42,1 | 42,1
oznaka: 42,4 | 42,4
oznaka: 42,6 | 42,6
točka: 41,6 | Tim
točka: 41,8 | Ana
točka: 42,1 | Maja | oranžna
točka: 42,4 | Žan
točka: 42,6 | Lea
podnapis: Time t in seconds. The orange dot (Maja, 42.1 s) lies exactly on the mean.
:::

The dots crowd around the mean. Tim and Lea are the furthest away, both by $0.5\,\text{s}$.

**Absolute error.** The largest deviation from the mean is called the **absolute error** and is denoted by $\Delta t$ (read “delta t”). It tells you how far from the mean the true value may be. Here $\Delta t = 0.5\,\text{s}$. We write the result as the mean $\pm$ the absolute error:

$$t = (42.1 \pm 0.5)\,\text{s}$$

This means: the true value most probably lies somewhere between $41.6\,\text{s}$ and $42.6\,\text{s}$.

**More measurements, a more reliable mean.** A single measurement may by chance be far from the true value. With five measurements, one that is too fast and one that is too slow balance each other out. That is why in physics we always repeat a measurement.

:::premisli
The club adds a sixth measurement, $42.1\,\text{s}$. How does the mean change? Predict without calculating.
---
It stays $42.1\,\text{s}$. The new measurement is equal to the mean, so it moves the middle neither up nor down.
:::

**What the mean does not correct.** If all the pupils always stopped the stopwatch too late because they were waiting for Žan to call “now!”, all the times would be too long. Such a **systematic error** shifts all the measurements in the same direction, so the mean does not cancel it. You discover it only if you change the way you measure. There is also a third kind, the **gross error**: someone forgets to press and gets $63\,\text{s}$. A measurement like this, which is far off all the others, is excluded before we calculate the mean.

**The precision of the instrument.** As you already know, you cannot read an instrument more precisely than its smallest division. That is why we round the mean to as many decimal places as the measurements have (at most one more). If the calculator shows $42.133\ldots\,\text{s}$, we write $42.1\,\text{s}$.

In the simulation below (“Measurement and measurement error”), choose the ruler with centimetres and click “Measure 5 times” twice. Then repeat with the ruler with millimetres. Watch how wide the blue band around the mean is: with a more precise instrument it is narrower.

## Rešeni primeri

### Example 1: the diameter of Jupiter in a photograph

Four pupils use a ruler to measure the diameter of Jupiter in a photograph from the school telescope. They get $24\,\text{mm}$, $25\,\text{mm}$, $23\,\text{mm}$ and $24\,\text{mm}$. What is the mean?

**Podatki:** $d_1 = 24\,\text{mm}$, $d_2 = 25\,\text{mm}$, $d_3 = 23\,\text{mm}$, $d_4 = 24\,\text{mm}$, $n = 4$
**Iščemo:** the mean diameter $\bar{d}$

:::formula
$\bar{d} = \dfrac{d_1 + d_2 + d_3 + d_4}{n}$
:::

**Rešitev:**

1. We add up all the measurements: $24 + 25 + 23 + 24 = 96$, so $96\,\text{mm}$.
2. We divide the sum by the number of measurements, because we are looking for the middle: $\dfrac{96}{4} = 24$, so $24\,\text{mm}$.
3. Answer: the mean diameter of Jupiter in the photograph is $24\,\text{mm}$.

### Example 2: a meteor trail with absolute error

A photograph of the night sky shows a bright line, the trail of a meteor (a shooting star). Five pupils measure its length: $6.4\,\text{cm}$; $6.7\,\text{cm}$; $6.5\,\text{cm}$; $6.6\,\text{cm}$ and $6.3\,\text{cm}$. Write the result with the mean and the absolute error.

**Podatki:** $l_1 = 6.4\,\text{cm}$, $l_2 = 6.7\,\text{cm}$, $l_3 = 6.5\,\text{cm}$, $l_4 = 6.6\,\text{cm}$, $l_5 = 6.3\,\text{cm}$, $n = 5$
**Iščemo:** the mean $\bar{l}$, the absolute error $\Delta l$ and the written result

:::formula
$\bar{l} = \dfrac{l_1 + l_2 + \dots + l_5}{n}$, $\Delta l$ = the largest deviation from $\bar{l}$, result $l = (\bar{l} \pm \Delta l)$
:::

**Rešitev:**

1. Sum: $6.4 + 6.7 + 6.5 + 6.6 + 6.3 = 32.5$, so $32.5\,\text{cm}$.
2. Mean: $\dfrac{32.5}{5} = 6.5$, so $\bar{l} = 6.5\,\text{cm}$.
3. The deviations from the mean are $-0.1$; $+0.2$; $0$; $+0.1$ and $-0.2\,\text{cm}$. We look at the size of the deviation, not the sign.
4. The largest deviation is $0.2\,\text{cm}$, so $\Delta l = 0.2\,\text{cm}$.
5. Answer: the length of the trail is $l = (6.5 \pm 0.2)\,\text{cm}$.

### Example 3: a pass of the station and a gross error

The club measures a pass of the ISS between the same two points a second time. Six times: $58.2\,\text{s}$; $57.9\,\text{s}$; $58.4\,\text{s}$; $63.1\,\text{s}$; $58.0\,\text{s}$ and $58.3\,\text{s}$. Tim admits that he was looking away at the bell tower and stopped the stopwatch only a few seconds later. What is the time of the pass?

**Podatki:** $t_1 = 58.2\,\text{s}$, $t_2 = 57.9\,\text{s}$, $t_3 = 58.4\,\text{s}$, $t_4 = 63.1\,\text{s}$, $t_5 = 58.0\,\text{s}$, $t_6 = 58.3\,\text{s}$; one measurement is spoiled
**Iščemo:** the time of the pass $t = (\bar{t} \pm \Delta t)$

:::formula
First exclude the gross error, then $\bar{t} = \dfrac{t_1 + \dots + t_n}{n}$ and $\Delta t$ = the largest deviation from $\bar{t}$
:::

**Rešitev:**

1. The measurement $63.1\,\text{s}$ is off by almost $5\,\text{s}$, while the others are within half a second. This is a gross error, so we exclude it. That leaves $n = 5$.
2. Sum of the rest: $58.2 + 57.9 + 58.4 + 58.0 + 58.3 = 290.8$, so $290.8\,\text{s}$.
3. Mean: $\dfrac{290.8}{5} = 58.16$; we round to tenths like the measurements: $\bar{t} \approx 58.2\,\text{s}$.
4. Deviations from $58.16\,\text{s}$: the largest is for $57.9\,\text{s}$, namely $58.16 - 57.9 = 0.26$. We round up so as not to underestimate the error: $\Delta t = 0.3\,\text{s}$.
5. For comparison: with the spoiled measurement the mean would be $\dfrac{353.9}{6} \approx 58.98\,\text{s}$, almost a second too much. One gross error shifts everything.
6. Answer: the pass lasts $t = (58.2 \pm 0.3)\,\text{s}$.

### Example 4: your turn

A pupil measures the diameter of the Moon in a photograph four times. The mean is $38.5\,\text{mm}$. Three of the measurements are $38.2\,\text{mm}$; $38.9\,\text{mm}$ and $38.6\,\text{mm}$, but she did not write down the fourth. What was the fourth measurement?

**Podatki:** $\bar{d} = 38.5\,\text{mm}$, $n = 4$, $d_1 = 38.2\,\text{mm}$, $d_2 = 38.9\,\text{mm}$, $d_3 = 38.6\,\text{mm}$
**Iščemo:** the fourth measurement $d_4$

:::formula
Sum of all the measurements $= n \cdot \bar{d}$, so $d_4 = n \cdot \bar{d} - (d_1 + d_2 + d_3)$
:::

**Rešitev:**

1. From the mean we get the sum of all four: $4 \cdot 38.5 = 154$, so $154.0\,\text{mm}$.
2. Sum of the three known ones: $38.2 + 38.9 + 38.6 = 115.7$, so $115.7\,\text{mm}$.
3. Do the last step yourself, then check:

:::premisli
What is $d_4$?
---
$d_4 = 154.0\,\text{mm} - 115.7\,\text{mm} = 38.3\,\text{mm}$. Check: $\dfrac{38.2 + 38.9 + 38.6 + 38.3}{4} = 38.5$.
:::

## Pogoste napake

- **“One measurement is right, the others are wrong.”** That is what Žan thought. Every measurement has an error, even the most careful one, so none of them is “right”. The best approximation is the mean of them all.
- **“More decimal places means more precise.”** A calculator gives $58.16$ or $42.1333$, but a stopwatch with a human finger does not measure to hundredths of a second. Round the mean to the precision of the measurements.
- **“All the measurements go into the mean.”** A measurement that is obviously spoiled (a stopwatch stopped too late, a wrongly read division) shifts the mean a lot. First exclude the gross error.
- **“The mean removes all errors.”** It cancels only random ones, and even those only mostly: they go up one time and down another. If everyone measures with a ruler whose end is worn, all the lengths are too long, and the mean is too long as well.

## Povzetek

- Every measurement has a measurement error; that is why repeated measurements differ.
- Random errors are sometimes upwards, sometimes downwards; systematic ones shift everything in the same direction; we exclude a gross error.
- Mean: $\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$ is the best approximation to the true value.
- The absolute error $\Delta x$ is the largest deviation of a measurement from the mean. Result: $x = (\bar{x} \pm \Delta x)$ with the unit.
- We round the mean to the precision of the measurements. More measurements give a more reliable mean.

## Drugače: Korak za korakom s številkami

A recipe for every repeated measurement, using the times $12.4$; $12.7$; $12.5$; $12.6$ and $12.3\,\text{s}$ as an example:

1. **Look them over.** Is any measurement far from the others? Not here, all are between $12.3$ and $12.7\,\text{s}$.
2. **Add them up.** $12.4 + 12.7 + 12.5 + 12.6 + 12.3 = 62.5$
3. **Divide by the number of measurements.** $\dfrac{62.5}{5} = 12.5$, so $\bar{t} = 12.5\,\text{s}$.
4. **Find the largest deviation.** $12.7 - 12.5 = 0.2$ and $12.5 - 12.3 = 0.2$, so $\Delta t = 0.2\,\text{s}$.
5. **Write it down.** $t = (12.5 \pm 0.2)\,\text{s}$.
6. **Check that it makes sense.** The mean must lie between the smallest and the largest measurement. $12.5$ lies between $12.3$ and $12.7$.

## Drugače: Kot zgodba

In 1676 the Danish astronomer Ole Rømer observed Io, a moon of Jupiter. A little less than every two days Io enters Jupiter's shadow and “goes out”. Rømer recorded the times of these eclipses, night after night.

He did not rely on a single observation. He knew that he could be wrong by a minute or so: a cloud, an unsteady image in the telescope, tired eyes. So he observed the eclipses again and again and compared a large number of records.

From them he noticed something surprising: when the Earth was far from Jupiter, the eclipses were several minutes late, more than his reading error could have caused. From this he concluded that light needs time to get from Jupiter to us.

The lesson of the story: only when you know the size of your measurement error can you judge whether a difference between measurements is just chance or a discovery.

## Preveri se

? Which statement about measuring the same quantity several times is correct?
- If we measure correctly, we get the same number every time.
~ Even with careful measuring, every measurement has a small random error, so the measurements differ.
- The first measurement is the most reliable, because the person measuring is still focused.
~ The first measurement has no special role. All the measurements are equally good.
+ The best approximation to the true value is the mean of all the measurements.
- The largest measurement is the most reliable.
~ The largest measurement is just one of the scattered ones. There are errors upwards and downwards, so the true value is somewhere in between.
> Random errors go upwards one time and downwards another, and mostly cancel out in the mean.

? Five pupils measure the time in which a star disappears behind the edge of a roof: $12.4\,\text{s}$; $12.7\,\text{s}$; $12.5\,\text{s}$; $12.6\,\text{s}$; $12.3\,\text{s}$. What is the mean?
- $62.5\,\text{s}$
~ This is the sum. You still have to divide the sum by the number of measurements, $5$.
+ $12.5\,\text{s}$
- $12.7\,\text{s}$
~ This is the largest measurement. The mean is the middle, not the largest value.
- $12.4\,\text{s}$
~ This is only the first measurement. The mean takes all the measurements into account.
> $\bar{t} = \dfrac{62.5\,\text{s}}{5} = 12.5\,\text{s}$.

? Miha measures a length in a photograph of Saturn: $3.2\,\text{cm}$; $3.4\,\text{cm}$; $3.3\,\text{cm}$; $9.3\,\text{cm}$. He writes: $\bar{l} = \dfrac{19.2\,\text{cm}}{4} = 4.8\,\text{cm}$. Where is the mistake?
- He added up the measurements incorrectly.
~ The sum $19.2\,\text{cm}$ is correct. The problem is which measurements he added.
- He should have written the mean more precisely, $4.80\,\text{cm}$.
~ More decimal places do not correct a wrong mean. Besides, the measurements have only tenths.
+ The measurement $9.3\,\text{cm}$ is a gross error that he should have excluded.
- There is no mistake, the mean is correct.
~ The mean $4.8\,\text{cm}$ is larger than three of the four measurements, which shows that something has spoiled it.
> $9.3\,\text{cm}$ is far off the others (he probably read the wrong mark). Without it: $\bar{l} = \dfrac{9.9\,\text{cm}}{3} = 3.3\,\text{cm}$.

? Two groups measure the time of the pass of the same satellite. Group A writes $(20.1 \pm 0.1)\,\text{s}$, group B $(20.4 \pm 0.6)\,\text{s}$. Which measured more precisely?
- Group B, because it has a larger mean.
~ The size of the mean says nothing about precision. Precision is shown by the absolute error.
+ Group A, because it has a smaller absolute error.
- Both the same, because the means are almost equal.
~ The means are similar, but the measurements of group B are considerably more scattered.
> A smaller absolute error means that the measurements are gathered more tightly around the mean. A has $0.1\,\text{s}$, B as much as $0.6\,\text{s}$.

? Pupils measure the time of an ISS pass, but they start their stopwatches only when the teacher calls “now!”, which is always about a second late. They stop them themselves, at the right moment. They measure ten times and calculate the mean. What is true?
- The error cancels out in the mean, because they repeated the measurements ten times.
~ Only errors that are sometimes upwards and sometimes downwards cancel out. This delay is always in the same direction.
+ The mean will be too short, because this is a systematic error in the same direction.
- The mean will be too long, because they started the stopwatches too late.
~ If you start the stopwatch too late but stop it at the right time, you measure less time, not more.
> The late start shortens every measurement by about the same amount. The mean does not remove this systematic error; only a better way of measuring helps.

:::simboli
t | measured time | | s | we write the result as t = (t̄ ± Δt)
\bar{t} | mean of the time measurements | \bar{t} = \dfrac{t_1 + t_2 + \dots + t_n}{n} | s
t_1, t_2, t_n | individual time measurements | | s
\Delta t | absolute error of the time | | s | the largest deviation of a measurement from the mean
n | number of measurements | | –
d | diameter | | mm
\bar{d} | mean diameter | \bar{d} = \dfrac{d_1 + d_2 + d_3 + d_4}{n} | mm
d_1, d_2, d_3, d_4 | individual diameter measurements | | mm
l | length | | cm | we write the result as l = (l̄ ± Δl)
\bar{l} | mean length | \bar{l} = \dfrac{l_1 + l_2 + \dots + l_5}{n} | cm
l_1, l_2, l_5 | individual length measurements | | cm
\Delta l | absolute error of the length | | cm | the largest deviation of a measurement from the mean
:::
