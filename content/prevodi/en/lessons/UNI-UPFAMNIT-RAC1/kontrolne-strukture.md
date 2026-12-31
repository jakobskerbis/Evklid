---
izvirnik: 5efea238a9da
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A mobile plan costs €$10$ a month and includes $10\,\text{GB}$ of data. Each additional gigabyte costs €$2$, but the operator promises that the bill will never exceed €$25$. How much do you pay if you use $7\,\text{GB}$? How much for $12\,\text{GB}$ and how much for $25\,\text{GB}$?

You can work out the answers in half a minute. But the operator does this for a million users, so it needs a program that **selects** the right calculation for each of them. Similarly, a phone has to check its battery again every minute, so it must be able to **repeat** something.

Statements that decide which part of a program is executed and how many times are called **control structures**.

## Razlaga

**1. Three bills.** Let us calculate all three cases from the introduction and write down what we did:

| Usage | What we check | Calculation | Price |
|---|---|---|---|
| $7\,\text{GB}$ | $7 \le 10$? yes | basic price | €$10$ |
| $12\,\text{GB}$ | $12 \le 10$? no | $10 + 2 \cdot 2 = 14$ | €$14$ |
| $25\,\text{GB}$ | $25 \le 10$? no | $10 + 2 \cdot 15 = 40$, more than $25$ | €$25$ |

Do you notice a pattern? Before we calculated anything, we answered a question with the answer *yes* or *no*. Only the answer told us which calculation follows.

In a program such a question is called a **condition**. It is a logical expression whose value is `true` or `false`, for example `gb <= 10`. The statement that selects one of two paths depending on the condition is the **conditional statement** `if`:

```java
int price;
if (gb <= 10) {
    price = 10;
} else {
    price = 10 + 2 * (gb - 10);
    if (price > 25) {
        price = 25;
    }
}
```

If the condition is true, the first **block** (in curly braces) is executed, otherwise the block after `else`. You can leave out the `else` part; then nothing happens if the condition is false. There can be another `if` inside a block. This is called **nesting**.

When there are more than two possibilities, we chain the conditions with `else if`. The program checks them from top to bottom and executes only the first branch whose condition is true.

:::premisli
What is the smallest whole-number usage in GB at which the limit starts to apply, so that the bill is exactly €$25$? Predict before you calculate.
---
At $18\,\text{GB}$. At $17\,\text{GB}$ the bill is $10 + 2 \cdot 7 = 24$ euros, which is still below the limit. At $18\,\text{GB}$ it would be $10 + 2 \cdot 8 = 26$ euros, so the inner `if` lowers the price to €$25$.
:::

**2. The same step, again and again.** A phone has a full battery ($100$ per cent). While you watch a video it loses $10$ percentage points per hour. How many hours does it last? By hand you write $100$, $90$, $80$, … and do the same thing each time: you subtract $10$, add one hour and look whether the battery is still above zero.

A pattern again: the same step is repeated **as long as** a condition holds. Such a structure is called a **loop**. The most general one is `while`:

```java
int b = 100;
int hours = 0;
while (b > 0) {
    b = b - 10;
    hours = hours + 1;
}
```

The loop first checks the condition. If it is true, it executes the body (a block) and then checks the condition again. When the condition is false, the program continues after the loop. One execution of the body is called an **iteration**. Here there are $10$ iterations; at the end `b` is equal to $0$ and `hours` is equal to $10$.

:::premisli
And what if the battery dropped by $30$ points per hour? How many iterations does the loop make, and what is `b` after it?
---
Four iterations: $100 \to 70 \to 40 \to 10 \to -20$. The condition `b > 0` is checked only at the start of an iteration, so the loop “jumps over” zero and ends at $-20$. A loop does not stop exactly at the limit, but when the condition is not satisfied for the first time.
:::

When you know in advance how many times you repeat something, the `for` loop is shorter. Its header has three parts: the initial value of the counter, the condition, and the change of the counter after each iteration:

```java
for (int i = 1; i <= 5; i++) {
    System.out.println("Reminder " + i);
}
```

This loop prints five reminders. The notation `i++` means `i = i + 1`. You can rewrite every `for` loop as a `while` loop and vice versa.

**3. Three building blocks.** Look at all the programs above. They are made up of only three kinds of building blocks:

- **sequence**: statements are executed one after another,
- **selection**: `if` selects one of the paths,
- **repetition**: `while` or `for` repeats a block.

The Böhm–Jacopini theorem says: **every algorithm can be written using only sequence, selection and repetition**, nested in any way.

This leads to a way of working called **structured decomposition** (breaking down from top to bottom). First you divide the task into a few large steps. Then you break each step down further, until every part is a single building block. An example for “how many hours does a phone with a power-saving mode last” (Example 3 below):

:::risba skica
opis: A tree of the breakdown from top to bottom. At the top is the task “calculate the battery life”. Three steps come from it: “set b = 100, hours = 0” (sequence), “while b > 0” (repetition) and “print hours”. The step “while b > 0” is broken down further into “select the usage” (selection) and “increase hours”.
območje: 0; 0 .. 20; 13
pravokotnik: 0,5; 11,3 .. 12; 12,7 | ozadje
napis: 6,25; 12 | calculate the battery life
črta: 1,25; 11,3 -> 1,25; 2 | debelo
črta: 1,25; 10 -> 2,5; 10 | debelo
črta: 1,25; 8 -> 2,5; 8 | debelo
črta: 1,25; 2 -> 2,5; 2 | debelo
pravokotnik: 2,5; 9,3 .. 14; 10,7 | ozadje
napis: 8,25; 10 | set b = 100, hours = 0
napis: 14,4; 10 | sequence | desno | siva
pravokotnik: 2,5; 7,3 .. 14; 8,7 | ozadje
napis: 8,25; 8 | while b > 0
napis: 14,4; 8 | repetition | desno | siva
črta: 3,75; 7,3 -> 3,75; 4 | debelo
črta: 3,75; 6 -> 5; 6 | debelo
črta: 3,75; 4 -> 5; 4 | debelo
pravokotnik: 5; 5,3 .. 14; 6,7 | ozadje
napis: 9,5; 6 | select the usage
napis: 14,4; 6 | selection | desno | siva
pravokotnik: 5; 3,3 .. 14; 4,7 | ozadje
napis: 9,5; 4 | increase hours
pravokotnik: 2,5; 1,3 .. 14; 2,7 | ozadje
napis: 8,25; 2 | print hours
podnapis: Structured decomposition: every leaf of the tree is one building block
:::

## Rešeni primeri

### Example 1: a chain of conditions

A phone selects its operating mode with a chain of conditions:

```java
if (b <= 5) {
    mode = "off";
} else if (b <= 20) {
    mode = "saving";
} else {
    mode = "normal";
}
```

Which mode does it select with the battery at $20$ per cent, and which at $3$ per cent?

**Podatki:** the code above, $b_1 = 20$, $b_2 = 3$
**Iščemo:** the value of `mode` for each battery level

:::formula
The chain `if – else if – else`: it checks the conditions from top to bottom, executes the first branch whose condition is true and skips the others.
:::

**Rešitev:**

1. For $b = 20$: the condition $20 \le 5$ is false, so the program moves to the next condition.
2. The condition $20 \le 20$ is true (equality is included), so `mode = "saving"`; the `else` branch is skipped.
3. For $b = 3$: the first condition $3 \le 5$ is already true, so `mode = "off"`. The second condition would also be true, but the program does not check it at all.
4. Answer: at $20$ per cent the phone selects saving, at $3$ per cent it selects off.

### Example 2: how many iterations

A learning app sends a notification every $15$ minutes from 8:00 up to and including 10:00. The time `t` counts the minutes from 8:00:

```java
for (int t = 0; t <= 120; t += 15) {
    sendNotification();
}
```

The notation `t += 15` means `t = t + 15`. How many notifications does it send? How many would it send if there were `<` instead of `<=`?

**Podatki:** start $t = 0$, step $15\,\text{min}$, condition $t \le 120$
**Iščemo:** the number of iterations of the loop

:::formula
An iteration is executed for every value of the counter for which the condition is true. We have $\text{iteration~count} = \dfrac{\text{last} - \text{first}}{\text{step}} + 1$, where first and last are the values of the counter for which the condition is still true.
:::

**Rešitev:**

1. The counter takes the values $0, 15, 30, 45, 60, 75, 90, 105, 120$. At $135$ the condition is false and the loop ends.
2. We count: $\dfrac{120 - 0}{15} + 1 = 9$ iterations. The one at the end also counts the first iteration, at $t = 0$.
3. With the condition `t < 120` the last value $120$ does not satisfy the condition, so there are $9 - 1 = 8$ iterations.
4. Answer: the app sends $9$ notifications; with `<` it would send $8$ (without the one at 10:00).

### Example 3: a loop with a decision in its body

With the battery above $20$ per cent a phone uses $10$ points per hour. When the battery drops to $20$ or less, it switches on power saving and uses only $5$ points per hour. How many hours does it last from a full battery to zero? Write a program and work it out.

**Podatki:** initial battery $100$, usage $10$ per hour for $b > 20$, usage $5$ per hour for $b \le 20$, end at $b \le 0$
**Iščemo:** the number of hours `hours`

:::formula
Repetition that contains a selection: `while (b > 0) { if (b > 20) … else … }`
:::

**Rešitev:**

1. Decomposition (the tree in the explanation): the initial values, then a loop, in it the selection of the usage, and the output at the end.

```java
int b = 100, hours = 0;
while (b > 0) {
    if (b > 20) {
        b = b - 10;
    } else {
        b = b - 5;
    }
    hours++;
}
```

2. The first phase: as long as $b > 20$, the battery decreases by $10$. From $100$ to $20$ this is $\dfrac{100 - 20}{10} = 8$ iterations.
3. At $b = 20$ the condition `b > 20` is no longer true, so the `else` branch applies. From $20$ to $0$ there are $\dfrac{20}{5} = 4$ iterations.
4. Altogether $8 + 4 = 12$ iterations. After the last one $b = 0$, the condition `b > 0` is false and the loop ends.
5. Answer: the phone lasts $12$ hours, the last $4$ hours of them in power-saving mode.

### Example 4: your turn

A phone is downloading a file of size $50\,\text{MB}$ at a speed of $8\,\text{MB}$ per second:

```java
int downloaded = 0, s = 0;
while (downloaded < 50) {
    downloaded += 8;
    s++;
}
```

What is `s` after the loop, and what is `downloaded`?

**Podatki:** size $50\,\text{MB}$, step $8\,\text{MB}$ per iteration, initially `downloaded = 0`
**Iščemo:** `s` and `downloaded` after the loop

:::formula
The loop runs as long as `downloaded < 50`; each iteration adds $8$ and one second.
:::

**Rešitev:**

1. The values of `downloaded` after the iterations: $8, 16, 24, 32, 40, 48, \ldots$
2. At $48$ the condition $48 < 50$ is still true, so one more iteration follows.
3. Finish it yourself, then check:

:::premisli
What are `s` and `downloaded` when the loop ends? Why is `downloaded` not exactly $50$?
---
`s` is $7$ and `downloaded` is $56$. The seventh iteration brings $48 + 8 = 56$, the condition $56 < 50$ is false and the loop stops. The loop adds the whole $8$, even though only $2$ was missing.
:::

## Pogoste napake

- **One too many or one too few.** “From 8:00 to 10:00 every 15 minutes is $120 : 15 = 8$ notifications.” You forget the first value or mix up `<` and `<=`. Correction: write out the first and last values of the counter and check the condition at the limit.
- **A loop that does not end.** `while (b > 0) { hours++; }` runs forever, because `b` does not change in the body. A condition does not become false “by itself”: something in the body must move it towards `false`. Correction: in every loop, find the line that changes the variable in the condition.
- **The wrong order in a chain.** If you write `if (b <= 20)` first and only then `else if (b <= 5)`, at $3$ per cent you get “saving”, because only the first true branch is executed. Correction: in a chain, put narrower conditions before wider ones.
- **Assignment instead of comparison.** `if (b = 20)` does not ask whether `b` is equal to $20$ but assigns $20$ to it; in Java this is not a condition (the result is not of type `boolean`), so the compiler reports an error. Correction: comparison is `==`.

## Povzetek

- A condition is a logical expression with the value `true` or `false`.
- `if` selects a block depending on the condition; `else` is optional; `else if` chains several possibilities and executes only the first true branch.
- `while` repeats the body as long as the condition is true; it checks the condition before every iteration.
- `for` is a loop with a counter: start, condition, change. The number of iterations $= \frac{\text{last} - \text{first}}{\text{step}} + 1$; always check the limit (`<` or `<=`).
- Every algorithm is made up of sequence, selection and repetition; structured decomposition breaks a task down from top to bottom to these building blocks.

## Za izpit

You must be able to state:

- what a condition is and how `if`, `if`–`else` and an `else if` chain are executed (only the first branch whose condition is true is executed);
- how a `while` loop is executed (the condition is checked before every iteration, so there may also be no iterations) and which three parts make up the header of a `for` loop;
- how to rewrite a `for` loop as a `while` loop and vice versa;
- the formula for the number of iterations of a loop with a counter, and how the limit `<` or `<=` affects it;
- when a loop ends: the body must move the variable in the condition towards a value for which the condition is false;
- the Böhm–Jacopini theorem and the procedure of structured decomposition.

### Task 1

Here is a program with nested loops. The operator `%` returns the remainder of integer division.

```java
int count = 0;
for (int i = 1; i <= 20; i += 3) {
    for (int j = i; j < 20; j += 5) {
        if ((i + j) % 2 == 0) {
            count++;
        }
    }
}
```

(a) How many iterations does the outer loop make? (b) How many times altogether is the condition in the `if` statement checked? (c) What is `count` at the end of the program? Justify your answers with a calculation, not only by tracing.

**Rešitev:**

1. The outer counter takes the values $1, 4, 7, 10, 13, 16, 19$; at $22$ the condition `i <= 20` is no longer true. There are $\dfrac{19 - 1}{3} + 1 = 7$ iterations.
2. The inner loop starts at $j = i$ and goes in steps of $5$ as long as $j < 20$. For every $i$ we write out the values of $j$:

| $i$ | values of $j$ | iterations | $i + j$ is even for |
|---|---|---|---|
| $1$ | $1, 6, 11, 16$ | $4$ | $j = 1, 11$ |
| $4$ | $4, 9, 14, 19$ | $4$ | $j = 4, 14$ |
| $7$ | $7, 12, 17$ | $3$ | $j = 7, 17$ |
| $10$ | $10, 15$ | $2$ | $j = 10$ |
| $13$ | $13, 18$ | $2$ | $j = 13$ |
| $16$ | $16$ | $1$ | $j = 16$ |
| $19$ | $19$ | $1$ | $j = 19$ |

3. The condition in `if` is checked once in every iteration of the inner loop, altogether $4 + 4 + 3 + 2 + 2 + 1 + 1 = 17$ times.
4. In iteration number $m$ of the inner loop (counting from $m = 0$) $j = i + 5m$, so $i + j = 2i + 5m$. Since $2i$ is even, the sum is even exactly when $m$ is even: the first, third, fifth … iterations count.
5. Out of $4$ iterations $2$ are like this, out of $3$ iterations $2$, out of $2$ iterations $1$, out of $1$ iteration $1$. Altogether $2 + 2 + 2 + 1 + 1 + 1 + 1 = 10$.
6. Answer: (a) $7$ iterations, (b) the condition is checked $17$ times, (c) `count` is $10$.

### Task 2

Derive the number of iterations of the loop `for (int t = a; t < b; t += k)` for arbitrary integers $a$, $b$ and $k > 0$. First rewrite the loop as a `while` loop. Then say how the result changes if the condition contains `<=`, and state precisely when the two numbers of iterations differ. Check both for $a = 3$, $k = 7$ with $b = 50$ and $b = 52$.

**Rešitev:**

1. The equivalent `while` loop (the only difference: here the counter `t` is also visible after the loop):

```java
int t = a;
while (t < b) {
    // body
    t += k;
}
```

2. After $m$ iterations $t = a + m \cdot k$. The next iteration is executed exactly when $a + m \cdot k < b$.
3. If $a \ge b$, the condition is false right at the start and there are $0$ iterations.
4. If $a < b$, the number of iterations is the smallest $m$ for which $a + m \cdot k \ge b$, that is, $m \ge \dfrac{b - a}{k}$. The smallest such integer is $\left\lceil \dfrac{b - a}{k} \right\rceil$ (rounded up).
5. For the condition `t <= b` and $a \le b$ we look for the smallest $m$ for which $a + m \cdot k > b$, that is, $m > \dfrac{b - a}{k}$. This is $\left\lfloor \dfrac{b - a}{k} \right\rfloor + 1$. This is the formula from the lesson, since the last value of the counter is $a + \left\lfloor \dfrac{b - a}{k} \right\rfloor \cdot k$.
6. The numbers differ exactly when $a \le b$ and $k$ divides $b - a$: then the counter hits the limit $b$ and `<=` makes one more iteration. Otherwise they are equal.
7. We check. For $b = 50$, $\dfrac{50 - 3}{7} = \dfrac{47}{7} \approx 6.71$: with `<` there are $7$ iterations, and with `<=` $6 + 1 = 7$ (the counter $3, 10, \ldots, 45$). For $b = 52$, $\dfrac{52 - 3}{7} = 7$: with `<` there are $7$ iterations, and with `<=` $7 + 1 = 8$ (the last at $t = 52$).
8. Answer: with `<` there are $\left\lceil \frac{b - a}{k} \right\rceil$ iterations (for $a < b$, otherwise $0$), and with `<=` $\left\lfloor \frac{b - a}{k} \right\rfloor + 1$ (for $a \le b$, otherwise $0$); the difference of $1$ arises only when $k$ divides $b - a$.

### Task 3

Here is a loop in which `N` is an integer, $N \ge 1$:

```java
int n = N, k = 0;
while (n > 1) {
    if (n % 2 == 0) {
        n = n / 2;
    } else {
        n = n - 1;
    }
    k++;
}
```

(a) Trace the program for $N = 27$ and give the final `k`. (b) Justify that the loop ends for every $N \ge 1$. (c) Justify that there are at most $2 \log_2 N$ iterations. (d) Which of the three basic building blocks does the program contain, and how are they nested?

**Rešitev:**

1. Tracing: $27 \to 26 \to 13 \to 12 \to 6 \to 3 \to 2 \to 1$. This is $7$ iterations, so `k` is equal to $7$.
2. Termination: we enter the body only for $n \ge 2$. If $n$ is even, then $\dfrac{n}{2} < n$ and $\dfrac{n}{2} \ge 1$. If $n$ is odd, then $n \ge 3$ and $n - 1 \ge 2$. In both cases $n$ strictly decreases and remains an integer that is at least $1$.
3. A strictly decreasing sequence of integers that are at least $1$ cannot be infinite. So after finitely many iterations $n$ reaches $1$, the condition `n > 1` becomes false and the loop ends. For $N = 1$ there are $0$ iterations.
4. The bound: after a subtraction $n$ is even, so two subtractions never follow one another; in every two consecutive iterations there is at least one halving.
5. There are at most $\log_2 N$ halvings, because each at least halves $n$, and $n$ does not fall below $1$. There are at most as many subtractions as halvings, because every subtraction is followed by a halving (after a subtraction $n \ge 2$ and it is even). So there are at most $2 \log_2 N$ iterations; for $N = 27$ this is approximately $9.5$, and in fact there are $7$.
6. Building blocks: sequence (setting `n` and `k`; in the body the selection and then `k++`), repetition (`while`) and, nested in it, selection (`if`–`else`). By the Böhm–Jacopini theorem we need no other building blocks.
7. Answer: (a) `k` is $7$; (b) the loop ends because $n$ strictly decreases in every iteration and remains at least $1$; (c) there are at most $2 \log_2 N$ iterations; (d) a sequence, in it a repetition, in the repetition a selection.

## Drugače: Korak za korakom s številkami

Tracing a program is the most reliable way to see what a loop does. For Example 3 we write one row for every iteration:

| Iteration | `b` at the start | `b > 20`? | `b` at the end |
|---|---|---|---|
| 1 | $100$ | yes | $90$ |
| 2 | $90$ | yes | $80$ |
| 3 | $80$ | yes | $70$ |
| 4 | $70$ | yes | $60$ |
| 5 | $60$ | yes | $50$ |
| 6 | $50$ | yes | $40$ |
| 7 | $40$ | yes | $30$ |
| 8 | $30$ | yes | $20$ |
| 9 | $20$ | no | $15$ |
| 10 | $15$ | no | $10$ |
| 11 | $10$ | no | $5$ |
| 12 | $5$ | no | $0$ |

After the 12th iteration $b = 0$ and the loop ends. Iteration 9 is the first in power-saving mode, because `b > 20` is false at exactly $20$. Always make a table like this when you are not sure about the limit.

## Drugače: Kot zgodba

Jure, a delivery driver, gets a note with instructions in the morning. First load the parcel, then drive off, then ring the bell. This is a **sequence**: steps one after another.

At the door he has to decide. If somebody opens, he hands over the parcel. Otherwise he leaves it with a neighbour. This is a **selection**: a question with the answer *yes* or *no* and two paths.

There are many parcels, but Jure does not have a hundred identical notes, only one: “As long as there is still a parcel in the van, repeat the delivery.” This is a **repetition**. If Jure forgets to take the parcel out of the van after a delivery, he will drive forever: a loop that does not change its condition.

His boss planned the day from top to bottom: “deliver all the parcels” was divided into “take, drive, hand over”, and “hand over” into the selection at the door. This is structured decomposition.

## Preveri se

? We trace the program `int x = 1; while (x < 20) { x = x * 3; }` by writing down all the values of `x`, from the initial to the final one. Which sequence is correct?
- $1, 3, 9$
~ The loop does not stop before `x` exceeds $20$: at $x = 9$ the condition $9 < 20$ is true, so one more iteration follows.
+ $1, 3, 9, 27$
- $1, 3, 9, 27, 81$
~ At $x = 27$ the condition $27 < 20$ is false, so the body is not executed any more.
- $3, 9, 27, 81$
~ The initial value is $1$, and at $27$ the loop already ends.
> The condition is checked before every iteration: $1 < 20$, $3 < 20$, $9 < 20$ are true, $27 < 20$ is not. The final value is $27$.

? Approximately how many iterations does the loop `int n = 1000; while (n > 1) { n = n / 2; }` make? Estimate without tracing it exactly.
- approximately $500$
~ This would be true if we reduced `n` by $2$ each time. Division by $2$ reduces it much faster.
+ approximately $10$
- approximately $1000$
~ It would be like this if we reduced `n` by $1$. With halving the number shrinks quickly.
- approximately $3$
~ After three halvings `n` is still $125$, which is much more than $1$.
> Every iteration halves `n`, $2^{10} = 1024$, so there are about $10$ iterations (exactly $9$ with integer division).

? Why does the loop `int b = 50; while (b > 0) { hours++; }` never end?
- Because the initial value $50$ is too large.
~ The size does not matter: the loop would not end for $b = 1$ either.
- Because the program checks the condition only once, at the start.
~ The condition is checked before every iteration, but it is true every time.
+ Because the body does not change `b`, so the condition `b > 0` remains true.
> For a loop to end, the body must change the variable in the condition so that the condition eventually becomes `false`.

? With the battery at $15$ per cent a phone prints “saving”, at $50$ per cent “normal”. Which condition stands in `if (…) { "saving" } else { "normal" }`?
- `b > 20`
~ This condition is true at $50$, so it would print “saving” there: the branches are the wrong way round.
- `b < 10`
~ At $15$ this condition is false, so it would print “normal”.
+ `b < 20`
- `b == 20`
~ This condition is true only at exactly $20$; at $15$ it would print “normal”.
> The condition must be true at $15$ and false at $50$. Of the ones offered, this applies only to `b < 20`.

? The plan from the introduction: €$10$ includes $10\,\text{GB}$, each additional GB costs €$2$, at most €$25$. How much do you pay for $15\,\text{GB}$?
- $25$ €
~ The limit applies only if the bill exceeds €$25$. Here the bill is lower, so the inner `if` does not change it.
- $30$ €
~ This is $2 \cdot 15$: you count additional GB only above $10$, and you add the basic price.
+ $20$ €
- $10$ €
~ $15 \le 10$ is not true, so the `else` branch with the surcharge is executed.
> $15 > 10$, so $10 + 2 \cdot (15 - 10) = 20$ euros. Since $20$ is not more than $25$, the price remains €$20$.

:::simboli
\text{first} | first value of the counter for which the condition is true | | |
\text{last} | last value of the counter for which the condition is still true | | | depends on the limit < or <=
\text{step} | change of the counter in one iteration | | |
\text{iteration~count} | number of iterations of a for loop | \text{iteration~count} = \dfrac{\text{last} - \text{first}}{\text{step}} + 1 | – |
t | time (counter of the loop) | | min |
b | battery level | | \% |
b_1, b_2 | battery levels in the example | | \% | in the example $20\,\%$ and $3\,\%$
x | variable in the while loop | | | multiplied by 3 in every iteration
:::
