---
izvirnik: cc06292117f9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A riddle first. A retail chain tests seven shelf layouts. In reality they are all equally good, but nobody knows this. An analyst compares sales for every pair of layouts with a $t$-test at a significance level of $5\,\%$. What is the probability that the analyst will find at least one “significant” difference? Write down your estimate before you read on.

Many people say $5\,\%$. But there are $\binom{7}{2} = 21$ pairs. If the tests were independent, the probability of at least one false discovery would be $1 - 0.95^{21} = 0.66$. Because the pairs share the same data, the tests are not independent; for large samples the true value is around $0.44$. So in almost every second experiment of this kind the analyst discovers a difference that is not there, and the chain rearranges its shops for nothing.

The same trap awaits an agronomist comparing five fertilisers, a microbiologist with six antibiotics or an ecologist with eight sampling sites along a river. We need a single test for the question “are all the means equal?” and only then a controlled comparison of pairs. The first job is done by **analysis of variance** (ANOVA), the second by **post-hoc comparisons**.

## Razlaga

**1. The data and the question.** The chain chooses $15$ comparable shops and randomly divides them into three groups of five. In each group it introduces a different shelf layout: A, B or C. It measures the average daily sales, expressed in units of $100\,€$.

| | sales in the five shops | mean |
|---|---|---|
| A | 10, 12, 11, 13, 14 | 12 |
| B | 14, 15, 13, 17, 16 | 15 |
| C | 11, 13, 12, 15, 14 | 13 |

The variable that separates the groups (the layout) is the **factor**, and its values A, B, C are the **levels**. We denote the number of groups by $k$, the size of the $i$-th group by $n_i$, and the total number of measurements by $N = n_1 + \dots + n_k$. The measurement $y_{ij}$ is the $j$-th measurement in the $i$-th group, $\bar y_i$ is the group mean, and $\bar y$ is the mean of all the measurements.

**Definition.** The model of **one-way analysis of variance** is

$$Y_{ij} = \mu_i + \varepsilon_{ij},$$

where $\mu_i$ is the unknown expected mean of the $i$-th group and $\varepsilon_{ij}$ is the random error. We test the hypotheses

- $H_0\colon \mu_1 = \mu_2 = \dots = \mu_k$ (the factor has no effect on the mean),
- $H_1$: at least two means $\mu_i$ differ.

*Hitro preverjanje:* does $H_1$ claim that all three means are different? No. It is enough for one to stand out.

**2. Two sources of variation.** The sample means $12$, $15$ and $13$ are not equal. In itself this tells us nothing, since they would differ even for three identical layouts. The question is whether they differ *more* than we would expect from random fluctuation between shops. We see the fluctuation within the groups, where all the shops have the same layout.

:::risba graf
opis: Dot plot of sales in three groups of five shops. A: 10 to 14, mean 12. B: 13 to 17, mean 15. C: 11 to 15, mean 13. The horizontal lines are the group means; the dashed line is the overall mean 13.3.
x: 0 .. 4 | 1 | layout
y: 8 .. 19 | 2 | sales
oznake: ne
oznakax: 1 | A
oznakax: 2 | B
oznakax: 3 | C
oznakay: 10 | 10
oznakay: 12 | 12
oznakay: 15 | 15
oznakay: 17 | 17
črta: 0,2; 13,333 -> 3,8; 13,333 | siva črtkano
črta: 0,7; 12 -> 1,3; 12 | oranžna debelo
črta: 1,7; 15 -> 2,3; 15 | oranžna debelo
črta: 2,7; 13 -> 3,3; 13 | oranžna debelo
točka: 1; 10 | | desno | modra
točka: 1; 11 | | desno | modra
točka: 1; 12 | | desno | modra
točka: 1; 13 | | desno | modra
točka: 1; 14 | | desno | modra
točka: 2; 13 | | desno | modra
točka: 2; 14 | | desno | modra
točka: 2; 15 | | desno | modra
točka: 2; 16 | | desno | modra
točka: 2; 17 | | desno | modra
točka: 3; 11 | | desno | modra
točka: 3; 12 | | desno | modra
točka: 3; 13 | | desno | modra
točka: 3; 14 | | desno | modra
točka: 3; 15 | | desno | modra
podnapis: The dashed line is the overall mean, the thick lines are the group means
:::

We split the deviation of a measurement from the overall mean into two parts:

$$y_{ij} - \bar y = (\bar y_i - \bar y) + (y_{ij} - \bar y_i).$$

The first part tells us how far the group deviates, the second how far the shop deviates from its own group. We sum the squares over all the measurements.

**Definition.** The **between-group sum of squares**, the **within-group sum of squares** and the **total sum of squares** are

$$\mathrm{SS}_B = \sum_{i=1}^k n_i(\bar y_i - \bar y)^2,$$

$$\mathrm{SS}_W = \sum_{i=1}^k\sum_{j=1}^{n_i}(y_{ij} - \bar y_i)^2,$$

$$\mathrm{SS}_T = \sum_{i=1}^k\sum_{j=1}^{n_i}(y_{ij} - \bar y)^2.$$

The notation comes from the English terms: *sum of squares*, *between*, *within*, *total*.

**Theorem (partition of the sum of squares).** For any data divided into groups, $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$.

**Proof.** We square the partition of the deviation above and sum. The squares of the two parts give $\mathrm{SS}_B$ and $\mathrm{SS}_W$. The cross term is $2\sum_i(\bar y_i - \bar y)\sum_j(y_{ij} - \bar y_i)$. The inner sum is zero in every group, because the sum of deviations from the group's own mean is always zero. The cross term therefore vanishes. $\square$

The overall mean of the shops is $\bar y = \frac{200}{15} = 13.33$. Each group has a sum of squared deviations of $10$, so $\mathrm{SS}_W = 30$. Between the groups we get

$$\mathrm{SS}_B = 5(1.778 + 2.778 + 0.111) = 23.33.$$

*Hitro preverjanje:* what is $\mathrm{SS}_T$? We add: $23.33 + 30 = 53.33$.

**3. From sums to variance estimates.** A sum of squares grows with the number of terms, so we divide it by the **degrees of freedom**. Between groups there are $k - 1$ (the deviations of $k$ means satisfy one relation), within groups $N - k$ (each group loses one because of its mean). In total there are $N - 1$. The quotients are the **mean squares**:

$$\mathrm{MS}_B = \frac{\mathrm{SS}_B}{k - 1}, \qquad \mathrm{MS}_W = \frac{\mathrm{SS}_W}{N - k}.$$

What do they estimate? Let the errors $\varepsilon_{ij}$ have expected value $0$ and the same variance $\sigma^2$, and let them be independent.

**Theorem.** Then $E(\mathrm{MS}_W) = \sigma^2$. For groups of equal size ($n_i = n$),

$$E(\mathrm{MS}_B) = \sigma^2 + \frac{n}{k - 1}\sum_{i=1}^k(\mu_i - \mu)^2,$$

where $\mu = \frac1k\sum_{i=1}^k\mu_i$ is the mean of all the $\mu_i$.

**Derivation.** The sample variance $s_i^2$ is an unbiased estimator of $\sigma^2$, so $E\left((n_i - 1)s_i^2\right) = (n_i - 1)\sigma^2$. Summing over the groups gives $E(\mathrm{SS}_W) = (N - k)\sigma^2$. The means $\bar Y_i$ are independent, with variance $\frac{\sigma^2}{n}$ and expected values $\mu_i$. The sum of the squares of their deviations from the overall mean therefore has expected value $(k - 1)\frac{\sigma^2}{n} + \sum_i(\mu_i - \mu)^2$. We multiply by $n$ and divide by $k - 1$. $\square$

This is the core of the method. The denominator always estimates only the random fluctuation. The numerator estimates the same thing if $H_0$ is true; otherwise it is larger on average. So we compare means by comparing two estimates of variance; hence the name.

**4. The test statistic $F$.**

**Theorem.** Let the $\varepsilon_{ij}$ be independent and normally distributed $N(0, \sigma)$ with the same $\sigma$ in all groups. If $H_0$ is true, then

$$F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W}$$

has the **Fisher distribution** $F(k - 1,\, N - k)$, that is, the distribution of the quotient of two independent estimates of the same variance with $k - 1$ and $N - k$ degrees of freedom.

We reject $H_0$ if $F$ is too large, that is, when $F \geq F_{k-1,\,N-k,\,1-\alpha}$. The test is always **right-tailed**: differences between the means, upwards or downwards, only increase the numerator.

For our shops $\mathrm{MS}_B = \frac{23.33}{2} = 11.67$ and $\mathrm{MS}_W = \frac{30}{12} = 2.5$. We collect the results in an **ANOVA table** (df stands for degrees of freedom):

| source | SS | df | MS |
|---|---|---|---|
| between groups | 23.33 | 2 | 11.67 |
| within groups | 30.00 | 12 | 2.50 |
| total | 53.33 | 14 | |

The statistic is $F = \frac{11.67}{2.5} = 4.67$, while the critical value at $\alpha = 0.05$ is $F_{2,\,12,\,0.95} = 3.89$. Since $4.67 > 3.89$, we reject $H_0$ ($p = 0.032$).

The **$p$-value** is the probability of obtaining an $F$ this large or larger if $H_0$ is true and the assumptions are satisfied. It is *not* the probability that $H_0$ is true. The condition $p \leq \alpha$ means the same as $F$ above the critical value.

:::risba graf
opis: The density of the F distribution with 2 and 12 degrees of freedom falls from 1 towards 0. The vertical line is at F = {a:.1}; the area under the curve to the right of it is the p-value {exp(-6*ln(1+a/6)):.3}. In the app a slider moves the line.
x: 0 .. 7 | 1 | F
y: 0 .. 1,1 | 0,2 | density
drsnik: a | 0 .. 6 | 0,1 | 3,9 | calculated F
f: (1+x/6)^(-7) | modra debelo | 0 .. 7
črta: a; 0 -> a; 0,75 | oranžna črtkano
napis: 3,6; 0,95 | F = {a:.1}, p = {(1+a/6)^(-6):.3} | sredina
podnapis: To the right of the line lies the area p; at F around 3.9, p is around 0.05
:::

:::premisli
In another chain the group means are again $12$, $15$ and $13$ and each group again has five shops, but the deviations within the groups are three times larger. Predict what happens to $F$ and to the conclusion.
---
The within-group sums of squares become nine times larger, $\mathrm{MS}_W = 22.5$, while the numerator stays $11.67$. So $F = 0.52$ and we do not reject $H_0$. The same differences between the means are now lost in the random fluctuation.
:::

Check your prediction on the sketch: move the slider to $3$. Then find the enlargement of the deviations at which the conclusion flips, and move the means so that the difference becomes significant again.

:::skica razprsenost-skupin/trgovine
opis: Interactive sketch. Fifteen shops in groups A, B and C with means 12, 15 and 13; the between-group sum of squares is 23.33, the within-group sum is 30, F is 4.67 and p is 0.032. The learner moves the group means and enlarges the deviations within the groups. With deviations three times larger and the same means, F is only 0.52 and p is 0.61, so the difference is no longer significant.
:::

**5. The assumptions and how to check them.** The theorem holds only under three assumptions. We check them on the **residuals** $e_{ij} = y_{ij} - \bar y_i$, not on the raw data: the latter may have several peaks simply because the means differ.

- **Independence of measurements** is ensured by the design of the experiment: we allocate the units at random and count each as a single replicate. If it does not hold, we need a new design or a different model.
- **Normality of the errors** is judged on a Q–Q plot of the residuals (the points should lie close to a straight line) or with the Shapiro–Wilk test. If it does not hold, we transform the data or use the Kruskal–Wallis test, which compares ranks, not means.
- **Equal variances** are judged on a plot of the residuals or with Levene's test. If they do not hold, we use Welch's ANOVA or a transformation.

The most dangerous violation is that of independence. If an ecologist takes ten water samples from the same lake, there are not ten replicates of “lake” but one, measured ten times. We call this **pseudoreplication**; as a rule $\mathrm{MS}_W$ is then too small and $F$ too large.

With larger groups of equal size the test is fairly insensitive to moderate non-normality, since by the central limit theorem the means are approximately normal. For equality of variances there is a useful quick rule: the largest sample standard deviation should be no more than twice the smallest. With concentrations and numbers of bacterial colonies the spread often grows with the mean; taking logarithms of the data then helps.

**6. Post-hoc comparisons.** When we reject $H_0$, we conclude that not all the means are equal, but we do not know which ones differ. With $k$ groups there are $m = \binom k2$ pairs. The **family-wise error rate** is the probability of making at least one type I error among $m$ tests. This is precisely what grew to $0.44$ in the opening riddle.

**Theorem (Bonferroni).** If each of $m$ tests is carried out at the significance level $\frac{\alpha}{m}$, the family-wise error rate is at most $\alpha$, even if the tests are not independent.

**Proof.** Let $A_l$ be the event that the $l$-th test rejects a true null hypothesis; $P(A_l) \leq \frac{\alpha}{m}$. The probability of a union is not greater than the sum of the probabilities, so $P(A_1 \cup \dots \cup A_m) \leq m \cdot \frac{\alpha}{m} = \alpha$. $\square$

For a pair of groups $i$, $j$ we use the statistic

$$t = \frac{\bar y_i - \bar y_j}{\sqrt{\mathrm{MS}_W\left(\frac{1}{n_i} + \frac{1}{n_j}\right)}}$$

with $N - k$ degrees of freedom. We estimate the variance from *all* the groups, not just from the two; the estimate is therefore more reliable.

For comparing *all* pairs, **Tukey's test** (HSD, *honestly significant difference*) is more precise. With groups of equal size and the same assumptions as for ANOVA, a pair differs significantly if $|\bar y_i - \bar y_j|$ is at least

$$\mathrm{HSD} = q_{k,\,N-k,\,1-\alpha}\sqrt{\frac{\mathrm{MS}_W}{n}}.$$

The quantile $q$ of the studentised range is read from a table. It describes the difference between the *largest* and the *smallest* of $k$ means, so the family-wise error rate for all pairs together is exactly $\alpha$ if all the means $\mu_i$ are equal, and otherwise at most $\alpha$. For the shops $q_{3,\,12,\,0.95} = 3.77$ and

$$\mathrm{HSD} = 3.77\sqrt{\frac{2.5}{5}} = 2.67.$$

The differences are $3$ (B − A), $2$ (B − C) and $1$ (C − A). Only B and A differ significantly.

:::premisli
C does not differ significantly from either A or B, but A and B differ from each other. Is this a contradiction?
---
No. “Not significant” does not mean “equal”, only that the data do not prove a difference. C lies in between and we cannot reliably assign it to either side.
:::

**7. Effect size.** With a large $N$ even an unimportant difference becomes significant. We therefore also report $\eta^2 = \frac{\mathrm{SS}_B}{\mathrm{SS}_T}$, the fraction of the variation explained by the factor. For the shops $\eta^2 = \frac{23.33}{53.33} = 0.44$.

## Rešeni primeri

### Example 1: nitrate in four sections of a river (easier)

In four sections of a river the nitrate concentration was measured on six randomly chosen days (each section on its own days, $24$ independent measurements in total). The program printed $\mathrm{SS}_T = 200$ and $\mathrm{SS}_W = 120$, both in $(\mathrm{mg/L})^2$. Complete the ANOVA table and decide at $\alpha = 0.05$; the critical value is $F_{3,\,20,\,0.95} = 3.10$.

**Podatki:** $k = 4$, $n = 6$, $N = 24$, $\mathrm{SS}_T = 200$, $\mathrm{SS}_W = 120$, critical value $3.10$
**Iščemo:** $\mathrm{SS}_B$, the mean squares, $F$ and the decision

:::formula
$\mathrm{SS}_B = \mathrm{SS}_T - \mathrm{SS}_W$, $F = \frac{\mathrm{SS}_B/(k - 1)}{\mathrm{SS}_W/(N - k)}$
:::

**Rešitev:**

1. Partition of the sum of squares: $\mathrm{SS}_B = 200 - 120 = 80$.
2. Degrees of freedom: $k - 1 = 3$ and $N - k = 20$; the sum $23$ is indeed $N - 1$.
3. Mean squares: $\mathrm{MS}_B = \frac{80}{3} = 26.67$ and $\mathrm{MS}_W = \frac{120}{20} = 6$.
4. Statistic: $F = \frac{26.67}{6} = 4.44$.
5. Since $4.44 > 3.10$, we reject $H_0$.
6. Answer: the mean nitrate concentration is not the same in all the sections. This test does not yet tell us which sections differ.

### Example 2: antibiotics and the zone of inhibition

A microbiologist places discs with three antibiotics on plates of a bacterium (one disc per plate) and measures the diameter of the **zone of inhibition** (the circle around the disc where the bacterium does not grow) in millimetres. A few plates were contaminated, so the groups are not of equal size.

- A: 15, 17, 16
- B: 19, 18, 20, 19
- C: 16, 17, 15, 18, 14

Do the mean diameters differ ($\alpha = 0.05$, $F_{2,\,9,\,0.95} = 4.26$)?

**Podatki:** the measurements above, $n_A = 3$, $n_B = 4$, $n_C = 5$, critical value $4.26$
**Iščemo:** $F$ and the decision on $H_0\colon \mu_A = \mu_B = \mu_C$

:::formula
$\mathrm{SS}_B = \sum n_i(\bar y_i - \bar y)^2$, $\mathrm{SS}_W = \sum\sum(y_{ij} - \bar y_i)^2$, $F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W}$
:::

**Rešitev:**

1. Means: $\bar y_A = \frac{48}{3} = 16$, $\bar y_B = \frac{76}{4} = 19$, $\bar y_C = \frac{80}{5} = 16$.
2. The overall mean is weighted by the group sizes: $\bar y = \frac{48 + 76 + 80}{12} = 17$. The groups are not of equal size, so in general the ordinary mean of the three means is not correct; here it agrees with it only by chance.
3. Between groups:

   $$\begin{aligned}\mathrm{SS}_B &= 3 \cdot (-1)^2 + 4 \cdot 2^2 + 5 \cdot (-1)^2 \\ &= 24.\end{aligned}$$

4. Within groups: in A the sum is $1 + 1 + 0 = 2$, in B $0 + 1 + 1 + 0 = 2$, in C $0 + 1 + 1 + 4 + 4 = 10$; in total $\mathrm{SS}_W = 14$.
5. Mean squares: $\mathrm{MS}_B = \frac{24}{2} = 12$ and $\mathrm{MS}_W = \frac{14}{9} = 1.56$.
6. Statistic: $F = \frac{12 \cdot 9}{14} = 7.71$. Since $7.71 > 4.26$, we reject $H_0$ ($p = 0.011$).
7. Answer: at least one antibiotic has a different mean zone diameter. The data point to B, which we would confirm with a post-hoc comparison.

### Example 3: how much nitrogen pays off (exam level)

Agronomists fertilised wheat with four doses of nitrogen, each on six randomly chosen plots. Yield (in $\mathrm{t/ha}$):

| dose [kg/ha] | mean | st. deviation |
|---|---|---|
| 0 | 5.0 | 0.50 |
| 60 | 6.4 | 0.60 |
| 120 | 7.2 | 0.55 |
| 180 | 7.4 | 0.45 |

(a) Judge whether the assumption of equal variances is acceptable. (b) Carry out an ANOVA at $\alpha = 0.05$ ($F_{3,\,20,\,0.95} = 3.10$). (c) Use Tukey's test ($q_{4,\,20,\,0.95} = 3.96$) to find out which doses differ. (d) A tonne of wheat brings in $200\,€$, a kilogram of nitrogen costs $1.2\,€$. Which dose has the highest revenue after deducting the fertiliser, according to the sample means?

**Podatki:** $k = 4$, $n = 6$, $N = 24$, means and standard deviations from the table, $F_{3,\,20,\,0.95} = 3.10$, $q_{4,\,20,\,0.95} = 3.96$, price $200\,€/\mathrm t$, nitrogen $1.2\,€/\mathrm{kg}$
**Iščemo:** an assessment of the variances, $F$, the significant pairs, the most profitable dose

:::formula
$\mathrm{SS}_W = (n - 1)\sum s_i^2$, $\mathrm{SS}_B = n\sum(\bar y_i - \bar y)^2$, $\mathrm{HSD} = q\sqrt{\frac{\mathrm{MS}_W}{n}}$
:::

**Rešitev:**

1. (a) The largest and smallest standard deviations are in the ratio $\frac{0.60}{0.45} = 1.33$, which is less than $2$. The assumption is acceptable.
2. (b) Within groups:

   $$\begin{aligned}\mathrm{SS}_W &= 5(0.25 + 0.36 + 0.3025 + 0.2025) \\ &= 5 \cdot 1.115 = 5.575,\end{aligned}$$

   so $\mathrm{MS}_W = \frac{5.575}{20} = 0.279$.
3. The groups are of equal size, so $\bar y = \frac{5.0 + 6.4 + 7.2 + 7.4}{4} = 6.5$.
4. Between groups:

   $$\begin{aligned}\mathrm{SS}_B &= 6(2.25 + 0.01 + 0.49 + 0.81) \\ &= 6 \cdot 3.56 = 21.36\end{aligned}$$

   and $\mathrm{MS}_B = \frac{21.36}{3} = 7.12$.
5. $F = \frac{7.12}{0.27875} = 25.5$, much more than $3.10$. We reject $H_0$: the dose affects the yield.
6. (c) The least significant difference is

   $$\mathrm{HSD} = 3.96\sqrt{\frac{0.27875}{6}} = 0.85\,\mathrm{t/ha}.$$

7. Without fertiliser the yield is lower than for all the doses by at least $1.4$, which is significant. Between $60$ and $180$ the difference is $1.0$, also significant. The differences $0.8$ (between $60$ and $120$) and $0.2$ (between $120$ and $180$) are not.
8. (d) Revenue after deducting the fertiliser, in euros per hectare: $200 \cdot 5.0 = 1000$; $200 \cdot 6.4 - 1.2 \cdot 60 = 1208$; $200 \cdot 7.2 - 1.2 \cdot 120 = 1296$; $200 \cdot 7.4 - 1.2 \cdot 180 = 1264$.
9. Answer: according to the means, the most profitable dose is $120\,\mathrm{kg/ha}$. The additional $60\,\mathrm{kg}$ (up to a dose of $180$) brings no proven increase in yield but costs $72\,€$ per hectare. The advantage over $60\,\mathrm{kg/ha}$ is not statistically confirmed.

### Example 4: your turn – grassland use and number of species

An ecologist compares the number of plant species in survey plots under four types of grassland use. ANOVA gave $p = 0.002$. The ecologist then calculated, for all six pairs, the $p$-values of $t$-tests with a common $\mathrm{MS}_W$: $0.0009$; $0.0070$; $0.0120$; $0.0410$; $0.2100$; $0.6400$. Which pairs are significant at a family-wise error rate of $0.05$ according to Bonferroni? How many would be declared significant without the correction?

**Podatki:** $k = 4$, six $p$-values from the text, $\alpha = 0.05$
**Iščemo:** the number of significant pairs with and without the correction

:::formula
$m = \binom k2$, a pair is significant if $p \leq \frac{\alpha}{m}$
:::

**Rešitev:**

1. The number of pairs is $m = \frac{4 \cdot 3}{2} = 6$, which matches the number of $p$-values.
2. The corrected threshold is $\frac{0.05}{6} = 0.0083$.
3. Compare the $p$-values with both thresholds:

:::premisli
How many pairs are significant with the correction and how many without it?
---
With the correction two ($0.0009$ and $0.0070$), without it four. Without the correction we declare the pairs with $p = 0.0120$ and $0.0410$ different, but with six tests we do not have strong enough evidence for this.
:::

## Pogoste napake

- **“Instead of ANOVA I will do all the $t$-tests at $5\,\%$.”** Each test on its own does have a $5\,\%$ chance of a false discovery, but all of them together have a much greater one. First ANOVA, then post-hoc comparisons with a correction.
- **“$H_0$ is rejected, so all the means are different.”** Rejection only tells us that at least one stands out. For individual pairs you need a post-hoc test.
- **Mixed-up degrees of freedom.** Within groups there are $N - k$, not $N - 1$ and not $n - 1$. Check: $(k - 1) + (N - k) = N - 1$.
- **Normality checked on all the data together.** A mixture of groups with different means is not normal, even if each group on its own is. Check the residuals.
- **“Not significant means equal.”** A large $p$ may simply mean a small sample or large fluctuation. Write: “we did not demonstrate a difference”.

## Povzetek

- **One-way ANOVA** uses a single test to check $H_0\colon \mu_1 = \dots = \mu_k$; $H_1$: at least two means differ.
- **Partition:** the total variation is the sum of that between the groups and that within them,
$$\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W.$$
- **The statistic** has the distribution $F(k - 1, N - k)$ under $H_0$; we reject for large values:
$$F = \frac{\mathrm{SS}_B/(k - 1)}{\mathrm{SS}_W/(N - k)}.$$
- **Assumptions:** independence, normality of the errors, equal variances; we check them on the residuals.
- **Post-hoc:** after rejection we compare pairs while controlling the family-wise error rate: Bonferroni (threshold $\frac{\alpha}{m}$) or Tukey (HSD).
- **The effect size** $\eta^2$ is the fraction of the variation explained.

## Za izpit

You should be able to state:

- the model, both hypotheses and all three assumptions of one-way ANOVA,
- the partition of the sum of squares with a proof that the cross term vanishes,
- the expected values of the mean squares and why the test is right-tailed,
- the distribution of the statistic $F$ under $H_0$ with its degrees of freedom,
- what the family-wise error rate is, the Bonferroni correction with a proof, and the idea of Tukey's test,
- how to check the assumptions and what to do if they do not hold.

### Task 1: three yeast strains

Biotechnologists compare the ethanol concentration (in $\mathrm{g/L}$) after fermentation with three yeast strains. Only summaries of the independent fermentations were kept; the sum of the squares of all $25$ measurements is $\sum\sum y_{ij}^2 = 12223$.

| strain | fermentations | sum of measurements |
|---|---|---|
| A | 8 | 160 |
| B | 10 | 240 |
| C | 7 | 147 |

(a) Carry out an ANOVA at $\alpha = 0.05$ ($F_{2,\,22,\,0.95} = 3.44$). (b) Calculate $\eta^2$. (c) Compare all pairs using the Bonferroni correction; the quantile for three two-tailed tests with $22$ degrees of freedom is $t^* = 2.59$. (d) Write down the Bonferroni confidence interval for $\mu_B - \mu_A$.

**Rešitev:**

1. Means: $\bar y_A = \frac{160}{8} = 20$, $\bar y_B = \frac{240}{10} = 24$, $\bar y_C = \frac{147}{7} = 21$. The sum of all the measurements is $160 + 240 + 147 = 547$.
2. (a) Expanding the definitions gives

   $$\mathrm{SS}_W = \sum\sum y_{ij}^2 - \sum n_i\bar y_i^2.$$

   Here

   $$\begin{aligned}\sum n_i\bar y_i^2 &= 8 \cdot 400 + 10 \cdot 576 + 7 \cdot 441 \\ &= 12047,\end{aligned}$$

   so

   $$\mathrm{SS}_W = 12223 - 12047 = 176.$$

3. Similarly

   $$\begin{aligned}\mathrm{SS}_B &= \sum n_i\bar y_i^2 - N\bar y^2 \\ &= 12047 - \frac{547^2}{25} = 78.64.\end{aligned}$$

4. Mean squares: $\mathrm{MS}_B = \frac{78.64}{2} = 39.32$ and $\mathrm{MS}_W = \frac{176}{22} = 8$.
5. $F = \frac{39.32}{8} = 4.92 > 3.44$, so we reject $H_0$ ($p = 0.017$).
6. (b) $\eta^2 = \frac{78.64}{78.64 + 176} = 0.31$: the strain explains just under a third of the variation.
7. (c) B and A:

   $$t = \frac{4}{\sqrt{8\left(\frac18 + \frac1{10}\right)}} = 2.98,$$

   which is more than $2.59$.
8. B and C, and C and A:

   $$t = \frac{3}{\sqrt{8\left(\frac1{10} + \frac17\right)}} = 2.15,$$

   $$t = \frac{1}{\sqrt{8\left(\frac18 + \frac17\right)}} = 0.68.$$

   Both are below the threshold.
9. (d) The standard error of the difference is the denominator from step 7, that is $\sqrt{1.8} = 1.34$, and the half-width is $2.59 \cdot 1.34 = 3.47$. The interval is $4 \pm 3.47$, that is $[0.53,\; 7.47]\,\mathrm{g/L}$.
10. Answer: only strains B and A have been shown to differ. The interval does not contain zero, which agrees with the test.

### Task 2: theory with samples from lakes

An ecologist compares the phosphorus concentration in lakes with three types of use of the surrounding land. (a) State precisely the model and assumptions of one-way ANOVA and the hypotheses. (b) Prove that $\mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W$. (c) Show that $\mathrm{MS}_W$ is an unbiased estimator of $\sigma^2$ regardless of whether $H_0$ is true. (d) In each group the ecologist chose two lakes and took ten samples from each. In the table the ecologist wrote $N - k = 57$ degrees of freedom. Justify whether this is right.

**Rešitev:**

1. (a) $Y_{ij} = \mu_i + \varepsilon_{ij}$, $i = 1, \dots, k$, $j = 1, \dots, n_i$; the errors $\varepsilon_{ij}$ are independent and normally distributed, with expected value $0$ and the same variance $\sigma^2$. $H_0\colon \mu_1 = \dots = \mu_k$; $H_1$: at least two means differ.
2. (b) We write

   $$y_{ij} - \bar y = (\bar y_i - \bar y) + (y_{ij} - \bar y_i),$$

   square and sum over $j$ and $i$.
3. The first square does not depend on $j$, so it gives $\sum_i n_i(\bar y_i - \bar y)^2 = \mathrm{SS}_B$. The second gives $\mathrm{SS}_W$.
4. The cross term is

   $$2\sum_i(\bar y_i - \bar y)\left(\sum_j y_{ij} - n_i\bar y_i\right).$$

   The bracket is zero by the definition of the mean, so the claim holds.
5. (c) In the $i$-th group the measurements are independent with variance $\sigma^2$, so $E(s_i^2) = \sigma^2$, where $s_i^2 = \frac{1}{n_i - 1}\sum_j(y_{ij} - \bar y_i)^2$.
6. Since

   $$\mathrm{SS}_W = \sum_i(n_i - 1)s_i^2,$$

   we have

   $$\begin{aligned}E(\mathrm{SS}_W) &= \sigma^2\sum_i(n_i - 1) \\ &= (N - k)\sigma^2.\end{aligned}$$

   We divide by $N - k$ and get $E(\mathrm{MS}_W) = \sigma^2$. We have not used the values $\mu_i$ anywhere.
7. (d) It is not right. Samples from the same lake are similar to one another, so they are not independent. Land use acts on the lake, so the replicate is the lake, not a water sample.
8. For the test we first calculate the mean of each lake. That leaves $N = 6$ values and $N - k = 3$ degrees of freedom.
9. Answer: the value $57$ is pseudoreplication; such a test would too often discover a difference that is not there.

### Task 3: two groups of customers

(a) Prove that for $k = 2$ groups of equal size $n$ the statistic $F$ is equal to $t^2$, where $t$ is the statistic of the two-tailed $t$-test with a pooled estimate of variance. (b) An online shop compares the average purchase amount of two groups of five customers (in units of $10\,€$): the means are $12$ and $15$, and in each group the sum of squared deviations is $10$. Calculate $t$ and $F$ and decide at $\alpha = 0.05$ ($t_{8,\,0.975} = 2.306$). (c) Why are the two-tailed $t$-test and the right-tailed $F$-test equivalent here?

**Rešitev:**

1. (a) For equal groups $\bar y = \frac{\bar y_1 + \bar y_2}{2}$. The deviations of the means are therefore $\pm\frac{d}{2}$, where $d = \bar y_1 - \bar y_2$.
2. Between groups

   $$\mathrm{SS}_B = n\left(\frac{d^2}{4} + \frac{d^2}{4}\right) = \frac{n d^2}{2}.$$

   Since $k - 1 = 1$, this is also $\mathrm{MS}_B$.
3. The pooled estimate of variance in the $t$-test is $s_p^2 = \frac{\mathrm{SS}_W}{2n - 2} = \mathrm{MS}_W$, since $N - k = 2n - 2$.
4. So

   $$t^2 = \frac{d^2}{s_p^2 \cdot \frac2n} = \frac{n d^2}{2\,\mathrm{MS}_W} = \frac{\mathrm{MS}_B}{\mathrm{MS}_W} = F.$$

5. (b) $\mathrm{MS}_W = \frac{10 + 10}{8} = 2.5$. Then $|t| = \frac{3}{\sqrt{2.5 \cdot 0.4}} = 3$ and $F = \frac{5 \cdot 9}{2 \cdot 2.5} = 9 = 3^2$.
6. $3 > 2.306$, so we reject $H_0$. $F$ gives the same: the critical value is $2.306^2 = 5.32$ and $9 > 5.32$.
7. (c) The condition $|t| \geq c$ is the same as $t^2 \geq c^2$. A large positive and a large negative $t$ map to the same right tail of the $F$ distribution, so $F_{1,\,\nu,\,1-\alpha} = t_{\nu,\,1-\alpha/2}^2$.
8. Answer: the average amounts differ significantly ($t = \pm 3$, $F = 9$); the two tests always decide in the same way.

## Drugače: Na sliki

Two chains of shops have *equal* group means. Only the spread differs.

:::risba graf
opis: On the left the first chain: in groups A, B, C the points lie close to the means 12, 15 and 13 (range 4). On the right the second chain with the same means, but the points reach 6 units above and below the mean, so the groups overlap strongly.
x: 0 .. 8 | 1 | group
y: 5 .. 23 | 5 | sales
oznake: ne
oznakax: 1 | A
oznakax: 2 | B
oznakax: 3 | C
oznakax: 5 | A
oznakax: 6 | B
oznakax: 7 | C
oznakay: 12 | 12
oznakay: 15 | 15
črta: 4; 5 -> 4; 23 | siva
črta: 0,7; 12 -> 1,3; 12 | oranžna debelo
črta: 1,7; 15 -> 2,3; 15 | oranžna debelo
črta: 2,7; 13 -> 3,3; 13 | oranžna debelo
črta: 4,7; 12 -> 5,3; 12 | oranžna debelo
črta: 5,7; 15 -> 6,3; 15 | oranžna debelo
črta: 6,7; 13 -> 7,3; 13 | oranžna debelo
črta: 1; 10 -> 1; 14 | modra
črta: 2; 13 -> 2; 17 | modra
črta: 3; 11 -> 3; 15 | modra
črta: 5; 6 -> 5; 18 | modra
črta: 6; 9 -> 6; 21 | modra
črta: 7; 7 -> 7; 19 | modra
napis: 2; 21,8 | F = 4,67 | sredina
napis: 6; 22,2 | F = 0,52 | sredina
podnapis: The vertical lines show the range of the measurements, the thick horizontal ones the means
:::

The thick lines are equally high on the left and on the right. On the left the vertical ranges are short and the difference between A and B is comparable with them. On the right they are so long that the thick lines could easily shift if we chose another five shops. $F$ is the ratio of how far apart the thick lines are to how long the ranges are.

## Drugače: Uporaba v stroki

- **Agriculture.** The method was developed by Ronald Fisher for field experiments with fertilisers and varieties. Results are still marked with letters today: two means with the same letter do not differ significantly.
- **Microbiology and biotechnology.** Strains, growth media and temperatures are compared. Colony counts (CFU, colony-forming units) are log-transformed before the analysis because the spread grows with the mean.
- **Ecology and water management.** Habitats, sampling sites or water treatment processes are compared. The design needs the most attention: the true replicate is a plot or a lake, not a sample from the same container.
- **Economics.** Three advertisements or prices, randomly assigned to customers, are a one-way ANOVA. For the decision, the expected profit is then compared as well, not just the $p$-values.

## Drugače: Bolj natančno

**Where the $F$ distribution comes from.** If the measurements are normal, $\frac{(n_i - 1)s_i^2}{\sigma^2}$ has a chi-squared distribution with $n_i - 1$ degrees of freedom. A sum of independent chi-squared variables is chi-squared with the degrees of freedom added, so $\frac{\mathrm{SS}_W}{\sigma^2}$ has $N - k$ degrees of freedom. Under $H_0$, $\frac{\mathrm{SS}_B}{\sigma^2}$ has a chi-squared distribution with $k - 1$ degrees of freedom. For normal data the sample mean and sample variance are independent, so the two sums of squares are independent as well (Cochran's theorem). The unknown $\sigma^2$ cancels in the quotient.

**A geometric view.** We put all the measurements into a vector in $\mathbb R^N$. The overall means, group deviations and residuals are its projections onto three mutually orthogonal subspaces of dimensions $1$, $k - 1$ and $N - k$. The partition of the sum of squares is Pythagoras' theorem, and the degrees of freedom are the dimensions.

**The link with regression.** ANOVA is a linear model in which the predictor variables are indicators of group membership (values $0$ or $1$). Then $\eta^2$ is the same as the coefficient of determination $R^2$.

## Preveri se

? An ANOVA for five tomato varieties gives $p = 0.004$ at $\alpha = 0.05$. Which statement is correct?
- The mean yields of all five varieties differ from one another.
~ $H_1$ says only that at least two means differ. Four varieties may be equal.
- The probability that the means are equal is $0.4\,\%$.
~ $p$ is the probability of data this extreme or more extreme if $H_0$ is true, not the probability of the hypothesis $H_0$.
+ At least two varieties have different mean yields; post-hoc comparisons tell us which.
> $p \leq \alpha$, so we reject $H_0$. ANOVA does not tell us which pair differs.

? An experiment with $4$ growth media, each on $5$ independent plates, gives $\mathrm{SS}_B = 54$ and $\mathrm{SS}_W = 48$. Calculate $F$.
= 6 | 0.05
~ 1.125 | You divided the sums of squares, not the mean squares. First divide each by its degrees of freedom.
~ 4.5 | You divided the numerator by $k = 4$ instead of by $k - 1 = 3$.
~ 7.125 | You divided the denominator by $N - 1 = 19$; within groups there are $N - k = 16$ degrees of freedom.
> $\mathrm{MS}_B = \frac{54}{3} = 18$, $\mathrm{MS}_W = \frac{48}{16} = 3$, $F = \frac{18}{3} = 6$.

? A student compares four types of water filters with $12$ measurements each and writes: (1) $k - 1 = 3$; (2) $N - k = 44$; (3) $F$ is significant, so I will check normality on all $48$ measurements together; (4) I will compare pairs with Tukey's test. In which step is the mistake?
- In step 2: there are $47$ degrees of freedom within groups.
~ $47$ is $N - 1$, that is, the total. Within groups there are $48 - 4 = 44$, as the student wrote.
+ In step 3: normality is checked on the residuals, not on the pooled raw data.
- In step 4: after an ANOVA we may no longer compare pairs.
~ It is precisely after $H_0$ has been rejected that comparisons of pairs make sense; Tukey's test controls the family-wise error rate.
> Pooled data from groups with different means are not normal even though the assumption holds. We check the assumption before we interpret $F$.

? The figure shows experiments P and R, each with three groups of five measurements. The dots are the group means, the vertical lines the ranges of the measurements. In which experiment is $F$ larger?
:::risba graf
opis: Experiment P (left): means 4, 6 and 8, the range of the measurements in each group extends 1 unit above and below the mean. Experiment R (right): means 4, 6 and 8, the range extends 3 units above and below the mean.
x: 0 .. 8 | 1 | group
y: 0 .. 12 | 2 | measurement
oznake: ne
oznakay: 4 | 4
oznakay: 6 | 6
oznakay: 8 | 8
črta: 4; 0 -> 4; 12 | siva
črta: 1; 3 -> 1; 5 | modra
črta: 2; 5 -> 2; 7 | modra
črta: 3; 7 -> 3; 9 | modra
črta: 5; 1 -> 5; 7 | modra
črta: 6; 3 -> 6; 9 | modra
črta: 7; 5 -> 7; 11 | modra
točka: 1; 4 | | desno | oranžna
točka: 2; 6 | | desno | oranžna
točka: 3; 8 | | desno | oranžna
točka: 5; 4 | | desno | oranžna
točka: 6; 6 | | desno | oranžna
točka: 7; 8 | | desno | oranžna
napis: 0,6; 11 | P | sredina | debelo
napis: 4,6; 11 | R | sredina | debelo
:::
+ In experiment P.
- In experiment R.
~ A larger spread within the groups increases the denominator $\mathrm{MS}_W$ and so decreases $F$.
- The same in both, because the means are equal.
~ Equal means give an equal numerator $\mathrm{MS}_B$. But the denominator is larger in R.
> The means and group sizes are equal, so $\mathrm{MS}_B$ is equal. In P the measurements are closer to the means, $\mathrm{MS}_W$ is smaller and $F$ larger.

? A company compares three advertisements. The average earnings per day are $310\,€$ (A), $340\,€$ (B) and $325\,€$ (C). ANOVA rejects $H_0$, and Tukey's $\mathrm{HSD}$ is $20\,€$. What should the analyst report?
- B has been shown to be better than A and than C.
~ The difference B − C is $15\,€$, less than $20\,€$, so the advantage over C has not been demonstrated.
- No difference has been demonstrated, because C does not stand out.
~ The difference B − A is $30\,€$, more than $\mathrm{HSD}$, so this pair is significant.
- Advertisement C is equal to advertisements A and B.
~ A non-significant difference does not prove equality; there may simply be too little data.
+ B has been shown to be better than A; for C the data are not sufficient.
> We compare the differences with $\mathrm{HSD} = 20\,€$: $30 > 20$ is significant, $15 < 20$ is not.

:::simboli
Y_{ij}, y_{ij} | $j$-th measurement in the $i$-th group | Y_{ij} = \mu_i + \varepsilon_{ij} | | capital letter: random variable, small letter: measured value
\mu_i | expected mean of the $i$-th group | |
\mu | mean of all the $\mu_i$ | \mu = \frac1k\sum_{i=1}^k\mu_i |
\varepsilon_{ij} | random error of a measurement | |
\bar y_i | sample mean of the $i$-th group | |
\bar y | mean of all the measurements | |
\bar y_j | sample mean of the $j$-th group | |
k | number of groups | | –
n_i, n_j | group size | | –
n | size of each group if they are equal | | –
N | number of all measurements | N = n_1 + \dots + n_k | –
i | index of the group | | –
j | index of the measurement in a group | | – | when comparing pairs, the second group
\mathrm{SS}_B | between-group sum of squares | \mathrm{SS}_B = \sum_{i=1}^k n_i(\bar y_i - \bar y)^2 |
\mathrm{SS}_W | within-group sum of squares | |
\mathrm{SS}_T | total sum of squares | \mathrm{SS}_T = \mathrm{SS}_B + \mathrm{SS}_W |
\mathrm{MS}_B | between-group mean square | \mathrm{MS}_B = \frac{\mathrm{SS}_B}{k - 1} |
\mathrm{MS}_W | within-group mean square (estimate of the variance) | \mathrm{MS}_W = \frac{\mathrm{SS}_W}{N - k} |
\sigma | standard deviation of the random error | | | equal in all groups
E | expected value | |
F | test statistic of the analysis of variance | F = \frac{\mathrm{MS}_B}{\mathrm{MS}_W} | –
s_i | sample standard deviation of the $i$-th group | |
\mathrm{HSD} | least significant difference according to Tukey | \mathrm{HSD} = q\sqrt{\frac{\mathrm{MS}_W}{n}} |
q | quantile of the studentised range | | – | from a table
\alpha | significance level | | –
t | statistic of the $t$-test | | –
d | difference between the means of two groups | d = \bar y_1 - \bar y_2 |
s_p | pooled sample standard deviation of two groups | |
m | number of pairs compared | m = \frac{k(k - 1)}{2} | –
p | $p$-value | | –
:::

<<RACUN
vrednost: 7*6/2 | 21
vrednost: 1-0.95^21 | 0.66
vrednost: 5*((12-40/3)^2+(15-40/3)^2+(13-40/3)^2) | 23.33
vrednost: (70/3/2)/(30/12) | 4.67
vrednost: (1+2*4.6667/12)^(-6) | 0.032
vrednost: 3.77*sqrt(2.5/5) | 2.67
vrednost: 23.33/53.33 | 0.44
vrednost: (80/3)/(120/20) | 4.44
vrednost: 3*(16-17)^2+4*(19-17)^2+5*(16-17)^2 | 24
vrednost: (24/2)/(14/9) | 7.71
vrednost: 5*(0.5^2+0.6^2+0.55^2+0.45^2) | 5.575
vrednost: 6*((5-6.5)^2+(6.4-6.5)^2+(7.2-6.5)^2+(7.4-6.5)^2) | 21.36
vrednost: (21.36/3)/(5.575/20) | 25.5
vrednost: 3.96*sqrt(0.27875/6) | 0.85
vrednost: 200*7.2-1.2*120 | 1296
vrednost: 200*7.4-1.2*180 | 1264
vrednost: 0.05/6 | 0.0083
vrednost: 160^2/8+240^2/10+147^2/7-547^2/25 | 78.64
vrednost: (78.64/2)/(176/22) | 4.92
vrednost: 78.64/(78.64+176) | 0.31
vrednost: 4/sqrt(8*(1/8+1/10)) | 2.98
vrednost: 3/sqrt(8*(1/10+1/7)) | 2.15
vrednost: 1/sqrt(8*(1/8+1/7)) | 0.68
vrednost: 2.59*sqrt(8*(1/8+1/10)) | 3.47
vrednost: 3/sqrt(2.5*(1/5+1/5)) | 3
vrednost: (5*3^2/2)/2.5 | 9
vrednost: 2.306^2 | 5.32
vrednost: (54/3)/(48/16) | 6
>>
