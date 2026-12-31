---
izvirnik: 10bae3ee0566
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In 1883 the French mathematician Édouard Lucas published a toy with wooden pegs and discs of different sizes with holes in them. He called it the **Tower of Hanoi**. The discs have to be moved from one peg to another, but you can move only one disc at a time and you must never put a larger one on a smaller one. He added a legend about monks who are moving $64$ golden discs, and when they finish, it will be the end of the world.

How can we describe the solution for any number of discs? Lucas noticed that the large problem is hidden in a smaller one: if you can move a tower of three discs, you can also move a tower of four. This idea is called **recursion**. Programming languages later adopted it by allowing a function to call itself. ALGOL 60 already allowed this.

The same idea helps you today in an online shop. When you look for a product with a certain price in a price list of a million products sorted by price, the program finds it in at most $20$ steps, not in a million. You will see why below.

## Razlaga

Let us start with a picture. At the till there is a receipt with the prices €$3$, €$5$ and €$2$. The function `total` adds it up by taking the first price and adding it to the total of the **rest** of the receipt. For the rest it simply calls itself:

| call | what it calculates | returns |
|---|---|---|
| `total([3, 5, 2])` | $3 +$ `total([5, 2])` | $10$ |
| `total([5, 2])` | $5 +$ `total([2])` | $7$ |
| `total([2])` | $2 +$ `total([])` | $2$ |
| `total([])` | nothing left, returns $0$ | $0$ |

Read the table twice. Downwards the calls pile up: each waits for the answer of the call below it. Upwards the answers come back: $0$, then $2$, then $7$, and finally $10$.

The waiting calls are stacked on top of each other like plates. This is the **call stack**, the same LIFO structure that you know from linked structures. The last call made is the first to finish.

From the picture we can read off the two components of every recursive function:

- **Base case**: a problem so small that we know the answer without further calls (an empty receipt has the total $0$).
- **Recursive step**: we make the problem smaller and call the same function on the smaller problem (the receipt without the first price).

```text
total(prices):
    if prices is empty: return 0
    return prices[0] + total(prices without the first)
```

:::premisli
What happens if we remove the line with the base case from the function and call it on a receipt with three prices?
---
When the receipt becomes empty, the function still tries to split it into the first price and the rest. The calls never start to return. The program ends with an error: either there is no first element, or it runs out of space on the call stack (**stack overflow**).
:::

**Recursion versus iteration.** We can add up the same receipt with a loop. This is called **iteration**:

```text
total_with_loop(prices):
    s = 0
    for each p in prices: s = s + p
    return s
```

| | recursion | iteration |
|---|---|---|
| repetition | the function calls itself | loop |
| stopping | base case | condition of the loop |
| memory | space on the stack for every call | a few variables |

For adding up, a loop is simpler and more economical. Recursion shines where a problem naturally splits into smaller copies of itself. Two such examples are the Tower of Hanoi and binary search.

**The Tower of Hanoi in a picture.** We have three pegs: $A$ (start), $B$ (spare) and $C$ (target). On $A$ there is a tower of $n$ discs, the largest at the bottom. Think of the **largest** disc. For us to be able to move it to $C$, everything above it must be somewhere else, and not on $C$, otherwise we would put it on a smaller disc. So:

1. Move the tower of the $n - 1$ smaller discs from $A$ to $B$ (the spare peg is now $C$).
2. Move the largest disc from $A$ to $C$.
3. Move the tower of $n - 1$ discs from $B$ to $C$ (the spare peg is now $A$).

Steps 1 and 3 are the same problem with one disc fewer. The base case is a tower without discs: nothing has to be done. So there are twice as many moves as for one disc fewer, plus one.

| discs $n$ | moves |
|---|---|
| 1 | 1 |
| 2 | 3 |
| 3 | 7 |
| 4 | 15 |

:::premisli
Predict from the table how many moves you need for $5$ discs. Do you notice how the number of moves is related to the powers of $2$?
---
$2 \cdot 15 + 1 = 31$. Each number is $1$ less than a power of $2$: $1, 3, 7, 15, 31$ are $2^1 - 1, 2^2 - 1, \ldots, 2^5 - 1$.
:::

Only now the symbols. If $P(n)$ denotes the number of moves, then $P(0) = 0$ and $P(n) = 2P(n-1) + 1$, which gives $P(n) = 2^n - 1$. For the $64$ discs from the legend this is more than $1.8 \cdot 10^{19}$ moves.

**Binary search on a number line.** The prices of eight products are sorted from the cheapest to the most expensive. Below each price is its index:

:::risba premica
opis: A number line with indices from 0 to 7. Above each index is a price: index 0 is €2, index 1 is €5, index 2 is €8, index 3 is €12, index 4 is €16, index 5 is €23, index 6 is €38, index 7 is €56.
od: 0
do: 7
točka: 0 | 2 €
točka: 1 | 5 €
točka: 2 | 8 €
točka: 3 | 12 €
točka: 4 | 16 €
točka: 5 | 23 €
točka: 6 | 38 €
točka: 7 | 56 €
podnapis: A sorted price list: the index below the line, the price above the point
:::

We are looking for a product for €$23$. We look at the middle, index $3$, where there is €$12$. Since $12 < 23$ and the prices are sorted, the product we want is certainly **to the right**. The left half drops out all at once. Between the indices $4$ and $7$ the middle is index $5$, where there is €$23$. We have found it in two comparisons.

Each comparison halves the part in which we are still searching. Searching a half is the same problem on a smaller part of the array, so we write it recursively. The limits of the part are the indices `lo` and `hi`:

```text
search(t, x, lo, hi):
    if lo > hi: return -1            # base case: not there
    s = (lo + hi) // 2               # integer division
    if t[s] == x: return s           # base case: found
    if t[s] < x: return search(t, x, s + 1, hi)
    return search(t, x, lo, s - 1)
```

There is most work when the element is not there or when we find it only in the last step. An array with $n$ elements requires at most $\lceil \log_2(n+1) \rceil$ comparisons. Searching one by one from the start can require $n$ of them. Binary search works **only on a sorted array**.

## Rešeni primeri

### Example 1: a receipt step by step

The receipt has the prices €$4$, €$7$ and €$9$. Trace the recursive function `total`: how many calls are made, and what does each return?

**Podatki:** prices €$4$, €$7$, €$9$; base case: an empty receipt returns $0$
**Iščemo:** the number of calls, the value of each call and the overall total

:::formula
`total(prices)` $=$ first price $+$ `total(rest)`, `total([])` $= 0$
:::

**Rešitev:**

1. The calls go down: `total([4, 7, 9])`, `total([7, 9])`, `total([9])`, `total([])`. There are $4$ calls, one more than there are prices, because we stop only at the empty receipt.
2. The deepest call returns $0$.
3. `total([9])` returns $9 + 0 = 9$.
4. `total([7, 9])` returns $7 + 9 = 16$.
5. `total([4, 7, 9])` returns $4 + 16 = 20$.
6. Answer: $4$ calls are made, and the overall total is €$20$.

### Example 2: three discs

There are three discs on peg $A$. Write down all the moves with which you move them to peg $C$, and check the number of moves with the rule.

**Podatki:** $n = 3$ discs, starting peg $A$, spare peg $B$, target $C$
**Iščemo:** the sequence of moves and their number

:::formula
move $n - 1$ to the spare peg, the largest to the target, $n - 1$ from the spare peg to the target; $P(n) = 2P(n-1) + 1$
:::

**Rešitev:**

1. Move the top two discs from $A$ to $B$ (with $C$ as the spare peg): $A \to C$, $A \to B$, $C \to B$.
2. The largest disc: $A \to C$.
3. Move the two discs from $B$ to $C$ (the spare peg is $A$): $B \to A$, $B \to C$, $A \to C$.
4. Counting: $3 + 1 + 3 = 7$, with the rule $P(3) = 2P(2) + 1 = 2 \cdot 3 + 1 = 7$.
5. Answer: the moves are $A \to C$, $A \to B$, $C \to B$, $A \to C$, $B \to A$, $B \to C$, $A \to C$; $7$ moves altogether.

### Example 3: searching a price list

A shop has the sorted price list from the explanation (€$2$, €$5$, €$8$, €$12$, €$16$, €$23$, €$38$, €$56$). A customer is looking for a product for €$38$. How many comparisons does binary search make? How many comparisons would be needed in the worst case if the price list had $1000$ products?

**Podatki:** a sorted array of $8$ prices (indices $0$ to $7$), the wanted price $x = 38$ euros; the second price list: $n = 1000$
**Iščemo:** the number of comparisons for $x = 38$ and the largest number of comparisons for $n = 1000$

:::formula
$s = (\mathrm{lo} + \mathrm{hi})$ divided by $2$ as integers; at most $\lceil \log_2(n+1) \rceil$ comparisons
:::

**Rešitev:**

1. $\mathrm{lo} = 0$, $\mathrm{hi} = 7$, middle $s = 3$, price $12$. Since $12 < 38$, we search to the right: $\mathrm{lo} = 4$.
2. $\mathrm{lo} = 4$, $\mathrm{hi} = 7$, middle $s = 5$ ($11$ divided by $2$ is $5$, we discard the remainder), price $23 < 38$: $\mathrm{lo} = 6$.
3. $\mathrm{lo} = 6$, $\mathrm{hi} = 7$, middle $s = 6$, price $38$. We have found it.
4. For $1000$ products we keep halving the part in which we search: $1000, 500, 250, 125, 62, 31, 15, 7, 3, 1$. That is $10$ comparisons, which agrees with $\lceil \log_2 1001 \rceil = 10$, because $2^{10} = 1024 \geq 1001$.
5. Answer: we find the product for €$38$ in $3$ comparisons; for $1000$ products we need at most $10$ of them.

### Example 4: your turn

An online shop has $1\,000\,000$ products sorted by price. How many comparisons does a sequential search need in the worst case, and how many does binary search need?

**Podatki:** $n = 1\,000\,000$ products, prices sorted
**Iščemo:** the largest number of comparisons for a sequential search and for binary search

:::formula
sequential: at most $n$; binary: the smallest $k$ for which $2^k \geq n + 1$
:::

**Rešitev:**

1. In a sequential search we look at all of them in the worst case: $1\,000\,000$ comparisons.
2. For binary search, check the powers: $2^{19} = 524288$ is less than $1\,000\,001$. Finish it yourself:

:::premisli
What is the smallest $k$, and how many comparisons does binary search need?
---
$2^{20} = 1048576 \geq 1\,000\,001$, so $k = 20$. Binary search needs at most $20$ comparisons instead of a million.
:::

## Pogoste napake

- **A forgotten base case.** Anyone who thinks “the function will know when to stop” gets an infinite chain of calls. A computer does not guess the end, so the program crashes with a stack overflow. Always write down first for which smallest problem the function returns an answer without a call.
- **A call that does not make the problem smaller.** In binary search somebody writes `search(t, x, s, hi)` instead of `s + 1`. When `lo` and `hi` are neighbours, the middle is `lo` again and the part does not get smaller, so the call is repeated forever. The correct way is to exclude the middle that has been checked from the search as well.
- **Binary search on an unsorted array.** The decision “left or right” rests on the fact that the values to the right are larger. If the prices are not sorted, we may discard the element we are looking for. The array must first be sorted, or we must search sequentially.
- **“One disc more, two moves more.”** A student concludes that there are $2n$ moves. In fact the tower of $n - 1$ discs is moved **twice** each time, so the number of moves almost doubles: $P(n) = 2^n - 1$.
- **“Recursion is always better than a loop.”** Every call takes up space on the call stack. A recursive total of a million prices can overflow the stack, while a loop uses a single variable. We choose recursion when a problem naturally splits, not because it is shorter.

## Povzetek

- A recursive function calls itself on a smaller problem (recursive step) and stops at the base case.
- The waiting calls form the call stack (LIFO); too many calls cause a stack overflow.
- Iteration repeats with a loop; for simple repetition it is more economical.
- Tower of Hanoi: $n - 1$ discs to the spare peg, the largest to the target, $n - 1$ discs to the target; $P(n) = 2^n - 1$ moves.
- Binary search on a sorted array halves the part in which we search; at most $\lceil \log_2(n+1) \rceil$ comparisons.

## Za izpit

You must be able to state:

- the definition of a recursive function and its two components, the base case and the recursive step, with the condition that every call approaches the base case;
- what the call stack is, why calls return by the LIFO rule and when a stack overflow occurs;
- the difference between recursion and iteration (repetition, stopping, memory use) and when to choose which;
- the recursive procedure for the Tower of Hanoi, the relation $P(n) = 2P(n-1) + 1$ with $P(0) = 0$ and the proof by induction that $P(n) = 2^n - 1$;
- recursive binary search with the limits `lo` and `hi`, the condition that the array is sorted, and the bound of $\lceil \log_2(n+1) \rceil$ comparisons, with a justification.

### Task 1

A sorted array `t` has $13$ elements: $3, 7, 11, 15, 19, 24, 30, 37, 41, 48, 52, 60, 67$ (indices $0$ to $12$). Use the function `search` from the explanation. (a) Trace the call `search(t, 20, 0, 12)`: for each call write down `lo`, `hi` and `s`, and say how many comparisons with elements of the array and how many calls of the function are made. (b) How many comparisons does a successful search need on average if each of the $13$ elements is equally likely to be searched for? (c) What is the largest number of comparisons needed for a search in a sorted array with $10^9$ elements?

**Rešitev:**

1. First call: $\mathrm{lo} = 0$, $\mathrm{hi} = 12$, $s = 6$, `t[6]` is $30$. Since $30 > 20$, we search to the left: $\mathrm{hi} = 5$.
2. Second call: $\mathrm{lo} = 0$, $\mathrm{hi} = 5$, $s = 2$ ($5$ divided by $2$ is $2$, we discard the remainder), `t[2]` is $11$. Since $11 < 20$, we search to the right: $\mathrm{lo} = 3$.
3. Third call: $\mathrm{lo} = 3$, $\mathrm{hi} = 5$, $s = 4$, `t[4]` is $19 < 20$: $\mathrm{lo} = 5$.
4. Fourth call: $\mathrm{lo} = 5$, $\mathrm{hi} = 5$, $s = 5$, `t[5]` is $24 > 20$: $\mathrm{hi} = 4$.
5. Fifth call: $\mathrm{lo} = 5 > \mathrm{hi} = 4$, the base case, the function returns $-1$. There were $5$ calls and $4$ comparisons with elements of the array; there can be at most $\lceil \log_2 14 \rceil = 4$, because $2^3 = 8 < 14 \le 2^4 = 16$. While the last call is running, all $5$ calls are on the call stack.
6. For the average, count how many elements we find with how many comparisons. With one comparison we find the middle (index $6$). With two, the middles of both halves (indices $2$ and $9$). With three, the middles of the four quarters (indices $0$, $4$, $7$, $11$). The remaining $13 - 1 - 2 - 4 = 6$ elements (indices $1$, $3$, $5$, $8$, $10$, $12$) are found with four.
7. Comparisons altogether: $1 \cdot 1 + 2 \cdot 2 + 4 \cdot 3 + 6 \cdot 4 = 41$. Average: $\frac{41}{13} \approx 3.15$.
8. For $n = 10^9$ we look for the smallest $k$ for which $2^k \ge 10^9 + 1$. Since $2^{29} = 536\,870\,912 < 10^9 + 1$ and $2^{30} = 1\,073\,741\,824 \ge 10^9 + 1$, we have $k = 30$.
9. Answer: (a) $5$ calls and $4$ comparisons, the function returns $-1$; (b) approximately $3.15$ comparisons on average, only slightly fewer than in the worst case ($4$); (c) at most $30$ comparisons.

### Task 2

The recursive function `hanoi(n, a, b, c)` moves $n$ discs from peg `a` to peg `c` with the spare peg `b`: if $n = 0$, it returns immediately; otherwise it calls `hanoi(n - 1, a, c, b)`, moves a disc from `a` to `c` and calls `hanoi(n - 1, b, a, c)`. (a) Derive the relation for the number of moves $P(n)$ and prove the closed form by induction. (b) Derive how many calls of the function $K(n)$ are made (include the calls with $n = 0$), and calculate $P(10)$, $K(10)$ and the largest number of calls that are on the call stack at the same time. (c) How many years would it take to move $64$ discs at one move per second (a year has $365.25$ days)?

**Rešitev:**

1. A call with $n = 0$ makes no moves: $P(0) = 0$. A call with $n \ge 1$ makes the moves of the first inner call, one move of its own and the moves of the second inner call: $P(n) = P(n-1) + 1 + P(n-1) = 2P(n-1) + 1$.
2. Claim: $P(n) = 2^n - 1$. Base case: $P(0) = 0 = 2^0 - 1$. Induction step: if $P(n-1) = 2^{n-1} - 1$ holds, then $P(n) = 2(2^{n-1} - 1) + 1 = 2^n - 2 + 1 = 2^n - 1$.
3. Calls: a call with $n = 0$ is just one, $K(0) = 1$. A call with $n \ge 1$ counts itself and both inner calls with all of theirs: $K(n) = 2K(n-1) + 1$.
4. Closed form: the sequence $K(n) + 1$ doubles at every step, because $K(n) + 1 = 2(K(n-1) + 1)$, and it starts with $K(0) + 1 = 2$. So $K(n) + 1 = 2^{n+1}$, that is, $K(n) = 2^{n+1} - 1$.
5. For $n = 10$: $P(10) = 2^{10} - 1 = 1023$ moves and $K(10) = 2^{11} - 1 = 2047$ calls.
6. There is only one chain of waiting calls on the stack at a time, with $n = 10, 9, \ldots, 1, 0$. That is at most $11$ calls. The number of calls grows exponentially, while the depth of the stack grows only linearly ($n + 1$).
7. For $64$ discs: $P(64) = 2^{64} - 1 \approx 1.845 \cdot 10^{19}$ moves, so that many seconds. A year has $365.25 \cdot 86\,400 = 31\,557\,600\ \mathrm{s}$, so the time is $\frac{1.845 \cdot 10^{19}}{3.156 \cdot 10^{7}} \approx 5.85 \cdot 10^{11}$ years.
8. Answer: $P(n) = 2^n - 1$, $K(n) = 2^{n+1} - 1$; for $10$ discs there are $1023$ moves, $2047$ calls and at most $11$ calls on the stack; $64$ discs would take approximately $585$ billion years.

### Task 3

State precisely which two conditions a recursive function must satisfy to be certain to stop. Then justify whether a version of the function `search` in which the call `search(t, x, s + 1, hi)` is replaced by the call `search(t, x, s, hi)` stops on the array $2, 5$ when searching for $x = 5$. Finally, write binary search with a loop and compare the memory use of the two versions.

**Rešitev:**

1. First condition: the function has a base case in which it returns an answer without a new call. Second condition: every recursive call gets a strictly smaller problem, so that after finitely many calls it reaches the base case.
2. In the correct function `search` the size of the problem is the number of elements between `lo` and `hi`, that is, $\mathrm{hi} - \mathrm{lo} + 1$. The calls with $s + 1$ and $s - 1$ exclude the middle, so this size decreases by at least $1$ at every call. When it falls to $0$, $\mathrm{lo} > \mathrm{hi}$ and the base case is reached.
3. The incorrect version on the array $2, 5$: $\mathrm{lo} = 0$, $\mathrm{hi} = 1$, $s = 0$ ($1$ divided by $2$ is $0$), `t[0]` is $2 < 5$. The call `search(t, 5, 0, 1)` has the same limits as before.
4. The problem has not become smaller, so the same call is repeated. The second condition is not satisfied; the function does not stop by itself, and the program ends with a stack overflow. So the base case alone is not enough.
5. The version with a loop:

```text
search_with_loop(t, x):
    lo = 0
    hi = length(t) - 1
    while lo <= hi:
        s = (lo + hi) // 2
        if t[s] == x: return s
        if t[s] < x: lo = s + 1
        otherwise: hi = s - 1
    return -1
```

6. The loop makes the same comparisons as the recursion, because `lo` and `hi` change in the same way. But it uses only three variables (`lo`, `hi`, `s`), regardless of $n$.
7. The recursive version has at most $\lceil \log_2(n+1) \rceil + 1$ calls on the stack (as many as there are comparisons, plus the last call with $\mathrm{lo} > \mathrm{hi}$). For a million elements this is $21$ calls, which is no threat to the stack. It is different for the recursive function `total`, where the depth is $n + 1$.
8. Conclusion: the version with `s` instead of `s + 1` does not stop; binary search with a loop is equally fast and uses a constant amount of memory, while the recursive one uses memory proportional to $\log_2 n$.

## Drugače: Z analogijo

Recursion is like a Russian doll. You open the large doll and find an identical one in it, only smaller. You open that one too and find an even smaller one. The smallest one does not open: this is the base case. When you have found it, you close the dolls in reverse order, from the smallest to the largest. This is also how calls return: the last one opened is the first to be closed.

A Russian doll without the smallest, solid doll would go on opening forever. This is recursion without a base case.

## Drugače: Uporaba v stroki

**Finding the change to blame.** A developer knows that the program worked a month ago but does not work today. In between there are $1000$ saved changes to the code. The tool `git bisect` tests the middle change; the developer answers “works” or “does not work” and half of the history drops out. In this way the change to blame is found after approximately $10$ tests instead of $1000$. This is binary search through a sorted history. A database searches a sorted index in the same way.

**Walking through folders.** A backup program processes a folder by copying the files, and for every subfolder it calls itself. The base case is a folder without subfolders. The depth of the calls is equal to the depth of the nesting of folders, usually less than $20$, so recursion is safe here. A compiler processes nested brackets in an expression in the same way.

**The limit of the stack.** By default Python allows about $1000$ nested calls, while Java limits calls by the size of the thread's stack (often about $1$ MB) and reports `StackOverflowError` when it is exceeded. So in practice we process long lists with a loop and save recursion for problems with a small depth.

## Drugače: Bolj natančno

**The formula for the Tower of Hanoi.** We claim that $P(n) = 2^n - 1$ for every $n \ge 0$. Proof by induction:

- Base case: $P(0) = 0 = 2^0 - 1$.
- Induction step: if $P(n-1) = 2^{n-1} - 1$ holds, then $P(n) = 2(2^{n-1} - 1) + 1 = 2^n - 1$.

It cannot be done in fewer moves: before the largest disc moves, all $n - 1$ smaller ones must lie on the third peg, and after the move they have to be moved onto it. Each of the two parts requires at least $P(n-1)$ moves.

**The bound for binary search.** If the middle of a part with $m$ elements is not the element we are looking for, at most $\lfloor m/2 \rfloor$ elements remain. From $m \le 2^k - 1$ it follows that $\lfloor m/2 \rfloor \le 2^{k-1} - 1$. So an array with $n \le 2^k - 1$ elements has been searched after at most $k$ comparisons; the smallest such $k$ is $\lceil \log_2(n+1) \rceil$.

## Preveri se

? Three of the items listed are part of every correct recursive function. Which is the odd one out?
- a base case that returns an answer without a call
~ Without a base case the calls never stop, so it is essential.
- a call of the same function
~ Calling itself is exactly what makes a function recursive.
- a call on a smaller problem
~ If the problem does not get smaller, the function never reaches the base case.
+ a global counter that counts the calls
> Recursion does not need a counter of calls. What is essential is a base case and calling itself on a smaller problem.

? How many moves do you need for the Tower of Hanoi with $6$ discs?
- $12$
~ This is $2n$. The tower with one disc fewer is moved twice, so the number of moves almost doubles each time.
- $64$
~ This is $2^6$. The rule is $2^n - 1$, because for $0$ discs we need $0$ moves, not $1$.
+ $63$
- $36$
~ This is $n^2$. The table $1, 3, 7, 15$ shows that the number of moves does not grow quadratically.
> $P(6) = 2 \cdot 31 + 1 = 63 = 2^6 - 1$.

? A student deleted the line with the base case from the function `total`. What is the consequence?
- The function returns $0$, because the receipt is empty at the end.
~ $0$ is returned precisely by the base case, which is no longer there. Without it the function tries to split even an empty receipt further.
+ The calls do not start to return; the program ends with an error, because there is no first element or the call stack runs out.
- The compiler turns the recursion into a loop by itself and returns the correct total.
~ The compiler does not know when it would be right to stop; the programmer must write the base case.
> The base case is the only place where the calls start to return. Without it more and more of them are created.

? In the price list $2, 5, 8, 12, 16, 23, 38, 56$ (indices $0$ to $7$) a student uses binary search to look for $38$. Step 1: $\mathrm{lo} = 0$, $\mathrm{hi} = 7$, $s = 3$, price $12$. Step 2: since $12 < 38$, sets $\mathrm{hi} = 2$. Step 3: searches between the indices $0$ and $2$ and reports that $38$ is not in the price list. Which step is wrong?
- Step 1
~ With integer division the middle between $0$ and $7$ is indeed index $3$.
+ Step 2
- Step 3
~ Step 3 is only a consequence: in the part from $0$ to $2$ there really is no price $38$. The mistake was made earlier.
> Since $12 < 38$, the wanted price is **to the right** of the middle, so $\mathrm{lo} = 4$. The student discarded the wrong half.

? A shop assistant has a printed price list of $1000$ items sorted by price. Which way of looking for an item with a given price needs the fewest looks in the worst case?
- Going through it from the first line onwards.
~ In the worst case this looks at all $1000$ lines.
- Opening it at random places.
~ Opening at random does not exclude either half, so there is no guaranteed bound.
+ Looking at the middle, then at the middle of the half in which the item must be, and so on.
> Each look halves the part of the price list, so at most $10$ looks are enough, because $2^{10} = 1024 \geq 1001$.

:::simboli
n | number of discs | | – | in binary search, number of elements of the array
P | number of moves for a tower with n discs | P(n) = 2P(n-1) + 1 | – | P(n) = 2ⁿ − 1
s | index of the middle of a part of the array | s = \left\lfloor \frac{\mathrm{lo} + \mathrm{hi}}{2} \right\rfloor | – | integer division of the sum by 2
\mathrm{lo} | lower limit (index) of a part of the array | | –
\mathrm{hi} | upper limit (index) of a part of the array | | –
k | number of comparisons | | – | the smallest k with 2ᵏ ≥ n + 1
:::
