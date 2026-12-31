---
izvirnik: c7c7c70efe3e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Suppose you jump $40\,\mathrm{cm}$ high on Earth. The acceleration due to gravity is about $1.62\,\mathrm{m/s^2}$ on the Moon and $9.81\,\mathrm{m/s^2}$ on Earth, so there the same take-off speed carries you about six times higher. Would you clear a rock $2\,\mathrm{m}$ high? The program should decide for itself: depending on the input, it prints one line or the other. **Conditional statements** are there for such **decisions**.

## Razlaga

**1. An experiment in the console.** In Python's interactive window (the console, where you type a command after `>>>`), type a few comparisons and write down what they return:

| expression | result |
|---|---|
| `242.2 > 200` | `True` |
| `181.7 > 200` | `False` |
| `5.7 <= 6` | `True` |
| `"Mars" == "mars"` | `False` |

You notice a pattern: every comparison returns a logical value of type `bool`, which can only be `True` or `False`. The comparison operators are `<`, `>`, `<=`, `>=`, `==` (equal) and `!=` (not equal). Careful: `==` compares, whereas a single `=` assigns a value to a variable.

Python also allows a **chained comparison**: `a < b < c` means `a < b and b < c` (both comparisons must hold; you will learn more about `and` in point 6), except that `b` is evaluated only once. Numbers of type `float` are stored in binary and only approximately, so `0.1 + 0.2 == 0.3` returns `False` (the left side is `0.30000000000000004`). We therefore compare decimal numbers with a tolerance: `abs(x - y) < 1e-9` or `math.isclose(x, y)`.

**2. The `if` statement.** Now let us write a program for the jump:

```python
h = float(input("Jump height on Earth (cm): "))
h_moon = h * 9.81 / 1.62
if h_moon > 200:
    print("On the Moon you clear the rock!")
print("Done.")
```

Run it twice: with the input `40` and with the input `30`. For $40$ you get $h_\text{Moon} \approx 242.2$ and the program prints both lines. For $30$ you get $h_\text{Moon} \approx 181.7$ and it prints only “Done.”.

The rule you can read off: after `if` comes a **condition** (an expression that gives `True` or `False`) and a colon. The lines below it are **indented** by four spaces. This indented **block** is executed only if the condition is `True`. The first line that is not indented is no longer part of the block, so it is always executed.

**Rule (meaning of the `if` statement).** Let `P` be any expression and `B` the indented block under `if P:`. Python evaluates `P` and converts it into the logical value `bool(P)`. If `bool(P)` equals `True`, it executes `B` and then continues after the block; otherwise it skips `B`. The condition does not have to be a comparison. Among built-in values, the **falsy** ones are `False`, `None`, the zero of every numeric type (`0`, `0.0`), and the empty string and empty collections (`""`, `[]`, `()`, `{}`, `set()`); all others are true. That is why `if items:` means “if the list is not empty”.

:::premisli
What does the program print if you indent the line `print("Done.")` by four spaces and enter `30`?
---
Apart from the prompt for input, it prints nothing. The indented line becomes part of the `if` block, and the condition $181.7 > 200$ is `False`, so the whole block is skipped.
:::

**3. The `else` statement.** For $30$ we would like to hear the bad news too. We add `else:` (without a condition), aligned with `if`:

```python
if h_moon > 200:
    print("You clear the rock!")
else:
    print("The rock is too high.")
```

Now **exactly one** of the two blocks is executed, because `bool(P)` is either `True` or `False`.

**4. The `elif` chain.** Astronomers measure the brightness of stars by **apparent magnitude** $m$: a smaller number means a brighter object. Up to $m = 6$ you can see an object with the naked eye, and below $m = 0$ it is very bright (Venus has about $-4.4$). You cannot cover three possibilities with one `if` and `else`, so we add `elif` in between (“else if”):

```python
if m < 0:
    print("Very bright")
elif m <= 6:
    print("Visible to the naked eye")
else:
    print("You need binoculars")
```

Python checks the conditions from top to bottom and executes the **first** block whose condition is `True`. It skips the others, even if they would be true. For Venus the first two conditions are both true, but only “Very bright” is printed.

**Theorem (the `if`/`elif`/`else` chain).** Let $P_1, \dots, P_n$ be the successive conditions of the chain, $B_1, \dots, B_n$ their blocks and $B_\text{else}$ the `else` block, and suppose that evaluating the conditions raises no error. Then $B_k$ is executed if and only if $P_k$ is true and $P_1, \dots, P_{k-1}$ are false, and $B_\text{else}$ if and only if all of them are false. Therefore **at most one** block is executed, and if the chain has an `else`, **exactly one**.

*Proof.* Python checks $P_k$ only if all the previous conditions were false; at the first true one it executes its block and jumps past the chain. This gives the first part. For $j < k$, block $B_k$ requires $P_j$ to be false, and $B_j$ requires $P_j$ to be true, so they cannot both be executed. With `else`: if at least one condition is true, the block with the smallest such $k$ is executed, otherwise $B_\text{else}$. $\square$

:::premisli
You swap the first two conditions: first `if m <= 6:`, then `elif m < 0:`. What does the program print for Venus ($m = -4.4$)? Is there any $m$ at all for which it would print “Very bright”?
---
“Visible to the naked eye”. The condition $-4.4 \le 6$ is true and comes first, so its block is executed, and the `elif` is not checked at all. There is no such $m$: every $m < 0$ is already caught by the first condition. In an `elif` chain the narrower condition goes before the wider one.
:::

**5. Nesting.** A block can contain another conditional statement. This is called **nesting**. Observing the sky makes sense only at night, and even then only if it is not too cloudy:

```python
if is_night:
    if cloud_cover < 30:
        print("Observe!")
    else:
        print("Too cloudy.")
else:
    print("Wait for the night.")
```

All three paths through the program:

| `is_night` | `cloud_cover < 30` | output |
|---|---|---|
| `False` | not checked | Wait for the night. |
| `True` | `True` | Observe! |
| `True` | `False` | Too cloudy. |

The inner `if` is indented by four spaces because it is inside the outer block, and its own block by eight. The indentation tells you which `else` belongs to which `if`.

**6. Logical operators.** `A and B` is true if and only if both are true, `A or B` if at least one is true, and `not A` if `A` is false. Python uses **short-circuit evaluation** for the operators `and` and `or`: in `A and B` it evaluates `B` only if `A` is true, in `A or B` only if `A` is false (they return the last operand evaluated; `0 or 5` returns `5`). That is why `n != 0 and x / n > 2` is safe: for `n = 0` there is no division.

If, in the nesting, you need only the outcome “Observe!”, you can join the two conditions with `and`. Derivation: the inner block is executed if and only if `is_night` is true and then `cloud_cover < 30` is true as well, which is exactly the condition `is_night and cloud_cover < 30`. For negating compound conditions we have **De Morgan's laws**: `not (A and B)` is equivalent to `not A or not B`, and `not (A or B)` to `not A and not B`. *Proof* by truth table (T = `True`, F = `False`):

| A | B | `not (A and B)` | `not A or not B` |
|---|---|---|---|
| T | T | F | F |
| T | F | T | T |
| F | T | T | T |
| F | F | T | T |

| A | B | `not (A or B)` | `not A and not B` |
|---|---|---|---|
| T | T | F | F |
| T | F | F | F |
| F | T | F | F |
| F | F | T | T |

In both tables the last two columns agree in every row. $\square$ So observing is not possible when `not is_night or cloud_cover >= 30` holds.

## Rešeni primeri

### Example 1 (easier): can we see Uranus?

Uranus has an apparent magnitude of $m = 5.7$. Write a program that prints “Visible” or “Not visible” (to the naked eye, limit $m \le 6$), and find the output for Uranus.

**Podatki:** $m = 5.7$, visibility limit $m \le 6$
**Iščemo:** the program and its output

:::formula
`if condition:` block1 `else:` block2: exactly one of the blocks is executed
:::

**Rešitev:**

1. The condition is the comparison `m <= 6`, the program:

```python
m = 5.7
if m <= 6:
    print("Visible")
else:
    print("Not visible")
```

2. `5.7 <= 6` is `True`, so the first block is executed.
3. Answer: the program prints “Visible”.

### Example 2: classifying objects

For Venus ($m = -4.4$), Polaris ($m = 2.0$) and Neptune ($m = 7.8$), find the output of the `elif` chain from the explanation.

**Podatki:** $m_1 = -4.4$, $m_2 = 2.0$, $m_3 = 7.8$; the program from point 4 of the explanation
**Iščemo:** the output for each object

:::formula
`if` / `elif` / `else`: the first block with a true condition is executed, otherwise `else`
:::

**Rešitev:**

1. Venus: `-4.4 < 0` is `True`. The output is “Very bright”; no further conditions are checked.
2. Polaris: `2.0 < 0` is `False`, `2.0 <= 6` is `True`. The output is “Visible to the naked eye”.
3. Neptune: both conditions are `False`, which leaves `else`: “You need binoculars”.
4. Answer: Venus is very bright, Polaris is visible to the naked eye, Neptune only with binoculars.

### Example 3 (harder): a rocket launch with input

A rocket may take off only if the wind speed is less than $15\,\mathrm{m/s}$. If the wind allows it, the temperature must be at least $-5\,^\circ\mathrm{C}$, otherwise the launch is postponed because of frost. The program reads both values with `input()`. (a) Write a program with a nested `if` and find the output for the inputs `12` and `-8`. (b) Write an equivalent program without nesting, with one `if`/`elif`/`else` chain. (c) Write a single condition without `not` under which the launch is postponed (for whatever reason), and check it for $v = 15$, $T = 0$.

**Podatki:** wind limit $15\,\mathrm{m/s}$ (strictly less), temperature limit $-5\,^\circ\mathrm{C}$ (at least), input $v = 12$, $T = -8$; for (c) $v = 15$, $T = 0$
**Iščemo:** the program and its output, an equivalent chain, the condition for postponement

:::formula
Nested `if`: the inner condition is checked only if the outer one is `True`; `input()` returns a string, hence `float(...)`. De Morgan: `not (A and B)` ≡ `not A or not B`
:::

**Rešitev:**

1. `input()` returns a string. The comparison `"12" < 15` would raise an error, so we convert the value with `float()`.
2. The program:

```python
v = float(input("Wind (m/s): "))
T = float(input("Temperature (°C): "))
if v < 15:
    if T >= -5:
        print("Launch!")
    else:
        print("Postponed: frost.")
else:
    print("Postponed: wind.")
```

3. Outer condition: `12.0 < 15` is `True`, so we enter the outer block.
4. Inner condition: `-8.0 >= -5` is `False`, because $-8$ is less than $-5$. The inner `else` is executed and the output is “Postponed: frost.”.
5. (b) We read off when each output occurs: wind for `v >= 15`, frost for `v < 15 and T < -5`, launch for `v < 15 and T >= -5`. The chain:

```python
if v >= 15:
    print("Postponed: wind.")
elif T < -5:
    print("Postponed: frost.")
else:
    print("Launch!")
```

6. By the theorem on the chain, the `elif` is executed exactly when `v >= 15` is false and `T < -5` is true, i.e. for `v < 15 and T < -5`, and the `else` for `v < 15 and T >= -5`. These are the same three cases, so the two programs are equivalent. The order matters: with `T < -5` in first place, for $v = 20$, $T = -8$ we would get “frost”.
7. (c) The launch is `v < 15 and T >= -5`, and postponement is its negation. By De Morgan this is `not (v < 15) or not (T >= -5)`, i.e. `v >= 15 or T < -5`.
8. Check: for $v = 15$, `15 >= 15` is true, so the whole condition is `True`, and `T < -5` is not checked because of short-circuit evaluation. The program gives the same: `15 < 15` is `False`, and the output is “Postponed: wind.”.
9. Answer: (a) the program prints “Postponed: frost.”; (b) the chain above is equivalent; (c) the launch is postponed for `v >= 15 or T < -5`, and for $v = 15$, $T = 0$ because of the wind.

### Example 4: your turn – a jump on the Moon

Outcomes: above $300\,\mathrm{cm}$ “You clear the lunar module”, above $200\,\mathrm{cm}$ “You clear the rock”, otherwise “You stay on the ground”. What is printed for a jump of $h = 45\,\mathrm{cm}$ on Earth?

**Podatki:** $h = 45\,\mathrm{cm}$, $h_\text{Moon} = h \cdot 9.81 / 1.62$, limits $300\,\mathrm{cm}$ and $200\,\mathrm{cm}$
**Iščemo:** the output of the program

:::formula
`if h_moon > 300:` … `elif h_moon > 200:` … `else:` …
:::

**Rešitev:**

1. $h_\text{Moon} = 45 \cdot 9.81 / 1.62 = 272.5\,\mathrm{cm}$.
2. First condition: $272.5 > 300$ is `False`, so Python checks the `elif`.
3. Check the second condition yourself.

:::premisli
What does the program print?
---
“You clear the rock”, because $272.5 > 200$ is `True`.
:::

## Pogoste napake

- **`=` instead of `==`.** `if m = 6:` is an assignment inside a condition, so Python reports a `SyntaxError`. It is `==` that compares.
- **A missing colon or wrong indentation.** Without `:` there is a syntax error; a line that is not indented is always executed, and all the lines of a block must have the same indentation.
- **The wider condition before the narrower one.** With `if m <= 6:` before `elif m < 0:`, the second block is never executed.
- **Separate `if` statements instead of `elif`.** Consecutive `if` statements are all checked and can print several lines.
- **Comparing a string with a number.** `"12" < 15` raises a `TypeError`, whereas `"12" == 12` silently returns `False`. First convert input from `input()` with `int()` or `float()`.

## Povzetek

- Comparisons (`<`, `>`, `<=`, `>=`, `==`, `!=`) return `True` or `False`; compare `float` values with a tolerance.
- `if P:` executes the indented block only when `bool(P)` is `True`; `else:` catches everything else.
- `elif` chain: the first block with a true condition is executed, so the narrower conditions go first.
- Nesting with one outcome is equivalent to `and`; `and` and `or` use short-circuit evaluation, and we negate by De Morgan's laws.
- Convert input from `input()` into a number before you compare it.

## Za izpit

You must be able to state:

- the meaning of the statement `if P:` (evaluating `bool(P)`) and which built-in values are falsy;
- the theorem on the `if`/`elif`/`else` chain with all its conditions, and the proof that at most one block is executed, and with `else` exactly one;
- short-circuit evaluation of `and` and `or`, and why `n != 0 and x / n > 2` is a safe condition;
- De Morgan's laws with a truth-table proof, and the negation of a compound condition;
- the derivation of the equivalence between a nested `if` and a condition with `and`, the meaning of a chained comparison, and why we compare `float` values with a tolerance.

### Problem 1

The following function is given:

```python
def category(x, n):
    if n != 0 and x / n > 2:
        return "A"
    elif x > 10 or x / n < 0:
        return "B"
    elif not (x >= 0 and n > 0):
        return "C"
    else:
        return "D"
```

For the pairs $(x, n) = (6, 2)$, $(4, 3)$, $(-1, 2)$, $(-1, -1)$, $(12, 0)$ and $(10, 0)$, find what the function returns or which error it raises, and state which parts of the conditions are evaluated at all. Then justify that for $x > 0$ the function never returns “C”.

**Rešitev:**

1. $(6, 2)$: `2 != 0` and `6 / 2 = 3.0 > 2` are `True`. It returns “A”.
2. $(4, 3)$: `4 / 3 ≈ 1.33 > 2` is `False`; `4 > 10` and `4 / 3 < 0` are `False`; `4 >= 0 and 3 > 0` is `True`, its negation `False`. It returns “D” (`else`).
3. $(-1, 2)$: `-0.5 > 2` is `False`; `-1 > 10` is `False`, `-0.5 < 0` is `True`. It returns “B”.
4. $(-1, -1)$: `1.0 > 2` is `False`; `-1 > 10` and `1.0 < 0` are `False`; `-1 >= 0` is `False`, so `and` does not check `n > 0`, and `not` gives `True`. It returns “C”.
5. $(12, 0)$: `0 != 0` is `False`, so `and` does not divide. `12 > 10` is `True`, so `or` does not divide either. It returns “B”.
6. $(10, 0)$: the first condition is `False` without division; `10 > 10` is `False`, so `or` evaluates `10 / 0`: `ZeroDivisionError`.
7. For $x > 0$, `x >= 0` is true, so “C” requires $n \le 0$. For $n = 0$ the second condition returns “B” (if $x > 10$) or raises an error. For $n < 0$ we have $x / n < 0$, so at the latest the second condition returns “B”. “C” cannot be reached.
8. Answer: A, D, B, C, B and `ZeroDivisionError`; for $x > 0$ the function never returns “C”.

### Problem 2

Justify whether programs B and C are equivalent to program A, i.e. whether for every real number `m` they give the same `r` at the end.

```python
# A
if m < 0: r = "bright"
elif m <= 6: r = "visible"
else: r = "binoculars"

# B
r = "binoculars"
if m <= 6: r = "visible"
if m < 0: r = "bright"

# C
r = "binoculars"
if m < 0: r = "bright"
if m <= 6: r = "visible"
```

**Rešitev:**

1. A: by the theorem on the chain, the block of the first true condition is executed, so $m < 0$ gives “bright”, $0 \le m \le 6$ “visible”, $m > 6$ “binoculars”.
2. B: the separate `if` statements are both checked, and the last assignment stands. For $m < 0$ both are true, and the last one writes “bright”. For $0 \le m \le 6$ only the first is true: “visible”. For $m > 6$ “binoculars” remains. The same as A in all three cases, so A and B are equivalent.
3. C: for $m = -4.4$ the first `if` writes “bright”, then `-4.4 <= 6` is true and the second `if` overwrites this with “visible”. A gives “bright”, so C is not equivalent.
4. Answer: B is equivalent to A, C is not (counterexample $m = -4.4$). With separate `if` statements the wider condition must come first, in an `elif` chain the narrower one.

## Drugače: Korak za korakom s številkami

The `elif` chain for magnitude:

| $m$ | `m < 0` | `m <= 6` | output |
|---|---|---|---|
| $-4.4$ | `True` | not checked | Very bright |
| $0$ | `False` | `True` | Visible to the naked eye |
| $6$ | `False` | `True` | Visible to the naked eye |
| $6.1$ | `False` | `False` | You need binoculars |

Boundary inputs: `0 < 0` is false (a strict inequality does not include the boundary), whereas `6 <= 6` is true. Test the value at the boundary and just above it.

## Drugače: Uporaba v stroki

The controller of a laboratory reactor, every second: `if T > T_max:` switches the heater off, `elif T < T_min:` switches it on, otherwise it changes nothing. The band between the limits (hysteresis) prevents the relay from switching all the time. In measurements, `if n > 0 and total / n > limit:` protects against division by zero.

## Preveri se

? What do the signs `=`, `==` and `!=` mean in Python?
- `=` compares, `==` assigns, `!=` tests for inequality
~ The roles are swapped.
+ `=` assigns, `==` tests for equality, `!=` tests for inequality
- all three compare, just in different ways
~ `m = 6` writes $6$ into `m` and does not return `True` or `False`.
> `m = 6` stores a value, `m == 6` and `m != 6` compare.

? A program prints “You clear it” if `h * 9.81 / 1.62 > 300`. What must the jump `h` on Earth be at least?
- about $300\,\mathrm{cm}$
~ That is the limit on the Moon; on Earth the jump is six times lower.
+ about $50\,\mathrm{cm}$
- about $1800\,\mathrm{cm}$
~ You multiplied the limit by $6$ instead of dividing.
- about $6\,\mathrm{cm}$
~ $6$ is the ratio of the accelerations due to gravity, not the height of the jump.
> $9.81 / 1.62 \approx 6$, so we need $h > 300 / 6 = 50\,\mathrm{cm}$ (more precisely $49.5\,\mathrm{cm}$).

? In the chain `if m <= 6:` … `elif m < 0:` … the second block is never executed. Why?
- Because `elif` works only with `==`.
~ `elif` accepts any condition.
- Because Python checks the `elif` only if the first condition is `True`.
~ Exactly the opposite: only when the previous one is `False`.
+ Because every $m < 0$ already satisfies the condition $m \le 6$ and the first block is executed.
> Only the first true block is executed, so the narrower condition goes first.

? The program is `if T >= -5:` `print("Launch")` `else:` `print("Frost")`. At which temperature does it print “Frost”?
- $T = -5$
~ `-5 >= -5` is `True`, because `>=` includes the boundary.
- $T = 0$
~ $0 \ge -5$ holds, the output is “Launch”.
+ $T = -6$
- $T = 5$
~ $5 \ge -5$ holds.
> `else` is executed for $T < -5$; of the options given, this is only $-6$.

? You write a nested `if is_night:` with an inner `if cloud_cover < 30:` `print("Observe!")` (without `else`) as a single `if`. Which condition is equivalent?
- `if is_night or cloud_cover < 30:`
~ With `or` it would print “Observe!” also during the day under a clear sky.
+ `if is_night and cloud_cover < 30:`
- `if is_night == cloud_cover < 30:`
~ This is the comparison chain `is_night == cloud_cover and cloud_cover < 30`, which makes no sense.
> The inner block is executed only when both conditions are `True`.

:::simboli
h | height of the jump on Earth | | cm | input to the program
h_\text{Moon} | height of the jump on the Moon | h_\text{Moon} = h \cdot \dfrac{9.81}{1.62} | cm | about six times higher than on Earth
m | apparent magnitude | | – | a smaller number means a brighter object
m_1, m_2, m_3 | apparent magnitudes of the three objects | | – | inputs for the elif chain
v | wind speed | | m/s | limit 15 m/s
T | temperature | | ^\circ\mathrm{C} | limit $-5\,^\circ\mathrm{C}$
:::
