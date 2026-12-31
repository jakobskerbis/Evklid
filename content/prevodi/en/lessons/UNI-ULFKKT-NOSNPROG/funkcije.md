---
izvirnik: 718022f7a7e5
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The team Olimpija has $10$ points in the league table and has just won. We write a short function that adds $3$ points to the winner:

```python
def win(points):
    points = points + 3
    print("in the function:", points)

olimpija = 10
win(olimpija)
print("in the table:", olimpija)
```

The program prints `in the function: 13` and right after it `in the table: 10`. The function clearly added the points, but the table has not moved. Has Python forgotten the win?

No. The program does exactly what we told it to do; we just did not tell it what we meant. Once you understand why this is so, you understand three things on which every function rests: **parameters**, **returning a value** and **local variables**. You need functions wherever you would otherwise copy the same piece of code several times: scoring matches, calculating the mean of measurements, converting units.

## Razlaga

**1. A function is a named piece of code.** We write it once, with the statement `def`, and then **call** it by its name and brackets as many times as we like. The `def` itself does not calculate anything. It only tells Python: “Remember this recipe under the name `win`.” The body of the function (the indented lines under `def`) is executed only when the function is called.

**2. A call opens a new frame.** Picture memory as a table with separate trays. The main program has its own tray with the names it has created. At every function call Python puts a **new, empty tray** on the table, called the **frame** of the call. When the function finishes, it clears the tray away.

The call `win(olimpija)` from the introduction, step by step:

| Step | Tray of the main program | Tray of the call `win` |
|---|---|---|
| before the call | `olimpija` → 10 | (does not exist yet) |
| at the call | `olimpija` → 10 | `points` → 10 |
| `points = points + 3` | `olimpija` → 10 | `points` → 13 |
| after the call | `olimpija` → 10 | (cleared away) |

In the middle column the value does not change even once. Everything happened on the right-hand tray, which disappeared at the end together with the number $13$.

**3. Parameter and argument.** The name `points` in the line `def win(points):` is a **parameter**: a name that the function expects and that gets its value only when the function is called. The value that we give in the brackets at the call (here the value of the variable `olimpija`, i.e. $10$) is an **argument**. At the call Python assigns the argument to the parameter: on the new tray it does `points = 10`. A function can have several parameters, separated by commas; the arguments are assigned to them in order, the first to the first, the second to the second.

Precisely, the call `f(a1, a2)`: (1) evaluates the arguments from left to right; (2) sets up a new frame and executes `p1 = a1`, `p2 = a2` in it; (3) executes the body until `return` (more about it in point 5) or until the end; (4) clears the frame away, and the returned value takes the place of the call. The wrong number of arguments gives a `TypeError`, except for parameters with a default value: with `def f(x, n=2)`, `n` gets the value $2$ if we leave it out at the call. We can also give an argument by name: `f(n=3, x=1)`.

:::premisli
Suppose that in the introduction we renamed the variable `olimpija` to `points`, so that its name was the same as the name of the parameter. Would the table then show $13$?
---
No. There would still be two variables with the same name, each on its own tray. The assignment `points = points + 3` in the function changes only the one on the tray of the call. Having the same name does not connect them.
:::

**4. Local variables.** Every name created in a function (a parameter, or a variable that is assigned a value in the body) is a **local variable**: it lives only on the tray of its own call. You cannot see it from outside. If you write `print(points)` in the main program after the call, you get the error `NameError: name 'points' is not defined`. At the next call a new tray is set up, so the function does not remember the previous values.

This is an advantage, not an obstacle. A function with its own helper names cannot accidentally spoil the variables of the main program, even if they happen to have the same names.

**The scope rule.** A name that is assigned a value anywhere in the body of a function is local in the *whole* body. For a name that the function only reads, Python looks first in the frame of the call, then (for nested functions) in the frames of the enclosing functions, then among the **global** names (the names of the main program) and finally among the built-in ones (e.g. `len`). That is why `x = x + 1` in a function without a parameter `x` raises an `UnboundLocalError`, although `x` exists outside: the name is local, but it has no value yet when it is read. The statement `global x` would get round this, but it is better to return the result with `return`.

**5. Returning a value.** So how do you get the result back from the tray of the call? With the statement `return`. It takes the value of the expression after it and **returns** it to the place where the call stood. The call therefore behaves like an expression with a value:

```python
def win(points):
    return points + 3

olimpija = 10
olimpija = win(olimpija)   # the right-hand side is 13
print(olimpija)            # 13
```

The right-hand side of an assignment is evaluated first (you already know this): the call returns $13$, and only then is $13$ assigned to the name `olimpija` on the main tray.

Two properties of `return` are important:

- `return` **ends the function immediately**. The lines after it are not executed in the same call. So you can write several `return` statements in a function with `if`; the first one the program reaches is executed.
- A function without `return` returns the special value **`None`** (“nothing”).

:::premisli
What does `print(win(10))` print if `win` is the first version from the introduction (with `print`, without `return`)? Predict both lines.
---
First `in the function: 13` (printed by the `print` inside the function during the call), then `None`, because the function returned nothing and the outer `print` prints the returned value.
:::

**6. An apparent exception: lists.** At the call, the parameter is assigned to the *same object* as the argument; nothing is copied. If you pass a list to a function and change it there with a method, for example `lst.append("Bor")`, it changes outside as well. This is because the parameter and the outer variable point to the **same** list; the method changes the list itself, not the name. The assignment `lst = [...]` in the function, however, would again only create a new local name. For numbers and strings, which cannot be changed in place, the only way out is still `return`. The reason: `x = x + 3` creates a new number and redirects only the local name to it; the outer name still points to the old number.

**7. The notation.** The general form is:

```python
def name(parameter1, parameter2):
    # body: local variables, conditions, loops
    return result

value = name(argument1, argument2)
```

## Rešeni primeri

### Example 1 (easier): league points

In a football league a win brings $3$ points, a draw $1$ point and a loss $0$ points. Write a function `league_points` that returns the number of points from the numbers of wins, draws and losses. How many points does a team with $12$ wins, $5$ draws and $4$ losses have?

**Podatki:** win $3$ points, draw $1$ point, loss $0$ points; wins $12$, draws $5$, losses $4$
**Iščemo:** the function `league_points` and its value for these three arguments

:::formula
$\text{points} = 3 \cdot \text{wins} + 1 \cdot \text{draws} + 0 \cdot \text{losses}$; we return the result with `return`.
:::

**Rešitev:**

1. The function needs three pieces of data, so it has three parameters:
   ```python
   def league_points(wins, draws, losses):
       return 3 * wins + draws
   ```
   We do not add the losses, because they bring $0$ points; the parameter still stays, so that the call is natural.
2. The call `league_points(12, 5, 4)` assigns in order `wins = 12`, `draws = 5`, `losses = 4`.
3. Calculation: $3 \cdot 12 + 5 = 41$.
4. Answer: the function returns $41$; the team has $41$ points. With `print(league_points(12, 5, 4))` we can also see this.

### Example 2: shooting percentage

In a match, a basketball player made $7$ of her $12$ shots. Write a function `percentage(made, shots)` that returns the percentage of shots made, rounded to one decimal place. For a player who did not take a single shot, it should return $0$, not an error.

**Podatki:** shots made $7$, all shots $12$; rounding to $1$ decimal place; for $0$ shots the result is $0$
**Iščemo:** the function and the value `percentage(7, 12)`

:::formula
$\text{percentage} = \dfrac{100 \cdot \text{made}}{\text{shots}}$; for $\text{shots} = 0$ first `return 0`.
:::

**Rešitev:**

1. Division by zero would raise an error, so we catch this case first:
   ```python
   def percentage(made, shots):
       if shots == 0:
           return 0
       return round(100 * made / shots, 1)
   ```
2. For `percentage(0, 0)` the condition is true, so the first `return` returns $0$ and ends the function. The division is never reached.
3. For `percentage(7, 12)` the condition is false, so the second line with `return` is executed: $\dfrac{100 \cdot 7}{12} \approx 58.33$.
4. `round(..., 1)` rounds to one decimal place: $58.3$. Python prints `58.3` (with a point).
5. Answer: the player made $58.3\,\%$ of her shots.

### Example 3 (harder): darts 501

In darts, a player starts with $501$ points and subtracts the points scored from them. If a throw would take the score below zero, it does not count and the score stays as it was. The function `remaining` also records the valid throws in a list. What does the program print? What happens if we add `print(new)` at the end? What would the last throw have to be, instead of $40$, for the player to finish at exactly $0$?

```python
def remaining(score, throw, valid):
    new = score - throw
    if new < 0:
        return score
    valid.append(throw)
    return new

score = 501
record = []
for throw in [180, 140, 100, 60, 40]:
    score = remaining(score, throw, record)
print(score, record)
```

**Podatki:** initial score $501$; throws $180$, $140$, $100$, $60$, $40$; a throw that would give a negative score does not count
**Iščemo:** the output of the program, the effect of the line `print(new)` and the last throw that gives the score $0$

:::formula
Each call returns `score - throw` or, if that would be less than $0$, the unchanged `score`. The returned value is assigned to the outer `score`; `append` changes the list `record` itself.
:::

**Rešitev:**

1. First call: the local `score` is $501$, `throw` is $180$; $501 - 180 = 321$. It is not negative, so $321$ is returned and the outer `score` becomes $321$.
2. The second call gets the new outer score as its argument: $321 - 140 = 181$.
3. Third: $181 - 100 = 81$. Fourth: $81 - 60 = 21$.
4. Fifth: $21 - 40 = -19$, which is less than $0$. `return score` is executed and returns $21$; `append` is not reached, so the throw does not count.
5. The outer `score` changed only because we assigned the returned value back each time, not because the parameter has the same name.
6. The parameter `valid` points to the same list as `record`, so `append` added four throws to `record`: $180 + 140 + 100 + 60 = 480$, and $501 - 480 = 21$ agrees.
7. `new` is a local variable that existed only during each individual call. After the loop it no longer exists, so `print(new)` raises a `NameError`.
8. In reverse: before the last throw the score is $21$; $21 - m = 0$ gives $m = 21$. Since $0 < 0$ does not hold, the throw counts and is recorded.
9. Answer: the program prints `21 [180, 140, 100, 60]`; the additional line would end the program with a `NameError`; a last throw of $21$ gives the score $0$.

### Example 4: your turn

In a dice game, a throw is doubled if a six comes up. What does the program print?

```python
def double(t):
    t = t * 2
    return t

t = 6
total = double(t) + t
print(total, t)
```

**Podatki:** the outer `t` is $6$; the function multiplies its parameter by $2$ and returns it
**Iščemo:** the values `total` and `t` printed by `print`

:::formula
`total` $=$ (returned value of the call) $+$ (outer `t`)
:::

**Rešitev:**

1. At the call, the local `t` gets the value $6$; in the function it becomes $12$ and the function returns $12$.
2. The outer `t` is on another tray and the assignment in the function did not change it.
3. Calculate `total` and write down what `print` prints, then check:

:::premisli
What is `total`, and what does the last line print?
---
`total` $= 12 + 6 = 18$. The output is `18 6`: the outer `t` has remained $6$, because `t = t * 2` changed only the local name.
:::

## Pogoste napake

- **`print` instead of `return`.** The output is only a picture on the screen, which the program cannot use any further. Without `return` the function returns `None`, so `x = f(10)` gives `x = None`, and `f(10) + 1` gives an error. Fix: return the result with `return`, and print it outside if you want to see it.
- **Changing the parameter is supposed to change the argument.** The parameter is a new, local name; an assignment gives it a new value only on the tray of the call. Fix: `olimpija = win(olimpija)`.
- **A local variable outside the function.** When the call ends, its frame disappears; outside you get a `NameError`. Fix: return the value and store it in an outer variable.
- **Code after `return` is supposed to be executed.** `return` ends the call immediately. Fix: put everything the function still has to do before `return`.
- **`def` is supposed to run the function already.** `def` only stores the recipe; the body is executed only at a call, and afresh each time.

## Povzetek

- `def name(parameters):` stores a function; the body is executed only at the call `name(arguments)`.
- Parameters are local names that get the values of the arguments at the call, in order.
- Each call has its own frame: variables created in the function are local, do not exist outside, and start afresh at the next call.
- An assignment to a parameter does not change the outer variable, even if it has the same name. You get the result out with `return` and assign it: `x = f(x)`.
- `return` returns a value to the place of the call and ends the function immediately; without it the function returns `None`.
- A list changed with a method (e.g. `append`) changes outside as well, because both names point to it.

## Za izpit

You must be able to state:

- definitions: function, call, parameter, argument, local variable, returned value;
- the exact course of a function call;
- the scope rule (local, global, built-in) and why `x = x + 1` in a function without a parameter `x` raises an `UnboundLocalError`;
- a justification of why a function cannot change an outer number by assignment, but can change a list with a method;
- the difference between `print` and `return`, and what a function without `return` returns.

### Problem 1

(a) What does the program print? (b) What happens if we delete the line `return len(lst)` in the function?

```python
def f(lst, x):
    lst.append(x)
    lst = lst + [x * 2]
    x = x + 1
    return len(lst)

a = [1]
x = 5
n = f(a, x)
m = f(a, n)
print(a, x, n, m)
```

**Rešitev:**

1. First call: `lst` points to the same list as `a`, the local `x` is $5$.
2. `lst.append(5)` changes this list: `a` is now `[1, 5]`.
3. `lst = lst + [10]` creates a new list `[1, 5, 10]` and redirects only the local name to it; `a` remains `[1, 5]`.
4. `x = x + 1` changes only the local `x` to $6$; the outer one remains $5$. The call returns the length of the new list, $3$, so `n = 3`.
5. Second call `f(a, 3)`: `append` gives `a = [1, 5, 3]`, the local `lst` becomes `[1, 5, 3, 6]`, the call returns $4$, so `m = 4`.
6. (a) The output is `[1, 5, 3] 5 3 4`.
7. (b) Without `return` the first call returns `None`, so `n = None`. The second call adds `None` to `a`, and then `None * 2` raises a `TypeError`; `print` is not executed.
8. Answer: (a) `[1, 5, 3] 5 3 4`; (b) the program stops with a `TypeError` in the second call.

### Problem 2

Describe precisely what happens at a function call, and justify whether a function can change an outer variable holding an integer by assigning to a parameter. Then justify what happens when the program below is run, and correct it without the statement `global` so that `counter` in the main program increases.

```python
counter = 0
def increase():
    counter = counter + 1
    return counter
print(increase())
```

**Rešitev:**

1. The call evaluates the arguments, sets up a new frame, assigns the arguments to the parameters, executes the body until `return` (without it, `None` is returned), clears the frame away and puts the returned value in the place of the call.
2. A parameter is a new local name that points to the same object as the argument. An integer cannot be changed in place; `p = p + 1` creates a new number and redirects only the local name.
3. Therefore the outer variable still points to the old number after the call: the function cannot change it by assignment.
4. In `increase` the name `counter` is assigned a value, so it is local in the whole body. The right-hand side reads it before it has a local value: `UnboundLocalError`, and `print` prints nothing.
5. The correction: we pass the value as an argument and assign the result back.
   ```python
   def increase(counter):
       return counter + 1

   counter = 0
   counter = increase(counter)
   print(counter)   # 1
   ```
6. Answer: a function does not change an outer integer by assignment; the original program ends with an `UnboundLocalError`, the corrected one prints `1`.

## Drugače: Z analogijo

A function is like a **calculator with a closed case**: the slots are the parameters, the slips of paper put into them are the arguments. It calculates on an internal board (local variables), which it wipes at the end, and a slip with the result drops out of the window (`return`). Your number in the notebook stays the same. The limit of the analogy: with a list, you show where it is; if the calculator corrects it (`append`), it is yours that is corrected.

## Drugače: Uporaba v stroki

In laboratories and industry, functions are the basic unit of programs for processing measurements. In spectrophotometry, the concentration is calculated from the Beer–Lambert law as $c = \dfrac{A}{\varepsilon\, l}$. Instead of copying the formula for each sample, we write

```python
def concentration(A, eps, l=1.0):
    return A / (eps * l)
```

and call it in a loop for each absorbance. For NADH at $340\,\mathrm{nm}$ ($\varepsilon = 6220\,\mathrm{L\,mol^{-1}\,cm^{-1}}$), `concentration(0.311, 6220)` returns the value $5.0 \cdot 10^{-5}\,\mathrm{mol/L}$. A function that only returns a result can be tested with the statement `assert` (which raises an error if the condition is not true) and used in other programs; a mistake is corrected in one place.

## Preveri se

? The name `new` appears in the program from Example 3 (darts). What is true of it?
- It is a variable of the main program that you can print after the loop.
~ A name created in a function no longer exists after the call has ended.
- It is a parameter of the function `remaining`.
~ Parameters are only the names in the brackets after `def`: `score`, `throw` and `valid`. `new` is created only in the body.
+ It is a local variable: it exists only during an individual call of the function.
- It is the value that the function always returns.
~ For an invalid throw the function returns `score`.
> `new` gets its value in the body, so it is local: it is created at the call and disappears after it.

? In what order are the lines printed?
```python
def f(x):
    print("B")
    return x + 1

print("A")
y = f(1)
print("C", y)
```
- `B`, `A`, `C 2`
~ `def` does not execute the body; `print("B")` happens only at the call.
+ `A`, `B`, `C 2`
- `A`, `C 2`, `B`
~ The call `f(1)` ends before `y` has a value.
- `A`, `B`
~ `return` ends only the function, not the program.
> `A` is printed, then the call prints `B` and returns $2$, and finally `C 2`.

? What happens if you run this program?
```python
def win(t):
    t = t + 3

points = 10
points = win(points)
print(points)
```
- It prints `13`.
~ The function calculated $13$ only locally; without `return` it does not return it.
- It prints `10`.
~ That would be the case without the assignment.
+ It prints `None`.
- The program reports an error, because the function has no `return`.
~ A function without `return` is allowed; it returns `None`.
> The function has no `return`, so it returns `None`, which is assigned to the outer `points`.

? The matches ended 2 : 2, 3 : 1 and 0 : 4. How many points in total does the program print?
```python
def result(home, away):
    if home > away:
        return 3
    if home == away:
        return 1
    return 0

print(result(2, 2) + result(3, 1) + result(0, 4))
```
- `None`
~ Every call reaches one of the `return` statements.
- `0`
~ The first `return` that the program reaches is executed, not the last.
+ `4`
- `3`
~ A draw (2 : 2) does not bring $0$: the second condition is true, so the call returns $1$.
> The calls return $1$ (a draw), $3$ (a home win) and $0$ (a loss). The sum is $1 + 3 + 0 = 4$.

? What does the program print?
```python
x = 5
def f(x):
    x = x * 3
    return x - 1

y = f(x + 1)
print(x, y)
```
+ `5 17`
- `18 17`
~ Assigning to the parameter `x` does not change the outer `x`.
- `5 14`
~ The argument is not $5$ but the value of the expression `x + 1`, i.e. $6$.
- `6 17`
~ The expression `x + 1` calculates a new value; it does not change `x`.
> The argument is $6$; the local `x` becomes $6 \cdot 3 = 18$, and $18 - 1 = 17$ is returned. The outer `x` remains $5$.

:::simboli
\text{points} | the team's points in the league | \text{points} = 3 \cdot \text{wins} + 1 \cdot \text{draws} + 0 \cdot \text{losses} | – | returned by the function league_points
\text{wins} | number of wins | | – | a win brings 3 points
\text{draws} | number of draws | | – | a draw brings 1 point
\text{losses} | number of losses | | – | a loss brings 0 points
\text{percentage} | percentage of shots made | \text{percentage} = \dfrac{100 \cdot \text{made}}{\text{shots}} | \% | rounded to one decimal place
\text{made} | number of shots made | | – | parameter of the function percentage
\text{shots} | number of all shots | | – | for $\text{shots} = 0$ the function returns 0
:::
