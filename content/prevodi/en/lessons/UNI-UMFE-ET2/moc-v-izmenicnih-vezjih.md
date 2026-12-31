---
izvirnik: 449301c12ebe
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A typical exam question reads: “A source with an RMS voltage of $12\,\mathrm{V}$ has an internal impedance $\underline Z_g = (6 + \mathrm{j} 8)\,\Omega$. What load should we connect to it so that it receives the greatest active power, and what is this power?”

For direct current you know the answer: the load resistance must equal the internal resistance. So should the load now be $6\,\Omega$, because that is the real part? Or $10\,\Omega$, because that is the magnitude of the impedance? Both are wrong, and by the end of the explanation you will know why.

There is money behind the same idea too. A factory with motors pays for electricity according to the active energy. But the distribution company also charges it for reactive energy if the power factor is too low, because its cables and transformers have to be sized for it. If you can split power into an active and a reactive part, you can work out how many capacitors are worth installing.

## Razlaga

### Starting point: power with direct current

With direct current, the voltage and the current are constant. The power is $P = UI$, all of it goes into heat or work, and for a given source it is greatest when $R_\mathrm{L} = R_g$. In an AC circuit $p = ui$ still holds, but at each instant separately. Four differences follow from this.

### The first difference: the power oscillates

Let $u = \sqrt 2\,U\cos\omega t$ and $i = \sqrt 2\,I\cos(\omega t - \varphi)$, where $U$ and $I$ are RMS values and $\varphi$ is the phase angle of the load impedance. The **instantaneous power** is $p(t) = u(t)\,i(t)$.

**Derivation.** With the identity $2\cos\alpha\cos\beta = \cos(\alpha - \beta) + \cos(\alpha + \beta)$ we get

$$p = UI\cos\varphi + UI\cos(2\omega t - \varphi)$$

We expand the second term with $\cos(2\omega t - \varphi) = \cos 2\omega t\cos\varphi + \sin 2\omega t\sin\varphi$:

$$p = UI\cos\varphi\,(1 + \cos 2\omega t) + UI\sin\varphi\,\sin 2\omega t$$

The first part is never negative: this is the energy that flows only towards the load. The second part has an average of zero: energy goes back and forth at twice the frequency between the source and the field of the coil or capacitor.

### The second difference: three powers instead of one

**Definition.** Under sinusoidal conditions we have:

- **active power** $P = UI\cos\varphi$, the average of $p(t)$ over a period, unit watt ($\mathrm{W}$);
- **reactive power** $Q = UI\sin\varphi$, the amplitude of the oscillating part, unit var ($\mathrm{var}$); an inductive load has $Q > 0$, a capacitive one $Q < 0$;
- **apparent power** $S = UI$, unit volt-ampere ($\mathrm{VA}$);
- **power factor** $\lambda = P/S = \cos\varphi$.

$S^2 = P^2 + Q^2$ holds. The powers form a right-angled **power triangle**:

:::risba skica
opis: A right-angled power triangle. The horizontal side is the active power P, the vertical side on the right is the reactive power Q, and the hypotenuse is the apparent power S. The angle between P and S at the left vertex is the phase angle φ.
območje: -1; -1 .. 6; 3,8
lik: 0; 0 -> 4; 0 -> 4; 3 | modra
pravikot: 4; 0 | 0; 0 | 4; 3
napis: 2; -0,15 | P | pod
napis: 4,2; 1,5 | Q | desno
napis: 1,9; 1,6 | S | nad levo
napis: 1; 0,32 | φ | sredina
:::

:::premisli
We connect the same voltage to a resistor, a coil and a capacitor. For which element is the instantaneous power sometimes negative, and what does that mean physically?
---
For the coil and the capacitor (and for every load with $\varphi \neq 0$). Negative power means that during that part of the period the element returns energy stored in its magnetic or electric field to the source. For a resistor $p \ge 0$ always holds, because the energy is only converted into heat.
:::

### The third difference: complex power

With the phasors $\underline U$ and $\underline I$ we can write all three powers at once.

**Definition.** **Complex power** is

$$\underline S = \underline U\,\underline I^{*} = P + \mathrm{j} Q$$

where $\underline I^{*}$ is the complex conjugate of the current. The conjugation makes sure that the angle of $\underline S$ is exactly the difference between the angles of the voltage and the current, that is, $\varphi$. For a load with impedance $\underline Z = R + \mathrm{j} X$ and current $\underline I$ we have $\underline S = I^2\underline Z$, so $P = I^2 R$ and $Q = I^2 X$.

**Theorem (conservation of complex power, Boucherot).** In a circuit with sinusoidal sources of the same frequency, the sum of the complex powers delivered by the sources equals the sum of the complex powers received by all the elements. Active and reactive power are therefore conserved separately.

**Proof (sketch).** By Tellegen's theorem, the sum of $\underline U_k\,\underline I_k^{*}$ over all branches is zero if the voltages satisfy Kirchhoff's voltage law and the currents (and hence also the conjugate currents) satisfy the current law. When we divide the branches into sources and loads, we get the statement.

Careful: in general, apparent powers $S$ do *not* add up. We add up $P$ and $Q$, and only then calculate $S$ from the sums.

### The fourth difference: compensation and matching

**Compensation.** For the same active power, a worse power factor means a larger current, $I = P/(U\cos\varphi)$. The losses in the lines are proportional to $I^2$, that is, to $1/\cos^2\varphi$. A parallel capacitor has the reactive power $Q_C = -\omega C U^2$. The voltage of the load does not change, so $P$ does not change either; the total reactive power, however, decreases. To raise the power factor from $\cos\varphi_1$ to $\cos\varphi_2$ we need a capacitor with the reactive power

$$\lvert Q_C \rvert = P\,(\tan\varphi_1 - \tan\varphi_2)$$

**Theorem (maximum active power transfer).** A source with voltage $\underline U_g$ and internal impedance $\underline Z_g = R_g + \mathrm{j} X_g$ delivers the greatest active power to a load $\underline Z_\mathrm{L} = R_\mathrm{L} + \mathrm{j} X_\mathrm{L}$ when $\underline Z_\mathrm{L} = \underline Z_g^{*}$ (**conjugate matching**). This power is

$$P_\mathrm{max} = \frac{U_g^2}{4R_g}$$

**Proof.** The current is $I = U_g / \sqrt{(R_g + R_\mathrm{L})^2 + (X_g + X_\mathrm{L})^2}$ and the power $P = I^2 R_\mathrm{L}$. For every $R_\mathrm{L}$ the denominator is smallest when $X_\mathrm{L} = -X_g$; the reactances cancel out. What remains is the DC problem $P = U_g^2 R_\mathrm{L} / (R_g + R_\mathrm{L})^2$, which has its maximum at $R_\mathrm{L} = R_g$. We substitute and get $P_\mathrm{max} = U_g^2 / (4R_g)$.

:::premisli
Why does only half of the power produced by the source go to the load when they are matched? Would a power station want to be matched to the grid?
---
At $R_\mathrm{L} = R_g$ the same current flows through equal resistances, so the internal resistance uses up the same power as the load: the efficiency is $50\,\%$. For a power station this would be very expensive; there we want a high efficiency, so $R_g$ is much smaller than the load. Matching is used where the signal is weak: antennas, amplifiers, sensors.
:::

**Answer to the opening question.** The load must be $\underline Z_\mathrm{L} = (6 - \mathrm{j} 8)\,\Omega$: a resistor of $6\,\Omega$ in series with a capacitor with a reactance of $8\,\Omega$. The power is $P_\mathrm{max} = 12^2 / (4 \cdot 6) = 6\,\mathrm{W}$. A load of $6\,\Omega$ without the capacitor gets less, because the reactance of the source stays in the circuit and reduces the current.

## Rešeni primeri

### Example 1 (easier)

A load with impedance $\underline Z = (30 + \mathrm{j} 40)\,\Omega$ is connected to $230\,\mathrm{V}$. Calculate the current, the complex power, the power factor, and the active, reactive and apparent power.

**Podatki:** $U = 230\,\mathrm{V}$, $R = 30\,\Omega$, $X = 40\,\Omega$
**Iščemo:** $I$, $\underline S$, $\cos\varphi$, $P$, $Q$, $S$

:::formula
$\lvert\underline Z\rvert = \sqrt{R^2 + X^2}$, $I = \dfrac{U}{\lvert\underline Z\rvert}$, $\underline S = I^2\underline Z$, $\cos\varphi = \dfrac{R}{\lvert\underline Z\rvert}$
:::

**Rešitev:**

1. Magnitude of the impedance: $\sqrt{30^2 + 40^2} = 50$, so $\lvert\underline Z\rvert = 50\,\Omega$.
2. Current: $I = 230 / 50 = 4.6\,\mathrm{A}$; it lags the voltage by $\arctan(40/30) \approx 53.1^\circ$.
3. Complex power: $I^2 = 21.16\,\mathrm{A^2}$, so $P = 21.16 \cdot 30 = 634.8\,\mathrm{W}$ and $Q = 21.16 \cdot 40 = 846.4\,\mathrm{var}$.
4. Apparent power: $S = 230 \cdot 4.6 = 1058\,\mathrm{VA}$. Check: $\sqrt{634.8^2 + 846.4^2} = 1058$.
5. Power factor: $\cos\varphi = 30 / 50 = 0.6$.
6. Answer: the current is $4.6\,\mathrm{A}$; $\underline S = (634.8 + \mathrm{j} 846.4)\,\mathrm{VA}$, $P = 635\,\mathrm{W}$, $Q = 846\,\mathrm{var}$, $S = 1058\,\mathrm{VA}$, $\cos\varphi = 0.6$ (inductive).

### Example 2: three loads in a workshop

The following are connected in parallel to $230\,\mathrm{V}$: a heater of $2000\,\mathrm{W}$ ($\cos\varphi = 1$), a motor of $1500\,\mathrm{W}$ with $\cos\varphi = 0.75$ (inductive) and lighting of $500\,\mathrm{W}$ with $\cos\varphi = 0.9$ (capacitive). What are the total apparent power, the power factor and the current in the supply line?

**Podatki:** $U = 230\,\mathrm{V}$; $P_1 = 2000\,\mathrm{W}$, $\cos\varphi_1 = 1$; $P_2 = 1500\,\mathrm{W}$, $\cos\varphi_2 = 0.75$ ind.; $P_3 = 500\,\mathrm{W}$, $\cos\varphi_3 = 0.9$ cap.
**Iščemo:** $S$, $\cos\varphi$, $I$

:::formula
$Q_k = P_k\tan\varphi_k$, $P = \sum P_k$, $Q = \sum Q_k$, $S = \sqrt{P^2 + Q^2}$, $I = \dfrac{S}{U}$
:::

**Rešitev:**

1. Reactive power of the motor: $\tan(\arccos 0.75) \approx 0.8819$, $Q_2 = 1500 \cdot 0.8819 \approx 1322.9\,\mathrm{var}$.
2. The lighting is capacitive, so its reactive power is negative: $\tan(\arccos 0.9) \approx 0.4843$, $Q_3 \approx -242.2\,\mathrm{var}$.
3. By Boucherot's theorem we add up separately: $P = 2000 + 1500 + 500 = 4000\,\mathrm{W}$ and $Q = 1322.9 - 242.2 = 1080.7\,\mathrm{var}$.
4. Apparent power: $S = \sqrt{4000^2 + 1080.7^2} \approx 4143\,\mathrm{VA}$; power factor $4000 / 4143 \approx 0.965$.
5. Current in the supply line: $I = 4143 / 230 \approx 18.01\,\mathrm{A}$.
6. Error check: the currents of the individual loads are $8.70\,\mathrm{A}$; $8.70\,\mathrm{A}$ and $2.42\,\mathrm{A}$, and their sum $19.81\,\mathrm{A}$ is greater than $18.01\,\mathrm{A}$. The currents are not in phase, so their magnitudes do not add up.
7. Answer: $S \approx 4.14\,\mathrm{kVA}$, $\cos\varphi \approx 0.965$ (inductive), and the supply line carries $18.0\,\mathrm{A}$.

### Example 3 (harder): is compensation worth it?

A plant has a single-phase connection of $230\,\mathrm{V}$, $50\,\mathrm{Hz}$, and draws $6\,\mathrm{kW}$ at $\cos\varphi = 0.65$ (inductive). The resistance of the supply line (both conductors) is $0.15\,\Omega$. (a) What capacitor raises the power factor to $0.95$? (b) By how much do the losses in the supply line decrease? (c) How much do we save in a year with $2000$ operating hours at a price of €$0.15$ per $\mathrm{kWh}$?

**Podatki:** $U = 230\,\mathrm{V}$, $f = 50\,\mathrm{Hz}$, $P = 6000\,\mathrm{W}$, $\cos\varphi_1 = 0.65$, $\cos\varphi_2 = 0.95$, $R_\mathrm{v} = 0.15\,\Omega$, $t = 2000\,\mathrm{h}$, price €$0.15$ per $\mathrm{kWh}$
**Iščemo:** $C$, reduction in losses $\Delta P_\mathrm{v}$, annual saving

:::formula
$\lvert Q_C \rvert = P(\tan\varphi_1 - \tan\varphi_2)$, $C = \dfrac{\lvert Q_C \rvert}{\omega U^2}$, $I = \dfrac{P}{U\cos\varphi}$, $P_\mathrm{v} = I^2 R_\mathrm{v}$
:::

**Rešitev:**

1. Tangents: $\tan\varphi_1 \approx 1.1691$, $\tan\varphi_2 \approx 0.3287$. The reactive power before compensation is $6000 \cdot 1.1691 \approx 7015\,\mathrm{var}$, and after it $6000 \cdot 0.3287 \approx 1972\,\mathrm{var}$.
2. The capacitor must take over the difference: $\lvert Q_C \rvert = 6000 \cdot 0.8404 \approx 5043\,\mathrm{var}$.
3. Capacitance: $\omega U^2 = 314.16 \cdot 52900 \approx 1.662 \cdot 10^7$, so $C = 5043 / (1.662 \cdot 10^7)\,\mathrm{F} \approx 303\,\mu\mathrm{F}$.
4. Current before compensation: $I_1 = 6000 / (230 \cdot 0.65) \approx 40.13\,\mathrm{A}$; after it: $I_2 = 6000 / (230 \cdot 0.95) \approx 27.46\,\mathrm{A}$.
5. Losses in the supply line: $P_{\mathrm{v1}} = 40.13^2 \cdot 0.15 \approx 241.6\,\mathrm{W}$, $P_{\mathrm{v2}} = 27.46^2 \cdot 0.15 \approx 113.1\,\mathrm{W}$; difference $\Delta P_\mathrm{v} \approx 128.5\,\mathrm{W}$.
6. Per year: $128.5\,\mathrm{W} \cdot 2000\,\mathrm{h} \approx 257\,\mathrm{kWh}$, which is $257 \cdot 0.15 \approx 38.6$ euros, not counting the saving on the reactive energy charge.
7. Why not to $\cos\varphi = 1$: the last part of the reactive power requires a relatively large amount of capacitance for a small reduction in current, and with a varying load there is a risk of overcompensation (the plant becomes capacitive and the voltage too high).
8. Answer: we need approximately $303\,\mu\mathrm{F}$; the losses in the supply line fall by about $129\,\mathrm{W}$, which saves about $257\,\mathrm{kWh}$ or $39$ euros a year, and in addition the plant does not pay for excess reactive energy.

### Example 4: your turn

Let us stay with the opening question: $U_g = 12\,\mathrm{V}$, $\underline Z_g = (6 + \mathrm{j} 8)\,\Omega$. We have only pure resistors available, no capacitor. Show that the best resistor is $R_\mathrm{L} = \lvert\underline Z_g\rvert$, and calculate the power it receives.

**Podatki:** $U_g = 12\,\mathrm{V}$, $R_g = 6\,\Omega$, $X_g = 8\,\Omega$, $X_\mathrm{L} = 0$
**Iščemo:** the optimal $R_\mathrm{L}$ and the power $P$

:::formula
$P = \dfrac{U_g^2 R_\mathrm{L}}{(R_g + R_\mathrm{L})^2 + X_g^2}$, $\dfrac{\mathrm{d} P}{\mathrm{d} R_\mathrm{L}} = 0$
:::

**Rešitev:**

1. Differentiating the numerator and the denominator gives the condition $(R_g + R_\mathrm{L})^2 + X_g^2 - 2R_\mathrm{L}(R_g + R_\mathrm{L}) = 0$, so $R_\mathrm{L}^2 = R_g^2 + X_g^2$ and $R_\mathrm{L} = \lvert\underline Z_g\rvert = 10\,\Omega$.
2. The total impedance of the circuit is $(16 + \mathrm{j} 8)\,\Omega$, its magnitude $\sqrt{16^2 + 8^2} \approx 17.89\,\Omega$.
3. Now calculate the current and the power, and compare the power with $6\,\mathrm{W}$ for conjugate matching.

:::premisli
What are the current and the power?
---
$I = 12 / 17.89 \approx 0.671\,\mathrm{A}$, $P = 0.671^2 \cdot 10 \approx 4.5\,\mathrm{W}$. This is $75\,\%$ of the maximum power $6\,\mathrm{W}$: without compensation of the source reactance, the load does not get all of the power.
:::

## Pogoste napake

- **Adding up apparent powers or currents.** In Example 2 the sum of the currents would give $19.81\,\mathrm{A}$ instead of $18.01\,\mathrm{A}$. We add up $P$ and $Q$ (or complex powers), never $S$ or the magnitudes of the currents of loads with different angles.
- **Complex power without the conjugate.** $\underline U\,\underline I$ has the angle of the sum of the angles, not of the difference, so it gives the wrong sign and magnitude of $Q$. The correct form is $\underline S = \underline U\,\underline I^{*}$.
- **“Reactive power is a loss.”** Reactive energy is not converted into heat; it oscillates between the source and the field. It does harm indirectly: it increases the current and with it the $I^2R$ losses in the lines.
- **Matching with $R_\mathrm{L} = R_g$ for an AC source too.** Without cancelling the reactance, the current is too small. If the load can be chosen freely, $\underline Z_\mathrm{L} = \underline Z_g^{*}$ holds; with a resistor only, $R_\mathrm{L} = \lvert\underline Z_g\rvert$.
- **A capacitor in series with the load.** A series capacitor changes the voltage across the load and hence the way it operates. We compensate with a parallel capacitor, which does not change the load voltage.

## Povzetek

- The instantaneous power oscillates at $2\omega$: $p = UI\cos\varphi(1 + \cos 2\omega t) + UI\sin\varphi\sin 2\omega t$.
- $P = UI\cos\varphi$ (W), $Q = UI\sin\varphi$ (var), $S = UI$ (VA), $S^2 = P^2 + Q^2$, $\lambda = \cos\varphi$.
- Complex power $\underline S = \underline U\,\underline I^{*} = P + \mathrm{j}Q = I^2\underline Z$.
- Boucherot: $P$ and $Q$ are conserved and add up separately; $S$ does not add up.
- Compensation with a parallel capacitor: $\lvert Q_C\rvert = P(\tan\varphi_1 - \tan\varphi_2)$, $C = \lvert Q_C\rvert / (\omega U^2)$; the current and the losses fall.
- Maximum power transfer: $\underline Z_\mathrm{L} = \underline Z_g^{*}$, $P_\mathrm{max} = U_g^2/(4R_g)$; resistor only: $R_\mathrm{L} = \lvert\underline Z_g\rvert$.

## Za izpit

You need to be able to state:

- the derivation of instantaneous power and its decomposition into an active and a reactive part;
- the definitions of $P$, $Q$, $S$, power factor and complex power, and the sign of $Q$ for a coil and a capacitor;
- Boucherot's theorem and why apparent powers do not add up;
- the derivation of the capacitance for compensation and why we compensate in parallel;
- the maximum power transfer theorem with proof.

### Task 1

The loads $\underline Z_1 = (10 + \mathrm{j} 15)\,\Omega$ and $\underline Z_2 = 20\,\Omega$ are connected in parallel. They are supplied by a source through a line with impedance $\underline Z_\mathrm{v} = (0.5 + \mathrm{j} 0.4)\,\Omega$. The loads must receive $230\,\mathrm{V}$, $50\,\mathrm{Hz}$. (a) Calculate the current in the line, the complex powers of the loads and the line, and the source voltage. (b) Check Boucherot's theorem. (c) What capacitor at the loads raises their power factor to $1$? What are then the loss in the line and the source voltage needed?

**Rešitev:**

1. We take the voltage of the loads as the reference, $\underline U = 230\,\mathrm{V}$. Current through $\underline Z_1$: $\underline I_1 = 230 / (10 + \mathrm{j} 15) \approx (7.077 - \mathrm{j} 10.615)\,\mathrm A$, magnitude $12.76\,\mathrm{A}$. Current through $\underline Z_2$: $\underline I_2 = 11.5\,\mathrm{A}$.
2. Current in the line: $\underline I = \underline I_1 + \underline I_2 \approx (18.577 - \mathrm{j} 10.615)\,\mathrm{A}$, magnitude $21.40\,\mathrm{A}$.
3. Powers of the loads: $\underline S_1 = I_1^2\underline Z_1 \approx (1627.7 + \mathrm{j} 2441.5)\,\mathrm{VA}$, $\underline S_2 = 2645\,\mathrm{W}$. Power of the line: $\underline S_\mathrm{v} = I^2\underline Z_\mathrm{v} \approx (228.9 + \mathrm{j} 183.1)\,\mathrm{VA}$.
4. Source voltage: $\underline U_g = \underline U + \underline I\,\underline Z_\mathrm{v} \approx (243.53 + \mathrm{j} 2.12)\,\mathrm{V}$, magnitude $243.5\,\mathrm{V}$.
5. Source power: $\underline S_g = \underline U_g\,\underline I^{*} \approx (4501.6 + \mathrm{j} 2624.7)\,\mathrm{VA}$. Sum of the powers received: $P = 1627.7 + 2645 + 228.9 = 4501.6\,\mathrm{W}$ and $Q = 2441.5 + 183.1 = 2624.6\,\mathrm{var}$. The theorem holds (the difference is only rounding).
6. Compensation: the capacitor must take over $Q_1 \approx 2441.5\,\mathrm{var}$, so $C = 2441.5 / (314.16 \cdot 230^2)\,\mathrm{F} \approx 146.9\,\mu\mathrm{F}$.
7. After compensation the current in the line is real: $I = (1627.7 + 2645) / 230 \approx 18.58\,\mathrm{A}$. Loss: $18.58^2 \cdot 0.5 \approx 172.6\,\mathrm{W}$ instead of $228.9\,\mathrm{W}$.
8. Source voltage: $\underline U_g = 230 + 18.58 \cdot (0.5 + \mathrm{j} 0.4) \approx (239.29 + \mathrm{j} 7.43)\,\mathrm{V}$, magnitude $239.4\,\mathrm{V}$.
9. Answer: (a) $I \approx 21.4\,\mathrm{A}$, $U_g \approx 243.5\,\mathrm{V}$; (b) the source delivers $(4501.6 + \mathrm{j} 2624.7)\,\mathrm{VA}$, which is the sum of the powers received; (c) $C \approx 147\,\mu\mathrm{F}$, the loss in the line is $173\,\mathrm{W}$, and the source needs only $239.4\,\mathrm{V}$.

### Task 2

State precisely and prove the theorem on the maximum transfer of active power from a source with internal impedance $\underline Z_g = R_g + \mathrm{j}X_g$. Explain why the efficiency at matching cannot exceed $50\,\%$.

**Rešitev:**

1. Theorem: for given $\underline U_g$ and $\underline Z_g$ ($R_g > 0$), the active power in the load is greatest exactly when $\underline Z_\mathrm{L} = \underline Z_g^{*}$, and it is then $P_\mathrm{max} = U_g^2/(4R_g)$.
2. Power in the load: $P = I^2R_\mathrm{L} = \dfrac{U_g^2 R_\mathrm{L}}{(R_g + R_\mathrm{L})^2 + (X_g + X_\mathrm{L})^2}$.
3. For every $R_\mathrm{L} > 0$ the term $(X_g + X_\mathrm{L})^2 \ge 0$ only increases the denominator, so $X_\mathrm{L} = -X_g$ is necessary for the maximum.
4. What remains is $P(R_\mathrm{L}) = U_g^2 R_\mathrm{L}/(R_g + R_\mathrm{L})^2$. The derivative $P' = U_g^2 (R_g - R_\mathrm{L})/(R_g + R_\mathrm{L})^3$ is positive for $R_\mathrm{L} < R_g$ and negative for $R_\mathrm{L} > R_g$, so the maximum is at $R_\mathrm{L} = R_g$.
5. We substitute: $P_\mathrm{max} = U_g^2 R_g / (2R_g)^2 = U_g^2/(4R_g)$.
6. Efficiency: the same current flows through $R_g$ and $R_\mathrm{L} = R_g$, so the power in the internal resistance equals the power in the load. Half of the active power produced goes to the load, $\eta = 50\,\%$. A higher efficiency requires $R_\mathrm{L} > R_g$, but then the power is no longer the greatest.

## Drugače: Na sliki

Draw the phasors $\underline U$ (horizontal) and $\underline I$, rotated downwards by $\varphi$ (inductive load). Resolve the current into two components: $I\cos\varphi$ in the direction of the voltage and $I\sin\varphi$ perpendicular to it.

- The **active current** $I\cos\varphi$ is in phase with the voltage. Multiplied by $U$ it gives $P$.
- The **reactive current** $I\sin\varphi$ lags by $90^\circ$. Multiplied by $U$ it gives $Q$.
- If you multiply all three lengths by $U$, you get the power triangle from the sketch above.

Compensation is simple in this picture: the capacitor adds a current that is $90^\circ$ *ahead of* the voltage. It shortens the vertical component, while the horizontal (active) one stays the same. The phasor of the current in the supply line becomes shorter.

Think of the instantaneous power as a sine wave with twice the frequency, raised by $P$. For a resistor it touches zero, for a coil it is symmetrical about zero, and for a mixed load it drops below zero for a short part of the period.

## Drugače: Uporaba v stroki

- **Billing of reactive energy.** For larger consumers the meter also measures reactive energy. When the power factor is below the agreed limit (often $0.95$), the excess is charged. This is why plants with motors have capacitor banks with a step controller that switches capacitors on according to the current load.
- **Sizing.** The rating plate of a transformer gives the apparent power in $\mathrm{kVA}$, not in $\mathrm{kW}$, because it is heated by the current and the voltage, regardless of the power factor. With a poor power factor the same transformer transfers less active power.
- **Matching in radio-frequency engineering.** The antenna, cable and amplifier are matched (for example $50\,\Omega$), so that the receiver gets the most power from a weak signal and there are no reflections.
- **Electronic power supplies.** Rectifiers with a capacitor draw current in short pulses. Power supplies therefore contain a power factor correction (PFC) circuit that shapes the current into a sine wave.

## Drugače: Bolj natančno

Everything above applies to sinusoidal voltages and currents. When the current is distorted (rectifiers, frequency converters, LED lamps), we expand it into a Fourier series with higher harmonics. The mains voltage is almost sinusoidal, so only the fundamental of the current contributes to the active power:

$$P = U I_\mathrm{o} \cos\varphi_\mathrm{o}$$

where $I_\mathrm{o}$ is the RMS value of the fundamental of the current and $\varphi_\mathrm{o}$ is its phase angle. The apparent power, however, is $S = UI$ with the RMS value of the *total* current. Since $I > I_\mathrm{o}$, we have $S^2 > P^2 + Q_\mathrm{o}^2$; the difference is called the distortion power $D$, $S^2 = P^2 + Q_\mathrm{o}^2 + D^2$. The power factor $\lambda = P/S$ is then smaller than $\cos\varphi_\mathrm{o}$. A capacitor does not remove distortion; filters or active correction are needed.

## Preveri se

? Which set of three values ($P$, $Q$, $S$) can describe the same load?
- $3\,\mathrm{kW}$, $4\,\mathrm{kvar}$, $7\,\mathrm{kVA}$
~ The powers do not add up like numbers: $S = \sqrt{P^2 + Q^2}$, not $P + Q$.
+ $3\,\mathrm{kW}$, $4\,\mathrm{kvar}$, $5\,\mathrm{kVA}$
- $5\,\mathrm{kW}$, $4\,\mathrm{kvar}$, $3\,\mathrm{kVA}$
~ The apparent power is the hypotenuse of the power triangle and cannot be smaller than the active power.
- $3\,\mathrm{kW}$, $-4\,\mathrm{kvar}$, $1\,\mathrm{kVA}$
~ This is $\lvert P + Q \rvert = \lvert 3 - 4 \rvert$. A negative $Q$ is possible (capacitive load), but even then $S$ is $\sqrt{3^2 + 4^2} = 5\,\mathrm{kVA}$.
> $\sqrt{3^2 + 4^2} = 5$; the three values form a right-angled power triangle with $\cos\varphi = 0.6$.

? A motor on $230\,\mathrm{V}$ draws $10\,\mathrm{A}$ at $\cos\varphi = 0.8$. Approximately what is its active power?
- $2.3\,\mathrm{kW}$
~ This is the apparent power $UI$; the power factor has been left out.
+ $1.8\,\mathrm{kW}$
- $1.4\,\mathrm{kW}$
~ Here $\sin\varphi = 0.6$ was used; this gives you the reactive power in $\mathrm{kvar}$.
- $2.9\,\mathrm{kW}$
~ Divided by the power factor instead of multiplied: $2300 / 0.8 \approx 2875\,\mathrm{W}$. The active power cannot be greater than the apparent power.
> $P = 230 \cdot 10 \cdot 0.8 = 1840\,\mathrm{W} \approx 1.8\,\mathrm{kW}$.

? Why do we connect a compensation capacitor in parallel with the load, not in series?
+ A parallel capacitor does not change the load voltage, so the load works as before, while the current in the supply line decreases.
- A series capacitor would increase the active power of the load.
~ The active power is used by the load; a capacitor does not produce it. A series one would change the load voltage and hence the way the load operates.
- A parallel capacitor uses more active power and is therefore better at “drawing” the reactive power.
~ An ideal capacitor does not use active power; it only exchanges reactive energy.
- Because a capacitor connected in series does not let alternating current through.
~ A capacitor does let alternating current through; it blocks only direct current.
> A parallel element has the same voltage as the load, so the current and power of the load stay the same, while the reactive current of the capacitor is subtracted from the reactive current of the load.

? A load receives $P = 800\,\mathrm{W}$ and $Q = 600\,\mathrm{var}$ at $230\,\mathrm{V}$. What current flows?
- $6.09\,\mathrm{A}$
~ This is $(800 + 600)/230$: the two powers have been added like numbers.
- $3.48\,\mathrm{A}$
~ This is $P/U$; the reactive part of the current has been forgotten.
+ $4.35\,\mathrm{A}$
- $2.61\,\mathrm{A}$
~ This is $Q/U$, only the reactive part of the current.
> $S = \sqrt{800^2 + 600^2} = 1000\,\mathrm{VA}$, $I = 1000/230 \approx 4.35\,\mathrm{A}$.

? Suppose the same plant as in Example 3 stood in a country with a mains supply of $230\,\mathrm{V}$, $60\,\mathrm{Hz}$. What capacitor would it need for the same compensation?
- The same, $303\,\mu\mathrm{F}$, because $P$ and both power factors are the same.
~ The reactive power of a capacitor is $\omega C U^2$ and depends on the frequency.
+ A smaller one, about $253\,\mu\mathrm{F}$.
- A larger one, about $364\,\mu\mathrm{F}$.
~ At a higher frequency the same capacitor has a smaller reactance and a greater reactive power, so a smaller one is enough.
- A capacitor does not compensate at $60\,\mathrm{Hz}$.
~ Compensation works at any frequency; only the capacitance needed changes.
> $C \propto 1/\omega$: $303 \cdot 50/60 \approx 253\,\mu\mathrm{F}$.

:::simboli
p | instantaneous power | p = u i | W
u | instantaneous voltage | | V
i | instantaneous current | | A
U | RMS voltage | | V
I | RMS current | | A
\varphi | phase angle of the load impedance | | rad | angle between $\underline U$ and $\underline I$
\omega | angular frequency | \omega = 2\pi f | s^{-1}
t | time | | s
P | active power | P = U I \cos\varphi | W
Q | reactive power | Q = U I \sin\varphi | var | $Q > 0$ inductive
S | apparent power | S = U I | VA | complex $\underline S = P + \mathrm{j} Q$
\lambda | power factor | \lambda = \frac{P}{S} | –
R | resistance of the load | | \Omega
X | reactance of the load | | \Omega
Z | impedance of the load | | \Omega | complex number $\underline Z = R + \mathrm{j} X$
Q_C | reactive power of the capacitor | Q_C = -\omega C U^2 | var
C | capacitance | | F
U_g | source voltage | | V
Z_g | internal impedance of the source | | \Omega | $R_g + \mathrm{j} X_g$
R_g | internal resistance of the source | | \Omega
X_g | internal reactance of the source | | \Omega
Z_\mathrm{L} | load impedance in matching | | \Omega
R_\mathrm{L} | load resistance | | \Omega
X_\mathrm{L} | load reactance | | \Omega
P_\mathrm{max} | maximum active power | P_\mathrm{max} = \frac{U_g^2}{4 R_g} | W
P_\mathrm{v} | losses in the line | P_\mathrm{v} = I^2 R_\mathrm{v} | W
R_\mathrm{v} | resistance of the line | | \Omega
Z_\mathrm{v} | impedance of the line | | \Omega
I_\mathrm{o} | RMS current of the fundamental | | A
\varphi_\mathrm{o} | phase angle of the fundamental | | rad
Q_\mathrm{o} | reactive power of the fundamental | | var
\varphi_1, \varphi_2 | phase angles before and after compensation | | rad | in Example 2, the angles of the loads
I_1, I_2 | current before and after compensation | | A | in Task 1, the currents of the loads
D | distortion power | | VA
f | frequency | | Hz
\mathrm{j} | imaginary unit | | – | $\mathrm{j}^2 = -1$
:::
