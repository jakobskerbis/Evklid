---
izvirnik: 75d82fe0b863
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Lara plays the drums in the school band. At rehearsals she notices that after fast songs her heart keeps pounding long after the end. For her biology research project she decides to check whether fast music also speeds up the heart rate of listeners.

Ten classmates listen to a slow song, ten others to a fast one. Then she measures everyone's heart rate. The means are $75\,\text{/min}$ and $82\,\text{/min}$. Lara is thrilled, but her mentor asks: “How do you know this isn't chance? With another twenty classmates you might have got exactly the opposite.”

Lara needs an answer that is better than “it seems so to me”. Statistics provides such an answer. Almost every graph in a scientific paper has error bars and the note $p < 0.05$; after this lesson you will be able to read both.

## Razlaga

Pictures first, symbols only at the end.

**1. Dots on a number line.** Draw a number line from $60$ to $100$ beats per minute. Above it draw ten dots for the slow music group, below it ten dots for the fast music group. The upper dots lie between about $66$ and $84$, the lower ones between $72$ and $92$. The two rows overlap in the middle.

The **mean** is the point at which the line with the dots would stay balanced, like a seesaw. Above it is at $75$, below at $82$. The mean tells you where the middle of the data is, but not how spread out they are.

**2. Spread.** Imagine another group with mean $75$ in which all the dots are squeezed between $73$ and $77$. The mean is the same, but the picture is completely different. The **standard deviation** $s$ is the typical distance of a dot from the mean. Squeezed dots have a small $s$, scattered ones a large one. It has the same unit as the data.

In the simulation below, “Averages and spread of data”, increase the “spread” slider. Notice that the histogram widens and the standard deviation (labelled $\sigma$ there) grows, while the mean stays almost the same.

**3. How reliable the mean is.** If Lara repeated the measurement with ten other classmates, she would get a slightly different mean. How much the mean typically shifts from sample to sample is given by the **standard error** $\mathrm{SE}$. It depends on the spread and on the number of measurements $n$: more measurements, smaller error. However, it does not fall in proportion to $n$ but more slowly, with the square root $\sqrt{n}$.

On a bar chart, the mean is drawn as a bar and the standard error as a vertical line at its top, the **error bar**. If the error bars of two columns overlap a lot, the difference may be due only to chance. Borderline cases are decided by a test.

:::premisli
Lara would like to halve the standard error. How many classmates must she measure in each group instead of $10$?
---
$40$, that is, four times as many. The standard error falls with the square root of the number of measurements: $\sqrt{4} = 2$. The standard deviation, however, stays about the same, because people are still just as different from one another.
:::

**4. The t-test: are the two means really different?** The test begins with a starting assumption, the **null hypothesis**: “there is no difference between the groups; the observed difference is due to chance”. It then calculates $t$, which tells you how many standard errors apart the two means are. A large $t$ means that such a large difference would be unlikely to arise by chance alone.

We compare the value of $t$ with the **critical value** from a table. This depends on the **degrees of freedom**, which for two groups are $n_1 + n_2 - 2$. In biology we usually choose the threshold $p = 0.05$: we take the difference to be real if chance alone would give such a large difference in fewer than $5\,\%$ of cases.

| degrees of freedom | 8 | 10 | 18 |
|---|---|---|---|
| critical $t$ ($p = 0.05$) | 2.31 | 2.23 | 2.10 |

If $t$ is greater than the critical value, we reject the null hypothesis: the difference is **statistically significant**. If it is smaller, we do not reject it. This does not prove that there is no difference, only that there is not enough evidence.

**5. Correlation: a cloud of dots.** Now draw a rectangular coordinate system. Put the tempo of the song (beats per minute) on the horizontal axis and the listener's heart rate on the vertical axis. Each listener is one dot. This picture is a **scatter diagram**.

If the dots lie along a rising line, the correlation is positive. If they lie along a falling line, it is negative. If they form a round cloud, there is no correlation. The strength is given by the **correlation coefficient** $r$, which is always between $-1$ and $1$. Values close to $1$ or $-1$ mean a strong association, values close to $0$ a weak one or none.

You know from the previous lesson: correlation is an association, not a cause.

:::premisli
What $r$ do you expect between the distance from a loudspeaker and the measured loudness of the sound? Positive or negative, close to $0$ or close to $\pm 1$?
---
Negative and fairly close to $-1$. The further from the loudspeaker, the lower the loudness, so the dots lie close to a falling curve. Because this curve is not a straight line, $r$ (which measures how close the dots are to a straight line) does not quite reach $-1$.
:::

**6. The chi-squared test: counts by category.** When the data are not measurements but counts in categories (purple or white flowers, the music genre chosen), we use the **chi-squared test** $\chi^2$. Set up a table: in each row a category, the observed number $O$ and the expected number $E$ predicted by the null hypothesis. The larger the deviations, the larger $\chi^2$ is.

The degrees of freedom are the number of categories minus one, $k - 1$. Critical values at $p = 0.05$: $3.84$ for one degree of freedom, $5.99$ for two. If $\chi^2$ is smaller than the critical value, the deviations may be due to chance and the data agree with the expectation.

**7. Which test?**

| Data | Use |
|---|---|
| one group of measurements | mean, $s$, $\mathrm{SE}$ |
| two groups of measurements | t-test |
| counts by category | chi-squared test |
| two measurements on each individual | correlation |

In the simulation below, “Choosing a statistical test”, sort the examples. For each one, first ask yourself: are these measurements or counts?

**8. The formulas in one place.** $\mathrm{SE}_r$ is the standard error of the difference between the means; here $r$ stands for the difference (*razlika* in Slovenian), not correlation. The sign $\sum$ means “add everything up”: all the measurements or all the categories.

$$\bar{x} = \frac{\sum x_i}{n} \qquad s = \sqrt{\frac{\sum (x_i - \bar{x})^2}{n - 1}} \qquad \mathrm{SE} = \frac{s}{\sqrt{n}}$$

$$\mathrm{SE}_r = \sqrt{\frac{s_1^2}{n_1} + \frac{s_2^2}{n_2}} \qquad t = \frac{\bar{x}_1 - \bar{x}_2}{\mathrm{SE}_r}$$

$$\chi^2 = \sum \frac{(O - E)^2}{E}$$

## Rešeni primeri

### Example 1 (easier): describing one group

Lara measures the heart rate of five classmates after a fast song: $72$, $80$, $76$, $84$ and $78$ beats per minute. Calculate the mean, the standard deviation and the standard error.

**Podatki:** $x = 72, 80, 76, 84, 78\,\text{/min}$, $n = 5$
**Iščemo:** $\bar{x}$, $s$ and $\mathrm{SE}$

:::formula
$\bar{x} = \dfrac{\sum x_i}{n}$, $\quad s = \sqrt{\dfrac{\sum (x_i - \bar{x})^2}{n - 1}}$, $\quad \mathrm{SE} = \dfrac{s}{\sqrt{n}}$
:::

**Rešitev:**

1. Sum: $72 + 80 + 76 + 84 + 78 = 390$.
2. Mean: $\bar{x} = \dfrac{390}{5} = 78\,\text{/min}$.
3. The deviations from the mean are $-6$, $2$, $-2$, $6$ and $0$. We square them so that the positive and negative ones do not cancel out: $36 + 4 + 4 + 36 + 0 = 80$.
4. We divide by $n - 1 = 4$: $\dfrac{80}{4} = 20$, then take the square root: $s = \sqrt{20} \approx 4.47\,\text{/min}$.
5. $\mathrm{SE} = \dfrac{4.47}{\sqrt{5}} \approx 2.0\,\text{/min}$.
6. Answer: the mean heart rate is $78\,\text{/min}$, individuals typically deviate from it by $4.5\,\text{/min}$, and the mean itself is uncertain by about $2\,\text{/min}$.

### Example 2: a t-test for Lara's research

The slow music group ($n_2 = 10$) has a mean heart rate of $75\,\text{/min}$ and $s_2 = 5\,\text{/min}$. The fast music group ($n_1 = 10$) has $82\,\text{/min}$ and $s_1 = 6\,\text{/min}$. Is the difference statistically significant at $p = 0.05$?

**Podatki:** $\bar{x}_1 = 82\,\text{/min}$, $s_1 = 6\,\text{/min}$, $n_1 = 10$; $\bar{x}_2 = 75\,\text{/min}$, $s_2 = 5\,\text{/min}$, $n_2 = 10$; $p = 0.05$; the critical $t$ for $18$ degrees of freedom is $2.10$
**Iščemo:** $t$ and the decision about the null hypothesis

:::formula
$\mathrm{SE}_r = \sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}$, $\quad t = \dfrac{\bar{x}_1 - \bar{x}_2}{\mathrm{SE}_r}$
:::

**Rešitev:**

1. Null hypothesis: music does not affect heart rate.
2. $\dfrac{s_1^2}{n_1} = \dfrac{36}{10} = 3.6$ and $\dfrac{s_2^2}{n_2} = \dfrac{25}{10} = 2.5$.
3. $\mathrm{SE}_r = \sqrt{3.6 + 2.5} = \sqrt{6.1} \approx 2.47\,\text{/min}$.
4. $t = \dfrac{82 - 75}{2.47} \approx 2.83$. So the means are almost three standard errors apart.
5. Degrees of freedom: $10 + 10 - 2 = 18$, the critical value is $2.10$.
6. Since $2.83 > 2.10$, we reject the null hypothesis.
7. Answer: the difference of $7\,\text{/min}$ is statistically significant. Lara can tell her mentor that such a large difference is unlikely to be due to chance (less than $5\,\%$).

### Example 3 (harder): does the cross agree with 3 : 1?

When two heterozygous pea plants are crossed ($Vv \times Vv$), we get $400$ offspring: $290$ with purple and $110$ with white flowers. Does the result agree with the expected ratio $3 : 1$?

**Podatki:** $O_\text{purple} = 290$, $O_\text{white} = 110$, total $400$; expected ratio $3 : 1$; $p = 0.05$; the critical value for $1$ degree of freedom is $3.84$
**Iščemo:** the expected numbers, $\chi^2$ and the decision

:::formula
$E = \text{proportion} \cdot \text{total number}$, $\quad \chi^2 = \sum \dfrac{(O - E)^2}{E}$, $\quad$ degrees of freedom $= k - 1$
:::

**Rešitev:**

1. Null hypothesis: the ratio is $3 : 1$ and the deviations are due to chance.
2. Expected: purple $\dfrac{3}{4} \cdot 400 = 300$, white $\dfrac{1}{4} \cdot 400 = 100$.
3. Purple: $\dfrac{(290 - 300)^2}{300} = \dfrac{100}{300} \approx 0.33$.
4. White: $\dfrac{(110 - 100)^2}{100} = \dfrac{100}{100} = 1$.
5. $\chi^2 \approx 0.33 + 1 = 1.33$.
6. There are two categories, so the number of degrees of freedom is $2 - 1 = 1$ and the critical value is $3.84$.
7. Since $1.33 < 3.84$, we do not reject the null hypothesis.
8. Answer: the deviation from $300 : 100$ may be due to chance; the result agrees with the ratio $3 : 1$.

### Example 4: now you

Sixty students each choose one of three music genres that help them study best: $28$ choose classical, $18$ pop and $14$ electronic. Do the students prefer a particular genre, or are the differences due to chance?

**Podatki:** $O = 28, 18, 14$; total $60$; $3$ categories; $p = 0.05$; the critical value for $2$ degrees of freedom is $5.99$
**Iščemo:** $\chi^2$ and the decision

:::formula
$\chi^2 = \sum \dfrac{(O - E)^2}{E}$, $\quad$ degrees of freedom $= k - 1$
:::

**Rešitev:**

1. Null hypothesis: all three genres are equally popular, so $E = \dfrac{60}{3} = 20$ for each.
2. Contributions: $\dfrac{(28 - 20)^2}{20} = 3.2$, $\dfrac{(18 - 20)^2}{20} = 0.2$, $\dfrac{(14 - 20)^2}{20} = 1.8$.
3. Add up the contributions and decide for yourself.

:::premisli
What is $\chi^2$ and what do we conclude?
---
$\chi^2 = 3.2 + 0.2 + 1.8 = 5.2$. The degrees of freedom are $3 - 1 = 2$. Since $5.2 < 5.99$, we do not reject the null hypothesis: the differences may be due to chance, even though $28$ looks considerably more than $14$.
:::

## Pogoste napake

In statistics we rarely go wrong in the arithmetic. More often we choose the wrong measure or misinterpret the result.

- **Confusing $s$ and $\mathrm{SE}$.** Anyone who thinks that more measurements reduce the standard deviation forgets that people stay just as different from one another. With a larger $n$ the standard error decreases, while $s$ stays about the same. Correction: $s$ describes individuals, $\mathrm{SE}$ the mean.
- **Correlation as a cause.** A high $r$ between two quantities does not tell you which affects which, nor whether both are caused by a third. Correction: a cause is shown by an experiment with a control group.
- **Degrees of freedom equal to the number of categories.** In a chi-squared test with two categories, some people take $2$ degrees of freedom and the wrong critical value $5.99$. Correction: the degrees of freedom are $k - 1$.
- **“t is smaller than the critical value, so there is no difference.”** The test only tells you that there is not enough evidence for a difference. Correction: say “we do not reject the null hypothesis”; perhaps more measurements would reveal a difference.
- **Chi-squared with percentages.** If you put percentages instead of counts into the formula, you get the wrong $\chi^2$, because it depends on the sample size. Correction: always calculate with counts.

## Povzetek

- The mean $\bar{x}$ describes the middle, the standard deviation $s$ the typical distance of the data from the mean.
- The standard error $\mathrm{SE} = \dfrac{s}{\sqrt{n}}$ tells you how precisely we know the mean; it decreases as $n$ grows.
- The t-test compares the means of two groups of measurements; degrees of freedom $n_1 + n_2 - 2$.
- The chi-squared test compares observed and expected counts by category; $\chi^2 = \sum \dfrac{(O - E)^2}{E}$, degrees of freedom $k - 1$.
- If the test value is greater than the critical value at $p = 0.05$, we reject the null hypothesis and the difference is statistically significant.
- The correlation coefficient $r$ is between $-1$ and $1$ and measures the strength of an association, not a cause.

## Drugače: Z analogijo

Imagine two drummers playing the same song while a metronome in an app measures the tempo.

- The **mean** is the tempo the drummer keeps on average.
- The **standard deviation** is how much the individual beats “dance” around that tempo. A precise drummer has a small $s$, a nervous one a large one.
- The **standard error** is how well you can estimate the drummer's true tempo from one recording. From eight bars you estimate it poorly, from a hundred bars well.
- The **t-test** answers the question of whether the second drummer really plays faster or just happened to rush in a short recording.

When the drummers differ by less than their typical fluctuation, you cannot tell from a short recording who is faster. In the same way, the t-test does not reject the null hypothesis when the difference is small compared with the standard error.

## Drugače: Iz vsakdanjega življenja

In a weather forecast you hear: “Tomorrow $20\,^\circ\text{C}$, plus or minus $2\,^\circ\text{C}$.” The first number is like the mean, the second like the uncertainty. If the forecast for two towns is $20 \pm 2$ and $21 \pm 2$, you do not know where it will be warmer. With $20 \pm 1$ and $27 \pm 1$, however, it is clear. This is the idea behind error bars and the t-test.

You meet chi-squared when tossing a coin. In $100$ tosses you expect $50$ heads. If you get $54$, nobody suspects cheating. With $80$, everybody does. The test measures where the boundary lies between “still chance” and “something is wrong”.

## Preveri se

? Three of these values can be a correlation coefficient, one cannot. Which one does not belong?
- $r = -0.6$
~ A negative $r$ is allowed: it means that one quantity falls when the other rises.
- $r = 0$
~ $r = 0$ is possible: it means that there is no linear association.
+ $r = 1.4$
- $r = 0.8$
~ $0.8$ is between $-1$ and $1$ and means a strong positive association.
> The correlation coefficient is always between $-1$ and $1$, so $1.4$ is not possible.

? The standard deviation of the heart rate in a sample of $36$ students is $12\,\text{/min}$. What is the standard error?
- $0.33\,\text{/min}$
~ This is $\dfrac{12}{36}$: you forgot to take the square root of $n$.
+ $2\,\text{/min}$
- $72\,\text{/min}$
~ This is $12 \cdot 6$. You divide the standard deviation by $\sqrt{n}$, you do not multiply.
> $\mathrm{SE} = \dfrac{s}{\sqrt{n}} = \dfrac{12}{\sqrt{36}} = \dfrac{12}{6} = 2\,\text{/min}$.

? Lara increases the number of people measured in a group from $10$ to $40$. What happens?
- The standard deviation is halved.
~ The standard deviation describes how different people are. That does not change with more measurements.
- The standard error falls to a quarter.
~ The error falls with the square root of $n$, not with $n$: $\sqrt{4} = 2$.
+ The standard error is roughly halved, the standard deviation stays about the same.
- Both stay the same.
~ The standard deviation does stay about the same, but the standard error decreases because the mean of more measurements is more precise.
> $\mathrm{SE} = \dfrac{s}{\sqrt{n}}$: a four times larger $n$ means a $\mathrm{SE}$ half the size.

? In a cross we expect the ratio $3 : 1$. Out of $100$ offspring there are $70$ and $30$. Solution: (1) $E = 75$ and $25$. (2) $\chi^2 = \dfrac{25}{75} + \dfrac{25}{25} \approx 1.33$. (3) There are two categories, so there are $2$ degrees of freedom and the critical value is $5.99$. (4) Since $1.33$ is smaller than the critical value, we do not reject the null hypothesis. Which step is wrong?
- Step (1)
~ $\dfrac{3}{4} \cdot 100 = 75$ and $\dfrac{1}{4} \cdot 100 = 25$, this is correct.
- Step (2)
~ $(70 - 75)^2 = 25$ and $(30 - 25)^2 = 25$, divided by $E$; the calculation is correct.
+ Step (3)
- Step (4)
~ The conclusion holds: $1.33$ is also smaller than the correct critical value $3.84$.
> The degrees of freedom are $k - 1 = 1$, the critical value is $3.84$. Since $1.33 < 3.84$, the conclusion that the deviation may be due to chance is still correct.

? A study of $200$ students shows a correlation of $r = 0.45$ between the hours of instrument practice per week and the maths grade. A newspaper writes: “Music makes you smarter.” What is correct?
- Since $r$ is positive, practice improves grades.
~ A positive $r$ only tells you that the two quantities rise together, not which affects which.
- $r = 0.45$ means that $45\,\%$ of the students who practise are better at maths.
~ $r$ is not a percentage of students but a measure of the strength of an association between $-1$ and $1$.
+ The association is moderate but does not prove a cause; both quantities could be increased by, for example, good work habits.
- Since $r$ is not $1$, there is no association at all.
~ There is no association when $r$ is close to $0$. The value $0.45$ means a moderate positive association.
> Correlation measures association. Only an experiment with random assignment to groups would show that practice improves grades.

:::simboli
x | an individual measurement (e.g. heart rate) |  | /min
\bar{x} | mean of the measurements | \bar{x} = \frac{\sum x_i}{n} | /min
n | number of measurements (sample size) | | –
s | standard deviation | s = \sqrt{\dfrac{\sum (x_i - \bar{x})^2}{n - 1}} | /min | typical distance of a measurement from the mean
s_1, s_2 | standard deviations of the two groups | | /min
n_1, n_2 | numbers of measurements in the two groups | | –
\bar{x}_1, \bar{x}_2 | means of the two groups | | /min
\mathrm{SE} | standard error | \mathrm{SE} = \dfrac{s}{\sqrt{n}} | /min | how much the mean typically shifts from sample to sample
\mathrm{SE}_r | standard error of the difference | \mathrm{SE}_r = \sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}} | /min | r stands for the difference, not correlation
t | test statistic t | t = \dfrac{\bar{x}_1 - \bar{x}_2}{\mathrm{SE}_r} | – | how many standard errors apart the two means are
E | expected number in a category | E = \text{proportion} \cdot \text{total number} | – | predicted by the null hypothesis
O | observed number in a category | | –
\chi | chi-squared (test statistic χ²) | \chi^2 = \sum \dfrac{(O - E)^2}{E} | – | larger deviations give a larger χ²
k | number of categories | | – | the degrees of freedom are k − 1
:::
