---
izvirnik: 85a73913e71d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two scenes from the same concert.

At the start of a song the sound engineer does a “fade-in”: he raises the volume steadily, by $8\,\mathrm{dB}$ per second. What is the volume after $5$ seconds? He knows how fast it changes, but not how much it is. If he started at $-40\,\mathrm{dB}$, after $5$ seconds it is at $0\,\mathrm{dB}$. If he started somewhere else, the result is different.

In another song the drummer speeds up. His tempo is $60 + 12t$ beats per minute, where $t$ is the time in minutes. How many beats does he play in the first two minutes? The tempo is not constant, so simple multiplication does not help.

The two scenes seem to have nothing in common: one is about volume, the other about beats. But they hide the same question. We know the **rate of change** of some quantity and are looking for the **quantity itself**. This is differentiation in the opposite direction, which we call integration. With it we get distance from velocity, the supply from consumption, and the number of beats from the tempo.

## Razlaga

**Back from the derivative.** In each row below the derivative $f(x)$ is known, and we are looking for a function $F(x)$ that has this derivative. We guess, then check by differentiating ($F'(x)$):

| $f(x)$ | $F(x)$ | $F'(x)$ |
|---|---|---|
| $8$ | $8x$ | $8$ ✓ |
| $2x$ | $x^2$ | $2x$ ✓ |
| $3x^2$ | $x^3$ | $3x^2$ ✓ |
| $\cos x$ | $\sin x$ | $\cos x$ ✓ |

But $x^2 + 5$ and $x^2 - 3$ also have the derivative $2x$, since a constant disappears when we differentiate. So the answer is not one function but a whole **family**.

**Shifted parabolas.** Draw the parabolas $y = x^2$, $y = x^2 + 1$, $y = x^2 + 2$ and $y = x^2 - 1$. They all have the same shape, only shifted up or down. At $x = 1$ draw the tangent to each of them: they are all parallel, they all have the gradient $2$. The graph shifts, the gradient stays.

You can shift the family yourself: the simulation “Indefinite integral: a family of functions” below has a slider for the constant $C$ (from $-3$ to $3$). The graph of $F(x) + C$ shifts up or down, but the short dashes that show the gradient stay the same.

:::premisli
You increase the constant $C$ from $0$ to $3$. By how much does the tangent at $x = 1$ shift, and does it tilt at all? Predict, then check the shift of the graph and the gradient of the dashes in the simulation.
---
It shifts up by $3$ but stays parallel to the previous one. The derivative of a constant is $0$, so $C$ does not affect the gradient, only the height of the graph.
:::

**Symbols.** The function $F$ is an **antiderivative** of the function $f$ if $F'(x) = f(x)$. The family of all antiderivatives is called the **indefinite integral** and we write

$$\int f(x)\,dx = F(x) + C$$

The function $f$ under the sign $\int$ is the **integrand**, $dx$ tells us with respect to which variable we integrate, and $C$ is any real number, the **constant of integration**. You can always check the result by differentiating it.

The drummer from the introduction: the number of beats $N(t)$ has the derivative $60 + 12t$, so $N(t) = 60t + 6t^2 + C$ (check: the derivative of $6t^2$ is $12t$). At the start he has not played anything yet, $N(0) = 0$, so $C = 0$. After two minutes: $N(2) = 120 + 24 = 144$ beats.

**Basic integrals.** Every rule for a derivative, read backwards, gives a rule for an integral:

| $f(x)$ | $\int f(x)\,dx$ | note |
|---|---|---|
| $x^n$ | $\dfrac{x^{n+1}}{n+1} + C$ | $n \ne -1$ |
| $\dfrac{1}{x}$ | $\ln\lvert x\rvert + C$ | on an interval without $0$ |
| $e^x$ | $e^x + C$ | |
| $\cos x$ | $\sin x + C$ | |
| $\sin x$ | $-\cos x + C$ | |

Watch out for the minus with $\sin x$. For powers with $n \ne -1$ we can also write the formula:

$$\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$$

For $x > 0$ we have $\ln\lvert x\rvert = \ln x$. The absolute value also takes care of $x < 0$: there, by the chain rule, $\bigl(\ln(-x)\bigr)' = \frac{1}{-x} \cdot (-1) = \frac{1}{x}$.

We move a constant factor in front of the integral, and integrate a sum term by term:

$$\int \bigl(a f(x) + b g(x)\bigr)\,dx = a \int f(x)\,dx + b \int g(x)\,dx$$

:::premisli
Why does the rule for powers not hold for $n = -1$?
---
Because we would get $n + 1 = 0$ in the denominator. That is why the function $x^{-1} = \frac{1}{x}$ has its own rule: the integral is $\ln\lvert x\rvert + C$.
:::

**Introducing a new variable (Higher Level).** Differentiate $(x^2 + 1)^4$ using the chain rule: you get $4(x^2 + 1)^3 \cdot 2x$. The derivative of the inner function, $2x$, “dropped out” as a factor. When you see an inner function in the integrand and its derivative next to it, that is a trace of the chain rule. The procedure:

1. Name the inner function with a new variable: $u = g(x)$.
2. Differentiate: $du = g'(x)\,dx$, and in the integral replace every $x$ and $dx$.
3. Integrate with respect to $u$.
4. Return to $x$: in place of $u$ substitute $g(x)$.

$$\int f\bigl(g(x)\bigr)\,g'(x)\,dx = \int f(u)\,du$$

The most common case is a linear inner function. For $u = kx$ we have $du = k\,dx$, so for example $\int \cos(kx)\,dx = \dfrac{\sin(kx)}{k} + C$. Check: the derivative of $\sin(kx)$ is $k\cos(kx)$, and dividing by $k$ removes this factor.

## Rešeni primeri

### Example 1 (easier): a polynomial

Calculate $\int (6x^2 - 4x + 5)\,dx$.

**Podatki:** the integrand $f(x) = 6x^2 - 4x + 5$
**Iščemo:** $\int f(x)\,dx$

:::formula
$\int x^n\,dx = \dfrac{x^{n+1}}{n+1} + C$, we integrate a sum term by term
:::

**Rešitev:**

1. The first term: $6 \cdot \dfrac{x^3}{3} = 2x^3$, because the exponent increases by $1$ and we divide by the new exponent.
2. The second term: $-4 \cdot \dfrac{x^2}{2} = -2x^2$.
3. The third term: $5 = 5x^0$, the integral is $5x$.
4. We write the constant $C$ once, for all the terms together.
5. Check: $(2x^3 - 2x^2 + 5x)' = 6x^2 - 4x + 5$ ✓.
6. Answer: $\int (6x^2 - 4x + 5)\,dx = 2x^3 - 2x^2 + 5x + C$.

### Example 2: a root, a sine and an exponential function

Calculate $\int \bigl(4\sqrt{x} - 3\sin x + 2e^x\bigr)\,dx$ for $x > 0$.

**Podatki:** the integrand $4\sqrt{x} - 3\sin x + 2e^x$, $x > 0$
**Iščemo:** the indefinite integral

:::formula
$\int x^n\,dx = \dfrac{x^{n+1}}{n+1} + C$, $\int \sin x\,dx = -\cos x + C$, $\int e^x\,dx = e^x + C$
:::

**Rešitev:**

1. Write the root as a power: $\sqrt{x} = x^{1/2}$, so that we can use the rule for powers.
2. $4 \int x^{1/2}\,dx = 4 \cdot \dfrac{x^{3/2}}{3/2} = \dfrac{8}{3}\,x^{3/2} = \dfrac{8}{3}\,x\sqrt{x}$.
3. $-3 \int \sin x\,dx = -3 \cdot (-\cos x) = 3\cos x$; the two minuses cancel.
4. $2 \int e^x\,dx = 2e^x$.
5. Check: $\left(\dfrac{8}{3}x^{3/2}\right)' = \dfrac{8}{3} \cdot \dfrac{3}{2}\,x^{1/2} = 4\sqrt{x}$ ✓, $(3\cos x)' = -3\sin x$ ✓.
6. Answer: the integral is $\dfrac{8}{3}\,x\sqrt{x} + 3\cos x + 2e^x + C$.

### Example 3 (harder, Higher Level): the oscillation of a guitar string

In a slow-motion recording the middle of a guitar string moves with the velocity $v(t) = 6\cos(3t)$, where $v$ is in $\mathrm{mm/s}$ and $t$ in seconds. At $t = 0$ the string is in its equilibrium position, the displacement is $y(0) = 0$. Write down the displacement $y(t)$ and calculate the displacement at $t = \dfrac{\pi}{6}\,\mathrm{s}$.

**Podatki:** $v(t) = 6\cos(3t)\,\mathrm{mm/s}$, $y(0) = 0\,\mathrm{mm}$, $t_1 = \dfrac{\pi}{6}\,\mathrm{s}$
**Iščemo:** the displacement $y(t)$ and $y(t_1)$

:::formula
$y(t) = \int v(t)\,dt$, with the new variable $u = 3t$, $du = 3\,dt$
:::

**Rešitev:**

1. Velocity is the derivative of displacement, so displacement is the integral of velocity: $y(t) = \int 6\cos(3t)\,dt$.
2. The inner function is $3t$: we introduce $u = 3t$, $du = 3\,dt$, so $dt = \dfrac{du}{3}$.
3. $\int 6\cos u \cdot \dfrac{du}{3} = 2\int \cos u\,du = 2\sin u + C$.
4. We return to $t$: $y(t) = 2\sin(3t) + C$.
5. The initial condition determines $C$: $y(0) = 2\sin 0 + C = C = 0$.
6. At $t_1$: $y\!\left(\dfrac{\pi}{6}\right) = 2\sin\dfrac{\pi}{2} = 2$.
7. Answer: the displacement is $y(t) = 2\sin(3t)\,\mathrm{mm}$; at $t = \dfrac{\pi}{6}\,\mathrm{s}$ the string is $2\,\mathrm{mm}$ from its equilibrium position, which is its greatest displacement.

### Example 4 (Higher Level): your turn

Calculate $\int 3x^2\,(x^3 - 2)^4\,dx$.

**Podatki:** the integrand $3x^2\,(x^3 - 2)^4$
**Iščemo:** the indefinite integral

:::formula
$u = x^3 - 2$, $du = 3x^2\,dx$
:::

**Rešitev:**

1. The inner function is $x^3 - 2$; its derivative $3x^2$ is already there as a factor.
2. We introduce $u = x^3 - 2$, $du = 3x^2\,dx$; the integral becomes $\int u^4\,du$.
3. Integrate with respect to $u$ and return to $x$:

:::premisli
What do you get? Check by differentiating.
---
$\int u^4\,du = \dfrac{u^5}{5} + C$, so $\dfrac{(x^3 - 2)^5}{5} + C$. Check: the derivative is $\dfrac{5(x^3 - 2)^4 \cdot 3x^2}{5} = 3x^2(x^3 - 2)^4$ ✓.
:::

## Pogoste napake

- **The forgotten $C$.** Writing $\int 2x\,dx = x^2$ leaves out all the shifted parabolas. The indefinite integral is a family, so always add $+ C$. A specific value of $C$ is determined only by an additional piece of information, such as $y(0) = 0$.
- **Differentiating instead of integrating.** If you write $3x^2$ for $\int x^3\,dx$, you have decreased the exponent. When integrating, the exponent *increases* by $1$, and then you divide by the new exponent: $\dfrac{x^4}{4}$.
- **The minus with the sine.** $\int \sin x\,dx = \cos x$ is wrong, because $(\cos x)' = -\sin x$. Correct: $-\cos x + C$. Checking by differentiating catches this mistake straight away.
- **The forgotten factor with an inner function (Higher Level).** $\int \cos(3x)\,dx = \sin(3x) + C$ is not true: the derivative of the right-hand side is $3\cos(3x)$. Since $dx = \dfrac{du}{3}$, the correct answer is $\dfrac{\sin(3x)}{3} + C$.
- **Integrating a product factor by factor (Higher Level).** $\int 2x\,(x^2 + 1)^3\,dx$ is not $x^2 \cdot \dfrac{(x^2 + 1)^4}{4}$. There is no rule for a product that says “integrate each factor separately”; here the new variable $u = x^2 + 1$ helps, and the result is $\dfrac{(x^2 + 1)^4}{4} + C$.

## Povzetek

**Indefinite integral:**

$$\int f(x)\,dx = F(x) + C$$

- This means $F'(x) = f(x)$: integration is differentiation in the opposite direction.
- The result is a **family of functions** that differ by a constant $C$.
- The graphs are shifted vertically; the gradients at the same x-coordinate are equal.

| $f(x)$ | $\int f(x)\,dx$ |
|:-:|:-:|
| $x^n$, $n \ne -1$ | $\frac{x^{n+1}}{n+1} + C$ |
| $\frac{1}{x}$ (on an interval without $0$) | $\ln\lvert x\rvert + C$ |
| $e^x$ | $e^x + C$ |
| $\cos x$ | $\sin x + C$ |
| $\sin x$ | $-\cos x + C$ |

- We move a **constant** in front of the integral and integrate a **sum** term by term.
- There is no such rule for a **product**.
- **New variable** (Higher Level): $u = g(x)$, $du = g'(x)\,dx$; integrate with respect to $u$, return to $x$.
- (Higher Level) For $u = kx$ you divide by $k$.
- Always check by differentiating.

## Ponovitev

**Formule**
- $\int f(x)\,dx = F(x) + C$, where $F'(x) = f(x)$ (learn by heart)
- $\int x^n\,dx = \frac{x^{n+1}}{n+1} + C$, $n \ne -1$ (learn by heart)
- $\int \frac{1}{x}\,dx = \ln\lvert x\rvert + C$ on an interval that does not contain $0$ (learn by heart)
- $\int e^x\,dx = e^x + C$ (learn by heart)
- $\int \sin x\,dx = -\cos x + C$, $\int \cos x\,dx = \sin x + C$ (learn by heart)
- (Higher Level) new variable: $u = g(x)$, $du = g'(x)\,dx$ (learn by heart)

**Postopek**
1. Integrate a sum term by term and put the constant in front of the integral.
2. Integrate each term using the basic integrals.
3. Add $+ C$.
4. If a piece of information is given, e.g. $y(0) = 0$, use it to calculate $C$.
5. Check the result by differentiating.

**Pazi na**
- Always add $+ C$: the result is a family of functions.
- Increase the exponent by $1$ and divide by the new one: $\int x^3\,dx = \frac{x^4}{4} + C$.
- $\int \sin x\,dx = -\cos x + C$, not $\cos x$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Calculate $\int \left(\dfrac{3}{x^2} - \dfrac{2}{x} + 4\cos x\right) dx$ for $x \ne 0$.

**Rešitev:**

1. Write the first term as a power, $\dfrac{3}{x^2} = 3x^{-2}$, so $\int 3x^{-2}\,dx = 3 \cdot \dfrac{x^{-1}}{-1} = -\dfrac{3}{x}$.
2. The second term: $\int \dfrac{2}{x}\,dx = 2\ln\lvert x\rvert$; the third term: $\int 4\cos x\,dx = 4\sin x$.
3. Check: $\left(-\dfrac{3}{x} - 2\ln\lvert x\rvert + 4\sin x\right)' = \dfrac{3}{x^2} - \dfrac{2}{x} + 4\cos x$.
4. Answer: $\int \left(\dfrac{3}{x^2} - \dfrac{2}{x} + 4\cos x\right) dx = -\dfrac{3}{x} - 2\ln\lvert x\rvert + 4\sin x + C$.

**Točkovanje:** 1 mark for $-\dfrac{3}{x}$ (writing it with the power $x^{-2}$ and the rule for powers), 1 mark for $-2\ln\lvert x\rvert$, 1 mark for $4\sin x$ and the constant of integration $C$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

For the function $f$ we have $f'(x) = 3x^2 - 6x$, and its graph passes through the point $T(1, 2)$.

a) Write down the rule of the function $f$. (2 marks)

b) Calculate the zeros of the function $f$. (2 marks)

c) Calculate the coordinates of the local extrema of the function $f$ and justify for each whether it is a local maximum or a local minimum. (2 marks)

**Rešitev:**

1. a) The function $f$ is an antiderivative of $f'$: $f(x) = \int (3x^2 - 6x)\,dx = x^3 - 3x^2 + C$.
2. a) From $f(1) = 2$ it follows that $1 - 3 + C = 2$, so $C = 4$ and $f(x) = x^3 - 3x^2 + 4$.
3. b) One zero is $x = -1$, because $f(-1) = -1 - 3 + 4 = 0$. Dividing by $(x + 1)$ gives $f(x) = (x + 1)(x^2 - 4x + 4) = (x + 1)(x - 2)^2$.
4. b) The zeros are $x_1 = -1$ (simple) and $x_2 = 2$ (double).
5. c) Stationary points: $f'(x) = 3x^2 - 6x = 3x(x - 2) = 0$, so $x = 0$ and $x = 2$; $f(0) = 4$ and $f(2) = 8 - 12 + 4 = 0$.
6. c) At $x = 0$ the derivative $f'$ changes sign from $+$ to $-$, and at $x = 2$ from $-$ to $+$. So $f$ has a local maximum at the point $(0, 4)$ and a local minimum at the point $(2, 0)$; there the graph touches the $x$-axis, which agrees with the double zero.
7. Answer: a) $f(x) = x^3 - 3x^2 + 4$; b) $x_1 = -1$, $x_2 = 2$ (double zero); c) a local maximum at the point $(0, 4)$, a local minimum at the point $(2, 0)$.

**Točkovanje:** a) 1 mark for $x^3 - 3x^2 + C$, 1 mark for $C = 4$ from the condition $f(1) = 2$; b) 1 mark for the factorisation (or a guessed zero and polynomial division), 1 mark for both zeros; c) 1 mark for the stationary points $x = 0$ and $x = 2$ with the values $f(0) = 4$ and $f(2) = 0$, 1 mark for the justified type of the extrema (maximum at $(0, 4)$, minimum at $(2, 0)$).

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

The function $f(x) = x\sqrt{x^2 + 9}$ is given.

a) By introducing a new variable calculate $\int f(x)\,dx$. (3 marks)

b) Find the antiderivative $F$ of the function $f$ for which $F(0) = 0$, and calculate $F(4)$. (3 marks)

c) Calculate $\int \sin^2 x\,\cos x\,dx$. (2 marks)

d) Calculate $\int \dfrac{2x + 3}{x^2 + 3x + 5}\,dx$ and justify why the absolute value is not needed in the result. (2 marks)

**Rešitev:**

1. a) The inner function is $x^2 + 9$; its derivative $2x$ is already in the integrand up to the factor $2$. We introduce $u = x^2 + 9$, $du = 2x\,dx$, so $x\,dx = \dfrac{du}{2}$.
2. a) $\int \sqrt{u} \cdot \dfrac{du}{2} = \dfrac{1}{2} \cdot \dfrac{u^{3/2}}{3/2} = \dfrac{1}{3}\,u^{3/2}$, so $\int f(x)\,dx = \dfrac{1}{3}\,(x^2 + 9)\sqrt{x^2 + 9} + C$.
3. b) $F(0) = \dfrac{1}{3} \cdot 9 \cdot 3 + C = 9 + C$; from $F(0) = 0$ it follows that $C = -9$.
4. b) $F(4) = \dfrac{1}{3} \cdot 25 \cdot 5 - 9 = \dfrac{125}{3} - \dfrac{27}{3} = \dfrac{98}{3}$.
5. c) We introduce $u = \sin x$, $du = \cos x\,dx$: $\int u^2\,du = \dfrac{u^3}{3} + C = \dfrac{\sin^3 x}{3} + C$.
6. d) The numerator is the derivative of the denominator: $u = x^2 + 3x + 5$, $du = (2x + 3)\,dx$, so the integral is equal to $\int \dfrac{du}{u} = \ln\lvert u\rvert + C$.
7. d) The discriminant of the denominator is $D = 9 - 20 = -11 < 0$ and the leading coefficient is positive, so $x^2 + 3x + 5 > 0$ for every $x$ and the absolute value does not change anything.
8. Answer: a) $\dfrac{1}{3}\,(x^2 + 9)\sqrt{x^2 + 9} + C$; b) $F(x) = \dfrac{1}{3}\,(x^2 + 9)\sqrt{x^2 + 9} - 9$ and $F(4) = \dfrac{98}{3}$; c) $\dfrac{\sin^3 x}{3} + C$; d) $\ln(x^2 + 3x + 5) + C$.

**Točkovanje:** a) 1 mark for $u = x^2 + 9$ and $x\,dx = \dfrac{du}{2}$, 1 mark for $\dfrac{1}{3}\,u^{3/2}$, 1 mark for the result expressed in terms of $x$, with the constant $C$; b) 1 mark for $F(0) = 9 + C$, 1 mark for $C = -9$, 1 mark for $F(4) = \dfrac{98}{3}$; c) 1 mark for $u = \sin x$ and $du = \cos x\,dx$, 1 mark for the result; d) 1 mark for $\ln(x^2 + 3x + 5) + C$ (the form with the absolute value is also accepted), 1 mark for justifying that the denominator is positive everywhere (negative discriminant and positive leading coefficient).

### Oral question 1

:::premisli
What is an antiderivative of a given function $f$, and what is the indefinite integral of the function $f$?
---
The function $F$ is an antiderivative of the function $f$ on an interval if $F'(x) = f(x)$ for every $x$ in this interval. If $F$ is an antiderivative of $f$, then $F + C$ is also an antiderivative for every real number $C$, because the derivative of a constant is equal to $0$. Two antiderivatives of the same function differ on the interval only by a constant. The set of all antiderivatives is called the indefinite integral and we write $\int f(x)\,dx = F(x) + C$.
:::

### Oral question 2

:::premisli
Justify why, in an indefinite integral, we may move a constant factor in front of the integral and integrate a sum term by term.
---
We justify both properties by differentiating, because an antiderivative is determined by its derivative. If $F' = f$ and $H' = h$, then by the rules of differentiation $(aF + bH)' = af + bh$. So $aF + bH$ is an antiderivative of the function $af + bh$, and therefore $\int (af + bh)\,dx = a\int f\,dx + b\int h\,dx$.
:::

### Oral question 3

:::premisli
(Higher Level) Explain how we integrate by introducing a new variable, and show the procedure on the integral $\int 2x\cos(x^2)\,dx$.
---
The method is the reverse of the chain rule and is useful when the integrand contains a composite function $f\bigl(g(x)\bigr)$ together with the derivative of the inner function $g'(x)$. We denote the inner function by $u = g(x)$, express $du = g'(x)\,dx$ and write the integral using only the variable $u$. We integrate with respect to $u$ and then substitute $g(x)$ in place of $u$. For $\int 2x\cos(x^2)\,dx$ we take $u = x^2$, $du = 2x\,dx$ and get $\int \cos u\,du = \sin(x^2) + C$.
:::

## Drugače: Z analogijo

Think of a melody. You can write down just the **steps**: “two semitones up, one semitone down, four up”. This is like a derivative: it tells you how the pitch changes.

Can you play the melody from the steps? You can, but only once you choose the **first note**. If you start at C, you get one version; if you start at D, you get the same melody, only transposed. All the transpositions sound alike, because they have the same steps.

- The steps of the melody: the integrand $f(x)$.
- The melody played from a certain note: $F(x)$.
- The choice of the first note: the constant $C$.
- All the transpositions together: the indefinite integral $F(x) + C$.

A singer who sings “from this note” is the additional piece of information that determines $C$, just like $y(0) = 0$ for the string.

## Drugače: Iz vsakdanjega življenja

An app on your phone says: “The battery is draining at $8\,\%$ per hour.” How much will be left in $3$ hours?

You cannot tell until you look at how much there is now. The rate of draining is the derivative of the battery level. From it you get only the *change*, $3 \cdot 8\,\% = 24\,\%$ less. The level itself is “the initial level $- \,24\,\%$”. The initial level is the constant $C$.

It is the same with a car's odometer: the speed of the car tells you how many kilometres you add, but not how many the odometer already shows. The integral of the speed gives the distance covered exactly, but the initial reading of the odometer remains an unknown constant.

## Preveri se

? From the rate of change of the volume $L'(t)$ a mixing program calculates $\int L'(t)\,dt = L(t) + C$. What does the constant $C$ represent in this case?
- The rate at which the volume changes.
~ The rate of change is $L'(t)$, the integrand. $C$ is added only to the result.
+ The volume at the start, which we cannot read from the rate of change.
- A rounding error that we may leave out.
~ $C$ is not an error: without it all the possible initial volumes are missing. Without the initial information we may not leave it out.
> The rate only tells us how the volume changes; where it starts from is determined by the constant $C$ (for the fade-in from the introduction $-40\,\mathrm{dB}$).

? (Higher Level) In what order do you carry out the introduction of a new variable? (A: you choose $u = g(x)$; B: you express $dx$ in terms of $du$; C: you integrate with respect to $u$; D: you substitute $g(x)$ in place of $u$.)
- A, C, B, D
~ You cannot integrate with respect to $u$ yet while $dx$ is still in the integral. First replace $x$ and $dx$.
+ A, B, C, D
- A, B, D, C
~ If you return to $x$ before integrating, you have the original integral again and have gained nothing.
> First the new variable and $du = g'(x)\,dx$, then the integral with respect to $u$, and at the end back to $x$.

? (Higher Level) (no calculator) For $k = 2$ we have $\int \cos(2x)\,dx = \frac{1}{2}\sin(2x) + C$. If you double $k$ to $4$, you get $\int \cos(4x)\,dx = a\sin(4x) + C$. What is the factor $a$? Enter it as a decimal number.
= 0.25 | 0.01
~ 4 | That would be so when differentiating: $\bigl(\sin(kx)\bigr)' = k\cos(kx)$. When integrating you divide by $k$.
~ 0.5 | That is the factor for $k = 2$, left unchanged. For $k = 4$ you divide by $4$, not by $2$.
~ 1 | The factor $\frac{1}{2}$ does not double together with $k$. Nor is $\int \cos(4x)\,dx = \sin(4x) + C$ true (the forgotten $du = 4\,dx$): the derivative of $\sin(4x)$ is $4\cos(4x)$, not $\cos(4x)$.
> $\int \cos(kx)\,dx = \dfrac{\sin(kx)}{k} + C$: a larger $k$ means a smaller factor $\dfrac{1}{k}$. The factor is halved, from $\frac{1}{2}$ to $a = \frac{1}{4} = 0.25$.

? What is $\int \left(x^2 + \dfrac{1}{x}\right) dx$ for $x \ne 0$?
- $2x - \dfrac{1}{x^2} + C$
~ That is the derivative of the integrand, not the integral. When integrating, the exponent increases.
- $x^3 + \ln\lvert x\rvert + C$
~ For $x^2$ the division by the new exponent $3$ is missing; the check gives $3x^2$ instead of $x^2$.
+ $\dfrac{x^3}{3} + \ln\lvert x\rvert + C$
> $\int x^2\,dx = \dfrac{x^3}{3}$ and $\int \dfrac{1}{x}\,dx = \ln\lvert x\rvert$; we add the constant once.

? (no calculator) A drummer starts at a tempo of $80$ beats per minute and speeds up; the tempo is $80 + 20t$ ($t$ in minutes). How many beats does he play in the first $3$ minutes?
= 330 | 0
~ 140 | That is the tempo at $t = 3$, so a rate, not the number of beats.
~ 420 | You get this if you use the final tempo all the time ($140 \cdot 3$) or forget to divide by $2$ for $20t$. The tempo is lower at the start.
> $N(t) = 80t + 10t^2 + C$, $N(0) = 0$ gives $C = 0$; $N(3) = 240 + 90 = 330$.

<<RACUN
integral: 3/x^2-2/x+4*cos(x) | x | -3/x-2*ln(x)+4*sin(x)
odvod: -3/x-2*ln(x)+4*sin(x) | x | 3/x^2-2/x+4*cos(x)
integral: 3*x^2-6*x | x | x^3-3*x^2
resi: 1-3+C=2 | C | 4
enako: x^3-3*x^2+4 | (x+1)*(x-2)^2
resi: x^3-3*x^2+4=0 | x | -1, 2
resi: 3*x^2-6*x=0 | x | 0, 2
vrednost: 0^3-3*0^2+4 | 4
vrednost: 2^3-3*2^2+4 | 0
integral: x*sqrt(x^2+9) | x | (x^2+9)*sqrt(x^2+9)/3
vrednost: (0^2+9)*sqrt(0^2+9)/3 | 9
vrednost: (4^2+9)*sqrt(4^2+9)/3-9 | 98/3
integral: sin(x)^2*cos(x) | x | sin(x)^3/3
integral: (2*x+3)/(x^2+3*x+5) | x | ln(x^2+3*x+5)
vrednost: 3^2-4*5 | -11
integral: 2*x*cos(x^2) | x | sin(x^2)
>>

:::simboli
f | integrand (known derivative) | f(x) = F'(x) |
F | antiderivative; the indefinite integral is the family F + C | F'(x) = f(x) |
C | constant of integration | | | any real number
x | the variable with respect to which we integrate | |
n | exponent of the power | | | $n \ne -1$
g | inner function | | | in the sum rule, the second function under the integral
u | new variable | u = g(x) |
k | coefficient of the inner function $kx$ | |
a | constant factor in front of the first term | |
b | constant factor in front of the second term | |
v | velocity of the middle of the string | v(t) = 6\cos(3t) | mm/s
y | displacement of the string from its equilibrium position | y(t) = \int v(t)\,dt | mm
t | time | | s | for the drummer, in minutes
N | number of beats played | | | the derivative $N'(t)$ is the tempo
d | differential sign in $dx$, $du$, $dt$ | | | tells us with respect to which variable we integrate
e | Euler's number | e \approx 2.718 | | the base of the natural logarithm
:::
