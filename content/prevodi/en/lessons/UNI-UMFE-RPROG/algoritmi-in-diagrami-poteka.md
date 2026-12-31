---
izvirnik: 784999a43bb1
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1947 the mathematicians Herman Goldstine and John von Neumann were writing instructions on how to prepare problems for solution on the new electronic computer. The machines of the time executed commands in order, but with jumps forwards and backwards. A program written as a long list of commands was hard to read: who could tell from it where something is repeated? So they first drew the procedure. Boxes stood for calculations, arrows for the path, and special places for decisions. This is how they introduced **flowcharts** in their report (they called them *flow diagrams*).

The word **algorithm** is much older still. It comes from the name of the Persian scholar al-Khwarizmi of the 9th century, whose book taught Europe to calculate with Hindu-Arabic numerals in precise steps. The idea has stayed the same: a procedure that can be carried out by someone who does not understand the problem, but only follows the instructions precisely. Today that “someone” is a computer. Before you write the first line of a program, you must be able to write the procedure down so that it leaves no doubt.

## Razlaga

**Let us begin with an example.** A measuring device in a laboratory reads the mains voltage and has to say whether it is within the permitted band $230\,\mathrm{V} \pm 10\,\%$, that is between $207\,\mathrm{V}$ and $253\,\mathrm{V}$. The procedure in words:

1. Read the voltage $U$.
2. If $|U - 230| \le 23$, print “OK”.
3. Otherwise print “out of tolerance”.
4. End.

As a flowchart:

:::risba skica
opis: Flowchart of the measuring device. From top to bottom: an oval “start”, a parallelogram “read U”, a diamond with the condition “is the absolute value of U − 230 at most 23?”. From the diamond the “yes” branch leads down on the left to a parallelogram that prints “OK”, and the “no” branch leads down on the right to a parallelogram that prints “out of tolerance”. The branches join at the bottom and lead to the oval “end”.
območje: 0; 0 .. 308; 268
enota: 1
lik: 187; 267 -> 193; 265,4 -> 197,4; 261 -> 199; 255 -> 197,4; 249 -> 193; 244,6 -> 187; 243 -> 121; 243 -> 115; 244,6 -> 110,6; 249 -> 109; 255 -> 110,6; 261 -> 115; 265,4 -> 121; 267
napis: 154; 255 | start | sredina
črta: 154; 243 -> 154; 225 | puščica
lik: 114; 225 -> 202; 225 -> 194; 199 -> 106; 199
napis: 154; 212 | read U | sredina
črta: 154; 199 -> 154; 181 | puščica
lik: 154; 181 -> 254; 153 -> 154; 125 -> 54; 153
napis: 154; 153 | ∣U − 230∣ ≤ 23? | sredina
črta: 54; 153 -> 54; 98 | puščica
črta: 254; 153 -> 254; 98 | puščica
napis: 54; 118 | da | levo
napis: 254; 118 | ne | desno
lik: 14; 98 -> 102; 98 -> 94; 72 -> 6; 72
napis: 54; 85 | “OK” | sredina
lik: 174; 98 -> 306; 98 -> 298; 72 -> 166; 72
napis: 236; 85 | “out of tolerance” | sredina
črta: 54; 72 -> 54; 50 -> 254; 50 -> 254; 72
črta: 154; 50 -> 154; 30 | puščica
lik: 182; 30 -> 188; 28,4 -> 192,4; 24 -> 194; 18 -> 192,4; 12 -> 188; 7,6 -> 182; 6 -> 126; 6 -> 120; 7,6 -> 115,6; 12 -> 114; 18 -> 115,6; 24 -> 120; 28,4 -> 126; 30
napis: 154; 18 | end | sredina
:::

This example already shows all the parts that we will now name precisely.

**Definition.** An **algorithm** is a finite sequence of precisely specified steps that produces output data from input data in finitely many steps. We require:
- **finiteness**: for every permitted input the procedure stops;
- **definiteness**: every step is unambiguous and does not allow a choice “by feel”;
- **input and output**: zero or more input values and at least one result;
- **effectiveness**: every step is simple enough for us to carry it out (by a clear calculation or comparison).

We can write an algorithm in natural language, in **pseudocode** (a structured notation similar to a program, but without the rules of a particular language), as a **flowchart** or in a programming language.

**Flowchart symbols** (according to the ISO 5807 standard):
- rounded rectangle (oval): start and end;
- rectangle: processing, for example a calculation or an assignment;
- parallelogram: input or output of data;
- diamond: a decision, with two arrows leading out of it, “yes” and “no”;
- arrows: the direction of flow; where paths join, the arrows join;
- small circle: a connector, when the flowchart continues elsewhere.

**The three basic structures.**
1. **Sequence**: the steps are carried out one after another (steps 1 and 2 above).
2. **Decision (selection)**: depending on the condition, one of two branches is carried out. The branches then join again.
3. **Repetition (loop)**: a group of steps is repeated as long as the condition holds. In a loop with the **condition at the start**, the body may not be carried out even once. In a loop with the **condition at the end**, it is carried out at least once.

**Theorem (Böhm and Jacopini, 1966).** Every algorithm that can be written as a flowchart can be written using only sequence, decision and repetition (if we are allowed to introduce auxiliary variables). So we do not need arbitrary jumps; this is the foundation of **structured programming**.

:::premisli
In the measuring device we replace the condition $|U - 230| \le 23$ with the condition $|U - 230| < 23$. For which measured voltage does the result change?
---
Only at the boundaries, at $U = 207\,\mathrm{V}$ and $U = 253\,\mathrm{V}$: before “OK”, now “out of tolerance”. Boundary cases are the places where algorithms most often go wrong, so always test them.
:::

**Trace table.** We check an algorithm by “running it on paper”: for every step we write down the values of all the variables. The table is called a **trace table**. A program is correct only when it works for ordinary inputs, boundary inputs and special cases (empty input, zero).

:::premisli
Why is a loop with the condition at the start unsuitable if we have to read a value at least once before we can check it, and how do we solve this problem without a loop with the condition at the end?
---
The condition cannot be checked before a value exists. So we read the first value once before the loop, and then read the next one at the end of every repetition. This is what happens in Example 3.
:::

## Rešeni primeri

### Example 1 (easier): sequence, the cost of consumption

A heater with a power of $P = 2000\,\mathrm{W}$ runs for $t = 1.5\,\mathrm{h}$. Electricity costs €$0.15$ per $\mathrm{kWh}$. Write an algorithm that calculates the energy used and the cost from $P$ and $t$, and check it.

**Podatki:** $P = 2000\,\mathrm{W}$, $t = 1.5\,\mathrm{h}$, price $0.15$ €/kWh
**Iščemo:** the algorithm (a sequence of steps), the energy $E$ and the cost

:::formula
$E = \dfrac{P \cdot t}{1000}$ (in $\mathrm{kWh}$ when $P$ is in W and $t$ is in h), cost $= E \cdot \text{price}$
:::

**Rešitev:**

1. The algorithm is just a sequence: read $P$, read $t$, calculate $E$, calculate the cost, print, end. In the flowchart: an oval, two parallelograms, two rectangles, a parallelogram, an oval.
2. Dividing by $1000$ is necessary because the price is given per kilowatt-hour, while the power is in watts.
3. Calculation by hand: $E = \frac{2000 \cdot 1.5}{1000} = 3\,\mathrm{kWh}$ and the cost $3 \cdot 0.15 = 0.45$ euros.
4. The same algorithm in Python:

```python
P = float(input())      # power in W
t = float(input())      # time in h
price = 0.15            # €/kWh
E = P * t / 1000        # kWh
print(E, "kWh,", round(E * price, 2), "€")
```

For the input `2000` and `1.5` the program prints `3.0 kWh, 0.45 €`.

5. Answer: the consumption is $3\,\mathrm{kWh}$, the cost is €$0.45$.

### Example 2: decision, voltage within the tolerance band

Check the algorithm of the measuring device from the explanation for the voltages $241\,\mathrm{V}$, $207\,\mathrm{V}$ and $254\,\mathrm{V}$.

**Podatki:** condition $|U - 230| \le 23$; inputs $U = 241$, $207$, $254\,\mathrm{V}$
**Iščemo:** the output for each input, and whether the algorithm treats the boundary correctly

:::formula
Decision: if the condition holds, the “yes” branch, otherwise the “no” branch.
:::

**Rešitev:**

1. $U = 241$: $|241 - 230| = 11 \le 23$, “yes” branch, output “OK”.
2. $U = 207$: $|207 - 230| = 23 \le 23$, “yes” branch, output “OK”. This is a boundary case and it correctly belongs to the band.
3. $U = 254$: $|254 - 230| = 24 > 23$, “no” branch, output “out of tolerance”.
4. The program in Python:

```python
U = float(input())
if abs(U - 230) <= 23:
    print("OK")
else:
    print("out of tolerance")
```

For the inputs `241`, `207`, `254` it prints `OK`, `OK`, `out of tolerance`.

5. Answer: the outputs are “OK”, “OK”, “out of tolerance”; the boundary $207\,\mathrm{V}$ is treated correctly because the condition contains $\le$.

### Example 3 (harder, exam level): a loop with a sentinel

A measuring station sends temperature readings, which are non-negative. The end of the sequence is marked by a negative number (the **sentinel**). Draw a flowchart of an algorithm that prints the mean and the largest reading. Take care of the case when there are no readings. Trace the algorithm for the input $12$, $7$, $15$, $9$, $-1$.

**Podatki:** input $12$, $7$, $15$, $9$, $-1$ (sentinel $-1$); readings $x \ge 0$
**Iščemo:** the flowchart, the trace table, the output

:::formula
Before the loop: $\text{total} = 0$, $n = 0$, read $x$. Loop while $x \ge 0$: add, increase $n$, update the largest, read $x$. After the loop: if $n = 0$, “no readings”, otherwise print $\frac{\text{total}}{n}$ and the largest.
:::

**Rešitev:**

1. Flowchart:

:::risba skica
opis: Flowchart of a loop with a sentinel. From top to bottom: an oval “start”, a rectangle “total = 0, n = 0”, a parallelogram “read x”, a diamond “x ≥ 0?”. The “yes” branch leads down to a rectangle with three steps (total = total + x, n = n + 1, update largest), then to a parallelogram “read x”, and from there an arrow on the left side goes back to above the diamond “x ≥ 0?”. The “no” branch leads down on the right side to the diamond “n = 0?”. Its “yes” branch leads left to the output “no readings”, the “no” branch right to the output “total / n, largest”. The two outputs join at the oval “end”.
območje: 0; 0 .. 308; 448
enota: 1
lik: 173; 448 -> 179; 446,4 -> 183,4; 442 -> 185; 436 -> 183,4; 430 -> 179; 425,6 -> 173; 424 -> 107; 424 -> 101; 425,6 -> 96,6; 430 -> 95; 436 -> 96,6; 442 -> 101; 446,4 -> 107; 448
napis: 140; 436 | start | sredina
črta: 140; 424 -> 140; 409 | puščica
pravokotnik: 74; 385 .. 206; 409
napis: 140; 397 | total = 0, n = 0 | sredina
črta: 140; 385 -> 140; 370 | puščica
lik: 103; 370 -> 185; 370 -> 177; 346 -> 95; 346
napis: 140; 358 | read x | sredina
črta: 140; 346 -> 140; 324 | puščica
lik: 140; 324 -> 192; 302 -> 140; 280 -> 88; 302
napis: 140; 302 | x ≥ 0? | sredina
črta: 140; 280 -> 140; 263 | puščica
napis: 140; 274 | da | desno
pravokotnik: 68; 209 .. 212; 263
napis: 140; 251 | total = total + x | sredina
napis: 140; 236 | n = n + 1 | sredina
napis: 140; 221 | update largest | sredina
črta: 140; 209 -> 140; 194 | puščica
lik: 103; 194 -> 185; 194 -> 177; 170 -> 95; 170
napis: 140; 182 | read x | sredina
črta: 140; 170 -> 140; 159 -> 16; 159 -> 16; 335 -> 140; 335 | puščica
črta: 192; 302 -> 292; 302 -> 292; 145 -> 140; 145
črta: 140; 145 -> 140; 130 | puščica
napis: 210; 302 | ne | nad
lik: 140; 130 -> 192; 108 -> 140; 86 -> 88; 108
napis: 140; 108 | n = 0? | sredina
črta: 88; 108 -> 62; 108 -> 62; 72 | puščica
črta: 192; 108 -> 224; 108 -> 224; 72 | puščica
napis: 62; 92 | da | levo
napis: 224; 92 | ne | desno
lik: 14; 72 -> 118; 72 -> 110; 48 -> 6; 48
napis: 62; 60 | “no readings” | sredina
lik: 152; 72 -> 304; 72 -> 296; 48 -> 144; 48
napis: 224; 60 | total / n, largest | sredina
črta: 62; 48 -> 62; 38 -> 224; 38 -> 224; 48
črta: 140; 38 -> 140; 24 | puščica
lik: 168; 24 -> 174; 22,4 -> 178,4; 18 -> 180; 12 -> 178,4; 6 -> 174; 1,6 -> 168; 0 -> 112; 0 -> 106; 1,6 -> 101,6; 6 -> 100; 12 -> 101,6; 18 -> 106; 22,4 -> 112; 24
napis: 140; 12 | end | sredina
:::

2. We read the first reading before the loop because the loop condition depends on it. At the end of the body we read the next one.
3. Trace table (values after each pass through the loop):

- $x = 12$: total $12$, $n = 1$, largest $12$;
- $x = 7$: total $19$, $n = 2$, largest $12$;
- $x = 15$: total $34$, $n = 3$, largest $15$;
- $x = 9$: total $43$, $n = 4$, largest $15$;
- $x = -1$: the condition does not hold, exit from the loop.

4. $n = 4 \neq 0$, so it prints the mean $\frac{43}{4} = 10.75$ and the largest value $15$.
5. Special case: if the very first input is $-1$, the loop is not carried out and $n = 0$. Without the decision after the loop, the algorithm would divide by zero.
6. The program, which we have run:

```python
total = 0
n = 0
largest = None
x = float(input())
while x >= 0:
    total = total + x
    n = n + 1
    if largest is None or x > largest:
        largest = x
    x = float(input())
if n == 0:
    print("no readings")
else:
    print(total / n, largest)
```

For the input `12 7 15 9 -1` (each on its own line) it prints `10.75 15.0`, and for the input `-1` it prints `no readings`.

7. Answer: the mean is $10.75$ and the largest reading is $15$; for an empty sequence the algorithm prints “no readings”.

### Example 4: your turn – Euclid's algorithm

The highest common factor (HCF) of two natural numbers is calculated by Euclid's algorithm: while $b \neq 0$, calculate the remainder $r$ when $a$ is divided by $b$, then $a \leftarrow b$, $b \leftarrow r$. When $b = 0$, the result is $a$. Trace it for $a = 252$, $b = 198$.

**Podatki:** $a = 252$, $b = 198$; a loop with the condition $b \neq 0$
**Iščemo:** the trace table and the highest common factor $D$

:::formula
$r = a \bmod b$, then $a \leftarrow b$, $b \leftarrow r$; it stops at $b = 0$, $D = a$
:::

**Rešitev:**

1. First pass: $252 = 1 \cdot 198 + 54$, so $r = 54$; the new $a = 198$, $b = 54$.
2. Second pass: $198 = 3 \cdot 54 + 36$, so $r = 36$; the new $a = 54$, $b = 36$.
3. Continue on your own until $b$ becomes $0$.

:::premisli
What is $D$, and after how many passes through the loop does the algorithm stop? Why is it certain to stop?
---
Third pass: $54 = 1 \cdot 36 + 18$, $r = 18$. Fourth: $36 = 2 \cdot 18 + 0$, $r = 0$. After four passes $b = 0$ and $D = 18$. The algorithm stops because the remainder is always smaller than $b$, so $b$ strictly decreases in every pass, and natural numbers cannot decrease for ever.
:::

## Pogoste napake

- **A diamond with only one arrow.** A decision always has two ways out, “yes” and “no”. If one is missing, the flowchart does not say what to do for some inputs; this violates definiteness.
- **The loop condition in the wrong place.** If you read the value only inside the loop body and then add it without checking the condition, you add the sentinel as well. For the input from Example 3 you would get the total $42$ and $n = 5$.
- **A forgotten special case.** The mean of an empty sequence would mean dividing by zero. Check every algorithm for the smallest possible input too.
- **“A procedure that works for my examples is an algorithm.”** Finiteness must hold for *every* permitted input. A loop whose condition never changes runs for ever.
- **Mixing up $<$ and $\le$.** With the wrong comparison, boundary cases (here $207\,\mathrm{V}$) are classified wrongly. Test values just below the boundary, on it and just above it.

## Povzetek

- Algorithm: a finite sequence of precisely specified, effective steps with an input and an output, which stops for every permitted input.
- Ways of writing it: natural language, pseudocode, flowchart, program.
- Symbols: oval (start/end), rectangle (processing), parallelogram (input/output), diamond (a decision with two exits), arrows.
- Three structures: sequence, decision, repetition (condition at the start or at the end); by the Böhm–Jacopini theorem they suffice for every algorithm.
- Checking: a trace table for ordinary, boundary and special inputs.

## Za izpit

You must be able to state:
- the definition of an algorithm and the four required properties;
- the meaning of the flowchart symbols;
- the three basic structures and the difference between a loop with the condition at the start and at the end;
- the Böhm–Jacopini theorem and what it means for programming;
- how to check an algorithm with a trace table and why to test boundary cases.

### Task 1

The continuous function $f(x) = x^3 - x - 2$ has a zero on the interval $[1, 2]$, because $f(1) = -2 < 0$ and $f(2) = 4 > 0$. **Bisection**: while the length of the interval is at least $0.1$, calculate the midpoint $s$; if $f(a)$ and $f(s)$ have different signs (or $f(s) = 0$), set $b \leftarrow s$, otherwise $a \leftarrow s$. At the end print the midpoint of the interval. (a) Describe the flowchart. (b) Draw up the trace table for $a = 1$, $b = 2$. (c) By how much can the approximation differ at most from the true zero?

**Rešitev:**

1. (a) Flowchart: an oval, the assignment $a = 1$, $b = 2$; the loop diamond “$b - a \ge 0.1$?”; in the body a rectangle $s = \frac{a + b}{2}$ and a diamond “$f(a) \cdot f(s) \le 0$?” with the branches $b = s$ and $a = s$, which join and return to the loop condition; after the exit a parallelogram that prints $\frac{a + b}{2}$, an oval. The decision is nested inside the loop.
2. (b) First pass: $s = 1.5$, $f(1.5) = 3.375 - 1.5 - 2 = -0.125 < 0$, the same sign as $f(1)$, so $a = 1.5$.
3. Second: $s = 1.75$, $f(1.75) = 5.359375 - 1.75 - 2 = 1.609375 > 0$, so $b = 1.75$.
4. Third: $s = 1.625$, $f(1.625) \approx 0.666 > 0$, so $b = 1.625$.
5. Fourth: $s = 1.5625$, $f(1.5625) \approx 0.252 > 0$, so $b = 1.5625$. The length is $1.5625 - 1.5 = 0.0625 < 0.1$, so the loop ends.
6. Output: $\frac{1.5 + 1.5625}{2} = 1.53125$. The program in Python (which we have run) gives the same sequence of midpoints $1.5$; $1.75$; $1.625$; $1.5625$ and the approximation $1.53125$.
7. (c) The zero lies in the last interval, and the midpoint is at most half the length away from any point of the interval: $\frac{0.0625}{2} = 0.03125$.
8. Answer: after four passes the approximation is $1.53125$, with an error of at most $0.03125$ (the true zero is about $1.5214$).

### Task 2

State the properties of an algorithm precisely. Then justify whether the following procedure is an algorithm for every natural number $x$: “While $x \neq 1$: if $x$ is even, $x \leftarrow \frac{x}{2}$, otherwise $x \leftarrow 3x + 1$. Print the number of steps.”

**Rešitev:**

1. Properties: finiteness (it stops for every permitted input), definiteness (every step is unambiguous), input and output, effectiveness (every step is a simple calculation).
2. Definiteness and effectiveness hold: dividing by $2$, multiplying by $3$ and adding $1$ are unambiguous calculations, and the condition even or odd is clear.
3. The input is $x$, the output is the number of steps.
4. Finiteness: for $x = 6$ we get $6, 3, 10, 5, 16, 8, 4, 2, 1$, that is $8$ steps. When run, the program gives the result $16$ for $x = 7$ and the result $111$ for $x = 27$.
5. That the procedure stops for *every* natural number, however, has not been proved. This is the well-known open Collatz conjecture; it has been checked by computer for very large numbers, but there is no proof.
6. Conclusion: for every input that we test, the procedure stops, so it is an algorithm for those inputs. We can count it as an algorithm for all natural $x$ only once its finiteness has been proved. The example shows that finiteness is not self-evident and that testing a few cases does not prove it.

## Drugače: Z analogijo

An algorithm is like a recipe for a cook who cannot cook but reads precisely. “Salt to taste” is not an algorithm, because the cook does not know how much that is. “Add $5\,\mathrm{g}$ of salt” is. “Stir until the sauce thickens” is a loop with a condition; “if the dough is too sticky, add a spoonful of flour” is a decision. A flowchart is a recipe drawn as a map: you can see where the path splits and where it turns back.

The navigation system in a car works in the same way. At every junction it checks a condition (“am I at the destination yet?”, “is the road closed?”) and chooses a branch. If the destination cannot be reached, it must say so and not go round in circles for ever; this is finiteness.

## Drugače: Uporaba v stroki

**Controlling devices.** Before programming a microcontroller or a PLC, an engineer often draws the procedure as a flowchart or a state diagram: “read the sensor, if the temperature is above the limit, switch on the fan, wait, repeat”. The diagram is reviewed by a colleague who does not know the programming language, for example a process engineer.

**Measuring systems.** Programs for data acquisition (for example in laboratory environments with graphical programming) are literally drawn diagrams: blocks for reading, processing and decisions, connected by wires. A loop with a sentinel or with a time condition is the basis of all data acquisition.

**Documentation and standards.** In safety-critical systems (medical devices, automotive electronics) every decision in a program must be documented and tested for both branches. A flowchart shows how many paths through the program exist and how many tests are needed.

## Drugače: Bolj natančno

**Number of steps.** Two algorithms for the same problem can differ greatly in speed. Finding the highest common factor by trying all the numbers from $\min(a, b)$ downwards takes as many as $181$ trials for $252$ and $198$ (from $198$ down to $18$), while Euclid's algorithm takes only $4$ passes. The number of passes of Euclid's algorithm grows at most in proportion to the number of digits (Lamé's theorem), not to the size of the numbers.

**The limits of algorithms.** In 1936 Alan Turing proved that there is no algorithm that could decide for every program and input whether the program stops (the halting problem). So we cannot always check finiteness automatically; for the Collatz procedure we cannot yet prove it even by hand.

**Auxiliary variables.** The Böhm–Jacopini theorem requires that we are allowed to introduce auxiliary variables. A flowchart with jumps from the middle of one loop into another is converted into structured form by introducing a flag (for example `done = True`) and checking it in the loop conditions.

## Preveri se

? Which element of a flowchart is drawn incorrectly?
- a diamond “$x \ge 0$?” with the exits “yes” and “no”
~ This is a correct decision: a diamond with two exits.
- a parallelogram “read $x$”
~ A parallelogram means input or output of data, so it is correct.
+ a diamond “$n = 0$?” with only one outgoing arrow
- a rounded rectangle “end”
~ A rounded rectangle marks the start or the end, so it is correct.
> A decision always has two exits. With only one, the flowchart does not say what to do for some of the inputs, which violates definiteness.

? Algorithm: $\text{total} = 0$; for $k$ from $1$ to $4$: $\text{total} \leftarrow \text{total} + k^2$; print the total. What does it print?
- $10$
~ This is the sum $1 + 2 + 3 + 4$, without squaring.
- $16$
~ This is only the last term $4^2$, not the sum.
+ $30$
- $100$
~ This is the square of the sum $(1 + 2 + 3 + 4)^2$.
> $1 + 4 + 9 + 16 = 30$.

? What happens if in Example 3 we leave out the last step of the loop body, “read $x$”?
- The algorithm prints the mean of all the readings.
~ Without a new read, $x$ does not change, so the loop does not move along the sequence.
+ The loop never ends, because the condition $x \ge 0$ does not change.
- The algorithm immediately prints “no readings”.
~ The first $x = 12$ satisfies the condition, so the loop starts and $n$ is not zero.
> The loop body must change the quantity in the condition, otherwise the loop is infinite and the algorithm is not finite.

? Trace table of Euclid's algorithm for $a = 84$, $b = 36$: (1) $r = 12$, $a = 36$, $b = 12$; (2) $r = 0$, $a = 12$, $b = 0$; (3) output $D = 0$. Which step is wrong?
- step 1, because $84 \bmod 36 = 48$
~ $84 = 2 \cdot 36 + 12$, the remainder is $12$, so step 1 is correct.
- step 2, because the algorithm should have stopped earlier
~ At $b = 12 \neq 0$ the loop is still running; step 2 is correct.
+ step 3, because the result is $a = 12$, not $b$
> When $b = 0$, the highest common factor is in $a$: $D = 12$.

? A thermostat in a greenhouse measures the temperature every minute. If it is below $18\,^\circ\mathrm{C}$, it switches the heater on, otherwise it switches it off. Which structure describes this behaviour?
- only a sequence
~ A sequence does not choose between two options and does not repeat.
- only a decision
~ A decision would be carried out only once, but the thermostat measures every minute.
+ a loop containing a decision
- two consecutive loops
~ There is one repetition; inside it is the choice between switching on and switching off.
> Repeating the measurement every minute is a loop; choosing to switch on or off is a decision inside it.

:::simboli
P | power of the heater | | W
t | running time | | h
E | energy used | E = \frac{P \cdot t}{1000} | kWh
U | measured voltage | | V
n | number of readings | | –
r | remainder in the division | r = a \bmod b | –
a, b | the numbers in Euclid's algorithm; in bisection the endpoints of the interval
D | highest common factor
s | midpoint of the interval | s = \frac{a + b}{2}
x | input value (a reading in Example 3); in $f(x)$ the variable of the function | | | in Example 3 a negative value is the sentinel
k | loop counter | | –
:::
