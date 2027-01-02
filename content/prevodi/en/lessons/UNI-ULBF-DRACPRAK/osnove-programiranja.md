---
izvirnik: 300e222efc4d
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Luka keeps the statistics for a student basketball league. After every round he marks by hand the players with at least $10$ points, adds up the teams' points and copies out the table. One round takes him an hour.

Everything he does is repeating the same steps with different numbers. A short program in a spreadsheet, a **macro**, does it in a second. For it you need **variables**, **conditional statements**, **loops** and the macro itself, which connects them to the cells. The examples are in VBA, the language built into Excel; the same ideas apply in Python, R and other languages.

## Razlaga

**1. A tempting mistake: “the equals sign means equal”.** From mathematics you know that $x = x + 3$ has no solution. In a program, however, the line

```vb
points = points + 3
```

is perfectly correct and very common. Why? Because the equals sign in a program is not a statement of fact but a **command**. We call it an **assignment**: evaluate the right-hand side and store the result in the variable on the left. The previous value is lost in the process.

A **variable** is a named box in memory holding exactly one value. In the command `points = points + 3` (a three-pointer) we take the old number out of the box, add $3$ and put the result back in the same box. A trace table shows what happens:

| step | command | `points` after the command |
|---|---|---|
| 1 | `points = 0` | 0 |
| 2 | `points = points + 3` | 3 |
| 3 | `points = points + 2` | 5 |

In VBA we declare a variable with `Dim` and give it a **type**: `Integer` or `Long` for whole numbers, `Double` for decimals, `String` for text, `Boolean` for `True`/`False`. The type says what kind of value the box accepts.

:::premisli
A program executes `a = 5`, then `b = a`, then `a = 7`. What is `b` now? Predict before you look.
---
`b` is $5$. When it was executed, the assignment `b = a` copied the *value*, not a link. A variable is not a cell with a formula that would update itself when `a` changes.
:::

**2. A tempting mistake: “the program checks all the conditions and does everything that holds”.** A conditional statement chooses *one* path:

```vb
If difference > 0 Then
    result = "win"
ElseIf difference = 0 Then
    result = "draw"
Else
    result = "loss"
End If
```

The computer goes from top to bottom, executes the branch of the first condition that holds, and jumps past `End If`. If none holds, it executes `Else`. The comparisons are `>`, `<`, `>=`, `<=`, `=` and `<>` (not equal), and we combine them with `And` and `Or`. Inside `If`, `=` is a comparison, not an assignment.

:::premisli
A coach hands out badges: at least $10$ points is “bronze”, at least $20$ points “gold”. He first writes `If t >= 10 Then`, then `ElseIf t >= 20 Then`. What does a player with $25$ points get, and why?
---
He gets “bronze”. The condition `t >= 10` holds first, so the branch with gold never gets its turn. The stricter condition must come first: first `t >= 20`, then `t >= 10`.
:::

**3. A tempting mistake: “for a hundred rows I write a hundred commands”.** A **loop** repeats the same block. When you know the number of repetitions in advance, you use `For`:

```vb
For i = 2 To 7
    ' body of the loop
Next i
```

The counter `i` takes the values $2, 3, \ldots, 7$ in turn, which is $7 - 2 + 1 = 6$ repetitions. When the number is not known (“until the first empty cell”), you use `Do While condition … Loop`. This loop does not know by itself when to stop: if nothing changes in the body, the program hangs. So in the body you advance the counter, e.g. `i = i + 1`.

**4. A tempting mistake: “a recorded macro understands what I meant”.** A **macro** is a named procedure (`Sub name() … End Sub`) that Excel executes on command. You can record it (View → Macros → Record Macro), but the recorder writes down exactly those cells that you clicked, e.g. `Range("B2:B7")`. When the table gets longer, the recorded macro misses the new rows. A written macro with a loop, on the other hand, works with cells through the counter:

- `Cells(i, 2).Value` is the value in row `i`, column $2$ (column B),
- `Range("D1").Value = total` writes the result in cell D1.

You edit macros in the VBA editor (Alt + F11) and run them with Alt + F8. Save the file as `.xlsm`, otherwise the macros are not kept. Ctrl + Z does not undo a macro's actions, so test it on a copy. Do not run macros from unknown sources.

## Rešeni primeri

### Example 1: the points from one game

A player made $7$ two-point shots, $4$ three-point shots and $5$ free throws worth one point each. What is the value of `points` after the commands below?

```vb
Dim points As Integer
points = 0
points = points + 2 * 7
points = points + 3 * 4
points = points + 5
```

**Podatki:** $7$ two-pointers, $4$ three-pointers, $5$ free throws; initial value `points = 0`
**Iščemo:** the final value of the variable `points`

:::formula
Assignment: new value = the right-hand side evaluated with the old value
:::

**Rešitev:**

1. After `points = 0` the box contains $0$.
2. The first assignment: $0 + 2 \cdot 7 = 14$, because we evaluate the right-hand side first.
3. The second: $14 + 3 \cdot 4 = 26$; the old value $14$ is overwritten.
4. The third: $26 + 5 = 31$.
5. Answer: at the end `points` equals $31$, which is the player's total for the game.

### Example 2: points for the table

Luka also helps a friend in a football league. Before the match a team has $17$ points in the table. The match ends $2 : 2$. A win earns $3$ points, a draw $1$ and a loss $0$. What are `result` and `tablePoints` after execution?

```vb
difference = goalsHome - goalsAway
If difference > 0 Then
    result = "win"
    tablePoints = tablePoints + 3
ElseIf difference = 0 Then
    result = "draw"
    tablePoints = tablePoints + 1
Else
    result = "loss"
End If
```

**Podatki:** `goalsHome = 2`, `goalsAway = 2`, `tablePoints = 17`; win $3$, draw $1$, loss $0$ points
**Iščemo:** the values of `result` and `tablePoints`

:::formula
The first branch whose condition holds is executed; the other branches are skipped.
:::

**Rešitev:**

1. Goal difference: $2 - 2 = 0$.
2. The condition `difference > 0` does not hold, because $0$ is not greater than $0$.
3. The condition `difference = 0` holds, so the second branch is executed; the `Else` branch is skipped.
4. `tablePoints` becomes $17 + 1 = 18$.
5. Answer: `result` is “draw”, and the team has $18$ points in the table.

### Example 3: a macro for a whole round

In column B Luka has a player's points from six games (cells B2 to B7, with a heading in B1). The values are $12$, $7$, $15$, $9$, $20$ and $11$. Write a macro that puts the sum of the points in D1 and the number of games with at least $10$ points in D2. What is then the average per game?

**Podatki:** B2:B7 $= 12, 7, 15, 9, 20, 11$; B1 is the heading; threshold $10$ points
**Iščemo:** the macro, the values in D1 and D2 and the average

:::formula
The loop `For i = 2 To 7` over the rows; adding and conditional counting in the body; average $= \dfrac{\text{total}}{\text{number of games}}$
:::

**Rešitev:**

1. The loop starts at $2$, because row $1$ contains the heading, and ends at $7$: that is $7 - 2 + 1 = 6$ games. The variable `total` holds the running sum of the points, while `cnt` counts the games with at least $10$ points.

```vb
Sub LeagueRound()
    Dim i As Integer, cnt As Integer
    Dim total As Integer
    total = 0
    cnt = 0
    For i = 2 To 7
        total = total + Cells(i, 2).Value
        If Cells(i, 2).Value >= 10 Then
            cnt = cnt + 1
        End If
    Next i
    Range("D1").Value = total
    Range("D2").Value = cnt
End Sub
```

2. Total: $12 + 7 + 15 + 9 + 20 + 11 = 74$, since the loop adds each value once.
3. The condition `>= 10` holds for $12$, $15$, $20$ and $11$, so `cnt` is $4$ at the end.
4. Average: $\dfrac{74}{6} \approx 12.33$ points per game.
5. Answer: D1 contains $74$, D2 contains $4$, and the average is approximately $12.33$ points.

### Example 4: your turn

A cyclist trains for four days. On the first day she rides $20\,\text{km}$, and on each following day $5\,\text{km}$ more. What are `total` and `km` after the loop?

```vb
km = 20
total = 0
For dayNo = 1 To 4
    total = total + km
    km = km + 5
Next dayNo
```

**Podatki:** `km = 20`, `total = 0`, $4$ repetitions, $+5\,\text{km}$ each day
**Iščemo:** the final values of `total` and `km`

:::formula
In each repetition: first `total = total + km`, then `km = km + 5`
:::

**Rešitev:**

1. Day 1: `total` $= 0 + 20 = 20$, `km` $= 20 + 5 = 25$.
2. Day 2: `total` $= 20 + 25 = 45$, `km` $= 25 + 5 = 30$.
3. Continue for days 3 and 4 yourself, then check:

:::premisli
What are `total` and `km` when the loop ends?
---
Day 3: `total` $= 45 + 30 = 75$, `km` $= 35$. Day 4: `total` $= 75 + 35 = 110$, `km` $= 40$. The cyclist rode $110\,\text{km}$ altogether; `km` is $40$, although there was no ride on a fifth day.
:::

## Pogoste napake

- **The wrong loop limit.** Anyone who thinks that `For i = 2 To 7` runs $5$ times, or who starts at $1$ and includes the heading, gets a wrong sum or a type error. The number of repetitions is $\text{end} - \text{start} + 1$.
- **The order of conditions.** Since only the first branch that holds is executed, a broader condition at the top (`>= 10` before `>= 20`) swallows the narrower one. Write the strictest condition first.
- **`>` instead of `>=`.** “At least $10$” means `>= 10`. With `> 10` a player with exactly $10$ points is left out. Always test the boundary case separately.
- **An infinite `Do While` loop.** Without `i = i + 1` the condition never changes and Excel hangs (you stop it with Ctrl + Break). Advance the counter in every repetition.
- **“Ctrl + Z will fix it.”** After running a macro Excel clears the undo history. Test the macro on a copy.

## Povzetek

- A variable is a named box with one value; `Dim name As Type` declares it.
- `x = x + 3` is an assignment: evaluate the right, store on the left; the old value is lost.
- `If … ElseIf … Else … End If` executes exactly one branch, the first whose condition holds.
- `For i = a To b` repeats the block $b - a + 1$ times; `Do While … Loop` repeats as long as the condition holds and needs a change in the body.
- A macro (`Sub … End Sub`) reads and writes cells with `Cells(row, column).Value` and `Range("D1").Value`; the file is `.xlsm`; Ctrl + Z does not undo it.

## Za izpit

You must be able to state:
- what a variable is, what its type tells us and how you declare it in VBA (`Dim name As Type`);
- what the assignment `x = x + 3` does and why it is not an equation; the difference between `=` as an assignment and `=` as a comparison in `If`;
- how `If … ElseIf … Else … End If` is executed: exactly one branch, the first whose condition holds, so the order of the conditions matters;
- how many repetitions `For i = a To b` performs and what the counter is after the loop; when you use `Do While … Loop` instead and what its body must contain for it to stop;
- what a macro is, how it reads and writes cells with `Cells(row, column).Value` and `Range("D1").Value`, and why a written macro with a loop is better than a recorded one;
- how to find an error in a program with a trace table.

### Task 1

A laboratory counts colonies on plates. Column B contains the numbers of colonies (B1 is the heading): B2 to B8 hold $34$, $120$, $12$, $87$, $310$, $45$ and $150$, and cell B9 is empty. A plate is countable if it has from $30$ to $300$ colonies.

```vb
Sub Plates()
    Dim i As Integer, cnt As Integer
    Dim x As Long, total As Long, maxi As Long
    i = 2
    total = 0
    cnt = 0
    maxi = 0
    Do While Cells(i, 2).Value <> ""
        x = Cells(i, 2).Value
        If x > 300 Then
            Cells(i, 3).Value = "too many"
        ElseIf x >= 30 Then
            Cells(i, 3).Value = "countable"
            total = total + x
            cnt = cnt + 1
            If x > maxi Then
                maxi = x
            End If
        Else
            Cells(i, 3).Value = "too few"
        End If
        i = i + 1
    Loop
    Range("E1").Value = total / cnt
    Range("E2").Value = maxi
    Range("E3").Value = i
End Sub
```

(a) What does the macro write in cells C2 to C8 and in E1, E2 and E3? (b) A student swaps the conditions: first `If x >= 30 Then` (with the “countable” branch), then `ElseIf x > 300 Then` (with the “too many” branch). What is now in C6 and E1? (c) In the original macro someone clears cell B5. What is in E1, E2 and E3 after the run?

**Rešitev:**

1. The loop starts at `i = 2` and runs until the cell in column B is empty, that is for $i = 2, 3, \ldots, 8$. This is $8 - 2 + 1 = 7$ repetitions.
2. The trace table:

| `i` | `x` | branch | `total` | `cnt` | `maxi` |
|---|---|---|---|---|---|
| 2 | 34 | countable | 34 | 1 | 34 |
| 3 | 120 | countable | 154 | 2 | 120 |
| 4 | 12 | too few | 154 | 2 | 120 |
| 5 | 87 | countable | 241 | 3 | 120 |
| 6 | 310 | too many | 241 | 3 | 120 |
| 7 | 45 | countable | 286 | 4 | 120 |
| 8 | 150 | countable | 436 | 5 | 150 |

3. C2 to C8 contain, in order, “countable”, “countable”, “too few”, “countable”, “too many”, “countable”, “countable”.
4. After the repetition with `i = 8` the counter becomes $9$; B9 is empty, so the loop ends. E3 contains $9$.
5. E1 contains the average of the countable plates $\dfrac{436}{5} = 87.2$, and E2 the largest number of colonies on a countable plate, $150$.
6. (b) For $x = 310$ the condition `x >= 30` holds first, so the “too many” branch never gets its turn. C6 contains “countable”, the total is $436 + 310 = 746$, `cnt` is $6$ and E1 contains $\dfrac{746}{6} \approx 124.33$.
7. (c) The loop ends at the first empty cell, which is now B5. It processes only $34$, $120$ and $12$: the total is $34 + 120 = 154$, `cnt` is $2$ and `maxi` is $120$.
8. Answer: (a) E1 contains $87.2$, E2 $150$, E3 $9$; (b) C6 contains “countable”, E1 approximately $124.33$; (c) E1 contains $\dfrac{154}{2} = 77$, E2 $120$, E3 $5$. The macro reports no error here, although it has missed three plates (B6 to B8).

### Task 2

State precisely how many repetitions the loop `For i = a To b` performs when $a \le b$ and what `i` is after it. Then write the loop `For i = 3 To 11` with the body `s = s + i` using `Do While`, and justify what happens if you leave out one line of the body.

**Rešitev:**

1. The counter takes the values $a, a + 1, \ldots, b$ in turn, with both limits included. The number of repetitions is therefore $b - a + 1$.
2. After the last repetition the counter increases once more. Since $b + 1$ is beyond the limit, the loop ends and `i` equals $b + 1$.
3. For `For i = 3 To 11` the number of repetitions is $11 - 3 + 1 = 9$, and after the loop `i` equals $12$.
4. The equivalent loop with a condition:

```vb
i = 3
Do While i <= 11
    s = s + i
    i = i + 1
Loop
```

5. The initial value and the increment of the counter, which `For` takes care of itself, you have to write yourself with `Do While`. The condition is `<=`, because the limit $11$ is included; with `<` there would be only $8$ repetitions.
6. Without the line `i = i + 1`, `i` stays at $3$ the whole time. The condition `i <= 11` therefore always holds and the loop never ends.
7. Answer: $b - a + 1$ repetitions, and after the loop `i` equals $b + 1$; a `Do While` loop needs a change in its body that eventually makes the condition false.

### Task 3

A bacterial culture has $500$ cells at the start and doubles every $20$ minutes. (a) What are `n` and `t` after the loop below? (b) Justify why a `For` loop is not suitable here. (c) Justify whether the commands `a = b` and `b = a` swap the values of the variables `a = 4` and `b = 9`, and write down a correct swap.

```vb
n = 500
t = 0
Do While n < 100000
    n = n * 2
    t = t + 20
Loop
```

**Rešitev:**

1. Each repetition doubles `n` and increases `t` by $20$. The successive values of `n` are $1000$, $2000$, $4000$, $8000$, $16\,000$, $32\,000$, $64\,000$ and $128\,000$.
2. After the seventh repetition `n` equals $64\,000$, which is less than $100\,000$, so the loop runs once more. After the eighth `n` equals $128\,000$ and the condition no longer holds.
3. There are $8$ repetitions, so `t` equals $8 \cdot 20 = 160$ minutes.
4. (b) The number of repetitions is not known in advance, since it depends on the initial number of cells and on the limit. `For` requires a known final value of the counter, whereas `Do While` stops when the condition ceases to hold.
5. (c) The command `a = b` stores $9$ in `a`; the old value $4$ is lost. The command `b = a` then copies $9$ into `b`. Both variables are $9$, so there is no swap.
6. The correct way uses a third variable: `c = a`, `a = b`, `b = c`. After these commands `c` equals $4$, `a` equals $9$ and `b` equals $4$.
7. Answer: (a) `n` is $128\,000$, `t` is $160$ minutes; (b) because the number of repetitions is not known in advance; (c) no, both are $9$; for a swap you need an auxiliary variable.

## Drugače: Kot zgodba

The scorer at a game has a board labelled “points” with one single number on it. This is a variable.

The referee calls: “Three-pointer!” The scorer looks at the board ($14$), adds $3$, wipes it and writes $17$. This is the assignment `points = points + 3`.

At the end of an attack the scorer decides: if the ball went into the basket, write down the points, otherwise do nothing. This is a conditional statement.

A game has four quarters and the same procedure in each repetition. This is the loop `For quarter = 1 To 4`. The procedure is written on a sheet from the head of the league: this is the macro, by which every scorer does exactly the same thing.

## Drugače: Korak za korakom s številkami

Let us follow the macro from Example 3, line by line. Write down what is in the boxes after each repetition:

| `i` | `Cells(i, 2)` | `total` | `cnt` |
|---|---|---|---|
| 2 | 12 | 12 | 1 |
| 3 | 7 | 19 | 1 |
| 4 | 15 | 34 | 2 |
| 5 | 9 | 43 | 2 |
| 6 | 20 | 63 | 3 |
| 7 | 11 | 74 | 4 |

1. Before the loop `total` and `cnt` equal $0$.
2. At `i = 3`: $12 + 7 = 19$; $7$ is not at least $10$, so `cnt` stays at $1$.
3. After `i = 7` the counter becomes $8$, which is beyond the limit, so the loop ends.

When a program does not give the expected result, make a table like this: the error is in the first row that differs from what you expect.

## Preveri se

? Luka runs a macro that accidentally deletes the column with the points. He presses Ctrl + Z, but nothing happens. Why?
- Because the file is saved as `.xlsm`.
~ The extension `.xlsm` only allows macros to be saved; it has no effect on undoing.
+ Because Excel clears the undo history when a macro is run.
- Because the macro was not recorded but written.
~ A recorded macro has the same property: Ctrl + Z does not undo its actions.
> Ctrl + Z does not undo a macro's actions, so you test the macro on a copy.

? What is `s` after executing: `s = 0`, then `For i = 1 To 4`, in the body `s = s + 2 * i`, `Next i`?
- $8$
~ This is only the last term added, $2 \cdot 4$. The assignment takes the old value of `s` along, so the terms add up.
- $10$
~ This is $1 + 2 + 3 + 4$; you forgot the multiplication by $2$ in the body of the loop.
+ $20$
- $12$
~ This is $2 + 4 + 6$: the loop `1 To 4` also includes $i = 4$, so it runs four times.
> $s = 2 + 4 + 6 + 8 = 20$. The loop runs for $i = 1, 2, 3, 4$ and adds $2i$ each time.

? B2:B5 contain the points $12$, $10$, $15$, $8$. A macro with `For i = 2 To 5` and `If Cells(i, 2).Value > 10 Then cnt = cnt + 1` counts the games. A student traced it like this: (1) `i = 2`: $12 > 10$, `cnt` $= 1$; (2) `i = 3`: $10 > 10$, `cnt` $= 2$; (3) `i = 4`: $15 > 10$, `cnt` $= 3$; (4) `i = 5`: $8$ no, `cnt` stays at $3$. Which step is wrong?
- (1), because the loop starts at $1$.
~ The loop is written with `2 To 5`, so the first value of the counter is $2$.
+ (2), because $10 > 10$ does not hold.
- (4), because `cnt` should have decreased.
~ When the condition does not hold, the branch is simply skipped; `cnt` does not change.
- (3), because `cnt` should not increase twice in a row.
~ `cnt` increases in every repetition in which the condition holds, regardless of the previous ones.
> $10$ is not strictly greater than $10$, so in step (2) `cnt` stays at $1$. The correct result is $2$. For “at least $10$” you would need `>= 10`.

? Which of the constructs listed is **not** a loop?
- `For i = 1 To 10 … Next i`
~ This is a loop with a counter: it repeats the block ten times.
- `Do While i < 10 … Loop`
~ This is a loop with a condition: it repeats as long as the condition holds.
+ `If i < 10 Then … End If`
- `For Each c In Range("B2:B7") … Next c`
~ This is a loop too: it goes through all the cells in the range.
> `If` checks the condition once and executes the block at most once. There is no repetition, so it is not a loop.

? A coach enters results in column A but does not know in advance how many games there will be in the season. The macro should process all the rows up to the first empty cell. What should the coach use?
- `For i = 2 To 10`
~ A loop with a fixed limit processes exactly nine rows, even if there are more or fewer games.
- `If Cells(i, 1).Value <> "" Then`
~ `If` checks only one row and does not repeat.
+ `Do While Cells(i, 1).Value <> ""` with `i = i + 1` in the body
- `Do While Cells(i, 1).Value <> ""` without changing `i`
~ Without `i = i + 1` the macro keeps looking at the same cell and never stops.
> When the number of repetitions is unknown, you use a loop with a condition and increase the counter in every repetition.

:::simboli
x | variable | | | in a program x = x + 3 increases x by 3
i | loop counter | | | in a For loop it takes successive values
a, b | initial and final value of the counter | | | For i = a To b repeats the block $b - a + 1$ times
s | variable that accumulates the sum | | | starts at 0, and we add to it in every repetition
\text{total} | the sum of the points in all the games | | |
\text{number of games} | the number of games played | | | the average is total : number of games
:::
