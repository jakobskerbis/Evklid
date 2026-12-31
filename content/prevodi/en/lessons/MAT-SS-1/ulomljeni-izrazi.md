---
izvirnik: f094537cbd5c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Musicians calculate with fractions all the time, even though they do not think about it. A bar in four-four time is filled exactly by a minim (half note) and two crotchets (quarter notes): $\dfrac{1}{2} + \dfrac{1}{4} + \dfrac{1}{4} = 1$.

The second situation looks completely different. A band in the studio has not chosen the tempo yet. The tempo $t$ tells us how many beats they play in one minute, so one beat lasts $\dfrac{60}{t}\,\text{s}$ and half a beat $\dfrac{30}{t}\,\text{s}$. The drummer plays one beat and then another half beat. How long does this take? In total $\dfrac{60}{t} + \dfrac{30}{t} = \dfrac{90}{t}$ seconds, so at a tempo of $120$ this is $0.75\,\text{s}$.

In the first situation there are only numbers, in the second there is a letter in the denominator. But the idea is the same: we add fractions with equal denominators by adding the numerators. Expressions with a variable in the denominator, such as $\dfrac{90}{t}$, are called **algebraic fractions**. The rules you know for fractions apply to them. The only new thing is a warning: at $t = 0$ the expression $\dfrac{60}{t}$ has no value, because we do not divide by $0$.

The key tool is factorising from the previous topic. You cannot simplify a fraction until you factorise the numerator and the denominator. So you will constantly take out common factors, use the difference of two squares and Vieta's rule. Algebraic fractions also await you in linear equations and functions.

## Razlaga

**1. First, one example from start to finish.** The drummer plays one beat at tempo $t$, then another beat at a tempo twice as fast, $2t$. How long do they take together?

$$\frac{60}{t} + \frac{60}{2t} = \frac{120}{2t} + \frac{60}{2t} = \frac{180}{2t} = \frac{90}{t}$$

First, the condition $t \neq 0$ applies, otherwise the denominators make no sense. We multiplied the numerator and the denominator of the first fraction by $2$ to make the denominators equal. Then we added the numerators. Finally we cancelled the factor $2$. Check at $t = 60$: the beats last $1\,\text{s}$ and $0.5\,\text{s}$, together $1.5\,\text{s}$, and indeed $\dfrac{90}{60} = 1.5$.

This one calculation already contains all the steps: conditions, equivalent fractions, adding and simplifying. Below we generalise them one by one.

**2. What an algebraic fraction is.** An algebraic fraction is the quotient $\dfrac{A}{B}$ of two algebraic expressions in which the denominator $B$ contains a variable. The fraction is not defined when the denominator equals $0$. So every algebraic fraction requires **conditions**: we exclude the values of the variable for which the denominator is $0$. We factorise the denominator and find the values for which one of the factors equals $0$.

For example, $x^2 - 4 = (x-2)(x+2)$ and $x^2 + x = x(x+1)$, so:

| Expression | Conditions |
|---|---|
| $\dfrac{3}{x-5}$ | $x \neq 5$ |
| $\dfrac{x}{x^2-4}$ | $x \neq 2$, $x \neq -2$ |
| $\dfrac{1}{x^2+x}$ | $x \neq 0$, $x \neq -1$ |
| $\dfrac{2}{x^2+1}$ | no conditions |

In the last expression $x^2 + 1 \ge 1$, so the denominator is never $0$.

In the simulation below (“Algebraic fraction and its domain”) the expression is $\dfrac{x^2 - a^2}{x - a}$. Set $a = 2$ and place the test $x$ exactly at $2$. Notice that the expression is not defined there: everywhere else the graph is the line $y = x + 2$, but at the point $(2, 4)$ it has a hole.

**3. Simplifying.** We may divide the numerator and the denominator by the same expression $C \neq 0$:

$$\frac{A \cdot C}{B \cdot C} = \frac{A}{B}.$$

We can cancel only **factors** (parts of a product), never **terms** (parts of a sum). So the first step is always factorising. The method:

1. Factorise the numerator and the denominator.
2. Write down the conditions from the denominator of the original expression.
3. Cancel equal factors.
4. Write down the result and the conditions.

Example: $\dfrac{x^2-9}{x^2+3x} = \dfrac{(x-3)(x+3)}{x(x+3)} = \dfrac{x-3}{x}$, the conditions are $x \neq 0$ and $x \neq -3$. With powers you use the familiar rules: $\dfrac{a^5}{a^2} = a^3$ for $a \neq 0$. The factors $a - b$ and $b - a$ are opposite, because $b - a = -(a - b)$. So $\dfrac{a-b}{b-a} = -1$ for $a \neq b$.

:::premisli
The simplified expression $\dfrac{x-3}{x}$ has the value $2$ at $x = -3$. What about the original $\dfrac{x^2-9}{x^2+3x}$? Why does the condition $x \neq -3$ remain?
---
At $x = -3$ the original expression gives $\dfrac{0}{0}$, which is not defined. The expressions are equal only where both are defined. So we always write the conditions from the original denominator, before we cancel.
:::

**4. Multiplying and dividing.** We multiply fractions numerator by numerator and denominator by denominator:

$$\frac{A}{B} \cdot \frac{C}{D} = \frac{A \cdot C}{B \cdot D}.$$

Dividing is multiplying by the reciprocal: $\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$, where also $C \neq 0$ is required. First factorise all the numerators and denominators, then cancel crosswise (a factor in the numerator of one fraction with a factor in the denominator of the other), and only then multiply. Example:

$$\frac{2x}{x-1} \cdot \frac{x^2-1}{4x^2} = \frac{2x}{x-1} \cdot \frac{(x-1)(x+1)}{4x^2} = \frac{x+1}{2x}.$$

We cancelled $x-1$ and $2x$, because $4x^2 = 2x \cdot 2x$. The conditions are $x \neq 1$ and $x \neq 0$.

An example of division: $\dfrac{x^2-1}{x} : \dfrac{x+1}{x^2} = \dfrac{(x-1)(x+1)}{x} \cdot \dfrac{x^2}{x+1} = x(x-1)$. The conditions are $x \neq 0$ and $x \neq -1$; the second is needed because we do not divide by a fraction that equals $0$.

**5. Adding and subtracting.** For fractions with equal denominators we add (subtract) the numerators:

$$\frac{A}{C} \pm \frac{B}{C} = \frac{A \pm B}{C}.$$

When the denominators are different, we first bring the fractions to a **common denominator**. This is the lowest common multiple (LCM) of the denominators. We factorise the denominators and take every factor that appears, with the highest exponent it has in any of them. The method:

1. Factorise the denominators and write down the conditions.
2. Find the common denominator.
3. Write each fraction as an equivalent fraction with this denominator (multiply the numerator and denominator by the missing factors).
4. Add or subtract the numerators. When subtracting, always write the second numerator in brackets.
5. Simplify the numerator and check whether anything can be cancelled.

Example: $\dfrac{1}{x} + \dfrac{1}{x+2} = \dfrac{(x+2) + x}{x(x+2)} = \dfrac{2x+2}{x(x+2)} = \dfrac{2(x+1)}{x(x+2)}$, the conditions are $x \neq 0$ and $x \neq -2$.

:::premisli
For $\dfrac{1}{x} + \dfrac{1}{x^2}$, simply take the product $x \cdot x^2 = x^3$ as the common denominator. Is the result wrong? Why is $x^2$ still better?
---
The result is not wrong, the way there is just longer. Because $x^2$ is already divisible by $x$, it is the lowest common multiple. With it you immediately get $\dfrac{x+1}{x^2}$. With $x^3$ you get $\dfrac{x^2+x}{x^3}$, which you still have to simplify by cancelling $x$ to reach the same result.
:::

## Rešeni primeri

### Example 1 (easier)

Simplify the algebraic fraction $\dfrac{3x+6}{x^2-4}$ and state for which values of $x$ it is defined.

**Podatki:** expression $\dfrac{3x+6}{x^2-4}$
**Iščemo:** the simplified expression and the values of $x$ for which the expression is defined

:::formula
$\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$ for $C \neq 0$; $\quad ab + ac = a(b+c)$; $\quad a^2 - b^2 = (a-b)(a+b)$
:::

**Rešitev:**

1. Numerator: $3x + 6 = 3(x+2)$.
2. Denominator (difference of two squares): $x^2 - 4 = (x-2)(x+2)$.
3. The denominator must not be $0$, so $x \neq 2$ and $x \neq -2$.
4. We cancel the factor $x+2$: $\dfrac{3(x+2)}{(x-2)(x+2)} = \dfrac{3}{x-2}$.
5. Check at $x = 3$: $\dfrac{9+6}{9-4} = \dfrac{15}{5} = 3$ and $\dfrac{3}{3-2} = 3$.
6. Answer: $\dfrac{3x+6}{x^2-4} = \dfrac{3}{x-2}$ for $x \neq 2$ and $x \neq -2$. The condition $x \neq -2$ remains, although the simplified fraction does not require it.

### Example 2 (medium)

Simplify the expression $\dfrac{x}{x^2-9} - \dfrac{2}{x+3}$.

**Podatki:** expression $\dfrac{x}{x^2-9} - \dfrac{2}{x+3}$ (a difference of two fractions with different denominators)
**Iščemo:** a single simplified fraction and its conditions

:::formula
$\dfrac{A}{C} - \dfrac{B}{C} = \dfrac{A - B}{C}$; the common denominator is the lowest common multiple of the denominators.
:::

**Rešitev:**

1. We factorise: $x^2 - 9 = (x-3)(x+3)$. Conditions: $x \neq 3$ and $x \neq -3$.
2. The common denominator is $(x-3)(x+3)$. The first fraction stays as it is, in the second we multiply the numerator and the denominator by $x-3$: $\dfrac{2}{x+3} = \dfrac{2(x-3)}{(x-3)(x+3)}$.
3. We subtract; the second numerator is in brackets: $\dfrac{x - 2(x-3)}{(x-3)(x+3)}$.
4. Numerator: $x - 2(x-3) = x - 2x + 6 = 6 - x$.
5. The result $\dfrac{6-x}{(x-3)(x+3)}$ cannot be simplified, because the numerator $6 - x$ is not a multiple of any of the factors of the denominator.
6. Check at $x = 1$: $\dfrac{1}{1-9} - \dfrac{2}{4} = -\dfrac{1}{8} - \dfrac{4}{8} = -\dfrac{5}{8}$ and $\dfrac{6-1}{(1-3)(1+3)} = \dfrac{5}{-8} = -\dfrac{5}{8}$.
7. Answer: the expression equals $\dfrac{6-x}{(x-3)(x+3)}$ for $x \neq 3$ and $x \neq -3$.

### Example 3 (harder)

Simplify the expression $\left(\dfrac{x}{x-2} - \dfrac{4}{x^2-2x}\right) \cdot \dfrac{x^2-4x+4}{x^2+4x+4}$.

**Podatki:** expression $\left(\dfrac{x}{x-2} - \dfrac{4}{x^2-2x}\right) \cdot \dfrac{x^2-4x+4}{x^2+4x+4}$ (a difference in brackets, multiplied by a fraction)
**Iščemo:** a simplified fraction and its conditions

:::formula
$\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$; $\quad a^2 - b^2 = (a-b)(a+b)$; $\quad a^2 \pm 2ab + b^2 = (a \pm b)^2$
:::

**Rešitev:**

1. We factorise the denominators and numerators: $x^2 - 2x = x(x-2)$, $x^2 - 4x + 4 = (x-2)^2$, $x^2 + 4x + 4 = (x+2)^2$.
2. Conditions: $x \neq 0$, $x \neq 2$ (from $x(x-2)$) and $x \neq -2$ (from $(x+2)^2$).
3. Bracket: the common denominator is $x(x-2)$. We multiply the numerator and the denominator of the first fraction by $x$: $\dfrac{x}{x-2} = \dfrac{x^2}{x(x-2)}$. So $\dfrac{x^2 - 4}{x(x-2)}$.
4. The numerator is a difference of two squares: $x^2 - 4 = (x-2)(x+2)$. We cancel the factor $x-2$: $\dfrac{(x-2)(x+2)}{x(x-2)} = \dfrac{x+2}{x}$.
5. We multiply: $\dfrac{x+2}{x} \cdot \dfrac{(x-2)^2}{(x+2)^2}$. We cancel $x+2$ and get $\dfrac{(x-2)^2}{x(x+2)}$.
6. Check at $x = 3$: the bracket is $3 - \dfrac{4}{3} = \dfrac{5}{3}$, the second fraction is $\dfrac{1}{25}$, the product $\dfrac{5}{75} = \dfrac{1}{15}$. Result: $\dfrac{(3-2)^2}{3 \cdot 5} = \dfrac{1}{15}$.
7. Answer: the expression equals $\dfrac{(x-2)^2}{x(x+2)}$ for $x \neq 0$, $x \neq 2$ and $x \neq -2$.

### Example 4: your turn

A song begins with an intro in which the drummer plays $40$ beats at tempo $t$. A chorus follows with $40$ beats at tempo $t + 20$. Write the total time of both parts as one fraction and calculate it for $t = 100$.

**Podatki:** intro $40$ beats at tempo $t$, chorus $40$ beats at tempo $t + 20$ (tempo in beats per minute), one beat at tempo $t$ lasts $\dfrac{60}{t}\,\text{s}$, $t = 100$
**Iščemo:** the total time as one fraction and its value at $t = 100$

:::formula
$\dfrac{A}{B} + \dfrac{C}{D} = \dfrac{A \cdot D + C \cdot B}{B \cdot D}$
:::

**Rešitev:**

1. The intro lasts $40 \cdot \dfrac{60}{t} = \dfrac{2400}{t}$ seconds. One beat at tempo $t + 20$ lasts $\dfrac{60}{t+20}\,\text{s}$, so the chorus lasts $\dfrac{2400}{t+20}$ seconds.
2. The conditions are $t \neq 0$ and $t \neq -20$. A tempo is positive, so in music they are met automatically.
3. The common denominator is $t(t+20)$: $\dfrac{2400}{t} + \dfrac{2400}{t+20} = \dfrac{2400(t+20) + 2400t}{t(t+20)}$.
4. Tidy up the numerator, take out the common factor and substitute $t = 100$. Then check:

:::premisli
What is the fraction, and how many seconds do both parts last at $t = 100$?
---
The numerator is $2400t + 48000 + 2400t = 4800t + 48000 = 4800(t+10)$, so the total time is $\dfrac{4800(t+10)}{t(t+20)}$ seconds. At $t = 100$ this is $\dfrac{4800 \cdot 110}{100 \cdot 120} = \dfrac{528000}{12000} = 44$ seconds. Check: the intro lasts $\dfrac{2400}{100} = 24\,\text{s}$, the chorus $\dfrac{2400}{120} = 20\,\text{s}$, together $44\,\text{s}$.
:::

## Pogoste napake

- **Cancelling terms instead of factors.** You write $\dfrac{x+3}{3} = x$ or $\dfrac{x^2+5}{x^2+3} = \dfrac{5}{3}$. Reason: we can cancel only something that multiplies the whole numerator and the whole denominator. Correct: factorise and cancel factors, for example $\dfrac{x^2+2x}{x} = \dfrac{x(x+2)}{x} = x+2$ for $x \neq 0$. The expression $\dfrac{x+3}{3}$ at $x = 3$ gives $2$, not $3$.
- **Adding the numerators and the denominators.** You write $\dfrac{1}{x} + \dfrac{1}{y} = \dfrac{2}{x+y}$. Reason: we can add two fractions only if they have equal denominators. Correct: $\dfrac{1}{x} + \dfrac{1}{y} = \dfrac{y}{xy} + \dfrac{x}{xy} = \dfrac{x+y}{xy}$. At $x = y = 2$ the sum is $1$, but the wrong expression gives $\dfrac{1}{2}$.
- **Forgotten brackets when subtracting.** You write $\dfrac{5x}{x+1} - \dfrac{2x-3}{x+1} = \dfrac{5x - 2x - 3}{x+1}$. Reason: the minus applies to the whole second numerator. Correct: $\dfrac{5x - (2x-3)}{x+1} = \dfrac{3x+3}{x+1} = \dfrac{3(x+1)}{x+1} = 3$ for $x \neq -1$.
- **Forgotten conditions.** You write $\dfrac{x^2-x}{x} = x - 1$ and do not mention the conditions. Reason: at $x = 0$ the original expression is not defined, but the right side is. Correct: $\dfrac{x(x-1)}{x} = x - 1$ for $x \neq 0$.
- **Wrong sign with opposite factors.** You write $\dfrac{x-3}{3-x} = 1$. Reason: $3 - x = -(x-3)$. Correct: $\dfrac{x-3}{3-x} = \dfrac{x-3}{-(x-3)} = -1$ for $x \neq 3$.

## Povzetek

- An **algebraic fraction** $\dfrac{A}{B}$ is defined only when $B \neq 0$.
- Always write the conditions from the original denominator.

**Simplifying** (we cancel factors, not terms, so we factorise first):

$$\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$$

**Multiplying** (cancel crosswise before multiplying):

$$\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$$

**Dividing** ($C \neq 0$):

$$\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$$

**Adding and subtracting:**

$$\dfrac{A}{C} \pm \dfrac{B}{C} = \dfrac{A \pm B}{C}$$

- With different denominators, find the common denominator, write equivalent fractions and add the numerators.
- When subtracting, write the second numerator in brackets.
- At the end try to simplify the result further.
- The factors $a - b$ and $b - a$ are opposite: $b - a = -(a - b)$.

## Ponovitev

**Formule**
- $\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B}$, $B \neq 0$, $C \neq 0$ (learn by heart)
- $\dfrac{A}{B} \cdot \dfrac{C}{D} = \dfrac{A \cdot C}{B \cdot D}$ (learn by heart)
- $\dfrac{A}{B} : \dfrac{C}{D} = \dfrac{A}{B} \cdot \dfrac{D}{C}$, $C \neq 0$ (learn by heart)
- $\dfrac{A}{C} \pm \dfrac{B}{C} = \dfrac{A \pm B}{C}$ (learn by heart)
- $b - a = -(a-b)$ (learn by heart)

**Postopek**
1. Factorise all the numerators and denominators.
2. Write down the conditions from the original denominators, e.g. $x \neq 0$.
3. When adding, find the common denominator and write equivalent fractions.
4. Add the numerators; when subtracting, write the second numerator in brackets.
5. Cancel factors and write the result with the conditions from the original denominators.

**Pazi na**
- Cancel only factors, not terms, so factorise first: $\dfrac{x+3}{3} \neq x$.
- Add only when the denominators are equal: $\dfrac{1}{x} + \dfrac{1}{y} = \dfrac{x+y}{xy}$, not $\dfrac{2}{x+y}$.
- The minus applies to the whole second numerator, so write it in brackets: $5x - (2x-3)$.

## Za maturo

### Task 1: short question, 3 marks, Paper 1 (no calculator)

Simplify the algebraic fraction $\dfrac{x^2 - 5x + 6}{18 - 2x^2}$ and state for which values of $x$ the equality you obtain holds.

**Rešitev:**

1. We factorise the numerator by Vieta's rule: $x^2 - 5x + 6 = (x - 2)(x - 3)$.
2. Denominator: $18 - 2x^2 = 2(9 - x^2) = 2(3 - x)(3 + x)$. The denominator equals $0$ at $x = 3$ and at $x = -3$, so we need $x \neq 3$ and $x \neq -3$.
3. The factors $x - 3$ and $3 - x$ are opposite, because $3 - x = -(x - 3)$. So $\dfrac{(x - 2)(x - 3)}{2(3 - x)(3 + x)} = \dfrac{(x - 2)(x - 3)}{-2(x - 3)(x + 3)} = -\dfrac{x - 2}{2(x + 3)} = \dfrac{2 - x}{2(x + 3)}$.
4. Check at $x = 0$: $\dfrac{6}{18} = \dfrac{1}{3}$ and $\dfrac{2}{6} = \dfrac{1}{3}$.
5. Answer: $\dfrac{x^2 - 5x + 6}{18 - 2x^2} = \dfrac{2 - x}{2(x + 3)}$ for $x \neq 3$ and $x \neq -3$.

**Točkovanje:** 1 mark for the factorised numerator and denominator, 1 mark for the conditions $x \neq 3$ and $x \neq -3$, 1 mark for the correctly simplified expression with the correct sign.

### Task 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The following expression is given:

$$\left(\frac{x+1}{x-1} - \frac{x-1}{x+1}\right) : \frac{2x}{x^2-1}.$$

a) Write down all the values of $x$ for which the expression is not defined, and justify each one. (2 marks)
b) Write the difference in brackets as one fraction and simplify it. (2 marks)
c) Simplify the given expression. What do you notice about its value? (2 marks)

**Rešitev:**

1. a) The denominators $x - 1$, $x + 1$ and $x^2 - 1 = (x - 1)(x + 1)$ must not equal $0$, so $x \neq 1$ and $x \neq -1$.
2. a) We divide by the fraction $\dfrac{2x}{x^2-1}$, so it must not equal $0$: $2x \neq 0$, so $x \neq 0$. The expression is not defined at $x = 1$, $x = -1$ and $x = 0$.
3. b) The common denominator is $(x - 1)(x + 1)$: $\dfrac{(x + 1)^2 - (x - 1)^2}{(x - 1)(x + 1)}$.
4. b) Numerator: $(x^2 + 2x + 1) - (x^2 - 2x + 1) = 4x$. The difference in brackets is $\dfrac{4x}{(x - 1)(x + 1)}$.
5. c) We write the division as multiplication by the reciprocal: $\dfrac{4x}{(x - 1)(x + 1)} \cdot \dfrac{(x - 1)(x + 1)}{2x}$.
6. c) We cancel $(x - 1)(x + 1)$ and $2x$, leaving $2$. Check at $x = 2$: $\left(3 - \dfrac{1}{3}\right) : \dfrac{4}{3} = \dfrac{8}{3} \cdot \dfrac{3}{4} = 2$.
7. Answer: a) $x = 1$, $x = -1$ and $x = 0$; b) $\dfrac{4x}{(x - 1)(x + 1)}$; c) for all permitted $x$ the expression equals $2$; its value does not depend on $x$.

**Točkovanje:** a) 1 mark for $x \neq 1$ and $x \neq -1$, 1 mark for $x \neq 0$ with the justification that we do not divide by $0$; b) 1 mark for the common denominator and the numerator $(x + 1)^2 - (x - 1)^2$, 1 mark for $\dfrac{4x}{(x - 1)(x + 1)}$; c) 1 mark for multiplying by the reciprocal, 1 mark for the result $2$ with the observation that the value does not depend on $x$.

### Oral question 1

:::premisli
What is an algebraic fraction and how do we determine for which values of the variable it is defined?
---
An algebraic fraction is the quotient $\dfrac{A}{B}$ of two algebraic expressions in which the denominator $B$ contains a variable. The expression is defined only for those values of the variable for which the denominator is not equal to $0$, because we do not divide by $0$. We find these values by factorising the denominator and excluding the zeros of all its factors. When dividing by a fraction, the numerator of the divisor must also be different from $0$.
:::

### Oral question 2

:::premisli
Explain why we may simplify an algebraic fraction by cancelling a common factor of the numerator and denominator, and why the conditions remain when we do so.
---
For $C \neq 0$ we have $\dfrac{C}{C} = 1$, so $\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B} \cdot \dfrac{C}{C} = \dfrac{A}{B}$. We can cancel only factors that multiply the whole numerator and the whole denominator, so we factorise the expression first. The original expression is not defined at the zeros of the factor $C$, whereas the simplified one may be. The expressions are equal only where both are defined, so we write the conditions from the original denominator, before we cancel.
:::

### Oral question 3

:::premisli
Describe how we add two algebraic fractions with different denominators, and explain why writing equivalent fractions does not change the value.
---
We add two fractions with equal denominators by adding the numerators and keeping the denominator. With different denominators we factorise them and take their lowest common multiple as the common denominator. We write each fraction as an equivalent fraction with this denominator, using the missing factors. We multiply the numerator and the denominator by the same non-zero expression, which is multiplying the fraction by $1$, so its value does not change. Then we add the numerators, tidy up the result and try to simplify it. In general $\dfrac{A}{B} + \dfrac{C}{D} = \dfrac{AD + BC}{BD}$.
:::

## Drugače: Z analogijo

**The common denominator as a grid in recording software.** In music recording software you divide a beat into equal little squares; this is the grid. A triplet quaver (eighth note) lasts $\dfrac{1}{3}$ of a beat, a semiquaver (sixteenth note) $\dfrac{1}{4}$ of a beat. You cannot place a semiquaver on a grid of thirds, nor a triplet quaver on a grid of quarters. A grid of twelfths suits both: the triplet quaver takes up $4$ squares, the semiquaver $3$. Together this is $7$ squares out of $12$, so $\dfrac{1}{3} + \dfrac{1}{4} = \dfrac{7}{12}$ of a beat.

The common denominator is the coarsest grid on which both fractions fall. For $\dfrac{1}{x} + \dfrac{1}{y}$ this is a grid of $xy$ squares: the first fraction takes up $y$ squares, the second $x$, together $\dfrac{x+y}{xy}$.

**Simplifying as bricks.** Imagine a fraction as two rows of bricks: the factors of the numerator above, the factors of the denominator below. For $\dfrac{x^2-9}{x^2+3x}$ you get:

| | 1. | 2. |
|---|---|---|
| numerator | $x-3$ | $x+3$ |
| denominator | $x$ | $x+3$ |

The two $x+3$ bricks stand one above the other, so you remove them. What remains is $x-3$ above and $x$ below. These two bricks are not the same, so you must not cancel them. Until the expression is factorised, there are no bricks at all: $x^2$ in the sum $x^2 - 9$ is only part of a brick, so you cannot remove it.

## Drugače: Bolj natančno

**When two expressions are equal.** The expressions $\dfrac{x^2}{x}$ and $x$ are not completely the same: the first is not defined at $x = 0$, the second is. We say that they are equal on their common domain, that is, for all $x \neq 0$. So we write the conditions while the expression is not yet simplified. Simplifying does not by itself remove the conditions. Example: $\dfrac{x^2-x-6}{x^2-9} = \dfrac{(x+2)(x-3)}{(x-3)(x+3)} = \dfrac{x+2}{x+3}$ for $x \neq 3$ and $x \neq -3$.

| $x$ | original fraction | simplified fraction |
|---|---|---|
| $0$ | $\dfrac{-6}{-9} = \dfrac{2}{3}$ | $\dfrac{2}{3}$ |
| $2$ | $\dfrac{-4}{-5} = \dfrac{4}{5}$ | $\dfrac{4}{5}$ |
| $3$ | $\dfrac{0}{0}$, not defined | $\dfrac{5}{6}$ |

The values agree wherever both expressions are defined. At $x = 3$ the original expression is not defined, but the simplified one is; at $x = -3$ neither is defined.

**Why cancelling works.** Because $\dfrac{C}{C} = 1$ for $C \neq 0$, we have $\dfrac{A \cdot C}{B \cdot C} = \dfrac{A}{B} \cdot \dfrac{C}{C} = \dfrac{A}{B} \cdot 1 = \dfrac{A}{B}$. Writing an equivalent fraction is the same step in the opposite direction: we multiply the fraction by $\dfrac{C}{C}$, which does not change its value.

**Adding.** If we multiply the numerator and the denominator of the first fraction by $D$ and those of the second by $B$, we get $\dfrac{A}{B} + \dfrac{C}{D} = \dfrac{AD}{BD} + \dfrac{CB}{BD} = \dfrac{AD + BC}{BD}$. This formula always works, but the product of the denominators can be unnecessarily large. The lowest common multiple is shorter, the calculations are easier, and the result needs further simplifying less often.

**Dividing.** Because $\dfrac{C}{D} \cdot \dfrac{D}{C} = 1$ (if $C \neq 0$ and $D \neq 0$), $\dfrac{D}{C}$ is the reciprocal of the fraction $\dfrac{C}{D}$. Dividing by a fraction is therefore multiplying by its reciprocal. We must not divide by zero, so $\dfrac{C}{D} \neq 0$ is required, that is, $C \neq 0$.

## Preveri se

? A metronome at a tempo of $t$ beats per minute sounds a beat every $\dfrac{60}{t}$ seconds. Why do we write the condition $t \neq 0$ for this algebraic fraction?
- Because at $t = 0$ the result would be $0$ seconds.
~ The result $0$ would come from the expression $\dfrac{0}{t}$. Here $0$ is in the denominator, and $\dfrac{60}{0}$ has no value.
+ Because at $t = 0$ the denominator equals $0$, and we do not divide by $0$.
- Because the tempo must not be less than $60$.
~ The expression is defined for every $t \neq 0$. At $t < 60$ a beat simply lasts longer than $1\,\text{s}$.
> An algebraic fraction is defined only when the denominator is not $0$. For $\dfrac{60}{t}$ we exclude only $t = 0$.

? Which order of steps correctly simplifies $\dfrac{x^2-9}{x^2+3x}$?
- Cancel $x^2$ in the numerator and denominator, then write down the conditions.
~ $x^2$ is a term of a sum, not a factor. We cancel only factors, so we factorise first.
- Factorise, cancel $x+3$, then write down the conditions from the simplified denominator $x$.
~ This way you lose the condition $x \neq -3$. Read the conditions from the original denominator, before you cancel.
+ Factorise, write down the conditions from the original denominator, then cancel $x+3$.
> $\dfrac{(x-3)(x+3)}{x(x+3)} = \dfrac{x-3}{x}$ for $x \neq 0$ and $x \neq -3$. We write the conditions before cancelling, otherwise we would lose the condition $x \neq -3$.

? (no calculator) The expression $\dfrac{x-5}{5-x}$ has the same value for every $x \neq 5$. What is it?
= -1 | 0
~ 1 | You cancelled as if $x - 5$ and $5 - x$ were equal factors. They are opposite: at $x = 7$ we have $x - 5 = 2$, but $5 - x = -2$.
~ 0 | When cancelling we divide, we do not subtract: $\dfrac{C}{C} = 1$, not $0$. Besides, the factors are opposite.
> Because $5 - x = -(x-5)$, we have $\dfrac{x-5}{5-x} = \dfrac{x-5}{-(x-5)} = -1$ for $x \neq 5$.

? Simplify $\dfrac{3}{x-1} - \dfrac{2}{x+1}$.
- $\dfrac{x+1}{x^2-1}$
~ Forgotten brackets: $-2(x-1)$ is $-2x + 2$, not $-2x - 2$.
+ $\dfrac{x+5}{x^2-1}$
- $\dfrac{x+5}{2x}$
~ We do not add denominators. The common denominator is the product $(x-1)(x+1) = x^2 - 1$, not the sum $2x$.
> The common denominator is $(x-1)(x+1) = x^2 - 1$. The numerator is $3(x+1) - 2(x-1) = 3x + 3 - 2x + 2 = x + 5$.

? Simplify $\dfrac{x+1}{x-2} \cdot \dfrac{x^2-4}{x^2+x}$.
- $\dfrac{x-2}{x}$
~ You cancelled the wrong factor of the difference of two squares. $x-2$ cancels with the denominator $x-2$, leaving $x+2$.
+ $\dfrac{x+2}{x}$
- $\dfrac{x+2}{x+1}$
~ There is no factor $x$ in the numerator, so you cannot cancel it. $x+1$ cancels, because $x^2 + x = x(x+1)$.
- $\dfrac{(x+1)(x+2)}{x}$
~ The denominator $x^2 + x = x(x+1)$ contains the factor $x+1$, which cancels with the numerator.
> We factorise: $\dfrac{x+1}{x-2} \cdot \dfrac{(x-2)(x+2)}{x(x+1)}$. We cancel $x+1$ and $x-2$, leaving $\dfrac{x+2}{x}$. The conditions are $x \neq 2$, $x \neq 0$ and $x \neq -1$.

? (no calculator) First simplify the expression $\dfrac{x^2-9}{x^2+3x}$, then calculate its value at $x = 100$. Enter it as a decimal number.
= 0.97 | 0.001
~ 1.03 | You cancelled the wrong factor and got $\dfrac{x+3}{x}$. $x+3$ cancels with the denominator $x(x+3)$, leaving $\dfrac{x-3}{x}$.
~ -0.03 | You cancelled $x^2$ and got $\dfrac{-9}{3x}$. $x^2$ is a term of a sum, not a factor, so we factorise first.
> $\dfrac{x^2-9}{x^2+3x} = \dfrac{(x-3)(x+3)}{x(x+3)} = \dfrac{x-3}{x}$, and at $x = 100$ this is $\dfrac{97}{100} = 0.97$. Check without simplifying: $\dfrac{10\,000 - 9}{10\,000 + 300} = \dfrac{9\,991}{10\,300} = 0.97$.

:::simboli
A, B, C, D | algebraic expressions in numerators and denominators | | | the denominators must be different from 0
x, y | variables | | |
t | tempo (number of beats per minute) | | 1/min | $t \neq 0$
a, b, c | numbers or expressions in the formulas | | |
:::

<<RACUN
enako: (3*x+6)/(x^2-4) | 3/(x-2)
enako: x/(x^2-9)-2/(x+3) | (6-x)/((x-3)*(x+3))
enako: (x/(x-2)-4/(x^2-2*x))*(x^2-4*x+4)/(x^2+4*x+4) | (x-2)^2/(x*(x+2))
enako: 2400/t+2400/(t+20) | 4800*(t+10)/(t*(t+20))
vrednost: 4800*(100+10)/(100*(100+20)) | 44
enako: 3/(x-1)-2/(x+1) | (x+5)/(x^2-1)
enako: (x+1)/(x-2)*(x^2-4)/(x^2+x) | (x+2)/x
vrednost: (100-3)/100 | 0.97
enako: x^2-5*x+6 | (x-2)*(x-3)
enako: 18-2*x^2 | 2*(3-x)*(3+x)
enako: (x^2-5*x+6)/(18-2*x^2) | (2-x)/(2*(x+3))
vrednost: (0^2-5*0+6)/(18-2*0^2) | 1/3
enako: (x+1)^2-(x-1)^2 | 4*x
enako: (x+1)/(x-1)-(x-1)/(x+1) | 4*x/((x-1)*(x+1))
enako: ((x+1)/(x-1)-(x-1)/(x+1))/(2*x/(x^2-1)) | 2
vrednost: (3-1/3)/(4/3) | 2
enako: A/B+C/D | (A*D+B*C)/(B*D)
>>
