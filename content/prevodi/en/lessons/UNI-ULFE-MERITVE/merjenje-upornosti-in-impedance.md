---
izvirnik: 033e49260691
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle to begin with. During the renovation of a façade, polystyrene boards are cut with a hot-wire cutter. The wire has burnt through, and the new long wire should have a resistance of about $50\,\Omega$. On your workbench you have a supply, an ammeter and an analogue voltmeter. Both meters are faultless and you read both of them accurately.

- The first time you connect the voltmeter directly to the wire and the ammeter before this parallel combination. You read $10.0\,\mathrm{V}$ and $0.210\,\mathrm{A}$, so $47.6\,\Omega$.
- The second time you connect the ammeter directly in the branch with the wire, and the voltmeter across the two together. You read $10.2\,\mathrm{V}$ and $0.200\,\mathrm{A}$, so $51.0\,\Omega$.

The same wire, two different results. Which one is right? Guess before you read on. Hint: nobody has yet told you everything about meters.

This lesson solves the puzzle and shows two ways of measuring resistance and impedance: the **voltmeter-ammeter method** and the **bridge circuit**.

## Razlaga

**1. Resistance from two readings.** In the voltmeter-ammeter method you measure the voltage across the test object and the current through it. You calculate the resistance from Ohm's law. The calculated value is called the **measured resistance** $R_m$:

$$R_m = \frac{U}{I}$$

*Hitri preizkus:* what is $R_m$ at $10.2\,\mathrm{V}$ and $0.200\,\mathrm{A}$? (Odgovor: $51.0\,\Omega$.)

**2. The meters are not invisible.** An ammeter has a small internal resistance $R_A$, a voltmeter a large internal resistance $R_V$. An ideal ammeter would have $R_A = 0$, an ideal voltmeter $R_V \to \infty$. In the puzzle $R_A = 1\,\Omega$ and $R_V = 1\,\mathrm{k\Omega}$, which is typical of a simple analogue voltmeter on a low range.

*Hitri preizkus:* why must $R_V$ be large? (So that as little current as possible flows through the voltmeter.)

**3. Circuit A: voltmeter directly across the test object.** The voltmeter shows the true voltage across the wire. But the ammeter measures the current through the wire *and* the current through the voltmeter. So $R_m$ is too small. The current through the voltmeter is

$$I_V = \frac{U}{R_V}$$

and you get the true resistance if you subtract it:

$$R_x = \frac{U}{I - I_V}$$

In the puzzle $I_V = \dfrac{10.0}{1000} = 0.01$ amperes and the wire carries $0.210 - 0.010 = 0.200\,\mathrm{A}$, so $R_x = 50.0\,\Omega$.

:::premisli
You stay with circuit A and the same voltmeter ($R_V = 1\,\mathrm{k\Omega}$), but replace the test object with a $10\,\mathrm{k\Omega}$ resistor. Will the error be larger or smaller than with the wire? Why?
---
Considerably larger. Ten times more current flows through the voltmeter than through the resistor, so the ammeter shows almost only the voltmeter's current. You measure the parallel combination of the two: $R_m \approx 909\,\Omega$ instead of $10\,000\,\Omega$. Circuit A is good only when $R_x$ is much smaller than $R_V$.
:::

**4. Circuit B: ammeter directly in the branch of the test object.** Now the ammeter shows the true current. But the voltmeter measures the voltage across the wire *and* the voltage drop across the ammeter. You measure a series combination, so $R_m$ is too large by $R_A$:

$$R_x = \frac{U}{I} - R_A$$

In the puzzle: $51.0\,\Omega - 1\,\Omega = 50.0\,\Omega$. So both readings were “wrong”, and the true result lies in between.

*Hitri preizkus:* for which test objects does $R_A$ hardly matter? (For large resistances.)

**5. Which circuit to choose.** You know the systematic error of a circuit in advance. Compare them in the table:

| circuit | shows correctly | $R_m$ | rel. error |
|---|---|---|---|
| A | voltage | $R_x \parallel R_V$ | $\approx -R_x/R_V$ |
| B | current | $R_x + R_A$ | $+R_A/R_x$ |

The errors are equal when $R_x/R_V = R_A/R_x$. The limiting resistance is

$$R_g = \sqrt{R_A R_V}$$

Measure resistances smaller than $R_g$ with circuit A and larger ones with circuit B. In the puzzle $R_g \approx 31.6\,\Omega$ and the wire has $50\,\Omega$, so circuit B is better: an error of $+2\,\%$ instead of $-4.8\,\%$.

*Hitri preizkus:* a digital voltmeter has $R_V = 10\,\mathrm{M\Omega}$ and an ammeter $R_A = 0.1\,\Omega$. Which circuit for a $100\,\Omega$ resistor? (A, because $R_g = 1\,\mathrm{k\Omega}$.)

**6. The bridge circuit.** In the voltmeter-ammeter method the meters spoil the result. A bridge avoids this because it does not measure anything under load: it only checks whether a potential difference is zero. This is a **null method**.

A Wheatstone bridge is drawn as a rhombus. The upper vertex is connected to the plus of the supply, the lower one to the minus. Each resistor is one **arm** of the bridge. The left path from top to bottom (the left **side** of the bridge) is formed by the test object $R_x$ at the top and the resistor $R_3$ at the bottom. The right side is formed by $R_2$ at the top and $R_4$ at the bottom. Between the left and right vertices is the **null detector** (a sensitive galvanometer). Each side is a voltage divider.

You adjust $R_3$ or the ratio $R_2/R_4$ until the detector shows zero. The two midpoints are then at the same potential and the bridge is **balanced**. The products of the resistances of opposite arms are equal:

$$R_x R_4 = R_2 R_3$$

$$R_x = \frac{R_2 R_3}{R_4}$$

The accuracy of the result depends only on the accuracy of the known resistors and on the sensitivity of the detector.

*Hitri preizkus:* $R_2 = R_4$, balance at $R_3 = 470\,\Omega$. What is $R_x$? (Odgovor: $470\,\Omega$.)

:::premisli
A bridge is balanced. You double the supply voltage. Does the detector now show a deflection? Predict and justify.
---
No. Both sides are dividers with an unchanged ratio, so the potentials of the two midpoints double and remain equal. A higher voltage only increases the sensitivity: for a small imbalance the deflection is larger and you set the balance more precisely.
:::

**7. Impedance.** With an alternating voltage a coil and a capacitor oppose the current differently from a resistor. The ratio of the r.m.s. values of voltage and current is the **impedance** $Z$ (its absolute value):

$$Z = \frac{U}{I}$$

A coil has a winding resistance $R$ and an **inductive reactance** $X_L$. The reactance describes how the coil impedes alternating current because of the induced voltage; it increases with the frequency $f$:

$$X_L = 2\pi f L$$

Here $L$ is the inductance of the coil. $R$ and $X_L$ do not add up in the ordinary way, but like the two shorter sides of a right-angled triangle:

$$Z = \sqrt{R^2 + X_L^2}$$

The voltmeter-ammeter method with AC meters gives only $Z$ and not the phase angle (the shift between voltage and current). For both parts of the impedance you use an AC bridge, in which you adjust two elements (see “More precisely”).

*Hitri preizkus:* why does an ohmmeter not show the impedance of a coil at $50\,\mathrm{Hz}$? (Because it measures with direct current, for which $X_L = 0$.)

## Rešeni primeri

### Example 1: a sensor in the screed

A Pt100 temperature sensor is embedded in the screed under a heated floor. The fitter measures it with a Wheatstone bridge. The ratio resistors are $R_2 = 100\,\Omega$ and $R_4 = 1000\,\Omega$. He obtains balance with the adjustable resistor at $R_3 = 1078\,\Omega$. What is the resistance of the sensor?

**Podatki:** $R_2 = 100\,\Omega$, $R_4 = 1000\,\Omega$, $R_3 = 1078\,\Omega$, bridge balanced
**Iščemo:** the resistance of the sensor $R_x$

:::formula
Balance condition: $R_x R_4 = R_2 R_3$, so $R_x = \dfrac{R_2 R_3}{R_4}$
:::

**Rešitev:**

1. The ratio $R_2/R_4 = 0.1$: the bridge divides the value of the adjustable resistor by ten, so four decades of $R_3$ give $R_x$ to within $0.1\,\Omega$.
2. $R_x = \dfrac{100 \cdot 1078}{1000} = 107.8$ ohms.
3. A Pt100 has a resistance of $100\,\Omega$ at $0\,^\circ\mathrm{C}$, and its resistance increases by approximately $0.385\,\Omega$ per degree, so this corresponds to approximately $20\,^\circ\mathrm{C}$.
4. Answer: the sensor has a resistance of $107.8\,\Omega$, and the screed is at about $20\,^\circ\mathrm{C}$.

### Example 2: the correction for circuit A

You measure a shorter wire for a hand-held polystyrene cutter with circuit A: the voltmeter directly across the wire. The voltmeter ($R_V = 1\,\mathrm{k\Omega}$) shows $4.80\,\mathrm{V}$, the ammeter $0.200\,\mathrm{A}$. What is the true resistance of the wire, and what relative error would you make without the correction?

**Podatki:** $U = 4.80\,\mathrm{V}$, $I = 0.200\,\mathrm{A}$, $R_V = 1000\,\Omega$, circuit A
**Iščemo:** the true resistance $R_x$ and the relative error of $R_m$

:::formula
$R_m = \dfrac{U}{I}$, $\quad I_V = \dfrac{U}{R_V}$, $\quad R_x = \dfrac{U}{I - I_V}$
:::

**Rešitev:**

1. Without the correction: $R_m = \dfrac{4.80}{0.200} = 24.0$ ohms.
2. Current through the voltmeter: $I_V = \dfrac{4.80}{1000} = 0.0048$ amperes, that is $4.8\,\mathrm{mA}$.
3. The wire carries $0.200 - 0.0048 = 0.1952$ amperes, because the ammeter counts both currents.
4. $R_x = \dfrac{4.80}{0.1952} \approx 24.59$ ohms.
5. Relative error: $\dfrac{24.0 - 24.59}{24.59} \approx -0.024$, that is $-2.4\,\%$. It is negative because circuit A always gives too small a resistance.
6. Answer: the wire has $24.6\,\Omega$; without the correction you would underestimate the resistance by $2.4\,\%$.

### Example 3: the coil of a solenoid valve

A boiler room contains a valve that is opened by a coil for alternating voltage. The service engineer first connects it to a direct voltage: $6.0\,\mathrm{V}$ and $0.40\,\mathrm{A}$. Then to an alternating voltage of $24.0\,\mathrm{V}$ at a frequency of $50\,\mathrm{Hz}$: the current is $0.30\,\mathrm{A}$. What is the inductance of the coil? Neglect the internal resistances of the meters.

**Podatki:** direct: $U_1 = 6.0\,\mathrm{V}$, $I_1 = 0.40\,\mathrm{A}$; alternating: $U_2 = 24.0\,\mathrm{V}$, $I_2 = 0.30\,\mathrm{A}$, $f = 50\,\mathrm{Hz}$
**Iščemo:** the inductance $L$

:::formula
$R = \dfrac{U_1}{I_1}$, $\quad Z = \dfrac{U_2}{I_2}$, $\quad X_L = \sqrt{Z^2 - R^2}$, $\quad L = \dfrac{X_L}{2\pi f}$
:::

**Rešitev:**

1. With direct current $X_L = 0$, so the measurement gives only the winding resistance: $R = \dfrac{6.0}{0.40} = 15$ ohms.
2. At $50\,\mathrm{Hz}$ you get the impedance: $Z = \dfrac{24.0}{0.30} = 80$ ohms.
3. From the impedance triangle: $X_L = \sqrt{80^2 - 15^2} \approx 78.58$ ohms. Not $80 - 15$, because $R$ and $X_L$ are perpendicular components.
4. $2\pi f \approx 314.2$ per second, so $L = \dfrac{78.58}{314.2} \approx 0.250$ henries.
5. Answer: the coil has an inductance of approximately $0.25\,\mathrm{H}$.

### Example 4: your turn

You measure the resistance of a heating thermostat (about $2\,\mathrm{k\Omega}$) with an ammeter with $R_A = 5\,\Omega$ and a voltmeter with $R_V = 10\,\mathrm{k\Omega}$. Choose the circuit and calculate the true resistance from the readings $10.05\,\mathrm{V}$ and $5.00\,\mathrm{mA}$.

**Podatki:** $R_x \approx 2\,\mathrm{k\Omega}$, $R_A = 5\,\Omega$, $R_V = 10\,000\,\Omega$, $U = 10.05\,\mathrm{V}$, $I = 5.00\,\mathrm{mA}$
**Iščemo:** a suitable circuit and $R_x$

:::formula
$R_g = \sqrt{R_A R_V}$; for circuit B $R_x = \dfrac{U}{I} - R_A$
:::

**Rešitev:**

1. $R_g = \sqrt{5 \cdot 10\,000} \approx 223.6$ ohms. The thermostat has much more, so you choose circuit B.
2. $I = 5.00\,\mathrm{mA} = 0.005\,\mathrm{A}$.
3. Calculate $R_m$ and subtract $R_A$, then check.

:::premisli
What is $R_x$, and what would the relative error be without the correction?
---
$R_m = \dfrac{10.05}{0.005} = 2010\,\Omega$, $R_x = 2010 - 5 = 2005\,\Omega$. Without the correction the error would be $\dfrac{5}{2005} \approx 0.25\,\%$.
:::

## Pogoste napake

- **“One of the readings is right.”** In the puzzle it seems that one of the circuits is correct. In reality each has a systematic error caused by a meter. If you know $R_A$ and $R_V$, you correct the result; if you do not, you choose the circuit with the smaller error.
- **The wrong criterion for choosing the circuit.** “The resistance is small because it is smaller than $R_V$, so circuit A” is not enough. Compare $R_x$ with the limiting resistance $\sqrt{R_A R_V}$, because both meters count.
- **Swapped arms of the bridge.** $R_x = \dfrac{R_3 R_4}{R_2}$ is wrong, because it multiplies adjacent arms. The rule: the products of opposite arms are equal, $R_x R_4 = R_2 R_3$. Check with the example $R_2 = 10R_4$: then we must have $R_x = 10R_3$.
- **“The balance of the bridge depends on the supply voltage.”** It does not. The voltage affects only the sensitivity, not the balance condition.
- **Impedance as a sum.** $Z = R + X_L$ is wrong, since the components are perpendicular: $Z = \sqrt{R^2 + X_L^2}$. It is also wrong to equate the resistance measured with an ohmmeter with the impedance at $50\,\mathrm{Hz}$.

## Povzetek

- Voltmeter-ammeter method: $R_m = U/I$. The internal resistances of the meters cause a systematic error.
- Circuit A (voltmeter directly across the test object): $R_m$ too small, correction $R_x = U/(I - U/R_V)$. For small resistances.
- Circuit B (ammeter directly in the branch of the test object): $R_m = R_x + R_A$. For large resistances.
- The limiting resistance $R_g = \sqrt{R_A R_V}$ separates the regions of the two circuits.
- The Wheatstone bridge is a null method: at balance $R_x R_4 = R_2 R_3$, regardless of the supply voltage.
- Impedance $Z = U/I$ (r.m.s. values); for a coil $Z = \sqrt{R^2 + X_L^2}$, $X_L = 2\pi f L$.

## Za izpit

You must be able to state:

- what the measured resistance $R_m$ in the voltmeter-ammeter method is and why, because of $R_A$ and $R_V$, it differs from the true resistance $R_x$;
- what each meter shows correctly in circuit A and in circuit B, the correction of the result and the relative error of both circuits (exactly and approximately);
- the derivation of the limiting resistance $R_g = \sqrt{R_A R_V}$ and the condition under which it holds ($R_x \ll R_V$);
- the derivation of the balance condition of the Wheatstone bridge $R_x R_4 = R_2 R_3$ and why it does not depend on the supply voltage;
- how you get $R$, $Z$, $X_L$ and $L$ of a coil from a DC and an AC voltmeter-ammeter measurement, and why the voltmeter-ammeter method does not give the phase angle;
- the balance condition of an AC bridge $Z_x Z_4 = Z_2 Z_3$, why you adjust two elements, and the equations of the Maxwell bridge.

### Task 1

You measure a coil with a Maxwell bridge. The resistors are $R_2 = 1000\,\Omega$ and $R_3 = 250\,\Omega$, and arm 4 contains the resistor $R_4$ and the capacitor $C_4$ in parallel. The detector shows zero at $R_4 = 5000\,\Omega$ and $C_4 = 0.47\,\mu\mathrm{F}$. (a) Calculate the winding resistance $R_x$ and the inductance $L_x$. (b) What current would flow through the coil if you connected it to an alternating voltage of $24.0\,\mathrm{V}$ at a frequency of $50\,\mathrm{Hz}$? (c) The resistors have a relative standard uncertainty of $0.1\,\%$ and the capacitor $1\,\%$, and the sources are not correlated. What are the relative uncertainties of $R_x$ and $L_x$, and what do you conclude from this?

**Rešitev:**

1. (a) From the real part of the balance condition: $R_x = \dfrac{R_2 R_3}{R_4} = \dfrac{1000 \cdot 250}{5000} = 50$ ohms.
2. From the imaginary part: $L_x = R_2 R_3 C_4 = 1000 \cdot 250 \cdot 0.47 \cdot 10^{-6} = 0.1175$ henries.
3. (b) Reactance at $50\,\mathrm{Hz}$: $X_L = 2\pi f L_x = 2\pi \cdot 50 \cdot 0.1175 \approx 36.91$ ohms.
4. Impedance: $Z = \sqrt{R_x^2 + X_L^2} = \sqrt{50^2 + 36.91^2} \approx 62.15$ ohms.
5. Current: $I = \dfrac{U}{Z} = \dfrac{24.0}{62.15} \approx 0.386$ amperes.
6. (c) $R_x$ is a product and quotient of three resistances: $u_r(R_x) = \sqrt{0.1^2 + 0.1^2 + 0.1^2} \approx 0.17$ per cent.
7. $L_x$ is a product of two resistances and a capacitance: $u_r(L_x) = \sqrt{0.1^2 + 0.1^2 + 1^2} \approx 1.01$ per cent.
8. Answer: $R_x = 50\,\Omega$, $L_x \approx 0.118\,\mathrm{H}$, and the current at $24\,\mathrm{V}$ and $50\,\mathrm{Hz}$ is about $0.39\,\mathrm{A}$. The uncertainty of $R_x$ is $0.17\,\%$, while the uncertainty of $L_x$ is $1.0\,\%$ and is determined almost entirely by the capacitor: more accurate resistors would hardly reduce it, but a more accurate capacitor would. The supply frequency does not appear in the result, so it does not contribute to the uncertainty.

### Task 2

You measure a resistor with a resistance of about $400\,\Omega$ by the voltmeter-ammeter method. The ammeter has $R_A = 2\,\Omega$, the voltmeter $R_V = 20\,\mathrm{k\Omega}$. (a) For $R_x = 400\,\Omega$ calculate the exact relative error for circuit A and for circuit B, and choose the circuit. (b) With the chosen circuit you read $12.06\,\mathrm{V}$ and $30.0\,\mathrm{mA}$. What is the true resistance? (c) Without the approximation $R_x \ll R_V$ calculate the resistance at which the errors of the two circuits are exactly equal in magnitude, and compare it with $R_g = \sqrt{R_A R_V}$.

**Rešitev:**

1. (a) Circuit A measures the parallel combination: $e_A = -\dfrac{R_x}{R_x + R_V} = -\dfrac{400}{20\,400} \approx -0.0196$, that is $-1.96\,\%$.
2. Circuit B measures the series combination: $e_B = \dfrac{R_A}{R_x} = \dfrac{2}{400} = 0.005$, that is $+0.5\,\%$.
3. Circuit B has an almost four times smaller error. The limiting resistance says the same: $R_g = \sqrt{2 \cdot 20\,000} = 200$ ohms, and the resistor has more.
4. (b) $R_m = \dfrac{12.06}{0.0300} = 402$ ohms.
5. Correction for circuit B: $R_x = R_m - R_A = 402 - 2 = 400$ ohms.
6. (c) Condition $|e_A| = e_B$: $\dfrac{R_x}{R_x + R_V} = \dfrac{R_A}{R_x}$, so $R_x^2 - R_A R_x - R_A R_V = 0$.
7. Positive solution: $R_x = \dfrac{R_A + \sqrt{R_A^2 + 4 R_A R_V}}{2} = \dfrac{2 + \sqrt{4 + 160\,000}}{2} \approx 201.0$ ohms.
8. Answer: at $400\,\Omega$ circuit B is better ($+0.5\,\%$ against $-1.96\,\%$), and the true resistance is $400\,\Omega$. The exact limit is $201.0\,\Omega$; the approximation $R_g = 200\,\Omega$ differs from it by $0.5\,\%$ (by approximately $R_A/2$), because $R_g \ll R_V$. With both circuits the error there is about $1\,\%$.

### Task 3

Derive the balance condition of a Wheatstone bridge in which the left side is formed by $R_x$ (top) and $R_3$ (bottom), and the right side by $R_2$ (top) and $R_4$ (bottom). Justify why the condition does not depend on the supply voltage and why the internal resistance of the null detector does not affect the result.

**Rešitev:**

1. Let the supply voltage be $U_0$ and let the lower vertex be at zero potential. At balance no current flows through the detector, so the two sides are unloaded voltage dividers.
2. The potential of the left midpoint: $V_L = U_0 \dfrac{R_3}{R_x + R_3}$. The potential of the right one: $V_D = U_0 \dfrac{R_4}{R_2 + R_4}$.
3. Balance means $V_L = V_D$: $\dfrac{R_3}{R_x + R_3} = \dfrac{R_4}{R_2 + R_4}$.
4. Cross-multiplication: $R_3 R_2 + R_3 R_4 = R_4 R_x + R_4 R_3$. The term $R_3 R_4$ cancels and $R_x R_4 = R_2 R_3$ remains, so $R_x = \dfrac{R_2 R_3}{R_4}$.
5. Supply voltage: $U_0$ appears on both sides of the equation $V_L = V_D$ as the same factor and cancels. It affects only how large the difference $V_L - V_D$ is for a small imbalance, that is, the sensitivity.
6. Detector: at balance the voltage across it is zero and no current flows through it, so it does not load the bridge, whatever its internal resistance. This resistance affects only how small an imbalance you can still notice.
7. Conclusion: the bridge compares $R_x$ with known resistances and does not measure under load. So the accuracy is determined by $R_2$, $R_3$, $R_4$ and the sensitivity of the detector, not by the supply or the calibration of the detector.

## Drugače: Na sliki

Imagine each side of a Wheatstone bridge as a ladder leading from the plus pole (top) to the minus pole (bottom). The rung in the middle of the ladder is the midpoint of the divider.

| side | upper part | lower part | midpoint |
|---|---|---|---|
| left | $R_x$ | $R_3$ | potential $V_L$ |
| right | $R_2$ | $R_4$ | potential $V_D$ |

The null detector is a horizontal “spirit level” between the two rungs. If $R_x$ is too large, the left rung slides lower than the right one and the detector deflects in one direction. When you adjust $R_3$ so that the rungs are at the same height, the spirit level is horizontal: the bridge is balanced.

For the voltmeter-ammeter method, draw two rectangles. In circuit A the voltmeter is a “bypass” around the test object, and part of the current leaks away into it. In circuit B the ammeter is a “step” in the same row as the test object, and part of the voltage drops across it.

## Drugače: Bolj natančno

**The exact error of circuit A.** You measure the parallel combination: $R_m = \dfrac{R_x R_V}{R_x + R_V}$. The relative error is

$$e_A = -\frac{R_x}{R_x + R_V}$$

which for $R_x \ll R_V$ is approximately $-R_x/R_V$. For circuit B $R_m = R_x + R_A$ and $e_B = R_A/R_x$. From $|e_A| = e_B$ and the approximation $R_x \ll R_V$ it follows that $R_x^2 = R_A R_V$, so $R_g = \sqrt{R_A R_V}$.

**The uncertainty of the bridge.** From $R_x = R_2 R_3 / R_4$ and the rules for a product and quotient, the relative uncertainties add up in quadrature (for uncorrelated sources): $u_r(R_x) = \sqrt{u_r^2(R_2) + u_r^2(R_3) + u_r^2(R_4)}$. With resistors of $0.01\,\%$ tolerance a bridge is therefore much more accurate than the voltmeter-ammeter method with instruments of class $0.5$. You must also add the uncertainty due to the finite sensitivity of the detector.

**The AC bridge.** You replace the resistors with impedances and use an alternating supply. The balance condition holds for complex impedances:

$$Z_x Z_4 = Z_2 Z_3$$

A complex equation is two real equations (real and imaginary parts, or absolute value and angle), so you have to adjust two elements. An example is the Maxwell bridge for a coil $Z_x = R_x + \mathrm{j}\omega L_x$: $R_2$ and $R_3$ are resistors, and $Z_4$ is the parallel combination of $R_4$ and the capacitor $C_4$. From $Z_x = R_2 R_3 \left(\dfrac{1}{R_4} + \mathrm{j}\omega C_4\right)$ you get

$$R_x = \frac{R_2 R_3}{R_4}, \qquad L_x = R_2 R_3 C_4$$

The result does not depend on frequency, so the Maxwell bridge is useful even if the supply frequency is not known exactly.

**Very small resistances** (busbars, cable joints) are measured with a four-wire connection or a Thomson (Kelvin) bridge, so that the resistance of the connecting leads does not spoil the result.

## Preveri se

? What is true of a balanced Wheatstone bridge?
- The greatest current flows through the null detector.
~ At balance the midpoints are at the same potential, so no current flows through the detector.
+ No current flows through the detector, and $R_x R_4 = R_2 R_3$.
- The balance is upset if you change the supply voltage.
~ Both sides are dividers, so the potentials of the midpoints change in the same ratio. The voltage affects only the sensitivity.
- $R_x R_2 = R_3 R_4$ holds.
~ This multiplies adjacent arms. It is the products of opposite arms that are equal.
> At balance the potential difference between the midpoints is zero, so $R_x R_4 = R_2 R_3$ and $R_x = R_2 R_3 / R_4$.

? A bridge is balanced at $R_2 = 1000\,\Omega$, $R_4 = 100\,\Omega$ and $R_3 = 47.3\,\Omega$. What is $R_x$?
- $4.73\,\Omega$
~ You inverted the ratio: $R_3 R_4 / R_2$. The correct formula is $R_x = R_2 R_3 / R_4$.
+ $473\,\Omega$
- $2114\,\Omega$
~ This is $R_2 R_4 / R_3$: the adjustable resistor has ended up in the denominator. $R_3$ is in the numerator, because it stands next to $R_2$ in the same product in the equation.
> $R_x = \dfrac{R_2 R_3}{R_4} = \dfrac{1000 \cdot 47.3}{100}\,\Omega = 473\,\Omega$.

? In a boiler room an apprentice calculates the inductance of a valve coil: (1) with a direct voltage he measures $R = 15\,\Omega$; (2) at $50\,\mathrm{Hz}$ he measures $Z = 80\,\Omega$; (3) $X_L = Z - R = 65\,\Omega$; (4) $L = X_L/(2\pi f)$. Which step is wrong?
- Step (1), because a DC measurement tells us nothing about the coil.
~ It does: with direct current $X_L = 0$, so you measure precisely the winding resistance.
+ Step (3), because $R$ and $X_L$ add up like the two shorter sides of a right-angled triangle: $X_L = \sqrt{Z^2 - R^2}$.
- Step (4), because he should divide by the frequency $f$ and not by $2\pi f$.
~ The reactance is $X_L = \omega L = 2\pi f L$, so dividing by $2\pi f$ is correct.
> $X_L = \sqrt{80^2 - 15^2}\,\Omega \approx 78.6\,\Omega$ and not $65\,\Omega$, since $R$ and $X_L$ are perpendicular components of the impedance.

? You have an ammeter with $R_A = 0.2\,\Omega$ and a voltmeter with $R_V = 20\,\mathrm{k\Omega}$. You are measuring a resistor of about $10\,\Omega$. How do the circuits compare?
- Circuit B is better, because the ammeter shows the true current.
~ The true current is not enough: at $10\,\Omega$ the drop across $R_A$ is as much as $2\,\%$ of the voltage. Both internal resistances are decisive.
+ Circuit A is better: an error of about $0.05\,\%$ against $2\,\%$ for circuit B.
- Both are equally good, because $10\,\Omega$ is much less than $R_V$.
~ Compare with the limiting resistance $\sqrt{R_A R_V} \approx 63\,\Omega$, not only with $R_V$. Below it circuit A is better.
> Circuit A: $|e_A| \approx R_x/R_V = 10/20\,000 = 0.05\,\%$. Circuit B: $e_B = R_A/R_x = 0.2/10 = 2\,\%$. Since $10\,\Omega < R_g \approx 63\,\Omega$, you choose circuit A.

? An electrician measures a contactor coil in a distribution cabinet with an ohmmeter: $120\,\Omega$. At $230\,\mathrm{V}$ and $50\,\mathrm{Hz}$ he expects a current of approximately $1.9\,\mathrm{A}$, but he measures $0.25\,\mathrm{A}$. What is the reason?
- The ohmmeter is faulty, because it shows too small a resistance.
~ The ohmmeter has correctly measured the winding resistance. With direct current there is no reactance.
- The current is used up in the coil, so the ammeter shows less.
~ Current is not used up: the same current flows into the coil and out of it. It is smaller because of the greater impedance.
+ At $50\,\mathrm{Hz}$ the coil also has a reactance, so the impedance $230/0.25 = 920\,\Omega$ is much greater than $120\,\Omega$.
> An ohmmeter measures with direct current and shows only $R$. With an alternating voltage $Z = U/I = 920\,\Omega$; most of this comes from the reactance $X_L = \sqrt{920^2 - 120^2}\,\Omega \approx 912\,\Omega$.

:::simboli
R_m | measured resistance | R_m = \dfrac{U}{I} | \Omega | without correction for the meters
U | voltmeter reading (voltage) | | V | for AC: r.m.s. value
I | ammeter reading (current) | | A | for AC: r.m.s. value
I_V | current through the voltmeter | I_V = \dfrac{U}{R_V} | A
R_V | internal resistance of the voltmeter | | \Omega
R_A | internal resistance of the ammeter | | \Omega
R_x | true resistance of the test object | R_x = \dfrac{R_2 R_3}{R_4} | \Omega | from the correction or from the bridge
R_g | limiting resistance | R_g = \sqrt{R_A R_V} | \Omega | separates the regions of circuits A and B
R_2, R_4 | ratio resistors of the bridge | | \Omega
R_3 | adjustable resistor of the bridge | | \Omega | you adjust it until balance
Z | impedance (absolute value) | Z = \dfrac{U}{I} | \Omega
X_L | inductive reactance | X_L = 2\pi f L | \Omega
f | frequency | | Hz
L | inductance of the coil | L = \dfrac{X_L}{2\pi f} | H
R | winding resistance of the coil | R = \dfrac{U_1}{I_1} | \Omega | DC measurement
U_1 | direct voltage | | V
I_1 | direct current | | A
U_2 | alternating voltage | | V
I_2 | alternating current | | A
e_A | relative error of circuit A | e_A = -\dfrac{R_x}{R_x + R_V} | –
e_B | relative error of circuit B | e_B = \dfrac{R_A}{R_x} | –
Z_x | complex impedance of the test object | | \Omega
Z_2, Z_3, Z_4 | complex impedances of the arms of the bridge | | \Omega
L_x | inductance of the coil being measured | L_x = R_2 R_3 C_4 | H | Maxwell bridge
C_4 | capacitance in arm 4 | | F
\omega | angular frequency | \omega = 2\pi f | s^{-1}
:::
