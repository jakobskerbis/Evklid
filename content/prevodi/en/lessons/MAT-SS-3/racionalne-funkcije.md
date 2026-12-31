---
izvirnik: bc16b72bb340
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

On the map the path from the car park to the viewpoint measures $3\,\mathrm{km}$. You walk uphill at a speed of $3\,\mathrm{km/h}$. A friend asks: “How fast must you walk back so that the average speed for the whole route is $6\,\mathrm{km/h}$?” Almost everyone answers $9\,\mathrm{km/h}$, since the average of the numbers $3$ and $9$ is exactly $6$.

Surprisingly, it cannot be done, even if you ran back like a cheetah. For $6\,\mathrm{km}$ with an average of $6\,\mathrm{km/h}$ you have exactly one hour, and you have already used up that hour on the climb.

If you go back at a speed $v$, the whole route takes you $1 + \frac{3}{v}$ hours. Average speed is distance divided by time: $\bar v = \dfrac{6}{1 + \frac{3}{v}}$. When we multiply the numerator and the denominator by $v$, we get

$$\bar v(v) = \frac{6v}{v + 3}.$$

At $v = 9\,\mathrm{km/h}$ you get only $4.5\,\mathrm{km/h}$. At $v = 300\,\mathrm{km/h}$ you get approximately $5.94\,\mathrm{km/h}$. The value gets closer and closer to the number $6$, but never reaches it. The line $y = 6$, which the graph approaches in this way, is called an **asymptote**. A function that is the quotient of two polynomials is called a **rational function**. You meet it wherever you divide something: in average speed, journey time, price per kilometre.

## Razlaga

**First, one example from start to finish.** Let us now take the expression from the introduction as a function on all real numbers where we can calculate it, including negative ones, which have no meaning for walking:

$$f(x) = \frac{6x}{x + 3}$$

*Where it is not defined.* We must not divide by zero, so we need $x + 3 \ne 0$, that is, $x \ne -3$. The domain is $\mathbb{R} \setminus \{-3\}$.

*Zero.* The fraction is equal to $0$ when the numerator is $0$ and the denominator is not. This is at $x = 0$.

*Near $-3$.* Let us substitute a few numbers right next to $-3$:

| $x$ | $x + 3$ | $f(x)$ |
|---|---|---|
| $-3.1$ | $-0.1$ | $186$ |
| $-3.01$ | $-0.01$ | $1806$ |
| $-2.99$ | $0.01$ | $-1794$ |
| $-2.9$ | $0.1$ | $-174$ |

The numerator stays close to $-18$, while the denominator gets smaller and smaller. So the quotient is huge in absolute value. To the left of $-3$ the numerator and the denominator are negative, so the graph goes to $+\infty$. To the right the denominator is positive and the graph goes to $-\infty$. We call the place $x = -3$ a **pole**, and the vertical line $x = -3$ a **vertical asymptote**: the graph gets arbitrarily close to it, but never reaches it.

*Far to the left and right.* $f(1000) \approx 5.982$ and $f(-1000) \approx 6.018$. You see the reason if we divide the numerator and the denominator by $x$: $f(x) = \dfrac{6}{1 + \frac{3}{x}}$. As $|x|$ grows, $\frac{3}{x}$ tends to $0$ and $f(x)$ tends to $6$. The line $y = 6$ is a **horizontal asymptote**. On the right the graph approaches it from below, on the left from above.

*The picture.* The graph has two branches. The right one comes from $-\infty$ right beside the line $x = -3$, passes through the origin and approaches the line $y = 6$ from below. The left branch lies above $y = 6$ and rises to $+\infty$ beside $x = -3$. For walking only the part of the right branch for $x > 0$ makes sense, and it is exactly this part that answers the puzzle.

**Generalisation.** A rational function is the quotient of two polynomials:

$$f(x) = \frac{p(x)}{q(x)}$$

Here $q$ is not the zero polynomial. The function is defined everywhere except at the zeros of the denominator.

**Zeros, poles and holes.** First factorise the numerator and the denominator and cancel the common factors. After cancelling, the zeros of the function are the zeros of the numerator (except at holes), and the poles are the zeros of the denominator. If $c$ is a zero of both, you cancel the factor $(x - c)$. If after cancelling it is no longer in the denominator, then instead of a pole only an empty point remains in the graph, a **hole**. The function is still not defined there.

**Order of a pole.** If the denominator contains the factor $(x - c)^m$, then $c$ is a pole of order $m$. The same holds as for the zeros of a polynomial: for an odd order the graph has opposite signs on the two sides of the pole (one branch $+\infty$, the other $-\infty$), for an even order both branches go in the same direction.

:::premisli
The pole $2$ of the function $g(x) = \dfrac{1}{(x - 2)^2}$ has even order, so the branches beside it go in the same direction. In which, $+\infty$ or $-\infty$? Answer without calculating.
---
On both sides it goes to $+\infty$. The denominator is a square, so it is positive and very small, and the numerator $1$ is positive. The pole $2$ has even order, so the sign beside it stays the same.
:::

**Asymptotes from division.** In the first example, dividing by $x$ helped. In general we divide the numerator by the denominator, as you know from the lesson on polynomials: $p(x) = q(x)\,k(x) + r(x)$, where the degree of the remainder $r$ is less than the degree of $q$. Then

$$f(x) = k(x) + \frac{r(x)}{q(x)}$$

For large $|x|$ the fraction $\frac{r(x)}{q(x)}$ tends to $0$, so the graph approaches the graph of the quotient $k$. For a horizontal asymptote it is enough to compare degrees:

- Numerator of lower degree: $y = 0$, e.g. $\frac{5}{x + 4}$.
- Equal degrees: $y = \frac{a_n}{b_n}$, e.g. $\frac{6x}{x + 3}$ has $y = 6$.
- Numerator higher by $1$: oblique asymptote $y = k(x)$, e.g. $\frac{x^2 + 1}{x}$ has $y = x$.

Here $a_n$ and $b_n$ are the leading coefficients of the numerator and the denominator. If the numerator is higher by $2$ or more, the graph far out behaves like the polynomial $k$, but there is no asymptote in the form of a line.

:::premisli
Can a graph cross its horizontal asymptote? Check with $h(x) = \dfrac{2x^2 - 2x}{x^2 + 1}$ and $x = -1$.
---
It can. The asymptote is $y = 2$ (equal degrees, $\frac{2}{1}$), and $h(-1) = \frac{2 + 2}{1 + 1} = 2$. A horizontal asymptote describes only the behaviour far to the left and right. The graph cannot cross a vertical one, because the function is not defined on it.
:::

**Procedure.** (1) Domain. (2) Factorising and cancelling, holes. (3) Zeros and poles with their orders. (4) Asymptotes. (5) Intersection with the $y$-axis, $f(0)$, and the signs on the intervals between zeros and poles. (6) Sketch.

Test yourself also in the simulation “Rational function: poles and asymptotes”. Move the zero towards the pole until you place it exactly on it. What happens to the graph and to the vertical asymptote? Then move the zero away from the pole again, set the order of the pole to $2$ and watch where the branches beside the pole go and where the horizontal asymptote moves.

**Rational equations.** An equation in which the unknown appears in a denominator is called a **rational equation**. Let us turn the question from the introduction around: at what speed $v$ must you walk down so that the average speed is $5\,\mathrm{km/h}$? We have to solve $\dfrac{6v}{v + 3} = 5$.

1. *Conditions.* We must not divide by zero, so $v + 3 \ne 0$, that is, $v \ne -3$. Write down the conditions before you transform anything.
2. *We clear the fractions.* We multiply both sides by the common denominator $v + 3$: $6v = 5(v + 3) = 5v + 15$.
3. *We solve* the equation without fractions: $v = 15$.
4. *Check.* The number $15$ satisfies the condition $v \ne -3$. Indeed: $\frac{6 \cdot 15}{18} = 5$. You must walk down at a speed of $15\,\mathrm{km/h}$.

When there are several fractions, first factorise all the denominators. The **lowest common denominator** contains each factor as many times as it appears at most in any one denominator. The conditions exclude the zeros of all the denominators. The remaining real numbers form the domain of the equation.

Why is the check essential? Multiplying by an expression that can be equal to $0$ is not an equivalent transformation. The multiplied equation has all the solutions of the original, but it may have some extra ones. A number that solves the multiplied equation but is a zero of some denominator is an **extraneous solution**, and we reject it. Example: $\dfrac{x}{x - 2} = \dfrac{2}{x - 2}$, condition $x \ne 2$. After multiplying by $x - 2$ we get $x = 2$, which the condition forbids. The equation has no solution. On the graph you see the same: the difference between the left-hand and right-hand sides is $\frac{x - 2}{x - 2}$, that is, the line $y = 1$ with a hole at $x = 2$, which does not cross the $x$-axis anywhere.

The puzzle from the introduction is also a rational equation. From $\dfrac{6v}{v + 3} = 6$ we get after multiplying $6v = 6v + 18$, so $0 = 18$. This is not true for any $v$, so you really cannot reach an average of $6\,\mathrm{km/h}$: $y = 6$ is a horizontal asymptote that the graph never reaches.

## Rešeni primeri

### Example 1: one zero, one pole

Determine the domain, zeros, poles, asymptotes and the intersection with the $y$-axis of the function $f(x) = \dfrac{2x - 4}{x + 1}$ and sketch it.

**Podatki:** $f(x) = \dfrac{2x - 4}{x + 1}$
**Iščemo:** the domain, zeros, poles, asymptotes, $f(0)$, a sketch

:::formula
Zeros: $p(x) = 0$; poles: $q(x) = 0$; for equal degrees $y = \dfrac{a_n}{b_n}$
:::

**Rešitev:**

1. Denominator: $x + 1 \ne 0$, so $x \ne -1$; $D_f = \mathbb{R} \setminus \{-1\}$.
2. The numerator is $2(x - 2)$; it has no common factor with the denominator, so there is nothing to cancel.
3. Zero: $2x - 4 = 0$, $x = 2$. Pole: $x = -1$, of order $1$, so the branches beside it are on opposite sides.
4. The degrees of the numerator and the denominator are both $1$, the leading coefficients $2$ and $1$: horizontal asymptote $y = 2$. Vertical asymptote: $x = -1$.
5. $f(0) = \dfrac{-4}{1} = -4$, so the intersection with the $y$-axis is $(0, -4)$.
6. Signs: positive for $x < -1$, negative between $-1$ and $2$, positive for $x > 2$. Beside the pole: $f(-1.1) = 62$, $f(-0.9) = -58$, so $+\infty$ on the left, $-\infty$ on the right.
7. Answer: the left branch lies above $y = 2$ and rises to $+\infty$ beside $x = -1$. The right branch comes from $-\infty$, passes through $(0, -4)$ and $(2, 0)$ and approaches the line $y = 2$ from below.

### Example 2: a pole or a hole?

Determine the poles, holes, zeros and asymptotes of the function $f(x) = \dfrac{x^2 - 4}{x^2 - x - 2}$.

**Podatki:** $f(x) = \dfrac{x^2 - 4}{x^2 - x - 2}$
**Iščemo:** the poles, holes, zeros, asymptotes

:::formula
Factorise, then cancel the common factor $(x - c)$; for equal degrees $y = \dfrac{a_n}{b_n}$
:::

**Rešitev:**

1. Factorising: $x^2 - 4 = (x - 2)(x + 2)$ and $x^2 - x - 2 = (x - 2)(x + 1)$.
2. Domain: $x \ne 2$ and $x \ne -1$, because these are the zeros of the denominator.
3. Cancelling: $f(x) = \dfrac{x + 2}{x + 1}$ for $x \ne 2$. The factor $(x - 2)$ has disappeared, so at $x = 2$ there is a hole, not a pole. Its height is $\frac{2 + 2}{2 + 1} = \frac{4}{3}$.
4. After cancelling: zero $x = -2$ (numerator), pole $x = -1$ (denominator), of order $1$.
5. The original degrees are both $2$, the leading coefficients $1$ and $1$: horizontal asymptote $y = 1$. Also $f(0) = \frac{2}{1} = 2$.
6. Answer: a pole and a vertical asymptote at $x = -1$, a hole at the point $\left(2, \frac{4}{3}\right)$, zero $-2$, horizontal asymptote $y = 1$.

### Example 3: a boat upstream and back

You read the distance between two harbours on a river from a map: $12\,\mathrm{km}$. A boat sails there upstream and then back. The river flows at a speed of $3\,\mathrm{km/h}$, and $v$ is the speed of the boat in still water. Write down the total time $t(v)$, explain its pole and asymptote, and find how fast the boat must sail for the journey there and back to take $3\,\mathrm{h}$.

**Podatki:** $s = 12\,\mathrm{km}$ (each way), $u = 3\,\mathrm{km/h}$ (speed of the river), required total time $3\,\mathrm{h}$
**Iščemo:** $t(v)$, the pole and the asymptote, the speed $v$ for the time $3\,\mathrm{h}$

:::formula
$t(v) = \dfrac{s}{v - u} + \dfrac{s}{v + u}$
:::

**Rešitev:**

1. Upstream it sails at a speed of $v - 3$, so it takes $\dfrac{12}{v - 3}$ hours; back downstream $\dfrac{12}{v + 3}$ hours.
2. Common denominator: $t(v) = \dfrac{12(v + 3) + 12(v - 3)}{(v - 3)(v + 3)} = \dfrac{24v}{v^2 - 9}$.
3. The poles are $v = 3$ and $v = -3$; only $v > 3$ makes sense. For $v$ just above $3$ the boat barely moves upstream, so the time grows without bound.
4. The numerator has a lower degree than the denominator, so the asymptote is $t = 0$: a very fast boat takes very little time. For example, $t(5) = \dfrac{120}{16} = 7.5\,\mathrm{h}$.
5. We multiply the condition $\dfrac{24v}{v^2 - 9} = 3$ by $v^2 - 9$: $24v = 3v^2 - 27$, and after dividing by $3$ we get $v^2 - 8v - 9 = 0$.
6. Your turn: solve the quadratic equation and choose the solution that makes sense in the problem.

:::premisli
What is the speed $v$?
---
$v^2 - 8v - 9 = (v - 9)(v + 1) = 0$, so $v = 9$ or $v = -1$. The speed must be greater than $3\,\mathrm{km/h}$, so $v = 9\,\mathrm{km/h}$. Check: $t(9) = \dfrac{216}{72} = 3\,\mathrm{h}$.
:::

### Example 4: a rational equation with an extraneous solution

Solve the equation $\dfrac{x}{x - 1} - \dfrac{2}{x + 1} = \dfrac{4}{x^2 - 1}$.

**Podatki:** the equation $\dfrac{x}{x - 1} - \dfrac{2}{x + 1} = \dfrac{4}{x^2 - 1}$
**Iščemo:** all real solutions

:::formula
Conditions: denominators $\ne 0$; we multiply both sides by the lowest common denominator; check against the conditions
:::

**Rešitev:**

1. Factorising: $x^2 - 1 = (x - 1)(x + 1)$. The lowest common denominator is $(x - 1)(x + 1)$.
2. Conditions: $x \ne 1$ and $x \ne -1$.
3. We multiply by $(x - 1)(x + 1)$: $x(x + 1) - 2(x - 1) = 4$.
4. We expand the brackets: $x^2 + x - 2x + 2 = 4$, so $x^2 - x - 2 = 0$.
5. Factorising: $(x - 2)(x + 1) = 0$; the candidates are $x = 2$ and $x = -1$.
6. Check against the conditions: $x = -1$ is a zero of a denominator, so it is an extraneous solution. For $x = 2$: the left-hand side is $\frac{2}{1} - \frac{2}{3} = \frac{4}{3}$, the right-hand side $\frac{4}{3}$.
7. Answer: the equation has one solution, $x = 2$.

## Pogoste napake

- **You confuse a pole with a zero.** For $f(x) = \dfrac{x - 5}{x + 2}$ some people say that the pole is $5$. The numerator gives the zeros, the denominator the poles: the zero is $5$, the pole $-2$.
- **You do not cancel.** Not every zero of the denominator is a pole. In Example 2 there is only a hole at $x = 2$, because the factor $(x - 2)$ cancels. Correction: first factorise and cancel, only then look for the poles.
- **An asymptote from the constant terms, or always $y = 0$.** For $\dfrac{3x + 1}{x - 2}$ the asymptote is not $y = -\frac{1}{2}$ (the constant terms) and not $y = 0$, but $y = 3$. For equal degrees you divide the leading coefficients.
- **“A graph never crosses an asymptote.”** This is true for a vertical one, where the function is not defined. It can cross a horizontal one, like $h(-1) = 2$ in the explanation.
- **A solution of the equation that makes no sense in the problem.** For the boat, $v = -1$ is a solution of the equation, but not of the problem. Always check which values the context allows.
- **No conditions for a rational equation.** In Example 4 the quadratic equation also gives $x = -1$, which is a zero of a denominator. Correction: write down the conditions at the start and at the end check every solution against them.

## Povzetek

**Rational function:**

$$f(x) = \frac{p(x)}{q(x)}$$

- It is defined everywhere except at the zeros of the denominator.
- After cancelling, the **zeros** come from the numerator (except at holes), the **poles** from the denominator.
- A cancelled common factor leaves a **hole**.
- At a pole there is a **vertical asymptote**; the graph never crosses it.

- At a pole of **odd order** the branches are on opposite sides.
- At a pole of **even order** both branches go in the same direction.

**Horizontal asymptote** (compare the degrees of the numerator and the denominator):

| Degree of the numerator | Asymptote |
|---|---|
| lower | $y = 0$ |
| equal | $y = \frac{a_n}{b_n}$ |
| higher by $1$ | oblique |

- The **oblique asymptote** is the quotient in the division.

- The graph can cross a **horizontal asymptote**.
- **Rational equation:** conditions (denominators $\ne 0$), multiplying by the lowest common denominator, solution, check.
- A candidate that is a zero of some denominator is an **extraneous solution**.

## Ponovitev

**Formule**
- $f(x) = \dfrac{p(x)}{q(x)}$, $D_f$: all $x$ with $q(x) \ne 0$ (learn by heart)
- after cancelling: zeros from $p$ (except at holes), poles from $q$ (learn by heart)
- numerator of lower degree: horizontal asymptote $y = 0$ (learn by heart)
- equal degrees: horizontal asymptote $y = \frac{a_n}{b_n}$ (learn by heart)
- numerator higher by $1$: oblique asymptote $y = k(x)$, $k$ is the quotient $p : q$ (learn by heart)

**Postopek**
1. Determine the domain.
2. Factorise the numerator and the denominator and cancel; a common factor gives a hole.
3. Find the zeros and the poles with their orders.
4. Determine the asymptotes.
5. Calculate $f(0)$ and the signs on the intervals, and sketch the graph.
6. For a rational equation write down the conditions and check every solution against them.

**Pazi na**
- The numerator gives the zeros, the denominator the poles.
- Cancel first: a cancelled factor gives a hole, not a pole.
- For equal degrees you divide the leading coefficients, not the constant terms.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

Write down the equations of both asymptotes of the graph of the function $f(x) = \dfrac{x^2 - 3x + 4}{x - 1}$.

**Rešitev:**

1. The denominator is equal to $0$ at $x = 1$. The numerator is not $0$ there, since $1 - 3 + 4 = 2$, so $x = 1$ is a pole and the line $x = 1$ is a vertical asymptote.
2. We divide the numerator by the denominator: the quotient is $x - 2$, the remainder $2$, since $x^2 - 3x + 4 = (x - 1)(x - 2) + 2$. So $f(x) = x - 2 + \dfrac{2}{x - 1}$.
3. For large $|x|$ the fraction $\dfrac{2}{x - 1}$ tends to $0$, so the graph approaches the line $y = x - 2$. The asymptote is oblique because the degree of the numerator is higher than the degree of the denominator by $1$.
4. Answer: the vertical asymptote is $x = 1$, the oblique asymptote is $y = x - 2$.

**Točkovanje:** 1 mark for the vertical asymptote $x = 1$, 1 mark for the division (quotient $x - 2$ and remainder $2$), 1 mark for the oblique asymptote $y = x - 2$.

### Question 2: shorter structured question, 8 marks, Paper 1 (no calculator)

The function $f(x) = \dfrac{x^2 - 4x + 3}{x^2 - 2x}$ is given.

a) Write down the domain of the function $f$ and calculate its zeros and poles. (2 marks)
b) Write down the equations of all the asymptotes of the graph of the function $f$. (2 marks)
c) Calculate the coordinates of the point at which the graph of the function $f$ crosses its horizontal asymptote. (2 marks)
d) Draw the graph of the function $f$. (2 marks)

**Rešitev:**

1. a) We factorise: $x^2 - 4x + 3 = (x - 1)(x - 3)$ and $x^2 - 2x = x(x - 2)$. There is no common factor, so there is nothing to cancel.
2. a) The denominator is $0$ at $x = 0$ and $x = 2$, so $D_f = \mathbb{R} \setminus \{0, 2\}$. The zeros are $x = 1$ and $x = 3$, the poles $x = 0$ and $x = 2$, both of order $1$.
3. b) The vertical asymptotes are $x = 0$ and $x = 2$. The numerator and the denominator have degree $2$ and leading coefficients $1$ and $1$, so the horizontal asymptote is $y = \frac{1}{1} = 1$.
4. c) We solve the equation $\dfrac{x^2 - 4x + 3}{x^2 - 2x} = 1$. For $x \in D_f$ we multiply it by $x^2 - 2x$ and get $x^2 - 4x + 3 = x^2 - 2x$.
5. c) The quadratic terms cancel: $-2x = -3$, so $x = \frac{3}{2}$. This number is in $D_f$, so the intersection is $\left(\frac{3}{2}, 1\right)$.
6. d) Signs on the intervals (test numbers $-1$, $\frac{1}{2}$, $\frac{3}{2}$, $\frac{5}{2}$, $4$): $f$ is positive on $(-\infty, 0)$, $(1, 2)$ and $(3, \infty)$, negative on $(0, 1)$ and $(2, 3)$. The graph does not cross the $y$-axis, because $0$ is a pole.
7. d) Both poles are of odd order, so the graph changes sign at each of them. The left branch lies above the line $y = 1$, approaches it from above far to the left and rises to $+\infty$ beside $x = 0$. The middle branch comes from $-\infty$ to the right of $x = 0$, passes through $(1, 0)$ and $\left(\frac{3}{2}, 1\right)$ and rises to $+\infty$ beside $x = 2$. The right branch comes from $-\infty$ to the right of $x = 2$, passes through $(3, 0)$ and approaches the line $y = 1$ from below.
8. Answer: $D_f = \mathbb{R} \setminus \{0, 2\}$, zeros $1$ and $3$, poles $0$ and $2$; asymptotes $x = 0$, $x = 2$ and $y = 1$; the graph crosses the horizontal asymptote at the point $\left(\frac{3}{2}, 1\right)$.

**Točkovanje:** a) 1 mark for $D_f$, 1 mark for the zeros and poles; b) 1 mark for the vertical asymptotes, 1 mark for the horizontal asymptote $y = 1$; c) 1 mark for the equation $f(x) = 1$ transformed into $x^2 - 4x + 3 = x^2 - 2x$, 1 mark for the point $\left(\frac{3}{2}, 1\right)$; d) 1 mark for the correct course of the branches beside the poles and asymptotes, 1 mark for the zeros, the intersection with the asymptote and the correct signs.

### Oral question 1

:::premisli
What is a rational function and how do we determine its domain, zeros and poles?
---
A rational function is the quotient of two polynomials $f(x) = \frac{p(x)}{q(x)}$, where $q$ is not the zero polynomial. It is defined for all real numbers except the zeros of the denominator. When we factorise the numerator and the denominator and cancel the common factors, the zeros of the function are the zeros of the numerator (except at holes), and the poles are the zeros of the denominator. If the factor $(x - c)$ cancels completely from the denominator, the graph has a hole at $x = c$ and not a pole.
:::

### Oral question 2

:::premisli
Explain how you determine the horizontal or oblique asymptote of a rational function from the degrees of its numerator and denominator.
---
We divide the numerator by the denominator and get $f(x) = k(x) + \frac{r(x)}{q(x)}$, where the remainder $r$ has a lower degree than the denominator $q$. For large $|x|$ the fraction $\frac{r(x)}{q(x)}$ tends to $0$, so the graph of the function approaches the graph of the quotient $k$. If the numerator has a lower degree than the denominator, the asymptote is $y = 0$. For equal degrees the asymptote is $y = \frac{a_n}{b_n}$, where $a_n$ and $b_n$ are the leading coefficients of the numerator and the denominator. If the degree of the numerator is higher by $1$, the asymptote is the oblique line $y = k(x)$.
:::

### Oral question 3

:::premisli
Give an example of a rational function for which a zero of the denominator is not a pole, and explain what there is on the graph at that place.
---
An example is $f(x) = \frac{x^2 - 1}{x - 1}$, which is not defined at $x = 1$. After cancelling, $f(x) = x + 1$ for $x \ne 1$, so the factor $(x - 1)$ does not remain in the denominator. The graph is the line $y = x + 1$ without the point $(1, 2)$, which we call a hole. A pole with a vertical asymptote would arise only if the zero of the denominator remained after cancelling too.
:::

## Drugače: Z analogijo

**A pole is a moving walkway in the opposite direction.** At the airport you walk on a moving walkway that runs backwards. If the walkway runs almost as fast as you walk, you barely move and need an eternity to reach the end. As the speed of the walkway approaches yours, the time grows without bound. This is how $\frac{12}{v - 3}$ behaves for $v$ just above $3$.

**A horizontal asymptote is the price of a taxi per kilometre.** A taxi charges $4\,€$ when you get in and $0.80\,€$ for every kilometre. For a short ride the price per kilometre is high, because the starting fee is shared among few kilometres. At $100\,\mathrm{km}$ it is already $0.84\,€$ per kilometre. But it never falls below $0.80\,€$: the starting fee gets diluted, it does not disappear. The function $\frac{4 + 0.8x}{x}$ has the asymptote $y = 0.8$.

**A hole is a closed little bridge.** The road continues in the same direction, only a single metre is missing. At a pole, however, the road rises into the sky beside the precipice or drops into the depths.

## Drugače: Bolj natančno

**The asymptote as a quotient.** By the division theorem $p(x) = q(x)\,k(x) + r(x)$ and the degree of $r$ is less than the degree of $q$. So $f(x) - k(x) = \frac{r(x)}{q(x)}$. If we divide the numerator and the denominator of this fraction by the highest power of $x$ in the denominator, the numerator tends to $0$ and the denominator to the leading coefficient of $q$. So the difference between the graph of $f$ and the graph of $k$ vanishes as $|x| \to \infty$. Example: $\frac{x^2 + 1}{x} = x + \frac{1}{x}$, the difference from the line $y = x$ is $\frac{1}{x}$.

**A pole and its order.** If after cancelling $f(x) = \dfrac{g(x)}{(x - c)^m}$ and $g(c) \ne 0$, then $|f(x)|$ is arbitrarily large near $c$, since the numerator is close to $g(c)$ and the denominator close to $0$. The sign of $g$ is constant near $c$, while $(x - c)^m$ changes sign exactly when $m$ is odd. This gives the rule about the branches beside a pole.

**Precise definition.** A line is an asymptote of a graph if the distance of a point on the graph from the line tends to $0$ as the point moves off along the graph to infinity. This definition covers vertical, horizontal and oblique asymptotes at the same time.

## Preveri se

? The journey time upstream is $t(v) = \dfrac{12}{v - 3}$. What does it mean that $v = 3$ is a pole of this function?
- At $v = 3$ the journey time is equal to $0$.
~ That would be a zero of the function. The numerator gives the zeros, but $v = 3$ is a zero of the denominator.
+ The function is not defined there, and for $v$ just above $3$ the time grows without bound.
- At $v = 3$ the graph crosses its horizontal asymptote.
~ The horizontal asymptote is $t = 0$; at the pole $v = 3$ there is a vertical asymptote, and the function is not even defined there.
> A pole is a zero of the denominator that does not cancel: the denominator tends to $0$, and the quotient grows without bound in absolute value.

? Order the functions by the value of their horizontal asymptote from the smallest to the largest: $f(x) = \dfrac{3x + 1}{x - 2}$, $g(x) = \dfrac{x^2}{2x^2 + 1}$, $h(x) = \dfrac{5}{x + 4}$.
+ $h$, $g$, $f$
- $f$, $g$, $h$
~ You get this if you divide the constant terms ($-\frac{1}{2}$, $0$, $\frac{5}{4}$). For equal degrees you divide the leading coefficients.
- $g$, $f$, $h$
~ In $h$ the numerator has a lower degree than the denominator, so the asymptote is $y = 0$, not $y = 5$.
> Asymptotes: $h$ has $y = 0$ (lower numerator), $g$ has $y = \frac{1}{2}$, $f$ has $y = 3$.

? What happens to the graph of $f(x) = \dfrac{x - a}{x - 1}$ when you move the number $a$ exactly to $1$?
- The pole at $x = 1$ stays, because $1$ is still a zero of the denominator.
~ You forgot to cancel: $\frac{x - 1}{x - 1} = 1$ for $x \ne 1$, so the pole disappears.
+ The graph becomes the line $y = 1$ with a hole at $x = 1$.
- The function is equal to $0$ everywhere, because the zero of the numerator is $1$.
~ The numerator is $0$ only at $x = 1$, but there the denominator is $0$ too. Elsewhere the fraction is equal to $1$.
> The numerator and the denominator have the same factor $(x - 1)$. After cancelling, $f(x) = 1$ remains, but it is not defined at $x = 1$: a hole instead of a pole.

? A taxi charges $4\,€$ when you get in and $0.80\,€$ per kilometre. The price per kilometre for a ride of $x$ kilometres is $\dfrac{4 + 0.8x}{x}$ (in euros). What value does it approach for very long rides?
- $4\,€$
~ That is the starting fee. On a long ride it is shared among many kilometres, so its share per kilometre falls towards $0$.
- $0\,€$
~ The asymptote is $y = 0$ only if the numerator has a lower degree. Here the degrees are equal.
+ $0.80\,€$
- $4.80\,€$
~ That is the price per kilometre for a ride of $1\,\mathrm{km}$, not for long rides.
> The degrees of the numerator and the denominator are $1$, the leading coefficients $0.8$ and $1$, so the asymptote is $y = 0.8$.

? A boat sails $20\,\mathrm{km}$ upstream on a river that flows at $4\,\mathrm{km/h}$. The time is $t(v) = \dfrac{20}{v - 4}$. At what speed $v$ in still water does the boat take $2\,\mathrm{h}$? Enter it in $\mathrm{km/h}$.
= 14 km/h | 0.01
~ 10 | That is $v - 4$, the speed of the boat relative to the bank. You still have to add the speed of the river.
~ 44 | That is $20 \cdot 2 + 4$. From $\frac{20}{v - 4} = 2$ it follows that $v - 4 = \frac{20}{2}$, not $20 \cdot 2$.
> $\dfrac{20}{v - 4} = 2$, so $v - 4 = 10$ and $v = 14\,\mathrm{km/h}$.

? (no calculator) Solve the equation $\dfrac{x}{x - 3} - \dfrac{1}{x} = \dfrac{3}{x^2 - 3x}$. Enter its solution.
= 1 | 0
~ 0 | The number $0$ solves the multiplied equation $x^2 - x = 0$, but it is a zero of the denominators $x$ and $x^2 - 3x$: an extraneous solution.
~ 3 | At $x = 3$ the denominator $x - 3$ is equal to $0$. The conditions are $x \ne 0$ and $x \ne 3$.
> Conditions: $x \ne 0$, $x \ne 3$. We multiply by $x(x - 3)$: $x^2 - (x - 3) = 3$, so $x^2 - x = 0$ and $x = 0$ or $x = 1$. The number $0$ is a zero of a denominator, which leaves $x = 1$.

<<RACUN
resi: 6*v/(v+3)=5 | v | 15
resi: x/(x-2)=2/(x-2) | x | none
resi: 6*v/(v+3)=6 | v | none
resi: x/(x-1)-2/(x+1)=4/(x^2-1) | x | 2
resi: x^2-x-2=0 | x | -1, 2
resi: x/(x-3)-1/x=3/(x^2-3*x) | x | 1
resi: x^2-x=0 | x | 0, 1
enako: (x^2-3*x+4)/(x-1) | x-2+2/(x-1)
limita: (x^2-3*x+4)/(x-1)-(x-2) | x | oo | 0
enako: (x^2-4*x+3)/(x^2-2*x) | (x-1)*(x-3)/(x*(x-2))
resi: x^2-4*x+3=0 | x | 1, 3
resi: x^2-2*x=0 | x | 0, 2
limita: (x^2-4*x+3)/(x^2-2*x) | x | oo | 1
resi: (x^2-4*x+3)/(x^2-2*x)=1 | x | 3/2
enako: (x^2-1)/(x-1) | x+1
>>

:::simboli
\bar v | average speed for the route there and back | \bar v = \frac{6v}{v + 3} | km/h
v | speed (in the introduction the speed of the descent, in Example 3 the speed of the boat in still water) | | km/h
f | rational function | f(x) = \frac{p(x)}{q(x)} |
x | independent variable | |
y | value of the function ($y$-axis), in the equation of an asymptote | |
p | polynomial in the numerator | |
q | polynomial in the denominator | |
k | quotient when $p$ is divided by $q$ | | | if its degree is at most $1$, its graph is an asymptote
r | remainder when $p$ is divided by $q$ | | | degree less than the degree of $q$
a_n | leading coefficient of the numerator | |
b_n | leading coefficient of the denominator | |
c | zero of the denominator | q(c) = 0 | | a pole; if the factor $(x - c)$ cancels completely from the denominator, a hole
m | order of the pole $c$ | | | exponent of the factor $(x - c)^m$ in the denominator
t | sailing time | t(v) = \frac{24v}{v^2 - 9} | h | the relation holds for the total time there and back in Example 3
s | distance one way | | km
u | speed of the river | | km/h
:::
