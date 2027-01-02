---
izvirnik: dbe4dc397bbb
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The inverter of a solar power plant has a filter at its output made of an inductor and a capacitor. It should pass the grid's $50\,\mathrm{Hz}$ and suppress the switching noise. For a DC voltage the output equals the input, so the static gain is $1$. But what comes out if we connect a sinusoidal voltage with an amplitude of $1.00\,\mathrm{V}$ to the input? The values in the table are not measured; they are calculated for the filter and load from Example 2:

| Frequency | Output | Phase |
|---|---|---|
| $50\,\mathrm{Hz}$ | $1.00\,\mathrm{V}$ | $-0.7^\circ$ |
| $250\,\mathrm{Hz}$ | $1.05\,\mathrm{V}$ | $-3.8^\circ$ |
| $1150\,\mathrm{Hz}$ | $3.42\,\mathrm{V}$ | $-98.7^\circ$ |
| $20\,\mathrm{kHz}$ | $0.0032\,\mathrm{V}$ | $-179.1^\circ$ |

The filter does indeed reduce the noise at $20\,\mathrm{kHz}$ by a factor of more than three hundred. At $1150\,\mathrm{Hz}$, however, it does something you cannot predict from the static gain: it *increases* the voltage more than three times. This is exactly $23$ times the grid frequency, and a harmonic of this order is fed into the grid by, for example, three-phase six-pulse rectifiers.

A single number therefore does not describe the system. We need a picture that tells us, for every frequency, how much the system amplifies and how much it delays. From the same picture you will also read whether a control loop will be stable.

## Razlaga

### What happens to a sine wave

Let us begin with a simpler filter: a resistor $R = 1.6\,\mathrm{k\Omega}$ and a capacitor $C = 1.0\,\mathrm{\mu F}$, with the voltage across the capacitor as the output. Its time constant is $T = RC = 1.6\,\mathrm{ms}$ and its transfer function $G(s) = 1/(Ts + 1)$. The input is again a sine wave with an amplitude of $1\,\mathrm{V}$.

| Frequency | Amplitude (V) | Phase |
|---|---|---|
| $10\,\mathrm{Hz}$ | $0.995$ | $-5.7^\circ$ |
| $100\,\mathrm{Hz}$ | $0.705$ | $-45.2^\circ$ |
| $1\,\mathrm{kHz}$ | $0.0990$ | $-84.3^\circ$ |
| $10\,\mathrm{kHz}$ | $0.00995$ | $-89.4^\circ$ |

These values are calculated too, each row for its own frequency and for the time when the transient has already died away. Three patterns stand out. In all the rows the output is a sine wave with the *same* frequency as the input. At low frequencies the filter changes almost nothing. At high frequencies a ten times higher frequency means a ten times smaller amplitude. The boundary between the two regions is at approximately $100\,\mathrm{Hz}$.

Where do these numbers come from? We substitute $s = \mathrm{j}\omega$ into the transfer function, where $\omega = 2\pi f$ is the angular frequency of the input. For $f = 100\,\mathrm{Hz}$ we have $\omega T \approx 1.005$. The complex number $1/(1 + 1.005\,\mathrm{j})$ has absolute value $0.705$ and argument $-45.2^\circ$. This is exactly the second row of the table.

**Theorem (on the frequency response).** Let $G$ be a proper rational transfer function with real coefficients and let **all its poles have a negative real part**. We apply the input $u(t) = U\cos\omega t$ for $t \ge 0$. Once the transient has died away, the output is

$$y(t) = |G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi),$$

where $\varphi = \arg G(\mathrm{j}\omega)$.

**Proof.** Let us first take the complex input $Ue^{\mathrm{j}\omega t}$ with the transform $U/(s - \mathrm{j}\omega)$. We decompose the output into partial fractions:

$$G(s)\,\frac{U}{s - \mathrm{j}\omega} = \frac{G(\mathrm{j}\omega)\,U}{s - \mathrm{j}\omega} + Y_p(s).$$

We get the coefficient of the first fraction by multiplying by $s - \mathrm{j}\omega$ and substituting $s = \mathrm{j}\omega$; we may do this because $\mathrm{j}\omega$ is not a pole of $G$. The remainder $Y_p$ has only the poles of the function $G$. In the time domain these are terms $t^ke^{pt}$ with $\operatorname{Re} p < 0$, which die away. What remains is $G(\mathrm{j}\omega)Ue^{\mathrm{j}\omega t}$. The coefficients of $G$ are real, so the real part of the input corresponds to the real part of the output, and that is $|G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi)$. ∎

**Definition.** The function $\omega \mapsto G(\mathrm{j}\omega)$ is the **frequency response** of the system. Its absolute value is the **magnitude** response and its argument the **phase** response. A negative phase means that the output lags; a lag $\varphi$ in radians corresponds to a time delay $|\varphi|/\omega$.

:::premisli
A system with the transfer function $G(s) = \dfrac{1}{s - 1}$ has $|G(\mathrm{j}\omega)| = \dfrac{1}{\sqrt{1 + \omega^2}}$, the same as the stable $\dfrac{1}{s + 1}$. Would you get the same magnitude graph from a measurement with a sinusoidal input?
---
No. The pole $s = 1$ generally leaves a term with $e^{t}$ in the response, which grows and soon drowns out the sine wave. You can calculate $G(\mathrm{j}\omega)$, but you cannot measure a steady sine wave. The theorem on the frequency response holds only if all the poles have a negative real part; this condition is not a formality. Unstable devices are therefore measured in a stable closed loop.
:::

### The Bode plot: multiplication becomes addition

Amplitudes span several orders of magnitude, so we write them logarithmically. The **decibel** value is

$$|G|_{\mathrm{dB}} = 20\log_{10}|G|.$$

A factor of $10$ is $20\,\mathrm{dB}$, a factor of $2$ approximately $6\,\mathrm{dB}$, and a factor of $1/\sqrt{2}$ approximately $-3\,\mathrm{dB}$. If $G$ has a unit, the number holds relative to the chosen unit.

**Definition.** A **Bode plot** consists of two graphs with a logarithmic $\omega$ axis: the magnitude response in decibels and the phase response in degrees. A tenfold change in frequency is a **decade**.

For $G = 1/(1 + \mathrm{j}\omega T)$ we have

$$|G|_{\mathrm{dB}} = -10\log_{10}\left(1 + \omega^2T^2\right).$$

The pattern from the table now becomes a calculation. For $\omega T \ll 1$ we get $0\,\mathrm{dB}$. For $\omega T \gg 1$ we get $-20\log_{10}\omega T$, a line with a slope of $-20\,\mathrm{dB}$ per decade. These are the two **asymptotes**, which intersect at the **corner frequency** $\omega = 1/T$. That is also where the error of the asymptotes is greatest, $3\,\mathrm{dB}$. The phase $-\arctan\omega T$ goes from $0^\circ$ through $-45^\circ$ towards $-90^\circ$.

:::risba graf
opis: The magnitude part of the Bode plot of a first-order system. The asymptote is horizontal at 0 dB up to the corner frequency and then falls by 20 dB per decade. At the corner frequency the true curve is 3 dB below the point where the asymptotes meet; elsewhere it quickly approaches them.
x: -2 .. 2 | 1 | ωT
y: -45 .. 10 | 10 | dB
višina: 210
oznake: ne
oznakay: -40 | −40
oznakay: -30 | −30
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -2; 0 -> 0; 0 -> 2; -40 | siva črtkano
f: -10*log(1 + 10^(2*x)) | modra debelo
točka: 0; -3,01 | −3 dB | levo pod
napis: 1,5; -34 | −20 dB/dec | levo
podnapis: First order: curve and asymptotes
:::

:::risba graf
opis: The phase part of the Bode plot of a first-order system. The phase is close to 0 degrees at low frequencies, −45 degrees at the corner frequency, and approaches −90 degrees at high frequencies.
x: -2 .. 2 | 1 | ωT
y: -100 .. 10 | 45 | phase [°]
višina: 170
oznake: ne
oznakay: 0 | 0
oznakay: -45 | −45
oznakay: -90 | −90
oznakax: -2 | 0,01
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -2; -90 -> 2; -90 | siva črtkano
f: -180/pi*atan(10^x) | oranžna debelo
točka: 0; -45 | −45° | nad desno
podnapis: First order: phase
:::

The real power of the plot lies in putting systems together. For a product $G = G_1G_2$ the absolute values multiply and the arguments add up. In a Bode plot, therefore, *both* graphs add up. It is enough to know a few building blocks ($K > 0$, $T > 0$):

| Building block | Slope (dB/dec) | Phase |
|---|---|---|
| $K$ | $0$ | $0^\circ$ |
| $\frac{1}{s}$ | $-20$ | $-90^\circ$ |
| $\frac{1}{Ts + 1}$ | $0 \to -20$ | $0^\circ \to -90^\circ$ |
| $Ts + 1$ | $0 \to +20$ | $0^\circ \to 90^\circ$ |

**Procedure.** (1) Write all the factors in the form $Ts + 1$, so that the gain $K$ is separate. (2) Put the corner frequencies $1/T$ in order. (3) Draw the initial asymptote: $K$ or, if there is an $s$ in the denominator, the line $K/\omega$. (4) At each pole reduce the slope by $20\,\mathrm{dB}$ per decade, at each zero increase it. (5) Add up the phases by calculation.

**Definition.** The **bandwidth** $\omega_b$ of a system that passes low frequencies ($G(0) \neq 0$) is the smallest angular frequency at which the magnitude response falls to $|G(0)|/\sqrt{2}$, that is, by approximately $3\,\mathrm{dB}$.

For a first-order system $\omega_b = 1/T$. A fast system therefore has a large bandwidth. The rise time from $10\,\%$ to $90\,\%$ of the final value is $T\ln 9 \approx 2.2/\omega_b$ there.

### Resonance

The inverter's filter is of second order; we write it with the natural frequency $\omega_0$ and the damping ratio $\zeta$:

$$G(s) = \frac{\omega_0^2}{s^2 + 2\zeta\omega_0s + \omega_0^2}$$

With the notation $x = \omega/\omega_0$ we have

$$|G(\mathrm{j}\omega)| = \frac{1}{\sqrt{(1 - x^2)^2 + 4\zeta^2x^2}}.$$

**Derivation of the peak.** The expression under the root is a quadratic function of the variable $x^2$, with its smallest value at $x^2 = 1 - 2\zeta^2$. This is at a positive frequency only if $\zeta < 1/\sqrt{2}$. In that case the magnitude response has a **resonant peak** at $\omega_r = \omega_0\sqrt{1 - 2\zeta^2}$ with the height

$$M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}.$$

For $\zeta \ge 1/\sqrt{2}$ the magnitude only falls with frequency. High above $\omega_0$ the slope is $-40\,\mathrm{dB}$ per decade, and the phase goes from $0^\circ$ through $-90^\circ$ (exactly at $\omega_0$) towards $-180^\circ$.

:::risba graf
opis: The magnitude response of a second-order system as a function of the frequency ratio on a logarithmic axis, at a damping ratio of {z}. With low damping the curve has a high peak near the natural frequency and then falls by 40 dB per decade. In the app the damping ratio is changed with a slider.
x: -1 .. 1 | 1 | ω/ω₀
y: -45 .. 25 | 10 | dB
višina: 250
oznake: ne
oznakay: -40 | −40
oznakay: -30 | −30
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
drsnik: z | 0,06 .. 1 | 0,02 | 0,14 | damping ratio ζ
črta: -1; 0 -> 0; 0 -> 1; -40 | siva črtkano
f: -10*log((1 - 10^(2*x))^2 + 4*z^2*10^(2*x)) | modra debelo
podnapis: Second order at ζ = {z}
:::

In the app increase $\zeta$ until the peak disappears. The asymptotes are the same all the time, so near the natural frequency they are not a good approximation if the damping is low.

### The Nyquist plot: one curve instead of two graphs

**Definition.** A **Nyquist plot** is the curve traced in the complex plane by the point $G(\mathrm{j}\omega)$ as $\omega$ goes from $0$ to $\infty$. The distance from the origin is the magnitude response, and the angle from the positive real axis is the phase. We get the complete curve if we also add negative $\omega$; this part is the mirror image across the real axis.

**Proposition.** The Nyquist curve for $G = \dfrac{K}{Ts + 1}$, $K > 0$, is a semicircle with centre $K/2$ and radius $K/2$ in the lower half-plane.

**Proof.** We calculate the distance to the point $K/2$:

$$G - \frac{K}{2} = \frac{K}{2} \cdot \frac{1 - \mathrm{j}\omega T}{1 + \mathrm{j}\omega T}.$$

The numerator and denominator of the second fraction are conjugates, so its absolute value is $1$. All the points are at a distance $K/2$ from $K/2$. The imaginary part of $G$ is negative for $\omega > 0$. The start is at $K$, the end at the origin. ∎

The frequency cannot be seen on the curve, so we write it next to the important points.

### Will the closed loop be stable?

The greatest benefit comes from the plot of the **open loop** $L(s)$, that is, of the product of all the transfer functions around the negative feedback loop. The closed loop has its poles where $1 + L(s) = 0$.

Let us take the frequency at which $L$ lags by $180^\circ$. There the signal comes back inverted, and the subtraction in the feedback inverts it once more: it comes back in phase. If in addition $|L| = 1$, the oscillation sustains itself. In the Nyquist plot this is the point $-1$.

**Theorem (Nyquist criterion, stable open loop).** Let $L(\mathrm{j}\omega) \to 0$ as $\omega \to \infty$, let $L$ have no poles with $\operatorname{Re}s \ge 0$, and let no unstable pole be cancelled when $L$ is written down. The closed loop is stable if and only if the complete Nyquist curve $L(\mathrm{j}\omega)$, $-\infty < \omega < \infty$, does not encircle the point $-1$ and does not pass through it.

The criterion also holds for $L$ with poles at the origin, if the path along the imaginary axis goes round the pole along a small semicircle on the right, and for $L$ with a dead-time factor $e^{-s\tau}$. A sketch of the proof is in the section “More precisely”.

:::risba graf
opis: Nyquist plots of an open loop with an integrator and two time constants. The curve for K = 15 crosses the negative real axis at −0.25, to the right of the point −1. The curve for K = 75 crosses it at −1.25, to the left of the point −1.
x: -3 .. 0,8 | 1 | Re
y: -1,8 .. 0,6 | 1 | Im
enako: da
črta: -1,305; -1,682 -> -1,244; -1,461 -> -1,185; -1,272 -> -1,127; -1,111 -> -1,070; -0,972 -> -0,963; -0,747 -> -0,865; -0,577 -> -0,777; -0,446 -> -0,698; -0,345 -> -0,627; -0,266 -> -0,564; -0,204 -> -0,459; -0,117 -> -0,376; -0,061 -> -0,310; -0,026 -> -0,250; 0 -> -0,183; 0,021 -> -0,132; 0,029 -> -0,085; 0,031 -> -0,047; 0,026 -> -0,020; 0,017 -> -0,004; 0,006 -> 0; 0 | modra debelo
črta: -2,972; -1,166 -> -2,819; -1,020 -> -2,541; -0,776 -> -2,293; -0,583 -> -2,074; -0,429 -> -1,879; -0,306 -> -1,706; -0,208 -> -1,552; -0,129 -> -1,414; -0,066 -> -1,250; 0 -> -1,082; 0,057 -> -0,913; 0,103 -> -0,775; 0,131 -> -0,613; 0,152 -> -0,456; 0,157 -> -0,323; 0,148 -> -0,195; 0,122 -> -0,100; 0,086 -> -0,039; 0,048 -> -0,009; 0,018 -> 0; 0 | rdeča črtkano
točka: -1; 0 | −1 | pod | debelo
napis: -0,85; -1,5 | K = 15 | sredina
napis: -2,4; -0,3 | K = 75 | sredina
podnapis: L(s) = K / (s (0.1s + 1)(0.02s + 1))
:::

We are interested not only in whether the loop is stable, but also in how far it is from the edge.

**Definition.** The **crossover frequency** $\omega_c$ is the one at which $|L(\mathrm{j}\omega_c)| = 1$. The **phase margin** is $\varphi_m = 180^\circ + \arg L(\mathrm{j}\omega_c)$. Let the phase at $\omega_\pi$ be equal to $-180^\circ$. The **gain margin** is

$$g_m = \frac{1}{|L(\mathrm{j}\omega_\pi)|}.$$

If the conditions of the criterion hold for $L$ (one pole at the origin is allowed), the gain is positive, the magnitude and the phase decrease continuously with frequency and the crossover frequency exists, then the closed loop is stable if and only if $\varphi_m > 0$. In that case $g_m$ tells us how many times you can increase the gain before reaching the limit. The phase margin in radians divided by $\omega_c$ is the greatest additional delay that the loop can still tolerate.

:::premisli
In a control loop you replace a sensor with an equally sensitive one that sends the same signal with a delay. The static gain is unchanged. Why can the loop start to oscillate anyway?
---
The delay $\tau$ does not change the magnitude, but it subtracts $\omega\tau$ from the phase. The crossover frequency $\omega_c$, at which the magnitude of the open loop $L$ is equal to $1$, therefore stays the same, while the phase margin decreases by $\omega_c\tau$. When it falls to zero, $L(\mathrm{j}\omega_c) = -1$ and the loop oscillates. For the same phase margin: the higher $\omega_c$ is, the less delay the loop tolerates.
:::

Experiment with the sketch. It contains the loop from the figure above, which controls the pitch of a wind turbine blade (Example 3 calculates it), and you can add a delay to the sensor. First predict: which curve of the Bode plot will move, and at what delay will the loop with $K = 15$ become unstable? You can read the phase margin and the crossover frequency below the sketch, but calculate the delay to the limit yourself. Then set the delay back to zero, increase the gain up to the limit and compare how the Nyquist curve changes in the two cases.

:::skica rezerve-zanke/lopatica
opis: Interactive sketch. The student changes the gain K from 3 to 75 and the sensor delay from 0 to 80 ms; the Bode and Nyquist plots of the open loop and the step response of the closed loop change at the same time. At the start K = 15 with no delay: the gain margin is 4 and the phase margin 32.7 degrees. At K = 60 the curve passes through the point −1 and the oscillation does not die away. At K = 15 the loop tolerates approximately 55.6 ms of delay; at 56 ms the oscillation already grows.
:::

## Rešeni primeri

### Example 1 (easier): a filter in front of a voltage meter

A grid voltage meter has an RC filter with $R = 1.0\,\mathrm{k\Omega}$ and $C = 0.33\,\mathrm{\mu F}$ in front of its converter. At the input there is a useful signal with an amplitude of $3.00\,\mathrm{V}$ at $50\,\mathrm{Hz}$ and noise with an amplitude of $0.20\,\mathrm{V}$ at $10\,\mathrm{kHz}$. Find the two amplitudes at the output and the time delay of the useful signal. The converter does not load the filter.

**Podatki:** $R = 1.0\,\mathrm{k\Omega}$; $C = 0.33\,\mathrm{\mu F}$; $3.00\,\mathrm{V}$ at $f_1 = 50\,\mathrm{Hz}$; $0.20\,\mathrm{V}$ at $f_2 = 10\,\mathrm{kHz}$
**Iščemo:** the amplitudes $Y_1$ and $Y_2$, the delay $\Delta t$

:::formula
$|G| = \dfrac{1}{\sqrt{1 + (\omega T)^2}}$, $\quad \varphi = -\arctan\omega T$, $\quad T = RC$
:::

**Rešitev:**

1. The time constant is $T = 1.0 \cdot 10^3 \cdot 0.33 \cdot 10^{-6} = 3.3 \cdot 10^{-4}$ (in seconds). The system is linear, so we treat each frequency separately.
2. At $50\,\mathrm{Hz}$ we have $\omega T = 2\pi \cdot 50 \cdot 3.3 \cdot 10^{-4} \approx 0.1037$ and $|G| = 1/\sqrt{1 + 0.1037^2} \approx 0.9947$. Output: $Y_1 = 3.00 \cdot 0.9947 \approx 2.98$ (in volts).
3. At $10\,\mathrm{kHz}$ we have $\omega T \approx 20.73$ and $|G| = 1/\sqrt{1 + 20.73^2} \approx 0.0482$, which is approximately $-26\,\mathrm{dB}$. Output: $Y_2 = 0.20 \cdot 0.0482 = 0.00964$ (in volts).
4. The phase at $50\,\mathrm{Hz}$ is $-\arctan 0.1037 \approx -0.1033$ (in radians), which is $-5.9^\circ$. The delay is $\Delta t = 0.1033/(2\pi \cdot 50) \approx 3.29 \cdot 10^{-4}$ (in seconds).
5. Answer: the useful signal remains $2.98\,\mathrm{V}$, while the noise falls to $9.6\,\mathrm{mV}$. The price is a lag of $0.33\,\mathrm{ms}$. It has to be taken into account when measuring active power, because this depends on the phase between voltage and current.

### Example 2: the output filter of an inverter

The filter from the introduction has $L = 2.0\,\mathrm{mH}$ and $C = 10\,\mathrm{\mu F}$, with a load $R = 50\,\Omega$ in parallel with the capacitor. The transfer function from the inverter voltage to the load voltage is $G(s) = \dfrac{1}{LCs^2 + \frac{L}{R}s + 1}$. (a) Find $\omega_0$, $\zeta$ and the frequency and height of the resonant peak. (b) By how much does the filter attenuate the noise at $20\,\mathrm{kHz}$? (c) For which loads is there no peak?

**Podatki:** $L = 2.0\,\mathrm{mH}$, $C = 10\,\mathrm{\mu F}$, $R = 50\,\Omega$, $f = 20\,\mathrm{kHz}$
**Iščemo:** $\omega_0$, $\zeta$, $f_r$, $M_r$, $|G|$ at $20\,\mathrm{kHz}$, the condition for $R$

:::formula
$\omega_0 = \dfrac{1}{\sqrt{LC}}$, $\quad \zeta = \dfrac{1}{2R}\sqrt{\dfrac{L}{C}}$, $\quad \omega_r = \omega_0\sqrt{1 - 2\zeta^2}$, $\quad M_r = \dfrac{1}{2\zeta\sqrt{1 - \zeta^2}}$
:::

**Rešitev:**

1. (a) $LC = 2.0 \cdot 10^{-8}\,\mathrm{s^2}$, so $\omega_0 \approx 7071\,\mathrm{s^{-1}}$ or $1125\,\mathrm{Hz}$.
2. Comparing the terms in $s$ gives $2\zeta/\omega_0 = L/R$. Since $\sqrt{L/C} = \sqrt{200} \approx 14.14$ (in ohms), we have $\zeta = 14.14/100 \approx 0.141$ and $\zeta^2 = 0.02$.
3. The peak is at $\omega_r = 7071\sqrt{1 - 0.04} \approx 6928\,\mathrm{s^{-1}}$, that is at $f_r \approx 1103\,\mathrm{Hz}$.
4. Height: $M_r = \dfrac{1}{2\sqrt{0.02 \cdot 0.98}} \approx 3.57$ or $20\log_{10}3.57 \approx 11.1\,\mathrm{dB}$. The value $3.42$ at $1150\,\mathrm{Hz}$ from the introduction is on the right flank of this peak.
5. (b) At $20\,\mathrm{kHz}$ we have $x = 125\,664/7071 \approx 17.77$. The damping is negligible there: $|G| \approx 1/(17.77^2 - 1) \approx 0.00318$, which is $-50\,\mathrm{dB}$.
6. (c) There is no peak if $\zeta \ge 1/\sqrt{2}$. This means $R \le \dfrac{1}{\sqrt{2}}\sqrt{\dfrac{L}{C}} = 10\,\Omega$.
7. Answer: the filter has a resonance at $1.10\,\mathrm{kHz}$ with a gain of $3.6$, and it attenuates the switching noise by $50\,\mathrm{dB}$. A heavy load ($R \le 10\,\Omega$) damps the resonance, while with a light load it has to be damped in another way, for example with a series connection of a resistor and a capacitor in parallel with the filter capacitor, or by control.

### Example 3 (exam level): the pitch of a wind turbine blade

The loop for setting the blade angle has the open-loop transfer function $L(s) = \dfrac{K}{s(0.1s + 1)(0.02s + 1)}$ (time in seconds) and unity negative feedback. (a) Sketch the asymptotes of the magnitude plot at $K = 15$. (b) Find the gain margin and the phase margin and assess the stability. (c) Calculate the $K$ at which the phase margin is $45^\circ$.

**Podatki:** $T_1 = 0.1\,\mathrm{s}$, $T_2 = 0.02\,\mathrm{s}$, pole at $0$, $K = 15\,\mathrm{s^{-1}}$
**Iščemo:** the asymptotes, $g_m$, $\varphi_m$, $K$ for $\varphi_m = 45^\circ$

:::formula
$\arg L = -90^\circ - \arctan\omega T_1 - \arctan\omega T_2$, $\quad |L| = \dfrac{K}{\omega\sqrt{1 + (\omega T_1)^2}\sqrt{1 + (\omega T_2)^2}}$
:::

**Rešitev:**

1. (a) The corner frequencies are $1/0.1 = 10$ and $1/0.02 = 50$ (in $\mathrm{s^{-1}}$). The initial asymptote $15/\omega$ has a slope of $-20\,\mathrm{dB}$ per decade and would cross $0\,\mathrm{dB}$ at $\omega = 15$. After $\omega = 10$ the slope is $-40$, and after $\omega = 50$ it is $-60\,\mathrm{dB}$ per decade.
2. At $\omega = 10$ the asymptote is at $20\log_{10}1.5 \approx 3.5\,\mathrm{dB}$, with the true curve approximately $3\,\mathrm{dB}$ lower. The crossover frequency will therefore be slightly above $10\,\mathrm{s^{-1}}$.
3. (b) A phase of $-180^\circ$ requires $\arctan 0.1\omega + \arctan 0.02\omega = 90^\circ$. The sum of two such angles is $90^\circ$ when the product of their tangents is $1$: $0.1\omega \cdot 0.02\omega = 0.002\omega^2 = 1$, so $\omega_\pi = \sqrt{500} \approx 22.4\,\mathrm{s^{-1}}$.
4. There $\omega\sqrt{1 + 5}\sqrt{1 + 0.2} = \sqrt{500 \cdot 6 \cdot 1.2} = 60$. So $|L| = 15/60 = 0.25$ and $g_m = 4$, approximately $12\,\mathrm{dB}$.
5. We find the crossover frequency by trial from the condition $\omega\sqrt{1 + 0.01\omega^2}\sqrt{1 + 0.0004\omega^2} = 15$: $\omega_c \approx 10.26\,\mathrm{s^{-1}}$.
6. The phase there is $-90^\circ - 45.7^\circ - 11.6^\circ = -147.3^\circ$, so $\varphi_m \approx 32.7^\circ$. The magnitude and the phase decrease with frequency and the phase margin is positive, so the loop is stable.
7. (c) A margin of $45^\circ$ means $\arctan 0.1\omega + \arctan 0.02\omega = 45^\circ$. The addition formula for the tangent gives $\dfrac{0.12\omega}{1 - 0.002\omega^2} = 1$, so $0.002\omega^2 + 0.12\omega - 1 = 0$ and $\omega_c \approx 7.417\,\mathrm{s^{-1}}$.
8. The condition $|L| = 1$ determines $K$. The two roots are $\sqrt{1 + 0.7417^2} \approx 1.245$ and $\sqrt{1 + 0.1483^2} \approx 1.011$, so $K = 7.417 \cdot 1.245 \cdot 1.011 \approx 9.34$ (in $\mathrm{s^{-1}}$).
9. Answer: at $K = 15$ the loop is stable with $g_m = 4$ and $\varphi_m \approx 33^\circ$; it would be at the stability limit at $K = 60$. For a phase margin of $45^\circ$ we reduce the gain to approximately $9.3$.

### Example 4: your turn – from a measurement to the transfer function

The magnitude response of a hydraulic valve for controlling a turbine was measured. At low frequencies it is $20\,\mathrm{dB}$. The asymptote bends at $50\,\mathrm{s^{-1}}$ to $-20\,\mathrm{dB}$ per decade and at $800\,\mathrm{s^{-1}}$ to $-40\,\mathrm{dB}$ per decade. Let us assume a positive gain and a stable system without zeros and without dead time. Write down $G(s)$ and predict the magnitude and phase response at $200\,\mathrm{s^{-1}}$.

**Podatki:** initial level $20\,\mathrm{dB}$, corner frequencies $50\,\mathrm{s^{-1}}$ and $800\,\mathrm{s^{-1}}$
**Iščemo:** $G(s)$, $|G|$ and $\varphi$ at $\omega = 200\,\mathrm{s^{-1}}$

:::formula
$G(s) = \dfrac{K}{(T_1s + 1)(T_2s + 1)}$, $\quad T_i = \dfrac{1}{\omega_i}$
:::

**Rešitev:**

1. A level of $20\,\mathrm{dB}$ means $K = 10^{20/20} = 10$.
2. Each bend of $-20\,\mathrm{dB}$ per decade is one real pole: $T_1 = 1/50$ and $T_2 = 1/800$ (in seconds).
3. Carry on yourself: substitute $\omega = 200\,\mathrm{s^{-1}}$. How much does the asymptote differ from the true value?

:::premisli
The system $G(s) = \dfrac{10}{(s/50 + 1)(s/800 + 1)}$ receives a sine wave with an angular frequency of $200\,\mathrm{s^{-1}}$. What are the gain and the phase?
---
We have $\omega T_1 = 200/50 = 4$ and $\omega T_2 = 200/800 = 0.25$. The gain is $\frac{10}{\sqrt{17}\sqrt{1.0625}} = \frac{40}{17} \approx 2.35$ or $7.4\,\mathrm{dB}$. The asymptote gives $20 - 20\log_{10}4 \approx 8.0\,\mathrm{dB}$, only half a decibel more. The phase is $-\arctan 4 - \arctan 0.25 = -90^\circ$, exactly, because $4 \cdot 0.25 = 1$. The prediction of the phase is also a test: if you measure a considerably larger lag, the model is not complete; the device may have dead time or a zero in the right half-plane.
:::

## Pogoste napake

- **Hertz instead of radians per second.** What belongs in $G(\mathrm{j}\omega)$ is $\omega = 2\pi f$. Anyone who substitutes $50$ for $50\,\mathrm{Hz}$ misses the corner frequency by a factor of $6.28$.
- **$10\log$ instead of $20\log$.** The factor $10$ applies to a power ratio. Power is proportional to the square of the amplitude, so for amplitudes the factor is $20$. A fall to $0.707$ of the amplitude is $-3\,\mathrm{dB}$, not $-1.5\,\mathrm{dB}$.
- **Adding absolute values for a sum.** The rule about adding graphs applies to a *product* of systems. For a parallel connection you must add the complex numbers and only then calculate the absolute value.
- **Margins read from the plot of the closed loop.** The phase margin and the gain margin are defined with the open loop $L$. In the plot of $L/(1 + L)$ the crossing of $0\,\mathrm{dB}$ means something else.
- **“A phase below $-180^\circ$ means instability.”** What matters is the magnitude at $\omega_\pi$. In Example 3 the phase goes towards $-270^\circ$, yet at $K = 15$ the loop is stable, because there $|L|$ is already $0.25$.

## Povzetek

- The **frequency response** of a stable system is $G(\mathrm{j}\omega)$: a sine wave stays a sine wave with the same frequency:

$$y(t) = |G(\mathrm{j}\omega)|\,U\cos(\omega t + \varphi)$$

- The **Bode plot** shows the magnitude in decibels and the phase on a logarithmic axis; for a series connection the graphs add up.
- A **first-order system** bends at $1/T$: $-3\,\mathrm{dB}$, $-45^\circ$, then $-20\,\mathrm{dB}$ per decade.
- The **bandwidth** is the frequency at which the magnitude falls by $3\,\mathrm{dB}$ relative to $G(0)$.
- A second-order system has a **resonant peak** when $\zeta < 1/\sqrt{2}$:

$$M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}}$$

- The **Nyquist plot** is the curve $G(\mathrm{j}\omega)$ in the complex plane.
- **Nyquist criterion:** if the open loop is stable, the closed loop is stable if and only if the complete curve does not encircle the point $-1$ and does not pass through it.
- The **margins** measure the distance from the limit: the phase margin at $|L| = 1$, the gain margin at a phase of $-180^\circ$.

## Za izpit

You must be able to state:

- the theorem on the frequency response with its condition on the poles, and its proof;
- the definitions of the decibel, the Bode plot and the bandwidth;
- the derivation of the asymptotes of a first-order system and of the resonant peak of a second-order system;
- the definition of the Nyquist plot and the proof that for a first-order system it is a semicircle;
- the Nyquist criterion for a stable open loop with all its conditions;
- the definitions of the phase margin and the gain margin and their meaning.

### Task 1

In a heating substation a valve controls a heater, while the sensor is a few metres further along the pipe, so it detects the temperature with a delay. The open loop is $L(s) = \dfrac{Ke^{-10s}}{60s + 1}$ (time in seconds, $K > 0$) and the feedback is negative. (a) Why can you not use the Hurwitz criterion directly, whereas you can use the Nyquist criterion? (b) Find the largest $K$ at which the loop is still stable, and the period of oscillation at the limit. (c) We choose $K = 5$. Calculate the phase margin and the additional delay that the loop still tolerates. (d) What proportion of a step in the reference value remains as a steady-state error?

**Rešitev:**

1. (a) The equation $60s + 1 + Ke^{-10s} = 0$ is not polynomial, whereas the Hurwitz criterion applies to polynomials. The Nyquist criterion needs only the curve $L(\mathrm{j}\omega)$. The open loop is stable and $|L| \to 0$, so the conditions hold.
2. (b) The dead time has absolute value $1$ and phase $-10\omega$ (in radians). The condition for a phase of $-\pi$ is the equation $10\omega + \arctan 60\omega = \pi$.
3. By trial we get $\omega_\pi \approx 0.1670\,\mathrm{s^{-1}}$. Check: $1.670 + \arctan 10.02 \approx 1.670 + 1.471 = 3.141$.
4. At the limit $K = \sqrt{1 + (60\omega_\pi)^2} = \sqrt{1 + 10.02^2} \approx 10.07$. The period is $2\pi/0.1670 \approx 37.6\,\mathrm{s}$.
5. (c) At $K = 5$ it follows from $|L| = 1$ that $60\omega_c = \sqrt{25 - 1} \approx 4.899$, so $\omega_c \approx 0.08165\,\mathrm{s^{-1}}$.
6. Phase: the dead time contributes $-0.8165\,\mathrm{rad} \approx -46.8^\circ$, the time constant $-\arctan 4.899 \approx -78.5^\circ$. The phase margin is $180^\circ - 46.8^\circ - 78.5^\circ = 54.7^\circ$, or with more decimal places $54.8^\circ \approx 0.956\,\mathrm{rad}$.
7. Additional delay: $0.956/0.08165 \approx 11.7\,\mathrm{s}$.
8. (d) The loop is stable, so we may use the final value theorem: the error is $\dfrac{1}{1 + L(0)} = \dfrac{1}{1 + 5} \approx 0.167$.
9. Answer: the loop is stable for $0 < K < 10.07$; at the limit it oscillates with a period of approximately $38\,\mathrm{s}$. At $K = 5$ the phase margin is $54.8^\circ$, and the delay may increase by approximately another $11.7\,\mathrm{s}$. The steady-state error is $16.7\,\%$ of the step; an integral term would remove it, but it takes up to a further $90^\circ$ away from the phase.

### Task 2

One stage of an amplifier for the signal from a current sensor has the transfer function $A(s) = 10 \cdot \dfrac{s/\omega_1}{1 + s/\omega_1} \cdot \dfrac{1}{1 + s/\omega_2}$ with cut-off frequencies $f_1 = 20\,\mathrm{Hz}$ and $f_2 = 20\,\mathrm{kHz}$. We connect two identical stages in series; the second does not load the first. (a) Describe the asymptotes of the magnitude plot of one stage. (b) At what frequency is the phase of one stage zero, and what is the gain there? (c) Find the lower and upper frequencies at which the gain of the two stages falls by $3\,\mathrm{dB}$. (d) We close the whole amplifier in a negative feedback loop with unity gain. Estimate the phase margin at the upper crossover frequency.

**Rešitev:**

1. (a) Up to $20\,\mathrm{Hz}$ the asymptote rises by $20\,\mathrm{dB}$ per decade, between $20\,\mathrm{Hz}$ and $20\,\mathrm{kHz}$ it is at $20\,\mathrm{dB}$, and then it falls by $20\,\mathrm{dB}$ per decade.
2. (b) We rearrange the fraction into $A(\mathrm{j}\omega) = \dfrac{10}{1 + \frac{\omega_1}{\omega_2} + \mathrm{j}\left(\frac{\omega}{\omega_2} - \frac{\omega_1}{\omega}\right)}$. The phase is zero when $\omega^2 = \omega_1\omega_2$, that is at $f = \sqrt{20 \cdot 20\,000} \approx 632\,\mathrm{Hz}$. The gain there is $10/1.001 \approx 9.99$; this is also the greatest value.
3. (c) The cut-off frequencies are a factor of a thousand apart, so at each we take only the nearby pole into account. At the upper one we must have $\dfrac{1}{1 + (f/f_2)^2} = \dfrac{1}{\sqrt{2}}$, because the magnitudes of the stages multiply.
4. It follows that $f/f_2 = \sqrt{\sqrt{2} - 1} \approx 0.6436$. The upper limit is $0.6436 \cdot 20 \approx 12.9$ (in $\mathrm{kHz}$), and the lower one, by the same reasoning, $20/0.6436 \approx 31.1$ (in $\mathrm{Hz}$).
5. (d) The gain of the two stages high above $f_1$ is approximately $100/\left(1 + (f/f_2)^2\right)$. It reaches the value $1$ at $(f/f_2)^2 = 99$, that is at $f \approx 199\,\mathrm{kHz}$.
6. The phase there is $-2\arctan\sqrt{99} \approx -168.5^\circ$, and the phase margin approximately $11.5^\circ$.
7. Answer: two stages give a gain of $40\,\mathrm{dB}$ but a narrower band, approximately from $31\,\mathrm{Hz}$ to $12.9\,\mathrm{kHz}$. In unity feedback a phase margin of about $11^\circ$ would mean a strongly oscillatory response; even a small additional lag would cancel it out.

### Task 3

a) State precisely the theorem on the frequency response and prove it. b) Prove that the Nyquist curve for $G(s) = K/(Ts + 1)$, $K, T > 0$, is a semicircle, and use it to justify that the closed loop with such an open loop is stable for every $K > 0$. c) Does the same hold for $L(s) = K/(Ts + 1)^3$?

**Rešitev:**

1. a) Theorem: if $G$ is a proper rational function with real coefficients and all its poles have a negative real part, the steady-state response to $U\cos\omega t$ is equal to $|G(\mathrm{j}\omega)|\,U\cos(\omega t + \arg G(\mathrm{j}\omega))$.
2. Proof: for the input $Ue^{\mathrm{j}\omega t}$ the output is $\dfrac{G(s)U}{s - \mathrm{j}\omega}$. The partial fraction at $\mathrm{j}\omega$ has the coefficient $G(\mathrm{j}\omega)U$, while the other terms belong to the poles of $G$ and die away. The real part gives the statement, because $G$ has real coefficients.
3. b) From $G - \dfrac{K}{2} = \dfrac{K}{2} \cdot \dfrac{1 - \mathrm{j}\omega T}{1 + \mathrm{j}\omega T}$ it follows that the points are at a distance $K/2$ from $K/2$. For $\omega > 0$ we have $\operatorname{Im}G < 0$, so this is the lower semicircle.
4. The complete curve is a circle from $0$ to $K$ on the real axis. It lies entirely in the half-plane $\operatorname{Re} \ge 0$, so it cannot encircle the point $-1$. The open loop is stable, so by the Nyquist criterion the closed loop is stable for every $K > 0$. Check: the pole $-(1 + K)/T$ is negative.
5. c) No. The phase $-3\arctan\omega T$ reaches $-180^\circ$ at $\omega T = \sqrt{3}$. There $|L| = K/(1 + 3)^{3/2} = K/8$. The magnitude and the phase decrease, so the loop is stable exactly for $K < 8$. The third pole brings enough lag for the curve to cross the negative real axis.

## Drugače: Korak za korakom s številkami

Let us draw the asymptotic Bode plot for $G(s) = \dfrac{50(s + 2)}{s(s + 10)}$ with nothing but a pencil.

1. **The form with ones.** We take $2$ out of the numerator and $10$ out of the denominator: $G(s) = \dfrac{10\,(0.5s + 1)}{s\,(0.1s + 1)}$. The gain is $10$, not $50$.
2. **Corners.** A zero at $2$, a pole at $10$ (in $\mathrm{s^{-1}}$).
3. **Start.** At $\omega = 0.1$ we have $10/0.1 = 100$, which is $40\,\mathrm{dB}$. The slope is $-20\,\mathrm{dB}$ per decade.
4. **Up to the zero.** At $\omega = 2$ the asymptote is $10/2 = 5$, approximately $14\,\mathrm{dB}$. The zero corrects the slope to $0$.
5. **Up to the pole.** Up to $\omega = 10$ we stay at $14\,\mathrm{dB}$, then again $-20\,\mathrm{dB}$ per decade. The factor of $5$ down to the value $1$ is used up by $\omega = 50$: there we have $0\,\mathrm{dB}$.
6. **Correction.** At $\omega = 2$ the true value is $5\sqrt{2}/\sqrt{1.04} \approx 6.93$, approximately $16.8\,\mathrm{dB}$: the zero adds $3\,\mathrm{dB}$, the nearby pole subtracts $0.2$.
7. **Phase.** At $\omega = 2$ it is $-90^\circ + 45^\circ - 11.3^\circ = -56.3^\circ$.

:::risba graf
opis: The asymptotic magnitude plot for the worked example. From 40 dB at a frequency of 0.1 it falls to 14 dB at 2, is horizontal up to 10 and then falls, passing through 0 dB at 50.
x: -1 .. 2 | 1 | ω [s⁻¹]
y: -10 .. 45 | 10 | dB
višina: 210
oznake: ne
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakay: 30 | 30
oznakay: 40 | 40
oznakax: -1 | 0,1
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
črta: -1; 40 -> 0,301; 13,98 -> 1; 13,98 -> 2; -6,02 | siva črtkano
f: 20 - 20*x + 10*log(1 + 0,25*10^(2*x)) - 10*log(1 + 0,01*10^(2*x)) | modra debelo
točka: 0,301; 13,98 | zero | pod
točka: 1; 13,98 | pole | nad desno
točka: 1,699; 0 | 50 | pod levo
podnapis: Asymptotes (dashed) and true curve
:::

## Drugače: Uporaba v stroki

**Electronics.** The data sheet of an operational amplifier usually contains a Bode plot of the gain without feedback. For amplifiers compensated with a single dominant pole, the product of gain and frequency is constant in the region with a slope of $-20\,\mathrm{dB}$ per decade. In a non-inverting circuit a ten times greater gain therefore means an approximately ten times narrower band.

**Power engineering.** When planning the connection of a power plant to the grid, engineers can calculate or measure how the impedance depends on frequency. Peaks show resonances between cables, transformers and filters. If a harmonic falls on such a peak, the voltage of this harmonic can increase greatly, although its source is small.

**Mechanical engineering and mechatronics.** The servo drive of a machine tool is tuned so that the loop has a sufficient phase margin. Attention is paid to the flexibility of the spindle and the guideways: a mechanical resonance above the crossover frequency can raise the magnitude above $0\,\mathrm{dB}$ again. A narrow filter that reduces the magnitude at this frequency helps.

**Measurement in practice.** Instead of individual sine waves, a signal with increasing frequency or noise is often used and the response is calculated with the Fourier transform. A model is then determined from the measured plot, as in Example 4.

## Drugače: Bolj natančno

**Where the Nyquist criterion comes from.** The argument principle says: if a function $F$ has no zeros or poles on a closed curve, and inside it is differentiable everywhere except at any poles, then the number of times the image of $F$ winds around the origin is equal to the difference $Z - P$ (zeros minus poles inside, counted with multiplicity), in the same direction as we go round the curve.

We take $F(s) = 1 + L(s)$ and a curve that encloses the right half-plane: the imaginary axis and a large semicircle. The zeros of $F$ inside are the unstable poles of the closed loop, and the poles of $F$ are the unstable poles of the open loop. On the large semicircle $L \approx 0$. The encirclements of $0$ by $F$ are the encirclements of $-1$ by $L$. In the clockwise direction, therefore,

$$N = Z - P.$$

The closed loop is stable if and only if $Z = 0$. For a stable open loop, $P = 0$, this means $N = 0$, which is the theorem from the explanation. For an unstable open loop, however, the curve *must* encircle the point $-1$, namely $P$ times in the opposite direction. For $L = 2/(s - 1)$ we have $P = 1$. The curve is a circle from $-2$ to $0$ that encircles $-1$ once anticlockwise, so $N = -1$ and $Z = 0$. The closed loop does indeed have the pole $-1$.

**Magnitude and phase are not independent.** If a system is stable, has no zeros in the right half-plane and no dead time, and has a positive gain, the magnitude response uniquely determines the phase response. Such a system is **minimum-phase**. In a region where the slope is constant far enough on both sides, $-20n\,\mathrm{dB}$ per decade, the phase is approximately $-90^\circ n$. The dead-time factor $e^{-s\tau}$ and the fraction $\dfrac{1 - Ts}{1 + Ts}$ have magnitude $1$ at all frequencies, but they lower the phase. So in general you cannot judge the stability of a loop from the magnitude plot alone.

## Preveri se

? The figure shows the magnitude response of an amplifier. At the input there is a sine wave with an amplitude of $3.0\,\mathrm{V}$ and an angular frequency of $1000\,\mathrm{s^{-1}}$. What is the amplitude at the output in volts?
:::risba graf
opis: An asymptotic magnitude plot. Up to an angular frequency of 10 the level is 26 dB, then it falls by 20 dB per decade: at 100 it is 6 dB, at 1000 it is −14 dB.
x: 0 .. 3,3 | 1 | ω [s⁻¹]
y: -24 .. 34 | 10 | dB
višina: 230
oznake: ne
oznakay: -20 | −20
oznakay: -10 | −10
oznakay: 0 | 0
oznakay: 10 | 10
oznakay: 20 | 20
oznakay: 30 | 30
oznakax: 0 | 1
oznakax: 1 | 10
oznakax: 2 | 100
oznakax: 3 | 1000
črta: 0; 26 -> 1; 26 -> 3,3; -20 | modra debelo
točka: 1; 26 | 26 dB | nad desno
točka: 2; 6 | 6 dB | desno
točka: 3; -14 | −14 dB | levo
:::
= 0.60 | 0.03
~ 15 | You overlooked the minus: −14 dB means attenuation, not amplification.
~ 60 | You used the level at low frequencies, 26 dB, that is a gain of 20.
~ 0.12 | You divided the decibels by 10 instead of 20; that applies to a power ratio.
> At $1000\,\mathrm{s^{-1}}$ it is $-14\,\mathrm{dB}$, so the gain is $10^{-14/20} \approx 0.20$ and the amplitude $0.60\,\mathrm{V}$.

? A servomotor loop has a crossover frequency of $\omega_c = 20\,\mathrm{s^{-1}}$ and a phase margin of $40^\circ$. Estimate the greatest additional delay in milliseconds before the loop becomes unstable.
= 35 | 1
~ 2000 | You left the angle in degrees; convert it to radians before dividing.
~ 122 | You subtracted the margin from 180°; the delay may use up only the margin.
~ 50 | You calculated $1/\omega_c$ but did not take the phase margin into account.
> $40^\circ \approx 0.698\,\mathrm{rad}$, so $\tau = 0.698/20 \approx 0.035\,\mathrm{s}$.

? Why does the theorem on the frequency response require all the poles of $G$ to have a negative real part?
- Because otherwise $G(\mathrm{j}\omega)$ does not exist at any frequency.
~ It exists wherever $\mathrm{j}\omega$ is not a pole; for $1/(s - 1)$ even for all $\omega$.
- Because otherwise the frequency of the forced part of the response would change.
~ In a linear time-invariant system the forced part has the same frequency as the input, even if some pole is in the right half-plane.
+ Because only then does the transient die away at every frequency and for every initial phase of the input sine wave.
- Because we can calculate decibels only for stable systems.
~ We can calculate the logarithm of the absolute value for an unstable system too; we just cannot measure it this way.
> The terms $t^ke^{pt}$ die away if and only if $\operatorname{Re}p < 0$.

? A measurement of a stable first-order system: at very low frequencies the gain is $4$, at $\omega = 30\,\mathrm{s^{-1}}$ the gain is $2.83$ and the phase $-45^\circ$. Which system is this?
- $\dfrac{4}{30s + 1}$
~ The corner frequency is the reciprocal of the time constant; this system bends at $1/30\,\mathrm{s^{-1}}$.
+ $\dfrac{120}{s + 30}$
- $\dfrac{4}{s + 30}$
~ The static gain of this system is $4/30$, not $4$.
- $\dfrac{2.83}{s/30 + 1}$
~ The value $2.83$ is already reduced by $3\,\mathrm{dB}$; what belongs in the numerator is the gain at low frequencies.
> The phase $-45^\circ$ determines $1/T = 30\,\mathrm{s^{-1}}$. The system $\dfrac{4}{s/30 + 1}$ is the same as $\dfrac{120}{s + 30}$.

? At an event a microphone picks up the sound of its own loudspeaker, and a whistle at one single frequency is heard from the sound system. The technician turns down the gain and the whistle disappears. What has happened in the language of loops?
- With the gain reduced, the delay of the sound has decreased.
~ The delay is determined by the distance and the speed of sound; the gain knob does not change it.
+ At the frequency where the sound comes back in phase, the gain around the loop has fallen below $1$.
- The bandwidth of the loudspeaker has narrowed, so it could no longer reproduce the whistle.
~ The gain raises or lowers the whole magnitude plot; it does not change its shape or, with it, the band of the loudspeaker.
- The phase response has shifted by $180^\circ$ at all frequencies.
~ A positive gain factor does not change the phase.
> The oscillation is sustained if the signal comes back after one trip round the loop in phase and no smaller. When the gain around the loop is below $1$ at such frequencies, the whistle dies away.

:::simboli
G | transfer function | | | for $s = \mathrm{j}\omega$ the frequency response
G_1, G_2 | transfer functions of blocks in series | |
s | complex variable | | s^{-1}
\mathrm{j} | imaginary unit | |
\omega | angular frequency of the input | \omega = 2\pi f | s^{-1}
f | frequency | | Hz
t | time | | s
U | amplitude of the input | | | unit of the input quantity
u | input | |
y | output | |
\varphi | phase response | \varphi = \arg G(\mathrm{j}\omega) | rad | negative means a lag
Y_p | part of the output with the poles of the function $G$ | | | dies away in time
T | time constant | | s
T_1, T_2, T_i | time constants | | s
\omega_i | corner frequency | \omega_i = \frac{1}{T_i} | s^{-1}
R | resistance | | \Omega
C | capacitance | | F
L | open loop, in Example 2 inductance | | | inductance in H
K | gain | |
\omega_0 | natural angular frequency | | s^{-1}
\zeta | damping ratio | | –
x | frequency ratio | x = \frac{\omega}{\omega_0} | –
\omega_r | frequency of the resonant peak | \omega_r = \omega_0\sqrt{1 - 2\zeta^2} | s^{-1}
M_r | height of the resonant peak | M_r = \frac{1}{2\zeta\sqrt{1 - \zeta^2}} | –
\omega_c | crossover frequency | | s^{-1} | the open-loop magnitude there is $1$
\omega_\pi | frequency with a phase of $-180^\circ$ | | s^{-1}
g_m | gain margin | g_m = \frac{1}{\lvert L(\mathrm{j}\omega_\pi)\rvert} | –
\varphi_m | phase margin | \varphi_m = 180^\circ + \arg L(\mathrm{j}\omega_c) | °
\tau | delay, dead time | | s
\omega_b | bandwidth | | s^{-1} | the magnitude there falls by $3\,\mathrm{dB}$
N | number of encirclements of $-1$ | N = Z - P | – | in the clockwise direction
Z | number of unstable poles of the closed loop | | –
P | number of unstable poles of the open loop | | –
:::

<<RACUN
vrednost: 1/sqrt((1-(2*pi*50)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*50)^2) | 1.0019
vrednost: 1/sqrt((1-(2*pi*250)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*250)^2) | 1.0496
vrednost: 1/sqrt((1-(2*pi*1150)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*1150)^2) | 3.420
vrednost: 1/sqrt((1-(2*pi*20000)^2*2*10^(-8))^2+(4*10^(-5)*2*pi*20000)^2) | 0.003176
vrednost: 1/sqrt(1+(2*pi*100*0.0016)^2) | 0.7052
vrednost: 1/sqrt(1+(2*pi*1000*0.0016)^2) | 0.09898
vrednost: ln(9) | 2.197
vrednost: 1/sqrt(1+(2*pi*50*0.00033)^2) | 0.99467
vrednost: 0.2/sqrt(1+(2*pi*10000*0.00033)^2) | 0.009635
vrednost: atan(2*pi*50*0.00033)/(2*pi*50) | 0.0003288
vrednost: 1/sqrt(2*10^(-8)) | 7071.07
vrednost: sqrt(200)/100 | 0.1414
vrednost: sqrt(0.96/(2*10^(-8)))/(2*pi) | 1102.66
vrednost: 1/(2*sqrt(0.02*0.98)) | 3.571
vrednost: 20*ln(1/(2*sqrt(0.02*0.98)))/ln(10) | 11.06
enako: sqrt(200)/sqrt(2) | 10
enako: sqrt(500*6*1.2) | 60
vrednost: 10.2574*sqrt(1+0.01*10.2574^2)*sqrt(1+0.0004*10.2574^2) | 15.00
vrednost: 90-atan(1.02574)*180/pi-atan(0.205148)*180/pi | 32.68
vrednost: (-0.12+sqrt(0.0224))/0.004 | 7.4166
vrednost: 7.4166*sqrt(1+0.74166^2)*sqrt(1+0.148332^2) | 9.335
enako: 10/(sqrt(17)*sqrt(1.0625)) | 40/17
vrednost: 20*ln(40/17)/ln(10) | 7.432
vrednost: 10*0.167025+atan(60*0.167025) | 3.1416
vrednost: sqrt(1+(60*0.167025)^2) | 10.07
vrednost: 2*pi/0.167025 | 37.62
vrednost: 180-(sqrt(24)/6+atan(sqrt(24)))*180/pi | 54.76
vrednost: (pi-sqrt(24)/6-atan(sqrt(24)))*60/sqrt(24) | 11.70
vrednost: sqrt(20*20000) | 632.46
vrednost: 10/1.001 | 9.990
vrednost: sqrt(sqrt(2)-1) | 0.6436
vrednost: 20*sqrt(sqrt(2)-1) | 12.87
vrednost: 20/sqrt(sqrt(2)-1) | 31.08
vrednost: 20*sqrt(99) | 199.0
vrednost: 180-2*atan(sqrt(99))*180/pi | 11.48
enako: (1+3)^(3/2) | 8
vrednost: 5*sqrt(2)/sqrt(1.04) | 6.934
vrednost: -90+45-atan(0.2)*180/pi | -56.31
vrednost: 3*10^(-14/20) | 0.5986
vrednost: 40*pi/180/20 | 0.03491
vrednost: 4/sqrt(2) | 2.828
resi: 1+2/(s-1)=0 | s | -1
>>
