---
izvirnik: 0eef8acff448
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Suppose you are writing a program for bank accounts. You already know how to use dictionaries and functions, so you store an account as a dictionary and write a function:

```python
account = {"owner": "Ana", "balance": 100}

def deposit(account, amount):
    account["balance"] = account["balance"] + amount
```

This works as long as the program is small. When you have accounts, customers and cards, the functions get mixed up. Nobody stops you if you call a function for cards on an account. Nor does anything guarantee that every account dictionary has the keys `"owner"` and `"balance"`: each may be put together in its own way.

A **class** ties data and the functions that work with them into one whole. This lets you write: “an account has an owner and a balance, and you can deposit money into it or withdraw money from it”. Most larger programs are based on this, including the libraries you will use (files, strings and lists are objects in Python too).

## Razlaga

**1. Class and object.** A **class** is a plan: it describes what data a certain kind of thing has and what it can do. An **object** (also an *instance*) is one concrete thing made according to this plan. There is one class `Account`, but there can be any number of `Account` objects (Ana's account, Bor's account …).

You know this already: `list` is a class, and every list you create is an object of this class. The call `[1, 2].append(3)` is a call of the **method** `append` on this object.

**2. Constructor.** We define a class with the word `class`. The special method `__init__` (two underscores in front and behind) is the **constructor**: Python calls it itself when you create a new object.

```python
class Account:
    def __init__(self, owner, balance):
        self.owner = owner
        self.balance = balance
```

You create an object by calling the class like a function:

```python
a = Account("Ana", 100)
```

What happens: Python makes an empty object, then calls `__init__` and passes this new object to it as the first argument. By convention this parameter is called **`self`** (“me myself”). The other arguments, `"Ana"` and `100`, go into `owner` and `balance`. At the end the object is stored in `a`.

**3. Attributes.** The line `self.balance = balance` adds an **attribute** to the object: a variable that belongs to this object. You read or change an attribute with a dot:

```python
>>> a.owner
'Ana'
>>> a.balance = 250
>>> a.balance
250
```

Each object has its own attributes. After `b = Account("Bor", 20)` we have two separate objects:

| Name | Object | `owner` | `balance` |
|---|---|---|---|
| `a` | first `Account` | `"Ana"` | `250` |
| `b` | second `Account` | `"Bor"` | `20` |

Careful: in `__init__`, `balance` and `self.balance` are two different things. The first is a parameter, which disappears when the function ends. The second is an attribute, which stays in the object.

**4. Methods.** A **method** is a function defined inside a class. Its first parameter is always `self`, the object on which we call it:

```python
class Account:
    def __init__(self, owner, balance):
        self.owner = owner
        self.balance = balance

    def deposit(self, amount):
        self.balance = self.balance + amount

    def withdraw(self, amount):
        if amount > self.balance:
            return False
        self.balance = self.balance - amount
        return True
```

You call a method with a dot and brackets: `a.deposit(50)`. Python itself puts `a` in the place of `self` and `50` in the place of `amount`. So in the call you give one argument fewer than there are parameters in the definition.

The method `withdraw` shows why a class is useful: the rule “do not withdraw more than you have” is written in one place, next to the data it protects.

:::premisli
We have `a = Account("Ana", 100)` and `b = Account("Bor", 20)`. We call `a.deposit(30)`. What is `b.balance` now? Why?
---
Still `20`. The method changed `self.balance`, and in this call `self` was the object `a`. The object `b` has its own attribute `balance`, which nobody changed.
:::

**5. Name and object.** A variable does not contain an object but **points to it**, just as with lists. The assignment `c = a` does not make a new account but a new name for the same account:

:::risba skica
opis: On the left are the names a, c and b, on the right two rectangles that represent objects. Arrows lead from the names a and c to the same rectangle labelled Account: owner "Ana", balance 130. An arrow leads from the name b to the other rectangle labelled Account: owner "Bor", balance 20.
območje: 0; 0 .. 14; 8
pravokotnik: 4,5; 4,4 .. 13,5; 7,6 | modra | ozadje
napis: 9; 6,7 | Account: | sredina
napis: 9; 5,3 | owner "Ana", balance 130 | sredina
pravokotnik: 4,5; 0,4 .. 13,5; 3,6 | oranžna | ozadje
napis: 9; 2,7 | Account: | sredina
napis: 9; 1,3 | owner "Bor", balance 20 | sredina
napis: 1; 7 | a | levo | debelo
napis: 1; 5 | c | levo | debelo
napis: 1; 2 | b | levo | debelo
puščica: 1,3; 7 -> 4,5; 6,4
puščica: 1,3; 5 -> 4,5; 5,6
puščica: 1,3; 2 -> 4,5; 2
podnapis: The names a and c point to the same object, the name b to another.
:::

A new object is created only by calling the class, for example `Account("Ana", 130)`.

:::premisli
After `c = a` we call `c.withdraw(30)`. What is `a.balance` if it was `130` before? Make a prediction.
---
`100`. The names `a` and `c` point to the same object, so a change through `c` is also visible through `a`. The same happens with lists after `t2 = t1`.
:::

## Rešeni primeri

### Example 1 (easier): a point in the plane

We are given the class:

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def distance(self):
        return (self.x ** 2 + self.y ** 2) ** 0.5
```

What do `t.x` and `t.distance()` return after `t = Point(3, 4)`?

**Podatki:** the class `Point` with the attributes `x`, `y` and the method `distance`; the call `t = Point(3, 4)`
**Iščemo:** the value of the attribute `t.x` and the result of `t.distance()`

:::formula
The constructor stores the arguments in attributes; in a method `self` is the object before the dot. Distance from the origin: $\sqrt{x^2 + y^2}$.
:::

**Rešitev:**

1. The call `Point(3, 4)` creates an object and calls `__init__` with `self` = the new object, `x = 3`, `y = 4`.
2. The constructor sets `self.x = 3` and `self.y = 4`, so `t.x` returns `3`.
3. In `t.distance()`, `self` is the object `t`, so the method calculates with `self.x = 3` and `self.y = 4`.
4. $3^2 + 4^2 = 25$, the square root of $25$ is $5$; since the exponent `0.5` is of type `float`, Python returns `5.0`.
5. Answer: `t.x` is `3`, `t.distance()` returns `5.0`.

### Example 2: tracing the balance of an account

With the class `Account` from the Explanation we run:

```python
a = Account("Ana", 100)
a.deposit(50)
ok = a.withdraw(200)
a.withdraw(30)
```

What is `a.balance` at the end, and what is stored in `ok`?

**Podatki:** initial balance $100$, deposit $50$, attempted withdrawal $200$, withdrawal $30$; the method `withdraw` returns `False` and does not change the balance if the amount is greater than the balance
**Iščemo:** the final value of `a.balance` and the value of `ok`

:::formula
Every method call changes an attribute of the object before the dot: `deposit` adds, `withdraw` subtracts only if there is enough money.
:::

**Rešitev:**

1. Constructor: `a.balance` is `100`.
2. `a.deposit(50)`: $100 + 50 = 150$, `a.balance` is `150`.
3. `a.withdraw(200)`: the condition `200 > 150` is true, so the method immediately returns `False`; the balance stays `150`, `ok` is `False`.
4. `a.withdraw(30)`: the condition `30 > 150` is not true, so $150 - 30 = 120$, and the method returns `True` (we do not store the value).
5. Answer: at the end `a.balance` equals `120` and `ok` equals `False`.

### Example 3 (harder): you write the class yourself

Write a class `Rectangle`. The constructor takes the width and the height. The method `area` returns the area, `perimeter` the perimeter, and `enlarge(factor)` multiplies both sides by the factor. What does `p.perimeter()` return after `p = Rectangle(3, 4)` and `p.enlarge(2)`?

**Podatki:** width $3$, height $4$, enlargement factor $2$; required methods `area`, `perimeter`, `enlarge`
**Iščemo:** the code of the class and the value of `p.perimeter()` after the enlargement

:::formula
Set the attributes in `__init__`; a method that changes the object overwrites `self.attribute`. $S = a \cdot b$, $o = 2(a + b)$.
:::

**Rešitev:**

1. We store the data that every rectangle has as the attributes `self.width` and `self.height` in the constructor.
2. The methods `area` and `perimeter` only calculate from the attributes and return the result with `return`.
3. The method `enlarge` returns nothing but changes the attributes:

```python
class Rectangle:
    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height

    def perimeter(self):
        return 2 * (self.width + self.height)

    def enlarge(self, factor):
        self.width = self.width * factor
        self.height = self.height * factor
```

4. Before the enlargement: area $3 \cdot 4 = 12$, perimeter $2 \cdot (3 + 4) = 14$.
5. `p.enlarge(2)`: the width becomes $3 \cdot 2 = 6$, the height $4 \cdot 2 = 8$.
6. `p.perimeter()` now calculates with the new attributes: $2 \cdot (6 + 8) = 28$.
7. Answer: after the enlargement `p.perimeter()` returns `28` (and `p.area()` returns `48`).

### Example 4: your turn

The class `Basket` keeps the prices of items in a dictionary. Complete the method `total`, which returns the sum of all the prices, and calculate the result after three calls of `add`.

```python
class Basket:
    def __init__(self):
        self.prices = {}

    def add(self, name, price):
        self.prices[name] = price

    def total(self):
        pass  # complete this

k = Basket()
k.add("bread", 2.5)
k.add("milk", 1.5)
k.add("apples", 0.75)
```

**Podatki:** an empty basket, the items bread €$2.5$, milk €$1.5$, apples €$0.75$
**Iščemo:** the body of the method `total` and the value of `k.total()`

:::formula
The method reads the attribute `self.prices`; the sum of the values of a dictionary is `sum(dictionary.values())`.
:::

**Rešitev:**

1. The constructor has no parameters except `self`, so we call `Basket()` without arguments. Each new object gets its own empty dictionary.
2. After three calls of `add`, `k.prices` equals `{"bread": 2.5, "milk": 1.5, "apples": 0.75}`.
3. Write the body of the method `total` yourself and calculate the value, then check:

:::premisli
What does the method `total` look like, and what does `k.total()` return?
---
```python
def total(self):
    return sum(self.prices.values())
```
It returns `4.75`, because $2.5 + 1.5 + 0.75 = 4.75$. Without `self.` the method would not find the dictionary.
:::

## Pogoste napake

- **`self` forgotten in the definition.** A student writes `def perimeter():` because they give no argument in the call `p.perimeter()`. But Python passes the object `p` itself, so it reports `TypeError: Rectangle.perimeter() takes 0 positional arguments but 1 was given`. The first parameter of every method is `self`.
- **No `self.` in a method.** In the method `deposit` a student writes `balance = balance + amount`. This is a local variable that does not exist, so they get an error; and if they only assign to it (`balance = 0`), the attribute stays unchanged. You always access the attributes of an object with `self.name`.
- **The constructor should return the object.** A student writes `return self` in `__init__` or calls `a.__init__(...)` by hand. The object is created by the class call `Account(...)`; `__init__` only fills it with attributes and must not return anything (Python reports a `TypeError`).
- **Calling a method without brackets.** `p.area` is not a number but the method itself; printing it shows something like `<bound method ...>`. For the calculation you need `p.area()`.
- **`c = a` makes a copy.** As with lists, assignment does not copy an object but adds a new name for the same object. If you want another account, call `Account(...)`.

## Povzetek

- A class (`class Name:`) is a plan, an object is an instance created by the call `Name(...)`.
- The constructor `__init__(self, ...)` is called automatically on creation; in it we set the attributes `self.attribute = value`.
- An attribute is a piece of data of an object, accessed with a dot (`a.balance`); each object has its own attributes.
- A method is a function in a class with the first parameter `self`; the call `a.deposit(50)` means `Account.deposit(a, 50)`.
- A variable points to an object; `c = a` does not make a copy.

## Za izpit

You should be able to state:
- the definition of a class and of an object (instance), and how an object is created: the call `Name(...)` creates an empty object and calls `__init__` on it;
- what `self` is and why the call `a.deposit(50)` is the same as the call `Account.deposit(a, 50)`;
- the difference between a parameter or local variable of a method and the attribute `self.name`;
- the difference between an object attribute (set in `__init__`) and a class attribute (written in the class body), and why we do not keep mutable data in a class attribute;
- that a variable points to an object: `c = a` does not make a copy, and the same holds for a list that an object stores in an attribute;
- what the special methods `__str__` and `__eq__` are for.

### Task 1

The class `Polynomial` keeps the coefficients of a polynomial in a list; `coeffs[i]` is the coefficient of $x^i$.

```python
class Polynomial:
    def __init__(self, coeffs):
        self.coeffs = coeffs

    def degree(self):
        return len(self.coeffs) - 1

    def value(self, x):
        v = 0
        for k in reversed(self.coeffs):
            v = v * x + k
        return v

    def derivative(self):
        new = []
        for i in range(1, len(self.coeffs)):
            new.append(i * self.coeffs[i])
        return Polynomial(new)

    def multiply(self, c):
        for i in range(len(self.coeffs)):
            self.coeffs[i] = self.coeffs[i] * c

t = [1, -3, 0, 2]
p = Polynomial(t)
q = p.derivative()
r = p
r.multiply(2)
t.append(1)
print(p.value(2), q.value(2), p.degree(), q.degree())
```

(a) What does the program print? At each step say which objects the names `t`, `p`, `q` and `r` point to. (b) Change one line of the class so that changing the list `t` outside the class no longer affects the polynomial, and say what the program prints after the correction.

**Rešitev:**

1. `p = Polynomial(t)`: the constructor executes `self.coeffs = coeffs`, so `p.coeffs` and `t` point to the same list `[1, -3, 0, 2]`. The polynomial is $1 - 3x + 2x^3$.
2. `q = p.derivative()`: the method builds a new list `[1 * (-3), 2 * 0, 3 * 2]`, that is `[-3, 0, 6]`, and returns a new object. `q` is $-3 + 6x^2$ and shares nothing with `p`.
3. `r = p`: a new name for the same object, there is no new polynomial.
4. `r.multiply(2)`: `self` is the object that `r` and `p` point to. The shared list becomes `[2, -6, 0, 4]`; we see this through `p.coeffs` and through `t`. The object `q` was created earlier and stays `[-3, 0, 6]`.
5. `t.append(1)`: since `t` is the same list as `p.coeffs`, the polynomial `p` now has the coefficients `[2, -6, 0, 4, 1]`, that is $2 - 6x + 4x^3 + x^4$.
6. `p.value(2)`: $2 - 6 \cdot 2 + 4 \cdot 2^3 + 2^4 = 2 - 12 + 32 + 16 = 38$. `q.value(2)`: $-3 + 6 \cdot 2^2 = 21$.
7. `p.degree()` returns $5 - 1 = 4$, `q.degree()` returns $3 - 1 = 2$. The program prints `38 21 4 2`.
8. (b) In the constructor we write `self.coeffs = list(coeffs)`. The object gets its own copy of the list, so `t.append(1)` changes only `t`. The names `r` and `p` still point to the same object, so the multiplication by $2$ remains: `p.coeffs` is `[2, -6, 0, 4]`.
9. After the correction: `p.value(2)` is $2 - 12 + 32 = 22$, `p.degree()` is $4 - 1 = 3$; `q` does not change.
10. Answer: (a) `38 21 4 2`; (b) with `self.coeffs = list(coeffs)` the program prints `22 21 3 2`.

### Task 2

State precisely the difference between a class attribute and an object attribute. Then justify what the program below prints, and correct the class so that every group has its own members.

```python
class Group:
    members = []

    def __init__(self, name):
        self.name = name

    def add(self, person):
        self.members.append(person)

a = Group("A")
b = Group("B")
a.add("Ana")
b.add("Bor")
b.name = "C"
print(len(a.members), a.name, a.members is b.members)
```

**Rešitev:**

1. An object attribute is created by the assignment `self.name = value` (usually in `__init__`) and belongs to one object; each object has its own.
2. A class attribute is a variable written in the class body outside the methods. It exists once, in the class, and is shared by all the objects of this class.
3. When Python reads `self.members`, it first looks for the attribute in the object; since it is not there, Python finds it in the class. For `a` and `b` this is the same list `Group.members`.
4. `a.add("Ana")` and `b.add("Bor")` therefore add to the same list, which at the end is `["Ana", "Bor"]`. The method `append` changes the list and assigns nothing, so no new object attribute is created.
5. `b.name = "C"` is an assignment to an attribute of the object `b`; the attribute `a.name` is separate and stays `"A"`.
6. The program prints `2 A True`: `len(a.members)` is $2$, `a.name` is `"A"`, and the expression `a.members is b.members` is `True`, because there is only one list.
7. Correction: we delete the line `members = []` and add `self.members = []` to the constructor. Every call `Group(...)` then creates a new empty list, and the program prints `1 A False`.

### Task 3

Write a class `Fraction` for fractions with a positive numerator and denominator. The constructor reduces the fraction to its lowest terms. The method `plus(other)` returns a new fraction, the sum of the two, and changes neither of the summands. Add `__eq__` and `__str__` (output of the form `7/15`). What does `print(Fraction(1, 6).plus(Fraction(3, 10)))` print? Justify why, without the method `__eq__`, the expression `Fraction(1, 2) == Fraction(1, 2)` returns `False`.

**Rešitev:**

1. The attributes are `self.num` and `self.den`. To simplify the fraction in the constructor, we find the highest common factor with Euclid's algorithm and divide both parts by it.
2. `plus` uses $\frac{a}{b} + \frac{c}{d} = \frac{ad + cb}{bd}$ and returns the result with the call `Fraction(...)`; this way the constructor itself simplifies it, and the objects `self` and `other` stay unchanged.

```python
class Fraction:
    def __init__(self, num, den):
        a, b = num, den
        while b != 0:
            a, b = b, a % b
        self.num = num // a
        self.den = den // a

    def plus(self, other):
        return Fraction(self.num * other.den + other.num * self.den,
                        self.den * other.den)

    def __eq__(self, other):
        return self.num == other.num and self.den == other.den

    def __str__(self):
        return str(self.num) + "/" + str(self.den)
```

3. `Fraction(1, 6)` and `Fraction(3, 10)` are already in lowest terms. In `plus` the numerator is $1 \cdot 10 + 3 \cdot 6 = 28$ and the denominator $6 \cdot 10 = 60$.
4. The constructor of the new fraction: Euclid's algorithm on the pair $(28, 60)$ gives the sequence $(60, 28)$, $(28, 4)$, $(4, 0)$, and the common factor is $4$. The attributes are $28 : 4 = 7$ and $60 : 4 = 15$.
5. `print` calls `__str__`, so `7/15` is printed.
6. Without `__eq__`, the operator `==` for objects of your own class compares whether the operands are the same object. Every call `Fraction(1, 2)` creates a new object, so the result is `False` even though the attributes are equal. With `__eq__` we compare the attributes; since the constructor simplifies, `Fraction(2, 4) == Fraction(1, 2)` is also `True`.

## Drugače: Uporaba v stroki

In their work, a mathematician and a physicist almost never write everything themselves but use objects from libraries. In the module `fractions`, `Fraction` is a **class**: `Fraction(1, 3)` calls the **constructor**, and the **attributes** `numerator` and `denominator` keep the numerator and the denominator. The sum `Fraction(1, 3) + Fraction(1, 6)` is exactly `Fraction(1, 2)`, whereas `0.1 + 0.2` gives `0.30000000000000004`.

In numerical computations a matrix is an **object** of the class `ndarray` from the NumPy library. The attribute `A.shape` tells you its size, for example `(1000, 1000)`, and the **method** `A.sum()` adds up all million elements. In a simulation of particle motion, each particle is an object with attributes for position and velocity and a method that moves it by one time step.

Here too `c = a` has consequences. A $1000 \times 1000$ matrix of real numbers takes up $8$ MB. `B = A` uses no new memory, but the change `B[0, 0] = 5` also changes `A`. A separate matrix is made by `A.copy()`, which takes up another $8$ MB.

## Drugače: Korak za korakom s številkami

When tracing a program with objects, make a table: a row for each call, a column for each attribute. For Example 2:

| Call | `self` | `a.balance` after the call | Returns |
|---|---|---|---|
| `Account("Ana", 100)` | new object | `100` | object |
| `a.deposit(50)` | `a` | `150` | `None` |
| `a.withdraw(200)` | `a` | `150` | `False` |
| `a.withdraw(30)` | `a` | `120` | `True` |

1. For each call, first write down which object is `self` (the one before the dot).
2. Read the old values of the attributes from the previous row.
3. Execute the body of the method and write the new values in the table.
4. If the method has no `return`, it returns `None`.

## Drugače: Bolj natančno

**What a method call really is.** Python translates the expression `a.deposit(50)` into `Account.deposit(a, 50)`. A method is an ordinary function stored in a class; `self` is not a reserved word but only the agreed name of the first parameter.

**Class attributes and object attributes.** A variable written directly in the class body (outside the methods) is an attribute of the **class** and is shared by all the objects:

```python
class Basket:
    prices = {}          # one dictionary for ALL baskets
```

If we wrote `Basket` like this, every `add` would write into the same dictionary and all baskets would have the same items. So create mutable data (lists, dictionaries) in `__init__` as `self.prices = {}`.

**Printing an object.** By default, `print(a)` prints something like `<__main__.Account object at 0x...>`. If you add a method `__str__(self)` that returns a string to the class, `print` uses this string. Methods with names of the form `__name__` (special methods) determine how an object behaves in built-in operations, for example `__eq__` for `==` and `__len__` for `len`.

**Why not a dictionary.** A Python object actually keeps its attributes in the dictionary `a.__dict__`. A class adds two things: the methods are tied to the data, and all objects of the same class have the same structure, so the program is easier to read and check.

## Preveri se

? What is the constructor in a Python class?
- A method that you must call by hand before you use an object.
~ You do not call the constructor yourself: Python calls it on `Account(...)`.
+ The method `__init__`, which runs automatically when an object is created and sets the attributes.
- A method that returns the new object with `return`.
~ The object is created by the class call; `__init__` must not return anything.
> On `Account("Ana", 100)` Python creates an object and calls `__init__` on it, which sets the initial attributes.

? A method is defined as `def deposit(self, amount):`. How many arguments do you give in the call `a.deposit(...)`?
- Two: the object and the amount.
~ Python itself passes the object before the dot as `self`, so you do not write it in the brackets.
+ One: the amount.
- None.
~ The parameter `amount` must get a value, otherwise Python reports an error.
> The call `a.deposit(50)` is the same as `Account.deposit(a, 50)`: `self` is `a`, `amount` is `50`.

? We have `a = Account("Ana", 100)`, then `c = a` and `c.deposit(20)`. What is `a.balance`?
- `100`
~ `c = a` does not make a copy. Both names point to the same object.
+ `120`
- `20`
~ `deposit` adds the amount to the balance; it does not set the balance to the amount.
> `a` and `c` are two names for one object, so the deposit is also visible through `a`: $100 + 20 = 120$.

? For the class `Rectangle` from Example 3 we run `p = Rectangle(5, 2)` and `p.enlarge(3)`. What does `p.area()` return?
- `10`
~ This is the area before the enlargement. `enlarge` changed the attributes of the object.
- `30`
~ Both sides were enlarged, so the area increases ninefold, not threefold.
+ `90`
> After the enlargement the width is $5 \cdot 3 = 15$ and the height $2 \cdot 3 = 6$, so the area is $15 \cdot 6 = 90$.

? In the class `Point` we write `def move(self, dx): x = self.x + dx`. What happens after `t = Point(3, 4)` and `t.move(2)`?
- `t.x` becomes `5`.
~ `x` without `self.` is a local variable of the method, which disappears when the method ends.
+ `t.x` stays `3`.
- Python reports an error, because `x` is not defined.
~ The assignment `x = ...` creates the local variable, so there is no error; only the attribute does not change.
> You change the attribute only with `self.x = self.x + dx`. Without `self.` the result is stored in a local variable.

:::simboli
x, y | coordinates of the point | | | the distance from the origin is √(x² + y²)
S | area of the rectangle | S = a \cdot b
o | perimeter of the rectangle | o = 2(a + b)
a, b | sides of the rectangle
:::
