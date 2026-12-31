---
izvirnik: 209c2eede8cc
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You drop a small ball from a height of $1\,\mathrm{m}$ onto a hard table. At each bounce it loses some of its energy: with a coefficient of restitution $e = 0.8$ it rises only to $0.8^2 = 0.64$ of the previous height. An ideal ball would therefore bounce **infinitely many times**, and yet all these bounces together last only a finite time, about four seconds for this height. In the laboratory you can hear it: the impacts follow each other faster and faster until they turn into a buzz and fall silent.

How many bounces are higher than a centimetre? What distance does the ball travel by the end? On paper you would calculate bounce after bounce. A program, however, can repeat the same step as many times as needed, counting and adding as it goes. This is what **loops** are for: `while` repeats as long as a condition holds, `for` repeats for each element of a sequence, `break` ends a loop early. You will use them to process measurements, simulate motion, search for solutions of equations and check formulas.

## Razlaga

### First an example

A program for the ball from the introduction: which bounce in order is the first one lower than $1\,\mathrm{cm}$?

```python
h = 1.0        # height in metres
n = 0          # number of bounces
while h >= 0.01:
    h = h * 0.64
    n = n + 1
print(n, h)
```

The program prints `11 0.007378697629483823`. What happened is shown by a **trace table**, the state of the variables after each iteration:

| iteration | `h` before → condition | `h` after | `n` after |
|---|---|---|---|
| 1 | $1.0$ → `True` | $0.64$ | $1$ |
| 2 | $0.64$ → `True` | $0.4096$ | $2$ |
| 3 | $0.4096$ → `True` | $0.2621$ | $3$ |
| … | … | … | … |
| 11 | $0.0115$ → `True` | $0.0074$ | $11$ |
| – | $0.0074$ → `False` | end | $11$ |

From the example we can read off four things that hold for every `while` loop:

1. The variables that the loop changes (`h`, `n`) must have a value **before** the loop.
2. The condition is checked **before each** iteration, including the first.
3. The body must eventually change the condition, otherwise the loop never ends.
4. After the loop the condition no longer holds (here: `h < 0.01`).

We can check the result with mathematics: after $n$ bounces $h = 0.64^n$; we are looking for the smallest $n$ with $0.64^n < 0.01$, that is, $n > \ln 0.01/\ln 0.64 \approx 10.3$, so $n = 11$. ✓ The eleventh bounce is therefore the first below $1\,\mathrm{cm}$; $10$ bounces are higher than a centimetre.

### The `while` loop

**Rule (meaning of the `while` loop).** Let `P` be an expression and `B` the indented block under `while P:`. Python evaluates `bool(P)`. If it is `True`, it executes `B` and returns to the beginning (evaluates `P` again); if it is `False`, it continues after the loop. One completed round of the body is called an **iteration**.

The body may also be executed zero times: if the condition is false right at the start, Python skips the block. If, however, the body never changes the condition, we get an **infinite loop**; you interrupt the program with Ctrl + C.

**When does a loop end?** We know for certain that a `while` loop ends if we find a **measure of progress**: an integer quantity that is non-negative during execution and decreases by at least $1$ in each iteration. Since a non-negative integer cannot keep decreasing for ever, the number of iterations is finite. For the ball this is, for example, the number of multiplications by $0.64$ still needed for `h` to fall below $0.01$ ($11$ before the loop). Less formally: `h` is multiplied by $0.64 < 1$ in each iteration and therefore falls below any positive limit.

:::premisli
In the program for the ball you replace the factor `0.64` with `1.0` (a perfectly elastic ball). What happens when you run the program, and why?
---
The program never ends. `h` stays $1.0$, the condition `h >= 0.01` is always `True`, and `n` grows without end. The measure of progress does not decrease; this is an infinite loop.
:::

### The `for` loop and `range`

When we know in advance how many times we repeat, the `for` loop is clearer:

```python
for i in range(5):
    print(i, i * i)
```

prints the lines `0 0`, `1 1`, `2 4`, `3 9`, `4 16`. The `for` loop assigns each element of the sequence to the variable `i` in turn and executes the body for each. A sequence of numbers is given by `range`:

| call | values |
|---|---|
| `range(5)` | $0, 1, 2, 3, 4$ |
| `range(2, 6)` | $2, 3, 4, 5$ |
| `range(3, 20, 4)` | $3, 7, 11, 15, 19$ |
| `range(10, 0, -3)` | $10, 7, 4, 1$ |

`range(a, b, k)` starts at `a`, keeps adding `k` and stops **before** `b` (`b` is not included). For $k > 0$ and $a < b$ the number of iterations is $\lceil (b - a)/k\rceil$ (rounded up); in the table above there are, in order, $5$, $4$, $5$ and $4$ iterations. The upper limit, which is not included, is the most common source of *off-by-one* errors.

A `for` loop can also run over the characters of a string: `for c in "DNA":` assigns `"D"`, `"N"`, `"A"` to `c` in turn. You will meet other collections (lists) in the next lesson.

Every `for` loop over `range(a, b, k)` with $k > 0$ can be written with `while`:

```python
i = a
while i < b:
    # body
    i = i + k
```

The reverse does not always work: for the ball we do not know the number of iterations in advance, so `while` is the natural choice.

### Counting and adding

You will use two patterns in almost every program with a loop.

**Accumulator.** Before the loop `s = 0`; in each iteration `s = s + x` (in short `s += x`). After the loop `s` is the sum of all the `x`.

**Counter.** Before the loop `n = 0`; in an iteration where a condition holds, `n += 1`. After the loop `n` is the number of iterations in which the condition held.

The sum of the numbers from $1$ to $100$:

```python
s = 0
for k in range(1, 101):
    s += k
print(s)        # 5050
```

**Rule (loop invariant).** A statement that holds before the first iteration and is preserved by every iteration also holds after the loop. For the program above the invariant is: “after the iteration with counter $k$, `s` $= 1 + 2 + \dots + k$”.

**Proof of correctness.** Before the first iteration `s = 0`, the sum of an empty sequence. If after the iteration with $k - 1$ we have `s` $= 1 + \dots + (k - 1)$, then after the iteration with $k$ we have `s` $= 1 + \dots + (k - 1) + k$. After the last iteration ($k = 100$) we therefore have `s` $= 1 + \dots + 100 = 100 \cdot 101/2 = 5050$. $\square$ This is mathematical induction written as a program.

A common trap: the initial value of the accumulator must be set **before** the loop; if you write `s = 0` in the body, the sum is erased in every iteration.

### `break` and `continue`

`break` immediately ends the **nearest** loop that contains it, and the program continues after that loop. `continue` skips the rest of the current iteration and starts the next one. A common pattern is a loop that ends “somewhere in the middle”:

```python
while True:
    line = input("Measurement (empty to finish): ")
    if line == "":
        break
    # process the measurement
```

`while True` would be an infinite loop, but `break` ends it when the user enters an empty line. Such a *sentinel* is suitable when the number of data items is not known in advance.

:::premisli
In a nested loop (a loop inside a loop) the inner loop contains `break`. Does the outer loop end too? What if you replace `break` with `continue`?
---
No. `break` ends only the nearest, inner loop; the outer one continues with its next iteration and the inner one starts again from the beginning. `continue` in the inner loop skips only the rest of the current inner iteration; the inner loop carries on.
:::

## Rešeni primeri

### Example 1 (easier)

Use a program to calculate the sum of the numbers from $1$ to $100$, and check the result with Gauss's formula $n(n + 1)/2$.

**Podatki:** the numbers from $1$ to $n = 100$
**Iščemo:** the sum $s$ and a check

:::formula
accumulator: `s = 0` before the loop, `s += k` in the loop `for k in range(1, n + 1)`; check $s = \dfrac{n(n + 1)}{2}$
:::

**Rešitev:**

1. The upper limit of `range` is not included, so for $100$ we need `range(1, 101)`:

```python
n = 100
s = 0
for k in range(1, n + 1):
    s += k
print(s)
```

2. The loop is executed $101 - 1 = 100$ times, and `s` becomes in turn $1, 3, 6, 10, \dots$
3. The program prints `5050`.
4. Check: $100 \cdot 101/2 = 5050$. ✓
5. Answer: the sum is $5050$. With `range(1, 100)` you would get $4950$, an off-by-one error.

### Example 2

In a lab class you enter the measured periods of a pendulum in seconds until you enter an empty line. The program should print the number of measurements, the mean, the largest value and how many measurements are longer than $2.0\,\mathrm{s}$. What does it print for the inputs $2.03$; $1.98$; $2.07$; $2.01$; $1.95$ (then empty)?

**Podatki:** measurements $2.03$; $1.98$; $2.07$; $2.01$ and $1.95\,\mathrm{s}$, an empty line to finish, limit $2.0\,\mathrm{s}$
**Iščemo:** the number of measurements, the mean, the largest value, the number above the limit

:::formula
`while True` with `break` at an empty line; counter `n += 1`; accumulator `s += t`; largest: `if t > mx: mx = t`; mean $\bar t = s/n$
:::

**Rešitev:**

1. The program:

```python
n = 0
s = 0.0
above = 0
mx = None
while True:
    v = input("t (s): ")
    if v == "":
        break
    t = float(v)
    n += 1
    s += t
    if mx is None or t > mx:
        mx = t
    if t > 2.0:
        above += 1
if n > 0:
    print(n, s / n, mx, above)
```

2. `mx = None` means “no measurement yet”; at the first measurement the condition `mx is None` makes sure that `mx` gets the first value. The initial value `0` would be wrong if all the data were negative.
3. Iterations: `n` grows to $5$, `s` to $2.03 + 1.98 + 2.07 + 2.01 + 1.95 = 10.04$.
4. The largest value is $2.07$; above $2.0$ are $2.03$; $2.07$ and $2.01$, so `above` $= 3$.
5. Mean: $10.04/5 = 2.008$.
6. The condition `if n > 0` prevents division by zero if the user enters an empty line straight away.
7. Answer: the program prints `5 2.008 2.07 3`.

### Example 3 (harder)

You drop a ball from a height of $h_0 = 2.0\,\mathrm{m}$; the coefficient of restitution is $e = 0.8$, so each successive peak is $e^2 = 0.64$ of the previous one, and the time of fall from a height $h$ is $\sqrt{2h/g}$. Write a program that adds up the total distance and the total time of motion until the height of the bounce falls below $1\,\mathrm{mm}$, and counts these bounces. Compare the result with the sum of an infinite geometric series. $g = 9.81\,\mathrm{m/s^2}$.

**Podatki:** $h_0 = 2.0\,\mathrm{m}$, $e = 0.8$, limit $0.001\,\mathrm{m}$, $g = 9.81\,\mathrm{m/s^2}$
**Iščemo:** the number of bounces, the distance $s$, the time $t$; comparison with the infinite series

:::formula
each bounce: $h \leftarrow e^2h$, distance $+2h$, time $+2\sqrt{2h/g}$; infinite: $s_\infty = h_0\dfrac{1 + e^2}{1 - e^2}$, $t_\infty = t_0\dfrac{1 + e}{1 - e}$, $t_0 = \sqrt{2h_0/g}$
:::

**Rešitev:**

1. The first fall gives the distance $h_0$ and the time $t_0 = \sqrt{2 \cdot 2.0/9.81}\,\mathrm{s} \approx 0.639\,\mathrm{s}$. Each bounce adds the distance up and down ($2h$) and twice the time of fall from the height $h$.
2. The program (`break` ends the loop when the bounce is too low; only a bounce that is not below the limit is counted):

```python
import math
g, h0, e = 9.81, 2.0, 0.8
h = h0
distance = h0
time = math.sqrt(2 * h0 / g)
bounces = 0
while True:
    h = h * e * e
    if h < 0.001:
        break
    bounces += 1
    distance += 2 * h
    time += 2 * math.sqrt(2 * h / g)
print(bounces, distance, time)
```

3. Number of bounces: $0.64^n \cdot 2.0 \geq 0.001$ holds up to $n = 17$ ($0.64^{17} \cdot 2.0 \approx 0.0010$), and for $n = 18$ the height is below $1\,\mathrm{mm}$. The program prints `17`.
4. The distance printed is about $9.108\,\mathrm{m}$, the time about $5.63\,\mathrm{s}$.
5. Infinite series: $s_\infty = 2.0 \cdot 1.64/0.36\,\mathrm{m} \approx 9.111\,\mathrm{m}$; $t_\infty = 0.639 \cdot 1.8/0.2\,\mathrm{s} \approx 5.75\,\mathrm{s}$.
6. The distance agrees to three significant figures, because the terms decrease as $0.64^n$. The time, however, falls short by about $0.12\,\mathrm{s}$: the time terms decrease only as $0.8^n$, so the remainder of the series is larger.
7. Answer: $17$ bounces above $1\,\mathrm{mm}$, distance about $9.11\,\mathrm{m}$, time about $5.63\,\mathrm{s}$; infinitely many bounces would give $9.111\,\mathrm{m}$ and $5.75\,\mathrm{s}$, a finite time for infinitely many bounces.

### Example 4: your turn

Use a `while` loop to calculate the sum of the digits of the number $2026$ and to count how many digits it has. Use the remainder on division by $10$ (the last digit) and integer division by $10$ (removes the last digit).

**Podatki:** $x = 2026$
**Iščemo:** the sum of the digits $s$ and the number of digits $k$

:::formula
`while x > 0:` `s += x % 10`, `x //= 10`, `k += 1`
:::

**Rešitev:**

1. The program:

```python
x = 2026
s = 0
k = 0
while x > 0:
    s += x % 10
    x //= 10
    k += 1
print(s, k)
```

2. The measure of progress is `x`: it is a non-negative integer and decreases in each iteration, so the loop ends.
3. First iteration: `x % 10` is `6`, `s` becomes $6$, `x` becomes $202$, `k` becomes $1$.
4. Your turn: continue the trace table to the end and state the output.

:::premisli
What does the program print?
---
Second iteration: `s` $= 6 + 2 = 8$, `x` $= 20$, `k` $= 2$. Third: `s` $= 8 + 0 = 8$, `x` $= 2$, `k` $= 3$. Fourth: `s` $= 10$, `x` $= 0$, `k` $= 4$. The condition `0 > 0` is `False`. Output `10 4`. For $x = 0$ the program would print `0 0`: the digit $0$ would be missed, which is an edge case.
:::

## Pogoste napake

- **Infinite loop.** The body does not change the variable in the condition (a forgotten `n += 1` or `h = h * 0.64`). Before you run it, find the measure of progress.
- **Off-by-one error with `range`.** `range(1, 100)` does not contain $100$. Check the number of iterations with $\lceil (b - a)/k\rceil$ or with a small example.
- **Accumulator in the body.** `s = 0` inside the loop erases the sum in every iteration; initial values go before the loop.
- **Wrong indentation.** A `print` with the same indentation as the body is executed in every iteration, not just once after the loop.
- **`break` ends all loops.** It ends only the nearest one; to leave a nested loop you need a flag or a function with `return`.

## Povzetek

- `while P:` repeats the body as long as `P` is true; the condition is checked before each iteration; a measure of progress is needed.
- `for x in sequence:` executes the body for each element; `range(a, b, k)` gives $a, a + k, \dots$ up to (but not including) $b$.
- Accumulator `s = 0` and counter `n = 0` before the loop, `s += x`, `n += 1` in the loop.
- A loop invariant proves correctness (induction on the iterations).
- `break` ends the nearest loop, `continue` skips the rest of the iteration; `while True` with `break` for an unknown number of data items.

## Za izpit

You must be able to state:

- the exact meaning of the `while` and `for` loops and when the body is executed zero times;
- how to write a `for` over `range` with `while`, and how many iterations `range(a, b, k)` gives;
- the concept of a loop invariant and the proof by induction that the accumulator is correct;
- the concept of a measure of progress and why it guarantees that a loop ends;
- how `break` and `continue` work, including in nested loops.

### Problem 1

The sum $1 + \frac{1}{4} + \frac{1}{9} + \dots$ tends to $\pi^2/6 \approx 1.6449$. (a) Write a program that finds the smallest $n$ for which the partial sum $S_n = \sum_{k=1}^{n} 1/k^2$ exceeds $1.64$, and prints $n$ and $S_n$. (b) What happens if you change the limit to $1.65$? Correct the program so that in every case it ends after at most $10^6$ terms and says whether it has reached the limit.

**Rešitev:**

1. (a) We do not know how many terms we need, so `while`:

```python
S = 0.0
k = 0
while S <= 1.64:
    k += 1
    S += 1 / k**2
print(k, S)
```

2. Invariant: after each iteration `S` $= S_k$. Since the terms are positive, `S` is strictly increasing.
3. The program prints `203 1.6400200718...`: $S_{202} \leq 1.64 < S_{203}$. The estimate is confirmed by the remainder of the series, which is about $1/n$: $1.6449 - 1.64 \approx 0.0049$, so $n \approx 1/0.0049 \approx 204$.
4. (b) For the limit $1.65 > \pi^2/6$ the sum never exceeds the limit: the condition stays true and the loop does not end. Positive terms do not guarantee progress towards a target that cannot be reached.
5. The correction, with a limit on the number of terms:

```python
limit = 1.65
S = 0.0
k = 0
reached = False
while k < 10**6:
    k += 1
    S += 1 / k**2
    if S > limit:
        reached = True
        break
print(k, S, reached)
```

6. The measure of progress is now $10^6 - k$, which is non-negative and decreases by $1$ in each iteration, so the loop is guaranteed to end. For the limit $1.65$ it prints `1000000`, a sum of about $1.644933$ and `False`.
7. Answer: (a) $n = 203$, $S_n \approx 1.64002$; (b) without a restriction, an infinite loop; with a counter and `break` the program ends and says that it has not reached the limit.

### Problem 2

Describe precisely the meaning of the `while` loop. For the program that adds $1 + 2 + \dots + n$ with the loop `for k in range(1, n + 1)`, state the loop invariant and prove by induction that after the loop `s` $= n(n + 1)/2$ holds. Show how to write the same with `while`, and prove that this loop ends. Justify how many iterations `range(a, b, k)` makes for $k > 0$.

**Rešitev:**

1. Meaning: evaluate `bool(P)`; if `True`, execute the body and repeat; if `False`, continue after the loop.
2. Invariant: after the iteration with counter $k$, `s` $= 1 + 2 + \dots + k$.
3. Induction: before the first iteration `s` $= 0$ (an empty sum). If it holds for $k - 1$, then after the iteration `s` $= (1 + \dots + (k - 1)) + k$. After the iteration $k = n$, `s` $= 1 + \dots + n$, which by Gauss's formula is $n(n + 1)/2$.
4. With `while`: `s = 0`, `k = 1`, `while k <= n:` `s += k`, `k += 1`.
5. Measure of progress: $n + 1 - k$ is a non-negative integer before each iteration (because `k <= n`) and decreases by $1$ in the iteration; so there are at most $n$ iterations.
6. Iterations of `range(a, b, k)`: the values are $a + ik$ for $i = 0, 1, \dots$, as long as $a + ik < b$, that is, $i < (b - a)/k$. The number of integers $i \geq 0$ with this property is $\lceil (b - a)/k\rceil$ (none for $a \geq b$).

### Problem 3

What does the program print? Justify your answer by describing the iterations.

```python
for i in range(1, 5):
    for j in range(1, 5):
        if j == i:
            continue
        if i * j > 6:
            break
        print(i, j)
```

**Rešitev:**

1. `continue` skips a pair of equal numbers, `break` ends the **inner** loop when the product exceeds $6$; the outer loop continues.
2. `i = 1`: `j = 1` skipped; `j = 2`, `3`, `4` give the products $2$, $3$, $4$; output `1 2`, `1 3`, `1 4`.
3. `i = 2`: `j = 1` ($2$) output `2 1`; `j = 2` skipped; `j = 3` ($6$, not greater than $6$) output `2 3`; `j = 4` ($8 > 6$) `break`.
4. `i = 3`: `j = 1` ($3$) output `3 1`; `j = 2` ($6$) output `3 2`; `j = 3` skipped; `j = 4` ($12$) `break`.
5. `i = 4`: `j = 1` ($4$) output `4 1`; `j = 2` ($8$) `break`.
6. Answer: eight lines, `1 2`, `1 3`, `1 4`, `2 1`, `2 3`, `3 1`, `3 2`, `4 1`.

## Drugače: Z analogijo

**`while` as filling a swimming pool.** The attendant opens the valve and every few minutes looks to see whether the water has reached the line. As long as it has not, he leaves the valve open and looks again. He does not know in advance how many times he will look. If he forgets to open the valve (the body does not change the state), he keeps looking for ever: an infinite loop.

**`for` as checking test tubes in a rack.** The technician takes each test tube in turn, sticks a label on it and puts it back. The number of steps is fixed by the number of test tubes in the rack. `range(a, b, k)` is a rack with labelled places from $a$ up to (but not including) $b$ in steps of $k$.

**The accumulator as a till.** At the start of the day you empty the till (`s = 0`), and at each purchase you add the amount. If you emptied it at each purchase (`s = 0` in the body), only the last amount would be left in it in the evening.

**`break` as an emergency stop.** A conveyor belt runs until a condition stops it. A sensor that detects a fault in the middle of a cycle stops the belt immediately, not only at the end of the cycle.

## Drugače: Korak za korakom s številkami

How many times is the body executed, and what does the program print?

```python
s = 0
for k in range(0, 10, 3):
    s += k
print(s)
```

1. **Values of `range(0, 10, 3)`:** $0$, $3$, $6$, $9$; the next would be $12 \geq 10$, so no. Iterations: $\lceil 10/3\rceil = 4$.
2. **Iteration 1:** `k = 0`, `s` $= 0 + 0 = 0$.
3. **Iteration 2:** `k = 3`, `s` $= 0 + 3 = 3$.
4. **Iteration 3:** `k = 6`, `s` $= 3 + 6 = 9$.
5. **Iteration 4:** `k = 9`, `s` $= 9 + 9 = 18$.
6. **After the loop:** `print` is not indented, so it is executed once and prints `18`.
7. **Preizkus:** $0 + 3 + 6 + 9 = 18$. ✓

## Drugače: Bolj natančno

**`else` with a loop.** Python also allows `else` after a loop: the `else` block is executed when the loop ends **without** `break` (the `while` condition becomes false or `for` uses up the sequence). The flag `reached` from Problem 1 could be replaced by an `else:` after the loop that prints “limit not reached”.

**Floating point in loops.** Adding `0.1` ten times gives `0.9999999999999999`, not `1.0`, because $0.1$ is not exact in binary. The loop `while x != 1.0: x += 0.1` therefore never ends. Do not write loop conditions with `float` numbers using `==` or `!=`; use `<`, `<=` or an integer counter, and calculate the value as `x = k * 0.1`.

**Time complexity.** Two nested loops with $n$ iterations each execute the inner body $n^2$ times. For $n = 10^4$ this is $10^8$ iterations, a few tens of seconds for Python. So with large data it matters how many times the body is executed, not only whether the program is correct. The NumPy library does the same work with operations on whole arrays, without loops in Python, much faster.

**Partial correctness and termination.** The invariant proves that the result is correct **if** the loop ends (partial correctness); the measure of progress proves that it ends. Only both together give total correctness. For some loops nobody knows how to prove termination: for the Collatz loop (`n = n // 2` for even, `n = 3 * n + 1` for odd, as long as `n != 1`) it is an open question whether it ends for every initial $n$.

## Preveri se

? In an oral exam a student says: “My loop has the measure of progress `n - i`.” What does this claim?
- That `n - i` is printed in every iteration.
~ A measure of progress is not an output but a quantity for proving that a loop ends.
+ That `n - i` is a non-negative integer that decreases in every iteration, so the loop ends.
- That after the loop `n - i` equals the sum.
~ That would be an invariant (a statement about the result), not a measure of progress.
> A measure of progress is a non-negative integer that decreases by at least $1$ in every iteration; so the loop cannot run for ever.

? Put the lines of a program for the mean of $n$ entered numbers in the correct order: (A) `s += float(input())`, (B) `print(s / n)`, (C) `s = 0`, (D) `for i in range(n):`.
- D, C, A, B
~ `s = 0` in the body or right after the loop header would keep resetting the sum; the initial value goes before the loop.
+ C, D, A, B
- C, D, B, A
~ A `print` before the addition would print the mean before all the numbers have been read; the output goes after the loop.
> First the accumulator (C), then the loop (D) with the addition in the body (A, indented), and the output (B) without indentation after the loop.

? What happens if you forget the line `h = h * 0.64` in the program for the ball?
- The program prints `0 1.0`.
~ The condition `1.0 >= 0.01` is true, so the body is executed at least once; `n` increases.
- The program reports an error.
~ Syntactically everything is correct; Python does not recognise that the condition never changes.
+ The loop never ends, `n` grows without limit.
> `h` stays $1.0$, the condition is always true. There is no measure of progress, so the loop is infinite.

? How many times is the body of the loop `for k in range(3, 20, 4):` executed?
- $4$
~ You forgot the last value $19$, which is still less than $20$.
+ $5$
- $17$
~ $17 = 20 - 3$ is the number of iterations with step $1$; with step $4$ there are far fewer.
> The values are $3, 7, 11, 15, 19$; $\lceil 17/4\rceil = 5$.

? What does the program `s = 0`, `for k in range(1, 6):`, `    if k % 2 == 0:`, `        continue`, `    s += k`, `print(s)` print?
- $15$
~ That is the sum of all the numbers from $1$ to $5$; `continue` skips the even ones.
- $6$
~ That is the sum of the even numbers $2 + 4$; those are exactly the ones `continue` skips.
+ $9$
> Only the odd ones are added: $1 + 3 + 5 = 9$.

:::simboli
n | number of bounces (iterations) | | –
h | height | | m
h_0 | initial height | | m
e | coefficient of restitution | | –
g | acceleration due to gravity | | m/s^2
s | accumulator (sum, distance) | | –
s_\infty | distance for infinitely many bounces | s_\infty = h_0\frac{1 + e^2}{1 - e^2} | m
t_\infty | time for infinitely many bounces | t_\infty = t_0\frac{1 + e}{1 - e} | s
t_0 | time of the first fall | t_0 = \sqrt{2h_0/g} | s
\bar t | mean period | \bar t = \frac{s}{n} | s
S_n | partial sum | S_n = \sum_{k=1}^{n} \frac{1}{k^2} | –
k | iteration counter | | –
x | number being processed | | –
:::
