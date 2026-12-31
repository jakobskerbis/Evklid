---
izvirnik: d349ccf4873d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An amplifier keeps its output voltage steady with **negative feedback**: the output is returned to the input with the opposite sign and corrects every deviation. The loop also contains RC stages (a resistor and a capacitor), which delay the signal. Let us take stages with the time constant $RC = 1\,\mathrm{ms}$, separated by voltage followers (circuits that pass on the voltage without loading the previous stage).

A puzzle: the loop first contains **two** stages, then **three**. We increase the loop gain $K$, that is, we correct more and more strongly. When does the circuit start to oscillate by itself? Write down your prediction before you read on.

The answer is unusual. With two stages every deviation dies away, even if $K$ is a million. With three, however, the calm is over already at $K = 8$: the circuit oscillates permanently at a frequency of about $276\,\mathrm{Hz}$, and at a larger $K$ the oscillation even grows. The stronger correction has thus spoiled the very thing it was meant to correct. This is how RC oscillators work, and a motor controller can start to oscillate unintentionally in the same way.

Two stages are described by a second-order equation, three stages by a **third**-order equation. You already know how to solve the first-order equation $y' = ay$; its solution is $Ce^{at}$. From this little building block we will put together the solutions of equations of any order, and at the end resolve the puzzle by calculation.

## Razlaga

**1. From a chain of stages to one equation.** Let $u_1$, $u_2$, $u_3$ be the deviations of the voltages across the three capacitors, and let us measure the time $t$ in milliseconds. An RC stage with input $v$ and output $u$ satisfies the equation $u' + u = v$. In the loop the input of the first stage is $-Ku_3$, and the input of each following stage is the output of the previous one:

$$u_1' + u_1 = -Ku_3$$

$$u_2' + u_2 = u_1$$

$$u_3' + u_3 = u_2$$

Let us denote differentiation by $D$. Then $u_2 = (D+1)u_3$ and $u_1 = (D+1)^2u_3$. We substitute into the first equation and write $y = u_3$: we get $(D+1)^3y = -Ky$, or written out

$$y''' + 3y'' + 3y' + (1+K)\,y = 0.$$

Each stage, which stores energy, has raised the order by one. *Preizkus:* what order would a loop with five stages give? The fifth.

**Definition.** A **linear differential equation of order $n$** is an equation

$$\begin{aligned} y^{(n)} &+ a_{n-1}(t)\,y^{(n-1)} + \cdots \\ &+ a_1(t)\,y' + a_0(t)\,y = f(t). \end{aligned}$$

The coefficients $a_i$ and the right-hand side $f$ are given continuous functions on an interval $I$. If $f = 0$ on the whole of $I$, the equation is **homogeneous**, otherwise **non-homogeneous**. We write the left-hand side more briefly as $L[y]$. If the $a_i$ are numbers, the equation has **constant coefficients**.

The unknown and its derivatives appear only to the first power and are not multiplied together. So the equation $y''' + t^2y = \sin t$ is linear, whereas $y'' + \sin y = 0$ is not.

**2. How much data determines the solution?** For three capacitors we have to know three initial voltages. Knowing these is equivalent to knowing $y(0)$, $y'(0)$ and $y''(0)$.

**Theorem (existence and uniqueness).** Let $a_0, \ldots, a_{n-1}$ and $f$ be continuous on an interval $I$ and let $t_0 \in I$. For any numbers $b_0, \ldots, b_{n-1}$ there exists exactly one solution on the whole of $I$ that satisfies $y(t_0) = b_0$, $y'(t_0) = b_1$, …, $y^{(n-1)}(t_0) = b_{n-1}$.

An important consequence: a homogeneous equation with all its initial values equal to zero has only the solution $y = 0$. *Preizkus:* a third-order equation has $y(0) = 0$ and $y'(0) = 0$. Is $y = 0$? Not necessarily; the information about $y''(0)$ is missing.

**3. Adding solutions.** The derivative of a sum is the sum of the derivatives, and a constant may be taken out. So $L[C_1y_1 + C_2y_2] = C_1L[y_1] + C_2L[y_2]$. If $y_1$ and $y_2$ are solutions of a homogeneous equation, every **linear combination** of them is also a solution. This is the principle of **superposition**.

The functions $y_1, \ldots, y_n$ are **linearly independent** on $I$ if $C_1y_1 + \cdots + C_ny_n = 0$ on the whole of $I$ only when $C_1 = \cdots = C_n = 0$. In other words, none of them is superfluous.

**Theorem (structure of the homogeneous solution).** The solutions of a homogeneous equation of order $n$ with continuous coefficients form a vector space of dimension $n$. If $y_1, \ldots, y_n$ are linearly independent solutions, the general solution is

$$y_h = C_1y_1 + C_2y_2 + \cdots + C_ny_n.$$

**Proof.** Let $y_i$ be the solution whose $(i-1)$-th derivative at $t_0$ equals $1$ while its other initial values are $0$ (it exists by the existence theorem). If $y$ is an arbitrary solution with initial values $b_0, \ldots, b_{n-1}$, then $z = b_0y_1 + \cdots + b_{n-1}y_n$ has the same initial values. By uniqueness $y = z$, so these solutions span the whole space. They are also independent: if $C_1y_1 + \cdots + C_ny_n = 0$, all the initial values of this combination are zero, and these are precisely $C_1, \ldots, C_n$. The basis has $n$ elements, so any $n$ independent solutions also form a basis. $\square$

**4. A test of independence.** For three solutions (for $n$ in the same way, with $n$ rows) we form the **Wronskian determinant**:

$$W = \begin{vmatrix} y_1 & y_2 & y_3 \\ y_1' & y_2' & y_3' \\ y_1'' & y_2'' & y_3'' \end{vmatrix}$$

**Theorem.** Solutions $y_1, \ldots, y_n$ of the same homogeneous equation of order $n$ with continuous coefficients are linearly independent if and only if $W(t) \neq 0$ for every $t \in I$. The determinant is either zero everywhere or nowhere.

**Proof.** If $W(t_0) = 0$ at some point, the homogeneous linear system with this matrix has a non-zero solution $C_1, \ldots, C_n$. The combination $y = C_1y_1 + \cdots + C_ny_n$ therefore has only zero initial values at $t_0$, and by uniqueness $y = 0$. The solutions are dependent. Conversely, if they are dependent, the same non-trivial combination also holds for the derivatives, so the columns are dependent and $W = 0$ everywhere. $\square$

*Preizkus:* for $1$, $\cos t$, $\sin t$ at the point $t = 0$ we get $W = 1$. They are independent.

:::premisli
The functions $t$ and $\sin t$ are linearly independent, yet their determinant $W = t\cos t - \sin t$ is zero at $t = 0$. Why does this not contradict the theorem?
---
The theorem is about solutions of **the same** homogeneous equation with continuous coefficients whose order equals the number of functions. So on an interval containing $0$ the functions $t$ and $\sin t$ cannot be solutions of the same second-order equation of this kind. They can, however, be solutions of an equation of higher order.
:::

**5. Constant coefficients: let us try the exponential function.** Each derivative of the function $e^{\lambda t}$ brings only a factor $\lambda$. So

$$L[e^{\lambda t}] = P(\lambda)\,e^{\lambda t},$$

where $P(\lambda) = \lambda^n + a_{n-1}\lambda^{n-1} + \cdots + a_0$ is the **characteristic polynomial**. Since the exponential function is never zero, $e^{\lambda t}$ is a solution of the homogeneous equation if and only if the **characteristic equation** $P(\lambda) = 0$ holds. The differential equation has turned into an algebraic one.

Counted with multiplicity, there are exactly $n$ roots. Each contributes its part of the basis ($m$ is the multiplicity of the root, $j$ runs from $0$ to $m-1$):

| Root | Solutions in the basis |
|---|---|
| real $\lambda$ | $e^{\lambda t}$ |
| real, multiplicity $m$ | $t^je^{\lambda t}$ |
| pair $\alpha \pm i\beta$ | $e^{\alpha t}\cos\beta t$, $e^{\alpha t}\sin\beta t$ |
| pair, multiplicity $m$ | the pair above, times $t^j$ |

Altogether there are $n$ of these functions and they are linearly independent, so by the theorem from point 3 they form a basis.

The row with the pair follows from Euler's formula: with real coefficients the real and imaginary parts of the solution $e^{(\alpha+i\beta)t}$ are themselves solutions too. *Preizkus:* $\lambda^2(\lambda+5) = 0$ gives the basis $1$, $t$, $e^{-5t}$.

**6. Where does the factor $t$ come from?** A triple root gives only one exponential function, but we need three solutions. The **shift rule** helps:

$$P(D)\left[e^{\lambda t}u\right] = e^{\lambda t}\,P(D+\lambda)[u].$$

**Derivation.** By the product rule $D[e^{\lambda t}u] = e^{\lambda t}(D + \lambda)u$. We repeat this $k$ times: $D^k[e^{\lambda t}u] = e^{\lambda t}(D+\lambda)^ku$. We multiply by the coefficients and add. $\square$

Let $\lambda_0$ be a root of multiplicity $m$, that is $P(\lambda) = Q(\lambda)(\lambda - \lambda_0)^m$. Then $P(D)[e^{\lambda_0t}u] = e^{\lambda_0t}Q(D+\lambda_0)D^m[u]$. For $u = 1, t, \ldots, t^{m-1}$ we have $D^mu = 0$, so all these functions multiplied by $e^{\lambda_0t}$ are indeed solutions.

**7. The solution of the puzzle.** The characteristic equation of the loop with three stages is $(\lambda+1)^3 = -K$. Let us write $K = \kappa^3$. The roots are

$$\lambda_1 = -1-\kappa$$

$$\lambda_{2{,}3} = -1+\frac{\kappa}{2} \pm i\,\frac{\sqrt3}{2}\kappa.$$

The real part of the pair is negative for $\kappa < 2$, that is for $K < 8$. At $K = 8$ the polynomial factorises:

$$\begin{aligned} & \lambda^3 + 3\lambda^2 + 3\lambda + 9 \\ & = (\lambda+3)(\lambda^2+3). \end{aligned}$$

The roots $\pm i\sqrt3$ mean an oscillation that does not die away. The period is $2\pi/\sqrt3 \approx 3.63\,\mathrm{ms}$. With two stages we have $(\lambda+1)^2 = -K$, so $\lambda = -1 \pm i\sqrt K$. The real part is $-1$ for every $K$: a stronger loop oscillates faster but dies away just as quickly.

:::skica zanka-koreni/ojacenje
opis: Interactive sketch. On the left are the roots of the loop in the complex plane, beside them the response in the first 10 ms. The student changes the gain K from 1 to 27 and chooses between two and three stages. At the start: three stages, K = 3, a pair of roots with real part −0.28 to the left of the vertical axis, the oscillation dies away. At K = 8 the pair crosses the vertical axis and the oscillations stay the same size; at a larger K they grow. With two stages the pair moves only vertically, so the deviation always dies away.
:::

In the app increase $K$ from $7$ to $9$ and watch the pair of roots and the envelope: it is only a small step from dying away to growing. Then choose two stages and try the same: the pair moves only vertically, so the envelope stays the same.

**8. Stability.** A homogeneous equation with constant coefficients is **asymptotically stable** if all its solutions tend to $0$ as $t \to \infty$. This is so if and only if **all** the roots have a negative real part, since $t^je^{\alpha t} \to 0$ exactly when $\alpha < 0$. For the third order there is no need to calculate the roots. The Hurwitz criterion says: a polynomial $\lambda^3 + a\lambda^2 + b\lambda + c$ with real coefficients has all its roots in the left half-plane if and only if $a > 0$, $c > 0$ and $ab > c$. For our loop this gives $9 > 1 + K$, so again $K < 8$.

:::premisli
For a second-order equation $y'' + ay' + by = 0$ it is enough for $a$ and $b$ to be positive. Why are positive coefficients alone not enough for the third order? Use the loop at $K = 26$ to help you.
---
At $K = 26$ the coefficients $3$, $3$ and $27$ are positive, but $3 \cdot 3 = 9$ is less than $27$. Positive coefficients rule out only positive real roots: a sum of positive terms cannot be zero. They do not rule out a complex pair with a small positive real part, because a sufficiently negative real root can “hide” it.
:::

**9. The right-hand side: one particular solution is enough.** If $y$ and $y_p$ are solutions of the equation $L[y] = f$, then $L[y - y_p] = f - f = 0$. So their difference solves the homogeneous equation.

**Theorem.** The general solution of a non-homogeneous equation is $y = y_h + y_p$, where $y_p$ is any **particular** (single) solution.

For $f(t) = q(t)e^{\mu t}$, where $q$ is a polynomial, and for constant coefficients we use the **method of undetermined coefficients**. The trial solution is

$$y_p = t^s\,Q(t)\,e^{\mu t}.$$

The polynomial $Q$ has the same degree as $q$ and unknown coefficients, while $s$ is the multiplicity of the number $\mu$ as a root of the polynomial $P$ (if it is not a root, $s = 0$). For a right-hand side $e^{\alpha t}\cos\beta t$ or $e^{\alpha t}\sin\beta t$ we check $\mu = \alpha + i\beta$, and in the trial solution we always write both the sine **and** the cosine. The case $s > 0$ is called **resonance**.

For a purely exponential right-hand side $f = Be^{\mu t}$ a short formula follows from the shift rule:

$$y_p = \frac{B\,t^s\,e^{\mu t}}{P^{(s)}(\mu)}.$$

Indeed: the leading non-zero term of the Taylor expansion of $P(D+\mu)$ is $\frac{P^{(s)}(\mu)}{s!}D^s$, and $D^s[t^s] = s!$, while the higher derivatives are zero. *Preizkus:* for $y''' + y' = 5$ the number $\mu = 0$ is a simple root and $P'(0) = 1$, so $y_p = 5t$. Indeed $y_p' = 5$.

**10. When there is no trial solution.** For $f = 1/\cos t$ or for variable coefficients we use **variation of constants**. In $y_h$ we replace the constants by functions $C_i(t)$ and require (for $n = 3$):

$$C_1'y_1 + C_2'y_2 + C_3'y_3 = 0$$

$$C_1'y_1' + C_2'y_2' + C_3'y_3' = 0$$

$$C_1'y_1'' + C_2'y_2'' + C_3'y_3'' = f$$

The first two conditions ensure that $y'$ and $y''$ are differentiated as if the $C_i$ were constants. In $y'''$ this leaves only one additional term, which the third condition sets equal to $f$. The determinant of the system is $W \neq 0$, so the $C_i'$ are uniquely determined. The leading coefficient of the equation must be $1$ beforehand.

## Rešeni primeri

### Example 1: a servo drive after a jolt

The servo drive of a robot arm holds its rotation at the desired value. The deviation of the rotation $\varphi$ (in radians, time in seconds) satisfies the equation $\varphi''' + 6\varphi'' + 11\varphi' + 6\varphi = 0$. At $t = 0$ the arm is in the right position and at rest, but because of a current surge in the winding it has an angular acceleration of $2\,\mathrm{rad/s^2}$. Find $\varphi(t)$ and the greatest deviation.

**Podatki:** $\varphi(0) = 0$, $\varphi'(0) = 0$, $\varphi''(0) = 2\,\mathrm{rad/s^2}$, the equation $\varphi''' + 6\varphi'' + 11\varphi' + 6\varphi = 0$
**Iščemo:** $\varphi(t)$ and $\varphi_{\max}$

:::formula
$P(\lambda) = 0$, for three simple roots $\varphi = C_1e^{\lambda_1t} + C_2e^{\lambda_2t} + C_3e^{\lambda_3t}$
:::

**Rešitev:**

1. We look for integer roots among the divisors of $6$. We have

   $$\begin{aligned} P(-1) &= -1 + 6 - 11 + 6 \\ &= 0. \end{aligned}$$
2. We divide by $\lambda + 1$ and factorise:

   $$\begin{aligned} P(\lambda) = {} & (\lambda+1)(\lambda+2) \\ & \cdot (\lambda+3). \end{aligned}$$

   The roots are $-1$, $-2$ and $-3$.
3. The initial conditions give $C_1 + C_2 + C_3 = 0$, $-C_1 - 2C_2 - 3C_3 = 0$ and $C_1 + 4C_2 + 9C_3 = 2$. The solution of the system is $C_1 = 1$, $C_2 = -2$, $C_3 = 1$.
4. So $\varphi = e^{-t} - 2e^{-2t} + e^{-3t}$, which equals $e^{-t}(1-e^{-t})^2$.
5. For the maximum we introduce $q = e^{-t}$: the function $q(1-q)^2$ has the derivative $(1-q)(1-3q)$. For $t > 0$ we have $0 < q < 1$, so only the zero $q = \frac13$ comes into consideration, that is $t = \ln 3 \approx 1.10\,\mathrm{s}$.
6. The greatest deviation is $\varphi_{\max} = \frac13 \cdot \left(\frac23\right)^2 = \frac{4}{27} \approx 0.148$.
7. Answer: the arm deviates by at most $0.148\,\mathrm{rad}$ (about $8.5^\circ$) after $1.10\,\mathrm{s}$, then returns without oscillating.

### Example 2: a step through three filters

A step arrives along a data line: at $t = 0$ the input voltage jumps from $0$ to $6\,\mathrm{V}$. The receiver smooths it with three identical RC stages ($RC = 1\,\mathrm{ms}$) separated by followers. All the capacitors are initially empty. What is the output voltage after $3\,\mathrm{ms}$?

**Podatki:** input $6\,\mathrm{V}$, three stages with $RC = 1\,\mathrm{ms}$, $u(0) = u'(0) = u''(0) = 0$
**Iščemo:** $u(t)$ and $u(3\,\mathrm{ms})$

:::formula
$(D+1)^3u = 6$; a triple root gives $e^{\lambda t}(C_1 + C_2t + C_3t^2)$
:::

**Rešitev:**

1. The equation (time in ms, voltage in V) is $u''' + 3u'' + 3u' + u = 6$. The characteristic equation $(\lambda+1)^3 = 0$ has the triple root $-1$.
2. The number $\mu = 0$ is not a root, so the trial solution is a constant: $u_p = 6$.
3. The general solution is

   $$\begin{aligned} u = {} & 6 + e^{-t}(C_1 \\ & + C_2t + C_3t^2). \end{aligned}$$
4. From $u(0) = 0$ it follows that $C_1 = -6$. The condition $u'(0) = C_2 - C_1 = 0$ gives $C_2 = -6$.
5. The condition $u''(0) = C_1 - 2C_2 + 2C_3 = 0$ gives $C_3 = -3$.
6. So

   $$u = 6 - 6e^{-t}\left(1 + t + \frac{t^2}{2}\right).$$

   At $t = 3$ the bracket is $1 + 3 + 4.5 = 8.5$, so $u \approx 3.46\,\mathrm{V}$.
7. Answer: after $3\,\mathrm{ms}$ the output is at $3.46\,\mathrm{V}$. A single stage would by then have reached $6(1-e^{-3}) \approx 5.70\,\mathrm{V}$, so a chain of filters limits the speed of transmission.

### Example 3: a power supply with an LC filter (exam level)

A rectifier supplies a circuit with the voltage $v(t) = 2 + 2.5e^{-t}$ (in volts, time in ms). It is followed by a lossless LC filter with $L = 25\,\mathrm{mH}$ and $C = 10\,\mathrm{\mu F}$, and, after a follower, by an RC stage with $RC = 1\,\mathrm{ms}$. At the start nothing stores any energy. Find the output voltage $u(t)$ and say what remains after a long time.

**Podatki:** $v = 2 + 2.5e^{-t}$, $L = 25\,\mathrm{mH}$, $C = 10\,\mathrm{\mu F}$, $RC = 1\,\mathrm{ms}$, $u(0) = u'(0) = u''(0) = 0$
**Iščemo:** $u(t)$ and the behaviour for large $t$

:::formula
LC filter: $w'' + \omega_0^2w = \omega_0^2v$, $\omega_0^2 = \frac{1}{LC}$; RC stage: $u' + u = w$; resonant trial solution $Ate^{-t}$
:::

**Rešitev:**

1. We have $LC = 2.5 \cdot 10^{-7}\,\mathrm{s^2}$, so $\omega_0^2 = 4 \cdot 10^6\,\mathrm{s^{-2}}$. In milliseconds this is $\omega_0^2 = 4$.
2. From $w = (D+1)u$ it follows that $(D^2+4)(D+1)u = 4v$, so

   $$\begin{aligned} & u''' + u'' + 4u' + 4u \\ & = 8 + 10e^{-t}. \end{aligned}$$
3. The roots are $-1$ and $\pm 2i$, so

   $$\begin{aligned} u_h = {} & C_1e^{-t} \\ & + C_2\cos 2t + C_3\sin 2t. \end{aligned}$$
4. We split up the right-hand side (superposition). For $8$ the trial solution is a constant: $4A_0 = 8$, so $A_0 = 2$.
5. For $10e^{-t}$ the number $\mu = -1$ is a simple root: resonance. The trial solution is $Ate^{-t}$. Since $P'(\lambda) = 3\lambda^2 + 2\lambda + 4$, we get $P'(-1) = 3 - 2 + 4 = 5$ and $A = \frac{10}{5} = 2$.
6. The general solution is

   $$\begin{aligned} u = {} & 2 + 2te^{-t} + C_1e^{-t} \\ & + C_2\cos 2t + C_3\sin 2t. \end{aligned}$$

   **Only now** do we use the initial conditions.
7. $u(0) = 0$: $2 + C_1 + C_2 = 0$. $u'(0) = 0$: $2 - C_1 + 2C_3 = 0$. $u''(0) = 0$: $-4 + C_1 - 4C_2 = 0$.
8. The first and third equations give $C_2 = -1.2$ and $C_1 = -0.8$, the second $C_3 = -1.4$.
9. Answer:

   $$\begin{aligned} u = {} & 2 + (2t - 0.8)e^{-t} \\ & - 1.2\cos 2t - 1.4\sin 2t. \end{aligned}$$

   After a long time what remains is $2\,\mathrm{V}$ and an oscillation with amplitude $\sqrt{1.2^2 + 1.4^2} \approx 1.84\,\mathrm{V}$. The resonant term dies away, because $te^{-t} \to 0$; the oscillation remains, because the filter has no damping.

### Example 4 – your turn: the equation from a measured response

In **identification** in control engineering we infer the equation of a process from a measurement. In the free response of an unknown process (time in s) the terms $te^{-2t}$ and $\cos 3t$ were recognised. Which homogeneous equation of lowest order with real constant coefficients and leading coefficient $1$ has both as solutions?

**Podatki:** solutions $te^{-2t}$ and $\cos 3t$, real coefficients
**Iščemo:** the equation of lowest order

:::formula
The term $t^{m-1}e^{\lambda t}$ requires a root of multiplicity at least $m$; $\cos\beta t$ requires the pair $\pm i\beta$
:::

**Rešitev:**

1. The term $te^{-2t}$ requires the double root $-2$, that is the factor $(\lambda+2)^2$.
2. The term $\cos 3t$ requires the pair $\pm 3i$, that is the factor $\lambda^2 + 9$.
3. Multiply the factors and convert the polynomial into a differential equation:

:::premisli
What is the required equation, and how many initial conditions does it need?
---
The product $(\lambda^2 + 4\lambda + 4)(\lambda^2 + 9)$ is

$$\lambda^4 + 4\lambda^3 + 13\lambda^2 + 36\lambda + 36,$$

so the equation is

$$\begin{aligned} & y^{(4)} + 4y''' + 13y'' \\ & + 36y' + 36y = 0. \end{aligned}$$

It is of fourth order and needs four initial conditions.
:::

## Pogoste napake

- **Forgetting the factor $t$ for a multiple root.** From $(\lambda+1)^3 = 0$ someone writes $C_1e^{-t} + C_2e^{-t} + C_3e^{-t}$. This is really a single constant times $e^{-t}$, so it cannot satisfy three initial conditions. The correct form is $(C_1 + C_2t + C_3t^2)e^{-t}$.
- **A trial solution that already solves the homogeneous equation.** With $\mu = -1$ and the root $-1$ the trial solution $Ae^{-t}$ gives $0$ on the left and the contradiction $0 = 10$. First calculate the roots, then choose the trial solution and multiply it by $t^s$ if necessary.
- **Constants determined too early.** The initial conditions apply to the whole of $y$, not to $y_h$. If you substitute them into $y_h$ and then add $y_p$, the sum no longer satisfies the conditions.
- **“Positive coefficients mean stability.”** This is true for the first and second order. For the third you must also check $ab > c$.
- **Only a cosine in the trial solution.** For $f = \cos t$ the term $y'$ creates a sine. So a trial solution without $\sin t$ generally cannot balance the two sides.

## Povzetek

- The **general solution** of a linear equation is $y = y_h + y_p$; the homogeneous part has $n$ free constants.
- The **characteristic equation** comes from the trial solution $e^{\lambda t}$:

$$P(\lambda) = 0$$

- A **root of multiplicity $m$** contributes $e^{\lambda t}, te^{\lambda t}, \ldots, t^{m-1}e^{\lambda t}$.
- A **pair $\alpha \pm i\beta$** contributes $e^{\alpha t}\cos\beta t$ and $e^{\alpha t}\sin\beta t$.
- The **independence** of solutions is checked with the Wronskian determinant: $W \neq 0$.
- The **trial solution** for the right-hand side $q(t)e^{\mu t}$ is $t^sQ(t)e^{\mu t}$; $s$ is the multiplicity of the root $\mu$.
- **Variation of constants** works for every continuous right-hand side, if we know $y_h$.
- **Stability:** all the roots have a negative real part.

## Za izpit

You must be able to state:

- the definition of a linear equation of order $n$ and of homogeneous and non-homogeneous equations;
- the existence and uniqueness theorem with both conditions: continuous coefficients and a continuous right-hand side;
- the theorem on the dimension of the solution space with its proof;
- the theorem on the Wronskian determinant and why it holds only for solutions of the same equation;
- the derivation of the shift rule and the solutions for a root of multiplicity $m$;
- the rule for the resonant trial solution and the conditions for variation of constants.

### Task 1

On the interval $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ solve the initial value problem

$$y''' + y' = \frac{1}{\cos t},$$

$y(0) = 1$, $y'(0) = 0$, $y''(0) = 0$. Also calculate $y\left(\frac{\pi}{3}\right)$ to three decimal places.

**Rešitev:**

1. From $\lambda^3 + \lambda = \lambda(\lambda^2+1)$ we get the roots $0$ and $\pm i$. The basis is $1$, $\cos t$, $\sin t$.
2. There is no trial solution for a right-hand side like this, so we use variation of constants. The conditions are

   $$C_1' + C_2'\cos t + C_3'\sin t = 0$$

   $$-C_2'\sin t + C_3'\cos t = 0$$

   $$-C_2'\cos t - C_3'\sin t = \frac{1}{\cos t}$$
3. We add the first and third equations: $C_1' = \frac{1}{\cos t}$.
4. The second gives $C_3' = C_2'\tan t$. We substitute into the third:

   $$-C_2'\left(\cos t + \frac{\sin^2 t}{\cos t}\right) = \frac{1}{\cos t}.$$

   The bracket is $\frac{1}{\cos t}$, so $C_2' = -1$ and $C_3' = -\tan t$.
5. We integrate (on the given interval $\cos t > 0$). We get $C_2 = -t$, $C_3 = \ln\cos t$ and

   $$C_1 = \ln\left(\frac{1}{\cos t} + \tan t\right).$$
6. The particular solution is

   $$\begin{aligned} y_p = {} & \ln\left(\frac{1}{\cos t} + \tan t\right) \\ & - t\cos t + \sin t\,\ln\cos t. \end{aligned}$$
7. All the $C_i(0)$ are $0$. Because of the conditions of the variation, therefore, $y_p(0) = y_p'(0) = y_p''(0) = 0$ too. The initial conditions are already satisfied by the constant $1$.
8. Answer: $y = 1 + y_p$, so

   $$\begin{aligned} y = {} & 1 + \ln\left(\frac{1}{\cos t} + \tan t\right) \\ & - t\cos t + \sin t\,\ln\cos t. \end{aligned}$$

   At $t = \frac{\pi}{3}$ we have

   $$\begin{aligned} y = {} & 1 + \ln(2+\sqrt3) - \frac{\pi}{6} \\ & - \frac{\sqrt3}{2}\ln 2 \approx 1.193. \end{aligned}$$

### Task 2

You are designing an oscillator with **four** identical RC stages ($RC = 1\,\mathrm{ms}$, separated by followers) and negative feedback with gain $K > 0$. The output voltage satisfies $(D+1)^4y = -Ky$. (a) Find the smallest $K$ at which the oscillation is sustained, and its frequency. (b) Write down the general solution at this $K$. (c) Prove that at a smaller $K$ every solution dies away.

**Rešitev:**

1. The characteristic equation is $(\lambda+1)^4 = -K$. Let us write $K = \kappa^4$, $\kappa > 0$. The fourth roots of the number $-1$ are $\frac{\pm1 \pm i}{\sqrt2}$, so $\lambda = -1 + \kappa\,\frac{\pm1 \pm i}{\sqrt2}$.
2. The real parts are $-1 + \frac{\kappa}{\sqrt2}$ and $-1 - \frac{\kappa}{\sqrt2}$. The larger is zero at $\kappa = \sqrt2$, that is at $K = 4$.
3. The roots are then $\pm i$ and $-2 \pm i$. Let us check: the product $(\lambda^2+1)(\lambda^2+4\lambda+5)$ is

   $$\lambda^4 + 4\lambda^3 + 6\lambda^2 + 4\lambda + 5,$$

   which is indeed $(\lambda+1)^4 + 4$.
4. (a) The angular frequency is $1\,\mathrm{rad/ms}$, that is $1000\,\mathrm{s^{-1}}$. The frequency is $\frac{1000}{2\pi} \approx 159\,\mathrm{Hz}$.
5. (b) The general solution is

   $$\begin{aligned} y = {} & C_1\cos t + C_2\sin t \\ & + C_3e^{-2t}\cos t \\ & + C_4e^{-2t}\sin t. \end{aligned}$$
6. (c) For $0 < K < 4$ we have $\kappa < \sqrt2$, so both real parts are negative. The roots are four different numbers, and the general solution is a sum of terms $e^{\alpha t}\cos\beta t$ and $e^{\alpha t}\sin\beta t$ with $\alpha < 0$. Each of these is at most $e^{\alpha t}$ in absolute value, and this tends to $0$. So every solution also tends to $0$.
7. Answer: we need $K = 4$, and the circuit oscillates at approximately $159\,\mathrm{Hz}$. Four stages start to oscillate sooner than three, which need $K = 8$.

### Task 3

A signal analyser in a telecommunications receiver detects the components $t$ and $\sin t$. (a) State precisely and prove the theorem on the Wronskian determinant for $n$ solutions of a homogeneous equation. (b) Justify whether the two components can be solutions of the same second-order homogeneous equation with continuous coefficients on $\mathbb{R}$. (c) Find the equation of lowest order with constant real coefficients that has both as solutions.

**Rešitev:**

1. (a) Statement: if $a_0, \ldots, a_{n-1}$ are continuous on $I$ and $y_1, \ldots, y_n$ are solutions of a homogeneous equation of order $n$, they are linearly independent if and only if $W(t) \neq 0$ for every $t \in I$.
2. Proof in the first direction by contradiction. Let $W(t_0) = 0$. Then there exist $C_i$, not all zero, such that $y = \sum C_iy_i$ has all its initial values at $t_0$ equal to $0$. By the uniqueness theorem $y = 0$ on $I$, so the solutions are dependent.
3. The other direction: if they are dependent, $\sum C_iy_i = 0$ holds on $I$ with a non-zero set of $C_i$. We differentiate the equality $(n-1)$ times. The columns of the determinant are dependent at every $t$, so $W = 0$ everywhere.
4. (b) $W = t\cos t - \sin t$ is $0$ at $t = 0$ but $-\pi$ at $t = \pi$. For solutions of the same second-order equation it would have to be zero everywhere or nowhere. The answer is therefore: no.
5. (c) The solution $t$ requires the double root $0$, and the solution $\sin t$ the pair $\pm i$. The polynomial is $\lambda^2(\lambda^2+1) = \lambda^4 + \lambda^2$.
6. Answer: the equation is $y^{(4)} + y'' = 0$.

## Drugače: Na sliki

Draw each root of the characteristic polynomial as a point in the complex plane. The left half means dying away, the right half growth, and the distance from the real axis the speed of oscillation.

:::risba skica
opis: The complex plane with the roots of a loop with three RC stages. As K grows from 0, the three roots move apart from the point −1 along three rays. One goes left along the real axis, two go obliquely to the right at an angle of 60 degrees. At K = 8 the oblique roots are on the imaginary axis at the points 1.73i and −1.73i, and the third is at −3.
območje: -5; -3,2 .. 2,8; 3,2
enota: 38
puščica: -4,8; 0 -> 2,2; 0 | | nad | siva
puščica: 0; -3 -> 0; 3 | | desno | siva
puščica: -1; 0 -> -4,3; 0 | | nad | modra
puščica: -1; 0 -> 0,5; 2,598 | | nad | modra
puščica: -1; 0 -> 0,5; -2,598 | | nad | modra
točka: -1; 0 | K = 0 | levo pod | siva
točka: -3; 0 | K = 8 | nad | rdeča
točka: 0; 1,732 | K = 8 | desno | rdeča
točka: 0; -1,732 | K = 8 | desno | rdeča
napis: 2; -0,4 | Re | sredina
napis: -0,4; 2,8 | Im | sredina
napis: -3,2; 2,4 | dies away | sredina
napis: 1,5; 0,6 | grows | sredina
:::

With two stages the roots move from $-1$ vertically up and down, so they never reach the imaginary axis. With three, two of the rays are inclined to the right and cross the axis. The picture thus explains the puzzle from the beginning without formulas for the solutions. Control designers call it a **root locus** plot.

## Drugače: Uporaba v stroki

- **Telecommunications.** The third-order Butterworth low-pass filter has the normalised polynomial $\lambda^3 + 2\lambda^2 + 2\lambda + 1 = (\lambda+1)(\lambda^2+\lambda+1)$. All the roots lie in the left half-plane on a circle of radius $1$ at intervals of $60^\circ$; it is this arrangement that gives the flattest possible passband.
- **Power engineering.** The connection between turbine, governor and generator is a higher-order system. Too large a gain of the frequency controller causes power oscillations in the grid, although each part on its own is stable.
- **Mechatronics.** The motor winding, the rotational speed and the rotation each contribute one order. The designer chooses the gains so that the roots land in the desired places, as in Example 1.
- **Electronics.** A slow stage is deliberately added to amplifiers (frequency compensation) so that the roots do not escape into the right half-plane.

## Drugače: Bolj natančno

**Connection with the Laplace transform.** With zero initial conditions it maps the equation $P(D)y = f$ to $P(s)Y(s) = F(s)$. The transfer function is therefore $H(s) = \frac{1}{P(s)}$: the roots of the characteristic polynomial are exactly its **poles**. After the inverse transform we get the convolution

$$y(t) = \int_0^t g(t-\tau)f(\tau)\,d\tau.$$

The impulse response $g$ is the solution of the homogeneous equation with $g(0) = \cdots = g^{(n-2)}(0) = 0$ and $g^{(n-1)}(0) = 1$. For three RC stages $g = \frac{t^2}{2}e^{-t}$. The formula works for every continuous right-hand side and is variation of constants in condensed form.

**Liouville's formula.** For $n$ solutions of a homogeneous equation $W' = -a_{n-1}(t)W$ holds, so

$$W(t) = W(t_0)\,e^{-\int_{t_0}^{t}a_{n-1}(\tau)\,d\tau}.$$

The exponential function is never zero, which shows once more that $W$ is either zero everywhere or nowhere.

**How much gain can $n$ stages tolerate?** For $n \geq 3$ identical stages the limit is $K = \frac{1}{\cos^n(\pi/n)}$. For $n = 3$ it gives $8$, for $n = 4$ it gives $4$, and as $n$ increases it approaches $1$. At $n = 2$ we have $\cos\frac{\pi}{2} = 0$, so there is no finite limit.

## Preveri se

? A fifth-order homogeneous equation has continuous coefficients on $\mathbb{R}$. Which statement is correct?
- Any five of its solutions form a basis of the solution space.
~ The solutions must be linearly independent. The solutions $y_1, 2y_1, 3y_1, \ldots$ do not form a basis.
+ Its solution space has dimension $5$, and one solution is determined by five initial values at the same point.
- A solution is uniquely determined by the value $y(0)$.
~ This holds for the first order. For the fifth you also need $y'(0)$, $y''(0)$, $y'''(0)$ and $y^{(4)}(0)$.
> The order of the equation equals the dimension of the solution space and the number of initial conditions.

? The deviation of the speed of an electric motor satisfies the equation $y''' + 6y'' + 11y' + 6y = 7e^{-t}$. A particular solution is $y_p = Ate^{-t}$. Enter $A$.
= 3.5 | 0.01
~ 7 | You did not divide the coefficient by $P'(-1)$.
~ 0.29 | You substituted $\mu = 1$ instead of $\mu = -1$ and got $\frac{7}{24}$. The sign of the exponent matters.
> $P(-1) = 0$, so the factor $t$ is needed. $P'(\lambda) = 3\lambda^2 + 12\lambda + 11$, $P'(-1) = 2$ and $A = \frac{7}{2} = 3.5$.

? A student solves $y^{(4)} + 8y'' + 16y = 0$. (1) $\lambda^4 + 8\lambda^2 + 16 = 0$. (2) $(\lambda^2+4)^2 = 0$. (3) $\lambda = \pm2i$. (4) $y = C_1\cos 2t + C_2\sin 2t$. Where is the mistake?
- In step (2): the polynomial cannot be factorised like this.
~ The factorisation is correct: $(\lambda^2+4)^2 = \lambda^4 + 8\lambda^2 + 16$.
- In step (3): the roots should be $\pm2$.
~ From $\lambda^2 = -4$ it follows that $\lambda = \pm2i$. Real roots would come from the equation $\lambda^2 = 4$.
+ In step (4): the pair is double, so the terms $t\cos 2t$ and $t\sin 2t$ are missing.
> A fourth-order equation needs four constants: $y = (C_1 + C_3t)\cos 2t + (C_2 + C_4t)\sin 2t$.

? The figure shows the responses of two chains of RC stages to a short pulse. Which curve solves $(D+1)^3y = 0$ but not $(D+1)^2y = 0$?
:::risba graf
opis: Two curves from t = 0 to 8 ms, both starting at the origin. Curve A rises steeply at once and reaches a peak of 0.37 at t = 1. Curve B starts horizontally and reaches a peak of 0.27 at t = 2.
x: 0 .. 8 | 1 | t [ms]
y: 0 .. 0,5 | 0,1 | y
f: x*e^(-x) | modra
f: x^2/2*e^(-x) | oranžna črtkano
napis: 1,2; 0,41 | A | sredina | modra
napis: 3,3; 0,25 | B | sredina | oranžna
:::
- Curve A, because it rises faster.
~ A fast start means a non-zero $y'(0)$. This is $te^{-t}$, which already solves the second-order equation.
+ Curve B, because it starts with a horizontal tangent.
- Neither, because a solution with the root $-1$ can only fall.
~ This is true only for $e^{-t}$. The factors $t$ and $t^2$ make the solution rise at first.
> A is $te^{-t}$ with its peak at $t = 1$, B is $\frac{t^2}{2}e^{-t}$ with its peak at $t = 2$. If B solved the second-order equation, it would be zero the whole time because $y(0) = y'(0) = 0$.

? An amplifier with three identical, separated RC stages in negative feedback has $K = 10$ and oscillates annoyingly. Which measure reliably removes the oscillation?
- We increase the gain to $K = 20$, so that the loop corrects deviations more strongly.
~ A stronger loop pushes the roots even further into the right half-plane, and the oscillation grows faster.
- We add a fourth identical RC stage, so that the signal is smoothed more.
~ An additional stage increases the delay. The limit drops from $8$ to $4$.
+ We reduce the gain to $K = 5$.
> A loop with three identical stages is stable exactly for $K < 8$. At $K = 5$ all the roots lie in the left half-plane and the deviation dies away.

<<RACUN
enako: (x+3)*(x^2+3) | x^3+3*x^2+3*x+9
enako: (x+1)*(x+2)*(x+3) | x^3+6*x^2+11*x+6
resi: a+b+c=0, -a-2*b-3*c=0, a+4*b+9*c=2 | a, b, c | a=1, b=-2, c=1
enako: e^(-t)*(1-e^(-t))^2 | e^(-t)-2*e^(-2*t)+e^(-3*t)
vrednost: 4/27 | 0.148
vrednost: 6-6*e^(-3)*8.5 | 3.46
vrednost: 6*(1-e^(-3)) | 5.70
enako: (x+1)*(x^2+4) | x^3+x^2+4*x+4
resi: 2+a+b=0, 2-a+2*c=0, -4+a-4*b=0 | a, b, c | a=-4/5, b=-6/5, c=-7/5
vrednost: sqrt(1.2^2+1.4^2) | 1.84
enako: (x+2)^2*(x^2+9) | x^4+4*x^3+13*x^2+36*x+36
odvod: ln(1/cos(t)+tan(t))-t*cos(t)+sin(t)*ln(cos(t)) | t | t*sin(t)+cos(t)*ln(cos(t))
vrednost: 1+ln(2+sqrt(3))-pi/6-sqrt(3)/2*ln(2) | 1.193
enako: (x^2+1)*(x^2+4*x+5) | (x+1)^4+4
vrednost: 1000/(2*pi) | 159.155
vrednost: 1000*sqrt(3)/(2*pi) | 275.664
vrednost: 2*pi/sqrt(3) | 3.63
enako: (x+1)*(x^2+x+1) | x^3+2*x^2+2*x+1
vrednost: 7/(3-12+11) | 3.5
enako: (x^2+4)^2 | x^4+8*x^2+16
>>

:::simboli
y | required function (output voltage or deviation) | | | the quantity is described in each example
t | time | | | in the examples in ms or s
n | order of the equation | | – |
a_0, a_1, a_{n-1} | coefficients of the equation | | |
f | right-hand side of the equation | | |
L | left-hand side of the equation as a linear operator | L[y] = f | | in Example 3 inductance in H
C | capacitance of the capacitor | | F |
e | base of the natural logarithm | | – |
i | imaginary unit | i^2 = -1 | – |
d | sign for the differential | | |
D | operator of differentiation with respect to time | D[y] = y' | |
u_1, u_2, u_3 | deviations of the voltages across the three capacitors | | V |
K | loop gain | K = \kappa^3 | – |
\kappa | root of the loop gain | | – | the cube root for three stages, the fourth root for four
y_h | general solution of the homogeneous equation | y_h = C_1y_1 + \cdots + C_ny_n | |
y_p | particular solution | L[y_p] = f | |
y_1, y_2, y_3, y_n | solutions of the homogeneous equation in the basis | | |
C_1, C_2, C_3, C_n | constants of the general solution | | | in variation of constants they are functions of time
W | Wronskian determinant | | |
\lambda | root of the characteristic polynomial | P(\lambda) = 0 | |
\lambda_1, \lambda_2, \lambda_3, \lambda_{2,3} | individual roots of the characteristic polynomial | | |
P | characteristic polynomial | | |
u | function beside the exponential factor, or output voltage | | | in the examples the output voltage in V
Q | polynomial with unknown coefficients | | | in the proof the remaining factor of the polynomial $P$
s | multiplicity of the number $\mu$ as a root | | – | the variable in the Laplace transform
\mu | exponent of the right-hand side | | |
B | coefficient of the right-hand side | f = Be^{\mu t} | |
\varphi | deviation of the rotation | | rad |
\omega_0 | natural angular frequency of the LC filter | \omega_0^2 = \frac{1}{LC} | rad/s |
w | voltage after the LC filter | u' + u = w | V |
v | input voltage | | V |
A | coefficient of the resonant trial solution | | |
g | impulse response | | |
\tau | variable of integration | | |
t_0 | initial time | | |
\alpha | real part of a root (rate of dying away or growth) | | |
\beta | imaginary part of a root (angular frequency) | | |
m | multiplicity of a root | | – |
:::
