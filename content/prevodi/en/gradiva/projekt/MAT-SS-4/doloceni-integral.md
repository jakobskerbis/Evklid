---
izvirnik: 4d5c6fc7804e
naslov: Kako veliko je jezero?
cas: 1 teden
avtor: AI
stanje: pregledano
---

## Challenge

What is the area of a lake, pond or park near you? Calculate it from a map with sums of rectangles and with a definite integral, and find out which method is closest to the true area.

## You need

- an online map with a tool for measuring distances (e.g. Google Maps: right-click on the map, then measure distance)
- a printed screenshot of the map or a picture on a tablet that you can draw on
- a ruler and a pencil
- a calculator, spreadsheet or GeoGebra

## Steps

1. Choose a lake, pond or park with a curved edge. Zoom in on the map so that the figure fills the screen, and take a screenshot.
2. On the picture, draw the $x$-axis along the longest direction of the figure: from the leftmost point ($x = 0$) to the rightmost ($x = L$). Measure the length $L$ with the tool on the map in metres and with a ruler on the picture in millimetres. From the two, calculate the scale: how many metres in reality $1\,\mathrm{mm}$ on the picture stands for.
3. Divide the axis into $8$ equal parts, $\Delta x = \frac{L}{8}$. At each of the seven interior division points, draw a line perpendicular to the axis and measure how wide the lake is along this line. Convert the widths $w_1, \dots, w_7$ to metres. At the ends $w_0 = w_8 = 0$. If a line cuts the lake twice or crosses an island, add only the parts that are in the water.
4. The width is the difference between the upper and the lower edge, $w(x) = g(x) - f(x)$, so the area is $\int_0^L w(x)\,dx$. Calculate the sum of rectangles with $8$ parts, $S_8 = (w_1 + w_2 + \dots + w_7)\,\Delta x$, and with $4$ parts, $S_4 = (w_2 + w_4 + w_6) \cdot 2\Delta x$. In both, the height of a rectangle is the width of the lake at the left edge of the part.
5. Describe the edge of the lake with a simple model: let the width be a parabola with zeros $0$ and $L$ that passes through the measured point in the middle, $w(x) = k\,x\,(L - x)$, where you determine $k$ from $w\!\left(\frac{L}{2}\right) = w_4$. Calculate the area of the model with the Newton–Leibniz formula. Draw the model and the measured points on the same graph.
6. Find a reference area: the official area (the website of the municipality or the park, or an encyclopedia) or a measurement in Google Earth in the browser (earth.google.com): with the ruler (measure distance and area) go round the lake and close the path at the starting point, then read off the area.
7. For $S_4$, $S_8$ and the integral of the model, calculate the deviation from the reference area as a percentage. Write the results in $\mathrm{m^2}$ and in hectares ($1\,\mathrm{ha} = 10\,000\,\mathrm{m^2}$).

## What you hand in

The picture of the map with the axis, division lines and scale drawn in, a table of the widths, the calculations of $S_4$, $S_8$ and the integral of the model, the graph of the model with the measured points and a short comment on the comparison.

## Criteria

- The axis, the length $L$ and the division lines are drawn on the picture; the scale is calculated, the widths are converted to metres.
- The sums $S_4$ and $S_8$ are correctly calculated with the right width of the parts.
- The integral of the model is calculated with the Newton–Leibniz formula, the result has the unit $\mathrm{m^2}$ and is converted to hectares.
- All three results are compared with the reference area as percentages.
- The comment explains why the sum with more rectangles is usually closer to the true area and where the parabola model fits the edge of the lake badly.
