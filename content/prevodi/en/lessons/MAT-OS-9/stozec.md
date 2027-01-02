---
izvirnik: a2f47b89f4a9
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Neža sings in the school band. At the concert on the playground there will be no microphone for announcing the songs, so she is going to roll a megaphone out of cardboard. It is a cone without a base that directs the sound of her voice forwards, towards the audience. The opening should have a diameter of $14\,\text{cm}$. From the tip straight to the middle of the opening the megaphone should be $24\,\text{cm}$ long.

Neža has a flat sheet of cardboard in front of her. What shape does she have to cut out so that it rolls into such a megaphone? How much cardboard will she use? And how much air is in the megaphone? These questions are answered by the lateral surface area and the volume of a cone.

## Razlaga

**1. The parts of a cone on Neža's megaphone.** The opening of the megaphone is a circle. This is the **base** of the cone, and its radius is $r = 7\,\text{cm}$. The tip where Neža will speak is the **apex**. The curved surface from the edge of the opening to the apex is the **lateral surface**. The **height** $v$ is the distance from the apex to the base; in a right cone it falls on the centre of the circle. For Neža $v = 24\,\text{cm}$. The line segment from the apex to the edge of the base lies on the lateral surface. We call its length the **slant height** of the cone $s$.

**2. Slant height.** The height, the radius and the slant height form a right-angled triangle. The right angle is at the centre of the base, and the slant height $s$ is the hypotenuse.

:::risba skica
opis: Axial section of Neža's megaphone: an isosceles triangle with base 14 and height 24. The vertical dashed height v = 24 divides it into two right-angled triangles. The right half of the base is the radius r = 7, the right side is the slant height s = 25. The right angle is at the midpoint of the base.
območje: 0; 0 .. 18; 26
enota: 12
lik: 2; 1 -> 16; 1 -> 9; 25 | modra
črta: 9; 1 -> 9; 25 | črtkano
pravikot: 9; 1 | 16; 1 | 9; 25
napis: 9; 13 | v = 24 | levo
napis: 12,5; 1 | r = 7 | pod
napis: 12,5; 13 | s = 25 | desno
napis: 9; 25 | apex | nad
:::

Pythagoras' theorem gives $s = \sqrt{7^2 + 24^2} = \sqrt{625} = 25\,\text{cm}$. The same holds for every right cone:

$$s^2 = r^2 + v^2$$

**3. The lateral surface is a circular sector.** In her mind Neža cuts the megaphone along the slant height and unrolls it on the table. She gets a **circular sector**. Its radius is the slant height $s = 25\,\text{cm}$, since every point on the edge of the opening lies $25\,\text{cm}$ from the apex. The arc of the sector wraps around the opening, so it is as long as its circumference: $2\pi \cdot 7 = 14\pi\,\text{cm}$.

A whole circle with radius $25\,\text{cm}$ has circumference $50\pi\,\text{cm}$ and area $625\pi\,\text{cm}^2$. The sector has an arc of $14\pi$ out of $50\pi$, so it is $\frac{14}{50} = \frac{7}{25}$ of the whole circle. Its area is $\frac{7}{25} \cdot 625\pi = 175\pi \approx 549.78\,\text{cm}^2$. The central angle of the sector is $\frac{7}{25} \cdot 360^\circ = 100.8^\circ$. So Neža cuts out a sector with radius $25\,\text{cm}$ and angle $100.8^\circ$.

Now in general. The arc of the sector is $2\pi r$ and the circumference of the whole circle is $2\pi s$. So the sector is always $\frac{r}{s}$ of the whole circle with radius $s$. The lateral surface area is therefore $\frac{r}{s} \cdot \pi s^2$, which simplifies to

$$\mathrm{LSA} = \pi r s$$

The central angle of the sector is

$$\alpha = \frac{r}{s} \cdot 360^\circ$$

A closed cone also has a base. Its **surface area** is

$$P = \pi r^2 + \pi r s$$

:::premisli
Flatten a cone: the radius stays the same, the height decreases. Predict whether the unrolled lateral surface will be a larger or a smaller part of the circle.
---
A larger part of the circle. With a smaller height the slant height $s$ decreases, while the radius $r$ stays the same. The ratio $\frac{r}{s}$ increases, so the central angle increases too. For a very flat cone $s$ is almost equal to $r$ and the sector is almost a whole circle.
:::

**4. Volume.** How much air is in Neža's megaphone? Let us compare it with a cylinder with the same base and the same height. That has volume $\pi \cdot 7^2 \cdot 24 = 1176\pi\,\text{cm}^3$. An experiment shows that we have to fill a conical container with water and pour it into such a cylinder exactly three times for the cylinder to be full. So a cone has a third of the volume of the cylinder: $1176\pi : 3 = 392\pi \approx 1231.50\,\text{cm}^3$, which is a little more than a litre.

In general

$$V = \frac{\pi r^2 v}{3}$$

This is the same relationship as for a pyramid, $V = \frac{O \cdot v}{3}$, except that the base is a circle.

:::premisli
A cone and a cylinder have the same radius. The cone is three times as high as the cylinder. Which solid has the larger volume?
---
They are equal. The third and the three times greater height cancel out: $\frac{\pi r^2 \cdot 3v}{3} = \pi r^2 v$.
:::

**5. The cone as a solid of revolution.** The right half of the triangle in the drawing is a right-angled triangle with shorter sides $7\,\text{cm}$ and $24\,\text{cm}$. We rotate it through a full turn about the $24\,\text{cm}$ side. This side stays in place and becomes the height. The other shorter side traces out a circle, so it is the radius. The hypotenuse traces out the lateral surface, so it is the slant height. The result is exactly Neža's megaphone.

In general: rotating a right-angled triangle about one of its shorter sides gives a right cone. The side along the axis is the height $v$, the other shorter side is the radius $r$, the hypotenuse is the slant height $s$. You also get the same cone if you rotate an isosceles triangle about its height on the base.

**6. Axial section.** A plane through the axis cuts the cone in an isosceles triangle with base $2r$ and equal sides $s$. If this triangle is equilateral, then $s = 2r$ and the cone is **equilateral**.

In the simulation below, “3D: Cone (circular sector and sections)”, drag “Unfold the net”. Watch how the lateral surface unrolls into a circular sector whose arc previously fitted the edge of the base.

**7. Units.** Write all lengths in the same unit. The lateral surface area and the surface area are in $\text{cm}^2$, the volume in $\text{cm}^3$, and $1000\,\text{cm}^3 = 1\,\text{l}$.

## Rešeni primeri

### Example 1 (easier): a loudspeaker cone

The diaphragm of a loudspeaker has the shape of the lateral surface of a cone without a base. Its radius is $8\,\text{cm}$ and its depth (height) $6\,\text{cm}$. How much paper is in the diaphragm? What circular sector has to be cut out for it?

**Podatki:** $r = 8\,\text{cm}$, $v = 6\,\text{cm}$, the diaphragm has no base
**Iščemo:** the slant height $s$, the lateral surface area $\mathrm{LSA}$ and the central angle $\alpha$

:::formula
$s^2 = r^2 + v^2$, $\mathrm{LSA} = \pi r s$, $\alpha = \dfrac{r}{s} \cdot 360^\circ$
:::

**Rešitev:**

1. The lateral surface area needs the slant height, so we calculate that first: $s = \sqrt{8^2 + 6^2} = \sqrt{100} = 10\,\text{cm}$.
2. Lateral surface area: $\mathrm{LSA} = \pi \cdot 8 \cdot 10 = 80\pi \approx 251.33\,\text{cm}^2$.
3. Central angle: $\alpha = \dfrac{8}{10} \cdot 360^\circ = 288^\circ$.
4. Answer: there is approximately $251\,\text{cm}^2$ of paper in the diaphragm. We cut out a sector with radius $10\,\text{cm}$ and angle $288^\circ$. The angle is large because the diaphragm is shallow.

### Example 2: two cones from the same triangle

We rotate a right-angled triangle with shorter sides $5\,\text{cm}$ and $12\,\text{cm}$, first about the longer of these two sides and then about the shorter one. Calculate the volume and the surface area of both cones.

**Podatki:** shorter sides $5\,\text{cm}$ and $12\,\text{cm}$; the axis of rotation is first the longer, then the shorter of these two sides
**Iščemo:** $V_1$, $P_1$ (axis along the longer of the two) and $V_2$, $P_2$ (axis along the shorter of the two)

:::formula
$V = \dfrac{\pi r^2 v}{3}$, $P = \pi r^2 + \pi r s$; the side along the axis is $v$, the other shorter side is $r$, the hypotenuse is $s$
:::

**Rešitev:**

1. The hypotenuse is the slant height in both cases: $s = \sqrt{5^2 + 12^2} = \sqrt{169} = 13\,\text{cm}$.
2. Axis along the longer of the two sides: $v = 12\,\text{cm}$, $r = 5\,\text{cm}$. $V_1 = \dfrac{\pi \cdot 5^2 \cdot 12}{3} = 100\pi \approx 314.16\,\text{cm}^3$.
3. $P_1 = \pi \cdot 5^2 + \pi \cdot 5 \cdot 13 = 25\pi + 65\pi = 90\pi \approx 282.74\,\text{cm}^2$.
4. Axis along the shorter of the two sides: the roles are swapped, $v = 5\,\text{cm}$, $r = 12\,\text{cm}$. $V_2 = \dfrac{\pi \cdot 12^2 \cdot 5}{3} = 240\pi \approx 753.98\,\text{cm}^3$.
5. $P_2 = \pi \cdot 12^2 + \pi \cdot 12 \cdot 13 = 144\pi + 156\pi = 300\pi \approx 942.48\,\text{cm}^2$.
6. Answer: the first cone has $V_1 \approx 314\,\text{cm}^3$ and $P_1 \approx 283\,\text{cm}^2$, the second $V_2 \approx 754\,\text{cm}^3$ and $P_2 \approx 942\,\text{cm}^2$. The second is larger, because its radius is the longer of the two sides, and the radius is squared in the formulas.

### Example 3 (harder): a horn from a sector

For a music lesson Tim cuts a circular sector with radius $10\,\text{cm}$ and central angle $216^\circ$ out of cardboard. He rolls it into a conical horn so that the straight edges of the sector meet exactly. How much air is in the horn?

**Podatki:** radius of the sector $10\,\text{cm}$, central angle $\alpha = 216^\circ$
**Iščemo:** the volume of the cone $V$

:::formula
arc of the sector $l = \dfrac{\alpha}{360^\circ} \cdot 2\pi s$, which is equal to the circumference of the base $2\pi r$; then $s^2 = r^2 + v^2$ and $V = \dfrac{\pi r^2 v}{3}$
:::

**Rešitev:**

1. The radius of the sector becomes the slant height of the cone: $s = 10\,\text{cm}$.
2. Arc of the sector: $l = \dfrac{216}{360} \cdot 2\pi \cdot 10 = 12\pi\,\text{cm}$.
3. The arc wraps around the base, so $2\pi r = 12\pi$ and $r = 6\,\text{cm}$.
4. Your turn: calculate the height $v$ and the volume $V$.

:::premisli
What are the height and the volume of the horn?
---
$v = \sqrt{10^2 - 6^2} = \sqrt{64} = 8\,\text{cm}$ (we are looking for a shorter side, so we subtract). $V = \dfrac{\pi \cdot 6^2 \cdot 8}{3} = 96\pi \approx 301.59\,\text{cm}^3$, so approximately $0.3\,\text{l}$ of air.
:::

## Pogoste napake

- **Height and slant height swapped.** A pupil substitutes $s$ into the formula for volume, because it is the “length of the cone”. The volume needs the height, which is perpendicular to the base, while the lateral surface area needs the slant height, which lies on the lateral surface. Before calculating, mark on the sketch which line segment is $v$ and which is $s$.
- **Forgetting the third.** $\pi r^2 v$ is the volume of a cylinder with the same base and height. A cone has only a third of that, so always divide by $3$.
- **$s = r + v$.** A pupil adds the sides. The slant height is the hypotenuse of a right-angled triangle, so $s = \sqrt{r^2 + v^2}$, which is less than $r + v$. When you are looking for a shorter side ($v$ or $r$), you subtract under the root.
- **One base too many or too few.** A megaphone, a funnel or a diaphragm has no base, so the material is only the lateral surface $\pi r s$. A closed cone has surface area $\pi r^2 + \pi r s$. Read whether the cone is open.
- **Inverted angle of the sector.** A pupil calculates $\frac{s}{r} \cdot 360^\circ$ and gets more than $360^\circ$. Because $r < s$, the sector is always smaller than a whole circle: $\alpha = \frac{r}{s} \cdot 360^\circ$.

## Povzetek

- A right cone has a base (a circle with radius $r$), a lateral surface and an apex. The height $v$ is perpendicular to the base, the slant height $s$ lies on the lateral surface.
- $s^2 = r^2 + v^2$, so $s = \sqrt{r^2 + v^2}$.
- The unrolled lateral surface is a circular sector with radius $s$ and arc $2\pi r$; the central angle is $\alpha = \frac{r}{s} \cdot 360^\circ$.
- Lateral surface area: $\mathrm{LSA} = \pi r s$. Surface area: $P = \pi r^2 + \pi r s$.
- Volume: $V = \dfrac{\pi r^2 v}{3}$, a third of the cylinder with the same base and height.
- A cone is a solid of revolution: we rotate a right-angled triangle about one of its shorter sides. The side along the axis is $v$, the other shorter side $r$, the hypotenuse $s$.
- The axial section is an isosceles triangle; an equilateral cone has $s = 2r$.

## Drugače: Z analogijo

**A cone is to a cylinder what a pyramid is to a prism.** A prism and a cylinder have two bases and volume $O \cdot v$. A pyramid and a cone have one base and an apex, so only a third: $\frac{O \cdot v}{3}$. If you know the pyramid, for the cone you just replace the base with a circle, $O = \pi r^2$.

**The lateral surface is like a fan.** An open paper fan is a circular sector. When we roll it up so that the outer edges meet, we get a conical hat. The ribs of the fan become the slant lines of the cone, so the radius of the sector is $s$. The top edge of the fan wraps around the opening of the hat, so the arc of the sector is $2\pi r$ long. The paper does not stretch, so the area of the fan is equal to the lateral surface area.

## Drugače: Bolj natančno

**The lateral surface once more.** We cut the sector into a very large number of narrow triangles with their vertex at the centre. Each has a height of almost $s$. Their bases together make up the arc $2\pi r$. So the sum of the areas is $\frac{2\pi r \cdot s}{2} = \pi r s$. The sector therefore behaves like a triangle with base $2\pi r$ and height $s$.

**Why a third?** A cone fits a regular pyramid more and more closely as the number of sides of its base becomes very large. For each such pyramid $V = \frac{O \cdot v}{3}$, so it holds for the cone too. A rigorous proof goes beyond Year 9 of primary school, but the experiment of pouring water confirms the formula.

**The equilateral cone.** Because $s = 2r$, we have $\frac{r}{s} = \frac{1}{2}$ and the unrolled lateral surface is a semicircle ($180^\circ$). The lateral surface area is $\pi r \cdot 2r = 2\pi r^2$ and the surface area is $\pi r^2 + 2\pi r^2 = 3\pi r^2$.

## Preveri se

? We rotate a right-angled triangle about one of its two shorter sides. What does the other shorter side become in the resulting cone?
- the height of the cone
~ The height is the side along the axis, which does not move. The other shorter side is perpendicular to the axis.
- the diameter of the base
~ The side reaches from the axis only to the edge of the circle, so half of the diameter.
+ the radius of the base
- the slant height of the cone
~ The slant height is the hypotenuse, which connects the apex to the edge of the base.
> The other shorter side turns about the axis and traces out a circle whose centre is on the axis. So its length is the radius, not the diameter.

? A cone has $r = 9\,\text{cm}$ and $v = 12\,\text{cm}$. What is the central angle of the unrolled lateral surface?
- $270^\circ$
~ You substituted the height instead of the slant height: $\frac{9}{12} \cdot 360^\circ$. The radius of the sector is the slant height $s$.
- $600^\circ$
~ You inverted the fraction: $\frac{s}{r} \cdot 360^\circ$. The sector is always smaller than a whole circle.
- $108^\circ$
~ A whole circle has $360^\circ$, not $180^\circ$.
+ $216^\circ$
> $s = \sqrt{9^2 + 12^2} = 15\,\text{cm}$, $\alpha = \frac{9}{15} \cdot 360^\circ = 216^\circ$.

? A cone has $r = 5\,\text{cm}$ and $v = 12\,\text{cm}$. A pupil calculated: (1) $s = \sqrt{25 + 144} = 13\,\text{cm}$; (2) $O = 25\pi\,\text{cm}^2$; (3) $\mathrm{LSA} = \pi \cdot 5 \cdot 13 = 65\pi\,\text{cm}^2$; (4) $V = \frac{\pi \cdot 25 \cdot 13}{3}\,\text{cm}^3$. In which step did he make a mistake?
- step (1)
~ The slant height really is the hypotenuse: $\sqrt{5^2 + 12^2} = 13$.
- step (2)
~ The area of a circle with radius $5$ really is $25\pi$.
- step (3)
~ The lateral surface area really does need the slant height: $\pi r s = 65\pi$.
+ step (4)
> The height belongs in the volume, not the slant height: $V = \frac{\pi \cdot 25 \cdot 12}{3} = 100\pi\,\text{cm}^3$.

? A cone has $r = 6\,\text{cm}$ and $v = 8\,\text{cm}$. What is its volume?
- $288\pi\,\text{cm}^3$
~ This is the volume of the cylinder $\pi r^2 v$. A cone has a third of that.
- $120\pi\,\text{cm}^3$
~ You substituted the slant height $s = 10\,\text{cm}$ instead of the height.
- $16\pi\,\text{cm}^3$
~ You forgot to square the radius: $\frac{\pi \cdot 6 \cdot 8}{3}$.
+ $96\pi\,\text{cm}^3$
> $V = \frac{\pi \cdot 6^2 \cdot 8}{3} = \frac{288\pi}{3} = 96\pi\,\text{cm}^3$.

? At a performance the singers of a choir will wear conical hats without a base, with radius $10\,\text{cm}$ and height $24\,\text{cm}$. How much paper do they need for one hat (without the glue tab)?
- approximately $754\,\text{cm}^2$
~ You substituted the height instead of the slant height: $\pi \cdot 10 \cdot 24$. The lateral surface area needs $s$.
+ approximately $817\,\text{cm}^2$
- approximately $1131\,\text{cm}^2$
~ You added the base $100\pi$, but the hat has no base.
- approximately $2513\,\text{cm}^2$
~ This number comes from the volume $\frac{\pi r^2 v}{3}$, which is in $\text{cm}^3$ and does not tell you how much paper there is.
> $s = \sqrt{10^2 + 24^2} = 26\,\text{cm}$, lateral surface area $\pi \cdot 10 \cdot 26 = 260\pi \approx 817\,\text{cm}^2$.

:::simboli
r | radius of the base | | |
v | height of the cone | | | perpendicular to the base
s | slant height of the cone | s = \sqrt{r^2 + v^2} | | hypotenuse of the triangle with $v$ and $r$
\mathrm{LSA} | lateral surface area | \mathrm{LSA} = \pi r s | | the unrolled lateral surface is a circular sector
\alpha | central angle of the unrolled lateral surface | \alpha = \frac{r}{s} \cdot 360^\circ | ° |
P | surface area of the cone | P = \pi r^2 + \pi r s | | base and lateral surface
V | volume of the cone | V = \frac{\pi r^2 v}{3} | |
O | area of the base | O = \pi r^2 | |
l | length of the arc of the sector | l = \frac{\alpha}{360^\circ} \cdot 2\pi s | | equal to the circumference $2\pi r$
:::
