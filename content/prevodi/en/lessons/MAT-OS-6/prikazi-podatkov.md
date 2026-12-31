---
izvirnik: 1a35783a0b24
stanje: preverjeno
demo: diagram
avtor: AI
---

## Zakaj se tega učimo

First, a puzzle. Every morning for twenty days in a row, a weather forecaster wrote down what the weather was like. S means sunny, C cloudy, R rainy:

S, R, S, C, S, S, R, C, S, R, C, S, S, C, R, S, C, R, S, C

Which kind of weather was the most common, and on how many days? Try to answer in ten seconds before you read on.

You probably started counting with your finger and lost track. The data are correct, but they are in a heap. Once we organise them, the answer is visible at once. This is exactly what weather forecasters do, and biologists who count birds, and anyone who wants to learn something from numbers quickly.

## Razlaga

**1. From a heap to a tally.** A **piece of data** is a recorded piece of information, for example the weather on one day. We get data by counting, measuring or doing a survey. When we count them, we draw one tally mark for each piece of data. We draw the fifth mark at a slant across the first four, which makes a **five-bar gate**. We count the gates in fives, so we do not make mistakes. The list from the puzzle is counted this way below.

:::risba skica
opis: A tally chart. Sunny: one five-bar gate (four vertical marks crossed by a slanting one) and four more marks, 9 altogether. Cloudy: one five-bar gate and one mark, 6 altogether. Rainy: one five-bar gate, 5 altogether.
območje: 0; 0,4 .. 7; 3,6
enota: 40
napis: 0,2; 3 | sunny | desno
črta: 2,2; 2,7 -> 2,2; 3,3 | modra
črta: 2,45; 2,7 -> 2,45; 3,3 | modra
črta: 2,7; 2,7 -> 2,7; 3,3 | modra
črta: 2,95; 2,7 -> 2,95; 3,3 | modra
črta: 2,1; 2,75 -> 3,05; 3,25 | modra debelo
črta: 3,5; 2,7 -> 3,5; 3,3 | modra
črta: 3,75; 2,7 -> 3,75; 3,3 | modra
črta: 4; 2,7 -> 4; 3,3 | modra
črta: 4,25; 2,7 -> 4,25; 3,3 | modra
napis: 6,2; 3 | 9 | desno
napis: 0,2; 2 | cloudy | desno
črta: 2,2; 1,7 -> 2,2; 2,3 | modra
črta: 2,45; 1,7 -> 2,45; 2,3 | modra
črta: 2,7; 1,7 -> 2,7; 2,3 | modra
črta: 2,95; 1,7 -> 2,95; 2,3 | modra
črta: 2,1; 1,75 -> 3,05; 2,25 | modra debelo
črta: 3,5; 1,7 -> 3,5; 2,3 | modra
napis: 6,2; 2 | 6 | desno
napis: 0,2; 1 | rainy | desno
črta: 2,2; 0,7 -> 2,2; 1,3 | modra
črta: 2,45; 0,7 -> 2,45; 1,3 | modra
črta: 2,7; 0,7 -> 2,7; 1,3 | modra
črta: 2,95; 0,7 -> 2,95; 1,3 | modra
črta: 2,1; 0,75 -> 3,05; 1,25 | modra debelo
napis: 6,2; 1 | 5 | desno
:::

Solution to the puzzle: sunny days were the most common, $9$ of them.

**2. Frequency table.** You already know the Carroll diagram: a table in which you write each element in the correct cell. A **frequency table** is also a table, but with one difference. We do not write the individual elements in it, but **how many** of them there are. The first column contains the **categories** (what we are counting), the second the **numbers** (how many times the category occurs).

| Weather | Number of days |
|---|---|
| sunny | $9$ |
| cloudy | $6$ |
| rainy | $5$ |
| **Total** | $20$ |

The “Total” row is a check: $9 + 6 + 5 = 20$, which is how many days the forecaster observed.

:::premisli
A classmate counted the same list and got $19$ in the “Total” row. What does this sum tell him, even though you cannot see his tally marks?
---
That he missed one day. Each day has exactly one kind of weather, so the sum must equal the number of days, $20$. He has to count again.
:::

**3. Bar chart.** The table gives the exact numbers, but you have to compare them yourself. A **bar chart** shows the same numbers as a picture: each category gets a **bar** whose height equals the number. What you read in the table, you now see.

:::risba stolpci
opis: A bar chart “Weather over 20 days”. The vertical axis shows the number of days from 0 to 9. Bars: sunny 9, cloudy 6, rainy 5.
podnapis: Weather over 20 days
os: number of days
korak: 1
stolpec: sunny | 9
stolpec: cloudy | 6
stolpec: rainy | 5
:::

A good bar chart has a title, categories on the **horizontal axis**, numbers on the **vertical axis**, an axis label (“number of days”), bars of equal width and a vertical axis that starts at $0$. Only if the axis starts at $0$ does a bar that is twice as high really mean a number twice as large.

**4. Scale.** On squared paper, one square does not always mean one day. For larger numbers we choose a **scale**, for example $1$ square means $2$ days. We get the height of a bar in squares by dividing, and the value from the height by multiplying:

$$\text{height} = \text{value} : \text{scale}$$

$$\text{value} = \text{height} \cdot \text{scale}$$

**5. Vertical line chart.** Let us compare it with a bar chart. What is the same: each category has its place on the horizontal axis, and the height tells you the number. What is different: instead of a thick bar we draw a thin vertical **line** with a dot at its top. You read it in the same way as a bar chart. Because the lines are thin, many categories fit on the axis, for example all the days of the week.

:::risba graf
opis: A vertical line chart “Temperature at noon”. The horizontal axis shows the days from Monday to Friday, the vertical axis degrees Celsius from 0 to 20. The heights of the lines are: Monday 12, Tuesday 15, Wednesday 15, Thursday 18, Friday 14. The tops are joined by a dashed line.
x: 0 .. 6 | 1 | day
y: 0 .. 20 | 2 | °C
oznake: ne
oznakax: 1 | Mon
oznakax: 2 | Tue
oznakax: 3 | Wed
oznakax: 4 | Thu
oznakax: 5 | Fri
oznakay: 0 | 0
oznakay: 4 | 4
oznakay: 8 | 8
oznakay: 12 | 12
oznakay: 16 | 16
oznakay: 20 | 20
črta: 1; 0 -> 1; 12 | modra debelo
črta: 2; 0 -> 2; 15 | modra debelo
črta: 3; 0 -> 3; 15 | modra debelo
črta: 4; 0 -> 4; 18 | modra debelo
črta: 5; 0 -> 5; 14 | modra debelo
črta: 1; 12 -> 2; 15 -> 3; 15 -> 4; 18 -> 5; 14 | siva črtkano
točka: 1; 12 | 12 | nad | modra
točka: 2; 15 | 15 | nad | modra
točka: 3; 15 | 15 | nad | modra
točka: 4; 18 | 18 | nad | modra
točka: 5; 14 | 14 | nad | modra
:::

When the categories follow one another **in time**, we can join the tops in order (dashed in the picture). The joining line shows how things develop: where it rises, the values **increase**, where it falls, they **decrease**, and where it is horizontal, they are **equal**. Between Tuesday and Wednesday it is horizontal, because it was $15\,^\circ\text{C}$ on both days.

:::premisli
Someone would like to add a line joining the tops to a chart of the bird species at a feeder (tits, sparrows, blackbirds). Does this line make sense? Why?
---
No. There is no “in-between” species between tits and sparrows, and the order of the species is chosen arbitrarily. If you change it, the line changes but the data do not. We join the tops only when the categories follow one another in time.
:::

**6. Reading a chart.** When you read a chart, always go in the same order:

1. Read the **title**: what is the chart about?
2. Read the axis labels and the **unit**.
3. Find the **scale**: how much does one square or one mark mean?
4. From the top of the bar or from the dot, go horizontally to the vertical axis and read the value.
5. Answer with a sentence and a unit. “How many more” means subtraction, “altogether” means addition.

In the simulation below (**Data displays**), increase one of the numbers that is not the largest by $1$. Notice that only the bar of that category grows, by exactly one mark on the axis, while the other bars stay the same.

## Rešeni primeri

### Example 1: birds at a feeder

Pupils watched a feeder for ten minutes and counted the birds. Table: tits $12$, sparrows $9$, chaffinches $6$, blackbirds $3$. How many birds did they see altogether? How many more tits than blackbirds were there, and how many times as many?

**Podatki:** tits $12$, sparrows $9$, chaffinches $6$, blackbirds $3$ (number of birds in $10$ minutes)
**Iščemo:** the total number of birds, the difference and the quotient between tits and blackbirds

:::formula
Altogether: the sum of all the numbers. How many more: $\text{larger} - \text{smaller}$. How many times as many: $\text{larger} : \text{smaller}$.
:::

**Rešitev:**

1. For the total we add all the rows: $12 + 9 + 6 + 3 = 30$ birds.
2. The difference tells us “how many more”: $12 - 3 = 9$.
3. The quotient tells us “how many times”: $12 : 3 = 4$.
4. Answer: they saw $30$ birds; there were $9$ more tits than blackbirds, which is $4$ times as many.

### Example 2: rainy days on squared paper

A weather station counted the rainy days: March $8$, April $12$, May $14$, June $10$. We want to draw a bar chart in which $1$ square means $2$ days. How high are the bars? How many rainy days were there in the four months?

**Podatki:** March $8$, April $12$, May $14$, June $10$ (rainy days); scale: $1$ square $= 2$ days
**Iščemo:** the height of each bar in squares and the total number of rainy days

:::formula
$\text{height} = \text{value} : \text{scale}$
:::

**Rešitev:**

1. March: $8 : 2 = 4$ squares.
2. April: $12 : 2 = 6$ squares.
3. May: $14 : 2 = 7$ squares.
4. June: $10 : 2 = 5$ squares.
5. Check: the highest bar is the one for May, which matches the largest number of days. Total: $8 + 12 + 14 + 10 = 44$ days.
6. Answer: the bars are $4$, $6$, $7$ and $5$ squares high; there were $44$ rainy days.

### Example 3: morning temperatures

Every day at eight in the morning Gregor measured the air temperature: Monday $4\,^\circ\text{C}$, Tuesday $7\,^\circ\text{C}$, Wednesday $9\,^\circ\text{C}$, Thursday $9\,^\circ\text{C}$, Friday $6\,^\circ\text{C}$, Saturday $2\,^\circ\text{C}$. He drew a vertical line chart and joined the tops. By how many degrees do the warmest and the coldest morning differ? Between which two consecutive days did the temperature fall the most?

**Podatki:** Mon $4\,^\circ\text{C}$, Tue $7\,^\circ\text{C}$, Wed $9\,^\circ\text{C}$, Thu $9\,^\circ\text{C}$, Fri $6\,^\circ\text{C}$, Sat $2\,^\circ\text{C}$ (at eight in the morning)
**Iščemo:** the difference between the highest and the lowest temperature, and the largest fall between consecutive days

:::formula
Rise: $\text{later} - \text{earlier}$. Fall: $\text{earlier} - \text{later}$. Range: $\text{highest} - \text{lowest}$.
:::

**Rešitev:**

1. The highest dots are at $9\,^\circ\text{C}$ (Wednesday and Thursday), the lowest at $2\,^\circ\text{C}$ (Saturday).
2. Range: $9 - 2 = 7\,^\circ\text{C}$.
3. Changes from day to day: from Monday to Wednesday the temperature rises ($7 - 4 = 3$, $9 - 7 = 2$), from Wednesday to Thursday it stays the same, then it falls: from Thursday to Friday by $9 - 6 = 3$, from Friday to Saturday by $6 - 2 = 4$.
4. The largest fall is $4\,^\circ\text{C}$, from Friday to Saturday. That is where the joining line goes down most steeply.
5. Answer: the warmest and the coldest morning differ by $7\,^\circ\text{C}$; the temperature fell the most from Friday to Saturday, by $4\,^\circ\text{C}$.

### Example 4: your turn

On a bar chart of birds at a feeder, $1$ square means $5$ birds. The bar for tits is $7$ squares high, and the bar for blackbirds is $3$ squares lower. How many more tits than blackbirds were there?

**Podatki:** scale $1$ square $= 5$ birds; tits $7$ squares; blackbirds $3$ squares fewer
**Iščemo:** the difference in the number of birds

:::formula
$\text{value} = \text{height} \cdot \text{scale}$
:::

**Rešitev:**

1. Tits: $7 \cdot 5 = 35$ birds.
2. The bar for blackbirds is $7 - 3 = 4$ squares high.
3. Work out the number of blackbirds and the difference yourself, then check:

:::premisli
How many blackbirds are there, and how many more tits?
---
There are $4 \cdot 5 = 20$ blackbirds and $35 - 20 = 15$ more tits. A shorter way: a difference of $3$ squares means $3 \cdot 5 = 15$ birds. You get the answer $3$ if you forget the scale.
:::

## Pogoste napake

- **Reading without the scale.** A pupil counts $6$ squares and says “$6$ birds”, although one square means $5$ birds. The squares are not birds, they are only the height. Correct: we multiply the height by the scale, $6 \cdot 5 = 30$ birds.
- **The vertical axis does not start at $0$.** For the numbers $48$ and $50$ a pupil starts the axis at $46$ to make the difference easier to see. The height of a bar is then no longer proportional to the value, and a small difference looks huge. Correct: in a bar chart and a vertical line chart we start the axis at $0$.
- **Uneven marks on the axis.** The axis is labelled $0, 5, 10, 20, 25$. But equal spacing must mean an equal amount, otherwise the heights lie. Correct: $0, 5, 10, 15, 20, 25$.
- **Joining categories that do not follow one another in time.** A pupil joins the tops for bird species because the line looks nicer. The line would show an “increase” between species that does not exist. Correct: we join only values that follow one another in time.
- **A chart without a title and labels.** Only bars with numbers are drawn. The reader does not know whether they are days, birds or degrees. Correct: a title, labels on both axes and a unit.

## Povzetek

- We count data with tally marks (five-bar gates) and write them in a **frequency table**: category and number; the “Total” row is a check.
- **Bar chart**: each category has a bar, and its height equals the number; the axis starts at $0$.
- **Vertical line chart**: thin lines with a dot at the top instead of bars; you read it in the same way.
- When the categories follow one another in time, we join the tops and see an increase, a decrease or equal values.
- Scale: $\text{height} = \text{value} : \text{scale}$ and $\text{value} = \text{height} \cdot \text{scale}$.
- When reading: title, axes, unit, scale, reading, answer with a sentence.

## Drugače: Na sliki

In one year two weather stations counted $48$ and $50$ rainy days. The same numbers are drawn twice below. On the left the vertical axis starts at $0$, on the right at $46$.

:::risba skica
opis: Two bar charts of the same numbers 48 and 50. The left one has an axis from 0: the bars are almost equally high. The right one has an axis from 46: the bar for 48 is 2 units high and the bar for 50 is 4 units high, so it looks twice as high.
območje: 0; 0 .. 11; 6,6
enota: 25
črta: 1; 0,9 -> 1; 6,2 | siva
črta: 1; 0,9 -> 4,5; 0,9 | siva
pravokotnik: 1,5; 0,9 .. 2,5; 5,7 | modra
pravokotnik: 3; 0,9 .. 4; 5,9 | oranžna
napis: 2; 5,7 | 48 | nad
napis: 3,5; 5,9 | 50 | nad
napis: 1; 0,9 | 0 | levo
napis: 2,75; 0,9 | axis from 0 | pod
črta: 7; 0,9 -> 7; 6,2 | siva
črta: 7; 0,9 -> 10,5; 0,9 | siva
pravokotnik: 7,5; 0,9 .. 8,5; 2,9 | modra
pravokotnik: 9; 0,9 .. 10; 4,9 | oranžna
napis: 8; 2,9 | 48 | nad
napis: 9,5; 4,9 | 50 | nad
napis: 7; 0,9 | 46 | levo
napis: 8,75; 0,9 | axis from 46 | pod
:::

On the left you see the truth: the bars are almost equal, because the numbers differ by only $2$. On the right the bar for $50$ is $50 - 46 = 4$ units high, and the bar for $48$ is $48 - 46 = 2$ units high. The right-hand bar looks twice as high, although there are only slightly more rainy days. That is why we always start a bar chart at $0$.

## Drugače: Iz vsakdanjega življenja

**The weather forecast on your phone.** It shows the temperatures for the coming days as dots joined by a line. If it rises, it will be warmer; if it falls, it will be colder. The days follow one another in time, so joining them makes sense.

**The water level of a river.** Every day hydrologists record how high the river is. When the joining line rises steeply after a downpour, they know that high water is coming.

**A growing bean.** You measure a bean plant in a pot every week: $2\,\text{cm}$, $5\,\text{cm}$, $9\,\text{cm}$, $14\,\text{cm}$. The weekly increases are $3$, $4$ and $5$ centimetres, so the joining line rises more steeply every week: the plant grows faster and faster.

**Birds at a feeder.** You compare the numbers of tits, sparrows and blackbirds with bars or vertical lines, but you do not join the tops. No time passes between species.

## Preveri se

? Which statement about data displays is correct?
- In a vertical line chart we always join the tops with a line.
~ We join only values that follow one another in time. There are no “in-between” values between bird species or kinds of weather.
+ In a bar chart the vertical axis starts at $0$.
- A wider bar means a larger number.
~ All the bars are equally wide. Only the height tells you the number.
- The scale tells you how much data we collected altogether.
~ The scale tells you how much one square means. You get the total amount of data from the sum in the table.
> Only if the axis starts at $0$ does a bar that is twice as high really mean a number twice as large.

? On a chart one square means $5$ rainy days. The bar for the year 2025 is $6$ squares high. How many rainy days does it show?
= 30
~ 6 | That is the height in squares. Multiply it by the scale.
~ 11 | You added the height and the scale. Each square means $5$ days, so we multiply.
> $\text{value} = \text{height} \cdot \text{scale} = 6 \cdot 5 = 30$ days.

? Find the mistake. Problem: on a chart $1$ square means $2$ birds, the bar for tits is $8$ squares high, the bar for blackbirds $3$ squares. How many more tits are there? Solution: (1) there are $8 \cdot 2 = 16$ tits; (2) there are $3$ blackbirds; (3) the difference is $16 - 3 = 13$. Which step is wrong?
- step (1)
~ Step (1) is correct: the height $8$ was multiplied by the scale $2$.
+ step (2)
- step (3)
~ The subtraction $16 - 3 = 13$ is worked out correctly, but $3$ is the wrong number from step (2).
- none of them
~ The result $13$ is not correct: there are not $3$ blackbirds but $6$.
> The scale was forgotten in step (2): there are $3 \cdot 2 = 6$ blackbirds, and the difference is $16 - 6 = 10$.

? Read the rainfall from the picture and order the months from the wettest to the driest.
:::risba stolpci
opis: A bar chart “Rainfall in millimetres”. The vertical axis goes from 0 to 100 in steps of 10. January 60, February 45, March 80, April 95.
podnapis: Rainfall in millimetres
os: rainfall (mm)
korak: 10
stolpec: January | 60
stolpec: February | 45
stolpec: March | 80
stolpec: April | 95
:::
1. April
2. March
3. January
4. February
> The heights are April $95\,\text{mm}$, March $80\,\text{mm}$, January $60\,\text{mm}$, February $45\,\text{mm}$. The order on the axis (by the calendar) is not the order by size.

? A newspaper shows a bar chart of the rainy days in two towns: $48$ and $50$. The vertical axis starts at $46$, so the second bar looks twice as high. What is true?
- The town with $50$ days has twice as many rainy days.
~ Only the bar is twice as high, because the axis does not start at $0$. The numbers $48$ and $50$ differ by only $2$.
+ The difference is small, $2$ days; the chart is misleading.
- The chart is correct, because the numbers are written above the bars.
~ The numbers written there are right, but the picture shows the wrong ratio. Anyone who looks only at the bars will be misled.
> $50 - 48 = 2$. Because the axis starts at $46$, the bars are $2$ and $4$ units high, so the second one looks twice as high.

<<RACUN
vrednost: 9+6+5 | 20
vrednost: 12+9+6+3 | 30
vrednost: 12-3 | 9
vrednost: 12/3 | 4
vrednost: 8/2 | 4
vrednost: 12/2 | 6
vrednost: 14/2 | 7
vrednost: 10/2 | 5
vrednost: 8+12+14+10 | 44
vrednost: 9-2 | 7
vrednost: 6-2 | 4
vrednost: 9-6 | 3
vrednost: 7-4 | 3
vrednost: 9-7 | 2
vrednost: 7-3 | 4
vrednost: 7*5 | 35
vrednost: 4*5 | 20
vrednost: 35-20 | 15
vrednost: 6*5 | 30
vrednost: 16-3*2 | 10
>>

:::simboli
\text{height} | height of the bar in squares | \text{height} = \text{value} : \text{scale} | | 
\text{value} | the number shown by the bar | \text{value} = \text{height} \cdot \text{scale} | | for example the number of birds
\text{scale} | how much one square means | | | for example 1 square = 2 days
\text{larger}, \text{smaller} | the larger and the smaller of the numbers compared | | | 
\text{later}, \text{earlier} | the later and the earlier measured value | | | for a fall the earlier one is greater
\text{highest}, \text{lowest} | the highest and the lowest value | | | their difference is the range
:::
