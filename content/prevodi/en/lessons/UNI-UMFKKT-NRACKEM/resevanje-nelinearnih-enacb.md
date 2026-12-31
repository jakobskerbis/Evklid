---
izvirnik: 8e3e1297692a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The equation $10\,t\,e^{-t/2} = 2$ looks simpler than a quadratic one. And yet there is no formula that would express $t$ with a root, a logarithm or any other function on a calculator. A program of fifteen lines nevertheless solves it to ten decimal places, and in four steps. Without a formula, by **guessing that corrects itself**.

Where does the equation come from? A patient takes a tablet. The concentration of the medicine in the blood plasma is approximately

$$c(t) = 10\,t\,e^{-t/2},$$

where $t$ is the time in hours and $c$ is in $\mathrm{mg/L}$. The medicine works only while $c \ge 2\,\mathrm{mg/L}$. A pharmacist has to know when the concentration falls below this limit in order to prescribe the time of the next dose. The answer is a solution of the equation above.

Similar equations give the pH of a weak acid or the volume of a real gas according to van der Waals. You solve them with two methods that you program with loops and functions: **bisection** and **Newton's method**.

## Razlaga

**First temptation: isolate the unknown.** From $10\,t\,e^{-t/2} = 2$ we get $t = 0.2\,e^{t/2}$. It looks as if we have expressed $t$, but $t$ is still on both sides. Every other attempt ends the same way, because $t$ is both in front of the exponential function and in its exponent. The equation is **nonlinear**: in a linear one the unknown would appear only as $k \cdot t$ (a constant times $t$), but here it also stands in the exponent.

The remedy lies in a different question. We move everything to one side:

$$f(t) = 10\,t\,e^{-t/2} - 2 = 0.$$

We are looking for a **zero** of the function $f$, that is a $t$ for which $f(t) = 0$. And we can calculate the value $f(t)$ for every $t$. That is enough.

**The picture in words.** The concentration rises quickly from $0$, reaches a peak $c \approx 7.36\,\mathrm{mg/L}$ at $t = 2\,\mathrm{h}$ and then slowly declines. The graph of $f$ is the same graph shifted down by $2$. It crosses the $t$ axis twice: soon after the tablet is taken (the medicine starts working) and a few hours later (it stops working).

**Second temptation: the same sign means there is no zero.** If a continuous function has **different signs** at the endpoints of the interval $[a, b]$, the graph must cross the axis at least once in between. This is guaranteed by the intermediate value theorem (Bolzano's theorem). But the converse is not true.

:::premisli
We have $f(0) = -2$ and $f(12) \approx -1.70$; both values are negative. How many zeros does $f$ have on $[0, 12]$? Use the picture in words above.
---
There are in fact two, at $t \approx 0.22\,\mathrm{h}$ and $t \approx 7.15\,\mathrm{h}$. In between, the graph rises above the axis and returns below it. The same sign at the endpoints means only that we know nothing: there may be no zeros, one (where the graph only touches the axis), two or more.
:::

**Bisection (the interval-halving method).** We take an interval on which $f$ changes sign, for example $[6, 8]$: $f(6) \approx 0.987 > 0$ and $f(8) \approx -0.535 < 0$. We calculate the value at the midpoint $m = \frac{a+b}{2}$. We keep the half in which the sign still changes. The interval is halved in every step, and the zero is trapped in it all the time.

| step | interval | midpoint $m$ | $f(m)$ |
|---|---|---|---|
| 1 | $[6,\ 8]$ | $7$ | $+0.114$ |
| 2 | $[7,\ 8]$ | $7.5$ | $-0.236$ |
| 3 | $[7,\ 7.5]$ | $7.25$ | $-0.068$ |
| 4 | $[7,\ 7.25]$ | $7.125$ | $+0.021$ |

After four steps we know that the zero is in $[7.125,\ 7.25]$. Bisection is slow but **reliable**: if $f$ is continuous and the signs at the start are different, it always reaches a zero.

**Third temptation: a faster method is always better.** Newton's method (the tangent method) starts with a single **initial approximation** $x_0$. At the point $(x_0, f(x_0))$ we draw the tangent to the graph and see where it crosses the $x$ axis. This intersection is the new approximation:

$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}.$$

Near the point of contact the tangent fits the graph well, so its intersection with the axis is often almost the zero. For our $f$ we have $f'(t) = 10\,e^{-t/2}\left(1 - \frac{t}{2}\right)$. From $t_0 = 8$ we get $t_1 \approx 7.0268$, $t_2 \approx 7.1519$, $t_3 \approx 7.1543$, which is already correct to four decimal places.

But Newton's method has its price. It needs the derivative, has no bracketing interval and can fail.

:::premisli
What happens if we start Newton's method at $t_0 = 2$, right at the peak of the concentration?
---
At the peak $f'(2) = 0$: the tangent is horizontal and never crosses the axis. In the formula we divide by zero, and the program stops with an error. Even near the peak $f'$ is small and the next approximation flies very far away.
:::

**Convergence.** A method **converges** if the sequence of approximations $x_0, x_1, x_2, \dots$ gets closer and closer to the zero $r$. How fast is shown by the behaviour of the error $e_n = |x_n - r|$:

- **Bisection: linear convergence.** The width of the interval is halved in every step. For one more decimal place you need approximately $3.3$ steps, because $2^{3.3} \approx 10$.
- **Newton: quadratic convergence.** Near the zero the new error is proportional to the square of the old one, $e_{n+1} \approx C\,e_n^2$. The number of correct decimal places approximately doubles in every step.

Because the method does not hit the zero exactly, a program needs a **stopping criterion**: we end the loop when the correction $|x_{n+1} - x_n|$ (in bisection, the width of the interval) is smaller than the chosen **tolerance** $\varepsilon$. For Newton's method we also add a maximum permitted number of steps, otherwise the loop may run for ever.

```python
from math import exp

def f(t):
    return 10*t*exp(-t/2) - 2

def df(t):
    return 10*exp(-t/2)*(1 - t/2)

def bisection(f, a, b, tol):
    if f(a)*f(b) > 0:
        raise ValueError("f(a) and f(b) must have different signs")
    while b - a > tol:
        m = (a + b)/2
        if f(a)*f(m) <= 0:
            b = m        # the zero is in the left half
        else:
            a = m        # the zero is in the right half
    return (a + b)/2

def newton(f, df, x, tol, max_steps=50):
    for k in range(max_steps):
        correction = f(x)/df(x)
        x = x - correction
        if abs(correction) < tol:
            return x
    raise RuntimeError("Newton's method did not converge")

print(bisection(f, 6, 8, 1e-6), newton(f, df, 8, 1e-10))
```

In practice the two methods are often combined: a few steps of bisection for a safe interval, then Newton for quick accuracy.

## Rešeni primeri

### Example 1: bisection by hand

The concentration of the medicine is $c(t) = 10\,t\,e^{-t/2}$ ($t$ in hours, $c$ in $\mathrm{mg/L}$). The minimum effective concentration is $2\,\mathrm{mg/L}$. Use two steps of bisection on the interval $[6, 8]$ to narrow down the interval in which the concentration falls below the limit.

**Podatki:** $c(t) = 10\,t\,e^{-t/2}$, limit $c = 2\,\mathrm{mg/L}$, initial interval $[6\,\mathrm{h},\ 8\,\mathrm{h}]$, $2$ steps
**Iščemo:** an interval of width $0.5\,\mathrm{h}$ that contains a zero of $f(t) = c(t) - 2$

:::formula
$m = \dfrac{a+b}{2}$; we keep the half at whose endpoints $f$ has different signs.
:::

**Rešitev:**

1. Check the start: $f(6) \approx +0.987$, $f(8) \approx -0.535$. The signs are different, so the zero is in $[6, 8]$.
2. First step: $m = \frac{6 + 8}{2} = 7$, $f(7) \approx +0.114$. Since $f(7)$ is positive like $f(6)$, the change of sign is in the right half: the new interval is $[7, 8]$.
3. Second step: $m = \frac{7 + 8}{2} = 7.5$, $f(7.5) \approx -0.236$. Now it is negative like $f(8)$, so the left half remains: $[7,\ 7.5]$.
4. Answer: the concentration falls below $2\,\mathrm{mg/L}$ between $7$ and $7.5$ hours after the tablet is taken.

### Example 2: three Newton steps

For the same medicine, use Newton's method to find the moment when the concentration falls below $2\,\mathrm{mg/L}$. Start at $t_0 = 8\,\mathrm{h}$ and do three steps.

**Podatki:** $f(t) = 10\,t\,e^{-t/2} - 2$, $f'(t) = 10\,e^{-t/2}\left(1 - \frac{t}{2}\right)$, $t_0 = 8\,\mathrm{h}$, $3$ steps
**Iščemo:** the approximation $t_3$ and the time in hours and minutes

:::formula
$t_{n+1} = t_n - \dfrac{f(t_n)}{f'(t_n)}$
:::

**Rešitev:**

1. $f(8) \approx -0.53475$, $f'(8) \approx -0.54947$, quotient $\approx 0.97321$, so $t_1 \approx 8 - 0.97321 = 7.02679 \approx 7.0268$. The first jump is large because we are far from the zero.
2. $f(7.0268) \approx 0.09367$, $f'(7.0268) \approx -0.74888$, quotient $\approx -0.12507$, so $t_2 \approx 7.0268 + 0.12507 \approx 7.1519$. The sign of $f$ has reversed: the tangent threw us slightly past the zero and now we are coming back.
3. $f(7.1519) \approx 0.00173$, $f'(7.1519) \approx -0.72098$, quotient $\approx -0.00240$, so $t_3 \approx 7.1519 + 0.00240 \approx 7.1543$. The correction is already so small that the fourth decimal place will not change any more.
4. Conversion: $0.1543 \cdot 60 \approx 9.3$ minutes.
5. Answer: the concentration falls below the limit approximately $7.154\,\mathrm{h}$, that is $7$ hours and $9$ minutes, after the tablet is taken. Bisection would need more than ten steps for the same accuracy.

### Example 3: how many steps of the loop?

We call the function `bisection` from the explanation on the interval $[6, 8]$. A clinical pharmacist wants the time to the nearest minute, and a researcher in the laboratory to the nearest second. How many halvings does each of them need? The loop stops when the width of the interval is less than or equal to the tolerance.

**Podatki:** initial width $b - a = 2\,\mathrm{h}$, tolerance $\varepsilon_1 = 1\,\mathrm{min} = \frac{1}{60}\,\mathrm{h}$, $\varepsilon_2 = 1\,\mathrm{s} = \frac{1}{3600}\,\mathrm{h}$
**Iščemo:** the smallest number of steps $n_1$ and $n_2$

:::formula
After $n$ steps the width is $\dfrac{b-a}{2^n}$; we require $\dfrac{b-a}{2^n} \le \varepsilon$, so $2^n \ge \dfrac{b-a}{\varepsilon}$.
:::

**Rešitev:**

1. To the minute: $2^n \ge \dfrac{2}{1/60} = 120$. Since $2^6 = 64$ is too little and $2^7 = 128$ is enough, $n_1 = 7$.
2. Check: $\dfrac{2\,\mathrm{h}}{128} \approx 0.0156\,\mathrm{h} \approx 0.94\,\mathrm{min}$, which is under one minute.
3. To the second: $2^n \ge \dfrac{2}{1/3600} = 7200$. Since $2^{12} = 4096$ is too little and $2^{13} = 8192$ is enough, $n_2 = 13$.
4. Answer: the pharmacist needs $7$ steps, the researcher $13$. Sixty times greater accuracy costs only $6$ more steps, because $2^6 = 64 \approx 60$.

### Example 4: your turn – when the medicine starts working

The same patient, the same medicine. Find the first zero, when the concentration exceeds $2\,\mathrm{mg/L}$ soon after the tablet is taken. Start at $t_0 = 0$ and do two Newton steps.

**Podatki:** $f(t) = 10\,t\,e^{-t/2} - 2$, $f'(t) = 10\,e^{-t/2}\left(1 - \frac{t}{2}\right)$, $t_0 = 0\,\mathrm{h}$, $2$ steps
**Iščemo:** $t_2$ in hours and in minutes

:::formula
$t_{n+1} = t_n - \dfrac{f(t_n)}{f'(t_n)}$
:::

**Rešitev:**

1. $f(0) = -2$, $f'(0) = 10$, so $t_1 = 0 - \frac{-2}{10} = 0.2$.
2. At $t_1 = 0.2$ we have $f(0.2) \approx -0.19033$ and $f'(0.2) \approx 8.14354$.
3. Calculate $t_2$ and convert it to minutes, then check:

:::premisli
What is $t_2$, and how many minutes is that?
---
$t_2 = 0.2 - \dfrac{-0.19033}{8.14354} \approx 0.2 + 0.02337 \approx 0.2234\,\mathrm{h}$, which is $0.2234 \cdot 60 \approx 13.4$ minutes. The medicine starts working approximately $13$ minutes after the tablet is taken. The next step would give $0.22367$; the correction is now only $0.0003\,\mathrm{h}$, approximately one second.
:::

## Pogoste napake

- **“The sign is the same at both endpoints, so there is no zero.”** On $[0, 12]$ both values are negative, but there are two zeros. Different signs guarantee at least one zero; equal signs tell you nothing. Before bisection, tabulate the function or plot it in a spreadsheet.
- **“Newton always finds the zero nearest to the start.”** From $t_0 = 12$ the tangent, which is almost horizontal, sends the approximation to $t_1 \approx -1.74$, that is before the tablet was taken. The method then converges to the zero $0.22\,\mathrm{h}$, not to the nearby $7.15\,\mathrm{h}$. Start close to the zero you are looking for, for example with an interval from bisection.
- **A reversed sign or an inverted fraction.** $x_{n+1} = x_n + \frac{f}{f'}$ or $x_n - \frac{f'}{f}$ carries the approximations away from the zero. The tangent crosses the axis at $x_n - \frac{f(x_n)}{f'(x_n)}$; check this on $x^2 - 2$ with $x_0 = 1$, where you must get $1.5$.
- **“Ten steps of bisection are ten decimal places.”** One step only halves the error; for one decimal place you need about $3.3$ of them. Ten steps give approximately three decimal places, because $2^{10} = 1024$.
- **“The method converged, so the result is exact.”** The result is accurate only to within the tolerance. And a loop without an upper limit on the number of steps can run for ever when the method does not converge.

## Povzetek

- We write nonlinear equations as $f(x) = 0$ and look for a zero numerically when there is no formula.
- Bisection: start with $[a, b]$, where $f(a)$ and $f(b)$ do not have the same sign; keep halving and keep the half with the change of sign. After $n$ steps the width is $\frac{b-a}{2^n}$. Reliable, linear convergence.
- Newton's method: $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$. It needs the derivative and a good initial approximation; near a zero with $f'(r) \neq 0$ the convergence is quadratic (the decimal places double). It fails when $f'(x_n) \approx 0$, or it may jump to another zero.
- Stopping criterion: the correction or the width of the interval below the tolerance, and a maximum number of steps.
- Example: a medicine with $c(t) = 10\,t\,e^{-t/2}$ works from approximately $0.22\,\mathrm{h}$ to $7.15\,\mathrm{h}$ after it is taken.

## Za izpit

You must be able to state:
- what a nonlinear equation is and why we convert it into finding a zero $f(x) = 0$;
- Bolzano's theorem (the intermediate value theorem) with its conditions: $f$ continuous on $[a, b]$ and $f(a)\,f(b) < 0$; why the converse is not true;
- the bisection procedure, the width of the interval $\frac{b-a}{2^n}$ after $n$ steps, and how to calculate the number of steps needed for a given tolerance;
- the derivation of Newton's formula $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$ from the equation of the tangent, and the cases when the method fails ($f'(x_n) \approx 0$, a poor initial approximation);
- the meaning of linear and quadratic convergence ($e_{n+1} \approx C\,e_n^2$), and why Newton's method is only linear at a multiple zero;
- the stopping criterion: the tolerance $\varepsilon$ and the maximum number of steps.

### Task 1

Carbon dioxide is at $T = 350\,\mathrm{K}$ and $p = 50\,\mathrm{bar}$. Its molar volume $V$ (in $\mathrm{L/mol}$) is determined by the van der Waals equation

$$\left(p + \frac{a_{\mathrm{w}}}{V^2}\right)(V - b_{\mathrm{w}}) = RT,$$

where $a_{\mathrm{w}} = 3.640\,\mathrm{L^2\,bar/mol^2}$, $b_{\mathrm{w}} = 0.04267\,\mathrm{L/mol}$ and $R = 0.083145\,\mathrm{L\,bar/(mol\,K)}$. (a) Write the equation as $f(V) = 0$ and calculate $f'(V)$. (b) As the initial approximation take the molar volume of the ideal gas and do two Newton steps; round the result to four decimal places. (c) Calculate the compressibility factor $Z = \frac{pV}{RT}$ and say what it means. (d) How many steps of bisection on the interval $[0.4,\ 0.6]$ would you need for the width of the interval to be at most $10^{-4}\,\mathrm{L/mol}$?

**Rešitev:**

1. Function: $f(V) = \left(p + \frac{a_{\mathrm{w}}}{V^2}\right)(V - b_{\mathrm{w}}) - RT$. Multiply out: $f(V) = pV - pb_{\mathrm{w}} + \frac{a_{\mathrm{w}}}{V} - \frac{a_{\mathrm{w}}b_{\mathrm{w}}}{V^2} - RT$.
2. Derivative: $f'(V) = p - \frac{a_{\mathrm{w}}}{V^2} + \frac{2a_{\mathrm{w}}b_{\mathrm{w}}}{V^3}$, where $2a_{\mathrm{w}}b_{\mathrm{w}} = 2 \cdot 3.640 \cdot 0.04267 \approx 0.31064$.
3. Right-hand side: $RT = 0.083145 \cdot 350 \approx 29.1008\,\mathrm{L\,bar/mol}$.
4. Initial approximation (ideal gas): $V_0 = \frac{RT}{p} = \frac{29.1008}{50} \approx 0.5820\,\mathrm{L/mol}$.
5. First step: $f(0.5820) \approx 3.6615$, $f'(0.5820) \approx 40.830$, quotient $\approx 0.08968$, so $V_1 \approx 0.5820 - 0.08968 = 0.49232 \approx 0.4923$.
6. Second step: $f(0.4923) \approx 0.13375$, $f'(0.4923) \approx 37.585$, quotient $\approx 0.00356$, so $V_2 \approx 0.4923 - 0.00356 = 0.48874 \approx 0.4887$.
7. Check: $f(0.4887) \approx -0.0013$; the next correction would be only about $3 \cdot 10^{-5}$, so the fourth decimal place does not change. The corrections decrease as $0.09$; $0.004$; $0.00003$: quadratic convergence.
8. Compressibility factor: $Z = \frac{50 \cdot 0.4887}{29.1008} \approx 0.840$. Since $Z < 1$, the volume of the real gas is approximately $16\,\%$ smaller than the ideal one: under these conditions the attractive forces between the molecules dominate (the term $\frac{a_{\mathrm{w}}}{V^2}$).
9. Bisection: $f(0.4) \approx -3.105$ and $f(0.6) \approx +4.401$, so the signs are different. We require $\frac{0.2}{2^n} \le 10^{-4}$, so $2^n \ge 2000$. Since $2^{10} = 1024$ is too little and $2^{11} = 2048$ is enough, $n = 11$.
10. Answer: $V \approx 0.4887\,\mathrm{L/mol}$, $Z \approx 0.84$; Newton needs $2$ steps, bisection $11$ for the same accuracy.

### Task 2

Derive Newton's iteration formula from the equation of the tangent. Then state precisely the conditions under which bisection is certain to converge, and the error estimate after $n$ steps, and justify why Newton's method has no such guarantee.

**Rešitev:**

1. The tangent to the graph of $f$ at the point $(x_n, f(x_n))$ has the equation $y = f(x_n) + f'(x_n)\,(x - x_n)$.
2. The new approximation $x_{n+1}$ is the intersection of the tangent with the $x$ axis, so $y = 0$: $0 = f(x_n) + f'(x_n)\,(x_{n+1} - x_n)$.
3. If $f'(x_n) \ne 0$, we divide: $x_{n+1} - x_n = -\frac{f(x_n)}{f'(x_n)}$, so $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$.
4. Bisection: if $f$ is continuous on $[a, b]$ and $f(a)\,f(b) < 0$, then by Bolzano's theorem there is a zero $r \in (a, b)$. In every step we keep the half on which the sign still changes, so the conditions also hold on the new interval and the zero stays trapped.
5. Error estimate: after $n$ steps the width of the interval is $\frac{b-a}{2^n}$, and its midpoint is at most $\frac{b-a}{2^{n+1}}$ away from the zero. This bound tends to $0$, so bisection converges for every such function, and it does so linearly.
6. Newton has no bracketing interval: the approximation depends only on the tangent at one point. If $f'(x_n) = 0$ and $f(x_n) \neq 0$, the tangent does not cross the axis and the formula divides by zero; if $f'(x_n)$ is small, the approximation flies far away and may converge to another zero or not at all.
7. Conclusion: the quadratic convergence of Newton's method is guaranteed only in a sufficiently small neighbourhood of a simple zero ($f'(r) \ne 0$, $f$ twice continuously differentiable). That is why a program needs a maximum number of steps, and the initial approximation is often found by bisection.

### Task 3

(a) For $f(x) = x^2 - 2$ show that the Newton approximations satisfy $x_{n+1} - \sqrt{2} = \frac{(x_n - \sqrt{2})^2}{2x_n}$. With $x_0 = 1.5$ calculate $x_1$ and $x_2$ and their errors. (b) For $g(x) = x^2$ show that the convergence is only linear, and calculate how many steps from $x_0 = 1$ you need for an error of at most $10^{-6}$. Justify the difference.

**Rešitev:**

1. For $f(x) = x^2 - 2$ we have $f'(x) = 2x$, so $x_{n+1} = x_n - \frac{x_n^2 - 2}{2x_n} = \frac{x_n^2 + 2}{2x_n}$.
2. Subtract $\sqrt{2}$: $x_{n+1} - \sqrt{2} = \frac{x_n^2 - 2\sqrt{2}\,x_n + 2}{2x_n} = \frac{(x_n - \sqrt{2})^2}{2x_n}$. The new error is proportional to the square of the old one, which is quadratic convergence with $C \approx \frac{1}{2\sqrt{2}} \approx 0.354$.
3. Initial error: $e_0 = 1.5 - \sqrt{2} \approx 0.0858$.
4. First step: $x_1 = \frac{1.5^2 + 2}{2 \cdot 1.5} = \frac{4.25}{3} \approx 1.416667$, error $e_1 \approx 0.00245$. Check: $\frac{0.0858^2}{3} \approx 0.00245$.
5. Second step: $x_2 = \frac{577}{408} \approx 1.4142157$, error $e_2 \approx 2.1 \cdot 10^{-6}$. The next one would already be $1.6 \cdot 10^{-12}$: the exponent approximately doubles each time.
6. For $g(x) = x^2$ we have $g'(x) = 2x$, so $x_{n+1} = x_n - \frac{x_n^2}{2x_n} = \frac{x_n}{2}$. The zero is $r = 0$, so $e_{n+1} = \frac{1}{2}\,e_n$: the error is only halved, and the convergence is linear, just as slow as in bisection.
7. Number of steps: $e_n = \frac{1}{2^n} \le 10^{-6}$, so $2^n \ge 10^6$. Since $2^{19} = 524\,288$ is too little and $2^{20} = 1\,048\,576$ is enough, $n = 20$.
8. Justification: $\sqrt{2}$ is a simple zero, $f'(\sqrt{2}) = 2\sqrt{2} \ne 0$. For $g$, $r = 0$ is a double zero and $g'(0) = 0$; near the zero the fraction $\frac{g(x_n)}{g'(x_n)}$ has a small numerator and a small denominator, so the quadratic convergence is lost.
9. Answer: for $x^2 - 2$ the errors are $0.00245$ and $2.1 \cdot 10^{-6}$ (two steps), while for $x^2$ you need $20$ steps for an error of $10^{-6}$.

## Drugače: Kot zgodba

Two junior doctors, Maja and Nina, are on duty in the emergency department. The head physician tells them to find out when the medicine will stop working.

Maja is cautious. She knows that at six hours the medicine is still working and at eight it is not. She asks the laboratory: “What about at seven?” Still working. “At seven and a half?” Not any more. Every answer halves her uncertainty, as in the game “guess a number between 1 and 1000”, which she always wins with ten questions. She is never wrong, but for accuracy to the minute she needs seven questions.

Nina is bolder. She looks at how fast the concentration is falling at eight hours and says: “If it fell at this rate, it would have been at the limit one hour earlier.” She checks, corrects, and after three corrections she has the time to the nearest second. The next day, however, she starts the same estimate at twelve hours. Because the curve is almost flat there, her estimate “calculates” that the limit was passed even before the tablet was taken. Only after a few steps does she land, but at the wrong answer: when the medicine *started* working.

Maja is bisection, Nina is Newton's method. The best is the team: Maja for a rough estimate, Nina for accuracy.

## Drugače: Korak za korakom s številkami

A table of errors for the zero $r \approx 7.154304$ (we start Newton's method at $8$ and bisection on $[6, 8]$):

| $n$ | width in bisection | Newton $t_n$ | Newton's error |
|---|---|---|---|
| 0 | $2$ | $8$ | $0.85$ |
| 1 | $1$ | $7.0268$ | $0.13$ |
| 2 | $0.5$ | $7.1519$ | $0.0024$ |
| 3 | $0.25$ | $7.1543$ | $9 \cdot 10^{-7}$ |
| 4 | $0.125$ | $7.154304$ | $1 \cdot 10^{-13}$ |

What you notice:

1. The bisection column is halved each time, steadily and predictably.
2. In Newton's method the exponent of the error approximately doubles: $10^{-3}$, then $10^{-7}$, then $10^{-13}$.
3. After four steps Newton has an error of $10^{-13}$, close to the precision of the computer, while bisection is only at a width of $0.125\,\mathrm{h}$.

In a spreadsheet: column A $t_n$, B $f(t_n)$, C $f'(t_n)$, and the next cell in A is $t_n - f(t_n)/f'(t_n)$. Drag the formula down and watch when the digits settle.

## Drugače: Bolj natančno

*Bisection.* If $f$ is continuous on $[a, b]$ and $f(a)\,f(b) < 0$, then by Bolzano's theorem there is an $r \in (a, b)$ with $f(r) = 0$. The midpoints $m_n$ satisfy $|m_n - r| \le \frac{b-a}{2^{n+1}}$, so $m_n \to r$.

*Newton.* Let $f$ be twice continuously differentiable, $f(r) = 0$ and $f'(r) \ne 0$. The Taylor expansion about $x_n$ gives

$$x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}\,(x_n - r)^2$$

for some $\xi_n$ between $x_n$ and $r$. So there is a neighbourhood of the zero in which the method converges, and it does so quadratically: $e_{n+1} \approx \left|\frac{f''(r)}{2f'(r)}\right| e_n^2$. For our example $\left|\frac{f''(r)}{2f'(r)}\right| \approx 0.153$ and $0.153 \cdot 0.0024^2 \approx 9 \cdot 10^{-7}$, which agrees with the table. At a multiple zero ($f'(r) = 0$) the convergence is only linear.

## Preveri se

? A program for calculating how long a medicine works prints “Newton's method has converged”. What does this mean?
- We have obtained the exact value of the zero, without any error.
~ A numerical method almost never hits the zero exactly; it stops when the correction is smaller than the tolerance.
+ The approximations have settled: the last correction was smaller than the chosen tolerance.
- The function has different signs at the endpoints of the interval.
~ This is the initial condition for bisection, not the meaning of convergence. Newton does not work with an interval at all.
- The loop has carried out all the permitted steps.
~ Quite the opposite: if the steps run out, the method has not converged and the program reports an error.
> Convergence means that the sequence of approximations approaches the zero; in a program we recognise this by the correction $|x_{n+1} - x_n|$ falling below the tolerance.

? We are looking for the zero on $[6, 8]$ to an accuracy of $10^{-6}\,\mathrm{h}$. Newton starts at $t_0 = 8$. Arrange the procedures from the fewest to the most calculated steps.
- Bisection, Newton, tabulation with step $10^{-6}$
~ Bisection is reliable but linear: it needs $21$ steps, while Newton needs only about $4$.
+ Newton, bisection, tabulation with step $10^{-6}$
- Newton, tabulation with step $10^{-6}$, bisection
~ Tabulation with step $10^{-6}$ on an interval of length $2$ means two million values; this is by far the most.
> Newton needs about $4$ steps (the decimal places double), bisection $21$ (because $2^{21} \ge 2 \cdot 10^6$), and tabulation $2 \cdot 10^6$ calculations.

? What happens if we start Newton's method for $f(t) = 10\,t\,e^{-t/2} - 2$ at $t_0 = 12$, where the curve is almost flat?
- It converges quickly to the nearest zero $t \approx 7.15$.
~ Newton does not look for the nearest zero; the almost horizontal tangent throws it far away.
+ The first step jumps to $t_1 \approx -1.74$, and then the method converges to the other zero $t \approx 0.22$.
- The method stops at once, because $f'(12) = 0$.
~ The derivative is zero only at the peak, $t = 2$. At $t = 12$ it is small, $f'(12) \approx -0.124$, so the jump is enormous, but there is no division by zero.
> $t_1 = 12 - \frac{-1.7025}{-0.1239} \approx -1.74$. From there the method converges, but to the zero $0.22\,\mathrm{h}$. Convergence to the zero we want is not guaranteed.

? We solve $x^2 - 2 = 0$ by Newton's method and start at $x_0 = 1$. What is $x_1$?
- $0.5$
~ You get this with a reversed sign, $x_0 + \frac{f}{f'}$. The correct way is to subtract the correction.
- $3$
~ You get this with an inverted fraction, $x_0 - \frac{f'}{f} = 1 - \frac{2}{-1}$.
+ $1.5$
> $f(1) = -1$, $f'(1) = 2$, so $x_1 = 1 - \frac{-1}{2} = 1.5$. The next steps give $1.41667$ and $1.414216$, which is already almost $\sqrt{2}$.

? We start bisection on $[0, 1]$. How many steps do we need for the width of the interval to be at most $0.001$?
- $3$
~ One step does not bring a whole decimal place; it only halves the interval. For one decimal place about $3.3$ steps are needed.
- $1000$
~ This would be tabulation with step $0.001$. Bisection halves the interval each time, so the accuracy grows exponentially, as $2^n$.
+ $10$
> $2^n \ge \frac{1}{0.001} = 1000$. Since $2^9 = 512$ is too little and $2^{10} = 1024$ is enough, $n = 10$.

:::simboli
c | concentration of the medicine in the blood | | mg/L | in the example $c(t) = 10\,t\,e^{-t/2}$; it works when $c \ge 2\,\mathrm{mg/L}$
t | time since the tablet was taken | | h
e | Euler's number | | | e ≈ 2{,}718
e_n, e_{n+1}, e_0, e_1, e_2 | error of the approximation | e_n = \lvert x_n - r \rvert
f | the function whose zero we are looking for | | | in the example f(t) = c(t) − 2
f' | derivative of the function f
f'' | second derivative of the function f
x_n | the nth approximation of the zero
x_{n+1} | the next approximation (Newton's method) | x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}
t_n | the nth approximation of the time | | h
t_{n+1} | the next approximation of the time | t_{n+1} = t_n - \frac{f(t_n)}{f'(t_n)} | h
r | zero (exact solution of the equation) | | | the error of an approximation is the distance between xₙ and r
\xi_n | an intermediate point between xₙ and r
a, b | endpoints of the interval containing the zero | | | f(a) and f(b) have different signs
m | midpoint of the interval (bisection) | m = \frac{a+b}{2}
n | number of steps (index of the approximation)
\varepsilon | tolerance (permitted error) | | | stopping criterion
V | molar volume of the gas (For the exam) | | L/mol
p | pressure of the gas | | bar
T | temperature of the gas | | K
R | universal gas constant | | L bar/(mol K) | R = 0.083145 L bar/(mol K)
Z | compressibility factor | Z = \frac{pV}{RT} | | Z = 1 for an ideal gas
a_{\mathrm{w}}, b_{\mathrm{w}} | van der Waals constants of the gas (For the exam) | | | for CO₂: 3.640 L² bar/mol² and 0.04267 L/mol
:::
