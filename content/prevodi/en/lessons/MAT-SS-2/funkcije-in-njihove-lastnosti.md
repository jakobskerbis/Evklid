---
izvirnik: c91e37727823
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A puzzle from Grandma's kitchen. Grandma has a fixed rule for pancakes: for each pancake she takes $50\,\mathrm{ml}$ of milk, then she adds another $100\,\mathrm{ml}$ “for the batter that stays in the bowl”. Today she used $600\,\mathrm{ml}$ of milk. How many pancakes did she make? Try it before you read on.

The answer is $10$: from $600\,\mathrm{ml}$ you subtract $100\,\mathrm{ml}$, which leaves $500\,\mathrm{ml}$, and that is $10$ pancakes at $50\,\mathrm{ml}$ each. In doing so you did two things. First you used the rule (pancakes → milk), then you **reversed** it (milk → pancakes). The puzzle hides one more question: could Grandma have used $120\,\mathrm{ml}$ of milk? No: $120 - 100 = 20$, which is only $0.4$ of a pancake.

Such a rule is called a function. When you know which values are allowed, where the value is zero, whether it increases and whether you can reverse it, you know almost everything about the function, even before you draw the graph.

## Razlaga

**Function.** A function $f$ assigns to every number $x$ from some set **exactly one** number $f(x)$. We write Grandma's rule as $f(x) = 50x + 100$: $x$ is the number of pancakes, $f(x)$ the milk used in ml. The graph of a function is all the points $(x, f(x))$ in the coordinate system.

The **domain** $D_f$ is the set of all $x$ that we may substitute. You already know the restrictions that come from calculation: there must not be a negative number under an even root, and a denominator must not be $0$. So for $\dfrac{1}{x - 2}$ we have $D_f = \mathbb{R} \setminus \{2\}$. With Grandma the restriction comes from real life: $x$ is a natural number.

The **range** $Z_f$ is the set of all values $f(x)$ that the function really takes. The function $f(x) = x^2$ has $D_f = \mathbb{R}$, but $Z_f = [0, \infty)$, because a square is never negative. With Grandma, $600$ is in $Z_f$ but $120$ is not, as you saw in the puzzle.

A **zero** is an $x$ for which $f(x) = 0$. There the graph crosses the $x$-axis. You find the zeros with the equation $f(x) = 0$.

**Increasing and decreasing.** A function is **increasing** on an interval if for any $x_1 < x_2$ from the interval we have $f(x_1) < f(x_2)$: a larger input, a larger value. It is **decreasing** if $f(x_1) > f(x_2)$. The temperature of soup standing on the table decreases with time. Grandma's milk increases with the number of pancakes.

**Symmetry: find the pattern yourself.** Compare the values at $x$ and at $-x$:

| $x$ | $x^2$ | $x^3$ |
|---|---|---|
| $1$ and $-1$ | $1$ and $1$ | $1$ and $-1$ |
| $2$ and $-2$ | $4$ and $4$ | $8$ and $-8$ |
| $3$ and $-3$ | $9$ and $9$ | $27$ and $-27$ |

For $x^2$ the values are equal, for $x^3$ they are opposite. These are two rules that we give names to. A function is **even** if $f(-x) = f(x)$ for every $x \in D_f$; its graph is symmetrical about the $y$-axis. A function is **odd** if $f(-x) = -f(x)$ for every $x \in D_f$; its graph is symmetrical about the origin. Most functions are neither even nor odd, for example $f(x) = x + 1$.

:::premisli
Predict without calculating: is $f(x) = |x|$ even, odd or neither? And what about $f(x) = x^4$?
---
Both are even. $|-x| = |x|$ and $(-x)^4 = x^4$, because an even number of minus signs gives a plus. From the table you can see the general pattern: even powers are even functions, odd powers are odd.
:::

**Injectivity.** In the table, $2$ and $-2$ have the same value $4$ for $x^2$. A function is **injective** if different $x_1 \ne x_2$ always have different values $f(x_1) \ne f(x_2)$. On the graph: every horizontal line crosses the graph at most once. The function $x^3$ is injective, $x^2$ on $\mathbb{R}$ is not. A function that increases (or decreases) on the whole of $D_f$ is always injective.

**Surjectivity and bijectivity.** The notation $f\colon A \to B$ says that the function maps from the set $A = D_f$ to the set $B$ (also called the codomain). All the values of the function lie in $B$, so $Z_f$ is a part of the set $B$. But it is not necessarily the whole set $B$.

- A function $f\colon A \to B$ is **surjective** if $Z_f = B$: every $y \in B$ is the value $f(x)$ for at least one $x \in A$. On the graph: every horizontal line $y = b$ with $b \in B$ crosses the graph at least once.
- A function is **bijective** if it is injective and surjective: every $y \in B$ is the value of exactly one $x \in A$. Every such horizontal line crosses the graph exactly once.

Whether a function is surjective depends on the choice of the set $B$. Grandma's function $f\colon \mathbb{N} \to \mathbb{N}$ is injective but not surjective, because it does not reach the value $120$. The function with the rule $f(x) = x^2$ for different $A$ and $B$:

- $\mathbb{R} \to \mathbb{R}$: not injective, not surjective ($-1$ is not a value), not bijective;
- $\mathbb{R} \to [0, \infty)$: not injective, surjective, not bijective;
- $[0, \infty) \to [0, \infty)$: injective, surjective and bijective.

The function $x^3$ as $\mathbb{R} \to \mathbb{R}$ is bijective. If we take the range $Z_f$ as $B$, every function is surjective. So every injective function is bijective as $f\colon D_f \to Z_f$.

**Composite function.** You can carry out two rules one after the other. First $f$, then $g$ on the result:

$$(g \circ f)(x) = g(f(x))$$

Read “$g$ after $f$”. The order matters: $f$ acts first, even though it stands on the right.

**Inverse function.** In the puzzle you got the pancakes from the milk. Such a reversed function is called the **inverse function** $f^{-1}$: if $f(x) = y$, then $f^{-1}(y) = x$. It exists exactly when $f$ is injective, otherwise you would not know which $x$ to return. The method: write $y = f(x)$, express $x$ and at the end swap the letters $x$ and $y$. For Grandma: $y = 50x + 100$, so $x = \dfrac{y - 100}{50}$, and

$$f^{-1}(x) = \frac{x - 100}{50}$$

The domain and the range swap places: $D_{f^{-1}} = Z_f$ and $Z_{f^{-1}} = D_f$. The graph of $f^{-1}$ is the mirror image of the graph of $f$ in the line $y = x$, because every point $(a, b)$ becomes $(b, a)$.

:::premisli
Why does $f(x) = x^2$ on $\mathbb{R}$ have no inverse function, while on $[0, \infty)$ it does? Which function that you already know is its inverse?
---
On $\mathbb{R}$ you get the value $4$ from $2$ and from $-2$, so $f^{-1}(4)$ is not unique. On $[0, \infty)$ the function increases and is injective. The inverse is $\sqrt{x}$, since a square root is non-negative by definition.
:::

The inverse function of a bijective function $f\colon A \to B$ is $f^{-1}\colon B \to A$, and it is bijective too.

In the simulation below, “Properties of a function and the inverse function”, choose $a(x^2 - 4)$ and then $a \cdot x^3$. Watch for which one the graph of the inverse function appears and how it lies relative to the line $y = x$.

**Expressing an unknown from a formula.** What you do with an inverse function you also do in physics and chemistry: you express another quantity from a formula. Undo the operations that act on the quantity you want in the reverse of the order in which you would calculate with it, and do each one on both sides of the equation.

- Speed $v = \dfrac{s}{t}$: we multiply by $t$ and divide by $v$, so $t = \dfrac{s}{v}$.
- Amount of substance $n = \dfrac{m}{M}$: we multiply by the molar mass $M$, so $m = n \cdot M$.
- Concentration $c = \dfrac{n}{V}$: we multiply by $V$ and divide by $c$, so $V = \dfrac{n}{c}$.
- Kinetic energy $E_k = \dfrac{mv^2}{2}$: we multiply by $2$, divide by $m$ and take the square root, $v = \sqrt{\dfrac{2E_k}{m}}$. We take only the positive root, because $v$ here is the magnitude of the velocity.

If the quantity you want is in the denominator, first multiply by the denominator or take the reciprocal of both sides. If it appears in two terms, take it out as a common factor. A rod with initial length $l_0$ expands on heating to $l = l_0 + \alpha l_0 \Delta T$. We take out $l_0$: $l = l_0(1 + \alpha \Delta T)$, so $l_0 = \dfrac{l}{1 + \alpha \Delta T}$.

## Rešeni primeri

### Example 1 (easier): domain, zero and range

The function $f(x) = \sqrt{x + 4} - 2$ is given. Determine the domain, the zero and the range.

**Podatki:** $f(x) = \sqrt{x + 4} - 2$
**Iščemo:** $D_f$, the zero, $Z_f$

:::formula
Under the square root: $x + 4 \ge 0$. Zero: $f(x) = 0$. A square root is always $\ge 0$.
:::

**Rešitev:**

1. There must not be a negative number under the root: $x + 4 \ge 0$, so $x \ge -4$ and $D_f = [-4, \infty)$.
2. The zero from the equation $\sqrt{x + 4} = 2$; we square: $x + 4 = 4$, so $x = 0$.
3. Check: $f(0) = \sqrt{4} - 2 = 0$.
4. The least value of the root is $0$ (at $x = -4$), so the least value of $f$ is $0 - 2 = -2$; the root then increases without limit.
5. Answer: $D_f = [-4, \infty)$, the zero is $x = 0$, $Z_f = [-2, \infty)$.

### Example 2: even, odd, injective?

Find out whether $f(x) = x^3 - 4x$ and $g(x) = x^2 + 2x$ are even or odd. Is $f$ injective?

**Podatki:** $f(x) = x^3 - 4x$, $g(x) = x^2 + 2x$, $D_f = D_g = \mathbb{R}$
**Iščemo:** whether each one is even or odd, whether $f$ is injective

:::formula
Even: $f(-x) = f(x)$. Odd: $f(-x) = -f(x)$. Injective: $x_1 \ne x_2 \Rightarrow f(x_1) \ne f(x_2)$.
:::

**Rešitev:**

1. We substitute $-x$: $f(-x) = (-x)^3 - 4(-x) = -x^3 + 4x$.
2. This is $-(x^3 - 4x) = -f(x)$, so $f$ is odd.
3. For $g$: $g(-x) = (-x)^2 + 2(-x) = x^2 - 2x$. This is not $g(x)$ and it is not $-g(x) = -x^2 - 2x$.
4. With numbers: $g(1) = 3$, $g(-1) = -1$. The values are neither equal nor opposite, so $g$ is neither even nor odd.
5. Injectivity: $f(0) = 0$ and $f(2) = 8 - 8 = 0$. Two different $x$ give the same value, so $f$ is not injective.
6. Answer: $f$ is odd, but not injective; $g$ is neither even nor odd.

### Example 3 (harder): an American recipe

A biscuit recipe calls for an oven at $350\,^\circ\mathrm{F}$. The conversion from degrees Celsius to degrees Fahrenheit is the function $F(C) = 1.8\,C + 32$. To how many degrees Celsius do you set the oven?

**Podatki:** $F(C) = 1.8\,C + 32$, temperature in the recipe $350\,^\circ\mathrm{F}$
**Iščemo:** the temperature in $^\circ\mathrm{C}$, that is, the inverse function and its value

:::formula
$y = F(C)$, from this we express $C$: we get $F^{-1}$.
:::

**Rešitev:**

1. $F$ is linear and increases, so it is injective and the inverse function exists.
2. From $y = 1.8\,C + 32$ we express $C$: $C = \dfrac{y - 32}{1.8}$. This is the inverse function $F^{-1}$, which turns Fahrenheit back into Celsius.
3. We substitute $y = 350$: $C = \dfrac{350 - 32}{1.8} = \dfrac{318}{1.8} \approx 176.7$.
4. Check: $1.8 \cdot 176.7 + 32 \approx 350$.
5. Answer: you set the oven to approximately $177\,^\circ\mathrm{C}$, in practice to $180\,^\circ\mathrm{C}$.

### Example 4: your turn

For $x$ pancakes Grandma uses $f(x) = 50x + 100$ millilitres of milk. A litre of milk costs $1.20\,€$, so $m$ millilitres cost $g(m) = 0.0012\,m$ euros. How much does the milk for $10$ pancakes cost?

**Podatki:** $f(x) = 50x + 100$ (ml), price of milk $1.20\,€$ per litre, so $g(m) = 0.0012\,m$ (€), $x = 10$
**Iščemo:** $(g \circ f)(10)$

:::formula
$(g \circ f)(x) = g(f(x))$: first $f$, then $g$.
:::

**Rešitev:**

1. First the rule $f$, because it gives us the milk from the pancakes: $f(10) = 50 \cdot 10 + 100 = 600$, so $600\,\mathrm{ml}$.
2. Then $g$ on this result. Calculate it yourself and check:

:::premisli
What is $g(600)$? What is the rule for $(g \circ f)(x)$?
---
$g(600) = 0.0012 \cdot 600 = 0.72$, so the milk costs $0.72\,€$. In general, $(g \circ f)(x) = 0.0012(50x + 100) = 0.06x + 0.12$.
:::

### Example 5: the missing resistor

For two resistors connected in parallel, $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$, where $R$ is the total resistance. An electrician needs a total resistance of $4\,\Omega$ and has a resistor with a resistance of $12\,\Omega$ available. Express $R_2$ from the formula and calculate what resistor must be connected in parallel.

**Podatki:** $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$, $R = 4\,\Omega$, $R_1 = 12\,\Omega$
**Iščemo:** a formula for $R_2$ and the value of $R_2$

:::formula
We do the same operation on both sides of the equation. When there is just one single fraction on each side, we may take the reciprocal of both sides.
:::

**Rešitev:**

1. We move the term $\dfrac{1}{R_1}$ to the left side and write the equation the other way round: $\dfrac{1}{R_2} = \dfrac{1}{R} - \dfrac{1}{R_1}$.
2. We write the right side as a single fraction and get the equation $\dfrac{1}{R_2} = \dfrac{R_1 - R}{R R_1}$.
3. We take the reciprocal of both sides; the quantity expressed is $R_2 = \dfrac{R R_1}{R_1 - R}$.
4. We substitute the data: $R_2 = \dfrac{4 \cdot 12}{12 - 4} = \dfrac{48}{8} = 6$, so $6\,\Omega$.
5. Check: $\dfrac{1}{12} + \dfrac{1}{6} = \dfrac{3}{12} = \dfrac{1}{4}$, the total resistance really is $4\,\Omega$.
6. Answer: $R_2 = \dfrac{R R_1}{R_1 - R}$; a resistor with a resistance of $6\,\Omega$ must be connected in parallel.

## Pogoste napake

- **$f^{-1}$ as a fraction.** The notation $f^{-1}(x)$ is not $\dfrac{1}{f(x)}$. With Grandma, $\dfrac{1}{50x + 100}$ is a meaningless quantity, while the real inverse is $\dfrac{x - 100}{50}$. An inverse function “undoes” $f$; it does not turn a fraction upside down.
- **The wrong order when composing.** $(g \circ f)(x)$ is not $f(g(x))$ and it is not the product $g(x) \cdot f(x)$. The function written on the right acts first, that is, $f$.
- **“It is not even, so it is odd.”** Even and odd are not the only possibilities. For $g(x) = x^2 + 2x$ neither holds. Check both requirements separately.
- **Range = domain.** $D_f$ is the inputs, $Z_f$ the outputs. For $x^2$ you may substitute any number, but you get only non-negative ones.
- **Every function has an inverse.** Only an injective one. For $x^2$ on $\mathbb{R}$ you do not know whether $4$ came from $2$ or from $-2$.
- **Surjectivity without the set $B$.** The question “is $x^2$ surjective” has no answer until you say where the function maps to. As $\mathbb{R} \to \mathbb{R}$ it is not surjective, as $\mathbb{R} \to [0, \infty)$ it is.
- **Taking the reciprocal of each term separately.** From $\dfrac{1}{R_2} = \dfrac{1}{R} - \dfrac{1}{R_1}$ it does not follow that $R_2 = R - R_1$ (wrong). The reciprocal of a difference is not the difference of the reciprocals: for $R = 4$ and $R_1 = 12$ you would even get a negative resistance. First write the right side as a single fraction, and only then take its reciprocal.

## Povzetek

- A **function** $f$ assigns to every $x \in D_f$ exactly one value $f(x)$.
- The **range** $Z_f$ is all the values that are reached.
- **Conditions for $D_f$**: an expression under a root of even degree $\ge 0$, a denominator $\ne 0$.
- A **zero** is a solution of the equation $f(x) = 0$; there the graph crosses the $x$-axis.
- **Increasing**: from $x_1 < x_2$ it follows that $f(x_1) < f(x_2)$.
- **Decreasing**: from $x_1 < x_2$ it follows that $f(x_1) > f(x_2)$.

- **Even**: $f(-x) = f(x)$, symmetrical about the $y$-axis.
- **Odd**: $f(-x) = -f(x)$, symmetrical about the origin.
- Most functions are neither even nor odd.

- **Injective**: different $x$ give different values; a horizontal line crosses the graph at most once.
- **Surjective** $f\colon A \to B$: $Z_f = B$.
- **Bijective**: injective and surjective; every $y \in B$ is the value of exactly one $x$.

**Composite function** (first $f$):

$$(g \circ f)(x) = g(f(x))$$

- The **inverse function** $f^{-1}$ exists exactly for an injective $f$.
- You get it from $y = f(x)$ by expressing $x$; $D_{f^{-1}} = Z_f$.
- The graph of $f^{-1}$ is the graph of $f$ reflected in $y = x$.
- You express a quantity from a formula as with $f^{-1}$: you undo the operations in reverse order, each one on both sides.

## Ponovitev

**Formule**
- even: $f(-x) = f(x)$; odd: $f(-x) = -f(x)$ (learn by heart)
- increasing: $x_1 < x_2 \Rightarrow f(x_1) < f(x_2)$ (learn by heart)
- $(g \circ f)(x) = g(f(x))$, first $f$ (learn by heart)
- $f^{-1}$ exists only for an injective $f$; $D_{f^{-1}} = Z_f$ (learn by heart)
- surjective $f\colon A \to B$: $Z_f = B$ (learn by heart)

**Postopek**
1. Determine $D_f$: denominator $\neq 0$, under an even root $\ge 0$.
2. Zeros: solve $f(x) = 0$.
3. Even or odd: calculate $f(-x)$ and compare it with $f(x)$ and $-f(x)$.
4. Inverse: in $y = f(x)$ express $x$, then swap $x$ and $y$.
5. Check: $D_{f^{-1}} = Z_f$, graph reflected in $y = x$.

**Pazi na**
- $f^{-1}(x)$ is not $\dfrac{1}{f(x)}$ but the function that undoes $f$.
- $(g \circ f)(x)$ is not $f(g(x))$: the function on the right, $f$, acts first.
- If a function is not even, it is not necessarily odd: for $x^2 + 2x$ neither holds, so check both requirements.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

The function $f(x) = x^4 - 2x^2 + 3$ is given. Find out whether $f$ is even, odd or neither even nor odd, and whether it is injective on $\mathbb{R}$. Justify both answers.

**Rešitev:**

1. $D_f = \mathbb{R}$, so for every $x$ in $D_f$, $-x$ is there too. We calculate $f(-x) = (-x)^4 - 2(-x)^2 + 3 = x^4 - 2x^2 + 3 = f(x)$.
2. Because $f(-x) = f(x)$ for every $x \in \mathbb{R}$, $f$ is even. It is not odd, since $f(-1) = 2$, $-f(1) = -2$.
3. Injectivity: $f(1) = 1 - 2 + 3 = 2$ and $f(-1) = 2$. Different $x$ have the same value, so $f$ is not injective.
4. Answer: $f$ is even and is not injective on $\mathbb{R}$.

**Točkovanje:** 1 mark for calculating $f(-x) = f(x)$, 1 mark for the conclusion that $f$ is even, 1 mark for the example $f(-1) = f(1)$ and the conclusion that $f$ is not injective.

### Task 2: shorter structured question, 7 marks, Paper 1 (no calculator)

The functions $f(x) = 2x - 3$ and $g(x) = x^2 + 1$ are given, both defined on $\mathbb{R}$.

a) Calculate $(g \circ f)(1)$ and $(f \circ g)(1)$. (2 marks)
b) Write the rule $(g \circ f)(x)$ in expanded form and solve the equation $(g \circ f)(x) = 10$. (2 marks)
c) Explain why the function $g \circ f$ has no inverse function on $\mathbb{R}$. (1 mark)
d) Write the rule of the inverse function $f^{-1}$ and show that $f^{-1}(f(x)) = x$ for every real $x$. (2 marks)

**Rešitev:**

1. a) $f(1) = 2 - 3 = -1$, so $(g \circ f)(1) = g(-1) = 1 + 1 = 2$.
2. a) $g(1) = 2$, so $(f \circ g)(1) = f(2) = 4 - 3 = 1$. The values are different; the order of composition matters.
3. b) $(g \circ f)(x) = g(2x - 3) = (2x - 3)^2 + 1 = 4x^2 - 12x + 10$.
4. b) From $4x^2 - 12x + 10 = 10$ it follows that $4x^2 - 12x = 0$, so $4x(x - 3) = 0$ and $x = 0$ or $x = 3$.
5. c) By b), $(g \circ f)(0) = (g \circ f)(3) = 10$. Different $x$ give the same value, so $g \circ f$ is not injective and has no inverse function.
6. d) $f$ is linear with a positive gradient, so it increases and is injective. From $y = 2x - 3$ we express $x = \dfrac{y + 3}{2}$ and swap the letters: $f^{-1}(x) = \dfrac{x + 3}{2}$.
7. d) $f^{-1}(f(x)) = \dfrac{(2x - 3) + 3}{2} = \dfrac{2x}{2} = x$.
8. Answer: $(g \circ f)(1) = 2$, $(f \circ g)(1) = 1$; $(g \circ f)(x) = 4x^2 - 12x + 10$, the solutions of the equation are $0$ and $3$; $g \circ f$ is not injective; $f^{-1}(x) = \dfrac{x + 3}{2}$.

**Točkovanje:** a) 1 mark for $(g \circ f)(1) = 2$, 1 mark for $(f \circ g)(1) = 1$; b) 1 mark for the rule $4x^2 - 12x + 10$, 1 mark for the solutions $0$ and $3$; c) 1 mark for a justification with two different $x$ that have the same value; d) 1 mark for $f^{-1}(x) = \dfrac{x + 3}{2}$, 1 mark for verifying $f^{-1}(f(x)) = x$.

### Oral question 1

:::premisli
When is a function injective, and how do we recognise injectivity on its graph?
---
A function $f$ is injective if different inputs $x_1 \ne x_2$ from $D_f$ always have different values $f(x_1) \ne f(x_2)$. On the graph this means that every horizontal line crosses the graph at most once. A function that increases on its whole domain, or decreases on its whole domain, is always injective. The function $x^2$ on $\mathbb{R}$ is not injective, because $(-2)^2 = 2^2$.
:::

### Oral question 2

:::premisli
Under what condition does a function have an inverse function, and how is the graph of the inverse function related to the graph of the original function?
---
A function $f$ has an inverse function $f^{-1}$ exactly when it is injective. The inverse function assigns to every value $y = f(x)$ the original $x$, so $f^{-1}(f(x)) = x$. The domain and the range swap places: $D_{f^{-1}} = Z_f$ and $Z_{f^{-1}} = D_f$. Every point $(a, b)$ of the graph of $f$ goes to the point $(b, a)$, so the graph of $f^{-1}$ is the mirror image of the graph of $f$ in the line $y = x$.
:::

### Oral question 3

:::premisli
What is the composite function $g \circ f$? Use an example to show that the order of composition matters.
---
The composite function $g \circ f$ has the rule $(g \circ f)(x) = g(f(x))$: first $f$ acts, then $g$ acts on its result. For $f(x) = x + 1$ and $g(x) = x^2$ we have $(g \circ f)(x) = (x + 1)^2$, $(f \circ g)(x) = x^2 + 1$. For $x = 1$ the first value is $4$ and the second is $2$. So the functions $g \circ f$ and $f \circ g$ are not equal in general.
:::

## Drugače: Korak za korakom s številkami

Take $f(x) = 2x - 6$ and check all the properties with numbers.

1. **Inputs.** You can substitute any number, as there is no root and no fraction: $D_f = \mathbb{R}$.
2. **Zero.** $2x - 6 = 0$ gives $x = 3$. Check: $f(3) = 6 - 6 = 0$.
3. **Increasing.** $f(1) = -4$, $f(2) = -2$, $f(5) = 4$: a larger $x$, a larger value; the function increases.
4. **Even or odd.** $f(1) = -4$ and $f(-1) = -8$: the values are neither equal nor opposite, so it is neither even nor odd.
5. **Inverse.** Because it increases, it is injective. From $y = 2x - 6$ you get $x = \dfrac{y + 6}{2}$, so $f^{-1}(x) = \dfrac{x + 6}{2}$.
6. **Checking the inverse.** $f(5) = 4$ and $f^{-1}(4) = \dfrac{10}{2} = 5$. The original value has come back.
7. **Graph of the inverse.** For every point of the graph of $f$ you swap the coordinates: $(5, 4)$ becomes $(4, 5)$, and the zero $(3, 0)$ becomes $(0, 3)$. You draw a line through the two points you get; this is the graph of $f^{-1}$.

:::risba graf
opis: The graphs of the function f(x) = 2x − 6 (solid line) and its inverse function (x + 6)/2 (dashed orange line), and the grey dashed line y = x. The point (5, 4) on the graph of f and the point (4, 5) on the graph of the inverse function are mirror images in the line y = x; so are the points (3, 0) and (0, 3). The graphs cross on the line y = x at the point (6, 6).
x: -2 .. 8 | 1 | x
y: -2 .. 8 | 1 | y
f: x | siva črtkano
f: 2*x - 6 | modra debelo
f: (x + 6)/2 | oranžna črtkano
točka: 5; 4 | (5, 4) | desno | modra
točka: 4; 5 | (4, 5) | nad levo | oranžna
točka: 3; 0 | (3, 0) | pod desno | modra
točka: 0; 3 | (0, 3) | nad desno | oranžna
podnapis: Solid line: f(x) = 2x − 6. Dashed orange: the inverse function. Grey dashed: the line y = x, in which the graphs are mirror images of each other.
:::

## Drugače: Kot zgodba

There are two machines in the kitchen. The first, the mill $f$, grinds a handful of grain into exactly one cup of flour. It never gives two different cups from the same handful; that is the condition for the machine to be a function. The list of everything that may go into the mill is its domain. It does not accept stones. Everything that can come out is the range.

The second machine, the scales $g$, takes a cup of flour and displays its mass. If we carry the cup from the mill straight to the scales, the machines are composed into $g \circ f$: first the mill, then the scales. The other way round does not work; scales do not grind grain.

One day the cook gets only a cup of flour and asks: “How much grain was there?” The question can be answered only if the mill always grinds different cups from different handfuls. Then the machine is injective and has a reverse machine $f^{-1}$, which returns the original.

## Preveri se

? Which statement is true?
- Every function that is not even is odd.
~ Most functions are neither even nor odd, for example $x + 1$: $f(-1) = 0$, $f(1) = 2$.
- The range is all the numbers that we may substitute into the function.
~ That is the domain. The range is the outputs, the values $f(x)$.
+ A function has an inverse function exactly when it is injective.
- Every odd function has an inverse function.
~ The odd function $x^3 - 4x$ has the zeros $-2$, $0$ and $2$, so it is not injective and has no inverse.
> Only an injective function reaches each value at most once, so $f^{-1}$ knows which $x$ to return.

? Let $f(x) = 2x - 1$ and $g(x) = x^2$. What is $(g \circ f)(3)$?
- $17$
~ This is $f(g(3)) = f(9)$. In $g \circ f$, $f$ acts first.
+ $25$
- $45$
~ This is the product $g(3) \cdot f(3) = 9 \cdot 5$. The small circle means carrying out one after the other, not multiplying.
> $f(3) = 5$, then $g(5) = 25$.

? Jan was looking for the inverse function of $f(x) = 3x + 6$. He wrote: (1) $y = 3x + 6$; (2) $x = \dfrac{y - 6}{3}$; (3) $f^{-1}(x) = \dfrac{x}{3} - 6$. Where is the mistake?
- In step (1), because he should have written $\dfrac{1}{3x + 6}$.
~ The inverse function is not the reciprocal. $\dfrac{1}{f(x)}$ does not return the original $x$.
- In step (2), because he should have added the six.
~ When $6$ is added on the right, we subtract it on the other side. Step (2) is correct.
+ In step (3), because $\dfrac{x - 6}{3} = \dfrac{x}{3} - 2$.
> You must divide both terms by $3$. Check: $f(1) = 9$ and the correct $f^{-1}(9) = 3 - 2 = 1$.

? Compare $f(x) = x^2$ and $g(x) = x^3$ on $\mathbb{R}$. Which is true?
- Both are injective, because both increase for $x > 0$.
~ Injectivity must hold on the whole of $\mathbb{R}$, but $x^2$ decreases for $x < 0$: $(-2)^2 = 2^2$.
- Only $f$ is injective, because it is even.
~ An even function has $f(-x) = f(x)$, which means precisely two different $x$ with the same value.
+ Only $g$ is injective, so only $g$ has an inverse function on $\mathbb{R}$.
> $x^3$ increases on the whole of $\mathbb{R}$ and is injective; its inverse is $\sqrt[3]{x}$. For $x^2$ we have $f(-2) = f(2) = 4$.

? After cooking, soup on the table cools all the time. The temperature is a function of time $T(t)$. Can you tell uniquely from a measured temperature of $40\,^\circ\mathrm{C}$ how long the soup has been standing?
- No, because the temperature changes with time.
~ Changing is not a problem. What matters is whether it reaches the same temperature more than once.
+ Yes, because $T$ decreases, it is injective and has an inverse function.
- Yes, because every function of time is injective.
~ The temperature of an oven that switches on and off reaches the same value several times.
> A function that decreases all the time reaches each value only once. $T^{-1}(40)$ is the time we are looking for.

? Which of the functions $f\colon \mathbb{R} \to \mathbb{R}$ is bijective?
- $f(x) = x^2 + 1$
~ It is not injective, because $f(-1) = f(1) = 2$, and it is not surjective, because it does not reach values below $1$.
- $f(x) = |x|$
~ Because $|-3| = |3|$, it is not injective; it does not reach negative values, so it is not surjective.
+ $f(x) = x^3 + 1$
- $f(x) = 5$
~ A constant reaches only the value $5$, so it is not surjective; it assigns the same value to all $x$, so it is not injective.
> $x^3 + 1$ increases on the whole of $\mathbb{R}$, so it is injective. Every $y$ is the value at $x = \sqrt[3]{y - 1}$, so it is surjective.

? (no calculator) A body with mass $8\,\mathrm{kg}$ has kinetic energy $100\,\mathrm{J}$. Express $v$ from $E_k = \dfrac{mv^2}{2}$ and calculate the speed.
= 5 m/s | 0
~ 25 | This is $v^2$. At the end you still have to take the square root.
~ 3.54 | You forgot to multiply by $2$: $v = \sqrt{\dfrac{2E_k}{m}}$, not $\sqrt{\dfrac{E_k}{m}}$.
> $v = \sqrt{\dfrac{2E_k}{m}} = \sqrt{\dfrac{200}{8}} = \sqrt{25} = 5\,\mathrm{m/s}$.

? (no calculator) When heated by $\Delta T = 50\,\mathrm{K}$ a steel rod expands to $l = 2.0012\,\mathrm{m}$. The coefficient of linear expansion is $\alpha = 1.2 \cdot 10^{-5}\,\mathrm{K^{-1}}$. How long was the rod before heating?
= 2 m | 0
~ 2.0006 | From $l$ you subtracted only $\alpha \Delta T$. The increase in length is $\alpha l_0 \Delta T$, so take out $l_0$: $l = l_0(1 + \alpha \Delta T)$.
~ 3335.33 | When taking out the common factor you lost the $1$: $l_0 + \alpha l_0 \Delta T = l_0(1 + \alpha \Delta T)$, not $l_0 \cdot \alpha \Delta T$.
> $\alpha \Delta T = 1.2 \cdot 10^{-5} \cdot 50 = 0.0006$, so $l_0 = \dfrac{l}{1 + \alpha \Delta T} = \dfrac{2.0012}{1.0006} = 2\,\mathrm{m}$.

<<RACUN
enako: (-x)^4-2*(-x)^2+3 | x^4-2*x^2+3
vrednost: 1^4-2*1^2+3 | 2
vrednost: (-1)^4-2*(-1)^2+3 | 2
vrednost: (2*1-3)^2+1 | 2
vrednost: 2*(1^2+1)-3 | 1
enako: (2*x-3)^2+1 | 4*x^2-12*x+10
resi: 4*x^2-12*x+10=10 | x | 0, 3
enako: 2*((x+3)/2)-3 | x
enako: ((2*x-3)+3)/2 | x
vrednost: (1+1)^2 | 4
vrednost: 1^2+1 | 2
enako: 1/(1/R-1/R1) | R*R1/(R1-R)
vrednost: 4*12/(12-4) | 6
vrednost: 1/12+1/6 | 1/4
vrednost: sqrt(2*100/8) | 5
resi: 100=8*v^2/2 | v | -5, 5
enako: l0+a*l0*d | l0*(1+a*d)
enako: (l/(1+a*d))*(1+a*d) | l
vrednost: 1.2*10^(-5)*50 | 0.0006
vrednost: 2.0012/(1+0.0006) | 2
vrednost: 2.0012-0.0006 | 2.0006
vrednost: 2.0012/0.0006 | 3335.33
>>

:::simboli
f | function (a rule that assigns exactly one value to every $x$) | | | with Grandma $f(x) = 50x + 100$ (pancakes → milk)
x | independent variable (input) | | | with Grandma the number of pancakes
g | second function | | | in Example 4 the price of the milk, $g(m) = 0.0012\,m$
m | in Example 4 the volume of milk (ml), in the physics and chemistry formulas the mass (kg or g) | | |
A | domain in the notation $f\colon A \to B$ | | |
B | set to which the function maps (codomain) | | | surjective: $Z_f = B$
R | total resistance of resistors connected in parallel | \frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2} | \Omega
R_1, R_2 | resistances of the individual resistors | R_2 = \frac{R R_1}{R_1 - R} | \Omega
E_k | kinetic energy | E_k = \frac{mv^2}{2} | J
v | speed | v = \frac{s}{t} | m/s
s | distance travelled | | m
t | time | | s
n | amount of substance | n = \frac{m}{M} | mol
M | molar mass | | g/mol
c | concentration | c = \frac{n}{V} | mol/L
V | volume of the solution | V = \frac{n}{c} | L
l | length of the heated rod | l = l_0(1 + \alpha \Delta T) | m
l_0 | initial length of the rod | l_0 = \frac{l}{1 + \alpha \Delta T} | m
\alpha | coefficient of linear expansion | | 1/K
\Delta T | change in temperature of the rod | | K
y | value of the function | y = f(x) |
F | temperature in degrees Fahrenheit | F = 1.8\,C + 32 | ^\circ\mathrm{F}
C | temperature in degrees Celsius | C = \frac{F - 32}{1.8} | ^\circ\mathrm{C}
D_f | domain of the function $f$ | |
Z_f | range of the function $f$ | |
x_1, x_2 | two inputs from the domain | |
T | temperature of the soup as a function of time $t$ (quiz) | | ^\circ\mathrm{C}
:::
