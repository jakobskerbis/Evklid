---
izvirnik: 44cee52182c6
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1950 the first numerical weather forecast was calculated on the American computer ENIAC. Meteorologists and mathematicians divided the atmosphere above North America into a grid of points and stored a value for each point, from which they calculated the future state step by step. A forecast for $24$ hours took almost as long to compute, but it proved that weather can be calculated. The key idea was not physics but the organisation of data: instead of hundreds of separate variables, one **grid** in which you find every value by its position.

A few years later a group at IBM led by John Backus developed the language FORTRAN for scientific computing, in which such grids – **arrays** – were a basic building block of the language. Today climate models compute on grids with millions of points, and every day weather stations send thousands of lines of text that have to be parsed. How to work with such grids and with lines of text – **strings** – in Java is the topic of this lesson: from a single row of values to a grid and the parsing of text.

## Razlaga

### Picture: an array is a row of numbered drawers

Temperatures in Ljubljana for one week at 2 p.m. (index on the left, value in the drawer on the right):

:::risba skica
opis: Seven drawers stacked one below the other. To the left of each is the index i, in the drawer the value t[i]: index 0 value 18.4; index 1 value 21.0; index 2 value 24.6; index 3 value 23.2; index 4 value 19.8; index 5 value 17.5; index 6 value 20.3.
območje: 0; 0 .. 140; 198
enota: 1
napis: 20; 186 | i | sredina | debelo
napis: 85; 186 | t[i] | sredina | debelo
pravokotnik: 40; 148 .. 130; 172 | modra
napis: 20; 160 | 0 | sredina
napis: 85; 160 | 18,4 | sredina
pravokotnik: 40; 124 .. 130; 148 | modra
napis: 20; 136 | 1 | sredina
napis: 85; 136 | 21,0 | sredina
pravokotnik: 40; 100 .. 130; 124 | modra
napis: 20; 112 | 2 | sredina
napis: 85; 112 | 24,6 | sredina
pravokotnik: 40; 76 .. 130; 100 | modra
napis: 20; 88 | 3 | sredina
napis: 85; 88 | 23,2 | sredina
pravokotnik: 40; 52 .. 130; 76 | modra
napis: 20; 64 | 4 | sredina
napis: 85; 64 | 19,8 | sredina
pravokotnik: 40; 28 .. 130; 52 | modra
napis: 20; 40 | 5 | sredina
napis: 85; 40 | 17,5 | sredina
pravokotnik: 40; 4 .. 130; 28 | modra
napis: 20; 16 | 6 | sredina
napis: 85; 16 | 20,3 | sredina
:::

All the values are of the same type, each has its own **index**, and counting starts at $0$. The last index is one less than the length. You reach a value directly by its index, without going through the previous ones: `t[2]` is $24.6$.

### One-dimensional arrays in Java

**Declaration and creation.**

```java
double[] t = new double[7];                // 7 drawers, all 0.0
double[] u = {18.4, 21.0, 24.6, 23.2, 19.8, 17.5, 20.3};
int n = u.length;                          // 7
```

`new double[7]` reserves space for $7$ values and sets them to the default value of the type ($0$ for numbers, `false` for `boolean`, `null` for objects). The length is **fixed**: you cannot add an eighth drawer to the array. The attribute `length` (without brackets) gives the length.

**Rule (indices).** For an array `a` of length $n$ the valid indices are $0, 1, \dots, n - 1$. Access to `a[i]` with $i < 0$ or $i \geq n$ throws the exception `ArrayIndexOutOfBoundsException` at run time; Java does not read the “neighbouring” memory.

**Traversing an array.** We process all the elements with a `for` loop in which the counter runs from $0$ to `length - 1`:

```java
double s = 0;
for (int i = 0; i < u.length; i++) {
    s = s + u[i];
}
double avg = s / u.length;
```

The condition is `i < u.length`, not `<=`. When we do not need the index, the loop `for (double x : u) { s += x; }` is shorter.

**A variable stores a reference, not the array.** This is the biggest difference from variables of type `int` or `double`:

```java
int[] a = {1, 2, 3};
int[] b = a;      // b points to the SAME array
b[0] = 9;
System.out.println(a[0]);   // 9
```

The assignment `b = a` does not copy the values but the **reference** (the address of the array). Both names point to the same row of drawers. You get a copy with `int[] c = a.clone();` or `Arrays.copyOf(a, a.length)`. The same applies to the parameters of methods: from the lesson on functions you know that an argument is copied into the parameter. With an array the **reference** is copied, so a method that changes `a[i]` changes the caller's array. But if it assigns a new array to the parameter (`a = new int[5]`), the caller does not see this.

:::premisli
The method `void reset(int[] x) { x[0] = 0; x = new int[]{7, 7}; x[1] = 5; }` gets the array `a = {4, 4}`. What does `a` contain after the call `reset(a)`?
---
`{0, 4}`. The first statement changes the array to which `a` also points. The second statement assigns to the parameter `x` a reference to a new array; from then on `x` points elsewhere, so `x[1] = 5` changes only the new array, which the caller does not see.
:::

### Typical algorithms on arrays

We solve most tasks with four patterns that are worth remembering together with their **invariant** (a statement that holds after every iteration):

- **Sum.** Start `s = 0`; in an iteration `s += a[i]`. Invariant: `s` is the sum of `a[0..i]`.
- **Largest.** Start `mi = 0`; in an iteration `if (a[i] > a[mi]) mi = i`. Invariant: `a[mi]` is the largest in `a[0..i]`.
- **Counting.** Start `c = 0`; in an iteration `if (condition) c++`. Invariant: `c` counts the matching elements in `a[0..i]`.
- **Searching.** Start `k = -1`; in an iteration `if (a[i] == x) { k = i; break; }`. Invariant (after an iteration without `break`): `x` is not in `a[0..i]`.

When searching for the largest element we store the **index** (`mi`), not just the value: this way we also know where it is. The initial value `mi = 0` assumes that the array is not empty.

**Reversing in place.** We swap the element at index $i$ with the symmetric one at index $n - 1 - i$, but only for the first half, otherwise we would reverse the array twice:

```java
for (int i = 0; i < n / 2; i++) {
    double tmp = a[i];
    a[i] = a[n - 1 - i];
    a[n - 1 - i] = tmp;
}
```

### Multidimensional arrays

The mean monthly temperatures of three stations (p 0, p 1, p 2) for four months (January to April) are a **two-dimensional array** with $3$ rows and $4$ columns:

:::risba skica
opis: A table with 3 rows and 4 columns. The columns are the months Jan, Feb, Mar, Apr, the rows are the stations p 0, p 1, p 2. Row p 0: 2.1; 4.5; 9.8; 14.2. Row p 1: −1.3; 1.2; 6.4; 11.0. Row p 2: 0.4; 3.0; 8.1; 12.6.
območje: 0; 0 .. 274; 118
enota: 1
napis: 72; 104 | Jan | sredina
napis: 128; 104 | Feb | sredina
napis: 184; 104 | Mar | sredina
napis: 240; 104 | Apr | sredina
napis: 20; 76 | p 0 | sredina
pravokotnik: 44; 62 .. 100; 90 | modra
napis: 72; 76 | 2,1 | sredina
pravokotnik: 100; 62 .. 156; 90 | modra
napis: 128; 76 | 4,5 | sredina
pravokotnik: 156; 62 .. 212; 90 | modra
napis: 184; 76 | 9,8 | sredina
pravokotnik: 212; 62 .. 268; 90 | modra
napis: 240; 76 | 14,2 | sredina
napis: 20; 48 | p 1 | sredina
pravokotnik: 44; 34 .. 100; 62 | modra
napis: 72; 48 | −1,3 | sredina
pravokotnik: 100; 34 .. 156; 62 | modra
napis: 128; 48 | 1,2 | sredina
pravokotnik: 156; 34 .. 212; 62 | modra
napis: 184; 48 | 6,4 | sredina
pravokotnik: 212; 34 .. 268; 62 | modra
napis: 240; 48 | 11,0 | sredina
napis: 20; 20 | p 2 | sredina
pravokotnik: 44; 6 .. 100; 34 | modra
napis: 72; 20 | 0,4 | sredina
pravokotnik: 100; 6 .. 156; 34 | modra
napis: 128; 20 | 3,0 | sredina
pravokotnik: 156; 6 .. 212; 34 | modra
napis: 184; 20 | 8,1 | sredina
pravokotnik: 212; 6 .. 268; 34 | modra
napis: 240; 20 | 12,6 | sredina
:::

```java
double[][] m = new double[3][4];
m[1][2] = 6.4;            // row 1, column 2
int rows = m.length;      // 3
int columns = m[0].length; // 4
```

The first index is the row, the second the column. In Java a two-dimensional array is an **array of arrays**: `m[1]` is a whole row, a one-dimensional array of length $4$. So the rows can have different lengths (a “jagged” array, `new double[3][]` and then each row separately). Traversal needs two nested loops:

```java
for (int i = 0; i < m.length; i++) {
    for (int j = 0; j < m[i].length; j++) {
        // process m[i][j]
    }
}
```

**Row-major layout.** In memory (and in files) a grid is often stored as one long row, row after row. In a grid with $s$ columns the element $(i, j)$ is at position $i \cdot s + j$; in our example `m[1][2]` is at position $1 \cdot 4 + 2 = 6$. This is also how climate models and image files store grids. A Java `double[][]` does not necessarily store the rows together (each row is its own array); if you want one contiguous block, take a `double[]` of length $v \cdot s$ and the index $i \cdot s + j$.

:::premisli
How many times is the inner body executed when you traverse the whole array `new double[3][4]`? And how many times if you traverse only the upper triangle of a square array $n \times n$ (all $j \geq i$)?
---
$3 \cdot 4 = 12$ times. In the upper triangle row $i$ has $n - i$ elements left, altogether $n + (n - 1) + \dots + 1 = n(n + 1)/2$.
:::

### Strings

A string (`String`) is a sequence of characters (`char`) with indices from $0$ to `length() - 1`, similar to an array but with two important differences: you get the length with the **method** `length()` (with brackets), and you cannot change the characters – a string is **immutable**. Every “change” creates a new string.

The basic methods, using the example `v = "LJ;31.4;0.0"`:

| call | result |
|---|---|
| `v.length()` | `11` |
| `v.charAt(0)` | `'L'` |
| `v.indexOf(";")` | `2` |
| `v.substring(3, 7)` | `"31.4"` |
| `v.split(";")` | `{"LJ", "31.4", "0.0"}` |
| `v.equals("LJ")` | `false` |

`substring(a, b)` returns the characters from index $a$ to index $b$, not including $b$.

**Comparing strings.** `a == b` compares the references (whether it is the same object), while `a.equals(b)` compares the contents. Two strings with the same characters can be different objects, so **always** compare the contents with `equals`; the order by character codes is given by `compareTo` (so `"č"` comes after `"z"`, not immediately after `"c"`; this is not the Slovenian alphabet).

**Characters are numbers.** In Java `char` is an integer type, so `'7' - '0'` gives $7$ and `(char)('a' + 1)` gives `'b'`. A whole string is converted into a number by `Integer.parseInt` and `Double.parseDouble`.

**Building strings.** Since strings are immutable, `s = s + c` in a loop creates a new string every time and copies all the previous characters into it – for $n$ characters about $n^2/2$ copies. For building strings in a loop use `StringBuilder` (`sb.append(c)`, and `sb.toString()` at the end).

## Rešeni primeri

### Example 1 (easier)

For the weekly temperatures from the picture ($18.4$, $21.0$, $24.6$, $23.2$, $19.8$, $17.5$ and $20.3\,^\circ\mathrm{C}$) calculate the average and find the warmest day (index and value).

**Podatki:** an array `u` of length $7$ with the values above, indices $0$ to $6$
**Iščemo:** the average, the index and the value of the largest element

:::formula
sum: `s += u[i]`; average $s/n$; largest: `if (u[i] > u[mi]) mi = i`
:::

**Rešitev:**

1. The program:

```java
double s = 0;
int mi = 0;
for (int i = 0; i < u.length; i++) {
    s += u[i];
    if (u[i] > u[mi]) {
        mi = i;
    }
}
System.out.println(s / u.length + " " + mi + " " + u[mi]);
```

2. Sum: $18.4 + 21.0 + 24.6 + 23.2 + 19.8 + 17.5 + 20.3 = 144.8$.
3. Average: $144.8/7 \approx 20.69\,^\circ\mathrm{C}$.
4. `mi` changes at `i = 1` ($21.0 > 18.4$) and at `i = 2` ($24.6 > 21.0$), and then never again.
5. Answer: the average is approximately $20.69\,^\circ\mathrm{C}$, the warmest is the day with index $2$ (the third day) with $24.6\,^\circ\mathrm{C}$.

### Example 2

For the table of monthly temperatures of three stations from the explanation, calculate the average of each station, the highest temperature of each month and the number of all measurements above $5\,^\circ\mathrm{C}$.

**Podatki:** `m` of size $3 \times 4$: rows $(2.1, 4.5, 9.8, 14.2)$, $(-1.3, 1.2, 6.4, 11.0)$, $(0.4, 3.0, 8.1, 12.6)$; limit $5\,^\circ\mathrm{C}$
**Iščemo:** the averages of the rows, the largest values of the columns, the number of values above the limit

:::formula
row: outer loop over $i$, inner over $j$; column: outer over $j$, inner over $i$; counting: `if (m[i][j] > 5) c++`
:::

**Rešitev:**

1. Averages of the rows – a separate accumulator for each row:

```java
for (int i = 0; i < m.length; i++) {
    double s = 0;
    for (int j = 0; j < m[i].length; j++) {
        s += m[i][j];
    }
    System.out.println(s / m[i].length);
}
```

2. Station 0: $(2.1 + 4.5 + 9.8 + 14.2)/4 = 30.6/4 = 7.65$; station 1: $17.3/4 \approx 4.33$; station 2: $24.1/4 \approx 6.03$.
3. The largest by columns – we swap the loops, because now one value belongs to a column:

```java
for (int j = 0; j < m[0].length; j++) {
    double mx = m[0][j];
    for (int i = 1; i < m.length; i++) {
        if (m[i][j] > mx) mx = m[i][j];
    }
    System.out.println(mx);
}
```

4. Station 0 is the warmest in every month: $2.1$, $4.5$, $9.8$ and $14.2$.
5. Counting above $5$: in row 0 there are $9.8$ and $14.2$, in row 1 $6.4$ and $11.0$, in row 2 $8.1$ and $12.6$; altogether $6$.
6. Answer: the averages are $7.65$, $4.33$ and $6.03\,^\circ\mathrm{C}$; the highest temperatures by month are $2.1$, $4.5$, $9.8$ and $14.2\,^\circ\mathrm{C}$; above $5\,^\circ\mathrm{C}$ there are $6$ measurements. The accumulator `s` is declared **inside** the outer loop so that it starts at zero for every row.

### Example 3 (harder)

A heatwave is a run of at least three consecutive days with a maximum temperature of at least $30\,^\circ\mathrm{C}$. Write a method that finds the **longest** run of days with at least $30\,^\circ\mathrm{C}$ in an array of daily maxima and returns its starting index and length. Calculate the result for the data $28.5$, $31.2$, $32.0$, $29.9$, $30.1$, $30.4$, $33.0$, $31.8$, $29.0$ and $30.5$, and say whether this is a heatwave.

**Podatki:** an array `d` of length $10$ with the values above, limit $30.0\,^\circ\mathrm{C}$, a heatwave is at least $3$ days
**Iščemo:** the starting index and the length of the longest run

:::formula
in an iteration: if `d[i] >= 30` then `cur++`, otherwise `cur = 0`; if `cur > best`: `best = cur`, `start = i - cur + 1`
:::

**Rešitev:**

1. The idea: we store the length of the **current** run (`cur`) and of the longest so far (`best`) with its start. Invariant after iteration $i$: `cur` is the length of the run of hot days that ends at $i$; `best` is the greatest length in `d[0..i]`.
2. The method (it returns an array with two numbers, because a method returns one value):

```java
static int[] longestRun(double[] d) {
    int cur = 0, best = 0, start = -1;
    for (int i = 0; i < d.length; i++) {
        if (d[i] >= 30.0) {
            cur++;
        } else {
            cur = 0;
        }
        if (cur > best) {
            best = cur;
            start = i - cur + 1;
        }
    }
    return new int[]{start, best};
}
```

3. Tracing: `i = 0` ($28.5$): `cur = 0`. `i = 1`, `2`: `cur` $= 1$, $2$; `best = 2`, start $1$. `i = 3` ($29.9$): `cur = 0`.
4. `i = 4` to `7` ($30.1$, $30.4$, $33.0$, $31.8$): `cur` $= 1, 2, 3, 4$; at `cur = 3` (`i = 6`) and `cur = 4` (`i = 7`) `best` increases, and the start is $7 - 4 + 1 = 4$.
5. `i = 8` ($29.0$): `cur = 0`. `i = 9` ($30.5$): `cur = 1 < 4`, no change.
6. Edge cases: an array without hot days returns `{-1, 0}`; a run at the very end is taken into account, because we update `best` in every iteration, not only when the run is interrupted.
7. Answer: the method returns `{4, 4}` – the longest run starts at index $4$ (the fifth day) and lasts $4$ days; since it is at least $3$ days long, it is a heatwave.

### Example 4: your turn

A rainfall observer writes down a letter every day: `R` for a day with rain, `D` for a dry day. For a month that began with the record `"DDRRRDRRRRD"`, count the rainy days and calculate their fraction.

**Podatki:** the string `p = "DDRRRDRRRRD"`
**Iščemo:** the number of characters `'R'` and the fraction

:::formula
`for (int i = 0; i < p.length(); i++) if (p.charAt(i) == 'R') c++;` fraction $c/n$
:::

**Rešitev:**

1. The length of the string: `p.length()` is $11$ (a method, with brackets).
2. We compare characters with `==`, because `char` is a primitive type; for whole strings we would need `equals`.
3. Your turn: count the characters `'R'` and calculate the fraction; watch out for integer division.

:::premisli
How many rainy days are there, what is the fraction and how do you calculate it in Java?
---
`'R'` is at the indices $2, 3, 4, 6, 7, 8, 9$, so $c = 7$. The fraction is $7/11 \approx 0.636$. In Java `c / p.length()` gives $0$ (division of two integers), so we write `(double) c / p.length()`.
:::

## Pogoste napake

- **`i <= a.length` in the condition of a loop.** The last valid index is `a.length - 1`; with `<=` the last iteration throws an `ArrayIndexOutOfBoundsException`.
- **`b = a` as a copy.** The reference is copied; you see changes made through `b` in `a`. For a copy use `clone()` or `Arrays.copyOf`.
- **Comparing strings with `==`.** It can return `false` for equal texts. Use `equals`.
- **`length` for strings and arrays.** An array has the attribute `a.length`, a string the method `s.length()`.
- **Integer division for an average or a fraction.** `sum / n` with two `int` values cuts off the decimal part; convert at least one number to `double`.

## Povzetek

- An array is a row of values of the same type with indices from $0$ to `length - 1`; its length is fixed.
- An array variable stores a reference: `b = a` does not copy, and a method can change the elements of the caller's array.
- Patterns: sum, largest (stores the index), counting, searching; each has its own invariant.
- A two-dimensional array is an array of arrays, `m[i][j]` (row, column); traversal with nested loops; row-major layout $i \cdot s + j$.
- Strings: `length()`, `charAt`, `substring(a, b)`, `indexOf`, `split`; they are immutable; compare the contents with `equals`; build them with `StringBuilder`.

## Za izpit

You must be able to state:

- how an array is created, what the default values are and which indices are valid;
- the difference between copying a reference and copying an array, and the consequences when an array is passed to a method;
- the algorithms for the sum, the largest element, counting, linear search and reversing, with their invariants;
- the structure of a two-dimensional array in Java and the row-major layout of a grid;
- the properties of strings (immutability, `equals` versus `==`, the basic methods) and why `StringBuilder` is faster for building them.

### Task 1

A grid of temperature deviations is a two-dimensional array `g` of size $3 \times 4$ with the rows $(1, 3, 2, 4)$, $(5, 7, 6, 8)$ and $(2, 0, 4, 1)$. **Smoothing** replaces each cell with the average of itself and its neighbours above, below, left and right, as many as exist (there are fewer at the edge). Write a method that returns a new, smoothed array, and calculate the result for the cells $(0, 0)$, $(1, 1)$ and $(2, 3)$. Justify why the result must not be built in the same array.

**Rešitev:**

1. The result must be a new array: if we overwrote the cells as we went along, the calculation of the next cell would use an already smoothed neighbour, not the original value.
2. The method:

```java
static double[][] smooth(double[][] g) {
    int v = g.length, s = g[0].length;
    double[][] r = new double[v][s];
    int[] di = {1, -1, 0, 0};
    int[] dj = {0, 0, 1, -1};
    for (int i = 0; i < v; i++) {
        for (int j = 0; j < s; j++) {
            double sum = g[i][j];
            int c = 1;
            for (int k = 0; k < 4; k++) {
                int a = i + di[k], b = j + dj[k];
                if (a >= 0 && a < v && b >= 0 && b < s) {
                    sum += g[a][b];
                    c++;
                }
            }
            r[i][j] = sum / c;
        }
    }
    return r;
}
```

3. The condition `a >= 0 && a < v && b >= 0 && b < s` excludes neighbours outside the grid; since the access `g[a][b]` is inside the `if`, it is reached only when both indices are valid.
4. Cell $(0, 0)$: the neighbours are $(1, 0) = 5$ and $(0, 1) = 3$; $(1 + 5 + 3)/3 = 3.0$.
5. Cell $(1, 1)$: all four neighbours exist, $(7 + 0 + 3 + 6 + 5)/5 = 21/5 = 4.2$.
6. Cell $(2, 3)$: the neighbours are $(1, 3) = 8$ and $(2, 2) = 4$; $(1 + 8 + 4)/3 \approx 4.33$.
7. The inner body is executed $3 \cdot 4 \cdot 4 = 48$ times.
8. Answer: the smoothed values are $3.0$, $4.2$ and approximately $4.33$; a new array is essential, otherwise the result would depend on the order of traversal.

### Task 2

What does the program below print (the first part is in the method `main`, `change` is a method of the same class)? For each line of the output justify what happens in memory.

```java
int[] a = {1, 2, 3};
int[] b = a;
int[] c = a.clone();
b[0] = 10;
c[1] = 20;
change(a);
System.out.println(a[0] + " " + a[1] + " " + a[2]);
String s = "rain";
String t = new String("rain");
System.out.println((s == t) + " " + s.equals(t));

static void change(int[] x) {
    x[2] = 30;
    x = new int[]{0, 0, 0};
}
```

**Rešitev:**

1. `b = a`: `a` and `b` point to the same array. `c = a.clone()`: `c` points to a new array $\{1, 2, 3\}$.
2. `b[0] = 10` changes the shared array: `a` is $\{10, 2, 3\}$. `c[1] = 20` changes only the copy.
3. In `change` the parameter `x` gets a copy of the reference to the shared array; `x[2] = 30` changes it: $\{10, 2, 30\}$. The assignment `x = new int[]{...}` changes only the local `x`.
4. The first output: `10 2 30`.
5. `new String("rain")` creates a new object with the same contents: `s == t` compares the references and gives `false`, `s.equals(t)` compares the characters and gives `true`.
6. The second output: `false true`.

### Task 3

Write a method `reverse(double[] a)` that reverses an array **in place** (without a new array). State the invariant of the loop, prove that the result is correct for even and odd lengths, and say how many swaps it makes. What would happen if the loop ran to $n$ instead of to $n/2$?

**Rešitev:**

1. The method is the loop from the explanation: for `i` from $0$ to `n / 2 - 1` it swaps `a[i]` and `a[n - 1 - i]`.
2. Invariant: after iteration $i$ the positions $0, \dots, i$ and $n - 1 - i, \dots, n - 1$ already contain the final (swapped) values, while the middle is unchanged.
3. After the last iteration ($i = \lfloor n/2\rfloor - 1$) $\lfloor n/2\rfloor$ pairs have been processed. For even $n$ these are all the elements. For odd length the middle element at index $(n - 1)/2$ remains, which is symmetric to itself and must stay in place.
4. There are $\lfloor n/2\rfloor$ swaps (three for $n = 7$).
5. A loop to $n$: the second half of the iterations would swap every pair once more and return the array to its original order – the program would be “correct” only for arrays that are their own reverse (of length $0$ or $1$, or symmetric, e.g. $\{1, 2, 1\}$).

## Drugače: Z analogijo

**An array as a row of letterboxes.** In a block of flats there is a row of numbered letterboxes from $0$ onwards. You go straight to letterbox $5$ without opening the previous ones. You cannot add letterboxes without building a new row. The array variable is a **slip of paper with the address** of the row of letterboxes: if you copy the slip (`b = a`), two people have the address of the same row, and each sees what the other drops into a letterbox.

**A two-dimensional array as a multi-storey car park.** The storey is the first index, the space on the storey the second. In Java each storey can have a different number of spaces (a jagged array).

**A string as a printed word.** You do not correct a printed word with a ballpoint pen; you print a new one. A `StringBuilder` is a notebook in which you write as you go and which you print at the end.

## Drugače: Uporaba v stroki

**Weather and climate.** Climate and weather models store temperature, pressure and humidity in three- or four-dimensional grids (altitude, latitude, longitude, time); each time step is a calculation from neighbouring cells similar to the smoothing in Task 1. The data are exchanged in formats (e.g. NetCDF) that store grids in row-major order, as in the explanation.

**Measuring stations.** The stations send lines of text, e.g. `LJ;2024-07-15;31.4;0.0`. A program parses them with `split`, checks the text parts with `equals`, converts the numbers with `Double.parseDouble` and writes them into arrays by day. It must recognise faulty lines (empty fields, a comma instead of a point), otherwise `parseDouble` throws an exception.

**Images and bioinformatics.** A satellite image is a two-dimensional array of pixels (one for each channel of light), and a vegetation index is a calculation from two channels for every pixel. DNA sequences are long strings in which we search for patterns and count characters, as in Example 4.

## Drugače: Korak za korakom s številkami

Reverse the array `a = {3, 8, 1, 6, 4}` in place with the loop from the explanation.

1. **Length and number of iterations:** $n = 5$, the loop runs for `i` from $0$ to `n / 2 - 1`; with integers `n / 2` is $2$, so the iterations are `i = 0` and `i = 1`.
2. **Iteration `i = 0`:** the pair of indices $0$ and $n - 1 - 0 = 4$; we swap $3$ and $4$: `{4, 8, 1, 6, 3}`.
3. **Iteration `i = 1`:** the pair of indices $1$ and $5 - 1 - 1 = 3$; we swap $8$ and $6$: `{4, 6, 1, 8, 3}`.
4. **The middle element:** index $2$ (value $1$) is symmetric to itself and stays.
5. **Preizkus:** the original array reversed is $4, 6, 1, 8, 3$. ✓
6. **Swaps:** $2 = \lfloor 5/2\rfloor$. For an array with $6$ elements there would be $3$.

## Preveri se

? Which operation is the odd one out because it does not change the original object?
- `a[0] = 5;` for an array `a`
~ Assigning to an element changes the array to which `a` points.
- `Arrays.sort(a);` for an array `a`
~ Sorting rearranges the elements in the same array.
+ `s.toUpperCase();` for a string `s`
- `m[1][2] = 0;` for a two-dimensional array `m`
~ It changes an element in the row `m[1]`, that is, the original array.
> Strings are immutable: `toUpperCase()` returns a new string and `s` remains the same. Arrays can be changed in place.

? How many elements does the array `new int[3][5]` have, and what is the last valid access?
- $15$; `m[3][5]`
~ The indices go up to the length minus one: the largest are $2$ and $4$.
+ $15$; `m[2][4]`
- $8$; `m[2][4]`
~ $8 = 3 + 5$; the number of elements is $3 \cdot 5$.
> Three rows of five elements give $15$; the valid indices are $0..2$ and $0..4$.

? After `int[] a = {1, 2, 3}; int[] b = a; b[0] = 9;` you print `a[0]`. What do you get and why?
+ $9$, because `a` and `b` point to the same array.
- $1$, because `b` is a copy of `a`.
~ The assignment copies the reference, not the array; `a.clone()` would give a copy.
- An error, because two names for the same array are forbidden.
~ Several references to the same array are allowed and common; this is exactly the point of a reference.
> `b = a` copies the address; both variables point to the same object, so a change made through `b` is visible through `a`.

? Which step of the solution is wrong? Task: the average of an array `t` with $7$ elements. (1) `double s = 0;` (2) `for (int i = 0; i <= t.length; i++) s += t[i];` (3) `double p = s / t.length;`
- step 1
~ The accumulator correctly starts at zero before the loop.
+ step 2
- step 3
~ Since `s` is of type `double`, the division is not integer division; the step is correct.
> With `i <= t.length` the last iteration asks for `t[7]`, which does not exist, and throws an `ArrayIndexOutOfBoundsException`. The correct condition is `i < t.length`.

? A program for a weather station reads the station's code into the variable `code` and checks `if (code == "LJ")`. In a test with the code `LJ` typed in, the condition is not satisfied. Why?
- Because for strings `==` compares the length.
~ `==` does not compare the length or the contents, but whether it is the same object.
+ Because the string that was read is a new object; `==` compares the references, while the contents are compared by `equals`.
- Because the code must first be converted to `char`.
~ The code has two characters, so it is a string; conversion to `char` is not possible and not needed.
> A string read from the input is a new object with the same characters but a different address. Correct: `if (code.equals("LJ"))`.

:::simboli
n | length of the array | | –
i | index (row) | | –
j | column index | | –
s | number of columns (or the sum) | | –
c | counter | | –
:::
