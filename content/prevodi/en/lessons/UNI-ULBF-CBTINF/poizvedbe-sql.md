---
izvirnik: 60d7b9f9d2e2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

For a raised bed in the garden you buy $8$ spruce boards at €$6.50$ each, a box of screws for €$8.90$ and $3\,\mathrm{m^2}$ of geotextile at €$1.20$. How much do you pay? In a spreadsheet you would write three rows and use `SUM`: $8 \cdot 6.50 + 8.90 + 3 \cdot 1.20 = 64.50$ euros.

A joinery workshop, however, keeps thousands of items and hundreds of projects, with the prices in one table and the consumption in another. In a spreadsheet the question “how much does the material for each project cost?” would require a lot of manual copying. In a relational database you write it in the language **SQL** (Structured Query Language), and the database calculates the answer itself.

## Razlaga

The workshop has two **tables**. A row is a **record**, a column an **attribute**. The column `id` is the **primary key**: every material has a different `id`. We write the names of tables and columns without letters with diacritics (in Slovenian, for example, `kolicina`, not `količina`).

The table `material`:

| id | name | unit | price |
|---|---|---|---|
| 1 | board | piece | 6.50 |
| 2 | batten | piece | 2.40 |
| 3 | screws | box | 8.90 |
| 4 | stain | L | 14.00 |
| 5 | geotextile | m² | 1.20 |

The table `consumption` (how much of what goes into each project):

| project | material_id | quantity |
|---|---|---|
| bed | 1 | 8 |
| bed | 3 | 1 |
| bed | 5 | 3 |
| shed | 1 | 40 |
| shed | 2 | 24 |
| shed | 3 | 4 |
| shed | 4 | 3 |

The column `material_id` is a **foreign key**: it points to `id` in the table `material`. The row “bed, 3, 1” therefore means one box of screws.

**Block 1: SELECT and FROM.** A query is a question to the database. `FROM` says which table we read from, and `SELECT` which columns we want.

```sql
SELECT name, price FROM material;
```

The result is again a table, with five rows and two columns; `SELECT *` returns all the columns. A query does not change the data.

*Preveri:* how many rows and columns does `SELECT unit FROM material;` return? *(Five rows, one column.)*

**Block 2: WHERE.** With `WHERE` we keep only the rows that satisfy a condition. The database checks the condition for each row separately, like `IF` in every row of a spreadsheet.

```sql
SELECT name FROM material
WHERE price > 5 AND unit = 'piece';
```

The comparisons are `=`, `<>` (not equal), `<`, `>`, `<=`, `>=`; we combine conditions with `AND`, `OR` and `NOT`. We write text in single quotation marks (`'piece'`), and numbers without them and with a decimal **point** (`6.50`), as in most programming languages.

*Preveri:* which names does the query above return? *(Only `board`: the screws and the stain cost more than €5 but do not have the unit `piece`.)*

**Block 3: calculated columns and ORDER BY.** In `SELECT` you can calculate with columns and give the result a name with `AS`. `ORDER BY` sorts the rows, `DESC` from the largest downwards.

```sql
SELECT project, quantity * 2 AS doubled
FROM consumption ORDER BY quantity DESC;
```

*Preveri:* which row comes first in the result? *(The shed with $40$ boards, `doubled` is $80$.)*

**Block 4: JOIN.** The table `consumption` contains neither the name nor the price, only `material_id`. To find out the price, we **join** the rows of the two tables:

```sql
SELECT consumption.project, material.name, consumption.quantity, material.price
FROM consumption JOIN material ON consumption.material_id = material.id;
```

`ON` says which rows belong together: those where `material_id` is equal to `id`. Each of the seven rows of the table `consumption` gets exactly one row from the table `material` beside it. The first three rows of the result:

| project | name | quantity | price |
|---|---|---|---|
| bed | board | 8 | 6.50 |
| bed | screws | 1 | 8.90 |
| bed | geotextile | 3 | 1.20 |

Since there are two tables in the query, we put the name of the table and a dot before the name of the column (`consumption.project`), so that the database knows where the column comes from. It is shorter with an alias: after `FROM consumption AS c JOIN material AS m` we simply write `c.project` and `m.price`.

:::premisli
What would you get if you listed the tables without a condition, `FROM consumption, material`? How many rows would there be?
---
Every row of the table `consumption` would be joined with every row of the table `material`, including the wrong materials: $7 \cdot 5 = 35$ rows. Out of these $35$ pairs the `ON` condition keeps only the $7$ correct ones.
:::

**Block 5: grouping.** You know the aggregate functions from spreadsheets: `SUM`, `COUNT`, `AVG`, `MIN`, `MAX`. Without any additions they squeeze all the rows into a single one:

```sql
SELECT SUM(quantity) FROM consumption;
```

The result is one row with the value $83$. Often, however, we want a sum **for each group**. `GROUP BY project` divides the rows into groups with the same project; for each group one row of the result is produced.

```sql
SELECT project, SUM(quantity) AS pieces
FROM consumption GROUP BY project;
```

You get bed $12$ and shed $71$. `HAVING` then keeps only the groups that satisfy a condition; e.g. `HAVING SUM(quantity) > 20` leaves only the shed.

*Preveri:* what does `SELECT project, MAX(quantity) FROM consumption GROUP BY project;` return? *(Two rows: bed $8$, shed $40$.)*

:::premisli
Why can we not write `WHERE SUM(quantity) > 20` but need `HAVING`?
---
`WHERE` checks individual rows, before the database has sorted them into groups. At that point the sum of a group does not exist yet. `HAVING` comes into play after the grouping and checks whole groups.
:::

The order of the parts in a query is always the same: `SELECT … FROM … JOIN … ON … WHERE … GROUP BY … HAVING … ORDER BY`. You leave out the parts you do not need.

## Rešeni primeri

### Example 1: cheap material (easier)

For a small repair you are looking for material that costs less than €$7$. List the name and the price, from the cheapest upwards.

**Podatki:** the table `material` (columns `id`, `name`, `unit`, `price`) with $5$ rows, prices ($6.50$; $2.40$; $8.90$; $14.00$; $1.20$ €), limit €$7$
**Iščemo:** the query and its result

:::formula
`SELECT columns FROM table WHERE condition ORDER BY column;`
:::

**Rešitev:**

1. The columns are `name` and `price`, the table is `material`.
2. The condition applies to an individual row, so it belongs in `WHERE`: `price < 7`.
3. Query: `SELECT name, price FROM material WHERE price < 7 ORDER BY price;`
4. Going through the rows: board ($6.50$) yes, batten ($2.40$) yes, screws ($8.90$) no, stain ($14.00$) no, geotextile ($1.20$) yes.
5. The order is ascending, because `ORDER BY` without `DESC` sorts from the smallest value.
6. Answer: the result has three rows, geotextile €$1.20$, batten €$2.40$ and board €$6.50$.

### Example 2: the cost of the items for the bed

For each item of the raised bed list the name of the material, the quantity and the cost of the item.

**Podatki:** the tables `material` and `consumption` from the explanation; the link `consumption.material_id = material.id`; project `'bed'`
**Iščemo:** the query and a table with the columns `name`, `quantity`, `cost`

:::formula
`SELECT … FROM table1 AS a JOIN table2 AS b ON a.foreign_key = b.id WHERE condition;`
:::

**Rešitev:**

1. The name and the price are in `material`, the quantity in `consumption`, so we need `JOIN`.
2. The cost is a calculated column: `c.quantity * m.price AS cost`.
3. Query:

```sql
SELECT m.name, c.quantity, c.quantity * m.price AS cost
FROM consumption AS c JOIN material AS m ON c.material_id = m.id
WHERE c.project = 'bed';
```

4. `JOIN` gives $7$ rows, `WHERE` keeps $3$.
5. Costs: board $8 \cdot 6.50 = 52.00$, screws $1 \cdot 8.90 = 8.90$, geotextile $3 \cdot 1.20 = 3.60$.
6. Answer: board, $8$ pieces for €$52.00$, screws, $1$ box for €$8.90$, and geotextile, $3\,\mathrm{m^2}$ for €$3.60$. In total this is €$64.50$, as in the introduction.

### Example 3: expensive projects (harder)

The head of the workshop wants a table with one column for the project and another for the total cost, but only for projects that cost more than €$100$. The result should look like this: `shed | 395.20`. Write the query.

**Podatki:** the tables `material` and `consumption`; limit €$100$; desired columns `project`, `total`
**Iščemo:** a query that returns exactly this result

:::formula
`SELECT group, SUM(expression) AS name FROM … JOIN … ON … GROUP BY group HAVING condition_on_group;`
:::

**Rešitev:**

1. We need the prices for every row of consumption, so first `JOIN` as in Example 2.
2. “For each project” means `GROUP BY c.project`; the total cost is `SUM(c.quantity * m.price)`.
3. The condition “more than €100” applies to a group, not to a row, so it goes in `HAVING`.
4. Query:

```sql
SELECT c.project, SUM(c.quantity * m.price) AS total
FROM consumption AS c JOIN material AS m ON c.material_id = m.id
GROUP BY c.project
HAVING SUM(c.quantity * m.price) > 100;
```

5. We check by calculation. Bed: $52 + 8.9 + 3.6 = 64.5$, so `HAVING` excludes it.
6. Shed: $40 \cdot 6.5 = 260$; $24 \cdot 2.4 = 57.6$; $4 \cdot 8.9 = 35.6$; $3 \cdot 14 = 42$.
7. Sum for the shed: $260 + 57.6 + 35.6 + 42 = 395.2$.
8. Answer: the query returns one row, the shed with a total cost of €$395.20$.

### Example 4: your turn

How many boards (the material with `id` $1$) do all the projects use together, and in how many projects do boards appear?

**Podatki:** the table `consumption`; material `material_id = 1`
**Iščemo:** the total quantity of boards and the number of rows with boards

:::formula
`SELECT SUM(quantity), COUNT(*) FROM consumption WHERE material_id = 1;`
:::

**Rešitev:**

1. The condition applies to each row separately, so it is in `WHERE`; `GROUP BY` is not needed because we want one row.
2. `WHERE` keeps the rows “bed, 1, 8” and “shed, 1, 40”.
3. Calculate both values yourself, then check:

:::premisli
What does the query return?
---
One row: `SUM(quantity)` is $8 + 40 = 48$ boards, and `COUNT(*)` is $2$ (two projects).
:::

## Pogoste napake

- **An aggregate in WHERE.** You write `WHERE SUM(quantity) > 20` because “a condition is a condition”. The database reports an error: `WHERE` works with rows before the grouping, when the sum does not exist yet. A condition on a group belongs in `HAVING`.
- **JOIN without the right condition.** You write `ON c.material_id = c.material_id` because the condition is “just a formality”, or you leave `ON` out (MySQL and SQLite allow this, elsewhere it is an error). You get all combinations of rows ($7 \cdot 5 = 35$) and the sums are inflated. Always link the foreign key to the primary key of the other table.
- **A column that is neither in GROUP BY nor in an aggregate.** `SELECT project, name, SUM(...) … GROUP BY project` seems sensible, but the group “shed” has four names and the database does not know which one to print. `SELECT` may contain only columns from `GROUP BY` and aggregates.
- **Text without quotation marks.** The database reads `WHERE project = bed` as a comparison with the *column* `bed`, which does not exist. Write text values in single quotation marks: `'bed'`.

## Povzetek

- `SELECT` chooses columns (including calculated ones, with `AS`), `FROM` the table, `ORDER BY` sorts the result.
- `WHERE` filters individual rows; text in single quotation marks, decimal point.
- `JOIN … ON foreign_key = primary_key` links the rows of two tables; without the right condition you get all combinations.
- `SUM`, `COUNT`, `AVG`, `MIN`, `MAX` with `GROUP BY` give one row per group; `HAVING` filters groups.
- Order: `SELECT`, `FROM`, `JOIN … ON`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`.

## Za izpit

You should be able to state:
- what a record, an attribute, a primary key and a foreign key are and how a foreign key links two tables;
- what each part of a query does (`SELECT`, `FROM`, `JOIN … ON`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`), in what order we write them and in what order the database executes them;
- the difference between `WHERE` and `HAVING` and why an aggregate must not be in `WHERE`;
- that `JOIN` is a selection from a Cartesian product with $N = n_A \cdot n_B$ pairs, and how many rows it returns if every foreign key points to exactly one record;
- which columns may be in `SELECT` together with `GROUP BY` and why;
- the difference between `JOIN` and `LEFT JOIN` and how `NULL` affects comparisons, `COUNT(*)` and `COUNT(column)`.

### Task 1

A variety trial has two tables (the data are made up). The table `variety`:

| id | name | species |
|---|---|---|
| 1 | Reska | wheat |
| 2 | Savinja | wheat |
| 3 | Sandra | barley |
| 4 | Zvezda | wheat |
| 5 | Noni | oats |

The table `measurement` (`area` in $\mathrm{m^2}$, `yield` in $\mathrm{kg}$; `variety_id` is a foreign key):

| plot | variety_id | area | yield |
|---|---|---|---|
| P1 | 1 | 10 | 7.2 |
| P2 | 1 | 10 | 6.8 |
| P3 | 2 | 12 | 9.0 |
| P4 | 2 | 12 | 8.4 |
| P5 | 2 | 10 | 7.5 |
| P6 | 3 | 10 | 5.9 |
| P7 | 3 | 10 | 6.3 |
| P8 | 4 | 10 | 6.1 |

(a) Write a query that, for each wheat variety with at least two plots, lists the name, the number of plots and the yield in tonnes per hectare ($1\,\mathrm{kg/m^2} = 10\,\mathrm{t/ha}$), sorted from the largest yield downwards. (b) Determine the result and say how many rows or groups are left after each step. (c) How many rows does `variety AS v LEFT JOIN measurement AS m ON m.variety_id = v.id` return, and what do `COUNT(*)` and `COUNT(m.yield)` return in the group of the variety Noni?

**Rešitev:**

1. The name and species are in `variety`, the area and yield in `measurement`, so we need `JOIN` with the condition `m.variety_id = v.id`.
2. “Wheat” is a property of an individual row, so it belongs in `WHERE`. “At least two plots” is a property of a group, so it belongs in `HAVING`.
3. The yield of a variety per hectare is the total yield divided by the total area, times $10$. Query:

```sql
SELECT v.name, COUNT(*) AS plots,
       SUM(m.yield) / SUM(m.area) * 10 AS t_per_ha
FROM measurement AS m JOIN variety AS v ON m.variety_id = v.id
WHERE v.species = 'wheat'
GROUP BY v.name
HAVING COUNT(*) >= 2
ORDER BY t_per_ha DESC;
```

4. The Cartesian product has $8 \cdot 5 = 40$ pairs; the `ON` condition keeps $8$ of them, because every measurement points to exactly one variety.
5. `WHERE` excludes barley (P6 and P7): $8 - 2 = 6$ rows are left.
6. `GROUP BY` makes three groups: Reska ($2$ rows), Savinja ($3$), Zvezda ($1$).
7. `HAVING` excludes Zvezda because it has only one plot: $2$ groups are left.
8. Reska: yield $7.2 + 6.8 = 14$, area $10 + 10 = 20$, that is $\frac{14}{20} \cdot 10 = 7$ tonnes per hectare.
9. Savinja: yield $9 + 8.4 + 7.5 = 24.9$, area $12 + 12 + 10 = 34$, that is $\frac{24.9}{34} \cdot 10 \approx 7.32$ tonnes per hectare.
10. We may use the alias `t_per_ha` in `ORDER BY` because `ORDER BY` is executed after `SELECT`. The first row of the result is Savinja ($3$ plots, $7.32$), the second Reska ($2$ plots, $7.00$).
11. `LEFT JOIN` keeps all $8$ matches and adds a row for the variety Noni, which has no measurements: $8 + 1 = 9$ rows. In this row the columns of the table `measurement` are `NULL`.
12. In the group Noni `COUNT(*)` returns $1$ because it counts rows; `COUNT(m.yield)` returns $0$ because it skips `NULL` values.
13. Answer: (b) two rows, Savinja with $3$ plots and approximately $7.32\,\mathrm{t/ha}$, and Reska with $2$ plots and $7.00\,\mathrm{t/ha}$; (c) $9$ rows, `COUNT(*)` is $1$, `COUNT(m.yield)` is $0$.

### Task 2

State precisely the logical order in which the database executes the parts of a query, and use it to justify: (a) why an aggregate must not be in `WHERE`, (b) why you cannot use an alias from `SELECT` in `WHERE` but can use it in `ORDER BY`, (c) why, with `GROUP BY`, `SELECT` must not contain a column that is neither in `GROUP BY` nor in an aggregate.

**Rešitev:**

1. The logical order is: `FROM` and `JOIN … ON`, then `WHERE`, `GROUP BY`, `HAVING`, `SELECT` and finally `ORDER BY`. We write them differently: `SELECT` comes first.
2. (a) `WHERE` is executed before `GROUP BY` and checks each row separately. At that point there are no groups yet, so the sum or the number of rows of a group does not exist. A condition with an aggregate belongs in `HAVING`, which comes into play after the grouping.
3. (b) An alias comes into being only in `SELECT`. `WHERE` is executed earlier, so it does not know the name yet; `ORDER BY` is executed later, so it can use it.
4. (c) After `GROUP BY` each group is one row of the result. A column from `GROUP BY` has a single value in a group, and an aggregate calculates one value from all of them. Any other column may have several different values in a group (the group “shed” has four names), so it is not determined which one to print.
5. Conclusion: all three rules follow from the same fact, that each part of a query receives the table prepared by the parts before it.

### Task 3

Compare the two queries on the table `consumption` from the explanation. Justify whether they return the same result, and calculate the results.

```sql
SELECT project, SUM(quantity) FROM consumption
WHERE quantity > 3 GROUP BY project;

SELECT project, SUM(quantity) FROM consumption
GROUP BY project HAVING SUM(quantity) > 3;
```

**Rešitev:**

1. The first query checks the condition on each row before the grouping. The rows with quantities $1$ and $3$ for the bed and the row with quantity $3$ for the shed drop out.
2. Bed: only the row with $8$ boards is left, the sum is $8$.
3. Shed: $40 + 24 + 4 = 68$.
4. The second query first adds up all the rows: bed $8 + 1 + 3 = 12$, shed $40 + 24 + 4 + 3 = 71$.
5. `HAVING` then checks the groups: $12 > 3$ and $71 > 3$, so both are kept.
6. Answer: they do not return the same result. The first returns bed $8$ and shed $68$, the second bed $12$ and shed $71$. `WHERE` changes which rows go into the sum; `HAVING` does not change the sums, it only selects groups.

## Drugače: Na sliki

The query from Example 3 as work on a table top:

1. **JOIN as a paper clip.** On the left is a pile of `consumption` slips, on the right a pile of `material` slips. For each consumption slip you find the material slip with the same number and clip them together. You get $7$ clipped pairs; four of them are shown below.

:::risba skica
opis: Four clipped pairs of slips. On the left are slips of the table consumption (project, material number, quantity), on the right slips of the table material (number, name, price). A line connects slips with the same material number: bed, 1, 8 with 1, board, 6.50; bed, 3, 1 with 3, screws, 8.90; shed, 2, 24 with 2, batten, 2.40; shed, 4, 3 with 4, stain, 14.00.
območje: 0; 0 .. 20; 10
napis: 4; 9,2 | consumption
napis: 16,1; 9,2 | material
pravokotnik: 0,5; 6,8 .. 7,5; 8,2 | ozadje
pravokotnik: 12,3; 6,8 .. 19,9; 8,2 | ozadje
črta: 7,5; 7,5 -> 12,3; 7,5 | debelo
napis: 4; 7,5 | bed, 1, 8
napis: 16,1; 7,5 | 1, board, 6.50
pravokotnik: 0,5; 4,8 .. 7,5; 6,2 | ozadje
pravokotnik: 12,3; 4,8 .. 19,9; 6,2 | ozadje
črta: 7,5; 5,5 -> 12,3; 5,5 | debelo
napis: 4; 5,5 | bed, 3, 1
napis: 16,1; 5,5 | 3, screws, 8.90
pravokotnik: 0,5; 2,8 .. 7,5; 4,2 | ozadje
pravokotnik: 12,3; 2,8 .. 19,9; 4,2 | ozadje
črta: 7,5; 3,5 -> 12,3; 3,5 | debelo
napis: 4; 3,5 | shed, 2, 24
napis: 16,1; 3,5 | 2, batten, 2.40
pravokotnik: 0,5; 0,8 .. 7,5; 2,2 | ozadje
pravokotnik: 12,3; 0,8 .. 19,9; 2,2 | ozadje
črta: 7,5; 1,5 -> 12,3; 1,5 | debelo
napis: 4; 1,5 | shed, 4, 3
napis: 16,1; 1,5 | 4, stain, 14.00
podnapis: Slips with the same material number are clipped into a pair.
:::

2. **GROUP BY as drawers.** You sort the clipped pairs into two drawers: “bed” ($3$ pairs) and “shed” ($4$ pairs).
3. **An aggregate as a label on a drawer.** For each drawer you calculate one number, the sum of the costs, and write it on the drawer: $64.5$ and $395.2$.
4. **HAVING as a sieve on the drawers.** You keep only the drawer whose label shows more than $100$.

`WHERE` would already act at step 1, on the individual slips, before they are in the drawers.

## Drugače: Bolj natančno

**Logical order.** The database executes the parts in a different order from the one in which we write them: `FROM` and `JOIN`, then `WHERE`, `GROUP BY`, `HAVING`, `SELECT` and finally `ORDER BY`. This is why you cannot yet use an alias from `SELECT` (e.g. `total`) in `WHERE`, but you can use it in `ORDER BY`.

**JOIN as a selection from a Cartesian product.** The Cartesian product of tables $A$ and $B$ contains all pairs of rows. If $A$ has $n_A$ rows and $B$ has $n_B$ rows, the number of pairs is

$$N = n_A \cdot n_B$$

An inner `JOIN` (`INNER JOIN`) keeps those pairs for which the `ON` condition is true. If every row of the table `consumption` points to exactly one existing material, the result has as many rows as `consumption`.

**LEFT JOIN and NULL.** `LEFT JOIN` also keeps rows without a match; the missing columns get `NULL` (no data). The comparison `price = NULL` is never true; we write `price IS NULL`. `SUM`, `AVG` and `COUNT(column)` skip `NULL` values, just as `COUNT` in a spreadsheet skips empty cells; `COUNT(*)`, however, counts all the rows, including those with `NULL`.

## Preveri se

? Which table is the result of the query `SELECT project, COUNT(*) FROM consumption GROUP BY project;`?
- One row with the number $7$.
~ `COUNT(*)` without `GROUP BY` would give this result. With `GROUP BY` you get one row per project.
+ Two rows: bed $3$, shed $4$.
- Seven rows, each with the number $1$.
~ `GROUP BY` merges rows with the same project; no individual rows are left.
- Two rows: bed $12$, shed $71$.
~ These are the sums of the quantities (`SUM(quantity)`). `COUNT(*)` counts rows.
> The rows are divided into two groups; there are $3$ rows for the bed and $4$ for the shed.

? A builders' merchant has a table `material` with $2000$ rows and a table `consumption` with $50\,000$ rows; every row of consumption points to exactly one existing material. Approximately how many rows does `consumption JOIN material ON consumption.material_id = material.id` return?
- About $100$ million.
~ This is the Cartesian product $2000 \cdot 50\,000$, which you get without the `ON` condition.
+ About $50\,000$.
- About $2000$.
~ `JOIN` does not reduce consumption to one record per material; each material can appear in many rows.
- About $52\,000$.
~ `JOIN` does not add the rows together like two piles; it combines them into pairs.
> Every row of consumption gets exactly one partner, so the result has as many rows as `consumption`.

? Why does `SELECT project FROM consumption WHERE SUM(quantity) > 20 GROUP BY project;` report an error?
- Because `SUM` does not exist in SQL, only in spreadsheets.
~ `SUM` is a standard aggregate function in SQL.
- Because `WHERE` has to come after `GROUP BY`.
~ `WHERE` does come before `GROUP BY`; the problem is not the order but what `WHERE` is allowed to check.
+ Because `WHERE` checks individual rows before the grouping, when the sum of a group does not exist yet; `HAVING` is needed.
> Correct: `… GROUP BY project HAVING SUM(quantity) > 20;`

? The result is a table with the columns `project` and `total`: bed $12$, shed $71$. Which query gave it?
- `SELECT project, COUNT(quantity) AS total FROM consumption GROUP BY project;`
~ `COUNT` counts the rows ($3$ and $4$); it does not add the quantities.
- `SELECT SUM(quantity) AS total FROM consumption;`
~ Without `GROUP BY` you get one row with the sum $83$ and without the column `project`.
+ `SELECT project, SUM(quantity) AS total FROM consumption GROUP BY project;`
- `SELECT project, AVG(quantity) AS total FROM consumption GROUP BY project;`
~ `AVG` returns the mean: $4$ for the bed, $17.75$ for the shed.
> Bed: $8 + 1 + 3 = 12$, shed: $40 + 24 + 4 + 3 = 71$.

? A seed bank has a table `sample` with the columns `variety` and `germination`. You want to list the mean germination rate by variety, but only for varieties with more than $3$ samples. Which part of the query excludes the varieties with too few samples?
- `WHERE COUNT(*) > 3`
~ `WHERE` must not contain an aggregate because it acts before the rows are grouped.
- `ORDER BY COUNT(*) > 3`
~ `ORDER BY` only sorts the rows; it excludes none.
+ `HAVING COUNT(*) > 3`
> Query: `SELECT variety, AVG(germination) FROM sample GROUP BY variety HAVING COUNT(*) > 3;` `HAVING` filters groups after the grouping.

:::simboli
N | number of rows of the Cartesian product | N = n_A \cdot n_B | – | all pairs of rows
n_A | number of rows of table $A$ | | – |
n_B | number of rows of table $B$ | | – |
:::
