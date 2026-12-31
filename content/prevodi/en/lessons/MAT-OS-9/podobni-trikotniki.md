---
izvirnik: 26dc955c19e7
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

At the checkout you get a bag with the shop's sticker on it: a triangular logo with sides $3\,\text{cm}$, $4\,\text{cm}$ and $5\,\text{cm}$. When you step outside, you see the same logo on a large poster in the shop window. The poster is much bigger, and yet you know at once that it is the “same” sign.

A builders' merchant sells triangular metal shelf brackets in two sizes. The sales assistant says: “The large one is the same as the small one, only bigger.” A shelf sits on it just as horizontally as on the small one.

The sticker and the bracket look very different, but they hide the same idea: **same shape, different size**. How do we check this with a ruler? How much does a frame for the poster cost if we know only the sticker? How do you measure the height of a pole without climbing it? The answer to all three questions is the **similarity** of triangles.

## Razlaga

**1. Picture.** The graphic designer also printed the logo from the sticker on a leaflet, twice as large.

:::risba skica
opis: Two right-angled triangles. On the left the sticker with shorter sides 4 cm and 3 cm and hypotenuse 5 cm. On the right the leaflet with shorter sides 8 cm and 6 cm and hypotenuse 10 cm. Both have the right angle at the bottom left and an equally sloping hypotenuse.
območje: 0; 0 .. 17; 8,5
enota: 18
lik: 1,5; 1 -> 5,5; 1 -> 1,5; 4 | modra zaprto
pravikot: 1,5; 1 | 5,5; 1 | 1,5; 4
napis: 3,5; 1 | 4 cm | pod
napis: 1,5; 2,5 | 3 cm | levo
napis: 3,5; 2,5 | 5 cm | nad desno
napis: 3,5; 5 | sticker | sredina
lik: 8; 1 -> 16; 1 -> 8; 7 | oranžna zaprto
pravikot: 8; 1 | 16; 1 | 8; 7
napis: 12; 1 | 8 cm | pod
napis: 8; 4 | 6 cm | levo
napis: 12; 4 | 10 cm | nad desno
napis: 12; 8 | leaflet | sredina
podnapis: The leaflet is the sticker enlarged with ratio 2.
:::

The right angle has stayed a right angle. The hypotenuse slopes equally in both pictures; with a protractor you can measure that the other two angles are equal as well.

**2. Table.** We arrange the sides by size and compare them in order:

| side | sticker | leaflet | leaflet : sticker |
|---|---|---|---|
| shortest | $3\,\text{cm}$ | $6\,\text{cm}$ | $2$ |
| middle | $4\,\text{cm}$ | $8\,\text{cm}$ | $2$ |
| longest | $5\,\text{cm}$ | $10\,\text{cm}$ | $2$ |

All the sides have been multiplied by **the same number**. An enlargement preserves angles and multiplies lengths.

:::premisli
Another designer would “enlarge” the logo by adding $3\,\text{cm}$ to each side: they would get $6\,\text{cm}$, $7\,\text{cm}$ and $8\,\text{cm}$. Would this still be the same sign? Why?
---
It would not. The ratios $\dfrac{6}{3} = 2$, $\dfrac{7}{4} = 1.75$ and $\dfrac{8}{5} = 1.6$ are not equal, so the shape changes. Such a triangle does not even have a right angle, since $6^2 + 7^2 = 85$, while $8^2$ is $64$.
:::

**3. Similar triangles.** Two parts are **corresponding** if they match each other in the enlargement, like the right angle of the sticker and the right angle of the leaflet. A symbol with a prime ($a'$, $\alpha'$) means the corresponding part of the second triangle. Triangles $ABC$ and $A'B'C'$ are **similar**, written $\triangle ABC \sim \triangle A'B'C'$, if both properties hold:

- the corresponding angles are equal: $\alpha = \alpha'$, $\beta = \beta'$, $\gamma = \gamma'$,
- the corresponding sides are in the same ratio:

$$\frac{a'}{a} = \frac{b'}{b} = \frac{c'}{c} = k$$

**4. Similarity ratio.** The number $k$ is the **similarity ratio**. It tells us by what number we multiply each side of the first triangle to get the corresponding side of the second.

- $k > 1$: the second triangle is an enlargement.
- $k < 1$: the second triangle is a reduction.
- $k = 1$: the triangles are congruent.

**5. Corresponding sides.** Corresponding sides lie opposite equal angles. The shortest side corresponds to the shortest, the longest to the longest. So always first find which angles are equal, and only then compare the sides.

**6. Similarity criteria.** For similarity you do not need to check all three angles and all three sides. One of the following is enough:

- **AA:** two pairs of corresponding angles are equal.
- **SSS:** all three pairs of corresponding sides are in the same ratio: $\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c}$.
- **SAS:** two pairs of corresponding sides are in the same ratio and the angles between them are equal.
- **SSA:** two pairs of corresponding sides are in the same ratio and the angles opposite the longer of these two sides are equal.

:::premisli
Why are two pairs of angles enough in the AA criterion? What about the third angle?
---
The angles of a triangle add up to $180^\circ$, so the third angle is $\gamma = 180^\circ - \alpha - \beta$. If two pairs of angles match, the third pair matches too.
:::

**7. Perimeter.** If the similarity ratio is $k$, all corresponding lengths are in the ratio $k$, and so are the perimeters: $o' = k \cdot o$. For the sticker and the leaflet $o = 12\,\text{cm}$ and $o' = 24\,\text{cm}$.

Try it yourself: in the simulation “Similar triangles” move the slider $k$ between $0.5$ and $2$. Notice that each side of the image is $k$ times the corresponding side of the original figure (for $k < 1$ it is shorter), while the shape stays the same.

## Rešeni primeri

### Example 1: are the triangles similar (SSS)

The logo on the sticker has sides $3\,\text{cm}$, $4\,\text{cm}$ and $5\,\text{cm}$, and the logo on the poster $36\,\text{cm}$, $48\,\text{cm}$ and $60\,\text{cm}$. Are the triangles similar? What is the similarity ratio and what are the perimeters?

**Podatki:** sticker $3\,\text{cm}$, $4\,\text{cm}$, $5\,\text{cm}$; poster $36\,\text{cm}$, $48\,\text{cm}$, $60\,\text{cm}$
**Iščemo:** whether they are similar, the ratio $k$, the perimeters $o$ and $o'$

:::formula
SSS: $\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c} = k$; perimeter $o' = k \cdot o$
:::

**Rešitev:**

1. We arrange the sides by size and compare the pairs: shortest with shortest, middle with middle, longest with longest.
2. The ratios: $\dfrac{36}{3} = 12$, $\dfrac{48}{4} = 12$, $\dfrac{60}{5} = 12$.
3. All three ratios are equal, so by the SSS criterion the triangles are similar, $k = 12$.
4. The perimeters: $o = 3 + 4 + 5 = 12\,\text{cm}$ and $o' = 36 + 48 + 60 = 144\,\text{cm}$. Indeed $o' = k \cdot o = 12 \cdot 12 = 144$ ✓.
5. Answer: the triangles are similar with ratio $12$; the perimeters are $12\,\text{cm}$ and $144\,\text{cm}$.

### Example 2: missing sides

Triangles $ABC$ and $A'B'C'$ are similar. Triangle $ABC$ has sides $a = 4\,\text{cm}$, $b = 6\,\text{cm}$, $c = 8\,\text{cm}$. In triangle $A'B'C'$ the corresponding side is $a' = 10\,\text{cm}$. Calculate $b'$ and $c'$.

**Podatki:** $a = 4\,\text{cm}$, $b = 6\,\text{cm}$, $c = 8\,\text{cm}$, $a' = 10\,\text{cm}$, $\triangle ABC \sim \triangle A'B'C'$
**Iščemo:** the sides $b'$ and $c'$

:::formula
$k = \dfrac{a'}{a}$, then $b' = k \cdot b$ and $c' = k \cdot c$
:::

**Rešitev:**

1. We get the similarity ratio from the pair we know completely: $k = \dfrac{10}{4} = 2.5$.
2. All corresponding sides are in the same ratio, so we multiply each by $k$: $b' = 2.5 \cdot 6 = 15\,\text{cm}$.
3. Likewise: $c' = 2.5 \cdot 8 = 20\,\text{cm}$.
4. Check: $\dfrac{15}{6} = 2.5$ and $\dfrac{20}{8} = 2.5$ ✓.
5. Answer: $b' = 15\,\text{cm}$ and $c' = 20\,\text{cm}$.

### Example 3 (harder): a light strip around the logo

The shop orders a new poster with the logo from the sticker ($3\,\text{cm}$, $4\,\text{cm}$, $5\,\text{cm}$). The longest side of the logo on the poster should measure $150\,\text{cm}$. The edge of the logo is trimmed with a light strip that costs $6\,€$ per metre. How much does the strip cost?

**Podatki:** sticker $a = 3\,\text{cm}$, $b = 4\,\text{cm}$, $c = 5\,\text{cm}$; $c' = 150\,\text{cm}$; price of the strip $6\,€$ per $1\,\text{m}$
**Iščemo:** the price of the strip for the perimeter of the logo on the poster

:::formula
$k = \dfrac{c'}{c}$, $o' = k \cdot o$, price $=$ length in metres $\cdot$ price per metre
:::

**Rešitev:**

1. The longest side corresponds to the longest, so $k = \dfrac{150}{5} = 30$.
2. The perimeter of the sticker is $o = 3 + 4 + 5 = 12\,\text{cm}$. Because all lengths are multiplied by $k$, $o' = 30 \cdot 12 = 360\,\text{cm}$.
3. Check by sides: $30 \cdot 3 = 90$, $30 \cdot 4 = 120$ and $90 + 120 + 150 = 360$ ✓.
4. The price is given per metre, so we convert: $360\,\text{cm} = 3.6\,\text{m}$.
5. Price: $3.6 \cdot 6 = 21.6$, so $21.60\,€$.
6. Answer: the strip costs $21.60\,€$.

### Example 4: your turn – the height of a pole from its shadow

In front of the shop stands an advertising pole. The owner would like to hang a flag at the top, so he needs its height. A stick $1.5\,\text{m}$ tall casts a shadow $2\,\text{m}$ long. At the same time the pole casts a shadow $12\,\text{m}$ long. How tall is the pole?

**Podatki:** height of the stick $h_p = 1.5\,\text{m}$, shadow of the stick $s_p = 2\,\text{m}$, shadow of the pole $s = 12\,\text{m}$
**Iščemo:** the height of the pole $h$

:::formula
$\dfrac{h}{h_p} = \dfrac{s}{s_p}$
:::

**Rešitev:**

1. The stick and its shadow form a right-angled triangle, and so do the pole and its shadow. The Sun's rays are parallel, so they reach the ground at the same angle. The triangles have a right angle and one more equal angle, so by the AA criterion they are similar.
2. Height corresponds to height, shadow to shadow. The shadow of the pole is $\dfrac{12}{2} = 6$ times longer than the shadow of the stick.
3. Calculate the height of the pole yourself, then check.

:::premisli
What is the height of the pole $h$?
---
$h = 6 \cdot 1.5\,\text{m} = 9\,\text{m}$. The pole is $6$ times taller than the stick, because its shadow is $6$ times longer.
:::

## Pogoste napake

- **Wrong pairs of sides.** You compare sides that do not correspond. Always find the equal angles or arrange the sides by size.
- **Inverted ratio.** If $k = \dfrac{a'}{a}$, then $a' = k \cdot a$ and $a = \dfrac{a'}{k}$. Check that it makes sense: an enlargement must have longer sides.
- **Adding instead of multiplying.** If the side $5$ grows to $15$, not every side gets $10$ longer; every side is multiplied by $3$. Adding the same number changes the shape.
- **Not checking enough.** A single matching ratio of sides, an equal perimeter, or the fact that both triangles are isosceles does not yet mean similarity. For SSS all three ratios must be equal.
- **Perimeter treated like area.** The perimeter is multiplied by $k$, not by $k^2$. It is the area that is multiplied by $k^2$.

## Povzetek

- Two triangles are similar if their corresponding angles are equal and their corresponding sides are proportional: same shape, possibly different size.
- Similarity ratio $k = \dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c}$; $k > 1$ enlargement, $k < 1$ reduction, $k = 1$ congruence.
- We prove similarity with the criteria AA, SSS, SAS, SSA.
- Corresponding sides lie opposite equal angles; the shortest corresponds to the shortest.
- All lengths, including the perimeter, are multiplied by $k$; we do not add the same number to the sides.
- With similarity we measure heights from shadows and calculate the sizes of enlargements.

## Drugače: Z analogijo

Similarity is like a photocopier set to $200\,\%$. Every line segment on the copy is twice as long, but the machine does not change the angles: a right angle stays a right angle, an angle of $40^\circ$ stays $40^\circ$.

Or like a recipe. If you convert a pancake recipe for $4$ people to $8$ people, you double **every** ingredient: flour, milk and eggs. The pancakes are the same, there are just more of them. But if you add $100\,\text{g}$ to every ingredient, the ratio of the ingredients is spoiled and the batter is no longer the same. It is the same with a triangle: we multiply the sides by the same $k$, we do not add the same number to them.

## Drugače: Iz vsakdanjega življenja

**Map.** On a map with a scale of $1 : 100\,000$, $1\,\text{cm}$ is $100\,000\,\text{cm} = 1\,\text{km}$ in reality. A triangle that you draw on the map between three villages is similar to the real triangle between the villages, and the similarity ratio is the scale.

**Shadow.** We measure tall things by their shadow. At the same moment the shadows of all objects are proportional to their heights. If your shadow is twice as long as your height, the shadow of a tower is also twice as long as its height.

**Scale models.** A model car at a scale of $1 : 18$ is a reduction of the real thing. All lengths are $18$ times shorter, but the angles are the same.

## Drugače: Bolj natančno

**Why are two angles enough (AA)?** When you know two angles of a triangle, the third is completely determined: $\gamma = 180^\circ - \alpha - \beta$. So if two triangles have two equal angles, all three are equal. And triangles with equal angles have the same shape, since the shape of a triangle is determined by its angles. They can differ only in size, so their sides are proportional.

**Why is it not enough for only two ratios to match?** Take the triangle $4, 6, 8$. A second triangle has its first two sides $6$ and $9$, so in the ratio $1.5$. Its third side is not necessarily $12$. It can also be $13$; then $\dfrac{13}{8} = 1.625$ and the triangles are not similar. That is why the SAS and SSA criteria require one more piece of information about an angle.

**Areas.** If two triangles are similar with ratio $k$, then:

- the ratio of the perimeters is $k$,
- the ratio of the areas is $k^2$.

Example: a right-angled triangle with shorter sides $3\,\text{cm}$ and $4\,\text{cm}$ has area $\dfrac{3 \cdot 4}{2} = 6\,\text{cm}^2$. A similar triangle with $k = 2$ has shorter sides $6\,\text{cm}$ and $8\,\text{cm}$ and area $\dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$. Indeed $24 = 2^2 \cdot 6$.

## Preveri se

? A shop has two triangular shelf brackets, a small one and a large one. In both you measure the angles $90^\circ$ and $35^\circ$. What can you conclude with certainty?
- Nothing, because we do not know any of the sides.
~ By the AA criterion two pairs of equal angles are enough; you do not need to measure sides for similarity.
- The brackets are congruent.
~ They would be congruent only if they were the same size ($k = 1$). Equal angles guarantee only the same shape.
+ The brackets are similar by the AA criterion.
> The third angle in both is $180^\circ - 90^\circ - 35^\circ = 55^\circ$. All the angles match, so the triangles are similar. The size may differ.

? A triangle has sides $2\,\text{cm}$, $3\,\text{cm}$, $4\,\text{cm}$. The triangles $P$ ($4$, $6$, $8$), $Q$ ($1$; $1.5$; $2$) and $R$ ($6$, $9$, $12$) are similar to it. What is their order by similarity ratio, from smallest to largest?
- $P$, $Q$, $R$
~ $Q$ has shorter sides than the original triangle, so its $k$ is less than $1$ and it must come first.
- $R$, $P$, $Q$
~ This is the order from largest to smallest. $R$ is the greatest enlargement.
+ $Q$, $P$, $R$
> The ratios are $Q$: $\dfrac{1}{2} = 0.5$, $P$: $\dfrac{4}{2} = 2$ and $R$: $\dfrac{6}{2} = 3$. $Q$ is a reduction, $P$ and $R$ are enlargements.

? What happens to the perimeter of a triangle if we multiply all its sides by $3$?
- The perimeter increases by $3\,\text{cm}$.
~ Multiplying is not adding: every side is tripled, so their sum is tripled too.
- The perimeter becomes $9$ times larger.
~ $9 = 3^2$ is true for area. The perimeter is a sum of lengths, so it is multiplied by $k = 3$.
+ The perimeter becomes $3$ times larger.
> $o' = 3a + 3b + 3c = 3(a + b + c) = 3 \cdot o$.

? Two triangles are similar. A pair of corresponding sides measures $5\,\text{cm}$ and $15\,\text{cm}$. One of the sides of the smaller triangle measures $4\,\text{cm}$. What is its corresponding side in the larger triangle?
- $14\,\text{cm}$
~ Here the difference $15 - 5 = 10$ has been added to the side. In similarity we multiply the sides by $k$.
- $\dfrac{4}{3}\,\text{cm}$
~ Here $4$ has been divided by $k$ instead of multiplied. The larger triangle must have longer sides.
+ $12\,\text{cm}$
> The similarity ratio is $k = \dfrac{15}{5} = 3$, so the corresponding side is $3 \cdot 4 = 12\,\text{cm}$.

? The logo on a sticker has perimeter $12\,\text{cm}$ and longest side $5\,\text{cm}$. On a poster the longest side measures $100\,\text{cm}$. A frame around the logo costs $3\,€$ per metre. How much does the frame cost?
- $720\,€$
~ The perimeter $240\,\text{cm}$ has been multiplied by the price per metre without converting to metres.
+ $7.20\,€$
- $144\,€$
~ The perimeter has been multiplied by $k^2 = 400$, as for area. The perimeter is multiplied by $k = 20$.
- $8.91\,€$
~ $95\,\text{cm}$ has been added to every side, as if all of them got longer by the same length. The sides are multiplied by $k$.
> $k = \dfrac{100}{5} = 20$, $o' = 20 \cdot 12 = 240\,\text{cm} = 2.4\,\text{m}$, price $2.4 \cdot 3 = 7.2$, so $7.20\,€$.

:::simboli
a, b, c | sides of the triangle | | cm
\alpha, \beta, \gamma | interior angles of the triangle | \alpha + \beta + \gamma = 180^\circ | °
\alpha', \beta', \gamma' | corresponding angles of the similar triangle | \alpha' = \alpha | ° | similar triangles have equal corresponding angles
a', b', c' | corresponding sides of the similar triangle | a' = k \cdot a | cm
k | similarity ratio | k = \frac{a'}{a} | – | $k > 1$ enlargement, $k < 1$ reduction
o | perimeter of the first triangle | o = a + b + c | cm
o' | perimeter of the similar triangle | o' = k \cdot o | cm
h | height of the pole | h = h_p \cdot \frac{s}{s_p} | m
h_p | height of the stick | | m
s | length of the pole's shadow | | m
s_p | length of the stick's shadow | | m
:::
