---
izvirnik: 6ac95b30293d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In an electrolysis plant you are measuring the temperature of the bath. The sensor gives a small, slowly changing voltage, and mains-powered equipment nearby adds a $50\,\mathrm{Hz}$ disturbance to it. Between the sensor and the meter you connect a resistor and a capacitor. The disturbance falls to $0.71$ of its previous value. That is not enough, so straight after the first filter you connect another, completely identical one.

How much of the disturbance is left? Guess before you read on.

The tempting calculation is $0.71 \cdot 0.71 = 0.50$. The measurement shows $0.33$. There is nothing wrong with the filters, or with the meter. What is wrong is the multiplication. (The scene is made up, the ratios are calculated.) You will work out why in Example 4. All you need is Kirchhoff's laws, Thévenin's theorem and one complex number for each element.

## Razlaga

### Find the pattern

A current $i(t) = i_0\cos\omega t$, with $\omega = 2\pi f$, flows through an element. In all the cases below the voltage is again a cosine with the *same* frequency. Only the ratio of the amplitudes $u_0/i_0$ and the phase shift change.

| $f$ | $1.0\,\mathrm{\mu F}$ | $10\,\mathrm{mH}$ |
|---|---|---|
| $50\,\mathrm{Hz}$ | $3183\,\Omega$ | $3.14\,\Omega$ |
| $500\,\mathrm{Hz}$ | $318\,\Omega$ | $31.4\,\Omega$ |
| $5\,\mathrm{kHz}$ | $31.8\,\Omega$ | $314\,\Omega$ |
| voltage relative to current | $-90^\circ$ | $+90^\circ$ |

The values are calculated for ideal elements. For the capacitor the *product* of the ratio and the frequency is constant, for the coil their *quotient*. The phase shift does not change with frequency. Both follow from a single property: the derivative of a cosine is a cosine multiplied by $\omega$ and shifted by a quarter of a period. We are looking for a notation in which both changes are one single multiplication.

### Complex amplitude

**Convention.** Throughout this lesson we write the time dependence as $\mathrm e^{+\mathrm j\omega t}$, $\mathrm j^2 = -1$. The phase $\varphi$ in $\cos(\omega t + \varphi)$ is positive if the signal *leads*. The amplitude is the peak of the oscillation, not the RMS value.

**Definition.** The signal $x(t) = x_0\cos(\omega t + \varphi)$ has the **complex amplitude** (phasor) $X = x_0\,\mathrm e^{\mathrm j\varphi}$, so that

$$x(t) = \operatorname{Re}\left(X\,\mathrm e^{\mathrm j\omega t}\right)$$

The length of the phasor is the amplitude, its angle is the phase. Differentiation with respect to time means multiplying $X$ by $\mathrm j\omega$: the length is multiplied by $\omega$ and the phasor turns through $+90^\circ$.

**Theorem.** In a linear circuit with constant elements, let all the sources oscillate with the same $\omega$ and let the natural response of the circuit (without sources) die away. After a long time all the voltages and currents oscillate with $\omega$, and their complex amplitudes satisfy the same circuit equations in which $\frac{\mathrm d}{\mathrm dt}$ is replaced by $\mathrm j\omega$.

**Proof.** The circuit equations are linear with real coefficients. So instead of $x_0\cos(\omega t + \varphi)$ we may calculate with the complex source $X\,\mathrm e^{\mathrm j\omega t}$: the real part of the solution is the solution for the real part of the source. The trial solution $X\,\mathrm e^{\mathrm j\omega t}$ leaves a common factor $\mathrm e^{\mathrm j\omega t}$ in every term; we cancel it, and algebraic equations remain. They have exactly one solution: if a nonzero amplitude solved them without sources, the circuit would oscillate by itself as $\mathrm e^{\mathrm j\omega t}$ and the natural response would not die away. Any other solution differs by a natural response, and this dies away. $\blacksquare$

The natural response of an RC circuit dies away as $\mathrm e^{-t/\tau}$. So “after a long time” means after several $\tau$ from the previous lesson.

For *products* the notation fails, because the real part of a product is not the product of the real parts. The average power is not the real part of $UI$ but

$$\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$$

The asterisk means the complex conjugate. The derivation is in Task 3, and active and reactive power are in the lesson *Power in AC circuits*.

### Impedance

**Definition.** The **impedance** of an element is the ratio of the complex amplitudes of the voltage and the current:

$$Z = \frac{U}{I}$$

$|Z|$ is the ratio of the amplitudes, and $\arg Z = \varphi_u - \varphi_i$ is the angle by which the voltage leads the current. From $u = Ri$, $i = C\dot u$ and $u = L\dot i$ we get

$$Z_R = R, \qquad Z_C = \frac{1}{\mathrm j\omega C} = -\frac{\mathrm j}{\omega C}, \qquad Z_L = \mathrm j\omega L$$

This is the whole table from the beginning in three expressions. The complex amplitudes satisfy Kirchhoff's laws, so all the rules for resistors hold: we add impedances in series, we add the reciprocals in parallel, and a divider is a divider. Thévenin's theorem holds too, with $U_\mathrm{Th}$ and $Z_\mathrm{Th}$ at the given frequency, provided that at this frequency and for every load current the circuit has exactly one solution.

*Preizkus:* $R = 100\,\Omega$ in series with a capacitor that has $Z_C = -100\,\mathrm j\,\Omega$ at the given $\omega$? $Z = 100 - 100\,\mathrm j$, $|Z| \approx 141\,\Omega$, and the voltage lags the current by $45^\circ$.

:::premisli
We connect an alternating voltage with an amplitude of $5\,\mathrm V$ to two elements in series. We measure an amplitude of $3\,\mathrm V$ across the first and $4\,\mathrm V$ across the second. What can you say about them? Could both be capacitors?
---
The phasors have lengths $3$ and $4$ and their sum has length $5$, so they are at right angles. Examples are a resistor and a capacitor, or a resistor and a coil. Two ideal capacitors have voltages in phase, and the amplitudes would give $7\,\mathrm V$. The measurement tells us only that the angle between the phasors is $90^\circ$, not what is in the boxes.
:::

### A filter is a divider with impedances

**Definition.** The **transfer function** of a circuit is the ratio of the complex amplitudes of the output and the input, $H(\omega) = U_2/U_1$. $|H|$ tells us what fraction of the amplitude gets through, $\arg H$ by how much the output leads the input; a negative angle means a lag.

A resistor and a capacitor in series, $\tau = RC$. Across the capacitor we get a **low-pass** filter, across the resistor a **high-pass** filter:

$$H_n = \frac{Z_C}{R + Z_C} = \frac{1}{1 + \mathrm j\omega\tau}$$

$$H_v = \frac{R}{R + Z_C} = \frac{\mathrm j\omega\tau}{1 + \mathrm j\omega\tau}$$

$$|H_n| = \frac{1}{\sqrt{1 + \omega^2\tau^2}}, \qquad \arg H_n = -\arctan\omega\tau$$

**Definition.** The **cut-off frequency** of a first-order filter is the one at which $|H| = 1/\sqrt 2$ of the maximum value:

$$\omega_m = \frac{1}{\tau}, \qquad f_m = \frac{1}{2\pi\tau}$$

:::risba graf
opis: Magnitude of the transfer function against omega tau; the horizontal axis is logarithmic from 0.01 to 100. The low-pass filter, solid line, is 1 at low frequencies and falls towards 0. The high-pass filter, dashed, is its mirror image. They cross at omega tau equal to 1 and a value of 0.71.
x: -2 .. 2 | 1 | ωτ
y: 0 .. 1,1 | 0,2 | amplitude ratio
oznake: ne
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakay: 0 | 0
oznakay: 0,5 | 0,5
oznakay: 1 | 1
f: 1/sqrt(1 + 10^(2*x)) | modra debelo
f: 10^x/sqrt(1 + 10^(2*x)) | oranžna črtkano
točka: 0; 0,707 | 0,71 | desno
podnapis: Solid: low-pass filter, dashed: high-pass filter
:::

The transition is gradual. Ten times above the cut-off frequency a low-pass filter still lets through a tenth of the amplitude; far above it $|H| \approx \frac{1}{\omega\tau}$. We often use decibels, $20\log_{10}|H|$; the factor $\frac{1}{\sqrt 2}$ is approximately $-3\,\mathrm{dB}$. How this leads to the Bode plot is explained in the lesson *Frequency response*.

So the same time constant determines the response to switching *and* the cut-off frequency. A filter that averages out fast disturbances is therefore also slow: we pay for stronger smoothing at a given frequency with a longer wait.

### When may we multiply filters?

We connect a load $Z_b$ to the output of a filter. By Thévenin's theorem the filter is a source $H_nU_1$ with an internal impedance $Z_\mathrm{Th}$, which is the parallel combination of $R$ and $Z_C$. So

$$H = H_n\,\frac{Z_b}{Z_\mathrm{Th} + Z_b}, \qquad Z_\mathrm{Th} = \frac{R}{1 + \mathrm j\omega\tau}$$

We may (approximately) multiply the transfer functions $H_1H_2$ only if the input impedance of the second stage is much larger than the output impedance of the first. In the puzzle they are of the same order of magnitude. Two common solutions are a second stage with a much larger $R$ and a smaller $C$, or an amplifier in between with a large input impedance.

Let us return to the puzzle. A single filter lets through $0.71$ of the amplitude. In the sketch the first one works alone at the start, and then we connect the second one to it. Before each experiment predict the result:

- The filters are identical and $0.33$ is left at the output. What is the amplitude *between* the filters then?
- In the second stage we increase $R$ by a factor of $k$ and reduce $C$ by a factor of $k$, so its impedance is $k$ times larger. How large must $k$ be for the output, when rounded, to reach $0.50$?
- Between identical filters we insert an amplifier with a gain of $1$. How much is left at the output?

:::skica dva-filtra/filtra
opis: Interactive sketch. Two RC filters in a row at omega RC equal to 1; the graph shows eight periods of the input, of the voltage between the filters and of the output. The first filter alone lets through 0.71 of the amplitude. When we connect an identical one to it, the voltage between them falls to 0.47, and 0.33 rather than 0.50 is left at the output. The student increases the impedance of the second stage: at ten times the impedance the output is 0.48, at fifty times it rounds to 0.50. With an ideal amplifier in between the output is 0.50.
:::

### Resonance: a narrow filter

Let us connect $L$, $C$ and $R$ in series and take the output across the resistor. The coil's $\mathrm j\omega L$ and the capacitor's $-\frac{\mathrm j}{\omega C}$ have opposite signs and cancel at one frequency:

$$\omega_0 = \frac{1}{\sqrt{LC}}$$

With the notation $Q = \frac{\omega_0L}{R}$ (**quality factor**) we have

$$H = \frac{R}{R + \mathrm j\left(\omega L - \frac{1}{\omega C}\right)} = \frac{1}{1 + \mathrm jQ\left(\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega}\right)}$$

:::risba graf
opis: Magnitude of the transfer function of a series circuit against the ratio of the frequency to the resonant frequency, for a quality factor of {q}. The peak with a value of 1 is at the ratio 1. The horizontal line is at 0.71; the curve is above it in a band about {1/q:.2} wide.
x: 0,5 .. 1,5 | 0,25 | ω/ω₀
y: 0 .. 1,1 | 0,2 | amplitude ratio
drsnik: q | 2 .. 50 | 2 | 10 | quality factor Q
črta: 0,5; 0,707 -> 1,5; 0,707 | siva črtkano
f: 1/sqrt(1 + q^2*(x - 1/x)^2) | modra debelo
podnapis: Quality factor Q = {q}, relative width 1/Q = {1/q:.2}
:::

Between the frequencies at which $|H| = \frac{1}{\sqrt 2}$ there is a band of width

$$\Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$$

The proof and the voltages across the elements (at resonance $Q$ times the input voltage) are in the lesson *Resonance*. A physicist is interested in something else as well: how the same circuit behaves when we switch off the source. For $Q > \frac{1}{2}$ the equation $L\ddot q + R\dot q + \frac{q}{C} = 0$ for the charge $q$ has solutions that oscillate and decay as $\mathrm e^{-Rt/(2L)}$. The energy is proportional to the square of the amplitude. So if we look at its average over one oscillation, for large $Q$ it decays as $\mathrm e^{-t/\tau_E}$ with the time

$$\tau_E = \frac{L}{R}, \qquad \Delta\omega\,\tau_E = 1$$

Note which time this is: the *amplitude* decays as $\mathrm e^{-t/(2\tau_E)}$, that is, with a time $2L/R$ twice as long. For the amplitude the product with the width is $2$, not $1$.

A narrow line means long ringing. So you can measure $Q$ in two ways: from the width of the curve or from the decay after switching off. You meet the same relation between width and lifetime in the natural width of spectral lines.

:::premisli
A very narrow resonant filter is tuned to the frequency of a signal. We switch the signal on. Why must you not read off the output amplitude immediately? Is the filter badly made?
---
A narrow band $\Delta\omega$ means a large $Q$ and therefore a long decay, $\tau_E = 1/\Delta\omega$. When we switch on, too, the oscillation first has to build up, and its amplitude does so with the time constant $2\tau_E$. Until several such times have passed, the output does not show the steady value. This is not a flaw of the elements, as it holds for every such circuit.
:::

## Rešeni primeri

The data in the examples are made up but plausible.

### Example 1 (easier): remove the DC part

A vibration sensor on a pump gives a constant $12\,\mathrm V$, with a signal of amplitude $20\,\mathrm{mV}$ and frequency $5.0\,\mathrm{Hz}$ superimposed on it. We connect it through a capacitor of $1.0\,\mathrm{\mu F}$ to an input with a resistance of $10\,\mathrm{k\Omega}$. What are the amplitude and the phase at the input? And what if the input resistance is $1.0\,\mathrm{M\Omega}$?

**Podatki:** $C = 1.0\,\mathrm{\mu F}$, $R = 10\,\mathrm{k\Omega}$ or $1.0\,\mathrm{M\Omega}$, $f = 5.0\,\mathrm{Hz}$, $u_1 = 20\,\mathrm{mV}$
**Iščemo:** the amplitude $u_2$ and the phase

:::formula
$H_v = \dfrac{\mathrm j\omega\tau}{1 + \mathrm j\omega\tau}$, $\quad |H_v| = \dfrac{\omega\tau}{\sqrt{1 + \omega^2\tau^2}}$, $\quad \arg H_v = 90^\circ - \arctan\omega\tau$
:::

**Rešitev:**

1. The output is across the resistor, so this is a high-pass filter. The constant part has $\omega = 0$ and does not get through.
2. $\omega\tau = 2\pi \cdot 5.0 \cdot 0.010 \approx 0.314$.
3. $|H_v| = \dfrac{0.314}{\sqrt{1 + 0.314^2}} \approx 0.300$, so the amplitude is $20 \cdot 0.300 = 6.0$ (in $\mathrm{mV}$).
4. The phase is $90^\circ - 17.4^\circ \approx 72.6^\circ$: the output leads.
5. For $1.0\,\mathrm{M\Omega}$ we have $\omega\tau \approx 31.4$ and $|H_v| \approx 0.9995$.
6. Answer: $6.0\,\mathrm{mV}$, the output leads by $73^\circ$; with the larger input resistance the signal stays almost unchanged. The same capacitor is suitable with one meter and not with the other.

### Example 2: a 50 Hz disturbance and the price of smoothing

A filter with $R = 10\,\mathrm{k\Omega}$ should reduce the amplitude of a $50\,\mathrm{Hz}$ disturbance to one hundredth. (a) Find $C$. (b) How long after a jump in temperature must you wait for the reading to be off by less than $1\,\%$ of the jump? Let the sensor itself be much faster. (c) The meter has an input resistance of $100\,\mathrm{k\Omega}$. What changes for a constant signal, and what at $50\,\mathrm{Hz}$?

**Podatki:** $R = 10\,\mathrm{k\Omega}$, $f = 50\,\mathrm{Hz}$, $|H_n| = 0.010$, $R_b = 100\,\mathrm{k\Omega}$
**Iščemo:** $C$, the waiting time, $|H|$ with the load

:::formula
$|H_n| = \dfrac{1}{\sqrt{1 + \omega^2\tau^2}}$, $\quad$ with the load $\tau_b = \dfrac{RR_b}{R + R_b}\,C$
:::

**Rešitev:**

1. (a) $\omega\tau = \sqrt{100^2 - 1} \approx 100$, so $\tau = \dfrac{100}{2\pi \cdot 50} \approx 0.318$ (in $\mathrm s$) and $C = \dfrac{0.318}{10^4} \approx 3.2 \cdot 10^{-5}$ (in $\mathrm F$).
2. (b) $t = \tau\ln 100 = 0.318 \cdot 4.605 \approx 1.47$ (in $\mathrm s$).
3. (c) For a constant signal the capacitor is an open circuit and a divider remains: $\dfrac{100}{110} \approx 0.909$.
4. At $50\,\mathrm{Hz}$ we have $H = \dfrac{1}{1 + \frac{R}{R_b} + \mathrm j\omega RC}$, so $|H| = \dfrac{1}{\sqrt{1.1^2 + 100^2}} \approx 0.0100$.
5. Answer: $32\,\mathrm{\mu F}$ and approximately $1.5\,\mathrm s$. The meter reduces the temperature signal by $9\,\%$ but hardly changes the disturbance, because at $50\,\mathrm{Hz}$ the current already flows through the capacitor anyway. So the signal-to-disturbance ratio gets worse.

### Example 3 (exam level): what is in the coil

An inductive position sensor is a coil. In series with it we connect a known resistor $R_0 = 100\,\Omega$ and a source with an amplitude of $5.00\,\mathrm V$ at $1000\,\mathrm{Hz}$. Across $R_0$ the amplitude is $2.00\,\mathrm V$, and the voltage lags the source by $53.13^\circ$. (a) Find the resistance $R_L$ and the inductance $L$ of the coil. (b) What series capacitor puts the resonance at $1000\,\mathrm{Hz}$? (c) What are the amplitudes of the current and of the capacitor voltage there? (d) How wide is the resonance? (e) An aluminium part in front of the sensor reduces $L$ by $2\,\%$ (assume that $R_L$ does not change). What happens to the phase of the current at $1000\,\mathrm{Hz}$?

**Podatki:** $R_0 = 100\,\Omega$, source $5.00\,\mathrm V$, across the resistor $2.00\,\mathrm V$, lag $53.13^\circ$, $f = 1000\,\mathrm{Hz}$
**Iščemo:** $R_L$, $L$, $C$, the current and the voltage at resonance, $\Delta f$, the change of phase

:::formula
$Z = \dfrac{U}{I} = R_0 + R_L + \mathrm j\omega L$, $\quad \omega_0 = \dfrac{1}{\sqrt{LC}}$, $\quad \Delta f = \dfrac{R}{2\pi L}$, where $R = R_0 + R_L$
:::

**Rešitev:**

1. (a) The amplitude of the current is $\dfrac{2.00}{100} = 0.0200$ (in $\mathrm A$), so $|Z| = \dfrac{5.00}{0.0200} = 250$ (in $\Omega$). The current lags, so the source voltage leads the current: $\arg Z = +53.13^\circ$.
2. $\operatorname{Re}Z = 250 \cdot 0.600 = 150$ and $\operatorname{Im}Z = 250 \cdot 0.800 = 200$ (in $\Omega$). So $R_L = 150 - 100 = 50$ (in $\Omega$) and $L = \dfrac{200}{2\pi \cdot 1000} \approx 0.0318$ (in $\mathrm H$).
3. (b) The capacitor has to cancel $+200\,\mathrm j\,\Omega$: $C = \dfrac{1}{2\pi \cdot 1000 \cdot 200} \approx 7.96 \cdot 10^{-7}$ (in $\mathrm F$).
4. (c) $150\,\Omega$ remains: the current is $\dfrac{5.00}{150} \approx 0.0333$ (in $\mathrm A$), and across the capacitor we have $0.0333 \cdot 200 \approx 6.67$ (in $\mathrm V$), more than across the source.
5. (d) $Q = \dfrac{200}{150} \approx 1.33$ and $\Delta f = \dfrac{1000}{1.33} \approx 750$ (in $\mathrm{Hz}$).
6. (e) The reactance of the coil falls to $196\,\Omega$, so $Z = 150 - 4\,\mathrm j$ (in $\Omega$). The current leads by $\arctan\dfrac{4}{150} \approx 1.5^\circ$; before, it was in phase with the source.
7. Answer: $50\,\Omega$ and $31.8\,\mathrm{mH}$; $0.80\,\mathrm{\mu F}$; $33\,\mathrm{mA}$ and $6.7\,\mathrm V$; $750\,\mathrm{Hz}$; the phase shifts from $0^\circ$ to $+1.5^\circ$. The amplitude of the current changes by only $0.04\,\%$. At resonance the phase is much more sensitive than the amplitude.

### Example 4: your turn – the puzzle from the beginning

Two identical RC filters are connected one after the other, without an amplifier in between. At the frequency of the disturbance $\omega RC = 1$. You already know the measured ratio $0.33$. Now calculate it.

**Podatki:** $\omega RC = 1$, so $Z_C = -\mathrm jR$ in both stages
**Iščemo:** $|H|$ of both stages together

:::formula
$H = \dfrac{Z_p}{R + Z_p} \cdot \dfrac{Z_C}{R + Z_C}$, where $Z_p$ is the parallel combination of the first capacitor and the input of the second stage
:::

**Rešitev:**

1. The input of the second stage is $R + Z_C = R(1 - \mathrm j)$. The first capacitor $-\mathrm jR$ is in parallel with it:
   $$Z_p = R\,\frac{-\mathrm j(1 - \mathrm j)}{1 - 2\mathrm j} = R\,\frac{1 - 3\mathrm j}{5}$$
2. Voltage across the first capacitor relative to the input: $\dfrac{1 - 3\mathrm j}{6 - 3\mathrm j} = \dfrac{1 - \mathrm j}{3}$. Its magnitude is $0.47$, not $0.71$: the second stage has loaded the first.
3. Continue on your own: multiply by the second stage.

:::premisli
At $\omega RC = 1$ the first of two identical RC stages lets through $\frac{1 - \mathrm j}{3}$ of the input amplitude when the second is connected. What fraction reaches the output of the second, and with what phase? How much would it be with an amplifier in between that does not load the first stage and has a gain of $1$?
---
The second stage contributes $\frac{1}{1 + \mathrm j} = \frac{1 - \mathrm j}{2}$. Together this is $\frac{(1 - \mathrm j)^2}{6} = -\frac{\mathrm j}{3}$: a third of the amplitude, a lag of $90^\circ$. With the amplifier it would be $\left(\frac{1 - \mathrm j}{2}\right)^2 = -\frac{\mathrm j}{2}$, that is a half with the same lag.
:::

## Pogoste napake

- **Adding amplitudes.** $|U_1 + U_2|$ is not $|U_1| + |U_2|$ unless the voltages are in phase. Add the complex amplitudes and take the absolute value at the end.
- **Multiplying the transfer functions of connected stages.** This holds only if the second does not load the first.
- **“A filter lets everything through up to the cut-off frequency and nothing above it.”** At the cut-off frequency the amplitude is already $0.71$, and ten times higher it is still $0.10$.
- **Sign of the phase.** With $\mathrm e^{+\mathrm j\omega t}$ we have $Z_C = -\frac{\mathrm j}{\omega C}$. In a book that uses $\mathrm e^{-\mathrm i\omega t}$ the sign is opposite. Do not mix conventions.
- **Phasors for power or for different frequencies.** You must not take a product of amplitudes as the power, and you must not combine phasors with different $\omega$ into one.

## Povzetek

- $x(t) = \operatorname{Re}(X\mathrm e^{\mathrm j\omega t})$; the time derivative is multiplication by $\mathrm j\omega$. A positive phase means leading.
- **Impedances:** $R$, $\mathrm j\omega L$, $\frac{1}{\mathrm j\omega C}$. Kirchhoff's laws, the voltage divider rule and Thévenin's theorem hold for them.
- **RC filter:** cut-off frequency

$$\omega_m = \frac{1}{RC}$$

- **Loading:** we multiply stages only if the input impedance of the next one is large.
- **Series resonance:**

$$\omega_0 = \frac{1}{\sqrt{LC}}, \qquad \Delta\omega = \frac{\omega_0}{Q} = \frac{R}{L}$$

- A narrow band means a long response: $\Delta\omega\,\tau_E = 1$.

## Za izpit

You must be able to state:

- the definition of the complex amplitude with the sign convention, and the theorem on replacing the derivative by $\mathrm j\omega$, with its conditions;
- the impedances of the three elements with their derivation;
- the transfer functions of both RC filters, the cut-off frequency and the behaviour far from it;
- the effect of a load on a filter;
- $H$ of a series circuit, the meaning of $Q$ and the relation between width and decay.

### Task 1

During vapour deposition the thickness of the layer is monitored by an oscillating quartz crystal plate. In this task we describe it near resonance by a model: a series circuit $L = 40\,\mathrm{mH}$, $C = 25\,\mathrm{fF}$, $R = 20\,\Omega$ and, in parallel with it, the capacitance of the electrodes $C_0 = 5.0\,\mathrm{pF}$. (a) Calculate $\omega_0$, $f_0$, $Q$ and the width $\Delta f$ of the series circuit. (b) How long does the energy of the oscillation take to decay? (c) At what frequency above $f_0$ do the reactance of the coil and the *combined* effect of both capacitors cancel (parallel resonance)? Neglect $R$. (d) Assume that the layer covers the plate evenly, moves with it as a rigid body and is much lighter than the plate. In the model it then acts as if the plate had become slightly thicker: the relative decrease of $f_0$ equals the relative increase of the mass per unit area, which is $88\,\mathrm{mg/cm^2}$ at the start. What mass of the layer lowers the frequency by $500\,\mathrm{Hz}$? How thick is a layer with a density of $10\,\mathrm{g/cm^3}$? (All the data are made up.)

**Rešitev:**

1. (a) $LC = 0.040 \cdot 25 \cdot 10^{-15} = 1.0 \cdot 10^{-15}$ (in $\mathrm{s^2}$), so $\omega_0 \approx 3.162 \cdot 10^7$ (in $\mathrm{s^{-1}}$) and $f_0 \approx 5.033\,\mathrm{MHz}$.
2. $Q = \dfrac{3.162 \cdot 10^7 \cdot 0.040}{20} \approx 6.3 \cdot 10^4$, $\Delta f = \dfrac{R}{2\pi L} = \dfrac{20}{2\pi \cdot 0.040} \approx 79.6$ (in $\mathrm{Hz}$).
3. (b) $\tau_E = \dfrac{0.040}{20} = 2.0 \cdot 10^{-3}$ (in $\mathrm s$), which is $6.3 \cdot 10^4$ radians of oscillation.
4. (c) Around the loop $L$, $C$, $C_0$ the capacitors are in series: $\frac{1}{C'} = \frac{1}{C} + \frac{1}{C_0}$. So
   $$f_p = f_0\sqrt{1 + \frac{C}{C_0}} \approx f_0\left(1 + \frac{0.025}{2 \cdot 5.0}\right)$$
   The difference is $5.033 \cdot 10^6 \cdot 0.0025 \approx 1.26 \cdot 10^4$ (in $\mathrm{Hz}$).
5. (d) The relative change is $\dfrac{500}{5.033 \cdot 10^6} \approx 9.93 \cdot 10^{-5}$. Mass of the layer: $88 \cdot 9.93 \cdot 10^{-5} \approx 8.7 \cdot 10^{-3}$ (in $\mathrm{mg/cm^2}$).
6. Thickness: $\dfrac{8.7 \cdot 10^{-6}}{10} = 8.7 \cdot 10^{-7}$ (in $\mathrm{cm}$), which is $8.7\,\mathrm{nm}$.
7. Answer: $5.033\,\mathrm{MHz}$, $Q \approx 63\,000$, $80\,\mathrm{Hz}$; $2.0\,\mathrm{ms}$; $12.6\,\mathrm{kHz}$ above $f_0$; $8.7\,\mathrm{\mu g/cm^2}$, that is $8.7\,\mathrm{nm}$. A shift of $500\,\mathrm{Hz}$ is six widths of the resonance, so we see it easily.

### Task 2

We connect a resistor $R$ and a capacitor $C$ in series, followed by a parallel combination of the same $R$ and $C$, across which the output is taken. (a) Derive $H(\omega)$. (b) At what frequency is $|H|$ greatest, how large is it, and what is the phase then? (c) Find the cut-off frequencies, at which $|H|$ falls to $\frac{1}{\sqrt 2}$ of its maximum, and $Q$, if we define it as $\omega_0/\Delta\omega$. (d) Calculate everything for $R = 10\,\mathrm{k\Omega}$, $C = 3.3\,\mathrm{nF}$.

**Rešitev:**

1. (a) Let $y = \omega RC$. The series part is $Z_1 = R\left(1 + \frac{1}{\mathrm jy}\right)$ and the parallel part $Z_2 = \frac{R}{1 + \mathrm jy}$.
2. $H = \frac{Z_2}{Z_1 + Z_2} = \frac{1}{1 + Z_1/Z_2}$ and $\frac{Z_1}{Z_2} = \left(1 + \frac{1}{\mathrm jy}\right)(1 + \mathrm jy) = 2 + \mathrm j\left(y - \frac{1}{y}\right)$. So
   $$H = \frac{1}{3 + \mathrm j\left(y - \frac{1}{y}\right)}$$
3. (b) The denominator has the smallest magnitude when the imaginary part is zero: $y = 1$, $\omega_0 = \frac{1}{RC}$. There $H = \frac{1}{3}$ and the phase is $0$.
4. (c) The condition is $\left|y - \frac{1}{y}\right| = 3$. The positive solutions of the equations $y^2 \pm 3y - 1 = 0$ are
   $$y_{1{,}2} = \frac{\sqrt{13} \mp 3}{2} \approx 0.303,\ 3.303$$
   The difference is $3$, so $\Delta\omega = \frac{3}{RC}$ and $Q = \frac{1}{3}$.
5. (d) $f_0 = \dfrac{1}{2\pi \cdot 10^4 \cdot 3.3 \cdot 10^{-9}} \approx 4823$ (in $\mathrm{Hz}$); cut-off frequencies $4823 \cdot 0.303 \approx 1.46 \cdot 10^3$ and $4823 \cdot 3.303 \approx 1.59 \cdot 10^4$ (in $\mathrm{Hz}$).
6. Answer: a band-pass filter without a coil, with a peak of $\frac{1}{3}$ at $4.8\,\mathrm{kHz}$, from $1.5$ to $15.9\,\mathrm{kHz}$. The band is very wide; we get a narrow one, for example, with a coil, a mechanical oscillator or an amplifier.

### Task 3

a) Derive the impedance of a capacitor and say for which convention it holds. b) Derive $\bar P = \frac{1}{2}\operatorname{Re}(UI^*)$ and show that it is zero for a capacitor. c) Decide, with reasons, whether this is true: “If at a given frequency we replace a whole circuit by one impedance $Z = 50 + 50\,\mathrm j\,\Omega$, it is a resistor of $50\,\Omega$ in series with a coil.”

**Rešitev:**

1. a) $i = C\dot u$. With $u = \operatorname{Re}(U\mathrm e^{\mathrm j\omega t})$ we have $i = \operatorname{Re}(\mathrm j\omega CU\mathrm e^{\mathrm j\omega t})$, so $I = \mathrm j\omega CU$ and $Z_C = \frac{1}{\mathrm j\omega C}$. This holds for $\mathrm e^{+\mathrm j\omega t}$; for $\mathrm e^{-\mathrm i\omega t}$ we have $Z_C = \frac{\mathrm i}{\omega C}$.
2. b) Let us write $u = \frac{1}{2}(U\mathrm e^{\mathrm j\omega t} + U^*\mathrm e^{-\mathrm j\omega t})$, and $i$ in the same way. The product $ui$ contains terms with $\mathrm e^{\pm2\mathrm j\omega t}$, whose average over a period is zero, and the constant term $\frac{1}{4}(UI^* + U^*I) = \frac{1}{2}\operatorname{Re}(UI^*)$.
3. For a capacitor $UI^* = U\,(\mathrm j\omega CU)^* = -\mathrm j\omega C|U|^2$, a purely imaginary number, so $\bar P = 0$.
4. c) Not necessarily. $Z$ gives only the ratio at *this* frequency. The parallel combination of a resistor of $100\,\Omega$ and a coil with $\omega L = 100\,\Omega$ has the same value: $\frac{100 \cdot 100\,\mathrm j}{100 + 100\,\mathrm j} = 50 + 50\,\mathrm j$. We can tell the two circuits apart by a measurement at another frequency: for $\omega \to 0$ the first tends to $50\,\Omega$, the second to $0$.

## Drugače: Korak za korakom s številkami

A filter with $R = 1.0\,\mathrm{k\Omega}$ and $C = 100\,\mathrm{nF}$, input $10\cos\omega t$ in volts, $\omega = 2.0 \cdot 10^4\,\mathrm{s^{-1}}$.

1. Impedance of the capacitor: $\dfrac{1}{\omega C} = \dfrac{1}{2.0 \cdot 10^4 \cdot 10^{-7}} = 500$, so $Z_C = -500\,\mathrm j\,\Omega$.
2. Total impedance: $Z = 1000 - 500\,\mathrm j$ (in $\Omega$).
3. Current: $I = \dfrac{10}{1000 - 500\,\mathrm j}$. We multiply the numerator and the denominator by $1000 + 500\,\mathrm j$; the denominator is $1000^2 + 500^2 = 1\,250\,000$. We get $I = 8 + 4\,\mathrm j$ (in $\mathrm{mA}$).
4. Voltage across the resistor: $U_R = 8 + 4\,\mathrm j$ (in $\mathrm V$).
5. Voltage across the capacitor: $-500\,\mathrm j \cdot (8 + 4\,\mathrm j)\,\mathrm{mA}$, so $U_C = 2 - 4\,\mathrm j$ (in $\mathrm V$).
6. Check: $U_R + U_C = 10$. Kirchhoff's law holds.
7. Amplitudes: $|U_R| = \sqrt{80} \approx 8.94$ and $|U_C| = \sqrt{20} \approx 4.47$ (in $\mathrm V$). The sum of the amplitudes is $13.4\,\mathrm V$, not $10\,\mathrm V$; the squares add up to $100$ because the phasors are perpendicular.
8. Back to time: $u_C(t) = 4.47\cos(\omega t - 63.4^\circ)$ in volts, since $\arctan\frac{4}{2} \approx 63.4^\circ$.

:::risba skica
opis: Phasors in the complex plane, unit volt. The input voltage is horizontal, from 0 to 10. The voltage across the resistor goes from 0 to the point 8 + 4j. From there the voltage across the capacitor, 2 − 4j, goes to the end of the input voltage. The angle at the point 8 + 4j is a right angle.
območje: -0,5; -1,4 .. 13; 4,8
puščica: 0; 0 -> 10; 0 | U_1 = 10 | pod | debelo zelena
puščica: 0; 0 -> 8; 4 | U_R = 8 + 4j | nad levo | debelo modra
puščica: 8; 4 -> 10; 0 | U_C = 2 − 4j | desno | debelo oranžna
pravikot: 8; 4 | 0; 0 | 10; 0
podnapis: The phasors across the resistor and the capacitor are perpendicular.
:::

## Drugače: Bolj natančno

**The other convention.** Physics books often write $\mathrm e^{-\mathrm i\omega t}$, because a plane wave is then written as $\mathrm e^{\mathrm i(kx - \omega t)}$. The translation is simple: replace $\mathrm j$ by $-\mathrm i$ everywhere. The measurable quantities, that is the amplitudes and the time shifts, are the same.

**A general signal.** We split a periodic signal into sines, multiply each one by $H$ at its frequency and add the results in time. We may do this because of linearity. A filter usually changes the shape of a signal, but not that of a sine: this is what is special about the sine.

**Switching and frequency.** We can also get the response to the source $U\mathrm e^{\mathrm j\omega t}$ from the integral of the previous lesson. The variable $s = t - t'$ measures how far back we are looking:

$$\int_0^\infty\mathrm e^{-\mathrm j\omega s}\,\mathrm e^{-s/\tau}\,\frac{\mathrm ds}{\tau} = \frac{1}{1 + \mathrm j\omega\tau}$$

So the transfer function is the Fourier transform of the circuit's memory. In a circuit that responds only *after* the input, $|H|$ and $\arg H$ are therefore linked; we cannot choose them arbitrarily.

**Near a sharp resonance.** For $|\omega - \omega_0| \ll \omega_0$ we have $\frac{\omega}{\omega_0} - \frac{\omega_0}{\omega} \approx \frac{2(\omega - \omega_0)}{\omega_0}$ and

$$|H|^2 \approx \frac{1}{1 + \left(\frac{2(\omega - \omega_0)}{\Delta\omega}\right)^2}$$

This is the Lorentzian curve, the same as for the natural width of a spectral line. The phase passes through it almost linearly: $\arg H \approx -\frac{2(\omega - \omega_0)}{\Delta\omega}$. For the quartz plate in Task 1 a shift of $1\,\mathrm{Hz}$ changes the phase by $1.4^\circ$ but the amplitude by less than one part in a thousand.

## Drugače: Uporaba v stroki

**Nuclear magnetic resonance.** The sample is in a coil that is part of a tuned LC circuit. Two adjustable capacitors set the resonant frequency and make the impedance of the circuit $50\,\Omega$, the same as that of the connected devices. In this way almost all the power of the source goes into the circuit, and the radio-frequency field in the coil is strong.

**Measuring noise.** When we measure the thermal noise of a resistor, the signal passes through an amplifier and a band-pass filter, for example from $1$ to $50\,\mathrm{kHz}$. The cable capacitance $C$ together with the resistor $R$ already acts as a low-pass filter: it reduces the square of the noise voltage at the frequency $f$ by a factor of $1 + (2\pi fRC)^2$. This is the $1/|H_n|^2$ of this lesson.

**Metal detection.** In some metal detectors the coil is part of a resonant circuit. Metal nearby can change its inductance and with it the resonant frequency, as in Example 3.

## Preveri se

? Which statement about an ideal capacitor with a steady alternating current is true?
- The voltage leads the current by $90^\circ$.
~ That is the case for a coil. A capacitor first has to charge before its voltage can rise.
+ At twice the frequency and the same voltage amplitude, the current amplitude is twice as large.
- Because it conducts alternating current, heat is released in it on average.
~ The voltage and the current are 90° out of phase, so the average power is zero.
- Its impedance is $\frac{1}{\omega C}$ and we add it to the resistance.
~ This is only the magnitude. The impedance is −j/(ωC); it adds to R as a complex number.
> $I = \mathrm j\omega CU$, so the amplitude of the current is proportional to $\omega$, and the current leads the voltage.

? From the graph of a band-pass filter (made-up data) read off the quality factor $Q$. The dashed line is at $\frac{1}{\sqrt 2}$ of the maximum value.
:::risba graf
opis: Magnitude of the transfer function of a band-pass filter against frequency in kilohertz. The peak with a value of 1 is at 10 kHz. The curve crosses the horizontal dashed line at 0.71 at about 9 and 11 kHz.
x: 6 .. 14 | 1 | f [kHz]
y: 0 .. 1,1 | 0,2 | amplitude ratio
črta: 6; 0,707 -> 14; 0,707 | siva črtkano
f: 1/sqrt(1 + 25*(x/10 - 10/x)^2) | modra debelo
:::
= 5 | 4.5 do 5.5
~ 10 | You may have taken only half of the width, from the peak to one cut-off frequency. The whole band counts.
~ 0.2 | This is the reciprocal, the relative width.
~ 2 | This is the width in kilohertz. Divide the resonant frequency by it.
> The band is approximately $11 - 9 = 2$ (in $\mathrm{kHz}$) wide, so $Q = \frac{f_0}{\Delta f} = \frac{10}{2} = 5$.

? A student is calculating the current through $R = 300\,\Omega$ and $C$ in series. At the given frequency $\frac{1}{\omega C} = 400\,\Omega$, and the amplitude of the source is $10\,\mathrm V$. Where is the mistake?
- The student writes $Z_C = -400\,\mathrm j\,\Omega$.
~ With the convention e to the power +jωt this is correct.
- The student writes $Z = 300 - 400\,\mathrm j\,\Omega$ because the elements are in series.
~ Correct: impedances in series add as complex numbers.
+ The student writes $|Z| = 300 + 400 = 700\,\Omega$.
- The student calculates the current amplitude as the voltage amplitude divided by $|Z|$.
~ This step is correct if |Z| is right.
> $|Z| = \sqrt{300^2 + 400^2} = 500\,\Omega$, and the current amplitude is $20\,\mathrm{mA}$. The absolute value of a sum is not the sum of the absolute values.

? Two series circuits have the same resonant frequency, $Q_A = 20$ and $Q_B = 200$. How do they differ?
- B has a wider band and falls silent sooner after switching off.
~ The other way round: a higher quality factor means smaller losses per oscillation, so a narrower band and longer oscillation.
- B has a narrower band and falls silent sooner after switching off.
~ The first part is right. But a narrow band and a short time do not go together; their product is constant.
+ B has a band ten times narrower and oscillates ten times longer after switching off.
- The band is the same; they differ only in the height of the peak.
~ The width is ω₀/Q, so it is not the same.
> $\Delta\omega = \omega_0/Q$ and $\tau_E = Q/\omega_0$; their product is $1$.

? The signal from a weighing scale in a factory changes more slowly than $1\,\mathrm{Hz}$, and a $50\,\mathrm{Hz}$ disturbance is superimposed on it. You choose an RC filter with a cut-off frequency of $5.0\,\mathrm{Hz}$. What fraction of the disturbance amplitude is left? Enter it as a decimal number.
= 0.0995 | 0.002
~ 0.995 | This is the fraction for a high-pass filter. You want to suppress the disturbance, so the output is across the capacitor.
~ 0.71 | This much is left at the cut-off frequency, 5 Hz, not at 50 Hz.
~ 0.02 | The ratio of 1 Hz to 50 Hz does not matter. Take the ratio of the disturbance to the cut-off frequency.
> $\omega\tau = \frac{f}{f_m} = 10$, so $|H_n| = \frac{1}{\sqrt{1 + 100}} \approx 0.0995$. The signal at $1\,\mathrm{Hz}$ keeps $0.98$ of its amplitude.

:::simboli
u, u_1, u_2 | instantaneous voltage; in Example 1 the amplitude | | V
i | instantaneous current | | A
u_0, i_0 | amplitude of the voltage, of the current | |
U, U_1, U_2, U_R, U_C | complex amplitude of the voltage | | V
I | complex amplitude of the current | | A
x | any signal | x(t) = \operatorname{Re}(X\,\mathrm e^{\mathrm j\omega t}) |
X | complex amplitude of the signal | X = x_0\,\mathrm e^{\mathrm j\varphi} |
x_0 | amplitude of the signal | |
\varphi, \varphi_u, \varphi_i | phase | | rad | positive means leading
j | imaginary unit | \mathrm j^2 = -1 | –
t, t' | time | | s
\omega | angular frequency | \omega = 2\pi f | s^{-1}
f | frequency | | Hz
f_m, \omega_m | cut-off frequency | \omega_m = \frac{1}{\tau} |
\omega_0, f_0 | resonant frequency | \omega_0 = \frac{1}{\sqrt{LC}} |
f_p | parallel resonance frequency | f_p = f_0\sqrt{1 + \frac{C}{C_0}} | Hz
\Delta\omega, \Delta f | bandwidth | \Delta\omega = \frac{\omega_0}{Q} |
\bar P | average power | \bar P = \frac{1}{2}\operatorname{Re}(UI^*) | W
Z | impedance | Z = \frac{U}{I} | \Omega
Z_R, Z_C, Z_L | impedance of the resistor, capacitor, coil | | \Omega
Z_b, Z_\mathrm{Th} | load impedance, Thévenin impedance | | \Omega
Z_1, Z_2 | impedance of the series and of the parallel part (Task 2) | | \Omega
Z_p | parallel combination of the first capacitor and the second stage | | \Omega
R, R_0, R_L, R_b | resistance: of the resistor, the known resistor, the coil, the load | | \Omega
C, C_0, C' | capacitance: of the capacitor, of the electrodes, of the two in series | | F
q | charge on the capacitor | | A\,s
L | inductance | | H
\tau, \tau_b | time constant, without the load and with it | \tau = RC | s
\tau_E | energy decay time | \tau_E = \frac{L}{R} | s
H | transfer function | H = \frac{U_2}{U_1} | –
H_1, H_2 | transfer functions of the first and second stage | | –
H_n, H_v | transfer function of the low-pass and high-pass filter | | –
Q | quality factor | Q = \frac{\omega_0L}{R} | –
y, y_{1,2} | angular frequency in units of $1/(RC)$ | y = \omega RC | –
s | time from the action of the input to the observation | s = t - t' | s
e | base of natural logarithms | | –
d | symbol for the differential | |
\pi | ratio of a circle's circumference to its diameter | | –
:::

<<RACUN
vrednost: 1/(2*pi*50*10^(-6)) | 3183.1
vrednost: 2*pi*50*0.01 | 3.1416
vrednost: 0.31416/sqrt(1+0.31416^2) | 0.2997
vrednost: 90-atan(0.31416)*180/pi | 72.56
vrednost: 31.416/sqrt(1+31.416^2) | 0.9995
vrednost: 100/(2*pi*50) | 0.3183
vrednost: 0.3183*ln(100) | 1.466
vrednost: 1/sqrt(1.1^2+100^2) | 0.0099994
vrednost: 200/(2*pi*1000) | 0.03183
vrednost: 1/(2*pi*1000*200)*10^6 | 0.7958
vrednost: 5/150*200 | 6.667
vrednost: 1000*150/200 | 750
vrednost: atan(4/150)*180/pi | 1.5275
vrednost: 150/sqrt(150^2+4^2) | 0.99964
vrednost: sqrt((1/3)^2+(1/3)^2) | 0.4714
vrednost: 1/(2*pi*sqrt(0.04*25*10^(-15)))/10^6 | 5.0329
vrednost: 1/sqrt(10^(-15))*0.04/20 | 63245.6
vrednost: 20/(2*pi*0.04) | 79.577
vrednost: 5.0329*10^6*0.0025 | 12582
vrednost: 500/(5.0329*10^6)*88 | 0.008742
vrednost: 1/(2*pi*10^4*3.3*10^(-9)) | 4822.9
resi: y^2-3*y-1=0 | y | (3+sqrt(13))/2, (3-sqrt(13))/2
vrednost: 4822.9*(sqrt(13)-3)/2 | 1460.3
vrednost: 4822.9*(sqrt(13)+3)/2 | 15929
vrednost: sqrt(8^2+4^2) | 8.944
vrednost: sqrt(2^2+4^2) | 4.472
vrednost: atan(2)*180/pi | 63.435
vrednost: atan(2/79.577)*180/pi | 1.44
vrednost: 1/sqrt(1+10^2) | 0.0995
vrednost: 1/sqrt(1+0.2^2) | 0.9806
vrednost: sqrt(300^2+400^2) | 500
>>
