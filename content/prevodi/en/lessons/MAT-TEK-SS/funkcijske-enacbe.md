---
izvirnik: 2064fcaa3a4f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

What do a spoonful of syrup and a heartbeat have in common?

A nurse measures out syrup for a child: first $5\,\mathrm{mL}$, then another $10\,\mathrm{mL}$. The child has received exactly as much of the active ingredient as if it had drunk $15\,\mathrm{mL}$ at once. If $5\,\mathrm{mL}$ contains $120\,\mathrm{mg}$ of the active ingredient, $15\,\mathrm{mL}$ contains three times as much, $360\,\mathrm{mg}$.

A doctor counts heartbeats at rest. The beats in the first $10$ minutes and the beats in the next $5$ minutes together give exactly the beats in $15$ minutes.

Two very different situations, one single property. If $f(x)$ denotes how much we “get” for the quantity $x$ (milligrams for millilitres, beats for minutes), then in both of them

$$f(x + y) = f(x) + f(y)$$

This is a **functional equation**: the unknown in it is not a number but a whole function $f$. In competitions it is often worded “Find all functions $f$ for which …”. The question of this lesson: does this property alone force $f$ to be of the form $f(x) = cx$? And how do we solve such equations when they are more complicated?

## Razlaga

**First, one example all the way through.** The notation $f\colon \mathbb{R} \to \mathbb{R}$ means that $f$ assigns a real number to every real number. We are looking for all such $f$ for which the equation $f(x + y) = f(x) + f(y)$ holds for **all** real $x$ and $y$. Let $c = f(1)$. Because the equation holds for all pairs, we may put whatever is useful to us in place of $x$ and $y$. Every such choice is called a **substitution**.

*Step 1.* We substitute $x = y = 0$. We get $f(0) = f(0) + f(0)$, so $f(0) = 0$.

:::premisli
Can $f(x) = x + 1$ be a solution of this equation? Decide without calculating $f(x + y)$.
---
No. Every solution must have $f(0) = 0$, but this function has $f(0) = 1$. A single special value already rules out a whole family of candidates.
:::

*Step 2.* We substitute $y = x$: $f(2x) = 2f(x)$. Then $y = 2x$: $f(3x) = f(x) + f(2x) = 3f(x)$. We continue in this way and get $f(nx) = n f(x)$ for every natural number $n$. For $x = 1$ this gives $f(n) = nc$.

*Step 3.* We substitute $y = -x$: $f(0) = f(x) + f(-x)$. Because $f(0) = 0$, we have $f(-x) = -f(x)$. So also $f(-n) = -nc$.

*Step 4.* Fractions. From step 2 with $x = \frac{1}{q}$ and $n = q$ we get $f(1) = q \cdot f\!\left(\frac{1}{q}\right)$, so $f\!\left(\frac{1}{q}\right) = \frac{c}{q}$. Step 2 once more: $f\!\left(\frac{p}{q}\right) = p \cdot \frac{c}{q}$.

An overview of the steps:

| we substitute | conclusion |
|---|---|
| $x = y = 0$ | $f(0) = 0$ |
| $y = x$, … | $f(n) = nc$ |
| $y = -x$ | $f(-x) = -f(x)$ |
| the fraction $\frac{1}{q}$ | $f(\frac{p}{q}) = \frac{p}{q} c$ |

For the syrup with $c = 24\,\mathrm{mg/mL}$ this gives $f(5) = 120$ and $f(2.5) = 60$. The equation also holds for negative numbers, where they no longer have a meaning for the syrup, so $f(-5) = -120$.

So on all rational numbers $f(x) = cx$. At these points the graph is a straight line through the origin.

**In general: substitutions.** From one example we can see a pattern. Every substitution gives a new equation that holds for all the remaining variables. The most common choices:

- zeros and ones: $x = 0$, $y = 0$, $x = y = 0$, $x = 1$;
- equal or opposite variables: $y = x$, $y = -x$;
- a replacement that brings the pair back: $x \to 1 - x$ or $x \to -x$; this gives a system of two equations for $f(x)$ and $f(1 - x)$ (or $f(-x)$);
- a choice that makes the argument zero: if $f(x - f(y))$ appears, we substitute $x = f(y)$.

**Injectivity.** A function $f$ is **injective** if $a = b$ follows from $f(a) = f(b)$. In other words: different inputs give different outputs. The function $f(x) = x^2$ is not injective, because $f(-2) = f(2)$.

We prove injectivity by assuming $f(a) = f(b)$ and deriving $a = b$ from the equation. What helps is a place in the equation where the variable also stands alone, outside $f$. An example: let $f(f(x)) = x + 5$ (an equation). From $f(a) = f(b)$ it follows that $f(f(a)) = f(f(b))$, so $a + 5 = b + 5$ and $a = b$.

We use it when we arrive at $f(A) = f(B)$: we may “cancel” $f$ and get $A = B$. For a function that is not injective this step is not allowed.

:::premisli
For $f$ we have $f(x)^3 = x$ for all real $x$ (an equation). Is $f$ injective? Why?
---
Yes. From $f(a) = f(b)$ it follows that $f(a)^3 = f(b)^3$, and this is $a = b$. Whenever $x$ can be expressed in terms of $f(x)$, $f$ is injective.
:::

**Cauchy's equation.** The equation $f(x + y) = f(x) + f(y)$ is called **Cauchy's equation**. The first example proved the first part of this theorem:

- If the domain of $f$ is $\mathbb{Q}$, then $f(x) = cx$ and $c = f(1)$.
- On $\mathbb{R}$ this is true if $f$ satisfies one more condition: it is continuous, or monotonic, or bounded on some interval.

Without such a condition there are also very unusual solutions whose graph is scattered all over the plane. In a competition the condition is therefore always given, or else it has to be proved.

**Checking.** Everything we derive with substitutions is a *necessary* condition: if $f$ is a solution, it must have this form. Whether a candidate really is a solution is only shown by a check in the original equation.

In the simulation below (Testing candidates for functional equations) choose the equation $f(x + y) = f(x) + f(y)$ and, one after another, the candidates $2x$, $x^2$ and $x + 1$. Notice that only $2x$ passes the test; for $x + 1$ the simulation finds a counterexample at once.

## Rešeni primeri

### Example 1: a replacement that brings the pair back

Find all functions $f\colon \mathbb{R} \to \mathbb{R}$ for which $f(x) + 2f(1 - x) = x^2$ holds for all real $x$. What is $f(3)$?

**Podatki:** the equation $f(x) + 2f(1 - x) = x^2$ for all $x \in \mathbb{R}$
**Iščemo:** all functions $f$ and the value $f(3)$

:::formula
The replacement $x \to 1 - x$ gives a second equation; from the system of two equations we express $f(x)$.
:::

**Rešitev:**

1. We put $1 - x$ in place of $x$. Because $1 - (1 - x) = x$, we get $f(1 - x) + 2f(x) = (1 - x)^2$.
2. Let $A = f(x)$ and $B = f(1 - x)$. We have the system $A + 2B = x^2$ and $2A + B = (1 - x)^2$.
3. We multiply the second equation by $2$ and subtract the first: $3A = 2(1 - x)^2 - x^2$, so $f(x) = \frac{x^2 - 4x + 2}{3}$.
4. Check: $f(1 - x) = \frac{x^2 + 2x - 1}{3}$, so $f(x) + 2f(1 - x) = \frac{3x^2}{3} = x^2$. The solution is correct.
5. $f(3) = \frac{9 - 12 + 2}{3} = -\frac{1}{3}$.

Answer: the only solution is $f(x) = \frac{x^2 - 4x + 2}{3}$, so $f(3) = -\frac{1}{3}$.

### Example 2: we make the argument zero

Find all $f\colon \mathbb{R} \to \mathbb{R}$ for which $f(x - f(y)) = 1 - x - y$ holds for all real $x$, $y$.

**Podatki:** the equation $f(x - f(y)) = 1 - x - y$ for all $x, y \in \mathbb{R}$
**Iščemo:** all functions $f$

:::formula
The substitution $x = f(y)$, so that the argument on the left is equal to $0$; then a check of the candidate.
:::

**Rešitev:**

1. We substitute $x = f(y)$: the left-hand side is $f(0)$, the right-hand side $1 - f(y) - y$.
2. We express $f(y)$: $f(y) = 1 - f(0) - y$. So with $a = 1 - f(0)$ we have $f(y) = a - y$; only the constant $a$ is still unknown.
3. We put the candidate into the original equation, because step 2 gives only a necessary condition. The left-hand side is $f(x - a + y) = a - x + a - y = 2a - x - y$.
4. We compare with $1 - x - y$: $2a = 1$, so $a = \frac{1}{2}$.

Answer: the only solution is $f(x) = \frac{1}{2} - x$.

### Example 3: first injectivity, then Cauchy

Find all continuous functions $f\colon \mathbb{R} \to \mathbb{R}$ for which $f(f(x) + f(y)) = x + y + 2$ holds for all real $x$, $y$.

**Podatki:** the equation $f(f(x) + f(y)) = x + y + 2$ for all $x, y \in \mathbb{R}$; $f$ is continuous
**Iščemo:** all functions $f$

:::formula
Injectivity: from $f(A) = f(B)$ it follows that $A = B$. Cauchy: a continuous solution of the equation $g(x + y) = g(x) + g(y)$ is $g(x) = kx$.
:::

**Rešitev:**

1. *Injectivity.* Let $f(a) = f(b)$. We substitute $x = a$, then $x = b$, with the same $y$. Because $f(a) = f(b)$, the left-hand side is the same both times, so $a + y + 2 = b + y + 2$ and $a = b$.
2. *Two pairs with the same sum.* The right-hand side depends only on $x + y$. The pair $(x, y)$ and the pair $(x + y, 0)$ have the same sum, so $f(f(x) + f(y)) = f(f(x + y) + f(0))$.
3. Because of injectivity we cancel $f$: $f(x) + f(y) = f(x + y) + f(0)$.
4. *Cauchy.* Let $c = f(0)$ and $g(x) = f(x) - c$. From step 3 we get $g(x + y) = g(x) + g(y)$. The function $g$ is continuous, so $g(x) = kx$ and $f(x) = kx + c$.
5. *The check determines $k$ and $c$.* We have $f(x) + f(y) = k(x + y) + 2c$, so the left-hand side is $k^2(x + y) + 2kc + c$. It must be $x + y + 2$, so $k^2 = 1$ and $2kc + c = 2$.
6. For $k = 1$ we have $3c = 2$, $c = \frac{2}{3}$. For $k = -1$ we have $-c = 2$, $c = -2$.

Answer: there are two solutions, $f(x) = x + \frac{2}{3}$ and $f(x) = -x - 2$.

### Example 4: your turn

The kidneys filter the same amount of blood plasma every minute. Let $f(t)$ be the volume of plasma filtered in $t$ minutes. We have $f(s + t) = f(s) + f(t)$ for all $s, t \ge 0$, the function $f$ is increasing, and $500\,\mathrm{mL}$ is filtered in $4$ minutes. How long does it take to filter $180\,\mathrm{L}$ of plasma?

**Podatki:** $f(s + t) = f(s) + f(t)$; $f$ increasing; $f(4\,\mathrm{min}) = 500\,\mathrm{mL}$; $V = 180\,\mathrm{L}$
**Iščemo:** the time $t$ for which $f(t) = V$

:::formula
Cauchy with monotonicity: $f(t) = kt$, then $t = \frac{V}{k}$.
:::

**Rešitev:**

1. The equation is Cauchy's and $f$ is monotonic, so $f(t) = kt$.
2. We convert: $180\,\mathrm{L} = 180\,000\,\mathrm{mL}$.
3. Calculate $k$ and then $t$.

:::premisli
What is $k$, and how long does it take to filter $180\,\mathrm{L}$?
---
$k = \frac{500\,\mathrm{mL}}{4\,\mathrm{min}} = 125\,\mathrm{mL/min}$. Then $t = \frac{180\,000\,\mathrm{mL}}{125\,\mathrm{mL/min}} = 1440\,\mathrm{min} = 24\,\mathrm{h}$. In one day the kidneys filter about $180\,\mathrm{L}$ of plasma.
:::

## Pogoste napake

- **Guessing instead of solving.** “The function $f(x) = x$ works, so this is the solution of the problem.” The problem asks for *all* solutions. Example 3 has two, and you would not find the second by guessing. A guess is a good start, but a proof must show that there are no others.
- **No check.** “I have derived $f(y) = a - y$, done.” Substitutions give only necessary conditions. In Example 2 only the check determines $a = \frac{1}{2}$; without it you would list infinitely many functions, of which one is right.
- **Cancelling $f$ without injectivity.** From $f(A) = f(B)$ you may not simply conclude $A = B$. For $f(x) = x^2$ we have $f(-3) = f(3)$, but $-3 \ne 3$. First prove that $f$ is injective.
- **Cauchy on $\mathbb{R}$ without a condition.** “We have $f(x + y) = f(x) + f(y)$, so $f(x) = cx$.” On $\mathbb{Q}$ this is true, but on $\mathbb{R}$ only with an additional condition (continuity, monotonicity, boundedness on an interval). Always state it in your solution.
- **Values outside the domain.** If the domain of $f$ is the positive real numbers, the substitution $x = 0$ or $y = -x$ is not allowed. Substitute only numbers for which the equation holds.

## Povzetek

- A functional equation holds for all allowed values of the variables; every substitution ($0$, $1$, $y = x$, $y = -x$, $x \to 1 - x$, $x = f(y)$) gives a new equation.
- A replacement that brings the pair back gives a system of two equations for $f(x)$ and its partner.
- $f$ is injective if $a = b$ follows from $f(a) = f(b)$; proof: assume $f(a) = f(b)$ and substitute into the equation. Only then may you cancel $f$.
- Cauchy's equation $f(x + y) = f(x) + f(y)$: on $\mathbb{Q}$ we have $f(x) = cx$, on $\mathbb{R}$ only with continuity, monotonicity or boundedness on an interval.
- The derivation gives necessary conditions; always do a check in the original equation.

## Drugače: Z analogijo

Solving a functional equation is like making a diagnosis. The patient is the unknown function $f$, and the equation is a description of how it behaves in all circumstances.

- Every substitution is a test. Substituting $x = y = 0$ is like taking a temperature: quick, cheap, and it often rules out many possibilities (“$f(0) = 0$, so $x + 1$ is out”).
- Injectivity is like establishing that a fingerprint is unique: when two prints match, it is the same person. Without establishing this, the conclusion “same print, same person” is not allowed.
- Cauchy's theorem is like a known syndrome: once you recognise the pattern $g(x + y) = g(x) + g(y)$ and check the additional condition, you already know how it ends.
- The check is the follow-up appointment: you discard a diagnosis that does not fit all the symptoms.

## Drugače: Bolj natančno

Why is monotonicity enough for Cauchy's equation on $\mathbb{R}$? Let $f$ be increasing and $f(x) = cx$ on all rational numbers. Then $c = f(1) \ge f(0) = 0$. Take a real $x$ and rational numbers $r < x < s$. From monotonicity it follows that $cr = f(r) \le f(x) \le f(s) = cs$. Because we can choose $r$ and $s$ arbitrarily close to $x$, $cr$ and $cs$ come arbitrarily close to $cx$, so $f(x) = cx$.

Without a condition unusual solutions really do exist. We can think of the real numbers as an infinite-dimensional space over $\mathbb{Q}$; on each “axis” of this space $f$ can multiply by a different factor. Such an $f$ is additive but not of the form $cx$. Its existence rests on the axiom of choice, so we cannot write it with a formula. For competitions remember: the condition (continuity, monotonicity, boundedness on an interval, or $f(x) \ge 0$ for $x \ge 0$) is the key that you have to find or prove.

## Preveri se

? We give a medicine in different doses. The function $f$ assigns to the dose $x$ the highest concentration in the blood. What does it mean that $f$ is injective?
+ Two different doses give two different highest concentrations.
- Every concentration can be reached with some dose.
~ That is surjectivity: every output is reached. Injectivity says that the outputs of two different inputs do not coincide.
- A double dose gives a double concentration.
~ That is the property $f(2x) = 2f(x)$, which comes from additivity. A function that is not proportional can also be injective.
- At the dose $0$ the concentration is $0$.
~ That is $f(0) = 0$, one special value. Injectivity compares all pairs of inputs.
> Injectivity: from $f(a) = f(b)$ it follows that $a = b$. If you know the output, the input is uniquely determined.

? Put in order the steps of the proof that every solution of Cauchy's equation on $\mathbb{Q}$ is of the form $f(x) = cx$, where $c = f(1)$.
1. $x = y = 0$ gives $f(0) = 0$.
2. $y = x$, $y = 2x$, … give $f(n) = nc$ for natural $n$.
3. $y = -x$ gives $f(-n) = -nc$.
4. From $f(1) = q \cdot f(\frac{1}{q})$ it follows that $f(\frac{p}{q}) = \frac{p}{q} c$.
5. Check: $f(x) = cx$ really solves the equation.
> Each step uses an earlier one: $f(-n) = -f(n)$ needs $f(0) = 0$ and $f(n) = nc$, and the fractions need $f(nx) = nf(x)$. The check comes at the end.

? What happens if for Cauchy's equation on $\mathbb{R}$ we leave out the condition of continuity (and all similar conditions)?
- Nothing: the solutions are still only $f(x) = cx$.
~ On $\mathbb{Q}$ this is true, but on $\mathbb{R}$ without a condition there are also discontinuous additive functions.
+ On the rational numbers it is still $f(x) = cx$, but on the real numbers there are also unusual solutions.
- All the functions $f(x) = kx + n$ also become solutions.
~ From $x = y = 0$ it always follows that $f(0) = 0$, so $n = 0$. Shifting the graph is not allowed.
- The equation no longer has any solution.
~ The functions $f(x) = cx$ are still solutions; the condition only rules out others.
> The steps with natural numbers and fractions do not need continuity, so on $\mathbb{Q}$ it is still $f(x) = cx$. We need continuity only for the passage to irrational numbers.

? The graph of a continuous solution of Cauchy's equation passes through the point $(2, 3)$. What is $f(10)$?
:::risba graf
opis: A coordinate system. The point with coordinates x = 2 and y = 3 is marked. The graph of the function is not drawn.
x: -1 .. 11 | 1 | x
y: -1 .. 16 | 2 | y
točka: 2; 3 | (2; 3) | desno
:::
= 15
~ 11 | The line $y = x + 1$ passes through $(2, 3)$ but is not a solution: every solution has $f(0) = 0$.
~ 30 | You took $c = 3$, but $3$ is $f(2)$, not $f(1)$. From $f(2) = 2c$ it follows that $c = \frac{3}{2}$.
> A continuous solution is $f(x) = cx$. From $f(2) = 3$ we have $c = \frac{3}{2}$, so $f(10) = 15$.

? For all real $x$ we have $f(x) + 2f(-x) = 3x + 6$ (an equation). What is $f(5)$?
= -13
~ 7 | You assumed $f(-5) = f(5)$. The right way is to substitute $-x$ as well and solve the system of two equations.
~ 17 | This is $f(-5)$: from the system you expressed $f(-x) = 3x + 2$ instead of $f(x)$.
> With $x \to -x$ we get $f(-x) + 2f(x) = -3x + 6$. The system gives $f(x) = -3x + 2$, so $f(5) = -13$.

<<RACUN
vrednost: 3*120 | 360
vrednost: 24*5 | 120
vrednost: 24*2.5 | 60
enako: (x^2-4*x+2)/3+2*((1-x)^2-4*(1-x)+2)/3 | x^2
enako: ((1-x)^2-4*(1-x)+2)/3 | (x^2+2*x-1)/3
vrednost: (9-12+2)/3 | -1/3
enako: 1/2-(x-(1/2-y)) | 1-x-y
resi: 3*c=2 | c | 2/3
resi: -c=2 | c | -2
enako: ((x+2/3)+(y+2/3))+2/3 | x+y+2
enako: -((-x-2)+(-y-2))-2 | x+y+2
vrednost: 500/4 | 125
vrednost: 180000/125 | 1440
vrednost: 1440/60 | 24
vrednost: 3/2*10 | 15
enako: (-3*x+2)+2*(3*x+2) | 3*x+6
vrednost: -3*5+2 | -13
>>

:::simboli
f | the function we are looking for | | | in Example 4 the volume of plasma filtered
x, y | variables in the equation | | | it must hold for all allowed values
c | the constant $f(1)$ in Cauchy's equation | c = f(1) | | in Example 3 $c = f(0)$
g | auxiliary function in Example 3 | g(x) = f(x) - f(0) | | additive: $g(x + y) = g(x) + g(y)$
k | gradient | g(x) = kx | |
A, B | in Example 1 $f(x)$ and $f(1-x)$; in Example 3 the arguments of the function $f$ | | |
a | the constant from Example 2 | a = 1 - f(0) | |
s, t | times in Example 4 | | min |
V | volume of plasma | V = kt | mL |
:::
