---
izvirnik: 88039688e1cd
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to begin with. We immerse a glass pH electrode and a reference electrode in a buffer with $\mathrm{pH} = 4$. The pair should give about $177\,\mathrm{mV}$. Instead of a pH meter we take a decent handheld multimeter with an internal resistance of $10\,\mathrm{M\Omega}$ and read $8\,\mathrm{mV}$. We change the buffer, clean the terminals and take another multimeter of the same type: again $8\,\mathrm{mV}$. The electrode is faultless, and so is the multimeter. Where did $95\,\%$ of the voltage go? Before you read on, try to answer using Ohm's law. Hint: the glass membrane has a resistance of about $200\,\mathrm{M\Omega}$.

If you solve the puzzle, you understand why a pH meter contains a special amplifier. You find the same measuring chain in a power station, where the feedwater of a steam boiler is checked for traces of sodium before it damages the turbine, in a hospital, where sodium and potassium in blood are measured, and in a drinking-water laboratory, where fluoride is determined. In all of these the signal is not light, as in spectrometry, but a voltage, from a few millivolts to a few hundred millivolts.

## Razlaga

We build the method from small blocks. Most end with a line **Check**, which you use to see whether the block holds.

### Block 1: what we actually measure

**Electroanalytical methods** determine substances from electrical quantities in an electrochemical cell.

| Method | What we measure |
|---|---|
| potentiometry | voltage |
| voltammetry | current |
| coulometry | charge |
| conductometry | conductance |

The voltage tells us the activity of a chosen ion, the current the concentration of a substance reacting at the electrode, the charge its amount, and the conductance the total ion content.

In voltammetry we impose the voltage and vary it; if it is constant, the method is called **amperometry**.

**Definition.** **Potentiometry** is the measurement of the voltage between two electrodes under conditions in which a negligible current flows through the cell. The **indicator (measuring) electrode** responds to the analyte, while the **reference electrode** has a constant potential:

$$E = E_{\mathrm{meas}} - E_{\mathrm{ref}} + E_{\mathrm{d}}$$

$E_{\mathrm{d}}$ is the **liquid junction potential** at the contact between the sample and the solution of the reference electrode. It arises because ions travel through the junction at different speeds.

Why without current? Let us solve the puzzle. The membrane with resistance $R_\mathrm{m}$ and the voltmeter with internal resistance $R_\mathrm{v}$ are connected in series, so they form a voltage divider:

$$U = E\,\frac{R_\mathrm{v}}{R_\mathrm{v} + R_\mathrm{m}}$$

For the multimeter: $177 \cdot 10/(10 + 200) = 8.4\,\mathrm{mV}$. Most of the voltage remains across the membrane. A pH meter therefore has an input resistance of the order of $10^{12}\,\Omega$, and the error due to the divider falls to about $0.02\,\%$. In addition, a current would change the composition near the electrodes.

**Preizkus:** would the same multimeter correctly measure a $1.5$-volt battery with an internal resistance below $1\,\Omega$? (Yes, since $R_\mathrm{v} \gg R_\mathrm{m}$.)

### Block 2: the reference electrode

The most common is $\mathrm{Ag\,|\,AgCl(s)\,|\,KCl}$ with the half-reaction $\mathrm{AgCl + e^- \rightleftharpoons Ag + Cl^-}$. At $25\,^\circ\mathrm{C}$ its potential is

$$E_{\mathrm{ref}} = E^\circ(\mathrm{AgCl/Ag}) - 0.0592\,\mathrm{V} \cdot \log a(\mathrm{Cl^-})$$

The activity of chloride in the internal solution is large and practically constant, so the potential is constant too: $+0.197\,\mathrm{V}$ against the standard hydrogen electrode for saturated $\mathrm{KCl}$. The calomel electrode works similarly ($+0.241\,\mathrm{V}$). We choose $\mathrm{KCl}$ because the ions $\mathrm{K^+}$ and $\mathrm{Cl^-}$ are almost equally fast and $E_{\mathrm{d}}$ is small.

**Preizkus:** some $\mathrm{KCl}$ leaks from the electrode. Does it make sense to use it for measuring traces of chloride? (Not directly; we use a double junction with a different electrolyte, e.g. $\mathrm{KNO_3}$.)

### Block 3: the Nernst equation for the indicator electrode

For the half-reaction $\mathrm{ox} + z\,\mathrm{e^-} \rightleftharpoons \mathrm{red}$ at equilibrium

$$E = E^\circ + \frac{RT}{zF}\ln\frac{a_\mathrm{ox}}{a_\mathrm{red}}$$

There are three kinds of metal electrodes, which differ in what determines the ratio:

- **first kind:** a metal in a solution of its own ions, $\mathrm{Ag\,|\,Ag^+}$, measures $a(\mathrm{Ag^+})$;
- **second kind:** a metal with its sparingly soluble salt, $\mathrm{Ag\,|\,AgCl}$, measures $a(\mathrm{Cl^-})$, because chloride determines $a(\mathrm{Ag^+})$ via the solubility product;
- **redox electrode:** inert platinum measures the ratio of the forms in solution, e.g. $\mathrm{Fe^{3+}/Fe^{2+}}$.

The equation contains the **activity** $a_i = \gamma_i c_i/c^\circ$, where $\gamma_i$ is the activity coefficient and $c^\circ = 1\,\mathrm{mol/L}$. The electrode does not “count” all the particles of the analyte but responds to the free ions. Because $\gamma_i$ depends on the **ionic strength** of the solution (a measure of the concentration and charge of all the ions in it), we add the same excess of an inert electrolyte to the samples and standards. Then $\gamma_i$ is approximately the same everywhere, it is absorbed into the constant, and we may calibrate the electrode simply with concentrations.

**Preizkus:** a platinum wire is in a solution in which $a(\mathrm{Fe^{3+}}) = a(\mathrm{Fe^{2+}})$. What is its potential? (The logarithm is $0$, so $E^\circ = 0.77\,\mathrm{V}$.)

### Block 4: the ion-selective electrode

**Definition.** An **ion-selective electrode** (ISE) is an indicator electrode with a membrane across which a potential difference develops that depends mainly on the activity of a chosen ion.

Electrons do not pass through the membrane in this process. In a polymer membrane the chosen ion is bound by an **ionophore**, a molecule that fits it. Examples of membranes:

| Membrane | Ion |
|---|---|
| special glass | $\mathrm{H^+}$, $\mathrm{Na^+}$ |
| $\mathrm{LaF_3}$ crystal doped with $\mathrm{Eu^{2+}}$ | $\mathrm{F^-}$ |
| polymer with the ionophore valinomycin | $\mathrm{K^+}$ |

**Theorem.** Let the ion $i$ with charge $z_i$ (including the sign) be the only one that passes between the solution and the membrane surface, let there be equilibrium at both surfaces, and let the membrane be the same in its interior and at both surfaces. Then the difference between the internal solution and the sample is

$$E_\mathrm{M} = \frac{RT}{z_iF}\ln\frac{a_i(\text{sample})}{a_i(\text{inside})}$$

**Proof.** The electrochemical potential of an ion is the sum of its chemical potential and the electrical work $z_iF\varphi$. At equilibrium it is the same in the solution and in the membrane:

$$\mu_i^\circ + RT\ln a_i + z_iF\varphi = \mu_{i,\mathrm{m}} + z_iF\varphi_\mathrm{m}$$

Hence $\varphi_\mathrm{m} - \varphi = \text{const.} + \frac{RT}{z_iF}\ln a_i$ on each side separately, and the constant is the same on both. We subtract the expression for the inner side from the one for the sample: $\varphi_\mathrm{m}$ and the constant drop out, leaving $\varphi_\text{inside} - \varphi_\text{sample} = E_\mathrm{M}$. $\blacksquare$

The internal solution is constant, so all the constant contributions combine into one constant $K$:

$$E = K + S\log a_i$$

$$S = \frac{RT\ln 10}{z_iF}$$

The **slope** $S$ at $25\,^\circ\mathrm{C}$ equals $59.2\,\mathrm{mV}/z_i$: for $\mathrm{Na^+}$ $+59.2$, for $\mathrm{Ca^{2+}}$ $+29.6$, for $\mathrm{F^-}$ $-59.2\,\mathrm{mV}$ per decade of activity. For a glass electrode $\log a(\mathrm{H^+}) = -\mathrm{pH}$ and $E = K - 59.2\,\mathrm{mV} \cdot \mathrm{pH}$.

:::premisli
A little acid drips into a sample in which you are measuring fluoride, and the pH falls to $2$. The total concentration of fluoride is the same. Which way does the voltage of the fluoride electrode move?
---
Upwards. At $\mathrm{pH} = 2$ most of the fluoride is in the form of $\mathrm{HF}$ ($\mathrm{p}K_\mathrm{a} \approx 3.2$), and there are fewer free $\mathrm{F^-}$ ions. The slope is negative, so a lower activity means a higher voltage, and the electrode would show too little fluoride. That is why we measure in a buffer with a pH of about $5$ to $5.5$.
:::

### Block 5: selectivity and limit of detection

No “selective” material is perfect. The effect of an interfering ion $j$ is described by the **Nikolsky–Eisenman equation**; for ions with equal charge it is

$$E = K + S\log\left(a_i + k_{ij}a_j\right)$$

The **selectivity coefficient** $k_{ij}$ tells us how many times more strongly the electrode responds to $j$ than to $i$. For $k_{ij} = 10^{-3}$, an interfering ion needs a thousand times the activity to give the same contribution as the analyte. The coefficient depends on the measurement conditions, so it is an estimate, not a constant of nature.

:::risba graf
opis: Calibration curve of an ion-selective electrode for a monovalent cation. The horizontal axis shows log a from −7.5 to −1, the vertical axis the voltage in millivolts. At high activities it is a straight line with a slope of 59.2 mV per decade. At low activities the curve levels off at a value determined by the interfering ion. The extensions of the two straight parts intersect at log a = {d}, which is the limit of detection. The slider changes the contribution of the interfering ion.
x: -7,5 .. -1 | 1 | log a
y: -100 .. 400 | 100 | E / mV
drsnik: d | -6,5 .. -3 | 0,5 | -5 | log of the interfering ion's contribution
f: 400 + 59,2*x | siva črtkano
f: 400 + 59,2*d | siva črtkano
f: 400 + 59,2*log(10^x + 10^d) | modra debelo
točka: d; 400 + 59,2*d | limit of detection | desno pod
podnapis: Contribution of the interfering ion at log a = {d}: below this value the electrode can hardly distinguish the analyte any more
:::

The **limit of detection** is the activity at which the extensions of the two straight parts of the curve intersect. Increase the contribution of the interfering ion: the flat part rises and the usable range becomes shorter.

**Preizkus:** a potassium electrode with $k = 10^{-4}$ for sodium is in serum with $4\,\mathrm{mmol/L}$ of $\mathrm{K^+}$ and $140\,\mathrm{mmol/L}$ of $\mathrm{Na^+}$. Is sodium a problem? (It contributes as much as $0.014\,\mathrm{mmol/L}$ of potassium, which is $0.35\,\%$; usually not.)

### Block 6: from millivolts to concentration

We do not calculate the constant $K$; instead we **calibrate** the electrode. There are three routes:

1. **Calibration line:** $E$ against $\log c$ for standards with the same ionic strength as the sample. For a pH meter two buffers that bracket the sample are enough.
2. **Standard addition:** we add a known amount of analyte to the sample and measure the change in voltage. The background of the sample stays almost the same.
3. **Potentiometric titration:** the electrode only shows where the jump is; the amount is given by the volume of titrant used. This route is therefore generally more accurate than a direct reading.

How accurate is a direct reading? From $a = 10^{(E-K)/S}$ it follows for a small voltage error that

$$\frac{\Delta a}{a} \approx \frac{\ln 10}{|S|}\,\Delta E$$

For $1\,\mathrm{mV}$ this is approximately $3.9\,\%$ for a monovalent and $7.8\,\%$ for a divalent ion. The error is **relative**: it is the same at high and low activity, as long as we are on the straight part of the curve.

In standard addition $K$ drops out of the difference between the two voltages, but the error also depends on the size of the addition. The sketch shows the toothpaste sample that you will calculate in Example 3. First shift the constant $K$ and compare the methods, then reduce the addition and watch how the range of the result widens.

:::skica standardni-dodatek/dodatek
opis: Interactive sketch. The learner changes the shift of the electrode constant from −10 to +10 mV and the addition of standard from 0.05 to 5 mL. At the start the shift is 0, the addition 1.00 mL, the voltage change −31.9 mV, and both methods give 1470 mg/kg of fluoride. With a shift of +10 mV the calibration line shows only 990 mg/kg, while standard addition still gives 1470. With an addition of 0.10 mL the voltage changes by only 5.8 mV, and an error of 1 mV gives a result between 1230 and 1810 mg/kg.
:::

:::premisli
The slope of the electrode is proportional to $T$. A pH meter has a temperature sensor and corrects the slope itself. You calibrated it at $25\,^\circ\mathrm{C}$, and now you are measuring hot boiler water at $60\,^\circ\mathrm{C}$. Does it display the pH that the same water would have at $25\,^\circ\mathrm{C}$?
---
No. The correction only takes care of converting millivolts to pH. At $60\,^\circ\mathrm{C}$ the water really does have a different pH, because protolytic equilibria, including the ionic product of water, shift with temperature. That is why we record the temperature with the result, or else cool the sample first.
:::

## Rešeni primeri

### Example 1 (easier)

A food laboratory monitors the souring of yoghurt. At $25\,^\circ\mathrm{C}$ a glass electrode gives a voltage of $-1.5\,\mathrm{mV}$ in a buffer with $\mathrm{pH} = 7.00$, $+171.5\,\mathrm{mV}$ in a buffer with $\mathrm{pH} = 4.01$, and $+143.0\,\mathrm{mV}$ in yoghurt at the same temperature. What is the slope as a percentage of the theoretical one, and what is the pH of the yoghurt?

**Podatki:** $E_7 = -1.5\,\mathrm{mV}$, $E_4 = +171.5\,\mathrm{mV}$, $E_x = +143.0\,\mathrm{mV}$, buffers $7.00$ and $4.01$, theoretical slope $-59.2\,\mathrm{mV}$ per pH unit
**Iščemo:** slope and $\mathrm{pH}_x$

:::formula
$S_\mathrm{pH} = \dfrac{E_7 - E_4}{7.00 - 4.01}, \qquad \mathrm{pH}_x = 7.00 + \dfrac{E_x - E_7}{S_\mathrm{pH}}$
:::

**Rešitev:**

1. $S_\mathrm{pH} = \dfrac{-1.5 - 171.5}{2.99} = -57.86\,\mathrm{mV}$ per pH unit.
2. Fraction of the theoretical slope: $57.86/59.2 = 0.977$, i.e. $97.7\,\%$. The electrode is in good condition.
3. $\mathrm{pH}_x = 7.00 + \dfrac{143.0 + 1.5}{-57.86} = 4.50$ (we use the measured slope, not the theoretical one).
4. Answer: the yoghurt has $\mathrm{pH} = 4.50$. The value lies between the buffers, so the calibration is suitable.

### Example 2

An environmental health engineer is checking fluoride in drinking water. He mixes $25.0\,\mathrm{mL}$ of water with $25.0\,\mathrm{mL}$ of TISAB solution, and does the same with two standards. TISAB adjusts the pH to about $5.5$, evens out the ionic strength and, with a complexing agent, releases fluoride from its compounds with $\mathrm{Al^{3+}}$ and $\mathrm{Fe^{3+}}$. The standard $1.00 \cdot 10^{-5}\,\mathrm{mol/L}$ gives $152.0\,\mathrm{mV}$, the standard $1.00 \cdot 10^{-4}\,\mathrm{mol/L}$ gives $94.0\,\mathrm{mV}$, and the sample $117.5\,\mathrm{mV}$ (the concentrations are those before mixing). Does the water comply with the limit value of $1.5\,\mathrm{mg/L}$?

**Podatki:** $E_1 = 152.0\,\mathrm{mV}$ at $c_1 = 1.00 \cdot 10^{-5}\,\mathrm{mol/L}$, $E_2 = 94.0\,\mathrm{mV}$ at $c_2 = 1.00 \cdot 10^{-4}\,\mathrm{mol/L}$, $E_x = 117.5\,\mathrm{mV}$, $M(\mathrm{F}) = 19.00\,\mathrm{g/mol}$, equal dilution with TISAB
**Iščemo:** $c_x$ and the mass concentration of fluoride

:::formula
$S = \dfrac{E_2 - E_1}{\log c_2 - \log c_1}, \qquad \log c_x = \log c_2 + \dfrac{E_x - E_2}{S}$
:::

**Rešitev:**

1. The standards are exactly one decade apart: $S = 94.0 - 152.0 = -58.0\,\mathrm{mV}$ (negative, because the analyte is an anion).
2. $\log c_x = -4 + \dfrac{117.5 - 94.0}{-58.0} = -4.405$.
3. $c_x = 10^{-4.405} = 3.94 \cdot 10^{-5}\,\mathrm{mol/L}$. We do not correct for the dilution, because it was the same for the standards.
4. Mass concentration: $3.94 \cdot 10^{-5} \cdot 19.00 \cdot 1000 = 0.75\,\mathrm{mg/L}$.
5. Answer: the water contains approximately $0.75\,\mathrm{mg/L}$ of fluoride and complies with the limit.

### Example 3 (exam level)

A pharmaceutical company is checking a toothpaste with sodium fluoride that is labelled as containing $1450\,\mathrm{mg/kg}$ of fluoride. $0.2000\,\mathrm{g}$ of the paste is dispersed in TISAB and made up to $100.0\,\mathrm{mL}$; all the fluoride passes into solution. The electrodes are immersed in $50.0\,\mathrm{mL}$ of this solution. After the addition of $1.00\,\mathrm{mL}$ of $\mathrm{NaF}$ standard with a concentration of $0.0200\,\mathrm{mol/L}$ the voltage falls by $31.9\,\mathrm{mV}$. The slope of the electrode is $-58.5\,\mathrm{mV}$. Derive the equation for standard addition and calculate the fluoride content.

**Podatki:** $m = 0.2000\,\mathrm{g}$, $V_b = 100.0\,\mathrm{mL}$, $V_x = 50.0\,\mathrm{mL}$, $V_s = 1.00\,\mathrm{mL}$, $c_s = 0.0200\,\mathrm{mol/L}$, $\Delta E = -31.9\,\mathrm{mV}$, $S = -58.5\,\mathrm{mV}$, $M(\mathrm{F}) = 19.00\,\mathrm{g/mol}$
**Iščemo:** $c_x$ and the fluoride content in $\mathrm{mg/kg}$

:::formula
$\Delta E = S\log\dfrac{c_xV_x + c_sV_s}{c_x(V_x + V_s)}$
:::

**Rešitev:**

1. Before the addition $E_1 = K + S\log c_x$, after it $E_2 = K + S\log\dfrac{c_xV_x + c_sV_s}{V_x + V_s}$. On subtraction $K$ drops out if the ionic strength does not change; that is why we need the equation in the box.
2. We write $r = 10^{\Delta E/S}$: $r = 10^{31.9/58.5} = 3.51$.
3. From $r\,c_x(V_x + V_s) = c_xV_x + c_sV_s$ we express

$$c_x = \frac{c_sV_s}{r(V_x + V_s) - V_x}$$

4. $c_x = \dfrac{0.0200 \cdot 1.00}{3.51 \cdot 51.0 - 50.0} = 1.55 \cdot 10^{-4}\,\mathrm{mol/L}$.
5. The flask contains $1.55 \cdot 10^{-4} \cdot 0.1000 \cdot 19.00 \cdot 1000 = 0.2945\,\mathrm{mg}$ of fluoride.
6. Content: $0.2945/(0.2000 \cdot 10^{-3}) = 1.47 \cdot 10^3\,\mathrm{mg/kg}$.
7. Answer: the paste contains about $1470\,\mathrm{mg/kg}$ of fluoride, $1.5\,\%$ above the declared value. An error of $1\,\mathrm{mV}$ in $\Delta E$ would change the result by more than $5\,\%$, so the deviation from the declared value lies within the uncertainty.

### Example 4: your turn

A power station monitors sodium in the steam condensate at $1.0\,\mathrm{\mu g/L}$. A sodium glass electrode responds more strongly to $\mathrm{H^+}$ than to $\mathrm{Na^+}$: $k_{\mathrm{Na,H}} = 20$. What is the minimum pH the sample must have so that $\mathrm{H^+}$ ions contribute at most $5\,\%$ of the sodium contribution to the signal?

**Podatki:** $\gamma(\mathrm{Na^+}) = 1.0\,\mathrm{\mu g/L}$, $M(\mathrm{Na}) = 22.99\,\mathrm{g/mol}$, $k_{\mathrm{Na,H}} = 20$, permitted fraction $0.05$; activities are equal to concentrations (very dilute)
**Iščemo:** lowest pH

:::formula
$k_{\mathrm{Na,H}}\,a(\mathrm{H^+}) \le 0.05\,a(\mathrm{Na^+})$
:::

**Rešitev:**

1. $c(\mathrm{Na^+}) = 1.0 \cdot 10^{-6}/22.99 = 4.35 \cdot 10^{-8}\,\mathrm{mol/L}$.
2. The condition follows from the brackets in the Nikolsky–Eisenman equation: the second term must be small compared with the first.
3. Express $a(\mathrm{H^+})$ and calculate the pH.

:::premisli
A sodium electrode has $k_{\mathrm{Na,H}} = 20$, and the sample contains $4.35 \cdot 10^{-8}\,\mathrm{mol/L}$ of $\mathrm{Na^+}$. What is the lowest pH at which $\mathrm{H^+}$ contributes at most $5\,\%$ of the sodium contribution, and how do we reach it without contaminating the sample with sodium?
---
$a(\mathrm{H^+}) \le \dfrac{0.05 \cdot 4.35 \cdot 10^{-8}}{20} = 1.09 \cdot 10^{-10}$, so $\mathrm{pH} \ge 9.96$, i.e. about $10$.

We must not achieve this with $\mathrm{NaOH}$, because we would be adding the analyte. A volatile sodium-free base, for example ammonia or diisopropylamine, is added to the sample.
:::

## Pogoste napake

- **“A higher voltage means more analyte.”** This is true for cations. For fluoride, chloride and nitrate the slope is negative, so a higher voltage means less of the anion. Before calculating, write down the sign of $S$.
- **A slope of $59\,\mathrm{mV}$ for every ion.** Anyone who uses $59$ instead of $29.6\,\mathrm{mV}$ for $\mathrm{Ca^{2+}}$ gets only the square root of the true activity ratio.
- **The electrode supposedly measures the total concentration.** Fluoride in $\mathrm{HF}$ or in a complex with $\mathrm{Al^{3+}}$ does not exist for it. TISAB is therefore not “some solution for diluting” but a condition for a correct result.
- **Calibration with only one buffer.** One point corrects the constant $K$ but says nothing about the slope. An aged electrode with a slope of $50\,\mathrm{mV}$ will read correctly at the buffer but not elsewhere.
- **Temperature compensation “corrects everything”.** It corrects the slope, but not the real change in the pH of the sample with temperature.

## Povzetek

- **Potentiometry** measures the voltage between an indicator and a reference electrode at negligible current.
- The **voltmeter** must have a much higher resistance than the membrane.
- An **ion-selective electrode** responds to the activity of the free ion:

$$E = K + S\log a_i$$

- The **slope** at $25\,^\circ\mathrm{C}$ is $S = 59.2\,\mathrm{mV}/z_i$, negative for anions.
- An **interfering ion** (equal charge) contributes $k_{ij}a_j$:

$$E = K + S\log(a_i + k_{ij}a_j)$$

- **Sample chemistry:** equal ionic strength, suitable pH, no complexes (TISAB for fluoride).
- **Determination:** calibration line, standard addition or titration.
- An **error** of $1\,\mathrm{mV}$ means approximately $4\,\%$ for a monovalent and $8\,\%$ for a divalent ion.

## Za izpit

You must be able to state:

- the definitions of potentiometry, the indicator electrode and the reference electrode, and the role of the liquid junction potential;
- why we measure without current and how large the resistance of the voltmeter must be;
- the derivation of the membrane potential with its conditions, and the theoretical slope;
- the Nikolsky–Eisenman equation, the meaning of $k_{ij}$ and the definition of the limit of detection;
- what TISAB does and when we choose standard addition or titration;
- the relationship between the voltage error and the relative error of the activity.

### Task 1

A clinical analyser measures sodium directly in plasma with an ion-selective electrode. Two calibrators with the ionic strength of plasma contain $100.0$ and $160.0\,\mathrm{mmol/L}$ of $\mathrm{Na^+}$ and give $20.0$ and $31.8\,\mathrm{mV}$ respectively, and the sample gives $30.3\,\mathrm{mV}$. a) Calculate the slope and the concentration of $\mathrm{Na^+}$ in the plasma **water**. b) In healthy plasma water makes up $93\,\%$ of the volume, so the analyser converts the result to a litre of normal plasma. What does it display? c) The sample is very fatty and contains only $80\,\%$ water. Another analyser measures out a known volume of plasma, dilutes it strongly and measures the total amount of sodium per litre of plasma. What does it display, and which value is more important for the patient? d) How large an error in b) is caused by a voltage error of $0.2\,\mathrm{mV}$?

**Rešitev:**

1. a) $S = \dfrac{31.8 - 20.0}{\log(160.0/100.0)} = \dfrac{11.8}{0.2041} = 57.8\,\mathrm{mV}$, which is close to the theoretical $59.2\,\mathrm{mV}$ at $25\,^\circ\mathrm{C}$.
2. $\log\dfrac{c_x}{100.0} = \dfrac{30.3 - 20.0}{57.8} = 0.178$, so $c_x = 100.0 \cdot 10^{0.178} = 150.7\,\mathrm{mmol/L}$ of water.
3. b) $0.93 \cdot 150.7 = 140\,\mathrm{mmol/L}$, a perfectly usual value.
4. c) A litre of the fatty plasma contains only $0.80\,\mathrm{L}$ of water, so the total concentration is $0.80 \cdot 150.7 = 121\,\mathrm{mmol/L}$.
5. The second result shows an apparent sodium deficiency (pseudohyponatraemia). Cells sense the activity in the plasma water, and this is normal, so the direct result is more important. The methods measure two different quantities; neither is faulty.
6. d) Error factor: $10^{0.2/57.8} = 1.008$, i.e. $0.8\,\%$ or about $1.1\,\mathrm{mmol/L}$.
7. Answer: the direct method displays $140$, the indirect one $121\,\mathrm{mmol/L}$. Even $0.2\,\mathrm{mV}$ means $1.1\,\mathrm{mmol/L}$, which is why such analysers often calibrate themselves automatically.

### Task 2

a) State the conditions precisely and derive the equation for the potential of an ion-selective membrane. b) From it derive the slope and calculate it for $\mathrm{Ca^{2+}}$ at $37\,^\circ\mathrm{C}$. c) Derive the relative error of the activity due to a small voltage error. d) Explain whether the following is true: “Diluting the sample reduces the relative error of direct potentiometry.”

**Rešitev:**

1. a) Conditions: only the ion $i$ crosses the surface, there is equilibrium at both surfaces, the composition of the membrane is the same at both surfaces, and the current is negligible.
2. From the equality of the electrochemical potentials: $\varphi_\mathrm{m} - \varphi = \text{const.} + \dfrac{RT}{z_iF}\ln a_i$ for the sample and for the internal solution.
3. We subtract the expressions: $E_\mathrm{M} = \varphi_\text{inside} - \varphi_\text{sample} = \dfrac{RT}{z_iF}\ln\dfrac{a_i(\text{sample})}{a_i(\text{inside})}$.
4. b) The internal activity is constant and $\ln a = \ln 10 \cdot \log a$, so $S = \dfrac{RT\ln 10}{z_iF}$.
5. For $\mathrm{Ca^{2+}}$ at $310.15\,\mathrm{K}$: $S = \dfrac{8.314 \cdot 310.15 \cdot 2.3026}{2 \cdot 96\,485} = 0.0308\,\mathrm{V}$, i.e. $30.8\,\mathrm{mV}$ per decade.
6. c) We differentiate $E = K + \dfrac{S}{\ln 10}\ln a$: $\mathrm{d}E = \dfrac{S}{\ln 10} \cdot \dfrac{\mathrm{d}a}{a}$, i.e. $\dfrac{\Delta a}{a} \approx \dfrac{\ln 10}{|S|}\,\Delta E$.
7. d) It is not true. The expression does not contain the activity, so on the linear part the error for a given $\Delta E$ is the same before and after dilution. Excessive dilution is even harmful: we approach the limit of detection, where the curve levels off and the same $\Delta E$ means a larger error.

### Task 3

Chloride is determined in the cooling water of a power station because it accelerates the corrosion of stainless steel. $100.0\,\mathrm{mL}$ of water is titrated with $0.0200\,\mathrm{mol/L}$ $\mathrm{AgNO_3}$; the voltage of a silver electrode is measured against $\mathrm{Ag/AgCl}$ with saturated $\mathrm{KCl}$ ($+0.197\,\mathrm{V}$) and a double junction. The equivalence point is at $14.10\,\mathrm{mL}$. Data at $25\,^\circ\mathrm{C}$: $E^\circ(\mathrm{Ag^+/Ag}) = +0.799\,\mathrm{V}$, $K_\mathrm{sp}(\mathrm{AgCl}) = 1.8 \cdot 10^{-10}$, $M(\mathrm{Cl}) = 35.45\,\mathrm{g/mol}$. There are no other ions that would form a precipitate with $\mathrm{Ag^+}$; use concentrations as activities. a) Calculate the mass concentration of chloride. b) Calculate the voltage at $7.05\,\mathrm{mL}$, at the equivalence point and at $15.10\,\mathrm{mL}$. c) Why do we need a double junction?

**Rešitev:**

1. a) $n(\mathrm{Cl^-}) = 0.0200 \cdot 14.10 = 0.282\,\mathrm{mmol}$ (ratio $1 : 1$).
2. $\gamma = \dfrac{0.282 \cdot 35.45}{0.1000} = 100\,\mathrm{mg/L}$.
3. b) The cell voltage is $E = 0.799 + 0.0592\log[\mathrm{Ag^+}] - 0.197$ in volts.
4. At $7.05\,\mathrm{mL}$ half of the chloride remains in $107.05\,\mathrm{mL}$: $[\mathrm{Cl^-}] = 0.141/107.05 = 1.317 \cdot 10^{-3}\,\mathrm{mol/L}$.
5. $[\mathrm{Ag^+}] = \dfrac{1.8 \cdot 10^{-10}}{1.317 \cdot 10^{-3}} = 1.37 \cdot 10^{-7}\,\mathrm{mol/L}$, $E = 0.602 + 0.0592 \cdot (-6.864) = 0.196\,\mathrm{V}$.
6. At the equivalence point $[\mathrm{Ag^+}] = [\mathrm{Cl^-}] = \sqrt{1.8 \cdot 10^{-10}} = 1.34 \cdot 10^{-5}\,\mathrm{mol/L}$ and $E = 0.602 + 0.0592 \cdot (-4.872) = 0.314\,\mathrm{V}$.
7. At $15.10\,\mathrm{mL}$ there is an excess of $0.0200 \cdot 1.00 = 0.0200\,\mathrm{mmol}$ of $\mathrm{Ag^+}$ in $115.1\,\mathrm{mL}$: $[\mathrm{Ag^+}] = 1.74 \cdot 10^{-4}\,\mathrm{mol/L}$, $E = 0.602 + 0.0592 \cdot (-3.760) = 0.379\,\mathrm{V}$.
8. c) $\mathrm{KCl}$ from an ordinary reference electrode would leak into the sample and consume titrant, and $\mathrm{AgCl}$ would precipitate at the junction. The outer solution of the double junction is therefore $\mathrm{KNO_3}$.
9. Answer: the water contains $100\,\mathrm{mg/L}$ of chloride; the voltages are $0.196$; $0.314$ and $0.379\,\mathrm{V}$.

## Drugače: Na sliki

The measuring chain from left to right:

:::risba skica
opis: Measuring chain for potentiometry. Two tubular electrodes stand in a beaker with the sample. The left one is the indicator electrode: it is closed at the bottom by a membrane, and inside are a constant solution and a wire. The right one is the reference electrode: it contains a constant solution and a wire and is connected to the sample by a porous frit. Both wires lead to a voltmeter with very high resistance above the beaker.
območje: 0; 0 .. 16; 14,4
pravokotnik: 0,6; 0,6 .. 15,4; 5,6 | modra
črta: 0,6; 6,6 -> 0,6; 0,6 -> 15,4; 0,6 -> 15,4; 6,6
pravokotnik: 4; 2,6 .. 6; 10 | ozadje
pravokotnik: 10; 2,6 .. 12; 10 | ozadje
pravokotnik: 4; 2,1 .. 6; 2,7 | oranžna polno
pravokotnik: 10,7; 2,1 .. 11,3; 2,7 | siva polno
črta: 5; 4 -> 5; 12 -> 11; 12 -> 11; 4 | debelo
krog: 8; 12 | 1,1 | ozadje
napis: 8; 12 | mV | sredina
napis: 8; 13,8 | voltmeter | sredina
napis: 3,7; 9,5 | indicator | levo
napis: 3,7; 8,5 | electrode | levo
napis: 12,3; 9,5 | reference | desno
napis: 12,3; 8,5 | electrode | desno
napis: 8; 8,2 | constant | sredina
napis: 8; 7,2 | solutions | sredina
puščica: 6,5; 7,7 -> 5,3; 6,9
puščica: 9,5; 7,7 -> 10,7; 6,9
napis: 3,7; 2,4 | membrane | levo
napis: 12,3; 2,4 | frit | desno
napis: 8; 1,4 | sample | sredina
podnapis: In a good measurement almost the only thing that depends on the sample is the potential at the outer side of the membrane.
:::

Think of the measurement as a ladder with a constant distance between the rungs. One rung is one decade of activity: for a monovalent cation the voltage rises by $59\,\mathrm{mV}$ with each rung, for a divalent one only by $30\,\mathrm{mV}$. For anions you go down. Calibration tells you at what height the ladder stands (the constant $K$) and how far apart the rungs are (the slope $S$). At the bottom the ladder ends in fog: below the limit of detection the rungs are no longer distinct.

## Drugače: Uporaba v stroki

**Power generation.** Sodium in steam gives warning of salt entering the boiler even before it deposits on the turbine blades. Transformer insulating oil is checked by coulometric Karl Fischer titration: iodine is generated by electrolysis and reacts with water in the ratio $1 : 1$, so $m(\mathrm{H_2O}) = qM/(2F)$. A charge of $0.932\,\mathrm{C}$ for $4.35\,\mathrm{g}$ of oil means $87.0\,\mathrm{\mu g}$ of water, which is $20\,\mathrm{mg/kg}$. There is no calibration line here, because the Faraday constant becomes the standard.

**Laboratory biomedicine.** Blood gas analysers with miniature electrodes determine pH, $\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{Cl^-}$ and ionised $\mathrm{Ca^{2+}}$ in a few minutes. It is precisely the free calcium, not that bound to proteins, that the body regulates, so the response to activity is an advantage.

**Environment and sanitary engineering.** Nitrate and ammonium electrodes continuously monitor waste-water treatment plants. Chloride and potassium respectively interfere with them, so the results are regularly compared with a laboratory method.

**Pharmacy and food.** pH determines the stability of many solutions and the safety of foods. For coloured or turbid samples a potentiometric titration replaces a colour indicator that the eye would not be able to see.

## Drugače: Bolj natančno

**Activity coefficient.** For an ionic strength $I_\mathrm{c}$ up to approximately $0.1\,\mathrm{mol/L}$ (without the unit in the equation), it is estimated in water at $25\,^\circ\mathrm{C}$ by the extended Debye–Hückel equation, here in the simplified Güntelberg form:

$$\log\gamma_i = -0.51\,z_i^2\,\frac{\sqrt{I_\mathrm{c}}}{1 + \sqrt{I_\mathrm{c}}}$$

For $I_\mathrm{c} = 0.10$ and $z_i = \pm 1$ we obtain $\gamma_i = 0.75$. A sample without added electrolyte, calibrated with standards at $I_\mathrm{c} = 0.10$, would therefore read up to $33\,\%$ too high.

**What the measured pH is.** The definition $\mathrm{pH} = -\log a(\mathrm{H^+})$ contains the activity of a single ion, which thermodynamically cannot be measured independently of the others. The practical pH scale is therefore defined by agreed values of standard buffers.

**Different charges.** If the interfering ion does not have the same charge as the analyte, the Nikolsky–Eisenman equation is usually written as $E = K + S\log\left(a_i + k_{ij}a_j^{z_i/z_j}\right)$. This form is an approximation, and in the transition region, where the two contributions are similar, it predicts the potential less well.

**Glass.** The membrane of a glass electrode forms a thin hydrated layer at its surface, in which $\mathrm{H^+}$ ions exchange with the solution. A dried-out electrode therefore responds slowly. In strongly basic solutions with a lot of $\mathrm{Na^+}$ it shows a pH that is too low (**alkaline error**): sodium contributes according to Nikolsky–Eisenman, even though $k_{\mathrm{H,Na}}$ is extremely small.

## Preveri se

? Which statement about potentiometry with an ion-selective electrode is true?
- A sufficiently large current must flow through the cell for the signal to be measurable.
~ This is true for voltammetry and amperometry. Here a current spoils the signal, because it causes a voltage drop across the membrane.
- The electrode measures the total concentration of the element in all its forms.
~ This is closer to atomic absorption spectrometry (AAS). The membrane responds to the free ion; the fraction in complexes or in undissociated acid remains unseen.
+ At constant ionic strength the voltage is a linear function of the logarithm of the concentration of the free ion.
- The voltage is proportional to the concentration, just like absorbance.
~ The Beer–Lambert law is linear in $c$, whereas the Nernst equation is linear in $\log c$. A tenfold concentration does not give a tenfold voltage.
> $E = K + S\log a_i$. At constant ionic strength $a_i$ is proportional to $c_i$, so the relationship with $\log c_i$ is also linear, as long as we are above the limit of detection.

? We titrate $50.0\,\mathrm{mL}$ of water with $0.0200\,\mathrm{mol/L}$ $\mathrm{AgNO_3}$ using a silver electrode. Read the equivalence point from the graph. What is the concentration of chloride in the water in $\mathrm{mol/L}$?
:::risba graf
opis: Titration curve. The horizontal axis shows the volume of titrant from 0 to 20 mL, the vertical axis the voltage in millivolts. The curve rises slowly up to 10 mL, has its steepest jump at 12 mL and then levels off.
x: 0 .. 20 | 2 | V / mL
y: 100 .. 500 | 100 | E / mV
f: 602 + 59,2*log(((0,02*x - 0,24)/(50 + x) + sqrt(((0,02*x - 0,24)/(50 + x))^2 + 7,2*10^(-10)))/2) | modra debelo
:::
= 0.0048 | 0.0002
~ 0.083 | You swapped the volumes: divide the amount of silver $0.0200 \cdot 12.0$ by the volume of the sample, not the other way round.
~ 0.02 | This is the concentration of the titrant. Calculate the amount of chloride and divide it by the volume of the sample.
> The jump is steepest at $12.0\,\mathrm{mL}$. $n(\mathrm{Cl^-}) = 0.0200 \cdot 12.0 = 0.240\,\mathrm{mmol}$, $c = 0.240/50.0 = 0.0048\,\mathrm{mol/L}$.

? A student measures $\mathrm{Ca^{2+}}$ at $25\,^\circ\mathrm{C}$ using the theoretical slope: “1. The voltage of the sample is $14.8\,\mathrm{mV}$ higher than that of the standard $1.0 \cdot 10^{-3}\,\mathrm{mol/L}$. 2. $\log(c/c_s) = 14.8/59.2 = 0.25$. 3. $c = 10^{0.25} \cdot c_s = 1.8 \cdot 10^{-3}\,\mathrm{mol/L}$.” Where is the mistake?
- In step 1: he should have subtracted the other way round.
~ Calcium is a cation, so a higher voltage means more of the ion. The sign is correct.
+ In step 2: the slope for an ion with charge $+2$ is $29.6\,\mathrm{mV}$.
- In step 3: he should have used $e^x$ instead of $10^x$.
~ The slope $59.2\,\mathrm{mV}$ already applies to the base-10 logarithm, so $10^x$ is the correct inverse function.
> $\log(c/c_s) = 14.8/29.6 = 0.50$, i.e. $c = 3.2 \cdot 10^{-3}\,\mathrm{mol/L}$. The student's result is almost half as large as it should be.

? Compare the theoretical slopes of the electrodes at $25\,^\circ\mathrm{C}$ and arrange them from the most positive to the most negative.
1. sodium, $\mathrm{Na^+}$
2. calcium, $\mathrm{Ca^{2+}}$
3. sulfide, $\mathrm{S^{2-}}$
4. fluoride, $\mathrm{F^-}$
> $S = 59.2\,\mathrm{mV}/z_i$: $+59.2$; $+29.6$; $-29.6$; $-59.2\,\mathrm{mV}$.

? A waterworks is checking fluoride in water that contains traces of aluminium after treatment with $\mathrm{Al^{3+}}$. The technician forgot to add TISAB to the sample, although both standards contained it. What is most probably wrong with the result, if we consider only the effect of aluminium?
- It is too high, because the electrode also detects $\mathrm{Al^{3+}}$.
~ The $\mathrm{LaF_3}$ membrane does not respond to $\mathrm{Al^{3+}}$ in this way. Aluminium interferes indirectly, because it binds fluoride.
- Nothing, since aluminium is not an anion.
~ Interference is not necessarily a response of the membrane. A substance can also interfere by removing the analyte from its free form.
+ It is too low, because some of the fluoride is bound in complexes with $\mathrm{Al^{3+}}$.
> The electrode measures free $\mathrm{F^-}$ ions. The complexing agent in TISAB binds $\mathrm{Al^{3+}}$ and releases the fluoride. Without it there is less free fluoride and the reading is too low.

<<RACUN
vrednost: 177*10/(10+200) | 8.4
vrednost: (-1.5-171.5)/2.99 | -57.86
vrednost: 7+(143+1.5)/(-57.86) | 4.50
vrednost: 10^(-4.405) | 3.94*10^(-5)
vrednost: 3.94*10^(-5)*19*1000 | 0.75
vrednost: 10^(31.9/58.5) | 3.51
vrednost: 0.02/(3.51*51-50) | 1.55*10^(-4)
vrednost: 1.55*10^(-4)*0.1*19*1000/0.0002 | 1472.5
vrednost: -ln(0.05*4.35*10^(-8)/20)/ln(10) | 9.96
vrednost: 10^(-6)/22.99 | 4.35*10^(-8)
vrednost: 11.8/(ln(1.6)/ln(10)) | 57.8
vrednost: 100*10^(10.3/57.8) | 150.7
vrednost: 0.93*150.7 | 140
vrednost: 0.80*150.7 | 121
vrednost: 0.0200*14.10*35.45/0.1 | 100
vrednost: 8.314*310.15*ln(10)/(2*96485) | 0.0308
vrednost: 0.0592*(-6.864)+0.602 | 0.196
vrednost: 0.0592*(-4.872)+0.602 | 0.314
vrednost: 0.0592*(-3.760)+0.602 | 0.379
vrednost: 0.932*18.015*1000000/(2*96485) | 87.0
vrednost: 0.02*12/50 | 0.0048
>>

:::simboli
E | voltage between the indicator and reference electrodes | E = K + S\log a_i | V | also the electrode potential; E° is the standard one
E_{\mathrm{meas}} | potential of the indicator electrode | | V
E_{\mathrm{ref}} | potential of the reference electrode | | V | practically constant
E_{\mathrm{d}} | liquid junction potential | | V
E_\mathrm{M} | membrane potential | E_\mathrm{M} = \frac{RT}{z_iF}\ln\frac{a_i(\text{sample})}{a_i(\text{inside})} | V
\Delta E | change or error in the voltage | | mV
E_1, E_2, E_4, E_7, E_x | measured voltages of the standards and the sample | | mV
U | voltage shown by the voltmeter | U = E\frac{R_\mathrm{v}}{R_\mathrm{v} + R_\mathrm{m}} | V
R_\mathrm{v} | internal resistance of the voltmeter | | \Omega
R_\mathrm{m} | resistance of the membrane | | \Omega
K | electrode constant | | mV | determined by calibration
S | slope of the electrode | S = \frac{RT\ln 10}{z_iF} | mV | per decade of activity
S_\mathrm{pH} | slope per pH unit | | mV
a, a_i, a_j | activity of the analyte and of the interfering ion | a_i = \gamma_i\frac{c_i}{c^\circ} | –
\Delta a | error in the activity | | –
a_\mathrm{ox}, a_\mathrm{red} | activity of the oxidised and reduced forms | | –
\gamma_i | activity coefficient of the ion | | –
\gamma | mass concentration | | mg/L
k_{ij} | selectivity coefficient | | – | response to $j$ relative to $i$
k_{\mathrm{Na,H}} | selectivity coefficient of the sodium electrode for $\mathrm{H^+}$ | | –
z | number of electrons in the half-reaction | | –
z_i | charge of the ion including the sign | | –
F | Faraday constant | | C/mol | $96\,485$
R | molar gas constant | | J\,mol^{-1}\,K^{-1} | $8.314$
T | absolute temperature | | K
\mu_i | chemical potential of the ion in solution | | J/mol | μᵢ° is the standard one
\mu_{i,\mathrm{m}} | chemical potential of the ion in the membrane | | J/mol
\varphi | electric potential of the solution | | V
\varphi_\mathrm{m} | electric potential of the membrane | | V
c_1, c_2 | concentrations of the standards | | mol/L
c_x | concentration of the analyte in the sample | | mol/L
c_s | concentration of the standard added | | mol/L
V_x | volume of the sample | | mL
V_s | volume of the standard added | | mL
V_b | volume of the flask with the dissolved paste | | mL
m | mass of the sample | | g
M | molar mass | | g/mol
r | ratio of the concentrations after and before the addition | r = 10^{\Delta E/S} | –
\mathrm{pH}, \mathrm{pH}_x | pH of the solution, pH of the sample | \mathrm{pH} = -\log a(\mathrm{H^+}) | –
I_\mathrm{c} | ionic strength | | mol/L
:::
