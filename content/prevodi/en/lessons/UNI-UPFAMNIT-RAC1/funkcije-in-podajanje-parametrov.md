---
izvirnik: 54e52cb97e56
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

This program looks obviously correct, but it is not:

```java
static void increase(int pulse) {
    pulse = pulse + 10;
}

public static void main(String[] a) {
    int pulse = 70;
    increase(pulse);
    System.out.println(pulse);
}
```

The method is called `increase`, it contains `pulse = pulse + 10`, and the two variables even have the same name. Yet the program prints $70$, not $80$.

This is not a fault of Java but its intention: the method gets a **copy** of the data, not the data itself. That is why a hospital program can call a method for a dose or for the body mass index without fear that it will overwrite the patient's data. This is how large programs are put together from small pieces that can be checked separately.

## Razlaga

**1. First, one calculation.** The body mass index (BMI) is the mass in kilograms divided by the square of the height in metres. For Ana with a mass of $60\,\text{kg}$ and a height of $1.65\,\text{m}$:

$$\text{BMI} = \frac{60}{1.65^2} \approx 22.04$$

In a program we would write it like this:

```java
double bmiAna = 60 / (1.65 * 1.65);
```

For Bor ($80\,\text{kg}$; $1.80\,\text{m}$) we copy the same line with different numbers and get $24.69$. For a thousand patients we would have a thousand almost identical lines.

**2. Let us generalise.** Between the two lines only the mass and the height change. We name these two values and write the calculation just once:

```java
static double bmi(double mass,
                  double height) {
    return mass / (height * height);
}
```

This is a **method** (in other languages a **function**): a named piece of a program that we can use many times. Its parts:

- the **header**: `static double bmi(double mass, double height)`; the `double` before the name is the type of the value that the method returns,
- the **parameters**: `mass` and `height`, variables that get their values when the method is called,
- the **body**: a block in curly braces,
- **`return`**: ends the method and returns a value to the caller.

We use the method with a **call**, `bmi(60, 1.65)`. The values in the call are called **arguments**. The first argument goes into the first parameter, the second into the second: the position decides, not the name.

A method that returns nothing has the word `void` instead of a type, like `increase` from the introduction. For now, treat the word `static` as a compulsory part of the header; `main`, where the program starts, is also such a method.

**3. What happens during a call.** During the call `bmi(60, 1.65)` the following happens:

1. The arguments are evaluated: $60$ and $1.65$.
2. For each parameter a **new** variable is created, which gets a copy of the argument.
3. The body is executed. When it reaches `return`, the value is returned to the place of the call.
4. The parameters and all the variables from the body disappear.

This rule is called **passing by value**. Now you understand the introduction: `pulse` in the method `increase` is a different variable from `pulse` in `main`. We added $10$ to a copy, which disappeared at the end of the method.

:::premisli
How would you change the method `increase` and the call so that `main` really prints $80$?
---
The method should return the new value and the caller should store it: `static int increase(int pulse) { return pulse + 10; }` and in `main` `pulse = increase(pulse);`. A method cannot change the caller's variable, but it can give it a new value, which the caller assigns itself.
:::

**4. The scope of variables.** The **scope** of a name is the part of the program in which the name is visible. A variable declared in a block is **local**: it is visible from its declaration to the end of that block. A parameter is visible in the whole body of its method. Take this:

```java
static double bmi(double mass,
                  double height) {
    double square = height * height;
    return mass / square;
}

public static void main(String[] a) {
    double mass = 60;
    double r = bmi(mass, 1.65);
}
```

| Name | Where it is declared | Where it is visible |
|---|---|---|
| `mass`, `height` | header of the method `bmi` | the whole body of `bmi` |
| `square` | body of `bmi` | from the declaration to the end of `bmi` |
| `mass` | body of `main` | from the declaration to the end of `main` |
| `r` | body of `main` | from the declaration to the end of `main` |

The two names `mass` are two different variables. The name `square` does not exist in `main`. The same applies to a loop counter: `i` from `for (int i = 0; …)` exists only in the loop.

**5. A method that calls itself.** Caffeine has a half-life of approximately $5$ hours in the body: every $5$ hours half of it remains. After four cups of coffee with a total of $400\,\text{mg}$ of caffeine, $200\,\text{mg}$ remains after one half-life, $100\,\text{mg}$ after two and $50\,\text{mg}$ after three.

Each value comes from the previous one: the amount after $n$ half-lives is **half the amount after $n - 1$** half-lives. At the start, at $n = 0$, it is $400\,\text{mg}$. We can copy this rule literally:

```java
static double caffeine(int n) {
    if (n == 0) {
        return 400;
    }
    return caffeine(n - 1) / 2;
}
```

The method calls itself. This is called **recursion**. It has two parts:

- the **base case** (`n == 0`): the answer is known without a new call,
- the **recursive step**: we reduce the problem to a smaller problem of the same kind.

The call `caffeine(3)` runs like stairs down and back up:

```text
caffeine(3) waits for caffeine(2)
  caffeine(2) waits for caffeine(1)
    caffeine(1) waits for caffeine(0)
      caffeine(0) returns 400
    caffeine(1) returns 200
  caffeine(2) returns 100
caffeine(3) returns 50
```

Each call has its own `n`, so the values of the four calls open at the same time do not get mixed up.

:::premisli
What happens with the call `caffeine(-1)`?
---
The program does not stop properly. The calls go to $-2$, $-3$, … and never reach `n == 0`. There are more and more open calls until Java reports the error `StackOverflowError`. The recursive step must always approach the base case.
:::

## Rešeni primeri

### Example 1: a call with two arguments

The cardiac output is the amount of blood that the heart pumps in one minute: the pulse times the stroke volume.

```java
static int cardiacOutput(int pulse,
                          int volume) {
    return pulse * volume;
}
```

What does the call `cardiacOutput(72, 70)` return if the pulse is in beats per minute and the volume in millilitres?

**Podatki:** pulse $72$ per minute, stroke volume $70\,\text{ml}$, the method above
**Iščemo:** the returned value

:::formula
The arguments go into the parameters in order; `return` returns the value of the expression.
:::

**Rešitev:**

1. The first argument goes into the first parameter: `pulse` $= 72$, `volume` $= 70$.
2. The body calculates $72 \cdot 70 = 5040$.
3. `return` returns $5040$ to the place of the call.
4. Answer: the call returns $5040$, so the heart pumps $5040\,\text{ml}$ of blood per minute, approximately $5$ litres.

### Example 2: two variables with the same name

```java
static int dosage(int mass) {
    int dose = mass * 10;
    mass = 0;
    return dose;
}

// in main:
int mass = 25;
int dose = 5;
int r = dosage(mass);
System.out.println(
    mass + " " + dose + " " + r);
```

What does the program print?

**Podatki:** in `main` `mass = 25`, `dose = 5`; the method `dosage` above
**Iščemo:** the printed values of `mass`, `dose` and `r`

:::formula
Passing by value: a parameter is a copy of the argument. The local variables of a method are separate from the variables of the caller.
:::

**Rešitev:**

1. During the call the parameter `mass` is created with the value $25$, a copy of the variable from `main`.
2. The local `dose` in the method gets $25 \cdot 10 = 250$. This is a different `dose` from the one in `main`.
3. `mass = 0` changes only the copy in the method.
4. The method returns $250$, which is stored in `r`. The variables `mass` and `dose` in `main` have remained untouched.
5. Answer: the program prints `25 5 250`.

### Example 3: recursion in two steps

Under favourable conditions a bacterial cell divides into two every $20$ minutes. The number of cells after $n$ divisions, starting from one cell, is calculated by this method:

```java
static int cells(int n) {
    if (n == 0) {
        return 1;
    }
    return 2 * cells(n - 1);
}
```

How many cells are there after $2$ hours? How many times altogether is the method `cells` called in this calculation?

**Podatki:** time $2\,\text{h} = 120\,\text{min}$, one division per $20\,\text{min}$, start $1$ cell
**Iščemo:** the value of `cells(n)` and the number of calls

:::formula
$n = \dfrac{\text{time}}{\text{time for one division}}$, then $\text{cells}(n) = 2 \cdot \text{cells}(n-1)$, $\text{cells}(0) = 1$
:::

**Rešitev:**

1. First we find out with which argument we call the method. The number of divisions is $n = \dfrac{120}{20} = 6$.
2. The calls go down: `cells(6)`, `cells(5)`, …, `cells(0)`.
3. The base case returns $1$, then the values are returned upwards and doubled each time: $1, 2, 4, 8, 16, 32, 64$.
4. The calls run from $n = 6$ to $n = 0$, so there are $6 + 1 = 7$. The base case is a call too.
5. Answer: after $2$ hours there are $64$ cells; the method is called $7$ times.

### Example 4: your turn

There are $4$ patients in a waiting room. In how many ways can we arrange them in a queue? We can choose the first one in $n$ ways, and we arrange the rest as a smaller problem with $n - 1$ patients:

```java
static int orderings(int n) {
    if (n <= 1) {
        return 1;
    }
    return n * orderings(n - 1);
}
```

**Podatki:** $n = 4$, the method above
**Iščemo:** the value of `orderings(4)`

:::formula
$\text{orderings}(n) = n \cdot \text{orderings}(n - 1)$, $\text{orderings}(1) = 1$
:::

**Rešitev:**

1. We write it out: `orderings(4)` $= 4 \cdot$ `orderings(3)` $= 4 \cdot 3 \cdot$ `orderings(2)`.
2. Continue to the base case and multiply yourself, then check:

:::premisli
What does `orderings(4)` return?
---
`orderings(2)` $= 2 \cdot$ `orderings(1)` $= 2 \cdot 1 = 2$. So $4 \cdot 3 \cdot 2 = 24$. Four patients can be arranged in $24$ ways.
:::

## Pogoste napake

- **“The method changes my argument.”** Anyone who thinks that `increase(pulse)` increases `pulse` in `main` forgets that the parameter gets a copy. Correction: if you want a new value, return it with `return` and assign it: `pulse = increase(pulse);`.
- **Printing instead of returning.** A method with `System.out.println(result)` only shows the value on the screen; the caller does not get it. The line `double x = bmi(60, 1.65);` works only if the method uses `return`. Correction: methods that calculate should return, and the caller should print.
- **Recursion without an end.** The base case is missing, or the step does not approach it (for example `caffeine(n + 1)`). There are more and more calls and the program crashes with `StackOverflowError`. Correction: write the base case first and check that every call reduces the argument towards it.
- **A name from another block.** In `main` you use `square` from the method `bmi`, and the compiler reports that the name does not exist. A local variable lives only in its own block. Correction: return the value from the method, or declare the variable in the block where you need it.
- **Arguments by name.** Anyone who calls `bmi(height, mass)` and thinks that Java will work out from the names what is what gets a meaningless result without a warning. Correction: write the arguments in the order of the parameters in the header.

## Povzetek

- A method (function) is a named piece of a program with a header (type of the returned value, name, parameters) and a body; `void` means that it returns nothing.
- During a call the arguments are copied into the parameters in order (passing by value); changes to a parameter do not affect the caller.
- `return` ends the method and returns a value to the place of the call.
- Scope: a local variable is visible from its declaration to the end of its block; equal names in different methods are different variables.
- Recursion: a method calls itself on a smaller problem; it needs a base case and a step that approaches it. Each call has its own parameters.

## Za izpit

You must be able to state:

- the parts of a method (header with the type of the returned value, parameters, body, `return`, `void`) and the difference between a parameter and an argument;
- the four steps that happen when a method is called, and what passing by value means;
- what scope is and where a local variable and a parameter are visible;
- what recursion is, what the base case and the recursive step are, and when the recursion stops;
- what is on the call stack during recursive calls and why a `StackOverflowError` occurs;
- a proof by induction that a recursive method is correct (base case, induction step, termination).

### Task 1

Here is a method:

```java
static int f(int n) {
    if (n <= 1) {
        return 1;
    }
    return f(n - 1) + 2 * f(n - 2);
}
```

(a) What does the call `f(6)` return? (b) How many times altogether is the method `f` called? (c) What is the largest number of frames of the method `f` on the call stack at the same time?

**Rešitev:**

1. The base cases: $f(0) = 1$ and $f(1) = 1$.
2. We calculate the values from the bottom up: $f(2) = 1 + 2 \cdot 1 = 3$, $f(3) = 3 + 2 \cdot 1 = 5$, $f(4) = 5 + 2 \cdot 3 = 11$, $f(5) = 11 + 2 \cdot 5 = 21$, $f(6) = 21 + 2 \cdot 11 = 43$.
3. We denote the number of calls by $K(n)$. A call with $n \le 1$ makes no further calls: $K(0) = K(1) = 1$. For $n \ge 2$ we count the call itself and all the calls of both smaller problems: $K(n) = 1 + K(n - 1) + K(n - 2)$.
4. We get $K(2) = 1 + 1 + 1 = 3$, $K(3) = 1 + 3 + 1 = 5$, $K(4) = 1 + 5 + 3 = 9$, $K(5) = 1 + 9 + 5 = 15$, $K(6) = 1 + 15 + 9 = 25$.
5. The stack: the call `f(n - 2)` starts only when `f(n - 1)` has already returned and its frame has been removed. The longest chain of open calls is `f(6)`, `f(5)`, `f(4)`, `f(3)`, `f(2)`, `f(1)`, that is, $6$ frames.
6. Answer: (a) `f(6)` returns $43$; (b) the method is called $25$ times; (c) at most $6$ frames of the method `f` are open at the same time. There are many more calls than different values of $n$ ($7$), because the same smaller problems are calculated several times.

### Task 2

What does the program print? Justify the value of every printed variable using the rules on passing by value and scope.

```java
static int a(int x, int y) {
    x = x + y;
    y = b(x) + y;
    return x * y;
}

static int b(int x) {
    x = x - 3;
    return 2 * x;
}

public static void main(String[] args) {
    int x = 4, y = 7;
    int z = a(y, x);
    b(z);
    System.out.println(x + " " + y + " " + z);
}
```

**Rešitev:**

1. The call `a(y, x)`: the arguments are $7$ and $4$. The position decides, not the name, so the parameter `x` of the method `a` gets $7$ and the parameter `y` gets $4$.
2. In the method `a`: `x` becomes $7 + 4 = 11$.
3. The call `b(x)`: the parameter `x` of the method `b` gets a copy of $11$, becomes $11 - 3 = 8$, and the method returns $2 \cdot 8 = 16$. The variable `x` in the method `a` remains $11$.
4. In the method `a`: `y` becomes $16 + 4 = 20$, and the method returns $11 \cdot 20 = 220$. This value is stored in `z`.
5. The call `b(z)` returns $2 \cdot (220 - 3) = 434$, but the caller does not store the value, so it is lost. `z` remains $220$, because the method changed only its own copy.
6. The variables `x` and `y` in `main` are different variables from the parameters with the same name in the methods `a` and `b`; no method could change them.
7. Answer: the program prints `4 7 220`.

### Task 3

The method calculates the power $a^n$ for an integer $n \ge 0$ (`n / 2` is integer division):

```java
static long power(long a, int n) {
    if (n == 0) {
        return 1;
    }
    long h = power(a, n / 2);
    if (n % 2 == 0) {
        return h * h;
    }
    return h * h * a;
}
```

(a) Prove by induction that the method returns $a^n$ for every $n \ge 0$, and justify that it terminates. (b) How many times is the method called for `power(3, 13)`, and what does it return? (c) Compare this with the number of calls of a method that uses the step $a^n = a \cdot a^{n-1}$.

**Rešitev:**

1. Base case: for $n = 0$ the method returns $1 = a^0$.
2. Induction hypothesis: the method returns the correct value for all exponents smaller than $n$ (we need all the smaller ones, not only $n - 1$, because the call jumps to $\lfloor n/2 \rfloor$). For $n \ge 1$ we have $\lfloor n/2 \rfloor < n$, so $h = a^{\lfloor n/2 \rfloor}$.
3. If $n$ is even, then $n = 2 \lfloor n/2 \rfloor$ and the method returns $h \cdot h = a^{2 \lfloor n/2 \rfloor} = a^n$. If $n$ is odd, then $n = 2 \lfloor n/2 \rfloor + 1$ and the method returns $h \cdot h \cdot a = a^n$. So the statement holds for every $n \ge 0$.
4. Termination: for $n \ge 1$ we have $0 \le \lfloor n/2 \rfloor < n$, so the argument strictly decreases and remains non-negative; after finitely many calls it reaches the base case $n = 0$.
5. The calls for $n = 13$: the exponents are $13 \to 6 \to 3 \to 1 \to 0$, so there are $5$ calls.
6. The values are returned upwards: $1$; then $1 \cdot 1 \cdot 3 = 3$ (for $n = 1$); $3 \cdot 3 \cdot 3 = 27$ (for $n = 3$); $27 \cdot 27 = 729$ (for $n = 6$); $729 \cdot 729 \cdot 3 = 1\,594\,323$ (for $n = 13$).
7. The method with the step $a \cdot a^{n-1}$ is called for $n = 13, 12, \ldots, 0$, that is, $13 + 1 = 14$ times. In general it needs $n + 1$ calls, while for $n \ge 1$ the method with halving needs only $\lfloor \log_2 n \rfloor + 2$ calls: for $n = 1000$ this is $11$ instead of $1001$.
8. Answer: the method is correct and terminates for every $n \ge 0$; `power(3, 13)` returns $1\,594\,323$ after $5$ calls, while simple recursion would need $14$.

## Drugače: Z analogijo

Imagine that a family doctor sends a patient to a specialist. She does not give the specialist the original file but a **photocopy** of the results. The specialist can write on the copy, and the original remains untouched. This is passing by value. When the specialist has finished, they send back **their report**: this is `return`. The family doctor puts it into the file herself, like a caller with `pulse = increase(pulse);`.

Every surgery has its own drawer. A folder named “mass” in the cardiologist's drawer and a folder named “mass” in the family doctor's drawer are two different folders. This is scope.

Recursion is like a chain of consultations: each doctor asks a colleague about a slightly easier case, until the last one knows the answer without asking. Then the answers go back along the chain, and each doctor adds their part.

## Drugače: Bolj natančno

**The call stack.** At every call Java puts a **frame** on the **stack**, containing the parameters, the local variables and the place to return to. At `return` the frame is removed. For `caffeine(3)` there are four frames on the stack at the same time, each with its own `n`. The stack is limited, so very deep recursion causes a `StackOverflowError` even for a correct algorithm; in that case we rewrite it as a loop.

**Always by value.** Java passes all arguments by value. For arrays and objects (you will meet them in the next chapters) the value of a variable is a **reference**, that is, the address of the data. The address is copied, so a method can change the contents of an array, but it cannot redirect the caller's variable to another array.

**Correctness of recursion by induction.** We claim: for every $n \ge 0$, $\text{caffeine}(n) = \dfrac{400}{2^n}$.

- Base case: $\text{caffeine}(0) = 400 = \dfrac{400}{2^0}$.
- Induction step: if $\text{caffeine}(n-1) = \dfrac{400}{2^{n-1}}$ holds, then the method returns $\dfrac{400}{2^{n-1}} : 2 = \dfrac{400}{2^n}$.

And termination: for $n \ge 0$ the argument decreases by $1$ each time, so after $n$ steps it reaches $0$. For $n < 0$ the method does not terminate, so a correct method would reject negative arguments.

## Preveri se

? In the call `bmi(80, 1.8)`, `80` and `1.8` are …
- the parameters of the method
~ The parameters are the names in the header of the method (`mass`, `height`). The values in the call are something else.
+ the arguments, copies of which are given to the parameters `mass` and `height`
- local variables of the method `main`
~ These are written values, not named variables; they are not declared anywhere.
- the values that the method returns
~ The method returns one result with `return`; these two pieces of data are what the caller gives to it.
> The values in the call are arguments. During the call they are copied in order into the parameters from the header.

? The call `caffeine(2)` opens several calls. In what order do these calls **return** their results?
- `caffeine(2)`, `caffeine(1)`, `caffeine(0)`
~ This is the order in which the calls start. But they cannot return before they get the answer of the smaller call.
+ `caffeine(0)`, `caffeine(1)`, `caffeine(2)`
- `caffeine(2)`, `caffeine(0)`, `caffeine(1)`
~ `caffeine(2)` needs the result of `caffeine(1)`, so it cannot return first.
> The base case returns first, then each call finishes its calculation with the result of the smaller call: the last to start is the first to finish.

? What happens if we call `bmi(1.65, 60)` instead of `bmi(60, 1.65)`?
- Java works out the correct order from the names of the parameters and returns $22.04$.
~ Arguments have no names; they go into the parameters by position.
- The compiler reports an error, because the arguments do not match.
~ Both arguments are numbers that Java accepts as `double` (it converts the integer $60$ automatically), so the compiler has nothing to report.
+ The program runs without an error but returns a meaninglessly small number.
> `mass` gets $1.65$ and `height` gets $60$, so the result is $\frac{1.65}{3600} \approx 0.00046$. The order of the arguments matters, but the computer does not notice the mistake.

? We have `static int f(int x) { x = x * 2; return x + 1; }`. In `main` we write `int a = 5; int b = f(a);`. What are `a` and `b`?
- `a` is $10$, `b` is $11$
~ `x = x * 2` changes only the copy in the method; `a` in `main` remains $5$.
- `a` is $5$, `b` is $10$
~ The method returns `x + 1`, not just the doubled `x`.
+ `a` is $5$, `b` is $11$
- `a` is $11$, `b` is $11$
~ The returned value goes into `b`, not back into the argument `a`.
> The parameter `x` gets a copy of $5$, doubles to $10$, and the method returns $11$. The variable `a` remains $5$.

? What does `caffeine(4)` return with the method from the explanation (initially $400\,\text{mg}$, each step halves it)?
- $50$
~ This is `caffeine(3)`: one half-life too few.
- $100$
~ This is $400 : 4$. Each step divides by $2$, so after four steps you divide by $2^4$.
+ $25$
- $12.5$
~ The base case `caffeine(0)` returns $400$ without halving; here there is one half-life too many.
> $400 \to 200 \to 100 \to 50 \to 25$: $\frac{400}{2^4} = 25\,\text{mg}$.

:::simboli
n | argument of the recursive method: number of half-lives or divisions, in Example 4 number of patients | n = \frac{\text{time}}{\text{time for one division}} | – | cells(n) = 2 · cells(n − 1)
:::
