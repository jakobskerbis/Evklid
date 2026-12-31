---
izvirnik: 59ef379d395c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Until the mid-1970s, times in the 100 m sprint were measured by hand. Several timekeepers with stopwatches stood at the finish. For the same runner they often stopped their watches at different times, so the result was rounded to a tenth of a second.

When electronic timing was introduced, a second problem came to light. Hand times were not only scattered, they were also, as a rule, *too short*. The timekeeper started the stopwatch only on seeing the flash of the pistol, but often stopped it slightly too early, anticipating the runner's arrival. Since 1977 the world athletics federation has recognised sprint records only with electronic timing.

This story hides both concepts that everyone who measures needs: the **spread** of repeated measurements and the **systematic offset** of the whole instrument. Metrology laboratories had a similar problem: each measured the same quantity in its own way and they reported the uncertainty in different ways. That is why the international *Guide to the Expression of Uncertainty in Measurement* (GUM) was published in 1993. Today, measurements of noise, dust and the thermal environment in the workplace are also reported according to it.

There, the evaluation of uncertainty is decisive. A noise level of $84\,\mathrm{dB}$ or $86\,\mathrm{dB}$ decides whether the upper action value of $85\,\mathrm{dB}$ is exceeded and the employer has to carry out a programme of technical and organisational measures. A result without an uncertainty is therefore of no use.

## Razlaga

**1. A cloud of measurements on the number line.** A coach times the same recording of a run five times with a hand-held stopwatch. The results are $11.32$, $11.18$, $11.25$, $11.41$ and $11.24\,\mathrm{s}$. Let us plot them on a number line (one tick is $0.01\,\mathrm{s}$):

:::risba premica
opis: A number line of the time t in seconds from 11.1 to 11.5. It shows five measurements: 11.18, 11.24, 11.25, 11.32 and 11.41. The mean 11.28 is marked separately. The band mean ± s runs from 11.19 to 11.37; three measurements lie in it, while 11.18 and 11.41 lie outside it.
od: 11,1
do: 11,5
korak: 0,01
oznake: 0,1
točka: 11,18
točka: 11,24
točka: 11,25
točka: 11,32
točka: 11,41
točka: 11,28 | mean 11.28 | prazna
interval: 11,19 .. 11,37
podnapis: The thick line is the band mean ± s from 11.19 to 11.37 s; the ticks are 0.01 s apart.
:::

The points form a cloud. Its centre is the **mean** $\bar{x}$, and its width is the **spread**. The spread is measured by the **standard deviation** $s$: approximately two thirds of the measurements lie within the band $\bar{x} \pm s$.

**2. Repeatability.** If the same operator repeats a measurement with the same instrument and the same procedure within a short time, the spread is a measure of **repeatability**. A narrower cloud means better repeatability. When the measurements are repeated by other operators, with other instruments or on another day, we speak of **reproducibility**. The spread is then usually larger.

The mean of several measurements is more reliable than a single one. A theorem states this precisely.

**Theorem (uncertainty of the mean).** Let $X_1, \dots, X_n$ be independent random variables with the same expected value $\mu$ and the same variance $\sigma^2$. Then the mean $\bar{X}$ has expected value $\mu$ and standard deviation $\sigma/\sqrt{n}$.

*Proof.* The expected value is linear: $E(\bar{X}) = \frac{1}{n}\sum E(X_i) = \mu$. The variances of independent variables add, and a constant comes out of the variance squared: $D(\bar{X}) = \frac{1}{n^2}\sum D(X_i) = \frac{\sigma^2}{n}$. We take the square root. ∎

Since we do not know $\sigma$, we estimate it by $s$ (the formula is in point 6). The denominator $n - 1$ there corrects for the fact that we calculated $\bar{x}$ from the same data; in this way $s^2$ hits $\sigma^2$ on average (it is an unbiased estimator). The uncertainty of the mean is therefore $s/\sqrt{n}$. The condition of independence is essential: an offset common to all the measurements is not reduced by averaging.

:::premisli
The coach wants to halve the uncertainty of the mean. How many measurements are needed instead of 5, and what happens to the width of the cloud $s$?
---
The width of the cloud stays approximately the same, since it is a property of the stopwatch and of the coach's hand. The uncertainty of the mean, however, is divided by $\sqrt{n}$, so with 20 measurements it is approximately half of what it is with 5: four times as many measurements for half the uncertainty.
:::

**3. Calibration shifts the whole cloud.** Repetition does not show whether the cloud is in the right place. A stopwatch that is always $0.1\,\mathrm{s}$ late gives a nice narrow cloud, but an offset one. Such a constant offset is a **systematic error**: the part of the measurement error (the difference between the measured and the true value) that stays the same or varies predictably in repeated measurements. The part that varies unpredictably from one measurement to the next is the **random error**.

A systematic error is revealed only by **calibration**: comparing the instrument with a **measurement standard**, that is, a source with a known value and a known uncertainty. For example, we connect a sound level meter to an acoustic calibrator that produces a level of $94.0\,\mathrm{dB}$. If the meter shows $94.4\,\mathrm{dB}$, its cloud sits $0.4\,\mathrm{dB}$ to the right of the true value. The **correction** is the difference between the reference and the reading, here $-0.4\,\mathrm{dB}$. We add it to all subsequent readings.

:::premisli
A stopwatch is always $0.1\,\mathrm{s}$ late. The coach makes a hundred measurements instead of five. Is the mean now closer to the true time?
---
No. Repetitions reduce the uncertainty of the mean, but they all carry the same offset. The mean is now determined very precisely, but it is still off by $0.1\,\mathrm{s}$. You see the offset only when you compare the instrument with a known value.
:::

**4. Two routes to the uncertainty.** The **standard uncertainty** $u(x)$ is the uncertainty of the result $x$ expressed as the standard deviation of the distribution of values that can still be attributed to the quantity. A contribution evaluated from the spread of repeated measurements is a **Type A evaluation**. A contribution from other information, for example a calibration certificate, the manufacturer's tolerance or the resolution of the display, is a **Type B evaluation**. When only a limit $\pm a$ is known, within which every value is equally likely (a **rectangular** or uniform distribution), the standard uncertainty is $a/\sqrt{3}$.

*Derivation.* Let $X$ be uniformly distributed on $[\mu - a, \mu + a]$; the density there is $1/(2a)$. With $t = x - \mu$ we have $D(X) = \int_{-a}^{a} \frac{t^2}{2a}\,\mathrm{d}t = \frac{1}{2a} \cdot \frac{2a^3}{3} = \frac{a^2}{3}$, so $u = a/\sqrt{3}$. A display resolution $\delta$ gives the limit $a = \delta/2$ and the contribution $\delta/(2\sqrt{3})$.

**5. The uncertainty budget.** We collect all the contributions in a table called the **uncertainty budget**. The values are from the noise measurement in Example 3:

| source | type | $u$ [dB] |
|---|---|---|
| repeatability | A | $0.33$ |
| calibrator | B | $0.17$ |
| instrument | B | $0.70$ |

Independent contributions are not added directly: we add their squares and take the square root of the sum. A large contribution therefore dominates, and small ones have almost no effect. We obtain the **combined standard uncertainty** $u_c$. The general rule is the law of propagation of uncertainty.

**Theorem (law of propagation of uncertainty).** Let the result be $y = f(x_1, \dots, x_N)$, where $f$ is differentiable, the input quantities $x_i$ are mutually independent and their uncertainties $u(x_i)$ are so small that $f$ is approximately linear in this region. Then, in the linear approximation, $u_c^2(y) = \sum_i c_i^2\, u^2(x_i)$ with the sensitivity coefficients $c_i = \partial f / \partial x_i$ calculated at the point of the best estimates of the inputs.

*Proof.* The first-order Taylor expansion gives $y - y_0 \approx \sum_i c_i (x_i - x_{i,0})$, that is, a linear combination of independent random variables. For such a combination $D\big(\sum c_i X_i\big) = \sum c_i^2 D(X_i)$, because the covariances are equal to 0. ∎

For a sum of corrections all $c_i = 1$, so we add the squares. For a product or quotient, for example $y = x_1/(x_2 x_3)$, we have $c_1 = y/x_1$, $c_2 = -y/x_2$, $c_3 = -y/x_3$. When we divide the equation by $y^2$, it is the squares of the **relative** uncertainties that add: $(u_c/y)^2 = \sum (u_i/x_i)^2$. If the inputs $x_i$ and $x_j$ are not independent, we get for each such pair ($i < j$) an additional term $2 c_i c_j\, r_{ij}\, u_i u_j$ with the correlation coefficient $r_{ij}$.

We multiply the combined uncertainty by the **coverage factor** $k$, usually $k = 2$, and obtain the **expanded uncertainty** $U$. The interval $\bar{x} \pm U$ covers the true value with a probability of approximately $95\,\%$ if the distribution of the result is approximately normal and the estimate $u_c$ is based on enough data.

**6. Symbols at the end.** We write all the pictures above as equations:

$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$

$$s = \sqrt{\frac{\sum (x_i - \bar{x})^2}{n - 1}}$$

$$u_A = \frac{s}{\sqrt{n}} \qquad u_B = \frac{a}{\sqrt{3}}$$

$$u_c = \sqrt{u_1^2 + u_2^2 + u_3^2}$$

$$u_c^2(y) = \sum_i c_i^2\, u^2(x_i)$$

$$U = k \cdot u_c$$

**7. The measurement report.** A result without context cannot be verified. The report therefore contains:

- the measured quantity, place, date and conditions (work process, temperature, duration),
- the instrument, its serial number, the date of calibration and the correction used,
- the procedure or standard and the number of repetitions,
- the result in the form $\bar{x} \pm U$ with a unit and with $k$ stated,
- a comparison with the limit value that takes the uncertainty into account.

We round $U$ to one or two significant figures, and the result to the same decimal place as $U$.

## Rešeni primeri

### Example 1: repeatability of a hand-held stopwatch

A coach measures the time of the same recorded run five times: $11.32$, $11.18$, $11.25$, $11.41$ and $11.24\,\mathrm{s}$. Determine the mean, the standard deviation and the uncertainty of the mean.

**Podatki:** $n = 5$, $x_i$: $11.32$, $11.18$, $11.25$, $11.41$, $11.24\,\mathrm{s}$
**Iščemo:** $\bar{x}$, $s$ and $u_A$

:::formula
$\bar{x} = \dfrac{\sum x_i}{n}$, $\quad s = \sqrt{\dfrac{\sum (x_i - \bar{x})^2}{n - 1}}$, $\quad u_A = \dfrac{s}{\sqrt{n}}$
:::

**Rešitev:**

1. The sum is $56.40\,\mathrm{s}$, so $\bar{x} = 56.40 / 5 = 11.28\,\mathrm{s}$.
2. The deviations from the mean are $0.04$, $-0.10$, $-0.03$, $0.13$ and $-0.04\,\mathrm{s}$. Their squares add up to $0.031\,\mathrm{s^2}$.
3. We divide by $n - 1 = 4$, because we calculated the mean from the same data: $s = \sqrt{0.031 / 4} \approx 0.088\,\mathrm{s}$.
4. Uncertainty of the mean: $u_A = 0.088 / \sqrt{5} \approx 0.039\,\mathrm{s}$.
5. Answer: the mean time is $11.28\,\mathrm{s}$, the spread of a single measurement is approximately $0.09\,\mathrm{s}$, and the standard uncertainty of the mean is approximately $0.04\,\mathrm{s}$.

### Example 2: a correction from calibration

Before a noise measurement we connect the sound level meter to a calibrator with a level of $94.0\,\mathrm{dB}$. The meter shows $94.4\,\mathrm{dB}$. At the workplace we then read $87.6\,\mathrm{dB}$. The manufacturer states a tolerance of $\pm 0.3\,\mathrm{dB}$ for the calibrator. Determine the corrected level and the calibrator's contribution to the uncertainty.

**Podatki:** $L_\mathrm{ref} = 94.0\,\mathrm{dB}$, $L_\mathrm{cal} = 94.4\,\mathrm{dB}$, $L_\mathrm{read} = 87.6\,\mathrm{dB}$, $a = 0.3\,\mathrm{dB}$
**Iščemo:** the correction $K$, the corrected level $L$ and $u_B$

:::formula
$K = L_\mathrm{ref} - L_\mathrm{cal}$, $\quad L = L_\mathrm{read} + K$, $\quad u_B = \dfrac{a}{\sqrt{3}}$
:::

**Rešitev:**

1. Correction: $K = 94.0 - 94.4 = -0.4\,\mathrm{dB}$. The meter reads too high, so the correction is negative.
2. Corrected level: $L = 87.6 - 0.4 = 87.2\,\mathrm{dB}$.
3. The tolerance gives only a limit, so we use the rectangular distribution: $u_B = 0.3 / \sqrt{3} \approx 0.17\,\mathrm{dB}$.
4. Answer: the corrected level is $87.2\,\mathrm{dB}$, and the calibrator contributes a standard uncertainty of approximately $0.17\,\mathrm{dB}$.

### Example 3: from the budget to the report

At a workplace beside a press we make six measurements of the noise level. After the correction the mean is $83.9\,\mathrm{dB}$ and the standard deviation is $0.8\,\mathrm{dB}$. The calibrator has a tolerance of $\pm 0.3\,\mathrm{dB}$ (rectangular distribution), and the instrument itself contributes a standard uncertainty of $0.70\,\mathrm{dB}$. (a) Write down the result for the report ($k = 2$). (b) Can we claim that the noise is below the upper action value of $85\,\mathrm{dB}$? Up to what mean could we claim this with the same uncertainty? (c) What is the largest standard uncertainty the instrument could have for us to be able to confirm compliance at the measured mean?

**Podatki:** $n = 6$, $\bar{x} = 83.9\,\mathrm{dB}$, $s = 0.8\,\mathrm{dB}$, $a_\mathrm{cal} = 0.3\,\mathrm{dB}$, $u_\mathrm{m} = 0.70\,\mathrm{dB}$, $k = 2$, action value $85\,\mathrm{dB}$
**Iščemo:** $\bar{x} \pm U$, the decision, the largest permissible mean and the largest $u_\mathrm{m}$

:::formula
$u_A = \dfrac{s}{\sqrt{n}}$, $\quad u_\mathrm{cal} = \dfrac{a_\mathrm{cal}}{\sqrt{3}}$

$u_c = \sqrt{u_A^2 + u_\mathrm{cal}^2 + u_\mathrm{m}^2}$, $\quad U = k \cdot u_c$
:::

**Rešitev:**

1. Type A: $u_A = 0.8 / \sqrt{6} \approx 0.33\,\mathrm{dB}$. Type B for the calibrator: $u_\mathrm{cal} = 0.3 / \sqrt{3} \approx 0.17\,\mathrm{dB}$.
2. Combined uncertainty (all the corrections are added, so $c_i = 1$): $u_c = \sqrt{0.33^2 + 0.17^2 + 0.70^2} \approx 0.79\,\mathrm{dB}$. The instrument dominates.
3. Expanded: $U = 2 \cdot 0.79 = 1.58\,\mathrm{dB}$, rounded to $1.6\,\mathrm{dB}$.
4. In the report we write $L = (83.9 \pm 1.6)\,\mathrm{dB}$, $k = 2$. The interval runs from $82.3$ to $85.5\,\mathrm{dB}$.
5. The interval contains $85\,\mathrm{dB}$, so we cannot claim that the noise is below the action value.
6. The upper end of the interval must lie below the limit: $\bar{x} + 1.6 < 85$, so $\bar{x} < 85 - 1.6 = 83.4\,\mathrm{dB}$.
7. At $\bar{x} = 83.9\,\mathrm{dB}$ we must have $U < 85 - 83.9 = 1.1\,\mathrm{dB}$, so $u_c < 1.1 / 2 = 0.55\,\mathrm{dB}$.
8. From $u_A^2 + u_\mathrm{cal}^2 + u_\mathrm{m}^2 < 0.55^2$ it follows that $u_\mathrm{m} < \sqrt{0.55^2 - 0.33^2 - 0.17^2} \approx 0.41\,\mathrm{dB}$.
9. Answer: the result is $(83.9 \pm 1.6)\,\mathrm{dB}$, $k = 2$; compliance with the action value cannot be confirmed. We could confirm it with a mean below $83.4\,\mathrm{dB}$, or with an instrument whose standard uncertainty is below approximately $0.41\,\mathrm{dB}$.

:::premisli
Would we confirm compliance if we made 12 measurements instead of 6?
---
No. $u_A = 0.8/\sqrt{12} \approx 0.23\,\mathrm{dB}$, $u_c = \sqrt{0.23^2 + 0.17^2 + 0.70^2} \approx 0.76\,\mathrm{dB}$ and $U \approx 1.5\,\mathrm{dB}$. The interval still reaches up to $85.4\,\mathrm{dB}$, because it is the instrument that dominates, not the repeatability.
:::

## Pogoste napake

- **“More repetitions remove every error.”** Repetitions reduce only the random part. An offset instrument remains offset, so it has to be calibrated and the correction has to be applied.
- **The standard deviation instead of the uncertainty of the mean.** Anyone who simply takes $s$ as the uncertainty of the mean forgets that the mean is more reliable than a single measurement. The correct expression is $u_A = s/\sqrt{n}$. The reverse also holds: $u_A$ is not the spread of the individual measurements.
- **Adding directly.** $0.33 + 0.17 + 0.70 = 1.20\,\mathrm{dB}$ overestimates the uncertainty, since independent contributions rarely all point in the same direction at once. We add the squares and take the square root.
- **Tolerance as a standard uncertainty.** The limit $\pm a$ is not a standard uncertainty. For a uniform distribution we divide it by $\sqrt{3}$.
- **Deciding by the mean alone.** The mean $83.9\,\mathrm{dB}$ is below $85\,\mathrm{dB}$, but the interval $\pm U$ crosses the limit. The report must say so.

## Povzetek

- Repeatability describes the spread of measurements under the same conditions; it is measured by the standard deviation $s$, and the uncertainty of the mean is $u_A = s/\sqrt{n}$.
- Calibration reveals a systematic offset by comparison with a measurement standard; the correction $K$ = reference − reading.
- Type A from repetitions, Type B from a calibration certificate, tolerance or resolution ($a/\sqrt{3}$).
- Independent contributions are added in squares: $u_c = \sqrt{\sum u_i^2}$; the expanded uncertainty is $U = k \cdot u_c$, usually $k = 2$.
- The report states the instrument and its calibration, the procedure, the conditions, the result $\bar{x} \pm U$ with $k$ and a comparison with the limit value that takes $U$ into account.

## Za izpit

You must be able to give:

- precise definitions: standard uncertainty, Type A and Type B evaluation, repeatability and reproducibility, systematic and random error, correction, combined and expanded uncertainty with the coverage factor;
- the theorem on the uncertainty of the mean with its conditions (independence, equal variance) and the proof that the standard deviation of the mean is $\sigma/\sqrt{n}$;
- the derivation of $u = a/\sqrt{3}$ for the rectangular distribution and the contribution of the resolution $\delta/(2\sqrt{3})$;
- the law of propagation of uncertainty with its conditions (independent inputs, linear approximation), its proof, the special cases of a sum and a product, and the term for correlated inputs;
- when the interval $\bar{x} \pm 2u_c$ means approximately $95\,\%$, and how we use it to decide on compliance with a limit value.

### Task 1

A personal dust sampler runs for $480\,\mathrm{min}$ at a flow rate of $2.0\,\mathrm{L/min}$. The manufacturer states a tolerance of $\pm 5\,\%$ for the flow rate (rectangular distribution); we neglect the uncertainty of the time. The mass of dust on the filter is the mean of four repeated determinations, $2.40\,\mathrm{mg}$, and their standard deviation is $0.10\,\mathrm{mg}$. (a) Derive the formula for the relative uncertainty of the concentration $c = m/(qt)$ and write down the result with $k = 2$. (b) Is the limit value $3.0\,\mathrm{mg/m^3}$ (given in the task) reliably met? (c) What is the largest tolerance of the flow rate $\pm p$ for which the relative expanded uncertainty does not exceed $5\,\%$?

**Rešitev:**

1. Volume of air: $V = qt = 2.0 \cdot 480 = 960\,\mathrm{L} = 0.960\,\mathrm{m^3}$, concentration $c = 2.40 / 0.960 = 2.50\,\mathrm{mg/m^3}$.
2. The sensitivity coefficients are $\partial c/\partial m = 1/(qt) = c/m$ and $\partial c/\partial q = -m/(q^2 t) = -c/q$. Since $m$ and $q$ are independent, the law of propagation gives $\big(u(c)/c\big)^2 = \big(u(m)/m\big)^2 + \big(u(q)/q\big)^2$.
3. Type A for the mass: $u(m) = 0.10 / \sqrt{4} = 0.05\,\mathrm{mg}$, in relative terms $0.05 / 2.40 \approx 0.021$.
4. Type B for the flow rate: $u(q)/q = 0.05 / \sqrt{3} \approx 0.029$.
5. $u(c)/c = \sqrt{0.021^2 + 0.029^2} \approx 0.036$, so $u(c) = 0.036 \cdot 2.50 = 0.09\,\mathrm{mg/m^3}$ and $U = 2 \cdot 0.09 = 0.18\,\mathrm{mg/m^3}$.
6. The result is $(2.50 \pm 0.18)\,\mathrm{mg/m^3}$, $k = 2$. The interval reaches up to $2.68\,\mathrm{mg/m^3}$, which is below $3.0\,\mathrm{mg/m^3}$, so the limit value is reliably met.
7. For (c): $U/c \le 0.05$ means $u(c)/c \le 0.025$, so $u(q)/q \le \sqrt{0.025^2 - 0.021^2} \approx 0.0136$.
8. For the rectangular distribution $p = \sqrt{3} \cdot 0.0136 \approx 0.024$.
9. Answer: the concentration is $(2.50 \pm 0.18)\,\mathrm{mg/m^3}$ and is reliably below the limit; for a relative $U$ of up to $5\,\%$ we would need a pump with a flow-rate tolerance of at most approximately $\pm 2.4\,\%$.

### Task 2

State precisely the theorem on the uncertainty of the mean and prove it. Then justify whether in Example 3 the uncertainty of the result can be made arbitrarily small by repeating the measurements.

**Rešitev:**

1. Theorem: let $X_1, \dots, X_n$ be independent with the same expected value $\mu$ and variance $\sigma^2$; then $E(\bar{X}) = \mu$ and the standard deviation of $\bar{X}$ is $\sigma/\sqrt{n}$.
2. Proof: $E(\bar{X}) = \frac{1}{n} \sum E(X_i) = \mu$ by linearity. By independence $D\big(\sum X_i\big) = n\sigma^2$, so $D(\bar{X}) = n\sigma^2/n^2 = \sigma^2/n$.
3. As $n$ increases, $u_A = s/\sqrt{n}$ tends to 0, because $s$ stays approximately the same.
4. The Type B contributions (calibrator and instrument) do not depend on $n$: $u_c \ge \sqrt{0.17^2 + 0.70^2} \approx 0.72\,\mathrm{dB}$, so $U \ge 2 \cdot 0.72 = 1.44\,\mathrm{dB}$.
5. Answer: no. Repetition reduces only the random part; the uncertainty remains at least approximately $1.4\,\mathrm{dB}$, and we can reduce it only with a more accurate instrument and calibrator.

### Task 3

We measure the noise level beside a machine before a sound barrier is installed ($92.3\,\mathrm{dB}$) and after it ($84.1\,\mathrm{dB}$), with the same instrument on the same day. Each level has a Type A uncertainty of $0.20\,\mathrm{dB}$, and the instrument contributes $0.70\,\mathrm{dB}$; assume that its offset is the same at both levels. Justify whether the uncertainty of the difference $\Delta L$ is equal to $\sqrt{2\,(0.20^2 + 0.70^2)}$, and write down $\Delta L \pm U$ ($k = 2$).

**Rešitev:**

1. Model: $L_i = L_{i,\mathrm{true}} + \delta + e_i$, where $\delta$ is the common offset of the instrument, while $e_1$ and $e_2$ are independent random parts.
2. Difference: $\Delta L = L_1 - L_2 = (L_{1,\mathrm{true}} - L_{2,\mathrm{true}}) + e_1 - e_2$; the offset $\delta$ cancels out. With the extension of the law to correlated inputs: the instrument's contributions are perfectly correlated ($r = 1$, $c_1 = 1$, $c_2 = -1$), so the term $2 \cdot 1 \cdot (-1) \cdot 0.70 \cdot 0.70 = -0.98$ cancels $0.70^2 + 0.70^2$.
3. What remains is $u(\Delta L) = \sqrt{0.20^2 + 0.20^2} \approx 0.28\,\mathrm{dB}$ and $U = 2 \cdot 0.28 = 0.56 \approx 0.6\,\mathrm{dB}$.
4. $\Delta L = 92.3 - 84.1 = 8.2\,\mathrm{dB}$.
5. The proposed formula gives $\sqrt{2\,(0.20^2 + 0.70^2)} \approx 1.03\,\mathrm{dB}$ and $U \approx 2.1\,\mathrm{dB}$, which is wrong, because the inputs are not independent.
6. Answer: no; the barrier lowers the noise by $(8.2 \pm 0.6)\,\mathrm{dB}$, $k = 2$.

## Drugače: Z analogijo

Imagine a game of darts. Each dart is one measurement, and the centre of the board is the true value.

- Darts close together, but in the top left corner: good repeatability, a large systematic offset. The player has a steady hand but aims off. What helps is a “calibration” of the aim.
- Darts scattered all over the board, but around the centre: poor repeatability, no offset. The mean of all the darts is close to the centre, but you need many throws for that.
- Darts close together in the middle: this is the goal of a good instrument.

The expanded uncertainty is a circle around the mean of the darts that contains the centre with a probability of $95\,\%$. The analogy has a limit: in a measurement we do not see the centre of the board. That is exactly why we need a measurement standard.

## Drugače: Uporaba v stroki

An accredited laboratory (SIST EN ISO/IEC 17025) must evaluate the uncertainty of its measurements; when it declares compliance with a limit value in a report, it must state the uncertainty and the decision rule by which it compares the result with the limit. In noise measurements according to SIST EN ISO 9612 the operator checks the instrument with a calibrator before and after a series of measurements; if the readings differ by more than $0.5\,\mathrm{dB}$, the series is discarded. For a class 1 instrument the standard gives exactly the contribution $0.7\,\mathrm{dB}$ from Example 3.

In dust sampling the flow rate of the pump is checked before and after sampling with a calibrated flow meter. SIST EN 482 requires that the expanded uncertainty of the procedure in the range from half to twice the limit value does not exceed $30\,\%$. In industrial quality control the acceptance limit is tightened by $U$ (a guard band), so that a product outside the tolerance does not pass as good.

## Preveri se

? Which of the following is **not** a source for a Type B evaluation of uncertainty?
- the calibrator tolerance stated by the manufacturer
~ A tolerance is information from documentation, not from repetitions, so it is a typical Type B evaluation.
+ the spread of six consecutive measurements at the same place
- the display resolution $0.1\,\mathrm{dB}$
~ The resolution is a known rounding limit ($\pm 0.05\,\mathrm{dB}$), so it is a Type B evaluation.
- the uncertainty from the instrument's calibration certificate
~ A calibration certificate is external information; we use its uncertainty as a Type B evaluation.
> We treat the spread of repeated measurements statistically, so this is a Type A evaluation.

? The standard deviation of nine dust measurements is $0.6\,\mathrm{mg/m^3}$. What is the standard uncertainty of the mean?
- $0.6\,\mathrm{mg/m^3}$
~ This is the spread of a single measurement. The mean of nine measurements is more reliable, so we divide by $\sqrt{9}$.
+ $0.2\,\mathrm{mg/m^3}$
- $0.067\,\mathrm{mg/m^3}$
~ You divided by $n = 9$ instead of by $\sqrt{n} = 3$.
> $u_A = \dfrac{s}{\sqrt{n}} = \dfrac{0.6}{3} = 0.2\,\mathrm{mg/m^3}$.

? An operator makes 16 repetitions instead of 4, and everything else stays the same. What is the consequence?
- The Type A uncertainty and the systematic offset are both halved.
~ Repetitions do not affect the offset of the instrument; only a correction from calibration removes it.
- The standard deviation $s$ is halved.
~ $s$ is the width of the cloud and is a property of the procedure; with more measurements it stays approximately the same.
+ The uncertainty of the mean $u_A$ is approximately halved, the offset remains.
> $\sqrt{16}/\sqrt{4} = 2$, so $u_A$ is halved; the systematic part does not change.

? A student writes a budget: (1) $u_A = 0.3\,\mathrm{dB}$, (2) $u_\mathrm{cal} = 0.4\,\mathrm{dB}$, (3) $u_c = 0.3 + 0.4 = 0.7\,\mathrm{dB}$, (4) $U = 2 \cdot u_c$. Which step is wrong?
- step (1)
~ $u_A$ is given as the result of a Type A evaluation; there is nothing wrong with that.
+ step (3)
- step (4)
~ $U = k \cdot u_c$ with $k = 2$ is correct; the mistake is earlier.
- none, the budget is correct
~ Independent contributions are not added directly, so one of the steps is wrong.
> We add the contributions in squares: $u_c = \sqrt{0.3^2 + 0.4^2} = 0.5\,\mathrm{dB}$, then $U = 1.0\,\mathrm{dB}$.

? A report says: dust concentration $(4.6 \pm 0.8)\,\mathrm{mg/m^3}$, $k = 2$; the limit value is $5\,\mathrm{mg/m^3}$. What is the correct conclusion?
- The limit value is certainly met, because $4.6 < 5$.
~ The mean is below the limit, but the interval reaches up to $5.4\,\mathrm{mg/m^3}$, that is, beyond the limit.
- The limit value is certainly exceeded.
~ The interval also reaches below the limit (from $3.8$), so we cannot claim that it is exceeded.
+ Compliance cannot be confirmed; further measurements or a smaller uncertainty are needed.
> The interval $3.8$ to $5.4\,\mathrm{mg/m^3}$ contains the limit value, so the decision is not reliable.

:::simboli
\bar{x} | mean of the measurements | \bar{x} = \frac{x_1 + \dots + x_n}{n} | | unit as for the measured quantity
x_i, x_1, x_2, x_n | individual measurements or input quantities | | | unit as for the measured quantity
n | number of repetitions | | – |
s | standard deviation (spread) | s = \sqrt{\frac{\sum (x_i - \bar{x})^2}{n-1}} | | measures repeatability
u_A | Type A standard uncertainty | u_A = \frac{s}{\sqrt{n}} | | uncertainty of the mean
u_B | Type B standard uncertainty | u_B = \frac{a}{\sqrt{3}} | | from tolerance, calibration, resolution
a | half-width of the limit (tolerance) | | | the value lies within $\pm a$
u_c | combined standard uncertainty | u_c = \sqrt{u_1^2 + u_2^2 + u_3^2} | |
u_1, u_2, u_3 | individual contributions to the uncertainty | | |
U | expanded uncertainty | U = k \cdot u_c | | interval $\bar{x} \pm U$
k | coverage factor | | – | usually 2, approximately $95\,\%$
K | correction from calibration | K = L_\mathrm{ref} - L_\mathrm{cal} | dB |
L_\mathrm{ref} | calibrator level (reference) | | dB |
L_\mathrm{cal} | reading of the instrument on the calibrator | | dB |
L_\mathrm{read} | reading at the workplace | | dB |
L | corrected noise level | L = L_\mathrm{read} + K | dB |
u_\mathrm{cal} | contribution of the calibrator | | dB |
u_\mathrm{m} | contribution of the instrument | | dB |
a_\mathrm{cal} | tolerance of the calibrator | u_\mathrm{cal} = \frac{a_\mathrm{cal}}{\sqrt{3}} | dB |
y | result calculated from the input quantities | y = f(x_1, \dots, x_N) | |
c_i | sensitivity coefficient | c_i = \frac{\partial f}{\partial x_i} | |
u | standard uncertainty | u = \frac{a}{\sqrt{3}} | | for a rectangular distribution
i | index of the measurement or input quantity | | – |
:::
