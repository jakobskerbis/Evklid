---
izvirnik: cdf68a5908ec
avtor: AI
stanje: osnutek
---
- Tables and keys
  - a row is a record, a column an attribute
  - a foreign key points to a primary key
- SELECT and FROM
  - `SELECT name, price FROM material;`
  - `*` returns all the columns
- WHERE
  - filters individual rows
  - text in single quotes: `'piece'`
- Calculated columns
  - `quantity * price AS cost`
  - `ORDER BY price DESC` sorts in descending order
- JOIN
  - `ON p.material_id = m.id`
  - without a condition all the pairs: $7 \cdot 5 = 35$
- Aggregation
  - `SUM`, `COUNT`, `AVG`, `MIN`, `MAX`
  - `GROUP BY`: one row per group
- HAVING
  - filters groups after aggregation
  - mistake: an aggregate in `WHERE`
- Order of the clauses
  - SELECT, FROM, JOIN, WHERE
  - GROUP BY, HAVING, ORDER BY
