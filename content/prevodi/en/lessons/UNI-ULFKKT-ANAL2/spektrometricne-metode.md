---
izvirnik: 6056a39750d9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a field trip by a lake a fellow student claims: “The first metre of water absorbs $30\,\%$ of the sunlight. So three metres absorb $90\,\%$, and six metres already absorb all of it.” It sounds logical, but it is not true. By the end of the explanation you will be able to calculate how much light really reaches a depth of three metres.

We ask the same question in the laboratory. How much chlorophyll is there in a lake sample? How much zinc does a stream carry away from an abandoned mine? We cannot look inside the sample, but we can measure how much light it lets through. **Spectrometric methods** calculate the concentration from this measurement. They are fast and cheap, which is why they are the most common methods in the analysis of water, soil and air.

## Razlaga

**1. Transmittance.** We shine light of intensity $I_0$ on the sample. On the other side we measure the intensity $I$, which is lower because the sample has absorbed some of the light. The ratio

$$T = \frac{I}{I_0}$$

is called the **transmittance**. It is a number between $0$ and $1$ and is often written as a percentage ($\%T$).

*Hiter preizkus:* the detector shows $I = 20$, and without the sample $I_0 = 80$ (arbitrary units). What is $\%T$? (Odgovor: $25\,\%$.)

**2. Layer by layer.** In our minds we cut the water into equal layers one metre thick. Each layer lets through the same *fraction* of the light falling on it, not the same quantity.

| layer | fraction of light behind the layer | absorbed in total |
|---|---|---|
| 0 m | $1.000$ | $0\,\%$ |
| 1 m | $0.700$ | $30\,\%$ |
| 2 m | $0.490$ | $51\,\%$ |
| 3 m | $0.343$ | $65.7\,\%$ |

The second layer absorbs $30\,\%$ of the remaining $70\,\%$, i.e. only $21\,\%$ of the initial light. The fellow student was wrong because he added the percentages instead of multiplying them. The transmittance falls **exponentially** with thickness and never reaches zero.

:::premisli
How much light would reach a depth of six metres according to this rule? Predict whether it is closer to $0\,\%$ or $10\,\%$.
---
$0.7^6 \approx 0.118$, i.e. approximately $12\,\%$. Six metres do not absorb all the light but about $88\,\%$ of it.
:::

**3. Absorbance.** Multiplying is awkward, so we introduce a logarithm. The **absorbance** is

$$A = -\log_{10} T = \log_{10}\frac{I_0}{I}$$

For the layers in the table we obtain $A = 0.155$; $0.310$ and $0.465$. For successive layers the absorbances **add up**, so the absorbance grows in direct proportion to the thickness.

*Hiter preizkus:* $T = 0.10$. What is $A$? (Odgovor: $1.0$.)

**4. The Beer–Lambert law.** The absorbance is also proportional to the concentration of the absorbing substance: a solution twice as concentrated absorbs the same as a layer of the original twice as thick, since in both cases the light meets twice as many molecules. Both are combined in the **Beer–Lambert law**:

$$A = \varepsilon \, b \, c$$

Here $b$ is the path length through the sample (the thickness of the cuvette, usually $1.00\,\mathrm{cm}$), $c$ the amount concentration in $\mathrm{mol/L}$ and $\varepsilon$ the **molar absorption coefficient** in $\mathrm{L\,mol^{-1}\,cm^{-1}}$. The coefficient $\varepsilon$ is a property of the substance at the chosen wavelength: a large $\varepsilon$ means that the substance absorbs this light strongly.

*Precise statement:* let a parallel beam of monochromatic light pass perpendicularly through a homogeneous, non-scattering solution in which the light is absorbed by a substance of concentration $c$ that does not take part in chemical equilibria, and let the solution be dilute (usually $c < 0.01\,\mathrm{mol/L}$). Then $A = \varepsilon\, b\, c$. *Derivation:* a thin layer of thickness $\mathrm{d}x$ absorbs a fraction of the light proportional to the number of molecules in its path, $\mathrm{d}I = -k\,c\,I\,\mathrm{d}x$, where $k$ is a constant of proportionality (not the gradient of the calibration line from point 7). We separate the variables and integrate from $0$ to $b$: $\ln(I_0/I) = k\,c\,b$. With the base-10 logarithm $A = \log_{10}(I_0/I) = \dfrac{k}{\ln 10}\,b\,c$, i.e. $\varepsilon = k/\ln 10$. Deviations are chemical (equilibria, interactions at high $c$) or instrumental (polychromatic light and stray light). Stray light reaches the detector without passing through the sample and is added to $I_0$ and $I$; because $I$ is smaller, it is increased relatively more, so the measured $A$ is smaller than the true one.

**Additivity of absorbances.** If the solution contains several absorbing substances that do not react with one another, and the Beer–Lambert law holds for each of them, then at every wavelength $A(\lambda) = b\sum_i \varepsilon_i(\lambda)\,c_i$. Proof: in the derivation we now have $\mathrm{d}I = -\big(\sum_i k_i c_i\big) I\,\mathrm{d}x$. A mixture of two substances is therefore determined by measuring at two wavelengths and solving a system of two linear equations.

:::premisli
We dilute a solution to half its concentration and measure it in a cuvette twice as long. What happens to the absorbance?
---
It stays the same. The product $b \cdot c$ does not change: the light meets the same number of molecules along its path.
:::

**5. Calibration line.** In practice we rarely take $\varepsilon$ from tables. We measure a few **standards** of known concentration, plot $A$ against $c$ and obtain a straight line through the origin. We read the concentration of the sample from the line. Linearity holds approximately up to $A \approx 1$; at higher absorbances too little light reaches the detector and the line curves, so we dilute the sample.

*Hiter preizkus:* a standard with $c = 2.0\,\mathrm{mg/L}$ has $A = 0.10$. What is $c$ of a sample with $A = 0.30$? (Odgovor: $6.0\,\mathrm{mg/L}$.)

**6. UV-VIS spectrometry.** Molecules absorb ultraviolet ($200$–$400\,\mathrm{nm}$) and visible light ($400$–$800\,\mathrm{nm}$) when electrons jump to a higher energy state. The spectrometer has a source (a deuterium lamp for UV, a tungsten lamp for VIS), a **monochromator** that selects a single wavelength, a cuvette and a detector.

The graph of $A$ against $\lambda$ is the **absorption spectrum**; its peaks are a few tens of nanometres wide. We measure at the peak, $\lambda_{\max}$, where the method is most sensitive. A solution has the colour complementary to the light absorbed: chlorophyll absorbs blue and red, so it is green. For UV we need quartz cuvettes, because glass absorbs UV.

*Hiter preizkus:* why do we not measure on the slope of the peak? (Odgovor: there a small shift in $\lambda$ changes $A$ strongly.)

**7. Atomic absorption spectrometry (AAS).** Metals in water are ions, which hardly absorb visible light. In AAS we spray the sample into a flame or heat it in a graphite furnace (a small graphite tube heated by an electric current), so that free **atoms** in the ground state are formed. Atoms absorb only at very sharp **lines**, about $0.005\,\mathrm{nm}$ wide. The source is therefore not a lamp with a continuous spectrum but a **hollow cathode lamp** made of the same metal, which emits precisely these lines. We need a separate lamp for each element. The method is very selective: other metals do not absorb at this line. The concentration is again obtained from a calibration line $A = k\,c$.

## Rešeni primeri

### Example 1 (easier): water with algae

A sample of lake water with an algal bloom transmits $40.0\,\%$ of the light at $665\,\mathrm{nm}$. What is the absorbance? What would it be at $\%T = 4.0\,\%$?

**Podatki:** $\%T_1 = 40.0\,\%$, $\%T_2 = 4.0\,\%$, $\lambda = 665\,\mathrm{nm}$
**Iščemo:** absorbances $A_1$ and $A_2$

:::formula
$A = -\log_{10} T$, where $T$ is a fraction (not a percentage)
:::

**Rešitev:**

1. We convert the percentages to fractions: $T_1 = 0.400$, $T_2 = 0.040$.
2. $A_1 = -\log_{10} 0.400 \approx 0.398$.
3. $A_2 = -\log_{10} 0.040 \approx 1.398$; a transmittance ten times smaller adds exactly $1$ to the absorbance.
4. Answer: the absorbances are $0.398$ and $1.40$. The second sample is already above the limit of linearity, so we would dilute it.

### Example 2: chlorophyll in an extract

Chlorophyll from algae is extracted into acetone. In a $1.00\,\mathrm{cm}$ cuvette the extract has an absorbance of $0.312$ at $663\,\mathrm{nm}$. The molar absorption coefficient of chlorophyll a there is $7.8 \cdot 10^4\,\mathrm{L\,mol^{-1}\,cm^{-1}}$, and its molar mass is $893.5\,\mathrm{g/mol}$. What is the concentration in $\mathrm{mol/L}$ and in $\mathrm{mg/L}$?

**Podatki:** $A = 0.312$, $b = 1.00\,\mathrm{cm}$, $\varepsilon = 7.8 \cdot 10^4\,\mathrm{L\,mol^{-1}\,cm^{-1}}$, $M = 893.5\,\mathrm{g/mol}$
**Iščemo:** $c$ and the mass concentration $\gamma$

:::formula
$c = \dfrac{A}{\varepsilon\, b}$, then $\gamma = c \cdot M$
:::

**Rešitev:**

1. We rearrange the Beer–Lambert law for $c$: $c = \dfrac{0.312}{7.8 \cdot 10^4 \cdot 1.00}\,\mathrm{mol/L} = 4.0 \cdot 10^{-6}\,\mathrm{mol/L}$.
2. We convert to mass: $\gamma = 4.0 \cdot 10^{-6}\,\mathrm{mol/L} \cdot 893.5\,\mathrm{g/mol} \approx 3.57 \cdot 10^{-3}\,\mathrm{g/L}$.
3. Answer: the extract contains $4.0 \cdot 10^{-6}\,\mathrm{mol/L}$ of chlorophyll a, which is approximately $3.6\,\mathrm{mg/L}$.

### Example 3 (harder): zinc in a stream below a mine

We determine zinc in a stream by AAS at $213.9\,\mathrm{nm}$. Standards of $0.20$; $0.40$ and $0.60\,\mathrm{mg/L}$ give absorbances of $0.088$; $0.176$ and $0.264$. The sample was too concentrated, so we diluted $5.00\,\mathrm{mL}$ of the water to $50.0\,\mathrm{mL}$. The diluted sample has $A = 0.143$. How much zinc is there in the stream? A sample from another part of the stream gives $A = 0.350$ after the same dilution. How do you measure it correctly, and what dilution do you choose?

**Podatki:** standards $(0.20,\,0.088)$; $(0.40,\,0.176)$; $(0.60,\,0.264)$ in $\mathrm{mg/L}$ and units of $A$; $V_1 = 5.00\,\mathrm{mL}$, $V_2 = 50.0\,\mathrm{mL}$, $A_{\mathrm{samp}} = 0.143$; second sample $A = 0.350$
**Iščemo:** mass concentration of zinc in the stream $\gamma_0$; a suitable dilution of the second sample

:::formula
Calibration line $A = k\,\gamma$; dilution factor $f = \dfrac{V_2}{V_1}$; $\gamma_0 = f \cdot \gamma$
:::

**Rešitev:**

1. Gradient of the line: $k = \dfrac{0.088}{0.20} = 0.44\,\mathrm{L/mg}$; all three standards give the same $k$, so we are in the linear range.
2. Concentration in the diluted sample: $\gamma = \dfrac{0.143}{0.44}\,\mathrm{mg/L} = 0.325\,\mathrm{mg/L}$.
3. Dilution factor: $f = \dfrac{50.0}{5.00} = 10$, because we diluted the sample tenfold.
4. $\gamma_0 = 10 \cdot 0.325\,\mathrm{mg/L} = 3.25\,\mathrm{mg/L}$.
5. Second sample: $A = 0.350$ is above the highest standard ($0.264$). We have not checked linearity outside the range of the standards, so the result serves only as an estimate: $\gamma \approx 0.350/0.44 \approx 0.80\,\mathrm{mg/L}$, in the stream about $8.0\,\mathrm{mg/L}$.
6. For the diluted sample to be below $0.60\,\mathrm{mg/L}$, we need $f \ge 7.95/0.60 \approx 13.3$ ($7.95\,\mathrm{mg/L} = 10 \cdot 0.795\,\mathrm{mg/L}$ is the unrounded estimate from step 5). We choose $f = 20$ ($5.00\,\mathrm{mL}$ to $100.0\,\mathrm{mL}$): the expected concentration is $\approx 0.40\,\mathrm{mg/L}$ and $A \approx 0.175$, the middle of the calibration range, where the uncertainty is smallest.
7. Answer: the stream contains approximately $3.3\,\mathrm{mg/L}$ of zinc. The second sample is diluted again, by a factor of $20$, and measured; the first estimate is about $8\,\mathrm{mg/L}$.

### Example 4: now you – phosphate in a lake

Phosphate in a lake is converted to a blue complex with $\varepsilon = 2.0 \cdot 10^4\,\mathrm{L\,mol^{-1}\,cm^{-1}}$ at $880\,\mathrm{nm}$. Because there is little phosphate, we measure in a $5.00\,\mathrm{cm}$ cuvette. The transmittance is $31.6\,\%$. What is the concentration of phosphate?

**Podatki:** $\varepsilon = 2.0 \cdot 10^4\,\mathrm{L\,mol^{-1}\,cm^{-1}}$, $b = 5.00\,\mathrm{cm}$, $\%T = 31.6\,\%$
**Iščemo:** amount concentration $c$

:::formula
$A = -\log_{10} T$, then $c = \dfrac{A}{\varepsilon\, b}$
:::

**Rešitev:**

1. Transmittance as a fraction: $T = 0.316$.
2. A longer cuvette increases the absorbance, so we can measure even very low concentrations.
3. Calculate $A$ and then $c$ yourself, then check:

:::premisli
What are $A$ and $c$?
---
$A = -\log_{10} 0.316 \approx 0.500$ and $c = \dfrac{0.500}{2.0 \cdot 10^4 \cdot 5.00}\,\mathrm{mol/L} = 5.0 \cdot 10^{-6}\,\mathrm{mol/L}$.
:::

## Pogoste napake

- **“Absorbance is the percentage of light absorbed.”** Anyone who thinks this says that at $A = 0.30$, $30\,\%$ is absorbed. Absorbance is a logarithm: $A = 0.30$ means $T \approx 0.50$, so half is absorbed. Always calculate via $T = 10^{-A}$.
- **Treating transmittance as linear.** If you double $c$ or $b$, $T$ is not halved but squared ($0.60 \to 0.36$). Only the absorbance is linear.
- **Measuring outside the linear range.** At $A$ above approximately $1$ the line is curved and the concentration comes out too low. Dilute the sample and take the dilution factor into account.
- **Forgetting the dilution factor.** From the line you read the concentration in the cuvette, not in the natural sample. Multiply by $V_{\text{final}}/V_{\text{sample}}$.
- **“AAS measures all metals at once.”** A hollow cathode lamp emits the lines of one element, so we change the lamp for each element. AAS measures atoms, not molecules or ions in solution.

## Povzetek

- Transmittance $T = I/I_0$; absorbance $A = -\log_{10} T$.
- Beer–Lambert law: $A = \varepsilon\, b\, c$; the absorbance is proportional to the path length and the concentration, while the transmittance falls exponentially.
- The concentration is obtained from a calibration line based on standards; the linear range extends approximately to $A \approx 1$, otherwise we dilute and multiply by the dilution factor.
- UV-VIS: molecules, broad peaks, we measure at $\lambda_{\max}$; a quartz cuvette for UV.
- AAS: free atoms in a flame or graphite furnace, sharp lines, a separate hollow cathode lamp for each element; a very selective method for metals.

## Za izpit

You must be able to state:

- the definitions of transmittance, absorbance and the molar absorption coefficient, with units;
- the Beer–Lambert law with all its conditions and its derivation from $\mathrm{d}I = -k\,c\,I\,\mathrm{d}x$;
- the additivity of absorbances with its condition, and the determination of a two-component mixture at two wavelengths;
- the causes of deviations (chemical and instrumental) and why stray light lowers the measured $A$;
- the construction of a UV-VIS spectrometer and an AAS instrument, and why AAS needs a hollow cathode lamp.

### Task 1

$1.000\,\mathrm{g}$ of steel is dissolved, the manganese is oxidised to $\mathrm{MnO_4^-}$ and the chromium to $\mathrm{Cr_2O_7^{2-}}$, and the solution is diluted to $250.0\,\mathrm{mL}$. In a $1.00\,\mathrm{cm}$ cuvette we measure $A_{545} = 0.698$ and $A_{440} = 0.385$. The molar absorption coefficients in $\mathrm{L\,mol^{-1}\,cm^{-1}}$ are: $\mathrm{MnO_4^-}$: $\varepsilon_{545} = 2350$, $\varepsilon_{440} = 95$; $\mathrm{Cr_2O_7^{2-}}$: $\varepsilon_{545} = 11$, $\varepsilon_{440} = 370$. $M(\mathrm{Mn}) = 54.94\,\mathrm{g/mol}$, $M(\mathrm{Cr}) = 52.00\,\mathrm{g/mol}$. Calculate the mass fractions of Mn and Cr in the steel.

**Rešitev:**

1. The ions do not react with each other, so the absorbances add up: $0.698 = 2350\,c_1 + 11\,c_2$ and $0.385 = 95\,c_1 + 370\,c_2$ ($c_1$ for $\mathrm{MnO_4^-}$, $c_2$ for $\mathrm{Cr_2O_7^{2-}}$, $b = 1.00\,\mathrm{cm}$).
2. Determinant of the system: $D = 2350 \cdot 370 - 11 \cdot 95 = 868\,455$.
3. $c_1 = \dfrac{0.698 \cdot 370 - 11 \cdot 0.385}{868\,455}\,\mathrm{mol/L} \approx 2.925 \cdot 10^{-4}\,\mathrm{mol/L}$.
4. $c_2 = \dfrac{2350 \cdot 0.385 - 95 \cdot 0.698}{868\,455}\,\mathrm{mol/L} \approx 9.654 \cdot 10^{-4}\,\mathrm{mol/L}$.
5. Check at $545\,\mathrm{nm}$: $2350 \cdot 2.925 \cdot 10^{-4} + 11 \cdot 9.654 \cdot 10^{-4} \approx 0.687 + 0.011 = 0.698$.
6. Manganese: $n = 2.925 \cdot 10^{-4} \cdot 0.2500\,\mathrm{mol} \approx 7.31 \cdot 10^{-5}\,\mathrm{mol}$, $m = 7.31 \cdot 10^{-5} \cdot 54.94\,\mathrm{g} \approx 4.02\,\mathrm{mg}$, $w = 0.402\,\%$.
7. Chromium: each $\mathrm{Cr_2O_7^{2-}}$ has two Cr atoms, so $n(\mathrm{Cr}) = 2 \cdot 9.654 \cdot 10^{-4} \cdot 0.2500\,\mathrm{mol} \approx 4.83 \cdot 10^{-4}\,\mathrm{mol}$, $m \approx 25.1\,\mathrm{mg}$, $w \approx 2.51\,\%$.
8. Answer: the steel contains about $0.40\,\%$ manganese and $2.51\,\%$ chromium.

### Task 2

State the Beer–Lambert law precisely with all its conditions and derive it. Then explain whether stray light that reaches the detector without passing through the sample causes a positive or a negative deviation, and calculate the measured absorbance for true values of $A = 0.50$ and $A = 2.00$ if the stray light amounts to $1.0\,\%$ of $I_0$.

**Rešitev:**

1. Conditions: monochromatic, parallel light perpendicular to the cuvette; a homogeneous, non-scattering, dilute solution; the absorbing substance does not take part in equilibria.
2. The layer $\mathrm{d}x$ absorbs a fraction proportional to the concentration: $\mathrm{d}I/I = -k\,c\,\mathrm{d}x$.
3. Integration from $I_0$ to $I$ and from $0$ to $b$: $\ln(I_0/I) = k\,c\,b$; with $\log_{10}$, $A = \varepsilon\,b\,c$, $\varepsilon = k/\ln 10$.
4. With stray light $I_\mathrm{s}$ the detector measures $A_\mathrm{meas} = \log_{10}\dfrac{I_0 + I_\mathrm{s}}{I + I_\mathrm{s}}$. Because $I_\mathrm{s}$ is relatively more important in the denominator ($I < I_0$), $A_\mathrm{meas} < A$: the deviation is negative.
5. At $A = 0.50$, $I/I_0 = 0.316$: $A_\mathrm{meas} = \log_{10}(1.01/0.326) \approx 0.491$, an error of about $2\,\%$.
6. At $A = 2.00$, $I/I_0 = 0.0100$: $A_\mathrm{meas} = \log_{10}(1.01/0.0200) \approx 1.70$, an error of $15\,\%$.
7. Answer: stray light lowers the measured absorbance, most of all at large $A$; that is why the calibration line bends downwards above $A \approx 1$ and we dilute such concentrated samples.

## Drugače: Uporaba v stroki

**Water analysis.** Nitrate, ammonium and phosphate (with molybdenum blue, as in Example 4) in drinking and waste water are routinely determined photometrically by standardised procedures.

**Pharmacy and biotechnology.** The content of active ingredient in tablets and its release in the dissolution test are measured by UV at $\lambda_{\max}$. The purity of isolated DNA is assessed by the ratio $A_{260}/A_{280}$, which for pure DNA is about $1.8$.

**Trace metals.** Graphite furnace AAS determines lead in blood and cadmium in food at the $\mathrm{µg/L}$ level; for a demanding matrix we use the method of standard addition: known quantities of the metal are added to aliquots of the sample itself, so that the standards and the sample share the same matrix.

## Drugače: Na sliki

Draw the path of the light in the two instruments as a chain:

:::risba skica
opis: Two vertical chains of four boxes each, connected by downward arrows. UV-VIS: lamp with a continuous spectrum, then monochromator, then cuvette with the solution, then detector. AAS: hollow cathode lamp with lines, then flame with atoms, then monochromator, then detector.
območje: 0; 0 .. 14; 10,4
napis: 3,5; 9,7 | UV-VIS | sredina | debelo
napis: 10,5; 9,7 | AAS | sredina | debelo
pravokotnik: 0,5; 7,6 .. 6,5; 9 | oranžna | ozadje
napis: 3,5; 8,6 | lamp | sredina
napis: 3,5; 8 | (continuous spectrum) | sredina
puščica: 3,5; 7,6 -> 3,5; 6,8
pravokotnik: 0,5; 5,4 .. 6,5; 6,8 | zelena | ozadje
napis: 3,5; 6,1 | monochromator | sredina
puščica: 3,5; 5,4 -> 3,5; 4,6
pravokotnik: 0,5; 3,2 .. 6,5; 4,6 | modra | ozadje
napis: 3,5; 3,9 | cuvette with solution | sredina
puščica: 3,5; 3,2 -> 3,5; 2,4
pravokotnik: 0,5; 1 .. 6,5; 2,4 | siva | ozadje
napis: 3,5; 1,7 | detector | sredina
pravokotnik: 7,5; 7,6 .. 13,5; 9 | oranžna | ozadje
napis: 10,5; 8,6 | hollow cathode | sredina
napis: 10,5; 8 | lamp (lines) | sredina
puščica: 10,5; 7,6 -> 10,5; 6,8
pravokotnik: 7,5; 5,4 .. 13,5; 6,8 | modra | ozadje
napis: 10,5; 6,1 | flame with atoms | sredina
puščica: 10,5; 5,4 -> 10,5; 4,6
pravokotnik: 7,5; 3,2 .. 13,5; 4,6 | zelena | ozadje
napis: 10,5; 3,9 | monochromator | sredina
puščica: 10,5; 3,2 -> 10,5; 2,4
pravokotnik: 7,5; 1 .. 13,5; 2,4 | siva | ozadje
napis: 10,5; 1,7 | detector | sredina
:::

In UV-VIS the monochromator stands *before* the sample and selects one colour from the rainbow. In AAS it stands *after* the flame: the flame itself emits light, and the monochromator removes everything except the line of the element.

The graph of $A$ against $c$ is a straight line through the origin that bends downwards at large $A$. The graph of $T$ against $c$ is a curve that, like the shadow in an ever deeper lake, approaches zero but never reaches it.

## Drugače: Bolj natančno

The derivation in the explanation assumes monochromatic light, a dilute solution without interactions between molecules, and a substance that does not take part in equilibria. Deviations arise from the finite bandwidth of the monochromator, from stray light that reaches the detector without passing through the sample, and from chemical equilibria (e.g. protolysis of the dye).

In AAS the absorption line is only about $0.005\,\mathrm{nm}$ wide, whereas the bandwidth of the monochromator is about $0.2\,\mathrm{nm}$. From a continuous source the atoms would absorb only a tiny fraction of the light in this band, so the signal would hardly change. A hollow cathode lamp emits a line narrower than the absorption line, so the Beer–Lambert law also holds for atoms. A graphite furnace keeps the atoms in the path of the beam for longer than a flame, so it reaches limits of detection $100$ to $1000$ times lower.

## Preveri se

? A laboratory would like to determine lead and cadmium in the same sample by AAS. Which of the following is true?
- With one lamp with a continuous spectrum we measure several metals at once.
~ This is true for UV-VIS. Atomic lines are so narrow that we need a source that emits precisely the line of the chosen element.
+ For each element we need a hollow cathode lamp made of that element.
- It measures the absorption of ions in solution, so a flame is not necessary.
~ Ions in solution do not absorb at the atomic lines. A flame or graphite furnace produces free atoms.
> A hollow cathode lamp emits sharp lines of the same element, which are absorbed by the atoms in the flame.

? A solution has $\varepsilon = 2.0 \cdot 10^4\,\mathrm{L\,mol^{-1}\,cm^{-1}}$, $b = 1.00\,\mathrm{cm}$ and $c = 2.5 \cdot 10^{-5}\,\mathrm{mol/L}$. What is the absorbance?
- $0.50\,\%$
~ Absorbance is not a percentage; it is a dimensionless number.
+ $0.50$
- $0.32$
~ $0.32$ is the transmittance $T = 10^{-0.50}$, not the absorbance.
- $8.0 \cdot 10^{8}$
~ You divided by the concentration instead of multiplying. The law is $A = \varepsilon\, b\, c$.
> $A = 2.0 \cdot 10^4 \cdot 1.00 \cdot 2.5 \cdot 10^{-5} = 0.50$.

? A fellow student writes: “In a $1\,\mathrm{cm}$ cuvette the sample has a transmittance of $0.60$. In a $2\,\mathrm{cm}$ cuvette the transmittance will be $0.60/2 = 0.30$.” Where is the mistake?
- There is no mistake; transmittance is inversely proportional to thickness.
~ It is the absorbance that is proportional to the thickness, not the transmittance. The second layer transmits a fraction of the already weakened light.
+ It is the absorbance that doubles, so the new transmittance is $0.60^2 = 0.36$.
- The transmittance does not change, because the concentration is the same.
~ A longer path means more molecules in the path of the beam, so more light is absorbed.
> $A$ doubles from $0.222$ to $0.444$, which gives $T = 0.36$. Fractions are multiplied, not divided.

? In what respect do UV-VIS and AAS differ most?
- UV-VIS does not use the Beer–Lambert law, AAS does.
~ Both methods are based on the same law $A = \varepsilon\, b\, c$, or the calibration line $A = k\,c$.
- AAS measures molecules, UV-VIS atoms.
~ Exactly the opposite: UV-VIS measures molecules in solution, AAS free atoms.
+ UV-VIS measures molecules with broad peaks, AAS free atoms with very sharp lines.
> Because of the sharp lines AAS is very selective for individual metals, while UV-VIS is suitable for coloured or UV-active molecules.

? In a UV-VIS measurement a rainwater sample has $A = 1.8$, outside the calibration line (up to $A = 1.0$). What do you do?
- I calculate the concentration from the absorbance, since the law holds at all $A$.
~ At large $A$ too little light reaches the detector and the line curves. The result would be wrong.
+ I dilute the sample, measure it again and multiply the result by the dilution factor.
- I use a longer cuvette to make the measurement more accurate.
~ A longer cuvette increases the absorbance even more. For a sample that is too concentrated you need a shorter cuvette or a dilution.
> By diluting you bring $A$ into the linear range; the concentration in the original sample is obtained by multiplying by the dilution factor.

:::simboli
T | transmittance | T = \frac{I}{I_0} | – | a number between 0 and 1; as a percentage %T
I | intensity of the light behind the sample | | | in arbitrary detector units, the same as for I₀
I_0 | intensity of the light in front of the sample (incident intensity) | | | in arbitrary detector units
A | absorbance | A = -\log_{10} T = \varepsilon\, b\, c | – | linear approximately up to A ≈ 1
\varepsilon | molar absorption coefficient | \varepsilon = \frac{A}{b\, c} | L\,mol^{-1}\,cm^{-1} | a property of the substance at the chosen wavelength
b | path length through the sample (thickness of the cuvette) | | cm | usually 1.00 cm
c | amount concentration | c = \frac{A}{\varepsilon\, b} | mol/L
\gamma | mass concentration | \gamma = c \cdot M | g/L | in waters often in mg/L
\gamma_0 | mass concentration in the original sample | \gamma_0 = f \cdot \gamma | mg/L
M | molar mass | | g/mol
k | gradient of the calibration line | k = \frac{A}{\gamma} | L/mg | read from the standards
f | dilution factor | f = \frac{V_2}{V_1} | – | by what factor the sample was diluted
V_1 | volume of the sample pipetted | | mL
V_2 | volume of the flask after dilution | | mL
:::
