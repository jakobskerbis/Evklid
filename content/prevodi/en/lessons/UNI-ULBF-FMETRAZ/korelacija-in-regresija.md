---
izvirnik: 34fe970e34a5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

There are 300 spruces in a stand. The diameter of the trunk at a height of $1.3\,\mathrm{m}$ above the ground (diameter at breast height) takes you a few seconds to measure, but for the height you need a hypsometer, a view of the top and a few minutes. The surveyor therefore measures the diameter of all the trees, but the height of only eight:

| Diameter [cm] | Height [m] |
|---|---|
| 18 | 16 |
| 22 | 19 |
| 26 | 20 |
| 30 | 23 |
| 34 | 25 |
| 38 | 26 |
| 42 | 28 |
| 46 | 27 |

How tall is a spruce with a diameter of $40\,\mathrm{cm}$? The mean height, $23\,\mathrm{m}$, is a poor answer, since it applies to all diameters together. The information about the diameter is in the table, but the descriptive statistics of a single variable cannot make use of it.

(All the data in this lesson are made up so that they can be worked out by hand. The magnitudes are sensible, but do not draw conclusions about real forests, streams or people from them.)

## Razlaga

### From two groups to a cloud of points

With the tools we know, we would divide the trees into thin and thick ones and compare the means: $19.5\,\mathrm{m}$ and $26.5\,\mathrm{m}$. The difference is clear, but we have treated trees with diameters of $18$ and $30\,\mathrm{cm}$ as the same, and trees with $30$ and $34\,\mathrm{cm}$ as different. The boundary between the groups is our choice, not a property of the forest.

Instead of groups we draw a **scatter plot**: each unit (tree, sample, patient) is one point, with the variable $x$ on the horizontal axis and $y$ on the vertical axis.

:::risba graf
opis: A scatter plot of eight spruces, diameter from 18 to 46 cm and height from 16 to 28 m. The points rise from the lower left to the upper right and lie close to a line. The last point, 46 cm and 27 m, is lower than the one before it.
x: 14 .. 50 | 4 | diameter [cm]
y: 12 .. 32 | 4 | height [m]
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Eight spruces (made-up data)
:::

Before you calculate anything, read from the plot:

1. **Direction.** Does $y$ on average rise or fall as $x$ increases?
2. **Form.** Do the points gather around a line, around a curve or in several clusters?
3. **Scatter.** How far from this line or curve are they, and is the scatter similar everywhere?
4. **Outliers.** Does any point stand out? First check the record and the unit, then the tree.
5. **Range.** At which $x$ do you have data at all? Here from $18$ to $46\,\mathrm{cm}$.

### Pearson's correlation coefficient

With a contingency table we measured the association of two categorical variables. With numerical ones we look at whether the two deviations from the means have the same sign for the same unit. Let us write

$$S_{xy} = \sum_{i=1}^{n}(x_i - \bar x)(y_i - \bar y)$$

$$S_{xx} = \sum_{i=1}^{n}(x_i - \bar x)^2, \qquad S_{yy} = \sum_{i=1}^{n}(y_i - \bar y)^2$$

**Definition.** If $S_{xx} > 0$ and $S_{yy} > 0$, then **Pearson's correlation coefficient** of the sample is

$$r = \frac{S_{xy}}{\sqrt{S_{xx}\,S_{yy}}}$$

For the spruces $\bar x = 32$, $\bar y = 23$, $S_{xx} = 672$, $S_{yy} = 128$ and $S_{xy} = 284$, so $r = 284/\sqrt{672 \cdot 128} \approx 0.968$.

Properties: $r$ has no unit and lies between $-1$ and $1$ (the proof follows). If you swap $x$ and $y$, it stays the same. It also stays the same if you convert centimetres to millimetres. The sign tells us the direction, and the magnitude how closely the points follow a **line**.

So $r \approx 0$ does not mean “no relationship” but “no linear trend”. Plant growth, for example, is often greatest at medium soil moisture; if the curve is a symmetric hump and the chosen moisture values are symmetric about its peak, then $r = 0$.

**Spearman's coefficient** $r_S$ is Pearson's coefficient of the **ranks**: we replace each value by its position in order of size. It measures whether $y$ consistently rises or falls with $x$, even if along a curve. A single extreme value usually affects it less. If there are no equal values and $d_i$ is the difference of the ranks for the same unit, then

$$r_S = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)}$$

### A line through the cloud

Correlation tells us how close the relationship is, but not what height to expect. For that we need a line $\hat y = b_0 + b_1x$. The hat denotes a predicted value.

**Definition.** A **residual** is the difference between the measured and the predicted value, $e_i = y_i - \hat y_i$. The least-squares **regression line** is the line with the smallest sum

$$\mathrm{SSE} = \sum_{i=1}^{n}(y_i - b_0 - b_1x_i)^2$$

:::risba graf
opis: Eight spruces and a line through the mean point (32, 23) with gradient {k} m/cm. The vertical segments from the points to the line are the residuals. The sum of their squares is {128-568*k+672*k*k:.1}. In the app the gradient is changed with a slider; the sum is smallest at a gradient of approximately 0.42.
x: 14 .. 50 | 4 | diameter [cm]
y: 12 .. 34 | 4 | height [m]
drsnik: k | 0,2 .. 0,7 | 0,02 | 0,3 | gradient in m/cm
f: 23 + k*(x-32) | modra debelo
črta: 18; 16 -> 18; 23 - 14*k | oranžna
črta: 22; 19 -> 22; 23 - 10*k | oranžna
črta: 26; 20 -> 26; 23 - 6*k | oranžna
črta: 30; 23 -> 30; 23 - 2*k | oranžna
črta: 34; 25 -> 34; 23 + 2*k | oranžna
črta: 38; 26 -> 38; 23 + 6*k | oranžna
črta: 42; 28 -> 42; 23 + 10*k | oranžna
črta: 46; 27 -> 46; 23 + 14*k | oranžna
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Gradient {k} m/cm, sum of squared residuals {128-568*k+672*k*k:.1}
:::

In the app move the gradient and look for the smallest sum, then check with the theorem.

**Theorem.** If $S_{xx} > 0$, SSE is smallest exactly when

$$b_1 = \frac{S_{xy}}{S_{xx}}, \qquad b_0 = \bar y - b_1\bar x$$

For $S_{yy} > 0$ the smallest value is $\mathrm{SSE} = S_{yy}(1 - r^2)$.

**Proof.** Let us write $u_i = x_i - \bar x$, $v_i = y_i - \bar y$ and $c = \bar y - b_0 - b_1\bar x$. The residual is $v_i - b_1u_i + c$. The sums $\sum u_i$ and $\sum v_i$ are $0$, so after squaring we get

$$\mathrm{SSE} = S_{yy} - 2b_1S_{xy} + b_1^2S_{xx} + nc^2$$

The last term is smallest at $c = 0$, so the line passes through the point $(\bar x, \bar y)$. In the rest we complete the square:

$$\mathrm{SSE} = S_{xx}\left(b_1 - \frac{S_{xy}}{S_{xx}}\right)^2 + S_{yy} - \frac{S_{xy}^2}{S_{xx}}$$

The bracket is $0$ for the stated $b_1$. The remainder is $S_{yy}(1 - r^2)$. ∎

We can read two more things from the theorem. The sum of squares is not negative, so $|r| \le 1$; equality holds exactly when all the points lie on a sloping line. And the number $r^2$ is the proportion by which the sum of squares decreases if we use the line instead of the mean $\bar y$. It is called the **coefficient of determination** and is often written $R^2$.

For the spruces $b_1 = 284/672 \approx 0.423$ and $b_0 = 23 - 0.4226 \cdot 32 \approx 9.48$:

$$\hat y = 9.48 + 0.423\,x$$

($x$ in centimetres, $\hat y$ in metres). For $40\,\mathrm{cm}$ we predict approximately $26.4\,\mathrm{m}$.

**How to read the coefficients.** The gradient has a unit: two trees whose diameters differ by $1\,\mathrm{cm}$ differ in height *on average* by $0.42\,\mathrm{m}$. A single measurement of eight different trees does not tell us directly how much the *same* tree will grow as it thickens by a centimetre. The intercept $9.48\,\mathrm{m}$ would be the height of a tree with zero diameter. This is outside the data and has no meaning; it merely places the line at the right height.

| | Correlation | Regression |
|---|---|---|
| roles | equal | different |
| result | $r$ | a line |
| unit | no | yes |
| tells us | how close | how much |

In regression we predict $y$ from $x$, so we must not swap the roles. The connection between the two results is $b_1 = r\,\sqrt{S_{yy}/S_{xx}}$.

### How uncertain is the line

Another eight spruces would give a slightly different line. To calculate the uncertainty we need a model:

$$Y_i = \beta_0 + \beta_1x_i + \varepsilon_i$$

The two Greek letters are the unknown population coefficients, and $b_0$ and $b_1$ are their estimates. We assume:

- the mean of $y$ changes **linearly** with $x$;
- the deviations $\varepsilon_i$ are **independent** of each other;
- their expected value is $0$, and the standard deviation $\sigma$ is **the same** at all $x$;
- the deviations are **normal** (for inferences about the gradient this matters mainly at small $n$, for predicting a single unit whatever the sample size).

We estimate $\sigma$ by the **standard deviation of the residuals**. We divide by $n - 2$ because we have estimated two coefficients from the data:

$$s = \sqrt{\frac{\mathrm{SSE}}{n - 2}}$$

**Theorem.** Under the first three assumptions $E(b_1) = \beta_1$ and $D(b_1) = \sigma^2/S_{xx}$. If all four hold, $(b_1 - \beta_1)/\mathrm{SE}(b_1)$ has Student's distribution with $n - 2$ degrees of freedom, where the **standard error** of the gradient is

$$\mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}}$$

**Derivation of the first part.** Since $\sum u_i = 0$, we have $b_1 = \sum u_iY_i/S_{xx}$. We substitute the model into this: the constant $\beta_0$ drops out, $\sum u_ix_i = S_{xx}$, so $b_1 = \beta_1 + \sum u_i\varepsilon_i/S_{xx}$. The expected value of the second term is $0$. The deviations are independent, so the variances add up: $\sigma^2\sum u_i^2/S_{xx}^2 = \sigma^2/S_{xx}$. We state the second part of the theorem without proof. ∎

The confidence interval for the gradient is $b_1 \pm t_{n-2}\,\mathrm{SE}(b_1)$; here $t_{n-2}$ denotes the quantile for the chosen confidence level, so for $95\,\%$ it is $t_{n-2,\,0.975}$. We test the hypothesis $H_0\colon \beta_1 = 0$ (“there is no linear trend”) with $t = b_1/\mathrm{SE}(b_1)$. We reject it if $|t|$ is greater than the quantile $t_{n-2}$; for $\alpha = 0.05$ this is $t_{n-2,\,0.975}$.

For the spruces $\mathrm{SSE} = 128 - 284^2/672 \approx 7.98$, $s = \sqrt{7.98/6} \approx 1.15\,\mathrm{m}$ and $\mathrm{SE}(b_1) = 1.153/\sqrt{672} \approx 0.0445$. The quantile is $t_{6,\,0.975} = 2.447$, so the $95$ per cent interval for the gradient is $0.423 \pm 0.109$, that is from $0.31$ to $0.53\,\mathrm{m/cm}$.

:::premisli
Two groups each measure 20 spruces in the same stand. The first chooses diameters from 28 to 36 cm, the second from 15 to 55 cm. The scatter of the heights about the same line is equal for both. Which group will determine the gradient more precisely, and which will usually get a larger correlation coefficient?
---
The second in both cases. Its diameters are more spread out, so the sum of squares of their deviations from the mean, $S_{xx}$, is greater and the standard error $s/\sqrt{S_{xx}}$ smaller. The part of the differences in height explained by the line is also greater, so $r$ is usually larger. The coefficient $r$ is therefore not a property of the tree species; it also depends on the range we have chosen. The condition is that the relationship remains linear over the whole wider range.
:::

### Two different bands

At a chosen $x_0$ we can ask two things. What is the **mean** height of all trees with this diameter? And what will be the height of **one** new tree? The prediction is the same, the uncertainty is not:

$$\hat y_0 \pm t_{n-2}\,s\sqrt{\frac{1}{n} + \frac{(x_0 - \bar x)^2}{S_{xx}}}$$

$$\hat y_0 \pm t_{n-2}\,s\sqrt{1 + \frac{1}{n} + \frac{(x_0 - \bar x)^2}{S_{xx}}}$$

The first is the **confidence interval for the mean**, the second the **prediction interval**. The one under the root is the new tree's own scatter. With a larger sample the first interval narrows towards zero, while the second does not fall below approximately $\pm 2\sigma$.

:::risba graf
opis: The regression line for eight spruces with two bands between 18 and 46 cm. The narrower band, dashed, is the 95 per cent confidence interval for the mean: at 32 cm its half-width is 1.0 m, at the edges 1.8 m. The wider band, grey, is the prediction interval for one tree: its half-width is from 3.0 to 3.4 m. All the points are in the wider band.
x: 14 .. 50 | 4 | diameter [cm]
y: 12 .. 34 | 4 | height [m]
f: 9,476 + 0,42262*x | modra debelo | 18 .. 46
f: 9,476 + 0,42262*x + 2,821*sqrt(0,125 + (x-32)^2/672) | oranžna črtkano | 18 .. 46
f: 9,476 + 0,42262*x - 2,821*sqrt(0,125 + (x-32)^2/672) | oranžna črtkano | 18 .. 46
f: 9,476 + 0,42262*x + 2,821*sqrt(1,125 + (x-32)^2/672) | siva | 18 .. 46
f: 9,476 + 0,42262*x - 2,821*sqrt(1,125 + (x-32)^2/672) | siva | 18 .. 46
točka: 18; 16
točka: 22; 19
točka: 26; 20
točka: 30; 23
točka: 34; 25
točka: 38; 26
točka: 42; 28
točka: 46; 27
podnapis: Dashed: mean of the trees; grey: one new tree
:::

For $x_0 = 40\,\mathrm{cm}$ we get $26.4 \pm 1.3\,\mathrm{m}$ for the mean and $26.4 \pm 3.1\,\mathrm{m}$ for an individual spruce. Both bands are narrowest at $\bar x$.

### Residuals show what the line hides

We plot the residuals against $x$. If the model is suitable, we see a horizontal cloud with no pattern.

:::risba graf
opis: The residuals of the eight spruces against diameter. From left to right they are −1.1, 0.2, −0.5, 0.8, 1.2, 0.5, 0.8 and −1.9 m. At both ends they are negative, in the middle mostly positive.
x: 14 .. 50 | 4 | diameter [cm]
y: -3 .. 3 | 1 | residual [m]
črta: 14; 0 -> 50; 0 | siva
točka: 18; -1,08
točka: 22; 0,23
točka: 26; -0,46
točka: 30; 0,85
točka: 34; 1,15
točka: 38; 0,46
točka: 42; 0,77
točka: 46; -1,92
podnapis: Residuals of the line for the spruces
:::

The ends are below, the middle above: this may be a trace of curvature. Eight trees are too few for a verdict, but the hint makes sense, because the height growth of thick trees slows down while thickening continues. A funnel opening to the right would point to unequal scatter. Sometimes a **transformation** helps: the relationship $y = Cx^p$ (for $C, x > 0$) becomes a line when we take logarithms, $\log y = \log C + p\log x$.

### Pitfalls of field data

**Pooled groups.** At each of two sites we chose three plots and in each measured the density of trees and their mean diameter.

:::risba graf
opis: Six plots. Poor site: densities of 4, 5, 6 hundred trees per hectare and diameters of 20, 18, 16 cm. Fertile site: densities of 8, 9, 10 and diameters of 30, 28, 26 cm. In each group the diameter falls with density, but the overall dashed line rises.
x: 3 .. 11 | 1 | density [100/ha]
y: 12 .. 34 | 4 | diameter [cm]
f: 10 + 13/7*x | siva črtkano | 3 .. 11
črta: 4; 20 -> 6; 16 | oranžna
črta: 8; 30 -> 10; 26 | modra
točka: 4; 20
točka: 5; 18
točka: 6; 16
točka: 8; 30
točka: 9; 28
točka: 10; 26
napis: 5,2; 14 | poor | sredina
napis: 9,4; 32 | fertile | sredina
napis: 3,3; 24 | all together | desno
črta: 5; 23,2 -> 6; 21,4 | siva
podnapis: The overall trend is opposite to the trend at each site
:::

:::premisli
At both the poor and the fertile site denser stands have thinner trees ($r = -1$ at each). When we pool all the plots, we get $r \approx 0.76$. Where does the positive correlation come from, and which number would you use when deciding on thinning?
---
Fertility is a **confounding variable**: on these plots the better site has more trees and they are also thicker. The overall $r$ therefore measures mainly the difference between the sites. When thinning we stay at the same site, so the relationship within a site matters more. The phenomenon in which the direction is reversed on pooling is called Simpson's paradox.
:::

**Dependent measurements.** Ten branches of the same tree are not ten independent trees. The same goes for neighbouring points on a transect or several examinations of the same patient. If we count them as independent, the standard error is usually too low. Analyse the mean of the tree or use a model that takes the dependence into account.

**Causality.** Even a close correlation can be the result of the opposite direction or of a common cause. A stronger conclusion is made possible by an experiment in which we set $x$ ourselves and assign it to the units at random.

## Rešeni primeri

### Example 1 (easier): density and strength of wood

Five specimens of spruce wood have densities of $380$, $410$, $440$, $470$, $500\,\mathrm{kg/m^3}$ and bending strengths of $62$, $70$, $71$, $80$, $82\,\mathrm{MPa}$. Calculate $r$ and the regression line. What do you predict at $450\,\mathrm{kg/m^3}$?

**Podatki:** $x$: $380$, $410$, $440$, $470$, $500$ (kg/m³); $y$: $62$, $70$, $71$, $80$, $82$ (MPa); $n = 5$, $x_0 = 450\,\mathrm{kg/m^3}$
**Iščemo:** $r$, $b_1$, $b_0$, $\hat y_0$

:::formula
$r = \dfrac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$, $\quad b_1 = \dfrac{S_{xy}}{S_{xx}}$, $\quad b_0 = \bar y - b_1\bar x$
:::

**Rešitev:**

1. The means: $\bar x = 440$, $\bar y = 73$. The deviations of $x$ are $-60$, $-30$, $0$, $30$, $60$, and the deviations of $y$ are $-11$, $-3$, $-2$, $7$, $9$. Each list adds up to $0$, which is a good check.
2. $S_{xx} = 3600 + 900 + 0 + 900 + 3600 = 9000$.
3. $S_{yy} = 121 + 9 + 4 + 49 + 81 = 264$.
4. $S_{xy} = 660 + 90 + 0 + 210 + 540 = 1500$.
5. $r = 1500/\sqrt{9000 \cdot 264} \approx 0.973$.
6. $b_1 = 1500/9000 \approx 0.167$ (MPa per kg/m³), $b_0 = 73 - 440/6 \approx -0.33\,\mathrm{MPa}$.
7. $\hat y_0 = 73 + \frac{1}{6} \cdot (450 - 440) \approx 74.7\,\mathrm{MPa}$, because the line passes through $(\bar x, \bar y)$.
8. Answer: the relationship in the sample is close and increasing, and at $450\,\mathrm{kg/m^3}$ we predict approximately $74.7\,\mathrm{MPa}$. The small gradient $0.167$ does not mean a weak relationship; its size depends on the units.

### Example 2: lead in a stream

Below an abandoned mine the sediment of a stream is sampled:

| Distance [km] | Lead [mg/kg] |
|---|---|
| 0.5 | 820 |
| 1 | 460 |
| 2 | 250 |
| 4 | 140 |
| 8 | 150 |
| 16 | 60 |

Pearson's coefficient is $-0.69$. Calculate Spearman's coefficient and explain the difference. How would you describe the relationship with a line?

**Podatki:** $n = 6$ pairs from the table, $r = -0.69$; for $\log_{10}$ of both quantities: means $0.4515$ and $2.3458$, $S_{xx} = 1.586$, $S_{xy} = -1.112$, $S_{yy} = 0.817$
**Iščemo:** $r_S$, a suitable transformation and a prediction

:::formula
$r_S = 1 - \dfrac{6\sum d_i^2}{n(n^2 - 1)}$, $\quad y = Cx^p \Rightarrow \log y = \log C + p\log x$
:::

**Rešitev:**

1. The ranks of the distance are $1$, $2$, $3$, $4$, $5$, $6$. The ranks of the lead from the smallest are $6$, $5$, $4$, $2$, $3$, $1$.
2. The differences are $-5$, $-3$, $-1$, $2$, $2$, $5$, so $\sum d_i^2 = 25 + 9 + 1 + 4 + 4 + 25 = 68$.
3. $r_S = 1 - \dfrac{6 \cdot 68}{6 \cdot 35} \approx -0.943$.
4. Lead falls almost consistently with distance, but not along a line: steeply at first, then slowly. The ranks are not disturbed by this, whereas Pearson's coefficient measures the departure from a line.
5. After taking logarithms $r = -1.112/\sqrt{1.586 \cdot 0.817} \approx -0.977$. The exponent is $p = -1.112/1.586 \approx -0.70$.
6. $\log_{10}C = 2.3458 + 0.701 \cdot 0.4515 \approx 2.662$, so $C \approx 460$ and $\hat y \approx 460\,x^{-0.70}$ ($x$ in km, $\hat y$ in mg/kg).
7. Answer: $r_S \approx -0.94$; the relationship is described better by a power function. When the distance doubles, the predicted content is multiplied by $2^{-0.70} \approx 0.62$, so it decreases by approximately $38\,\%$.

### Example 3 (exam level): the growing season of beech

On $12$ plots between $300$ and $1500\,\mathrm{m}$ above sea level the length of the growing season of beech was determined (days from leaf-out to yellowing). The altitude $x$ is in hundreds of metres. Summary: $\bar x = 9.0$, $\bar y = 152$, $S_{xx} = 160$, $S_{yy} = 2000$, $S_{xy} = -512$. (a) Calculate $r$ and the line. (b) Find the $95$ per cent confidence interval for the gradient and test $H_0\colon \beta_1 = 0$. (c) For a plot at $1200\,\mathrm{m}$ calculate the prediction interval. (d) May you predict the growing season at $2300\,\mathrm{m}$?

**Podatki:** $n = 12$, $\bar x = 9.0$, $\bar y = 152$, $S_{xx} = 160$, $S_{yy} = 2000$, $S_{xy} = -512$, $x_0 = 12$, $t_{10,\,0.975} = 2.228$
**Iščemo:** $r$, $b_0$, $b_1$, the interval for $\beta_1$, the outcome of the test, the prediction interval at $x_0$

:::formula
$\mathrm{SSE} = S_{yy} - \dfrac{S_{xy}^2}{S_{xx}}$, $\quad s = \sqrt{\dfrac{\mathrm{SSE}}{n-2}}$, $\quad \mathrm{SE}(b_1) = \dfrac{s}{\sqrt{S_{xx}}}$

$\hat y_0 \pm t_{n-2}\,s\sqrt{1 + \dfrac{1}{n} + \dfrac{(x_0 - \bar x)^2}{S_{xx}}}$
:::

**Rešitev:**

1. (a) $r = -512/\sqrt{160 \cdot 2000} \approx -0.905$.
2. $b_1 = -512/160 = -3.2$ and $b_0 = 152 + 3.2 \cdot 9 = 180.8$. For every $100\,\mathrm{m}$ higher the growing season is on average $3.2$ days shorter.
3. (b) $\mathrm{SSE} = 2000 - 512^2/160 = 361.6$, so $s = \sqrt{361.6/10} \approx 6.01$ days.
4. $\mathrm{SE}(b_1) = 6.013/\sqrt{160} \approx 0.475$. The interval is $-3.2 \pm 2.228 \cdot 0.4754$, that is $-3.2 \pm 1.06$: from $-4.26$ to $-2.14$ days per $100\,\mathrm{m}$.
5. $t = -3.2/0.4754 \approx -6.73$. Since $|t| > 2.228$, we reject $H_0$ at $\alpha = 0.05$. The interval, which does not contain $0$, tells us the same.
6. (c) $\hat y_0 = 180.8 - 3.2 \cdot 12 = 142.4$ days. The root is $\sqrt{1 + 1/12 + 9/160} \approx 1.0675$, and the half-width $2.228 \cdot 6.013 \cdot 1.0675 \approx 14.3$ days.
7. (d) No. The data extend to $1500\,\mathrm{m}$. We cannot tell from them whether the linear trend continues, and besides, beech may not grow at such an altitude at all.
8. Answer: $\hat y = 180.8 - 3.2x$, $r \approx -0.91$, and the gradient is significantly different from zero. For an individual plot at $1200\,\mathrm{m}$ we predict from $128$ to $157$ days.

### Example 4: your turn – one tree

To the eight spruces from the introduction you add a ninth, with a diameter of $68\,\mathrm{cm}$ and a height of $14\,\mathrm{m}$. What happens to $r$?

**Podatki:** eight spruces with $\bar x = 32$, $\bar y = 23$, $S_{xx} = 672$, $S_{yy} = 128$, $S_{xy} = 284$; new point $(68, 14)$
**Iščemo:** the new $\bar x$, $\bar y$ and $r$

:::formula
$S_{xy} = \sum x_iy_i - n\,\bar x\,\bar y$, $\quad S_{xx} = \sum x_i^2 - n\,\bar x^2$
:::

**Rešitev:**

1. The new means: $\bar x = (256 + 68)/9 = 36$ and $\bar y = (184 + 14)/9 = 22$.
2. From the old sums we get $\sum x_iy_i = 284 + 8 \cdot 32 \cdot 23 = 6172$ and $\sum x_i^2 = 672 + 8 \cdot 32^2 = 8864$.
3. The new values: $S_{xx} = 8864 + 68^2 - 9 \cdot 36^2 = 1824$ and similarly $S_{yy} = 200$.
4. Carry on yourself: calculate $S_{xy}$ and $r$. Then think about what you would do with this tree.

:::premisli
Eight spruces have a correlation of $0.97$ between diameter and height. We add a ninth, very thick ($68\,\mathrm{cm}$) and only $14\,\mathrm{m}$ tall; the correlation falls almost to zero. May we delete this tree?
---
$S_{xy} = 6172 + 68 \cdot 14 - 9 \cdot 36 \cdot 22 = -4$, so $r = -4/\sqrt{1824 \cdot 200} \approx -0.007$. A single point far from $\bar x$ can pull the line strongly towards itself. Deleting a point just because it spoils the result is not acceptable. Check the record and the tree. If its top has broken off and our questions concern undamaged trees, we may exclude it by a rule that applies to all trees, and we state this in the report. Otherwise we report both calculations.
:::

In the sketch you move the ninth spruce around the scatter plot, while the line of the original eight stays drawn. First predict: what would happen to the gradient and to $r$ if the spruce that is $14\,\mathrm{m}$ tall were only $32\,\mathrm{cm}$ thick, that is, exactly as thick as average? Then place it there and drag it slowly towards $68\,\mathrm{cm}$ at the same height. Compare also how Spearman's coefficient responds.

:::skica deveta-smreka/vzvod
opis: Interactive sketch. A scatter plot of eight spruces with the original line and a ninth spruce that the student moves. At the start the ninth is at the mean point, 32 cm and 23 m: the two lines coincide, r is 0.968 and the gradient 0.423. At 32 cm and 14 m the line only moves down, the gradient stays 0.423 and r falls to 0.775. At 68 cm and 14 m the line is almost horizontal, r is −0.007 and Spearman's coefficient is 0.383.
:::

## Pogoste napake

- **“$r = 0.9$ is a steep line.”** The steepness is given by $b_1$, which depends on the units. Points right next to an almost horizontal line can have $r$ close to $1$.
- **“$r = 0.5$ explains half.”** The proportion is given by $r^2 = 0.25$, that is a quarter.
- **A small $p$-value taken as a strong relationship.** With $n = 400$, at $\alpha = 0.05$ even $|r| \approx 0.10$ is significant, which explains $1\,\%$ of the differences. Always report $r$ or $b_1$ with an interval, and $n$.
- **The interval for the mean instead of for one tree.** The narrower band does not contain $95\,\%$ of the trees. For an individual unit use the prediction interval, with the one under the root.
- **Extrapolation.** At $x = 0$ the line for the spruces predicts a tree $9.5\,\mathrm{m}$ tall without a trunk. Predict within the measured range.

## Povzetek

- A **scatter plot** comes before calculation: direction, form, scatter, outliers, range.
- **Pearson's coefficient** measures the closeness of a linear relationship, from $-1$ to $1$:

$$r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}}$$

- **Spearman's coefficient** is Pearson's coefficient of the ranks; it also detects a curved but consistent trend.
- The **regression line** has the smallest sum of squared residuals and passes through $(\bar x, \bar y)$:

$$b_1 = \frac{S_{xy}}{S_{xx}}, \qquad b_0 = \bar y - b_1\bar x$$

- The **coefficient of determination** $r^2$ is the proportion of the sum of squares explained by the line.
- The **uncertainty of the gradient** is smaller with less scatter and a wider range of $x$:

$$\mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}}$$

- The **prediction interval** for one unit is wider than the interval for the mean.
- **Correlation** alone does not prove a cause.

## Za izpit

You must be able to state:

- the definitions of Pearson's and Spearman's coefficients and when to use which;
- the theorem on the regression line with its proof, and from it $|r| \le 1$ and the meaning of $r^2$;
- the assumptions of the linear model and how you check them with residuals;
- the derivation of $D(b_1) = \sigma^2/S_{xx}$ and its consequence for the sampling design;
- the difference between the confidence interval for the mean and the prediction interval;
- at least three reasons why correlation in field data can mislead.

### Task 1

In a borehole the porosity of claystone was measured at seven depths. The depth $x$ is in hundreds of metres: $1$, $2$, $3$, $4$, $5$, $6$, $7$; the porosity $y$ in per cent: $34$, $31$, $30$, $26$, $25$, $21$, $22$. (a) Calculate the regression line, $r$ and the proportion of variability explained. (b) Find the $95$ per cent confidence interval for the gradient ($t_{5,\,0.975} = 2.571$). (c) For a depth of $450\,\mathrm{m}$ calculate the confidence interval for the mean and the prediction interval. (d) At what depth does the line predict a porosity of $0$? Assess this.

**Rešitev:**

1. $\bar x = 4$, $\bar y = 189/7 = 27$. The deviations of $x$: $-3$ to $3$; the deviations of $y$: $7$, $4$, $3$, $-1$, $-2$, $-6$, $-5$.
2. $S_{xx} = 28$, $S_{yy} = 49 + 16 + 9 + 1 + 4 + 36 + 25 = 140$, $S_{xy} = -21 - 8 - 3 + 0 - 2 - 12 - 15 = -61$.
3. (a) $b_1 = -61/28 \approx -2.179$, $b_0 = 27 + 4 \cdot 61/28 \approx 35.71$. The line is $\hat y = 35.71 - 2.179x$.
4. $r = -61/\sqrt{28 \cdot 140} \approx -0.974$ and $r^2 \approx 0.949$. The line explains $94.9\,\%$ of the sum of squares.
5. (b) $\mathrm{SSE} = 140 - 61^2/28 \approx 7.107$, $s = \sqrt{7.107/5} \approx 1.192$, $\mathrm{SE}(b_1) = 1.192/\sqrt{28} \approx 0.2253$.
6. The interval is $-2.179 \pm 2.571 \cdot 0.2253$, that is from $-2.76$ to $-1.60$ percentage points per $100\,\mathrm{m}$.
7. (c) $\hat y_0 = 35.714 - 2.1786 \cdot 4.5 \approx 25.9$. For the mean the root is $\sqrt{1/7 + 0.25/28} \approx 0.3896$ and the half-width $2.571 \cdot 1.192 \cdot 0.3896 \approx 1.19$.
8. For an individual measurement the root is $\sqrt{1 + 1/7 + 0.25/28} \approx 1.0732$ and the half-width $2.571 \cdot 1.192 \cdot 1.0732 \approx 3.29$.
9. (d) $x = 35.714/2.1786 \approx 16.4$, that is $1640\,\mathrm{m}$. This is an extrapolation far outside the range. Below it the line would predict a negative porosity, so the linear model cannot hold there; a curve that only approaches zero, for example an exponential one, makes more sense.
10. Answer: the porosity falls by approximately $2.2$ percentage points per $100\,\mathrm{m}$. At $450\,\mathrm{m}$ we expect a mean from $24.7$ to $27.1\,\%$, and an individual measurement from $22.6$ to $29.2\,\%$. Measurements from the same borehole may depend on each other; in that case these intervals are usually too narrow.

### Task 2

a) Define Pearson's coefficient of a sample and prove that $|r| \le 1$. When does equality hold? b) Show that the test statistic for $H_0\colon \beta_1 = 0$ equals

$$t = \frac{r\sqrt{n - 2}}{\sqrt{1 - r^2}}$$

c) Justify whether this is true: “If $r = 0$, the two quantities are unrelated.”

**Rešitev:**

1. a) For $S_{xx}, S_{yy} > 0$ we have $r = S_{xy}/\sqrt{S_{xx}S_{yy}}$. For every number $b$
   $$0 \le \sum(v_i - bu_i)^2 = S_{yy} - 2bS_{xy} + b^2S_{xx}$$
   where $u_i$ and $v_i$ are the deviations from the means.
2. We substitute $b = S_{xy}/S_{xx}$ and get $0 \le S_{yy} - S_{xy}^2/S_{xx} = S_{yy}(1 - r^2)$. Since $S_{yy} > 0$, it follows that $r^2 \le 1$.
3. Equality holds exactly when the sum of squares is $0$, that is $v_i = bu_i$ for all $i$: the points lie on a single line. This line is not horizontal, because $S_{yy} > 0$.
4. b) $t = \dfrac{b_1}{s/\sqrt{S_{xx}}}$, where $b_1 = r\sqrt{S_{yy}/S_{xx}}$ and $s = \sqrt{S_{yy}(1 - r^2)/(n - 2)}$. We substitute; $S_{xx}$ and $S_{yy}$ cancel and the stated expression remains (for $|r| < 1$).
5. The tests “the gradient is zero” and “the correlation is zero” are therefore the same calculation.
6. c) It is not true. The points $(-2, 4)$, $(-1, 1)$, $(0, 0)$, $(1, 1)$, $(2, 4)$ lie on the parabola $y = x^2$, so $y$ is completely determined by $x$. The means are $0$ and $2$, $S_{xy} = -4 + 1 + 0 - 1 + 4 = 0$, so $r = 0$. The coefficient detects a linear trend, not every relationship.

### Task 3

In $40$ streams the nitrate concentration was measured and the species of mayflies were counted. The result was $r = -0.42$. The report says: (1) “The relationship is statistically significant.” (2) “Nitrate explains $42\,\%$ of the differences in the number of species.” (3) “If we reduce nitrate, the number of species will increase.” (4) “Since $p < 0.01$, the relationship is strong.” Assess each statement ($\alpha = 0.05$, $t_{38,\,0.975} = 2.024$, $t_{38,\,0.995} = 2.712$). What is the smallest $|r|$ needed for significance with $n = 40$?

**Rešitev:**

1. (1) $t = -0.42 \cdot \sqrt{38}/\sqrt{1 - 0.42^2} \approx -2.85$. Since $2.85 > 2.024$, the relationship is significant, provided the streams are independent units and the assumptions are at least approximately satisfied. Streams in the same catchment may not be independent.
2. (2) Wrong. The proportion is $r^2 = 0.42^2 \approx 0.18$, that is approximately $18\,\%$.
3. (3) This does not follow from these data. Streams with more nitrate may also be warmer, more exposed to sunlight or regulated; each of these factors can affect mayflies. Predicting the effect of a measure requires an experiment or a comparison that takes confounding variables into account.
4. (4) $|t| > 2.712$, so $p < 0.01$ is true, but the conclusion is not. The $p$-value also depends on $n$. Strength is described by $r$ and by the gradient with its interval.
5. The limit: from $t = r\sqrt{n-2}/\sqrt{1 - r^2}$ we express $|r| = t/\sqrt{n - 2 + t^2}$, that is $2.024/\sqrt{38 + 2.024^2} \approx 0.31$.
6. Answer: only statement (1) is correct, with the reservation about independence. With $n = 40$ an $|r|$ greater than approximately $0.31$ is significant.

## Drugače: Na sliki

**A residual is a vertical distance.** The regression of $y$ on $x$ does not look for the line that is closest to the points perpendicularly, but for the one that misses least in the vertical direction. The question, after all, is: I know the diameter, by how much do I miss the height?

**The same $r = 0$, a perfectly clear relationship.** The growth of a plant at seven moisture levels:

:::risba graf
opis: Seven points in the shape of an inverted parabola: moisture from 1 to 7, growth 1, 6, 9, 10, 9, 6, 1. The horizontal dashed regression line is at 6. Pearson's coefficient is 0, although the points lie on a curve.
x: 0 .. 9 | 1 | moisture
y: 0 .. 12 | 2 | growth
f: 10 - (x-4)^2 | siva | 0,9 .. 7,1
f: 6 | oranžna črtkano | 0 .. 9
točka: 1; 1
točka: 2; 6
točka: 3; 9
točka: 4; 10
točka: 5; 9
točka: 6; 6
točka: 7; 1
podnapis: Points on a curve, r = 0 (made-up data)
:::

The line is horizontal because the rise on the left and the fall on the right cancel out. A residual plot would show the hump at once.

**Leverage.** Imagine the line as a plank supported at the point $(\bar x, \bar y)$, and the points as springs that pull it vertically towards themselves. A point right next to the support hardly turns the plank. A point far out at the edge has a long lever arm; that is why the ninth spruce from Example 4 turned the line almost horizontal.

## Drugače: Uporaba v stroki

**Forestry.** The relationship between diameter and height is described by a **height curve**. Since it is curved over a wide range of diameters, the logarithm of the diameter or another nonlinear function is often used. Our line is a useful approximation within a narrow range.

**Wood technology.** You cannot measure the strength of an installed beam without breaking it. So it is estimated from quantities that do not damage the wood, for example the density or the speed of sound. What is decisive for safety is not the mean but the weak pieces: the European strength classes (EN 338) use the 5th percentile of the bending strength, that is, the value below which $5\,\%$ of the pieces lie.

**Conservation biology.** The number of species as a function of the area of an island or forest patch is often described by the power relationship $S = cA^z$, which in logarithms is a line with gradient $z$.

**Bioinformatics.** Anyone who at $\alpha = 0.05$ tests $10\,000$ pairs of genes between which there are no relationships at all expects approximately $500$ “significant” correlations. A correction for multiple testing is needed.

**Medicine.** Two blood pressure monitors can have $r = 0.99$ even though one always reads $10\,\mathrm{mmHg}$ more. A high correlation is not proof of agreement. We check agreement with the differences between paired measurements.

## Drugače: Bolj natančno

**Two lines.** If we predict $x$ from $y$, we get the gradient $b_1' = S_{xy}/S_{yy}$. It holds that $b_1b_1' = r^2$. The two lines coincide only when $|r| = 1$. So we must not simply invert the regression of height on diameter and use it to estimate diameter from height.

**Error in $x$.** Our model assumes that $x$ is known without error. If the measured $x$ has a random error with variance $\sigma_u^2$, independent of the true value and of $\varepsilon$, the estimate of the gradient in a large sample approaches the value

$$\beta_1\,\frac{\sigma_x^2}{\sigma_x^2 + \sigma_u^2}$$

where $\sigma_x^2$ is the variance of the true values. The gradient is therefore systematically too close to zero; a larger sample does not remove this, but a more precise measurement of $x$ does.

**Back from logarithms.** If in the model $\log y = \log C + p\log x + \varepsilon$ the deviations are normal with mean $0$, the function $Cx^p$ predicts the **median** of the quantity $y$, not the mean. The mean is greater.

## Preveri se

? Read from the graph the residual of tree T (in metres, with its sign).
:::risba graf
opis: A line passing through the points (20, 15) and (40, 25), and five points: (20, 14), (25, 18), (30, 24) labelled T, (35, 21) and (40, 26). Horizontally is the diameter in centimetres, vertically the height in metres.
x: 15 .. 45 | 5 | diameter [cm]
y: 10 .. 30 | 5 | height [m]
f: 0,5*x + 5 | modra debelo
točka: 20; 14
točka: 25; 18
točka: 30; 24 | T (30; 24) | nad
točka: 35; 21
točka: 40; 26
:::
= 4 m | 0.3
~ -4 | The residual is measured minus predicted. A point above the line has a positive residual.
~ 24 | This is the measured height of tree T, not the distance to the line.
~ 20 | This is the predicted height at a diameter of $30\,\mathrm{cm}$.
> At $30\,\mathrm{cm}$ the line predicts $20\,\mathrm{m}$, while the measured value is $24\,\mathrm{m}$. The residual is $24 - 20 = 4\,\mathrm{m}$.

? A researcher reports on a regression between the distance from a road and the loudness of the background: the gradient is negative and the coefficient of determination is $0.64$. What is Pearson's coefficient? Enter it as a decimal number.
= -0.8
~ 0.8 | The root is correct but the sign is not: $r$ has the same sign as the gradient.
~ 0.64 | This is $r^2$. To get $r$ you must take its square root and add the sign of the gradient.
~ -0.64 | The sign is correct, but the square root is missing.
~ -0.41 | You squared the value instead of taking the square root.
> $|r| = \sqrt{0.64} = 0.8$; the gradient is negative, so $r$ is negative too.

? From $20$ trees you have determined the gradient with a standard error of $0.08\,\mathrm{m/cm}$. Estimate how many trees altogether you need for an error of $0.04\,\mathrm{m/cm}$ if the distribution of the diameters and the scatter about the line are the same.
= 80 | 5
~ 40 | Doubling the sample reduces the error only by a factor of $\sqrt 2$, to approximately $0.057$.
~ 60 | This is how many trees you still have to add. The question asks for the total number.
~ 160 | For half the error a four times larger $S_{xx}$ is enough, not eight times.
> $\mathrm{SE}(b_1) = s/\sqrt{S_{xx}}$. With the same distribution of diameters $S_{xx}$ grows approximately in proportion to $n$, so the error falls as $1/\sqrt n$. For half of it you need four times as many trees.

? Why is the prediction interval for one tree wider than the confidence interval for the mean height of trees with the same diameter?
- Because for one tree we use a smaller $n$.
~ Both formulas contain the same $n$, the number of trees in the sample from which we estimated the line.
- Because the predicted height of one tree is different from the predicted mean.
~ The centres of the intervals are the same, $\hat y_0$. Only the width differs.
+ Because besides the uncertainty of the line it also contains the scatter of an individual tree about it.
- Because a higher confidence level is needed for one tree.
~ We can calculate both intervals at the same confidence level, for example $95\,\%$, with the same quantile.
> The tree's own scatter contributes the one under the root. Even if we knew the line perfectly, trees with the same diameter would differ in height.

? A hospital finds that patients who received a larger dose of a drug recovered more slowly on average ($r = 0.55$ between dose and duration of treatment). The dose was set by the doctor's judgement. Which conclusion is justified?
- A larger dose prolongs treatment, so it must be reduced.
~ This would be a causal conclusion from an observation. The doses were not assigned at random, so the groups may differ in something else too.
- A correlation of $0.55$ is too weak to say anything from it.
~ The size of $r$ is not the problem here; without $n$ we cannot judge reliability. Even at $r = 0.95$ the same question would remain: who received the larger dose?
+ Seriously ill patients may have received a larger dose and also recovered more slowly; these data do not settle the effect of the drug.
- The drug explains $55\,\%$ of the differences in the duration of treatment.
~ The proportion is $r^2 \approx 0.30$, and even this describes an association and not the effect of the drug.
> The severity of the illness is a confounding variable, like fertility in the pooled sites. It helps to compare patients with equally severe illness, and random assignment of doses is better still.

<<RACUN
vrednost: (16+19+20+23)/4 | 19.5
vrednost: (25+26+28+27)/4 | 26.5
vrednost: 284/sqrt(672*128) | 0.968
vrednost: 284/672 | 0.4226
vrednost: 23-284/672*32 | 9.476
vrednost: 23+284/672*8 | 26.38
enako: 672*(k-284/672)^2+128-284^2/672 | 128-568*k+672*k^2
vrednost: 128-284^2/672 | 7.976
vrednost: sqrt(7.976/6) | 1.153
vrednost: 1.153/sqrt(672) | 0.0445
vrednost: 2.447*0.04448 | 0.109
vrednost: 2.447*1.153*sqrt(1/8+64/672) | 1.32
vrednost: 2.447*1.153*sqrt(1+1/8+64/672) | 3.12
vrednost: 52/sqrt(28*166) | 0.763
vrednost: 1500/sqrt(9000*264) | 0.973
vrednost: 73-440/6 | -0.333
vrednost: 73+10/6 | 74.67
vrednost: 1-6*68/(6*35) | -0.943
vrednost: -1.112/sqrt(1.586*0.817) | -0.977
vrednost: -1.112/1.586 | -0.701
vrednost: 10^(2.3458+0.7014*0.4515) | 460
vrednost: 2^(-0.7014) | 0.615
vrednost: -512/sqrt(160*2000) | -0.905
vrednost: 2000-512^2/160 | 361.6
vrednost: sqrt(36.16/160) | 0.4754
vrednost: 2.228*0.4754 | 1.059
vrednost: -3.2/0.4754 | -6.73
vrednost: 180.8-3.2*12 | 142.4
vrednost: 2.228*6.0133*sqrt(1+1/12+9/160) | 14.30
vrednost: 8864+68^2-9*36^2 | 1824
vrednost: 128+8*23^2+14^2-9*22^2 | 200
vrednost: 284+8*32*23+68*14-9*36*22 | -4
vrednost: -4/sqrt(1824*200) | -0.0066
vrednost: 1.966/sqrt(398+1.966^2) | 0.098
vrednost: -61/28 | -2.179
vrednost: 27+4*61/28 | 35.71
vrednost: -61/sqrt(28*140) | -0.974
vrednost: 61^2/(28*140) | 0.949
vrednost: 140-61^2/28 | 7.107
vrednost: sqrt(7.1071/5/28) | 0.2253
vrednost: 2.571*0.22531 | 0.579
vrednost: 2.571*1.19224*sqrt(1/7+0.25/28) | 1.19
vrednost: 2.571*1.19224*sqrt(1+1/7+0.25/28) | 3.29
vrednost: 35.714/2.17857 | 16.39
vrednost: -0.42*sqrt(38)/sqrt(1-0.42^2) | -2.853
vrednost: 2.024/sqrt(38+2.024^2) | 0.312
vrednost: 0.55^2 | 0.3025
>>

:::simboli
x, x_i | value of the explanatory variable | | | for example the trunk diameter
y, y_i | value of the response variable | | | for example the height of the tree
\bar x, \bar y | means | \bar x = \frac{1}{n}\sum x_i |
n | number of units in the sample | | –
i | index of the unit | | –
S_{xx} | sum of squared deviations of $x$ | S_{xx} = \sum(x_i - \bar x)^2 |
S_{yy} | sum of squared deviations of $y$ | S_{yy} = \sum(y_i - \bar y)^2 |
S_{xy} | sum of products of deviations | S_{xy} = \sum(x_i - \bar x)(y_i - \bar y) |
r | Pearson's correlation coefficient | r = \frac{S_{xy}}{\sqrt{S_{xx}S_{yy}}} | – | between $-1$ and $1$
r_S | Spearman's coefficient | r_S = 1 - \frac{6\sum d_i^2}{n(n^2 - 1)} | – | the formula holds when there are no equal values
d_i | difference of the ranks for the same unit | | –
\hat y, \hat y_0 | predicted value | \hat y = b_0 + b_1x | | unit as for $y$
x_0 | value of $x$ at which we predict | |
b_0 | intercept of the line (estimate) | b_0 = \bar y - b_1\bar x | | unit as for $y$
b_1 | gradient of the line (estimate) | b_1 = \frac{S_{xy}}{S_{xx}} | | unit of $y$ per unit of $x$
\mathrm{SSE} | sum of squared residuals | \mathrm{SSE} = S_{yy}(1 - r^2) |
c | vertical offset of the line from the mean point | c = \bar y - b_0 - b_1\bar x |
Y_i | response variable in the model | Y_i = \beta_0 + \beta_1x_i + \varepsilon_i |
\beta_0, \beta_1 | population coefficients | | | unknown
\varepsilon_i | random deviation of a unit from the population line | |
s | standard deviation of the residuals | s = \sqrt{\frac{\mathrm{SSE}}{n - 2}} | | unit as for $y$
\mathrm{SE} | standard error | \mathrm{SE}(b_1) = \frac{s}{\sqrt{S_{xx}}} |
t | test statistic | t = \frac{b_1}{\mathrm{SE}(b_1)} | –
t_{n-2} | quantile of Student's distribution | | – | at $95\,\%$ confidence the $0.975$ quantile
C | factor of the power relationship | |
p | exponent of the power relationship | | –
b | arbitrary gradient in the proof | |
u_i, v_i | deviations from the means | u_i = x_i - \bar x | | $v_i = y_i - \bar y$
\sigma_x | standard deviation of the true values of $x$ | |
\sigma_u | standard deviation of the measurement error in $x$ | |
:::
