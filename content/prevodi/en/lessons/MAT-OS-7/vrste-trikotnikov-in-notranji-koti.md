---
izvirnik: 00c274e2de1f
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Take a sheet of paper and scissors. Cut out a triangle, any triangle, it can be quite lopsided. Mark each corner with an arc. Then tear off all three corners and place them next to each other so that their tips meet at one point.

What do you get? The outer edges of the corners form a straight line. Try it with a very narrow or a very wide triangle too: the line is straight again. So the three angles of any triangle together make a straight angle.

Carpenters and joiners make good use of this. When they build a triangular bracket for a shelf or a roof frame, they measure two angles, calculate the third and set the saw to it.

## Razlaga

**1. The parts of a triangle.** A triangle has three **vertices** $A$, $B$, $C$, three **sides** $a$, $b$, $c$ and three **interior angles** $\alpha$, $\beta$, $\gamma$. The angle $\alpha$ is at vertex $A$, and the side $a$ lies opposite this vertex.

*Preveri v eni vrstici:* which angle lies opposite the side $b$? (The angle $\beta$.)

**2. Types by sides.** We compare the lengths of the sides.

| type | sides | angles |
|---|---|---|
| scalene | all of different lengths | all different |
| isosceles | two equal sides | base angles equal |
| equilateral | all three equal | all three equal |

In an isosceles triangle the two equal sides are simply called the **equal sides** (sometimes legs), and the third side is called the **base**. The base angles are equal. The converse is also true: if two angles of a triangle are equal, the triangle is isosceles. The vertex between the equal sides is called the apex.

*Preveri v eni vrstici:* is an equilateral triangle also isosceles? (Yes, since it even has all three sides equal.)

**3. Types by angles.** A triangle is **acute-angled** if all three angles are acute. A **right-angled** triangle has one right angle, and an **obtuse-angled** triangle has one obtuse angle.

*Preveri v eni vrstici:* what type is a triangle with angles $30^\circ$, $60^\circ$, $90^\circ$? (Right-angled.)

**4. The sum of the interior angles.** The paper experiment shows a rule that holds for every triangle:

$$\alpha + \beta + \gamma = 180^\circ$$

From two known angles you get the third by subtracting: $\gamma = 180^\circ - \alpha - \beta$.

:::premisli
Can you draw a triangle with two obtuse angles? Predict and say why.
---
No. Two obtuse angles alone are already more than $180^\circ$ together, so nothing would be left for the third angle. There can also be at most one right angle: two right angles together are already $180^\circ$.
:::

**5. Consequences for special triangles.**

- Equilateral: three equal angles make $180^\circ$, so each measures $180^\circ : 3 = 60^\circ$.
- Isosceles: if you know the apex angle $\gamma$, the base angles are $(180^\circ - \gamma) : 2$.
- Right-angled: the acute angles together measure $180^\circ - 90^\circ = 90^\circ$. So they are complementary.

*Preveri v eni vrstici:* in a right-angled triangle one acute angle is $45^\circ$; how large is the other? ($45^\circ$, the triangle is isosceles.)

**6. The exterior angle.** Extend a side of the triangle past a vertex, as if you were extending a wooden strip past the edge of the bracket. The angle between the extension and the neighbouring side is the **exterior angle**. We mark it with a prime: $\alpha'$, $\beta'$, $\gamma'$. The exterior and interior angles at the same vertex are supplementary:

$$\alpha + \alpha' = 180^\circ$$

*Preveri v eni vrstici:* an interior angle measures $70^\circ$; how large is the exterior angle at the same vertex? ($110^\circ$.)

**7. The exterior angle theorem.** At vertex $C$ we have $\gamma' = 180^\circ - \gamma$. From the angle sum we also know that $\alpha + \beta = 180^\circ - \gamma$. The right-hand sides are equal, so:

$$\gamma' = \alpha + \beta$$

An exterior angle equals the sum of the two interior angles that are **not** at the same vertex.

:::premisli
Why is an exterior angle always larger than each of these two interior angles?
---
Because it is their sum, and both are greater than $0^\circ$. For example, for $\alpha = 40^\circ$ and $\beta = 60^\circ$ we get $\gamma' = 100^\circ$, more than either of them alone.
:::

**8. The sum of the exterior angles.** At each vertex take one exterior angle, all in the same direction around the triangle. These three angles add up to $360^\circ$, a full turn.

In the simulation below, “Types of triangles and the angle sum”, drag vertex $C$ until the angle $\gamma$ is a right angle. Watch how the three angles below always fit together into a straight line, and how much $\alpha$ and $\beta$ measure together.

## Rešeni primeri

### Example 1: a shelf bracket

A joiner is making a triangular bracket for a shelf. The angle at vertex $A$ measures $55^\circ$, and at vertex $B$ $70^\circ$. How large is the angle at $C$? What type of triangle is the bracket by its angles and by its sides?

**Podatki:** $\alpha = 55^\circ$, $\beta = 70^\circ$
**Iščemo:** the angle $\gamma$ and the type of triangle

:::formula
$\gamma = 180^\circ - \alpha - \beta$
:::

**Rešitev:**

1. The sum of the interior angles is $180^\circ$, so we subtract both known angles.
2. $\gamma = 180^\circ - 55^\circ - 70^\circ = 55^\circ$.
3. All three angles are less than $90^\circ$, so the triangle is acute-angled.
4. The angles $\alpha$ and $\gamma$ are equal, so the triangle is isosceles.
5. We check: $55^\circ + 70^\circ + 55^\circ = 180^\circ$.
6. Answer: the angle at $C$ measures $55^\circ$. The bracket is an acute-angled isosceles triangle.

### Example 2: a roof frame

A roof frame has the shape of an isosceles triangle: the rafters are the equal sides and the ceiling beam is the base. The angle at the ridge (the apex) measures $100^\circ$. At what angle does a rafter meet the ceiling beam?

**Podatki:** isosceles triangle, apex angle $\gamma = 100^\circ$
**Iščemo:** the base angles $\alpha = \beta$

:::formula
$\alpha + \beta + \gamma = 180^\circ$ and $\alpha = \beta$, so $\alpha = (180^\circ - \gamma) : 2$
:::

**Rešitev:**

1. The base angles are equal, and together they measure $180^\circ - 100^\circ = 80^\circ$.
2. Each angle is half of this: $80^\circ : 2 = 40^\circ$.
3. We check: $40^\circ + 40^\circ + 100^\circ = 180^\circ$.
4. Answer: a rafter meets the ceiling beam at an angle of $40^\circ$.

### Example 3: a wooden tile, the inverse problem

On a triangular wooden tile we extend a side past vertex $C$. The exterior angle at $C$ measures $116^\circ 15'$, and the interior angle at $A$ measures $48^\circ 25'$. How large are the interior angles at $B$ and at $C$?

**Podatki:** $\gamma' = 116^\circ 15'$, $\alpha = 48^\circ 25'$
**Iščemo:** the angles $\beta$ and $\gamma$

:::formula
$\gamma' = \alpha + \beta$, so $\beta = \gamma' - \alpha$; $\gamma = 180^\circ - \gamma'$
:::

**Rešitev:**

1. The exterior angle at $C$ is the sum of the interior angles at $A$ and $B$, so $\beta = \gamma' - \alpha$.
2. There are not enough minutes in $\gamma'$, so we exchange $1^\circ$ for $60'$: $116^\circ 15' = 115^\circ 75'$.
3. $\beta = 115^\circ 75' - 48^\circ 25' = 67^\circ 50'$.
4. The interior and exterior angles at $C$ are supplementary: $\gamma = 180^\circ - 116^\circ 15' = 179^\circ 60' - 116^\circ 15' = 63^\circ 45'$.
5. We check the sum: $48^\circ 25' + 67^\circ 50' + 63^\circ 45' = 178^\circ 120' = 180^\circ$.
6. Answer: $\beta = 67^\circ 50'$ and $\gamma = 63^\circ 45'$.

### Example 4: your turn

A staircase stringer, the floor and a vertical wall form a right-angled triangle. The stringer rises at an angle of $37^\circ$ to the floor. How large is the other acute angle (between the stringer and the wall)? How large is the exterior angle at the foot of the stringer if we extend the floor past the foot, away from the wall?

**Podatki:** right-angled triangle, $\alpha = 37^\circ$, $\gamma = 90^\circ$
**Iščemo:** the other acute angle $\beta$ and the exterior angle $\alpha'$

:::formula
$\alpha + \beta = 90^\circ$; $\alpha' = 180^\circ - \alpha$ (or $\alpha' = \beta + \gamma$)
:::

**Rešitev:**

1. In a right-angled triangle the acute angles are complementary.
2. The exterior angle at the foot is supplementary to the interior angle $\alpha$.
3. Calculate it yourself and check in both ways:

:::premisli
How large are $\beta$ and $\alpha'$?
---
$\beta = 90^\circ - 37^\circ = 53^\circ$ and $\alpha' = 180^\circ - 37^\circ = 143^\circ$. Check with the exterior angle theorem: $53^\circ + 90^\circ = 143^\circ$.
:::

## Pogoste napake

- **A sum of $360^\circ$.** For the angles $89^\circ$ and $88^\circ$ a pupil gets $183^\circ$ for the third angle. They are thinking of a quadrilateral or a full turn. In a triangle the sum is $180^\circ$, so the third angle measures only $3^\circ$.
- **The exterior angle equals the interior one.** The exterior and interior angles at the same vertex are supplementary, together they measure $180^\circ$. They are equal only for a right angle.
- **Using the wrong angles in the theorem.** The exterior angle at $C$ is the sum of the angles at $A$ and $B$, not a sum that also includes $\gamma$. If you subtract $\alpha + \beta$ from $180^\circ$, you get the interior angle $\gamma$, not the exterior one.
- **The apex angle is the equal one.** In an isosceles triangle the base angles are equal. The apex angle can be different.
- **Forgetting to divide by $2$.** With an apex angle of $110^\circ$, $70^\circ$ is left for the base. This is the sum of both base angles; each measures $35^\circ$.

## Povzetek

- By sides: scalene, isosceles, equilateral. By angles: acute-angled, right-angled, obtuse-angled.
- Sum of the interior angles: $\alpha + \beta + \gamma = 180^\circ$. A triangle has at most one right or obtuse angle.
- An equilateral triangle has all angles equal to $60^\circ$. An isosceles one has equal base angles: $(180^\circ - \gamma) : 2$.
- In a right-angled triangle the acute angles are complementary.
- The exterior and interior angles at the same vertex are supplementary: $\alpha + \alpha' = 180^\circ$.
- An exterior angle is the sum of the non-adjacent interior angles: $\gamma' = \alpha + \beta$.
- The sum of the exterior angles (one at each vertex) is $360^\circ$.

## Drugače: Na sliki

Imagine a triangle with the base $AB$ at the bottom and the vertex $C$ at the top. Through $C$ draw a horizontal line parallel to $AB$. At $C$ three angles now stand next to each other along this line:

- on the left an angle equal to $\alpha$,
- in the middle the interior angle $\gamma$,
- on the right an angle equal to $\beta$.

Together they fill the line, that is $180^\circ$. This is the same picture as in the paper experiment, except that you do not have to tear off the corners.

Draw the exterior angle at $B$ like this: extend the side $AB$ to the right past $B$. Between the extension and the side $BC$ is the exterior angle $\beta'$. The interior angle $\beta$ and $\beta'$ lie on the same line, next to each other.

## Drugače: Bolj natančno

**Why the sum is $180^\circ$.** Through $C$ we draw a line $p$ parallel to the side $AB$. The angle at $C$ between the line $p$ and the side $CA$ has arms parallel to the arms of the angle $\alpha$, but both pointing in the opposite direction. Such angles are equal. The same is true for the angle at $C$ between $p$ and $CB$ and the angle $\beta$. These two angles and $\gamma$ together form a straight angle, so $\alpha + \beta + \gamma = 180^\circ$.

**The sum of the exterior angles.** Each exterior angle is supplementary to the interior one:

$$\alpha' + \beta' + \gamma' = (180^\circ - \alpha) + (180^\circ - \beta) + (180^\circ - \gamma)$$

That is $3 \cdot 180^\circ - (\alpha + \beta + \gamma) = 540^\circ - 180^\circ = 360^\circ$.

**A walk around the triangle.** A carpenter walks around a triangular frame along its edges. At each vertex he turns through exactly the exterior angle. When he comes back to the start and faces the original direction, he has made a full turn, $360^\circ$.

## Preveri se

? Which set of three angles belongs to an isosceles right-angled triangle?
- $90^\circ$, $60^\circ$, $30^\circ$
~ This triangle is right-angled but scalene: no two of its angles are equal.
+ $90^\circ$, $45^\circ$, $45^\circ$
- $60^\circ$, $60^\circ$, $60^\circ$
~ This is an equilateral triangle, which is acute-angled, not right-angled.
- $90^\circ$, $90^\circ$, $0^\circ$
~ An angle of $0^\circ$ cannot be an angle of a triangle. Two right angles already use up all $180^\circ$.
> There is one right angle; the other two are equal and together measure $90^\circ$, so each is $45^\circ$.

? A triangle has angles of $89^\circ$ and $88^\circ$. Approximately how large is the third angle?
- approximately $90^\circ$
~ The angles of a triangle do not have to be similar. Two almost right angles use up almost all $180^\circ$.
+ very small, approximately $3^\circ$
- approximately $183^\circ$
~ You get this from a sum of $360^\circ$. That holds for a quadrilateral; in a triangle the sum is $180^\circ$.
> The known angles together measure almost $180^\circ$, so only $180^\circ - 177^\circ = 3^\circ$ is left for the third. The triangle is very narrow.

? Why can a triangle not have two obtuse angles?
- Because obtuse angles in a triangle occur only at vertex $C$.
~ The labels of the vertices are arbitrary. The obtuse angle can be at any vertex.
+ Because these two angles alone would already be more than $180^\circ$ together.
- Because every triangle must be acute-angled.
~ Not true: right-angled and obtuse-angled triangles exist. An obtuse-angled one has exactly one obtuse angle.
> The sum of all three angles is $180^\circ$. Two angles larger than $90^\circ$ would already exceed this sum.

? The exterior angle at vertex $C$ measures $130^\circ$, and the interior angle $\alpha = 50^\circ$. How large is the interior angle $\beta$?
- $50^\circ$
~ This is $180^\circ - 130^\circ$, the interior angle $\gamma$ at the same vertex, not $\beta$.
+ $80^\circ$
- $180^\circ$
~ You added the angles. The exterior angle is already the sum $\alpha + \beta$, so subtract $\alpha$.
- $130^\circ$
~ The exterior angle is not equal to any interior angle, except when it is a right angle.
> $\gamma' = \alpha + \beta$, so $\beta = 130^\circ - 50^\circ = 80^\circ$. Check: $\gamma = 50^\circ$ and $50^\circ + 80^\circ + 50^\circ = 180^\circ$.

? A carpenter is putting up an isosceles roof; the angle at the ridge measures $110^\circ$. At what angle must he cut the rafter at the ceiling beam?
- $70^\circ$
~ This is the sum of both base angles. Since they are equal, divide it by $2$.
- $110^\circ$
~ It is the base angles that are equal, not the apex angle and a base angle.
+ $35^\circ$
- $125^\circ$
~ This is $(360^\circ - 110^\circ) : 2$. In a triangle the sum is $180^\circ$, not $360^\circ$.
> The base angles together measure $180^\circ - 110^\circ = 70^\circ$, so each is $70^\circ : 2 = 35^\circ$.

:::simboli
\alpha | interior angle at vertex A | | ° | α + α' = 180°
\beta | interior angle at vertex B | | °
\gamma | interior angle at vertex C | \gamma = 180^\circ - \alpha - \beta | °
\alpha' | exterior angle at vertex A | \alpha' = 180^\circ - \alpha | ° | also equal to β + γ
\beta' | exterior angle at vertex B | | °
\gamma' | exterior angle at vertex C | \gamma' = \alpha + \beta | ° | the sum of all exterior angles is 360°
:::
