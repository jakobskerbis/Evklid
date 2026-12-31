---
izvirnik: 4c81f9c654c4
avtor: AI
stanje: osnutek
---
- Relational model
  - relation, record, attribute, domain
  - each piece of data is stored once
- Keys
  - primary: uniquely identifies a record
  - foreign: points to the primary key of another table
  - $1 : N$, the foreign key is on the “many” side
- SELECT query
  - `SELECT … FROM … WHERE … ORDER BY …`
  - $\pi_{\text{name},\,\text{goals}}\big(\sigma_{\text{goals} > 6}(\text{Players})\big)$
  - the result is again a table
- Groups
  - `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
  - `WHERE` for rows, `HAVING` for groups
  - mistake: “`WHERE SUM(goals) > 15`”
- Logical order
  - `FROM`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, `ORDER BY`
  - a name from `SELECT` does not exist yet in `WHERE`
- JOIN
  - `ON p.club_id = c.club_id`, symbol $\bowtie$
  - without a condition, all pairs: $6 \cdot 3 = 18$
- Changing data
  - `INSERT`, `UPDATE`, `DELETE`
  - without `WHERE` the command affects every row
