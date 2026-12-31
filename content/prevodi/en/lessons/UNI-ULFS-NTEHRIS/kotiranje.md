---
izvirnik: b47e1886f120
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In the workshop of a chemistry institute, a stopper for the NS 29/32 ground glass joint of a flask was turned from Teflon according to a drawing. All the dimensions on the drawing were correct, yet the stopper did not go all the way into the neck, while another one from the same batch wobbled. The draughtsman had dimensioned the length of the taper as the difference of two other dimensions, and the diameter at the thinner end was not given at all: the turner calculated it himself and rounded it. The mistake was not in drawing the shape but in the **dimensioning**: in which dimensions are written down, where they are measured from and how the angle is given.

Dimensioning is the language in which a drawing tells the manufacturer what the part must be like. The rules are in the standard SIST EN ISO 129-1. In this topic you will learn its elements, the systems of dimensioning, and the dimensioning of angles and tapers such as this stopper.

## Razlaga

### 1. Why a redundant dimension does harm

A beginner often thinks: “It is better to have too many dimensions on a drawing than too few. If I dimension every section and the overall length as well, the manufacturer cannot go wrong.” Let us see why this is not true.

A plate has three sections of $20$, $30$ and $10\,\mathrm{mm}$ and an overall length of $60\,\mathrm{mm}$. On paper the sum agrees. But no part is made exactly. Suppose that the turner makes every dimension within the limits $\pm 0.1\,\mathrm{mm}$. The three sections together can give a length from $59.7$ to $60.3\,\mathrm{mm}$, whereas the overall dimension requires $59.9$ to $60.1\,\mathrm{mm}$. A part that satisfies all three sections can violate the overall dimension, and vice versa. A drawing with a **closed chain** of dimensions contradicts itself: one of the dimensions is redundant and the manufacturer does not know which one to follow.

The remedy is the first rule of dimensioning.

**Rule 1.** Every dimension needed for manufacture and inspection appears on the drawing **exactly once**, in the view where the shape is clearest. A chain of dimensions must not be closed: we leave one section undimensioned, or we dimension it as an **auxiliary dimension** in brackets, for example $(10)$, which is for information only and is not inspected.

**Rule 2.** Dimensions are in millimetres without the unit symbol. Any other unit must be written. A dimension on a drawing is always the **true size** of the product, regardless of the scale of the drawing.

**Rule 3.** We choose dimensions according to **function**. A *functional dimension* (F) is a dimension on which the working of the part depends: a mating surface, a fit, the position of a hole for a pin. A *non-functional dimension* (NF) does not affect the working. We dimension functional dimensions directly, not as the result of other dimensions.

:::premisli
For the stopper from the introduction the overall length is $40\,\mathrm{mm}$, the head $8\,\mathrm{mm}$ and the taper $32\,\mathrm{mm}$. What matters for sealing is the length of the taper. Which of the three dimensions would you leave as auxiliary, and why?
---
The auxiliary one should be the overall length $(40)$ or the head. The length of the taper is functional, so we dimension it directly; if it were calculated from $40 - 8$, the deviations of the two dimensions would add up and the taper could be too long or too short. This is exactly what happened in the workshop.
:::

### 2. Elements of a dimension

Every dimension has four parts. Sketch (not to scale):

:::risba skica
opis: A rectangular object, 60 mm wide, with a dimension above the upper edge. Vertical extension lines run upwards from the left and right corners. Between them is a horizontal dimension line with arrowheads at both ends, and above its middle is the dimension number 60. The extension lines reach slightly beyond the dimension line.
območje: -10; -4 .. 70; 34
pravokotnik: 0; 0 .. 60; 15
črta: 0; 0 -> 60; 0 -> 60; 15 -> 0; 15 | debelo zaprto
črta: 0; 15 -> 0; 27
črta: 60; 15 -> 60; 27
črta: 30; 25 -> 0; 25 | puščica
črta: 30; 25 -> 60; 25 | puščica
napis: 30; 25,5 | 60 | nad
:::

- **Extension lines** (the vertical lines on the left and right) extend the edge of the object. We draw them as thin continuous lines, perpendicular to the measured length, and take them slightly beyond the dimension line (by about $2\,\mathrm{mm}$).
- The **dimension line** is a thin continuous line parallel to the measured length. In practice it is about $10\,\mathrm{mm}$ away from the edge of the object, and parallel dimension lines are about $7\,\mathrm{mm}$ apart.
- A **terminator** ends the dimension line: an arrowhead (on mechanical engineering drawings filled, with a tip angle of about $15^\circ$), an oblique stroke at $45^\circ$ (construction drawings) or a dot (in a tight chain).
- The **dimension number** (also dimension figure) is written above the dimension line, in the middle, and is read from the bottom or from the right-hand side of the drawing.

What we must not do: we do not use edges, axes or centre lines as dimension lines; dimension lines must not cross extension lines if this can be avoided; we do not dimension to hidden (dashed) edges, because the dimension is unclear there. Where there is little space, we draw the arrowheads from the outside or write the dimension number next to the extended dimension line.

In front of the dimension number we write symbols that tell the type of shape:

- $\varnothing$ diameter (also in a view where the circle is not seen as a circle);
- $R$ radius; the dimension line starts from the centre and has one arrowhead;
- $S\varnothing$ and $SR$ diameter and radius of a sphere;
- $\square$ square, for example $\square 12$;
- a chamfer $1 \times 45^\circ$ means $1\,\mathrm{mm}$ at an angle of $45^\circ$.

### 3. Systems of dimensioning

How do we arrange the dimensions of positions, for example of holes in a plate? There are four systems. In all of them we measure the holes from the left edge of the plate:

:::risba skica
opis: Two ways of dimensioning the same four holes, which are 15, 40, 65 and 90 mm from the left edge. At the top is chain dimensioning: the dimensions 15, 25, 25 and 25 follow one another on one dimension line. At the bottom is parallel dimensioning from the datum: four dimension lines one below another, all starting at the left edge, with the dimensions 15, 40, 65 and 90.
območje: -5; -3 .. 95; 68
napis: 0; 64,5 | chain | desno
črta: 0; 50 -> 0; 56
črta: 15; 50 -> 15; 56
črta: 40; 50 -> 40; 56
črta: 65; 50 -> 65; 56
črta: 90; 50 -> 90; 56
črta: 7,5; 53 -> 0; 53 | puščica
črta: 7,5; 53 -> 15; 53 | puščica
črta: 27,5; 53 -> 15; 53 | puščica
črta: 27,5; 53 -> 40; 53 | puščica
črta: 52,5; 53 -> 40; 53 | puščica
črta: 52,5; 53 -> 65; 53 | puščica
črta: 77,5; 53 -> 65; 53 | puščica
črta: 77,5; 53 -> 90; 53 | puščica
napis: 7,5; 53,5 | 15 | nad
napis: 27,5; 53,5 | 25 | nad
napis: 52,5; 53,5 | 25 | nad
napis: 77,5; 53,5 | 25 | nad
napis: 0; 42,5 | parallel (from the datum) | desno
črta: 0; -1 -> 0; 34 | debelo
črta: 15; 29 -> 15; 34
črta: 40; 19 -> 40; 24
črta: 65; 9 -> 65; 14
črta: 90; -1 -> 90; 4
črta: 7,5; 31 -> 0; 31 | puščica
črta: 7,5; 31 -> 15; 31 | puščica
črta: 20; 21 -> 0; 21 | puščica
črta: 20; 21 -> 40; 21 | puščica
črta: 32,5; 11 -> 0; 11 | puščica
črta: 32,5; 11 -> 65; 11 | puščica
črta: 45; 1 -> 0; 1 | puščica
črta: 45; 1 -> 90; 1 | puščica
napis: 7,5; 31,5 | 15 | nad
napis: 20; 21,5 | 40 | nad
napis: 32,5; 11,5 | 65 | nad
napis: 45; 1,5 | 90 | nad
:::

- **Chain dimensioning**: each dimension starts where the previous one ends. Clear, but the deviations **add up**. Useful when the functional distance is the one between neighbouring features.
- **Parallel dimensioning**: all dimensions start from a common **datum** (a reference edge or axis). The deviations do not add up; each position depends only on its own dimension. It takes more space.
- **Running dimensioning**: like parallel dimensioning, but on one single dimension line with the origin $0$ at the datum and the numbers next to the extension lines. It saves space.
- **Coordinate dimensioning**: the position of each point is given by the coordinates $x$ and $y$ from the origin, often in a table. A CNC machine also reads the data in this form.

The datum should be a surface that also serves as a reference in manufacture or assembly: a machined edge, an axis of rotation, a contact surface.

**Adding up of deviations in a chain.** If each of the $n$ dimensions in a chain has a maximum permitted deviation $\pm\Delta_i$, the deviation of the end point in the worst case is

$$\Delta_\Sigma = \Delta_1 + \Delta_2 + \ldots + \Delta_n$$

**Derivation.** The position of the $k$-th point in the chain is the sum of the dimensions $x_k = a_1 + a_2 + \ldots + a_k$. Each $a_i$ lies between $a_i - \Delta_i$ and $a_i + \Delta_i$. The largest sum occurs when all the dimensions are the largest, the smallest when all are the smallest. The difference from the nominal sum is therefore at most $\Delta_1 + \ldots + \Delta_k$. ∎

In parallel dimensioning, however, the position of each point is given by one dimension, so its deviation is simply $\pm\Delta$. The distance between two points dimensioned from the datum has the deviation $\pm 2\Delta$, because it is the difference of two dimensions. The exact permitted limits (tolerances) and fits are the topic of the next lesson.

### 4. Dimensioning angles

The dimension line for an angle is a **circular arc** centred at the vertex of the angle, and the extension lines are continuations of its arms. We write the dimension number with the unit: degrees, minutes and seconds ($5^\circ 43'$) or decimally ($5.72^\circ$). Conversion: $1^\circ = 60'$ and $1' = 60''$.

A **taper** is a frustum of a cone. We specify it with two diameters and a length, or with a diameter, a length and an angle. The ratio

$$C = \frac{D - d}{L}$$

is called the **rate of taper**, or simply the taper, and we write it as $1 : x$ with the taper symbol. For $C = 1 : 10$ the diameter decreases by $1\,\mathrm{mm}$ over every $10\,\mathrm{mm}$ of length. The taper angle $\alpha$ is the angle between opposite generators of the cone, so

$$\tan\frac{\alpha}{2} = \frac{D - d}{2L}$$

What matters for the lathe is the **setting angle** $\alpha/2$, through which we swivel the compound slide.

The **slope** of a flat surface is the ratio of the rise to the length, for example $1 : 20$; with a slope only one side rises, so the angle is $\arctan\frac{1}{20}$, without dividing by $2$.

:::premisli
A taper of $1 : 10$ and a slope of $1 : 10$ are written as the same ratio. Do they also have the same angle to the axis?
---
No. With a taper the diameter decreases by $1$ over a length of $10$, but the radius only by $0.5$, so the angle to the axis is $\arctan 0.05 \approx 2.86^\circ$. With a slope one surface rises by $1$ over $10$ and the angle is $\arctan 0.1 \approx 5.71^\circ$. The taper has half the slope relative to the axis.
:::

## Rešeni primeri

### Example 1: the angle of a ground glass joint

Standard laboratory ground glass joints have a taper of $1 : 10$. What are the taper angle and the setting angle for the lathe, written in degrees, minutes and seconds?

**Podatki:** $C = 1 : 10$
**Iščemo:** the taper angle $\alpha$ and the setting angle $\alpha/2$

:::formula
$\tan\dfrac{\alpha}{2} = \dfrac{C}{2}$, because $C = \dfrac{D - d}{L}$
:::

**Rešitev:**

1. $\tan\dfrac{\alpha}{2} = \dfrac{0.1}{2} = 0.05$, so $\dfrac{\alpha}{2} = \arctan 0.05 \approx 2.8624^\circ$.
2. Conversion: $0.8624 \cdot 60 = 51.74$, so $51'$; remainder $0.744 \cdot 60 \approx 44.6$, so about $45''$. The setting angle is $2^\circ 51' 45''$.
3. Taper angle: $\alpha = 2 \cdot 2.8624^\circ \approx 5.7248^\circ$; $0.7248 \cdot 60 = 43.49$, so $43'$, and $0.49 \cdot 60 \approx 29''$.
4. Answer: the taper angle is $5^\circ 43' 29''$, and we swivel the compound slide of the lathe by $2^\circ 51' 45''$. On a drawing it is simpler to write the ratio $1 : 10$ with the taper symbol than an angle to the nearest second.

### Example 2: a plate for a test tube rack

We drill four holes in an aluminium plate for a test tube rack. The first is $15\,\mathrm{mm}$ from the left edge, and the spacing between the holes is $25\,\mathrm{mm}$. The workshop makes every dimension to $\pm 0.1\,\mathrm{mm}$. What is the maximum deviation of the position of the fourth hole from the edge with chain and with parallel dimensioning?

**Podatki:** $a_1 = 15\,\mathrm{mm}$, $a_2 = a_3 = a_4 = 25\,\mathrm{mm}$, $\Delta = 0.1\,\mathrm{mm}$ for each dimension, $4$ holes
**Iščemo:** the deviation $\Delta_\Sigma$ of the position of the fourth hole in both systems

:::formula
Chain: $\Delta_\Sigma = \Delta_1 + \Delta_2 + \ldots + \Delta_n$; parallel: the deviation of one dimension
:::

**Rešitev:**

1. Nominal position of the fourth hole: $15 + 3 \cdot 25 = 90\,\mathrm{mm}$ from the edge.
2. Chain: there are four dimensions up to the fourth hole, $\Delta_\Sigma = 4 \cdot 0.1 = 0.4\,\mathrm{mm}$; the position is between $89.6$ and $90.4\,\mathrm{mm}$.
3. Parallel: the position is given by one dimension $90$, so the deviation is $\pm 0.1\,\mathrm{mm}$ and the position is between $89.9$ and $90.1\,\mathrm{mm}$.
4. Answer: with chain dimensioning the deviation of the fourth hole is up to $\pm 0.4\,\mathrm{mm}$, with parallel only $\pm 0.1\,\mathrm{mm}$. If the plate has to fit onto four locating pins in a housing, the right choice is parallel dimensioning from the left edge.

### Example 3 (exam level): the NS 29/32 stopper

A Teflon stopper has a cylindrical head $\varnothing 36$ of length $8\,\mathrm{mm}$ and a taper of $1 : 10$ for the NS 29/32 ground glass joint: the larger diameter of the taper is $29.2\,\mathrm{mm}$ and the length of the taper $32\,\mathrm{mm}$. (a) Calculate the smaller diameter of the taper. (b) On the original drawing the overall length $40 \pm 0.1$ and the head $8 \pm 0.1$ were dimensioned, but the taper was not. Within what limits is the length of the taper? (c) Suggest correct dimensioning of the lengths.

**Podatki:** $\varnothing 36$, head $l_\mathrm{g} = 8\,\mathrm{mm}$, $D = 29.2\,\mathrm{mm}$, $L = 32\,\mathrm{mm}$, $C = 1 : 10$, overall length $40 \pm 0.1\,\mathrm{mm}$, head $\pm 0.1\,\mathrm{mm}$
**Iščemo:** the smaller diameter $d$, the limits of the length of the taper, the correct choice of dimensions

:::formula
$d = D - C L$; a length that is the difference of two dimensions has the deviation $\Delta_1 + \Delta_2$
:::

**Rešitev:**

1. (a) $d = 29.2 - 0.1 \cdot 32 = 26.0\,\mathrm{mm}$.
2. (b) The taper is a difference of dimensions: $L = 40 - 8 = 32\,\mathrm{mm}$. It is longest when the part is longest and the head shortest: $40.1 - 7.9 = 32.2\,\mathrm{mm}$.
3. It is shortest when the part is shortest and the head longest: $39.9 - 8.1 = 31.8\,\mathrm{mm}$. The length of the taper is within the limits $32 \pm 0.2\,\mathrm{mm}$, twice as wide as for the other dimensions.
4. For a taper of $1 : 10$ the smaller diameter is determined by $D$ and $L$. If the turner calculates it himself and rounds it, the rate of taper changes: a stopper with a different taper touches the neck only along one ring and does not seal. Even with the right rate, a taper is sensitive: since $\Delta l = \Delta D / C$, every $0.1\,\mathrm{mm}$ of deviation of the diameter shifts the position of the stopper in the neck by $1\,\mathrm{mm}$. This is why we specify the taper by its ratio and the turner does not calculate it.
5. (c) The functional dimensions are the taper and the larger diameter, so we dimension them directly: $L = 32$, $\varnothing 29.2$ and a taper of $1 : 10$ with the symbol (or $\varnothing 26$, not both). We dimension the head with $8$ from the contact surface and write the overall length as an auxiliary dimension $(40)$.
6. Answer: the smaller diameter is $26.0\,\mathrm{mm}$; the original drawing allowed a taper from $31.8$ to $32.2\,\mathrm{mm}$ long. Correct dimensioning gives the taper directly and the overall length only as an auxiliary dimension.

### Example 4: your turn

A reactor cover has six holes on a pitch circle $\varnothing 80$, equally spaced, with the first one on the $x$-axis. For a CNC machine, write down the coordinates of the holes at the angles $60^\circ$ and $120^\circ$ relative to the centre of the cover.

**Podatki:** pitch circle $\varnothing 80$, so $r = 40\,\mathrm{mm}$; $6$ holes, spacing $60^\circ$; angles $\varphi_1 = 60^\circ$, $\varphi_2 = 120^\circ$
**Iščemo:** the coordinates $(x, y)$ of both holes

:::formula
$x = r\cos\varphi$, $y = r\sin\varphi$
:::

**Rešitev:**

1. The radius is half the diameter: $r = 40\,\mathrm{mm}$.
2. For $\varphi_1 = 60^\circ$: $x = 40 \cdot 0.5 = 20\,\mathrm{mm}$. Now calculate $y$ and the coordinates of the second hole.

:::premisli
What are the coordinates?
---
$y = 40 \cdot \sin 60^\circ \approx 34.64\,\mathrm{mm}$, so the hole is at $(20, 34.64)$. At $120^\circ$ we have $\cos 120^\circ = -0.5$, so $(-20, 34.64)$. On a drawing, the pitch circle $\varnothing 80$, the label $6 \times \varnothing$ with the diameter of the holes and the angle $60^\circ$ would be sufficient; the table of coordinates is an addition for the machine program.
:::

## Pogoste napake

- **Closed chain.** All the sections are dimensioned and the overall length as well. One dimension is redundant and the dimensions can contradict one another. Remedy: leave out one section or write it as an auxiliary dimension in brackets.
- **A functional dimension as a result.** The dimension that matters is calculated from two others, so it has the sum of their deviations. Remedy: dimension the functional dimension directly and leave the non-functional one as the remainder.
- **Dimensioning to a hidden edge.** A dimension to a dashed line is unclear. Remedy: choose a view or a section where the edge is visible.
- **Taper angle and slope confused.** For a taper of $1 : 10$ a student takes the angle $\arctan 0.1$. Remedy: for a taper $\tan\frac{\alpha}{2} = \frac{C}{2}$, whereas for a slope there is no division by $2$.
- **A dimension according to the scale of the drawing.** At a scale of $1 : 2$ someone writes $30$ for an edge that is actually $60\,\mathrm{mm}$ long. The dimension number is always the true size of the product.

## Povzetek

- Dimensioning is governed by SIST EN ISO 129-1. Every dimension appears exactly once, in mm without the unit, as the true size of the product; a chain must not be closed, a redundant dimension is auxiliary and in brackets.
- A dimension: extension lines, dimension line, terminators, dimension number (read from the bottom or from the right). Symbols: $\varnothing$, $R$, $S\varnothing$, $SR$, $\square$, chamfer $1 \times 45^\circ$.
- Systems: chain (the deviations add up), parallel from the datum, running, coordinate. We dimension functional dimensions directly from the functional datum.
- In a chain the worst-case deviation is $\Delta_\Sigma = \Delta_1 + \ldots + \Delta_n$.
- Angle: the dimension line is an arc centred at the vertex; $1^\circ = 60'$, $1' = 60''$. Taper $C = \frac{D - d}{L}$, $\tan\frac{\alpha}{2} = \frac{D - d}{2L}$; slope without division by $2$.

## Za izpit

You must be able to give:

- the elements of a dimension and the rules for drawing them according to SIST EN ISO 129-1;
- the rule that every dimension appears exactly once, and the role of the auxiliary dimension;
- the difference between a functional and a non-functional dimension, and the choice of the datum;
- the four systems of dimensioning with their advantages, and the derivation of how deviations add up in a chain;
- the dimensioning of angles, tapers and slopes, and the relationship between the taper and the angle.

### Task 1

A support rail for a rack has six holes: the first is $20\,\mathrm{mm}$ from the left edge, followed by spacings of $30$, $30$, $30$, $30$ and $30\,\mathrm{mm}$. Every dimension is made to $\pm 0.1\,\mathrm{mm}$. The rail fits onto six locating pins, and the position of each hole from the left edge must be accurate to $\pm 0.2\,\mathrm{mm}$, while the distance between neighbouring holes must be accurate to $\pm 0.2\,\mathrm{mm}$. (a) Does chain dimensioning meet both requirements? (b) Does parallel dimensioning from the left edge meet them? (c) In which system is the total distance from the first to the last hole the most accurate?

**Rešitev:**

1. Position of the last hole: $20 + 5 \cdot 30 = 170\,\mathrm{mm}$.
2. (a) Chain: there are $6$ dimensions up to the last hole, $\Delta_\Sigma = 6 \cdot 0.1 = 0.6\,\mathrm{mm} > 0.2\,\mathrm{mm}$. The first requirement already fails at the third hole ($3 \cdot 0.1 = 0.3$). The distance between neighbours is one dimension, $\pm 0.1$, which is acceptable.
3. (b) Parallel: the position of each hole is one dimension, $\pm 0.1\,\mathrm{mm}$, which is acceptable. The distance between neighbours is the difference of two dimensions, $\pm 0.2\,\mathrm{mm}$, which is just within the permitted limit.
4. (c) The distance from the first to the last hole is $150\,\mathrm{mm}$. In a chain it has $5$ dimensions, $\pm 0.5\,\mathrm{mm}$; in parallel it is the difference of two dimensions, $\pm 0.2\,\mathrm{mm}$. It would be most accurate if we dimensioned it directly ($\pm 0.1$), for example with the datum at the first hole.
5. Answer: chain dimensioning is not sufficient, parallel dimensioning from the left edge meets both requirements. If the distance between the first and the last hole also matters, a datum at the axis of the first hole is better.

### Task 2

Justify why a chain of dimensions on a drawing must not be closed. Explain what an auxiliary dimension is and how we write it, and use an example to explain why functional dimensions must not be calculated from other dimensions.

**Rešitev:**

1. Every manufactured dimension deviates from the nominal one within its limits. In a closed chain one dimension is determined by the others, so the requirements for it can be contradictory: a part that satisfies all the sections can violate the overall dimension.
2. The solution is that one link of the chain remains undimensioned or is an **auxiliary dimension** in brackets, for example $(40)$. An auxiliary dimension is information for the reader of the drawing and is not inspected.
3. A functional dimension calculated as the difference of two dimensions gets the sum of their deviations (the derivation for a chain). Example: the taper of the stopper as $40 - 8$ has $\pm 0.2$ instead of $\pm 0.1$.
4. We therefore choose a non-functional dimension as the remainder of the chain and dimension the functional ones directly from the functional datum.

### Task 3

A spindle has a taper of $1 : 5$ with a larger diameter of $30\,\mathrm{mm}$ and a length of $25\,\mathrm{mm}$. Calculate the smaller diameter, the taper angle and the setting angle in degrees, minutes and seconds. Then explain which three pieces of data you would write on the drawing.

**Rešitev:**

1. $d = D - C L = 30 - 0.2 \cdot 25 = 25\,\mathrm{mm}$.
2. $\tan\dfrac{\alpha}{2} = \dfrac{0.2}{2} = 0.1$, so $\dfrac{\alpha}{2} \approx 5.7106^\circ$; $0.7106 \cdot 60 = 42.64$, so $42'$ and $0.64 \cdot 60 \approx 38''$: $5^\circ 42' 38''$.
3. $\alpha \approx 11.4212^\circ$; $0.4212 \cdot 60 = 25.27$ and $0.27 \cdot 60 \approx 16$: $11^\circ 25' 16''$.
4. On the drawing we write $\varnothing 30$, the length $25$ and a taper of $1 : 5$ with the taper symbol. We do not write the smaller diameter and the angle, because they would be redundant (a closed chain), or we write them only as auxiliary dimensions in brackets.
5. Answer: $d = 25\,\mathrm{mm}$, $\alpha = 11^\circ 25' 16''$, setting angle $5^\circ 42' 38''$.

## Drugače: Korak za korakom s številkami

Let us dimension a plate $90 \times 50$ with three holes $\varnothing 8$ step by step, from the function of the part to the numbers on the drawing.

1. *Function.* The plate is screwed onto a stand that has three locating pins at distances of $20$, $45$ and $70\,\mathrm{mm}$ from the left stop. The functional dimensions are therefore the positions of the holes from the left edge.
2. *Datum.* The left edge, because it rests against the stop.
3. *System.* Parallel or running: $0$, $20$, $45$, $70$ on one dimension line. The deviation of each hole is one dimension.
4. *Height of the holes.* All are at the same height, $25\,\mathrm{mm}$ from the bottom edge: one dimension is enough, since they are on the same axis.
5. *Diameter.* $3 \times \varnothing 8$, once, not at every hole.
6. *Outline.* $90$ and $50$. We do not dimension the remainder on the right $90 - 70 = 20$, because it would close the chain.

Result: seven numbers on the drawing ($90$, $50$, $20$, $45$, $70$, $25$, $3 \times \varnothing 8$) describe the plate completely and without contradiction.

## Drugače: Uporaba v stroki

- *Machine shop.* From a dimensioned taper the turner immediately sees by how much to swivel the compound slide. If the taper is given by an angle in decimal degrees, the turner converts it to degrees and minutes, because the scale on the slide has divisions in degrees, and a more precise one also in minutes.
- *Quality control.* The inspector measures from the same datum as the one used for dimensioning. With parallel dimensioning they therefore place the part with its reference surface on a surface plate and measure all the positions from it.
- *CNC and CAD.* Coordinate dimensioning translates directly into the machine program. Modern modellers transfer the dimensions from the 3D model to the drawing, but the choice of datums and functional dimensions remains the designer's decision.
- *Laboratory equipment.* Ground glass joints, stoppers and stopcocks have a standardised taper of $1 : 10$, so parts from different manufacturers fit together. The drawing of a new part must dimension the taper in the same way as the standard specifies it.

## Drugače: Bolj natančno

The sum $\Delta_1 + \ldots + \Delta_n$ is the **worst case**: all the dimensions would have to deviate to their extreme limits in the same direction at the same time. In series production the deviations are random and partly cancel out. If they are independent of one another, the probable deviation of the sum is approximately

$$\Delta_\mathrm{s} = \sqrt{\Delta_1^2 + \Delta_2^2 + \ldots + \Delta_n^2}$$

For the six dimensions of $\pm 0.1\,\mathrm{mm}$ each from Task 1 the worst case is $\pm 0.6\,\mathrm{mm}$, while the statistical estimate is $0.1 \cdot \sqrt{6} \approx 0.245\,\mathrm{mm}$. The estimate grows with the square root of the number of dimensions, not linearly.

The statistical calculation allows wider deviations of individual dimensions and thus cheaper manufacture, but only for large series and with a controlled process; an individual part can still fall outside the estimate. Where a mistake would endanger safety, designers calculate with the worst case. How deviations are written as tolerances and how two parts together form a fit is the topic of the next lesson.

## Preveri se

? Which element is not one of the parts of a dimension?
- extension line
~ The extension line carries the edge of the object to the dimension line and is part of every dimension.
- terminator
~ A terminator (arrowhead, stroke or dot) ends the dimension line.
+ centre line
- dimension number
~ The dimension number is an essential part of a dimension: it gives the size.
> The centre line is the axis of symmetry of the object; we must not use it as a dimension line.

? Five holes are dimensioned in a chain, each dimension to $\pm 0.05\,\mathrm{mm}$, the first from the edge. What is the maximum deviation of the position of the fifth hole from the edge?
- $\pm 0.05\,\mathrm{mm}$
~ This would hold for parallel dimensioning; in a chain the deviations add up.
- $\pm 0.20\,\mathrm{mm}$
~ There are five dimensions up to the fifth hole, not four: you must also count the dimension from the edge to the first hole.
+ $\pm 0.25\,\mathrm{mm}$
> $\Delta_\Sigma = 5 \cdot 0.05 = 0.25\,\mathrm{mm}$.

? A designer writes the functional length of a slot as the difference of two other dimensions. What is the consequence?
- The slot will be more accurate, because two dimensions were dimensioned.
~ More dimensions do not mean greater accuracy; the calculated dimension gets the deviations of both.
+ The permitted deviation of the slot increases to the sum of the deviations of the two dimensions.
- There are no consequences if both dimensions are correct.
~ The nominal dimensions are correct, but the manufactured dimensions deviate; this deviation is passed on to the slot.
> A length that is a difference of dimensions has, in the worst case, the deviation $\Delta_1 + \Delta_2$, so we dimension functional dimensions directly.

? A student calculates the setting angle for a taper of $1 : 20$: “1) $C = 0.05$. 2) $\tan\frac{\alpha}{2} = 0.05$. 3) $\frac{\alpha}{2} \approx 2.86^\circ$. 4) I swivel the compound slide by $2^\circ 52'$.” Which step is wrong?
- Step 1.
~ The ratio $1 : 20$ really is $0.05$.
+ Step 2.
- Step 3.
~ Step 3 calculates the arctangent from step 2 correctly; the mistake is earlier.
- Step 4.
~ The conversion of $2.86^\circ$ to $2^\circ 52'$ is correct; the mistake is earlier.
> For a taper $\tan\frac{\alpha}{2} = \frac{C}{2} = 0.025$, so $\frac{\alpha}{2} \approx 1.43^\circ = 1^\circ 26'$. The student confused a taper with a slope.

? The drawing of a housing is at a scale of $1 : 2$. An edge that is $35\,\mathrm{mm}$ long on paper has to be dimensioned. Which dimension number do you write?
- $35$
~ The dimension number is not the length on paper; it is the true size of the product.
- $17.5$
~ A scale of $1 : 2$ means a reduced drawing, so the true edge is longer, not shorter.
+ $70$
> At a scale of $1 : 2$ the drawing is half the size of the product, so the edge is $70\,\mathrm{mm}$ long; this is the number we write.

:::simboli
\Delta_\Sigma | maximum deviation at the end of the chain | \Delta_\Sigma = \Delta_1 + \Delta_2 + \ldots + \Delta_n | mm
\Delta_1, \Delta_2, \Delta_n | deviations of the individual dimensions | | mm
\Delta_\mathrm{s} | statistical estimate of the deviation of the chain | | mm
C | taper (rate of taper) | C = \frac{D - d}{L} | – | written $1 : x$
D | larger diameter of the taper | | mm
d | smaller diameter of the taper | d = D - C L | mm
L | length of the taper | | mm
\alpha | taper angle | | ^\circ | the setting angle is $\alpha/2$
x | coordinate of a hole | x = r\cos\varphi | mm
y | coordinate of a hole | y = r\sin\varphi | mm
r | radius of the pitch circle | | mm
\varphi | angle of the position of a hole | | ^\circ
:::
