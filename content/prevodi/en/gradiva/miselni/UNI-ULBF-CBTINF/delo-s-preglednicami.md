---
izvirnik: 8b29b266c8a5
avtor: AI
stanje: osnutek
---
- Cell and reference
  - address: column letter and row number, `B3`
  - a formula starts with `=`
  - a reference reads the cell, so the result is recalculated
- Functions and ranges
  - range `B2:B5`, arguments separated by `;`
  - `SUM`, `AVERAGE`, `MIN`, `MAX`, `COUNT`, `IF`
- Empty cell and zero
  - `AVERAGE` and `COUNT` skip an empty cell but count a zero
  - mistake: $0$ for a match that was not played
- Relative reference
  - moves with the formula when copied
  - `=3*B2+C2` becomes `=3*B3+C3`
- Absolute and mixed reference
  - <code>&#36;F&#36;1</code> stays wherever you copy it
  - <code>&#36;F1</code> locks the column, <code>F&#36;1</code> the row
  - a constant in its own cell: <code>=&#36;F&#36;1&#42;B2+C2</code>
- Choosing a chart
  - column chart for comparison, line chart for time
  - pie chart for parts of a whole, scatter chart for a relationship
