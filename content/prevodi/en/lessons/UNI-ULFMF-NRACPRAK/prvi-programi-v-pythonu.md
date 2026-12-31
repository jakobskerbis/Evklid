---
izvirnik: 4e5fd4309d74
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

First a puzzle, without any theory. What does this program print?

```python
a = 5
b = a
a = a + 1
print(b)
```

Write down your prediction before you read on. One group guesses $6$, because “`a` and `b` are linked”. The other guesses $5$. The correct answer is $5$, and the reason is the heart of the first idea of programming: the **variable**.

A phone works with such variables at every moment: battery percentage, number of steps, megabytes used. An app remembers values, repeats them in a loop and encloses its work in functions. These are exactly the three building blocks you will meet here. In a spreadsheet you entered formulas into cells. In Python you write the same calculations as a program. You run it from the command line with `python3 program.py`, even on thousands of data values.

## Razlaga

**1. A variable is a name for a value.** The line `a = 5` is not an equation. It means: “calculate the right-hand side and store the result under the name `a`”. This is why the sign `=` is called **assignment**. The line `b = a` takes the *current* value of `a`, that is $5$, and stores it under `b`. When we then increase `a`, `b` does not find out about it. It is like copying a number in a spreadsheet with *Paste values*: the copy does not change with the original.

Let us trace the program line by line:

| Line | `a` | `b` |
|---|---|---|
| `a = 5` | $5$ | – |
| `b = a` | $5$ | $5$ |
| `a = a + 1` | $6$ | $5$ |

In mathematics, writing `a = a + 1` would make no sense. In a program it means: take the old `a`, add $1$, store it back under `a`.

Values have a **type**. An integer (`int`) is `80`, a decimal number (`float`) is `3.5` (with a point, not a comma!), text (`str`) is in quotation marks: `"Battery"`. The type matters: `5 + 3` is `8`, but `"5" + "3"` is `"53"`, because the two pieces of text are joined together.

**2. Notice the pattern in loops.** A `for` loop repeats the indented lines (more about indentation in point 3) for every value from a sequence. `range` gives a sequence of numbers. Run these three little programs in your head and look at the output:

| Program | Prints |
|---|---|
| `for i in range(3): print(i)` | `0 1 2` |
| `for i in range(5): print(i)` | `0 1 2 3 4` |
| `for i in range(2, 6): print(i)` | `2 3 4 5` |

(The output is written on one line; `print` actually prints each number on its own line.)

:::premisli
What do all three have in common? How many numbers does `range(2, 6)` give, and which number is missing? Predict what `range(4, 7)` prints.
---
The starting number is included, the end number is not. `range(2, 6)` gives $6 - 2 = 4$ numbers, $6$ is missing. So `range(4, 7)` prints `4 5 6`. If you do not write the start, counting begins at $0$.
:::

This is the rule: **`range(a, b)` gives the integers from $a$ to $b - 1$, $b - a$ numbers in all (if $a < b$; otherwise the range is empty).** `range(n)` is short for `range(0, n)` and gives exactly $n$ repetitions.

A loop can also go through a **list** (values in square brackets, separated by commas):

```python
transfers = [120, 340, 95]
total = 0
for mb in transfers:
    total = total + mb
print(total)
```

The variable `total` is an **accumulator**: it starts at $0$ and grows in every step. This is the same idea as `SUM` in a spreadsheet, except that you see every step.

**3. Indentation is part of the program.** The body of a loop consists of the lines indented by four spaces below the line with the colon. When the indentation ends, the loop ends. `print(total)` above is not indented, so it is executed once, after the loop.

:::premisli
What would the program print if `print(total)` were indented in the same way as `total = total + mb`?
---
It would print the running total three times: `120`, `460`, `555`. An indented `print` is part of the loop body, so it is executed in every step.
:::

**4. The `while` loop: repeat as long as it holds.** Sometimes you do not know in advance how many times to repeat. The loop `while condition:` repeats its body as long as the condition is true. We write comparisons with `<`, `>`, `<=`, `>=`, `==` (equal; two equals signs, because one equals sign is already assignment) and `!=` (not equal). If the condition never becomes false, the loop runs forever; you stop it with `Ctrl+C`.

**5. A function packages a procedure.** When you need the same calculation several times, you write it as a **function**:

```python
def remaining(battery, usage, hours):
    return battery - usage * hours
```

The line with `def` gives the function a name and **parameters** in brackets. `return` gives the result back to whoever called the function. The call `remaining(80, 12, 3)` puts the **arguments** $80$, $12$ and $3$ in place of the parameters and returns a value that you can store: `x = remaining(80, 12, 3)`.

Note the difference: `print` shows a value on the screen, `return` passes it on. A function without `return` returns the special value `None` (nothing).

## Rešeni primeri

### Example 1 (easier): variables

A phone has $80\,\%$ battery. Navigation uses $12\,\%$ per hour. What does the program print?

```python
battery = 80
usage = 12
battery = battery - 3 * usage
print(battery)
```

**Podatki:** initial value `battery = 80`, `usage = 12`, we subtract the usage for $3$ hours
**Iščemo:** the printed value of `battery`

:::formula
Assignment: first calculate the right-hand side with the *old* values, then store the result under the name on the left.
:::

**Rešitev:**

1. After the first two lines `battery` is $80$ and `usage` is $12$.
2. Right-hand side of the third line: multiplication comes first, $3 \cdot 12 = 36$.
3. Then $80 - 36 = 44$; this is stored back in `battery`.
4. Answer: the program prints `44`; after three hours of navigation $44\,\%$ of the battery is left.

### Example 2: a loop with an accumulator

A phone records the data transferred on each day of the week (in MB): $120$, $340$, $95$, $410$, $260$, $180$, $75$. Write a program that calculates the weekly usage, and say what it prints.

**Podatki:** the list `transfers = [120, 340, 95, 410, 260, 180, 75]`, $7$ days, unit MB
**Iščemo:** the program and the total usage printed

:::formula
Accumulator: `total = 0`, then in the loop `total = total + mb`, printing after the loop.
:::

**Rešitev:**

1. The program:

```python
transfers = [120, 340, 95, 410, 260, 180, 75]
total = 0
for mb in transfers:
    total = total + mb
print(total)
```

2. The loop goes through $7$ values. The accumulator grows: $120$, $460$, $555$, $965$, $1225$, $1405$, $1480$.
3. We check by adding: $120 + 340 + 95 + 410 + 260 + 180 + 75 = 1480$.
4. `print` is not indented, so it is executed once, after the loop.
5. Answer: the program prints `1480`; the phone transferred $1480\,\mathrm{MB}$ in the week.

### Example 3 (harder): a function with a `while` loop

Write a function `hours(battery, usage)` that returns the number of hours after which the battery falls below $20\,\%$. What does the call `hours(100, 15)` return?

**Podatki:** initial battery $100\,\%$, usage $15\,\%$ per hour, limit $20\,\%$
**Iščemo:** the function and the value of `hours(100, 15)`

:::formula
Repeat as long as `battery >= 20`: subtract the usage and add one hour. At the end return the counter of hours.
:::

**Rešitev:**

1. We do not know in advance how many hours there will be, so we use `while`. We also need a counter of hours, which starts at $0$.

```python
def hours(battery, usage):
    h = 0
    while battery >= 20:
        battery = battery - usage
        h = h + 1
    return h
```

2. Let us trace the call `hours(100, 15)`. After each hour the battery is: $85$, $70$, $55$, $40$, $25$, $10$.
3. After the sixth hour it is $25 - 15 = 10$, which is less than $20$. The condition no longer holds, and the loop stops at `h` $= 6$.
4. `return h` returns the value; only `print(hours(100, 15))` prints it.
5. Answer: the function returns $6$; the battery falls below $20\,\%$ in the sixth hour.

### Example 4: your turn

You call the same function for a tablet: `hours(80, 25)`. What does it return?

**Podatki:** `battery = 80`, `usage = 25`, limit $20\,\%$
**Iščemo:** the value of `hours(80, 25)`

:::formula
The same function `hours` as in Example 3.
:::

**Rešitev:**

1. The condition at the start: $80 \geq 20$ holds, the loop begins.
2. After the first hour: $80 - 25 = 55$, `h` is $1$. Continue on your own: write down the battery value after each hour until the condition fails.

:::premisli
What does `hours(80, 25)` return?
---
It returns $3$. The battery goes $80 \to 55 \to 30 \to 5$. When it is $5$, the condition $5 \geq 20$ no longer holds, and the counter is then $3$.
:::

## Pogoste napake

- **`=` as an equation.** Anyone who reads `b = a` as “equal forever” expects `b` to change with `a`. Assignment stores only the *current* value. Fix: write down a table of values at every line.
- **`range(5)` contains $5$.** No: `range(5)` gives `0 1 2 3 4`. Anyone who counts to $5$ gets one repetition too many (e.g. the sum $15$ instead of $10$). Fix: the end is not included, there are `b - a` repetitions.
- **Wrong indentation.** A `print` or an accumulator at the wrong depth changes the program: the sum is printed in every step, or `total = 0` is reset in every step. Fix: check which lines are in the loop body.
- **`print` instead of `return`.** A function with `print` shows a number but returns `None`. The call `x = f(4)` then stores `None`, and `x + 1` gives an error. Fix: a function whose result you need has `return`.
- **Text instead of a number.** `"5" + "3"` is `"53"`. A value that the user types in and you read with `input()` is always text. Fix: convert it with `int(...)` or `float(...)`. You write decimal numbers with a point: `3.5`.

## Povzetek

- A variable is a name for a value; `x = expression` calculates the right-hand side and stores it under `x`. Types: `int`, `float` (with a point), `str` (in quotation marks).
- `for i in range(a, b):` repeats its body for $i = a, \ldots, b - 1$, that is $(b - a)$ times; `for x in my_list:` goes through the elements of the list.
- Accumulator: start at $0$, add in the loop, print after the loop.
- `while condition:` repeats as long as the condition holds; we use it when the number of repetitions is not known in advance.
- The body of a loop or function is indented by $4$ spaces.
- `def name(parameters):` defines a function; `return` returns the result, `print` only shows it. Without `return` the function returns `None`.
- You run a program on the command line with `python3 name.py`.

## Za izpit

You should be able to state:
- what the assignment `x = expression` does (first the right-hand side is calculated with the old values, then the result is stored under the name) and why `b = a` stores only the current value;
- which numbers `range(a, b)` and `range(n)` give, how many there are and when the range is empty;
- the accumulator pattern: an initial value before the loop, adding in the body, using the result after the loop;
- the difference between the `for` and `while` loops, and when a `while` loop is never executed or runs forever;
- how indentation determines the body of a loop and of a function;
- the difference between `print` and `return`, between a parameter and an argument, and what a function without `return` returns.

### Task 1

The function counts how many times a prepaid card has to be topped up. Every day the balance on it falls by `usage` euros (the card also allows a negative balance); every time the balance falls below $20$ euros, a top-up raises it by $60$ euros.

```python
def topups(start, usage, days):
    balance = start
    n = 0
    for day in range(days):
        balance = balance - usage
        while balance < 20:
            balance = balance + 60
            n = n + 1
    return n
```

(a) Use a table of values to determine what the call `topups(100, 35, 7)` returns. (b) What does `topups(100, 35, 0)` return? (c) What does `topups(100, 130, 2)` return, and how many times is the condition of the `while` loop checked during this call? (d) What would the call from (a) return if the line `n = n + 1` were indented by only $8$ spaces, the same as `while`?

**Rešitev:**

1. Call (a): `balance` is $100$, `n` is $0$, `day` takes the values $0, 1, \ldots, 6$, that is $7$ repetitions.
2. `day` is $0$: $100 - 35 = 65$; the condition $65 < 20$ does not hold, `while` is not executed. `day` is $1$: $65 - 35 = 30$, again without a top-up.
3. `day` is $2$: $30 - 35 = -5$; the condition holds, $-5 + 60 = 55$, `n` is $1$. The condition $55 < 20$ no longer holds.
4. `day` is $3$: $55 - 35 = 20$. The condition $20 < 20$ does not hold (strict inequality), there is no top-up.
5. `day` is $4$: $20 - 35 = -15$, then $-15 + 60 = 45$, `n` is $2$. `day` is $5$: $45 - 35 = 10$, then $10 + 60 = 70$, `n` is $3$.
6. `day` is $6$: $70 - 35 = 35$, without a top-up. The `for` loop ends, the function returns $3$.
7. Call (b): `range(0)` is an empty range, so the body of the `for` loop is never executed. The initial value of the accumulator is returned, $0$.
8. Call (c), `day` is $0$: $100 - 130 = -30$; $-30 + 60 = 30$, `n` is $1$. The condition was checked twice (once true, once false).
9. Call (c), `day` is $1$: $30 - 130 = -100$; $-100 + 60 = -40$, `n` is $2$; $-40 + 60 = 20$, `n` is $3$. The condition was checked three times (twice true, once false).
10. Altogether for (c): the function returns $3$, the condition is checked $2 + 3 = 5$ times. The `while` loop can run several times in one day, which we would not achieve with just one top-up per day.
11. Part (d): the line with $8$ spaces is no longer in the body of the `while` loop, but it is still in the body of the `for` loop. It is executed once in every repetition of `for`, regardless of top-ups, so the call returns the number of days, $7$.
12. Answer: (a) $3$, (b) $0$, (c) $3$ and $5$ checks of the condition, (d) $7$.

### Task 2

State precisely which numbers `range(a, b)` gives for integers $a$ and $b$, and how many there are. Then write the loop

```python
for i in range(a, b):
    s = s + i
```

with a `while` loop, and use it to justify that the body is executed exactly $(b - a)$ times if $a < b$, and never if $a \geq b$. How many times is the body executed for `range(3, 3)` and for `range(7, 2)`?

**Rešitev:**

1. `range(a, b)` gives the integers $a, a + 1, \ldots, b - 1$. The start is included, the end is not. If $a < b$, there are $b - a$ numbers; if $a \geq b$, the range is empty.
2. The equivalent version with `while`: we set the counter before the loop, the condition is a strict inequality, and we increase the counter at the end of the body.

```python
i = a
while i < b:
    s = s + i
    i = i + 1
```

3. Justification for $a < b$: before the first repetition `i` equals $a$. Each repetition increases `i` by exactly $1$, so after $k$ repetitions `i` equals $a + k$.
4. The body is executed as long as $a + k < b$ holds, that is for $k = 0, 1, \ldots, b - a - 1$. These are $b - a$ values. After repetition number $(b - a)$, `i` equals $b$, the condition $b < b$ does not hold and the loop ends.
5. In the body, `i` takes the values $a, a + 1, \ldots, b - 1$ in turn, exactly those from point 1. So the two loops calculate the same `s`.
6. Justification for $a \geq b$: the condition $a < b$ already fails at the first check, so the body is never executed. This agrees with the empty range.
7. `range(3, 3)`: $3 < 3$ does not hold, $0$ repetitions. `range(7, 2)`: $7 < 2$ does not hold, $0$ repetitions (and not $-5$ or $5$).
8. Note the difference: if you forget the line `i = i + 1` in the version with `while`, the condition stays true and the loop runs forever. With `for` this cannot happen, because `range` manages the counter.

### Task 3

The program should print the sum of the grades increased by $1$, and twice the number typed in. The user types `12`.

```python
def add_up(grades):
    v = 0
    for x in grades:
        v = v + x
    print(v)

p = add_up([6, 9, 10, 7])
print(p)
n = input()
print(n + n)
print(p + 1)
```

State precisely what is printed and in which line the program stops with an error, and justify each output. Then correct the program.

**Rešitev:**

1. The call `add_up([6, 9, 10, 7])`: the accumulator `v` grows $6$, $15$, $25$, $32$. The line `print(v)` is not indented into the loop body, so it is executed once and prints `32`.
2. The function has no `return`, so the call returns `None`. The assignment stores `None` under the name `p`; `print(p)` prints `None`.
3. `input()` returns what was typed as text, so `n` is `"12"`. The sign `+` joins the two pieces of text, so `print(n + n)` prints `1212`, not `24`.
4. `p + 1` means `None + 1`. Python cannot calculate this, and the program stops with an error in the last line. The output up to then: `32`, `None`, `1212`, each on its own line.
5. Correcting the function: we replace the last line with `return v`. Then `p` equals $32$ and the function itself prints nothing.
6. Correcting the input: `n = int(input())`. Then `n` is the integer $12$ and $12 + 12 = 24$.
7. The corrected program prints `32` (from `print(p)`), `24` and `33`, because $32 + 1 = 33$.
8. Conclusion: `print` only shows a value, `return` passes it to the caller; the type of a value determines what `+` means.

## Drugače: Korak za korakom s številkami

Tracing a program is like filling in a spreadsheet: one table row for each step. The program:

```python
s = 0
for i in range(1, 5):
    s = s + i
print(s)
```

| Step | `i` | `s` before | `s` after |
|---|---|---|---|
| 1 | $1$ | $0$ | $1$ |
| 2 | $2$ | $1$ | $3$ |
| 3 | $3$ | $3$ | $6$ |
| 4 | $4$ | $6$ | $10$ |

Procedure:

1. Write down the initial values of all the variables.
2. Find out which values `i` takes: `range(1, 5)` gives $1, 2, 3, 4$; $5$ is not included.
3. For each value, calculate the right-hand side with the old values and write down the new one.
4. After the last step, execute the lines that are not indented: `print(s)` prints `10`.

Check: $1 + 2 + 3 + 4 = 10$.

## Drugače: Kot zgodba

Imagine that a program is an assistant with a notepad and instructions on a slip of paper.

When the assistant reads `battery = 80`, they write “battery: 80” in the notepad. When they read `battery = battery - 36`, they look in the notepad, calculate $44$, cross out the old number and write the new one. They do not remember how they arrived at the number; they know only what is written there now.

A `for` loop is the instruction “for every day of the week, do this”. The assistant takes the first day, carries out the indented instructions, takes the next one, and so on to the end of the list. Only then do they read on.

A `while` loop is the instruction “as long as the battery is at least $20$, repeat”. Before every repetition they look in the notepad. When the number falls below $20$, they put the slip of paper down.

A function, in turn, is a recipe that the assistant keeps in a drawer. When you say `hours(100, 15)`, they open the drawer, take a new sheet from the notepad, write “battery: 100, usage: 15” on it, carry out the recipe and, with `return`, hand you a slip with the result. Then they throw the extra sheet away; this is why the variable `h` does not exist outside the function.

## Preveri se

? After the first practical, four classmates each write down one rule. Whose rule is correct?
- `x = x + 1` is an error, because $x$ cannot equal $x + 1$.
~ `=` is not an equation but an assignment: take the old `x`, add $1$, store it back.
- `range(5)` gives the numbers from $1$ to $5$.
~ Counting starts at $0$ and the end is not included: `0 1 2 3 4`.
+ A function without `return` returns `None`.
- `"5" + "3"` is `8`.
~ In quotation marks these are two pieces of text, which are joined into `"53"`.
> If a function returns nothing with `return`, the call returns the special value `None`, even if it printed something with `print` while running.

? A program: `s = 0`, then `for i in range(1, 5):` with the indented line `s = s + i`, and at the end an unindented `print(s)`. What does it print?
- $15$
~ This is $1 + 2 + 3 + 4 + 5$. The end $5$ is not included in `range`.
+ $10$
- $4$
~ This is the last value of `i`. The accumulator `s`, however, adds up all the values.
- `1 3 6 10` on four lines
~ That would happen if `print` were indented into the loop body. Here it comes after the loop and is executed once.
> `i` takes the values $1, 2, 3, 4$, so $s = 1 + 2 + 3 + 4 = 10$.

? A classmate writes `def double(x):` with the indented line `print(2 * x)`, then `y = double(4)` and `print(y + 1)`. They expect $9$ but get an error. Where is the mistake?
- They should have written `4` in quotation marks.
~ In quotation marks `4` would be text; calculating with it would be even worse.
+ The function prints the result with `print` and does not return it with `return`, so `y` equals `None`.
- The function name must start with a capital letter.
~ A function name can be in lower case; Python does not require a capital letter.
> `print` shows `8` on the screen, but the call returns `None`. `None + 1` gives an error. Fix: `return 2 * x`.

? When is a `while` loop more suitable than a `for` loop?
- When we go through all the elements of a list.
~ For this, `for x in my_list:` is shorter and safer.
+ When we do not know in advance how many repetitions will be needed, but we know when to stop.
- Never, because the two loops are exactly the same.
~ With `while` you can write everything you can with `for`, but the reverse is not simple: `for` needs a known sequence.
> `while` checks the condition before every repetition, as with the battery, which drains until it falls below the limit.

? A step-counting app has a list of steps by day. Which part of a program calculates the weekly total correctly?
- `for k in steps:` with both `total = 0` and `total = total + k` indented
~ Since `total = 0` is in the loop body, the accumulator is reset in every step; only the last day remains.
+ `total = 0` before the loop, then `for k in steps:` with `total = total + k` indented
- `for k in steps:` with `total = k` indented
~ The assignment `total = k` overwrites the value every time; at the end `total` contains only the last day.
> We set the accumulator to $0$ once, before the loop; in the loop we add each day to the total.

:::simboli
a | start of the range range(a, b) | | | included
b | end of the range range(a, b) | | | not included; the range has $b - a$ numbers
n | number of repetitions for range(n) | | | range(n) is short for range(0, n)
i | counter of the for loop | | | takes the values $a, \ldots, b - 1$
x | variable | | | x = x + 1 is an assignment, not an equation
:::
