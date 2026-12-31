---
izvirnik: 9dc8be769917
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a tape measure and measure the length of the same board, shelf or table five times. Each time, reposition the tape and read the length to the nearest millimetre. Better still: let each of five classmates measure it once. One group got the following (in cm):

$120.3$; $120.1$; $120.4$; $119.8$; $120.4$

How long a board should you cut for the shelf? With five numbers you can manage by hand, but with a hundred measurements or a list of materials for a garden shed you no longer can, at least not reliably. A **spreadsheet** (e.g. LibreOffice Calc, Excel or Google Sheets) does it for you: you enter data and **formulas** into cells, and the formulas recalculate themselves whenever the data change; from the same columns you draw a **chart**, and in one line you get **basic statistics**.

## Razlaga

**1. Cells and addresses.** The columns of a spreadsheet are labelled with letters and the rows with numbers, so every cell has an **address**: `B3` is the cell in column B and row 3. We write a rectangular range with a colon: `B2:B6` means the cells from `B2` to `B6`. You can enter a number (with a decimal comma, `3,5`), text or a formula into a cell.

**2. A formula starts with an equals sign.** If you enter `=B2*C2`, the spreadsheet does not store the text but the product of the values in the cells `B2` and `C2`, and displays it. Such an address in a formula is called a **reference**. When you change `B2`, the result changes immediately.

**3. Notice the pattern when copying.** We are making a list of materials for a raised garden bed. In column E we want the price of each item: length times number of pieces times price per metre. We enter `=B2*C2*D2` into `E2`, then copy the cell downwards (we drag the handle in the corner of the cell). Look at what the spreadsheet has written into the cells below:

| Cell | Formula after copying | What it means |
|---|---|---|
| `E2` | `=B2*C2*D2` | three neighbours to the left, same row |
| `E3` | `=B3*C3*D3` | three neighbours to the left, same row |
| `E4` | `=B4*C4*D4` | three neighbours to the left, same row |

On moving one row down, every number in the references increased by $1$. The last column reveals why: the formula does not remember “the cell `B2`”, but “the cell three columns to the left of me, in my row”.

:::premisli
You copy the formula `=B2*C2*D2` from `E2` one cell to the right, into `F2`. What will be in `F2`? Predict it from the pattern.
---
`=C2*D2*E2`. On moving one column to the right, every letter moves on by one, while the row numbers stay, because the row has not changed.
:::

This is the rule of the **relative reference**: when copied, the reference moves by as many rows and columns as the formula moves. So you write one formula once and stretch it over a hundred rows.

**4. When a reference must not move.** For all the items we also want to add VAT, which is in a single cell, `H1` ($22\,\%$, entered as `22%` or `0,22`). If we write `=E2*(1+H1)` in `F2` and copy it down, `F3` gets the formula `=E3*(1+H2)`. The cell `H2` is empty, an empty cell counts as $0$, and the result is the price without VAT. There is no error message, only a wrong number.

We lock a reference with the character <code>&#36;</code>: <code>&#36;H&#36;1</code> is an **absolute reference**, which stays <code>&#36;H&#36;1</code> when copied. The correct formula is <code>=E2*(1+&#36;H&#36;1)</code>. The dollar sign can also lock just one part: in <code>&#36;A2</code> the column is locked and the row moves; in <code>B&#36;1</code> the row is locked and the column moves. This is a **mixed reference**.

A mixed reference comes in handy for a price table. `A2:A4` contains board lengths ($1$; $1.5$; $2$ m), and `B1:D1` contains the prices per metre for three types of wood ($3.50$; $5.20$; $8.90$ €/m). We enter <code>=&#36;A2*B&#36;1</code> into `B2` and copy the formula over `B2:D4`. Every cell takes the length from *its own row* in column A and the price from *its own column* in row 1. For example, `C3` will contain <code>=&#36;A3*C&#36;1</code>, that is $1.5 \cdot 5.2 = 7.8$ euros.

**5. Functions for statistics.** A formula can use built-in **functions**, which accept a range. We separate arguments with a semicolon (`;`), because the comma is reserved for decimals. For the board measurements in `B2:B6`:

| Formula | What it calculates | Result |
|---|---|---|
| `=AVERAGE(B2:B6)` | **mean**: the sum divided by the number of data | $120.2$ |
| `=MEDIAN(B2:B6)` | **median**: the middle value in order of size | $120.3$ |
| `=STDEV.S(B2:B6)` | **standard deviation**: the typical distance from the mean | $\approx 0.25$ |

Besides these, `SUM` (sum), `COUNT` (number of numerical cells), `MIN` and `MAX` are also useful. In the Slovenian version of the program the function names may be translated; the meaning is the same.

The standard deviation of $0.25\,\text{cm}$ tells us that the measurements typically differ from the mean by approximately $2.5\,\text{mm}$. For a shelf this is precise enough.

:::premisli
A sixth classmate made a mistake and read $102.4\,\text{cm}$ (the tape slipped). What happens to the mean and what to the median when you add this measurement? Predict which changes more.
---
The mean falls to approximately $117.2\,\text{cm}$, because a single extreme value pulls the sum down. The median is now the mean of the two middle values, $120.1$ and $120.3$, that is $120.2\,\text{cm}$, and hardly moves.
:::

**6. Charts.** You draw a chart by selecting the columns with the data and choosing a chart type. As when drawing graphs of functions by hand, you plot pairs $(x, y)$, except that $x$ and $y$ are in two columns: $0$ in `A2`, `=A2+0,5` in `A3` and `=A2^2` in `B2`, with both formulas stretched downwards, give a table for $y = x^2$.

The choice of chart type matters:

- **Scatter (XY) chart**: both axes are numerical, and distances on the $x$ axis are proportional to the values. For measurements where $x$ is a number (load, time, length).
- **Column chart**: the $x$ axis shows categories with equal spacing (types of wood, items of material). For comparing quantities.
- **Pie chart**: parts of a whole (what part of the total price is the wood).

Example: we load a shelf and measure how far it bends in the middle (the deflection).

| Load [kg] | Deflection [mm] |
|---|---|
| 0 | 0 |
| 5 | 1.2 |
| 10 | 2.4 |
| 15 | 3.6 |
| 20 | 4.9 |

On a scatter chart the points lie almost on a line through the origin: every $5\,\text{kg}$ adds approximately $1.2\,\text{mm}$. Every chart should have axis titles with units.

## Rešeni primeri

### Example 1 (easier): a formula and copying

For a garden bed you need $4$ boards of $2\,\text{m}$ each at a price of $3.50$ €/m and $8$ battens of $0.6\,\text{m}$ each at a price of $1.25$ €/m. The data for the boards are in row 2, those for the battens in row 3: length in B, number of pieces in C, price per metre in D. You enter `=B2*C2*D2` into `E2` and copy the formula into `E3`. What is in `E3`, and how much does everything cost altogether?

**Podatki:** boards: $B2 = 2\,\text{m}$, $C2 = 4$, $D2 = 3.50$ €/m; battens: $B3 = 0.6\,\text{m}$, $C3 = 8$, $D3 = 1.25$ €/m; formula in `E2`: `=B2*C2*D2`
**Iščemo:** the formula in `E3`, the values of `E2` and `E3`, and the total price

:::formula
price of item $=$ length $\cdot$ pieces $\cdot$ price per metre; relative references increase by $1$ when copied one row down.
:::

**Rešitev:**

1. `E2`: $2 \cdot 4 \cdot 3.5 = 28$ €.
2. Copying one row down moves all the references: `E3` contains `=B3*C3*D3`.
3. `E3`: $0.6 \cdot 8 \cdot 1.25 = 6$ €.
4. Altogether, with `=SUM(E2:E3)`: $28 + 6 = 34$ euros.
5. Answer: `E3` contains `=B3*C3*D3`, and the material costs €$34$ (without VAT).

### Example 2: an absolute reference for VAT

Add $22\,\%$ VAT, which is entered in `H1`, to the prices from Example 1. Write a formula for `F2` that you can copy into `F3`, and calculate both prices with VAT. What would you get in `F3` if you wrote `=E2*(1+H1)` in `F2`?

**Podatki:** $E2 = 28$ €, $E3 = 6$ €, $H1 = 22\,\% = 0.22$, the cell `H2` is empty
**Iščemo:** the correct formula in `F2`, the values of `F2` and `F3`, the wrong value of `F3`

:::formula
price with VAT $=$ price $\cdot (1 + \text{VAT})$; we lock the reference to a fixed cell: <code>&#36;H&#36;1</code>.
:::

**Rešitev:**

1. The VAT is in the same cell for all rows, so the reference to it must stay in place: `F2` = <code>=E2*(1+&#36;H&#36;1)</code>.
2. `F2`: $28 \cdot 1.22 = 34.16$ €.
3. After copying, `F3` contains the formula <code>=E3*(1+&#36;H&#36;1)</code>: $6 \cdot 1.22 = 7.32$ euros.
4. Without the dollar signs `F3` would get `=E3*(1+H2)`. The empty `H2` counts as $0$: $6 \cdot (1 + 0) = 6$ euros. The error is silent.
5. Answer: the formula <code>=E2*(1+&#36;H&#36;1)</code> gives €$34.16$ and €$7.32$, altogether €$41.48$; with a relative reference `F3` would show an incorrect €$6$.

### Example 3 (harder): which value is the right one

Six classmates measured the length of a board: $120.3$; $120.1$; $120.4$; $119.8$; $120.4$; $102.4$ cm (in `B2:B7`). Calculate `=AVERAGE(B2:B7)` and `=MEDIAN(B2:B7)`. Which value do you use to cut the board for the shelf, and why?

**Podatki:** six measurements in `B2:B7`: $120.3$; $120.1$; $120.4$; $119.8$; $120.4$; $102.4$ cm
**Iščemo:** the mean, the median and the decision

:::formula
mean $\bar{x} = \dfrac{x_1 + \dots + x_n}{n}$; for even $n$ the median is the mean of the two middle values in order of size.
:::

**Rešitev:**

1. Sum: $120.3 + 120.1 + 120.4 + 119.8 + 120.4 + 102.4 = 703.4$.
2. Mean: $\dfrac{703.4}{6} \approx 117.23$ cm.
3. In order of size: $102.4$; $119.8$; $120.1$; $120.3$; $120.4$; $120.4$. The middle values are the third and the fourth.
4. Median: $\dfrac{120.1 + 120.3}{2} = 120.2$ cm.
5. The mean is more than $2.5\,\text{cm}$ shorter than each of the five good measurements; a board that short would be useless. The cause is one obviously wrong measurement, to which the mean gives the same weight as to the others.
6. Answer: the mean is $117.2$ cm, the median $120.2$ cm. You cut according to the median or, better still, you check the wrong measurement and exclude it; the mean of the remaining five is also $120.2$ cm.

### Example 4: your turn

For the edge of a terrace you need $18\,\text{m}$ of battens. Battens are sold only whole, $2.5\,\text{m}$ long, at a price of $3.50$ €/m. The function `=ROUNDUP(x;0)` rounds the number $x$ up to a whole number. How many battens do you buy and how much do you pay?

**Podatki:** required length $18\,\text{m}$, length of a batten $2.5\,\text{m}$, price $3.50$ €/m, whole battens only
**Iščemo:** the number of battens and the price

:::formula
number of battens $=$ `=ROUNDUP(18/2,5;0)`; price $=$ number of battens $\cdot\ 2.5\,\text{m} \cdot 3.50$ €/m
:::

**Rešitev:**

1. $\dfrac{18}{2.5} = 7.2$ battens. Seven battens are not enough, and you cannot buy part of a batten.
2. So we round up, not according to the usual rounding rules.
3. Finish it yourself, then check:

:::premisli
How many battens do you buy and how much do you pay?
---
`ROUNDUP` gives $8$ battens. Price: $8 \cdot 2.5 \cdot 3.5 = 70$ euros. Ordinary rounding would give $7$ battens, which measure only $17.5\,\text{m}$.
:::

## Pogoste napake

- **A relative reference to a fixed cell.** Thought: “The formula in the first row is correct, so all of them will be correct.” When copied, `H1` moves to `H2`, `H3` …, which are empty, and the result is silently wrong. Fix: lock fixed cells with <code>&#36;H&#36;1</code> and check one copied formula.
- **Entering the result instead of the formula.** Thought: “I calculated $28$ on the calculator, I'll just enter the number.” When you change the price or the number of pieces, $28$ is not updated. Fix: always write a formula with references into the cell, and enter numbers only into the data cells.
- **A decimal point.** Thought: “I write as in programming, `3.5`.” With Slovenian settings the spreadsheet reads `3.5` as text or even as a date (3 May), and the formula calculates incorrectly with it or reports an error. Fix: a decimal comma in the data, a semicolon between function arguments.
- **The mean regardless of the data.** Thought: “The mean is always the best value.” One extreme value can shift it a lot, but the median hardly at all. Fix: calculate both; if they differ considerably, look for the wrong measurement.
- **A column chart for a numerical $x$ axis.** Thought: “A chart is a chart.” A column chart places all $x$ values at equal spacing, even $5$, $10$ and $40$ kg, so the shape of the relationship disappears. Fix: for a pair of numerical quantities choose a scatter (XY) chart.

## Povzetek

- A cell has an address (`B3`), and we write a range with a colon (`B2:B6`). A formula starts with `=`.
- When copied, a relative reference (`B2`) moves together with the formula; an absolute one (<code>&#36;H&#36;1</code>) stays; a mixed one (<code>&#36;A2</code>, <code>B&#36;1</code>) locks only the column or only the row.
- Statistics: `AVERAGE` (mean), `MEDIAN` (median), `STDEV.S` (standard deviation), `SUM`, `COUNT`, `MIN`, `MAX`. We separate arguments with a semicolon.
- The median is insensitive to individual extreme values, the mean is not.
- A scatter (XY) chart for two numerical quantities, a column chart for categories, a pie chart for parts of a whole. Axes with titles and units.
- A decimal comma in the data; enter formulas into cells, not calculated numbers.

## Za izpit

You should be able to state:
- what a cell address, a range and a reference are, and that a formula starts with `=`;
- the rule of the relative reference when copying, and the difference between a relative, an absolute and a mixed reference;
- the definitions of the mean, the median (for odd and even $n$) and the sample standard deviation with its formula;
- why `STDEV.S` divides by $n - 1$ and when you use `STDEV.P`;
- why the median is insensitive to individual extreme values and the mean is not;
- which chart type you choose for two numerical quantities, for categories and for parts of a whole.

### Task 1

Eight students used a stopwatch to measure the period of the same pendulum (in s): $2.04$; $1.98$; $2.01$; $2.07$; $1.95$; $2.02$; $1.99$; $2.10$. The measurements are in `B2:B9`. (a) Calculate what `=AVERAGE(B2:B9)`, `=MEDIAN(B2:B9)` and `=STDEV.S(B2:B9)` return. (b) A ninth student stopped the stopwatch too late and entered $2.90\,\text{s}$ into `B10`. Calculate the same three values for `B2:B10`. (c) Which value changed the least and which the most? What do you report as the result of the measurement?

**Rešitev:**

1. The sum of the eight measurements: $2.04 + 1.98 + 2.01 + 2.07 + 1.95 + 2.02 + 1.99 + 2.10 = 16.16$. Mean: $\dfrac{16.16}{8} = 2.02\,\text{s}$.
2. In order of size: $1.95$; $1.98$; $1.99$; $2.01$; $2.02$; $2.04$; $2.07$; $2.10$. For even $n$ we take the fourth and fifth values: the median is $\dfrac{2.01 + 2.02}{2} = 2.015\,\text{s}$.
3. Deviations from the mean (in the order of the measurements): $0.02$; $-0.04$; $-0.01$; $0.05$; $-0.07$; $0$; $-0.03$; $0.08$. Their sum is $0$, which confirms the mean.
4. The sum of the squared deviations: $0.0004 + 0.0016 + 0.0001 + 0.0025 + 0.0049 + 0 + 0.0009 + 0.0064 = 0.0168$.
5. Standard deviation: $s = \sqrt{\dfrac{0.0168}{7}} = \sqrt{0.0024} \approx 0.049\,\text{s}$.
6. With the ninth measurement the sum is $16.16 + 2.90 = 19.06$ and the mean $\dfrac{19.06}{9} \approx 2.118\,\text{s}$.
7. With nine values the middle one is in fifth place in order of size. The new measurement is the largest, so the fifth value is $2.02$: the median is $2.02\,\text{s}$.
8. The sum of the squared deviations from the new mean is approximately $0.7052$; most of it comes from the ninth measurement, $(2.90 - 2.118)^2 \approx 0.612$. Standard deviation: $s = \sqrt{\dfrac{0.7052}{8}} \approx 0.297\,\text{s}$.
9. Comparison: the median changed by $2.02 - 2.015 = 0.005\,\text{s}$, the mean by $2.118 - 2.02 = 0.098\,\text{s}$ (two of the previous standard deviations), while the standard deviation increased approximately sixfold, $\dfrac{0.297}{0.049} \approx 6.1$.
10. Answer: (a) $2.02\,\text{s}$; $2.015\,\text{s}$ and $\approx 0.049\,\text{s}$; (b) $\approx 2.118\,\text{s}$; $2.02\,\text{s}$ and $\approx 0.297\,\text{s}$; (c) the median changes the least, the standard deviation the most. The large difference between the mean and the median warns of a wrong measurement: you check it, exclude it and report $2.02\,\text{s}$ with a standard deviation of $0.05\,\text{s}$.

### Task 2

`A2:A5` contains quantities ($2$; $5$; $10$; $20$ pieces), `B1:D1` contains prices per piece ($3.50$; $5.20$; $8.90$ €), and `G1` contains a discount of $15\,\%$. The cells `H1:I1` and `G2:I5` are empty. You enter <code>=&#36;A2*B&#36;1*(1-&#36;G&#36;1)</code> into `B2` and copy the formula over `B2:D5`. (a) Which formula is in `D4` and what is its value? (b) A classmate entered <code>=&#36;A2*B&#36;1*(1-G1)</code> into `B2`. Which formula is in `D4` after copying, what is its value, and in which cells of the range `B2:D5` is the result correct? (c) Justify whether the reference <code>G&#36;1</code> would be enough for copying only downwards, into `B3:B5`.

**Rešitev:**

1. From `B2` to `D4` the formula moves $2$ columns to the right and $2$ rows down. Only the part of a reference that has no <code>&#36;</code> in front of it moves.
2. In <code>&#36;A2</code> the column is locked and the row moves: <code>&#36;A4</code>. In <code>B&#36;1</code> the row is locked and the column moves: <code>D&#36;1</code>. <code>&#36;G&#36;1</code> stays.
3. (a) `D4` contains <code>=&#36;A4*D&#36;1*(1-&#36;G&#36;1)</code>. Value: $10 \cdot 8.9 \cdot (1 - 0.15) = 75.65$ euros.
4. (b) The relative reference `G1` moves by $2$ columns and $2$ rows, to `I3`. `D4` contains <code>=&#36;A4*D&#36;1*(1-I3)</code>.
5. The cell `I3` is empty and counts as $0$: $10 \cdot 8.9 \cdot (1 - 0) = 89$ euros. This is the price without the discount, too high by $89 - 75.65 = 13.35$ euros. The spreadsheet does not report an error.
6. The reference points to `G1` only in the cell `B2`. In all the other cells of the range it moves to one of the empty cells `G2:I5` or `H1:I1`, so only the result in `B2` is correct, that is $1$ of $3 \cdot 4 = 12$ cells.
7. (c) When copying downwards only the row number changes, so <code>G&#36;1</code> is enough: `B5` contains <code>=&#36;A5*B&#36;1*(1-G&#36;1)</code>, $20 \cdot 3.5 \cdot 0.85 = 59.5$ euros. When copying to the right, `G` would move to `H`, so the whole table needs <code>&#36;G&#36;1</code>.
8. Answer: (a) <code>=&#36;A4*D&#36;1*(1-&#36;G&#36;1)</code>, €$75.65$; (b) <code>=&#36;A4*D&#36;1*(1-I3)</code>, €$89$, only the cell `B2` is correct; (c) yes, for copying only downwards a locked row is enough.

### Task 3

Prove that the sum of the deviations of the data from their mean equals $0$. Use this to justify why `STDEV.S` divides by $n - 1$ and not by $n$. When do you use `STDEV.P`, and what value does it return for the five board measurements from the Explanation?

**Rešitev:**

1. By definition $\bar{x} = \dfrac{x_1 + \dots + x_n}{n}$, so $\sum_{i=1}^{n} x_i = n\bar{x}$.
2. The sum of the deviations: $\sum_{i=1}^{n}(x_i - \bar{x}) = \sum_{i=1}^{n} x_i - n\bar{x} = n\bar{x} - n\bar{x} = 0$.
3. So the deviations are tied by one equation: if you know $n - 1$ of them, the last one is determined. Only $n - 1$ deviations are free.
4. For any number $a$ we have $\sum_i (x_i - a)^2 = \sum_i (x_i - \bar{x})^2 + n(\bar{x} - a)^2$, because the cross term $2(\bar{x} - a)\sum_i (x_i - \bar{x})$ vanishes by step 2. The sum of the squared deviations is therefore smallest exactly at $a = \bar{x}$.
5. The true population mean is unknown and generally differs from $\bar{x}$. The sum of the squared deviations from $\bar{x}$ is therefore less than or equal to the sum of the squared deviations from the true mean: if we divided by $n$, we would on average underestimate the spread.
6. Dividing by $n - 1$ corrects this exactly: the expected value of $s^2$ is the variance of the population. So you use `STDEV.S` for a sample (several measurements of the same quantity).
7. `STDEV.P` divides by $n$ and applies when the data are the whole population, not just a sample. For the five board measurements the sum of the squared deviations is $0.26$: `STDEV.P` returns $\sqrt{\dfrac{0.26}{5}} \approx 0.228\,\text{cm}$, and `STDEV.S` returns $\sqrt{\dfrac{0.26}{4}} \approx 0.255\,\text{cm}$.
8. Conclusion: the sum of the deviations is $0$, so $n - 1$ deviations are free; `STDEV.S` divides by $n - 1$, `STDEV.P` by $n$, and for the same data the latter returns a smaller value.

## Drugače: Korak za korakom s številkami

What does the spreadsheet do for `=AVERAGE(B2:B6)` and `=STDEV.S(B2:B6)` with the five board measurements? You can do it all yourself too, in three auxiliary columns.

| $x$ [cm] | $x - \bar{x}$ | $(x - \bar{x})^2$ |
|---|---|---|
| $120.3$ | $0.1$ | $0.01$ |
| $120.1$ | $-0.1$ | $0.01$ |
| $120.4$ | $0.2$ | $0.04$ |
| $119.8$ | $-0.4$ | $0.16$ |
| $120.4$ | $0.2$ | $0.04$ |

1. The sum is $601$, the mean $\bar{x} = \dfrac{601}{5} = 120.2$ cm (`=SUM(B2:B6)/COUNT(B2:B6)`).
2. The deviations from the mean (the second column, <code>=B2-&#36;E&#36;1</code>, where `E1` contains the mean) have the sum $0$, so they alone do not show you the spread.
3. The squared deviations are all positive; their sum is $0.01 + 0.01 + 0.04 + 0.16 + 0.04 = 0.26$.
4. We divide the sum by $n - 1 = 4$: $\dfrac{0.26}{4} = 0.065$.
5. Square root: $\sqrt{0.065} \approx 0.255$ cm. This is what `STDEV.S` calculates.
6. Median: we put the measurements in order, $119.8$; $120.1$; $120.3$; $120.4$; $120.4$; the middle one is the third, $120.3$ cm.

The second step uses the absolute reference <code>&#36;E&#36;1</code>, because all the deviations are measured from the same mean.

## Drugače: Kot zgodba

Tina was planning a garden bed for the weekend. She entered boards, battens, screws and angle brackets into a spreadsheet, with the length, number of pieces and price in each row. In the first row she wrote the formula for the price of the item and dragged it down. All ten prices appeared at once. When she saw in the shop that battens were more expensive, she corrected just one cell and the total price updated itself.

Then she entered the VAT into `H1` and added a column with prices including VAT. The first row was correct, but the grand total seemed too small to her. She clicked on the second item and saw `=E3*(1+H2)`. The formula had diligently “followed” its row and was looking for the VAT in an empty cell. Tina added two dollar signs, <code>&#36;H&#36;1</code>, dragged the formula again, and the total rose to the correct value.

When shopping, she and her brother measured the space for the garden bed five times. Once her brother read $10\,\text{cm}$ too little. The mean shrank, but the median stayed almost the same; that is how they noticed the mistake at all. To finish, she drew a column chart of the costs: the tallest column was the boards.

## Drugače: Bolj natančno

For data $x_1, \dots, x_n$ with mean $\bar{x}$, the **sample standard deviation** is

$$s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}.$$

This is what `STDEV.S` (formerly `STDEV`) calculates; `STDEV.P` divides by $n$ and applies when we have the whole population, not just a sample.

Why $n - 1$? Since $\sum_i (x_i - \bar{x}) = 0$, only $n - 1$ deviations are free. Moreover, $\bar{x}$ is closer to the data than the true (unknown) mean, so the sum of the squared deviations from $\bar{x}$ is on average too small. Dividing by $n - 1$ corrects this exactly: the expected value of $s^2$ is the variance of the population.

## Preveri se

? You load a shelf with $0$, $5$, $10$, $20$ and $40\,\text{kg}$ and each time measure the deflection in mm. Which chart correctly shows how the deflection depends on the load?
- A column chart with the loads as categories.
~ A column chart places $5$, $10$, $20$ and $40$ at equal spacing, so the shape of the relationship is distorted.
+ A scatter (XY) chart with the load on the $x$ axis and the deflection on the $y$ axis.
- A pie chart of the deflections.
~ A pie chart shows parts of a whole. Deflections at different loads are not parts of one whole.
> Both quantities are numbers, so you need a chart on which distances on the $x$ axis are proportional to the values: a scatter (XY) chart.

? Measurements: $48.2$; $48.5$; $47.9$; $48.4$; $61.0$ cm. Estimate without a calculator: approximately how large is the mean?
- Approximately $48.4$ cm.
~ This is the median, the middle value in order of size. The mean also takes $61.0$ into account, which pulls it up.
+ Approximately $50.8$ cm.
- Approximately $54.5$ cm.
~ This is the midpoint between the smallest and the largest value. The mean gives all five values the same weight.
> Four values are around $48$, the fifth is larger by approximately $13$. One fifth of this, approximately $2.6$, is added to $48$: approximately $50.6$ cm, which is closest to $50.8$. Exactly: $\dfrac{254}{5} = 50.8$ cm.

? Why is there a <code>&#36;</code> before the letter and the number of the cell `H1` in the formula <code>=E2*(1+&#36;H&#36;1)</code>?
- So that the result is displayed in euros.
~ The currency display is the format of the cell, not part of the reference.
- So that the spreadsheet knows that `H1` contains a percentage.
~ The percentage is stored in `H1` as the number $0.22$ regardless of the dollar signs.
+ So that the reference does not move when the formula is copied into other rows and all rows take the VAT from `H1`.
- So that the spreadsheet calculates the reference before the multiplication.
~ The order of calculation is determined by brackets and operator precedence, not by the character <code>&#36;</code>.
> Without <code>&#36;</code>, copying downwards would move `H1` to `H2`, `H3` …, which are empty and count as $0$.

? The mean of five measurements is $120.2$ cm. Four of the measurements are $120.3$; $120.1$; $120.4$; $119.8$ cm. What is the fifth?
- $120.2$ cm
~ You think that the missing value must equal the mean. That holds only if the mean of the first four is already $120.2$.
- $120.15$ cm
~ This is the mean of the four known measurements, not the missing measurement.
+ $120.4$ cm
> The sum of all five is $5 \cdot 120.2 = 601$. The four known ones give $480.6$, so the fifth is $601 - 480.6 = 120.4$ cm.

? In a price table the board lengths are in column A and the prices per metre in row 1. `B2` contains <code>=&#36;A2*B&#36;1</code>. You copy the formula into `C3`. What is in `C3`?
- <code>=&#36;A2*B&#36;1</code>
~ You think that <code>&#36;</code> locks the whole reference. It locks only the part it stands in front of.
- `=A3*C2`
~ The dollar signs have not disappeared: column A and row 1 stay locked.
+ <code>=&#36;A3*C&#36;1</code>
- <code>=&#36;B3*C&#36;1</code>
~ Column A is locked with <code>&#36;</code> in front of the letter, so it does not move to B.
> The formula moves by one row and one column. In <code>&#36;A2</code> only the row moves (to <code>&#36;A3</code>), in <code>B&#36;1</code> only the column (to <code>C&#36;1</code>). This way every cell takes the length from its own row and the price from its own column.

:::simboli
s | sample standard deviation | s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2} | | in the unit of the data; s² is the variance
\bar{x} | arithmetic mean (average) | \bar{x} = \frac{x_1 + \dots + x_n}{n}
x | data value (value in a cell) | | | x₁, …, xₙ all the data
n | number of data
i | index of the data value
:::
