---
izvirnik: 3e56fe73147e
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

More than 2000 years ago Archimedes of Syracuse proved that a sphere that fits exactly into a cylinder has two thirds of the volume of that cylinder. He was so proud of this discovery that he wanted a cylinder with a sphere inside it carved on his gravestone. Many years later the Roman Cicero recognised his grave, overgrown with bushes, by exactly this image.

Archimedes first had to know how to calculate the cylinder. We still calculate cylinders today, for example in sport. How much water fits into a flask beside the pitch? How much fabric does a seamstress need to cover a foam exercise roller? How much of the court does a roller flatten in one turn? The first question asks for the **volume**, the second and third for the **surface area** or a part of it.

## Razlaga

**A tempting idea.** A coach has three cylindrical water containers. Container B has base radius $3\,\text{cm}$ and height $10\,\text{cm}$. Container A is twice as high, and container C has twice the radius. At first sight it seems that A and C hold the same amount of water, twice as much as B. This is not true. The calculation shows why.

**The cylinder.** A right cylinder has two congruent, parallel circular faces. We call them the **bases**. The curved surface between them is the **lateral surface**. We denote the radius of the base by $r$. The **height** $v$ is the distance between the bases. The line through the centres of the bases is the **axis** of the cylinder; in a right cylinder it is perpendicular to the bases.

**Volume.** Think of the cylinder as a pile of identical thin round discs, like a stack of coins. Each layer has the area of the base $O = \pi r^2$, and the layers reach up to the height $v$. Just as for a prism, the volume is the area of the base times the height:

$$V = \pi r^2 v$$

Now the coach's containers:

| container | $r$ | $v$ | $V$ |
|---|---|---|---|
| B | $3\,\text{cm}$ | $10\,\text{cm}$ | $90\pi\,\text{cm}^3$ |
| A | $3\,\text{cm}$ | $20\,\text{cm}$ | $180\pi\,\text{cm}^3$ |
| C | $6\,\text{cm}$ | $10\,\text{cm}$ | $360\pi\,\text{cm}^3$ |

A really does hold twice as much as B. But C holds four times as much. The radius is squared in the formula: twice the radius gives four times the base area ($6^2 = 36$ against $3^2 = 9$).

:::premisli
A sports bottle has three times the diameter of a narrow test tube of the same height. How many times more liquid does it hold? Make a prediction before you calculate.
---
Nine times more. The diameter is three times larger, so the radius is also three times larger. The base area is $3 \cdot 3 = 9$ times larger, while the height stays the same.
:::

**A second tempting idea: “The lateral surface is curved, so we cannot calculate it.”** Think of the label on a can of tennis balls. When you cut it along the height and peel it off, it lies on the table as a flat **rectangle**. One side is the height $v$. The other side was wrapped exactly once around the edge of the base, so it is as long as the circumference of the circle, $2\pi r$. The lateral surface area is therefore

$$\mathrm{LSA} = 2\pi r v$$

If we cut the cylinder and unfold it onto a plane, we get its **net**: the lateral surface and two circles.

:::risba skica
opis: Net of a cylinder. In the middle there is the rectangle of the lateral surface, with height v and length 2πr. Above it and below it there is one circle each with radius r touching it: these are the bases.
območje: 0; -2,3 .. 7,6; 5,3
enota: 40
pravokotnik: 0,8; 0 .. 7,08; 3 | modra
krog: 3,94; -1 | 1 | oranžna
krog: 3,94; 4 | 1 | oranžna
črta: 3,94; -1 -> 4,94; -1 | oranžna
napis: 4,44; -1 | r | nad
napis: 3,94; 4 | O | sredina
napis: 3,94; 1,5 | lateral surface | sredina
napis: 0,8; 1,5 | v | levo
napis: 6; 3 | 2πr | nad
:::

The **surface area** of a cylinder is the sum of the areas of all the parts of the net: the two bases and the lateral surface.

$$P = 2O + \mathrm{LSA}$$

$$P = 2\pi r^2 + 2\pi r v$$

Both terms have the common factor $2\pi r$, so we can also write $P = 2\pi r (r + v)$.

:::premisli
We double the radius of a cylinder while the height stays the same. The volume becomes four times larger. Does the lateral surface area also become four times larger? And the surface area?
---
No, the lateral surface area only doubles. In the formula $\mathrm{LSA} = 2\pi r v$ the radius is not squared: the rectangle of the lateral surface becomes twice as long but stays the same height. So the surface area neither doubles nor becomes four times larger: the bases become four times larger, while the lateral surface area only doubles.
:::

**The cylinder as a solid of revolution.** A **solid of revolution** is a solid traced out by a plane figure when we rotate it through a full turn about a line. We rotate a rectangle about one of its sides. This side lies on the axis of the cylinder and is its height $v$. The adjacent side is perpendicular to the axis. As it turns it traces out a circle, so its length is the radius $r$, not the diameter.

**Axial section.** We cut the cylinder with a plane that contains the axis. The section is a rectangle with sides $2r$ and $v$: these are two copies of the original rectangle from which the cylinder was made, placed side by side. If the axial section is a square, that is $v = 2r$, the cylinder is **equilateral**.

In the simulation below, “3D: Cylinder (the lateral surface unrolls)”, unroll the lateral surface. Notice that the long side of the rectangle is exactly as long as the edge of the base.

**Units.** We measure surface area in square units ($\text{cm}^2$, $\text{m}^2$) and volume in cubic units ($\text{cm}^3$, $\text{dm}^3$). We have $1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$. Before calculating, write all the lengths in the same unit.

## Rešeni primeri

### Example 1 (easier): a foam roller

A foam roller for loosening up after training has radius $7\,\text{cm}$ and length (height) $30\,\text{cm}$. How much fabric do we need for a cover, without seams? How much space does the roller take up?

**Podatki:** $r = 7\,\text{cm}$, $v = 30\,\text{cm}$
**Iščemo:** the surface area $P$ and the volume $V$

:::formula
$P = 2\pi r^2 + 2\pi r v$ and $V = \pi r^2 v$
:::

**Rešitev:**

1. The base area, which we need in both calculations: $O = \pi \cdot 7^2 = 49\pi \approx 153.94\,\text{cm}^2$.
2. The lateral surface is a rectangle $2\pi r$ by $v$: $\mathrm{LSA} = 2\pi \cdot 7 \cdot 30 = 420\pi \approx 1319.47\,\text{cm}^2$.
3. The cover covers both bases and the lateral surface: $P = 2 \cdot 49\pi + 420\pi = 518\pi \approx 1627.34\,\text{cm}^2$.
4. The volume is the base area times the height: $V = 49\pi \cdot 30 = 1470\pi \approx 4618.14\,\text{cm}^3$.
5. Answer: for the cover we need approximately $1627\,\text{cm}^2$ of fabric, and the roller takes up approximately $4618\,\text{cm}^3$, so about $4.6\,\text{l}$.

### Example 2: a spinning flag

A fan has a rectangular flag with sides $7\,\text{cm}$ and $4\,\text{cm}$. The stick is attached along the longer side. When the fan spins the stick quickly between their palms, the flag traces out a cylinder. What is the volume of this cylinder? What would it be if the stick were along the shorter side?

**Podatki:** sides of the rectangle $7\,\text{cm}$ and $4\,\text{cm}$; the axis of rotation is first along the longer, then along the shorter side
**Iščemo:** the volumes $V_1$ and $V_2$ and which cylinder is larger

:::formula
$V = \pi r^2 v$, where the side along the axis is the height $v$ and the adjacent side is the radius $r$
:::

**Rešitev:**

1. Stick along the longer side: this side is the height, $v = 7\,\text{cm}$. The shorter side traces out a circle, so $r = 4\,\text{cm}$.
2. $V_1 = \pi \cdot 4^2 \cdot 7 = 112\pi \approx 351.86\,\text{cm}^3$.
3. Stick along the shorter side: the roles are swapped, $v = 4\,\text{cm}$ and $r = 7\,\text{cm}$.
4. $V_2 = \pi \cdot 7^2 \cdot 4 = 196\pi \approx 615.75\,\text{cm}^3$.
5. We compare: $196\pi : 112\pi = 1.75$. In the second case the longer side is the radius, which is squared.
6. Answer: the first cylinder has a volume of approximately $352\,\text{cm}^3$, the second approximately $616\,\text{cm}^3$. We get the larger cylinder when we attach the stick to the shorter side.

### Example 3 (harder): a roller on a tennis court

A clay tennis court with its surroundings measures $36\,\text{m}$ by $18\,\text{m}$. The cylinder of the roller has diameter $60\,\text{cm}$ and width $1.2\,\text{m}$. At least how many times must the cylinder turn to roll the whole court once? The strips do not overlap.

**Podatki:** court $36\,\text{m} \times 18\,\text{m}$, diameter $d = 60\,\text{cm}$, width of the cylinder (height) $v = 1.2\,\text{m}$
**Iščemo:** the smallest number of turns $n$

:::formula
$r = \dfrac{d}{2}$, $\mathrm{LSA} = 2\pi r v$, $n = \dfrac{S}{\mathrm{LSA}}$
:::

**Rešitev:**

1. Radius: $r = 60\,\text{cm} : 2 = 30\,\text{cm} = 0.3\,\text{m}$. We write all the lengths in metres, because the court is in metres.
2. In one turn the whole lateral surface rolls over the ground once. So the rolled area is equal to the lateral surface area: $\mathrm{LSA} = 2\pi \cdot 0.3 \cdot 1.2 = 0.72\pi \approx 2.26\,\text{m}^2$.
3. Area of the court: $S = 36 \cdot 18 = 648\,\text{m}^2$.
4. Your turn: calculate $n$ and think about how to round.

:::premisli
What is $n = \dfrac{648\,\text{m}^2}{2.26\,\text{m}^2}$ and how many turns are needed?
---
$n \approx 286.7$ (with the exact value $0.72\pi$ you get $286.5$). We round **up**, because $286$ turns do not roll everything. The cylinder must turn at least $287$ times.
:::

## Pogoste napake

- **“A cylinder twice as wide holds twice as much.”** A pupil thinks that the radius has the same effect as the height. In $V = \pi r^2 v$ the radius is squared, so twice the radius gives four times the volume. When comparing cylinders, first look at whether $r$ or $v$ changes.
- **Diameter instead of radius.** You substitute $d$ into the formula, because that is what is given. With $\pi r^2 v$ you then get a volume that is four times too large. First write down $r = d : 2$.
- **One base too few.** A pupil calculates $P = O + \mathrm{LSA}$ and counts only the bottom. A cylinder has a bottom *and* a lid, so $P = 2O + \mathrm{LSA}$. Only for an open container, for example a bucket, do we deliberately leave out one base.
- **$\pi r^2$ and $2\pi r$ swapped.** $\pi r^2$ is the area of a circle, $2\pi r$ is its circumference. The volume needs the area ($r^2$), the lateral surface needs the circumference ($2\pi r$), because the circumference is the length of the rectangle.
- **Wrong conversion to litres.** A pupil divides $\text{cm}^3$ by $100$. A litre is a cubic decimetre, $1\,\text{l} = 1000\,\text{cm}^3$, so you divide by $1000$.

## Povzetek

- A right cylinder has two congruent circular bases with radius $r$ and a lateral surface. The height $v$ is the distance between the bases.
- Volume: $V = O \cdot v = \pi r^2 v$. Twice the radius gives four times the volume.
- The unrolled lateral surface is a rectangle $2\pi r$ by $v$: $\mathrm{LSA} = 2\pi r v$.
- Surface area: $P = 2O + \mathrm{LSA} = 2\pi r^2 + 2\pi r v = 2\pi r (r + v)$.
- A cylinder is a solid of revolution: it is formed by rotating a rectangle about one side. This side is the height, the adjacent one is the radius.
- The axial section is a rectangle $2r$ by $v$. An equilateral cylinder has $v = 2r$.
- $1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$.

## Drugače: Kot zgodba

One day in the changing room, a can of tennis balls told the story of what it is made of.

“First a machine cut me out of flat sheet metal,” it said. “It cut out two equal circles: the bottom and the lid. Each has area $\pi r^2$. Then it cut off a rectangle and rolled it into a tube. When the tube closed, the long side of the rectangle had wrapped exactly once around the circle. So it is $2\pi r$ long, and as high as I am, $v$.”

“So how much sheet metal did I use? Two circles and a rectangle: $2\pi r^2 + 2\pi r v$. This is my surface area.”

“When I am filled, there is room in me for a pile of thin round layers stacked one on top of another to the top. Each layer has area $\pi r^2$, and the pile is $v$ high. My volume is $\pi r^2 v$.”

Then it looked at the wider flask on the bench: “You are twice as wide as me and just as high. Your layers are four times larger, so you hold four times as much. But for your wrapping you used only a rectangle twice as long.”

## Drugače: Korak za korakom s številkami

A recipe for every cylinder problem:

1. List the data. If the diameter is given, divide it by $2$.
2. Write all the lengths in the same unit.
3. Choose the formula according to what you are looking for.

An example with numbers: $r = 2\,\text{cm}$, $v = 10\,\text{cm}$.

| Looking for | Formula | Calculation |
|---|---|---|
| base area | $O = \pi r^2$ | $\pi \cdot 2^2 = 4\pi\,\text{cm}^2$ |
| lateral surface area | $\mathrm{LSA} = 2\pi r v$ | $2\pi \cdot 2 \cdot 10 = 40\pi\,\text{cm}^2$ |
| surface area | $P = 2O + \mathrm{LSA}$ | $2 \cdot 4\pi + 40\pi = 48\pi\,\text{cm}^2$ |
| volume | $V = O \cdot v$ | $4\pi \cdot 10 = 40\pi\,\text{cm}^3$ |

4. At the end check the units: surface area in $\text{cm}^2$, volume in $\text{cm}^3$. Calculate the approximation $48\pi \approx 150.8\,\text{cm}^2$ only at the end.

## Preveri se

? Three statements about a right cylinder are correct, one does not belong. Which one?
- The bases are congruent circles.
~ This statement is true: the bottom and the lid of a cylinder are equal circles with radius $r$.
- The unrolled lateral surface is a rectangle.
~ This statement is true: we unroll the lateral surface into a rectangle $2\pi r$ by $v$.
+ The unrolled lateral surface is a circular sector.
- The axial section is a rectangle with sides $2r$ and $v$.
~ This statement is true: a plane through the axis cuts the cylinder in a rectangle as wide as the diameter.
> A circular sector is the unrolled lateral surface of a cone. The lateral surface of a cylinder is a rectangle with length $2\pi r$ and height $v$.

? We double the radius of a cylinder while the height stays the same. What happens to the volume?
- It doubles.
~ This would be so if the height were doubled. The radius is squared in $\pi r^2 v$.
+ It becomes four times larger.
- It increases by $2\pi$.
~ When a dimension changes, the volume changes by a factor, not by a constant number.
- It stays the same, because the height is the same.
~ The height does stay the same, but the base becomes larger, and with it the volume.
> The new base area is $\pi (2r)^2 = 4\pi r^2$, so four times larger. With the same height the volume is therefore also four times larger.

? A cylinder has diameter $10\,\text{cm}$ and height $6\,\text{cm}$. A pupil calculated the surface area: (1) $r = 5\,\text{cm}$; (2) $O = \pi \cdot 5^2 = 25\pi$; (3) $\mathrm{LSA} = 2\pi \cdot 5 \cdot 6 = 60\pi$; (4) $P = O + \mathrm{LSA} = 85\pi\,\text{cm}^2$. Which step is wrong?
- step (1)
~ The radius really is half of the diameter, $10 : 2 = 5$.
- step (2)
~ The area of a circle with radius $5$ really is $25\pi$.
- step (3)
~ The lateral surface area really is $2\pi r v = 60\pi$.
+ step (4)
> A cylinder has two bases: $P = 2O + \mathrm{LSA} = 50\pi + 60\pi = 110\pi\,\text{cm}^2$.

? We rotate a rectangle with sides $3\,\text{cm}$ and $5\,\text{cm}$ about the side of length $5\,\text{cm}$. What is the volume of the resulting cylinder?
- $75\pi\,\text{cm}^3$
~ You swapped the roles of the sides. The side along the axis ($5\,\text{cm}$) is the height, the other is the radius.
- $15\pi\,\text{cm}^3$
~ You forgot to square the radius: $\pi \cdot 3 \cdot 5$.
- $30\pi\,\text{cm}^3$
~ This is the lateral surface area $2\pi r v$, not the volume.
+ $45\pi\,\text{cm}^3$
> The side along the axis is the height, $v = 5\,\text{cm}$, the other side is the radius, $r = 3\,\text{cm}$. $V = \pi \cdot 3^2 \cdot 5 = 45\pi\,\text{cm}^3$.

? A team flask has the shape of a cylinder with radius $10\,\text{cm}$ and height $32\,\text{cm}$. Approximately how much drink does it hold?
- approximately $1\,\text{l}$
~ You forgot to square the radius: $\pi \cdot 10 \cdot 32 \approx 1005\,\text{cm}^3$.
- approximately $2\,\text{l}$
~ This is the lateral surface area $2\pi r v \approx 2011\,\text{cm}^2$, which tells you how much wrapping there is, not how much fits inside.
+ approximately $10\,\text{l}$
- approximately $100\,\text{l}$
~ In the conversion you divided by $100$. Because $1\,\text{l} = 1000\,\text{cm}^3$, you divide by $1000$.
> $V = \pi \cdot 10^2 \cdot 32 = 3200\pi \approx 10\,053\,\text{cm}^3$. Because $1\,\text{l} = 1000\,\text{cm}^3$, the flask holds approximately $10\,\text{l}$.

:::simboli
V | volume of the cylinder | V = \pi r^2 v | |
r | radius of the base | r = \frac{d}{2} | |
v | height of the cylinder | | | distance between the bases
O | area of the base | O = \pi r^2 | |
\mathrm{LSA} | lateral surface area | \mathrm{LSA} = 2\pi r v | | the unrolled lateral surface is a rectangle
P | surface area of the cylinder | P = 2O + \mathrm{LSA} | |
d | diameter of the base | | |
S | area of the court | | m^2 | Example 3
n | number of turns of the roller | n = \frac{S}{\mathrm{LSA}} | – | we round up
:::
