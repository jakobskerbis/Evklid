---
izvirnik: 2af1b4cc1c11
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On a building site a concrete mixer is plugged into a $230\,\mathrm{V}$ socket. A clamp meter on one core of the supply cable shows $3.83\,\mathrm{A}$. A classmate quickly works it out: “The power is $U I$, so $230\,\mathrm{V} \cdot 3.83\,\mathrm{A} \approx 881\,\mathrm{W}$. That is how much energy goes into the drum every second.”

The electricity meter on the site distribution box disagrees. In one hour it counts only about $0.53\,\mathrm{kWh}$, not $0.88\,\mathrm{kWh}$. Who is right, and where does the difference go? The answer lies in alternating current: the voltage and the current in the motor are not “in step”. By the end of the lesson you will correct your classmate's claim with three tools: phasors, impedance, and active and reactive power. An electrician uses the same tools when choosing the cross-section of a cable for a workshop or the capacitors for power factor correction.

## Razlaga

We build one piece at a time. Most pieces end with a quick check.

**1. Sinusoidal voltage.** Mains voltage is not constant like that of a battery. It varies as a sine: $u(t) = U_\mathrm{m} \sin(\omega t)$. Here $U_\mathrm{m}$ is the peak (maximum) value, $f = 50\,\mathrm{Hz}$ the frequency and $\omega = 2\pi f \approx 314\,\mathrm{s^{-1}}$ the angular frequency. The direction of the current changes a hundred times per second.

*Preveri:* how many times per second does the voltage reach the peak $+U_\mathrm{m}$? (Fifty times, once per period $T = 1/f = 20\,\mathrm{ms}$.)

**2. Root-mean-square value.** The label “$230\,\mathrm{V}$” is not the peak of the sine. It is the **r.m.s. (effective) value** $U$: the direct voltage that would release the same heat in the same heater. More precisely: let $u(t)$ be periodic with period $T$; its r.m.s. value is the square root of the mean of the square,

$$U = \sqrt{\frac{1}{T}\int_0^T u^2(t)\,\mathrm{d}t}.$$

*Derivation for a sine.* For $u = U_\mathrm{m}\sin\omega t$ we have $u^2 = U_\mathrm{m}^2 \sin^2\omega t = \tfrac12 U_\mathrm{m}^2\,(1 - \cos 2\omega t)$. The integral of the cosine over a whole period is zero, so the mean of $u^2$ equals $\tfrac12 U_\mathrm{m}^2$ and $U = U_\mathrm{m}/\sqrt{2}$. Likewise for the current $I = I_\mathrm{m}/\sqrt{2}$. The factor $\sqrt{2}$ holds only for a sinusoidal waveform. Ammeters and voltmeters show r.m.s. values; all the formulas below use them.

*Preveri:* what is the peak of the mains voltage? ($U_\mathrm{m} = 230\,\mathrm{V} \cdot \sqrt{2} \approx 325\,\mathrm{V}$.)

**3. Phasors.** Instead of drawing two sines above a time axis, we draw two arrows. A **phasor** is an arrow whose length is the r.m.s. value and whose angle to the horizontal is the phase (how far the sine is shifted in time). Imagine that all the arrows rotate together with angular velocity $\omega$. Because they rotate together, we can “freeze” them and look only at the angle between them. The angle between the voltage phasor and the current phasor is the **phase angle** $\varphi$.

**4. Three elements.** A resistor, a coil and a capacitor respond differently to an alternating voltage. A **coil** (a winding of wire, e.g. in a motor or transformer) has inductance $L$ in henries ($\mathrm{H}$); it opposes changes in current. A **capacitor** has capacitance $C$ in farads ($\mathrm{F}$); it charges and discharges alternately. Instead of resistance they have **reactance** $X$, also in ohms:

| element | “resistance” at $\omega$ | current relative to voltage | higher $f$ |
|---|---|---|---|
| resistor | $R$ | in phase, $\varphi = 0$ | nothing changes |
| coil | $X_L = \omega L$ | lags by $90^\circ$ | $X_L$ rises |
| capacitor | $X_C = \dfrac{1}{\omega C}$ | leads by $90^\circ$ | $X_C$ falls |

*Derivation.* For an ideal coil $u_L = L\,\dfrac{\mathrm{d}i}{\mathrm{d}t}$. Let $i = I_\mathrm{m}\sin\omega t$; then $u_L = \omega L I_\mathrm{m}\cos\omega t = \omega L I_\mathrm{m}\sin(\omega t + 90^\circ)$. The amplitude of the voltage is $\omega L$ times the amplitude of the current, so $X_L = \omega L$, and the voltage leads the current by $90^\circ$ (the current lags). For a capacitor $i_C = C\,\dfrac{\mathrm{d}u}{\mathrm{d}t}$; from $u = U_\mathrm{m}\sin\omega t$ we get $i = \omega C U_\mathrm{m}\sin(\omega t + 90^\circ)$, so $X_C = \dfrac{1}{\omega C}$ and the current leads the voltage by $90^\circ$.

:::premisli
We connect a capacitor first to a battery, then to the mains. Where will a steady current flow, and why?
---
Only on the mains. With direct voltage $\omega = 0$, so $X_C = \dfrac{1}{\omega C}$ is infinite: the capacitor charges up and the current stops. At $50\,\mathrm{Hz}$ it charges and discharges continually, so a current flows.
:::

*Preveri:* what happens to $X_L$ if we double the frequency? (It doubles.)

**5. Impedance.** A motor winding has both the resistance of the wire $R$ and a reactance $X_L$. The current through both is the same. The voltage across $R$ is in phase with it, while the voltage across the coil leads it by $90^\circ$. The two voltages are therefore not in phase, so we do not add them as numbers but as phasors at a right angle. This gives a right-angled triangle. Its hypotenuse is the **impedance** $Z$, the total “resistance” of the circuit:

$$Z = \sqrt{R^2 + X^2}, \quad X = X_L - X_C$$

Ohm's law holds with impedance: $I = U/Z$. We read the phase angle from the same triangle: $\cos\varphi = R/Z$.

More precisely: let $R$, $L$ and $C$ be connected in series to a sinusoidal voltage with angular frequency $\omega$, in the steady state. We take the common current $I$ as the reference. $U_R = IR$ lies in the direction of the current, while $U_L = IX_L$ and $U_C = IX_C$ are perpendicular to it and point in opposite directions, so their sum is $I(X_L - X_C)$. By Pythagoras' theorem $U = I\sqrt{R^2 + X^2}$, which gives $Z$, and $\tan\varphi = X/R$. If $X > 0$, the circuit is inductive (the current lags); if $X < 0$, it is capacitive (the current leads). When $X_L = X_C$, that is, at the **resonant** angular frequency $\omega_0 = 1/\sqrt{LC}$, the impedance $Z = R$ is at its minimum, the current is at its maximum and $\varphi = 0$.

:::premisli
The classmate from the introduction connects a resistor of $30\,\Omega$ and a coil with $X_L = 40\,\Omega$ in series and writes $Z = 70\,\Omega$. Where is the mistake, and what is the correct value? Justify it with phasors, not just with a formula.
---
$50\,\Omega$. The phasors are perpendicular, so Pythagoras' theorem applies: $\sqrt{30^2 + 40^2} = 50$. The sum $70\,\Omega$ would hold only if the voltages were in phase.
:::

**6. Three powers.** The power at any instant is $p = u \cdot i$. Because $u$ and $i$ are shifted, $p$ is negative for part of the period: the coil returns energy to the mains. We therefore distinguish three powers:

- **active power** $P = U I \cos\varphi$ in watts ($\mathrm{W}$): the average, which is converted to heat or mechanical work; this is what the meter counts;
- **reactive power** $Q = U I \sin\varphi$ in volt-amperes reactive ($\mathrm{var}$): energy that oscillates back and forth between the source and the field of the coil or capacitor;
- **apparent power** $S = U I$ in volt-amperes ($\mathrm{VA}$): determines the current that the cables have to carry.

The powers form the **power triangle**: $P$ horizontal, $Q$ vertical, $S$ the hypotenuse, $S^2 = P^2 + Q^2$. The ratio $\cos\varphi = P/S$ is the **power factor**.

*Derivation of the active power.* Let $u = \sqrt{2}\,U\sin\omega t$ and $i = \sqrt{2}\,I\sin(\omega t - \varphi)$. With $\sin a \sin b = \tfrac12[\cos(a - b) - \cos(a + b)]$ we get $p = ui = UI\cos\varphi - UI\cos(2\omega t - \varphi)$. The second term oscillates at twice the frequency and its mean over a period is zero, so $P = UI\cos\varphi$. For a series connection with $U = IZ$ and $\cos\varphi = R/Z$ it follows that $P = I^2 R$, and likewise $Q = I^2 X$: only the resistance consumes active power.

*Preveri:* what is $P$ for a pure coil? (Zero, because $\varphi = 90^\circ$ and $\cos 90^\circ = 0$.)

**Power factor correction (compensation).** A capacitor connected in parallel with an inductive load has reactive power of the opposite sign, $Q_C = U^2/X_C = \omega C U^2$. The voltage across the load stays the same, so $P$ does not change; the total reactive power $Q - Q_C$, however, falls, and with it $S$ and the current in the supply line, as long as $Q_C$ does not exceed $Q$. To raise the power factor from $\cos\varphi_1$ to $\cos\varphi_2$ we need $Q_C = P(\tan\varphi_1 - \tan\varphi_2)$, because $Q = P\tan\varphi$.

The classmate calculated $S$, not $P$. That is the core of the mistake in the introduction.

## Rešeni primeri

### Example 1: a choke in a workshop

An old fluorescent lamp in a joiner's workshop has a choke (coil) with an inductance of $0.5\,\mathrm{H}$. We neglect the resistance of the winding. What is the reactance of the choke, and what current would flow if it were connected on its own to $230\,\mathrm{V}$, $50\,\mathrm{Hz}$?

**Podatki:** $L = 0.5\,\mathrm{H}$, $U = 230\,\mathrm{V}$, $f = 50\,\mathrm{Hz}$, $R \approx 0$
**Iščemo:** the reactance $X_L$ and the current $I$

:::formula
$X_L = 2\pi f L$, $\quad I = \dfrac{U}{X_L}$
:::

**Rešitev:**

1. Reactance, because the element is a coil: $X_L = 2\pi \cdot 50\,\mathrm{Hz} \cdot 0.5\,\mathrm{H} \approx 157.1\,\Omega$.
2. Without resistance $Z = X_L$, so $I = \dfrac{230\,\mathrm{V}}{157.1\,\Omega} \approx 1.46\,\mathrm{A}$.
3. Answer: the reactance is approximately $157\,\Omega$ and the current $1.46\,\mathrm{A}$. The active power is zero despite the current, because $\varphi = 90^\circ$.

### Example 2: the mixer from the introduction

At $50\,\mathrm{Hz}$ the winding of the mixer's motor has a resistance of $36\,\Omega$ and an inductive reactance of $48\,\Omega$. It is connected to $230\,\mathrm{V}$. Calculate the current, the power factor, and the active, reactive and apparent power.

**Podatki:** $R = 36\,\Omega$, $X_L = 48\,\Omega$, $U = 230\,\mathrm{V}$
**Iščemo:** $I$, $\cos\varphi$, $P$, $Q$, $S$

:::formula
$Z = \sqrt{R^2 + X_L^2}$, $\quad I = \dfrac{U}{Z}$, $\quad \cos\varphi = \dfrac{R}{Z}$

$P = UI\cos\varphi$, $\quad Q = UI\sin\varphi$, $\quad S = UI$
:::

**Rešitev:**

1. The phasors $R$ and $X_L$ are perpendicular: $Z = \sqrt{36^2 + 48^2}\,\Omega = 60\,\Omega$.
2. Current from Ohm's law: $I = \dfrac{230\,\mathrm{V}}{60\,\Omega} \approx 3.83\,\mathrm{A}$. This is the current shown by the clamp meter.
3. Power factor: $\cos\varphi = \dfrac{36}{60} = 0.6$, so $\sin\varphi = 0.8$ and $\varphi \approx 53.1^\circ$.
4. Apparent power: $S = 230\,\mathrm{V} \cdot 3.833\,\mathrm{A} \approx 882\,\mathrm{VA}$.
5. Active power: $P = S \cos\varphi \approx 882 \cdot 0.6\,\mathrm{W} \approx 529\,\mathrm{W}$. We check with $I^2 R = 3.833^2 \cdot 36 \approx 529\,\mathrm{W}$; heat and work arise only in the “$R$ part”.
6. Reactive power: $Q = S \sin\varphi \approx 705\,\mathrm{var}$.
7. Answer: the current is $3.83\,\mathrm{A}$, $\cos\varphi = 0.6$, $P \approx 529\,\mathrm{W}$, $Q \approx 705\,\mathrm{var}$, $S \approx 882\,\mathrm{VA}$. The classmate calculated $S$; the meter counts $P$, so in one hour it shows $0.53\,\mathrm{kWh}$.

### Example 3 (exam level): a compressor from a measurement, and power factor correction

On a compressor in a car body shop an electrician measures a voltage of $230\,\mathrm{V}$, a current of $8\,\mathrm{A}$ and, with a wattmeter, an active power of $1.29\,\mathrm{kW}$ at $50\,\mathrm{Hz}$. (a) What are the power factor and the reactive power? (b) We represent the compressor by a resistor and a coil in series; determine $R$ and $L$. (c) What capacitor, connected in parallel, raises the power factor to $0.95$, and what current then flows in the supply line?

**Podatki:** $U = 230\,\mathrm{V}$, $I = 8\,\mathrm{A}$, $P = 1290\,\mathrm{W}$, $f = 50\,\mathrm{Hz}$, desired $\cos\varphi_2 = 0.95$
**Iščemo:** $\cos\varphi$, $Q$, $R$, $L$, the capacitance $C$ and the current $I_2$

:::formula
$S = UI$, $\quad \cos\varphi = \dfrac{P}{S}$, $\quad Q = \sqrt{S^2 - P^2}$, $\quad R = \dfrac{P}{I^2}$, $\quad X_L = \dfrac{Q}{I^2}$

capacitor: $Q_C = P(\tan\varphi_1 - \tan\varphi_2) = \omega C U^2$, $\quad I_2 = \dfrac{P}{U\cos\varphi_2}$
:::

**Rešitev:**

1. Apparent power: $S = 230\,\mathrm{V} \cdot 8\,\mathrm{A} = 1840\,\mathrm{VA}$.
2. Power factor: $\cos\varphi = \dfrac{1290}{1840} \approx 0.70$, so $\varphi \approx 45.5^\circ$.
3. Reactive power from the power triangle: $Q = \sqrt{1840^2 - 1290^2}\,\mathrm{var} \approx 1312\,\mathrm{var}$.
4. Equivalent circuit: only the resistance consumes active power, so $R = \dfrac{1290\,\mathrm{W}}{(8\,\mathrm{A})^2} \approx 20.2\,\Omega$; the reactive power is in the coil, $X_L = \dfrac{1312}{64}\,\Omega \approx 20.5\,\Omega$.
5. Inductance: $L = \dfrac{X_L}{2\pi f} = \dfrac{20.5\,\Omega}{314.16\,\mathrm{s^{-1}}} \approx 0.0653\,\mathrm{H} = 65\,\mathrm{mH}$. We check: $\sqrt{20.2^2 + 20.5^2} \approx 28.8\,\Omega \approx \dfrac{230}{8}$.
6. At $\cos\varphi_2 = 0.95$ we have $\tan\varphi_2 = \dfrac{\sqrt{1 - 0.95^2}}{0.95} \approx 0.329$, so $Q_2 = 1290 \cdot 0.329 \approx 424\,\mathrm{var}$ remains.
7. The capacitor takes over the difference, because $P$ stays the same: $Q_C = 1312 - 424 = 888\,\mathrm{var}$.
8. Capacitance: $C = \dfrac{Q_C}{2\pi f U^2} = \dfrac{888}{314.16 \cdot 230^2}\,\mathrm{F} \approx 53\,\mu\mathrm{F}$.
9. New current: $I_2 = \dfrac{1290\,\mathrm{W}}{230\,\mathrm{V} \cdot 0.95} \approx 5.9\,\mathrm{A}$.
10. Answer: $\cos\varphi \approx 0.70$, $Q \approx 1312\,\mathrm{var}$; the compressor behaves like $R \approx 20.2\,\Omega$ in series with $L \approx 65\,\mathrm{mH}$; a capacitor of $53\,\mu\mathrm{F}$ raises the power factor to $0.95$ and reduces the current from $8\,\mathrm{A}$ to $5.9\,\mathrm{A}$.

:::premisli
What $C$ would compensate the reactive power completely? What current would then flow in the supply line?
---
$C = \dfrac{Q_C}{2\pi f U^2} = \dfrac{1312}{2\pi \cdot 50 \cdot 230^2}\,\mathrm{F} \approx 79\,\mu\mathrm{F}$. After compensation $S = P$, so $I = \dfrac{1290\,\mathrm{W}}{230\,\mathrm{V}} \approx 5.6\,\mathrm{A}$ instead of $8\,\mathrm{A}$. The compressor works just the same, but the cable is less heavily loaded. For the last $0.3\,\mathrm{A}$ we would need another $26\,\mu\mathrm{F}$, so in practice we compensate only up to about $0.95$.
:::

## Pogoste napake

- **“The power is always $UI$.”** This holds only for heaters and filament lamps, where $\varphi = 0$. For motors $UI$ is the apparent power in $\mathrm{VA}$. You get the active power only with the factor $\cos\varphi$.
- **Adding resistance and reactance.** $Z = R + X_L$ is wrong, because the voltages across $R$ and $L$ are not in phase. The phasors are perpendicular, so $Z = \sqrt{R^2 + X^2}$.
- **“$230\,\mathrm{V}$ is the maximum voltage.”** It is the r.m.s. value. The peak is $325\,\mathrm{V}$, which matters when choosing insulation and capacitors. In formulas for power, however, you use $230\,\mathrm{V}$, not $325\,\mathrm{V}$.
- **“Reactive power is used up and we pay for it as heat.”** Reactive energy oscillates between the source and the coil and is not converted to work. It does harm indirectly: it increases the current, so cables and transformers heat up more.
- **“At a higher frequency a capacitor has a higher resistance.”** The other way round: $X_C = \dfrac{1}{\omega C}$ falls with frequency. It is $X_L$ that rises with frequency.

## Povzetek

- Mains: $230\,\mathrm{V}$ r.m.s., $f = 50\,\mathrm{Hz}$, peak $U_\mathrm{m} = \sqrt{2}\,U \approx 325\,\mathrm{V}$.
- Phasor: an arrow whose length is the r.m.s. value; the angle between $U$ and $I$ is the phase angle $\varphi$.
- Reactances: $X_L = \omega L$ (current lags by $90^\circ$), $X_C = 1/(\omega C)$ (current leads by $90^\circ$).
- Impedance: $Z = \sqrt{R^2 + (X_L - X_C)^2}$, $I = U/Z$, $\cos\varphi = R/Z$.
- Powers: $P = UI\cos\varphi$ (W), $Q = UI\sin\varphi$ (var), $S = UI$ (VA), $S^2 = P^2 + Q^2$.
- Power factor correction: a parallel capacitor reduces $Q$ and the current, as long as $Q_C$ does not exceed $Q$; $P$ stays the same.

## Za izpit

You must be able to state:

- the definition of the r.m.s. value of a periodic voltage and the derivation of $U = U_\mathrm{m}/\sqrt{2}$ for a sine;
- the derivation of $X_L = \omega L$ and $X_C = 1/(\omega C)$ and of the phase shifts from $u_L = L\,\mathrm{d}i/\mathrm{d}t$ and $i_C = C\,\mathrm{d}u/\mathrm{d}t$;
- the impedance of a series $RLC$ circuit with a phasor diagram, the phase angle, when the circuit is inductive or capacitive, and the resonance $\omega_0 = 1/\sqrt{LC}$;
- the derivation of $P = UI\cos\varphi$ from the instantaneous power, the definitions of $Q$, $S$ and the power factor, $S^2 = P^2 + Q^2$;
- power factor correction: why a parallel capacitor does not change $P$ and how to calculate the required $C$.

### Problem 1

A resistor $R = 40\,\Omega$, a coil $L = 0.20\,\mathrm{H}$ and a capacitor $C = 100\,\mu\mathrm{F}$ are connected in series to $230\,\mathrm{V}$, $50\,\mathrm{Hz}$. (a) Calculate the current and the phase angle; is the circuit inductive or capacitive? (b) Calculate $P$, $Q$ and $S$. (c) Calculate the voltages across the individual elements and explain why $U_L$ is greater than the source voltage. (d) At what frequency would the current be greatest, and how large would it then be, at the same r.m.s. voltage?

**Rešitev:**

1. $\omega = 2\pi \cdot 50\,\mathrm{Hz} \approx 314.16\,\mathrm{s^{-1}}$; $X_L = 314.16 \cdot 0.20\,\Omega \approx 62.83\,\Omega$; $X_C = \dfrac{1}{314.16 \cdot 100 \cdot 10^{-6}}\,\Omega \approx 31.83\,\Omega$.
2. $X = X_L - X_C \approx 31.00\,\Omega > 0$, so the circuit is inductive and the current lags.
3. $Z = \sqrt{40^2 + 31.00^2}\,\Omega \approx 50.61\,\Omega$; $I = \dfrac{230}{50.61}\,\mathrm{A} \approx 4.545\,\mathrm{A}$.
4. $\cos\varphi = \dfrac{40}{50.61} \approx 0.790$, $\varphi \approx 37.8^\circ$.
5. $P = I^2 R = 4.545^2 \cdot 40\,\mathrm{W} \approx 826\,\mathrm{W}$; $Q = I^2 X = 4.545^2 \cdot 31.00\,\mathrm{var} \approx 640\,\mathrm{var}$; $S = 230 \cdot 4.545\,\mathrm{VA} \approx 1045\,\mathrm{VA}$. We check: $\sqrt{826^2 + 640^2} \approx 1045$.
6. $U_R = IR \approx 181.8\,\mathrm{V}$, $U_L = IX_L \approx 285.6\,\mathrm{V}$, $U_C = IX_C \approx 144.7\,\mathrm{V}$.
7. $U_L > U$, because $U_L$ and $U_C$ subtract as phasors: $\sqrt{181.8^2 + (285.6 - 144.7)^2} \approx 230\,\mathrm{V}$. We do not add r.m.s. voltages across elements in series as numbers.
8. The current is greatest at resonance, when $Z = R$: $f_0 = \dfrac{1}{2\pi\sqrt{LC}} = \dfrac{1}{2\pi\sqrt{0.20 \cdot 10^{-4}}}\,\mathrm{Hz} \approx 35.6\,\mathrm{Hz}$.
9. Then $I_0 = \dfrac{230}{40}\,\mathrm{A} = 5.75\,\mathrm{A}$, $P = 230 \cdot 5.75\,\mathrm{W} \approx 1323\,\mathrm{W}$; at resonance $X_L = X_C = \omega_0 L = \sqrt{L/C}$, so the voltage across the coil and across the capacitor is $I_0\sqrt{L/C} \approx 5.75 \cdot 44.7\,\mathrm{V} \approx 257\,\mathrm{V}$ each.
10. Answer: $I \approx 4.55\,\mathrm{A}$, $\varphi \approx 37.8^\circ$ (inductive); $P \approx 826\,\mathrm{W}$, $Q \approx 640\,\mathrm{var}$, $S \approx 1045\,\mathrm{VA}$; $U_R \approx 182\,\mathrm{V}$, $U_L \approx 286\,\mathrm{V}$, $U_C \approx 145\,\mathrm{V}$; the greatest current $5.75\,\mathrm{A}$ flows at $f_0 \approx 35.6\,\mathrm{Hz}$.

### Problem 2

Let $u = \sqrt{2}\,U\sin\omega t$ be the voltage across a load and $i = \sqrt{2}\,I\sin(\omega t - \varphi)$ the current through it. Derive the instantaneous power $p(t)$ and prove that the average power is $P = UI\cos\varphi$. Justify whether an ideal coil consumes active power, and show that for $R$ and $L$ in series $P = I^2 R$.

**Rešitev:**

1. $p = ui = 2UI\sin\omega t\,\sin(\omega t - \varphi)$.
2. With $\sin a\sin b = \tfrac12[\cos(a - b) - \cos(a + b)]$ for $a = \omega t$, $b = \omega t - \varphi$: $p = UI\cos\varphi - UI\cos(2\omega t - \varphi)$.
3. Mean over the period $T = 2\pi/\omega$: the first term is constant; the integral of $\cos(2\omega t - \varphi)$ over $T$ covers two whole periods and is zero. Therefore $P = \dfrac1T\displaystyle\int_0^T p\,\mathrm{d}t = UI\cos\varphi$.
4. Ideal coil: $\varphi = 90^\circ$, so $P = 0$; $p(t) = -UI\cos(2\omega t - 90^\circ)$ is positive half of the time and negative the other half: the coil takes in energy and gives it back. It consumes no active power.
5. $R$, $L$ in series: $U = IZ$ and $\cos\varphi = R/Z$, so $P = IZ \cdot I \cdot \dfrac{R}{Z} = I^2 R$.
6. Answer: $P = UI\cos\varphi$ is the time average of $p(t)$; an ideal coil consumes no active power, and in an $RL$ circuit all the active power is dissipated in the resistance, $P = I^2 R$.

## Drugače: Na sliki

Draw a horizontal arrow for the current $I$. In a series connection the current is common, so it is the reference.

- The voltage across the resistor $U_R = IR$ lies on the same horizontal, because it is in phase with the current.
- The voltage across the coil $U_L = I X_L$ points vertically upwards, because the current follows it with a lag of $90^\circ$.
- The voltage across a capacitor $U_C = I X_C$ would point vertically downwards.

Place $U_L$ at the end of $U_R$. The arrow from the start of $U_R$ to the end of $U_L$ is the source voltage $U$. You get a right-angled triangle; the angle $\varphi$ is at the vertex where $U_R$ starts.

Divide all the sides by the current $I$: you get the triangle $R$, $X$, $Z$. Multiply the sides of the voltage triangle by the current $I$: you get the triangle $P$, $Q$, $S$. The three triangles are similar, so they have the same angle $\varphi$. For the mixer in Example 2 the sides are in the ratio $3 : 4 : 5$.

## Drugače: Uporaba v stroki

- **Drives in the process industry.** Pumps, stirrers, compressors and fans are induction motors with $\cos\varphi$ around $0.7$ to $0.9$. A company pays for reactive energy if its average power factor is below the prescribed limit (often $0.95$), so its distribution substation has an automatic capacitor bank that switches capacitors in step by step.
- **Conductometry.** The conductivity of solutions is measured with an alternating voltage (usually around $1\,\mathrm{kHz}$), because a direct current would polarise the electrodes and change the composition of the solution next to them.
- **Electrochemical impedance spectroscopy.** A small alternating voltage is applied to an electrode at frequencies from mHz to MHz, and the impedance and phase angle are measured as functions of $\omega$. The double-layer capacitance and the charge-transfer resistance are read from the equivalent $R$–$C$ circuit; this is how corrosion, batteries and coatings are studied.
- **Safety.** Insulation must withstand the peak of $325\,\mathrm{V}$, not $230\,\mathrm{V}$; power factor correction capacitors stay charged after switching off, so they have discharge resistors.

## Drugače: Bolj natančno

A phasor is a complex number. We write the voltage $u(t) = \sqrt{2}\,U\sin(\omega t)$ as $\underline{U} = U\,e^{j0}$, where $j^2 = -1$. From $u_L = L\,\dfrac{\mathrm{d}i}{\mathrm{d}t}$ it follows that differentiating a sine means multiplying the phasor by $j\omega$. Therefore:

$$\underline{Z}_R = R, \quad \underline{Z}_L = j\omega L, \quad \underline{Z}_C = \frac{1}{j\omega C} = -\frac{j}{\omega C}$$

Impedances in series are added as complex numbers: $\underline{Z} = R + j(X_L - X_C)$. The absolute value is $Z = \sqrt{R^2 + X^2}$ and the argument is $\varphi$. Parallel connections are calculated as for resistors: $\dfrac{1}{\underline{Z}} = \dfrac{1}{\underline{Z}_1} + \dfrac{1}{\underline{Z}_2}$.

**Complex power.** $\underline{S} = \underline{U}\,\underline{I}^{*} = P + jQ$: the real part is the active power $UI\cos\varphi$, the imaginary part the reactive power $UI\sin\varphi$, and the absolute value the apparent power $S$.

## Preveri se

? Which statement about an ideal coil on an alternating voltage is correct?
- The current is in phase with the voltage, because the coil has no resistance.
~ The current is in phase only for a resistor. For a coil the current lags by $90^\circ$.
+ A current flows, but the active power is zero.
- The coil consumes the power $UI$, which is converted to heat.
~ $UI$ is the apparent power. At $\varphi = 90^\circ$ we have $P = UI\cos\varphi = 0$; the energy only oscillates.
- At a higher frequency a larger current flows through the coil.
~ $X_L = \omega L$ rises with frequency, so the current falls. It is the current through a capacitor that increases.
> The current lags by $90^\circ$, so $\cos\varphi = 0$ and $P = 0$. The coil takes in energy in one part of the period and returns it in the other.

? A resistor of $40\,\Omega$ and a coil with $X_L = 30\,\Omega$ are connected in series to $230\,\mathrm{V}$. What is the current?
- $3.29\,\mathrm{A}$
~ This is $\dfrac{230}{40 + 30}$. We do not add resistances and reactances as numbers, because they are not in phase.
- $5.75\,\mathrm{A}$
~ This is $\dfrac{230}{40}$, as if there were no coil. Reactance also reduces the current.
+ $4.6\,\mathrm{A}$
> $Z = \sqrt{40^2 + 30^2}\,\Omega = 50\,\Omega$, $I = \dfrac{230\,\mathrm{V}}{50\,\Omega} = 4.6\,\mathrm{A}$.

? A solution to a problem: “$U = 230\,\mathrm{V}$, $I = 6\,\mathrm{A}$, $\cos\varphi = 0.8$. (1) $S = UI = 1380\,\mathrm{VA}$. (2) $P = S\cos\varphi = 1104\,\mathrm{W}$. (3) $Q = S - P = 276\,\mathrm{var}$.” Where is the mistake?
- In step (1): the apparent power must be calculated with the peak value $325\,\mathrm{V}$.
~ Meters and formulas for power use r.m.s. values, so $230\,\mathrm{V}$ is correct.
- In step (2): the correct result is $P = UI = 1380\,\mathrm{W}$.
~ $UI$ is the apparent power. The active power also contains the factor $\cos\varphi$.
+ In step (3): the correct result is $Q = \sqrt{S^2 - P^2} = 828\,\mathrm{var}$.
> $P$ and $Q$ are perpendicular sides of the power triangle, so we do not subtract them. $Q = \sqrt{1380^2 - 1104^2}\,\mathrm{var} = 828\,\mathrm{var}$.

? Two machines in a workshop have the same active power $1\,\mathrm{kW}$ at $230\,\mathrm{V}$. The first has $\cos\varphi = 1$, the second $\cos\varphi = 0.5$. What is true of the current?
- The current is the same for both, because they have the same power.
~ Only the active power is the same. The current is determined by the apparent power $S = P/\cos\varphi$.
+ The second draws twice the current ($8.7\,\mathrm{A}$ instead of $4.3\,\mathrm{A}$).
- The second draws half the current, because it “returns” half of the power to the mains.
~ The returned reactive energy does not reduce the current but increases it: the current also has to carry the reactive power.
> $I = \dfrac{P}{U\cos\varphi}$. At $\cos\varphi = 0.5$ the current is twice as large, so the second machine needs a thicker cable.

? The bill of a tradesman with many motors in his woodworking shop includes an item for reactive energy. An electrician installs a capacitor bank. What happens?
- The motors use less active power and run more slowly.
~ The capacitors do not change the work of the motors; $P$ stays the same.
- The capacitors store the surplus active energy for later.
~ A capacitor exchanges only reactive energy with the motors. It does not store active energy.
+ The capacitors supply the motors with reactive power, so a smaller current flows from the mains.
> A capacitor has reactive power of the opposite sign to that of a coil. The total $Q$ falls, $\cos\varphi$ approaches $1$ and the current in the supply line decreases, while $P$ stays the same.

:::simboli
Z | impedance | Z = \sqrt{R^2 + X^2} | Ω | total “resistance” of the circuit; I = U/Z
R | resistance | | Ω
X | reactance | X = X_L - X_C | Ω
X_L | inductive reactance of a coil | X_L = 2\pi f L | Ω | rises with frequency
X_C | capacitive reactance of a capacitor | X_C = \dfrac{1}{\omega C} | Ω | falls with frequency
L | inductance | | H
C | capacitance | | F
j | imaginary unit | | | j² = −1
\omega | angular frequency | \omega = 2\pi f | 1/s | at 50 Hz about 314 s⁻¹
f | frequency | | Hz
t | time | | s
T | period | T = \dfrac{1}{f} | s | 20 ms at 50 Hz
u | instantaneous voltage | u = U_\mathrm{m} \sin\omega t | V
\omega_0 | resonant angular frequency | \omega_0 = \dfrac{1}{\sqrt{LC}} | 1/s | X_L = X_C, Z = R
p | instantaneous power | p = u \cdot i | W | negative for part of the period
U | r.m.s. voltage | U = \dfrac{U_\mathrm{m}}{\sqrt{2}} | V
I | r.m.s. current | I = \dfrac{U}{Z} | A
\varphi | phase angle between voltage and current | \cos\varphi = \dfrac{R}{Z} | ° | cos φ is the power factor
P | active power | P = UI\cos\varphi | W
Q | reactive power | Q = UI\sin\varphi | var
S | apparent power | S = UI | VA | S² = P² + Q²
Q_C | reactive power of the capacitor | Q_C = \dfrac{U^2}{X_C} = \omega C U^2 | var
:::
