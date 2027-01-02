---
izvirnik: 562944cabbc3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

An elderly patient is getting up from a chair. If they sit completely upright, they cannot stand up until they lean well forward. A nurse carrying a heavy bag of instruments in one hand involuntarily leans to the other side.

The **centre of gravity** is the point at which we can imagine the whole weight of a body to act. In both cases the body moves it, without thinking, over the base of support, that is, over the feet. Otherwise the weight makes the body rotate and the person falls. In mechanics you need it wherever you replace a distributed weight or an area with a single force or a single point: for the reactions of beams, for tipping over, for the bending of cross-sections and for calculating the volumes of solids of revolution.

## Razlaga

**1. A tempting shortcut.** An orthopaedic wrist brace has an L-shaped cross-section. It is $60\,\text{mm}$ wide and $50\,\text{mm}$ high, and both legs are $10\,\text{mm}$ thick. Where is the centroid of this shape? A quick answer would be: in the middle, between the extreme points, that is at $x = 30\,\text{mm}$, $y = 25\,\text{mm}$.

This point lies deep in the empty corner, $20\,\text{mm}$ to the right of the vertical leg and $15\,\text{mm}$ above the horizontal leg. The shortcut does not take into account **how much** material there is on each side.

:::premisli
Where will the centroid of the L-shape move relative to the middle of the outline: towards the long horizontal leg or away from it? Why?
---
Towards the horizontal leg and towards the corner where the legs meet. That is where most of the area is, and the centroid is “weighted” by area.
:::

**2. The correction: a weighted mean.** The centroid is an average of positions in which each part counts in proportion to how much of it there is. We divide the L into two rectangles:

| part | $A_i$ [mm²] | $x_i$ [mm] | $y_i$ [mm] |
|---|---|---|---|
| bottom leg $60 \times 10$ | 600 | 30 | 5 |
| vertical leg $10 \times 40$ | 400 | 5 | 30 |

The centroid of each rectangle is at its centre. We then multiply each position by the area, add up and divide by the total area:

$$x_T = \frac{\sum A_i x_i}{\sum A_i}$$

$$y_T = \frac{\sum A_i y_i}{\sum A_i}$$

$$x_T = \frac{600 \cdot 30 + 400 \cdot 5}{1000} = 20\,\text{mm}$$

$$y_T = \frac{600 \cdot 5 + 400 \cdot 30}{1000} = 15\,\text{mm}$$

The centroid is at $(20, 15)\,\text{mm}$: closer to the corner than the shortcut suggested, and just above the material. The product $A_i x_i$ is called the **first moment of area** about the $y$ axis. You know the same rule from the moments of forces: the resultant must have the same moment as all the parts together.

**3. Solids.** For a solid we weight by the volumes $V_i$ or the masses $m_i$ instead of areas. For a body made of a single material the geometric centroid (the centroid of the volume) coincides with the centre of mass. For composite shapes we use the known centroids of basic shapes and solids:

| shape | centroid, measured from the base |
|---|---|
| rectangle, cylinder | $h/2$ |
| triangle | $h/3$ |
| semicircle (radius $r$) | $\dfrac{4r}{3\pi}$ |
| hemisphere | $\dfrac{3r}{8}$ |
| cone | $h/4$ |

When a shape has an **axis of symmetry**, the centroid lies on it. A medicine capsule is a cylinder with two hemispheres; its centroid is at its centre, without any calculation.

**4. Holes.** We treat a shape with a hole as a solid shape from which we *subtract* the hole. The area of the hole enters the sum with a negative sign. A hole pushes the centroid away from itself.

**5. The Pappus-Guldin theorems.** When we rotate a plane curve or shape about an axis in the same plane, we get a surface or solid of revolution. The centroid gives us its surface area or volume without integration.

- **First theorem (surface area).** A curve of length $s$ whose centroid is at a distance $r_T$ from the axis sweeps out a surface of area $A = 2\pi r_T \, s$.
- **Second theorem (volume).** A shape of area $A$ whose centroid is at a distance $r_T$ from the axis sweeps out a solid of volume $V = 2\pi r_T \, A$.

In words: multiply the length or the area by the distance the centroid travels in one revolution. The axis must not cross the shape.

:::premisli
We rotate a rectangle about an axis that is $2\,\text{cm}$ from its centroid, and then move it so that the distance is $4\,\text{cm}$. A classmate predicts that the volume of the tube quadruples because the radius has doubled. By what factor does it really increase?
---
It doubles. The area of the shape is the same, but in one revolution the centroid travels round a circle twice as long, $V = 2\pi r_T A$.
:::

## Rešeni primeri

### Example 1 (easier): the centre of gravity of a leg

In gait analysis we treat the leg as three parts on a line from the hip downwards. The thigh has a mass of $7.0\,\text{kg}$ and its centre of gravity $0.19\,\text{m}$ from the hip, the shank $3.2\,\text{kg}$ and $0.62\,\text{m}$, the foot $1.0\,\text{kg}$ and $0.90\,\text{m}$. Where is the centre of gravity of the whole outstretched leg?

**Podatki:** $m_1 = 7.0\,\text{kg}$, $x_1 = 0.19\,\text{m}$; $m_2 = 3.2\,\text{kg}$, $x_2 = 0.62\,\text{m}$; $m_3 = 1.0\,\text{kg}$, $x_3 = 0.90\,\text{m}$
**Iščemo:** the position of the centre of gravity $x_T$, measured from the hip

:::formula
$x_T = \dfrac{m_1 x_1 + m_2 x_2 + m_3 x_3}{m_1 + m_2 + m_3}$
:::

**Rešitev:**

1. Total mass: $7.0 + 3.2 + 1.0 = 11.2\,\text{kg}$.
2. First moments: $7.0 \cdot 0.19 = 1.33$; $3.2 \cdot 0.62 = 1.984$ and $1.0 \cdot 0.90 = 0.9$ (in kg·m).
3. Sum: $1.33 + 1.984 + 0.9 = 4.214\,\text{kg·m}$.
4. $x_T = 4.214 / 11.2 \approx 0.376\,\text{m}$.
5. Answer: the centre of gravity of the leg is approximately $0.38\,\text{m}$ below the hip, in the lower part of the thigh. It is not halfway along the leg, because the thigh is considerably heavier than the foot.

### Example 2: a plate with a screw hole

A bone plate is a rectangle $80\,\text{mm} \times 40\,\text{mm}$. A circular hole of radius $10\,\text{mm}$ is drilled in it, with its centre at $x = 60\,\text{mm}$, $y = 20\,\text{mm}$ (origin at the bottom left corner). Where is the centroid of the plate?

**Podatki:** $b = 80\,\text{mm}$, $h = 40\,\text{mm}$, $r = 10\,\text{mm}$, centre of the hole $(60, 20)\,\text{mm}$
**Iščemo:** the centroid $(x_T, y_T)$

:::formula
$x_T = \dfrac{A_1 x_1 - A_2 x_2}{A_1 - A_2}$, where $A_1$ is the full rectangle and $A_2$ the hole
:::

**Rešitev:**

1. The hole lies on the horizontal axis of symmetry of the rectangle, so $y_T = 20\,\text{mm}$.
2. Areas: $A_1 = 80 \cdot 40 = 3200\,\text{mm}^2$, $A_2 = \pi \cdot 10^2 \approx 314.16\,\text{mm}^2$.
3. First moments of area: $A_1 x_1 = 3200 \cdot 40 = 128000\,\text{mm}^3$, $A_2 x_2 \approx 314.16 \cdot 60 \approx 18850\,\text{mm}^3$.
4. We subtract the hole: $x_T \approx \dfrac{128000 - 18850}{3200 - 314.16} \approx \dfrac{109150}{2885.8} \approx 37.8\,\text{mm}$.
5. Answer: the centroid is at $(37.8,\ 20)\,\text{mm}$, $2.2\,\text{mm}$ to the left of the middle of the rectangle, that is, away from the hole.

### Example 3 (harder): a silicone ring

A silicone ring (pessary) has the shape of a torus: a circle of diameter $8\,\text{mm}$ is rotated about an axis that is $30\,\text{mm}$ from its centre. What are the surface area and the mass of the ring if the density of silicone is $1.1\,\text{g/cm}^3$?

**Podatki:** $r = 4\,\text{mm}$ (radius of the cross-section), $R = 30\,\text{mm}$ (distance of the centroid of the cross-section from the axis), $\rho = 1.1\,\text{g/cm}^3$
**Iščemo:** the surface area $A$ and the mass $m$

:::formula
$A = 2\pi R \cdot 2\pi r$, $\quad V = 2\pi R \cdot \pi r^2$, $\quad m = \rho V$
:::

**Rešitev:**

1. The centroid of the circumference and of the disc is at the centre, so in both theorems $r_T = R = 30\,\text{mm}$.
2. The path of the centroid in one revolution: $2\pi \cdot 30 \approx 188.5\,\text{mm}$.
3. First theorem: the perimeter of the cross-section is $2\pi \cdot 4 \approx 25.13\,\text{mm}$, so $A \approx 188.5 \cdot 25.13 \approx 4737\,\text{mm}^2$.
4. Second theorem: the area of the cross-section is $\pi \cdot 4^2 \approx 50.27\,\text{mm}^2$, so $V \approx 188.5 \cdot 50.27 \approx 9475\,\text{mm}^3 = 9.475\,\text{cm}^3$.
5. Mass: $m = 1.1 \cdot 9.475 \approx 10.4\,\text{g}$.
6. Answer: the ring has a surface area of approximately $47.4\,\text{cm}^2$ and a mass of approximately $10.4\,\text{g}$.

### Example 4: your turn – the centroid of a semicircle from a sphere

The second Pappus-Guldin theorem can also be used in reverse. A model of the eyeball is a sphere of radius $12\,\text{mm}$. It is formed by rotating a semicircle about its diameter. From the known volume of the sphere, work out how far from the diameter the centroid of the semicircle is.

**Podatki:** $r = 12\,\text{mm}$, $V = \dfrac{4}{3}\pi r^3$ (sphere), the shape is a semicircle of area $A = \dfrac{\pi r^2}{2}$
**Iščemo:** the distance of the centroid of the semicircle from the diameter $r_T$

:::formula
$V = 2\pi r_T A \;\Rightarrow\; r_T = \dfrac{V}{2\pi A}$
:::

**Rešitev:**

1. Volume of the sphere: $V = \dfrac{4}{3}\pi \cdot 12^3 \approx 7238\,\text{mm}^3$.
2. Area of the semicircle: $A = \dfrac{\pi \cdot 12^2}{2} \approx 226.2\,\text{mm}^2$.
3. Calculate $r_T$ yourself and compare the result with the table in the explanation.

:::premisli
What is $r_T$?
---
$r_T = \dfrac{7238}{2\pi \cdot 226.2} \approx 5.09\,\text{mm}$. In general $r_T = \dfrac{4r}{3\pi} = \dfrac{4 \cdot 12}{3\pi} \approx 5.09\,\text{mm}$, which agrees with the table.
:::

## Pogoste napake

- **The centroid in the middle of the outline.** The midpoint between the extreme points is the true centroid only for symmetrical shapes. For the L-shape it is off by $10\,\text{mm}$ in both directions. Always weight by area or mass.
- **A plain average instead of a weighted one.** Anyone who averages only the centres of the parts, $\frac{x_1 + x_2}{2}$, assumes that the parts are equally large. Multiply each position by its area.
- **The hole added.** The area of the hole goes into the numerator *and* the denominator with a minus sign. If you add it, the centroid moves towards the hole instead of away from it.
- **The centroid is always inside the material.** For a ring it is in the empty centre; for a high jumper arching over the bar it can be below the bar, outside the body. The centroid is a calculated point, not a piece of material.
- **The wrong distance in Pappus-Guldin.** The theorem takes the distance of the *centroid* of the shape from the axis, not the distance of its edge. Also, do not forget the factor $2\pi$: the path of the centroid is a full circle.
- **A triangle at half the height.** The centroid of a triangle is $h/3$ from the base (or $2h/3$ from the apex), because there is more area at the bottom.

## Povzetek

- The centre of gravity is the point at which we imagine the whole weight to act; a body is stably supported if its centre of gravity is above the base of support.
- Composite shape: $x_T = \dfrac{\sum A_i x_i}{\sum A_i}$ (for solids $V_i$ or $m_i$); holes have a negative area.
- An axis of symmetry contains the centroid. Known centroids: triangle $h/3$, semicircle $4r/(3\pi)$, hemisphere $3r/8$, cone $h/4$.
- The middle of the outline and a plain average of the centres of the parts are wrong shortcuts.
- Pappus-Guldin: surface area of revolution $A = 2\pi r_T s$, volume of revolution $V = 2\pi r_T A$; $r_T$ is the distance of the centroid of the curve or shape from the axis.

## Za izpit

You need to be able to explain:
- the definition of the centroid and of the first moment of area, and the formulas $x_T = \dfrac{\sum A_i x_i}{\sum A_i}$, $y_T = \dfrac{\sum A_i y_i}{\sum A_i}$ (for solids with $V_i$ or $m_i$);
- the integral form $x_T = \dfrac{1}{A}\int_A x\,\mathrm{d}A$, and when the geometric centroid coincides with the centre of mass;
- that the centroid lies on an axis of symmetry, and that a hole enters the numerator and the denominator with a negative area;
- the centroids of the basic shapes: triangle $h/3$, semicircle $\dfrac{4r}{3\pi}$, hemisphere $\dfrac{3r}{8}$, cone $h/4$;
- both Pappus-Guldin theorems, with the condition that the axis lies in the plane of the shape and does not cross it, and the proof of the second theorem.

### Task 1

A steel plate consists of a rectangle with vertices $(0, 0)$, $(120, 0)$, $(120, 80)$, $(0, 80)$ and a right-angled triangle with vertices $(120, 0)$, $(180, 0)$, $(120, 80)$; all dimensions are in mm. A circular hole of radius $20\,\text{mm}$ with its centre at $(40, 40)$ is drilled in the rectangle. (a) Find the centroid of the plate. (b) The shape is rotated about the $y$ axis (the left side of the rectangle). What is the volume of the resulting solid of revolution?

**Rešitev:**

1. Areas: rectangle $A_1 = 120 \cdot 80 = 9600\,\text{mm}^2$, triangle $A_2 = \dfrac{60 \cdot 80}{2} = 2400\,\text{mm}^2$, hole $A_3 = \pi \cdot 20^2 \approx 1256.6\,\text{mm}^2$.
2. Centroids of the parts: rectangle $(60, 40)$, hole $(40, 40)$. The centroid of the triangle is a third of each shorter side away from the right angle: $x_2 = 120 + \dfrac{60}{3} = 140\,\text{mm}$, $y_2 = \dfrac{80}{3} \approx 26.67\,\text{mm}$.
3. Total area (we subtract the hole): $A \approx 9600 + 2400 - 1256.6 = 10743.4\,\text{mm}^2$.
4. First moment of area about the $y$ axis: $9600 \cdot 60 + 2400 \cdot 140 - 1256.6 \cdot 40 \approx 576000 + 336000 - 50265 = 861735\,\text{mm}^3$.
5. First moment of area about the $x$ axis: $9600 \cdot 40 + 2400 \cdot \dfrac{80}{3} - 1256.6 \cdot 40 \approx 384000 + 64000 - 50265 = 397735\,\text{mm}^3$.
6. $x_T \approx \dfrac{861735}{10743.4} \approx 80.2\,\text{mm}$ and $y_T \approx \dfrac{397735}{10743.4} \approx 37.0\,\text{mm}$.
7. Is it sensible? Without the hole we would have $x_T = \dfrac{912000}{12000} = 76\,\text{mm}$; the hole on the left pushes the centroid to the right, away from itself.
8. The $y$ axis lies in the plane of the shape and does not cross it (it only touches the edge), so the second theorem holds with $r_T = x_T$: $V = 2\pi x_T A = 2\pi \cdot 861735 \approx 5.414 \cdot 10^6\,\text{mm}^3$.
9. Answer: the centroid is at approximately $(80.2,\ 37.0)\,\text{mm}$; the solid of revolution has a volume of approximately $5414\,\text{cm}^3$. The product $x_T A$ is simply the first moment from step 4, so for the volume there is no need to calculate the centroid separately.

### Task 2

State both Pappus-Guldin theorems precisely, with the conditions under which they hold. Prove the second theorem and, using the example of a circle rotated about its own diameter, justify why the axis must not cross the shape.

**Rešitev:**

1. First theorem: a plane curve of length $s$, rotated through a full revolution about an axis in the same plane, sweeps out a surface of area $A = 2\pi r_T\, s$; $r_T$ is the distance of the centroid of the *curve* from the axis.
2. Second theorem: a plane shape of area $A$, rotated through a full revolution about an axis in the same plane, sweeps out a solid of volume $V = 2\pi r_T\, A$; $r_T$ is the distance of the centroid of the *shape* from the axis.
3. The conditions: the axis lies in the plane of the curve or shape and does not cross it (the whole shape is on one side of the axis; its edge may touch it).
4. Proof: let the axis of rotation be the $x$ axis and let the shape lie in $y \geq 0$. A small piece $\mathrm{d}A$ at a distance $y$ from the axis sweeps out a thin ring of length $2\pi y$ and cross-section $\mathrm{d}A$ during the rotation, that is, of volume $\mathrm{d}V = 2\pi y\,\mathrm{d}A$.
5. We add up over the shape: $V = 2\pi \int_A y\,\mathrm{d}A$. By the definition of the centroid $\int_A y\,\mathrm{d}A = y_T A$, so $V = 2\pi y_T A$.
6. A circle of radius $r$ about a diameter: the centroid of the circle lies on the axis, $r_T = 0$, and the theorem would give $V = 0$. In reality we get a sphere of volume $\dfrac{4}{3}\pi r^3$.
7. The reason: for a shape on both sides of the axis, $y$ has a negative sign on one side in the integral $\int_A y\,\mathrm{d}A$, while the volume of the ring depends on $|y|$. The contributions cancel in the integral but not in the solid; moreover, the two halves sweep out the same solid.
8. Correct use: we rotate only the semicircle on one side of the axis, $r_T = \dfrac{4r}{3\pi}$, $A = \dfrac{\pi r^2}{2}$: $V = 2\pi \cdot \dfrac{4r}{3\pi} \cdot \dfrac{\pi r^2}{2} = \dfrac{4}{3}\pi r^3$.

### Task 3

Derive the position of the centroid of a triangle with base $b$ and height $h$, measured from the base. Then use the second Pappus-Guldin theorem to derive the volume of a cone of radius $r$ and height $h$, and calculate the mass of a steel cone with $r = 30\,\text{mm}$, $h = 80\,\text{mm}$ and density $7.85\,\text{g/cm}^3$.

**Rešitev:**

1. We measure the $y$ axis from the base towards the apex. At height $y$ the width of the triangle is, by similarity, $b\left(1 - \dfrac{y}{h}\right)$, and a horizontal strip has the area $\mathrm{d}A = b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y$.
2. Area: $A = \int_0^h b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y = bh - \dfrac{bh}{2} = \dfrac{bh}{2}$.
3. First moment: $\int_0^h y\, b\left(1 - \dfrac{y}{h}\right)\mathrm{d}y = \dfrac{bh^2}{2} - \dfrac{bh^2}{3} = \dfrac{bh^2}{6}$.
4. $y_T = \dfrac{bh^2/6}{bh/2} = \dfrac{h}{3}$. The result does not depend on how the apex is shifted along the base, because the width of the strip depends only on $y$.
5. A cone is formed when a right-angled triangle with shorter sides $r$ and $h$ is rotated about the side $h$. With respect to this side the “base” is $h$ and the “height” is $r$, so the centroid is at a distance $r_T = \dfrac{r}{3}$ from the axis.
6. The axis is a side of the shape and does not cross it: $V = 2\pi \cdot \dfrac{r}{3} \cdot \dfrac{rh}{2} = \dfrac{\pi r^2 h}{3}$.
7. Numerically: $V = \dfrac{\pi \cdot 30^2 \cdot 80}{3} \approx 75398\,\text{mm}^3 \approx 75.4\,\text{cm}^3$.
8. Mass: $m = 7.85 \cdot 75.4 \approx 592\,\text{g}$.
9. Answer: the centroid of a triangle is $\dfrac{h}{3}$ from the base; a cone has the volume $\dfrac{\pi r^2 h}{3}$, and the steel cone with the given dimensions has approximately $75.4\,\text{cm}^3$ and a mass of approximately $0.59\,\text{kg}$.

## Drugače: Kot zgodba

An engineer in a medical devices company receives a complaint: a new crutch keeps tipping over on its stand by the bed. The crutch consists of three parts: a light aluminium tube, a heavy rubber tip at the bottom and a plastic handle. The designer placed the stand at half the length of the crutch, “in the middle”.

The engineer divides the crutch into parts, writes down the mass of each and the position of its own centre of gravity, multiplies and adds up. It turns out that the centre of gravity is considerably lower than the middle, because the rubber tip is heavy. The stand supported the crutch far from its centre of gravity, so the weight makes it rotate and the heavier end with the tip swings down.

Then she also thinks of the paint shop: how much paint will be needed for the handle, which is a solid of revolution? Instead of integrating, she multiplies the length of the outline of the handle by the path of the centroid of that outline around the axis and gets the surface area. The same idea, a weighted mean, solves both problems for her.

## Drugače: Korak za korakom s številkami

The procedure for a composite shape, using a T-section as an example: a top flange $60 \times 10\,\text{mm}$ on a web $10 \times 40\,\text{mm}$.

1. Set up a coordinate system; let the $y$ axis be the axis of symmetry, and measure $y$ from the bottom edge. By symmetry $x_T = 0$.
2. Divide into basic shapes and write down the areas: flange $600\,\text{mm}^2$, web $400\,\text{mm}^2$.
3. Write down the centroids of the parts: flange $y_1 = 45\,\text{mm}$, web $y_2 = 20\,\text{mm}$.
4. First moments of area: $600 \cdot 45 = 27000$ and $400 \cdot 20 = 8000$ (in mm³).
5. Divide by the total area: $y_T = 35000 / 1000 = 35\,\text{mm}$.
6. Check that it is sensible: the result must be between $y_2$ and $y_1$ and closer to the larger part. Indeed, $35$ is closer to $45$ than to $20$.

## Drugače: Bolj natančno

For a continuous area the sum becomes an integral: $x_T = \dfrac{1}{A}\int_A x\,\mathrm{d}A$, $y_T = \dfrac{1}{A}\int_A y\,\mathrm{d}A$; for a solid we replace $\mathrm{d}A$ with $\mathrm{d}V$ or $\rho\,\mathrm{d}V$.

Proof of the second theorem: a small piece $\mathrm{d}A$ at a distance $y$ from the axis sweeps out a ring of volume $2\pi y\,\mathrm{d}A$ during the rotation. We add up: $V = 2\pi \int_A y\,\mathrm{d}A = 2\pi y_T A$. We prove the first theorem in the same way with an element of the curve $\mathrm{d}s$, which sweeps out a strip of area $2\pi y\,\mathrm{d}s$. The condition is that the axis does not cross the shape, otherwise the contributions from the two sides of the axis would cancel.

## Preveri se

? A T-section: a flange $90 \times 10\,\text{mm}$ rests on a web $10 \times 30\,\text{mm}$. How high above the bottom edge is the centroid?
- $20\,\text{mm}$
~ This is the middle of the total height $40\,\text{mm}$, which would be right only if the material were uniformly distributed over the height.
- $25\,\text{mm}$
~ This is the plain average $\frac{35 + 15}{2}$. The flange has a larger area and must count for more.
+ $30\,\text{mm}$
- $35\,\text{mm}$
~ This is the centroid of the flange alone. The web pulls the overall centroid down.
> $y_T = \dfrac{900 \cdot 35 + 300 \cdot 15}{1200} = 30\,\text{mm}$.

? During a balance test a physiotherapist says that the patient's centre of gravity is “outside the base of support”. What does this mean?
- The patient's feet are too far apart.
~ The base of support is between the feet; a wider stance enlarges it, which improves the balance rather than making it worse.
+ The vertical line through the point at which we imagine the whole weight to act does not pass through the area between the feet, so the weight makes the patient rotate.
- The patient's centre of gravity is outside the body.
~ The centre of gravity can be outside the body (when bending over), but this is not the same as outside the base of support. What matters is its position relative to the feet.
> A body is stable when its centre of gravity is above the base of support. If it is not, the weight creates a moment about the edge of the support.

? A triangle, a rectangle and a semicircle have the same height $h$ (the semicircle has radius $h$ and rests on its diameter). Order them by the height of the centroid above the base, from the lowest to the highest.
- semicircle, rectangle, triangle
~ You get this if you give the triangle $2h/3$, measured from the apex instead of from the base. From the base it is $h/3$.
+ triangle, semicircle, rectangle
- all the same, at $h/2$
~ $h/2$ holds only for the rectangle. The triangle and the semicircle have more area at the bottom, so the centroid is lower.
> Triangle $h/3 \approx 0.33h$, semicircle $\dfrac{4h}{3\pi} \approx 0.42h$, rectangle $0.5h$.

? We drill a hole in a rectangular plate to the right of its centre. What happens to the centroid?
- It stays at the centre because the rectangle is symmetrical.
~ With the hole the shape is no longer symmetrical about the vertical axis, so the centroid moves.
- It moves to the right, towards the hole.
~ You get this if you add the area of the hole. A hole is removed material, so it has a negative area.
+ It moves to the left, away from the hole.
> There is material missing on the right, so the left side prevails. The centroid moves away from the hole.

? A rectangle with sides $2\,\text{cm}$ (horizontal) and $10\,\text{cm}$ (parallel to the axis) is rotated about a vertical axis. The nearer side is $3\,\text{cm}$ from the axis. What is the volume of the resulting tube?
- approximately $377\,\text{cm}^3$
~ You took the distance of the nearer edge ($3\,\text{cm}$), but the theorem takes the distance of the centroid of the shape.
- approximately $251\,\text{cm}^3$
~ You forgot the factor $2$: the path of the centroid is the full circle $2\pi r_T$, not $\pi r_T$.
+ approximately $503\,\text{cm}^3$
- approximately $628\,\text{cm}^3$
~ You took the distance of the farther edge ($5\,\text{cm}$). The centroid of the shape is in the middle, at $4\,\text{cm}$.
> $r_T = 4\,\text{cm}$, $A = 20\,\text{cm}^2$, $V = 2\pi \cdot 4 \cdot 20 = 160\pi \approx 503\,\text{cm}^3$. Check: $\pi(5^2 - 3^2)\cdot 10 = 160\pi$.

:::simboli
x_T, y_T | coordinates of the centroid | x_T = \frac{\sum A_i x_i}{\sum A_i} | mm | for the leg in m
x_i, y_i | coordinates of the centroid of part $i$ | | mm
A_i | area of part $i$ | | mm^2 | a hole counts as negative
A_1 | area of the full rectangle | | mm^2
A_2 | area of the hole | A_2 = \pi r^2 | mm^2
x_1, x_2, x_3 | position of the centroid of an individual part (of the leg, the rectangle, the hole) | | m | for the plate in mm
m_1, m_2, m_3 | mass of a part of the leg | | kg
A | area of the shape or surface area of revolution | A = 2\pi r_T s | mm^2 | the meaning is clear from the theorem
V | volume of the solid of revolution | V = 2\pi r_T A | mm^3
r_T | distance of the centroid of the shape or curve from the axis | | mm
s | length of the curve being rotated | | mm
R | distance of the centre of the ring's cross-section from the axis | | mm
r | radius of the circle or cross-section | | mm
m | mass | m = \rho V | g
\rho | density | | g/cm^3
:::
