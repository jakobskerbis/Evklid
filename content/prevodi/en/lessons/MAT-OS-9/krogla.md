---
izvirnik: b987f0f5b085
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

In summer, after a storm, the news often says: “Hail fell the size of walnuts, in places the size of tennis balls.” A hailstone with a diameter of $1\,\text{cm}$ barely leaves a mark on a car, while one with a diameter of $4\,\text{cm}$ makes a deep dent. The diameter is only four times larger. Is there also only four times as much ice in the large hailstone?

A hailstone is almost a sphere. Raindrops, soap bubbles, oranges and (approximately) planets are spheres too. For each of them we want to know how much space it takes up (volume) and how large its outer surface is (surface area).

You have already calculated both quantities for the cylinder and the cone. You know the area of a circle ($\pi r^2$) and the circumference of a circle ($2\pi r$). For a sphere you need only one piece of data: the radius. And the answer to the hail question will surprise you.

## Razlaga

**1. What a sphere is.** A **sphere** (solid ball) with centre $S$ and **radius** $r$ is the solid made up of all points in space whose distance from $S$ is at most $r$. So the ball is solid, like a hailstone. Its boundary is the **spherical surface**: all of its points are at a distance of exactly $r$ from $S$. The diameter is twice as long as the radius: $d = 2r$.

Like the cylinder and the cone, the sphere is a solid of revolution. You get a cylinder by rotating a rectangle, a cone by rotating a right-angled triangle, and a sphere by rotating a semicircle about its diameter.

**2. The sphere next to the cylinder.** You do not know the sphere yet, but you know the cylinder well. So we put the sphere into the smallest cylinder it fits in: the radius of the cylinder is $r$, its height $2r$. The sphere touches both bases and the lateral surface. The axial section shows how tight the fit is:

:::risba skica
opis: Axial section of a sphere in a cylinder. A square with side 2r and inside it a circle with centre S and radius r that touches all four sides of the square.
območje: 0; 0 .. 8; 6
enota: 36
pravokotnik: 2; 1 .. 6; 5 | siva
krog: 4; 3 | 2 | modra | debelo
črta: 4; 3 -> 6; 3 | oranžna
točka: 4; 3 | S | pod
napis: 5; 3 | r | nad
napis: 4; 0,5 | 2r | sredina
napis: 6,8; 3 | 2r | sredina
:::

The differences are more important than the similarities. A sphere has no bases, no edges and no vertices. Its surface cannot be unrolled into a plane without tearing or stretching; that is why every map of the world is distorted somewhere. So a sphere has no net like the one we used to calculate the surface area of the cylinder.

:::premisli
The total surface area of this cylinder is $2\pi r^2 + 2\pi r \cdot 2r = 6\pi r^2$. Make a prediction: is the surface area of the sphere inside it larger, equal or smaller? And what part of the cylinder does the sphere fill: more or less than half?
---
The surface area of the sphere is smaller, because the sphere is inside the cylinder and does not reach into its “corners”. It fills more than half of the volume: already in the axial section the circle covers approximately $79\,\%$ of the square, but near the bottom and the top there is more empty space, so the fraction is a little smaller. The exact answer ($\frac{2}{3}$) is in the table below.
:::

The formulas were found more than 2000 years ago by the Greek mathematician Archimedes, precisely by comparison with this cylinder (cylinder: radius $r$, height $2r$, volume $\pi r^2 \cdot 2r = 2\pi r^3$):

| | cylinder | sphere |
|---|---|---|
| bases | $2\pi r^2$ | none |
| lateral surface / spherical surface | $4\pi r^2$ | $4\pi r^2$ |
| surface area | $6\pi r^2$ | $4\pi r^2$ |
| volume | $2\pi r^3$ | $\frac{4}{3}\pi r^3$ |

**3. Surface area of a sphere.** The spherical surface is as large as the lateral surface of the cylinder around it:

$$P = 4\pi r^2$$

The cross-section of a sphere through its centre is the largest circle on the sphere, with area $\pi r^2$. The surface area of the sphere is therefore four times this circle. That is why the peel of an orange covers approximately four circles with the radius of the orange.

**4. Volume of a sphere.** The sphere fills two thirds of the cylinder around it:

$$V = \frac{4}{3}\pi r^3$$

Compare it also with the cone from the same cylinder (radius $r$, height $2r$): its volume is $\frac{1}{3}\pi r^2 \cdot 2r = \frac{2}{3}\pi r^3$. A cylinder, a sphere and a cone with the same radius and height $2r$ have volumes in the ratio $3 : 2 : 1$.

**5. Square and cube.** In the surface area the radius is raised to the **second** power, because surface area is an area (measured in $\text{cm}^2$). In the volume it is raised to the **third**, because volume is space (measured in $\text{cm}^3$). When you double the radius, $(2r)^2 = 4r^2$ and $(2r)^3 = 8r^3$: the surface area is four times larger and the volume eight times larger. Remember too: $1\,\text{dm}^3 = 1\,\text{l}$.

In the simulation below (Sphere: surface area and volume) choose the sphere and double its radius. Watch how many times the surface area grows and how many times the volume grows. In the simulation “3D: Sphere (cross-section with a plane)” move the plane: the cross-section is always a circle, and it is largest when the plane passes through the centre.

:::premisli
Go back to the hail from the introduction. How many times more ice is there in a hailstone with a diameter of $4\,\text{cm}$ than in one with a diameter of $1\,\text{cm}$? How many times larger is its surface area?
---
The radius is $4$ times larger, so there is $4^3 = 64$ times as much ice, and the surface area is $4^2 = 16$ times larger. One large hailstone has as much ice as $64$ small ones.
:::

**6. How we calculate.**

1. Check whether you are given the radius or the diameter. If you have the diameter, halve it first: $r = d : 2$.
2. Substitute $r$ into the appropriate formula.
3. First calculate the power ($r^2$ or $r^3$), and only then multiply by $4\pi$ or $\frac{4}{3}\pi$ respectively.
4. You can leave the result in terms of $\pi$ (exact) or round it ($\pi \approx 3.14159$).
5. Write the correct unit.

**7. The reverse problem.** If you know the surface area or the volume, you rearrange the formula for $r^2$ or $r^3$ and then take the root (square root or cube root respectively). The cube root of $216$ is the number whose third power is $216$: this is $6$, because $6 \cdot 6 \cdot 6 = 216$.

## Rešeni primeri

### Example 1 (easier): the radius is given

A sphere has radius $r = 6\,\text{cm}$. Calculate its surface area and volume.

**Podatki:** $r = 6\,\text{cm}$
**Iščemo:** the surface area $P$ and the volume $V$

:::formula
$P = 4\pi r^2$ and $V = \dfrac{4}{3}\pi r^3$
:::

**Rešitev:**

1. **Surface area:** $P = 4\pi r^2 = 4\pi \cdot 6^2$.
2. The power first, because it takes priority over multiplication: $6^2 = 36$. So $P = 4\pi \cdot 36 = 144\pi\,\text{cm}^2$.
3. We round: $P \approx 452.39\,\text{cm}^2$.
4. **Volume:** $V = \frac{4}{3}\pi r^3 = \frac{4}{3}\pi \cdot 6^3$.
5. $6^3 = 6 \cdot 6 \cdot 6 = 216$. We have $\frac{4}{3} \cdot 216 = 4 \cdot 72 = 288$. So $V = 288\pi\,\text{cm}^3 \approx 904.78\,\text{cm}^3$.
6. We check that this makes sense: a cube with edge $12\,\text{cm}$ ($= 2r$), into which the sphere just fits, has volume $12^3 = 1728\,\text{cm}^3$. The sphere has less, $904.78\,\text{cm}^3$, which is a little more than half of the cube (approximately $52\,\%$). The result makes sense.
7. Answer: the surface area of the sphere is $144\pi\,\text{cm}^2 \approx 452.39\,\text{cm}^2$, the volume $288\pi\,\text{cm}^3 \approx 904.78\,\text{cm}^3$.

### Example 2: the diameter is given

A football has a diameter of $22\,\text{cm}$. How much material is needed for its cover (surface area) and how much air fits into it (volume)? Assume that the ball is a perfect sphere.

**Podatki:** diameter $d = 22\,\text{cm}$, the ball is a sphere
**Iščemo:** the surface area $P$ and the volume $V$ (in litres)

:::formula
$r = d : 2$, then $P = 4\pi r^2$ and $V = \dfrac{4}{3}\pi r^3$
:::

**Rešitev:**

1. The diameter is given, so we first calculate the radius: $r = 22 : 2 = 11\,\text{cm}$. This is a common trap: if we substituted $22$, we would get a wrong result.
2. **Surface area:** $P = 4\pi \cdot 11^2 = 4\pi \cdot 121 = 484\pi\,\text{cm}^2 \approx 1520.53\,\text{cm}^2$.
3. **Volume:** $11^3 = 1331$, so $V = \frac{4}{3}\pi \cdot 1331 = \frac{5324}{3}\pi\,\text{cm}^3 \approx 5575.28\,\text{cm}^3$.
4. Conversion: $5575.28\,\text{cm}^3 \approx 5.58\,\text{dm}^3 \approx 5.58\,\text{l}$.
5. **Answer.** For the cover we need approximately $1520.5\,\text{cm}^2$ of material, and approximately $5.6\,\text{l}$ of air fits into the ball.

### Example 3 (harder): from surface area to volume

The surface area of a sphere is $100\pi\,\text{cm}^2$. What is its volume?

**Podatki:** $P = 100\pi\,\text{cm}^2$
**Iščemo:** the volume $V$

:::formula
From $P = 4\pi r^2$ we get $r^2 = \dfrac{P}{4\pi}$, then $V = \dfrac{4}{3}\pi r^3$
:::

**Rešitev:**

1. We can calculate the volume only from the radius, so we first find the radius from the surface area.
2. We write: $4\pi r^2 = 100\pi$.
3. We divide both sides by $4\pi$: $r^2 = \dfrac{100\pi}{4\pi} = 25$. The number $\pi$ cancels.
4. We take the square root: $r = \sqrt{25} = 5\,\text{cm}$. The radius is positive, so we disregard the negative solution.
5. Now we calculate the volume: $V = \frac{4}{3}\pi \cdot 5^3 = \frac{4}{3}\pi \cdot 125 = \frac{500}{3}\pi\,\text{cm}^3$.
6. We round: $V \approx 523.60\,\text{cm}^3$.
7. We check: $4\pi \cdot 5^2 = 4\pi \cdot 25 = 100\pi$, which matches the given value.
8. Answer: the radius of the sphere is $5\,\text{cm}$, and the volume is $\frac{500}{3}\pi\,\text{cm}^3 \approx 523.60\,\text{cm}^3$.

### Example 4: your turn – hail

After a storm a hailstone with a diameter of $4\,\text{cm}$ was measured. How much ice is in it? How many such hailstones would together give $1\,\text{l}$ of ice? Assume that the hailstone is a sphere.

**Podatki:** diameter of the hailstone $d = 4\,\text{cm}$, $1\,\text{l} = 1000\,\text{cm}^3$
**Iščemo:** the volume of the hailstone $V$ and the number of hailstones for $1\,\text{l}$ of ice

:::formula
$r = d : 2$, $V = \dfrac{4}{3}\pi r^3$, then the number of hailstones $= 1000\,\text{cm}^3 : V$
:::

**Rešitev:**

1. First the radius, because the formula needs $r$: $r = 4 : 2 = 2\,\text{cm}$.
2. The power: $2^3 = 8$, so $V = \frac{4}{3}\pi \cdot 8\,\text{cm}^3$.
3. Calculate $V$ yourself (to two decimal places), and then how many hailstones give $1\,\text{l}$ of ice.

:::premisli
What is the volume of the hailstone and how many hailstones do we need for $1\,\text{l}$?
---
$V = \frac{32}{3}\pi\,\text{cm}^3 \approx 33.51\,\text{cm}^3$. Number of hailstones: $1000 : 33.51 \approx 29.8$, so approximately $30$ hailstones with a diameter of $4\,\text{cm}$ give a litre of ice.
:::

## Pogoste napake

- **Diameter instead of radius.** “The problem says $22\,\text{cm}$, so I substitute that for $r$.” But $22\,\text{cm}$ is the diameter; the radius is half of that. Because the volume contains $r^3$, you get a volume that is $2^3 = 8$ times too large. Fix: before calculating, always check whether $r$ or $d$ is given, and calculate $r = d : 2$.
- **Mixing up formulas or units.** “The surface area is $\frac{4}{3}\pi r^3$, because that is the formula for a sphere.” But surface area is an area, so it has $r^2$ and the unit $\text{cm}^2$; $r^3$ and $\text{cm}^3$ belong to volume. Fix: the unit tells you which formula is right: $\text{cm}^2$ goes with $r^2$, $\text{cm}^3$ with $r^3$.
- **Forgetting to divide by $3$.** “$V = 4\pi r^3$.” The fraction $\frac{4}{3}$ is part of the formula; without dividing by $3$ the volume is $3$ times too large (larger even than the cylinder around the sphere, which has $2\pi r^3$). Fix: check that the sphere is smaller than the cylinder around it.
- **“Twice the radius, twice as much.”** A pupil thinks that the volume grows by the same factor as the radius. But in the volume $r$ is raised to the third power: twice the radius gives $8$ times the volume and $4$ times the surface area. Fix: cube the scale factor of the radius for volume and square it for surface area.
- **A forgotten or wrong root in the reverse problem.** From $r^2 = 25$ a pupil writes $r = 25$, and from $r^3 = 216$ writes $r = \sqrt{216}$. A square is undone with the square root, a cube with the cube root: you are looking for the number whose third power is $216$, which is $6$. Fix: check the result by substituting it back into the formula.

## Povzetek

- A sphere is all points in space whose distance from the centre $S$ is at most $r$; its boundary is the spherical surface. Diameter $d = 2r$.
- Surface area: $P = 4\pi r^2$ (four times the area of the largest circle; the same as the lateral surface of a cylinder with radius $r$ and height $2r$).
- Volume: $V = \dfrac{4}{3}\pi r^3$, that is $\frac{2}{3}$ of the cylinder with radius $r$ and height $2r$. Cylinder, sphere and cone in this cylinder: $3 : 2 : 1$.
- If the diameter is given, first calculate $r = d : 2$.
- Radius $k$ times larger: surface area $k^2$ times larger, volume $k^3$ times larger.
- In reverse problems, rearrange the formula for $P$ or $V$ to get $r^2$ or $r^3$ respectively, and take the root (square root or cube root respectively).

## Drugače: Na sliki

**Surface area: four circles.** Cut an orange through the middle and draw around its cross-section four times on paper. You get four circles with the radius of the orange. When you peel the orange and lay the pieces of peel in the circles, the peel fills approximately all four.

:::risba skica
opis: Four equal circles with radius r, each with area π r². Together they have area 4 π r², the same as the surface area of a sphere with radius r.
območje: 0; 0 .. 10; 3
enota: 30
krog: 1,6; 1,5 | 1 | oranžna
krog: 3,8; 1,5 | 1 | oranžna
krog: 6; 1,5 | 1 | oranžna
krog: 8,2; 1,5 | 1 | oranžna
napis: 1,6; 1,5 | π r^2 | sredina
napis: 3,8; 1,5 | π r^2 | sredina
napis: 6; 1,5 | π r^2 | sredina
napis: 8,2; 1,5 | π r^2 | sredina
:::

**Volume: a sphere made of pyramids.** Cut the spherical surface into a very large number of tiny pieces and connect each piece to the centre. The sphere splits into thin “pyramids” with their apex at the centre. The height of each is the radius $r$, and their bases together cover the surface area of the sphere $4\pi r^2$. A pyramid has volume $\frac{1}{3} \cdot O \cdot v$, so all of them together have

$$V = \frac{1}{3} \cdot 4\pi r^2 \cdot r = \frac{4}{3}\pi r^3.$$

This is how you get the volume from the surface area: one third of “surface area times radius”.

## Drugače: Iz vsakdanjega življenja

**A can with three tennis balls** is a well-known example: the balls fit a cylinder whose radius equals the radius of a ball. One ball takes up $\frac{2}{3}$ of the volume of a cylinder with height $2r$. Calculation for $r = 3\,\text{cm}$: the cylinder has $V = \pi \cdot 3^2 \cdot 6 = 54\pi\,\text{cm}^3$, the sphere $V = \frac{4}{3}\pi \cdot 27 = 36\pi\,\text{cm}^3$, and indeed $\dfrac{36\pi}{54\pi} = \dfrac{2}{3}$.

**A soap bubble** is an almost perfect sphere. This is no coincidence: of all solids with the same volume, the sphere has the smallest surface area, so the stretched film, which tends towards the smallest possible surface area, shapes the bubble into a sphere.

**Raindrops.** A raindrop with a diameter of $2\,\text{mm}$ forms when a very large number of tiny droplets merge in a cloud. A droplet with a diameter one hundred times smaller has a volume $100^3 = 1\,000\,000$ times smaller, so about a million of them are needed for one raindrop.

## Drugače: Korak za korakom s številkami

How surface area and volume change as we increase the radius:

| $r$ | $P = 4\pi r^2$ | $V = \frac{4}{3}\pi r^3$ |
|---|---|---|
| $1\,\text{cm}$ | $4\pi \approx 12.57\,\text{cm}^2$ | $\frac{4}{3}\pi \approx 4.19\,\text{cm}^3$ |
| $2\,\text{cm}$ | $16\pi \approx 50.27\,\text{cm}^2$ | $\frac{32}{3}\pi \approx 33.51\,\text{cm}^3$ |
| $4\,\text{cm}$ | $64\pi \approx 201.06\,\text{cm}^2$ | $\frac{256}{3}\pi \approx 268.08\,\text{cm}^3$ |

Notice: when we double the radius ($1 \to 2$), the surface area grows $4$ times ($4\pi \to 16\pi$) and the volume $8$ times ($\frac{4}{3}\pi \to \frac{32}{3}\pi$). This follows from the formulas: $(2r)^2 = 4r^2$ and $(2r)^3 = 8r^3$.

General rule: if we multiply the radius by $k$, the surface area is multiplied by $k^2$ and the volume by $k^3$.

## Drugače: Bolj natančno

Why is the volume of a sphere $\frac{4}{3}\pi r^3$? Let us show this by comparing cross-sections, namely for a **hemisphere**.

Take three solids, all with height $r$ and base radius $r$:

- a hemisphere with radius $r$ (the flat face lies on the ground),
- a cylinder with radius $r$ and height $r$,
- a cone (with its tip pointing down, its apex at the centre of the bottom face of the cylinder) with radius $r$ and height $r$. It is hollowed out of the cylinder.

At height $h$ above the ground we cut all the solids with a horizontal plane and compare the areas of the cross-sections.

- The cross-section of the hemisphere is a circle with radius $\sqrt{r^2 - h^2}$ (Pythagoras' theorem in the right-angled triangle with hypotenuse $r$ from the centre to the edge of the cross-section and shorter side $h$), so its area is $\pi(r^2 - h^2)$.
- The cross-section of the cylinder without the cone is an annulus (a circle from which a smaller circle with the same centre has been cut out). The outer circle has area $\pi r^2$. The inner circle is the cross-section of the cone; because the cone has equal radius and height, at height $h$ its radius is $h$ and its area $\pi h^2$. The area of the annulus is $\pi r^2 - \pi h^2 = \pi(r^2 - h^2)$.

At **every height** the two cross-sections are equally large. Two solids whose cross-sections are equally large at every height have the same volume (Cavalieri's principle). So the hemisphere and “cylinder minus cone” have the same volume:

$$V_{\text{hemisphere}} = \pi r^2 \cdot r - \frac{1}{3}\pi r^2 \cdot r$$

$$V_{\text{hemisphere}} = \pi r^3 - \frac{1}{3}\pi r^3 = \frac{2}{3}\pi r^3.$$

The whole sphere is twice that: $V = 2 \cdot \frac{2}{3}\pi r^3 = \frac{4}{3}\pi r^3$.

The formula for surface area does not follow so simply, so in primary school we accept it as a known result.

## Preveri se

? Which pair (surface area; volume) is correct for a sphere with radius $3\,\text{cm}$?
- $P = 36\pi\,\text{cm}^2$; $V = 108\pi\,\text{cm}^3$
~ For the volume you forgot to divide by $3$: $4\pi \cdot 27 = 108\pi$. The formula is $V = \frac{4}{3}\pi r^3$.
- $P = 12\pi\,\text{cm}^2$; $V = 36\pi\,\text{cm}^3$
~ $12\pi$ is $4\pi \cdot 3$: you forgot to square the radius. The surface area is $4\pi r^2$.
+ $P = 36\pi\,\text{cm}^2$; $V = 36\pi\,\text{cm}^3$
- $P = 144\pi\,\text{cm}^2$; $V = 288\pi\,\text{cm}^3$
~ These are the surface area and volume of a sphere with radius $6\,\text{cm}$: for $r$ you substituted the diameter $6\,\text{cm}$.
> $P = 4\pi \cdot 3^2 = 36\pi\,\text{cm}^2$ and $V = \frac{4}{3}\pi \cdot 3^3 = \frac{4}{3}\pi \cdot 27 = 36\pi\,\text{cm}^3$. The two numbers are equal only for $r = 3$, but the units are not: surface area is in $\text{cm}^2$, volume in $\text{cm}^3$.

? A hailstone has a diameter of $2\,\text{cm}$. Estimate without a calculator: approximately how much ice is in it?
- approximately $34\,\text{cm}^3$
~ You took the diameter $2\,\text{cm}$ as the radius. The radius is $1\,\text{cm}$, so the volume is $8$ times smaller.
+ approximately $4\,\text{cm}^3$
- approximately $13\,\text{cm}^3$
~ This is the surface area $4\pi r^2 \approx 12.6$, not the volume, and the unit would be $\text{cm}^2$ as well.
- approximately $8\,\text{cm}^3$
~ This is the $2 \times 2 \times 2$ cube into which the hailstone fits. The sphere fills only a little more than half of this cube.
> The radius is $1\,\text{cm}$. With $\pi \approx 3$: $V \approx \frac{4}{3} \cdot 3 \cdot 1^3 = 4\,\text{cm}^3$. More precisely $\frac{4}{3}\pi\,\text{cm}^3 \approx 4.19\,\text{cm}^3$.

? Why does the volume of a sphere grow $8$ times when the radius doubles, but the surface area only $4$ times?
+ Because the radius is raised to the third power in the volume and to the second in the surface area: $2^3 = 8$ and $2^2 = 4$.
- Because the factor $\frac{4}{3}$ in the formula for volume makes the result even larger.
~ Both spheres have the factor $\frac{4}{3}$, so it cancels in the comparison; the power makes the difference.
- Because volume always grows twice as fast as surface area: $2 \cdot 4 = 8$.
~ This matches only by coincidence. With three times the radius, the surface area is $9$ times larger and the volume $27$ times larger, not $18$ times.
- The statement is false: the volume also grows only $2$ times, the same as the radius.
~ Volume is not proportional to the radius but to $r^3$: $(2r)^3 = 8r^3$.
> The scale factor of the radius is squared in the surface area and cubed in the volume. That is why a large sphere contains much more matter than its surface area would suggest.

? A sphere has volume $288\pi\,\text{cm}^3$. What is its radius?
- $216\,\text{cm}$
~ $216$ is $r^3$, not $r$. You still have to find the number whose third power is $216$.
- approximately $14.7\,\text{cm}$
~ This is $\sqrt{216}$, the square root. You undo a cube with the cube root: $6 \cdot 6 \cdot 6 = 216$.
+ $6\,\text{cm}$
- approximately $7.3\,\text{cm}$
~ You multiplied by $\frac{4}{3}$ instead of dividing: $288 \cdot \frac{4}{3} = 384$. The correct step is $r^3 = 288 \cdot \frac{3}{4}$.
> $\frac{4}{3}\pi r^3 = 288\pi$, so $r^3 = 288 \cdot \frac{3}{4} = 216$ and $r = 6\,\text{cm}$, because $6^3 = 216$. Check: $\frac{4}{3}\pi \cdot 216 = 288\pi$.

? The radius of the Earth is approximately $3.7$ times larger than the radius of the Moon. Approximately how many Moons would fit into the Earth by volume?
- approximately $4$
~ Volume does not grow in the same way as the radius; you have to cube the ratio of the radii.
- approximately $14$
~ $3.7^2 \approx 13.7$ is the ratio of the surface areas. For volume you need the third power.
+ approximately $50$
- approximately $11$
~ You multiplied the ratio by $3$ ($3 \cdot 3.7 = 11.1$) instead of raising it to the third power.
> Both bodies are approximately spheres, so the ratio of the volumes is $3.7^3 \approx 50.7$. By volume, about $50$ Moons would fit into the Earth.

:::simboli
P | surface area of a sphere | P = 4\pi r^2 | |
r | radius of a sphere | r = \frac{d}{2} | |
d | diameter of a sphere | d = 2r | |
V | volume of a sphere | V = \frac{4}{3}\pi r^3 | |
V_{\text{hemisphere}} | volume of a hemisphere | V_{\text{hemisphere}} = \frac{2}{3}\pi r^3 | | cylinder minus a cone with the same base and height r
:::
