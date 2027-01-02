---
izvirnik: a543d65aae4b
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to start with. On a warm summer evening in a meadow you count that a cricket chirps $30$ times in $15$ seconds. How many degrees is it? Take a guess before you read on.

A table that a student collected over eight evenings will help you (made-up data):

| evening | temperature (°C) | chirps in 15 s |
|---|---|---|
| 1 | 14 | 18 |
| 2 | 16 | 22 |
| 3 | 17 | 23 |
| 4 | 19 | 28 |
| 5 | 21 | 31 |
| 6 | 22 | 34 |
| 7 | 24 | 37 |
| 8 | 26 | 41 |

The more chirps, the warmer it is. $30$ chirps lie between $28$ (at $19$ °C) and $31$ (at $21$ °C), so it is approximately $20$ °C. The cricket has become a thermometer.

Here we did not observe one quantity but two at once, and looked for how they are **related**. This is how weather scientists, biologists and everyone who writes a research project work: they choose a question, collect data, organise them, analyse them and answer. The whole procedure is called a **statistical investigation**.

## Razlaga

**1. One variable versus two.** In statistics you had one **variable**, for example only the temperature of eight evenings. You calculated the mean, the median and the standard deviation and drew a histogram. An evening was the **statistical unit**, and the temperature was its property.

Now each unit brings two values: an evening has a temperature $x$ and a number of chirps $y$. The differences:

- **One variable.** A data item is a number $x_i$, the display is a histogram or a box plot, and the question is where the centre is and how spread out the data are.
- **Two variables.** A data item is a pair $(x_i, y_i)$, the display is a scatter diagram, and the question is whether $y$ changes with $x$.

A variable is **numerical** if its values are numbers (temperature, number of chirps), and **categorical** if its values are words (weather: sunny, cloudy, rainy).

**2. The scatter diagram.** We draw each pair $(x_i, y_i)$ as one point in a coordinate system. The cloud of all the points is the **scatter diagram**. We do not join the points with a line, because the order of the measurements does not matter.

:::risba graf
opis: Scatter diagram of eight evenings. The horizontal axis shows the temperature from 12 to 28 °C, the vertical axis the number of chirps in 15 seconds from 15 to 45. The points (14, 18), (16, 22), (17, 23), (19, 28), (21, 31), (22, 34), (24, 37) and (26, 41) rise from bottom left to top right, almost on a straight line.
x: 12 .. 28 | 2 | temperature (°C)
y: 15 .. 45 | 5 | chirps in 15 s
točka: 14; 18
točka: 16; 22
točka: 17; 23
točka: 19; 28
točka: 21; 31
točka: 22; 34
točka: 24; 37
točka: 26; 41
podnapis: Cricket and temperature: positive association
:::

From the cloud of points we can read the **association** between the variables:

- **positive**: the points rise from left to right; larger $x$ on average go with larger $y$ (cricket and temperature);
- **negative**: the points fall; larger $x$ go with smaller $y$;
- **no association**: the points are scattered in a round or horizontal cloud without a direction.

The association is **strong** if the points lie close to some straight line, and **weak** if they are widely scattered around it. Computer programs express the strength with the **correlation coefficient**, a number between $-1$ and $1$: close to $1$ means strong positive, close to $-1$ strong negative, close to $0$ no association. You do not need a formula for it; it is enough that you can describe the cloud of points in words.

:::premisli
What association do you predict between the number of hours of sunshine in a day and the amount of rainfall on the same day? And between a student's shoe size and the temperature on the day of the measurement?
---
The first is negative: days with more sunshine usually have less rain. In the second case there is none: shoe size has nothing to do with the weather, so the points would be scattered without a direction.
:::

**3. Association is not yet a cause.** With one variable we did not ask what causes what. With two, this question forces itself on us, but the scatter diagram does not answer it. In summer the sales of sun cream increase, and so does the number of mosquito bites. The association is positive, but the cream does not attract mosquitoes: both quantities are driven by a **third variable**, warm weather. From the data we can claim “they are associated”, but for “$x$ causes $y$” we also need knowledge of the phenomenon or an experiment.

:::premisli
In a village people noticed that in years when more storks nested, more children were born. Suggest a third variable that could drive both quantities, and one more reason why this association does not prove that storks bring children.
---
The association can be explained by a third variable, for example the size of the village or the number of houses: where there are more houses and roofs, there are more nests and also more families. It may also be a coincidence, with so few years. The data show only that the two quantities grow together.
:::

**4. Collecting data.** All the units we want to know something about form the **population** (all July days in a town, all the students of a school). Usually we measure only a part, a **sample**. It must be **representative**: similar to the population in everything that could affect the answer. We obtain data by measuring (thermometer), observing (counting chirps), with a survey (questionnaire) or from existing sources, for example the archive of a weather station. A survey question should be clear and must not hint at the answer.

In the simulation below (“Processing collected data”) set the number of data to $20$ and click “New data” a few times. Watch how the arithmetic mean $\bar x$ and the standard deviation $\sigma$ in the read-out change from sample to sample. Repeat with $300$ data: the values hardly move, so a larger sample gives a more reliable conclusion.

**5. A statistical investigation in six steps.** An empirical investigation, that is, an investigation based on collected data, goes like this:

1. **Topic**: what interests you (the weather and air in your home town).
2. **Research question**: clear and measurable. Not “What is the air like?”, but “Is there less particulate matter in the air on days with stronger wind?”
3. **Collecting data**: what, where, when, how many units and with what we measure.
4. **Organising**: a table, sorting by size, sorting into groups or classes, removing obvious recording errors.
5. **Analysis**: averages and spread, comparison of groups, scatter diagram.
6. **Presentation and interpretation**: a diagram, an answer to the question in words, and the limitations (small sample, one season).

The statistics you already knew is only step 5. A statistical investigation places it between the question at the start and the answer at the end.

## Rešeni primeri

### Example 1 (easier): the higher, the colder

A mountaineering club recorded the average July temperature for six stations at different altitudes (made-up data). What is the association between altitude and temperature? Estimate the temperature at an altitude of $1350\,\mathrm{m}$.

**Podatki:** altitudes $300$, $600$, $900$, $1200$, $1500$, $1800\,\mathrm{m}$; temperatures in order $21.5$; $19.8$; $18.1$; $16.4$; $14.2$; $12.9$ °C
**Iščemo:** the type and strength of the association; an estimate of the temperature at $1350\,\mathrm{m}$

:::formula
If $y$ decreases as $x$ increases, the association is negative. For $x$ halfway between two neighbouring data we estimate $y \approx \dfrac{y_1 + y_2}{2}$.
:::

**Rešitev:**

1. The data are already sorted by altitude, so we see the direction at once: with every step up the temperature drops.
2. The association is negative. The drops are similar each time (from $1.3$ to $2.2$ °C), the points would lie almost on a straight line, so the association is strong.
3. Over a height difference of $1500\,\mathrm{m}$ the temperature drops by $21.5 - 12.9 = 8.6$ °C, which on average is approximately $0.57$ °C per $100\,\mathrm{m}$.
4. The altitude $1350\,\mathrm{m}$ is halfway between $1200$ and $1500\,\mathrm{m}$, so: $\dfrac{16.4 + 14.2}{2} = 15.3$.
5. Answer: the association is strong and negative; at $1350\,\mathrm{m}$ we expect about $15.3$ °C.

### Example 2: rainy and dry days

For ten July days a student recorded the highest daily temperature and whether it rained. He wrote down: $27$ dry, $21$ rain, $29$ dry, $23$ rain, $25$ dry, $30$ dry, $19$ rain, $28$ dry, $22$ rain, $26$ dry. Were the rainy days colder?

**Podatki:** $10$ days; numerical variable highest temperature (°C), categorical variable precipitation (dry, rain); values above
**Iščemo:** a comparison of the temperatures of dry and rainy days

:::formula
With one categorical and one numerical variable we compare groups: $\bar x = \dfrac{x_1 + x_2 + \dots + x_N}{N}$ and the median $\mathrm{Me}$ of each group.
:::

**Rešitev:**

1. We sort the data into two groups, because precipitation is a categorical variable here and we cannot draw a scatter diagram for it. Dry days: $25$, $26$, $27$, $28$, $29$, $30$. Rainy days: $19$, $21$, $22$, $23$.
2. Mean of the dry days: $\dfrac{27 + 29 + 25 + 30 + 28 + 26}{6} = 27.5$; median $\dfrac{27 + 28}{2} = 27.5$.
3. Mean of the rainy days: $\dfrac{21 + 23 + 19 + 22}{4} = 21.25$; median $\dfrac{21 + 22}{2} = 21.5$.
4. Difference of the means: $27.5 - 21.25 = 6.25$. Even the warmest rainy day ($23$ °C) was colder than the coldest dry day ($25$ °C).
5. Answer: in these ten days the rainy days were on average approximately $6$ °C colder. The conclusion holds for this July; for a firmer one we would need more days.

### Example 3 (harder): wind and particulate matter

Nika is writing a research project. She wants to know whether wind cleans the air. On the website of the weather service she read off the average wind speed (km/h) and the concentration of PM10 particulate matter (µg/m³) for eight winter days. The pairs are (made-up data): $(12, 38)$, $(3, 62)$, $(18, 30)$, $(8, 48)$, $(22, 24)$, $(5, 55)$, $(15, 33)$, $(10, 50)$. Carry the investigation through to the answer.

**Podatki:** $8$ days; $x$ wind speed in $\mathrm{km/h}$, $y$ PM10 concentration in $\mu\mathrm{g/m^3}$; pairs above
**Iščemo:** the research question, the organised data, the analysis and the answer

:::formula
Steps of a statistical investigation: question, collecting, organising, analysis (scatter diagram, group means), presentation and interpretation.
:::

**Rešitev:**

1. Question: “Is the PM10 concentration lower on days with stronger wind?” It is measurable, because the stations measure both quantities.
2. Collecting: the data come from an existing source, not from her own measurements. They are all from the same town and the same winter, so that differences in heating do not confuse the comparison.
3. Sorting by wind speed: $3$, $5$, $8$, $10$, $12$, $15$, $18$, $22$; the corresponding PM10: $62$, $55$, $48$, $50$, $38$, $33$, $30$, $24$.
4. Analysis: the points of the scatter diagram fall, and one ($10$, $50$) deviates slightly. The four calmer days have mean $\dfrac{62 + 55 + 48 + 50}{4} = 53.75$, the four windier days $\dfrac{38 + 33 + 30 + 24}{4} = 31.25$.
5. Write the interpretation yourself: what is the association, how do you answer the question, and what are the limitations of the investigation?

:::premisli
What is Nika's answer?
---
The association is negative and quite strong: on windier days there was on average $53.75 - 31.25 = 22.5\,\mu\mathrm{g/m^3}$ less particulate matter. The answer to the question is “yes, in these data”. Limitations: only eight days, one winter, one town. That the wind really carries the particles away is supported by knowledge of the phenomenon, not by the diagram alone.
:::

## Pogoste napake

**“They are associated, so one causes the other.”** A scatter diagram shows only that the two quantities change together. Perhaps both are driven by a third variable (sun cream and mosquitoes, both because of the heat). Write “they are associated”, and justify the cause separately.

**A sample that is not similar to the population.** If you ask only members of the mountaineering club about all the students of the school, you get too many hours spent in nature. The conclusion holds only for the population that the sample really represents.

**Points joined with a line.** A scatter diagram is not a time graph. If you join the points in the order of the measurements, you get a zigzag that hides the cloud and its direction.

**“The points are not on a straight line, so there is no association.”** A weak association is still an association if the cloud clearly rises or falls. On the other hand, two or three points are not enough for any conclusion.

**A question that is too broad.** “What is the weather like?” cannot be measured. A good question says which variable we measure and what we compare.

## Povzetek

- **Statistical investigation:** topic, research question, collecting, organising, analysis, presentation and interpretation.
- The **population** is all the units, the **sample** is the part we measure.
- The sample must be **representative**.
- Data come from measurement, observation, a survey or existing sources.
- A **variable** is numerical or categorical.
- We display two numerical variables with a **scatter diagram**: each unit is a point $(x_i, y_i)$.
- The **association** is positive, negative or absent; it is strong if the points are close to a straight line.
- The **correlation coefficient** is between $-1$ and $1$.
- With one categorical and one numerical variable we compare the means (and medians) of the groups.
- Association is not proof of a cause.
- State the limitations in the interpretation.

## Ponovitev

**Formule**
- $\bar x = \frac{x_1 + x_2 + \dots + x_N}{N}$ (learn by heart)
- $\mathrm{Me}$: the middle item of the ordered data (learn by heart)
- a unit in a scatter diagram is a point $(x_i, y_i)$ (learn by heart)
- the correlation coefficient is between $-1$ and $1$; close to $1$ or $-1$: strong association, close to $0$: none (learn by heart)

**Postopek**
1. Ask a measurable research question.
2. Define the population and a representative sample.
3. Collect the data and organise them in a table.
4. Display two numerical variables with a scatter diagram; with a categorical variable compare $\bar x$ and $\mathrm{Me}$ of the groups.
5. Describe the association: positive or negative, strong or weak.
6. Interpret and state the limitations.

**Pazi na**
- Association is not proof of a cause; write “they are associated”.
- The conclusion holds only for the population that the sample really represents.
- Do not join the points of a scatter diagram with a line.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A school has $600$ students. Ana wants to investigate whether students of the school who cycle to school sleep longer on average than those who come by bus. She surveyed $40$ first-year students. State the population and the sample, name both variables with their type (numerical or categorical) and justify whether the sample is representative.

**Rešitev:**

1. The population is all $600$ students of the school, and the sample is the $40$ first-year students surveyed.
2. The variables are the way of travelling to school (categorical, values bicycle and bus) and the sleeping time in hours (numerical).
3. The sample is not representative: it contains only first-year students, who may differ from older students in exactly what Ana is measuring (timetable, sleeping habits, way of travelling). She should include students of all years, for example by random selection from all classes.
4. Answer: the population is all the students of the school, the sample is $40$ first-year students; the way of travelling is a categorical variable, the sleeping time a numerical variable; the sample is not representative because it covers only one year group.

**Točkovanje:** 1 mark for the population and the sample, 1 mark for both variables with the correct type, 1 mark for a justified conclusion that the sample is not representative. All the students of the school who travel by bicycle or bus are also accepted as the population. The small size of the sample alone is not a sufficient justification; the justification must mention the selection (only one year group).

### Question 2: shorter structured question, 7 marks, Paper 1 (no calculator)

Žan is investigating the question “Do students who train in sport for more hours per week sleep longer on average?” Ten students told him how many hours per week they train ($x$) and how many hours per night they sleep on average ($y$):

| student | $x$ [h] | $y$ [h] |
|---|---|---|
| 1 | $2$ | $7.0$ |
| 2 | $0$ | $6.5$ |
| 3 | $5$ | $7.5$ |
| 4 | $8$ | $8.0$ |
| 5 | $3$ | $6.8$ |
| 6 | $10$ | $7.9$ |
| 7 | $1$ | $7.2$ |
| 8 | $6$ | $7.4$ |
| 9 | $4$ | $7.1$ |
| 10 | $12$ | $8.3$ |

a) Which display is suitable for these data? Sort the data by $x$ and describe the type and strength of the association between $x$ and $y$. (2 marks)

b) Divide the students into two groups: those who train at most $4$ hours per week and those who train more than $4$ hours. Calculate the arithmetic mean of $y$ in each group and express the difference of the means in minutes. (3 marks)

c) Answer Žan's question and state one limitation of the investigation. Explain why we must not conclude from the data that training causes longer sleep. (2 marks)

**Rešitev:**

1. a) Both variables are numerical, so a scatter diagram is suitable: each student is one point $(x, y)$.
2. a) Sorted by $x$: $x = 0, 1, 2, 3, 4, 5, 6, 8, 10, 12$, the corresponding $y$ are $6.5$; $7.2$; $7.0$; $6.8$; $7.1$; $7.5$; $7.4$; $8.0$; $7.9$; $8.3$. As $x$ increases, $y$ generally rises and drops slightly only at a few steps; the points lie close to a rising straight line, so the association is positive and strong.
3. b) The group with at most $4$ hours of training: $\bar y_1 = \dfrac{6.5 + 7.2 + 7.0 + 6.8 + 7.1}{5} = \dfrac{34.6}{5} = 6.92$ hours.
4. b) The group with more than $4$ hours: $\bar y_2 = \dfrac{7.5 + 7.4 + 8.0 + 7.9 + 8.3}{5} = \dfrac{39.1}{5} = 7.82$ hours.
5. b) Difference: $7.82 - 6.92 = 0.9$ hours, which is $0.9 \cdot 60 = 54$ minutes.
6. c) In these data, students who train more sleep longer on average, by approximately $54$ minutes per night. Limitation: only ten students, and the data are their estimates, not measurements.
7. c) The association shows only that the two quantities change together. Both may be driven by a third variable, for example a regular daily rhythm or fewer other commitments, so to establish a cause we would need an experiment or knowledge of the phenomenon.
8. Answer: the association is positive and strong; the means are $6.92$ and $7.82$ hours, the difference is $54$ minutes; the answer to the question is “yes, in these data”, but the data do not prove a cause.

**Točkovanje:** a) 1 mark for the scatter diagram, 1 mark for a positive association with an assessment of its strength (strong or moderately strong) and a justification from the sorted data; b) 1 mark for the mean $6.92$ hours and 1 mark for the mean $7.82$ hours, 1 mark for the difference $54$ minutes; c) 1 mark for the answer to the question with a limitation, 1 mark for the justification that association is not proof of a cause (third variable).

### Oral question 1

:::premisli
List the steps of a statistical investigation and briefly describe what you do in each.
---
First we choose a topic and ask a clear, measurable research question. Then we collect data by measuring, observing, with a survey or from existing sources, and we say what, where, when and how many units we measure. We organise the data clearly, sort them into groups or classes and remove errors. Next comes the analysis with measures of centre and spread, a comparison of groups or a scatter diagram. Finally we present the results, answer the question in words and state the limitations of the investigation.
:::

### Oral question 2

:::premisli
What are a population and a sample, and when is a sample representative? Give an example of a sample that is not representative.
---
The population is all the units we want to know something about, and a sample is the part of the population that we actually measure. A sample is representative if it is similar to the population in everything that could affect the answer; the easiest way to obtain such a sample is by random selection of units from the whole population. An example of an unrepresentative sample is only the members of a sports club when we are asking about the physical activity of all the students of a school. A conclusion from such a sample holds only for the group that the sample really represents.
:::

### Oral question 3

:::premisli
Explain why an association between two variables does not yet mean that one causes the other, and give an example.
---
A scatter diagram shows only that the two quantities change together. Both may be driven by a third variable that we do not see in the data. In summer, for example, both ice cream sales and the number of cases of sunburn rise, but ice cream does not cause sunburn; both are driven by warm, sunny weather. To claim a cause we need an experiment or knowledge of the phenomenon, not just data.
:::

## Drugače: Na sliki

Imagine a scatter diagram as a flock of birds in the sky. If the flock is flying at an angle upwards, the association is positive; if it is descending, negative. A narrow, elongated flock means a strong association, a wide and stretched-out one a weak association. A round flock that does not point anywhere means that there is no association. This is what the diagram of the day of the month and the highest temperature looks like for ten random days:

:::risba graf
opis: Scatter diagram without an association. The horizontal axis is the day of the month from 0 to 30, the vertical axis the highest temperature from 10 to 30 °C. Ten points are scattered without a direction: (2, 18), (5, 25), (8, 15), (11, 22), (13, 17), (16, 26), (19, 20), (22, 14), (25, 24), (28, 19).
x: 0 .. 30 | 5 | day of the month
y: 10 .. 30 | 5 | temperature (°C)
točka: 2; 18
točka: 5; 25
točka: 8; 15
točka: 11; 22
točka: 13; 17
točka: 16; 26
točka: 19; 20
točka: 22; 14
točka: 25; 24
točka: 28; 19
podnapis: No association: a cloud without a direction
:::

Compare it with the cricket diagram above: there the points form a narrow band that rises, while here you cannot predict anything from the cloud.

## Drugače: Iz vsakdanjega življenja

An app on your phone counts steps and sleep. If you wrote out the pairs “steps, hours of sleep” for a month of days, you would get a scatter diagram. Perhaps the cloud would rise slightly: on days with more exercise you sleep longer. That is already an association, but does exercise really improve sleep? Perhaps the days with many steps are simply weekends, when you also sleep longer. The weekend is the third variable.

A weather forecast is also one big statistical investigation: a question (will it rain tomorrow?), data from thousands of stations, organising them in tables, analysis with models, display on a map and the interpretation “probability of precipitation $70\,\%$”.

## Preveri se

? Which statement about a scatter diagram is correct?
- Each point is one value of a single variable.
~ That is true for displaying one variable on a line. In a scatter diagram each point has two coordinates.
+ Each point is one statistical unit with both values $(x, y)$.
- If the points rise, a change in $x$ causes a change in $y$.
~ The diagram shows only an association. Both variables may be driven by a third.
- We join the points with a broken line in the order of the measurements.
~ That is a time graph. In a scatter diagram the order of the measurements does not matter, and we do not join the points.
> A scatter diagram shows pairs: a unit with values $x$ and $y$ is one point.

? A scatter diagram shows the number of hours of sunshine and the highest daily temperature for seven days. From the diagram estimate the highest temperature of a day with $8$ hours of sunshine (in °C).
:::risba graf
opis: Scatter diagram of seven days. The horizontal axis shows hours of sunshine from 0 to 13, the vertical axis the highest temperature from 10 to 30 °C. Points: (2, 14), (4, 17), (5, 18), (7, 21), (9, 23), (10, 25), (12, 27). The points rise almost on a straight line.
x: 0 .. 13 | 1 | hours of sunshine
y: 10 .. 30 | 2 | temperature (°C)
točka: 2; 14
točka: 4; 17
točka: 5; 18
točka: 7; 21
točka: 9; 23
točka: 10; 25
točka: 12; 27
:::
= 22 °C | 1.5
~ 8 | You entered the number of hours of sunshine. We are looking for the temperature on the vertical axis above $x = 8$.
> At $8$ hours we are halfway between the points $(7, 21)$ and $(9, 23)$, so approximately $22$ °C. The association is positive.

? Luka investigated how many hours per week the students of his school ($800$ students) spend in nature. 1) He surveyed $15$ members of the mountaineering club. 2) He organised the answers in a frequency table. 3) He calculated the mean $9.2$ hours. 4) He concluded: the students of the school spend $9.2$ hours per week in nature on average. Where is the mistake?
+ In step 1: the sample is not representative, so the conclusion in step 4 does not hold for the whole school.
- In step 2: survey answers are not organised in a frequency table.
~ A frequency table is a proper way of organising. The problem is whom he asked.
- In step 3: he should have calculated the mode instead of the mean.
~ The mean is a sensible measure for hours. The conclusion would be wrong with the mode too, because the sample is not similar to the population.
- There is no mistake, $15$ answers are enough.
~ It is not only the small size of the sample: mountaineers spend more time in nature than the average student, so the sample is not similar to all $800$ students.
> The sample must represent the population. Members of the mountaineering club go out into nature more often, so $9.2$ hours is an overestimate.

? (no calculator) On four sunny days $30$, $34$, $26$ and $30$ bees were counted on lime tree blossoms, and on four cloudy days $12$, $18$, $14$ and $16$. By how many bees is the mean of the sunny days greater than the mean of the cloudy days?
= 15 | 0
~ 60 | You subtracted the sums ($120 - 60$). Compare the means: first divide each sum by $4$.
~ 2 | That is the quotient of the means ($30 : 15$). The question is by how much it is greater, so the difference.
> $\bar x_{\text{sunny}} = \frac{120}{4} = 30$, $\bar x_{\text{cloudy}} = \frac{60}{4} = 15$, difference $15$ bees.

? A municipal adviser wants to know whether streets with more trees are cooler in summer. Put the steps of her investigation in order.
1. She asks the question: “Is the air temperature in the afternoon lower in streets with more trees?”
2. In $12$ streets she counts the trees and measures the temperature at the same time of day.
3. For each street she enters the pair (number of trees, temperature) in a table.
4. She draws a scatter diagram and checks whether the points fall.
5. She writes down the answer and the limitation that she measured on one day only.
> A statistical investigation goes from the question through collecting, organising and analysis to an interpretation with limitations.

<<RACUN
vrednost: (16.4+14.2)/2 | 15.3
vrednost: (21.5-12.9)/15 | 0.57
vrednost: (27+29+25+30+28+26)/6 | 27.5
vrednost: (21+23+19+22)/4 | 21.25
vrednost: 27.5-21.25 | 6.25
vrednost: (21+22)/2 | 21.5
vrednost: (62+55+48+50)/4 | 53.75
vrednost: (38+33+30+24)/4 | 31.25
vrednost: 53.75-31.25 | 22.5
vrednost: (30+34+26+30)/4-(12+18+14+16)/4 | 15
vrednost: (21+23)/2 | 22
vrednost: (6.5+7.2+7.0+6.8+7.1)/5 | 6.92
vrednost: (7.5+7.4+8.0+7.9+8.3)/5 | 7.82
vrednost: (7.82-6.92)*60 | 54
>>

:::simboli
x | first variable (on the horizontal axis) | | | in Example 2 the highest temperature
y | second variable (on the vertical axis) | |
y_1, y_2 | values of $y$ at neighbouring data | |
\bar y_1, \bar y_2 | arithmetic means of $y$ in the first and second group | |
\bar x | arithmetic mean | \bar x = \frac{x_1 + x_2 + \dots + x_N}{N} |
x_1, x_2, x_N | individual data | |
N | number of data in the group | |
\mathrm{Me} | median | | | the middle item of the ordered data
:::
