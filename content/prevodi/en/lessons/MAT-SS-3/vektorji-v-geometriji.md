---
izvirnik: 563b2f786cd2
stanje: preverjeno
avtor: AI
---

## Zakaj se tega učimo

Two scenes from a map. A walker is following a straight canal. They can go forwards or backwards, fast or slowly, but they always stay on the same line. They will never reach the hut that stands a hundred metres from the canal.

A taxi driver in a city with a grid of streets also has only two directions: east and north. And yet they can reach every address: “four blocks east, three blocks north”.

The two situations look completely different. But the same question hides in both: how many truly different directions do you have available? One direction gives a line, two different directions give a whole plane. With the same idea you will find out whether three places lie on the same straight road, where the centroid of three villages is, and in what ratio two line segments in a parallelogram cut each other. All without a single angle or length.

## Razlaga

We first show all the following ideas on a grid and write the symbols at the end.

**1. Linear combination.** On a grid we draw the vectors $\vec a = (2, 1)$ and $\vec b = (1, 2)$ starting at the origin $O$. You get to the point $P(5, 4)$ with two steps of $\vec a$ and one step of $\vec b$:

:::risba skica
opis: A square grid. From the origin O point the vector a = (2, 1) and the vector b = (1, 2). The path to the point P(5, 4): the step a twice, to the points (2, 1) and (4, 2), then the step b to (5, 4). A dashed line segment joins O and P.
območje: -1; -1 .. 7; 5
enota: 36
mreža: da
puščica: 0; 0 -> 1; 2 | b | levo | oranžna
puščica: 0; 0 -> 2; 1 | a | pod | modra
puščica: 2; 1 -> 4; 2 | a | pod | modra
puščica: 4; 2 -> 5; 4 | b | desno | oranžna
črta: 0; 0 -> 5; 4 | črtkano siva
točka: 0; 0 | O | levo
točka: 5; 4 | P | levo
:::

We write $\overrightarrow{OP} = 2\vec a + 1\vec b$. A sum of multiples of vectors is called a **linear combination**:

$$\vec v = \alpha\,\vec a + \beta\,\vec b$$

The numbers $\alpha$ and $\beta$ are the **coefficients**. They may be negative or decimal: a negative coefficient means a step backwards.

In the simulation below (“Linear combination of vectors”) choose the pair “a (2, 0), b (4, 0): parallel” and switch between $\vec a + \vec b$ and $\vec a - \vec b$. Notice that the result always stays on the $x$-axis. With the pair “a (3, 1), b (1, 3)”, however, the sum leaves the line on which $\vec a$ lies.

**2. Collinearity.** Two vectors are **collinear** if we can move them by translation onto the same line. Then one is a multiple of the other:

$$\vec b = k\,\vec a$$

In components this means that the ratios of corresponding components are equal. The vectors $(2, 1)$ and $(6, 3)$ are collinear, since $k = 3$. The vectors $(2, 1)$ and $(1, 2)$ are not. The zero vector $\vec 0$ is collinear with every vector.

For points we need the vector between them. The **position vector** $\vec r_A = \overrightarrow{OA}$ points from the origin to the point $A$; its components are the coordinates of the point. The vector from $A$ to $B$ is the difference:

$$\overrightarrow{AB} = \vec r_B - \vec r_A$$

The points $A$, $B$ and $C$ lie on the same line exactly when $\overrightarrow{AB}$ and $\overrightarrow{AC}$ are collinear.

:::premisli
The vectors $\overrightarrow{AB}$ and $\overrightarrow{CD}$ are collinear. Must all four points lie on the same line?
---
No. The lines $AB$ and $CD$ may be only parallel, like opposite sides of a rectangle. The points are on one line only when the two lines have a common point. That is why with points we always take vectors with a common starting point $A$.
:::

**3. Coplanarity.** Put three pencils on a table. However you turn them, they stay in the plane of the table. A pencil that you stand upright sticks out of it. Three vectors are **coplanar** if we can move them by translation into the same plane.

Two non-collinear vectors $\vec a$ and $\vec b$ determine a plane. The vector $\vec c$ lies in it exactly when it is a linear combination of them:

$$\vec c = \alpha\,\vec a + \beta\,\vec b$$

In a plane all vectors are coplanar, so the question makes sense only in space.

**4. Linear independence (Higher Level).** The vectors $\vec a$ and $\vec b$ are **linearly independent** if:

$$\alpha\,\vec a + \beta\,\vec b = \vec 0 \;\Rightarrow\; \alpha = \beta = 0$$

You get the zero vector only by taking both of them zero times. Otherwise they are **linearly dependent**. Example: $2 \cdot (2, 1) + 1 \cdot (-4, -2) = (0, 0)$, so $(2, 1)$ and $(-4, -2)$ are dependent.

Two vectors are dependent exactly when they are collinear. Three are dependent exactly when they are coplanar:

- **Two** vectors, in a plane or in space, are independent if they are not collinear.
- **Three** are always dependent in a plane, and independent in space if they are not coplanar.
- **Four** are always dependent, both in a plane and in space.

The key consequence: if $\vec a$ and $\vec b$ are independent and $\alpha\vec a + \beta\vec b = \gamma\vec a + \delta\vec b$, then $\alpha = \gamma$ and $\beta = \delta$. This is because we subtract the right-hand side and get $(\alpha - \gamma)\vec a + (\beta - \delta)\vec b = \vec 0$, which for independent vectors is possible only with zero coefficients. There is only one way to write a vector with two independent vectors, so we may **compare coefficients**.

:::premisli
Let $\vec b = 2\vec a$. Write the vector $5\vec a$ in the form $\alpha\vec a + \beta\vec b$ in two different ways. What would comparing coefficients give?
---
With dependent vectors the same vector can be written in several ways. For $\vec b = 2\vec a$, both $3\vec a + 1\vec b$ and $5\vec a + 0\vec b$ equal $5\vec a$, but the coefficients are different. Comparing would give the nonsense $3 = 5$.
:::

**5. Division ratio (Higher Level).** The point $D$ on the line segment $AB$ divides it in the ratio $m : n$ if $AD : DB = m : n$. So from $A$ to $D$ is $\frac{m}{m + n}$ of the way, $\overrightarrow{AD} = \frac{m}{m+n}\overrightarrow{AB}$. We add $\vec r_A$, get $\vec r_D = \vec r_A + \frac{m}{m+n}(\vec r_B - \vec r_A)$, and tidy up:

$$\vec r_D = \frac{n\,\vec r_A + m\,\vec r_B}{m + n}$$

Watch the order: if $D$ is closer to $A$, then $\vec r_A$ has the larger weight, that is, the larger coefficient in the numerator. You get the midpoint $S$ when $m = n$:

$$\vec r_S = \frac{\vec r_A + \vec r_B}{2}$$

**6. Centroid of a triangle (Higher Level).** A median joins a vertex to the midpoint of the opposite side. All three intersect at the centroid $T$. The centroid divides each median in the ratio $2 : 1$, with the longer part next to the vertex. On the median $CS$, where $S$ is the midpoint of $AB$, we have $CT : TS = 2 : 1$. The division ratio gives $\vec r_T = \frac{\vec r_C + 2\vec r_S}{3}$; we substitute $2\vec r_S = \vec r_A + \vec r_B$:

$$\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$$

The coordinates of the centroid are the averages of the coordinates of the vertices.

**7. Diagonals of a parallelogram (Higher Level).** In a parallelogram $ABCD$ take $\vec a = \overrightarrow{AB}$ and $\vec b = \overrightarrow{AD}$. They are not collinear, so they are independent. We reach the intersection of the diagonals $S$ along two paths.

Along the diagonal $AC$: $\overrightarrow{AS} = s(\vec a + \vec b)$. Via $B$ and along the diagonal $BD$: $\overrightarrow{AS} = \vec a + t(\vec b - \vec a) = (1 - t)\vec a + t\,\vec b$. We compare coefficients: $s = 1 - t$ and $s = t$, so $s = t = \frac{1}{2}$. The diagonals bisect each other. The same pattern solves every “in what ratio do they intersect” question.

## Rešeni primeri

### Example 1 (easier): are the places on the same road

On a map with a kilometre grid there are the places $A(1, 2)$, $B(4, 4)$, $C(10, 8)$ and $D(7, 7)$. A straight road leads from $A$ through $B$. Does it also go through $C$? Through $D$?

**Podatki:** $A(1, 2)$, $B(4, 4)$, $C(10, 8)$, $D(7, 7)$; unit $1\,\mathrm{km}$
**Iščemo:** whether $C$ and $D$ lie on the line $AB$

:::formula
The points $A$, $B$, $C$ are collinear if $\overrightarrow{AC} = k\,\overrightarrow{AB}$; here $\overrightarrow{AB} = \vec r_B - \vec r_A$.
:::

**Rešitev:**

1. Direction of the road: $\overrightarrow{AB} = (4 - 1, 4 - 2) = (3, 2)$.
2. $\overrightarrow{AC} = (10 - 1, 8 - 2) = (9, 6)$. Both components are three times larger, $(9, 6) = 3 \cdot (3, 2)$, so $k = 3$.
3. $\overrightarrow{AD} = (7 - 1, 7 - 2) = (6, 5)$. The first component gives $k = \frac{6}{3} = 2$, the second $k = \frac{5}{2} = 2.5$. There is no single $k$, so the vectors are not collinear.
4. Answer: the road goes through $C$ (three times as far from $A$ as $B$), but not through $D$.

### Example 2 (Higher Level): the centroid of three villages

The villages $A(1, 1)$, $B(7, 4)$ and $C(4, 7)$ (coordinates in km) are going to build a fire station at the centroid of the triangle $ABC$. On the straight road from $A$ to $B$ there will be a pumping station $D$, a third of the way from $A$. Where are the fire station and the pumping station? Also check that the centroid divides the median from $C$ in the ratio $2 : 1$.

**Podatki:** $A(1, 1)$, $B(7, 4)$, $C(4, 7)$; $AD : DB = 1 : 2$
**Iščemo:** the centroid $T$, the point $D$ and the ratio $CT : TS$, where $S$ is the midpoint of $AB$

:::formula
$\vec r_T = \dfrac{\vec r_A + \vec r_B + \vec r_C}{3}$ and $\vec r_D = \dfrac{n\,\vec r_A + m\,\vec r_B}{m + n}$
:::

**Rešitev:**

1. Centroid: $x_T = \frac{1 + 7 + 4}{3} = 4$ and $y_T = \frac{1 + 4 + 7}{3} = 4$, so $T(4, 4)$.
2. Pumping station: $m = 1$, $n = 2$, so $\vec r_D = \frac{2\vec r_A + \vec r_B}{3}$. The point $A$ gets the weight $2$, because $D$ is closer to it. $x_D = \frac{2 + 7}{3} = 3$ and $y_D = \frac{2 + 4}{3} = 2$, so $D(3, 2)$.
3. Midpoint: $x_S = \frac{1 + 7}{2} = 4$ and $y_S = \frac{1 + 4}{2} = 2.5$, so $S(4, 2.5)$.
4. $\overrightarrow{CT} = (0, -3)$ and $\overrightarrow{TS} = (0, -1.5)$. We have $\overrightarrow{CT} = 2\,\overrightarrow{TS}$, so $CT : TS = 2 : 1$.
5. Answer: the fire station will be at $T(4, 4)$, the pumping station at $D(3, 2)$. The centroid does divide the median in the ratio $2 : 1$.

:::risba skica
opis: A triangle with vertices A(1, 1), B(7, 4) and C(4, 7). The dashed median from C goes vertically down to the midpoint S(4, 2.5) of the side AB. On it lies the centroid T(4, 4). On the side AB lies the pumping station D(3, 2).
območje: 0; 0 .. 8; 8
enota: 36
mreža: da
lik: 1; 1 -> 7; 4 -> 4; 7 | modra
črta: 4; 7 -> 4; 2,5 | črtkano oranžna
točka: 1; 1 | A | levo
točka: 7; 4 | B | desno
točka: 4; 7 | C | nad
točka: 4; 2,5 | S | pod
točka: 4; 4 | T | desno | oranžna
točka: 3; 2 | D | pod
:::

### Example 3 (harder, Higher Level): in what ratio do they intersect

In a parallelogram $ABCD$ the point $E$ lies on the side $BC$ so that $BE : EC = 1 : 2$. The line segment $AE$ intersects the diagonal $BD$ at the point $P$. In what ratio does $P$ divide the diagonal $BD$, and in what ratio the line segment $AE$?

:::risba skica
opis: The parallelogram ABCD, drawn for example with vertices A(0, 0), B(6, 0), C(9, 3) and D(3, 3). The point E lies on the side BC, a third of the way from B. The line segment AE intersects the diagonal BD at the point P.
območje: -1; -1 .. 10; 4
enota: 27
lik: 0; 0 -> 6; 0 -> 9; 3 -> 3; 3 | modra
črta: 6; 0 -> 3; 3 | siva
črta: 0; 0 -> 7; 1 | oranžna
točka: 0; 0 | A | levo
točka: 6; 0 | B | pod
točka: 9; 3 | C | desno
točka: 3; 3 | D | nad
točka: 7; 1 | E | desno
točka: 5,25; 0,75 | P | pod
:::

**Podatki:** parallelogram $ABCD$; $E$ on $BC$, $BE : EC = 1 : 2$; $P$ is the intersection of $AE$ and $BD$
**Iščemo:** the ratios $BP : PD$ and $AP : PE$

:::formula
We write $\overrightarrow{AP}$ in two ways, $\overrightarrow{AP} = s\,\overrightarrow{AE}$ and $\overrightarrow{AP} = \overrightarrow{AB} + t\,\overrightarrow{BD}$, then compare the coefficients of the independent vectors $\vec a = \overrightarrow{AB}$ and $\vec b = \overrightarrow{AD}$.
:::

**Rešitev:**

1. The basis vectors $\vec a = \overrightarrow{AB}$ and $\vec b = \overrightarrow{AD}$ are not collinear, so they are independent.
2. Opposite sides of a parallelogram are equal vectors, $\overrightarrow{BC} = \vec b$. So $\overrightarrow{AE} = \overrightarrow{AB} + \frac{1}{3}\overrightarrow{BC} = \vec a + \frac{1}{3}\vec b$.
3. First path, $P$ lies on $AE$: $\overrightarrow{AP} = s\,\overrightarrow{AE} = s\,\vec a + \frac{s}{3}\vec b$.
4. Second path, $P$ lies on $BD$: $\overrightarrow{BD} = \vec b - \vec a$, so $\overrightarrow{AP} = \vec a + t(\vec b - \vec a) = (1 - t)\vec a + t\,\vec b$.
5. We compare coefficients: $s = 1 - t$ and $\frac{s}{3} = t$. We substitute the second into the first: $s = 1 - \frac{s}{3}$, so $\frac{4s}{3} = 1$ and $s = \frac{3}{4}$, $t = \frac{1}{4}$.
6. $t = \frac{1}{4}$ means that $BP$ is a quarter of the diagonal $BD$: $BP : PD = 1 : 3$. From $s = \frac{3}{4}$ it follows that $AP : PE = 3 : 1$.
7. Answer: $P$ divides the diagonal $BD$ in the ratio $1 : 3$, and the line segment $AE$ in the ratio $3 : 1$.

### Example 4: your turn – a drone flight

A drone filming a mountain trail makes three displacements (in hundreds of metres): $\vec a = (1, 2, 0)$, $\vec b = (0, 1, 3)$ and $\vec c = (2, 7, 9)$. Do all three displacements lie in the same plane?

**Podatki:** $\vec a = (1, 2, 0)$, $\vec b = (0, 1, 3)$, $\vec c = (2, 7, 9)$
**Iščemo:** whether $\vec a$, $\vec b$, $\vec c$ are coplanar

:::formula
$\vec c = \alpha\,\vec a + \beta\,\vec b$, written in components
:::

**Rešitev:**

1. In components: $2 = 1 \cdot \alpha + 0 \cdot \beta$, $7 = 2\alpha + \beta$ and $9 = 0 \cdot \alpha + 3\beta$.
2. From the first equation $\alpha = 2$, from the second $\beta = 7 - 2 \cdot 2 = 3$.
3. Check the third equation yourself and decide.

:::premisli
Does the third equation hold, and what does this mean for the drone's flight?
---
It holds: $3\beta = 3 \cdot 3 = 9$. So $\vec c = 2\vec a + 3\vec b$ and all three displacements lie in the same plane (they are coplanar). If the third equation did not hold, $\vec c$ would stick out of the plane of $\vec a$ and $\vec b$.

(Higher Level) Three coplanar vectors are linearly dependent: $2\vec a + 3\vec b - \vec c = \vec 0$.
:::

## Pogoste napake

- **Collinear vectors, therefore points on one line.** From $\overrightarrow{AB} = k\,\overrightarrow{CD}$ you conclude that $A$, $B$, $C$, $D$ are on the same line. The lines may be only parallel. With points, take vectors with a common starting point: $\overrightarrow{AB}$ and $\overrightarrow{AC}$.
- **Two vectors always span a plane.** This is true only if they are not collinear. For $\vec b = 2\vec a$ all the combinations $\alpha\vec a + \beta\vec b = (\alpha + 2\beta)\vec a$ are on one line. First check whether one vector is a multiple of the other.
- (Higher Level) **Independent means perpendicular.** The vectors $(1, 0)$ and $(1, 1)$ make an angle of $45^\circ$, yet they are independent. For independence it is enough that they are not collinear. You check perpendicularity with the dot product, and independence by whether one is a multiple of the other.
- (Higher Level) **Swapped weights in the division ratio.** Anyone who calculates $\frac{1 \cdot \vec r_A + 2\,\vec r_B}{3}$ for $AD : DB = 1 : 2$ gets the point $(5, 3)$ in Example 2, which is closer to $B$. The correct way: the closer point has the larger weight, $\frac{2\vec r_A + \vec r_B}{3}$.
- (Higher Level) **The centroid treated as a midpoint.** You divide the sum of the coordinates of three vertices by $2$ instead of by $3$. You divide by the number of points you are averaging.

## Povzetek

**Linear combination:**

$$\vec v = \alpha\vec a + \beta\vec b$$

- **Position vector** $\vec r_A = \overrightarrow{OA}$; we have $\overrightarrow{AB} = \vec r_B - \vec r_A$.
- **Collinear** vectors: $\vec b = k\vec a$ (equal ratios of components).
- The points $A$, $B$, $C$ are on a line when $\overrightarrow{AC} = k\,\overrightarrow{AB}$.
- **Coplanar** vectors: $\vec c = \alpha\vec a + \beta\vec b$; this matters only in space.

**Higher Level:**

- **Linearly independent**: $\alpha\vec a + \beta\vec b = \vec 0$ only when $\alpha = \beta = 0$.
- Two are dependent when they are collinear, three when they are coplanar.
- With independent vectors we may compare coefficients.
- **Division ratio** $AD : DB = m : n$:

$$\vec r_D = \frac{n\vec r_A + m\vec r_B}{m + n}$$

- **Midpoint**: $\frac{\vec r_A + \vec r_B}{2}$.
- **Centroid**: $\frac{\vec r_A + \vec r_B + \vec r_C}{3}$; it divides a median $2 : 1$.
- An “in what ratio do they intersect” question: choose independent basis vectors, write the same vector in two ways, compare coefficients.
- The diagonals of a parallelogram bisect each other.

## Ponovitev

**Formule**
- $\overrightarrow{AB} = \vec r_B - \vec r_A$ (learn by heart)
- collinear: $\vec b = k\vec a$; points on a line: $\overrightarrow{AC} = k\,\overrightarrow{AB}$ (learn by heart)
- coplanar: $\vec c = \alpha\vec a + \beta\vec b$ (learn by heart)
- (Higher Level) $AD : DB = m : n$: $\vec r_D = \frac{n\vec r_A + m\vec r_B}{m + n}$ (learn by heart)
- (Higher Level) centroid: $\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$ (learn by heart)

**Postopek**
1. From the coordinates of the points calculate vectors with a common starting point, e.g. $\overrightarrow{AB}$ and $\overrightarrow{AC}$.
2. Check whether one vector is a multiple of the other (equal ratios of components).
3. If it is, the points are on a line; otherwise the vectors span a plane.
4. (Higher Level) For the ratio of intersection write the same vector in two ways with independent basis vectors.
5. (Higher Level) Compare coefficients and solve the system.

**Pazi na**
- $\overrightarrow{AB} = k\,\overrightarrow{CD}$ means only that the lines are parallel; for points take a common starting point.
- Two vectors span a plane only if they are not collinear.
- (Higher Level) The closer point has the larger weight: for $1 : 2$, $\vec r_D = \frac{2\vec r_A + \vec r_B}{3}$.

## Za maturo

### Question 1: short question, 3 marks, Paper 1 (no calculator)

The points $A(1, -2, 3)$, $B(3, 1, 2)$ and $C(p, 7, q)$ are given. Find the numbers $p$ and $q$ such that the points $A$, $B$ and $C$ lie on the same line.

**Rešitev:**

1. $\overrightarrow{AB} = (3 - 1, 1 + 2, 2 - 3) = (2, 3, -1)$ and $\overrightarrow{AC} = (p - 1, 9, q - 3)$.
2. The points are collinear if $\overrightarrow{AC} = k\,\overrightarrow{AB}$. From the second component $9 = 3k$ we get $k = 3$.
3. First component: $p - 1 = 3 \cdot 2 = 6$, so $p = 7$. Third component: $q - 3 = 3 \cdot (-1) = -3$, so $q = 0$.
4. Answer: $p = 7$ and $q = 0$, the point is $C(7, 7, 0)$.

**Točkovanje:** 1 mark for the vectors $\overrightarrow{AB}$ and $\overrightarrow{AC}$ with the condition $\overrightarrow{AC} = k\,\overrightarrow{AB}$, 1 mark for $k = 3$, 1 mark for $p = 7$ and $q = 0$.

### Question 2: shorter structured question, 6 marks, Paper 1 (no calculator)

The vectors $\vec a = (1, 0, 2)$ and $\vec b = (2, 1, -1)$ are given.

a) Write the vector $\vec d = (4, 1, 3)$ as a linear combination of the vectors $\vec a$ and $\vec b$. (2 marks)
b) Find the number $u$ such that the vectors $\vec a$, $\vec b$ and $\vec c = (u, 3, 1)$ are coplanar. (2 marks)
c) Justify whether the vectors $\vec a$, $\vec b$ and $\vec e = (0, 1, 1)$ are coplanar. (2 marks)

**Rešitev:**

1. a) We are looking for $\alpha$ and $\beta$ such that $\alpha\vec a + \beta\vec b = (\alpha + 2\beta, \beta, 2\alpha - \beta) = (4, 1, 3)$.
2. a) From the second component $\beta = 1$, from the first $\alpha = 4 - 2 = 2$. Check with the third: $2 \cdot 2 - 1 = 3$. So $\vec d = 2\vec a + \vec b$.
3. b) The vectors $\vec a$ and $\vec b$ are not collinear (the second component of $\vec a$ is $0$, but the second component of $\vec b$ is not), so they determine a plane. The vector $\vec c$ lies in it exactly when $\vec c = \alpha\vec a + \beta\vec b$.
4. b) $(\alpha + 2\beta, \beta, 2\alpha - \beta) = (u, 3, 1)$: from the second component $\beta = 3$, from the third $2\alpha - 3 = 1$, so $\alpha = 2$. The first component gives $u = 2 + 2 \cdot 3 = 8$.
5. c) From $(\alpha + 2\beta, \beta, 2\alpha - \beta) = (0, 1, 1)$ we get $\beta = 1$ from the second component and $\alpha = -2$ from the first.
6. c) The third component should be $1$, but it is $2 \cdot (-2) - 1 = -5$. The equations are not all satisfied at once, so $\vec e$ is not a linear combination of $\vec a$ and $\vec b$.
7. Answer: a) $\vec d = 2\vec a + \vec b$; b) $u = 8$; c) the vectors $\vec a$, $\vec b$, $\vec e$ are not coplanar.

**Točkovanje:** a) 1 mark for the system of equations in components, 1 mark for $\vec d = 2\vec a + \vec b$; b) 1 mark for the condition $\vec c = \alpha\vec a + \beta\vec b$ with $\alpha = 2$ and $\beta = 3$, 1 mark for $u = 8$; c) 1 mark for $\alpha = -2$ and $\beta = 1$ from two equations, 1 mark for the contradiction in the third component and the conclusion that they are not coplanar.

### Question 3 (Higher Level): structured question, 10 marks, Paper 1 (no calculator)

In a triangle $ABC$ the point $D$ lies on the side $AB$ so that $AD : DB = 1 : 2$. The point $M$ is the midpoint of the side $AC$. The line segments $CD$ and $BM$ intersect at the point $Q$. Let $\vec a = \overrightarrow{AB}$ and $\vec b = \overrightarrow{AC}$.

a) Express the vectors $\overrightarrow{CD}$ and $\overrightarrow{BM}$ in terms of $\vec a$ and $\vec b$. (2 marks)
b) Justify why $\vec a$ and $\vec b$ are linearly independent, and write $\overrightarrow{AQ}$ in two ways, with the unknown fractions $\lambda$ and $\mu$, where $\overrightarrow{CQ} = \lambda\,\overrightarrow{CD}$ and $\overrightarrow{BQ} = \mu\,\overrightarrow{BM}$. (3 marks)
c) Calculate the ratio in which the point $Q$ divides the line segment $CD$ and the ratio in which it divides the line segment $BM$. (3 marks)
d) The vertices of the triangle are $A(0, 0)$, $B(10, 5)$ and $C(5, 10)$. Calculate the coordinates of the point $Q$ and of the centroid $T$ of the triangle, and justify whether $Q$ is the centroid. (2 marks)

**Rešitev:**

1. a) $\overrightarrow{AD} = \frac{1}{3}\vec a$ and $\overrightarrow{AM} = \frac{1}{2}\vec b$. So $\overrightarrow{CD} = \overrightarrow{AD} - \overrightarrow{AC} = \frac{1}{3}\vec a - \vec b$ and $\overrightarrow{BM} = \overrightarrow{AM} - \overrightarrow{AB} = \frac{1}{2}\vec b - \vec a$.
2. b) $\vec a$ and $\vec b$ lie on sides of the triangle that are not on the same line, so they are not collinear. Two non-collinear vectors are linearly independent, so we may compare their coefficients.
3. b) First path, $Q$ lies on $CD$: $\overrightarrow{AQ} = \vec b + \lambda\left(\frac{1}{3}\vec a - \vec b\right) = \frac{\lambda}{3}\vec a + (1 - \lambda)\vec b$.
4. b) Second path, $Q$ lies on $BM$: $\overrightarrow{AQ} = \vec a + \mu\left(\frac{1}{2}\vec b - \vec a\right) = (1 - \mu)\vec a + \frac{\mu}{2}\vec b$.
5. c) We compare coefficients: $\frac{\lambda}{3} = 1 - \mu$ and $1 - \lambda = \frac{\mu}{2}$. From the first equation $\mu = 1 - \frac{\lambda}{3}$, which we substitute into the second: $1 - \lambda = \frac{1}{2} - \frac{\lambda}{6}$, so $\frac{5\lambda}{6} = \frac{1}{2}$ and $\lambda = \frac{3}{5}$, $\mu = \frac{4}{5}$.
6. c) $\lambda = \frac{3}{5}$ means $CQ : QD = 3 : 2$, and $\mu = \frac{4}{5}$ means $BQ : QM = 4 : 1$.
7. d) From step 3 we have $\overrightarrow{AQ} = \frac{1}{5}\vec a + \frac{2}{5}\vec b$, where $\vec a = (10, 5)$ and $\vec b = (5, 10)$. So $\overrightarrow{AQ} = (2, 1) + (2, 4) = (4, 5)$, and since $A$ is the origin, $Q(4, 5)$.
8. d) Centroid: $x_T = \frac{0 + 10 + 5}{3} = 5$ and $y_T = \frac{0 + 5 + 10}{3} = 5$, so $T(5, 5)$. The points are different; $Q$ is not the centroid, because $D$ is not the midpoint of the side $AB$, so $CD$ is not a median.
9. Answer: a) $\overrightarrow{CD} = \frac{1}{3}\vec a - \vec b$, $\overrightarrow{BM} = \frac{1}{2}\vec b - \vec a$; c) $CQ : QD = 3 : 2$ and $BQ : QM = 4 : 1$; d) $Q(4, 5)$, $T(5, 5)$, $Q$ is not the centroid.

**Točkovanje:** a) 1 mark for $\overrightarrow{CD}$, 1 mark for $\overrightarrow{BM}$; b) 1 mark for justifying independence (the vectors are not collinear), 1 mark for writing $\overrightarrow{AQ}$ along the path via $CD$, 1 mark for writing it along the path via $BM$; c) 1 mark for the system from comparing coefficients, 1 mark for $\lambda = \frac{3}{5}$ and $\mu = \frac{4}{5}$, 1 mark for both ratios; d) 1 mark for $Q(4, 5)$, 1 mark for $T(5, 5)$ with the conclusion that $Q$ is not the centroid.

### Oral question 1

:::premisli
Give an example of three vectors in space that are coplanar although no two of them are collinear, and explain why they are coplanar.
---
Take two non-collinear vectors $\vec a$ and $\vec b$ and a third vector $\vec c = \vec a + \vec b$. No two are collinear, because from $\vec c = k\vec a$ it would follow that $\vec b = (k - 1)\vec a$, which is not true, and similarly for $\vec b$. The vectors are coplanar because $\vec c$ is a linear combination of $\vec a$ and $\vec b$ and therefore lies in the plane they span. Geometrically, $\vec c$ is the diagonal of the parallelogram with sides $\vec a$ and $\vec b$.
:::

### Oral question 2

:::premisli
(Higher Level) When are two vectors linearly independent, and why may we compare coefficients with independent vectors?
---
The vectors $\vec a$ and $\vec b$ are linearly independent if $\alpha\vec a + \beta\vec b = \vec 0$ implies $\alpha = \beta = 0$. Two vectors are independent exactly when they are not collinear, three exactly when they are not coplanar. If $\alpha\vec a + \beta\vec b = \gamma\vec a + \delta\vec b$, we subtract the right-hand side and get $(\alpha - \gamma)\vec a + (\beta - \delta)\vec b = \vec 0$. Because of independence both coefficients are zero, so $\alpha = \gamma$ and $\beta = \delta$.
:::

### Oral question 3

:::premisli
(Higher Level) Derive the formula for the position vector of the centroid of a triangle with vertices $A$, $B$ and $C$.
---
The centroid $T$ lies on the median $CS$, where $S$ is the midpoint of the side $AB$, and divides it in the ratio $CT : TS = 2 : 1$. The position vector of the midpoint is $\vec r_S = \frac{\vec r_A + \vec r_B}{2}$. By the division ratio formula $\vec r_T = \frac{\vec r_C + 2\,\vec r_S}{3}$, because the closer endpoint $S$ has the larger weight. When we substitute $2\vec r_S = \vec r_A + \vec r_B$, we get $\vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3}$.
:::

## Drugače: Z analogijo

A linear combination is like mixing juice. The vectors are the ingredients, the coefficients are the amounts. From apple juice and orange juice you can mix many flavours. But two bottles of the same apple juice, one twice as big, do not give a new flavour: those are collinear vectors. Raspberry syrup, which you cannot mix from the first two juices, is the third vector outside the plane. It opens a new direction.

(Higher Level) The division ratio is a seesaw. If a child twice as heavy sits on the right, the pivot must be twice as close to them. The point $D$ with $AD : DB = m : n$ is the pivot at which the weight $n$ at $A$ and the weight $m$ at $B$ are in balance. That is why $\vec r_A$ gets $n$ in the formula. The centroid is the pivot for three equal weights at the vertices: a cardboard triangle balances on the tip of a pencil exactly at $T$.

## Drugače: Iz vsakdanjega življenja

A delivery drone has to find a balcony on the fifth floor. On a map two numbers are enough for it, east and north. For the balcony it needs a third direction, up. A drone with only two horizontal motors could reach every point on the ground, but not a single balcony. Two non-collinear directions span a plane, space needs three.

(Higher Level) Three friends from different towns are deciding where to meet. If they average the east and north coordinates of their homes, they get the centroid of the triangle. For the drive this is not necessarily the shortest route for everyone, but it is a simple and fair choice “in the middle”.

## Preveri se

? (Higher Level) A cartographer has the directions $\vec a$ (east) and $\vec b$ (north-east) on a map. What does it mean that they are linearly independent?
- They are perpendicular.
~ East and north-east make an angle of $45^\circ$, yet they are independent. For independence it is enough that they are not collinear.
+ $\alpha\vec a + \beta\vec b = \vec 0$ implies $\alpha = \beta = 0$, neither is a multiple of the other.
- They have different lengths.
~ Length does not decide: $(1, 0)$ and $(3, 0)$ have different lengths, yet they are collinear and therefore dependent.
> Independent vectors give the zero vector only with zero coefficients. For two vectors this means: they are not collinear.

? (Higher Level) Put the steps for the question “In what ratio do the line segments intersect?” in order.
1. Choose two non-collinear basis vectors, for example two sides.
2. Express all the vectors you need in terms of the basis vectors.
3. Write the required vector in two ways, with the unknowns $s$ and $t$.
4. Compare the coefficients of the same basis vectors.
5. Solve the system and write the ratios from $s$ and $t$.
> Comparing coefficients is allowed only once you have independent basis vectors. That is why choosing the basis is the first step.

? The vectors $\vec a$ and $\vec b$ are drawn on the grid. What do you get if you draw $\alpha\vec a + \beta\vec b$ starting at $O$ for all numbers $\alpha$ and $\beta$?
:::risba skica
opis: A square grid. The vector a points from the origin O(0, 0) to the point (2, 1). The vector b points from the point (1, 3) to the point (5, 5).
območje: -1; -1 .. 6; 6
enota: 40
mreža: da
puščica: 0; 0 -> 2; 1 | a | pod | modra
puščica: 1; 3 -> 5; 5 | b | nad | oranžna
točka: 0; 0 | O | levo
:::
- All the points of the plane.
~ That is true only for non-collinear vectors. Read $\vec b = (4, 2) = 2\vec a$ from the grid: the combination is again a multiple of $\vec a$.
+ Only the points on the line through $O$ in the direction of $\vec a$.
- Only the points in the parallelogram spanned by $\vec a$ and $\vec b$.
~ The coefficients can be as large as you like and negative, so you are not limited to the parallelogram. Besides, the vectors are collinear.
> $\vec b = (4, 2) = 2\vec a$, so $\alpha\vec a + \beta\vec b = (\alpha + 2\beta)\vec a$. All the endpoints lie on one line.

? (Higher Level) (no calculator) A triangle has vertices $A(2, -1)$, $B(5, 3)$ and $C(-1, 7)$. What is the second coordinate ($y$) of its centroid?
= 3 | 0
~ 4.5 | You divided by $2$ as for a midpoint. For the centroid you average three vertices, so you divide by $3$.
~ 9 | That is only the sum $-1 + 3 + 7$. You have to divide it by $3$.
> $y_T = \frac{-1 + 3 + 7}{3} = 3$. The first coordinate is $x_T = \frac{2 + 5 - 1}{3} = 2$.

? A ship sails in the direction $\vec a = (2, -3)$. A second ship sails parallel to it in the direction $\vec b = (p, 6)$. What is $p$?
= -4 | 0
~ 4 | You overlooked the sign. From $6 = -3k$ we get $k = -2$, the second ship sails in the opposite direction.
~ -1 | You inverted the ratio for one component: $\frac{p}{2} = \frac{-3}{6}$. The correct ratio is $\frac{p}{2} = \frac{6}{-3}$.
> A parallel direction means $\vec b = k\vec a$. From the second component $6 = -3k$ you get $k = -2$, so $p = 2 \cdot (-2) = -4$.

<<RACUN
vrednost: 9/3 | 3
vrednost: 6/2 | 3
vrednost: 6/3 | 2
vrednost: 5/2 | 2.5
vrednost: (1+7+4)/3 | 4
vrednost: (1+4+7)/3 | 4
vrednost: (2*1+7)/3 | 3
vrednost: (2*1+4)/3 | 2
vrednost: (1+4)/2 | 2.5
vrednost: (1*1+2*7)/3 | 5
resi: s=1-t, s/3=t | s, t | s=3/4, t=1/4
resi: 7=2*2+b | b | 3
vrednost: 3*3 | 9
vrednost: (-1+3+7)/3 | 3
vrednost: (2+5-1)/3 | 2
resi: 6=-3*k | k | -2
vrednost: 2*(-2) | -4
resi: 9=3*k | k | 3
resi: p-1=3*2 | p | 7
resi: q-3=3*(-1) | q | 0
resi: x+2*y=4, y=1 | x, y | x=2, y=1
vrednost: 2*2-1 | 3
resi: 2*x-3=1 | x | 2
vrednost: 2+2*3 | 8
vrednost: 2*(-2)-1 | -5
resi: l/3=1-m, 1-l=m/2 | l, m | l=3/5, m=4/5
vrednost: (1/5)*10+(2/5)*5 | 4
vrednost: (1/5)*5+(2/5)*10 | 5
vrednost: (0+10+5)/3 | 5
vrednost: (0+5+10)/3 | 5
>>

:::simboli
\vec v | linear combination of vectors | \vec v = \alpha\vec a + \beta\vec b |
\vec a, \vec b | vectors (basis vectors in questions with figures) | |
\vec c | third vector | \vec c = \alpha\vec a + \beta\vec b | | coplanar with $\vec a$ and $\vec b$
\alpha, \beta | coefficients of the linear combination | | | real numbers
k | collinearity coefficient (multiple) | \vec b = k\vec a |
\vec r_A, \vec r_B, \vec r_C | position vectors of the points $A$, $B$, $C$ | \vec r_A = \overrightarrow{OA} |
\vec r_D | position vector of the dividing point $D$ | \vec r_D = \frac{n\vec r_A + m\vec r_B}{m + n} |
m, n | the numbers of the division ratio $AD : DB = m : n$ | |
\vec r_S | position vector of the midpoint $S$ | \vec r_S = \frac{\vec r_A + \vec r_B}{2} |
\vec r_T | position vector of the centroid $T$ | \vec r_T = \frac{\vec r_A + \vec r_B + \vec r_C}{3} |
A, B, C | points (places, vertices) | |
D | dividing point on the line segment $AB$ (a vertex in the parallelogram) | |
E | point on the side $BC$ | |
P | intersection of the line segments $AE$ and $BD$ | |
s, t | unknown fractions on the line segments $AE$ and $BD$ | | | in Example 3 $s = \frac{3}{4}$, $t = \frac{1}{4}$
:::
