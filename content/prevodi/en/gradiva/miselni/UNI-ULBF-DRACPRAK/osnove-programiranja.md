---
izvirnik: f0b3093edaa8
avtor: AI
stanje: osnutek
---
- Variable
  - a named box with one value
  - `Dim points As Integer`
  - types: `Integer`, `Long`, `Double`, `String`, `Boolean`
- Assignment
  - `x = x + 3`: calculate the right side, store on the left
  - the old value is lost
  - `b = a` copies the value, not a link
- Conditional statement
  - `If … ElseIf … Else … End If`
  - the first branch that is true is executed
  - mistake: “the wider condition before the narrower one”
- For loop
  - `For i = a To b`: $b - a + 1$ repetitions
  - after the loop the counter is $b + 1$
- Do While loop
  - unknown number of repetitions, until an empty cell
  - careful: without `i = i + 1` it does not stop
- Macro
  - `Sub name() … End Sub`, file `.xlsm`
  - `Cells(i, 2).Value`, `Range("D1").Value`
  - Ctrl + Z does not undo it
- Trace table
  - values of the variables after each repetition
  - the mistake is in the first row that differs
