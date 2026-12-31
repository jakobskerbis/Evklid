---
izvirnik: a80ec8a058e1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A packaging line needs a new belt drive. After every package the belt stops and is started again to $120\,\mathrm{rad/s}$, and the robot may pick up the package only once the speed has settled. There are two drives to choose from:

- drive A reaches $20\,\mathrm{rad/s}$ at $1\,\mathrm{V}$ and costs €$600$;
- drive B reaches $10\,\mathrm{rad/s}$ at $1\,\mathrm{V}$ and costs €$1500$.

A fellow student decides within seconds: “Drive A has twice the gain, so it will reach the right speed twice as fast. And it is cheaper too.”

The first sentence is wrong, although it sounds convincing. The gain tells you *where* the speed settles, but not *when*. The second piece of information is hidden in the **transfer function** of the drive. From it you can read how quickly the system responds, whether it oscillates while doing so, and whether it settles at all. At the end you will even use it to calculate how many days the more expensive drive takes to pay for itself. The same notation applies to a water heater, an electrical filter, a robot joint and an antenna.

## Razlaga

### Starting point: an element that responds immediately

A sensor is often described by a single number, its sensitivity or **gain** $K$. If the input is $u$, the output is

$$y = K u$$

Such a description is **static**: at every moment the output depends only on the input at the same moment. For a thermometer that has been standing in a room for a long time, this is fine. For a motor that you have just switched on, it is not: the voltage jumps in an instant, but the speed cannot, because the rotor has inertia.

We will build the transfer function by keeping it next to this simple $K$ all the time and looking for the differences.

### First difference: the output lags

A system that lags is described by a differential equation. For the speed of a motor, a first-order equation is a good approximation:

$$T y'(t) + y(t) = K u(t)$$

When the speed settles, $y' = 0$ and what remains is exactly the old static description $y = Ku$. The new term $T y'$ therefore describes only the transient. The number $T > 0$ has the unit of a second and is called the **time constant**.

**Definition.** A system with input $u$ and output $y$ is **linear and time-invariant** (LTI) if, with zero initial state, the following hold:

- the input $c_1 u_1 + c_2 u_2$ corresponds to the output $c_1 y_1 + c_2 y_2$ (superposition);
- the delayed input $u(t - t_0)$ corresponds to the equally delayed output $y(t - t_0)$.

A linear differential equation with constant coefficients has both properties. An equation with a term $y^2$ does not have the first one, and an equation with a coefficient that varies with time does not have the second.

### Second difference: a function instead of a number

We would like to write the differential equation as simply as $y = Ku$. This is made possible by the **Laplace transform**, which assigns to a function of time $f(t)$, $t \ge 0$, a function of the variable $s$:

$$F(s) = \int_0^\infty e^{-st} f(t)\,dt$$

The variable $s$ is a complex number with the unit $\mathrm{s^{-1}}$. You need only three pairs:

| $f(t)$ | $F(s)$ |
|---|---|
| $1$ (unit step) | $\dfrac{1}{s}$ |
| $e^{pt}$ | $\dfrac{1}{s - p}$ |
| $t\,e^{pt}$ | $\dfrac{1}{(s - p)^2}$ |

and one rule: a derivative becomes multiplication by $s$.

**Derivation.** Integration by parts gives

$$\begin{aligned}\int_0^\infty e^{-st} f'(t)\,dt &= \left[e^{-st} f(t)\right]_0^\infty \\ &\quad + s \int_0^\infty e^{-st} f(t)\,dt\end{aligned}$$

For a sufficiently large real part of $s$ the value at the upper limit is zero, so the transform of the derivative is $sF(s) - f(0)$.

Let us apply the rule to the equation of a motor that is initially at rest, $y(0) = 0$. We obtain $T s\,Y(s) + Y(s) = K\,U(s)$, so

$$Y(s) = \frac{K}{Ts + 1}\,U(s)$$

The form is once again “the output is something times the input”. In place of the number $K$ there is now a function.

**Definition.** The **transfer function** of an LTI system is the ratio of the Laplace transforms of the output and the input **with zero initial conditions**:

$$G(s) = \frac{Y(s)}{U(s)}$$

The equation

$$\begin{aligned}&a_n y^{(n)} + \dots + a_0 y \\ &\quad = b_m u^{(m)} + \dots + b_0 u\end{aligned}$$

corresponds to a fraction of two polynomials

$$G(s) = \frac{b_m s^m + \dots + b_1 s + b_0}{a_n s^n + \dots + a_1 s + a_0}$$

The transfer function is a property of the system. It does not depend on the input, although the input appears in the definition: if you double $U$, $Y$ doubles as well. The degree of the denominator $n$ is the **order** of the system (if the fraction has no common factors). For real devices $m \le n$; we then say that $G$ is **proper**.

### Third difference: the gain tells you where, the pole tells you how fast

**Definition.** Let $G$ be a fraction in lowest terms. The **zeros** of the system are the zeros of the numerator, and the **poles** of the system are the zeros of the denominator. The **static gain** is $G(0)$ if $0$ is not a pole.

For the motor, $G(0) = K$, and the only pole is

$$p = -\frac{1}{T}$$

To separate their roles, we apply a step of size $u_0$ to the input, so $U(s) = u_0/s$. We split the output into partial fractions:

$$\begin{aligned}Y(s) &= \frac{K u_0}{s(Ts + 1)} \\ &= K u_0\left(\frac{1}{s} - \frac{1}{s + 1/T}\right)\end{aligned}$$

Using the table we read off the **step response**:

$$y(t) = K u_0\left(1 - e^{-t/T}\right)$$

The gain $K$ is outside the bracket and only stretches the graph vertically. Time appears only in the ratio $t/T$. The same table therefore applies to every first-order system with such a transfer function (without a zero):

| $t$ | fraction of the final value |
|---|---|
| $T$ | $63.2\,\%$ |
| $2T$ | $86.5\,\%$ |
| $3T$ | $95.0\,\%$ |
| $4T$ | $98.2\,\%$ |

The **settling time** is the time after which the output stays within an agreed band around the final value, usually $\pm 2\,\%$. For a first-order system it is $T \ln 50 \approx 3.9\,T$, in practice rounded to $4T$.

Let us return to the two drives. A measurement shows $T_A = 0.4\,\mathrm{s}$ and $T_B = 0.1\,\mathrm{s}$. Drive A is given $6\,\mathrm{V}$ and drive B $12\,\mathrm{V}$, so that both end at $120\,\mathrm{rad/s}$.

:::risba graf
opis: Step responses of the drives, time from 0 to 2 seconds, speed from 0 to 140 radians per second. Both curves start at 0 and approach 120. The curve of drive B with time constant 0.1 s is near the top already after 0.4 s, the curve of drive A with time constant 0.4 s only after about 1.6 s. At a time of one time constant each of them is at 75.9.
x: 0 .. 2 | 0,4 | t [s]
y: 0 .. 140 | 20 | ω [rad/s]
višina: 260
črta: 0; 120 -> 2; 120 | črtkano siva
f: 120*(1-exp(-x/0,4)) | modra
f: 120*(1-exp(-x/0,1)) | oranžna debelo
točka: 0,1; 75,85 | T_B | desno | oranžna
točka: 0,4; 75,85 | T_A | desno | modra
napis: 0,5; 122 | drive B | nad | oranžna
napis: 0,95; 100 | drive A | desno | modra
podnapis: Same final speed, different time constant
:::

The drive with the smaller gain is four times faster. The fellow student's reasoning fails because he tried to read from $K$ something that is written in the pole.

:::premisli
You double the voltage of drive A from $6\,\mathrm{V}$ to $12\,\mathrm{V}$. What happens to the time in which it reaches $95\,\%$ of its new final speed?
---
Nothing, it stays at about $3T = 1.2\,\mathrm{s}$. The system is linear: the whole curve doubles, including its final value. The pole $-1/T$ does not depend on the input. It would only reach the *old* final speed sooner, but it would not stop there.
:::

Where the output is heading can sometimes be read directly from $Y(s)$, without the inverse transform.

**Theorem (final value theorem).** If all poles of the function $sY(s)$ have a negative real part, then the limit exists and

$$\lim_{t \to \infty} y(t) = \lim_{s \to 0} s\,Y(s)$$

For a step $U(s) = u_0/s$ and a system with all its poles in the left half-plane we obtain $y(\infty) = G(0)\,u_0$. You must not leave out the condition. For $G(s) = \dfrac{1}{s - 1}$ the formula would give $-u_0$, whereas the true response $u_0(e^t - 1)$ grows without bound.

### Fourth difference: poles can be complex

A single real pole cannot produce oscillation. A second-order system, for example a mass on a spring with a damper or an electrical circuit with an inductor and a capacitor, can. We write it in the standard form

$$G(s) = \frac{K \omega_0^2}{s^2 + 2\zeta\omega_0 s + \omega_0^2}$$

where $\omega_0 > 0$ is the **natural angular frequency** of the undamped system and $\zeta \ge 0$ is the **damping ratio** (dimensionless). The discriminant of the denominator is $4\omega_0^2(\zeta^2 - 1)$, so the type of poles is decided by $\zeta$:

| $\zeta$ | poles | response |
|---|---|---|
| $\zeta > 1$ | real | slow |
| $\zeta = 1$ | double $-\omega_0$ | critical |
| $(0, 1)$ | pair | overshoots |
| $\zeta = 0$ | $\pm \mathrm{j}\omega_0$ | oscillates |

The critical response at $\zeta = 1$ is the fastest one that does not yet exceed the final value. At $\zeta = 0$ the oscillation never dies out.

For $0 < \zeta < 1$ the poles are complex conjugates and we write them as

$$p_{1{,}2} = -\sigma \pm \mathrm{j}\omega_d$$

with $\sigma = \zeta\omega_0$ and $\omega_d = \omega_0\sqrt{1 - \zeta^2}$. The step response is

$$\begin{aligned}y(t) = K u_0\Big[1 - e^{-\sigma t}\Big(&\cos\omega_d t \\ &+ \frac{\sigma}{\omega_d}\sin\omega_d t\Big)\Big]\end{aligned}$$

The real part of the poles determines how quickly the oscillation dies out, the imaginary part how fast it oscillates.

**Derivation of the overshoot.** The derivative of the response is

$$y'(t) = K u_0\,\frac{\omega_0^2}{\omega_d}\,e^{-\sigma t}\sin\omega_d t$$

The first time after the start that it is zero is at $\omega_d t = \pi$. The first and highest peak therefore occurs at the time

$$t_p = \frac{\pi}{\omega_d}$$

There $\cos\pi = -1$ and $\sin\pi = 0$, so the output exceeds the final value by the fraction

$$M_p = e^{-\pi\sigma/\omega_d} = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$$

This fraction is called the **overshoot**. It depends only on $\zeta$. The settling time for the band $\pm 2\,\%$ is estimated from the envelope $e^{-\sigma t}$, that is, approximately as $4/\sigma$.

### Fifth difference: the output can run away

A static element with a bounded input always gives a bounded output. A dynamic system does not guarantee this.

**Definition.** A system is **stable** (more precisely: input-output or BIBO stable) if, with zero initial conditions, every bounded input corresponds to a bounded output.

**Theorem.** Let $G$ be a proper rational function in lowest terms. The system is stable if and only if **all** poles have a negative real part.

**Proof.** Let us write $G(s) = c + G_1(s)$, where $c$ is a constant and the numerator of $G_1$ has a lower degree than the denominator. The constant has no effect on stability. By partial fraction decomposition, the inverse transform $g(t)$ of the function $G_1$ is a sum of terms of the form $A\,t^k e^{pt}$, where $p$ is a pole. The output is then a convolution

$$y(t) = c\,u(t) + \int_0^t g(\tau)\,u(t - \tau)\,d\tau$$

(⇐) Let $\operatorname{Re} p < 0$ for all poles. Then $g$ decays exponentially and the integral $\int_0^\infty |g(\tau)|\,d\tau$ is finite; let us denote its value by $N$. From $|u| \le M$ it follows that $|y(t)| \le |c|M + MN$, so the output is bounded.

(⇒) Let us show that a pole with $\operatorname{Re} p \ge 0$ destroys stability. If $\operatorname{Re} p > 0$, a step at the input does not remove this pole and the response contains a growing term with $e^{pt}$. If $p = 0$, the step with its $1/s$ creates at least a double pole and the response contains a term with $t$. If $p = \pm\mathrm{j}\omega$, a double pole is created by the input $\sin\omega t$ and the amplitude grows with $t$. In all three cases the input is bounded but the output is not. $\blacksquare$

:::risba skica
opis: The complex plane of poles. The vertical imaginary axis divides it into a left and a right half. In the left half, labelled as stable, there are a real pole and a conjugate pair. On the imaginary axis there is a pair of poles for which the oscillation does not die out. In the right half, labelled as unstable, there is a real pole.
območje: -5; -3,6 .. 4,4; 3,8
pravokotnik: -5; -3 .. 0; 3 | zelena ozadje
puščica: -5; 0 -> 4; 0
puščica: 0; -3,4 -> 0; 3,6
napis: 3,8; -0,1 | Re s | pod
napis: 0,15; 3,4 | Im s | desno
točka: -3,6; 0 | decays | nad | zelena
točka: -2; 1,9 | oscillates and decays | nad | zelena
točka: -2; -1,9 | | pod | zelena
točka: 0; 1,3 | oscillates | desno | oranžna
točka: 0; -1,3 | oscillates | desno | oranžna
točka: 2; 0 | grows | nad | rdeča
napis: -2,6; -2,6 | STABLE | sredina | debelo
napis: 2,2; -2,6 | UNSTABLE | sredina | debelo
podnapis: The position of the poles determines the type of response
:::

Let us now add numbers to the types of response. The table of the measuring machine from Example 3 has the poles $-20 \pm 40\mathrm{j}$ (in $\mathrm{s^{-1}}$). Move the pole first vertically, then horizontally and finally along the dashed ray through the origin. With each move, look at what stays the same: the rate of decay, the time of the first peak or the overshoot.

:::skica poli-in-odziv/miza
opis: Interactive sketch. The student drags a pair of poles in the complex plane, and next to it the response of the table to a step with a final displacement of 5 mm is drawn continuously. At the start the poles are −20 ± 40j: the first peak is 6.04 mm at 0.079 s, the overshoot 20.8%. Twice as far from the origin the overshoot is the same and the response twice as fast. On the imaginary axis the table oscillates endlessly, to the right of it the displacement grows.
:::

It is not always necessary to calculate the poles. For a **second-order** polynomial $a_2 s^2 + a_1 s + a_0$ with $a_2 > 0$ the following holds: both zeros have a negative real part if and only if $a_1 > 0$ and $a_0 > 0$. This is because the sum of the zeros is $-a_1/a_2$ and their product is $a_0/a_2$. For a **third-order** polynomial with $a_3 > 0$ positive coefficients are not enough; the Hurwitz criterion requires that all of them are positive and at the same time

$$a_2 a_1 > a_3 a_0$$

### What stays the same: connecting blocks

Two static elements in succession have the overall gain $K_1 K_2$. With transfer functions it is the same, provided that the second block does not load the first:

- **in series:** $Y = G_2 (G_1 U)$, so $G = G_1 G_2$;
- **in parallel:** $Y = G_1 U + G_2 U$, so $G = G_1 + G_2$.

What is new is the connection in which the output returns to the input. Let $R$ be the desired value, $E = R - HY$ the difference and $Y = GE$. We substitute and solve for $Y$: $(1 + GH)Y = GR$. **Negative feedback** therefore has the transfer function

$$\frac{Y(s)}{R(s)} = \frac{G(s)}{1 + G(s)H(s)}$$

Such a connection is called a **closed loop**. The block that determines the input of the device from the difference $E$ is the **controller**; a proportional controller simply multiplies the difference by the gain $K_r$. The poles of the closed loop are the solutions of the **characteristic equation** $1 + GH = 0$, not the poles of $G$. Feedback can therefore move the poles: it speeds up a slow system, but a careless setting makes a stable one unstable.

:::premisli
You close a motor with the transfer function $\dfrac{20}{0.4s + 1}$ in a feedback loop with $H = 1$ and an amplifier $K_r = 0.15$ in front of the motor. Does the speed settle exactly at the desired value? And how many times faster than the motor itself is the loop? First predict, then calculate the pole and the static gain.
---
It does not reach the desired value, but the loop is four times faster. The characteristic equation is $0.4s + 1 + 0.15 \cdot 20 = 0$, so $0.4s + 4 = 0$ and $s = -10\,\mathrm{s^{-1}}$. The time constant falls from $0.4\,\mathrm{s}$ to $0.1\,\mathrm{s}$. The price: a larger initial voltage is needed, and the static gain of the loop is $3/4$, so a steady-state error remains.
:::

## Rešeni primeri

### Example 1: a water heater with a constant flow (energy engineering)

A well-insulated vessel contains $50\,\mathrm{l}$ of water, which is heated by an electric heater of power $P$ and mixed by a stirrer. Its heat capacity is $C = 210\,\mathrm{kJ/K}$ (this much heat warms it by $1\,\mathrm{K}$). Every minute $1\,\mathrm{l}$ of water at the temperature of the surroundings flows in, and the same amount of heated water flows out. The outflow therefore carries away $h = 70\,\mathrm{W}$ for each kelvin of difference from the surroundings. For the temperature difference from the surroundings $\vartheta$ we have $C\vartheta' + h\vartheta = P$. At the start the water is at the temperature of the surroundings. Determine the transfer function from the power to $\vartheta$, the pole, the final difference at $2800\,\mathrm{W}$ and the time in which it reaches $95\,\%$ of this difference.

**Podatki:** $C = 210\,000\,\mathrm{J/K}$, $h = 70\,\mathrm{W/K}$, $P_0 = 2800\,\mathrm{W}$, $\vartheta(0) = 0$
**Iščemo:** $G(s)$, the pole $p$, $\vartheta(\infty)$, $t_{95}$

:::formula
$G(s) = \dfrac{K}{Ts + 1}$, $\quad \vartheta(t) = K P_0\left(1 - e^{-t/T}\right)$
:::

**Rešitev:**

1. We replace the derivative with multiplication by $s$ and divide by $h$ to obtain the standard form: $G(s) = \dfrac{1/h}{(C/h)s + 1}$.
2. We read off $K = 1/70 \approx 0.0143$ (in $\mathrm{K/W}$) and $T = 210\,000/70 = 3000$ (in seconds, that is $50$ minutes).
3. The pole is $p = -1/3000$ (in $\mathrm{s^{-1}}$). It is negative and the system is stable, so we may use the final value theorem.
4. The final difference: $G(0)\,P_0 = 2800/70 = 40$ (in kelvins).
5. Another $5\,\%$ is still missing to reach the target, so $e^{-t/T} = 0.05$. It follows that $t_{95} = 3000\ln 20 \approx 8987$ seconds. This is the expected $3T$.
6. Answer: the water settles at $40\,\mathrm{K}$ above the surroundings and reaches $95\,\%$ of this difference after about $150$ minutes. A more powerful heater would give a higher final temperature, but the time constant of $50$ minutes would remain.

### Example 2: how many days a faster pole takes to pay for itself (production)

The drives from the introduction have the transfer functions $G_A(s) = \dfrac{20}{0.4s + 1}$ and $G_B(s) = \dfrac{10}{0.1s + 1}$ (speed in $\mathrm{rad/s}$, voltage in $\mathrm{V}$). After every start the robot waits for the speed to settle within a $2\,\%$ band around $120\,\mathrm{rad/s}$. The line makes $2000$ starts per day, and a second of waiting costs €$0.01$. Drive A costs €$600$, drive B €$1500$. What voltages do they need, and after how many working days is the difference in price recovered?

**Podatki:** $K_A = 20$ and $K_B = 10$ (in $\mathrm{rad/(V\,s)}$), $T_A = 0.4\,\mathrm{s}$, $T_B = 0.1\,\mathrm{s}$, $\omega_k = 120\,\mathrm{rad/s}$, $2000$ starts per day, €$0.01$ per second, prices €$600$ and €$1500$
**Iščemo:** the voltages $u_A$, $u_B$ and the number of days $n$

:::formula
$\omega_k = K u_0$, $\quad t_{2\%} = T\ln 50$
:::

**Rešitev:**

1. Voltages: $u_A = 120/20 = 6$ and $u_B = 120/10 = 12$ (in volts). We make up for the smaller gain with a larger voltage.
2. Settling times from $e^{-t/T} = 0.02$: $t_A = 0.4 \cdot \ln 50 \approx 1.565$ and $t_B = 0.1 \cdot \ln 50 \approx 0.391$ (in seconds).
3. Drive B saves $0.3 \cdot \ln 50 \approx 1.174$ seconds per start, because the time constants are subtracted.
4. Daily saving: $2000 \cdot 1.174 \cdot 0.01 = 23.48$ euros.
5. The difference in price is €$900$, so $n = 900/23.48 \approx 38.3$.
6. Answer: the drives need $6\,\mathrm{V}$ and $12\,\mathrm{V}$; the more expensive drive B pays for itself on the 39th working day. On lines with few starts the decision could be the opposite.

### Example 3: the table of a measuring machine (mechanical design, exam level)

The table of a measuring machine with mass $m = 2\,\mathrm{kg}$ is mounted on flexure springs with total stiffness $k = 4000\,\mathrm{N/m}$ and a damper $d = 80\,\mathrm{N\,s/m}$. The input is the force $F$, the output the displacement $x$; at the start the table is at rest in equilibrium. (a) Write down the transfer function, the poles and the damping ratio. (b) The force jumps to $20\,\mathrm{N}$. Calculate the final displacement, the overshoot, and the time and height of the first peak, and write down $x(t)$. (c) At which $d$ would the response be the fastest without overshoot?

**Podatki:** $m = 2\,\mathrm{kg}$, $k = 4000\,\mathrm{N/m}$, $d = 80\,\mathrm{N\,s/m}$, $F_0 = 20\,\mathrm{N}$, $x(0) = 0$, $x'(0) = 0$
**Iščemo:** $G(s)$, $p_{1{,}2}$, $\zeta$, $x(\infty)$, $M_p$, $t_p$, $x_{max}$, $x(t)$, the critical $d_k$

:::formula
$m x'' + d x' + k x = F$, $\quad M_p = e^{-\pi\sigma/\omega_d}$, $\quad t_p = \dfrac{\pi}{\omega_d}$
:::

**Rešitev:**

1. (a) The transform gives $(2s^2 + 80s + 4000)X = F$, so $G(s) = \dfrac{1}{2s^2 + 80s + 4000}$. We divide the numerator and the denominator by $2$: $G(s) = \dfrac{0.5}{s^2 + 40s + 2000}$.
2. We complete the square in the denominator and obtain $(s + 20)^2 + 1600$. The poles are $p_{1{,}2} = -20 \pm 40\mathrm{j}$ (in $\mathrm{s^{-1}}$), so $\sigma = 20$ and $\omega_d = 40$.
3. The natural frequency is $\omega_0 = \sqrt{2000} \approx 44.72$, the damping ratio $\zeta = 20/44.72 \approx 0.447$. Since it lies between $0$ and $1$, we expect an overshoot.
4. (b) The system is stable, so the final displacement is $G(0)\,F_0 = 20/4000 = 0.005$ (in metres).
5. Overshoot: $M_p = e^{-\pi \cdot 20/40} \approx 0.208$. The peak is at $t_p = \pi/40 \approx 0.0785$ seconds.
6. Height of the peak: $x_{max} = 5 \cdot (1 + 0.208) = 6.04$ (in millimetres).
7. We substitute $\sigma/\omega_d = 0.5$ into the general response. In millimetres, $x(t) = 5 - e^{-20t}(5\cos 40t$ $+\ 2.5\sin 40t)$.
8. (c) The fastest response without overshoot is at $\zeta = 1$. From $d^2 = 4mk$ it follows that $d_k = 2\sqrt{2 \cdot 4000} \approx 178.9$ (in $\mathrm{N\,s/m}$).
9. Answer: the table settles at $5.0\,\mathrm{mm}$, but before that, after $0.079\,\mathrm{s}$, it reaches $6.04\,\mathrm{mm}$ (an overshoot of $20.8\,\%$). For a response without overshoot we would need a damper with about $179\,\mathrm{N\,s/m}$.

### Example 4: your turn – a robot joint

The rotation of a small robot's joint is described by $G(s) = \dfrac{4}{s(s + 8)}$ (angle in $\mathrm{rad}$, voltage in $\mathrm{V}$). We place an amplifier $K_r > 0$ in front of the motor and close the loop with $H = 1$: the voltage is proportional to the difference between the desired and the measured angle. The gripper must not swing past the target, otherwise it hits the product. Which $K_r$ gives the fastest response without overshoot?

**Podatki:** $G(s) = \dfrac{4}{s(s + 8)}$, $H = 1$, controller $K_r$
**Iščemo:** $K_r$ at $\zeta = 1$ and the poles of the loop

:::formula
$1 + K_r G(s) = 0$
:::

**Rešitev:**

1. The motor on its own is not stable: it has the pole $s = 0$, since at a constant voltage it keeps turning and the angle grows.
2. The characteristic equation of the loop is $s(s + 8) + 4K_r = 0$, so $s^2 + 8s + 4K_r = 0$. Both coefficients are positive, so the loop is stable for every $K_r > 0$.
3. Continue on your own: write down the condition for a double pole and calculate $K_r$ and the pole. What happens when $K_r$ is twice as large?

:::premisli
What are $K_r$ and the double pole?
---
The discriminant must be zero: $64 - 16K_r = 0$, so $K_r = 4$ (in $\mathrm{V/rad}$). The double pole is $s = -4\,\mathrm{s^{-1}}$. At $K_r = 8$ you get $s^2 + 8s + 32 = 0$ and $s = -4 \pm 4\mathrm{j}$: the real part stays the same, so the envelope does not decay any faster, but an overshoot of $e^{-\pi} \approx 4.3\,\%$ appears.
:::

## Pogoste napake

- **“A larger gain means a faster system.”** Here $K$ and $T$ are confused. A higher curve seems to rise faster, but it also has a higher target. Compare the speed of response by the fraction of the final value, that is, by the poles. (In a feedback loop the gain does affect the poles, but only because it changes the characteristic equation.)
- **A pole read with the wrong sign.** The denominator $s + 5$ has the zero $-5$, not $5$. Anyone who forgets to set it equal to zero declares a stable system unstable.
- **The final value theorem without its condition.** The formula often returns some number even when the output runs off to infinity. First check the poles, then calculate the limit.
- **“All the coefficients are positive, so it is stable.”** This is sufficient only up to second order. The polynomial $s^3 + s^2 + s + 6$ has only positive coefficients. It factorises into $(s + 2)(s^2 - s + 3)$, and the second factor has a pair of zeros with real part $0.5$.
- **The open-loop pole instead of the closed-loop pole.** Once you close a system in a feedback loop, stability is decided by $1 + GH = 0$. The poles of $G$ itself only tell you how it behaved before.

## Povzetek

- The **transfer function** is the ratio of the transforms of the output and the input with zero initial conditions; a derivative becomes multiplication by $s$:

$$G(s) = \frac{Y(s)}{U(s)}$$

- **Poles** are the zeros of the denominator of $G$ in lowest terms, **zeros** are the zeros of the numerator.
- The **static gain** $G(0)$ tells you where a stable system settles.
- A **first-order** system has the pole $-1/T$; after time $T$ it reaches $63\,\%$, after $4T$ $98\,\%$ of the final value:

$$y(t) = K u_0\left(1 - e^{-t/T}\right)$$

- A **second-order** system with the poles $-\sigma \pm \mathrm{j}\omega_d$ oscillates. The overshoot is

$$M_p = e^{-\pi\sigma/\omega_d}$$

- **Stability:** a system is stable if and only if all poles have a negative real part.
- **Feedback** moves the poles to the solutions of the equation $1 + GH = 0$.

## Za izpit

You must be able to give:

- the definition of an LTI system and of the transfer function, including the condition on the initial values;
- the derivation of the rule for transforming a derivative and of the step response of a first-order system;
- the meaning of $K$, $T$, $\zeta$, $\omega_0$ and the relationship between the position of the poles and the shape of the response;
- the derivation of the time of the first peak and of the overshoot;
- the final value theorem with its condition and a counterexample when the condition does not hold;
- the definition of stability, the theorem on the position of the poles with its proof, and the transfer function of a feedback loop.

### Task 1

A large satellite antenna is turned by a motor. Taking into account the inertia of the antenna and the lag of the amplifier, the transfer function from the control signal to the angle is $G(s) = \dfrac{10}{s(s + 2)(s + 5)}$ (time in seconds). The angle is controlled by a proportional controller with gain $K_r > 0$ in a loop with unity negative feedback ($H = 1$). (a) For which $K_r$ is the loop stable? (b) At what angular frequency does the antenna oscillate at the stability limit, and what is the period? (c) A larger $K_r$ means faster tracking of the satellite, but oscillation means loss of the signal. Determine the largest $K_r$ for which all the poles are still real, and all three poles for it. (d) For this $K_r$, what is the final value of the angle if the desired angle jumps by $1^\circ$?

**Rešitev:**

1. (a) The characteristic equation: $s(s + 2)(s + 5) + 10K_r = 0$, so $s^3 + 7s^2 + 10s + 10K_r = 0$.
2. Hurwitz criterion: all the coefficients are positive for $K_r > 0$, and the second condition requires $7 \cdot 10 > 10K_r$. The loop is stable for $0 < K_r < 7$.
3. (b) At $K_r = 7$ the polynomial $s^3 + 7s^2 + 10s + 70$ factorises into $(s + 7)(s^2 + 10)$. The poles on the imaginary axis are $\pm\mathrm{j}\sqrt{10}$.
4. The angular frequency is $\omega = \sqrt{10} \approx 3.16$ (in $\mathrm{rad/s}$), the period $2\pi/\sqrt{10} \approx 1.99$ seconds.
5. (c) For small $K_r$ all the poles are real (at $K_r = 0$ they are $0$, $-2$ and $-5$). As $K_r$ increases, the first two approach each other and merge into a double pole, then they become complex. At a double pole the derivative of the polynomial is zero as well: $3s^2 + 14s + 10 = 0$.
6. The solution between $-2$ and $0$ is $s_d = (-14 + \sqrt{76})/6$, approximately $-0.8804$. The other solution, about $-3.79$, belongs to a negative $K_r$ and is rejected.
7. From the characteristic equation it follows that $10K_r$ is the opposite of the product $s_d(s_d + 2)(s_d + 5)$, that is $0.8804 \cdot 1.1196 \cdot 4.1196$ or $4.061$, so $K_r \approx 0.406$.
8. The sum of the poles is $-7$, so the third pole is $-7 + 2 \cdot 0.8804 = -5.2392$.
9. (d) The loop is stable and has $\dfrac{Y}{R} = \dfrac{10K_r}{s^3 + 7s^2 + 10s + 10K_r}$. At $s = 0$ the ratio is $1$, so the final value is equal to the desired one.
10. Answer: it is stable for $0 < K_r < 7$; at the limit it oscillates at $3.16\,\mathrm{rad/s}$ (period $1.99\,\mathrm{s}$); the largest $K_r$ with all poles real is approximately $0.406$, and the poles are $-0.880$ (double) and $-5.24$ (in $\mathrm{s^{-1}}$); the angle settles at $1^\circ$ with no steady-state error, because the antenna with the motor has a pole at $0$.

### Task 2

State precisely the definition of BIBO stability and the theorem that links it to the poles. Then consider two electronic circuits (time is in microseconds): an integrator with an operational amplifier, $G_1(s) = \dfrac{1}{s}$ (we leave out a possible sign inversion), and a lossless circuit made of an inductor and a capacitor in which the output is the voltage across the capacitor, $G_2(s) = \dfrac{9}{s^2 + 9}$. For each circuit, find a bounded input voltage with an unbounded output or prove that there is none. Why does measuring the response to one single step not prove stability?

**Rešitev:**

1. Definition: a system is BIBO stable if, with zero initial conditions, every bounded input corresponds to a bounded output.
2. Theorem: a system with a proper rational transfer function in lowest terms is BIBO stable if and only if all poles have a negative real part.
3. The integrator has the pole $0$, so by the theorem it is not stable. The bounded input $u = 1$ gives $Y = \dfrac{1}{s^2}$, so $y(t) = t$, which is not bounded.
4. The circuit has the poles $\pm 3\mathrm{j}$ with real part zero, so it is not stable either. The input must hit its natural frequency: we take $u(t) = \cos 3t$. The output must satisfy $y'' + 9y = 9\cos 3t$.
5. Let us try $y(t) = 1.5\,t\sin 3t$, for which $y(0) = 0$ and $y'(0) = 0$. The first derivative is $y' = 1.5\sin 3t + 4.5\,t\cos 3t$, the second $y'' = 9\cos 3t - 13.5\,t\sin 3t$.
6. Since $9y = 13.5\,t\sin 3t$, the terms with $t$ cancel and what remains is $y'' + 9y = 9\cos 3t$. The amplitude $1.5\,t$ grows without bound (resonance).
7. To a unit step, however, the circuit responds with $y(t) = 1 - \cos 3t$, which is bounded.
8. Answer: neither of the circuits is stable. The step response of the inductor-capacitor circuit is bounded, although the circuit is not stable; the definition requires a bounded output for *every* bounded input, so one experiment does not prove stability, but it can disprove it. In reality the voltage is limited by losses in the wire and by the supply of the amplifier, which the model does not include.

### Task 3

The focusing axis in a laser cutter moves a lens according to a command voltage. We treat the axis together with its position controller as a second-order system without zeros. When the voltage jumps from $0$ to $2\,\mathrm{V}$, the displacement of the lens settles at $8\,\mathrm{mm}$, and it reaches the first peak $10\,\mathrm{mm}$ after $0.050\,\mathrm{s}$. (a) Derive how to obtain $\zeta$ from the overshoot. (b) Determine $K$, $\zeta$, $\omega_0$ and $G(s)$. (c) Estimate the settling time for the band $\pm 2\,\%$ and say whether the device can manage $10$ moves per second if it must settle after each one.

**Rešitev:**

1. (a) From $M_p = e^{-\pi\zeta/\sqrt{1 - \zeta^2}}$, taking logarithms and squaring, we obtain $(\ln M_p)^2(1 - \zeta^2) = \pi^2\zeta^2$. Since $\ln M_p < 0$, the positive solution is $\zeta = \dfrac{-\ln M_p}{\sqrt{\pi^2 + (\ln M_p)^2}}$.
2. (b) Gain: $K = 8/2 = 4$ (in $\mathrm{mm/V}$).
3. Overshoot: $M_p = (10 - 8)/8 = 0.25$, so $\zeta = \dfrac{1.3863}{\sqrt{\pi^2 + 1.3863^2}} \approx 0.404$.
4. From the peak time: $\omega_d = \pi/0.050 \approx 62.83$ (in $\mathrm{rad/s}$).
5. From $M_p = e^{-\sigma t_p}$ we obtain $\sigma = 1.3863/0.050 \approx 27.73$. Then $\omega_0 = \sqrt{\omega_d^2 + \sigma^2}$, that is $\sqrt{62.83^2 + 27.73^2} \approx 68.68$.
6. Denominator: $2\sigma \approx 55.5$ and $\omega_0^2 \approx 4717$, numerator $K\omega_0^2 \approx 18\,870$. The transfer function is $G(s) \approx \dfrac{18\,870}{s^2 + 55.5s + 4717}$.
7. (c) Settling time: approximately $4/27.73 \approx 0.144$ seconds.
8. Answer: $K = 4\,\mathrm{mm/V}$, $\zeta \approx 0.40$, $\omega_0 \approx 68.7\,\mathrm{rad/s}$. For $10$ moves per second a move could take at most $0.10\,\mathrm{s}$, but the device needs about $0.14\,\mathrm{s}$, so without additional damping or a differently tuned controller it cannot manage this.

## Drugače: Na sliki

Imagine that you take hold of a pole with your finger and drag it across the complex plane. The step response changes its shape as you do so:

- to the **left**: the envelope decays faster;
- to the **right**: settling drags on, on the imaginary axis the oscillation no longer stops, to the right of it it grows;
- **away from the real axis**: the oscillations are more closely spaced, the overshoot is higher.

:::risba graf
opis: Step response of a system with poles with real part −σ and imaginary part ±ω. In the app, σ and ω are changed with sliders; the chosen values are σ = {a} and ω = {b}. The curve starts at 0 and oscillates around the final value 1, the first peak is at time {pi/b:.2} s.
x: 0 .. 5 | 1 | t [s]
y: 0 .. 2,4 | 0,4 | y
višina: 260
drsnik: a | -0,2 .. 3 | 0,1 | 1 | distance from the imaginary axis σ
drsnik: b | 1 .. 8 | 0,5 | 4 | imaginary part ω
črta: 0; 1 -> 5; 1 | črtkano siva
f: 1 - exp(-a*x)*(cos(b*x) + a/b*sin(b*x)) | modra
točka: pi/b; 1 + exp(-a*pi/b) | peak | nad desno | oranžna
podnapis: Poles −σ ± jω, chosen σ = {a} and ω = {b}
:::

In the app, first set $\sigma = 0$: the oscillation repeats with an unchanged amplitude. Then reduce $\sigma$ below zero; every subsequent peak is higher and the system is unstable. Finally, double $\sigma$ and $\omega$ at the same time, from $1$ and $4$ to $2$ and $8$. The height of the first peak does not change, since it depends only on the ratio $\sigma/\omega$, but everything happens twice as fast.

## Drugače: Uporaba v stroki

**Process and energy engineering: the step test.** When starting up a heating station, an engineer often has no equations, but does have a valve and a recorder. They open the valve by a few per cent and record the temperature. From the final change they obtain $K$, and from the time to $63\,\%$ they obtain $T$. This gives a model on which they tune the controller before risking temperature oscillations in the real network.

**Mechatronics and robotics: motor catalogues.** Manufacturers of servomotors state a speed constant and a mechanical time constant. These are $K$ and $T$ from this lesson. The latter applies to an unloaded motor; when you add a load, the inertia increases and with it $T$.

**Electronics and communications: a filter.** A resistor and a capacitor at the input of a measuring circuit have the transfer function $\dfrac{1}{RCs + 1}$. The time constant is $RC$: a large one smooths noise well, but adds a delay to the signal. The same pole therefore determines how much interference you remove and how much speed you lose.

**Production: where the optimum lies.** A slow machine is expensive because it waits. A very fast one is expensive because it requires a more powerful drive, and risky because it is closer to the stability limit. Designers therefore often choose $\zeta$ around $0.7$: the overshoot is about $4.6\,\%$ and the response is faster than at $\zeta = 1$.

**Limits of the model.** A transfer function describes a linear system. A real amplifier has a maximum voltage, and a valve cannot open beyond $100\,\%$. When the signal hits this limit, superposition no longer holds and the response is usually slower than $G(s)$ predicts.

## Preveri se

? Which statement about the transfer function of an LTI system is correct?
- If we double the amplitude of the input, $G(s)$ doubles as well.
~ The output doubles. The ratio $Y/U$ stays the same, so $G$ is a property of the system and not of the signal.
+ It is given by the ratio of the transforms of the output and the input with zero initial conditions.
- It also contains information about the initial speed and position of the system.
~ In the definition the initial conditions are set to zero; their contribution to the response is calculated separately.
- It is the ratio of the output and the input at the same moment, $y(t)/u(t)$.
~ This holds for a static element. For a dynamic one the ratio $y(t)/u(t)$ changes with time, although $G$ is the same all along.
> $G(s) = Y(s)/U(s)$ with zero initial conditions. Because the system is linear, it does not depend on the choice of input.

? The graph shows the speed of a first-order motor after a constant voltage is switched on at time $0$. Read off the time constant $T$ in seconds.
:::risba graf
opis: Speed of the motor as a function of time. The curve starts at 0 and approaches a horizontal dashed line at 100. It passes through the point with speed 63.2 at time 0.3 seconds, and at time 0.9 seconds it is at 95.
x: 0 .. 1,8 | 0,3 | t [s]
y: 0 .. 120 | 20 | ω [rad/s]
višina: 240
črta: 0; 100 -> 1,8; 100 | črtkano siva
f: 100*(1-exp(-x/0,3)) | modra
točka: 0,3; 63,21 | 63,2 | desno | oranžna
točka: 0,9; 95,02 | 95,0 | pod desno | oranžna
:::
= 0.3 s | 0.02
~ 0.9 | This is the time to $95\,\%$ of the final value, that is $3T$.
~ 1.2 | This is approximately the settling time $4T$, not the time constant.
~ 0.21 | This is the time to half of the final value, $T\ln 2$. Find the time when the curve reaches $63.2\,\%$.
> After time $T$ a first-order system reaches $63.2\,\%$ of the final value. This is $100\,\mathrm{rad/s}$, and the curve reaches the value $63.2$ at $0.3\,\mathrm{s}$.

? A student considers $G(s) = \dfrac{6}{s^2 - s + 3}$ with a unit step. (1) The transform of the input is $1/s$. (2) $sY(s) = G(s)$. (3) The limit as $s \to 0$ is $6/3 = 2$. (4) The output therefore settles at $2$. Where is the mistake?
- In step 1: the transform of the unit step is $1$.
~ The value $1$ belongs to the transform of the unit impulse. For the step, $1/s$ is correct.
- In step 3: the limit is $6$.
~ At $s = 0$, $3$ remains in the denominator, so the limit really is $2$.
+ In step 4: the poles have a positive real part, so the final value theorem does not apply.
- There is no mistake.
~ The calculated number is right only if the system is stable. Here the coefficient of $s$ is negative.
> The sum of the poles is $1$, so the conjugate poles have real part $0.5$. The response oscillates with growing amplitude and has no final value.

? Two temperature sensors have the transfer functions $G_1(s) = \dfrac{50}{s + 2}$ and $G_2(s) = \dfrac{12}{s + 6}$ (output in $\mathrm{mV}$, input in $\mathrm{K}$, time in seconds). We immerse both at the same time in the same warm water. What is true?
- The first settles faster because it has the larger numerator.
~ The numerator affects the height of the response. The speed is decided by the pole, and for the first sensor it is closer to the imaginary axis.
- In the steady state the first gives $50\,\mathrm{mV}$ per kelvin.
~ The static gain is $G_1(0) = 50/2 = 25$, not simply the numerator. First evaluate the fraction at $s = 0$.
+ The first settles at a higher voltage, but the second settles three times faster.
- Both settle equally fast, because both are first-order.
~ The order is the same, but the poles $-2$ and $-6$ are not. The time constants are $1/2$ and $1/6$ of a second.
> The gains are $25$ and $2\,\mathrm{mV/K}$, the time constants $0.5\,\mathrm{s}$ and $1/6\,\mathrm{s}$; the ratio of the times is $3$.

? A technician at a packaging machine increases the gain of the controller to shorten the cycle. At first the belt is faster, then it starts to oscillate, and in the end the oscillation grows until the machine switches itself off. What has happened?
- The poles of the motor have moved because the motor has warmed up.
~ The motor itself has not changed significantly. The oscillation appeared because of the change in the controller.
+ A pair of closed-loop poles has crossed into the right half of the complex plane.
- The static gain has become so large that the speed knows no limit.
~ A large static gain means a high final value, not oscillation with growing amplitude.
- The time constant of the motor has become too large.
~ A large time constant means a slow response without oscillation. Here the opposite was happening.
> The closed-loop poles solve $1 + GH = 0$ and depend on the gain of the controller. When a pair crosses the imaginary axis, the oscillation no longer dies out but grows.

<<RACUN
vrednost: 1-exp(-1) | 0.632
vrednost: 1-exp(-2) | 0.865
vrednost: 1-exp(-3) | 0.950
vrednost: 1-exp(-4) | 0.982
vrednost: ln(50) | 3.912
vrednost: 0.3*ln(2) | 0.208
enako: 1/(s*(T*s+1)) | 1/s-1/(s+1/T)
resi: 0.4*s+4=0 | s | -10
vrednost: 210000/70 | 3000
vrednost: 2800/70 | 40
vrednost: 3000*ln(20) | 8987.2
vrednost: 0.4*ln(50) | 1.565
vrednost: 0.1*ln(50) | 0.391
vrednost: 0.3*ln(50) | 1.174
vrednost: 2000*1.174*0.01 | 23.48
vrednost: 900/23.48 | 38.3
enako: s^2+40*s+2000 | (s+20)^2+1600
vrednost: 20/sqrt(2000) | 0.447
vrednost: exp(-pi*20/40) | 0.208
vrednost: pi/40 | 0.0785
vrednost: 5*(1+exp(-pi/2)) | 6.04
vrednost: 2*sqrt(2*4000) | 178.9
resi: 64-16*k=0 | k | 4
vrednost: exp(-pi) | 0.0432
enako: (s+2)*(s^2-s+3) | s^3+s^2+s+6
enako: s*(s+2)*(s+5) | s^3+7*s^2+10*s
enako: (s+7)*(s^2+10) | s^3+7*s^2+10*s+70
vrednost: 2*pi/sqrt(10) | 1.99
vrednost: (-14+sqrt(76))/6 | -0.8804
vrednost: 0.8804*1.1196*4.1196 | 4.061
vrednost: -7+2*0.8804 | -5.2392
odvod: 3*t*sin(3*t)/2 | t | 3*sin(3*t)/2+9*t*cos(3*t)/2
odvod: 3*sin(3*t)/2+9*t*cos(3*t)/2 | t | 9*cos(3*t)-27*t*sin(3*t)/2
vrednost: 1.3863/sqrt(pi^2+1.3863^2) | 0.404
vrednost: pi/0.05 | 62.83
vrednost: 1.3863/0.05 | 27.73
vrednost: sqrt(62.83^2+27.73^2) | 68.68
vrednost: 4/27.73 | 0.144
vrednost: exp(-pi*0.7/sqrt(1-0.49)) | 0.046
>>

:::simboli
u | input of the system | | | e.g. voltage in $\mathrm{V}$
y | output of the system | | | e.g. speed in $\mathrm{rad/s}$
K | static gain | K = G(0) | | unit of the output per unit of the input
T | time constant | T = -\frac{1}{p} | s
t | time | | s
\tau | integration variable (time) | | s
s | complex variable of the Laplace transform | | s^{-1}
f | function of time | |
F | Laplace transform of the function $f$ (in Example 3 the force) | |
Y | transform of the output | Y(s) = G(s)\,U(s) |
U | transform of the input | |
G | transfer function | G(s) = \frac{Y(s)}{U(s)} |
H | transfer function of the feedback branch | |
R | transform of the desired value | |
a_n, a_1, a_0, a_2, a_3 | coefficients of the denominator | |
b_m, b_1, b_0 | coefficients of the numerator | |
n | order of the system (in Example 2 the number of days) | | –
m | degree of the numerator (in Example 3 the mass) | |
u_0 | size of the step at the input | | | e.g. in $\mathrm{V}$
p | pole | | s^{-1}
p_{1,2} | poles of a second-order system | p_{1{,}2} = -\sigma \pm \mathrm{j}\omega_d | s^{-1}
\omega_0 | natural angular frequency | | rad/s
\zeta | damping ratio | \zeta = \frac{\sigma}{\omega_0} | –
\sigma | decay rate of the oscillation | \sigma = \zeta\omega_0 | s^{-1}
\omega_d | angular frequency of the damped oscillation | \omega_d = \omega_0\sqrt{1 - \zeta^2} | rad/s
t_p | time of the first peak | t_p = \frac{\pi}{\omega_d} | s
M_p | overshoot | M_p = e^{-\pi\sigma/\omega_d} | –
g | inverse transform of the function $G_1$ (impulse response) | |
e | base of the natural logarithm | | – | approximately $2.718$
c | constant part of the transfer function | |
\mathrm{j} | imaginary unit | \mathrm{j}^2 = -1 | –
E | transform of the difference between the desired and the measured value | E(s) = R(s) - H(s)\,Y(s) |
\vartheta | temperature difference from the surroundings | | K
C | heat capacity of the water | | J/K
h | heat flow rate per kelvin of difference | | W/K
P_0 | power of the heater | | W
\omega_k | required final speed | \omega_k = K u_0 | rad/s
t_{2\%} | settling time for the $2\,\%$ band | t_{2\%} = T\ln 50 | s
x | displacement of the table | | m
d | damping coefficient of the damper | | N\,s/m
k | spring constant | | N/m
K_r | gain of the controller | |
:::
