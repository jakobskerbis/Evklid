---
izvirnik: 9d9718c7be3a
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A midterm question: “What does the program print?” Without a computer.

```python
x = 7
y = 2
print(x // y * y + x % y, -x ** y, 2 ** 3 ** 2)
print(x / y > 3 and not y == 2 or x < 0)
```

If you wrote `49` for the second number and `64` for the third, you are not alone, but both answers are wrong. The computer evaluates an expression by exact rules: which operation takes precedence, in which direction equal operations are grouped, and what type the intermediate result has. A program for a price with VAT, a loan instalment or a number of pallets is correct only if every expression is evaluated the way you intended. The answer is at the end of the Explanation.

The examples are in Python 3; the ideas (types, operator precedence, input and output) hold in all languages, but the details differ.

## Razlaga

**1. Variable, value, expression.** In one step of an algorithm a program writes:

```python
price = 40.0
```

**Definition.** A **variable** is a name bound to a value in memory. The **assignment** `name = expression` first evaluates the right-hand side with the current values and only then binds the name to the result. That is why `n = n + 1` makes sense: “increase `n` by one”. The sign `=` is not mathematical equality.

**Definition.** An **expression** is a combination of values (literals), variable names, operators and function calls that is **evaluated** to exactly one value. `3`, `price`, `price * 1.22` and `len("abc") + 1` are expressions. `price = 40.0` is a **statement**: it does not give a value but does something.

**2. Data types.** Every value has a **type**: a set of allowed values and of operations on them. The four basic ones:

| Type | Values | Example |
|---|---|---|
| `int` | integers | `-4`, `2025` |
| `float` | decimal numbers | `3.5`, `1e-3` |
| `str` | strings (text) | `"Ana"`, `"42"` |
| `bool` | logical values | `True`, `False` |

In Python the type belongs to the **value**, not to the name: after `a = 5` and then `a = "five"`, `a` is a string. You find out the type with `type(a)`. The meaning of an operator depends on the type: `3 + 4` is `7`, whereas `"3" + "4"` is `"34"` (string concatenation).

**3. Arithmetic operators.**

- `+`, `-`, `*`: addition, subtraction, multiplication;
- `/`: division, the result is **always** a `float` (`6 / 3` is `2.0`);
- `//`: integer division (rounds down);
- `%`: remainder;
- `**`: exponentiation (`2 ** 10` is `1024`; the sign `^` is not a power in Python).

**Rule (type of the result).** For `+`, `-`, `*`, `//`, `%`, and `**` with a non-negative integer exponent, the result is an `int` if both operands are `int`; if at least one is a `float`, the result is a `float`.

**Definition.** For integers $a$ and $b \neq 0$, `a // b` is the greatest integer $q$ with $q \le \frac{a}{b}$, and the remainder is `a % b` $= a - bq$. For $b > 0$ we have $0 \le$ `a % b` $< b$. Examples: `17 // 5` is `3` and `17 % 5` is `2`; `-17 // 5` is `-4` and `-17 % 5` is `3`, because $-17 = 5 \cdot (-4) + 3$.

**4. What takes precedence? First observe.** Python returns:

| Expression | Output |
|---|---|
| `2 + 3 * 4` | `14` |
| `10 - 4 - 3` | `3` |
| `2 * 3 % 4` | `2` |
| `2 ** 3 ** 2` | `512` |
| `-3 ** 2` | `-9` |

The first two rows are as in mathematics: multiplication before addition, subtraction from left to right ($(10 - 4) - 3$). The third shows that `*` and `%` are **on the same level** and are evaluated from the left: $(2 \cdot 3) \bmod 4 = 2$. The last two are different. `2 ** 3 ** 2` is $2^{(3^2)} = 2^9$, so powers are grouped **from the right**. In `-3 ** 2` the power takes precedence over the sign: $-(3^2) = -9$.

**Rule (operator precedence in Python,** from the strongest to the weakest**):**

1. brackets `( )` and function calls,
2. `**` (groups from the right),
3. the sign `-x`, `+x`,
4. `*`, `/`, `//`, `%`,
5. `+`, `-`,
6. comparisons `<`, `<=`, `>`, `>=`, `==`, `!=`,
7. `not`,
8. `and`,
9. `or`.

All binary operations except `**` are grouped **from the left** on the same level. Comparisons are an exception: they are not grouped but **chained** (point 5), so `3 > 2 > 1` equals `True`, whereas `(3 > 2) > 1` equals `False`. When you are not sure, write brackets.

:::premisli
Predict the value of the expression `2 * -3 ** 2`. What happens first?
---
First `3 ** 2 = 9` (the power is stronger than the sign), then the sign gives `-9`, and finally `2 * -9 = -18`. Anyone who calculates $(-3)^2$ gets an incorrect $18$.
:::

**5. Comparisons and logical expressions.** A comparison returns a `bool`. Python allows **chained comparisons**: `0 < x < 10` means `0 < x and x < 10`. The logical operators are `not`, `and` and `or`.

**Rule (short-circuit evaluation).** In `A and B`, `B` is evaluated only if `A` is true; in `A or B` only if `A` is false. That is why the expression

```python
y != 0 and x / y > 1
```

is safe even at `y = 0`: because `y != 0` is false, the division is not carried out at all and the result is `False`. The reverse order (`x / y > 1 and y != 0`) raises the error `ZeroDivisionError` at `y = 0`.

More precisely: `and` and `or` return one of the operands, not necessarily `True` or `False`: `"" or "guest"` is `"guest"`.

**6. Input and output.** The function `input(prompt)` prints the prompt, waits for a line from the keyboard and returns it as a **string**. To calculate with it, we convert it:

```python
pieces = int(input("Number of pieces: "))
price = float(input("Price per piece: "))
```

The function `print` prints several values, by default separated by a space and with a new line at the end. The arguments `sep` and `end` change this: `print(1, 2, 3, sep=", ", end="!\n")` prints `1, 2, 3!`.

For neat output of numbers we use **f-strings**: the expression in curly brackets is evaluated and inserted, and after the colon comes the format. `f"{43.9167:.2f} €"` is `"43.92 €"` (two decimal places), `f"{7:3d}"` is `"  7"` (width three). The format rounds only in the output; the value of the variable stays the same.

The function `round(x, n)` returns a rounded number. Careful: `round(2.5)` is `2` and `round(3.5)` is `4` (at an exact half it goes to the even number), while `round(2.675, 2)` is `2.67`, because `2.675` is not stored exactly in binary.

:::premisli
The user types `12`. What does `n = input(); print(n * 3)` print, and what does `n = int(input()); print(n * 3)` print? Why do the outputs differ?
---
The first prints `121212`, because `n` is the string `"12"` and `*` repeats a string. The second prints `36`, because `n` is an integer. Input is always a string; the conversion determines the type.
:::

**7. Augmented assignment and simultaneous assignment.** `s += 4` means `s = s + 4`; likewise `-=`, `*=`, `//=`, `%=`. In the **simultaneous assignment** `a, b = b, a + b`, **both** right-hand values are first evaluated with the old `a` and `b`, and only then assigned. After `a, b = 3, 5` and `a, b = b, a + b` we have `a = 5`, `b = 8`.

**The answer to the midterm question.** `x // y * y + x % y` is $3 \cdot 2 + 1 = 7$ (you always get $x$ back). `-x ** y` is $-(7^2) = -49$. `2 ** 3 ** 2` is $2^9 = 512$. The second line is `False` (the breakdown by levels is in “Step by step”). The program prints `7 -49 512` and `False`.

## Rešeni primeri

### Example 1 (easier)

A shop has a product with a net price of $40.00$ €. It must add $22\,\%$ VAT and then give a $10\,\%$ discount. What does the program print?

```python
net = 40.00
vat = 22
discount = 10
gross = net * (1 + vat / 100)
final = gross * (1 - discount / 100)
print(f"{final:.2f} €")
```

**Podatki:** `net = 40.00` (€), `vat = 22` (%), `discount = 10` (%), output with two decimal places
**Iščemo:** the output of the program

:::formula
Brackets take precedence; `/` returns a `float`; `f"{x:.2f}"` prints two decimal places.
:::

**Rešitev:**

1. In the brackets first `vat / 100`, which is `0.22`, then `1 + 0.22 = 1.22`.
2. `gross` is $40 \cdot 1.22 = 48.8$, in Python `48.8`.
3. `1 - discount / 100` is $1 - 0.1 = 0.9$, so `final` is $48.8 \cdot 0.9 = 43.92$.
4. Without the brackets `net * 1 + vat / 100` would give $40.22$: multiplication before addition.
5. Answer: the program prints `43.92 €`.

### Example 2

A company packs products into boxes of $12$. For an order of $100$ products it needs full boxes and one partly filled box. Write an expression for the number of boxes and an expression for the number of products in the last box. Check with $n = 100$ and $n = 96$.

**Podatki:** a box holds $k = 12$ products, order $n = 100$, as a check also $n = 96$
**Iščemo:** the number of boxes and the contents of the last box

:::formula
For $k > 0$: $n = k \cdot q + r$ with $q =$ `n // k`, $r =$ `n % k`, $0 \le r < k$. Rounding up: `(n + k - 1) // k`.
:::

**Rešitev:**

1. The number of full boxes is `100 // 12`, which is `8` ($8 \cdot 12 = 96$).
2. What remains is `100 % 12`, which is `4`; check: $8 \cdot 12 + 4 = 100$.
3. Because some products are left over, we need one more box, $9$ in total. With a single expression: `(100 + 11) // 12` is `111 // 12`, so `9`.
4. Adding $k - 1$ pushes every non-zero remainder past the next multiple of $k$ (proof in Task 2). For $n = 96$: `107 // 12` is `8`, remainder `0`.
5. The last box: if `n % k` equals `0`, it is full ($12$), otherwise it holds `n % k` products. At $n = 100$ it holds $4$ products.
6. Answer: `boxes = (n + k - 1) // k`; for $100$ products this is $9$ boxes, with $4$ products in the last one. For $96$ products there are $8$ full boxes.

### Example 3 (harder)

A program should read the principal, the annual interest rate in per cent and the number of years, and print the final amount with compound interest and the interest itself, both to two decimal places. A student wrote:

```python
G = input("Principal: ")
p = float(input("Interest rate in %: "))
n = int(input("Years: "))
K = G * 1 + p / 100 ** n
print("Amount:", K, "interest:", K - G)
```

(a) What happens with the input `1500`, `3.5`, `4`? (b) Find all the mistakes and write a correct program. (c) What does the corrected program print?

**Podatki:** input `"1500"`, `"3.5"`, `"4"`; the compound interest formula; output to two decimal places
**Iščemo:** the behaviour of the given program, the corrected program, the output

:::formula
$K = G\left(1 + \frac{p}{100}\right)^n$; precedence: `**` before `*`, and `/` before `+`; `input` returns a string.
:::

**Rešitev:**

1. (a) `G` is the string `"1500"`, because the conversion is missing. In the fourth line `G * 1` again gives the string `"1500"`, and then `"1500" + ...` with a number raises a `TypeError`.
2. (b) The first mistake: `G = float(input("Principal: "))`.
3. The second mistake is precedence. Python reads the expression `G * 1 + p / 100 ** n` as `(G * 1) + (p / (100 ** n))`, since `**` is the strongest, then `*` and `/`, then `+`. With the corrected `G` we would get $1500 + \frac{3.5}{10^8}$, almost $1500$.
4. Correct: `K = G * (1 + p / 100) ** n`. Here we evaluate the brackets first ($1.035$), then the power, then the multiplication.
5. The third mistake: the output is not rounded. The last line should be `print(f"Amount: {K:.2f}, interest: {K - G:.2f}")`.
6. (c) $1.035^4 = 1.147523$, so $K = 1500 \cdot 1.147523 = 1721.28$; the interest is $1721.28 - 1500 = 221.28$.
7. Answer: the given program stops with a `TypeError`. The corrected program prints `Amount: 1721.28, interest: 221.28`.

### Example 4 – your turn

A workshop has monthly fixed costs of $12\,500$ €. It sells a product for $25$ €, and the variable cost per piece is $17$ €. How many pieces must it sell to cover the fixed costs (the break-even point)? Write an expression in Python that gives a whole number of pieces.

**Podatki:** `F = 12500` (€), `c = 25` (€/piece), `v = 17` (€/piece)
**Iščemo:** the smallest whole number of pieces $q$ such that $q(c - v) \ge F$

:::formula
$q = \frac{F}{c - v}$, rounded up: `(F + d - 1) // d` with `d = c - v`.
:::

**Rešitev:**

1. The contribution of one piece is `c - v`, so `8` €.
2. `F / (c - v)` is `1562.5`, which is not a whole number of pieces; we must round **up**.
3. Write the expression following Example 2 and evaluate it. Why would `int(F / (c - v))` not be correct?

:::premisli
What is the expression, and how many pieces must be sold?
---
`d = c - v`, `q = (F + d - 1) // d` gives `12507 // 8`, so `1563`. `int(1562.5)` would give `1562`, which brings in only $12\,496$ € and does not cover the costs.
:::

## Pogoste napake

- **The input is not converted.** `input()` always returns a string. `"3" + "4"` is `"34"`, whereas `"3" + 4` is an error. Convert immediately when reading: `int(input())` or `float(input())`.
- **Sign and power.** `-3 ** 2` is `-9`, not `9`. If you mean $(-3)^2$, write brackets. Likewise `2 ** 3 ** 2` is $2^9$, not $8^2$.
- **The sign `^` for a power.** In Python `^` is the bitwise “exclusive or”: `2 ^ 3` is `1`. The power is `**`.
- **Forgotten brackets in fractions.** `a + b / 2` is not the average: only `b` is divided. The average is `(a + b) / 2`.
- **Rounding with `int`.** `int(x)` cuts off the decimals, it does not round: `int(2.9)` is `2`. To round up with integers use `(n + k - 1) // k`, for the nearest integer use `round`.

## Povzetek

- An expression is evaluated to one value with a type; an assignment first evaluates the right-hand side.
- Basic types: `int`, `float`, `str`, `bool`; the type belongs to the value and determines the meaning of an operator.
- `/` returns a `float`; `//` rounds down; `a == b * (a // b) + a % b`; for $b > 0$ we have $0 \le$ `a % b` $< b$.
- Precedence: brackets, `**` (from the right), sign, `* / // %`, `+ -`, comparisons, `not`, `and`, `or`; otherwise from the left, while comparisons are chained.
- `and` and `or` use short-circuit evaluation; chained comparison `0 < x < 10`.
- `input` returns a string; `print` with `sep` and `end`; f-string `f"{x:.2f}"`; `round` goes to the even number at a half.

## Za izpit

You must be able to state:

- the definitions of a variable, assignment, expression and data type,
- the rule for the type of the result of arithmetic operations,
- the definitions of `//` and `%` and the relationship between them,
- the order of operator precedence and the direction of grouping (the exception `**`),
- short-circuit evaluation and why `y != 0 and x / y > 1` is safe,
- the role of `input`, conversions and formatted output.

### Task 1

What does the program print? For each line write down the values of the variables.

```python
z = 47
a, b = z // 10, z % 10
z = b * 10 + a
a += b
print(z, a, z // a, f"{z / a:.3f}")
print(5 + 3 // 2 ** 2 * 3 - 1, not 0 or 5, 4 % 3 ** 2)
```

**Rešitev:**

1. `z // 10` is `4`, `z % 10` is `7`; the simultaneous assignment gives `a = 4`, `b = 7` (tens and units).
2. `z = 7 * 10 + 4` is `74`: the digits have been swapped.
3. `a += b` gives `a = 11`.
4. `z // a` is `74 // 11`, so `6`; `z / a` is $6.7272\ldots$, to three decimal places `6.727`.
5. The first line of the output: `74 11 6 6.727`.
6. `5 + 3 // 2 ** 2 * 3 - 1`: first `2 ** 2 = 4`; then from the left `3 // 4 = 0` and `0 * 3 = 0`; finally `5 + 0 - 1 = 4`.
7. `not 0 or 5`: `not 0` is `True`, so `or` stops and returns `True` (the right operand is not evaluated).
8. `4 % 3 ** 2` is `4 % 9`, so `4`.
9. Answer: the program prints `74 11 6 6.727` and `4 True 4`.

### Task 2

(a) Define `a // b` and `a % b` precisely for integers $a$ and $b > 0$, and prove that $0 \le$ `a % b` $< b$. (b) Calculate `-17 // 5` and `-17 % 5` and check the relationship. (c) Determine, with justification, whether for all integers $n \ge 0$ and $k \ge 1$ the expression `(n + k - 1) // k` gives $\left\lceil \frac{n}{k} \right\rceil$.

**Rešitev:**

1. (a) `a // b` is the greatest integer $q$ with $q \le \frac{a}{b}$; `a % b` is $r = a - bq$.
2. From the definition, $q \le \frac{a}{b} < q + 1$. We multiply by $b > 0$: $bq \le a < bq + b$.
3. We subtract $bq$: $0 \le a - bq < b$, so $0 \le r < b$. $\square$
4. (b) $\frac{-17}{5} = -3.4$; the greatest integer that is not greater is $-4$. So `-17 // 5` is `-4` and `-17 % 5` is $-17 - 5 \cdot (-4) = 3$. Check: $5 \cdot (-4) + 3 = -17$.
5. (c) Let us write $n = kq + r$ with $0 \le r < k$.
6. If $r = 0$: $n + k - 1 = kq + (k - 1)$ and $0 \le k - 1 < k$, so the result is $q = \frac{n}{k} = \left\lceil \frac{n}{k} \right\rceil$.
7. If $1 \le r \le k - 1$: $n + k - 1 = k(q + 1) + (r - 1)$ and $0 \le r - 1 < k$, so the result is $q + 1 = \left\lceil \frac{n}{k} \right\rceil$.
8. Answer: yes, for all $n \ge 0$, $k \ge 1$ the expression gives rounding up; the proof is a separation of cases by the remainder.

## Drugače: Korak za korakom s številkami

Let us break down the expression `x / y > 3 and not y == 2 or x < 0` at `x = 7`, `y = 2` by levels of precedence:

1. Arithmetic: `x / y` is `3.5`.
2. Comparisons: `3.5 > 3` is `True`, `y == 2` is `True`, `x < 0` is `False`.
3. `not`: `not True` is `False`.
4. `and`: `True and False` is `False`.
5. `or`: `False or False` is `False`.

With the brackets that Python puts in by itself: `((x / y > 3) and (not (y == 2))) or (x < 0)`. Whenever you read an expression, always add the brackets in your mind from the strongest level upwards.

## Drugače: Uporaba v stroki

- **Finance and accounting.** Prices, VAT and interest are calculated with decimal numbers; because `float` does not store some values exactly, banking systems calculate in cents as `int` or with the `decimal` module. The output is always formatted (`:.2f`).
- **Logistics and production.** The number of pallets, boxes, trips or shifts is rounded up; `(n + k - 1) // k` appears in every planning program.
- **Embedded systems.** In the C language `7 / 2` equals `3` (integer division with two `int`), and `-7 / 2` equals `-3` (truncation towards zero). Anyone who ports code between languages must know both rules.

## Drugače: Bolj natančno

**Types and conversions.** Python is **dynamically** typed (the type is checked at run time) and **strongly** typed (`"3" + 4` is not converted automatically but raises an error). The C language is **statically** typed: the type of a variable is set by the declaration `int n;`, and in mixed expressions the compiler itself converts `int` to `double`.

**Decimal numbers.** A `float` is a 64-bit binary number according to the IEEE 754 standard, with approximately 15–16 significant decimal digits. That is why `0.1 + 0.2 == 0.3` returns `False`; we compare decimal numbers with a tolerance, for example `abs(a - b) < 1e-9`.

## Preveri se

? Which table correctly gives the type of the result?
- `7 / 7` → `int`; `7 // 7` → `int`; `7.0 // 2` → `int`
~ Division with `/` always returns a `float`; `//` with a `float` operand also returns a `float`.
+ `7 / 7` → `float`; `7 // 7` → `int`; `7.0 // 2` → `float`
- `7 / 7` → `float`; `7 // 7` → `float`; `7.0 // 2` → `int`
~ With `//` and two `int` the result is an `int`; with one `float` it is a `float`.
- `7 / 7` → `int`; `7 // 7` → `float`; `7.0 // 2` → `float`
~ `7 / 7` is `1.0`, not `1`: `/` returns a `float` even when there is no remainder.
> `7 / 7` is `1.0`, `7 // 7` is `1`, `7.0 // 2` is `3.0`.

? A program calculates `p = 1000 * (1 + 4 / 100) ** 10` (principal and $4\,\%$ interest over ten years). Which estimate of the output is the closest?
- about `1040`
~ This is only one year of interest; the power $10$ applies to the whole bracket.
- about `1400`
~ This is $1000 \cdot (1 + 10 \cdot 0.04)$, simple interest; compound interest gives more.
+ about `1480`
- about `10400`
~ The power does not multiply the amount by $10$; $1.04^{10}$ is about $1.48$.
> $1.04^{10} = 1.4802$, so $p \approx 1480$.

? Why is the expression `n != 0 and total / n > 5` safe even at `n = 0`?
- Because Python returns division by zero as `0`.
~ Division by zero raises `ZeroDivisionError`; the safety comes from the order.
- Because `/` takes precedence over `!=`, the division is carried out first and `and` catches the error.
~ Precedence determines the grouping, not the order of evaluation; `and` does not catch errors.
+ Because, when the left operand is false, `and` does not evaluate the right operand at all.
- Because `total / n` at `n = 0` equals `inf`.
~ For integers and decimal numbers Python does not return `inf` but raises an error.
> Short-circuit evaluation: `False and X` is `False` regardless of `X`, so `X` is not evaluated.

? The output of a program is `121212`. Which program produced it if the user typed `12`?
+ `n = input(); print(n * 3)`
- `n = int(input()); print(n * 3)`
~ With an integer, `12 * 3` gives `36`.
- `n = float(input()); print(n * 3)`
~ With a decimal number the output is `36.0`.
- `n = input(); print(n + 3)`
~ A string and a number cannot be added; the program raises a `TypeError`.
> Without the conversion `n` is the string `"12"`, and `*` with a string and an integer repeats the string.

? A program for cutting a profile needs the number of bars of length $6\,\mathrm{m}$ for a total length of `L` metres (an integer). Which expression is correct for all `L > 0`?
- `L // 6 + 1`
~ At `L = 12` it gives $3$, but only $2$ bars are needed.
- `int(L / 6)`
~ `int` truncates: at `L = 13` it gives $2$, but $3$ are needed.
+ `(L + 5) // 6`
- `round(L / 6)`
~ At `L = 7` it gives $1$, but $2$ are needed; `round` rounds to the nearest, not up.
> Rounding up is `(L + k - 1) // k` with $k = 6$; check: $7 \mapsto 2$, $12 \mapsto 2$, $13 \mapsto 3$.

:::simboli
a | dividend | | | an integer
b | divisor | | | an integer, $b \neq 0$
q | quotient of integer division | | | in Example 2 the number of full boxes
r | remainder | r = a - b q | | $0 \le r < b$ for $b > 0$
n | number of products (the dividend); in Example 3 the number of years | | – | 
k | size of a box (the divisor) | | – | $k \ge 1$
K | final amount | K = G\left(1 + \frac{p}{100}\right)^n | €
G | principal | | €
p | annual interest rate in per cent | | – | in Example 3
F | fixed costs | | €
c | selling price per piece | | €/kos
v | variable cost per piece | | €/kos
:::
