---
izvirnik: 6e1814c15309
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle from the measurement lab. The weak constant voltage of a sensor is covered by mains hum: an oscillation with frequency $50\,\mathrm{Hz}$, that is, with period $20\,\mathrm{ms}$, is added to it. So you replace each value by the average over a time window that slides along the signal. A $20\,\mathrm{ms}$ window removes the hum completely. A colleague suggests a $30\,\mathrm{ms}$ window: “A longer average, even smoother.” What will happen to the hum?

Before you read on, choose: (A) it disappears too; (B) it is left smaller, with peaks in the same places; (C) it is left smaller and on top of that **inverted**, so that the peaks are where the troughs used to be.

The correct answer is (C), and no look at the time course alone will easily tell you this. In the language of frequencies, however, the answer is a single line. The same language is used by telecommunications engineers when they determine how much bandwidth a bit takes up, by astronomers for the width of spectral lines, and by mechanical engineers when they test a structure with a hammer blow. The tool is called the **Fourier transform**. You already know the Fourier series for periodic signals; now we extend the same idea to signals that do not repeat.

## Razlaga

**1. Four experiments and a pattern.** We write the hum as $\cos\omega t$ and average it over a window of length $T$ centred at $t$:

$$\begin{aligned} &\frac1T\int_{t - T/2}^{t + T/2}\cos\omega\tau\,d\tau \\ &\quad = \frac{\sin(\omega T/2)}{\omega T/2}\cos\omega t. \end{aligned}$$

The calculation is short: the antiderivative is $\frac{\sin\omega\tau}{\omega}$, and the difference of the sines gives $2\sin\frac{\omega T}{2}\cos\omega t$. For $50\,\mathrm{Hz}$ we have $\frac{\omega T}{2} = 50\pi T$ and obtain:

| Window $T$ | $\frac{\omega T}{2}$ | Factor |
|---|---|---|
| $10\,\mathrm{ms}$ | $\frac{\pi}{2}$ | $0.637$ |
| $20\,\mathrm{ms}$ | $\pi$ | $0$ |
| $30\,\mathrm{ms}$ | $\frac{3\pi}{2}$ | $-0.212$ |
| $40\,\mathrm{ms}$ | $2\pi$ | $0$ |

Two things are worth noticing. The frequency has not changed; the oscillation has only been multiplied by a number. This number depends only on the window and the frequency, not on time. At $30\,\mathrm{ms}$ it is negative, so what remains is inverted: the window covers one whole oscillation, which cancels out, and another half oscillation, which prevails from the opposite side.

We can write the factor in a uniform way. If $h(\tau)$ is the weight of the window (here $\frac1T$ inside and $0$ outside), the factor at frequency $\omega$ equals $\int h(\tau)e^{-i\omega\tau}\,d\tau$. By Euler's formula $e^{-i\omega\tau} = \cos\omega\tau - i\sin\omega\tau$, and for a symmetric window the sine part cancels out. This integral deserves a name.

**2. Definition.** Let the function $f$ be **absolutely integrable**, that is, $\int_{-\infty}^\infty|f(t)|\,dt < \infty$. We write $f \in L^1$.

**Definition.** The **Fourier transform** of a function $f \in L^1$ is

$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt, \qquad \omega \in \mathbb{R}.$$

We write $F = \mathcal{F}\{f\}$. When $f$ is a signal in time, we call $F$ its **spectrum**, $|F|$ the **amplitude spectrum**, $\arg F$ the **phase spectrum** and $|F|^2$ the **energy spectrum**. The angular frequency $\omega$ and the frequency $\nu$ in hertz are related by $\omega = 2\pi\nu$.

**Theorem (basic properties).** If $f \in L^1$, then $F(\omega)$ exists for every real $\omega$, is continuous and bounded, $|F(\omega)| \le \int_{-\infty}^\infty|f(t)|\,dt$, and tends to $0$ as $\omega \to \pm\infty$ (the Riemann-Lebesgue lemma).

**Proof of the bound.** Since $|e^{-i\omega t}| = 1$, the integral of the absolute value $|f(t)e^{-i\omega t}|$ equals $\int|f(t)|\,dt$. The absolute value of the integral does not exceed it, so $|F(\omega)| \le \int|f(t)|\,dt$. Hence the integral converges absolutely for every $\omega$. $\square$

Where does the connection with the series come from? The coefficient of a periodic function is $\gamma_n = \frac1T\int_{-T/2}^{T/2}f e^{-in\omega_0t}\,dt$, so for a signal that is zero outside one period it is simply $\gamma_n = \frac1TF(n\omega_0)$. As the period grows, the harmonics become denser with spacing $\omega_0 = \frac{2\pi}{T}$, and the sum $\sum\gamma_ne^{in\omega_0t}$ becomes a Riemann sum for an integral. Since $\frac1T = \frac{\omega_0}{2\pi}$, a factor $\frac{1}{2\pi}$ appears in front of it. This is the path to the inverse:

**Theorem (inversion formula).** Let $f \in L^1$ be piecewise smooth on every bounded interval. Then for every $t$

$$\begin{aligned} &\lim_{W \to \infty}\frac{1}{2\pi}\int_{-W}^{W}F(\omega)e^{i\omega t}\,d\omega \\ &\quad = \frac{f(t^-) + f(t^+)}{2}. \end{aligned}$$

If $f$ is continuous and also $F \in L^1$, then $f(t) = \frac{1}{2\pi}\int_{-\infty}^\infty F(\omega)e^{i\omega t}\,d\omega$ for every $t$. Hence continuous functions with equal spectra are equal.

**3. A short signal, a wide spectrum.** Take a rectangular pulse of height $1$ on $[-a, a]$. Its spectrum is

$$F(\omega) = \int_{-a}^{a}e^{-i\omega t}\,dt = \frac{2\sin a\omega}{\omega},$$

and at $\omega = 0$ it is $F(0) = 2a$. Compare three widths (the duration of the pulse is $2a$, the last column is the first zero of the spectrum):

| $a$ | $2a$ | $F(0)$ | zero |
|---|---|---|---|
| $\frac12$ | $1$ | $1$ | $2\pi$ |
| $1$ | $2$ | $2$ | $\pi$ |
| $2$ | $4$ | $4$ | $\frac{\pi}{2}$ |

The product of the duration and the first zero is always $2\pi$. What you squeeze in time is stretched in frequency.

:::risba graf
opis: The spectrum of a rectangular pulse of height 1 on the interval from −a to a, for a = {a}. In the middle there is a high peak 2a, and to the left and right ever lower waves alternate. In the app you change half the duration, a, with a slider: a larger a gives a higher and narrower central peak.
x: -10 .. 10 | 2 | ω
y: -2 .. 6 | 1 | F
drsnik: a | 0,5 .. 3 | 0,25 | 1 | half the duration a
f: 2*sin(a*x)/x | modra
točka: pi/a; 0 | first zero | nad desno
podnapis: Spectrum of a pulse with half-duration a = {a}
:::

:::premisli
A telecommunications channel sends bits as rectangular pulses. You want to double the transmission rate, so you shorten each pulse to half its length. Predict what happens to the frequency band up to the first zero and to the value $F(0)$ if the height of the pulse stays the same.
---
The band doubles, since the product of the duration and the first zero is constant. $F(0)$ halves: it equals the area of the pulse $\int f\,dt$. Faster transmission therefore does not come for free; you pay for it with a wider band.
:::

**4. Exponential examples.** Let $a > 0$. For the one-sided signal $f(t) = e^{-at}$ for $t \ge 0$ and $0$ otherwise we get

$$F(\omega) = \int_0^\infty e^{-(a + i\omega)t}\,dt = \frac{1}{a + i\omega}.$$

For the two-sided $e^{-a|t|}$ the mirror-image half is added: $\frac{1}{a + i\omega} + \frac{1}{a - i\omega} = \frac{2a}{a^2 + \omega^2}$. The first spectrum is complex, because the signal is not symmetric. The second is real and even, because so is the signal.

**5. Rules of calculation.** Let $f, g \in L^1$ have the transforms $F$ and $G$. The rule for the sum is called linearity.

| Signal | Spectrum |
|---|---|
| sum: $\alpha f + \beta g$ | $\alpha F + \beta G$ |
| delay: $f(t - t_0)$ | $e^{-i\omega t_0}F(\omega)$ |
| modulation: $e^{i\omega_1t}f(t)$ | $F(\omega - \omega_1)$ |
| scaling: $f(ct)$, $c \ne 0$ | $\frac{1}{\lvert c\rvert}F\left(\frac{\omega}{c}\right)$ |
| derivative: $f'(t)$ | $i\omega F(\omega)$ |

**Derivation of the delay rule.** With the substitution $\tau = t - t_0$ we have $e^{-i\omega t} = e^{-i\omega t_0}e^{-i\omega\tau}$, so the factor $e^{-i\omega t_0}$ comes out of the integral, and what remains is $F(\omega)$. Since $e^{-i\omega t_0}$ has absolute value $1$, a delay changes only the phase; the amplitude spectrum does not know **when** the signal happened.

**Theorem (transform of the derivative).** If $f$ is continuous and piecewise smooth and $f, f' \in L^1$, then $\mathcal{F}\{f'\} = i\omega F(\omega)$.

**Proof.** Since $f' \in L^1$, $f(t) = f(0) + \int_0^tf'$ has limits as $t \to \pm\infty$. Since also $f \in L^1$, both limits are $0$. Integration by parts therefore has no boundary terms: $\int f'e^{-i\omega t}\,dt = i\omega\int fe^{-i\omega t}\,dt$. $\square$

**6. Convolution.** The moving average from the puzzle is a special case of a broader operation: every output value is a weighted sum of the input values.

**Definition.** The **convolution** of the functions $f, g \in L^1$ is

$$(f * g)(t) = \int_{-\infty}^\infty f(\tau)g(t - \tau)\,d\tau.$$

The integral exists for almost every $t$; if one of the functions is also bounded, then for every $t$. Read it like this: you reflect the second function, shift it by $t$, multiply it by the first and calculate the area. For two equal rectangles of width $1$ and height $1$ this area is the length of the overlap, so $1 - |t|$ for $|t| \le 1$ and $0$ otherwise. Two pulses with jumps produce a continuous triangle.

:::risba graf
opis: A dashed rectangular pulse of height 1 from −0.5 to 0.5 and its convolution with itself: a triangle from −1 to 1 with its peak of 1 at the point 0.
x: -2 .. 2 | 0,5 | t
y: 0 .. 1,5 | 0,5
črta: -2; 0 -> -0,5; 0 -> -0,5; 1 -> 0,5; 1 -> 0,5; 0 -> 2; 0 | siva črtkano
črta: -2; 0 -> -1; 0 -> 0; 1 -> 1; 0 -> 2; 0 | modra debelo
napis: 0,55; 0,9 | pulse | desno
napis: 0,85; 0,3 | convolution | desno
:::

What happens to the spectra? Let us try it on a familiar pair. We convolve the signal $e^{-at}$ ($t \ge 0$) with itself: for $t \ge 0$ we have $\int_0^te^{-a\tau}e^{-a(t-\tau)}\,d\tau = te^{-at}$. We calculate the spectrum of the result by parts: $\int_0^\infty te^{-(a+i\omega)t}\,dt = \frac{1}{(a + i\omega)^2}$, exactly the square of the original one. The pattern holds in general.

**Theorem (convolution theorem).** If $f, g \in L^1$, then also $f * g \in L^1$ and

$$\mathcal{F}\{f * g\} = F(\omega) \cdot G(\omega).$$

**Proof.** The double integral of the function $|f(\tau)||g(t - \tau)|$ equals $\int|f|\,d\tau \cdot \int|g|\,dt$ and is finite. Hence $f * g \in L^1$, and by Fubini's theorem we may change the order of integration:

$$\begin{aligned} &\mathcal{F}\{f * g\} \\ &\; = \int f(\tau)\left(\int g(t - \tau)e^{-i\omega t}\,dt\right)d\tau. \end{aligned}$$

By the delay rule the inner integral is $e^{-i\omega\tau}G(\omega)$. What remains is $G(\omega)\int f(\tau)e^{-i\omega\tau}\,d\tau = F(\omega)G(\omega)$. $\square$

A device that is linear and does not change with time works in just the same way: the output is the convolution of the input with a function $h$, called the **impulse response**, and in the spectrum the input is multiplied by $H = \mathcal{F}\{h\}$, the **frequency response**. Filtering is multiplication.

**7. Parseval's identity.** An experiment: for $f = e^{-|t|}$ we have $\int f^2\,dt = 2\int_0^\infty e^{-2t}\,dt = 1$. In the spectrum we have $\int_{-\infty}^\infty\frac{4}{(1 + \omega^2)^2}\,d\omega = 4 \cdot \frac{\pi}{2} = 2\pi$. The numbers differ by exactly the factor $2\pi$.

**Theorem (Parseval).** If $f \in L^1$ and $\int|f|^2\,dt < \infty$, then

$$\int_{-\infty}^\infty|f(t)|^2\,dt = \frac{1}{2\pi}\int_{-\infty}^\infty|F(\omega)|^2\,d\omega.$$

**Proof** (for a continuous $f$ for which also $F \in L^1$). The conjugated inversion formula is $\overline{f(t)} = \frac{1}{2\pi}\int\overline{F(\omega)}e^{-i\omega t}\,d\omega$. We insert it into $\int f\overline f\,dt$ and change the order, which Fubini allows because $f$ and $F$ are absolutely integrable:

$$\begin{aligned} &\int|f|^2\,dt = \\ &\frac{1}{2\pi}\int\overline{F(\omega)}\left(\int f(t)e^{-i\omega t}\,dt\right)d\omega. \end{aligned}$$

The expression in brackets is $F(\omega)$, so the integrand is $\overline{F}F = |F|^2$. $\square$

The left-hand side is called the **energy** of the signal. The identity says that $\frac{1}{2\pi}|F(\omega)|^2$ is the energy density with respect to angular frequency. For $e^{-|t|}$ the band $|\omega| \le 1$ accounts for $\frac12 + \frac1\pi = 0.818$, that is, $82\,\%$ of the energy.

:::premisli
You delay a signal by $5\,\mathrm{ms}$ and reverse its sign. Does its energy, distributed over the frequencies, change at all? Answer without calculating an integral.
---
No. The delay multiplies $F$ by a number of absolute value $1$, the reversal of sign by $-1$. $|F(\omega)|^2$ stays the same at every frequency. That is why you cannot uniquely recover a signal from the energy spectrum alone: the phase is missing.
:::

**8. The puzzle in one line.** The window $T$ has the frequency response $H(\omega) = \frac{\sin(\omega T/2)}{\omega T/2}$. It has zeros exactly where $T$ is a whole number of periods, and between them it changes sign. The $30\,\mathrm{ms}$ window covers one and a half periods, so it leaves $21\,\%$ of the hum with the opposite sign. Measuring instruments therefore choose $20\,\mathrm{ms}$ or a multiple of it, not just “as much as possible”. Lengthen the window from $10$ to $40\,\mathrm{ms}$ and follow the point at $50\,\mathrm{Hz}$ on the graph of the frequency response: it passes through zero at $20\,\mathrm{ms}$, after which the factor is negative and the average on the graph of the signal is inverted.

:::skica drsece-okno/brum
opis: Interactive sketch. On the left there is a hum with a period of 20 ms and the window over which we average, initially 10 ms long; the factor is 0.637. On the right is the frequency response of the window with a point at 50 Hz. The student changes the length of the window: at 20 and 40 ms the hum disappears, at 30 ms 21% of it remains and is inverted.
:::

## Rešeni primeri

### Example 1 (easier): a low-pass filter

A simple filter made of a resistor and a capacitor has the impulse response $h(t) = \frac{1}{\tau_0}e^{-t/\tau_0}$ for $t \ge 0$ and $0$ otherwise, with the time constant $\tau_0 = 2.0\,\mathrm{ms}$. What fraction of the amplitude does it let through at $50\,\mathrm{Hz}$, and by how much does it delay this oscillation?

**Podatki:** $h(t) = \frac{1}{\tau_0}e^{-t/\tau_0}$ for $t \ge 0$, $\tau_0 = 2.0\,\mathrm{ms}$, $\nu = 50\,\mathrm{Hz}$
**Iščemo:** $H(\omega)$, $|H|$ at $50\,\mathrm{Hz}$ and the delay $\Delta t$

:::formula
$\mathcal{F}\{e^{-at},\ t \ge 0\} = \frac{1}{a + i\omega}$; $\omega = 2\pi\nu$; the delay is $\Delta t = -\frac{\arg H}{\omega}$
:::

**Rešitev:**

1. We use the known pair with $a = \frac{1}{\tau_0}$ and linearity: $H(\omega) = \frac{1}{\tau_0} \cdot \frac{1}{1/\tau_0 + i\omega} = \frac{1}{1 + i\omega\tau_0}$.
2. At $50\,\mathrm{Hz}$ we have $\omega = 100\pi\,\mathrm{s^{-1}}$ and $\omega\tau_0 = 100\pi \cdot 0.002 = 0.628$.
3. The absolute value: $|H| = \frac{1}{\sqrt{1 + 0.628^2}} = 0.847$.
4. The phase is $-\arctan 0.628 = -0.561$. The minus sign means lagging.
5. The delay: $\Delta t = \frac{0.561}{100\pi} = 0.00179\,\mathrm{s}$.
6. Answer: the filter lets through $85\,\%$ of the amplitude of the hum and delays it by $1.8\,\mathrm{ms}$. For removing the hum, a moving average over $20\,\mathrm{ms}$ is a much better choice.

### Example 2: the spectrum of a single bit

A transmitter sends a bit as a rectangular pulse of height $3\,\mathrm{V}$ that lasts from $t = 2\,\mathrm{\mu s}$ to $t = 6\,\mathrm{\mu s}$. Find the spectrum, the frequency of the first zero in kilohertz and $\int_{-\infty}^\infty\frac{\sin^22\omega}{\omega^2}\,d\omega$.

**Podatki:** height $3\,\mathrm{V}$, start $2\,\mathrm{\mu s}$, end $6\,\mathrm{\mu s}$; we measure time in $\mathrm{\mu s}$, $\omega$ in $\mathrm{\mu s^{-1}}$
**Iščemo:** $F(\omega)$, the first zero $\nu_0$ and the value of the integral

:::formula
a pulse on $[-a, a]$ gives $\frac{2\sin a\omega}{\omega}$; $\mathcal{F}\{f(t - t_0)\} = e^{-i\omega t_0}F(\omega)$; $\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$
:::

**Rešitev:**

1. The centre of the pulse is $t_0 = 4$, half its duration $a = 2$. It is therefore the symmetric pulse delayed by $4\,\mathrm{\mu s}$.
2. The height $3$, the pulse $\frac{2\sin2\omega}{\omega}$ and the delay $e^{-4i\omega}$ together give $F(\omega) = \frac{6e^{-4i\omega}\sin2\omega}{\omega}$.
3. Check for $\omega \to 0$: $F(0) = 6 \cdot 2 = 12$, equal to the area $3 \cdot 4 = 12$ in $\mathrm{V\,\mu s}$.
4. The first zero: $2\omega = \pi$, so $\omega = \frac{\pi}{2}\,\mathrm{\mu s^{-1}}$ and $\nu_0 = \frac{\omega}{2\pi} = 0.25\,\mathrm{MHz}$, which is $250\,\mathrm{kHz}$. This is the reciprocal of the duration $4\,\mathrm{\mu s}$.
5. The energy in time: $\int f^2\,dt = 3^2 \cdot 4 = 36$. The phase drops out in $|F|^2$, so Parseval gives $36 = \frac{1}{2\pi}\int\frac{36\sin^22\omega}{\omega^2}\,d\omega$.
6. Hence $\int_{-\infty}^\infty\frac{\sin^22\omega}{\omega^2}\,d\omega = 2\pi$.
7. Answer: $F(\omega) = \frac{6e^{-4i\omega}\sin2\omega}{\omega}$, the first zero is at $250\,\mathrm{kHz}$, the integral is $2\pi$. We could not calculate the integral with an elementary antiderivative.

### Example 3 (harder): the width of a spectral line

A star emits light of a certain wavelength, which a spectrograph sees as a broadened line. Let $x$ be the distance from the centre of the line in nanometres. The intrinsic profile of the line is $q_1(x) = \frac{a}{\pi(a^2 + x^2)}$ with $a = 0.02\,\mathrm{nm}$ (physicists call it a Lorentzian profile). The spectrograph blurs it: it detects the convolution $q_1 * q_2$, where $q_2$ has the same form with $b = 0.05\,\mathrm{nm}$. Find the detected profile, its width at half maximum and $\int(q_1 * q_2)^2\,dx$.

**Podatki:** $q_1(x) = \frac{a}{\pi(a^2 + x^2)}$, $q_2(x) = \frac{b}{\pi(b^2 + x^2)}$, $a = 0.02\,\mathrm{nm}$, $b = 0.05\,\mathrm{nm}$
**Iščemo:** $q = q_1 * q_2$, the width at half maximum and $\int_{-\infty}^\infty q^2\,dx$

:::formula
$\mathcal{F}\{e^{-a|t|}\} = \frac{2a}{a^2 + \omega^2}$; $\mathcal{F}\{f * g\} = FG$; the inversion formula and Parseval's identity
:::

**Rešitev:**

1. Direct convolution requires a long decomposition into partial fractions, so we go to the spectrum. Here $x$ plays the role of time.
2. We do not yet know the transform of $q_1$, but we know the pair in the opposite direction. We calculate the inverse of the function $e^{-a|\omega|}$: the integral $\int e^{-a|\omega|}e^{i\omega x}\,d\omega$ is $\frac{2a}{a^2 + x^2}$, and after dividing by $2\pi$ we get exactly $q_1(x)$. The integral is the same as in the known pair, only the roles of the variables are swapped.
3. The functions $q_1$ and $e^{-a|\omega|}$ are continuous and absolutely integrable, so we also have $\mathcal{F}\{q_1\} = e^{-a|\omega|}$ and likewise $\mathcal{F}\{q_2\} = e^{-b|\omega|}$.
4. The convolution theorem: $\mathcal{F}\{q\}$ is the product $e^{-a|\omega|}e^{-b|\omega|}$, so $e^{-(a + b)|\omega|}$.
5. This is the transform of a profile of the same form with the parameter $a + b = 0.07\,\mathrm{nm}$. By uniqueness $q(x) = \frac{0.07}{\pi(0.07^2 + x^2)}$.
6. At half maximum $x^2 = (a + b)^2$, so $x = \pm0.07$ and the width is $2 \cdot 0.07 = 0.14\,\mathrm{nm}$. The intrinsic line has a width of $0.04\,\mathrm{nm}$.
7. Parseval: $\int q^2\,dx = \frac{1}{2\pi}\int e^{-2(a+b)|\omega|}\,d\omega$. The integral on the right is $\frac{1}{a + b}$, so the result is $\frac{1}{2\pi(a + b)}$.
8. We substitute: $\frac{1}{2\pi \cdot 0.07} = 2.27\,\mathrm{nm^{-1}}$.
9. Answer: the detected profile is again of the same form, with the parameter $0.07\,\mathrm{nm}$ and width $0.14\,\mathrm{nm}$, and the integral of the square is $2.27\,\mathrm{nm^{-1}}$. The parameters add up, so an astronomer obtains the intrinsic $a$ by subtracting the instrumental $b$ from the measured one.

### Example 4: your turn – a blow with an instrumented hammer

A mechanical engineer strikes a structure with a hammer that measures the force and observes which vibrations it excites. The force is a triangular pulse $p(t) = p_0(1 - |t|/b)$ for $|t| \le b$ and $0$ otherwise, where $p_0 = 2000\,\mathrm{N}$ and $b = 1\,\mathrm{ms}$. Up to what frequency does the pulse excite strongly, and how large is the spectrum at $500\,\mathrm{Hz}$ compared with $P(0)$?

**Podatki:** $p_0 = 2000\,\mathrm{N}$, $b = 1\,\mathrm{ms} = 0.001\,\mathrm{s}$, frequency $500\,\mathrm{Hz}$
**Iščemo:** $P(\omega)$, the first zero and the ratio $\frac{P}{P(0)}$ at $500\,\mathrm{Hz}$

:::formula
the triangle is the convolution of two rectangles of width $b$; $\mathcal{F}\{f * g\} = FG$
:::

**Rešitev:**

1. Let $r$ be a pulse of height $1$ on $\left[-\frac b2, \frac b2\right]$. The overlap of two such pulses has length $b - |t|$, so $p = \frac{p_0}{b}(r * r)$.
2. The spectrum of $r$ is $\frac{2\sin(\omega b/2)}{\omega}$, so $P(\omega) = \frac{p_0}{b} \cdot \frac{4\sin^2(\omega b/2)}{\omega^2}$. With the notation $z = \frac{\omega b}{2}$ we write this as $P = p_0b\,\frac{\sin^2z}{z^2}$.
3. $P(0) = p_0b$, so $2000 \cdot 0.001 = 2\,\mathrm{N\,s}$. This is the impulse of the force, the area of the triangle.
4. Take into account that $z = \frac{\omega b}{2} = \pi\nu b$, and find the first zero and the value at $500\,\mathrm{Hz}$.

:::premisli
Where is the first zero, and what is the ratio at $500\,\mathrm{Hz}$? What would happen with a softer tip, for which the blow lasts twice as long?
---
The zero: $\pi\nu b = \pi$, so $\nu = \frac1b = 1000\,\mathrm{Hz}$. At $500\,\mathrm{Hz}$ we have $\pi\nu b = \frac\pi2$ and the ratio $\frac{4}{\pi^2} = 0.405$, so $P = 0.81\,\mathrm{N\,s}$. A softer tip gives a zero already at $500\,\mathrm{Hz}$: a slower blow excites high frequencies only weakly.
:::

## Pogoste napake

- **“A longer window always smooths more.”** The conclusion holds for random noise, but for an oscillation what counts is how many periods the window covers. For $50\,\mathrm{Hz}$ a $30\,\mathrm{ms}$ window is worse than a $20\,\mathrm{ms}$ window. Before choosing, sketch $H(\omega)$ and find its zeros.
- **Wrong sign for a delay.** The signal $f(t - 3)$ happens later and has the factor $e^{-3i\omega}$. A student sees the minus in $t - 3$ and “reverses” it. Check the rule with the substitution $\tau = t - t_0$.
- **The spectrum of a product as the product of the spectra.** The product of the spectra corresponds to the **convolution** of the signals, not to their product. The product of two signals has the spectrum $\frac{1}{2\pi}(F * G)$.
- **A lost factor of $2\pi$.** Here $\frac{1}{2\pi}$ stands in the inverse and in Parseval's identity. Other books put it elsewhere or use $\nu$ instead of $\omega$. Before you take a pair from a table, check the definition.
- **The transform of a function that is not in $L^1$.** The integral $\int_{-\infty}^\infty e^{-i\omega t}\,dt$ for the constant $1$ does not converge. This definition does not cover such signals; you need the extension from the section “More precisely” or the Laplace transform.

## Povzetek

- **The Fourier transform** (spectrum) of an absolutely integrable function:

$$F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt$$

- **The inverse** has the factor $\frac{1}{2\pi}$ and the exponential $e^{i\omega t}$; at a jump it gives the midpoint of the jump.
- **Width**: a shorter signal has a wider spectrum; a pulse of duration $2a$ has its first zero at $\frac{\pi}{a}$.
- **A delay** by $t_0$ multiplies the spectrum by $e^{-i\omega t_0}$; the amplitude stays the same.
- **The derivative** becomes multiplication by $i\omega$.
- **Convolution** $(f * g)(t) = \int f(\tau)g(t - \tau)\,d\tau$ becomes a product of spectra:

$$\mathcal{F}\{f * g\} = F \cdot G$$

- **Parseval's identity** preserves energy:

$$\int|f|^2\,dt = \frac{1}{2\pi}\int|F|^2\,d\omega$$

## Za izpit

You must be able to state:

- the definition of the transform, the condition $f \in L^1$ and the proof of the bound $|F(\omega)| \le \int|f|\,dt$,
- the inversion formula with its conditions and its value at a jump,
- the derivation of the spectra of a rectangular pulse, $e^{-at}$ ($t \ge 0$) and $e^{-a|t|}$,
- the rules for a delay and for the derivative, with proofs,
- the convolution theorem with proof (where we use Fubini's theorem),
- Parseval's identity with proof and its meaning for energy.

### Task 1

A robot arm is to follow the desired path $x(t) = e^{-|t|}$ (time in seconds, displacement in centimetres), but movements that are too fast wear out the drive. So we choose the actual path $y(t)$ that, for $\lambda = 4\,\mathrm{s^2}$, minimises

$$J[y] = \int_{-\infty}^\infty\left((y - x)^2 + \lambda y'^2\right)dt.$$

(a) Use Parseval's identity to show that the optimal spectrum is $Y = \frac{X}{1 + \lambda\omega^2}$. (b) Find $y(t)$. (c) Calculate the minimum value of $J$ and compare it with the paths $y = x$ and $y = 0$.

**Rešitev:**

1. (a) Let $X$ and $Y$ be the spectra of the paths $x$ and $y$. The derivative $y'$ corresponds to $i\omega Y$, so by Parseval $2\pi J$ is the integral of the function $|Y - X|^2 + \lambda\omega^2|Y|^2$ over all $\omega$.
2. $X$ is a real function, because $x$ is even. Completing the square at fixed $\omega$ gives the integrand as the sum of the terms $(1 + \lambda\omega^2)\left|Y - \frac{X}{1 + \lambda\omega^2}\right|^2$ and $\frac{\lambda\omega^2}{1 + \lambda\omega^2}X^2$.
3. The second term does not depend on $Y$, the first is non-negative. The minimum occurs exactly when the first term is $0$ everywhere, that is, for $Y = \frac{X}{1 + \lambda\omega^2}$.
4. (b) $X = \frac{2}{1 + \omega^2}$, so $Y = \frac{2}{(1 + \omega^2)(1 + 4\omega^2)}$.
5. Partial fractions in the variable $\omega^2$: the fraction $\frac{1}{(1 + \omega^2)(1 + 4\omega^2)}$ equals $\frac43 \cdot \frac{1}{1 + 4\omega^2} - \frac13 \cdot \frac{1}{1 + \omega^2}$.
6. The inverses: $\frac{2}{1 + \omega^2}$ corresponds to $e^{-|t|}$. From the pair with $a = \frac12$, which is $\frac{1}{1/4 + \omega^2} = \frac{4}{1 + 4\omega^2}$, it follows that $\frac{1}{1 + 4\omega^2}$ corresponds to $\frac14e^{-|t|/2}$.
7. The coefficient of $e^{-|t|/2}$ is $2 \cdot \frac43 \cdot \frac14 = \frac23$, so $y(t) = \frac23e^{-|t|/2} - \frac13e^{-|t|}$.
8. Check: $y(0) = \frac23 - \frac13 = \frac13$. The areas are equal, as $Y(0) = X(0)$ requires: $2\left(\frac43 - \frac13\right) = 2$.
9. (c) The minimum value is $J_{\min} = \frac{1}{2\pi}\int X\left(X - Y\right)d\omega$, since $\frac{\lambda\omega^2}{1 + \lambda\omega^2}X = X - Y$. Because $X$ and $Y$ are real, in time this is $\int x(x - y)\,dt$.
10. The first part is $\int x^2\,dt = 1$. The second is $\int xy\,dt$, which because of evenness is twice the integral from $0$ to $\infty$. There $xy = \frac23e^{-3t/2} - \frac13e^{-2t}$, so we get $2\left(\frac49 - \frac16\right) = \frac59$. So $J_{\min} = 1 - \frac59 = \frac49$.
11. Comparison: for $y = x$ we have $J = 4\int x'^2\,dt = 4$, for $y = 0$ we have $J = \int x^2\,dt = 1$.
12. Answer: the optimal path is $y = \frac23e^{-|t|/2} - \frac13e^{-|t|}$ with cost $\frac49$. The sharp peak of the desired path is replaced by a lower, rounded one; the derivative of $y$ is continuous at $0$. The smoothing is a low-pass filter $\frac{1}{1 + \lambda\omega^2}$.

### Task 2

A sound-processing program adds an echo by convolving a recording $f$ with the response of a hall $g$. (a) State precisely and prove the convolution theorem. (b) Use it to show that $f * g = g * f$ for continuous bounded $f, g \in L^1$. (c) Justify whether an echo can create a frequency that is not in the recording.

**Rešitev:**

1. (a) Theorem: if $f, g \in L^1$, then $f * g \in L^1$ and $\mathcal{F}\{f * g\}(\omega) = F(\omega)G(\omega)$ for every $\omega$.
2. Proof: we integrate $|f(\tau)g(t - \tau)|$ first with respect to $t$. We get $|f(\tau)|\int|g|\,dt$, since a shift does not change the area. Then with respect to $\tau$: the result $\int|f|\,d\tau \cdot \int|g|\,dt$ is finite. Hence $f * g$ is absolutely integrable and Fubini's theorem allows the change of order.
3. After the change, the inner integral is $\int g(t - \tau)e^{-i\omega t}\,dt$. With the substitution $s = t - \tau$ it equals $e^{-i\omega\tau}G(\omega)$.
4. What remains is $G(\omega)\int f(\tau)e^{-i\omega\tau}\,d\tau$, that is, $F(\omega)G(\omega)$. $\square$
5. (b) Multiplication of numbers is commutative: $FG = GF$. The convolutions $f * g$ and $g * f$ therefore have the same spectrum. For continuous bounded $f, g \in L^1$ both convolutions are continuous, so by uniqueness they are equal at every point.
6. (c) If $F(\omega_1) = 0$, then also $F(\omega_1)G(\omega_1) = 0$, regardless of $G$.
7. Answer: convolution does not create frequencies; it can only amplify or weaken an individual frequency or change its phase. If new frequencies appear in the recording, the device is not linear or it changes with time (distortion).

### Task 3

The image of a star along one axis is described by the profile $f_\sigma(x) = \frac{1}{\sigma\sqrt{2\pi}}e^{-x^2/(2\sigma^2)}$; we measure $x$ in arcseconds (symbol $″$, $\frac{1}{3600}$ of a degree). (a) Using a differential equation, derive $\mathcal{F}\{f_\sigma\} = e^{-\sigma^2\omega^2/2}$; take $\int f_\sigma\,dx = 1$. (b) The atmosphere blurs the image with $\sigma_1 = 0.3″$, the optics with $\sigma_2 = 0.4″$; the overall profile is the convolution. Find the overall $\sigma$ and the ratio of the peak values with and without the optical blur.

**Rešitev:**

1. (a) We differentiate: $f_\sigma'(x) = -\frac{x}{\sigma^2}f_\sigma(x)$.
2. The left-hand side has the transform $i\omega F(\omega)$.
3. For the right-hand side we differentiate $F$ with respect to $\omega$: $F'(\omega) = \int(-ix)f_\sigma e^{-i\omega x}\,dx$, so $\mathcal{F}\{xf_\sigma\} = iF'(\omega)$. Differentiation under the integral is allowed, because $|x|f_\sigma \in L^1$.
4. The equation: $i\omega F = -\frac{i}{\sigma^2}F'$, so $F' = -\sigma^2\omega F$.
5. The solution is $F(\omega) = F(0)e^{-\sigma^2\omega^2/2}$ and $F(0) = \int f_\sigma\,dx = 1$. $\square$
6. (b) The convolution theorem: the spectra $e^{-\sigma_1^2\omega^2/2}$ and $e^{-\sigma_2^2\omega^2/2}$ multiply to give $e^{-(\sigma_1^2 + \sigma_2^2)\omega^2/2}$.
7. The profile is again of the same form with $\sigma = \sqrt{0.3^2 + 0.4^2} = 0.5$, that is, $0.5″$.
8. The peak value is $\frac{1}{\sigma\sqrt{2\pi}}$, so the ratio is $\frac{0.3}{0.5} = 0.6$.
9. Answer: the overall blur is $0.5″$, and the peak falls to $60\,\%$. For this form the **squares** of the widths add up, whereas for the profiles from Example 3 it is the widths themselves. The shape of the profile is therefore not an unimportant detail.

## Drugače: Korak za korakom s številkami

You can repeat the puzzle by hand. Every second a sensor records a temperature that oscillates with a period of four measurements: $14, 10, 6, 10, 14, 10, 6, 10, \dots$ The average is $10$, the amplitude of the oscillation $4$.

1. **A window of four measurements.** $\frac{14 + 10 + 6 + 10}{4} = 10$. Wherever you start, the sum is the same; the oscillation disappears.
2. **A window of six, starting at 14.** The sum is $64$, the average $\frac{64}{6} = 10.67$.
3. **A window of six, starting at 6.** The sum is $56$, the average $\frac{56}{6} = 9.33$.
4. **Where is the centre of the window?** In step 2 the window covers measurements $0$ to $5$, and its centre is at $2.5$. There the signal is between $6$ and $10$, so in a trough. But the average is **above** $10$. The oscillation has been inverted.
5. **How large is the factor?** At $t = 2.5$ the oscillation $4\cos\frac{\pi t}{2}$ has the value $-2.83$, and the deviation of the average is $+0.67$. The ratio is $\frac{0.667}{-2.83} = -0.236$.
6. **Comparison with the continuous calculation.** The window covers one and a half periods, so the continuous factor is $\frac{\sin1.5\pi}{1.5\pi} = -0.212$. The small difference arises because we replaced the integral by six points.

In computer signal processing, a sum over points instead of an integral is the rule; the corresponding transform is called the discrete Fourier transform.

## Drugače: Uporaba v stroki

- **Telecommunications.** The modulation $e^{i\omega_1t}f(t)$ moves the spectrum to the carrier frequency $\omega_1$. In this way several stations share the same space, each in its own band; shortening the bits requires a wider band.
- **Measurement electronics.** Digital voltmeters integrate over whole mains periods so that the hum cancels out. In $60\,\mathrm{Hz}$ networks a $16.7\,\mathrm{ms}$ window is suitable, while a $100\,\mathrm{ms}$ window suits both.
- **Mechanical engineering.** The ratio of the spectrum of the response to the spectrum of the hammer blow is the frequency response of the structure. Its peaks show the natural frequencies before the machine is even started.
- **Astronomy and optics.** A telescope image is the convolution of the true image with the blur of the instrument. By dividing the spectra the image can be partly sharpened, but where the spectrum of the instrument is almost zero, this amplifies the noise.
- **Computer science.** The fast Fourier transform calculates the spectrum of $n$ points with on the order of $n\log n$ operations instead of $n^2$. That is why long convolutions are calculated as a product of spectra.

## Drugače: Bolj natančno

**Extension to $L^2$.** The function $\frac{\sin t}{t}$ is not in $L^1$, but it has finite energy. Plancherel's theorem says that the transform extends uniquely and continuously from $L^1 \cap L^2$ to the whole of $L^2$, where it is invertible and, up to the factor $2\pi$, preserves the inner product: $\int f\overline g\,dt = \frac{1}{2\pi}\int F\overline G\,d\omega$. Parseval's identity is the case $g = f$.

**The uncertainty principle.** The inverse relation between the widths from step 3 has a precise form. If $\int|f|^2 = 1$ and $\sigma_t$, $\sigma_\omega$ denote the standard deviations of the densities $|f|^2$ and $\frac{1}{2\pi}|F|^2$, then $\sigma_t\sigma_\omega \ge \frac12$. Equality is attained only by the Gaussian shape. In quantum mechanics this is Heisenberg's inequality for position and momentum.

**A constant and a pure sine.** They are not in $L^1$, nor do they have finite energy. We treat them in the space of generalised functions, where $\mathcal{F}\{1\} = 2\pi\delta(\omega)$ and $e^{i\omega_1t}$ has the spectrum $2\pi\delta(\omega - \omega_1)$; $\delta$ is the Dirac delta, concentrated at a single point. From this point of view a Fourier series is a spectrum made up entirely of isolated lines.

**Conventions.** With $\nu$ instead of $\omega$ the definition reads $\hat f(\nu) = \int f(t)e^{-2\pi i\nu t}\,dt$. Then there is no factor in the inverse or in Parseval's identity. The symmetric form puts $\frac{1}{\sqrt{2\pi}}$ in front of both integrals; the convolution theorem then acquires an additional factor $\sqrt{2\pi}$.

## Preveri se

? Which statement holds for every real function $f \in L^1$ and its spectrum $F$?
- $F(\omega)$ is a real number for every $\omega$.
~ This holds for even functions. The one-sided $e^{-at}$ has the complex spectrum $\frac{1}{a + i\omega}$.
+ $F(0) = \int_{-\infty}^\infty f(t)\,dt$
- $F$ is always absolutely integrable.
~ The spectrum of a rectangular pulse decreases as $\frac{1}{\omega}$ and is not in $L^1$, although the pulse is.
- If we delay the signal, $|F(\omega)|$ changes.
~ A delay multiplies $F$ by $e^{-i\omega t_0}$, which has absolute value $1$; only the phase changes.
> At $\omega = 0$ we have $e^{-i\omega t} = 1$, so $F(0)$ is the signed area under the signal.

? The displacement of a shock absorber is described by $f(t) = e^{-3|t|}$ ($t$ in seconds). What is the spectrum $F(\omega)$ at $\omega = 4\,\mathrm{s^{-1}}$? Enter a decimal number.
= 0.24 | 0
~ 0.04 | This is $\frac{1}{a^2 + \omega^2}$; $2a = 6$ is missing in the numerator.
~ 0.12 | The numerator is $a$ instead of $2a$: you took into account only the real part of one half of the signal.
~ 0.32 | You used $2\omega = 8$ instead of $2a = 6$ in the numerator.
> $F(4) = \frac{2 \cdot 3}{3^2 + 4^2} = \frac{6}{25} = 0.24$.

? A signal is $f(t) = e^{-2(t - 3)}$ for $t \ge 3$ and $0$ otherwise. A student calculates: (1) the undelayed signal $e^{-2t}$ for $t \ge 0$ has the spectrum $\frac{1}{2 + i\omega}$; (2) the delay by $3$ gives $F(\omega) = \frac{e^{3i\omega}}{2 + i\omega}$; (3) therefore $|F(0)| = \frac12$. Where is the mistake?
- in step (1)
~ $\int_0^\infty e^{-(2 + i\omega)t}\,dt = \frac{1}{2 + i\omega}$; the step is correct.
+ in step (2)
- in step (3)
~ At $\omega = 0$ the exponential factor is $1$, so the value $\frac12$ is right despite the earlier mistake.
- there is no mistake
~ Check with the substitution $\tau = t - 3$: $e^{-3i\omega}$ comes out of $e^{-i\omega(\tau + 3)}$.
> A delay by $t_0$ gives the factor $e^{-i\omega t_0}$, so $F(\omega) = \frac{e^{-3i\omega}}{2 + i\omega}$. A check at $\omega = 0$ does not reveal this mistake.

? The figure shows the spectra of two rectangular pulses with equal area, A (solid line) and B (dashed). How do the durations of the pulses differ?
:::risba graf
opis: Two spectra with the same peak of 1 at ω = 0. The solid curve A has its first zeros at −π and π, the dashed curve B at −π/2 and π/2, so B is narrower.
x: -7 .. 7 | 1 | ω
y: -0,5 .. 1,25 | 0,25 | F
f: sin(x)/x | modra
f: sin(2*x)/(2*x) | oranžna črtkano
točka: 3,1416; 0 | π | nad desno
točka: 1,5708; 0 | π/2 | pod levo
napis: 1,7; 0,65 | A | desno
napis: 0,95; 0,3 | B | levo
:::
- Pulse A lasts twice as long.
~ A wider spectrum does not mean a longer signal. The duration and the width of the spectrum are inversely related.
+ Pulse B lasts twice as long.
- They last equally long, because their spectra have the same peak.
~ The same peak $F(0)$ means an equal area of the pulses, not an equal duration.
- Pulse B lasts four times as long.
~ The zeros are at $\pi$ and $\frac\pi2$, so the ratio is $2$, not $4$.
> The first zero is at $\omega = \frac{2\pi}{\text{duration}}$. For A the duration is $2$, for B $4$. Because the areas are equal, pulse B is half as high.

? A vibration meter is disturbed by two oscillations: mains hum with period $20\,\mathrm{ms}$ and the rotation of a shaft with period $12\,\mathrm{ms}$. What is the shortest moving-average window that completely removes both? Enter it in milliseconds.
= 60 ms | 0
~ 32 | You added the periods. $32\,\mathrm{ms}$ does not contain a whole number of oscillations of either one.
~ 16 | The average of the two periods does not cancel either oscillation.
~ 240 | This window works, but it is not the shortest; the product of the periods is not necessarily the lowest common multiple.
~ 20 | This removes the hum, but it covers $\frac{20}{12}$ of a period of the shaft's rotation, which remains.
> The window must contain a whole number of both periods. The lowest common multiple of $20$ and $12$ is $60$: three oscillations of the hum and five revolutions of the shaft.

:::simboli
f | the signal being transformed | |
F | spectrum (Fourier transform) of the signal $f$ | F(\omega) = \int_{-\infty}^\infty f(t)e^{-i\omega t}\,dt |
g | second signal | |
G | spectrum of the signal $g$ | |
t | time | | s
\tau | integration variable (time) | | s
t_0 | delay of the signal | | s
\omega | angular frequency | \omega = 2\pi\nu | s^{-1}
\nu | frequency | \nu = \frac{\omega}{2\pi} | Hz
T | length of the window; for the series, the period | | s
W | limit of integration with respect to frequency | | s^{-1}
a | half the duration of the pulse; for the exponential function the rate of decay | | | a positive number
b | in Example 3 the width of the instrument, in Example 4 half the duration of the blow | |
h | impulse response | |
H | frequency response | H = \mathcal{F}\{h\} |
\alpha, \beta | coefficients of a linear combination | |
c | time-scaling factor | | – | different from $0$
\tau_0 | time constant of the filter | | s
q_1, q_2, q | intrinsic, instrumental and detected profiles of the line | | nm^{-1}
x | distance from the centre of the line; in Task 1 the desired path | |
p | force of the blow | | N
p_0 | maximum force of the blow | | N
z | abbreviation for $\frac{\omega b}{2}$ | |
P | spectrum of the force of the blow | | N\,s
r | rectangular pulse of height $1$ | |
J | cost of the path in Task 1 | |
y | actual path of the robot arm | | cm
y' | velocity of the robot arm | | cm/s
\lambda | weight of the velocity in the cost | | s^2
X, Y | spectra of the paths $x$ and $y$ | |
\sigma | width parameter of the Gaussian profile | |
\pi | the number pi | | | $\pi \approx 3.14$
e | Euler's number | | | $e \approx 2.718$
i | imaginary unit | | | $i^2 = -1$
d | differential symbol in an integral | |
:::

<<RACUN
enako: sin(pi/2)/(pi/2) | 2/pi
vrednost: 2/pi | 0.637
vrednost: sin(1.5*pi)/(1.5*pi) | -0.212
integral: cos(2*t) | t | -1 | 1 | sin(2)
vrednost: 0.2*pi | 0.628
vrednost: 1/sqrt(1+(0.2*pi)^2) | 0.847
vrednost: atan(0.2*pi) | 0.561
vrednost: atan(0.2*pi)/(100*pi)*1000 | 1.79
integral: 9 | t | 2 | 6 | 36
integral: 4/(1+x^2)^2 | x | -oo | oo | 2*pi
integral: 2*exp(-2*t) | t | 0 | oo | 1
vrednost: 1/2+1/pi | 0.818
vrednost: 1/(2*pi*0.07) | 2.27
vrednost: 4/pi^2 | 0.405
vrednost: 8/pi^2 | 0.81
enako: 1/((1+u)*(1+4*u)) | -1/(3*(1+u))+4/(3*(1+4*u))
integral: 2*exp(-t)*(2/3*exp(-t/2)-1/3*exp(-t)) | t | 0 | oo | 5/9
enako: 1-5/9 | 4/9
integral: 8*exp(-2*t) | t | 0 | oo | 4
odvod: exp(-s^2*w^2/2) | w | -s^2*w*exp(-s^2*w^2/2)
enako: sqrt(0.3^2+0.4^2) | 0.5
vrednost: 64/6 | 10.67
vrednost: 56/6 | 9.33
enako: 6/25 | 0.24
>>
