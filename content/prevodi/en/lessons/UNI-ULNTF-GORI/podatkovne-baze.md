---
izvirnik: addf4863d0bf
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A football league table in a sports app: club, matches played, points. A leaderboard in an online game: every player has a nickname, a level and a clan, and the ranking is refreshed the moment somebody wins.

Seemingly two different things. But behind them is the same idea: the data are stored in **tables**, each row describes one thing (a club, a player), and the tables are linked to each other by numbers. When you tap “sort by points”, the app sends the database a short command and gets a new table back.

You already know spreadsheets. Why is a spreadsheet not enough? A league has thousands of players, several people enter results at the same time, and the same piece of data must not be recorded in three places with different values. This is taken care of by a **database**, and the questions to it are written in the language **SQL**.

## Razlaga

**Two tables instead of one.** Let us take a small league. The first table describes the clubs:

| club_id | name | city |
|---|---|---|
| 1 | Dragons | Ljubljana |
| 2 | Eagles | Maribor |
| 3 | Lynxes | Celje |

The second describes the players and their goals this season:

| player_id | name | club_id | goals |
|---|---|---|---|
| 101 | Ana | 1 | 7 |
| 102 | Blaž | 2 | 12 |
| 103 | Cene | 1 | 3 |
| 104 | Dan | 3 | 9 |
| 105 | Eva | 2 | 5 |
| 106 | Filip | 1 | 10 |

A player's record does not contain the club's city, only the club's number. Imagine an arrow from the `club_id` column in the lower table to the column of the same name in the upper one. Ana has $1$, the arrow points to the Dragons, and the Dragons are from Ljubljana.

:::premisli
Why not simply write the club's name and city next to every player as well? What would go wrong when a club moves?
---
The city would be recorded separately for every player of the club. When the club moved, it would have to be corrected in several rows; if we missed one, the database would claim two different things at once. This way we correct it in one place, in the table of clubs.
:::

**Names of the parts.** In the relational model a table is called a **relation**. A row is a **record** (one thing from the world, e.g. one player). A column is an **attribute** (one property, e.g. goals). Every attribute has a **domain**, which is the set of permitted values: goals are integers from $0$ upwards, a name is text.

**Keys.** A **primary key** is an attribute (or a group of attributes) that uniquely identifies each record. In the table of players this is `player_id`: two players can both be called Ana, but only one has the number $101$. A **foreign key** is an attribute that points to the primary key of another table. `club_id` in the table of players is a foreign key. The database does not allow you to enter a player with a club number that is not in the table of clubs.

One club has many players, but each player has one club. Such a relationship is called **one-to-many** ($1 : N$). The foreign key is always on the “many” side.

**A question to the database: SELECT.** A query in SQL has a standard form:

```sql
SELECT name, goals
FROM Players
WHERE goals > 6
ORDER BY goals DESC;
```

Read it starting from `FROM`. `FROM` chooses the table. `WHERE` keeps only the rows that satisfy the condition. `SELECT` says which columns we see. `ORDER BY … DESC` sorts them from the largest downwards (`ASC` or nothing means ascending). The result is again a table.

:::premisli
How many rows does the query above return? First make a prediction, then count them in the table.
---
Four: Blaž ($12$), Filip ($10$), Dan ($9$) and Ana ($7$). Cene ($3$) and Eva ($5$) do not satisfy the condition $\text{goals} > 6$.
:::

**Summarising by groups.** The functions `COUNT`, `SUM`, `AVG`, `MIN` and `MAX` turn several rows into one number. `COUNT(*)` counts the rows, `SUM(goals)` adds up the goals. With `GROUP BY club_id` the database first divides the rows into piles, one for each club, and calculates the function for each pile separately. `HAVING` then removes whole piles, while `WHERE` removes individual rows before the division.

**Combining tables: JOIN.** When we need data from both tables, we join them by the key:

```sql
SELECT p.name, c.city
FROM Players p JOIN Clubs c
  ON p.club_id = c.club_id;
```

The database puts every player row next to the club row with the same number. Without a join condition (e.g. `FROM Players, Clubs` without `WHERE`) it would combine every row with every other.

**Changing data.** `INSERT INTO` adds a record, `UPDATE … SET … WHERE` changes existing ones, `DELETE FROM … WHERE` deletes them. In these commands `WHERE` selects the rows that the command acts on.

**Finally, the symbols.** In the theory of the relational model, the selection of rows (`WHERE`) is written with $\sigma$, the selection of columns (`SELECT`) with $\pi$ and the join (`JOIN`) with $\bowtie$. The first query above, without the sorting (relational algebra knows no order), is $\pi_{\text{name},\,\text{goals}}\big(\sigma_{\text{goals} > 6}(\text{Players})\big)$.

## Rešeni primeri

### Example 1 (easier): the top scorers

The coach wants a list of the players with at least $9$ goals, from the best downwards. What does the query return?

**Podatki:** the table `Players` with six records (above); condition: $\text{goals} \ge 9$; sorted by goals in descending order
**Iščemo:** the rows of the result and their order

:::formula
`SELECT name, goals FROM Players WHERE goals >= 9 ORDER BY goals DESC;`
:::

**Rešitev:**

1. `FROM`: we take all $6$ rows of the table `Players`.
2. `WHERE`: Blaž ($12$), Dan ($9$) and Filip ($10$) remain, because for them $\text{goals} \ge 9$. For Dan equality holds, so he remains.
3. `SELECT`: we keep only the columns `name` and `goals`.
4. `ORDER BY goals DESC`: from the largest downwards: $12$, $10$, $9$.
5. Answer: the query returns three rows in the order Blaž, Filip, Dan.

### Example 2: players and goals by club

The league management wants to know, for each club, how many players it has and how many goals they have scored in total.

**Podatki:** the table `Players`; club $1$: goals $7$, $3$, $10$; club $2$: goals $12$, $5$; club $3$: goals $9$
**Iščemo:** the number of players and the total number of goals for each club

:::formula
`SELECT club_id, COUNT(*), SUM(goals) FROM Players GROUP BY club_id;`
:::

**Rešitev:**

1. `GROUP BY` divides the rows into three piles, one for each value of `club_id`.
2. Club $1$: `COUNT(*)` is $3$, `SUM(goals)` is $7 + 3 + 10 = 20$.
3. Club $2$: `COUNT(*)` is $2$, `SUM(goals)` is $12 + 5 = 17$.
4. Club $3$: `COUNT(*)` is $1$, `SUM(goals)` is $9$.
5. Check: there are $3 + 2 + 1 = 6$ players altogether, which is the number of rows in the table.
6. Answer: the result has three rows: $(1, 3, 20)$, $(2, 2, 17)$ and $(3, 1, 9)$.

### Example 3 (harder): the reverse question with two tables

A journalist asks: “Which cities are the clubs from whose players have scored more than $15$ goals in total?” Write the query and give the result.

**Podatki:** the tables `Clubs` and `Players` (above), linked by the foreign key `club_id`; limit: more than $15$ goals per club
**Iščemo:** the SQL query and the cities in the result

:::formula
`SELECT c.city, SUM(p.goals)`
`FROM Players p JOIN Clubs c ON p.club_id = c.club_id`
`GROUP BY c.club_id, c.city HAVING SUM(p.goals) > 15;`
:::

**Rešitev:**

1. The city is in the table `Clubs` and the goals are in the table `Players`, so we need a `JOIN` on `club_id`.
2. After the join each of the six rows also has a city, e.g. Ana – $7$ – Ljubljana.
3. `GROUP BY c.club_id, c.city` adds up the goals by club; the city is there so that we can display it, and `club_id` separates two clubs from the same city. The totals: Ljubljana $20$, Maribor $17$, Celje $9$ (as in Example 2).
4. The condition applies to the total of a group, so it belongs in `HAVING`, not in `WHERE`; `WHERE` sees only individual rows, when there are no totals yet.
5. `HAVING SUM(p.goals) > 15` keeps Ljubljana ($20$) and Maribor ($17$), while Celje ($9$) drops out.
6. Answer: the query returns Ljubljana with $20$ goals and Maribor with $17$ goals.

### Example 4: your turn

How many goals did a player of the club from Ljubljana score on average?

**Podatki:** the tables `Clubs` and `Players`; condition: $\text{city} = $ Ljubljana
**Iščemo:** the average number of goals per player

:::formula
`SELECT AVG(p.goals) FROM Players p JOIN Clubs c`
`ON p.club_id = c.club_id WHERE c.city = 'Ljubljana';`
:::

**Rešitev:**

1. `JOIN` assigns to each player the city of their club.
2. `WHERE` keeps only the rows with the city Ljubljana: Ana, Cene and Filip.
3. Add up their goals and divide by the number of players, then check:

:::premisli
What does `AVG(p.goals)` return?
---
The total is $20$, there are three players, and the average is $\dfrac{20}{3} \approx 6.67$ goals per player.
:::

## Pogoste napake

- **A sum in `WHERE`.** `WHERE SUM(goals) > 15` causes an error. `WHERE` filters individual rows before the database combines them into groups, so it does not know the sums yet. Write the condition for a group in `HAVING`.
- **Two tables without a join condition.** Anyone who writes `FROM Players, Clubs` without a condition thinks that the database will guess the link by itself. Instead they get every row with every other: $6 \cdot 3 = 18$ rows instead of $6$. Always link the foreign key to the primary key.
- **`COUNT` instead of `SUM`.** `COUNT(goals)` counts rows (players), not goals. For the total number of goals use `SUM(goals)`.
- **Order of execution.** Because `SELECT` is written first, it seems to be executed first. Logically, however, the database works in the order `FROM`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `ORDER BY`. That is why in `WHERE` you cannot use a name that you give to a column only in `SELECT` (e.g. `SUM(goals) AS total`).
- **`UPDATE` or `DELETE` without `WHERE`.** It is not “just the first row”: the command acts on all the rows of the table. First check with `SELECT … WHERE` which rows you are going to change.

## Povzetek

- A relational database stores data in tables (relations); a row is a record, a column is an attribute with a permitted domain.
- A primary key uniquely identifies a record; a foreign key points to the primary key of another table and so links the two tables ($1 : N$).
- Each piece of data is recorded once, so we correct it in one place.
- Query: `SELECT` columns `FROM` table `WHERE` condition for rows `GROUP BY` groups `HAVING` condition for groups `ORDER BY` sorting.
- Logical order: `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`.
- `JOIN … ON` links the tables by the key; without a join condition we get all pairs of rows.
- `COUNT` counts rows, `SUM` adds up values.

## Za izpit

You must be able to state:
- the definitions of the terms relation, record, attribute and domain;
- the definitions of a primary and a foreign key, what the database rejects in the case of a foreign key, and why in a $1 : N$ relationship the foreign key is on the “many” side;
- the form of a `SELECT` query and the logical order of execution `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`;
- the difference between `WHERE` and `HAVING` and between `COUNT` and `SUM`;
- what `JOIN … ON` does and how many rows we get without a join condition;
- how to write a simple query with the symbols $\sigma$, $\pi$ and $\bowtie$.

### Task 1

A database of geotechnical investigations has a table `Boreholes` (primary key `borehole_id`) and a table `Samples` (primary key `sample_id`, foreign key `borehole_id`). For each core sample, the sampling depth in metres and the uniaxial compressive strength in $\mathrm{MPa}$ are recorded.

| borehole_id | label | place |
|---|---|---|
| 1 | V-1 | Velenje |
| 2 | V-2 | Trbovlje |
| 3 | V-3 | Velenje |
| 4 | V-4 | Hrastnik |

| sample_id | borehole_id | depth | strength |
|---|---|---|---|
| 301 | 1 | 4 | 18 |
| 302 | 1 | 12 | 42 |
| 303 | 2 | 15 | 65 |
| 304 | 1 | 20 | 54 |
| 305 | 3 | 6 | 9 |
| 306 | 2 | 25 | 85 |
| 307 | 3 | 8 | 15 |
| 308 | 1 | 30 | 60 |
| 309 | 2 | 8 | 30 |
| 310 | 4 | 14 | 35 |
| 311 | 4 | 22 | 45 |

```sql
SELECT b.label, COUNT(*) AS num, AVG(s.strength) AS mean
FROM Samples s JOIN Boreholes b ON s.borehole_id = b.borehole_id
WHERE s.depth >= 10
GROUP BY b.borehole_id, b.label
HAVING AVG(s.strength) < 60
ORDER BY mean DESC;
```

(a) What does the query return? Show the intermediate result after each part. (b) What does it return if we delete the `WHERE` line? (c) How many rows does `SELECT * FROM Samples, Boreholes;` return?

**Rešitev:**

1. `FROM … JOIN`: each of the $11$ samples gets the label of its borehole; there are still $11$ rows, because each sample has exactly one borehole.
2. `WHERE s.depth >= 10` keeps samples $302$, $303$, $304$, $306$, $308$, $310$ and $311$, that is, $7$ rows. Both samples from borehole V-3 (depths $6$ and $8$) drop out.
3. `GROUP BY` makes three groups. V-3 has no group, because no row was left for it.
4. V-1: `COUNT(*)` is $3$, the mean is $\dfrac{42 + 54 + 60}{3} = 52$.
5. V-2: `COUNT(*)` is $2$, the mean is $\dfrac{65 + 85}{2} = 75$.
6. V-4: `COUNT(*)` is $2$, the mean is $\dfrac{35 + 45}{2} = 40$.
7. `HAVING AVG(s.strength) < 60` removes V-2 ($75$); V-1 and V-4 remain.
8. `ORDER BY mean DESC`: first $52$, then $40$. Here we may use the name `mean`, because `ORDER BY` is executed after `SELECT`.
9. Answer (a): two rows, $(\text{V-1}, 3, 52)$ and $(\text{V-4}, 2, 40)$.
10. Without `WHERE` all the samples are in the groups. V-1: $\dfrac{18 + 42 + 54 + 60}{4} = 43.5$. V-2: $\dfrac{65 + 85 + 30}{3} = 60$. V-3: $\dfrac{9 + 15}{2} = 12$. V-4 stays at $40$.
11. V-2 drops out again, because $60 < 60$ does not hold. Answer (b): three rows: $(\text{V-1}, 4, 43.5)$, $(\text{V-4}, 2, 40)$ and $(\text{V-3}, 2, 12)$.
12. Answer (c): without a join condition we get all pairs, $11 \cdot 4 = 44$ rows.

### Task 2

For the tables `Boreholes` and `Samples` from Task 1: (a) State precisely the definitions of a primary and a foreign key. (b) Explain why `borehole_id` cannot be the primary key of the table `Samples`. (c) Explain which of the records $(312, 7, 5, 20)$, $(301, 2, 10, 50)$ and $(312, 2, 15, 65)$ the database rejects when they are entered into the table `Samples`. (d) Explain why the place is not recorded in the table `Samples`.

**Rešitev:**

1. A primary key is an attribute or a group of attributes that uniquely identifies each record of a table: no two records have the same value.
2. A foreign key is an attribute that points to the primary key of another table; its value must exist as a primary key in that table.
3. (b) In the table `Samples`, `borehole_id` is repeated: four samples have the value $1$ and three have the value $2$. An attribute that is repeated does not uniquely identify a record. The relationship is $1 : N$ (one borehole, many samples), and the foreign key is on the “many” side.
4. (c) The database rejects the record $(312, 7, 5, 20)$: there is no borehole with the number $7$ in the table `Boreholes`, so the foreign key would not point to an existing record.
5. The database rejects the record $(301, 2, 10, 50)$: the primary key $301$ already exists.
6. The database accepts the record $(312, 2, 15, 65)$. Borehole $2$ exists and the key $312$ is new; the fact that the depth and the strength match those of sample $303$ is no obstacle, because uniqueness applies only to the key.
7. (d) The place is a property of the borehole, not of the sample. If it were recorded with the samples, it would be recorded four times for V-1; for a correction we would have to change four rows, and if we missed one, the database would claim two different places for the same borehole. This way it is recorded once, in the table `Boreholes`.

### Task 3

For the tables from Task 1, explain whether the query is valid. Correct an invalid one and give the result.

(a) `SELECT borehole_id, AVG(strength) FROM Samples WHERE AVG(strength) > 50 GROUP BY borehole_id;`

(b) `SELECT borehole_id, MAX(depth) AS deepest FROM Samples WHERE deepest > 20 GROUP BY borehole_id;`

(c) Write the query `SELECT b.label FROM Samples s JOIN Boreholes b ON s.borehole_id = b.borehole_id WHERE s.strength > 60;` with the symbols $\sigma$, $\pi$ and $\bowtie$ and give the result.

**Rešitev:**

1. The logical order is `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`.
2. (a) It is not valid. `WHERE` is executed before `GROUP BY` and sees individual rows; the mean of a group does not exist yet at that point. The condition belongs in `HAVING`: `SELECT borehole_id, AVG(strength) FROM Samples GROUP BY borehole_id HAVING AVG(strength) > 50;`
3. The means by borehole are $43.5$; $60$; $12$ and $40$ (Task 1). Only borehole $2$ satisfies the condition; the result is one row, $(2, 60)$.
4. (b) It is not valid, for two reasons. The name `deepest` is created only in `SELECT`, which is executed after `WHERE`; besides, the condition is set for `MAX`, that is, for a group. Correction: `SELECT borehole_id, MAX(depth) AS deepest FROM Samples GROUP BY borehole_id HAVING MAX(depth) > 20;`
5. The greatest depths are $30$ (borehole $1$), $25$ (borehole $2$), $8$ (borehole $3$) and $22$ (borehole $4$). The result is three rows: $(1, 30)$, $(2, 25)$ and $(4, 22)$.
6. (c) The query is valid: the condition applies to an individual row, so it belongs in `WHERE`. In symbols: $\pi_{\text{label}}\big(\sigma_{\text{strength} > 60}(\text{Samples} \bowtie \text{Boreholes})\big)$.
7. The condition $\text{strength} > 60$ is satisfied by samples $303$ ($65$) and $306$ ($85$); sample $308$ has exactly $60$ and drops out. Both are from borehole $2$, so SQL returns two rows with the label V-2 (the projection $\pi$ in relational algebra gives a set, that is, one row; SQL removes duplicates only with `DISTINCT`).

## Drugače: Z analogijo

Think of the cloakroom before a match. You hand in your jacket and get a ticket with the number $57$. The ticket does not contain the jacket, it only points to it. The attendant uses the number to find the right hook.

- A hook with a number is a record in the table `Clubs`; the number on the hook is the **primary key**: no two hooks have the same one.
- The ticket in your pocket is the **foreign key**: just a number that points somewhere else.
- Several people could have tickets for the same hook if it were a hook shared by the team. That is a $1 : N$ relationship.
- A ticket with the number $999$ when there are only $200$ hooks is invalid. A database also rejects a foreign key that does not point to an existing record.

`JOIN` is the attendant who brings the right jacket for each ticket. Without the instruction “by number” they would show you all the jackets.

## Drugače: Uporaba v stroki

A geotechnical company stores data on boreholes, samples and measurements in a relational database. Every question the engineer asks is a part of a query:

| engineer's question | part of the query |
|---|---|
| opens the list of core samples | `FROM Samples` |
| “only deeper than $10\,\mathrm{m}$” | `WHERE depth > 10` |
| “show the depth and the strength” | `SELECT depth, strength` |
| “the weakest first” | `ORDER BY strength ASC` |
| “mean strength by borehole” | `GROUP BY borehole_id` with `AVG(strength)` |

For every such question, the software for a geotechnical report or a GIS composes a command, sends it to the database and draws the returned table as a borehole profile or as points on a map. In the monitoring of a landslide or a landfill the sensors enter the data themselves: $40$ piezometers that record the groundwater level every hour add $40 \cdot 24 \cdot 365 = 350\,400$ rows in one year. Every measurement is an `INSERT` into a table that has a foreign key to the table of measuring points; the coordinates of a measuring point are therefore recorded only once. With so many rows and several simultaneous users a spreadsheet becomes slow and hard to follow, while a database answers the question “which measuring points exceeded the warning level this week” with a single query with `WHERE`, `GROUP BY` and `HAVING`.

## Preveri se

? In the table `Players` the column `club_id` contains numbers that appear as `club_id` in the table `Clubs`. What is `club_id` in the table `Players`?
- the primary key of the table `Players`
~ A primary key must be unique in its own table, but the club number is repeated among the players (three players have $1$).
+ a foreign key
- a domain
~ A domain is the set of permitted values of an attribute, not the attribute itself.
- a relation
~ A relation is a whole table, not a single column.
> An attribute that points to the primary key of another table is a foreign key. It links a player to their club.

? In what logical order does the database process the parts of the query `SELECT … FROM … WHERE … ORDER BY …`?
- `SELECT`, `FROM`, `WHERE`, `ORDER BY`
~ That is the order of writing, not of execution. You can choose the columns only when you know from which table and which rows.
+ `FROM`, `WHERE`, `SELECT`, `ORDER BY`
- `WHERE`, `FROM`, `SELECT`, `ORDER BY`
~ The condition cannot be checked before the table with the rows has been chosen.
> First the table (`FROM`), then the selection of rows (`WHERE`), then of columns (`SELECT`), and finally the sorting (`ORDER BY`).

? What happens if you run `UPDATE Players SET goals = 0;` without `WHERE`?
- Only the first row of the table changes.
~ SQL has no “default first row”. Without a condition the command applies to all rows.
- The database reports an error because `WHERE` is missing.
~ `WHERE` is optional; the command is executed without a warning.
+ All players get $0$ goals.
> Without `WHERE` the command acts on all the rows of the table. So before an `UPDATE` or a `DELETE`, check with `SELECT` which rows you will affect.

? What does `SELECT SUM(goals) FROM Players WHERE goals < 10;` return for the table of players from the lesson?
- $4$
~ That is the number of players with fewer than $10$ goals (`COUNT`), not the total number of goals.
- $34$
~ This also includes Filip with $10$ goals, but the condition $< 10$ does not include ten.
+ $24$
- $46$
~ That is the total of all the goals, as if there were no `WHERE`.
> The condition is satisfied by Ana, Cene, Dan and Eva: $7 + 3 + 9 + 5 = 24$.

? The table `Players` has $6$ rows and the table `Clubs` has $3$. How many rows does `SELECT * FROM Players, Clubs;` return without a join condition?
- $6$
~ The database does not guess the link by itself; without a condition it does not match players with clubs.
- $9$
~ The rows are not added; instead, every row of one table is paired with every row of the other.
+ $18$
- $3$
~ The result is not smaller than either of the tables; every player appears with every club.
> Without a condition we get all the pairs: $6 \cdot 3 = 18$ rows. Only `ON p.club_id = c.club_id` reduces them to the $6$ correct ones.

:::simboli
\sigma | selection of rows | | | WHERE in SQL
\pi | selection of columns (projection) | | | SELECT in SQL
N | “many” in a one-to-many relationship ($1 : N$) | | | the foreign key is on the “many” side; the join of tables ($\bowtie$) is JOIN in SQL
\text{goals} | number of goals of a player | | – | a column of the table Players
:::
