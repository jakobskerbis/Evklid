---
izvirnik: 712b7519c0a3
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

The weather forecast warns: “Hail with a diameter of up to $4\,\text{cm}$ is possible.” A hailstone with a diameter of $2\,\text{cm}$ has a mass of approximately $4\,\text{g}$. What is the mass of a hailstone that is only twice as wide? If you say $8\,\text{g}$, you are very wrong. You will find out the right answer in the explanation, when you meet the volume of a sphere.

You already know the areas of plane figures and the volumes of a cube and a cuboid. Now we extend this knowledge to the prism, pyramid, cylinder, cone and sphere. We place each new solid next to a relative that you already know and look at what is different.

Surface area tells you how much material you need to cover a solid: sheet metal for a tin can, canvas for a tent, paint for a wall. Volume tells you how much a solid “holds”: how much water fits into a pool, how much ice cream into a cone. Engineers, architects and cooks calculate these quantities every day.

## Razlaga

**1. Basic concepts.**

- The **surface area** $P$ of a solid is the sum of the areas of all its bounding surfaces. We measure it, for example, in $\text{cm}^2$ or $\text{m}^2$.
- The **volume** $V$ tells you how much space the solid takes up. We measure it, for example, in $\text{cm}^3$ or $\text{m}^3$ ($1\,\text{dm}^3 = 1\,\text{l}$).
- For a prism, pyramid, cylinder and cone we distinguish the **base** (area $S$), the **lateral surface** (area $S_p$) and the **height** $v$.

**2. Prism.** Two congruent parallel bases (polygons) are joined by lateral rectangles (in a right prism).

$$P = 2S + S_p \qquad V = S \cdot v$$

The lateral surface of a right prism consists of rectangles of height $v$. Its area is $S_p = o \cdot v$, where $o$ is the perimeter of the base.

**3. Pyramid next to prism.** There is only one difference from the prism: instead of the second base there is an apex. A pyramid has one base (a polygon), and its lateral faces are triangles that meet at the apex.

$$P = S + S_p \qquad V = \frac{S \cdot v}{3}$$

In a regular pyramid the lateral faces are congruent isosceles triangles. Their height is the **height of a lateral face** $v_s$. Pythagoras' theorem connects it with the height of the pyramid: in a regular square pyramid with base edge $a$ we have $v_s^2 = v^2 + \left(\frac{a}{2}\right)^2$.

**4. Cylinder next to prism.** A cylinder is a “round prism”: the same formula $V = S \cdot v$, except that the base is a circle with area $S = \pi r^2$. The bases are circles with radius $r$. The lateral surface, unrolled into a plane, is a rectangle with sides $2\pi r$ and $v$.

$$P = 2\pi r^2 + 2\pi r v = 2\pi r(r + v) \qquad V = \pi r^2 v$$

**5. Cone next to cylinder.** A cone is to a cylinder what a pyramid is to a prism: the top circle shrinks to an apex. The base is a circle with radius $r$. The lateral surface, unrolled into a plane, is a sector of a circle with radius $s$ (the **slant height of the cone**: the distance from the apex to the edge of the base circle). We have $s^2 = r^2 + v^2$.

$$P = \pi r^2 + \pi r s \qquad V = \frac{\pi r^2 v}{3}$$

In the simulation below (“Surface area and volume of solids”) choose the cone and switch on “show the net”. Increase the height and watch how the sector that forms the lateral surface changes.

:::premisli
Why does the lateral surface area of a cone contain $s$ and not the height $v$?
---
The lateral surface lies at a slant from the apex to the edge. When you unroll it, it is a sector with radius $s$. The height $v$ is a distance inside the cone; it does not appear on the lateral surface.
:::

**6. Sphere next to cylinder.** A sphere has neither a base nor a lateral surface, so we cannot unroll it into a plane. Let us place it in a cylinder that just touches it (radius $r$, height $2r$): the sphere takes up exactly $\frac{2}{3}$ of its volume.

$$P = 4\pi r^2 \qquad V = \frac{4\pi r^3}{3}$$

:::premisli
Let us return to the hail. The diameter of a hailstone doubles. How many times does its volume (and so its mass) increase?
---
Eight times, because the volume contains $r^3$ and $2^3 = 8$. A hailstone with a diameter of $4\,\text{cm}$ has a mass of about $8 \cdot 4\,\text{g} = 32\,\text{g}$, not $8\,\text{g}$. The surface area, however, increases only four times ($2^2 = 4$).
:::

**7. Comparison in a table.** Each new solid differs from its old relative in one thing.

| Solid | Volume |
|---|---|
| pyramid | $\frac{1}{3}$ of the prism |
| cone | $\frac{1}{3}$ of the cylinder |
| sphere | $\frac{2}{3}$ of the cylinder |

A pyramid has an apex at the top instead of a face, a cone an apex instead of a circle, and a sphere has no lateral surface. For the pyramid and the cone the comparison holds only for the same base and the same height. We compare the sphere with a cylinder that has the same radius and height $v = 2r$.

**8. Angles in solids.** Often a problem does not give the height but an angle, for example the slope of a roof. Then we look for a right-angled triangle in the solid and use trigonometric functions. You know the angle between a line and a plane from the lesson on lines and planes in space: it is the angle between the line and its orthogonal projection.

In a regular square pyramid with base edge $a$ the height $v$ falls to the centre of the square. From there two important line segments run along the base: to the midpoint of an edge and to a vertex. Each is one of the two shorter sides of a right-angled triangle whose other shorter side is $v$:

| shorter side | hypotenuse | angle |
|---|---|---|
| $\frac{a}{2}$ | $v_s$ | $\alpha$ |
| $\frac{a\sqrt{2}}{2}$ | $l$ | $\varphi$ |

The side $\frac{a}{2}$ reaches to the midpoint of an edge, $\frac{a\sqrt{2}}{2}$ to a vertex, and $l$ is the lateral edge. The angle at the base is the inclination of the lateral face $\alpha$ in the first triangle, and the inclination of the lateral edge $\varphi$ in the second.

The inclination of a lateral face is the angle between two planes. We measure it between two line segments that are both perpendicular to the common base edge: in the base this is $\frac{a}{2}$, in the lateral face $v_s$. That is why it involves $v_s$ and not the lateral edge. From the table we read off $\tan\alpha = \frac{2v}{a}$ and $\tan\varphi = \frac{2v}{a\sqrt{2}}$. Because half the diagonal is longer than half the edge, a lateral edge is always less steep than a lateral face: $\varphi < \alpha$.

In a cone the axial section is an isosceles triangle with equal sides $s$ and base $2r$. The slant height makes an angle $\alpha$ with the base, for which $\cos\alpha = \frac{r}{s}$ and $\tan\alpha = \frac{v}{r}$. The angle at the apex of the axial section is $180^\circ - 2\alpha$.

## Rešeni primeri

### Example 1 (easier): a regular square pyramid

The base edge of a regular square pyramid is $a = 6\,\text{cm}$ and its height is $v = 4\,\text{cm}$. Calculate the volume and the surface area.

**Podatki:** base edge $a = 6\,\text{cm}$, height $v = 4\,\text{cm}$, the base is a square
**Iščemo:** the volume $V$ and the surface area $P$

:::formula
$V = \dfrac{S \cdot v}{3}$, $P = S + S_p$, $v_s^2 = v^2 + \left(\dfrac{a}{2}\right)^2$
:::

**Rešitev:**

1. **The base** is a square: $S = 6^2 = 36\,\text{cm}^2$.
2. **Volume:** $V = \dfrac{S \cdot v}{3} = \dfrac{36 \cdot 4}{3} = 48\,\text{cm}^3$.
3. For the surface area we need the lateral surface, so the height of a lateral face. The right-angled triangle with shorter sides $v = 4$ and $\frac{a}{2} = 3$ has the hypotenuse $v_s$: $v_s = \sqrt{4^2 + 3^2} = \sqrt{25} = 5\,\text{cm}$. Why half the edge? The height of the pyramid falls to the centre of the square, which is $\frac{a}{2}$ from the midpoint of an edge.
4. One lateral face is a triangle: $\dfrac{a \cdot v_s}{2} = \dfrac{6 \cdot 5}{2} = 15\,\text{cm}^2$. The lateral surface has 4 such faces: $S_p = 60\,\text{cm}^2$.
5. **Surface area:** $P = S + S_p = 36 + 60 = 96\,\text{cm}^2$.
6. Answer: the pyramid has a volume of $48\,\text{cm}^3$ and a surface area of $96\,\text{cm}^2$.

### Example 2: a cylinder and a cone

a) A cylinder has radius $r = 3\,\text{cm}$ and height $v = 8\,\text{cm}$. Calculate $V$ and $P$.

b) A cone has $r = 3\,\text{cm}$ and $v = 4\,\text{cm}$. Calculate $V$ and $P$.

**Podatki:** cylinder $r = 3\,\text{cm}$, $v = 8\,\text{cm}$; cone $r = 3\,\text{cm}$, $v = 4\,\text{cm}$
**Iščemo:** the volume $V$ and the surface area $P$ of both solids

:::formula
Cylinder: $V = \pi r^2 v$, $P = 2\pi r(r + v)$. Cone: $s = \sqrt{r^2 + v^2}$, $V = \dfrac{\pi r^2 v}{3}$, $P = \pi r^2 + \pi r s$
:::

**Rešitev:**

a) Cylinder:

1. $V = \pi r^2 v = \pi \cdot 9 \cdot 8 = 72\pi \approx 226.19\,\text{cm}^3$, because the base is a circle with area $9\pi$.
2. $P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 11 = 66\pi \approx 207.35\,\text{cm}^2$, because we count two circles and the lateral surface.

b) Cone:

1. First the slant height: $s = \sqrt{r^2 + v^2} = \sqrt{9 + 16} = 5\,\text{cm}$. We need it for the lateral surface, because this lies “at a slant”.
2. $V = \dfrac{\pi \cdot 9 \cdot 4}{3} = 12\pi \approx 37.70\,\text{cm}^3$.
3. $P = \pi r^2 + \pi r s = 9\pi + 15\pi = 24\pi \approx 75.40\,\text{cm}^2$.
4. Answer: the cylinder has $V = 72\pi\,\text{cm}^3$ and $P = 66\pi\,\text{cm}^2$, the cone $V = 12\pi\,\text{cm}^3$ and $P = 24\pi\,\text{cm}^2$.

Notice: the cone has the same radius as the cylinder, but a smaller height. So here you cannot compare the volumes directly by $V_{\text{cone}} = \frac13 V_{\text{cylinder}}$. This holds only for equal heights.

### Example 3 (harder): an ice cream cone

An ice cream cone is a cone with radius $r = 3\,\text{cm}$ and height $v = 4\,\text{cm}$. On top is a hemisphere of ice cream with the same radius. What is the total volume, and what is the surface area that you see from the outside (the lateral surface of the cone and the surface of the hemisphere)?

**Podatki:** cone $r = 3\,\text{cm}$, $v = 4\,\text{cm}$ (hence $s = 5\,\text{cm}$ from Example 2); hemisphere $r = 3\,\text{cm}$
**Iščemo:** the total volume $V$ and the outer surface area $P$

:::formula
$V = \dfrac{\pi r^2 v}{3} + \dfrac{1}{2} \cdot \dfrac{4\pi r^3}{3}$, $P = \pi r s + \dfrac{1}{2} \cdot 4\pi r^2$
:::

**Rešitev:**

1. **Sketch.** The hemisphere lies on the circular base of the cone, so their circles coincide.
2. **Volume of the cone:** $12\pi\,\text{cm}^3$ (from Example 2).
3. **Volume of the hemisphere:** half of a sphere, $\dfrac12 \cdot \dfrac{4\pi \cdot 27}{3} = \dfrac12 \cdot 36\pi = 18\pi\,\text{cm}^3$.
4. **Together:** $V = 12\pi + 18\pi = 30\pi \approx 94.25\,\text{cm}^3$.
5. **Surface area from the outside.** The lateral surface area of the cone is $\pi r s = \pi \cdot 3 \cdot 5 = 15\pi$. The surface area of the hemisphere (without the circle at the bottom) is half the surface area of a sphere: $\dfrac12 \cdot 4\pi \cdot 9 = 18\pi$.
6. Together: $15\pi + 18\pi = 33\pi \approx 103.67\,\text{cm}^2$. We do not count the circular base of the cone, because it is covered with ice cream.
7. Answer: the cone with ice cream has a volume of $30\pi \approx 94.25\,\text{cm}^3$, and from the outside you see $33\pi \approx 103.67\,\text{cm}^2$.

### Example 4: your turn – a rain gauge

A rain gauge is a cylindrical container with an opening of radius $r = 8\,\text{cm}$. After a storm there is $0.5\,\text{l}$ of water in it. How many millimetres of rain fell, that is, how high is the water in the container?

**Podatki:** $r = 8\,\text{cm}$, $V = 0.5\,\text{l}$
**Iščemo:** the height of the water $v$ in millimetres

:::formula
$V = \pi r^2 v$, so $v = \dfrac{V}{\pi r^2}$
:::

**Rešitev:**

1. We convert the volume to $\text{cm}^3$ so that it matches the radius: $0.5\,\text{l} = 0.5\,\text{dm}^3 = 500\,\text{cm}^3$.
2. Area of the opening: $S = \pi r^2 = 64\pi \approx 201.1\,\text{cm}^2$.
3. Calculate the height $v$ yourself and convert it to millimetres.

:::premisli
What is $v$?
---
$v = \dfrac{500}{201.1} \approx 2.49\,\text{cm} \approx 25\,\text{mm}$. About $25\,\text{mm}$ of rain fell. Water in an upright cylinder stands as high as the layer of rain on flat ground, which is why we measure rain in millimetres.
:::

### Example 5: the roof of a tower

A tower has a square floor plan with edge $a = 8\,\text{m}$. The roof is a regular square pyramid, and its lateral faces are inclined to the horizontal plane at $60^\circ$. How high is the roof, how much roofing do we need, and at what angle are the lateral edges of the roof inclined?

**Podatki:** base edge $a = 8\,\text{m}$, inclination of a lateral face $\alpha = 60^\circ$
**Iščemo:** the height $v$, the lateral surface area $S_p$, the inclination of a lateral edge $\varphi$

:::formula
$\tan\alpha = \dfrac{v}{a/2}$, $\cos\alpha = \dfrac{a/2}{v_s}$, $S_p = 4 \cdot \dfrac{a \cdot v_s}{2}$, $\tan\varphi = \dfrac{v}{a\sqrt{2}/2}$
:::

**Rešitev:**

1. **Sketch.** The height $v$, half the edge $\frac{a}{2} = 4\,\text{m}$ and the height of a lateral face $v_s$ form a right-angled triangle. The angle $60^\circ$ is adjacent to the side $\frac{a}{2}$.
2. **Height:** $v = \dfrac{a}{2} \cdot \tan 60^\circ = 4\sqrt{3} \approx 6.93\,\text{m}$, because $v$ is the side opposite the angle.
3. **Height of a lateral face:** $v_s = \dfrac{a/2}{\cos 60^\circ} = \dfrac{4}{0.5} = 8\,\text{m}$, because $v_s$ is the hypotenuse.
4. **The roofing** covers the lateral surface (we do not cover the bottom of the roof): $S_p = 4 \cdot \dfrac{8 \cdot 8}{2} = 128\,\text{m}^2$.
5. **A lateral edge** is projected onto half the diagonal of the square: $\dfrac{a\sqrt{2}}{2} = 4\sqrt{2} \approx 5.66\,\text{m}$. So $\tan\varphi = \dfrac{4\sqrt{3}}{4\sqrt{2}} \approx 1.2247$ and $\varphi \approx 50.8^\circ$.
6. Answer: the roof is approximately $6.93\,\text{m}$ high, we need $128\,\text{m}^2$ of roofing, and the lateral edges are inclined at approximately $50.8^\circ$.

Notice: the edge is less steep than the face ($50.8^\circ < 60^\circ$), because its projection is longer.

## Pogoste napake

- **Forgotten factor $\frac13$.** For a cone with $r = 3\,\text{cm}$, $v = 4\,\text{cm}$ a student calculates $\pi \cdot 9 \cdot 4 = 36\pi$, as for a cylinder. That is the volume of the cylinder, but a cone narrows towards the apex and takes up only a third. Correction: for a pyramid and a cone divide by $3$.
- **Height instead of slant height.** “The lateral surface area of a cone is $\pi r v$, since $v$ is the height.” But the lateral surface lies at a slant, and when unrolled it is a sector with radius $s$. Correction: first $s = \sqrt{r^2 + v^2}$; for a pyramid, likewise, $v_s$ instead of $v$.
- **Diameter instead of radius.** For hail with a diameter of $4\,\text{cm}$ a student substitutes $r = 4$ and gets a volume eight times too large. Correction: first halve the diameter.
- **Wrong power.** “A sphere is round like a circle, so $r^2$.” But volume has three dimensions, so $r^3$. For $r = 6$ we have $r^3 = 216$, not $36$. Correction: surface area contains $r^2$, volume contains $r^3$.
- **Forgotten base.** A student calculates the surface area of a cylinder only as the lateral surface $2\pi r v$. But a tin can also has a bottom and a lid. Correction: a cylinder and a prism have two bases, a cone and a pyramid have one; leave it out only if the problem requires it (tent, ice cream cone).

## Povzetek

- **Surface area** is the sum of the areas of the bounding surfaces.
- **Volume** tells you how much space a solid takes up.

| Solid | $P$ | $V$ |
|---|:-:|:-:|
| prism | $2S + S_p$ | $S\,v$ |
| pyramid | $S + S_p$ | $\dfrac{S\,v}{3}$ |
| cylinder | $2\pi r(r+v)$ | $\pi r^2 v$ |
| cone | $\pi r(r+s)$ | $\dfrac{\pi r^2 v}{3}$ |
| sphere | $4\pi r^2$ | $\dfrac{4\pi r^3}{3}$ |

- For a cone $s = \sqrt{r^2+v^2}$.
- For composite solids calculate each part separately and check which surfaces are really on the outside.

You calculate **angles** in solids in right-angled triangles that contain the height:

- the inclination of a lateral face with $\frac{a}{2}$ and $v_s$;
- the inclination of a lateral edge with half the diagonal;
- the inclination of the slant height of a cone with $r$ and $s$.

## Ponovitev

**Formule**
- prism: $P = 2S + S_p$, $V = S\,v$ (learn by heart)
- pyramid: $P = S + S_p$, $V = \dfrac{S\,v}{3}$ (learn by heart)
- cylinder: $P = 2\pi r(r+v)$, $V = \pi r^2 v$ (learn by heart)
- cone: $P = \pi r(r+s)$, $V = \dfrac{\pi r^2 v}{3}$ (learn by heart)
- cone: $s = \sqrt{r^2+v^2}$ (learn by heart)
- sphere: $P = 4\pi r^2$, $V = \dfrac{4\pi r^3}{3}$ (on the formula sheet)

**Postopek**
1. Sketch the solid and label the given quantities.
2. Calculate the missing height or slant height ($s$, $v_s$) with Pythagoras' theorem in a right-angled triangle.
3. Calculate the area of the base and of the lateral surface.
4. Substitute into the formula; for a composite solid calculate each part separately.
5. For the surface area add only the surfaces that are really on the outside.

**Pazi na**
- For a pyramid and a cone divide by $3$.
- The lateral surface area of a cone is $\pi r s$ with the slant height $s$, not with the height $v$.
- First halve the diameter, only then substitute $r$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

A cylinder has a height equal to the diameter of its base and a volume of $54\pi\,\text{cm}^3$. Calculate its surface area.

**Rešitev:**

1. The height equals the diameter: $v = 2r$. So $V = \pi r^2 \cdot 2r = 2\pi r^3$.
2. From $2\pi r^3 = 54\pi$ it follows that $r^3 = 27$, so $r = 3\,\text{cm}$ and $v = 6\,\text{cm}$.
3. $P = 2\pi r(r + v) = 2\pi \cdot 3 \cdot 9 = 54\pi\,\text{cm}^2$.
4. Answer: the surface area of the cylinder is $54\pi\,\text{cm}^2$.

**Točkovanje:** 1 mark for the relation $V = 2\pi r^3$, 1 mark for $r = 3\,\text{cm}$, 1 mark for $P = 54\pi\,\text{cm}^2$.

### Question 2: shorter structured question, 7 marks, Paper 2 (calculator allowed)

A silo has the shape of a cylinder with diameter $4\,\text{m}$ and height $9\,\text{m}$. It is covered by a roof in the shape of a cone with the same base as the cylinder. The slant height of the roof makes an angle of $35^\circ$ with the plane of the base.

a) Calculate the height of the roof and its slant height. Round to the nearest centimetre. (2 marks)
b) Calculate the volume of the whole silo. Round to the nearest tenth of a $\text{m}^3$. (2 marks)
c) We cover the lateral surface of the cylinder and the roof with sheet metal; the floor is concrete. How many $\text{m}^2$ of sheet metal do we need? Round up to a whole $\text{m}^2$. (2 marks)
d) The cylindrical part of the silo is filled to the top with grain of density $750\,\text{kg/m}^3$. How many tonnes of grain are in the silo? Round to the nearest tenth of a tonne. (1 mark)

**Rešitev:**

1. a) The radius is $r = 2\,\text{m}$, the height of the cylinder $v_1 = 9\,\text{m}$. The height of the roof $v_2$, the radius $r$ and the slant height $s$ form a right-angled triangle with the angle $35^\circ$ at the base.
2. a) $v_2 = r\tan 35^\circ = 2\tan 35^\circ \approx 1.4004\,\text{m} \approx 1.40\,\text{m}$ and $s = \dfrac{r}{\cos 35^\circ} \approx 2.4415\,\text{m} \approx 2.44\,\text{m}$.
3. b) Cylinder: $V_1 = \pi r^2 v_1 = \pi \cdot 4 \cdot 9 = 36\pi \approx 113.097\,\text{m}^3$.
4. b) Roof: $V_2 = \dfrac{\pi r^2 v_2}{3} \approx \dfrac{\pi \cdot 4 \cdot 1.4004}{3} \approx 5.866\,\text{m}^3$. Together $V \approx 118.963\,\text{m}^3 \approx 119.0\,\text{m}^3$.
5. c) Lateral surface of the cylinder: $2\pi r v_1 = 36\pi \approx 113.097\,\text{m}^2$. Lateral surface of the cone: $\pi r s = \pi \cdot 2 \cdot s \approx 15.341\,\text{m}^2$.
6. c) Together $\approx 128.44\,\text{m}^2$; we must not run out of sheet metal, so we round up to $129\,\text{m}^2$.
7. d) Mass of the grain: $m = 113.097\,\text{m}^3 \cdot 750\,\text{kg/m}^3 \approx 84\,823\,\text{kg} \approx 84.8\,\text{t}$.
8. Answer: a) the roof is approximately $1.40\,\text{m}$ high, its slant height is $2.44\,\text{m}$; b) $V \approx 119.0\,\text{m}^3$; c) we need $129\,\text{m}^2$ of sheet metal; d) there are approximately $84.8\,\text{t}$ of grain in the silo.

**Točkovanje:** a) 1 mark for the height of the roof $1.40\,\text{m}$ and 1 mark for the slant height $2.44\,\text{m}$; b) 1 mark for the volumes of the cylinder and the cone, 1 mark for $119.0\,\text{m}^3$; c) 1 mark for the areas of both lateral surfaces (without the floor and without the base of the roof), 1 mark for $129\,\text{m}^2$; d) 1 mark for $84.8\,\text{t}$ with the correct conversion of units.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

A right cone has a base of radius $r = 6\,\text{cm}$ and height $v = 8\,\text{cm}$.

a) Calculate the surface area and the volume of the cone. (2 marks)
b) We inscribe in the cone a sphere that touches the base and the lateral surface. Describe the axial section, justify where the centre of the sphere lies, and calculate its radius $\rho$. (4 marks)
c) What fraction of the volume of the cone does the sphere take up? (2 marks)
d) We move the apex of the cone parallel to the base so that we get an oblique cone with the same base and the same height. What is its volume? Justify using Cavalieri's principle. (2 marks)

**Rešitev:**

1. a) Slant height: $s = \sqrt{6^2 + 8^2} = 10\,\text{cm}$. Surface area: $P = \pi r^2 + \pi r s = 36\pi + 60\pi = 96\pi\,\text{cm}^2$.
2. a) Volume: $V = \dfrac{\pi r^2 v}{3} = \dfrac{\pi \cdot 36 \cdot 8}{3} = 96\pi\,\text{cm}^3$.
3. b) The axial section of the cone is an isosceles triangle with base $12\,\text{cm}$, equal sides $10\,\text{cm}$ and height $8\,\text{cm}$. The section of the sphere is a circle that touches all three sides, so it is the inscribed circle of the triangle.
4. b) The sphere is symmetric about the axis of the cone, so its centre $O$ lies on the height $TN$, where $T$ is the apex and $N$ the centre of the base. Because the sphere touches the base, $ON = \rho$ and $OT = 8 - \rho$.
5. b) Let $M$ be a point on the edge of the base in the axial section and $D$ the point of contact on the side $TM$. The triangles $TDO$ and $TNM$ are similar (common angle at $T$, right angle at $D$ and at $N$), so $\dfrac{OD}{OT} = \dfrac{NM}{TM}$, and hence $\dfrac{\rho}{8 - \rho} = \dfrac{6}{10}$.
6. b) $10\rho = 48 - 6\rho$, $16\rho = 48$, $\rho = 3\,\text{cm}$. (The formula for the radius of the inscribed circle gives the same: the area $48\,\text{cm}^2$ divided by the semi-perimeter $16\,\text{cm}$.)
7. c) $V_k = \dfrac{4\pi \rho^3}{3} = \dfrac{4\pi \cdot 27}{3} = 36\pi\,\text{cm}^3$. Fraction: $\dfrac{36\pi}{96\pi} = \dfrac{3}{8} = 37.5\,\%$.
8. d) Both cones lie between the same parallel planes (the base and the plane through the apex). At height $h$ above the base the cross-section of both is a circle with radius $\frac{6(8 - h)}{8}$, because the cross-section is the base reduced in the ratio $\frac{8 - h}{8}$.
9. d) The cross-sections have equal area at every height, so by Cavalieri's principle the cones have equal volume, $96\pi\,\text{cm}^3$.
10. Answer: a) $P = 96\pi\,\text{cm}^2$, $V = 96\pi\,\text{cm}^3$; b) $\rho = 3\,\text{cm}$, the centre is on the axis $3\,\text{cm}$ above the base; c) the sphere takes up $\frac{3}{8}$ of the volume; d) $96\pi\,\text{cm}^3$.

**Točkovanje:** a) 1 mark for $P = 96\pi\,\text{cm}^2$ (with $s = 10\,\text{cm}$), 1 mark for $V = 96\pi\,\text{cm}^3$; b) 1 mark for the axial section with the inscribed circle, 1 mark for the centre on the axis with $ON = \rho$, 1 mark for a correctly set up equation (similarity, or area and semi-perimeter), 1 mark for $\rho = 3\,\text{cm}$; c) 1 mark for $V_k = 36\pi\,\text{cm}^3$, 1 mark for the fraction $\frac{3}{8}$; d) 1 mark for the justification using equal cross-sections at every height, 1 mark for $96\pi\,\text{cm}^3$.

### Oral question 1

:::premisli
Derive the formula for the lateral surface area of a cone with base radius $r$ and slant height $s$.
---
We cut the lateral surface of the cone along a slant height and unroll it into a plane. We get a sector of a circle with radius $s$, whose arc is as long as the circumference of the base circle, $2\pi r$. The area of a sector is half the product of the arc length and the radius. So the lateral surface area is $\frac{1}{2} \cdot 2\pi r \cdot s = \pi r s$.
:::

### Oral question 2

:::premisli
How do the surface area and the volume of a sphere change if we increase its radius $k$ times? Justify.
---
The surface area of a sphere is $P = 4\pi r^2$, so for the radius $k r$ it increases $k^2$ times. The volume is $V = \frac{4\pi r^3}{3}$, so it increases $k^3$ times. The volume therefore grows faster than the surface area. The same is true for all similar solids: areas increase with the square and volumes with the cube of the ratio of lengths.
:::

### Oral question 3

:::premisli
Show, using a cube, that the volume of a pyramid is one third of the volume of a prism with the same base and the same height.
---
We divide a cube with edge $a$ into three congruent pyramids with square bases and a common apex at one vertex of the cube. The bases of the pyramids are the three faces of the cube that do not contain this vertex, so each has a base $a^2$ and a height $a$. Because the pyramids are congruent, each has one third of the volume of the cube: $\frac{a^3}{3} = \frac{a^2 \cdot a}{3}$. The same ratio holds for every pyramid and prism with the same base and height, so the volume of a pyramid is $V = \frac{S\,v}{3}$, where $S$ is the area of the base and $v$ the height.
:::

## Drugače: Na sliki

Cut a solid open and unfold it into a plane, and you get its **net**.

- **Cylinder:** two circles and a rectangle. You get one side of the rectangle ($2\pi r$) by wrapping the lateral surface around the edge of the circle; the other side is the height $v$. So the lateral surface area is $2\pi r \cdot v$.
- **Cone:** one circle and a sector with radius $s$. The arc of the sector has length $2\pi r$ (the circumference of the base circle). The area of the sector is $\dfrac12 \cdot s \cdot 2\pi r = \pi r s$.
- **Prism and pyramid:** polygons and rectangles or triangles, respectively. You simply add up the areas.

Picture volume as layers: a prism and a cylinder are built from equal layers ($S$) up to the height $v$, so $V = S\,v$. In a pyramid and a cone the layers get smaller towards the apex, so the volume is smaller, exactly one third.

## Drugače: Iz vsakdanjega življenja

- **A drinks can** is a cylinder. Its surface area tells you how much metal you need (two lids and the side), and its volume how much drink it holds. A can with $r = 3\,\text{cm}$ and $v = 8\,\text{cm}$ has $V \approx 226\,\text{cm}^3$, that is, about $0.23\,\text{l}$.
- **A tent** in the shape of a cone or pyramid: the canvas covers only the lateral surface, since we do not cover the ground. So for a tent you calculate only $S_p$.
- **A ball** is a sphere. If you double its radius, its surface area increases $4$ times ($r^2$) and its volume $8$ times ($r^3$). That is why a solid large ball is much heavier than a small one, although it is only twice as wide.
- **A silo, a tank, a roof tile:** it is always a question of how much it contains (volume) and how much material is needed (surface area).

## Drugače: Bolj natančno

**Why a third?** A cube with edge $a$ can be divided into three congruent pyramids with square bases whose apex is at one vertex of the cube. Each has a base $a^2$ and a height $a$. So $V_{\text{pyramid}} = \dfrac{a^3}{3} = \dfrac{a^2 \cdot a}{3}$. The general proof for any pyramid is based on Cavalieri's principle.

**Cavalieri's principle (Higher Level):** if two solids have the same height and all parallel cross-sections at the same height are equally large, they have equal volumes.

**Deriving the volume of a sphere (Higher Level).** Compare a hemisphere with radius $r$ and a cylinder with radius $r$ and height $r$ from which we cut out a cone (apex at the centre of the lower base, base the upper circle of the cylinder). At height $h$ above the base:

- the cross-section of the hemisphere is a circle with radius $\sqrt{r^2 - h^2}$, area $\pi(r^2 - h^2)$,
- the cross-section of the “cylinder without the cone” is an annulus: the large circle $\pi r^2$ minus the circle of the cone with radius $h$ (the cone has equal height and radius, so at height $h$ the radius is $h$): $\pi r^2 - \pi h^2$.

The cross-sections are equal, so the volumes are equal too:

$$V_{\text{hemisphere}} = \pi r^2 \cdot r - \frac{\pi r^2 \cdot r}{3} = \frac{2\pi r^3}{3}$$

The sphere is twice as large: $V = \dfrac{4\pi r^3}{3}$.

## Preveri se

? Which figures make up the net (the unfolded surface) of a cone?
- two circles and a rectangle
~ That is the net of a cylinder. A cone has only one circle, with an apex at the top.
+ one circle and a sector of a circle
- one circle and an isosceles triangle
~ The lateral surface of a cone is curved: unrolled it gives a sector with an arc, not a triangle with a straight base. Triangles belong to a pyramid.
- one circle and a rectangle
~ A rectangle is the lateral surface of a cylinder, where both edges are equally long. The lateral surface of a cone narrows to a point at the apex.
> The base is a circle, and the lateral surface unrolls into a sector with radius $s$ and arc $2\pi r$.

? A cylinder and a cone have the same radius and the same height. Why does the cone have only one third of the volume of the cylinder?
- because the cone has only one base, while the cylinder has two
~ The number of bases affects the surface area, not the volume. The volume depends on how much space there is inside.
- because the lateral surface of the cone is shorter than that of the cylinder
~ The lateral surface is part of the surface area; we do not use it to calculate the volume.
+ because the cross-sections of the cone get smaller towards the apex, while in the cylinder they are all equally large
- because the slant height of the cone $s$ is longer than the height $v$
~ The slant height appears in the lateral surface, not in the volume. The third comes from the narrowing towards the apex.
> A cylinder is built from equal layers $\pi r^2$ up to the height $v$. In a cone the layers get smaller towards the apex; together they make exactly one third.

? (no calculator) A sphere has a volume of $288\pi\,\text{cm}^3$. What is its radius in centimetres?
= 6 cm | 0
~ 6.6 | That is $\sqrt[3]{288}$. The factor $\frac{4}{3}$ was forgotten: from $\frac{4\pi r^3}{3} = 288\pi$ you first get $r^3 = 216$.
~ 14.7 | That is $\sqrt{216}$. The volume of a sphere contains $r^3$, not $r^2$, so you take the cube root.
~ 216 | That is $r^3$. You still have to calculate its cube root.
> From $\dfrac{4\pi r^3}{3} = 288\pi$ it follows that $r^3 = \dfrac{3 \cdot 288}{4} = 216$, so $r = \sqrt[3]{216} = 6\,\text{cm}$.

? For the winter a heap of salt in the shape of a cone with radius $2\,\text{m}$ and height $1.5\,\text{m}$ has been piled up by the road. Approximately how much salt is in the heap?
- approximately $19\,\text{m}^3$
~ That is $\pi \cdot 4 \cdot 1.5 \approx 18.8$: the volume of a cylinder. The factor $\frac{1}{3}$ was forgotten.
+ approximately $6\,\text{m}^3$
- approximately $3\,\text{m}^3$
~ The radius was not squared: $\frac{\pi \cdot 2 \cdot 1.5}{3} \approx 3.1$. The area of the base is $\pi r^2$.
- approximately $25\,\text{m}^3$
~ The diameter $4\,\text{m}$ was substituted instead of the radius: $\frac{\pi \cdot 16 \cdot 1.5}{3} \approx 25.1$. First halve the diameter.
> $V = \dfrac{\pi r^2 v}{3} = \dfrac{\pi \cdot 4 \cdot 1.5}{3} = 2\pi \approx 6.3\,\text{m}^3$.

? A cone has radius $5\,\text{cm}$ and height $12\,\text{cm}$. What is its surface area?
- $85\pi\,\text{cm}^2$
~ The height was taken instead of the slant height $s$: $25\pi + 5 \cdot 12\pi$. The lateral surface lies at a slant, so you need $s$.
- $65\pi\,\text{cm}^2$
~ That is only the lateral surface $\pi r s$. The surface area also includes the base circle $25\pi$.
+ $90\pi\,\text{cm}^2$
- $100\pi\,\text{cm}^2$
~ That is the volume $\frac{\pi \cdot 25 \cdot 12}{3}$, not the surface area. Surface area is in $\text{cm}^2$ and is calculated from areas.
> The slant height is $s = \sqrt{25 + 144} = 13\,\text{cm}$. Then $P = \pi r^2 + \pi r s = 25\pi + 65\pi = 90\pi$. The answer $85\pi$ uses $v$ instead of $s$, $65\pi$ is only the lateral surface, and $100\pi$ is the volume.

? (no calculator) A cone has a base of radius $5\,\text{cm}$ and slant height $10\,\text{cm}$. What angle (in degrees) does the slant height make with the plane of the base?
= 60 | 0
~ 30 | That is the angle between the slant height and the height at the apex. The radius $5$ is the side adjacent to the angle at the base, so $\cos\alpha = \frac{5}{10}$.
~ 63.4 | You used $\tan\alpha = \frac{10}{5}$, but the slant height $10$ is the hypotenuse, not one of the shorter sides. With the slant height and the radius you calculate the cosine.
> In the axial section the radius is the adjacent side and the slant height the hypotenuse: $\cos\alpha = \frac{5}{10} = \frac{1}{2}$, so $\alpha = 60^\circ$.

<<RACUN
vrednost: 27^(1/3) | 3
vrednost: 2*pi*3^3 | 54*pi
vrednost: 2*pi*3*(3+6) | 54*pi
vrednost: 2*tan(35°) | 1.40
vrednost: 2/cos(35°) | 2.44
vrednost: pi*2^2*9 | 113.097
vrednost: pi*2^2*2*tan(35°)/3 | 5.866
vrednost: pi*2^2*9 + pi*2^2*2*tan(35°)/3 | 119.0
vrednost: pi*2*2/cos(35°) | 15.341
vrednost: 2*pi*2*9 + pi*2*2/cos(35°) | 128.44
vrednost: pi*2^2*9*0.75 | 84.82
vrednost: sqrt(6^2+8^2) | 10
vrednost: pi*6^2+pi*6*10 | 96*pi
vrednost: pi*6^2*8/3 | 96*pi
resi: 10*x=6*(8-x) | x | 3
vrednost: 4*pi*3^3/3 | 36*pi
vrednost: (36*pi)/(96*pi) | 3/8
vrednost: 48/16 | 3
vrednost: 4*tan(60°) | 6.93
vrednost: 4/cos(60°) | 8
vrednost: 4*8*8/2 | 128
vrednost: 8*sqrt(2)/2 | 4*sqrt(2)
vrednost: (4*sqrt(3))/(4*sqrt(2)) | 1.2247
vrednost: atan(sqrt(3)/sqrt(2))*180/pi | 50.8
vrednost: acos(5/10)*180/pi | 60
>>

:::simboli
P | surface area of the solid | | | sum of the areas of all the bounding surfaces
S | area of the base | | |
S_p | lateral surface area | | | for a right prism $S_p = o \cdot v$
o | perimeter of the base | | |
a | base edge of the pyramid | | |
v_s | height of a lateral face | v_s^2 = v^2 + \left(\frac{a}{2}\right)^2 | | in a regular square pyramid
V | volume of the solid | | |
v | height of the solid | | |
r | radius (of the base or of the sphere) | | |
s | slant height of the cone | s = \sqrt{r^2 + v^2} | |
\alpha | inclination of a lateral face of the pyramid or of the slant height of the cone to the base | | ° | for a cone $\cos\alpha = \frac{r}{s}$
\varphi | inclination of a lateral edge of the pyramid to the base | | ° |
l | lateral edge of the pyramid | | |
V_{\text{hemisphere}} | volume of the hemisphere | V_{\text{hemisphere}} = \frac{2\pi r^3}{3} | | cylinder minus a cone with height r
:::
