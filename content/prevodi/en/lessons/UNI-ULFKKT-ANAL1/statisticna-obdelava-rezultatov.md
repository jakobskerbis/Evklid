---
izvirnik: 78e5fad1ef1c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A carpenter on a building site is measuring the length of a beam. His workmate Matic tells him: “Don't measure it five times. Every measurement brings its own error, the errors add up, and the mean of five measurements is worse than a single one.”

Is Matic right? By the end of the lesson you will be able to judge this with numbers. Every analytical chemist asks the same question: they repeat a titration or a weighing three or five times, and must then say what the result is, how reliable it is and how many digits they may write down. Without this, the number on the report is just guesswork with decimals.

## Razlaga

**Five measurements of the same beam.** The carpenter used a tape measure (with $1\,\mathrm{mm}$ divisions) to measure the lengths below. The last two columns contain the deviations from the mean $\bar x = 2002\,\mathrm{mm}$, which we calculate just below the table.

| Measurement $i$ | $x_i$ [mm] | deviation $x_i - \bar x$ [mm] | squared deviation [mm²] |
|---|---|---|---|
| 1 | 2003 | $+1$ | 1 |
| 2 | 2001 | $-1$ | 1 |
| 3 | 2004 | $+2$ | 4 |
| 4 | 2000 | $-2$ | 4 |
| 5 | 2002 | $0$ | 0 |

**Definition.** Let $x_1, x_2, \dots, x_n$ be the results of $n$ repeated measurements of the same quantity under the same conditions. Their **arithmetic mean**, or average, is the sum of the measurements divided by the number of measurements $n$:

$$\bar x = \frac{1}{n}\sum_{i=1}^{n} x_i = \frac{10\,010\,\mathrm{mm}}{5} = 2002\,\mathrm{mm}$$

Look at the column of deviations. The deviations are positive and negative, and their sum is exactly $0$. This is always true: $\sum (x_i - \bar x) = \sum x_i - n\bar x = n\bar x - n\bar x = 0$. The mean deviation therefore says nothing about the spread.

**Claim.** The mean is the best estimate of the true value in the sense that the sum of the squared deviations $\sum (x_i - a)^2$ is smallest exactly at $a = \bar x$. *Proof:* $\sum (x_i - a)^2 = \sum \big((x_i - \bar x) + (\bar x - a)\big)^2 = \sum (x_i - \bar x)^2 + 2(\bar x - a)\sum (x_i - \bar x) + n(\bar x - a)^2$. The middle term is $0$, and the last one is $\ge 0$ and equal to $0$ only at $a = \bar x$.

To describe the spread, we square the deviations. A squared deviation is never negative, so nothing cancels out. **Definition:** for $n \ge 2$ measurements the sample **standard deviation** $s$, a measure of the spread of the individual measurements about the mean, is

$$s = \sqrt{\frac{\sum (x_i - \bar x)^2}{n-1}}$$

For the beam: the sum of squares is $10\,\mathrm{mm^2}$, i.e. $s = \sqrt{10/4}\,\mathrm{mm} \approx 1.58\,\mathrm{mm}$.

Why $n-1$ and not $n$? We calculated the deviations from $\bar x$, which we had calculated from the same data. Once you know four deviations, the fifth is determined (the sum must be $0$). There are only $n-1$ independent pieces of information about the spread. This number is called the **degrees of freedom**.

Sometimes we give the spread as a percentage of the mean. This is the **relative standard deviation**, $\mathrm{RSD} = \dfrac{s}{\bar x}\cdot 100\,\%$. For the beam it is approximately $0.08\,\%$.

:::premisli
The carpenter adds a sixth measurement, which is exactly $2002\,\mathrm{mm}$, equal to the mean. Will $s$ increase, decrease or stay the same? Predict before you calculate.
---
It will decrease. The sum of squares stays $10\,\mathrm{mm^2}$, but we divide by $5$ instead of $4$: $s = \sqrt{2}\,\mathrm{mm} \approx 1.41\,\mathrm{mm}$. A measurement close to the mean shows that the spread is smaller than we thought.
:::

**What happens when we add measurements.** Suppose the carpenter measures equally carefully and always gets $s \approx 1.58\,\mathrm{mm}$, once with 3, once with 5 and once with 10 measurements. Besides $s$ we also calculate the half-width of the **confidence interval**, which contains the true length with 95% confidence. How we calculate it and what the factor $t$ is are explained by the theorem below; for now just look at the last column.

| $n$ | $s$ [mm] | factor $t$ (95 %) | half-width [mm] |
|---|---|---|---|
| 3 | 1,58 | 4,303 | 3,9 |
| 5 | 1,58 | 2,776 | 2,0 |
| 10 | 1,58 | 2,262 | 1,1 |

Notice two things. The standard deviation does not change with more measurements: it is a property of the method and the care taken, not of the number of measurements. The interval, on the other hand, narrows quickly. So Matic is wrong. The errors of individual measurements do not add up in the mean; they partly cancel out.

**Theorem (standard deviation of the mean).** If the measurements $x_1, \dots, x_n$ are mutually independent and each has standard deviation $\sigma$, then the mean has standard deviation $\sigma_{\bar x} = \sigma/\sqrt n$. *Proof:* the **variance** is the square of the standard deviation; the variances of independent quantities add up, so the variance of the sum $\sum x_i$ equals $n\sigma^2$. Dividing by the constant $n$ divides the variance by $n^2$: the variance of $\bar x$ is $n\sigma^2/n^2 = \sigma^2/n$, and the square root gives $\sigma/\sqrt n$.

**Theorem: confidence interval.** Let the measurements be independent and normally distributed about the true value $\mu$ (no systematic error), and let $\bar x$ and $s$ be calculated from the same $n$ measurements. Then with a chosen probability $P$ (usually 95 %), $\mu$ lies in the interval

$$\mu = \bar x \pm \frac{t \cdot s}{\sqrt{n}}$$

The quotient $s/\sqrt n$ is an estimate of the **standard deviation of the mean**. The factor $t$ is **Student's factor**: because we do not know $\sigma$ and replace it with $s$, the quantity $(\bar x - \mu)\sqrt n/s$ is not normally distributed but follows Student's distribution with $n-1$ degrees of freedom. We read it from a table for $n-1$ degrees of freedom and the chosen probability. For 95 %: $t = 4.303$ ($n=3$), $3.182$ ($n=4$), $2.776$ ($n=5$), $2.571$ ($n=6$), $2.447$ ($n=7$), $2.262$ ($n=10$). For very large $n$, $t$ approaches $1.96$.

The interval covers only random errors; systematic ones (e.g. a wrongly calibrated burette) are not reduced by any number of repeats. The spread $s$ describes the **precision**, while the deviation of the mean from the true value describes the **trueness**.

**Comparison with a reference value (t-test).** If the true value $\mu_0$ is known (a certified reference material), we calculate $t_\mathrm{calc} = |\bar x - \mu_0|\sqrt n/s$. If $t_\mathrm{calc} > t$ from the table, the difference is statistically significant and the method has a systematic error. This is the same as asking whether $\mu_0$ lies outside the confidence interval, since $|\bar x - \mu_0| > ts/\sqrt n$ exactly when $t_\mathrm{calc} > t$.

:::premisli
Between $n = 3$ and $n = 10$, $\sqrt n$ increases by less than a factor of two, but the interval narrows by more than a factor of three. Why?
---
Because $t$ also decreases. With few measurements the estimate $s$ is itself uncertain, so the table gives a large factor $t$ (caution). With more measurements we know $s$ better, and $t$ falls from $4.303$ to $2.262$. Both effects together narrow the interval.
:::

**Significant figures.** For the beam the calculator displays $\bar x = 2002$ and $s = 1.5811388\ldots$ We must not write down all these digits. **Significant figures** are all the reliable digits plus the first uncertain one.

- Zeros at the beginning (leading zeros) are not significant: $0.0450$ has three significant figures ($4$, $5$ and the final zero).
- Zeros at the end after the decimal point are significant: $25.00\,\mathrm{mL}$ means that we read to the nearest hundredth.
- In addition and subtraction the result has as many decimal places as the value with the fewest decimal places.
- In multiplication and division the result has as many significant figures as the value with the fewest significant figures.
- We round the uncertainty to one (at most two) significant figures, and the mean to the same decimal place as the uncertainty.

We do not round intermediate results; we round only the final result. For the beam at $n = 5$: $\mu = (2002 \pm 2)\,\mathrm{mm}$.

## Rešeni primeri

### Example 1: moisture in fine sand

The laboratory of a concrete plant determines the mass fraction of water in fine sand for concrete four times: $5.2\,\%$; $5.5\,\%$; $5.3\,\%$ and $5.4\,\%$. Calculate the mean and the standard deviation.

**Podatki:** $x_1 = 5.2\,\%$, $x_2 = 5.5\,\%$, $x_3 = 5.3\,\%$, $x_4 = 5.4\,\%$, $n = 4$
**Iščemo:** mean $\bar x$ and standard deviation $s$

:::formula
$\bar x = \dfrac{\sum x_i}{n}$, $\quad s = \sqrt{\dfrac{\sum (x_i - \bar x)^2}{n-1}}$
:::

**Rešitev:**

1. Sum of the measurements: $5.2 + 5.5 + 5.3 + 5.4 = 21.4$, so $\bar x = 21.4 / 4 = 5.35\,\%$.
2. The deviations from the mean are $-0.15$; $+0.15$; $-0.05$ and $+0.05$ (the sum is $0$, which is a good check).
3. Squared deviations: $0.0225 + 0.0225 + 0.0025 + 0.0025 = 0.05$.
4. We divide by the degrees of freedom $n - 1 = 3$ and take the square root: $s = \sqrt{0.05/3} \approx 0.129\,\%$.
5. Answer: the mean water fraction is $5.35\,\%$ and the standard deviation approximately $0.13\,\%$.

### Example 2: CaO in cement with a confidence interval

We determine the mass fraction of CaO in cement five times: $63.2\,\%$; $63.5\,\%$; $63.1\,\%$; $63.4\,\%$ and $63.3\,\%$. Give the result with a 95% confidence interval and the correct number of significant figures.

**Podatki:** the five measurements ($n = 5$) above, probability $95\,\%$, $t = 2.776$ for $4$ degrees of freedom
**Iščemo:** confidence interval for the true value $\mu$

:::formula
$\mu = \bar x \pm \dfrac{t \cdot s}{\sqrt{n}}$
:::

**Rešitev:**

1. Mean: $\bar x = 316.5\,\% / 5 = 63.3\,\%$.
2. The deviations are $-0.1$; $+0.2$; $-0.2$; $+0.1$ and $0$. The sum of squares is $0.10$.
3. $s = \sqrt{0.10/4} \approx 0.158\,\%$ (we do not round yet, because we continue calculating).
4. Half-width: $\dfrac{2.776 \cdot 0.158}{\sqrt 5} \approx 0.196\,\%$.
5. We round the uncertainty to one significant figure, $0.2\,\%$; the mean already has one decimal place, which matches.
6. Answer: the mass fraction of CaO is $(63.3 \pm 0.2)\,\%$ at 95% confidence.

### Example 3 (exam level): checking a method on a reference material

A laboratory is introducing a new method for determining copper in soil and tests it on a certified reference material with the value $\mu_0 = 49.5\,\mathrm{mg/kg}$. Five determinations give $51.8$; $49.9$; $52.6$; $50.7$ and $51.5\,\mathrm{mg/kg}$. Give the result with a 95% confidence interval, judge whether the method has a systematic error, and calculate the smallest number of repeats needed for a half-width of the interval of at most $1.0\,\mathrm{mg/kg}$ (assume that $s$ does not change).

**Podatki:** the five measurements above ($n = 5$), $\mu_0 = 49.5\,\mathrm{mg/kg}$, $P = 95\,\%$; $t = 2.776$ ($n=5$), $2.571$ ($n=6$), $2.447$ ($n=7$); half-width $\le 1.0\,\mathrm{mg/kg}$
**Iščemo:** confidence interval, decision about a systematic error, smallest $n$

:::formula
$\mu = \bar x \pm \dfrac{t \cdot s}{\sqrt{n}}$, $\quad t_\mathrm{calc} = \dfrac{|\bar x - \mu_0|\sqrt n}{s}$
:::

**Rešitev:**

1. Mean: $\bar x = 256.5\,\mathrm{mg/kg} / 5 = 51.3\,\mathrm{mg/kg}$.
2. The deviations are $+0.5$; $-1.4$; $+1.3$; $-0.6$ and $+0.2$ (sum $0$). The sum of squares is $0.25 + 1.96 + 1.69 + 0.36 + 0.04 = 4.30$.
3. $s = \sqrt{4.30/4} \approx 1.037\,\mathrm{mg/kg}$, $\mathrm{RSD} \approx 2.0\,\%$.
4. Half-width: $\dfrac{2.776 \cdot 1.037}{\sqrt 5} \approx 1.29\,\mathrm{mg/kg}$, rounded $1.3$. The result is $(51.3 \pm 1.3)\,\mathrm{mg/kg}$, and the interval extends from $50.0$ to $52.6\,\mathrm{mg/kg}$.
5. The certified value $49.5$ lies outside the interval. The t-test says the same: $t_\mathrm{calc} = \dfrac{1.8 \cdot \sqrt 5}{1.037} \approx 3.88 > 2.776$. The difference is significant: the method gives systematically high results, by about $1.8\,\mathrm{mg/kg}$ ($3.6\,\%$).
6. A narrower interval: at $n = 6$ the half-width is $\dfrac{2.571 \cdot 1.037}{\sqrt 6} \approx 1.09\,\mathrm{mg/kg}$, still too much; at $n = 7$ it is $\dfrac{2.447 \cdot 1.037}{\sqrt 7} \approx 0.96\,\mathrm{mg/kg}$, which is suitable.
7. Answer: the copper content of the reference material is $(51.3 \pm 1.3)\,\mathrm{mg/kg}$; the method has a systematic error, and for a half-width of up to $1.0\,\mathrm{mg/kg}$ we need at least $7$ repeats. More repeats narrow the interval but do not eliminate the systematic error; we must first find its cause.

### Example 4: your turn

A brick has a mass of $3.482\,\mathrm{kg}$ and dimensions $0.250\,\mathrm{m} \times 0.120\,\mathrm{m} \times 0.065\,\mathrm{m}$. Calculate its density with the correct number of significant figures.

**Podatki:** $m = 3.482\,\mathrm{kg}$, $a = 0.250\,\mathrm{m}$, $b = 0.120\,\mathrm{m}$, $c = 0.065\,\mathrm{m}$
**Iščemo:** density $\rho$

:::formula
$\rho = \dfrac{m}{a \cdot b \cdot c}$
:::

**Rešitev:**

1. Volume: $V = 0.250 \cdot 0.120 \cdot 0.065\,\mathrm{m^3} = 0.00195\,\mathrm{m^3}$ (we do not round at this stage).
2. Count the significant figures: $3.482$ has four, $0.250$ and $0.120$ have three each, and $0.065$ only two.
3. Calculate $\rho$ and round it yourself, then check:

:::premisli
What is the density of the brick, written with the correct number of significant figures?
---
$\rho = 3.482\,\mathrm{kg} / 0.00195\,\mathrm{m^3} \approx 1786\,\mathrm{kg/m^3}$. The fewest significant figures (two) are in $0.065\,\mathrm{m}$, so we write $\rho \approx 1.8 \cdot 10^3\,\mathrm{kg/m^3}$.
:::

## Pogoste napake

- **“More measurements mean more errors.”** The errors of individual measurements partly cancel out in the mean. The spread of an individual measurement ($s$) stays the same, while the uncertainty of the mean ($s/\sqrt n$) falls. Correction: distinguish $s$ from the confidence interval.
- **“With more measurements $s$ decreases.”** The opposite mistake. The standard deviation describes the method, and by repeating we only estimate it more accurately. What becomes narrower is the confidence interval.
- **Dividing by $n$ instead of $n-1$.** This gives an $s$ that is too small and an overly optimistic result. With few measurements the difference is large. Correction: for a sample of measurements always $n-1$.
- **Forgetting $\sqrt n$ or $t$.** Anyone who writes $\bar x \pm s$ gives the spread of the measurements, not the confidence interval. Anyone who uses $1.96$ with three measurements gets an interval less than half as wide as it should be. Correction: $t$ from the table for $n - 1$ degrees of freedom.
- **All the digits from the calculator.** Writing $(20.4625 \pm 0.0796)\,\mathrm{mL}$ claims that we know the ten-thousandths, although even the hundredths digit is uncertain. Correction: the uncertainty to one significant figure, the mean to the same decimal place.

## Povzetek

- The mean $\bar x = \sum x_i / n$ is the best estimate of the true value.
- The standard deviation $s = \sqrt{\sum (x_i - \bar x)^2 / (n-1)}$ measures the spread of the individual measurements; $\mathrm{RSD} = s/\bar x \cdot 100\,\%$.
- Confidence interval: $\mu = \bar x \pm t s / \sqrt n$, with $t$ from the table for $n-1$ degrees of freedom (95 %: $n=3$: $4.303$; $n=5$: $2.776$).
- More measurements do not reduce $s$, but they narrow the confidence interval.
- Significant figures: leading zeros do not count; for $\pm$ decimal places, for $\cdot$ and $:$ significant figures; the uncertainty to 1 figure, the mean to the same place; round only at the end.
- t-test: $t_\mathrm{calc} = |\bar x - \mu_0|\sqrt n/s > t$ means a significant difference from the reference value (systematic error).

## Za izpit

You must be able to state:

- the precise definitions of the arithmetic mean, sample standard deviation, relative standard deviation and degrees of freedom;
- the proof that $\sum (x_i - \bar x) = 0$ and that $\sum (x_i - a)^2$ is smallest at $a = \bar x$;
- the theorem on the standard deviation of the mean $\sigma/\sqrt n$ with the condition of independence, and its proof;
- the confidence interval with all its conditions (independent, normally distributed measurements without systematic error), why $t$ and not $1.96$, and the connection with the t-test;
- the rules for significant figures and for writing a result with its uncertainty.

### Task 1

You check the acetic acid in vinegar by titration; according to the manufacturer's specification its mass concentration is $\gamma_0 = 90.5\,\mathrm{g/L}$. You dilute $25.00\,\mathrm{mL}$ of vinegar to $250.0\,\mathrm{mL}$ in a volumetric flask, then pipette out $25.00\,\mathrm{mL}$ of the diluted solution four times and titrate with NaOH with $c = 0.1000\,\mathrm{mol/L}$. The volumes used are $37.42$; $37.55$; $37.48$ and $37.39\,\mathrm{mL}$. $M(\mathrm{CH_3COOH}) = 60.05\,\mathrm{g/mol}$, $t = 3.182$ for $3$ degrees of freedom (95 %). (a) Give the mass concentration of acetic acid in the vinegar with a 95% confidence interval. (b) Does the result differ significantly from the specification? (c) What is the smallest difference from the specification that you could still detect with four titrations at this precision?

**Rešitev:**

1. The reaction $\mathrm{CH_3COOH + NaOH \to CH_3COONa + H_2O}$ proceeds in the ratio $1 : 1$, so the aliquot contains $n = c\,V$.
2. An aliquot of $25.00\,\mathrm{mL}$ of the tenfold diluted vinegar contains the acid from $2.500\,\mathrm{mL}$ of vinegar. Therefore $\gamma = \dfrac{0.1000 \cdot V \cdot 10^{-3} \cdot 60.05}{2.500 \cdot 10^{-3}}\,\mathrm{g/L} = 2.402\,\mathrm{g\,L^{-1}\,mL^{-1}} \cdot V$.
3. Mean volume used: $\bar V = 149.84\,\mathrm{mL}/4 = 37.46\,\mathrm{mL}$. Deviations: $-0.04$; $+0.09$; $+0.02$; $-0.07$. Sum of squares $0.0150\,\mathrm{mL^2}$, $s_V = \sqrt{0.0150/3} \approx 0.0707\,\mathrm{mL}$.
4. Because $\gamma$ is proportional to $V$, the mean and the standard deviation are multiplied by the same factor: $\bar\gamma = 2.402 \cdot 37.46 \approx 89.98\,\mathrm{g/L}$, $s_\gamma = 2.402 \cdot 0.0707 \approx 0.170\,\mathrm{g/L}$.
5. Half-width: $\dfrac{3.182 \cdot 0.170}{\sqrt 4} \approx 0.27\,\mathrm{g/L}$, rounded $0.3$; the result for (a) is $\gamma = (90.0 \pm 0.3)\,\mathrm{g/L}$.
6. (b) $t_\mathrm{calc} = \dfrac{|89.98 - 90.5| \cdot \sqrt 4}{0.170} \approx 6.1 > 3.182$, so the difference is significant; the vinegar contains less acid than the specification states.
7. (c) The smallest detectable difference is exactly the half-width of the interval, $ts/\sqrt n \approx 0.27\,\mathrm{g/L}$.
8. Answer: $\gamma = (90.0 \pm 0.3)\,\mathrm{g/L}$; it differs significantly from the specification $90.5\,\mathrm{g/L}$; we can detect differences greater than about $0.3\,\mathrm{g/L}$.

### Task 2

Let $x_1, \dots, x_n$ be independent measurements of the same quantity, each with standard deviation $\sigma$. (a) Prove that the standard deviation of the mean is $\sigma/\sqrt n$. (b) State precisely the conditions under which the true value lies in the interval $\bar x \pm ts/\sqrt n$ with 95% probability, and explain why we use $t$ and not $1.96$. (c) Explain whether, for the same $s$, the interval narrows to half if we make $16$ measurements ($t = 2.131$) instead of $4$ ($t = 3.182$).

**Rešitev:**

1. For independent quantities the variance of the sum equals the sum of the variances, so $\sum x_i$ has variance $n\sigma^2$.
2. For a constant $k$, the variance of $kX$ is $k^2$ times larger. With $k = 1/n$ we obtain the variance of the mean $n\sigma^2/n^2 = \sigma^2/n$, i.e. $\sigma_{\bar x} = \sigma/\sqrt n$.
3. Conditions: the measurements are independent and normally distributed about the true value $\mu$ (there is no systematic error), and $\bar x$ and $s$ are calculated from the same $n$ measurements.
4. We do not know $\sigma$ and replace it with the estimate $s$, which is itself uncertain when there are few measurements. The quantity $(\bar x - \mu)\sqrt n/s$ therefore follows Student's distribution with $n-1$ degrees of freedom, which has broader tails than the normal distribution; $t > 1.96$, and it approaches $1.96$ only at large $n$.
5. Ratio of the half-widths: $\dfrac{2.131/\sqrt{16}}{3.182/\sqrt 4} = \dfrac{0.533}{1.591} \approx 0.335$.
6. Answer: $\sigma_{\bar x} = \sigma/\sqrt n$; the interval does not narrow merely to half (that would be the effect of $\sqrt n$ alone), but to approximately a third, because $t$ also decreases.

## Drugače: Korak za korakom s številkami

The procedure for any series of repeated measurements, using the example of three thicknesses of a ceramic tile, $8.1$; $8.3$ and $8.2\,\mathrm{mm}$:

1. Add up and divide: $\bar x = 24.6 / 3 = 8.2\,\mathrm{mm}$.
2. Deviations: $-0.1$; $+0.1$; $0$. Check: the sum is $0$.
3. Squares: $0.01 + 0.01 + 0 = 0.02$.
4. Divide by $n - 1 = 2$ and take the square root: $s = \sqrt{0.01} = 0.1\,\mathrm{mm}$.
5. From the table: $t = 4.303$ for $2$ degrees of freedom.
6. Half-width: $4.303 \cdot 0.1 / \sqrt 3 \approx 0.25\,\mathrm{mm}$.
7. Round: $0.2\,\mathrm{mm}$ (one significant figure); the mean to one decimal place.
8. Write down: the thickness is $(8.2 \pm 0.2)\,\mathrm{mm}$ at 95% confidence.

## Drugače: Kot zgodba

Three bricklayers are building the same wall, and each measures the height of a course of bricks in his own way.

The first measures once and says: “Exactly $75\,\mathrm{mm}$.” Nobody knows whether he was lucky or not, because he says nothing about the spread.

The second measures five times, gets $74$, $76$, $75$, $73$ and $77\,\mathrm{mm}$, and takes fright: “Different every time, something is wrong.” Nothing is wrong. This is the spread of his measuring, about $1.6\,\mathrm{mm}$. The mean of $75\,\mathrm{mm}$ is more reliable than any individual measurement.

The third measures ten times. His measurements are spread just as much as the second bricklayer's, since he has the same tape and the same hands. But when he calculates the confidence interval, it is almost half as wide. The boss therefore trusts the third: not because he measures better, but because he knows how far he can trust his mean.

In the report all three write only as many digits as they can justify. Anyone who writes $75.2834\,\mathrm{mm}$ only tells you how long the calculator display is.

## Drugače: Uporaba v stroki

**Method validation.** Before introducing a new method, a laboratory measures its repeatability (the RSD of successive determinations of the same sample) and its trueness with a t-test on a certified reference material, as in Example 3.

**Analytical report.** Accredited laboratories (SIST EN ISO/IEC 17025) give the result with its measurement uncertainty, e.g. $(12.4 \pm 0.3)\,\mathrm{mg/L}$. Whether water exceeds a limit value is judged with respect to this interval, not the bare mean.

**Control charts.** In the production of cement or medicines a control sample is analysed every day and the result is entered in a Shewhart chart with warning limits $\bar x \pm 2s$ and action limits $\bar x \pm 3s$. A point outside an action limit means that the process has changed.

## Preveri se

? Which statement about the standard deviation $s$ of a series of measurements is correct?
- As the number of measurements increases, $s$ always falls towards zero.
~ It is the confidence interval that falls (because of $\sqrt n$ and the smaller $t$), whereas $s$ describes the spread of the method and stays approximately the same.
+ $s$ describes the spread of the individual measurements about the mean and is a property of the method.
- $s$ is the average of the deviations from the arithmetic mean.
~ The average of the deviations is always $0$, because the positive and negative ones cancel out; that is why we square the deviations.
> The standard deviation measures how far the individual measurements are from the mean. With more measurements we estimate it more accurately, but we do not reduce it.

? You measure the mass of a sample three times: $10.1\,\mathrm{g}$; $10.3\,\mathrm{g}$; $10.2\,\mathrm{g}$. What is the standard deviation $s$?
- $0.08\,\mathrm{g}$
~ You get this if you divide the sum of squares by $n = 3$ instead of $n - 1 = 2$.
+ $0.1\,\mathrm{g}$
- $0.2\,\mathrm{g}$
~ This is the range (the largest minus the smallest measurement), not the standard deviation.
- $0.06\,\mathrm{g}$
~ This is $s/\sqrt n$, the standard deviation of the mean, not of the individual measurements.
> $\bar x = 10.2\,\mathrm{g}$, the sum of the squared deviations is $0.02\,\mathrm{g^2}$, $s = \sqrt{0.02/2}\,\mathrm{g} = 0.1\,\mathrm{g}$.

? For four titrations a fellow student obtained $\bar x = 20.4625\,\mathrm{mL}$ and $s = 0.05\,\mathrm{mL}$ and wrote: $\mu = (20.4625 \pm 0.0796)\,\mathrm{mL}$, with $t = 3.182$. Where is the mistake?
- She should have used $t = 1.96$.
~ $1.96$ applies only to a very large number of measurements. For four measurements the correct value is $t = 3.182$ for $3$ degrees of freedom.
- She should have divided by $n$, not by $\sqrt n$.
~ The standard deviation of the mean is $s/\sqrt n$; dividing by $n$ would give an interval that is too narrow.
+ The calculation is correct, but she wrote too many digits: the correct form is $(20.46 \pm 0.08)\,\mathrm{mL}$.
> $3.182 \cdot 0.05 / \sqrt 4 \approx 0.0796\,\mathrm{mL}$, which we round to one significant figure, $0.08\,\mathrm{mL}$. We round the mean to the same decimal place: $20.46\,\mathrm{mL}$.

? Two bricklayers measure with the same $s = 2\,\mathrm{mm}$. The first measures $4$ times ($t = 3.182$), the second $16$ times ($t = 2.131$). How do their 95% confidence intervals compare?
- They are equal because they have the same $s$.
~ The same $s$ means the same spread of the measurements; the interval also depends on $n$ and $t$.
- The second has an interval exactly half as wide, because $\sqrt{16/4} = 2$.
~ You forgot that the factor $t$ also decreases, so the difference is greater than twofold.
+ The second has an interval approximately three times narrower.
> First: $3.182 \cdot 2 / 2 \approx 3.2\,\mathrm{mm}$; second: $2.131 \cdot 2 / 4 \approx 1.1\,\mathrm{mm}$. It narrows because of $\sqrt n$ and because of the smaller $t$.

? A joiner adds the lengths of two battens: $1.25\,\mathrm{m}$ (measured to the nearest centimetre) and $0.3\,\mathrm{m}$ (estimated to the nearest decimetre). How does he write the total length?
- $1.55\,\mathrm{m}$
~ In addition what counts is the smallest number of decimal places; the second batten is known only to a tenth of a metre.
+ $1.6\,\mathrm{m}$
- $2\,\mathrm{m}$
~ This is rounded too coarsely; we do know the tenths of a metre.
- $1.550\,\mathrm{m}$
~ The added zero would mean that we know the millimetres, which we do not.
> $1.25 + 0.3 = 1.55$, and we round the result to one decimal place (like $0.3$): $1.6\,\mathrm{m}$.

:::simboli
x | measured value | | mm
\bar{x} | mean of the measurements (arithmetic mean) | \bar x = \dfrac{\sum x_i}{n} | mm
x_i | i-th measurement | | mm
i | index of the measurement | | – | from 1 to n
n | number of measurements | | – | in Task 1 also the amount of acid (mol)
s | sample standard deviation | s = \sqrt{\dfrac{\sum (x_i - \bar x)^2}{n-1}} | mm | spread of the measurements about the mean
\mu | true value | \mu = \bar x \pm \dfrac{t \cdot s}{\sqrt{n}} | mm | confidence interval, usually 95 %
t | Student's factor | | – | depends on n and the chosen probability
\rho | density of the brick | \rho = \dfrac{m}{a \cdot b \cdot c} | kg/m^3
m | mass of the brick | | kg
a | length of the brick | | m | in the claim about the mean, an arbitrary number
b | width of the brick | | m
c | height of the brick | | m | in Task 1 the concentration of NaOH (mol/L)
:::
