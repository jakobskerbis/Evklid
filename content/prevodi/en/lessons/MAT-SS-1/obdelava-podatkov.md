---
izvirnik: bf0fecb1b01f
stanje: preverjeno
demo: statistika
avtor: AI
---

## Zakaj se tega učimo

In August two friends counted shooting stars from the Perseid shower for five nights, each in their own place. Every night they wrote down how many shooting stars they had seen in one hour.

- First place: $20, 22, 19, 21, 18$
- Second place: $2, 38, 35, 3, 22$

Over the five nights each of them counted $100$ shooting stars, so on average $20$ per hour. Next year you will have only one free night. Where would you go? Write down your decision and the reason for it.

At the first place every night is almost the same. At the second, some nights were cloudy and others clear, so there you do not know what awaits you. The mean does not tell you this. The **spread** of the data does. The same tools are used by weather forecasters, coaches and journalists who report on surveys. If you understand them, you will not be taken in by cleverly chosen numbers.

## Razlaga

**1. Basic concepts.** The **population** is all the units we are interested in (all the students of a school). A **sample** is the part of the population that we actually observe (one class). A **statistical unit** is one object of observation (one student, one measurement). A **variable**, or characteristic studied, is the property of a unit that we observe (marks in a test, eye colour). The **value of a variable** is the data item of one unit ($38$ marks, blue). We write the values as $x_1, x_2, \ldots, x_n$, where $n$ is the number of data items. The **frequency** $f$ tells us how many times a value occurs. The **relative frequency** is the proportion $\dfrac{f}{n}$, usually as a percentage.

*Preveri:* Out of $40$ nights $10$ were clear. What is the relative frequency of clear nights? ($\dfrac{10}{40} = 0.25$, so $25\,\%$.)

**2. Types of data.** There are three types of data.

- **Categorical** (qualitative) data are words or labels without a natural order: eye colour, place of residence, favourite planet.
- **Ordinal** data are descriptions with a natural order: a grade from unsatisfactory to excellent, the answer “never, rarely, often”. We can put them in order, but we do not measure the differences between them.
- **Numerical** (quantitative) data are measured or counted numbers with which it makes sense to calculate: height, time, number of brothers.

A number can also be categorical data: the number on a sports shirt is only a label. School grades from $1$ to $5$ are ordinal data; the average grade is a school convention.

**3. Averages.** These are numbers that represent the “middle” of the data.

- The **arithmetic mean** is the sum of the data divided by their number:
$$\bar{x} = \frac{x_1 + x_2 + \cdots + x_n}{n}$$
If the data are in a frequency table with values $x_i$ and frequencies $f_i$, we calculate the **weighted mean** $\bar{x} = \dfrac{\sum f_i x_i}{\sum f_i}$. The sign $\sum$ (sigma) means the sum of all such terms: $\sum f_i x_i = f_1 x_1 + f_2 x_2 + \cdots$, while $\sum f_i$ is the total number of data items $n$.
- The **median** $M$ is the middle value of the ordered data. We put the data in order of size. For odd $n$ the median is the middle data item, for even $n$ it is the arithmetic mean of the two middle ones.
- The **mode** is the data value with the highest frequency. Data can have two modes, or none if all the values occur equally often.

The arithmetic mean is sensitive to **outliers**, which are data items that differ greatly from the rest. The median is more resistant. If in a class nine students have pocket money of $10\,\text{€}$ and one has $200\,\text{€}$, the mean is $29\,\text{€}$ and the median $10\,\text{€}$.

:::premisli
Predict: how do the mean and the median change if that student's pocket money rises from $200\,\text{€}$ to $2\,000\,\text{€}$?
---
The mean jumps to $\dfrac{9 \cdot 10 + 2\,000}{10} = 209\,\text{€}$, while the median stays at $10\,\text{€}$. The median depends only on the middle data, so an extreme data item does not move it.
:::

**How do we summarise data?** The type of data decides.

| Data | Summary |
|---|---|
| categorical | mode |
| ordinal | median |
| numerical | arithmetic mean; with outliers the median |

We cannot put categorical data in order, so the mode remains. We put ordinal data in order but do not add them up: for the grades $1, 3, 3, 4, 5$ the median is $3$ (good).

**4. Measures of spread.** They show how the data stretch around the middle.

- The **range** is $R = x_{\max} - x_{\min}$. It is simple, but it depends only on the two extreme data items.
- **Quartiles.** We divide the ordered data into four approximately equal parts. The second quartile $Q_2$ is the median. The first quartile $Q_1$ is the median of the lower half and the third quartile $Q_3$ the median of the upper half. For odd $n$ you do not count the middle data item in either half. The **interquartile range** is $Q_3 - Q_1$ and covers the middle half of the data. There are several methods for quartiles (textbooks, calculators, spreadsheets), and with few data the results can differ slightly; in the Matura write down how you determined the quartiles.
- The **variance** is the mean of the squared deviations. The **deviation** of a data item is the difference $x_i - \bar{x}$, that is, how far the data item lies above or below the mean:
$$\sigma^2 = \frac{(x_1-\bar{x})^2 + \cdots + (x_n-\bar{x})^2}{n}$$
- The **standard deviation** is its square root: $\sigma = \sqrt{\sigma^2}$. It has the same unit as the data, so we can compare it directly with the mean. The smaller it is, the more closely the data are gathered around the mean.

In the Matura and in this lesson you divide by $n$: on your calculator choose $\sigma_n$ or $\sigma_x$, not $s_x$ or $\sigma_{n-1}$. The sample standard deviation $s$ (dividing by $n - 1$) is used for estimating a population from a sample; the Matura does not require it.

*Preveri:* What is the range of the shooting stars at the second place in the introduction? ($38 - 2 = 36$, and at the first only $22 - 18 = 4$.)

:::premisli
Why do we square the deviations in the variance? What would you get if you just added them up?
---
The sum of the deviations is always $0$, because the positive and negative ones cancel out. At the first place in the introduction the deviations from $20$ are $0, 2, -1, 1, -2$ and their sum is $0$. Squares are non-negative, so they do not cancel out, and large deviations count for more.
:::

**5. Outliers.** A data item is usually an outlier if it lies below $Q_1 - 1.5\,(Q_3 - Q_1)$ or above $Q_3 + 1.5\,(Q_3 - Q_1)$.

*Preveri:* For $Q_1 = 10$ and $Q_3 = 14$, is the data item $21$ an outlier? (Yes, the upper limit is $14 + 1.5 \cdot 4 = 20$.)

**6. Displaying data.**

- **Frequency table**: an ordered overview of values, frequencies and proportions.
- **Bar chart**: categories or individual values; the bars are separate.
- **Pie chart**: parts of a whole; the central angle of the sector is $\dfrac{f}{n}\cdot 360^\circ$.
- **Dot plot**: a small number of numerical data; each data item is a dot above the number line.
- **Histogram**: numbers grouped into classes of equal width; the bars touch.
- **Box plot** (box-and-whisker plot): five numbers: smallest data item, $Q_1$, $M$, $Q_3$, largest data item; outliers are drawn as dots.
- **Line graph**: change over time; we join consecutive points with line segments.
- **Curve graph**: like a line graph, but with a smooth curve, when the quantity changes continuously.
- **Scatter graph**: two numerical variables; each unit is a point $(x, y)$.

:::risba graf
opis: A dot plot of the data 6, 9, 7, 10, 8, 9, 5, 12 from Example 1. Above a number line from 4 to 13 there is one dot at each of the values 5, 6, 7, 8, 10 and 12, and two dots, one above the other, at the value 9.
x: 4 .. 13 | 1 | number of shooting stars
y: 0 .. 3 | 1 |
višina: 130
oznake: ne
mreža: ne
oznakax: 5 | 5
oznakax: 6 | 6
oznakax: 7 | 7
oznakax: 8 | 8
oznakax: 9 | 9
oznakax: 10 | 10
oznakax: 11 | 11
oznakax: 12 | 12
točka: 5; 1 | | | modra
točka: 6; 1 | | | modra
točka: 7; 1 | | | modra
točka: 8; 1 | | | modra
točka: 9; 1 | | | modra
točka: 9; 2 | | | modra
točka: 10; 1 | | | modra
točka: 12; 1 | | | modra
podnapis: Dot plot: each data item is one dot.
:::

:::risba graf
opis: A line graph of the number of shooting stars at the first place in the introduction. The horizontal axis shows the nights from 1 to 5, the vertical axis the number of shooting stars in one hour from 0 to 25. The points (1, 20), (2, 22), (3, 19), (4, 21) and (5, 18) are joined in order with line segments.
x: 0 .. 6 | 1 | night
y: 0 .. 25 | 5 | shooting stars
črta: 1; 20 -> 2; 22 -> 3; 19 -> 4; 21 -> 5; 18 | modra
točka: 1; 20 | 20 | nad | modra
točka: 2; 22 | 22 | nad | modra
točka: 3; 19 | 19 | pod | modra
točka: 4; 21 | 21 | nad | modra
točka: 5; 18 | 18 | pod | modra
podnapis: Line graph: we join the points with line segments.
:::

:::risba graf
opis: A curve graph of the air temperature during one day. The horizontal axis shows the hours from 0 to 24, the vertical axis the temperature from 0 to 25 degrees Celsius. The smooth curve has its lowest value of 9 degrees at 3 o'clock and its highest of 21 degrees at 15 o'clock.
x: 0 .. 24 | 3 | hour
y: 0 .. 25 | 5 | °C
f: 15 - 6*cos(pi*(x - 3)/12) | oranžna
točka: 3; 9 | 9 °C | pod | oranžna
točka: 15; 21 | 21 °C | nad | oranžna
podnapis: Curve graph: the temperature changes continuously.
:::

:::risba graf
opis: A scatter graph of eight nights. The horizontal axis shows the cloud cover from 0 to 100 %, the vertical axis the number of shooting stars in one hour from 0 to 25. The points (5, 24), (10, 22), (20, 19), (30, 18), (50, 12), (60, 10), (80, 5) and (90, 3) are not joined and go down from upper left to lower right: on cloudier nights there are fewer shooting stars.
x: 0 .. 100 | 20 | cloud cover (%)
y: 0 .. 25 | 5 | shooting stars
točka: 5; 24 | | | modra
točka: 10; 22 | | | modra
točka: 20; 19 | | | modra
točka: 30; 18 | | | modra
točka: 50; 12 | | | modra
točka: 60; 10 | | | modra
točka: 80; 5 | | | modra
točka: 90; 3 | | | modra
podnapis: Scatter graph: each night is one point (cloud cover, shooting stars).
:::

For grouped data we replace each data item with the **class midpoint**, that is, the middle of its class (for the class from $10$ to $20$ this is $15$). The result is only an approximation, since we do not know where in the class the individual data lie.

*Preveri:* What central angle do $25\,\%$ of the data get? ($0.25 \cdot 360^\circ = 90^\circ$.)

In the simulation below (“Data handling: averages and spread”), first predict what happens to the mean when you move the “spread” slider from $4$ to $12\,\text{cm}$. Then move it: the histogram and the box plot widen, $\sigma$ increases, but the mean stays almost the same.

## Rešeni primeri

### Example 1 (easier)

Eight members of an astronomy club counted shooting stars during the same hour: $6, 9, 7, 10, 8, 9, 5, 12$. Determine the arithmetic mean, the median, the mode and the range.

**Podatki:** $n = 8$, numbers of shooting stars: $6, 9, 7, 10, 8, 9, 5, 12$
**Iščemo:** $\bar{x}$, $M$, the mode and $R$

:::formula
$\bar{x} = \dfrac{x_1 + \cdots + x_n}{n}$, $\;M$ = middle of the ordered data, $\;R = x_{\max} - x_{\min}$
:::

**Rešitev:**

1. The sum: $6 + 9 + 7 + 10 + 8 + 9 + 5 + 12 = 66$. So $\bar{x} = \dfrac{66}{8} = 8.25$.
2. Ordered data: $5, 6, 7, 8, 9, 9, 10, 12$. Since $n = 8$ is even, the median is the mean of the fourth and fifth data items: $M = \dfrac{8 + 9}{2} = 8.5$.
3. The mode is $9$, because it occurs twice and all the other values only once.
4. The range: $R = 12 - 5 = 7$.
5. Answer: the arithmetic mean is $8.25$ shooting stars, the median $8.5$, the mode $9$ and the range $7$ shooting stars.

### Example 2 (medium)

Eleven students wrote down their travelling time to school in minutes: $12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45$. Determine the quartiles and the interquartile range and check whether any data item is an outlier. Compare the arithmetic mean with the median.

**Podatki:** $n = 11$, times in minutes: $12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45$
**Iščemo:** $Q_1$, $Q_2$, $Q_3$, the interquartile range, outliers, $\bar{x}$ and $M$

:::formula
$Q_1$ and $Q_3$ are the medians of the lower and upper halves; an outlier lies below $Q_1 - 1.5\,(Q_3 - Q_1)$ or above $Q_3 + 1.5\,(Q_3 - Q_1)$
:::

**Rešitev:**

1. Ordered data: $12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45$.
2. The median is the sixth data item: $Q_2 = M = 15\,\text{min}$.
3. The lower half (without the sixth data item): $12, 13, 14, 14, 15$, so $Q_1 = 14\,\text{min}$. The upper half: $16, 16, 17, 18, 45$, so $Q_3 = 17\,\text{min}$.
4. The interquartile range: $17 - 14 = 3\,\text{min}$.
5. The limits: lower $14 - 1.5 \cdot 3 = 9.5$, upper $17 + 1.5 \cdot 3 = 21.5$. The data item $45$ is above the upper limit, so it is an outlier. All the other data are within the limits.
6. The sum is $195$, so $\bar{x} = \dfrac{195}{11} \approx 17.7\,\text{min}$. Without the outlier the mean would be $\dfrac{150}{10} = 15\,\text{min}$, while the median would stay at $15\,\text{min}$.
7. Answer: $Q_1 = 14\,\text{min}$, $Q_2 = 15\,\text{min}$, $Q_3 = 17\,\text{min}$, the interquartile range is $3\,\text{min}$, the outlier is $45\,\text{min}$. The outlier pulls the mean upwards ($17.7\,\text{min}$), while the median ($15\,\text{min}$) describes a typical student better.

### Example 3 (harder)

In a class of $20$ pupils they counted brothers and sisters. The numbers of siblings $0, 1, 2, 3, 4$ have, in order, the frequencies $4, 8, 5, 2, 1$. Determine the arithmetic mean, the median, the mode, the variance and the standard deviation.

**Podatki:** $n = 20$; values $x$: $0, 1, 2, 3, 4$; frequencies $f$: $4, 8, 5, 2, 1$
**Iščemo:** $\bar{x}$, $M$, the mode, $\sigma^2$ and $\sigma$

:::formula
$\bar{x} = \dfrac{\sum f_i x_i}{n}$, $\;\sigma^2 = \dfrac{\sum f_i (x_i - \bar{x})^2}{n}$, $\;\sigma = \sqrt{\sigma^2}$
:::

**Rešitev:**

1. Check the number of data items: $4 + 8 + 5 + 2 + 1 = 20$.
2. The sum of the values: $\sum f_i x_i = 0 + 8 + 10 + 6 + 4 = 28$, so $\bar{x} = \dfrac{28}{20} = 1.4$.
3. We add up the frequencies in order: up to the value $0$ there are $4$ data items, up to the value $1$ there are $12$. For $n = 20$ the middle data items are the tenth and the eleventh. Both lie between the fifth and the twelfth data item, which are all equal to $1$, so $M = 1$. The mode is $1$ (highest frequency $8$).
4. The squares of the deviations from $\bar{x} = 1.4$, multiplied by the frequency (e.g. $(0 - 1.4)^2 = 1.96$): $4 \cdot 1.96 = 7.84$; $8 \cdot 0.16 = 1.28$; $5 \cdot 0.36 = 1.8$; $2 \cdot 2.56 = 5.12$; $1 \cdot 6.76 = 6.76$. Their sum is $22.8$.
5. The variance: $\sigma^2 = \dfrac{22.8}{20} = 1.14$. The standard deviation: $\sigma = \sqrt{1.14} \approx 1.07$.
6. Answer: $\bar{x} = 1.4$, $M = 1$, mode $1$, $\sigma^2 = 1.14$ and $\sigma \approx 1.07$. A pupil has on average $1.4$ brothers or sisters, and the usual deviation from this is about $1$.

### Example 4: now it's your turn

On four nights an astronomy club counted the shooting stars in one hour: $14$, $18$, $11$ and $20$. How many shooting stars must they count on the fifth night for the mean of all five nights to be $16$?

**Podatki:** $x_1 = 14$, $x_2 = 18$, $x_3 = 11$, $x_4 = 20$, $n = 5$, $\bar{x} = 16$
**Iščemo:** the number of shooting stars $x_5$ on the fifth night

:::formula
$\bar{x} = \dfrac{x_1 + \cdots + x_n}{n}$, so the sum of all the data is $n \cdot \bar{x}$
:::

**Rešitev:**

1. The sum of all five nights must be $5 \cdot 16 = 80$, because the sum is equal to the number of data items times the mean.
2. The sum of the first four nights: $14 + 18 + 11 + 20 = 63$.
3. Calculate $x_5$ yourself and check the mean.

:::premisli
What is $x_5$?
---
$x_5 = 80 - 63 = 17$ shooting stars. Check: $\dfrac{63 + 17}{5} = 16$.
:::

### Example 5: Concepts and types of data

A club asked $60$ of the $480$ students of a school which planet is their favourite, how often they observe the sky (never, rarely, often) and how many books about space they have read. Determine the population, the sample, the unit, the variables, their types and a suitable summary.

**Podatki:** $480$ students of the school, $60$ asked, three questions
**Iščemo:** the population, sample, unit, variables, types of data, summaries

:::formula
categorical data: mode; ordinal: median; numerical: arithmetic mean or median
:::

**Rešitev:**

1. The population is all $480$ students, the sample the $60$ students asked, and the unit one student asked.
2. Variables: favourite planet, frequency of observing, number of books. The values for one student are, for example, “Saturn”, “rarely”, $3$.
3. The planet is categorical data (we do not put planets in order): mode.
4. The frequency of observing is ordinal data (it has an order): median.
5. The number of books is numerical data: arithmetic mean, or with outliers the median.
6. Answer: population $480$ students, sample $60$, unit a student; summaries mode, median and arithmetic mean.

## Pogoste napake

- **The median of unordered data.** If you take the middle data item in the original order, you get the wrong number. First put the data in order, then find the middle.
- **The wrong denominator with a frequency table.** With a frequency table pupils often divide by the number of different values (in Example 3 by $5$), not by the number of data items ($20$). Correct: $\bar{x} = \dfrac{\sum f_i x_i}{\sum f_i}$.
- **A standard deviation without the square root.** The variance has the unit squared (e.g. $\text{min}^2$), so it makes no sense to compare it with the data. Always finish with $\sigma = \sqrt{\sigma^2}$.
- **The sum of the deviations instead of the sum of the squares.** $\sum (x_i - \bar{x}) = 0$ for every data set. You must first square the deviations and only then add them up.
- **The mean as the only number.** A mean without the spread can be misleading. Alongside it always look at the median and the standard deviation or the interquartile range.

## Povzetek

**Arithmetic mean** (without and with frequencies):

$$\bar{x} = \dfrac{\sum x_i}{n}$$

$$\bar{x} = \dfrac{\sum f_i x_i}{\sum f_i}$$

- The **median** is the middle of the ordered data.
- The **mode** is the most frequent data value.
- **Range:** $R = x_{\max} - x_{\min}$.
- **Interquartile range:** $Q_3 - Q_1$.

**Variance** and **standard deviation:**

$$\sigma^2 = \dfrac{\sum (x_i - \bar{x})^2}{n}$$

$$\sigma = \sqrt{\sigma^2}$$

- An **outlier** is below $Q_1 - 1.5\,(Q_3 - Q_1)$ or above $Q_3 + 1.5\,(Q_3 - Q_1)$.
- Outliers affect the mean; the median and the interquartile range are resistant.

| data | summary |
|:-:|:-:|
| categorical | mode |
| ordinal | median |
| numerical | arithmetic mean |

- **Displays:** bar chart, pie chart, dot plot, line graph, curve graph, scatter graph, histogram, box plot.
- The angle in a pie chart is $\dfrac{f}{n}\cdot 360^\circ$.

## Ponovitev

**Formule**
- $\bar{x} = \frac{\sum x_i}{n}$, with frequencies $\bar{x} = \frac{\sum f_i x_i}{\sum f_i}$ (learn by heart)
- $\sigma = \sqrt{\frac{\sum (x_i - \bar{x})^2}{n}}$ (formula sheet)
- $R = x_{\max} - x_{\min}$, interquartile range $Q_3 - Q_1$ (learn by heart)
- outlier: below $Q_1 - 1.5\,(Q_3 - Q_1)$ or above $Q_3 + 1.5\,(Q_3 - Q_1)$ (learn by heart)
- pie chart: angle $\frac{f}{n} \cdot 360^\circ$ (learn by heart)

**Postopek**
1. Put the data in order of size.
2. Calculate $\bar{x}$ and find the median and the mode.
3. Determine $Q_1$ and $Q_3$ and check whether any data item is an outlier.
4. Square the deviations from $\bar{x}$, add them up, divide by $n$ and take the square root.
5. Compare the mean and the spread; with outliers it is better to give the median.

**Pazi na**
- Look for the median only once the data are in order.
- With a frequency table divide by $\sum f_i$, not by the number of different values.
- Square the deviations before you add them up, and take the square root at the end: $\sigma = \sqrt{\sigma^2}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Seven students did $15$, $8$, $12$, $20$, $9$, $14$ and $11$ press-ups. Write down the five numbers with which we draw a box plot, and calculate the interquartile range.

**Rešitev:**

1. Ordered data: $8, 9, 11, 12, 14, 15, 20$. The smallest data item is $8$, the largest $20$.
2. For $n = 7$ the median is the fourth data item: $M = 12$.
3. The lower half without the median is $8, 9, 11$, so $Q_1 = 9$. The upper half is $14, 15, 20$, so $Q_3 = 15$.
4. The interquartile range: $Q_3 - Q_1 = 15 - 9 = 6$.
5. The limits for outliers are $9 - 1.5 \cdot 6 = 0$ and $15 + 1.5 \cdot 6 = 24$. There are no outliers, so the whiskers extend to $8$ and to $20$.
6. Answer: the five numbers are $8$, $9$, $12$, $15$ and $20$; the interquartile range is $6$ press-ups.

**Točkovanje:** 1 mark for the ordered data with the smallest and largest data item, 1 mark for $M = 12$, 1 mark for $Q_1 = 9$, $Q_3 = 15$ and the interquartile range $6$.

### Question 2: shorter structured question, 8 marks, Paper 2 (with calculator)

At two weather stations the wind speed in km/h was measured at noon on six days in a row:

- first station: $38, 41, 40, 44, 37, 40$,
- second station: $35, 46, 39, 43, 33, 44$.

a) For each station calculate the arithmetic mean and the median. (2 marks)
b) For each station calculate the standard deviation. Round the result to two decimal places. (3 marks)
c) At which station was the wind speed more uniform? Justify your answer. (1 mark)
d) On the seventh day $54\,\text{km/h}$ was measured at the first station. Calculate the new arithmetic mean and the median of all seven measurements at the first station, and explain why the mean changed more than the median. (2 marks)

**Rešitev:**

1. a) First station: the sum is $38 + 41 + 40 + 44 + 37 + 40 = 240$, so $\bar{x} = \dfrac{240}{6} = 40\,\text{km/h}$. The ordered data are $37, 38, 40, 40, 41, 44$ and the median is $M = \dfrac{40 + 40}{2} = 40\,\text{km/h}$.
2. a) Second station: the sum is $35 + 46 + 39 + 43 + 33 + 44 = 240$, so $\bar{x} = 40\,\text{km/h}$. The ordered data are $33, 35, 39, 43, 44, 46$ and the median is $M = \dfrac{39 + 43}{2} = 41\,\text{km/h}$.
3. b) First station: the deviations from $40$ are $-2, 1, 0, 4, -3, 0$ and the sum of the squares is $4 + 1 + 0 + 16 + 9 + 0 = 30$. The variance is $\sigma^2 = \dfrac{30}{6} = 5$ and the standard deviation $\sigma = \sqrt{5} = 2.2360\ldots \approx 2.24\,\text{km/h}$.
4. b) Second station: the deviations from $40$ are $-5, 6, -1, 3, -7, 4$ and the sum of the squares is $25 + 36 + 1 + 9 + 49 + 16 = 136$. The variance is $\sigma^2 = \dfrac{136}{6} = 22.666\ldots$ and the standard deviation $\sigma = 4.7609\ldots \approx 4.76\,\text{km/h}$.
5. c) The arithmetic means are equal, but the standard deviation of the first station ($2.24\,\text{km/h}$) is less than half the standard deviation of the second station ($4.76\,\text{km/h}$). At the first station the wind speed was more uniform.
6. d) The new sum is $240 + 54 = 294$, so $\bar{x} = \dfrac{294}{7} = 42\,\text{km/h}$. The ordered data are $37, 38, 40, 40, 41, 44, 54$ and the median is the fourth data item, $M = 40\,\text{km/h}$.
7. d) The data item $54$ is considerably larger than the others. It contributes to the arithmetic mean with its size and raises it by $2\,\text{km/h}$, while the median depends only on the middle data and stays the same.
8. Answer: at both stations $\bar{x} = 40\,\text{km/h}$, and the medians are $40\,\text{km/h}$ and $41\,\text{km/h}$; the standard deviations are approximately $2.24\,\text{km/h}$ and $4.76\,\text{km/h}$, so the wind was more uniform at the first station; after the seventh measurement we have $\bar{x} = 42\,\text{km/h}$ and $M = 40\,\text{km/h}$ at the first station.

**Točkovanje:** a) 1 mark for both arithmetic means, 1 mark for both medians; b) 1 mark for the sums of the squared deviations $30$ and $136$ (or for the variances $5$ and $22.67$), 1 mark for $\sigma \approx 2.24\,\text{km/h}$ at the first station and 1 mark for $\sigma \approx 4.76\,\text{km/h}$ at the second station (the deviations $2.45$ and $5.22$, obtained by dividing by $n - 1$, do not receive marks for the result; the mark for the sums of squares remains); c) 1 mark for the answer “the first station”, justified by the smaller standard deviation; d) 1 mark for $\bar{x} = 42\,\text{km/h}$ and $M = 40\,\text{km/h}$, 1 mark for the explanation.

### Oral question 1

:::premisli
What are a statistical unit, a variable and a frequency? Explain them using an example.
---
A statistical unit is one object of observation, for example one student in a class. A variable is a property that we observe in the units, for example the number of marks in a test. The frequency of a value tells us how many times this value occurs in the data. The relative frequency is the proportion $\dfrac{f}{n}$, where $n$ is the total number of data items.
:::

### Oral question 2

:::premisli
Describe how we calculate the standard deviation of data and explain what it tells us.
---
First we calculate the arithmetic mean $\bar{x}$ and, for each data item, its deviation $x_i - \bar{x}$. We square the deviations because in the sum the positive and negative deviations would cancel out. The mean of the squared deviations is the variance $\sigma^2$, and the standard deviation is its square root $\sigma = \sqrt{\sigma^2}$. The standard deviation has the same unit as the data and tells us how widely the data are spread around the arithmetic mean.
:::

### Oral question 3

:::premisli
Explain why the median is less sensitive to outliers than the arithmetic mean, and give an example.
---
The median is the middle item of the ordered data, so it depends only on the data in the middle. The arithmetic mean takes into account the size of every data item, so a single very large or very small data item moves it a lot. For the data $1, 2, 3, 4, 100$ the median is $3$, while the arithmetic mean is $22$. So when there are outliers among the data, the median describes the middle of the data better.
:::

## Drugače: Na sliki

Imagine the ordered data from Example 2 on a number line. A box plot summarises them with five numbers:

- the left whisker begins: $12$, the smallest data item;
- the left side of the box: $14$, $Q_1$;
- the line in the box: $15$, the median;
- the right side of the box: $17$, $Q_3$;
- the right whisker ends: $18$, the largest data item within the limits;
- a single dot: $45$, the outlier.

The width of the box is the interquartile range: the middle half of the data lies in it. If the median line is closer to the left edge of the box, the data are more tightly packed on the left and more stretched out on the right.

## Drugače: Iz vsakdanjega življenja

Two marksmen are shooting at a target. The first one's five shots bring $48, 50, 50, 50, 52$ points, the second one's five shots $30, 40, 50, 60, 70$. Both have a mean of $50$ points. Even so, the coach will call the first reliable and the second unpredictable. The standard deviation says this with a number: the first marksman has $\sigma \approx 1.3$ points, the second $\sigma \approx 14.1$ points.

It is similar with wages. If in a company nine workers earn $1\,000\,\text{€}$ each and the director $11\,000\,\text{€}$, the mean wage is $2\,000\,\text{€}$, which does not match any of the workers. The median, $1\,000\,\text{€}$, tells us what is typical, so reports on wages often quote it.

## Drugače: Korak za korakom s številkami

Let us calculate the standard deviation for the data $3, 5, 6, 8, 8$.

1. Arithmetic mean: $\bar{x} = \dfrac{3 + 5 + 6 + 8 + 8}{5} = \dfrac{30}{5} = 6$.
2. For each data item calculate the deviation and its square:

| $x_i$ | $x_i - \bar{x}$ | $(x_i - \bar{x})^2$ |
|---|---|---|
| $3$ | $-3$ | $9$ |
| $5$ | $-1$ | $1$ |
| $6$ | $0$ | $0$ |
| $8$ | $2$ | $4$ |
| $8$ | $2$ | $4$ |

3. Check: the sum of the deviations is $-3 - 1 + 0 + 2 + 2 = 0$, as it must be. The sum of the squares is $18$.
4. The variance: $\sigma^2 = \dfrac{18}{5} = 3.6$.
5. The standard deviation: $\sigma = \sqrt{3.6} \approx 1.90$.
6. Does it make sense? Most of the data lie in the range $6 \pm 2$, that is, from $4$ to $8$, which agrees with $\sigma \approx 1.9$.

## Drugače: Bolj natančno

**Why the sum of the deviations never gives any information.** Since $\bar{x} = \dfrac{\sum x_i}{n}$, we have $\sum (x_i - \bar{x}) = \sum x_i - n\bar{x} = 0$. The arithmetic mean is precisely the number $c$ for which the sum $\sum (x_i - c)^2$ is smallest.

**Another form of the variance.** If we square the deviations as binomials and add up the terms, we get
$$\sigma^2 = \frac{\sum x_i^2}{n} - \bar{x}^2,$$
that is, “the mean of the squares minus the square of the mean”. Check for the data $2, 4, 4, 4, 5, 5, 7, 9$: the mean is $5$, the mean of the squares $\dfrac{232}{8} = 29$, so $\sigma^2 = 29 - 25 = 4$ and $\sigma = 2$.

**A linear change of the data.** If we multiply every data item by $a$ and add $b$, the mean changes to $a\bar{x} + b$ and the standard deviation to $|a|\,\sigma$. So shifting the data does not change the spread, while stretching the data stretches it.

## Preveri se

? At an astronomy camp $15\,\%$ of the students chose the Moon for the evening viewing, the others planets or stars. Which display shows the proportions of the choices, and what angle does the Moon get?
- A pie chart, angle $15^\circ$.
~ You copied the percentages as degrees. A full circle has $360^\circ$, so the angle is $0.15 \cdot 360^\circ$.
- A histogram with a bar of height $15$.
~ A histogram is for numerical data in classes. The Moon, planets and stars are categories.
- A box plot.
~ A box plot needs numbers that we can put in order. The choices are not numbers.
+ A pie chart, angle $54^\circ$.
> Parts of a whole are shown by a pie chart. The central angle is $0.15 \cdot 360^\circ = 54^\circ$.

? Why do reports on wages often quote the median instead of the mean?
- Because the median is always greater than the mean.
~ The median can be greater or smaller. With wages it is often smaller, because high wages raise the mean.
- Because the median takes all the data into account and the mean does not.
~ Exactly the opposite: every data item contributes to the mean with its size, while the median depends only on the middle data.
+ Because a few very high wages pull the mean upwards but hardly move the median.
> With nine wages of $1\,000\,\text{€}$ and one of $11\,000\,\text{€}$ the mean is $2\,000\,\text{€}$ and the median $1\,000\,\text{€}$, which describes a typical worker better.

? They measured five times how long the space station ISS was visible in the sky: $5.8$; $6.0$; $6.1$; $5.9$ and $6.2$ minutes. Calculate the standard deviation to two decimal places.
= 0.14 min | 0.01
~ 0.02 | This is the variance $\sigma^2$ (and its unit is $\text{min}^2$). You forgot to take the square root.
~ 1.4 | No data item is further than $0.2\,\text{min}$ from the mean $6.0$, so the typical deviation cannot be greater.
~ 0.16 | You divided by $n - 1 = 4$ (the $s_x$ key). In the Matura you divide by $n = 5$ (the $\sigma_x$ key).
> The deviations from $6.0$ are between $-0.2$ and $0.2$, so $\sigma$ is smaller than $0.2\,\text{min}$. Exactly: $\sigma^2 = \dfrac{0.1}{5} = 0.02$ and $\sigma \approx 0.14\,\text{min}$.

? (no calculator) Seven students wrote down how many minutes they spent solving a problem: $8, 3, 11, 5, 15, 6, 9$. What is the median?
= 8 min | 0
~ 8.14 | This is the arithmetic mean.
~ 5 | This is the middle data item in the original order. The median is the middle data item only once we have put the data in order.
~ 9 | This is the middle between the smallest and the largest data item, $\dfrac{3 + 15}{2}$.
> Ordered data: $3, 5, 6, 8, 9, 11, 15$. For $n = 7$ the median is the fourth data item, $M = 8\,\text{min}$.

? In a test we add $5$ marks to every student's score. What happens to the arithmetic mean and to the standard deviation?
- Both increase by $5$.
~ $\sigma$ measures deviations from the mean. The data and the mean shift together, so the deviations do not change.
- The mean stays the same, the standard deviation increases.
~ The sum of the data increases by $5n$, so the mean increases by $5$.
+ The mean increases by $5$, the standard deviation stays the same.
> All the data and the mean shift by $5$, the deviations $x_i - \bar{x}$ stay the same, so $\sigma$ does not change.

? For which variable is the median a suitable summary while the arithmetic mean makes no sense?
- The colour of a car.
~ Categorical data: we do not put it in order, so only the mode is suitable.
- The mass of a rucksack in kilograms.
~ Numerical data: the arithmetic mean makes sense.
+ Satisfaction with the school snack: dissatisfied, partly satisfied, satisfied.
> Ordinal data: we put the answers in order but do not add them up, so we take the median.

? A club asked $30$ visitors to a telescope evening how many hours a week they observe the sky, and drew a conclusion about all the students of the school. What is true?
- The sample is all the students of the school.
~ That is the population. The sample is the part that we actually ask.
- The conclusion is valid, because $30$ data items are enough.
~ It is not about the number: it is mainly sky enthusiasts who come to a telescope evening.
+ The sample is the $30$ visitors, but the conclusion is not valid, because the sample is not like the population.
> Visitors to a telescope evening observe the sky more often than the average student, so the mean would be too high.

<<RACUN
vrednost: 15-9 | 6
vrednost: 9-1.5*6 | 0
vrednost: 15+1.5*6 | 24
vrednost: (38+41+40+44+37+40)/6 | 40
vrednost: (35+46+39+43+33+44)/6 | 40
vrednost: (39+43)/2 | 41
vrednost: (-2)^2+1^2+0^2+4^2+(-3)^2+0^2 | 30
vrednost: (-5)^2+6^2+(-1)^2+3^2+(-7)^2+4^2 | 136
vrednost: sqrt(30/6) | 2.24
vrednost: 136/6 | 22.67
vrednost: sqrt(136/6) | 4.76
vrednost: sqrt(30/5) | 2.45
vrednost: sqrt(136/5) | 5.22
vrednost: (240+54)/7 | 42
vrednost: (1+2+3+4+100)/5 | 22
vrednost: (5.8+6.0+6.1+5.9+6.2)/5 | 6
vrednost: sqrt(((-0.2)^2+0^2+0.1^2+(-0.1)^2+0.2^2)/5) | 0.14
vrednost: sqrt(((-0.2)^2+0^2+0.1^2+(-0.1)^2+0.2^2)/4) | 0.16
vrednost: (8+3+11+5+15+6+9)/7 | 8.14
>>

:::simboli
\bar{x} | arithmetic mean (average) | \bar{x} = \frac{x_1 + x_2 + \cdots + x_n}{n}
x_1, x_2, x_n | data values (in Example 4 the numbers of shooting stars) | | |
x_5 | number of shooting stars on the fifth night | x_5 = n \cdot \bar{x} - (x_1 + \cdots + x_4) | |
x_i | i-th data value | | |
n | number of data items | | |
\sigma | standard deviation | \sigma = \sqrt{\sigma^2} | | $\sigma^2$ is the variance
M | median | | | middle value of the ordered data
R | range | R = x_{\max} - x_{\min} | |
x_{\max} | largest data item | | |
x_{\min} | smallest data item | | |
Q_1 | first quartile | | | median of the lower half of the data
Q_3 | third quartile | | | $Q_3 - Q_1$ is the interquartile range
f_i | frequency of the value $x_i$ | | |
:::
