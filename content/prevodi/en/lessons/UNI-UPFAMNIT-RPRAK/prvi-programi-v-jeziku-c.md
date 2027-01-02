---
izvirnik: badd115a7793
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

When Ken Thompson and Dennis Ritchie were developing the Unix operating system at Bell Labs, the first versions were written in assembly language, which only one kind of processor understands. For every new computer they would have had to write the system again. They needed a language that is close to the hardware and as fast as assembly language, but can be compiled for different machines. So Ritchie developed the language **C**, and they rewrote Unix in it.

This decision still lives on today. The Linux kernel, on top of which your command shell runs, is mostly in C. Parts of game engines and the programs in smartwatches that count your steps while you run are also written in C. When you understand C, you understand what goes on “under the bonnet” of the languages you met in the lesson on kinds of programming languages.

## Razlaga

For each piece we start with a thought that suggests itself because you know bash, and we correct it.

**1. “I write a program and run it like a script.”** In bash you write `game.sh`, add `chmod +x` and run `./game.sh`; the shell reads the commands line by line. C is a **compiled** language: the processor does not understand the source code `game.c`. First the **compiler** `gcc` converts it into machine code, and an **executable file** is created:

:::risba skica
opis: The path from source code to program, from top to bottom. At the top is the file game.c, which is text. Arrows lead through three successive steps in rectangles: preprocessor (processes #include), compiler and linker. At the bottom the file game is created, which is machine code.
območje: 0; 36 .. 308; 250
enota: 1
napis: 154; 238 | game.c (text) | sredina | debelo
puščica: 154; 228 -> 154; 212
pravokotnik: 44; 180 .. 264; 210 | modra
napis: 154; 195 | preprocessor: #include | sredina
puščica: 154; 180 -> 154; 162
pravokotnik: 44; 130 .. 264; 160 | modra
napis: 154; 145 | compiler | sredina
puščica: 154; 130 -> 154; 112
pravokotnik: 44; 80 .. 264; 110 | modra
napis: 154; 95 | linker | sredina
puščica: 154; 80 -> 154; 62
napis: 154; 48 | game (machine code) | sredina | debelo
:::

```bash
gcc -Wall -o game game.c   # compile; -Wall turns on warnings
./game                     # run the executable file
```

The preprocessor inserts the contents of the files from `#include` into the text, the compiler converts it into machine code, and the linker adds the already compiled code of libraries, e.g. of the function `printf`. A single `gcc` command does all three steps.

The smallest program:

```c
#include <stdio.h>

int main(void) {
    printf("Start the match!\n");
    return 0;
}
```

`#include <stdio.h>` adds the description of the function `printf`. Execution always starts in the function `main`. `return 0` returns the status $0$ to the shell, which means “success”, just as for commands in bash.

**Error and warning.** If a semicolon is missing, `gcc` reports an *error* and does not make an executable file. With a *warning* it does make the file, but a warning often points to a real mistake, so read it.

:::premisli
In `game.c` you change the text in `printf` to “End of the match!”, save and immediately run `./game`. What is printed? Why?
---
Still “Start the match!”. `./game` is the old executable file; a change in `game.c` does not affect it until you run `gcc` again.
:::

**2. “A variable is just a name with a value.”** In bash you write `points=5` and everything is a string. In C every variable has a **type**, which you announce in the **declaration**, before you use it. The type determines how much memory the variable takes up and what it can store:

| type | stores | example | in `printf` |
|---|---|---|---|
| `int` | integers | `int goals = 3;` | `%d` |
| `double` | real numbers | `double time = 9.58;` | `%f`, `%.2f` |
| `char` | one character | `char team = 'A';` | `%c` |

In C code decimals are written with a point (`9.58`). A variable declared in a function (a **local** variable) without an initial value does not contain $0$ but a random leftover in memory.

When two `int` values are divided, C discards the decimal part: `7 / 2` is `3`, and you get the remainder with `7 % 2`, which is `1`. If at least one operand is a `double`, the result is real: `7.0 / 2` is `3.5`.

:::premisli
A basketball player scored $7$ baskets in $2$ matches. We write `int k = 7, t = 2; double avg = k / t;`. Predict the value of `avg`.
---
`3.0`, not `3.5`. The division `k / t` is carried out between two `int` values, and only then is the result `3` converted to `double`. The correct way is `(double) k / t`.
:::

**3. “A loop is repeated as many times as its upper limit says.”** A `for` loop has three parts: start, condition and step.

```c
for (int lap = 1; lap <= 5; lap++) {
    printf("Lap %d\n", lap);
}
```

First `lap = 1` is executed. The condition is checked before every iteration, and `lap++` (short for `lap = lap + 1`; `lap += 2` means `lap = lap + 2`) is executed after every iteration. The number of iterations depends on all three parts: with `lap < 5` there would be only $4$ iterations, with the step `lap += 2` $3$. The loop `while (condition) { … }` repeats as long as the condition holds, e.g. as long as the player still has lives.

**4. “A function changes the variable that I pass to it.”** A **function** is a named piece of code with **parameters** and a **return value**:

```c
int points(int twos, int threes, int free_throws) {
    return 2 * twos + 3 * threes + free_throws;
}
```

Before the name is the type of the return value (`void` if the function returns nothing). C passes arguments **by value**: the function gets a copy. If you change a parameter in the function, the variable in `main` does not change. You get the result back with `return`. A function must be known before it is called: you write it above `main`, or you put its **prototype** above `main`, e.g. `int points(int, int, int);`.

## Rešeni primeri

### Example 1: a basketball player's points

In a match a basketball player scored $4$ two-point shots, $3$ three-point shots and $5$ free throws. The program `basket.c` should print the player's points.

```c
#include <stdio.h>

int main(void) {
    int twos = 4, threes = 3, free_throws = 5;
    int points = 2 * twos + 3 * threes + free_throws;
    printf("Points: %d\n", points);
    return 0;
}
```

**Podatki:** $4$ two-pointers, $3$ three-pointers, $5$ free throws (a free throw is $1$ point); source file `basket.c`
**Iščemo:** the commands for compiling and running, and the output of the program

:::formula
`gcc -Wall -o name name.c`, then `./name`; points $= 2 \cdot \text{twos} + 3 \cdot \text{threes} + 1 \cdot \text{free throws}$
:::

**Rešitev:**

1. We compile: `gcc -Wall -o basket basket.c`. The executable file `basket` is created.
2. We run it: `./basket`.
3. The program calculates $2 \cdot 4 + 3 \cdot 3 + 1 \cdot 5 = 22$.
4. `printf` inserts the value of `points` in place of `%d`.
5. Answer: with the commands `gcc -Wall -o basket basket.c` and `./basket` we get the output `Points: 22`.

### Example 2: points by level of a game

In a game level $1$ brings $10$ points, level $2$ brings $20$ points and so on: level $i$ brings $10 \cdot i$ points. A player completes the levels from $1$ to $5$.

```c
int total = 0;
for (int i = 1; i <= 5; i++) {
    total = total + 10 * i;
}
printf("%d\n", total);
```

**Podatki:** levels $i = 1, \dots, 5$; level $i$ brings $10 \cdot i$ points; initially `total = 0`
**Iščemo:** the output of the program

:::formula
In every iteration: new `total` $=$ old `total` $+ 10 \cdot i$
:::

**Rešitev:** We trace the loop in a table (the value of `total` after the iteration).

| `i` | added | `total` |
|---|---|---|
| 1 | 10 | 10 |
| 2 | 20 | 30 |
| 3 | 30 | 60 |
| 4 | 40 | 100 |
| 5 | 50 | 150 |

1. `total` starts at $0$; without this initial value the result would be random.
2. The last iteration: $100 + 50 = 150$.
3. When `i` is equal to $6$, the condition `i <= 5` does not hold and the loop ends.
4. Answer: the program prints `150`.

### Example 3: average per match, correct the mistake

In four matches of the season a footballer played $18$, $25$, $21$ and $30$ minutes. A classmate wrote a function, but it prints `23.0` instead of the expected `23.5`. Find the mistake and correct it.

```c
double average(int sum, int n) {
    return sum / n;
}
/* in main: */
printf("%.1f\n", average(18 + 25 + 21 + 30, 4));
```

**Podatki:** minutes $18$, $25$, $21$, $30$; number of matches $n = 4$; output `23.0`
**Iščemo:** the cause of the mistake, the corrected function and the correct output

:::formula
Average $= \dfrac{\text{sum}}{n}$; division of two `int` values discards the decimal part, so we convert at least one operand to `double`.
:::

**Rešitev:**

1. Sum: $18 + 25 + 21 + 30 = 94$.
2. In the function `sum` and `n` are of type `int`, so `94 / 4` gives the integer `23`. Only `return` converts it to `23.0`.
3. Correction: `return (double) sum / n;`. Now the dividend is real.
4. Correct: $\dfrac{94}{4} = 23.5$.
5. Answer: integer division is to blame; with the conversion `(double)` the program prints `23.5`.

### Example 4: your turn

In a game the player gets $50$ bonus points for a win. The programmer writes:

```c
void add_bonus(int t) {
    t = t + 50;
}
/* in main: */
int points = 120;
add_bonus(points);
printf("%d\n", points);
```

**Podatki:** `points = 120`; bonus $50$ points; the function `add_bonus` with the parameter `int t`
**Iščemo:** what the program prints and how to correct it so that it prints the total with the bonus

:::formula
C passes arguments by value: the function works with a copy. You return the result with `return`.
:::

**Rešitev:**

1. During the call the value $120$ is copied into `t`.
2. In the function $t = 120 + 50 = 170$, but this is only a copy, which disappears at the end of the function.
3. Finish it yourself: what does `printf` print, and how do you correct the function?

:::premisli
What does the program print, and what is the correction?
---
It prints `120`, because `points` in `main` has not changed. Correction: `int add_bonus(int t) { return t + 50; }` and in `main` `points = add_bonus(points);`. Then it prints `170`.
:::

## Pogoste napake

- **A change without recompiling.** You edit `game.c` and run the old `./game`. Every change of the source code requires a new `gcc`.
- **Integer division.** `int` divided by `int` is `int`: `7 / 2` is `3`. Even if you store the result in a `double`, the decimal part is already lost. Convert an operand: `(double) a / b`.
- **A variable without an initial value.** `int sum;` and then `sum += x;` in a loop gives random results. Write `int sum = 0;`.
- **`=` instead of `==` in a condition.** `if (lives = 0)` assigns the value, and the condition is always false. For a comparison write `==`; `-Wall` warns you about this.
- **A function changes its argument.** Parameters are copies; you return the change with `return` and assign it to the variable in the calling function.

## Povzetek

- C is a compiled language: `gcc -Wall -o prog prog.c` makes an executable file, `./prog` runs it; compile again after every change.
- A program starts in `int main(void)`; `return 0` returns the status of success to the shell.
- Variables have a type (`int`, `double`, `char`), which you announce in the declaration; set the initial value yourself.
- `int / int` discards the decimals; `%` gives the remainder; for a real result use `double`.
- `for (start; condition; step)` and `while (condition)`; check the number of iterations at the boundary values.
- A function has a return type and parameters; arguments are passed by value, and the result is returned by `return`.

## Za izpit

You must be able to state:

- the steps from the source file to the executable file (preprocessor, compiler, linker) and the difference between an error and a warning;
- what the type of a variable determines, what a local variable without an initial value contains and how C divides two `int` values;
- how a `for` loop is executed (start, condition, step) and how to count the iterations;
- what passing arguments by value means and what the prototype of a function is for.

### Task 1

The program `exam.c`:

```c
#include <stdio.h>

int half(int x) {
    x = x / 2;
    return x;
}

int main(void) {
    int n = 9, sum = 0;
    for (int i = 1; i <= n; i += 3) {
        sum += half(i) + i % 2;
    }
    double p = sum / 2;
    printf("%d %d %.1f\n", n, sum, p);
    return 0;
}
```

(a) How many times is the body of the loop executed, and which values does `i` take? (b) What does the program print? (c) Correct one line so that `p` is the true half of the sum, and give the new output.

**Rešitev:**

1. (a) `i` takes the values $1$, $4$, $7$; at $10$ the condition `i <= 9` does not hold. The body is executed $3$ times.
2. Iteration `i = 1`: `half(1)` returns $0$ (integer division), `1 % 2` is $1$; `sum` is $0 + 0 + 1 = 1$.
3. Iteration `i = 4`: `half(4)` returns $2$, `4 % 2` is $0$; `sum` is $1 + 2 + 0 = 3$.
4. Iteration `i = 7`: `half(7)` returns $3$, `7 % 2` is $1$; `sum` is $3 + 3 + 1 = 7$.
5. The function `half` changes only its parameter `x`, which is a copy; `i` in `main` remains unchanged, so the loop runs in steps of $3$.
6. `sum / 2` is a division of two `int` values: `7 / 2` is `3`, which is then converted to `3.0`.
7. (b) Output: `9 7 3.0`.
8. (c) `double p = (double) sum / 2;` or `double p = sum / 2.0;`. New output: `9 7 3.5`.

### Task 2

Explain what it means that C passes arguments by value. Justify why the call `twice(a);` of the function `void twice(int x) { x = 2 * x; }` does not change the variable `a`, and correct the function. Also describe why the correction in the source file shows only after recompiling.

**Rešitev:**

1. During the call the value of the argument is copied into the parameter. The parameter is a local variable of the function with its own space in memory.
2. In `twice(a);` `x` gets a copy of the value of `a`. The assignment `x = 2 * x` changes only `x`; when the function ends, `x` disappears and `a` remains the same.
3. Correction: the function should return the new value, `int twice(int x) { return 2 * x; }`, and the call should assign it: `a = twice(a);`.
4. The return type has changed from `void` to `int`; if there is a prototype above `main`, it must be corrected in the same way.
5. The processor executes the machine code in the executable file, not the source code. The executable file is created during compilation and does not change when the source file is edited, so a new `gcc` is needed after every correction.

## Drugače: Kot zgodba

Maja is developing a simple game with points. In the morning she writes `game.c` in an editor, types `./game.c`, and the shell refuses to run it (`Permission denied`): C text is not a script that the shell could execute. She remembers that a program must first be compiled, so she runs `gcc -Wall -o game game.c`. The compiler reports an error in line $12$: a semicolon is missing. She corrects it, compiles again and gets the file `game`.

The game works, but the average number of points is always a whole number. Maja notices that she is dividing two `int` values and adds `(double)`. She runs `./game`: the average is still a whole number. Only when she runs `gcc` again does the correction show. In the afternoon she writes a function for bonus points; it “adds” them, but the score does not change. The function was working with a copy, so she rewrites it so that it returns the new value. In the evening Maja has a working game and four rules that she will never forget again.

## Drugače: Korak za korakom s številkami

Let us trace a program that adds up the squares of the numbers from $1$ to $4$ (e.g. points for consecutive hits in darts):

```c
int sum = 0;
for (int i = 1; i <= 4; i++) {
    sum += i * i;
}
```

1. Start: `sum` is $0$, `i` is $1$. The condition $1 \le 4$ holds.
2. Iteration 1: adds $1 \cdot 1 = 1$, `sum` is $1$; `i` becomes $2$.
3. Iteration 2: adds $2 \cdot 2 = 4$, `sum` is $1 + 4 = 5$; `i` becomes $3$.
4. Iteration 3: adds $3 \cdot 3 = 9$, `sum` is $5 + 9 = 14$; `i` becomes $4$.
5. Iteration 4: adds $4 \cdot 4 = 16$, `sum` is $14 + 16 = 30$; `i` becomes $5$.
6. The condition $5 \le 4$ does not hold, the loop ends. There were $4$ iterations, and `sum` is $30$.

Use the same tracing for a function: write down the value of every parameter at the call and the value that `return` returns.

## Preveri se

? Which of these types is **not** a built-in basic type in C?
- `int`
~ `int` is the basic type for integers.
- `double`
~ `double` is a basic type for real numbers.
+ `string`
- `char`
~ `char` is the basic type for one character.
> C has no type `string`; a string is an array of `char` characters, which you will meet later.

? How many times is the body of the loop `for (int i = 0; i <= 10; i += 2)` executed?
- $5$
~ You forgot the iteration at `i = 0` or at `i = 10`; the condition `<=` includes both ends.
- $10$
~ This is only the difference of the limits $10 - 0$. Count the values that `i` takes: the step $2$ skips the odd numbers, and both ends are included.
+ $6$
- $11$
~ This would be true for the step `i++`. Here `i` increases by $2$ each time.
> `i` takes the values $0, 2, 4, 6, 8, 10$, so there are $6$ iterations.

? You corrected a mistake in `match.c`, saved the file and ran `./match`. The program behaves the same as before the correction. What is the cause?
+ You did not recompile; `./match` is still the old executable file.
- The file `match.c` does not have execute permission (`chmod +x`).
~ `match.c` is not executed, `match` is; the permissions of the source file do not matter.
- The compiler remembers the first version of the code.
~ `gcc` remembers nothing; it compiles what is in the file every time. You just have to run it.
> Between the source file and the executable file there is the step of compilation; without it the correction does not get into the program.

? The solution to the task “average number of goals per match, $9$ goals in $4$ matches”: (1) `int goals = 9, matches = 4;` (2) `double p = goals / matches;` (3) `printf("%.2f", p);` prints `2.25`. Which step is wrong?
- Step (1): the goals must be `double`.
~ It makes sense to store goals as `int`; the problem arises only in the division.
+ Step (2): `goals / matches` is integer division, so `p` is equal to `2.0` and the output is `2.00`.
- Step (3): `%.2f` is not suitable for a `double`.
~ `%.2f` is the right format for a `double` with two decimals.
> Correction: `double p = (double) goals / matches;`, then the output is `2.25`.

? On a volleyball scoreboard you call `void point(int score) { score++; }` with `point(home);`, but the home team's score on the screen stays the same. Why?
- Because `++` does not work in a function.
~ `++` works, but it increases only the local copy `score`.
- Because `return 0;` is missing.
~ A function of type `void` does not return a value; `return 0` would not help here.
+ Because the function gets a copy of the value of `home` and increases only the copy.
> Arguments in C are passed by value. Correction: `int point(int r) { return r + 1; }` and `home = point(home);`.

:::simboli
i | number of the level | | – | level i brings 10 · i points
n | number of matches | | –
:::
