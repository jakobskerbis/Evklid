---
izvirnik: 3efa2fb81a29
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the bottom of a kettle it says “$230\,\mathrm{V}$, $50\,\mathrm{Hz}$, $2000\,\mathrm{W}$”. The first number is familiar: the voltage in a wall socket. But the second one is strange. If the voltage is constant, why would it have a frequency?

Because it is not constant. In one second, the voltage in the socket swings from $+325\,\mathrm{V}$ to $-325\,\mathrm{V}$ and back $50$ times. The kettle nevertheless heats as if it were connected to a constant $230\,\mathrm{V}$. Today you will find out where $325$ comes from, why the label still says $230$ and how a circuit made of a coil and a capacitor in an induction hob oscillates on its own at a precisely determined frequency.

## Razlaga

**1. Where the alternating voltage comes from.** From the lesson on induction you know that a voltage is induced in a coil when the magnetic flux through it changes. In a power station, a generator rotates a coil in a magnetic field at constant speed. The flux therefore changes sinusoidally, and the induced voltage is sinusoidal too:

$$U = U_0 \sin(\omega t)$$

The greatest value $U_0$ is called the **peak voltage**. The quantity $\omega$ is the **angular frequency**, $\omega = 2\pi\nu$, where $\nu$ is the **frequency**, the number of oscillations per second. One complete oscillation takes one **period** $t_0 = \dfrac{1}{\nu}$.

*Preizkus:* what is the period at $50\,\mathrm{Hz}$? *($t_0 = 0.02\,\mathrm{s} = 20\,\mathrm{ms}$.)*

**Peak voltage of a generator.** A coil with $N$ turns and area $S$ rotates with angular frequency $\omega$ in a uniform magnetic field $B$. The flux through one turn is $\Phi_1 = BS\cos\omega t$. It changes fastest when the plane of the turn is parallel to the field lines; that is when the voltage is greatest. The Matura formula sheet gives the voltage induced in one turn:

$$U_i = \omega S B \sin\omega t$$

The turns are connected in series, so their voltages add up. The peak voltage of a coil with $N$ turns is therefore:

$$U_0 = NSB\omega$$

This is the $U_0$ in the expression $U = U_0 \sin(\omega t)$ above. The voltage is higher if the coil rotates faster, has more turns or a larger area, or if the field is stronger. A coil that makes $50$ revolutions per second gives a voltage with a frequency of $50\,\mathrm{Hz}$.

**2. Alternating current.** A heating element is a resistor with resistance $R$. Ohm's law holds at every moment, so the current is also sinusoidal and reaches its peak at the same time as the voltage: $I = I_0 \sin(\omega t)$ with the peak current $I_0 = \dfrac{U_0}{R}$. When the voltage is negative, the current flows the other way. Such a current is called an **alternating current**.

*Preizkus:* how many times per second does a current at $50\,\mathrm{Hz}$ change direction? *($100$ times: twice in every oscillation.)*

**3. The power oscillates but is never negative.** The power in the heating element is the product of voltage and current, $P = U I$. When both are negative, the product is positive. So the element heats up in both halves of the oscillation, and the power oscillates between $0$ and the greatest value $P_0 = U_0 I_0$. The graph of the power is “humpy”: nothing but humps above the axis, two for each oscillation of the voltage.

The average of these humps is exactly half the peak (the drawing in the section “In a different way: In a picture” shows why exactly half):

$$\bar P = \frac{P_0}{2}$$

:::premisli
A classmate claims: “The average voltage in a socket over one oscillation is zero, since the positive part is as large as the negative one. So on average the kettle should heat nothing.” Where is he wrong?
---
Because it is the power that matters for heating, not the voltage. The power is $P = U I = \dfrac{U^2}{R}$, and a square is never negative. For the power, the positive and negative parts of the voltage do not cancel but add up.
:::

**4. RMS value.** What constant (direct) voltage would give the same average power in the same heating element? This voltage is called the **effective** or **RMS voltage** $U_{\mathrm{eff}}$. We require $\dfrac{U_{\mathrm{eff}}^2}{R} = \dfrac{1}{2}\cdot\dfrac{U_0^2}{R}$ and get:

$$U_{\mathrm{eff}} = \frac{U_0}{\sqrt{2}}$$

The same holds for the current, $I_{\mathrm{eff}} = \dfrac{I_0}{\sqrt{2}}$, and the average power is $\bar P = U_{\mathrm{eff}} I_{\mathrm{eff}}$. Labels and the mains always give RMS values. So “$230\,\mathrm{V}$” is the RMS voltage, while the peak voltage is $230\,\mathrm{V}\cdot\sqrt{2} \approx 325\,\mathrm{V}$.

*Preizkus:* $\sqrt{2} \approx 1.41$. Is the RMS voltage larger or smaller than the peak voltage? *(Smaller, about $71\,\%$ of the peak voltage.)*

In the simulation below, “Alternating voltage and RMS value”, set the peak voltage to $325\,\mathrm{V}$. Watch where the dashed line $U_{\mathrm{eff}}$ lies and notice that the average power on the lower graph is exactly at half the height of the humps. Before you change the frequency, predict what will happen to the average power. Then check: the humps get closer together, but the average power stays the same.

**5. The oscillating circuit.** So far, the charges have been driven by a generator. Can a current also oscillate on its own? It can. We charge a capacitor with **capacitance** $C$ (unit farad, $\mathrm{F}$) and connect it to a coil with **inductance** $L$ (unit henry, $\mathrm{H}$). The inductance tells us how strongly the coil resists a change in current. Such a circuit is called an **electrical oscillating circuit**.

What happens? The capacitor starts to discharge through the coil. The current cannot jump to its greatest value at once, because the induced voltage in the coil holds it back. When the capacitor is empty, the current cannot drop to zero at once, because the induced voltage now drives it onwards. The current therefore charges the capacitor the opposite way round. Then everything runs in reverse.

*Preizkus:* where is the energy at the moment when the capacitor is empty? *(In the magnetic field of the coil, which is created by the greatest current.)*

**6. One period in four steps.** The energy passes back and forth between the electric field of the capacitor and the magnetic field of the coil, just as on a swing it passes between height and speed:

| moment | charge on the capacitor | current | where the energy is |
|---|---|---|---|
| $0$ | greatest, upper plate $+$ | $0$ | in the capacitor |
| $\frac{1}{4}t_0$ | $0$ | greatest | in the coil |
| $\frac{1}{2}t_0$ | greatest, upper plate $-$ | $0$ | in the capacitor |
| $\frac{3}{4}t_0$ | $0$ | greatest, in the other direction | in the coil |

After a whole period $t_0$ the circuit is back in its initial state.

**7. Natural frequency.** A larger capacitor takes in more charge, so it discharges for longer. A larger inductance holds the current back more, so everything happens more slowly. The period increases with both, but more slowly: with the square root of the product $LC$. This is expressed by **Thomson's equation**:

$$t_0 = 2\pi\sqrt{LC}$$

The frequency at which the circuit oscillates on its own is called the **natural frequency**:

$$\nu_0 = \frac{1}{2\pi\sqrt{LC}}$$

:::premisli
We increase the capacitance of the capacitor four times, while the coil stays the same. What happens to the natural frequency? Make a prediction, then check it in the simulation “Electrical oscillating circuit”.
---
The natural frequency halves. The product $LC$ is four times larger, but its square root only twice ($\sqrt{4} = 2$). The period therefore doubles and the frequency halves.
:::

A real circuit also has the resistance of the wires. In every oscillation some of the energy is converted into heat there, so the oscillation slowly dies away. In an induction hob, electronics constantly supply energy to the circuit and keep the oscillation going.

**8. Inductance and energy of a coil.** A current through a coil creates a magnetic field, and this creates a magnetic flux through its turns. The flux is proportional to the current. Their ratio is the **inductance** (formula sheet):

$$L = \frac{\Phi}{I}$$

Here $\Phi$ is the flux through all the turns together, $N$ times the flux through one turn: $\Phi = N\Phi_1$. Unit: $1\,\mathrm{H} = 1\,\mathrm{Vs/A}$. Inductance is a property of the coil (turns, shape, iron core); it does not depend on the current.

When the current changes, the flux $\Phi = LI$ changes too. A voltage is therefore induced in the coil, although nobody is rotating it and there is no external magnet. This is called **self-induction**. The induced voltage is $U_i = -L\dfrac{\Delta I}{\Delta t}$; the minus tells us that it opposes the change in current (Lenz's law). This is why the coil “resists a change in current” in point 5. Since $\Phi = LI$ is the flux through all the turns, this is the law of induction from the formula sheet, $U_i = -\dfrac{\Delta\Phi}{\Delta t}$, written in terms of the current.

When we switch the current on, the source has to do work against the induced voltage. This work is stored in the magnetic field of the coil as **magnetic energy** (formula sheet):

$$W_{\mathrm{m}} = \frac{LI^2}{2}$$

When the current is switched off quickly, this energy is released all at once: the self-induced voltage can be so large that a spark jumps between the contacts of the switch.

## Rešeni primeri

### Example 1 (easier): mains voltage

The alternating voltage in a kitchen socket has an RMS value of $230\,\mathrm{V}$ and a frequency of $50\,\mathrm{Hz}$. What is the peak voltage and how long does one oscillation take?

**Podatki:** $U_{\mathrm{eff}} = 230\,\mathrm{V}$, $\nu = 50\,\mathrm{Hz}$
**Iščemo:** the peak voltage $U_0$ and the period $t_0$

:::formula
$U_0 = \sqrt{2}\, U_{\mathrm{eff}}$ and $t_0 = \dfrac{1}{\nu}$
:::

**Rešitev:**

1. The peak voltage is $\sqrt{2}$ times larger than the RMS voltage, since we get the RMS voltage by dividing by $\sqrt{2}$: $U_0 = 1.414 \cdot 230\,\mathrm{V} \approx 325\,\mathrm{V}$.
2. The period is the reciprocal of the frequency: $t_0 = \dfrac{1}{50\,\mathrm{Hz}} = 0.02\,\mathrm{s}$.
3. Answer: the voltage in the socket oscillates between $+325\,\mathrm{V}$ and $-325\,\mathrm{V}$, and one oscillation takes $20\,\mathrm{ms}$.

### Example 2: a hotplate

An electric hotplate has a power of $1500\,\mathrm{W}$ at a voltage of $230\,\mathrm{V}$. What is the RMS current through the hotplate, what is its resistance and what is the peak current?

**Podatki:** $\bar P = 1500\,\mathrm{W}$, $U_{\mathrm{eff}} = 230\,\mathrm{V}$
**Iščemo:** the RMS current $I_{\mathrm{eff}}$, the resistance $R$, the peak current $I_0$

:::formula
$\bar P = U_{\mathrm{eff}} I_{\mathrm{eff}}$, $R = \dfrac{U_{\mathrm{eff}}}{I_{\mathrm{eff}}}$, $I_0 = \sqrt{2}\, I_{\mathrm{eff}}$
:::

**Rešitev:**

1. The power on the label is the average power, so it gives us the RMS current: $I_{\mathrm{eff}} = \dfrac{1500\,\mathrm{W}}{230\,\mathrm{V}} \approx 6.52\,\mathrm{A}$.
2. Ohm's law also holds for RMS values, because we get both from the peak values by dividing by $\sqrt{2}$: $R = \dfrac{230\,\mathrm{V}}{6.52\,\mathrm{A}} \approx 35.3\,\Omega$.
3. The peak current is $\sqrt{2}$ times larger: $I_0 = 1.414 \cdot 6.52\,\mathrm{A} \approx 9.22\,\mathrm{A}$.
4. Answer: an RMS current of $6.5\,\mathrm{A}$ flows through the hotplate, its resistance is $35\,\Omega$, and the current reaches $9.2\,\mathrm{A}$ at its peak.

### Example 3 (harder): a capacitor for an induction hob

Under the glass of an induction hob there is a flat coil with an inductance of $60\,\mu\mathrm{H}$. Together with a capacitor it forms an oscillating circuit that should oscillate at a natural frequency of $25\,\mathrm{kHz}$. What must the capacitance of the capacitor be?

**Podatki:** $L = 60\,\mu\mathrm{H} = 6.0\cdot10^{-5}\,\mathrm{H}$, $\nu_0 = 25\,\mathrm{kHz} = 2.5\cdot10^{4}\,\mathrm{Hz}$
**Iščemo:** the capacitance $C$

:::formula
From $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$ we express $C = \dfrac{1}{4\pi^2 \nu_0^2 L}$.
:::

**Rešitev:**

1. We square the equation for the natural frequency to get rid of the root: $\nu_0^2 = \dfrac{1}{4\pi^2 L C}$. Then $C$ and $\nu_0^2$ swap places.
2. We calculate the denominator in parts: $4\pi^2 \approx 39.48$ and $\nu_0^2 = 6.25\cdot10^{8}\,\mathrm{Hz^2}$, multiplied by $L$: $\nu_0^2 L = 6.25\cdot10^{8} \cdot 6.0\cdot10^{-5} = 3.75\cdot10^{4}$ (in base units).
3. Denominator: $39.48 \cdot 3.75\cdot10^{4} \approx 1.48\cdot10^{6}$.
4. $C = \dfrac{1}{1.48\cdot10^{6}}\,\mathrm{F} \approx 6.8\cdot10^{-7}\,\mathrm{F}$.
5. Answer: we need a capacitor with a capacitance of about $0.68\,\mu\mathrm{F}$.

### Example 4: your turn

A kitchen radio is tuned to a medium-wave station. Its oscillating circuit has a coil with an inductance of $0.25\,\mathrm{mH}$ and a capacitor with a capacitance of $100\,\mathrm{pF}$. What are the period and the natural frequency of the circuit?

**Podatki:** $L = 0.25\,\mathrm{mH} = 2.5\cdot10^{-4}\,\mathrm{H}$, $C = 100\,\mathrm{pF} = 1.0\cdot10^{-10}\,\mathrm{F}$
**Iščemo:** the period $t_0$ and the natural frequency $\nu_0$

:::formula
$t_0 = 2\pi\sqrt{LC}$ and $\nu_0 = \dfrac{1}{t_0}$
:::

**Rešitev:**

1. Product: $LC = 2.5\cdot10^{-4} \cdot 1.0\cdot10^{-10} = 2.5\cdot10^{-14}$ (in $\mathrm{s^2}$).
2. Square root: $\sqrt{2.5\cdot10^{-14}} \approx 1.58\cdot10^{-7}$ (in $\mathrm{s}$).
3. Multiply by $2\pi$ and calculate the reciprocal yourself, then check:

:::premisli
What are $t_0$ and $\nu_0$?
---
$t_0 = 2\pi \cdot 1.58\cdot10^{-7}\,\mathrm{s} \approx 9.9\cdot10^{-7}\,\mathrm{s}$, so almost $1\,\mu\mathrm{s}$. The natural frequency is $\nu_0 = \dfrac{1}{t_0} \approx 1.0\cdot10^{6}\,\mathrm{Hz} = 1.0\,\mathrm{MHz}$, which really is in the medium-wave band.
:::

### Example 5: a school generator

The coil of a school generator has $200$ turns and an area of $100\,\mathrm{cm^2}$. It rotates in a magnetic field with a flux density of $0.12\,\mathrm{T}$ and makes $50$ revolutions per second. What are the peak and RMS voltages?

**Podatki:** $N = 200$, $S = 100\,\mathrm{cm^2}$, $B = 0.12\,\mathrm{T}$, $\nu = 50\,\mathrm{Hz}$
**Iščemo:** the peak voltage $U_0$ and the RMS voltage $U_{\mathrm{eff}}$

:::formula
$\omega = 2\pi\nu$, $U_0 = NSB\omega$ and $U_{\mathrm{eff}} = \dfrac{U_0}{\sqrt{2}}$
:::

**Rešitev:**

1. The area in square metres: $S = 0.01\,\mathrm{m^2}$.
2. $\omega = 2\pi \cdot 50\,\mathrm{Hz} \approx 314\,\mathrm{s^{-1}}$.
3. $NSB = 200 \cdot 0.01 \cdot 0.12\,\mathrm{Vs}$, that is $0.24\,\mathrm{Vs}$.
4. $U_0 = 0.24\,\mathrm{Vs} \cdot 314\,\mathrm{s^{-1}}$, that is approximately $75.4\,\mathrm{V}$.
5. $U_{\mathrm{eff}} = \dfrac{75.4\,\mathrm{V}}{\sqrt{2}} \approx 53.3\,\mathrm{V}$.
6. Answer: the generator gives a peak voltage of $75\,\mathrm{V}$ and an RMS voltage of $53\,\mathrm{V}$.

### Example 6: the energy of a coil and a spark

When a current of $2.0\,\mathrm{A}$ flows through a coil, the flux through all its turns is $0.030\,\mathrm{Vs}$. What is the inductance of the coil and how much energy is stored in its magnetic field? What is the average self-induced voltage if a switch interrupts the current in $1.0\,\mathrm{ms}$?

**Podatki:** $I = 2.0\,\mathrm{A}$, $\Phi = 0.030\,\mathrm{Vs}$, $\Delta t = 1.0\,\mathrm{ms}$, the current falls to zero
**Iščemo:** the inductance $L$, the magnetic energy $W_{\mathrm{m}}$, the self-induced voltage $U_i$

:::formula
$L = \dfrac{\Phi}{I}$, $W_{\mathrm{m}} = \dfrac{LI^2}{2}$ and $|U_i| = L\dfrac{\Delta I}{\Delta t}$
:::

**Rešitev:**

1. $L = \dfrac{0.030\,\mathrm{Vs}}{2.0\,\mathrm{A}} = 0.015\,\mathrm{H}$, that is $15\,\mathrm{mH}$.
2. $W_{\mathrm{m}} = \dfrac{0.015\,\mathrm{H} \cdot (2.0\,\mathrm{A})^2}{2}$, that is $0.030\,\mathrm{J}$.
3. The current falls by $\Delta I = 2.0\,\mathrm{A}$ in $\Delta t = 0.001\,\mathrm{s}$.
4. $|U_i| = 0.015\,\mathrm{H} \cdot \dfrac{2.0\,\mathrm{A}}{0.001\,\mathrm{s}}$, that is $30\,\mathrm{V}$.
5. Answer: the inductance is $15\,\mathrm{mH}$ and the coil stores $0.030\,\mathrm{J}$. When switched off, about $30\,\mathrm{V}$ is induced, and even more if it is switched off faster.

## Pogoste napake

- **“There is at most $230\,\mathrm{V}$ in a socket.”** The number on the label is the RMS value. At its peak the voltage reaches $325\,\mathrm{V}$. This matters when choosing capacitors and insulation, which must withstand the peak, not the RMS value.
- **The RMS value is half the peak value.** A student remembers that the average power is half the greatest power and simply halves the voltage. Since the power is proportional to the square of the voltage, the voltage is divided by $\sqrt{2}$, not by $2$: $U_{\mathrm{eff}} \approx 0.71\,U_0$.
- **The RMS voltage is the average voltage.** The average of a sinusoidal voltage over a whole oscillation is zero. The RMS value is not the average of the voltage but the direct voltage that gives the same average power.
- **Four times larger $C$, four times lower frequency.** The square root has been forgotten. The natural frequency is inversely proportional to $\sqrt{LC}$, so a four times larger $C$ only halves the frequency.
- **“When the capacitor is empty, the energy has disappeared.”** At that moment the current is greatest and all the energy is in the magnetic field of the coil. The energy is not lost, it only passes back and forth; it is lost only in the resistance of the wires.

## Povzetek

- A generator creates a sinusoidal voltage $U = U_0 \sin(\omega t)$, $\omega = 2\pi\nu$, $t_0 = \dfrac{1}{\nu}$. Mains: $50\,\mathrm{Hz}$, $t_0 = 20\,\mathrm{ms}$.
- The power in a resistor oscillates between $0$ and $P_0$; the average power is $\bar P = \dfrac{P_0}{2}$.
- The RMS value is the direct value with the same average power: $U_{\mathrm{eff}} = \dfrac{U_0}{\sqrt{2}}$, $I_{\mathrm{eff}} = \dfrac{I_0}{\sqrt{2}}$, $\bar P = U_{\mathrm{eff}} I_{\mathrm{eff}}$. Mains: $230\,\mathrm{V}$ RMS, $325\,\mathrm{V}$ peak.
- A generator with $N$ turns: $U_0 = NSB\omega$ (formula sheet for one turn: $U_i = \omega S B \sin\omega t$).
- Coil: $L = \dfrac{\Phi}{I}$, $W_{\mathrm{m}} = \dfrac{LI^2}{2}$; self-induction opposes the change in current.
- Oscillating circuit: a capacitor and a coil; the energy passes back and forth between the electric and magnetic fields.
- Thomson's equation: $t_0 = 2\pi\sqrt{LC}$, natural frequency $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$; a larger $L$ or $C$ means a lower frequency, and the dependence is through a square root.
- The resistance of the wires damps the oscillation; for a lasting oscillation the circuit must receive energy.

## Drugače: Na sliki

Draw three graphs one below the other, with the same time axis:

1. **Voltage** $U(t)$: a wave between $+325\,\mathrm{V}$ and $-325\,\mathrm{V}$. At a height of $230\,\mathrm{V}$ draw a horizontal dashed line; this is $U_{\mathrm{eff}}$.
2. **Square of the voltage** $U^2(t)$: nothing but humps above the axis, with peaks at $325^2 \approx 105\,600\,\mathrm{V^2}$. There are twice as many humps as oscillations.
3. **The average line** at half the height of the humps. Cut off the tops of the humps above the line and turn them over into the valleys below it: they fill them exactly. That is why the average is exactly half.

The RMS voltage is the square root of this average line: $\sqrt{\tfrac{1}{2}\cdot 325^2} \approx 230$. This is where the name *root mean square* (RMS) comes from: the root of the mean of the squares.

For the oscillating circuit, imagine two columns as shown in the simulation “Electrical oscillating circuit”: the left one is the energy of the capacitor, the right one the energy of the coil. When one fills up, the other empties; their total height stays the same.

## Drugače: Bolj natančno

**Why exactly half.** The power in a resistor is $P = \dfrac{U_0^2}{R}\sin^2(\omega t)$. We use the identity

$$\sin^2 x = \frac{1 - \cos 2x}{2}$$

The average of the cosine term over a whole oscillation is zero, so $\dfrac{1}{2}$ remains. Hence $\bar P = \dfrac{1}{2}\cdot\dfrac{U_0^2}{R}$.

**Where Thomson's equation comes from.** The energy of a capacitor with charge $q$ is $W_{\mathrm{e}} = \dfrac{q^2}{2C}$, and the energy of a coil with current $I$ is $W_{\mathrm{m}} = \dfrac{L I^2}{2}$. Without resistance the sum is constant. When all the charge $q_0$ is on the capacitor, the energy is $\dfrac{q_0^2}{2C}$; a quarter of an oscillation later, the greatest current $I_0$ flows and the energy is $\dfrac{L I_0^2}{2}$. The charge oscillates sinusoidally, $q = q_0\cos(\omega t)$, so the greatest current is $I_0 = \omega q_0$. From the equality of the energies:

$$\frac{q_0^2}{2C} = \frac{L \omega^2 q_0^2}{2}$$

and hence $\omega^2 = \dfrac{1}{LC}$ and $t_0 = \dfrac{2\pi}{\omega} = 2\pi\sqrt{LC}$.

**Not only resistors.** For a coil and a capacitor in an alternating-current circuit, the current and the voltage are no longer in step; you will learn about the shift of a quarter of an oscillation later. The relation $\bar P = U_{\mathrm{eff}} I_{\mathrm{eff}}$ holds exactly only for resistors, such as heating elements, kettles and toasters.

## Preveri se

? Which description of the graph matches the mains voltage labelled $230\,\mathrm{V}$, $50\,\mathrm{Hz}$?
- Peak at $230\,\mathrm{V}$, one oscillation takes $20\,\mathrm{ms}$.
~ $230\,\mathrm{V}$ is the RMS value, not the peak. The peak is $\sqrt{2}$ times higher.
+ Peak at $325\,\mathrm{V}$, one oscillation takes $20\,\mathrm{ms}$.
- Peak at $325\,\mathrm{V}$, one oscillation takes $50\,\mathrm{ms}$.
~ $50$ is the frequency, the number of oscillations per second. The period is $\dfrac{1}{50}\,\mathrm{s} = 20\,\mathrm{ms}$.
- Peak at $460\,\mathrm{V}$, one oscillation takes $20\,\mathrm{ms}$.
~ You get this if you think that the RMS value is half the peak value. You must divide by $\sqrt{2}$, not by $2$.
> $U_0 = \sqrt{2}\cdot 230\,\mathrm{V} \approx 325\,\mathrm{V}$ and $t_0 = \dfrac{1}{\nu} = 20\,\mathrm{ms}$.

? Estimate the RMS current through a kettle with a power of $2000\,\mathrm{W}$ at a mains voltage of $230\,\mathrm{V}$.
- About $0.1\,\mathrm{A}$.
~ This is $\dfrac{U}{P}$, a division the wrong way round. From $\bar P = U_{\mathrm{eff}} I_{\mathrm{eff}}$ it follows that $I_{\mathrm{eff}} = \dfrac{\bar P}{U_{\mathrm{eff}}}$.
+ About $9\,\mathrm{A}$.
- About $12\,\mathrm{A}$.
~ This is the peak current, not the RMS current. The power on the label is the average power, so dividing by $230\,\mathrm{V}$ gives you the RMS current directly.
- About $460\,000\,\mathrm{A}$.
~ You multiplied the power by the voltage, but you get the current by dividing the power by the voltage.
> $I_{\mathrm{eff}} = \dfrac{2000\,\mathrm{W}}{230\,\mathrm{V}} \approx 8.7\,\mathrm{A}$, so about $9\,\mathrm{A}$. This is why a kettle has a thicker cable than a phone charger.

? Why does the capacitor in an oscillating circuit charge up the opposite way round after discharging, instead of the current simply stopping?
- Because the capacitor repels the charge back.
~ An empty capacitor has no charge that could repel anything. The current is driven by something else.
+ Because the coil resists every change in current: when the current starts to fall, the induced voltage drives it onwards.
- Because current from the wall socket flows in the circuit.
~ The oscillating circuit is not connected to the mains. It oscillates on its own, with the energy that was in the capacitor at the start.
- Because energy is lost on discharging and the circuit has to replace it.
~ The energy is not lost: at the moment of discharge it is all in the magnetic field of the coil.
> On discharge, the current is greatest and the energy is in the magnetic field of the coil. As the current falls, a voltage is induced that maintains it, and this current charges the capacitor the opposite way round.

? An oscillating circuit oscillates at a natural frequency of $25\,\mathrm{kHz}$. We keep the coil but want to raise the frequency to $50\,\mathrm{kHz}$. How must we change the capacitance?
- We must double it.
~ A larger $C$ means slower discharging and a lower frequency. For a higher frequency $C$ must be smaller.
- We must reduce it to half.
~ The square root has been forgotten: half of $C$ raises the frequency only by a factor of $\sqrt{2} \approx 1.41$.
+ We must reduce it to a quarter.
- We must increase it four times.
~ The right factor, the wrong direction. The frequency is inversely proportional to $\sqrt{C}$.
> $\nu_0 \propto \dfrac{1}{\sqrt{C}}$. For $\nu_0$ to double, $\sqrt{C}$ must halve, so $C$ must be reduced to a quarter.

? We connect a small heating element for a cup first to a direct voltage of $12\,\mathrm{V}$ and then to an alternating voltage with a peak value of $12\,\mathrm{V}$. When does the water heat up faster?
- Equally fast, since the greatest voltage is $12\,\mathrm{V}$ in both cases.
~ With the alternating voltage, $12\,\mathrm{V}$ is reached only at the peak; most of the time the voltage is lower. You have to compare the RMS values.
+ With the direct voltage, about twice as fast.
- With the alternating voltage, because the current flows in both directions.
~ The direction of the current does not matter for heating; what counts is the power. With the alternating voltage it is lower on average.
- With the alternating voltage it does not heat up at all, because the average voltage is zero.
~ The average voltage really is zero, but the power is proportional to $U^2$ and is never negative.
> An alternating voltage with a peak value of $12\,\mathrm{V}$ has $U_{\mathrm{eff}} \approx 8.5\,\mathrm{V}$. The power is proportional to the square of the voltage, so the average power with the alternating voltage is half the power with a direct voltage of $12\,\mathrm{V}$.

? An oscillating circuit has a coil with $L = 2.0\,\mathrm{mH}$ and a capacitor with $C = 50\,\mathrm{nF}$. What is the natural frequency? Enter the result in kilohertz to one decimal place.
= 15.9 kHz | 0.1
~ 100 | You forgot $2\pi$: $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$.
~ 0.0628 | This is the period $t_0$ in milliseconds. The frequency is its reciprocal.
> $LC = 2.0\cdot10^{-3}\,\mathrm{H} \cdot 5.0\cdot10^{-8}\,\mathrm{F} = 1.0\cdot10^{-10}\,\mathrm{s^2}$, $\nu_0 = \dfrac{1}{2\pi \cdot 1.0\cdot10^{-5}\,\mathrm{s}} \approx 1.59\cdot10^{4}\,\mathrm{Hz} = 15.9\,\mathrm{kHz}$.

? The label of a hairdryer says $1150\,\mathrm{W}$, $230\,\mathrm{V}$. What is the peak current through the hairdryer? (To the nearest hundredth of an ampere.)
= 7.07 A | 0.02
~ 5 | This is the RMS current. The peak current is $\sqrt{2}$ times larger.
~ 3.54 | You divided the RMS current by $\sqrt{2}$. The peak current is larger than the RMS current: $I_0 = \sqrt{2}\, I_{\mathrm{eff}}$.
> $I_{\mathrm{eff}} = \dfrac{\bar P}{U_{\mathrm{eff}}} = \dfrac{1150\,\mathrm{W}}{230\,\mathrm{V}} = 5.0\,\mathrm{A}$, $I_0 = \sqrt{2} \cdot 5.0\,\mathrm{A} \approx 7.07\,\mathrm{A}$.

? The coil of a generator has $100$ turns with an area of $20\,\mathrm{cm^2}$ and rotates in a magnetic field with a flux density of $0.50\,\mathrm{T}$. It makes $3000$ revolutions per minute. What is the peak voltage? (To the nearest tenth of a volt.)
= 31.4 V | 0.3
~ 5 | You used the frequency for $\omega$. The angular frequency is $\omega = 2\pi\nu$.
~ 1885 | The $3000$ revolutions are per minute, not per second: $\nu = 50\,\mathrm{Hz}$.
> $\nu = \dfrac{3000}{60\,\mathrm{s}} = 50\,\mathrm{Hz}$, $\omega \approx 314\,\mathrm{s^{-1}}$, $S = 0.0020\,\mathrm{m^2}$. Then $U_0 = NSB\omega = 100 \cdot 0.0020 \cdot 0.50 \cdot 314\,\mathrm{V} \approx 31.4\,\mathrm{V}$.

? We double the current through a coil without an iron core. What happens to its inductance and to the energy of its magnetic field?
- The inductance doubles, and so does the energy.
~ Inductance is a property of the coil. The flux doubles together with the current, so the ratio $\dfrac{\Phi}{I}$ stays the same.
+ The inductance stays the same, the energy becomes four times larger.
- The inductance stays the same, the energy doubles.
~ The energy is proportional to the square of the current: $W_{\mathrm{m}} = \dfrac{LI^2}{2}$.
- The inductance halves, the energy stays the same.
~ $L = \dfrac{\Phi}{I}$ does not mean that a larger current reduces $L$: with a larger current, the flux grows too.
> The flux is proportional to the current, so $L = \dfrac{\Phi}{I}$ is constant. With twice the current, the energy $W_{\mathrm{m}} = \dfrac{LI^2}{2}$ becomes $2^2 = 4$ times larger.

? A current of $3.0\,\mathrm{A}$ flows through a coil with an inductance of $0.20\,\mathrm{H}$. How much energy is stored in its magnetic field?
= 0.90 J | 0.01
~ 0.3 | You have to square the current: $W_{\mathrm{m}} = \dfrac{LI^2}{2}$.
~ 1.8 | You forgot to divide by $2$.
> $W_{\mathrm{m}} = \dfrac{LI^2}{2} = \dfrac{0.20\,\mathrm{H} \cdot (3.0\,\mathrm{A})^2}{2} = 0.90\,\mathrm{J}$.

:::simboli
U | instantaneous voltage | U = U_0 \sin(\omega t) | V
U_0 | peak voltage | U_0 = \sqrt{2}\, U_{\mathrm{eff}} | V | the greatest value of the voltage
\omega | angular frequency | \omega = 2\pi\nu | s^{-1}
\nu | frequency | \nu = \frac{1}{t_0} | Hz | number of oscillations per second
t | time | | s
t_0 | period | t_0 = \frac{1}{\nu} | s | duration of one oscillation; in an oscillating circuit $2\pi\sqrt{LC}$
I | instantaneous current | I = I_0 \sin(\omega t) | A
I_0 | peak current | I_0 = \frac{U_0}{R} | A
R | resistance | R = \frac{U_{\mathrm{eff}}}{I_{\mathrm{eff}}} | Ω
P | instantaneous power | P = U I | W
P_0 | greatest power | P_0 = U_0 I_0 | W
\bar P | average power | \bar P = U_{\mathrm{eff}} I_{\mathrm{eff}} | W | the power on the label of a device
U_{\mathrm{eff}} | RMS voltage | U_{\mathrm{eff}} = \frac{U_0}{\sqrt{2}} | V | $230\,\mathrm{V}$ in the mains
I_{\mathrm{eff}} | RMS current | I_{\mathrm{eff}} = \frac{I_0}{\sqrt{2}} | A
L | inductance of the coil | L = \frac{\Phi}{I} | H | $1\,\mathrm{H} = 1\,\mathrm{Vs/A}$
N | number of turns | | –
S | area of a turn | | m^2
B | magnetic flux density | | T
\Phi | magnetic flux through all the turns | \Phi = L I | Vs | $\Phi = N\Phi_1$
\Phi_1 | flux through one turn | \Phi_1 = BS\cos\omega t | Vs | in the generator
U_i | induced voltage | U_i = \omega S B \sin\omega t | V | in one turn of the generator (formula sheet); self-induction: $U_i = -L\frac{\Delta I}{\Delta t}$
\Delta I, \Delta t | change in current, time of the change | | A, s
C | capacitance of the capacitor | C = \frac{1}{4\pi^2 \nu_0^2 L} | F
\nu_0 | natural frequency | \nu_0 = \frac{1}{2\pi\sqrt{LC}} | Hz
x | any angle | | | variable in the identity
q | charge on the capacitor | q = q_0\cos(\omega t) | As
q_0 | greatest charge | | As
W_{\mathrm{e}} | electrical energy of the capacitor | W_{\mathrm{e}} = \frac{q^2}{2C} | J
W_{\mathrm{m}} | magnetic energy of the coil | W_{\mathrm{m}} = \frac{L I^2}{2} | J
:::
