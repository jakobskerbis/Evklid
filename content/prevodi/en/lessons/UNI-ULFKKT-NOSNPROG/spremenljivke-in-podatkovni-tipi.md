---
izvirnik: 99b566cd7685
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Žan writes `"4" + "2"` and expects `6`. Python returns `'42'`.

Žan gave the computer two pieces of text, not two numbers, and `+` glued them together. What you type into a form field also enters a program as text. That is why, for every piece of data, a program stores a **name**, under which it finds it, and a **type**, which tells it what it may do with it. The examples are in Python; the ideas hold in other languages too.

## Razlaga

### Block 1: name and value

A variable is a **name** that points to some **value** in memory. We create it by **assignment**:

```python
age = 19
```

Read from right to left: “store the value `19` under the name `age`”. The sign `=` here does not mean equality as in mathematics; it is the command “assign”. That is why the line `age = age + 1` makes sense: take the old value, add $1$ and store the result under the same name.

**Definition.** A *variable* is a name bound to a value (an object) in memory. The *assignment* `name = expression` is carried out in two steps: first Python evaluates `expression` with the **current** values, then it binds the name to the value obtained; the previous binding of the name is lost. Consequence: after `a = 5`, `b = a`, `a = a + 1`, `a` equals `6`, while `b` remains `5`, because `a + 1` is a new value and `b` is still bound to the old one.

Picture a label with a name, stuck on a box with a value:

:::risba skica
opis: Two rows. At the top, the name age points with an arrow to a box with the value 19. Below, after the statement age = age + 1, the same name age points with an arrow to a box with the value 20.
območje: 0; 0 .. 8; 4
napis: 1,2; 3,2 | age | sredina | debelo
puščica: 2,4; 3,2 -> 4,4; 3,2
pravokotnik: 4,5; 2,8 .. 6,1; 3,6 | modra
napis: 5,3; 3,2 | 19 | sredina
napis: 0,3; 2 | after age = age + 1: | desno
napis: 1,2; 0,8 | age | sredina | debelo
puščica: 2,4; 0,8 -> 4,4; 0,8
pravokotnik: 4,5; 0,4 .. 6,1; 1,2 | oranžna
napis: 5,3; 0,8 | 20 | sredina
:::

A name starts with a letter or an underscore, contains only letters, digits and `_` (no spaces), and must not be a reserved word of the language (`if`, `for`, `True`, `None` …). Upper-case and lower-case letters are different: `Age` and `age` are two different names. Good names say what they store: `price`, not `x7`.

*Preveri v eni vrstici:* are `battery` and `Battery` the same name? (No, upper-case and lower-case letters are different.)

### Block 2: every value has a type

Every value has a **type**, which says what the value is and what we can do with it. More precisely: a **data type** is a set of allowed values together with the operations defined on them. You find out the type with the function `type`. In Python's interactive shell (the lines with `>>>`) you type an expression and see the result immediately:

```python
>>> type(19)
<class 'int'>
>>> type(3.5)
<class 'float'>
>>> type("19")
<class 'str'>
>>> type(True)
<class 'bool'>
```

The four basic types:

| Type | What it stores | Examples | Note |
|---|---|---|---|
| `int` | integers | `19`, `-4`, `0` | arbitrarily large |
| `float` | decimal numbers | `3.5`, `-0.25`, `2.0` | decimal **point** |
| `str` | strings (text) | `"19"`, `'Ana'`, `""` | in quotation marks |
| `bool` | logical values | `True`, `False` | with a capital letter |

*Preveri v eni vrstici:* what type does `"True"` have? (`str`, because it is in quotation marks.)

### Block 3: numbers

Integers have the type `int`, and numbers with a decimal point the type `float`. With `+`, `-` and `*` of two integers you get an integer. If at least one number in the calculation is a `float`, the result is a `float`.

**Rule (type of the result).** Let `x` and `y` be numbers of type `int` or `float`. The result of `x + y`, `x - y`, `x * y`, `x // y` and `x % y` (we define the last two in the next paragraph) is an `int` if both operands are `int`, otherwise a `float`; `x / y` is always a `float`.

**Integer division and remainder.** Let `a` and `b` be integers, $b \neq 0$. Then `a // b` is the greatest integer that is not greater than $a/b$ (rounding down), and the remainder is defined as `a % b = a - b * (a // b)`. Therefore `a == b * (a // b) + a % b` always holds. For $b > 0$ we also have $0 \le$ `a % b` $< b$. *Proof:* for $q =$ `a // b` we have $q \le a/b < q + 1$; we multiply by $b > 0$ and get $bq \le a < bq + b$, so $0 \le a - bq < b$. $\square$ Examples: `17 // 5` is `3`, `17 % 5` is `2`; `-7 // 2` is `-4` (not `-3`), `-7 % 2` is `1`.

Division with `/` always returns a `float`, even when there is no remainder:

```python
>>> 7 / 2
3.5
>>> 6 / 2
3.0
```

Numbers of type `float` are stored in binary, so some of them are only approximate. That is why `0.1 + 0.2` is not exactly `0.3` but `0.30000000000000004`. For most calculations this is accurate enough, but do not compare decimal numbers down to the last decimal place.

The reason: a `float` is a binary number with $53$ significant binary digits (this is the *mantissa*, standard IEEE 754). **Proposition:** a fraction in lowest terms $m/n$ ($n > 0$) has a finite binary representation if and only if $n$ is a power of $2$. *Proof:* if $n = 2^k$, then $m/2^k$ is the binary representation of $m$ with the point moved by $k$ places. Conversely: if $q$ has $k$ places after the point in binary, then $q \cdot 2^k$ is an integer $N$, so $q = N/2^k$; the denominator of the fraction in lowest terms divides $2^k$ and is therefore a power of $2$. $\square$ Since $0.1 = 1/10$ and $10 = 2 \cdot 5$, $0.1$ has an infinite periodic representation $0.0\overline{0011}_2$ and has to be rounded. For the same reason `1.15 * 100` equals `114.99999999999999`.

:::premisli
Both expressions, `4 * 2.5` and `8 / 4`, have a whole number as their result. Does that make either of them an `int`? Predict the type and the output before you look.
---
Both are `float`: `4 * 2.5` is `10.0`, because one operand is a `float`, and `8 / 4` is `2.0`, because division with `/` always returns a `float`.
:::

### Block 4: strings

A **string** (type `str`) is a sequence of characters between quotation marks: `"Ljubljana"`, `'a'`, `"19"`, or the empty string `""`. Single and double quotation marks mean the same.

For strings, `+` has a different meaning: it **concatenates** (glues together) two strings. The sign `*` with a string and an integer repeats the string:

```python
>>> "Good " + "day"
'Good day'
>>> "4" + "2"
'42'
>>> "ab" * 3
'ababab'
```

The function `len` returns the length of a string: `len("Ana")` is `3`.

*Preveri v eni vrstici:* what does `"ha" * 2 + "!"` return? (`'haha!'`.)

### Block 5: logical values

The type `bool` has only two values: `True` and `False`. We usually get them from **comparisons**:

```python
>>> age = 19
>>> age >= 18
True
>>> age == 20
False
```

The double `==` asks “are they equal?”, whereas the single `=` assigns. You will need logical values in conditional statements and loops.

*Preveri v eni vrstici:* what does `len("Ana") == 3` return? (`True`.)

### Block 6: conversions

You can convert a type with a function that has the same name as the target type:

| Call | Result | What happens |
|---|---|---|
| `int("42")` | `42` | string with an integer to `int` |
| `float("2.5")` | `2.5` | string with a decimal number to `float` |
| `int(3.9)` | `3` | the decimals are **cut off** (towards $0$) |
| `str(14.0)` | `'14.0'` | number to a string |

A conversion works only if the string has the right form. `int("3.5")` and `float("3,5")` raise the error `ValueError`. Precisely: `int(s)` for a string `s` succeeds only if `s` is the representation of an integer (possibly with a sign and with spaces around it), while for a `float` `x`, `int(x)` returns the whole part, cut off towards $0$: `int(-3.9)` is `-3`, whereas `-3.9 // 1` gives `-4.0`.

When you read data from the keyboard, Python always reads them as a string, so you will have to convert them into a number before you calculate with them.

You can also convert to `bool`. Among the four basic types, `bool(x)` gives the value `False` exactly for `0`, `0.0`, the empty string `""` and `False`, and `True` for everything else.

:::premisli
What does `bool("0")` return? Why not `False`?
---
It returns `True`. For a string, the function `bool` does not look at what is written in it, only at whether it is empty. The string `"0"` has one character, so it is not empty.
:::

## Rešeni primeri

### Example 1 (easier): types of variables

What type and value does each variable have?

```python
a = 17
b = 2.5
c = "17"
d = a > 10
```

**Podatki:** the assignments `a = 17`, `b = 2.5`, `c = "17"`, `d = a > 10`
**Iščemo:** the type and value of the variables `a`, `b`, `c`, `d`

:::formula
An integer without a point is an `int`, a number with a point a `float`, anything in quotation marks a `str`, and the result of a comparison a `bool`.
:::

**Rešitev:**

1. `a = 17`: an integer without a point, `int`.
2. `b = 2.5`: a decimal point, `float`.
3. `c = "17"`: in quotation marks, a `str` with the characters `1` and `7`, not a number.
4. `d = a > 10`: first `17 > 10` is evaluated, which is true, so `d` is `True`, type `bool`.
5. Answer: `a` is an `int` (`17`), `b` is a `float` (`2.5`), `c` is a `str` (`"17"`), `d` is a `bool` (`True`).

### Example 2: the coffee bill

A coffee costs €$3.5$, and we order $4$ coffees. Calculate the amount and write it into the string `"Total: ... EUR"`.

**Podatki:** price of a coffee €$3.5$ (`price = 3.5`), number of coffees $4$ (`quantity = 4`)
**Iščemo:** the value and type of the amount `total`, and the text for the output

:::formula
`total = price * quantity`, then `"Total: " + str(total) + " EUR"` (you can concatenate a string only with a string).
:::

**Rešitev:**

1. `total = price * quantity` gives $\text{total} = \text{price} \cdot \text{quantity} = 3.5 \cdot 4 = 14$, in Python `14.0`. The type is `float`, because `price` is a decimal number.
2. `"Total: " + total` would raise a `TypeError` (a string and a number), so we convert: `str(total)` is `"14.0"`.
3. `"Total: " + "14.0" + " EUR"` is the string `"Total: 14.0 EUR"`.
4. Answer: the amount is `14.0` (type `float`), and the text is `"Total: 14.0 EUR"`.

### Example 3 (harder): data from a form

A registration form returns data as strings: `age = "23"`, `height = "1.75"` (in metres) and `duration = "135"` (length of a workout in minutes). (a) Calculate the age in $5$ years' time and the height in whole centimetres (type `int`). (b) From the duration, use `//` and `%` to build the string `"2 h 15 min"`. (c) Another user enters the height `"1.15"`, and the expression from (a) gives `114`. Explain why, and correct the expression.

**Podatki:** `age = "23"` (string), `height = "1.75"` (string, in metres), `duration = "135"` (string, in minutes), in $5$ years' time, $1\,\mathrm{m} = 100\,\mathrm{cm}$, $1\,\mathrm{h} = 60\,\mathrm{min}$; the other user `"1.15"`
**Iščemo:** the age in $5$ years' time, the height in centimetres as an `int`, the string with the duration, an explanation of `114` and the correction

:::formula
`int(string)` for integers, `float(string)` for decimal numbers; `int(x)` cuts off the decimals of the number `x`; `a == b * (a // b) + a % b`
:::

**Rešitev:**

1. `age + 5` would raise a `TypeError`, because `age` is a string. First we convert: `int(age)` is `23`, `int(age) + 5` is `28`.
2. `int(height)` would raise a `ValueError`, because the string `"1.75"` is not the representation of an integer. So `float(height)`, which is `1.75`.
3. To centimetres: `float(height) * 100` is `175.0`, still a `float`; `int(175.0)` is `175`, type `int`. Here the calculation is exact, because $1.75 = 7/4$ and the denominator is a power of $2$.
4. (b) `m = int(duration)` is `135`. Since $135 = 60 \cdot 2 + 15$, `m // 60` equals `2` and `m % 60` equals `15`.
5. The string: `str(m // 60) + " h " + str(m % 60) + " min"` is `"2 h 15 min"`; `str` is necessary, because we cannot concatenate a string and a number.
6. (c) $1.15 = 23/20$ and $20$ is not a power of $2$, so `float("1.15")` stores only an approximation, slightly smaller than $1.15$. The product `float("1.15") * 100` is `114.99999999999999`, and `int` cuts off towards $0$ and returns `114`.
7. The correction: `round(float(height) * 100)`. The function `round` with one argument returns the nearest integer as an `int`, here `115`.
8. Answer: in $5$ years' time the user will be $28$ years old; the height is $175\,\mathrm{cm}$ (`int(float(height) * 100)`); the duration is `"2 h 15 min"`; for `"1.15"`, to get the correct $115\,\mathrm{cm}$ you have to write `round(float(height) * 100)`.

### Example 4: your turn

A thermostat sends the temperature as the string `t = "21.5"`. The heating raises it by $3$ degrees. Build a string with the new temperature and the unit, `"... °C"`.

**Podatki:** `t = "21.5"` (string), a rise of $3$ degrees
**Iščemo:** the string with the new temperature and the unit `°C`

:::formula
`float(t) + 3`, then `str(...) + " °C"`.
:::

**Rešitev:**

1. The string has a decimal point, so `float(t)` gives `21.5`.
2. Calculate `float(t) + 3`, convert it into a string and add the unit:

:::premisli
What is the new temperature, and what string do you get?
---
`float(t) + 3` is `24.5` (type `float`). `str(24.5) + " °C"` is the string `"24.5 °C"`.
:::

## Pogoste napake

- **A string and a number are the same.** `"5" + 3` raises a `TypeError`, and `"5" + "3"` is `"53"`, not `8`. Check the type with `type` and convert if necessary.
- **A decimal comma in code.** Python understands `x = 3,5` as the pair of numbers `3` and `5`. In code, write `3.5`.
- **`int` rounds.** `int(3.9)` is `3`, not `4`: `int` cuts off. It is `round` that rounds.
- **Dividing integers gives an integer.** `6 / 2` is `3.0`, type `float`; `6 // 2` gives an integer.
- **`=` is an equation.** `x = x + 1` is a command: evaluate the right-hand side and store it in `x`. It is `==` that compares.

## Povzetek

- A variable is a name that points to a value; we create it with the assignment `name = value` (the right-hand side is evaluated first).
- Basic types: `int` (integers), `float` (decimal numbers, with a point), `str` (strings in quotation marks), `bool` (`True`, `False`).
- `/` always returns a `float`; `//` rounds down, `a % b = a - b * (a // b)`; a `float` is exact only for fractions with a denominator $2^k$.
- For strings, `+` concatenates and `*` repeats; you cannot add a string and a number.
- Conversions: `int()`, `float()`, `str()`, `bool()`; `int` cuts off towards $0$; `int("3.5")` raises an error.
- `bool` gives `False` only for `0`, `0.0`, the empty string and `False`, and `True` for everything else.

## Za izpit

You must be able to state:

- the definition of a variable and the exact course of the assignment `name = expression`, and the rules for names;
- the definition of a data type and the rule for the type of the result of arithmetic operations;
- the definition of `a // b` and `a % b`, the identity `a == b * (a // b) + a % b`, and the proof that for $b > 0$ the remainder is between $0$ and $b - 1$;
- the proposition on when a fraction has a finite binary representation, with its proof, and why `0.1 + 0.2 != 0.3`;
- the exact behaviour of `int()`, `float()`, `str()` and `bool()`, including cutting off towards $0$ and `ValueError`.

### Problem 1

Determine the value and type of all the variables after the program has run:

```python
a = "12"
b = a * 2
c = int(b) // 5
d = int(b) % 5
e = -int(a) // 5
r = -int(a) % 5
f = int(-7.8) + c
h = 0.1 * 3 == 0.3
a = a + "3"
g = b == "1212" and len(a) > 2
```

**Rešitev:**

1. `b = "12" * 2` repeats the string: `b` is `"1212"`, type `str`.
2. `int(b)` is $1212$. Since $1212 = 5 \cdot 242 + 2$, `c` equals `242` and `d` equals `2`, both `int`.
3. The unary minus binds more strongly than `//`, so `e = (-12) // 5`. Since $-12/5 = -2.4$, rounding down gives `e = -3` (not `-2`).
4. The remainder from the definition: `r = -12 - 5 * (-3) = 3`. Check: $5 \cdot (-3) + 3 = -12$ and $0 \le 3 < 5$.
5. `int(-7.8)` cuts off towards $0$ and gives `-7`, so `f = -7 + 242 = 235`, type `int`.
6. `0.1 * 3` is `0.30000000000000004`, because $0.1$ cannot be represented exactly, so `h` equals `False`, type `bool`.
7. `a = "12" + "3"` is `"123"`; the old value `"12"` has already been used for `b`, so `b` does not change.
8. `g`: `b == "1212"` is `True`, `len("123") > 2` is `True`; `and` gives `True` only if both parts are true, so `g` is `True`.
9. Answer: `a = "123"`, `b = "1212"` (`str`); `c = 242`, `d = 2`, `e = -3`, `r = 3`, `f = 235` (`int`); `h = False`, `g = True` (`bool`).

### Problem 2

State precisely when a fraction in lowest terms $m/n$ has a finite binary representation, and prove the proposition. Then justify whether `0.5 + 0.25 == 0.75` returns `True`.

**Rešitev:**

1. Proposition: let $m/n$ be a fraction in lowest terms, $n > 0$. It has a finite binary representation if and only if $n = 2^k$ for some integer $k \ge 0$.
2. If $n = 2^k$: division by $2^k$ moves the binary point in the representation of the integer $m$ by $k$ places to the left, and the representation remains finite.
3. Conversely: let $q = m/n$ have $k$ places after the point in binary. Then $N = q \cdot 2^k$ is an integer and $m/n = N/2^k$, so $m \cdot 2^k = N n$. Since $m$ and $n$ are coprime, $n$ divides $2^k$, so $n$ is a power of $2$. $\square$
4. $0.5 = 1/2$; $0.25 = 1/4$ and $0.75 = 3/4$ have the denominators $2$, $4$ and $4$ and at most two binary places after the point, which is far fewer than $53$, so they are stored exactly in a `float`.
5. In addition, IEEE 754 returns the exact result rounded to the nearest `float`. The exact sum $3/4$ can itself be represented, so there is no rounding.
6. Answer: `0.5 + 0.25 == 0.75` returns `True`, whereas `0.1 + 0.2 == 0.3` returns `False`, because $1/10$, $1/5$ and $3/10$ do not have a denominator that is a power of $2$.

## Drugače: Uporaba v stroki

An instrument or a spreadsheet exports data as text, with Slovenian settings often as `"21,5"`: `float` raises a `ValueError`, so first `s.replace(",", ".")`. The sample label `"007"` stays a string, because `int("007")` returns `7`. Amounts of money and masses are often stored in whole cents or milligrams (`int`), because `float` does not give the sum $0.1 + 0.2$ exactly.

## Drugače: Bolj natančno

**Dynamic types.** In Python the type belongs to the value, not to the name. After `x = 5` and `x = "five"`, `x` has the type `str`. In languages with static types (C, Java) you fix the type at the declaration (`int x;`).

**Integers.** `int` in Python has no upper limit: `2 ** 100` is calculated exactly. In many languages an integer has $32$ or $64$ bits, and overflow can occur.

**Floating point.** Because a `float` is rounded, `int(1.15 * 100)` equals `114`; to get an integer from a decimal result, use `round`.

**Logical values are numbers.** `bool` is a subtype of `int`, so `True + True` equals `2`.

## Preveri se

? What type does the value `3.0` have?
- `int`
~ The type is determined by the notation: a point means `float`.
+ `float`
- `str`
~ A string would have to be in quotation marks, for example `"3.0"`.
> A number with a decimal point is a `float`, even if the decimals are zeros.

? What does the expression `"4" + "2"` return?
- `6`
~ Quotation marks mean a string, and `+` concatenates.
+ `'42'`
- The error `TypeError`.
~ An error occurs only when a string and a number are mixed.
> Both operands are strings, so `+` glues the strings together into `"42"`.

? After the lines `x = 5` and `x = x + 1`, `x` has the value:
- `5`
~ The second line is a command that changes `x`.
+ `6`
- `x + 1`
~ Python stores the calculated value, not the expression as written.
- `True`
~ `=` does not compare. For a comparison you would need `==`.
> The right-hand side `x + 1` is evaluated with the old value $5$, and the result $6$ is stored back in `x`.

? The variable `n = "7"` is a string. What does `int(n) * 2` return?
- `'77'`
~ That would be the case for `n * 2` without the conversion.
+ `14`
- `14.0`
~ In multiplication, `int` and `int` give an `int`, not a `float`.
> `int("7")` is the integer $7$, $7 \cdot 2 = 14$, type `int`.

? What does `int(float("2.9")) + 1` return?
- `4`
~ `int` does not round, it cuts off.
+ `3`
- `3.9`
~ You would get this without `int`, as `2.9 + 1`.
- The error `ValueError`.
~ You would get an error for `int("2.9")`. Here the string is first converted with `float`, which works.
> `float("2.9")` is `2.9`, `int(2.9)` is `2` (cuts off), `2 + 1` is `3`.

:::simboli
\text{price} | price of one coffee | | € | in the program price = 3.5 (type float)
\text{quantity} | number of coffees | | – | in the program quantity = 4 (type int)
\text{total} | amount for all the coffees | \text{total} = \text{price} \cdot \text{quantity} | € | type float, because price is a decimal number
:::
