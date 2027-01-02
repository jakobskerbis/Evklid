---
izvirnik: 2a3085a66792
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Imagine two scenes. In the first, the scorekeeper of a basketball game adds up the players' points after every quarter to know at the end who was the top scorer. In the second, your friend keeps the table of an online league in a game: a team gets $3$ points for every win and $1$ for a draw, and after every round the table has to be put in order again.

On the face of it they have nothing in common. In fact both do the same thing: they **apply one rule to every row**, while the numbers keep changing. When one result changes, all the sums and all the points would have to be calculated again.

A spreadsheet (e.g. Excel, LibreOffice Calc or Google Sheets) does this for you. You write the rule once, and the program applies it everywhere and recalculates by itself after every change. You will work in the same way with measurements in the laboratory or in the field.

## Razlaga

**1. A tempting wrong idea.** The first thought is often: “A spreadsheet is just a prettier table. I'll work out the sum on a calculator and type it in.” A slightly better version is to type `=18+22+15+25`. The program does indeed show $80$. The trouble appears later: the referee corrects the record, and the player scored $17$ points in the third game, not $15$. The cell with the sum still shows $80$, because it contains a number, not a link to the data.

**2. Cell and reference.** A spreadsheet is a grid of **cells**. The columns are labelled with letters ($A$, $B$, $C$ …), the rows with numbers. The address of a cell is the letter of the column and the number of the row, for example `B3`. If you write the address of another cell in a formula, that is a **reference**: the formula does not contain a number but “go and look at what is in `B3`”.

A **formula** always starts with an equals sign. Without it the program treats the content as text. The table below shows what is written in the cells and what you see on the screen:

| Cell | Written | On the screen |
|---|---|---|
| `B2` … `B5` | `18`, `22`, `15`, `25` | the same numbers |
| `B6` | `=18+22+15+25` | $80$ |
| `B7` | `=B2+B3+B4+B5` | $80$ |
| `B8` | `B2+B3+B4+B5` | the text `B2+B3+B4+B5` |

:::premisli
In cell `B4` you correct $15$ to $17$. What will cells `B6`, `B7` and `B8` show now?
---
`B6` still $80$, because it contains only numbers. `B7` shows $82$, because the reference reads `B4` again. `B8` stays text, since without an equals sign it is not a formula.
:::

**3. Functions and ranges.** For $30$ games a sum of references would be too long. That is why a spreadsheet has **functions**: ready-made calculations to which you pass data in brackets. The notation `B2:B5` is a **range**: all the cells from `B2` to `B5`. The most common functions:

- `SUM(B2:B5)` adds the values,
- `AVERAGE(B2:B5)` calculates the mean,
- `MIN(…)` and `MAX(…)` find the smallest and the largest value,
- `COUNT(…)` counts the cells containing numbers,
- `IF(condition; if_true; if_false)` chooses between two outcomes, e.g. `=IF(B2>=20;"good";"worse")`.

In Slovenian settings the decimal separator is a comma, so the arguments are separated by a semicolon. In Slovenian some programs also translate the names of the functions; the meaning stays the same.

Be careful with empty cells. `AVERAGE` and `COUNT` skip empty cells but take a zero into account. A game in which the player did not play should be left empty. If you type $0$, you lower the player's average, as if they had played and not scored at all.

**4. Copying formulas: the relative reference.** The league table has the teams in column $A$, the wins in $B$ and the draws in $C$. In `D2` you type `=3*B2+C2`. When you drag the formula down, you get `=3*B3+C3` in `D3` and `=3*B4+C4` in `D4`. The reference moved together with the cell. We call such a reference **relative**: it does not mean “cell `B2`” but “the cell in column $B$ in my row”.

A second tempting idea: “I'll put the number of points for a win in its own cell `F1` so that I can change it.” Clever, except that `=F1*B2+C2`, copied down, becomes `=F2*B3+C3`. Cell `F2` is empty and counts as $0$, so all the teams except the first lose their points for wins.

**5. The absolute reference.** The sign <code>&#36;</code> locks a reference. <code>&#36;F&#36;1</code> stays <code>&#36;F&#36;1</code> wherever you copy the formula. <code>&#36;F1</code> locks only the column, <code>F&#36;1</code> only the row; we call these two **mixed references**. The correct formula in `D2` is therefore <code>=&#36;F&#36;1&#42;B2+C2</code>.

:::premisli
You copy the formula <code>=&#36;F&#36;1&#42;B2+C2</code> from `D2` to `D5`. What will `D5` contain? Why does one part change and the other not?
---
<code>=&#36;F&#36;1&#42;B5+C5</code>. The references `B2` and `C2` are relative, so they move three rows down. <code>&#36;F&#36;1</code> is an absolute reference and stays as it is.
:::

**6. Charts.** You draw a chart from a selected range, and it is linked to the data: when you correct a result, the column or point moves by itself. Choose the type of chart by the question, not by its looks:

| Question | Type of chart | Example from sport |
|---|---|---|
| Who has more? | column chart | points of the teams in the table |
| How does it change over time? | line chart | a player's points by round |
| What part of the whole? | pie chart | shares of wins, draws and losses |
| Are two quantities related? | scatter (XY) chart | a player's height and rebounds |

A line between two points suggests that something was changing in between. That is why it belongs with time, not between two teams.

## Rešeni primeri

### Example 1: a scorer's total and average

In four games a basketball player scored $18$, $22$, $15$ and $25$ points. The numbers are in cells `B2` to `B5`. Which formula do you type in `B6` for the total number of points and which in `B7` for the average? What do they show?

**Podatki:** `B2` $= 18$, `B3` $= 22$, `B4` $= 15$, `B5` $= 25$ (points per game)
**Iščemo:** the formulas in `B6` and `B7` and their values

:::formula
`=SUM(B2:B5)` and `=AVERAGE(B2:B5)`; mean $= \dfrac{\text{sum}}{\text{number of data values}}$
:::

**Rešitev:**

1. The range is the four cells from `B2` to `B5`, so we pass `B2:B5` to the functions; this way every correction will be taken into account.
2. Sum: $18 + 22 + 15 + 25 = 80$.
3. Average: the sum divided by the number of games, $80 / 4 = 20$.
4. Answer: in `B6` we type `=SUM(B2:B5)`, it shows $80$ points; in `B7` we type `=AVERAGE(B2:B5)`, it shows $20$ points per game.

### Example 2: a league table by copying

The table has three teams. Olimpija, in row $2$, has eight wins and no draws; Maribor, in row $3$, six wins and five draws; Celje, in row $4$, five wins and six draws. `F1` contains the number of points for a win, $3$. In `D2` we type a formula and copy it down to `D4`. What does `D4` contain and how many points does each team have?

**Podatki:** `B2` $= 8$, `C2` $= 0$; `B3` $= 6$, `C3` $= 5$; `B4` $= 5$, `C4` $= 6$; `F1` $= 3$; a draw brings $1$ point
**Iščemo:** the formula in `D4` and the points of all three teams

:::formula
`D2`: <code>=&#36;F&#36;1&#42;B2+C2</code>, then copying down (points $= 3 \cdot$ wins $+$ draws)
:::

**Rešitev:**

1. `F1` has to stay the same for all the teams, so we lock it as <code>&#36;F&#36;1</code>; the wins and draws are in a different place in each row, so `B2` and `C2` are relative.
2. When copying to `D4` the relative references move two rows: <code>=&#36;F&#36;1&#42;B4+C4</code>.
3. Olimpija: $3 \cdot 8 + 0 = 24$.
4. Maribor: $3 \cdot 6 + 5 = 23$.
5. Celje: $3 \cdot 5 + 6 = 21$.
6. Answer: `D4` contains <code>=&#36;F&#36;1&#42;B4+C4</code>; Olimpija has $24$, Maribor $23$ and Celje $21$ points.

### Example 3: the league changes its rules

The management of the league from Example 2 is considering having a win bring only $2$ points. How many cells in the table do you have to change? Which team would then be in the lead?

**Podatki:** wins and draws as in Example 2 (Olimpija $8$ and $0$, Maribor $6$ and $5$, Celje $5$ and $6$); new value of a win $2$ points; the formulas in `D2:D4` are <code>=&#36;F&#36;1&#42;B…+C…</code>
**Iščemo:** the number of cells we change and the new leader

:::formula
points $=$ (value of a win) $\cdot$ wins $+$ draws; the value of a win is in `F1`
:::

**Rešitev:**

1. All three formulas read the value of a win from the same cell `F1`, so we change only that one: we type $2$.
2. Olimpija: $2 \cdot 8 + 0 = 16$.
3. Maribor: $2 \cdot 6 + 5 = 17$.
4. Celje: $2 \cdot 5 + 6 = 16$.
5. Compare: $17$ is the most, Olimpija and Celje are level on $16$.
6. Answer: we change a single cell (`F1`); under the new rules Maribor would lead with $17$ points. A team with more draws gains when a win is worth less.

If the value of a win were written separately in each formula (`=3*B2+C2`), you would have to correct all three, and in a real league twenty or more.

### Example 4: your turn

A player made $33$ out of $40$ free throws. The throws made are in `B2`, all the throws in `C2`. What is the player's success rate as a percentage?

**Podatki:** `B2` $= 33$ (throws made), `C2` $= 40$ (all throws)
**Iščemo:** the formula in `D2` and the fraction of throws made as a percentage

:::formula
`=B2/C2`, we format the cell as a percentage (fraction $\cdot 100\,\%$)
:::

**Rešitev:**

1. A fraction is the part divided by the whole: throws made divided by all throws, so `=B2/C2`.
2. The references should be relative so that you can copy the formula for all the players in the team.
3. Calculate the fraction and write it as a percentage, then check:

:::premisli
What does `D2` show and how much is this as a percentage?
---
$33 / 40 = 0.825$, formatted as a percentage $82.5\,\%$.
:::

## Pogoste napake

- **Numbers instead of references.** `=18+22+15+25` gives the right result only as long as the data do not change. The faulty thought is “the result is the same, so it doesn't matter”. A formula should always read cells (`=SUM(B2:B5)`) so that it recalculates after a correction.
- **Copying without <code>&#36;</code>.** Anyone who puts the value of a win in `F1` and writes `=F1*B2+C2` expects `F1` not to move. When copied, it moves to `F2`, `F3` …, which are empty, so the teams are left with only their draws. Lock a cell that is shared by all rows: <code>&#36;F&#36;1</code>.
- **A zero instead of an empty cell.** “Nothing” and “empty” seem to be the same. For `AVERAGE` they are not: a zero counts as a data value and lowers the mean, an empty cell is skipped. Do not enter a game that did not take place as $0$.
- **A forgotten equals sign.** Without `=` at the start the program stores the content as text and calculates nothing. A formula always starts with `=`.
- **Choosing a chart by its looks.** A line chart for the points of the teams in a table is wrong, because a line between teams suggests a development that is not there. Choose a column chart for comparing categories and a line chart for change over time.

## Povzetek

- A cell has an address made of the letter of the column and the number of the row (`B3`); a formula starts with `=`.
- A reference in a formula reads the content of a cell, so the result recalculates by itself when the data change.
- Functions work on ranges (`B2:B5`): `SUM`, `AVERAGE`, `MIN`, `MAX`, `COUNT`, `IF`; in Slovenian settings the arguments are separated by `;`.
- `AVERAGE` and `COUNT` skip empty cells but count a zero.
- A relative reference (`B2`) moves when copied, an absolute one (<code>&#36;F&#36;1</code>) stays; <code>&#36;F1</code> and <code>F&#36;1</code> are mixed.
- Write a constant shared by all rows in its own cell and point to it with an absolute reference.
- The type of chart follows the question: column for comparison, line for time, pie for parts of a whole, scatter for the relation between two quantities.

## Za izpit

You should be able to state:
- what a cell, a cell address, a reference, a range and a formula are, and why a formula with references recalculates by itself when the data change;
- the difference between a relative, an absolute and the two mixed references, and what happens to each when it is copied to another row and another column;
- what `SUM`, `AVERAGE`, `MIN`, `MAX`, `COUNT` and `IF` calculate and how `AVERAGE` and `COUNT` treat an empty cell and a zero;
- why we write a constant shared by all rows in its own cell and point to it with an absolute reference;
- which type of chart you choose for comparing categories, change over time, parts of a whole and the relation between two quantities, with a justification.

### Task 1

In a fertiliser trial `A2:A4` contain the areas of three plots: $20$, $35$ and $50\,\mathrm{m^2}$. `B1:D1` contain the nitrogen doses: $4$, $8$ and $12\,\mathrm{g/m^2}$. `F1` contains the fraction of nitrogen in the fertiliser, $0.27$. In the range `B2:D4` we want the mass of fertiliser in kilograms for each plot at each dose. (a) Write a formula for `B2` that you can copy into the whole range `B2:D4` without corrections, and justify every <code>&#36;</code> sign. (b) What does `D4` contain after copying and what does the cell show? (c) What would `D4` contain and what would the cell show if you typed `=A2*B1/F1/1000` in `B2`? (d) What does `=SUM(B2:D4)` show?

**Rešitev:**

1. The mass of nitrogen in grams is the area times the dose. The mass of fertiliser is the mass of nitrogen divided by the fraction of nitrogen; to get kilograms we also divide by $1000$.
2. The area is always in column $A$, but the row changes, so we lock only the column: <code>&#36;A2</code>. The dose is always in row $1$, but the column changes, so we lock only the row: <code>B&#36;1</code>. The fraction is a single cell for all, so we lock both: <code>&#36;F&#36;1</code>.
3. Formula in `B2`: <code>=&#36;A2&#42;B&#36;1/&#36;F&#36;1/1000</code>. It shows $\frac{20 \cdot 4}{0.27 \cdot 1000} \approx 0.296$ kilograms.
4. `D4` is two columns to the right and two rows down. Only the unlocked parts move: <code>=&#36;A4&#42;D&#36;1/&#36;F&#36;1/1000</code>.
5. Value in `D4`: $\frac{50 \cdot 12}{0.27 \cdot 1000} \approx 2.222$ kilograms.
6. Without the <code>&#36;</code> signs all the references move: `=A2*B1/F1/1000` becomes the formula `=C4*D3/H3/1000` in `D4`. Cell `H3` is empty and counts as $0$ in the calculation, so the program reports a division by zero error (`#DIV/0!`). `C4` and `D3` are no longer the area and the dose either, but the neighbouring results.
7. The sum of all nine cells: the areas give $20 + 35 + 50 = 105$, the doses $4 + 8 + 12 = 24$, so the sum is $\frac{105 \cdot 24}{0.27 \cdot 1000} \approx 9.33$ kilograms.
8. Answer: (a) <code>=&#36;A2&#42;B&#36;1/&#36;F&#36;1/1000</code>; (b) <code>=&#36;A4&#42;D&#36;1/&#36;F&#36;1/1000</code>, it shows approximately $2.22\,\mathrm{kg}$; (c) `=C4*D3/H3/1000`, it shows the error `#DIV/0!`; (d) approximately $9.33\,\mathrm{kg}$ of fertiliser.

### Task 2

State precisely what relative, absolute and the two mixed references are. For each of the references `B2`, <code>&#36;B&#36;2</code>, <code>&#36;B2</code> and <code>B&#36;2</code> justify what results when you copy the formula from cell `D2` to cell `F5`.

**Rešitev:**

1. A relative reference (`B2`) means a position relative to the cell with the formula: “two columns to the left, same row”. When copied it moves by as many columns and rows as the formula does.
2. An absolute reference (<code>&#36;B&#36;2</code>) always means the same cell; the <code>&#36;</code> sign before the letter locks the column, before the number the row.
3. A mixed reference locks only one of them: <code>&#36;B2</code> the column, <code>B&#36;2</code> the row. The unlocked part moves as in a relative reference.
4. From `D2` to `F5` the move is $2$ columns to the right ($D \to F$) and $5 - 2 = 3$ rows down.
5. `B2` becomes `D5`: column $B$ moves by two to $D$, row $2$ by three to $5$.
6. <code>&#36;B&#36;2</code> stays <code>&#36;B&#36;2</code>, because both the column and the row are locked.
7. <code>&#36;B2</code> becomes <code>&#36;B5</code>: the column stays, the row moves.
8. <code>B&#36;2</code> becomes <code>D&#36;2</code>: the column moves, the row stays.
9. Conclusion: the <code>&#36;</code> sign does not change the value that the formula calculates in the original cell; it only determines what happens on copying.

### Task 3

`B2:B7` contain the germination rates of six seed samples as percentages: $92$, $88$, an empty cell (the sample was destroyed), $0$ (no seed germinated), $95$ and $85$. (a) What do `=COUNT(B2:B7)` and `=AVERAGE(B2:B7)` show? (b) What would the mean be if you typed $0$ in the empty cell, and what if you deleted the zero in `B5`? Justify which way of recording is correct. (c) `C2` contains `=IF(B2>=80;"adequate";"not adequate")`, copied down to `C7`. What does `C4` show and why is this misleading?

**Rešitev:**

1. `COUNT` counts the cells with numbers: a zero is a number, an empty cell is not. There are $5$ numbers.
2. Sum: $92 + 88 + 0 + 95 + 85 = 360$.
3. `AVERAGE` divides by the number of data values, not by the number of cells: $360 / 5 = 72$.
4. With a zero in the empty cell there would be $6$ data values: $360 / 6 = 60$.
5. Without the zero in `B5` there would be $4$ data values left: $360 / 4 = 90$.
6. The original way of recording is correct. A destroyed sample is not a measurement, so it stays empty. A sample in which nothing germinated is a measurement with the value $0$ and must stay in the mean.
7. `C4` contains the formula `=IF(B4>=80;"adequate";"not adequate")`. In the comparison the empty cell `B4` counts as $0$, the condition is not met, so `C4` shows “not adequate”.
8. This is misleading because the sample was not measured at all, yet in column $C$ it looks the same as a sample with a germination rate of $0\,\%$.
9. Answer: (a) `COUNT` shows $5$, `AVERAGE` $72$; (b) $60$ and $90$ respectively, the correct value is $72$; (c) “not adequate”, although there is no measurement.

## Drugače: Kot zgodba

Tjaša coaches a youth volleyball team. In her first season she kept the statistics in a notebook: after every match she added up the points on a calculator and wrote down the total. When after three weeks the referee corrected the record of one match, she had to recalculate half the notebook.

The next season she opened a spreadsheet. She entered the points in column $B$ and `=SUM(B2:B21)` in the bottom cell. When a correction came, she changed one number and the sum corrected itself.

Then she wanted the average of each player. She wrote the formula for the first row and dragged it down; each row got its own formula because the references moved. When she wanted to add a bonus for the player of the match, she wrote it in `H1`. The first player got the bonus, but none of the others did. She quickly found out that on copying `H1` had changed to `H2`, `H3` … She added two dollar signs, <code>&#36;H&#36;1</code>, and everything worked.

For a meeting with the parents she drew a line chart of points by match, which updates itself after every correction.

## Drugače: Korak za korakom s številkami

The procedure for a league table that you will be able to change:

1. Enter the data: teams in $A$, wins in $B$, draws in $C$, from row $2$ onwards.
2. Write the constant separately: `F1` $= 3$ (points for a win).
3. In `D2` type <code>=&#36;F&#36;1&#42;B2+C2</code>. For Olimpija: $3 \cdot 8 + 0 = 24$.
4. Drag the formula down to the last team. Check one copy: `D3` must contain <code>=&#36;F&#36;1&#42;B3+C3</code>, result $3 \cdot 6 + 5 = 23$.
5. Add a summary: `=MAX(D2:D4)` shows $24$, and `=AVERAGE(D2:D4)` shows $(24 + 23 + 21) / 3 = 68 / 3 \approx 22.7$.
6. Select `A1:A4`, then, holding down the Ctrl key, also `D1:D4`, and insert a column chart.
7. Test: type $2$ in `F1`. The points change to $16$, $17$ and $16$, the columns in the chart adjust, and `MAX` shows $17$.

## Preveri se

? Cell `D2` contains the formula `=3*B2+C2`. What does `B2` mean in this formula?
- The number $2$ from column $B$.
~ `B2` is not a number but an address. The formula takes whatever is in cell `B2` (e.g. $8$ wins).
+ A relative reference: the formula reads the value from column $B$ in the same row, and it moves when copied.
- An absolute reference, which stays the same wherever you copy the formula.
~ An absolute reference has two dollar signs, <code>&#36;B&#36;2</code>. Without them the reference moves when copied.
> `B2` is a relative reference. In `D3` it changes to `B3`, so each team gets the points from its own row.

? `B2:B5` contain the values $4$, $0$, an empty cell and $8$. In what order, from smallest to largest, are the results of `MIN`, `COUNT`, `AVERAGE` and `MAX` on this range?
- `MIN` < `AVERAGE` < `COUNT` < `MAX`
~ This would be so if the empty cell counted as zero (mean $3$, count $4$). Both functions skip empty cells.
+ `MIN` < `COUNT` < `AVERAGE` < `MAX`
- `COUNT` < `MIN` < `AVERAGE` < `MAX`
~ This would be so if the zero were skipped like an empty cell (`COUNT` $2$, `MIN` $4$, `AVERAGE` $6$). A zero is a data value, so `MIN` equals $0$ and `COUNT` counts it.
> `MIN` $= 0$, `COUNT` $= 3$ (the zero counts, the empty cell does not), `AVERAGE` $= 12 / 3 = 4$, `MAX` $= 8$.

? `D2` contains `=F1*B2+C2`, where `F1` holds the number of points for a win. What happens when you copy the formula to `D3`?
- Everything works, because `F1` is just one cell and the program does not move it.
~ The program does not know that `F1` is special. Without <code>&#36;</code> it moves like any relative reference.
+ `D3` becomes `=F2*B3+C3`; `F2` is empty, so the team gets only the points for draws.
- The program reports an error because `F2` is empty.
~ An empty cell counts as $0$ in a calculation, so there is no error message. This is exactly what makes this mistake treacherous: the result looks like a proper number.
> The relative reference `F1` moves to `F2`. Correction: <code>=&#36;F&#36;1&#42;B2+C2</code>.

? A player made $27$ out of $36$ shots. `B2` contains $27$, `C2` $36$, `D2` `=B2/C2`, formatted as a percentage. What does `D2` show?
- $133\,\%$
~ This is $36 / 27$: a division the wrong way round. A fraction is the part divided by the whole.
- $9\,\%$
~ This is the difference $36 - 27$ written as a percentage. You get the fraction by dividing.
+ $75\,\%$
> $27 / 36 = 0.75$, which is $75\,\%$.

? `F1` contains $3$, `D2` contains <code>=&#36;F&#36;1&#42;B2+C2</code>. A team has $9$ wins in `B2` and $4$ draws in `C2`. How many points does `D2` show?
- $16$
~ This is $3 + 9 + 4$: the points for a win have been added, not multiplied by the wins.
- $39$
~ This is $3 \cdot (9 + 4)$: the draws have been multiplied by $3$ as well. A draw brings only $1$ point.
+ $31$
> $3 \cdot 9 + 4 = 31$.

:::simboli
A, B, C | columns of a spreadsheet | | | the address of a cell is the letter of the column and the number of the row, e.g. B3
\text{sum} | sum of all the data values | | | in a spreadsheet =SUM(B2:B5)
\text{number of data values} | how many data values we average | | | the mean is sum : number of data values
:::
