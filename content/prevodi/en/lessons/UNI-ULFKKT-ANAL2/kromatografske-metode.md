---
izvirnik: 726ca928207a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A rover on Mars heats a rock sample. A probe on Saturn's moon Titan draws in gas from the atmosphere. In both cases the instrument captures dozens or hundreds of organic compounds that nobody knows in advance. That is why both instruments carried a **gas chromatograph** with a mass spectrometer, not just a spectrometer.

Why this additional apparatus? We already know the Beer–Lambert law: would it not be enough to record the UV spectrum of the mixture and calculate all the concentrations from the absorbance? It would not. A spectrometer sees all the substances at once, whereas a chromatograph first sorts them one after another.

## Razlaga

**From a spectrum to a chromatogram.** In the cuvette of a spectrometer all the molecules are present at once. The absorbance at a chosen wavelength is the sum of the contributions of all the substances:

$$A = b\,(\varepsilon_1 c_1 + \varepsilon_2 c_2 + \dots)$$

Benzene and toluene have broad, almost overlapping absorption bands around $255\,\mathrm{nm}$. You cannot obtain two unknowns from one sum, and with hundreds of compounds the task is hopeless. Chromatography reverses the order: **first it separates** the substances in time, and only then does the detector measure them **one by one**. In liquid chromatography the detector is often simply a UV-VIS spectrometer with a flow cell. So the old knowledge remains, except that now each peak belongs to one substance.

**How the separation comes about.** A chromatographic column contains a **stationary phase**, through which a **mobile phase** flows. The analyte molecules constantly pass between the two phases. The equilibrium is described by the **distribution coefficient** $K = c_\mathrm{S}/c_\mathrm{M}$, the ratio of the concentrations in the stationary and mobile phases. A substance with a larger $K$ spends more time bound, so it leaves the column later.

The record of the detector signal as a function of time is a **chromatogram**. Each substance gives a **peak**. The time from injection to the peak is the **retention time** $t_\mathrm{R}$. A substance that is not retained at all comes out at the **dead time** $t_\mathrm{M}$.

**Retention factor.** *Definition:* $k = (t_\mathrm{R} - t_\mathrm{M})/t_\mathrm{M}$. *Claim:* let $V_\mathrm{S}$ and $V_\mathrm{M}$ be the volumes of the stationary and mobile phases in the column, and let the distribution equilibrium be established quickly; then $k = K\,V_\mathrm{S}/V_\mathrm{M}$ and $t_\mathrm{R} = t_\mathrm{M}(1 + k)$. *Derivation:* a molecule advances only in the mobile phase. The fraction of the amount in it is $\dfrac{c_\mathrm{M}V_\mathrm{M}}{c_\mathrm{M}V_\mathrm{M} + c_\mathrm{S}V_\mathrm{S}} = \dfrac{1}{1 + KV_\mathrm{S}/V_\mathrm{M}}$, and this is also the fraction of the time during which the molecule moves at the velocity of the mobile phase $u$. The average velocity of the substance is therefore $u/(1 + KV_\mathrm{S}/V_\mathrm{M})$ and $t_\mathrm{R} = t_\mathrm{M}(1 + KV_\mathrm{S}/V_\mathrm{M})$, where $t_\mathrm{M} = L/u$ and $L$ is the length of the column. Because $KV_\mathrm{S}/V_\mathrm{M} = c_\mathrm{S}V_\mathrm{S}/(c_\mathrm{M}V_\mathrm{M})$, $k$ is the ratio of the amounts of the substance in the stationary and mobile phases; the times that a molecule spends in the two phases are in the same ratio.

The **selectivity** for a pair of substances is $\alpha = k_2/k_1 = K_2/K_1$, where substance 2 is the one that elutes later ($\alpha \ge 1$).

**Peak width and efficiency.** Molecules of the same substance do not come out simultaneously: they diffuse and travel along paths of different lengths between the particles. The peak therefore has the shape of a Gaussian curve with standard deviation $\sigma$. *Definition:* the **number of theoretical plates** is $N = (t_\mathrm{R}/\sigma)^2$ and the **plate height** is $H = L/N$. The **width at the baseline** $w$, obtained from the tangents at the inflection points, is $4\sigma$, so $N = 16\,(t_\mathrm{R}/w)^2$; with the width at half height $w_{1/2} = 2.355\,\sigma$, $N \approx 5.54\,(t_\mathrm{R}/w_{1/2})^2$. For a peak with $t_\mathrm{R} = 4.20\,\mathrm{min}$ and $w = 0.28\,\mathrm{min}$, $N = 16 \cdot 15^2 = 3600$.

Two peaks are separated if the distance between their centres is large compared with their width. This is expressed by the **resolution**:

$$R_\mathrm{s} = \frac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$$

At $R_\mathrm{s} = 1$ the peaks overlap by about $2\,\%$. At $R_\mathrm{s} \geq 1.5$ they are separated down to the baseline, which is the goal in quantitative analysis.

:::premisli
We lengthen a column of the same type to twice its length, while the other conditions stay the same. By what factor does the resolution increase? Predict before you read on.
---
By a factor of approximately $\sqrt{2} \approx 1.41$, not two. The retention times and the difference between them double. The number of plates $N$ also doubles, while the width is $w = 4\,t_\mathrm{R}/\sqrt{N}$, so it grows by a factor of $2/\sqrt{2} = \sqrt{2}$. The difference grows by a factor of two, the width by a factor of $\sqrt{2}$, and their ratio by a factor of $\sqrt{2}$.
:::

**The Purnell equation.** Let two neighbouring peaks have the same $N$ and approximately equal widths, $w_1 \approx w_2 = 4\,t_\mathrm{R,2}/\sqrt N$. Then

$$R_\mathrm{s} = \frac{\sqrt N}{4}\cdot\frac{\alpha - 1}{\alpha}\cdot\frac{k_2}{1 + k_2}$$

*Derivation:* $R_\mathrm{s} = \dfrac{t_\mathrm{R,2} - t_\mathrm{R,1}}{w_2} = \dfrac{\sqrt N}{4}\cdot\dfrac{t_\mathrm{M}(k_2 - k_1)}{t_\mathrm{M}(1 + k_2)}$ and $\dfrac{k_2 - k_1}{1 + k_2} = \dfrac{k_2 - k_1}{k_2}\cdot\dfrac{k_2}{1 + k_2} = \dfrac{\alpha - 1}{\alpha}\cdot\dfrac{k_2}{1 + k_2}$. The resolution is therefore controlled by three terms: the efficiency $N$ (column length, particle size), the selectivity $\alpha$ (stationary phase, composition of the mobile phase, temperature) and the retention $k$ (above $k \approx 5$ the term $k/(1+k)$ hardly grows any more, while the analysis time keeps increasing). Because $N \propto L$, $R_\mathrm{s} \propto \sqrt L$.

**Gas and liquid chromatography.** Both techniques separate according to the same principle but differ in the mobile phase. Almost everything else follows from this difference:

| | gas (GC) | liquid (HPLC) |
|---|---|---|
| mobile phase | inert gas (He, $\mathrm{N_2}$, $\mathrm{H_2}$) | solvent (water, methanol, acetonitrile) |
| retention is controlled | by the column temperature | by the composition of the mobile phase |
| suitable sample | volatile, thermally stable | dissolved; also non-volatile or heat-sensitive |
| column | capillary, $15$–$60\,\mathrm{m}$ | packed, $5$–$25\,\mathrm{cm}$, particles $2$–$5\,\mathrm{µm}$ |
| detectors | FID, TCD, MS | UV-VIS (DAD), fluorescence, MS |

The carrier gas (the mobile phase in GC) hardly interacts with the analyte; it only transports the vapours. The separation is determined by the stationary phase and the temperature: a higher temperature increases the vapour pressure and shortens the retention. In a **temperature programme** the column is heated during the analysis, so that volatile substances elute early and separately, while the heavier ones do not take hours.

In HPLC the solvent actively competes with the stationary phase. The most common version is **reversed-phase**: a non-polar stationary phase ($\mathrm{C_{18}}$ chains on silica gel) and a polar mobile phase. Polar substances elute first, because the non-polar stationary phase retains them poorly and they remain in the polar solvent. Changing the composition of the solvent during the analysis is called **gradient elution**.

:::premisli
In reversed-phase HPLC we increase the proportion of acetonitrile in the mobile phase from $30\,\%$ to $50\,\%$. What happens to the retention times and why?
---
They become shorter. The mobile phase becomes less polar, so non-polar molecules remain in it more easily. The distribution coefficient $K$ decreases and the substances leave the column sooner.
:::

**Calibration curve.** In spectrometry the signal was the absorbance. In chromatography the signal is the **peak area**, which is proportional to the amount of the substance that has passed through the detector. The procedure is the same: we measure standards of known concentrations, fit a straight line $y = a + b\,c$ through the points by the method of least squares, and calculate $c$ from the peak area of the sample. The method finds the $a$ and $b$ for which $S = \sum (y_i - a - b\,c_i)^2$ is smallest; it assumes that the concentrations of the standards are known exactly (the error is only in $y$) and that the response is linear in the range of the standards. From $\partial S/\partial a = 0$ it follows that $a = \bar y - b\,\bar c$, and from $\partial S/\partial b = 0$ that $b = \sum (c_i - \bar c)(y_i - \bar y)/\sum (c_i - \bar c)^2$.

Two differences are important. First, the detector responds differently to each substance (FID approximately in proportion to the number of carbon atoms, a UV detector in proportion to $\varepsilon$). Each substance therefore needs its own calibration. Second, in GC we inject about $1\,\mathrm{µL}$ of sample, and this volume is not always exactly the same. We get around this with an **internal standard**: to all the standards and samples we add the same quantity of a substance that is not present in the sample. On the $y$ axis we then plot the area ratio $A_x/A_\mathrm{IS}$. If $5\,\%$ less is injected, both areas decrease and the ratio stays the same.

## Rešeni primeri

### Example 1: are the peaks separated well enough?

The gas chromatograph on a Mars rover analyses vapours from heated rock. Benzene has $t_\mathrm{R} = 4.20\,\mathrm{min}$ and a peak width of $0.28\,\mathrm{min}$, toluene $t_\mathrm{R} = 4.65\,\mathrm{min}$ and a width of $0.32\,\mathrm{min}$. Are the peaks separated down to the baseline?

**Podatki:** $t_\mathrm{R,1} = 4.20\,\mathrm{min}$, $w_1 = 0.28\,\mathrm{min}$, $t_\mathrm{R,2} = 4.65\,\mathrm{min}$, $w_2 = 0.32\,\mathrm{min}$
**Iščemo:** resolution $R_\mathrm{s}$

:::formula
$R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$
:::

**Rešitev:**

1. Difference between the retention times: $4.65 - 4.20 = 0.45$ min.
2. Sum of the widths: $0.28 + 0.32 = 0.60$ min.
3. $R_\mathrm{s} = \dfrac{2 \cdot 0.45}{0.60} = 1.5$. The factor $2$ is here because we compare the distance with the *average* width.
4. Answer: $R_\mathrm{s} = 1.5$, so the peaks are just separated down to the baseline.

### Example 2: caffeine from a calibration line

We determine caffeine in an energy drink by HPLC with a UV detector. The standards give:

| $c$ [mg/L] | area [mAU·s] |
|---|---|
| $10$ | $1250$ |
| $20$ | $2410$ |
| $40$ | $4890$ |
| $80$ | $9700$ |

The drink was diluted by a factor of $10$; the peak area of the sample is $3900\,\mathrm{mAU \cdot s}$. What is the concentration of caffeine in the drink?

**Podatki:** four standards (table), $A_\mathrm{samp} = 3900\,\mathrm{mAU \cdot s}$, dilution factor $f = 10$
**Iščemo:** concentration of caffeine in the drink $c_0$

:::formula
$b = \dfrac{\sum (c_i - \bar c)(A_i - \bar A)}{\sum (c_i - \bar c)^2}$, $\quad a = \bar A - b\,\bar c$, $\quad c_0 = f \cdot \dfrac{A_\mathrm{samp} - a}{b}$
:::

**Rešitev:**

1. Means: $\bar c = 37.5$ mg/L, $\bar A = 4562.5$ mAU·s.
2. The deviations $c_i - \bar c$ are $-27.5$; $-17.5$; $2.5$; $42.5$. The deviations $A_i - \bar A$ are $-3312.5$; $-2152.5$; $327.5$; $5137.5$.
3. Sum of the products of the deviations: $91\,093.75 + 37\,668.75 + 818.75 + 218\,343.75 = 347\,925$.
4. Sum of the squared deviations of $c$: $756.25 + 306.25 + 6.25 + 1806.25 = 2875$.
5. Gradient: $b = 347\,925 / 2875 \approx 121.02$ mAU·s per mg/L.
6. Intercept: $a = 4562.5 - 121.02 \cdot 37.5 \approx 24.3$ mAU·s.
7. Diluted sample: $c = (3900 - 24.3) / 121.02 \approx 32.0$ mg/L. We subtract the intercept because part of the signal is not proportional to the concentration.
8. Drink: $32.0 \cdot 10 = 320$ mg/L.
9. Answer: the drink contains about $320\,\mathrm{mg/L}$ of caffeine, which is $32\,\mathrm{mg}$ per $100\,\mathrm{mL}$.

### Example 3 (harder): a column for a space probe

A column of length $15\,\mathrm{m}$ is being tested for the chromatograph on a probe. Methane elutes at $t_\mathrm{M} = 1.20\,\mathrm{min}$, the critical pair of compounds at $5.76$ and $6.00\,\mathrm{min}$, and both peaks have a width at the baseline of $0.24\,\mathrm{min}$. Calculate $k_1$, $k_2$, $\alpha$, $N$ and $R_\mathrm{s}$ and check the result with the Purnell equation. A column of length $30\,\mathrm{m}$ is also available. Is it sufficient for baseline separation? How long a column would give exactly $R_\mathrm{s} = 1.5$, and how long would the analysis take up to the second peak? The conditions and the stationary phase stay the same.

**Podatki:** $L_1 = 15\,\mathrm{m}$, $t_\mathrm{M} = 1.20\,\mathrm{min}$, $t_\mathrm{R,1} = 5.76\,\mathrm{min}$, $t_\mathrm{R,2} = 6.00\,\mathrm{min}$, $w_1 = w_2 = 0.24\,\mathrm{min}$, $L_2 = 30\,\mathrm{m}$, target $R_\mathrm{s} = 1.5$
**Iščemo:** $k_1$, $k_2$, $\alpha$, $N$, $R_\mathrm{s}$; $R_\mathrm{s}$ at $30\,\mathrm{m}$, required length $L$, retention time at this length

:::formula
$k = \dfrac{t_\mathrm{R} - t_\mathrm{M}}{t_\mathrm{M}}$, $\quad R_\mathrm{s} = \dfrac{\sqrt N}{4}\cdot\dfrac{\alpha - 1}{\alpha}\cdot\dfrac{k_2}{1 + k_2}$; $\quad R_\mathrm{s} \propto \sqrt{N} \propto \sqrt{L}$, $\quad t_\mathrm{R} \propto L$
:::

**Rešitev:**

1. Retention factors: $k_1 = (5.76 - 1.20)/1.20 = 3.8$ and $k_2 = (6.00 - 1.20)/1.20 = 4.0$; selectivity $\alpha = 4.0/3.8 \approx 1.053$.
2. Number of plates from the second peak: $N = 16 \cdot (6.00/0.24)^2 = 16 \cdot 625 = 10\,000$, i.e. $H = 15\,\mathrm{m}/10\,000 = 1.5\,\mathrm{mm}$.
3. Resolution from the definition: $R_\mathrm{s} = 2 \cdot 0.24/(0.24 + 0.24) = 1.0$. Purnell: $\dfrac{100}{4} \cdot \dfrac{0.2}{4.0} \cdot \dfrac{4.0}{5.0} = 25 \cdot 0.05 \cdot 0.8 = 1.0$, because $(\alpha - 1)/\alpha = (k_2 - k_1)/k_2$. The results agree.
4. At $30\,\mathrm{m}$, $N$ doubles: $R_\mathrm{s} = 1.0 \cdot \sqrt{30/15} \approx 1.41$. This is less than $1.5$, so the column is not sufficient.
5. Required length: $L = 15 \cdot (1.5/1.0)^2 = 33.75$ m. We must increase the resolution by a factor of $1.5$, and therefore the length by the square of this, a factor of $2.25$.
6. The retention time grows in proportion to the length: $6.00 \cdot 2.25 = 13.5$ min.
7. Answer: $k_1 = 3.8$, $k_2 = 4.0$, $\alpha \approx 1.053$, $N = 10\,000$, $R_\mathrm{s} = 1.0$; the $30\,\mathrm{m}$ column gives only $R_\mathrm{s} \approx 1.41$. For $R_\mathrm{s} = 1.5$ we would need about $34\,\mathrm{m}$, and the analysis would lengthen to $13.5\,\mathrm{min}$. It is therefore better to choose a more selective stationary phase or a different temperature programme.

### Example 4 – now you: internal standard

Water from the recycling system on a space station is analysed before purification by HPLC with an internal standard. The calibration line is $A_x/A_\mathrm{IS} = 0.02 + 0.250\,c$ ($c$ in mg/L). The sample was diluted by a factor of $5$, and the measured area ratio is $1.32$. What is the concentration of the contaminant in the water?

**Podatki:** $a = 0.02$, $b = 0.250\,\mathrm{L/mg}$, $A_x/A_\mathrm{IS} = 1.32$, $f = 5$
**Iščemo:** concentration $c_0$ in the undiluted water

:::formula
$c_0 = f \cdot \dfrac{A_x/A_\mathrm{IS} - a}{b}$
:::

**Rešitev:**

1. The $y$ axis shows the area ratio, so we insert $1.32$ and not the individual areas.
2. We subtract the intercept from the ratio: $1.32 - 0.02 = 1.30$.
3. Divide by the gradient and take the dilution into account.

:::premisli
What is the concentration?
---
$c = 1.30 / 0.250 = 5.2$ mg/L in the diluted sample; in the water $5.2 \cdot 5 = 26$ mg/L.
:::

## Pogoste napake

Most mistakes come from reading the resolution or the calibration only “halfway”.

- **Resolution is just the difference between the retention times.** Peaks $0.45\,\mathrm{min}$ apart may be nicely separated (narrow peaks) or completely merged (broad peaks). Always compare the difference with the widths: $R_\mathrm{s} = \dfrac{2\,\Delta t_\mathrm{R}}{w_1 + w_2}$.
- **Twice as long a column, twice the resolution.** The peak width grows as $\sqrt{L}$, so the resolution grows only as $\sqrt{L}$. For twice the resolution you need a column four times as long and an analysis four times as long.
- **One calibration for all substances.** The detector responds differently to different substances. Equal areas of benzene and toluene do not mean equal concentrations; each substance needs its own standard.
- **Forgetting the intercept or the dilution.** $c = A/b$ is correct only if $a = 0$. First subtract the intercept, then divide by the gradient, and finally multiply by the dilution factor.
- **GC for everything.** Sugars, proteins and many medicines are not volatile or decompose on heating. Choose HPLC for them. Changing the carrier gas hardly alters the separation in GC either, because the gas does not interact with the analyte.

## Povzetek

- Spectrometry measures all the substances in the cuvette at once (the absorbances add up); chromatography first separates the substances in time, and then the detector measures them individually.
- The separation is based on distribution between the stationary and mobile phases, $K = c_\mathrm{S}/c_\mathrm{M}$; a larger $K$ means a longer retention time $t_\mathrm{R}$.
- Number of plates $N = 16\,(t_\mathrm{R}/w)^2$; resolution $R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2}$; $R_\mathrm{s} \geq 1.5$ means baseline separation. $R_\mathrm{s}$ grows as $\sqrt{L}$.
- GC: inert gas, volatile and thermally stable samples, retention controlled by temperature. HPLC: liquid mobile phase, also non-volatile samples, retention controlled by the composition of the solvent (reversed-phase: polar substances elute first).
- Quantification: peak area against the concentration of the standards, line $y = a + b\,c$ by the method of least squares; $c = f \cdot (y - a)/b$. An internal standard cancels out fluctuations in the injected volume.

## Za izpit

You must be able to state:

- the precise definitions of $K$, $t_\mathrm{M}$, $t_\mathrm{R}$, $k$, $\alpha$, $N$, $H$ and $R_\mathrm{s}$;
- the derivation of $t_\mathrm{R} = t_\mathrm{M}(1 + k)$ and $k = KV_\mathrm{S}/V_\mathrm{M}$ with their conditions;
- the relationship $N = 16\,(t_\mathrm{R}/w)^2 \approx 5.54\,(t_\mathrm{R}/w_{1/2})^2$ for a Gaussian peak;
- the Purnell equation with its derivation, and its consequence $R_\mathrm{s} \propto \sqrt L$;
- the comparison of GC and HPLC, and calibration by the method of least squares and with an internal standard.

### Task 1

On a reversed-phase HPLC column of length $15.0\,\mathrm{cm}$ the dead time is $t_\mathrm{M} = 1.00\,\mathrm{min}$. Substance A elutes at $3.00\,\mathrm{min}$ and substance B at $3.30\,\mathrm{min}$; the width of peak B at half height is $0.0825\,\mathrm{min}$. (a) Calculate $N$, $H$, $k_\mathrm{A}$, $k_\mathrm{B}$, $\alpha$ and $R_\mathrm{s}$ (Purnell). (b) We want to shorten the analysis by using a larger proportion of acetonitrile. Assume that $N$ and $\alpha$ stay the same. To what value can we reduce $k_\mathrm{B}$ while keeping $R_\mathrm{s} \ge 1.5$, and when do the two substances then elute?

**Rešitev:**

1. $N = 5.54 \cdot (3.30/0.0825)^2 = 5.54 \cdot 1600 = 8864$; $H = 0.150\,\mathrm{m}/8864 \approx 1.69 \cdot 10^{-5}\,\mathrm{m} = 16.9\,\mathrm{µm}$.
2. $k_\mathrm{A} = (3.00 - 1.00)/1.00 = 2.00$, $k_\mathrm{B} = 2.30$, $\alpha = 2.30/2.00 = 1.15$.
3. Terms of the Purnell equation: $\sqrt{8864}/4 \approx 23.54$; $(\alpha - 1)/\alpha = 0.15/1.15 \approx 0.1304$; $k_\mathrm{B}/(1 + k_\mathrm{B}) = 2.30/3.30 \approx 0.697$.
4. $R_\mathrm{s} \approx 23.54 \cdot 0.1304 \cdot 0.697 \approx 2.14$; the peaks are separated with a margin.
5. The condition $R_\mathrm{s} \ge 1.5$ with $N$ and $\alpha$ unchanged: $\dfrac{k_\mathrm{B}}{1 + k_\mathrm{B}} \ge \dfrac{1.5}{23.54 \cdot 0.1304} \approx 0.4886$.
6. From $x = k/(1+k)$ it follows that $k = x/(1 - x)$, so $k_\mathrm{B} \ge 0.4886/0.5114 \approx 0.955$.
7. At $k_\mathrm{B} = 0.955$: $t_\mathrm{R,B} = 1.00 \cdot (1 + 0.955) \approx 1.96\,\mathrm{min}$; $k_\mathrm{A} = 0.955/1.15 \approx 0.831$, $t_\mathrm{R,A} \approx 1.83\,\mathrm{min}$.
8. Answer: $N = 8864$, $H \approx 17\,\mathrm{µm}$, $k_\mathrm{A} = 2.00$, $k_\mathrm{B} = 2.30$, $\alpha = 1.15$, $R_\mathrm{s} \approx 2.1$; $k_\mathrm{B}$ can be reduced to about $0.96$, the substances elute at $1.83$ and $1.96\,\mathrm{min}$, and the analysis is shortened by about $40\,\%$.

### Task 2

Define the retention factor $k$ and the selectivity $\alpha$ precisely. Derive $t_\mathrm{R} = t_\mathrm{M}(1 + k)$ and the Purnell equation, and state the assumptions. Explain whether, at $k_2 = 10$ and $\alpha = 1.05$, it makes more sense for better resolution to double $k_2$ or to increase $\alpha$ to $1.10$.

**Rešitev:**

1. $k = (t_\mathrm{R} - t_\mathrm{M})/t_\mathrm{M}$ is the ratio of the time (and amount) of the substance in the stationary phase to that in the mobile phase; $\alpha = k_2/k_1$, where substance 2 elutes later.
2. With rapid equilibrium the fraction of the amount in the mobile phase is $1/(1 + KV_\mathrm{S}/V_\mathrm{M})$; only then does the molecule move with velocity $u$, so its average velocity is $u/(1 + k)$ with $k = KV_\mathrm{S}/V_\mathrm{M}$.
3. Time for the length $L$: $t_\mathrm{R} = L(1 + k)/u = t_\mathrm{M}(1 + k)$.
4. We assume Gaussian peaks with equal $N$ and $w_1 \approx w_2 = 4t_\mathrm{R,2}/\sqrt N$. Then $R_\mathrm{s} = \dfrac{2\,\Delta t_\mathrm{R}}{w_1 + w_2} = \dfrac{\sqrt N\,t_\mathrm{M}(k_2 - k_1)}{4\,t_\mathrm{M}(1 + k_2)}$.
5. With $\dfrac{k_2 - k_1}{1 + k_2} = \dfrac{\alpha - 1}{\alpha} \cdot \dfrac{k_2}{1 + k_2}$ we obtain $R_\mathrm{s} = \dfrac{\sqrt N}{4} \cdot \dfrac{\alpha - 1}{\alpha} \cdot \dfrac{k_2}{1 + k_2}$.
6. Doubling $k_2$: $k_2/(1 + k_2)$ grows from $10/11 \approx 0.909$ to $20/21 \approx 0.952$, and $R_\mathrm{s}$ by only about $5\,\%$, while the analysis time almost doubles.
7. Greater selectivity: $(\alpha - 1)/\alpha$ grows from $0.05/1.05 \approx 0.0476$ to $0.10/1.10 \approx 0.0909$, and $R_\mathrm{s}$ by a factor of about $1.91$.
8. Answer: at large $k$ it makes sense to increase $\alpha$ (a different stationary phase or mobile-phase composition), not $k$.

## Drugače: Na sliki

The chromatogram from Example 1 (time runs to the right):

:::risba graf
opis: A chromatogram with two triangular peaks above the baseline. The benzene peak starts at 4.06 min, has its maximum at 4.20 min and ends at 4.34 min. The toluene peak starts at 4.49 min, has its maximum at 4.65 min and ends at 4.81 min. Between 4.34 and 4.49 min there is a short section of baseline.
x: 3,95 .. 5 | 0,1 | time [min]
y: 0 .. 1,4 | 1 | signal
oznake: ne
oznakax: 4,06 | 4,06
oznakax: 4,2 | 4,20
oznakax: 4,34 | 4,34
oznakax: 4,49 | 4,49
oznakax: 4,65 | 4,65
oznakax: 4,81 | 4,81
črta: 3,95; 0 -> 4,06; 0 -> 4,2; 1 -> 4,34; 0 -> 4,49; 0 -> 4,65; 1 -> 4,81; 0 -> 5; 0 | modra debelo
črta: 4,2; 0 -> 4,2; 1 | črtkano siva
črta: 4,65; 0 -> 4,65; 1 | črtkano siva
napis: 4,2; 1,05 | benzene | nad
napis: 4,65; 1,05 | toluene | nad
:::

The benzene peak starts at $4.06$ and ends at $4.34\,\mathrm{min}$ (centre $\pm$ half the width), and the toluene peak starts at $4.49\,\mathrm{min}$. Between them is a short section of baseline, so $R_\mathrm{s} = 1.5$ means “only just separated”. At $R_\mathrm{s} = 1$ the peaks would touch, and at $R_\mathrm{s} = 0.5$ they would look like one peak with a shoulder.

## Drugače: Uporaba v stroki

**Quality control of medicines.** Before a series of analyses the HPLC system must pass a system suitability test: for the critical pair (the active ingredient and the closest impurity) the pharmacopoeia monograph prescribes a minimum resolution, often $R_\mathrm{s} \ge 1.5$ or more, and a maximum RSD for repeated injections.

**Residual solvents.** Volatile solvents in medicines are determined by headspace gas chromatography (headspace GC): the vial is heated and only the vapours are injected, while the non-volatile matrix stays in the vial.

**Environment and food.** Pesticides in fruit are determined by GC-MS or LC-MS/MS; a mass spectrometer can distinguish even chromatographically overlapping peaks if they have different ions. Caffeine and preservatives in drinks are routinely determined by HPLC-UV, as in Example 2.

## Preveri se

? Which statement about gas chromatography is true?
- The mobile phase is a liquid that dissolves the analyte.
~ This is true for liquid chromatography. In GC the mobile phase is an inert gas.
- The substance with the larger distribution coefficient $K$ elutes first.
~ A larger $K$ means that the substance spends more time in the stationary phase, so it elutes later.
+ Retention is controlled mainly by the column temperature and the choice of stationary phase.
- It is suitable for proteins and sugars, because they do not change on heating.
~ Proteins and sugars are not volatile and decompose on heating; we use HPLC for them.
> The carrier gas hardly interacts with the analyte, so the separation is determined by the stationary phase and the temperature.

? Two peaks have $t_\mathrm{R,1} = 7.40\,\mathrm{min}$ and $t_\mathrm{R,2} = 7.80\,\mathrm{min}$, both with a width at the baseline of $0.40\,\mathrm{min}$. What is the resolution?
- $0.40$
~ This is only the difference between the retention times in minutes, not the resolution. You must compare it with the widths.
- $0.5$
~ You forgot the factor $2$ in the numerator (we compare the distance with the average width).
+ $1.0$
- $2.0$
~ You divided the distance by only one width. The denominator is the sum of both widths.
> $R_\mathrm{s} = \dfrac{2 \cdot 0.40}{0.40 + 0.40} = 1.0$. The peaks still overlap; for baseline separation we need $1.5$.

? The calibration line is $A = 120 + 95\,c$ ($c$ in mg/L). The sample was diluted by a factor of $2$, and its peak area is $1070$. A student calculated: $c = 1070/95 = 11.3\,\mathrm{mg/L}$, in the sample $2 \cdot 11.3 = 22.6\,\mathrm{mg/L}$. Where is the mistake?
- There is no mistake.
~ The result is too high: part of the area ($120$) is not proportional to the concentration and must be subtracted.
+ He did not subtract the intercept; the correct value is $c = (1070 - 120)/95 = 10.0\,\mathrm{mg/L}$, in the sample $20.0\,\mathrm{mg/L}$.
- He should have taken the dilution into account by dividing by $2$.
~ The sample was diluted, so it was originally more concentrated. We multiply by the dilution factor.
- Instead of dividing he should have multiplied: $c = 1070 \cdot 95$.
~ The gradient $95$ tells us how much area $1\,\mathrm{mg/L}$ contributes; the concentration is obtained by dividing.
> From $A = a + b\,c$ it follows that $c = (A - a)/b = 950/95 = 10.0\,\mathrm{mg/L}$; with the dilution $20.0\,\mathrm{mg/L}$.

? You have to determine a thermally unstable, non-volatile antibiotic in tablets. Which technique do you choose and why?
- GC, because it has a longer column and therefore a higher resolution.
~ The length of the column does not help if the substance does not pass through the column in the gas phase at all or decomposes in the injector.
+ HPLC, because the sample stays dissolved and does not have to be vaporised.
- Both are equally suitable; they differ only in price.
~ They differ in the mobile phase: GC requires a volatile and thermally stable sample, HPLC does not.
> In HPLC the mobile phase is a liquid, so the analysis takes place at room temperature or slightly above. Non-volatile and sensitive substances are the typical field of HPLC.

? A forensic laboratory determines ethanol in blood by GC. To each sample and standard it adds the same quantity of propan-1-ol and uses the area ratio on the calibration curve. Why?
- Because propan-1-ol increases the resolution between ethanol and water.
~ The added substance does not change the column or the temperature, so it does not increase the resolution.
- Because the detector does not detect ethanol without propan-1-ol.
~ FID detects ethanol on its own. Propan-1-ol is a reference, not an aid to the detector.
+ Because the ratio cancels out differences in the injected volume and fluctuations of the instrument between measurements.
> Propan-1-ol is an internal standard. If less sample is injected, both areas decrease, but the ratio stays the same.

:::simboli
A | absorbance of the mixture | A = b\,(\varepsilon_1 c_1 + \varepsilon_2 c_2 + \dots) | – | here b is the path length; in calibration A is the peak area
\bar{A} | mean peak area of the standards | | mAU s
\varepsilon_1, \varepsilon_2 | molar absorption coefficients of the substances | | L\,mol^{-1}\,cm^{-1}
c_1, c_2 | concentrations of the substances in the mixture | | mol/L
b | gradient of the calibration line | b = \dfrac{\sum (c_i - \bar c)(A_i - \bar A)}{\sum (c_i - \bar c)^2} | | in A = b(εc + …): path length through the cuvette
a | intercept of the calibration line | a = \bar A - b\,\bar c | | line y = a + b c
c | mass concentration | | mg/L
\bar{c} | mean concentration of the standards | | mg/L
c_i | concentration of the i-th standard | | mg/L
A_i | peak area of the i-th standard | | mAU s
A_\mathrm{samp} | peak area of the sample | | mAU s
c_0 | concentration in the original sample | c_0 = f \cdot \dfrac{A_\mathrm{samp} - a}{b} | mg/L
f | dilution factor | | – | by what factor the sample was diluted
R_\mathrm{s} | resolution | R_\mathrm{s} = \dfrac{2\,(t_\mathrm{R,2} - t_\mathrm{R,1})}{w_1 + w_2} | – | at R_s ≥ 1.5 baseline separation
R_\mathrm{s,1} | resolution on the shorter column | | –
R_\mathrm{s,2} | resolution on the longer column | | –
t_\mathrm{R} | retention time | | min | from injection to the peak
t_\mathrm{M} | dead time | t_\mathrm{M} = L/u | min | time of a substance that is not retained
k | retention factor | k = \dfrac{t_\mathrm{R} - t_\mathrm{M}}{t_\mathrm{M}} | – | k = K V_S/V_M
k_1 | retention factor of the first substance | | –
k_2 | retention factor of the second (later) substance | | –
\alpha | selectivity | \alpha = \dfrac{k_2}{k_1} | – | α ≥ 1
H | height of a theoretical plate | H = \dfrac{L}{N} | m
t_\mathrm{R,1} | retention time of the first substance | | min
t_\mathrm{R,2} | retention time of the second substance | | min
w_1 | width of the first peak at the baseline | | min
w_2 | width of the second peak at the baseline | | min
N | number of theoretical plates | | – | N = 16 (t_R/w)²
L | length of the column | | m
L_1 | length of the original column | | m
L_2 | length of the new column | | m
A_x | peak area of the analyte | | mAU s
A_\mathrm{IS} | peak area of the internal standard | | mAU s
:::
