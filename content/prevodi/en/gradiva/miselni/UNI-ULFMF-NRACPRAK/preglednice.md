---
izvirnik: 5124cfa3a247
avtor: AI
stanje: osnutek
---
- Cells and formulas
  - address `B3`, range `B2:B6`
  - a formula starts with `=`
- Relative reference
  - moves with the formula when copied
  - `=B2*C2*D2` becomes `=B3*C3*D3`
- Absolute and mixed reference
  - a dollar sign locks the column, the row or both
  - VAT in one cell: lock the reference
  - careful: an empty cell counts as $0$
- Statistics
  - `AVERAGE`, `MEDIAN`, `STDEV.S`
  - $s = \sqrt{\frac{1}{n-1}\sum (x_i - \bar{x})^2}$
  - arguments are separated by a semicolon
- Extreme data
  - the mean shifts, the median hardly at all
  - board: $117.2$ versus $120.2\,\mathrm{cm}$
- Charts
  - scatter: two numerical quantities
  - column: categories; pie: parts of a whole
  - axes with titles and units
- Common mistakes
  - a decimal comma, not a point
  - enter a formula, not the calculated number
