---
izvirnik: 184e5bbd1b19
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Let us begin with a problem of the kind that appears in exams. The heater of a bioreactor is connected to the circuit below: a source $U_0 = 12\,\mathrm{V}$, a resistor $R_1 = 4\,\Omega$ to node A, from A a resistor $R_2 = 12\,\Omega$ to ground and a resistor $R_3 = 2\,\Omega$ to the terminals, where the heater $R_\mathrm{L}$ is connected.

:::risba skica
opis: A circuit with a source and four resistors. On the left is a voltage source U₀ = 12 V. From its upper terminal the resistor R₁ = 4 Ω leads to node A. From A the resistor R₂ = 12 Ω goes down to ground (the lower conductor), and the resistor R₃ = 2 Ω continues to the terminals, between which is the heater R L.
območje: 0; 0 .. 17; 7,6
črta: 2; 2,8 -> 2; 1 -> 14; 1 -> 14; 2,5
črta: 2; 4,2 -> 2; 6 -> 4; 6
črta: 6; 6 -> 10; 6
črta: 12; 6 -> 14; 6 -> 14; 4,5
črta: 8; 6 -> 8; 4,5
črta: 8; 2,5 -> 8; 1
krog: 2; 3,5 | 0,7
pravokotnik: 4; 5,6 .. 6; 6,4
pravokotnik: 10; 5,6 .. 12; 6,4
pravokotnik: 7,6; 2,5 .. 8,4; 4,5
pravokotnik: 13,6; 2,5 .. 14,4; 4,5 | oranžna
točka: 8; 6 | A | nad
točka: 8; 1
napis: 1,5; 4,6 | + | levo
napis: 2,9; 3,5 | U_0 = 12 V | desno
napis: 5; 6,6 | R_1 = 4 Ω | nad
napis: 11; 6,6 | R_3 = 2 Ω | nad
napis: 8,6; 3,5 | R_2 = 12 Ω | desno
napis: 14,6; 3,5 | R_L | desno | oranžna
:::

*What should the resistance of the heater be for the greatest power to be released in it, and what is this power?*

With Kirchhoff's laws you would have to solve the system of equations again for each $R_\mathrm{L}$, and then look for the maximum of a function you can barely write down. At the end of the lesson you will solve the problem in three lines. The key is the insight that *every* linear part of a circuit, seen from two terminals, behaves like a single source and a single resistor.

## Razlaga

**1. The old and the new.** With the methods of circuit analysis (mesh currents, node potentials) we calculate *all* the currents and voltages at once. This is the right tool when we are interested in the whole circuit. But often we are interested in only one element, a load that we replace or adjust. It is then cheaper to simplify the rest of the circuit once.

- **Methods of analysis:** one big solution; all over again at every change of load.
- **Equivalent source:** we calculate two parameters once; then each load takes one line.

**2. Linearity and superposition.** A circuit is **linear** if it contains only resistors (and other linear elements), independent sources and linear controlled sources. In such a circuit all the currents and voltages are linear functions of the driving voltages and currents of the sources.

**Theorem (superposition).** In a linear circuit with several independent sources each current (voltage) is the sum of the contributions of the individual sources. We calculate the contribution of a source with all the other independent sources switched off: we replace a voltage source by a short circuit ($U = 0$) and a current source by open terminals ($I = 0$).

Superposition holds for currents and voltages, *but not for power*, because power is quadratic: $(I' + I'')^2 R \neq I'^2 R + I''^2 R$.

**3. Thévenin's theorem.**

**Theorem (Thévenin).** A linear circuit seen from terminals A and B can be replaced by an ideal voltage source $U_\mathrm{Th}$ and a series resistor $R_\mathrm{Th}$, such that for every load the current and the voltage at the load are the same as in the original circuit. Here:
- $U_\mathrm{Th}$ is the open-circuit voltage (without the load);
- $R_\mathrm{Th}$ is the resistance between the terminals when all the independent sources are switched off.

**Derivation.** We replace the load by a current source $I$ that draws the same current from the terminals. The circuit is now linear, with the sources of the circuit and the source $I$. By superposition the terminal voltage is $U = U' + U''$. The part $U'$ is contributed by the internal sources at $I = 0$; this is the open-circuit voltage, $U' = U_\mathrm{Th}$. The part $U''$ is contributed only by $I$ with the internal sources switched off; the circuit is then without independent sources (resistors and any controlled sources) and from the terminals looks like a resistance $R_\mathrm{Th}$, so $U'' = -R_\mathrm{Th} I$. Together:

$$U = U_\mathrm{Th} - R_\mathrm{Th} I.$$

This is exactly the terminal voltage of a source $U_\mathrm{Th}$ with internal resistance $R_\mathrm{Th}$. $\blacksquare$

:::premisli
A circuit also contains a current source. Why, when calculating $R_\mathrm{Th}$, do we replace it by open terminals and not by a short circuit?
---
A source that is switched off must give zero of its own quantity. A current source gives current, so switched off means $I = 0$, which is open terminals. A short circuit would mean $U = 0$, that is a switched-off *voltage* source.
:::

**4. Norton's theorem.** The same circuit can also be replaced by an ideal current source $I_\mathrm{N}$ and a parallel resistor $R_\mathrm{N} = R_\mathrm{Th}$. The current $I_\mathrm{N}$ is the short-circuit current between the terminals. A Norton source exists only if $R_\mathrm{Th} \neq 0$. The two equivalents are linked by

$$U_\mathrm{Th} = R_\mathrm{Th} \cdot I_\mathrm{N}.$$

When $U_\mathrm{Th}$ and $I_\mathrm{N}$ are non-zero, any two of the three measurements are enough: the open-circuit voltage, the short-circuit current, the resistance of the circuit with its sources switched off. In the laboratory we often obtain $R_\mathrm{Th}$ as $\frac{U_\mathrm{Th}}{I_\mathrm{N}}$, because we cannot “switch off” the sources inside a device.

**Controlled sources.** A controlled source is not an independent source: its value is determined by a current or voltage elsewhere in the circuit. So when calculating $R_\mathrm{Th}$ we *do not switch it off*. The resistances can then no longer be combined as series and parallel connections. We use one of two routes: $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_\mathrm{N}}$, or we switch off only the independent sources, connect a test source $U_\mathrm{t}$ to the terminals and calculate the current $I_\mathrm{t}$ that it drives into the circuit; then $R_\mathrm{Th} = \frac{U_\mathrm{t}}{I_\mathrm{t}}$.

Example: a $12\,\mathrm{V}$ source with a $4\,\Omega$ resistor to terminal A, and from A to ground a $4\,\Omega$ resistor and a voltage-controlled current source that draws the current $g U_\mathrm{A}$ out of A, with $g = 0.25\,\mathrm{S}$. Open terminals: $\frac{12 - U_\mathrm{A}}{4} = \frac{U_\mathrm{A}}{4} + 0.25\,U_\mathrm{A}$ gives $U_\mathrm{Th} = 4\,\mathrm{V}$. Short circuit: $U_\mathrm{A} = 0$, the controlled source does not conduct, $I_\mathrm{N} = \frac{12}{4} = 3\,\mathrm{A}$. So $R_\mathrm{Th} = \frac{4}{3}\,\Omega$. The test source gives the same: $I_\mathrm{t} = \frac{U_\mathrm{t}}{4} + \frac{U_\mathrm{t}}{4} + 0.25\,U_\mathrm{t} = 0.75\,U_\mathrm{t}$. Anyone who “switched off” the controlled source would get an incorrect $2\,\Omega$.

**5. Matching the load.** A load $R_\mathrm{L}$ on the source $U_\mathrm{Th}$, $R_\mathrm{Th}$ receives the current $I = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{L}}$ and the power

$$P = \frac{U_\mathrm{Th}^2 R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^2}.$$

**Theorem (maximum power).** The power in the load is greatest at $R_\mathrm{L} = R_\mathrm{Th}$ and is then

$$P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}.$$

The proof with the derivative is Task 2 in the section “For the exam”. As $R_\mathrm{L} \to 0$ the voltage is zero, as $R_\mathrm{L} \to \infty$ the current is zero; the power is zero at both ends and has a single peak in between.

:::premisli
With a matched load the efficiency of the equivalent source is $50\,\%$. Does this mean that the efficiency of the original circuit is also $50\,\%$?
---
No. The equivalent source is the same as the original circuit only *externally*, at the terminals. The power dissipated in the internal resistors can be quite different from that in $R_\mathrm{Th}$. Example 3 shows a circuit with an efficiency below $25\,\%$.
:::

## Rešeni primeri

### Example 1 (easier): a divider for a conductivity meter

A conductivity meter in a bioreactor is supplied by a voltage divider: a $24\,\mathrm{V}$ source, $R_1 = 6\,\mathrm{k\Omega}$ at the top, $R_2 = 3\,\mathrm{k\Omega}$ at the bottom. Across $R_2$ we connect a measuring electrode with a resistance of $R_\mathrm{L} = 6\,\mathrm{k\Omega}$. Find the equivalent source and the voltage across the electrode.

**Podatki:** $U_0 = 24\,\mathrm{V}$, $R_1 = 6\,\mathrm{k\Omega}$, $R_2 = 3\,\mathrm{k\Omega}$, $R_\mathrm{L} = 6\,\mathrm{k\Omega}$
**Iščemo:** $U_\mathrm{Th}$, $R_\mathrm{Th}$, $U_\mathrm{L}$

:::formula
$U_\mathrm{Th} = U_0 \dfrac{R_2}{R_1 + R_2}$, $R_\mathrm{Th} = \dfrac{R_1 R_2}{R_1 + R_2}$, $U_\mathrm{L} = U_\mathrm{Th}\dfrac{R_\mathrm{L}}{R_\mathrm{Th} + R_\mathrm{L}}$
:::

**Rešitev:**

1. Without the electrode this is an ordinary divider: $U_\mathrm{Th} = 24 \cdot \frac{3}{6 + 3} = 8\,\mathrm{V}$.
2. We short-circuit the source; from the terminals we see $R_1$ and $R_2$ in parallel: $R_\mathrm{Th} = \frac{6 \cdot 3}{6 + 3} = 2\,\mathrm{k\Omega}$.
3. With the electrode: $U_\mathrm{L} = 8 \cdot \frac{6}{2 + 6} = 6\,\mathrm{V}$.
4. Answer: the equivalent source is $8\,\mathrm{V}$ with $2\,\mathrm{k\Omega}$; the electrode gets $6\,\mathrm{V}$, not $8\,\mathrm{V}$, because it loads the divider.

### Example 2: superposition of two sources

We model a microbial fuel cell by a source $U_1 = 12\,\mathrm{V}$ with internal resistance $R_1 = 4\,\Omega$ to node A. From A a resistor $R_2 = 6\,\Omega$ goes to ground, and an additional converter injects a current $I_0 = 2\,\mathrm{A}$ into A. Calculate the potential $U_\mathrm{A}$ by superposition.

**Podatki:** $U_1 = 12\,\mathrm{V}$, $R_1 = 4\,\Omega$, $R_2 = 6\,\Omega$, $I_0 = 2\,\mathrm{A}$
**Iščemo:** $U_\mathrm{A}$

:::formula
$U_\mathrm{A} = U_\mathrm{A}' + U_\mathrm{A}''$; $U_\mathrm{A}' = U_1\dfrac{R_2}{R_1 + R_2}$ (current source open), $U_\mathrm{A}'' = I_0 \dfrac{R_1 R_2}{R_1 + R_2}$ (voltage source short-circuited)
:::

**Rešitev:**

1. Only $U_1$, current source open: a divider, $U_\mathrm{A}' = 12 \cdot \frac{6}{10} = 7.2\,\mathrm{V}$.
2. Only $I_0$, voltage source short-circuited: $R_1$ and $R_2$ are in parallel, $\frac{4 \cdot 6}{4 + 6} = 2.4\,\Omega$, so $U_\mathrm{A}'' = 2 \cdot 2.4 = 4.8\,\mathrm{V}$.
3. Sum: $U_\mathrm{A} = 7.2 + 4.8 = 12\,\mathrm{V}$.
4. Check with Kirchhoff's current law at A: $\frac{12 - 12}{4} = 0\,\mathrm{A}$ flows in from $R_1$ and $2\,\mathrm{A}$ from the source, while $\frac{12}{6} = 2\,\mathrm{A}$ flows out through $R_2$. Correct.
5. Answer: $U_\mathrm{A} = 12\,\mathrm{V}$. Interestingly, the current through the fuel cell is exactly zero, because the converter alone covers the consumption of the resistor $R_2$.

### Example 3 (harder, exam level): matching and efficiency

To the circuit from Example 2 we add a resistor $R_3 = 3.6\,\Omega$ from A to the terminals, to which we connect a pump with resistance $R_\mathrm{L}$. (a) Find the Thévenin and Norton equivalent sources. (b) At which $R_\mathrm{L}$ is the power in the pump greatest, and what is it? (c) What is the efficiency of the original circuit then?

**Podatki:** $U_1 = 12\,\mathrm{V}$, $R_1 = 4\,\Omega$, $R_2 = 6\,\Omega$, $I_0 = 2\,\mathrm{A}$, $R_3 = 3.6\,\Omega$
**Iščemo:** $U_\mathrm{Th}$, $R_\mathrm{Th}$, $I_\mathrm{N}$, $R_\mathrm{L}$ for maximum power, $P_\mathrm{max}$, efficiency $\eta$

:::formula
$R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$, $I_\mathrm{N} = \dfrac{U_\mathrm{Th}}{R_\mathrm{Th}}$, $\eta = \dfrac{P_\mathrm{L}}{P_\mathrm{sources}}$
:::

**Rešitev:**

1. Open terminals: no current flows through $R_3$, so $U_\mathrm{Th} = U_\mathrm{A} = 12\,\mathrm{V}$ from Example 2.
2. We switch off the sources ($U_1$ short-circuited, $I_0$ open). From the terminals we see $R_3$ in series with $R_1 \parallel R_2$: $R_\mathrm{Th} = 2.4 + 3.6 = 6\,\Omega$.
3. Norton current: $I_\mathrm{N} = \frac{12}{6} = 2\,\mathrm{A}$.
4. Maximum power at $R_\mathrm{L} = 6\,\Omega$: $P_\mathrm{max} = \frac{12^2}{4 \cdot 6} = 6\,\mathrm{W}$.
5. For the efficiency we go back to the original circuit. The load current is $I_\mathrm{L} = \frac{12}{12} = 1\,\mathrm{A}$ and the load voltage $6\,\mathrm{V}$, so $U_\mathrm{A} = 6 + 3.6 \cdot 1 = 9.6\,\mathrm{V}$.
6. The fuel cell supplies a current of $\frac{12 - 9.6}{4} = 0.6\,\mathrm{A}$ and a power of $12 \cdot 0.6 = 7.2\,\mathrm{W}$. The current source supplies $2 \cdot 9.6 = 19.2\,\mathrm{W}$. Together $26.4\,\mathrm{W}$.
7. Check at A: $0.6 + 2 = 2.6\,\mathrm{A}$ flows in, $\frac{9.6}{6} + 1 = 2.6\,\mathrm{A}$ flows out. Correct.
8. Efficiency: $\eta = \frac{6}{26.4} \approx 0.227$.
9. Answer: $U_\mathrm{Th} = 12\,\mathrm{V}$, $R_\mathrm{Th} = 6\,\Omega$, $I_\mathrm{N} = 2\,\mathrm{A}$; maximum power $6\,\mathrm{W}$ at $R_\mathrm{L} = 6\,\Omega$; the efficiency of the original circuit is only about $23\,\%$, not $50\,\%$.

### Example 4 – your turn: the heater from the introduction

Let us return to the exam problem from the introduction.

**Podatki:** $U_0 = 12\,\mathrm{V}$, $R_1 = 4\,\Omega$, $R_2 = 12\,\Omega$, $R_3 = 2\,\Omega$
**Iščemo:** $R_\mathrm{L}$ for maximum power and $P_\mathrm{max}$

:::formula
$R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$
:::

**Rešitev:**

1. Open terminals: $U_\mathrm{Th} = 12 \cdot \frac{12}{4 + 12} = 9\,\mathrm{V}$, because no current flows through $R_3$.
2. Source short-circuited: $R_\mathrm{Th} = \frac{4 \cdot 12}{4 + 12} + 2 = 5\,\Omega$.
3. Now choose $R_\mathrm{L}$ and calculate the maximum power yourself.

:::premisli
What are $R_\mathrm{L}$ and $P_\mathrm{max}$? Also check that at $R_\mathrm{L} = 2\,\Omega$ and $R_\mathrm{L} = 10\,\Omega$ the power really is smaller.
---
$R_\mathrm{L} = 5\,\Omega$ and $P_\mathrm{max} = \frac{9^2}{4 \cdot 5} = 4.05\,\mathrm{W}$. At $2\,\Omega$ we have $P = \left(\frac{9}{7}\right)^2 \cdot 2 \approx 3.31\,\mathrm{W}$, at $10\,\Omega$ we have $P = \left(\frac{9}{15}\right)^2 \cdot 10 = 3.6\,\mathrm{W}$. Both are smaller, as the theorem predicts.
:::

## Pogoste napake

- **The sources stay switched on for $R_\mathrm{Th}$.** Anyone who leaves a source in the circuit when calculating the resistance does not get a resistance but a ratio that depends on the source. Switch off all the independent sources: short-circuit the voltage sources, open the current sources.
- **A controlled source switched off.** A controlled source stays in the circuit; you obtain $R_\mathrm{Th}$ with a test source or as $\frac{U_\mathrm{Th}}{I_\mathrm{N}}$, otherwise the resistance comes out wrong (in the example from the explanation $2\,\Omega$ instead of $\frac{4}{3}\,\Omega$).
- **A current source short-circuited.** This is the rule the wrong way round. A switched-off current source gives zero current, and that means open terminals.
- **Superposition of powers.** Power is not linear in the current. First add the currents or voltages, and only then calculate the power.
- **“A matched load means an efficiency of $50\,\%$ for the device.”** An efficiency of $50\,\%$ holds only for the equivalent source. The original circuit can have any efficiency, as in Example 3. That is why loads are *not* matched in electrical power engineering: we want high efficiency, not maximum power.
- **The load stays connected for $U_\mathrm{Th}$.** The voltage of the Thévenin source is the *open-circuit* voltage. With the load you would measure $U_\mathrm{L}$, which is smaller.

## Povzetek

- Superposition: in a linear circuit the response is the sum of the contributions of the individual sources, with the other sources switched off (voltage source = short circuit, current source = open terminals). It does not hold for power.
- Thévenin: seen from terminals A, B, a linear circuit is a source $U_\mathrm{Th}$ (open-circuit voltage) with a series $R_\mathrm{Th}$ (resistance with the sources switched off).
- Norton: a current source $I_\mathrm{N}$ (short-circuit current) with a parallel $R_\mathrm{Th}$; $U_\mathrm{Th} = R_\mathrm{Th} I_\mathrm{N}$.
- Maximum power in the load at $R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$; an efficiency of $50\,\%$ holds only for the equivalent source.

## Za izpit

You must be able to state:
- when a circuit is linear and what the superposition theorem says (with the rule for switching off sources);
- Thévenin's and Norton's theorems with the exact meaning of $U_\mathrm{Th}$, $I_\mathrm{N}$ and $R_\mathrm{Th}$;
- the derivation of $U = U_\mathrm{Th} - R_\mathrm{Th} I$ from superposition;
- how you obtain $R_\mathrm{Th}$ if the circuit contains controlled sources (test source or $\frac{U_\mathrm{Th}}{I_\mathrm{N}}$);
- the condition for maximum power with its proof, and why an efficiency of $50\,\%$ does not hold for the original circuit.

### Task 1

A sensor in a nutrient solution is part of a bridge circuit. A source $U_0 = 10\,\mathrm{V}$ supplies two parallel dividers. The left one: $R_1 = 1\,\mathrm{k\Omega}$ at the top, $R_2 = 1\,\mathrm{k\Omega}$ at the bottom, midpoint C. The right one: $R_3 = 1\,\mathrm{k\Omega}$ at the top, the sensor $R_4 = 1.5\,\mathrm{k\Omega}$ at the bottom, midpoint D. (a) Find the Thévenin and Norton equivalent sources between D and C. (b) What voltage does an amplifier with an input resistance of $10\,\mathrm{k\Omega}$ show? (c) What is the maximum power the bridge can deliver to a load between D and C?

**Rešitev:**

1. Open terminals: $U_\mathrm{D} = 10 \cdot \frac{1.5}{2.5} = 6\,\mathrm{V}$ and $U_\mathrm{C} = 10 \cdot \frac{1}{2} = 5\,\mathrm{V}$, so $U_\mathrm{Th} = 6 - 5 = 1\,\mathrm{V}$.
2. We short-circuit the source: the upper and lower nodes become one. From C to this node $R_1$ and $R_2$ are in parallel ($500\,\Omega$), from D $R_3$ and $R_4$ are in parallel ($\frac{1000 \cdot 1500}{2500} = 600\,\Omega$).
3. These two resistances are in series: $R_\mathrm{Th} = 500 + 600 = 1100\,\Omega$.
4. Norton current: $I_\mathrm{N} = \frac{1}{1100}\,\mathrm{A} \approx 0.909\,\mathrm{mA}$.
5. Amplifier: $U_\mathrm{L} = 1 \cdot \frac{10000}{1100 + 10000} \approx 0.901\,\mathrm{V}$, that is about $10\,\%$ less than the open-circuit voltage.
6. Maximum power at $R_\mathrm{L} = 1100\,\Omega$: $P_\mathrm{max} = \frac{1}{4 \cdot 1100}\,\mathrm{W} \approx 0.227\,\mathrm{mW}$.
7. Answer: $U_\mathrm{Th} = 1\,\mathrm{V}$ (D more positive than C), $R_\mathrm{Th} = 1.1\,\mathrm{k\Omega}$, $I_\mathrm{N} \approx 0.91\,\mathrm{mA}$; the amplifier shows about $0.90\,\mathrm{V}$; the maximum power is about $0.23\,\mathrm{mW}$.

### Task 2

Derive the load resistance $R_\mathrm{L} > 0$ at which a load on the source $U_\mathrm{Th}$, $R_\mathrm{Th} > 0$ receives maximum power. Justify that this is a maximum, and prove that the efficiency of the equivalent source is then $50\,\%$.

**Rešitev:**

1. Power in the load: $P(R_\mathrm{L}) = \dfrac{U_\mathrm{Th}^2 R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^2}$.
2. The derivative by the quotient rule: $P'(R_\mathrm{L}) = U_\mathrm{Th}^2 \dfrac{(R_\mathrm{Th} + R_\mathrm{L}) - 2R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^3} = U_\mathrm{Th}^2 \dfrac{R_\mathrm{Th} - R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^3}$.
3. The derivative is zero only at $R_\mathrm{L} = R_\mathrm{Th}$. For $R_\mathrm{L} < R_\mathrm{Th}$ it is positive (the power increases), for $R_\mathrm{L} > R_\mathrm{Th}$ negative (the power decreases). So the global maximum on $(0, \infty)$ is there.
4. We substitute: $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2 R_\mathrm{Th}}{4R_\mathrm{Th}^2} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$.
5. The same current flows through $R_\mathrm{Th}$ and $R_\mathrm{L}$, so the powers divide like the resistances. At $R_\mathrm{L} = R_\mathrm{Th}$ they are equal, the source delivers $2P_\mathrm{max}$ and the efficiency is $\frac{1}{2}$.
6. The conclusion holds only for the equivalent source; for the original circuit see Example 3.

## Drugače: Na sliki

At its terminals every linear source is described by a single line in the $(I, U)$ plane:

:::risba graf
opis: The source line in the (I, U) plane. It crosses the U axis at the Thévenin voltage (open-circuit voltage) and the I axis at the Norton current (short-circuit current); its gradient is minus the Thévenin resistance. The dashed load line passes through the origin. It is drawn for a load with a resistance equal to the Thévenin resistance: the operating point is in the middle of the source line, at half the Norton current and half the Thévenin voltage, and the rectangle below it represents the power.
x: 0 .. 1,25 | 0,5 | I
y: 0 .. 1,25 | 0,5 | U
enako: da
oznake: ne
oznakax: 0,5 | I_N/2
oznakax: 1 | I_N
oznakay: 0,5 | U_{Th}/2
oznakay: 1 | U_{Th}
pravokotnik: 0; 0 .. 0,5; 0,5 | oranžna
črta: 0; 1 -> 1; 0 | debelo modra
črta: 0; 0 -> 1,15; 1,15 | črtkano zelena
točka: 0,5; 0,5 | operating point | desno | oranžna
napis: 0,04; 1,18 | U = U_{Th} − R_{Th}·I | desno | modra
napis: 0,95; 1,05 | U = R_L·I | levo | zelena
napis: 0,36; 0,13 | P | sredina | oranžna debelo
podnapis: The case drawn is the one in which the load resistance equals the Thévenin resistance.
:::

The line crosses the $U$ axis at $U_\mathrm{Th}$ (open terminals, $I = 0$) and the $I$ axis at $I_\mathrm{N}$ (short circuit, $U = 0$). Its gradient is $-R_\mathrm{Th}$. The load is the line $U = R_\mathrm{L} I$ through the origin; the operating point is the intersection. The power is the area of the rectangle below the operating point. It is greatest when the operating point is in the middle of the source line: there $U = \frac{U_\mathrm{Th}}{2}$ and $I = \frac{I_\mathrm{N}}{2}$.

The Thévenin and Norton circuits are thus two ways of drawing the same line: by its intercept on the $U$ axis or by its intercept on the $I$ axis.

## Drugače: Uporaba v stroki

**Electrophysiology.** To an electrode a cell membrane behaves like a Thévenin source: the resting potential (about $-70\,\mathrm{mV}$) with an internal resistance that can be several tens of megaohms for a glass microelectrode. The amplifier must have an input resistance much greater than this, otherwise it measures too little. This is the same calculation as in Task 1, only with different numbers.

**Biosensors.** Thermistors, strain gauges and electrochemical sensors are often part of a bridge circuit. An engineer replaces the bridge by a Thévenin source in order to choose the amplifier and to estimate the noise, which is proportional to $\sqrt{R_\mathrm{Th}}$.

**Energy harvesting.** In microbial fuel cells and implants powered by body heat the source is weak and power is precious. Here the load is matched *deliberately*: the electronics continually search for $R_\mathrm{L} = R_\mathrm{Th}$ (maximum power point tracking). In a power plant it is exactly the reverse: a generator has a small internal resistance, because we want high efficiency.

## Drugače: Bolj natančno

**Alternating current.** For circuits with resistors, inductors and capacitors at a single frequency, Thévenin's theorem holds with complex phasors: a source $\underline{U}_\mathrm{Th}$ and an impedance $\underline{Z}_\mathrm{Th} = R_\mathrm{Th} + \mathrm{j}X_\mathrm{Th}$. The greatest active power goes to a load with the conjugate impedance, $\underline{Z}_\mathrm{L} = R_\mathrm{Th} - \mathrm{j}X_\mathrm{Th}$: the reactive part cancels, and what remains is the condition for the resistance from this lesson.

**The limits of the theorem.** The theorem requires linearity. A diode, a solar cell or a battery at large currents does not have a straight $U(I)$ characteristic. Around a chosen operating point they can be replaced by a Thévenin source only for small changes (linearisation). This is how transistors are treated in electronics for small signals.

## Preveri se

? Which table of measurements at the terminals corresponds to the source $U_\mathrm{Th} = 6\,\mathrm{V}$, $R_\mathrm{Th} = 2\,\Omega$?
- $(0\,\mathrm{A}, 6\,\mathrm{V})$, $(1\,\mathrm{A}, 8\,\mathrm{V})$, $(3\,\mathrm{A}, 12\,\mathrm{V})$
~ The terminal voltage falls as the current increases, because a voltage drop appears across $R_\mathrm{Th}$.
+ $(0\,\mathrm{A}, 6\,\mathrm{V})$, $(1\,\mathrm{A}, 4\,\mathrm{V})$, $(3\,\mathrm{A}, 0\,\mathrm{V})$
- $(0\,\mathrm{A}, 0\,\mathrm{V})$, $(1\,\mathrm{A}, 2\,\mathrm{V})$, $(3\,\mathrm{A}, 6\,\mathrm{V})$
~ This is the characteristic of a $2\,\Omega$ resistor, not of a source: with open terminals the source gives $6\,\mathrm{V}$.
- $(0\,\mathrm{A}, 6\,\mathrm{V})$, $(1\,\mathrm{A}, 6\,\mathrm{V})$, $(3\,\mathrm{A}, 6\,\mathrm{V})$
~ This is how an ideal source without internal resistance behaves.
> $U = 6 - 2I$: at $1\,\mathrm{A}$ it is $4\,\mathrm{V}$, at $3\,\mathrm{A}$ (short circuit) $0\,\mathrm{V}$.

? A glass microelectrode has $R_\mathrm{Th} = 1\,\mathrm{M\Omega}$ and a voltmeter an input resistance of $10\,\mathrm{M\Omega}$. Approximately what part of the true voltage does it measure?
- about $10\,\%$
~ This is the ratio $\frac{1}{10}$, but the divider gives $\frac{R_\mathrm{L}}{R_\mathrm{Th} + R_\mathrm{L}}$.
+ about $91\,\%$
- about $50\,\%$
~ It would measure half only if the resistances were equal.
- exactly $100\,\%$
~ Every finite input resistance loads the source.
> $\frac{10}{1 + 10} \approx 0.91$.

? Why does superposition not hold for power?
- Because power is not defined in a circuit with several sources.
~ Power is defined; it just does not add up source by source.
- Because superposition holds only for current sources.
~ It holds for all the independent sources in a linear circuit.
+ Because power is proportional to the square of the current, and $(I' + I'')^2 \neq I'^2 + I''^2$.
> The mixed term $2I'I''R$ is missing if you add the powers. First add the currents.

? A Norton source has $I_\mathrm{N} = 0.5\,\mathrm{A}$ and $R_\mathrm{Th} = 20\,\Omega$. Which Thévenin source corresponds to it?
- $40\,\mathrm{V}$ and $20\,\Omega$
~ This is $\frac{R_\mathrm{Th}}{I_\mathrm{N}}$. The correct relationship is $U_\mathrm{Th} = R_\mathrm{Th} I_\mathrm{N}$.
+ $10\,\mathrm{V}$ and $20\,\Omega$
- $10\,\mathrm{V}$ and $0\,\Omega$
~ The resistance stays the same; it only changes from parallel to series.
- $0.5\,\mathrm{V}$ and $20\,\Omega$
~ Current and voltage are not the same number; multiply by $R_\mathrm{Th}$.
> $U_\mathrm{Th} = 20 \cdot 0.5 = 10\,\mathrm{V}$.

? A microbial fuel cell has $0.8\,\mathrm{V}$ with open terminals, and its short-circuit current is $4\,\mathrm{mA}$. With which load does it deliver the greatest power?
- $100\,\Omega$
~ This is $\frac{0.4}{0.004}$: with a matched load the voltage is indeed half of $U_\mathrm{Th}$, but the current is also only half of $I_\mathrm{N}$, so $R_\mathrm{L} = \frac{0.4}{0.002} = 200\,\Omega$.
- $0.2\,\Omega$
~ You substituted the current in milliamperes: $\frac{0.8}{4} = 0.2$. In amperes it is $\frac{0.8}{0.004} = 200\,\Omega$.
+ $200\,\Omega$, and the power is then $0.8\,\mathrm{mW}$
- with the smallest possible load resistance, because the current is greatest
~ In a short circuit the voltage is zero, and so the power is zero too.
> $R_\mathrm{Th} = \frac{0.8}{0.004} = 200\,\Omega$ and $P_\mathrm{max} = \frac{0.8^2}{4 \cdot 200} = 0.8\,\mathrm{mW}$.

:::simboli
U_\mathrm{Th} | voltage of the Thévenin source (open-circuit voltage) | U_\mathrm{Th} = R_\mathrm{Th} \cdot I_\mathrm{N} | V
R_\mathrm{Th} | internal resistance of the equivalent source | | \Omega | sources switched off
I_\mathrm{N} | current of the Norton source (short-circuit current) | I_\mathrm{N} = \frac{U_\mathrm{Th}}{R_\mathrm{Th}} | A
R_\mathrm{L} | load resistance | | \Omega
U_\mathrm{L} | voltage across the load | U_\mathrm{L} = U_\mathrm{Th}\frac{R_\mathrm{L}}{R_\mathrm{Th} + R_\mathrm{L}} | V
P | power in the load | P = \frac{U_\mathrm{Th}^2 R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^2} | W
P_\mathrm{max} | maximum power in the load | P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}} | W | at $R_\mathrm{L} = R_\mathrm{Th}$
P_\mathrm{L} | power in the load | | W
P_\mathrm{sources} | power of all the sources | | W
\eta | efficiency | \eta = \frac{P_\mathrm{L}}{P_\mathrm{sources}} | –
U | terminal voltage | U = U_\mathrm{Th} - R_\mathrm{Th} I | V
I | current through the terminals | | A
U_0, U_1 | driving voltage of the source | | V
I_0 | current of the current source | | A
R_1, R_2, R_3 | resistors of the circuit | | \Omega
U_\mathrm{A} | potential of node A | U_\mathrm{A} = U_\mathrm{A}' + U_\mathrm{A}'' | V
U_\mathrm{A}', U_\mathrm{A}'' | contributions of the individual sources to the potential of A | | V
U_\mathrm{t} | voltage of the test source | | V
I_\mathrm{t} | current of the test source into the circuit | | A
g | conductance of the controlled source | | S | the controlled current is $g U_\mathrm{A}$
:::
