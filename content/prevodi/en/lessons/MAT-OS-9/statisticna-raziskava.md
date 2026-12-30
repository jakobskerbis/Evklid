---
izvirnik: a13c9d03b715
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. A weather station in Ljubljana measured an average midday temperature of $20\,°\mathrm{C}$ over five April days. Four of these five days were warmer than $20\,°\mathrm{C}$. Is this even possible? Before you read on, try to find five such temperatures.

A solution exists: $22$, $23$, $24$, $25$ and $6\,°\mathrm{C}$. A single cold day, when a front came through, pulls the average down. If you hear only “an average of $20\,°\mathrm{C}$”, you imagine five similar days, but in reality four were warm and one was freezing.

So a single number is not always enough. Weather forecasters, biologists and doctors collect data, organise them, draw them and choose the **average** that honestly tells us what is “usual”. We call this process a **statistical investigation**.

## Razlaga

**1. The steps of an investigation.** Every statistical investigation goes through five steps:

1. **Question.** What do we want to know? For example: how much rain falls in our town in one week?
2. **Collecting data.** We get data by measuring (rain gauge), observing (counting birds at a bird table) or with a survey (asking classmates).
3. **Organising.** We arrange the data by size or in a **frequency table**. The **frequency** $f$ tells us how many times a value occurs. The **relative frequency** is a fraction of the whole: $f_r = \dfrac{f}{n}$, where $n$ is the number of all data values.
4. **Display.** We draw a diagram.
5. **Conclusion.** We calculate the averages and answer the question.

**2. Display.** Pupils recorded the weather for ten days. They organised it in a table:

| weather | frequency $f$ | relative frequency | angle in the pie chart |
|---|---|---|---|
| sunny | $5$ | $50\,\%$ | $180°$ |
| cloudy | $3$ | $30\,\%$ | $108°$ |
| rainy | $2$ | $20\,\%$ | $72°$ |

We can display such data in several ways. A **bar chart** compares frequencies: a higher bar means a more frequent value. A **pie chart** shows parts of a whole. A sector gets the same fraction of $360°$ as its share: half of the days were sunny, so they get half of the circle, $180°$. We use a **line graph** when a quantity changes with time, for example temperature from day to day.

**3. Discover for yourself: where is the “middle”?** Compare two weeks of midday temperatures in $°\mathrm{C}$:

- May: $18$, $20$, $21$, $19$, $22$
- the week from the puzzle: $22$, $23$, $24$, $25$, $6$

In both weeks the sum of the temperatures is $100$. When we divide it by $5$, we get $20$. This number is the **arithmetic mean**, or simply the **mean**:

$$\bar{x} = \frac{\text{sum of all values}}{\text{number of values}}$$

Now arrange both weeks by size and look at the middle value:

- May: $18$, $19$, **$20$**, $21$, $22$
- the week from the puzzle: $6$, $22$, **$23$**, $24$, $25$

In May the middle value is equal to the mean. In the second week, however, the mean ($20$) lies below four of the days, while the middle value ($23$) lies among them. We notice a pattern: **one outlier shifts the mean a lot, but hardly shifts the middle value at all.**

The middle value of data arranged by size is called the **median**. If the number of values is even, there are two in the middle. The median is then their arithmetic mean.

:::premisli
To the second week we add a sixth day with temperature $26\,°\mathrm{C}$. What is the new median? Make a prediction before you calculate.
---
The ordered data are $6$, $22$, $23$, $24$, $25$, $26$. In the middle are $23$ and $24$, so the median is $\dfrac{23 + 24}{2} = 23.5\,°\mathrm{C}$.
:::

**4. The most frequent value.** Look at the weather table. Can you calculate the mean weather? No: “sunny” and “rainy” are not numbers. But we can say what happened most often: sunny weather. The value with the highest frequency is called the **mode**. The mode is the only average that also works for data that are not numbers and cannot be arranged by size (weather, wind direction).

Data can also have several modes, if two values share the highest frequency.

In the simulation below (“Averages of data”) the data are dots on a number line. The triangle under the line is the mean, the vertical line is the median. Drag the dot at $9$ to $10$, then the dot at $8$ to $10$. Watch how the triangle moves to the right while the median stays at $5$.

:::premisli
For one week a station measured how many millimetres of rain fall per day. Five days were dry and two days were very rainy. Will the mean be greater or less than the median? Why?
---
Greater. The median is $0\,\mathrm{mm}$, because more than half of the days are dry. But the two rainy days raise the sum, so the mean is greater than $0$.
:::

**5. Which average should you choose?**

- Use the **mean** when the data are numbers without strong outliers.
- Use the **median** when some value is a strong outlier (one freezing day, one storm).
- Use the **mode** when the data are not numbers or when you want the most frequent value.

## Rešeni primeri

### Example 1: rain in one week

A rain gauge in the school garden measured the following amounts of rain (in mm) over seven days: $0$, $4$, $0$, $12$, $3$, $0$, $9$. Calculate the mean, median and mode.

**Podatki:** daily amounts of rain $0$, $4$, $0$, $12$, $3$, $0$, $9\,\mathrm{mm}$; $n = 7$ days
**Iščemo:** the mean $\bar{x}$, the median and the mode

:::formula
$\bar{x} = \dfrac{\text{sum of values}}{n}$; the median is the middle value of the ordered data; the mode is the most frequent value.
:::

**Rešitev:**

1. Sum: $0 + 4 + 0 + 12 + 3 + 0 + 9 = 28$. We include the dry days, since they are measurements too.
2. Mean: $\bar{x} = \dfrac{28}{7} = 4$, so $4\,\mathrm{mm}$.
3. We arrange by size: $0$, $0$, $0$, $3$, $4$, $9$, $12$. Because there are $7$ values, the middle one is the fourth: $3\,\mathrm{mm}$.
4. The value $0$ occurs three times and all the others once, so the mode is $0\,\mathrm{mm}$.
5. Answer: the mean is $4\,\mathrm{mm}$, the median $3\,\mathrm{mm}$, the mode $0\,\mathrm{mm}$ (most often it did not rain).

### Example 2: eggs in nests

Ornithologists examined $20$ blackbird nests in a forest and counted the eggs:

| number of eggs | number of nests $f$ |
|---|---|
| $2$ | $2$ |
| $3$ | $5$ |
| $4$ | $8$ |
| $5$ | $5$ |

Calculate the mean, median and mode. What angle belongs to the nests with four eggs in a pie chart?

**Podatki:** the frequency table above, $n = 20$ nests
**Iščemo:** the mean number of eggs $\bar{x}$, the median, the mode and the angle of the sector for $4$ eggs

:::formula
With a frequency table: $\bar{x} = \dfrac{\text{sum of (value} \cdot f)}{n}$; angle of the sector $= \dfrac{f}{n} \cdot 360°$
:::

**Rešitev:**

1. All the eggs together: $2 \cdot 2 + 3 \cdot 5 + 4 \cdot 8 + 5 \cdot 5 = 76$. We multiply each value by its frequency, because it is repeated that many times.
2. Mean: $\bar{x} = \dfrac{76}{20} = 3.8$ eggs.
3. Median: we imagine the nests arranged by the number of eggs. There are $20$ values, and in the middle are the $10\text{th}$ and $11\text{th}$ values. The first $2 + 5 = 7$ nests have at most $3$ eggs, and the nests from the $8\text{th}$ to the $15\text{th}$ ($7 + 8 = 15$) have $4$ eggs. Both middle values are $4$, so the median is $4$.
4. Mode: the highest frequency is $8$, for $4$ eggs. The mode is $4$ eggs (not $8$).
5. Fraction of nests with four eggs: $\dfrac{8}{20} = 0.4$, angle: $0.4 \cdot 360 = 144$, so $144°$.
6. Answer: the mean is $3.8$ eggs, the median and the mode are $4$ eggs, the sector measures $144°$.

### Example 3: the missing day

The mean morning temperature over the first six days was $14\,°\mathrm{C}$. When the seventh day was added, the mean rose to $15\,°\mathrm{C}$. What was the temperature on the seventh day?

**Podatki:** $\bar{x}_6 = 14\,°\mathrm{C}$ for $6$ days, $\bar{x}_7 = 15\,°\mathrm{C}$ for $7$ days
**Iščemo:** the temperature $t_7$ on the seventh day

:::formula
From $\bar{x} = \dfrac{\text{sum}}{n}$ it follows that $\text{sum} = \bar{x} \cdot n$.
:::

**Rešitev:**

1. Sum of the first six days: $14 \cdot 6 = 84$, so $84\,°\mathrm{C}$. We do not know the individual temperatures, but we can calculate the sum from the mean.
2. Sum of all seven days: $15 \cdot 7 = 105$, so $105\,°\mathrm{C}$.
3. The seventh day is the difference of the sums: $105 - 84 = 21$, so $21\,°\mathrm{C}$.
4. We check that it makes sense: the seventh day is warmer than the old mean, so the mean rose.
5. Answer: on the seventh day it was $21\,°\mathrm{C}$.

### Example 4: your turn

Morning temperatures in a winter week (in $°\mathrm{C}$), measured on six days: $-3$, $1$, $-1$, $2$, $-4$, $0$. Calculate the median and the mean (to one decimal place).

**Podatki:** $-3$, $1$, $-1$, $2$, $-4$, $0\,°\mathrm{C}$; $n = 6$
**Iščemo:** the median and the mean $\bar{x}$

:::formula
With an even number of values the median is the arithmetic mean of the two middle values; $\bar{x} = \dfrac{\text{sum}}{n}$.
:::

**Rešitev:**

1. We arrange by size: $-4$, $-3$, $-1$, $0$, $1$, $2$.
2. There are $6$ values, so the third and fourth values are in the middle: $-1$ and $0$.
3. The sum of all the values is $-3 + 1 - 1 + 2 - 4 + 0 = -5$.
4. Calculate the median and the mean yourself, then check:

:::premisli
What are the median and the mean?
---
Median: $\dfrac{-1 + 0}{2} = -0.5\,°\mathrm{C}$. Mean: $\dfrac{-5}{6} \approx -0.8\,°\mathrm{C}$.
:::

## Pogoste napake

- **Median without ordering.** For $7$, $2$, $9$, $4$, $5$ a pupil says: “The median is $9$, because it is in the middle of the list.” The order in which the data were written down is random. First arrange them: $2$, $4$, $5$, $7$, $9$. The median is $5$.
- **Taking the frequency as the mode.** In the nest example a pupil writes “the mode is $8$”. The number $8$ is a frequency; it only tells you how many times the value occurs. The mode is the value itself: $4$ eggs.
- **Mean from a table without the frequencies.** $\dfrac{2 + 3 + 4 + 5}{4} = 3.5$ is wrong, because it counts each number of eggs only once. Multiply each value by its frequency and divide by the number of all the nests.
- **Forgotten zeros.** With the rain, a pupil leaves out the dry days and divides by the number of rainy days. A dry day is a measurement of $0\,\mathrm{mm}$ and counts towards $n$.
- **The mean with an outlier.** “An average of $20\,°\mathrm{C}$” from the puzzle sounds like five similar days. When one value is a strong outlier, describe the data with the median or show a diagram.

## Povzetek

- Statistical investigation: question, collecting, organising (frequency table), display, conclusion.
- The frequency $f$ tells you how many times a value occurs; relative frequency $f_r = \dfrac{f}{n}$.
- Displays: bar chart (comparison), pie chart (parts of a whole, angle $= f_r \cdot 360°$), line graph (change with time).
- Mean $\bar{x} = \dfrac{\text{sum}}{n}$; with a table we multiply each value by its frequency.
- The median is the middle value of the ordered data; for even $n$ it is the midpoint of the two middle values.
- The mode is the most frequent value; it is the only one that also works for data that are not numbers and cannot be ordered.
- An outlier shifts the mean a lot, but hardly shifts the median at all.

## Drugače: Korak za korakom s številkami

Data: the number of hours of sunshine on five days: $7$, $2$, $9$, $4$, $5$.

1. **Count** the values: $n = 5$.
2. **Arrange** them: $2$, $4$, $5$, $7$, $9$.
3. **Median**: $n$ is odd, the middle one is the third value, $5$ hours.
4. **Add**: $2 + 4 + 5 + 7 + 9 = 27$.
5. **Mean**: $\dfrac{27}{5} = 5.4$ hours.
6. **Mode**: each value occurs once, so there is no mode (or: all are equally frequent).
7. **Check**: the mean must be between the smallest ($2$) and the largest ($9$) value. $5.4$ is between them.

If the sixth day were cloudy ($0$ hours), the sum would still be $27$, but you divide by $6$: the mean falls to $4.5$. The median becomes the midpoint of $4$ and $5$, that is $4.5$.

## Drugače: Kot zgodba

In the summer Tina helped her grandfather, who is an observer at a weather station. Every morning she wrote the temperature in a notebook. After a week a neighbour asked her: “What was the week like?”

Tina added up all the temperatures and divided by seven. “An average of $17$ degrees,” she said. Her grandfather smiled: “But do you know that on Wednesday morning it was only $3$ degrees, because it hailed during the night? On the other days it was around $19$.”

Tina arranged the temperatures from lowest to highest and looked at the middle one, the fourth in order. It was $19$. “The median tells you what a usual morning was like,” she realised. “But the mean was spoiled by a single freezing Wednesday.”

In the end she drew a line graph for her grandfather. On it the drop on Wednesday could be seen at first glance. The neighbour understood at once, without any calculating.

## Preveri se

? Which statement about the median is correct?
- The median is the value that occurs most often.
~ That is the mode. The median has to do with the order of the data, not with how frequent they are.
- The median is the sum of the values divided by the number of values.
~ That is the mean (arithmetic mean).
+ The median is the middle value when we arrange the data by size.
- The median is the middle value in the order in which we wrote the data down.
~ The order of writing down is random. Without arranging by size the “middle” means nothing.
> We get the median by arranging the data by size and taking the middle value (for an even number of values, the midpoint of the two middle ones).

? On five days the depth of new snow was measured (in cm): $12$, $15$, $0$, $9$, $14$. What is the mean?
- $12.5\,\mathrm{cm}$
~ You left out the day without snow and divided by $4$. $0\,\mathrm{cm}$ is a measurement too, so you divide by $5$.
- $12\,\mathrm{cm}$
~ This is the median (the middle ordered value), not the mean.
+ $10\,\mathrm{cm}$
- $50\,\mathrm{cm}$
~ This is the sum. You still have to divide it by the number of days.
> The sum is $12 + 15 + 0 + 9 + 14 = 50$, the mean $\dfrac{50}{5} = 10\,\mathrm{cm}$.

? For the hours of sunshine $7$, $2$, $9$, $4$, $5$ Luka wrote: “The median is $9$, because $9$ is in the middle.” Where is the mistake?
- There is no mistake, $9$ really is in the middle.
~ It is in the middle of the list, not by size. For the median the data are always ordered.
+ He did not arrange the data by size; the correct median is $5$.
- He should have calculated $\dfrac{27}{5} = 5.4$.
~ That is the mean. Luka was looking for the median, so he only has to order the data.
> The ordered data are $2$, $4$, $5$, $7$, $9$. The middle, third value is $5$.

? Stations A and B measured the maximum wind speed (in km/h) on five days. A: $10$, $12$, $11$, $13$, $54$. B: $20$, $21$, $19$, $20$, $20$. Both have a mean of $20\,\mathrm{km/h}$. Which is true?
- Both stations were equally windy, because they have the same mean.
~ The same mean does not mean the same data. At A one stormy day raises the mean.
+ A usual day at station A was calmer than at B; the median shows this ($12$ against $20\,\mathrm{km/h}$).
- Station A was windier, because the highest speed was measured there.
~ One outlying measurement does not tell you what the other days were like. Four days at A were calmer than all the days at B.
> The median of A is $12\,\mathrm{km/h}$, the median of B $20\,\mathrm{km/h}$. The mean of A is high only because of one stormy day.

? For $30$ days a weather station recorded the wind direction: north $4$ times, south $7$ times, east $3$ times, west $16$ times. Which average can it meaningfully give?
- The mean wind direction.
~ Directions are not numbers, so you cannot add and divide them.
- The median of the wind direction.
~ Compass directions cannot be arranged from smallest to largest, so the median has no meaning.
+ The mode: a west wind blew most often.
> For data that are not numbers and cannot be ordered, only the mode makes sense, the value with the highest frequency: west ($16$ times).

:::simboli
\bar{x} | arithmetic mean | \bar{x} = \frac{\text{sum of values}}{n}
n | number of all data values | | |
f | frequency (how many times a value occurs) | | | f/n is the relative frequency
:::
