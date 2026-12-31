---
izvirnik: 3a4885527e01
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

A cartographer is drawing a map of a new housing estate. There, the straight Gozdna cesta (Forest Road) crosses a straight railway line. With a protractor she measures just one angle between the road and the railway: $65^\circ$. But there are four angles at the crossing, and she writes all four on the map. None of them is wrong.

What comes next is even stranger. A kilometre further on, Gozdna cesta is crossed by Lipova ulica (Linden Street), which is parallel to the railway. The cartographer writes four angles there too, even though she never went there to measure.

Is she guessing? No. The angles at lines are linked by strict rules. If you know them, you can work out a whole network of other angles from one measured angle. This is how surveyors, cartographers and navigation devices work, and you will use these rules to solve problems with triangles and quadrilaterals.

## Razlaga

**First let us solve her example.** Let the railway be horizontal on the map, with the road running at a slant from bottom left to top right. Four angles form around the intersection. The measured angle $\alpha = 65^\circ$ lies at the top right, between the railway and the road.

- The angle $\beta$ at the top left lies next to $\alpha$ on the same side of the railway. Together they cover half a turn around the point, that is $180^\circ$. So $\beta = 180^\circ - 65^\circ = 115^\circ$.
- The angle $\gamma$ at the bottom left lies next to $\beta$ on the same side of the road. So $\gamma = 180^\circ - 115^\circ = 65^\circ$.
- The angle $\delta$ at the bottom right lies next to $\gamma$, so $\delta = 180^\circ - 65^\circ = 115^\circ$.

| angle | position on the map | size |
|---|---|---|
| $\alpha$ | top right | $65^\circ$ |
| $\beta$ | top left | $115^\circ$ |
| $\gamma$ | bottom left | $65^\circ$ |
| $\delta$ | bottom right | $115^\circ$ |

Together they make $360^\circ$, a full turn around the crossing. From this example we now extract the general rules.

**Types of angles.** An angle is formed by two rays that start from the same point. The point is called the **vertex** and the rays are called the **arms**. By size we distinguish:

| type | size |
|---|---|
| acute | less than $90^\circ$ |
| right | $90^\circ$ |
| obtuse | between $90^\circ$ and $180^\circ$ |
| straight | $180^\circ$ (the arms form a line) |
| reflex | between $180^\circ$ and $360^\circ$ |
| full | $360^\circ$ |

So two acute and two obtuse angles formed at the crossing.

**Adjacent supplementary angles.** The angles $\alpha$ and $\beta$ have a common vertex and a common arm, and their other arms lie on the same line. Such a pair are called **adjacent supplementary angles**. Together they form a straight angle:

$$\alpha + \beta = 180^\circ$$

If you know one of them, you get the other by subtracting: $\beta = 180^\circ - \alpha$.

:::premisli
Can the supplementary angle of an obtuse angle also be obtuse? Predict before you look.
---
No. Two obtuse angles together are more than $180^\circ$. The supplementary angle of an obtuse angle is always acute, and the supplementary angle of a right angle is again a right angle.
:::

Do not confuse supplementary angles with **complementary angles**. Complementary angles add up to $90^\circ$, a right angle, not a straight angle.

**Vertically opposite angles.** The angles $\alpha$ and $\gamma$ lie opposite each other across the intersection. The arms of one are extensions of the arms of the other. These are **vertically opposite angles**. In the example we saw why they are equal: both are supplementary to the same angle $\beta$, so both measure $180^\circ - \beta$. So:

$$\alpha = \gamma \qquad \beta = \delta$$

At every intersection of two lines there are therefore two pairs of vertically opposite angles. And each angle is supplementary to both of its neighbours.

**Angles with parallel arms.** Now for Lipova ulica. It is parallel to the railway, and Gozdna cesta is the same. The angle between Lipova ulica (to the right) and the road (to the top right) has arms parallel to the arms of the angle $\alpha$. We say that the angles have **parallel arms**. For such angles:

- if both are acute or both obtuse, they are **equal**;
- if one is acute and the other obtuse, their sum is $180^\circ$.

So at the second crossing too there are two angles of $65^\circ$ and two of $115^\circ$. In every problem with such a pair, first ask yourself: are the angles of the same type or not?

:::premisli
The council moves Lipova ulica even further from the railway, but it stays parallel to it. What happens to the angles at the second crossing? Why?
---
Nothing changes. The arms stay parallel to the arms of the angles at the railway, and the distance between the crossings does not affect the size of an angle. An angle tells us only how far the arms are turned relative to each other.
:::

In the simulation below, “Pairs of angles at lines”, choose “Parallel lines and a transversal” and slowly change the angle $\alpha$. Notice: angles marked the same stay equal at both crossings, and one acute and one obtuse angle always add up to $180^\circ$.

## Rešeni primeri

### Example 1: a mountain path turns off

A straight mountain path branches off from a straight road. On the map we measure the angle between the road and the path: $112^\circ$. How large is the other angle between the road and the path at the same turning? What type is each angle?

**Podatki:** $\alpha = 112^\circ$; the angles have a common arm (the path), and their other arms lie on the same straight road
**Iščemo:** the other angle $\beta$ and the type of both angles

:::formula
Supplementary angles: $\alpha + \beta = 180^\circ$, so $\beta = 180^\circ - \alpha$
:::

**Rešitev:**

1. The angles have a common arm and their other arms are on the same line, so they are supplementary.
2. $\beta = 180^\circ - 112^\circ = 68^\circ$.
3. $112^\circ$ is between $90^\circ$ and $180^\circ$, so it is obtuse; $68^\circ$ is less than $90^\circ$, so it is acute.
4. We check: $112^\circ + 68^\circ = 180^\circ$.
5. Answer: the other angle measures $68^\circ$. The first angle is obtuse, the second acute.

### Example 2: a crossing of two roads

On a road map two straight roads cross. One of the angles at the crossing measures $54^\circ$. How large are the other three angles?

**Podatki:** two lines intersect, $\alpha = 54^\circ$
**Iščemo:** the angles $\beta$, $\gamma$ and $\delta$ (in order around the crossing)

:::formula
Vertically opposite angles are equal: $\gamma = \alpha$, $\delta = \beta$. Supplementary angles: $\beta = 180^\circ - \alpha$.
:::

**Rešitev:**

1. $\gamma$ lies opposite $\alpha$, so they are vertically opposite: $\gamma = 54^\circ$.
2. $\beta$ lies next to $\alpha$ on the same line, so they are supplementary: $\beta = 180^\circ - 54^\circ = 126^\circ$.
3. $\delta$ lies opposite $\beta$: $\delta = 126^\circ$.
4. We check the full turn: $54^\circ + 126^\circ + 54^\circ + 126^\circ = 360^\circ$.
5. Answer: the other angles measure $126^\circ$, $54^\circ$ and $126^\circ$.

### Example 3: two parallel streets

On a city plan an avenue crosses two parallel streets. At the first crossing two neighbouring angles between the avenue and the street are in the ratio $4 : 5$. How large are the angles at the second crossing?

**Podatki:** the streets are parallel; neighbouring angles at the first crossing are in the ratio $4 : 5$
**Iščemo:** all four angles at the second crossing

:::formula
Supplementary angles: $\alpha + \beta = 180^\circ$. Angles with parallel arms: of the same type they are equal, of different types they add up to $180^\circ$.
:::

**Rešitev:**

1. Neighbouring angles along the street are supplementary, so together they measure $180^\circ$. The ratio $4 : 5$ has $4 + 5 = 9$ parts.
2. One part: $180^\circ : 9 = 20^\circ$.
3. The acute angle: $\alpha = 4 \cdot 20^\circ = 80^\circ$, the obtuse angle: $\beta = 5 \cdot 20^\circ = 100^\circ$. We check: $80^\circ + 100^\circ = 180^\circ$.
4. Each angle at the second crossing has arms parallel to those of one of the angles at the first. The acute one corresponds to the acute one and the obtuse one to the obtuse one, so they are equal.
5. Answer: at the second crossing there are two angles of $80^\circ$ and two of $100^\circ$.

### Example 4: your turn

On a tourist map of an island, the angles $\alpha$ and $\beta$ between two pairs of parallel paths have parallel arms. The angle $\alpha = 47^\circ$, and the angle $\beta$ is obtuse. How large is $\beta$?

**Podatki:** the angles have parallel arms, $\alpha = 47^\circ$, $\beta$ is obtuse
**Iščemo:** the angle $\beta$

:::formula
Angles with parallel arms of different types: $\alpha + \beta = 180^\circ$
:::

**Rešitev:**

1. $\alpha$ is acute, $\beta$ is obtuse. The angles are of different types, so they are not equal.
2. Therefore $\alpha + \beta = 180^\circ$.
3. Calculate it yourself and check the type of the result:

:::premisli
How large is $\beta$?
---
$\beta = 180^\circ - 47^\circ = 133^\circ$. The result is indeed an obtuse angle, which agrees with the data.
:::

## Pogoste napake

- **Supplementary angle from $90^\circ$ instead of $180^\circ$.** For the supplementary angle of $50^\circ$ a pupil writes $40^\circ$. That is the complementary angle. Supplementary angles together form a line, so calculate from $180^\circ$: the supplementary angle is $130^\circ$.
- **Supplementary angle from $360^\circ$.** For the supplementary angle of $123^\circ$ a pupil gets $360^\circ - 123^\circ = 237^\circ$. All four angles around the point add up to $360^\circ$, not two. The supplementary angle is $180^\circ - 123^\circ = 57^\circ$.
- **Calculating the vertically opposite angle as a supplementary one.** Opposite the angle $48^\circ$ there is not $132^\circ$ but $48^\circ$ again. Vertically opposite angles are equal; you subtract only for neighbouring angles.
- **Angles with parallel arms are always equal.** Not true. They are equal only if they are of the same type. An acute angle of $70^\circ$ and an obtuse angle with parallel arms add up to $180^\circ$, so the obtuse one measures $110^\circ$.
- **Reading the relation from the picture.** A map or a sketch may be distorted. Decide by the position of the arms (a line, opposite, parallel arms), not by whether the angles “look” equal.

## Povzetek

- Types of angles: acute ($<90^\circ$), right ($90^\circ$), obtuse ($90^\circ$ to $180^\circ$), straight ($180^\circ$), reflex ($180^\circ$ to $360^\circ$), full ($360^\circ$).
- **Adjacent supplementary angles**: neighbouring angles whose other arms lie on a line; $\alpha + \beta = 180^\circ$.
- **Vertically opposite angles**: opposite angles where two lines intersect; they are equal.
- **Angles with parallel arms**: both acute or both obtuse, then they are equal. One acute and one obtuse, then $\alpha + \beta = 180^\circ$.
- Complementary angles add up to $90^\circ$.
- The four angles at the intersection of two lines add up to $360^\circ$.

## Drugače: Z analogijo

**Supplementary angles as half a pizza.** You cut a pizza through the middle. Half a pizza is a straight angle, $180^\circ$. If you cut this half once more from the centre, you get two pieces. The larger one piece is, the smaller the other, but together they are always half a pizza.

**Vertically opposite angles as scissors.** When you open scissors, the blades spread apart by some angle. On the other side of the screw the handles spread apart by exactly the same angle. The blades and the handles are extensions of each other, just like the arms of vertically opposite angles.

**Parallel arms as a set square on a ruler.** A set square slides along a ruler. Its angle moves across the page but does not turn, so it stays the same. These are angles with parallel arms of the same type. But if you turn one arm to the opposite direction and leave the other, you get the supplementary angle of the original one.

## Drugače: Bolj natančno

**Why vertically opposite angles are equal.** Let $\alpha$, $\beta$, $\gamma$ be three consecutive angles at the intersection of two lines.

- $\alpha$ and $\beta$ are supplementary: $\alpha + \beta = 180^\circ$.
- $\beta$ and $\gamma$ are supplementary: $\beta + \gamma = 180^\circ$.

Both sums are equal, so $\alpha + \beta = \beta + \gamma$. We subtract $\beta$ from both sides and get $\alpha = \gamma$.

**A more precise rule for parallel arms.** Each arm has a direction. Compare the directions of the corresponding arms of the two angles:

- both arms point in the same direction or both in the opposite direction: the angles are equal;
- one arm points in the same direction and the other in the opposite direction: the angles together measure $180^\circ$, $\alpha + \beta = 180^\circ$.

Vertically opposite angles are a special case: both arms point in the opposite direction, so they are equal. The rule “same type, different types” is a shorter form of this rule. For two right angles both relations hold at once. A strict proof uses the angles at parallel lines, which you will meet later.

## Preveri se

? On a map a straight road and a straight railway cross. What do we call the angles that lie opposite each other across the crossing?
- adjacent supplementary angles
~ Adjacent supplementary angles lie next to each other and have a common arm. Opposite angles do not have a common arm.
+ vertically opposite angles
- complementary angles
~ Complementary angles add up to $90^\circ$. At a crossing this is not necessarily true.
- straight angles
~ A straight angle measures $180^\circ$ and its arms form a line. The angle between a road and a railway that cross is smaller.
> Opposite angles at the intersection of two lines are vertically opposite. The arms of one are extensions of the arms of the other, so they are equal.

? An angle measures $50^\circ$. Put in order from the smallest: its supplementary angle $S$, its vertically opposite angle $V$ and its complementary angle $K$.
- $V < K < S$
~ The vertically opposite angle equals the original, $50^\circ$, but the complementary angle measures $90^\circ - 50^\circ = 40^\circ$, which is less.
+ $K < V < S$
- $K < S < V$
~ This is the order you get if you confuse the supplementary and the vertically opposite angle. The vertically opposite angle equals the original, $50^\circ$, while the supplementary angle measures $130^\circ$.
- $S < V < K$
~ You confuse the supplementary angle with the complementary one if you calculate the supplementary angle from $90^\circ$. The supplementary angle is $130^\circ$, the largest of all.
> $K = 40^\circ$, $V = 50^\circ$, $S = 130^\circ$. So $K < V < S$.

? Two straight roads cross. What happens if we turn one road so that the angle $\alpha$ increases by $10^\circ$?
- The supplementary and the vertically opposite angle both increase by $10^\circ$.
~ The supplementary angle cannot increase, because together with $\alpha$ it must stay $180^\circ$.
+ The vertically opposite angle increases by $10^\circ$, the supplementary angle decreases by $10^\circ$.
- The vertically opposite angle decreases by $10^\circ$, the supplementary angle increases by $10^\circ$.
~ Here the rules are swapped. The vertically opposite angle is always equal to $\alpha$, so it changes in the same way as $\alpha$.
- Both stay the same.
~ All four angles depend on $\alpha$. When $\alpha$ changes, they all change.
> The vertically opposite angle is always equal to $\alpha$. The supplementary angle is $180^\circ - \alpha$, so it decreases by as much as $\alpha$ increases.

? The angle $\alpha = 123^\circ$. How large is its supplementary angle?
- $33^\circ$
~ This is $123^\circ - 90^\circ$: you calculated with a right angle. Supplementary angles add up to $180^\circ$.
- $237^\circ$
~ This is $360^\circ - 123^\circ$. Supplementary angles form a line, not a full turn.
+ $57^\circ$
- $123^\circ$
~ This is the size of the vertically opposite angle. The supplementary angle lies next to the angle on the same line.
> $180^\circ - 123^\circ = 57^\circ$. An obtuse angle always has an acute supplementary angle.

? The angles $\alpha$ and $\beta$ have parallel arms. $\alpha = 70^\circ$, $\beta$ is obtuse. How large is $\beta$?
- $70^\circ$
~ They would be equal only if both were acute. Here one is acute and the other obtuse.
- $20^\circ$
~ This is the complementary angle ($90^\circ - 70^\circ$). An obtuse angle must be larger than $90^\circ$.
+ $110^\circ$
- $290^\circ$
~ This is $360^\circ - 70^\circ$, a reflex angle, not an obtuse one.
> The angles are of different types, so $\alpha + \beta = 180^\circ$ and $\beta = 180^\circ - 70^\circ = 110^\circ$.

:::simboli
\alpha | measured angle (top right) | | °
\beta | supplementary angle of α | \beta = 180^\circ - \alpha | ° | supplementary angles together measure 180°
\gamma | vertically opposite angle of α | \gamma = \alpha | ° | vertically opposite angles are equal
\delta | vertically opposite angle of β | \delta = \beta | °
:::
