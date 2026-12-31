---
izvirnik: 11f5ac912a0e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a field trip to an observatory, a technician shows you the motor that rotates the telescope dome. It is connected with three line conductors and a neutral conductor. He says that there is $230\,\mathrm{V}$ between each line conductor and neutral.

Your classmate Matej immediately concludes: “Then there is $460\,\mathrm{V}$ between two line conductors, because the two voltages add up.” The technician measures it. The voltmeter shows approximately $400\,\mathrm{V}$.

Who is right and why? The answer lies in the fact that the two voltages are not in phase. Almost all electrical energy is generated, transmitted and used in three-phase form. This is how the drive motors of telescopes and radio antennas, the compressors of detector coolers and the entire power transmission grid work. If you understand the three-phase system, you can choose the connection of a motor, size the conductors and calculate the power.

## Razlaga

**Starting point: one source.** You already know the single-phase circuit. One source with the phasor $\underline{U}$ drives a current $\underline{I} = \underline{U} / \underline{Z}$ through two conductors. The active power is $P = U I \cos\varphi$, where $\varphi$ is the angle of the load impedance. The instantaneous power, however, oscillates at twice the frequency: it drops twice in every period, and with an inductive or capacitive load it even drops below zero.

**The first difference: three sources.** A generator has three identical windings, displaced in space by $120^\circ$. Three voltages with the same RMS value $U_{\mathrm{f}}$ and the same frequency are induced in them. In time they are shifted by a third of a period. With phasors:

$$\underline{U}_1 = U_{\mathrm{f}} \angle 0^\circ$$

$$\underline{U}_2 = U_{\mathrm{f}} \angle -120^\circ$$

$$\underline{U}_3 = U_{\mathrm{f}} \angle 120^\circ$$

Such a system is called a **balanced three-phase system**. The phasors form an equilateral triangle, so their sum is zero at every instant:

$$\underline{U}_1 + \underline{U}_2 + \underline{U}_3 = 0$$

**The second difference: two kinds of voltage.** In a **star connection (Y)** the ends of the three windings are joined at a common point, the star point. A neutral conductor N can be connected to it. The voltage between a line conductor and the star point is the **phase voltage** $U_{\mathrm{f}}$. The voltage between two line conductors is the **line voltage** $U_{\mathrm{m}}$.

This is Matej's mistake. The line voltage is the *difference* of the phasors $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$, not the sum of their magnitudes. The phasors make an angle of $120^\circ$. The difference is the base of an isosceles triangle with equal sides $U_{\mathrm{f}}$ and an angle of $120^\circ$ between them. Its length is $2 U_{\mathrm{f}} \cos 30^\circ$:

$$U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$$

For our mains supply: $\sqrt{3} \cdot 230\,\mathrm{V} \approx 398\,\mathrm{V}$. That is why we write $230/400\,\mathrm{V}$.

:::premisli
Matej got $2 U_{\mathrm{f}}$. For what phase shift between the phasors would he be right? Why is the difference shorter at $120^\circ$?
---
Because the phasors do not point in opposite directions. The difference of two phasors of equal length is $2 U_{\mathrm{f}}$ only if they are shifted by $180^\circ$. At $120^\circ$ the difference is shorter, $\sqrt{3}\,U_{\mathrm{f}} \approx 1.73\, U_{\mathrm{f}}$.
:::

In a star connection, each line conductor carries the same current as the corresponding load: $I_{\mathrm{v}} = I_{\mathrm{f}}$. The neutral conductor carries the sum of all three currents.

:::premisli
We connect three equal impedances in star. Predict how much current flows in the neutral conductor.
---
None. The three currents are equal in magnitude and shifted by $120^\circ$, just like the voltages, so their sum is zero. A balanced load, for example a motor, therefore does not need a neutral conductor.
:::

**The third difference: the delta connection (Δ).** Now we connect the load differently. Each impedance is between two line conductors, and there is no star point and no neutral. Here too, $U_{\mathrm{f}}$ denotes the voltage across one phase of the load, but this is now simply the line voltage: $U_{\mathrm{f}} = U_{\mathrm{m}}$. The line current, on the other hand, is the difference of two load currents ($\underline{I}_{12}$ flows through the impedance between conductors 1 and 2), for example $\underline{I}_1 = \underline{I}_{12} - \underline{I}_{31}$. With the same triangle as for the voltages you get $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$.

In star the $\sqrt{3}$ goes with the voltage, in delta with the current:

| Quantity | Star (Y) | Delta (Δ) |
|---|---|---|
| load voltage | $U_{\mathrm{m}} / \sqrt{3}$ | $U_{\mathrm{m}}$ |
| line current | $I_{\mathrm{v}} = I_{\mathrm{f}}$ | $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$ |
| neutral conductor | possible | none |

**The fourth difference: power.** Each phase of the load receives $U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$, just like a single-phase load. With a balanced load all three are equal:

$$P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$$

On the rating plate and with meters, however, it is the line voltage and the line current that are accessible. If you insert the relationships from the table, you get the same expression for both connections:

$$P = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$$

In star, for example, you insert $U_{\mathrm{f}} = U_{\mathrm{m}}/\sqrt{3}$ and $I_{\mathrm{f}} = I_{\mathrm{v}}$, since $3/\sqrt{3} = \sqrt{3}$. In delta the $\sqrt{3}$ cancels at the current.

Similarly, the reactive power is $Q = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \sin\varphi$ and the apparent power $S = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}}$. Here too, the angle $\varphi$ is the angle of the impedance of one phase of the load. It is the angle between the phase voltage and the phase current, not between $U_{\mathrm{m}}$ and $I_{\mathrm{v}}$.

One more difference from the single-phase circuit is important in practice. The instantaneous powers of the three phases add up to a *constant* value, $p(t) = P$. The motor therefore does not vibrate, which is very welcome in a telescope drive. For the same power you also need less copper than with three separate single-phase circuits.

## Rešeni primeri

### Example 1: a heater in star

In the observatory dome a three-phase heater warms the air so that dew does not collect on the mirror. It has three heating resistors of $40\,\Omega$ each, connected in star to a $230/400\,\mathrm{V}$ supply. What are the voltage across a resistor, the line current and the power of the heater?

**Podatki:** $U_{\mathrm{m}} = 400\,\mathrm{V}$, $R = 40\,\Omega$, star connection, $\cos\varphi = 1$ (pure resistors)
**Iščemo:** phase voltage $U_{\mathrm{f}}$, current $I_{\mathrm{v}}$, power $P$

:::formula
$U_{\mathrm{f}} = \dfrac{U_{\mathrm{m}}}{\sqrt{3}}$, $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{U_{\mathrm{f}}}{R}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$
:::

**Rešitev:**

1. In star each resistor gets the phase voltage: $U_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{\sqrt{3}} \approx 230.94\,\mathrm{V}$.
2. The current through a resistor is also the line current: $I_{\mathrm{f}} = \dfrac{230.94\,\mathrm{V}}{40\,\Omega} \approx 5.774\,\mathrm{A}$.
3. Power of the three phases: $P = 3 \cdot 230.94\,\mathrm{V} \cdot 5.774\,\mathrm{A} \approx 4000\,\mathrm{W}$.
4. Check with the line values: $\sqrt{3} \cdot 400\,\mathrm{V} \cdot 5.774\,\mathrm{A} \approx 4000\,\mathrm{W}$.
5. Answer: the voltage across each resistor is approximately $231\,\mathrm{V}$, each line conductor carries $5.77\,\mathrm{A}$, and the power of the heater is $4\,\mathrm{kW}$.

### Example 2: the same heater in delta

When it is bitterly cold, the technician switches the same three resistors of $40\,\Omega$ each to delta. The supply is the same. What are the current through a resistor, the line current and the power now?

**Podatki:** $U_{\mathrm{m}} = 400\,\mathrm{V}$, $R = 40\,\Omega$, delta connection, $\cos\varphi = 1$
**Iščemo:** phase current $I_{\mathrm{f}}$, current $I_{\mathrm{v}}$, power $P$

:::formula
$U_{\mathrm{f}} = U_{\mathrm{m}}$, $I_{\mathrm{f}} = \dfrac{U_{\mathrm{f}}}{R}$, $I_{\mathrm{v}} = \sqrt{3}\, I_{\mathrm{f}}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}}$
:::

**Rešitev:**

1. In delta each resistor is between two line conductors, so $U_{\mathrm{f}} = 400\,\mathrm{V}$.
2. Current through a resistor: $I_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{40\,\Omega} = 10\,\mathrm{A}$.
3. The line current is the difference of two phase currents: $I_{\mathrm{v}} = \sqrt{3} \cdot 10\,\mathrm{A} \approx 17.32\,\mathrm{A}$.
4. Power: $P = 3 \cdot 400\,\mathrm{V} \cdot 10\,\mathrm{A} = 12000\,\mathrm{W}$.
5. Comparison with star: the voltage across a resistor is $\sqrt{3}$ times greater, so the current is also $\sqrt{3}$ times greater. The power in a resistor is $3$ times greater.
6. Answer: the current is $10\,\mathrm{A}$ through each resistor and $17.3\,\mathrm{A}$ in a line conductor, and the power is $12\,\mathrm{kW}$, three times as much as in star.

### Example 3: a radio telescope drive

The azimuth drive of a radio telescope is powered by a three-phase motor connected in delta to a $400\,\mathrm{V}$ supply. The ammeter on a supply conductor shows $12\,\mathrm{A}$, and the power factor is $0.82$. Calculate the active, reactive and apparent power and the magnitude of the impedance of one winding.

**Podatki:** $U_{\mathrm{m}} = 400\,\mathrm{V}$, $I_{\mathrm{v}} = 12\,\mathrm{A}$, $\cos\varphi = 0.82$, delta connection
**Iščemo:** $P$, $Q$, $S$ and $|\underline{Z}|$

:::formula
$S = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}}$, $P = S \cos\varphi$, $Q = S \sin\varphi$, $I_{\mathrm{f}} = \dfrac{I_{\mathrm{v}}}{\sqrt{3}}$, $|\underline{Z}| = \dfrac{U_{\mathrm{f}}}{I_{\mathrm{f}}}$
:::

**Rešitev:**

1. Apparent power from the measured values: $S = \sqrt{3} \cdot 400\,\mathrm{V} \cdot 12\,\mathrm{A} \approx 8314\,\mathrm{VA}$.
2. Active power: $P = 8314\,\mathrm{VA} \cdot 0.82 \approx 6817\,\mathrm{W}$.
3. For the reactive power we need the sine: $\sin\varphi = \sqrt{1 - 0.82^2} \approx 0.5724$, so $Q = 8314 \cdot 0.5724\,\mathrm{var} \approx 4759\,\mathrm{var}$.
4. The second part of the task is the impedance. In delta the current through a winding is smaller than the line current: $I_{\mathrm{f}} = \dfrac{12\,\mathrm{A}}{\sqrt{3}} \approx 6.928\,\mathrm{A}$.
5. The voltage across a winding is the line voltage, $U_{\mathrm{f}} = 400\,\mathrm{V}$, so $|\underline{Z}| = \dfrac{400\,\mathrm{V}}{6.928\,\mathrm{A}} \approx 57.7\,\Omega$.
6. Answer: $P \approx 6.8\,\mathrm{kW}$, $Q \approx 4.8\,\mathrm{kvar}$, $S \approx 8.3\,\mathrm{kVA}$; the impedance of a winding is approximately $57.7\,\Omega$ with an angle of $\arccos 0.82 \approx 34.9^\circ$.

### Example 4: your turn

Aircraft and some spacecraft, for example the former Space Shuttle, have a three-phase supply with a frequency of $400\,\mathrm{Hz}$. The phase voltage is $115\,\mathrm{V}$ and the connection is star. A balanced load, the fans of the cooling system, draws $8\,\mathrm{A}$ from each line conductor at $\cos\varphi = 0.9$. What are the line voltage and the active power of the load?

**Podatki:** $U_{\mathrm{f}} = 115\,\mathrm{V}$, $I_{\mathrm{v}} = 8\,\mathrm{A}$, $\cos\varphi = 0.9$, star connection, $f = 400\,\mathrm{Hz}$
**Iščemo:** line voltage $U_{\mathrm{m}}$ and power $P$

:::formula
$U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$, $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$
:::

**Rešitev:**

1. The connection is star, so the $\sqrt{3}$ goes with the voltage, and the load current equals the line current: $I_{\mathrm{f}} = 8\,\mathrm{A}$.
2. The frequency does not affect the result; the relationships hold at any frequency.
3. Work it out yourself, then check:

:::premisli
What are $U_{\mathrm{m}}$ and $P$?
---
$U_{\mathrm{m}} = \sqrt{3} \cdot 115\,\mathrm{V} \approx 199\,\mathrm{V}$ (which is why such devices are marked $115/200\,\mathrm{V}$). The power is $P = 3 \cdot 115\,\mathrm{V} \cdot 8\,\mathrm{A} \cdot 0.9 = 2484\,\mathrm{W}$.
:::

## Pogoste napake

- **Adding up the magnitudes of voltages.** Matej concluded $230 + 230 = 460\,\mathrm{V}$. The voltages are phasors shifted by $120^\circ$, and the line voltage is their difference. Correct: $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$.
- **The factor $3$ or $\sqrt{3}$ in the wrong place.** Writing $P = 3\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$ gives a power that is $\sqrt{3}$ times too large. Rule: $3$ goes with phase values, $\sqrt{3}$ with the line voltage and the line current.
- **In delta the load current equals the line current.** This is true in star. In delta the line current is the difference of two phase currents, so $I_{\mathrm{f}} = I_{\mathrm{v}} / \sqrt{3}$.
- **The angle $\varphi$ between $U_{\mathrm{m}}$ and $I_{\mathrm{v}}$.** With a balanced load there is an additional shift of $30^\circ$ between the line voltage and the line current. In the power formulas, $\varphi$ is the angle of the impedance of one phase of the load.
- **“The neutral conductor carries the sum of the magnitudes of the currents.”** Currents are phasors. With a balanced load their sum is zero, so no current flows in the neutral conductor. A current appears in it only with an unbalanced load.

## Povzetek

- A balanced three-phase system consists of three equal voltages shifted by $120^\circ$; their sum is zero.
- The phase voltage is between a line conductor and the star point, the line voltage between two line conductors: $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$ (mains supply $230/400\,\mathrm{V}$).
- Star: the load gets $U_{\mathrm{m}}/\sqrt{3}$, the line current equals the load current.
- Delta: the load gets $U_{\mathrm{m}}$, the line current is $\sqrt{3}$ times greater than the load current.
- Power: $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$; $\varphi$ is the angle of the load impedance.
- The same load in delta has three times the power it has in star.
- With a balanced load the current in the neutral conductor is zero and the instantaneous power is constant.

## Za izpit

You need to be able to state:

- the definition of a balanced three-phase system with phasors, and why the sum of the three phase voltages is zero;
- the definitions of phase and line voltage and the derivation of $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$ from the difference of phasors;
- the relationships between load voltage, load current and line current in the star and delta connections;
- the expressions for $P$, $Q$ and $S$ of a balanced load with phase values and with line values, and what the angle $\varphi$ is;
- why the same load in delta has three times the power it has in star;
- when the current in the neutral conductor is zero and why the instantaneous power of a balanced load is constant.

### Task 1

Two balanced loads are connected to the auxiliary supply busbars of a power station with a line voltage of $400\,\mathrm{V}$. The motor of a pump is connected in delta; the impedance of one winding has a magnitude of $30\,\Omega$ and a power factor of $0.8$ (inductive). A heater is connected in star and has three resistors of $32\,\Omega$ each. a) Calculate the line current and the active and reactive power of each load. b) Calculate the total active, reactive and apparent power, the total current in a supply conductor and the overall power factor. Why is the total current not the sum of the currents of the two loads? c) What would the line current and the active power of the motor be if the same windings were connected in star?

**Rešitev:**

1. a) Motor in delta: a winding gets $U_{\mathrm{f}} = 400\,\mathrm{V}$, so $I_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{30\,\Omega} \approx 13.33\,\mathrm{A}$ and $I_{\mathrm{v}} = \sqrt{3} \cdot 13.33\,\mathrm{A} \approx 23.09\,\mathrm{A}$.
2. Power of the motor: $P_1 = 3 \cdot 400\,\mathrm{V} \cdot 13.33\,\mathrm{A} \cdot 0.8 \approx 12800\,\mathrm{W}$. Since $\sin\varphi = \sqrt{1 - 0.8^2} = 0.6$, we have $Q_1 = 3 \cdot 400 \cdot 13.33 \cdot 0.6\,\mathrm{var} \approx 9600\,\mathrm{var}$.
3. Heater in star: a resistor gets $U_{\mathrm{f}} = \dfrac{400\,\mathrm{V}}{\sqrt{3}} \approx 230.94\,\mathrm{V}$, so $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{230.94\,\mathrm{V}}{32\,\Omega} \approx 7.217\,\mathrm{A}$.
4. Power of the heater: $P_2 = 3 \cdot 230.94\,\mathrm{V} \cdot 7.217\,\mathrm{A} \approx 5000\,\mathrm{W}$, $Q_2 = 0$ (pure resistors).
5. b) The active and the reactive powers are each added up separately: $P = 12800\,\mathrm{W} + 5000\,\mathrm{W} = 17800\,\mathrm{W}$, $Q = 9600\,\mathrm{var}$.
6. Apparent power: $S = \sqrt{17800^2 + 9600^2}\,\mathrm{VA} \approx 20224\,\mathrm{VA}$.
7. Total line current: $I_{\mathrm{v}} = \dfrac{S}{\sqrt{3}\, U_{\mathrm{m}}} = \dfrac{20224\,\mathrm{VA}}{\sqrt{3} \cdot 400\,\mathrm{V}} \approx 29.19\,\mathrm{A}$.
8. Overall power factor: $\cos\varphi = \dfrac{17800}{20224} \approx 0.880$.
9. The sum of the magnitudes of the currents would be $23.09\,\mathrm{A} + 7.217\,\mathrm{A} \approx 30.31\,\mathrm{A}$. The currents are phasors: the heater current is in phase with the phase voltage, while the motor current lags by $\arccos 0.8 \approx 36.9^\circ$, so the magnitude of the sum is smaller.
10. c) In star a winding gets $230.94\,\mathrm{V}$: $I_{\mathrm{v}} = I_{\mathrm{f}} = \dfrac{230.94\,\mathrm{V}}{30\,\Omega} \approx 7.698\,\mathrm{A}$ and $P = 3 \cdot 230.94\,\mathrm{V} \cdot 7.698\,\mathrm{A} \cdot 0.8 \approx 4267\,\mathrm{W}$.
11. Answer: motor $23.1\,\mathrm{A}$; $12.8\,\mathrm{kW}$; $9.6\,\mathrm{kvar}$. Heater $7.22\,\mathrm{A}$; $5.0\,\mathrm{kW}$. In total $P = 17.8\,\mathrm{kW}$, $Q = 9.6\,\mathrm{kvar}$, $S \approx 20.2\,\mathrm{kVA}$, $I_{\mathrm{v}} \approx 29.2\,\mathrm{A}$, $\cos\varphi \approx 0.88$. In star the motor would have one third of the line current ($7.70\,\mathrm{A}$) and one third of the power ($4.27\,\mathrm{kW}$).

### Task 2

Derive the relationship between the line voltage and the phase voltage of a balanced three-phase system. Then explain why the expression $P = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$ holds for a balanced load in star and in delta, and state precisely which angle $\varphi$ is.

**Rešitev:**

1. Two phase voltages are $\underline{U}_1 = U_{\mathrm{f}} \angle 0^\circ$ and $\underline{U}_2 = U_{\mathrm{f}} \angle -120^\circ$. The line voltage is the difference of the phasors: $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$.
2. The phasors are the equal sides of an isosceles triangle with an angle of $120^\circ$ at the apex, and the difference is its base. The base angles are $30^\circ$, so the length of the base is $2 U_{\mathrm{f}} \cos 30^\circ = \sqrt{3}\, U_{\mathrm{f}}$.
3. The same with complex numbers: $1 - \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) = \tfrac{3}{2} + \mathrm j \tfrac{\sqrt{3}}{2}$, the magnitude is $\sqrt{\tfrac{9}{4} + \tfrac{3}{4}} = \sqrt{3}$. So $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$, and the phasor $\underline{U}_{12}$ leads $\underline{U}_1$ by $30^\circ$.
4. Each phase of a balanced load receives $U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$, where $U_{\mathrm{f}}$ and $I_{\mathrm{f}}$ are the voltage and current of one impedance. In total: $P = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi$.
5. Star: $U_{\mathrm{f}} = U_{\mathrm{m}}/\sqrt{3}$ and $I_{\mathrm{f}} = I_{\mathrm{v}}$, so $P = 3 \cdot \dfrac{U_{\mathrm{m}}}{\sqrt{3}} \cdot I_{\mathrm{v}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$.
6. Delta: $U_{\mathrm{f}} = U_{\mathrm{m}}$ and $I_{\mathrm{f}} = I_{\mathrm{v}}/\sqrt{3}$, so $P = 3 \cdot U_{\mathrm{m}} \cdot \dfrac{I_{\mathrm{v}}}{\sqrt{3}} \cos\varphi = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$.
7. Answer: $U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}}$; the expression for the power is the same for both connections, because the factor $\sqrt{3}$ goes once with the voltage and once with the current. The angle $\varphi$ is the angle of the impedance of one phase of the load, that is, the angle between the voltage and current of the same impedance. It is not the angle between $U_{\mathrm{m}}$ and $I_{\mathrm{v}}$, because with a balanced load there is an additional shift of $30^\circ$ between them.

### Task 3

Three heaters are connected in star to a $230/400\,\mathrm{V}$ supply with a neutral conductor: $23\,\Omega$ each in the first and second phases, and $46\,\Omega$ in the third. Use a phase voltage of $230\,\mathrm{V}$. a) Calculate the currents in the line conductors and the current in the neutral conductor. b) Calculate the total power. c) Explain why the current in the neutral conductor is zero with three identical heaters.

**Rešitev:**

1. a) The neutral conductor keeps the star point of the load at the potential of the star point of the source, so each heater gets $230\,\mathrm{V}$: $I_1 = I_2 = \dfrac{230\,\mathrm{V}}{23\,\Omega} = 10\,\mathrm{A}$, $I_3 = \dfrac{230\,\mathrm{V}}{46\,\Omega} = 5\,\mathrm{A}$.
2. The heaters are resistors, so each current is in phase with its own phase voltage: $\underline{I}_1 = 10\,\mathrm{A} \angle 0^\circ$, $\underline{I}_2 = 10\,\mathrm{A} \angle -120^\circ$, $\underline{I}_3 = 5\,\mathrm{A} \angle 120^\circ$.
3. In components: $\underline{I}_1 = 10\,\mathrm{A}$, $\underline{I}_2 = (-5 - \mathrm j\, 8.66)\,\mathrm{A}$, $\underline{I}_3 = (-2.5 + \mathrm j\, 4.33)\,\mathrm{A}$.
4. The current in the neutral conductor is the sum of the phasors: $\underline{I}_{\mathrm N} = (10 - 5 - 2.5)\,\mathrm{A} + \mathrm j\,(-8.66 + 4.33)\,\mathrm{A} = (2.5 - \mathrm j\, 4.33)\,\mathrm{A}$.
5. Magnitude: $I_{\mathrm N} = \sqrt{2.5^2 + 4.33^2}\,\mathrm{A} \approx 5\,\mathrm{A}$, angle $-60^\circ$.
6. A quicker way: we write $\underline{I}_3$ as $10\,\mathrm{A} \angle 120^\circ - 5\,\mathrm{A} \angle 120^\circ$. Three equal currents of $10\,\mathrm{A}$ each give a sum of zero, leaving $-5\,\mathrm{A} \angle 120^\circ = 5\,\mathrm{A} \angle -60^\circ$.
7. b) The loads are not equal, so we add up the phase powers separately: $P = 230\,\mathrm{V} \cdot 10\,\mathrm{A} + 230\,\mathrm{V} \cdot 10\,\mathrm{A} + 230\,\mathrm{V} \cdot 5\,\mathrm{A} = 5750\,\mathrm{W}$. The expression $\sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi$ does not hold here, because the line currents are not equal.
8. c) With identical heaters the currents are equal in magnitude and shifted by $120^\circ$. Such phasors form an equilateral triangle, so their sum is zero: $1 + \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) + \left(-\tfrac{1}{2} + \mathrm j \tfrac{\sqrt{3}}{2}\right) = 0$.
9. Answer: the line conductors carry $10\,\mathrm{A}$, $10\,\mathrm{A}$ and $5\,\mathrm{A}$, the neutral conductor $5\,\mathrm{A}$ (not $25\,\mathrm{A}$ and not zero); the total power is $5.75\,\mathrm{kW}$. The current in the neutral conductor is the sum of the phasors and is zero only with a balanced load.

## Drugače: Na sliki

Imagine a clock with three hands of equal length. The first points to $12$, the second to $4$ and the third to $8$. These are the phase voltages $\underline{U}_1$, $\underline{U}_2$ and $\underline{U}_3$. All three rotate together, at the same speed, so the picture does not change.

- Join the tips of the hands with line segments. You get an equilateral triangle.
- Each side of the triangle is one line voltage. The segment from the tip at $4$ to the tip at $12$ is $\underline{U}_{12} = \underline{U}_1 - \underline{U}_2$.
- The side of a triangle inscribed in a circle of radius $U_{\mathrm{f}}$ has length $\sqrt{3}\, U_{\mathrm{f}}$. You would get Matej's $460\,\mathrm{V}$ only if the hands pointed to $12$ and to $6$.

You can draw both connections simply as letters. Star is the letter Y: three arms meet in the middle, at the star point, and each arm is one load. Delta is a triangle: each side is one load, and the vertices are connected to the line conductors.

## Drugače: Uporaba v stroki

- **A generator in a power station.** The windings of a synchronous generator are connected in star. A hydroelectric generator with an apparent power of $50\,\mathrm{MVA}$ and a line voltage of $10.5\,\mathrm{kV}$ supplies a current of $I_{\mathrm{v}} = S/(\sqrt{3}\, U_{\mathrm{m}}) \approx 2750\,\mathrm{A}$ to each line conductor. Because the instantaneous power of a balanced system is constant, the torque on the turbine shaft is steady and the generating unit does not vibrate.
- **A distribution transformer.** A $20/0.4\,\mathrm{kV}$ transformer with a rating of $630\,\mathrm{kVA}$ has its high-voltage winding in delta and its low-voltage winding in star. The star point is earthed and the neutral conductor starts from it, so single-phase consumers get $230\,\mathrm{V}$ and three-phase consumers $400\,\mathrm{V}$. The rated current is about $909\,\mathrm{A}$ on the low-voltage side and only about $18\,\mathrm{A}$ on the $20\,\mathrm{kV}$ side. The designer distributes the single-phase consumers as evenly as possible over the phases, so that the current in the neutral conductor is small.
- **Star–delta starting.** A pump motor with a power of $15\,\mathrm{kW}$ and the rating plate “$\Delta$ $400\,\mathrm{V}$” has a rated current of about $28\,\mathrm{A}$. If switched on directly in delta, it would draw approximately six times as much from the supply, about $170\,\mathrm{A}$. We therefore start it in star: a winding gets $230\,\mathrm{V}$, and the line current and the torque are three times smaller (about $57\,\mathrm{A}$). Once the motor is up to speed, contactors switch it to delta. A motor with the rating plate “$\Delta/\mathrm Y$ $230/400\,\mathrm{V}$”, however, stays in star on a $400\,\mathrm{V}$ supply, because its winding can withstand only $230\,\mathrm{V}$.

## Drugače: Bolj natančno

**The line voltage with complex numbers.** From $\underline{U}_2 = \underline{U}_1 \angle -120^\circ$ it follows that $\underline{U}_{12} = \underline{U}_1 \left(1 - \angle -120^\circ\right)$. Since $1 - \left(-\tfrac{1}{2} - \mathrm j \tfrac{\sqrt{3}}{2}\right) = \tfrac{3}{2} + \mathrm j \tfrac{\sqrt{3}}{2} = \sqrt{3} \angle 30^\circ$, we have $\underline{U}_{12} = \sqrt{3}\, \underline{U}_1 \angle 30^\circ$. We get the magnitude $\sqrt{3}\,U_{\mathrm{f}}$ and also the shift of $30^\circ$ mentioned in the section on mistakes. In delta $\underline{I}_{31} = \underline{I}_{12} \angle 120^\circ$, so the same calculation gives $\underline{I}_1 = \underline{I}_{12} - \underline{I}_{31} = \sqrt{3}\, \underline{I}_{12} \angle -30^\circ$.

**Why the instantaneous power is constant.** In phase $k = 0, 1, 2$ we have $u_k = \sqrt{2}\, U_{\mathrm{f}} \cos(\omega t - k \cdot 120^\circ)$ and $i_k = \sqrt{2}\, I_{\mathrm{f}} \cos(\omega t - k \cdot 120^\circ - \varphi)$. With $2 \cos\alpha \cos\beta = \cos(\alpha - \beta) + \cos(\alpha + \beta)$ you get

$$u_k i_k = U_{\mathrm{f}} I_{\mathrm{f}} \left[\cos\varphi + \cos(2\omega t - k \cdot 240^\circ - \varphi)\right]$$

The oscillating terms of the three phases are shifted by $0^\circ$, $240^\circ$ and $480^\circ \equiv 120^\circ$. These are again three equal phasors with a total of zero. What remains is $p(t) = 3\, U_{\mathrm{f}} I_{\mathrm{f}} \cos\varphi = P$.

## Preveri se

? A generator supplies a balanced three-phase system. Which of the following is true?
- The phase voltages are shifted by $90^\circ$ from one another.
~ A shift of $90^\circ$ is the shift between sine and cosine. The three voltages divide the period into thirds: $360^\circ / 3 = 120^\circ$.
+ The phase voltages are equal in magnitude and shifted by $120^\circ$, and their sum is zero at every instant.
- The line voltage is twice the phase voltage.
~ This is true only for phasors pointing in opposite directions. With a shift of $120^\circ$ the difference is $\sqrt{3}\, U_{\mathrm{f}}$.
- A delta connection needs a neutral conductor.
~ In delta there is no star point, so there is nowhere to connect a neutral conductor.
> Three phasors of equal length, shifted by $120^\circ$, form a closed triangle, so their sum is zero.

? We connect three equal impedances to the same supply first in star, then in delta. How does the active power change?
- In delta it is $\sqrt{3}$ times greater.
~ This takes into account only the greater current or only the greater voltage. Both increase at the load, each by a factor of $\sqrt{3}$.
- It stays the same, because the supply is the same.
~ The supply is the same, but the load gets a different voltage: the line voltage in delta, the phase voltage in star.
+ In delta it is $3$ times greater.
- In star it is $3$ times greater.
~ The two connections are swapped. In star the voltage across the load is smaller, $U_{\mathrm{m}}/\sqrt{3}$.
> In delta the voltage across an impedance is $\sqrt{3}$ times greater, so the current is also $\sqrt{3}$ times greater. The power is $\sqrt{3} \cdot \sqrt{3} = 3$ times greater.

? A balanced load in star: $U_{\mathrm{m}} = 400\,\mathrm{V}$, $I_{\mathrm{v}} = 10\,\mathrm{A}$, $\cos\varphi = 0.8$. The solution in the notebook: “$P = 3 \cdot 400\,\mathrm{V} \cdot 10\,\mathrm{A} \cdot 0.8 = 9600\,\mathrm{W}$.” Where is the mistake?
- In star the phase current is $\sqrt{3}$ times greater than the line current.
~ In star the load current equals the line current. The factor $\sqrt{3}$ with the current applies to delta.
- The power factor does not belong in the three-phase formula.
~ The power factor is needed for every active power, single-phase or three-phase.
+ The factor $3$ applies to phase values; with the line voltage it must be $\sqrt{3}$, so $P \approx 5543\,\mathrm{W}$.
- There is no mistake.
~ Each phase has only $230\,\mathrm{V}$, not $400\,\mathrm{V}$. The calculation therefore gives a power that is $\sqrt{3}$ times too large.
> $P = \sqrt{3} \cdot 400\,\mathrm{V} \cdot 10\,\mathrm{A} \cdot 0.8 \approx 5543\,\mathrm{W}$, the same as $3 \cdot 230.9\,\mathrm{V} \cdot 10\,\mathrm{A} \cdot 0.8$.

? Three resistors of $23\,\Omega$ each are connected in star to a $230/400\,\mathrm{V}$ supply. What is the current in each line conductor?
- approximately $17.4\,\mathrm{A}$
~ This is $400\,\mathrm{V} / 23\,\Omega$. In star a resistor gets not the line voltage but the phase voltage.
+ approximately $10\,\mathrm{A}$
- approximately $5.8\,\mathrm{A}$
~ Here $\sqrt{3}$ was also applied to the current. In star the line current equals the current through a resistor.
> A resistor gets $U_{\mathrm{f}} \approx 230\,\mathrm{V}$, so $I_{\mathrm{f}} = 230\,\mathrm{V} / 23\,\Omega = 10\,\mathrm{A} = I_{\mathrm{v}}$.

? The motor that rotates the observatory dome has “$\Delta/\mathrm Y$ $230/400\,\mathrm{V}$” on its rating plate. The supply is $230/400\,\mathrm{V}$. How do you connect it?
- In delta, because the supply has $400\,\mathrm{V}$.
~ In delta each winding would get $400\,\mathrm{V}$, which is $\sqrt{3}$ times more than the permitted $230\,\mathrm{V}$. The motor would overheat.
+ In star, because then each winding gets $400/\sqrt{3} \approx 230\,\mathrm{V}$.
- It does not matter, the motor works the same in both connections.
~ The power and the line current change by a factor of $3$ when you switch over, so the connection is not arbitrary.
> The plate gives the winding voltage: $230\,\mathrm{V}$ in delta, or $400\,\mathrm{V}$ line voltage in star. On a $400\,\mathrm{V}$ supply this is achieved by star.

:::simboli
U | phasor of the phase voltage | | V | $\underline{U}_1$, $\underline{U}_2$, $\underline{U}_3$ shifted by $120^\circ$
U_{\mathrm{f}} | phase voltage (load voltage) | U_{\mathrm{f}} = \frac{U_{\mathrm{m}}}{\sqrt{3}} | V | in star; in delta $U_{\mathrm{f}} = U_{\mathrm{m}}$
U_{\mathrm{m}} | line voltage | U_{\mathrm{m}} = \sqrt{3}\, U_{\mathrm{f}} | V | between two line conductors
I_{\mathrm{f}} | phase current (current through the load) | I_{\mathrm{f}} = \frac{U_{\mathrm{f}}}{Z} | A
I_{\mathrm{v}} | line current | | A | in delta $\sqrt{3}\, I_{\mathrm{f}}$
P | active power | P = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} \cos\varphi | W
Q | reactive power | Q = S \sin\varphi | var
S | apparent power | S = \sqrt{3}\, U_{\mathrm{m}} I_{\mathrm{v}} | VA
\varphi | angle of the load impedance | | ° | between $U_{\mathrm{f}}$ and $I_{\mathrm{f}}$
R | resistance of the heating element | | \Omega
Z | impedance of one phase of the load | | \Omega | phasor $\underline{Z}$, magnitude $\lvert\underline{Z}\rvert$
u_k | instantaneous voltage of phase $k$ | | V | $k = 0, 1, 2$
i_k | instantaneous current of phase $k$ | | A
\omega | angular frequency | \omega = 2\pi f | rad/s
f | supply frequency | | Hz
t | time | | s
k | phase number | | – | $0$, $1$ or $2$
:::
