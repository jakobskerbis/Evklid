---
izvirnik: 43662eda0f1c
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

You have an app on your phone that shows where the International Space Station (ISS) is. The station orbits the Earth about $400\,\text{km}$ above the surface and completes one orbit in $90$ minutes. In the evening you use the app to follow it for $15$ minutes as it glides over the Earth. How many kilometres did it travel in that time?

You would know how to calculate a full circle: that is the circumference. But in a quarter of an hour the station has travelled only **part** of the circle. Such a part of a circle is called an **arc**. Once you can calculate an arc, you will answer the question in Example 3. In the same way you can also calculate the area of part of a disc: a slice of cake, a fan or the surface swept by the hand of a clock.

## Razlaga

**First a few examples.** Take a circle with radius $r = 6\,\text{cm}$. Its circumference is $o = 2\pi \cdot 6\,\text{cm} = 12\pi\,\text{cm}$ and its area $p = \pi \cdot 6^2\,\text{cm}^2 = 36\pi\,\text{cm}^2$. We cut the circle like a cake, with straight cuts from the centre. Each slice has a curved edge and a surface.

| angle of the slice | part of the circle | length of the edge | area of the slice |
|---|---|---|---|
| $180^\circ$ | $\frac{1}{2}$ | $6\pi\,\text{cm}$ | $18\pi\,\text{cm}^2$ |
| $90^\circ$ | $\frac{1}{4}$ | $3\pi\,\text{cm}$ | $9\pi\,\text{cm}^2$ |
| $60^\circ$ | $\frac{1}{6}$ | $2\pi\,\text{cm}$ | $6\pi\,\text{cm}^2$ |
| $30^\circ$ | $\frac{1}{12}$ | $\pi\,\text{cm}$ | $3\pi\,\text{cm}^2$ |

Look at the second column. The angle $90^\circ$ is a quarter of the full angle $360^\circ$, and the slice is a quarter of the cake. Its edge is a quarter of the circumference, its area a quarter of the area of the circle. The same is true in every row: whatever part of the full angle the slice covers, it gets the same part of the circumference and of the area.

:::premisli
How long would the edge be, and what would the area be, of a slice with an angle of $120^\circ$ from the same cake? Predict it from the table.
---
The angle $120^\circ$ is a third of $360^\circ$. The edge is a third of the circumference, $\dfrac{12\pi}{3} = 4\pi\,\text{cm}$, and the area is $\dfrac{36\pi}{3} = 12\pi\,\text{cm}^2$. This is exactly twice as much as for $60^\circ$, because the angle is twice as large.
:::

**Names.** The points $A$ and $B$ on a circle divide it into two **arcs**. The angle $\alpha$ between the radii $SA$ and $SB$, with its vertex at the centre $S$, is the **central angle** of the arc. The part of the disc bounded by two radii and the arc between them is a **sector**. In a cake, the edge of a slice is an arc and the slice itself is a sector.

**The rule.** We write what we noticed in the table with symbols. The fraction of the circle is $\dfrac{\alpha}{360^\circ}$. The arc length $l$ is this fraction of the circumference:

$$l = \frac{\alpha}{360^\circ} \cdot 2\pi r$$

The area of the sector $p_i$ is this fraction of the area of the circle:

$$p_i = \frac{\alpha}{360^\circ} \cdot \pi r^2$$

We measure an arc in units of length ($\text{cm}$, $\text{km}$) and a sector in square units ($\text{cm}^2$, $\text{m}^2$).

**Method.** Write the fraction and simplify it. Calculate the circumference or the area of the full circle. Multiply. If you are looking for the angle, write an equation and solve it like any linear equation.

**Radius and angle.** In the simulation below (Arc and sector) set the central angle to $90^\circ$ and the radius to $5\,\text{cm}$. Then increase the radius to $10\,\text{cm}$. Watch how many times longer the arc becomes and how many times larger the area of the sector becomes.

:::premisli
The angle stays the same and we double the radius. Why does the arc become only twice as long, while the area of the sector becomes four times as large?
---
The arc is part of the circumference $2\pi r$, where $r$ is a single factor: a twice larger $r$ gives a twice longer arc. The area is part of $\pi r^2 = \pi \cdot r \cdot r$, where both factors double: $2 \cdot 2 = 4$. For $90^\circ$ and $r = 5\,\text{cm}$ the sector is $\dfrac{25\pi}{4}\,\text{cm}^2 \approx 19.6\,\text{cm}^2$, and for $r = 10\,\text{cm}$ it is $25\pi\,\text{cm}^2 \approx 78.5\,\text{cm}^2$.
:::

## Rešeni primeri

### Example 1 (easier): an arc on a poster

On a poster of an astronomy club, the orbit of a planet is drawn as a circle with radius $6\,\text{cm}$. In the picture the planet has travelled through a central angle of $60^\circ$. How long is the arc drawn? Write the result with $\pi$ and then round it to one decimal place.

**Podatki:** $r = 6\,\text{cm}$, $\alpha = 60^\circ$, $\pi \approx 3.14$
**Iščemo:** the arc length $l$

:::formula
$l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$
:::

**Rešitev:**

1. Fraction of the circle: $\dfrac{60^\circ}{360^\circ} = \dfrac{1}{6}$, because $60^\circ$ goes into the full angle six times.
2. Circumference of the full circle: $o = 2\pi \cdot 6\,\text{cm} = 12\pi\,\text{cm}$.
3. Arc length: $l = \dfrac{1}{6} \cdot 12\pi\,\text{cm} = 2\pi\,\text{cm}$.
4. Approximation: $2 \cdot 3.14 = 6.28$, so $l \approx 6.3\,\text{cm}$.
5. Does it make sense: the arc is shorter than the full circumference, $12\pi\,\text{cm} \approx 37.7\,\text{cm}$, as it must be.
6. Answer: the arc drawn is $2\pi\,\text{cm}$ long, approximately $6.3\,\text{cm}$.

### Example 2: a solar panel like a fan

A landing module on Mars opens its solar panel like a fan. The open panel is a sector with radius $1.2\,\text{m}$ and central angle $150^\circ$. What is its area?

**Podatki:** $r = 1.2\,\text{m}$, $\alpha = 150^\circ$, $\pi \approx 3.14$
**Iščemo:** the area of the sector $p_i$

:::formula
$p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$
:::

**Rešitev:**

1. Fraction: $\dfrac{150}{360} = \dfrac{5}{12}$, because we divide the numerator and the denominator by $30$.
2. Area of the full circle: $p = \pi \cdot (1.2\,\text{m})^2 = 1.44\pi\,\text{m}^2$. We square only the radius, not $\pi$.
3. Area of the sector: $p_i = \dfrac{5}{12} \cdot 1.44\pi\,\text{m}^2 = 0.6\pi\,\text{m}^2$, because $1.44 : 12 = 0.12$ and $5 \cdot 0.12 = 0.6$.
4. Approximation: $0.6 \cdot 3.14 = 1.884$, so $p_i \approx 1.88\,\text{m}^2$.
5. Answer: the open panel has an area of approximately $1.88\,\text{m}^2$.

### Example 3 (harder): the path of the space station

Let us return to the question from the beginning. The ISS orbits $400\,\text{km}$ above the Earth's surface, and the Earth's radius is approximately $6400\,\text{km}$. One orbit takes $90$ minutes. How far does the station travel in $15$ minutes?

**Podatki:** height $h = 400\,\text{km}$, Earth's radius $R = 6400\,\text{km}$, time of one orbit $90\,\text{min}$, observation time $15\,\text{min}$, $\pi \approx 3.14$
**Iščemo:** the length of the arc $l$ that the station travels

:::formula
$r = R + h$

$\alpha = \dfrac{15\,\text{min}}{90\,\text{min}} \cdot 360^\circ$

$l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$
:::

**Rešitev:**

1. We measure the radius of the orbit from the centre of the Earth, not from the surface: $r = 6400\,\text{km} + 400\,\text{km} = 6800\,\text{km}$.
2. In $15$ minutes the station completes $\dfrac{15}{90} = \dfrac{1}{6}$ of an orbit, so the central angle is $\dfrac{1}{6} \cdot 360^\circ = 60^\circ$.
3. Circumference of the orbit: $o = 2 \cdot 3.14 \cdot 6800\,\text{km} = 42\,704\,\text{km}$.
4. The arc is a sixth of the circumference: $l = 42\,704\,\text{km} : 6 \approx 7117\,\text{km}$.
5. Answer: in $15$ minutes the station travels approximately $7100\,\text{km}$. That is almost $8\,\text{km}$ every second.

### Example 4: your turn – the angle from the arc length

An arc of length $15.7\,\text{cm}$ belongs to a circle with radius $10\,\text{cm}$. Calculate the central angle and the area of the sector.

**Podatki:** $l = 15.7\,\text{cm}$, $r = 10\,\text{cm}$, $\pi \approx 3.14$
**Iščemo:** the central angle $\alpha$ and the area of the sector $p_i$

:::formula
$l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$

$p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$
:::

**Rešitev:**

1. Circumference of the circle: $o = 2 \cdot 3.14 \cdot 10\,\text{cm} = 62.8\,\text{cm}$.
2. Fraction: the arc is part of the circumference, $\dfrac{15.7}{62.8} = \dfrac{1}{4}$, since $4 \cdot 15.7 = 62.8$.
3. Your turn: use the fraction to calculate the angle $\alpha$, then also the area of the sector.

:::premisli
What are $\alpha$ and $p_i$?
---
$\alpha = \dfrac{1}{4} \cdot 360^\circ = 90^\circ$. The area of the circle is $3.14 \cdot 10^2\,\text{cm}^2 = 314\,\text{cm}^2$, and the sector is a quarter of it: $p_i = 314\,\text{cm}^2 : 4 = 78.5\,\text{cm}^2$.
:::

## Pogoste napake

- **Not dividing by $360^\circ$.** A pupil calculates $l = 60 \cdot 2\pi r$, thinking that the angle tells us “how many times” to take the circumference. This gives an arc longer than the whole circle, which is impossible. The angle only tells us what part of the full angle the sector covers: always start with the fraction $\dfrac{\alpha}{360^\circ}$.
- **Circumference and area swapped.** The pupil takes $\pi r^2$ for the arc and $2\pi r$ for the sector. An arc is a line and a sector is a surface, so the arc goes with the circumference and the sector with the area. Check the unit: the arc in $\text{cm}$, the sector in $\text{cm}^2$.
- **Diameter instead of radius.** If the problem gives the diameter $d$ and the pupil uses it as $r$, the arc comes out twice as long and the sector four times as large. First calculate $r = d : 2$.
- **“Twice the radius, twice the sector.”** In the area the radius is squared, so for the same angle twice the radius gives a sector four times as large. Only the arc becomes twice as long.
- **A full angle of $180^\circ$.** If you divide by $180^\circ$, you get an arc twice as long as it should be, and when looking for the angle, half of the correct angle. $180^\circ$ is a straight angle, half of a circle; the full angle measures $360^\circ$.

## Povzetek

- An arc is part of a circle; a sector is the part of a disc between two radii and an arc.
- The central angle $\alpha$ has its vertex at the centre of the circle; the fraction of the circle is $\dfrac{\alpha}{360^\circ}$.
- Arc length: $l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$, in units of length.
- Area of a sector: $p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$, in square units.
- For the same angle, twice the radius gives an arc twice as long and a sector four times as large.
- If you know the arc or the sector, you get the angle from the fraction or with an equation.

## Drugače: Korak za korakom s številkami

Problem: $r = 12\,\text{cm}$, $\alpha = 150^\circ$. Calculate the arc length and the area of the sector.

| Step | What we do | Result |
|---|---|---|
| 1 | We write the fraction | $\frac{150}{360}$ |
| 2 | We simplify (divide by $30$) | $\frac{5}{12}$ |
| 3 | Circumference of the circle | $2\pi \cdot 12 = 24\pi$ |
| 4 | Arc length | $\frac{5}{12} \cdot 24\pi = 10\pi\,\text{cm}$ |
| 5 | Area of the circle | $\pi \cdot 12^2 = 144\pi$ |
| 6 | Area of the sector | $\frac{5}{12} \cdot 144\pi = 60\pi\,\text{cm}^2$ |
| 7 | Approximation ($\pi \approx 3.14$) | $l \approx 31.4\,\text{cm}$, $p_i \approx 188.4\,\text{cm}^2$ |

Tip: simplify the fraction before you multiply. The calculation is shorter and there is less chance of a mistake. In step 4, for example, you first divide $24 : 12 = 2$ and only then multiply $2 \cdot 5 = 10$.

## Drugače: Kot zgodba

Every evening at the same time Nika looks for the Moon. The Moon travels around the Earth in an almost circular orbit with a radius of approximately $384\,000\,\text{km}$ and completes one orbit in approximately $27$ days. Nika imagines the orbit as a huge clock with a single hand that reaches from the Earth to the Moon.

On the first evening she remembers where the hand points. After $9$ days it has turned through $\dfrac{9}{27} = \dfrac{1}{3}$ of a circle, that is through $120^\circ$. “The Moon has covered a third of its way around the Earth,” thinks Nika. “So its arc is a third of the circumference of the orbit.”

She calculates: $\dfrac{1}{3} \cdot 2 \cdot 3.14 \cdot 384\,000\,\text{km} = 803\,840\,\text{km}$, in round figures $800\,000\,\text{km}$.

Then she notices something else. On its way the hand has swept a piece of the plane between the Earth and the Moon, similar to a slice of cake. This sector too is a third of the full circle, because it has the same central angle. The same fraction applies to the arc and to the sector. That is the whole secret of both formulas.

## Drugače: Bolj natančno

Why is the fraction $\dfrac{\alpha}{360^\circ}$ the right one? The arc length is **directly proportional** to the central angle: if we double the angle, the arc doubles too, and if we triple it, the arc triples. For the full angle $360^\circ$ the arc is the whole circle, with length $2\pi r$. So we have the proportion

$$l : 2\pi r = \alpha : 360^\circ$$

and from it $l = \dfrac{\alpha}{360^\circ} \cdot 2\pi r$.

The same is true for the area of the sector, which is also directly proportional to the angle; the full angle gives the full circle:

$$p_i : \pi r^2 = \alpha : 360^\circ$$

From this $p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$.

The two formulas are connected by the relation $p_i = \dfrac{l \cdot r}{2}$:

$$p_i = \frac{\alpha}{360^\circ} \cdot \pi r^2 = \left(\frac{\alpha}{360^\circ} \cdot 2\pi r\right) \cdot \frac{r}{2} = l \cdot \frac{r}{2}$$

It resembles the area of a triangle, “base times height, divided by $2$”: the arc is the base and the radius is the height. The relation is useful when you know $l$ and $r$ but not the angle.

## Preveri se

? Which row is true for a sector with an angle of $90^\circ$ in a circle with radius $6\,\text{cm}$?
- arc $9\pi\,\text{cm}$, sector $3\pi\,\text{cm}^2$
~ The numbers are swapped: $9\pi$ is a quarter of the area $36\pi$, and $3\pi$ is a quarter of the circumference $12\pi$. The arc goes with the circumference.
+ arc $3\pi\,\text{cm}$, sector $9\pi\,\text{cm}^2$
- arc $12\pi\,\text{cm}$, sector $36\pi\,\text{cm}^2$
~ These are the circumference and the area of the full circle. The multiplication by the fraction $\dfrac{90}{360} = \dfrac{1}{4}$ is missing.
- arc $6\pi\,\text{cm}$, sector $18\pi\,\text{cm}^2$
~ This is half of the circle. The angle $90^\circ$ is a quarter of the full angle, not a half.
> The fraction is $\dfrac{1}{4}$. Arc: $\dfrac{1}{4} \cdot 12\pi = 3\pi\,\text{cm}$, sector: $\dfrac{1}{4} \cdot 36\pi = 9\pi\,\text{cm}^2$.

? A circle has an area of $200\,\text{cm}^2$. Estimate the area of a sector with an angle of $89^\circ$.
+ approximately $50\,\text{cm}^2$
- approximately $89\,\text{cm}^2$
~ The number of degrees is not the number of square centimetres. The angle only tells us what part of the circle the sector is.
- approximately $100\,\text{cm}^2$
~ Half of the circle corresponds to an angle of $180^\circ$. The angle $89^\circ$ is almost a right angle, so almost a quarter.
- approximately $25\,\text{cm}^2$
~ That would be an eighth of the circle, an angle of $45^\circ$. The angle $89^\circ$ is almost twice as large.
> $89^\circ$ is almost $90^\circ$, so almost a quarter of the full angle. A quarter of $200\,\text{cm}^2$ is $50\,\text{cm}^2$; the sector is slightly smaller, approximately $49.4\,\text{cm}^2$.

? The angle of a sector stays the same, but we double the radius. Why does the area of the sector become four times as large?
- Because both the angle and the radius double.
~ The angle stays the same, only the radius changes. So the fraction of the circle is the same as before.
+ Because the area contains $r^2 = r \cdot r$: both factors double, $2 \cdot 2 = 4$.
- Because the arc doubles, and the area is always twice the arc.
~ The arc and the area have different units, so the area is not “twice the arc”. The factor of four comes from the square of the radius.
- It does not become four times as large but twice as large, just like the arc.
~ Only the arc becomes twice as long, because $r$ in $2\pi r$ is a single factor. In $\pi r^2$ there are two factors.
> $p_i = \dfrac{\alpha}{360^\circ} \cdot \pi r^2$. The fraction stays the same, but instead of $r \cdot r$ we get $2r \cdot 2r = 4 \cdot r \cdot r$.

? An arc of a circle with radius $9\,\text{cm}$ is $6\pi\,\text{cm}$ long. What is the central angle?
+ $120^\circ$
- $60^\circ$
~ You get this if you take $180^\circ$ for the full angle. The full angle measures $360^\circ$.
- $240^\circ$
~ You get this with a circumference of $9\pi\,\text{cm}$, as if $9\,\text{cm}$ were the diameter. It is the radius, so the circumference is $18\pi\,\text{cm}$.
- $40^\circ$
~ This is $360^\circ : 9$. The radius does not tell us how many parts the circle is cut into; you get the fraction from the arc and the circumference.
> The circumference is $2\pi \cdot 9 = 18\pi\,\text{cm}$. Fraction: $\dfrac{6\pi}{18\pi} = \dfrac{1}{3}$, so $\alpha = \dfrac{1}{3} \cdot 360^\circ = 120^\circ$.

? The minute hand of a wall clock is $12\,\text{cm}$ long. How far does its tip travel in $20$ minutes? ($\pi \approx 3.14$)
- approximately $4.2\,\text{cm}$
~ $20$ minutes is not $20^\circ$. In $60$ minutes the hand turns through $360^\circ$, and in $20$ minutes through a third of that, $120^\circ$.
+ approximately $25.1\,\text{cm}$
- approximately $75.4\,\text{cm}$
~ This is the full circumference $24\pi\,\text{cm}$. In $20$ minutes the tip covers only a third of the circle.
- approximately $150.7\,\text{cm}$
~ This is $\dfrac{1}{3} \cdot \pi \cdot 12^2 = 48\pi$, the area of the sector in $\text{cm}^2$. The path of the tip is an arc.
> $20$ minutes is a third of an hour, so the angle is $120^\circ$. $l = \dfrac{1}{3} \cdot 2\pi \cdot 12\,\text{cm} = 8\pi\,\text{cm} \approx 25.1\,\text{cm}$.

:::simboli
l | arc length | l = \frac{\alpha}{360^\circ} \cdot 2\pi r |
\alpha | central angle | | ° | its vertex is at the centre of the circle
r | radius of the circle | | | for the ISS, r = R + h
p_i | area of the sector | p_i = \frac{\alpha}{360^\circ} \cdot \pi r^2 |
R | Earth's radius | | km | approximately 6400 km
h | height of the station above the Earth's surface | | km
:::
