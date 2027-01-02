---
izvirnik: f2a4a20fd8b7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In a screen-time app, a class collected how many minutes per day each of ten students plays games on their phone:

$$20,\ 30,\ 30,\ 40,\ 40,\ 40,\ 50,\ 60,\ 90,\ 400$$

The app displays the average $80$ minutes. Your classmate Miha immediately concludes: “So half the class plays for more than $80$ minutes a day.”

Count for yourself: only **two** out of ten play for more than $80$ minutes. Miha confused two different “centres” of the data. A single value ($400$ minutes, someone forgot to switch the game off) pulled the average up, but it did not move the majority.

Statistics tells you which number describes the data fairly, how spread out the data are, and when you can predict a proportion from the mean and the spread without counting everything. This is how phone manufacturers predict how many batteries will last less than they promise, and adjust the warranty accordingly.

## Razlaga

**1. Two centres.** The **arithmetic mean** $\bar x$ is the sum of all the data divided by their number $N$:

$$\bar x = \frac{x_1 + x_2 + \dots + x_N}{N}$$

For the games: $\bar x = 800 : 10 = 80$ minutes. Imagine that all the students put their minutes in one pile and divided them into equal shares.

The **median** $\mathrm{Me}$ is the middle item when we sort the data by size. For an even $N$ we take the average of the middle two. For the games, the 5th and 6th places hold $40$ and $40$, so $\mathrm{Me} = 40$ minutes. At least half of the data are less than or equal to the median and at least half are greater than or equal to it. Miha made a similar claim about the mean.

The difference between them is in what they look at. The arithmetic mean takes the *size* of every item into account, so one extreme value moves it a lot. The median looks only at the *order*: if we replace $400$ with $4000$, it stays $40$.

The third measure is the **mode** $\mathrm{Mo}$, the most frequent item. Here it is $40$.

:::premisli
We correct the last item ($400$) to $100$. Predict before you calculate: what are the arithmetic mean and the median now?
---
The mean falls from $80$ to $50$ minutes (the sum is $500$), the median stays $40$. The median has not changed, because $100$ is still the largest item and the order stays the same.
:::

**2. Same mean, different spread.** Over five days two phone models last $20$ hours on average. With the first, all the times are close to $20$; with the second it is $14$ hours one day and $26$ another. The mean does not tell them apart, so we need a measure of spread.

The simplest is the **range** $x_{\max} - x_{\min}$. But it looks at only two items. A better one is the **standard deviation** $\sigma$, which takes all the deviations $x_i - \bar x$ into account. We must not simply add the deviations, because the positive and negative ones always cancel out (their sum is $0$). So we square them, average them and finally take the square root to get back to the unit of the data:

$$\sigma^2 = \frac{(x_1 - \bar x)^2 + \dots + (x_N - \bar x)^2}{N}$$

$$\sigma = \sqrt{\sigma^2}$$

The quantity $\sigma^2$ is called the **variance**. A larger $\sigma$ means more spread-out data.

In the Matura (the formula is on the formula sheet) and in this lesson you divide by $N$: on the calculator choose the key $\sigma_n$ or $\sigma_x$, not $s_x$ or $\sigma_{n-1}$. The sample standard deviation $s$, where you divide by $N - 1$, is used in statistics when we estimate the population from a sample, but the Matura does not require it.

**3. Quartiles and the box plot.** The median divides the ordered data into two halves. The median of the lower half is the **first quartile** $Q_1$, the median of the upper half is the **third quartile** $Q_3$. For the games the lower half is $20, 30, 30, 40, 40$, so $Q_1 = 30$; the upper half is $40, 50, 60, 90, 400$, so $Q_3 = 60$. There are several methods for quartiles (textbooks, calculators, spreadsheets), and with a small number of data the results may differ slightly. So in the Matura write down how you found the quartiles, because marks are given for the method.

A **box plot** draws these data on a number line:

:::risba skica
opis: A box plot above a number line. The left whisker starts at the smallest value 20, the box extends from the first quartile 30 to the third quartile 60, the median 40 is a line in the box, the right whisker extends to the largest value 400. The number line is broken between 70 and 400.
območje: 0; -0,9 .. 9; 2,4
črta: 0,3; 0 -> 6,65; 0
črta: 6,6; -0,2 -> 6,8; 0,2
črta: 6,9; -0,2 -> 7,1; 0,2
črta: 6,85; 0 -> 8,8; 0 | puščica
črta: 0,5; -0,1 -> 0,5; 0,1
črta: 1,5; -0,1 -> 1,5; 0,1
črta: 2,5; -0,1 -> 2,5; 0,1
črta: 3,5; -0,1 -> 3,5; 0,1
črta: 4,5; -0,1 -> 4,5; 0,1
črta: 5,5; -0,1 -> 5,5; 0,1
črta: 6,5; -0,1 -> 6,5; 0,1
črta: 8,3; -0,1 -> 8,3; 0,1
napis: 1,5; -0,1 | 20 | pod
napis: 2,5; -0,1 | 30 | pod
napis: 3,5; -0,1 | 40 | pod
napis: 5,5; -0,1 | 60 | pod
napis: 8,3; -0,1 | 400 | pod
črta: 1,5; 0 -> 1,5; 0,85 | siva črtkano
črta: 2,5; 0 -> 2,5; 0,6 | siva črtkano
črta: 3,5; 0 -> 3,5; 0,6 | siva črtkano
črta: 5,5; 0 -> 5,5; 0,6 | siva črtkano
črta: 8,3; 0 -> 8,3; 0,85 | siva črtkano
pravokotnik: 2,5; 0,6 .. 5,5; 1,6
črta: 3,5; 0,6 -> 3,5; 1,6 | debelo
črta: 1,5; 1,1 -> 2,5; 1,1
črta: 5,5; 1,1 -> 6,65; 1,1
črta: 6,6; 0,9 -> 6,8; 1,3
črta: 6,9; 0,9 -> 7,1; 1,3
črta: 6,85; 1,1 -> 8,3; 1,1
črta: 1,5; 0,85 -> 1,5; 1,35
črta: 8,3; 0,85 -> 8,3; 1,35
napis: 1,5; 1,35 | min | nad
napis: 2,5; 1,6 | Q_1 | nad
napis: 3,5; 1,6 | Me | nad
napis: 5,5; 1,6 | Q_3 | nad
napis: 8,3; 1,35 | max | nad
podnapis: The number line is broken between 70 and 400.
:::

The box contains the middle half of the data. Its width $Q_3 - Q_1 = 30$ is the **interquartile range**. An item that is further from the box than $1.5$ times this width (here above $60 + 45 = 105$) is marked as an **outlier**. The player with $400$ minutes is an outlier.

**4. From the histogram to the curve.** With many data we group them into classes and draw a **histogram**. If we choose the height of each bar so that the **area** of the bar equals the proportion of data in the class, the total area of all the bars is $1$.

In the simulation below (Statistics: histogram and box plot) set the number of data to $300$ and the classes first to $5$, then to $20$. Notice that with more data and narrower classes the tops of the bars line up into a smooth bell shape, and the box plot below it is symmetrical about the median.

**5. The normal distribution.** The bell curve you see is the graph of the **density of the normal distribution**. Compare the two point by point:

- **Data:** a histogram has finitely many data, the normal curve describes a random variable $X$.
- **Proportion:** in a histogram it is the area of the bars, for the curve it is the area under the curve.
- **Centre:** for a histogram $\bar x$, for the curve the expected value $\mu$.
- **Spread:** for a histogram $\sigma$ of the data, for the curve the parameter $\sigma$.

A **random variable** $X$ is a quantity whose value depends on chance, e.g. the battery life of a randomly chosen phone. Its **expected value** $\mu$ is the mean around which the values of $X$ gather in the long run.

You already know how to calculate areas under a curve: that is the definite integral. The probability that $X$ lies between $a$ and $b$ is the area under the density $f$ from $a$ to $b$, and the area under the whole curve is $1$. The density is

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}\, e^{-\frac{(x - \mu)^2}{2\sigma^2}}$$

You can read the properties from the formula. The curve is symmetrical about $x = \mu$ and reaches its maximum there. With the derivative you would find the **points of inflection**, the two points at which the curve is steepest, at $x = \mu - \sigma$ and $x = \mu + \sigma$. A larger $\sigma$ means a wider curve, but also a lower one.

:::premisli
Why can a larger $\sigma$ not give a curve that is both wider and equally high?
---
Because the area under it would be greater than $1$. All the probability together is $1$, so when the curve becomes wider, it must also become lower.
:::

**6. The 68–95–99.7 rule and standardisation.** For every normal distribution approximately $68\,\%$ of the values are in the interval $[\mu - \sigma, \mu + \sigma]$, $95\,\%$ in $[\mu - 2\sigma, \mu + 2\sigma]$ and $99.7\,\%$ in $[\mu - 3\sigma, \mu + 3\sigma]$.

For other limits we convert the value $x$ into the **standardised value** $z$, which tells us how many standard deviations $x$ is from $\mu$:

$$z = \frac{x - \mu}{\sigma}$$

After standardisation every normal distribution has the same **standard curve** with $\mu = 0$ and $\sigma = 1$, so one table is enough. It contains $\Phi(z)$, the area under the standard curve from $0$ to $z$. Since half of the area is on each side of $\mu$, we have $P(X < x) = 0.5 + \Phi(z)$ and $P(X > x) = 0.5 - \Phi(z)$. For negative $z$ we have $\Phi(-z) = -\Phi(z)$. (Some tables give the area from $-\infty$ to $z$; then the value is already greater by $0.5$.)

## Rešeni primeri

### Example 1 (easier): phone notifications

Seven students counted how many notifications they received in one hour: $3, 8, 5, 12, 5, 7, 2$. Calculate the arithmetic mean, the median and the mode.

**Podatki:** $N = 7$, data $3, 8, 5, 12, 5, 7, 2$ (number of notifications)
**Iščemo:** $\bar x$, $\mathrm{Me}$, $\mathrm{Mo}$

:::formula
$\bar x = \dfrac{x_1 + \dots + x_N}{N}$; the median is the middle item of the ordered data; the mode is the most frequent item.
:::

**Rešitev:**

1. Sum: $3 + 8 + 5 + 12 + 5 + 7 + 2 = 42$.
2. Mean: $\bar x = 42 : 7 = 6$ notifications.
3. We sort the data, because the median looks at the order: $2, 3, 5, 5, 7, 8, 12$. In 4th place (the middle of seven) is $5$, so $\mathrm{Me} = 5$.
4. The only item that repeats is $5$, so $\mathrm{Mo} = 5$.
5. Answer: the mean is $6$ notifications, while the median and the mode are $5$. The mean is larger because $12$ raises it.

### Example 2: which battery is more reliable

Over five days model A lasted $18, 20, 22, 19, 21$ hours and model B $14, 26, 20, 16, 24$ hours. Compare the standard deviations.

**Podatki:** A: $18, 20, 22, 19, 21\,\mathrm{h}$; B: $14, 26, 20, 16, 24\,\mathrm{h}$; $N = 5$
**Iščemo:** $\sigma_A$ and $\sigma_B$

:::formula
$\sigma^2 = \dfrac{(x_1 - \bar x)^2 + \dots + (x_N - \bar x)^2}{N}$, $\sigma = \sqrt{\sigma^2}$
:::

**Rešitev:**

1. The means: $\bar x_A = 100 : 5 = 20\,\mathrm{h}$ and $\bar x_B = 100 : 5 = 20\,\mathrm{h}$. The mean does not tell them apart.
2. For A we write the deviations in a table:

| $x_i$ | $x_i - \bar x$ | $(x_i - \bar x)^2$ |
|---|---|---|
| $18$ | $-2$ | $4$ |
| $20$ | $0$ | $0$ |
| $22$ | $2$ | $4$ |
| $19$ | $-1$ | $1$ |
| $21$ | $1$ | $1$ |

3. The sum of the squares is $10$, so $\sigma_A^2 = 10 : 5 = 2$ and $\sigma_A = \sqrt{2} \approx 1.41\,\mathrm{h}$.
4. For B the deviations are $-6, 6, 0, -4, 4$, the squares $36, 36, 0, 16, 16$, the sum $104$. So $\sigma_B^2 = 104 : 5 = 20.8$ and $\sigma_B \approx 4.56\,\mathrm{h}$.
5. Answer: both batteries last $20\,\mathrm{h}$ on average, but model A has a standard deviation more than three times smaller, so it is more predictable.

### Example 3 (harder): how many batteries exceed $23$ hours

The battery life of a new phone is normally distributed with $\mu = 20\,\mathrm{h}$ and $\sigma = 2\,\mathrm{h}$. $5000$ phones were sold. Approximately how many of them last more than $23\,\mathrm{h}$? From the table: $\Phi(1.5) \approx 0.4332$.

**Podatki:** $\mu = 20\,\mathrm{h}$, $\sigma = 2\,\mathrm{h}$, $x = 23\,\mathrm{h}$, $5000$ phones, $\Phi(1.5) \approx 0.4332$
**Iščemo:** $P(X > 23)$ and the number of such phones

:::formula
$z = \dfrac{x - \mu}{\sigma}$, $P(X > x) = 0.5 - \Phi(z)$
:::

**Rešitev:**

1. We standardise: $z = \dfrac{23 - 20}{2} = 1.5$. The limit is $1.5$ standard deviations above the mean.
2. $\Phi(1.5)$ is the area from the mean to the limit. To the right of the mean there is $0.5$, so $P(X > 23) \approx 0.5 - 0.4332 = 0.0668$.
3. We convert the proportion into a number: $0.0668 \cdot 5000 = 334$.
4. Answer: approximately $334$ phones ($6.7\,\%$) last more than $23$ hours.

### Example 4: your turn

For the same phones ($\mu = 20\,\mathrm{h}$, $\sigma = 2\,\mathrm{h}$) calculate the probability that the battery lasts between $18$ and $24$ hours. From the table: $\Phi(1) \approx 0.3413$, $\Phi(2) \approx 0.4772$.

**Podatki:** $\mu = 20\,\mathrm{h}$, $\sigma = 2\,\mathrm{h}$, $a = 18\,\mathrm{h}$, $b = 24\,\mathrm{h}$, $\Phi(1) \approx 0.3413$, $\Phi(2) \approx 0.4772$
**Iščemo:** $P(18 < X < 24)$

:::formula
$z = \dfrac{x - \mu}{\sigma}$, $P(a < X < b) = \Phi(z_b) - \Phi(z_a)$, $\Phi(-z) = -\Phi(z)$
:::

**Rešitev:**

1. $z_a = \dfrac{18 - 20}{2} = -1$ and $z_b = \dfrac{24 - 20}{2} = 2$.
2. The limits are on different sides of the mean, so we will add the areas to the left and right of $\mu$.
3. Calculate $\Phi(2) - \Phi(-1)$ yourself, then check:

:::premisli
What is $P(18 < X < 24)$?
---
$\Phi(2) - \Phi(-1) \approx 0.4772 + 0.3413 = 0.8185$, that is approximately $82\,\%$ of the batteries.
:::

## Pogoste napake

- **“Half are above the mean.”** For the median at least half of the data are equal to it or greater, but for the mean this is not necessarily so (games: only $2$ out of $10$ are above $80$). With asymmetrical data or outliers the mean and the median can be very different (games: $80$ versus $40$). For a “typical” user, when there are outliers, give the median instead.
- **The median without sorting.** The middle item of an unordered list is random. First sort the data by size, and only then look for the middle.
- **Adding the deviations without squaring.** The sum of the deviations $x_i - \bar x$ is always $0$, so it does not measure spread. Square the deviations, average them, and finally take the square root. Without the root you get the variance, not the standard deviation.
- **$\Phi(z)$ as the final answer.** $\Phi(z)$ is the area from the mean to $z$, not from the edge. For $P(X < x)$ add $0.5$, for $P(X > x)$ subtract $\Phi(z)$ from $0.5$. Draw the curve and shade the required area before you calculate.
- **Dividing by the variance.** In $z = \dfrac{x - \mu}{\sigma}$ you divide by the standard deviation. If the variance $\sigma^2 = 4$ is given, then $\sigma = 2$.

## Povzetek

- The **arithmetic mean** $\bar x$ is the sum of the data divided by $N$.
- The **median** $\mathrm{Me}$ is the middle item of the ordered data.
- The **mode** $\mathrm{Mo}$ is the most frequent item.
- An outlier moves the mean a lot, the median hardly at all.

**Variance** $\sigma^2$ and **standard deviation** $\sigma$:

$$\sigma^2 = \frac{1}{N}\sum (x_i - \bar x)^2$$

$$\sigma = \sqrt{\sigma^2}$$

- **Box plot:** min, $Q_1$, $\mathrm{Me}$, $Q_3$, max.
- The **interquartile range** is $Q_3 - Q_1$.
- The **normal distribution** is bell-shaped, symmetrical about $\mu$.
- The area under the curve is probability; the whole area is $1$.

**The $68$–$95$–$99.7\,\%$ rule:**

| Interval | Proportion |
|:-:|:-:|
| $\mu \pm \sigma$ | $68\,\%$ |
| $\mu \pm 2\sigma$ | $95\,\%$ |
| $\mu \pm 3\sigma$ | $99.7\,\%$ |

**Standardisation:**

$$z = \frac{x - \mu}{\sigma}$$

$$P(X < x) = 0.5 + \Phi(z)$$

$$P(X > x) = 0.5 - \Phi(z)$$

## Ponovitev

**Formule**
- $\bar x = \frac{x_1 + x_2 + \dots + x_N}{N}$ (learn by heart)
- $\sigma = \sqrt{\frac{1}{N}\sum (x_i - \bar x)^2}$ (formula sheet)
- interquartile range $Q_3 - Q_1$ (learn by heart)
- $z = \frac{x - \mu}{\sigma}$ (learn by heart)
- $P(X < x) = 0.5 + \Phi(z)$, $P(X > x) = 0.5 - \Phi(z)$ (learn by heart)
- $68$–$95$–$99.7\,\%$ for $\mu \pm \sigma$, $\mu \pm 2\sigma$, $\mu \pm 3\sigma$ (learn by heart)

**Postopek**
1. Sort the data by size.
2. Calculate $\bar x$, $\mathrm{Me}$ and $\sigma$; if there are outliers, give the median.
3. For a normal distribution draw the curve and shade the required area.
4. Calculate $z$ and read $\Phi(z)$ from the table.
5. Depending on the picture, add $\Phi(z)$ to $0.5$ or subtract it from $0.5$.

**Pazi na**
- Look for the median only in ordered data.
- $\Phi(z)$ is the area from the mean to $z$, not from the edge.
- In $z$ divide by $\sigma$, not by the variance: $\sigma^2 = 4$ gives $\sigma = 2$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Ten students wrote down how many minutes their journey to school takes:

$$15,\ 30,\ 8,\ 20,\ 12,\ 50,\ 16,\ 25,\ 10,\ 18$$

Calculate the interquartile range and justify by calculation whether the item $50$ is an outlier.

**Rešitev:**

1. We sort the data by size: $8, 10, 12, 15, 16, 18, 20, 25, 30, 50$. The lower half is $8, 10, 12, 15, 16$, the upper half $18, 20, 25, 30, 50$.
2. The first quartile is the median of the lower half, $Q_1 = 12$; the third quartile is the median of the upper half, $Q_3 = 25$.
3. Interquartile range: $Q_3 - Q_1 = 25 - 12 = 13$ minutes.
4. Outliers at the top are items above $Q_3 + 1.5 \cdot 13 = 25 + 19.5 = 44.5$.
5. Answer: the interquartile range is $13$ minutes. Since $50 > 44.5$, the item $50$ is an outlier.

**Točkovanje:** 1 mark for the ordered data and the quartiles $Q_1 = 12$, $Q_3 = 25$; 1 mark for the interquartile range $13$ and the limit $44.5$; 1 mark for a justified conclusion that $50$ is an outlier.

### Question 2: shorter structured question, 7 marks, Paper 2 (with a calculator)

A fruit grower weighed six apples and obtained these masses in grams:

$$174,\ 186,\ 171,\ 189,\ 183,\ 177$$

a) Calculate the arithmetic mean and the standard deviation of the masses of these six apples. Round the standard deviation to two decimal places. (3 marks)

On the basis of a large sample the fruit grower assumes that the mass of an apple is normally distributed with expected value $\mu = 180\,\mathrm{g}$ and standard deviation $\sigma = 8\,\mathrm{g}$. From the table: $\Phi(0.5) \approx 0.1915$, $\Phi(1.25) \approx 0.3944$, $\Phi(1.75) \approx 0.4599$. Use this model in parts b) and c).

b) What proportion of the apples weigh less than $170\,\mathrm{g}$? Write the result as a percentage to two decimal places. (2 marks)

c) Apples with a mass between $176\,\mathrm{g}$ and $194\,\mathrm{g}$ go into first class. Approximately how many of $2000$ apples go into first class? Round to a whole number. (2 marks)

**Rešitev:**

1. a) $\bar x = \dfrac{174 + 186 + 171 + 189 + 183 + 177}{6} = \dfrac{1080}{6} = 180\,\mathrm{g}$.
2. a) The deviations from the mean are $-6, 6, -9, 9, 3, -3$, their squares $36, 36, 81, 81, 9, 9$, the sum of the squares is $252$.
3. a) The variance of the six masses is $252 : 6 = 42$ and their standard deviation is $\sqrt{42} = 6.4807\ldots \approx 6.48\,\mathrm{g}$.
4. b) We standardise: $z = \dfrac{170 - 180}{8} = -1.25$.
5. b) $P(X < 170) = 0.5 + \Phi(-1.25) \approx 0.5 - 0.3944 = 0.1056$, that is $10.56\,\%$.
6. c) Standardised limits: $z_1 = \dfrac{176 - 180}{8} = -0.5$ and $z_2 = \dfrac{194 - 180}{8} = 1.75$.
7. c) The limits are on different sides of the mean: $P(176 < X < 194) = \Phi(1.75) - \Phi(-0.5) \approx 0.4599 + 0.1915 = 0.6514$.
8. c) Expected number: $0.6514 \cdot 2000 = 1302.8 \approx 1303$.
9. Answer: the masses of the six apples have arithmetic mean $180\,\mathrm{g}$ and standard deviation approximately $6.48\,\mathrm{g}$; $10.56\,\%$ of the apples weigh less than $170\,\mathrm{g}$; approximately $1303$ apples go into first class.

**Točkovanje:** a) 1 mark for $\bar x = 180\,\mathrm{g}$, 1 mark for the sum of the squared deviations $252$ or the variance $42$, 1 mark for the standard deviation $6.48\,\mathrm{g}$ (the deviation $7.10\,\mathrm{g}$, divided by $N - 1$, does not earn the mark for the result; the mark for the sum of squares or the variance remains); b) 1 mark for $z = -1.25$ and 1 mark for $10.56\,\%$; c) 1 mark for the standardised limits and the probability $0.6514$ and 1 mark for approximately $1303$ apples.

### Oral question 1

:::premisli
Give an example of data for which the arithmetic mean and the median differ greatly, and explain which describes the typical value better.
---
An example is monthly salaries in a company where most employees earn similar amounts and the director earns much more. The arithmetic mean takes the size of every item into account, so a single very large item pulls it up. The median is the middle item of the ordered data, so the size of an extreme item does not change it as long as that item stays at the end of the list. For such data the typical value is better described by the median.
:::

### Oral question 2

:::premisli
Describe the properties of the graph of the density of the normal distribution with parameters $\mu$ and $\sigma$.
---
The graph is a bell curve that is symmetrical about the line $x = \mu$ and reaches its maximum there. It has points of inflection at $x = \mu - \sigma$ and $x = \mu + \sigma$. The curve lies above the $x$-axis everywhere and approaches it on both sides, but never reaches it. The area under the whole curve is $1$, and the area between $a$ and $b$ is the probability that the random variable takes a value between $a$ and $b$. A larger $\sigma$ gives a wider and lower curve.
:::

### Oral question 3

:::premisli
What does the standard deviation measure, how do we calculate it, and why do we square the deviations from the mean before averaging?
---
The standard deviation measures how spread out the data are around the arithmetic mean. First we calculate the variance $\sigma^2 = \frac{(x_1 - \bar x)^2 + \dots + (x_N - \bar x)^2}{N}$, and then $\sigma = \sqrt{\sigma^2}$. We must not simply add the deviations, because their sum is always $0$: $(x_1 - \bar x) + \dots + (x_N - \bar x) = N\bar x - N\bar x = 0$. The squares are all non-negative, so they do not cancel out, and the square root at the end brings back the unit of the data.
:::

## Drugače: Na sliki

Draw a bell curve and vertical lines under it at $\mu$, $\mu \pm \sigma$, $\mu \pm 2\sigma$. Divide the area into bands:

| Band | Proportion |
|---|---|
| below $\mu - 2\sigma$ | $2.3\,\%$ |
| $\mu - 2\sigma$ to $\mu - \sigma$ | $13.6\,\%$ |
| $\mu - \sigma$ to $\mu$ | $34.1\,\%$ |
| $\mu$ to $\mu + \sigma$ | $34.1\,\%$ |
| $\mu + \sigma$ to $\mu + 2\sigma$ | $13.6\,\%$ |
| above $\mu + 2\sigma$ | $2.3\,\%$ |

Between $\mu$ and $\mu + \sigma$ there is $34.1\,\%$, between $\mu + \sigma$ and $\mu + 2\sigma$ another $13.6\,\%$, and beyond that only $2.3\,\%$. Every problem with the normal distribution is a question of which band to shade. $\Phi(z)$ is always the band from the mean to $z$; from there you add or subtract half ($0.5$).

## Drugače: Iz vsakdanjega življenja

An online shop writes: “Average app rating $4.1$.” Below it are the ratings: many fives, a few ones. The average hides the fact that people are divided.

- The **median** answers: “What rating does a typical user give?”
- The **standard deviation** answers: “Do the users agree?” A small $\sigma$ means that everyone gave approximately the same rating.
- A **box plot** shows both in one picture.

With products that a factory makes in large quantities (battery life, phone mass, charging time), deviations are the result of many small influences. Then the distribution is almost normal, and from $\mu$ and $\sigma$ you can predict how many products will be outside the promised limit.

## Preveri se

? Which statement about the normal distribution is correct?
- The curve reaches its maximum at $x = \mu + \sigma$.
~ The points of inflection are at $\mu \pm \sigma$. The maximum is in the middle, at $x = \mu$.
+ The area under the whole curve is $1$.
- The curve crosses the $x$-axis at the points $\mu \pm 3\sigma$.
~ Outside $\mu \pm 3\sigma$ there is only $0.3\,\%$ of the area, but the curve never reaches the $x$-axis, because $e^{\ldots} > 0$.
> The area under the density is probability, and all the values together have probability $1$.

? (no calculator) The number of apps on the phones of five students: $9, 4, 13, 7, 7$. What is the median?
= 7 | 0
~ 13 | That is the middle item of the unordered list. Sort first: $4, 7, 7, 9, 13$.
~ 8 | That is the arithmetic mean ($40 : 5$), not the median.
> Sorted: $4, 7, 7, 9, 13$; in the middle, 3rd place is $7$.

? Maja calculated the proportion of batteries that last **less** than $23\,\mathrm{h}$ ($\mu = 20\,\mathrm{h}$, $\sigma = 2\,\mathrm{h}$): “$z = 1.5$, $\Phi(1.5) \approx 0.4332$, so $43.32\,\%$.” Maja made a mistake. What is the correct proportion? Enter it as a percentage to two decimal places.
= 93.32 % | 0.01
~ 0.93 | That is the proportion as a decimal number ($0.9332$). Enter it as a percentage: $93.32\,\%$.
~ 43.32 | That is Maja's answer. $\Phi(1.5)$ counts only the batteries between $20$ and $23\,\mathrm{h}$; she forgot to add the left half.
~ 6.68 | That is $0.5 - 0.4332$, the proportion of batteries that last **more** than $23\,\mathrm{h}$. Maja is looking for less.
> Maja's $z = \dfrac{23 - 20}{2} = 1.5$ is correct (the denominator is the standard deviation $\sigma = 2$, not the variance $\sigma^2 = 4$). But $\Phi(z)$ counts only from the mean to $z$. All the batteries below the mean ($50\,\%$) also last less than $23\,\mathrm{h}$: $0.5 + 0.4332 = 0.9332 = 93.32\,\%$.

? Both models have $\mu = 20\,\mathrm{h}$, model A has $\sigma = 1\,\mathrm{h}$, model B $\sigma = 3\,\mathrm{h}$. For which is the probability that the battery lasts more than $23\,\mathrm{h}$ greater?
- For A, because it is more reliable.
~ Reliable means that the values are close to $20$. That is why A rarely reaches $23$ ($z = 3$).
- It is the same, because $\mu$ is the same.
~ The mean is the same, the spread is not. The limit $23$ is $3\sigma$ from the mean for A, but only $1\sigma$ for B.
+ For B.
> For B $z = 1$, $P = 0.5 - 0.3413 \approx 16\,\%$; for A $z = 3$, $P \approx 0.13\,\%$.

? A mobile operator announces: “The average user uses $12\,\mathrm{GB}$ per month.” Most use about $3\,\mathrm{GB}$, while a few watch films and use several hundred. Which number describes the typical user better?
- The arithmetic mean, because it takes all the users into account.
~ That is exactly why a few heavy users pull it up, far from the majority.
+ The median.
- The range.
~ The range measures spread (largest minus smallest), not the typical value.
> The median looks only at the order, so outliers do not move it; at least half of the users use as much as the median or less.

:::simboli
\bar x | arithmetic mean | \bar x = \frac{x_1 + \dots + x_N}{N} | | average of the data
x_1, x_2, x_N, x_i | data | | |
N | number of data | | |
\mathrm{Me} | median | | | the middle item of the ordered data
\mathrm{Mo} | mode | | | the most frequent item
Q_1 | first quartile | | | median of the lower half of the data
Q_3 | third quartile | | | median of the upper half of the data
\sigma | standard deviation | | | $\sigma^2$ is the variance, the mean of the squared deviations
\mu | expected value | | | the centre of the normal distribution
x | value of the random variable | | |
e | Euler's number | | | $e \approx 2.718$
f | density of the normal distribution | | | the area under it is probability
z | standardised value | z = \frac{x - \mu}{\sigma} | – | number of standard deviations from $\mu$
\Phi | area under the standard curve from $0$ to $z$ | | – | value from the table
P | probability | | – |
X | random variable | | |
a, b | limits of the interval | | |
z_a, z_b | standardised limits | | – |
\sigma_A, \sigma_B | standard deviations of models A and B | | h |
\bar x_A, \bar x_B | mean battery lives | | h |
:::

<<RACUN
vrednost: 25-12 | 13
vrednost: 25+1.5*13 | 44.5
vrednost: (174+186+171+189+183+177)/6 | 180
vrednost: ((174-180)^2+(186-180)^2+(171-180)^2+(189-180)^2+(183-180)^2+(177-180)^2)/6 | 42
vrednost: sqrt(42) | 6.48
vrednost: sqrt(252/5) | 7.10
vrednost: (170-180)/8 | -1.25
vrednost: 0.5-0.3944 | 0.1056
vrednost: (176-180)/8 | -0.5
vrednost: (194-180)/8 | 1.75
vrednost: 0.4599+0.1915 | 0.6514
vrednost: 0.6514*2000 | 1302.8
>>
