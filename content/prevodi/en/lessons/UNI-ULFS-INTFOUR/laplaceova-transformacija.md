---
izvirnik: 97ed63d57c60
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At a monitoring station by a reservoir, staff notice that a factory upstream has started to discharge water containing nitrate. The hydrologist must quickly estimate how the concentration in the lake will grow, when it will exceed the limit and what will happen when the discharge is stopped after five days. The model is a simple linear differential equation, but the right-hand side changes abruptly at switch-off, and the initial concentration is not zero.

The classical solution (homogeneous solution, trial solution, constants from the conditions) becomes clumsy here: you solve each section separately and glue the solutions together. The **Laplace transform** turns the equation into an algebraic equation for a new function $Y(s)$; the initial conditions are already included in it, and the jump on the right-hand side is just a factor $e^{-Ts}$. You solve the algebra, then return to $y(t)$ with the **inverse transform**.

You need an integral with a parameter, integration by parts, the decomposition of a rational function into partial fractions and linear differential equations. You already know the Fourier transform; the Laplace transform is its “one-sided” sister for processes that begin at $t = 0$.

## Razlaga

**1. First an example.** Solve $y' + 2y = 4$, $y(0) = 1$. We multiply both sides by $e^{-st}$ and integrate from $0$ to $\infty$; we denote the resulting function of the variable $s$ by $Y(s)$. For the derivative, integrating by parts:

$$\int_0^\infty e^{-st}y'\,dt = \big[e^{-st}y\big]_0^\infty + s\int_0^\infty e^{-st}y\,dt = sY - y(0),$$

if $e^{-st}y \to 0$. For the constant we have $\int_0^\infty 4e^{-st}\,dt = \frac4s$ for $s > 0$. The equation becomes algebraic:

$$sY - 1 + 2Y = \frac4s.$$

Hence $Y = \frac{s + 4}{s(s + 2)} = \frac2s - \frac{1}{s + 2}$. Since $\frac2s$ is the transform of the constant $2$ and $\frac{1}{s+2}$ is the transform of $e^{-2t}$, we have $y = 2 - e^{-2t}$. Check: $y(0) = 1$ and $y' + 2y = 2e^{-2t} + 4 - 2e^{-2t} = 4$. No trial solution, and no separate determination of a constant.

**2. Definition.** Let $f$ be defined for $t \ge 0$.

**Definition.** The **Laplace transform** of the function $f$ is

$$F(s) = \int_0^\infty e^{-st} f(t)\,dt,$$

for those $s$ for which the improper integral converges. We write $F = \mathcal{L}\{f\}$ and $f = \mathcal{L}^{-1}\{F\}$; $f$ is the **original**, $F$ its **transform**.

**Definition.** A function $f$ is of **exponential order** $a$ if there exist $M > 0$ and $t_0 \ge 0$ such that $|f(t)| \le Me^{at}$ for all $t \ge t_0$. A function is **piecewise continuous** on $[0, \infty)$ if on every bounded interval it has only finitely many jumps with finite limits.

**Theorem (existence).** If $f$ is piecewise continuous on $[0, \infty)$ and of exponential order $a$, then $F(s)$ exists (the integral converges absolutely) for all $s > a$, and $F(s) \to 0$ as $s \to \infty$.

**Proof.** On $[0, t_0]$ the function $f$ is bounded, $|f| \le K$, so the integral exists there and for $s > 0$ its absolute value is at most $\frac{K}{s}$. For $t \ge t_0$ we have $|e^{-st}f(t)| \le Me^{-(s-a)t}$, and $\int_{t_0}^\infty Me^{-(s-a)t}\,dt = \frac{M e^{-(s-a)t_0}}{s - a}$ is finite for $s > a$. By the comparison test the integral converges absolutely. Both bounds tend to $0$ as $s \to \infty$. $\square$

Polynomials, $e^{at}$, $\sin$ and $\cos$ are of exponential order; $e^{t^2}$ is not, since it grows faster than any $e^{at}$.

**3. Basic transforms.** For $f = e^{at}$ and $s > a$:

$$\mathcal{L}\{e^{at}\} = \int_0^\infty e^{-(s-a)t}\,dt = \frac{1}{s - a}.$$

For $a = 0$ we get $\mathcal{L}\{1\} = \frac1s$. With $a = i\omega$ and Euler's formula we have $\frac{1}{s - i\omega} = \frac{s + i\omega}{s^2 + \omega^2}$; the real part is the transform of the cosine, the imaginary part that of the sine. Integration by parts and induction give $\mathcal{L}\{t^n\} = \frac{n!}{s^{n+1}}$.

| $f(t)$ | $F(s)$ | for |
|---|---|---|
| $1$ | $\frac1s$ | $s > 0$ |
| $t^n$ | $\frac{n!}{s^{n+1}}$ | $s > 0$ |
| $e^{at}$ | $\frac{1}{s-a}$ | $s > a$ |
| $\cos\omega t$ | $\frac{s}{s^2+\omega^2}$ | $s > 0$ |
| $\sin\omega t$ | $\frac{\omega}{s^2+\omega^2}$ | $s > 0$ |

**4. Properties.** Let $\mathcal{L}\{f\} = F$ and $\mathcal{L}\{g\} = G$.

- **Linearity:** $\mathcal{L}\{\alpha f + \beta g\} = \alpha F + \beta G$, because the integral is linear.
- **Shift in $s$ (damping):** $\mathcal{L}\{e^{at}f(t)\} = F(s - a)$. In the integral the factor $e^{at}$ combines with $e^{-st}$ into $e^{-(s-a)t}$.
- **Shift in $t$ (delay):** with the unit step $u(t - T)$, which is $0$ for $t < T$ and $1$ for $t \ge T$, we have $\mathcal{L}\{u(t - T)f(t - T)\} = e^{-Ts}F(s)$ for $T \ge 0$. The substitution $\tau = t - T$ takes $e^{-sT}$ out of the integral.

**Theorem (transform of the derivative).** Let $f$ be continuous on $[0, \infty)$ and of exponential order $a$, and let $f'$ be piecewise continuous. Then for $s > a$

$$\mathcal{L}\{f'\} = sF(s) - f(0).$$

**Proof.** Integration by parts: $\int_0^R e^{-st}f'\,dt = e^{-sR}f(R) - f(0) + s\int_0^R e^{-st}f\,dt$. Since $|e^{-sR}f(R)| \le Me^{-(s-a)R} \to 0$ for $s > a$, in the limit $R \to \infty$ we get the claim. (If $f'$ has jumps, we split the integral into sections; the continuity of $f$ makes the boundary terms at the interior points cancel.) $\square$

If we apply the theorem to $f'$, it follows that

$$\mathcal{L}\{f''\} = s^2F(s) - sf(0) - f'(0).$$

In the transform, differentiation turns into multiplication by $s$, and the initial values are subtracted. That is why the transform is so convenient for initial value problems.

:::premisli
Check the theorem on $f = e^{at}$: what do you get on the left and what on the right? Why is it important that we subtract $f(0)$?
---
Left-hand side: $\mathcal{L}\{ae^{at}\} = \frac{a}{s - a}$. Right-hand side: $\frac{s}{s - a} - 1 = \frac{a}{s - a}$. The functions $e^{at}$ and $e^{at} + 5$ have the same derivative, so the same transform of the derivative, but their $sF(s)$ differ by $5$. The term $-f(0)$ subtracts exactly this difference; without it the same derivative would get two different transforms.
:::

**5. The inverse transform.** That it makes sense to return to the original is guaranteed by:

**Theorem (Lerch, uniqueness).** If $f$ and $g$ are continuous on $[0, \infty)$, of exponential order and have the same transform for all sufficiently large $s$, then $f = g$ on $[0, \infty)$.

In practice the transform is a rational function $\frac{P(s)}{Q(s)}$ with $\deg P < \deg Q$. We find the inverse in three steps:

1. factorise $Q$ into linear and irreducible quadratic factors;
2. write down the partial fractions; for a simple factor $s - a$ the coefficient is $A = \frac{P(a)}{Q'(a)}$ (or we cover up the factor and substitute $s = a$);
3. complete the square $(s + \alpha)^2 + \beta^2$ in the quadratic factor and use the shift in $s$: $\frac{s + \alpha}{(s+\alpha)^2 + \beta^2} \mapsto e^{-\alpha t}\cos\beta t$, $\frac{\beta}{(s+\alpha)^2 + \beta^2} \mapsto e^{-\alpha t}\sin\beta t$.

The zeros of the denominator are called the **poles** of the transform. Each pole $a$ gives a term $e^{at}$ in the original, a pair $-\alpha \pm i\beta$ gives a damped oscillation, and a pole of multiplicity $k$ also gives the factors $t, \dots, t^{k-1}$ (from $\mathcal{L}\{t^n e^{at}\} = \frac{n!}{(s-a)^{n+1}}$).

:::premisli
The transform of a solution has the poles $-0.5$, $-2 + 3i$ and $-2 - 3i$. Which term of the original will prevail after a long time, and will the solution oscillate?
---
$e^{-0.5t}$ prevails, because it decreases most slowly (the pole closest to the imaginary axis). The oscillating part $e^{-2t}(\dots)$ dies away quickly, so later the solution no longer oscillates and decays monotonically.
:::

**6. A recipe for an initial value problem.** For $y'' + py' + qy = f(t)$ with constants $p$, $q$ and conditions $y(0)$, $y'(0)$:

1. transform both sides using the theorem on the transform of the derivative;
2. express $Y(s)$;
3. decompose into partial fractions and read off $y(t)$ from the table;
4. check $y(0)$ and $y'(0)$.

## Rešeni primeri

### Example 1 (easier)

Find the original of the function $F(s) = \frac{3s + 5}{(s + 1)(s + 3)}$.

**Podatki:** $F(s) = \frac{3s + 5}{(s + 1)(s + 3)}$
**Iščemo:** $f(t) = \mathcal{L}^{-1}\{F\}$

:::formula
$\frac{P(s)}{(s - a)(s - b)} = \frac{A}{s - a} + \frac{B}{s - b}$; $\mathcal{L}^{-1}\left\{\frac{1}{s - a}\right\} = e^{at}$
:::

**Rešitev:**

1. The form: $\frac{3s + 5}{(s+1)(s+3)} = \frac{A}{s + 1} + \frac{B}{s + 3}$.
2. We cover up $s + 1$ and substitute $s = -1$: $A = \frac{-3 + 5}{2} = 1$.
3. We cover up $s + 3$ and substitute $s = -3$: $B = \frac{-9 + 5}{-2} = 2$.
4. The pole $-1$ gives $e^{-t}$, the pole $-3$ gives $e^{-3t}$ (watch the sign).
5. Answer: $f(t) = e^{-t} + 2e^{-3t}$.

### Example 2

A pond is fed by a stream with a nitrate concentration of $c_\mathrm{v} = 50\,\mathrm{mg/L}$; the ratio of the flow rate to the volume is $k = 0.2\,\mathrm{day^{-1}}$. At $t = 0$ the pond has $c(0) = 10\,\mathrm{mg/L}$. The concentration satisfies the equation $c' + kc = kc_\mathrm{v}$. Find $c(t)$ and the time at which it reaches $40\,\mathrm{mg/L}$.

**Podatki:** $c_\mathrm{v} = 50\,\mathrm{mg/L}$, $k = 0.2\,\mathrm{day^{-1}}$, $c(0) = 10\,\mathrm{mg/L}$, limit $40\,\mathrm{mg/L}$
**Iščemo:** $c(t)$ and the time $t_1$ at which $c(t_1) = 40\,\mathrm{mg/L}$

:::formula
$\mathcal{L}\{c'\} = sC - c(0)$; $\mathcal{L}\{1\} = \frac1s$; $\mathcal{L}\{e^{at}\} = \frac{1}{s-a}$
:::

**Rešitev:**

1. The right-hand side is $kc_\mathrm{v} = 10\,\mathrm{mg\,L^{-1}\,day^{-1}}$; we measure time in days.
2. We transform: $sC - 10 + 0.2C = \frac{10}{s}$.
3. We express: $C = \frac{10s + 10}{s(s + 0.2)}$.
4. Decomposition: $C = \frac{A}{s} + \frac{B}{s + 0.2}$; at $s = 0$: $A = \frac{10}{0.2} = 50$; at $s = -0.2$: $B = \frac{-2 + 10}{-0.2} = -40$.
5. Original: $c(t) = 50 - 40e^{-0.2t}$ (in $\mathrm{mg/L}$). Check: $c(0) = 50 - 40 = 10$.
6. The condition $50 - 40e^{-0.2t_1} = 40$ gives $e^{-0.2t_1} = \frac14$, $t_1 = \frac{\ln 4}{0.2}$.
7. $t_1 = 6.93\,\mathrm{days}$.
8. Answer: $c(t) = 50 - 40e^{-0.2t}\,\mathrm{mg/L}$; it reaches the limit of $40\,\mathrm{mg/L}$ after approximately $6.9$ days and approaches the value of the stream, $50\,\mathrm{mg/L}$.

### Example 3 (harder)

Solve the initial value problem $y'' + 2y' + 5y = 8e^{-t}$, $y(0) = 0$, $y'(0) = 2$.

**Podatki:** equation $y'' + 2y' + 5y = 8e^{-t}$, $y(0) = 0$, $y'(0) = 2$
**Iščemo:** the solution $y(t)$

:::formula
$\mathcal{L}\{y''\} = s^2Y - sy(0) - y'(0)$; $\mathcal{L}\{e^{at}f(t)\} = F(s - a)$; $\mathcal{L}\{\cos\omega t\} = \frac{s}{s^2+\omega^2}$, $\mathcal{L}\{\sin\omega t\} = \frac{\omega}{s^2+\omega^2}$
:::

**Rešitev:**

1. We transform: $s^2Y - 2 + 2sY + 5Y = \frac{8}{s + 1}$, since $y(0) = 0$ and $y'(0) = 2$.
2. Since $s^2 + 2s + 5 = (s + 1)^2 + 4$, we have $Y = \frac{2}{(s+1)^2 + 4} + \frac{8}{(s + 1)\big((s+1)^2 + 4\big)}$.
3. All the terms are functions of $u = s + 1$, so by the shift in $s$ we first find the original for the variable $u$ and at the end multiply it by $e^{-t}$.
4. Decomposition: $\frac{8}{u(u^2 + 4)} = \frac{A}{u} + \frac{Bu + D}{u^2 + 4}$; at $u = 0$ we have $A = \frac84 = 2$. From $8 = 2(u^2 + 4) + (Bu + D)u$ it follows that $B = -2$, $D = 0$.
5. So $Y = \frac{2}{u} - \frac{2u}{u^2 + 4} + \frac{2}{u^2 + 4}$ with $u = s + 1$.
6. The originals in $u$: $\frac2u \mapsto 2$; $\frac{2u}{u^2+4} \mapsto 2\cos 2t$; $\frac{2}{u^2+4} \mapsto \sin 2t$.
7. The shift in $s$ by $-1$ multiplies by $e^{-t}$: $y = e^{-t}(2 - 2\cos 2t + \sin 2t)$.
8. Check: $y(0) = 2 - 2 + 0 = 0$; $y' = e^{-t}(-2 + 4\cos 2t + 3\sin 2t)$, so $y'(0) = -2 + 4 = 2$.
9. Answer: $y = e^{-t}(2 - 2\cos 2t + \sin 2t)$. The right-hand side $8e^{-t}$ gives the “non-oscillating” part $2e^{-t}$, and the natural damped oscillation gives the part with the cosine and the sine.

### Example 4: your turn

A weight on a damped spring satisfies $y'' + 4y' + 13y = 0$, $y(0) = 2$, $y'(0) = -2$. Find $y(t)$.

**Podatki:** $y'' + 4y' + 13y = 0$, $y(0) = 2$, $y'(0) = -2$
**Iščemo:** $y(t)$

:::formula
$\mathcal{L}\{y''\} = s^2Y - sy(0) - y'(0)$; $\frac{s+\alpha}{(s+\alpha)^2+\beta^2} \mapsto e^{-\alpha t}\cos\beta t$, $\frac{\beta}{(s+\alpha)^2+\beta^2} \mapsto e^{-\alpha t}\sin\beta t$
:::

**Rešitev:**

1. We transform: $s^2Y - 2s + 2 + 4(sY - 2) + 13Y = 0$.
2. We express: $Y = \frac{2s + 6}{s^2 + 4s + 13} = \frac{2s + 6}{(s + 2)^2 + 9}$.
3. Write the numerator as $2(s + 2) + \dots$ and read off the original using the shift in $s$. Check $y(0)$.

:::premisli
What is $y(t)$?
---
$2s + 6 = 2(s + 2) + 2$, so $Y = 2\frac{s + 2}{(s+2)^2 + 9} + \frac23 \cdot \frac{3}{(s+2)^2 + 9}$ and $y = e^{-2t}\left(2\cos 3t + \frac23\sin 3t\right)$; $y(0) = 2$.
:::

## Pogoste napake

- **The sign at a pole.** From $\frac{1}{s + 2}$ we get $e^{-2t}$, not $e^{2t}$: the pole is $s = -2$. It helps if you always write $\frac{1}{s - a}$ and read off $a$.
- **Forgotten initial condition.** $\mathcal{L}\{y'\} = sY$ holds only when $y(0) = 0$. For $\mathcal{L}\{y''\}$ we subtract both terms, $sy(0)$ and $y'(0)$; often the $s$ in $sy(0)$ is missing.
- **The transform of a product is not the product of the transforms.** $\mathcal{L}\{t\sin t\} \ne \frac{1}{s^2} \cdot \frac{1}{s^2+1}$. The product of transforms is the transform of the **convolution** (see “More precisely”), not of the product of the originals.
- **Sine and cosine swapped.** The numerator is $s$ for the cosine and $\omega$ for the sine. For $\frac{2}{s^2 + 4}$ the original is $\sin 2t$, not $2\sin 2t$.
- **Wrong delay.** $e^{-Ts}F(s)$ is the transform of $u(t - T)f(t - T)$, not of $u(t - T)f(t)$. Before transforming, write the function in shifted form, for example $u(t - 5)\,t = u(t - 5)\big((t - 5) + 5\big)$.

## Povzetek

- $F(s) = \int_0^\infty e^{-st}f(t)\,dt$ exists for $s > a$ if $f$ is piecewise continuous and of exponential order $a$.
- Table: $1 \mapsto \frac1s$, $t^n \mapsto \frac{n!}{s^{n+1}}$, $e^{at} \mapsto \frac{1}{s-a}$, $\cos\omega t \mapsto \frac{s}{s^2+\omega^2}$, $\sin\omega t \mapsto \frac{\omega}{s^2+\omega^2}$.
- Properties: linearity; $e^{at}f \mapsto F(s - a)$; $u(t-T)f(t-T) \mapsto e^{-Ts}F$; $f' \mapsto sF - f(0)$; $f'' \mapsto s^2F - sf(0) - f'(0)$.
- Inverse: partial fractions, completing the square, shift in $s$; uniqueness is guaranteed by Lerch's theorem.
- Initial value problem: transform, express $Y$, decompose, read off the original, check the conditions.

## Za izpit

You must be able to state:

- the definition of the Laplace transform and of a function of exponential order,
- the existence theorem with its conditions and proof (comparison with $Me^{-(s-a)t}$),
- the derivation of the transforms of $e^{at}$, $\cos\omega t$, $\sin\omega t$ and of both shifts,
- the theorem on the transform of the derivative with its conditions and proof, and the consequence for $f''$,
- Lerch's theorem (its meaning for the inverse) and the procedure with partial fractions.

### Task 1

Into the pond from Example 2 ($k = 0.2\,\mathrm{day^{-1}}$), which was initially free of nitrate, a factory discharges water for $5$ days, so that the right-hand side of the equation $c' + 0.2c = f(t)$ equals $f = 10\,\mathrm{mg\,L^{-1}\,day^{-1}}$ for $0 \le t < 5$ and $0$ afterwards. Find $c(t)$ for all $t \ge 0$, the maximum concentration and the concentration after $10$ days.

**Rešitev:**

1. We write the right-hand side with a step: $f(t) = 10\big(1 - u(t - 5)\big)$, so $F(s) = \frac{10}{s}\left(1 - e^{-5s}\right)$.
2. We transform ($c(0) = 0$): $(s + 0.2)C = F$, so $C = \left(1 - e^{-5s}\right)G(s)$ with $G = \frac{10}{s(s + 0.2)}$.
3. Decomposition: $G = \frac{50}{s} - \frac{50}{s + 0.2}$, original $g(t) = 50\left(1 - e^{-0.2t}\right)$.
4. By the shift in $t$: $c(t) = g(t) - u(t - 5)\,g(t - 5)$.
5. For $0 \le t < 5$: $c = 50\left(1 - e^{-0.2t}\right)$, the concentration rises.
6. For $t \ge 5$: $c = 50\left(e^{-0.2(t-5)} - e^{-0.2t}\right) = 50(e - 1)e^{-0.2t}$, the concentration falls.
7. It is largest at $t = 5$: $c_{\max} = 50\left(1 - e^{-1}\right) = 31.6\,\mathrm{mg/L}$; both formulas agree there, $c$ is continuous.
8. After $10$ days: $c = 50(e - 1)e^{-2} = 11.6\,\mathrm{mg/L}$.
9. Answer: $c$ rises to $31.6\,\mathrm{mg/L}$ at the end of the discharge, then decays exponentially; after $10$ days it is $11.6\,\mathrm{mg/L}$.

### Task 2

Solve $y'' - 2y' + y = 2e^{t}$, $y(0) = 1$, $y'(0) = 0$.

**Rešitev:**

1. We transform: $s^2Y - s - 2(sY - 1) + Y = \frac{2}{s - 1}$.
2. Since $s^2 - 2s + 1 = (s - 1)^2$: $Y = \frac{s - 2}{(s - 1)^2} + \frac{2}{(s - 1)^3}$.
3. We write the numerator as $s - 2 = (s - 1) - 1$: $Y = \frac{1}{s - 1} - \frac{1}{(s - 1)^2} + \frac{2}{(s - 1)^3}$.
4. From $\mathcal{L}\{t^ne^{t}\} = \frac{n!}{(s - 1)^{n+1}}$: $\frac{1}{(s-1)^2} \mapsto te^t$, $\frac{2}{(s-1)^3} \mapsto t^2e^t$.
5. $y = e^t(1 - t + t^2)$.
6. Check: $y' = e^t(t^2 + t)$, $y'' = e^t(t^2 + 3t + 1)$; $y'' - 2y' + y = 2e^t$, $y(0) = 1$, $y'(0) = 0$.
7. Answer: $y = (1 - t + t^2)e^t$. The triple pole $1$ (two from the equation, one from the right-hand side) gives the factor $t^2$; this is resonance, which in the trial-solution method is handled by the factor $t^k$.

### Task 3

State precisely and prove the theorem on the existence of the Laplace transform. Then justify whether $\mathcal{L}\{e^{t^2}\}$ exists.

**Rešitev:**

1. Theorem: if $f$ is piecewise continuous on $[0, \infty)$ and $|f(t)| \le Me^{at}$ for $t \ge t_0$, then $\int_0^\infty e^{-st}f\,dt$ converges absolutely for every $s > a$.
2. Proof: on $[0, t_0]$ a piecewise continuous function is bounded and integrable; for $t \ge t_0$ we have $|e^{-st}f| \le Me^{-(s-a)t}$ and $\int_{t_0}^\infty Me^{-(s-a)t}\,dt = \frac{M}{s - a}e^{-(s-a)t_0} < \infty$. By the comparison test the integral converges.
3. For $f = e^{t^2}$ and any $s$ we have $e^{-st}e^{t^2} = e^{t(t - s)}$.
4. For $t \ge s + 1$ (and $t \ge 1$) we have $t(t - s) \ge t \ge 1$, so the integrand is $\ge e$ on an unbounded interval.
5. The integral diverges for every $s$.
6. Answer: $\mathcal{L}\{e^{t^2}\}$ does not exist; the function is not of exponential order, so the condition of the theorem is essential for this case (the theorem itself gives only a sufficient condition).

## Drugače: Z analogijo

Before calculators, engineers multiplied with logarithms: they “translated” the two numbers into logarithms, added them (easier than multiplying) and translated back with the antilogarithm. The Laplace transform does the same at a higher level. The translation $f \mapsto F$ turns differentiation into multiplication by $s$, and a differential equation into an algebraic one. In the “world of transforms” you solve it with fractions, then read off the solution with the inverse (the “antilogarithm”). The table of transforms is your table of logarithms. Just as the logarithm works only for positive numbers, the transform too has a condition: it certainly works for piecewise continuous functions of exponential order (a sufficient condition).

## Drugače: Uporaba v stroki

- **Environmental engineering.** Lakes, ponds and reactors of treatment plants are “boxes” with an inflow and an outflow; a spill or a discharge is a step or a short pulse on the right-hand side. With $e^{-Ts}$ the start and the end of a discharge are treated together, as in Task 1.
- **Hydrology.** The response of a catchment to a short downpour of unit depth is the unit hydrograph; the run-off for any rainfall is the convolution of the precipitation with this response, and in the transform just a product.
- **Box climate models.** The temperature of an ocean layer satisfies $C\,T' + \lambda T = F(t)$ with radiative forcing $F$. The transform shows the time constant $\frac{C}{\lambda}$ and the response to a sudden rise in $\mathrm{CO_2}$.
- **Control engineering.** The ratio of the transforms of the output and the input is the **transfer function** (the next topic); from its poles engineers judge whether a system will be stable and whether it will oscillate.

## Drugače: Bolj natančno

**Abscissa of convergence.** If $F(s_0)$ converges, then $F(s)$ converges for all $s > s_0$. Hence there exists $\sigma_c$ such that the integral converges for $s > \sigma_c$ and diverges for $s < \sigma_c$. For complex $s$, $F$ is holomorphic in the half-plane $\operatorname{Re} s > \sigma_c$.

**Convolution.** For $(f * g)(t) = \int_0^t f(\tau)g(t - \tau)\,d\tau$ we have $\mathcal{L}\{f * g\} = F \cdot G$. Example: $\frac{1}{s^2(s^2+1)}$ is the transform of $t * \sin t = t - \sin t$.

**The initial and final value theorems.** Under suitable conditions $\lim_{s \to \infty} sF(s) = f(0^+)$; if all the poles of $sF(s)$ have a negative real part, then $\lim_{t \to \infty} f(t) = \lim_{s \to 0} sF(s)$. In Example 2 $sC(s) \to 50$, which is the final concentration.

**Connection with the Fourier transform.** For $s = \sigma + i\omega$, $F(s)$ is the Fourier transform of the function $e^{-\sigma t}f(t)$ (for $t \ge 0$, otherwise $0$). The factor $e^{-\sigma t}$ makes it possible to transform even functions that grow. The formula for the inverse is the Bromwich integral $f(t) = \frac{1}{2\pi i}\int_{\sigma - i\infty}^{\sigma + i\infty} e^{st}F(s)\,ds$, which we calculate with residues; the decomposition into fractions is its algebraic shortcut.

## Preveri se

? Which function does **not** belong with the others (all the others have a Laplace transform)?
- $t^5$
~ Polynomials are of exponential order; $\mathcal{L}\{t^5\} = \frac{120}{s^6}$.
- $e^{3t}\cos t$
~ It is of exponential order $3$; the transform exists for $s > 3$.
+ $e^{t^2}$
- $u(t - 2)$
~ The step is piecewise continuous and bounded; its transform is $\frac{e^{-2s}}{s}$.
> $e^{t^2}$ grows faster than any $e^{at}$, so the integral $\int_0^\infty e^{t^2 - st}\,dt$ diverges for every $s$.

? What is the value $f(0)$ of the original of the transform $F(s) = \frac{4}{s + 2} - \frac{1}{s - 3}$?
- $5$
~ The sign of the second term is lost: $f(0) = 4 + (-1)$, not $4 + 1$.
+ $3$
- $-1$
~ The first term $4e^{-2t}$ has been forgotten, which contributes $4$ at $t = 0$.
- $\frac{4}{2} + \frac13$
~ This is $F(0) = 2 + \frac13$, not $f(0)$; the value of the transform at $s = 0$ is not the initial value of the original.
> $f(t) = 4e^{-2t} - e^{3t}$, so $f(0) = 4 - 1 = 3$.

? When solving $y'' + y = 0$ with the Laplace transform, why are the constants not determined separately?
- Because the equation has a unique solution without initial conditions.
~ Without conditions, a second-order equation has a two-parameter family of solutions.
+ Because the theorem on the transform of the derivative brings $y(0)$ and $y'(0)$ straight into the equation for $Y$.
- Because the inverse always gives the solution with $y(0) = 0$.
~ The inverse gives the solution whose conditions were inserted into $\mathcal{L}\{y''\}$, not necessarily the zero ones.
> $\mathcal{L}\{y''\} = s^2Y - sy(0) - y'(0)$; the conditions are part of the algebraic equation, so $Y$, and with it $y$, is already a specific solution.

? A student solves $y' - 3y = 0$, $y(0) = 2$. Which step is wrong? (1) $sY - 2 - 3Y = 0$; (2) $Y = \frac{2}{s - 3}$; (3) $y = 2e^{-3t}$.
- step (1)
~ The transform of the derivative is $sY - y(0) = sY - 2$; the step is correct.
- step (2)
~ From $(s - 3)Y = 2$ it does indeed follow that $Y = \frac{2}{s - 3}$.
+ step (3)
- no step is wrong
~ Check: $y = 2e^{-3t}$ gives $y' - 3y = -12e^{-3t} \ne 0$.
> The pole is $s = 3$, so $\frac{2}{s - 3} \mapsto 2e^{3t}$. The sign in the exponent is wrong.

? A discharge into a lake lasts from $t = 2$ to $t = 6$ days with intensity $q_0$. Which is the transform of the right-hand side $q(t)$?
- $\frac{q_0}{s}\left(e^{-2s} + e^{-6s}\right)$
~ Switching off at $t = 6$ means subtracting a step, not adding one.
+ $\frac{q_0}{s}\left(e^{-2s} - e^{-6s}\right)$
- $\frac{q_0}{s}\,e^{-4s}$
~ Only the duration of $4$ days is taken into account, not the start and the end of the discharge.
- $q_0\left(e^{-2s} - e^{-6s}\right)$
~ The transform of the step, $\frac1s$, is missing; $e^{-Ts}$ is only the delay.
> $q(t) = q_0\big(u(t - 2) - u(t - 6)\big)$, and the transform of the step $u(t - T)$ is $\frac{e^{-Ts}}{s}$.

:::simboli
f | original (a function of time) | | | defined for $t \ge 0$
F | transform (Laplace transform) of the function $f$ | F(s) = \int_0^\infty e^{-st} f(t)\,dt |
g | second original | |
G | transform of the function $g$ | |
s | variable of the transform | | | real, $s > a$
t | time | | day | in the tasks with the pond
y | the solution sought | |
Y | transform of the solution | |
y', y'' | first and second derivatives of the solution | |
a | exponent in $e^{at}$; order of growth; pole in the decomposition | | | $f$ grows at most like $Me^{at}$
M | constant in the growth estimate | |
\omega | angular frequency | | |
\alpha, \beta | coefficients of a linear combination; in completing the square the shift and the frequency | |
n | natural exponent | |
T | delay | | day
u | unit step (Heaviside function) | | – | in the decomposition also $u = s + 1$
A, B, D | coefficients of the partial fractions | |
P, Q | numerator and denominator of a rational transform | |
c | nitrate concentration in the pond | | mg/L
C | transform of the concentration | |
c_\mathrm{v} | concentration in the stream | | mg/L
k | ratio of the flow rate to the volume | | day^{-1}
e | Euler's number | | | $e \approx 2.718$
d | differential symbol in an integral ($dt$) | |
b | second pole in the decomposition into partial fractions | |
:::
